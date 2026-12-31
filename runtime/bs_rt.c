// Brainstorm v2 Native Runtime (C99) — Perceus ARC + Flat Buffers + Stdlib + Capability Sandbox
#ifndef _WIN32
#ifdef __APPLE__
#ifndef _DARWIN_C_SOURCE
#define _DARWIN_C_SOURCE 1
#endif
#else
#ifndef _POSIX_C_SOURCE
#define _POSIX_C_SOURCE 200809L
#endif
#endif
#endif
#include <ctype.h>
#include <math.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#ifdef _WIN32
#ifdef BS_ENABLE_NET
#include <winsock2.h>
#include <ws2tcpip.h>
#endif
#include <direct.h>
#include <io.h>
#include <windows.h>
#ifdef BS_ENABLE_HTTP
#include <winhttp.h>
#endif
#else
#include <dirent.h>
#include <fcntl.h>
#include <pthread.h>
#include <spawn.h>
#include <strings.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <unistd.h>
extern char** environ;
#ifdef BS_ENABLE_NET
#include <arpa/inet.h>
#include <netdb.h>
#include <netinet/in.h>
#include <sys/socket.h>
#endif
#endif

#ifdef BS_BUILD_LIB
  #ifdef _WIN32
    #define BS_EXPORT __declspec(dllexport)
  #else
    #define BS_EXPORT __attribute__((visibility("default")))
  #endif
#else
  #define BS_EXPORT
#endif

// ---- Object Kind Tags ----
#define BS_KIND_STR      1
#define BS_KIND_BYTES    2
#define BS_KIND_INTBUF   3
#define BS_KIND_FLOATBUF 4
#define BS_KIND_LIST     5
#define BS_KIND_RECORD   6
#define BS_KIND_ENUM     7
#define BS_KIND_MAP      8
#define BS_KIND_BYTEBUF  9
#define BS_KIND_INTMAP   10
#define BS_KIND_STRBUF   11
#define BS_KIND_ENUM2    12
#define BS_KIND_BITSET   13
#define BS_KIND_MMAP     14

#ifdef _WIN32
#define BS_TLS __declspec(thread)
#else
#define BS_TLS __thread
#endif

#define BS_ENUM_POOL_MAX 256
static BS_TLS void* g_enum_pool[BS_ENUM_POOL_MAX];
static BS_TLS int g_enum_pool_top = 0;

// ---- Thread-Local Scoped Bump-Pointer Arena (`Arena.begin` / `Arena.end`) ----
#define BS_ARENA_SLAB_SIZE (64 * 1024)
typedef struct BsArenaChunk {
    struct BsArenaChunk* next;
    size_t cap;
    size_t used;
    uint8_t data[1];
} BsArenaChunk;

static BS_TLS int g_arena_depth = 0;
static BS_TLS BsArenaChunk* g_arena_head = NULL;
static BS_TLS BsArenaChunk* g_arena_cur = NULL;
static BS_TLS int64_t g_arena_total_used = 0;

static BsArenaChunk* arena_new_chunk(size_t min_bytes) {
    size_t cap = BS_ARENA_SLAB_SIZE;
    if (min_bytes > cap) cap = (min_bytes + 4095) & ~(size_t)4095;
    BsArenaChunk* c = (BsArenaChunk*)malloc(sizeof(BsArenaChunk) + cap);
    if (!c) { fprintf(stderr, "[brainstorm] arena oom\n"); exit(1); }
    c->next = NULL;
    c->cap = cap;
    c->used = 0;
    return c;
}

static inline int bs_kind_arena_safe(uint32_t kind) {
    return kind == BS_KIND_STR || kind == BS_KIND_BYTES || kind == BS_KIND_INTBUF ||
           kind == BS_KIND_FLOATBUF || kind == BS_KIND_RECORD || kind == BS_KIND_ENUM ||
           kind == BS_KIND_ENUM2 || kind == BS_KIND_BITSET;
}

static void* arena_alloc_bytes(size_t total, int zero_fill) {
    size_t aligned = (total + 7) & ~(size_t)7;
    if (!g_arena_cur || g_arena_cur->used + aligned > g_arena_cur->cap) {
        BsArenaChunk* nc = arena_new_chunk(aligned);
        if (g_arena_cur) g_arena_cur->next = nc;
        else g_arena_head = nc;
        g_arena_cur = nc;
    }
    void* p = (void*)(g_arena_cur->data + g_arena_cur->used);
    g_arena_cur->used += aligned;
    g_arena_total_used += (int64_t)aligned;
    if (zero_fill) memset(p, 0, total);
    return p;
}

void bs_arena_begin(void) {
    g_arena_depth += 1;
    if (g_arena_depth == 1 && !g_arena_head) {
        g_arena_head = arena_new_chunk(BS_ARENA_SLAB_SIZE);
        g_arena_cur = g_arena_head;
    }
}

void bs_arena_end(void) {
    if (g_arena_depth <= 0) return;
    g_arena_depth -= 1;
    if (g_arena_depth == 0 && g_arena_head) {
        BsArenaChunk* extra = g_arena_head->next;
        while (extra) {
            BsArenaChunk* nxt = extra->next;
            free(extra);
            extra = nxt;
        }
        g_arena_head->next = NULL;
        g_arena_head->used = 0;
        g_arena_cur = g_arena_head;
        g_arena_total_used = 0;
    }
}

int64_t bs_arena_used(void) {
    return g_arena_total_used;
}

typedef struct {
    int64_t  rc;    // >= 1 heap, -1 immortal static literal
    uint32_t kind;
    uint32_t meta;  // len / field_count / variant_tag
} BsHeader;

// Baked capability policy globals emitted by llvm_codegen.rs (bs_policy.ll)
extern const char* const BS_PKG_VERSION;
extern const int64_t BS_POLICY_CLI;
extern const int64_t BS_POLICY_CLOCK;
#ifdef BS_ENABLE_NET
extern const int64_t BS_POLICY_NET;
#endif
extern const char* const BS_POLICY_FS_READ[];
extern const int64_t BS_POLICY_FS_READ_LEN;
extern const char* const BS_POLICY_FS_WRITE[];
extern const int64_t BS_POLICY_FS_WRITE_LEN;
extern const char* const BS_POLICY_ENV[];
extern const int64_t BS_POLICY_ENV_LEN;
extern const char* const BS_POLICY_HTTP[];
extern const int64_t BS_POLICY_HTTP_LEN;
extern const char* const BS_POLICY_PROC[];
extern const int64_t BS_POLICY_PROC_LEN;

static int g_argc = 0;
static char** g_argv = NULL;
static int g_dry_run = 0;
static int g_security_denials = 0;

// ---- Perceus ARC Core ----
static inline void* bs_alloc_raw(uint32_t kind, uint32_t meta, int64_t payload_bytes) {
    size_t total = sizeof(BsHeader) + (size_t)(payload_bytes > 0 ? payload_bytes : 0);
    if (g_arena_depth > 0 && bs_kind_arena_safe(kind)) {
        BsHeader* hdr = (BsHeader*)arena_alloc_bytes(total, 0);
        hdr->rc = -2;
        hdr->kind = kind;
        hdr->meta = meta;
        return (void*)hdr;
    }
    BsHeader* hdr = (BsHeader*)malloc(total);
    if (!hdr) {
        fprintf(stderr, "[brainstorm] out of memory\n");
        exit(1);
    }
    hdr->rc = 1;
    hdr->kind = kind;
    hdr->meta = meta;
    return (void*)hdr;
}

void* bs_alloc(uint32_t kind, uint32_t meta, int64_t payload_bytes) {
    size_t total = sizeof(BsHeader) + (size_t)(payload_bytes > 0 ? payload_bytes : 0);
    if (g_arena_depth > 0 && bs_kind_arena_safe(kind)) {
        BsHeader* hdr = (BsHeader*)arena_alloc_bytes(total, 1);
        hdr->rc = -2;
        hdr->kind = kind;
        hdr->meta = meta;
        return (void*)hdr;
    }
    BsHeader* hdr = (BsHeader*)calloc(1, total);
    if (!hdr) {
        fprintf(stderr, "[brainstorm] out of memory\n");
        exit(1);
    }
    hdr->rc = 1;
    hdr->kind = kind;
    hdr->meta = meta;
    return (void*)hdr;
}

void bs_inc_rc(void* ptr) {
    if (!ptr) return;
    BsHeader* hdr = (BsHeader*)ptr;
    if (hdr->rc > 0) {
#ifdef _WIN32
        InterlockedIncrement64(&hdr->rc);
#else
        __atomic_add_fetch(&hdr->rc, 1, __ATOMIC_RELAXED);
#endif
    }
}

void bs_dec_rc(void* ptr) {
    if (!ptr) return;
    BsHeader* hdr = (BsHeader*)ptr;
    if (hdr->rc <= 0) return; // immortal or already zero
#ifdef _WIN32
    int64_t next_rc = InterlockedDecrement64(&hdr->rc);
#else
    int64_t next_rc = __atomic_sub_fetch(&hdr->rc, 1, __ATOMIC_ACQ_REL);
#endif
    if (next_rc == 0) {
        if (hdr->kind == BS_KIND_ENUM2) {
            if (g_enum_pool_top < BS_ENUM_POOL_MAX) {
                g_enum_pool[g_enum_pool_top++] = hdr;
                return;
            }
            free(hdr);
            return;
        } else if (hdr->kind == BS_KIND_MMAP) {
            int64_t* body = (int64_t*)(hdr + 1);
            void* data = (void*)(uintptr_t)body[0];
#ifdef _WIN32
            if (data) UnmapViewOfFile(data);
            if (body[2]) CloseHandle((HANDLE)(uintptr_t)body[2]);
            if (body[3]) CloseHandle((HANDLE)(uintptr_t)body[3]);
#else
            size_t sz = (size_t)body[1];
            if (data && sz > 0) munmap(data, sz);
#endif
        } else if (hdr->kind == BS_KIND_MAP) {
            // Open-addressing hash map: { len, cap, keys_ptr, vals_ptr, hashes_ptr, used }
            int64_t* body = (int64_t*)(hdr + 1);
            int64_t cap = body[1];
            void** keys = (void**)(uintptr_t)body[2];
            int64_t* vals = (int64_t*)(uintptr_t)body[3];
            uint64_t* hashes = (uint64_t*)(uintptr_t)body[4];
            if (keys) {
                for (int64_t i = 0; i < cap; i++) {
                    if (keys[i] != NULL && keys[i] != (void*)(uintptr_t)1) {
                        bs_dec_rc(keys[i]);
                    }
                }
                free(keys);
            }
            free(vals);
            free(hashes);
        } else if (hdr->kind == BS_KIND_LIST) {
            int64_t* body = (int64_t*)(hdr + 1);
            free((void*)(uintptr_t)body[1]);
        } else if (hdr->kind == BS_KIND_BYTEBUF || hdr->kind == BS_KIND_STRBUF) {
            int64_t* body = (int64_t*)(hdr + 1);
            free((void*)(uintptr_t)body[0]);
        } else if (hdr->kind == BS_KIND_INTMAP) {
            int64_t* body = (int64_t*)(hdr + 1);
            free((void*)(uintptr_t)body[2]);
            free((void*)(uintptr_t)body[3]);
            free((void*)(uintptr_t)body[4]);
        }
        free(hdr);
    }
}

void bs_assign_dec(void* old_p, void* new_p) {
    if (old_p && old_p != new_p) {
        bs_dec_rc(old_p);
    }
}

int64_t bs_is_unique(void* ptr) {
    if (!ptr) return 0;
    BsHeader* hdr = (BsHeader*)ptr;
    return hdr->rc == 1 ? 1 : 0;
}

// Perceus in-place reuse for records: if rc==1 reuse directly, else allocate copy & dec_rc(old)
void* bs_record_reuse(void* old_ptr, int64_t num_fields) {
    if (old_ptr && ((BsHeader*)old_ptr)->rc == 1) {
        return old_ptr;
    }
    void* fresh = bs_alloc(BS_KIND_RECORD, (uint32_t)num_fields, num_fields * 8);
    if (old_ptr) {
        memcpy((char*)fresh + sizeof(BsHeader), (char*)old_ptr + sizeof(BsHeader), (size_t)(num_fields * 8));
    }
    return fresh;
}

// ---- String Core (BsHeader + NUL-terminated UTF-8 bytes) ----
typedef struct {
    BsHeader hdr;
    char data[8];
} BsStaticStr;

static BsStaticStr BS_EMPTY_STR = { { -1, BS_KIND_STR, 0 }, "" };
static BsStaticStr BS_TRUE_STR  = { { -1, BS_KIND_STR, 4 }, "true" };
static BsStaticStr BS_FALSE_STR = { { -1, BS_KIND_STR, 5 }, "false" };
static BsStaticStr BS_ASCII_CHARS[128];
static int g_ascii_init = 0;

static void bs_init_ascii_chars(void) {
    for (int i = 0; i < 128; i++) {
        BS_ASCII_CHARS[i].hdr.rc = -1;
        BS_ASCII_CHARS[i].hdr.kind = BS_KIND_STR;
        BS_ASCII_CHARS[i].hdr.meta = 1;
        BS_ASCII_CHARS[i].data[0] = (char)i;
        BS_ASCII_CHARS[i].data[1] = '\0';
    }
    g_ascii_init = 1;
}

static inline void* bs_str_alloc_len(int64_t len) {
    return bs_alloc_raw(BS_KIND_STR, (uint32_t)len, len + 1);
}

void* bs_str_new(const char* data, int64_t len) {
    if (len <= 0) return (void*)&BS_EMPTY_STR;
    if (len == 1 && data && (unsigned char)data[0] < 128) {
        if (!g_ascii_init) bs_init_ascii_chars();
        return (void*)&BS_ASCII_CHARS[(unsigned char)data[0]];
    }
    void* p = bs_str_alloc_len(len);
    char* dst = (char*)p + sizeof(BsHeader);
    if (data) memcpy(dst, data, (size_t)len);
    dst[len] = '\0';
    return p;
}

static const char* bs_str_cstr(void* p, int64_t* out_len) {
    if (!p) {
        if (out_len) *out_len = 0;
        return "";
    }
    BsHeader* hdr = (BsHeader*)p;
    if (out_len) *out_len = (int64_t)hdr->meta;
    return (const char*)(hdr + 1);
}

void* bs_str_concat(void* a, void* b) {
    int64_t la = 0, lb = 0;
    const char* sa = bs_str_cstr(a, &la);
    const char* sb = bs_str_cstr(b, &lb);
    if (la == 0) {
        if (b && lb > 0) { bs_inc_rc(b); return b; }
        return (void*)&BS_EMPTY_STR;
    }
    if (lb == 0) {
        if (a) { bs_inc_rc(a); return a; }
        return (void*)&BS_EMPTY_STR;
    }
    if (la < 0 || lb < 0 || la > (int64_t)INT32_MAX - lb - 1) {
        fprintf(stderr, "[brainstorm] string length overflow\n");
        exit(1);
    }
    void* p = bs_str_alloc_len(la + lb);
    char* dst = (char*)p + sizeof(BsHeader);
    memcpy(dst, sa, (size_t)la);
    memcpy(dst + la, sb, (size_t)lb);
    dst[la + lb] = '\0';
    return p;
}

int8_t bs_str_eq(void* a, void* b) {
    if (a == b) return 1;
    int64_t la = 0, lb = 0;
    const char* sa = bs_str_cstr(a, &la);
    const char* sb = bs_str_cstr(b, &lb);
    if (la != lb) return 0;
    return (la == 0 || memcmp(sa, sb, (size_t)la) == 0) ? 1 : 0;
}

int64_t bs_str_len(void* a) {
    int64_t la = 0;
    bs_str_cstr(a, &la);
    return la;
}

void* bs_str_trim(void* a) {
    int64_t la = 0;
    const char* s = bs_str_cstr(a, &la);
    int64_t start = 0, end = la;
    while (start < end && isspace((unsigned char)s[start])) start++;
    while (end > start && isspace((unsigned char)s[end - 1])) end--;
    if (end <= start) return (void*)&BS_EMPTY_STR;
    return bs_str_new(s + start, end - start);
}

void* bs_str_upper(void* a) {
    int64_t la = 0;
    const char* s = bs_str_cstr(a, &la);
    void* p = bs_alloc(BS_KIND_STR, (uint32_t)la, la + 1);
    char* dst = (char*)p + sizeof(BsHeader);
    for (int64_t i = 0; i < la; i++) dst[i] = (char)toupper((unsigned char)s[i]);
    dst[la] = '\0';
    return p;
}

void* bs_str_lower(void* a) {
    int64_t la = 0;
    const char* s = bs_str_cstr(a, &la);
    void* p = bs_alloc(BS_KIND_STR, (uint32_t)la, la + 1);
    char* dst = (char*)p + sizeof(BsHeader);
    for (int64_t i = 0; i < la; i++) dst[i] = (char)tolower((unsigned char)s[i]);
    dst[la] = '\0';
    return p;
}

int8_t bs_str_contains(void* a, void* b) {
    int64_t la = 0, lb = 0;
    const char* sa = bs_str_cstr(a, &la);
    const char* sb = bs_str_cstr(b, &lb);
    if (lb == 0) return 1;
    if (lb > la) return 0;
    if (lb == 1) return memchr(sa, (unsigned char)sb[0], (size_t)la) != NULL ? 1 : 0;
    return strstr(sa, sb) != NULL ? 1 : 0;
}

int8_t bs_str_starts_with(void* a, void* b) {
    int64_t la = 0, lb = 0;
    const char* sa = bs_str_cstr(a, &la);
    const char* sb = bs_str_cstr(b, &lb);
    if (lb > la) return 0;
    return memcmp(sa, sb, (size_t)lb) == 0 ? 1 : 0;
}

int8_t bs_str_ends_with(void* a, void* b) {
    int64_t la = 0, lb = 0;
    const char* sa = bs_str_cstr(a, &la);
    const char* sb = bs_str_cstr(b, &lb);
    if (lb > la) return 0;
    return memcmp(sa + la - lb, sb, (size_t)lb) == 0 ? 1 : 0;
}

void* bs_str_slice(void* a, int64_t start, int64_t end) {
    int64_t la = 0;
    const char* sa = bs_str_cstr(a, &la);
    if (start < 0) start = 0;
    if (end > la) end = la;
    if (end <= start) return (void*)&BS_EMPTY_STR;
    return bs_str_new(sa + start, end - start);
}

void* bs_str_replace(void* a, void* from, void* to) {
    int64_t la = 0, lf = 0, lt = 0;
    const char* sa = bs_str_cstr(a, &la);
    const char* sf = bs_str_cstr(from, &lf);
    const char* st = bs_str_cstr(to, &lt);
    if (lf == 0) {
        if (a) { bs_inc_rc(a); return a; }
        return (void*)&BS_EMPTY_STR;
    }
    int64_t count = 0;
    const char* cur = sa;
    while ((cur = strstr(cur, sf)) != NULL) { count++; cur += lf; }
    if (count == 0) {
        if (a) { bs_inc_rc(a); return a; }
        return (void*)&BS_EMPTY_STR;
    }
    if (lt > lf && (lt - lf) > ((int64_t)INT32_MAX - la) / count) {
        fprintf(stderr, "[brainstorm] string replace length overflow\n");
        exit(1);
    }
    int64_t out_len = la + count * (lt - lf);
    void* p = bs_alloc(BS_KIND_STR, (uint32_t)out_len, out_len + 1);
    char* dst = (char*)p + sizeof(BsHeader);
    char* w = dst;
    cur = sa;
    const char* hit;
    while ((hit = strstr(cur, sf)) != NULL) {
        size_t chunk = (size_t)(hit - cur);
        memcpy(w, cur, chunk); w += chunk;
        memcpy(w, st, (size_t)lt); w += lt;
        cur = hit + lf;
    }
    size_t tail = strlen(cur);
    memcpy(w, cur, tail);
    w[tail] = '\0';
    return p;
}

void* bs_int_to_str(int64_t v) {
    char tmp[32];
    int n = 0;
    uint64_t u;
    int neg = 0;
    if (v < 0) {
        neg = 1;
        u = (uint64_t)(-(v + 1)) + 1ULL;
    } else {
        u = (uint64_t)v;
    }
    do {
        tmp[n++] = (char)('0' + (u % 10));
        u /= 10;
    } while (u > 0);
    if (neg) tmp[n++] = '-';
    if (n == 1) {
        if (!g_ascii_init) bs_init_ascii_chars();
        return (void*)&BS_ASCII_CHARS[(unsigned char)tmp[0]];
    }
    void* p = bs_str_alloc_len(n);
    char* dst = (char*)p + sizeof(BsHeader);
    for (int i = 0; i < n; i++) dst[i] = tmp[n - 1 - i];
    dst[n] = '\0';
    return p;
}

void* bs_bool_to_str(int8_t v) {
    return v ? (void*)&BS_TRUE_STR : (void*)&BS_FALSE_STR;
}

void* bs_float_to_str(double v) {
    char buf[64];
    int n = snprintf(buf, sizeof(buf), "%g", v);
    return bs_str_new(buf, n);
}

// ---- Enum / Option / Result helper (tag in header.meta, payload at offset 16, TLS slab-pooled) ----
void* bs_enum_new(int64_t tag, int64_t payload0) {
    void* p;
    if (g_enum_pool_top > 0) {
        p = g_enum_pool[--g_enum_pool_top];
        BsHeader* hdr = (BsHeader*)p;
        hdr->rc = 1;
        hdr->kind = BS_KIND_ENUM2;
        hdr->meta = (uint32_t)tag;
    } else {
        p = bs_alloc_raw(BS_KIND_ENUM2, (uint32_t)tag, 16);
    }
    int64_t* body = (int64_t*)((char*)p + sizeof(BsHeader));
    body[0] = tag;
    body[1] = payload0;
    return p;
}

void* bs_str_to_int(void* a) {
    int64_t la = 0;
    const char* s = bs_str_cstr(a, &la);
    while (*s && isspace((unsigned char)*s)) s++;
    if (!*s) return bs_enum_new(0, 0);
    char* end = NULL;
    long long v = strtoll(s, &end, 10);
    while (end && *end && isspace((unsigned char)*end)) end++;
    if (!end || *end != '\0') return bs_enum_new(0, 0);
    return bs_enum_new(1, (int64_t)v);
}

// ---- List (BsHeader { meta = len }, body = { int64_t cap, int64_t* data }) ----
// bs_list_alloc, bs_list_push, bs_list_join are implemented in pure Brainstorm: runtime/bs/list.bs
static inline int64_t* bs_list_data(void* list_ptr) {
    int64_t* body = (int64_t*)((char*)list_ptr + sizeof(BsHeader));
    return (int64_t*)(uintptr_t)body[1];
}
extern void* bs_list_alloc(int64_t len);
extern void* bs_list_push(void* list_ptr, int64_t val);

void* bs_str_split(void* a, void* sep) {
    int64_t la = 0, ls = 0;
    const char* sa = bs_str_cstr(a, &la);
    const char* ss = bs_str_cstr(sep, &ls);
    if (ls == 0) {
        void* l = bs_list_alloc(1);
        bs_list_data(l)[0] = (int64_t)(uintptr_t)bs_str_new(sa, la);
        return l;
    }
    if (ls == 1) {
        unsigned char delim = (unsigned char)ss[0];
        int64_t parts = 1;
        const char* end = sa + la;
        const char* cur = sa;
        const char* hit;
        while (cur < end && (hit = (const char*)memchr(cur, delim, (size_t)(end - cur))) != NULL) {
            parts++;
            cur = hit + 1;
        }
        void* l = bs_list_alloc(parts);
        int64_t* items = bs_list_data(l);
        int64_t idx = 0;
        cur = sa;
        while (cur < end && (hit = (const char*)memchr(cur, delim, (size_t)(end - cur))) != NULL) {
            items[idx++] = (int64_t)(uintptr_t)bs_str_new(cur, (int64_t)(hit - cur));
            cur = hit + 1;
        }
        items[idx] = (int64_t)(uintptr_t)bs_str_new(cur, (int64_t)(end - cur));
        return l;
    }
    int64_t parts = 1;
    const char* cur = sa;
    while ((cur = strstr(cur, ss)) != NULL) { parts++; cur += ls; }
    void* l = bs_list_alloc(parts);
    int64_t* items = bs_list_data(l);
    int64_t idx = 0;
    cur = sa;
    const char* hit;
    while ((hit = strstr(cur, ss)) != NULL) {
        items[idx++] = (int64_t)(uintptr_t)bs_str_new(cur, (int64_t)(hit - cur));
        cur = hit + ls;
    }
    items[idx] = (int64_t)(uintptr_t)bs_str_new(cur, (int64_t)strlen(cur));
    return l;
}

void* bs_str_lines(void* a) {
    void* sep = bs_str_new("\n", 1);
    void* res = bs_str_split(a, sep);
    bs_dec_rc(sep);
    return res;
}

// bs_list_join is implemented in runtime/bs/list.bs

void* bs_arena_persist_str(void* s_ptr) {
    int64_t len = 0;
    const char* s = bs_str_cstr(s_ptr, &len);
    if (len <= 0) return (void*)&BS_EMPTY_STR;
    BsHeader* hdr = (BsHeader*)malloc(sizeof(BsHeader) + (size_t)len + 1);
    if (!hdr) { fprintf(stderr, "[brainstorm] out of memory\n"); exit(1); }
    hdr->rc = 1;
    hdr->kind = BS_KIND_STR;
    hdr->meta = (uint32_t)len;
    char* dst = (char*)(hdr + 1);
    memcpy(dst, s, (size_t)len);
    dst[len] = '\0';
    return (void*)hdr;
}

void* bs_arena_persist_bytes(void* b_ptr) {
    int64_t len = b_ptr ? (int64_t)((BsHeader*)b_ptr)->meta : 0;
    BsHeader* hdr = (BsHeader*)malloc(sizeof(BsHeader) + (size_t)(len > 0 ? len : 0));
    if (!hdr) { fprintf(stderr, "[brainstorm] out of memory\n"); exit(1); }
    hdr->rc = 1;
    hdr->kind = BS_KIND_BYTES;
    hdr->meta = (uint32_t)len;
    if (len > 0) memcpy((char*)(hdr + 1), (const char*)b_ptr + sizeof(BsHeader), (size_t)len);
    return (void*)hdr;
}

void* bs_bytes_to_hex(void* b_ptr) {
    int64_t n = b_ptr ? (int64_t)((BsHeader*)b_ptr)->meta : 0;
    if (n <= 0) return (void*)&BS_EMPTY_STR;
    if (n > (int64_t)INT32_MAX / 2 - 1) {
        fprintf(stderr, "[brainstorm] hex length overflow\n");
        exit(1);
    }
    static const char HEX[17] = "0123456789abcdef";
    void* p = bs_alloc_raw(BS_KIND_STR, (uint32_t)(n * 2), n * 2 + 1);
    const uint8_t* src = (const uint8_t*)b_ptr + sizeof(BsHeader);
    char* dst = (char*)p + sizeof(BsHeader);
    for (int64_t i = 0; i < n; i++) {
        uint8_t v = src[i];
        dst[i * 2]     = HEX[v >> 4];
        dst[i * 2 + 1] = HEX[v & 0x0f];
    }
    dst[n * 2] = '\0';
    return p;
}

static inline uint8_t hex_nib_fast(unsigned char c) {
    if (c >= '0' && c <= '9') return (uint8_t)(c - '0');
    if (c >= 'a' && c <= 'f') return (uint8_t)(c - 'a' + 10);
    if (c >= 'A' && c <= 'F') return (uint8_t)(c - 'A' + 10);
    return 0;
}

void* bs_bytes_from_hex(void* hex_s) {
    int64_t hlen = 0;
    const unsigned char* s = (const unsigned char*)bs_str_cstr(hex_s, &hlen);
    int64_t n = hlen / 2;
    void* p = bs_alloc_raw(BS_KIND_BYTES, (uint32_t)n, n);
    uint8_t* dst = (uint8_t*)p + sizeof(BsHeader);
    for (int64_t i = 0; i < n; i++) {
        dst[i] = (uint8_t)((hex_nib_fast(s[i * 2]) << 4) | hex_nib_fast(s[i * 2 + 1]));
    }
    return p;
}

// ---- Bytes / IntBuf / FloatBuf ----
void* bs_bytes_from_str(void* s) {
    int64_t len = 0;
    const char* cs = bs_str_cstr(s, &len);
    void* p = bs_alloc(BS_KIND_BYTES, (uint32_t)len, len);
    if (len > 0) memcpy((char*)p + sizeof(BsHeader), cs, (size_t)len);
    return p;
}

// ---- Map<str, i64> (implemented in pure Brainstorm: runtime/bs/map.bs) ----
#define BS_MAP_TOMBSTONE ((void*)(uintptr_t)1)

int64_t bs_str_index_of_from(void* s_ptr, void* sub_ptr, int64_t start) {
    int64_t slen = 0, sublen = 0;
    const char* s = bs_str_cstr(s_ptr, &slen);
    const char* sub = bs_str_cstr(sub_ptr, &sublen);
    if (start < 0) start = 0;
    if (sublen == 0) return (start <= slen) ? start : -1;
    if (start + sublen > slen) return -1;
    unsigned char first = (unsigned char)sub[0];
    if (sublen == 1) {
        const char* hit = (const char*)memchr(s + start, first, (size_t)(slen - start));
        return hit ? (int64_t)(hit - s) : -1;
    }
    unsigned char last = (unsigned char)sub[sublen - 1];
    const char* cur = s + start;
    const char* limit = s + slen - sublen + 1;
    while (cur < limit) {
        const char* hit = (const char*)memchr(cur, first, (size_t)(limit - cur));
        if (!hit) return -1;
        if ((unsigned char)hit[sublen - 1] == last &&
            (sublen == 2 || memcmp(hit + 1, sub + 1, (size_t)(sublen - 2)) == 0)) {
            return (int64_t)(hit - s);
        }
        cur = hit + 1;
    }
    return -1;
}

int64_t bs_str_count_byte(void* s_ptr, int64_t byte_val, int64_t start, int64_t end) {
    int64_t slen = 0;
    const char* s = bs_str_cstr(s_ptr, &slen);
    if (start < 0) start = 0;
    if (end > slen) end = slen;
    if (end <= start) return 0;
    unsigned char target = (unsigned char)(byte_val & 0xFF);
    int64_t cnt = 0;
    const char* cur = s + start;
    const char* lim = s + end;
    while (cur < lim) {
        const char* hit = (const char*)memchr(cur, target, (size_t)(lim - cur));
        if (!hit) break;
        cnt++;
        cur = hit + 1;
    }
    return cnt;
}

int64_t bs_str_index_of(void* s_ptr, void* sub_ptr) {
    return bs_str_index_of_from(s_ptr, sub_ptr, 0);
}

int64_t bs_str_last_index_of(void* s_ptr, void* sub_ptr) {
    int64_t slen = 0, sublen = 0;
    const char* s = bs_str_cstr(s_ptr, &slen);
    const char* sub = bs_str_cstr(sub_ptr, &sublen);
    if (sublen == 0) return slen;
    if (sublen > slen) return -1;
    for (int64_t i = slen - sublen; i >= 0; i--) {
        if (memcmp(s + i, sub, (size_t)sublen) == 0) return i;
    }
    return -1;
}

// bs_map_get, bs_map_get_ptr, bs_map_has, bs_map_len, bs_map_keys are implemented in runtime/bs/map.bs

// ---- Minimal Pure JSON Dot-Path Lookup (implemented in pure Brainstorm: runtime/bs/json.bs) ----

// ---- Capability Glob Matcher (supports `*` and `**`, step-bounded against ReDoS) ----
static int glob_match_bounded(const char* pat, const char* str, int* budget) {
    if (--(*budget) <= 0) return 0;
    while (*pat && *str) {
        if (pat[0] == '*' && pat[1] == '*') {
            while (pat[0] == '*' && pat[1] == '*') pat += 2;
            if (*pat == '/') pat++;
            if (!*pat) return 1;
            for (const char* s = str; *s; s++) {
                if (glob_match_bounded(pat, s, budget)) return 1;
                if (*budget <= 0) return 0;
            }
            return glob_match_bounded(pat, "", budget);
        } else if (*pat == '*') {
            while (*pat == '*') pat++;
            while (*str && *str != '/') {
                if (glob_match_bounded(pat, str, budget)) return 1;
                if (*budget <= 0) return 0;
                str++;
            }
            return glob_match_bounded(pat, str, budget);
        } else if (*pat == *str) {
            pat++; str++;
        } else {
            return 0;
        }
    }
    while (*pat == '*') pat++;
    return (*pat == '\0' && *str == '\0');
}

static int glob_match(const char* pat, const char* str) {
    int budget = 10000;
    return glob_match_bounded(pat, str, &budget);
}

static int path_allowed(const char* path, const char* const* globs, int64_t count) {
    if (!path || !*path) return 0;
    char norm[2048];
    size_t plen = strlen(path);
    if (plen >= sizeof(norm)) return 0;
    for (size_t i = 0; i <= plen; i++) {
        norm[i] = (path[i] == '\\') ? '/' : path[i];
    }
    if (strstr(norm, "..") != NULL) return 0;
    const char* stripped = (plen >= 2 && norm[0] == '.' && norm[1] == '/') ? norm + 2 : norm;
    for (int64_t i = 0; i < count; i++) {
        char gnorm[2048];
        size_t glen = strlen(globs[i]);
        if (glen >= sizeof(gnorm)) continue;
        for (size_t j = 0; j <= glen; j++) {
            gnorm[j] = (globs[i][j] == '\\') ? '/' : globs[i][j];
        }
        const char* gs = (glen >= 2 && gnorm[0] == '.' && gnorm[1] == '/') ? gnorm + 2 : gnorm;
        if (glob_match(gnorm, norm) || glob_match(gs, stripped)) return 1;
    }
    return 0;
}

// ---- Capability-Enforced Host Intrinsics ----
void bs_todo(void* msg) {
    const char* s = msg ? bs_str_cstr(msg, NULL) : "not yet implemented";
    fprintf(stderr, "[brainstorm] reached todo: %s\n", s);
    exit(102);
}

void bs_cli_print(void* msg) {
    if (!BS_POLICY_CLI) {
        fprintf(stderr, "[SECURITY DENIED] Cli.print denied by brainstorm.toml\n");
        g_security_denials++;
        return;
    }
    puts(bs_str_cstr(msg, NULL));
    fflush(stdout);
}

void* bs_cli_arg(int64_t idx) {
    if (!BS_POLICY_CLI) {
        g_security_denials++;
        return bs_enum_new(0, 0);
    }
    if (idx < 0 || idx + 1 >= g_argc) return bs_enum_new(0, 0);
    const char* a = g_argv[idx + 1];
    return bs_enum_new(1, (int64_t)(uintptr_t)bs_str_new(a, (int64_t)strlen(a)));
}

void* bs_cli_args(void) {
    if (!BS_POLICY_CLI) {
        g_security_denials++;
        return bs_list_alloc(0);
    }
    int64_t n = (g_argc > 1) ? (int64_t)(g_argc - 1) : 0;
    void* l = bs_list_alloc(n);
    int64_t* items = bs_list_data(l);
    for (int64_t i = 0; i < n; i++) {
        const char* a = g_argv[i + 1];
        items[i] = (int64_t)(uintptr_t)bs_str_new(a, (int64_t)strlen(a));
    }
    return l;
}

void* bs_cli_read_stdin(void) {
    if (!BS_POLICY_CLI) {
        fprintf(stderr, "[SECURITY DENIED] Cli.read_stdin denied by brainstorm.toml\n");
        g_security_denials++;
        return bs_str_new("", 0);
    }
    size_t cap = 4096, len = 0;
    char* buf = (char*)malloc(cap);
    if (!buf) return bs_str_new("", 0);
    size_t n;
    while ((n = fread(buf + len, 1, cap - len, stdin)) > 0) {
        len += n;
        if (len == cap) {
            cap *= 2;
            char* nb = (char*)realloc(buf, cap);
            if (!nb) break;
            buf = nb;
        }
    }
    void* s = bs_str_new(buf, (int64_t)len);
    free(buf);
    return s;
}

int64_t bs_clock_now_unix(void) {
    if (!BS_POLICY_CLOCK) {
        g_security_denials++;
        return 0;
    }
    return (int64_t)time(NULL);
}

int64_t bs_clock_now_ms(void) {
    if (!BS_POLICY_CLOCK) {
        g_security_denials++;
        return 0;
    }
#ifdef _WIN32
    static LARGE_INTEGER freq = {0};
    if (freq.QuadPart == 0) QueryPerformanceFrequency(&freq);
    LARGE_INTEGER now;
    QueryPerformanceCounter(&now);
    return (int64_t)((now.QuadPart * 1000LL) / freq.QuadPart);
#else
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (int64_t)ts.tv_sec * 1000 + (int64_t)(ts.tv_nsec / 1000000);
#endif
}

void* bs_fs_read(void* path_s) {
    const char* p = bs_str_cstr(path_s, NULL);
    if (!path_allowed(p, BS_POLICY_FS_READ, BS_POLICY_FS_READ_LEN)) {
        fprintf(stderr, "[SECURITY DENIED] Fs.read_text(`%s`) denied by brainstorm.toml\n", p);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    FILE* f = fopen(p, "rb");
    if (!f) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("not found", 9));
    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    if (sz < 0) {
        fclose(f);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("read failed", 11));
    }
    fseek(f, 0, SEEK_SET);
    void* s = bs_alloc_raw(BS_KIND_STR, (uint32_t)sz, sz + 1);
    char* dst = (char*)s + sizeof(BsHeader);
    size_t nread = (sz > 0) ? fread(dst, 1, (size_t)sz, f) : 0;
    dst[nread] = '\0';
    ((BsHeader*)s)->meta = (uint32_t)nread;
    fclose(f);
    return bs_enum_new(1, (int64_t)(uintptr_t)s);
}

// ---- General-Purpose Read-Only Memory-Mapped File (`Fs.mmap` -> `Mmap`) ----
void* bs_fs_mmap(void* path_s) {
    const char* p = bs_str_cstr(path_s, NULL);
    if (!path_allowed(p, BS_POLICY_FS_READ, BS_POLICY_FS_READ_LEN)) {
        fprintf(stderr, "[SECURITY DENIED] Fs.mmap(`%s`) denied by brainstorm.toml\n", p);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    void* data = NULL;
    int64_t sz = 0;
    int64_t h1 = 0, h2 = 0;
#ifdef _WIN32
    HANDLE hFile = CreateFileA(p, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL | FILE_FLAG_SEQUENTIAL_SCAN, NULL);
    if (hFile == INVALID_HANDLE_VALUE) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("not found", 9));
    LARGE_INTEGER fsz;
    if (!GetFileSizeEx(hFile, &fsz) || fsz.QuadPart < 0) {
        CloseHandle(hFile);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("stat failed", 11));
    }
    sz = (int64_t)fsz.QuadPart;
    if (sz > 0) {
        HANDLE hMap = CreateFileMappingA(hFile, NULL, PAGE_READONLY, 0, 0, NULL);
        if (!hMap) {
            CloseHandle(hFile);
            return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("mmap failed", 11));
        }
        data = MapViewOfFile(hMap, FILE_MAP_READ, 0, 0, 0);
        if (!data) {
            CloseHandle(hMap);
            CloseHandle(hFile);
            return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("mapview failed", 14));
        }
        h1 = (int64_t)(uintptr_t)hMap;
        h2 = (int64_t)(uintptr_t)hFile;
    } else {
        CloseHandle(hFile);
    }
#else
    int fd = open(p, O_RDONLY);
    if (fd < 0) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("not found", 9));
    struct stat st;
    if (fstat(fd, &st) != 0 || st.st_size < 0) {
        close(fd);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("stat failed", 11));
    }
    sz = (int64_t)st.st_size;
    if (sz > 0) {
        void* mapped = mmap(NULL, (size_t)sz, PROT_READ, MAP_PRIVATE, fd, 0);
        close(fd);
        if (mapped == MAP_FAILED) {
            return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("mmap failed", 11));
        }
        data = mapped;
    } else {
        close(fd);
    }
#endif
    void* mm = bs_alloc_raw(BS_KIND_MMAP, 0, 32);
    int64_t* body = (int64_t*)((char*)mm + sizeof(BsHeader));
    body[0] = (int64_t)(uintptr_t)data;
    body[1] = sz;
    body[2] = h1;
    body[3] = h2;
    return bs_enum_new(1, (int64_t)(uintptr_t)mm);
}

int64_t bs_mmap_find_range(void* mm_ptr, void* sub_ptr, int64_t start, int64_t end) {
    if (!mm_ptr) return -1;
    int64_t* body = (int64_t*)((char*)mm_ptr + sizeof(BsHeader));
    const char* s = (const char*)(uintptr_t)body[0];
    int64_t slen = body[1];
    int64_t sublen = 0;
    const char* sub = bs_str_cstr(sub_ptr, &sublen);
    if (!s) return -1;
    if (start < 0) start = 0;
    if (end > slen) end = slen;
    if (sublen == 0) return (start <= end) ? start : -1;
    if (start + sublen > end) return -1;
    unsigned char first = (unsigned char)sub[0];
    if (sublen == 1) {
        const char* hit = (const char*)memchr(s + start, first, (size_t)(end - start));
        return hit ? (int64_t)(hit - s) : -1;
    }
    unsigned char last = (unsigned char)sub[sublen - 1];
    const char* cur = s + start;
    const char* limit = s + end - sublen + 1;
    while (cur < limit) {
        const char* hit = (const char*)memchr(cur, first, (size_t)(limit - cur));
        if (!hit) return -1;
        if ((unsigned char)hit[sublen - 1] == last &&
            (sublen == 2 || memcmp(hit + 1, sub + 1, (size_t)(sublen - 2)) == 0)) {
            return (int64_t)(hit - s);
        }
        cur = hit + 1;
    }
    return -1;
}

int64_t bs_mmap_find_byte(void* mm_ptr, int64_t byte_val, int64_t start, int64_t end) {
    if (!mm_ptr) return -1;
    int64_t* body = (int64_t*)((char*)mm_ptr + sizeof(BsHeader));
    const char* s = (const char*)(uintptr_t)body[0];
    int64_t slen = body[1];
    if (!s) return -1;
    if (start < 0) start = 0;
    if (end > slen) end = slen;
    if (end <= start) return -1;
    const char* hit = (const char*)memchr(s + start, (unsigned char)(byte_val & 0xFF), (size_t)(end - start));
    return hit ? (int64_t)(hit - s) : -1;
}

int64_t bs_mmap_count_byte(void* mm_ptr, int64_t byte_val, int64_t start, int64_t end) {
    if (!mm_ptr) return 0;
    int64_t* body = (int64_t*)((char*)mm_ptr + sizeof(BsHeader));
    const char* s = (const char*)(uintptr_t)body[0];
    int64_t slen = body[1];
    if (!s) return 0;
    if (start < 0) start = 0;
    if (end > slen) end = slen;
    if (end <= start) return 0;
    unsigned char target = (unsigned char)(byte_val & 0xFF);
    int64_t cnt = 0;
    const char* cur = s + start;
    const char* lim = s + end;
    while (cur < lim) {
        const char* hit = (const char*)memchr(cur, target, (size_t)(lim - cur));
        if (!hit) break;
        cnt++;
        cur = hit + 1;
    }
    return cnt;
}

void* bs_mmap_slice_str(void* mm_ptr, int64_t start, int64_t end) {
    if (!mm_ptr) return (void*)&BS_EMPTY_STR;
    int64_t* body = (int64_t*)((char*)mm_ptr + sizeof(BsHeader));
    const char* s = (const char*)(uintptr_t)body[0];
    int64_t slen = body[1];
    if (!s) return (void*)&BS_EMPTY_STR;
    if (start < 0) start = 0;
    if (end > slen) end = slen;
    if (end <= start) return (void*)&BS_EMPTY_STR;
    return bs_str_new(s + start, end - start);
}

static void ensure_parent_dirs(const char* path) {
    char tmp[1024];
    size_t n = strlen(path);
    if (n >= sizeof(tmp)) return;
    memcpy(tmp, path, n + 1);
    for (char* p = tmp + 1; *p; p++) {
        if (*p == '/' || *p == '\\') {
            char saved = *p;
            *p = '\0';
#ifdef _WIN32
            _mkdir(tmp);
#else
            mkdir(tmp, 0755);
#endif
            *p = saved;
        }
    }
}

void* bs_fs_write(void* path_s, void* data_s) {
    const char* p = bs_str_cstr(path_s, NULL);
    int64_t len = 0;
    const char* d = bs_str_cstr(data_s, &len);
    if (!path_allowed(p, BS_POLICY_FS_WRITE, BS_POLICY_FS_WRITE_LEN)) {
        fprintf(stderr, "[SECURITY DENIED] Fs.write_text(`%s`) denied by brainstorm.toml\n", p);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    if (g_dry_run) {
        printf("[dry-run] Fs.write_text -> %s (%lld bytes)\n", p, (long long)len);
        return bs_enum_new(1, 0);
    }
    ensure_parent_dirs(p);
    FILE* f = fopen(p, "wb");
    if (!f) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("write failed", 12));
    if (len > 0) fwrite(d, 1, (size_t)len, f);
    fclose(f);
    return bs_enum_new(1, 0);
}

void* bs_fs_append(void* path_s, void* data_s) {
    const char* p = bs_str_cstr(path_s, NULL);
    int64_t len = 0;
    const char* d = bs_str_cstr(data_s, &len);
    if (!path_allowed(p, BS_POLICY_FS_WRITE, BS_POLICY_FS_WRITE_LEN)) {
        fprintf(stderr, "[SECURITY DENIED] Fs.append_text(`%s`) denied by brainstorm.toml\n", p);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    if (g_dry_run) {
        printf("[dry-run] Fs.append_text -> %s (%lld bytes)\n", p, (long long)len);
        return bs_enum_new(1, 0);
    }
    ensure_parent_dirs(p);
    FILE* f = fopen(p, "ab");
    if (!f) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("append failed", 13));
    if (len > 0) fwrite(d, 1, (size_t)len, f);
    fflush(f);
    fclose(f);
    return bs_enum_new(1, 0);
}

void* bs_fs_read_bytes(void* path_s) {
    const char* p = bs_str_cstr(path_s, NULL);
    if (!path_allowed(p, BS_POLICY_FS_READ, BS_POLICY_FS_READ_LEN)) {
        fprintf(stderr, "[SECURITY DENIED] Fs.read_bytes(`%s`) denied by brainstorm.toml\n", p);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    FILE* f = fopen(p, "rb");
    if (!f) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("not found", 9));
    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    if (sz < 0) {
        fclose(f);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("read failed", 11));
    }
    fseek(f, 0, SEEK_SET);
    void* b = bs_alloc(BS_KIND_BYTES, (uint32_t)sz, sz);
    if (sz > 0) fread((char*)b + sizeof(BsHeader), 1, (size_t)sz, f);
    fclose(f);
    return bs_enum_new(1, (int64_t)(uintptr_t)b);
}

void* bs_fs_write_bytes(void* path_s, void* bytes_ptr) {
    const char* p = bs_str_cstr(path_s, NULL);
    int64_t len = bytes_ptr ? (int64_t)((BsHeader*)bytes_ptr)->meta : 0;
    if (!path_allowed(p, BS_POLICY_FS_WRITE, BS_POLICY_FS_WRITE_LEN)) {
        fprintf(stderr, "[SECURITY DENIED] Fs.write_bytes(`%s`) denied by brainstorm.toml\n", p);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    if (g_dry_run) {
        printf("[dry-run] Fs.write_bytes -> %s (%lld bytes)\n", p, (long long)len);
        return bs_enum_new(1, 0);
    }
    ensure_parent_dirs(p);
    FILE* f = fopen(p, "wb");
    if (!f) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("write failed", 12));
    if (len > 0) fwrite((char*)bytes_ptr + sizeof(BsHeader), 1, (size_t)len, f);
    fclose(f);
    return bs_enum_new(1, 0);
}

int8_t bs_fs_exists(void* path_s) {
    const char* p = bs_str_cstr(path_s, NULL);
    if (!path_allowed(p, BS_POLICY_FS_READ, BS_POLICY_FS_READ_LEN)) {
        g_security_denials++;
        return 0;
    }
    FILE* f = fopen(p, "rb");
    if (f) { fclose(f); return 1; }
    return 0;
}

int8_t bs_fs_is_dir(void* path_s) {
    const char* p = bs_str_cstr(path_s, NULL);
    char probe[1024];
    snprintf(probe, sizeof(probe), "%s/_", p);
    if (!path_allowed(p, BS_POLICY_FS_READ, BS_POLICY_FS_READ_LEN) &&
        !path_allowed(probe, BS_POLICY_FS_READ, BS_POLICY_FS_READ_LEN)) {
        g_security_denials++;
        return 0;
    }
#ifdef _WIN32
    DWORD attr = GetFileAttributesA(p);
    return (attr != INVALID_FILE_ATTRIBUTES && (attr & FILE_ATTRIBUTE_DIRECTORY)) ? 1 : 0;
#else
    struct stat st;
    return (stat(p, &st) == 0 && S_ISDIR(st.st_mode)) ? 1 : 0;
#endif
}

void* bs_fs_list_dir(void* path_s) {
    const char* p = bs_str_cstr(path_s, NULL);
    char probe[1024];
    snprintf(probe, sizeof(probe), "%s/_", p);
    if (!path_allowed(p, BS_POLICY_FS_READ, BS_POLICY_FS_READ_LEN) &&
        !path_allowed(probe, BS_POLICY_FS_READ, BS_POLICY_FS_READ_LEN)) {
        fprintf(stderr, "[SECURITY DENIED] Fs.list_dir(`%s`) denied by brainstorm.toml\n", p);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
#ifdef _WIN32
    char pattern[1024];
    snprintf(pattern, sizeof(pattern), "%s\\*", p);
    WIN32_FIND_DATAA ffd;
    HANDLE h = FindFirstFileA(pattern, &ffd);
    if (h == INVALID_HANDLE_VALUE) {
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("not found", 9));
    }
    void* list = bs_list_alloc(0);
    do {
        if (strcmp(ffd.cFileName, ".") == 0 || strcmp(ffd.cFileName, "..") == 0) continue;
        void* s = bs_str_new(ffd.cFileName, (int64_t)strlen(ffd.cFileName));
        void* next = bs_list_push(list, (int64_t)(uintptr_t)s);
        if (next != list) bs_dec_rc(list);
        list = next;
    } while (FindNextFileA(h, &ffd));
    FindClose(h);
#else
    DIR* d = opendir(p);
    if (!d) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("not found", 9));
    void* list = bs_list_alloc(0);
    struct dirent* ent;
    while ((ent = readdir(d)) != NULL) {
        if (strcmp(ent->d_name, ".") == 0 || strcmp(ent->d_name, "..") == 0) continue;
        void* s = bs_str_new(ent->d_name, (int64_t)strlen(ent->d_name));
        void* next = bs_list_push(list, (int64_t)(uintptr_t)s);
        if (next != list) bs_dec_rc(list);
        list = next;
    }
    closedir(d);
#endif
    return bs_enum_new(1, (int64_t)(uintptr_t)list);
}

void* bs_env_get(void* key_s) {
    const char* k = bs_str_cstr(key_s, NULL);
    int ok = 0;
    for (int64_t i = 0; i < BS_POLICY_ENV_LEN; i++) {
        if (strcmp(BS_POLICY_ENV[i], k) == 0) { ok = 1; break; }
    }
    if (!ok) {
        g_security_denials++;
        return bs_enum_new(0, 0);
    }
    const char* v = getenv(k);
    if (!v) return bs_enum_new(0, 0);
    return bs_enum_new(1, (int64_t)(uintptr_t)bs_str_new(v, (int64_t)strlen(v)));
}

void* bs_pkg_version(void) {
    const char* v = BS_PKG_VERSION ? BS_PKG_VERSION : "0.0.0";
    return bs_str_new(v, (int64_t)strlen(v));
}

void* bs_fs_mkdir(void* path_s) {
    const char* p = bs_str_cstr(path_s, NULL);
    char probe[1024];
    snprintf(probe, sizeof(probe), "%s/_", p);
    if (!path_allowed(p, BS_POLICY_FS_WRITE, BS_POLICY_FS_WRITE_LEN) &&
        !path_allowed(probe, BS_POLICY_FS_WRITE, BS_POLICY_FS_WRITE_LEN)) {
        fprintf(stderr, "[SECURITY DENIED] Fs.mkdir(`%s`) denied by brainstorm.toml\n", p);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    if (g_dry_run) {
        printf("[dry-run] Fs.mkdir -> %s\n", p);
        return bs_enum_new(1, 0);
    }
    ensure_parent_dirs(p);
#ifdef _WIN32
    int rc = _mkdir(p);
    if (rc != 0) {
        DWORD attr = GetFileAttributesA(p);
        if (attr == INVALID_FILE_ATTRIBUTES || !(attr & FILE_ATTRIBUTE_DIRECTORY)) {
            return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("mkdir failed", 12));
        }
    }
#else
    int rc = mkdir(p, 0755);
    if (rc != 0) {
        struct stat st;
        if (stat(p, &st) != 0 || !S_ISDIR(st.st_mode)) {
            return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("mkdir failed", 12));
        }
    }
#endif
    return bs_enum_new(1, 0);
}

void* bs_fs_remove(void* path_s) {
    const char* p = bs_str_cstr(path_s, NULL);
    if (!path_allowed(p, BS_POLICY_FS_WRITE, BS_POLICY_FS_WRITE_LEN)) {
        fprintf(stderr, "[SECURITY DENIED] Fs.remove(`%s`) denied by brainstorm.toml\n", p);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    if (g_dry_run) {
        printf("[dry-run] Fs.remove -> %s\n", p);
        return bs_enum_new(1, 0);
    }
    if (remove(p) == 0) return bs_enum_new(1, 0);
#ifdef _WIN32
    if (_rmdir(p) == 0) return bs_enum_new(1, 0);
#endif
    return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("remove failed", 13));
}

// ---- Capability-Enforced Subprocess Execution (`Proc.exec`) ----
static int proc_allowed(const char* cmd) {
    if (!cmd || !*cmd || strstr(cmd, "..") != NULL) return 0;
    for (int64_t i = 0; i < BS_POLICY_PROC_LEN; i++) {
        if (strcmp(BS_POLICY_PROC[i], "*") == 0 || strcmp(BS_POLICY_PROC[i], "**") == 0 || strcmp(BS_POLICY_PROC[i], cmd) == 0) return 1;
    }
    return 0;
}

static void sb_append(char** buf, size_t* len, size_t* cap, const char* s, size_t n) {
    if (!s || n == 0) return;
    if (*buf == NULL || *len + n + 1 > *cap) {
        size_t ncap = (*cap == 0) ? 256 : *cap;
        while (*len + n + 1 > ncap) ncap *= 2;
        char* nb = (char*)realloc(*buf, ncap);
        if (!nb) {
            fprintf(stderr, "[brainstorm] out of memory\n");
            exit(1);
        }
        *buf = nb;
        *cap = ncap;
    }
    memcpy(*buf + *len, s, n);
    *len += n;
    (*buf)[*len] = '\0';
}

#ifdef _WIN32
static void append_win_quoted(char** buf, size_t* len, size_t* cap, const char* arg) {
    int need_quotes = (*arg == '\0' || strchr(arg, ' ') != NULL || strchr(arg, '\t') != NULL || strchr(arg, '"') != NULL);
    if (!need_quotes) {
        sb_append(buf, len, cap, arg, strlen(arg));
        return;
    }
    sb_append(buf, len, cap, "\"", 1);
    size_t backslashes = 0;
    for (const char* p = arg; *p; p++) {
        if (*p == '\\') {
            backslashes++;
        } else if (*p == '"') {
            for (size_t k = 0; k < backslashes * 2 + 1; k++) sb_append(buf, len, cap, "\\", 1);
            sb_append(buf, len, cap, "\"", 1);
            backslashes = 0;
        } else {
            for (size_t k = 0; k < backslashes; k++) sb_append(buf, len, cap, "\\", 1);
            sb_append(buf, len, cap, p, 1);
            backslashes = 0;
        }
    }
    for (size_t k = 0; k < backslashes * 2; k++) sb_append(buf, len, cap, "\\", 1);
    sb_append(buf, len, cap, "\"", 1);
}
#endif

static int run_single_proc(const char* cmd, void* args_list, char** out_buf, size_t* out_len) {
    int64_t argc_extra = args_list ? (int64_t)((BsHeader*)args_list)->meta : 0;
    int64_t* items = args_list ? bs_list_data(args_list) : NULL;
    *out_buf = NULL;
    *out_len = 0;
#ifdef _WIN32
    char* cmdline = NULL;
    size_t clen = 0, ccap = 0;
    append_win_quoted(&cmdline, &clen, &ccap, cmd);
    for (int64_t i = 0; i < argc_extra; i++) {
        sb_append(&cmdline, &clen, &ccap, " ", 1);
        const char* a = bs_str_cstr((void*)(uintptr_t)items[i], NULL);
        append_win_quoted(&cmdline, &clen, &ccap, a);
    }
    SECURITY_ATTRIBUTES sa;
    memset(&sa, 0, sizeof(sa));
    sa.nLength = sizeof(sa);
    sa.bInheritHandle = TRUE;
    HANDLE hRead = NULL, hWrite = NULL;
    if (!CreatePipe(&hRead, &hWrite, &sa, 0)) {
        free(cmdline);
        size_t ocap = 0;
        sb_append(out_buf, out_len, &ocap, "pipe failed", 11);
        return 0;
    }
    SetHandleInformation(hRead, HANDLE_FLAG_INHERIT, 0);
    STARTUPINFOA si;
    PROCESS_INFORMATION pi;
    memset(&si, 0, sizeof(si));
    memset(&pi, 0, sizeof(pi));
    si.cb = sizeof(si);
    si.dwFlags = STARTF_USESTDHANDLES;
    si.hStdOutput = hWrite;
    si.hStdError = hWrite;
    si.hStdInput = GetStdHandle(STD_INPUT_HANDLE);
    BOOL ok = CreateProcessA(NULL, cmdline, NULL, NULL, TRUE, CREATE_NO_WINDOW, NULL, NULL, &si, &pi);
    CloseHandle(hWrite);
    free(cmdline);
    if (!ok) {
        CloseHandle(hRead);
        size_t ocap = 0;
        sb_append(out_buf, out_len, &ocap, "spawn failed", 12);
        return 0;
    }
    size_t ocap = 0;
    char chunk[4096];
    DWORD nread = 0;
    while (ReadFile(hRead, chunk, sizeof(chunk), &nread, NULL) && nread > 0) {
        sb_append(out_buf, out_len, &ocap, chunk, (size_t)nread);
    }
    CloseHandle(hRead);
    WaitForSingleObject(pi.hProcess, INFINITE);
    DWORD exit_code = 1;
    GetExitCodeProcess(pi.hProcess, &exit_code);
    CloseHandle(pi.hProcess);
    CloseHandle(pi.hThread);
    return exit_code == 0 ? 1 : 0;
#else
    int pipefd[2];
    if (pipe(pipefd) != 0) {
        size_t ocap = 0;
        sb_append(out_buf, out_len, &ocap, "pipe failed", 11);
        return 0;
    }
    fcntl(pipefd[0], F_SETFD, FD_CLOEXEC);
    fcntl(pipefd[1], F_SETFD, FD_CLOEXEC);
    char** argv_exec = (char**)calloc((size_t)(argc_extra + 2), sizeof(char*));
    if (!argv_exec) {
        close(pipefd[0]); close(pipefd[1]);
        size_t ocap = 0;
        sb_append(out_buf, out_len, &ocap, "oom", 3);
        return 0;
    }
    argv_exec[0] = (char*)cmd;
    for (int64_t i = 0; i < argc_extra; i++) {
        argv_exec[i + 1] = (char*)bs_str_cstr((void*)(uintptr_t)items[i], NULL);
    }
    posix_spawn_file_actions_t actions;
    posix_spawn_file_actions_init(&actions);
    posix_spawn_file_actions_adddup2(&actions, pipefd[1], STDOUT_FILENO);
    posix_spawn_file_actions_adddup2(&actions, pipefd[1], STDERR_FILENO);
    posix_spawn_file_actions_addclose(&actions, pipefd[0]);
    posix_spawn_file_actions_addclose(&actions, pipefd[1]);
    pid_t pid = 0;
    int sp_rc = posix_spawnp(&pid, cmd, &actions, NULL, argv_exec, environ);
    posix_spawn_file_actions_destroy(&actions);
    free(argv_exec);
    close(pipefd[1]);
    if (sp_rc != 0) {
        close(pipefd[0]);
        size_t ocap = 0;
        sb_append(out_buf, out_len, &ocap, "spawn failed", 12);
        return 0;
    }
    size_t ocap = 0;
    char chunk[4096];
    ssize_t nread;
    while ((nread = read(pipefd[0], chunk, sizeof(chunk))) > 0) {
        sb_append(out_buf, out_len, &ocap, chunk, (size_t)nread);
    }
    close(pipefd[0]);
    int status = 0;
    waitpid(pid, &status, 0);
    return (WIFEXITED(status) && WEXITSTATUS(status) == 0) ? 1 : 0;
#endif
}

void* bs_proc_exec_batch(void* cmd_s, void* arg_lists);

void* bs_proc_exec(void* cmd_s, void* args_list) {
    const char* cmd = bs_str_cstr(cmd_s, NULL);
    if (!proc_allowed(cmd)) {
        fprintf(stderr, "[SECURITY DENIED] Proc.exec(`%s`) denied by brainstorm.toml\n", cmd);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    int64_t argc_extra = args_list ? (int64_t)((BsHeader*)args_list)->meta : 0;
    if (argc_extra > 1) {
        int64_t* items = bs_list_data(args_list);
        const char* first = bs_str_cstr((void*)(uintptr_t)items[0], NULL);
        if (strcmp(first, "--bs-batch") == 0) {
            void* jobs = bs_list_alloc(0);
            void* cur = bs_list_alloc(0);
            for (int64_t i = 1; i < argc_extra; i++) {
                const char* s = bs_str_cstr((void*)(uintptr_t)items[i], NULL);
                if (strcmp(s, "--bs-next") == 0) {
                    if (((BsHeader*)cur)->meta > 0) {
                        void* nj = bs_list_push(jobs, (int64_t)(uintptr_t)cur);
                        if (nj != jobs) bs_dec_rc(jobs);
                        jobs = nj;
                        cur = bs_list_alloc(0);
                    }
                } else {
                    void* nc = bs_list_push(cur, items[i]);
                    if (nc != cur) bs_dec_rc(cur);
                    cur = nc;
                }
            }
            if (((BsHeader*)cur)->meta > 0) {
                void* nj = bs_list_push(jobs, (int64_t)(uintptr_t)cur);
                if (nj != jobs) bs_dec_rc(jobs);
                jobs = nj;
            } else {
                bs_dec_rc(cur);
            }
            void* res = bs_proc_exec_batch(cmd_s, jobs);
            int64_t jn = (int64_t)((BsHeader*)jobs)->meta;
            int64_t* jitems = bs_list_data(jobs);
            for (int64_t j = 0; j < jn; j++) bs_dec_rc((void*)(uintptr_t)jitems[j]);
            bs_dec_rc(jobs);
            return res;
        }
    }
    if (g_dry_run) {
        printf("[dry-run] Proc.exec -> %s (%lld args)\n", cmd, (long long)argc_extra);
        return bs_enum_new(1, (int64_t)(uintptr_t)bs_str_new("", 0));
    }
    char* out = NULL;
    size_t olen = 0;
    int ok = run_single_proc(cmd, args_list, &out, &olen);
    void* res_str = bs_str_new(out ? out : "", (int64_t)olen);
    free(out);
    return bs_enum_new(ok ? 1 : 0, (int64_t)(uintptr_t)res_str);
}

typedef struct {
    const char* cmd;
    int64_t* job_lists;
    int64_t n_jobs;
    volatile int64_t next_idx;
    char** errors;
    size_t* err_lens;
} ProcBatchCtx;

#ifdef _WIN32
static DWORD WINAPI proc_batch_worker(LPVOID arg) {
    ProcBatchCtx* ctx = (ProcBatchCtx*)arg;
    for (;;) {
        int64_t idx = InterlockedIncrement64(&ctx->next_idx) - 1;
        if (idx >= ctx->n_jobs) break;
        char* out = NULL;
        size_t olen = 0;
        int ok = run_single_proc(ctx->cmd, (void*)(uintptr_t)ctx->job_lists[idx], &out, &olen);
        if (!ok) {
            ctx->errors[idx] = out ? out : _strdup("process failed");
            ctx->err_lens[idx] = out ? olen : 14;
        } else {
            free(out);
        }
    }
    return 0;
}
#else
static void* proc_batch_worker(void* arg) {
    ProcBatchCtx* ctx = (ProcBatchCtx*)arg;
    for (;;) {
        int64_t idx = __sync_fetch_and_add(&ctx->next_idx, 1);
        if (idx >= ctx->n_jobs) break;
        char* out = NULL;
        size_t olen = 0;
        int ok = run_single_proc(ctx->cmd, (void*)(uintptr_t)ctx->job_lists[idx], &out, &olen);
        if (!ok) {
            if (out) {
                ctx->errors[idx] = out;
                ctx->err_lens[idx] = olen;
            } else {
                char* msg = (char*)malloc(15);
                if (msg) memcpy(msg, "process failed", 15);
                ctx->errors[idx] = msg;
                ctx->err_lens[idx] = 14;
            }
        } else {
            free(out);
        }
    }
    return NULL;
}
#endif

int64_t bs_par_num_cpus(void);

void* bs_proc_exec_batch(void* cmd_s, void* arg_lists) {
    const char* cmd = bs_str_cstr(cmd_s, NULL);
    if (!proc_allowed(cmd)) {
        fprintf(stderr, "[SECURITY DENIED] Proc.exec_batch(`%s`) denied by brainstorm.toml\n", cmd);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    int64_t n_jobs = arg_lists ? (int64_t)((BsHeader*)arg_lists)->meta : 0;
    if (n_jobs <= 0) return bs_enum_new(1, (int64_t)(uintptr_t)&BS_EMPTY_STR);
    if (g_dry_run) {
        printf("[dry-run] Proc.exec_batch -> %s (%lld jobs)\n", cmd, (long long)n_jobs);
        return bs_enum_new(1, (int64_t)(uintptr_t)&BS_EMPTY_STR);
    }
    int64_t* job_lists = bs_list_data(arg_lists);
    if (n_jobs == 1) {
        char* out = NULL;
        size_t olen = 0;
        int ok = run_single_proc(cmd, (void*)(uintptr_t)job_lists[0], &out, &olen);
        void* res_str = bs_str_new(out ? out : "", (int64_t)olen);
        free(out);
        return bs_enum_new(ok ? 1 : 0, (int64_t)(uintptr_t)res_str);
    }
    int64_t nthreads = bs_par_num_cpus();
    if (nthreads > 16) nthreads = 16;
    if (nthreads > n_jobs) nthreads = n_jobs;
    if (nthreads < 1) nthreads = 1;

    ProcBatchCtx ctx;
    ctx.cmd = cmd;
    ctx.job_lists = job_lists;
    ctx.n_jobs = n_jobs;
    ctx.next_idx = 0;
    ctx.errors = (char**)calloc((size_t)n_jobs, sizeof(char*));
    ctx.err_lens = (size_t*)calloc((size_t)n_jobs, sizeof(size_t));

#ifdef _WIN32
    HANDLE threads[16];
    int64_t launched = 0;
    for (int64_t t = 0; t < nthreads; t++) {
        HANDLE th = CreateThread(NULL, 0, proc_batch_worker, &ctx, 0, NULL);
        if (th) threads[launched++] = th;
    }
    if (launched > 0) {
        WaitForMultipleObjects((DWORD)launched, threads, TRUE, INFINITE);
        for (int64_t t = 0; t < launched; t++) CloseHandle(threads[t]);
    }
#else
    pthread_t threads[16];
    int64_t launched = 0;
    for (int64_t t = 0; t < nthreads; t++) {
        if (pthread_create(&threads[launched], NULL, proc_batch_worker, &ctx) == 0) {
            launched++;
        }
    }
    for (int64_t t = 0; t < launched; t++) pthread_join(threads[t], NULL);
#endif
    void* first_err = NULL;
    for (int64_t i = 0; i < n_jobs; i++) {
        if (ctx.errors[i]) {
            if (!first_err) {
                first_err = bs_str_new(ctx.errors[i], (int64_t)ctx.err_lens[i]);
            }
            free(ctx.errors[i]);
        }
    }
    free(ctx.errors);
    free(ctx.err_lens);
    if (first_err) return bs_enum_new(0, (int64_t)(uintptr_t)first_err);
    return bs_enum_new(1, (int64_t)(uintptr_t)&BS_EMPTY_STR);
}

// ---- Capability-Enforced Native HTTP (`Http.get`, `Http.post_json`) ----
static int http_url_allowed(const char* url) {
    if (!url) return 0;
    const char* host_start = NULL;
    if (strncmp(url, "https://", 8) == 0) host_start = url + 8;
    else if (strncmp(url, "http://", 7) == 0) host_start = url + 7;
    else return 0;
    const char* host_end = host_start;
    while (*host_end && *host_end != '/' && *host_end != '?' && *host_end != '#') {
        if (*host_end == '@' || *host_end == '\\' || (unsigned char)*host_end < 32) return 0;
        host_end++;
    }
    char host_port[512];
    size_t hplen = (size_t)(host_end - host_start);
    if (hplen == 0 || hplen >= sizeof(host_port)) return 0;
    memcpy(host_port, host_start, hplen);
    host_port[hplen] = '\0';
    char host_only[512];
    const char* colon = strchr(host_port, ':');
    size_t hlen = colon ? (size_t)(colon - host_port) : hplen;
    memcpy(host_only, host_port, hlen);
    host_only[hlen] = '\0';
    for (int64_t i = 0; i < BS_POLICY_HTTP_LEN; i++) {
        const char* pat = BS_POLICY_HTTP[i];
        if (glob_match(pat, host_port) || glob_match(pat, host_only)) {
            return 1;
        }
    }
    return 0;
}

static void* bs_http_request_impl(const char* method, void* url_s, void* headers_map, void* body_s) {
    const char* url = bs_str_cstr(url_s, NULL);
    if (!http_url_allowed(url)) {
        fprintf(stderr, "[SECURITY DENIED] Http.%s(`%s`) denied by brainstorm.toml\n", method, url);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    if (g_dry_run) {
        printf("[dry-run] Http.%s -> %s\n", method, url);
        return bs_enum_new(1, (int64_t)(uintptr_t)bs_str_new("", 0));
    }
#ifdef _WIN32
#ifndef BS_ENABLE_HTTP
    (void)headers_map; (void)body_s;
    return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("http disabled", 13));
#else
    int wlen = MultiByteToWideChar(CP_UTF8, 0, url, -1, NULL, 0);
    if (wlen <= 0) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("invalid url", 11));
    wchar_t* wurl = (wchar_t*)malloc((size_t)wlen * sizeof(wchar_t));
    MultiByteToWideChar(CP_UTF8, 0, url, -1, wurl, wlen);

    wchar_t host[256] = {0};
    wchar_t path[2048] = {0};
    wchar_t extra[1024] = {0};
    URL_COMPONENTSW uc;
    memset(&uc, 0, sizeof(uc));
    uc.dwStructSize = sizeof(uc);
    uc.lpszHostName = host; uc.dwHostNameLength = 256;
    uc.lpszUrlPath = path; uc.dwUrlPathLength = 2048;
    uc.lpszExtraInfo = extra; uc.dwExtraInfoLength = 1024;
    if (!WinHttpCrackUrl(wurl, 0, 0, &uc)) {
        free(wurl);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("invalid url", 11));
    }
    free(wurl);

    wchar_t full_path[3072];
    if (path[0] == 0) { path[0] = L'/'; path[1] = 0; }
    swprintf(full_path, 3072, L"%ls%ls", path, extra);

    HINTERNET hSession = WinHttpOpen(L"Brainstorm/0.1", WINHTTP_ACCESS_TYPE_DEFAULT_PROXY,
                                     WINHTTP_NO_PROXY_NAME, WINHTTP_NO_PROXY_BYPASS, 0);
    if (!hSession) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("http init failed", 16));
    HINTERNET hConnect = WinHttpConnect(hSession, host, uc.nPort, 0);
    if (!hConnect) {
        WinHttpCloseHandle(hSession);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("connect failed", 14));
    }
    DWORD flags = (uc.nScheme == INTERNET_SCHEME_HTTPS) ? WINHTTP_FLAG_SECURE : 0;
    wchar_t wmethod[32] = {0};
    MultiByteToWideChar(CP_UTF8, 0, method, -1, wmethod, 32);
    HINTERNET hRequest = WinHttpOpenRequest(hConnect, wmethod, full_path, NULL,
                                            WINHTTP_NO_REFERER, WINHTTP_DEFAULT_ACCEPT_TYPES, flags);
    if (!hRequest) {
        WinHttpCloseHandle(hConnect); WinHttpCloseHandle(hSession);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("request failed", 14));
    }

    // Build headers string from headers_map (and default Content-Type for non-empty body if absent)
    char* hdr_utf8 = NULL;
    size_t hlen = 0, hcap = 0;
    int has_ct = 0;
    if (headers_map) {
        int64_t* mb = (int64_t*)((char*)headers_map + sizeof(BsHeader));
        int64_t mcap = mb[1];
        void** ks = (void**)(uintptr_t)mb[2];
        int64_t* vs = (int64_t*)(uintptr_t)mb[3];
        for (int64_t i = 0; i < mcap; i++) {
            if (!ks[i] || ks[i] == BS_MAP_TOMBSTONE) continue;
            const char* k = bs_str_cstr(ks[i], NULL);
            const char* v = bs_str_cstr((void*)(uintptr_t)vs[i], NULL);
            if (strchr(k, '\r') || strchr(k, '\n') || strchr(v, '\r') || strchr(v, '\n')) continue;
            if (_stricmp(k, "Content-Type") == 0) has_ct = 1;
            sb_append(&hdr_utf8, &hlen, &hcap, k, strlen(k));
            sb_append(&hdr_utf8, &hlen, &hcap, ": ", 2);
            sb_append(&hdr_utf8, &hlen, &hcap, v, strlen(v));
            sb_append(&hdr_utf8, &hlen, &hcap, "\r\n", 2);
        }
    }
    int64_t blen = 0;
    const char* bdata = body_s ? bs_str_cstr(body_s, &blen) : NULL;
    if (bdata && blen > 0 && !has_ct) {
        sb_append(&hdr_utf8, &hlen, &hcap, "Content-Type: application/json\r\n", 32);
    }
    wchar_t* whdrs = NULL;
    if (hdr_utf8 && hlen > 0) {
        int whlen = MultiByteToWideChar(CP_UTF8, 0, hdr_utf8, -1, NULL, 0);
        whdrs = (wchar_t*)malloc((size_t)whlen * sizeof(wchar_t));
        MultiByteToWideChar(CP_UTF8, 0, hdr_utf8, -1, whdrs, whlen);
    }
    free(hdr_utf8);

    BOOL sent = WinHttpSendRequest(
        hRequest,
        whdrs ? whdrs : WINHTTP_NO_ADDITIONAL_HEADERS,
        whdrs ? (DWORD)-1 : 0,
        (bdata && blen > 0) ? (LPVOID)bdata : WINHTTP_NO_REQUEST_DATA,
        (DWORD)blen,
        (DWORD)blen,
        0);
    free(whdrs);
    if (!sent || !WinHttpReceiveResponse(hRequest, NULL)) {
        WinHttpCloseHandle(hRequest); WinHttpCloseHandle(hConnect); WinHttpCloseHandle(hSession);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("http send failed", 16));
    }
    DWORD status_code = 0;
    DWORD sc_size = sizeof(status_code);
    WinHttpQueryHeaders(hRequest, WINHTTP_QUERY_STATUS_CODE | WINHTTP_QUERY_FLAG_NUMBER,
                        WINHTTP_HEADER_NAME_BY_INDEX, &status_code, &sc_size, WINHTTP_NO_HEADER_INDEX);
    char* out = NULL;
    size_t olen = 0, ocap = 0;
    DWORD avail = 0;
    while (WinHttpQueryDataAvailable(hRequest, &avail) && avail > 0) {
        char* tmp = (char*)malloc(avail);
        if (!tmp) break;
        DWORD nread = 0;
        if (WinHttpReadData(hRequest, tmp, avail, &nread) && nread > 0) {
            sb_append(&out, &olen, &ocap, tmp, (size_t)nread);
        }
        free(tmp);
    }
    WinHttpCloseHandle(hRequest);
    WinHttpCloseHandle(hConnect);
    WinHttpCloseHandle(hSession);
    void* res_str = bs_str_new(out ? out : "", (int64_t)olen);
    free(out);
    int ok = (status_code >= 200 && status_code < 300);
    return bs_enum_new(ok ? 1 : 0, (int64_t)(uintptr_t)res_str);
#endif
#else
    int pipefd[2];
    if (pipe(pipefd) != 0) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("pipe failed", 11));
    pid_t pid = fork();
    if (pid == 0) {
        close(pipefd[0]);
        dup2(pipefd[1], STDOUT_FILENO);
        dup2(pipefd[1], STDERR_FILENO);
        close(pipefd[1]);
        int64_t mlen = headers_map ? ((int64_t*)((char*)headers_map + sizeof(BsHeader)))[0] : 0;
        char** argv_exec = (char**)calloc((size_t)(16 + mlen * 2), sizeof(char*));
        int idx = 0;
        argv_exec[idx++] = "curl";
        argv_exec[idx++] = "-sS";
        argv_exec[idx++] = "-f";
        argv_exec[idx++] = "-X";
        argv_exec[idx++] = (char*)method;
        int has_ct = 0;
        if (headers_map && mlen > 0) {
            int64_t* mb = (int64_t*)((char*)headers_map + sizeof(BsHeader));
            int64_t mcap = mb[1];
            void** ks = (void**)(uintptr_t)mb[2];
            int64_t* vs = (int64_t*)(uintptr_t)mb[3];
            for (int64_t i = 0; i < mcap; i++) {
                if (!ks[i] || ks[i] == BS_MAP_TOMBSTONE) continue;
                const char* k = bs_str_cstr(ks[i], NULL);
                const char* v = bs_str_cstr((void*)(uintptr_t)vs[i], NULL);
                if (strcasecmp(k, "Content-Type") == 0) has_ct = 1;
                size_t hn = strlen(k) + strlen(v) + 3;
                char* hline = (char*)malloc(hn);
                snprintf(hline, hn, "%s: %s", k, v);
                argv_exec[idx++] = "-H";
                argv_exec[idx++] = hline;
            }
        }
        int64_t blen = 0;
        const char* bdata = body_s ? bs_str_cstr(body_s, &blen) : NULL;
        if (bdata && blen > 0) {
            if (!has_ct) {
                argv_exec[idx++] = "-H";
                argv_exec[idx++] = "Content-Type: application/json";
            }
            argv_exec[idx++] = "-d";
            argv_exec[idx++] = (char*)bdata;
        }
        argv_exec[idx++] = (char*)url;
        execvp("curl", argv_exec);
        _exit(127);
    }
    close(pipefd[1]);
    char* out = NULL;
    size_t olen = 0, ocap = 0;
    char chunk[4096];
    ssize_t nread;
    while ((nread = read(pipefd[0], chunk, sizeof(chunk))) > 0) {
        sb_append(&out, &olen, &ocap, chunk, (size_t)nread);
    }
    close(pipefd[0]);
    int status = 0;
    waitpid(pid, &status, 0);
    int ok = (WIFEXITED(status) && WEXITSTATUS(status) == 0);
    void* res_str = bs_str_new(out ? out : "", (int64_t)olen);
    free(out);
    return bs_enum_new(ok ? 1 : 0, (int64_t)(uintptr_t)res_str);
#endif
}

void* bs_http_get(void* url_s) {
    return bs_http_request_impl("GET", url_s, NULL, NULL);
}

void* bs_http_post_json(void* url_s, void* body_s) {
    return bs_http_request_impl("POST", url_s, NULL, body_s);
}

void* bs_http_request_hdrs(void* method_s, void* url_s, void* headers_map, void* body_s) {
    const char* m = bs_str_cstr(method_s, NULL);
    return bs_http_request_impl(m, url_s, headers_map, body_s);
}

// ---- SHA-256, HMAC-SHA256, and KDF-SHA256 are implemented in pure Brainstorm: runtime/bs/crypto.bs ----

// ---- C-ABI FFI Helpers (exported when building `--lib`) ----
BS_EXPORT void* bs_cstr_to_str(const char* s) {
    if (!s) return bs_str_new("", 0);
    return bs_str_new(s, (int64_t)strlen(s));
}

BS_EXPORT const char* bs_str_to_cstr(void* s) {
    return bs_str_cstr(s, NULL);
}

BS_EXPORT void* bs_alloc_bytes(int64_t n) {
    return bs_alloc(BS_KIND_BYTES, (uint32_t)n, n);
}

BS_EXPORT void* bs_alloc_intbuf(int64_t n) {
    return bs_alloc(BS_KIND_INTBUF, (uint32_t)n, n * 8);
}

BS_EXPORT void* bs_alloc_floatbuf(int64_t n) {
    return bs_alloc(BS_KIND_FLOATBUF, (uint32_t)n, n * 8);
}

BS_EXPORT void* bs_buf_data(void* b) {
    if (!b) return NULL;
    return (void*)((char*)b + sizeof(BsHeader));
}

BS_EXPORT int64_t bs_buf_len(void* b) {
    if (!b) return 0;
    return (int64_t)((BsHeader*)b)->meta;
}

BS_EXPORT void bs_release(void* p) {
    bs_dec_rc(p);
}

// ---- Extended Bytes / IntBuf / FloatBuf / ByteBuf / SIMD / Par Primitives ----
void* bs_bytes_slice(void* b, int64_t start, int64_t end) {
    if (!b) return bs_alloc(BS_KIND_BYTES, 0, 0);
    int64_t len = (int64_t)((BsHeader*)b)->meta;
    if (start < 0) start = 0;
    if (end > len) end = len;
    if (end < start) end = start;
    int64_t n = end - start;
    void* out = bs_alloc(BS_KIND_BYTES, (uint32_t)n, n);
    if (n > 0) memcpy((char*)out + sizeof(BsHeader), (char*)b + sizeof(BsHeader) + start, (size_t)n);
    return out;
}

void* bs_bytes_append(void* a, void* b) {
    int64_t la = a ? (int64_t)((BsHeader*)a)->meta : 0;
    int64_t lb = b ? (int64_t)((BsHeader*)b)->meta : 0;
    int64_t total = la + lb;
    void* out = bs_alloc(BS_KIND_BYTES, (uint32_t)total, total);
    char* dst = (char*)out + sizeof(BsHeader);
    if (la > 0) memcpy(dst, (char*)a + sizeof(BsHeader), (size_t)la);
    if (lb > 0) memcpy(dst + la, (char*)b + sizeof(BsHeader), (size_t)lb);
    return out;
}

int64_t bs_bytes_read_i32(void* b, int64_t off) {
    if (!b) return 0;
    int64_t len = (int64_t)((BsHeader*)b)->meta;
    if (off < 0 || off + 4 > len) return 0;
    const uint8_t* p = (const uint8_t*)b + sizeof(BsHeader) + off;
    uint32_t u = (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
    return (int64_t)(int32_t)u;
}

void bs_bytes_write_i32(void* b, int64_t off, int64_t val) {
    if (!b) return;
    int64_t len = (int64_t)((BsHeader*)b)->meta;
    if (off < 0 || off + 4 > len) return;
    uint8_t* p = (uint8_t*)b + sizeof(BsHeader) + off;
    uint32_t u = (uint32_t)(int32_t)val;
    p[0] = (uint8_t)(u & 0xFF);
    p[1] = (uint8_t)((u >> 8) & 0xFF);
    p[2] = (uint8_t)((u >> 16) & 0xFF);
    p[3] = (uint8_t)((u >> 24) & 0xFF);
}

// IntBuf, FloatBuf, and ByteBuf are implemented in pure Brainstorm: runtime/bs/bytebuf.bs

// Auto-vectorizable SIMD kernels (LLVM -O3 lowers to AVX2/SSE4/NEON) with strict bounds checks
int64_t bs_simd_dot_i64(void* a_ib, void* b_ib, int64_t a_off, int64_t b_off, int64_t n) {
    if (!a_ib || !b_ib || n <= 0 || a_off < 0 || b_off < 0) return 0;
    int64_t la = (int64_t)((BsHeader*)a_ib)->meta;
    int64_t lb = (int64_t)((BsHeader*)b_ib)->meta;
    if (a_off > la || n > la - a_off || b_off > lb || n > lb - b_off) return 0;
    const int64_t* a = (const int64_t*)((const char*)a_ib + sizeof(BsHeader)) + a_off;
    const int64_t* b = (const int64_t*)((const char*)b_ib + sizeof(BsHeader)) + b_off;
    int64_t acc = 0;
    for (int64_t i = 0; i < n; i++) acc += a[i] * b[i];
    return acc;
}

int64_t bs_simd_sad_u8(void* a_bytes, void* b_bytes, int64_t a_off, int64_t b_off, int64_t n) {
    if (!a_bytes || !b_bytes || n <= 0 || a_off < 0 || b_off < 0) return 0;
    int64_t la = (int64_t)((BsHeader*)a_bytes)->meta;
    int64_t lb = (int64_t)((BsHeader*)b_bytes)->meta;
    if (a_off > la || n > la - a_off || b_off > lb || n > lb - b_off) return 0;
    const uint8_t* a = (const uint8_t*)((const char*)a_bytes + sizeof(BsHeader)) + a_off;
    const uint8_t* b = (const uint8_t*)((const char*)b_bytes + sizeof(BsHeader)) + b_off;
    int64_t acc = 0;
    for (int64_t i = 0; i < n; i++) {
        int64_t d = (int64_t)a[i] - (int64_t)b[i];
        acc += (d < 0) ? -d : d;
    }
    return acc;
}

void bs_simd_add_i64(void* a_ib, void* b_ib, void* out_ib, int64_t n) {
    if (!a_ib || !b_ib || !out_ib || n <= 0) return;
    int64_t la = (int64_t)((BsHeader*)a_ib)->meta;
    int64_t lb = (int64_t)((BsHeader*)b_ib)->meta;
    int64_t lo = (int64_t)((BsHeader*)out_ib)->meta;
    if (n > la || n > lb || n > lo) return;
    const int64_t* a = (const int64_t*)((const char*)a_ib + sizeof(BsHeader));
    const int64_t* b = (const int64_t*)((const char*)b_ib + sizeof(BsHeader));
    int64_t* o = (int64_t*)((char*)out_ib + sizeof(BsHeader));
    for (int64_t i = 0; i < n; i++) o[i] = a[i] + b[i];
}

int64_t bs_par_num_cpus(void) {
#ifdef _WIN32
    SYSTEM_INFO si;
    GetSystemInfo(&si);
    return (int64_t)(si.dwNumberOfProcessors > 0 ? si.dwNumberOfProcessors : 1);
#else
    long n = sysconf(_SC_NPROCESSORS_ONLN);
    return (int64_t)(n > 0 ? n : 1);
#endif
}

// StrBuf (bs_strbuf_*), BitSet (bs_bitset_*), and IntMap (bs_intmap_*) are implemented in pure Brainstorm: runtime/bs/{strbuf,bitset,intmap}.bs

// ---- Multithreaded Par.map_int Worker Pool ----
typedef struct {
    const int64_t* src;
    int64_t* dst;
    int64_t start;
    int64_t end;
    int64_t (*fn)(int64_t);
} ParSlice;

#ifdef _WIN32
static DWORD WINAPI par_worker_win(LPVOID arg) {
    ParSlice* s = (ParSlice*)arg;
    for (int64_t i = s->start; i < s->end; i++) s->dst[i] = s->fn(s->src[i]);
    return 0;
}
#else
static void* par_worker_posix(void* arg) {
    ParSlice* s = (ParSlice*)arg;
    for (int64_t i = s->start; i < s->end; i++) s->dst[i] = s->fn(s->src[i]);
    return NULL;
}
#endif

void* bs_par_map_int(void* list, int64_t (*fn)(int64_t)) {
    int64_t n = list ? (int64_t)((BsHeader*)list)->meta : 0;
    void* out = bs_list_alloc(n);
    if (n <= 0 || !fn) return out;
    const int64_t* src = bs_list_data(list);
    int64_t* dst = bs_list_data(out);
    int64_t nthreads = bs_par_num_cpus();
    if (nthreads > 8) nthreads = 8;
    if (n < 64 || nthreads <= 1) {
        for (int64_t i = 0; i < n; i++) dst[i] = fn(src[i]);
        return out;
    }
    ParSlice slices[8];
    int64_t chunk = (n + nthreads - 1) / nthreads;
    int64_t launched = 0;
#ifdef _WIN32
    HANDLE threads[8];
    for (int64_t t = 0; t < nthreads; t++) {
        int64_t st = t * chunk;
        if (st >= n) break;
        int64_t en = st + chunk;
        if (en > n) en = n;
        slices[t] = (ParSlice){ src, dst, st, en, fn };
        threads[launched++] = CreateThread(NULL, 0, par_worker_win, &slices[t], 0, NULL);
    }
    WaitForMultipleObjects((DWORD)launched, threads, TRUE, INFINITE);
    for (int64_t t = 0; t < launched; t++) CloseHandle(threads[t]);
#else
    pthread_t threads[8];
    for (int64_t t = 0; t < nthreads; t++) {
        int64_t st = t * chunk;
        if (st >= n) break;
        int64_t en = st + chunk;
        if (en > n) en = n;
        slices[t] = (ParSlice){ src, dst, st, en, fn };
        pthread_create(&threads[launched++], NULL, par_worker_posix, &slices[t]);
    }
    for (int64_t t = 0; t < launched; t++) pthread_join(threads[t], NULL);
#endif
    return out;
}

typedef struct {
    int64_t tid;
    int64_t n_workers;
    void* ctx;
    int64_t (*fn)(int64_t, int64_t, void*);
    int64_t* out_slot;
} ParWorkerArg;

#ifdef _WIN32
static DWORD WINAPI par_gen_worker_win(LPVOID p) {
    ParWorkerArg* a = (ParWorkerArg*)p;
    *(a->out_slot) = a->fn(a->tid, a->n_workers, a->ctx);
    return 0;
}
#else
static void* par_gen_worker_posix(void* p) {
    ParWorkerArg* a = (ParWorkerArg*)p;
    *(a->out_slot) = a->fn(a->tid, a->n_workers, a->ctx);
    return NULL;
}
#endif

void* bs_par_run_workers(int64_t n_workers, void* ctx, int64_t (*fn)(int64_t, int64_t, void*)) {
    if (n_workers <= 0) n_workers = 1;
    if (n_workers > 16) n_workers = 16;
    void* out = bs_list_alloc(n_workers);
    if (!fn) return out;
    int64_t* dst = bs_list_data(out);
    if (n_workers == 1) {
        dst[0] = fn(0, 1, ctx);
        return out;
    }
    ParWorkerArg args[16];
#ifdef _WIN32
    HANDLE threads[16];
    for (int64_t t = 0; t < n_workers; t++) {
        args[t] = (ParWorkerArg){ t, n_workers, ctx, fn, &dst[t] };
        threads[t] = CreateThread(NULL, 0, par_gen_worker_win, &args[t], 0, NULL);
    }
    WaitForMultipleObjects((DWORD)n_workers, threads, TRUE, INFINITE);
    for (int64_t t = 0; t < n_workers; t++) CloseHandle(threads[t]);
#else
    pthread_t threads[16];
    for (int64_t t = 0; t < n_workers; t++) {
        args[t] = (ParWorkerArg){ t, n_workers, ctx, fn, &dst[t] };
        pthread_create(&threads[t], NULL, par_gen_worker_posix, &args[t]);
    }
    for (int64_t t = 0; t < n_workers; t++) pthread_join(threads[t], NULL);
#endif
    return out;
}

int64_t bs_simd_dot_i8(void* a_bytes, void* b_bytes, int64_t a_off, int64_t b_off, int64_t n) {
    if (!a_bytes || !b_bytes || n <= 0 || a_off < 0 || b_off < 0) return 0;
    int64_t la = (int64_t)((BsHeader*)a_bytes)->meta;
    int64_t lb = (int64_t)((BsHeader*)b_bytes)->meta;
    if (a_off > la || n > la - a_off || b_off > lb || n > lb - b_off) return 0;
    const int8_t* a = (const int8_t*)((const char*)a_bytes + sizeof(BsHeader)) + a_off;
    const int8_t* b = (const int8_t*)((const char*)b_bytes + sizeof(BsHeader)) + b_off;
    int64_t acc = 0;
    for (int64_t i = 0; i < n; i++) acc += (int64_t)a[i] * (int64_t)b[i];
    return acc;
}

double bs_simd_dot_f64(void* a_fb, void* b_fb, int64_t a_off, int64_t b_off, int64_t n) {
    if (!a_fb || !b_fb || n <= 0 || a_off < 0 || b_off < 0) return 0.0;
    int64_t la = (int64_t)((BsHeader*)a_fb)->meta;
    int64_t lb = (int64_t)((BsHeader*)b_fb)->meta;
    if (a_off > la || n > la - a_off || b_off > lb || n > lb - b_off) return 0.0;
    const double* a = (const double*)((const char*)a_fb + sizeof(BsHeader)) + a_off;
    const double* b = (const double*)((const char*)b_fb + sizeof(BsHeader)) + b_off;
    double acc = 0.0;
    for (int64_t i = 0; i < n; i++) acc += a[i] * b[i];
    return acc;
}

double bs_simd_l2_f64(void* a_fb, void* b_fb, int64_t a_off, int64_t b_off, int64_t n) {
    if (!a_fb || !b_fb || n <= 0 || a_off < 0 || b_off < 0) return 0.0;
    int64_t la = (int64_t)((BsHeader*)a_fb)->meta;
    int64_t lb = (int64_t)((BsHeader*)b_fb)->meta;
    if (a_off > la || n > la - a_off || b_off > lb || n > lb - b_off) return 0.0;
    const double* a = (const double*)((const char*)a_fb + sizeof(BsHeader)) + a_off;
    const double* b = (const double*)((const char*)b_fb + sizeof(BsHeader)) + b_off;
    double acc = 0.0;
    for (int64_t i = 0; i < n; i++) {
        double d = a[i] - b[i];
        acc += d * d;
    }
    return acc;
}

// bs_crypto_hmac_sha256 and bs_crypto_kdf_sha256 are implemented in runtime/bs/crypto.bs

void* bs_crypto_random_hex(int64_t n_bytes) {
    if (n_bytes <= 0) return bs_str_new("", 0);
    if (n_bytes > 1024) n_bytes = 1024;
    uint8_t raw[1024];
#ifdef _WIN32
    typedef BOOLEAN (WINAPI *RtlGenRandomFn)(PVOID, ULONG);
    static RtlGenRandomFn rtl_rand = NULL;
    if (!rtl_rand) {
        HMODULE adv = LoadLibraryA("advapi32.dll");
        if (adv) rtl_rand = (RtlGenRandomFn)(uintptr_t)GetProcAddress(adv, "SystemFunction036");
    }
    if (!rtl_rand || !rtl_rand(raw, (ULONG)n_bytes)) {
        fprintf(stderr, "[brainstorm] OS CSPRNG failed\n");
        exit(1);
    }
#else
    FILE* ur = fopen("/dev/urandom", "rb");
    if (!ur || fread(raw, 1, (size_t)n_bytes, ur) != (size_t)n_bytes) {
        if (ur) fclose(ur);
        fprintf(stderr, "[brainstorm] /dev/urandom failed\n");
        exit(1);
    }
    fclose(ur);
#endif
    char hex[2049];
    for (int64_t i = 0; i < n_bytes; i++) {
        snprintf(hex + i * 2, 3, "%02x", (unsigned)raw[i]);
    }
    return bs_str_new(hex, n_bytes * 2);
}

// ---- TCP Socket Primitives (`Net.listen` / `accept` / `read` / `write` / `close`) ----
void* bs_net_listen_addr(void* host_s, int64_t port) {
#ifdef BS_ENABLE_NET
    if (!BS_POLICY_NET) {
        fprintf(stderr, "[SECURITY DENIED] Net.listen_addr(%lld) denied by brainstorm.toml\n", (long long)port);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    const char* host = bs_str_cstr(host_s, NULL);
#ifdef _WIN32
    static int wsa_init2 = 0;
    if (!wsa_init2) {
        WSADATA wd;
        if (WSAStartup(MAKEWORD(2, 2), &wd) != 0) {
            return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("wsa startup failed", 18));
        }
        wsa_init2 = 1;
    }
    SOCKET fd = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
    if (fd == INVALID_SOCKET) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("socket failed", 13));
    BOOL opt = TRUE;
    setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, (const char*)&opt, sizeof(opt));
#else
    int fd = socket(AF_INET, SOCK_STREAM, 0);
    if (fd < 0) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("socket failed", 13));
    int opt = 1;
    setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &opt, sizeof(opt));
#endif
    struct sockaddr_in addr;
    memset(&addr, 0, sizeof(addr));
    addr.sin_family = AF_INET;
    if (!host || strcmp(host, "0.0.0.0") == 0 || strcmp(host, "*") == 0) {
        addr.sin_addr.s_addr = htonl(INADDR_ANY);
    } else if (strcmp(host, "127.0.0.1") == 0 || strcmp(host, "localhost") == 0) {
        addr.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
    } else {
        inet_pton(AF_INET, host, &addr.sin_addr);
    }
    addr.sin_port = htons((uint16_t)port);
    if (bind(fd, (struct sockaddr*)&addr, sizeof(addr)) != 0 || listen(fd, 16) != 0) {
#ifdef _WIN32
        closesocket(fd);
#else
        close(fd);
#endif
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("bind/listen failed", 18));
    }
    return bs_enum_new(1, (int64_t)fd);
#else
    (void)host_s; (void)port;
    return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("net not enabled", 15));
#endif
}

void* bs_net_listen(int64_t port) {
#ifdef BS_ENABLE_NET
    if (!BS_POLICY_NET) {
        fprintf(stderr, "[SECURITY DENIED] Net.listen(%lld) denied by brainstorm.toml\n", (long long)port);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
#ifdef _WIN32
    static int wsa_init = 0;
    if (!wsa_init) {
        WSADATA wd;
        if (WSAStartup(MAKEWORD(2, 2), &wd) != 0) {
            return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("wsa startup failed", 18));
        }
        wsa_init = 1;
    }
    SOCKET fd = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
    if (fd == INVALID_SOCKET) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("socket failed", 13));
    BOOL opt = TRUE;
    setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, (const char*)&opt, sizeof(opt));
#else
    int fd = socket(AF_INET, SOCK_STREAM, 0);
    if (fd < 0) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("socket failed", 13));
    int opt = 1;
    setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &opt, sizeof(opt));
#endif
    struct sockaddr_in addr;
    memset(&addr, 0, sizeof(addr));
    addr.sin_family = AF_INET;
    addr.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
    addr.sin_port = htons((uint16_t)port);
    if (bind(fd, (struct sockaddr*)&addr, sizeof(addr)) != 0 || listen(fd, 16) != 0) {
#ifdef _WIN32
        closesocket(fd);
#else
        close(fd);
#endif
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("bind/listen failed", 18));
    }
    return bs_enum_new(1, (int64_t)fd);
#else
    return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("net not enabled", 15));
#endif
}

void* bs_net_accept(int64_t server_fd) {
#ifdef BS_ENABLE_NET
    if (!BS_POLICY_NET) {
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
#ifdef _WIN32
    SOCKET cfd = accept((SOCKET)server_fd, NULL, NULL);
    if (cfd == INVALID_SOCKET) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("accept failed", 13));
    return bs_enum_new(1, (int64_t)cfd);
#else
    int cfd = accept((int)server_fd, NULL, NULL);
    if (cfd < 0) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("accept failed", 13));
    return bs_enum_new(1, (int64_t)cfd);
#endif
#else
    (void)server_fd;
    return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("net not enabled", 15));
#endif
}

void* bs_net_read(int64_t client_fd, int64_t max_bytes) {
#ifdef BS_ENABLE_NET
    if (!BS_POLICY_NET) {
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    if (max_bytes <= 0) max_bytes = 4096;
    if (max_bytes > 1048576) max_bytes = 1048576;
    char* buf = (char*)malloc((size_t)max_bytes + 1);
    if (!buf) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("oom", 3));
#ifdef _WIN32
    int n = recv((SOCKET)client_fd, buf, (int)max_bytes, 0);
#else
    int n = (int)recv((int)client_fd, buf, (size_t)max_bytes, 0);
#endif
    if (n < 0) {
        free(buf);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("recv failed", 11));
    }
    void* s = bs_str_new(buf, (int64_t)n);
    free(buf);
    return bs_enum_new(1, (int64_t)(uintptr_t)s);
#else
    (void)client_fd; (void)max_bytes;
    return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("net not enabled", 15));
#endif
}

void* bs_net_write(int64_t client_fd, void* data_s) {
#ifdef BS_ENABLE_NET
    if (!BS_POLICY_NET) {
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    int64_t len = 0;
    const char* d = bs_str_cstr(data_s, &len);
    int64_t sent = 0;
    while (sent < len) {
#ifdef _WIN32
        int n = send((SOCKET)client_fd, d + sent, (int)(len - sent), 0);
#else
        int n = (int)send((int)client_fd, d + sent, (size_t)(len - sent), 0);
#endif
        if (n <= 0) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("send failed", 11));
        sent += n;
    }
    return bs_enum_new(1, 0);
#else
    (void)client_fd; (void)data_s;
    return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("net not enabled", 15));
#endif
}

void bs_net_close(int64_t fd) {
#ifdef BS_ENABLE_NET
#ifdef _WIN32
    closesocket((SOCKET)fd);
#else
    close((int)fd);
#endif
#else
    (void)fd;
#endif
}

void* bs_net_connect(void* host_s, int64_t port) {
#ifdef BS_ENABLE_NET
    if (!BS_POLICY_NET) {
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    if (port < 1 || port > 65535) {
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("invalid port", 12));
    }
#ifdef _WIN32
    static int wsa_init = 0;
    if (!wsa_init) {
        WSADATA wsa;
        WSAStartup(MAKEWORD(2, 2), &wsa);
        wsa_init = 1;
    }
#endif
    int64_t hlen = 0;
    const char* host = bs_str_cstr(host_s, &hlen);
    char hbuf[256];
    if (hlen <= 0 || hlen >= 255) {
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("invalid host", 12));
    }
    memcpy(hbuf, host, (size_t)hlen);
    hbuf[hlen] = '\0';
    char pbuf[16];
    snprintf(pbuf, sizeof(pbuf), "%lld", (long long)port);
    struct addrinfo hints, *res = NULL;
    memset(&hints, 0, sizeof(hints));
    hints.ai_family = AF_INET;
    hints.ai_socktype = SOCK_STREAM;
    if (getaddrinfo(hbuf, pbuf, &hints, &res) != 0 || !res) {
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("resolve failed", 14));
    }
#ifdef _WIN32
    SOCKET s = socket(res->ai_family, res->ai_socktype, res->ai_protocol);
    if (s == INVALID_SOCKET) {
        freeaddrinfo(res);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("socket failed", 13));
    }
    if (connect(s, res->ai_addr, (int)res->ai_addrlen) != 0) {
        closesocket(s);
        freeaddrinfo(res);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("connect failed", 14));
    }
    freeaddrinfo(res);
    return bs_enum_new(1, (int64_t)s);
#else
    int s = socket(res->ai_family, res->ai_socktype, res->ai_protocol);
    if (s < 0) {
        freeaddrinfo(res);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("socket failed", 13));
    }
    if (connect(s, res->ai_addr, res->ai_addrlen) != 0) {
        close(s);
        freeaddrinfo(res);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("connect failed", 14));
    }
    freeaddrinfo(res);
    return bs_enum_new(1, (int64_t)s);
#endif
#else
    (void)host_s; (void)port;
    return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("net not enabled", 15));
#endif
}

void* bs_net_read_bytes(int64_t client_fd, int64_t max_bytes) {
#ifdef BS_ENABLE_NET
    if (!BS_POLICY_NET) {
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    if (max_bytes <= 0 || max_bytes > 16777216) max_bytes = 65536;
    char* buf = (char*)malloc((size_t)max_bytes);
    if (!buf) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("oom", 3));
#ifdef _WIN32
    int n = recv((SOCKET)client_fd, buf, (int)max_bytes, 0);
#else
    int n = (int)recv((int)client_fd, buf, (size_t)max_bytes, 0);
#endif
    if (n < 0) {
        free(buf);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("recv failed", 11));
    }
    void* bs = bs_alloc(BS_KIND_BYTES, (uint32_t)n, (int64_t)n);
    if (n > 0) {
        memcpy((uint8_t*)((BsHeader*)bs + 1), buf, (size_t)n);
    }
    free(buf);
    return bs_enum_new(1, (int64_t)(uintptr_t)bs);
#else
    (void)client_fd; (void)max_bytes;
    return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("net not enabled", 15));
#endif
}

void* bs_net_write_bytes(int64_t client_fd, void* data_b) {
#ifdef BS_ENABLE_NET
    if (!BS_POLICY_NET) {
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    BsHeader* hdr = (BsHeader*)data_b;
    int64_t len = hdr ? (int64_t)hdr->meta : 0;
    const char* d = hdr ? (const char*)(hdr + 1) : "";
    int64_t sent = 0;
    while (sent < len) {
#ifdef _WIN32
        int n = send((SOCKET)client_fd, d + sent, (int)(len - sent), 0);
#else
        int n = (int)send((int)client_fd, d + sent, (size_t)(len - sent), 0);
#endif
        if (n <= 0) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("send failed", 11));
        sent += n;
    }
    return bs_enum_new(1, 0);
#else
    (void)client_fd; (void)data_b;
    return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("net not enabled", 15));
#endif
}

#ifdef BS_ENABLE_NET
typedef struct {
    int64_t (*handler)(int64_t);
    int64_t client_fd;
} BsNetTask;

#ifdef _WIN32
static DWORD WINAPI bs_net_worker(LPVOID arg) {
    BsNetTask* t = (BsNetTask*)arg;
    int64_t (*fn)(int64_t) = t->handler;
    int64_t cfd = t->client_fd;
    free(t);
    fn(cfd);
    return 0;
}
#else
static void* bs_net_worker(void* arg) {
    BsNetTask* t = (BsNetTask*)arg;
    int64_t (*fn)(int64_t) = t->handler;
    int64_t cfd = t->client_fd;
    free(t);
    fn(cfd);
    return NULL;
}
#endif
#endif

int64_t bs_net_serve(int64_t server_fd, void* handler_fn) {
#ifdef BS_ENABLE_NET
    if (!BS_POLICY_NET) {
        g_security_denials++;
        return 1;
    }
    int64_t (*fn)(int64_t) = (int64_t (*)(int64_t))handler_fn;
    for (;;) {
#ifdef _WIN32
        SOCKET c = accept((SOCKET)server_fd, NULL, NULL);
        if (c == INVALID_SOCKET) break;
        BsNetTask* task = (BsNetTask*)malloc(sizeof(BsNetTask));
        if (!task) { closesocket(c); continue; }
        task->handler = fn;
        task->client_fd = (int64_t)c;
        HANDLE th = CreateThread(NULL, 0, bs_net_worker, task, 0, NULL);
        if (th) { CloseHandle(th); } else { free(task); closesocket(c); }
#else
        int c = accept((int)server_fd, NULL, NULL);
        if (c < 0) break;
        BsNetTask* task = (BsNetTask*)malloc(sizeof(BsNetTask));
        if (!task) { close(c); continue; }
        task->handler = fn;
        task->client_fd = (int64_t)c;
        pthread_t th;
        if (pthread_create(&th, NULL, bs_net_worker, task) == 0) {
            pthread_detach(th);
        } else {
            free(task);
            close(c);
        }
#endif
    }
    return 0;
#else
    (void)server_fd; (void)handler_fn;
    return 1;
#endif
}

#ifndef BS_BUILD_LIB
#ifdef _WIN32
static DWORD WINAPI bs_watchdog_thread(LPVOID arg) {
    int64_t ms = *(int64_t*)arg;
    free(arg);
    Sleep((DWORD)ms);
    fprintf(stderr, "[TIMEOUT] execution exceeded %lldms\n", (long long)ms);
    _exit(124);
    return 0;
}
#else
static void* bs_watchdog_thread(void* arg) {
    int64_t ms = *(int64_t*)arg;
    free(arg);
    struct timespec ts;
    ts.tv_sec = (time_t)(ms / 1000);
    ts.tv_nsec = (long)((ms % 1000) * 1000000LL);
    nanosleep(&ts, NULL);
    fprintf(stderr, "[TIMEOUT] execution exceeded %lldms\n", (long long)ms);
    _exit(124);
    return NULL;
}
#endif

static void bs_start_watchdog_if_set(void) {
    const char* env_ms = getenv("BS_TEST_TIMEOUT_MS");
    if (!env_ms || !env_ms[0]) return;
    int64_t ms = strtoll(env_ms, NULL, 10);
    if (ms <= 0) return;
    int64_t* arg = (int64_t*)malloc(sizeof(int64_t));
    if (!arg) return;
    *arg = ms;
#ifdef _WIN32
    HANDLE th = CreateThread(NULL, 0, bs_watchdog_thread, arg, 0, NULL);
    if (th) CloseHandle(th); else free(arg);
#else
    pthread_t th;
    if (pthread_create(&th, NULL, bs_watchdog_thread, arg) == 0) pthread_detach(th);
    else free(arg);
#endif
}

// Entrypoint bridge: calls user's compiled `bs_main()`
extern int64_t bs_main(void);

int main(int argc, char** argv) {
#ifdef _WIN32
    SetConsoleOutputCP(CP_UTF8);
#endif
    bs_init_ascii_chars();
    g_argc = argc;
    g_argv = argv;
    const char* dr = getenv("BS_DRY_RUN");
    if (dr && strcmp(dr, "1") == 0) g_dry_run = 1;
    bs_start_watchdog_if_set();
    int64_t rc = bs_main();
    if (g_security_denials > 0) return 101;
    return (int)rc;
}
#endif

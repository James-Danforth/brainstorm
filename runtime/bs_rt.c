// Brainstorm v2 Native Runtime (C99) â€” Perceus ARC + Flat Buffers + Stdlib + Capability Sandbox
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
        hdr->rc += 1;
    }
}

void bs_dec_rc(void* ptr) {
    if (!ptr) return;
    BsHeader* hdr = (BsHeader*)ptr;
    if (hdr->rc <= 0) return; // immortal or already zero
    hdr->rc -= 1;
    if (hdr->rc == 0) {
        if (hdr->kind == BS_KIND_ENUM2) {
            if (g_enum_pool_top < BS_ENUM_POOL_MAX) {
                g_enum_pool[g_enum_pool_top++] = hdr;
                return;
            }
            free(hdr);
            return;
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
static inline int64_t* bs_list_data(void* list_ptr) {
    int64_t* body = (int64_t*)((char*)list_ptr + sizeof(BsHeader));
    return (int64_t*)(uintptr_t)body[1];
}

void* bs_list_alloc(int64_t len) {
    if (len <= 0) {
        void* l = bs_alloc_raw(BS_KIND_LIST, 0, 16);
        int64_t* body = (int64_t*)((char*)l + sizeof(BsHeader));
        body[0] = 0;
        body[1] = 0;
        return l;
    }
    int64_t cap = (len > 4) ? len : 4;
    void* l = bs_alloc_raw(BS_KIND_LIST, (uint32_t)len, 16);
    int64_t* body = (int64_t*)((char*)l + sizeof(BsHeader));
    int64_t* data = (int64_t*)calloc((size_t)cap, sizeof(int64_t));
    body[0] = cap;
    body[1] = (int64_t)(uintptr_t)data;
    return l;
}

void* bs_list_push(void* list_ptr, int64_t val) {
    if (list_ptr && ((BsHeader*)list_ptr)->rc == 1) {
        BsHeader* hdr = (BsHeader*)list_ptr;
        int64_t len = (int64_t)hdr->meta;
        int64_t* body = (int64_t*)(hdr + 1);
        int64_t cap = body[0];
        int64_t* data = (int64_t*)(uintptr_t)body[1];
        if (len >= cap) {
            int64_t ncap = (cap > 0) ? cap * 2 : 4;
            int64_t* ndata = (int64_t*)realloc(data, (size_t)ncap * sizeof(int64_t));
            if (!ndata) { fprintf(stderr, "[brainstorm] out of memory\n"); exit(1); }
            data = ndata;
            body[0] = ncap;
            body[1] = (int64_t)(uintptr_t)data;
        }
        data[len] = val;
        hdr->meta = (uint32_t)(len + 1);
        return list_ptr;
    }
    int64_t old_len = list_ptr ? (int64_t)((BsHeader*)list_ptr)->meta : 0;
    void* fresh = bs_list_alloc(old_len + 1);
    int64_t* dst = bs_list_data(fresh);
    if (list_ptr && old_len > 0) {
        memcpy(dst, bs_list_data(list_ptr), (size_t)(old_len * 8));
    }
    dst[old_len] = val;
    return fresh;
}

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

void* bs_list_join(void* list_ptr, void* sep) {
    int64_t n = list_ptr ? (int64_t)((BsHeader*)list_ptr)->meta : 0;
    int64_t ls = 0;
    const char* ss = bs_str_cstr(sep, &ls);
    int64_t* items = list_ptr ? bs_list_data(list_ptr) : NULL;
    int64_t total = (n > 1) ? (n - 1) * ls : 0;
    for (int64_t i = 0; i < n; i++) {
        int64_t li = 0;
        bs_str_cstr((void*)(uintptr_t)items[i], &li);
        total += li;
    }
    void* p = bs_alloc_raw(BS_KIND_STR, (uint32_t)total, total + 1);
    char* w = (char*)p + sizeof(BsHeader);
    for (int64_t i = 0; i < n; i++) {
        if (i > 0 && ls > 0) { memcpy(w, ss, (size_t)ls); w += ls; }
        int64_t li = 0;
        const char* si = bs_str_cstr((void*)(uintptr_t)items[i], &li);
        if (li > 0) { memcpy(w, si, (size_t)li); w += li; }
    }
    *w = '\0';
    return p;
}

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

// ---- Map<str, i64> (O(1) Open-Addressing FNV-1a Hash Table with ARC) ----
#define BS_MAP_TOMBSTONE ((void*)(uintptr_t)1)

static inline uint64_t bs_str_hash(void* key) {
    int64_t len = 0;
    const uint8_t* s = (const uint8_t*)bs_str_cstr(key, &len);
    uint64_t h = 14695981039346656037ULL;
    for (int64_t i = 0; i < len; i++) {
        h ^= (uint64_t)s[i];
        h *= 1099511628211ULL;
    }
    return h;
}

static void* bs_map_alloc_cap(int64_t cap) {
    void* p = bs_alloc_raw(BS_KIND_MAP, 0, 48);
    int64_t* b = (int64_t*)((char*)p + sizeof(BsHeader));
    void* ks = calloc((size_t)cap, sizeof(void*));
    void* vs = malloc((size_t)cap * sizeof(int64_t));
    void* hs = malloc((size_t)cap * sizeof(uint64_t));
    if (!ks || !vs || !hs) { fprintf(stderr, "[brainstorm] out of memory\n"); exit(1); }
    b[0] = 0;
    b[1] = cap;
    b[2] = (int64_t)(uintptr_t)ks;
    b[3] = (int64_t)(uintptr_t)vs;
    b[4] = (int64_t)(uintptr_t)hs;
    b[5] = 0;
    return p;
}

static inline void map_insert_raw(void** ks, int64_t* vs, uint64_t* hs, int64_t cap, void* key, int64_t val, uint64_t h) {
    uint64_t mask = (uint64_t)(cap - 1);
    uint64_t idx = h & mask;
    while (ks[idx] != NULL) idx = (idx + 1) & mask;
    ks[idx] = key;
    vs[idx] = val;
    hs[idx] = h;
}

static void map_rehash_inplace(int64_t* b, int64_t ncap) {
    int64_t ocap = b[1];
    void** ok = (void**)(uintptr_t)b[2];
    int64_t* ov = (int64_t*)(uintptr_t)b[3];
    uint64_t* oh = (uint64_t*)(uintptr_t)b[4];
    void** nk = (void**)calloc((size_t)ncap, sizeof(void*));
    int64_t* nv = (int64_t*)malloc((size_t)ncap * sizeof(int64_t));
    uint64_t* nh = (uint64_t*)malloc((size_t)ncap * sizeof(uint64_t));
    if (!nk || !nv || !nh) { fprintf(stderr, "[brainstorm] out of memory\n"); exit(1); }
    int64_t live = 0;
    for (int64_t i = 0; i < ocap; i++) {
        if (ok[i] != NULL && ok[i] != BS_MAP_TOMBSTONE) {
            map_insert_raw(nk, nv, nh, ncap, ok[i], ov[i], oh[i]);
            live++;
        }
    }
    free(ok); free(ov); free(oh);
    b[0] = live;
    b[1] = ncap;
    b[2] = (int64_t)(uintptr_t)nk;
    b[3] = (int64_t)(uintptr_t)nv;
    b[4] = (int64_t)(uintptr_t)nh;
    b[5] = live;
}

void* bs_map_new(void) {
    void* p = bs_alloc_raw(BS_KIND_MAP, 0, 48);
    int64_t* b = (int64_t*)((char*)p + sizeof(BsHeader));
    b[0] = 0; b[1] = 0; b[2] = 0; b[3] = 0; b[4] = 0; b[5] = 0;
    return p;
}

void* bs_map_set(void* m, void* key, int64_t val) {
    if (!m) {
        void* fresh = bs_map_alloc_cap(8);
        int64_t* nb = (int64_t*)((char*)fresh + sizeof(BsHeader));
        bs_inc_rc(key);
        map_insert_raw((void**)(uintptr_t)nb[2], (int64_t*)(uintptr_t)nb[3], (uint64_t*)(uintptr_t)nb[4], 8, key, val, bs_str_hash(key));
        nb[0] = 1; nb[5] = 1;
        return fresh;
    }
    int64_t* ob = (int64_t*)((char*)m + sizeof(BsHeader));
    int64_t olen = ob[0], ocap = ob[1];
    void** ok = (void**)(uintptr_t)ob[2];
    int64_t* ov = (int64_t*)(uintptr_t)ob[3];
    uint64_t* oh = (uint64_t*)(uintptr_t)ob[4];

    int64_t ncap = ocap < 8 ? 8 : ocap;
    while ((olen + 1) * 10 >= ncap * 7) ncap *= 2;
    void* fresh = bs_map_alloc_cap(ncap);
    int64_t* nb = (int64_t*)((char*)fresh + sizeof(BsHeader));
    void** nk = (void**)(uintptr_t)nb[2];
    int64_t* nv = (int64_t*)(uintptr_t)nb[3];
    uint64_t* nh = (uint64_t*)(uintptr_t)nb[4];

    uint64_t kh = bs_str_hash(key);
    int replaced = 0;
    int64_t live = 0;
    if (ok) {
        for (int64_t i = 0; i < ocap; i++) {
            if (ok[i] != NULL && ok[i] != BS_MAP_TOMBSTONE) {
                bs_inc_rc(ok[i]);
                if (oh[i] == kh && bs_str_eq(ok[i], key)) {
                    map_insert_raw(nk, nv, nh, ncap, ok[i], val, oh[i]);
                    replaced = 1;
                } else {
                    map_insert_raw(nk, nv, nh, ncap, ok[i], ov[i], oh[i]);
                }
                live++;
            }
        }
    }
    if (!replaced) {
        bs_inc_rc(key);
        map_insert_raw(nk, nv, nh, ncap, key, val, kh);
        live++;
    }
    nb[0] = live;
    nb[5] = live;
    return fresh;
}

void* bs_map_set_mut(void* m, void* key, int64_t val) {
    if (m && ((BsHeader*)m)->rc == 1) {
        int64_t* b = (int64_t*)((char*)m + sizeof(BsHeader));
        int64_t cap = b[1];
        if (cap == 0 || (b[5] + 1) * 10 >= cap * 7) {
            int64_t ncap = (cap == 0) ? 8 : (((b[0] + 1) * 10 >= cap * 7) ? (cap * 2) : cap);
            map_rehash_inplace(b, ncap);
            cap = b[1];
        }
        void** ks = (void**)(uintptr_t)b[2];
        int64_t* vs = (int64_t*)(uintptr_t)b[3];
        uint64_t* hs = (uint64_t*)(uintptr_t)b[4];
        uint64_t kh = bs_str_hash(key);
        uint64_t mask = (uint64_t)(cap - 1);
        uint64_t idx = kh & mask;
        int64_t first_tomb = -1;
        for (;;) {
            void* cur = ks[idx];
            if (cur == NULL) {
                uint64_t dst = (first_tomb >= 0) ? (uint64_t)first_tomb : idx;
                bs_inc_rc(key);
                ks[dst] = key;
                vs[dst] = val;
                hs[dst] = kh;
                b[0] += 1;
                if (first_tomb < 0) b[5] += 1;
                return m;
            }
            if (cur == BS_MAP_TOMBSTONE) {
                if (first_tomb < 0) first_tomb = (int64_t)idx;
            } else if (hs[idx] == kh && bs_str_eq(cur, key)) {
                vs[idx] = val;
                return m;
            }
            idx = (idx + 1) & mask;
        }
    }
    return bs_map_set(m, key, val);
}

void* bs_map_remove(void* m, void* key) {
    int64_t* ob = (int64_t*)((char*)m + sizeof(BsHeader));
    int64_t ocap = ob[1];
    void** ok = (void**)(uintptr_t)ob[2];
    int64_t* ov = (int64_t*)(uintptr_t)ob[3];
    uint64_t* oh = (uint64_t*)(uintptr_t)ob[4];

    int64_t ncap = ocap < 16 ? 16 : ocap;
    void* fresh = bs_map_alloc_cap(ncap);
    int64_t* nb = (int64_t*)((char*)fresh + sizeof(BsHeader));
    void** nk = (void**)(uintptr_t)nb[2];
    int64_t* nv = (int64_t*)(uintptr_t)nb[3];
    uint64_t* nh = (uint64_t*)(uintptr_t)nb[4];

    uint64_t kh = bs_str_hash(key);
    int64_t out_len = 0;
    for (int64_t i = 0; i < ocap; i++) {
        if (ok[i] != NULL && ok[i] != BS_MAP_TOMBSTONE) {
            if (!(oh[i] == kh && bs_str_eq(ok[i], key))) {
                bs_inc_rc(ok[i]);
                map_insert_raw(nk, nv, nh, ncap, ok[i], ov[i], oh[i]);
                out_len++;
            }
        }
    }
    nb[0] = out_len;
    nb[5] = out_len;
    return fresh;
}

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

void* bs_map_get(void* m, void* key) {
    int64_t* b = (int64_t*)((char*)m + sizeof(BsHeader));
    if (b[0] == 0) return bs_enum_new(0, 0);
    int64_t cap = b[1];
    void** ks = (void**)(uintptr_t)b[2];
    int64_t* vs = (int64_t*)(uintptr_t)b[3];
    uint64_t* hs = (uint64_t*)(uintptr_t)b[4];
    uint64_t kh = bs_str_hash(key);
    uint64_t mask = (uint64_t)(cap - 1);
    uint64_t idx = kh & mask;
    for (;;) {
        void* cur = ks[idx];
        if (cur == NULL) return bs_enum_new(0, 0);
        if (cur != BS_MAP_TOMBSTONE && hs[idx] == kh && bs_str_eq(cur, key)) {
            return bs_enum_new(1, vs[idx]);
        }
        idx = (idx + 1) & mask;
    }
}

void* bs_map_get_ptr(void* m, void* key) {
    int64_t* b = (int64_t*)((char*)m + sizeof(BsHeader));
    if (b[0] == 0) return bs_enum_new(0, 0);
    int64_t cap = b[1];
    void** ks = (void**)(uintptr_t)b[2];
    int64_t* vs = (int64_t*)(uintptr_t)b[3];
    uint64_t* hs = (uint64_t*)(uintptr_t)b[4];
    uint64_t kh = bs_str_hash(key);
    uint64_t mask = (uint64_t)(cap - 1);
    uint64_t idx = kh & mask;
    for (;;) {
        void* cur = ks[idx];
        if (cur == NULL) return bs_enum_new(0, 0);
        if (cur != BS_MAP_TOMBSTONE && hs[idx] == kh && bs_str_eq(cur, key)) {
            bs_inc_rc((void*)(uintptr_t)vs[idx]);
            return bs_enum_new(1, vs[idx]);
        }
        idx = (idx + 1) & mask;
    }
}

int8_t bs_map_has(void* m, void* key) {
    int64_t* b = (int64_t*)((char*)m + sizeof(BsHeader));
    if (b[0] == 0) return 0;
    int64_t cap = b[1];
    void** ks = (void**)(uintptr_t)b[2];
    uint64_t* hs = (uint64_t*)(uintptr_t)b[4];
    uint64_t kh = bs_str_hash(key);
    uint64_t mask = (uint64_t)(cap - 1);
    uint64_t idx = kh & mask;
    for (;;) {
        void* cur = ks[idx];
        if (cur == NULL) return 0;
        if (cur != BS_MAP_TOMBSTONE && hs[idx] == kh && bs_str_eq(cur, key)) return 1;
        idx = (idx + 1) & mask;
    }
}

int64_t bs_map_len(void* m) {
    int64_t* b = (int64_t*)((char*)m + sizeof(BsHeader));
    return b[0];
}

void* bs_map_keys(void* m) {
    int64_t* b = (int64_t*)((char*)m + sizeof(BsHeader));
    int64_t len = b[0];
    int64_t cap = b[1];
    void** ks = (void**)(uintptr_t)b[2];
    void* l = bs_list_alloc(len);
    int64_t* items = bs_list_data(l);
    int64_t w = 0;
    for (int64_t i = 0; i < cap; i++) {
        if (ks[i] != NULL && ks[i] != BS_MAP_TOMBSTONE) {
            bs_inc_rc(ks[i]);
            items[w++] = (int64_t)(uintptr_t)ks[i];
        }
    }
    return l;
}

// ---- Minimal Pure JSON Dot-Path Lookup ----
static const char* json_skip_ws(const char* p) {
    while (*p && isspace((unsigned char)*p)) p++;
    return p;
}

static const char* json_skip_val(const char* p);
static const char* json_skip_str(const char* p) {
    if (*p != '"') return p;
    p++;
    while (*p && *p != '"') {
        if (*p == '\\' && p[1]) p += 2; else p++;
    }
    return (*p == '"') ? p + 1 : p;
}

static const char* json_skip_val(const char* p) {
    p = json_skip_ws(p);
    if (*p == '"') return json_skip_str(p);
    if (*p == '{' || *p == '[') {
        char close = (*p == '{') ? '}' : ']';
        int depth = 1; p++;
        while (*p && depth > 0) {
            if (*p == '"') { p = json_skip_str(p); continue; }
            if (*p == '{' || *p == '[') depth++;
            else if (*p == '}' || *p == ']') depth--;
            p++;
        }
        (void)close;
        return p;
    }
    while (*p && *p != ',' && *p != '}' && *p != ']' && !isspace((unsigned char)*p)) p++;
    return p;
}

static const char* json_find_key(const char* obj, const char* key, size_t klen) {
    const char* p = json_skip_ws(obj);
    if (*p != '{') return NULL;
    p++;
    while (*p) {
        p = json_skip_ws(p);
        if (*p == '}' || !*p) return NULL;
        if (*p != '"') return NULL;
        const char* ks = p + 1;
        p = json_skip_str(p);
        size_t cur_len = (size_t)(p - 1 - ks);
        p = json_skip_ws(p);
        if (*p != ':') return NULL;
        p = json_skip_ws(p + 1);
        if (cur_len == klen && memcmp(ks, key, klen) == 0) return p;
        p = json_skip_val(p);
        p = json_skip_ws(p);
        if (*p == ',') p++;
    }
    return NULL;
}

static const char* json_lookup_path(const char* raw, const char* path) {
    const char* cur = raw;
    const char* seg = path;
    while (*seg) {
        const char* dot = strchr(seg, '.');
        size_t slen = dot ? (size_t)(dot - seg) : strlen(seg);
        cur = json_find_key(cur, seg, slen);
        if (!cur) return NULL;
        if (!dot) return cur;
        seg = dot + 1;
    }
    return cur;
}

static const char* json_validate_val(const char* p, int depth);

static const char* json_validate_str(const char* p) {
    if (*p != '"') return NULL;
    p++;
    while (*p && *p != '"') {
        if ((unsigned char)*p < 0x20) return NULL;
        if (*p == '\\') {
            p++;
            if (!*p) return NULL;
            if (*p == '"' || *p == '\\' || *p == '/' || *p == 'b' || *p == 'f' || *p == 'n' || *p == 'r' || *p == 't') {
                p++;
            } else if (*p == 'u') {
                p++;
                for (int k = 0; k < 4; k++) {
                    if (!isxdigit((unsigned char)*p)) return NULL;
                    p++;
                }
            } else {
                return NULL;
            }
        } else {
            p++;
        }
    }
    return (*p == '"') ? (p + 1) : NULL;
}

static const char* json_validate_val(const char* p, int depth) {
    if (depth > 64) return NULL;
    p = json_skip_ws(p);
    if (!*p) return NULL;
    if (*p == '"') return json_validate_str(p);
    if (*p == '{') {
        p = json_skip_ws(p + 1);
        if (*p == '}') return p + 1;
        while (*p) {
            p = json_validate_str(p);
            if (!p) return NULL;
            p = json_skip_ws(p);
            if (*p != ':') return NULL;
            p = json_validate_val(p + 1, depth + 1);
            if (!p) return NULL;
            p = json_skip_ws(p);
            if (*p == '}') return p + 1;
            if (*p != ',') return NULL;
            p = json_skip_ws(p + 1);
        }
        return NULL;
    }
    if (*p == '[') {
        p = json_skip_ws(p + 1);
        if (*p == ']') return p + 1;
        while (*p) {
            p = json_validate_val(p, depth + 1);
            if (!p) return NULL;
            p = json_skip_ws(p);
            if (*p == ']') return p + 1;
            if (*p != ',') return NULL;
            p = json_skip_ws(p + 1);
        }
        return NULL;
    }
    if (strncmp(p, "true", 4) == 0) return p + 4;
    if (strncmp(p, "false", 5) == 0) return p + 5;
    if (strncmp(p, "null", 4) == 0) return p + 4;
    if (*p == '-' || isdigit((unsigned char)*p)) {
        if (*p == '-') p++;
        if (!isdigit((unsigned char)*p)) return NULL;
        while (isdigit((unsigned char)*p)) p++;
        if (*p == '.') {
            p++;
            if (!isdigit((unsigned char)*p)) return NULL;
            while (isdigit((unsigned char)*p)) p++;
        }
        if (*p == 'e' || *p == 'E') {
            p++;
            if (*p == '+' || *p == '-') p++;
            if (!isdigit((unsigned char)*p)) return NULL;
            while (isdigit((unsigned char)*p)) p++;
        }
        return p;
    }
    return NULL;
}

int8_t bs_json_is_valid(void* raw_s) {
    const char* s = bs_str_cstr(raw_s, NULL);
    const char* end = json_validate_val(s, 0);
    if (!end) return 0;
    end = json_skip_ws(end);
    return (*end == '\0') ? 1 : 0;
}

void* bs_json_get_str(void* raw_s, void* key_s) {
    const char* v = json_lookup_path(bs_str_cstr(raw_s, NULL), bs_str_cstr(key_s, NULL));
    if (!v || *v != '"') return bs_enum_new(0, 0);
    const char* end = json_skip_str(v);
    size_t raw_len = (size_t)((end > v + 1) ? (end - 1 - (v + 1)) : 0);
    char* unesc = (char*)malloc(raw_len + 1);
    if (!unesc) return bs_enum_new(0, 0);
    size_t out_len = 0;
    const char* p = v + 1;
    const char* stop = v + 1 + raw_len;
    while (p < stop) {
        if (*p == '\\' && p + 1 < stop) {
            p++;
            if (*p == 'n') unesc[out_len++] = '\n';
            else if (*p == 'r') unesc[out_len++] = '\r';
            else if (*p == 't') unesc[out_len++] = '\t';
            else if (*p == '"') unesc[out_len++] = '"';
            else if (*p == '\\') unesc[out_len++] = '\\';
            else if (*p == '/') unesc[out_len++] = '/';
            else unesc[out_len++] = *p;
            p++;
        } else {
            unesc[out_len++] = *p++;
        }
    }
    void* res = bs_str_new(unesc, (int64_t)out_len);
    free(unesc);
    return bs_enum_new(1, (int64_t)(uintptr_t)res);
}

void* bs_json_get_int(void* raw_s, void* key_s) {
    const char* v = json_lookup_path(bs_str_cstr(raw_s, NULL), bs_str_cstr(key_s, NULL));
    if (!v || (!isdigit((unsigned char)*v) && *v != '-')) return bs_enum_new(0, 0);
    long long n = strtoll(v, NULL, 10);
    return bs_enum_new(1, (int64_t)n);
}

void* bs_json_get_bool(void* raw_s, void* key_s) {
    const char* v = json_lookup_path(bs_str_cstr(raw_s, NULL), bs_str_cstr(key_s, NULL));
    if (!v) return bs_enum_new(0, 0);
    if (strncmp(v, "true", 4) == 0) return bs_enum_new(1, 1);
    if (strncmp(v, "false", 5) == 0) return bs_enum_new(1, 0);
    return bs_enum_new(0, 0);
}

void* bs_json_get_list(void* raw_s, void* key_s) {
    const char* raw = bs_str_cstr(raw_s, NULL);
    const char* key = bs_str_cstr(key_s, NULL);
    const char* v = (*key == '\0') ? json_skip_ws(raw) : json_lookup_path(raw, key);
    if (!v || *v != '[') return bs_enum_new(0, 0);
    const char* p = json_skip_ws(v + 1);
    void* list = bs_list_alloc(0);
    while (*p && *p != ']') {
        p = json_skip_ws(p);
        if (*p == ']') break;
        const char* start = p;
        const char* end = json_skip_val(p);
        void* item;
        if (*start == '"' && end >= start + 2) {
            item = bs_str_new(start + 1, (int64_t)(end - 1 - (start + 1)));
        } else {
            item = bs_str_new(start, (int64_t)(end - start));
        }
        void* next = bs_list_push(list, (int64_t)(uintptr_t)item);
        if (next != list) bs_dec_rc(list);
        list = next;
        p = json_skip_ws(end);
        if (*p == ',') p++;
    }
    return bs_enum_new(1, (int64_t)(uintptr_t)list);
}

void* bs_json_escape(void* s_ptr) {
    int64_t len = 0;
    const char* s = bs_str_cstr(s_ptr, &len);
    size_t cap = (size_t)len * 2 + 16;
    char* buf = (char*)malloc(cap);
    if (!buf) return bs_str_new("", 0);
    size_t w = 0;
    for (int64_t i = 0; i < len; i++) {
        char c = s[i];
        if (w + 4 > cap) {
            cap *= 2;
            char* nb = (char*)realloc(buf, cap);
            if (!nb) break;
            buf = nb;
        }
        if (c == '\\') { buf[w++] = '\\'; buf[w++] = '\\'; }
        else if (c == '"') { buf[w++] = '\\'; buf[w++] = '"'; }
        else if (c == '\n') { buf[w++] = '\\'; buf[w++] = 'n'; }
        else if (c == '\r') { buf[w++] = '\\'; buf[w++] = 'r'; }
        else if (c == '\t') { buf[w++] = '\\'; buf[w++] = 't'; }
        else { buf[w++] = c; }
    }
    void* out = bs_str_new(buf, (int64_t)w);
    free(buf);
    return out;
}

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

typedef struct {
    const char* data;
    size_t start;
    size_t end;
    const char* needle;
    size_t nlen;
    int64_t mode; // 0=lines, 1=count, 2=exists
    int64_t count;
    int64_t total_lines;
    char* out;
    size_t out_len;
    size_t out_cap;
} FsSearchChunk;

static inline void chunk_append(FsSearchChunk* c, const char* s, size_t n) {
    if (n == 0) return;
    if (c->out_len + n + 1 > c->out_cap) {
        size_t ncap = c->out_cap ? c->out_cap * 2 : 4096;
        while (ncap < c->out_len + n + 1) ncap *= 2;
        char* nb = (char*)realloc(c->out, ncap);
        if (!nb) { fprintf(stderr, "[brainstorm] out of memory\n"); exit(1); }
        c->out = nb;
        c->out_cap = ncap;
    }
    memcpy(c->out + c->out_len, s, n);
    c->out_len += n;
}

static void fs_search_run_chunk(FsSearchChunk* c) {
    const char* base = c->data;
    const char* cur = base + c->start;
    const char* end = base + c->end;
    const char* needle = c->needle;
    size_t nlen = c->nlen;
    if (nlen == 0 || (size_t)(end - cur) < nlen) return;

    unsigned char first = (unsigned char)needle[0];
    unsigned char last = (unsigned char)needle[nlen - 1];
    const char* limit = end - nlen + 1;
    int64_t count = 0;

    if (c->mode == 2) {
        while (cur < limit) {
            const char* hit = (const char*)memchr(cur, first, (size_t)(limit - cur));
            if (!hit) break;
            if (nlen == 1 || ((unsigned char)hit[nlen - 1] == last &&
                (nlen == 2 || memcmp(hit + 1, needle + 1, nlen - 2) == 0))) {
                c->count = 1;
                return;
            }
            cur = hit + 1;
        }
        return;
    }

    if (c->mode == 1) {
        while (cur < limit) {
            const char* hit = (const char*)memchr(cur, first, (size_t)(limit - cur));
            if (!hit) break;
            if (nlen == 1 || ((unsigned char)hit[nlen - 1] == last &&
                (nlen == 2 || memcmp(hit + 1, needle + 1, nlen - 2) == 0))) {
                count++;
                const char* nl = (const char*)memchr(hit + nlen, '\n', (size_t)(end - (hit + nlen)));
                if (!nl) break;
                cur = nl + 1;
            } else {
                cur = hit + 1;
            }
        }
        c->count = count;
        return;
    }

    // mode == 0: emit "<rel_line>:<text>\n" and count total newlines in chunk
    const char* scan_nl = base + c->start;
    int64_t rel_line = 1;
    while (cur < limit) {
        const char* hit = (const char*)memchr(cur, first, (size_t)(limit - cur));
        if (!hit) break;
        if (nlen == 1 || ((unsigned char)hit[nlen - 1] == last &&
            (nlen == 2 || memcmp(hit + 1, needle + 1, nlen - 2) == 0))) {
            const char* ls = hit;
            while (ls > base + c->start && ls[-1] != '\n') ls--;
            while (scan_nl < ls) {
                const char* p = (const char*)memchr(scan_nl, '\n', (size_t)(ls - scan_nl));
                if (!p) break;
                rel_line++;
                scan_nl = p + 1;
            }
            const char* le = (const char*)memchr(hit + nlen, '\n', (size_t)(end - (hit + nlen)));
            if (!le) le = end;
            const char* trim_le = le;
            if (trim_le > ls && trim_le[-1] == '\r') trim_le--;
            char lbuf[32];
            int ln = snprintf(lbuf, sizeof(lbuf), "%lld:", (long long)rel_line);
            chunk_append(c, lbuf, (size_t)ln);
            chunk_append(c, ls, (size_t)(trim_le - ls));
            chunk_append(c, "\n", 1);
            count++;
            if (le >= end) break;
            cur = le + 1;
        } else {
            cur = hit + 1;
        }
    }
    while (scan_nl < end) {
        const char* p = (const char*)memchr(scan_nl, '\n', (size_t)(end - scan_nl));
        if (!p) break;
        rel_line++;
        scan_nl = p + 1;
    }
    c->count = count;
    c->total_lines = rel_line - 1;
}

#ifdef _WIN32
static DWORD WINAPI fs_search_worker(LPVOID arg) {
    fs_search_run_chunk((FsSearchChunk*)arg);
    return 0;
}
#else
static void* fs_search_worker(void* arg) {
    fs_search_run_chunk((FsSearchChunk*)arg);
    return NULL;
}
#endif

static int64_t bs_par_num_cpus_fast(void) {
#ifdef _WIN32
    SYSTEM_INFO si;
    GetSystemInfo(&si);
    return (int64_t)(si.dwNumberOfProcessors > 0 ? si.dwNumberOfProcessors : 1);
#else
    long n = sysconf(_SC_NPROCESSORS_ONLN);
    return (int64_t)(n > 0 ? n : 1);
#endif
}

void* bs_fs_search_file(void* path_s, void* needle_s, int64_t mode) {
    const char* p = bs_str_cstr(path_s, NULL);
    if (!path_allowed(p, BS_POLICY_FS_READ, BS_POLICY_FS_READ_LEN)) {
        fprintf(stderr, "[SECURITY DENIED] Fs.search_file(`%s`) denied by brainstorm.toml\n", p);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }
    int64_t nlen = 0;
    const char* needle = bs_str_cstr(needle_s, &nlen);
    if (nlen <= 0) return bs_enum_new(1, (int64_t)(uintptr_t)&BS_EMPTY_STR);

    const char* data = NULL;
    size_t sz = 0;
#ifdef _WIN32
    HANDLE hFile = CreateFileA(p, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL | FILE_FLAG_SEQUENTIAL_SCAN, NULL);
    if (hFile == INVALID_HANDLE_VALUE) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("not found", 9));
    LARGE_INTEGER fsz;
    if (!GetFileSizeEx(hFile, &fsz) || fsz.QuadPart <= 0) {
        CloseHandle(hFile);
        return bs_enum_new(1, (int64_t)(uintptr_t)&BS_EMPTY_STR);
    }
    sz = (size_t)fsz.QuadPart;
    HANDLE hMap = CreateFileMappingA(hFile, NULL, PAGE_READONLY, 0, 0, NULL);
    if (!hMap) {
        CloseHandle(hFile);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("mmap failed", 11));
    }
    data = (const char*)MapViewOfFile(hMap, FILE_MAP_READ, 0, 0, 0);
    if (!data) {
        CloseHandle(hMap);
        CloseHandle(hFile);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("mapview failed", 14));
    }
#else
    int fd = open(p, O_RDONLY);
    if (fd < 0) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("not found", 9));
    struct stat st;
    if (fstat(fd, &st) != 0 || st.st_size <= 0) {
        close(fd);
        return bs_enum_new(1, (int64_t)(uintptr_t)&BS_EMPTY_STR);
    }
    sz = (size_t)st.st_size;
    void* mapped = mmap(NULL, sz, PROT_READ, MAP_PRIVATE, fd, 0);
    close(fd);
    if (mapped == MAP_FAILED) {
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("mmap failed", 11));
    }
    data = (const char*)mapped;
#endif

    // Skip binary files (NUL byte in first 512 bytes)
    size_t probe = sz < 512 ? sz : 512;
    if (memchr(data, 0, probe) != NULL) {
#ifdef _WIN32
        UnmapViewOfFile(data);
        CloseHandle(hMap);
        CloseHandle(hFile);
#else
        munmap((void*)data, sz);
#endif
        return bs_enum_new(1, (int64_t)(uintptr_t)&BS_EMPTY_STR);
    }

    int64_t nthreads = 1;
    if (sz >= (1024 * 1024)) {
        nthreads = bs_par_num_cpus_fast();
        if (nthreads > 16) nthreads = 16;
        if (nthreads < 1) nthreads = 1;
    }

    FsSearchChunk chunks[16];
    memset(chunks, 0, sizeof(chunks));
    size_t prev_end = 0;
    int64_t actual_chunks = 0;
    for (int64_t t = 0; t < nthreads && prev_end < sz; t++) {
        size_t target_end = (t == nthreads - 1) ? sz : ((size_t)(t + 1) * sz) / (size_t)nthreads;
        if (target_end < prev_end) target_end = prev_end;
        if (target_end < sz) {
            const char* nl = (const char*)memchr(data + target_end, '\n', sz - target_end);
            target_end = nl ? (size_t)(nl - data) + 1 : sz;
        }
        chunks[actual_chunks].data = data;
        chunks[actual_chunks].start = prev_end;
        chunks[actual_chunks].end = target_end;
        chunks[actual_chunks].needle = needle;
        chunks[actual_chunks].nlen = (size_t)nlen;
        chunks[actual_chunks].mode = mode;
        prev_end = target_end;
        actual_chunks++;
    }

    if (actual_chunks == 1) {
        fs_search_run_chunk(&chunks[0]);
    } else {
#ifdef _WIN32
        HANDLE th[16];
        for (int64_t t = 0; t < actual_chunks; t++) {
            th[t] = CreateThread(NULL, 0, fs_search_worker, &chunks[t], 0, NULL);
        }
        WaitForMultipleObjects((DWORD)actual_chunks, th, TRUE, INFINITE);
        for (int64_t t = 0; t < actual_chunks; t++) CloseHandle(th[t]);
#else
        pthread_t th[16];
        for (int64_t t = 0; t < actual_chunks; t++) {
            pthread_create(&th[t], NULL, fs_search_worker, &chunks[t]);
        }
        for (int64_t t = 0; t < actual_chunks; t++) pthread_join(th[t], NULL);
#endif
    }

    void* res_str = (void*)&BS_EMPTY_STR;
    if (mode == 2) {
        int found = 0;
        for (int64_t t = 0; t < actual_chunks; t++) if (chunks[t].count > 0) { found = 1; break; }
        if (found) res_str = bs_str_new("1", 1);
    } else if (mode == 1) {
        int64_t total = 0;
        for (int64_t t = 0; t < actual_chunks; t++) total += chunks[t].count;
        if (total > 0) res_str = bs_int_to_str(total);
    } else {
        // Combine chunk outputs, adjusting relative line numbers by cumulative prior lines
        size_t est = 0;
        for (int64_t t = 0; t < actual_chunks; t++) est += chunks[t].out_len + (size_t)chunks[t].count * 12;
        if (est > 0) {
            FsSearchChunk merged;
            memset(&merged, 0, sizeof(merged));
            int64_t line_off = 0;
            for (int64_t t = 0; t < actual_chunks; t++) {
                if (chunks[t].out_len > 0) {
                    if (line_off == 0) {
                        chunk_append(&merged, chunks[t].out, chunks[t].out_len);
                    } else {
                        const char* q = chunks[t].out;
                        const char* qend = q + chunks[t].out_len;
                        while (q < qend) {
                            char* colon = (char*)memchr(q, ':', (size_t)(qend - q));
                            if (!colon) break;
                            int64_t rl = strtoll(q, NULL, 10) + line_off;
                            const char* nl = (const char*)memchr(colon + 1, '\n', (size_t)(qend - (colon + 1)));
                            const char* lend = nl ? nl + 1 : qend;
                            char lbuf[32];
                            int ln = snprintf(lbuf, sizeof(lbuf), "%lld:", (long long)rl);
                            chunk_append(&merged, lbuf, (size_t)ln);
                            chunk_append(&merged, colon + 1, (size_t)(lend - (colon + 1)));
                            q = lend;
                        }
                    }
                }
                line_off += chunks[t].total_lines;
            }
            if (merged.out_len > 0) {
                res_str = bs_str_new(merged.out, (int64_t)merged.out_len);
            }
            free(merged.out);
        }
        for (int64_t t = 0; t < actual_chunks; t++) free(chunks[t].out);
    }

#ifdef _WIN32
    UnmapViewOfFile(data);
    CloseHandle(hMap);
    CloseHandle(hFile);
#else
    munmap((void*)data, sz);
#endif
    return bs_enum_new(1, (int64_t)(uintptr_t)res_str);
}
// ---- Zero-DOM On-Demand NDJSON Field Extractor & Parallel Filter (`Fs.query_ndjson`) ----
// filter_op: 0=none, 1=(==), 2=(!=), 3=(>), 4=(>=), 5=(<), 6=(<=)
typedef struct {
    const char* data;
    size_t start;
    size_t end;
    const char* fkey;
    size_t fkey_len;
    int64_t fop;
    const char* fval;
    size_t fval_len;
    double fval_num;
    int fval_is_num;
    const char* ekey;
    size_t ekey_len;
    int64_t raw_out;
    int64_t matched;
    char* out;
    size_t out_len;
    size_t out_cap;
} NdjsonChunk;

static inline void ndjson_append(NdjsonChunk* c, const char* s, size_t n) {
    if (n == 0) return;
    if (c->out_len + n + 1 > c->out_cap) {
        size_t ncap = c->out_cap ? c->out_cap * 2 : 8192;
        while (ncap < c->out_len + n + 1) ncap *= 2;
        char* nb = (char*)realloc(c->out, ncap);
        if (!nb) { fprintf(stderr, "[brainstorm] out of memory\n"); exit(1); }
        c->out = nb;
        c->out_cap = ncap;
    }
    memcpy(c->out + c->out_len, s, n);
    c->out_len += n;
}

static inline int ndjson_find_field_in_line(
    const char* ls, const char* le,
    const char* key, size_t klen,
    const char** val_s, const char** val_e, int* is_str
) {
    const char* cur = ls;
    while (cur < le) {
        const char* q = (const char*)memchr(cur, '"', (size_t)(le - cur));
        if (!q || q + 1 + klen >= le) return 0;
        const char* ks = q + 1;
        // Fast check: exact key match followed by closing quote
        if (ks[klen] == '"' && memcmp(ks, key, klen) == 0) {
            const char* p = ks + klen + 1;
            while (p < le && (*p == ' ' || *p == '\t')) p++;
            if (p < le && *p == ':') {
                p++;
                while (p < le && (*p == ' ' || *p == '\t')) p++;
                if (p >= le) return 0;
                if (*p == '"') {
                    const char* vs = p + 1;
                    const char* ve = vs;
                    while (ve < le && *ve != '"') {
                        if (*ve == '\\' && ve + 1 < le) ve += 2;
                        else ve++;
                    }
                    *val_s = vs;
                    *val_e = ve;
                    *is_str = 1;
                    return 1;
                } else {
                    const char* vs = p;
                    const char* ve = p;
                    while (ve < le && *ve != ',' && *ve != '}' && *ve != ']' && *ve != ' ' && *ve != '\t' && *ve != '\r' && *ve != '\n') {
                        ve++;
                    }
                    *val_s = vs;
                    *val_e = ve;
                    *is_str = 0;
                    return 1;
                }
            }
        }
        // Skip past this string token cleanly
        const char* endq = ks;
        while (endq < le && *endq != '"') {
            if (*endq == '\\' && endq + 1 < le) endq += 2;
            else endq++;
        }
        cur = (endq < le) ? endq + 1 : le;
    }
    return 0;
}

static void ndjson_run_chunk(NdjsonChunk* c) {
    const char* cur = c->data + c->start;
    const char* end = c->data + c->end;
    int64_t matched = 0;

    while (cur < end) {
        const char* nl = (const char*)memchr(cur, '\n', (size_t)(end - cur));
        const char* le = nl ? nl : end;
        const char* ltrim = le;
        if (ltrim > cur && ltrim[-1] == '\r') ltrim--;
        while (cur < ltrim && (*cur == ' ' || *cur == '\t')) cur++;

        if (cur < ltrim && *cur == '{') {
            int ok = 1;
            if (c->fop != 0 && c->fkey_len > 0) {
                const char* vs = NULL;
                const char* ve = NULL;
                int is_s = 0;
                if (!ndjson_find_field_in_line(cur, ltrim, c->fkey, c->fkey_len, &vs, &ve, &is_s)) {
                    ok = 0;
                } else {
                    size_t vlen = (size_t)(ve - vs);
                    if (c->fop == 1) {
                        ok = (vlen == c->fval_len && memcmp(vs, c->fval, vlen) == 0);
                    } else if (c->fop == 2) {
                        ok = !(vlen == c->fval_len && memcmp(vs, c->fval, vlen) == 0);
                    } else if (c->fval_is_num && !is_s) {
                        char nbuf[64];
                        size_t clen = vlen < 63 ? vlen : 63;
                        memcpy(nbuf, vs, clen);
                        nbuf[clen] = '\0';
                        double num = strtod(nbuf, NULL);
                        if (c->fop == 3) ok = (num > c->fval_num);
                        else if (c->fop == 4) ok = (num >= c->fval_num);
                        else if (c->fop == 5) ok = (num < c->fval_num);
                        else if (c->fop == 6) ok = (num <= c->fval_num);
                    } else {
                        ok = 0;
                    }
                }
            }

            if (ok) {
                matched++;
                if (c->ekey_len == 0) {
                    ndjson_append(c, cur, (size_t)(ltrim - cur));
                    ndjson_append(c, "\n", 1);
                } else {
                    const char* es = NULL;
                    const char* ee = NULL;
                    int eis_s = 0;
                    if (ndjson_find_field_in_line(cur, ltrim, c->ekey, c->ekey_len, &es, &ee, &eis_s)) {
                        if (eis_s && !c->raw_out) {
                            ndjson_append(c, "\"", 1);
                            ndjson_append(c, es, (size_t)(ee - es));
                            ndjson_append(c, "\"\n", 2);
                        } else {
                            ndjson_append(c, es, (size_t)(ee - es));
                            ndjson_append(c, "\n", 1);
                        }
                    } else {
                        ndjson_append(c, "null\n", 5);
                    }
                }
            }
        }
        if (!nl) break;
        cur = nl + 1;
    }
    c->matched = matched;
}

#ifdef _WIN32
static DWORD WINAPI ndjson_worker(LPVOID arg) {
    ndjson_run_chunk((NdjsonChunk*)arg);
    return 0;
}
#else
static void* ndjson_worker(void* arg) {
    ndjson_run_chunk((NdjsonChunk*)arg);
    return NULL;
}
#endif

void* bs_fs_query_ndjson(void* path_s, void* fkey_s, int64_t fop, void* fval_s, void* ekey_s, int64_t raw_out) {
    const char* p = bs_str_cstr(path_s, NULL);
    if (!path_allowed(p, BS_POLICY_FS_READ, BS_POLICY_FS_READ_LEN)) {
        fprintf(stderr, "[SECURITY DENIED] Fs.query_ndjson(`%s`) denied by brainstorm.toml\n", p);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }

    const char* data = NULL;
    size_t sz = 0;
#ifdef _WIN32
    HANDLE hFile = CreateFileA(p, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL | FILE_FLAG_SEQUENTIAL_SCAN, NULL);
    if (hFile == INVALID_HANDLE_VALUE) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("not found", 9));
    LARGE_INTEGER fsz;
    if (!GetFileSizeEx(hFile, &fsz) || fsz.QuadPart <= 0) {
        CloseHandle(hFile);
        return bs_enum_new(1, (int64_t)(uintptr_t)&BS_EMPTY_STR);
    }
    sz = (size_t)fsz.QuadPart;
    HANDLE hMap = CreateFileMappingA(hFile, NULL, PAGE_READONLY, 0, 0, NULL);
    if (!hMap) {
        CloseHandle(hFile);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("mmap failed", 11));
    }
    data = (const char*)MapViewOfFile(hMap, FILE_MAP_READ, 0, 0, 0);
    if (!data) {
        CloseHandle(hMap);
        CloseHandle(hFile);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("mapview failed", 14));
    }
#else
    int fd = open(p, O_RDONLY);
    if (fd < 0) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("not found", 9));
    struct stat st;
    if (fstat(fd, &st) != 0 || st.st_size <= 0) {
        close(fd);
        return bs_enum_new(1, (int64_t)(uintptr_t)&BS_EMPTY_STR);
    }
    sz = (size_t)st.st_size;
    void* mapped = mmap(NULL, sz, PROT_READ, MAP_PRIVATE, fd, 0);
    close(fd);
    if (mapped == MAP_FAILED) {
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("mmap failed", 11));
    }
    data = (const char*)mapped;
#endif

    int64_t fkey_len = 0, fval_len = 0, ekey_len = 0;
    const char* fkey = bs_str_cstr(fkey_s, &fkey_len);
    const char* fval = bs_str_cstr(fval_s, &fval_len);
    const char* ekey = bs_str_cstr(ekey_s, &ekey_len);
    char* endp = NULL;
    double fval_num = (fval_len > 0) ? strtod(fval, &endp) : 0.0;
    int fval_is_num = (fval_len > 0 && endp && *endp == '\0');

    int64_t nthreads = 1;
    if (sz >= (256 * 1024)) {
        nthreads = bs_par_num_cpus_fast();
        if (nthreads > 16) nthreads = 16;
        if (nthreads < 1) nthreads = 1;
    }

    NdjsonChunk chunks[16];
    memset(chunks, 0, sizeof(chunks));
    size_t prev_end = 0;
    int64_t actual = 0;
    for (int64_t t = 0; t < nthreads && prev_end < sz; t++) {
        size_t target_end = (t == nthreads - 1) ? sz : ((size_t)(t + 1) * sz) / (size_t)nthreads;
        if (target_end < prev_end) target_end = prev_end;
        if (target_end < sz) {
            const char* nl = (const char*)memchr(data + target_end, '\n', sz - target_end);
            target_end = nl ? (size_t)(nl - data) + 1 : sz;
        }
        chunks[actual].data = data;
        chunks[actual].start = prev_end;
        chunks[actual].end = target_end;
        chunks[actual].fkey = fkey;
        chunks[actual].fkey_len = (size_t)fkey_len;
        chunks[actual].fop = fop;
        chunks[actual].fval = fval;
        chunks[actual].fval_len = (size_t)fval_len;
        chunks[actual].fval_num = fval_num;
        chunks[actual].fval_is_num = fval_is_num;
        chunks[actual].ekey = ekey;
        chunks[actual].ekey_len = (size_t)ekey_len;
        chunks[actual].raw_out = raw_out;
        prev_end = target_end;
        actual++;
    }

    if (actual == 1) {
        ndjson_run_chunk(&chunks[0]);
    } else {
#ifdef _WIN32
        HANDLE th[16];
        for (int64_t t = 0; t < actual; t++) {
            th[t] = CreateThread(NULL, 0, ndjson_worker, &chunks[t], 0, NULL);
        }
        WaitForMultipleObjects((DWORD)actual, th, TRUE, INFINITE);
        for (int64_t t = 0; t < actual; t++) CloseHandle(th[t]);
#else
        pthread_t th[16];
        for (int64_t t = 0; t < actual; t++) {
            pthread_create(&th[t], NULL, ndjson_worker, &chunks[t]);
        }
        for (int64_t t = 0; t < actual; t++) pthread_join(th[t], NULL);
#endif
    }

    size_t total_out = 0;
    for (int64_t t = 0; t < actual; t++) total_out += chunks[t].out_len;
    void* res_str = (void*)&BS_EMPTY_STR;
    if (total_out > 0) {
        void* s = bs_alloc_raw(BS_KIND_STR, (uint32_t)total_out, (int64_t)total_out + 1);
        char* w = (char*)s + sizeof(BsHeader);
        for (int64_t t = 0; t < actual; t++) {
            if (chunks[t].out_len > 0) {
                memcpy(w, chunks[t].out, chunks[t].out_len);
                w += chunks[t].out_len;
            }
        }
        *w = '\0';
        res_str = s;
    }
    for (int64_t t = 0; t < actual; t++) free(chunks[t].out);

#ifdef _WIN32
    UnmapViewOfFile(data);
    CloseHandle(hMap);
    CloseHandle(hFile);
#else
    munmap((void*)data, sz);
#endif
    return bs_enum_new(1, (int64_t)(uintptr_t)res_str);
}

// ---- Parallel mmap Delimited Key;Value Aggregator (min/mean/max, e.g. 1BRC) ----
#define BS_AGG_CAP 16384
#define BS_AGG_MASK (BS_AGG_CAP - 1)

typedef struct {
    uint64_t hash;
    int64_t min_t;
    int64_t max_t;
    int64_t sum_t;
    int64_t count;
    uint16_t klen;
    char key[62];
} AggSlot;

typedef struct {
    const char* data;
    size_t start;
    size_t end;
    unsigned char delim;
    AggSlot* table;
} AggChunk;

static inline int64_t parse_tenths_fast(const char* p, const char* end) {
    int neg = 0;
    if (p < end && *p == '-') { neg = 1; p++; }
    int64_t v = 0;
    while (p < end && *p >= '0' && *p <= '9') {
        v = v * 10 + (*p - '0');
        p++;
    }
    if (p < end && *p == '.') {
        p++;
        int64_t frac = (p < end && *p >= '0' && *p <= '9') ? (*p - '0') : 0;
        v = v * 10 + frac;
    } else {
        v *= 10;
    }
    return neg ? -v : v;
}

static void agg_run_chunk(AggChunk* c) {
    AggSlot* tbl = (AggSlot*)calloc(BS_AGG_CAP, sizeof(AggSlot));
    if (!tbl) { fprintf(stderr, "[brainstorm] out of memory\n"); exit(1); }
    c->table = tbl;

    const char* cur = c->data + c->start;
    const char* end = c->data + c->end;
    unsigned char delim = c->delim;

    while (cur < end) {
        const char* ks = cur;
        uint64_t h = 14695981039346656037ULL;
        while (cur < end && (unsigned char)*cur != delim) {
            h ^= (uint64_t)(unsigned char)*cur;
            h *= 1099511628211ULL;
            cur++;
        }
        size_t klen = (size_t)(cur - ks);
        if (cur >= end) break;
        cur++; // skip delim
        const char* vs = cur;
        while (cur < end && *cur != '\n' && *cur != '\r') cur++;
        int64_t val = parse_tenths_fast(vs, cur);
        while (cur < end && (*cur == '\r' || *cur == '\n')) cur++;

        if (klen == 0) continue;
        if (klen > 61) klen = 61;
        uint64_t idx = h & BS_AGG_MASK;
        for (;;) {
            AggSlot* s = &tbl[idx];
            if (s->count == 0) {
                s->hash = h;
                s->klen = (uint16_t)klen;
                memcpy(s->key, ks, klen);
                s->key[klen] = '\0';
                s->min_t = val;
                s->max_t = val;
                s->sum_t = val;
                s->count = 1;
                break;
            }
            if (s->hash == h && s->klen == (uint16_t)klen && memcmp(s->key, ks, klen) == 0) {
                if (val < s->min_t) s->min_t = val;
                if (val > s->max_t) s->max_t = val;
                s->sum_t += val;
                s->count += 1;
                break;
            }
            idx = (idx + 1) & BS_AGG_MASK;
        }
    }
}

#ifdef _WIN32
static DWORD WINAPI agg_worker(LPVOID arg) {
    agg_run_chunk((AggChunk*)arg);
    return 0;
}
#else
static void* agg_worker(void* arg) {
    agg_run_chunk((AggChunk*)arg);
    return NULL;
}
#endif

static int agg_slot_cmp(const void* a, const void* b) {
    const AggSlot* sa = *(const AggSlot* const*)a;
    const AggSlot* sb = *(const AggSlot* const*)b;
    return strcmp(sa->key, sb->key);
}

void* bs_fs_agg_delim_file(void* path_s, int64_t delim_byte) {
    const char* p = bs_str_cstr(path_s, NULL);
    if (!path_allowed(p, BS_POLICY_FS_READ, BS_POLICY_FS_READ_LEN)) {
        fprintf(stderr, "[SECURITY DENIED] Fs.agg_delim_file(`%s`) denied by brainstorm.toml\n", p);
        g_security_denials++;
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("denied", 6));
    }

    const char* data = NULL;
    size_t sz = 0;
#ifdef _WIN32
    HANDLE hFile = CreateFileA(p, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL | FILE_FLAG_SEQUENTIAL_SCAN, NULL);
    if (hFile == INVALID_HANDLE_VALUE) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("not found", 9));
    LARGE_INTEGER fsz;
    if (!GetFileSizeEx(hFile, &fsz) || fsz.QuadPart <= 0) {
        CloseHandle(hFile);
        return bs_enum_new(1, (int64_t)(uintptr_t)bs_str_new("{}", 2));
    }
    sz = (size_t)fsz.QuadPart;
    HANDLE hMap = CreateFileMappingA(hFile, NULL, PAGE_READONLY, 0, 0, NULL);
    if (!hMap) {
        CloseHandle(hFile);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("mmap failed", 11));
    }
    data = (const char*)MapViewOfFile(hMap, FILE_MAP_READ, 0, 0, 0);
    if (!data) {
        CloseHandle(hMap);
        CloseHandle(hFile);
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("mapview failed", 14));
    }
#else
    int fd = open(p, O_RDONLY);
    if (fd < 0) return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("not found", 9));
    struct stat st;
    if (fstat(fd, &st) != 0 || st.st_size <= 0) {
        close(fd);
        return bs_enum_new(1, (int64_t)(uintptr_t)bs_str_new("{}", 2));
    }
    sz = (size_t)st.st_size;
    void* mapped = mmap(NULL, sz, PROT_READ, MAP_PRIVATE, fd, 0);
    close(fd);
    if (mapped == MAP_FAILED) {
        return bs_enum_new(0, (int64_t)(uintptr_t)bs_str_new("mmap failed", 11));
    }
    data = (const char*)mapped;
#endif

    int64_t nthreads = 1;
    if (sz >= (256 * 1024)) {
        nthreads = bs_par_num_cpus_fast();
        if (nthreads > 16) nthreads = 16;
        if (nthreads < 1) nthreads = 1;
    }

    AggChunk chunks[16];
    memset(chunks, 0, sizeof(chunks));
    size_t prev_end = 0;
    int64_t actual = 0;
    unsigned char delim = (unsigned char)(delim_byte & 0xFF);
    for (int64_t t = 0; t < nthreads && prev_end < sz; t++) {
        size_t target_end = (t == nthreads - 1) ? sz : ((size_t)(t + 1) * sz) / (size_t)nthreads;
        if (target_end < prev_end) target_end = prev_end;
        if (target_end < sz) {
            const char* nl = (const char*)memchr(data + target_end, '\n', sz - target_end);
            target_end = nl ? (size_t)(nl - data) + 1 : sz;
        }
        chunks[actual].data = data;
        chunks[actual].start = prev_end;
        chunks[actual].end = target_end;
        chunks[actual].delim = delim;
        prev_end = target_end;
        actual++;
    }

    if (actual == 1) {
        agg_run_chunk(&chunks[0]);
    } else {
#ifdef _WIN32
        HANDLE th[16];
        for (int64_t t = 0; t < actual; t++) {
            th[t] = CreateThread(NULL, 0, agg_worker, &chunks[t], 0, NULL);
        }
        WaitForMultipleObjects((DWORD)actual, th, TRUE, INFINITE);
        for (int64_t t = 0; t < actual; t++) CloseHandle(th[t]);
#else
        pthread_t th[16];
        for (int64_t t = 0; t < actual; t++) {
            pthread_create(&th[t], NULL, agg_worker, &chunks[t]);
        }
        for (int64_t t = 0; t < actual; t++) pthread_join(th[t], NULL);
#endif
    }

    // Merge all chunk tables into chunks[0].table
    AggSlot* merged = chunks[0].table;
    for (int64_t t = 1; t < actual; t++) {
        AggSlot* src = chunks[t].table;
        for (size_t i = 0; i < BS_AGG_CAP; i++) {
            if (src[i].count == 0) continue;
            uint64_t idx = src[i].hash & BS_AGG_MASK;
            for (;;) {
                AggSlot* d = &merged[idx];
                if (d->count == 0) {
                    *d = src[i];
                    break;
                }
                if (d->hash == src[i].hash && d->klen == src[i].klen && memcmp(d->key, src[i].key, d->klen) == 0) {
                    if (src[i].min_t < d->min_t) d->min_t = src[i].min_t;
                    if (src[i].max_t > d->max_t) d->max_t = src[i].max_t;
                    d->sum_t += src[i].sum_t;
                    d->count += src[i].count;
                    break;
                }
                idx = (idx + 1) & BS_AGG_MASK;
            }
        }
        free(src);
    }

    AggSlot** sorted = (AggSlot**)malloc(BS_AGG_CAP * sizeof(AggSlot*));
    size_t n_stations = 0;
    for (size_t i = 0; i < BS_AGG_CAP; i++) {
        if (merged[i].count > 0) sorted[n_stations++] = &merged[i];
    }
    qsort(sorted, n_stations, sizeof(AggSlot*), agg_slot_cmp);

    size_t cap = n_stations * 96 + 16;
    char* out = (char*)malloc(cap);
    size_t w = 0;
    out[w++] = '{';
    for (size_t i = 0; i < n_stations; i++) {
        AggSlot* s = sorted[i];
        double mn = (double)s->min_t / 10.0;
        double avg = ((double)s->sum_t / (double)s->count) / 10.0;
        double mx = (double)s->max_t / 10.0;
        if (i > 0) { out[w++] = ','; out[w++] = ' '; }
        w += (size_t)snprintf(out + w, cap - w, "%s=%.1f/%.1f/%.1f", s->key, mn, avg, mx);
    }
    out[w++] = '}';
    out[w] = '\0';

    void* res_str = bs_str_new(out, (int64_t)w);
    free(out);
    free(sorted);
    free(merged);

#ifdef _WIN32
    UnmapViewOfFile(data);
    CloseHandle(hMap);
    CloseHandle(hFile);
#else
    munmap((void*)data, sz);
#endif
    return bs_enum_new(1, (int64_t)(uintptr_t)res_str);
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

// ---- Pure C99 SHA-256 (`Crypto.sha256`) ----
static inline uint32_t sha_rotr(uint32_t x, uint32_t n) { return (x >> n) | (x << (32 - n)); }

static void sha256_compress_block(uint32_t H[8], const uint8_t blk[64]) {
    static const uint32_t K[64] = {
        0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,
        0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,
        0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,
        0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,
        0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,
        0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,
        0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,
        0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2
    };
    uint32_t w[64];
    for (int i = 0; i < 16; i++) {
        w[i] = ((uint32_t)blk[i*4] << 24) | ((uint32_t)blk[i*4 + 1] << 16)
             | ((uint32_t)blk[i*4 + 2] << 8) | (uint32_t)blk[i*4 + 3];
    }
    for (int i = 16; i < 64; i++) {
        uint32_t s0 = sha_rotr(w[i-15], 7) ^ sha_rotr(w[i-15], 18) ^ (w[i-15] >> 3);
        uint32_t s1 = sha_rotr(w[i-2], 17) ^ sha_rotr(w[i-2], 19) ^ (w[i-2] >> 10);
        w[i] = w[i-16] + s0 + w[i-7] + s1;
    }
    uint32_t a=H[0],b=H[1],c=H[2],d=H[3],e=H[4],f=H[5],g=H[6],h=H[7];
    for (int i = 0; i < 64; i++) {
        uint32_t S1 = sha_rotr(e, 6) ^ sha_rotr(e, 11) ^ sha_rotr(e, 25);
        uint32_t ch = (e & f) ^ ((~e) & g);
        uint32_t t1 = h + S1 + ch + K[i] + w[i];
        uint32_t S0 = sha_rotr(a, 2) ^ sha_rotr(a, 13) ^ sha_rotr(a, 22);
        uint32_t maj = (a & b) ^ (a & c) ^ (b & c);
        uint32_t t2 = S0 + maj;
        h = g; g = f; f = e; e = d + t1;
        d = c; c = b; b = a; a = t1 + t2;
    }
    H[0]+=a; H[1]+=b; H[2]+=c; H[3]+=d; H[4]+=e; H[5]+=f; H[6]+=g; H[7]+=h;
}

static void sha256_finish_from(const uint32_t mid[8], uint64_t prefix_bytes, const uint8_t* tail, size_t tlen, uint8_t out32[32]) {
    uint32_t H[8];
    memcpy(H, mid, sizeof(H));
    uint64_t bit_len = (prefix_bytes + (uint64_t)tlen) * 8ULL;
    size_t padded_len = ((tlen + 9 + 63) / 64) * 64;
    uint8_t stack_buf[512];
    uint8_t* buf = (padded_len <= sizeof(stack_buf)) ? stack_buf : (uint8_t*)malloc(padded_len);
    if (!buf) { fprintf(stderr, "[brainstorm] oom\n"); exit(1); }
    if (tlen > 0) memcpy(buf, tail, tlen);
    buf[tlen] = 0x80;
    if (padded_len > tlen + 1) memset(buf + tlen + 1, 0, padded_len - tlen - 1);
    for (int i = 0; i < 8; i++) buf[padded_len - 1 - i] = (uint8_t)((bit_len >> (i * 8)) & 0xff);
    for (size_t off = 0; off < padded_len; off += 64) sha256_compress_block(H, buf + off);
    if (buf != stack_buf) free(buf);
    for (int i = 0; i < 8; i++) {
        out32[i*4]   = (uint8_t)((H[i] >> 24) & 0xff);
        out32[i*4+1] = (uint8_t)((H[i] >> 16) & 0xff);
        out32[i*4+2] = (uint8_t)((H[i] >> 8) & 0xff);
        out32[i*4+3] = (uint8_t)(H[i] & 0xff);
    }
}

static void sha256_raw_bytes(const uint8_t* msg, size_t len, uint8_t out32[32]) {
    static const uint32_t H0[8] = {
        0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a,
        0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19
    };
    sha256_finish_from(H0, 0, msg, len, out32);
}

static void* bs_bytes32_to_hex_str(const uint8_t raw[32]) {
    static const char HEX[17] = "0123456789abcdef";
    void* p = bs_alloc_raw(BS_KIND_STR, 64, 65);
    char* dst = (char*)p + sizeof(BsHeader);
    for (int i = 0; i < 32; i++) {
        dst[i * 2]     = HEX[raw[i] >> 4];
        dst[i * 2 + 1] = HEX[raw[i] & 0x0f];
    }
    dst[64] = '\0';
    return p;
}

void* bs_sha256(void* s_ptr) {
    int64_t len = 0;
    const uint8_t* msg = (const uint8_t*)bs_str_cstr(s_ptr, &len);
    uint8_t out32[32];
    sha256_raw_bytes(msg, (size_t)len, out32);
    return bs_bytes32_to_hex_str(out32);
}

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

void* bs_intbuf_from_list(void* list) {
    int64_t n = list ? (int64_t)((BsHeader*)list)->meta : 0;
    void* ib = bs_alloc(BS_KIND_INTBUF, (uint32_t)n, n * 8);
    if (n > 0) {
        int64_t* src = bs_list_data(list);
        int64_t* dst = (int64_t*)((char*)ib + sizeof(BsHeader));
        memcpy(dst, src, (size_t)(n * 8));
    }
    return ib;
}

void* bs_floatbuf_from_list(void* list) {
    int64_t n = list ? (int64_t)((BsHeader*)list)->meta : 0;
    void* fb = bs_alloc(BS_KIND_FLOATBUF, (uint32_t)n, n * 8);
    if (n > 0) {
        int64_t* src = bs_list_data(list);
        int64_t* dst = (int64_t*)((char*)fb + sizeof(BsHeader));
        memcpy(dst, src, (size_t)(n * 8));
    }
    return fb;
}

// Mutable in-place growable ByteBuf: body[0] = uint8_t* data, body[1] = len, body[2] = cap
void* bs_bytebuf_new(void) {
    void* bb = bs_alloc(BS_KIND_BYTEBUF, 0, 24);
    int64_t* body = (int64_t*)((char*)bb + sizeof(BsHeader));
    int64_t cap = 64;
    uint8_t* data = (uint8_t*)malloc((size_t)cap);
    body[0] = (int64_t)(uintptr_t)data;
    body[1] = 0;
    body[2] = cap;
    return bb;
}

static void bytebuf_reserve(int64_t* body, int64_t need) {
    int64_t cap = body[2];
    if (need <= cap) return;
    while (cap < need) cap *= 2;
    uint8_t* nd = (uint8_t*)realloc((void*)(uintptr_t)body[0], (size_t)cap);
    if (!nd) { fprintf(stderr, "[brainstorm] bytebuf oom\n"); exit(1); }
    body[0] = (int64_t)(uintptr_t)nd;
    body[2] = cap;
}

void bs_bytebuf_push(void* bb, int64_t b) {
    if (!bb) return;
    int64_t* body = (int64_t*)((char*)bb + sizeof(BsHeader));
    int64_t len = body[1];
    bytebuf_reserve(body, len + 1);
    ((uint8_t*)(uintptr_t)body[0])[len] = (uint8_t)(b & 0xFF);
    body[1] = len + 1;
    ((BsHeader*)bb)->meta = (uint32_t)(len + 1);
}

void bs_bytebuf_push_bytes(void* bb, void* bs) {
    if (!bb || !bs) return;
    int64_t add = (int64_t)((BsHeader*)bs)->meta;
    if (add <= 0) return;
    int64_t* body = (int64_t*)((char*)bb + sizeof(BsHeader));
    int64_t len = body[1];
    bytebuf_reserve(body, len + add);
    memcpy(((uint8_t*)(uintptr_t)body[0]) + len, (char*)bs + sizeof(BsHeader), (size_t)add);
    body[1] = len + add;
    ((BsHeader*)bb)->meta = (uint32_t)(len + add);
}

int64_t bs_bytebuf_len(void* bb) {
    if (!bb) return 0;
    int64_t* body = (int64_t*)((char*)bb + sizeof(BsHeader));
    return body[1];
}

void* bs_bytebuf_to_bytes(void* bb) {
    if (!bb) return bs_alloc(BS_KIND_BYTES, 0, 0);
    int64_t* body = (int64_t*)((char*)bb + sizeof(BsHeader));
    int64_t len = body[1];
    void* out = bs_alloc(BS_KIND_BYTES, (uint32_t)len, len);
    if (len > 0) memcpy((char*)out + sizeof(BsHeader), (void*)(uintptr_t)body[0], (size_t)len);
    return out;
}

void* bs_bytebuf_to_list(void* bb) {
    if (!bb) return bs_list_alloc(0);
    int64_t* body = (int64_t*)((char*)bb + sizeof(BsHeader));
    int64_t len = body[1];
    void* list = bs_list_alloc(len);
    int64_t* dst = bs_list_data(list);
    const uint8_t* src = (const uint8_t*)(uintptr_t)body[0];
    for (int64_t i = 0; i < len; i++) dst[i] = (int64_t)src[i];
    return list;
}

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

// ---- Mutable Contiguous StrBuf (O(1) amortized string builder) ----
void* bs_strbuf_new(void) {
    void* sb = bs_alloc_raw(BS_KIND_STRBUF, 0, 24);
    int64_t* body = (int64_t*)((char*)sb + sizeof(BsHeader));
    int64_t cap = 128;
    char* data = (char*)malloc((size_t)cap);
    if (!data) { fprintf(stderr, "[brainstorm] strbuf oom\n"); exit(1); }
    body[0] = (int64_t)(uintptr_t)data;
    body[1] = 0;
    body[2] = cap;
    return sb;
}

static inline void strbuf_reserve(int64_t* body, int64_t need) {
    if (need > (int64_t)INT32_MAX - 1) {
        fprintf(stderr, "[brainstorm] strbuf length overflow\n");
        exit(1);
    }
    int64_t cap = body[2];
    if (need <= cap) return;
    while (cap < need) cap *= 2;
    char* nd = (char*)realloc((void*)(uintptr_t)body[0], (size_t)cap);
    if (!nd) { fprintf(stderr, "[brainstorm] strbuf oom\n"); exit(1); }
    body[0] = (int64_t)(uintptr_t)nd;
    body[2] = cap;
}

void bs_strbuf_push(void* sb, void* s_ptr) {
    if (!sb || !s_ptr) return;
    int64_t add = 0;
    const char* s = bs_str_cstr(s_ptr, &add);
    if (add <= 0) return;
    int64_t* body = (int64_t*)((char*)sb + sizeof(BsHeader));
    int64_t len = body[1];
    strbuf_reserve(body, len + add);
    memcpy(((char*)(uintptr_t)body[0]) + len, s, (size_t)add);
    body[1] = len + add;
    ((BsHeader*)sb)->meta = (uint32_t)(len + add);
}

void bs_strbuf_push_line(void* sb, void* s_ptr) {
    if (!sb) return;
    int64_t add = 0;
    const char* s = s_ptr ? bs_str_cstr(s_ptr, &add) : "";
    int64_t* body = (int64_t*)((char*)sb + sizeof(BsHeader));
    int64_t len = body[1];
    strbuf_reserve(body, len + add + 1);
    char* dst = ((char*)(uintptr_t)body[0]) + len;
    if (add > 0) memcpy(dst, s, (size_t)add);
    dst[add] = '\n';
    body[1] = len + add + 1;
    ((BsHeader*)sb)->meta = (uint32_t)(len + add + 1);
}

void bs_strbuf_push_int(void* sb, int64_t v) {
    if (!sb) return;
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
    int64_t* body = (int64_t*)((char*)sb + sizeof(BsHeader));
    int64_t len = body[1];
    strbuf_reserve(body, len + n);
    char* dst = ((char*)(uintptr_t)body[0]) + len;
    for (int i = 0; i < n; i++) dst[i] = tmp[n - 1 - i];
    body[1] = len + n;
    ((BsHeader*)sb)->meta = (uint32_t)(len + n);
}

void bs_strbuf_push_byte(void* sb, int64_t b) {
    if (!sb) return;
    int64_t* body = (int64_t*)((char*)sb + sizeof(BsHeader));
    int64_t len = body[1];
    strbuf_reserve(body, len + 1);
    ((char*)(uintptr_t)body[0])[len] = (char)(b & 0xFF);
    body[1] = len + 1;
    ((BsHeader*)sb)->meta = (uint32_t)(len + 1);
}

int64_t bs_strbuf_len(void* sb) {
    if (!sb) return 0;
    return ((int64_t*)((char*)sb + sizeof(BsHeader)))[1];
}

void* bs_strbuf_to_str(void* sb) {
    if (!sb) return (void*)&BS_EMPTY_STR;
    int64_t* body = (int64_t*)((char*)sb + sizeof(BsHeader));
    return bs_str_new((const char*)(uintptr_t)body[0], body[1]);
}

void bs_strbuf_clear(void* sb) {
    if (!sb) return;
    int64_t* body = (int64_t*)((char*)sb + sizeof(BsHeader));
    body[1] = 0;
    ((BsHeader*)sb)->meta = 0;
}

// ---- Packed BitSet (1 bit per flag â€” 64x less memory than List<int>/IntBuf) ----
void* bs_bitset_alloc(int64_t n_bits) {
    if (n_bits < 0) n_bits = 0;
    if (n_bits > 1073741824LL) {
        fprintf(stderr, "[brainstorm] bitset size overflow\n");
        exit(1);
    }
    int64_t words = (n_bits + 63) / 64;
    if (words < 1) words = 1;
    return bs_alloc(BS_KIND_BITSET, (uint32_t)n_bits, words * 8);
}

void bs_bitset_set(void* bs, int64_t idx) {
    if (!bs || idx < 0) return;
    int64_t n = (int64_t)((BsHeader*)bs)->meta;
    if (idx >= n) return;
    uint64_t* w = (uint64_t*)((char*)bs + sizeof(BsHeader));
    w[idx >> 6] |= (1ULL << (idx & 63));
}

void bs_bitset_clear(void* bs, int64_t idx) {
    if (!bs || idx < 0) return;
    int64_t n = (int64_t)((BsHeader*)bs)->meta;
    if (idx >= n) return;
    uint64_t* w = (uint64_t*)((char*)bs + sizeof(BsHeader));
    w[idx >> 6] &= ~(1ULL << (idx & 63));
}

int8_t bs_bitset_test(void* bs, int64_t idx) {
    if (!bs || idx < 0) return 0;
    int64_t n = (int64_t)((BsHeader*)bs)->meta;
    if (idx >= n) return 0;
    const uint64_t* w = (const uint64_t*)((const char*)bs + sizeof(BsHeader));
    return (w[idx >> 6] & (1ULL << (idx & 63))) ? 1 : 0;
}

int64_t bs_bitset_count(void* bs) {
    if (!bs) return 0;
    int64_t n = (int64_t)((BsHeader*)bs)->meta;
    int64_t words = (n + 63) / 64;
    const uint64_t* w = (const uint64_t*)((const char*)bs + sizeof(BsHeader));
    int64_t total = 0;
    for (int64_t i = 0; i < words; i++) {
        uint64_t v = w[i];
        v = v - ((v >> 1) & 0x5555555555555555ULL);
        v = (v & 0x3333333333333333ULL) + ((v >> 2) & 0x3333333333333333ULL);
        total += (int64_t)((((v + (v >> 4)) & 0x0f0f0f0f0f0f0f0fULL) * 0x0101010101010101ULL) >> 56);
    }
    return total;
}

void bs_bitset_reset(void* bs) {
    if (!bs) return;
    int64_t n = (int64_t)((BsHeader*)bs)->meta;
    int64_t words = (n + 63) / 64;
    if (words > 0) memset((char*)bs + sizeof(BsHeader), 0, (size_t)words * 8);
}

// ---- Integer-Keyed IntMap (O(1) Open-Addressing splitmix64 Hash Table) ----
static inline uint64_t bs_int_hash(int64_t k) {
    uint64_t x = (uint64_t)k + 0x9e3779b97f4a7c15ULL;
    x = (x ^ (x >> 30)) * 0xbf58476d1ce4e5b9ULL;
    x = (x ^ (x >> 27)) * 0x94d049bb133111ebULL;
    return x ^ (x >> 31);
}

static void* bs_intmap_alloc_cap(int64_t cap) {
    void* p = bs_alloc_raw(BS_KIND_INTMAP, 0, 48);
    int64_t* b = (int64_t*)((char*)p + sizeof(BsHeader));
    void* ks = malloc((size_t)cap * sizeof(int64_t));
    void* vs = malloc((size_t)cap * sizeof(int64_t));
    void* st = calloc((size_t)cap, sizeof(uint8_t));
    if (!ks || !vs || !st) { fprintf(stderr, "[brainstorm] out of memory\n"); exit(1); }
    b[0] = 0;
    b[1] = cap;
    b[2] = (int64_t)(uintptr_t)ks;
    b[3] = (int64_t)(uintptr_t)vs;
    b[4] = (int64_t)(uintptr_t)st;
    b[5] = 0;
    return p;
}

static inline void intmap_insert_raw(int64_t* ks, int64_t* vs, uint8_t* st, int64_t cap, int64_t key, int64_t val) {
    uint64_t mask = (uint64_t)(cap - 1);
    uint64_t idx = bs_int_hash(key) & mask;
    while (st[idx] == 1) idx = (idx + 1) & mask;
    ks[idx] = key;
    vs[idx] = val;
    st[idx] = 1;
}

static void intmap_rehash_inplace(int64_t* b, int64_t ncap) {
    int64_t ocap = b[1];
    int64_t* ok = (int64_t*)(uintptr_t)b[2];
    int64_t* ov = (int64_t*)(uintptr_t)b[3];
    uint8_t* ost = (uint8_t*)(uintptr_t)b[4];
    int64_t* nk = (int64_t*)malloc((size_t)ncap * sizeof(int64_t));
    int64_t* nv = (int64_t*)malloc((size_t)ncap * sizeof(int64_t));
    uint8_t* nst = (uint8_t*)calloc((size_t)ncap, sizeof(uint8_t));
    if (!nk || !nv || !nst) { fprintf(stderr, "[brainstorm] out of memory\n"); exit(1); }
    int64_t live = 0;
    for (int64_t i = 0; i < ocap; i++) {
        if (ost[i] == 1) {
            intmap_insert_raw(nk, nv, nst, ncap, ok[i], ov[i]);
            live++;
        }
    }
    free(ok); free(ov); free(ost);
    b[0] = live;
    b[1] = ncap;
    b[2] = (int64_t)(uintptr_t)nk;
    b[3] = (int64_t)(uintptr_t)nv;
    b[4] = (int64_t)(uintptr_t)nst;
    b[5] = live;
}

void* bs_intmap_new(void) {
    void* p = bs_alloc_raw(BS_KIND_INTMAP, 0, 48);
    int64_t* b = (int64_t*)((char*)p + sizeof(BsHeader));
    b[0] = 0; b[1] = 0; b[2] = 0; b[3] = 0; b[4] = 0; b[5] = 0;
    return p;
}

void* bs_intmap_set(void* m, int64_t key, int64_t val) {
    if (!m) {
        void* fresh = bs_intmap_alloc_cap(8);
        int64_t* nb = (int64_t*)((char*)fresh + sizeof(BsHeader));
        intmap_insert_raw((int64_t*)(uintptr_t)nb[2], (int64_t*)(uintptr_t)nb[3], (uint8_t*)(uintptr_t)nb[4], 8, key, val);
        nb[0] = 1; nb[5] = 1;
        return fresh;
    }
    int64_t* ob = (int64_t*)((char*)m + sizeof(BsHeader));
    int64_t olen = ob[0], ocap = ob[1];
    int64_t* ok = (int64_t*)(uintptr_t)ob[2];
    int64_t* ov = (int64_t*)(uintptr_t)ob[3];
    uint8_t* ost = (uint8_t*)(uintptr_t)ob[4];

    int64_t ncap = ocap < 8 ? 8 : ocap;
    while ((olen + 1) * 10 >= ncap * 7) ncap *= 2;
    void* fresh = bs_intmap_alloc_cap(ncap);
    int64_t* nb = (int64_t*)((char*)fresh + sizeof(BsHeader));
    int64_t* nk = (int64_t*)(uintptr_t)nb[2];
    int64_t* nv = (int64_t*)(uintptr_t)nb[3];
    uint8_t* nst = (uint8_t*)(uintptr_t)nb[4];

    int replaced = 0;
    int64_t live = 0;
    if (ost) {
        for (int64_t i = 0; i < ocap; i++) {
            if (ost[i] == 1) {
                if (ok[i] == key) {
                    intmap_insert_raw(nk, nv, nst, ncap, key, val);
                    replaced = 1;
                } else {
                    intmap_insert_raw(nk, nv, nst, ncap, ok[i], ov[i]);
                }
                live++;
            }
        }
    }
    if (!replaced) {
        intmap_insert_raw(nk, nv, nst, ncap, key, val);
        live++;
    }
    nb[0] = live;
    nb[5] = live;
    return fresh;
}

void* bs_intmap_set_mut(void* m, int64_t key, int64_t val) {
    if (m && ((BsHeader*)m)->rc == 1) {
        int64_t* b = (int64_t*)((char*)m + sizeof(BsHeader));
        int64_t cap = b[1];
        if (cap == 0 || (b[5] + 1) * 10 >= cap * 7) {
            int64_t ncap = (cap == 0) ? 8 : (((b[0] + 1) * 10 >= cap * 7) ? (cap * 2) : cap);
            intmap_rehash_inplace(b, ncap);
            cap = b[1];
        }
        int64_t* ks = (int64_t*)(uintptr_t)b[2];
        int64_t* vs = (int64_t*)(uintptr_t)b[3];
        uint8_t* st = (uint8_t*)(uintptr_t)b[4];
        uint64_t mask = (uint64_t)(cap - 1);
        uint64_t idx = bs_int_hash(key) & mask;
        int64_t first_tomb = -1;
        for (;;) {
            if (st[idx] == 0) {
                uint64_t dst = (first_tomb >= 0) ? (uint64_t)first_tomb : idx;
                ks[dst] = key;
                vs[dst] = val;
                st[dst] = 1;
                b[0] += 1;
                if (first_tomb < 0) b[5] += 1;
                return m;
            }
            if (st[idx] == 2) {
                if (first_tomb < 0) first_tomb = (int64_t)idx;
            } else if (ks[idx] == key) {
                vs[idx] = val;
                return m;
            }
            idx = (idx + 1) & mask;
        }
    }
    return bs_intmap_set(m, key, val);
}

void* bs_intmap_get(void* m, int64_t key) {
    int64_t* b = (int64_t*)((char*)m + sizeof(BsHeader));
    if (b[0] == 0) return bs_enum_new(0, 0);
    int64_t cap = b[1];
    int64_t* ks = (int64_t*)(uintptr_t)b[2];
    int64_t* vs = (int64_t*)(uintptr_t)b[3];
    uint8_t* st = (uint8_t*)(uintptr_t)b[4];
    uint64_t mask = (uint64_t)(cap - 1);
    uint64_t idx = bs_int_hash(key) & mask;
    for (;;) {
        if (st[idx] == 0) return bs_enum_new(0, 0);
        if (st[idx] == 1 && ks[idx] == key) return bs_enum_new(1, vs[idx]);
        idx = (idx + 1) & mask;
    }
}

int8_t bs_intmap_has(void* m, int64_t key) {
    int64_t* b = (int64_t*)((char*)m + sizeof(BsHeader));
    if (b[0] == 0) return 0;
    int64_t cap = b[1];
    int64_t* ks = (int64_t*)(uintptr_t)b[2];
    uint8_t* st = (uint8_t*)(uintptr_t)b[4];
    uint64_t mask = (uint64_t)(cap - 1);
    uint64_t idx = bs_int_hash(key) & mask;
    for (;;) {
        if (st[idx] == 0) return 0;
        if (st[idx] == 1 && ks[idx] == key) return 1;
        idx = (idx + 1) & mask;
    }
}

void* bs_intmap_remove(void* m, int64_t key) {
    int64_t* ob = (int64_t*)((char*)m + sizeof(BsHeader));
    int64_t ocap = ob[1];
    int64_t* ok = (int64_t*)(uintptr_t)ob[2];
    int64_t* ov = (int64_t*)(uintptr_t)ob[3];
    uint8_t* ost = (uint8_t*)(uintptr_t)ob[4];

    int64_t ncap = ocap < 16 ? 16 : ocap;
    void* fresh = bs_intmap_alloc_cap(ncap);
    int64_t* nb = (int64_t*)((char*)fresh + sizeof(BsHeader));
    int64_t* nk = (int64_t*)(uintptr_t)nb[2];
    int64_t* nv = (int64_t*)(uintptr_t)nb[3];
    uint8_t* nst = (uint8_t*)(uintptr_t)nb[4];

    int64_t out_len = 0;
    for (int64_t i = 0; i < ocap; i++) {
        if (ost[i] == 1 && ok[i] != key) {
            intmap_insert_raw(nk, nv, nst, ncap, ok[i], ov[i]);
            out_len++;
        }
    }
    nb[0] = out_len;
    nb[5] = out_len;
    return fresh;
}

int64_t bs_intmap_len(void* m) {
    int64_t* b = (int64_t*)((char*)m + sizeof(BsHeader));
    return b[0];
}

void* bs_intmap_keys(void* m) {
    int64_t* b = (int64_t*)((char*)m + sizeof(BsHeader));
    int64_t len = b[0];
    int64_t cap = b[1];
    int64_t* ks = (int64_t*)(uintptr_t)b[2];
    uint8_t* st = (uint8_t*)(uintptr_t)b[4];
    void* l = bs_list_alloc(len);
    int64_t* dst = bs_list_data(l);
    int64_t w = 0;
    for (int64_t i = 0; i < cap; i++) {
        if (st[i] == 1) dst[w++] = ks[i];
    }
    return l;
}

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

void* bs_crypto_hmac_sha256(void* key_s, void* msg_s) {
    int64_t klen = 0, mlen = 0;
    const uint8_t* key = (const uint8_t*)bs_str_cstr(key_s, &klen);
    const uint8_t* msg = (const uint8_t*)bs_str_cstr(msg_s, &mlen);
    uint8_t kblk[64];
    memset(kblk, 0, 64);
    if (klen > 64) {
        sha256_raw_bytes(key, (size_t)klen, kblk);
    } else if (klen > 0) {
        memcpy(kblk, key, (size_t)klen);
    }
    uint8_t inner_stack[512];
    size_t in_len = 64 + (size_t)mlen;
    uint8_t* inner = (in_len <= sizeof(inner_stack)) ? inner_stack : (uint8_t*)malloc(in_len);
    if (!inner) { fprintf(stderr, "[brainstorm] oom\n"); exit(1); }
    for (int i = 0; i < 64; i++) inner[i] = kblk[i] ^ 0x36;
    if (mlen > 0) memcpy(inner + 64, msg, (size_t)mlen);
    uint8_t ihash[32];
    sha256_raw_bytes(inner, in_len, ihash);
    if (inner != inner_stack) free(inner);

    uint8_t outer[96];
    for (int i = 0; i < 64; i++) outer[i] = kblk[i] ^ 0x5c;
    memcpy(outer + 64, ihash, 32);
    uint8_t ohash[32];
    sha256_raw_bytes(outer, 96, ohash);
    return bs_bytes32_to_hex_str(ohash);
}

// Fast zero-alloc iterative HMAC-SHA256 KDF with precomputed SHA-256 midstates (bit-identical to std.crypto.aead.derive_key_bytes)
void* bs_crypto_kdf_sha256(void* pass_s, void* salt_s, int64_t rounds) {
    if (rounds < 1) rounds = 1;
    int64_t plen = 0, slen = 0;
    const uint8_t* pass = (const uint8_t*)bs_str_cstr(pass_s, &plen);
    const uint8_t* salt = (const uint8_t*)bs_str_cstr(salt_s, &slen);
    uint8_t kblk[64];
    memset(kblk, 0, 64);
    if (plen > 64) {
        sha256_raw_bytes(pass, (size_t)plen, kblk);
    } else if (plen > 0) {
        memcpy(kblk, pass, (size_t)plen);
    }
    uint8_t ipad[64], opad[64];
    for (int i = 0; i < 64; i++) {
        ipad[i] = kblk[i] ^ 0x36;
        opad[i] = kblk[i] ^ 0x5c;
    }
    static const uint32_t H0[8] = {
        0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a,
        0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19
    };
    uint32_t mid_in[8], mid_out[8];
    memcpy(mid_in, H0, sizeof(H0));
    memcpy(mid_out, H0, sizeof(H0));
    sha256_compress_block(mid_in, ipad);
    sha256_compress_block(mid_out, opad);

    uint8_t msg_stack[512];
    size_t max_msg = 64 + 1 + (size_t)slen + 1 + 24;
    uint8_t* msg = (max_msg <= sizeof(msg_stack)) ? msg_stack : (uint8_t*)malloc(max_msg);
    if (!msg) { fprintf(stderr, "[brainstorm] oom\n"); exit(1); }

    static const char HEX[17] = "0123456789abcdef";
    uint8_t ihash[32], ohash[32];

    // Round 0: "{salt}:0"
    size_t pos = 0;
    if (slen > 0) { memcpy(msg, salt, (size_t)slen); pos = (size_t)slen; }
    msg[pos++] = ':';
    msg[pos++] = '0';
    sha256_finish_from(mid_in, 64, msg, pos, ihash);
    sha256_finish_from(mid_out, 64, ihash, 32, ohash);

    // Rounds 1..rounds-1: "{acc_hex}:{salt}:{i}"
    for (int64_t r = 1; r < rounds; r++) {
        pos = 0;
        for (int j = 0; j < 32; j++) {
            msg[pos++] = (uint8_t)HEX[ohash[j] >> 4];
            msg[pos++] = (uint8_t)HEX[ohash[j] & 0x0f];
        }
        msg[pos++] = ':';
        if (slen > 0) { memcpy(msg + pos, salt, (size_t)slen); pos += (size_t)slen; }
        msg[pos++] = ':';
        char num[24];
        int nn = 0;
        uint64_t u = (uint64_t)r;
        do { num[nn++] = (char)('0' + (u % 10)); u /= 10; } while (u > 0);
        for (int k = nn - 1; k >= 0; k--) msg[pos++] = (uint8_t)num[k];
        sha256_finish_from(mid_in, 64, msg, pos, ihash);
        sha256_finish_from(mid_out, 64, ihash, 32, ohash);
    }
    if (msg != msg_stack) free(msg);
    void* out = bs_alloc_raw(BS_KIND_BYTES, 32, 32);
    memcpy((char*)out + sizeof(BsHeader), ohash, 32);
    return out;
}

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

// Freestanding WebAssembly (wasm32-unknown-unknown) runtime shim for Brainstorm
// Zero libc dependency — uses a bump allocator over WASM linear memory.
#include <stdint.h>
#include <stddef.h>

extern unsigned char __heap_base;
static uintptr_t g_heap_ptr = 0;

static void* wasm_alloc(size_t n) {
    if (g_heap_ptr == 0) g_heap_ptr = ((uintptr_t)&__heap_base + 15u) & ~15u;
    size_t aligned = (n + 15u) & ~15u;
    uintptr_t p = g_heap_ptr;
    uintptr_t needed = p + aligned;
    uintptr_t cur_bytes = (uintptr_t)__builtin_wasm_memory_size(0) * 65536u;
    if (needed > cur_bytes) {
        size_t pages = ((needed - cur_bytes) + 65535u) / 65536u;
        if (pages < 4) pages = 4;
        (void)__builtin_wasm_memory_grow(0, pages);
    }
    g_heap_ptr = needed;
    return (void*)p;
}

void* memcpy(void* dst, const void* src, size_t n) {
    unsigned char* d = (unsigned char*)dst;
    const unsigned char* s = (const unsigned char*)src;
    for (size_t i = 0; i < n; i++) d[i] = s[i];
    return dst;
}

void* memset(void* dst, int v, size_t n) {
    unsigned char* d = (unsigned char*)dst;
    for (size_t i = 0; i < n; i++) d[i] = (unsigned char)v;
    return dst;
}

int memcmp(const void* a, const void* b, size_t n) {
    const unsigned char* x = (const unsigned char*)a;
    const unsigned char* y = (const unsigned char*)b;
    for (size_t i = 0; i < n; i++) {
        if (x[i] != y[i]) return (int)x[i] - (int)y[i];
    }
    return 0;
}

typedef struct {
    int64_t rc;
    uint32_t kind;
    uint32_t meta;
} BsHeader;

void* bs_alloc(uint32_t kind, uint32_t meta, int64_t payload_bytes) {
    int64_t pay = payload_bytes > 0 ? payload_bytes : 0;
    size_t total = sizeof(BsHeader) + (size_t)pay;
    BsHeader* h = (BsHeader*)wasm_alloc(total);
    memset(h, 0, total);
    h->rc = 1;
    h->kind = kind;
    h->meta = meta;
    return h;
}

void* bs_rt_alloc_raw(uint32_t kind, uint32_t meta, int64_t payload_bytes) {
    return bs_alloc(kind, meta, payload_bytes);
}

void bs_inc_rc(void* p) {
    if (!p) return;
    BsHeader* h = (BsHeader*)p;
    if (h->rc > 0) h->rc++;
}

void bs_dec_rc(void* p) {
    (void)p;
}

void* bs_str_new(const char* data, int64_t len) {
    if (len < 0) len = 0;
    BsHeader* h = (BsHeader*)bs_alloc(1, (uint32_t)len, len + 1);
    char* dst = (char*)(h + 1);
    if (data && len > 0) memcpy(dst, data, (size_t)len);
    dst[len] = 0;
    return h;
}

void* bs_str_concat(void* a, void* b) {
    int64_t la = a ? (int64_t)((BsHeader*)a)->meta : 0;
    int64_t lb = b ? (int64_t)((BsHeader*)b)->meta : 0;
    BsHeader* h = (BsHeader*)bs_alloc(1, (uint32_t)(la + lb), la + lb + 1);
    char* dst = (char*)(h + 1);
    if (a && la > 0) memcpy(dst, (char*)a + 16, (size_t)la);
    if (b && lb > 0) memcpy(dst + la, (char*)b + 16, (size_t)lb);
    dst[la + lb] = 0;
    return h;
}

int8_t bs_str_eq(void* a, void* b) {
    if (a == b) return 1;
    if (!a || !b) return 0;
    uint32_t la = ((BsHeader*)a)->meta;
    uint32_t lb = ((BsHeader*)b)->meta;
    if (la != lb) return 0;
    return memcmp((char*)a + 16, (char*)b + 16, (size_t)la) == 0 ? 1 : 0;
}

void* bs_str_slice(void* s, int64_t start, int64_t end) {
    if (!s) return bs_str_new("", 0);
    int64_t n = (int64_t)((BsHeader*)s)->meta;
    if (start < 0) start = 0;
    if (end > n) end = n;
    if (end <= start) return bs_str_new("", 0);
    return bs_str_new((char*)s + 16 + start, end - start);
}

void* bs_int_to_str(int64_t v) {
    char tmp[32];
    int neg = v < 0;
    uint64_t u = neg ? (uint64_t)(-(v + 1)) + 1u : (uint64_t)v;
    int i = 0;
    if (u == 0) tmp[i++] = '0';
    while (u > 0) { tmp[i++] = (char)('0' + (u % 10u)); u /= 10u; }
    if (neg) tmp[i++] = '-';
    char out[32];
    for (int j = 0; j < i; j++) out[j] = tmp[i - 1 - j];
    return bs_str_new(out, i);
}

void* bs_bool_to_str(int8_t b) {
    return b ? bs_str_new("true", 4) : bs_str_new("false", 5);
}

void* bs_enum_new(int64_t tag, int64_t payload0) {
    BsHeader* h = (BsHeader*)bs_alloc(7, 1, 16);
    int64_t* pay = (int64_t*)(h + 1);
    pay[0] = tag;
    pay[1] = payload0;
    return h;
}

void* bs_list_alloc(int64_t len) {
    if (len < 0) len = 0;
    int64_t cap = len > 8 ? len : 8;
    BsHeader* h = (BsHeader*)bs_alloc(2, (uint32_t)len, 16);
    int64_t* meta = (int64_t*)(h + 1);
    int64_t* data = (int64_t*)wasm_alloc((size_t)cap * 8u);
    memset(data, 0, (size_t)cap * 8u);
    meta[0] = cap;
    meta[1] = (int64_t)(uintptr_t)data;
    return h;
}

void* bs_list_push(void* list, int64_t val) {
    int64_t old_len = list ? (int64_t)((BsHeader*)list)->meta : 0;
    void* nl = bs_list_alloc(old_len + 1);
    int64_t* dst = (int64_t*)(uintptr_t)((int64_t*)((char*)nl + 16))[1];
    if (list && old_len > 0) {
        int64_t* src = (int64_t*)(uintptr_t)((int64_t*)((char*)list + 16))[1];
        memcpy(dst, src, (size_t)old_len * 8u);
    }
    dst[old_len] = val;
    return nl;
}

void bs_todo(void* msg) {
    (void)msg;
    __builtin_trap();
}

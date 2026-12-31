; Brainstorm self-hosted LLVM IR
declare ptr @bs_alloc(i32, i32, i64)
declare void @bs_inc_rc(ptr)
declare void @bs_dec_rc(ptr)
declare void @bs_assign_dec(ptr, ptr)
declare ptr @bs_record_reuse(ptr, i64)
declare ptr @bs_enum_new(i64, i64)
declare ptr @bs_list_alloc(i64)
declare ptr @bs_list_push(ptr, i64)
declare ptr @bs_list_join(ptr, ptr)
declare ptr @bs_str_new(ptr, i64)
declare ptr @bs_str_concat(ptr, ptr)
declare i8 @bs_str_eq(ptr, ptr)
declare i64 @bs_str_len(ptr)
declare ptr @bs_str_trim(ptr)
declare ptr @bs_str_upper(ptr)
declare ptr @bs_str_lower(ptr)
declare i8 @bs_str_contains(ptr, ptr)
declare i8 @bs_str_starts_with(ptr, ptr)
declare i8 @bs_str_ends_with(ptr, ptr)
declare ptr @bs_str_slice(ptr, i64, i64)
declare ptr @bs_str_replace(ptr, ptr, ptr)
declare i64 @bs_str_index_of(ptr, ptr)
declare i64 @bs_str_index_of_from(ptr, ptr, i64)
declare i64 @bs_str_count_byte(ptr, i64, i64, i64)
declare i64 @bs_str_last_index_of(ptr, ptr)
declare ptr @bs_str_split(ptr, ptr)
declare ptr @bs_str_lines(ptr)
declare ptr @bs_str_to_int(ptr)
declare ptr @bs_int_to_str(i64)
declare ptr @bs_bool_to_str(i8)
declare ptr @bs_float_to_str(double)
declare ptr @bs_bytes_from_str(ptr)
declare ptr @bs_bytes_to_hex(ptr)
declare ptr @bs_bytes_from_hex(ptr)
declare void @bs_arena_begin()
declare void @bs_arena_end()
declare i64 @bs_arena_used()
declare ptr @bs_arena_persist_str(ptr)
declare ptr @bs_arena_persist_bytes(ptr)
declare ptr @bs_bytes_slice(ptr, i64, i64)
declare ptr @bs_bytes_append(ptr, ptr)
declare i64 @bs_bytes_read_i32(ptr, i64)
declare void @bs_bytes_write_i32(ptr, i64, i64)
declare ptr @bs_intbuf_from_list(ptr)
declare ptr @bs_floatbuf_from_list(ptr)
declare ptr @bs_bytebuf_new()
declare void @bs_bytebuf_push(ptr, i64)
declare void @bs_bytebuf_push_bytes(ptr, ptr)
declare i64 @bs_bytebuf_len(ptr)
declare ptr @bs_bytebuf_to_bytes(ptr)
declare ptr @bs_bytebuf_to_list(ptr)
declare ptr @bs_strbuf_new()
declare void @bs_strbuf_push(ptr, ptr)
declare void @bs_strbuf_push_line(ptr, ptr)
declare void @bs_strbuf_push_int(ptr, i64)
declare void @bs_strbuf_push_byte(ptr, i64)
declare i64 @bs_strbuf_len(ptr)
declare ptr @bs_strbuf_to_str(ptr)
declare void @bs_strbuf_clear(ptr)
declare ptr @bs_bitset_alloc(i64)
declare void @bs_bitset_set(ptr, i64)
declare void @bs_bitset_clear(ptr, i64)
declare i8 @bs_bitset_test(ptr, i64)
declare i64 @bs_bitset_count(ptr)
declare void @bs_bitset_reset(ptr)
declare i64 @bs_simd_dot_i64(ptr, ptr, i64, i64, i64)
declare i64 @bs_simd_dot_i8(ptr, ptr, i64, i64, i64)
declare i64 @bs_simd_sad_u8(ptr, ptr, i64, i64, i64)
declare void @bs_simd_add_i64(ptr, ptr, ptr, i64)
declare i64 @bs_par_num_cpus()
declare ptr @bs_par_map_int(ptr, ptr)
declare ptr @bs_par_run_workers(i64, ptr, ptr)
declare ptr @bs_intmap_new()
declare ptr @bs_intmap_set(ptr, i64, i64)
declare ptr @bs_intmap_set_mut(ptr, i64, i64)
declare ptr @bs_intmap_get(ptr, i64)
declare i8 @bs_intmap_has(ptr, i64)
declare ptr @bs_intmap_remove(ptr, i64)
declare i64 @bs_intmap_len(ptr)
declare ptr @bs_intmap_keys(ptr)
declare ptr @bs_map_new()
declare ptr @bs_map_set(ptr, ptr, i64)
declare ptr @bs_map_set_mut(ptr, ptr, i64)
declare ptr @bs_map_remove(ptr, ptr)
declare ptr @bs_map_get(ptr, ptr)
declare ptr @bs_map_get_ptr(ptr, ptr)
declare i8 @bs_map_has(ptr, ptr)
declare i64 @bs_map_len(ptr)
declare ptr @bs_map_keys(ptr)
declare i8 @bs_json_is_valid(ptr)
declare ptr @bs_json_get_str(ptr, ptr)
declare ptr @bs_json_get_int(ptr, ptr)
declare ptr @bs_json_get_bool(ptr, ptr)
declare ptr @bs_json_get_list(ptr, ptr)
declare ptr @bs_json_get_raw(ptr, ptr)
declare ptr @bs_json_get_float(ptr, ptr)
declare ptr @bs_json_escape(ptr)
declare ptr @bs_chan_new()
declare i64 @bs_chan_send(ptr, i64)
declare ptr @bs_chan_recv(ptr)
declare ptr @bs_chan_try_recv(ptr)
declare ptr @bs_chan_recv_timeout(ptr, i64)
declare i64 @bs_chan_close(ptr)
declare i64 @bs_chan_len(ptr)
declare ptr @bs_task_spawn(ptr)
declare i64 @bs_task_await(ptr)
declare ptr @bs_task_await_timeout(ptr, i64)
declare ptr @bs_task_all(ptr)
declare void @bs_sleep_ms(i64)
declare void @bs_cli_print(ptr)
declare ptr @bs_cli_arg(i64)
declare ptr @bs_cli_args()
declare ptr @bs_cli_read_stdin()
declare ptr @bs_cli_read_line()
declare ptr @bs_cli_read_exact(i64)
declare void @bs_cli_write_raw(ptr)
declare i64 @bs_clock_now_unix()
declare i64 @bs_clock_now_ms()
declare ptr @bs_fs_read(ptr)
declare ptr @bs_fs_mmap(ptr)
declare i64 @bs_mmap_find_range(ptr, ptr, i64, i64)
declare i64 @bs_mmap_find_byte(ptr, i64, i64, i64)
declare i64 @bs_mmap_count_byte(ptr, i64, i64, i64)
declare ptr @bs_mmap_slice_str(ptr, i64, i64)
declare ptr @bs_fs_write(ptr, ptr)
declare ptr @bs_fs_append(ptr, ptr)
declare ptr @bs_fs_read_bytes(ptr)
declare ptr @bs_fs_write_bytes(ptr, ptr)
declare i8 @bs_fs_exists(ptr)
declare i8 @bs_fs_is_dir(ptr)
declare ptr @bs_fs_list_dir(ptr)
declare ptr @bs_fs_mkdir(ptr)
declare ptr @bs_fs_remove(ptr)
declare ptr @bs_env_get(ptr)
declare ptr @bs_pkg_version()
declare ptr @bs_proc_exec(ptr, ptr)
declare ptr @bs_proc_exec_batch(ptr, ptr)
declare ptr @bs_http_get(ptr)
declare ptr @bs_http_post_json(ptr, ptr)
declare ptr @bs_http_request_hdrs(ptr, ptr, ptr, ptr)
declare ptr @bs_sha256(ptr)
declare ptr @bs_crypto_hmac_sha256(ptr, ptr)
declare ptr @bs_crypto_kdf_sha256(ptr, ptr, i64)
declare ptr @bs_crypto_random_hex(i64)
declare double @bs_simd_dot_f64(ptr, ptr, i64, i64, i64)
declare double @bs_simd_l2_f64(ptr, ptr, i64, i64, i64)
declare ptr @bs_net_listen(i64)
declare ptr @bs_net_listen_addr(ptr, i64)
declare ptr @bs_net_accept(i64)
declare ptr @bs_net_read(i64, i64)
declare ptr @bs_net_write(i64, ptr)
declare void @bs_net_close(i64)
declare ptr @bs_net_connect(ptr, i64)
declare ptr @bs_net_read_bytes(i64, i64)
declare ptr @bs_net_write_bytes(i64, ptr)
declare i64 @bs_net_serve(i64, ptr)
declare void @bs_todo(ptr)
declare double @llvm.sqrt.f64(double)
declare double @llvm.fabs.f64(double)
declare double @llvm.log.f64(double)
declare double @llvm.log2.f64(double)
declare double @llvm.exp.f64(double)
declare ptr @bs_fn_core_test_gen_bs_extract_examples(ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr)
declare ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr, ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_definition_resp(ptr, ptr, ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_extract_verifies(ptr, ptr)
declare i64 @bs_fn_core_lsp_bs_lsp_find_sym_line(ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_policy_ll(ptr)
declare ptr @bs_fn_boundaries_main_bs_join_path(ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_diagnostics_notif(ptr, ptr, ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_word_at(ptr, i64, i64)
declare ptr @bs_fn_core_parser_bs_parse_module_summary(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_compress(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_hover_resp(ptr, ptr, ptr)
declare ptr @bs_fn_core_graph_bs_render_module_map(ptr)
declare ptr @bs_fn_core_lexer_bs_tokenize(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_initialize_resp(ptr)
declare ptr @bs_fn_core_tokens_bs_keyword_kind(ptr)
declare ptr @bs_fn_core_check_bs_check_modules_incremental(ptr, ptr, ptr)
declare i64 @bs_main()
declare ptr @bs_fn_core_check_bs_check_modules(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_decompress(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_runtime_decls()
declare ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_frame(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_document_symbols_resp(ptr, ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr)
declare ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr)
declare ptr @bs_fn_core_graph_bs_render_project_map(ptr)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr, ptr, i1)
declare ptr @bs_fn_core_manifest_bs_parse_manifest(ptr)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness_ex(ptr, ptr, ptr, ptr, i1)
declare ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_search_index_bsc(ptr, ptr)
declare i64 @bs_fn_core_lexer_bs_count_tokens(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_hover_text(ptr, ptr)
declare ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr, ptr)
declare i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr)
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr, ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr)

@.str_1 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"pub \00" }, align 8
@.str_2 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"fn \00" }, align 8
@.str_4 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"type \00" }, align 8
@.str_5 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"enum \00" }, align 8
@.str_6 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"{\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\22\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\5C\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"/\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"./\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".bs\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c".\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"use \00" }, align 8
@.str_15 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c",\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c", \00" }, align 8
@.str_17 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"}\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c".{\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"boundary \00" }, align 8
@.str_20 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"=== \00" }, align 8
@.str_21 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c" ===\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c" \00" }, align 8
@.str_23 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"#\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"//\00" }, align 8
@.str_25 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\09\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"[\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"]\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"boundary:\00" }, align 8
@.str_29 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"boundary allow { \00" }, align 8
@.str_30 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c" }\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"pub fn \00" }, align 8
@.str_32 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"->\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c" -> ()\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c" {\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"  todo(\22implement\22)\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"pub type \00" }, align 8
@.str_37 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"  id: int\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"pub enum \00" }, align 8
@.str_39 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"  Default\00" }, align 8
@.str_40 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"::\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"=== CALLEES ===\00" }, align 8
@.str_42 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"  \00" }, align 8
@.str_43 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"Symbol not found: \00" }, align 8
@.str_44 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Impact for \00" }, align 8
@.str_45 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c":\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"  (no callers)\00" }, align 8
@.str_47 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"  caller: \00" }, align 8
@.str_48 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"[package]\0Aname = \22\00" }, align 8
@.str_49 = private constant { i64, i32, i32, [77 x i8] } { i64 -1, i32 1, i32 76, [77 x i8] c"\22\0Aversion = \220.1.0\22\0Aentry = \22boundaries/main.bs\22\0A\0A[capabilities]\0Acli = true\0A\00" }, align 8
@.str_50 = private constant { i64, i32, i32, [121 x i8] } { i64 -1, i32 1, i32 120, [121 x i8] c"pub fn greet(name: str) -> str {\0A  \22Hello, {name}!\22\0A}\0A\0Aexample greet {\0A  given (\22Brainstorm\22) -> \22Hello, Brainstorm!\22\0A}\0A\00" }, align 8
@.str_51 = private constant { i64, i32, i32, [133 x i8] } { i64 -1, i32 1, i32 132, [133 x i8] c"boundary allow { Cli }\0Ause core.hello.greet\0A\0Apub fn main() -> int {\0A  let who = Cli.arg(0) ?? \22World\22\0A  Cli.print(greet(who))\0A  0\0A}\0A\00" }, align 8

define i1 @bs_fn_core_editor_bs_is_ident_byte(i64 %arg_b) {
entry:
  %r1 = alloca i64
  %r2 = alloca i1
  %r3 = alloca i1
  %r4 = alloca i1
  %r5 = alloca i1
  %r11 = alloca i1
  %r18 = alloca i1
  store i64 %arg_b, ptr %r1
  %r6 = load i64, ptr %r1
  %r7 = icmp sge i64 %r6, 65
  store i1 %r7, ptr %r5
  br i1 %r7, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r8 = load i64, ptr %r1
  %r9 = icmp sle i64 %r8, 90
  store i1 %r9, ptr %r5
  br label %sc_end_2
sc_end_2:
  %r10 = load i1, ptr %r5
  store i1 %r10, ptr %r4
  br i1 %r10, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r12 = load i64, ptr %r1
  %r13 = icmp sge i64 %r12, 97
  store i1 %r13, ptr %r11
  br i1 %r13, label %sc_rhs_5, label %sc_end_6
sc_rhs_5:
  %r14 = load i64, ptr %r1
  %r15 = icmp sle i64 %r14, 122
  store i1 %r15, ptr %r11
  br label %sc_end_6
sc_end_6:
  %r16 = load i1, ptr %r11
  store i1 %r16, ptr %r4
  br label %sc_end_4
sc_end_4:
  %r17 = load i1, ptr %r4
  store i1 %r17, ptr %r3
  br i1 %r17, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r19 = load i64, ptr %r1
  %r20 = icmp sge i64 %r19, 48
  store i1 %r20, ptr %r18
  br i1 %r20, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r21 = load i64, ptr %r1
  %r22 = icmp sle i64 %r21, 57
  store i1 %r22, ptr %r18
  br label %sc_end_10
sc_end_10:
  %r23 = load i1, ptr %r18
  store i1 %r23, ptr %r3
  br label %sc_end_8
sc_end_8:
  %r24 = load i1, ptr %r3
  store i1 %r24, ptr %r2
  br i1 %r24, label %sc_end_12, label %sc_rhs_11
sc_rhs_11:
  %r25 = load i64, ptr %r1
  %r26 = icmp eq i64 %r25, 95
  store i1 %r26, ptr %r2
  br label %sc_end_12
sc_end_12:
  %r27 = load i1, ptr %r2
  ret i1 %r27

}

define internal i64 @bs_fn_core_editor_bs_count_braces_delta(ptr %arg_line) {
entry:
  %r1 = alloca ptr
  %r6 = alloca i64
  %r7 = alloca i64
  %r8 = alloca i1
  %r9 = alloca i64
  %r19 = alloca i64
  %r20 = alloca i1
  %r21 = alloca i1
  %r22 = alloca i1
  %r43 = alloca i64
  %r45 = alloca i1
  %r46 = alloca i1
  %r56 = alloca i64
  %r62 = alloca i64
  %r69 = alloca i64
  %r72 = alloca i64
  %r77 = alloca i64
  store ptr %arg_line, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds i8, ptr %r2, i64 12
  %r4 = load i32, ptr %r3
  %r5 = zext i32 %r4 to i64
  store i64 %r5, ptr %r6
  store i64 0, ptr %r7
  store i1 false, ptr %r8
  store i64 0, ptr %r9
  br label %w_c_1
w_c_1:
  %r10 = load i64, ptr %r7
  %r11 = load i64, ptr %r6
  %r12 = icmp slt i64 %r10, %r11
  br i1 %r12, label %w_b_2, label %w_e_3
w_b_2:
  %r13 = load ptr, ptr %r1
  %r14 = load i64, ptr %r7
  %r15 = add i64 %r14, 16
  %r16 = getelementptr inbounds i8, ptr %r13, i64 %r15
  %r17 = load i8, ptr %r16
  %r18 = zext i8 %r17 to i64
  store i64 %r18, ptr %r19
  %r23 = load i1, ptr %r8
  %r25 = xor i1 %r23, true
  store i1 %r25, ptr %r22
  br i1 %r25, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r26 = load i64, ptr %r19
  %r27 = icmp eq i64 %r26, 47
  store i1 %r27, ptr %r22
  br label %sc_end_5
sc_end_5:
  %r28 = load i1, ptr %r22
  store i1 %r28, ptr %r21
  br i1 %r28, label %sc_rhs_6, label %sc_end_7
sc_rhs_6:
  %r29 = load i64, ptr %r7
  %r30 = add i64 %r29, 1
  %r31 = load i64, ptr %r6
  %r32 = icmp slt i64 %r30, %r31
  store i1 %r32, ptr %r21
  br label %sc_end_7
sc_end_7:
  %r33 = load i1, ptr %r21
  store i1 %r33, ptr %r20
  br i1 %r33, label %sc_rhs_8, label %sc_end_9
sc_rhs_8:
  %r34 = load ptr, ptr %r1
  %r35 = load i64, ptr %r7
  %r36 = add i64 %r35, 1
  %r37 = add i64 %r36, 16
  %r38 = getelementptr inbounds i8, ptr %r34, i64 %r37
  %r39 = load i8, ptr %r38
  %r40 = zext i8 %r39 to i64
  %r41 = icmp eq i64 %r40, 47
  store i1 %r41, ptr %r20
  br label %sc_end_9
sc_end_9:
  %r42 = load i1, ptr %r20
  store i64 0, ptr %r43
  br i1 %r42, label %if_t_10, label %if_e_11
if_t_10:
  br label %w_e_3
if_e_11:
  br label %if_x_12
if_x_12:
  %r44 = load i64, ptr %r43
  %r47 = load i64, ptr %r19
  %r48 = icmp eq i64 %r47, 92
  store i1 %r48, ptr %r46
  br i1 %r48, label %sc_rhs_13, label %sc_end_14
sc_rhs_13:
  %r49 = load i1, ptr %r8
  store i1 %r49, ptr %r46
  br label %sc_end_14
sc_end_14:
  %r50 = load i1, ptr %r46
  store i1 %r50, ptr %r45
  br i1 %r50, label %sc_rhs_15, label %sc_end_16
sc_rhs_15:
  %r51 = load i64, ptr %r7
  %r52 = add i64 %r51, 1
  %r53 = load i64, ptr %r6
  %r54 = icmp slt i64 %r52, %r53
  store i1 %r54, ptr %r45
  br label %sc_end_16
sc_end_16:
  %r55 = load i1, ptr %r45
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_17, label %if_e_18
if_t_17:
  %r57 = load i64, ptr %r7
  %r58 = add i64 %r57, 2
  store i64 %r58, ptr %r7
  br label %w_c_1
if_e_18:
  br label %if_x_19
if_x_19:
  %r59 = load i64, ptr %r56
  %r60 = load i64, ptr %r19
  %r61 = icmp eq i64 %r60, 34
  store i64 0, ptr %r62
  br i1 %r61, label %if_t_20, label %if_e_21
if_t_20:
  %r63 = load i1, ptr %r8
  %r65 = xor i1 %r63, true
  store i1 %r65, ptr %r8
  store i64 0, ptr %r62
  br label %if_x_22
if_e_21:
  %r66 = load i1, ptr %r8
  %r68 = xor i1 %r66, true
  store i64 0, ptr %r69
  br i1 %r68, label %if_t_23, label %if_e_24
if_t_23:
  %r70 = load i64, ptr %r19
  %r71 = icmp eq i64 %r70, 123
  store i64 0, ptr %r72
  br i1 %r71, label %if_t_26, label %if_e_27
if_t_26:
  %r73 = load i64, ptr %r9
  %r74 = add i64 %r73, 1
  store i64 %r74, ptr %r9
  store i64 0, ptr %r72
  br label %if_x_28
if_e_27:
  %r75 = load i64, ptr %r19
  %r76 = icmp eq i64 %r75, 125
  store i64 0, ptr %r77
  br i1 %r76, label %if_t_29, label %if_e_30
if_t_29:
  %r78 = load i64, ptr %r9
  %r79 = sub i64 %r78, 1
  store i64 %r79, ptr %r9
  store i64 0, ptr %r77
  br label %if_x_31
if_e_30:
  br label %if_x_31
if_x_31:
  %r80 = load i64, ptr %r77
  store i64 %r80, ptr %r72
  br label %if_x_28
if_x_28:
  %r81 = load i64, ptr %r72
  store i64 %r81, ptr %r69
  br label %if_x_25
if_e_24:
  br label %if_x_25
if_x_25:
  %r82 = load i64, ptr %r69
  store i64 %r82, ptr %r62
  br label %if_x_22
if_x_22:
  %r83 = load i64, ptr %r62
  %r84 = load i64, ptr %r7
  %r85 = add i64 %r84, 1
  store i64 %r85, ptr %r7
  br label %w_c_1
w_e_3:
  %r86 = load i64, ptr %r9
  ret i64 %r86

}

define internal i1 @bs_fn_core_editor_bs_line_declares_symbol(ptr %arg_line, ptr %arg_sym_name) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  %r7 = alloca ptr
  %r11 = alloca i64
  %r20 = alloca ptr
  %r24 = alloca i64
  %r35 = alloca i64
  %r46 = alloca i64
  %r70 = alloca i64
  %r84 = alloca i64
  %r98 = alloca i64
  store ptr %arg_line, ptr %r1
  store ptr %arg_sym_name, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call ptr @bs_str_trim(ptr %r3)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r5
  store ptr %r6, ptr %r7
  call void @bs_inc_rc(ptr %r6)
  %r8 = load ptr, ptr %r7
  %r9 = call i8 @bs_str_starts_with(ptr %r8, ptr @.str_1)
  %r10 = icmp ne i8 %r9, 0
  store i64 0, ptr %r11
  br i1 %r10, label %if_t_1, label %if_e_2
if_t_1:
  %r12 = load ptr, ptr %r7
  %r13 = load ptr, ptr %r7
  %r14 = getelementptr inbounds i8, ptr %r13, i64 12
  %r15 = load i32, ptr %r14
  %r16 = zext i32 %r15 to i64
  %r17 = call ptr @bs_str_slice(ptr %r12, i64 4, i64 %r16)
  %r18 = call ptr @bs_str_trim(ptr %r17)
  store ptr %r18, ptr %r7
  store i64 0, ptr %r11
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r19 = load i64, ptr %r11
  store ptr @.str_2, ptr %r20
  %r21 = load ptr, ptr %r7
  %r22 = call i8 @bs_str_starts_with(ptr %r21, ptr @.str_3)
  %r23 = icmp ne i8 %r22, 0
  store i64 0, ptr %r24
  br i1 %r23, label %if_t_4, label %if_e_5
if_t_4:
  %r25 = load ptr, ptr %r7
  %r26 = load ptr, ptr %r7
  %r27 = getelementptr inbounds i8, ptr %r26, i64 12
  %r28 = load i32, ptr %r27
  %r29 = zext i32 %r28 to i64
  %r30 = call ptr @bs_str_slice(ptr %r25, i64 3, i64 %r29)
  %r31 = call ptr @bs_str_trim(ptr %r30)
  store ptr %r31, ptr %r20
  store i64 0, ptr %r24
  br label %if_x_6
if_e_5:
  %r32 = load ptr, ptr %r7
  %r33 = call i8 @bs_str_starts_with(ptr %r32, ptr @.str_4)
  %r34 = icmp ne i8 %r33, 0
  store i64 0, ptr %r35
  br i1 %r34, label %if_t_7, label %if_e_8
if_t_7:
  %r36 = load ptr, ptr %r7
  %r37 = load ptr, ptr %r7
  %r38 = getelementptr inbounds i8, ptr %r37, i64 12
  %r39 = load i32, ptr %r38
  %r40 = zext i32 %r39 to i64
  %r41 = call ptr @bs_str_slice(ptr %r36, i64 5, i64 %r40)
  %r42 = call ptr @bs_str_trim(ptr %r41)
  store ptr %r42, ptr %r20
  store i64 0, ptr %r35
  br label %if_x_9
if_e_8:
  %r43 = load ptr, ptr %r7
  %r44 = call i8 @bs_str_starts_with(ptr %r43, ptr @.str_5)
  %r45 = icmp ne i8 %r44, 0
  store i64 0, ptr %r46
  br i1 %r45, label %if_t_10, label %if_e_11
if_t_10:
  %r47 = load ptr, ptr %r7
  %r48 = load ptr, ptr %r7
  %r49 = getelementptr inbounds i8, ptr %r48, i64 12
  %r50 = load i32, ptr %r49
  %r51 = zext i32 %r50 to i64
  %r52 = call ptr @bs_str_slice(ptr %r47, i64 5, i64 %r51)
  %r53 = call ptr @bs_str_trim(ptr %r52)
  store ptr %r53, ptr %r20
  store i64 0, ptr %r46
  br label %if_x_12
if_e_11:
  %r54 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r54)
  %r55 = load ptr, ptr %r5
  call void @bs_dec_rc(ptr %r55)
  ret i1 false
if_x_12:
  %r56 = load i64, ptr %r46
  %r57 = icmp ne i64 %r56, 0
  %r58 = zext i1 %r57 to i64
  store i64 %r58, ptr %r35
  br label %if_x_9
if_x_9:
  %r59 = load i64, ptr %r35
  %r60 = icmp ne i64 %r59, 0
  %r61 = zext i1 %r60 to i64
  store i64 %r61, ptr %r24
  br label %if_x_6
if_x_6:
  %r62 = load i64, ptr %r24
  %r63 = icmp ne i64 %r62, 0
  %r64 = load ptr, ptr %r20
  %r65 = load ptr, ptr %r2
  %r66 = call i8 @bs_str_starts_with(ptr %r64, ptr %r65)
  %r67 = icmp ne i8 %r66, 0
  %r69 = xor i1 %r67, true
  store i64 0, ptr %r70
  br i1 %r69, label %if_t_13, label %if_e_14
if_t_13:
  %r71 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r71)
  %r72 = load ptr, ptr %r5
  call void @bs_dec_rc(ptr %r72)
  ret i1 false
if_e_14:
  br label %if_x_15
if_x_15:
  %r73 = load i64, ptr %r70
  %r74 = icmp ne i64 %r73, 0
  %r75 = load ptr, ptr %r20
  %r76 = getelementptr inbounds i8, ptr %r75, i64 12
  %r77 = load i32, ptr %r76
  %r78 = zext i32 %r77 to i64
  %r79 = load ptr, ptr %r2
  %r80 = getelementptr inbounds i8, ptr %r79, i64 12
  %r81 = load i32, ptr %r80
  %r82 = zext i32 %r81 to i64
  %r83 = icmp eq i64 %r78, %r82
  store i64 0, ptr %r84
  br i1 %r83, label %if_t_16, label %if_e_17
if_t_16:
  %r85 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r85)
  %r86 = load ptr, ptr %r5
  call void @bs_dec_rc(ptr %r86)
  ret i1 true
if_e_17:
  br label %if_x_18
if_x_18:
  %r87 = load i64, ptr %r84
  %r88 = icmp ne i64 %r87, 0
  %r89 = load ptr, ptr %r20
  %r90 = load ptr, ptr %r2
  %r91 = getelementptr inbounds i8, ptr %r90, i64 12
  %r92 = load i32, ptr %r91
  %r93 = zext i32 %r92 to i64
  %r94 = add i64 %r93, 16
  %r95 = getelementptr inbounds i8, ptr %r89, i64 %r94
  %r96 = load i8, ptr %r95
  %r97 = zext i8 %r96 to i64
  store i64 %r97, ptr %r98
  %r99 = load i64, ptr %r98
  %r100 = call i1 @bs_fn_core_editor_bs_is_ident_byte(i64 %r99)
  %r102 = xor i1 %r100, true
  %r103 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r103)
  %r104 = load ptr, ptr %r5
  call void @bs_dec_rc(ptr %r104)
  ret i1 %r102

}

define ptr @bs_fn_core_editor_bs_extract_symbol_source(ptr %arg_src, ptr %arg_sym_name) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  %r10 = alloca i64
  %r11 = alloca i64
  %r24 = alloca i64
  %r26 = alloca ptr
  %r27 = alloca i64
  %r28 = alloca i1
  %r39 = alloca ptr
  %r46 = alloca i64
  %r47 = alloca i1
  %r54 = alloca i64
  %r61 = alloca i1
  %r66 = alloca i64
  %r68 = alloca i1
  %r77 = alloca i64
  store ptr %arg_src, ptr %r1
  store ptr %arg_sym_name, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call ptr @bs_str_lines(ptr %r3)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 12
  %r8 = load i32, ptr %r7
  %r9 = zext i32 %r8 to i64
  store i64 %r9, ptr %r10
  store i64 0, ptr %r11
  br label %w_c_1
w_c_1:
  %r12 = load i64, ptr %r11
  %r13 = load i64, ptr %r10
  %r14 = icmp slt i64 %r12, %r13
  br i1 %r14, label %w_b_2, label %w_e_3
w_b_2:
  %r15 = load ptr, ptr %r5
  %r16 = load i64, ptr %r11
  %r17 = getelementptr inbounds i8, ptr %r15, i64 24
  %r18 = load ptr, ptr %r17
  %r19 = getelementptr inbounds i64, ptr %r18, i64 %r16
  %r20 = load i64, ptr %r19
  %r21 = inttoptr i64 %r20 to ptr
  %r22 = load ptr, ptr %r2
  %r23 = call i1 @bs_fn_core_editor_bs_line_declares_symbol(ptr %r21, ptr %r22)
  store i64 0, ptr %r24
  br i1 %r23, label %if_t_4, label %if_e_5
if_t_4:
  %r25 = call ptr @bs_list_alloc(i64 0)
  store ptr %r25, ptr %r26
  store i64 0, ptr %r27
  store i1 false, ptr %r28
  br label %w_c_7
w_c_7:
  %r29 = load i64, ptr %r11
  %r30 = load i64, ptr %r10
  %r31 = icmp slt i64 %r29, %r30
  br i1 %r31, label %w_b_8, label %w_e_9
w_b_8:
  %r32 = load ptr, ptr %r5
  %r33 = load i64, ptr %r11
  %r34 = getelementptr inbounds i8, ptr %r32, i64 24
  %r35 = load ptr, ptr %r34
  %r36 = getelementptr inbounds i64, ptr %r35, i64 %r33
  %r37 = load i64, ptr %r36
  %r38 = inttoptr i64 %r37 to ptr
  store ptr %r38, ptr %r39
  call void @bs_inc_rc(ptr %r38)
  %r40 = load ptr, ptr %r26
  %r41 = load ptr, ptr %r39
  call void @bs_inc_rc(ptr %r41)
  %r42 = ptrtoint ptr %r41 to i64
  %r43 = call ptr @bs_list_push(ptr %r40, i64 %r42)
  store ptr %r43, ptr %r26
  %r44 = load ptr, ptr %r39
  %r45 = call i64 @bs_fn_core_editor_bs_count_braces_delta(ptr %r44)
  store i64 %r45, ptr %r46
  %r48 = load i64, ptr %r46
  %r49 = icmp sgt i64 %r48, 0
  store i1 %r49, ptr %r47
  br i1 %r49, label %sc_end_11, label %sc_rhs_10
sc_rhs_10:
  %r50 = load ptr, ptr %r39
  %r51 = call i8 @bs_str_contains(ptr %r50, ptr @.str_6)
  %r52 = icmp ne i8 %r51, 0
  store i1 %r52, ptr %r47
  br label %sc_end_11
sc_end_11:
  %r53 = load i1, ptr %r47
  store i64 0, ptr %r54
  br i1 %r53, label %if_t_12, label %if_e_13
if_t_12:
  store i1 true, ptr %r28
  store i64 0, ptr %r54
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r55 = load i64, ptr %r54
  %r56 = load i64, ptr %r27
  %r57 = load i64, ptr %r46
  %r58 = add i64 %r56, %r57
  store i64 %r58, ptr %r27
  %r59 = load i64, ptr %r11
  %r60 = add i64 %r59, 1
  store i64 %r60, ptr %r11
  %r62 = load i1, ptr %r28
  store i1 %r62, ptr %r61
  br i1 %r62, label %sc_rhs_15, label %sc_end_16
sc_rhs_15:
  %r63 = load i64, ptr %r27
  %r64 = icmp sle i64 %r63, 0
  store i1 %r64, ptr %r61
  br label %sc_end_16
sc_end_16:
  %r65 = load i1, ptr %r61
  store i64 0, ptr %r66
  br i1 %r65, label %if_t_17, label %if_e_18
if_t_17:
  br label %w_e_9
if_e_18:
  br label %if_x_19
if_x_19:
  %r67 = load i64, ptr %r66
  %r69 = load i1, ptr %r28
  %r71 = xor i1 %r69, true
  store i1 %r71, ptr %r68
  br i1 %r71, label %sc_rhs_20, label %sc_end_21
sc_rhs_20:
  %r72 = load ptr, ptr %r39
  %r73 = call ptr @bs_str_trim(ptr %r72)
  %r74 = call i8 @bs_str_eq(ptr %r73, ptr @.str_2)
  %r75 = icmp ne i8 %r74, 0
  store i1 %r75, ptr %r68
  br label %sc_end_21
sc_end_21:
  %r76 = load i1, ptr %r68
  store i64 0, ptr %r77
  br i1 %r76, label %if_t_22, label %if_e_23
if_t_22:
  br label %w_e_9
if_e_23:
  br label %if_x_24
if_x_24:
  %r78 = load i64, ptr %r77
  %r79 = load ptr, ptr %r39
  call void @bs_dec_rc(ptr %r79)
  br label %w_c_7
w_e_9:
  %r80 = load ptr, ptr %r26
  %r81 = call ptr @bs_list_join(ptr %r80, ptr @.str_7)
  %r82 = load ptr, ptr %r26
  %r83 = icmp ne ptr %r82, %r81
  br i1 %r83, label %arc_d_25, label %arc_s_26
arc_d_25:
  call void @bs_dec_rc(ptr %r82)
  br label %arc_s_26
arc_s_26:
  %r84 = load ptr, ptr %r5
  %r85 = icmp ne ptr %r84, %r81
  br i1 %r85, label %arc_d_27, label %arc_s_28
arc_d_27:
  call void @bs_dec_rc(ptr %r84)
  br label %arc_s_28
arc_s_28:
  ret ptr %r81
if_e_5:
  br label %if_x_6
if_x_6:
  %r86 = load i64, ptr %r24
  %r87 = inttoptr i64 %r86 to ptr
  %r88 = load i64, ptr %r11
  %r89 = add i64 %r88, 1
  store i64 %r89, ptr %r11
  br label %w_c_1
w_e_3:
  %r90 = load ptr, ptr %r5
  %r91 = icmp ne ptr %r90, @.str_2
  br i1 %r91, label %arc_d_29, label %arc_s_30
arc_d_29:
  call void @bs_dec_rc(ptr %r90)
  br label %arc_s_30
arc_s_30:
  ret ptr @.str_2

}

define ptr @bs_fn_core_editor_bs_splice_put(ptr %arg_src, ptr %arg_sym_name, ptr %arg_new_code) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r6 = alloca ptr
  %r11 = alloca i64
  %r13 = alloca ptr
  %r14 = alloca i1
  %r15 = alloca i64
  %r19 = alloca i1
  %r33 = alloca i64
  %r34 = alloca i64
  %r35 = alloca i1
  %r46 = alloca ptr
  %r49 = alloca i64
  %r50 = alloca i1
  %r57 = alloca i64
  %r64 = alloca i1
  %r69 = alloca i64
  %r93 = alloca i64
  %r94 = alloca i1
  %r116 = alloca i64
  %r129 = alloca ptr
  store ptr %arg_src, ptr %r1
  store ptr %arg_sym_name, ptr %r2
  store ptr %arg_new_code, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = call ptr @bs_str_lines(ptr %r4)
  store ptr %r5, ptr %r6
  %r7 = load ptr, ptr %r6
  %r8 = getelementptr inbounds i8, ptr %r7, i64 12
  %r9 = load i32, ptr %r8
  %r10 = zext i32 %r9 to i64
  store i64 %r10, ptr %r11
  %r12 = call ptr @bs_list_alloc(i64 0)
  store ptr %r12, ptr %r13
  store i1 false, ptr %r14
  store i64 0, ptr %r15
  br label %w_c_1
w_c_1:
  %r16 = load i64, ptr %r15
  %r17 = load i64, ptr %r11
  %r18 = icmp slt i64 %r16, %r17
  br i1 %r18, label %w_b_2, label %w_e_3
w_b_2:
  %r20 = load i1, ptr %r14
  %r22 = xor i1 %r20, true
  store i1 %r22, ptr %r19
  br i1 %r22, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r23 = load ptr, ptr %r6
  %r24 = load i64, ptr %r15
  %r25 = getelementptr inbounds i8, ptr %r23, i64 24
  %r26 = load ptr, ptr %r25
  %r27 = getelementptr inbounds i64, ptr %r26, i64 %r24
  %r28 = load i64, ptr %r27
  %r29 = inttoptr i64 %r28 to ptr
  %r30 = load ptr, ptr %r2
  %r31 = call i1 @bs_fn_core_editor_bs_line_declares_symbol(ptr %r29, ptr %r30)
  store i1 %r31, ptr %r19
  br label %sc_end_5
sc_end_5:
  %r32 = load i1, ptr %r19
  store i64 0, ptr %r33
  br i1 %r32, label %if_t_6, label %if_e_7
if_t_6:
  store i64 0, ptr %r34
  store i1 false, ptr %r35
  br label %w_c_9
w_c_9:
  %r36 = load i64, ptr %r15
  %r37 = load i64, ptr %r11
  %r38 = icmp slt i64 %r36, %r37
  br i1 %r38, label %w_b_10, label %w_e_11
w_b_10:
  %r39 = load ptr, ptr %r6
  %r40 = load i64, ptr %r15
  %r41 = getelementptr inbounds i8, ptr %r39, i64 24
  %r42 = load ptr, ptr %r41
  %r43 = getelementptr inbounds i64, ptr %r42, i64 %r40
  %r44 = load i64, ptr %r43
  %r45 = inttoptr i64 %r44 to ptr
  store ptr %r45, ptr %r46
  call void @bs_inc_rc(ptr %r45)
  %r47 = load ptr, ptr %r46
  %r48 = call i64 @bs_fn_core_editor_bs_count_braces_delta(ptr %r47)
  store i64 %r48, ptr %r49
  %r51 = load i64, ptr %r49
  %r52 = icmp sgt i64 %r51, 0
  store i1 %r52, ptr %r50
  br i1 %r52, label %sc_end_13, label %sc_rhs_12
sc_rhs_12:
  %r53 = load ptr, ptr %r46
  %r54 = call i8 @bs_str_contains(ptr %r53, ptr @.str_6)
  %r55 = icmp ne i8 %r54, 0
  store i1 %r55, ptr %r50
  br label %sc_end_13
sc_end_13:
  %r56 = load i1, ptr %r50
  store i64 0, ptr %r57
  br i1 %r56, label %if_t_14, label %if_e_15
if_t_14:
  store i1 true, ptr %r35
  store i64 0, ptr %r57
  br label %if_x_16
if_e_15:
  br label %if_x_16
if_x_16:
  %r58 = load i64, ptr %r57
  %r59 = load i64, ptr %r34
  %r60 = load i64, ptr %r49
  %r61 = add i64 %r59, %r60
  store i64 %r61, ptr %r34
  %r62 = load i64, ptr %r15
  %r63 = add i64 %r62, 1
  store i64 %r63, ptr %r15
  %r65 = load i1, ptr %r35
  store i1 %r65, ptr %r64
  br i1 %r65, label %sc_rhs_17, label %sc_end_18
sc_rhs_17:
  %r66 = load i64, ptr %r34
  %r67 = icmp sle i64 %r66, 0
  store i1 %r67, ptr %r64
  br label %sc_end_18
sc_end_18:
  %r68 = load i1, ptr %r64
  store i64 0, ptr %r69
  br i1 %r68, label %if_t_19, label %if_e_20
if_t_19:
  br label %w_e_11
if_e_20:
  br label %if_x_21
if_x_21:
  %r70 = load i64, ptr %r69
  %r71 = load ptr, ptr %r46
  call void @bs_dec_rc(ptr %r71)
  br label %w_c_9
w_e_11:
  %r72 = load ptr, ptr %r13
  %r73 = load ptr, ptr %r3
  %r74 = call ptr @bs_str_trim(ptr %r73)
  call void @bs_inc_rc(ptr %r74)
  %r75 = ptrtoint ptr %r74 to i64
  %r76 = call ptr @bs_list_push(ptr %r72, i64 %r75)
  store ptr %r76, ptr %r13
  store i1 true, ptr %r14
  br label %w_c_1
if_e_7:
  br label %if_x_8
if_x_8:
  %r77 = load i64, ptr %r33
  %r78 = load ptr, ptr %r13
  %r79 = load ptr, ptr %r6
  %r80 = load i64, ptr %r15
  %r81 = getelementptr inbounds i8, ptr %r79, i64 24
  %r82 = load ptr, ptr %r81
  %r83 = getelementptr inbounds i64, ptr %r82, i64 %r80
  %r84 = load i64, ptr %r83
  %r85 = inttoptr i64 %r84 to ptr
  call void @bs_inc_rc(ptr %r85)
  %r86 = ptrtoint ptr %r85 to i64
  %r87 = call ptr @bs_list_push(ptr %r78, i64 %r86)
  store ptr %r87, ptr %r13
  %r88 = load i64, ptr %r15
  %r89 = add i64 %r88, 1
  store i64 %r89, ptr %r15
  br label %w_c_1
w_e_3:
  %r90 = load i1, ptr %r14
  %r92 = xor i1 %r90, true
  store i64 0, ptr %r93
  br i1 %r92, label %if_t_22, label %if_e_23
if_t_22:
  %r95 = load ptr, ptr %r13
  %r96 = getelementptr inbounds i8, ptr %r95, i64 12
  %r97 = load i32, ptr %r96
  %r98 = zext i32 %r97 to i64
  %r99 = icmp sgt i64 %r98, 0
  store i1 %r99, ptr %r94
  br i1 %r99, label %sc_rhs_25, label %sc_end_26
sc_rhs_25:
  %r100 = load ptr, ptr %r13
  %r101 = load ptr, ptr %r13
  %r102 = getelementptr inbounds i8, ptr %r101, i64 12
  %r103 = load i32, ptr %r102
  %r104 = zext i32 %r103 to i64
  %r105 = sub i64 %r104, 1
  %r106 = getelementptr inbounds i8, ptr %r100, i64 24
  %r107 = load ptr, ptr %r106
  %r108 = getelementptr inbounds i64, ptr %r107, i64 %r105
  %r109 = load i64, ptr %r108
  %r110 = inttoptr i64 %r109 to ptr
  %r111 = call ptr @bs_str_trim(ptr %r110)
  %r112 = call i8 @bs_str_eq(ptr %r111, ptr @.str_2)
  %r113 = icmp ne i8 %r112, 0
  %r114 = xor i1 %r113, true
  store i1 %r114, ptr %r94
  br label %sc_end_26
sc_end_26:
  %r115 = load i1, ptr %r94
  store i64 0, ptr %r116
  br i1 %r115, label %if_t_27, label %if_e_28
if_t_27:
  %r117 = load ptr, ptr %r13
  call void @bs_inc_rc(ptr @.str_2)
  %r118 = ptrtoint ptr @.str_2 to i64
  %r119 = call ptr @bs_list_push(ptr %r117, i64 %r118)
  store ptr %r119, ptr %r13
  store i64 0, ptr %r116
  br label %if_x_29
if_e_28:
  br label %if_x_29
if_x_29:
  %r120 = load i64, ptr %r116
  %r121 = load ptr, ptr %r13
  %r122 = load ptr, ptr %r3
  %r123 = call ptr @bs_str_trim(ptr %r122)
  call void @bs_inc_rc(ptr %r123)
  %r124 = ptrtoint ptr %r123 to i64
  %r125 = call ptr @bs_list_push(ptr %r121, i64 %r124)
  store ptr %r125, ptr %r13
  store i64 0, ptr %r93
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r126 = load i64, ptr %r93
  %r127 = load ptr, ptr %r13
  %r128 = call ptr @bs_list_join(ptr %r127, ptr @.str_7)
  store ptr %r128, ptr %r129
  %r130 = load ptr, ptr %r129
  %r131 = call ptr @bs_str_concat(ptr %r130, ptr @.str_7)
  %r132 = load ptr, ptr %r129
  %r133 = icmp ne ptr %r132, %r131
  br i1 %r133, label %arc_d_30, label %arc_s_31
arc_d_30:
  call void @bs_dec_rc(ptr %r132)
  br label %arc_s_31
arc_s_31:
  %r134 = load ptr, ptr %r13
  %r135 = icmp ne ptr %r134, %r131
  br i1 %r135, label %arc_d_32, label %arc_s_33
arc_d_32:
  call void @bs_dec_rc(ptr %r134)
  br label %arc_s_33
arc_s_33:
  %r136 = load ptr, ptr %r6
  %r137 = icmp ne ptr %r136, %r131
  br i1 %r137, label %arc_d_34, label %arc_s_35
arc_d_34:
  call void @bs_dec_rc(ptr %r136)
  br label %arc_s_35
arc_s_35:
  ret ptr %r131

}

define ptr @bs_fn_core_editor_bs_splice_rm(ptr %arg_src, ptr %arg_sym_name) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  %r10 = alloca i64
  %r12 = alloca ptr
  %r13 = alloca i64
  %r26 = alloca i64
  %r27 = alloca i64
  %r28 = alloca i1
  %r39 = alloca ptr
  %r42 = alloca i64
  %r43 = alloca i1
  %r50 = alloca i64
  %r57 = alloca i1
  %r62 = alloca i64
  %r80 = alloca ptr
  store ptr %arg_src, ptr %r1
  store ptr %arg_sym_name, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call ptr @bs_str_lines(ptr %r3)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 12
  %r8 = load i32, ptr %r7
  %r9 = zext i32 %r8 to i64
  store i64 %r9, ptr %r10
  %r11 = call ptr @bs_list_alloc(i64 0)
  store ptr %r11, ptr %r12
  store i64 0, ptr %r13
  br label %w_c_1
w_c_1:
  %r14 = load i64, ptr %r13
  %r15 = load i64, ptr %r10
  %r16 = icmp slt i64 %r14, %r15
  br i1 %r16, label %w_b_2, label %w_e_3
w_b_2:
  %r17 = load ptr, ptr %r5
  %r18 = load i64, ptr %r13
  %r19 = getelementptr inbounds i8, ptr %r17, i64 24
  %r20 = load ptr, ptr %r19
  %r21 = getelementptr inbounds i64, ptr %r20, i64 %r18
  %r22 = load i64, ptr %r21
  %r23 = inttoptr i64 %r22 to ptr
  %r24 = load ptr, ptr %r2
  %r25 = call i1 @bs_fn_core_editor_bs_line_declares_symbol(ptr %r23, ptr %r24)
  store i64 0, ptr %r26
  br i1 %r25, label %if_t_4, label %if_e_5
if_t_4:
  store i64 0, ptr %r27
  store i1 false, ptr %r28
  br label %w_c_7
w_c_7:
  %r29 = load i64, ptr %r13
  %r30 = load i64, ptr %r10
  %r31 = icmp slt i64 %r29, %r30
  br i1 %r31, label %w_b_8, label %w_e_9
w_b_8:
  %r32 = load ptr, ptr %r5
  %r33 = load i64, ptr %r13
  %r34 = getelementptr inbounds i8, ptr %r32, i64 24
  %r35 = load ptr, ptr %r34
  %r36 = getelementptr inbounds i64, ptr %r35, i64 %r33
  %r37 = load i64, ptr %r36
  %r38 = inttoptr i64 %r37 to ptr
  store ptr %r38, ptr %r39
  call void @bs_inc_rc(ptr %r38)
  %r40 = load ptr, ptr %r39
  %r41 = call i64 @bs_fn_core_editor_bs_count_braces_delta(ptr %r40)
  store i64 %r41, ptr %r42
  %r44 = load i64, ptr %r42
  %r45 = icmp sgt i64 %r44, 0
  store i1 %r45, ptr %r43
  br i1 %r45, label %sc_end_11, label %sc_rhs_10
sc_rhs_10:
  %r46 = load ptr, ptr %r39
  %r47 = call i8 @bs_str_contains(ptr %r46, ptr @.str_6)
  %r48 = icmp ne i8 %r47, 0
  store i1 %r48, ptr %r43
  br label %sc_end_11
sc_end_11:
  %r49 = load i1, ptr %r43
  store i64 0, ptr %r50
  br i1 %r49, label %if_t_12, label %if_e_13
if_t_12:
  store i1 true, ptr %r28
  store i64 0, ptr %r50
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r51 = load i64, ptr %r50
  %r52 = load i64, ptr %r27
  %r53 = load i64, ptr %r42
  %r54 = add i64 %r52, %r53
  store i64 %r54, ptr %r27
  %r55 = load i64, ptr %r13
  %r56 = add i64 %r55, 1
  store i64 %r56, ptr %r13
  %r58 = load i1, ptr %r28
  store i1 %r58, ptr %r57
  br i1 %r58, label %sc_rhs_15, label %sc_end_16
sc_rhs_15:
  %r59 = load i64, ptr %r27
  %r60 = icmp sle i64 %r59, 0
  store i1 %r60, ptr %r57
  br label %sc_end_16
sc_end_16:
  %r61 = load i1, ptr %r57
  store i64 0, ptr %r62
  br i1 %r61, label %if_t_17, label %if_e_18
if_t_17:
  br label %w_e_9
if_e_18:
  br label %if_x_19
if_x_19:
  %r63 = load i64, ptr %r62
  %r64 = load ptr, ptr %r39
  call void @bs_dec_rc(ptr %r64)
  br label %w_c_7
w_e_9:
  br label %w_c_1
if_e_5:
  br label %if_x_6
if_x_6:
  %r65 = load i64, ptr %r26
  %r66 = load ptr, ptr %r12
  %r67 = load ptr, ptr %r5
  %r68 = load i64, ptr %r13
  %r69 = getelementptr inbounds i8, ptr %r67, i64 24
  %r70 = load ptr, ptr %r69
  %r71 = getelementptr inbounds i64, ptr %r70, i64 %r68
  %r72 = load i64, ptr %r71
  %r73 = inttoptr i64 %r72 to ptr
  call void @bs_inc_rc(ptr %r73)
  %r74 = ptrtoint ptr %r73 to i64
  %r75 = call ptr @bs_list_push(ptr %r66, i64 %r74)
  store ptr %r75, ptr %r12
  %r76 = load i64, ptr %r13
  %r77 = add i64 %r76, 1
  store i64 %r77, ptr %r13
  br label %w_c_1
w_e_3:
  %r78 = load ptr, ptr %r12
  %r79 = call ptr @bs_list_join(ptr %r78, ptr @.str_7)
  store ptr %r79, ptr %r80
  %r81 = load ptr, ptr %r80
  %r82 = call ptr @bs_str_concat(ptr %r81, ptr @.str_7)
  %r83 = load ptr, ptr %r80
  %r84 = icmp ne ptr %r83, %r82
  br i1 %r84, label %arc_d_20, label %arc_s_21
arc_d_20:
  call void @bs_dec_rc(ptr %r83)
  br label %arc_s_21
arc_s_21:
  %r85 = load ptr, ptr %r12
  %r86 = icmp ne ptr %r85, %r82
  br i1 %r86, label %arc_d_22, label %arc_s_23
arc_d_22:
  call void @bs_dec_rc(ptr %r85)
  br label %arc_s_23
arc_s_23:
  %r87 = load ptr, ptr %r5
  %r88 = icmp ne ptr %r87, %r82
  br i1 %r88, label %arc_d_24, label %arc_s_25
arc_d_24:
  call void @bs_dec_rc(ptr %r87)
  br label %arc_s_25
arc_s_25:
  ret ptr %r82

}

define ptr @bs_fn_core_editor_bs_rename_in_source(ptr %arg_src, ptr %arg_old_name, ptr %arg_new_name) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r8 = alloca i64
  %r13 = alloca i64
  %r16 = alloca i64
  %r21 = alloca ptr
  %r22 = alloca i64
  %r23 = alloca i1
  %r33 = alloca i64
  %r34 = alloca i1
  %r35 = alloca i1
  %r45 = alloca i64
  %r59 = alloca i64
  %r69 = alloca i1
  %r70 = alloca i1
  %r90 = alloca i64
  %r91 = alloca i1
  %r105 = alloca i1
  %r106 = alloca i1
  %r124 = alloca i1
  %r125 = alloca i1
  %r129 = alloca i64
  store ptr %arg_src, ptr %r1
  store ptr %arg_old_name, ptr %r2
  store ptr %arg_new_name, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds i8, ptr %r4, i64 12
  %r6 = load i32, ptr %r5
  %r7 = zext i32 %r6 to i64
  store i64 %r7, ptr %r8
  %r9 = load ptr, ptr %r2
  %r10 = getelementptr inbounds i8, ptr %r9, i64 12
  %r11 = load i32, ptr %r10
  %r12 = zext i32 %r11 to i64
  store i64 %r12, ptr %r13
  %r14 = load i64, ptr %r13
  %r15 = icmp eq i64 %r14, 0
  store i64 0, ptr %r16
  br i1 %r15, label %if_t_1, label %if_e_2
if_t_1:
  %r17 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r17)
  ret ptr %r17
if_e_2:
  br label %if_x_3
if_x_3:
  %r18 = load i64, ptr %r16
  %r19 = inttoptr i64 %r18 to ptr
  %r20 = call ptr @bs_list_alloc(i64 0)
  store ptr %r20, ptr %r21
  store i64 0, ptr %r22
  store i1 false, ptr %r23
  br label %w_c_4
w_c_4:
  %r24 = load i64, ptr %r22
  %r25 = load i64, ptr %r8
  %r26 = icmp slt i64 %r24, %r25
  br i1 %r26, label %w_b_5, label %w_e_6
w_b_5:
  %r27 = load ptr, ptr %r1
  %r28 = load i64, ptr %r22
  %r29 = add i64 %r28, 16
  %r30 = getelementptr inbounds i8, ptr %r27, i64 %r29
  %r31 = load i8, ptr %r30
  %r32 = zext i8 %r31 to i64
  store i64 %r32, ptr %r33
  %r36 = load i64, ptr %r33
  %r37 = icmp eq i64 %r36, 92
  store i1 %r37, ptr %r35
  br i1 %r37, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r38 = load i1, ptr %r23
  store i1 %r38, ptr %r35
  br label %sc_end_8
sc_end_8:
  %r39 = load i1, ptr %r35
  store i1 %r39, ptr %r34
  br i1 %r39, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r40 = load i64, ptr %r22
  %r41 = add i64 %r40, 1
  %r42 = load i64, ptr %r8
  %r43 = icmp slt i64 %r41, %r42
  store i1 %r43, ptr %r34
  br label %sc_end_10
sc_end_10:
  %r44 = load i1, ptr %r34
  store i64 0, ptr %r45
  br i1 %r44, label %if_t_11, label %if_e_12
if_t_11:
  %r46 = load ptr, ptr %r21
  %r47 = load ptr, ptr %r1
  %r48 = load i64, ptr %r22
  %r49 = load i64, ptr %r22
  %r50 = add i64 %r49, 2
  %r51 = call ptr @bs_str_slice(ptr %r47, i64 %r48, i64 %r50)
  call void @bs_inc_rc(ptr %r51)
  %r52 = ptrtoint ptr %r51 to i64
  %r53 = call ptr @bs_list_push(ptr %r46, i64 %r52)
  store ptr %r53, ptr %r21
  %r54 = load i64, ptr %r22
  %r55 = add i64 %r54, 2
  store i64 %r55, ptr %r22
  br label %w_c_4
if_e_12:
  br label %if_x_13
if_x_13:
  %r56 = load i64, ptr %r45
  %r57 = load i64, ptr %r33
  %r58 = icmp eq i64 %r57, 34
  store i64 0, ptr %r59
  br i1 %r58, label %if_t_14, label %if_e_15
if_t_14:
  %r60 = load i1, ptr %r23
  %r62 = xor i1 %r60, true
  store i1 %r62, ptr %r23
  %r63 = load ptr, ptr %r21
  call void @bs_inc_rc(ptr @.str_8)
  %r64 = ptrtoint ptr @.str_8 to i64
  %r65 = call ptr @bs_list_push(ptr %r63, i64 %r64)
  store ptr %r65, ptr %r21
  %r66 = load i64, ptr %r22
  %r67 = add i64 %r66, 1
  store i64 %r67, ptr %r22
  br label %w_c_4
if_e_15:
  br label %if_x_16
if_x_16:
  %r68 = load i64, ptr %r59
  %r71 = load i1, ptr %r23
  %r73 = xor i1 %r71, true
  store i1 %r73, ptr %r70
  br i1 %r73, label %sc_rhs_17, label %sc_end_18
sc_rhs_17:
  %r74 = load i64, ptr %r22
  %r75 = load i64, ptr %r13
  %r76 = add i64 %r74, %r75
  %r77 = load i64, ptr %r8
  %r78 = icmp sle i64 %r76, %r77
  store i1 %r78, ptr %r70
  br label %sc_end_18
sc_end_18:
  %r79 = load i1, ptr %r70
  store i1 %r79, ptr %r69
  br i1 %r79, label %sc_rhs_19, label %sc_end_20
sc_rhs_19:
  %r80 = load ptr, ptr %r1
  %r81 = load i64, ptr %r22
  %r82 = load i64, ptr %r22
  %r83 = load i64, ptr %r13
  %r84 = add i64 %r82, %r83
  %r85 = call ptr @bs_str_slice(ptr %r80, i64 %r81, i64 %r84)
  %r86 = load ptr, ptr %r2
  %r87 = call i8 @bs_str_eq(ptr %r85, ptr %r86)
  %r88 = icmp ne i8 %r87, 0
  store i1 %r88, ptr %r69
  br label %sc_end_20
sc_end_20:
  %r89 = load i1, ptr %r69
  store i64 0, ptr %r90
  br i1 %r89, label %if_t_21, label %if_e_22
if_t_21:
  %r92 = load i64, ptr %r22
  %r93 = icmp eq i64 %r92, 0
  store i1 %r93, ptr %r91
  br i1 %r93, label %sc_end_25, label %sc_rhs_24
sc_rhs_24:
  %r94 = load ptr, ptr %r1
  %r95 = load i64, ptr %r22
  %r96 = sub i64 %r95, 1
  %r97 = add i64 %r96, 16
  %r98 = getelementptr inbounds i8, ptr %r94, i64 %r97
  %r99 = load i8, ptr %r98
  %r100 = zext i8 %r99 to i64
  %r101 = call i1 @bs_fn_core_editor_bs_is_ident_byte(i64 %r100)
  %r103 = xor i1 %r101, true
  store i1 %r103, ptr %r91
  br label %sc_end_25
sc_end_25:
  %r104 = load i1, ptr %r91
  store i1 %r104, ptr %r105
  %r107 = load i64, ptr %r22
  %r108 = load i64, ptr %r13
  %r109 = add i64 %r107, %r108
  %r110 = load i64, ptr %r8
  %r111 = icmp eq i64 %r109, %r110
  store i1 %r111, ptr %r106
  br i1 %r111, label %sc_end_27, label %sc_rhs_26
sc_rhs_26:
  %r112 = load ptr, ptr %r1
  %r113 = load i64, ptr %r22
  %r114 = load i64, ptr %r13
  %r115 = add i64 %r113, %r114
  %r116 = add i64 %r115, 16
  %r117 = getelementptr inbounds i8, ptr %r112, i64 %r116
  %r118 = load i8, ptr %r117
  %r119 = zext i8 %r118 to i64
  %r120 = call i1 @bs_fn_core_editor_bs_is_ident_byte(i64 %r119)
  %r122 = xor i1 %r120, true
  store i1 %r122, ptr %r106
  br label %sc_end_27
sc_end_27:
  %r123 = load i1, ptr %r106
  store i1 %r123, ptr %r124
  %r126 = load i1, ptr %r105
  store i1 %r126, ptr %r125
  br i1 %r126, label %sc_rhs_28, label %sc_end_29
sc_rhs_28:
  %r127 = load i1, ptr %r124
  store i1 %r127, ptr %r125
  br label %sc_end_29
sc_end_29:
  %r128 = load i1, ptr %r125
  store i64 0, ptr %r129
  br i1 %r128, label %if_t_30, label %if_e_31
if_t_30:
  %r130 = load ptr, ptr %r21
  %r131 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r131)
  %r132 = ptrtoint ptr %r131 to i64
  %r133 = call ptr @bs_list_push(ptr %r130, i64 %r132)
  store ptr %r133, ptr %r21
  %r134 = load i64, ptr %r22
  %r135 = load i64, ptr %r13
  %r136 = add i64 %r134, %r135
  store i64 %r136, ptr %r22
  br label %w_c_4
if_e_31:
  br label %if_x_32
if_x_32:
  %r137 = load i64, ptr %r129
  store i64 %r137, ptr %r90
  br label %if_x_23
if_e_22:
  br label %if_x_23
if_x_23:
  %r138 = load i64, ptr %r90
  %r139 = load ptr, ptr %r21
  %r140 = load ptr, ptr %r1
  %r141 = load i64, ptr %r22
  %r142 = load i64, ptr %r22
  %r143 = add i64 %r142, 1
  %r144 = call ptr @bs_str_slice(ptr %r140, i64 %r141, i64 %r143)
  call void @bs_inc_rc(ptr %r144)
  %r145 = ptrtoint ptr %r144 to i64
  %r146 = call ptr @bs_list_push(ptr %r139, i64 %r145)
  store ptr %r146, ptr %r21
  %r147 = load i64, ptr %r22
  %r148 = add i64 %r147, 1
  store i64 %r148, ptr %r22
  br label %w_c_4
w_e_6:
  %r149 = load ptr, ptr %r21
  %r150 = call ptr @bs_list_join(ptr %r149, ptr @.str_2)
  %r151 = load ptr, ptr %r21
  %r152 = icmp ne ptr %r151, %r150
  br i1 %r152, label %arc_d_33, label %arc_s_34
arc_d_33:
  call void @bs_dec_rc(ptr %r151)
  br label %arc_s_34
arc_s_34:
  ret ptr %r150

}

define i1 @bs_fn_core_editor_bs_src_contains_ident(ptr %arg_src, ptr %arg_ident) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r7 = alloca i64
  %r12 = alloca i64
  %r15 = alloca i64
  %r18 = alloca i64
  %r19 = alloca i1
  %r31 = alloca i64
  %r32 = alloca i1
  %r33 = alloca i1
  %r43 = alloca i64
  %r49 = alloca i64
  %r56 = alloca i1
  %r70 = alloca i64
  %r71 = alloca i1
  %r85 = alloca i1
  %r86 = alloca i1
  %r104 = alloca i1
  %r105 = alloca i1
  %r109 = alloca i64
  store ptr %arg_src, ptr %r1
  store ptr %arg_ident, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 12
  %r5 = load i32, ptr %r4
  %r6 = zext i32 %r5 to i64
  store i64 %r6, ptr %r7
  %r8 = load ptr, ptr %r2
  %r9 = getelementptr inbounds i8, ptr %r8, i64 12
  %r10 = load i32, ptr %r9
  %r11 = zext i32 %r10 to i64
  store i64 %r11, ptr %r12
  %r13 = load i64, ptr %r12
  %r14 = icmp eq i64 %r13, 0
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_1, label %if_e_2
if_t_1:
  ret i1 false
if_e_2:
  br label %if_x_3
if_x_3:
  %r16 = load i64, ptr %r15
  %r17 = icmp ne i64 %r16, 0
  store i64 0, ptr %r18
  store i1 false, ptr %r19
  br label %w_c_4
w_c_4:
  %r20 = load i64, ptr %r18
  %r21 = load i64, ptr %r12
  %r22 = add i64 %r20, %r21
  %r23 = load i64, ptr %r7
  %r24 = icmp sle i64 %r22, %r23
  br i1 %r24, label %w_b_5, label %w_e_6
w_b_5:
  %r25 = load ptr, ptr %r1
  %r26 = load i64, ptr %r18
  %r27 = add i64 %r26, 16
  %r28 = getelementptr inbounds i8, ptr %r25, i64 %r27
  %r29 = load i8, ptr %r28
  %r30 = zext i8 %r29 to i64
  store i64 %r30, ptr %r31
  %r34 = load i64, ptr %r31
  %r35 = icmp eq i64 %r34, 92
  store i1 %r35, ptr %r33
  br i1 %r35, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r36 = load i1, ptr %r19
  store i1 %r36, ptr %r33
  br label %sc_end_8
sc_end_8:
  %r37 = load i1, ptr %r33
  store i1 %r37, ptr %r32
  br i1 %r37, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r38 = load i64, ptr %r18
  %r39 = add i64 %r38, 1
  %r40 = load i64, ptr %r7
  %r41 = icmp slt i64 %r39, %r40
  store i1 %r41, ptr %r32
  br label %sc_end_10
sc_end_10:
  %r42 = load i1, ptr %r32
  store i64 0, ptr %r43
  br i1 %r42, label %if_t_11, label %if_e_12
if_t_11:
  %r44 = load i64, ptr %r18
  %r45 = add i64 %r44, 2
  store i64 %r45, ptr %r18
  br label %w_c_4
if_e_12:
  br label %if_x_13
if_x_13:
  %r46 = load i64, ptr %r43
  %r47 = load i64, ptr %r31
  %r48 = icmp eq i64 %r47, 34
  store i64 0, ptr %r49
  br i1 %r48, label %if_t_14, label %if_e_15
if_t_14:
  %r50 = load i1, ptr %r19
  %r52 = xor i1 %r50, true
  store i1 %r52, ptr %r19
  %r53 = load i64, ptr %r18
  %r54 = add i64 %r53, 1
  store i64 %r54, ptr %r18
  br label %w_c_4
if_e_15:
  br label %if_x_16
if_x_16:
  %r55 = load i64, ptr %r49
  %r57 = load i1, ptr %r19
  %r59 = xor i1 %r57, true
  store i1 %r59, ptr %r56
  br i1 %r59, label %sc_rhs_17, label %sc_end_18
sc_rhs_17:
  %r60 = load ptr, ptr %r1
  %r61 = load i64, ptr %r18
  %r62 = load i64, ptr %r18
  %r63 = load i64, ptr %r12
  %r64 = add i64 %r62, %r63
  %r65 = call ptr @bs_str_slice(ptr %r60, i64 %r61, i64 %r64)
  %r66 = load ptr, ptr %r2
  %r67 = call i8 @bs_str_eq(ptr %r65, ptr %r66)
  %r68 = icmp ne i8 %r67, 0
  store i1 %r68, ptr %r56
  br label %sc_end_18
sc_end_18:
  %r69 = load i1, ptr %r56
  store i64 0, ptr %r70
  br i1 %r69, label %if_t_19, label %if_e_20
if_t_19:
  %r72 = load i64, ptr %r18
  %r73 = icmp eq i64 %r72, 0
  store i1 %r73, ptr %r71
  br i1 %r73, label %sc_end_23, label %sc_rhs_22
sc_rhs_22:
  %r74 = load ptr, ptr %r1
  %r75 = load i64, ptr %r18
  %r76 = sub i64 %r75, 1
  %r77 = add i64 %r76, 16
  %r78 = getelementptr inbounds i8, ptr %r74, i64 %r77
  %r79 = load i8, ptr %r78
  %r80 = zext i8 %r79 to i64
  %r81 = call i1 @bs_fn_core_editor_bs_is_ident_byte(i64 %r80)
  %r83 = xor i1 %r81, true
  store i1 %r83, ptr %r71
  br label %sc_end_23
sc_end_23:
  %r84 = load i1, ptr %r71
  store i1 %r84, ptr %r85
  %r87 = load i64, ptr %r18
  %r88 = load i64, ptr %r12
  %r89 = add i64 %r87, %r88
  %r90 = load i64, ptr %r7
  %r91 = icmp eq i64 %r89, %r90
  store i1 %r91, ptr %r86
  br i1 %r91, label %sc_end_25, label %sc_rhs_24
sc_rhs_24:
  %r92 = load ptr, ptr %r1
  %r93 = load i64, ptr %r18
  %r94 = load i64, ptr %r12
  %r95 = add i64 %r93, %r94
  %r96 = add i64 %r95, 16
  %r97 = getelementptr inbounds i8, ptr %r92, i64 %r96
  %r98 = load i8, ptr %r97
  %r99 = zext i8 %r98 to i64
  %r100 = call i1 @bs_fn_core_editor_bs_is_ident_byte(i64 %r99)
  %r102 = xor i1 %r100, true
  store i1 %r102, ptr %r86
  br label %sc_end_25
sc_end_25:
  %r103 = load i1, ptr %r86
  store i1 %r103, ptr %r104
  %r106 = load i1, ptr %r85
  store i1 %r106, ptr %r105
  br i1 %r106, label %sc_rhs_26, label %sc_end_27
sc_rhs_26:
  %r107 = load i1, ptr %r104
  store i1 %r107, ptr %r105
  br label %sc_end_27
sc_end_27:
  %r108 = load i1, ptr %r105
  store i64 0, ptr %r109
  br i1 %r108, label %if_t_28, label %if_e_29
if_t_28:
  ret i1 true
if_e_29:
  br label %if_x_30
if_x_30:
  %r110 = load i64, ptr %r109
  %r111 = icmp ne i64 %r110, 0
  %r112 = zext i1 %r111 to i64
  store i64 %r112, ptr %r70
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r113 = load i64, ptr %r70
  %r114 = icmp ne i64 %r113, 0
  %r115 = load i64, ptr %r18
  %r116 = add i64 %r115, 1
  store i64 %r116, ptr %r18
  br label %w_c_4
w_e_6:
  ret i1 false

}

define ptr @bs_fn_core_editor_bs_mod_path_from_rel(ptr %arg_rel) {
entry:
  %r1 = alloca ptr
  store ptr %arg_rel, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_str_replace(ptr %r2, ptr @.str_9, ptr @.str_10)
  %r4 = call ptr @bs_str_replace(ptr %r3, ptr @.str_11, ptr @.str_2)
  %r5 = call ptr @bs_str_replace(ptr %r4, ptr @.str_12, ptr @.str_2)
  %r6 = call ptr @bs_str_replace(ptr %r5, ptr @.str_10, ptr @.str_13)
  ret ptr %r6

}

define ptr @bs_fn_core_editor_bs_auto_imports_for(ptr %arg_rel, ptr %arg_src, ptr %arg_mods) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r5 = alloca ptr
  %r12 = alloca i64
  %r13 = alloca ptr
  %r25 = alloca i64
  %r31 = alloca ptr
  %r33 = alloca ptr
  %r42 = alloca i64
  %r43 = alloca ptr
  %r49 = alloca i1
  %r50 = alloca i1
  %r68 = alloca i64
  %r69 = alloca i1
  %r70 = alloca i1
  %r71 = alloca i1
  %r115 = alloca i64
  %r130 = alloca i64
  %r137 = alloca ptr
  %r152 = alloca i64
  %r155 = alloca ptr
  %r176 = alloca i64
  %r184 = alloca ptr
  %r187 = alloca ptr
  %r191 = alloca i64
  %r194 = alloca ptr
  %r196 = alloca ptr
  %r197 = alloca i1
  %r204 = alloca i64
  %r205 = alloca ptr
  %r215 = alloca i1
  %r224 = alloca i64
  store ptr %arg_rel, ptr %r1
  store ptr %arg_src, ptr %r2
  store ptr %arg_mods, ptr %r3
  %r4 = call ptr @bs_list_alloc(i64 0)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r3
  %r7 = getelementptr inbounds i8, ptr %r6, i64 12
  %r8 = load i32, ptr %r7
  %r9 = zext i32 %r8 to i64
  %r10 = getelementptr inbounds i8, ptr %r6, i64 24
  %r11 = load ptr, ptr %r10
  store i64 0, ptr %r12
  br label %f_c_1
f_c_1:
  %r14 = load i64, ptr %r12
  %r15 = icmp slt i64 %r14, %r9
  br i1 %r15, label %f_b_2, label %f_e_4
f_b_2:
  %r16 = getelementptr inbounds i64, ptr %r11, i64 %r14
  %r17 = load i64, ptr %r16
  %r18 = inttoptr i64 %r17 to ptr
  store ptr %r18, ptr %r13
  %r19 = load ptr, ptr %r13
  %r20 = getelementptr inbounds i8, ptr %r19, i64 16
  %r21 = load ptr, ptr %r20
  %r22 = load ptr, ptr %r1
  %r23 = call i8 @bs_str_eq(ptr %r21, ptr %r22)
  %r24 = icmp ne i8 %r23, 0
  store i64 0, ptr %r25
  br i1 %r24, label %if_t_5, label %if_e_6
if_t_5:
  br label %f_s_3
if_e_6:
  br label %if_x_7
if_x_7:
  %r26 = load i64, ptr %r25
  %r27 = load ptr, ptr %r13
  %r28 = getelementptr inbounds i8, ptr %r27, i64 16
  %r29 = load ptr, ptr %r28
  %r30 = call ptr @bs_fn_core_editor_bs_mod_path_from_rel(ptr %r29)
  store ptr %r30, ptr %r31
  %r32 = call ptr @bs_list_alloc(i64 0)
  store ptr %r32, ptr %r33
  %r34 = load ptr, ptr %r13
  %r35 = getelementptr inbounds i8, ptr %r34, i64 48
  %r36 = load ptr, ptr %r35
  %r37 = getelementptr inbounds i8, ptr %r36, i64 12
  %r38 = load i32, ptr %r37
  %r39 = zext i32 %r38 to i64
  %r40 = getelementptr inbounds i8, ptr %r36, i64 24
  %r41 = load ptr, ptr %r40
  store i64 0, ptr %r42
  br label %f_c_8
f_c_8:
  %r44 = load i64, ptr %r42
  %r45 = icmp slt i64 %r44, %r39
  br i1 %r45, label %f_b_9, label %f_e_11
f_b_9:
  %r46 = getelementptr inbounds i64, ptr %r41, i64 %r44
  %r47 = load i64, ptr %r46
  %r48 = inttoptr i64 %r47 to ptr
  store ptr %r48, ptr %r43
  %r51 = load ptr, ptr %r43
  %r52 = getelementptr inbounds i8, ptr %r51, i64 24
  %r53 = load i1, ptr %r52
  store i1 %r53, ptr %r50
  br i1 %r53, label %sc_rhs_12, label %sc_end_13
sc_rhs_12:
  %r54 = load ptr, ptr %r2
  %r55 = load ptr, ptr %r43
  %r56 = getelementptr inbounds i8, ptr %r55, i64 32
  %r57 = load ptr, ptr %r56
  %r58 = call i1 @bs_fn_core_editor_bs_line_declares_symbol_anywhere(ptr %r54, ptr %r57)
  %r60 = xor i1 %r58, true
  store i1 %r60, ptr %r50
  br label %sc_end_13
sc_end_13:
  %r61 = load i1, ptr %r50
  store i1 %r61, ptr %r49
  br i1 %r61, label %sc_rhs_14, label %sc_end_15
sc_rhs_14:
  %r62 = load ptr, ptr %r2
  %r63 = load ptr, ptr %r43
  %r64 = getelementptr inbounds i8, ptr %r63, i64 32
  %r65 = load ptr, ptr %r64
  %r66 = call i1 @bs_fn_core_editor_bs_src_contains_ident(ptr %r62, ptr %r65)
  store i1 %r66, ptr %r49
  br label %sc_end_15
sc_end_15:
  %r67 = load i1, ptr %r49
  store i64 0, ptr %r68
  br i1 %r67, label %if_t_16, label %if_e_17
if_t_16:
  %r72 = load ptr, ptr %r2
  %r73 = load ptr, ptr %r31
  %r74 = call ptr @bs_str_concat(ptr @.str_14, ptr %r73)
  %r75 = call ptr @bs_str_concat(ptr %r74, ptr @.str_13)
  %r76 = load ptr, ptr %r43
  %r77 = getelementptr inbounds i8, ptr %r76, i64 32
  %r78 = load ptr, ptr %r77
  %r79 = call ptr @bs_str_concat(ptr %r75, ptr %r78)
  %r80 = call i8 @bs_str_contains(ptr %r72, ptr %r79)
  %r81 = icmp ne i8 %r80, 0
  %r83 = xor i1 %r81, true
  store i1 %r83, ptr %r71
  br i1 %r83, label %sc_rhs_19, label %sc_end_20
sc_rhs_19:
  %r84 = load ptr, ptr %r2
  %r85 = load ptr, ptr %r43
  %r86 = getelementptr inbounds i8, ptr %r85, i64 32
  %r87 = load ptr, ptr %r86
  %r88 = call ptr @bs_str_concat(ptr %r87, ptr @.str_15)
  %r89 = call i8 @bs_str_contains(ptr %r84, ptr %r88)
  %r90 = icmp ne i8 %r89, 0
  %r92 = xor i1 %r90, true
  store i1 %r92, ptr %r71
  br label %sc_end_20
sc_end_20:
  %r93 = load i1, ptr %r71
  store i1 %r93, ptr %r70
  br i1 %r93, label %sc_rhs_21, label %sc_end_22
sc_rhs_21:
  %r94 = load ptr, ptr %r2
  %r95 = load ptr, ptr %r43
  %r96 = getelementptr inbounds i8, ptr %r95, i64 32
  %r97 = load ptr, ptr %r96
  %r98 = call ptr @bs_str_concat(ptr @.str_16, ptr %r97)
  %r99 = call i8 @bs_str_contains(ptr %r94, ptr %r98)
  %r100 = icmp ne i8 %r99, 0
  %r102 = xor i1 %r100, true
  store i1 %r102, ptr %r70
  br label %sc_end_22
sc_end_22:
  %r103 = load i1, ptr %r70
  store i1 %r103, ptr %r69
  br i1 %r103, label %sc_rhs_23, label %sc_end_24
sc_rhs_23:
  %r104 = load ptr, ptr %r2
  %r105 = load ptr, ptr %r43
  %r106 = getelementptr inbounds i8, ptr %r105, i64 32
  %r107 = load ptr, ptr %r106
  %r108 = call ptr @bs_str_concat(ptr @.str_6, ptr %r107)
  %r109 = call ptr @bs_str_concat(ptr %r108, ptr @.str_17)
  %r110 = call i8 @bs_str_contains(ptr %r104, ptr %r109)
  %r111 = icmp ne i8 %r110, 0
  %r113 = xor i1 %r111, true
  store i1 %r113, ptr %r69
  br label %sc_end_24
sc_end_24:
  %r114 = load i1, ptr %r69
  store i64 0, ptr %r115
  br i1 %r114, label %if_t_25, label %if_e_26
if_t_25:
  %r116 = load ptr, ptr %r33
  %r117 = load ptr, ptr %r43
  %r118 = getelementptr inbounds i8, ptr %r117, i64 32
  %r119 = load ptr, ptr %r118
  call void @bs_inc_rc(ptr %r119)
  %r120 = ptrtoint ptr %r119 to i64
  %r121 = call ptr @bs_list_push(ptr %r116, i64 %r120)
  store ptr %r121, ptr %r33
  store i64 0, ptr %r115
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r122 = load i64, ptr %r115
  store i64 %r122, ptr %r68
  br label %if_x_18
if_e_17:
  br label %if_x_18
if_x_18:
  %r123 = load i64, ptr %r68
  br label %f_s_10
f_s_10:
  %r124 = add i64 %r44, 1
  store i64 %r124, ptr %r42
  br label %f_c_8
f_e_11:
  %r125 = load ptr, ptr %r33
  %r126 = getelementptr inbounds i8, ptr %r125, i64 12
  %r127 = load i32, ptr %r126
  %r128 = zext i32 %r127 to i64
  %r129 = icmp eq i64 %r128, 1
  store i64 0, ptr %r130
  br i1 %r129, label %if_t_28, label %if_e_29
if_t_28:
  %r131 = load ptr, ptr %r33
  %r132 = getelementptr inbounds i8, ptr %r131, i64 24
  %r133 = load ptr, ptr %r132
  %r134 = getelementptr inbounds i64, ptr %r133, i64 0
  %r135 = load i64, ptr %r134
  %r136 = inttoptr i64 %r135 to ptr
  store ptr %r136, ptr %r137
  call void @bs_inc_rc(ptr %r136)
  %r138 = load ptr, ptr %r5
  %r139 = load ptr, ptr %r31
  %r140 = call ptr @bs_str_concat(ptr @.str_14, ptr %r139)
  %r141 = call ptr @bs_str_concat(ptr %r140, ptr @.str_13)
  %r142 = load ptr, ptr %r137
  %r143 = call ptr @bs_str_concat(ptr %r141, ptr %r142)
  call void @bs_inc_rc(ptr %r143)
  %r144 = ptrtoint ptr %r143 to i64
  %r145 = call ptr @bs_list_push(ptr %r138, i64 %r144)
  store ptr %r145, ptr %r5
  %r146 = load ptr, ptr %r137
  call void @bs_dec_rc(ptr %r146)
  store i64 0, ptr %r130
  br label %if_x_30
if_e_29:
  %r147 = load ptr, ptr %r33
  %r148 = getelementptr inbounds i8, ptr %r147, i64 12
  %r149 = load i32, ptr %r148
  %r150 = zext i32 %r149 to i64
  %r151 = icmp sgt i64 %r150, 1
  store i64 0, ptr %r152
  br i1 %r151, label %if_t_31, label %if_e_32
if_t_31:
  %r153 = load ptr, ptr %r33
  %r154 = call ptr @bs_list_join(ptr %r153, ptr @.str_16)
  store ptr %r154, ptr %r155
  %r156 = load ptr, ptr %r5
  %r157 = load ptr, ptr %r31
  %r158 = call ptr @bs_str_concat(ptr @.str_14, ptr %r157)
  %r159 = call ptr @bs_str_concat(ptr %r158, ptr @.str_18)
  %r160 = load ptr, ptr %r155
  %r161 = call ptr @bs_str_concat(ptr %r159, ptr %r160)
  %r162 = call ptr @bs_str_concat(ptr %r161, ptr @.str_17)
  call void @bs_inc_rc(ptr %r162)
  %r163 = ptrtoint ptr %r162 to i64
  %r164 = call ptr @bs_list_push(ptr %r156, i64 %r163)
  store ptr %r164, ptr %r5
  %r165 = load ptr, ptr %r155
  call void @bs_dec_rc(ptr %r165)
  store i64 0, ptr %r152
  br label %if_x_33
if_e_32:
  br label %if_x_33
if_x_33:
  %r166 = load i64, ptr %r152
  store i64 %r166, ptr %r130
  br label %if_x_30
if_x_30:
  %r167 = load i64, ptr %r130
  %r168 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r168)
  %r169 = load ptr, ptr %r31
  call void @bs_dec_rc(ptr %r169)
  br label %f_s_3
f_s_3:
  %r170 = add i64 %r14, 1
  store i64 %r170, ptr %r12
  br label %f_c_1
f_e_4:
  %r171 = load ptr, ptr %r5
  %r172 = getelementptr inbounds i8, ptr %r171, i64 12
  %r173 = load i32, ptr %r172
  %r174 = zext i32 %r173 to i64
  %r175 = icmp eq i64 %r174, 0
  store i64 0, ptr %r176
  br i1 %r175, label %if_t_34, label %if_e_35
if_t_34:
  %r177 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r177)
  %r178 = load ptr, ptr %r5
  %r179 = icmp ne ptr %r178, %r177
  br i1 %r179, label %arc_d_37, label %arc_s_38
arc_d_37:
  call void @bs_dec_rc(ptr %r178)
  br label %arc_s_38
arc_s_38:
  ret ptr %r177
if_e_35:
  br label %if_x_36
if_x_36:
  %r180 = load i64, ptr %r176
  %r181 = inttoptr i64 %r180 to ptr
  %r182 = load ptr, ptr %r5
  %r183 = call ptr @bs_list_join(ptr %r182, ptr @.str_7)
  store ptr %r183, ptr %r184
  %r185 = load ptr, ptr %r2
  %r186 = call ptr @bs_str_trim(ptr %r185)
  store ptr %r186, ptr %r187
  %r188 = load ptr, ptr %r187
  %r189 = call i8 @bs_str_starts_with(ptr %r188, ptr @.str_19)
  %r190 = icmp ne i8 %r189, 0
  store i64 0, ptr %r191
  br i1 %r190, label %if_t_39, label %if_e_40
if_t_39:
  %r192 = load ptr, ptr %r2
  %r193 = call ptr @bs_str_lines(ptr %r192)
  store ptr %r193, ptr %r194
  %r195 = call ptr @bs_list_alloc(i64 0)
  store ptr %r195, ptr %r196
  store i1 false, ptr %r197
  %r198 = load ptr, ptr %r194
  %r199 = getelementptr inbounds i8, ptr %r198, i64 12
  %r200 = load i32, ptr %r199
  %r201 = zext i32 %r200 to i64
  %r202 = getelementptr inbounds i8, ptr %r198, i64 24
  %r203 = load ptr, ptr %r202
  store i64 0, ptr %r204
  br label %f_c_42
f_c_42:
  %r206 = load i64, ptr %r204
  %r207 = icmp slt i64 %r206, %r201
  br i1 %r207, label %f_b_43, label %f_e_45
f_b_43:
  %r208 = getelementptr inbounds i64, ptr %r203, i64 %r206
  %r209 = load i64, ptr %r208
  %r210 = inttoptr i64 %r209 to ptr
  store ptr %r210, ptr %r205
  %r211 = load ptr, ptr %r196
  %r212 = load ptr, ptr %r205
  call void @bs_inc_rc(ptr %r212)
  %r213 = ptrtoint ptr %r212 to i64
  %r214 = call ptr @bs_list_push(ptr %r211, i64 %r213)
  store ptr %r214, ptr %r196
  %r216 = load i1, ptr %r197
  %r218 = xor i1 %r216, true
  store i1 %r218, ptr %r215
  br i1 %r218, label %sc_rhs_46, label %sc_end_47
sc_rhs_46:
  %r219 = load ptr, ptr %r205
  %r220 = call ptr @bs_str_trim(ptr %r219)
  %r221 = call i8 @bs_str_starts_with(ptr %r220, ptr @.str_19)
  %r222 = icmp ne i8 %r221, 0
  store i1 %r222, ptr %r215
  br label %sc_end_47
sc_end_47:
  %r223 = load i1, ptr %r215
  store i64 0, ptr %r224
  br i1 %r223, label %if_t_48, label %if_e_49
if_t_48:
  %r225 = load ptr, ptr %r196
  %r226 = load ptr, ptr %r184
  call void @bs_inc_rc(ptr %r226)
  %r227 = ptrtoint ptr %r226 to i64
  %r228 = call ptr @bs_list_push(ptr %r225, i64 %r227)
  store ptr %r228, ptr %r196
  store i1 true, ptr %r197
  store i64 0, ptr %r224
  br label %if_x_50
if_e_49:
  br label %if_x_50
if_x_50:
  %r229 = load i64, ptr %r224
  br label %f_s_44
f_s_44:
  %r230 = add i64 %r206, 1
  store i64 %r230, ptr %r204
  br label %f_c_42
f_e_45:
  %r231 = load ptr, ptr %r196
  %r232 = call ptr @bs_list_join(ptr %r231, ptr @.str_7)
  %r233 = call ptr @bs_str_concat(ptr %r232, ptr @.str_7)
  %r234 = load ptr, ptr %r196
  %r235 = icmp ne ptr %r234, %r233
  br i1 %r235, label %arc_d_51, label %arc_s_52
arc_d_51:
  call void @bs_dec_rc(ptr %r234)
  br label %arc_s_52
arc_s_52:
  %r236 = load ptr, ptr %r194
  %r237 = icmp ne ptr %r236, %r233
  br i1 %r237, label %arc_d_53, label %arc_s_54
arc_d_53:
  call void @bs_dec_rc(ptr %r236)
  br label %arc_s_54
arc_s_54:
  %r238 = load ptr, ptr %r187
  %r239 = icmp ne ptr %r238, %r233
  br i1 %r239, label %arc_d_55, label %arc_s_56
arc_d_55:
  call void @bs_dec_rc(ptr %r238)
  br label %arc_s_56
arc_s_56:
  %r240 = load ptr, ptr %r184
  %r241 = icmp ne ptr %r240, %r233
  br i1 %r241, label %arc_d_57, label %arc_s_58
arc_d_57:
  call void @bs_dec_rc(ptr %r240)
  br label %arc_s_58
arc_s_58:
  %r242 = load ptr, ptr %r5
  %r243 = icmp ne ptr %r242, %r233
  br i1 %r243, label %arc_d_59, label %arc_s_60
arc_d_59:
  call void @bs_dec_rc(ptr %r242)
  br label %arc_s_60
arc_s_60:
  ret ptr %r233
if_e_40:
  br label %if_x_41
if_x_41:
  %r244 = load i64, ptr %r191
  %r245 = inttoptr i64 %r244 to ptr
  %r246 = load ptr, ptr %r184
  %r247 = call ptr @bs_str_concat(ptr %r246, ptr @.str_7)
  %r248 = load ptr, ptr %r2
  %r249 = call ptr @bs_str_concat(ptr %r247, ptr %r248)
  %r250 = load ptr, ptr %r187
  %r251 = icmp ne ptr %r250, %r249
  br i1 %r251, label %arc_d_61, label %arc_s_62
arc_d_61:
  call void @bs_dec_rc(ptr %r250)
  br label %arc_s_62
arc_s_62:
  %r252 = load ptr, ptr %r184
  %r253 = icmp ne ptr %r252, %r249
  br i1 %r253, label %arc_d_63, label %arc_s_64
arc_d_63:
  call void @bs_dec_rc(ptr %r252)
  br label %arc_s_64
arc_s_64:
  %r254 = load ptr, ptr %r5
  %r255 = icmp ne ptr %r254, %r249
  br i1 %r255, label %arc_d_65, label %arc_s_66
arc_d_65:
  call void @bs_dec_rc(ptr %r254)
  br label %arc_s_66
arc_s_66:
  ret ptr %r249

}

define internal i1 @bs_fn_core_editor_bs_line_declares_symbol_anywhere(ptr %arg_src, ptr %arg_sym_name) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r10 = alloca i64
  %r11 = alloca ptr
  %r20 = alloca i64
  store ptr %arg_src, ptr %r1
  store ptr %arg_sym_name, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call ptr @bs_str_lines(ptr %r3)
  %r5 = getelementptr inbounds i8, ptr %r4, i64 12
  %r6 = load i32, ptr %r5
  %r7 = zext i32 %r6 to i64
  %r8 = getelementptr inbounds i8, ptr %r4, i64 24
  %r9 = load ptr, ptr %r8
  store i64 0, ptr %r10
  br label %f_c_1
f_c_1:
  %r12 = load i64, ptr %r10
  %r13 = icmp slt i64 %r12, %r7
  br i1 %r13, label %f_b_2, label %f_e_4
f_b_2:
  %r14 = getelementptr inbounds i64, ptr %r9, i64 %r12
  %r15 = load i64, ptr %r14
  %r16 = inttoptr i64 %r15 to ptr
  store ptr %r16, ptr %r11
  %r17 = load ptr, ptr %r11
  %r18 = load ptr, ptr %r2
  %r19 = call i1 @bs_fn_core_editor_bs_line_declares_symbol(ptr %r17, ptr %r18)
  store i64 0, ptr %r20
  br i1 %r19, label %if_t_5, label %if_e_6
if_t_5:
  ret i1 true
if_e_6:
  br label %if_x_7
if_x_7:
  %r21 = load i64, ptr %r20
  %r22 = icmp ne i64 %r21, 0
  br label %f_s_3
f_s_3:
  %r23 = add i64 %r12, 1
  store i64 %r23, ptr %r10
  br label %f_c_1
f_e_4:
  ret i1 false

}

define ptr @bs_fn_core_editor_bs_parse_apply_ops(ptr %arg_raw) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r7 = alloca ptr
  %r8 = alloca ptr
  %r9 = alloca ptr
  %r11 = alloca ptr
  %r18 = alloca i64
  %r19 = alloca ptr
  %r27 = alloca ptr
  %r28 = alloca i1
  %r36 = alloca i64
  %r41 = alloca i64
  %r64 = alloca ptr
  %r67 = alloca ptr
  %r73 = alloca i64
  %r90 = alloca i64
  %r107 = alloca i64
  %r125 = alloca i64
  %r137 = alloca i64
  store ptr %arg_raw, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_str_lines(ptr %r2)
  store ptr %r3, ptr %r4
  %r5 = call ptr @bs_list_alloc(i64 0)
  store ptr %r5, ptr %r6
  store ptr @.str_2, ptr %r7
  store ptr @.str_2, ptr %r8
  store ptr @.str_2, ptr %r9
  %r10 = call ptr @bs_list_alloc(i64 0)
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r4
  %r13 = getelementptr inbounds i8, ptr %r12, i64 12
  %r14 = load i32, ptr %r13
  %r15 = zext i32 %r14 to i64
  %r16 = getelementptr inbounds i8, ptr %r12, i64 24
  %r17 = load ptr, ptr %r16
  store i64 0, ptr %r18
  br label %f_c_1
f_c_1:
  %r20 = load i64, ptr %r18
  %r21 = icmp slt i64 %r20, %r15
  br i1 %r21, label %f_b_2, label %f_e_4
f_b_2:
  %r22 = getelementptr inbounds i64, ptr %r17, i64 %r20
  %r23 = load i64, ptr %r22
  %r24 = inttoptr i64 %r23 to ptr
  store ptr %r24, ptr %r19
  %r25 = load ptr, ptr %r19
  %r26 = call ptr @bs_str_trim(ptr %r25)
  store ptr %r26, ptr %r27
  %r29 = load ptr, ptr %r27
  %r30 = call i8 @bs_str_starts_with(ptr %r29, ptr @.str_20)
  %r31 = icmp ne i8 %r30, 0
  store i1 %r31, ptr %r28
  br i1 %r31, label %sc_rhs_5, label %sc_end_6
sc_rhs_5:
  %r32 = load ptr, ptr %r27
  %r33 = call i8 @bs_str_ends_with(ptr %r32, ptr @.str_21)
  %r34 = icmp ne i8 %r33, 0
  store i1 %r34, ptr %r28
  br label %sc_end_6
sc_end_6:
  %r35 = load i1, ptr %r28
  store i64 0, ptr %r36
  br i1 %r35, label %if_t_7, label %if_e_8
if_t_7:
  %r37 = load ptr, ptr %r7
  %r38 = call i8 @bs_str_eq(ptr %r37, ptr @.str_2)
  %r39 = icmp ne i8 %r38, 0
  %r40 = xor i1 %r39, true
  store i64 0, ptr %r41
  br i1 %r40, label %if_t_10, label %if_e_11
if_t_10:
  %r42 = load ptr, ptr %r6
  %r43 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r44 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr %r44)
  %r45 = getelementptr inbounds i8, ptr %r43, i64 16
  store ptr %r44, ptr %r45
  %r46 = load ptr, ptr %r8
  call void @bs_inc_rc(ptr %r46)
  %r47 = getelementptr inbounds i8, ptr %r43, i64 24
  store ptr %r46, ptr %r47
  %r48 = load ptr, ptr %r9
  call void @bs_inc_rc(ptr %r48)
  %r49 = getelementptr inbounds i8, ptr %r43, i64 32
  store ptr %r48, ptr %r49
  %r50 = load ptr, ptr %r11
  %r51 = call ptr @bs_list_join(ptr %r50, ptr @.str_7)
  call void @bs_inc_rc(ptr %r51)
  %r52 = getelementptr inbounds i8, ptr %r43, i64 40
  store ptr %r51, ptr %r52
  call void @bs_inc_rc(ptr %r43)
  %r53 = ptrtoint ptr %r43 to i64
  %r54 = call ptr @bs_list_push(ptr %r42, i64 %r53)
  store ptr %r54, ptr %r6
  store i64 0, ptr %r41
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r55 = load i64, ptr %r41
  %r56 = load ptr, ptr %r27
  %r57 = load ptr, ptr %r27
  %r58 = getelementptr inbounds i8, ptr %r57, i64 12
  %r59 = load i32, ptr %r58
  %r60 = zext i32 %r59 to i64
  %r61 = sub i64 %r60, 4
  %r62 = call ptr @bs_str_slice(ptr %r56, i64 4, i64 %r61)
  %r63 = call ptr @bs_str_trim(ptr %r62)
  store ptr %r63, ptr %r64
  %r65 = load ptr, ptr %r64
  %r66 = call ptr @bs_str_split(ptr %r65, ptr @.str_22)
  store ptr %r66, ptr %r67
  %r68 = load ptr, ptr %r67
  %r69 = getelementptr inbounds i8, ptr %r68, i64 12
  %r70 = load i32, ptr %r69
  %r71 = zext i32 %r70 to i64
  %r72 = icmp sge i64 %r71, 1
  store i64 0, ptr %r73
  br i1 %r72, label %if_t_13, label %if_e_14
if_t_13:
  %r74 = load ptr, ptr %r67
  %r75 = getelementptr inbounds i8, ptr %r74, i64 24
  %r76 = load ptr, ptr %r75
  %r77 = getelementptr inbounds i64, ptr %r76, i64 0
  %r78 = load i64, ptr %r77
  %r79 = inttoptr i64 %r78 to ptr
  %r80 = call ptr @bs_str_trim(ptr %r79)
  %r81 = ptrtoint ptr %r80 to i64
  store i64 %r81, ptr %r73
  br label %if_x_15
if_e_14:
  %r82 = ptrtoint ptr @.str_2 to i64
  store i64 %r82, ptr %r73
  br label %if_x_15
if_x_15:
  %r83 = load i64, ptr %r73
  %r84 = inttoptr i64 %r83 to ptr
  call void @bs_inc_rc(ptr %r84)
  store ptr %r84, ptr %r7
  %r85 = load ptr, ptr %r67
  %r86 = getelementptr inbounds i8, ptr %r85, i64 12
  %r87 = load i32, ptr %r86
  %r88 = zext i32 %r87 to i64
  %r89 = icmp sge i64 %r88, 2
  store i64 0, ptr %r90
  br i1 %r89, label %if_t_16, label %if_e_17
if_t_16:
  %r91 = load ptr, ptr %r67
  %r92 = getelementptr inbounds i8, ptr %r91, i64 24
  %r93 = load ptr, ptr %r92
  %r94 = getelementptr inbounds i64, ptr %r93, i64 1
  %r95 = load i64, ptr %r94
  %r96 = inttoptr i64 %r95 to ptr
  %r97 = call ptr @bs_str_trim(ptr %r96)
  %r98 = ptrtoint ptr %r97 to i64
  store i64 %r98, ptr %r90
  br label %if_x_18
if_e_17:
  %r99 = ptrtoint ptr @.str_2 to i64
  store i64 %r99, ptr %r90
  br label %if_x_18
if_x_18:
  %r100 = load i64, ptr %r90
  %r101 = inttoptr i64 %r100 to ptr
  call void @bs_inc_rc(ptr %r101)
  store ptr %r101, ptr %r8
  %r102 = load ptr, ptr %r67
  %r103 = getelementptr inbounds i8, ptr %r102, i64 12
  %r104 = load i32, ptr %r103
  %r105 = zext i32 %r104 to i64
  %r106 = icmp sge i64 %r105, 3
  store i64 0, ptr %r107
  br i1 %r106, label %if_t_19, label %if_e_20
if_t_19:
  %r108 = load ptr, ptr %r67
  %r109 = getelementptr inbounds i8, ptr %r108, i64 24
  %r110 = load ptr, ptr %r109
  %r111 = getelementptr inbounds i64, ptr %r110, i64 2
  %r112 = load i64, ptr %r111
  %r113 = inttoptr i64 %r112 to ptr
  %r114 = call ptr @bs_str_trim(ptr %r113)
  %r115 = ptrtoint ptr %r114 to i64
  store i64 %r115, ptr %r107
  br label %if_x_21
if_e_20:
  %r116 = ptrtoint ptr @.str_2 to i64
  store i64 %r116, ptr %r107
  br label %if_x_21
if_x_21:
  %r117 = load i64, ptr %r107
  %r118 = inttoptr i64 %r117 to ptr
  call void @bs_inc_rc(ptr %r118)
  store ptr %r118, ptr %r9
  %r119 = call ptr @bs_list_alloc(i64 0)
  store ptr %r119, ptr %r11
  br label %f_s_3
if_e_8:
  br label %if_x_9
if_x_9:
  %r120 = load i64, ptr %r36
  %r121 = load ptr, ptr %r7
  %r122 = call i8 @bs_str_eq(ptr %r121, ptr @.str_2)
  %r123 = icmp ne i8 %r122, 0
  %r124 = xor i1 %r123, true
  store i64 0, ptr %r125
  br i1 %r124, label %if_t_22, label %if_e_23
if_t_22:
  %r126 = load ptr, ptr %r11
  %r127 = load ptr, ptr %r19
  call void @bs_inc_rc(ptr %r127)
  %r128 = ptrtoint ptr %r127 to i64
  %r129 = call ptr @bs_list_push(ptr %r126, i64 %r128)
  store ptr %r129, ptr %r11
  store i64 0, ptr %r125
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r130 = load i64, ptr %r125
  %r131 = load ptr, ptr %r27
  call void @bs_dec_rc(ptr %r131)
  br label %f_s_3
f_s_3:
  %r132 = add i64 %r20, 1
  store i64 %r132, ptr %r18
  br label %f_c_1
f_e_4:
  %r133 = load ptr, ptr %r7
  %r134 = call i8 @bs_str_eq(ptr %r133, ptr @.str_2)
  %r135 = icmp ne i8 %r134, 0
  %r136 = xor i1 %r135, true
  store i64 0, ptr %r137
  br i1 %r136, label %if_t_25, label %if_e_26
if_t_25:
  %r138 = load ptr, ptr %r6
  %r139 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r140 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr %r140)
  %r141 = getelementptr inbounds i8, ptr %r139, i64 16
  store ptr %r140, ptr %r141
  %r142 = load ptr, ptr %r8
  call void @bs_inc_rc(ptr %r142)
  %r143 = getelementptr inbounds i8, ptr %r139, i64 24
  store ptr %r142, ptr %r143
  %r144 = load ptr, ptr %r9
  call void @bs_inc_rc(ptr %r144)
  %r145 = getelementptr inbounds i8, ptr %r139, i64 32
  store ptr %r144, ptr %r145
  %r146 = load ptr, ptr %r11
  %r147 = call ptr @bs_list_join(ptr %r146, ptr @.str_7)
  call void @bs_inc_rc(ptr %r147)
  %r148 = getelementptr inbounds i8, ptr %r139, i64 40
  store ptr %r147, ptr %r148
  call void @bs_inc_rc(ptr %r139)
  %r149 = ptrtoint ptr %r139 to i64
  %r150 = call ptr @bs_list_push(ptr %r138, i64 %r149)
  store ptr %r150, ptr %r6
  store i64 0, ptr %r137
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r151 = load i64, ptr %r137
  %r152 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r152)
  %r153 = load ptr, ptr %r11
  %r154 = icmp ne ptr %r153, %r152
  br i1 %r154, label %arc_d_28, label %arc_s_29
arc_d_28:
  call void @bs_dec_rc(ptr %r153)
  br label %arc_s_29
arc_s_29:
  %r155 = load ptr, ptr %r6
  %r156 = icmp ne ptr %r155, %r152
  br i1 %r156, label %arc_d_30, label %arc_s_31
arc_d_30:
  call void @bs_dec_rc(ptr %r155)
  br label %arc_s_31
arc_s_31:
  %r157 = load ptr, ptr %r4
  %r158 = icmp ne ptr %r157, %r152
  br i1 %r158, label %arc_d_32, label %arc_s_33
arc_d_32:
  call void @bs_dec_rc(ptr %r157)
  br label %arc_s_33
arc_s_33:
  ret ptr %r152

}

define ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr %arg_raw) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r7 = alloca ptr
  %r8 = alloca i1
  %r10 = alloca ptr
  %r12 = alloca ptr
  %r19 = alloca i64
  %r20 = alloca ptr
  %r28 = alloca ptr
  %r29 = alloca i1
  %r30 = alloca i1
  %r42 = alloca i64
  %r44 = alloca i1
  %r45 = alloca i1
  %r61 = alloca i64
  %r66 = alloca i64
  %r82 = alloca ptr
  %r97 = alloca i64
  %r106 = alloca ptr
  %r110 = alloca i64
  %r118 = alloca ptr
  %r126 = alloca i64
  %r127 = alloca ptr
  %r135 = alloca ptr
  %r140 = alloca i64
  %r157 = alloca i64
  %r169 = alloca i64
  store ptr %arg_raw, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_str_lines(ptr %r2)
  store ptr %r3, ptr %r4
  %r5 = call ptr @bs_list_alloc(i64 0)
  store ptr %r5, ptr %r6
  store ptr @.str_2, ptr %r7
  store i1 false, ptr %r8
  %r9 = call ptr @bs_list_alloc(i64 0)
  store ptr %r9, ptr %r10
  %r11 = call ptr @bs_list_alloc(i64 0)
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r4
  %r14 = getelementptr inbounds i8, ptr %r13, i64 12
  %r15 = load i32, ptr %r14
  %r16 = zext i32 %r15 to i64
  %r17 = getelementptr inbounds i8, ptr %r13, i64 24
  %r18 = load ptr, ptr %r17
  store i64 0, ptr %r19
  br label %f_c_1
f_c_1:
  %r21 = load i64, ptr %r19
  %r22 = icmp slt i64 %r21, %r16
  br i1 %r22, label %f_b_2, label %f_e_4
f_b_2:
  %r23 = getelementptr inbounds i64, ptr %r18, i64 %r21
  %r24 = load i64, ptr %r23
  %r25 = inttoptr i64 %r24 to ptr
  store ptr %r25, ptr %r20
  %r26 = load ptr, ptr %r20
  %r27 = call ptr @bs_str_trim(ptr %r26)
  store ptr %r27, ptr %r28
  %r31 = load ptr, ptr %r28
  %r32 = call i8 @bs_str_eq(ptr %r31, ptr @.str_2)
  %r33 = icmp ne i8 %r32, 0
  store i1 %r33, ptr %r30
  br i1 %r33, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r34 = load ptr, ptr %r28
  %r35 = call i8 @bs_str_starts_with(ptr %r34, ptr @.str_23)
  %r36 = icmp ne i8 %r35, 0
  store i1 %r36, ptr %r30
  br label %sc_end_6
sc_end_6:
  %r37 = load i1, ptr %r30
  store i1 %r37, ptr %r29
  br i1 %r37, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r38 = load ptr, ptr %r28
  %r39 = call i8 @bs_str_starts_with(ptr %r38, ptr @.str_24)
  %r40 = icmp ne i8 %r39, 0
  store i1 %r40, ptr %r29
  br label %sc_end_8
sc_end_8:
  %r41 = load i1, ptr %r29
  store i64 0, ptr %r42
  br i1 %r41, label %if_t_9, label %if_e_10
if_t_9:
  br label %f_s_3
if_e_10:
  br label %if_x_11
if_x_11:
  %r43 = load i64, ptr %r42
  %r46 = load ptr, ptr %r20
  %r47 = call i8 @bs_str_starts_with(ptr %r46, ptr @.str_22)
  %r48 = icmp ne i8 %r47, 0
  %r50 = xor i1 %r48, true
  store i1 %r50, ptr %r45
  br i1 %r50, label %sc_rhs_12, label %sc_end_13
sc_rhs_12:
  %r51 = load ptr, ptr %r20
  %r52 = call i8 @bs_str_starts_with(ptr %r51, ptr @.str_25)
  %r53 = icmp ne i8 %r52, 0
  %r55 = xor i1 %r53, true
  store i1 %r55, ptr %r45
  br label %sc_end_13
sc_end_13:
  %r56 = load i1, ptr %r45
  store i1 %r56, ptr %r44
  br i1 %r56, label %sc_rhs_14, label %sc_end_15
sc_rhs_14:
  %r57 = load ptr, ptr %r28
  %r58 = call i8 @bs_str_contains(ptr %r57, ptr @.str_12)
  %r59 = icmp ne i8 %r58, 0
  store i1 %r59, ptr %r44
  br label %sc_end_15
sc_end_15:
  %r60 = load i1, ptr %r44
  store i64 0, ptr %r61
  br i1 %r60, label %if_t_16, label %if_e_17
if_t_16:
  %r62 = load ptr, ptr %r7
  %r63 = call i8 @bs_str_eq(ptr %r62, ptr @.str_2)
  %r64 = icmp ne i8 %r63, 0
  %r65 = xor i1 %r64, true
  store i64 0, ptr %r66
  br i1 %r65, label %if_t_19, label %if_e_20
if_t_19:
  %r67 = load ptr, ptr %r6
  %r68 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r69 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr %r69)
  %r70 = getelementptr inbounds i8, ptr %r68, i64 16
  store ptr %r69, ptr %r70
  %r71 = load i1, ptr %r8
  %r72 = getelementptr inbounds i8, ptr %r68, i64 24
  store i1 %r71, ptr %r72
  %r73 = load ptr, ptr %r10
  call void @bs_inc_rc(ptr %r73)
  %r74 = getelementptr inbounds i8, ptr %r68, i64 32
  store ptr %r73, ptr %r74
  %r75 = load ptr, ptr %r12
  call void @bs_inc_rc(ptr %r75)
  %r76 = getelementptr inbounds i8, ptr %r68, i64 40
  store ptr %r75, ptr %r76
  call void @bs_inc_rc(ptr %r68)
  %r77 = ptrtoint ptr %r68 to i64
  %r78 = call ptr @bs_list_push(ptr %r67, i64 %r77)
  store ptr %r78, ptr %r6
  store i64 0, ptr %r66
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r79 = load i64, ptr %r66
  %r80 = load ptr, ptr %r28
  %r81 = call ptr @bs_str_split(ptr %r80, ptr @.str_26)
  store ptr %r81, ptr %r82
  %r83 = load ptr, ptr %r82
  %r84 = getelementptr inbounds i8, ptr %r83, i64 24
  %r85 = load ptr, ptr %r84
  %r86 = getelementptr inbounds i64, ptr %r85, i64 0
  %r87 = load i64, ptr %r86
  %r88 = inttoptr i64 %r87 to ptr
  %r89 = call ptr @bs_str_trim(ptr %r88)
  store ptr %r89, ptr %r7
  store i1 false, ptr %r8
  %r90 = call ptr @bs_list_alloc(i64 0)
  store ptr %r90, ptr %r10
  %r91 = call ptr @bs_list_alloc(i64 0)
  store ptr %r91, ptr %r12
  %r92 = load ptr, ptr %r82
  %r93 = getelementptr inbounds i8, ptr %r92, i64 12
  %r94 = load i32, ptr %r93
  %r95 = zext i32 %r94 to i64
  %r96 = icmp sge i64 %r95, 2
  store i64 0, ptr %r97
  br i1 %r96, label %if_t_22, label %if_e_23
if_t_22:
  %r98 = load ptr, ptr %r82
  %r99 = getelementptr inbounds i8, ptr %r98, i64 24
  %r100 = load ptr, ptr %r99
  %r101 = getelementptr inbounds i64, ptr %r100, i64 1
  %r102 = load i64, ptr %r101
  %r103 = inttoptr i64 %r102 to ptr
  %r104 = call ptr @bs_str_replace(ptr %r103, ptr @.str_27, ptr @.str_2)
  %r105 = call ptr @bs_str_trim(ptr %r104)
  store ptr %r105, ptr %r106
  %r107 = load ptr, ptr %r106
  %r108 = call i8 @bs_str_starts_with(ptr %r107, ptr @.str_28)
  %r109 = icmp ne i8 %r108, 0
  store i64 0, ptr %r110
  br i1 %r109, label %if_t_25, label %if_e_26
if_t_25:
  store i1 true, ptr %r8
  %r111 = load ptr, ptr %r106
  %r112 = load ptr, ptr %r106
  %r113 = getelementptr inbounds i8, ptr %r112, i64 12
  %r114 = load i32, ptr %r113
  %r115 = zext i32 %r114 to i64
  %r116 = call ptr @bs_str_slice(ptr %r111, i64 9, i64 %r115)
  %r117 = call ptr @bs_str_trim(ptr %r116)
  store ptr %r117, ptr %r118
  %r119 = load ptr, ptr %r118
  %r120 = call ptr @bs_str_split(ptr %r119, ptr @.str_15)
  %r121 = getelementptr inbounds i8, ptr %r120, i64 12
  %r122 = load i32, ptr %r121
  %r123 = zext i32 %r122 to i64
  %r124 = getelementptr inbounds i8, ptr %r120, i64 24
  %r125 = load ptr, ptr %r124
  store i64 0, ptr %r126
  br label %f_c_28
f_c_28:
  %r128 = load i64, ptr %r126
  %r129 = icmp slt i64 %r128, %r123
  br i1 %r129, label %f_b_29, label %f_e_31
f_b_29:
  %r130 = getelementptr inbounds i64, ptr %r125, i64 %r128
  %r131 = load i64, ptr %r130
  %r132 = inttoptr i64 %r131 to ptr
  store ptr %r132, ptr %r127
  %r133 = load ptr, ptr %r127
  %r134 = call ptr @bs_str_trim(ptr %r133)
  store ptr %r134, ptr %r135
  %r136 = load ptr, ptr %r135
  %r137 = call i8 @bs_str_eq(ptr %r136, ptr @.str_2)
  %r138 = icmp ne i8 %r137, 0
  %r139 = xor i1 %r138, true
  store i64 0, ptr %r140
  br i1 %r139, label %if_t_32, label %if_e_33
if_t_32:
  %r141 = load ptr, ptr %r10
  %r142 = load ptr, ptr %r135
  call void @bs_inc_rc(ptr %r142)
  %r143 = ptrtoint ptr %r142 to i64
  %r144 = call ptr @bs_list_push(ptr %r141, i64 %r143)
  store ptr %r144, ptr %r10
  store i64 0, ptr %r140
  br label %if_x_34
if_e_33:
  br label %if_x_34
if_x_34:
  %r145 = load i64, ptr %r140
  %r146 = load ptr, ptr %r135
  call void @bs_dec_rc(ptr %r146)
  br label %f_s_30
f_s_30:
  %r147 = add i64 %r128, 1
  store i64 %r147, ptr %r126
  br label %f_c_28
f_e_31:
  %r148 = load ptr, ptr %r118
  call void @bs_dec_rc(ptr %r148)
  store i64 0, ptr %r110
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r149 = load i64, ptr %r110
  %r150 = load ptr, ptr %r106
  call void @bs_dec_rc(ptr %r150)
  store i64 %r149, ptr %r97
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r151 = load i64, ptr %r97
  br label %f_s_3
if_e_17:
  br label %if_x_18
if_x_18:
  %r152 = load i64, ptr %r61
  %r153 = load ptr, ptr %r7
  %r154 = call i8 @bs_str_eq(ptr %r153, ptr @.str_2)
  %r155 = icmp ne i8 %r154, 0
  %r156 = xor i1 %r155, true
  store i64 0, ptr %r157
  br i1 %r156, label %if_t_35, label %if_e_36
if_t_35:
  %r158 = load ptr, ptr %r12
  %r159 = load ptr, ptr %r28
  call void @bs_inc_rc(ptr %r159)
  %r160 = ptrtoint ptr %r159 to i64
  %r161 = call ptr @bs_list_push(ptr %r158, i64 %r160)
  store ptr %r161, ptr %r12
  store i64 0, ptr %r157
  br label %if_x_37
if_e_36:
  br label %if_x_37
if_x_37:
  %r162 = load i64, ptr %r157
  %r163 = load ptr, ptr %r28
  call void @bs_dec_rc(ptr %r163)
  br label %f_s_3
f_s_3:
  %r164 = add i64 %r21, 1
  store i64 %r164, ptr %r19
  br label %f_c_1
f_e_4:
  %r165 = load ptr, ptr %r7
  %r166 = call i8 @bs_str_eq(ptr %r165, ptr @.str_2)
  %r167 = icmp ne i8 %r166, 0
  %r168 = xor i1 %r167, true
  store i64 0, ptr %r169
  br i1 %r168, label %if_t_38, label %if_e_39
if_t_38:
  %r170 = load ptr, ptr %r6
  %r171 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r172 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr %r172)
  %r173 = getelementptr inbounds i8, ptr %r171, i64 16
  store ptr %r172, ptr %r173
  %r174 = load i1, ptr %r8
  %r175 = getelementptr inbounds i8, ptr %r171, i64 24
  store i1 %r174, ptr %r175
  %r176 = load ptr, ptr %r10
  call void @bs_inc_rc(ptr %r176)
  %r177 = getelementptr inbounds i8, ptr %r171, i64 32
  store ptr %r176, ptr %r177
  %r178 = load ptr, ptr %r12
  call void @bs_inc_rc(ptr %r178)
  %r179 = getelementptr inbounds i8, ptr %r171, i64 40
  store ptr %r178, ptr %r179
  call void @bs_inc_rc(ptr %r171)
  %r180 = ptrtoint ptr %r171 to i64
  %r181 = call ptr @bs_list_push(ptr %r170, i64 %r180)
  store ptr %r181, ptr %r6
  store i64 0, ptr %r169
  br label %if_x_40
if_e_39:
  br label %if_x_40
if_x_40:
  %r182 = load i64, ptr %r169
  %r183 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r183)
  %r184 = load ptr, ptr %r12
  %r185 = icmp ne ptr %r184, %r183
  br i1 %r185, label %arc_d_41, label %arc_s_42
arc_d_41:
  call void @bs_dec_rc(ptr %r184)
  br label %arc_s_42
arc_s_42:
  %r186 = load ptr, ptr %r10
  %r187 = icmp ne ptr %r186, %r183
  br i1 %r187, label %arc_d_43, label %arc_s_44
arc_d_43:
  call void @bs_dec_rc(ptr %r186)
  br label %arc_s_44
arc_s_44:
  %r188 = load ptr, ptr %r6
  %r189 = icmp ne ptr %r188, %r183
  br i1 %r189, label %arc_d_45, label %arc_s_46
arc_d_45:
  call void @bs_dec_rc(ptr %r188)
  br label %arc_s_46
arc_s_46:
  %r190 = load ptr, ptr %r4
  %r191 = icmp ne ptr %r190, %r183
  br i1 %r191, label %arc_d_47, label %arc_s_48
arc_d_47:
  call void @bs_dec_rc(ptr %r190)
  br label %arc_s_48
arc_s_48:
  ret ptr %r183

}

define ptr @bs_fn_core_editor_bs_materialize_map_file(ptr %arg_spec) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r7 = alloca i64
  %r12 = alloca ptr
  %r32 = alloca i64
  %r33 = alloca ptr
  %r41 = alloca ptr
  %r42 = alloca i1
  %r50 = alloca i64
  %r54 = alloca i64
  %r62 = alloca ptr
  %r78 = alloca i1
  %r86 = alloca i64
  %r101 = alloca i1
  %r109 = alloca i64
  store ptr %arg_spec, ptr %r1
  %r2 = call ptr @bs_list_alloc(i64 0)
  store ptr %r2, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds i8, ptr %r4, i64 24
  %r6 = load i1, ptr %r5
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 32
  %r10 = load ptr, ptr %r9
  %r11 = call ptr @bs_list_join(ptr %r10, ptr @.str_16)
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r3
  %r14 = load ptr, ptr %r12
  %r15 = call ptr @bs_str_concat(ptr @.str_29, ptr %r14)
  %r16 = call ptr @bs_str_concat(ptr %r15, ptr @.str_30)
  call void @bs_inc_rc(ptr %r16)
  %r17 = ptrtoint ptr %r16 to i64
  %r18 = call ptr @bs_list_push(ptr %r13, i64 %r17)
  store ptr %r18, ptr %r3
  %r19 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr @.str_2)
  %r20 = ptrtoint ptr @.str_2 to i64
  %r21 = call ptr @bs_list_push(ptr %r19, i64 %r20)
  store ptr %r21, ptr %r3
  %r22 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r22)
  store i64 0, ptr %r7
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r23 = load i64, ptr %r7
  %r24 = load ptr, ptr %r1
  %r25 = getelementptr inbounds i8, ptr %r24, i64 40
  %r26 = load ptr, ptr %r25
  %r27 = getelementptr inbounds i8, ptr %r26, i64 12
  %r28 = load i32, ptr %r27
  %r29 = zext i32 %r28 to i64
  %r30 = getelementptr inbounds i8, ptr %r26, i64 24
  %r31 = load ptr, ptr %r30
  store i64 0, ptr %r32
  br label %f_c_4
f_c_4:
  %r34 = load i64, ptr %r32
  %r35 = icmp slt i64 %r34, %r29
  br i1 %r35, label %f_b_5, label %f_e_7
f_b_5:
  %r36 = getelementptr inbounds i64, ptr %r31, i64 %r34
  %r37 = load i64, ptr %r36
  %r38 = inttoptr i64 %r37 to ptr
  store ptr %r38, ptr %r33
  %r39 = load ptr, ptr %r33
  %r40 = call ptr @bs_str_trim(ptr %r39)
  store ptr %r40, ptr %r41
  %r43 = load ptr, ptr %r41
  %r44 = call i8 @bs_str_starts_with(ptr %r43, ptr @.str_31)
  %r45 = icmp ne i8 %r44, 0
  store i1 %r45, ptr %r42
  br i1 %r45, label %sc_end_9, label %sc_rhs_8
sc_rhs_8:
  %r46 = load ptr, ptr %r41
  %r47 = call i8 @bs_str_starts_with(ptr %r46, ptr @.str_3)
  %r48 = icmp ne i8 %r47, 0
  store i1 %r48, ptr %r42
  br label %sc_end_9
sc_end_9:
  %r49 = load i1, ptr %r42
  store i64 0, ptr %r50
  br i1 %r49, label %if_t_10, label %if_e_11
if_t_10:
  %r51 = load ptr, ptr %r41
  %r52 = call i8 @bs_str_contains(ptr %r51, ptr @.str_32)
  %r53 = icmp ne i8 %r52, 0
  store i64 0, ptr %r54
  br i1 %r53, label %if_t_13, label %if_e_14
if_t_13:
  %r55 = load ptr, ptr %r41
  call void @bs_inc_rc(ptr %r55)
  %r56 = ptrtoint ptr %r55 to i64
  store i64 %r56, ptr %r54
  br label %if_x_15
if_e_14:
  %r57 = load ptr, ptr %r41
  %r58 = call ptr @bs_str_concat(ptr %r57, ptr @.str_33)
  %r59 = ptrtoint ptr %r58 to i64
  store i64 %r59, ptr %r54
  br label %if_x_15
if_x_15:
  %r60 = load i64, ptr %r54
  %r61 = inttoptr i64 %r60 to ptr
  store ptr %r61, ptr %r62
  call void @bs_inc_rc(ptr %r61)
  %r63 = load ptr, ptr %r3
  %r64 = load ptr, ptr %r62
  %r65 = call ptr @bs_str_concat(ptr %r64, ptr @.str_34)
  call void @bs_inc_rc(ptr %r65)
  %r66 = ptrtoint ptr %r65 to i64
  %r67 = call ptr @bs_list_push(ptr %r63, i64 %r66)
  store ptr %r67, ptr %r3
  %r68 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr @.str_35)
  %r69 = ptrtoint ptr @.str_35 to i64
  %r70 = call ptr @bs_list_push(ptr %r68, i64 %r69)
  store ptr %r70, ptr %r3
  %r71 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr @.str_17)
  %r72 = ptrtoint ptr @.str_17 to i64
  %r73 = call ptr @bs_list_push(ptr %r71, i64 %r72)
  store ptr %r73, ptr %r3
  %r74 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr @.str_2)
  %r75 = ptrtoint ptr @.str_2 to i64
  %r76 = call ptr @bs_list_push(ptr %r74, i64 %r75)
  store ptr %r76, ptr %r3
  %r77 = load ptr, ptr %r62
  call void @bs_dec_rc(ptr %r77)
  store i64 0, ptr %r50
  br label %if_x_12
if_e_11:
  %r79 = load ptr, ptr %r41
  %r80 = call i8 @bs_str_starts_with(ptr %r79, ptr @.str_36)
  %r81 = icmp ne i8 %r80, 0
  store i1 %r81, ptr %r78
  br i1 %r81, label %sc_end_17, label %sc_rhs_16
sc_rhs_16:
  %r82 = load ptr, ptr %r41
  %r83 = call i8 @bs_str_starts_with(ptr %r82, ptr @.str_4)
  %r84 = icmp ne i8 %r83, 0
  store i1 %r84, ptr %r78
  br label %sc_end_17
sc_end_17:
  %r85 = load i1, ptr %r78
  store i64 0, ptr %r86
  br i1 %r85, label %if_t_18, label %if_e_19
if_t_18:
  %r87 = load ptr, ptr %r3
  %r88 = load ptr, ptr %r41
  %r89 = call ptr @bs_str_concat(ptr %r88, ptr @.str_34)
  call void @bs_inc_rc(ptr %r89)
  %r90 = ptrtoint ptr %r89 to i64
  %r91 = call ptr @bs_list_push(ptr %r87, i64 %r90)
  store ptr %r91, ptr %r3
  %r92 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr @.str_37)
  %r93 = ptrtoint ptr @.str_37 to i64
  %r94 = call ptr @bs_list_push(ptr %r92, i64 %r93)
  store ptr %r94, ptr %r3
  %r95 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr @.str_17)
  %r96 = ptrtoint ptr @.str_17 to i64
  %r97 = call ptr @bs_list_push(ptr %r95, i64 %r96)
  store ptr %r97, ptr %r3
  %r98 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr @.str_2)
  %r99 = ptrtoint ptr @.str_2 to i64
  %r100 = call ptr @bs_list_push(ptr %r98, i64 %r99)
  store ptr %r100, ptr %r3
  store i64 0, ptr %r86
  br label %if_x_20
if_e_19:
  %r102 = load ptr, ptr %r41
  %r103 = call i8 @bs_str_starts_with(ptr %r102, ptr @.str_38)
  %r104 = icmp ne i8 %r103, 0
  store i1 %r104, ptr %r101
  br i1 %r104, label %sc_end_22, label %sc_rhs_21
sc_rhs_21:
  %r105 = load ptr, ptr %r41
  %r106 = call i8 @bs_str_starts_with(ptr %r105, ptr @.str_5)
  %r107 = icmp ne i8 %r106, 0
  store i1 %r107, ptr %r101
  br label %sc_end_22
sc_end_22:
  %r108 = load i1, ptr %r101
  store i64 0, ptr %r109
  br i1 %r108, label %if_t_23, label %if_e_24
if_t_23:
  %r110 = load ptr, ptr %r3
  %r111 = load ptr, ptr %r41
  %r112 = call ptr @bs_str_concat(ptr %r111, ptr @.str_34)
  call void @bs_inc_rc(ptr %r112)
  %r113 = ptrtoint ptr %r112 to i64
  %r114 = call ptr @bs_list_push(ptr %r110, i64 %r113)
  store ptr %r114, ptr %r3
  %r115 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr @.str_39)
  %r116 = ptrtoint ptr @.str_39 to i64
  %r117 = call ptr @bs_list_push(ptr %r115, i64 %r116)
  store ptr %r117, ptr %r3
  %r118 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr @.str_17)
  %r119 = ptrtoint ptr @.str_17 to i64
  %r120 = call ptr @bs_list_push(ptr %r118, i64 %r119)
  store ptr %r120, ptr %r3
  %r121 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr @.str_2)
  %r122 = ptrtoint ptr @.str_2 to i64
  %r123 = call ptr @bs_list_push(ptr %r121, i64 %r122)
  store ptr %r123, ptr %r3
  store i64 0, ptr %r109
  br label %if_x_25
if_e_24:
  br label %if_x_25
if_x_25:
  %r124 = load i64, ptr %r109
  store i64 %r124, ptr %r86
  br label %if_x_20
if_x_20:
  %r125 = load i64, ptr %r86
  store i64 %r125, ptr %r50
  br label %if_x_12
if_x_12:
  %r126 = load i64, ptr %r50
  %r127 = load ptr, ptr %r41
  call void @bs_dec_rc(ptr %r127)
  br label %f_s_6
f_s_6:
  %r128 = add i64 %r34, 1
  store i64 %r128, ptr %r32
  br label %f_c_4
f_e_7:
  %r129 = load ptr, ptr %r3
  %r130 = call ptr @bs_list_join(ptr %r129, ptr @.str_7)
  %r131 = load ptr, ptr %r3
  %r132 = icmp ne ptr %r131, %r130
  br i1 %r132, label %arc_d_26, label %arc_s_27
arc_d_26:
  call void @bs_dec_rc(ptr %r131)
  br label %arc_s_27
arc_s_27:
  ret ptr %r130

}

define ptr @bs_fn_core_editor_bs_show_symbol_report(ptr %arg_mods, ptr %arg_raw_sources, ptr %arg_query) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r10 = alloca i64
  %r13 = alloca ptr
  %r36 = alloca i64
  %r37 = alloca ptr
  %r43 = alloca i1
  %r56 = alloca i64
  %r66 = alloca i64
  %r67 = alloca ptr
  %r79 = alloca i64
  %r88 = alloca ptr
  %r93 = alloca ptr
  %r99 = alloca ptr
  %r101 = alloca ptr
  %r126 = alloca i64
  %r141 = alloca i64
  %r142 = alloca ptr
  %r154 = alloca i64
  %r155 = alloca ptr
  %r169 = alloca i64
  %r170 = alloca ptr
  %r182 = alloca i64
  store ptr %arg_mods, ptr %r1
  store ptr %arg_raw_sources, ptr %r2
  store ptr %arg_query, ptr %r3
  store ptr @.str_2, ptr %r4
  %r5 = load ptr, ptr %r3
  store ptr %r5, ptr %r6
  call void @bs_inc_rc(ptr %r5)
  %r7 = load ptr, ptr %r3
  %r8 = call i8 @bs_str_contains(ptr %r7, ptr @.str_40)
  %r9 = icmp ne i8 %r8, 0
  store i64 0, ptr %r10
  br i1 %r9, label %if_t_1, label %if_e_2
if_t_1:
  %r11 = load ptr, ptr %r3
  %r12 = call ptr @bs_str_split(ptr %r11, ptr @.str_40)
  store ptr %r12, ptr %r13
  %r14 = load ptr, ptr %r13
  %r15 = getelementptr inbounds i8, ptr %r14, i64 24
  %r16 = load ptr, ptr %r15
  %r17 = getelementptr inbounds i64, ptr %r16, i64 0
  %r18 = load i64, ptr %r17
  %r19 = inttoptr i64 %r18 to ptr
  %r20 = call ptr @bs_str_trim(ptr %r19)
  store ptr %r20, ptr %r4
  %r21 = load ptr, ptr %r13
  %r22 = getelementptr inbounds i8, ptr %r21, i64 24
  %r23 = load ptr, ptr %r22
  %r24 = getelementptr inbounds i64, ptr %r23, i64 1
  %r25 = load i64, ptr %r24
  %r26 = inttoptr i64 %r25 to ptr
  %r27 = call ptr @bs_str_trim(ptr %r26)
  store ptr %r27, ptr %r6
  %r28 = load ptr, ptr %r13
  call void @bs_dec_rc(ptr %r28)
  store i64 0, ptr %r10
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r29 = load i64, ptr %r10
  %r30 = load ptr, ptr %r1
  %r31 = getelementptr inbounds i8, ptr %r30, i64 12
  %r32 = load i32, ptr %r31
  %r33 = zext i32 %r32 to i64
  %r34 = getelementptr inbounds i8, ptr %r30, i64 24
  %r35 = load ptr, ptr %r34
  store i64 0, ptr %r36
  br label %f_c_4
f_c_4:
  %r38 = load i64, ptr %r36
  %r39 = icmp slt i64 %r38, %r33
  br i1 %r39, label %f_b_5, label %f_e_7
f_b_5:
  %r40 = getelementptr inbounds i64, ptr %r35, i64 %r38
  %r41 = load i64, ptr %r40
  %r42 = inttoptr i64 %r41 to ptr
  store ptr %r42, ptr %r37
  %r44 = load ptr, ptr %r4
  %r45 = call i8 @bs_str_eq(ptr %r44, ptr @.str_2)
  %r46 = icmp ne i8 %r45, 0
  %r47 = xor i1 %r46, true
  store i1 %r47, ptr %r43
  br i1 %r47, label %sc_rhs_8, label %sc_end_9
sc_rhs_8:
  %r48 = load ptr, ptr %r37
  %r49 = getelementptr inbounds i8, ptr %r48, i64 16
  %r50 = load ptr, ptr %r49
  %r51 = load ptr, ptr %r4
  %r52 = call i8 @bs_str_eq(ptr %r50, ptr %r51)
  %r53 = icmp ne i8 %r52, 0
  %r54 = xor i1 %r53, true
  store i1 %r54, ptr %r43
  br label %sc_end_9
sc_end_9:
  %r55 = load i1, ptr %r43
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_10, label %if_e_11
if_t_10:
  br label %f_s_6
if_e_11:
  br label %if_x_12
if_x_12:
  %r57 = load i64, ptr %r56
  %r58 = load ptr, ptr %r37
  %r59 = getelementptr inbounds i8, ptr %r58, i64 48
  %r60 = load ptr, ptr %r59
  %r61 = getelementptr inbounds i8, ptr %r60, i64 12
  %r62 = load i32, ptr %r61
  %r63 = zext i32 %r62 to i64
  %r64 = getelementptr inbounds i8, ptr %r60, i64 24
  %r65 = load ptr, ptr %r64
  store i64 0, ptr %r66
  br label %f_c_13
f_c_13:
  %r68 = load i64, ptr %r66
  %r69 = icmp slt i64 %r68, %r63
  br i1 %r69, label %f_b_14, label %f_e_16
f_b_14:
  %r70 = getelementptr inbounds i64, ptr %r65, i64 %r68
  %r71 = load i64, ptr %r70
  %r72 = inttoptr i64 %r71 to ptr
  store ptr %r72, ptr %r67
  %r73 = load ptr, ptr %r67
  %r74 = getelementptr inbounds i8, ptr %r73, i64 32
  %r75 = load ptr, ptr %r74
  %r76 = load ptr, ptr %r6
  %r77 = call i8 @bs_str_eq(ptr %r75, ptr %r76)
  %r78 = icmp ne i8 %r77, 0
  store i64 0, ptr %r79
  br i1 %r78, label %if_t_17, label %if_e_18
if_t_17:
  %r80 = load ptr, ptr %r2
  %r81 = load ptr, ptr %r37
  %r82 = getelementptr inbounds i8, ptr %r81, i64 16
  %r83 = load ptr, ptr %r82
  %r84 = call ptr @bs_map_get(ptr %r80, ptr %r83)
  %r85 = getelementptr inbounds i8, ptr %r84, i64 16
  %r86 = load i64, ptr %r85
  %r87 = icmp eq i64 %r86, 0
  br i1 %r87, label %coal_fb_20, label %coal_ok_21
coal_fb_20:
  store ptr @.str_2, ptr %r88
  br label %coal_end_22
coal_ok_21:
  %r89 = getelementptr inbounds i8, ptr %r84, i64 24
  %r90 = load i64, ptr %r89
  %r91 = inttoptr i64 %r90 to ptr
  store ptr %r91, ptr %r88
  br label %coal_end_22
coal_end_22:
  %r92 = load ptr, ptr %r88
  store ptr %r92, ptr %r93
  call void @bs_inc_rc(ptr %r92)
  %r94 = load ptr, ptr %r93
  %r95 = load ptr, ptr %r67
  %r96 = getelementptr inbounds i8, ptr %r95, i64 32
  %r97 = load ptr, ptr %r96
  %r98 = call ptr @bs_fn_core_editor_bs_extract_symbol_source(ptr %r94, ptr %r97)
  store ptr %r98, ptr %r99
  %r100 = call ptr @bs_list_alloc(i64 0)
  store ptr %r100, ptr %r101
  %r102 = load ptr, ptr %r101
  %r103 = load ptr, ptr %r37
  %r104 = getelementptr inbounds i8, ptr %r103, i64 16
  %r105 = load ptr, ptr %r104
  %r106 = call ptr @bs_str_concat(ptr @.str_20, ptr %r105)
  %r107 = call ptr @bs_str_concat(ptr %r106, ptr @.str_40)
  %r108 = load ptr, ptr %r67
  %r109 = getelementptr inbounds i8, ptr %r108, i64 32
  %r110 = load ptr, ptr %r109
  %r111 = call ptr @bs_str_concat(ptr %r107, ptr %r110)
  %r112 = call ptr @bs_str_concat(ptr %r111, ptr @.str_21)
  call void @bs_inc_rc(ptr %r112)
  %r113 = ptrtoint ptr %r112 to i64
  %r114 = call ptr @bs_list_push(ptr %r102, i64 %r113)
  store ptr %r114, ptr %r101
  %r115 = load ptr, ptr %r101
  %r116 = load ptr, ptr %r99
  call void @bs_inc_rc(ptr %r116)
  %r117 = ptrtoint ptr %r116 to i64
  %r118 = call ptr @bs_list_push(ptr %r115, i64 %r117)
  store ptr %r118, ptr %r101
  %r119 = load ptr, ptr %r67
  %r120 = getelementptr inbounds i8, ptr %r119, i64 56
  %r121 = load ptr, ptr %r120
  %r122 = getelementptr inbounds i8, ptr %r121, i64 12
  %r123 = load i32, ptr %r122
  %r124 = zext i32 %r123 to i64
  %r125 = icmp sgt i64 %r124, 0
  store i64 0, ptr %r126
  br i1 %r125, label %if_t_23, label %if_e_24
if_t_23:
  %r127 = load ptr, ptr %r101
  call void @bs_inc_rc(ptr @.str_2)
  %r128 = ptrtoint ptr @.str_2 to i64
  %r129 = call ptr @bs_list_push(ptr %r127, i64 %r128)
  store ptr %r129, ptr %r101
  %r130 = load ptr, ptr %r101
  call void @bs_inc_rc(ptr @.str_41)
  %r131 = ptrtoint ptr @.str_41 to i64
  %r132 = call ptr @bs_list_push(ptr %r130, i64 %r131)
  store ptr %r132, ptr %r101
  %r133 = load ptr, ptr %r67
  %r134 = getelementptr inbounds i8, ptr %r133, i64 56
  %r135 = load ptr, ptr %r134
  %r136 = getelementptr inbounds i8, ptr %r135, i64 12
  %r137 = load i32, ptr %r136
  %r138 = zext i32 %r137 to i64
  %r139 = getelementptr inbounds i8, ptr %r135, i64 24
  %r140 = load ptr, ptr %r139
  store i64 0, ptr %r141
  br label %f_c_26
f_c_26:
  %r143 = load i64, ptr %r141
  %r144 = icmp slt i64 %r143, %r138
  br i1 %r144, label %f_b_27, label %f_e_29
f_b_27:
  %r145 = getelementptr inbounds i64, ptr %r140, i64 %r143
  %r146 = load i64, ptr %r145
  %r147 = inttoptr i64 %r146 to ptr
  store ptr %r147, ptr %r142
  %r148 = load ptr, ptr %r1
  %r149 = getelementptr inbounds i8, ptr %r148, i64 12
  %r150 = load i32, ptr %r149
  %r151 = zext i32 %r150 to i64
  %r152 = getelementptr inbounds i8, ptr %r148, i64 24
  %r153 = load ptr, ptr %r152
  store i64 0, ptr %r154
  br label %f_c_30
f_c_30:
  %r156 = load i64, ptr %r154
  %r157 = icmp slt i64 %r156, %r151
  br i1 %r157, label %f_b_31, label %f_e_33
f_b_31:
  %r158 = getelementptr inbounds i64, ptr %r153, i64 %r156
  %r159 = load i64, ptr %r158
  %r160 = inttoptr i64 %r159 to ptr
  store ptr %r160, ptr %r155
  %r161 = load ptr, ptr %r155
  %r162 = getelementptr inbounds i8, ptr %r161, i64 48
  %r163 = load ptr, ptr %r162
  %r164 = getelementptr inbounds i8, ptr %r163, i64 12
  %r165 = load i32, ptr %r164
  %r166 = zext i32 %r165 to i64
  %r167 = getelementptr inbounds i8, ptr %r163, i64 24
  %r168 = load ptr, ptr %r167
  store i64 0, ptr %r169
  br label %f_c_34
f_c_34:
  %r171 = load i64, ptr %r169
  %r172 = icmp slt i64 %r171, %r166
  br i1 %r172, label %f_b_35, label %f_e_37
f_b_35:
  %r173 = getelementptr inbounds i64, ptr %r168, i64 %r171
  %r174 = load i64, ptr %r173
  %r175 = inttoptr i64 %r174 to ptr
  store ptr %r175, ptr %r170
  %r176 = load ptr, ptr %r170
  %r177 = getelementptr inbounds i8, ptr %r176, i64 32
  %r178 = load ptr, ptr %r177
  %r179 = load ptr, ptr %r142
  %r180 = call i8 @bs_str_eq(ptr %r178, ptr %r179)
  %r181 = icmp ne i8 %r180, 0
  store i64 0, ptr %r182
  br i1 %r181, label %if_t_38, label %if_e_39
if_t_38:
  %r183 = load ptr, ptr %r101
  %r184 = load ptr, ptr %r155
  %r185 = getelementptr inbounds i8, ptr %r184, i64 16
  %r186 = load ptr, ptr %r185
  %r187 = call ptr @bs_str_concat(ptr @.str_42, ptr %r186)
  %r188 = call ptr @bs_str_concat(ptr %r187, ptr @.str_40)
  %r189 = load ptr, ptr %r170
  %r190 = getelementptr inbounds i8, ptr %r189, i64 40
  %r191 = load ptr, ptr %r190
  %r192 = call ptr @bs_str_concat(ptr %r188, ptr %r191)
  call void @bs_inc_rc(ptr %r192)
  %r193 = ptrtoint ptr %r192 to i64
  %r194 = call ptr @bs_list_push(ptr %r183, i64 %r193)
  store ptr %r194, ptr %r101
  store i64 0, ptr %r182
  br label %if_x_40
if_e_39:
  br label %if_x_40
if_x_40:
  %r195 = load i64, ptr %r182
  br label %f_s_36
f_s_36:
  %r196 = add i64 %r171, 1
  store i64 %r196, ptr %r169
  br label %f_c_34
f_e_37:
  br label %f_s_32
f_s_32:
  %r197 = add i64 %r156, 1
  store i64 %r197, ptr %r154
  br label %f_c_30
f_e_33:
  br label %f_s_28
f_s_28:
  %r198 = add i64 %r143, 1
  store i64 %r198, ptr %r141
  br label %f_c_26
f_e_29:
  store i64 0, ptr %r126
  br label %if_x_25
if_e_24:
  br label %if_x_25
if_x_25:
  %r199 = load i64, ptr %r126
  %r200 = load ptr, ptr %r101
  %r201 = call ptr @bs_list_join(ptr %r200, ptr @.str_7)
  %r202 = load ptr, ptr %r101
  %r203 = icmp ne ptr %r202, %r201
  br i1 %r203, label %arc_d_41, label %arc_s_42
arc_d_41:
  call void @bs_dec_rc(ptr %r202)
  br label %arc_s_42
arc_s_42:
  %r204 = load ptr, ptr %r99
  %r205 = icmp ne ptr %r204, %r201
  br i1 %r205, label %arc_d_43, label %arc_s_44
arc_d_43:
  call void @bs_dec_rc(ptr %r204)
  br label %arc_s_44
arc_s_44:
  %r206 = load ptr, ptr %r93
  %r207 = icmp ne ptr %r206, %r201
  br i1 %r207, label %arc_d_45, label %arc_s_46
arc_d_45:
  call void @bs_dec_rc(ptr %r206)
  br label %arc_s_46
arc_s_46:
  %r208 = load ptr, ptr %r6
  %r209 = icmp ne ptr %r208, %r201
  br i1 %r209, label %arc_d_47, label %arc_s_48
arc_d_47:
  call void @bs_dec_rc(ptr %r208)
  br label %arc_s_48
arc_s_48:
  ret ptr %r201
if_e_18:
  br label %if_x_19
if_x_19:
  %r210 = load i64, ptr %r79
  %r211 = inttoptr i64 %r210 to ptr
  call void @bs_inc_rc(ptr %r211)
  br label %f_s_15
f_s_15:
  %r212 = add i64 %r68, 1
  store i64 %r212, ptr %r66
  br label %f_c_13
f_e_16:
  br label %f_s_6
f_s_6:
  %r213 = add i64 %r38, 1
  store i64 %r213, ptr %r36
  br label %f_c_4
f_e_7:
  %r214 = load ptr, ptr %r3
  %r215 = call ptr @bs_str_concat(ptr @.str_43, ptr %r214)
  %r216 = load ptr, ptr %r6
  %r217 = icmp ne ptr %r216, %r215
  br i1 %r217, label %arc_d_49, label %arc_s_50
arc_d_49:
  call void @bs_dec_rc(ptr %r216)
  br label %arc_s_50
arc_s_50:
  ret ptr %r215

}

define ptr @bs_fn_core_editor_bs_impact_symbol_report(ptr %arg_mods, ptr %arg_query) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca i64
  %r11 = alloca ptr
  %r22 = alloca ptr
  %r29 = alloca i64
  %r30 = alloca ptr
  %r44 = alloca i64
  %r45 = alloca ptr
  %r59 = alloca i64
  %r60 = alloca ptr
  %r70 = alloca i64
  %r87 = alloca ptr
  %r99 = alloca i64
  %r109 = alloca i64
  %r110 = alloca ptr
  store ptr %arg_mods, ptr %r1
  store ptr %arg_query, ptr %r2
  %r3 = load ptr, ptr %r2
  store ptr %r3, ptr %r4
  call void @bs_inc_rc(ptr %r3)
  %r5 = load ptr, ptr %r2
  %r6 = call i8 @bs_str_contains(ptr %r5, ptr @.str_40)
  %r7 = icmp ne i8 %r6, 0
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  %r9 = load ptr, ptr %r2
  %r10 = call ptr @bs_str_split(ptr %r9, ptr @.str_40)
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r11
  %r13 = getelementptr inbounds i8, ptr %r12, i64 24
  %r14 = load ptr, ptr %r13
  %r15 = getelementptr inbounds i64, ptr %r14, i64 1
  %r16 = load i64, ptr %r15
  %r17 = inttoptr i64 %r16 to ptr
  %r18 = call ptr @bs_str_trim(ptr %r17)
  store ptr %r18, ptr %r4
  %r19 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r19)
  store i64 0, ptr %r8
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r20 = load i64, ptr %r8
  %r21 = call ptr @bs_list_alloc(i64 0)
  store ptr %r21, ptr %r22
  %r23 = load ptr, ptr %r1
  %r24 = getelementptr inbounds i8, ptr %r23, i64 12
  %r25 = load i32, ptr %r24
  %r26 = zext i32 %r25 to i64
  %r27 = getelementptr inbounds i8, ptr %r23, i64 24
  %r28 = load ptr, ptr %r27
  store i64 0, ptr %r29
  br label %f_c_4
f_c_4:
  %r31 = load i64, ptr %r29
  %r32 = icmp slt i64 %r31, %r26
  br i1 %r32, label %f_b_5, label %f_e_7
f_b_5:
  %r33 = getelementptr inbounds i64, ptr %r28, i64 %r31
  %r34 = load i64, ptr %r33
  %r35 = inttoptr i64 %r34 to ptr
  store ptr %r35, ptr %r30
  %r36 = load ptr, ptr %r30
  %r37 = getelementptr inbounds i8, ptr %r36, i64 48
  %r38 = load ptr, ptr %r37
  %r39 = getelementptr inbounds i8, ptr %r38, i64 12
  %r40 = load i32, ptr %r39
  %r41 = zext i32 %r40 to i64
  %r42 = getelementptr inbounds i8, ptr %r38, i64 24
  %r43 = load ptr, ptr %r42
  store i64 0, ptr %r44
  br label %f_c_8
f_c_8:
  %r46 = load i64, ptr %r44
  %r47 = icmp slt i64 %r46, %r41
  br i1 %r47, label %f_b_9, label %f_e_11
f_b_9:
  %r48 = getelementptr inbounds i64, ptr %r43, i64 %r46
  %r49 = load i64, ptr %r48
  %r50 = inttoptr i64 %r49 to ptr
  store ptr %r50, ptr %r45
  %r51 = load ptr, ptr %r45
  %r52 = getelementptr inbounds i8, ptr %r51, i64 56
  %r53 = load ptr, ptr %r52
  %r54 = getelementptr inbounds i8, ptr %r53, i64 12
  %r55 = load i32, ptr %r54
  %r56 = zext i32 %r55 to i64
  %r57 = getelementptr inbounds i8, ptr %r53, i64 24
  %r58 = load ptr, ptr %r57
  store i64 0, ptr %r59
  br label %f_c_12
f_c_12:
  %r61 = load i64, ptr %r59
  %r62 = icmp slt i64 %r61, %r56
  br i1 %r62, label %f_b_13, label %f_e_15
f_b_13:
  %r63 = getelementptr inbounds i64, ptr %r58, i64 %r61
  %r64 = load i64, ptr %r63
  %r65 = inttoptr i64 %r64 to ptr
  store ptr %r65, ptr %r60
  %r66 = load ptr, ptr %r60
  %r67 = load ptr, ptr %r4
  %r68 = call i8 @bs_str_eq(ptr %r66, ptr %r67)
  %r69 = icmp ne i8 %r68, 0
  store i64 0, ptr %r70
  br i1 %r69, label %if_t_16, label %if_e_17
if_t_16:
  %r71 = load ptr, ptr %r22
  %r72 = load ptr, ptr %r30
  %r73 = getelementptr inbounds i8, ptr %r72, i64 16
  %r74 = load ptr, ptr %r73
  %r75 = call ptr @bs_str_concat(ptr %r74, ptr @.str_40)
  %r76 = load ptr, ptr %r45
  %r77 = getelementptr inbounds i8, ptr %r76, i64 32
  %r78 = load ptr, ptr %r77
  %r79 = call ptr @bs_str_concat(ptr %r75, ptr %r78)
  call void @bs_inc_rc(ptr %r79)
  %r80 = ptrtoint ptr %r79 to i64
  %r81 = call ptr @bs_list_push(ptr %r71, i64 %r80)
  store ptr %r81, ptr %r22
  br label %f_e_15
if_e_17:
  br label %if_x_18
if_x_18:
  %r82 = load i64, ptr %r70
  br label %f_s_14
f_s_14:
  %r83 = add i64 %r61, 1
  store i64 %r83, ptr %r59
  br label %f_c_12
f_e_15:
  br label %f_s_10
f_s_10:
  %r84 = add i64 %r46, 1
  store i64 %r84, ptr %r44
  br label %f_c_8
f_e_11:
  br label %f_s_6
f_s_6:
  %r85 = add i64 %r31, 1
  store i64 %r85, ptr %r29
  br label %f_c_4
f_e_7:
  %r86 = call ptr @bs_list_alloc(i64 0)
  store ptr %r86, ptr %r87
  %r88 = load ptr, ptr %r87
  %r89 = load ptr, ptr %r2
  %r90 = call ptr @bs_str_concat(ptr @.str_44, ptr %r89)
  %r91 = call ptr @bs_str_concat(ptr %r90, ptr @.str_45)
  call void @bs_inc_rc(ptr %r91)
  %r92 = ptrtoint ptr %r91 to i64
  %r93 = call ptr @bs_list_push(ptr %r88, i64 %r92)
  store ptr %r93, ptr %r87
  %r94 = load ptr, ptr %r22
  %r95 = getelementptr inbounds i8, ptr %r94, i64 12
  %r96 = load i32, ptr %r95
  %r97 = zext i32 %r96 to i64
  %r98 = icmp eq i64 %r97, 0
  store i64 0, ptr %r99
  br i1 %r98, label %if_t_19, label %if_e_20
if_t_19:
  %r100 = load ptr, ptr %r87
  call void @bs_inc_rc(ptr @.str_46)
  %r101 = ptrtoint ptr @.str_46 to i64
  %r102 = call ptr @bs_list_push(ptr %r100, i64 %r101)
  store ptr %r102, ptr %r87
  store i64 0, ptr %r99
  br label %if_x_21
if_e_20:
  %r103 = load ptr, ptr %r22
  %r104 = getelementptr inbounds i8, ptr %r103, i64 12
  %r105 = load i32, ptr %r104
  %r106 = zext i32 %r105 to i64
  %r107 = getelementptr inbounds i8, ptr %r103, i64 24
  %r108 = load ptr, ptr %r107
  store i64 0, ptr %r109
  br label %f_c_22
f_c_22:
  %r111 = load i64, ptr %r109
  %r112 = icmp slt i64 %r111, %r106
  br i1 %r112, label %f_b_23, label %f_e_25
f_b_23:
  %r113 = getelementptr inbounds i64, ptr %r108, i64 %r111
  %r114 = load i64, ptr %r113
  %r115 = inttoptr i64 %r114 to ptr
  store ptr %r115, ptr %r110
  %r116 = load ptr, ptr %r87
  %r117 = load ptr, ptr %r110
  %r118 = call ptr @bs_str_concat(ptr @.str_47, ptr %r117)
  call void @bs_inc_rc(ptr %r118)
  %r119 = ptrtoint ptr %r118 to i64
  %r120 = call ptr @bs_list_push(ptr %r116, i64 %r119)
  store ptr %r120, ptr %r87
  br label %f_s_24
f_s_24:
  %r121 = add i64 %r111, 1
  store i64 %r121, ptr %r109
  br label %f_c_22
f_e_25:
  store i64 0, ptr %r99
  br label %if_x_21
if_x_21:
  %r122 = load i64, ptr %r99
  %r123 = load ptr, ptr %r87
  %r124 = call ptr @bs_list_join(ptr %r123, ptr @.str_7)
  %r125 = load ptr, ptr %r87
  %r126 = icmp ne ptr %r125, %r124
  br i1 %r126, label %arc_d_26, label %arc_s_27
arc_d_26:
  call void @bs_dec_rc(ptr %r125)
  br label %arc_s_27
arc_s_27:
  %r127 = load ptr, ptr %r22
  %r128 = icmp ne ptr %r127, %r124
  br i1 %r128, label %arc_d_28, label %arc_s_29
arc_d_28:
  call void @bs_dec_rc(ptr %r127)
  br label %arc_s_29
arc_s_29:
  %r129 = load ptr, ptr %r4
  %r130 = icmp ne ptr %r129, %r124
  br i1 %r130, label %arc_d_30, label %arc_s_31
arc_d_30:
  call void @bs_dec_rc(ptr %r129)
  br label %arc_s_31
arc_s_31:
  ret ptr %r124

}

define i64 @bs_fn_core_editor_bs_count_callers(ptr %arg_mods, ptr %arg_sym_name) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r10 = alloca i64
  %r11 = alloca ptr
  %r25 = alloca i64
  %r26 = alloca ptr
  %r38 = alloca i64
  %r48 = alloca i64
  %r49 = alloca ptr
  %r59 = alloca i64
  store ptr %arg_mods, ptr %r1
  store ptr %arg_sym_name, ptr %r2
  store i64 0, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds i8, ptr %r4, i64 12
  %r6 = load i32, ptr %r5
  %r7 = zext i32 %r6 to i64
  %r8 = getelementptr inbounds i8, ptr %r4, i64 24
  %r9 = load ptr, ptr %r8
  store i64 0, ptr %r10
  br label %f_c_1
f_c_1:
  %r12 = load i64, ptr %r10
  %r13 = icmp slt i64 %r12, %r7
  br i1 %r13, label %f_b_2, label %f_e_4
f_b_2:
  %r14 = getelementptr inbounds i64, ptr %r9, i64 %r12
  %r15 = load i64, ptr %r14
  %r16 = inttoptr i64 %r15 to ptr
  store ptr %r16, ptr %r11
  %r17 = load ptr, ptr %r11
  %r18 = getelementptr inbounds i8, ptr %r17, i64 48
  %r19 = load ptr, ptr %r18
  %r20 = getelementptr inbounds i8, ptr %r19, i64 12
  %r21 = load i32, ptr %r20
  %r22 = zext i32 %r21 to i64
  %r23 = getelementptr inbounds i8, ptr %r19, i64 24
  %r24 = load ptr, ptr %r23
  store i64 0, ptr %r25
  br label %f_c_5
f_c_5:
  %r27 = load i64, ptr %r25
  %r28 = icmp slt i64 %r27, %r22
  br i1 %r28, label %f_b_6, label %f_e_8
f_b_6:
  %r29 = getelementptr inbounds i64, ptr %r24, i64 %r27
  %r30 = load i64, ptr %r29
  %r31 = inttoptr i64 %r30 to ptr
  store ptr %r31, ptr %r26
  %r32 = load ptr, ptr %r26
  %r33 = getelementptr inbounds i8, ptr %r32, i64 32
  %r34 = load ptr, ptr %r33
  %r35 = load ptr, ptr %r2
  %r36 = call i8 @bs_str_eq(ptr %r34, ptr %r35)
  %r37 = icmp ne i8 %r36, 0
  store i64 0, ptr %r38
  br i1 %r37, label %if_t_9, label %if_e_10
if_t_9:
  br label %f_s_7
if_e_10:
  br label %if_x_11
if_x_11:
  %r39 = load i64, ptr %r38
  %r40 = load ptr, ptr %r26
  %r41 = getelementptr inbounds i8, ptr %r40, i64 56
  %r42 = load ptr, ptr %r41
  %r43 = getelementptr inbounds i8, ptr %r42, i64 12
  %r44 = load i32, ptr %r43
  %r45 = zext i32 %r44 to i64
  %r46 = getelementptr inbounds i8, ptr %r42, i64 24
  %r47 = load ptr, ptr %r46
  store i64 0, ptr %r48
  br label %f_c_12
f_c_12:
  %r50 = load i64, ptr %r48
  %r51 = icmp slt i64 %r50, %r45
  br i1 %r51, label %f_b_13, label %f_e_15
f_b_13:
  %r52 = getelementptr inbounds i64, ptr %r47, i64 %r50
  %r53 = load i64, ptr %r52
  %r54 = inttoptr i64 %r53 to ptr
  store ptr %r54, ptr %r49
  %r55 = load ptr, ptr %r49
  %r56 = load ptr, ptr %r2
  %r57 = call i8 @bs_str_eq(ptr %r55, ptr %r56)
  %r58 = icmp ne i8 %r57, 0
  store i64 0, ptr %r59
  br i1 %r58, label %if_t_16, label %if_e_17
if_t_16:
  %r60 = load i64, ptr %r3
  %r61 = add i64 %r60, 1
  store i64 %r61, ptr %r3
  br label %f_e_15
if_e_17:
  br label %if_x_18
if_x_18:
  %r62 = load i64, ptr %r59
  br label %f_s_14
f_s_14:
  %r63 = add i64 %r50, 1
  store i64 %r63, ptr %r48
  br label %f_c_12
f_e_15:
  br label %f_s_7
f_s_7:
  %r64 = add i64 %r27, 1
  store i64 %r64, ptr %r25
  br label %f_c_5
f_e_8:
  br label %f_s_3
f_s_3:
  %r65 = add i64 %r12, 1
  store i64 %r65, ptr %r10
  br label %f_c_1
f_e_4:
  %r66 = load i64, ptr %r3
  ret i64 %r66

}

define ptr @bs_fn_core_editor_bs_format_bs_source(ptr %arg_src) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r7 = alloca i64
  %r14 = alloca i64
  %r15 = alloca ptr
  %r23 = alloca ptr
  %r27 = alloca i64
  %r32 = alloca i1
  %r39 = alloca i64
  %r43 = alloca ptr
  %r44 = alloca i64
  %r60 = alloca i64
  %r64 = alloca i64
  %r75 = alloca i64
  %r82 = alloca ptr
  store ptr %arg_src, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_str_lines(ptr %r2)
  store ptr %r3, ptr %r4
  %r5 = call ptr @bs_list_alloc(i64 0)
  store ptr %r5, ptr %r6
  store i64 0, ptr %r7
  %r8 = load ptr, ptr %r4
  %r9 = getelementptr inbounds i8, ptr %r8, i64 12
  %r10 = load i32, ptr %r9
  %r11 = zext i32 %r10 to i64
  %r12 = getelementptr inbounds i8, ptr %r8, i64 24
  %r13 = load ptr, ptr %r12
  store i64 0, ptr %r14
  br label %f_c_1
f_c_1:
  %r16 = load i64, ptr %r14
  %r17 = icmp slt i64 %r16, %r11
  br i1 %r17, label %f_b_2, label %f_e_4
f_b_2:
  %r18 = getelementptr inbounds i64, ptr %r13, i64 %r16
  %r19 = load i64, ptr %r18
  %r20 = inttoptr i64 %r19 to ptr
  store ptr %r20, ptr %r15
  %r21 = load ptr, ptr %r15
  %r22 = call ptr @bs_str_trim(ptr %r21)
  store ptr %r22, ptr %r23
  %r24 = load ptr, ptr %r23
  %r25 = call i8 @bs_str_eq(ptr %r24, ptr @.str_2)
  %r26 = icmp ne i8 %r25, 0
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_5, label %if_e_6
if_t_5:
  %r28 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr @.str_2)
  %r29 = ptrtoint ptr @.str_2 to i64
  %r30 = call ptr @bs_list_push(ptr %r28, i64 %r29)
  store ptr %r30, ptr %r6
  br label %f_s_3
if_e_6:
  br label %if_x_7
if_x_7:
  %r31 = load i64, ptr %r27
  %r33 = load ptr, ptr %r23
  %r34 = call i8 @bs_str_starts_with(ptr %r33, ptr @.str_17)
  %r35 = icmp ne i8 %r34, 0
  store i1 %r35, ptr %r32
  br i1 %r35, label %sc_rhs_8, label %sc_end_9
sc_rhs_8:
  %r36 = load i64, ptr %r7
  %r37 = icmp sgt i64 %r36, 0
  store i1 %r37, ptr %r32
  br label %sc_end_9
sc_end_9:
  %r38 = load i1, ptr %r32
  store i64 0, ptr %r39
  br i1 %r38, label %if_t_10, label %if_e_11
if_t_10:
  %r40 = load i64, ptr %r7
  %r41 = sub i64 %r40, 1
  store i64 %r41, ptr %r7
  store i64 0, ptr %r39
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r42 = load i64, ptr %r39
  store ptr @.str_2, ptr %r43
  store i64 0, ptr %r44
  br label %w_c_13
w_c_13:
  %r45 = load i64, ptr %r44
  %r46 = load i64, ptr %r7
  %r47 = icmp slt i64 %r45, %r46
  br i1 %r47, label %w_b_14, label %w_e_15
w_b_14:
  %r48 = load ptr, ptr %r43
  %r49 = call ptr @bs_str_concat(ptr %r48, ptr @.str_42)
  store ptr %r49, ptr %r43
  %r50 = load i64, ptr %r44
  %r51 = add i64 %r50, 1
  store i64 %r51, ptr %r44
  br label %w_c_13
w_e_15:
  %r52 = load ptr, ptr %r6
  %r53 = load ptr, ptr %r43
  %r54 = load ptr, ptr %r23
  %r55 = call ptr @bs_str_concat(ptr %r53, ptr %r54)
  call void @bs_inc_rc(ptr %r55)
  %r56 = ptrtoint ptr %r55 to i64
  %r57 = call ptr @bs_list_push(ptr %r52, i64 %r56)
  store ptr %r57, ptr %r6
  %r58 = load ptr, ptr %r23
  %r59 = call i64 @bs_fn_core_editor_bs_count_braces_delta(ptr %r58)
  store i64 %r59, ptr %r60
  %r61 = load ptr, ptr %r23
  %r62 = call i8 @bs_str_starts_with(ptr %r61, ptr @.str_17)
  %r63 = icmp ne i8 %r62, 0
  store i64 0, ptr %r64
  br i1 %r63, label %if_t_16, label %if_e_17
if_t_16:
  %r65 = load i64, ptr %r7
  %r66 = load i64, ptr %r60
  %r67 = add i64 %r65, %r66
  %r68 = add i64 %r67, 1
  store i64 %r68, ptr %r7
  store i64 0, ptr %r64
  br label %if_x_18
if_e_17:
  %r69 = load i64, ptr %r7
  %r70 = load i64, ptr %r60
  %r71 = add i64 %r69, %r70
  store i64 %r71, ptr %r7
  store i64 0, ptr %r64
  br label %if_x_18
if_x_18:
  %r72 = load i64, ptr %r64
  %r73 = load i64, ptr %r7
  %r74 = icmp slt i64 %r73, 0
  store i64 0, ptr %r75
  br i1 %r74, label %if_t_19, label %if_e_20
if_t_19:
  store i64 0, ptr %r7
  store i64 0, ptr %r75
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r76 = load i64, ptr %r75
  %r77 = load ptr, ptr %r23
  call void @bs_dec_rc(ptr %r77)
  br label %f_s_3
f_s_3:
  %r78 = add i64 %r16, 1
  store i64 %r78, ptr %r14
  br label %f_c_1
f_e_4:
  %r79 = load ptr, ptr %r6
  %r80 = call ptr @bs_list_join(ptr %r79, ptr @.str_7)
  %r81 = call ptr @bs_str_trim(ptr %r80)
  store ptr %r81, ptr %r82
  %r83 = load ptr, ptr %r82
  %r84 = call ptr @bs_str_concat(ptr %r83, ptr @.str_7)
  %r85 = load ptr, ptr %r82
  %r86 = icmp ne ptr %r85, %r84
  br i1 %r86, label %arc_d_22, label %arc_s_23
arc_d_22:
  call void @bs_dec_rc(ptr %r85)
  br label %arc_s_23
arc_s_23:
  %r87 = load ptr, ptr %r6
  %r88 = icmp ne ptr %r87, %r84
  br i1 %r88, label %arc_d_24, label %arc_s_25
arc_d_24:
  call void @bs_dec_rc(ptr %r87)
  br label %arc_s_25
arc_s_25:
  %r89 = load ptr, ptr %r4
  %r90 = icmp ne ptr %r89, %r84
  br i1 %r90, label %arc_d_26, label %arc_s_27
arc_d_26:
  call void @bs_dec_rc(ptr %r89)
  br label %arc_s_27
arc_s_27:
  ret ptr %r84

}

define ptr @bs_fn_core_editor_bs_scaffold_toml(ptr %arg_name) {
entry:
  %r1 = alloca ptr
  store ptr %arg_name, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_str_concat(ptr @.str_48, ptr %r2)
  %r4 = call ptr @bs_str_concat(ptr %r3, ptr @.str_49)
  ret ptr %r4

}

define ptr @bs_fn_core_editor_bs_scaffold_core_bs() {
entry:
  ret ptr @.str_50

}

define ptr @bs_fn_core_editor_bs_scaffold_main_bs() {
entry:
  ret ptr @.str_51

}

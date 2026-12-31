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
declare ptr @bs_fn_core_test_gen_bs_extract_verifies(ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_policy_ll(ptr)
declare ptr @bs_fn_core_editor_bs_format_bs_source(ptr)
declare ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr)
declare ptr @bs_fn_boundaries_main_bs_join_path(ptr, ptr)
declare ptr @bs_fn_core_parser_bs_parse_module_summary(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_compress(ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_core_bs()
declare ptr @bs_fn_core_graph_bs_render_module_map(ptr)
declare ptr @bs_fn_core_editor_bs_splice_rm(ptr, ptr)
declare ptr @bs_fn_core_lexer_bs_tokenize(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr)
declare i1 @bs_fn_core_editor_bs_src_contains_ident(ptr, ptr)
declare ptr @bs_fn_core_tokens_bs_keyword_kind(ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_toml(ptr)
declare ptr @bs_fn_core_check_bs_check_modules_incremental(ptr, ptr, ptr)
declare i64 @bs_main()
declare ptr @bs_fn_core_check_bs_check_modules(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_decompress(ptr)
declare ptr @bs_fn_core_editor_bs_materialize_map_file(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_runtime_decls()
declare ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr)
declare i1 @bs_fn_core_editor_bs_is_ident_byte(i64)
declare ptr @bs_fn_core_editor_bs_rename_in_source(ptr, ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr)
declare ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr)
declare ptr @bs_fn_core_editor_bs_auto_imports_for(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_main_bs()
declare ptr @bs_fn_core_graph_bs_render_project_map(ptr)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr, ptr, i1)
declare ptr @bs_fn_core_manifest_bs_parse_manifest(ptr)
declare ptr @bs_fn_core_editor_bs_impact_symbol_report(ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness_ex(ptr, ptr, ptr, ptr, i1)
declare ptr @bs_fn_core_editor_bs_parse_apply_ops(ptr)
declare ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr, ptr)
declare i64 @bs_fn_core_editor_bs_count_callers(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_mod_path_from_rel(ptr)
declare ptr @bs_fn_core_bsc_index_bs_search_index_bsc(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_extract_symbol_source(ptr, ptr)
declare i64 @bs_fn_core_lexer_bs_count_tokens(ptr)
declare ptr @bs_fn_core_editor_bs_show_symbol_report(ptr, ptr, ptr)
declare ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr, ptr)
declare i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr)
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_put(ptr, ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr)

@.str_1 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"Content-Length: \00" }, align 8
@.str_2 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"\0D\0A\0D\0A\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"pub fn \00" }, align 8
@.str_5 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"(\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"<\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"fn \00" }, align 8
@.str_8 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"pub type \00" }, align 8
@.str_9 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"type \00" }, align 8
@.str_10 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"pub enum \00" }, align 8
@.str_11 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"enum \00" }, align 8
@.str_12 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"pub trait \00" }, align 8
@.str_13 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"trait \00" }, align 8
@.str_14 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"export \22C\22 fn \00" }, align 8
@.str_15 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"extern \22C\22 fn \00" }, align 8
@.str_16 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c": \00" }, align 8
@.str_17 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c", \00" }, align 8
@.str_18 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"```brainstorm\0A\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c") -> \00" }, align 8
@.str_20 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"\0A```\0ADefined in `\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"`\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"  \00" }, align 8
@.str_23 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"```brainstorm\0Atype \00" }, align 8
@.str_25 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c" {\0A\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"\0A}\0A```\0ADefined in `\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"```brainstorm\0Aenum \00" }, align 8
@.str_28 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"  fn \00" }, align 8
@.str_29 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"```brainstorm\0Atrait \00" }, align 8
@.str_30 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"```brainstorm\0Aimpl \00" }, align 8
@.str_31 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" :: fn \00" }, align 8
@.str_32 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"{\22jsonrpc\22:\222.0\22,\22id\22:\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [186 x i8] } { i64 -1, i32 1, i32 185, [186 x i8] c",\22result\22:{\22capabilities\22:{\22textDocumentSync\22:1,\22hoverProvider\22:true,\22definitionProvider\22:true,\22documentSymbolProvider\22:true},\22serverInfo\22:{\22name\22:\22brainstorm-lsp\22,\22version\22:\220.1.10\22}}}\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c",\22result\22:null}\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [51 x i8] } { i64 -1, i32 1, i32 50, [51 x i8] c",\22result\22:{\22contents\22:{\22kind\22:\22markdown\22,\22value\22:\22\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"\22}}}\00" }, align 8
@.str_37 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"file:///\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c",\22result\22:{\22uri\22:\22\00" }, align 8
@.str_39 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c"\22,\22range\22:{\22start\22:{\22line\22:\00" }, align 8
@.str_40 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c",\22character\22:0},\22end\22:{\22line\22:\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c",\22character\22:\00" }, align 8
@.str_42 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"}}}}\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"{\22name\22:\22\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"\22,\22kind\22:23,\22range\22:{\22start\22:{\22line\22:\00" }, align 8
@.str_45 = private constant { i64, i32, i32, [52 x i8] } { i64 -1, i32 1, i32 51, [52 x i8] c",\22character\22:1}},\22selectionRange\22:{\22start\22:{\22line\22:\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c",\22character\22:1}}}\00" }, align 8
@.str_47 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"\22,\22kind\22:10,\22range\22:{\22start\22:{\22line\22:\00" }, align 8
@.str_48 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"\22,\22kind\22:11,\22range\22:{\22start\22:{\22line\22:\00" }, align 8
@.str_49 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"\22,\22kind\22:12,\22range\22:{\22start\22:{\22line\22:\00" }, align 8
@.str_50 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c",\00" }, align 8
@.str_51 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c",\22result\22:[\00" }, align 8
@.str_52 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"]}\00" }, align 8
@.str_53 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"::\00" }, align 8
@.str_54 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c":\00" }, align 8
@.str_55 = private constant { i64, i32, i32, [27 x i8] } { i64 -1, i32 1, i32 26, [27 x i8] c"{\22range\22:{\22start\22:{\22line\22:\00" }, align 8
@.str_56 = private constant { i64, i32, i32, [64 x i8] } { i64 -1, i32 1, i32 63, [64 x i8] c",\22character\22:1}},\22severity\22:1,\22source\22:\22brainstorm\22,\22message\22:\22\00" }, align 8
@.str_57 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"\22}\00" }, align 8
@.str_58 = private constant { i64, i32, i32, [78 x i8] } { i64 -1, i32 1, i32 77, [78 x i8] c"{\22jsonrpc\22:\222.0\22,\22method\22:\22textDocument/publishDiagnostics\22,\22params\22:{\22uri\22:\22\00" }, align 8
@.str_59 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"\22,\22diagnostics\22:[\00" }, align 8
@.str_60 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"]}}\00" }, align 8

define ptr @bs_fn_core_lsp_bs_lsp_frame(ptr %arg_body) {
entry:
  %r1 = alloca ptr
  store ptr %arg_body, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds i8, ptr %r2, i64 12
  %r4 = load i32, ptr %r3
  %r5 = zext i32 %r4 to i64
  %r6 = call ptr @bs_int_to_str(i64 %r5)
  %r7 = call ptr @bs_str_concat(ptr @.str_1, ptr %r6)
  %r8 = call ptr @bs_str_concat(ptr %r7, ptr @.str_2)
  %r9 = load ptr, ptr %r1
  %r10 = call ptr @bs_str_concat(ptr %r8, ptr %r9)
  ret ptr %r10

}

define internal i1 @bs_fn_core_lsp_bs_is_ident_b(i64 %arg_b) {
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

define ptr @bs_fn_core_lsp_bs_lsp_word_at(ptr %arg_src, i64 %arg_line0, i64 %arg_col0) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r6 = alloca ptr
  %r7 = alloca i1
  %r17 = alloca i64
  %r29 = alloca ptr
  %r34 = alloca i64
  %r37 = alloca i64
  %r45 = alloca i64
  %r49 = alloca i64
  %r55 = alloca i64
  %r57 = alloca i1
  %r58 = alloca i1
  %r80 = alloca i64
  %r93 = alloca i64
  %r101 = alloca i64
  %r102 = alloca i1
  %r118 = alloca i64
  %r119 = alloca i1
  store ptr %arg_src, ptr %r1
  store i64 %arg_line0, ptr %r2
  store i64 %arg_col0, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = call ptr @bs_str_lines(ptr %r4)
  store ptr %r5, ptr %r6
  %r8 = load i64, ptr %r2
  %r9 = icmp slt i64 %r8, 0
  store i1 %r9, ptr %r7
  br i1 %r9, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r10 = load i64, ptr %r2
  %r11 = load ptr, ptr %r6
  %r12 = getelementptr inbounds i8, ptr %r11, i64 12
  %r13 = load i32, ptr %r12
  %r14 = zext i32 %r13 to i64
  %r15 = icmp sge i64 %r10, %r14
  store i1 %r15, ptr %r7
  br label %sc_end_2
sc_end_2:
  %r16 = load i1, ptr %r7
  store i64 0, ptr %r17
  br i1 %r16, label %if_t_3, label %if_e_4
if_t_3:
  %r18 = load ptr, ptr %r6
  %r19 = icmp ne ptr %r18, @.str_3
  br i1 %r19, label %arc_d_6, label %arc_s_7
arc_d_6:
  call void @bs_dec_rc(ptr %r18)
  br label %arc_s_7
arc_s_7:
  ret ptr @.str_3
if_e_4:
  br label %if_x_5
if_x_5:
  %r20 = load i64, ptr %r17
  %r21 = inttoptr i64 %r20 to ptr
  %r22 = load ptr, ptr %r6
  %r23 = load i64, ptr %r2
  %r24 = getelementptr inbounds i8, ptr %r22, i64 24
  %r25 = load ptr, ptr %r24
  %r26 = getelementptr inbounds i64, ptr %r25, i64 %r23
  %r27 = load i64, ptr %r26
  %r28 = inttoptr i64 %r27 to ptr
  store ptr %r28, ptr %r29
  call void @bs_inc_rc(ptr %r28)
  %r30 = load ptr, ptr %r29
  %r31 = getelementptr inbounds i8, ptr %r30, i64 12
  %r32 = load i32, ptr %r31
  %r33 = zext i32 %r32 to i64
  store i64 %r33, ptr %r34
  %r35 = load i64, ptr %r34
  %r36 = icmp eq i64 %r35, 0
  store i64 0, ptr %r37
  br i1 %r36, label %if_t_8, label %if_e_9
if_t_8:
  %r38 = load ptr, ptr %r29
  %r39 = icmp ne ptr %r38, @.str_3
  br i1 %r39, label %arc_d_11, label %arc_s_12
arc_d_11:
  call void @bs_dec_rc(ptr %r38)
  br label %arc_s_12
arc_s_12:
  %r40 = load ptr, ptr %r6
  %r41 = icmp ne ptr %r40, @.str_3
  br i1 %r41, label %arc_d_13, label %arc_s_14
arc_d_13:
  call void @bs_dec_rc(ptr %r40)
  br label %arc_s_14
arc_s_14:
  ret ptr @.str_3
if_e_9:
  br label %if_x_10
if_x_10:
  %r42 = load i64, ptr %r37
  %r43 = inttoptr i64 %r42 to ptr
  %r44 = load i64, ptr %r3
  store i64 %r44, ptr %r45
  %r46 = load i64, ptr %r45
  %r47 = load i64, ptr %r34
  %r48 = icmp sge i64 %r46, %r47
  store i64 0, ptr %r49
  br i1 %r48, label %if_t_15, label %if_e_16
if_t_15:
  %r50 = load i64, ptr %r34
  %r51 = sub i64 %r50, 1
  store i64 %r51, ptr %r45
  store i64 0, ptr %r49
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r52 = load i64, ptr %r49
  %r53 = load i64, ptr %r45
  %r54 = icmp slt i64 %r53, 0
  store i64 0, ptr %r55
  br i1 %r54, label %if_t_18, label %if_e_19
if_t_18:
  store i64 0, ptr %r45
  store i64 0, ptr %r55
  br label %if_x_20
if_e_19:
  br label %if_x_20
if_x_20:
  %r56 = load i64, ptr %r55
  %r59 = load ptr, ptr %r29
  %r60 = load i64, ptr %r45
  %r61 = add i64 %r60, 16
  %r62 = getelementptr inbounds i8, ptr %r59, i64 %r61
  %r63 = load i8, ptr %r62
  %r64 = zext i8 %r63 to i64
  %r65 = call i1 @bs_fn_core_lsp_bs_is_ident_b(i64 %r64)
  %r67 = xor i1 %r65, true
  store i1 %r67, ptr %r58
  br i1 %r67, label %sc_rhs_21, label %sc_end_22
sc_rhs_21:
  %r68 = load i64, ptr %r45
  %r69 = icmp sgt i64 %r68, 0
  store i1 %r69, ptr %r58
  br label %sc_end_22
sc_end_22:
  %r70 = load i1, ptr %r58
  store i1 %r70, ptr %r57
  br i1 %r70, label %sc_rhs_23, label %sc_end_24
sc_rhs_23:
  %r71 = load ptr, ptr %r29
  %r72 = load i64, ptr %r45
  %r73 = sub i64 %r72, 1
  %r74 = add i64 %r73, 16
  %r75 = getelementptr inbounds i8, ptr %r71, i64 %r74
  %r76 = load i8, ptr %r75
  %r77 = zext i8 %r76 to i64
  %r78 = call i1 @bs_fn_core_lsp_bs_is_ident_b(i64 %r77)
  store i1 %r78, ptr %r57
  br label %sc_end_24
sc_end_24:
  %r79 = load i1, ptr %r57
  store i64 0, ptr %r80
  br i1 %r79, label %if_t_25, label %if_e_26
if_t_25:
  %r81 = load i64, ptr %r45
  %r82 = sub i64 %r81, 1
  store i64 %r82, ptr %r45
  store i64 0, ptr %r80
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r83 = load i64, ptr %r80
  %r84 = load ptr, ptr %r29
  %r85 = load i64, ptr %r45
  %r86 = add i64 %r85, 16
  %r87 = getelementptr inbounds i8, ptr %r84, i64 %r86
  %r88 = load i8, ptr %r87
  %r89 = zext i8 %r88 to i64
  %r90 = call i1 @bs_fn_core_lsp_bs_is_ident_b(i64 %r89)
  %r92 = xor i1 %r90, true
  store i64 0, ptr %r93
  br i1 %r92, label %if_t_28, label %if_e_29
if_t_28:
  %r94 = load ptr, ptr %r29
  %r95 = icmp ne ptr %r94, @.str_3
  br i1 %r95, label %arc_d_31, label %arc_s_32
arc_d_31:
  call void @bs_dec_rc(ptr %r94)
  br label %arc_s_32
arc_s_32:
  %r96 = load ptr, ptr %r6
  %r97 = icmp ne ptr %r96, @.str_3
  br i1 %r97, label %arc_d_33, label %arc_s_34
arc_d_33:
  call void @bs_dec_rc(ptr %r96)
  br label %arc_s_34
arc_s_34:
  ret ptr @.str_3
if_e_29:
  br label %if_x_30
if_x_30:
  %r98 = load i64, ptr %r93
  %r99 = inttoptr i64 %r98 to ptr
  %r100 = load i64, ptr %r45
  store i64 %r100, ptr %r101
  br label %w_c_35
w_c_35:
  %r103 = load i64, ptr %r101
  %r104 = icmp sgt i64 %r103, 0
  store i1 %r104, ptr %r102
  br i1 %r104, label %sc_rhs_38, label %sc_end_39
sc_rhs_38:
  %r105 = load ptr, ptr %r29
  %r106 = load i64, ptr %r101
  %r107 = sub i64 %r106, 1
  %r108 = add i64 %r107, 16
  %r109 = getelementptr inbounds i8, ptr %r105, i64 %r108
  %r110 = load i8, ptr %r109
  %r111 = zext i8 %r110 to i64
  %r112 = call i1 @bs_fn_core_lsp_bs_is_ident_b(i64 %r111)
  store i1 %r112, ptr %r102
  br label %sc_end_39
sc_end_39:
  %r113 = load i1, ptr %r102
  br i1 %r113, label %w_b_36, label %w_e_37
w_b_36:
  %r114 = load i64, ptr %r101
  %r115 = sub i64 %r114, 1
  store i64 %r115, ptr %r101
  br label %w_c_35
w_e_37:
  %r116 = load i64, ptr %r45
  %r117 = add i64 %r116, 1
  store i64 %r117, ptr %r118
  br label %w_c_40
w_c_40:
  %r120 = load i64, ptr %r118
  %r121 = load i64, ptr %r34
  %r122 = icmp slt i64 %r120, %r121
  store i1 %r122, ptr %r119
  br i1 %r122, label %sc_rhs_43, label %sc_end_44
sc_rhs_43:
  %r123 = load ptr, ptr %r29
  %r124 = load i64, ptr %r118
  %r125 = add i64 %r124, 16
  %r126 = getelementptr inbounds i8, ptr %r123, i64 %r125
  %r127 = load i8, ptr %r126
  %r128 = zext i8 %r127 to i64
  %r129 = call i1 @bs_fn_core_lsp_bs_is_ident_b(i64 %r128)
  store i1 %r129, ptr %r119
  br label %sc_end_44
sc_end_44:
  %r130 = load i1, ptr %r119
  br i1 %r130, label %w_b_41, label %w_e_42
w_b_41:
  %r131 = load i64, ptr %r118
  %r132 = add i64 %r131, 1
  store i64 %r132, ptr %r118
  br label %w_c_40
w_e_42:
  %r133 = load ptr, ptr %r29
  %r134 = load i64, ptr %r101
  %r135 = load i64, ptr %r118
  %r136 = call ptr @bs_str_slice(ptr %r133, i64 %r134, i64 %r135)
  %r137 = load ptr, ptr %r29
  %r138 = icmp ne ptr %r137, %r136
  br i1 %r138, label %arc_d_45, label %arc_s_46
arc_d_45:
  call void @bs_dec_rc(ptr %r137)
  br label %arc_s_46
arc_s_46:
  %r139 = load ptr, ptr %r6
  %r140 = icmp ne ptr %r139, %r136
  br i1 %r140, label %arc_d_47, label %arc_s_48
arc_d_47:
  call void @bs_dec_rc(ptr %r139)
  br label %arc_s_48
arc_s_48:
  ret ptr %r136

}

define i64 @bs_fn_core_lsp_bs_lsp_find_sym_line(ptr %arg_src, ptr %arg_sym) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r6 = alloca i64
  %r11 = alloca ptr
  %r12 = alloca i64
  %r27 = alloca ptr
  %r28 = alloca i1
  %r29 = alloca i1
  %r30 = alloca i1
  %r31 = alloca i1
  %r32 = alloca i1
  %r33 = alloca i1
  %r34 = alloca i1
  %r35 = alloca i1
  %r36 = alloca i1
  %r37 = alloca i1
  %r38 = alloca i1
  %r116 = alloca i64
  store ptr %arg_src, ptr %r1
  store ptr %arg_sym, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = call i8 @bs_str_eq(ptr %r3, ptr @.str_3)
  %r5 = icmp ne i8 %r4, 0
  store i64 0, ptr %r6
  br i1 %r5, label %if_t_1, label %if_e_2
if_t_1:
  %r7 = sub i64 0, 1
  ret i64 %r7
if_e_2:
  br label %if_x_3
if_x_3:
  %r8 = load i64, ptr %r6
  %r9 = load ptr, ptr %r1
  %r10 = call ptr @bs_str_lines(ptr %r9)
  store ptr %r10, ptr %r11
  store i64 0, ptr %r12
  br label %w_c_4
w_c_4:
  %r13 = load i64, ptr %r12
  %r14 = load ptr, ptr %r11
  %r15 = getelementptr inbounds i8, ptr %r14, i64 12
  %r16 = load i32, ptr %r15
  %r17 = zext i32 %r16 to i64
  %r18 = icmp slt i64 %r13, %r17
  br i1 %r18, label %w_b_5, label %w_e_6
w_b_5:
  %r19 = load ptr, ptr %r11
  %r20 = load i64, ptr %r12
  %r21 = getelementptr inbounds i8, ptr %r19, i64 24
  %r22 = load ptr, ptr %r21
  %r23 = getelementptr inbounds i64, ptr %r22, i64 %r20
  %r24 = load i64, ptr %r23
  %r25 = inttoptr i64 %r24 to ptr
  %r26 = call ptr @bs_str_trim(ptr %r25)
  store ptr %r26, ptr %r27
  %r39 = load ptr, ptr %r27
  %r40 = load ptr, ptr %r2
  %r41 = call ptr @bs_str_concat(ptr @.str_4, ptr %r40)
  %r42 = call ptr @bs_str_concat(ptr %r41, ptr @.str_5)
  %r43 = call i8 @bs_str_starts_with(ptr %r39, ptr %r42)
  %r44 = icmp ne i8 %r43, 0
  store i1 %r44, ptr %r38
  br i1 %r44, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r45 = load ptr, ptr %r27
  %r46 = load ptr, ptr %r2
  %r47 = call ptr @bs_str_concat(ptr @.str_4, ptr %r46)
  %r48 = call ptr @bs_str_concat(ptr %r47, ptr @.str_6)
  %r49 = call i8 @bs_str_starts_with(ptr %r45, ptr %r48)
  %r50 = icmp ne i8 %r49, 0
  store i1 %r50, ptr %r38
  br label %sc_end_8
sc_end_8:
  %r51 = load i1, ptr %r38
  store i1 %r51, ptr %r37
  br i1 %r51, label %sc_end_10, label %sc_rhs_9
sc_rhs_9:
  %r52 = load ptr, ptr %r27
  %r53 = load ptr, ptr %r2
  %r54 = call ptr @bs_str_concat(ptr @.str_7, ptr %r53)
  %r55 = call ptr @bs_str_concat(ptr %r54, ptr @.str_5)
  %r56 = call i8 @bs_str_starts_with(ptr %r52, ptr %r55)
  %r57 = icmp ne i8 %r56, 0
  store i1 %r57, ptr %r37
  br label %sc_end_10
sc_end_10:
  %r58 = load i1, ptr %r37
  store i1 %r58, ptr %r36
  br i1 %r58, label %sc_end_12, label %sc_rhs_11
sc_rhs_11:
  %r59 = load ptr, ptr %r27
  %r60 = load ptr, ptr %r2
  %r61 = call ptr @bs_str_concat(ptr @.str_7, ptr %r60)
  %r62 = call ptr @bs_str_concat(ptr %r61, ptr @.str_6)
  %r63 = call i8 @bs_str_starts_with(ptr %r59, ptr %r62)
  %r64 = icmp ne i8 %r63, 0
  store i1 %r64, ptr %r36
  br label %sc_end_12
sc_end_12:
  %r65 = load i1, ptr %r36
  store i1 %r65, ptr %r35
  br i1 %r65, label %sc_end_14, label %sc_rhs_13
sc_rhs_13:
  %r66 = load ptr, ptr %r27
  %r67 = load ptr, ptr %r2
  %r68 = call ptr @bs_str_concat(ptr @.str_8, ptr %r67)
  %r69 = call i8 @bs_str_starts_with(ptr %r66, ptr %r68)
  %r70 = icmp ne i8 %r69, 0
  store i1 %r70, ptr %r35
  br label %sc_end_14
sc_end_14:
  %r71 = load i1, ptr %r35
  store i1 %r71, ptr %r34
  br i1 %r71, label %sc_end_16, label %sc_rhs_15
sc_rhs_15:
  %r72 = load ptr, ptr %r27
  %r73 = load ptr, ptr %r2
  %r74 = call ptr @bs_str_concat(ptr @.str_9, ptr %r73)
  %r75 = call i8 @bs_str_starts_with(ptr %r72, ptr %r74)
  %r76 = icmp ne i8 %r75, 0
  store i1 %r76, ptr %r34
  br label %sc_end_16
sc_end_16:
  %r77 = load i1, ptr %r34
  store i1 %r77, ptr %r33
  br i1 %r77, label %sc_end_18, label %sc_rhs_17
sc_rhs_17:
  %r78 = load ptr, ptr %r27
  %r79 = load ptr, ptr %r2
  %r80 = call ptr @bs_str_concat(ptr @.str_10, ptr %r79)
  %r81 = call i8 @bs_str_starts_with(ptr %r78, ptr %r80)
  %r82 = icmp ne i8 %r81, 0
  store i1 %r82, ptr %r33
  br label %sc_end_18
sc_end_18:
  %r83 = load i1, ptr %r33
  store i1 %r83, ptr %r32
  br i1 %r83, label %sc_end_20, label %sc_rhs_19
sc_rhs_19:
  %r84 = load ptr, ptr %r27
  %r85 = load ptr, ptr %r2
  %r86 = call ptr @bs_str_concat(ptr @.str_11, ptr %r85)
  %r87 = call i8 @bs_str_starts_with(ptr %r84, ptr %r86)
  %r88 = icmp ne i8 %r87, 0
  store i1 %r88, ptr %r32
  br label %sc_end_20
sc_end_20:
  %r89 = load i1, ptr %r32
  store i1 %r89, ptr %r31
  br i1 %r89, label %sc_end_22, label %sc_rhs_21
sc_rhs_21:
  %r90 = load ptr, ptr %r27
  %r91 = load ptr, ptr %r2
  %r92 = call ptr @bs_str_concat(ptr @.str_12, ptr %r91)
  %r93 = call i8 @bs_str_starts_with(ptr %r90, ptr %r92)
  %r94 = icmp ne i8 %r93, 0
  store i1 %r94, ptr %r31
  br label %sc_end_22
sc_end_22:
  %r95 = load i1, ptr %r31
  store i1 %r95, ptr %r30
  br i1 %r95, label %sc_end_24, label %sc_rhs_23
sc_rhs_23:
  %r96 = load ptr, ptr %r27
  %r97 = load ptr, ptr %r2
  %r98 = call ptr @bs_str_concat(ptr @.str_13, ptr %r97)
  %r99 = call i8 @bs_str_starts_with(ptr %r96, ptr %r98)
  %r100 = icmp ne i8 %r99, 0
  store i1 %r100, ptr %r30
  br label %sc_end_24
sc_end_24:
  %r101 = load i1, ptr %r30
  store i1 %r101, ptr %r29
  br i1 %r101, label %sc_end_26, label %sc_rhs_25
sc_rhs_25:
  %r102 = load ptr, ptr %r27
  %r103 = load ptr, ptr %r2
  %r104 = call ptr @bs_str_concat(ptr @.str_14, ptr %r103)
  %r105 = call ptr @bs_str_concat(ptr %r104, ptr @.str_5)
  %r106 = call i8 @bs_str_starts_with(ptr %r102, ptr %r105)
  %r107 = icmp ne i8 %r106, 0
  store i1 %r107, ptr %r29
  br label %sc_end_26
sc_end_26:
  %r108 = load i1, ptr %r29
  store i1 %r108, ptr %r28
  br i1 %r108, label %sc_end_28, label %sc_rhs_27
sc_rhs_27:
  %r109 = load ptr, ptr %r27
  %r110 = load ptr, ptr %r2
  %r111 = call ptr @bs_str_concat(ptr @.str_15, ptr %r110)
  %r112 = call ptr @bs_str_concat(ptr %r111, ptr @.str_5)
  %r113 = call i8 @bs_str_starts_with(ptr %r109, ptr %r112)
  %r114 = icmp ne i8 %r113, 0
  store i1 %r114, ptr %r28
  br label %sc_end_28
sc_end_28:
  %r115 = load i1, ptr %r28
  store i64 0, ptr %r116
  br i1 %r115, label %if_t_29, label %if_e_30
if_t_29:
  %r117 = load i64, ptr %r12
  %r118 = load ptr, ptr %r27
  call void @bs_dec_rc(ptr %r118)
  %r119 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r119)
  ret i64 %r117
if_e_30:
  br label %if_x_31
if_x_31:
  %r120 = load i64, ptr %r116
  %r121 = load i64, ptr %r12
  %r122 = add i64 %r121, 1
  store i64 %r122, ptr %r12
  %r123 = load ptr, ptr %r27
  call void @bs_dec_rc(ptr %r123)
  br label %w_c_4
w_e_6:
  %r124 = sub i64 0, 1
  %r125 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r125)
  ret i64 %r124

}

define internal ptr @bs_fn_core_lsp_bs_fmt_params(ptr %arg_ps) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r10 = alloca i64
  %r11 = alloca ptr
  store ptr %arg_ps, ptr %r1
  %r2 = call ptr @bs_list_alloc(i64 0)
  store ptr %r2, ptr %r3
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
  %r17 = load ptr, ptr %r3
  %r18 = load ptr, ptr %r11
  %r19 = getelementptr inbounds i8, ptr %r18, i64 16
  %r20 = load ptr, ptr %r19
  %r21 = call ptr @bs_str_concat(ptr %r20, ptr @.str_16)
  %r22 = load ptr, ptr %r11
  %r23 = getelementptr inbounds i8, ptr %r22, i64 24
  %r24 = load ptr, ptr %r23
  %r25 = call ptr @bs_str_concat(ptr %r21, ptr %r24)
  call void @bs_inc_rc(ptr %r25)
  %r26 = ptrtoint ptr %r25 to i64
  %r27 = call ptr @bs_list_push(ptr %r17, i64 %r26)
  store ptr %r27, ptr %r3
  br label %f_s_3
f_s_3:
  %r28 = add i64 %r12, 1
  store i64 %r28, ptr %r10
  br label %f_c_1
f_e_4:
  %r29 = load ptr, ptr %r3
  %r30 = call ptr @bs_list_join(ptr %r29, ptr @.str_17)
  %r31 = load ptr, ptr %r3
  %r32 = icmp ne ptr %r31, %r30
  br i1 %r32, label %arc_d_5, label %arc_s_6
arc_d_5:
  call void @bs_dec_rc(ptr %r31)
  br label %arc_s_6
arc_s_6:
  ret ptr %r30

}

define ptr @bs_fn_core_lsp_bs_lsp_hover_text(ptr %arg_word, ptr %arg_mods) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r6 = alloca i64
  %r15 = alloca i64
  %r16 = alloca ptr
  %r30 = alloca i64
  %r31 = alloca ptr
  %r43 = alloca i64
  %r47 = alloca i64
  %r52 = alloca ptr
  %r57 = alloca ptr
  %r93 = alloca i64
  %r94 = alloca ptr
  %r106 = alloca i64
  %r108 = alloca ptr
  %r117 = alloca i64
  %r118 = alloca ptr
  %r139 = alloca ptr
  %r168 = alloca i64
  %r169 = alloca ptr
  %r181 = alloca i64
  %r183 = alloca ptr
  %r192 = alloca i64
  %r193 = alloca ptr
  %r209 = alloca ptr
  %r238 = alloca i64
  %r239 = alloca ptr
  %r251 = alloca i64
  %r253 = alloca ptr
  %r262 = alloca i64
  %r263 = alloca ptr
  %r273 = alloca ptr
  %r293 = alloca ptr
  %r322 = alloca i64
  %r323 = alloca ptr
  %r337 = alloca i64
  %r338 = alloca ptr
  %r350 = alloca i64
  %r355 = alloca ptr
  store ptr %arg_word, ptr %r1
  store ptr %arg_mods, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call i8 @bs_str_eq(ptr %r3, ptr @.str_3)
  %r5 = icmp ne i8 %r4, 0
  store i64 0, ptr %r6
  br i1 %r5, label %if_t_1, label %if_e_2
if_t_1:
  ret ptr @.str_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r7 = load i64, ptr %r6
  %r8 = inttoptr i64 %r7 to ptr
  %r9 = load ptr, ptr %r2
  %r10 = getelementptr inbounds i8, ptr %r9, i64 12
  %r11 = load i32, ptr %r10
  %r12 = zext i32 %r11 to i64
  %r13 = getelementptr inbounds i8, ptr %r9, i64 24
  %r14 = load ptr, ptr %r13
  store i64 0, ptr %r15
  br label %f_c_4
f_c_4:
  %r17 = load i64, ptr %r15
  %r18 = icmp slt i64 %r17, %r12
  br i1 %r18, label %f_b_5, label %f_e_7
f_b_5:
  %r19 = getelementptr inbounds i64, ptr %r14, i64 %r17
  %r20 = load i64, ptr %r19
  %r21 = inttoptr i64 %r20 to ptr
  store ptr %r21, ptr %r16
  %r22 = load ptr, ptr %r16
  %r23 = getelementptr inbounds i8, ptr %r22, i64 80
  %r24 = load ptr, ptr %r23
  %r25 = getelementptr inbounds i8, ptr %r24, i64 12
  %r26 = load i32, ptr %r25
  %r27 = zext i32 %r26 to i64
  %r28 = getelementptr inbounds i8, ptr %r24, i64 24
  %r29 = load ptr, ptr %r28
  store i64 0, ptr %r30
  br label %f_c_8
f_c_8:
  %r32 = load i64, ptr %r30
  %r33 = icmp slt i64 %r32, %r27
  br i1 %r33, label %f_b_9, label %f_e_11
f_b_9:
  %r34 = getelementptr inbounds i64, ptr %r29, i64 %r32
  %r35 = load i64, ptr %r34
  %r36 = inttoptr i64 %r35 to ptr
  store ptr %r36, ptr %r31
  %r37 = load ptr, ptr %r31
  %r38 = getelementptr inbounds i8, ptr %r37, i64 32
  %r39 = load ptr, ptr %r38
  %r40 = load ptr, ptr %r1
  %r41 = call i8 @bs_str_eq(ptr %r39, ptr %r40)
  %r42 = icmp ne i8 %r41, 0
  store i64 0, ptr %r43
  br i1 %r42, label %if_t_12, label %if_e_13
if_t_12:
  %r44 = load ptr, ptr %r31
  %r45 = getelementptr inbounds i8, ptr %r44, i64 16
  %r46 = load i1, ptr %r45
  store i64 0, ptr %r47
  br i1 %r46, label %if_t_15, label %if_e_16
if_t_15:
  %r48 = ptrtoint ptr @.str_4 to i64
  store i64 %r48, ptr %r47
  br label %if_x_17
if_e_16:
  %r49 = ptrtoint ptr @.str_7 to i64
  store i64 %r49, ptr %r47
  br label %if_x_17
if_x_17:
  %r50 = load i64, ptr %r47
  %r51 = inttoptr i64 %r50 to ptr
  store ptr %r51, ptr %r52
  call void @bs_inc_rc(ptr %r51)
  %r53 = load ptr, ptr %r31
  %r54 = getelementptr inbounds i8, ptr %r53, i64 48
  %r55 = load ptr, ptr %r54
  %r56 = call ptr @bs_fn_core_lsp_bs_fmt_params(ptr %r55)
  store ptr %r56, ptr %r57
  %r58 = load ptr, ptr %r52
  %r59 = call ptr @bs_str_concat(ptr @.str_18, ptr %r58)
  %r60 = load ptr, ptr %r31
  %r61 = getelementptr inbounds i8, ptr %r60, i64 32
  %r62 = load ptr, ptr %r61
  %r63 = call ptr @bs_str_concat(ptr %r59, ptr %r62)
  %r64 = call ptr @bs_str_concat(ptr %r63, ptr @.str_5)
  %r65 = load ptr, ptr %r57
  %r66 = call ptr @bs_str_concat(ptr %r64, ptr %r65)
  %r67 = call ptr @bs_str_concat(ptr %r66, ptr @.str_19)
  %r68 = load ptr, ptr %r31
  %r69 = getelementptr inbounds i8, ptr %r68, i64 56
  %r70 = load ptr, ptr %r69
  %r71 = call ptr @bs_str_concat(ptr %r67, ptr %r70)
  %r72 = call ptr @bs_str_concat(ptr %r71, ptr @.str_20)
  %r73 = load ptr, ptr %r16
  %r74 = getelementptr inbounds i8, ptr %r73, i64 16
  %r75 = load ptr, ptr %r74
  %r76 = call ptr @bs_str_concat(ptr %r72, ptr %r75)
  %r77 = call ptr @bs_str_concat(ptr %r76, ptr @.str_21)
  %r78 = load ptr, ptr %r57
  %r79 = icmp ne ptr %r78, %r77
  br i1 %r79, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r78)
  br label %arc_s_19
arc_s_19:
  %r80 = load ptr, ptr %r52
  %r81 = icmp ne ptr %r80, %r77
  br i1 %r81, label %arc_d_20, label %arc_s_21
arc_d_20:
  call void @bs_dec_rc(ptr %r80)
  br label %arc_s_21
arc_s_21:
  ret ptr %r77
if_e_13:
  br label %if_x_14
if_x_14:
  %r82 = load i64, ptr %r43
  %r83 = inttoptr i64 %r82 to ptr
  call void @bs_inc_rc(ptr %r83)
  br label %f_s_10
f_s_10:
  %r84 = add i64 %r32, 1
  store i64 %r84, ptr %r30
  br label %f_c_8
f_e_11:
  %r85 = load ptr, ptr %r16
  %r86 = getelementptr inbounds i8, ptr %r85, i64 48
  %r87 = load ptr, ptr %r86
  %r88 = getelementptr inbounds i8, ptr %r87, i64 12
  %r89 = load i32, ptr %r88
  %r90 = zext i32 %r89 to i64
  %r91 = getelementptr inbounds i8, ptr %r87, i64 24
  %r92 = load ptr, ptr %r91
  store i64 0, ptr %r93
  br label %f_c_22
f_c_22:
  %r95 = load i64, ptr %r93
  %r96 = icmp slt i64 %r95, %r90
  br i1 %r96, label %f_b_23, label %f_e_25
f_b_23:
  %r97 = getelementptr inbounds i64, ptr %r92, i64 %r95
  %r98 = load i64, ptr %r97
  %r99 = inttoptr i64 %r98 to ptr
  store ptr %r99, ptr %r94
  %r100 = load ptr, ptr %r94
  %r101 = getelementptr inbounds i8, ptr %r100, i64 24
  %r102 = load ptr, ptr %r101
  %r103 = load ptr, ptr %r1
  %r104 = call i8 @bs_str_eq(ptr %r102, ptr %r103)
  %r105 = icmp ne i8 %r104, 0
  store i64 0, ptr %r106
  br i1 %r105, label %if_t_26, label %if_e_27
if_t_26:
  %r107 = call ptr @bs_list_alloc(i64 0)
  store ptr %r107, ptr %r108
  %r109 = load ptr, ptr %r94
  %r110 = getelementptr inbounds i8, ptr %r109, i64 40
  %r111 = load ptr, ptr %r110
  %r112 = getelementptr inbounds i8, ptr %r111, i64 12
  %r113 = load i32, ptr %r112
  %r114 = zext i32 %r113 to i64
  %r115 = getelementptr inbounds i8, ptr %r111, i64 24
  %r116 = load ptr, ptr %r115
  store i64 0, ptr %r117
  br label %f_c_29
f_c_29:
  %r119 = load i64, ptr %r117
  %r120 = icmp slt i64 %r119, %r114
  br i1 %r120, label %f_b_30, label %f_e_32
f_b_30:
  %r121 = getelementptr inbounds i64, ptr %r116, i64 %r119
  %r122 = load i64, ptr %r121
  %r123 = inttoptr i64 %r122 to ptr
  store ptr %r123, ptr %r118
  %r124 = load ptr, ptr %r108
  %r125 = load ptr, ptr %r118
  %r126 = getelementptr inbounds i8, ptr %r125, i64 16
  %r127 = load ptr, ptr %r126
  %r128 = call ptr @bs_str_concat(ptr @.str_22, ptr %r127)
  %r129 = call ptr @bs_str_concat(ptr %r128, ptr @.str_16)
  %r130 = load ptr, ptr %r118
  %r131 = getelementptr inbounds i8, ptr %r130, i64 24
  %r132 = load ptr, ptr %r131
  %r133 = call ptr @bs_str_concat(ptr %r129, ptr %r132)
  call void @bs_inc_rc(ptr %r133)
  %r134 = ptrtoint ptr %r133 to i64
  %r135 = call ptr @bs_list_push(ptr %r124, i64 %r134)
  store ptr %r135, ptr %r108
  br label %f_s_31
f_s_31:
  %r136 = add i64 %r119, 1
  store i64 %r136, ptr %r117
  br label %f_c_29
f_e_32:
  %r137 = load ptr, ptr %r108
  %r138 = call ptr @bs_list_join(ptr %r137, ptr @.str_23)
  store ptr %r138, ptr %r139
  %r140 = load ptr, ptr %r94
  %r141 = getelementptr inbounds i8, ptr %r140, i64 24
  %r142 = load ptr, ptr %r141
  %r143 = call ptr @bs_str_concat(ptr @.str_24, ptr %r142)
  %r144 = call ptr @bs_str_concat(ptr %r143, ptr @.str_25)
  %r145 = load ptr, ptr %r139
  %r146 = call ptr @bs_str_concat(ptr %r144, ptr %r145)
  %r147 = call ptr @bs_str_concat(ptr %r146, ptr @.str_26)
  %r148 = load ptr, ptr %r16
  %r149 = getelementptr inbounds i8, ptr %r148, i64 16
  %r150 = load ptr, ptr %r149
  %r151 = call ptr @bs_str_concat(ptr %r147, ptr %r150)
  %r152 = call ptr @bs_str_concat(ptr %r151, ptr @.str_21)
  %r153 = load ptr, ptr %r139
  %r154 = icmp ne ptr %r153, %r152
  br i1 %r154, label %arc_d_33, label %arc_s_34
arc_d_33:
  call void @bs_dec_rc(ptr %r153)
  br label %arc_s_34
arc_s_34:
  %r155 = load ptr, ptr %r108
  %r156 = icmp ne ptr %r155, %r152
  br i1 %r156, label %arc_d_35, label %arc_s_36
arc_d_35:
  call void @bs_dec_rc(ptr %r155)
  br label %arc_s_36
arc_s_36:
  ret ptr %r152
if_e_27:
  br label %if_x_28
if_x_28:
  %r157 = load i64, ptr %r106
  %r158 = inttoptr i64 %r157 to ptr
  call void @bs_inc_rc(ptr %r158)
  br label %f_s_24
f_s_24:
  %r159 = add i64 %r95, 1
  store i64 %r159, ptr %r93
  br label %f_c_22
f_e_25:
  %r160 = load ptr, ptr %r16
  %r161 = getelementptr inbounds i8, ptr %r160, i64 56
  %r162 = load ptr, ptr %r161
  %r163 = getelementptr inbounds i8, ptr %r162, i64 12
  %r164 = load i32, ptr %r163
  %r165 = zext i32 %r164 to i64
  %r166 = getelementptr inbounds i8, ptr %r162, i64 24
  %r167 = load ptr, ptr %r166
  store i64 0, ptr %r168
  br label %f_c_37
f_c_37:
  %r170 = load i64, ptr %r168
  %r171 = icmp slt i64 %r170, %r165
  br i1 %r171, label %f_b_38, label %f_e_40
f_b_38:
  %r172 = getelementptr inbounds i64, ptr %r167, i64 %r170
  %r173 = load i64, ptr %r172
  %r174 = inttoptr i64 %r173 to ptr
  store ptr %r174, ptr %r169
  %r175 = load ptr, ptr %r169
  %r176 = getelementptr inbounds i8, ptr %r175, i64 24
  %r177 = load ptr, ptr %r176
  %r178 = load ptr, ptr %r1
  %r179 = call i8 @bs_str_eq(ptr %r177, ptr %r178)
  %r180 = icmp ne i8 %r179, 0
  store i64 0, ptr %r181
  br i1 %r180, label %if_t_41, label %if_e_42
if_t_41:
  %r182 = call ptr @bs_list_alloc(i64 0)
  store ptr %r182, ptr %r183
  %r184 = load ptr, ptr %r169
  %r185 = getelementptr inbounds i8, ptr %r184, i64 40
  %r186 = load ptr, ptr %r185
  %r187 = getelementptr inbounds i8, ptr %r186, i64 12
  %r188 = load i32, ptr %r187
  %r189 = zext i32 %r188 to i64
  %r190 = getelementptr inbounds i8, ptr %r186, i64 24
  %r191 = load ptr, ptr %r190
  store i64 0, ptr %r192
  br label %f_c_44
f_c_44:
  %r194 = load i64, ptr %r192
  %r195 = icmp slt i64 %r194, %r189
  br i1 %r195, label %f_b_45, label %f_e_47
f_b_45:
  %r196 = getelementptr inbounds i64, ptr %r191, i64 %r194
  %r197 = load i64, ptr %r196
  %r198 = inttoptr i64 %r197 to ptr
  store ptr %r198, ptr %r193
  %r199 = load ptr, ptr %r183
  %r200 = load ptr, ptr %r193
  %r201 = getelementptr inbounds i8, ptr %r200, i64 16
  %r202 = load ptr, ptr %r201
  %r203 = call ptr @bs_str_concat(ptr @.str_22, ptr %r202)
  call void @bs_inc_rc(ptr %r203)
  %r204 = ptrtoint ptr %r203 to i64
  %r205 = call ptr @bs_list_push(ptr %r199, i64 %r204)
  store ptr %r205, ptr %r183
  br label %f_s_46
f_s_46:
  %r206 = add i64 %r194, 1
  store i64 %r206, ptr %r192
  br label %f_c_44
f_e_47:
  %r207 = load ptr, ptr %r183
  %r208 = call ptr @bs_list_join(ptr %r207, ptr @.str_23)
  store ptr %r208, ptr %r209
  %r210 = load ptr, ptr %r169
  %r211 = getelementptr inbounds i8, ptr %r210, i64 24
  %r212 = load ptr, ptr %r211
  %r213 = call ptr @bs_str_concat(ptr @.str_27, ptr %r212)
  %r214 = call ptr @bs_str_concat(ptr %r213, ptr @.str_25)
  %r215 = load ptr, ptr %r209
  %r216 = call ptr @bs_str_concat(ptr %r214, ptr %r215)
  %r217 = call ptr @bs_str_concat(ptr %r216, ptr @.str_26)
  %r218 = load ptr, ptr %r16
  %r219 = getelementptr inbounds i8, ptr %r218, i64 16
  %r220 = load ptr, ptr %r219
  %r221 = call ptr @bs_str_concat(ptr %r217, ptr %r220)
  %r222 = call ptr @bs_str_concat(ptr %r221, ptr @.str_21)
  %r223 = load ptr, ptr %r209
  %r224 = icmp ne ptr %r223, %r222
  br i1 %r224, label %arc_d_48, label %arc_s_49
arc_d_48:
  call void @bs_dec_rc(ptr %r223)
  br label %arc_s_49
arc_s_49:
  %r225 = load ptr, ptr %r183
  %r226 = icmp ne ptr %r225, %r222
  br i1 %r226, label %arc_d_50, label %arc_s_51
arc_d_50:
  call void @bs_dec_rc(ptr %r225)
  br label %arc_s_51
arc_s_51:
  ret ptr %r222
if_e_42:
  br label %if_x_43
if_x_43:
  %r227 = load i64, ptr %r181
  %r228 = inttoptr i64 %r227 to ptr
  call void @bs_inc_rc(ptr %r228)
  br label %f_s_39
f_s_39:
  %r229 = add i64 %r170, 1
  store i64 %r229, ptr %r168
  br label %f_c_37
f_e_40:
  %r230 = load ptr, ptr %r16
  %r231 = getelementptr inbounds i8, ptr %r230, i64 64
  %r232 = load ptr, ptr %r231
  %r233 = getelementptr inbounds i8, ptr %r232, i64 12
  %r234 = load i32, ptr %r233
  %r235 = zext i32 %r234 to i64
  %r236 = getelementptr inbounds i8, ptr %r232, i64 24
  %r237 = load ptr, ptr %r236
  store i64 0, ptr %r238
  br label %f_c_52
f_c_52:
  %r240 = load i64, ptr %r238
  %r241 = icmp slt i64 %r240, %r235
  br i1 %r241, label %f_b_53, label %f_e_55
f_b_53:
  %r242 = getelementptr inbounds i64, ptr %r237, i64 %r240
  %r243 = load i64, ptr %r242
  %r244 = inttoptr i64 %r243 to ptr
  store ptr %r244, ptr %r239
  %r245 = load ptr, ptr %r239
  %r246 = getelementptr inbounds i8, ptr %r245, i64 24
  %r247 = load ptr, ptr %r246
  %r248 = load ptr, ptr %r1
  %r249 = call i8 @bs_str_eq(ptr %r247, ptr %r248)
  %r250 = icmp ne i8 %r249, 0
  store i64 0, ptr %r251
  br i1 %r250, label %if_t_56, label %if_e_57
if_t_56:
  %r252 = call ptr @bs_list_alloc(i64 0)
  store ptr %r252, ptr %r253
  %r254 = load ptr, ptr %r239
  %r255 = getelementptr inbounds i8, ptr %r254, i64 32
  %r256 = load ptr, ptr %r255
  %r257 = getelementptr inbounds i8, ptr %r256, i64 12
  %r258 = load i32, ptr %r257
  %r259 = zext i32 %r258 to i64
  %r260 = getelementptr inbounds i8, ptr %r256, i64 24
  %r261 = load ptr, ptr %r260
  store i64 0, ptr %r262
  br label %f_c_59
f_c_59:
  %r264 = load i64, ptr %r262
  %r265 = icmp slt i64 %r264, %r259
  br i1 %r265, label %f_b_60, label %f_e_62
f_b_60:
  %r266 = getelementptr inbounds i64, ptr %r261, i64 %r264
  %r267 = load i64, ptr %r266
  %r268 = inttoptr i64 %r267 to ptr
  store ptr %r268, ptr %r263
  %r269 = load ptr, ptr %r263
  %r270 = getelementptr inbounds i8, ptr %r269, i64 24
  %r271 = load ptr, ptr %r270
  %r272 = call ptr @bs_fn_core_lsp_bs_fmt_params(ptr %r271)
  store ptr %r272, ptr %r273
  %r274 = load ptr, ptr %r253
  %r275 = load ptr, ptr %r263
  %r276 = getelementptr inbounds i8, ptr %r275, i64 16
  %r277 = load ptr, ptr %r276
  %r278 = call ptr @bs_str_concat(ptr @.str_28, ptr %r277)
  %r279 = call ptr @bs_str_concat(ptr %r278, ptr @.str_5)
  %r280 = load ptr, ptr %r273
  %r281 = call ptr @bs_str_concat(ptr %r279, ptr %r280)
  %r282 = call ptr @bs_str_concat(ptr %r281, ptr @.str_19)
  %r283 = load ptr, ptr %r263
  %r284 = getelementptr inbounds i8, ptr %r283, i64 32
  %r285 = load ptr, ptr %r284
  %r286 = call ptr @bs_str_concat(ptr %r282, ptr %r285)
  call void @bs_inc_rc(ptr %r286)
  %r287 = ptrtoint ptr %r286 to i64
  %r288 = call ptr @bs_list_push(ptr %r274, i64 %r287)
  store ptr %r288, ptr %r253
  %r289 = load ptr, ptr %r273
  call void @bs_dec_rc(ptr %r289)
  br label %f_s_61
f_s_61:
  %r290 = add i64 %r264, 1
  store i64 %r290, ptr %r262
  br label %f_c_59
f_e_62:
  %r291 = load ptr, ptr %r253
  %r292 = call ptr @bs_list_join(ptr %r291, ptr @.str_23)
  store ptr %r292, ptr %r293
  %r294 = load ptr, ptr %r239
  %r295 = getelementptr inbounds i8, ptr %r294, i64 24
  %r296 = load ptr, ptr %r295
  %r297 = call ptr @bs_str_concat(ptr @.str_29, ptr %r296)
  %r298 = call ptr @bs_str_concat(ptr %r297, ptr @.str_25)
  %r299 = load ptr, ptr %r293
  %r300 = call ptr @bs_str_concat(ptr %r298, ptr %r299)
  %r301 = call ptr @bs_str_concat(ptr %r300, ptr @.str_26)
  %r302 = load ptr, ptr %r16
  %r303 = getelementptr inbounds i8, ptr %r302, i64 16
  %r304 = load ptr, ptr %r303
  %r305 = call ptr @bs_str_concat(ptr %r301, ptr %r304)
  %r306 = call ptr @bs_str_concat(ptr %r305, ptr @.str_21)
  %r307 = load ptr, ptr %r293
  %r308 = icmp ne ptr %r307, %r306
  br i1 %r308, label %arc_d_63, label %arc_s_64
arc_d_63:
  call void @bs_dec_rc(ptr %r307)
  br label %arc_s_64
arc_s_64:
  %r309 = load ptr, ptr %r253
  %r310 = icmp ne ptr %r309, %r306
  br i1 %r310, label %arc_d_65, label %arc_s_66
arc_d_65:
  call void @bs_dec_rc(ptr %r309)
  br label %arc_s_66
arc_s_66:
  ret ptr %r306
if_e_57:
  br label %if_x_58
if_x_58:
  %r311 = load i64, ptr %r251
  %r312 = inttoptr i64 %r311 to ptr
  call void @bs_inc_rc(ptr %r312)
  br label %f_s_54
f_s_54:
  %r313 = add i64 %r240, 1
  store i64 %r313, ptr %r238
  br label %f_c_52
f_e_55:
  %r314 = load ptr, ptr %r16
  %r315 = getelementptr inbounds i8, ptr %r314, i64 72
  %r316 = load ptr, ptr %r315
  %r317 = getelementptr inbounds i8, ptr %r316, i64 12
  %r318 = load i32, ptr %r317
  %r319 = zext i32 %r318 to i64
  %r320 = getelementptr inbounds i8, ptr %r316, i64 24
  %r321 = load ptr, ptr %r320
  store i64 0, ptr %r322
  br label %f_c_67
f_c_67:
  %r324 = load i64, ptr %r322
  %r325 = icmp slt i64 %r324, %r319
  br i1 %r325, label %f_b_68, label %f_e_70
f_b_68:
  %r326 = getelementptr inbounds i64, ptr %r321, i64 %r324
  %r327 = load i64, ptr %r326
  %r328 = inttoptr i64 %r327 to ptr
  store ptr %r328, ptr %r323
  %r329 = load ptr, ptr %r323
  %r330 = getelementptr inbounds i8, ptr %r329, i64 32
  %r331 = load ptr, ptr %r330
  %r332 = getelementptr inbounds i8, ptr %r331, i64 12
  %r333 = load i32, ptr %r332
  %r334 = zext i32 %r333 to i64
  %r335 = getelementptr inbounds i8, ptr %r331, i64 24
  %r336 = load ptr, ptr %r335
  store i64 0, ptr %r337
  br label %f_c_71
f_c_71:
  %r339 = load i64, ptr %r337
  %r340 = icmp slt i64 %r339, %r334
  br i1 %r340, label %f_b_72, label %f_e_74
f_b_72:
  %r341 = getelementptr inbounds i64, ptr %r336, i64 %r339
  %r342 = load i64, ptr %r341
  %r343 = inttoptr i64 %r342 to ptr
  store ptr %r343, ptr %r338
  %r344 = load ptr, ptr %r338
  %r345 = getelementptr inbounds i8, ptr %r344, i64 32
  %r346 = load ptr, ptr %r345
  %r347 = load ptr, ptr %r1
  %r348 = call i8 @bs_str_eq(ptr %r346, ptr %r347)
  %r349 = icmp ne i8 %r348, 0
  store i64 0, ptr %r350
  br i1 %r349, label %if_t_75, label %if_e_76
if_t_75:
  %r351 = load ptr, ptr %r338
  %r352 = getelementptr inbounds i8, ptr %r351, i64 48
  %r353 = load ptr, ptr %r352
  %r354 = call ptr @bs_fn_core_lsp_bs_fmt_params(ptr %r353)
  store ptr %r354, ptr %r355
  %r356 = load ptr, ptr %r323
  %r357 = getelementptr inbounds i8, ptr %r356, i64 24
  %r358 = load ptr, ptr %r357
  %r359 = call ptr @bs_str_concat(ptr @.str_30, ptr %r358)
  %r360 = call ptr @bs_str_concat(ptr %r359, ptr @.str_31)
  %r361 = load ptr, ptr %r338
  %r362 = getelementptr inbounds i8, ptr %r361, i64 32
  %r363 = load ptr, ptr %r362
  %r364 = call ptr @bs_str_concat(ptr %r360, ptr %r363)
  %r365 = call ptr @bs_str_concat(ptr %r364, ptr @.str_5)
  %r366 = load ptr, ptr %r355
  %r367 = call ptr @bs_str_concat(ptr %r365, ptr %r366)
  %r368 = call ptr @bs_str_concat(ptr %r367, ptr @.str_19)
  %r369 = load ptr, ptr %r338
  %r370 = getelementptr inbounds i8, ptr %r369, i64 56
  %r371 = load ptr, ptr %r370
  %r372 = call ptr @bs_str_concat(ptr %r368, ptr %r371)
  %r373 = call ptr @bs_str_concat(ptr %r372, ptr @.str_20)
  %r374 = load ptr, ptr %r16
  %r375 = getelementptr inbounds i8, ptr %r374, i64 16
  %r376 = load ptr, ptr %r375
  %r377 = call ptr @bs_str_concat(ptr %r373, ptr %r376)
  %r378 = call ptr @bs_str_concat(ptr %r377, ptr @.str_21)
  %r379 = load ptr, ptr %r355
  %r380 = icmp ne ptr %r379, %r378
  br i1 %r380, label %arc_d_78, label %arc_s_79
arc_d_78:
  call void @bs_dec_rc(ptr %r379)
  br label %arc_s_79
arc_s_79:
  ret ptr %r378
if_e_76:
  br label %if_x_77
if_x_77:
  %r381 = load i64, ptr %r350
  %r382 = inttoptr i64 %r381 to ptr
  call void @bs_inc_rc(ptr %r382)
  br label %f_s_73
f_s_73:
  %r383 = add i64 %r339, 1
  store i64 %r383, ptr %r337
  br label %f_c_71
f_e_74:
  br label %f_s_69
f_s_69:
  %r384 = add i64 %r324, 1
  store i64 %r384, ptr %r322
  br label %f_c_67
f_e_70:
  br label %f_s_6
f_s_6:
  %r385 = add i64 %r17, 1
  store i64 %r385, ptr %r15
  br label %f_c_4
f_e_7:
  ret ptr @.str_3

}

define ptr @bs_fn_core_lsp_bs_lsp_initialize_resp(ptr %arg_id_raw) {
entry:
  %r1 = alloca ptr
  store ptr %arg_id_raw, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_str_concat(ptr @.str_32, ptr %r2)
  %r4 = call ptr @bs_str_concat(ptr %r3, ptr @.str_33)
  ret ptr %r4

}

define ptr @bs_fn_core_lsp_bs_lsp_hover_resp(ptr %arg_id_raw, ptr %arg_word, ptr %arg_mods) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r7 = alloca ptr
  %r11 = alloca i64
  %r21 = alloca ptr
  store ptr %arg_id_raw, ptr %r1
  store ptr %arg_word, ptr %r2
  store ptr %arg_mods, ptr %r3
  %r4 = load ptr, ptr %r2
  %r5 = load ptr, ptr %r3
  %r6 = call ptr @bs_fn_core_lsp_bs_lsp_hover_text(ptr %r4, ptr %r5)
  store ptr %r6, ptr %r7
  %r8 = load ptr, ptr %r7
  %r9 = call i8 @bs_str_eq(ptr %r8, ptr @.str_3)
  %r10 = icmp ne i8 %r9, 0
  store i64 0, ptr %r11
  br i1 %r10, label %if_t_1, label %if_e_2
if_t_1:
  %r12 = load ptr, ptr %r1
  %r13 = call ptr @bs_str_concat(ptr @.str_32, ptr %r12)
  %r14 = call ptr @bs_str_concat(ptr %r13, ptr @.str_34)
  %r15 = load ptr, ptr %r7
  %r16 = icmp ne ptr %r15, %r14
  br i1 %r16, label %arc_d_4, label %arc_s_5
arc_d_4:
  call void @bs_dec_rc(ptr %r15)
  br label %arc_s_5
arc_s_5:
  ret ptr %r14
if_e_2:
  br label %if_x_3
if_x_3:
  %r17 = load i64, ptr %r11
  %r18 = inttoptr i64 %r17 to ptr
  %r19 = load ptr, ptr %r7
  %r20 = call ptr @bs_json_escape(ptr %r19)
  store ptr %r20, ptr %r21
  %r22 = load ptr, ptr %r1
  %r23 = call ptr @bs_str_concat(ptr @.str_32, ptr %r22)
  %r24 = call ptr @bs_str_concat(ptr %r23, ptr @.str_35)
  %r25 = load ptr, ptr %r21
  %r26 = call ptr @bs_str_concat(ptr %r24, ptr %r25)
  %r27 = call ptr @bs_str_concat(ptr %r26, ptr @.str_36)
  %r28 = load ptr, ptr %r21
  %r29 = icmp ne ptr %r28, %r27
  br i1 %r29, label %arc_d_6, label %arc_s_7
arc_d_6:
  call void @bs_dec_rc(ptr %r28)
  br label %arc_s_7
arc_s_7:
  %r30 = load ptr, ptr %r7
  %r31 = icmp ne ptr %r30, %r27
  br i1 %r31, label %arc_d_8, label %arc_s_9
arc_d_8:
  call void @bs_dec_rc(ptr %r30)
  br label %arc_s_9
arc_s_9:
  ret ptr %r27

}

define ptr @bs_fn_core_lsp_bs_lsp_definition_resp(ptr %arg_id_raw, ptr %arg_word, ptr %arg_uri_by_rel, ptr %arg_src_by_rel) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca i64
  %r21 = alloca i64
  %r22 = alloca ptr
  %r34 = alloca ptr
  %r39 = alloca ptr
  %r43 = alloca i64
  %r46 = alloca i64
  %r53 = alloca ptr
  %r60 = alloca ptr
  %r63 = alloca ptr
  store ptr %arg_id_raw, ptr %r1
  store ptr %arg_word, ptr %r2
  store ptr %arg_uri_by_rel, ptr %r3
  store ptr %arg_src_by_rel, ptr %r4
  %r5 = load ptr, ptr %r2
  %r6 = call i8 @bs_str_eq(ptr %r5, ptr @.str_3)
  %r7 = icmp ne i8 %r6, 0
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  %r9 = load ptr, ptr %r1
  %r10 = call ptr @bs_str_concat(ptr @.str_32, ptr %r9)
  %r11 = call ptr @bs_str_concat(ptr %r10, ptr @.str_34)
  ret ptr %r11
if_e_2:
  br label %if_x_3
if_x_3:
  %r12 = load i64, ptr %r8
  %r13 = inttoptr i64 %r12 to ptr
  %r14 = load ptr, ptr %r4
  %r15 = call ptr @bs_map_keys(ptr %r14)
  %r16 = getelementptr inbounds i8, ptr %r15, i64 12
  %r17 = load i32, ptr %r16
  %r18 = zext i32 %r17 to i64
  %r19 = getelementptr inbounds i8, ptr %r15, i64 24
  %r20 = load ptr, ptr %r19
  store i64 0, ptr %r21
  br label %f_c_4
f_c_4:
  %r23 = load i64, ptr %r21
  %r24 = icmp slt i64 %r23, %r18
  br i1 %r24, label %f_b_5, label %f_e_7
f_b_5:
  %r25 = getelementptr inbounds i64, ptr %r20, i64 %r23
  %r26 = load i64, ptr %r25
  %r27 = inttoptr i64 %r26 to ptr
  store ptr %r27, ptr %r22
  %r28 = load ptr, ptr %r4
  %r29 = load ptr, ptr %r22
  %r30 = call ptr @bs_map_get(ptr %r28, ptr %r29)
  %r31 = getelementptr inbounds i8, ptr %r30, i64 16
  %r32 = load i64, ptr %r31
  %r33 = icmp eq i64 %r32, 0
  br i1 %r33, label %coal_fb_8, label %coal_ok_9
coal_fb_8:
  store ptr @.str_3, ptr %r34
  br label %coal_end_10
coal_ok_9:
  %r35 = getelementptr inbounds i8, ptr %r30, i64 24
  %r36 = load i64, ptr %r35
  %r37 = inttoptr i64 %r36 to ptr
  store ptr %r37, ptr %r34
  br label %coal_end_10
coal_end_10:
  %r38 = load ptr, ptr %r34
  store ptr %r38, ptr %r39
  call void @bs_inc_rc(ptr %r38)
  %r40 = load ptr, ptr %r39
  %r41 = load ptr, ptr %r2
  %r42 = call i64 @bs_fn_core_lsp_bs_lsp_find_sym_line(ptr %r40, ptr %r41)
  store i64 %r42, ptr %r43
  %r44 = load i64, ptr %r43
  %r45 = icmp sge i64 %r44, 0
  store i64 0, ptr %r46
  br i1 %r45, label %if_t_11, label %if_e_12
if_t_11:
  %r47 = load ptr, ptr %r3
  %r48 = load ptr, ptr %r22
  %r49 = call ptr @bs_map_get(ptr %r47, ptr %r48)
  %r50 = getelementptr inbounds i8, ptr %r49, i64 16
  %r51 = load i64, ptr %r50
  %r52 = icmp eq i64 %r51, 0
  br i1 %r52, label %coal_fb_14, label %coal_ok_15
coal_fb_14:
  %r54 = load ptr, ptr %r22
  %r55 = call ptr @bs_str_concat(ptr @.str_37, ptr %r54)
  store ptr %r55, ptr %r53
  br label %coal_end_16
coal_ok_15:
  %r56 = getelementptr inbounds i8, ptr %r49, i64 24
  %r57 = load i64, ptr %r56
  %r58 = inttoptr i64 %r57 to ptr
  store ptr %r58, ptr %r53
  br label %coal_end_16
coal_end_16:
  %r59 = load ptr, ptr %r53
  store ptr %r59, ptr %r60
  call void @bs_inc_rc(ptr %r59)
  %r61 = load ptr, ptr %r60
  %r62 = call ptr @bs_json_escape(ptr %r61)
  store ptr %r62, ptr %r63
  %r64 = load ptr, ptr %r1
  %r65 = call ptr @bs_str_concat(ptr @.str_32, ptr %r64)
  %r66 = call ptr @bs_str_concat(ptr %r65, ptr @.str_38)
  %r67 = load ptr, ptr %r63
  %r68 = call ptr @bs_str_concat(ptr %r66, ptr %r67)
  %r69 = call ptr @bs_str_concat(ptr %r68, ptr @.str_39)
  %r70 = load i64, ptr %r43
  %r71 = call ptr @bs_int_to_str(i64 %r70)
  %r72 = call ptr @bs_str_concat(ptr %r69, ptr %r71)
  %r73 = call ptr @bs_str_concat(ptr %r72, ptr @.str_40)
  %r74 = load i64, ptr %r43
  %r75 = call ptr @bs_int_to_str(i64 %r74)
  %r76 = call ptr @bs_str_concat(ptr %r73, ptr %r75)
  %r77 = call ptr @bs_str_concat(ptr %r76, ptr @.str_41)
  %r78 = load ptr, ptr %r2
  %r79 = getelementptr inbounds i8, ptr %r78, i64 12
  %r80 = load i32, ptr %r79
  %r81 = zext i32 %r80 to i64
  %r82 = call ptr @bs_int_to_str(i64 %r81)
  %r83 = call ptr @bs_str_concat(ptr %r77, ptr %r82)
  %r84 = call ptr @bs_str_concat(ptr %r83, ptr @.str_42)
  %r85 = load ptr, ptr %r63
  %r86 = icmp ne ptr %r85, %r84
  br i1 %r86, label %arc_d_17, label %arc_s_18
arc_d_17:
  call void @bs_dec_rc(ptr %r85)
  br label %arc_s_18
arc_s_18:
  %r87 = load ptr, ptr %r60
  %r88 = icmp ne ptr %r87, %r84
  br i1 %r88, label %arc_d_19, label %arc_s_20
arc_d_19:
  call void @bs_dec_rc(ptr %r87)
  br label %arc_s_20
arc_s_20:
  %r89 = load ptr, ptr %r39
  %r90 = icmp ne ptr %r89, %r84
  br i1 %r90, label %arc_d_21, label %arc_s_22
arc_d_21:
  call void @bs_dec_rc(ptr %r89)
  br label %arc_s_22
arc_s_22:
  ret ptr %r84
if_e_12:
  br label %if_x_13
if_x_13:
  %r91 = load i64, ptr %r46
  %r92 = inttoptr i64 %r91 to ptr
  call void @bs_inc_rc(ptr %r92)
  %r93 = load ptr, ptr %r39
  %r94 = icmp ne ptr %r93, %r92
  br i1 %r94, label %arc_d_23, label %arc_s_24
arc_d_23:
  call void @bs_dec_rc(ptr %r93)
  br label %arc_s_24
arc_s_24:
  br label %f_s_6
f_s_6:
  %r95 = add i64 %r23, 1
  store i64 %r95, ptr %r21
  br label %f_c_4
f_e_7:
  %r96 = load ptr, ptr %r1
  %r97 = call ptr @bs_str_concat(ptr @.str_32, ptr %r96)
  %r98 = call ptr @bs_str_concat(ptr %r97, ptr @.str_34)
  ret ptr %r98

}

define ptr @bs_fn_core_lsp_bs_lsp_document_symbols_resp(ptr %arg_id_raw, ptr %arg_m, ptr %arg_src) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r5 = alloca ptr
  %r14 = alloca i64
  %r15 = alloca ptr
  %r26 = alloca i64
  %r29 = alloca i64
  %r32 = alloca i64
  %r37 = alloca ptr
  %r70 = alloca i64
  %r71 = alloca ptr
  %r82 = alloca i64
  %r85 = alloca i64
  %r88 = alloca i64
  %r93 = alloca ptr
  %r126 = alloca i64
  %r127 = alloca ptr
  %r138 = alloca i64
  %r141 = alloca i64
  %r144 = alloca i64
  %r149 = alloca ptr
  %r182 = alloca i64
  %r183 = alloca ptr
  %r194 = alloca i64
  %r197 = alloca i64
  %r200 = alloca i64
  %r205 = alloca ptr
  %r232 = alloca ptr
  store ptr %arg_id_raw, ptr %r1
  store ptr %arg_m, ptr %r2
  store ptr %arg_src, ptr %r3
  %r4 = call ptr @bs_list_alloc(i64 0)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = getelementptr inbounds i8, ptr %r6, i64 48
  %r8 = load ptr, ptr %r7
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
  %r21 = load ptr, ptr %r3
  %r22 = load ptr, ptr %r15
  %r23 = getelementptr inbounds i8, ptr %r22, i64 24
  %r24 = load ptr, ptr %r23
  %r25 = call i64 @bs_fn_core_lsp_bs_lsp_find_sym_line(ptr %r21, ptr %r24)
  store i64 %r25, ptr %r26
  %r27 = load i64, ptr %r26
  %r28 = icmp sge i64 %r27, 0
  store i64 0, ptr %r29
  br i1 %r28, label %if_t_5, label %if_e_6
if_t_5:
  %r30 = load i64, ptr %r26
  store i64 %r30, ptr %r29
  br label %if_x_7
if_e_6:
  store i64 0, ptr %r29
  br label %if_x_7
if_x_7:
  %r31 = load i64, ptr %r29
  store i64 %r31, ptr %r32
  %r33 = load ptr, ptr %r15
  %r34 = getelementptr inbounds i8, ptr %r33, i64 24
  %r35 = load ptr, ptr %r34
  %r36 = call ptr @bs_json_escape(ptr %r35)
  store ptr %r36, ptr %r37
  %r38 = load ptr, ptr %r5
  %r39 = load ptr, ptr %r37
  %r40 = call ptr @bs_str_concat(ptr @.str_43, ptr %r39)
  %r41 = call ptr @bs_str_concat(ptr %r40, ptr @.str_44)
  %r42 = load i64, ptr %r32
  %r43 = call ptr @bs_int_to_str(i64 %r42)
  %r44 = call ptr @bs_str_concat(ptr %r41, ptr %r43)
  %r45 = call ptr @bs_str_concat(ptr %r44, ptr @.str_40)
  %r46 = load i64, ptr %r32
  %r47 = call ptr @bs_int_to_str(i64 %r46)
  %r48 = call ptr @bs_str_concat(ptr %r45, ptr %r47)
  %r49 = call ptr @bs_str_concat(ptr %r48, ptr @.str_45)
  %r50 = load i64, ptr %r32
  %r51 = call ptr @bs_int_to_str(i64 %r50)
  %r52 = call ptr @bs_str_concat(ptr %r49, ptr %r51)
  %r53 = call ptr @bs_str_concat(ptr %r52, ptr @.str_40)
  %r54 = load i64, ptr %r32
  %r55 = call ptr @bs_int_to_str(i64 %r54)
  %r56 = call ptr @bs_str_concat(ptr %r53, ptr %r55)
  %r57 = call ptr @bs_str_concat(ptr %r56, ptr @.str_46)
  call void @bs_inc_rc(ptr %r57)
  %r58 = ptrtoint ptr %r57 to i64
  %r59 = call ptr @bs_list_push(ptr %r38, i64 %r58)
  store ptr %r59, ptr %r5
  %r60 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r60)
  br label %f_s_3
f_s_3:
  %r61 = add i64 %r16, 1
  store i64 %r61, ptr %r14
  br label %f_c_1
f_e_4:
  %r62 = load ptr, ptr %r2
  %r63 = getelementptr inbounds i8, ptr %r62, i64 56
  %r64 = load ptr, ptr %r63
  %r65 = getelementptr inbounds i8, ptr %r64, i64 12
  %r66 = load i32, ptr %r65
  %r67 = zext i32 %r66 to i64
  %r68 = getelementptr inbounds i8, ptr %r64, i64 24
  %r69 = load ptr, ptr %r68
  store i64 0, ptr %r70
  br label %f_c_8
f_c_8:
  %r72 = load i64, ptr %r70
  %r73 = icmp slt i64 %r72, %r67
  br i1 %r73, label %f_b_9, label %f_e_11
f_b_9:
  %r74 = getelementptr inbounds i64, ptr %r69, i64 %r72
  %r75 = load i64, ptr %r74
  %r76 = inttoptr i64 %r75 to ptr
  store ptr %r76, ptr %r71
  %r77 = load ptr, ptr %r3
  %r78 = load ptr, ptr %r71
  %r79 = getelementptr inbounds i8, ptr %r78, i64 24
  %r80 = load ptr, ptr %r79
  %r81 = call i64 @bs_fn_core_lsp_bs_lsp_find_sym_line(ptr %r77, ptr %r80)
  store i64 %r81, ptr %r82
  %r83 = load i64, ptr %r82
  %r84 = icmp sge i64 %r83, 0
  store i64 0, ptr %r85
  br i1 %r84, label %if_t_12, label %if_e_13
if_t_12:
  %r86 = load i64, ptr %r82
  store i64 %r86, ptr %r85
  br label %if_x_14
if_e_13:
  store i64 0, ptr %r85
  br label %if_x_14
if_x_14:
  %r87 = load i64, ptr %r85
  store i64 %r87, ptr %r88
  %r89 = load ptr, ptr %r71
  %r90 = getelementptr inbounds i8, ptr %r89, i64 24
  %r91 = load ptr, ptr %r90
  %r92 = call ptr @bs_json_escape(ptr %r91)
  store ptr %r92, ptr %r93
  %r94 = load ptr, ptr %r5
  %r95 = load ptr, ptr %r93
  %r96 = call ptr @bs_str_concat(ptr @.str_43, ptr %r95)
  %r97 = call ptr @bs_str_concat(ptr %r96, ptr @.str_47)
  %r98 = load i64, ptr %r88
  %r99 = call ptr @bs_int_to_str(i64 %r98)
  %r100 = call ptr @bs_str_concat(ptr %r97, ptr %r99)
  %r101 = call ptr @bs_str_concat(ptr %r100, ptr @.str_40)
  %r102 = load i64, ptr %r88
  %r103 = call ptr @bs_int_to_str(i64 %r102)
  %r104 = call ptr @bs_str_concat(ptr %r101, ptr %r103)
  %r105 = call ptr @bs_str_concat(ptr %r104, ptr @.str_45)
  %r106 = load i64, ptr %r88
  %r107 = call ptr @bs_int_to_str(i64 %r106)
  %r108 = call ptr @bs_str_concat(ptr %r105, ptr %r107)
  %r109 = call ptr @bs_str_concat(ptr %r108, ptr @.str_40)
  %r110 = load i64, ptr %r88
  %r111 = call ptr @bs_int_to_str(i64 %r110)
  %r112 = call ptr @bs_str_concat(ptr %r109, ptr %r111)
  %r113 = call ptr @bs_str_concat(ptr %r112, ptr @.str_46)
  call void @bs_inc_rc(ptr %r113)
  %r114 = ptrtoint ptr %r113 to i64
  %r115 = call ptr @bs_list_push(ptr %r94, i64 %r114)
  store ptr %r115, ptr %r5
  %r116 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r116)
  br label %f_s_10
f_s_10:
  %r117 = add i64 %r72, 1
  store i64 %r117, ptr %r70
  br label %f_c_8
f_e_11:
  %r118 = load ptr, ptr %r2
  %r119 = getelementptr inbounds i8, ptr %r118, i64 64
  %r120 = load ptr, ptr %r119
  %r121 = getelementptr inbounds i8, ptr %r120, i64 12
  %r122 = load i32, ptr %r121
  %r123 = zext i32 %r122 to i64
  %r124 = getelementptr inbounds i8, ptr %r120, i64 24
  %r125 = load ptr, ptr %r124
  store i64 0, ptr %r126
  br label %f_c_15
f_c_15:
  %r128 = load i64, ptr %r126
  %r129 = icmp slt i64 %r128, %r123
  br i1 %r129, label %f_b_16, label %f_e_18
f_b_16:
  %r130 = getelementptr inbounds i64, ptr %r125, i64 %r128
  %r131 = load i64, ptr %r130
  %r132 = inttoptr i64 %r131 to ptr
  store ptr %r132, ptr %r127
  %r133 = load ptr, ptr %r3
  %r134 = load ptr, ptr %r127
  %r135 = getelementptr inbounds i8, ptr %r134, i64 24
  %r136 = load ptr, ptr %r135
  %r137 = call i64 @bs_fn_core_lsp_bs_lsp_find_sym_line(ptr %r133, ptr %r136)
  store i64 %r137, ptr %r138
  %r139 = load i64, ptr %r138
  %r140 = icmp sge i64 %r139, 0
  store i64 0, ptr %r141
  br i1 %r140, label %if_t_19, label %if_e_20
if_t_19:
  %r142 = load i64, ptr %r138
  store i64 %r142, ptr %r141
  br label %if_x_21
if_e_20:
  store i64 0, ptr %r141
  br label %if_x_21
if_x_21:
  %r143 = load i64, ptr %r141
  store i64 %r143, ptr %r144
  %r145 = load ptr, ptr %r127
  %r146 = getelementptr inbounds i8, ptr %r145, i64 24
  %r147 = load ptr, ptr %r146
  %r148 = call ptr @bs_json_escape(ptr %r147)
  store ptr %r148, ptr %r149
  %r150 = load ptr, ptr %r5
  %r151 = load ptr, ptr %r149
  %r152 = call ptr @bs_str_concat(ptr @.str_43, ptr %r151)
  %r153 = call ptr @bs_str_concat(ptr %r152, ptr @.str_48)
  %r154 = load i64, ptr %r144
  %r155 = call ptr @bs_int_to_str(i64 %r154)
  %r156 = call ptr @bs_str_concat(ptr %r153, ptr %r155)
  %r157 = call ptr @bs_str_concat(ptr %r156, ptr @.str_40)
  %r158 = load i64, ptr %r144
  %r159 = call ptr @bs_int_to_str(i64 %r158)
  %r160 = call ptr @bs_str_concat(ptr %r157, ptr %r159)
  %r161 = call ptr @bs_str_concat(ptr %r160, ptr @.str_45)
  %r162 = load i64, ptr %r144
  %r163 = call ptr @bs_int_to_str(i64 %r162)
  %r164 = call ptr @bs_str_concat(ptr %r161, ptr %r163)
  %r165 = call ptr @bs_str_concat(ptr %r164, ptr @.str_40)
  %r166 = load i64, ptr %r144
  %r167 = call ptr @bs_int_to_str(i64 %r166)
  %r168 = call ptr @bs_str_concat(ptr %r165, ptr %r167)
  %r169 = call ptr @bs_str_concat(ptr %r168, ptr @.str_46)
  call void @bs_inc_rc(ptr %r169)
  %r170 = ptrtoint ptr %r169 to i64
  %r171 = call ptr @bs_list_push(ptr %r150, i64 %r170)
  store ptr %r171, ptr %r5
  %r172 = load ptr, ptr %r149
  call void @bs_dec_rc(ptr %r172)
  br label %f_s_17
f_s_17:
  %r173 = add i64 %r128, 1
  store i64 %r173, ptr %r126
  br label %f_c_15
f_e_18:
  %r174 = load ptr, ptr %r2
  %r175 = getelementptr inbounds i8, ptr %r174, i64 80
  %r176 = load ptr, ptr %r175
  %r177 = getelementptr inbounds i8, ptr %r176, i64 12
  %r178 = load i32, ptr %r177
  %r179 = zext i32 %r178 to i64
  %r180 = getelementptr inbounds i8, ptr %r176, i64 24
  %r181 = load ptr, ptr %r180
  store i64 0, ptr %r182
  br label %f_c_22
f_c_22:
  %r184 = load i64, ptr %r182
  %r185 = icmp slt i64 %r184, %r179
  br i1 %r185, label %f_b_23, label %f_e_25
f_b_23:
  %r186 = getelementptr inbounds i64, ptr %r181, i64 %r184
  %r187 = load i64, ptr %r186
  %r188 = inttoptr i64 %r187 to ptr
  store ptr %r188, ptr %r183
  %r189 = load ptr, ptr %r3
  %r190 = load ptr, ptr %r183
  %r191 = getelementptr inbounds i8, ptr %r190, i64 32
  %r192 = load ptr, ptr %r191
  %r193 = call i64 @bs_fn_core_lsp_bs_lsp_find_sym_line(ptr %r189, ptr %r192)
  store i64 %r193, ptr %r194
  %r195 = load i64, ptr %r194
  %r196 = icmp sge i64 %r195, 0
  store i64 0, ptr %r197
  br i1 %r196, label %if_t_26, label %if_e_27
if_t_26:
  %r198 = load i64, ptr %r194
  store i64 %r198, ptr %r197
  br label %if_x_28
if_e_27:
  store i64 0, ptr %r197
  br label %if_x_28
if_x_28:
  %r199 = load i64, ptr %r197
  store i64 %r199, ptr %r200
  %r201 = load ptr, ptr %r183
  %r202 = getelementptr inbounds i8, ptr %r201, i64 32
  %r203 = load ptr, ptr %r202
  %r204 = call ptr @bs_json_escape(ptr %r203)
  store ptr %r204, ptr %r205
  %r206 = load ptr, ptr %r5
  %r207 = load ptr, ptr %r205
  %r208 = call ptr @bs_str_concat(ptr @.str_43, ptr %r207)
  %r209 = call ptr @bs_str_concat(ptr %r208, ptr @.str_49)
  %r210 = load i64, ptr %r200
  %r211 = call ptr @bs_int_to_str(i64 %r210)
  %r212 = call ptr @bs_str_concat(ptr %r209, ptr %r211)
  %r213 = call ptr @bs_str_concat(ptr %r212, ptr @.str_40)
  %r214 = load i64, ptr %r200
  %r215 = call ptr @bs_int_to_str(i64 %r214)
  %r216 = call ptr @bs_str_concat(ptr %r213, ptr %r215)
  %r217 = call ptr @bs_str_concat(ptr %r216, ptr @.str_45)
  %r218 = load i64, ptr %r200
  %r219 = call ptr @bs_int_to_str(i64 %r218)
  %r220 = call ptr @bs_str_concat(ptr %r217, ptr %r219)
  %r221 = call ptr @bs_str_concat(ptr %r220, ptr @.str_40)
  %r222 = load i64, ptr %r200
  %r223 = call ptr @bs_int_to_str(i64 %r222)
  %r224 = call ptr @bs_str_concat(ptr %r221, ptr %r223)
  %r225 = call ptr @bs_str_concat(ptr %r224, ptr @.str_46)
  call void @bs_inc_rc(ptr %r225)
  %r226 = ptrtoint ptr %r225 to i64
  %r227 = call ptr @bs_list_push(ptr %r206, i64 %r226)
  store ptr %r227, ptr %r5
  %r228 = load ptr, ptr %r205
  call void @bs_dec_rc(ptr %r228)
  br label %f_s_24
f_s_24:
  %r229 = add i64 %r184, 1
  store i64 %r229, ptr %r182
  br label %f_c_22
f_e_25:
  %r230 = load ptr, ptr %r5
  %r231 = call ptr @bs_list_join(ptr %r230, ptr @.str_50)
  store ptr %r231, ptr %r232
  %r233 = load ptr, ptr %r1
  %r234 = call ptr @bs_str_concat(ptr @.str_32, ptr %r233)
  %r235 = call ptr @bs_str_concat(ptr %r234, ptr @.str_51)
  %r236 = load ptr, ptr %r232
  %r237 = call ptr @bs_str_concat(ptr %r235, ptr %r236)
  %r238 = call ptr @bs_str_concat(ptr %r237, ptr @.str_52)
  %r239 = load ptr, ptr %r232
  %r240 = icmp ne ptr %r239, %r238
  br i1 %r240, label %arc_d_29, label %arc_s_30
arc_d_29:
  call void @bs_dec_rc(ptr %r239)
  br label %arc_s_30
arc_s_30:
  %r241 = load ptr, ptr %r5
  %r242 = icmp ne ptr %r241, %r238
  br i1 %r242, label %arc_d_31, label %arc_s_32
arc_d_31:
  call void @bs_dec_rc(ptr %r241)
  br label %arc_s_32
arc_s_32:
  ret ptr %r238

}

define ptr @bs_fn_core_lsp_bs_lsp_diagnostics_notif(ptr %arg_uri, ptr %arg_rel_path, ptr %arg_diags, ptr %arg_src) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r13 = alloca i64
  %r14 = alloca ptr
  %r24 = alloca i64
  %r25 = alloca i64
  %r28 = alloca i64
  %r31 = alloca i64
  %r40 = alloca ptr
  %r43 = alloca i64
  %r46 = alloca i64
  %r51 = alloca ptr
  %r55 = alloca i64
  %r58 = alloca i64
  %r67 = alloca ptr
  %r87 = alloca ptr
  %r90 = alloca ptr
  store ptr %arg_uri, ptr %r1
  store ptr %arg_rel_path, ptr %r2
  store ptr %arg_diags, ptr %r3
  store ptr %arg_src, ptr %r4
  %r5 = call ptr @bs_list_alloc(i64 0)
  store ptr %r5, ptr %r6
  %r7 = load ptr, ptr %r3
  %r8 = getelementptr inbounds i8, ptr %r7, i64 12
  %r9 = load i32, ptr %r8
  %r10 = zext i32 %r9 to i64
  %r11 = getelementptr inbounds i8, ptr %r7, i64 24
  %r12 = load ptr, ptr %r11
  store i64 0, ptr %r13
  br label %f_c_1
f_c_1:
  %r15 = load i64, ptr %r13
  %r16 = icmp slt i64 %r15, %r10
  br i1 %r16, label %f_b_2, label %f_e_4
f_b_2:
  %r17 = getelementptr inbounds i64, ptr %r12, i64 %r15
  %r18 = load i64, ptr %r17
  %r19 = inttoptr i64 %r18 to ptr
  store ptr %r19, ptr %r14
  %r20 = load ptr, ptr %r14
  %r21 = load ptr, ptr %r2
  %r22 = call i8 @bs_str_contains(ptr %r20, ptr %r21)
  %r23 = icmp ne i8 %r22, 0
  store i64 0, ptr %r24
  br i1 %r23, label %if_t_5, label %if_e_6
if_t_5:
  store i64 0, ptr %r25
  %r26 = load ptr, ptr %r14
  %r27 = call i64 @bs_str_index_of(ptr %r26, ptr @.str_53)
  store i64 %r27, ptr %r28
  %r29 = load i64, ptr %r28
  %r30 = icmp sge i64 %r29, 0
  store i64 0, ptr %r31
  br i1 %r30, label %if_t_8, label %if_e_9
if_t_8:
  %r32 = load ptr, ptr %r14
  %r33 = load i64, ptr %r28
  %r34 = add i64 %r33, 2
  %r35 = load ptr, ptr %r14
  %r36 = getelementptr inbounds i8, ptr %r35, i64 12
  %r37 = load i32, ptr %r36
  %r38 = zext i32 %r37 to i64
  %r39 = call ptr @bs_str_slice(ptr %r32, i64 %r34, i64 %r38)
  store ptr %r39, ptr %r40
  %r41 = load ptr, ptr %r40
  %r42 = call i64 @bs_str_index_of(ptr %r41, ptr @.str_54)
  store i64 %r42, ptr %r43
  %r44 = load i64, ptr %r43
  %r45 = icmp sgt i64 %r44, 0
  store i64 0, ptr %r46
  br i1 %r45, label %if_t_11, label %if_e_12
if_t_11:
  %r47 = load ptr, ptr %r40
  %r48 = load i64, ptr %r43
  %r49 = call ptr @bs_str_slice(ptr %r47, i64 0, i64 %r48)
  %r50 = call ptr @bs_str_trim(ptr %r49)
  store ptr %r50, ptr %r51
  %r52 = load ptr, ptr %r4
  %r53 = load ptr, ptr %r51
  %r54 = call i64 @bs_fn_core_lsp_bs_lsp_find_sym_line(ptr %r52, ptr %r53)
  store i64 %r54, ptr %r55
  %r56 = load i64, ptr %r55
  %r57 = icmp sge i64 %r56, 0
  store i64 0, ptr %r58
  br i1 %r57, label %if_t_14, label %if_e_15
if_t_14:
  %r59 = load i64, ptr %r55
  store i64 %r59, ptr %r25
  store i64 0, ptr %r58
  br label %if_x_16
if_e_15:
  br label %if_x_16
if_x_16:
  %r60 = load i64, ptr %r58
  %r61 = load ptr, ptr %r51
  call void @bs_dec_rc(ptr %r61)
  store i64 %r60, ptr %r46
  br label %if_x_13
if_e_12:
  br label %if_x_13
if_x_13:
  %r62 = load i64, ptr %r46
  %r63 = load ptr, ptr %r40
  call void @bs_dec_rc(ptr %r63)
  store i64 %r62, ptr %r31
  br label %if_x_10
if_e_9:
  br label %if_x_10
if_x_10:
  %r64 = load i64, ptr %r31
  %r65 = load ptr, ptr %r14
  %r66 = call ptr @bs_json_escape(ptr %r65)
  store ptr %r66, ptr %r67
  %r68 = load ptr, ptr %r6
  %r69 = load i64, ptr %r25
  %r70 = call ptr @bs_int_to_str(i64 %r69)
  %r71 = call ptr @bs_str_concat(ptr @.str_55, ptr %r70)
  %r72 = call ptr @bs_str_concat(ptr %r71, ptr @.str_40)
  %r73 = load i64, ptr %r25
  %r74 = call ptr @bs_int_to_str(i64 %r73)
  %r75 = call ptr @bs_str_concat(ptr %r72, ptr %r74)
  %r76 = call ptr @bs_str_concat(ptr %r75, ptr @.str_56)
  %r77 = load ptr, ptr %r67
  %r78 = call ptr @bs_str_concat(ptr %r76, ptr %r77)
  %r79 = call ptr @bs_str_concat(ptr %r78, ptr @.str_57)
  call void @bs_inc_rc(ptr %r79)
  %r80 = ptrtoint ptr %r79 to i64
  %r81 = call ptr @bs_list_push(ptr %r68, i64 %r80)
  store ptr %r81, ptr %r6
  %r82 = load ptr, ptr %r67
  call void @bs_dec_rc(ptr %r82)
  store i64 0, ptr %r24
  br label %if_x_7
if_e_6:
  br label %if_x_7
if_x_7:
  %r83 = load i64, ptr %r24
  br label %f_s_3
f_s_3:
  %r84 = add i64 %r15, 1
  store i64 %r84, ptr %r13
  br label %f_c_1
f_e_4:
  %r85 = load ptr, ptr %r1
  %r86 = call ptr @bs_json_escape(ptr %r85)
  store ptr %r86, ptr %r87
  %r88 = load ptr, ptr %r6
  %r89 = call ptr @bs_list_join(ptr %r88, ptr @.str_50)
  store ptr %r89, ptr %r90
  %r91 = load ptr, ptr %r87
  %r92 = call ptr @bs_str_concat(ptr @.str_58, ptr %r91)
  %r93 = call ptr @bs_str_concat(ptr %r92, ptr @.str_59)
  %r94 = load ptr, ptr %r90
  %r95 = call ptr @bs_str_concat(ptr %r93, ptr %r94)
  %r96 = call ptr @bs_str_concat(ptr %r95, ptr @.str_60)
  %r97 = load ptr, ptr %r90
  %r98 = icmp ne ptr %r97, %r96
  br i1 %r98, label %arc_d_17, label %arc_s_18
arc_d_17:
  call void @bs_dec_rc(ptr %r97)
  br label %arc_s_18
arc_s_18:
  %r99 = load ptr, ptr %r87
  %r100 = icmp ne ptr %r99, %r96
  br i1 %r100, label %arc_d_19, label %arc_s_20
arc_d_19:
  call void @bs_dec_rc(ptr %r99)
  br label %arc_s_20
arc_s_20:
  %r101 = load ptr, ptr %r6
  %r102 = icmp ne ptr %r101, %r96
  br i1 %r102, label %arc_d_21, label %arc_s_22
arc_d_21:
  call void @bs_dec_rc(ptr %r101)
  br label %arc_s_22
arc_s_22:
  ret ptr %r96

}

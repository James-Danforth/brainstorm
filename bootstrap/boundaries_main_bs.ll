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
declare ptr @bs_fn_core_lsp_bs_lsp_definition_resp(ptr, ptr, ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_policy_ll(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_word_at(ptr, i64, i64)
declare ptr @bs_fn_core_parser_bs_parse_module_summary(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_compress(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_hover_resp(ptr, ptr, ptr)
declare ptr @bs_fn_core_graph_bs_render_module_map(ptr)
declare ptr @bs_fn_core_lexer_bs_tokenize(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_initialize_resp(ptr)
declare ptr @bs_fn_core_tokens_bs_keyword_kind(ptr)
declare ptr @bs_fn_core_check_bs_check_modules(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_materialize_map_file(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_runtime_decls()
declare ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_document_symbols_resp(ptr, ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr, ptr, i1)
declare ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr)
declare ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_main_bs()
declare ptr @bs_fn_core_graph_bs_render_project_map(ptr)
declare ptr @bs_fn_core_manifest_bs_parse_manifest(ptr)
declare ptr @bs_fn_core_editor_bs_impact_symbol_report(ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness_ex(ptr, ptr, ptr, ptr, i1)
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_search_index_bsc(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_extract_symbol_source(ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_hover_text(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_show_symbol_report(ptr, ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_extract_examples(ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr)
declare ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr, ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_extract_verifies(ptr, ptr)
declare i64 @bs_fn_core_lsp_bs_lsp_find_sym_line(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr)
declare ptr @bs_fn_core_editor_bs_format_bs_source(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_diagnostics_notif(ptr, ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_core_bs()
declare ptr @bs_fn_core_editor_bs_splice_rm(ptr, ptr)
declare i1 @bs_fn_core_editor_bs_src_contains_ident(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_toml(ptr)
declare ptr @bs_fn_core_check_bs_check_modules_incremental(ptr, ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_decompress(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_frame(ptr)
declare ptr @bs_fn_core_editor_bs_rename_in_source(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_auto_imports_for(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_parse_apply_ops(ptr)
declare ptr @bs_fn_core_editor_bs_mod_path_from_rel(ptr)
declare i64 @bs_fn_core_editor_bs_count_callers(ptr, ptr)
declare i64 @bs_fn_core_lexer_bs_count_tokens(ptr)
declare ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr, ptr)
declare i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr)
declare ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_put(ptr, ptr, ptr)

@.str_1 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\5C\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"/\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"./\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c".\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c".brainstorm\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"dist\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"target\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"runtime\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"stdlib\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"vscode-brainstorm\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c".git\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".bs\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"C:\5CProgram Files\5CLLVM\5Cbin\5Cclang.exe\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"clang\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c"C:\5CProgram Files\5CLLVM\5Cbin\5Clld-link.exe\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"lld-link\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"runtime/bs_rt.c\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"BS_RUNTIME_DIR\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"bs_rt.c\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"USERPROFILE\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c".brainstorm/runtime/bs_rt.c\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"HOME\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"./runtime/bs_rt.c\00" }, align 8
@.str_25 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"runtime/bs\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"bs\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c".brainstorm/runtime/bs\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"./runtime/bs\00" }, align 8
@.str_29 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"runtime/bs_rt_wasm.c\00" }, align 8
@.str_30 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_rt_wasm.c\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c".brainstorm/runtime/bs_rt_wasm.c\00" }, align 8
@.str_32 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"./runtime/bs_rt_wasm.c\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"BS_STDLIB_DIR\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c".brainstorm/stdlib\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c".brainstorm/pkg\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"..\00" }, align 8
@.str_37 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"core\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c":\00" }, align 8
@.str_39 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8
@.str_40 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"#\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"=\00" }, align 8
@.str_42 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"sha256=\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"path:\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"url:\00" }, align 8
@.str_45 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"url_\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"_download.bspkg\00" }, align 8
@.str_47 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"http://\00" }, align 8
@.str_48 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"https://\00" }, align 8
@.str_49 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"curl\00" }, align 8
@.str_50 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"-fsSL\00" }, align 8
@.str_51 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-o\00" }, align 8
@.str_52 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c"[SECURITY] failed to fetch .bspkg for `\00" }, align 8
@.str_53 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"` from `\00" }, align 8
@.str_54 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"`\00" }, align 8
@.str_55 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"brainstorm.toml\00" }, align 8
@.str_56 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"core/\00" }, align 8
@.str_57 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c"[SECURITY] SHA-256 mismatch for `\00" }, align 8
@.str_58 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"`: expected \00" }, align 8
@.str_59 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c", got \00" }, align 8
@.str_60 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"git:\00" }, align 8
@.str_61 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"_\00" }, align 8
@.str_62 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"HEAD\00" }, align 8
@.str_63 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"git\00" }, align 8
@.str_64 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-C\00" }, align 8
@.str_65 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"fetch\00" }, align 8
@.str_66 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"--depth\00" }, align 8
@.str_67 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"1\00" }, align 8
@.str_68 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"origin\00" }, align 8
@.str_69 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"reset\00" }, align 8
@.str_70 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--hard\00" }, align 8
@.str_71 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"FETCH_HEAD\00" }, align 8
@.str_72 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"clone\00" }, align 8
@.str_73 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--branch\00" }, align 8
@.str_74 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"[dependencies]\00" }, align 8
@.str_75 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"bsc\00" }, align 8
@.str_76 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"db\00" }, align 8
@.str_77 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"web\00" }, align 8
@.str_78 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"vec\00" }, align 8
@.str_79 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"regex\00" }, align 8
@.str_80 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"crypto\00" }, align 8
@.str_81 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"cli\00" }, align 8
@.str_82 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"yaml\00" }, align 8
@.str_83 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"redis\00" }, align 8
@.str_84 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"pg\00" }, align 8
@.str_85 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"media\00" }, align 8
@.str_86 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"tui\00" }, align 8
@.str_87 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"csv\00" }, align 8
@.str_88 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"toml\00" }, align 8
@.str_89 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"time\00" }, align 8
@.str_90 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"log\00" }, align 8
@.str_91 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"tls\00" }, align 8
@.str_92 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"use std.\00" }, align 8
@.str_93 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"/core\00" }, align 8
@.str_94 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"std/\00" }, align 8
@.str_95 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"brainstorm.lock\00" }, align 8
@.str_96 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"[SECURITY] dependency `\00" }, align 8
@.str_97 = private constant { i64, i32, i32, [46 x i8] } { i64 -1, i32 1, i32 45, [46 x i8] c"` hash mismatch vs brainstorm.lock (expected \00" }, align 8
@.str_98 = private constant { i64, i32, i32, [50 x i8] } { i64 -1, i32 1, i32 49, [50 x i8] c"). Run `brainstorm deps --update` if intentional.\00" }, align 8
@.str_99 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-c\00" }, align 8
@.str_100 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"-Wno-override-module\00" }, align 8
@.str_101 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"P\00" }, align 8
@.str_102 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"B\00" }, align 8
@.str_103 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"T:\00" }, align 8
@.str_104 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"E:\00" }, align 8
@.str_105 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c",\00" }, align 8
@.str_106 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"F:\00" }, align 8
@.str_107 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"(\00" }, align 8
@.str_108 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"):\00" }, align 8
@.str_109 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"|\00" }, align 8
@.str_110 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"_win.bs\00" }, align 8
@.str_111 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"_unix.bs\00" }, align 8
@.str_112 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"O3\00" }, align 8
@.str_113 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"O0\00" }, align 8
@.str_114 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"lib\00" }, align 8
@.str_115 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"bin\00" }, align 8
@.str_116 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"pdep:\00" }, align 8
@.str_117 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"rtbs:\00" }, align 8
@.str_118 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"error: brainstorm.toml not found in \00" }, align 8
@.str_119 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c".brainstorm/\00" }, align 8
@.str_120 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"/build.fp\00" }, align 8
@.str_121 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-O3\00" }, align 8
@.str_122 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-O0\00" }, align 8
@.str_123 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"{\22ok\22:true,\22out\22:\22\00" }, align 8
@.str_124 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"\22,\22compiled\22:0,\22cached\22:true}\00" }, align 8
@.str_125 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Built native \00" }, align 8
@.str_126 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c" (0 compiled, cached, \00" }, align 8
@.str_127 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c")\00" }, align 8
@.str_128 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"ERROR: \00" }, align 8
@.str_129 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c".brainstorm/self_obj\00" }, align 8
@.str_130 = private constant { i64, i32, i32, [43 x i8] } { i64 -1, i32 1, i32 42, [43 x i8] c"error: runtime bs_rt.c not found (checked \00" }, align 8
@.str_131 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"net\00" }, align 8
@.str_132 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"nonet\00" }, align 8
@.str_133 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"/.brainstorm/cache\00" }, align 8
@.str_134 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"/bs_rt_\00" }, align 8
@.str_135 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c".o\00" }, align 8
@.str_136 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"--bs-batch\00" }, align 8
@.str_137 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"-DBS_BUILD_LIB\00" }, align 8
@.str_138 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"-DBS_ENABLE_NET\00" }, align 8
@.str_139 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"/bs_policy_\00" }, align 8
@.str_140 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"/bs_policy.ll\00" }, align 8
@.str_141 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--bs-next\00" }, align 8
@.str_142 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"/bs_rt_bs_\00" }, align 8
@.str_143 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"runtime/bs/\00" }, align 8
@.str_144 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".ll\00" }, align 8
@.str_145 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"clang batch failed: \00" }, align 8
@.str_146 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"/link.hash\00" }, align 8
@.str_147 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c"\22,\22compiled\22:0,\22cached\22:\00" }, align 8
@.str_148 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"}\00" }, align 8
@.str_149 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c" (0 compiled, \00" }, align 8
@.str_150 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c" cached, \00" }, align 8
@.str_151 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"-fuse-ld=lld\00" }, align 8
@.str_152 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"/usr/bin/ld.lld\00" }, align 8
@.str_153 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"-shared\00" }, align 8
@.str_154 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"-lwinhttp\00" }, align 8
@.str_155 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"-lws2_32\00" }, align 8
@.str_156 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-lm\00" }, align 8
@.str_157 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"-lpthread\00" }, align 8
@.str_158 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"#pragma once\00" }, align 8
@.str_159 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"#include <stdint.h>\00" }, align 8
@.str_160 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"#include <stdbool.h>\00" }, align 8
@.str_161 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"main\00" }, align 8
@.str_162 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"int\00" }, align 8
@.str_163 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"int64_t\00" }, align 8
@.str_164 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"float\00" }, align 8
@.str_165 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"double\00" }, align 8
@.str_166 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"bool\00" }, align 8
@.str_167 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"void*\00" }, align 8
@.str_168 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c" \00" }, align 8
@.str_169 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c", \00" }, align 8
@.str_170 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" bs_fn_\00" }, align 8
@.str_171 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c");\00" }, align 8
@.str_172 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c".dll\00" }, align 8
@.str_173 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c".h\00" }, align 8
@.str_174 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".so\00" }, align 8
@.str_175 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c".dylib\00" }, align 8
@.str_176 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"\22,\22compiled\22:\00" }, align 8
@.str_177 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c",\22cached\22:\00" }, align 8
@.str_178 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c" (\00" }, align 8
@.str_179 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c" compiled, \00" }, align 8
@.str_180 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"link failed: \00" }, align 8
@.str_181 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"__manifest__=\00" }, align 8
@.str_182 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c".brainstorm/test.hashes\00" }, align 8
@.str_183 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"__manifest__\00" }, align 8
@.str_184 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"use \00" }, align 8
@.str_185 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c".{\00" }, align 8
@.str_186 = private constant { i64, i32, i32, [48 x i8] } { i64 -1, i32 1, i32 47, [48 x i8] c"{\22ok\22:true,\22passed\22:0,\22failed\22:0,\22cached\22:true}\00" }, align 8
@.str_187 = private constant { i64, i32, i32, [41 x i8] } { i64 -1, i32 1, i32 40, [41 x i8] c"Tests: 0 affected (all cached, 0 failed)\00" }, align 8
@.str_188 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"ERROR: E0209 \00" }, align 8
@.str_189 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"::\00" }, align 8
@.str_190 = private constant { i64, i32, i32, [62 x i8] } { i64 -1, i32 1, i32 61, [62 x i8] c": example block targets private function \E2\80\94 mark it `pub fn`\00" }, align 8
@.str_191 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"ERROR: E0210 \00" }, align 8
@.str_192 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c": example references private helper `\00" }, align 8
@.str_193 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"` \E2\80\94 mark it `pub fn` or inline it\00" }, align 8
@.str_194 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"::verify(\00" }, align 8
@.str_195 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"): references private helper `\00" }, align 8
@.str_196 = private constant { i64, i32, i32, [45 x i8] } { i64 -1, i32 1, i32 44, [45 x i8] c"{\22ok\22:true,\22passed\22:0,\22failed\22:0,\22cached\22:0}\00" }, align 8
@.str_197 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c"Tests: 0 passed, 0 failed\00" }, align 8
@.str_198 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c".brainstorm/bs_test_runner.exe\00" }, align 8
@.str_199 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"test_ir\00" }, align 8
@.str_200 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"_bs_test_runner.bs\00" }, align 8
@.str_201 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"/boundaries\00" }, align 8
@.str_202 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"/brainstorm.toml\00" }, align 8
@.str_203 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"/core/hello.bs\00" }, align 8
@.str_204 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"/boundaries/main.bs\00" }, align 8
@.str_205 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"Initialized brainstorm project `\00" }, align 8
@.str_206 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"file\00" }, align 8
@.str_207 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"put\00" }, align 8
@.str_208 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"rename\00" }, align 8
@.str_209 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"rm\00" }, align 8
@.str_210 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"{\22ok\22:false,\22applied\22:\00" }, align 8
@.str_211 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c",\22errors\22:\00" }, align 8
@.str_212 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"dist/\00" }, align 8
@.str_213 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c".exe\00" }, align 8
@.str_214 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"ir\00" }, align 8
@.str_215 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22applied\22:\00" }, align 8
@.str_216 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c",\22run\22:\22\00" }, align 8
@.str_217 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"\22}\00" }, align 8
@.str_218 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"run failed: \00" }, align 8
@.str_219 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"Applied \00" }, align 8
@.str_220 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c" op(s) OK\00" }, align 8
@.str_221 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"brainstorm \00" }, align 8
@.str_222 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c" (self-hosted native LLVM compiler)\00" }, align 8
@.str_223 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"USAGE:\00" }, align 8
@.str_224 = private constant { i64, i32, i32, [51 x i8] } { i64 -1, i32 1, i32 50, [51 x i8] c"  brainstorm [--project <dir>] <command> [options]\00" }, align 8
@.str_225 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"PROJECT & GRAPH:\00" }, align 8
@.str_226 = private constant { i64, i32, i32, [59 x i8] } { i64 -1, i32 1, i32 58, [59 x i8] c"  init <dir>             Scaffold a new Brainstorm project\00" }, align 8
@.str_227 = private constant { i64, i32, i32, [68 x i8] } { i64 -1, i32 1, i32 67, [68 x i8] c"  brief                  Compact map + [todo] + failing test traces\00" }, align 8
@.str_228 = private constant { i64, i32, i32, [68 x i8] } { i64 -1, i32 1, i32 67, [68 x i8] c"  map [--apply]          Print dependency map or apply a map sketch\00" }, align 8
@.str_229 = private constant { i64, i32, i32, [60 x i8] } { i64 -1, i32 1, i32 59, [60 x i8] c"  show <sym>             Show symbol definition and callers\00" }, align 8
@.str_230 = private constant { i64, i32, i32, [64 x i8] } { i64 -1, i32 1, i32 63, [64 x i8] c"  impact <sym>           Show transitive dependents of a symbol\00" }, align 8
@.str_231 = private constant { i64, i32, i32, [71 x i8] } { i64 -1, i32 1, i32 70, [71 x i8] c"  lsp                    Start JSON-RPC 2.0 Language Server over stdio\00" }, align 8
@.str_232 = private constant { i64, i32, i32, [75 x i8] } { i64 -1, i32 1, i32 74, [75 x i8] c"  build [--target wasm]  Build native binary or WebAssembly (.wasm) module\00" }, align 8
@.str_233 = private constant { i64, i32, i32, [63 x i8] } { i64 -1, i32 1, i32 62, [63 x i8] c"  search <query>         Zero-decode search across the project\00" }, align 8
@.str_234 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"EDITING & PACKAGING:\00" }, align 8
@.str_235 = private constant { i64, i32, i32, [81 x i8] } { i64 -1, i32 1, i32 80, [81 x i8] c"  apply [flags]          Atomic batch edit (file/put/rename/rm) + check/test/run\00" }, align 8
@.str_236 = private constant { i64, i32, i32, [70 x i8] } { i64 -1, i32 1, i32 69, [70 x i8] c"  put <file::sym>        Replace or append a single symbol from stdin\00" }, align 8
@.str_237 = private constant { i64, i32, i32, [66 x i8] } { i64 -1, i32 1, i32 65, [66 x i8] c"  rename <old> <new>     Rename a symbol across the project graph\00" }, align 8
@.str_238 = private constant { i64, i32, i32, [41 x i8] } { i64 -1, i32 1, i32 40, [41 x i8] c"  rm <sym>               Remove a symbol\00" }, align 8
@.str_239 = private constant { i64, i32, i32, [53 x i8] } { i64 -1, i32 1, i32 52, [53 x i8] c"  fmt                    Format all .bs source files\00" }, align 8
@.str_240 = private constant { i64, i32, i32, [71 x i8] } { i64 -1, i32 1, i32 70, [71 x i8] c"  pack [out.bspkg]       Pack project into a compressed .bspkg archive\00" }, align 8
@.str_241 = private constant { i64, i32, i32, [49 x i8] } { i64 -1, i32 1, i32 48, [49 x i8] c"  unpack <pkg> [dir]     Unpack a .bspkg archive\00" }, align 8
@.str_242 = private constant { i64, i32, i32, [74 x i8] } { i64 -1, i32 1, i32 73, [74 x i8] c"  embed <file> <out.bs>  Embed a static asset as a pure .bs byte constant\00" }, align 8
@.str_243 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"BUILD, TEST & RUN:\00" }, align 8
@.str_244 = private constant { i64, i32, i32, [60 x i8] } { i64 -1, i32 1, i32 59, [60 x i8] c"  check [--json]         Type, purity, and capability check\00" }, align 8
@.str_245 = private constant { i64, i32, i32, [84 x i8] } { i64 -1, i32 1, i32 83, [84 x i8] c"  test [--strict|--changed] Run co-located example tests (or only affected modules)\00" }, align 8
@.str_246 = private constant { i64, i32, i32, [71 x i8] } { i64 -1, i32 1, i32 70, [71 x i8] c"  build [--release|--lib] Compile native binary (-O3) or C-ABI library\00" }, align 8
@.str_247 = private constant { i64, i32, i32, [54 x i8] } { i64 -1, i32 1, i32 53, [54 x i8] c"  run [--release|--dry-run] Build and execute project\00" }, align 8
@.str_248 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"MAINTENANCE:\00" }, align 8
@.str_249 = private constant { i64, i32, i32, [86 x i8] } { i64 -1, i32 1, i32 85, [86 x i8] c"  deps [--frozen|--update] Resolve/verify transitive [dependencies] & brainstorm.lock\00" }, align 8
@.str_250 = private constant { i64, i32, i32, [83 x i8] } { i64 -1, i32 1, i32 82, [83 x i8] c"  upgrade                Upgrade brainstorm, runtime, and stdlib to latest release\00" }, align 8
@.str_251 = private constant { i64, i32, i32, [51 x i8] } { i64 -1, i32 1, i32 50, [51 x i8] c"  -V, --version          Print version information\00" }, align 8
@.str_252 = private constant { i64, i32, i32, [49 x i8] } { i64 -1, i32 1, i32 48, [49 x i8] c"  -h, --help             Print this help message\00" }, align 8
@.str_253 = private constant { i64, i32, i32, [46 x i8] } { i64 -1, i32 1, i32 45, [46 x i8] c"No [dependencies] declared in brainstorm.toml\00" }, align 8
@.str_254 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"error: failed to resolve dependencies\00" }, align 8
@.str_255 = private constant { i64, i32, i32, [53 x i8] } { i64 -1, i32 1, i32 52, [53 x i8] c"error: --frozen requires an existing brainstorm.lock\00" }, align 8
@.str_256 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"error: dependency `\00" }, align 8
@.str_257 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"` missing from brainstorm.lock\00" }, align 8
@.str_258 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c"` SHA-256 mismatch (lock=\00" }, align 8
@.str_259 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c", actual=\00" }, align 8
@.str_260 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Verified \00" }, align 8
@.str_261 = private constant { i64, i32, i32, [48 x i8] } { i64 -1, i32 1, i32 47, [48 x i8] c" frozen dependencies against brainstorm.lock OK\00" }, align 8
@.str_262 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"# Auto-generated by brainstorm deps\00" }, align 8
@.str_263 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"local\00" }, align 8
@.str_264 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"rev-parse\00" }, align 8
@.str_265 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"bspkg\00" }, align 8
@.str_266 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c" = \22\00" }, align 8
@.str_267 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"\22 | rev=\00" }, align 8
@.str_268 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" | sha256=\00" }, align 8
@.str_269 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"  \00" }, align 8
@.str_270 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c" -> \00" }, align 8
@.str_271 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c", sha256=\00" }, align 8
@.str_272 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"...)\00" }, align 8
@.str_273 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Resolved \00" }, align 8
@.str_274 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" dependencies -> brainstorm.lock\00" }, align 8
@.str_275 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"Upgrading brainstorm \00" }, align 8
@.str_276 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" to the latest GitHub release...\00" }, align 8
@.str_277 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"powershell\00" }, align 8
@.str_278 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"-NoProfile\00" }, align 8
@.str_279 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"-ExecutionPolicy\00" }, align 8
@.str_280 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"Bypass\00" }, align 8
@.str_281 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"-Command\00" }, align 8
@.str_282 = private constant { i64, i32, i32, [89 x i8] } { i64 -1, i32 1, i32 88, [89 x i8] c"irm https://raw.githubusercontent.com/James-Danforth/brainstorm/master/install.ps1 | iex\00" }, align 8
@.str_283 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"sh\00" }, align 8
@.str_284 = private constant { i64, i32, i32, [94 x i8] } { i64 -1, i32 1, i32 93, [94 x i8] c"curl -fsSL https://raw.githubusercontent.com/James-Danforth/brainstorm/master/install.sh | sh\00" }, align 8
@.str_285 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"error: upgrade failed: \00" }, align 8
@.str_286 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"boundaries/main.bs\00" }, align 8
@.str_287 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c".brainstorm/wasm_ir\00" }, align 8
@.str_288 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c".brainstorm/wasm_obj\00" }, align 8
@.str_289 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-O1\00" }, align 8
@.str_290 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"/bs_rt_wasm.o\00" }, align 8
@.str_291 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"--target=wasm32-unknown-unknown\00" }, align 8
@.str_292 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"wasm runtime compile failed: \00" }, align 8
@.str_293 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"wasm compile failed (\00" }, align 8
@.str_294 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"): \00" }, align 8
@.str_295 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"-nostdlib\00" }, align 8
@.str_296 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"-Wl,--no-entry\00" }, align 8
@.str_297 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"-Wl,--export-all\00" }, align 8
@.str_298 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"-Wl,--allow-undefined\00" }, align 8
@.str_299 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"{\22ok\22:true,\22target\22:\22wasm32\22,\22out\22:\22\00" }, align 8
@.str_300 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Built wasm32 \00" }, align 8
@.str_301 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" modules, \00" }, align 8
@.str_302 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"wasm link failed: \00" }, align 8
@.str_303 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"id\00" }, align 8
@.str_304 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\22\00" }, align 8
@.str_305 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"null\00" }, align 8
@.str_306 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"/core/\00" }, align 8
@.str_307 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"/boundaries/\00" }, align 8
@.str_308 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"file:///\00" }, align 8
@.str_309 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"content-length:\00" }, align 8
@.str_310 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"method\00" }, align 8
@.str_311 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"initialize\00" }, align 8
@.str_312 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"shutdown\00" }, align 8
@.str_313 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"{\22jsonrpc\22:\222.0\22,\22id\22:\00" }, align 8
@.str_314 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c",\22result\22:null}\00" }, align 8
@.str_315 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"exit\00" }, align 8
@.str_316 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"textDocument/didOpen\00" }, align 8
@.str_317 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"textDocument/didSave\00" }, align 8
@.str_318 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"textDocument/didChange\00" }, align 8
@.str_319 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"params.textDocument.uri\00" }, align 8
@.str_320 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c"params.textDocument.text\00" }, align 8
@.str_321 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"params.contentChanges\00" }, align 8
@.str_322 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"text\00" }, align 8
@.str_323 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"textDocument/hover\00" }, align 8
@.str_324 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"params.position.line\00" }, align 8
@.str_325 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c"params.position.character\00" }, align 8
@.str_326 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"textDocument/definition\00" }, align 8
@.str_327 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c"textDocument/documentSymbol\00" }, align 8
@.str_328 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"--\00" }, align 8
@.str_329 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--project\00" }, align 8
@.str_330 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"--out\00" }, align 8
@.str_331 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--target\00" }, align 8
@.str_332 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--file\00" }, align 8
@.str_333 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--code\00" }, align 8
@.str_334 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--json\00" }, align 8
@.str_335 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--release\00" }, align 8
@.str_336 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"--lib\00" }, align 8
@.str_337 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"--apply\00" }, align 8
@.str_338 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--strict\00" }, align 8
@.str_339 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--changed\00" }, align 8
@.str_340 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"--run\00" }, align 8
@.str_341 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"--check\00" }, align 8
@.str_342 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--dry-run\00" }, align 8
@.str_343 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--frozen\00" }, align 8
@.str_344 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--update\00" }, align 8
@.str_345 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"--no-cache\00" }, align 8
@.str_346 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--verbose\00" }, align 8
@.str_347 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--version\00" }, align 8
@.str_348 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-V\00" }, align 8
@.str_349 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-v\00" }, align 8
@.str_350 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c" (self-hosted)\00" }, align 8
@.str_351 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--help\00" }, align 8
@.str_352 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-h\00" }, align 8
@.str_353 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"map\00" }, align 8
@.str_354 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"help\00" }, align 8
@.str_355 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"deps\00" }, align 8
@.str_356 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"upgrade\00" }, align 8
@.str_357 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"init\00" }, align 8
@.str_358 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"my-app\00" }, align 8
@.str_359 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"info\00" }, align 8
@.str_360 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"pkg=\00" }, align 8
@.str_361 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" entry=\00" }, align 8
@.str_362 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" cli=\00" }, align 8
@.str_363 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"lex\00" }, align 8
@.str_364 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c": \00" }, align 8
@.str_365 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" tokens\00" }, align 8
@.str_366 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22created\22:\00" }, align 8
@.str_367 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Applied map: \00" }, align 8
@.str_368 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" file(s) created\00" }, align 8
@.str_369 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"{\22ok\22:true,\22map\22:\22\00" }, align 8
@.str_370 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"brief\00" }, align 8
@.str_371 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"\22,\22diagnostics\22:\00" }, align 8
@.str_372 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"=== MAP ===\00" }, align 8
@.str_373 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"=== DIAGNOSTICS ===\00" }, align 8
@.str_374 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"show\00" }, align 8
@.str_375 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"{\22ok\22:true,\22show\22:\22\00" }, align 8
@.str_376 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"impact\00" }, align 8
@.str_377 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22impact\22:\22\00" }, align 8
@.str_378 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"=== put \00" }, align 8
@.str_379 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" ===\0A\00" }, align 8
@.str_380 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"=== rename \00" }, align 8
@.str_381 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"error: cannot remove `\00" }, align 8
@.str_382 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"` \E2\80\94 \00" }, align 8
@.str_383 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c" caller(s) still reference it\00" }, align 8
@.str_384 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"=== rm \00" }, align 8
@.str_385 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"apply\00" }, align 8
@.str_386 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"fmt\00" }, align 8
@.str_387 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c" file(s) need formatting\00" }, align 8
@.str_388 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"Formatted \00" }, align 8
@.str_389 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c" file(s)\00" }, align 8
@.str_390 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"check\00" }, align 8
@.str_391 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c".brainstorm/check.fp\00" }, align 8
@.str_392 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c".brainstorm/check.cache\00" }, align 8
@.str_393 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"{\22ok\22:true,\22checked\22:0,\22cached\22:\00" }, align 8
@.str_394 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c",\22diagnostics\22:[]}\00" }, align 8
@.str_395 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"CHECK OK: \00" }, align 8
@.str_396 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c" modules (cached, 0 errors)\00" }, align 8
@.str_397 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:false,\22errors\22:\00" }, align 8
@.str_398 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22checked\22:\00" }, align 8
@.str_399 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" modules (\00" }, align 8
@.str_400 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" checked, \00" }, align 8
@.str_401 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c" cached, 0 errors)\00" }, align 8
@.str_402 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"search\00" }, align 8
@.str_403 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c".brainstorm/index.bsc\00" }, align 8
@.str_404 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"{\22ok\22:true,\22hits\22:\00" }, align 8
@.str_405 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c",\22index_bytes\22:\00" }, align 8
@.str_406 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c",\22bytes_decompressed\22:0,\22results\22:\22\00" }, align 8
@.str_407 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"SEARCH \22\00" }, align 8
@.str_408 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"\22: \00" }, align 8
@.str_409 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c" hit(s) (0B source decompressed, index=\00" }, align 8
@.str_410 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"B)\00" }, align 8
@.str_411 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"pack\00" }, align 8
@.str_412 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c".bspkg\00" }, align 8
@.str_413 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"Packed \00" }, align 8
@.str_414 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" files -> \00" }, align 8
@.str_415 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"B -> \00" }, align 8
@.str_416 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"B, \00" }, align 8
@.str_417 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"%)\00" }, align 8
@.str_418 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"unpack\00" }, align 8
@.str_419 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Unpacked \00" }, align 8
@.str_420 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c" files from \00" }, align 8
@.str_421 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"embed\00" }, align 8
@.str_422 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"core/embedded_asset.bs\00" }, align 8
@.str_423 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"asset\00" }, align 8
@.str_424 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"error: could not read asset `\00" }, align 8
@.str_425 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Embedded \00" }, align 8
@.str_426 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"B) -> \00" }, align 8
@.str_427 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" (fn \00" }, align 8
@.str_428 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"_bytes() -> Bytes)\00" }, align 8
@.str_429 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"test\00" }, align 8
@.str_430 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"lsp\00" }, align 8
@.str_431 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"build\00" }, align 8
@.str_432 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"wasm\00" }, align 8
@.str_433 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"wasm32\00" }, align 8
@.str_434 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c".wasm\00" }, align 8
@.str_435 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"self_ir\00" }, align 8
@.str_436 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"run\00" }, align 8
@.str_437 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c"error: unknown command `\00" }, align 8
@.str_438 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c"`. Run `brainstorm --help`.\00" }, align 8

define ptr @bs_fn_boundaries_main_bs_join_path(ptr %arg_root, ptr %arg_rel) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  %r8 = alloca ptr
  %r12 = alloca i64
  %r20 = alloca i1
  %r28 = alloca i64
  %r40 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_rel, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call ptr @bs_str_replace(ptr %r3, ptr @.str_1, ptr @.str_2)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = call ptr @bs_str_replace(ptr %r6, ptr @.str_1, ptr @.str_2)
  store ptr %r7, ptr %r8
  %r9 = load ptr, ptr %r8
  %r10 = call i8 @bs_str_starts_with(ptr %r9, ptr @.str_3)
  %r11 = icmp ne i8 %r10, 0
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_1, label %if_e_2
if_t_1:
  %r13 = load ptr, ptr %r8
  %r14 = load ptr, ptr %r8
  %r15 = getelementptr inbounds i8, ptr %r14, i64 12
  %r16 = load i32, ptr %r15
  %r17 = zext i32 %r16 to i64
  %r18 = call ptr @bs_str_slice(ptr %r13, i64 2, i64 %r17)
  store ptr %r18, ptr %r8
  store i64 0, ptr %r12
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r19 = load i64, ptr %r12
  %r21 = load ptr, ptr %r5
  %r22 = call i8 @bs_str_eq(ptr %r21, ptr @.str_4)
  %r23 = icmp ne i8 %r22, 0
  store i1 %r23, ptr %r20
  br i1 %r23, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r24 = load ptr, ptr %r5
  %r25 = call i8 @bs_str_eq(ptr %r24, ptr @.str_5)
  %r26 = icmp ne i8 %r25, 0
  store i1 %r26, ptr %r20
  br label %sc_end_5
sc_end_5:
  %r27 = load i1, ptr %r20
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_6, label %if_e_7
if_t_6:
  %r29 = load ptr, ptr %r8
  %r30 = call ptr @bs_str_concat(ptr @.str_3, ptr %r29)
  %r31 = load ptr, ptr %r8
  %r32 = icmp ne ptr %r31, %r30
  br i1 %r32, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r31)
  br label %arc_s_10
arc_s_10:
  %r33 = load ptr, ptr %r5
  %r34 = icmp ne ptr %r33, %r30
  br i1 %r34, label %arc_d_11, label %arc_s_12
arc_d_11:
  call void @bs_dec_rc(ptr %r33)
  br label %arc_s_12
arc_s_12:
  ret ptr %r30
if_e_7:
  br label %if_x_8
if_x_8:
  %r35 = load i64, ptr %r28
  %r36 = inttoptr i64 %r35 to ptr
  %r37 = load ptr, ptr %r5
  %r38 = call i8 @bs_str_ends_with(ptr %r37, ptr @.str_2)
  %r39 = icmp ne i8 %r38, 0
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_13, label %if_e_14
if_t_13:
  %r41 = load ptr, ptr %r5
  %r42 = load ptr, ptr %r8
  %r43 = call ptr @bs_str_concat(ptr %r41, ptr %r42)
  %r44 = load ptr, ptr %r8
  %r45 = icmp ne ptr %r44, %r43
  br i1 %r45, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r44)
  br label %arc_s_17
arc_s_17:
  %r46 = load ptr, ptr %r5
  %r47 = icmp ne ptr %r46, %r43
  br i1 %r47, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r46)
  br label %arc_s_19
arc_s_19:
  ret ptr %r43
if_e_14:
  br label %if_x_15
if_x_15:
  %r48 = load i64, ptr %r40
  %r49 = inttoptr i64 %r48 to ptr
  %r50 = load ptr, ptr %r5
  %r51 = call ptr @bs_str_concat(ptr %r50, ptr @.str_2)
  %r52 = load ptr, ptr %r8
  %r53 = call ptr @bs_str_concat(ptr %r51, ptr %r52)
  %r54 = load ptr, ptr %r8
  %r55 = icmp ne ptr %r54, %r53
  br i1 %r55, label %arc_d_20, label %arc_s_21
arc_d_20:
  call void @bs_dec_rc(ptr %r54)
  br label %arc_s_21
arc_s_21:
  %r56 = load ptr, ptr %r5
  %r57 = icmp ne ptr %r56, %r53
  br i1 %r57, label %arc_d_22, label %arc_s_23
arc_d_22:
  call void @bs_dec_rc(ptr %r56)
  br label %arc_s_23
arc_s_23:
  ret ptr %r53

}

define ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %arg_root, ptr %arg_subdir) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca i64
  %r12 = alloca i64
  %r25 = alloca ptr
  %r31 = alloca ptr
  %r37 = alloca ptr
  %r44 = alloca i64
  %r45 = alloca ptr
  %r51 = alloca i1
  %r52 = alloca i1
  %r53 = alloca i1
  %r54 = alloca i1
  %r55 = alloca i1
  %r56 = alloca i1
  %r84 = alloca i64
  %r89 = alloca i64
  %r99 = alloca ptr
  %r103 = alloca ptr
  %r107 = alloca i64
  %r111 = alloca ptr
  %r118 = alloca i64
  %r119 = alloca ptr
  %r134 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_subdir, ptr %r2
  %r3 = call ptr @bs_list_alloc(i64 0)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r2
  %r6 = call i8 @bs_str_eq(ptr %r5, ptr @.str_4)
  %r7 = icmp ne i8 %r6, 0
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  %r9 = load ptr, ptr %r1
  %r10 = call i8 @bs_str_eq(ptr %r9, ptr @.str_4)
  %r11 = icmp ne i8 %r10, 0
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_4, label %if_e_5
if_t_4:
  %r13 = ptrtoint ptr @.str_5 to i64
  store i64 %r13, ptr %r12
  br label %if_x_6
if_e_5:
  %r14 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r14)
  %r15 = ptrtoint ptr %r14 to i64
  store i64 %r15, ptr %r12
  br label %if_x_6
if_x_6:
  %r16 = load i64, ptr %r12
  %r17 = inttoptr i64 %r16 to ptr
  call void @bs_inc_rc(ptr %r17)
  %r18 = ptrtoint ptr %r17 to i64
  store i64 %r18, ptr %r8
  br label %if_x_3
if_e_2:
  %r19 = load ptr, ptr %r1
  %r20 = load ptr, ptr %r2
  %r21 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r19, ptr %r20)
  %r22 = ptrtoint ptr %r21 to i64
  store i64 %r22, ptr %r8
  br label %if_x_3
if_x_3:
  %r23 = load i64, ptr %r8
  %r24 = inttoptr i64 %r23 to ptr
  store ptr %r24, ptr %r25
  call void @bs_inc_rc(ptr %r24)
  %r26 = load ptr, ptr %r25
  %r27 = call ptr @bs_fs_list_dir(ptr %r26)
  %r28 = getelementptr inbounds i8, ptr %r27, i64 16
  %r29 = load i64, ptr %r28
  %r30 = icmp eq i64 %r29, 0
  br i1 %r30, label %coal_fb_7, label %coal_ok_8
coal_fb_7:
  %r32 = call ptr @bs_list_alloc(i64 0)
  store ptr %r32, ptr %r31
  br label %coal_end_9
coal_ok_8:
  %r33 = getelementptr inbounds i8, ptr %r27, i64 24
  %r34 = load i64, ptr %r33
  %r35 = inttoptr i64 %r34 to ptr
  store ptr %r35, ptr %r31
  br label %coal_end_9
coal_end_9:
  %r36 = load ptr, ptr %r31
  store ptr %r36, ptr %r37
  call void @bs_inc_rc(ptr %r36)
  %r38 = load ptr, ptr %r37
  %r39 = getelementptr inbounds i8, ptr %r38, i64 12
  %r40 = load i32, ptr %r39
  %r41 = zext i32 %r40 to i64
  %r42 = getelementptr inbounds i8, ptr %r38, i64 24
  %r43 = load ptr, ptr %r42
  store i64 0, ptr %r44
  br label %f_c_10
f_c_10:
  %r46 = load i64, ptr %r44
  %r47 = icmp slt i64 %r46, %r41
  br i1 %r47, label %f_b_11, label %f_e_13
f_b_11:
  %r48 = getelementptr inbounds i64, ptr %r43, i64 %r46
  %r49 = load i64, ptr %r48
  %r50 = inttoptr i64 %r49 to ptr
  store ptr %r50, ptr %r45
  %r57 = load ptr, ptr %r45
  %r58 = call i8 @bs_str_eq(ptr %r57, ptr @.str_6)
  %r59 = icmp ne i8 %r58, 0
  store i1 %r59, ptr %r56
  br i1 %r59, label %sc_end_15, label %sc_rhs_14
sc_rhs_14:
  %r60 = load ptr, ptr %r45
  %r61 = call i8 @bs_str_eq(ptr %r60, ptr @.str_7)
  %r62 = icmp ne i8 %r61, 0
  store i1 %r62, ptr %r56
  br label %sc_end_15
sc_end_15:
  %r63 = load i1, ptr %r56
  store i1 %r63, ptr %r55
  br i1 %r63, label %sc_end_17, label %sc_rhs_16
sc_rhs_16:
  %r64 = load ptr, ptr %r45
  %r65 = call i8 @bs_str_eq(ptr %r64, ptr @.str_8)
  %r66 = icmp ne i8 %r65, 0
  store i1 %r66, ptr %r55
  br label %sc_end_17
sc_end_17:
  %r67 = load i1, ptr %r55
  store i1 %r67, ptr %r54
  br i1 %r67, label %sc_end_19, label %sc_rhs_18
sc_rhs_18:
  %r68 = load ptr, ptr %r45
  %r69 = call i8 @bs_str_eq(ptr %r68, ptr @.str_9)
  %r70 = icmp ne i8 %r69, 0
  store i1 %r70, ptr %r54
  br label %sc_end_19
sc_end_19:
  %r71 = load i1, ptr %r54
  store i1 %r71, ptr %r53
  br i1 %r71, label %sc_end_21, label %sc_rhs_20
sc_rhs_20:
  %r72 = load ptr, ptr %r45
  %r73 = call i8 @bs_str_eq(ptr %r72, ptr @.str_10)
  %r74 = icmp ne i8 %r73, 0
  store i1 %r74, ptr %r53
  br label %sc_end_21
sc_end_21:
  %r75 = load i1, ptr %r53
  store i1 %r75, ptr %r52
  br i1 %r75, label %sc_end_23, label %sc_rhs_22
sc_rhs_22:
  %r76 = load ptr, ptr %r45
  %r77 = call i8 @bs_str_eq(ptr %r76, ptr @.str_11)
  %r78 = icmp ne i8 %r77, 0
  store i1 %r78, ptr %r52
  br label %sc_end_23
sc_end_23:
  %r79 = load i1, ptr %r52
  store i1 %r79, ptr %r51
  br i1 %r79, label %sc_end_25, label %sc_rhs_24
sc_rhs_24:
  %r80 = load ptr, ptr %r45
  %r81 = call i8 @bs_str_eq(ptr %r80, ptr @.str_12)
  %r82 = icmp ne i8 %r81, 0
  store i1 %r82, ptr %r51
  br label %sc_end_25
sc_end_25:
  %r83 = load i1, ptr %r51
  store i64 0, ptr %r84
  br i1 %r83, label %if_t_26, label %if_e_27
if_t_26:
  br label %f_s_12
if_e_27:
  br label %if_x_28
if_x_28:
  %r85 = load i64, ptr %r84
  %r86 = load ptr, ptr %r2
  %r87 = call i8 @bs_str_eq(ptr %r86, ptr @.str_4)
  %r88 = icmp ne i8 %r87, 0
  store i64 0, ptr %r89
  br i1 %r88, label %if_t_29, label %if_e_30
if_t_29:
  %r90 = load ptr, ptr %r45
  call void @bs_inc_rc(ptr %r90)
  %r91 = ptrtoint ptr %r90 to i64
  store i64 %r91, ptr %r89
  br label %if_x_31
if_e_30:
  %r92 = load ptr, ptr %r2
  %r93 = call ptr @bs_str_concat(ptr %r92, ptr @.str_2)
  %r94 = load ptr, ptr %r45
  %r95 = call ptr @bs_str_concat(ptr %r93, ptr %r94)
  %r96 = ptrtoint ptr %r95 to i64
  store i64 %r96, ptr %r89
  br label %if_x_31
if_x_31:
  %r97 = load i64, ptr %r89
  %r98 = inttoptr i64 %r97 to ptr
  store ptr %r98, ptr %r99
  call void @bs_inc_rc(ptr %r98)
  %r100 = load ptr, ptr %r1
  %r101 = load ptr, ptr %r99
  %r102 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r100, ptr %r101)
  store ptr %r102, ptr %r103
  %r104 = load ptr, ptr %r103
  %r105 = call i8 @bs_fs_is_dir(ptr %r104)
  %r106 = icmp ne i8 %r105, 0
  store i64 0, ptr %r107
  br i1 %r106, label %if_t_32, label %if_e_33
if_t_32:
  %r108 = load ptr, ptr %r1
  %r109 = load ptr, ptr %r99
  %r110 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r108, ptr %r109)
  store ptr %r110, ptr %r111
  %r112 = load ptr, ptr %r111
  %r113 = getelementptr inbounds i8, ptr %r112, i64 12
  %r114 = load i32, ptr %r113
  %r115 = zext i32 %r114 to i64
  %r116 = getelementptr inbounds i8, ptr %r112, i64 24
  %r117 = load ptr, ptr %r116
  store i64 0, ptr %r118
  br label %f_c_35
f_c_35:
  %r120 = load i64, ptr %r118
  %r121 = icmp slt i64 %r120, %r115
  br i1 %r121, label %f_b_36, label %f_e_38
f_b_36:
  %r122 = getelementptr inbounds i64, ptr %r117, i64 %r120
  %r123 = load i64, ptr %r122
  %r124 = inttoptr i64 %r123 to ptr
  store ptr %r124, ptr %r119
  %r125 = load ptr, ptr %r4
  %r126 = load ptr, ptr %r119
  call void @bs_inc_rc(ptr %r126)
  %r127 = ptrtoint ptr %r126 to i64
  %r128 = call ptr @bs_list_push(ptr %r125, i64 %r127)
  store ptr %r128, ptr %r4
  br label %f_s_37
f_s_37:
  %r129 = add i64 %r120, 1
  store i64 %r129, ptr %r118
  br label %f_c_35
f_e_38:
  %r130 = load ptr, ptr %r111
  call void @bs_dec_rc(ptr %r130)
  store i64 0, ptr %r107
  br label %if_x_34
if_e_33:
  %r131 = load ptr, ptr %r45
  %r132 = call i8 @bs_str_ends_with(ptr %r131, ptr @.str_13)
  %r133 = icmp ne i8 %r132, 0
  store i64 0, ptr %r134
  br i1 %r133, label %if_t_39, label %if_e_40
if_t_39:
  %r135 = load ptr, ptr %r4
  %r136 = load ptr, ptr %r99
  call void @bs_inc_rc(ptr %r136)
  %r137 = ptrtoint ptr %r136 to i64
  %r138 = call ptr @bs_list_push(ptr %r135, i64 %r137)
  store ptr %r138, ptr %r4
  store i64 0, ptr %r134
  br label %if_x_41
if_e_40:
  br label %if_x_41
if_x_41:
  %r139 = load i64, ptr %r134
  store i64 %r139, ptr %r107
  br label %if_x_34
if_x_34:
  %r140 = load i64, ptr %r107
  %r141 = load ptr, ptr %r103
  call void @bs_dec_rc(ptr %r141)
  %r142 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r142)
  br label %f_s_12
f_s_12:
  %r143 = add i64 %r46, 1
  store i64 %r143, ptr %r44
  br label %f_c_10
f_e_13:
  %r144 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r144)
  %r145 = load ptr, ptr %r37
  %r146 = icmp ne ptr %r145, %r144
  br i1 %r146, label %arc_d_42, label %arc_s_43
arc_d_42:
  call void @bs_dec_rc(ptr %r145)
  br label %arc_s_43
arc_s_43:
  %r147 = load ptr, ptr %r25
  %r148 = icmp ne ptr %r147, %r144
  br i1 %r148, label %arc_d_44, label %arc_s_45
arc_d_44:
  call void @bs_dec_rc(ptr %r147)
  br label %arc_s_45
arc_s_45:
  %r149 = load ptr, ptr %r4
  %r150 = icmp ne ptr %r149, %r144
  br i1 %r150, label %arc_d_46, label %arc_s_47
arc_d_46:
  call void @bs_dec_rc(ptr %r149)
  br label %arc_s_47
arc_s_47:
  ret ptr %r144

}

define internal ptr @bs_fn_boundaries_main_bs_find_clang_cmd() {
entry:
  %r1 = alloca ptr
  %r5 = alloca i64
  store ptr @.str_14, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i8 @bs_fs_exists(ptr %r2)
  %r4 = icmp ne i8 %r3, 0
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  %r6 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r6)
  ret ptr %r6
if_e_2:
  br label %if_x_3
if_x_3:
  %r7 = load i64, ptr %r5
  %r8 = inttoptr i64 %r7 to ptr
  ret ptr @.str_15

}

define internal ptr @bs_fn_boundaries_main_bs_find_lld_cmd() {
entry:
  %r1 = alloca ptr
  %r5 = alloca i64
  store ptr @.str_16, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i8 @bs_fs_exists(ptr %r2)
  %r4 = icmp ne i8 %r3, 0
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  %r6 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r6)
  ret ptr %r6
if_e_2:
  br label %if_x_3
if_x_3:
  %r7 = load i64, ptr %r5
  %r8 = inttoptr i64 %r7 to ptr
  ret ptr @.str_17

}

define internal ptr @bs_fn_boundaries_main_bs_find_rt_c(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca i64
  %r18 = alloca ptr
  %r23 = alloca ptr
  %r28 = alloca i64
  %r31 = alloca ptr
  %r35 = alloca i64
  %r54 = alloca ptr
  %r59 = alloca ptr
  %r64 = alloca i64
  %r67 = alloca ptr
  %r71 = alloca i64
  %r92 = alloca ptr
  %r97 = alloca ptr
  %r102 = alloca i64
  %r105 = alloca ptr
  %r109 = alloca i64
  store ptr %arg_root, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2, ptr @.str_18)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = call i8 @bs_fs_exists(ptr %r5)
  %r7 = icmp ne i8 %r6, 0
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  %r9 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r9)
  %r10 = load ptr, ptr %r4
  %r11 = icmp ne ptr %r10, %r9
  br i1 %r11, label %arc_d_4, label %arc_s_5
arc_d_4:
  call void @bs_dec_rc(ptr %r10)
  br label %arc_s_5
arc_s_5:
  ret ptr %r9
if_e_2:
  br label %if_x_3
if_x_3:
  %r12 = load i64, ptr %r8
  %r13 = inttoptr i64 %r12 to ptr
  %r14 = call ptr @bs_env_get(ptr @.str_19)
  %r15 = getelementptr inbounds i8, ptr %r14, i64 16
  %r16 = load i64, ptr %r15
  %r17 = icmp eq i64 %r16, 0
  br i1 %r17, label %coal_fb_6, label %coal_ok_7
coal_fb_6:
  store ptr @.str_4, ptr %r18
  br label %coal_end_8
coal_ok_7:
  %r19 = getelementptr inbounds i8, ptr %r14, i64 24
  %r20 = load i64, ptr %r19
  %r21 = inttoptr i64 %r20 to ptr
  store ptr %r21, ptr %r18
  br label %coal_end_8
coal_end_8:
  %r22 = load ptr, ptr %r18
  store ptr %r22, ptr %r23
  call void @bs_inc_rc(ptr %r22)
  %r24 = load ptr, ptr %r23
  %r25 = call i8 @bs_str_eq(ptr %r24, ptr @.str_4)
  %r26 = icmp ne i8 %r25, 0
  %r27 = xor i1 %r26, true
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_9, label %if_e_10
if_t_9:
  %r29 = load ptr, ptr %r23
  %r30 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r29, ptr @.str_20)
  store ptr %r30, ptr %r31
  %r32 = load ptr, ptr %r31
  %r33 = call i8 @bs_fs_exists(ptr %r32)
  %r34 = icmp ne i8 %r33, 0
  store i64 0, ptr %r35
  br i1 %r34, label %if_t_12, label %if_e_13
if_t_12:
  %r36 = load ptr, ptr %r31
  call void @bs_inc_rc(ptr %r36)
  %r37 = load ptr, ptr %r31
  %r38 = icmp ne ptr %r37, %r36
  br i1 %r38, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r37)
  br label %arc_s_16
arc_s_16:
  %r39 = load ptr, ptr %r23
  %r40 = icmp ne ptr %r39, %r36
  br i1 %r40, label %arc_d_17, label %arc_s_18
arc_d_17:
  call void @bs_dec_rc(ptr %r39)
  br label %arc_s_18
arc_s_18:
  %r41 = load ptr, ptr %r4
  %r42 = icmp ne ptr %r41, %r36
  br i1 %r42, label %arc_d_19, label %arc_s_20
arc_d_19:
  call void @bs_dec_rc(ptr %r41)
  br label %arc_s_20
arc_s_20:
  ret ptr %r36
if_e_13:
  br label %if_x_14
if_x_14:
  %r43 = load i64, ptr %r35
  %r44 = inttoptr i64 %r43 to ptr
  call void @bs_inc_rc(ptr %r44)
  %r45 = load ptr, ptr %r31
  %r46 = icmp ne ptr %r45, %r44
  br i1 %r46, label %arc_d_21, label %arc_s_22
arc_d_21:
  call void @bs_dec_rc(ptr %r45)
  br label %arc_s_22
arc_s_22:
  %r47 = ptrtoint ptr %r44 to i64
  store i64 %r47, ptr %r28
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r48 = load i64, ptr %r28
  %r49 = inttoptr i64 %r48 to ptr
  %r50 = call ptr @bs_env_get(ptr @.str_21)
  %r51 = getelementptr inbounds i8, ptr %r50, i64 16
  %r52 = load i64, ptr %r51
  %r53 = icmp eq i64 %r52, 0
  br i1 %r53, label %coal_fb_23, label %coal_ok_24
coal_fb_23:
  store ptr @.str_4, ptr %r54
  br label %coal_end_25
coal_ok_24:
  %r55 = getelementptr inbounds i8, ptr %r50, i64 24
  %r56 = load i64, ptr %r55
  %r57 = inttoptr i64 %r56 to ptr
  store ptr %r57, ptr %r54
  br label %coal_end_25
coal_end_25:
  %r58 = load ptr, ptr %r54
  store ptr %r58, ptr %r59
  call void @bs_inc_rc(ptr %r58)
  %r60 = load ptr, ptr %r59
  %r61 = call i8 @bs_str_eq(ptr %r60, ptr @.str_4)
  %r62 = icmp ne i8 %r61, 0
  %r63 = xor i1 %r62, true
  store i64 0, ptr %r64
  br i1 %r63, label %if_t_26, label %if_e_27
if_t_26:
  %r65 = load ptr, ptr %r59
  %r66 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r65, ptr @.str_22)
  store ptr %r66, ptr %r67
  %r68 = load ptr, ptr %r67
  %r69 = call i8 @bs_fs_exists(ptr %r68)
  %r70 = icmp ne i8 %r69, 0
  store i64 0, ptr %r71
  br i1 %r70, label %if_t_29, label %if_e_30
if_t_29:
  %r72 = load ptr, ptr %r67
  call void @bs_inc_rc(ptr %r72)
  %r73 = load ptr, ptr %r67
  %r74 = icmp ne ptr %r73, %r72
  br i1 %r74, label %arc_d_32, label %arc_s_33
arc_d_32:
  call void @bs_dec_rc(ptr %r73)
  br label %arc_s_33
arc_s_33:
  %r75 = load ptr, ptr %r59
  %r76 = icmp ne ptr %r75, %r72
  br i1 %r76, label %arc_d_34, label %arc_s_35
arc_d_34:
  call void @bs_dec_rc(ptr %r75)
  br label %arc_s_35
arc_s_35:
  %r77 = load ptr, ptr %r23
  %r78 = icmp ne ptr %r77, %r72
  br i1 %r78, label %arc_d_36, label %arc_s_37
arc_d_36:
  call void @bs_dec_rc(ptr %r77)
  br label %arc_s_37
arc_s_37:
  %r79 = load ptr, ptr %r4
  %r80 = icmp ne ptr %r79, %r72
  br i1 %r80, label %arc_d_38, label %arc_s_39
arc_d_38:
  call void @bs_dec_rc(ptr %r79)
  br label %arc_s_39
arc_s_39:
  ret ptr %r72
if_e_30:
  br label %if_x_31
if_x_31:
  %r81 = load i64, ptr %r71
  %r82 = inttoptr i64 %r81 to ptr
  call void @bs_inc_rc(ptr %r82)
  %r83 = load ptr, ptr %r67
  %r84 = icmp ne ptr %r83, %r82
  br i1 %r84, label %arc_d_40, label %arc_s_41
arc_d_40:
  call void @bs_dec_rc(ptr %r83)
  br label %arc_s_41
arc_s_41:
  %r85 = ptrtoint ptr %r82 to i64
  store i64 %r85, ptr %r64
  br label %if_x_28
if_e_27:
  br label %if_x_28
if_x_28:
  %r86 = load i64, ptr %r64
  %r87 = inttoptr i64 %r86 to ptr
  %r88 = call ptr @bs_env_get(ptr @.str_23)
  %r89 = getelementptr inbounds i8, ptr %r88, i64 16
  %r90 = load i64, ptr %r89
  %r91 = icmp eq i64 %r90, 0
  br i1 %r91, label %coal_fb_42, label %coal_ok_43
coal_fb_42:
  store ptr @.str_4, ptr %r92
  br label %coal_end_44
coal_ok_43:
  %r93 = getelementptr inbounds i8, ptr %r88, i64 24
  %r94 = load i64, ptr %r93
  %r95 = inttoptr i64 %r94 to ptr
  store ptr %r95, ptr %r92
  br label %coal_end_44
coal_end_44:
  %r96 = load ptr, ptr %r92
  store ptr %r96, ptr %r97
  call void @bs_inc_rc(ptr %r96)
  %r98 = load ptr, ptr %r97
  %r99 = call i8 @bs_str_eq(ptr %r98, ptr @.str_4)
  %r100 = icmp ne i8 %r99, 0
  %r101 = xor i1 %r100, true
  store i64 0, ptr %r102
  br i1 %r101, label %if_t_45, label %if_e_46
if_t_45:
  %r103 = load ptr, ptr %r97
  %r104 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r103, ptr @.str_22)
  store ptr %r104, ptr %r105
  %r106 = load ptr, ptr %r105
  %r107 = call i8 @bs_fs_exists(ptr %r106)
  %r108 = icmp ne i8 %r107, 0
  store i64 0, ptr %r109
  br i1 %r108, label %if_t_48, label %if_e_49
if_t_48:
  %r110 = load ptr, ptr %r105
  call void @bs_inc_rc(ptr %r110)
  %r111 = load ptr, ptr %r105
  %r112 = icmp ne ptr %r111, %r110
  br i1 %r112, label %arc_d_51, label %arc_s_52
arc_d_51:
  call void @bs_dec_rc(ptr %r111)
  br label %arc_s_52
arc_s_52:
  %r113 = load ptr, ptr %r97
  %r114 = icmp ne ptr %r113, %r110
  br i1 %r114, label %arc_d_53, label %arc_s_54
arc_d_53:
  call void @bs_dec_rc(ptr %r113)
  br label %arc_s_54
arc_s_54:
  %r115 = load ptr, ptr %r59
  %r116 = icmp ne ptr %r115, %r110
  br i1 %r116, label %arc_d_55, label %arc_s_56
arc_d_55:
  call void @bs_dec_rc(ptr %r115)
  br label %arc_s_56
arc_s_56:
  %r117 = load ptr, ptr %r23
  %r118 = icmp ne ptr %r117, %r110
  br i1 %r118, label %arc_d_57, label %arc_s_58
arc_d_57:
  call void @bs_dec_rc(ptr %r117)
  br label %arc_s_58
arc_s_58:
  %r119 = load ptr, ptr %r4
  %r120 = icmp ne ptr %r119, %r110
  br i1 %r120, label %arc_d_59, label %arc_s_60
arc_d_59:
  call void @bs_dec_rc(ptr %r119)
  br label %arc_s_60
arc_s_60:
  ret ptr %r110
if_e_49:
  br label %if_x_50
if_x_50:
  %r121 = load i64, ptr %r109
  %r122 = inttoptr i64 %r121 to ptr
  call void @bs_inc_rc(ptr %r122)
  %r123 = load ptr, ptr %r105
  %r124 = icmp ne ptr %r123, %r122
  br i1 %r124, label %arc_d_61, label %arc_s_62
arc_d_61:
  call void @bs_dec_rc(ptr %r123)
  br label %arc_s_62
arc_s_62:
  %r125 = ptrtoint ptr %r122 to i64
  store i64 %r125, ptr %r102
  br label %if_x_47
if_e_46:
  br label %if_x_47
if_x_47:
  %r126 = load i64, ptr %r102
  %r127 = inttoptr i64 %r126 to ptr
  %r128 = load ptr, ptr %r97
  %r129 = icmp ne ptr %r128, @.str_24
  br i1 %r129, label %arc_d_63, label %arc_s_64
arc_d_63:
  call void @bs_dec_rc(ptr %r128)
  br label %arc_s_64
arc_s_64:
  %r130 = load ptr, ptr %r59
  %r131 = icmp ne ptr %r130, @.str_24
  br i1 %r131, label %arc_d_65, label %arc_s_66
arc_d_65:
  call void @bs_dec_rc(ptr %r130)
  br label %arc_s_66
arc_s_66:
  %r132 = load ptr, ptr %r23
  %r133 = icmp ne ptr %r132, @.str_24
  br i1 %r133, label %arc_d_67, label %arc_s_68
arc_d_67:
  call void @bs_dec_rc(ptr %r132)
  br label %arc_s_68
arc_s_68:
  %r134 = load ptr, ptr %r4
  %r135 = icmp ne ptr %r134, @.str_24
  br i1 %r135, label %arc_d_69, label %arc_s_70
arc_d_69:
  call void @bs_dec_rc(ptr %r134)
  br label %arc_s_70
arc_s_70:
  ret ptr @.str_24

}

define internal ptr @bs_fn_boundaries_main_bs_find_rt_bs_dir(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca i64
  %r18 = alloca ptr
  %r23 = alloca ptr
  %r28 = alloca i64
  %r31 = alloca ptr
  %r35 = alloca i64
  %r54 = alloca ptr
  %r59 = alloca ptr
  %r64 = alloca i64
  %r67 = alloca ptr
  %r71 = alloca i64
  %r92 = alloca ptr
  %r97 = alloca ptr
  %r102 = alloca i64
  %r105 = alloca ptr
  %r109 = alloca i64
  %r130 = alloca i64
  store ptr %arg_root, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2, ptr @.str_25)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = call i8 @bs_fs_is_dir(ptr %r5)
  %r7 = icmp ne i8 %r6, 0
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  %r9 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r9)
  %r10 = load ptr, ptr %r4
  %r11 = icmp ne ptr %r10, %r9
  br i1 %r11, label %arc_d_4, label %arc_s_5
arc_d_4:
  call void @bs_dec_rc(ptr %r10)
  br label %arc_s_5
arc_s_5:
  ret ptr %r9
if_e_2:
  br label %if_x_3
if_x_3:
  %r12 = load i64, ptr %r8
  %r13 = inttoptr i64 %r12 to ptr
  %r14 = call ptr @bs_env_get(ptr @.str_19)
  %r15 = getelementptr inbounds i8, ptr %r14, i64 16
  %r16 = load i64, ptr %r15
  %r17 = icmp eq i64 %r16, 0
  br i1 %r17, label %coal_fb_6, label %coal_ok_7
coal_fb_6:
  store ptr @.str_4, ptr %r18
  br label %coal_end_8
coal_ok_7:
  %r19 = getelementptr inbounds i8, ptr %r14, i64 24
  %r20 = load i64, ptr %r19
  %r21 = inttoptr i64 %r20 to ptr
  store ptr %r21, ptr %r18
  br label %coal_end_8
coal_end_8:
  %r22 = load ptr, ptr %r18
  store ptr %r22, ptr %r23
  call void @bs_inc_rc(ptr %r22)
  %r24 = load ptr, ptr %r23
  %r25 = call i8 @bs_str_eq(ptr %r24, ptr @.str_4)
  %r26 = icmp ne i8 %r25, 0
  %r27 = xor i1 %r26, true
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_9, label %if_e_10
if_t_9:
  %r29 = load ptr, ptr %r23
  %r30 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r29, ptr @.str_26)
  store ptr %r30, ptr %r31
  %r32 = load ptr, ptr %r31
  %r33 = call i8 @bs_fs_is_dir(ptr %r32)
  %r34 = icmp ne i8 %r33, 0
  store i64 0, ptr %r35
  br i1 %r34, label %if_t_12, label %if_e_13
if_t_12:
  %r36 = load ptr, ptr %r31
  call void @bs_inc_rc(ptr %r36)
  %r37 = load ptr, ptr %r31
  %r38 = icmp ne ptr %r37, %r36
  br i1 %r38, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r37)
  br label %arc_s_16
arc_s_16:
  %r39 = load ptr, ptr %r23
  %r40 = icmp ne ptr %r39, %r36
  br i1 %r40, label %arc_d_17, label %arc_s_18
arc_d_17:
  call void @bs_dec_rc(ptr %r39)
  br label %arc_s_18
arc_s_18:
  %r41 = load ptr, ptr %r4
  %r42 = icmp ne ptr %r41, %r36
  br i1 %r42, label %arc_d_19, label %arc_s_20
arc_d_19:
  call void @bs_dec_rc(ptr %r41)
  br label %arc_s_20
arc_s_20:
  ret ptr %r36
if_e_13:
  br label %if_x_14
if_x_14:
  %r43 = load i64, ptr %r35
  %r44 = inttoptr i64 %r43 to ptr
  call void @bs_inc_rc(ptr %r44)
  %r45 = load ptr, ptr %r31
  %r46 = icmp ne ptr %r45, %r44
  br i1 %r46, label %arc_d_21, label %arc_s_22
arc_d_21:
  call void @bs_dec_rc(ptr %r45)
  br label %arc_s_22
arc_s_22:
  %r47 = ptrtoint ptr %r44 to i64
  store i64 %r47, ptr %r28
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r48 = load i64, ptr %r28
  %r49 = inttoptr i64 %r48 to ptr
  %r50 = call ptr @bs_env_get(ptr @.str_21)
  %r51 = getelementptr inbounds i8, ptr %r50, i64 16
  %r52 = load i64, ptr %r51
  %r53 = icmp eq i64 %r52, 0
  br i1 %r53, label %coal_fb_23, label %coal_ok_24
coal_fb_23:
  store ptr @.str_4, ptr %r54
  br label %coal_end_25
coal_ok_24:
  %r55 = getelementptr inbounds i8, ptr %r50, i64 24
  %r56 = load i64, ptr %r55
  %r57 = inttoptr i64 %r56 to ptr
  store ptr %r57, ptr %r54
  br label %coal_end_25
coal_end_25:
  %r58 = load ptr, ptr %r54
  store ptr %r58, ptr %r59
  call void @bs_inc_rc(ptr %r58)
  %r60 = load ptr, ptr %r59
  %r61 = call i8 @bs_str_eq(ptr %r60, ptr @.str_4)
  %r62 = icmp ne i8 %r61, 0
  %r63 = xor i1 %r62, true
  store i64 0, ptr %r64
  br i1 %r63, label %if_t_26, label %if_e_27
if_t_26:
  %r65 = load ptr, ptr %r59
  %r66 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r65, ptr @.str_27)
  store ptr %r66, ptr %r67
  %r68 = load ptr, ptr %r67
  %r69 = call i8 @bs_fs_is_dir(ptr %r68)
  %r70 = icmp ne i8 %r69, 0
  store i64 0, ptr %r71
  br i1 %r70, label %if_t_29, label %if_e_30
if_t_29:
  %r72 = load ptr, ptr %r67
  call void @bs_inc_rc(ptr %r72)
  %r73 = load ptr, ptr %r67
  %r74 = icmp ne ptr %r73, %r72
  br i1 %r74, label %arc_d_32, label %arc_s_33
arc_d_32:
  call void @bs_dec_rc(ptr %r73)
  br label %arc_s_33
arc_s_33:
  %r75 = load ptr, ptr %r59
  %r76 = icmp ne ptr %r75, %r72
  br i1 %r76, label %arc_d_34, label %arc_s_35
arc_d_34:
  call void @bs_dec_rc(ptr %r75)
  br label %arc_s_35
arc_s_35:
  %r77 = load ptr, ptr %r23
  %r78 = icmp ne ptr %r77, %r72
  br i1 %r78, label %arc_d_36, label %arc_s_37
arc_d_36:
  call void @bs_dec_rc(ptr %r77)
  br label %arc_s_37
arc_s_37:
  %r79 = load ptr, ptr %r4
  %r80 = icmp ne ptr %r79, %r72
  br i1 %r80, label %arc_d_38, label %arc_s_39
arc_d_38:
  call void @bs_dec_rc(ptr %r79)
  br label %arc_s_39
arc_s_39:
  ret ptr %r72
if_e_30:
  br label %if_x_31
if_x_31:
  %r81 = load i64, ptr %r71
  %r82 = inttoptr i64 %r81 to ptr
  call void @bs_inc_rc(ptr %r82)
  %r83 = load ptr, ptr %r67
  %r84 = icmp ne ptr %r83, %r82
  br i1 %r84, label %arc_d_40, label %arc_s_41
arc_d_40:
  call void @bs_dec_rc(ptr %r83)
  br label %arc_s_41
arc_s_41:
  %r85 = ptrtoint ptr %r82 to i64
  store i64 %r85, ptr %r64
  br label %if_x_28
if_e_27:
  br label %if_x_28
if_x_28:
  %r86 = load i64, ptr %r64
  %r87 = inttoptr i64 %r86 to ptr
  %r88 = call ptr @bs_env_get(ptr @.str_23)
  %r89 = getelementptr inbounds i8, ptr %r88, i64 16
  %r90 = load i64, ptr %r89
  %r91 = icmp eq i64 %r90, 0
  br i1 %r91, label %coal_fb_42, label %coal_ok_43
coal_fb_42:
  store ptr @.str_4, ptr %r92
  br label %coal_end_44
coal_ok_43:
  %r93 = getelementptr inbounds i8, ptr %r88, i64 24
  %r94 = load i64, ptr %r93
  %r95 = inttoptr i64 %r94 to ptr
  store ptr %r95, ptr %r92
  br label %coal_end_44
coal_end_44:
  %r96 = load ptr, ptr %r92
  store ptr %r96, ptr %r97
  call void @bs_inc_rc(ptr %r96)
  %r98 = load ptr, ptr %r97
  %r99 = call i8 @bs_str_eq(ptr %r98, ptr @.str_4)
  %r100 = icmp ne i8 %r99, 0
  %r101 = xor i1 %r100, true
  store i64 0, ptr %r102
  br i1 %r101, label %if_t_45, label %if_e_46
if_t_45:
  %r103 = load ptr, ptr %r97
  %r104 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r103, ptr @.str_27)
  store ptr %r104, ptr %r105
  %r106 = load ptr, ptr %r105
  %r107 = call i8 @bs_fs_is_dir(ptr %r106)
  %r108 = icmp ne i8 %r107, 0
  store i64 0, ptr %r109
  br i1 %r108, label %if_t_48, label %if_e_49
if_t_48:
  %r110 = load ptr, ptr %r105
  call void @bs_inc_rc(ptr %r110)
  %r111 = load ptr, ptr %r105
  %r112 = icmp ne ptr %r111, %r110
  br i1 %r112, label %arc_d_51, label %arc_s_52
arc_d_51:
  call void @bs_dec_rc(ptr %r111)
  br label %arc_s_52
arc_s_52:
  %r113 = load ptr, ptr %r97
  %r114 = icmp ne ptr %r113, %r110
  br i1 %r114, label %arc_d_53, label %arc_s_54
arc_d_53:
  call void @bs_dec_rc(ptr %r113)
  br label %arc_s_54
arc_s_54:
  %r115 = load ptr, ptr %r59
  %r116 = icmp ne ptr %r115, %r110
  br i1 %r116, label %arc_d_55, label %arc_s_56
arc_d_55:
  call void @bs_dec_rc(ptr %r115)
  br label %arc_s_56
arc_s_56:
  %r117 = load ptr, ptr %r23
  %r118 = icmp ne ptr %r117, %r110
  br i1 %r118, label %arc_d_57, label %arc_s_58
arc_d_57:
  call void @bs_dec_rc(ptr %r117)
  br label %arc_s_58
arc_s_58:
  %r119 = load ptr, ptr %r4
  %r120 = icmp ne ptr %r119, %r110
  br i1 %r120, label %arc_d_59, label %arc_s_60
arc_d_59:
  call void @bs_dec_rc(ptr %r119)
  br label %arc_s_60
arc_s_60:
  ret ptr %r110
if_e_49:
  br label %if_x_50
if_x_50:
  %r121 = load i64, ptr %r109
  %r122 = inttoptr i64 %r121 to ptr
  call void @bs_inc_rc(ptr %r122)
  %r123 = load ptr, ptr %r105
  %r124 = icmp ne ptr %r123, %r122
  br i1 %r124, label %arc_d_61, label %arc_s_62
arc_d_61:
  call void @bs_dec_rc(ptr %r123)
  br label %arc_s_62
arc_s_62:
  %r125 = ptrtoint ptr %r122 to i64
  store i64 %r125, ptr %r102
  br label %if_x_47
if_e_46:
  br label %if_x_47
if_x_47:
  %r126 = load i64, ptr %r102
  %r127 = inttoptr i64 %r126 to ptr
  %r128 = call i8 @bs_fs_is_dir(ptr @.str_28)
  %r129 = icmp ne i8 %r128, 0
  store i64 0, ptr %r130
  br i1 %r129, label %if_t_63, label %if_e_64
if_t_63:
  %r131 = load ptr, ptr %r97
  %r132 = icmp ne ptr %r131, @.str_28
  br i1 %r132, label %arc_d_66, label %arc_s_67
arc_d_66:
  call void @bs_dec_rc(ptr %r131)
  br label %arc_s_67
arc_s_67:
  %r133 = load ptr, ptr %r59
  %r134 = icmp ne ptr %r133, @.str_28
  br i1 %r134, label %arc_d_68, label %arc_s_69
arc_d_68:
  call void @bs_dec_rc(ptr %r133)
  br label %arc_s_69
arc_s_69:
  %r135 = load ptr, ptr %r23
  %r136 = icmp ne ptr %r135, @.str_28
  br i1 %r136, label %arc_d_70, label %arc_s_71
arc_d_70:
  call void @bs_dec_rc(ptr %r135)
  br label %arc_s_71
arc_s_71:
  %r137 = load ptr, ptr %r4
  %r138 = icmp ne ptr %r137, @.str_28
  br i1 %r138, label %arc_d_72, label %arc_s_73
arc_d_72:
  call void @bs_dec_rc(ptr %r137)
  br label %arc_s_73
arc_s_73:
  ret ptr @.str_28
if_e_64:
  br label %if_x_65
if_x_65:
  %r139 = load i64, ptr %r130
  %r140 = inttoptr i64 %r139 to ptr
  %r141 = load ptr, ptr %r97
  %r142 = icmp ne ptr %r141, @.str_4
  br i1 %r142, label %arc_d_74, label %arc_s_75
arc_d_74:
  call void @bs_dec_rc(ptr %r141)
  br label %arc_s_75
arc_s_75:
  %r143 = load ptr, ptr %r59
  %r144 = icmp ne ptr %r143, @.str_4
  br i1 %r144, label %arc_d_76, label %arc_s_77
arc_d_76:
  call void @bs_dec_rc(ptr %r143)
  br label %arc_s_77
arc_s_77:
  %r145 = load ptr, ptr %r23
  %r146 = icmp ne ptr %r145, @.str_4
  br i1 %r146, label %arc_d_78, label %arc_s_79
arc_d_78:
  call void @bs_dec_rc(ptr %r145)
  br label %arc_s_79
arc_s_79:
  %r147 = load ptr, ptr %r4
  %r148 = icmp ne ptr %r147, @.str_4
  br i1 %r148, label %arc_d_80, label %arc_s_81
arc_d_80:
  call void @bs_dec_rc(ptr %r147)
  br label %arc_s_81
arc_s_81:
  ret ptr @.str_4

}

define internal ptr @bs_fn_boundaries_main_bs_find_rt_wasm_c(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca i64
  %r18 = alloca ptr
  %r23 = alloca ptr
  %r28 = alloca i64
  %r31 = alloca ptr
  %r35 = alloca i64
  %r54 = alloca ptr
  %r59 = alloca ptr
  %r64 = alloca i64
  %r67 = alloca ptr
  %r71 = alloca i64
  %r92 = alloca ptr
  %r97 = alloca ptr
  %r102 = alloca i64
  %r105 = alloca ptr
  %r109 = alloca i64
  store ptr %arg_root, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2, ptr @.str_29)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = call i8 @bs_fs_exists(ptr %r5)
  %r7 = icmp ne i8 %r6, 0
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  %r9 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r9)
  %r10 = load ptr, ptr %r4
  %r11 = icmp ne ptr %r10, %r9
  br i1 %r11, label %arc_d_4, label %arc_s_5
arc_d_4:
  call void @bs_dec_rc(ptr %r10)
  br label %arc_s_5
arc_s_5:
  ret ptr %r9
if_e_2:
  br label %if_x_3
if_x_3:
  %r12 = load i64, ptr %r8
  %r13 = inttoptr i64 %r12 to ptr
  %r14 = call ptr @bs_env_get(ptr @.str_19)
  %r15 = getelementptr inbounds i8, ptr %r14, i64 16
  %r16 = load i64, ptr %r15
  %r17 = icmp eq i64 %r16, 0
  br i1 %r17, label %coal_fb_6, label %coal_ok_7
coal_fb_6:
  store ptr @.str_4, ptr %r18
  br label %coal_end_8
coal_ok_7:
  %r19 = getelementptr inbounds i8, ptr %r14, i64 24
  %r20 = load i64, ptr %r19
  %r21 = inttoptr i64 %r20 to ptr
  store ptr %r21, ptr %r18
  br label %coal_end_8
coal_end_8:
  %r22 = load ptr, ptr %r18
  store ptr %r22, ptr %r23
  call void @bs_inc_rc(ptr %r22)
  %r24 = load ptr, ptr %r23
  %r25 = call i8 @bs_str_eq(ptr %r24, ptr @.str_4)
  %r26 = icmp ne i8 %r25, 0
  %r27 = xor i1 %r26, true
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_9, label %if_e_10
if_t_9:
  %r29 = load ptr, ptr %r23
  %r30 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r29, ptr @.str_30)
  store ptr %r30, ptr %r31
  %r32 = load ptr, ptr %r31
  %r33 = call i8 @bs_fs_exists(ptr %r32)
  %r34 = icmp ne i8 %r33, 0
  store i64 0, ptr %r35
  br i1 %r34, label %if_t_12, label %if_e_13
if_t_12:
  %r36 = load ptr, ptr %r31
  call void @bs_inc_rc(ptr %r36)
  %r37 = load ptr, ptr %r31
  %r38 = icmp ne ptr %r37, %r36
  br i1 %r38, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r37)
  br label %arc_s_16
arc_s_16:
  %r39 = load ptr, ptr %r23
  %r40 = icmp ne ptr %r39, %r36
  br i1 %r40, label %arc_d_17, label %arc_s_18
arc_d_17:
  call void @bs_dec_rc(ptr %r39)
  br label %arc_s_18
arc_s_18:
  %r41 = load ptr, ptr %r4
  %r42 = icmp ne ptr %r41, %r36
  br i1 %r42, label %arc_d_19, label %arc_s_20
arc_d_19:
  call void @bs_dec_rc(ptr %r41)
  br label %arc_s_20
arc_s_20:
  ret ptr %r36
if_e_13:
  br label %if_x_14
if_x_14:
  %r43 = load i64, ptr %r35
  %r44 = inttoptr i64 %r43 to ptr
  call void @bs_inc_rc(ptr %r44)
  %r45 = load ptr, ptr %r31
  %r46 = icmp ne ptr %r45, %r44
  br i1 %r46, label %arc_d_21, label %arc_s_22
arc_d_21:
  call void @bs_dec_rc(ptr %r45)
  br label %arc_s_22
arc_s_22:
  %r47 = ptrtoint ptr %r44 to i64
  store i64 %r47, ptr %r28
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r48 = load i64, ptr %r28
  %r49 = inttoptr i64 %r48 to ptr
  %r50 = call ptr @bs_env_get(ptr @.str_21)
  %r51 = getelementptr inbounds i8, ptr %r50, i64 16
  %r52 = load i64, ptr %r51
  %r53 = icmp eq i64 %r52, 0
  br i1 %r53, label %coal_fb_23, label %coal_ok_24
coal_fb_23:
  store ptr @.str_4, ptr %r54
  br label %coal_end_25
coal_ok_24:
  %r55 = getelementptr inbounds i8, ptr %r50, i64 24
  %r56 = load i64, ptr %r55
  %r57 = inttoptr i64 %r56 to ptr
  store ptr %r57, ptr %r54
  br label %coal_end_25
coal_end_25:
  %r58 = load ptr, ptr %r54
  store ptr %r58, ptr %r59
  call void @bs_inc_rc(ptr %r58)
  %r60 = load ptr, ptr %r59
  %r61 = call i8 @bs_str_eq(ptr %r60, ptr @.str_4)
  %r62 = icmp ne i8 %r61, 0
  %r63 = xor i1 %r62, true
  store i64 0, ptr %r64
  br i1 %r63, label %if_t_26, label %if_e_27
if_t_26:
  %r65 = load ptr, ptr %r59
  %r66 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r65, ptr @.str_31)
  store ptr %r66, ptr %r67
  %r68 = load ptr, ptr %r67
  %r69 = call i8 @bs_fs_exists(ptr %r68)
  %r70 = icmp ne i8 %r69, 0
  store i64 0, ptr %r71
  br i1 %r70, label %if_t_29, label %if_e_30
if_t_29:
  %r72 = load ptr, ptr %r67
  call void @bs_inc_rc(ptr %r72)
  %r73 = load ptr, ptr %r67
  %r74 = icmp ne ptr %r73, %r72
  br i1 %r74, label %arc_d_32, label %arc_s_33
arc_d_32:
  call void @bs_dec_rc(ptr %r73)
  br label %arc_s_33
arc_s_33:
  %r75 = load ptr, ptr %r59
  %r76 = icmp ne ptr %r75, %r72
  br i1 %r76, label %arc_d_34, label %arc_s_35
arc_d_34:
  call void @bs_dec_rc(ptr %r75)
  br label %arc_s_35
arc_s_35:
  %r77 = load ptr, ptr %r23
  %r78 = icmp ne ptr %r77, %r72
  br i1 %r78, label %arc_d_36, label %arc_s_37
arc_d_36:
  call void @bs_dec_rc(ptr %r77)
  br label %arc_s_37
arc_s_37:
  %r79 = load ptr, ptr %r4
  %r80 = icmp ne ptr %r79, %r72
  br i1 %r80, label %arc_d_38, label %arc_s_39
arc_d_38:
  call void @bs_dec_rc(ptr %r79)
  br label %arc_s_39
arc_s_39:
  ret ptr %r72
if_e_30:
  br label %if_x_31
if_x_31:
  %r81 = load i64, ptr %r71
  %r82 = inttoptr i64 %r81 to ptr
  call void @bs_inc_rc(ptr %r82)
  %r83 = load ptr, ptr %r67
  %r84 = icmp ne ptr %r83, %r82
  br i1 %r84, label %arc_d_40, label %arc_s_41
arc_d_40:
  call void @bs_dec_rc(ptr %r83)
  br label %arc_s_41
arc_s_41:
  %r85 = ptrtoint ptr %r82 to i64
  store i64 %r85, ptr %r64
  br label %if_x_28
if_e_27:
  br label %if_x_28
if_x_28:
  %r86 = load i64, ptr %r64
  %r87 = inttoptr i64 %r86 to ptr
  %r88 = call ptr @bs_env_get(ptr @.str_23)
  %r89 = getelementptr inbounds i8, ptr %r88, i64 16
  %r90 = load i64, ptr %r89
  %r91 = icmp eq i64 %r90, 0
  br i1 %r91, label %coal_fb_42, label %coal_ok_43
coal_fb_42:
  store ptr @.str_4, ptr %r92
  br label %coal_end_44
coal_ok_43:
  %r93 = getelementptr inbounds i8, ptr %r88, i64 24
  %r94 = load i64, ptr %r93
  %r95 = inttoptr i64 %r94 to ptr
  store ptr %r95, ptr %r92
  br label %coal_end_44
coal_end_44:
  %r96 = load ptr, ptr %r92
  store ptr %r96, ptr %r97
  call void @bs_inc_rc(ptr %r96)
  %r98 = load ptr, ptr %r97
  %r99 = call i8 @bs_str_eq(ptr %r98, ptr @.str_4)
  %r100 = icmp ne i8 %r99, 0
  %r101 = xor i1 %r100, true
  store i64 0, ptr %r102
  br i1 %r101, label %if_t_45, label %if_e_46
if_t_45:
  %r103 = load ptr, ptr %r97
  %r104 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r103, ptr @.str_31)
  store ptr %r104, ptr %r105
  %r106 = load ptr, ptr %r105
  %r107 = call i8 @bs_fs_exists(ptr %r106)
  %r108 = icmp ne i8 %r107, 0
  store i64 0, ptr %r109
  br i1 %r108, label %if_t_48, label %if_e_49
if_t_48:
  %r110 = load ptr, ptr %r105
  call void @bs_inc_rc(ptr %r110)
  %r111 = load ptr, ptr %r105
  %r112 = icmp ne ptr %r111, %r110
  br i1 %r112, label %arc_d_51, label %arc_s_52
arc_d_51:
  call void @bs_dec_rc(ptr %r111)
  br label %arc_s_52
arc_s_52:
  %r113 = load ptr, ptr %r97
  %r114 = icmp ne ptr %r113, %r110
  br i1 %r114, label %arc_d_53, label %arc_s_54
arc_d_53:
  call void @bs_dec_rc(ptr %r113)
  br label %arc_s_54
arc_s_54:
  %r115 = load ptr, ptr %r59
  %r116 = icmp ne ptr %r115, %r110
  br i1 %r116, label %arc_d_55, label %arc_s_56
arc_d_55:
  call void @bs_dec_rc(ptr %r115)
  br label %arc_s_56
arc_s_56:
  %r117 = load ptr, ptr %r23
  %r118 = icmp ne ptr %r117, %r110
  br i1 %r118, label %arc_d_57, label %arc_s_58
arc_d_57:
  call void @bs_dec_rc(ptr %r117)
  br label %arc_s_58
arc_s_58:
  %r119 = load ptr, ptr %r4
  %r120 = icmp ne ptr %r119, %r110
  br i1 %r120, label %arc_d_59, label %arc_s_60
arc_d_59:
  call void @bs_dec_rc(ptr %r119)
  br label %arc_s_60
arc_s_60:
  ret ptr %r110
if_e_49:
  br label %if_x_50
if_x_50:
  %r121 = load i64, ptr %r109
  %r122 = inttoptr i64 %r121 to ptr
  call void @bs_inc_rc(ptr %r122)
  %r123 = load ptr, ptr %r105
  %r124 = icmp ne ptr %r123, %r122
  br i1 %r124, label %arc_d_61, label %arc_s_62
arc_d_61:
  call void @bs_dec_rc(ptr %r123)
  br label %arc_s_62
arc_s_62:
  %r125 = ptrtoint ptr %r122 to i64
  store i64 %r125, ptr %r102
  br label %if_x_47
if_e_46:
  br label %if_x_47
if_x_47:
  %r126 = load i64, ptr %r102
  %r127 = inttoptr i64 %r126 to ptr
  %r128 = load ptr, ptr %r97
  %r129 = icmp ne ptr %r128, @.str_32
  br i1 %r129, label %arc_d_63, label %arc_s_64
arc_d_63:
  call void @bs_dec_rc(ptr %r128)
  br label %arc_s_64
arc_s_64:
  %r130 = load ptr, ptr %r59
  %r131 = icmp ne ptr %r130, @.str_32
  br i1 %r131, label %arc_d_65, label %arc_s_66
arc_d_65:
  call void @bs_dec_rc(ptr %r130)
  br label %arc_s_66
arc_s_66:
  %r132 = load ptr, ptr %r23
  %r133 = icmp ne ptr %r132, @.str_32
  br i1 %r133, label %arc_d_67, label %arc_s_68
arc_d_67:
  call void @bs_dec_rc(ptr %r132)
  br label %arc_s_68
arc_s_68:
  %r134 = load ptr, ptr %r4
  %r135 = icmp ne ptr %r134, @.str_32
  br i1 %r135, label %arc_d_69, label %arc_s_70
arc_d_69:
  call void @bs_dec_rc(ptr %r134)
  br label %arc_s_70
arc_s_70:
  ret ptr @.str_32

}

define internal ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r13 = alloca i64
  %r14 = alloca ptr
  %r27 = alloca ptr
  %r32 = alloca ptr
  store ptr %arg_root, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r2, ptr @.str_4)
  store ptr %r3, ptr %r4
  %r5 = call ptr @bs_list_alloc(i64 0)
  store ptr %r5, ptr %r6
  %r7 = load ptr, ptr %r4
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
  %r20 = load ptr, ptr %r1
  %r21 = load ptr, ptr %r14
  %r22 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r20, ptr %r21)
  %r23 = call ptr @bs_fs_read(ptr %r22)
  %r24 = getelementptr inbounds i8, ptr %r23, i64 16
  %r25 = load i64, ptr %r24
  %r26 = icmp eq i64 %r25, 0
  br i1 %r26, label %coal_fb_5, label %coal_ok_6
coal_fb_5:
  store ptr @.str_4, ptr %r27
  br label %coal_end_7
coal_ok_6:
  %r28 = getelementptr inbounds i8, ptr %r23, i64 24
  %r29 = load i64, ptr %r28
  %r30 = inttoptr i64 %r29 to ptr
  store ptr %r30, ptr %r27
  br label %coal_end_7
coal_end_7:
  %r31 = load ptr, ptr %r27
  store ptr %r31, ptr %r32
  call void @bs_inc_rc(ptr %r31)
  %r33 = load ptr, ptr %r6
  %r34 = load ptr, ptr %r14
  %r35 = load ptr, ptr %r32
  %r36 = call ptr @bs_fn_core_parser_bs_parse_module_summary(ptr %r34, ptr %r35)
  call void @bs_inc_rc(ptr %r36)
  %r37 = ptrtoint ptr %r36 to i64
  %r38 = call ptr @bs_list_push(ptr %r33, i64 %r37)
  store ptr %r38, ptr %r6
  %r39 = load ptr, ptr %r32
  call void @bs_dec_rc(ptr %r39)
  br label %f_s_3
f_s_3:
  %r40 = add i64 %r15, 1
  store i64 %r40, ptr %r13
  br label %f_c_1
f_e_4:
  %r41 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r41)
  %r42 = load ptr, ptr %r6
  %r43 = icmp ne ptr %r42, %r41
  br i1 %r43, label %arc_d_8, label %arc_s_9
arc_d_8:
  call void @bs_dec_rc(ptr %r42)
  br label %arc_s_9
arc_s_9:
  %r44 = load ptr, ptr %r4
  %r45 = icmp ne ptr %r44, %r41
  br i1 %r45, label %arc_d_10, label %arc_s_11
arc_d_10:
  call void @bs_dec_rc(ptr %r44)
  br label %arc_s_11
arc_s_11:
  ret ptr %r41

}

define internal ptr @bs_fn_boundaries_main_bs_find_stdlib_dir(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca i64
  %r18 = alloca ptr
  %r23 = alloca ptr
  %r24 = alloca i1
  %r33 = alloca i64
  %r45 = alloca ptr
  %r50 = alloca ptr
  %r55 = alloca i64
  %r58 = alloca ptr
  %r62 = alloca i64
  %r83 = alloca ptr
  %r88 = alloca ptr
  %r93 = alloca i64
  %r96 = alloca ptr
  %r100 = alloca i64
  store ptr %arg_root, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2, ptr @.str_10)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = call i8 @bs_fs_is_dir(ptr %r5)
  %r7 = icmp ne i8 %r6, 0
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  %r9 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r9)
  %r10 = load ptr, ptr %r4
  %r11 = icmp ne ptr %r10, %r9
  br i1 %r11, label %arc_d_4, label %arc_s_5
arc_d_4:
  call void @bs_dec_rc(ptr %r10)
  br label %arc_s_5
arc_s_5:
  ret ptr %r9
if_e_2:
  br label %if_x_3
if_x_3:
  %r12 = load i64, ptr %r8
  %r13 = inttoptr i64 %r12 to ptr
  %r14 = call ptr @bs_env_get(ptr @.str_33)
  %r15 = getelementptr inbounds i8, ptr %r14, i64 16
  %r16 = load i64, ptr %r15
  %r17 = icmp eq i64 %r16, 0
  br i1 %r17, label %coal_fb_6, label %coal_ok_7
coal_fb_6:
  store ptr @.str_4, ptr %r18
  br label %coal_end_8
coal_ok_7:
  %r19 = getelementptr inbounds i8, ptr %r14, i64 24
  %r20 = load i64, ptr %r19
  %r21 = inttoptr i64 %r20 to ptr
  store ptr %r21, ptr %r18
  br label %coal_end_8
coal_end_8:
  %r22 = load ptr, ptr %r18
  store ptr %r22, ptr %r23
  call void @bs_inc_rc(ptr %r22)
  %r25 = load ptr, ptr %r23
  %r26 = call i8 @bs_str_eq(ptr %r25, ptr @.str_4)
  %r27 = icmp ne i8 %r26, 0
  %r28 = xor i1 %r27, true
  store i1 %r28, ptr %r24
  br i1 %r28, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r29 = load ptr, ptr %r23
  %r30 = call i8 @bs_fs_is_dir(ptr %r29)
  %r31 = icmp ne i8 %r30, 0
  store i1 %r31, ptr %r24
  br label %sc_end_10
sc_end_10:
  %r32 = load i1, ptr %r24
  store i64 0, ptr %r33
  br i1 %r32, label %if_t_11, label %if_e_12
if_t_11:
  %r34 = load ptr, ptr %r23
  call void @bs_inc_rc(ptr %r34)
  %r35 = load ptr, ptr %r23
  %r36 = icmp ne ptr %r35, %r34
  br i1 %r36, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r35)
  br label %arc_s_15
arc_s_15:
  %r37 = load ptr, ptr %r4
  %r38 = icmp ne ptr %r37, %r34
  br i1 %r38, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r37)
  br label %arc_s_17
arc_s_17:
  ret ptr %r34
if_e_12:
  br label %if_x_13
if_x_13:
  %r39 = load i64, ptr %r33
  %r40 = inttoptr i64 %r39 to ptr
  %r41 = call ptr @bs_env_get(ptr @.str_21)
  %r42 = getelementptr inbounds i8, ptr %r41, i64 16
  %r43 = load i64, ptr %r42
  %r44 = icmp eq i64 %r43, 0
  br i1 %r44, label %coal_fb_18, label %coal_ok_19
coal_fb_18:
  store ptr @.str_4, ptr %r45
  br label %coal_end_20
coal_ok_19:
  %r46 = getelementptr inbounds i8, ptr %r41, i64 24
  %r47 = load i64, ptr %r46
  %r48 = inttoptr i64 %r47 to ptr
  store ptr %r48, ptr %r45
  br label %coal_end_20
coal_end_20:
  %r49 = load ptr, ptr %r45
  store ptr %r49, ptr %r50
  call void @bs_inc_rc(ptr %r49)
  %r51 = load ptr, ptr %r50
  %r52 = call i8 @bs_str_eq(ptr %r51, ptr @.str_4)
  %r53 = icmp ne i8 %r52, 0
  %r54 = xor i1 %r53, true
  store i64 0, ptr %r55
  br i1 %r54, label %if_t_21, label %if_e_22
if_t_21:
  %r56 = load ptr, ptr %r50
  %r57 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r56, ptr @.str_34)
  store ptr %r57, ptr %r58
  %r59 = load ptr, ptr %r58
  %r60 = call i8 @bs_fs_is_dir(ptr %r59)
  %r61 = icmp ne i8 %r60, 0
  store i64 0, ptr %r62
  br i1 %r61, label %if_t_24, label %if_e_25
if_t_24:
  %r63 = load ptr, ptr %r58
  call void @bs_inc_rc(ptr %r63)
  %r64 = load ptr, ptr %r58
  %r65 = icmp ne ptr %r64, %r63
  br i1 %r65, label %arc_d_27, label %arc_s_28
arc_d_27:
  call void @bs_dec_rc(ptr %r64)
  br label %arc_s_28
arc_s_28:
  %r66 = load ptr, ptr %r50
  %r67 = icmp ne ptr %r66, %r63
  br i1 %r67, label %arc_d_29, label %arc_s_30
arc_d_29:
  call void @bs_dec_rc(ptr %r66)
  br label %arc_s_30
arc_s_30:
  %r68 = load ptr, ptr %r23
  %r69 = icmp ne ptr %r68, %r63
  br i1 %r69, label %arc_d_31, label %arc_s_32
arc_d_31:
  call void @bs_dec_rc(ptr %r68)
  br label %arc_s_32
arc_s_32:
  %r70 = load ptr, ptr %r4
  %r71 = icmp ne ptr %r70, %r63
  br i1 %r71, label %arc_d_33, label %arc_s_34
arc_d_33:
  call void @bs_dec_rc(ptr %r70)
  br label %arc_s_34
arc_s_34:
  ret ptr %r63
if_e_25:
  br label %if_x_26
if_x_26:
  %r72 = load i64, ptr %r62
  %r73 = inttoptr i64 %r72 to ptr
  call void @bs_inc_rc(ptr %r73)
  %r74 = load ptr, ptr %r58
  %r75 = icmp ne ptr %r74, %r73
  br i1 %r75, label %arc_d_35, label %arc_s_36
arc_d_35:
  call void @bs_dec_rc(ptr %r74)
  br label %arc_s_36
arc_s_36:
  %r76 = ptrtoint ptr %r73 to i64
  store i64 %r76, ptr %r55
  br label %if_x_23
if_e_22:
  br label %if_x_23
if_x_23:
  %r77 = load i64, ptr %r55
  %r78 = inttoptr i64 %r77 to ptr
  %r79 = call ptr @bs_env_get(ptr @.str_23)
  %r80 = getelementptr inbounds i8, ptr %r79, i64 16
  %r81 = load i64, ptr %r80
  %r82 = icmp eq i64 %r81, 0
  br i1 %r82, label %coal_fb_37, label %coal_ok_38
coal_fb_37:
  store ptr @.str_4, ptr %r83
  br label %coal_end_39
coal_ok_38:
  %r84 = getelementptr inbounds i8, ptr %r79, i64 24
  %r85 = load i64, ptr %r84
  %r86 = inttoptr i64 %r85 to ptr
  store ptr %r86, ptr %r83
  br label %coal_end_39
coal_end_39:
  %r87 = load ptr, ptr %r83
  store ptr %r87, ptr %r88
  call void @bs_inc_rc(ptr %r87)
  %r89 = load ptr, ptr %r88
  %r90 = call i8 @bs_str_eq(ptr %r89, ptr @.str_4)
  %r91 = icmp ne i8 %r90, 0
  %r92 = xor i1 %r91, true
  store i64 0, ptr %r93
  br i1 %r92, label %if_t_40, label %if_e_41
if_t_40:
  %r94 = load ptr, ptr %r88
  %r95 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r94, ptr @.str_34)
  store ptr %r95, ptr %r96
  %r97 = load ptr, ptr %r96
  %r98 = call i8 @bs_fs_is_dir(ptr %r97)
  %r99 = icmp ne i8 %r98, 0
  store i64 0, ptr %r100
  br i1 %r99, label %if_t_43, label %if_e_44
if_t_43:
  %r101 = load ptr, ptr %r96
  call void @bs_inc_rc(ptr %r101)
  %r102 = load ptr, ptr %r96
  %r103 = icmp ne ptr %r102, %r101
  br i1 %r103, label %arc_d_46, label %arc_s_47
arc_d_46:
  call void @bs_dec_rc(ptr %r102)
  br label %arc_s_47
arc_s_47:
  %r104 = load ptr, ptr %r88
  %r105 = icmp ne ptr %r104, %r101
  br i1 %r105, label %arc_d_48, label %arc_s_49
arc_d_48:
  call void @bs_dec_rc(ptr %r104)
  br label %arc_s_49
arc_s_49:
  %r106 = load ptr, ptr %r50
  %r107 = icmp ne ptr %r106, %r101
  br i1 %r107, label %arc_d_50, label %arc_s_51
arc_d_50:
  call void @bs_dec_rc(ptr %r106)
  br label %arc_s_51
arc_s_51:
  %r108 = load ptr, ptr %r23
  %r109 = icmp ne ptr %r108, %r101
  br i1 %r109, label %arc_d_52, label %arc_s_53
arc_d_52:
  call void @bs_dec_rc(ptr %r108)
  br label %arc_s_53
arc_s_53:
  %r110 = load ptr, ptr %r4
  %r111 = icmp ne ptr %r110, %r101
  br i1 %r111, label %arc_d_54, label %arc_s_55
arc_d_54:
  call void @bs_dec_rc(ptr %r110)
  br label %arc_s_55
arc_s_55:
  ret ptr %r101
if_e_44:
  br label %if_x_45
if_x_45:
  %r112 = load i64, ptr %r100
  %r113 = inttoptr i64 %r112 to ptr
  call void @bs_inc_rc(ptr %r113)
  %r114 = load ptr, ptr %r96
  %r115 = icmp ne ptr %r114, %r113
  br i1 %r115, label %arc_d_56, label %arc_s_57
arc_d_56:
  call void @bs_dec_rc(ptr %r114)
  br label %arc_s_57
arc_s_57:
  %r116 = ptrtoint ptr %r113 to i64
  store i64 %r116, ptr %r93
  br label %if_x_42
if_e_41:
  br label %if_x_42
if_x_42:
  %r117 = load i64, ptr %r93
  %r118 = inttoptr i64 %r117 to ptr
  %r119 = load ptr, ptr %r88
  %r120 = icmp ne ptr %r119, @.str_4
  br i1 %r120, label %arc_d_58, label %arc_s_59
arc_d_58:
  call void @bs_dec_rc(ptr %r119)
  br label %arc_s_59
arc_s_59:
  %r121 = load ptr, ptr %r50
  %r122 = icmp ne ptr %r121, @.str_4
  br i1 %r122, label %arc_d_60, label %arc_s_61
arc_d_60:
  call void @bs_dec_rc(ptr %r121)
  br label %arc_s_61
arc_s_61:
  %r123 = load ptr, ptr %r23
  %r124 = icmp ne ptr %r123, @.str_4
  br i1 %r124, label %arc_d_62, label %arc_s_63
arc_d_62:
  call void @bs_dec_rc(ptr %r123)
  br label %arc_s_63
arc_s_63:
  %r125 = load ptr, ptr %r4
  %r126 = icmp ne ptr %r125, @.str_4
  br i1 %r126, label %arc_d_64, label %arc_s_65
arc_d_64:
  call void @bs_dec_rc(ptr %r125)
  br label %arc_s_65
arc_s_65:
  ret ptr @.str_4

}

define internal ptr @bs_fn_boundaries_main_bs_find_pkg_cache_dir() {
entry:
  %r5 = alloca ptr
  %r10 = alloca ptr
  %r15 = alloca i64
  %r18 = alloca ptr
  %r22 = alloca ptr
  %r25 = alloca ptr
  %r41 = alloca ptr
  %r46 = alloca ptr
  %r51 = alloca i64
  %r54 = alloca ptr
  %r58 = alloca ptr
  %r61 = alloca ptr
  %r1 = call ptr @bs_env_get(ptr @.str_21)
  %r2 = getelementptr inbounds i8, ptr %r1, i64 16
  %r3 = load i64, ptr %r2
  %r4 = icmp eq i64 %r3, 0
  br i1 %r4, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r5
  br label %coal_end_3
coal_ok_2:
  %r6 = getelementptr inbounds i8, ptr %r1, i64 24
  %r7 = load i64, ptr %r6
  %r8 = inttoptr i64 %r7 to ptr
  store ptr %r8, ptr %r5
  br label %coal_end_3
coal_end_3:
  %r9 = load ptr, ptr %r5
  store ptr %r9, ptr %r10
  call void @bs_inc_rc(ptr %r9)
  %r11 = load ptr, ptr %r10
  %r12 = call i8 @bs_str_eq(ptr %r11, ptr @.str_4)
  %r13 = icmp ne i8 %r12, 0
  %r14 = xor i1 %r13, true
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_4, label %if_e_5
if_t_4:
  %r16 = load ptr, ptr %r10
  %r17 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r16, ptr @.str_35)
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r10
  %r20 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r19, ptr @.str_6)
  %r21 = call ptr @bs_fs_mkdir(ptr %r20)
  store ptr %r21, ptr %r22
  %r23 = load ptr, ptr %r18
  %r24 = call ptr @bs_fs_mkdir(ptr %r23)
  store ptr %r24, ptr %r25
  %r26 = load ptr, ptr %r18
  call void @bs_inc_rc(ptr %r26)
  %r27 = load ptr, ptr %r25
  %r28 = icmp ne ptr %r27, %r26
  br i1 %r28, label %arc_d_7, label %arc_s_8
arc_d_7:
  call void @bs_dec_rc(ptr %r27)
  br label %arc_s_8
arc_s_8:
  %r29 = load ptr, ptr %r22
  %r30 = icmp ne ptr %r29, %r26
  br i1 %r30, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r29)
  br label %arc_s_10
arc_s_10:
  %r31 = load ptr, ptr %r18
  %r32 = icmp ne ptr %r31, %r26
  br i1 %r32, label %arc_d_11, label %arc_s_12
arc_d_11:
  call void @bs_dec_rc(ptr %r31)
  br label %arc_s_12
arc_s_12:
  %r33 = load ptr, ptr %r10
  %r34 = icmp ne ptr %r33, %r26
  br i1 %r34, label %arc_d_13, label %arc_s_14
arc_d_13:
  call void @bs_dec_rc(ptr %r33)
  br label %arc_s_14
arc_s_14:
  ret ptr %r26
if_e_5:
  br label %if_x_6
if_x_6:
  %r35 = load i64, ptr %r15
  %r36 = inttoptr i64 %r35 to ptr
  %r37 = call ptr @bs_env_get(ptr @.str_23)
  %r38 = getelementptr inbounds i8, ptr %r37, i64 16
  %r39 = load i64, ptr %r38
  %r40 = icmp eq i64 %r39, 0
  br i1 %r40, label %coal_fb_15, label %coal_ok_16
coal_fb_15:
  store ptr @.str_4, ptr %r41
  br label %coal_end_17
coal_ok_16:
  %r42 = getelementptr inbounds i8, ptr %r37, i64 24
  %r43 = load i64, ptr %r42
  %r44 = inttoptr i64 %r43 to ptr
  store ptr %r44, ptr %r41
  br label %coal_end_17
coal_end_17:
  %r45 = load ptr, ptr %r41
  store ptr %r45, ptr %r46
  call void @bs_inc_rc(ptr %r45)
  %r47 = load ptr, ptr %r46
  %r48 = call i8 @bs_str_eq(ptr %r47, ptr @.str_4)
  %r49 = icmp ne i8 %r48, 0
  %r50 = xor i1 %r49, true
  store i64 0, ptr %r51
  br i1 %r50, label %if_t_18, label %if_e_19
if_t_18:
  %r52 = load ptr, ptr %r46
  %r53 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r52, ptr @.str_35)
  store ptr %r53, ptr %r54
  %r55 = load ptr, ptr %r46
  %r56 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r55, ptr @.str_6)
  %r57 = call ptr @bs_fs_mkdir(ptr %r56)
  store ptr %r57, ptr %r58
  %r59 = load ptr, ptr %r54
  %r60 = call ptr @bs_fs_mkdir(ptr %r59)
  store ptr %r60, ptr %r61
  %r62 = load ptr, ptr %r54
  call void @bs_inc_rc(ptr %r62)
  %r63 = load ptr, ptr %r61
  %r64 = icmp ne ptr %r63, %r62
  br i1 %r64, label %arc_d_21, label %arc_s_22
arc_d_21:
  call void @bs_dec_rc(ptr %r63)
  br label %arc_s_22
arc_s_22:
  %r65 = load ptr, ptr %r58
  %r66 = icmp ne ptr %r65, %r62
  br i1 %r66, label %arc_d_23, label %arc_s_24
arc_d_23:
  call void @bs_dec_rc(ptr %r65)
  br label %arc_s_24
arc_s_24:
  %r67 = load ptr, ptr %r54
  %r68 = icmp ne ptr %r67, %r62
  br i1 %r68, label %arc_d_25, label %arc_s_26
arc_d_25:
  call void @bs_dec_rc(ptr %r67)
  br label %arc_s_26
arc_s_26:
  %r69 = load ptr, ptr %r46
  %r70 = icmp ne ptr %r69, %r62
  br i1 %r70, label %arc_d_27, label %arc_s_28
arc_d_27:
  call void @bs_dec_rc(ptr %r69)
  br label %arc_s_28
arc_s_28:
  %r71 = load ptr, ptr %r10
  %r72 = icmp ne ptr %r71, %r62
  br i1 %r72, label %arc_d_29, label %arc_s_30
arc_d_29:
  call void @bs_dec_rc(ptr %r71)
  br label %arc_s_30
arc_s_30:
  ret ptr %r62
if_e_19:
  br label %if_x_20
if_x_20:
  %r73 = load i64, ptr %r51
  %r74 = inttoptr i64 %r73 to ptr
  %r75 = load ptr, ptr %r46
  %r76 = icmp ne ptr %r75, @.str_35
  br i1 %r76, label %arc_d_31, label %arc_s_32
arc_d_31:
  call void @bs_dec_rc(ptr %r75)
  br label %arc_s_32
arc_s_32:
  %r77 = load ptr, ptr %r10
  %r78 = icmp ne ptr %r77, @.str_35
  br i1 %r78, label %arc_d_33, label %arc_s_34
arc_d_33:
  call void @bs_dec_rc(ptr %r77)
  br label %arc_s_34
arc_s_34:
  ret ptr @.str_35

}

define internal ptr @bs_fn_boundaries_main_bs_normalize_path(ptr %arg_p) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r7 = alloca ptr
  %r9 = alloca ptr
  %r16 = alloca i64
  %r17 = alloca ptr
  %r23 = alloca i1
  %r31 = alloca i64
  %r32 = alloca i1
  %r42 = alloca i64
  %r48 = alloca i1
  %r58 = alloca i64
  %r60 = alloca ptr
  %r61 = alloca i64
  store ptr %arg_p, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_str_replace(ptr %r2, ptr @.str_1, ptr @.str_2)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = call ptr @bs_str_split(ptr %r5, ptr @.str_2)
  store ptr %r6, ptr %r7
  %r8 = call ptr @bs_list_alloc(i64 0)
  store ptr %r8, ptr %r9
  %r10 = load ptr, ptr %r7
  %r11 = getelementptr inbounds i8, ptr %r10, i64 12
  %r12 = load i32, ptr %r11
  %r13 = zext i32 %r12 to i64
  %r14 = getelementptr inbounds i8, ptr %r10, i64 24
  %r15 = load ptr, ptr %r14
  store i64 0, ptr %r16
  br label %f_c_1
f_c_1:
  %r18 = load i64, ptr %r16
  %r19 = icmp slt i64 %r18, %r13
  br i1 %r19, label %f_b_2, label %f_e_4
f_b_2:
  %r20 = getelementptr inbounds i64, ptr %r15, i64 %r18
  %r21 = load i64, ptr %r20
  %r22 = inttoptr i64 %r21 to ptr
  store ptr %r22, ptr %r17
  %r24 = load ptr, ptr %r17
  %r25 = call i8 @bs_str_eq(ptr %r24, ptr @.str_4)
  %r26 = icmp ne i8 %r25, 0
  store i1 %r26, ptr %r23
  br i1 %r26, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r27 = load ptr, ptr %r17
  %r28 = call i8 @bs_str_eq(ptr %r27, ptr @.str_5)
  %r29 = icmp ne i8 %r28, 0
  store i1 %r29, ptr %r23
  br label %sc_end_6
sc_end_6:
  %r30 = load i1, ptr %r23
  store i64 0, ptr %r31
  br i1 %r30, label %if_t_7, label %if_e_8
if_t_7:
  %r33 = load ptr, ptr %r9
  %r34 = getelementptr inbounds i8, ptr %r33, i64 12
  %r35 = load i32, ptr %r34
  %r36 = zext i32 %r35 to i64
  %r37 = icmp eq i64 %r36, 0
  store i1 %r37, ptr %r32
  br i1 %r37, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r38 = load ptr, ptr %r4
  %r39 = call i8 @bs_str_starts_with(ptr %r38, ptr @.str_2)
  %r40 = icmp ne i8 %r39, 0
  store i1 %r40, ptr %r32
  br label %sc_end_11
sc_end_11:
  %r41 = load i1, ptr %r32
  store i64 0, ptr %r42
  br i1 %r41, label %if_t_12, label %if_e_13
if_t_12:
  %r43 = load ptr, ptr %r9
  call void @bs_inc_rc(ptr @.str_4)
  %r44 = ptrtoint ptr @.str_4 to i64
  %r45 = call ptr @bs_list_push(ptr %r43, i64 %r44)
  store ptr %r45, ptr %r9
  store i64 0, ptr %r42
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r46 = load i64, ptr %r42
  br label %f_s_3
if_e_8:
  br label %if_x_9
if_x_9:
  %r47 = load i64, ptr %r31
  %r49 = load ptr, ptr %r17
  %r50 = call i8 @bs_str_eq(ptr %r49, ptr @.str_36)
  %r51 = icmp ne i8 %r50, 0
  store i1 %r51, ptr %r48
  br i1 %r51, label %sc_rhs_15, label %sc_end_16
sc_rhs_15:
  %r52 = load ptr, ptr %r9
  %r53 = getelementptr inbounds i8, ptr %r52, i64 12
  %r54 = load i32, ptr %r53
  %r55 = zext i32 %r54 to i64
  %r56 = icmp sgt i64 %r55, 0
  store i1 %r56, ptr %r48
  br label %sc_end_16
sc_end_16:
  %r57 = load i1, ptr %r48
  store i64 0, ptr %r58
  br i1 %r57, label %if_t_17, label %if_e_18
if_t_17:
  %r59 = call ptr @bs_list_alloc(i64 0)
  store ptr %r59, ptr %r60
  store i64 0, ptr %r61
  br label %w_c_20
w_c_20:
  %r62 = load i64, ptr %r61
  %r63 = load ptr, ptr %r9
  %r64 = getelementptr inbounds i8, ptr %r63, i64 12
  %r65 = load i32, ptr %r64
  %r66 = zext i32 %r65 to i64
  %r67 = sub i64 %r66, 1
  %r68 = icmp slt i64 %r62, %r67
  br i1 %r68, label %w_b_21, label %w_e_22
w_b_21:
  %r69 = load ptr, ptr %r60
  %r70 = load ptr, ptr %r9
  %r71 = load i64, ptr %r61
  %r72 = getelementptr inbounds i8, ptr %r70, i64 24
  %r73 = load ptr, ptr %r72
  %r74 = getelementptr inbounds i64, ptr %r73, i64 %r71
  %r75 = load i64, ptr %r74
  %r76 = inttoptr i64 %r75 to ptr
  call void @bs_inc_rc(ptr %r76)
  %r77 = ptrtoint ptr %r76 to i64
  %r78 = call ptr @bs_list_push(ptr %r69, i64 %r77)
  store ptr %r78, ptr %r60
  %r79 = load i64, ptr %r61
  %r80 = add i64 %r79, 1
  store i64 %r80, ptr %r61
  br label %w_c_20
w_e_22:
  %r81 = load ptr, ptr %r60
  call void @bs_inc_rc(ptr %r81)
  store ptr %r81, ptr %r9
  br label %f_s_3
if_e_18:
  br label %if_x_19
if_x_19:
  %r82 = load i64, ptr %r58
  %r83 = load ptr, ptr %r9
  %r84 = load ptr, ptr %r17
  call void @bs_inc_rc(ptr %r84)
  %r85 = ptrtoint ptr %r84 to i64
  %r86 = call ptr @bs_list_push(ptr %r83, i64 %r85)
  store ptr %r86, ptr %r9
  br label %f_s_3
f_s_3:
  %r87 = add i64 %r18, 1
  store i64 %r87, ptr %r16
  br label %f_c_1
f_e_4:
  %r88 = load ptr, ptr %r9
  %r89 = call ptr @bs_list_join(ptr %r88, ptr @.str_2)
  %r90 = load ptr, ptr %r9
  %r91 = icmp ne ptr %r90, %r89
  br i1 %r91, label %arc_d_23, label %arc_s_24
arc_d_23:
  call void @bs_dec_rc(ptr %r90)
  br label %arc_s_24
arc_s_24:
  %r92 = load ptr, ptr %r7
  %r93 = icmp ne ptr %r92, %r89
  br i1 %r93, label %arc_d_25, label %arc_s_26
arc_d_25:
  call void @bs_dec_rc(ptr %r92)
  br label %arc_s_26
arc_s_26:
  %r94 = load ptr, ptr %r4
  %r95 = icmp ne ptr %r94, %r89
  br i1 %r95, label %arc_d_27, label %arc_s_28
arc_d_27:
  call void @bs_dec_rc(ptr %r94)
  br label %arc_s_28
arc_s_28:
  ret ptr %r89

}

define internal i1 @bs_fn_boundaries_main_bs_str_lt(ptr %arg_a, ptr %arg_b) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r12 = alloca i64
  %r22 = alloca i64
  %r23 = alloca i64
  %r33 = alloca i64
  %r40 = alloca i64
  %r44 = alloca i64
  store ptr %arg_a, ptr %r1
  store ptr %arg_b, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 12
  %r5 = load i32, ptr %r4
  %r6 = zext i32 %r5 to i64
  %r7 = load ptr, ptr %r2
  %r8 = getelementptr inbounds i8, ptr %r7, i64 12
  %r9 = load i32, ptr %r8
  %r10 = zext i32 %r9 to i64
  %r11 = icmp slt i64 %r6, %r10
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_1, label %if_e_2
if_t_1:
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 12
  %r15 = load i32, ptr %r14
  %r16 = zext i32 %r15 to i64
  store i64 %r16, ptr %r12
  br label %if_x_3
if_e_2:
  %r17 = load ptr, ptr %r2
  %r18 = getelementptr inbounds i8, ptr %r17, i64 12
  %r19 = load i32, ptr %r18
  %r20 = zext i32 %r19 to i64
  store i64 %r20, ptr %r12
  br label %if_x_3
if_x_3:
  %r21 = load i64, ptr %r12
  store i64 %r21, ptr %r22
  store i64 0, ptr %r23
  br label %w_c_4
w_c_4:
  %r24 = load i64, ptr %r23
  %r25 = load i64, ptr %r22
  %r26 = icmp slt i64 %r24, %r25
  br i1 %r26, label %w_b_5, label %w_e_6
w_b_5:
  %r27 = load ptr, ptr %r1
  %r28 = load i64, ptr %r23
  %r29 = add i64 %r28, 16
  %r30 = getelementptr inbounds i8, ptr %r27, i64 %r29
  %r31 = load i8, ptr %r30
  %r32 = zext i8 %r31 to i64
  store i64 %r32, ptr %r33
  %r34 = load ptr, ptr %r2
  %r35 = load i64, ptr %r23
  %r36 = add i64 %r35, 16
  %r37 = getelementptr inbounds i8, ptr %r34, i64 %r36
  %r38 = load i8, ptr %r37
  %r39 = zext i8 %r38 to i64
  store i64 %r39, ptr %r40
  %r41 = load i64, ptr %r33
  %r42 = load i64, ptr %r40
  %r43 = icmp ne i64 %r41, %r42
  store i64 0, ptr %r44
  br i1 %r43, label %if_t_7, label %if_e_8
if_t_7:
  %r45 = load i64, ptr %r33
  %r46 = load i64, ptr %r40
  %r47 = icmp slt i64 %r45, %r46
  ret i1 %r47
if_e_8:
  br label %if_x_9
if_x_9:
  %r48 = load i64, ptr %r44
  %r49 = icmp ne i64 %r48, 0
  %r50 = load i64, ptr %r23
  %r51 = add i64 %r50, 1
  store i64 %r51, ptr %r23
  br label %w_c_4
w_e_6:
  %r52 = load ptr, ptr %r1
  %r53 = getelementptr inbounds i8, ptr %r52, i64 12
  %r54 = load i32, ptr %r53
  %r55 = zext i32 %r54 to i64
  %r56 = load ptr, ptr %r2
  %r57 = getelementptr inbounds i8, ptr %r56, i64 12
  %r58 = load i32, ptr %r57
  %r59 = zext i32 %r58 to i64
  %r60 = icmp slt i64 %r55, %r59
  ret i1 %r60

}

define internal ptr @bs_fn_boundaries_main_bs_merge_sorted_strs(ptr %arg_a, ptr %arg_b) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca ptr
  %r5 = alloca i64
  %r6 = alloca i64
  %r7 = alloca i1
  %r36 = alloca i64
  store ptr %arg_a, ptr %r1
  store ptr %arg_b, ptr %r2
  %r3 = call ptr @bs_list_alloc(i64 0)
  store ptr %r3, ptr %r4
  store i64 0, ptr %r5
  store i64 0, ptr %r6
  br label %w_c_1
w_c_1:
  %r8 = load i64, ptr %r5
  %r9 = load ptr, ptr %r1
  %r10 = getelementptr inbounds i8, ptr %r9, i64 12
  %r11 = load i32, ptr %r10
  %r12 = zext i32 %r11 to i64
  %r13 = icmp slt i64 %r8, %r12
  store i1 %r13, ptr %r7
  br i1 %r13, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r14 = load i64, ptr %r6
  %r15 = load ptr, ptr %r2
  %r16 = getelementptr inbounds i8, ptr %r15, i64 12
  %r17 = load i32, ptr %r16
  %r18 = zext i32 %r17 to i64
  %r19 = icmp slt i64 %r14, %r18
  store i1 %r19, ptr %r7
  br label %sc_end_5
sc_end_5:
  %r20 = load i1, ptr %r7
  br i1 %r20, label %w_b_2, label %w_e_3
w_b_2:
  %r21 = load ptr, ptr %r1
  %r22 = load i64, ptr %r5
  %r23 = getelementptr inbounds i8, ptr %r21, i64 24
  %r24 = load ptr, ptr %r23
  %r25 = getelementptr inbounds i64, ptr %r24, i64 %r22
  %r26 = load i64, ptr %r25
  %r27 = inttoptr i64 %r26 to ptr
  %r28 = load ptr, ptr %r2
  %r29 = load i64, ptr %r6
  %r30 = getelementptr inbounds i8, ptr %r28, i64 24
  %r31 = load ptr, ptr %r30
  %r32 = getelementptr inbounds i64, ptr %r31, i64 %r29
  %r33 = load i64, ptr %r32
  %r34 = inttoptr i64 %r33 to ptr
  %r35 = call i1 @bs_fn_boundaries_main_bs_str_lt(ptr %r27, ptr %r34)
  store i64 0, ptr %r36
  br i1 %r35, label %if_t_6, label %if_e_7
if_t_6:
  %r37 = load ptr, ptr %r4
  %r38 = load ptr, ptr %r1
  %r39 = load i64, ptr %r5
  %r40 = getelementptr inbounds i8, ptr %r38, i64 24
  %r41 = load ptr, ptr %r40
  %r42 = getelementptr inbounds i64, ptr %r41, i64 %r39
  %r43 = load i64, ptr %r42
  %r44 = inttoptr i64 %r43 to ptr
  call void @bs_inc_rc(ptr %r44)
  %r45 = ptrtoint ptr %r44 to i64
  %r46 = call ptr @bs_list_push(ptr %r37, i64 %r45)
  store ptr %r46, ptr %r4
  %r47 = load i64, ptr %r5
  %r48 = add i64 %r47, 1
  store i64 %r48, ptr %r5
  store i64 0, ptr %r36
  br label %if_x_8
if_e_7:
  %r49 = load ptr, ptr %r4
  %r50 = load ptr, ptr %r2
  %r51 = load i64, ptr %r6
  %r52 = getelementptr inbounds i8, ptr %r50, i64 24
  %r53 = load ptr, ptr %r52
  %r54 = getelementptr inbounds i64, ptr %r53, i64 %r51
  %r55 = load i64, ptr %r54
  %r56 = inttoptr i64 %r55 to ptr
  call void @bs_inc_rc(ptr %r56)
  %r57 = ptrtoint ptr %r56 to i64
  %r58 = call ptr @bs_list_push(ptr %r49, i64 %r57)
  store ptr %r58, ptr %r4
  %r59 = load i64, ptr %r6
  %r60 = add i64 %r59, 1
  store i64 %r60, ptr %r6
  store i64 0, ptr %r36
  br label %if_x_8
if_x_8:
  %r61 = load i64, ptr %r36
  br label %w_c_1
w_e_3:
  br label %w_c_9
w_c_9:
  %r62 = load i64, ptr %r5
  %r63 = load ptr, ptr %r1
  %r64 = getelementptr inbounds i8, ptr %r63, i64 12
  %r65 = load i32, ptr %r64
  %r66 = zext i32 %r65 to i64
  %r67 = icmp slt i64 %r62, %r66
  br i1 %r67, label %w_b_10, label %w_e_11
w_b_10:
  %r68 = load ptr, ptr %r4
  %r69 = load ptr, ptr %r1
  %r70 = load i64, ptr %r5
  %r71 = getelementptr inbounds i8, ptr %r69, i64 24
  %r72 = load ptr, ptr %r71
  %r73 = getelementptr inbounds i64, ptr %r72, i64 %r70
  %r74 = load i64, ptr %r73
  %r75 = inttoptr i64 %r74 to ptr
  call void @bs_inc_rc(ptr %r75)
  %r76 = ptrtoint ptr %r75 to i64
  %r77 = call ptr @bs_list_push(ptr %r68, i64 %r76)
  store ptr %r77, ptr %r4
  %r78 = load i64, ptr %r5
  %r79 = add i64 %r78, 1
  store i64 %r79, ptr %r5
  br label %w_c_9
w_e_11:
  br label %w_c_12
w_c_12:
  %r80 = load i64, ptr %r6
  %r81 = load ptr, ptr %r2
  %r82 = getelementptr inbounds i8, ptr %r81, i64 12
  %r83 = load i32, ptr %r82
  %r84 = zext i32 %r83 to i64
  %r85 = icmp slt i64 %r80, %r84
  br i1 %r85, label %w_b_13, label %w_e_14
w_b_13:
  %r86 = load ptr, ptr %r4
  %r87 = load ptr, ptr %r2
  %r88 = load i64, ptr %r6
  %r89 = getelementptr inbounds i8, ptr %r87, i64 24
  %r90 = load ptr, ptr %r89
  %r91 = getelementptr inbounds i64, ptr %r90, i64 %r88
  %r92 = load i64, ptr %r91
  %r93 = inttoptr i64 %r92 to ptr
  call void @bs_inc_rc(ptr %r93)
  %r94 = ptrtoint ptr %r93 to i64
  %r95 = call ptr @bs_list_push(ptr %r86, i64 %r94)
  store ptr %r95, ptr %r4
  %r96 = load i64, ptr %r6
  %r97 = add i64 %r96, 1
  store i64 %r97, ptr %r6
  br label %w_c_12
w_e_14:
  %r98 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r98)
  %r99 = load ptr, ptr %r4
  %r100 = icmp ne ptr %r99, %r98
  br i1 %r100, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r99)
  br label %arc_s_16
arc_s_16:
  ret ptr %r98

}

define internal ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %arg_xs) {
entry:
  %r1 = alloca ptr
  %r6 = alloca i64
  %r9 = alloca i64
  %r15 = alloca i64
  %r17 = alloca ptr
  %r19 = alloca ptr
  %r20 = alloca i64
  store ptr %arg_xs, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds i8, ptr %r2, i64 12
  %r4 = load i32, ptr %r3
  %r5 = zext i32 %r4 to i64
  store i64 %r5, ptr %r6
  %r7 = load i64, ptr %r6
  %r8 = icmp sle i64 %r7, 1
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_1, label %if_e_2
if_t_1:
  %r10 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r10)
  ret ptr %r10
if_e_2:
  br label %if_x_3
if_x_3:
  %r11 = load i64, ptr %r9
  %r12 = inttoptr i64 %r11 to ptr
  %r13 = load i64, ptr %r6
  %r14 = sdiv i64 %r13, 2
  store i64 %r14, ptr %r15
  %r16 = call ptr @bs_list_alloc(i64 0)
  store ptr %r16, ptr %r17
  %r18 = call ptr @bs_list_alloc(i64 0)
  store ptr %r18, ptr %r19
  store i64 0, ptr %r20
  br label %w_c_4
w_c_4:
  %r21 = load i64, ptr %r20
  %r22 = load i64, ptr %r15
  %r23 = icmp slt i64 %r21, %r22
  br i1 %r23, label %w_b_5, label %w_e_6
w_b_5:
  %r24 = load ptr, ptr %r17
  %r25 = load ptr, ptr %r1
  %r26 = load i64, ptr %r20
  %r27 = getelementptr inbounds i8, ptr %r25, i64 24
  %r28 = load ptr, ptr %r27
  %r29 = getelementptr inbounds i64, ptr %r28, i64 %r26
  %r30 = load i64, ptr %r29
  %r31 = inttoptr i64 %r30 to ptr
  call void @bs_inc_rc(ptr %r31)
  %r32 = ptrtoint ptr %r31 to i64
  %r33 = call ptr @bs_list_push(ptr %r24, i64 %r32)
  store ptr %r33, ptr %r17
  %r34 = load i64, ptr %r20
  %r35 = add i64 %r34, 1
  store i64 %r35, ptr %r20
  br label %w_c_4
w_e_6:
  br label %w_c_7
w_c_7:
  %r36 = load i64, ptr %r20
  %r37 = load i64, ptr %r6
  %r38 = icmp slt i64 %r36, %r37
  br i1 %r38, label %w_b_8, label %w_e_9
w_b_8:
  %r39 = load ptr, ptr %r19
  %r40 = load ptr, ptr %r1
  %r41 = load i64, ptr %r20
  %r42 = getelementptr inbounds i8, ptr %r40, i64 24
  %r43 = load ptr, ptr %r42
  %r44 = getelementptr inbounds i64, ptr %r43, i64 %r41
  %r45 = load i64, ptr %r44
  %r46 = inttoptr i64 %r45 to ptr
  call void @bs_inc_rc(ptr %r46)
  %r47 = ptrtoint ptr %r46 to i64
  %r48 = call ptr @bs_list_push(ptr %r39, i64 %r47)
  store ptr %r48, ptr %r19
  %r49 = load i64, ptr %r20
  %r50 = add i64 %r49, 1
  store i64 %r50, ptr %r20
  br label %w_c_7
w_e_9:
  %r51 = load ptr, ptr %r17
  %r52 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r51)
  %r53 = load ptr, ptr %r19
  %r54 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r53)
  %r55 = call ptr @bs_fn_boundaries_main_bs_merge_sorted_strs(ptr %r52, ptr %r54)
  %r56 = load ptr, ptr %r19
  %r57 = icmp ne ptr %r56, %r55
  br i1 %r57, label %arc_d_10, label %arc_s_11
arc_d_10:
  call void @bs_dec_rc(ptr %r56)
  br label %arc_s_11
arc_s_11:
  %r58 = load ptr, ptr %r17
  %r59 = icmp ne ptr %r58, %r55
  br i1 %r59, label %arc_d_12, label %arc_s_13
arc_d_12:
  call void @bs_dec_rc(ptr %r58)
  br label %arc_s_13
arc_s_13:
  ret ptr %r55

}

define internal ptr @bs_fn_boundaries_main_bs_hash_dep_core(ptr %arg_dep_dir) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r10 = alloca ptr
  %r16 = alloca ptr
  %r19 = alloca ptr
  %r21 = alloca ptr
  %r28 = alloca i64
  %r29 = alloca ptr
  %r38 = alloca i64
  %r46 = alloca ptr
  %r51 = alloca ptr
  store ptr %arg_dep_dir, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2, ptr @.str_37)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = call ptr @bs_fs_list_dir(ptr %r5)
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  %r8 = load i64, ptr %r7
  %r9 = icmp eq i64 %r8, 0
  br i1 %r9, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  %r11 = call ptr @bs_list_alloc(i64 0)
  store ptr %r11, ptr %r10
  br label %coal_end_3
coal_ok_2:
  %r12 = getelementptr inbounds i8, ptr %r6, i64 24
  %r13 = load i64, ptr %r12
  %r14 = inttoptr i64 %r13 to ptr
  store ptr %r14, ptr %r10
  br label %coal_end_3
coal_end_3:
  %r15 = load ptr, ptr %r10
  store ptr %r15, ptr %r16
  call void @bs_inc_rc(ptr %r15)
  %r17 = load ptr, ptr %r16
  %r18 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r17)
  store ptr %r18, ptr %r19
  %r20 = call ptr @bs_list_alloc(i64 0)
  store ptr %r20, ptr %r21
  %r22 = load ptr, ptr %r19
  %r23 = getelementptr inbounds i8, ptr %r22, i64 12
  %r24 = load i32, ptr %r23
  %r25 = zext i32 %r24 to i64
  %r26 = getelementptr inbounds i8, ptr %r22, i64 24
  %r27 = load ptr, ptr %r26
  store i64 0, ptr %r28
  br label %f_c_4
f_c_4:
  %r30 = load i64, ptr %r28
  %r31 = icmp slt i64 %r30, %r25
  br i1 %r31, label %f_b_5, label %f_e_7
f_b_5:
  %r32 = getelementptr inbounds i64, ptr %r27, i64 %r30
  %r33 = load i64, ptr %r32
  %r34 = inttoptr i64 %r33 to ptr
  store ptr %r34, ptr %r29
  %r35 = load ptr, ptr %r29
  %r36 = call i8 @bs_str_ends_with(ptr %r35, ptr @.str_13)
  %r37 = icmp ne i8 %r36, 0
  store i64 0, ptr %r38
  br i1 %r37, label %if_t_8, label %if_e_9
if_t_8:
  %r39 = load ptr, ptr %r4
  %r40 = load ptr, ptr %r29
  %r41 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r39, ptr %r40)
  %r42 = call ptr @bs_fs_read(ptr %r41)
  %r43 = getelementptr inbounds i8, ptr %r42, i64 16
  %r44 = load i64, ptr %r43
  %r45 = icmp eq i64 %r44, 0
  br i1 %r45, label %coal_fb_11, label %coal_ok_12
coal_fb_11:
  store ptr @.str_4, ptr %r46
  br label %coal_end_13
coal_ok_12:
  %r47 = getelementptr inbounds i8, ptr %r42, i64 24
  %r48 = load i64, ptr %r47
  %r49 = inttoptr i64 %r48 to ptr
  store ptr %r49, ptr %r46
  br label %coal_end_13
coal_end_13:
  %r50 = load ptr, ptr %r46
  store ptr %r50, ptr %r51
  call void @bs_inc_rc(ptr %r50)
  %r52 = load ptr, ptr %r21
  %r53 = load ptr, ptr %r29
  %r54 = call ptr @bs_str_concat(ptr %r53, ptr @.str_38)
  %r55 = load ptr, ptr %r51
  %r56 = call ptr @bs_sha256(ptr %r55)
  %r57 = call ptr @bs_str_concat(ptr %r54, ptr %r56)
  call void @bs_inc_rc(ptr %r57)
  %r58 = ptrtoint ptr %r57 to i64
  %r59 = call ptr @bs_list_push(ptr %r52, i64 %r58)
  store ptr %r59, ptr %r21
  %r60 = load ptr, ptr %r51
  call void @bs_dec_rc(ptr %r60)
  store i64 0, ptr %r38
  br label %if_x_10
if_e_9:
  br label %if_x_10
if_x_10:
  %r61 = load i64, ptr %r38
  br label %f_s_6
f_s_6:
  %r62 = add i64 %r30, 1
  store i64 %r62, ptr %r28
  br label %f_c_4
f_e_7:
  %r63 = load ptr, ptr %r21
  %r64 = call ptr @bs_list_join(ptr %r63, ptr @.str_39)
  %r65 = call ptr @bs_sha256(ptr %r64)
  %r66 = load ptr, ptr %r21
  %r67 = icmp ne ptr %r66, %r65
  br i1 %r67, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r66)
  br label %arc_s_15
arc_s_15:
  %r68 = load ptr, ptr %r19
  %r69 = icmp ne ptr %r68, %r65
  br i1 %r69, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r68)
  br label %arc_s_17
arc_s_17:
  %r70 = load ptr, ptr %r16
  %r71 = icmp ne ptr %r70, %r65
  br i1 %r71, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r70)
  br label %arc_s_19
arc_s_19:
  %r72 = load ptr, ptr %r4
  %r73 = icmp ne ptr %r72, %r65
  br i1 %r73, label %arc_d_20, label %arc_s_21
arc_d_20:
  call void @bs_dec_rc(ptr %r72)
  br label %arc_s_21
arc_s_21:
  ret ptr %r65

}

define internal ptr @bs_fn_boundaries_main_bs_parse_lockfile(ptr %arg_lock_text) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r11 = alloca i64
  %r12 = alloca ptr
  %r20 = alloca ptr
  %r21 = alloca i1
  %r29 = alloca i64
  %r33 = alloca i64
  %r36 = alloca i64
  %r37 = alloca i1
  %r44 = alloca i64
  %r49 = alloca ptr
  %r59 = alloca ptr
  store ptr %arg_lock_text, ptr %r1
  %r2 = call ptr @bs_map_new()
  store ptr %r2, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = call ptr @bs_str_lines(ptr %r4)
  %r6 = getelementptr inbounds i8, ptr %r5, i64 12
  %r7 = load i32, ptr %r6
  %r8 = zext i32 %r7 to i64
  %r9 = getelementptr inbounds i8, ptr %r5, i64 24
  %r10 = load ptr, ptr %r9
  store i64 0, ptr %r11
  br label %f_c_1
f_c_1:
  %r13 = load i64, ptr %r11
  %r14 = icmp slt i64 %r13, %r8
  br i1 %r14, label %f_b_2, label %f_e_4
f_b_2:
  %r15 = getelementptr inbounds i64, ptr %r10, i64 %r13
  %r16 = load i64, ptr %r15
  %r17 = inttoptr i64 %r16 to ptr
  store ptr %r17, ptr %r12
  %r18 = load ptr, ptr %r12
  %r19 = call ptr @bs_str_trim(ptr %r18)
  store ptr %r19, ptr %r20
  %r22 = load ptr, ptr %r20
  %r23 = call i8 @bs_str_eq(ptr %r22, ptr @.str_4)
  %r24 = icmp ne i8 %r23, 0
  store i1 %r24, ptr %r21
  br i1 %r24, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r25 = load ptr, ptr %r20
  %r26 = call i8 @bs_str_starts_with(ptr %r25, ptr @.str_40)
  %r27 = icmp ne i8 %r26, 0
  store i1 %r27, ptr %r21
  br label %sc_end_6
sc_end_6:
  %r28 = load i1, ptr %r21
  store i64 0, ptr %r29
  br i1 %r28, label %if_t_7, label %if_e_8
if_t_7:
  br label %f_s_3
if_e_8:
  br label %if_x_9
if_x_9:
  %r30 = load i64, ptr %r29
  %r31 = load ptr, ptr %r20
  %r32 = call i64 @bs_str_index_of(ptr %r31, ptr @.str_41)
  store i64 %r32, ptr %r33
  %r34 = load ptr, ptr %r20
  %r35 = call i64 @bs_str_index_of(ptr %r34, ptr @.str_42)
  store i64 %r35, ptr %r36
  %r38 = load i64, ptr %r33
  %r39 = icmp sgt i64 %r38, 0
  store i1 %r39, ptr %r37
  br i1 %r39, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r40 = load i64, ptr %r36
  %r41 = load i64, ptr %r33
  %r42 = icmp sgt i64 %r40, %r41
  store i1 %r42, ptr %r37
  br label %sc_end_11
sc_end_11:
  %r43 = load i1, ptr %r37
  store i64 0, ptr %r44
  br i1 %r43, label %if_t_12, label %if_e_13
if_t_12:
  %r45 = load ptr, ptr %r20
  %r46 = load i64, ptr %r33
  %r47 = call ptr @bs_str_slice(ptr %r45, i64 0, i64 %r46)
  %r48 = call ptr @bs_str_trim(ptr %r47)
  store ptr %r48, ptr %r49
  %r50 = load ptr, ptr %r20
  %r51 = load i64, ptr %r36
  %r52 = add i64 %r51, 7
  %r53 = load ptr, ptr %r20
  %r54 = getelementptr inbounds i8, ptr %r53, i64 12
  %r55 = load i32, ptr %r54
  %r56 = zext i32 %r55 to i64
  %r57 = call ptr @bs_str_slice(ptr %r50, i64 %r52, i64 %r56)
  %r58 = call ptr @bs_str_trim(ptr %r57)
  store ptr %r58, ptr %r59
  %r60 = load ptr, ptr %r3
  %r61 = load ptr, ptr %r49
  %r62 = load ptr, ptr %r59
  call void @bs_inc_rc(ptr %r62)
  %r63 = ptrtoint ptr %r62 to i64
  %r64 = call ptr @bs_map_set_mut(ptr %r60, ptr %r61, i64 %r63)
  store ptr %r64, ptr %r3
  %r65 = load ptr, ptr %r59
  call void @bs_dec_rc(ptr %r65)
  %r66 = load ptr, ptr %r49
  call void @bs_dec_rc(ptr %r66)
  store i64 0, ptr %r44
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r67 = load i64, ptr %r44
  %r68 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r68)
  br label %f_s_3
f_s_3:
  %r69 = add i64 %r13, 1
  store i64 %r69, ptr %r11
  br label %f_c_1
f_e_4:
  %r70 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r70)
  %r71 = load ptr, ptr %r3
  %r72 = icmp ne ptr %r71, %r70
  br i1 %r72, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r71)
  br label %arc_s_16
arc_s_16:
  ret ptr %r70

}

define internal ptr @bs_fn_boundaries_main_bs_resolve_dep_dir(ptr %arg_root, ptr %arg_dep_name, ptr %arg_spec, i1 %arg_force_update) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca i1
  %r8 = alloca i64
  %r16 = alloca ptr
  %r17 = alloca i1
  %r25 = alloca i64
  %r43 = alloca i64
  %r50 = alloca ptr
  %r53 = alloca i64
  %r56 = alloca i64
  %r65 = alloca ptr
  %r68 = alloca i64
  %r82 = alloca ptr
  %r86 = alloca ptr
  %r88 = alloca ptr
  %r92 = alloca ptr
  %r95 = alloca ptr
  %r100 = alloca ptr
  %r101 = alloca i1
  %r107 = alloca i64
  %r110 = alloca ptr
  %r113 = alloca i1
  %r122 = alloca i64
  %r144 = alloca ptr
  %r147 = alloca ptr
  %r150 = alloca ptr
  %r151 = alloca i1
  %r159 = alloca i64
  %r174 = alloca ptr
  %r180 = alloca ptr
  %r188 = alloca i1
  %r196 = alloca i64
  %r207 = alloca ptr
  %r213 = alloca ptr
  %r227 = alloca i64
  %r260 = alloca ptr
  %r264 = alloca ptr
  %r272 = alloca i64
  %r273 = alloca ptr
  %r279 = alloca i1
  %r283 = alloca i1
  %r292 = alloca i64
  %r302 = alloca ptr
  %r308 = alloca ptr
  %r316 = alloca i64
  %r319 = alloca ptr
  %r325 = alloca i64
  %r401 = alloca i64
  %r408 = alloca ptr
  %r411 = alloca i64
  %r414 = alloca i64
  %r423 = alloca ptr
  %r426 = alloca i64
  %r439 = alloca ptr
  %r444 = alloca i64
  %r452 = alloca ptr
  %r454 = alloca ptr
  %r458 = alloca ptr
  %r461 = alloca ptr
  %r465 = alloca ptr
  %r466 = alloca i1
  %r472 = alloca i64
  %r490 = alloca ptr
  %r506 = alloca ptr
  %r533 = alloca i64
  %r562 = alloca ptr
  %r567 = alloca i64
  %r584 = alloca ptr
  %r588 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_dep_name, ptr %r2
  store ptr %arg_spec, ptr %r3
  store i1 %arg_force_update, ptr %r4
  %r5 = load ptr, ptr %r3
  %r6 = call i8 @bs_str_starts_with(ptr %r5, ptr @.str_43)
  %r7 = icmp ne i8 %r6, 0
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  %r9 = load ptr, ptr %r3
  %r10 = load ptr, ptr %r3
  %r11 = getelementptr inbounds i8, ptr %r10, i64 12
  %r12 = load i32, ptr %r11
  %r13 = zext i32 %r12 to i64
  %r14 = call ptr @bs_str_slice(ptr %r9, i64 5, i64 %r13)
  %r15 = call ptr @bs_str_trim(ptr %r14)
  store ptr %r15, ptr %r16
  %r18 = load ptr, ptr %r16
  %r19 = call i8 @bs_str_starts_with(ptr %r18, ptr @.str_2)
  %r20 = icmp ne i8 %r19, 0
  store i1 %r20, ptr %r17
  br i1 %r20, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r21 = load ptr, ptr %r16
  %r22 = call i8 @bs_str_contains(ptr %r21, ptr @.str_38)
  %r23 = icmp ne i8 %r22, 0
  store i1 %r23, ptr %r17
  br label %sc_end_5
sc_end_5:
  %r24 = load i1, ptr %r17
  store i64 0, ptr %r25
  br i1 %r24, label %if_t_6, label %if_e_7
if_t_6:
  %r26 = load ptr, ptr %r16
  %r27 = call ptr @bs_fn_boundaries_main_bs_normalize_path(ptr %r26)
  %r28 = load ptr, ptr %r16
  %r29 = icmp ne ptr %r28, %r27
  br i1 %r29, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r28)
  br label %arc_s_10
arc_s_10:
  ret ptr %r27
if_e_7:
  br label %if_x_8
if_x_8:
  %r30 = load i64, ptr %r25
  %r31 = inttoptr i64 %r30 to ptr
  %r32 = load ptr, ptr %r1
  %r33 = load ptr, ptr %r16
  %r34 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r32, ptr %r33)
  %r35 = call ptr @bs_fn_boundaries_main_bs_normalize_path(ptr %r34)
  %r36 = load ptr, ptr %r16
  %r37 = icmp ne ptr %r36, %r35
  br i1 %r37, label %arc_d_11, label %arc_s_12
arc_d_11:
  call void @bs_dec_rc(ptr %r36)
  br label %arc_s_12
arc_s_12:
  ret ptr %r35
if_e_2:
  br label %if_x_3
if_x_3:
  %r38 = load i64, ptr %r8
  %r39 = inttoptr i64 %r38 to ptr
  %r40 = load ptr, ptr %r3
  %r41 = call i8 @bs_str_starts_with(ptr %r40, ptr @.str_44)
  %r42 = icmp ne i8 %r41, 0
  store i64 0, ptr %r43
  br i1 %r42, label %if_t_13, label %if_e_14
if_t_13:
  %r44 = load ptr, ptr %r3
  %r45 = load ptr, ptr %r3
  %r46 = getelementptr inbounds i8, ptr %r45, i64 12
  %r47 = load i32, ptr %r46
  %r48 = zext i32 %r47 to i64
  %r49 = call ptr @bs_str_slice(ptr %r44, i64 4, i64 %r48)
  store ptr %r49, ptr %r50
  %r51 = load ptr, ptr %r50
  %r52 = call i64 @bs_str_index_of(ptr %r51, ptr @.str_40)
  store i64 %r52, ptr %r53
  %r54 = load i64, ptr %r53
  %r55 = icmp sge i64 %r54, 0
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_16, label %if_e_17
if_t_16:
  %r57 = load ptr, ptr %r50
  %r58 = load i64, ptr %r53
  %r59 = call ptr @bs_str_slice(ptr %r57, i64 0, i64 %r58)
  %r60 = ptrtoint ptr %r59 to i64
  store i64 %r60, ptr %r56
  br label %if_x_18
if_e_17:
  %r61 = load ptr, ptr %r50
  call void @bs_inc_rc(ptr %r61)
  %r62 = ptrtoint ptr %r61 to i64
  store i64 %r62, ptr %r56
  br label %if_x_18
if_x_18:
  %r63 = load i64, ptr %r56
  %r64 = inttoptr i64 %r63 to ptr
  store ptr %r64, ptr %r65
  call void @bs_inc_rc(ptr %r64)
  %r66 = load i64, ptr %r53
  %r67 = icmp sge i64 %r66, 0
  store i64 0, ptr %r68
  br i1 %r67, label %if_t_19, label %if_e_20
if_t_19:
  %r69 = load ptr, ptr %r50
  %r70 = load i64, ptr %r53
  %r71 = add i64 %r70, 1
  %r72 = load ptr, ptr %r50
  %r73 = getelementptr inbounds i8, ptr %r72, i64 12
  %r74 = load i32, ptr %r73
  %r75 = zext i32 %r74 to i64
  %r76 = call ptr @bs_str_slice(ptr %r69, i64 %r71, i64 %r75)
  %r77 = call ptr @bs_str_trim(ptr %r76)
  %r78 = ptrtoint ptr %r77 to i64
  store i64 %r78, ptr %r68
  br label %if_x_21
if_e_20:
  %r79 = ptrtoint ptr @.str_4 to i64
  store i64 %r79, ptr %r68
  br label %if_x_21
if_x_21:
  %r80 = load i64, ptr %r68
  %r81 = inttoptr i64 %r80 to ptr
  store ptr %r81, ptr %r82
  call void @bs_inc_rc(ptr %r81)
  %r83 = load ptr, ptr %r65
  %r84 = call ptr @bs_sha256(ptr %r83)
  %r85 = call ptr @bs_str_slice(ptr %r84, i64 0, i64 12)
  store ptr %r85, ptr %r86
  %r87 = call ptr @bs_fn_boundaries_main_bs_find_pkg_cache_dir()
  store ptr %r87, ptr %r88
  %r89 = load ptr, ptr %r88
  %r90 = load ptr, ptr %r2
  %r91 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r89, ptr %r90)
  store ptr %r91, ptr %r92
  %r93 = load ptr, ptr %r92
  %r94 = call ptr @bs_fs_mkdir(ptr %r93)
  store ptr %r94, ptr %r95
  %r96 = load ptr, ptr %r92
  %r97 = load ptr, ptr %r86
  %r98 = call ptr @bs_str_concat(ptr @.str_45, ptr %r97)
  %r99 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r96, ptr %r98)
  store ptr %r99, ptr %r100
  %r102 = load i1, ptr %r4
  store i1 %r102, ptr %r101
  br i1 %r102, label %sc_rhs_22, label %sc_end_23
sc_rhs_22:
  %r103 = load ptr, ptr %r100
  %r104 = call i8 @bs_fs_is_dir(ptr %r103)
  %r105 = icmp ne i8 %r104, 0
  store i1 %r105, ptr %r101
  br label %sc_end_23
sc_end_23:
  %r106 = load i1, ptr %r101
  store i64 0, ptr %r107
  br i1 %r106, label %if_t_24, label %if_e_25
if_t_24:
  %r108 = load ptr, ptr %r100
  %r109 = call ptr @bs_fs_remove(ptr %r108)
  store ptr %r109, ptr %r110
  %r111 = load ptr, ptr %r110
  call void @bs_dec_rc(ptr %r111)
  store i64 0, ptr %r107
  br label %if_x_26
if_e_25:
  br label %if_x_26
if_x_26:
  %r112 = load i64, ptr %r107
  %r114 = load ptr, ptr %r100
  %r115 = call i8 @bs_fs_is_dir(ptr %r114)
  %r116 = icmp ne i8 %r115, 0
  store i1 %r116, ptr %r113
  br i1 %r116, label %sc_rhs_27, label %sc_end_28
sc_rhs_27:
  %r117 = load ptr, ptr %r100
  %r118 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r117, ptr @.str_37)
  %r119 = call i8 @bs_fs_is_dir(ptr %r118)
  %r120 = icmp ne i8 %r119, 0
  store i1 %r120, ptr %r113
  br label %sc_end_28
sc_end_28:
  %r121 = load i1, ptr %r113
  store i64 0, ptr %r122
  br i1 %r121, label %if_t_29, label %if_e_30
if_t_29:
  %r123 = load ptr, ptr %r100
  call void @bs_inc_rc(ptr %r123)
  %r124 = load ptr, ptr %r100
  %r125 = icmp ne ptr %r124, %r123
  br i1 %r125, label %arc_d_32, label %arc_s_33
arc_d_32:
  call void @bs_dec_rc(ptr %r124)
  br label %arc_s_33
arc_s_33:
  %r126 = load ptr, ptr %r95
  %r127 = icmp ne ptr %r126, %r123
  br i1 %r127, label %arc_d_34, label %arc_s_35
arc_d_34:
  call void @bs_dec_rc(ptr %r126)
  br label %arc_s_35
arc_s_35:
  %r128 = load ptr, ptr %r92
  %r129 = icmp ne ptr %r128, %r123
  br i1 %r129, label %arc_d_36, label %arc_s_37
arc_d_36:
  call void @bs_dec_rc(ptr %r128)
  br label %arc_s_37
arc_s_37:
  %r130 = load ptr, ptr %r88
  %r131 = icmp ne ptr %r130, %r123
  br i1 %r131, label %arc_d_38, label %arc_s_39
arc_d_38:
  call void @bs_dec_rc(ptr %r130)
  br label %arc_s_39
arc_s_39:
  %r132 = load ptr, ptr %r86
  %r133 = icmp ne ptr %r132, %r123
  br i1 %r133, label %arc_d_40, label %arc_s_41
arc_d_40:
  call void @bs_dec_rc(ptr %r132)
  br label %arc_s_41
arc_s_41:
  %r134 = load ptr, ptr %r82
  %r135 = icmp ne ptr %r134, %r123
  br i1 %r135, label %arc_d_42, label %arc_s_43
arc_d_42:
  call void @bs_dec_rc(ptr %r134)
  br label %arc_s_43
arc_s_43:
  %r136 = load ptr, ptr %r65
  %r137 = icmp ne ptr %r136, %r123
  br i1 %r137, label %arc_d_44, label %arc_s_45
arc_d_44:
  call void @bs_dec_rc(ptr %r136)
  br label %arc_s_45
arc_s_45:
  %r138 = load ptr, ptr %r50
  %r139 = icmp ne ptr %r138, %r123
  br i1 %r139, label %arc_d_46, label %arc_s_47
arc_d_46:
  call void @bs_dec_rc(ptr %r138)
  br label %arc_s_47
arc_s_47:
  ret ptr %r123
if_e_30:
  br label %if_x_31
if_x_31:
  %r140 = load i64, ptr %r122
  %r141 = inttoptr i64 %r140 to ptr
  %r142 = load ptr, ptr %r100
  %r143 = call ptr @bs_fs_mkdir(ptr %r142)
  store ptr %r143, ptr %r144
  %r145 = load ptr, ptr %r100
  %r146 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r145, ptr @.str_46)
  store ptr %r146, ptr %r147
  %r148 = trunc i64 0 to i32
  %r149 = call ptr @bs_alloc(i32 2, i32 %r148, i64 0)
  store ptr %r149, ptr %r150
  %r152 = load ptr, ptr %r65
  %r153 = call i8 @bs_str_starts_with(ptr %r152, ptr @.str_47)
  %r154 = icmp ne i8 %r153, 0
  store i1 %r154, ptr %r151
  br i1 %r154, label %sc_end_49, label %sc_rhs_48
sc_rhs_48:
  %r155 = load ptr, ptr %r65
  %r156 = call i8 @bs_str_starts_with(ptr %r155, ptr @.str_48)
  %r157 = icmp ne i8 %r156, 0
  store i1 %r157, ptr %r151
  br label %sc_end_49
sc_end_49:
  %r158 = load i1, ptr %r151
  store i64 0, ptr %r159
  br i1 %r158, label %if_t_50, label %if_e_51
if_t_50:
  %r160 = call ptr @bs_list_alloc(i64 4)
  %r161 = getelementptr inbounds i8, ptr %r160, i64 24
  %r162 = load ptr, ptr %r161
  call void @bs_inc_rc(ptr @.str_50)
  %r163 = ptrtoint ptr @.str_50 to i64
  %r164 = getelementptr inbounds i64, ptr %r162, i64 0
  store i64 %r163, ptr %r164
  %r165 = load ptr, ptr %r65
  call void @bs_inc_rc(ptr %r165)
  %r166 = ptrtoint ptr %r165 to i64
  %r167 = getelementptr inbounds i64, ptr %r162, i64 1
  store i64 %r166, ptr %r167
  call void @bs_inc_rc(ptr @.str_51)
  %r168 = ptrtoint ptr @.str_51 to i64
  %r169 = getelementptr inbounds i64, ptr %r162, i64 2
  store i64 %r168, ptr %r169
  %r170 = load ptr, ptr %r147
  call void @bs_inc_rc(ptr %r170)
  %r171 = ptrtoint ptr %r170 to i64
  %r172 = getelementptr inbounds i64, ptr %r162, i64 3
  store i64 %r171, ptr %r172
  %r173 = call ptr @bs_proc_exec(ptr @.str_49, ptr %r160)
  store ptr %r173, ptr %r174
  %r175 = load ptr, ptr %r147
  %r176 = call ptr @bs_fs_read_bytes(ptr %r175)
  %r177 = getelementptr inbounds i8, ptr %r176, i64 16
  %r178 = load i64, ptr %r177
  %r179 = icmp eq i64 %r178, 0
  br i1 %r179, label %coal_fb_53, label %coal_ok_54
coal_fb_53:
  %r181 = trunc i64 0 to i32
  %r182 = call ptr @bs_alloc(i32 2, i32 %r181, i64 0)
  store ptr %r182, ptr %r180
  br label %coal_end_55
coal_ok_54:
  %r183 = getelementptr inbounds i8, ptr %r176, i64 24
  %r184 = load i64, ptr %r183
  %r185 = inttoptr i64 %r184 to ptr
  store ptr %r185, ptr %r180
  br label %coal_end_55
coal_end_55:
  %r186 = load ptr, ptr %r180
  call void @bs_inc_rc(ptr %r186)
  store ptr %r186, ptr %r150
  %r187 = load ptr, ptr %r174
  call void @bs_dec_rc(ptr %r187)
  store i64 0, ptr %r159
  br label %if_x_52
if_e_51:
  %r189 = load ptr, ptr %r65
  %r190 = call i8 @bs_str_starts_with(ptr %r189, ptr @.str_2)
  %r191 = icmp ne i8 %r190, 0
  store i1 %r191, ptr %r188
  br i1 %r191, label %sc_end_57, label %sc_rhs_56
sc_rhs_56:
  %r192 = load ptr, ptr %r65
  %r193 = call i8 @bs_str_contains(ptr %r192, ptr @.str_38)
  %r194 = icmp ne i8 %r193, 0
  store i1 %r194, ptr %r188
  br label %sc_end_57
sc_end_57:
  %r195 = load i1, ptr %r188
  store i64 0, ptr %r196
  br i1 %r195, label %if_t_58, label %if_e_59
if_t_58:
  %r197 = load ptr, ptr %r65
  %r198 = call ptr @bs_fn_boundaries_main_bs_normalize_path(ptr %r197)
  %r199 = ptrtoint ptr %r198 to i64
  store i64 %r199, ptr %r196
  br label %if_x_60
if_e_59:
  %r200 = load ptr, ptr %r1
  %r201 = load ptr, ptr %r65
  %r202 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r200, ptr %r201)
  %r203 = call ptr @bs_fn_boundaries_main_bs_normalize_path(ptr %r202)
  %r204 = ptrtoint ptr %r203 to i64
  store i64 %r204, ptr %r196
  br label %if_x_60
if_x_60:
  %r205 = load i64, ptr %r196
  %r206 = inttoptr i64 %r205 to ptr
  store ptr %r206, ptr %r207
  call void @bs_inc_rc(ptr %r206)
  %r208 = load ptr, ptr %r207
  %r209 = call ptr @bs_fs_read_bytes(ptr %r208)
  %r210 = getelementptr inbounds i8, ptr %r209, i64 16
  %r211 = load i64, ptr %r210
  %r212 = icmp eq i64 %r211, 0
  br i1 %r212, label %coal_fb_61, label %coal_ok_62
coal_fb_61:
  %r214 = trunc i64 0 to i32
  %r215 = call ptr @bs_alloc(i32 2, i32 %r214, i64 0)
  store ptr %r215, ptr %r213
  br label %coal_end_63
coal_ok_62:
  %r216 = getelementptr inbounds i8, ptr %r209, i64 24
  %r217 = load i64, ptr %r216
  %r218 = inttoptr i64 %r217 to ptr
  store ptr %r218, ptr %r213
  br label %coal_end_63
coal_end_63:
  %r219 = load ptr, ptr %r213
  call void @bs_inc_rc(ptr %r219)
  store ptr %r219, ptr %r150
  %r220 = load ptr, ptr %r207
  call void @bs_dec_rc(ptr %r220)
  store i64 0, ptr %r159
  br label %if_x_52
if_x_52:
  %r221 = load i64, ptr %r159
  %r222 = load ptr, ptr %r150
  %r223 = getelementptr inbounds i8, ptr %r222, i64 12
  %r224 = load i32, ptr %r223
  %r225 = zext i32 %r224 to i64
  %r226 = icmp eq i64 %r225, 0
  store i64 0, ptr %r227
  br i1 %r226, label %if_t_64, label %if_e_65
if_t_64:
  %r228 = load ptr, ptr %r2
  %r229 = call ptr @bs_str_concat(ptr @.str_52, ptr %r228)
  %r230 = call ptr @bs_str_concat(ptr %r229, ptr @.str_53)
  %r231 = load ptr, ptr %r65
  %r232 = call ptr @bs_str_concat(ptr %r230, ptr %r231)
  %r233 = call ptr @bs_str_concat(ptr %r232, ptr @.str_54)
  call void @bs_cli_print(ptr %r233)
  %r234 = load ptr, ptr %r150
  %r235 = icmp ne ptr %r234, @.str_4
  br i1 %r235, label %arc_d_67, label %arc_s_68
arc_d_67:
  call void @bs_dec_rc(ptr %r234)
  br label %arc_s_68
arc_s_68:
  %r236 = load ptr, ptr %r147
  %r237 = icmp ne ptr %r236, @.str_4
  br i1 %r237, label %arc_d_69, label %arc_s_70
arc_d_69:
  call void @bs_dec_rc(ptr %r236)
  br label %arc_s_70
arc_s_70:
  %r238 = load ptr, ptr %r144
  %r239 = icmp ne ptr %r238, @.str_4
  br i1 %r239, label %arc_d_71, label %arc_s_72
arc_d_71:
  call void @bs_dec_rc(ptr %r238)
  br label %arc_s_72
arc_s_72:
  %r240 = load ptr, ptr %r100
  %r241 = icmp ne ptr %r240, @.str_4
  br i1 %r241, label %arc_d_73, label %arc_s_74
arc_d_73:
  call void @bs_dec_rc(ptr %r240)
  br label %arc_s_74
arc_s_74:
  %r242 = load ptr, ptr %r95
  %r243 = icmp ne ptr %r242, @.str_4
  br i1 %r243, label %arc_d_75, label %arc_s_76
arc_d_75:
  call void @bs_dec_rc(ptr %r242)
  br label %arc_s_76
arc_s_76:
  %r244 = load ptr, ptr %r92
  %r245 = icmp ne ptr %r244, @.str_4
  br i1 %r245, label %arc_d_77, label %arc_s_78
arc_d_77:
  call void @bs_dec_rc(ptr %r244)
  br label %arc_s_78
arc_s_78:
  %r246 = load ptr, ptr %r88
  %r247 = icmp ne ptr %r246, @.str_4
  br i1 %r247, label %arc_d_79, label %arc_s_80
arc_d_79:
  call void @bs_dec_rc(ptr %r246)
  br label %arc_s_80
arc_s_80:
  %r248 = load ptr, ptr %r86
  %r249 = icmp ne ptr %r248, @.str_4
  br i1 %r249, label %arc_d_81, label %arc_s_82
arc_d_81:
  call void @bs_dec_rc(ptr %r248)
  br label %arc_s_82
arc_s_82:
  %r250 = load ptr, ptr %r82
  %r251 = icmp ne ptr %r250, @.str_4
  br i1 %r251, label %arc_d_83, label %arc_s_84
arc_d_83:
  call void @bs_dec_rc(ptr %r250)
  br label %arc_s_84
arc_s_84:
  %r252 = load ptr, ptr %r65
  %r253 = icmp ne ptr %r252, @.str_4
  br i1 %r253, label %arc_d_85, label %arc_s_86
arc_d_85:
  call void @bs_dec_rc(ptr %r252)
  br label %arc_s_86
arc_s_86:
  %r254 = load ptr, ptr %r50
  %r255 = icmp ne ptr %r254, @.str_4
  br i1 %r255, label %arc_d_87, label %arc_s_88
arc_d_87:
  call void @bs_dec_rc(ptr %r254)
  br label %arc_s_88
arc_s_88:
  ret ptr @.str_4
if_e_65:
  br label %if_x_66
if_x_66:
  %r256 = load i64, ptr %r227
  %r257 = inttoptr i64 %r256 to ptr
  %r258 = load ptr, ptr %r150
  %r259 = call ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr %r258)
  store ptr %r259, ptr %r260
  %r261 = load ptr, ptr %r100
  %r262 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r261, ptr @.str_37)
  %r263 = call ptr @bs_fs_mkdir(ptr %r262)
  store ptr %r263, ptr %r264
  %r265 = load ptr, ptr %r260
  %r266 = call ptr @bs_map_keys(ptr %r265)
  %r267 = getelementptr inbounds i8, ptr %r266, i64 12
  %r268 = load i32, ptr %r267
  %r269 = zext i32 %r268 to i64
  %r270 = getelementptr inbounds i8, ptr %r266, i64 24
  %r271 = load ptr, ptr %r270
  store i64 0, ptr %r272
  br label %f_c_89
f_c_89:
  %r274 = load i64, ptr %r272
  %r275 = icmp slt i64 %r274, %r269
  br i1 %r275, label %f_b_90, label %f_e_92
f_b_90:
  %r276 = getelementptr inbounds i64, ptr %r271, i64 %r274
  %r277 = load i64, ptr %r276
  %r278 = inttoptr i64 %r277 to ptr
  store ptr %r278, ptr %r273
  %r280 = load ptr, ptr %r273
  %r281 = call i8 @bs_str_eq(ptr %r280, ptr @.str_55)
  %r282 = icmp ne i8 %r281, 0
  store i1 %r282, ptr %r279
  br i1 %r282, label %sc_end_94, label %sc_rhs_93
sc_rhs_93:
  %r284 = load ptr, ptr %r273
  %r285 = call i8 @bs_str_starts_with(ptr %r284, ptr @.str_56)
  %r286 = icmp ne i8 %r285, 0
  store i1 %r286, ptr %r283
  br i1 %r286, label %sc_rhs_95, label %sc_end_96
sc_rhs_95:
  %r287 = load ptr, ptr %r273
  %r288 = call i8 @bs_str_ends_with(ptr %r287, ptr @.str_13)
  %r289 = icmp ne i8 %r288, 0
  store i1 %r289, ptr %r283
  br label %sc_end_96
sc_end_96:
  %r290 = load i1, ptr %r283
  store i1 %r290, ptr %r279
  br label %sc_end_94
sc_end_94:
  %r291 = load i1, ptr %r279
  store i64 0, ptr %r292
  br i1 %r291, label %if_t_97, label %if_e_98
if_t_97:
  %r293 = load ptr, ptr %r100
  %r294 = load ptr, ptr %r273
  %r295 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r293, ptr %r294)
  %r296 = load ptr, ptr %r260
  %r297 = load ptr, ptr %r273
  %r298 = call ptr @bs_map_get(ptr %r296, ptr %r297)
  %r299 = getelementptr inbounds i8, ptr %r298, i64 16
  %r300 = load i64, ptr %r299
  %r301 = icmp eq i64 %r300, 0
  br i1 %r301, label %coal_fb_100, label %coal_ok_101
coal_fb_100:
  store ptr @.str_4, ptr %r302
  br label %coal_end_102
coal_ok_101:
  %r303 = getelementptr inbounds i8, ptr %r298, i64 24
  %r304 = load i64, ptr %r303
  %r305 = inttoptr i64 %r304 to ptr
  store ptr %r305, ptr %r302
  br label %coal_end_102
coal_end_102:
  %r306 = load ptr, ptr %r302
  %r307 = call ptr @bs_fs_write(ptr %r295, ptr %r306)
  store ptr %r307, ptr %r308
  %r309 = load ptr, ptr %r308
  call void @bs_dec_rc(ptr %r309)
  store i64 0, ptr %r292
  br label %if_x_99
if_e_98:
  br label %if_x_99
if_x_99:
  %r310 = load i64, ptr %r292
  br label %f_s_91
f_s_91:
  %r311 = add i64 %r274, 1
  store i64 %r311, ptr %r272
  br label %f_c_89
f_e_92:
  %r312 = load ptr, ptr %r82
  %r313 = call i8 @bs_str_eq(ptr %r312, ptr @.str_4)
  %r314 = icmp ne i8 %r313, 0
  %r315 = xor i1 %r314, true
  store i64 0, ptr %r316
  br i1 %r315, label %if_t_103, label %if_e_104
if_t_103:
  %r317 = load ptr, ptr %r100
  %r318 = call ptr @bs_fn_boundaries_main_bs_hash_dep_core(ptr %r317)
  store ptr %r318, ptr %r319
  %r320 = load ptr, ptr %r319
  %r321 = load ptr, ptr %r82
  %r322 = call i8 @bs_str_eq(ptr %r320, ptr %r321)
  %r323 = icmp ne i8 %r322, 0
  %r324 = xor i1 %r323, true
  store i64 0, ptr %r325
  br i1 %r324, label %if_t_106, label %if_e_107
if_t_106:
  %r326 = load ptr, ptr %r2
  %r327 = call ptr @bs_str_concat(ptr @.str_57, ptr %r326)
  %r328 = call ptr @bs_str_concat(ptr %r327, ptr @.str_58)
  %r329 = load ptr, ptr %r82
  %r330 = call ptr @bs_str_concat(ptr %r328, ptr %r329)
  %r331 = call ptr @bs_str_concat(ptr %r330, ptr @.str_59)
  %r332 = load ptr, ptr %r319
  %r333 = call ptr @bs_str_concat(ptr %r331, ptr %r332)
  call void @bs_cli_print(ptr %r333)
  %r334 = load ptr, ptr %r319
  %r335 = icmp ne ptr %r334, @.str_4
  br i1 %r335, label %arc_d_109, label %arc_s_110
arc_d_109:
  call void @bs_dec_rc(ptr %r334)
  br label %arc_s_110
arc_s_110:
  %r336 = load ptr, ptr %r264
  %r337 = icmp ne ptr %r336, @.str_4
  br i1 %r337, label %arc_d_111, label %arc_s_112
arc_d_111:
  call void @bs_dec_rc(ptr %r336)
  br label %arc_s_112
arc_s_112:
  %r338 = load ptr, ptr %r260
  %r339 = icmp ne ptr %r338, @.str_4
  br i1 %r339, label %arc_d_113, label %arc_s_114
arc_d_113:
  call void @bs_dec_rc(ptr %r338)
  br label %arc_s_114
arc_s_114:
  %r340 = load ptr, ptr %r150
  %r341 = icmp ne ptr %r340, @.str_4
  br i1 %r341, label %arc_d_115, label %arc_s_116
arc_d_115:
  call void @bs_dec_rc(ptr %r340)
  br label %arc_s_116
arc_s_116:
  %r342 = load ptr, ptr %r147
  %r343 = icmp ne ptr %r342, @.str_4
  br i1 %r343, label %arc_d_117, label %arc_s_118
arc_d_117:
  call void @bs_dec_rc(ptr %r342)
  br label %arc_s_118
arc_s_118:
  %r344 = load ptr, ptr %r144
  %r345 = icmp ne ptr %r344, @.str_4
  br i1 %r345, label %arc_d_119, label %arc_s_120
arc_d_119:
  call void @bs_dec_rc(ptr %r344)
  br label %arc_s_120
arc_s_120:
  %r346 = load ptr, ptr %r100
  %r347 = icmp ne ptr %r346, @.str_4
  br i1 %r347, label %arc_d_121, label %arc_s_122
arc_d_121:
  call void @bs_dec_rc(ptr %r346)
  br label %arc_s_122
arc_s_122:
  %r348 = load ptr, ptr %r95
  %r349 = icmp ne ptr %r348, @.str_4
  br i1 %r349, label %arc_d_123, label %arc_s_124
arc_d_123:
  call void @bs_dec_rc(ptr %r348)
  br label %arc_s_124
arc_s_124:
  %r350 = load ptr, ptr %r92
  %r351 = icmp ne ptr %r350, @.str_4
  br i1 %r351, label %arc_d_125, label %arc_s_126
arc_d_125:
  call void @bs_dec_rc(ptr %r350)
  br label %arc_s_126
arc_s_126:
  %r352 = load ptr, ptr %r88
  %r353 = icmp ne ptr %r352, @.str_4
  br i1 %r353, label %arc_d_127, label %arc_s_128
arc_d_127:
  call void @bs_dec_rc(ptr %r352)
  br label %arc_s_128
arc_s_128:
  %r354 = load ptr, ptr %r86
  %r355 = icmp ne ptr %r354, @.str_4
  br i1 %r355, label %arc_d_129, label %arc_s_130
arc_d_129:
  call void @bs_dec_rc(ptr %r354)
  br label %arc_s_130
arc_s_130:
  %r356 = load ptr, ptr %r82
  %r357 = icmp ne ptr %r356, @.str_4
  br i1 %r357, label %arc_d_131, label %arc_s_132
arc_d_131:
  call void @bs_dec_rc(ptr %r356)
  br label %arc_s_132
arc_s_132:
  %r358 = load ptr, ptr %r65
  %r359 = icmp ne ptr %r358, @.str_4
  br i1 %r359, label %arc_d_133, label %arc_s_134
arc_d_133:
  call void @bs_dec_rc(ptr %r358)
  br label %arc_s_134
arc_s_134:
  %r360 = load ptr, ptr %r50
  %r361 = icmp ne ptr %r360, @.str_4
  br i1 %r361, label %arc_d_135, label %arc_s_136
arc_d_135:
  call void @bs_dec_rc(ptr %r360)
  br label %arc_s_136
arc_s_136:
  ret ptr @.str_4
if_e_107:
  br label %if_x_108
if_x_108:
  %r362 = load i64, ptr %r325
  %r363 = inttoptr i64 %r362 to ptr
  call void @bs_inc_rc(ptr %r363)
  %r364 = load ptr, ptr %r319
  %r365 = icmp ne ptr %r364, %r363
  br i1 %r365, label %arc_d_137, label %arc_s_138
arc_d_137:
  call void @bs_dec_rc(ptr %r364)
  br label %arc_s_138
arc_s_138:
  %r366 = ptrtoint ptr %r363 to i64
  store i64 %r366, ptr %r316
  br label %if_x_105
if_e_104:
  br label %if_x_105
if_x_105:
  %r367 = load i64, ptr %r316
  %r368 = inttoptr i64 %r367 to ptr
  %r369 = load ptr, ptr %r100
  call void @bs_inc_rc(ptr %r369)
  %r370 = load ptr, ptr %r264
  %r371 = icmp ne ptr %r370, %r369
  br i1 %r371, label %arc_d_139, label %arc_s_140
arc_d_139:
  call void @bs_dec_rc(ptr %r370)
  br label %arc_s_140
arc_s_140:
  %r372 = load ptr, ptr %r260
  %r373 = icmp ne ptr %r372, %r369
  br i1 %r373, label %arc_d_141, label %arc_s_142
arc_d_141:
  call void @bs_dec_rc(ptr %r372)
  br label %arc_s_142
arc_s_142:
  %r374 = load ptr, ptr %r150
  %r375 = icmp ne ptr %r374, %r369
  br i1 %r375, label %arc_d_143, label %arc_s_144
arc_d_143:
  call void @bs_dec_rc(ptr %r374)
  br label %arc_s_144
arc_s_144:
  %r376 = load ptr, ptr %r147
  %r377 = icmp ne ptr %r376, %r369
  br i1 %r377, label %arc_d_145, label %arc_s_146
arc_d_145:
  call void @bs_dec_rc(ptr %r376)
  br label %arc_s_146
arc_s_146:
  %r378 = load ptr, ptr %r144
  %r379 = icmp ne ptr %r378, %r369
  br i1 %r379, label %arc_d_147, label %arc_s_148
arc_d_147:
  call void @bs_dec_rc(ptr %r378)
  br label %arc_s_148
arc_s_148:
  %r380 = load ptr, ptr %r100
  %r381 = icmp ne ptr %r380, %r369
  br i1 %r381, label %arc_d_149, label %arc_s_150
arc_d_149:
  call void @bs_dec_rc(ptr %r380)
  br label %arc_s_150
arc_s_150:
  %r382 = load ptr, ptr %r95
  %r383 = icmp ne ptr %r382, %r369
  br i1 %r383, label %arc_d_151, label %arc_s_152
arc_d_151:
  call void @bs_dec_rc(ptr %r382)
  br label %arc_s_152
arc_s_152:
  %r384 = load ptr, ptr %r92
  %r385 = icmp ne ptr %r384, %r369
  br i1 %r385, label %arc_d_153, label %arc_s_154
arc_d_153:
  call void @bs_dec_rc(ptr %r384)
  br label %arc_s_154
arc_s_154:
  %r386 = load ptr, ptr %r88
  %r387 = icmp ne ptr %r386, %r369
  br i1 %r387, label %arc_d_155, label %arc_s_156
arc_d_155:
  call void @bs_dec_rc(ptr %r386)
  br label %arc_s_156
arc_s_156:
  %r388 = load ptr, ptr %r86
  %r389 = icmp ne ptr %r388, %r369
  br i1 %r389, label %arc_d_157, label %arc_s_158
arc_d_157:
  call void @bs_dec_rc(ptr %r388)
  br label %arc_s_158
arc_s_158:
  %r390 = load ptr, ptr %r82
  %r391 = icmp ne ptr %r390, %r369
  br i1 %r391, label %arc_d_159, label %arc_s_160
arc_d_159:
  call void @bs_dec_rc(ptr %r390)
  br label %arc_s_160
arc_s_160:
  %r392 = load ptr, ptr %r65
  %r393 = icmp ne ptr %r392, %r369
  br i1 %r393, label %arc_d_161, label %arc_s_162
arc_d_161:
  call void @bs_dec_rc(ptr %r392)
  br label %arc_s_162
arc_s_162:
  %r394 = load ptr, ptr %r50
  %r395 = icmp ne ptr %r394, %r369
  br i1 %r395, label %arc_d_163, label %arc_s_164
arc_d_163:
  call void @bs_dec_rc(ptr %r394)
  br label %arc_s_164
arc_s_164:
  ret ptr %r369
if_e_14:
  br label %if_x_15
if_x_15:
  %r396 = load i64, ptr %r43
  %r397 = inttoptr i64 %r396 to ptr
  %r398 = load ptr, ptr %r3
  %r399 = call i8 @bs_str_starts_with(ptr %r398, ptr @.str_60)
  %r400 = icmp ne i8 %r399, 0
  store i64 0, ptr %r401
  br i1 %r400, label %if_t_165, label %if_e_166
if_t_165:
  %r402 = load ptr, ptr %r3
  %r403 = load ptr, ptr %r3
  %r404 = getelementptr inbounds i8, ptr %r403, i64 12
  %r405 = load i32, ptr %r404
  %r406 = zext i32 %r405 to i64
  %r407 = call ptr @bs_str_slice(ptr %r402, i64 4, i64 %r406)
  store ptr %r407, ptr %r408
  %r409 = load ptr, ptr %r408
  %r410 = call i64 @bs_str_index_of(ptr %r409, ptr @.str_40)
  store i64 %r410, ptr %r411
  %r412 = load i64, ptr %r411
  %r413 = icmp sge i64 %r412, 0
  store i64 0, ptr %r414
  br i1 %r413, label %if_t_168, label %if_e_169
if_t_168:
  %r415 = load ptr, ptr %r408
  %r416 = load i64, ptr %r411
  %r417 = call ptr @bs_str_slice(ptr %r415, i64 0, i64 %r416)
  %r418 = ptrtoint ptr %r417 to i64
  store i64 %r418, ptr %r414
  br label %if_x_170
if_e_169:
  %r419 = load ptr, ptr %r408
  call void @bs_inc_rc(ptr %r419)
  %r420 = ptrtoint ptr %r419 to i64
  store i64 %r420, ptr %r414
  br label %if_x_170
if_x_170:
  %r421 = load i64, ptr %r414
  %r422 = inttoptr i64 %r421 to ptr
  store ptr %r422, ptr %r423
  call void @bs_inc_rc(ptr %r422)
  %r424 = load i64, ptr %r411
  %r425 = icmp sge i64 %r424, 0
  store i64 0, ptr %r426
  br i1 %r425, label %if_t_171, label %if_e_172
if_t_171:
  %r427 = load ptr, ptr %r408
  %r428 = load i64, ptr %r411
  %r429 = add i64 %r428, 1
  %r430 = load ptr, ptr %r408
  %r431 = getelementptr inbounds i8, ptr %r430, i64 12
  %r432 = load i32, ptr %r431
  %r433 = zext i32 %r432 to i64
  %r434 = call ptr @bs_str_slice(ptr %r427, i64 %r429, i64 %r433)
  %r435 = ptrtoint ptr %r434 to i64
  store i64 %r435, ptr %r426
  br label %if_x_173
if_e_172:
  %r436 = ptrtoint ptr @.str_4 to i64
  store i64 %r436, ptr %r426
  br label %if_x_173
if_x_173:
  %r437 = load i64, ptr %r426
  %r438 = inttoptr i64 %r437 to ptr
  store ptr %r438, ptr %r439
  call void @bs_inc_rc(ptr %r438)
  %r440 = load ptr, ptr %r439
  %r441 = call i8 @bs_str_eq(ptr %r440, ptr @.str_4)
  %r442 = icmp ne i8 %r441, 0
  %r443 = xor i1 %r442, true
  store i64 0, ptr %r444
  br i1 %r443, label %if_t_174, label %if_e_175
if_t_174:
  %r445 = load ptr, ptr %r439
  %r446 = call ptr @bs_str_replace(ptr %r445, ptr @.str_2, ptr @.str_61)
  %r447 = call ptr @bs_str_replace(ptr %r446, ptr @.str_1, ptr @.str_61)
  %r448 = ptrtoint ptr %r447 to i64
  store i64 %r448, ptr %r444
  br label %if_x_176
if_e_175:
  %r449 = ptrtoint ptr @.str_62 to i64
  store i64 %r449, ptr %r444
  br label %if_x_176
if_x_176:
  %r450 = load i64, ptr %r444
  %r451 = inttoptr i64 %r450 to ptr
  store ptr %r451, ptr %r452
  call void @bs_inc_rc(ptr %r451)
  %r453 = call ptr @bs_fn_boundaries_main_bs_find_pkg_cache_dir()
  store ptr %r453, ptr %r454
  %r455 = load ptr, ptr %r454
  %r456 = load ptr, ptr %r2
  %r457 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r455, ptr %r456)
  store ptr %r457, ptr %r458
  %r459 = load ptr, ptr %r458
  %r460 = call ptr @bs_fs_mkdir(ptr %r459)
  store ptr %r460, ptr %r461
  %r462 = load ptr, ptr %r458
  %r463 = load ptr, ptr %r452
  %r464 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r462, ptr %r463)
  store ptr %r464, ptr %r465
  %r467 = load i1, ptr %r4
  store i1 %r467, ptr %r466
  br i1 %r467, label %sc_rhs_177, label %sc_end_178
sc_rhs_177:
  %r468 = load ptr, ptr %r465
  %r469 = call i8 @bs_fs_is_dir(ptr %r468)
  %r470 = icmp ne i8 %r469, 0
  store i1 %r470, ptr %r466
  br label %sc_end_178
sc_end_178:
  %r471 = load i1, ptr %r466
  store i64 0, ptr %r472
  br i1 %r471, label %if_t_179, label %if_e_180
if_t_179:
  %r473 = call ptr @bs_list_alloc(i64 6)
  %r474 = getelementptr inbounds i8, ptr %r473, i64 24
  %r475 = load ptr, ptr %r474
  call void @bs_inc_rc(ptr @.str_64)
  %r476 = ptrtoint ptr @.str_64 to i64
  %r477 = getelementptr inbounds i64, ptr %r475, i64 0
  store i64 %r476, ptr %r477
  %r478 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r478)
  %r479 = ptrtoint ptr %r478 to i64
  %r480 = getelementptr inbounds i64, ptr %r475, i64 1
  store i64 %r479, ptr %r480
  call void @bs_inc_rc(ptr @.str_65)
  %r481 = ptrtoint ptr @.str_65 to i64
  %r482 = getelementptr inbounds i64, ptr %r475, i64 2
  store i64 %r481, ptr %r482
  call void @bs_inc_rc(ptr @.str_66)
  %r483 = ptrtoint ptr @.str_66 to i64
  %r484 = getelementptr inbounds i64, ptr %r475, i64 3
  store i64 %r483, ptr %r484
  call void @bs_inc_rc(ptr @.str_67)
  %r485 = ptrtoint ptr @.str_67 to i64
  %r486 = getelementptr inbounds i64, ptr %r475, i64 4
  store i64 %r485, ptr %r486
  call void @bs_inc_rc(ptr @.str_68)
  %r487 = ptrtoint ptr @.str_68 to i64
  %r488 = getelementptr inbounds i64, ptr %r475, i64 5
  store i64 %r487, ptr %r488
  %r489 = call ptr @bs_proc_exec(ptr @.str_63, ptr %r473)
  store ptr %r489, ptr %r490
  %r491 = call ptr @bs_list_alloc(i64 5)
  %r492 = getelementptr inbounds i8, ptr %r491, i64 24
  %r493 = load ptr, ptr %r492
  call void @bs_inc_rc(ptr @.str_64)
  %r494 = ptrtoint ptr @.str_64 to i64
  %r495 = getelementptr inbounds i64, ptr %r493, i64 0
  store i64 %r494, ptr %r495
  %r496 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r496)
  %r497 = ptrtoint ptr %r496 to i64
  %r498 = getelementptr inbounds i64, ptr %r493, i64 1
  store i64 %r497, ptr %r498
  call void @bs_inc_rc(ptr @.str_69)
  %r499 = ptrtoint ptr @.str_69 to i64
  %r500 = getelementptr inbounds i64, ptr %r493, i64 2
  store i64 %r499, ptr %r500
  call void @bs_inc_rc(ptr @.str_70)
  %r501 = ptrtoint ptr @.str_70 to i64
  %r502 = getelementptr inbounds i64, ptr %r493, i64 3
  store i64 %r501, ptr %r502
  call void @bs_inc_rc(ptr @.str_71)
  %r503 = ptrtoint ptr @.str_71 to i64
  %r504 = getelementptr inbounds i64, ptr %r493, i64 4
  store i64 %r503, ptr %r504
  %r505 = call ptr @bs_proc_exec(ptr @.str_63, ptr %r491)
  store ptr %r505, ptr %r506
  %r507 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r507)
  %r508 = load ptr, ptr %r506
  %r509 = icmp ne ptr %r508, %r507
  br i1 %r509, label %arc_d_182, label %arc_s_183
arc_d_182:
  call void @bs_dec_rc(ptr %r508)
  br label %arc_s_183
arc_s_183:
  %r510 = load ptr, ptr %r490
  %r511 = icmp ne ptr %r510, %r507
  br i1 %r511, label %arc_d_184, label %arc_s_185
arc_d_184:
  call void @bs_dec_rc(ptr %r510)
  br label %arc_s_185
arc_s_185:
  %r512 = load ptr, ptr %r465
  %r513 = icmp ne ptr %r512, %r507
  br i1 %r513, label %arc_d_186, label %arc_s_187
arc_d_186:
  call void @bs_dec_rc(ptr %r512)
  br label %arc_s_187
arc_s_187:
  %r514 = load ptr, ptr %r461
  %r515 = icmp ne ptr %r514, %r507
  br i1 %r515, label %arc_d_188, label %arc_s_189
arc_d_188:
  call void @bs_dec_rc(ptr %r514)
  br label %arc_s_189
arc_s_189:
  %r516 = load ptr, ptr %r458
  %r517 = icmp ne ptr %r516, %r507
  br i1 %r517, label %arc_d_190, label %arc_s_191
arc_d_190:
  call void @bs_dec_rc(ptr %r516)
  br label %arc_s_191
arc_s_191:
  %r518 = load ptr, ptr %r454
  %r519 = icmp ne ptr %r518, %r507
  br i1 %r519, label %arc_d_192, label %arc_s_193
arc_d_192:
  call void @bs_dec_rc(ptr %r518)
  br label %arc_s_193
arc_s_193:
  %r520 = load ptr, ptr %r452
  %r521 = icmp ne ptr %r520, %r507
  br i1 %r521, label %arc_d_194, label %arc_s_195
arc_d_194:
  call void @bs_dec_rc(ptr %r520)
  br label %arc_s_195
arc_s_195:
  %r522 = load ptr, ptr %r439
  %r523 = icmp ne ptr %r522, %r507
  br i1 %r523, label %arc_d_196, label %arc_s_197
arc_d_196:
  call void @bs_dec_rc(ptr %r522)
  br label %arc_s_197
arc_s_197:
  %r524 = load ptr, ptr %r423
  %r525 = icmp ne ptr %r524, %r507
  br i1 %r525, label %arc_d_198, label %arc_s_199
arc_d_198:
  call void @bs_dec_rc(ptr %r524)
  br label %arc_s_199
arc_s_199:
  %r526 = load ptr, ptr %r408
  %r527 = icmp ne ptr %r526, %r507
  br i1 %r527, label %arc_d_200, label %arc_s_201
arc_d_200:
  call void @bs_dec_rc(ptr %r526)
  br label %arc_s_201
arc_s_201:
  ret ptr %r507
if_e_180:
  br label %if_x_181
if_x_181:
  %r528 = load i64, ptr %r472
  %r529 = inttoptr i64 %r528 to ptr
  %r530 = load ptr, ptr %r465
  %r531 = call i8 @bs_fs_is_dir(ptr %r530)
  %r532 = icmp ne i8 %r531, 0
  store i64 0, ptr %r533
  br i1 %r532, label %if_t_202, label %if_e_203
if_t_202:
  %r534 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r534)
  %r535 = load ptr, ptr %r465
  %r536 = icmp ne ptr %r535, %r534
  br i1 %r536, label %arc_d_205, label %arc_s_206
arc_d_205:
  call void @bs_dec_rc(ptr %r535)
  br label %arc_s_206
arc_s_206:
  %r537 = load ptr, ptr %r461
  %r538 = icmp ne ptr %r537, %r534
  br i1 %r538, label %arc_d_207, label %arc_s_208
arc_d_207:
  call void @bs_dec_rc(ptr %r537)
  br label %arc_s_208
arc_s_208:
  %r539 = load ptr, ptr %r458
  %r540 = icmp ne ptr %r539, %r534
  br i1 %r540, label %arc_d_209, label %arc_s_210
arc_d_209:
  call void @bs_dec_rc(ptr %r539)
  br label %arc_s_210
arc_s_210:
  %r541 = load ptr, ptr %r454
  %r542 = icmp ne ptr %r541, %r534
  br i1 %r542, label %arc_d_211, label %arc_s_212
arc_d_211:
  call void @bs_dec_rc(ptr %r541)
  br label %arc_s_212
arc_s_212:
  %r543 = load ptr, ptr %r452
  %r544 = icmp ne ptr %r543, %r534
  br i1 %r544, label %arc_d_213, label %arc_s_214
arc_d_213:
  call void @bs_dec_rc(ptr %r543)
  br label %arc_s_214
arc_s_214:
  %r545 = load ptr, ptr %r439
  %r546 = icmp ne ptr %r545, %r534
  br i1 %r546, label %arc_d_215, label %arc_s_216
arc_d_215:
  call void @bs_dec_rc(ptr %r545)
  br label %arc_s_216
arc_s_216:
  %r547 = load ptr, ptr %r423
  %r548 = icmp ne ptr %r547, %r534
  br i1 %r548, label %arc_d_217, label %arc_s_218
arc_d_217:
  call void @bs_dec_rc(ptr %r547)
  br label %arc_s_218
arc_s_218:
  %r549 = load ptr, ptr %r408
  %r550 = icmp ne ptr %r549, %r534
  br i1 %r550, label %arc_d_219, label %arc_s_220
arc_d_219:
  call void @bs_dec_rc(ptr %r549)
  br label %arc_s_220
arc_s_220:
  ret ptr %r534
if_e_203:
  br label %if_x_204
if_x_204:
  %r551 = load i64, ptr %r533
  %r552 = inttoptr i64 %r551 to ptr
  %r553 = call ptr @bs_list_alloc(i64 3)
  %r554 = getelementptr inbounds i8, ptr %r553, i64 24
  %r555 = load ptr, ptr %r554
  call void @bs_inc_rc(ptr @.str_72)
  %r556 = ptrtoint ptr @.str_72 to i64
  %r557 = getelementptr inbounds i64, ptr %r555, i64 0
  store i64 %r556, ptr %r557
  call void @bs_inc_rc(ptr @.str_66)
  %r558 = ptrtoint ptr @.str_66 to i64
  %r559 = getelementptr inbounds i64, ptr %r555, i64 1
  store i64 %r558, ptr %r559
  call void @bs_inc_rc(ptr @.str_67)
  %r560 = ptrtoint ptr @.str_67 to i64
  %r561 = getelementptr inbounds i64, ptr %r555, i64 2
  store i64 %r560, ptr %r561
  store ptr %r553, ptr %r562
  %r563 = load ptr, ptr %r439
  %r564 = call i8 @bs_str_eq(ptr %r563, ptr @.str_4)
  %r565 = icmp ne i8 %r564, 0
  %r566 = xor i1 %r565, true
  store i64 0, ptr %r567
  br i1 %r566, label %if_t_221, label %if_e_222
if_t_221:
  %r568 = load ptr, ptr %r562
  call void @bs_inc_rc(ptr @.str_73)
  %r569 = ptrtoint ptr @.str_73 to i64
  %r570 = call ptr @bs_list_push(ptr %r568, i64 %r569)
  %r571 = load ptr, ptr %r439
  call void @bs_inc_rc(ptr %r571)
  %r572 = ptrtoint ptr %r571 to i64
  %r573 = call ptr @bs_list_push(ptr %r570, i64 %r572)
  store ptr %r573, ptr %r562
  store i64 0, ptr %r567
  br label %if_x_223
if_e_222:
  br label %if_x_223
if_x_223:
  %r574 = load i64, ptr %r567
  %r575 = load ptr, ptr %r562
  %r576 = load ptr, ptr %r423
  call void @bs_inc_rc(ptr %r576)
  %r577 = ptrtoint ptr %r576 to i64
  %r578 = call ptr @bs_list_push(ptr %r575, i64 %r577)
  %r579 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r579)
  %r580 = ptrtoint ptr %r579 to i64
  %r581 = call ptr @bs_list_push(ptr %r578, i64 %r580)
  store ptr %r581, ptr %r562
  %r582 = load ptr, ptr %r562
  %r583 = call ptr @bs_proc_exec(ptr @.str_63, ptr %r582)
  store ptr %r583, ptr %r584
  %r585 = load ptr, ptr %r465
  %r586 = call i8 @bs_fs_is_dir(ptr %r585)
  %r587 = icmp ne i8 %r586, 0
  store i64 0, ptr %r588
  br i1 %r587, label %if_t_224, label %if_e_225
if_t_224:
  %r589 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r589)
  %r590 = load ptr, ptr %r584
  %r591 = icmp ne ptr %r590, %r589
  br i1 %r591, label %arc_d_227, label %arc_s_228
arc_d_227:
  call void @bs_dec_rc(ptr %r590)
  br label %arc_s_228
arc_s_228:
  %r592 = load ptr, ptr %r562
  %r593 = icmp ne ptr %r592, %r589
  br i1 %r593, label %arc_d_229, label %arc_s_230
arc_d_229:
  call void @bs_dec_rc(ptr %r592)
  br label %arc_s_230
arc_s_230:
  %r594 = load ptr, ptr %r465
  %r595 = icmp ne ptr %r594, %r589
  br i1 %r595, label %arc_d_231, label %arc_s_232
arc_d_231:
  call void @bs_dec_rc(ptr %r594)
  br label %arc_s_232
arc_s_232:
  %r596 = load ptr, ptr %r461
  %r597 = icmp ne ptr %r596, %r589
  br i1 %r597, label %arc_d_233, label %arc_s_234
arc_d_233:
  call void @bs_dec_rc(ptr %r596)
  br label %arc_s_234
arc_s_234:
  %r598 = load ptr, ptr %r458
  %r599 = icmp ne ptr %r598, %r589
  br i1 %r599, label %arc_d_235, label %arc_s_236
arc_d_235:
  call void @bs_dec_rc(ptr %r598)
  br label %arc_s_236
arc_s_236:
  %r600 = load ptr, ptr %r454
  %r601 = icmp ne ptr %r600, %r589
  br i1 %r601, label %arc_d_237, label %arc_s_238
arc_d_237:
  call void @bs_dec_rc(ptr %r600)
  br label %arc_s_238
arc_s_238:
  %r602 = load ptr, ptr %r452
  %r603 = icmp ne ptr %r602, %r589
  br i1 %r603, label %arc_d_239, label %arc_s_240
arc_d_239:
  call void @bs_dec_rc(ptr %r602)
  br label %arc_s_240
arc_s_240:
  %r604 = load ptr, ptr %r439
  %r605 = icmp ne ptr %r604, %r589
  br i1 %r605, label %arc_d_241, label %arc_s_242
arc_d_241:
  call void @bs_dec_rc(ptr %r604)
  br label %arc_s_242
arc_s_242:
  %r606 = load ptr, ptr %r423
  %r607 = icmp ne ptr %r606, %r589
  br i1 %r607, label %arc_d_243, label %arc_s_244
arc_d_243:
  call void @bs_dec_rc(ptr %r606)
  br label %arc_s_244
arc_s_244:
  %r608 = load ptr, ptr %r408
  %r609 = icmp ne ptr %r608, %r589
  br i1 %r609, label %arc_d_245, label %arc_s_246
arc_d_245:
  call void @bs_dec_rc(ptr %r608)
  br label %arc_s_246
arc_s_246:
  ret ptr %r589
if_e_225:
  br label %if_x_226
if_x_226:
  %r610 = load i64, ptr %r588
  %r611 = inttoptr i64 %r610 to ptr
  call void @bs_inc_rc(ptr %r611)
  %r612 = load ptr, ptr %r584
  %r613 = icmp ne ptr %r612, %r611
  br i1 %r613, label %arc_d_247, label %arc_s_248
arc_d_247:
  call void @bs_dec_rc(ptr %r612)
  br label %arc_s_248
arc_s_248:
  %r614 = load ptr, ptr %r562
  %r615 = icmp ne ptr %r614, %r611
  br i1 %r615, label %arc_d_249, label %arc_s_250
arc_d_249:
  call void @bs_dec_rc(ptr %r614)
  br label %arc_s_250
arc_s_250:
  %r616 = load ptr, ptr %r465
  %r617 = icmp ne ptr %r616, %r611
  br i1 %r617, label %arc_d_251, label %arc_s_252
arc_d_251:
  call void @bs_dec_rc(ptr %r616)
  br label %arc_s_252
arc_s_252:
  %r618 = load ptr, ptr %r461
  %r619 = icmp ne ptr %r618, %r611
  br i1 %r619, label %arc_d_253, label %arc_s_254
arc_d_253:
  call void @bs_dec_rc(ptr %r618)
  br label %arc_s_254
arc_s_254:
  %r620 = load ptr, ptr %r458
  %r621 = icmp ne ptr %r620, %r611
  br i1 %r621, label %arc_d_255, label %arc_s_256
arc_d_255:
  call void @bs_dec_rc(ptr %r620)
  br label %arc_s_256
arc_s_256:
  %r622 = load ptr, ptr %r454
  %r623 = icmp ne ptr %r622, %r611
  br i1 %r623, label %arc_d_257, label %arc_s_258
arc_d_257:
  call void @bs_dec_rc(ptr %r622)
  br label %arc_s_258
arc_s_258:
  %r624 = load ptr, ptr %r452
  %r625 = icmp ne ptr %r624, %r611
  br i1 %r625, label %arc_d_259, label %arc_s_260
arc_d_259:
  call void @bs_dec_rc(ptr %r624)
  br label %arc_s_260
arc_s_260:
  %r626 = load ptr, ptr %r439
  %r627 = icmp ne ptr %r626, %r611
  br i1 %r627, label %arc_d_261, label %arc_s_262
arc_d_261:
  call void @bs_dec_rc(ptr %r626)
  br label %arc_s_262
arc_s_262:
  %r628 = load ptr, ptr %r423
  %r629 = icmp ne ptr %r628, %r611
  br i1 %r629, label %arc_d_263, label %arc_s_264
arc_d_263:
  call void @bs_dec_rc(ptr %r628)
  br label %arc_s_264
arc_s_264:
  %r630 = load ptr, ptr %r408
  %r631 = icmp ne ptr %r630, %r611
  br i1 %r631, label %arc_d_265, label %arc_s_266
arc_d_265:
  call void @bs_dec_rc(ptr %r630)
  br label %arc_s_266
arc_s_266:
  %r632 = ptrtoint ptr %r611 to i64
  store i64 %r632, ptr %r401
  br label %if_x_167
if_e_166:
  br label %if_x_167
if_x_167:
  %r633 = load i64, ptr %r401
  %r634 = inttoptr i64 %r633 to ptr
  ret ptr @.str_4

}

define internal ptr @bs_fn_boundaries_main_bs_collect_deps_rec(ptr %arg_cur_root, i1 %arg_force_update, ptr %arg_visited, ptr %arg_acc) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i1
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r11 = alloca ptr
  %r16 = alloca ptr
  %r22 = alloca i64
  %r30 = alloca ptr
  %r32 = alloca ptr
  %r34 = alloca ptr
  %r45 = alloca i64
  %r46 = alloca ptr
  %r56 = alloca i64
  %r66 = alloca ptr
  %r71 = alloca ptr
  %r77 = alloca ptr
  %r81 = alloca i64
  %r85 = alloca ptr
  store ptr %arg_cur_root, ptr %r1
  store i1 %arg_force_update, ptr %r2
  store ptr %arg_visited, ptr %r3
  store ptr %arg_acc, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r5, ptr @.str_55)
  %r7 = call ptr @bs_fs_read(ptr %r6)
  %r8 = getelementptr inbounds i8, ptr %r7, i64 16
  %r9 = load i64, ptr %r8
  %r10 = icmp eq i64 %r9, 0
  br i1 %r10, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r11
  br label %coal_end_3
coal_ok_2:
  %r12 = getelementptr inbounds i8, ptr %r7, i64 24
  %r13 = load i64, ptr %r12
  %r14 = inttoptr i64 %r13 to ptr
  store ptr %r14, ptr %r11
  br label %coal_end_3
coal_end_3:
  %r15 = load ptr, ptr %r11
  store ptr %r15, ptr %r16
  call void @bs_inc_rc(ptr %r15)
  %r17 = load ptr, ptr %r16
  %r18 = call i8 @bs_str_contains(ptr %r17, ptr @.str_74)
  %r19 = icmp ne i8 %r18, 0
  %r21 = xor i1 %r19, true
  store i64 0, ptr %r22
  br i1 %r21, label %if_t_4, label %if_e_5
if_t_4:
  %r23 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r23)
  %r24 = load ptr, ptr %r16
  %r25 = icmp ne ptr %r24, %r23
  br i1 %r25, label %arc_d_7, label %arc_s_8
arc_d_7:
  call void @bs_dec_rc(ptr %r24)
  br label %arc_s_8
arc_s_8:
  ret ptr %r23
if_e_5:
  br label %if_x_6
if_x_6:
  %r26 = load i64, ptr %r22
  %r27 = inttoptr i64 %r26 to ptr
  %r28 = load ptr, ptr %r16
  %r29 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r28)
  store ptr %r29, ptr %r30
  %r31 = load ptr, ptr %r3
  store ptr %r31, ptr %r32
  call void @bs_inc_rc(ptr %r31)
  %r33 = load ptr, ptr %r4
  store ptr %r33, ptr %r34
  call void @bs_inc_rc(ptr %r33)
  %r35 = load ptr, ptr %r30
  %r36 = getelementptr inbounds i8, ptr %r35, i64 112
  %r37 = load ptr, ptr %r36
  %r38 = call ptr @bs_map_keys(ptr %r37)
  %r39 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r38)
  %r40 = getelementptr inbounds i8, ptr %r39, i64 12
  %r41 = load i32, ptr %r40
  %r42 = zext i32 %r41 to i64
  %r43 = getelementptr inbounds i8, ptr %r39, i64 24
  %r44 = load ptr, ptr %r43
  store i64 0, ptr %r45
  br label %f_c_9
f_c_9:
  %r47 = load i64, ptr %r45
  %r48 = icmp slt i64 %r47, %r42
  br i1 %r48, label %f_b_10, label %f_e_12
f_b_10:
  %r49 = getelementptr inbounds i64, ptr %r44, i64 %r47
  %r50 = load i64, ptr %r49
  %r51 = inttoptr i64 %r50 to ptr
  store ptr %r51, ptr %r46
  %r52 = load ptr, ptr %r32
  %r53 = load ptr, ptr %r46
  %r54 = call i8 @bs_map_has(ptr %r52, ptr %r53)
  %r55 = icmp ne i8 %r54, 0
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_13, label %if_e_14
if_t_13:
  br label %f_s_11
if_e_14:
  br label %if_x_15
if_x_15:
  %r57 = load i64, ptr %r56
  %r58 = load ptr, ptr %r30
  %r59 = getelementptr inbounds i8, ptr %r58, i64 112
  %r60 = load ptr, ptr %r59
  %r61 = load ptr, ptr %r46
  %r62 = call ptr @bs_map_get(ptr %r60, ptr %r61)
  %r63 = getelementptr inbounds i8, ptr %r62, i64 16
  %r64 = load i64, ptr %r63
  %r65 = icmp eq i64 %r64, 0
  br i1 %r65, label %coal_fb_16, label %coal_ok_17
coal_fb_16:
  store ptr @.str_4, ptr %r66
  br label %coal_end_18
coal_ok_17:
  %r67 = getelementptr inbounds i8, ptr %r62, i64 24
  %r68 = load i64, ptr %r67
  %r69 = inttoptr i64 %r68 to ptr
  store ptr %r69, ptr %r66
  br label %coal_end_18
coal_end_18:
  %r70 = load ptr, ptr %r66
  store ptr %r70, ptr %r71
  call void @bs_inc_rc(ptr %r70)
  %r72 = load ptr, ptr %r1
  %r73 = load ptr, ptr %r46
  %r74 = load ptr, ptr %r71
  %r75 = load i1, ptr %r2
  %r76 = call ptr @bs_fn_boundaries_main_bs_resolve_dep_dir(ptr %r72, ptr %r73, ptr %r74, i1 %r75)
  store ptr %r76, ptr %r77
  %r78 = load ptr, ptr %r77
  %r79 = call i8 @bs_str_eq(ptr %r78, ptr @.str_4)
  %r80 = icmp ne i8 %r79, 0
  store i64 0, ptr %r81
  br i1 %r80, label %if_t_19, label %if_e_20
if_t_19:
  br label %f_s_11
if_e_20:
  br label %if_x_21
if_x_21:
  %r82 = load i64, ptr %r81
  %r83 = load ptr, ptr %r77
  %r84 = call ptr @bs_fn_boundaries_main_bs_hash_dep_core(ptr %r83)
  store ptr %r84, ptr %r85
  %r86 = load ptr, ptr %r32
  %r87 = load ptr, ptr %r46
  %r88 = load ptr, ptr %r77
  call void @bs_inc_rc(ptr %r88)
  %r89 = ptrtoint ptr %r88 to i64
  %r90 = call ptr @bs_map_set_mut(ptr %r86, ptr %r87, i64 %r89)
  store ptr %r90, ptr %r32
  %r91 = load ptr, ptr %r34
  %r92 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r93 = load ptr, ptr %r46
  call void @bs_inc_rc(ptr %r93)
  %r94 = getelementptr inbounds i8, ptr %r92, i64 16
  store ptr %r93, ptr %r94
  %r95 = load ptr, ptr %r71
  call void @bs_inc_rc(ptr %r95)
  %r96 = getelementptr inbounds i8, ptr %r92, i64 24
  store ptr %r95, ptr %r96
  %r97 = load ptr, ptr %r77
  call void @bs_inc_rc(ptr %r97)
  %r98 = getelementptr inbounds i8, ptr %r92, i64 32
  store ptr %r97, ptr %r98
  %r99 = load ptr, ptr %r85
  call void @bs_inc_rc(ptr %r99)
  %r100 = getelementptr inbounds i8, ptr %r92, i64 40
  store ptr %r99, ptr %r100
  call void @bs_inc_rc(ptr %r92)
  %r101 = ptrtoint ptr %r92 to i64
  %r102 = call ptr @bs_list_push(ptr %r91, i64 %r101)
  store ptr %r102, ptr %r34
  %r103 = load ptr, ptr %r77
  %r104 = load i1, ptr %r2
  %r105 = load ptr, ptr %r32
  %r106 = load ptr, ptr %r34
  %r107 = call ptr @bs_fn_boundaries_main_bs_collect_deps_rec(ptr %r103, i1 %r104, ptr %r105, ptr %r106)
  store ptr %r107, ptr %r34
  %r108 = load ptr, ptr %r85
  call void @bs_dec_rc(ptr %r108)
  %r109 = load ptr, ptr %r77
  call void @bs_dec_rc(ptr %r109)
  %r110 = load ptr, ptr %r71
  call void @bs_dec_rc(ptr %r110)
  br label %f_s_11
f_s_11:
  %r111 = add i64 %r47, 1
  store i64 %r111, ptr %r45
  br label %f_c_9
f_e_12:
  %r112 = load ptr, ptr %r34
  call void @bs_inc_rc(ptr %r112)
  %r113 = load ptr, ptr %r34
  %r114 = icmp ne ptr %r113, %r112
  br i1 %r114, label %arc_d_22, label %arc_s_23
arc_d_22:
  call void @bs_dec_rc(ptr %r113)
  br label %arc_s_23
arc_s_23:
  %r115 = load ptr, ptr %r32
  %r116 = icmp ne ptr %r115, %r112
  br i1 %r116, label %arc_d_24, label %arc_s_25
arc_d_24:
  call void @bs_dec_rc(ptr %r115)
  br label %arc_s_25
arc_s_25:
  %r117 = load ptr, ptr %r30
  %r118 = icmp ne ptr %r117, %r112
  br i1 %r118, label %arc_d_26, label %arc_s_27
arc_d_26:
  call void @bs_dec_rc(ptr %r117)
  br label %arc_s_27
arc_s_27:
  %r119 = load ptr, ptr %r16
  %r120 = icmp ne ptr %r119, %r112
  br i1 %r120, label %arc_d_28, label %arc_s_29
arc_d_28:
  call void @bs_dec_rc(ptr %r119)
  br label %arc_s_29
arc_s_29:
  ret ptr %r112

}

define internal ptr @bs_fn_boundaries_main_bs_load_asts(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r8 = alloca ptr
  %r46 = alloca ptr
  %r53 = alloca i64
  %r54 = alloca ptr
  %r67 = alloca ptr
  %r72 = alloca ptr
  %r79 = alloca i64
  %r80 = alloca ptr
  %r92 = alloca i64
  %r93 = alloca i1
  %r100 = alloca i64
  %r101 = alloca ptr
  %r111 = alloca i64
  %r117 = alloca i64
  %r138 = alloca i64
  %r141 = alloca ptr
  %r146 = alloca i64
  %r153 = alloca i64
  %r154 = alloca ptr
  %r164 = alloca ptr
  %r170 = alloca ptr
  %r176 = alloca ptr
  %r183 = alloca i64
  %r184 = alloca ptr
  %r193 = alloca i64
  %r201 = alloca ptr
  %r206 = alloca ptr
  %r232 = alloca ptr
  %r237 = alloca ptr
  %r241 = alloca i64
  %r248 = alloca ptr
  %r253 = alloca ptr
  %r258 = alloca i64
  %r266 = alloca ptr
  %r271 = alloca ptr
  %r278 = alloca i64
  %r279 = alloca ptr
  %r291 = alloca i64
  %r300 = alloca ptr
  %r305 = alloca ptr
  %r306 = alloca i1
  %r319 = alloca i64
  %r340 = alloca ptr
  %r346 = alloca ptr
  %r352 = alloca ptr
  %r359 = alloca i64
  %r360 = alloca ptr
  %r369 = alloca i64
  %r377 = alloca ptr
  %r382 = alloca ptr
  store ptr %arg_root, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r2, ptr @.str_4)
  store ptr %r3, ptr %r4
  %r5 = call ptr @bs_list_alloc(i64 0)
  store ptr %r5, ptr %r6
  %r7 = call ptr @bs_list_alloc(i64 0)
  store ptr %r7, ptr %r8
  %r9 = call ptr @bs_list_alloc(i64 17)
  %r10 = getelementptr inbounds i8, ptr %r9, i64 24
  %r11 = load ptr, ptr %r10
  call void @bs_inc_rc(ptr @.str_75)
  %r12 = ptrtoint ptr @.str_75 to i64
  %r13 = getelementptr inbounds i64, ptr %r11, i64 0
  store i64 %r12, ptr %r13
  call void @bs_inc_rc(ptr @.str_76)
  %r14 = ptrtoint ptr @.str_76 to i64
  %r15 = getelementptr inbounds i64, ptr %r11, i64 1
  store i64 %r14, ptr %r15
  call void @bs_inc_rc(ptr @.str_77)
  %r16 = ptrtoint ptr @.str_77 to i64
  %r17 = getelementptr inbounds i64, ptr %r11, i64 2
  store i64 %r16, ptr %r17
  call void @bs_inc_rc(ptr @.str_78)
  %r18 = ptrtoint ptr @.str_78 to i64
  %r19 = getelementptr inbounds i64, ptr %r11, i64 3
  store i64 %r18, ptr %r19
  call void @bs_inc_rc(ptr @.str_79)
  %r20 = ptrtoint ptr @.str_79 to i64
  %r21 = getelementptr inbounds i64, ptr %r11, i64 4
  store i64 %r20, ptr %r21
  call void @bs_inc_rc(ptr @.str_80)
  %r22 = ptrtoint ptr @.str_80 to i64
  %r23 = getelementptr inbounds i64, ptr %r11, i64 5
  store i64 %r22, ptr %r23
  call void @bs_inc_rc(ptr @.str_81)
  %r24 = ptrtoint ptr @.str_81 to i64
  %r25 = getelementptr inbounds i64, ptr %r11, i64 6
  store i64 %r24, ptr %r25
  call void @bs_inc_rc(ptr @.str_82)
  %r26 = ptrtoint ptr @.str_82 to i64
  %r27 = getelementptr inbounds i64, ptr %r11, i64 7
  store i64 %r26, ptr %r27
  call void @bs_inc_rc(ptr @.str_83)
  %r28 = ptrtoint ptr @.str_83 to i64
  %r29 = getelementptr inbounds i64, ptr %r11, i64 8
  store i64 %r28, ptr %r29
  call void @bs_inc_rc(ptr @.str_84)
  %r30 = ptrtoint ptr @.str_84 to i64
  %r31 = getelementptr inbounds i64, ptr %r11, i64 9
  store i64 %r30, ptr %r31
  call void @bs_inc_rc(ptr @.str_85)
  %r32 = ptrtoint ptr @.str_85 to i64
  %r33 = getelementptr inbounds i64, ptr %r11, i64 10
  store i64 %r32, ptr %r33
  call void @bs_inc_rc(ptr @.str_86)
  %r34 = ptrtoint ptr @.str_86 to i64
  %r35 = getelementptr inbounds i64, ptr %r11, i64 11
  store i64 %r34, ptr %r35
  call void @bs_inc_rc(ptr @.str_87)
  %r36 = ptrtoint ptr @.str_87 to i64
  %r37 = getelementptr inbounds i64, ptr %r11, i64 12
  store i64 %r36, ptr %r37
  call void @bs_inc_rc(ptr @.str_88)
  %r38 = ptrtoint ptr @.str_88 to i64
  %r39 = getelementptr inbounds i64, ptr %r11, i64 13
  store i64 %r38, ptr %r39
  call void @bs_inc_rc(ptr @.str_89)
  %r40 = ptrtoint ptr @.str_89 to i64
  %r41 = getelementptr inbounds i64, ptr %r11, i64 14
  store i64 %r40, ptr %r41
  call void @bs_inc_rc(ptr @.str_90)
  %r42 = ptrtoint ptr @.str_90 to i64
  %r43 = getelementptr inbounds i64, ptr %r11, i64 15
  store i64 %r42, ptr %r43
  call void @bs_inc_rc(ptr @.str_91)
  %r44 = ptrtoint ptr @.str_91 to i64
  %r45 = getelementptr inbounds i64, ptr %r11, i64 16
  store i64 %r44, ptr %r45
  store ptr %r9, ptr %r46
  %r47 = load ptr, ptr %r4
  %r48 = getelementptr inbounds i8, ptr %r47, i64 12
  %r49 = load i32, ptr %r48
  %r50 = zext i32 %r49 to i64
  %r51 = getelementptr inbounds i8, ptr %r47, i64 24
  %r52 = load ptr, ptr %r51
  store i64 0, ptr %r53
  br label %f_c_1
f_c_1:
  %r55 = load i64, ptr %r53
  %r56 = icmp slt i64 %r55, %r50
  br i1 %r56, label %f_b_2, label %f_e_4
f_b_2:
  %r57 = getelementptr inbounds i64, ptr %r52, i64 %r55
  %r58 = load i64, ptr %r57
  %r59 = inttoptr i64 %r58 to ptr
  store ptr %r59, ptr %r54
  %r60 = load ptr, ptr %r1
  %r61 = load ptr, ptr %r54
  %r62 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r60, ptr %r61)
  %r63 = call ptr @bs_fs_read(ptr %r62)
  %r64 = getelementptr inbounds i8, ptr %r63, i64 16
  %r65 = load i64, ptr %r64
  %r66 = icmp eq i64 %r65, 0
  br i1 %r66, label %coal_fb_5, label %coal_ok_6
coal_fb_5:
  store ptr @.str_4, ptr %r67
  br label %coal_end_7
coal_ok_6:
  %r68 = getelementptr inbounds i8, ptr %r63, i64 24
  %r69 = load i64, ptr %r68
  %r70 = inttoptr i64 %r69 to ptr
  store ptr %r70, ptr %r67
  br label %coal_end_7
coal_end_7:
  %r71 = load ptr, ptr %r67
  store ptr %r71, ptr %r72
  call void @bs_inc_rc(ptr %r71)
  %r73 = load ptr, ptr %r46
  %r74 = getelementptr inbounds i8, ptr %r73, i64 12
  %r75 = load i32, ptr %r74
  %r76 = zext i32 %r75 to i64
  %r77 = getelementptr inbounds i8, ptr %r73, i64 24
  %r78 = load ptr, ptr %r77
  store i64 0, ptr %r79
  br label %f_c_8
f_c_8:
  %r81 = load i64, ptr %r79
  %r82 = icmp slt i64 %r81, %r76
  br i1 %r82, label %f_b_9, label %f_e_11
f_b_9:
  %r83 = getelementptr inbounds i64, ptr %r78, i64 %r81
  %r84 = load i64, ptr %r83
  %r85 = inttoptr i64 %r84 to ptr
  store ptr %r85, ptr %r80
  %r86 = load ptr, ptr %r72
  %r87 = load ptr, ptr %r80
  %r88 = call ptr @bs_str_concat(ptr @.str_92, ptr %r87)
  %r89 = call ptr @bs_str_concat(ptr %r88, ptr @.str_5)
  %r90 = call i8 @bs_str_contains(ptr %r86, ptr %r89)
  %r91 = icmp ne i8 %r90, 0
  store i64 0, ptr %r92
  br i1 %r91, label %if_t_12, label %if_e_13
if_t_12:
  store i1 false, ptr %r93
  %r94 = load ptr, ptr %r8
  %r95 = getelementptr inbounds i8, ptr %r94, i64 12
  %r96 = load i32, ptr %r95
  %r97 = zext i32 %r96 to i64
  %r98 = getelementptr inbounds i8, ptr %r94, i64 24
  %r99 = load ptr, ptr %r98
  store i64 0, ptr %r100
  br label %f_c_15
f_c_15:
  %r102 = load i64, ptr %r100
  %r103 = icmp slt i64 %r102, %r97
  br i1 %r103, label %f_b_16, label %f_e_18
f_b_16:
  %r104 = getelementptr inbounds i64, ptr %r99, i64 %r102
  %r105 = load i64, ptr %r104
  %r106 = inttoptr i64 %r105 to ptr
  store ptr %r106, ptr %r101
  %r107 = load ptr, ptr %r101
  %r108 = load ptr, ptr %r80
  %r109 = call i8 @bs_str_eq(ptr %r107, ptr %r108)
  %r110 = icmp ne i8 %r109, 0
  store i64 0, ptr %r111
  br i1 %r110, label %if_t_19, label %if_e_20
if_t_19:
  store i1 true, ptr %r93
  store i64 0, ptr %r111
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r112 = load i64, ptr %r111
  br label %f_s_17
f_s_17:
  %r113 = add i64 %r102, 1
  store i64 %r113, ptr %r100
  br label %f_c_15
f_e_18:
  %r114 = load i1, ptr %r93
  %r116 = xor i1 %r114, true
  store i64 0, ptr %r117
  br i1 %r116, label %if_t_22, label %if_e_23
if_t_22:
  %r118 = load ptr, ptr %r8
  %r119 = load ptr, ptr %r80
  call void @bs_inc_rc(ptr %r119)
  %r120 = ptrtoint ptr %r119 to i64
  %r121 = call ptr @bs_list_push(ptr %r118, i64 %r120)
  store ptr %r121, ptr %r8
  store i64 0, ptr %r117
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r122 = load i64, ptr %r117
  store i64 %r122, ptr %r92
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r123 = load i64, ptr %r92
  br label %f_s_10
f_s_10:
  %r124 = add i64 %r81, 1
  store i64 %r124, ptr %r79
  br label %f_c_8
f_e_11:
  %r125 = load ptr, ptr %r6
  %r126 = load ptr, ptr %r54
  %r127 = load ptr, ptr %r72
  %r128 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r126, ptr %r127)
  call void @bs_inc_rc(ptr %r128)
  %r129 = ptrtoint ptr %r128 to i64
  %r130 = call ptr @bs_list_push(ptr %r125, i64 %r129)
  store ptr %r130, ptr %r6
  %r131 = load ptr, ptr %r72
  call void @bs_dec_rc(ptr %r131)
  br label %f_s_3
f_s_3:
  %r132 = add i64 %r55, 1
  store i64 %r132, ptr %r53
  br label %f_c_1
f_e_4:
  %r133 = load ptr, ptr %r8
  %r134 = getelementptr inbounds i8, ptr %r133, i64 12
  %r135 = load i32, ptr %r134
  %r136 = zext i32 %r135 to i64
  %r137 = icmp sgt i64 %r136, 0
  store i64 0, ptr %r138
  br i1 %r137, label %if_t_25, label %if_e_26
if_t_25:
  %r139 = load ptr, ptr %r1
  %r140 = call ptr @bs_fn_boundaries_main_bs_find_stdlib_dir(ptr %r139)
  store ptr %r140, ptr %r141
  %r142 = load ptr, ptr %r141
  %r143 = call i8 @bs_str_eq(ptr %r142, ptr @.str_4)
  %r144 = icmp ne i8 %r143, 0
  %r145 = xor i1 %r144, true
  store i64 0, ptr %r146
  br i1 %r145, label %if_t_28, label %if_e_29
if_t_28:
  %r147 = load ptr, ptr %r8
  %r148 = getelementptr inbounds i8, ptr %r147, i64 12
  %r149 = load i32, ptr %r148
  %r150 = zext i32 %r149 to i64
  %r151 = getelementptr inbounds i8, ptr %r147, i64 24
  %r152 = load ptr, ptr %r151
  store i64 0, ptr %r153
  br label %f_c_31
f_c_31:
  %r155 = load i64, ptr %r153
  %r156 = icmp slt i64 %r155, %r150
  br i1 %r156, label %f_b_32, label %f_e_34
f_b_32:
  %r157 = getelementptr inbounds i64, ptr %r152, i64 %r155
  %r158 = load i64, ptr %r157
  %r159 = inttoptr i64 %r158 to ptr
  store ptr %r159, ptr %r154
  %r160 = load ptr, ptr %r141
  %r161 = load ptr, ptr %r154
  %r162 = call ptr @bs_str_concat(ptr %r161, ptr @.str_93)
  %r163 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r160, ptr %r162)
  store ptr %r163, ptr %r164
  %r165 = load ptr, ptr %r164
  %r166 = call ptr @bs_fs_list_dir(ptr %r165)
  %r167 = getelementptr inbounds i8, ptr %r166, i64 16
  %r168 = load i64, ptr %r167
  %r169 = icmp eq i64 %r168, 0
  br i1 %r169, label %coal_fb_35, label %coal_ok_36
coal_fb_35:
  %r171 = call ptr @bs_list_alloc(i64 0)
  store ptr %r171, ptr %r170
  br label %coal_end_37
coal_ok_36:
  %r172 = getelementptr inbounds i8, ptr %r166, i64 24
  %r173 = load i64, ptr %r172
  %r174 = inttoptr i64 %r173 to ptr
  store ptr %r174, ptr %r170
  br label %coal_end_37
coal_end_37:
  %r175 = load ptr, ptr %r170
  store ptr %r175, ptr %r176
  call void @bs_inc_rc(ptr %r175)
  %r177 = load ptr, ptr %r176
  %r178 = getelementptr inbounds i8, ptr %r177, i64 12
  %r179 = load i32, ptr %r178
  %r180 = zext i32 %r179 to i64
  %r181 = getelementptr inbounds i8, ptr %r177, i64 24
  %r182 = load ptr, ptr %r181
  store i64 0, ptr %r183
  br label %f_c_38
f_c_38:
  %r185 = load i64, ptr %r183
  %r186 = icmp slt i64 %r185, %r180
  br i1 %r186, label %f_b_39, label %f_e_41
f_b_39:
  %r187 = getelementptr inbounds i64, ptr %r182, i64 %r185
  %r188 = load i64, ptr %r187
  %r189 = inttoptr i64 %r188 to ptr
  store ptr %r189, ptr %r184
  %r190 = load ptr, ptr %r184
  %r191 = call i8 @bs_str_ends_with(ptr %r190, ptr @.str_13)
  %r192 = icmp ne i8 %r191, 0
  store i64 0, ptr %r193
  br i1 %r192, label %if_t_42, label %if_e_43
if_t_42:
  %r194 = load ptr, ptr %r164
  %r195 = load ptr, ptr %r184
  %r196 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r194, ptr %r195)
  %r197 = call ptr @bs_fs_read(ptr %r196)
  %r198 = getelementptr inbounds i8, ptr %r197, i64 16
  %r199 = load i64, ptr %r198
  %r200 = icmp eq i64 %r199, 0
  br i1 %r200, label %coal_fb_45, label %coal_ok_46
coal_fb_45:
  store ptr @.str_4, ptr %r201
  br label %coal_end_47
coal_ok_46:
  %r202 = getelementptr inbounds i8, ptr %r197, i64 24
  %r203 = load i64, ptr %r202
  %r204 = inttoptr i64 %r203 to ptr
  store ptr %r204, ptr %r201
  br label %coal_end_47
coal_end_47:
  %r205 = load ptr, ptr %r201
  store ptr %r205, ptr %r206
  call void @bs_inc_rc(ptr %r205)
  %r207 = load ptr, ptr %r6
  %r208 = load ptr, ptr %r154
  %r209 = call ptr @bs_str_concat(ptr @.str_94, ptr %r208)
  %r210 = call ptr @bs_str_concat(ptr %r209, ptr @.str_2)
  %r211 = load ptr, ptr %r184
  %r212 = call ptr @bs_str_concat(ptr %r210, ptr %r211)
  %r213 = load ptr, ptr %r206
  %r214 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r212, ptr %r213)
  call void @bs_inc_rc(ptr %r214)
  %r215 = ptrtoint ptr %r214 to i64
  %r216 = call ptr @bs_list_push(ptr %r207, i64 %r215)
  store ptr %r216, ptr %r6
  %r217 = load ptr, ptr %r206
  call void @bs_dec_rc(ptr %r217)
  store i64 0, ptr %r193
  br label %if_x_44
if_e_43:
  br label %if_x_44
if_x_44:
  %r218 = load i64, ptr %r193
  br label %f_s_40
f_s_40:
  %r219 = add i64 %r185, 1
  store i64 %r219, ptr %r183
  br label %f_c_38
f_e_41:
  %r220 = load ptr, ptr %r176
  call void @bs_dec_rc(ptr %r220)
  %r221 = load ptr, ptr %r164
  call void @bs_dec_rc(ptr %r221)
  br label %f_s_33
f_s_33:
  %r222 = add i64 %r155, 1
  store i64 %r222, ptr %r153
  br label %f_c_31
f_e_34:
  store i64 0, ptr %r146
  br label %if_x_30
if_e_29:
  br label %if_x_30
if_x_30:
  %r223 = load i64, ptr %r146
  %r224 = load ptr, ptr %r141
  call void @bs_dec_rc(ptr %r224)
  store i64 %r223, ptr %r138
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r225 = load i64, ptr %r138
  %r226 = load ptr, ptr %r1
  %r227 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r226, ptr @.str_55)
  %r228 = call ptr @bs_fs_read(ptr %r227)
  %r229 = getelementptr inbounds i8, ptr %r228, i64 16
  %r230 = load i64, ptr %r229
  %r231 = icmp eq i64 %r230, 0
  br i1 %r231, label %coal_fb_48, label %coal_ok_49
coal_fb_48:
  store ptr @.str_4, ptr %r232
  br label %coal_end_50
coal_ok_49:
  %r233 = getelementptr inbounds i8, ptr %r228, i64 24
  %r234 = load i64, ptr %r233
  %r235 = inttoptr i64 %r234 to ptr
  store ptr %r235, ptr %r232
  br label %coal_end_50
coal_end_50:
  %r236 = load ptr, ptr %r232
  store ptr %r236, ptr %r237
  call void @bs_inc_rc(ptr %r236)
  %r238 = load ptr, ptr %r237
  %r239 = call i8 @bs_str_contains(ptr %r238, ptr @.str_74)
  %r240 = icmp ne i8 %r239, 0
  store i64 0, ptr %r241
  br i1 %r240, label %if_t_51, label %if_e_52
if_t_51:
  %r242 = load ptr, ptr %r1
  %r243 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r242, ptr @.str_95)
  %r244 = call ptr @bs_fs_read(ptr %r243)
  %r245 = getelementptr inbounds i8, ptr %r244, i64 16
  %r246 = load i64, ptr %r245
  %r247 = icmp eq i64 %r246, 0
  br i1 %r247, label %coal_fb_54, label %coal_ok_55
coal_fb_54:
  store ptr @.str_4, ptr %r248
  br label %coal_end_56
coal_ok_55:
  %r249 = getelementptr inbounds i8, ptr %r244, i64 24
  %r250 = load i64, ptr %r249
  %r251 = inttoptr i64 %r250 to ptr
  store ptr %r251, ptr %r248
  br label %coal_end_56
coal_end_56:
  %r252 = load ptr, ptr %r248
  store ptr %r252, ptr %r253
  call void @bs_inc_rc(ptr %r252)
  %r254 = load ptr, ptr %r253
  %r255 = call i8 @bs_str_eq(ptr %r254, ptr @.str_4)
  %r256 = icmp ne i8 %r255, 0
  %r257 = xor i1 %r256, true
  store i64 0, ptr %r258
  br i1 %r257, label %if_t_57, label %if_e_58
if_t_57:
  %r259 = load ptr, ptr %r253
  %r260 = call ptr @bs_fn_boundaries_main_bs_parse_lockfile(ptr %r259)
  %r261 = ptrtoint ptr %r260 to i64
  store i64 %r261, ptr %r258
  br label %if_x_59
if_e_58:
  %r262 = call ptr @bs_map_new()
  %r263 = ptrtoint ptr %r262 to i64
  store i64 %r263, ptr %r258
  br label %if_x_59
if_x_59:
  %r264 = load i64, ptr %r258
  %r265 = inttoptr i64 %r264 to ptr
  store ptr %r265, ptr %r266
  call void @bs_inc_rc(ptr %r265)
  %r267 = load ptr, ptr %r1
  %r268 = call ptr @bs_map_new()
  %r269 = call ptr @bs_list_alloc(i64 0)
  %r270 = call ptr @bs_fn_boundaries_main_bs_collect_deps_rec(ptr %r267, i1 false, ptr %r268, ptr %r269)
  store ptr %r270, ptr %r271
  %r272 = load ptr, ptr %r271
  %r273 = getelementptr inbounds i8, ptr %r272, i64 12
  %r274 = load i32, ptr %r273
  %r275 = zext i32 %r274 to i64
  %r276 = getelementptr inbounds i8, ptr %r272, i64 24
  %r277 = load ptr, ptr %r276
  store i64 0, ptr %r278
  br label %f_c_60
f_c_60:
  %r280 = load i64, ptr %r278
  %r281 = icmp slt i64 %r280, %r275
  br i1 %r281, label %f_b_61, label %f_e_63
f_b_61:
  %r282 = getelementptr inbounds i64, ptr %r277, i64 %r280
  %r283 = load i64, ptr %r282
  %r284 = inttoptr i64 %r283 to ptr
  store ptr %r284, ptr %r279
  %r285 = load ptr, ptr %r266
  %r286 = load ptr, ptr %r279
  %r287 = getelementptr inbounds i8, ptr %r286, i64 16
  %r288 = load ptr, ptr %r287
  %r289 = call i8 @bs_map_has(ptr %r285, ptr %r288)
  %r290 = icmp ne i8 %r289, 0
  store i64 0, ptr %r291
  br i1 %r290, label %if_t_64, label %if_e_65
if_t_64:
  %r292 = load ptr, ptr %r266
  %r293 = load ptr, ptr %r279
  %r294 = getelementptr inbounds i8, ptr %r293, i64 16
  %r295 = load ptr, ptr %r294
  %r296 = call ptr @bs_map_get(ptr %r292, ptr %r295)
  %r297 = getelementptr inbounds i8, ptr %r296, i64 16
  %r298 = load i64, ptr %r297
  %r299 = icmp eq i64 %r298, 0
  br i1 %r299, label %coal_fb_67, label %coal_ok_68
coal_fb_67:
  store ptr @.str_4, ptr %r300
  br label %coal_end_69
coal_ok_68:
  %r301 = getelementptr inbounds i8, ptr %r296, i64 24
  %r302 = load i64, ptr %r301
  %r303 = inttoptr i64 %r302 to ptr
  store ptr %r303, ptr %r300
  br label %coal_end_69
coal_end_69:
  %r304 = load ptr, ptr %r300
  store ptr %r304, ptr %r305
  call void @bs_inc_rc(ptr %r304)
  %r307 = load ptr, ptr %r305
  %r308 = call i8 @bs_str_eq(ptr %r307, ptr @.str_4)
  %r309 = icmp ne i8 %r308, 0
  %r310 = xor i1 %r309, true
  store i1 %r310, ptr %r306
  br i1 %r310, label %sc_rhs_70, label %sc_end_71
sc_rhs_70:
  %r311 = load ptr, ptr %r279
  %r312 = getelementptr inbounds i8, ptr %r311, i64 40
  %r313 = load ptr, ptr %r312
  %r314 = load ptr, ptr %r305
  %r315 = call i8 @bs_str_eq(ptr %r313, ptr %r314)
  %r316 = icmp ne i8 %r315, 0
  %r317 = xor i1 %r316, true
  store i1 %r317, ptr %r306
  br label %sc_end_71
sc_end_71:
  %r318 = load i1, ptr %r306
  store i64 0, ptr %r319
  br i1 %r318, label %if_t_72, label %if_e_73
if_t_72:
  %r320 = load ptr, ptr %r279
  %r321 = getelementptr inbounds i8, ptr %r320, i64 16
  %r322 = load ptr, ptr %r321
  %r323 = call ptr @bs_str_concat(ptr @.str_96, ptr %r322)
  %r324 = call ptr @bs_str_concat(ptr %r323, ptr @.str_97)
  %r325 = load ptr, ptr %r305
  %r326 = call ptr @bs_str_concat(ptr %r324, ptr %r325)
  %r327 = call ptr @bs_str_concat(ptr %r326, ptr @.str_59)
  %r328 = load ptr, ptr %r279
  %r329 = getelementptr inbounds i8, ptr %r328, i64 40
  %r330 = load ptr, ptr %r329
  %r331 = call ptr @bs_str_concat(ptr %r327, ptr %r330)
  %r332 = call ptr @bs_str_concat(ptr %r331, ptr @.str_98)
  call void @bs_cli_print(ptr %r332)
  br label %f_s_62
if_e_73:
  br label %if_x_74
if_x_74:
  %r333 = load i64, ptr %r319
  %r334 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r334)
  store i64 %r333, ptr %r291
  br label %if_x_66
if_e_65:
  br label %if_x_66
if_x_66:
  %r335 = load i64, ptr %r291
  %r336 = load ptr, ptr %r279
  %r337 = getelementptr inbounds i8, ptr %r336, i64 32
  %r338 = load ptr, ptr %r337
  %r339 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r338, ptr @.str_37)
  store ptr %r339, ptr %r340
  %r341 = load ptr, ptr %r340
  %r342 = call ptr @bs_fs_list_dir(ptr %r341)
  %r343 = getelementptr inbounds i8, ptr %r342, i64 16
  %r344 = load i64, ptr %r343
  %r345 = icmp eq i64 %r344, 0
  br i1 %r345, label %coal_fb_75, label %coal_ok_76
coal_fb_75:
  %r347 = call ptr @bs_list_alloc(i64 0)
  store ptr %r347, ptr %r346
  br label %coal_end_77
coal_ok_76:
  %r348 = getelementptr inbounds i8, ptr %r342, i64 24
  %r349 = load i64, ptr %r348
  %r350 = inttoptr i64 %r349 to ptr
  store ptr %r350, ptr %r346
  br label %coal_end_77
coal_end_77:
  %r351 = load ptr, ptr %r346
  store ptr %r351, ptr %r352
  call void @bs_inc_rc(ptr %r351)
  %r353 = load ptr, ptr %r352
  %r354 = getelementptr inbounds i8, ptr %r353, i64 12
  %r355 = load i32, ptr %r354
  %r356 = zext i32 %r355 to i64
  %r357 = getelementptr inbounds i8, ptr %r353, i64 24
  %r358 = load ptr, ptr %r357
  store i64 0, ptr %r359
  br label %f_c_78
f_c_78:
  %r361 = load i64, ptr %r359
  %r362 = icmp slt i64 %r361, %r356
  br i1 %r362, label %f_b_79, label %f_e_81
f_b_79:
  %r363 = getelementptr inbounds i64, ptr %r358, i64 %r361
  %r364 = load i64, ptr %r363
  %r365 = inttoptr i64 %r364 to ptr
  store ptr %r365, ptr %r360
  %r366 = load ptr, ptr %r360
  %r367 = call i8 @bs_str_ends_with(ptr %r366, ptr @.str_13)
  %r368 = icmp ne i8 %r367, 0
  store i64 0, ptr %r369
  br i1 %r368, label %if_t_82, label %if_e_83
if_t_82:
  %r370 = load ptr, ptr %r340
  %r371 = load ptr, ptr %r360
  %r372 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r370, ptr %r371)
  %r373 = call ptr @bs_fs_read(ptr %r372)
  %r374 = getelementptr inbounds i8, ptr %r373, i64 16
  %r375 = load i64, ptr %r374
  %r376 = icmp eq i64 %r375, 0
  br i1 %r376, label %coal_fb_85, label %coal_ok_86
coal_fb_85:
  store ptr @.str_4, ptr %r377
  br label %coal_end_87
coal_ok_86:
  %r378 = getelementptr inbounds i8, ptr %r373, i64 24
  %r379 = load i64, ptr %r378
  %r380 = inttoptr i64 %r379 to ptr
  store ptr %r380, ptr %r377
  br label %coal_end_87
coal_end_87:
  %r381 = load ptr, ptr %r377
  store ptr %r381, ptr %r382
  call void @bs_inc_rc(ptr %r381)
  %r383 = load ptr, ptr %r6
  %r384 = load ptr, ptr %r279
  %r385 = getelementptr inbounds i8, ptr %r384, i64 16
  %r386 = load ptr, ptr %r385
  %r387 = call ptr @bs_str_concat(ptr %r386, ptr @.str_2)
  %r388 = load ptr, ptr %r360
  %r389 = call ptr @bs_str_concat(ptr %r387, ptr %r388)
  %r390 = load ptr, ptr %r382
  %r391 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r389, ptr %r390)
  call void @bs_inc_rc(ptr %r391)
  %r392 = ptrtoint ptr %r391 to i64
  %r393 = call ptr @bs_list_push(ptr %r383, i64 %r392)
  store ptr %r393, ptr %r6
  %r394 = load ptr, ptr %r382
  call void @bs_dec_rc(ptr %r394)
  store i64 0, ptr %r369
  br label %if_x_84
if_e_83:
  br label %if_x_84
if_x_84:
  %r395 = load i64, ptr %r369
  br label %f_s_80
f_s_80:
  %r396 = add i64 %r361, 1
  store i64 %r396, ptr %r359
  br label %f_c_78
f_e_81:
  %r397 = load ptr, ptr %r352
  call void @bs_dec_rc(ptr %r397)
  %r398 = load ptr, ptr %r340
  call void @bs_dec_rc(ptr %r398)
  br label %f_s_62
f_s_62:
  %r399 = add i64 %r280, 1
  store i64 %r399, ptr %r278
  br label %f_c_60
f_e_63:
  %r400 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r400)
  %r401 = load ptr, ptr %r266
  call void @bs_dec_rc(ptr %r401)
  %r402 = load ptr, ptr %r253
  call void @bs_dec_rc(ptr %r402)
  store i64 0, ptr %r241
  br label %if_x_53
if_e_52:
  br label %if_x_53
if_x_53:
  %r403 = load i64, ptr %r241
  %r404 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r404)
  %r405 = load ptr, ptr %r237
  %r406 = icmp ne ptr %r405, %r404
  br i1 %r406, label %arc_d_88, label %arc_s_89
arc_d_88:
  call void @bs_dec_rc(ptr %r405)
  br label %arc_s_89
arc_s_89:
  %r407 = load ptr, ptr %r46
  %r408 = icmp ne ptr %r407, %r404
  br i1 %r408, label %arc_d_90, label %arc_s_91
arc_d_90:
  call void @bs_dec_rc(ptr %r407)
  br label %arc_s_91
arc_s_91:
  %r409 = load ptr, ptr %r8
  %r410 = icmp ne ptr %r409, %r404
  br i1 %r410, label %arc_d_92, label %arc_s_93
arc_d_92:
  call void @bs_dec_rc(ptr %r409)
  br label %arc_s_93
arc_s_93:
  %r411 = load ptr, ptr %r6
  %r412 = icmp ne ptr %r411, %r404
  br i1 %r412, label %arc_d_94, label %arc_s_95
arc_d_94:
  call void @bs_dec_rc(ptr %r411)
  br label %arc_s_95
arc_s_95:
  %r413 = load ptr, ptr %r4
  %r414 = icmp ne ptr %r413, %r404
  br i1 %r414, label %arc_d_96, label %arc_s_97
arc_d_96:
  call void @bs_dec_rc(ptr %r413)
  br label %arc_s_97
arc_s_97:
  ret ptr %r404

}

define internal ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r13 = alloca i64
  %r14 = alloca ptr
  %r27 = alloca ptr
  %r32 = alloca ptr
  store ptr %arg_root, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r2, ptr @.str_4)
  store ptr %r3, ptr %r4
  %r5 = call ptr @bs_map_new()
  store ptr %r5, ptr %r6
  %r7 = load ptr, ptr %r4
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
  %r20 = load ptr, ptr %r1
  %r21 = load ptr, ptr %r14
  %r22 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r20, ptr %r21)
  %r23 = call ptr @bs_fs_read(ptr %r22)
  %r24 = getelementptr inbounds i8, ptr %r23, i64 16
  %r25 = load i64, ptr %r24
  %r26 = icmp eq i64 %r25, 0
  br i1 %r26, label %coal_fb_5, label %coal_ok_6
coal_fb_5:
  store ptr @.str_4, ptr %r27
  br label %coal_end_7
coal_ok_6:
  %r28 = getelementptr inbounds i8, ptr %r23, i64 24
  %r29 = load i64, ptr %r28
  %r30 = inttoptr i64 %r29 to ptr
  store ptr %r30, ptr %r27
  br label %coal_end_7
coal_end_7:
  %r31 = load ptr, ptr %r27
  store ptr %r31, ptr %r32
  call void @bs_inc_rc(ptr %r31)
  %r33 = load ptr, ptr %r6
  %r34 = load ptr, ptr %r14
  %r35 = load ptr, ptr %r32
  call void @bs_inc_rc(ptr %r35)
  %r36 = ptrtoint ptr %r35 to i64
  %r37 = call ptr @bs_map_set_mut(ptr %r33, ptr %r34, i64 %r36)
  store ptr %r37, ptr %r6
  %r38 = load ptr, ptr %r32
  call void @bs_dec_rc(ptr %r38)
  br label %f_s_3
f_s_3:
  %r39 = add i64 %r15, 1
  store i64 %r39, ptr %r13
  br label %f_c_1
f_e_4:
  %r40 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r40)
  %r41 = load ptr, ptr %r6
  %r42 = icmp ne ptr %r41, %r40
  br i1 %r42, label %arc_d_8, label %arc_s_9
arc_d_8:
  call void @bs_dec_rc(ptr %r41)
  br label %arc_s_9
arc_s_9:
  %r43 = load ptr, ptr %r4
  %r44 = icmp ne ptr %r43, %r40
  br i1 %r44, label %arc_d_10, label %arc_s_11
arc_d_10:
  call void @bs_dec_rc(ptr %r43)
  br label %arc_s_11
arc_s_11:
  ret ptr %r40

}

define internal ptr @bs_fn_boundaries_main_bs_run_clang_obj(ptr %arg_clang, ptr %arg_src_path, ptr %arg_obj_path, ptr %arg_opt_flag, ptr %arg_extra_def) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r5 = alloca ptr
  %r16 = alloca ptr
  %r21 = alloca i64
  %r41 = alloca i64
  %r47 = alloca ptr
  %r55 = alloca ptr
  store ptr %arg_clang, ptr %r1
  store ptr %arg_src_path, ptr %r2
  store ptr %arg_obj_path, ptr %r3
  store ptr %arg_opt_flag, ptr %r4
  store ptr %arg_extra_def, ptr %r5
  %r6 = call ptr @bs_list_alloc(i64 3)
  %r7 = getelementptr inbounds i8, ptr %r6, i64 24
  %r8 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_99)
  %r9 = ptrtoint ptr @.str_99 to i64
  %r10 = getelementptr inbounds i64, ptr %r8, i64 0
  store i64 %r9, ptr %r10
  %r11 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r11)
  %r12 = ptrtoint ptr %r11 to i64
  %r13 = getelementptr inbounds i64, ptr %r8, i64 1
  store i64 %r12, ptr %r13
  call void @bs_inc_rc(ptr @.str_100)
  %r14 = ptrtoint ptr @.str_100 to i64
  %r15 = getelementptr inbounds i64, ptr %r8, i64 2
  store i64 %r14, ptr %r15
  store ptr %r6, ptr %r16
  %r17 = load ptr, ptr %r5
  %r18 = call i8 @bs_str_eq(ptr %r17, ptr @.str_4)
  %r19 = icmp ne i8 %r18, 0
  %r20 = xor i1 %r19, true
  store i64 0, ptr %r21
  br i1 %r20, label %if_t_1, label %if_e_2
if_t_1:
  %r22 = load ptr, ptr %r16
  %r23 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r23)
  %r24 = ptrtoint ptr %r23 to i64
  %r25 = call ptr @bs_list_push(ptr %r22, i64 %r24)
  store ptr %r25, ptr %r16
  store i64 0, ptr %r21
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r26 = load i64, ptr %r21
  %r27 = load ptr, ptr %r16
  %r28 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r28)
  %r29 = ptrtoint ptr %r28 to i64
  %r30 = call ptr @bs_list_push(ptr %r27, i64 %r29)
  store ptr %r30, ptr %r16
  %r31 = load ptr, ptr %r16
  call void @bs_inc_rc(ptr @.str_51)
  %r32 = ptrtoint ptr @.str_51 to i64
  %r33 = call ptr @bs_list_push(ptr %r31, i64 %r32)
  store ptr %r33, ptr %r16
  %r34 = load ptr, ptr %r16
  %r35 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r35)
  %r36 = ptrtoint ptr %r35 to i64
  %r37 = call ptr @bs_list_push(ptr %r34, i64 %r36)
  store ptr %r37, ptr %r16
  %r38 = load ptr, ptr %r1
  %r39 = load ptr, ptr %r16
  %r40 = call ptr @bs_proc_exec(ptr %r38, ptr %r39)
  store i64 0, ptr %r41
  %r42 = getelementptr inbounds i8, ptr %r40, i64 16
  %r43 = load i64, ptr %r42
  %r44 = icmp eq i64 %r43, 1
  br i1 %r44, label %m_arm_5, label %m_next_6
m_arm_5:
  %r45 = getelementptr inbounds i8, ptr %r40, i64 24
  %r46 = load i64, ptr %r45
  %r48 = inttoptr i64 %r46 to ptr
  store ptr %r48, ptr %r47
  %r49 = ptrtoint ptr @.str_4 to i64
  store i64 %r49, ptr %r41
  br label %m_end_4
m_next_6:
  %r50 = getelementptr inbounds i8, ptr %r40, i64 16
  %r51 = load i64, ptr %r50
  %r52 = icmp eq i64 %r51, 0
  br i1 %r52, label %m_arm_7, label %m_next_8
m_arm_7:
  %r53 = getelementptr inbounds i8, ptr %r40, i64 24
  %r54 = load i64, ptr %r53
  %r56 = inttoptr i64 %r54 to ptr
  store ptr %r56, ptr %r55
  %r57 = load ptr, ptr %r55
  %r58 = ptrtoint ptr %r57 to i64
  store i64 %r58, ptr %r41
  br label %m_end_4
m_next_8:
  br label %m_end_4
m_end_4:
  %r59 = load i64, ptr %r41
  %r60 = inttoptr i64 %r59 to ptr
  call void @bs_inc_rc(ptr %r60)
  %r61 = load ptr, ptr %r16
  %r62 = icmp ne ptr %r61, %r60
  br i1 %r62, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r61)
  br label %arc_s_10
arc_s_10:
  ret ptr %r60

}

define internal ptr @bs_fn_boundaries_main_bs_compute_iface_hash(ptr %arg_mods, ptr %arg_entry_rel) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r9 = alloca ptr
  %r16 = alloca i64
  %r17 = alloca ptr
  %r26 = alloca i64
  %r31 = alloca ptr
  %r49 = alloca i64
  %r50 = alloca ptr
  %r62 = alloca i64
  %r82 = alloca i64
  %r83 = alloca ptr
  %r110 = alloca i64
  %r111 = alloca ptr
  %r123 = alloca i64
  %r143 = alloca i64
  %r144 = alloca ptr
  %r156 = alloca i64
  %r177 = alloca i64
  %r178 = alloca ptr
  %r187 = alloca i64
  %r189 = alloca ptr
  %r198 = alloca i64
  %r199 = alloca ptr
  %r214 = alloca ptr
  store ptr %arg_mods, ptr %r1
  store ptr %arg_entry_rel, ptr %r2
  %r3 = call ptr @bs_list_alloc(i64 1)
  %r4 = getelementptr inbounds i8, ptr %r3, i64 24
  %r5 = load ptr, ptr %r4
  %r6 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r6)
  %r7 = ptrtoint ptr %r6 to i64
  %r8 = getelementptr inbounds i64, ptr %r5, i64 0
  store i64 %r7, ptr %r8
  store ptr %r3, ptr %r9
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 12
  %r12 = load i32, ptr %r11
  %r13 = zext i32 %r12 to i64
  %r14 = getelementptr inbounds i8, ptr %r10, i64 24
  %r15 = load ptr, ptr %r14
  store i64 0, ptr %r16
  br label %f_c_1
f_c_1:
  %r18 = load i64, ptr %r16
  %r19 = icmp slt i64 %r18, %r13
  br i1 %r19, label %f_b_2, label %f_e_4
f_b_2:
  %r20 = getelementptr inbounds i64, ptr %r15, i64 %r18
  %r21 = load i64, ptr %r20
  %r22 = inttoptr i64 %r21 to ptr
  store ptr %r22, ptr %r17
  %r23 = load ptr, ptr %r17
  %r24 = getelementptr inbounds i8, ptr %r23, i64 24
  %r25 = load i1, ptr %r24
  store i64 0, ptr %r26
  br i1 %r25, label %if_t_5, label %if_e_6
if_t_5:
  %r27 = ptrtoint ptr @.str_101 to i64
  store i64 %r27, ptr %r26
  br label %if_x_7
if_e_6:
  %r28 = ptrtoint ptr @.str_102 to i64
  store i64 %r28, ptr %r26
  br label %if_x_7
if_x_7:
  %r29 = load i64, ptr %r26
  %r30 = inttoptr i64 %r29 to ptr
  store ptr %r30, ptr %r31
  call void @bs_inc_rc(ptr %r30)
  %r32 = load ptr, ptr %r9
  %r33 = load ptr, ptr %r17
  %r34 = getelementptr inbounds i8, ptr %r33, i64 16
  %r35 = load ptr, ptr %r34
  %r36 = call ptr @bs_str_concat(ptr %r35, ptr @.str_38)
  %r37 = load ptr, ptr %r31
  %r38 = call ptr @bs_str_concat(ptr %r36, ptr %r37)
  call void @bs_inc_rc(ptr %r38)
  %r39 = ptrtoint ptr %r38 to i64
  %r40 = call ptr @bs_list_push(ptr %r32, i64 %r39)
  store ptr %r40, ptr %r9
  %r41 = load ptr, ptr %r17
  %r42 = getelementptr inbounds i8, ptr %r41, i64 48
  %r43 = load ptr, ptr %r42
  %r44 = getelementptr inbounds i8, ptr %r43, i64 12
  %r45 = load i32, ptr %r44
  %r46 = zext i32 %r45 to i64
  %r47 = getelementptr inbounds i8, ptr %r43, i64 24
  %r48 = load ptr, ptr %r47
  store i64 0, ptr %r49
  br label %f_c_8
f_c_8:
  %r51 = load i64, ptr %r49
  %r52 = icmp slt i64 %r51, %r46
  br i1 %r52, label %f_b_9, label %f_e_11
f_b_9:
  %r53 = getelementptr inbounds i64, ptr %r48, i64 %r51
  %r54 = load i64, ptr %r53
  %r55 = inttoptr i64 %r54 to ptr
  store ptr %r55, ptr %r50
  %r56 = load ptr, ptr %r50
  %r57 = getelementptr inbounds i8, ptr %r56, i64 40
  %r58 = load ptr, ptr %r57
  %r59 = getelementptr inbounds i8, ptr %r58, i64 12
  %r60 = load i32, ptr %r59
  %r61 = zext i32 %r60 to i64
  store i64 %r61, ptr %r62
  %r63 = load ptr, ptr %r9
  %r64 = load ptr, ptr %r50
  %r65 = getelementptr inbounds i8, ptr %r64, i64 24
  %r66 = load ptr, ptr %r65
  %r67 = call ptr @bs_str_concat(ptr @.str_103, ptr %r66)
  %r68 = call ptr @bs_str_concat(ptr %r67, ptr @.str_38)
  %r69 = load i64, ptr %r62
  %r70 = call ptr @bs_int_to_str(i64 %r69)
  %r71 = call ptr @bs_str_concat(ptr %r68, ptr %r70)
  call void @bs_inc_rc(ptr %r71)
  %r72 = ptrtoint ptr %r71 to i64
  %r73 = call ptr @bs_list_push(ptr %r63, i64 %r72)
  store ptr %r73, ptr %r9
  %r74 = load ptr, ptr %r50
  %r75 = getelementptr inbounds i8, ptr %r74, i64 40
  %r76 = load ptr, ptr %r75
  %r77 = getelementptr inbounds i8, ptr %r76, i64 12
  %r78 = load i32, ptr %r77
  %r79 = zext i32 %r78 to i64
  %r80 = getelementptr inbounds i8, ptr %r76, i64 24
  %r81 = load ptr, ptr %r80
  store i64 0, ptr %r82
  br label %f_c_12
f_c_12:
  %r84 = load i64, ptr %r82
  %r85 = icmp slt i64 %r84, %r79
  br i1 %r85, label %f_b_13, label %f_e_15
f_b_13:
  %r86 = getelementptr inbounds i64, ptr %r81, i64 %r84
  %r87 = load i64, ptr %r86
  %r88 = inttoptr i64 %r87 to ptr
  store ptr %r88, ptr %r83
  %r89 = load ptr, ptr %r9
  %r90 = load ptr, ptr %r83
  %r91 = getelementptr inbounds i8, ptr %r90, i64 16
  %r92 = load ptr, ptr %r91
  %r93 = call ptr @bs_str_concat(ptr %r92, ptr @.str_38)
  %r94 = load ptr, ptr %r83
  %r95 = getelementptr inbounds i8, ptr %r94, i64 24
  %r96 = load ptr, ptr %r95
  %r97 = call ptr @bs_str_concat(ptr %r93, ptr %r96)
  call void @bs_inc_rc(ptr %r97)
  %r98 = ptrtoint ptr %r97 to i64
  %r99 = call ptr @bs_list_push(ptr %r89, i64 %r98)
  store ptr %r99, ptr %r9
  br label %f_s_14
f_s_14:
  %r100 = add i64 %r84, 1
  store i64 %r100, ptr %r82
  br label %f_c_12
f_e_15:
  br label %f_s_10
f_s_10:
  %r101 = add i64 %r51, 1
  store i64 %r101, ptr %r49
  br label %f_c_8
f_e_11:
  %r102 = load ptr, ptr %r17
  %r103 = getelementptr inbounds i8, ptr %r102, i64 56
  %r104 = load ptr, ptr %r103
  %r105 = getelementptr inbounds i8, ptr %r104, i64 12
  %r106 = load i32, ptr %r105
  %r107 = zext i32 %r106 to i64
  %r108 = getelementptr inbounds i8, ptr %r104, i64 24
  %r109 = load ptr, ptr %r108
  store i64 0, ptr %r110
  br label %f_c_16
f_c_16:
  %r112 = load i64, ptr %r110
  %r113 = icmp slt i64 %r112, %r107
  br i1 %r113, label %f_b_17, label %f_e_19
f_b_17:
  %r114 = getelementptr inbounds i64, ptr %r109, i64 %r112
  %r115 = load i64, ptr %r114
  %r116 = inttoptr i64 %r115 to ptr
  store ptr %r116, ptr %r111
  %r117 = load ptr, ptr %r111
  %r118 = getelementptr inbounds i8, ptr %r117, i64 40
  %r119 = load ptr, ptr %r118
  %r120 = getelementptr inbounds i8, ptr %r119, i64 12
  %r121 = load i32, ptr %r120
  %r122 = zext i32 %r121 to i64
  store i64 %r122, ptr %r123
  %r124 = load ptr, ptr %r9
  %r125 = load ptr, ptr %r111
  %r126 = getelementptr inbounds i8, ptr %r125, i64 24
  %r127 = load ptr, ptr %r126
  %r128 = call ptr @bs_str_concat(ptr @.str_104, ptr %r127)
  %r129 = call ptr @bs_str_concat(ptr %r128, ptr @.str_38)
  %r130 = load i64, ptr %r123
  %r131 = call ptr @bs_int_to_str(i64 %r130)
  %r132 = call ptr @bs_str_concat(ptr %r129, ptr %r131)
  call void @bs_inc_rc(ptr %r132)
  %r133 = ptrtoint ptr %r132 to i64
  %r134 = call ptr @bs_list_push(ptr %r124, i64 %r133)
  store ptr %r134, ptr %r9
  %r135 = load ptr, ptr %r111
  %r136 = getelementptr inbounds i8, ptr %r135, i64 40
  %r137 = load ptr, ptr %r136
  %r138 = getelementptr inbounds i8, ptr %r137, i64 12
  %r139 = load i32, ptr %r138
  %r140 = zext i32 %r139 to i64
  %r141 = getelementptr inbounds i8, ptr %r137, i64 24
  %r142 = load ptr, ptr %r141
  store i64 0, ptr %r143
  br label %f_c_20
f_c_20:
  %r145 = load i64, ptr %r143
  %r146 = icmp slt i64 %r145, %r140
  br i1 %r146, label %f_b_21, label %f_e_23
f_b_21:
  %r147 = getelementptr inbounds i64, ptr %r142, i64 %r145
  %r148 = load i64, ptr %r147
  %r149 = inttoptr i64 %r148 to ptr
  store ptr %r149, ptr %r144
  %r150 = load ptr, ptr %r144
  %r151 = getelementptr inbounds i8, ptr %r150, i64 24
  %r152 = load ptr, ptr %r151
  %r153 = getelementptr inbounds i8, ptr %r152, i64 12
  %r154 = load i32, ptr %r153
  %r155 = zext i32 %r154 to i64
  store i64 %r155, ptr %r156
  %r157 = load ptr, ptr %r9
  %r158 = load ptr, ptr %r144
  %r159 = getelementptr inbounds i8, ptr %r158, i64 16
  %r160 = load ptr, ptr %r159
  %r161 = call ptr @bs_str_concat(ptr %r160, ptr @.str_38)
  %r162 = load i64, ptr %r156
  %r163 = call ptr @bs_int_to_str(i64 %r162)
  %r164 = call ptr @bs_str_concat(ptr %r161, ptr %r163)
  call void @bs_inc_rc(ptr %r164)
  %r165 = ptrtoint ptr %r164 to i64
  %r166 = call ptr @bs_list_push(ptr %r157, i64 %r165)
  store ptr %r166, ptr %r9
  br label %f_s_22
f_s_22:
  %r167 = add i64 %r145, 1
  store i64 %r167, ptr %r143
  br label %f_c_20
f_e_23:
  br label %f_s_18
f_s_18:
  %r168 = add i64 %r112, 1
  store i64 %r168, ptr %r110
  br label %f_c_16
f_e_19:
  %r169 = load ptr, ptr %r17
  %r170 = getelementptr inbounds i8, ptr %r169, i64 80
  %r171 = load ptr, ptr %r170
  %r172 = getelementptr inbounds i8, ptr %r171, i64 12
  %r173 = load i32, ptr %r172
  %r174 = zext i32 %r173 to i64
  %r175 = getelementptr inbounds i8, ptr %r171, i64 24
  %r176 = load ptr, ptr %r175
  store i64 0, ptr %r177
  br label %f_c_24
f_c_24:
  %r179 = load i64, ptr %r177
  %r180 = icmp slt i64 %r179, %r174
  br i1 %r180, label %f_b_25, label %f_e_27
f_b_25:
  %r181 = getelementptr inbounds i64, ptr %r176, i64 %r179
  %r182 = load i64, ptr %r181
  %r183 = inttoptr i64 %r182 to ptr
  store ptr %r183, ptr %r178
  %r184 = load ptr, ptr %r178
  %r185 = getelementptr inbounds i8, ptr %r184, i64 16
  %r186 = load i1, ptr %r185
  store i64 0, ptr %r187
  br i1 %r186, label %if_t_28, label %if_e_29
if_t_28:
  %r188 = call ptr @bs_list_alloc(i64 0)
  store ptr %r188, ptr %r189
  %r190 = load ptr, ptr %r178
  %r191 = getelementptr inbounds i8, ptr %r190, i64 48
  %r192 = load ptr, ptr %r191
  %r193 = getelementptr inbounds i8, ptr %r192, i64 12
  %r194 = load i32, ptr %r193
  %r195 = zext i32 %r194 to i64
  %r196 = getelementptr inbounds i8, ptr %r192, i64 24
  %r197 = load ptr, ptr %r196
  store i64 0, ptr %r198
  br label %f_c_31
f_c_31:
  %r200 = load i64, ptr %r198
  %r201 = icmp slt i64 %r200, %r195
  br i1 %r201, label %f_b_32, label %f_e_34
f_b_32:
  %r202 = getelementptr inbounds i64, ptr %r197, i64 %r200
  %r203 = load i64, ptr %r202
  %r204 = inttoptr i64 %r203 to ptr
  store ptr %r204, ptr %r199
  %r205 = load ptr, ptr %r189
  %r206 = load ptr, ptr %r199
  %r207 = getelementptr inbounds i8, ptr %r206, i64 24
  %r208 = load ptr, ptr %r207
  call void @bs_inc_rc(ptr %r208)
  %r209 = ptrtoint ptr %r208 to i64
  %r210 = call ptr @bs_list_push(ptr %r205, i64 %r209)
  store ptr %r210, ptr %r189
  br label %f_s_33
f_s_33:
  %r211 = add i64 %r200, 1
  store i64 %r211, ptr %r198
  br label %f_c_31
f_e_34:
  %r212 = load ptr, ptr %r189
  %r213 = call ptr @bs_list_join(ptr %r212, ptr @.str_105)
  store ptr %r213, ptr %r214
  %r215 = load ptr, ptr %r9
  %r216 = load ptr, ptr %r178
  %r217 = getelementptr inbounds i8, ptr %r216, i64 32
  %r218 = load ptr, ptr %r217
  %r219 = call ptr @bs_str_concat(ptr @.str_106, ptr %r218)
  %r220 = call ptr @bs_str_concat(ptr %r219, ptr @.str_107)
  %r221 = load ptr, ptr %r214
  %r222 = call ptr @bs_str_concat(ptr %r220, ptr %r221)
  %r223 = call ptr @bs_str_concat(ptr %r222, ptr @.str_108)
  %r224 = load ptr, ptr %r178
  %r225 = getelementptr inbounds i8, ptr %r224, i64 56
  %r226 = load ptr, ptr %r225
  %r227 = call ptr @bs_str_concat(ptr %r223, ptr %r226)
  call void @bs_inc_rc(ptr %r227)
  %r228 = ptrtoint ptr %r227 to i64
  %r229 = call ptr @bs_list_push(ptr %r215, i64 %r228)
  store ptr %r229, ptr %r9
  %r230 = load ptr, ptr %r214
  call void @bs_dec_rc(ptr %r230)
  %r231 = load ptr, ptr %r189
  call void @bs_dec_rc(ptr %r231)
  store i64 0, ptr %r187
  br label %if_x_30
if_e_29:
  br label %if_x_30
if_x_30:
  %r232 = load i64, ptr %r187
  br label %f_s_26
f_s_26:
  %r233 = add i64 %r179, 1
  store i64 %r233, ptr %r177
  br label %f_c_24
f_e_27:
  %r234 = load ptr, ptr %r31
  call void @bs_dec_rc(ptr %r234)
  br label %f_s_3
f_s_3:
  %r235 = add i64 %r18, 1
  store i64 %r235, ptr %r16
  br label %f_c_1
f_e_4:
  %r236 = load ptr, ptr %r9
  %r237 = call ptr @bs_list_join(ptr %r236, ptr @.str_109)
  %r238 = call ptr @bs_sha256(ptr %r237)
  %r239 = call ptr @bs_str_slice(ptr %r238, i64 0, i64 12)
  %r240 = load ptr, ptr %r9
  %r241 = icmp ne ptr %r240, %r239
  br i1 %r241, label %arc_d_35, label %arc_s_36
arc_d_35:
  call void @bs_dec_rc(ptr %r240)
  br label %arc_s_36
arc_s_36:
  ret ptr %r239

}

define internal i1 @bs_fn_boundaries_main_bs_rt_bs_matches_os(ptr %arg_rf, i1 %arg_is_win) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i1
  %r8 = alloca i64
  %r14 = alloca i64
  %r21 = alloca i64
  store ptr %arg_rf, ptr %r1
  store i1 %arg_is_win, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call i8 @bs_str_ends_with(ptr %r3, ptr @.str_13)
  %r5 = icmp ne i8 %r4, 0
  %r7 = xor i1 %r5, true
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  ret i1 false
if_e_2:
  br label %if_x_3
if_x_3:
  %r9 = load i64, ptr %r8
  %r10 = icmp ne i64 %r9, 0
  %r11 = load ptr, ptr %r1
  %r12 = call i8 @bs_str_ends_with(ptr %r11, ptr @.str_110)
  %r13 = icmp ne i8 %r12, 0
  store i64 0, ptr %r14
  br i1 %r13, label %if_t_4, label %if_e_5
if_t_4:
  %r15 = load i1, ptr %r2
  ret i1 %r15
if_e_5:
  br label %if_x_6
if_x_6:
  %r16 = load i64, ptr %r14
  %r17 = icmp ne i64 %r16, 0
  %r18 = load ptr, ptr %r1
  %r19 = call i8 @bs_str_ends_with(ptr %r18, ptr @.str_111)
  %r20 = icmp ne i8 %r19, 0
  store i64 0, ptr %r21
  br i1 %r20, label %if_t_7, label %if_e_8
if_t_7:
  %r22 = load i1, ptr %r2
  %r24 = xor i1 %r22, true
  ret i1 %r24
if_e_8:
  br label %if_x_9
if_x_9:
  %r25 = load i64, ptr %r21
  %r26 = icmp ne i64 %r25, 0
  ret i1 true

}

define internal ptr @bs_fn_boundaries_main_bs_compute_build_fp(ptr %arg_root, ptr %arg_raw_toml, ptr %arg_out_bin, i1 %arg_release, i1 %arg_is_lib) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca i1
  %r5 = alloca i1
  %r9 = alloca ptr
  %r17 = alloca i64
  %r25 = alloca i64
  %r37 = alloca ptr
  %r44 = alloca ptr
  %r49 = alloca ptr
  %r54 = alloca i64
  %r65 = alloca i64
  %r68 = alloca ptr
  %r79 = alloca i64
  %r80 = alloca ptr
  %r94 = alloca ptr
  %r99 = alloca ptr
  %r103 = alloca i64
  %r112 = alloca ptr
  %r130 = alloca ptr
  %r136 = alloca ptr
  %r141 = alloca ptr
  %r150 = alloca ptr
  %r155 = alloca i64
  %r160 = alloca ptr
  %r168 = alloca i1
  %r174 = alloca ptr
  %r181 = alloca ptr
  %r188 = alloca i64
  %r189 = alloca ptr
  %r198 = alloca i64
  %r206 = alloca ptr
  %r211 = alloca ptr
  %r233 = alloca i64
  %r234 = alloca ptr
  %r247 = alloca ptr
  %r252 = alloca ptr
  %r256 = alloca ptr
  store ptr %arg_root, ptr %r1
  store ptr %arg_raw_toml, ptr %r2
  store ptr %arg_out_bin, ptr %r3
  store i1 %arg_release, ptr %r4
  store i1 %arg_is_lib, ptr %r5
  %r6 = load ptr, ptr %r1
  %r7 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r6, ptr @.str_4)
  %r8 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r7)
  store ptr %r8, ptr %r9
  %r10 = call ptr @bs_list_alloc(i64 4)
  %r11 = getelementptr inbounds i8, ptr %r10, i64 24
  %r12 = load ptr, ptr %r11
  %r13 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r13)
  %r14 = ptrtoint ptr %r13 to i64
  %r15 = getelementptr inbounds i64, ptr %r12, i64 0
  store i64 %r14, ptr %r15
  %r16 = load i1, ptr %r4
  store i64 0, ptr %r17
  br i1 %r16, label %if_t_1, label %if_e_2
if_t_1:
  %r18 = ptrtoint ptr @.str_112 to i64
  store i64 %r18, ptr %r17
  br label %if_x_3
if_e_2:
  %r19 = ptrtoint ptr @.str_113 to i64
  store i64 %r19, ptr %r17
  br label %if_x_3
if_x_3:
  %r20 = load i64, ptr %r17
  %r21 = inttoptr i64 %r20 to ptr
  call void @bs_inc_rc(ptr %r21)
  %r22 = ptrtoint ptr %r21 to i64
  %r23 = getelementptr inbounds i64, ptr %r12, i64 1
  store i64 %r22, ptr %r23
  %r24 = load i1, ptr %r5
  store i64 0, ptr %r25
  br i1 %r24, label %if_t_4, label %if_e_5
if_t_4:
  %r26 = ptrtoint ptr @.str_114 to i64
  store i64 %r26, ptr %r25
  br label %if_x_6
if_e_5:
  %r27 = ptrtoint ptr @.str_115 to i64
  store i64 %r27, ptr %r25
  br label %if_x_6
if_x_6:
  %r28 = load i64, ptr %r25
  %r29 = inttoptr i64 %r28 to ptr
  call void @bs_inc_rc(ptr %r29)
  %r30 = ptrtoint ptr %r29 to i64
  %r31 = getelementptr inbounds i64, ptr %r12, i64 2
  store i64 %r30, ptr %r31
  %r32 = load ptr, ptr %r2
  %r33 = call ptr @bs_sha256(ptr %r32)
  %r34 = call ptr @bs_str_slice(ptr %r33, i64 0, i64 16)
  call void @bs_inc_rc(ptr %r34)
  %r35 = ptrtoint ptr %r34 to i64
  %r36 = getelementptr inbounds i64, ptr %r12, i64 3
  store i64 %r35, ptr %r36
  store ptr %r10, ptr %r37
  %r38 = load ptr, ptr %r1
  %r39 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r38, ptr @.str_95)
  %r40 = call ptr @bs_fs_read(ptr %r39)
  %r41 = getelementptr inbounds i8, ptr %r40, i64 16
  %r42 = load i64, ptr %r41
  %r43 = icmp eq i64 %r42, 0
  br i1 %r43, label %coal_fb_7, label %coal_ok_8
coal_fb_7:
  store ptr @.str_4, ptr %r44
  br label %coal_end_9
coal_ok_8:
  %r45 = getelementptr inbounds i8, ptr %r40, i64 24
  %r46 = load i64, ptr %r45
  %r47 = inttoptr i64 %r46 to ptr
  store ptr %r47, ptr %r44
  br label %coal_end_9
coal_end_9:
  %r48 = load ptr, ptr %r44
  store ptr %r48, ptr %r49
  call void @bs_inc_rc(ptr %r48)
  %r50 = load ptr, ptr %r49
  %r51 = call i8 @bs_str_eq(ptr %r50, ptr @.str_4)
  %r52 = icmp ne i8 %r51, 0
  %r53 = xor i1 %r52, true
  store i64 0, ptr %r54
  br i1 %r53, label %if_t_10, label %if_e_11
if_t_10:
  %r55 = load ptr, ptr %r37
  %r56 = load ptr, ptr %r49
  %r57 = call ptr @bs_sha256(ptr %r56)
  %r58 = call ptr @bs_str_slice(ptr %r57, i64 0, i64 16)
  call void @bs_inc_rc(ptr %r58)
  %r59 = ptrtoint ptr %r58 to i64
  %r60 = call ptr @bs_list_push(ptr %r55, i64 %r59)
  store ptr %r60, ptr %r37
  store i64 0, ptr %r54
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r61 = load i64, ptr %r54
  %r62 = load ptr, ptr %r2
  %r63 = call i8 @bs_str_contains(ptr %r62, ptr @.str_74)
  %r64 = icmp ne i8 %r63, 0
  store i64 0, ptr %r65
  br i1 %r64, label %if_t_13, label %if_e_14
if_t_13:
  %r66 = load ptr, ptr %r2
  %r67 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r66)
  store ptr %r67, ptr %r68
  %r69 = load ptr, ptr %r68
  %r70 = getelementptr inbounds i8, ptr %r69, i64 112
  %r71 = load ptr, ptr %r70
  %r72 = call ptr @bs_map_keys(ptr %r71)
  %r73 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r72)
  %r74 = getelementptr inbounds i8, ptr %r73, i64 12
  %r75 = load i32, ptr %r74
  %r76 = zext i32 %r75 to i64
  %r77 = getelementptr inbounds i8, ptr %r73, i64 24
  %r78 = load ptr, ptr %r77
  store i64 0, ptr %r79
  br label %f_c_16
f_c_16:
  %r81 = load i64, ptr %r79
  %r82 = icmp slt i64 %r81, %r76
  br i1 %r82, label %f_b_17, label %f_e_19
f_b_17:
  %r83 = getelementptr inbounds i64, ptr %r78, i64 %r81
  %r84 = load i64, ptr %r83
  %r85 = inttoptr i64 %r84 to ptr
  store ptr %r85, ptr %r80
  %r86 = load ptr, ptr %r68
  %r87 = getelementptr inbounds i8, ptr %r86, i64 112
  %r88 = load ptr, ptr %r87
  %r89 = load ptr, ptr %r80
  %r90 = call ptr @bs_map_get(ptr %r88, ptr %r89)
  %r91 = getelementptr inbounds i8, ptr %r90, i64 16
  %r92 = load i64, ptr %r91
  %r93 = icmp eq i64 %r92, 0
  br i1 %r93, label %coal_fb_20, label %coal_ok_21
coal_fb_20:
  store ptr @.str_4, ptr %r94
  br label %coal_end_22
coal_ok_21:
  %r95 = getelementptr inbounds i8, ptr %r90, i64 24
  %r96 = load i64, ptr %r95
  %r97 = inttoptr i64 %r96 to ptr
  store ptr %r97, ptr %r94
  br label %coal_end_22
coal_end_22:
  %r98 = load ptr, ptr %r94
  store ptr %r98, ptr %r99
  call void @bs_inc_rc(ptr %r98)
  %r100 = load ptr, ptr %r99
  %r101 = call i8 @bs_str_starts_with(ptr %r100, ptr @.str_43)
  %r102 = icmp ne i8 %r101, 0
  store i64 0, ptr %r103
  br i1 %r102, label %if_t_23, label %if_e_24
if_t_23:
  %r104 = load ptr, ptr %r1
  %r105 = load ptr, ptr %r99
  %r106 = load ptr, ptr %r99
  %r107 = getelementptr inbounds i8, ptr %r106, i64 12
  %r108 = load i32, ptr %r107
  %r109 = zext i32 %r108 to i64
  %r110 = call ptr @bs_str_slice(ptr %r105, i64 5, i64 %r109)
  %r111 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r104, ptr %r110)
  store ptr %r111, ptr %r112
  %r113 = load ptr, ptr %r37
  %r114 = load ptr, ptr %r80
  %r115 = call ptr @bs_str_concat(ptr @.str_116, ptr %r114)
  %r116 = call ptr @bs_str_concat(ptr %r115, ptr @.str_38)
  %r117 = load ptr, ptr %r112
  %r118 = call ptr @bs_fn_boundaries_main_bs_hash_dep_core(ptr %r117)
  %r119 = call ptr @bs_str_concat(ptr %r116, ptr %r118)
  call void @bs_inc_rc(ptr %r119)
  %r120 = ptrtoint ptr %r119 to i64
  %r121 = call ptr @bs_list_push(ptr %r113, i64 %r120)
  store ptr %r121, ptr %r37
  %r122 = load ptr, ptr %r112
  call void @bs_dec_rc(ptr %r122)
  store i64 0, ptr %r103
  br label %if_x_25
if_e_24:
  br label %if_x_25
if_x_25:
  %r123 = load i64, ptr %r103
  %r124 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r124)
  br label %f_s_18
f_s_18:
  %r125 = add i64 %r81, 1
  store i64 %r125, ptr %r79
  br label %f_c_16
f_e_19:
  %r126 = load ptr, ptr %r68
  call void @bs_dec_rc(ptr %r126)
  store i64 0, ptr %r65
  br label %if_x_15
if_e_14:
  br label %if_x_15
if_x_15:
  %r127 = load i64, ptr %r65
  %r128 = load ptr, ptr %r1
  %r129 = call ptr @bs_fn_boundaries_main_bs_find_rt_c(ptr %r128)
  store ptr %r129, ptr %r130
  %r131 = load ptr, ptr %r130
  %r132 = call ptr @bs_fs_read(ptr %r131)
  %r133 = getelementptr inbounds i8, ptr %r132, i64 16
  %r134 = load i64, ptr %r133
  %r135 = icmp eq i64 %r134, 0
  br i1 %r135, label %coal_fb_26, label %coal_ok_27
coal_fb_26:
  store ptr @.str_4, ptr %r136
  br label %coal_end_28
coal_ok_27:
  %r137 = getelementptr inbounds i8, ptr %r132, i64 24
  %r138 = load i64, ptr %r137
  %r139 = inttoptr i64 %r138 to ptr
  store ptr %r139, ptr %r136
  br label %coal_end_28
coal_end_28:
  %r140 = load ptr, ptr %r136
  store ptr %r140, ptr %r141
  call void @bs_inc_rc(ptr %r140)
  %r142 = load ptr, ptr %r37
  %r143 = load ptr, ptr %r141
  %r144 = call ptr @bs_sha256(ptr %r143)
  %r145 = call ptr @bs_str_slice(ptr %r144, i64 0, i64 16)
  call void @bs_inc_rc(ptr %r145)
  %r146 = ptrtoint ptr %r145 to i64
  %r147 = call ptr @bs_list_push(ptr %r142, i64 %r146)
  store ptr %r147, ptr %r37
  %r148 = load ptr, ptr %r1
  %r149 = call ptr @bs_fn_boundaries_main_bs_find_rt_bs_dir(ptr %r148)
  store ptr %r149, ptr %r150
  %r151 = load ptr, ptr %r150
  %r152 = call i8 @bs_str_eq(ptr %r151, ptr @.str_4)
  %r153 = icmp ne i8 %r152, 0
  %r154 = xor i1 %r153, true
  store i64 0, ptr %r155
  br i1 %r154, label %if_t_29, label %if_e_30
if_t_29:
  %r156 = call ptr @bs_env_get(ptr @.str_21)
  %r157 = getelementptr inbounds i8, ptr %r156, i64 16
  %r158 = load i64, ptr %r157
  %r159 = icmp eq i64 %r158, 0
  br i1 %r159, label %coal_fb_32, label %coal_ok_33
coal_fb_32:
  store ptr @.str_4, ptr %r160
  br label %coal_end_34
coal_ok_33:
  %r161 = getelementptr inbounds i8, ptr %r156, i64 24
  %r162 = load i64, ptr %r161
  %r163 = inttoptr i64 %r162 to ptr
  store ptr %r163, ptr %r160
  br label %coal_end_34
coal_end_34:
  %r164 = load ptr, ptr %r160
  %r165 = call i8 @bs_str_eq(ptr %r164, ptr @.str_4)
  %r166 = icmp ne i8 %r165, 0
  %r167 = xor i1 %r166, true
  store i1 %r167, ptr %r168
  %r169 = load ptr, ptr %r150
  %r170 = call ptr @bs_fs_list_dir(ptr %r169)
  %r171 = getelementptr inbounds i8, ptr %r170, i64 16
  %r172 = load i64, ptr %r171
  %r173 = icmp eq i64 %r172, 0
  br i1 %r173, label %coal_fb_35, label %coal_ok_36
coal_fb_35:
  %r175 = call ptr @bs_list_alloc(i64 0)
  store ptr %r175, ptr %r174
  br label %coal_end_37
coal_ok_36:
  %r176 = getelementptr inbounds i8, ptr %r170, i64 24
  %r177 = load i64, ptr %r176
  %r178 = inttoptr i64 %r177 to ptr
  store ptr %r178, ptr %r174
  br label %coal_end_37
coal_end_37:
  %r179 = load ptr, ptr %r174
  %r180 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r179)
  store ptr %r180, ptr %r181
  %r182 = load ptr, ptr %r181
  %r183 = getelementptr inbounds i8, ptr %r182, i64 12
  %r184 = load i32, ptr %r183
  %r185 = zext i32 %r184 to i64
  %r186 = getelementptr inbounds i8, ptr %r182, i64 24
  %r187 = load ptr, ptr %r186
  store i64 0, ptr %r188
  br label %f_c_38
f_c_38:
  %r190 = load i64, ptr %r188
  %r191 = icmp slt i64 %r190, %r185
  br i1 %r191, label %f_b_39, label %f_e_41
f_b_39:
  %r192 = getelementptr inbounds i64, ptr %r187, i64 %r190
  %r193 = load i64, ptr %r192
  %r194 = inttoptr i64 %r193 to ptr
  store ptr %r194, ptr %r189
  %r195 = load ptr, ptr %r189
  %r196 = load i1, ptr %r168
  %r197 = call i1 @bs_fn_boundaries_main_bs_rt_bs_matches_os(ptr %r195, i1 %r196)
  store i64 0, ptr %r198
  br i1 %r197, label %if_t_42, label %if_e_43
if_t_42:
  %r199 = load ptr, ptr %r150
  %r200 = load ptr, ptr %r189
  %r201 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r199, ptr %r200)
  %r202 = call ptr @bs_fs_read(ptr %r201)
  %r203 = getelementptr inbounds i8, ptr %r202, i64 16
  %r204 = load i64, ptr %r203
  %r205 = icmp eq i64 %r204, 0
  br i1 %r205, label %coal_fb_45, label %coal_ok_46
coal_fb_45:
  store ptr @.str_4, ptr %r206
  br label %coal_end_47
coal_ok_46:
  %r207 = getelementptr inbounds i8, ptr %r202, i64 24
  %r208 = load i64, ptr %r207
  %r209 = inttoptr i64 %r208 to ptr
  store ptr %r209, ptr %r206
  br label %coal_end_47
coal_end_47:
  %r210 = load ptr, ptr %r206
  store ptr %r210, ptr %r211
  call void @bs_inc_rc(ptr %r210)
  %r212 = load ptr, ptr %r37
  %r213 = load ptr, ptr %r189
  %r214 = call ptr @bs_str_concat(ptr @.str_117, ptr %r213)
  %r215 = call ptr @bs_str_concat(ptr %r214, ptr @.str_38)
  %r216 = load ptr, ptr %r211
  %r217 = call ptr @bs_sha256(ptr %r216)
  %r218 = call ptr @bs_str_slice(ptr %r217, i64 0, i64 16)
  %r219 = call ptr @bs_str_concat(ptr %r215, ptr %r218)
  call void @bs_inc_rc(ptr %r219)
  %r220 = ptrtoint ptr %r219 to i64
  %r221 = call ptr @bs_list_push(ptr %r212, i64 %r220)
  store ptr %r221, ptr %r37
  %r222 = load ptr, ptr %r211
  call void @bs_dec_rc(ptr %r222)
  store i64 0, ptr %r198
  br label %if_x_44
if_e_43:
  br label %if_x_44
if_x_44:
  %r223 = load i64, ptr %r198
  br label %f_s_40
f_s_40:
  %r224 = add i64 %r190, 1
  store i64 %r224, ptr %r188
  br label %f_c_38
f_e_41:
  %r225 = load ptr, ptr %r181
  call void @bs_dec_rc(ptr %r225)
  store i64 0, ptr %r155
  br label %if_x_31
if_e_30:
  br label %if_x_31
if_x_31:
  %r226 = load i64, ptr %r155
  %r227 = load ptr, ptr %r9
  %r228 = getelementptr inbounds i8, ptr %r227, i64 12
  %r229 = load i32, ptr %r228
  %r230 = zext i32 %r229 to i64
  %r231 = getelementptr inbounds i8, ptr %r227, i64 24
  %r232 = load ptr, ptr %r231
  store i64 0, ptr %r233
  br label %f_c_48
f_c_48:
  %r235 = load i64, ptr %r233
  %r236 = icmp slt i64 %r235, %r230
  br i1 %r236, label %f_b_49, label %f_e_51
f_b_49:
  %r237 = getelementptr inbounds i64, ptr %r232, i64 %r235
  %r238 = load i64, ptr %r237
  %r239 = inttoptr i64 %r238 to ptr
  store ptr %r239, ptr %r234
  %r240 = load ptr, ptr %r1
  %r241 = load ptr, ptr %r234
  %r242 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r240, ptr %r241)
  %r243 = call ptr @bs_fs_read(ptr %r242)
  %r244 = getelementptr inbounds i8, ptr %r243, i64 16
  %r245 = load i64, ptr %r244
  %r246 = icmp eq i64 %r245, 0
  br i1 %r246, label %coal_fb_52, label %coal_ok_53
coal_fb_52:
  store ptr @.str_4, ptr %r247
  br label %coal_end_54
coal_ok_53:
  %r248 = getelementptr inbounds i8, ptr %r243, i64 24
  %r249 = load i64, ptr %r248
  %r250 = inttoptr i64 %r249 to ptr
  store ptr %r250, ptr %r247
  br label %coal_end_54
coal_end_54:
  %r251 = load ptr, ptr %r247
  store ptr %r251, ptr %r252
  call void @bs_inc_rc(ptr %r251)
  %r253 = load ptr, ptr %r252
  %r254 = call ptr @bs_sha256(ptr %r253)
  %r255 = call ptr @bs_str_slice(ptr %r254, i64 0, i64 16)
  store ptr %r255, ptr %r256
  %r257 = load ptr, ptr %r37
  %r258 = load ptr, ptr %r234
  %r259 = call ptr @bs_str_concat(ptr %r258, ptr @.str_38)
  %r260 = load ptr, ptr %r256
  %r261 = call ptr @bs_str_concat(ptr %r259, ptr %r260)
  call void @bs_inc_rc(ptr %r261)
  %r262 = ptrtoint ptr %r261 to i64
  %r263 = call ptr @bs_list_push(ptr %r257, i64 %r262)
  store ptr %r263, ptr %r37
  %r264 = load ptr, ptr %r256
  call void @bs_dec_rc(ptr %r264)
  %r265 = load ptr, ptr %r252
  call void @bs_dec_rc(ptr %r265)
  br label %f_s_50
f_s_50:
  %r266 = add i64 %r235, 1
  store i64 %r266, ptr %r233
  br label %f_c_48
f_e_51:
  %r267 = load ptr, ptr %r37
  %r268 = call ptr @bs_list_join(ptr %r267, ptr @.str_109)
  %r269 = call ptr @bs_sha256(ptr %r268)
  %r270 = call ptr @bs_str_slice(ptr %r269, i64 0, i64 24)
  %r271 = load ptr, ptr %r150
  %r272 = icmp ne ptr %r271, %r270
  br i1 %r272, label %arc_d_55, label %arc_s_56
arc_d_55:
  call void @bs_dec_rc(ptr %r271)
  br label %arc_s_56
arc_s_56:
  %r273 = load ptr, ptr %r141
  %r274 = icmp ne ptr %r273, %r270
  br i1 %r274, label %arc_d_57, label %arc_s_58
arc_d_57:
  call void @bs_dec_rc(ptr %r273)
  br label %arc_s_58
arc_s_58:
  %r275 = load ptr, ptr %r130
  %r276 = icmp ne ptr %r275, %r270
  br i1 %r276, label %arc_d_59, label %arc_s_60
arc_d_59:
  call void @bs_dec_rc(ptr %r275)
  br label %arc_s_60
arc_s_60:
  %r277 = load ptr, ptr %r49
  %r278 = icmp ne ptr %r277, %r270
  br i1 %r278, label %arc_d_61, label %arc_s_62
arc_d_61:
  call void @bs_dec_rc(ptr %r277)
  br label %arc_s_62
arc_s_62:
  %r279 = load ptr, ptr %r37
  %r280 = icmp ne ptr %r279, %r270
  br i1 %r280, label %arc_d_63, label %arc_s_64
arc_d_63:
  call void @bs_dec_rc(ptr %r279)
  br label %arc_s_64
arc_s_64:
  %r281 = load ptr, ptr %r9
  %r282 = icmp ne ptr %r281, %r270
  br i1 %r282, label %arc_d_65, label %arc_s_66
arc_d_65:
  call void @bs_dec_rc(ptr %r281)
  br label %arc_s_66
arc_s_66:
  ret ptr %r270

}

define internal i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %arg_root, ptr %arg_out_bin, ptr %arg_ir_subdir, i1 %arg_release, i1 %arg_is_lib, i1 %arg_as_json, ptr %arg_extra_entry_path, ptr %arg_extra_entry_src) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca i1
  %r5 = alloca i1
  %r6 = alloca i1
  %r7 = alloca ptr
  %r8 = alloca ptr
  %r11 = alloca ptr
  %r17 = alloca ptr
  %r22 = alloca ptr
  %r26 = alloca i64
  %r37 = alloca ptr
  %r38 = alloca ptr
  %r39 = alloca i1
  %r47 = alloca i64
  %r59 = alloca ptr
  %r67 = alloca i64
  %r69 = alloca i64
  %r74 = alloca ptr
  %r76 = alloca i64
  %r95 = alloca ptr
  %r98 = alloca ptr
  %r110 = alloca i64
  %r111 = alloca i1
  %r118 = alloca i64
  %r122 = alloca i64
  %r133 = alloca ptr
  store ptr %arg_root, ptr %r1
  store ptr %arg_out_bin, ptr %r2
  store ptr %arg_ir_subdir, ptr %r3
  store i1 %arg_release, ptr %r4
  store i1 %arg_is_lib, ptr %r5
  store i1 %arg_as_json, ptr %r6
  store ptr %arg_extra_entry_path, ptr %r7
  store ptr %arg_extra_entry_src, ptr %r8
  %r9 = load ptr, ptr %r1
  %r10 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r9, ptr @.str_55)
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r11
  %r13 = call ptr @bs_fs_read(ptr %r12)
  %r14 = getelementptr inbounds i8, ptr %r13, i64 16
  %r15 = load i64, ptr %r14
  %r16 = icmp eq i64 %r15, 0
  br i1 %r16, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r17
  br label %coal_end_3
coal_ok_2:
  %r18 = getelementptr inbounds i8, ptr %r13, i64 24
  %r19 = load i64, ptr %r18
  %r20 = inttoptr i64 %r19 to ptr
  store ptr %r20, ptr %r17
  br label %coal_end_3
coal_end_3:
  %r21 = load ptr, ptr %r17
  store ptr %r21, ptr %r22
  call void @bs_inc_rc(ptr %r21)
  %r23 = load ptr, ptr %r22
  %r24 = call i8 @bs_str_eq(ptr %r23, ptr @.str_4)
  %r25 = icmp ne i8 %r24, 0
  store i64 0, ptr %r26
  br i1 %r25, label %if_t_4, label %if_e_5
if_t_4:
  %r27 = load ptr, ptr %r1
  %r28 = call ptr @bs_str_concat(ptr @.str_118, ptr %r27)
  call void @bs_cli_print(ptr %r28)
  %r29 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r29)
  %r30 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r30)
  ret i64 1
if_e_5:
  br label %if_x_6
if_x_6:
  %r31 = load i64, ptr %r26
  %r32 = load ptr, ptr %r1
  %r33 = load ptr, ptr %r3
  %r34 = call ptr @bs_str_concat(ptr @.str_119, ptr %r33)
  %r35 = call ptr @bs_str_concat(ptr %r34, ptr @.str_120)
  %r36 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r32, ptr %r35)
  store ptr %r36, ptr %r37
  store ptr @.str_4, ptr %r38
  %r40 = load ptr, ptr %r7
  %r41 = call i8 @bs_str_eq(ptr %r40, ptr @.str_4)
  %r42 = icmp ne i8 %r41, 0
  store i1 %r42, ptr %r39
  br i1 %r42, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r43 = load ptr, ptr %r2
  %r44 = call i8 @bs_fs_exists(ptr %r43)
  %r45 = icmp ne i8 %r44, 0
  store i1 %r45, ptr %r39
  br label %sc_end_8
sc_end_8:
  %r46 = load i1, ptr %r39
  store i64 0, ptr %r47
  br i1 %r46, label %if_t_9, label %if_e_10
if_t_9:
  %r48 = load ptr, ptr %r1
  %r49 = load ptr, ptr %r22
  %r50 = load ptr, ptr %r2
  %r51 = load i1, ptr %r4
  %r52 = load i1, ptr %r5
  %r53 = call ptr @bs_fn_boundaries_main_bs_compute_build_fp(ptr %r48, ptr %r49, ptr %r50, i1 %r51, i1 %r52)
  store ptr %r53, ptr %r38
  %r54 = load ptr, ptr %r37
  %r55 = call ptr @bs_fs_read(ptr %r54)
  %r56 = getelementptr inbounds i8, ptr %r55, i64 16
  %r57 = load i64, ptr %r56
  %r58 = icmp eq i64 %r57, 0
  br i1 %r58, label %coal_fb_12, label %coal_ok_13
coal_fb_12:
  store ptr @.str_4, ptr %r59
  br label %coal_end_14
coal_ok_13:
  %r60 = getelementptr inbounds i8, ptr %r55, i64 24
  %r61 = load i64, ptr %r60
  %r62 = inttoptr i64 %r61 to ptr
  store ptr %r62, ptr %r59
  br label %coal_end_14
coal_end_14:
  %r63 = load ptr, ptr %r59
  %r64 = load ptr, ptr %r38
  %r65 = call i8 @bs_str_eq(ptr %r63, ptr %r64)
  %r66 = icmp ne i8 %r65, 0
  store i64 0, ptr %r67
  br i1 %r66, label %if_t_15, label %if_e_16
if_t_15:
  %r68 = load i1, ptr %r4
  store i64 0, ptr %r69
  br i1 %r68, label %if_t_18, label %if_e_19
if_t_18:
  %r70 = ptrtoint ptr @.str_121 to i64
  store i64 %r70, ptr %r69
  br label %if_x_20
if_e_19:
  %r71 = ptrtoint ptr @.str_122 to i64
  store i64 %r71, ptr %r69
  br label %if_x_20
if_x_20:
  %r72 = load i64, ptr %r69
  %r73 = inttoptr i64 %r72 to ptr
  store ptr %r73, ptr %r74
  call void @bs_inc_rc(ptr %r73)
  %r75 = load i1, ptr %r6
  store i64 0, ptr %r76
  br i1 %r75, label %if_t_21, label %if_e_22
if_t_21:
  %r77 = load ptr, ptr %r2
  %r78 = call ptr @bs_str_concat(ptr @.str_123, ptr %r77)
  %r79 = call ptr @bs_str_concat(ptr %r78, ptr @.str_124)
  call void @bs_cli_print(ptr %r79)
  store i64 0, ptr %r76
  br label %if_x_23
if_e_22:
  %r80 = load ptr, ptr %r2
  %r81 = call ptr @bs_str_concat(ptr @.str_125, ptr %r80)
  %r82 = call ptr @bs_str_concat(ptr %r81, ptr @.str_126)
  %r83 = load ptr, ptr %r74
  %r84 = call ptr @bs_str_concat(ptr %r82, ptr %r83)
  %r85 = call ptr @bs_str_concat(ptr %r84, ptr @.str_127)
  call void @bs_cli_print(ptr %r85)
  store i64 0, ptr %r76
  br label %if_x_23
if_x_23:
  %r86 = load i64, ptr %r76
  %r87 = load ptr, ptr %r74
  call void @bs_dec_rc(ptr %r87)
  %r88 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r88)
  %r89 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r89)
  %r90 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r90)
  ret i64 0
if_e_16:
  br label %if_x_17
if_x_17:
  %r91 = load i64, ptr %r67
  store i64 %r91, ptr %r47
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r92 = load i64, ptr %r47
  %r93 = load ptr, ptr %r22
  %r94 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r93)
  store ptr %r94, ptr %r95
  %r96 = load ptr, ptr %r1
  %r97 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r96)
  store ptr %r97, ptr %r98
  %r99 = load ptr, ptr %r1
  %r100 = load ptr, ptr %r95
  %r101 = load ptr, ptr %r98
  %r102 = load ptr, ptr %r2
  %r103 = load ptr, ptr %r3
  %r104 = load i1, ptr %r4
  %r105 = load i1, ptr %r5
  %r106 = load i1, ptr %r6
  %r107 = load ptr, ptr %r7
  %r108 = load ptr, ptr %r8
  %r109 = call i64 @bs_fn_boundaries_main_bs_build_project_with_mods(ptr %r99, ptr %r100, ptr %r101, ptr %r102, ptr %r103, i1 %r104, i1 %r105, i1 %r106, ptr %r107, ptr %r108)
  store i64 %r109, ptr %r110
  %r112 = load i64, ptr %r110
  %r113 = icmp eq i64 %r112, 0
  store i1 %r113, ptr %r111
  br i1 %r113, label %sc_rhs_24, label %sc_end_25
sc_rhs_24:
  %r114 = load ptr, ptr %r7
  %r115 = call i8 @bs_str_eq(ptr %r114, ptr @.str_4)
  %r116 = icmp ne i8 %r115, 0
  store i1 %r116, ptr %r111
  br label %sc_end_25
sc_end_25:
  %r117 = load i1, ptr %r111
  store i64 0, ptr %r118
  br i1 %r117, label %if_t_26, label %if_e_27
if_t_26:
  %r119 = load ptr, ptr %r38
  %r120 = call i8 @bs_str_eq(ptr %r119, ptr @.str_4)
  %r121 = icmp ne i8 %r120, 0
  store i64 0, ptr %r122
  br i1 %r121, label %if_t_29, label %if_e_30
if_t_29:
  %r123 = load ptr, ptr %r1
  %r124 = load ptr, ptr %r22
  %r125 = load ptr, ptr %r2
  %r126 = load i1, ptr %r4
  %r127 = load i1, ptr %r5
  %r128 = call ptr @bs_fn_boundaries_main_bs_compute_build_fp(ptr %r123, ptr %r124, ptr %r125, i1 %r126, i1 %r127)
  store ptr %r128, ptr %r38
  store i64 0, ptr %r122
  br label %if_x_31
if_e_30:
  br label %if_x_31
if_x_31:
  %r129 = load i64, ptr %r122
  %r130 = load ptr, ptr %r37
  %r131 = load ptr, ptr %r38
  %r132 = call ptr @bs_fs_write(ptr %r130, ptr %r131)
  store ptr %r132, ptr %r133
  %r134 = load ptr, ptr %r133
  call void @bs_dec_rc(ptr %r134)
  store i64 0, ptr %r118
  br label %if_x_28
if_e_27:
  br label %if_x_28
if_x_28:
  %r135 = load i64, ptr %r118
  %r136 = load i64, ptr %r110
  %r137 = load ptr, ptr %r98
  call void @bs_dec_rc(ptr %r137)
  %r138 = load ptr, ptr %r95
  call void @bs_dec_rc(ptr %r138)
  %r139 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r139)
  %r140 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r140)
  %r141 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r141)
  ret i64 %r136

}

define internal i64 @bs_fn_boundaries_main_bs_emit_and_write_ll(ptr %arg_m, ptr %arg_entry_rel, ptr %arg_mods, ptr %arg_ll_path) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r9 = alloca ptr
  %r13 = alloca ptr
  store ptr %arg_m, ptr %r1
  store ptr %arg_entry_rel, ptr %r2
  store ptr %arg_mods, ptr %r3
  store ptr %arg_ll_path, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = load ptr, ptr %r2
  %r7 = load ptr, ptr %r3
  %r8 = call ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr %r5, ptr %r6, ptr %r7)
  store ptr %r8, ptr %r9
  %r10 = load ptr, ptr %r4
  %r11 = load ptr, ptr %r9
  %r12 = call ptr @bs_fs_write(ptr %r10, ptr %r11)
  store ptr %r12, ptr %r13
  %r14 = load ptr, ptr %r13
  call void @bs_dec_rc(ptr %r14)
  %r15 = load ptr, ptr %r9
  call void @bs_dec_rc(ptr %r15)
  ret i64 0

}

define internal i64 @bs_fn_boundaries_main_bs_build_project_with_mods(ptr %arg_root, ptr %arg_manifest, ptr %arg_base_mods, ptr %arg_out_bin, ptr %arg_ir_subdir, i1 %arg_release, i1 %arg_is_lib, i1 %arg_as_json, ptr %arg_extra_entry_path, ptr %arg_extra_entry_src) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r5 = alloca ptr
  %r6 = alloca i1
  %r7 = alloca i1
  %r8 = alloca i1
  %r9 = alloca ptr
  %r10 = alloca ptr
  %r12 = alloca ptr
  %r19 = alloca i64
  %r20 = alloca ptr
  %r35 = alloca i64
  %r50 = alloca ptr
  %r54 = alloca ptr
  %r55 = alloca i1
  %r65 = alloca i64
  %r72 = alloca i64
  %r73 = alloca ptr
  %r90 = alloca ptr
  %r93 = alloca ptr
  %r96 = alloca ptr
  %r99 = alloca ptr
  %r102 = alloca ptr
  %r105 = alloca ptr
  %r107 = alloca ptr
  %r109 = alloca i64
  %r114 = alloca ptr
  %r117 = alloca ptr
  %r123 = alloca ptr
  %r128 = alloca ptr
  %r132 = alloca i64
  %r151 = alloca i64
  %r156 = alloca ptr
  %r160 = alloca i64
  %r165 = alloca ptr
  %r178 = alloca ptr
  %r183 = alloca ptr
  %r188 = alloca ptr
  %r197 = alloca ptr
  %r202 = alloca i64
  %r205 = alloca ptr
  %r208 = alloca ptr
  %r212 = alloca i64
  %r226 = alloca ptr
  %r232 = alloca ptr
  %r238 = alloca ptr
  %r239 = alloca i64
  %r245 = alloca i64
  %r247 = alloca i64
  %r252 = alloca i64
  %r260 = alloca ptr
  %r275 = alloca i64
  %r298 = alloca ptr
  %r305 = alloca ptr
  %r311 = alloca ptr
  %r317 = alloca i64
  %r320 = alloca ptr
  %r324 = alloca ptr
  %r327 = alloca i64
  %r360 = alloca ptr
  %r370 = alloca ptr
  %r373 = alloca ptr
  %r378 = alloca i64
  %r383 = alloca ptr
  %r391 = alloca i1
  %r397 = alloca ptr
  %r404 = alloca ptr
  %r411 = alloca i64
  %r412 = alloca ptr
  %r421 = alloca i64
  %r429 = alloca ptr
  %r434 = alloca ptr
  %r439 = alloca i64
  %r447 = alloca ptr
  %r454 = alloca ptr
  %r463 = alloca ptr
  %r469 = alloca i64
  %r474 = alloca ptr
  %r483 = alloca ptr
  %r489 = alloca ptr
  %r493 = alloca ptr
  %r496 = alloca i64
  %r540 = alloca i64
  %r541 = alloca i64
  %r548 = alloca i64
  %r549 = alloca ptr
  %r555 = alloca i1
  %r571 = alloca i64
  %r577 = alloca ptr
  %r589 = alloca ptr
  %r598 = alloca ptr
  %r602 = alloca i64
  %r610 = alloca ptr
  %r618 = alloca i64
  %r658 = alloca i64
  %r662 = alloca i64
  %r668 = alloca ptr
  %r670 = alloca i64
  %r677 = alloca ptr
  %r679 = alloca i64
  %r711 = alloca ptr
  %r724 = alloca ptr
  %r727 = alloca ptr
  %r728 = alloca i1
  %r729 = alloca i1
  %r741 = alloca ptr
  %r750 = alloca i64
  %r754 = alloca i64
  %r756 = alloca i64
  %r807 = alloca ptr
  %r815 = alloca i1
  %r817 = alloca ptr
  %r818 = alloca i1
  %r823 = alloca i64
  %r827 = alloca i1
  %r834 = alloca i64
  %r841 = alloca i64
  %r852 = alloca i64
  %r853 = alloca ptr
  %r872 = alloca i64
  %r880 = alloca i64
  %r888 = alloca i64
  %r903 = alloca i64
  %r909 = alloca ptr
  %r911 = alloca i64
  %r915 = alloca ptr
  %r917 = alloca i64
  %r929 = alloca ptr
  %r936 = alloca i64
  %r937 = alloca ptr
  %r947 = alloca ptr
  %r956 = alloca i64
  %r957 = alloca ptr
  %r963 = alloca i1
  %r974 = alloca i64
  %r980 = alloca i64
  %r987 = alloca i64
  %r994 = alloca i64
  %r1005 = alloca ptr
  %r1007 = alloca ptr
  %r1016 = alloca i64
  %r1017 = alloca ptr
  %r1028 = alloca i64
  %r1035 = alloca i64
  %r1042 = alloca i64
  %r1053 = alloca ptr
  %r1067 = alloca ptr
  %r1095 = alloca ptr
  %r1101 = alloca ptr
  %r1109 = alloca i64
  %r1111 = alloca i64
  %r1173 = alloca ptr
  %r1175 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_manifest, ptr %r2
  store ptr %arg_base_mods, ptr %r3
  store ptr %arg_out_bin, ptr %r4
  store ptr %arg_ir_subdir, ptr %r5
  store i1 %arg_release, ptr %r6
  store i1 %arg_is_lib, ptr %r7
  store i1 %arg_as_json, ptr %r8
  store ptr %arg_extra_entry_path, ptr %r9
  store ptr %arg_extra_entry_src, ptr %r10
  %r11 = call ptr @bs_list_alloc(i64 0)
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r3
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
  %r26 = load ptr, ptr %r12
  %r27 = load ptr, ptr %r20
  call void @bs_inc_rc(ptr %r27)
  %r28 = ptrtoint ptr %r27 to i64
  %r29 = call ptr @bs_list_push(ptr %r26, i64 %r28)
  store ptr %r29, ptr %r12
  br label %f_s_3
f_s_3:
  %r30 = add i64 %r21, 1
  store i64 %r30, ptr %r19
  br label %f_c_1
f_e_4:
  %r31 = load ptr, ptr %r9
  %r32 = call i8 @bs_str_eq(ptr %r31, ptr @.str_4)
  %r33 = icmp ne i8 %r32, 0
  %r34 = xor i1 %r33, true
  store i64 0, ptr %r35
  br i1 %r34, label %if_t_5, label %if_e_6
if_t_5:
  %r36 = load ptr, ptr %r12
  %r37 = load ptr, ptr %r9
  %r38 = load ptr, ptr %r10
  %r39 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r37, ptr %r38)
  call void @bs_inc_rc(ptr %r39)
  %r40 = ptrtoint ptr %r39 to i64
  %r41 = call ptr @bs_list_push(ptr %r36, i64 %r40)
  store ptr %r41, ptr %r12
  %r42 = load ptr, ptr %r9
  call void @bs_inc_rc(ptr %r42)
  %r43 = ptrtoint ptr %r42 to i64
  store i64 %r43, ptr %r35
  br label %if_x_7
if_e_6:
  %r44 = load ptr, ptr %r2
  %r45 = getelementptr inbounds i8, ptr %r44, i64 32
  %r46 = load ptr, ptr %r45
  call void @bs_inc_rc(ptr %r46)
  %r47 = ptrtoint ptr %r46 to i64
  store i64 %r47, ptr %r35
  br label %if_x_7
if_x_7:
  %r48 = load i64, ptr %r35
  %r49 = inttoptr i64 %r48 to ptr
  store ptr %r49, ptr %r50
  call void @bs_inc_rc(ptr %r49)
  %r51 = load ptr, ptr %r2
  %r52 = load ptr, ptr %r12
  %r53 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r51, ptr %r52)
  store ptr %r53, ptr %r54
  %r56 = load ptr, ptr %r9
  %r57 = call i8 @bs_str_eq(ptr %r56, ptr @.str_4)
  %r58 = icmp ne i8 %r57, 0
  store i1 %r58, ptr %r55
  br i1 %r58, label %sc_rhs_8, label %sc_end_9
sc_rhs_8:
  %r59 = load ptr, ptr %r54
  %r60 = getelementptr inbounds i8, ptr %r59, i64 12
  %r61 = load i32, ptr %r60
  %r62 = zext i32 %r61 to i64
  %r63 = icmp sgt i64 %r62, 0
  store i1 %r63, ptr %r55
  br label %sc_end_9
sc_end_9:
  %r64 = load i1, ptr %r55
  store i64 0, ptr %r65
  br i1 %r64, label %if_t_10, label %if_e_11
if_t_10:
  %r66 = load ptr, ptr %r54
  %r67 = getelementptr inbounds i8, ptr %r66, i64 12
  %r68 = load i32, ptr %r67
  %r69 = zext i32 %r68 to i64
  %r70 = getelementptr inbounds i8, ptr %r66, i64 24
  %r71 = load ptr, ptr %r70
  store i64 0, ptr %r72
  br label %f_c_13
f_c_13:
  %r74 = load i64, ptr %r72
  %r75 = icmp slt i64 %r74, %r69
  br i1 %r75, label %f_b_14, label %f_e_16
f_b_14:
  %r76 = getelementptr inbounds i64, ptr %r71, i64 %r74
  %r77 = load i64, ptr %r76
  %r78 = inttoptr i64 %r77 to ptr
  store ptr %r78, ptr %r73
  %r79 = load ptr, ptr %r73
  %r80 = call ptr @bs_str_concat(ptr @.str_128, ptr %r79)
  call void @bs_cli_print(ptr %r80)
  br label %f_s_15
f_s_15:
  %r81 = add i64 %r74, 1
  store i64 %r81, ptr %r72
  br label %f_c_13
f_e_16:
  %r82 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r82)
  %r83 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r83)
  %r84 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r84)
  ret i64 1
if_e_11:
  br label %if_x_12
if_x_12:
  %r85 = load i64, ptr %r65
  %r86 = load ptr, ptr %r1
  %r87 = load ptr, ptr %r5
  %r88 = call ptr @bs_str_concat(ptr @.str_119, ptr %r87)
  %r89 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r86, ptr %r88)
  store ptr %r89, ptr %r90
  %r91 = load ptr, ptr %r1
  %r92 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r91, ptr @.str_129)
  store ptr %r92, ptr %r93
  %r94 = load ptr, ptr %r1
  %r95 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r94, ptr @.str_7)
  store ptr %r95, ptr %r96
  %r97 = load ptr, ptr %r90
  %r98 = call ptr @bs_fs_mkdir(ptr %r97)
  store ptr %r98, ptr %r99
  %r100 = load ptr, ptr %r93
  %r101 = call ptr @bs_fs_mkdir(ptr %r100)
  store ptr %r101, ptr %r102
  %r103 = load ptr, ptr %r96
  %r104 = call ptr @bs_fs_mkdir(ptr %r103)
  store ptr %r104, ptr %r105
  %r106 = call ptr @bs_fn_boundaries_main_bs_find_clang_cmd()
  store ptr %r106, ptr %r107
  %r108 = load i1, ptr %r6
  store i64 0, ptr %r109
  br i1 %r108, label %if_t_17, label %if_e_18
if_t_17:
  %r110 = ptrtoint ptr @.str_121 to i64
  store i64 %r110, ptr %r109
  br label %if_x_19
if_e_18:
  %r111 = ptrtoint ptr @.str_122 to i64
  store i64 %r111, ptr %r109
  br label %if_x_19
if_x_19:
  %r112 = load i64, ptr %r109
  %r113 = inttoptr i64 %r112 to ptr
  store ptr %r113, ptr %r114
  call void @bs_inc_rc(ptr %r113)
  %r115 = load ptr, ptr %r1
  %r116 = call ptr @bs_fn_boundaries_main_bs_find_rt_c(ptr %r115)
  store ptr %r116, ptr %r117
  %r118 = load ptr, ptr %r117
  %r119 = call ptr @bs_fs_read(ptr %r118)
  %r120 = getelementptr inbounds i8, ptr %r119, i64 16
  %r121 = load i64, ptr %r120
  %r122 = icmp eq i64 %r121, 0
  br i1 %r122, label %coal_fb_20, label %coal_ok_21
coal_fb_20:
  store ptr @.str_4, ptr %r123
  br label %coal_end_22
coal_ok_21:
  %r124 = getelementptr inbounds i8, ptr %r119, i64 24
  %r125 = load i64, ptr %r124
  %r126 = inttoptr i64 %r125 to ptr
  store ptr %r126, ptr %r123
  br label %coal_end_22
coal_end_22:
  %r127 = load ptr, ptr %r123
  store ptr %r127, ptr %r128
  call void @bs_inc_rc(ptr %r127)
  %r129 = load ptr, ptr %r128
  %r130 = call i8 @bs_str_eq(ptr %r129, ptr @.str_4)
  %r131 = icmp ne i8 %r130, 0
  store i64 0, ptr %r132
  br i1 %r131, label %if_t_23, label %if_e_24
if_t_23:
  %r133 = load ptr, ptr %r117
  %r134 = call ptr @bs_str_concat(ptr @.str_130, ptr %r133)
  %r135 = call ptr @bs_str_concat(ptr %r134, ptr @.str_127)
  call void @bs_cli_print(ptr %r135)
  %r136 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r136)
  %r137 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r137)
  %r138 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r138)
  %r139 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r139)
  %r140 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r140)
  %r141 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r141)
  %r142 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r142)
  %r143 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r143)
  %r144 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r144)
  %r145 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r145)
  %r146 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r146)
  %r147 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r147)
  %r148 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r148)
  ret i64 1
if_e_24:
  br label %if_x_25
if_x_25:
  %r149 = load i64, ptr %r132
  %r150 = load i1, ptr %r7
  store i64 0, ptr %r151
  br i1 %r150, label %if_t_26, label %if_e_27
if_t_26:
  %r152 = ptrtoint ptr @.str_114 to i64
  store i64 %r152, ptr %r151
  br label %if_x_28
if_e_27:
  %r153 = ptrtoint ptr @.str_115 to i64
  store i64 %r153, ptr %r151
  br label %if_x_28
if_x_28:
  %r154 = load i64, ptr %r151
  %r155 = inttoptr i64 %r154 to ptr
  store ptr %r155, ptr %r156
  call void @bs_inc_rc(ptr %r155)
  %r157 = load ptr, ptr %r2
  %r158 = getelementptr inbounds i8, ptr %r157, i64 56
  %r159 = load i1, ptr %r158
  store i64 0, ptr %r160
  br i1 %r159, label %if_t_29, label %if_e_30
if_t_29:
  %r161 = ptrtoint ptr @.str_131 to i64
  store i64 %r161, ptr %r160
  br label %if_x_31
if_e_30:
  %r162 = ptrtoint ptr @.str_132 to i64
  store i64 %r162, ptr %r160
  br label %if_x_31
if_x_31:
  %r163 = load i64, ptr %r160
  %r164 = inttoptr i64 %r163 to ptr
  store ptr %r164, ptr %r165
  call void @bs_inc_rc(ptr %r164)
  %r166 = load ptr, ptr %r156
  %r167 = call ptr @bs_str_concat(ptr %r166, ptr @.str_38)
  %r168 = load ptr, ptr %r165
  %r169 = call ptr @bs_str_concat(ptr %r167, ptr %r168)
  %r170 = call ptr @bs_str_concat(ptr %r169, ptr @.str_38)
  %r171 = load ptr, ptr %r114
  %r172 = call ptr @bs_str_concat(ptr %r170, ptr %r171)
  %r173 = call ptr @bs_str_concat(ptr %r172, ptr @.str_38)
  %r174 = load ptr, ptr %r128
  %r175 = call ptr @bs_str_concat(ptr %r173, ptr %r174)
  %r176 = call ptr @bs_sha256(ptr %r175)
  %r177 = call ptr @bs_str_slice(ptr %r176, i64 0, i64 12)
  store ptr %r177, ptr %r178
  %r179 = call ptr @bs_env_get(ptr @.str_21)
  %r180 = getelementptr inbounds i8, ptr %r179, i64 16
  %r181 = load i64, ptr %r180
  %r182 = icmp eq i64 %r181, 0
  br i1 %r182, label %coal_fb_32, label %coal_ok_33
coal_fb_32:
  %r184 = call ptr @bs_env_get(ptr @.str_23)
  %r185 = getelementptr inbounds i8, ptr %r184, i64 16
  %r186 = load i64, ptr %r185
  %r187 = icmp eq i64 %r186, 0
  br i1 %r187, label %coal_fb_35, label %coal_ok_36
coal_fb_35:
  store ptr @.str_4, ptr %r188
  br label %coal_end_37
coal_ok_36:
  %r189 = getelementptr inbounds i8, ptr %r184, i64 24
  %r190 = load i64, ptr %r189
  %r191 = inttoptr i64 %r190 to ptr
  store ptr %r191, ptr %r188
  br label %coal_end_37
coal_end_37:
  %r192 = load ptr, ptr %r188
  store ptr %r192, ptr %r183
  br label %coal_end_34
coal_ok_33:
  %r193 = getelementptr inbounds i8, ptr %r179, i64 24
  %r194 = load i64, ptr %r193
  %r195 = inttoptr i64 %r194 to ptr
  store ptr %r195, ptr %r183
  br label %coal_end_34
coal_end_34:
  %r196 = load ptr, ptr %r183
  store ptr %r196, ptr %r197
  call void @bs_inc_rc(ptr %r196)
  %r198 = load ptr, ptr %r197
  %r199 = call i8 @bs_str_eq(ptr %r198, ptr @.str_4)
  %r200 = icmp ne i8 %r199, 0
  %r201 = xor i1 %r200, true
  store i64 0, ptr %r202
  br i1 %r201, label %if_t_38, label %if_e_39
if_t_38:
  %r203 = load ptr, ptr %r197
  %r204 = call ptr @bs_str_concat(ptr %r203, ptr @.str_133)
  store ptr %r204, ptr %r205
  %r206 = load ptr, ptr %r205
  %r207 = call ptr @bs_fs_mkdir(ptr %r206)
  store ptr %r207, ptr %r208
  %r209 = load ptr, ptr %r205
  %r210 = call i8 @bs_fs_is_dir(ptr %r209)
  %r211 = icmp ne i8 %r210, 0
  store i64 0, ptr %r212
  br i1 %r211, label %if_t_41, label %if_e_42
if_t_41:
  %r213 = load ptr, ptr %r205
  call void @bs_inc_rc(ptr %r213)
  %r214 = ptrtoint ptr %r213 to i64
  store i64 %r214, ptr %r212
  br label %if_x_43
if_e_42:
  %r215 = load ptr, ptr %r93
  call void @bs_inc_rc(ptr %r215)
  %r216 = ptrtoint ptr %r215 to i64
  store i64 %r216, ptr %r212
  br label %if_x_43
if_x_43:
  %r217 = load i64, ptr %r212
  %r218 = inttoptr i64 %r217 to ptr
  call void @bs_inc_rc(ptr %r218)
  %r219 = load ptr, ptr %r208
  %r220 = icmp ne ptr %r219, %r218
  br i1 %r220, label %arc_d_44, label %arc_s_45
arc_d_44:
  call void @bs_dec_rc(ptr %r219)
  br label %arc_s_45
arc_s_45:
  %r221 = ptrtoint ptr %r218 to i64
  store i64 %r221, ptr %r202
  br label %if_x_40
if_e_39:
  %r222 = load ptr, ptr %r93
  call void @bs_inc_rc(ptr %r222)
  %r223 = ptrtoint ptr %r222 to i64
  store i64 %r223, ptr %r202
  br label %if_x_40
if_x_40:
  %r224 = load i64, ptr %r202
  %r225 = inttoptr i64 %r224 to ptr
  store ptr %r225, ptr %r226
  call void @bs_inc_rc(ptr %r225)
  %r227 = load ptr, ptr %r226
  %r228 = call ptr @bs_str_concat(ptr %r227, ptr @.str_134)
  %r229 = load ptr, ptr %r178
  %r230 = call ptr @bs_str_concat(ptr %r228, ptr %r229)
  %r231 = call ptr @bs_str_concat(ptr %r230, ptr @.str_135)
  store ptr %r231, ptr %r232
  %r233 = call ptr @bs_list_alloc(i64 1)
  %r234 = getelementptr inbounds i8, ptr %r233, i64 24
  %r235 = load ptr, ptr %r234
  call void @bs_inc_rc(ptr @.str_136)
  %r236 = ptrtoint ptr @.str_136 to i64
  %r237 = getelementptr inbounds i64, ptr %r235, i64 0
  store i64 %r236, ptr %r237
  store ptr %r233, ptr %r238
  store i64 0, ptr %r239
  %r240 = load ptr, ptr %r232
  %r241 = call i8 @bs_fs_exists(ptr %r240)
  %r242 = icmp ne i8 %r241, 0
  %r244 = xor i1 %r242, true
  store i64 0, ptr %r245
  br i1 %r244, label %if_t_46, label %if_e_47
if_t_46:
  %r246 = load i1, ptr %r7
  store i64 0, ptr %r247
  br i1 %r246, label %if_t_49, label %if_e_50
if_t_49:
  %r248 = ptrtoint ptr @.str_137 to i64
  store i64 %r248, ptr %r247
  br label %if_x_51
if_e_50:
  %r249 = load ptr, ptr %r2
  %r250 = getelementptr inbounds i8, ptr %r249, i64 56
  %r251 = load i1, ptr %r250
  store i64 0, ptr %r252
  br i1 %r251, label %if_t_52, label %if_e_53
if_t_52:
  %r253 = ptrtoint ptr @.str_138 to i64
  store i64 %r253, ptr %r252
  br label %if_x_54
if_e_53:
  %r254 = ptrtoint ptr @.str_4 to i64
  store i64 %r254, ptr %r252
  br label %if_x_54
if_x_54:
  %r255 = load i64, ptr %r252
  %r256 = inttoptr i64 %r255 to ptr
  call void @bs_inc_rc(ptr %r256)
  %r257 = ptrtoint ptr %r256 to i64
  store i64 %r257, ptr %r247
  br label %if_x_51
if_x_51:
  %r258 = load i64, ptr %r247
  %r259 = inttoptr i64 %r258 to ptr
  store ptr %r259, ptr %r260
  call void @bs_inc_rc(ptr %r259)
  %r261 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_99)
  %r262 = ptrtoint ptr @.str_99 to i64
  %r263 = call ptr @bs_list_push(ptr %r261, i64 %r262)
  store ptr %r263, ptr %r238
  %r264 = load ptr, ptr %r238
  %r265 = load ptr, ptr %r114
  call void @bs_inc_rc(ptr %r265)
  %r266 = ptrtoint ptr %r265 to i64
  %r267 = call ptr @bs_list_push(ptr %r264, i64 %r266)
  store ptr %r267, ptr %r238
  %r268 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_100)
  %r269 = ptrtoint ptr @.str_100 to i64
  %r270 = call ptr @bs_list_push(ptr %r268, i64 %r269)
  store ptr %r270, ptr %r238
  %r271 = load ptr, ptr %r260
  %r272 = call i8 @bs_str_eq(ptr %r271, ptr @.str_4)
  %r273 = icmp ne i8 %r272, 0
  %r274 = xor i1 %r273, true
  store i64 0, ptr %r275
  br i1 %r274, label %if_t_55, label %if_e_56
if_t_55:
  %r276 = load ptr, ptr %r238
  %r277 = load ptr, ptr %r260
  call void @bs_inc_rc(ptr %r277)
  %r278 = ptrtoint ptr %r277 to i64
  %r279 = call ptr @bs_list_push(ptr %r276, i64 %r278)
  store ptr %r279, ptr %r238
  store i64 0, ptr %r275
  br label %if_x_57
if_e_56:
  br label %if_x_57
if_x_57:
  %r280 = load i64, ptr %r275
  %r281 = load ptr, ptr %r238
  %r282 = load ptr, ptr %r117
  call void @bs_inc_rc(ptr %r282)
  %r283 = ptrtoint ptr %r282 to i64
  %r284 = call ptr @bs_list_push(ptr %r281, i64 %r283)
  store ptr %r284, ptr %r238
  %r285 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_51)
  %r286 = ptrtoint ptr @.str_51 to i64
  %r287 = call ptr @bs_list_push(ptr %r285, i64 %r286)
  store ptr %r287, ptr %r238
  %r288 = load ptr, ptr %r238
  %r289 = load ptr, ptr %r232
  call void @bs_inc_rc(ptr %r289)
  %r290 = ptrtoint ptr %r289 to i64
  %r291 = call ptr @bs_list_push(ptr %r288, i64 %r290)
  store ptr %r291, ptr %r238
  %r292 = load i64, ptr %r239
  %r293 = add i64 %r292, 1
  store i64 %r293, ptr %r239
  %r294 = load ptr, ptr %r260
  call void @bs_dec_rc(ptr %r294)
  store i64 0, ptr %r245
  br label %if_x_48
if_e_47:
  br label %if_x_48
if_x_48:
  %r295 = load i64, ptr %r245
  %r296 = load ptr, ptr %r2
  %r297 = call ptr @bs_fn_core_llvm_policy_bs_emit_policy_ll(ptr %r296)
  store ptr %r297, ptr %r298
  %r299 = load ptr, ptr %r114
  %r300 = call ptr @bs_str_concat(ptr %r299, ptr @.str_38)
  %r301 = load ptr, ptr %r298
  %r302 = call ptr @bs_str_concat(ptr %r300, ptr %r301)
  %r303 = call ptr @bs_sha256(ptr %r302)
  %r304 = call ptr @bs_str_slice(ptr %r303, i64 0, i64 12)
  store ptr %r304, ptr %r305
  %r306 = load ptr, ptr %r93
  %r307 = call ptr @bs_str_concat(ptr %r306, ptr @.str_139)
  %r308 = load ptr, ptr %r305
  %r309 = call ptr @bs_str_concat(ptr %r307, ptr %r308)
  %r310 = call ptr @bs_str_concat(ptr %r309, ptr @.str_135)
  store ptr %r310, ptr %r311
  %r312 = load ptr, ptr %r311
  %r313 = call i8 @bs_fs_exists(ptr %r312)
  %r314 = icmp ne i8 %r313, 0
  %r316 = xor i1 %r314, true
  store i64 0, ptr %r317
  br i1 %r316, label %if_t_58, label %if_e_59
if_t_58:
  %r318 = load ptr, ptr %r90
  %r319 = call ptr @bs_str_concat(ptr %r318, ptr @.str_140)
  store ptr %r319, ptr %r320
  %r321 = load ptr, ptr %r320
  %r322 = load ptr, ptr %r298
  %r323 = call ptr @bs_fs_write(ptr %r321, ptr %r322)
  store ptr %r323, ptr %r324
  %r325 = load i64, ptr %r239
  %r326 = icmp sgt i64 %r325, 0
  store i64 0, ptr %r327
  br i1 %r326, label %if_t_61, label %if_e_62
if_t_61:
  %r328 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_141)
  %r329 = ptrtoint ptr @.str_141 to i64
  %r330 = call ptr @bs_list_push(ptr %r328, i64 %r329)
  store ptr %r330, ptr %r238
  store i64 0, ptr %r327
  br label %if_x_63
if_e_62:
  br label %if_x_63
if_x_63:
  %r331 = load i64, ptr %r327
  %r332 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_99)
  %r333 = ptrtoint ptr @.str_99 to i64
  %r334 = call ptr @bs_list_push(ptr %r332, i64 %r333)
  store ptr %r334, ptr %r238
  %r335 = load ptr, ptr %r238
  %r336 = load ptr, ptr %r114
  call void @bs_inc_rc(ptr %r336)
  %r337 = ptrtoint ptr %r336 to i64
  %r338 = call ptr @bs_list_push(ptr %r335, i64 %r337)
  store ptr %r338, ptr %r238
  %r339 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_100)
  %r340 = ptrtoint ptr @.str_100 to i64
  %r341 = call ptr @bs_list_push(ptr %r339, i64 %r340)
  store ptr %r341, ptr %r238
  %r342 = load ptr, ptr %r238
  %r343 = load ptr, ptr %r320
  call void @bs_inc_rc(ptr %r343)
  %r344 = ptrtoint ptr %r343 to i64
  %r345 = call ptr @bs_list_push(ptr %r342, i64 %r344)
  store ptr %r345, ptr %r238
  %r346 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_51)
  %r347 = ptrtoint ptr @.str_51 to i64
  %r348 = call ptr @bs_list_push(ptr %r346, i64 %r347)
  store ptr %r348, ptr %r238
  %r349 = load ptr, ptr %r238
  %r350 = load ptr, ptr %r311
  call void @bs_inc_rc(ptr %r350)
  %r351 = ptrtoint ptr %r350 to i64
  %r352 = call ptr @bs_list_push(ptr %r349, i64 %r351)
  store ptr %r352, ptr %r238
  %r353 = load i64, ptr %r239
  %r354 = add i64 %r353, 1
  store i64 %r354, ptr %r239
  %r355 = load ptr, ptr %r324
  call void @bs_dec_rc(ptr %r355)
  store i64 0, ptr %r317
  br label %if_x_60
if_e_59:
  br label %if_x_60
if_x_60:
  %r356 = load i64, ptr %r317
  %r357 = load ptr, ptr %r12
  %r358 = load ptr, ptr %r50
  %r359 = call ptr @bs_fn_boundaries_main_bs_compute_iface_hash(ptr %r357, ptr %r358)
  store ptr %r359, ptr %r360
  %r361 = call ptr @bs_list_alloc(i64 2)
  %r362 = getelementptr inbounds i8, ptr %r361, i64 24
  %r363 = load ptr, ptr %r362
  %r364 = load ptr, ptr %r232
  call void @bs_inc_rc(ptr %r364)
  %r365 = ptrtoint ptr %r364 to i64
  %r366 = getelementptr inbounds i64, ptr %r363, i64 0
  store i64 %r365, ptr %r366
  %r367 = load ptr, ptr %r311
  call void @bs_inc_rc(ptr %r367)
  %r368 = ptrtoint ptr %r367 to i64
  %r369 = getelementptr inbounds i64, ptr %r363, i64 1
  store i64 %r368, ptr %r369
  store ptr %r361, ptr %r370
  %r371 = load ptr, ptr %r1
  %r372 = call ptr @bs_fn_boundaries_main_bs_find_rt_bs_dir(ptr %r371)
  store ptr %r372, ptr %r373
  %r374 = load ptr, ptr %r373
  %r375 = call i8 @bs_str_eq(ptr %r374, ptr @.str_4)
  %r376 = icmp ne i8 %r375, 0
  %r377 = xor i1 %r376, true
  store i64 0, ptr %r378
  br i1 %r377, label %if_t_64, label %if_e_65
if_t_64:
  %r379 = call ptr @bs_env_get(ptr @.str_21)
  %r380 = getelementptr inbounds i8, ptr %r379, i64 16
  %r381 = load i64, ptr %r380
  %r382 = icmp eq i64 %r381, 0
  br i1 %r382, label %coal_fb_67, label %coal_ok_68
coal_fb_67:
  store ptr @.str_4, ptr %r383
  br label %coal_end_69
coal_ok_68:
  %r384 = getelementptr inbounds i8, ptr %r379, i64 24
  %r385 = load i64, ptr %r384
  %r386 = inttoptr i64 %r385 to ptr
  store ptr %r386, ptr %r383
  br label %coal_end_69
coal_end_69:
  %r387 = load ptr, ptr %r383
  %r388 = call i8 @bs_str_eq(ptr %r387, ptr @.str_4)
  %r389 = icmp ne i8 %r388, 0
  %r390 = xor i1 %r389, true
  store i1 %r390, ptr %r391
  %r392 = load ptr, ptr %r373
  %r393 = call ptr @bs_fs_list_dir(ptr %r392)
  %r394 = getelementptr inbounds i8, ptr %r393, i64 16
  %r395 = load i64, ptr %r394
  %r396 = icmp eq i64 %r395, 0
  br i1 %r396, label %coal_fb_70, label %coal_ok_71
coal_fb_70:
  %r398 = call ptr @bs_list_alloc(i64 0)
  store ptr %r398, ptr %r397
  br label %coal_end_72
coal_ok_71:
  %r399 = getelementptr inbounds i8, ptr %r393, i64 24
  %r400 = load i64, ptr %r399
  %r401 = inttoptr i64 %r400 to ptr
  store ptr %r401, ptr %r397
  br label %coal_end_72
coal_end_72:
  %r402 = load ptr, ptr %r397
  %r403 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r402)
  store ptr %r403, ptr %r404
  %r405 = load ptr, ptr %r404
  %r406 = getelementptr inbounds i8, ptr %r405, i64 12
  %r407 = load i32, ptr %r406
  %r408 = zext i32 %r407 to i64
  %r409 = getelementptr inbounds i8, ptr %r405, i64 24
  %r410 = load ptr, ptr %r409
  store i64 0, ptr %r411
  br label %f_c_73
f_c_73:
  %r413 = load i64, ptr %r411
  %r414 = icmp slt i64 %r413, %r408
  br i1 %r414, label %f_b_74, label %f_e_76
f_b_74:
  %r415 = getelementptr inbounds i64, ptr %r410, i64 %r413
  %r416 = load i64, ptr %r415
  %r417 = inttoptr i64 %r416 to ptr
  store ptr %r417, ptr %r412
  %r418 = load ptr, ptr %r412
  %r419 = load i1, ptr %r391
  %r420 = call i1 @bs_fn_boundaries_main_bs_rt_bs_matches_os(ptr %r418, i1 %r419)
  store i64 0, ptr %r421
  br i1 %r420, label %if_t_77, label %if_e_78
if_t_77:
  %r422 = load ptr, ptr %r373
  %r423 = load ptr, ptr %r412
  %r424 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r422, ptr %r423)
  %r425 = call ptr @bs_fs_read(ptr %r424)
  %r426 = getelementptr inbounds i8, ptr %r425, i64 16
  %r427 = load i64, ptr %r426
  %r428 = icmp eq i64 %r427, 0
  br i1 %r428, label %coal_fb_80, label %coal_ok_81
coal_fb_80:
  store ptr @.str_4, ptr %r429
  br label %coal_end_82
coal_ok_81:
  %r430 = getelementptr inbounds i8, ptr %r425, i64 24
  %r431 = load i64, ptr %r430
  %r432 = inttoptr i64 %r431 to ptr
  store ptr %r432, ptr %r429
  br label %coal_end_82
coal_end_82:
  %r433 = load ptr, ptr %r429
  store ptr %r433, ptr %r434
  call void @bs_inc_rc(ptr %r433)
  %r435 = load ptr, ptr %r434
  %r436 = call i8 @bs_str_eq(ptr %r435, ptr @.str_4)
  %r437 = icmp ne i8 %r436, 0
  %r438 = xor i1 %r437, true
  store i64 0, ptr %r439
  br i1 %r438, label %if_t_83, label %if_e_84
if_t_83:
  %r440 = load ptr, ptr %r412
  %r441 = load ptr, ptr %r412
  %r442 = getelementptr inbounds i8, ptr %r441, i64 12
  %r443 = load i32, ptr %r442
  %r444 = zext i32 %r443 to i64
  %r445 = sub i64 %r444, 3
  %r446 = call ptr @bs_str_slice(ptr %r440, i64 0, i64 %r445)
  store ptr %r446, ptr %r447
  %r448 = load ptr, ptr %r114
  %r449 = call ptr @bs_str_concat(ptr %r448, ptr @.str_38)
  %r450 = load ptr, ptr %r434
  %r451 = call ptr @bs_str_concat(ptr %r449, ptr %r450)
  %r452 = call ptr @bs_sha256(ptr %r451)
  %r453 = call ptr @bs_str_slice(ptr %r452, i64 0, i64 12)
  store ptr %r453, ptr %r454
  %r455 = load ptr, ptr %r226
  %r456 = call ptr @bs_str_concat(ptr %r455, ptr @.str_142)
  %r457 = load ptr, ptr %r447
  %r458 = call ptr @bs_str_concat(ptr %r456, ptr %r457)
  %r459 = call ptr @bs_str_concat(ptr %r458, ptr @.str_61)
  %r460 = load ptr, ptr %r454
  %r461 = call ptr @bs_str_concat(ptr %r459, ptr %r460)
  %r462 = call ptr @bs_str_concat(ptr %r461, ptr @.str_135)
  store ptr %r462, ptr %r463
  %r464 = load ptr, ptr %r463
  %r465 = call i8 @bs_fs_exists(ptr %r464)
  %r466 = icmp ne i8 %r465, 0
  %r468 = xor i1 %r466, true
  store i64 0, ptr %r469
  br i1 %r468, label %if_t_86, label %if_e_87
if_t_86:
  %r470 = load ptr, ptr %r412
  %r471 = call ptr @bs_str_concat(ptr @.str_143, ptr %r470)
  %r472 = load ptr, ptr %r434
  %r473 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r471, ptr %r472)
  store ptr %r473, ptr %r474
  %r475 = load ptr, ptr %r474
  %r476 = call ptr @bs_list_alloc(i64 1)
  %r477 = getelementptr inbounds i8, ptr %r476, i64 24
  %r478 = load ptr, ptr %r477
  %r479 = load ptr, ptr %r474
  call void @bs_inc_rc(ptr %r479)
  %r480 = ptrtoint ptr %r479 to i64
  %r481 = getelementptr inbounds i64, ptr %r478, i64 0
  store i64 %r480, ptr %r481
  %r482 = call ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr %r475, ptr @.str_4, ptr %r476)
  store ptr %r482, ptr %r483
  %r484 = load ptr, ptr %r90
  %r485 = call ptr @bs_str_concat(ptr %r484, ptr @.str_142)
  %r486 = load ptr, ptr %r447
  %r487 = call ptr @bs_str_concat(ptr %r485, ptr %r486)
  %r488 = call ptr @bs_str_concat(ptr %r487, ptr @.str_144)
  store ptr %r488, ptr %r489
  %r490 = load ptr, ptr %r489
  %r491 = load ptr, ptr %r483
  %r492 = call ptr @bs_fs_write(ptr %r490, ptr %r491)
  store ptr %r492, ptr %r493
  %r494 = load i64, ptr %r239
  %r495 = icmp sgt i64 %r494, 0
  store i64 0, ptr %r496
  br i1 %r495, label %if_t_89, label %if_e_90
if_t_89:
  %r497 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_141)
  %r498 = ptrtoint ptr @.str_141 to i64
  %r499 = call ptr @bs_list_push(ptr %r497, i64 %r498)
  store ptr %r499, ptr %r238
  store i64 0, ptr %r496
  br label %if_x_91
if_e_90:
  br label %if_x_91
if_x_91:
  %r500 = load i64, ptr %r496
  %r501 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_99)
  %r502 = ptrtoint ptr @.str_99 to i64
  %r503 = call ptr @bs_list_push(ptr %r501, i64 %r502)
  store ptr %r503, ptr %r238
  %r504 = load ptr, ptr %r238
  %r505 = load ptr, ptr %r114
  call void @bs_inc_rc(ptr %r505)
  %r506 = ptrtoint ptr %r505 to i64
  %r507 = call ptr @bs_list_push(ptr %r504, i64 %r506)
  store ptr %r507, ptr %r238
  %r508 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_100)
  %r509 = ptrtoint ptr @.str_100 to i64
  %r510 = call ptr @bs_list_push(ptr %r508, i64 %r509)
  store ptr %r510, ptr %r238
  %r511 = load ptr, ptr %r238
  %r512 = load ptr, ptr %r489
  call void @bs_inc_rc(ptr %r512)
  %r513 = ptrtoint ptr %r512 to i64
  %r514 = call ptr @bs_list_push(ptr %r511, i64 %r513)
  store ptr %r514, ptr %r238
  %r515 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_51)
  %r516 = ptrtoint ptr @.str_51 to i64
  %r517 = call ptr @bs_list_push(ptr %r515, i64 %r516)
  store ptr %r517, ptr %r238
  %r518 = load ptr, ptr %r238
  %r519 = load ptr, ptr %r463
  call void @bs_inc_rc(ptr %r519)
  %r520 = ptrtoint ptr %r519 to i64
  %r521 = call ptr @bs_list_push(ptr %r518, i64 %r520)
  store ptr %r521, ptr %r238
  %r522 = load i64, ptr %r239
  %r523 = add i64 %r522, 1
  store i64 %r523, ptr %r239
  %r524 = load ptr, ptr %r493
  call void @bs_dec_rc(ptr %r524)
  %r525 = load ptr, ptr %r483
  call void @bs_dec_rc(ptr %r525)
  %r526 = load ptr, ptr %r474
  call void @bs_dec_rc(ptr %r526)
  store i64 0, ptr %r469
  br label %if_x_88
if_e_87:
  br label %if_x_88
if_x_88:
  %r527 = load i64, ptr %r469
  %r528 = load ptr, ptr %r370
  %r529 = load ptr, ptr %r463
  call void @bs_inc_rc(ptr %r529)
  %r530 = ptrtoint ptr %r529 to i64
  %r531 = call ptr @bs_list_push(ptr %r528, i64 %r530)
  store ptr %r531, ptr %r370
  %r532 = load ptr, ptr %r454
  call void @bs_dec_rc(ptr %r532)
  %r533 = load ptr, ptr %r447
  call void @bs_dec_rc(ptr %r533)
  store i64 0, ptr %r439
  br label %if_x_85
if_e_84:
  br label %if_x_85
if_x_85:
  %r534 = load i64, ptr %r439
  %r535 = load ptr, ptr %r434
  call void @bs_dec_rc(ptr %r535)
  store i64 %r534, ptr %r421
  br label %if_x_79
if_e_78:
  br label %if_x_79
if_x_79:
  %r536 = load i64, ptr %r421
  br label %f_s_75
f_s_75:
  %r537 = add i64 %r413, 1
  store i64 %r537, ptr %r411
  br label %f_c_73
f_e_76:
  %r538 = load ptr, ptr %r404
  call void @bs_dec_rc(ptr %r538)
  store i64 0, ptr %r378
  br label %if_x_66
if_e_65:
  br label %if_x_66
if_x_66:
  %r539 = load i64, ptr %r378
  store i64 0, ptr %r540
  store i64 0, ptr %r541
  %r542 = load ptr, ptr %r12
  %r543 = getelementptr inbounds i8, ptr %r542, i64 12
  %r544 = load i32, ptr %r543
  %r545 = zext i32 %r544 to i64
  %r546 = getelementptr inbounds i8, ptr %r542, i64 24
  %r547 = load ptr, ptr %r546
  store i64 0, ptr %r548
  br label %f_c_92
f_c_92:
  %r550 = load i64, ptr %r548
  %r551 = icmp slt i64 %r550, %r545
  br i1 %r551, label %f_b_93, label %f_e_95
f_b_93:
  %r552 = getelementptr inbounds i64, ptr %r547, i64 %r550
  %r553 = load i64, ptr %r552
  %r554 = inttoptr i64 %r553 to ptr
  store ptr %r554, ptr %r549
  %r556 = load ptr, ptr %r549
  %r557 = getelementptr inbounds i8, ptr %r556, i64 80
  %r558 = load ptr, ptr %r557
  %r559 = getelementptr inbounds i8, ptr %r558, i64 12
  %r560 = load i32, ptr %r559
  %r561 = zext i32 %r560 to i64
  %r562 = icmp eq i64 %r561, 0
  store i1 %r562, ptr %r555
  br i1 %r562, label %sc_rhs_96, label %sc_end_97
sc_rhs_96:
  %r563 = load ptr, ptr %r549
  %r564 = getelementptr inbounds i8, ptr %r563, i64 72
  %r565 = load ptr, ptr %r564
  %r566 = getelementptr inbounds i8, ptr %r565, i64 12
  %r567 = load i32, ptr %r566
  %r568 = zext i32 %r567 to i64
  %r569 = icmp eq i64 %r568, 0
  store i1 %r569, ptr %r555
  br label %sc_end_97
sc_end_97:
  %r570 = load i1, ptr %r555
  store i64 0, ptr %r571
  br i1 %r570, label %if_t_98, label %if_e_99
if_t_98:
  br label %f_s_94
if_e_99:
  br label %if_x_100
if_x_100:
  %r572 = load i64, ptr %r571
  %r573 = load ptr, ptr %r549
  %r574 = getelementptr inbounds i8, ptr %r573, i64 16
  %r575 = load ptr, ptr %r574
  %r576 = call ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr %r575)
  store ptr %r576, ptr %r577
  %r578 = load ptr, ptr %r114
  %r579 = call ptr @bs_str_concat(ptr %r578, ptr @.str_38)
  %r580 = load ptr, ptr %r549
  %r581 = getelementptr inbounds i8, ptr %r580, i64 96
  %r582 = load ptr, ptr %r581
  %r583 = call ptr @bs_str_concat(ptr %r579, ptr %r582)
  %r584 = call ptr @bs_str_concat(ptr %r583, ptr @.str_38)
  %r585 = load ptr, ptr %r360
  %r586 = call ptr @bs_str_concat(ptr %r584, ptr %r585)
  %r587 = call ptr @bs_sha256(ptr %r586)
  %r588 = call ptr @bs_str_slice(ptr %r587, i64 0, i64 12)
  store ptr %r588, ptr %r589
  %r590 = load ptr, ptr %r93
  %r591 = call ptr @bs_str_concat(ptr %r590, ptr @.str_2)
  %r592 = load ptr, ptr %r577
  %r593 = call ptr @bs_str_concat(ptr %r591, ptr %r592)
  %r594 = call ptr @bs_str_concat(ptr %r593, ptr @.str_61)
  %r595 = load ptr, ptr %r589
  %r596 = call ptr @bs_str_concat(ptr %r594, ptr %r595)
  %r597 = call ptr @bs_str_concat(ptr %r596, ptr @.str_135)
  store ptr %r597, ptr %r598
  %r599 = load ptr, ptr %r598
  %r600 = call i8 @bs_fs_exists(ptr %r599)
  %r601 = icmp ne i8 %r600, 0
  store i64 0, ptr %r602
  br i1 %r601, label %if_t_101, label %if_e_102
if_t_101:
  %r603 = load i64, ptr %r541
  %r604 = add i64 %r603, 1
  store i64 %r604, ptr %r541
  store i64 0, ptr %r602
  br label %if_x_103
if_e_102:
  %r605 = load ptr, ptr %r90
  %r606 = call ptr @bs_str_concat(ptr %r605, ptr @.str_2)
  %r607 = load ptr, ptr %r577
  %r608 = call ptr @bs_str_concat(ptr %r606, ptr %r607)
  %r609 = call ptr @bs_str_concat(ptr %r608, ptr @.str_144)
  store ptr %r609, ptr %r610
  call void @bs_arena_begin()
  %r611 = load ptr, ptr %r549
  %r612 = load ptr, ptr %r50
  %r613 = load ptr, ptr %r12
  %r614 = load ptr, ptr %r610
  %r615 = call i64 @bs_fn_boundaries_main_bs_emit_and_write_ll(ptr %r611, ptr %r612, ptr %r613, ptr %r614)
  call void @bs_arena_end()
  %r616 = load i64, ptr %r239
  %r617 = icmp sgt i64 %r616, 0
  store i64 0, ptr %r618
  br i1 %r617, label %if_t_104, label %if_e_105
if_t_104:
  %r619 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_141)
  %r620 = ptrtoint ptr @.str_141 to i64
  %r621 = call ptr @bs_list_push(ptr %r619, i64 %r620)
  store ptr %r621, ptr %r238
  store i64 0, ptr %r618
  br label %if_x_106
if_e_105:
  br label %if_x_106
if_x_106:
  %r622 = load i64, ptr %r618
  %r623 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_99)
  %r624 = ptrtoint ptr @.str_99 to i64
  %r625 = call ptr @bs_list_push(ptr %r623, i64 %r624)
  store ptr %r625, ptr %r238
  %r626 = load ptr, ptr %r238
  %r627 = load ptr, ptr %r114
  call void @bs_inc_rc(ptr %r627)
  %r628 = ptrtoint ptr %r627 to i64
  %r629 = call ptr @bs_list_push(ptr %r626, i64 %r628)
  store ptr %r629, ptr %r238
  %r630 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_100)
  %r631 = ptrtoint ptr @.str_100 to i64
  %r632 = call ptr @bs_list_push(ptr %r630, i64 %r631)
  store ptr %r632, ptr %r238
  %r633 = load ptr, ptr %r238
  %r634 = load ptr, ptr %r610
  call void @bs_inc_rc(ptr %r634)
  %r635 = ptrtoint ptr %r634 to i64
  %r636 = call ptr @bs_list_push(ptr %r633, i64 %r635)
  store ptr %r636, ptr %r238
  %r637 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_51)
  %r638 = ptrtoint ptr @.str_51 to i64
  %r639 = call ptr @bs_list_push(ptr %r637, i64 %r638)
  store ptr %r639, ptr %r238
  %r640 = load ptr, ptr %r238
  %r641 = load ptr, ptr %r598
  call void @bs_inc_rc(ptr %r641)
  %r642 = ptrtoint ptr %r641 to i64
  %r643 = call ptr @bs_list_push(ptr %r640, i64 %r642)
  store ptr %r643, ptr %r238
  %r644 = load i64, ptr %r239
  %r645 = add i64 %r644, 1
  store i64 %r645, ptr %r239
  %r646 = load i64, ptr %r540
  %r647 = add i64 %r646, 1
  store i64 %r647, ptr %r540
  store i64 0, ptr %r602
  br label %if_x_103
if_x_103:
  %r648 = load i64, ptr %r602
  %r649 = load ptr, ptr %r370
  %r650 = load ptr, ptr %r598
  call void @bs_inc_rc(ptr %r650)
  %r651 = ptrtoint ptr %r650 to i64
  %r652 = call ptr @bs_list_push(ptr %r649, i64 %r651)
  store ptr %r652, ptr %r370
  %r653 = load ptr, ptr %r589
  call void @bs_dec_rc(ptr %r653)
  %r654 = load ptr, ptr %r577
  call void @bs_dec_rc(ptr %r654)
  br label %f_s_94
f_s_94:
  %r655 = add i64 %r550, 1
  store i64 %r655, ptr %r548
  br label %f_c_92
f_e_95:
  %r656 = load i64, ptr %r239
  %r657 = icmp sgt i64 %r656, 0
  store i64 0, ptr %r658
  br i1 %r657, label %if_t_107, label %if_e_108
if_t_107:
  %r659 = load ptr, ptr %r107
  %r660 = load ptr, ptr %r238
  %r661 = call ptr @bs_proc_exec(ptr %r659, ptr %r660)
  store i64 0, ptr %r662
  %r663 = getelementptr inbounds i8, ptr %r661, i64 16
  %r664 = load i64, ptr %r663
  %r665 = icmp eq i64 %r664, 1
  br i1 %r665, label %m_arm_111, label %m_next_112
m_arm_111:
  %r666 = getelementptr inbounds i8, ptr %r661, i64 24
  %r667 = load i64, ptr %r666
  %r669 = inttoptr i64 %r667 to ptr
  store ptr %r669, ptr %r668
  store i64 0, ptr %r670
  br i1 true, label %if_t_113, label %if_e_114
if_t_113:
  store i64 0, ptr %r670
  br label %if_x_115
if_e_114:
  br label %if_x_115
if_x_115:
  %r671 = load i64, ptr %r670
  store i64 %r671, ptr %r662
  br label %m_end_110
m_next_112:
  %r672 = getelementptr inbounds i8, ptr %r661, i64 16
  %r673 = load i64, ptr %r672
  %r674 = icmp eq i64 %r673, 0
  br i1 %r674, label %m_arm_116, label %m_next_117
m_arm_116:
  %r675 = getelementptr inbounds i8, ptr %r661, i64 24
  %r676 = load i64, ptr %r675
  %r678 = inttoptr i64 %r676 to ptr
  store ptr %r678, ptr %r677
  store i64 0, ptr %r679
  br i1 true, label %if_t_118, label %if_e_119
if_t_118:
  %r680 = load ptr, ptr %r677
  %r681 = call ptr @bs_str_concat(ptr @.str_145, ptr %r680)
  call void @bs_cli_print(ptr %r681)
  %r682 = load ptr, ptr %r373
  call void @bs_dec_rc(ptr %r682)
  %r683 = load ptr, ptr %r370
  call void @bs_dec_rc(ptr %r683)
  %r684 = load ptr, ptr %r360
  call void @bs_dec_rc(ptr %r684)
  %r685 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r685)
  %r686 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r686)
  %r687 = load ptr, ptr %r238
  call void @bs_dec_rc(ptr %r687)
  %r688 = load ptr, ptr %r226
  call void @bs_dec_rc(ptr %r688)
  %r689 = load ptr, ptr %r197
  call void @bs_dec_rc(ptr %r689)
  %r690 = load ptr, ptr %r178
  call void @bs_dec_rc(ptr %r690)
  %r691 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r691)
  %r692 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r692)
  %r693 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r693)
  %r694 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r694)
  %r695 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r695)
  %r696 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r696)
  %r697 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r697)
  %r698 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r698)
  %r699 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r699)
  %r700 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r700)
  %r701 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r701)
  %r702 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r702)
  %r703 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r703)
  %r704 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r704)
  %r705 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r705)
  ret i64 1
if_e_119:
  br label %if_x_120
if_x_120:
  %r706 = load i64, ptr %r679
  store i64 %r706, ptr %r662
  br label %m_end_110
m_next_117:
  br label %m_end_110
m_end_110:
  %r707 = load i64, ptr %r662
  store i64 %r707, ptr %r658
  br label %if_x_109
if_e_108:
  br label %if_x_109
if_x_109:
  %r708 = load i64, ptr %r658
  %r709 = load ptr, ptr %r370
  %r710 = call ptr @bs_list_join(ptr %r709, ptr @.str_109)
  store ptr %r710, ptr %r711
  %r712 = load ptr, ptr %r4
  %r713 = call ptr @bs_str_concat(ptr %r712, ptr @.str_38)
  %r714 = load ptr, ptr %r156
  %r715 = call ptr @bs_str_concat(ptr %r713, ptr %r714)
  %r716 = call ptr @bs_str_concat(ptr %r715, ptr @.str_38)
  %r717 = load ptr, ptr %r114
  %r718 = call ptr @bs_str_concat(ptr %r716, ptr %r717)
  %r719 = call ptr @bs_str_concat(ptr %r718, ptr @.str_38)
  %r720 = load ptr, ptr %r711
  %r721 = call ptr @bs_str_concat(ptr %r719, ptr %r720)
  %r722 = call ptr @bs_sha256(ptr %r721)
  %r723 = call ptr @bs_str_slice(ptr %r722, i64 0, i64 16)
  store ptr %r723, ptr %r724
  %r725 = load ptr, ptr %r90
  %r726 = call ptr @bs_str_concat(ptr %r725, ptr @.str_146)
  store ptr %r726, ptr %r727
  %r730 = load i64, ptr %r540
  %r731 = icmp eq i64 %r730, 0
  store i1 %r731, ptr %r729
  br i1 %r731, label %sc_rhs_121, label %sc_end_122
sc_rhs_121:
  %r732 = load ptr, ptr %r4
  %r733 = call i8 @bs_fs_exists(ptr %r732)
  %r734 = icmp ne i8 %r733, 0
  store i1 %r734, ptr %r729
  br label %sc_end_122
sc_end_122:
  %r735 = load i1, ptr %r729
  store i1 %r735, ptr %r728
  br i1 %r735, label %sc_rhs_123, label %sc_end_124
sc_rhs_123:
  %r736 = load ptr, ptr %r727
  %r737 = call ptr @bs_fs_read(ptr %r736)
  %r738 = getelementptr inbounds i8, ptr %r737, i64 16
  %r739 = load i64, ptr %r738
  %r740 = icmp eq i64 %r739, 0
  br i1 %r740, label %coal_fb_125, label %coal_ok_126
coal_fb_125:
  store ptr @.str_4, ptr %r741
  br label %coal_end_127
coal_ok_126:
  %r742 = getelementptr inbounds i8, ptr %r737, i64 24
  %r743 = load i64, ptr %r742
  %r744 = inttoptr i64 %r743 to ptr
  store ptr %r744, ptr %r741
  br label %coal_end_127
coal_end_127:
  %r745 = load ptr, ptr %r741
  %r746 = load ptr, ptr %r724
  %r747 = call i8 @bs_str_eq(ptr %r745, ptr %r746)
  %r748 = icmp ne i8 %r747, 0
  store i1 %r748, ptr %r728
  br label %sc_end_124
sc_end_124:
  %r749 = load i1, ptr %r728
  store i64 0, ptr %r750
  br i1 %r749, label %if_t_128, label %if_e_129
if_t_128:
  %r751 = load ptr, ptr %r9
  %r752 = call i8 @bs_str_eq(ptr %r751, ptr @.str_4)
  %r753 = icmp ne i8 %r752, 0
  store i64 0, ptr %r754
  br i1 %r753, label %if_t_131, label %if_e_132
if_t_131:
  %r755 = load i1, ptr %r8
  store i64 0, ptr %r756
  br i1 %r755, label %if_t_134, label %if_e_135
if_t_134:
  %r757 = load ptr, ptr %r4
  %r758 = call ptr @bs_str_concat(ptr @.str_123, ptr %r757)
  %r759 = call ptr @bs_str_concat(ptr %r758, ptr @.str_147)
  %r760 = load i64, ptr %r541
  %r761 = call ptr @bs_int_to_str(i64 %r760)
  %r762 = call ptr @bs_str_concat(ptr %r759, ptr %r761)
  %r763 = call ptr @bs_str_concat(ptr %r762, ptr @.str_148)
  call void @bs_cli_print(ptr %r763)
  store i64 0, ptr %r756
  br label %if_x_136
if_e_135:
  %r764 = load ptr, ptr %r4
  %r765 = call ptr @bs_str_concat(ptr @.str_125, ptr %r764)
  %r766 = call ptr @bs_str_concat(ptr %r765, ptr @.str_149)
  %r767 = load i64, ptr %r541
  %r768 = call ptr @bs_int_to_str(i64 %r767)
  %r769 = call ptr @bs_str_concat(ptr %r766, ptr %r768)
  %r770 = call ptr @bs_str_concat(ptr %r769, ptr @.str_150)
  %r771 = load ptr, ptr %r114
  %r772 = call ptr @bs_str_concat(ptr %r770, ptr %r771)
  %r773 = call ptr @bs_str_concat(ptr %r772, ptr @.str_127)
  call void @bs_cli_print(ptr %r773)
  store i64 0, ptr %r756
  br label %if_x_136
if_x_136:
  %r774 = load i64, ptr %r756
  store i64 %r774, ptr %r754
  br label %if_x_133
if_e_132:
  br label %if_x_133
if_x_133:
  %r775 = load i64, ptr %r754
  %r776 = load ptr, ptr %r724
  call void @bs_dec_rc(ptr %r776)
  %r777 = load ptr, ptr %r711
  call void @bs_dec_rc(ptr %r777)
  %r778 = load ptr, ptr %r373
  call void @bs_dec_rc(ptr %r778)
  %r779 = load ptr, ptr %r370
  call void @bs_dec_rc(ptr %r779)
  %r780 = load ptr, ptr %r360
  call void @bs_dec_rc(ptr %r780)
  %r781 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r781)
  %r782 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r782)
  %r783 = load ptr, ptr %r238
  call void @bs_dec_rc(ptr %r783)
  %r784 = load ptr, ptr %r226
  call void @bs_dec_rc(ptr %r784)
  %r785 = load ptr, ptr %r197
  call void @bs_dec_rc(ptr %r785)
  %r786 = load ptr, ptr %r178
  call void @bs_dec_rc(ptr %r786)
  %r787 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r787)
  %r788 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r788)
  %r789 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r789)
  %r790 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r790)
  %r791 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r791)
  %r792 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r792)
  %r793 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r793)
  %r794 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r794)
  %r795 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r795)
  %r796 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r796)
  %r797 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r797)
  %r798 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r798)
  %r799 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r799)
  %r800 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r800)
  %r801 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r801)
  ret i64 0
if_e_129:
  br label %if_x_130
if_x_130:
  %r802 = load i64, ptr %r750
  %r803 = call ptr @bs_env_get(ptr @.str_21)
  %r804 = getelementptr inbounds i8, ptr %r803, i64 16
  %r805 = load i64, ptr %r804
  %r806 = icmp eq i64 %r805, 0
  br i1 %r806, label %coal_fb_137, label %coal_ok_138
coal_fb_137:
  store ptr @.str_4, ptr %r807
  br label %coal_end_139
coal_ok_138:
  %r808 = getelementptr inbounds i8, ptr %r803, i64 24
  %r809 = load i64, ptr %r808
  %r810 = inttoptr i64 %r809 to ptr
  store ptr %r810, ptr %r807
  br label %coal_end_139
coal_end_139:
  %r811 = load ptr, ptr %r807
  %r812 = call i8 @bs_str_eq(ptr %r811, ptr @.str_4)
  %r813 = icmp ne i8 %r812, 0
  %r814 = xor i1 %r813, true
  store i1 %r814, ptr %r815
  %r816 = call ptr @bs_list_alloc(i64 0)
  store ptr %r816, ptr %r817
  %r819 = load i1, ptr %r815
  store i1 %r819, ptr %r818
  br i1 %r819, label %sc_rhs_140, label %sc_end_141
sc_rhs_140:
  %r820 = call i8 @bs_fs_exists(ptr @.str_16)
  %r821 = icmp ne i8 %r820, 0
  store i1 %r821, ptr %r818
  br label %sc_end_141
sc_end_141:
  %r822 = load i1, ptr %r818
  store i64 0, ptr %r823
  br i1 %r822, label %if_t_142, label %if_e_143
if_t_142:
  %r824 = load ptr, ptr %r817
  call void @bs_inc_rc(ptr @.str_151)
  %r825 = ptrtoint ptr @.str_151 to i64
  %r826 = call ptr @bs_list_push(ptr %r824, i64 %r825)
  store ptr %r826, ptr %r817
  store i64 0, ptr %r823
  br label %if_x_144
if_e_143:
  %r828 = load i1, ptr %r815
  %r830 = xor i1 %r828, true
  store i1 %r830, ptr %r827
  br i1 %r830, label %sc_rhs_145, label %sc_end_146
sc_rhs_145:
  %r831 = call i8 @bs_fs_exists(ptr @.str_152)
  %r832 = icmp ne i8 %r831, 0
  store i1 %r832, ptr %r827
  br label %sc_end_146
sc_end_146:
  %r833 = load i1, ptr %r827
  store i64 0, ptr %r834
  br i1 %r833, label %if_t_147, label %if_e_148
if_t_147:
  %r835 = load ptr, ptr %r817
  call void @bs_inc_rc(ptr @.str_151)
  %r836 = ptrtoint ptr @.str_151 to i64
  %r837 = call ptr @bs_list_push(ptr %r835, i64 %r836)
  store ptr %r837, ptr %r817
  store i64 0, ptr %r834
  br label %if_x_149
if_e_148:
  br label %if_x_149
if_x_149:
  %r838 = load i64, ptr %r834
  store i64 %r838, ptr %r823
  br label %if_x_144
if_x_144:
  %r839 = load i64, ptr %r823
  %r840 = load i1, ptr %r7
  store i64 0, ptr %r841
  br i1 %r840, label %if_t_150, label %if_e_151
if_t_150:
  %r842 = load ptr, ptr %r817
  call void @bs_inc_rc(ptr @.str_153)
  %r843 = ptrtoint ptr @.str_153 to i64
  %r844 = call ptr @bs_list_push(ptr %r842, i64 %r843)
  store ptr %r844, ptr %r817
  store i64 0, ptr %r841
  br label %if_x_152
if_e_151:
  br label %if_x_152
if_x_152:
  %r845 = load i64, ptr %r841
  %r846 = load ptr, ptr %r370
  %r847 = getelementptr inbounds i8, ptr %r846, i64 12
  %r848 = load i32, ptr %r847
  %r849 = zext i32 %r848 to i64
  %r850 = getelementptr inbounds i8, ptr %r846, i64 24
  %r851 = load ptr, ptr %r850
  store i64 0, ptr %r852
  br label %f_c_153
f_c_153:
  %r854 = load i64, ptr %r852
  %r855 = icmp slt i64 %r854, %r849
  br i1 %r855, label %f_b_154, label %f_e_156
f_b_154:
  %r856 = getelementptr inbounds i64, ptr %r851, i64 %r854
  %r857 = load i64, ptr %r856
  %r858 = inttoptr i64 %r857 to ptr
  store ptr %r858, ptr %r853
  %r859 = load ptr, ptr %r817
  %r860 = load ptr, ptr %r853
  call void @bs_inc_rc(ptr %r860)
  %r861 = ptrtoint ptr %r860 to i64
  %r862 = call ptr @bs_list_push(ptr %r859, i64 %r861)
  store ptr %r862, ptr %r817
  br label %f_s_155
f_s_155:
  %r863 = add i64 %r854, 1
  store i64 %r863, ptr %r852
  br label %f_c_153
f_e_156:
  %r864 = load ptr, ptr %r817
  call void @bs_inc_rc(ptr @.str_51)
  %r865 = ptrtoint ptr @.str_51 to i64
  %r866 = call ptr @bs_list_push(ptr %r864, i64 %r865)
  store ptr %r866, ptr %r817
  %r867 = load ptr, ptr %r817
  %r868 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r868)
  %r869 = ptrtoint ptr %r868 to i64
  %r870 = call ptr @bs_list_push(ptr %r867, i64 %r869)
  store ptr %r870, ptr %r817
  %r871 = load i1, ptr %r815
  store i64 0, ptr %r872
  br i1 %r871, label %if_t_157, label %if_e_158
if_t_157:
  %r873 = load ptr, ptr %r2
  %r874 = getelementptr inbounds i8, ptr %r873, i64 96
  %r875 = load ptr, ptr %r874
  %r876 = getelementptr inbounds i8, ptr %r875, i64 12
  %r877 = load i32, ptr %r876
  %r878 = zext i32 %r877 to i64
  %r879 = icmp sgt i64 %r878, 0
  store i64 0, ptr %r880
  br i1 %r879, label %if_t_160, label %if_e_161
if_t_160:
  %r881 = load ptr, ptr %r817
  call void @bs_inc_rc(ptr @.str_154)
  %r882 = ptrtoint ptr @.str_154 to i64
  %r883 = call ptr @bs_list_push(ptr %r881, i64 %r882)
  store ptr %r883, ptr %r817
  store i64 0, ptr %r880
  br label %if_x_162
if_e_161:
  br label %if_x_162
if_x_162:
  %r884 = load i64, ptr %r880
  %r885 = load ptr, ptr %r2
  %r886 = getelementptr inbounds i8, ptr %r885, i64 56
  %r887 = load i1, ptr %r886
  store i64 0, ptr %r888
  br i1 %r887, label %if_t_163, label %if_e_164
if_t_163:
  %r889 = load ptr, ptr %r817
  call void @bs_inc_rc(ptr @.str_155)
  %r890 = ptrtoint ptr @.str_155 to i64
  %r891 = call ptr @bs_list_push(ptr %r889, i64 %r890)
  store ptr %r891, ptr %r817
  store i64 0, ptr %r888
  br label %if_x_165
if_e_164:
  br label %if_x_165
if_x_165:
  %r892 = load i64, ptr %r888
  store i64 %r892, ptr %r872
  br label %if_x_159
if_e_158:
  %r893 = load ptr, ptr %r817
  call void @bs_inc_rc(ptr @.str_156)
  %r894 = ptrtoint ptr @.str_156 to i64
  %r895 = call ptr @bs_list_push(ptr %r893, i64 %r894)
  store ptr %r895, ptr %r817
  %r896 = load ptr, ptr %r817
  call void @bs_inc_rc(ptr @.str_157)
  %r897 = ptrtoint ptr @.str_157 to i64
  %r898 = call ptr @bs_list_push(ptr %r896, i64 %r897)
  store ptr %r898, ptr %r817
  store i64 0, ptr %r872
  br label %if_x_159
if_x_159:
  %r899 = load i64, ptr %r872
  %r900 = load ptr, ptr %r107
  %r901 = load ptr, ptr %r817
  %r902 = call ptr @bs_proc_exec(ptr %r900, ptr %r901)
  store i64 0, ptr %r903
  %r904 = getelementptr inbounds i8, ptr %r902, i64 16
  %r905 = load i64, ptr %r904
  %r906 = icmp eq i64 %r905, 1
  br i1 %r906, label %m_arm_167, label %m_next_168
m_arm_167:
  %r907 = getelementptr inbounds i8, ptr %r902, i64 24
  %r908 = load i64, ptr %r907
  %r910 = inttoptr i64 %r908 to ptr
  store ptr %r910, ptr %r909
  store i64 0, ptr %r911
  br i1 true, label %if_t_169, label %if_e_170
if_t_169:
  %r912 = load ptr, ptr %r727
  %r913 = load ptr, ptr %r724
  %r914 = call ptr @bs_fs_write(ptr %r912, ptr %r913)
  store ptr %r914, ptr %r915
  %r916 = load i1, ptr %r7
  store i64 0, ptr %r917
  br i1 %r916, label %if_t_172, label %if_e_173
if_t_172:
  %r918 = call ptr @bs_list_alloc(i64 4)
  %r919 = getelementptr inbounds i8, ptr %r918, i64 24
  %r920 = load ptr, ptr %r919
  call void @bs_inc_rc(ptr @.str_158)
  %r921 = ptrtoint ptr @.str_158 to i64
  %r922 = getelementptr inbounds i64, ptr %r920, i64 0
  store i64 %r921, ptr %r922
  call void @bs_inc_rc(ptr @.str_159)
  %r923 = ptrtoint ptr @.str_159 to i64
  %r924 = getelementptr inbounds i64, ptr %r920, i64 1
  store i64 %r923, ptr %r924
  call void @bs_inc_rc(ptr @.str_160)
  %r925 = ptrtoint ptr @.str_160 to i64
  %r926 = getelementptr inbounds i64, ptr %r920, i64 2
  store i64 %r925, ptr %r926
  call void @bs_inc_rc(ptr @.str_4)
  %r927 = ptrtoint ptr @.str_4 to i64
  %r928 = getelementptr inbounds i64, ptr %r920, i64 3
  store i64 %r927, ptr %r928
  store ptr %r918, ptr %r929
  %r930 = load ptr, ptr %r12
  %r931 = getelementptr inbounds i8, ptr %r930, i64 12
  %r932 = load i32, ptr %r931
  %r933 = zext i32 %r932 to i64
  %r934 = getelementptr inbounds i8, ptr %r930, i64 24
  %r935 = load ptr, ptr %r934
  store i64 0, ptr %r936
  br label %f_c_175
f_c_175:
  %r938 = load i64, ptr %r936
  %r939 = icmp slt i64 %r938, %r933
  br i1 %r939, label %f_b_176, label %f_e_178
f_b_176:
  %r940 = getelementptr inbounds i64, ptr %r935, i64 %r938
  %r941 = load i64, ptr %r940
  %r942 = inttoptr i64 %r941 to ptr
  store ptr %r942, ptr %r937
  %r943 = load ptr, ptr %r937
  %r944 = getelementptr inbounds i8, ptr %r943, i64 16
  %r945 = load ptr, ptr %r944
  %r946 = call ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr %r945)
  store ptr %r946, ptr %r947
  %r948 = load ptr, ptr %r937
  %r949 = getelementptr inbounds i8, ptr %r948, i64 80
  %r950 = load ptr, ptr %r949
  %r951 = getelementptr inbounds i8, ptr %r950, i64 12
  %r952 = load i32, ptr %r951
  %r953 = zext i32 %r952 to i64
  %r954 = getelementptr inbounds i8, ptr %r950, i64 24
  %r955 = load ptr, ptr %r954
  store i64 0, ptr %r956
  br label %f_c_179
f_c_179:
  %r958 = load i64, ptr %r956
  %r959 = icmp slt i64 %r958, %r953
  br i1 %r959, label %f_b_180, label %f_e_182
f_b_180:
  %r960 = getelementptr inbounds i64, ptr %r955, i64 %r958
  %r961 = load i64, ptr %r960
  %r962 = inttoptr i64 %r961 to ptr
  store ptr %r962, ptr %r957
  %r964 = load ptr, ptr %r957
  %r965 = getelementptr inbounds i8, ptr %r964, i64 16
  %r966 = load i1, ptr %r965
  store i1 %r966, ptr %r963
  br i1 %r966, label %sc_rhs_183, label %sc_end_184
sc_rhs_183:
  %r967 = load ptr, ptr %r957
  %r968 = getelementptr inbounds i8, ptr %r967, i64 32
  %r969 = load ptr, ptr %r968
  %r970 = call i8 @bs_str_eq(ptr %r969, ptr @.str_161)
  %r971 = icmp ne i8 %r970, 0
  %r972 = xor i1 %r971, true
  store i1 %r972, ptr %r963
  br label %sc_end_184
sc_end_184:
  %r973 = load i1, ptr %r963
  store i64 0, ptr %r974
  br i1 %r973, label %if_t_185, label %if_e_186
if_t_185:
  %r975 = load ptr, ptr %r957
  %r976 = getelementptr inbounds i8, ptr %r975, i64 56
  %r977 = load ptr, ptr %r976
  %r978 = call i8 @bs_str_eq(ptr %r977, ptr @.str_162)
  %r979 = icmp ne i8 %r978, 0
  store i64 0, ptr %r980
  br i1 %r979, label %if_t_188, label %if_e_189
if_t_188:
  %r981 = ptrtoint ptr @.str_163 to i64
  store i64 %r981, ptr %r980
  br label %if_x_190
if_e_189:
  %r982 = load ptr, ptr %r957
  %r983 = getelementptr inbounds i8, ptr %r982, i64 56
  %r984 = load ptr, ptr %r983
  %r985 = call i8 @bs_str_eq(ptr %r984, ptr @.str_164)
  %r986 = icmp ne i8 %r985, 0
  store i64 0, ptr %r987
  br i1 %r986, label %if_t_191, label %if_e_192
if_t_191:
  %r988 = ptrtoint ptr @.str_165 to i64
  store i64 %r988, ptr %r987
  br label %if_x_193
if_e_192:
  %r989 = load ptr, ptr %r957
  %r990 = getelementptr inbounds i8, ptr %r989, i64 56
  %r991 = load ptr, ptr %r990
  %r992 = call i8 @bs_str_eq(ptr %r991, ptr @.str_166)
  %r993 = icmp ne i8 %r992, 0
  store i64 0, ptr %r994
  br i1 %r993, label %if_t_194, label %if_e_195
if_t_194:
  %r995 = ptrtoint ptr @.str_166 to i64
  store i64 %r995, ptr %r994
  br label %if_x_196
if_e_195:
  %r996 = ptrtoint ptr @.str_167 to i64
  store i64 %r996, ptr %r994
  br label %if_x_196
if_x_196:
  %r997 = load i64, ptr %r994
  %r998 = inttoptr i64 %r997 to ptr
  call void @bs_inc_rc(ptr %r998)
  %r999 = ptrtoint ptr %r998 to i64
  store i64 %r999, ptr %r987
  br label %if_x_193
if_x_193:
  %r1000 = load i64, ptr %r987
  %r1001 = inttoptr i64 %r1000 to ptr
  call void @bs_inc_rc(ptr %r1001)
  %r1002 = ptrtoint ptr %r1001 to i64
  store i64 %r1002, ptr %r980
  br label %if_x_190
if_x_190:
  %r1003 = load i64, ptr %r980
  %r1004 = inttoptr i64 %r1003 to ptr
  store ptr %r1004, ptr %r1005
  call void @bs_inc_rc(ptr %r1004)
  %r1006 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1006, ptr %r1007
  %r1008 = load ptr, ptr %r957
  %r1009 = getelementptr inbounds i8, ptr %r1008, i64 48
  %r1010 = load ptr, ptr %r1009
  %r1011 = getelementptr inbounds i8, ptr %r1010, i64 12
  %r1012 = load i32, ptr %r1011
  %r1013 = zext i32 %r1012 to i64
  %r1014 = getelementptr inbounds i8, ptr %r1010, i64 24
  %r1015 = load ptr, ptr %r1014
  store i64 0, ptr %r1016
  br label %f_c_197
f_c_197:
  %r1018 = load i64, ptr %r1016
  %r1019 = icmp slt i64 %r1018, %r1013
  br i1 %r1019, label %f_b_198, label %f_e_200
f_b_198:
  %r1020 = getelementptr inbounds i64, ptr %r1015, i64 %r1018
  %r1021 = load i64, ptr %r1020
  %r1022 = inttoptr i64 %r1021 to ptr
  store ptr %r1022, ptr %r1017
  %r1023 = load ptr, ptr %r1017
  %r1024 = getelementptr inbounds i8, ptr %r1023, i64 24
  %r1025 = load ptr, ptr %r1024
  %r1026 = call i8 @bs_str_eq(ptr %r1025, ptr @.str_162)
  %r1027 = icmp ne i8 %r1026, 0
  store i64 0, ptr %r1028
  br i1 %r1027, label %if_t_201, label %if_e_202
if_t_201:
  %r1029 = ptrtoint ptr @.str_163 to i64
  store i64 %r1029, ptr %r1028
  br label %if_x_203
if_e_202:
  %r1030 = load ptr, ptr %r1017
  %r1031 = getelementptr inbounds i8, ptr %r1030, i64 24
  %r1032 = load ptr, ptr %r1031
  %r1033 = call i8 @bs_str_eq(ptr %r1032, ptr @.str_164)
  %r1034 = icmp ne i8 %r1033, 0
  store i64 0, ptr %r1035
  br i1 %r1034, label %if_t_204, label %if_e_205
if_t_204:
  %r1036 = ptrtoint ptr @.str_165 to i64
  store i64 %r1036, ptr %r1035
  br label %if_x_206
if_e_205:
  %r1037 = load ptr, ptr %r1017
  %r1038 = getelementptr inbounds i8, ptr %r1037, i64 24
  %r1039 = load ptr, ptr %r1038
  %r1040 = call i8 @bs_str_eq(ptr %r1039, ptr @.str_166)
  %r1041 = icmp ne i8 %r1040, 0
  store i64 0, ptr %r1042
  br i1 %r1041, label %if_t_207, label %if_e_208
if_t_207:
  %r1043 = ptrtoint ptr @.str_166 to i64
  store i64 %r1043, ptr %r1042
  br label %if_x_209
if_e_208:
  %r1044 = ptrtoint ptr @.str_167 to i64
  store i64 %r1044, ptr %r1042
  br label %if_x_209
if_x_209:
  %r1045 = load i64, ptr %r1042
  %r1046 = inttoptr i64 %r1045 to ptr
  call void @bs_inc_rc(ptr %r1046)
  %r1047 = ptrtoint ptr %r1046 to i64
  store i64 %r1047, ptr %r1035
  br label %if_x_206
if_x_206:
  %r1048 = load i64, ptr %r1035
  %r1049 = inttoptr i64 %r1048 to ptr
  call void @bs_inc_rc(ptr %r1049)
  %r1050 = ptrtoint ptr %r1049 to i64
  store i64 %r1050, ptr %r1028
  br label %if_x_203
if_x_203:
  %r1051 = load i64, ptr %r1028
  %r1052 = inttoptr i64 %r1051 to ptr
  store ptr %r1052, ptr %r1053
  call void @bs_inc_rc(ptr %r1052)
  %r1054 = load ptr, ptr %r1007
  %r1055 = load ptr, ptr %r1053
  %r1056 = call ptr @bs_str_concat(ptr %r1055, ptr @.str_168)
  %r1057 = load ptr, ptr %r1017
  %r1058 = getelementptr inbounds i8, ptr %r1057, i64 16
  %r1059 = load ptr, ptr %r1058
  %r1060 = call ptr @bs_str_concat(ptr %r1056, ptr %r1059)
  call void @bs_inc_rc(ptr %r1060)
  %r1061 = ptrtoint ptr %r1060 to i64
  %r1062 = call ptr @bs_list_push(ptr %r1054, i64 %r1061)
  store ptr %r1062, ptr %r1007
  %r1063 = load ptr, ptr %r1053
  call void @bs_dec_rc(ptr %r1063)
  br label %f_s_199
f_s_199:
  %r1064 = add i64 %r1018, 1
  store i64 %r1064, ptr %r1016
  br label %f_c_197
f_e_200:
  %r1065 = load ptr, ptr %r1007
  %r1066 = call ptr @bs_list_join(ptr %r1065, ptr @.str_169)
  store ptr %r1066, ptr %r1067
  %r1068 = load ptr, ptr %r929
  %r1069 = load ptr, ptr %r1005
  %r1070 = call ptr @bs_str_concat(ptr %r1069, ptr @.str_170)
  %r1071 = load ptr, ptr %r947
  %r1072 = call ptr @bs_str_concat(ptr %r1070, ptr %r1071)
  %r1073 = call ptr @bs_str_concat(ptr %r1072, ptr @.str_61)
  %r1074 = load ptr, ptr %r957
  %r1075 = getelementptr inbounds i8, ptr %r1074, i64 32
  %r1076 = load ptr, ptr %r1075
  %r1077 = call ptr @bs_str_concat(ptr %r1073, ptr %r1076)
  %r1078 = call ptr @bs_str_concat(ptr %r1077, ptr @.str_107)
  %r1079 = load ptr, ptr %r1067
  %r1080 = call ptr @bs_str_concat(ptr %r1078, ptr %r1079)
  %r1081 = call ptr @bs_str_concat(ptr %r1080, ptr @.str_171)
  call void @bs_inc_rc(ptr %r1081)
  %r1082 = ptrtoint ptr %r1081 to i64
  %r1083 = call ptr @bs_list_push(ptr %r1068, i64 %r1082)
  store ptr %r1083, ptr %r929
  %r1084 = load ptr, ptr %r1067
  call void @bs_dec_rc(ptr %r1084)
  %r1085 = load ptr, ptr %r1007
  call void @bs_dec_rc(ptr %r1085)
  %r1086 = load ptr, ptr %r1005
  call void @bs_dec_rc(ptr %r1086)
  store i64 0, ptr %r974
  br label %if_x_187
if_e_186:
  br label %if_x_187
if_x_187:
  %r1087 = load i64, ptr %r974
  br label %f_s_181
f_s_181:
  %r1088 = add i64 %r958, 1
  store i64 %r1088, ptr %r956
  br label %f_c_179
f_e_182:
  %r1089 = load ptr, ptr %r947
  call void @bs_dec_rc(ptr %r1089)
  br label %f_s_177
f_s_177:
  %r1090 = add i64 %r938, 1
  store i64 %r1090, ptr %r936
  br label %f_c_175
f_e_178:
  %r1091 = load ptr, ptr %r4
  %r1092 = call ptr @bs_str_replace(ptr %r1091, ptr @.str_172, ptr @.str_173)
  %r1093 = call ptr @bs_str_replace(ptr %r1092, ptr @.str_174, ptr @.str_173)
  %r1094 = call ptr @bs_str_replace(ptr %r1093, ptr @.str_175, ptr @.str_173)
  store ptr %r1094, ptr %r1095
  %r1096 = load ptr, ptr %r1095
  %r1097 = load ptr, ptr %r929
  %r1098 = call ptr @bs_list_join(ptr %r1097, ptr @.str_39)
  %r1099 = call ptr @bs_str_concat(ptr %r1098, ptr @.str_39)
  %r1100 = call ptr @bs_fs_write(ptr %r1096, ptr %r1099)
  store ptr %r1100, ptr %r1101
  %r1102 = load ptr, ptr %r1101
  call void @bs_dec_rc(ptr %r1102)
  %r1103 = load ptr, ptr %r1095
  call void @bs_dec_rc(ptr %r1103)
  %r1104 = load ptr, ptr %r929
  call void @bs_dec_rc(ptr %r1104)
  store i64 0, ptr %r917
  br label %if_x_174
if_e_173:
  br label %if_x_174
if_x_174:
  %r1105 = load i64, ptr %r917
  %r1106 = load ptr, ptr %r9
  %r1107 = call i8 @bs_str_eq(ptr %r1106, ptr @.str_4)
  %r1108 = icmp ne i8 %r1107, 0
  store i64 0, ptr %r1109
  br i1 %r1108, label %if_t_210, label %if_e_211
if_t_210:
  %r1110 = load i1, ptr %r8
  store i64 0, ptr %r1111
  br i1 %r1110, label %if_t_213, label %if_e_214
if_t_213:
  %r1112 = load ptr, ptr %r4
  %r1113 = call ptr @bs_str_concat(ptr @.str_123, ptr %r1112)
  %r1114 = call ptr @bs_str_concat(ptr %r1113, ptr @.str_176)
  %r1115 = load i64, ptr %r540
  %r1116 = call ptr @bs_int_to_str(i64 %r1115)
  %r1117 = call ptr @bs_str_concat(ptr %r1114, ptr %r1116)
  %r1118 = call ptr @bs_str_concat(ptr %r1117, ptr @.str_177)
  %r1119 = load i64, ptr %r541
  %r1120 = call ptr @bs_int_to_str(i64 %r1119)
  %r1121 = call ptr @bs_str_concat(ptr %r1118, ptr %r1120)
  %r1122 = call ptr @bs_str_concat(ptr %r1121, ptr @.str_148)
  call void @bs_cli_print(ptr %r1122)
  store i64 0, ptr %r1111
  br label %if_x_215
if_e_214:
  %r1123 = load ptr, ptr %r4
  %r1124 = call ptr @bs_str_concat(ptr @.str_125, ptr %r1123)
  %r1125 = call ptr @bs_str_concat(ptr %r1124, ptr @.str_178)
  %r1126 = load i64, ptr %r540
  %r1127 = call ptr @bs_int_to_str(i64 %r1126)
  %r1128 = call ptr @bs_str_concat(ptr %r1125, ptr %r1127)
  %r1129 = call ptr @bs_str_concat(ptr %r1128, ptr @.str_179)
  %r1130 = load i64, ptr %r541
  %r1131 = call ptr @bs_int_to_str(i64 %r1130)
  %r1132 = call ptr @bs_str_concat(ptr %r1129, ptr %r1131)
  %r1133 = call ptr @bs_str_concat(ptr %r1132, ptr @.str_150)
  %r1134 = load ptr, ptr %r114
  %r1135 = call ptr @bs_str_concat(ptr %r1133, ptr %r1134)
  %r1136 = call ptr @bs_str_concat(ptr %r1135, ptr @.str_127)
  call void @bs_cli_print(ptr %r1136)
  store i64 0, ptr %r1111
  br label %if_x_215
if_x_215:
  %r1137 = load i64, ptr %r1111
  store i64 %r1137, ptr %r1109
  br label %if_x_212
if_e_211:
  br label %if_x_212
if_x_212:
  %r1138 = load i64, ptr %r1109
  %r1139 = load ptr, ptr %r915
  call void @bs_dec_rc(ptr %r1139)
  %r1140 = load ptr, ptr %r817
  call void @bs_dec_rc(ptr %r1140)
  %r1141 = load ptr, ptr %r724
  call void @bs_dec_rc(ptr %r1141)
  %r1142 = load ptr, ptr %r711
  call void @bs_dec_rc(ptr %r1142)
  %r1143 = load ptr, ptr %r373
  call void @bs_dec_rc(ptr %r1143)
  %r1144 = load ptr, ptr %r370
  call void @bs_dec_rc(ptr %r1144)
  %r1145 = load ptr, ptr %r360
  call void @bs_dec_rc(ptr %r1145)
  %r1146 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r1146)
  %r1147 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r1147)
  %r1148 = load ptr, ptr %r238
  call void @bs_dec_rc(ptr %r1148)
  %r1149 = load ptr, ptr %r226
  call void @bs_dec_rc(ptr %r1149)
  %r1150 = load ptr, ptr %r197
  call void @bs_dec_rc(ptr %r1150)
  %r1151 = load ptr, ptr %r178
  call void @bs_dec_rc(ptr %r1151)
  %r1152 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r1152)
  %r1153 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r1153)
  %r1154 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r1154)
  %r1155 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r1155)
  %r1156 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r1156)
  %r1157 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r1157)
  %r1158 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r1158)
  %r1159 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r1159)
  %r1160 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r1160)
  %r1161 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r1161)
  %r1162 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r1162)
  %r1163 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r1163)
  %r1164 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r1164)
  %r1165 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r1165)
  %r1166 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r1166)
  ret i64 0
if_e_170:
  br label %if_x_171
if_x_171:
  %r1167 = load i64, ptr %r911
  store i64 %r1167, ptr %r903
  br label %m_end_166
m_next_168:
  %r1168 = getelementptr inbounds i8, ptr %r902, i64 16
  %r1169 = load i64, ptr %r1168
  %r1170 = icmp eq i64 %r1169, 0
  br i1 %r1170, label %m_arm_216, label %m_next_217
m_arm_216:
  %r1171 = getelementptr inbounds i8, ptr %r902, i64 24
  %r1172 = load i64, ptr %r1171
  %r1174 = inttoptr i64 %r1172 to ptr
  store ptr %r1174, ptr %r1173
  store i64 0, ptr %r1175
  br i1 true, label %if_t_218, label %if_e_219
if_t_218:
  %r1176 = load ptr, ptr %r1173
  %r1177 = call ptr @bs_str_concat(ptr @.str_180, ptr %r1176)
  call void @bs_cli_print(ptr %r1177)
  %r1178 = load ptr, ptr %r817
  call void @bs_dec_rc(ptr %r1178)
  %r1179 = load ptr, ptr %r724
  call void @bs_dec_rc(ptr %r1179)
  %r1180 = load ptr, ptr %r711
  call void @bs_dec_rc(ptr %r1180)
  %r1181 = load ptr, ptr %r373
  call void @bs_dec_rc(ptr %r1181)
  %r1182 = load ptr, ptr %r370
  call void @bs_dec_rc(ptr %r1182)
  %r1183 = load ptr, ptr %r360
  call void @bs_dec_rc(ptr %r1183)
  %r1184 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r1184)
  %r1185 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r1185)
  %r1186 = load ptr, ptr %r238
  call void @bs_dec_rc(ptr %r1186)
  %r1187 = load ptr, ptr %r226
  call void @bs_dec_rc(ptr %r1187)
  %r1188 = load ptr, ptr %r197
  call void @bs_dec_rc(ptr %r1188)
  %r1189 = load ptr, ptr %r178
  call void @bs_dec_rc(ptr %r1189)
  %r1190 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r1190)
  %r1191 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r1191)
  %r1192 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r1192)
  %r1193 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r1193)
  %r1194 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r1194)
  %r1195 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r1195)
  %r1196 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r1196)
  %r1197 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r1197)
  %r1198 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r1198)
  %r1199 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r1199)
  %r1200 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r1200)
  %r1201 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r1201)
  %r1202 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r1202)
  %r1203 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r1203)
  %r1204 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r1204)
  ret i64 1
if_e_219:
  br label %if_x_220
if_x_220:
  %r1205 = load i64, ptr %r1175
  store i64 %r1205, ptr %r903
  br label %m_end_166
m_next_217:
  br label %m_end_166
m_end_166:
  %r1206 = load i64, ptr %r903
  %r1207 = load ptr, ptr %r817
  call void @bs_dec_rc(ptr %r1207)
  %r1208 = load ptr, ptr %r724
  call void @bs_dec_rc(ptr %r1208)
  %r1209 = load ptr, ptr %r711
  call void @bs_dec_rc(ptr %r1209)
  %r1210 = load ptr, ptr %r373
  call void @bs_dec_rc(ptr %r1210)
  %r1211 = load ptr, ptr %r370
  call void @bs_dec_rc(ptr %r1211)
  %r1212 = load ptr, ptr %r360
  call void @bs_dec_rc(ptr %r1212)
  %r1213 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r1213)
  %r1214 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r1214)
  %r1215 = load ptr, ptr %r238
  call void @bs_dec_rc(ptr %r1215)
  %r1216 = load ptr, ptr %r226
  call void @bs_dec_rc(ptr %r1216)
  %r1217 = load ptr, ptr %r197
  call void @bs_dec_rc(ptr %r1217)
  %r1218 = load ptr, ptr %r178
  call void @bs_dec_rc(ptr %r1218)
  %r1219 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r1219)
  %r1220 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r1220)
  %r1221 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r1221)
  %r1222 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r1222)
  %r1223 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r1223)
  %r1224 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r1224)
  %r1225 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r1225)
  %r1226 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r1226)
  %r1227 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r1227)
  %r1228 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r1228)
  %r1229 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r1229)
  %r1230 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r1230)
  %r1231 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r1231)
  %r1232 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r1232)
  %r1233 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r1233)
  ret i64 %r1206

}

define internal i1 @bs_fn_boundaries_main_bs_is_ident_byte(i64 %arg_b) {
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
  %r7 = icmp sge i64 %r6, 48
  store i1 %r7, ptr %r5
  br i1 %r7, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r8 = load i64, ptr %r1
  %r9 = icmp sle i64 %r8, 57
  store i1 %r9, ptr %r5
  br label %sc_end_2
sc_end_2:
  %r10 = load i1, ptr %r5
  store i1 %r10, ptr %r4
  br i1 %r10, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r12 = load i64, ptr %r1
  %r13 = icmp sge i64 %r12, 65
  store i1 %r13, ptr %r11
  br i1 %r13, label %sc_rhs_5, label %sc_end_6
sc_rhs_5:
  %r14 = load i64, ptr %r1
  %r15 = icmp sle i64 %r14, 90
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
  %r20 = icmp sge i64 %r19, 97
  store i1 %r20, ptr %r18
  br i1 %r20, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r21 = load i64, ptr %r1
  %r22 = icmp sle i64 %r21, 122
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

define internal i1 @bs_fn_boundaries_main_bs_expr_calls_ident(ptr %arg_src, ptr %arg_name) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  %r10 = alloca i64
  %r15 = alloca i64
  %r16 = alloca i1
  %r23 = alloca i64
  %r26 = alloca i64
  %r36 = alloca ptr
  %r40 = alloca i64
  %r43 = alloca i64
  %r50 = alloca i64
  %r53 = alloca i64
  %r62 = alloca i64
  %r63 = alloca i1
  %r74 = alloca i1
  %r76 = alloca i64
  store ptr %arg_src, ptr %r1
  store ptr %arg_name, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = call ptr @bs_str_concat(ptr %r3, ptr @.str_107)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 12
  %r8 = load i32, ptr %r7
  %r9 = zext i32 %r8 to i64
  store i64 %r9, ptr %r10
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 12
  %r13 = load i32, ptr %r12
  %r14 = zext i32 %r13 to i64
  store i64 %r14, ptr %r15
  %r17 = load i64, ptr %r10
  %r18 = icmp eq i64 %r17, 0
  store i1 %r18, ptr %r16
  br i1 %r18, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r19 = load i64, ptr %r15
  %r20 = load i64, ptr %r10
  %r21 = icmp slt i64 %r19, %r20
  store i1 %r21, ptr %r16
  br label %sc_end_2
sc_end_2:
  %r22 = load i1, ptr %r16
  store i64 0, ptr %r23
  br i1 %r22, label %if_t_3, label %if_e_4
if_t_3:
  ret i1 false
if_e_4:
  br label %if_x_5
if_x_5:
  %r24 = load i64, ptr %r23
  %r25 = icmp ne i64 %r24, 0
  store i64 0, ptr %r26
  br label %w_c_6
w_c_6:
  %r27 = load i64, ptr %r26
  %r28 = load i64, ptr %r15
  %r29 = load i64, ptr %r10
  %r30 = sub i64 %r28, %r29
  %r31 = icmp sle i64 %r27, %r30
  br i1 %r31, label %w_b_7, label %w_e_8
w_b_7:
  %r32 = load ptr, ptr %r1
  %r33 = load i64, ptr %r26
  %r34 = load i64, ptr %r15
  %r35 = call ptr @bs_str_slice(ptr %r32, i64 %r33, i64 %r34)
  store ptr %r35, ptr %r36
  %r37 = load ptr, ptr %r36
  %r38 = load ptr, ptr %r5
  %r39 = call i64 @bs_str_index_of(ptr %r37, ptr %r38)
  store i64 %r39, ptr %r40
  %r41 = load i64, ptr %r40
  %r42 = icmp slt i64 %r41, 0
  store i64 0, ptr %r43
  br i1 %r42, label %if_t_9, label %if_e_10
if_t_9:
  %r44 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r44)
  ret i1 false
if_e_10:
  br label %if_x_11
if_x_11:
  %r45 = load i64, ptr %r43
  %r46 = icmp ne i64 %r45, 0
  %r47 = load i64, ptr %r26
  %r48 = load i64, ptr %r40
  %r49 = add i64 %r47, %r48
  store i64 %r49, ptr %r50
  %r51 = load i64, ptr %r50
  %r52 = icmp eq i64 %r51, 0
  store i64 0, ptr %r53
  br i1 %r52, label %if_t_12, label %if_e_13
if_t_12:
  %r54 = zext i1 true to i64
  store i64 %r54, ptr %r53
  br label %if_x_14
if_e_13:
  %r55 = load ptr, ptr %r1
  %r56 = load i64, ptr %r50
  %r57 = sub i64 %r56, 1
  %r58 = add i64 %r57, 16
  %r59 = getelementptr inbounds i8, ptr %r55, i64 %r58
  %r60 = load i8, ptr %r59
  %r61 = zext i8 %r60 to i64
  store i64 %r61, ptr %r62
  %r64 = load i64, ptr %r62
  %r65 = call i1 @bs_fn_boundaries_main_bs_is_ident_byte(i64 %r64)
  %r67 = xor i1 %r65, true
  store i1 %r67, ptr %r63
  br i1 %r67, label %sc_rhs_15, label %sc_end_16
sc_rhs_15:
  %r68 = load i64, ptr %r62
  %r69 = icmp ne i64 %r68, 46
  store i1 %r69, ptr %r63
  br label %sc_end_16
sc_end_16:
  %r70 = load i1, ptr %r63
  %r71 = zext i1 %r70 to i64
  store i64 %r71, ptr %r53
  br label %if_x_14
if_x_14:
  %r72 = load i64, ptr %r53
  %r73 = icmp ne i64 %r72, 0
  store i1 %r73, ptr %r74
  %r75 = load i1, ptr %r74
  store i64 0, ptr %r76
  br i1 %r75, label %if_t_17, label %if_e_18
if_t_17:
  %r77 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r77)
  ret i1 true
if_e_18:
  br label %if_x_19
if_x_19:
  %r78 = load i64, ptr %r76
  %r79 = icmp ne i64 %r78, 0
  %r80 = load i64, ptr %r50
  %r81 = add i64 %r80, 1
  store i64 %r81, ptr %r26
  %r82 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r82)
  br label %w_c_6
w_e_8:
  ret i1 false

}

define internal ptr @bs_fn_boundaries_main_bs_compute_check_fp(ptr %arg_root, ptr %arg_raw_toml) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r6 = alloca ptr
  %r15 = alloca ptr
  %r22 = alloca ptr
  %r27 = alloca ptr
  %r32 = alloca i64
  %r46 = alloca i64
  %r47 = alloca ptr
  %r60 = alloca ptr
  %r65 = alloca ptr
  store ptr %arg_root, ptr %r1
  store ptr %arg_raw_toml, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r3, ptr @.str_4)
  %r5 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r4)
  store ptr %r5, ptr %r6
  %r7 = call ptr @bs_list_alloc(i64 1)
  %r8 = getelementptr inbounds i8, ptr %r7, i64 24
  %r9 = load ptr, ptr %r8
  %r10 = load ptr, ptr %r2
  %r11 = call ptr @bs_sha256(ptr %r10)
  %r12 = call ptr @bs_str_slice(ptr %r11, i64 0, i64 16)
  call void @bs_inc_rc(ptr %r12)
  %r13 = ptrtoint ptr %r12 to i64
  %r14 = getelementptr inbounds i64, ptr %r9, i64 0
  store i64 %r13, ptr %r14
  store ptr %r7, ptr %r15
  %r16 = load ptr, ptr %r1
  %r17 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r16, ptr @.str_95)
  %r18 = call ptr @bs_fs_read(ptr %r17)
  %r19 = getelementptr inbounds i8, ptr %r18, i64 16
  %r20 = load i64, ptr %r19
  %r21 = icmp eq i64 %r20, 0
  br i1 %r21, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r22
  br label %coal_end_3
coal_ok_2:
  %r23 = getelementptr inbounds i8, ptr %r18, i64 24
  %r24 = load i64, ptr %r23
  %r25 = inttoptr i64 %r24 to ptr
  store ptr %r25, ptr %r22
  br label %coal_end_3
coal_end_3:
  %r26 = load ptr, ptr %r22
  store ptr %r26, ptr %r27
  call void @bs_inc_rc(ptr %r26)
  %r28 = load ptr, ptr %r27
  %r29 = call i8 @bs_str_eq(ptr %r28, ptr @.str_4)
  %r30 = icmp ne i8 %r29, 0
  %r31 = xor i1 %r30, true
  store i64 0, ptr %r32
  br i1 %r31, label %if_t_4, label %if_e_5
if_t_4:
  %r33 = load ptr, ptr %r15
  %r34 = load ptr, ptr %r27
  %r35 = call ptr @bs_sha256(ptr %r34)
  %r36 = call ptr @bs_str_slice(ptr %r35, i64 0, i64 16)
  call void @bs_inc_rc(ptr %r36)
  %r37 = ptrtoint ptr %r36 to i64
  %r38 = call ptr @bs_list_push(ptr %r33, i64 %r37)
  store ptr %r38, ptr %r15
  store i64 0, ptr %r32
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r39 = load i64, ptr %r32
  %r40 = load ptr, ptr %r6
  %r41 = getelementptr inbounds i8, ptr %r40, i64 12
  %r42 = load i32, ptr %r41
  %r43 = zext i32 %r42 to i64
  %r44 = getelementptr inbounds i8, ptr %r40, i64 24
  %r45 = load ptr, ptr %r44
  store i64 0, ptr %r46
  br label %f_c_7
f_c_7:
  %r48 = load i64, ptr %r46
  %r49 = icmp slt i64 %r48, %r43
  br i1 %r49, label %f_b_8, label %f_e_10
f_b_8:
  %r50 = getelementptr inbounds i64, ptr %r45, i64 %r48
  %r51 = load i64, ptr %r50
  %r52 = inttoptr i64 %r51 to ptr
  store ptr %r52, ptr %r47
  %r53 = load ptr, ptr %r1
  %r54 = load ptr, ptr %r47
  %r55 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r53, ptr %r54)
  %r56 = call ptr @bs_fs_read(ptr %r55)
  %r57 = getelementptr inbounds i8, ptr %r56, i64 16
  %r58 = load i64, ptr %r57
  %r59 = icmp eq i64 %r58, 0
  br i1 %r59, label %coal_fb_11, label %coal_ok_12
coal_fb_11:
  store ptr @.str_4, ptr %r60
  br label %coal_end_13
coal_ok_12:
  %r61 = getelementptr inbounds i8, ptr %r56, i64 24
  %r62 = load i64, ptr %r61
  %r63 = inttoptr i64 %r62 to ptr
  store ptr %r63, ptr %r60
  br label %coal_end_13
coal_end_13:
  %r64 = load ptr, ptr %r60
  store ptr %r64, ptr %r65
  call void @bs_inc_rc(ptr %r64)
  %r66 = load ptr, ptr %r15
  %r67 = load ptr, ptr %r47
  %r68 = call ptr @bs_str_concat(ptr %r67, ptr @.str_38)
  %r69 = load ptr, ptr %r65
  %r70 = call ptr @bs_sha256(ptr %r69)
  %r71 = call ptr @bs_str_slice(ptr %r70, i64 0, i64 16)
  %r72 = call ptr @bs_str_concat(ptr %r68, ptr %r71)
  call void @bs_inc_rc(ptr %r72)
  %r73 = ptrtoint ptr %r72 to i64
  %r74 = call ptr @bs_list_push(ptr %r66, i64 %r73)
  store ptr %r74, ptr %r15
  %r75 = load ptr, ptr %r65
  call void @bs_dec_rc(ptr %r75)
  br label %f_s_9
f_s_9:
  %r76 = add i64 %r48, 1
  store i64 %r76, ptr %r46
  br label %f_c_7
f_e_10:
  %r77 = load ptr, ptr %r15
  %r78 = call ptr @bs_list_join(ptr %r77, ptr @.str_109)
  %r79 = call ptr @bs_sha256(ptr %r78)
  %r80 = call ptr @bs_str_slice(ptr %r79, i64 0, i64 24)
  %r81 = load ptr, ptr %r27
  %r82 = icmp ne ptr %r81, %r80
  br i1 %r82, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r81)
  br label %arc_s_15
arc_s_15:
  %r83 = load ptr, ptr %r15
  %r84 = icmp ne ptr %r83, %r80
  br i1 %r84, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r83)
  br label %arc_s_17
arc_s_17:
  %r85 = load ptr, ptr %r6
  %r86 = icmp ne ptr %r85, %r80
  br i1 %r86, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r85)
  br label %arc_s_19
arc_s_19:
  ret ptr %r80

}

define internal ptr @bs_fn_boundaries_main_bs_load_kv_cache(ptr %arg_path) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r9 = alloca ptr
  %r14 = alloca ptr
  %r18 = alloca i64
  %r33 = alloca i64
  %r34 = alloca ptr
  %r42 = alloca ptr
  %r45 = alloca i64
  %r48 = alloca i64
  store ptr %arg_path, ptr %r1
  %r2 = call ptr @bs_map_new()
  store ptr %r2, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = call ptr @bs_fs_read(ptr %r4)
  %r6 = getelementptr inbounds i8, ptr %r5, i64 16
  %r7 = load i64, ptr %r6
  %r8 = icmp eq i64 %r7, 0
  br i1 %r8, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r9
  br label %coal_end_3
coal_ok_2:
  %r10 = getelementptr inbounds i8, ptr %r5, i64 24
  %r11 = load i64, ptr %r10
  %r12 = inttoptr i64 %r11 to ptr
  store ptr %r12, ptr %r9
  br label %coal_end_3
coal_end_3:
  %r13 = load ptr, ptr %r9
  store ptr %r13, ptr %r14
  call void @bs_inc_rc(ptr %r13)
  %r15 = load ptr, ptr %r14
  %r16 = call i8 @bs_str_eq(ptr %r15, ptr @.str_4)
  %r17 = icmp ne i8 %r16, 0
  store i64 0, ptr %r18
  br i1 %r17, label %if_t_4, label %if_e_5
if_t_4:
  %r19 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r19)
  %r20 = load ptr, ptr %r14
  %r21 = icmp ne ptr %r20, %r19
  br i1 %r21, label %arc_d_7, label %arc_s_8
arc_d_7:
  call void @bs_dec_rc(ptr %r20)
  br label %arc_s_8
arc_s_8:
  %r22 = load ptr, ptr %r3
  %r23 = icmp ne ptr %r22, %r19
  br i1 %r23, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r22)
  br label %arc_s_10
arc_s_10:
  ret ptr %r19
if_e_5:
  br label %if_x_6
if_x_6:
  %r24 = load i64, ptr %r18
  %r25 = inttoptr i64 %r24 to ptr
  %r26 = load ptr, ptr %r14
  %r27 = call ptr @bs_str_lines(ptr %r26)
  %r28 = getelementptr inbounds i8, ptr %r27, i64 12
  %r29 = load i32, ptr %r28
  %r30 = zext i32 %r29 to i64
  %r31 = getelementptr inbounds i8, ptr %r27, i64 24
  %r32 = load ptr, ptr %r31
  store i64 0, ptr %r33
  br label %f_c_11
f_c_11:
  %r35 = load i64, ptr %r33
  %r36 = icmp slt i64 %r35, %r30
  br i1 %r36, label %f_b_12, label %f_e_14
f_b_12:
  %r37 = getelementptr inbounds i64, ptr %r32, i64 %r35
  %r38 = load i64, ptr %r37
  %r39 = inttoptr i64 %r38 to ptr
  store ptr %r39, ptr %r34
  %r40 = load ptr, ptr %r34
  %r41 = call ptr @bs_str_trim(ptr %r40)
  store ptr %r41, ptr %r42
  %r43 = load ptr, ptr %r42
  %r44 = call i64 @bs_str_index_of(ptr %r43, ptr @.str_41)
  store i64 %r44, ptr %r45
  %r46 = load i64, ptr %r45
  %r47 = icmp sgt i64 %r46, 0
  store i64 0, ptr %r48
  br i1 %r47, label %if_t_15, label %if_e_16
if_t_15:
  %r49 = load ptr, ptr %r3
  %r50 = load ptr, ptr %r42
  %r51 = load i64, ptr %r45
  %r52 = call ptr @bs_str_slice(ptr %r50, i64 0, i64 %r51)
  %r53 = load ptr, ptr %r42
  %r54 = load i64, ptr %r45
  %r55 = add i64 %r54, 1
  %r56 = load ptr, ptr %r42
  %r57 = getelementptr inbounds i8, ptr %r56, i64 12
  %r58 = load i32, ptr %r57
  %r59 = zext i32 %r58 to i64
  %r60 = call ptr @bs_str_slice(ptr %r53, i64 %r55, i64 %r59)
  call void @bs_inc_rc(ptr %r60)
  %r61 = ptrtoint ptr %r60 to i64
  %r62 = call ptr @bs_map_set_mut(ptr %r49, ptr %r52, i64 %r61)
  store ptr %r62, ptr %r3
  store i64 0, ptr %r48
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r63 = load i64, ptr %r48
  %r64 = load ptr, ptr %r42
  call void @bs_dec_rc(ptr %r64)
  br label %f_s_13
f_s_13:
  %r65 = add i64 %r35, 1
  store i64 %r65, ptr %r33
  br label %f_c_11
f_e_14:
  %r66 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r66)
  %r67 = load ptr, ptr %r14
  %r68 = icmp ne ptr %r67, %r66
  br i1 %r68, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r67)
  br label %arc_s_19
arc_s_19:
  %r69 = load ptr, ptr %r3
  %r70 = icmp ne ptr %r69, %r66
  br i1 %r70, label %arc_d_20, label %arc_s_21
arc_d_20:
  call void @bs_dec_rc(ptr %r69)
  br label %arc_s_21
arc_s_21:
  ret ptr %r66

}

define internal i64 @bs_fn_boundaries_main_bs_save_test_hashes(ptr %arg_root, ptr %arg_files) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca ptr
  %r11 = alloca ptr
  %r16 = alloca ptr
  %r23 = alloca ptr
  %r28 = alloca ptr
  %r46 = alloca i64
  %r47 = alloca ptr
  %r60 = alloca ptr
  %r65 = alloca ptr
  %r69 = alloca ptr
  %r83 = alloca ptr
  %r90 = alloca ptr
  store ptr %arg_root, ptr %r1
  store ptr %arg_files, ptr %r2
  %r3 = call ptr @bs_list_alloc(i64 0)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r5, ptr @.str_55)
  %r7 = call ptr @bs_fs_read(ptr %r6)
  %r8 = getelementptr inbounds i8, ptr %r7, i64 16
  %r9 = load i64, ptr %r8
  %r10 = icmp eq i64 %r9, 0
  br i1 %r10, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r11
  br label %coal_end_3
coal_ok_2:
  %r12 = getelementptr inbounds i8, ptr %r7, i64 24
  %r13 = load i64, ptr %r12
  %r14 = inttoptr i64 %r13 to ptr
  store ptr %r14, ptr %r11
  br label %coal_end_3
coal_end_3:
  %r15 = load ptr, ptr %r11
  store ptr %r15, ptr %r16
  call void @bs_inc_rc(ptr %r15)
  %r17 = load ptr, ptr %r1
  %r18 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r17, ptr @.str_95)
  %r19 = call ptr @bs_fs_read(ptr %r18)
  %r20 = getelementptr inbounds i8, ptr %r19, i64 16
  %r21 = load i64, ptr %r20
  %r22 = icmp eq i64 %r21, 0
  br i1 %r22, label %coal_fb_4, label %coal_ok_5
coal_fb_4:
  store ptr @.str_4, ptr %r23
  br label %coal_end_6
coal_ok_5:
  %r24 = getelementptr inbounds i8, ptr %r19, i64 24
  %r25 = load i64, ptr %r24
  %r26 = inttoptr i64 %r25 to ptr
  store ptr %r26, ptr %r23
  br label %coal_end_6
coal_end_6:
  %r27 = load ptr, ptr %r23
  store ptr %r27, ptr %r28
  call void @bs_inc_rc(ptr %r27)
  %r29 = load ptr, ptr %r4
  %r30 = load ptr, ptr %r16
  %r31 = call ptr @bs_str_concat(ptr %r30, ptr @.str_109)
  %r32 = load ptr, ptr %r28
  %r33 = call ptr @bs_str_concat(ptr %r31, ptr %r32)
  %r34 = call ptr @bs_sha256(ptr %r33)
  %r35 = call ptr @bs_str_slice(ptr %r34, i64 0, i64 16)
  %r36 = call ptr @bs_str_concat(ptr @.str_181, ptr %r35)
  call void @bs_inc_rc(ptr %r36)
  %r37 = ptrtoint ptr %r36 to i64
  %r38 = call ptr @bs_list_push(ptr %r29, i64 %r37)
  store ptr %r38, ptr %r4
  %r39 = load ptr, ptr %r2
  %r40 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r39)
  %r41 = getelementptr inbounds i8, ptr %r40, i64 12
  %r42 = load i32, ptr %r41
  %r43 = zext i32 %r42 to i64
  %r44 = getelementptr inbounds i8, ptr %r40, i64 24
  %r45 = load ptr, ptr %r44
  store i64 0, ptr %r46
  br label %f_c_7
f_c_7:
  %r48 = load i64, ptr %r46
  %r49 = icmp slt i64 %r48, %r43
  br i1 %r49, label %f_b_8, label %f_e_10
f_b_8:
  %r50 = getelementptr inbounds i64, ptr %r45, i64 %r48
  %r51 = load i64, ptr %r50
  %r52 = inttoptr i64 %r51 to ptr
  store ptr %r52, ptr %r47
  %r53 = load ptr, ptr %r1
  %r54 = load ptr, ptr %r47
  %r55 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r53, ptr %r54)
  %r56 = call ptr @bs_fs_read(ptr %r55)
  %r57 = getelementptr inbounds i8, ptr %r56, i64 16
  %r58 = load i64, ptr %r57
  %r59 = icmp eq i64 %r58, 0
  br i1 %r59, label %coal_fb_11, label %coal_ok_12
coal_fb_11:
  store ptr @.str_4, ptr %r60
  br label %coal_end_13
coal_ok_12:
  %r61 = getelementptr inbounds i8, ptr %r56, i64 24
  %r62 = load i64, ptr %r61
  %r63 = inttoptr i64 %r62 to ptr
  store ptr %r63, ptr %r60
  br label %coal_end_13
coal_end_13:
  %r64 = load ptr, ptr %r60
  store ptr %r64, ptr %r65
  call void @bs_inc_rc(ptr %r64)
  %r66 = load ptr, ptr %r65
  %r67 = call ptr @bs_sha256(ptr %r66)
  %r68 = call ptr @bs_str_slice(ptr %r67, i64 0, i64 16)
  store ptr %r68, ptr %r69
  %r70 = load ptr, ptr %r4
  %r71 = load ptr, ptr %r47
  %r72 = call ptr @bs_str_concat(ptr %r71, ptr @.str_41)
  %r73 = load ptr, ptr %r69
  %r74 = call ptr @bs_str_concat(ptr %r72, ptr %r73)
  call void @bs_inc_rc(ptr %r74)
  %r75 = ptrtoint ptr %r74 to i64
  %r76 = call ptr @bs_list_push(ptr %r70, i64 %r75)
  store ptr %r76, ptr %r4
  %r77 = load ptr, ptr %r69
  call void @bs_dec_rc(ptr %r77)
  %r78 = load ptr, ptr %r65
  call void @bs_dec_rc(ptr %r78)
  br label %f_s_9
f_s_9:
  %r79 = add i64 %r48, 1
  store i64 %r79, ptr %r46
  br label %f_c_7
f_e_10:
  %r80 = load ptr, ptr %r1
  %r81 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r80, ptr @.str_6)
  %r82 = call ptr @bs_fs_mkdir(ptr %r81)
  store ptr %r82, ptr %r83
  %r84 = load ptr, ptr %r1
  %r85 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r84, ptr @.str_182)
  %r86 = load ptr, ptr %r4
  %r87 = call ptr @bs_list_join(ptr %r86, ptr @.str_39)
  %r88 = call ptr @bs_str_concat(ptr %r87, ptr @.str_39)
  %r89 = call ptr @bs_fs_write(ptr %r85, ptr %r88)
  store ptr %r89, ptr %r90
  %r91 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r91)
  %r92 = load ptr, ptr %r83
  call void @bs_dec_rc(ptr %r92)
  %r93 = load ptr, ptr %r28
  call void @bs_dec_rc(ptr %r93)
  %r94 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r94)
  %r95 = load ptr, ptr %r4
  call void @bs_dec_rc(ptr %r95)
  ret i64 0

}

define internal ptr @bs_fn_boundaries_main_bs_compute_affected_modules(ptr %arg_root, ptr %arg_files) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r6 = alloca ptr
  %r13 = alloca ptr
  %r18 = alloca ptr
  %r25 = alloca ptr
  %r30 = alloca ptr
  %r37 = alloca ptr
  %r38 = alloca i1
  %r47 = alloca ptr
  %r57 = alloca i64
  %r59 = alloca ptr
  %r66 = alloca i64
  %r67 = alloca ptr
  %r92 = alloca ptr
  %r99 = alloca i64
  %r100 = alloca ptr
  %r112 = alloca ptr
  %r114 = alloca ptr
  %r121 = alloca i64
  %r122 = alloca ptr
  %r135 = alloca ptr
  %r140 = alloca ptr
  %r144 = alloca ptr
  %r151 = alloca ptr
  %r160 = alloca i64
  %r173 = alloca i64
  %r174 = alloca ptr
  %r182 = alloca ptr
  %r186 = alloca i64
  %r194 = alloca ptr
  %r197 = alloca i64
  %r200 = alloca i64
  %r210 = alloca ptr
  %r215 = alloca i64
  %r220 = alloca i64
  %r223 = alloca i64
  %r232 = alloca ptr
  %r246 = alloca ptr
  %r253 = alloca ptr
  %r259 = alloca ptr
  %r278 = alloca ptr
  %r280 = alloca ptr
  %r287 = alloca i64
  %r288 = alloca ptr
  %r300 = alloca i64
  %r311 = alloca i64
  %r325 = alloca ptr
  %r334 = alloca ptr
  %r340 = alloca ptr
  %r347 = alloca i64
  %r348 = alloca ptr
  %r360 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_files, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r3, ptr @.str_182)
  %r5 = call ptr @bs_fn_boundaries_main_bs_load_kv_cache(ptr %r4)
  store ptr %r5, ptr %r6
  %r7 = load ptr, ptr %r1
  %r8 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r7, ptr @.str_55)
  %r9 = call ptr @bs_fs_read(ptr %r8)
  %r10 = getelementptr inbounds i8, ptr %r9, i64 16
  %r11 = load i64, ptr %r10
  %r12 = icmp eq i64 %r11, 0
  br i1 %r12, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r13
  br label %coal_end_3
coal_ok_2:
  %r14 = getelementptr inbounds i8, ptr %r9, i64 24
  %r15 = load i64, ptr %r14
  %r16 = inttoptr i64 %r15 to ptr
  store ptr %r16, ptr %r13
  br label %coal_end_3
coal_end_3:
  %r17 = load ptr, ptr %r13
  store ptr %r17, ptr %r18
  call void @bs_inc_rc(ptr %r17)
  %r19 = load ptr, ptr %r1
  %r20 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r19, ptr @.str_95)
  %r21 = call ptr @bs_fs_read(ptr %r20)
  %r22 = getelementptr inbounds i8, ptr %r21, i64 16
  %r23 = load i64, ptr %r22
  %r24 = icmp eq i64 %r23, 0
  br i1 %r24, label %coal_fb_4, label %coal_ok_5
coal_fb_4:
  store ptr @.str_4, ptr %r25
  br label %coal_end_6
coal_ok_5:
  %r26 = getelementptr inbounds i8, ptr %r21, i64 24
  %r27 = load i64, ptr %r26
  %r28 = inttoptr i64 %r27 to ptr
  store ptr %r28, ptr %r25
  br label %coal_end_6
coal_end_6:
  %r29 = load ptr, ptr %r25
  store ptr %r29, ptr %r30
  call void @bs_inc_rc(ptr %r29)
  %r31 = load ptr, ptr %r18
  %r32 = call ptr @bs_str_concat(ptr %r31, ptr @.str_109)
  %r33 = load ptr, ptr %r30
  %r34 = call ptr @bs_str_concat(ptr %r32, ptr %r33)
  %r35 = call ptr @bs_sha256(ptr %r34)
  %r36 = call ptr @bs_str_slice(ptr %r35, i64 0, i64 16)
  store ptr %r36, ptr %r37
  %r39 = load ptr, ptr %r6
  %r40 = call i64 @bs_map_len(ptr %r39)
  %r41 = icmp eq i64 %r40, 0
  store i1 %r41, ptr %r38
  br i1 %r41, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r42 = load ptr, ptr %r6
  %r43 = call ptr @bs_map_get(ptr %r42, ptr @.str_183)
  %r44 = getelementptr inbounds i8, ptr %r43, i64 16
  %r45 = load i64, ptr %r44
  %r46 = icmp eq i64 %r45, 0
  br i1 %r46, label %coal_fb_9, label %coal_ok_10
coal_fb_9:
  store ptr @.str_4, ptr %r47
  br label %coal_end_11
coal_ok_10:
  %r48 = getelementptr inbounds i8, ptr %r43, i64 24
  %r49 = load i64, ptr %r48
  %r50 = inttoptr i64 %r49 to ptr
  store ptr %r50, ptr %r47
  br label %coal_end_11
coal_end_11:
  %r51 = load ptr, ptr %r47
  %r52 = load ptr, ptr %r37
  %r53 = call i8 @bs_str_eq(ptr %r51, ptr %r52)
  %r54 = icmp ne i8 %r53, 0
  %r55 = xor i1 %r54, true
  store i1 %r55, ptr %r38
  br label %sc_end_8
sc_end_8:
  %r56 = load i1, ptr %r38
  store i64 0, ptr %r57
  br i1 %r56, label %if_t_12, label %if_e_13
if_t_12:
  %r58 = call ptr @bs_map_new()
  store ptr %r58, ptr %r59
  %r60 = load ptr, ptr %r2
  %r61 = getelementptr inbounds i8, ptr %r60, i64 12
  %r62 = load i32, ptr %r61
  %r63 = zext i32 %r62 to i64
  %r64 = getelementptr inbounds i8, ptr %r60, i64 24
  %r65 = load ptr, ptr %r64
  store i64 0, ptr %r66
  br label %f_c_15
f_c_15:
  %r68 = load i64, ptr %r66
  %r69 = icmp slt i64 %r68, %r63
  br i1 %r69, label %f_b_16, label %f_e_18
f_b_16:
  %r70 = getelementptr inbounds i64, ptr %r65, i64 %r68
  %r71 = load i64, ptr %r70
  %r72 = inttoptr i64 %r71 to ptr
  store ptr %r72, ptr %r67
  %r73 = load ptr, ptr %r59
  %r74 = load ptr, ptr %r67
  call void @bs_inc_rc(ptr @.str_67)
  %r75 = ptrtoint ptr @.str_67 to i64
  %r76 = call ptr @bs_map_set_mut(ptr %r73, ptr %r74, i64 %r75)
  store ptr %r76, ptr %r59
  br label %f_s_17
f_s_17:
  %r77 = add i64 %r68, 1
  store i64 %r77, ptr %r66
  br label %f_c_15
f_e_18:
  %r78 = load ptr, ptr %r59
  call void @bs_inc_rc(ptr %r78)
  %r79 = load ptr, ptr %r59
  %r80 = icmp ne ptr %r79, %r78
  br i1 %r80, label %arc_d_19, label %arc_s_20
arc_d_19:
  call void @bs_dec_rc(ptr %r79)
  br label %arc_s_20
arc_s_20:
  %r81 = load ptr, ptr %r37
  %r82 = icmp ne ptr %r81, %r78
  br i1 %r82, label %arc_d_21, label %arc_s_22
arc_d_21:
  call void @bs_dec_rc(ptr %r81)
  br label %arc_s_22
arc_s_22:
  %r83 = load ptr, ptr %r30
  %r84 = icmp ne ptr %r83, %r78
  br i1 %r84, label %arc_d_23, label %arc_s_24
arc_d_23:
  call void @bs_dec_rc(ptr %r83)
  br label %arc_s_24
arc_s_24:
  %r85 = load ptr, ptr %r18
  %r86 = icmp ne ptr %r85, %r78
  br i1 %r86, label %arc_d_25, label %arc_s_26
arc_d_25:
  call void @bs_dec_rc(ptr %r85)
  br label %arc_s_26
arc_s_26:
  %r87 = load ptr, ptr %r6
  %r88 = icmp ne ptr %r87, %r78
  br i1 %r88, label %arc_d_27, label %arc_s_28
arc_d_27:
  call void @bs_dec_rc(ptr %r87)
  br label %arc_s_28
arc_s_28:
  ret ptr %r78
if_e_13:
  br label %if_x_14
if_x_14:
  %r89 = load i64, ptr %r57
  %r90 = inttoptr i64 %r89 to ptr
  %r91 = call ptr @bs_map_new()
  store ptr %r91, ptr %r92
  %r93 = load ptr, ptr %r2
  %r94 = getelementptr inbounds i8, ptr %r93, i64 12
  %r95 = load i32, ptr %r94
  %r96 = zext i32 %r95 to i64
  %r97 = getelementptr inbounds i8, ptr %r93, i64 24
  %r98 = load ptr, ptr %r97
  store i64 0, ptr %r99
  br label %f_c_29
f_c_29:
  %r101 = load i64, ptr %r99
  %r102 = icmp slt i64 %r101, %r96
  br i1 %r102, label %f_b_30, label %f_e_32
f_b_30:
  %r103 = getelementptr inbounds i64, ptr %r98, i64 %r101
  %r104 = load i64, ptr %r103
  %r105 = inttoptr i64 %r104 to ptr
  store ptr %r105, ptr %r100
  %r106 = load ptr, ptr %r92
  %r107 = load ptr, ptr %r100
  call void @bs_inc_rc(ptr @.str_67)
  %r108 = ptrtoint ptr @.str_67 to i64
  %r109 = call ptr @bs_map_set_mut(ptr %r106, ptr %r107, i64 %r108)
  store ptr %r109, ptr %r92
  br label %f_s_31
f_s_31:
  %r110 = add i64 %r101, 1
  store i64 %r110, ptr %r99
  br label %f_c_29
f_e_32:
  %r111 = call ptr @bs_list_alloc(i64 0)
  store ptr %r111, ptr %r112
  %r113 = call ptr @bs_map_new()
  store ptr %r113, ptr %r114
  %r115 = load ptr, ptr %r2
  %r116 = getelementptr inbounds i8, ptr %r115, i64 12
  %r117 = load i32, ptr %r116
  %r118 = zext i32 %r117 to i64
  %r119 = getelementptr inbounds i8, ptr %r115, i64 24
  %r120 = load ptr, ptr %r119
  store i64 0, ptr %r121
  br label %f_c_33
f_c_33:
  %r123 = load i64, ptr %r121
  %r124 = icmp slt i64 %r123, %r118
  br i1 %r124, label %f_b_34, label %f_e_36
f_b_34:
  %r125 = getelementptr inbounds i64, ptr %r120, i64 %r123
  %r126 = load i64, ptr %r125
  %r127 = inttoptr i64 %r126 to ptr
  store ptr %r127, ptr %r122
  %r128 = load ptr, ptr %r1
  %r129 = load ptr, ptr %r122
  %r130 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r128, ptr %r129)
  %r131 = call ptr @bs_fs_read(ptr %r130)
  %r132 = getelementptr inbounds i8, ptr %r131, i64 16
  %r133 = load i64, ptr %r132
  %r134 = icmp eq i64 %r133, 0
  br i1 %r134, label %coal_fb_37, label %coal_ok_38
coal_fb_37:
  store ptr @.str_4, ptr %r135
  br label %coal_end_39
coal_ok_38:
  %r136 = getelementptr inbounds i8, ptr %r131, i64 24
  %r137 = load i64, ptr %r136
  %r138 = inttoptr i64 %r137 to ptr
  store ptr %r138, ptr %r135
  br label %coal_end_39
coal_end_39:
  %r139 = load ptr, ptr %r135
  store ptr %r139, ptr %r140
  call void @bs_inc_rc(ptr %r139)
  %r141 = load ptr, ptr %r140
  %r142 = call ptr @bs_sha256(ptr %r141)
  %r143 = call ptr @bs_str_slice(ptr %r142, i64 0, i64 16)
  store ptr %r143, ptr %r144
  %r145 = load ptr, ptr %r6
  %r146 = load ptr, ptr %r122
  %r147 = call ptr @bs_map_get(ptr %r145, ptr %r146)
  %r148 = getelementptr inbounds i8, ptr %r147, i64 16
  %r149 = load i64, ptr %r148
  %r150 = icmp eq i64 %r149, 0
  br i1 %r150, label %coal_fb_40, label %coal_ok_41
coal_fb_40:
  store ptr @.str_4, ptr %r151
  br label %coal_end_42
coal_ok_41:
  %r152 = getelementptr inbounds i8, ptr %r147, i64 24
  %r153 = load i64, ptr %r152
  %r154 = inttoptr i64 %r153 to ptr
  store ptr %r154, ptr %r151
  br label %coal_end_42
coal_end_42:
  %r155 = load ptr, ptr %r151
  %r156 = load ptr, ptr %r144
  %r157 = call i8 @bs_str_eq(ptr %r155, ptr %r156)
  %r158 = icmp ne i8 %r157, 0
  %r159 = xor i1 %r158, true
  store i64 0, ptr %r160
  br i1 %r159, label %if_t_43, label %if_e_44
if_t_43:
  %r161 = load ptr, ptr %r112
  %r162 = load ptr, ptr %r122
  call void @bs_inc_rc(ptr %r162)
  %r163 = ptrtoint ptr %r162 to i64
  %r164 = call ptr @bs_list_push(ptr %r161, i64 %r163)
  store ptr %r164, ptr %r112
  store i64 0, ptr %r160
  br label %if_x_45
if_e_44:
  br label %if_x_45
if_x_45:
  %r165 = load i64, ptr %r160
  %r166 = load ptr, ptr %r140
  %r167 = call ptr @bs_str_lines(ptr %r166)
  %r168 = getelementptr inbounds i8, ptr %r167, i64 12
  %r169 = load i32, ptr %r168
  %r170 = zext i32 %r169 to i64
  %r171 = getelementptr inbounds i8, ptr %r167, i64 24
  %r172 = load ptr, ptr %r171
  store i64 0, ptr %r173
  br label %f_c_46
f_c_46:
  %r175 = load i64, ptr %r173
  %r176 = icmp slt i64 %r175, %r170
  br i1 %r176, label %f_b_47, label %f_e_49
f_b_47:
  %r177 = getelementptr inbounds i64, ptr %r172, i64 %r175
  %r178 = load i64, ptr %r177
  %r179 = inttoptr i64 %r178 to ptr
  store ptr %r179, ptr %r174
  %r180 = load ptr, ptr %r174
  %r181 = call ptr @bs_str_trim(ptr %r180)
  store ptr %r181, ptr %r182
  %r183 = load ptr, ptr %r182
  %r184 = call i8 @bs_str_starts_with(ptr %r183, ptr @.str_184)
  %r185 = icmp ne i8 %r184, 0
  store i64 0, ptr %r186
  br i1 %r185, label %if_t_50, label %if_e_51
if_t_50:
  %r187 = load ptr, ptr %r182
  %r188 = load ptr, ptr %r182
  %r189 = getelementptr inbounds i8, ptr %r188, i64 12
  %r190 = load i32, ptr %r189
  %r191 = zext i32 %r190 to i64
  %r192 = call ptr @bs_str_slice(ptr %r187, i64 4, i64 %r191)
  %r193 = call ptr @bs_str_trim(ptr %r192)
  store ptr %r193, ptr %r194
  %r195 = load ptr, ptr %r194
  %r196 = call i64 @bs_str_index_of(ptr %r195, ptr @.str_185)
  store i64 %r196, ptr %r197
  %r198 = load i64, ptr %r197
  %r199 = icmp sgt i64 %r198, 0
  store i64 0, ptr %r200
  br i1 %r199, label %if_t_53, label %if_e_54
if_t_53:
  %r201 = load ptr, ptr %r194
  %r202 = load i64, ptr %r197
  %r203 = call ptr @bs_str_slice(ptr %r201, i64 0, i64 %r202)
  %r204 = call ptr @bs_str_replace(ptr %r203, ptr @.str_5, ptr @.str_2)
  %r205 = call ptr @bs_str_concat(ptr %r204, ptr @.str_13)
  %r206 = ptrtoint ptr %r205 to i64
  store i64 %r206, ptr %r200
  br label %if_x_55
if_e_54:
  %r207 = load ptr, ptr %r194
  %r208 = call ptr @bs_str_replace(ptr %r207, ptr @.str_5, ptr @.str_2)
  %r209 = call ptr @bs_str_concat(ptr %r208, ptr @.str_13)
  store ptr %r209, ptr %r210
  %r211 = load ptr, ptr %r92
  %r212 = load ptr, ptr %r210
  %r213 = call i8 @bs_map_has(ptr %r211, ptr %r212)
  %r214 = icmp ne i8 %r213, 0
  store i64 0, ptr %r215
  br i1 %r214, label %if_t_56, label %if_e_57
if_t_56:
  %r216 = load ptr, ptr %r210
  call void @bs_inc_rc(ptr %r216)
  %r217 = ptrtoint ptr %r216 to i64
  store i64 %r217, ptr %r215
  br label %if_x_58
if_e_57:
  %r218 = load ptr, ptr %r194
  %r219 = call i64 @bs_str_last_index_of(ptr %r218, ptr @.str_5)
  store i64 %r219, ptr %r220
  %r221 = load i64, ptr %r220
  %r222 = icmp sgt i64 %r221, 0
  store i64 0, ptr %r223
  br i1 %r222, label %if_t_59, label %if_e_60
if_t_59:
  %r224 = load ptr, ptr %r194
  %r225 = load i64, ptr %r220
  %r226 = call ptr @bs_str_slice(ptr %r224, i64 0, i64 %r225)
  %r227 = ptrtoint ptr %r226 to i64
  store i64 %r227, ptr %r223
  br label %if_x_61
if_e_60:
  %r228 = load ptr, ptr %r194
  call void @bs_inc_rc(ptr %r228)
  %r229 = ptrtoint ptr %r228 to i64
  store i64 %r229, ptr %r223
  br label %if_x_61
if_x_61:
  %r230 = load i64, ptr %r223
  %r231 = inttoptr i64 %r230 to ptr
  store ptr %r231, ptr %r232
  call void @bs_inc_rc(ptr %r231)
  %r233 = load ptr, ptr %r232
  %r234 = call ptr @bs_str_replace(ptr %r233, ptr @.str_5, ptr @.str_2)
  %r235 = call ptr @bs_str_concat(ptr %r234, ptr @.str_13)
  %r236 = load ptr, ptr %r232
  %r237 = icmp ne ptr %r236, %r235
  br i1 %r237, label %arc_d_62, label %arc_s_63
arc_d_62:
  call void @bs_dec_rc(ptr %r236)
  br label %arc_s_63
arc_s_63:
  %r238 = ptrtoint ptr %r235 to i64
  store i64 %r238, ptr %r215
  br label %if_x_58
if_x_58:
  %r239 = load i64, ptr %r215
  %r240 = inttoptr i64 %r239 to ptr
  call void @bs_inc_rc(ptr %r240)
  %r241 = load ptr, ptr %r210
  %r242 = icmp ne ptr %r241, %r240
  br i1 %r242, label %arc_d_64, label %arc_s_65
arc_d_64:
  call void @bs_dec_rc(ptr %r241)
  br label %arc_s_65
arc_s_65:
  %r243 = ptrtoint ptr %r240 to i64
  store i64 %r243, ptr %r200
  br label %if_x_55
if_x_55:
  %r244 = load i64, ptr %r200
  %r245 = inttoptr i64 %r244 to ptr
  store ptr %r245, ptr %r246
  call void @bs_inc_rc(ptr %r245)
  %r247 = load ptr, ptr %r114
  %r248 = load ptr, ptr %r246
  %r249 = call ptr @bs_map_get(ptr %r247, ptr %r248)
  %r250 = getelementptr inbounds i8, ptr %r249, i64 16
  %r251 = load i64, ptr %r250
  %r252 = icmp eq i64 %r251, 0
  br i1 %r252, label %coal_fb_66, label %coal_ok_67
coal_fb_66:
  %r254 = call ptr @bs_list_alloc(i64 0)
  store ptr %r254, ptr %r253
  br label %coal_end_68
coal_ok_67:
  %r255 = getelementptr inbounds i8, ptr %r249, i64 24
  %r256 = load i64, ptr %r255
  %r257 = inttoptr i64 %r256 to ptr
  store ptr %r257, ptr %r253
  br label %coal_end_68
coal_end_68:
  %r258 = load ptr, ptr %r253
  store ptr %r258, ptr %r259
  call void @bs_inc_rc(ptr %r258)
  %r260 = load ptr, ptr %r114
  %r261 = load ptr, ptr %r246
  %r262 = load ptr, ptr %r259
  %r263 = load ptr, ptr %r122
  call void @bs_inc_rc(ptr %r263)
  %r264 = ptrtoint ptr %r263 to i64
  %r265 = call ptr @bs_list_push(ptr %r262, i64 %r264)
  call void @bs_inc_rc(ptr %r265)
  %r266 = ptrtoint ptr %r265 to i64
  %r267 = call ptr @bs_map_set_mut(ptr %r260, ptr %r261, i64 %r266)
  store ptr %r267, ptr %r114
  %r268 = load ptr, ptr %r259
  call void @bs_dec_rc(ptr %r268)
  %r269 = load ptr, ptr %r246
  call void @bs_dec_rc(ptr %r269)
  %r270 = load ptr, ptr %r194
  call void @bs_dec_rc(ptr %r270)
  store i64 0, ptr %r186
  br label %if_x_52
if_e_51:
  br label %if_x_52
if_x_52:
  %r271 = load i64, ptr %r186
  %r272 = load ptr, ptr %r182
  call void @bs_dec_rc(ptr %r272)
  br label %f_s_48
f_s_48:
  %r273 = add i64 %r175, 1
  store i64 %r273, ptr %r173
  br label %f_c_46
f_e_49:
  %r274 = load ptr, ptr %r144
  call void @bs_dec_rc(ptr %r274)
  %r275 = load ptr, ptr %r140
  call void @bs_dec_rc(ptr %r275)
  br label %f_s_35
f_s_35:
  %r276 = add i64 %r123, 1
  store i64 %r276, ptr %r121
  br label %f_c_33
f_e_36:
  %r277 = call ptr @bs_map_new()
  store ptr %r277, ptr %r278
  %r279 = call ptr @bs_list_alloc(i64 0)
  store ptr %r279, ptr %r280
  %r281 = load ptr, ptr %r112
  %r282 = getelementptr inbounds i8, ptr %r281, i64 12
  %r283 = load i32, ptr %r282
  %r284 = zext i32 %r283 to i64
  %r285 = getelementptr inbounds i8, ptr %r281, i64 24
  %r286 = load ptr, ptr %r285
  store i64 0, ptr %r287
  br label %f_c_69
f_c_69:
  %r289 = load i64, ptr %r287
  %r290 = icmp slt i64 %r289, %r284
  br i1 %r290, label %f_b_70, label %f_e_72
f_b_70:
  %r291 = getelementptr inbounds i64, ptr %r286, i64 %r289
  %r292 = load i64, ptr %r291
  %r293 = inttoptr i64 %r292 to ptr
  store ptr %r293, ptr %r288
  %r294 = load ptr, ptr %r278
  %r295 = load ptr, ptr %r288
  %r296 = call i8 @bs_map_has(ptr %r294, ptr %r295)
  %r297 = icmp ne i8 %r296, 0
  %r299 = xor i1 %r297, true
  store i64 0, ptr %r300
  br i1 %r299, label %if_t_73, label %if_e_74
if_t_73:
  %r301 = load ptr, ptr %r278
  %r302 = load ptr, ptr %r288
  call void @bs_inc_rc(ptr @.str_67)
  %r303 = ptrtoint ptr @.str_67 to i64
  %r304 = call ptr @bs_map_set_mut(ptr %r301, ptr %r302, i64 %r303)
  store ptr %r304, ptr %r278
  %r305 = load ptr, ptr %r280
  %r306 = load ptr, ptr %r288
  call void @bs_inc_rc(ptr %r306)
  %r307 = ptrtoint ptr %r306 to i64
  %r308 = call ptr @bs_list_push(ptr %r305, i64 %r307)
  store ptr %r308, ptr %r280
  store i64 0, ptr %r300
  br label %if_x_75
if_e_74:
  br label %if_x_75
if_x_75:
  %r309 = load i64, ptr %r300
  br label %f_s_71
f_s_71:
  %r310 = add i64 %r289, 1
  store i64 %r310, ptr %r287
  br label %f_c_69
f_e_72:
  store i64 0, ptr %r311
  br label %w_c_76
w_c_76:
  %r312 = load i64, ptr %r311
  %r313 = load ptr, ptr %r280
  %r314 = getelementptr inbounds i8, ptr %r313, i64 12
  %r315 = load i32, ptr %r314
  %r316 = zext i32 %r315 to i64
  %r317 = icmp slt i64 %r312, %r316
  br i1 %r317, label %w_b_77, label %w_e_78
w_b_77:
  %r318 = load ptr, ptr %r280
  %r319 = load i64, ptr %r311
  %r320 = getelementptr inbounds i8, ptr %r318, i64 24
  %r321 = load ptr, ptr %r320
  %r322 = getelementptr inbounds i64, ptr %r321, i64 %r319
  %r323 = load i64, ptr %r322
  %r324 = inttoptr i64 %r323 to ptr
  store ptr %r324, ptr %r325
  call void @bs_inc_rc(ptr %r324)
  %r326 = load i64, ptr %r311
  %r327 = add i64 %r326, 1
  store i64 %r327, ptr %r311
  %r328 = load ptr, ptr %r114
  %r329 = load ptr, ptr %r325
  %r330 = call ptr @bs_map_get(ptr %r328, ptr %r329)
  %r331 = getelementptr inbounds i8, ptr %r330, i64 16
  %r332 = load i64, ptr %r331
  %r333 = icmp eq i64 %r332, 0
  br i1 %r333, label %coal_fb_79, label %coal_ok_80
coal_fb_79:
  %r335 = call ptr @bs_list_alloc(i64 0)
  store ptr %r335, ptr %r334
  br label %coal_end_81
coal_ok_80:
  %r336 = getelementptr inbounds i8, ptr %r330, i64 24
  %r337 = load i64, ptr %r336
  %r338 = inttoptr i64 %r337 to ptr
  store ptr %r338, ptr %r334
  br label %coal_end_81
coal_end_81:
  %r339 = load ptr, ptr %r334
  store ptr %r339, ptr %r340
  call void @bs_inc_rc(ptr %r339)
  %r341 = load ptr, ptr %r340
  %r342 = getelementptr inbounds i8, ptr %r341, i64 12
  %r343 = load i32, ptr %r342
  %r344 = zext i32 %r343 to i64
  %r345 = getelementptr inbounds i8, ptr %r341, i64 24
  %r346 = load ptr, ptr %r345
  store i64 0, ptr %r347
  br label %f_c_82
f_c_82:
  %r349 = load i64, ptr %r347
  %r350 = icmp slt i64 %r349, %r344
  br i1 %r350, label %f_b_83, label %f_e_85
f_b_83:
  %r351 = getelementptr inbounds i64, ptr %r346, i64 %r349
  %r352 = load i64, ptr %r351
  %r353 = inttoptr i64 %r352 to ptr
  store ptr %r353, ptr %r348
  %r354 = load ptr, ptr %r278
  %r355 = load ptr, ptr %r348
  %r356 = call i8 @bs_map_has(ptr %r354, ptr %r355)
  %r357 = icmp ne i8 %r356, 0
  %r359 = xor i1 %r357, true
  store i64 0, ptr %r360
  br i1 %r359, label %if_t_86, label %if_e_87
if_t_86:
  %r361 = load ptr, ptr %r278
  %r362 = load ptr, ptr %r348
  call void @bs_inc_rc(ptr @.str_67)
  %r363 = ptrtoint ptr @.str_67 to i64
  %r364 = call ptr @bs_map_set_mut(ptr %r361, ptr %r362, i64 %r363)
  store ptr %r364, ptr %r278
  %r365 = load ptr, ptr %r280
  %r366 = load ptr, ptr %r348
  call void @bs_inc_rc(ptr %r366)
  %r367 = ptrtoint ptr %r366 to i64
  %r368 = call ptr @bs_list_push(ptr %r365, i64 %r367)
  store ptr %r368, ptr %r280
  store i64 0, ptr %r360
  br label %if_x_88
if_e_87:
  br label %if_x_88
if_x_88:
  %r369 = load i64, ptr %r360
  br label %f_s_84
f_s_84:
  %r370 = add i64 %r349, 1
  store i64 %r370, ptr %r347
  br label %f_c_82
f_e_85:
  %r371 = load ptr, ptr %r340
  call void @bs_dec_rc(ptr %r371)
  %r372 = load ptr, ptr %r325
  call void @bs_dec_rc(ptr %r372)
  br label %w_c_76
w_e_78:
  %r373 = load ptr, ptr %r278
  call void @bs_inc_rc(ptr %r373)
  %r374 = load ptr, ptr %r280
  %r375 = icmp ne ptr %r374, %r373
  br i1 %r375, label %arc_d_89, label %arc_s_90
arc_d_89:
  call void @bs_dec_rc(ptr %r374)
  br label %arc_s_90
arc_s_90:
  %r376 = load ptr, ptr %r278
  %r377 = icmp ne ptr %r376, %r373
  br i1 %r377, label %arc_d_91, label %arc_s_92
arc_d_91:
  call void @bs_dec_rc(ptr %r376)
  br label %arc_s_92
arc_s_92:
  %r378 = load ptr, ptr %r114
  %r379 = icmp ne ptr %r378, %r373
  br i1 %r379, label %arc_d_93, label %arc_s_94
arc_d_93:
  call void @bs_dec_rc(ptr %r378)
  br label %arc_s_94
arc_s_94:
  %r380 = load ptr, ptr %r112
  %r381 = icmp ne ptr %r380, %r373
  br i1 %r381, label %arc_d_95, label %arc_s_96
arc_d_95:
  call void @bs_dec_rc(ptr %r380)
  br label %arc_s_96
arc_s_96:
  %r382 = load ptr, ptr %r92
  %r383 = icmp ne ptr %r382, %r373
  br i1 %r383, label %arc_d_97, label %arc_s_98
arc_d_97:
  call void @bs_dec_rc(ptr %r382)
  br label %arc_s_98
arc_s_98:
  %r384 = load ptr, ptr %r37
  %r385 = icmp ne ptr %r384, %r373
  br i1 %r385, label %arc_d_99, label %arc_s_100
arc_d_99:
  call void @bs_dec_rc(ptr %r384)
  br label %arc_s_100
arc_s_100:
  %r386 = load ptr, ptr %r30
  %r387 = icmp ne ptr %r386, %r373
  br i1 %r387, label %arc_d_101, label %arc_s_102
arc_d_101:
  call void @bs_dec_rc(ptr %r386)
  br label %arc_s_102
arc_s_102:
  %r388 = load ptr, ptr %r18
  %r389 = icmp ne ptr %r388, %r373
  br i1 %r389, label %arc_d_103, label %arc_s_104
arc_d_103:
  call void @bs_dec_rc(ptr %r388)
  br label %arc_s_104
arc_s_104:
  %r390 = load ptr, ptr %r6
  %r391 = icmp ne ptr %r390, %r373
  br i1 %r391, label %arc_d_105, label %arc_s_106
arc_d_105:
  call void @bs_dec_rc(ptr %r390)
  br label %arc_s_106
arc_s_106:
  ret ptr %r373

}

define internal i64 @bs_fn_boundaries_main_bs_run_native_tests(ptr %arg_root, ptr %arg_filter_sym, i1 %arg_as_json, i1 %arg_only_changed) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r4 = alloca i1
  %r7 = alloca ptr
  %r9 = alloca ptr
  %r11 = alloca i64
  %r18 = alloca i64
  %r20 = alloca i64
  %r27 = alloca ptr
  %r29 = alloca ptr
  %r31 = alloca ptr
  %r33 = alloca ptr
  %r40 = alloca i64
  %r41 = alloca ptr
  %r47 = alloca i1
  %r56 = alloca i64
  %r65 = alloca ptr
  %r70 = alloca ptr
  %r74 = alloca ptr
  %r78 = alloca ptr
  %r79 = alloca i1
  %r91 = alloca i64
  %r95 = alloca ptr
  %r97 = alloca ptr
  %r99 = alloca ptr
  %r101 = alloca ptr
  %r110 = alloca i64
  %r111 = alloca ptr
  %r120 = alloca i64
  %r149 = alloca i64
  %r150 = alloca ptr
  %r159 = alloca i64
  %r176 = alloca i64
  %r177 = alloca ptr
  %r186 = alloca i64
  %r206 = alloca i64
  %r207 = alloca ptr
  %r221 = alloca i64
  %r240 = alloca i64
  %r241 = alloca ptr
  %r247 = alloca i1
  %r259 = alloca i64
  %r287 = alloca i64
  %r288 = alloca ptr
  %r302 = alloca i64
  %r303 = alloca ptr
  %r315 = alloca i64
  %r316 = alloca ptr
  %r325 = alloca i64
  %r362 = alloca i64
  %r369 = alloca i64
  %r370 = alloca ptr
  %r385 = alloca i1
  %r397 = alloca i64
  %r399 = alloca i64
  %r414 = alloca ptr
  %r417 = alloca ptr
  %r422 = alloca i64
  %r425 = alloca i64
  %r439 = alloca i64
  %r445 = alloca ptr
  %r447 = alloca i64
  %r450 = alloca ptr
  %r455 = alloca i64
  %r461 = alloca i64
  %r481 = alloca ptr
  %r483 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_filter_sym, ptr %r2
  store i1 %arg_as_json, ptr %r3
  store i1 %arg_only_changed, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r5, ptr @.str_4)
  store ptr %r6, ptr %r7
  %r8 = call ptr @bs_map_new()
  store ptr %r8, ptr %r9
  %r10 = load i1, ptr %r4
  store i64 0, ptr %r11
  br i1 %r10, label %if_t_1, label %if_e_2
if_t_1:
  %r12 = load ptr, ptr %r1
  %r13 = load ptr, ptr %r7
  %r14 = call ptr @bs_fn_boundaries_main_bs_compute_affected_modules(ptr %r12, ptr %r13)
  store ptr %r14, ptr %r9
  %r15 = load ptr, ptr %r9
  %r16 = call i64 @bs_map_len(ptr %r15)
  %r17 = icmp eq i64 %r16, 0
  store i64 0, ptr %r18
  br i1 %r17, label %if_t_4, label %if_e_5
if_t_4:
  %r19 = load i1, ptr %r3
  store i64 0, ptr %r20
  br i1 %r19, label %if_t_7, label %if_e_8
if_t_7:
  call void @bs_cli_print(ptr @.str_186)
  store i64 0, ptr %r20
  br label %if_x_9
if_e_8:
  call void @bs_cli_print(ptr @.str_187)
  store i64 0, ptr %r20
  br label %if_x_9
if_x_9:
  %r21 = load i64, ptr %r20
  %r22 = load ptr, ptr %r9
  call void @bs_dec_rc(ptr %r22)
  %r23 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r23)
  ret i64 0
if_e_5:
  br label %if_x_6
if_x_6:
  %r24 = load i64, ptr %r18
  store i64 %r24, ptr %r11
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r25 = load i64, ptr %r11
  %r26 = call ptr @bs_list_alloc(i64 0)
  store ptr %r26, ptr %r27
  %r28 = call ptr @bs_list_alloc(i64 0)
  store ptr %r28, ptr %r29
  %r30 = call ptr @bs_map_new()
  store ptr %r30, ptr %r31
  %r32 = call ptr @bs_list_alloc(i64 0)
  store ptr %r32, ptr %r33
  %r34 = load ptr, ptr %r7
  %r35 = getelementptr inbounds i8, ptr %r34, i64 12
  %r36 = load i32, ptr %r35
  %r37 = zext i32 %r36 to i64
  %r38 = getelementptr inbounds i8, ptr %r34, i64 24
  %r39 = load ptr, ptr %r38
  store i64 0, ptr %r40
  br label %f_c_10
f_c_10:
  %r42 = load i64, ptr %r40
  %r43 = icmp slt i64 %r42, %r37
  br i1 %r43, label %f_b_11, label %f_e_13
f_b_11:
  %r44 = getelementptr inbounds i64, ptr %r39, i64 %r42
  %r45 = load i64, ptr %r44
  %r46 = inttoptr i64 %r45 to ptr
  store ptr %r46, ptr %r41
  %r48 = load i1, ptr %r4
  store i1 %r48, ptr %r47
  br i1 %r48, label %sc_rhs_14, label %sc_end_15
sc_rhs_14:
  %r49 = load ptr, ptr %r9
  %r50 = load ptr, ptr %r41
  %r51 = call i8 @bs_map_has(ptr %r49, ptr %r50)
  %r52 = icmp ne i8 %r51, 0
  %r54 = xor i1 %r52, true
  store i1 %r54, ptr %r47
  br label %sc_end_15
sc_end_15:
  %r55 = load i1, ptr %r47
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_16, label %if_e_17
if_t_16:
  br label %f_s_12
if_e_17:
  br label %if_x_18
if_x_18:
  %r57 = load i64, ptr %r56
  %r58 = load ptr, ptr %r1
  %r59 = load ptr, ptr %r41
  %r60 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r58, ptr %r59)
  %r61 = call ptr @bs_fs_read(ptr %r60)
  %r62 = getelementptr inbounds i8, ptr %r61, i64 16
  %r63 = load i64, ptr %r62
  %r64 = icmp eq i64 %r63, 0
  br i1 %r64, label %coal_fb_19, label %coal_ok_20
coal_fb_19:
  store ptr @.str_4, ptr %r65
  br label %coal_end_21
coal_ok_20:
  %r66 = getelementptr inbounds i8, ptr %r61, i64 24
  %r67 = load i64, ptr %r66
  %r68 = inttoptr i64 %r67 to ptr
  store ptr %r68, ptr %r65
  br label %coal_end_21
coal_end_21:
  %r69 = load ptr, ptr %r65
  store ptr %r69, ptr %r70
  call void @bs_inc_rc(ptr %r69)
  %r71 = load ptr, ptr %r41
  %r72 = load ptr, ptr %r70
  %r73 = call ptr @bs_fn_core_test_gen_bs_extract_examples(ptr %r71, ptr %r72)
  store ptr %r73, ptr %r74
  %r75 = load ptr, ptr %r41
  %r76 = load ptr, ptr %r70
  %r77 = call ptr @bs_fn_core_test_gen_bs_extract_verifies(ptr %r75, ptr %r76)
  store ptr %r77, ptr %r78
  %r80 = load ptr, ptr %r74
  %r81 = getelementptr inbounds i8, ptr %r80, i64 12
  %r82 = load i32, ptr %r81
  %r83 = zext i32 %r82 to i64
  %r84 = icmp sgt i64 %r83, 0
  store i1 %r84, ptr %r79
  br i1 %r84, label %sc_end_23, label %sc_rhs_22
sc_rhs_22:
  %r85 = load ptr, ptr %r78
  %r86 = getelementptr inbounds i8, ptr %r85, i64 12
  %r87 = load i32, ptr %r86
  %r88 = zext i32 %r87 to i64
  %r89 = icmp sgt i64 %r88, 0
  store i1 %r89, ptr %r79
  br label %sc_end_23
sc_end_23:
  %r90 = load i1, ptr %r79
  store i64 0, ptr %r91
  br i1 %r90, label %if_t_24, label %if_e_25
if_t_24:
  %r92 = load ptr, ptr %r41
  %r93 = load ptr, ptr %r70
  %r94 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r92, ptr %r93)
  store ptr %r94, ptr %r95
  %r96 = call ptr @bs_map_new()
  store ptr %r96, ptr %r97
  %r98 = call ptr @bs_list_alloc(i64 0)
  store ptr %r98, ptr %r99
  %r100 = call ptr @bs_list_alloc(i64 0)
  store ptr %r100, ptr %r101
  %r102 = load ptr, ptr %r95
  %r103 = getelementptr inbounds i8, ptr %r102, i64 80
  %r104 = load ptr, ptr %r103
  %r105 = getelementptr inbounds i8, ptr %r104, i64 12
  %r106 = load i32, ptr %r105
  %r107 = zext i32 %r106 to i64
  %r108 = getelementptr inbounds i8, ptr %r104, i64 24
  %r109 = load ptr, ptr %r108
  store i64 0, ptr %r110
  br label %f_c_27
f_c_27:
  %r112 = load i64, ptr %r110
  %r113 = icmp slt i64 %r112, %r107
  br i1 %r113, label %f_b_28, label %f_e_30
f_b_28:
  %r114 = getelementptr inbounds i64, ptr %r109, i64 %r112
  %r115 = load i64, ptr %r114
  %r116 = inttoptr i64 %r115 to ptr
  store ptr %r116, ptr %r111
  %r117 = load ptr, ptr %r111
  %r118 = getelementptr inbounds i8, ptr %r117, i64 16
  %r119 = load i1, ptr %r118
  store i64 0, ptr %r120
  br i1 %r119, label %if_t_31, label %if_e_32
if_t_31:
  %r121 = load ptr, ptr %r97
  %r122 = load ptr, ptr %r111
  %r123 = getelementptr inbounds i8, ptr %r122, i64 32
  %r124 = load ptr, ptr %r123
  call void @bs_inc_rc(ptr @.str_67)
  %r125 = ptrtoint ptr @.str_67 to i64
  %r126 = call ptr @bs_map_set_mut(ptr %r121, ptr %r124, i64 %r125)
  store ptr %r126, ptr %r97
  %r127 = load ptr, ptr %r101
  %r128 = load ptr, ptr %r111
  %r129 = getelementptr inbounds i8, ptr %r128, i64 32
  %r130 = load ptr, ptr %r129
  call void @bs_inc_rc(ptr %r130)
  %r131 = ptrtoint ptr %r130 to i64
  %r132 = call ptr @bs_list_push(ptr %r127, i64 %r131)
  store ptr %r132, ptr %r101
  store i64 0, ptr %r120
  br label %if_x_33
if_e_32:
  %r133 = load ptr, ptr %r99
  %r134 = load ptr, ptr %r111
  %r135 = getelementptr inbounds i8, ptr %r134, i64 32
  %r136 = load ptr, ptr %r135
  call void @bs_inc_rc(ptr %r136)
  %r137 = ptrtoint ptr %r136 to i64
  %r138 = call ptr @bs_list_push(ptr %r133, i64 %r137)
  store ptr %r138, ptr %r99
  store i64 0, ptr %r120
  br label %if_x_33
if_x_33:
  %r139 = load i64, ptr %r120
  br label %f_s_29
f_s_29:
  %r140 = add i64 %r112, 1
  store i64 %r140, ptr %r110
  br label %f_c_27
f_e_30:
  %r141 = load ptr, ptr %r95
  %r142 = getelementptr inbounds i8, ptr %r141, i64 48
  %r143 = load ptr, ptr %r142
  %r144 = getelementptr inbounds i8, ptr %r143, i64 12
  %r145 = load i32, ptr %r144
  %r146 = zext i32 %r145 to i64
  %r147 = getelementptr inbounds i8, ptr %r143, i64 24
  %r148 = load ptr, ptr %r147
  store i64 0, ptr %r149
  br label %f_c_34
f_c_34:
  %r151 = load i64, ptr %r149
  %r152 = icmp slt i64 %r151, %r146
  br i1 %r152, label %f_b_35, label %f_e_37
f_b_35:
  %r153 = getelementptr inbounds i64, ptr %r148, i64 %r151
  %r154 = load i64, ptr %r153
  %r155 = inttoptr i64 %r154 to ptr
  store ptr %r155, ptr %r150
  %r156 = load ptr, ptr %r150
  %r157 = getelementptr inbounds i8, ptr %r156, i64 16
  %r158 = load i1, ptr %r157
  store i64 0, ptr %r159
  br i1 %r158, label %if_t_38, label %if_e_39
if_t_38:
  %r160 = load ptr, ptr %r101
  %r161 = load ptr, ptr %r150
  %r162 = getelementptr inbounds i8, ptr %r161, i64 24
  %r163 = load ptr, ptr %r162
  call void @bs_inc_rc(ptr %r163)
  %r164 = ptrtoint ptr %r163 to i64
  %r165 = call ptr @bs_list_push(ptr %r160, i64 %r164)
  store ptr %r165, ptr %r101
  store i64 0, ptr %r159
  br label %if_x_40
if_e_39:
  br label %if_x_40
if_x_40:
  %r166 = load i64, ptr %r159
  br label %f_s_36
f_s_36:
  %r167 = add i64 %r151, 1
  store i64 %r167, ptr %r149
  br label %f_c_34
f_e_37:
  %r168 = load ptr, ptr %r95
  %r169 = getelementptr inbounds i8, ptr %r168, i64 56
  %r170 = load ptr, ptr %r169
  %r171 = getelementptr inbounds i8, ptr %r170, i64 12
  %r172 = load i32, ptr %r171
  %r173 = zext i32 %r172 to i64
  %r174 = getelementptr inbounds i8, ptr %r170, i64 24
  %r175 = load ptr, ptr %r174
  store i64 0, ptr %r176
  br label %f_c_41
f_c_41:
  %r178 = load i64, ptr %r176
  %r179 = icmp slt i64 %r178, %r173
  br i1 %r179, label %f_b_42, label %f_e_44
f_b_42:
  %r180 = getelementptr inbounds i64, ptr %r175, i64 %r178
  %r181 = load i64, ptr %r180
  %r182 = inttoptr i64 %r181 to ptr
  store ptr %r182, ptr %r177
  %r183 = load ptr, ptr %r177
  %r184 = getelementptr inbounds i8, ptr %r183, i64 16
  %r185 = load i1, ptr %r184
  store i64 0, ptr %r186
  br i1 %r185, label %if_t_45, label %if_e_46
if_t_45:
  %r187 = load ptr, ptr %r101
  %r188 = load ptr, ptr %r177
  %r189 = getelementptr inbounds i8, ptr %r188, i64 24
  %r190 = load ptr, ptr %r189
  call void @bs_inc_rc(ptr %r190)
  %r191 = ptrtoint ptr %r190 to i64
  %r192 = call ptr @bs_list_push(ptr %r187, i64 %r191)
  store ptr %r192, ptr %r101
  store i64 0, ptr %r186
  br label %if_x_47
if_e_46:
  br label %if_x_47
if_x_47:
  %r193 = load i64, ptr %r186
  br label %f_s_43
f_s_43:
  %r194 = add i64 %r178, 1
  store i64 %r194, ptr %r176
  br label %f_c_41
f_e_44:
  %r195 = load ptr, ptr %r31
  %r196 = load ptr, ptr %r41
  %r197 = load ptr, ptr %r101
  call void @bs_inc_rc(ptr %r197)
  %r198 = ptrtoint ptr %r197 to i64
  %r199 = call ptr @bs_map_set_mut(ptr %r195, ptr %r196, i64 %r198)
  store ptr %r199, ptr %r31
  %r200 = load ptr, ptr %r74
  %r201 = getelementptr inbounds i8, ptr %r200, i64 12
  %r202 = load i32, ptr %r201
  %r203 = zext i32 %r202 to i64
  %r204 = getelementptr inbounds i8, ptr %r200, i64 24
  %r205 = load ptr, ptr %r204
  store i64 0, ptr %r206
  br label %f_c_48
f_c_48:
  %r208 = load i64, ptr %r206
  %r209 = icmp slt i64 %r208, %r203
  br i1 %r209, label %f_b_49, label %f_e_51
f_b_49:
  %r210 = getelementptr inbounds i64, ptr %r205, i64 %r208
  %r211 = load i64, ptr %r210
  %r212 = inttoptr i64 %r211 to ptr
  store ptr %r212, ptr %r207
  %r213 = load ptr, ptr %r97
  %r214 = load ptr, ptr %r207
  %r215 = getelementptr inbounds i8, ptr %r214, i64 24
  %r216 = load ptr, ptr %r215
  %r217 = call i8 @bs_map_has(ptr %r213, ptr %r216)
  %r218 = icmp ne i8 %r217, 0
  %r220 = xor i1 %r218, true
  store i64 0, ptr %r221
  br i1 %r220, label %if_t_52, label %if_e_53
if_t_52:
  %r222 = load ptr, ptr %r33
  %r223 = load ptr, ptr %r41
  %r224 = call ptr @bs_str_concat(ptr @.str_188, ptr %r223)
  %r225 = call ptr @bs_str_concat(ptr %r224, ptr @.str_189)
  %r226 = load ptr, ptr %r207
  %r227 = getelementptr inbounds i8, ptr %r226, i64 24
  %r228 = load ptr, ptr %r227
  %r229 = call ptr @bs_str_concat(ptr %r225, ptr %r228)
  %r230 = call ptr @bs_str_concat(ptr %r229, ptr @.str_190)
  call void @bs_inc_rc(ptr %r230)
  %r231 = ptrtoint ptr %r230 to i64
  %r232 = call ptr @bs_list_push(ptr %r222, i64 %r231)
  store ptr %r232, ptr %r33
  store i64 0, ptr %r221
  br label %if_x_54
if_e_53:
  br label %if_x_54
if_x_54:
  %r233 = load i64, ptr %r221
  %r234 = load ptr, ptr %r99
  %r235 = getelementptr inbounds i8, ptr %r234, i64 12
  %r236 = load i32, ptr %r235
  %r237 = zext i32 %r236 to i64
  %r238 = getelementptr inbounds i8, ptr %r234, i64 24
  %r239 = load ptr, ptr %r238
  store i64 0, ptr %r240
  br label %f_c_55
f_c_55:
  %r242 = load i64, ptr %r240
  %r243 = icmp slt i64 %r242, %r237
  br i1 %r243, label %f_b_56, label %f_e_58
f_b_56:
  %r244 = getelementptr inbounds i64, ptr %r239, i64 %r242
  %r245 = load i64, ptr %r244
  %r246 = inttoptr i64 %r245 to ptr
  store ptr %r246, ptr %r241
  %r248 = load ptr, ptr %r207
  %r249 = getelementptr inbounds i8, ptr %r248, i64 32
  %r250 = load ptr, ptr %r249
  %r251 = load ptr, ptr %r241
  %r252 = call i1 @bs_fn_boundaries_main_bs_expr_calls_ident(ptr %r250, ptr %r251)
  store i1 %r252, ptr %r247
  br i1 %r252, label %sc_end_60, label %sc_rhs_59
sc_rhs_59:
  %r253 = load ptr, ptr %r207
  %r254 = getelementptr inbounds i8, ptr %r253, i64 40
  %r255 = load ptr, ptr %r254
  %r256 = load ptr, ptr %r241
  %r257 = call i1 @bs_fn_boundaries_main_bs_expr_calls_ident(ptr %r255, ptr %r256)
  store i1 %r257, ptr %r247
  br label %sc_end_60
sc_end_60:
  %r258 = load i1, ptr %r247
  store i64 0, ptr %r259
  br i1 %r258, label %if_t_61, label %if_e_62
if_t_61:
  %r260 = load ptr, ptr %r33
  %r261 = load ptr, ptr %r41
  %r262 = call ptr @bs_str_concat(ptr @.str_191, ptr %r261)
  %r263 = call ptr @bs_str_concat(ptr %r262, ptr @.str_189)
  %r264 = load ptr, ptr %r207
  %r265 = getelementptr inbounds i8, ptr %r264, i64 24
  %r266 = load ptr, ptr %r265
  %r267 = call ptr @bs_str_concat(ptr %r263, ptr %r266)
  %r268 = call ptr @bs_str_concat(ptr %r267, ptr @.str_192)
  %r269 = load ptr, ptr %r241
  %r270 = call ptr @bs_str_concat(ptr %r268, ptr %r269)
  %r271 = call ptr @bs_str_concat(ptr %r270, ptr @.str_193)
  call void @bs_inc_rc(ptr %r271)
  %r272 = ptrtoint ptr %r271 to i64
  %r273 = call ptr @bs_list_push(ptr %r260, i64 %r272)
  store ptr %r273, ptr %r33
  store i64 0, ptr %r259
  br label %if_x_63
if_e_62:
  br label %if_x_63
if_x_63:
  %r274 = load i64, ptr %r259
  br label %f_s_57
f_s_57:
  %r275 = add i64 %r242, 1
  store i64 %r275, ptr %r240
  br label %f_c_55
f_e_58:
  %r276 = load ptr, ptr %r27
  %r277 = load ptr, ptr %r207
  call void @bs_inc_rc(ptr %r277)
  %r278 = ptrtoint ptr %r277 to i64
  %r279 = call ptr @bs_list_push(ptr %r276, i64 %r278)
  store ptr %r279, ptr %r27
  br label %f_s_50
f_s_50:
  %r280 = add i64 %r208, 1
  store i64 %r280, ptr %r206
  br label %f_c_48
f_e_51:
  %r281 = load ptr, ptr %r78
  %r282 = getelementptr inbounds i8, ptr %r281, i64 12
  %r283 = load i32, ptr %r282
  %r284 = zext i32 %r283 to i64
  %r285 = getelementptr inbounds i8, ptr %r281, i64 24
  %r286 = load ptr, ptr %r285
  store i64 0, ptr %r287
  br label %f_c_64
f_c_64:
  %r289 = load i64, ptr %r287
  %r290 = icmp slt i64 %r289, %r284
  br i1 %r290, label %f_b_65, label %f_e_67
f_b_65:
  %r291 = getelementptr inbounds i64, ptr %r286, i64 %r289
  %r292 = load i64, ptr %r291
  %r293 = inttoptr i64 %r292 to ptr
  store ptr %r293, ptr %r288
  %r294 = load ptr, ptr %r288
  %r295 = getelementptr inbounds i8, ptr %r294, i64 32
  %r296 = load ptr, ptr %r295
  %r297 = getelementptr inbounds i8, ptr %r296, i64 12
  %r298 = load i32, ptr %r297
  %r299 = zext i32 %r298 to i64
  %r300 = getelementptr inbounds i8, ptr %r296, i64 24
  %r301 = load ptr, ptr %r300
  store i64 0, ptr %r302
  br label %f_c_68
f_c_68:
  %r304 = load i64, ptr %r302
  %r305 = icmp slt i64 %r304, %r299
  br i1 %r305, label %f_b_69, label %f_e_71
f_b_69:
  %r306 = getelementptr inbounds i64, ptr %r301, i64 %r304
  %r307 = load i64, ptr %r306
  %r308 = inttoptr i64 %r307 to ptr
  store ptr %r308, ptr %r303
  %r309 = load ptr, ptr %r99
  %r310 = getelementptr inbounds i8, ptr %r309, i64 12
  %r311 = load i32, ptr %r310
  %r312 = zext i32 %r311 to i64
  %r313 = getelementptr inbounds i8, ptr %r309, i64 24
  %r314 = load ptr, ptr %r313
  store i64 0, ptr %r315
  br label %f_c_72
f_c_72:
  %r317 = load i64, ptr %r315
  %r318 = icmp slt i64 %r317, %r312
  br i1 %r318, label %f_b_73, label %f_e_75
f_b_73:
  %r319 = getelementptr inbounds i64, ptr %r314, i64 %r317
  %r320 = load i64, ptr %r319
  %r321 = inttoptr i64 %r320 to ptr
  store ptr %r321, ptr %r316
  %r322 = load ptr, ptr %r303
  %r323 = load ptr, ptr %r316
  %r324 = call i1 @bs_fn_boundaries_main_bs_expr_calls_ident(ptr %r322, ptr %r323)
  store i64 0, ptr %r325
  br i1 %r324, label %if_t_76, label %if_e_77
if_t_76:
  %r326 = load ptr, ptr %r33
  %r327 = load ptr, ptr %r41
  %r328 = call ptr @bs_str_concat(ptr @.str_191, ptr %r327)
  %r329 = call ptr @bs_str_concat(ptr %r328, ptr @.str_194)
  %r330 = load ptr, ptr %r288
  %r331 = getelementptr inbounds i8, ptr %r330, i64 24
  %r332 = load ptr, ptr %r331
  %r333 = call ptr @bs_str_concat(ptr %r329, ptr %r332)
  %r334 = call ptr @bs_str_concat(ptr %r333, ptr @.str_195)
  %r335 = load ptr, ptr %r316
  %r336 = call ptr @bs_str_concat(ptr %r334, ptr %r335)
  %r337 = call ptr @bs_str_concat(ptr %r336, ptr @.str_193)
  call void @bs_inc_rc(ptr %r337)
  %r338 = ptrtoint ptr %r337 to i64
  %r339 = call ptr @bs_list_push(ptr %r326, i64 %r338)
  store ptr %r339, ptr %r33
  store i64 0, ptr %r325
  br label %if_x_78
if_e_77:
  br label %if_x_78
if_x_78:
  %r340 = load i64, ptr %r325
  br label %f_s_74
f_s_74:
  %r341 = add i64 %r317, 1
  store i64 %r341, ptr %r315
  br label %f_c_72
f_e_75:
  br label %f_s_70
f_s_70:
  %r342 = add i64 %r304, 1
  store i64 %r342, ptr %r302
  br label %f_c_68
f_e_71:
  %r343 = load ptr, ptr %r29
  %r344 = load ptr, ptr %r288
  call void @bs_inc_rc(ptr %r344)
  %r345 = ptrtoint ptr %r344 to i64
  %r346 = call ptr @bs_list_push(ptr %r343, i64 %r345)
  store ptr %r346, ptr %r29
  br label %f_s_66
f_s_66:
  %r347 = add i64 %r289, 1
  store i64 %r347, ptr %r287
  br label %f_c_64
f_e_67:
  %r348 = load ptr, ptr %r101
  call void @bs_dec_rc(ptr %r348)
  %r349 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r349)
  %r350 = load ptr, ptr %r97
  call void @bs_dec_rc(ptr %r350)
  %r351 = load ptr, ptr %r95
  call void @bs_dec_rc(ptr %r351)
  store i64 0, ptr %r91
  br label %if_x_26
if_e_25:
  br label %if_x_26
if_x_26:
  %r352 = load i64, ptr %r91
  %r353 = load ptr, ptr %r78
  call void @bs_dec_rc(ptr %r353)
  %r354 = load ptr, ptr %r74
  call void @bs_dec_rc(ptr %r354)
  %r355 = load ptr, ptr %r70
  call void @bs_dec_rc(ptr %r355)
  br label %f_s_12
f_s_12:
  %r356 = add i64 %r42, 1
  store i64 %r356, ptr %r40
  br label %f_c_10
f_e_13:
  %r357 = load ptr, ptr %r33
  %r358 = getelementptr inbounds i8, ptr %r357, i64 12
  %r359 = load i32, ptr %r358
  %r360 = zext i32 %r359 to i64
  %r361 = icmp sgt i64 %r360, 0
  store i64 0, ptr %r362
  br i1 %r361, label %if_t_79, label %if_e_80
if_t_79:
  %r363 = load ptr, ptr %r33
  %r364 = getelementptr inbounds i8, ptr %r363, i64 12
  %r365 = load i32, ptr %r364
  %r366 = zext i32 %r365 to i64
  %r367 = getelementptr inbounds i8, ptr %r363, i64 24
  %r368 = load ptr, ptr %r367
  store i64 0, ptr %r369
  br label %f_c_82
f_c_82:
  %r371 = load i64, ptr %r369
  %r372 = icmp slt i64 %r371, %r366
  br i1 %r372, label %f_b_83, label %f_e_85
f_b_83:
  %r373 = getelementptr inbounds i64, ptr %r368, i64 %r371
  %r374 = load i64, ptr %r373
  %r375 = inttoptr i64 %r374 to ptr
  store ptr %r375, ptr %r370
  %r376 = load ptr, ptr %r370
  call void @bs_cli_print(ptr %r376)
  br label %f_s_84
f_s_84:
  %r377 = add i64 %r371, 1
  store i64 %r377, ptr %r369
  br label %f_c_82
f_e_85:
  %r378 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r378)
  %r379 = load ptr, ptr %r31
  call void @bs_dec_rc(ptr %r379)
  %r380 = load ptr, ptr %r29
  call void @bs_dec_rc(ptr %r380)
  %r381 = load ptr, ptr %r27
  call void @bs_dec_rc(ptr %r381)
  %r382 = load ptr, ptr %r9
  call void @bs_dec_rc(ptr %r382)
  %r383 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r383)
  ret i64 1
if_e_80:
  br label %if_x_81
if_x_81:
  %r384 = load i64, ptr %r362
  %r386 = load ptr, ptr %r27
  %r387 = getelementptr inbounds i8, ptr %r386, i64 12
  %r388 = load i32, ptr %r387
  %r389 = zext i32 %r388 to i64
  %r390 = icmp eq i64 %r389, 0
  store i1 %r390, ptr %r385
  br i1 %r390, label %sc_rhs_86, label %sc_end_87
sc_rhs_86:
  %r391 = load ptr, ptr %r29
  %r392 = getelementptr inbounds i8, ptr %r391, i64 12
  %r393 = load i32, ptr %r392
  %r394 = zext i32 %r393 to i64
  %r395 = icmp eq i64 %r394, 0
  store i1 %r395, ptr %r385
  br label %sc_end_87
sc_end_87:
  %r396 = load i1, ptr %r385
  store i64 0, ptr %r397
  br i1 %r396, label %if_t_88, label %if_e_89
if_t_88:
  %r398 = load i1, ptr %r3
  store i64 0, ptr %r399
  br i1 %r398, label %if_t_91, label %if_e_92
if_t_91:
  call void @bs_cli_print(ptr @.str_196)
  store i64 0, ptr %r399
  br label %if_x_93
if_e_92:
  call void @bs_cli_print(ptr @.str_197)
  store i64 0, ptr %r399
  br label %if_x_93
if_x_93:
  %r400 = load i64, ptr %r399
  %r401 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r401)
  %r402 = load ptr, ptr %r31
  call void @bs_dec_rc(ptr %r402)
  %r403 = load ptr, ptr %r29
  call void @bs_dec_rc(ptr %r403)
  %r404 = load ptr, ptr %r27
  call void @bs_dec_rc(ptr %r404)
  %r405 = load ptr, ptr %r9
  call void @bs_dec_rc(ptr %r405)
  %r406 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r406)
  ret i64 0
if_e_89:
  br label %if_x_90
if_x_90:
  %r407 = load i64, ptr %r397
  %r408 = load ptr, ptr %r27
  %r409 = load ptr, ptr %r29
  %r410 = load ptr, ptr %r31
  %r411 = load ptr, ptr %r2
  %r412 = load i1, ptr %r3
  %r413 = call ptr @bs_fn_core_test_gen_bs_generate_test_harness_ex(ptr %r408, ptr %r409, ptr %r410, ptr %r411, i1 %r412)
  store ptr %r413, ptr %r414
  %r415 = load ptr, ptr %r1
  %r416 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r415, ptr @.str_198)
  store ptr %r416, ptr %r417
  %r418 = load ptr, ptr %r1
  %r419 = load ptr, ptr %r417
  %r420 = load ptr, ptr %r414
  %r421 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r418, ptr %r419, ptr @.str_199, i1 false, i1 false, i1 false, ptr @.str_200, ptr %r420)
  store i64 %r421, ptr %r422
  %r423 = load i64, ptr %r422
  %r424 = icmp ne i64 %r423, 0
  store i64 0, ptr %r425
  br i1 %r424, label %if_t_94, label %if_e_95
if_t_94:
  %r426 = load i64, ptr %r422
  %r427 = load ptr, ptr %r417
  call void @bs_dec_rc(ptr %r427)
  %r428 = load ptr, ptr %r414
  call void @bs_dec_rc(ptr %r428)
  %r429 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r429)
  %r430 = load ptr, ptr %r31
  call void @bs_dec_rc(ptr %r430)
  %r431 = load ptr, ptr %r29
  call void @bs_dec_rc(ptr %r431)
  %r432 = load ptr, ptr %r27
  call void @bs_dec_rc(ptr %r432)
  %r433 = load ptr, ptr %r9
  call void @bs_dec_rc(ptr %r433)
  %r434 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r434)
  ret i64 %r426
if_e_95:
  br label %if_x_96
if_x_96:
  %r435 = load i64, ptr %r425
  %r436 = load ptr, ptr %r417
  %r437 = call ptr @bs_list_alloc(i64 0)
  %r438 = call ptr @bs_proc_exec(ptr %r436, ptr %r437)
  store i64 0, ptr %r439
  %r440 = getelementptr inbounds i8, ptr %r438, i64 16
  %r441 = load i64, ptr %r440
  %r442 = icmp eq i64 %r441, 1
  br i1 %r442, label %m_arm_98, label %m_next_99
m_arm_98:
  %r443 = getelementptr inbounds i8, ptr %r438, i64 24
  %r444 = load i64, ptr %r443
  %r446 = inttoptr i64 %r444 to ptr
  store ptr %r446, ptr %r445
  store i64 0, ptr %r447
  br i1 true, label %if_t_100, label %if_e_101
if_t_100:
  %r448 = load ptr, ptr %r445
  %r449 = call ptr @bs_str_trim(ptr %r448)
  store ptr %r449, ptr %r450
  %r451 = load ptr, ptr %r450
  %r452 = call i8 @bs_str_eq(ptr %r451, ptr @.str_4)
  %r453 = icmp ne i8 %r452, 0
  %r454 = xor i1 %r453, true
  store i64 0, ptr %r455
  br i1 %r454, label %if_t_103, label %if_e_104
if_t_103:
  %r456 = load ptr, ptr %r450
  call void @bs_cli_print(ptr %r456)
  store i64 0, ptr %r455
  br label %if_x_105
if_e_104:
  br label %if_x_105
if_x_105:
  %r457 = load i64, ptr %r455
  %r458 = load ptr, ptr %r2
  %r459 = call i8 @bs_str_eq(ptr %r458, ptr @.str_4)
  %r460 = icmp ne i8 %r459, 0
  store i64 0, ptr %r461
  br i1 %r460, label %if_t_106, label %if_e_107
if_t_106:
  %r462 = load ptr, ptr %r1
  %r463 = load ptr, ptr %r7
  %r464 = call i64 @bs_fn_boundaries_main_bs_save_test_hashes(ptr %r462, ptr %r463)
  store i64 %r464, ptr %r461
  br label %if_x_108
if_e_107:
  br label %if_x_108
if_x_108:
  %r465 = load i64, ptr %r461
  %r466 = load ptr, ptr %r450
  call void @bs_dec_rc(ptr %r466)
  %r467 = load ptr, ptr %r417
  call void @bs_dec_rc(ptr %r467)
  %r468 = load ptr, ptr %r414
  call void @bs_dec_rc(ptr %r468)
  %r469 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r469)
  %r470 = load ptr, ptr %r31
  call void @bs_dec_rc(ptr %r470)
  %r471 = load ptr, ptr %r29
  call void @bs_dec_rc(ptr %r471)
  %r472 = load ptr, ptr %r27
  call void @bs_dec_rc(ptr %r472)
  %r473 = load ptr, ptr %r9
  call void @bs_dec_rc(ptr %r473)
  %r474 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r474)
  ret i64 0
if_e_101:
  br label %if_x_102
if_x_102:
  %r475 = load i64, ptr %r447
  store i64 %r475, ptr %r439
  br label %m_end_97
m_next_99:
  %r476 = getelementptr inbounds i8, ptr %r438, i64 16
  %r477 = load i64, ptr %r476
  %r478 = icmp eq i64 %r477, 0
  br i1 %r478, label %m_arm_109, label %m_next_110
m_arm_109:
  %r479 = getelementptr inbounds i8, ptr %r438, i64 24
  %r480 = load i64, ptr %r479
  %r482 = inttoptr i64 %r480 to ptr
  store ptr %r482, ptr %r481
  store i64 0, ptr %r483
  br i1 true, label %if_t_111, label %if_e_112
if_t_111:
  %r484 = load ptr, ptr %r481
  call void @bs_cli_print(ptr %r484)
  %r485 = load ptr, ptr %r417
  call void @bs_dec_rc(ptr %r485)
  %r486 = load ptr, ptr %r414
  call void @bs_dec_rc(ptr %r486)
  %r487 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r487)
  %r488 = load ptr, ptr %r31
  call void @bs_dec_rc(ptr %r488)
  %r489 = load ptr, ptr %r29
  call void @bs_dec_rc(ptr %r489)
  %r490 = load ptr, ptr %r27
  call void @bs_dec_rc(ptr %r490)
  %r491 = load ptr, ptr %r9
  call void @bs_dec_rc(ptr %r491)
  %r492 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r492)
  ret i64 1
if_e_112:
  br label %if_x_113
if_x_113:
  %r493 = load i64, ptr %r483
  store i64 %r493, ptr %r439
  br label %m_end_97
m_next_110:
  br label %m_end_97
m_end_97:
  %r494 = load i64, ptr %r439
  %r495 = load ptr, ptr %r417
  call void @bs_dec_rc(ptr %r495)
  %r496 = load ptr, ptr %r414
  call void @bs_dec_rc(ptr %r496)
  %r497 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r497)
  %r498 = load ptr, ptr %r31
  call void @bs_dec_rc(ptr %r498)
  %r499 = load ptr, ptr %r29
  call void @bs_dec_rc(ptr %r499)
  %r500 = load ptr, ptr %r27
  call void @bs_dec_rc(ptr %r500)
  %r501 = load ptr, ptr %r9
  call void @bs_dec_rc(ptr %r501)
  %r502 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r502)
  ret i64 %r494

}

define internal i64 @bs_fn_boundaries_main_bs_cmd_init(ptr %arg_name) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca ptr
  %r12 = alloca ptr
  %r18 = alloca ptr
  %r23 = alloca ptr
  %r28 = alloca ptr
  store ptr %arg_name, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fs_mkdir(ptr %r2)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = call ptr @bs_str_concat(ptr %r5, ptr @.str_93)
  %r7 = call ptr @bs_fs_mkdir(ptr %r6)
  store ptr %r7, ptr %r8
  %r9 = load ptr, ptr %r1
  %r10 = call ptr @bs_str_concat(ptr %r9, ptr @.str_201)
  %r11 = call ptr @bs_fs_mkdir(ptr %r10)
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r1
  %r14 = call ptr @bs_str_concat(ptr %r13, ptr @.str_202)
  %r15 = load ptr, ptr %r1
  %r16 = call ptr @bs_fn_core_editor_bs_scaffold_toml(ptr %r15)
  %r17 = call ptr @bs_fs_write(ptr %r14, ptr %r16)
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r1
  %r20 = call ptr @bs_str_concat(ptr %r19, ptr @.str_203)
  %r21 = call ptr @bs_fn_core_editor_bs_scaffold_core_bs()
  %r22 = call ptr @bs_fs_write(ptr %r20, ptr %r21)
  store ptr %r22, ptr %r23
  %r24 = load ptr, ptr %r1
  %r25 = call ptr @bs_str_concat(ptr %r24, ptr @.str_204)
  %r26 = call ptr @bs_fn_core_editor_bs_scaffold_main_bs()
  %r27 = call ptr @bs_fs_write(ptr %r25, ptr %r26)
  store ptr %r27, ptr %r28
  %r29 = load ptr, ptr %r1
  %r30 = call ptr @bs_str_concat(ptr @.str_205, ptr %r29)
  %r31 = call ptr @bs_str_concat(ptr %r30, ptr @.str_54)
  call void @bs_cli_print(ptr %r31)
  %r32 = load ptr, ptr %r28
  call void @bs_dec_rc(ptr %r32)
  %r33 = load ptr, ptr %r23
  call void @bs_dec_rc(ptr %r33)
  %r34 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r34)
  %r35 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r35)
  %r36 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r36)
  %r37 = load ptr, ptr %r4
  call void @bs_dec_rc(ptr %r37)
  ret i64 0

}

define internal i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %arg_root, ptr %arg_raw, i1 %arg_strict, i1 %arg_do_run, i1 %arg_as_json) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r4 = alloca i1
  %r5 = alloca i1
  %r8 = alloca ptr
  %r9 = alloca i64
  %r12 = alloca ptr
  %r19 = alloca i64
  %r20 = alloca ptr
  %r31 = alloca i64
  %r37 = alloca ptr
  %r48 = alloca ptr
  %r52 = alloca ptr
  %r65 = alloca i64
  %r70 = alloca ptr
  %r76 = alloca i64
  %r84 = alloca ptr
  %r92 = alloca ptr
  %r96 = alloca ptr
  %r102 = alloca ptr
  %r107 = alloca ptr
  %r117 = alloca ptr
  %r121 = alloca ptr
  %r139 = alloca i64
  %r144 = alloca ptr
  %r150 = alloca i64
  %r165 = alloca ptr
  %r169 = alloca ptr
  %r172 = alloca ptr
  %r179 = alloca i64
  %r180 = alloca ptr
  %r189 = alloca ptr
  %r195 = alloca ptr
  %r200 = alloca ptr
  %r205 = alloca ptr
  %r211 = alloca i64
  %r215 = alloca ptr
  %r235 = alloca i64
  %r240 = alloca ptr
  %r246 = alloca i64
  %r254 = alloca ptr
  %r262 = alloca ptr
  %r266 = alloca ptr
  %r272 = alloca ptr
  %r277 = alloca ptr
  %r283 = alloca ptr
  %r306 = alloca ptr
  %r311 = alloca ptr
  %r314 = alloca ptr
  %r317 = alloca ptr
  %r321 = alloca ptr
  %r327 = alloca i64
  %r329 = alloca i64
  %r347 = alloca i64
  %r348 = alloca ptr
  %r368 = alloca i64
  %r371 = alloca i64
  %r381 = alloca i64
  %r389 = alloca ptr
  %r395 = alloca i64
  %r398 = alloca i64
  %r411 = alloca i64
  %r417 = alloca ptr
  %r419 = alloca i64
  %r421 = alloca i64
  %r424 = alloca ptr
  %r449 = alloca ptr
  %r451 = alloca i64
  %r466 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_raw, ptr %r2
  store i1 %arg_strict, ptr %r3
  store i1 %arg_do_run, ptr %r4
  store i1 %arg_as_json, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = call ptr @bs_fn_core_editor_bs_parse_apply_ops(ptr %r6)
  store ptr %r7, ptr %r8
  store i64 0, ptr %r9
  %r10 = load ptr, ptr %r1
  %r11 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r10)
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r8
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
  %r27 = getelementptr inbounds i8, ptr %r26, i64 16
  %r28 = load ptr, ptr %r27
  %r29 = call i8 @bs_str_eq(ptr %r28, ptr @.str_206)
  %r30 = icmp ne i8 %r29, 0
  store i64 0, ptr %r31
  br i1 %r30, label %if_t_5, label %if_e_6
if_t_5:
  %r32 = load ptr, ptr %r1
  %r33 = load ptr, ptr %r20
  %r34 = getelementptr inbounds i8, ptr %r33, i64 24
  %r35 = load ptr, ptr %r34
  %r36 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r32, ptr %r35)
  store ptr %r36, ptr %r37
  %r38 = load ptr, ptr %r20
  %r39 = getelementptr inbounds i8, ptr %r38, i64 24
  %r40 = load ptr, ptr %r39
  %r41 = load ptr, ptr %r20
  %r42 = getelementptr inbounds i8, ptr %r41, i64 40
  %r43 = load ptr, ptr %r42
  %r44 = call ptr @bs_str_trim(ptr %r43)
  %r45 = call ptr @bs_str_concat(ptr %r44, ptr @.str_39)
  %r46 = load ptr, ptr %r12
  %r47 = call ptr @bs_fn_core_editor_bs_auto_imports_for(ptr %r40, ptr %r45, ptr %r46)
  store ptr %r47, ptr %r48
  %r49 = load ptr, ptr %r37
  %r50 = load ptr, ptr %r48
  %r51 = call ptr @bs_fs_write(ptr %r49, ptr %r50)
  store ptr %r51, ptr %r52
  %r53 = load i64, ptr %r9
  %r54 = add i64 %r53, 1
  store i64 %r54, ptr %r9
  %r55 = load ptr, ptr %r1
  %r56 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r55)
  store ptr %r56, ptr %r12
  %r57 = load ptr, ptr %r52
  call void @bs_dec_rc(ptr %r57)
  %r58 = load ptr, ptr %r48
  call void @bs_dec_rc(ptr %r58)
  %r59 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r59)
  store i64 0, ptr %r31
  br label %if_x_7
if_e_6:
  %r60 = load ptr, ptr %r20
  %r61 = getelementptr inbounds i8, ptr %r60, i64 16
  %r62 = load ptr, ptr %r61
  %r63 = call i8 @bs_str_eq(ptr %r62, ptr @.str_207)
  %r64 = icmp ne i8 %r63, 0
  store i64 0, ptr %r65
  br i1 %r64, label %if_t_8, label %if_e_9
if_t_8:
  %r66 = load ptr, ptr %r20
  %r67 = getelementptr inbounds i8, ptr %r66, i64 24
  %r68 = load ptr, ptr %r67
  %r69 = call ptr @bs_str_split(ptr %r68, ptr @.str_189)
  store ptr %r69, ptr %r70
  %r71 = load ptr, ptr %r70
  %r72 = getelementptr inbounds i8, ptr %r71, i64 12
  %r73 = load i32, ptr %r72
  %r74 = zext i32 %r73 to i64
  %r75 = icmp sge i64 %r74, 2
  store i64 0, ptr %r76
  br i1 %r75, label %if_t_11, label %if_e_12
if_t_11:
  %r77 = load ptr, ptr %r70
  %r78 = getelementptr inbounds i8, ptr %r77, i64 24
  %r79 = load ptr, ptr %r78
  %r80 = getelementptr inbounds i64, ptr %r79, i64 0
  %r81 = load i64, ptr %r80
  %r82 = inttoptr i64 %r81 to ptr
  %r83 = call ptr @bs_str_trim(ptr %r82)
  store ptr %r83, ptr %r84
  %r85 = load ptr, ptr %r70
  %r86 = getelementptr inbounds i8, ptr %r85, i64 24
  %r87 = load ptr, ptr %r86
  %r88 = getelementptr inbounds i64, ptr %r87, i64 1
  %r89 = load i64, ptr %r88
  %r90 = inttoptr i64 %r89 to ptr
  %r91 = call ptr @bs_str_trim(ptr %r90)
  store ptr %r91, ptr %r92
  %r93 = load ptr, ptr %r1
  %r94 = load ptr, ptr %r84
  %r95 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r93, ptr %r94)
  store ptr %r95, ptr %r96
  %r97 = load ptr, ptr %r96
  %r98 = call ptr @bs_fs_read(ptr %r97)
  %r99 = getelementptr inbounds i8, ptr %r98, i64 16
  %r100 = load i64, ptr %r99
  %r101 = icmp eq i64 %r100, 0
  br i1 %r101, label %coal_fb_14, label %coal_ok_15
coal_fb_14:
  store ptr @.str_4, ptr %r102
  br label %coal_end_16
coal_ok_15:
  %r103 = getelementptr inbounds i8, ptr %r98, i64 24
  %r104 = load i64, ptr %r103
  %r105 = inttoptr i64 %r104 to ptr
  store ptr %r105, ptr %r102
  br label %coal_end_16
coal_end_16:
  %r106 = load ptr, ptr %r102
  store ptr %r106, ptr %r107
  call void @bs_inc_rc(ptr %r106)
  %r108 = load ptr, ptr %r84
  %r109 = load ptr, ptr %r107
  %r110 = load ptr, ptr %r92
  %r111 = load ptr, ptr %r20
  %r112 = getelementptr inbounds i8, ptr %r111, i64 40
  %r113 = load ptr, ptr %r112
  %r114 = call ptr @bs_fn_core_editor_bs_splice_put(ptr %r109, ptr %r110, ptr %r113)
  %r115 = load ptr, ptr %r12
  %r116 = call ptr @bs_fn_core_editor_bs_auto_imports_for(ptr %r108, ptr %r114, ptr %r115)
  store ptr %r116, ptr %r117
  %r118 = load ptr, ptr %r96
  %r119 = load ptr, ptr %r117
  %r120 = call ptr @bs_fs_write(ptr %r118, ptr %r119)
  store ptr %r120, ptr %r121
  %r122 = load i64, ptr %r9
  %r123 = add i64 %r122, 1
  store i64 %r123, ptr %r9
  %r124 = load ptr, ptr %r1
  %r125 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r124)
  store ptr %r125, ptr %r12
  %r126 = load ptr, ptr %r121
  call void @bs_dec_rc(ptr %r126)
  %r127 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r127)
  %r128 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r128)
  %r129 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r129)
  %r130 = load ptr, ptr %r92
  call void @bs_dec_rc(ptr %r130)
  %r131 = load ptr, ptr %r84
  call void @bs_dec_rc(ptr %r131)
  store i64 0, ptr %r76
  br label %if_x_13
if_e_12:
  br label %if_x_13
if_x_13:
  %r132 = load i64, ptr %r76
  %r133 = load ptr, ptr %r70
  call void @bs_dec_rc(ptr %r133)
  store i64 %r132, ptr %r65
  br label %if_x_10
if_e_9:
  %r134 = load ptr, ptr %r20
  %r135 = getelementptr inbounds i8, ptr %r134, i64 16
  %r136 = load ptr, ptr %r135
  %r137 = call i8 @bs_str_eq(ptr %r136, ptr @.str_208)
  %r138 = icmp ne i8 %r137, 0
  store i64 0, ptr %r139
  br i1 %r138, label %if_t_17, label %if_e_18
if_t_17:
  %r140 = load ptr, ptr %r20
  %r141 = getelementptr inbounds i8, ptr %r140, i64 24
  %r142 = load ptr, ptr %r141
  %r143 = call ptr @bs_str_split(ptr %r142, ptr @.str_189)
  store ptr %r143, ptr %r144
  %r145 = load ptr, ptr %r144
  %r146 = getelementptr inbounds i8, ptr %r145, i64 12
  %r147 = load i32, ptr %r146
  %r148 = zext i32 %r147 to i64
  %r149 = icmp sge i64 %r148, 2
  store i64 0, ptr %r150
  br i1 %r149, label %if_t_20, label %if_e_21
if_t_20:
  %r151 = load ptr, ptr %r144
  %r152 = getelementptr inbounds i8, ptr %r151, i64 24
  %r153 = load ptr, ptr %r152
  %r154 = getelementptr inbounds i64, ptr %r153, i64 1
  %r155 = load i64, ptr %r154
  %r156 = inttoptr i64 %r155 to ptr
  %r157 = call ptr @bs_str_trim(ptr %r156)
  %r158 = ptrtoint ptr %r157 to i64
  store i64 %r158, ptr %r150
  br label %if_x_22
if_e_21:
  %r159 = load ptr, ptr %r20
  %r160 = getelementptr inbounds i8, ptr %r159, i64 24
  %r161 = load ptr, ptr %r160
  call void @bs_inc_rc(ptr %r161)
  %r162 = ptrtoint ptr %r161 to i64
  store i64 %r162, ptr %r150
  br label %if_x_22
if_x_22:
  %r163 = load i64, ptr %r150
  %r164 = inttoptr i64 %r163 to ptr
  store ptr %r164, ptr %r165
  call void @bs_inc_rc(ptr %r164)
  %r166 = load ptr, ptr %r20
  %r167 = getelementptr inbounds i8, ptr %r166, i64 32
  %r168 = load ptr, ptr %r167
  store ptr %r168, ptr %r169
  call void @bs_inc_rc(ptr %r168)
  %r170 = load ptr, ptr %r1
  %r171 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r170, ptr @.str_4)
  store ptr %r171, ptr %r172
  %r173 = load ptr, ptr %r172
  %r174 = getelementptr inbounds i8, ptr %r173, i64 12
  %r175 = load i32, ptr %r174
  %r176 = zext i32 %r175 to i64
  %r177 = getelementptr inbounds i8, ptr %r173, i64 24
  %r178 = load ptr, ptr %r177
  store i64 0, ptr %r179
  br label %f_c_23
f_c_23:
  %r181 = load i64, ptr %r179
  %r182 = icmp slt i64 %r181, %r176
  br i1 %r182, label %f_b_24, label %f_e_26
f_b_24:
  %r183 = getelementptr inbounds i64, ptr %r178, i64 %r181
  %r184 = load i64, ptr %r183
  %r185 = inttoptr i64 %r184 to ptr
  store ptr %r185, ptr %r180
  %r186 = load ptr, ptr %r1
  %r187 = load ptr, ptr %r180
  %r188 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r186, ptr %r187)
  store ptr %r188, ptr %r189
  %r190 = load ptr, ptr %r189
  %r191 = call ptr @bs_fs_read(ptr %r190)
  %r192 = getelementptr inbounds i8, ptr %r191, i64 16
  %r193 = load i64, ptr %r192
  %r194 = icmp eq i64 %r193, 0
  br i1 %r194, label %coal_fb_27, label %coal_ok_28
coal_fb_27:
  store ptr @.str_4, ptr %r195
  br label %coal_end_29
coal_ok_28:
  %r196 = getelementptr inbounds i8, ptr %r191, i64 24
  %r197 = load i64, ptr %r196
  %r198 = inttoptr i64 %r197 to ptr
  store ptr %r198, ptr %r195
  br label %coal_end_29
coal_end_29:
  %r199 = load ptr, ptr %r195
  store ptr %r199, ptr %r200
  call void @bs_inc_rc(ptr %r199)
  %r201 = load ptr, ptr %r200
  %r202 = load ptr, ptr %r165
  %r203 = load ptr, ptr %r169
  %r204 = call ptr @bs_fn_core_editor_bs_rename_in_source(ptr %r201, ptr %r202, ptr %r203)
  store ptr %r204, ptr %r205
  %r206 = load ptr, ptr %r205
  %r207 = load ptr, ptr %r200
  %r208 = call i8 @bs_str_eq(ptr %r206, ptr %r207)
  %r209 = icmp ne i8 %r208, 0
  %r210 = xor i1 %r209, true
  store i64 0, ptr %r211
  br i1 %r210, label %if_t_30, label %if_e_31
if_t_30:
  %r212 = load ptr, ptr %r189
  %r213 = load ptr, ptr %r205
  %r214 = call ptr @bs_fs_write(ptr %r212, ptr %r213)
  store ptr %r214, ptr %r215
  %r216 = load ptr, ptr %r215
  call void @bs_dec_rc(ptr %r216)
  store i64 0, ptr %r211
  br label %if_x_32
if_e_31:
  br label %if_x_32
if_x_32:
  %r217 = load i64, ptr %r211
  %r218 = load ptr, ptr %r205
  call void @bs_dec_rc(ptr %r218)
  %r219 = load ptr, ptr %r200
  call void @bs_dec_rc(ptr %r219)
  %r220 = load ptr, ptr %r189
  call void @bs_dec_rc(ptr %r220)
  br label %f_s_25
f_s_25:
  %r221 = add i64 %r181, 1
  store i64 %r221, ptr %r179
  br label %f_c_23
f_e_26:
  %r222 = load i64, ptr %r9
  %r223 = add i64 %r222, 1
  store i64 %r223, ptr %r9
  %r224 = load ptr, ptr %r1
  %r225 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r224)
  store ptr %r225, ptr %r12
  %r226 = load ptr, ptr %r172
  call void @bs_dec_rc(ptr %r226)
  %r227 = load ptr, ptr %r169
  call void @bs_dec_rc(ptr %r227)
  %r228 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r228)
  %r229 = load ptr, ptr %r144
  call void @bs_dec_rc(ptr %r229)
  store i64 0, ptr %r139
  br label %if_x_19
if_e_18:
  %r230 = load ptr, ptr %r20
  %r231 = getelementptr inbounds i8, ptr %r230, i64 16
  %r232 = load ptr, ptr %r231
  %r233 = call i8 @bs_str_eq(ptr %r232, ptr @.str_209)
  %r234 = icmp ne i8 %r233, 0
  store i64 0, ptr %r235
  br i1 %r234, label %if_t_33, label %if_e_34
if_t_33:
  %r236 = load ptr, ptr %r20
  %r237 = getelementptr inbounds i8, ptr %r236, i64 24
  %r238 = load ptr, ptr %r237
  %r239 = call ptr @bs_str_split(ptr %r238, ptr @.str_189)
  store ptr %r239, ptr %r240
  %r241 = load ptr, ptr %r240
  %r242 = getelementptr inbounds i8, ptr %r241, i64 12
  %r243 = load i32, ptr %r242
  %r244 = zext i32 %r243 to i64
  %r245 = icmp sge i64 %r244, 2
  store i64 0, ptr %r246
  br i1 %r245, label %if_t_36, label %if_e_37
if_t_36:
  %r247 = load ptr, ptr %r240
  %r248 = getelementptr inbounds i8, ptr %r247, i64 24
  %r249 = load ptr, ptr %r248
  %r250 = getelementptr inbounds i64, ptr %r249, i64 0
  %r251 = load i64, ptr %r250
  %r252 = inttoptr i64 %r251 to ptr
  %r253 = call ptr @bs_str_trim(ptr %r252)
  store ptr %r253, ptr %r254
  %r255 = load ptr, ptr %r240
  %r256 = getelementptr inbounds i8, ptr %r255, i64 24
  %r257 = load ptr, ptr %r256
  %r258 = getelementptr inbounds i64, ptr %r257, i64 1
  %r259 = load i64, ptr %r258
  %r260 = inttoptr i64 %r259 to ptr
  %r261 = call ptr @bs_str_trim(ptr %r260)
  store ptr %r261, ptr %r262
  %r263 = load ptr, ptr %r1
  %r264 = load ptr, ptr %r254
  %r265 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r263, ptr %r264)
  store ptr %r265, ptr %r266
  %r267 = load ptr, ptr %r266
  %r268 = call ptr @bs_fs_read(ptr %r267)
  %r269 = getelementptr inbounds i8, ptr %r268, i64 16
  %r270 = load i64, ptr %r269
  %r271 = icmp eq i64 %r270, 0
  br i1 %r271, label %coal_fb_39, label %coal_ok_40
coal_fb_39:
  store ptr @.str_4, ptr %r272
  br label %coal_end_41
coal_ok_40:
  %r273 = getelementptr inbounds i8, ptr %r268, i64 24
  %r274 = load i64, ptr %r273
  %r275 = inttoptr i64 %r274 to ptr
  store ptr %r275, ptr %r272
  br label %coal_end_41
coal_end_41:
  %r276 = load ptr, ptr %r272
  store ptr %r276, ptr %r277
  call void @bs_inc_rc(ptr %r276)
  %r278 = load ptr, ptr %r266
  %r279 = load ptr, ptr %r277
  %r280 = load ptr, ptr %r262
  %r281 = call ptr @bs_fn_core_editor_bs_splice_rm(ptr %r279, ptr %r280)
  %r282 = call ptr @bs_fs_write(ptr %r278, ptr %r281)
  store ptr %r282, ptr %r283
  %r284 = load i64, ptr %r9
  %r285 = add i64 %r284, 1
  store i64 %r285, ptr %r9
  %r286 = load ptr, ptr %r1
  %r287 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r286)
  store ptr %r287, ptr %r12
  %r288 = load ptr, ptr %r283
  call void @bs_dec_rc(ptr %r288)
  %r289 = load ptr, ptr %r277
  call void @bs_dec_rc(ptr %r289)
  %r290 = load ptr, ptr %r266
  call void @bs_dec_rc(ptr %r290)
  %r291 = load ptr, ptr %r262
  call void @bs_dec_rc(ptr %r291)
  %r292 = load ptr, ptr %r254
  call void @bs_dec_rc(ptr %r292)
  store i64 0, ptr %r246
  br label %if_x_38
if_e_37:
  br label %if_x_38
if_x_38:
  %r293 = load i64, ptr %r246
  %r294 = load ptr, ptr %r240
  call void @bs_dec_rc(ptr %r294)
  store i64 %r293, ptr %r235
  br label %if_x_35
if_e_34:
  br label %if_x_35
if_x_35:
  %r295 = load i64, ptr %r235
  store i64 %r295, ptr %r139
  br label %if_x_19
if_x_19:
  %r296 = load i64, ptr %r139
  store i64 %r296, ptr %r65
  br label %if_x_10
if_x_10:
  %r297 = load i64, ptr %r65
  store i64 %r297, ptr %r31
  br label %if_x_7
if_x_7:
  %r298 = load i64, ptr %r31
  br label %f_s_3
f_s_3:
  %r299 = add i64 %r21, 1
  store i64 %r299, ptr %r19
  br label %f_c_1
f_e_4:
  %r300 = load ptr, ptr %r1
  %r301 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r300, ptr @.str_55)
  %r302 = call ptr @bs_fs_read(ptr %r301)
  %r303 = getelementptr inbounds i8, ptr %r302, i64 16
  %r304 = load i64, ptr %r303
  %r305 = icmp eq i64 %r304, 0
  br i1 %r305, label %coal_fb_42, label %coal_ok_43
coal_fb_42:
  store ptr @.str_4, ptr %r306
  br label %coal_end_44
coal_ok_43:
  %r307 = getelementptr inbounds i8, ptr %r302, i64 24
  %r308 = load i64, ptr %r307
  %r309 = inttoptr i64 %r308 to ptr
  store ptr %r309, ptr %r306
  br label %coal_end_44
coal_end_44:
  %r310 = load ptr, ptr %r306
  store ptr %r310, ptr %r311
  call void @bs_inc_rc(ptr %r310)
  %r312 = load ptr, ptr %r311
  %r313 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r312)
  store ptr %r313, ptr %r314
  %r315 = load ptr, ptr %r1
  %r316 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r315)
  store ptr %r316, ptr %r317
  %r318 = load ptr, ptr %r314
  %r319 = load ptr, ptr %r317
  %r320 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r318, ptr %r319)
  store ptr %r320, ptr %r321
  %r322 = load ptr, ptr %r321
  %r323 = getelementptr inbounds i8, ptr %r322, i64 12
  %r324 = load i32, ptr %r323
  %r325 = zext i32 %r324 to i64
  %r326 = icmp sgt i64 %r325, 0
  store i64 0, ptr %r327
  br i1 %r326, label %if_t_45, label %if_e_46
if_t_45:
  %r328 = load i1, ptr %r5
  store i64 0, ptr %r329
  br i1 %r328, label %if_t_48, label %if_e_49
if_t_48:
  %r330 = load i64, ptr %r9
  %r331 = call ptr @bs_int_to_str(i64 %r330)
  %r332 = call ptr @bs_str_concat(ptr @.str_210, ptr %r331)
  %r333 = call ptr @bs_str_concat(ptr %r332, ptr @.str_211)
  %r334 = load ptr, ptr %r321
  %r335 = getelementptr inbounds i8, ptr %r334, i64 12
  %r336 = load i32, ptr %r335
  %r337 = zext i32 %r336 to i64
  %r338 = call ptr @bs_int_to_str(i64 %r337)
  %r339 = call ptr @bs_str_concat(ptr %r333, ptr %r338)
  %r340 = call ptr @bs_str_concat(ptr %r339, ptr @.str_148)
  call void @bs_cli_print(ptr %r340)
  store i64 0, ptr %r329
  br label %if_x_50
if_e_49:
  %r341 = load ptr, ptr %r321
  %r342 = getelementptr inbounds i8, ptr %r341, i64 12
  %r343 = load i32, ptr %r342
  %r344 = zext i32 %r343 to i64
  %r345 = getelementptr inbounds i8, ptr %r341, i64 24
  %r346 = load ptr, ptr %r345
  store i64 0, ptr %r347
  br label %f_c_51
f_c_51:
  %r349 = load i64, ptr %r347
  %r350 = icmp slt i64 %r349, %r344
  br i1 %r350, label %f_b_52, label %f_e_54
f_b_52:
  %r351 = getelementptr inbounds i64, ptr %r346, i64 %r349
  %r352 = load i64, ptr %r351
  %r353 = inttoptr i64 %r352 to ptr
  store ptr %r353, ptr %r348
  %r354 = load ptr, ptr %r348
  %r355 = call ptr @bs_str_concat(ptr @.str_128, ptr %r354)
  call void @bs_cli_print(ptr %r355)
  br label %f_s_53
f_s_53:
  %r356 = add i64 %r349, 1
  store i64 %r356, ptr %r347
  br label %f_c_51
f_e_54:
  store i64 0, ptr %r329
  br label %if_x_50
if_x_50:
  %r357 = load i64, ptr %r329
  %r358 = load ptr, ptr %r321
  call void @bs_dec_rc(ptr %r358)
  %r359 = load ptr, ptr %r317
  call void @bs_dec_rc(ptr %r359)
  %r360 = load ptr, ptr %r314
  call void @bs_dec_rc(ptr %r360)
  %r361 = load ptr, ptr %r311
  call void @bs_dec_rc(ptr %r361)
  %r362 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r362)
  %r363 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r363)
  ret i64 1
if_e_46:
  br label %if_x_47
if_x_47:
  %r364 = load i64, ptr %r327
  %r365 = load ptr, ptr %r1
  %r366 = load i1, ptr %r5
  %r367 = call i64 @bs_fn_boundaries_main_bs_run_native_tests(ptr %r365, ptr @.str_4, i1 %r366, i1 false)
  store i64 %r367, ptr %r368
  %r369 = load i64, ptr %r368
  %r370 = icmp ne i64 %r369, 0
  store i64 0, ptr %r371
  br i1 %r370, label %if_t_55, label %if_e_56
if_t_55:
  %r372 = load i64, ptr %r368
  %r373 = load ptr, ptr %r321
  call void @bs_dec_rc(ptr %r373)
  %r374 = load ptr, ptr %r317
  call void @bs_dec_rc(ptr %r374)
  %r375 = load ptr, ptr %r314
  call void @bs_dec_rc(ptr %r375)
  %r376 = load ptr, ptr %r311
  call void @bs_dec_rc(ptr %r376)
  %r377 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r377)
  %r378 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r378)
  ret i64 %r372
if_e_56:
  br label %if_x_57
if_x_57:
  %r379 = load i64, ptr %r371
  %r380 = load i1, ptr %r4
  store i64 0, ptr %r381
  br i1 %r380, label %if_t_58, label %if_e_59
if_t_58:
  %r382 = load ptr, ptr %r1
  %r383 = load ptr, ptr %r314
  %r384 = getelementptr inbounds i8, ptr %r383, i64 16
  %r385 = load ptr, ptr %r384
  %r386 = call ptr @bs_str_concat(ptr @.str_212, ptr %r385)
  %r387 = call ptr @bs_str_concat(ptr %r386, ptr @.str_213)
  %r388 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r382, ptr %r387)
  store ptr %r388, ptr %r389
  %r390 = load ptr, ptr %r1
  %r391 = load ptr, ptr %r314
  %r392 = load ptr, ptr %r317
  %r393 = load ptr, ptr %r389
  %r394 = call i64 @bs_fn_boundaries_main_bs_build_project_with_mods(ptr %r390, ptr %r391, ptr %r392, ptr %r393, ptr @.str_214, i1 false, i1 false, i1 false, ptr @.str_4, ptr @.str_4)
  store i64 %r394, ptr %r395
  %r396 = load i64, ptr %r395
  %r397 = icmp ne i64 %r396, 0
  store i64 0, ptr %r398
  br i1 %r397, label %if_t_61, label %if_e_62
if_t_61:
  %r399 = load i64, ptr %r395
  %r400 = load ptr, ptr %r389
  call void @bs_dec_rc(ptr %r400)
  %r401 = load ptr, ptr %r321
  call void @bs_dec_rc(ptr %r401)
  %r402 = load ptr, ptr %r317
  call void @bs_dec_rc(ptr %r402)
  %r403 = load ptr, ptr %r314
  call void @bs_dec_rc(ptr %r403)
  %r404 = load ptr, ptr %r311
  call void @bs_dec_rc(ptr %r404)
  %r405 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r405)
  %r406 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r406)
  ret i64 %r399
if_e_62:
  br label %if_x_63
if_x_63:
  %r407 = load i64, ptr %r398
  %r408 = load ptr, ptr %r389
  %r409 = call ptr @bs_list_alloc(i64 0)
  %r410 = call ptr @bs_proc_exec(ptr %r408, ptr %r409)
  store i64 0, ptr %r411
  %r412 = getelementptr inbounds i8, ptr %r410, i64 16
  %r413 = load i64, ptr %r412
  %r414 = icmp eq i64 %r413, 1
  br i1 %r414, label %m_arm_65, label %m_next_66
m_arm_65:
  %r415 = getelementptr inbounds i8, ptr %r410, i64 24
  %r416 = load i64, ptr %r415
  %r418 = inttoptr i64 %r416 to ptr
  store ptr %r418, ptr %r417
  store i64 0, ptr %r419
  br i1 true, label %if_t_67, label %if_e_68
if_t_67:
  %r420 = load i1, ptr %r5
  store i64 0, ptr %r421
  br i1 %r420, label %if_t_70, label %if_e_71
if_t_70:
  %r422 = load ptr, ptr %r417
  %r423 = call ptr @bs_json_escape(ptr %r422)
  store ptr %r423, ptr %r424
  %r425 = load i64, ptr %r9
  %r426 = call ptr @bs_int_to_str(i64 %r425)
  %r427 = call ptr @bs_str_concat(ptr @.str_215, ptr %r426)
  %r428 = call ptr @bs_str_concat(ptr %r427, ptr @.str_216)
  %r429 = load ptr, ptr %r424
  %r430 = call ptr @bs_str_concat(ptr %r428, ptr %r429)
  %r431 = call ptr @bs_str_concat(ptr %r430, ptr @.str_217)
  call void @bs_cli_print(ptr %r431)
  %r432 = load ptr, ptr %r424
  call void @bs_dec_rc(ptr %r432)
  store i64 0, ptr %r421
  br label %if_x_72
if_e_71:
  %r433 = load ptr, ptr %r417
  %r434 = call ptr @bs_str_trim(ptr %r433)
  call void @bs_cli_print(ptr %r434)
  store i64 0, ptr %r421
  br label %if_x_72
if_x_72:
  %r435 = load i64, ptr %r421
  %r436 = load ptr, ptr %r389
  call void @bs_dec_rc(ptr %r436)
  %r437 = load ptr, ptr %r321
  call void @bs_dec_rc(ptr %r437)
  %r438 = load ptr, ptr %r317
  call void @bs_dec_rc(ptr %r438)
  %r439 = load ptr, ptr %r314
  call void @bs_dec_rc(ptr %r439)
  %r440 = load ptr, ptr %r311
  call void @bs_dec_rc(ptr %r440)
  %r441 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r441)
  %r442 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r442)
  ret i64 0
if_e_68:
  br label %if_x_69
if_x_69:
  %r443 = load i64, ptr %r419
  store i64 %r443, ptr %r411
  br label %m_end_64
m_next_66:
  %r444 = getelementptr inbounds i8, ptr %r410, i64 16
  %r445 = load i64, ptr %r444
  %r446 = icmp eq i64 %r445, 0
  br i1 %r446, label %m_arm_73, label %m_next_74
m_arm_73:
  %r447 = getelementptr inbounds i8, ptr %r410, i64 24
  %r448 = load i64, ptr %r447
  %r450 = inttoptr i64 %r448 to ptr
  store ptr %r450, ptr %r449
  store i64 0, ptr %r451
  br i1 true, label %if_t_75, label %if_e_76
if_t_75:
  %r452 = load ptr, ptr %r449
  %r453 = call ptr @bs_str_concat(ptr @.str_218, ptr %r452)
  call void @bs_cli_print(ptr %r453)
  %r454 = load ptr, ptr %r389
  call void @bs_dec_rc(ptr %r454)
  %r455 = load ptr, ptr %r321
  call void @bs_dec_rc(ptr %r455)
  %r456 = load ptr, ptr %r317
  call void @bs_dec_rc(ptr %r456)
  %r457 = load ptr, ptr %r314
  call void @bs_dec_rc(ptr %r457)
  %r458 = load ptr, ptr %r311
  call void @bs_dec_rc(ptr %r458)
  %r459 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r459)
  %r460 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r460)
  ret i64 1
if_e_76:
  br label %if_x_77
if_x_77:
  %r461 = load i64, ptr %r451
  store i64 %r461, ptr %r411
  br label %m_end_64
m_next_74:
  br label %m_end_64
m_end_64:
  %r462 = load i64, ptr %r411
  %r463 = load ptr, ptr %r389
  call void @bs_dec_rc(ptr %r463)
  store i64 %r462, ptr %r381
  br label %if_x_60
if_e_59:
  br label %if_x_60
if_x_60:
  %r464 = load i64, ptr %r381
  %r465 = load i1, ptr %r5
  store i64 0, ptr %r466
  br i1 %r465, label %if_t_78, label %if_e_79
if_t_78:
  %r467 = load i64, ptr %r9
  %r468 = call ptr @bs_int_to_str(i64 %r467)
  %r469 = call ptr @bs_str_concat(ptr @.str_215, ptr %r468)
  %r470 = call ptr @bs_str_concat(ptr %r469, ptr @.str_148)
  call void @bs_cli_print(ptr %r470)
  store i64 0, ptr %r466
  br label %if_x_80
if_e_79:
  %r471 = load i64, ptr %r9
  %r472 = call ptr @bs_int_to_str(i64 %r471)
  %r473 = call ptr @bs_str_concat(ptr @.str_219, ptr %r472)
  %r474 = call ptr @bs_str_concat(ptr %r473, ptr @.str_220)
  call void @bs_cli_print(ptr %r474)
  store i64 0, ptr %r466
  br label %if_x_80
if_x_80:
  %r475 = load i64, ptr %r466
  %r476 = load ptr, ptr %r321
  call void @bs_dec_rc(ptr %r476)
  %r477 = load ptr, ptr %r317
  call void @bs_dec_rc(ptr %r477)
  %r478 = load ptr, ptr %r314
  call void @bs_dec_rc(ptr %r478)
  %r479 = load ptr, ptr %r311
  call void @bs_dec_rc(ptr %r479)
  %r480 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r480)
  %r481 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r481)
  ret i64 0

}

define internal i64 @bs_fn_boundaries_main_bs_print_help() {
entry:
  %r2 = alloca ptr
  %r1 = call ptr @bs_pkg_version()
  store ptr %r1, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = call ptr @bs_str_concat(ptr @.str_221, ptr %r3)
  %r5 = call ptr @bs_str_concat(ptr %r4, ptr @.str_222)
  call void @bs_cli_print(ptr %r5)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_223)
  call void @bs_cli_print(ptr @.str_224)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_225)
  call void @bs_cli_print(ptr @.str_226)
  call void @bs_cli_print(ptr @.str_227)
  call void @bs_cli_print(ptr @.str_228)
  call void @bs_cli_print(ptr @.str_229)
  call void @bs_cli_print(ptr @.str_230)
  call void @bs_cli_print(ptr @.str_231)
  call void @bs_cli_print(ptr @.str_232)
  call void @bs_cli_print(ptr @.str_233)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_234)
  call void @bs_cli_print(ptr @.str_235)
  call void @bs_cli_print(ptr @.str_236)
  call void @bs_cli_print(ptr @.str_237)
  call void @bs_cli_print(ptr @.str_238)
  call void @bs_cli_print(ptr @.str_239)
  call void @bs_cli_print(ptr @.str_240)
  call void @bs_cli_print(ptr @.str_241)
  call void @bs_cli_print(ptr @.str_242)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_243)
  call void @bs_cli_print(ptr @.str_244)
  call void @bs_cli_print(ptr @.str_245)
  call void @bs_cli_print(ptr @.str_246)
  call void @bs_cli_print(ptr @.str_247)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_248)
  call void @bs_cli_print(ptr @.str_249)
  call void @bs_cli_print(ptr @.str_250)
  call void @bs_cli_print(ptr @.str_251)
  call void @bs_cli_print(ptr @.str_252)
  %r6 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r6)
  ret i64 0

}

define internal i64 @bs_fn_boundaries_main_bs_cmd_deps(ptr %arg_root, i1 %arg_frozen, i1 %arg_do_update) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i1
  %r3 = alloca i1
  %r10 = alloca ptr
  %r15 = alloca ptr
  %r18 = alloca ptr
  %r27 = alloca i64
  %r36 = alloca ptr
  %r42 = alloca i64
  %r48 = alloca i64
  %r55 = alloca ptr
  %r60 = alloca ptr
  %r64 = alloca i64
  %r72 = alloca ptr
  %r73 = alloca i64
  %r80 = alloca i64
  %r81 = alloca ptr
  %r95 = alloca i64
  %r111 = alloca ptr
  %r116 = alloca ptr
  %r124 = alloca i64
  %r146 = alloca i64
  %r171 = alloca ptr
  %r178 = alloca i64
  %r179 = alloca ptr
  %r185 = alloca ptr
  %r191 = alloca i64
  %r207 = alloca i64
  %r213 = alloca ptr
  %r215 = alloca i64
  %r224 = alloca ptr
  %r226 = alloca i64
  %r234 = alloca i64
  %r260 = alloca ptr
  %r285 = alloca ptr
  store ptr %arg_root, ptr %r1
  store i1 %arg_frozen, ptr %r2
  store i1 %arg_do_update, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r4, ptr @.str_55)
  %r6 = call ptr @bs_fs_read(ptr %r5)
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  %r8 = load i64, ptr %r7
  %r9 = icmp eq i64 %r8, 0
  br i1 %r9, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r10
  br label %coal_end_3
coal_ok_2:
  %r11 = getelementptr inbounds i8, ptr %r6, i64 24
  %r12 = load i64, ptr %r11
  %r13 = inttoptr i64 %r12 to ptr
  store ptr %r13, ptr %r10
  br label %coal_end_3
coal_end_3:
  %r14 = load ptr, ptr %r10
  store ptr %r14, ptr %r15
  call void @bs_inc_rc(ptr %r14)
  %r16 = load ptr, ptr %r15
  %r17 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r16)
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r18
  %r20 = getelementptr inbounds i8, ptr %r19, i64 112
  %r21 = load ptr, ptr %r20
  %r22 = call ptr @bs_map_keys(ptr %r21)
  %r23 = getelementptr inbounds i8, ptr %r22, i64 12
  %r24 = load i32, ptr %r23
  %r25 = zext i32 %r24 to i64
  %r26 = icmp eq i64 %r25, 0
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_4, label %if_e_5
if_t_4:
  call void @bs_cli_print(ptr @.str_253)
  %r28 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r28)
  %r29 = load ptr, ptr %r15
  call void @bs_dec_rc(ptr %r29)
  ret i64 0
if_e_5:
  br label %if_x_6
if_x_6:
  %r30 = load i64, ptr %r27
  %r31 = load ptr, ptr %r1
  %r32 = load i1, ptr %r3
  %r33 = call ptr @bs_map_new()
  %r34 = call ptr @bs_list_alloc(i64 0)
  %r35 = call ptr @bs_fn_boundaries_main_bs_collect_deps_rec(ptr %r31, i1 %r32, ptr %r33, ptr %r34)
  store ptr %r35, ptr %r36
  %r37 = load ptr, ptr %r36
  %r38 = getelementptr inbounds i8, ptr %r37, i64 12
  %r39 = load i32, ptr %r38
  %r40 = zext i32 %r39 to i64
  %r41 = icmp eq i64 %r40, 0
  store i64 0, ptr %r42
  br i1 %r41, label %if_t_7, label %if_e_8
if_t_7:
  call void @bs_cli_print(ptr @.str_254)
  %r43 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r43)
  %r44 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r44)
  %r45 = load ptr, ptr %r15
  call void @bs_dec_rc(ptr %r45)
  ret i64 1
if_e_8:
  br label %if_x_9
if_x_9:
  %r46 = load i64, ptr %r42
  %r47 = load i1, ptr %r2
  store i64 0, ptr %r48
  br i1 %r47, label %if_t_10, label %if_e_11
if_t_10:
  %r49 = load ptr, ptr %r1
  %r50 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r49, ptr @.str_95)
  %r51 = call ptr @bs_fs_read(ptr %r50)
  %r52 = getelementptr inbounds i8, ptr %r51, i64 16
  %r53 = load i64, ptr %r52
  %r54 = icmp eq i64 %r53, 0
  br i1 %r54, label %coal_fb_13, label %coal_ok_14
coal_fb_13:
  store ptr @.str_4, ptr %r55
  br label %coal_end_15
coal_ok_14:
  %r56 = getelementptr inbounds i8, ptr %r51, i64 24
  %r57 = load i64, ptr %r56
  %r58 = inttoptr i64 %r57 to ptr
  store ptr %r58, ptr %r55
  br label %coal_end_15
coal_end_15:
  %r59 = load ptr, ptr %r55
  store ptr %r59, ptr %r60
  call void @bs_inc_rc(ptr %r59)
  %r61 = load ptr, ptr %r60
  %r62 = call i8 @bs_str_eq(ptr %r61, ptr @.str_4)
  %r63 = icmp ne i8 %r62, 0
  store i64 0, ptr %r64
  br i1 %r63, label %if_t_16, label %if_e_17
if_t_16:
  call void @bs_cli_print(ptr @.str_255)
  %r65 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r65)
  %r66 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r66)
  %r67 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r67)
  %r68 = load ptr, ptr %r15
  call void @bs_dec_rc(ptr %r68)
  ret i64 1
if_e_17:
  br label %if_x_18
if_x_18:
  %r69 = load i64, ptr %r64
  %r70 = load ptr, ptr %r60
  %r71 = call ptr @bs_fn_boundaries_main_bs_parse_lockfile(ptr %r70)
  store ptr %r71, ptr %r72
  store i64 0, ptr %r73
  %r74 = load ptr, ptr %r36
  %r75 = getelementptr inbounds i8, ptr %r74, i64 12
  %r76 = load i32, ptr %r75
  %r77 = zext i32 %r76 to i64
  %r78 = getelementptr inbounds i8, ptr %r74, i64 24
  %r79 = load ptr, ptr %r78
  store i64 0, ptr %r80
  br label %f_c_19
f_c_19:
  %r82 = load i64, ptr %r80
  %r83 = icmp slt i64 %r82, %r77
  br i1 %r83, label %f_b_20, label %f_e_22
f_b_20:
  %r84 = getelementptr inbounds i64, ptr %r79, i64 %r82
  %r85 = load i64, ptr %r84
  %r86 = inttoptr i64 %r85 to ptr
  store ptr %r86, ptr %r81
  %r87 = load ptr, ptr %r72
  %r88 = load ptr, ptr %r81
  %r89 = getelementptr inbounds i8, ptr %r88, i64 16
  %r90 = load ptr, ptr %r89
  %r91 = call i8 @bs_map_has(ptr %r87, ptr %r90)
  %r92 = icmp ne i8 %r91, 0
  %r94 = xor i1 %r92, true
  store i64 0, ptr %r95
  br i1 %r94, label %if_t_23, label %if_e_24
if_t_23:
  %r96 = load ptr, ptr %r81
  %r97 = getelementptr inbounds i8, ptr %r96, i64 16
  %r98 = load ptr, ptr %r97
  %r99 = call ptr @bs_str_concat(ptr @.str_256, ptr %r98)
  %r100 = call ptr @bs_str_concat(ptr %r99, ptr @.str_257)
  call void @bs_cli_print(ptr %r100)
  %r101 = load i64, ptr %r73
  %r102 = add i64 %r101, 1
  store i64 %r102, ptr %r73
  store i64 0, ptr %r95
  br label %if_x_25
if_e_24:
  %r103 = load ptr, ptr %r72
  %r104 = load ptr, ptr %r81
  %r105 = getelementptr inbounds i8, ptr %r104, i64 16
  %r106 = load ptr, ptr %r105
  %r107 = call ptr @bs_map_get(ptr %r103, ptr %r106)
  %r108 = getelementptr inbounds i8, ptr %r107, i64 16
  %r109 = load i64, ptr %r108
  %r110 = icmp eq i64 %r109, 0
  br i1 %r110, label %coal_fb_26, label %coal_ok_27
coal_fb_26:
  store ptr @.str_4, ptr %r111
  br label %coal_end_28
coal_ok_27:
  %r112 = getelementptr inbounds i8, ptr %r107, i64 24
  %r113 = load i64, ptr %r112
  %r114 = inttoptr i64 %r113 to ptr
  store ptr %r114, ptr %r111
  br label %coal_end_28
coal_end_28:
  %r115 = load ptr, ptr %r111
  store ptr %r115, ptr %r116
  call void @bs_inc_rc(ptr %r115)
  %r117 = load ptr, ptr %r116
  %r118 = load ptr, ptr %r81
  %r119 = getelementptr inbounds i8, ptr %r118, i64 40
  %r120 = load ptr, ptr %r119
  %r121 = call i8 @bs_str_eq(ptr %r117, ptr %r120)
  %r122 = icmp ne i8 %r121, 0
  %r123 = xor i1 %r122, true
  store i64 0, ptr %r124
  br i1 %r123, label %if_t_29, label %if_e_30
if_t_29:
  %r125 = load ptr, ptr %r81
  %r126 = getelementptr inbounds i8, ptr %r125, i64 16
  %r127 = load ptr, ptr %r126
  %r128 = call ptr @bs_str_concat(ptr @.str_256, ptr %r127)
  %r129 = call ptr @bs_str_concat(ptr %r128, ptr @.str_258)
  %r130 = load ptr, ptr %r116
  %r131 = call ptr @bs_str_concat(ptr %r129, ptr %r130)
  %r132 = call ptr @bs_str_concat(ptr %r131, ptr @.str_259)
  %r133 = load ptr, ptr %r81
  %r134 = getelementptr inbounds i8, ptr %r133, i64 40
  %r135 = load ptr, ptr %r134
  %r136 = call ptr @bs_str_concat(ptr %r132, ptr %r135)
  %r137 = call ptr @bs_str_concat(ptr %r136, ptr @.str_127)
  call void @bs_cli_print(ptr %r137)
  %r138 = load i64, ptr %r73
  %r139 = add i64 %r138, 1
  store i64 %r139, ptr %r73
  store i64 0, ptr %r124
  br label %if_x_31
if_e_30:
  br label %if_x_31
if_x_31:
  %r140 = load i64, ptr %r124
  %r141 = load ptr, ptr %r116
  call void @bs_dec_rc(ptr %r141)
  store i64 %r140, ptr %r95
  br label %if_x_25
if_x_25:
  %r142 = load i64, ptr %r95
  br label %f_s_21
f_s_21:
  %r143 = add i64 %r82, 1
  store i64 %r143, ptr %r80
  br label %f_c_19
f_e_22:
  %r144 = load i64, ptr %r73
  %r145 = icmp sgt i64 %r144, 0
  store i64 0, ptr %r146
  br i1 %r145, label %if_t_32, label %if_e_33
if_t_32:
  %r147 = load ptr, ptr %r72
  call void @bs_dec_rc(ptr %r147)
  %r148 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r148)
  %r149 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r149)
  %r150 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r150)
  %r151 = load ptr, ptr %r15
  call void @bs_dec_rc(ptr %r151)
  ret i64 1
if_e_33:
  br label %if_x_34
if_x_34:
  %r152 = load i64, ptr %r146
  %r153 = load ptr, ptr %r36
  %r154 = getelementptr inbounds i8, ptr %r153, i64 12
  %r155 = load i32, ptr %r154
  %r156 = zext i32 %r155 to i64
  %r157 = call ptr @bs_int_to_str(i64 %r156)
  %r158 = call ptr @bs_str_concat(ptr @.str_260, ptr %r157)
  %r159 = call ptr @bs_str_concat(ptr %r158, ptr @.str_261)
  call void @bs_cli_print(ptr %r159)
  %r160 = load ptr, ptr %r72
  call void @bs_dec_rc(ptr %r160)
  %r161 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r161)
  %r162 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r162)
  %r163 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r163)
  %r164 = load ptr, ptr %r15
  call void @bs_dec_rc(ptr %r164)
  ret i64 0
if_e_11:
  br label %if_x_12
if_x_12:
  %r165 = load i64, ptr %r48
  %r166 = call ptr @bs_list_alloc(i64 1)
  %r167 = getelementptr inbounds i8, ptr %r166, i64 24
  %r168 = load ptr, ptr %r167
  call void @bs_inc_rc(ptr @.str_262)
  %r169 = ptrtoint ptr @.str_262 to i64
  %r170 = getelementptr inbounds i64, ptr %r168, i64 0
  store i64 %r169, ptr %r170
  store ptr %r166, ptr %r171
  %r172 = load ptr, ptr %r36
  %r173 = getelementptr inbounds i8, ptr %r172, i64 12
  %r174 = load i32, ptr %r173
  %r175 = zext i32 %r174 to i64
  %r176 = getelementptr inbounds i8, ptr %r172, i64 24
  %r177 = load ptr, ptr %r176
  store i64 0, ptr %r178
  br label %f_c_35
f_c_35:
  %r180 = load i64, ptr %r178
  %r181 = icmp slt i64 %r180, %r175
  br i1 %r181, label %f_b_36, label %f_e_38
f_b_36:
  %r182 = getelementptr inbounds i64, ptr %r177, i64 %r180
  %r183 = load i64, ptr %r182
  %r184 = inttoptr i64 %r183 to ptr
  store ptr %r184, ptr %r179
  store ptr @.str_263, ptr %r185
  %r186 = load ptr, ptr %r179
  %r187 = getelementptr inbounds i8, ptr %r186, i64 24
  %r188 = load ptr, ptr %r187
  %r189 = call i8 @bs_str_starts_with(ptr %r188, ptr @.str_60)
  %r190 = icmp ne i8 %r189, 0
  store i64 0, ptr %r191
  br i1 %r190, label %if_t_39, label %if_e_40
if_t_39:
  %r192 = call ptr @bs_list_alloc(i64 4)
  %r193 = getelementptr inbounds i8, ptr %r192, i64 24
  %r194 = load ptr, ptr %r193
  call void @bs_inc_rc(ptr @.str_64)
  %r195 = ptrtoint ptr @.str_64 to i64
  %r196 = getelementptr inbounds i64, ptr %r194, i64 0
  store i64 %r195, ptr %r196
  %r197 = load ptr, ptr %r179
  %r198 = getelementptr inbounds i8, ptr %r197, i64 32
  %r199 = load ptr, ptr %r198
  call void @bs_inc_rc(ptr %r199)
  %r200 = ptrtoint ptr %r199 to i64
  %r201 = getelementptr inbounds i64, ptr %r194, i64 1
  store i64 %r200, ptr %r201
  call void @bs_inc_rc(ptr @.str_264)
  %r202 = ptrtoint ptr @.str_264 to i64
  %r203 = getelementptr inbounds i64, ptr %r194, i64 2
  store i64 %r202, ptr %r203
  call void @bs_inc_rc(ptr @.str_62)
  %r204 = ptrtoint ptr @.str_62 to i64
  %r205 = getelementptr inbounds i64, ptr %r194, i64 3
  store i64 %r204, ptr %r205
  %r206 = call ptr @bs_proc_exec(ptr @.str_63, ptr %r192)
  store i64 0, ptr %r207
  %r208 = getelementptr inbounds i8, ptr %r206, i64 16
  %r209 = load i64, ptr %r208
  %r210 = icmp eq i64 %r209, 1
  br i1 %r210, label %m_arm_43, label %m_next_44
m_arm_43:
  %r211 = getelementptr inbounds i8, ptr %r206, i64 24
  %r212 = load i64, ptr %r211
  %r214 = inttoptr i64 %r212 to ptr
  store ptr %r214, ptr %r213
  store i64 0, ptr %r215
  br i1 true, label %if_t_45, label %if_e_46
if_t_45:
  %r216 = load ptr, ptr %r213
  %r217 = call ptr @bs_str_trim(ptr %r216)
  store ptr %r217, ptr %r185
  store i64 0, ptr %r215
  br label %if_x_47
if_e_46:
  br label %if_x_47
if_x_47:
  %r218 = load i64, ptr %r215
  store i64 %r218, ptr %r207
  br label %m_end_42
m_next_44:
  %r219 = getelementptr inbounds i8, ptr %r206, i64 16
  %r220 = load i64, ptr %r219
  %r221 = icmp eq i64 %r220, 0
  br i1 %r221, label %m_arm_48, label %m_next_49
m_arm_48:
  %r222 = getelementptr inbounds i8, ptr %r206, i64 24
  %r223 = load i64, ptr %r222
  %r225 = inttoptr i64 %r223 to ptr
  store ptr %r225, ptr %r224
  store i64 0, ptr %r226
  br i1 true, label %if_t_50, label %if_e_51
if_t_50:
  store i64 0, ptr %r226
  br label %if_x_52
if_e_51:
  br label %if_x_52
if_x_52:
  %r227 = load i64, ptr %r226
  store i64 %r227, ptr %r207
  br label %m_end_42
m_next_49:
  br label %m_end_42
m_end_42:
  %r228 = load i64, ptr %r207
  store i64 %r228, ptr %r191
  br label %if_x_41
if_e_40:
  %r229 = load ptr, ptr %r179
  %r230 = getelementptr inbounds i8, ptr %r229, i64 24
  %r231 = load ptr, ptr %r230
  %r232 = call i8 @bs_str_starts_with(ptr %r231, ptr @.str_44)
  %r233 = icmp ne i8 %r232, 0
  store i64 0, ptr %r234
  br i1 %r233, label %if_t_53, label %if_e_54
if_t_53:
  store ptr @.str_265, ptr %r185
  store i64 0, ptr %r234
  br label %if_x_55
if_e_54:
  br label %if_x_55
if_x_55:
  %r235 = load i64, ptr %r234
  store i64 %r235, ptr %r191
  br label %if_x_41
if_x_41:
  %r236 = load i64, ptr %r191
  %r237 = load ptr, ptr %r171
  %r238 = load ptr, ptr %r179
  %r239 = getelementptr inbounds i8, ptr %r238, i64 16
  %r240 = load ptr, ptr %r239
  %r241 = call ptr @bs_str_concat(ptr %r240, ptr @.str_266)
  %r242 = load ptr, ptr %r179
  %r243 = getelementptr inbounds i8, ptr %r242, i64 24
  %r244 = load ptr, ptr %r243
  %r245 = call ptr @bs_str_concat(ptr %r241, ptr %r244)
  %r246 = call ptr @bs_str_concat(ptr %r245, ptr @.str_267)
  %r247 = load ptr, ptr %r185
  %r248 = call ptr @bs_str_concat(ptr %r246, ptr %r247)
  %r249 = call ptr @bs_str_concat(ptr %r248, ptr @.str_268)
  %r250 = load ptr, ptr %r179
  %r251 = getelementptr inbounds i8, ptr %r250, i64 40
  %r252 = load ptr, ptr %r251
  %r253 = call ptr @bs_str_concat(ptr %r249, ptr %r252)
  call void @bs_inc_rc(ptr %r253)
  %r254 = ptrtoint ptr %r253 to i64
  %r255 = call ptr @bs_list_push(ptr %r237, i64 %r254)
  store ptr %r255, ptr %r171
  %r256 = load ptr, ptr %r179
  %r257 = getelementptr inbounds i8, ptr %r256, i64 40
  %r258 = load ptr, ptr %r257
  %r259 = call ptr @bs_str_slice(ptr %r258, i64 0, i64 12)
  store ptr %r259, ptr %r260
  %r261 = load ptr, ptr %r179
  %r262 = getelementptr inbounds i8, ptr %r261, i64 16
  %r263 = load ptr, ptr %r262
  %r264 = call ptr @bs_str_concat(ptr @.str_269, ptr %r263)
  %r265 = call ptr @bs_str_concat(ptr %r264, ptr @.str_270)
  %r266 = load ptr, ptr %r179
  %r267 = getelementptr inbounds i8, ptr %r266, i64 32
  %r268 = load ptr, ptr %r267
  %r269 = call ptr @bs_str_concat(ptr %r265, ptr %r268)
  %r270 = call ptr @bs_str_concat(ptr %r269, ptr @.str_178)
  %r271 = load ptr, ptr %r185
  %r272 = call ptr @bs_str_concat(ptr %r270, ptr %r271)
  %r273 = call ptr @bs_str_concat(ptr %r272, ptr @.str_271)
  %r274 = load ptr, ptr %r260
  %r275 = call ptr @bs_str_concat(ptr %r273, ptr %r274)
  %r276 = call ptr @bs_str_concat(ptr %r275, ptr @.str_272)
  call void @bs_cli_print(ptr %r276)
  %r277 = load ptr, ptr %r260
  call void @bs_dec_rc(ptr %r277)
  br label %f_s_37
f_s_37:
  %r278 = add i64 %r180, 1
  store i64 %r278, ptr %r178
  br label %f_c_35
f_e_38:
  %r279 = load ptr, ptr %r1
  %r280 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r279, ptr @.str_95)
  %r281 = load ptr, ptr %r171
  %r282 = call ptr @bs_list_join(ptr %r281, ptr @.str_39)
  %r283 = call ptr @bs_str_concat(ptr %r282, ptr @.str_39)
  %r284 = call ptr @bs_fs_write(ptr %r280, ptr %r283)
  store ptr %r284, ptr %r285
  %r286 = load ptr, ptr %r36
  %r287 = getelementptr inbounds i8, ptr %r286, i64 12
  %r288 = load i32, ptr %r287
  %r289 = zext i32 %r288 to i64
  %r290 = call ptr @bs_int_to_str(i64 %r289)
  %r291 = call ptr @bs_str_concat(ptr @.str_273, ptr %r290)
  %r292 = call ptr @bs_str_concat(ptr %r291, ptr @.str_274)
  call void @bs_cli_print(ptr %r292)
  %r293 = load ptr, ptr %r285
  call void @bs_dec_rc(ptr %r293)
  %r294 = load ptr, ptr %r171
  call void @bs_dec_rc(ptr %r294)
  %r295 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r295)
  %r296 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r296)
  %r297 = load ptr, ptr %r15
  call void @bs_dec_rc(ptr %r297)
  ret i64 0

}

define internal i64 @bs_fn_boundaries_main_bs_cmd_upgrade() {
entry:
  %r2 = alloca i64
  %r8 = alloca ptr
  %r21 = alloca i1
  %r23 = alloca ptr
  %r28 = alloca i64
  %r55 = alloca ptr
  %r57 = alloca i64
  %r63 = alloca ptr
  %r65 = alloca i64
  %r70 = alloca i64
  %r79 = alloca ptr
  %r81 = alloca i64
  %r1 = call ptr @bs_env_get(ptr @.str_21)
  store i64 0, ptr %r2
  %r3 = getelementptr inbounds i8, ptr %r1, i64 16
  %r4 = load i64, ptr %r3
  %r5 = icmp eq i64 %r4, 1
  br i1 %r5, label %m_arm_2, label %m_next_3
m_arm_2:
  %r6 = getelementptr inbounds i8, ptr %r1, i64 24
  %r7 = load i64, ptr %r6
  %r9 = inttoptr i64 %r7 to ptr
  store ptr %r9, ptr %r8
  %r10 = load ptr, ptr %r8
  %r11 = call i8 @bs_str_eq(ptr %r10, ptr @.str_4)
  %r12 = icmp ne i8 %r11, 0
  %r13 = xor i1 %r12, true
  %r14 = zext i1 %r13 to i64
  store i64 %r14, ptr %r2
  br label %m_end_1
m_next_3:
  %r15 = getelementptr inbounds i8, ptr %r1, i64 16
  %r16 = load i64, ptr %r15
  %r17 = icmp eq i64 %r16, 0
  br i1 %r17, label %m_arm_4, label %m_next_5
m_arm_4:
  %r18 = zext i1 false to i64
  store i64 %r18, ptr %r2
  br label %m_end_1
m_next_5:
  br label %m_end_1
m_end_1:
  %r19 = load i64, ptr %r2
  %r20 = icmp ne i64 %r19, 0
  store i1 %r20, ptr %r21
  %r22 = call ptr @bs_pkg_version()
  store ptr %r22, ptr %r23
  %r24 = load ptr, ptr %r23
  %r25 = call ptr @bs_str_concat(ptr @.str_275, ptr %r24)
  %r26 = call ptr @bs_str_concat(ptr %r25, ptr @.str_276)
  call void @bs_cli_print(ptr %r26)
  %r27 = load i1, ptr %r21
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_6, label %if_e_7
if_t_6:
  %r29 = call ptr @bs_list_alloc(i64 5)
  %r30 = getelementptr inbounds i8, ptr %r29, i64 24
  %r31 = load ptr, ptr %r30
  call void @bs_inc_rc(ptr @.str_278)
  %r32 = ptrtoint ptr @.str_278 to i64
  %r33 = getelementptr inbounds i64, ptr %r31, i64 0
  store i64 %r32, ptr %r33
  call void @bs_inc_rc(ptr @.str_279)
  %r34 = ptrtoint ptr @.str_279 to i64
  %r35 = getelementptr inbounds i64, ptr %r31, i64 1
  store i64 %r34, ptr %r35
  call void @bs_inc_rc(ptr @.str_280)
  %r36 = ptrtoint ptr @.str_280 to i64
  %r37 = getelementptr inbounds i64, ptr %r31, i64 2
  store i64 %r36, ptr %r37
  call void @bs_inc_rc(ptr @.str_281)
  %r38 = ptrtoint ptr @.str_281 to i64
  %r39 = getelementptr inbounds i64, ptr %r31, i64 3
  store i64 %r38, ptr %r39
  call void @bs_inc_rc(ptr @.str_282)
  %r40 = ptrtoint ptr @.str_282 to i64
  %r41 = getelementptr inbounds i64, ptr %r31, i64 4
  store i64 %r40, ptr %r41
  %r42 = call ptr @bs_proc_exec(ptr @.str_277, ptr %r29)
  %r43 = ptrtoint ptr %r42 to i64
  store i64 %r43, ptr %r28
  br label %if_x_8
if_e_7:
  %r44 = call ptr @bs_list_alloc(i64 2)
  %r45 = getelementptr inbounds i8, ptr %r44, i64 24
  %r46 = load ptr, ptr %r45
  call void @bs_inc_rc(ptr @.str_99)
  %r47 = ptrtoint ptr @.str_99 to i64
  %r48 = getelementptr inbounds i64, ptr %r46, i64 0
  store i64 %r47, ptr %r48
  call void @bs_inc_rc(ptr @.str_284)
  %r49 = ptrtoint ptr @.str_284 to i64
  %r50 = getelementptr inbounds i64, ptr %r46, i64 1
  store i64 %r49, ptr %r50
  %r51 = call ptr @bs_proc_exec(ptr @.str_283, ptr %r44)
  %r52 = ptrtoint ptr %r51 to i64
  store i64 %r52, ptr %r28
  br label %if_x_8
if_x_8:
  %r53 = load i64, ptr %r28
  %r54 = inttoptr i64 %r53 to ptr
  store ptr %r54, ptr %r55
  call void @bs_inc_rc(ptr %r54)
  %r56 = load ptr, ptr %r55
  store i64 0, ptr %r57
  %r58 = getelementptr inbounds i8, ptr %r56, i64 16
  %r59 = load i64, ptr %r58
  %r60 = icmp eq i64 %r59, 1
  br i1 %r60, label %m_arm_10, label %m_next_11
m_arm_10:
  %r61 = getelementptr inbounds i8, ptr %r56, i64 24
  %r62 = load i64, ptr %r61
  %r64 = inttoptr i64 %r62 to ptr
  store ptr %r64, ptr %r63
  store i64 0, ptr %r65
  br i1 true, label %if_t_12, label %if_e_13
if_t_12:
  %r66 = load ptr, ptr %r63
  %r67 = call i8 @bs_str_eq(ptr %r66, ptr @.str_4)
  %r68 = icmp ne i8 %r67, 0
  %r69 = xor i1 %r68, true
  store i64 0, ptr %r70
  br i1 %r69, label %if_t_15, label %if_e_16
if_t_15:
  %r71 = load ptr, ptr %r63
  call void @bs_cli_print(ptr %r71)
  store i64 0, ptr %r70
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r72 = load i64, ptr %r70
  store i64 0, ptr %r65
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r73 = load i64, ptr %r65
  store i64 %r73, ptr %r57
  br label %m_end_9
m_next_11:
  %r74 = getelementptr inbounds i8, ptr %r56, i64 16
  %r75 = load i64, ptr %r74
  %r76 = icmp eq i64 %r75, 0
  br i1 %r76, label %m_arm_18, label %m_next_19
m_arm_18:
  %r77 = getelementptr inbounds i8, ptr %r56, i64 24
  %r78 = load i64, ptr %r77
  %r80 = inttoptr i64 %r78 to ptr
  store ptr %r80, ptr %r79
  store i64 0, ptr %r81
  br i1 true, label %if_t_20, label %if_e_21
if_t_20:
  %r82 = load ptr, ptr %r79
  %r83 = call ptr @bs_str_concat(ptr @.str_285, ptr %r82)
  call void @bs_cli_print(ptr %r83)
  store i64 1, ptr %r81
  br label %if_x_22
if_e_21:
  br label %if_x_22
if_x_22:
  %r84 = load i64, ptr %r81
  store i64 %r84, ptr %r57
  br label %m_end_9
m_next_19:
  br label %m_end_9
m_end_9:
  %r85 = load i64, ptr %r57
  %r86 = load ptr, ptr %r55
  call void @bs_dec_rc(ptr %r86)
  %r87 = load ptr, ptr %r23
  call void @bs_dec_rc(ptr %r87)
  ret i64 %r85

}

define internal i64 @bs_fn_boundaries_main_bs_build_project_wasm(ptr %arg_root, ptr %arg_out_bin, i1 %arg_release, i1 %arg_as_json) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r4 = alloca i1
  %r7 = alloca ptr
  %r13 = alloca ptr
  %r18 = alloca ptr
  %r22 = alloca i64
  %r30 = alloca ptr
  %r33 = alloca ptr
  %r40 = alloca i64
  %r48 = alloca ptr
  %r52 = alloca ptr
  %r58 = alloca i64
  %r65 = alloca i64
  %r66 = alloca ptr
  %r84 = alloca ptr
  %r87 = alloca ptr
  %r90 = alloca ptr
  %r93 = alloca ptr
  %r97 = alloca ptr
  %r99 = alloca ptr
  %r101 = alloca i64
  %r106 = alloca ptr
  %r109 = alloca ptr
  %r112 = alloca ptr
  %r132 = alloca i64
  %r138 = alloca ptr
  %r140 = alloca i64
  %r147 = alloca ptr
  %r149 = alloca i64
  %r174 = alloca ptr
  %r175 = alloca i64
  %r182 = alloca i64
  %r183 = alloca ptr
  %r189 = alloca i1
  %r205 = alloca i64
  %r211 = alloca ptr
  %r217 = alloca ptr
  %r223 = alloca ptr
  %r228 = alloca ptr
  %r232 = alloca ptr
  %r255 = alloca i64
  %r261 = alloca ptr
  %r263 = alloca i64
  %r270 = alloca ptr
  %r272 = alloca i64
  %r321 = alloca ptr
  %r328 = alloca i64
  %r329 = alloca ptr
  %r350 = alloca i64
  %r356 = alloca ptr
  %r358 = alloca i64
  %r360 = alloca i64
  %r385 = alloca ptr
  %r387 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_out_bin, ptr %r2
  store i1 %arg_release, ptr %r3
  store i1 %arg_as_json, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r5, ptr @.str_55)
  store ptr %r6, ptr %r7
  %r8 = load ptr, ptr %r7
  %r9 = call ptr @bs_fs_read(ptr %r8)
  %r10 = getelementptr inbounds i8, ptr %r9, i64 16
  %r11 = load i64, ptr %r10
  %r12 = icmp eq i64 %r11, 0
  br i1 %r12, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r13
  br label %coal_end_3
coal_ok_2:
  %r14 = getelementptr inbounds i8, ptr %r9, i64 24
  %r15 = load i64, ptr %r14
  %r16 = inttoptr i64 %r15 to ptr
  store ptr %r16, ptr %r13
  br label %coal_end_3
coal_end_3:
  %r17 = load ptr, ptr %r13
  store ptr %r17, ptr %r18
  call void @bs_inc_rc(ptr %r17)
  %r19 = load ptr, ptr %r18
  %r20 = call i8 @bs_str_eq(ptr %r19, ptr @.str_4)
  %r21 = icmp ne i8 %r20, 0
  store i64 0, ptr %r22
  br i1 %r21, label %if_t_4, label %if_e_5
if_t_4:
  %r23 = load ptr, ptr %r1
  %r24 = call ptr @bs_str_concat(ptr @.str_118, ptr %r23)
  call void @bs_cli_print(ptr %r24)
  %r25 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r25)
  %r26 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r26)
  ret i64 1
if_e_5:
  br label %if_x_6
if_x_6:
  %r27 = load i64, ptr %r22
  %r28 = load ptr, ptr %r18
  %r29 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r28)
  store ptr %r29, ptr %r30
  %r31 = load ptr, ptr %r1
  %r32 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r31)
  store ptr %r32, ptr %r33
  %r34 = load ptr, ptr %r30
  %r35 = getelementptr inbounds i8, ptr %r34, i64 32
  %r36 = load ptr, ptr %r35
  %r37 = call i8 @bs_str_eq(ptr %r36, ptr @.str_4)
  %r38 = icmp ne i8 %r37, 0
  %r39 = xor i1 %r38, true
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_7, label %if_e_8
if_t_7:
  %r41 = load ptr, ptr %r30
  %r42 = getelementptr inbounds i8, ptr %r41, i64 32
  %r43 = load ptr, ptr %r42
  call void @bs_inc_rc(ptr %r43)
  %r44 = ptrtoint ptr %r43 to i64
  store i64 %r44, ptr %r40
  br label %if_x_9
if_e_8:
  %r45 = ptrtoint ptr @.str_286 to i64
  store i64 %r45, ptr %r40
  br label %if_x_9
if_x_9:
  %r46 = load i64, ptr %r40
  %r47 = inttoptr i64 %r46 to ptr
  store ptr %r47, ptr %r48
  call void @bs_inc_rc(ptr %r47)
  %r49 = load ptr, ptr %r30
  %r50 = load ptr, ptr %r33
  %r51 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r49, ptr %r50)
  store ptr %r51, ptr %r52
  %r53 = load ptr, ptr %r52
  %r54 = getelementptr inbounds i8, ptr %r53, i64 12
  %r55 = load i32, ptr %r54
  %r56 = zext i32 %r55 to i64
  %r57 = icmp sgt i64 %r56, 0
  store i64 0, ptr %r58
  br i1 %r57, label %if_t_10, label %if_e_11
if_t_10:
  %r59 = load ptr, ptr %r52
  %r60 = getelementptr inbounds i8, ptr %r59, i64 12
  %r61 = load i32, ptr %r60
  %r62 = zext i32 %r61 to i64
  %r63 = getelementptr inbounds i8, ptr %r59, i64 24
  %r64 = load ptr, ptr %r63
  store i64 0, ptr %r65
  br label %f_c_13
f_c_13:
  %r67 = load i64, ptr %r65
  %r68 = icmp slt i64 %r67, %r62
  br i1 %r68, label %f_b_14, label %f_e_16
f_b_14:
  %r69 = getelementptr inbounds i64, ptr %r64, i64 %r67
  %r70 = load i64, ptr %r69
  %r71 = inttoptr i64 %r70 to ptr
  store ptr %r71, ptr %r66
  %r72 = load ptr, ptr %r66
  %r73 = call ptr @bs_str_concat(ptr @.str_128, ptr %r72)
  call void @bs_cli_print(ptr %r73)
  br label %f_s_15
f_s_15:
  %r74 = add i64 %r67, 1
  store i64 %r74, ptr %r65
  br label %f_c_13
f_e_16:
  %r75 = load ptr, ptr %r52
  call void @bs_dec_rc(ptr %r75)
  %r76 = load ptr, ptr %r48
  call void @bs_dec_rc(ptr %r76)
  %r77 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r77)
  %r78 = load ptr, ptr %r30
  call void @bs_dec_rc(ptr %r78)
  %r79 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r79)
  %r80 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r80)
  ret i64 1
if_e_11:
  br label %if_x_12
if_x_12:
  %r81 = load i64, ptr %r58
  %r82 = load ptr, ptr %r1
  %r83 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r82, ptr @.str_287)
  store ptr %r83, ptr %r84
  %r85 = load ptr, ptr %r1
  %r86 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r85, ptr @.str_288)
  store ptr %r86, ptr %r87
  %r88 = load ptr, ptr %r84
  %r89 = call ptr @bs_fs_mkdir(ptr %r88)
  store ptr %r89, ptr %r90
  %r91 = load ptr, ptr %r87
  %r92 = call ptr @bs_fs_mkdir(ptr %r91)
  store ptr %r92, ptr %r93
  %r94 = load ptr, ptr %r1
  %r95 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r94, ptr @.str_7)
  %r96 = call ptr @bs_fs_mkdir(ptr %r95)
  store ptr %r96, ptr %r97
  %r98 = call ptr @bs_fn_boundaries_main_bs_find_clang_cmd()
  store ptr %r98, ptr %r99
  %r100 = load i1, ptr %r3
  store i64 0, ptr %r101
  br i1 %r100, label %if_t_17, label %if_e_18
if_t_17:
  %r102 = ptrtoint ptr @.str_121 to i64
  store i64 %r102, ptr %r101
  br label %if_x_19
if_e_18:
  %r103 = ptrtoint ptr @.str_289 to i64
  store i64 %r103, ptr %r101
  br label %if_x_19
if_x_19:
  %r104 = load i64, ptr %r101
  %r105 = inttoptr i64 %r104 to ptr
  store ptr %r105, ptr %r106
  call void @bs_inc_rc(ptr %r105)
  %r107 = load ptr, ptr %r1
  %r108 = call ptr @bs_fn_boundaries_main_bs_find_rt_wasm_c(ptr %r107)
  store ptr %r108, ptr %r109
  %r110 = load ptr, ptr %r87
  %r111 = call ptr @bs_str_concat(ptr %r110, ptr @.str_290)
  store ptr %r111, ptr %r112
  %r113 = load ptr, ptr %r99
  %r114 = call ptr @bs_list_alloc(i64 6)
  %r115 = getelementptr inbounds i8, ptr %r114, i64 24
  %r116 = load ptr, ptr %r115
  call void @bs_inc_rc(ptr @.str_291)
  %r117 = ptrtoint ptr @.str_291 to i64
  %r118 = getelementptr inbounds i64, ptr %r116, i64 0
  store i64 %r117, ptr %r118
  call void @bs_inc_rc(ptr @.str_121)
  %r119 = ptrtoint ptr @.str_121 to i64
  %r120 = getelementptr inbounds i64, ptr %r116, i64 1
  store i64 %r119, ptr %r120
  call void @bs_inc_rc(ptr @.str_99)
  %r121 = ptrtoint ptr @.str_99 to i64
  %r122 = getelementptr inbounds i64, ptr %r116, i64 2
  store i64 %r121, ptr %r122
  %r123 = load ptr, ptr %r109
  call void @bs_inc_rc(ptr %r123)
  %r124 = ptrtoint ptr %r123 to i64
  %r125 = getelementptr inbounds i64, ptr %r116, i64 3
  store i64 %r124, ptr %r125
  call void @bs_inc_rc(ptr @.str_51)
  %r126 = ptrtoint ptr @.str_51 to i64
  %r127 = getelementptr inbounds i64, ptr %r116, i64 4
  store i64 %r126, ptr %r127
  %r128 = load ptr, ptr %r112
  call void @bs_inc_rc(ptr %r128)
  %r129 = ptrtoint ptr %r128 to i64
  %r130 = getelementptr inbounds i64, ptr %r116, i64 5
  store i64 %r129, ptr %r130
  %r131 = call ptr @bs_proc_exec(ptr %r113, ptr %r114)
  store i64 0, ptr %r132
  %r133 = getelementptr inbounds i8, ptr %r131, i64 16
  %r134 = load i64, ptr %r133
  %r135 = icmp eq i64 %r134, 1
  br i1 %r135, label %m_arm_21, label %m_next_22
m_arm_21:
  %r136 = getelementptr inbounds i8, ptr %r131, i64 24
  %r137 = load i64, ptr %r136
  %r139 = inttoptr i64 %r137 to ptr
  store ptr %r139, ptr %r138
  store i64 0, ptr %r140
  br i1 true, label %if_t_23, label %if_e_24
if_t_23:
  store i64 0, ptr %r140
  br label %if_x_25
if_e_24:
  br label %if_x_25
if_x_25:
  %r141 = load i64, ptr %r140
  store i64 %r141, ptr %r132
  br label %m_end_20
m_next_22:
  %r142 = getelementptr inbounds i8, ptr %r131, i64 16
  %r143 = load i64, ptr %r142
  %r144 = icmp eq i64 %r143, 0
  br i1 %r144, label %m_arm_26, label %m_next_27
m_arm_26:
  %r145 = getelementptr inbounds i8, ptr %r131, i64 24
  %r146 = load i64, ptr %r145
  %r148 = inttoptr i64 %r146 to ptr
  store ptr %r148, ptr %r147
  store i64 0, ptr %r149
  br i1 true, label %if_t_28, label %if_e_29
if_t_28:
  %r150 = load ptr, ptr %r147
  %r151 = call ptr @bs_str_concat(ptr @.str_292, ptr %r150)
  call void @bs_cli_print(ptr %r151)
  %r152 = load ptr, ptr %r109
  call void @bs_dec_rc(ptr %r152)
  %r153 = load ptr, ptr %r106
  call void @bs_dec_rc(ptr %r153)
  %r154 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r154)
  %r155 = load ptr, ptr %r97
  call void @bs_dec_rc(ptr %r155)
  %r156 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r156)
  %r157 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r157)
  %r158 = load ptr, ptr %r87
  call void @bs_dec_rc(ptr %r158)
  %r159 = load ptr, ptr %r84
  call void @bs_dec_rc(ptr %r159)
  %r160 = load ptr, ptr %r52
  call void @bs_dec_rc(ptr %r160)
  %r161 = load ptr, ptr %r48
  call void @bs_dec_rc(ptr %r161)
  %r162 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r162)
  %r163 = load ptr, ptr %r30
  call void @bs_dec_rc(ptr %r163)
  %r164 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r164)
  %r165 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r165)
  ret i64 1
if_e_29:
  br label %if_x_30
if_x_30:
  %r166 = load i64, ptr %r149
  store i64 %r166, ptr %r132
  br label %m_end_20
m_next_27:
  br label %m_end_20
m_end_20:
  %r167 = load i64, ptr %r132
  %r168 = call ptr @bs_list_alloc(i64 1)
  %r169 = getelementptr inbounds i8, ptr %r168, i64 24
  %r170 = load ptr, ptr %r169
  %r171 = load ptr, ptr %r112
  call void @bs_inc_rc(ptr %r171)
  %r172 = ptrtoint ptr %r171 to i64
  %r173 = getelementptr inbounds i64, ptr %r170, i64 0
  store i64 %r172, ptr %r173
  store ptr %r168, ptr %r174
  store i64 0, ptr %r175
  %r176 = load ptr, ptr %r33
  %r177 = getelementptr inbounds i8, ptr %r176, i64 12
  %r178 = load i32, ptr %r177
  %r179 = zext i32 %r178 to i64
  %r180 = getelementptr inbounds i8, ptr %r176, i64 24
  %r181 = load ptr, ptr %r180
  store i64 0, ptr %r182
  br label %f_c_31
f_c_31:
  %r184 = load i64, ptr %r182
  %r185 = icmp slt i64 %r184, %r179
  br i1 %r185, label %f_b_32, label %f_e_34
f_b_32:
  %r186 = getelementptr inbounds i64, ptr %r181, i64 %r184
  %r187 = load i64, ptr %r186
  %r188 = inttoptr i64 %r187 to ptr
  store ptr %r188, ptr %r183
  %r190 = load ptr, ptr %r183
  %r191 = getelementptr inbounds i8, ptr %r190, i64 80
  %r192 = load ptr, ptr %r191
  %r193 = getelementptr inbounds i8, ptr %r192, i64 12
  %r194 = load i32, ptr %r193
  %r195 = zext i32 %r194 to i64
  %r196 = icmp eq i64 %r195, 0
  store i1 %r196, ptr %r189
  br i1 %r196, label %sc_rhs_35, label %sc_end_36
sc_rhs_35:
  %r197 = load ptr, ptr %r183
  %r198 = getelementptr inbounds i8, ptr %r197, i64 72
  %r199 = load ptr, ptr %r198
  %r200 = getelementptr inbounds i8, ptr %r199, i64 12
  %r201 = load i32, ptr %r200
  %r202 = zext i32 %r201 to i64
  %r203 = icmp eq i64 %r202, 0
  store i1 %r203, ptr %r189
  br label %sc_end_36
sc_end_36:
  %r204 = load i1, ptr %r189
  store i64 0, ptr %r205
  br i1 %r204, label %if_t_37, label %if_e_38
if_t_37:
  br label %f_s_33
if_e_38:
  br label %if_x_39
if_x_39:
  %r206 = load i64, ptr %r205
  %r207 = load ptr, ptr %r183
  %r208 = getelementptr inbounds i8, ptr %r207, i64 16
  %r209 = load ptr, ptr %r208
  %r210 = call ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr %r209)
  store ptr %r210, ptr %r211
  %r212 = load ptr, ptr %r84
  %r213 = call ptr @bs_str_concat(ptr %r212, ptr @.str_2)
  %r214 = load ptr, ptr %r211
  %r215 = call ptr @bs_str_concat(ptr %r213, ptr %r214)
  %r216 = call ptr @bs_str_concat(ptr %r215, ptr @.str_144)
  store ptr %r216, ptr %r217
  %r218 = load ptr, ptr %r87
  %r219 = call ptr @bs_str_concat(ptr %r218, ptr @.str_2)
  %r220 = load ptr, ptr %r211
  %r221 = call ptr @bs_str_concat(ptr %r219, ptr %r220)
  %r222 = call ptr @bs_str_concat(ptr %r221, ptr @.str_135)
  store ptr %r222, ptr %r223
  call void @bs_arena_begin()
  %r224 = load ptr, ptr %r183
  %r225 = load ptr, ptr %r48
  %r226 = load ptr, ptr %r33
  %r227 = call ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr %r224, ptr %r225, ptr %r226)
  store ptr %r227, ptr %r228
  %r229 = load ptr, ptr %r217
  %r230 = load ptr, ptr %r228
  %r231 = call ptr @bs_fs_write(ptr %r229, ptr %r230)
  store ptr %r231, ptr %r232
  call void @bs_arena_end()
  %r233 = load ptr, ptr %r99
  %r234 = call ptr @bs_list_alloc(i64 7)
  %r235 = getelementptr inbounds i8, ptr %r234, i64 24
  %r236 = load ptr, ptr %r235
  call void @bs_inc_rc(ptr @.str_291)
  %r237 = ptrtoint ptr @.str_291 to i64
  %r238 = getelementptr inbounds i64, ptr %r236, i64 0
  store i64 %r237, ptr %r238
  %r239 = load ptr, ptr %r106
  call void @bs_inc_rc(ptr %r239)
  %r240 = ptrtoint ptr %r239 to i64
  %r241 = getelementptr inbounds i64, ptr %r236, i64 1
  store i64 %r240, ptr %r241
  call void @bs_inc_rc(ptr @.str_100)
  %r242 = ptrtoint ptr @.str_100 to i64
  %r243 = getelementptr inbounds i64, ptr %r236, i64 2
  store i64 %r242, ptr %r243
  call void @bs_inc_rc(ptr @.str_99)
  %r244 = ptrtoint ptr @.str_99 to i64
  %r245 = getelementptr inbounds i64, ptr %r236, i64 3
  store i64 %r244, ptr %r245
  %r246 = load ptr, ptr %r217
  call void @bs_inc_rc(ptr %r246)
  %r247 = ptrtoint ptr %r246 to i64
  %r248 = getelementptr inbounds i64, ptr %r236, i64 4
  store i64 %r247, ptr %r248
  call void @bs_inc_rc(ptr @.str_51)
  %r249 = ptrtoint ptr @.str_51 to i64
  %r250 = getelementptr inbounds i64, ptr %r236, i64 5
  store i64 %r249, ptr %r250
  %r251 = load ptr, ptr %r223
  call void @bs_inc_rc(ptr %r251)
  %r252 = ptrtoint ptr %r251 to i64
  %r253 = getelementptr inbounds i64, ptr %r236, i64 6
  store i64 %r252, ptr %r253
  %r254 = call ptr @bs_proc_exec(ptr %r233, ptr %r234)
  store i64 0, ptr %r255
  %r256 = getelementptr inbounds i8, ptr %r254, i64 16
  %r257 = load i64, ptr %r256
  %r258 = icmp eq i64 %r257, 1
  br i1 %r258, label %m_arm_41, label %m_next_42
m_arm_41:
  %r259 = getelementptr inbounds i8, ptr %r254, i64 24
  %r260 = load i64, ptr %r259
  %r262 = inttoptr i64 %r260 to ptr
  store ptr %r262, ptr %r261
  store i64 0, ptr %r263
  br i1 true, label %if_t_43, label %if_e_44
if_t_43:
  store i64 0, ptr %r263
  br label %if_x_45
if_e_44:
  br label %if_x_45
if_x_45:
  %r264 = load i64, ptr %r263
  store i64 %r264, ptr %r255
  br label %m_end_40
m_next_42:
  %r265 = getelementptr inbounds i8, ptr %r254, i64 16
  %r266 = load i64, ptr %r265
  %r267 = icmp eq i64 %r266, 0
  br i1 %r267, label %m_arm_46, label %m_next_47
m_arm_46:
  %r268 = getelementptr inbounds i8, ptr %r254, i64 24
  %r269 = load i64, ptr %r268
  %r271 = inttoptr i64 %r269 to ptr
  store ptr %r271, ptr %r270
  store i64 0, ptr %r272
  br i1 true, label %if_t_48, label %if_e_49
if_t_48:
  %r273 = load ptr, ptr %r211
  %r274 = call ptr @bs_str_concat(ptr @.str_293, ptr %r273)
  %r275 = call ptr @bs_str_concat(ptr %r274, ptr @.str_294)
  %r276 = load ptr, ptr %r270
  %r277 = call ptr @bs_str_concat(ptr %r275, ptr %r276)
  call void @bs_cli_print(ptr %r277)
  %r278 = load ptr, ptr %r232
  call void @bs_dec_rc(ptr %r278)
  %r279 = load ptr, ptr %r228
  call void @bs_dec_rc(ptr %r279)
  %r280 = load ptr, ptr %r211
  call void @bs_dec_rc(ptr %r280)
  %r281 = load ptr, ptr %r174
  call void @bs_dec_rc(ptr %r281)
  %r282 = load ptr, ptr %r109
  call void @bs_dec_rc(ptr %r282)
  %r283 = load ptr, ptr %r106
  call void @bs_dec_rc(ptr %r283)
  %r284 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r284)
  %r285 = load ptr, ptr %r97
  call void @bs_dec_rc(ptr %r285)
  %r286 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r286)
  %r287 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r287)
  %r288 = load ptr, ptr %r87
  call void @bs_dec_rc(ptr %r288)
  %r289 = load ptr, ptr %r84
  call void @bs_dec_rc(ptr %r289)
  %r290 = load ptr, ptr %r52
  call void @bs_dec_rc(ptr %r290)
  %r291 = load ptr, ptr %r48
  call void @bs_dec_rc(ptr %r291)
  %r292 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r292)
  %r293 = load ptr, ptr %r30
  call void @bs_dec_rc(ptr %r293)
  %r294 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r294)
  %r295 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r295)
  ret i64 1
if_e_49:
  br label %if_x_50
if_x_50:
  %r296 = load i64, ptr %r272
  store i64 %r296, ptr %r255
  br label %m_end_40
m_next_47:
  br label %m_end_40
m_end_40:
  %r297 = load i64, ptr %r255
  %r298 = load ptr, ptr %r174
  %r299 = load ptr, ptr %r223
  call void @bs_inc_rc(ptr %r299)
  %r300 = ptrtoint ptr %r299 to i64
  %r301 = call ptr @bs_list_push(ptr %r298, i64 %r300)
  store ptr %r301, ptr %r174
  %r302 = load i64, ptr %r175
  %r303 = add i64 %r302, 1
  store i64 %r303, ptr %r175
  %r304 = load ptr, ptr %r232
  call void @bs_dec_rc(ptr %r304)
  %r305 = load ptr, ptr %r228
  call void @bs_dec_rc(ptr %r305)
  %r306 = load ptr, ptr %r211
  call void @bs_dec_rc(ptr %r306)
  br label %f_s_33
f_s_33:
  %r307 = add i64 %r184, 1
  store i64 %r307, ptr %r182
  br label %f_c_31
f_e_34:
  %r308 = call ptr @bs_list_alloc(i64 5)
  %r309 = getelementptr inbounds i8, ptr %r308, i64 24
  %r310 = load ptr, ptr %r309
  call void @bs_inc_rc(ptr @.str_291)
  %r311 = ptrtoint ptr @.str_291 to i64
  %r312 = getelementptr inbounds i64, ptr %r310, i64 0
  store i64 %r311, ptr %r312
  call void @bs_inc_rc(ptr @.str_295)
  %r313 = ptrtoint ptr @.str_295 to i64
  %r314 = getelementptr inbounds i64, ptr %r310, i64 1
  store i64 %r313, ptr %r314
  call void @bs_inc_rc(ptr @.str_296)
  %r315 = ptrtoint ptr @.str_296 to i64
  %r316 = getelementptr inbounds i64, ptr %r310, i64 2
  store i64 %r315, ptr %r316
  call void @bs_inc_rc(ptr @.str_297)
  %r317 = ptrtoint ptr @.str_297 to i64
  %r318 = getelementptr inbounds i64, ptr %r310, i64 3
  store i64 %r317, ptr %r318
  call void @bs_inc_rc(ptr @.str_298)
  %r319 = ptrtoint ptr @.str_298 to i64
  %r320 = getelementptr inbounds i64, ptr %r310, i64 4
  store i64 %r319, ptr %r320
  store ptr %r308, ptr %r321
  %r322 = load ptr, ptr %r174
  %r323 = getelementptr inbounds i8, ptr %r322, i64 12
  %r324 = load i32, ptr %r323
  %r325 = zext i32 %r324 to i64
  %r326 = getelementptr inbounds i8, ptr %r322, i64 24
  %r327 = load ptr, ptr %r326
  store i64 0, ptr %r328
  br label %f_c_51
f_c_51:
  %r330 = load i64, ptr %r328
  %r331 = icmp slt i64 %r330, %r325
  br i1 %r331, label %f_b_52, label %f_e_54
f_b_52:
  %r332 = getelementptr inbounds i64, ptr %r327, i64 %r330
  %r333 = load i64, ptr %r332
  %r334 = inttoptr i64 %r333 to ptr
  store ptr %r334, ptr %r329
  %r335 = load ptr, ptr %r321
  %r336 = load ptr, ptr %r329
  call void @bs_inc_rc(ptr %r336)
  %r337 = ptrtoint ptr %r336 to i64
  %r338 = call ptr @bs_list_push(ptr %r335, i64 %r337)
  store ptr %r338, ptr %r321
  br label %f_s_53
f_s_53:
  %r339 = add i64 %r330, 1
  store i64 %r339, ptr %r328
  br label %f_c_51
f_e_54:
  %r340 = load ptr, ptr %r321
  call void @bs_inc_rc(ptr @.str_51)
  %r341 = ptrtoint ptr @.str_51 to i64
  %r342 = call ptr @bs_list_push(ptr %r340, i64 %r341)
  store ptr %r342, ptr %r321
  %r343 = load ptr, ptr %r321
  %r344 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r344)
  %r345 = ptrtoint ptr %r344 to i64
  %r346 = call ptr @bs_list_push(ptr %r343, i64 %r345)
  store ptr %r346, ptr %r321
  %r347 = load ptr, ptr %r99
  %r348 = load ptr, ptr %r321
  %r349 = call ptr @bs_proc_exec(ptr %r347, ptr %r348)
  store i64 0, ptr %r350
  %r351 = getelementptr inbounds i8, ptr %r349, i64 16
  %r352 = load i64, ptr %r351
  %r353 = icmp eq i64 %r352, 1
  br i1 %r353, label %m_arm_56, label %m_next_57
m_arm_56:
  %r354 = getelementptr inbounds i8, ptr %r349, i64 24
  %r355 = load i64, ptr %r354
  %r357 = inttoptr i64 %r355 to ptr
  store ptr %r357, ptr %r356
  store i64 0, ptr %r358
  br i1 true, label %if_t_58, label %if_e_59
if_t_58:
  %r359 = load i1, ptr %r4
  store i64 0, ptr %r360
  br i1 %r359, label %if_t_61, label %if_e_62
if_t_61:
  %r361 = load ptr, ptr %r2
  %r362 = call ptr @bs_str_concat(ptr @.str_299, ptr %r361)
  %r363 = call ptr @bs_str_concat(ptr %r362, ptr @.str_176)
  %r364 = load i64, ptr %r175
  %r365 = call ptr @bs_int_to_str(i64 %r364)
  %r366 = call ptr @bs_str_concat(ptr %r363, ptr %r365)
  %r367 = call ptr @bs_str_concat(ptr %r366, ptr @.str_148)
  call void @bs_cli_print(ptr %r367)
  store i64 0, ptr %r360
  br label %if_x_63
if_e_62:
  %r368 = load ptr, ptr %r2
  %r369 = call ptr @bs_str_concat(ptr @.str_300, ptr %r368)
  %r370 = call ptr @bs_str_concat(ptr %r369, ptr @.str_178)
  %r371 = load i64, ptr %r175
  %r372 = call ptr @bs_int_to_str(i64 %r371)
  %r373 = call ptr @bs_str_concat(ptr %r370, ptr %r372)
  %r374 = call ptr @bs_str_concat(ptr %r373, ptr @.str_301)
  %r375 = load ptr, ptr %r106
  %r376 = call ptr @bs_str_concat(ptr %r374, ptr %r375)
  %r377 = call ptr @bs_str_concat(ptr %r376, ptr @.str_127)
  call void @bs_cli_print(ptr %r377)
  store i64 0, ptr %r360
  br label %if_x_63
if_x_63:
  %r378 = load i64, ptr %r360
  store i64 0, ptr %r358
  br label %if_x_60
if_e_59:
  br label %if_x_60
if_x_60:
  %r379 = load i64, ptr %r358
  store i64 %r379, ptr %r350
  br label %m_end_55
m_next_57:
  %r380 = getelementptr inbounds i8, ptr %r349, i64 16
  %r381 = load i64, ptr %r380
  %r382 = icmp eq i64 %r381, 0
  br i1 %r382, label %m_arm_64, label %m_next_65
m_arm_64:
  %r383 = getelementptr inbounds i8, ptr %r349, i64 24
  %r384 = load i64, ptr %r383
  %r386 = inttoptr i64 %r384 to ptr
  store ptr %r386, ptr %r385
  store i64 0, ptr %r387
  br i1 true, label %if_t_66, label %if_e_67
if_t_66:
  %r388 = load ptr, ptr %r385
  %r389 = call ptr @bs_str_concat(ptr @.str_302, ptr %r388)
  call void @bs_cli_print(ptr %r389)
  store i64 1, ptr %r387
  br label %if_x_68
if_e_67:
  br label %if_x_68
if_x_68:
  %r390 = load i64, ptr %r387
  store i64 %r390, ptr %r350
  br label %m_end_55
m_next_65:
  br label %m_end_55
m_end_55:
  %r391 = load i64, ptr %r350
  %r392 = load ptr, ptr %r321
  call void @bs_dec_rc(ptr %r392)
  %r393 = load ptr, ptr %r174
  call void @bs_dec_rc(ptr %r393)
  %r394 = load ptr, ptr %r109
  call void @bs_dec_rc(ptr %r394)
  %r395 = load ptr, ptr %r106
  call void @bs_dec_rc(ptr %r395)
  %r396 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r396)
  %r397 = load ptr, ptr %r97
  call void @bs_dec_rc(ptr %r397)
  %r398 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r398)
  %r399 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r399)
  %r400 = load ptr, ptr %r87
  call void @bs_dec_rc(ptr %r400)
  %r401 = load ptr, ptr %r84
  call void @bs_dec_rc(ptr %r401)
  %r402 = load ptr, ptr %r52
  call void @bs_dec_rc(ptr %r402)
  %r403 = load ptr, ptr %r48
  call void @bs_dec_rc(ptr %r403)
  %r404 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r404)
  %r405 = load ptr, ptr %r30
  call void @bs_dec_rc(ptr %r405)
  %r406 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r406)
  %r407 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r407)
  ret i64 %r391

}

define internal ptr @bs_fn_boundaries_main_bs_lsp_extract_id(ptr %arg_body) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca i64
  %r12 = alloca i64
  %r19 = alloca i64
  %r22 = alloca ptr
  %r24 = alloca i64
  %r30 = alloca ptr
  store ptr %arg_body, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_json_get_int(ptr %r2, ptr @.str_303)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  store i64 0, ptr %r6
  %r7 = getelementptr inbounds i8, ptr %r5, i64 16
  %r8 = load i64, ptr %r7
  %r9 = icmp eq i64 %r8, 1
  br i1 %r9, label %m_arm_2, label %m_next_3
m_arm_2:
  %r10 = getelementptr inbounds i8, ptr %r5, i64 24
  %r11 = load i64, ptr %r10
  store i64 %r11, ptr %r12
  %r13 = load i64, ptr %r12
  %r14 = call ptr @bs_int_to_str(i64 %r13)
  %r15 = ptrtoint ptr %r14 to i64
  store i64 %r15, ptr %r6
  br label %m_end_1
m_next_3:
  %r16 = getelementptr inbounds i8, ptr %r5, i64 16
  %r17 = load i64, ptr %r16
  %r18 = icmp eq i64 %r17, 0
  br i1 %r18, label %m_arm_4, label %m_next_5
m_arm_4:
  store i64 0, ptr %r19
  br i1 true, label %if_t_6, label %if_e_7
if_t_6:
  %r20 = load ptr, ptr %r1
  %r21 = call ptr @bs_json_get_str(ptr %r20, ptr @.str_303)
  store ptr %r21, ptr %r22
  %r23 = load ptr, ptr %r22
  store i64 0, ptr %r24
  %r25 = getelementptr inbounds i8, ptr %r23, i64 16
  %r26 = load i64, ptr %r25
  %r27 = icmp eq i64 %r26, 1
  br i1 %r27, label %m_arm_10, label %m_next_11
m_arm_10:
  %r28 = getelementptr inbounds i8, ptr %r23, i64 24
  %r29 = load i64, ptr %r28
  %r31 = inttoptr i64 %r29 to ptr
  store ptr %r31, ptr %r30
  %r32 = load ptr, ptr %r30
  %r33 = call ptr @bs_json_escape(ptr %r32)
  %r34 = call ptr @bs_str_concat(ptr @.str_304, ptr %r33)
  %r35 = call ptr @bs_str_concat(ptr %r34, ptr @.str_304)
  %r36 = ptrtoint ptr %r35 to i64
  store i64 %r36, ptr %r24
  br label %m_end_9
m_next_11:
  %r37 = getelementptr inbounds i8, ptr %r23, i64 16
  %r38 = load i64, ptr %r37
  %r39 = icmp eq i64 %r38, 0
  br i1 %r39, label %m_arm_12, label %m_next_13
m_arm_12:
  %r40 = ptrtoint ptr @.str_305 to i64
  store i64 %r40, ptr %r24
  br label %m_end_9
m_next_13:
  br label %m_end_9
m_end_9:
  %r41 = load i64, ptr %r24
  %r42 = inttoptr i64 %r41 to ptr
  call void @bs_inc_rc(ptr %r42)
  %r43 = load ptr, ptr %r22
  %r44 = icmp ne ptr %r43, %r42
  br i1 %r44, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r43)
  br label %arc_s_15
arc_s_15:
  %r45 = ptrtoint ptr %r42 to i64
  store i64 %r45, ptr %r19
  br label %if_x_8
if_e_7:
  br label %if_x_8
if_x_8:
  %r46 = load i64, ptr %r19
  %r47 = inttoptr i64 %r46 to ptr
  %r48 = ptrtoint ptr %r47 to i64
  store i64 %r48, ptr %r6
  br label %m_end_1
m_next_5:
  br label %m_end_1
m_end_1:
  %r49 = load i64, ptr %r6
  %r50 = inttoptr i64 %r49 to ptr
  call void @bs_inc_rc(ptr %r50)
  %r51 = load ptr, ptr %r4
  %r52 = icmp ne ptr %r51, %r50
  br i1 %r52, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r51)
  br label %arc_s_17
arc_s_17:
  ret ptr %r50

}

define internal ptr @bs_fn_boundaries_main_bs_lsp_uri_to_rel_path(ptr %arg_uri) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r7 = alloca i64
  %r10 = alloca i64
  %r25 = alloca i64
  %r28 = alloca i64
  %r43 = alloca i64
  %r46 = alloca i64
  store ptr %arg_uri, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_str_replace(ptr %r2, ptr @.str_1, ptr @.str_2)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = call i64 @bs_str_index_of(ptr %r5, ptr @.str_306)
  store i64 %r6, ptr %r7
  %r8 = load i64, ptr %r7
  %r9 = icmp sge i64 %r8, 0
  store i64 0, ptr %r10
  br i1 %r9, label %if_t_1, label %if_e_2
if_t_1:
  %r11 = load ptr, ptr %r4
  %r12 = load i64, ptr %r7
  %r13 = add i64 %r12, 1
  %r14 = load ptr, ptr %r4
  %r15 = getelementptr inbounds i8, ptr %r14, i64 12
  %r16 = load i32, ptr %r15
  %r17 = zext i32 %r16 to i64
  %r18 = call ptr @bs_str_slice(ptr %r11, i64 %r13, i64 %r17)
  %r19 = load ptr, ptr %r4
  %r20 = icmp ne ptr %r19, %r18
  br i1 %r20, label %arc_d_4, label %arc_s_5
arc_d_4:
  call void @bs_dec_rc(ptr %r19)
  br label %arc_s_5
arc_s_5:
  ret ptr %r18
if_e_2:
  br label %if_x_3
if_x_3:
  %r21 = load i64, ptr %r10
  %r22 = inttoptr i64 %r21 to ptr
  %r23 = load ptr, ptr %r4
  %r24 = call i64 @bs_str_index_of(ptr %r23, ptr @.str_307)
  store i64 %r24, ptr %r25
  %r26 = load i64, ptr %r25
  %r27 = icmp sge i64 %r26, 0
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_6, label %if_e_7
if_t_6:
  %r29 = load ptr, ptr %r4
  %r30 = load i64, ptr %r25
  %r31 = add i64 %r30, 1
  %r32 = load ptr, ptr %r4
  %r33 = getelementptr inbounds i8, ptr %r32, i64 12
  %r34 = load i32, ptr %r33
  %r35 = zext i32 %r34 to i64
  %r36 = call ptr @bs_str_slice(ptr %r29, i64 %r31, i64 %r35)
  %r37 = load ptr, ptr %r4
  %r38 = icmp ne ptr %r37, %r36
  br i1 %r38, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r37)
  br label %arc_s_10
arc_s_10:
  ret ptr %r36
if_e_7:
  br label %if_x_8
if_x_8:
  %r39 = load i64, ptr %r28
  %r40 = inttoptr i64 %r39 to ptr
  %r41 = load ptr, ptr %r4
  %r42 = call i64 @bs_str_last_index_of(ptr %r41, ptr @.str_2)
  store i64 %r42, ptr %r43
  %r44 = load i64, ptr %r43
  %r45 = icmp sge i64 %r44, 0
  store i64 0, ptr %r46
  br i1 %r45, label %if_t_11, label %if_e_12
if_t_11:
  %r47 = load ptr, ptr %r4
  %r48 = load i64, ptr %r43
  %r49 = add i64 %r48, 1
  %r50 = load ptr, ptr %r4
  %r51 = getelementptr inbounds i8, ptr %r50, i64 12
  %r52 = load i32, ptr %r51
  %r53 = zext i32 %r52 to i64
  %r54 = call ptr @bs_str_slice(ptr %r47, i64 %r49, i64 %r53)
  %r55 = load ptr, ptr %r4
  %r56 = icmp ne ptr %r55, %r54
  br i1 %r56, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r55)
  br label %arc_s_15
arc_s_15:
  ret ptr %r54
if_e_12:
  br label %if_x_13
if_x_13:
  %r57 = load i64, ptr %r46
  %r58 = inttoptr i64 %r57 to ptr
  %r59 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r59)
  %r60 = load ptr, ptr %r4
  %r61 = icmp ne ptr %r60, %r59
  br i1 %r61, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r60)
  br label %arc_s_17
arc_s_17:
  ret ptr %r59

}

define internal i64 @bs_fn_boundaries_main_bs_cmd_lsp(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r8 = alloca ptr
  %r13 = alloca ptr
  %r16 = alloca ptr
  %r19 = alloca ptr
  %r21 = alloca ptr
  %r23 = alloca ptr
  %r31 = alloca i64
  %r32 = alloca ptr
  %r40 = alloca ptr
  %r53 = alloca i64
  %r54 = alloca i1
  %r56 = alloca i64
  %r60 = alloca i64
  %r67 = alloca ptr
  %r69 = alloca i64
  %r73 = alloca i64
  %r79 = alloca i64
  %r87 = alloca ptr
  %r93 = alloca i64
  %r102 = alloca i1
  %r107 = alloca i64
  %r111 = alloca ptr
  %r117 = alloca ptr
  %r122 = alloca ptr
  %r125 = alloca ptr
  %r129 = alloca i64
  %r137 = alloca i64
  %r146 = alloca i64
  %r148 = alloca i1
  %r149 = alloca i1
  %r161 = alloca i64
  %r167 = alloca ptr
  %r172 = alloca ptr
  %r177 = alloca i64
  %r184 = alloca ptr
  %r195 = alloca ptr
  %r196 = alloca i1
  %r206 = alloca i64
  %r219 = alloca ptr
  %r221 = alloca i64
  %r227 = alloca ptr
  %r229 = alloca i64
  %r239 = alloca i64
  %r243 = alloca i64
  %r249 = alloca ptr
  %r255 = alloca ptr
  %r261 = alloca i64
  %r269 = alloca ptr
  %r271 = alloca i64
  %r277 = alloca ptr
  %r279 = alloca i64
  %r289 = alloca i64
  %r299 = alloca ptr
  %r307 = alloca i64
  %r308 = alloca ptr
  %r322 = alloca ptr
  %r334 = alloca ptr
  %r341 = alloca ptr
  %r346 = alloca ptr
  %r362 = alloca i64
  %r368 = alloca ptr
  %r373 = alloca ptr
  %r379 = alloca i64
  %r383 = alloca i64
  %r389 = alloca i64
  %r393 = alloca i64
  %r400 = alloca ptr
  %r407 = alloca ptr
  %r414 = alloca ptr
  %r419 = alloca ptr
  %r424 = alloca ptr
  %r426 = alloca ptr
  %r434 = alloca i64
  %r435 = alloca ptr
  %r449 = alloca ptr
  %r467 = alloca i64
  %r473 = alloca ptr
  %r478 = alloca ptr
  %r484 = alloca i64
  %r488 = alloca i64
  %r494 = alloca i64
  %r498 = alloca i64
  %r505 = alloca ptr
  %r512 = alloca ptr
  %r519 = alloca ptr
  %r524 = alloca ptr
  %r529 = alloca ptr
  %r540 = alloca i64
  %r546 = alloca ptr
  %r551 = alloca ptr
  %r558 = alloca ptr
  %r565 = alloca ptr
  %r572 = alloca ptr
  %r577 = alloca ptr
  %r581 = alloca ptr
  store ptr %arg_root, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2, ptr @.str_55)
  %r4 = call ptr @bs_fs_read(ptr %r3)
  %r5 = getelementptr inbounds i8, ptr %r4, i64 16
  %r6 = load i64, ptr %r5
  %r7 = icmp eq i64 %r6, 0
  br i1 %r7, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r8
  br label %coal_end_3
coal_ok_2:
  %r9 = getelementptr inbounds i8, ptr %r4, i64 24
  %r10 = load i64, ptr %r9
  %r11 = inttoptr i64 %r10 to ptr
  store ptr %r11, ptr %r8
  br label %coal_end_3
coal_end_3:
  %r12 = load ptr, ptr %r8
  store ptr %r12, ptr %r13
  call void @bs_inc_rc(ptr %r12)
  %r14 = load ptr, ptr %r13
  %r15 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r14)
  store ptr %r15, ptr %r16
  %r17 = load ptr, ptr %r1
  %r18 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r17)
  store ptr %r18, ptr %r19
  %r20 = call ptr @bs_map_new()
  store ptr %r20, ptr %r21
  %r22 = call ptr @bs_map_new()
  store ptr %r22, ptr %r23
  %r24 = load ptr, ptr %r19
  %r25 = call ptr @bs_map_keys(ptr %r24)
  %r26 = getelementptr inbounds i8, ptr %r25, i64 12
  %r27 = load i32, ptr %r26
  %r28 = zext i32 %r27 to i64
  %r29 = getelementptr inbounds i8, ptr %r25, i64 24
  %r30 = load ptr, ptr %r29
  store i64 0, ptr %r31
  br label %f_c_4
f_c_4:
  %r33 = load i64, ptr %r31
  %r34 = icmp slt i64 %r33, %r28
  br i1 %r34, label %f_b_5, label %f_e_7
f_b_5:
  %r35 = getelementptr inbounds i64, ptr %r30, i64 %r33
  %r36 = load i64, ptr %r35
  %r37 = inttoptr i64 %r36 to ptr
  store ptr %r37, ptr %r32
  %r38 = load ptr, ptr %r32
  %r39 = call ptr @bs_str_concat(ptr @.str_308, ptr %r38)
  store ptr %r39, ptr %r40
  %r41 = load ptr, ptr %r21
  %r42 = load ptr, ptr %r32
  %r43 = load ptr, ptr %r40
  call void @bs_inc_rc(ptr %r43)
  %r44 = ptrtoint ptr %r43 to i64
  %r45 = call ptr @bs_map_set_mut(ptr %r41, ptr %r42, i64 %r44)
  store ptr %r45, ptr %r21
  %r46 = load ptr, ptr %r23
  %r47 = load ptr, ptr %r40
  %r48 = load ptr, ptr %r32
  call void @bs_inc_rc(ptr %r48)
  %r49 = ptrtoint ptr %r48 to i64
  %r50 = call ptr @bs_map_set_mut(ptr %r46, ptr %r47, i64 %r49)
  store ptr %r50, ptr %r23
  br label %f_s_6
f_s_6:
  %r51 = add i64 %r33, 1
  store i64 %r51, ptr %r31
  br label %f_c_4
f_e_7:
  br label %w_c_8
w_c_8:
  br i1 true, label %w_b_9, label %w_e_10
w_b_9:
  %r52 = sub i64 0, 1
  store i64 %r52, ptr %r53
  store i1 false, ptr %r54
  br label %w_c_11
w_c_11:
  br i1 true, label %w_b_12, label %w_e_13
w_b_12:
  %r55 = call ptr @bs_cli_read_line()
  store i64 0, ptr %r56
  %r57 = getelementptr inbounds i8, ptr %r55, i64 16
  %r58 = load i64, ptr %r57
  %r59 = icmp eq i64 %r58, 0
  br i1 %r59, label %m_arm_15, label %m_next_16
m_arm_15:
  store i64 0, ptr %r60
  br i1 true, label %if_t_17, label %if_e_18
if_t_17:
  store i1 true, ptr %r54
  br label %w_e_13
if_e_18:
  br label %if_x_19
if_x_19:
  %r61 = load i64, ptr %r60
  store i64 %r61, ptr %r56
  br label %m_end_14
m_next_16:
  %r62 = getelementptr inbounds i8, ptr %r55, i64 16
  %r63 = load i64, ptr %r62
  %r64 = icmp eq i64 %r63, 1
  br i1 %r64, label %m_arm_20, label %m_next_21
m_arm_20:
  %r65 = getelementptr inbounds i8, ptr %r55, i64 24
  %r66 = load i64, ptr %r65
  %r68 = inttoptr i64 %r66 to ptr
  store ptr %r68, ptr %r67
  store i64 0, ptr %r69
  br i1 true, label %if_t_22, label %if_e_23
if_t_22:
  %r70 = load ptr, ptr %r67
  %r71 = call i8 @bs_str_eq(ptr %r70, ptr @.str_4)
  %r72 = icmp ne i8 %r71, 0
  store i64 0, ptr %r73
  br i1 %r72, label %if_t_25, label %if_e_26
if_t_25:
  br label %w_e_13
if_e_26:
  br label %if_x_27
if_x_27:
  %r74 = load i64, ptr %r73
  %r75 = load ptr, ptr %r67
  %r76 = call ptr @bs_str_lower(ptr %r75)
  %r77 = call i8 @bs_str_starts_with(ptr %r76, ptr @.str_309)
  %r78 = icmp ne i8 %r77, 0
  store i64 0, ptr %r79
  br i1 %r78, label %if_t_28, label %if_e_29
if_t_28:
  %r80 = load ptr, ptr %r67
  %r81 = load ptr, ptr %r67
  %r82 = getelementptr inbounds i8, ptr %r81, i64 12
  %r83 = load i32, ptr %r82
  %r84 = zext i32 %r83 to i64
  %r85 = call ptr @bs_str_slice(ptr %r80, i64 15, i64 %r84)
  %r86 = call ptr @bs_str_trim(ptr %r85)
  store ptr %r86, ptr %r87
  %r88 = load ptr, ptr %r87
  %r89 = call ptr @bs_str_to_int(ptr %r88)
  %r90 = getelementptr inbounds i8, ptr %r89, i64 16
  %r91 = load i64, ptr %r90
  %r92 = icmp eq i64 %r91, 0
  br i1 %r92, label %coal_fb_31, label %coal_ok_32
coal_fb_31:
  %r94 = sub i64 0, 1
  store i64 %r94, ptr %r93
  br label %coal_end_33
coal_ok_32:
  %r95 = getelementptr inbounds i8, ptr %r89, i64 24
  %r96 = load i64, ptr %r95
  store i64 %r96, ptr %r93
  br label %coal_end_33
coal_end_33:
  %r97 = load i64, ptr %r93
  store i64 %r97, ptr %r53
  %r98 = load ptr, ptr %r87
  call void @bs_dec_rc(ptr %r98)
  store i64 0, ptr %r79
  br label %if_x_30
if_e_29:
  br label %if_x_30
if_x_30:
  %r99 = load i64, ptr %r79
  store i64 %r99, ptr %r69
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r100 = load i64, ptr %r69
  store i64 %r100, ptr %r56
  br label %m_end_14
m_next_21:
  br label %m_end_14
m_end_14:
  %r101 = load i64, ptr %r56
  br label %w_c_11
w_e_13:
  %r103 = load i1, ptr %r54
  store i1 %r103, ptr %r102
  br i1 %r103, label %sc_end_35, label %sc_rhs_34
sc_rhs_34:
  %r104 = load i64, ptr %r53
  %r105 = icmp sle i64 %r104, 0
  store i1 %r105, ptr %r102
  br label %sc_end_35
sc_end_35:
  %r106 = load i1, ptr %r102
  store i64 0, ptr %r107
  br i1 %r106, label %if_t_36, label %if_e_37
if_t_36:
  br label %w_e_10
if_e_37:
  br label %if_x_38
if_x_38:
  %r108 = load i64, ptr %r107
  %r109 = load i64, ptr %r53
  %r110 = call ptr @bs_cli_read_exact(i64 %r109)
  store ptr %r110, ptr %r111
  %r112 = load ptr, ptr %r111
  %r113 = call ptr @bs_json_get_str(ptr %r112, ptr @.str_310)
  %r114 = getelementptr inbounds i8, ptr %r113, i64 16
  %r115 = load i64, ptr %r114
  %r116 = icmp eq i64 %r115, 0
  br i1 %r116, label %coal_fb_39, label %coal_ok_40
coal_fb_39:
  store ptr @.str_4, ptr %r117
  br label %coal_end_41
coal_ok_40:
  %r118 = getelementptr inbounds i8, ptr %r113, i64 24
  %r119 = load i64, ptr %r118
  %r120 = inttoptr i64 %r119 to ptr
  store ptr %r120, ptr %r117
  br label %coal_end_41
coal_end_41:
  %r121 = load ptr, ptr %r117
  store ptr %r121, ptr %r122
  call void @bs_inc_rc(ptr %r121)
  %r123 = load ptr, ptr %r111
  %r124 = call ptr @bs_fn_boundaries_main_bs_lsp_extract_id(ptr %r123)
  store ptr %r124, ptr %r125
  %r126 = load ptr, ptr %r122
  %r127 = call i8 @bs_str_eq(ptr %r126, ptr @.str_311)
  %r128 = icmp ne i8 %r127, 0
  store i64 0, ptr %r129
  br i1 %r128, label %if_t_42, label %if_e_43
if_t_42:
  %r130 = load ptr, ptr %r125
  %r131 = call ptr @bs_fn_core_lsp_bs_lsp_initialize_resp(ptr %r130)
  %r132 = call ptr @bs_fn_core_lsp_bs_lsp_frame(ptr %r131)
  call void @bs_cli_write_raw(ptr %r132)
  br label %w_c_8
if_e_43:
  br label %if_x_44
if_x_44:
  %r133 = load i64, ptr %r129
  %r134 = load ptr, ptr %r122
  %r135 = call i8 @bs_str_eq(ptr %r134, ptr @.str_312)
  %r136 = icmp ne i8 %r135, 0
  store i64 0, ptr %r137
  br i1 %r136, label %if_t_45, label %if_e_46
if_t_45:
  %r138 = load ptr, ptr %r125
  %r139 = call ptr @bs_str_concat(ptr @.str_313, ptr %r138)
  %r140 = call ptr @bs_str_concat(ptr %r139, ptr @.str_314)
  %r141 = call ptr @bs_fn_core_lsp_bs_lsp_frame(ptr %r140)
  call void @bs_cli_write_raw(ptr %r141)
  br label %w_c_8
if_e_46:
  br label %if_x_47
if_x_47:
  %r142 = load i64, ptr %r137
  %r143 = load ptr, ptr %r122
  %r144 = call i8 @bs_str_eq(ptr %r143, ptr @.str_315)
  %r145 = icmp ne i8 %r144, 0
  store i64 0, ptr %r146
  br i1 %r145, label %if_t_48, label %if_e_49
if_t_48:
  br label %w_e_10
if_e_49:
  br label %if_x_50
if_x_50:
  %r147 = load i64, ptr %r146
  %r150 = load ptr, ptr %r122
  %r151 = call i8 @bs_str_eq(ptr %r150, ptr @.str_316)
  %r152 = icmp ne i8 %r151, 0
  store i1 %r152, ptr %r149
  br i1 %r152, label %sc_end_52, label %sc_rhs_51
sc_rhs_51:
  %r153 = load ptr, ptr %r122
  %r154 = call i8 @bs_str_eq(ptr %r153, ptr @.str_317)
  %r155 = icmp ne i8 %r154, 0
  store i1 %r155, ptr %r149
  br label %sc_end_52
sc_end_52:
  %r156 = load i1, ptr %r149
  store i1 %r156, ptr %r148
  br i1 %r156, label %sc_end_54, label %sc_rhs_53
sc_rhs_53:
  %r157 = load ptr, ptr %r122
  %r158 = call i8 @bs_str_eq(ptr %r157, ptr @.str_318)
  %r159 = icmp ne i8 %r158, 0
  store i1 %r159, ptr %r148
  br label %sc_end_54
sc_end_54:
  %r160 = load i1, ptr %r148
  store i64 0, ptr %r161
  br i1 %r160, label %if_t_55, label %if_e_56
if_t_55:
  %r162 = load ptr, ptr %r111
  %r163 = call ptr @bs_json_get_str(ptr %r162, ptr @.str_319)
  %r164 = getelementptr inbounds i8, ptr %r163, i64 16
  %r165 = load i64, ptr %r164
  %r166 = icmp eq i64 %r165, 0
  br i1 %r166, label %coal_fb_58, label %coal_ok_59
coal_fb_58:
  store ptr @.str_4, ptr %r167
  br label %coal_end_60
coal_ok_59:
  %r168 = getelementptr inbounds i8, ptr %r163, i64 24
  %r169 = load i64, ptr %r168
  %r170 = inttoptr i64 %r169 to ptr
  store ptr %r170, ptr %r167
  br label %coal_end_60
coal_end_60:
  %r171 = load ptr, ptr %r167
  store ptr %r171, ptr %r172
  call void @bs_inc_rc(ptr %r171)
  %r173 = load ptr, ptr %r23
  %r174 = load ptr, ptr %r172
  %r175 = call i8 @bs_map_has(ptr %r173, ptr %r174)
  %r176 = icmp ne i8 %r175, 0
  store i64 0, ptr %r177
  br i1 %r176, label %if_t_61, label %if_e_62
if_t_61:
  %r178 = load ptr, ptr %r23
  %r179 = load ptr, ptr %r172
  %r180 = call ptr @bs_map_get(ptr %r178, ptr %r179)
  %r181 = getelementptr inbounds i8, ptr %r180, i64 16
  %r182 = load i64, ptr %r181
  %r183 = icmp eq i64 %r182, 0
  br i1 %r183, label %coal_fb_64, label %coal_ok_65
coal_fb_64:
  store ptr @.str_4, ptr %r184
  br label %coal_end_66
coal_ok_65:
  %r185 = getelementptr inbounds i8, ptr %r180, i64 24
  %r186 = load i64, ptr %r185
  %r187 = inttoptr i64 %r186 to ptr
  store ptr %r187, ptr %r184
  br label %coal_end_66
coal_end_66:
  %r188 = load ptr, ptr %r184
  call void @bs_inc_rc(ptr %r188)
  %r189 = ptrtoint ptr %r188 to i64
  store i64 %r189, ptr %r177
  br label %if_x_63
if_e_62:
  %r190 = load ptr, ptr %r172
  %r191 = call ptr @bs_fn_boundaries_main_bs_lsp_uri_to_rel_path(ptr %r190)
  %r192 = ptrtoint ptr %r191 to i64
  store i64 %r192, ptr %r177
  br label %if_x_63
if_x_63:
  %r193 = load i64, ptr %r177
  %r194 = inttoptr i64 %r193 to ptr
  store ptr %r194, ptr %r195
  call void @bs_inc_rc(ptr %r194)
  %r197 = load ptr, ptr %r172
  %r198 = call i8 @bs_str_eq(ptr %r197, ptr @.str_4)
  %r199 = icmp ne i8 %r198, 0
  %r200 = xor i1 %r199, true
  store i1 %r200, ptr %r196
  br i1 %r200, label %sc_rhs_67, label %sc_end_68
sc_rhs_67:
  %r201 = load ptr, ptr %r195
  %r202 = call i8 @bs_str_eq(ptr %r201, ptr @.str_4)
  %r203 = icmp ne i8 %r202, 0
  %r204 = xor i1 %r203, true
  store i1 %r204, ptr %r196
  br label %sc_end_68
sc_end_68:
  %r205 = load i1, ptr %r196
  store i64 0, ptr %r206
  br i1 %r205, label %if_t_69, label %if_e_70
if_t_69:
  %r207 = load ptr, ptr %r21
  %r208 = load ptr, ptr %r195
  %r209 = load ptr, ptr %r172
  call void @bs_inc_rc(ptr %r209)
  %r210 = ptrtoint ptr %r209 to i64
  %r211 = call ptr @bs_map_set_mut(ptr %r207, ptr %r208, i64 %r210)
  store ptr %r211, ptr %r21
  %r212 = load ptr, ptr %r23
  %r213 = load ptr, ptr %r172
  %r214 = load ptr, ptr %r195
  call void @bs_inc_rc(ptr %r214)
  %r215 = ptrtoint ptr %r214 to i64
  %r216 = call ptr @bs_map_set_mut(ptr %r212, ptr %r213, i64 %r215)
  store ptr %r216, ptr %r23
  %r217 = load ptr, ptr %r111
  %r218 = call ptr @bs_json_get_str(ptr %r217, ptr @.str_320)
  store ptr %r218, ptr %r219
  %r220 = load ptr, ptr %r219
  store i64 0, ptr %r221
  %r222 = getelementptr inbounds i8, ptr %r220, i64 16
  %r223 = load i64, ptr %r222
  %r224 = icmp eq i64 %r223, 1
  br i1 %r224, label %m_arm_73, label %m_next_74
m_arm_73:
  %r225 = getelementptr inbounds i8, ptr %r220, i64 24
  %r226 = load i64, ptr %r225
  %r228 = inttoptr i64 %r226 to ptr
  store ptr %r228, ptr %r227
  store i64 0, ptr %r229
  br i1 true, label %if_t_75, label %if_e_76
if_t_75:
  %r230 = load ptr, ptr %r19
  %r231 = load ptr, ptr %r195
  %r232 = load ptr, ptr %r227
  call void @bs_inc_rc(ptr %r232)
  %r233 = ptrtoint ptr %r232 to i64
  %r234 = call ptr @bs_map_set_mut(ptr %r230, ptr %r231, i64 %r233)
  store ptr %r234, ptr %r19
  store i64 0, ptr %r229
  br label %if_x_77
if_e_76:
  br label %if_x_77
if_x_77:
  %r235 = load i64, ptr %r229
  store i64 %r235, ptr %r221
  br label %m_end_72
m_next_74:
  %r236 = getelementptr inbounds i8, ptr %r220, i64 16
  %r237 = load i64, ptr %r236
  %r238 = icmp eq i64 %r237, 0
  br i1 %r238, label %m_arm_78, label %m_next_79
m_arm_78:
  store i64 0, ptr %r239
  br i1 true, label %if_t_80, label %if_e_81
if_t_80:
  %r240 = load ptr, ptr %r122
  %r241 = call i8 @bs_str_eq(ptr %r240, ptr @.str_318)
  %r242 = icmp ne i8 %r241, 0
  store i64 0, ptr %r243
  br i1 %r242, label %if_t_83, label %if_e_84
if_t_83:
  %r244 = load ptr, ptr %r111
  %r245 = call ptr @bs_json_get_list(ptr %r244, ptr @.str_321)
  %r246 = getelementptr inbounds i8, ptr %r245, i64 16
  %r247 = load i64, ptr %r246
  %r248 = icmp eq i64 %r247, 0
  br i1 %r248, label %coal_fb_86, label %coal_ok_87
coal_fb_86:
  %r250 = call ptr @bs_list_alloc(i64 0)
  store ptr %r250, ptr %r249
  br label %coal_end_88
coal_ok_87:
  %r251 = getelementptr inbounds i8, ptr %r245, i64 24
  %r252 = load i64, ptr %r251
  %r253 = inttoptr i64 %r252 to ptr
  store ptr %r253, ptr %r249
  br label %coal_end_88
coal_end_88:
  %r254 = load ptr, ptr %r249
  store ptr %r254, ptr %r255
  call void @bs_inc_rc(ptr %r254)
  %r256 = load ptr, ptr %r255
  %r257 = getelementptr inbounds i8, ptr %r256, i64 12
  %r258 = load i32, ptr %r257
  %r259 = zext i32 %r258 to i64
  %r260 = icmp sgt i64 %r259, 0
  store i64 0, ptr %r261
  br i1 %r260, label %if_t_89, label %if_e_90
if_t_89:
  %r262 = load ptr, ptr %r255
  %r263 = getelementptr inbounds i8, ptr %r262, i64 24
  %r264 = load ptr, ptr %r263
  %r265 = getelementptr inbounds i64, ptr %r264, i64 0
  %r266 = load i64, ptr %r265
  %r267 = inttoptr i64 %r266 to ptr
  %r268 = call ptr @bs_json_get_str(ptr %r267, ptr @.str_322)
  store ptr %r268, ptr %r269
  %r270 = load ptr, ptr %r269
  store i64 0, ptr %r271
  %r272 = getelementptr inbounds i8, ptr %r270, i64 16
  %r273 = load i64, ptr %r272
  %r274 = icmp eq i64 %r273, 1
  br i1 %r274, label %m_arm_93, label %m_next_94
m_arm_93:
  %r275 = getelementptr inbounds i8, ptr %r270, i64 24
  %r276 = load i64, ptr %r275
  %r278 = inttoptr i64 %r276 to ptr
  store ptr %r278, ptr %r277
  store i64 0, ptr %r279
  br i1 true, label %if_t_95, label %if_e_96
if_t_95:
  %r280 = load ptr, ptr %r19
  %r281 = load ptr, ptr %r195
  %r282 = load ptr, ptr %r277
  call void @bs_inc_rc(ptr %r282)
  %r283 = ptrtoint ptr %r282 to i64
  %r284 = call ptr @bs_map_set_mut(ptr %r280, ptr %r281, i64 %r283)
  store ptr %r284, ptr %r19
  store i64 0, ptr %r279
  br label %if_x_97
if_e_96:
  br label %if_x_97
if_x_97:
  %r285 = load i64, ptr %r279
  store i64 %r285, ptr %r271
  br label %m_end_92
m_next_94:
  %r286 = getelementptr inbounds i8, ptr %r270, i64 16
  %r287 = load i64, ptr %r286
  %r288 = icmp eq i64 %r287, 0
  br i1 %r288, label %m_arm_98, label %m_next_99
m_arm_98:
  store i64 0, ptr %r289
  br i1 true, label %if_t_100, label %if_e_101
if_t_100:
  store i64 0, ptr %r289
  br label %if_x_102
if_e_101:
  br label %if_x_102
if_x_102:
  %r290 = load i64, ptr %r289
  store i64 %r290, ptr %r271
  br label %m_end_92
m_next_99:
  br label %m_end_92
m_end_92:
  %r291 = load i64, ptr %r271
  %r292 = load ptr, ptr %r269
  call void @bs_dec_rc(ptr %r292)
  store i64 %r291, ptr %r261
  br label %if_x_91
if_e_90:
  br label %if_x_91
if_x_91:
  %r293 = load i64, ptr %r261
  %r294 = load ptr, ptr %r255
  call void @bs_dec_rc(ptr %r294)
  store i64 %r293, ptr %r243
  br label %if_x_85
if_e_84:
  br label %if_x_85
if_x_85:
  %r295 = load i64, ptr %r243
  store i64 %r295, ptr %r239
  br label %if_x_82
if_e_81:
  br label %if_x_82
if_x_82:
  %r296 = load i64, ptr %r239
  store i64 %r296, ptr %r221
  br label %m_end_72
m_next_79:
  br label %m_end_72
m_end_72:
  %r297 = load i64, ptr %r221
  %r298 = call ptr @bs_list_alloc(i64 0)
  store ptr %r298, ptr %r299
  %r300 = load ptr, ptr %r19
  %r301 = call ptr @bs_map_keys(ptr %r300)
  %r302 = getelementptr inbounds i8, ptr %r301, i64 12
  %r303 = load i32, ptr %r302
  %r304 = zext i32 %r303 to i64
  %r305 = getelementptr inbounds i8, ptr %r301, i64 24
  %r306 = load ptr, ptr %r305
  store i64 0, ptr %r307
  br label %f_c_103
f_c_103:
  %r309 = load i64, ptr %r307
  %r310 = icmp slt i64 %r309, %r304
  br i1 %r310, label %f_b_104, label %f_e_106
f_b_104:
  %r311 = getelementptr inbounds i64, ptr %r306, i64 %r309
  %r312 = load i64, ptr %r311
  %r313 = inttoptr i64 %r312 to ptr
  store ptr %r313, ptr %r308
  %r314 = load ptr, ptr %r299
  %r315 = load ptr, ptr %r308
  %r316 = load ptr, ptr %r19
  %r317 = load ptr, ptr %r308
  %r318 = call ptr @bs_map_get(ptr %r316, ptr %r317)
  %r319 = getelementptr inbounds i8, ptr %r318, i64 16
  %r320 = load i64, ptr %r319
  %r321 = icmp eq i64 %r320, 0
  br i1 %r321, label %coal_fb_107, label %coal_ok_108
coal_fb_107:
  store ptr @.str_4, ptr %r322
  br label %coal_end_109
coal_ok_108:
  %r323 = getelementptr inbounds i8, ptr %r318, i64 24
  %r324 = load i64, ptr %r323
  %r325 = inttoptr i64 %r324 to ptr
  store ptr %r325, ptr %r322
  br label %coal_end_109
coal_end_109:
  %r326 = load ptr, ptr %r322
  %r327 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r315, ptr %r326)
  call void @bs_inc_rc(ptr %r327)
  %r328 = ptrtoint ptr %r327 to i64
  %r329 = call ptr @bs_list_push(ptr %r314, i64 %r328)
  store ptr %r329, ptr %r299
  br label %f_s_105
f_s_105:
  %r330 = add i64 %r309, 1
  store i64 %r330, ptr %r307
  br label %f_c_103
f_e_106:
  %r331 = load ptr, ptr %r16
  %r332 = load ptr, ptr %r299
  %r333 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r331, ptr %r332)
  store ptr %r333, ptr %r334
  %r335 = load ptr, ptr %r19
  %r336 = load ptr, ptr %r195
  %r337 = call ptr @bs_map_get(ptr %r335, ptr %r336)
  %r338 = getelementptr inbounds i8, ptr %r337, i64 16
  %r339 = load i64, ptr %r338
  %r340 = icmp eq i64 %r339, 0
  br i1 %r340, label %coal_fb_110, label %coal_ok_111
coal_fb_110:
  store ptr @.str_4, ptr %r341
  br label %coal_end_112
coal_ok_111:
  %r342 = getelementptr inbounds i8, ptr %r337, i64 24
  %r343 = load i64, ptr %r342
  %r344 = inttoptr i64 %r343 to ptr
  store ptr %r344, ptr %r341
  br label %coal_end_112
coal_end_112:
  %r345 = load ptr, ptr %r341
  store ptr %r345, ptr %r346
  call void @bs_inc_rc(ptr %r345)
  %r347 = load ptr, ptr %r172
  %r348 = load ptr, ptr %r195
  %r349 = load ptr, ptr %r334
  %r350 = load ptr, ptr %r346
  %r351 = call ptr @bs_fn_core_lsp_bs_lsp_diagnostics_notif(ptr %r347, ptr %r348, ptr %r349, ptr %r350)
  %r352 = call ptr @bs_fn_core_lsp_bs_lsp_frame(ptr %r351)
  call void @bs_cli_write_raw(ptr %r352)
  %r353 = load ptr, ptr %r346
  call void @bs_dec_rc(ptr %r353)
  %r354 = load ptr, ptr %r334
  call void @bs_dec_rc(ptr %r354)
  %r355 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r355)
  %r356 = load ptr, ptr %r219
  call void @bs_dec_rc(ptr %r356)
  store i64 0, ptr %r206
  br label %if_x_71
if_e_70:
  br label %if_x_71
if_x_71:
  %r357 = load i64, ptr %r206
  br label %w_c_8
if_e_56:
  br label %if_x_57
if_x_57:
  %r358 = load i64, ptr %r161
  %r359 = load ptr, ptr %r122
  %r360 = call i8 @bs_str_eq(ptr %r359, ptr @.str_323)
  %r361 = icmp ne i8 %r360, 0
  store i64 0, ptr %r362
  br i1 %r361, label %if_t_113, label %if_e_114
if_t_113:
  %r363 = load ptr, ptr %r111
  %r364 = call ptr @bs_json_get_str(ptr %r363, ptr @.str_319)
  %r365 = getelementptr inbounds i8, ptr %r364, i64 16
  %r366 = load i64, ptr %r365
  %r367 = icmp eq i64 %r366, 0
  br i1 %r367, label %coal_fb_116, label %coal_ok_117
coal_fb_116:
  store ptr @.str_4, ptr %r368
  br label %coal_end_118
coal_ok_117:
  %r369 = getelementptr inbounds i8, ptr %r364, i64 24
  %r370 = load i64, ptr %r369
  %r371 = inttoptr i64 %r370 to ptr
  store ptr %r371, ptr %r368
  br label %coal_end_118
coal_end_118:
  %r372 = load ptr, ptr %r368
  store ptr %r372, ptr %r373
  call void @bs_inc_rc(ptr %r372)
  %r374 = load ptr, ptr %r111
  %r375 = call ptr @bs_json_get_int(ptr %r374, ptr @.str_324)
  %r376 = getelementptr inbounds i8, ptr %r375, i64 16
  %r377 = load i64, ptr %r376
  %r378 = icmp eq i64 %r377, 0
  br i1 %r378, label %coal_fb_119, label %coal_ok_120
coal_fb_119:
  store i64 0, ptr %r379
  br label %coal_end_121
coal_ok_120:
  %r380 = getelementptr inbounds i8, ptr %r375, i64 24
  %r381 = load i64, ptr %r380
  store i64 %r381, ptr %r379
  br label %coal_end_121
coal_end_121:
  %r382 = load i64, ptr %r379
  store i64 %r382, ptr %r383
  %r384 = load ptr, ptr %r111
  %r385 = call ptr @bs_json_get_int(ptr %r384, ptr @.str_325)
  %r386 = getelementptr inbounds i8, ptr %r385, i64 16
  %r387 = load i64, ptr %r386
  %r388 = icmp eq i64 %r387, 0
  br i1 %r388, label %coal_fb_122, label %coal_ok_123
coal_fb_122:
  store i64 0, ptr %r389
  br label %coal_end_124
coal_ok_123:
  %r390 = getelementptr inbounds i8, ptr %r385, i64 24
  %r391 = load i64, ptr %r390
  store i64 %r391, ptr %r389
  br label %coal_end_124
coal_end_124:
  %r392 = load i64, ptr %r389
  store i64 %r392, ptr %r393
  %r394 = load ptr, ptr %r23
  %r395 = load ptr, ptr %r373
  %r396 = call ptr @bs_map_get(ptr %r394, ptr %r395)
  %r397 = getelementptr inbounds i8, ptr %r396, i64 16
  %r398 = load i64, ptr %r397
  %r399 = icmp eq i64 %r398, 0
  br i1 %r399, label %coal_fb_125, label %coal_ok_126
coal_fb_125:
  %r401 = load ptr, ptr %r373
  %r402 = call ptr @bs_fn_boundaries_main_bs_lsp_uri_to_rel_path(ptr %r401)
  store ptr %r402, ptr %r400
  br label %coal_end_127
coal_ok_126:
  %r403 = getelementptr inbounds i8, ptr %r396, i64 24
  %r404 = load i64, ptr %r403
  %r405 = inttoptr i64 %r404 to ptr
  store ptr %r405, ptr %r400
  br label %coal_end_127
coal_end_127:
  %r406 = load ptr, ptr %r400
  store ptr %r406, ptr %r407
  call void @bs_inc_rc(ptr %r406)
  %r408 = load ptr, ptr %r19
  %r409 = load ptr, ptr %r407
  %r410 = call ptr @bs_map_get(ptr %r408, ptr %r409)
  %r411 = getelementptr inbounds i8, ptr %r410, i64 16
  %r412 = load i64, ptr %r411
  %r413 = icmp eq i64 %r412, 0
  br i1 %r413, label %coal_fb_128, label %coal_ok_129
coal_fb_128:
  store ptr @.str_4, ptr %r414
  br label %coal_end_130
coal_ok_129:
  %r415 = getelementptr inbounds i8, ptr %r410, i64 24
  %r416 = load i64, ptr %r415
  %r417 = inttoptr i64 %r416 to ptr
  store ptr %r417, ptr %r414
  br label %coal_end_130
coal_end_130:
  %r418 = load ptr, ptr %r414
  store ptr %r418, ptr %r419
  call void @bs_inc_rc(ptr %r418)
  %r420 = load ptr, ptr %r419
  %r421 = load i64, ptr %r383
  %r422 = load i64, ptr %r393
  %r423 = call ptr @bs_fn_core_lsp_bs_lsp_word_at(ptr %r420, i64 %r421, i64 %r422)
  store ptr %r423, ptr %r424
  %r425 = call ptr @bs_list_alloc(i64 0)
  store ptr %r425, ptr %r426
  %r427 = load ptr, ptr %r19
  %r428 = call ptr @bs_map_keys(ptr %r427)
  %r429 = getelementptr inbounds i8, ptr %r428, i64 12
  %r430 = load i32, ptr %r429
  %r431 = zext i32 %r430 to i64
  %r432 = getelementptr inbounds i8, ptr %r428, i64 24
  %r433 = load ptr, ptr %r432
  store i64 0, ptr %r434
  br label %f_c_131
f_c_131:
  %r436 = load i64, ptr %r434
  %r437 = icmp slt i64 %r436, %r431
  br i1 %r437, label %f_b_132, label %f_e_134
f_b_132:
  %r438 = getelementptr inbounds i64, ptr %r433, i64 %r436
  %r439 = load i64, ptr %r438
  %r440 = inttoptr i64 %r439 to ptr
  store ptr %r440, ptr %r435
  %r441 = load ptr, ptr %r426
  %r442 = load ptr, ptr %r435
  %r443 = load ptr, ptr %r19
  %r444 = load ptr, ptr %r435
  %r445 = call ptr @bs_map_get(ptr %r443, ptr %r444)
  %r446 = getelementptr inbounds i8, ptr %r445, i64 16
  %r447 = load i64, ptr %r446
  %r448 = icmp eq i64 %r447, 0
  br i1 %r448, label %coal_fb_135, label %coal_ok_136
coal_fb_135:
  store ptr @.str_4, ptr %r449
  br label %coal_end_137
coal_ok_136:
  %r450 = getelementptr inbounds i8, ptr %r445, i64 24
  %r451 = load i64, ptr %r450
  %r452 = inttoptr i64 %r451 to ptr
  store ptr %r452, ptr %r449
  br label %coal_end_137
coal_end_137:
  %r453 = load ptr, ptr %r449
  %r454 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r442, ptr %r453)
  call void @bs_inc_rc(ptr %r454)
  %r455 = ptrtoint ptr %r454 to i64
  %r456 = call ptr @bs_list_push(ptr %r441, i64 %r455)
  store ptr %r456, ptr %r426
  br label %f_s_133
f_s_133:
  %r457 = add i64 %r436, 1
  store i64 %r457, ptr %r434
  br label %f_c_131
f_e_134:
  %r458 = load ptr, ptr %r125
  %r459 = load ptr, ptr %r424
  %r460 = load ptr, ptr %r426
  %r461 = call ptr @bs_fn_core_lsp_bs_lsp_hover_resp(ptr %r458, ptr %r459, ptr %r460)
  %r462 = call ptr @bs_fn_core_lsp_bs_lsp_frame(ptr %r461)
  call void @bs_cli_write_raw(ptr %r462)
  br label %w_c_8
if_e_114:
  br label %if_x_115
if_x_115:
  %r463 = load i64, ptr %r362
  %r464 = load ptr, ptr %r122
  %r465 = call i8 @bs_str_eq(ptr %r464, ptr @.str_326)
  %r466 = icmp ne i8 %r465, 0
  store i64 0, ptr %r467
  br i1 %r466, label %if_t_138, label %if_e_139
if_t_138:
  %r468 = load ptr, ptr %r111
  %r469 = call ptr @bs_json_get_str(ptr %r468, ptr @.str_319)
  %r470 = getelementptr inbounds i8, ptr %r469, i64 16
  %r471 = load i64, ptr %r470
  %r472 = icmp eq i64 %r471, 0
  br i1 %r472, label %coal_fb_141, label %coal_ok_142
coal_fb_141:
  store ptr @.str_4, ptr %r473
  br label %coal_end_143
coal_ok_142:
  %r474 = getelementptr inbounds i8, ptr %r469, i64 24
  %r475 = load i64, ptr %r474
  %r476 = inttoptr i64 %r475 to ptr
  store ptr %r476, ptr %r473
  br label %coal_end_143
coal_end_143:
  %r477 = load ptr, ptr %r473
  store ptr %r477, ptr %r478
  call void @bs_inc_rc(ptr %r477)
  %r479 = load ptr, ptr %r111
  %r480 = call ptr @bs_json_get_int(ptr %r479, ptr @.str_324)
  %r481 = getelementptr inbounds i8, ptr %r480, i64 16
  %r482 = load i64, ptr %r481
  %r483 = icmp eq i64 %r482, 0
  br i1 %r483, label %coal_fb_144, label %coal_ok_145
coal_fb_144:
  store i64 0, ptr %r484
  br label %coal_end_146
coal_ok_145:
  %r485 = getelementptr inbounds i8, ptr %r480, i64 24
  %r486 = load i64, ptr %r485
  store i64 %r486, ptr %r484
  br label %coal_end_146
coal_end_146:
  %r487 = load i64, ptr %r484
  store i64 %r487, ptr %r488
  %r489 = load ptr, ptr %r111
  %r490 = call ptr @bs_json_get_int(ptr %r489, ptr @.str_325)
  %r491 = getelementptr inbounds i8, ptr %r490, i64 16
  %r492 = load i64, ptr %r491
  %r493 = icmp eq i64 %r492, 0
  br i1 %r493, label %coal_fb_147, label %coal_ok_148
coal_fb_147:
  store i64 0, ptr %r494
  br label %coal_end_149
coal_ok_148:
  %r495 = getelementptr inbounds i8, ptr %r490, i64 24
  %r496 = load i64, ptr %r495
  store i64 %r496, ptr %r494
  br label %coal_end_149
coal_end_149:
  %r497 = load i64, ptr %r494
  store i64 %r497, ptr %r498
  %r499 = load ptr, ptr %r23
  %r500 = load ptr, ptr %r478
  %r501 = call ptr @bs_map_get(ptr %r499, ptr %r500)
  %r502 = getelementptr inbounds i8, ptr %r501, i64 16
  %r503 = load i64, ptr %r502
  %r504 = icmp eq i64 %r503, 0
  br i1 %r504, label %coal_fb_150, label %coal_ok_151
coal_fb_150:
  %r506 = load ptr, ptr %r478
  %r507 = call ptr @bs_fn_boundaries_main_bs_lsp_uri_to_rel_path(ptr %r506)
  store ptr %r507, ptr %r505
  br label %coal_end_152
coal_ok_151:
  %r508 = getelementptr inbounds i8, ptr %r501, i64 24
  %r509 = load i64, ptr %r508
  %r510 = inttoptr i64 %r509 to ptr
  store ptr %r510, ptr %r505
  br label %coal_end_152
coal_end_152:
  %r511 = load ptr, ptr %r505
  store ptr %r511, ptr %r512
  call void @bs_inc_rc(ptr %r511)
  %r513 = load ptr, ptr %r19
  %r514 = load ptr, ptr %r512
  %r515 = call ptr @bs_map_get(ptr %r513, ptr %r514)
  %r516 = getelementptr inbounds i8, ptr %r515, i64 16
  %r517 = load i64, ptr %r516
  %r518 = icmp eq i64 %r517, 0
  br i1 %r518, label %coal_fb_153, label %coal_ok_154
coal_fb_153:
  store ptr @.str_4, ptr %r519
  br label %coal_end_155
coal_ok_154:
  %r520 = getelementptr inbounds i8, ptr %r515, i64 24
  %r521 = load i64, ptr %r520
  %r522 = inttoptr i64 %r521 to ptr
  store ptr %r522, ptr %r519
  br label %coal_end_155
coal_end_155:
  %r523 = load ptr, ptr %r519
  store ptr %r523, ptr %r524
  call void @bs_inc_rc(ptr %r523)
  %r525 = load ptr, ptr %r524
  %r526 = load i64, ptr %r488
  %r527 = load i64, ptr %r498
  %r528 = call ptr @bs_fn_core_lsp_bs_lsp_word_at(ptr %r525, i64 %r526, i64 %r527)
  store ptr %r528, ptr %r529
  %r530 = load ptr, ptr %r125
  %r531 = load ptr, ptr %r529
  %r532 = load ptr, ptr %r21
  %r533 = load ptr, ptr %r19
  %r534 = call ptr @bs_fn_core_lsp_bs_lsp_definition_resp(ptr %r530, ptr %r531, ptr %r532, ptr %r533)
  %r535 = call ptr @bs_fn_core_lsp_bs_lsp_frame(ptr %r534)
  call void @bs_cli_write_raw(ptr %r535)
  br label %w_c_8
if_e_139:
  br label %if_x_140
if_x_140:
  %r536 = load i64, ptr %r467
  %r537 = load ptr, ptr %r122
  %r538 = call i8 @bs_str_eq(ptr %r537, ptr @.str_327)
  %r539 = icmp ne i8 %r538, 0
  store i64 0, ptr %r540
  br i1 %r539, label %if_t_156, label %if_e_157
if_t_156:
  %r541 = load ptr, ptr %r111
  %r542 = call ptr @bs_json_get_str(ptr %r541, ptr @.str_319)
  %r543 = getelementptr inbounds i8, ptr %r542, i64 16
  %r544 = load i64, ptr %r543
  %r545 = icmp eq i64 %r544, 0
  br i1 %r545, label %coal_fb_159, label %coal_ok_160
coal_fb_159:
  store ptr @.str_4, ptr %r546
  br label %coal_end_161
coal_ok_160:
  %r547 = getelementptr inbounds i8, ptr %r542, i64 24
  %r548 = load i64, ptr %r547
  %r549 = inttoptr i64 %r548 to ptr
  store ptr %r549, ptr %r546
  br label %coal_end_161
coal_end_161:
  %r550 = load ptr, ptr %r546
  store ptr %r550, ptr %r551
  call void @bs_inc_rc(ptr %r550)
  %r552 = load ptr, ptr %r23
  %r553 = load ptr, ptr %r551
  %r554 = call ptr @bs_map_get(ptr %r552, ptr %r553)
  %r555 = getelementptr inbounds i8, ptr %r554, i64 16
  %r556 = load i64, ptr %r555
  %r557 = icmp eq i64 %r556, 0
  br i1 %r557, label %coal_fb_162, label %coal_ok_163
coal_fb_162:
  %r559 = load ptr, ptr %r551
  %r560 = call ptr @bs_fn_boundaries_main_bs_lsp_uri_to_rel_path(ptr %r559)
  store ptr %r560, ptr %r558
  br label %coal_end_164
coal_ok_163:
  %r561 = getelementptr inbounds i8, ptr %r554, i64 24
  %r562 = load i64, ptr %r561
  %r563 = inttoptr i64 %r562 to ptr
  store ptr %r563, ptr %r558
  br label %coal_end_164
coal_end_164:
  %r564 = load ptr, ptr %r558
  store ptr %r564, ptr %r565
  call void @bs_inc_rc(ptr %r564)
  %r566 = load ptr, ptr %r19
  %r567 = load ptr, ptr %r565
  %r568 = call ptr @bs_map_get(ptr %r566, ptr %r567)
  %r569 = getelementptr inbounds i8, ptr %r568, i64 16
  %r570 = load i64, ptr %r569
  %r571 = icmp eq i64 %r570, 0
  br i1 %r571, label %coal_fb_165, label %coal_ok_166
coal_fb_165:
  store ptr @.str_4, ptr %r572
  br label %coal_end_167
coal_ok_166:
  %r573 = getelementptr inbounds i8, ptr %r568, i64 24
  %r574 = load i64, ptr %r573
  %r575 = inttoptr i64 %r574 to ptr
  store ptr %r575, ptr %r572
  br label %coal_end_167
coal_end_167:
  %r576 = load ptr, ptr %r572
  store ptr %r576, ptr %r577
  call void @bs_inc_rc(ptr %r576)
  %r578 = load ptr, ptr %r565
  %r579 = load ptr, ptr %r577
  %r580 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r578, ptr %r579)
  store ptr %r580, ptr %r581
  %r582 = load ptr, ptr %r125
  %r583 = load ptr, ptr %r581
  %r584 = load ptr, ptr %r577
  %r585 = call ptr @bs_fn_core_lsp_bs_lsp_document_symbols_resp(ptr %r582, ptr %r583, ptr %r584)
  %r586 = call ptr @bs_fn_core_lsp_bs_lsp_frame(ptr %r585)
  call void @bs_cli_write_raw(ptr %r586)
  br label %w_c_8
if_e_157:
  br label %if_x_158
if_x_158:
  %r587 = load i64, ptr %r540
  %r588 = load ptr, ptr %r125
  call void @bs_dec_rc(ptr %r588)
  %r589 = load ptr, ptr %r122
  call void @bs_dec_rc(ptr %r589)
  %r590 = load ptr, ptr %r111
  call void @bs_dec_rc(ptr %r590)
  br label %w_c_8
w_e_10:
  %r591 = load ptr, ptr %r23
  call void @bs_dec_rc(ptr %r591)
  %r592 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r592)
  %r593 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r593)
  %r594 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r594)
  %r595 = load ptr, ptr %r13
  call void @bs_dec_rc(ptr %r595)
  ret i64 0

}

define i64 @bs_main() {
entry:
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca i1
  %r5 = alloca i1
  %r6 = alloca i1
  %r7 = alloca i1
  %r8 = alloca i1
  %r9 = alloca i1
  %r10 = alloca i1
  %r11 = alloca i1
  %r12 = alloca i1
  %r13 = alloca i1
  %r14 = alloca i1
  %r15 = alloca ptr
  %r16 = alloca ptr
  %r17 = alloca ptr
  %r18 = alloca ptr
  %r20 = alloca ptr
  %r22 = alloca ptr
  %r23 = alloca i1
  %r24 = alloca i64
  %r38 = alloca ptr
  %r40 = alloca i64
  %r51 = alloca i64
  %r55 = alloca i1
  %r67 = alloca i64
  %r79 = alloca i1
  %r80 = alloca i1
  %r96 = alloca i64
  %r108 = alloca i1
  %r120 = alloca i64
  %r132 = alloca i1
  %r144 = alloca i64
  %r156 = alloca i1
  %r168 = alloca i64
  %r183 = alloca i64
  %r190 = alloca i64
  %r197 = alloca i64
  %r204 = alloca i64
  %r211 = alloca i64
  %r218 = alloca i64
  %r225 = alloca i64
  %r232 = alloca i64
  %r239 = alloca i64
  %r246 = alloca i64
  %r253 = alloca i64
  %r257 = alloca i1
  %r265 = alloca i64
  %r269 = alloca i1
  %r270 = alloca i1
  %r282 = alloca i64
  %r284 = alloca ptr
  %r294 = alloca i1
  %r302 = alloca i64
  %r321 = alloca i64
  %r332 = alloca ptr
  %r336 = alloca i64
  %r346 = alloca i64
  %r359 = alloca i64
  %r369 = alloca i64
  %r375 = alloca i64
  %r386 = alloca ptr
  %r398 = alloca i64
  %r405 = alloca ptr
  %r410 = alloca ptr
  %r413 = alloca ptr
  %r440 = alloca i64
  %r446 = alloca i64
  %r457 = alloca ptr
  %r465 = alloca ptr
  %r470 = alloca ptr
  %r473 = alloca ptr
  %r478 = alloca i64
  %r496 = alloca i64
  %r498 = alloca i64
  %r503 = alloca i64
  %r509 = alloca ptr
  %r519 = alloca ptr
  %r522 = alloca ptr
  %r523 = alloca i64
  %r530 = alloca i64
  %r531 = alloca ptr
  %r542 = alloca ptr
  %r548 = alloca i64
  %r553 = alloca ptr
  %r561 = alloca i64
  %r580 = alloca ptr
  %r583 = alloca ptr
  %r585 = alloca i64
  %r588 = alloca ptr
  %r605 = alloca i64
  %r608 = alloca ptr
  %r611 = alloca ptr
  %r618 = alloca ptr
  %r623 = alloca ptr
  %r626 = alloca ptr
  %r629 = alloca ptr
  %r633 = alloca ptr
  %r635 = alloca i64
  %r638 = alloca ptr
  %r656 = alloca i64
  %r663 = alloca i64
  %r664 = alloca ptr
  %r689 = alloca i64
  %r695 = alloca i64
  %r706 = alloca ptr
  %r709 = alloca ptr
  %r712 = alloca ptr
  %r717 = alloca ptr
  %r719 = alloca i64
  %r722 = alloca ptr
  %r741 = alloca i64
  %r747 = alloca i64
  %r758 = alloca ptr
  %r761 = alloca ptr
  %r765 = alloca ptr
  %r767 = alloca i64
  %r770 = alloca ptr
  %r788 = alloca i64
  %r794 = alloca i64
  %r805 = alloca ptr
  %r810 = alloca i64
  %r817 = alloca i64
  %r823 = alloca ptr
  %r836 = alloca ptr
  %r843 = alloca ptr
  %r859 = alloca i64
  %r865 = alloca i64
  %r876 = alloca ptr
  %r882 = alloca i64
  %r893 = alloca ptr
  %r900 = alloca ptr
  %r916 = alloca i64
  %r922 = alloca i64
  %r933 = alloca ptr
  %r936 = alloca ptr
  %r942 = alloca i64
  %r955 = alloca ptr
  %r958 = alloca ptr
  %r962 = alloca i64
  %r965 = alloca i64
  %r985 = alloca ptr
  %r1003 = alloca i64
  %r1008 = alloca i64
  %r1014 = alloca ptr
  %r1024 = alloca ptr
  %r1040 = alloca i64
  %r1043 = alloca ptr
  %r1044 = alloca i64
  %r1051 = alloca i64
  %r1052 = alloca ptr
  %r1061 = alloca ptr
  %r1067 = alloca ptr
  %r1072 = alloca ptr
  %r1075 = alloca ptr
  %r1081 = alloca i64
  %r1087 = alloca i64
  %r1091 = alloca ptr
  %r1099 = alloca i1
  %r1104 = alloca i64
  %r1127 = alloca i64
  %r1134 = alloca ptr
  %r1139 = alloca ptr
  %r1142 = alloca ptr
  %r1145 = alloca ptr
  %r1149 = alloca ptr
  %r1155 = alloca ptr
  %r1163 = alloca i64
  %r1169 = alloca i64
  %r1171 = alloca i64
  %r1192 = alloca ptr
  %r1195 = alloca ptr
  %r1201 = alloca ptr
  %r1204 = alloca ptr
  %r1206 = alloca ptr
  %r1213 = alloca i64
  %r1214 = alloca ptr
  %r1226 = alloca ptr
  %r1235 = alloca ptr
  %r1243 = alloca i64
  %r1256 = alloca ptr
  %r1262 = alloca i64
  %r1264 = alloca i64
  %r1278 = alloca i64
  %r1279 = alloca ptr
  %r1307 = alloca ptr
  %r1311 = alloca ptr
  %r1313 = alloca ptr
  %r1320 = alloca i64
  %r1321 = alloca ptr
  %r1347 = alloca ptr
  %r1352 = alloca i64
  %r1357 = alloca i64
  %r1359 = alloca i64
  %r1405 = alloca i64
  %r1411 = alloca i64
  %r1422 = alloca ptr
  %r1425 = alloca ptr
  %r1431 = alloca ptr
  %r1438 = alloca ptr
  %r1444 = alloca i64
  %r1447 = alloca ptr
  %r1453 = alloca ptr
  %r1457 = alloca ptr
  %r1465 = alloca ptr
  %r1470 = alloca i64
  %r1475 = alloca i64
  %r1477 = alloca i64
  %r1481 = alloca ptr
  %r1511 = alloca i64
  %r1512 = alloca ptr
  %r1534 = alloca i64
  %r1541 = alloca ptr
  %r1546 = alloca ptr
  %r1549 = alloca ptr
  %r1555 = alloca i64
  %r1573 = alloca ptr
  %r1576 = alloca ptr
  %r1581 = alloca i64
  %r1587 = alloca i64
  %r1595 = alloca i64
  %r1596 = alloca ptr
  %r1608 = alloca ptr
  %r1613 = alloca ptr
  %r1624 = alloca ptr
  %r1628 = alloca ptr
  %r1632 = alloca ptr
  %r1637 = alloca i64
  %r1640 = alloca i64
  %r1643 = alloca i64
  %r1649 = alloca i64
  %r1684 = alloca i64
  %r1690 = alloca i64
  %r1701 = alloca ptr
  %r1707 = alloca i64
  %r1719 = alloca ptr
  %r1725 = alloca ptr
  %r1732 = alloca ptr
  %r1735 = alloca ptr
  %r1738 = alloca ptr
  %r1745 = alloca i64
  %r1746 = alloca ptr
  %r1758 = alloca ptr
  %r1763 = alloca ptr
  %r1769 = alloca ptr
  %r1777 = alloca i64
  %r1800 = alloca i64
  %r1806 = alloca i64
  %r1817 = alloca ptr
  %r1823 = alloca i64
  %r1836 = alloca ptr
  %r1842 = alloca i64
  %r1853 = alloca ptr
  %r1859 = alloca ptr
  %r1866 = alloca ptr
  %r1872 = alloca i64
  %r1889 = alloca ptr
  %r1893 = alloca ptr
  %r1898 = alloca i64
  %r1926 = alloca i64
  %r1932 = alloca i64
  %r1943 = alloca ptr
  %r1958 = alloca i64
  %r1969 = alloca i64
  %r1976 = alloca ptr
  %r1981 = alloca ptr
  %r1984 = alloca ptr
  %r1985 = alloca i1
  %r1993 = alloca i64
  %r1998 = alloca i64
  %r2006 = alloca i64
  %r2027 = alloca ptr
  %r2042 = alloca i64
  %r2047 = alloca ptr
  %r2052 = alloca i64
  %r2060 = alloca i64
  %r2082 = alloca ptr
  %r2088 = alloca i64
  %r2099 = alloca ptr
  %r2120 = alloca i64
  %r2127 = alloca ptr
  %r2132 = alloca ptr
  %r2135 = alloca ptr
  %r2143 = alloca ptr
  %r2148 = alloca i64
  %r2151 = alloca i64
  %r2164 = alloca i64
  %r2170 = alloca ptr
  %r2172 = alloca i64
  %r2175 = alloca ptr
  %r2180 = alloca i64
  %r2197 = alloca ptr
  %r2199 = alloca i64
  %r1 = call ptr @bs_cli_args()
  store ptr %r1, ptr %r2
  store ptr @.str_5, ptr %r3
  store i1 false, ptr %r4
  store i1 false, ptr %r5
  store i1 false, ptr %r6
  store i1 false, ptr %r7
  store i1 false, ptr %r8
  store i1 false, ptr %r9
  store i1 false, ptr %r10
  store i1 false, ptr %r11
  store i1 false, ptr %r12
  store i1 false, ptr %r13
  store i1 false, ptr %r14
  store ptr @.str_4, ptr %r15
  store ptr @.str_4, ptr %r16
  store ptr @.str_4, ptr %r17
  store ptr @.str_4, ptr %r18
  %r19 = call ptr @bs_list_alloc(i64 0)
  store ptr %r19, ptr %r20
  %r21 = call ptr @bs_list_alloc(i64 0)
  store ptr %r21, ptr %r22
  store i1 false, ptr %r23
  store i64 0, ptr %r24
  br label %w_c_1
w_c_1:
  %r25 = load i64, ptr %r24
  %r26 = load ptr, ptr %r2
  %r27 = getelementptr inbounds i8, ptr %r26, i64 12
  %r28 = load i32, ptr %r27
  %r29 = zext i32 %r28 to i64
  %r30 = icmp slt i64 %r25, %r29
  br i1 %r30, label %w_b_2, label %w_e_3
w_b_2:
  %r31 = load ptr, ptr %r2
  %r32 = load i64, ptr %r24
  %r33 = getelementptr inbounds i8, ptr %r31, i64 24
  %r34 = load ptr, ptr %r33
  %r35 = getelementptr inbounds i64, ptr %r34, i64 %r32
  %r36 = load i64, ptr %r35
  %r37 = inttoptr i64 %r36 to ptr
  store ptr %r37, ptr %r38
  call void @bs_inc_rc(ptr %r37)
  %r39 = load i1, ptr %r23
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_4, label %if_e_5
if_t_4:
  %r41 = load ptr, ptr %r22
  %r42 = load ptr, ptr %r38
  call void @bs_inc_rc(ptr %r42)
  %r43 = ptrtoint ptr %r42 to i64
  %r44 = call ptr @bs_list_push(ptr %r41, i64 %r43)
  store ptr %r44, ptr %r22
  %r45 = load i64, ptr %r24
  %r46 = add i64 %r45, 1
  store i64 %r46, ptr %r24
  br label %w_c_1
if_e_5:
  br label %if_x_6
if_x_6:
  %r47 = load i64, ptr %r40
  %r48 = load ptr, ptr %r38
  %r49 = call i8 @bs_str_eq(ptr %r48, ptr @.str_328)
  %r50 = icmp ne i8 %r49, 0
  store i64 0, ptr %r51
  br i1 %r50, label %if_t_7, label %if_e_8
if_t_7:
  store i1 true, ptr %r23
  %r52 = load i64, ptr %r24
  %r53 = add i64 %r52, 1
  store i64 %r53, ptr %r24
  br label %w_c_1
if_e_8:
  br label %if_x_9
if_x_9:
  %r54 = load i64, ptr %r51
  %r56 = load ptr, ptr %r38
  %r57 = call i8 @bs_str_eq(ptr %r56, ptr @.str_329)
  %r58 = icmp ne i8 %r57, 0
  store i1 %r58, ptr %r55
  br i1 %r58, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r59 = load i64, ptr %r24
  %r60 = add i64 %r59, 1
  %r61 = load ptr, ptr %r2
  %r62 = getelementptr inbounds i8, ptr %r61, i64 12
  %r63 = load i32, ptr %r62
  %r64 = zext i32 %r63 to i64
  %r65 = icmp slt i64 %r60, %r64
  store i1 %r65, ptr %r55
  br label %sc_end_11
sc_end_11:
  %r66 = load i1, ptr %r55
  store i64 0, ptr %r67
  br i1 %r66, label %if_t_12, label %if_e_13
if_t_12:
  %r68 = load ptr, ptr %r2
  %r69 = load i64, ptr %r24
  %r70 = add i64 %r69, 1
  %r71 = getelementptr inbounds i8, ptr %r68, i64 24
  %r72 = load ptr, ptr %r71
  %r73 = getelementptr inbounds i64, ptr %r72, i64 %r70
  %r74 = load i64, ptr %r73
  %r75 = inttoptr i64 %r74 to ptr
  call void @bs_inc_rc(ptr %r75)
  store ptr %r75, ptr %r3
  %r76 = load i64, ptr %r24
  %r77 = add i64 %r76, 2
  store i64 %r77, ptr %r24
  br label %w_c_1
if_e_13:
  br label %if_x_14
if_x_14:
  %r78 = load i64, ptr %r67
  %r81 = load ptr, ptr %r38
  %r82 = call i8 @bs_str_eq(ptr %r81, ptr @.str_51)
  %r83 = icmp ne i8 %r82, 0
  store i1 %r83, ptr %r80
  br i1 %r83, label %sc_end_16, label %sc_rhs_15
sc_rhs_15:
  %r84 = load ptr, ptr %r38
  %r85 = call i8 @bs_str_eq(ptr %r84, ptr @.str_330)
  %r86 = icmp ne i8 %r85, 0
  store i1 %r86, ptr %r80
  br label %sc_end_16
sc_end_16:
  %r87 = load i1, ptr %r80
  store i1 %r87, ptr %r79
  br i1 %r87, label %sc_rhs_17, label %sc_end_18
sc_rhs_17:
  %r88 = load i64, ptr %r24
  %r89 = add i64 %r88, 1
  %r90 = load ptr, ptr %r2
  %r91 = getelementptr inbounds i8, ptr %r90, i64 12
  %r92 = load i32, ptr %r91
  %r93 = zext i32 %r92 to i64
  %r94 = icmp slt i64 %r89, %r93
  store i1 %r94, ptr %r79
  br label %sc_end_18
sc_end_18:
  %r95 = load i1, ptr %r79
  store i64 0, ptr %r96
  br i1 %r95, label %if_t_19, label %if_e_20
if_t_19:
  %r97 = load ptr, ptr %r2
  %r98 = load i64, ptr %r24
  %r99 = add i64 %r98, 1
  %r100 = getelementptr inbounds i8, ptr %r97, i64 24
  %r101 = load ptr, ptr %r100
  %r102 = getelementptr inbounds i64, ptr %r101, i64 %r99
  %r103 = load i64, ptr %r102
  %r104 = inttoptr i64 %r103 to ptr
  call void @bs_inc_rc(ptr %r104)
  store ptr %r104, ptr %r15
  %r105 = load i64, ptr %r24
  %r106 = add i64 %r105, 2
  store i64 %r106, ptr %r24
  br label %w_c_1
if_e_20:
  br label %if_x_21
if_x_21:
  %r107 = load i64, ptr %r96
  %r109 = load ptr, ptr %r38
  %r110 = call i8 @bs_str_eq(ptr %r109, ptr @.str_331)
  %r111 = icmp ne i8 %r110, 0
  store i1 %r111, ptr %r108
  br i1 %r111, label %sc_rhs_22, label %sc_end_23
sc_rhs_22:
  %r112 = load i64, ptr %r24
  %r113 = add i64 %r112, 1
  %r114 = load ptr, ptr %r2
  %r115 = getelementptr inbounds i8, ptr %r114, i64 12
  %r116 = load i32, ptr %r115
  %r117 = zext i32 %r116 to i64
  %r118 = icmp slt i64 %r113, %r117
  store i1 %r118, ptr %r108
  br label %sc_end_23
sc_end_23:
  %r119 = load i1, ptr %r108
  store i64 0, ptr %r120
  br i1 %r119, label %if_t_24, label %if_e_25
if_t_24:
  %r121 = load ptr, ptr %r2
  %r122 = load i64, ptr %r24
  %r123 = add i64 %r122, 1
  %r124 = getelementptr inbounds i8, ptr %r121, i64 24
  %r125 = load ptr, ptr %r124
  %r126 = getelementptr inbounds i64, ptr %r125, i64 %r123
  %r127 = load i64, ptr %r126
  %r128 = inttoptr i64 %r127 to ptr
  call void @bs_inc_rc(ptr %r128)
  store ptr %r128, ptr %r16
  %r129 = load i64, ptr %r24
  %r130 = add i64 %r129, 2
  store i64 %r130, ptr %r24
  br label %w_c_1
if_e_25:
  br label %if_x_26
if_x_26:
  %r131 = load i64, ptr %r120
  %r133 = load ptr, ptr %r38
  %r134 = call i8 @bs_str_eq(ptr %r133, ptr @.str_332)
  %r135 = icmp ne i8 %r134, 0
  store i1 %r135, ptr %r132
  br i1 %r135, label %sc_rhs_27, label %sc_end_28
sc_rhs_27:
  %r136 = load i64, ptr %r24
  %r137 = add i64 %r136, 1
  %r138 = load ptr, ptr %r2
  %r139 = getelementptr inbounds i8, ptr %r138, i64 12
  %r140 = load i32, ptr %r139
  %r141 = zext i32 %r140 to i64
  %r142 = icmp slt i64 %r137, %r141
  store i1 %r142, ptr %r132
  br label %sc_end_28
sc_end_28:
  %r143 = load i1, ptr %r132
  store i64 0, ptr %r144
  br i1 %r143, label %if_t_29, label %if_e_30
if_t_29:
  %r145 = load ptr, ptr %r2
  %r146 = load i64, ptr %r24
  %r147 = add i64 %r146, 1
  %r148 = getelementptr inbounds i8, ptr %r145, i64 24
  %r149 = load ptr, ptr %r148
  %r150 = getelementptr inbounds i64, ptr %r149, i64 %r147
  %r151 = load i64, ptr %r150
  %r152 = inttoptr i64 %r151 to ptr
  call void @bs_inc_rc(ptr %r152)
  store ptr %r152, ptr %r17
  %r153 = load i64, ptr %r24
  %r154 = add i64 %r153, 2
  store i64 %r154, ptr %r24
  br label %w_c_1
if_e_30:
  br label %if_x_31
if_x_31:
  %r155 = load i64, ptr %r144
  %r157 = load ptr, ptr %r38
  %r158 = call i8 @bs_str_eq(ptr %r157, ptr @.str_333)
  %r159 = icmp ne i8 %r158, 0
  store i1 %r159, ptr %r156
  br i1 %r159, label %sc_rhs_32, label %sc_end_33
sc_rhs_32:
  %r160 = load i64, ptr %r24
  %r161 = add i64 %r160, 1
  %r162 = load ptr, ptr %r2
  %r163 = getelementptr inbounds i8, ptr %r162, i64 12
  %r164 = load i32, ptr %r163
  %r165 = zext i32 %r164 to i64
  %r166 = icmp slt i64 %r161, %r165
  store i1 %r166, ptr %r156
  br label %sc_end_33
sc_end_33:
  %r167 = load i1, ptr %r156
  store i64 0, ptr %r168
  br i1 %r167, label %if_t_34, label %if_e_35
if_t_34:
  %r169 = load ptr, ptr %r2
  %r170 = load i64, ptr %r24
  %r171 = add i64 %r170, 1
  %r172 = getelementptr inbounds i8, ptr %r169, i64 24
  %r173 = load ptr, ptr %r172
  %r174 = getelementptr inbounds i64, ptr %r173, i64 %r171
  %r175 = load i64, ptr %r174
  %r176 = inttoptr i64 %r175 to ptr
  call void @bs_inc_rc(ptr %r176)
  store ptr %r176, ptr %r18
  %r177 = load i64, ptr %r24
  %r178 = add i64 %r177, 2
  store i64 %r178, ptr %r24
  br label %w_c_1
if_e_35:
  br label %if_x_36
if_x_36:
  %r179 = load i64, ptr %r168
  %r180 = load ptr, ptr %r38
  %r181 = call i8 @bs_str_eq(ptr %r180, ptr @.str_334)
  %r182 = icmp ne i8 %r181, 0
  store i64 0, ptr %r183
  br i1 %r182, label %if_t_37, label %if_e_38
if_t_37:
  store i1 true, ptr %r4
  %r184 = load i64, ptr %r24
  %r185 = add i64 %r184, 1
  store i64 %r185, ptr %r24
  br label %w_c_1
if_e_38:
  br label %if_x_39
if_x_39:
  %r186 = load i64, ptr %r183
  %r187 = load ptr, ptr %r38
  %r188 = call i8 @bs_str_eq(ptr %r187, ptr @.str_335)
  %r189 = icmp ne i8 %r188, 0
  store i64 0, ptr %r190
  br i1 %r189, label %if_t_40, label %if_e_41
if_t_40:
  store i1 true, ptr %r5
  %r191 = load i64, ptr %r24
  %r192 = add i64 %r191, 1
  store i64 %r192, ptr %r24
  br label %w_c_1
if_e_41:
  br label %if_x_42
if_x_42:
  %r193 = load i64, ptr %r190
  %r194 = load ptr, ptr %r38
  %r195 = call i8 @bs_str_eq(ptr %r194, ptr @.str_336)
  %r196 = icmp ne i8 %r195, 0
  store i64 0, ptr %r197
  br i1 %r196, label %if_t_43, label %if_e_44
if_t_43:
  store i1 true, ptr %r6
  %r198 = load i64, ptr %r24
  %r199 = add i64 %r198, 1
  store i64 %r199, ptr %r24
  br label %w_c_1
if_e_44:
  br label %if_x_45
if_x_45:
  %r200 = load i64, ptr %r197
  %r201 = load ptr, ptr %r38
  %r202 = call i8 @bs_str_eq(ptr %r201, ptr @.str_337)
  %r203 = icmp ne i8 %r202, 0
  store i64 0, ptr %r204
  br i1 %r203, label %if_t_46, label %if_e_47
if_t_46:
  store i1 true, ptr %r7
  %r205 = load i64, ptr %r24
  %r206 = add i64 %r205, 1
  store i64 %r206, ptr %r24
  br label %w_c_1
if_e_47:
  br label %if_x_48
if_x_48:
  %r207 = load i64, ptr %r204
  %r208 = load ptr, ptr %r38
  %r209 = call i8 @bs_str_eq(ptr %r208, ptr @.str_338)
  %r210 = icmp ne i8 %r209, 0
  store i64 0, ptr %r211
  br i1 %r210, label %if_t_49, label %if_e_50
if_t_49:
  store i1 true, ptr %r8
  %r212 = load i64, ptr %r24
  %r213 = add i64 %r212, 1
  store i64 %r213, ptr %r24
  br label %w_c_1
if_e_50:
  br label %if_x_51
if_x_51:
  %r214 = load i64, ptr %r211
  %r215 = load ptr, ptr %r38
  %r216 = call i8 @bs_str_eq(ptr %r215, ptr @.str_339)
  %r217 = icmp ne i8 %r216, 0
  store i64 0, ptr %r218
  br i1 %r217, label %if_t_52, label %if_e_53
if_t_52:
  store i1 true, ptr %r9
  %r219 = load i64, ptr %r24
  %r220 = add i64 %r219, 1
  store i64 %r220, ptr %r24
  br label %w_c_1
if_e_53:
  br label %if_x_54
if_x_54:
  %r221 = load i64, ptr %r218
  %r222 = load ptr, ptr %r38
  %r223 = call i8 @bs_str_eq(ptr %r222, ptr @.str_340)
  %r224 = icmp ne i8 %r223, 0
  store i64 0, ptr %r225
  br i1 %r224, label %if_t_55, label %if_e_56
if_t_55:
  store i1 true, ptr %r10
  %r226 = load i64, ptr %r24
  %r227 = add i64 %r226, 1
  store i64 %r227, ptr %r24
  br label %w_c_1
if_e_56:
  br label %if_x_57
if_x_57:
  %r228 = load i64, ptr %r225
  %r229 = load ptr, ptr %r38
  %r230 = call i8 @bs_str_eq(ptr %r229, ptr @.str_341)
  %r231 = icmp ne i8 %r230, 0
  store i64 0, ptr %r232
  br i1 %r231, label %if_t_58, label %if_e_59
if_t_58:
  store i1 true, ptr %r11
  %r233 = load i64, ptr %r24
  %r234 = add i64 %r233, 1
  store i64 %r234, ptr %r24
  br label %w_c_1
if_e_59:
  br label %if_x_60
if_x_60:
  %r235 = load i64, ptr %r232
  %r236 = load ptr, ptr %r38
  %r237 = call i8 @bs_str_eq(ptr %r236, ptr @.str_342)
  %r238 = icmp ne i8 %r237, 0
  store i64 0, ptr %r239
  br i1 %r238, label %if_t_61, label %if_e_62
if_t_61:
  store i1 true, ptr %r12
  %r240 = load i64, ptr %r24
  %r241 = add i64 %r240, 1
  store i64 %r241, ptr %r24
  br label %w_c_1
if_e_62:
  br label %if_x_63
if_x_63:
  %r242 = load i64, ptr %r239
  %r243 = load ptr, ptr %r38
  %r244 = call i8 @bs_str_eq(ptr %r243, ptr @.str_343)
  %r245 = icmp ne i8 %r244, 0
  store i64 0, ptr %r246
  br i1 %r245, label %if_t_64, label %if_e_65
if_t_64:
  store i1 true, ptr %r13
  %r247 = load i64, ptr %r24
  %r248 = add i64 %r247, 1
  store i64 %r248, ptr %r24
  br label %w_c_1
if_e_65:
  br label %if_x_66
if_x_66:
  %r249 = load i64, ptr %r246
  %r250 = load ptr, ptr %r38
  %r251 = call i8 @bs_str_eq(ptr %r250, ptr @.str_344)
  %r252 = icmp ne i8 %r251, 0
  store i64 0, ptr %r253
  br i1 %r252, label %if_t_67, label %if_e_68
if_t_67:
  store i1 true, ptr %r14
  %r254 = load i64, ptr %r24
  %r255 = add i64 %r254, 1
  store i64 %r255, ptr %r24
  br label %w_c_1
if_e_68:
  br label %if_x_69
if_x_69:
  %r256 = load i64, ptr %r253
  %r258 = load ptr, ptr %r38
  %r259 = call i8 @bs_str_eq(ptr %r258, ptr @.str_345)
  %r260 = icmp ne i8 %r259, 0
  store i1 %r260, ptr %r257
  br i1 %r260, label %sc_end_71, label %sc_rhs_70
sc_rhs_70:
  %r261 = load ptr, ptr %r38
  %r262 = call i8 @bs_str_eq(ptr %r261, ptr @.str_346)
  %r263 = icmp ne i8 %r262, 0
  store i1 %r263, ptr %r257
  br label %sc_end_71
sc_end_71:
  %r264 = load i1, ptr %r257
  store i64 0, ptr %r265
  br i1 %r264, label %if_t_72, label %if_e_73
if_t_72:
  %r266 = load i64, ptr %r24
  %r267 = add i64 %r266, 1
  store i64 %r267, ptr %r24
  br label %w_c_1
if_e_73:
  br label %if_x_74
if_x_74:
  %r268 = load i64, ptr %r265
  %r271 = load ptr, ptr %r38
  %r272 = call i8 @bs_str_eq(ptr %r271, ptr @.str_347)
  %r273 = icmp ne i8 %r272, 0
  store i1 %r273, ptr %r270
  br i1 %r273, label %sc_end_76, label %sc_rhs_75
sc_rhs_75:
  %r274 = load ptr, ptr %r38
  %r275 = call i8 @bs_str_eq(ptr %r274, ptr @.str_348)
  %r276 = icmp ne i8 %r275, 0
  store i1 %r276, ptr %r270
  br label %sc_end_76
sc_end_76:
  %r277 = load i1, ptr %r270
  store i1 %r277, ptr %r269
  br i1 %r277, label %sc_end_78, label %sc_rhs_77
sc_rhs_77:
  %r278 = load ptr, ptr %r38
  %r279 = call i8 @bs_str_eq(ptr %r278, ptr @.str_349)
  %r280 = icmp ne i8 %r279, 0
  store i1 %r280, ptr %r269
  br label %sc_end_78
sc_end_78:
  %r281 = load i1, ptr %r269
  store i64 0, ptr %r282
  br i1 %r281, label %if_t_79, label %if_e_80
if_t_79:
  %r283 = call ptr @bs_pkg_version()
  store ptr %r283, ptr %r284
  %r285 = load ptr, ptr %r284
  %r286 = call ptr @bs_str_concat(ptr @.str_221, ptr %r285)
  %r287 = call ptr @bs_str_concat(ptr %r286, ptr @.str_350)
  call void @bs_cli_print(ptr %r287)
  %r288 = load ptr, ptr %r284
  call void @bs_dec_rc(ptr %r288)
  %r289 = load ptr, ptr %r38
  call void @bs_dec_rc(ptr %r289)
  %r290 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r290)
  %r291 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r291)
  %r292 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r292)
  ret i64 0
if_e_80:
  br label %if_x_81
if_x_81:
  %r293 = load i64, ptr %r282
  %r295 = load ptr, ptr %r38
  %r296 = call i8 @bs_str_eq(ptr %r295, ptr @.str_351)
  %r297 = icmp ne i8 %r296, 0
  store i1 %r297, ptr %r294
  br i1 %r297, label %sc_end_83, label %sc_rhs_82
sc_rhs_82:
  %r298 = load ptr, ptr %r38
  %r299 = call i8 @bs_str_eq(ptr %r298, ptr @.str_352)
  %r300 = icmp ne i8 %r299, 0
  store i1 %r300, ptr %r294
  br label %sc_end_83
sc_end_83:
  %r301 = load i1, ptr %r294
  store i64 0, ptr %r302
  br i1 %r301, label %if_t_84, label %if_e_85
if_t_84:
  %r303 = call i64 @bs_fn_boundaries_main_bs_print_help()
  %r304 = load ptr, ptr %r38
  call void @bs_dec_rc(ptr %r304)
  %r305 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r305)
  %r306 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r306)
  %r307 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r307)
  ret i64 0
if_e_85:
  br label %if_x_86
if_x_86:
  %r308 = load i64, ptr %r302
  %r309 = load ptr, ptr %r20
  %r310 = load ptr, ptr %r38
  call void @bs_inc_rc(ptr %r310)
  %r311 = ptrtoint ptr %r310 to i64
  %r312 = call ptr @bs_list_push(ptr %r309, i64 %r311)
  store ptr %r312, ptr %r20
  %r313 = load i64, ptr %r24
  %r314 = add i64 %r313, 1
  store i64 %r314, ptr %r24
  %r315 = load ptr, ptr %r38
  call void @bs_dec_rc(ptr %r315)
  br label %w_c_1
w_e_3:
  %r316 = load ptr, ptr %r20
  %r317 = getelementptr inbounds i8, ptr %r316, i64 12
  %r318 = load i32, ptr %r317
  %r319 = zext i32 %r318 to i64
  %r320 = icmp sgt i64 %r319, 0
  store i64 0, ptr %r321
  br i1 %r320, label %if_t_87, label %if_e_88
if_t_87:
  %r322 = load ptr, ptr %r20
  %r323 = getelementptr inbounds i8, ptr %r322, i64 24
  %r324 = load ptr, ptr %r323
  %r325 = getelementptr inbounds i64, ptr %r324, i64 0
  %r326 = load i64, ptr %r325
  %r327 = inttoptr i64 %r326 to ptr
  call void @bs_inc_rc(ptr %r327)
  %r328 = ptrtoint ptr %r327 to i64
  store i64 %r328, ptr %r321
  br label %if_x_89
if_e_88:
  %r329 = ptrtoint ptr @.str_353 to i64
  store i64 %r329, ptr %r321
  br label %if_x_89
if_x_89:
  %r330 = load i64, ptr %r321
  %r331 = inttoptr i64 %r330 to ptr
  store ptr %r331, ptr %r332
  call void @bs_inc_rc(ptr %r331)
  %r333 = load ptr, ptr %r332
  %r334 = call i8 @bs_str_eq(ptr %r333, ptr @.str_354)
  %r335 = icmp ne i8 %r334, 0
  store i64 0, ptr %r336
  br i1 %r335, label %if_t_90, label %if_e_91
if_t_90:
  %r337 = call i64 @bs_fn_boundaries_main_bs_print_help()
  %r338 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r338)
  %r339 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r339)
  %r340 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r340)
  %r341 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r341)
  ret i64 0
if_e_91:
  br label %if_x_92
if_x_92:
  %r342 = load i64, ptr %r336
  %r343 = load ptr, ptr %r332
  %r344 = call i8 @bs_str_eq(ptr %r343, ptr @.str_355)
  %r345 = icmp ne i8 %r344, 0
  store i64 0, ptr %r346
  br i1 %r345, label %if_t_93, label %if_e_94
if_t_93:
  %r347 = load ptr, ptr %r3
  %r348 = load i1, ptr %r13
  %r349 = load i1, ptr %r14
  %r350 = call i64 @bs_fn_boundaries_main_bs_cmd_deps(ptr %r347, i1 %r348, i1 %r349)
  %r351 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r351)
  %r352 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r352)
  %r353 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r353)
  %r354 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r354)
  ret i64 %r350
if_e_94:
  br label %if_x_95
if_x_95:
  %r355 = load i64, ptr %r346
  %r356 = load ptr, ptr %r332
  %r357 = call i8 @bs_str_eq(ptr %r356, ptr @.str_356)
  %r358 = icmp ne i8 %r357, 0
  store i64 0, ptr %r359
  br i1 %r358, label %if_t_96, label %if_e_97
if_t_96:
  %r360 = call i64 @bs_fn_boundaries_main_bs_cmd_upgrade()
  %r361 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r361)
  %r362 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r362)
  %r363 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r363)
  %r364 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r364)
  ret i64 %r360
if_e_97:
  br label %if_x_98
if_x_98:
  %r365 = load i64, ptr %r359
  %r366 = load ptr, ptr %r332
  %r367 = call i8 @bs_str_eq(ptr %r366, ptr @.str_357)
  %r368 = icmp ne i8 %r367, 0
  store i64 0, ptr %r369
  br i1 %r368, label %if_t_99, label %if_e_100
if_t_99:
  %r370 = load ptr, ptr %r20
  %r371 = getelementptr inbounds i8, ptr %r370, i64 12
  %r372 = load i32, ptr %r371
  %r373 = zext i32 %r372 to i64
  %r374 = icmp sgt i64 %r373, 1
  store i64 0, ptr %r375
  br i1 %r374, label %if_t_102, label %if_e_103
if_t_102:
  %r376 = load ptr, ptr %r20
  %r377 = getelementptr inbounds i8, ptr %r376, i64 24
  %r378 = load ptr, ptr %r377
  %r379 = getelementptr inbounds i64, ptr %r378, i64 1
  %r380 = load i64, ptr %r379
  %r381 = inttoptr i64 %r380 to ptr
  call void @bs_inc_rc(ptr %r381)
  %r382 = ptrtoint ptr %r381 to i64
  store i64 %r382, ptr %r375
  br label %if_x_104
if_e_103:
  %r383 = ptrtoint ptr @.str_358 to i64
  store i64 %r383, ptr %r375
  br label %if_x_104
if_x_104:
  %r384 = load i64, ptr %r375
  %r385 = inttoptr i64 %r384 to ptr
  store ptr %r385, ptr %r386
  call void @bs_inc_rc(ptr %r385)
  %r387 = load ptr, ptr %r386
  %r388 = call i64 @bs_fn_boundaries_main_bs_cmd_init(ptr %r387)
  %r389 = load ptr, ptr %r386
  call void @bs_dec_rc(ptr %r389)
  %r390 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r390)
  %r391 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r391)
  %r392 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r392)
  %r393 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r393)
  ret i64 %r388
if_e_100:
  br label %if_x_101
if_x_101:
  %r394 = load i64, ptr %r369
  %r395 = load ptr, ptr %r332
  %r396 = call i8 @bs_str_eq(ptr %r395, ptr @.str_359)
  %r397 = icmp ne i8 %r396, 0
  store i64 0, ptr %r398
  br i1 %r397, label %if_t_105, label %if_e_106
if_t_105:
  %r399 = load ptr, ptr %r3
  %r400 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r399, ptr @.str_55)
  %r401 = call ptr @bs_fs_read(ptr %r400)
  %r402 = getelementptr inbounds i8, ptr %r401, i64 16
  %r403 = load i64, ptr %r402
  %r404 = icmp eq i64 %r403, 0
  br i1 %r404, label %coal_fb_108, label %coal_ok_109
coal_fb_108:
  store ptr @.str_4, ptr %r405
  br label %coal_end_110
coal_ok_109:
  %r406 = getelementptr inbounds i8, ptr %r401, i64 24
  %r407 = load i64, ptr %r406
  %r408 = inttoptr i64 %r407 to ptr
  store ptr %r408, ptr %r405
  br label %coal_end_110
coal_end_110:
  %r409 = load ptr, ptr %r405
  store ptr %r409, ptr %r410
  call void @bs_inc_rc(ptr %r409)
  %r411 = load ptr, ptr %r410
  %r412 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r411)
  store ptr %r412, ptr %r413
  %r414 = load ptr, ptr %r413
  %r415 = getelementptr inbounds i8, ptr %r414, i64 16
  %r416 = load ptr, ptr %r415
  %r417 = call ptr @bs_str_concat(ptr @.str_360, ptr %r416)
  %r418 = call ptr @bs_str_concat(ptr %r417, ptr @.str_361)
  %r419 = load ptr, ptr %r413
  %r420 = getelementptr inbounds i8, ptr %r419, i64 32
  %r421 = load ptr, ptr %r420
  %r422 = call ptr @bs_str_concat(ptr %r418, ptr %r421)
  %r423 = call ptr @bs_str_concat(ptr %r422, ptr @.str_362)
  %r424 = load ptr, ptr %r413
  %r425 = getelementptr inbounds i8, ptr %r424, i64 40
  %r426 = load i1, ptr %r425
  %r427 = zext i1 %r426 to i8
  %r428 = call ptr @bs_bool_to_str(i8 %r427)
  %r429 = call ptr @bs_str_concat(ptr %r423, ptr %r428)
  call void @bs_cli_print(ptr %r429)
  %r430 = load ptr, ptr %r413
  call void @bs_dec_rc(ptr %r430)
  %r431 = load ptr, ptr %r410
  call void @bs_dec_rc(ptr %r431)
  %r432 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r432)
  %r433 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r433)
  %r434 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r434)
  %r435 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r435)
  ret i64 0
if_e_106:
  br label %if_x_107
if_x_107:
  %r436 = load i64, ptr %r398
  %r437 = load ptr, ptr %r332
  %r438 = call i8 @bs_str_eq(ptr %r437, ptr @.str_363)
  %r439 = icmp ne i8 %r438, 0
  store i64 0, ptr %r440
  br i1 %r439, label %if_t_111, label %if_e_112
if_t_111:
  %r441 = load ptr, ptr %r20
  %r442 = getelementptr inbounds i8, ptr %r441, i64 12
  %r443 = load i32, ptr %r442
  %r444 = zext i32 %r443 to i64
  %r445 = icmp sgt i64 %r444, 1
  store i64 0, ptr %r446
  br i1 %r445, label %if_t_114, label %if_e_115
if_t_114:
  %r447 = load ptr, ptr %r20
  %r448 = getelementptr inbounds i8, ptr %r447, i64 24
  %r449 = load ptr, ptr %r448
  %r450 = getelementptr inbounds i64, ptr %r449, i64 1
  %r451 = load i64, ptr %r450
  %r452 = inttoptr i64 %r451 to ptr
  call void @bs_inc_rc(ptr %r452)
  %r453 = ptrtoint ptr %r452 to i64
  store i64 %r453, ptr %r446
  br label %if_x_116
if_e_115:
  %r454 = ptrtoint ptr @.str_286 to i64
  store i64 %r454, ptr %r446
  br label %if_x_116
if_x_116:
  %r455 = load i64, ptr %r446
  %r456 = inttoptr i64 %r455 to ptr
  store ptr %r456, ptr %r457
  call void @bs_inc_rc(ptr %r456)
  %r458 = load ptr, ptr %r3
  %r459 = load ptr, ptr %r457
  %r460 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r458, ptr %r459)
  %r461 = call ptr @bs_fs_read(ptr %r460)
  %r462 = getelementptr inbounds i8, ptr %r461, i64 16
  %r463 = load i64, ptr %r462
  %r464 = icmp eq i64 %r463, 0
  br i1 %r464, label %coal_fb_117, label %coal_ok_118
coal_fb_117:
  store ptr @.str_4, ptr %r465
  br label %coal_end_119
coal_ok_118:
  %r466 = getelementptr inbounds i8, ptr %r461, i64 24
  %r467 = load i64, ptr %r466
  %r468 = inttoptr i64 %r467 to ptr
  store ptr %r468, ptr %r465
  br label %coal_end_119
coal_end_119:
  %r469 = load ptr, ptr %r465
  store ptr %r469, ptr %r470
  call void @bs_inc_rc(ptr %r469)
  %r471 = load ptr, ptr %r470
  %r472 = call ptr @bs_fn_core_lexer_bs_tokenize(ptr %r471)
  store ptr %r472, ptr %r473
  %r474 = load ptr, ptr %r473
  %r475 = getelementptr inbounds i8, ptr %r474, i64 12
  %r476 = load i32, ptr %r475
  %r477 = zext i32 %r476 to i64
  store i64 %r477, ptr %r478
  %r479 = load ptr, ptr %r457
  %r480 = call ptr @bs_str_concat(ptr %r479, ptr @.str_364)
  %r481 = load i64, ptr %r478
  %r482 = call ptr @bs_int_to_str(i64 %r481)
  %r483 = call ptr @bs_str_concat(ptr %r480, ptr %r482)
  %r484 = call ptr @bs_str_concat(ptr %r483, ptr @.str_365)
  call void @bs_cli_print(ptr %r484)
  %r485 = load ptr, ptr %r473
  call void @bs_dec_rc(ptr %r485)
  %r486 = load ptr, ptr %r470
  call void @bs_dec_rc(ptr %r486)
  %r487 = load ptr, ptr %r457
  call void @bs_dec_rc(ptr %r487)
  %r488 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r488)
  %r489 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r489)
  %r490 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r490)
  %r491 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r491)
  ret i64 0
if_e_112:
  br label %if_x_113
if_x_113:
  %r492 = load i64, ptr %r440
  %r493 = load ptr, ptr %r332
  %r494 = call i8 @bs_str_eq(ptr %r493, ptr @.str_353)
  %r495 = icmp ne i8 %r494, 0
  store i64 0, ptr %r496
  br i1 %r495, label %if_t_120, label %if_e_121
if_t_120:
  %r497 = load i1, ptr %r7
  store i64 0, ptr %r498
  br i1 %r497, label %if_t_123, label %if_e_124
if_t_123:
  %r499 = load ptr, ptr %r17
  %r500 = call i8 @bs_str_eq(ptr %r499, ptr @.str_4)
  %r501 = icmp ne i8 %r500, 0
  %r502 = xor i1 %r501, true
  store i64 0, ptr %r503
  br i1 %r502, label %if_t_126, label %if_e_127
if_t_126:
  %r504 = load ptr, ptr %r17
  %r505 = call ptr @bs_fs_read(ptr %r504)
  %r506 = getelementptr inbounds i8, ptr %r505, i64 16
  %r507 = load i64, ptr %r506
  %r508 = icmp eq i64 %r507, 0
  br i1 %r508, label %coal_fb_129, label %coal_ok_130
coal_fb_129:
  store ptr @.str_4, ptr %r509
  br label %coal_end_131
coal_ok_130:
  %r510 = getelementptr inbounds i8, ptr %r505, i64 24
  %r511 = load i64, ptr %r510
  %r512 = inttoptr i64 %r511 to ptr
  store ptr %r512, ptr %r509
  br label %coal_end_131
coal_end_131:
  %r513 = load ptr, ptr %r509
  call void @bs_inc_rc(ptr %r513)
  %r514 = ptrtoint ptr %r513 to i64
  store i64 %r514, ptr %r503
  br label %if_x_128
if_e_127:
  %r515 = call ptr @bs_cli_read_stdin()
  %r516 = ptrtoint ptr %r515 to i64
  store i64 %r516, ptr %r503
  br label %if_x_128
if_x_128:
  %r517 = load i64, ptr %r503
  %r518 = inttoptr i64 %r517 to ptr
  store ptr %r518, ptr %r519
  call void @bs_inc_rc(ptr %r518)
  %r520 = load ptr, ptr %r519
  %r521 = call ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr %r520)
  store ptr %r521, ptr %r522
  store i64 0, ptr %r523
  %r524 = load ptr, ptr %r522
  %r525 = getelementptr inbounds i8, ptr %r524, i64 12
  %r526 = load i32, ptr %r525
  %r527 = zext i32 %r526 to i64
  %r528 = getelementptr inbounds i8, ptr %r524, i64 24
  %r529 = load ptr, ptr %r528
  store i64 0, ptr %r530
  br label %f_c_132
f_c_132:
  %r532 = load i64, ptr %r530
  %r533 = icmp slt i64 %r532, %r527
  br i1 %r533, label %f_b_133, label %f_e_135
f_b_133:
  %r534 = getelementptr inbounds i64, ptr %r529, i64 %r532
  %r535 = load i64, ptr %r534
  %r536 = inttoptr i64 %r535 to ptr
  store ptr %r536, ptr %r531
  %r537 = load ptr, ptr %r3
  %r538 = load ptr, ptr %r531
  %r539 = getelementptr inbounds i8, ptr %r538, i64 16
  %r540 = load ptr, ptr %r539
  %r541 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r537, ptr %r540)
  store ptr %r541, ptr %r542
  %r543 = load ptr, ptr %r542
  %r544 = call i8 @bs_fs_exists(ptr %r543)
  %r545 = icmp ne i8 %r544, 0
  %r547 = xor i1 %r545, true
  store i64 0, ptr %r548
  br i1 %r547, label %if_t_136, label %if_e_137
if_t_136:
  %r549 = load ptr, ptr %r542
  %r550 = load ptr, ptr %r531
  %r551 = call ptr @bs_fn_core_editor_bs_materialize_map_file(ptr %r550)
  %r552 = call ptr @bs_fs_write(ptr %r549, ptr %r551)
  store ptr %r552, ptr %r553
  %r554 = load i64, ptr %r523
  %r555 = add i64 %r554, 1
  store i64 %r555, ptr %r523
  %r556 = load ptr, ptr %r553
  call void @bs_dec_rc(ptr %r556)
  store i64 0, ptr %r548
  br label %if_x_138
if_e_137:
  br label %if_x_138
if_x_138:
  %r557 = load i64, ptr %r548
  %r558 = load ptr, ptr %r542
  call void @bs_dec_rc(ptr %r558)
  br label %f_s_134
f_s_134:
  %r559 = add i64 %r532, 1
  store i64 %r559, ptr %r530
  br label %f_c_132
f_e_135:
  %r560 = load i1, ptr %r4
  store i64 0, ptr %r561
  br i1 %r560, label %if_t_139, label %if_e_140
if_t_139:
  %r562 = load i64, ptr %r523
  %r563 = call ptr @bs_int_to_str(i64 %r562)
  %r564 = call ptr @bs_str_concat(ptr @.str_366, ptr %r563)
  %r565 = call ptr @bs_str_concat(ptr %r564, ptr @.str_148)
  call void @bs_cli_print(ptr %r565)
  store i64 0, ptr %r561
  br label %if_x_141
if_e_140:
  %r566 = load i64, ptr %r523
  %r567 = call ptr @bs_int_to_str(i64 %r566)
  %r568 = call ptr @bs_str_concat(ptr @.str_367, ptr %r567)
  %r569 = call ptr @bs_str_concat(ptr %r568, ptr @.str_368)
  call void @bs_cli_print(ptr %r569)
  store i64 0, ptr %r561
  br label %if_x_141
if_x_141:
  %r570 = load i64, ptr %r561
  %r571 = load ptr, ptr %r522
  call void @bs_dec_rc(ptr %r571)
  %r572 = load ptr, ptr %r519
  call void @bs_dec_rc(ptr %r572)
  %r573 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r573)
  %r574 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r574)
  %r575 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r575)
  %r576 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r576)
  ret i64 0
if_e_124:
  br label %if_x_125
if_x_125:
  %r577 = load i64, ptr %r498
  %r578 = load ptr, ptr %r3
  %r579 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r578)
  store ptr %r579, ptr %r580
  %r581 = load ptr, ptr %r580
  %r582 = call ptr @bs_fn_core_graph_bs_render_project_map(ptr %r581)
  store ptr %r582, ptr %r583
  %r584 = load i1, ptr %r4
  store i64 0, ptr %r585
  br i1 %r584, label %if_t_142, label %if_e_143
if_t_142:
  %r586 = load ptr, ptr %r583
  %r587 = call ptr @bs_json_escape(ptr %r586)
  store ptr %r587, ptr %r588
  %r589 = load ptr, ptr %r588
  %r590 = call ptr @bs_str_concat(ptr @.str_369, ptr %r589)
  %r591 = call ptr @bs_str_concat(ptr %r590, ptr @.str_217)
  call void @bs_cli_print(ptr %r591)
  %r592 = load ptr, ptr %r588
  call void @bs_dec_rc(ptr %r592)
  store i64 0, ptr %r585
  br label %if_x_144
if_e_143:
  %r593 = load ptr, ptr %r583
  call void @bs_cli_print(ptr %r593)
  store i64 0, ptr %r585
  br label %if_x_144
if_x_144:
  %r594 = load i64, ptr %r585
  %r595 = load ptr, ptr %r583
  call void @bs_dec_rc(ptr %r595)
  %r596 = load ptr, ptr %r580
  call void @bs_dec_rc(ptr %r596)
  %r597 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r597)
  %r598 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r598)
  %r599 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r599)
  %r600 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r600)
  ret i64 0
if_e_121:
  br label %if_x_122
if_x_122:
  %r601 = load i64, ptr %r496
  %r602 = load ptr, ptr %r332
  %r603 = call i8 @bs_str_eq(ptr %r602, ptr @.str_370)
  %r604 = icmp ne i8 %r603, 0
  store i64 0, ptr %r605
  br i1 %r604, label %if_t_145, label %if_e_146
if_t_145:
  %r606 = load ptr, ptr %r3
  %r607 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r606)
  store ptr %r607, ptr %r608
  %r609 = load ptr, ptr %r608
  %r610 = call ptr @bs_fn_core_graph_bs_render_project_map(ptr %r609)
  store ptr %r610, ptr %r611
  %r612 = load ptr, ptr %r3
  %r613 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r612, ptr @.str_55)
  %r614 = call ptr @bs_fs_read(ptr %r613)
  %r615 = getelementptr inbounds i8, ptr %r614, i64 16
  %r616 = load i64, ptr %r615
  %r617 = icmp eq i64 %r616, 0
  br i1 %r617, label %coal_fb_148, label %coal_ok_149
coal_fb_148:
  store ptr @.str_4, ptr %r618
  br label %coal_end_150
coal_ok_149:
  %r619 = getelementptr inbounds i8, ptr %r614, i64 24
  %r620 = load i64, ptr %r619
  %r621 = inttoptr i64 %r620 to ptr
  store ptr %r621, ptr %r618
  br label %coal_end_150
coal_end_150:
  %r622 = load ptr, ptr %r618
  store ptr %r622, ptr %r623
  call void @bs_inc_rc(ptr %r622)
  %r624 = load ptr, ptr %r623
  %r625 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r624)
  store ptr %r625, ptr %r626
  %r627 = load ptr, ptr %r3
  %r628 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r627)
  store ptr %r628, ptr %r629
  %r630 = load ptr, ptr %r626
  %r631 = load ptr, ptr %r629
  %r632 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r630, ptr %r631)
  store ptr %r632, ptr %r633
  %r634 = load i1, ptr %r4
  store i64 0, ptr %r635
  br i1 %r634, label %if_t_151, label %if_e_152
if_t_151:
  %r636 = load ptr, ptr %r611
  %r637 = call ptr @bs_json_escape(ptr %r636)
  store ptr %r637, ptr %r638
  %r639 = load ptr, ptr %r638
  %r640 = call ptr @bs_str_concat(ptr @.str_369, ptr %r639)
  %r641 = call ptr @bs_str_concat(ptr %r640, ptr @.str_371)
  %r642 = load ptr, ptr %r633
  %r643 = getelementptr inbounds i8, ptr %r642, i64 12
  %r644 = load i32, ptr %r643
  %r645 = zext i32 %r644 to i64
  %r646 = call ptr @bs_int_to_str(i64 %r645)
  %r647 = call ptr @bs_str_concat(ptr %r641, ptr %r646)
  %r648 = call ptr @bs_str_concat(ptr %r647, ptr @.str_148)
  call void @bs_cli_print(ptr %r648)
  %r649 = load ptr, ptr %r638
  call void @bs_dec_rc(ptr %r649)
  store i64 0, ptr %r635
  br label %if_x_153
if_e_152:
  call void @bs_cli_print(ptr @.str_372)
  %r650 = load ptr, ptr %r611
  call void @bs_cli_print(ptr %r650)
  %r651 = load ptr, ptr %r633
  %r652 = getelementptr inbounds i8, ptr %r651, i64 12
  %r653 = load i32, ptr %r652
  %r654 = zext i32 %r653 to i64
  %r655 = icmp sgt i64 %r654, 0
  store i64 0, ptr %r656
  br i1 %r655, label %if_t_154, label %if_e_155
if_t_154:
  call void @bs_cli_print(ptr @.str_373)
  %r657 = load ptr, ptr %r633
  %r658 = getelementptr inbounds i8, ptr %r657, i64 12
  %r659 = load i32, ptr %r658
  %r660 = zext i32 %r659 to i64
  %r661 = getelementptr inbounds i8, ptr %r657, i64 24
  %r662 = load ptr, ptr %r661
  store i64 0, ptr %r663
  br label %f_c_157
f_c_157:
  %r665 = load i64, ptr %r663
  %r666 = icmp slt i64 %r665, %r660
  br i1 %r666, label %f_b_158, label %f_e_160
f_b_158:
  %r667 = getelementptr inbounds i64, ptr %r662, i64 %r665
  %r668 = load i64, ptr %r667
  %r669 = inttoptr i64 %r668 to ptr
  store ptr %r669, ptr %r664
  %r670 = load ptr, ptr %r664
  %r671 = call ptr @bs_str_concat(ptr @.str_128, ptr %r670)
  call void @bs_cli_print(ptr %r671)
  br label %f_s_159
f_s_159:
  %r672 = add i64 %r665, 1
  store i64 %r672, ptr %r663
  br label %f_c_157
f_e_160:
  store i64 0, ptr %r656
  br label %if_x_156
if_e_155:
  br label %if_x_156
if_x_156:
  %r673 = load i64, ptr %r656
  store i64 %r673, ptr %r635
  br label %if_x_153
if_x_153:
  %r674 = load i64, ptr %r635
  %r675 = load ptr, ptr %r633
  call void @bs_dec_rc(ptr %r675)
  %r676 = load ptr, ptr %r629
  call void @bs_dec_rc(ptr %r676)
  %r677 = load ptr, ptr %r626
  call void @bs_dec_rc(ptr %r677)
  %r678 = load ptr, ptr %r623
  call void @bs_dec_rc(ptr %r678)
  %r679 = load ptr, ptr %r611
  call void @bs_dec_rc(ptr %r679)
  %r680 = load ptr, ptr %r608
  call void @bs_dec_rc(ptr %r680)
  %r681 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r681)
  %r682 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r682)
  %r683 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r683)
  %r684 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r684)
  ret i64 0
if_e_146:
  br label %if_x_147
if_x_147:
  %r685 = load i64, ptr %r605
  %r686 = load ptr, ptr %r332
  %r687 = call i8 @bs_str_eq(ptr %r686, ptr @.str_374)
  %r688 = icmp ne i8 %r687, 0
  store i64 0, ptr %r689
  br i1 %r688, label %if_t_161, label %if_e_162
if_t_161:
  %r690 = load ptr, ptr %r20
  %r691 = getelementptr inbounds i8, ptr %r690, i64 12
  %r692 = load i32, ptr %r691
  %r693 = zext i32 %r692 to i64
  %r694 = icmp sgt i64 %r693, 1
  store i64 0, ptr %r695
  br i1 %r694, label %if_t_164, label %if_e_165
if_t_164:
  %r696 = load ptr, ptr %r20
  %r697 = getelementptr inbounds i8, ptr %r696, i64 24
  %r698 = load ptr, ptr %r697
  %r699 = getelementptr inbounds i64, ptr %r698, i64 1
  %r700 = load i64, ptr %r699
  %r701 = inttoptr i64 %r700 to ptr
  call void @bs_inc_rc(ptr %r701)
  %r702 = ptrtoint ptr %r701 to i64
  store i64 %r702, ptr %r695
  br label %if_x_166
if_e_165:
  %r703 = ptrtoint ptr @.str_4 to i64
  store i64 %r703, ptr %r695
  br label %if_x_166
if_x_166:
  %r704 = load i64, ptr %r695
  %r705 = inttoptr i64 %r704 to ptr
  store ptr %r705, ptr %r706
  call void @bs_inc_rc(ptr %r705)
  %r707 = load ptr, ptr %r3
  %r708 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r707)
  store ptr %r708, ptr %r709
  %r710 = load ptr, ptr %r3
  %r711 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r710)
  store ptr %r711, ptr %r712
  %r713 = load ptr, ptr %r709
  %r714 = load ptr, ptr %r712
  %r715 = load ptr, ptr %r706
  %r716 = call ptr @bs_fn_core_editor_bs_show_symbol_report(ptr %r713, ptr %r714, ptr %r715)
  store ptr %r716, ptr %r717
  %r718 = load i1, ptr %r4
  store i64 0, ptr %r719
  br i1 %r718, label %if_t_167, label %if_e_168
if_t_167:
  %r720 = load ptr, ptr %r717
  %r721 = call ptr @bs_json_escape(ptr %r720)
  store ptr %r721, ptr %r722
  %r723 = load ptr, ptr %r722
  %r724 = call ptr @bs_str_concat(ptr @.str_375, ptr %r723)
  %r725 = call ptr @bs_str_concat(ptr %r724, ptr @.str_217)
  call void @bs_cli_print(ptr %r725)
  %r726 = load ptr, ptr %r722
  call void @bs_dec_rc(ptr %r726)
  store i64 0, ptr %r719
  br label %if_x_169
if_e_168:
  %r727 = load ptr, ptr %r717
  call void @bs_cli_print(ptr %r727)
  store i64 0, ptr %r719
  br label %if_x_169
if_x_169:
  %r728 = load i64, ptr %r719
  %r729 = load ptr, ptr %r717
  call void @bs_dec_rc(ptr %r729)
  %r730 = load ptr, ptr %r712
  call void @bs_dec_rc(ptr %r730)
  %r731 = load ptr, ptr %r709
  call void @bs_dec_rc(ptr %r731)
  %r732 = load ptr, ptr %r706
  call void @bs_dec_rc(ptr %r732)
  %r733 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r733)
  %r734 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r734)
  %r735 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r735)
  %r736 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r736)
  ret i64 0
if_e_162:
  br label %if_x_163
if_x_163:
  %r737 = load i64, ptr %r689
  %r738 = load ptr, ptr %r332
  %r739 = call i8 @bs_str_eq(ptr %r738, ptr @.str_376)
  %r740 = icmp ne i8 %r739, 0
  store i64 0, ptr %r741
  br i1 %r740, label %if_t_170, label %if_e_171
if_t_170:
  %r742 = load ptr, ptr %r20
  %r743 = getelementptr inbounds i8, ptr %r742, i64 12
  %r744 = load i32, ptr %r743
  %r745 = zext i32 %r744 to i64
  %r746 = icmp sgt i64 %r745, 1
  store i64 0, ptr %r747
  br i1 %r746, label %if_t_173, label %if_e_174
if_t_173:
  %r748 = load ptr, ptr %r20
  %r749 = getelementptr inbounds i8, ptr %r748, i64 24
  %r750 = load ptr, ptr %r749
  %r751 = getelementptr inbounds i64, ptr %r750, i64 1
  %r752 = load i64, ptr %r751
  %r753 = inttoptr i64 %r752 to ptr
  call void @bs_inc_rc(ptr %r753)
  %r754 = ptrtoint ptr %r753 to i64
  store i64 %r754, ptr %r747
  br label %if_x_175
if_e_174:
  %r755 = ptrtoint ptr @.str_4 to i64
  store i64 %r755, ptr %r747
  br label %if_x_175
if_x_175:
  %r756 = load i64, ptr %r747
  %r757 = inttoptr i64 %r756 to ptr
  store ptr %r757, ptr %r758
  call void @bs_inc_rc(ptr %r757)
  %r759 = load ptr, ptr %r3
  %r760 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r759)
  store ptr %r760, ptr %r761
  %r762 = load ptr, ptr %r761
  %r763 = load ptr, ptr %r758
  %r764 = call ptr @bs_fn_core_editor_bs_impact_symbol_report(ptr %r762, ptr %r763)
  store ptr %r764, ptr %r765
  %r766 = load i1, ptr %r4
  store i64 0, ptr %r767
  br i1 %r766, label %if_t_176, label %if_e_177
if_t_176:
  %r768 = load ptr, ptr %r765
  %r769 = call ptr @bs_json_escape(ptr %r768)
  store ptr %r769, ptr %r770
  %r771 = load ptr, ptr %r770
  %r772 = call ptr @bs_str_concat(ptr @.str_377, ptr %r771)
  %r773 = call ptr @bs_str_concat(ptr %r772, ptr @.str_217)
  call void @bs_cli_print(ptr %r773)
  %r774 = load ptr, ptr %r770
  call void @bs_dec_rc(ptr %r774)
  store i64 0, ptr %r767
  br label %if_x_178
if_e_177:
  %r775 = load ptr, ptr %r765
  call void @bs_cli_print(ptr %r775)
  store i64 0, ptr %r767
  br label %if_x_178
if_x_178:
  %r776 = load i64, ptr %r767
  %r777 = load ptr, ptr %r765
  call void @bs_dec_rc(ptr %r777)
  %r778 = load ptr, ptr %r761
  call void @bs_dec_rc(ptr %r778)
  %r779 = load ptr, ptr %r758
  call void @bs_dec_rc(ptr %r779)
  %r780 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r780)
  %r781 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r781)
  %r782 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r782)
  %r783 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r783)
  ret i64 0
if_e_171:
  br label %if_x_172
if_x_172:
  %r784 = load i64, ptr %r741
  %r785 = load ptr, ptr %r332
  %r786 = call i8 @bs_str_eq(ptr %r785, ptr @.str_207)
  %r787 = icmp ne i8 %r786, 0
  store i64 0, ptr %r788
  br i1 %r787, label %if_t_179, label %if_e_180
if_t_179:
  %r789 = load ptr, ptr %r20
  %r790 = getelementptr inbounds i8, ptr %r789, i64 12
  %r791 = load i32, ptr %r790
  %r792 = zext i32 %r791 to i64
  %r793 = icmp sgt i64 %r792, 1
  store i64 0, ptr %r794
  br i1 %r793, label %if_t_182, label %if_e_183
if_t_182:
  %r795 = load ptr, ptr %r20
  %r796 = getelementptr inbounds i8, ptr %r795, i64 24
  %r797 = load ptr, ptr %r796
  %r798 = getelementptr inbounds i64, ptr %r797, i64 1
  %r799 = load i64, ptr %r798
  %r800 = inttoptr i64 %r799 to ptr
  call void @bs_inc_rc(ptr %r800)
  %r801 = ptrtoint ptr %r800 to i64
  store i64 %r801, ptr %r794
  br label %if_x_184
if_e_183:
  %r802 = ptrtoint ptr @.str_4 to i64
  store i64 %r802, ptr %r794
  br label %if_x_184
if_x_184:
  %r803 = load i64, ptr %r794
  %r804 = inttoptr i64 %r803 to ptr
  store ptr %r804, ptr %r805
  call void @bs_inc_rc(ptr %r804)
  %r806 = load ptr, ptr %r18
  %r807 = call i8 @bs_str_eq(ptr %r806, ptr @.str_4)
  %r808 = icmp ne i8 %r807, 0
  %r809 = xor i1 %r808, true
  store i64 0, ptr %r810
  br i1 %r809, label %if_t_185, label %if_e_186
if_t_185:
  %r811 = load ptr, ptr %r18
  call void @bs_inc_rc(ptr %r811)
  %r812 = ptrtoint ptr %r811 to i64
  store i64 %r812, ptr %r810
  br label %if_x_187
if_e_186:
  %r813 = load ptr, ptr %r17
  %r814 = call i8 @bs_str_eq(ptr %r813, ptr @.str_4)
  %r815 = icmp ne i8 %r814, 0
  %r816 = xor i1 %r815, true
  store i64 0, ptr %r817
  br i1 %r816, label %if_t_188, label %if_e_189
if_t_188:
  %r818 = load ptr, ptr %r17
  %r819 = call ptr @bs_fs_read(ptr %r818)
  %r820 = getelementptr inbounds i8, ptr %r819, i64 16
  %r821 = load i64, ptr %r820
  %r822 = icmp eq i64 %r821, 0
  br i1 %r822, label %coal_fb_191, label %coal_ok_192
coal_fb_191:
  store ptr @.str_4, ptr %r823
  br label %coal_end_193
coal_ok_192:
  %r824 = getelementptr inbounds i8, ptr %r819, i64 24
  %r825 = load i64, ptr %r824
  %r826 = inttoptr i64 %r825 to ptr
  store ptr %r826, ptr %r823
  br label %coal_end_193
coal_end_193:
  %r827 = load ptr, ptr %r823
  call void @bs_inc_rc(ptr %r827)
  %r828 = ptrtoint ptr %r827 to i64
  store i64 %r828, ptr %r817
  br label %if_x_190
if_e_189:
  %r829 = call ptr @bs_cli_read_stdin()
  %r830 = ptrtoint ptr %r829 to i64
  store i64 %r830, ptr %r817
  br label %if_x_190
if_x_190:
  %r831 = load i64, ptr %r817
  %r832 = inttoptr i64 %r831 to ptr
  call void @bs_inc_rc(ptr %r832)
  %r833 = ptrtoint ptr %r832 to i64
  store i64 %r833, ptr %r810
  br label %if_x_187
if_x_187:
  %r834 = load i64, ptr %r810
  %r835 = inttoptr i64 %r834 to ptr
  store ptr %r835, ptr %r836
  call void @bs_inc_rc(ptr %r835)
  %r837 = load ptr, ptr %r805
  %r838 = call ptr @bs_str_concat(ptr @.str_378, ptr %r837)
  %r839 = call ptr @bs_str_concat(ptr %r838, ptr @.str_379)
  %r840 = load ptr, ptr %r836
  %r841 = call ptr @bs_str_concat(ptr %r839, ptr %r840)
  %r842 = call ptr @bs_str_concat(ptr %r841, ptr @.str_39)
  store ptr %r842, ptr %r843
  %r844 = load ptr, ptr %r3
  %r845 = load ptr, ptr %r843
  %r846 = load i1, ptr %r8
  %r847 = load i1, ptr %r4
  %r848 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r844, ptr %r845, i1 %r846, i1 false, i1 %r847)
  %r849 = load ptr, ptr %r836
  call void @bs_dec_rc(ptr %r849)
  %r850 = load ptr, ptr %r805
  call void @bs_dec_rc(ptr %r850)
  %r851 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r851)
  %r852 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r852)
  %r853 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r853)
  %r854 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r854)
  ret i64 %r848
if_e_180:
  br label %if_x_181
if_x_181:
  %r855 = load i64, ptr %r788
  %r856 = load ptr, ptr %r332
  %r857 = call i8 @bs_str_eq(ptr %r856, ptr @.str_208)
  %r858 = icmp ne i8 %r857, 0
  store i64 0, ptr %r859
  br i1 %r858, label %if_t_194, label %if_e_195
if_t_194:
  %r860 = load ptr, ptr %r20
  %r861 = getelementptr inbounds i8, ptr %r860, i64 12
  %r862 = load i32, ptr %r861
  %r863 = zext i32 %r862 to i64
  %r864 = icmp sgt i64 %r863, 1
  store i64 0, ptr %r865
  br i1 %r864, label %if_t_197, label %if_e_198
if_t_197:
  %r866 = load ptr, ptr %r20
  %r867 = getelementptr inbounds i8, ptr %r866, i64 24
  %r868 = load ptr, ptr %r867
  %r869 = getelementptr inbounds i64, ptr %r868, i64 1
  %r870 = load i64, ptr %r869
  %r871 = inttoptr i64 %r870 to ptr
  call void @bs_inc_rc(ptr %r871)
  %r872 = ptrtoint ptr %r871 to i64
  store i64 %r872, ptr %r865
  br label %if_x_199
if_e_198:
  %r873 = ptrtoint ptr @.str_4 to i64
  store i64 %r873, ptr %r865
  br label %if_x_199
if_x_199:
  %r874 = load i64, ptr %r865
  %r875 = inttoptr i64 %r874 to ptr
  store ptr %r875, ptr %r876
  call void @bs_inc_rc(ptr %r875)
  %r877 = load ptr, ptr %r20
  %r878 = getelementptr inbounds i8, ptr %r877, i64 12
  %r879 = load i32, ptr %r878
  %r880 = zext i32 %r879 to i64
  %r881 = icmp sgt i64 %r880, 2
  store i64 0, ptr %r882
  br i1 %r881, label %if_t_200, label %if_e_201
if_t_200:
  %r883 = load ptr, ptr %r20
  %r884 = getelementptr inbounds i8, ptr %r883, i64 24
  %r885 = load ptr, ptr %r884
  %r886 = getelementptr inbounds i64, ptr %r885, i64 2
  %r887 = load i64, ptr %r886
  %r888 = inttoptr i64 %r887 to ptr
  call void @bs_inc_rc(ptr %r888)
  %r889 = ptrtoint ptr %r888 to i64
  store i64 %r889, ptr %r882
  br label %if_x_202
if_e_201:
  %r890 = ptrtoint ptr @.str_4 to i64
  store i64 %r890, ptr %r882
  br label %if_x_202
if_x_202:
  %r891 = load i64, ptr %r882
  %r892 = inttoptr i64 %r891 to ptr
  store ptr %r892, ptr %r893
  call void @bs_inc_rc(ptr %r892)
  %r894 = load ptr, ptr %r876
  %r895 = call ptr @bs_str_concat(ptr @.str_380, ptr %r894)
  %r896 = call ptr @bs_str_concat(ptr %r895, ptr @.str_168)
  %r897 = load ptr, ptr %r893
  %r898 = call ptr @bs_str_concat(ptr %r896, ptr %r897)
  %r899 = call ptr @bs_str_concat(ptr %r898, ptr @.str_379)
  store ptr %r899, ptr %r900
  %r901 = load ptr, ptr %r3
  %r902 = load ptr, ptr %r900
  %r903 = load i1, ptr %r8
  %r904 = load i1, ptr %r4
  %r905 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r901, ptr %r902, i1 %r903, i1 false, i1 %r904)
  %r906 = load ptr, ptr %r893
  call void @bs_dec_rc(ptr %r906)
  %r907 = load ptr, ptr %r876
  call void @bs_dec_rc(ptr %r907)
  %r908 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r908)
  %r909 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r909)
  %r910 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r910)
  %r911 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r911)
  ret i64 %r905
if_e_195:
  br label %if_x_196
if_x_196:
  %r912 = load i64, ptr %r859
  %r913 = load ptr, ptr %r332
  %r914 = call i8 @bs_str_eq(ptr %r913, ptr @.str_209)
  %r915 = icmp ne i8 %r914, 0
  store i64 0, ptr %r916
  br i1 %r915, label %if_t_203, label %if_e_204
if_t_203:
  %r917 = load ptr, ptr %r20
  %r918 = getelementptr inbounds i8, ptr %r917, i64 12
  %r919 = load i32, ptr %r918
  %r920 = zext i32 %r919 to i64
  %r921 = icmp sgt i64 %r920, 1
  store i64 0, ptr %r922
  br i1 %r921, label %if_t_206, label %if_e_207
if_t_206:
  %r923 = load ptr, ptr %r20
  %r924 = getelementptr inbounds i8, ptr %r923, i64 24
  %r925 = load ptr, ptr %r924
  %r926 = getelementptr inbounds i64, ptr %r925, i64 1
  %r927 = load i64, ptr %r926
  %r928 = inttoptr i64 %r927 to ptr
  call void @bs_inc_rc(ptr %r928)
  %r929 = ptrtoint ptr %r928 to i64
  store i64 %r929, ptr %r922
  br label %if_x_208
if_e_207:
  %r930 = ptrtoint ptr @.str_4 to i64
  store i64 %r930, ptr %r922
  br label %if_x_208
if_x_208:
  %r931 = load i64, ptr %r922
  %r932 = inttoptr i64 %r931 to ptr
  store ptr %r932, ptr %r933
  call void @bs_inc_rc(ptr %r932)
  %r934 = load ptr, ptr %r933
  %r935 = call ptr @bs_str_split(ptr %r934, ptr @.str_189)
  store ptr %r935, ptr %r936
  %r937 = load ptr, ptr %r936
  %r938 = getelementptr inbounds i8, ptr %r937, i64 12
  %r939 = load i32, ptr %r938
  %r940 = zext i32 %r939 to i64
  %r941 = icmp sge i64 %r940, 2
  store i64 0, ptr %r942
  br i1 %r941, label %if_t_209, label %if_e_210
if_t_209:
  %r943 = load ptr, ptr %r936
  %r944 = getelementptr inbounds i8, ptr %r943, i64 24
  %r945 = load ptr, ptr %r944
  %r946 = getelementptr inbounds i64, ptr %r945, i64 1
  %r947 = load i64, ptr %r946
  %r948 = inttoptr i64 %r947 to ptr
  %r949 = call ptr @bs_str_trim(ptr %r948)
  %r950 = ptrtoint ptr %r949 to i64
  store i64 %r950, ptr %r942
  br label %if_x_211
if_e_210:
  %r951 = load ptr, ptr %r933
  call void @bs_inc_rc(ptr %r951)
  %r952 = ptrtoint ptr %r951 to i64
  store i64 %r952, ptr %r942
  br label %if_x_211
if_x_211:
  %r953 = load i64, ptr %r942
  %r954 = inttoptr i64 %r953 to ptr
  store ptr %r954, ptr %r955
  call void @bs_inc_rc(ptr %r954)
  %r956 = load ptr, ptr %r3
  %r957 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r956)
  store ptr %r957, ptr %r958
  %r959 = load ptr, ptr %r958
  %r960 = load ptr, ptr %r955
  %r961 = call i64 @bs_fn_core_editor_bs_count_callers(ptr %r959, ptr %r960)
  store i64 %r961, ptr %r962
  %r963 = load i64, ptr %r962
  %r964 = icmp sgt i64 %r963, 0
  store i64 0, ptr %r965
  br i1 %r964, label %if_t_212, label %if_e_213
if_t_212:
  %r966 = load ptr, ptr %r933
  %r967 = call ptr @bs_str_concat(ptr @.str_381, ptr %r966)
  %r968 = call ptr @bs_str_concat(ptr %r967, ptr @.str_382)
  %r969 = load i64, ptr %r962
  %r970 = call ptr @bs_int_to_str(i64 %r969)
  %r971 = call ptr @bs_str_concat(ptr %r968, ptr %r970)
  %r972 = call ptr @bs_str_concat(ptr %r971, ptr @.str_383)
  call void @bs_cli_print(ptr %r972)
  %r973 = load ptr, ptr %r958
  call void @bs_dec_rc(ptr %r973)
  %r974 = load ptr, ptr %r955
  call void @bs_dec_rc(ptr %r974)
  %r975 = load ptr, ptr %r936
  call void @bs_dec_rc(ptr %r975)
  %r976 = load ptr, ptr %r933
  call void @bs_dec_rc(ptr %r976)
  %r977 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r977)
  %r978 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r978)
  %r979 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r979)
  %r980 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r980)
  ret i64 1
if_e_213:
  br label %if_x_214
if_x_214:
  %r981 = load i64, ptr %r965
  %r982 = load ptr, ptr %r933
  %r983 = call ptr @bs_str_concat(ptr @.str_384, ptr %r982)
  %r984 = call ptr @bs_str_concat(ptr %r983, ptr @.str_379)
  store ptr %r984, ptr %r985
  %r986 = load ptr, ptr %r3
  %r987 = load ptr, ptr %r985
  %r988 = load i1, ptr %r8
  %r989 = load i1, ptr %r4
  %r990 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r986, ptr %r987, i1 %r988, i1 false, i1 %r989)
  %r991 = load ptr, ptr %r958
  call void @bs_dec_rc(ptr %r991)
  %r992 = load ptr, ptr %r955
  call void @bs_dec_rc(ptr %r992)
  %r993 = load ptr, ptr %r936
  call void @bs_dec_rc(ptr %r993)
  %r994 = load ptr, ptr %r933
  call void @bs_dec_rc(ptr %r994)
  %r995 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r995)
  %r996 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r996)
  %r997 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r997)
  %r998 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r998)
  ret i64 %r990
if_e_204:
  br label %if_x_205
if_x_205:
  %r999 = load i64, ptr %r916
  %r1000 = load ptr, ptr %r332
  %r1001 = call i8 @bs_str_eq(ptr %r1000, ptr @.str_385)
  %r1002 = icmp ne i8 %r1001, 0
  store i64 0, ptr %r1003
  br i1 %r1002, label %if_t_215, label %if_e_216
if_t_215:
  %r1004 = load ptr, ptr %r17
  %r1005 = call i8 @bs_str_eq(ptr %r1004, ptr @.str_4)
  %r1006 = icmp ne i8 %r1005, 0
  %r1007 = xor i1 %r1006, true
  store i64 0, ptr %r1008
  br i1 %r1007, label %if_t_218, label %if_e_219
if_t_218:
  %r1009 = load ptr, ptr %r17
  %r1010 = call ptr @bs_fs_read(ptr %r1009)
  %r1011 = getelementptr inbounds i8, ptr %r1010, i64 16
  %r1012 = load i64, ptr %r1011
  %r1013 = icmp eq i64 %r1012, 0
  br i1 %r1013, label %coal_fb_221, label %coal_ok_222
coal_fb_221:
  store ptr @.str_4, ptr %r1014
  br label %coal_end_223
coal_ok_222:
  %r1015 = getelementptr inbounds i8, ptr %r1010, i64 24
  %r1016 = load i64, ptr %r1015
  %r1017 = inttoptr i64 %r1016 to ptr
  store ptr %r1017, ptr %r1014
  br label %coal_end_223
coal_end_223:
  %r1018 = load ptr, ptr %r1014
  call void @bs_inc_rc(ptr %r1018)
  %r1019 = ptrtoint ptr %r1018 to i64
  store i64 %r1019, ptr %r1008
  br label %if_x_220
if_e_219:
  %r1020 = call ptr @bs_cli_read_stdin()
  %r1021 = ptrtoint ptr %r1020 to i64
  store i64 %r1021, ptr %r1008
  br label %if_x_220
if_x_220:
  %r1022 = load i64, ptr %r1008
  %r1023 = inttoptr i64 %r1022 to ptr
  store ptr %r1023, ptr %r1024
  call void @bs_inc_rc(ptr %r1023)
  %r1025 = load ptr, ptr %r3
  %r1026 = load ptr, ptr %r1024
  %r1027 = load i1, ptr %r8
  %r1028 = load i1, ptr %r10
  %r1029 = load i1, ptr %r4
  %r1030 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r1025, ptr %r1026, i1 %r1027, i1 %r1028, i1 %r1029)
  %r1031 = load ptr, ptr %r1024
  call void @bs_dec_rc(ptr %r1031)
  %r1032 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r1032)
  %r1033 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r1033)
  %r1034 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1034)
  %r1035 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1035)
  ret i64 %r1030
if_e_216:
  br label %if_x_217
if_x_217:
  %r1036 = load i64, ptr %r1003
  %r1037 = load ptr, ptr %r332
  %r1038 = call i8 @bs_str_eq(ptr %r1037, ptr @.str_386)
  %r1039 = icmp ne i8 %r1038, 0
  store i64 0, ptr %r1040
  br i1 %r1039, label %if_t_224, label %if_e_225
if_t_224:
  %r1041 = load ptr, ptr %r3
  %r1042 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r1041, ptr @.str_4)
  store ptr %r1042, ptr %r1043
  store i64 0, ptr %r1044
  %r1045 = load ptr, ptr %r1043
  %r1046 = getelementptr inbounds i8, ptr %r1045, i64 12
  %r1047 = load i32, ptr %r1046
  %r1048 = zext i32 %r1047 to i64
  %r1049 = getelementptr inbounds i8, ptr %r1045, i64 24
  %r1050 = load ptr, ptr %r1049
  store i64 0, ptr %r1051
  br label %f_c_227
f_c_227:
  %r1053 = load i64, ptr %r1051
  %r1054 = icmp slt i64 %r1053, %r1048
  br i1 %r1054, label %f_b_228, label %f_e_230
f_b_228:
  %r1055 = getelementptr inbounds i64, ptr %r1050, i64 %r1053
  %r1056 = load i64, ptr %r1055
  %r1057 = inttoptr i64 %r1056 to ptr
  store ptr %r1057, ptr %r1052
  %r1058 = load ptr, ptr %r3
  %r1059 = load ptr, ptr %r1052
  %r1060 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1058, ptr %r1059)
  store ptr %r1060, ptr %r1061
  %r1062 = load ptr, ptr %r1061
  %r1063 = call ptr @bs_fs_read(ptr %r1062)
  %r1064 = getelementptr inbounds i8, ptr %r1063, i64 16
  %r1065 = load i64, ptr %r1064
  %r1066 = icmp eq i64 %r1065, 0
  br i1 %r1066, label %coal_fb_231, label %coal_ok_232
coal_fb_231:
  store ptr @.str_4, ptr %r1067
  br label %coal_end_233
coal_ok_232:
  %r1068 = getelementptr inbounds i8, ptr %r1063, i64 24
  %r1069 = load i64, ptr %r1068
  %r1070 = inttoptr i64 %r1069 to ptr
  store ptr %r1070, ptr %r1067
  br label %coal_end_233
coal_end_233:
  %r1071 = load ptr, ptr %r1067
  store ptr %r1071, ptr %r1072
  call void @bs_inc_rc(ptr %r1071)
  %r1073 = load ptr, ptr %r1072
  %r1074 = call ptr @bs_fn_core_editor_bs_format_bs_source(ptr %r1073)
  store ptr %r1074, ptr %r1075
  %r1076 = load ptr, ptr %r1075
  %r1077 = load ptr, ptr %r1072
  %r1078 = call i8 @bs_str_eq(ptr %r1076, ptr %r1077)
  %r1079 = icmp ne i8 %r1078, 0
  %r1080 = xor i1 %r1079, true
  store i64 0, ptr %r1081
  br i1 %r1080, label %if_t_234, label %if_e_235
if_t_234:
  %r1082 = load i64, ptr %r1044
  %r1083 = add i64 %r1082, 1
  store i64 %r1083, ptr %r1044
  %r1084 = load i1, ptr %r11
  %r1086 = xor i1 %r1084, true
  store i64 0, ptr %r1087
  br i1 %r1086, label %if_t_237, label %if_e_238
if_t_237:
  %r1088 = load ptr, ptr %r1061
  %r1089 = load ptr, ptr %r1075
  %r1090 = call ptr @bs_fs_write(ptr %r1088, ptr %r1089)
  store ptr %r1090, ptr %r1091
  %r1092 = load ptr, ptr %r1091
  call void @bs_dec_rc(ptr %r1092)
  store i64 0, ptr %r1087
  br label %if_x_239
if_e_238:
  br label %if_x_239
if_x_239:
  %r1093 = load i64, ptr %r1087
  store i64 %r1093, ptr %r1081
  br label %if_x_236
if_e_235:
  br label %if_x_236
if_x_236:
  %r1094 = load i64, ptr %r1081
  %r1095 = load ptr, ptr %r1075
  call void @bs_dec_rc(ptr %r1095)
  %r1096 = load ptr, ptr %r1072
  call void @bs_dec_rc(ptr %r1096)
  %r1097 = load ptr, ptr %r1061
  call void @bs_dec_rc(ptr %r1097)
  br label %f_s_229
f_s_229:
  %r1098 = add i64 %r1053, 1
  store i64 %r1098, ptr %r1051
  br label %f_c_227
f_e_230:
  %r1100 = load i1, ptr %r11
  store i1 %r1100, ptr %r1099
  br i1 %r1100, label %sc_rhs_240, label %sc_end_241
sc_rhs_240:
  %r1101 = load i64, ptr %r1044
  %r1102 = icmp sgt i64 %r1101, 0
  store i1 %r1102, ptr %r1099
  br label %sc_end_241
sc_end_241:
  %r1103 = load i1, ptr %r1099
  store i64 0, ptr %r1104
  br i1 %r1103, label %if_t_242, label %if_e_243
if_t_242:
  %r1105 = load i64, ptr %r1044
  %r1106 = call ptr @bs_int_to_str(i64 %r1105)
  %r1107 = call ptr @bs_str_concat(ptr %r1106, ptr @.str_387)
  call void @bs_cli_print(ptr %r1107)
  %r1108 = load ptr, ptr %r1043
  call void @bs_dec_rc(ptr %r1108)
  %r1109 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r1109)
  %r1110 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r1110)
  %r1111 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1111)
  %r1112 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1112)
  ret i64 1
if_e_243:
  br label %if_x_244
if_x_244:
  %r1113 = load i64, ptr %r1104
  %r1114 = load i64, ptr %r1044
  %r1115 = call ptr @bs_int_to_str(i64 %r1114)
  %r1116 = call ptr @bs_str_concat(ptr @.str_388, ptr %r1115)
  %r1117 = call ptr @bs_str_concat(ptr %r1116, ptr @.str_389)
  call void @bs_cli_print(ptr %r1117)
  %r1118 = load ptr, ptr %r1043
  call void @bs_dec_rc(ptr %r1118)
  %r1119 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r1119)
  %r1120 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r1120)
  %r1121 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1121)
  %r1122 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1122)
  ret i64 0
if_e_225:
  br label %if_x_226
if_x_226:
  %r1123 = load i64, ptr %r1040
  %r1124 = load ptr, ptr %r332
  %r1125 = call i8 @bs_str_eq(ptr %r1124, ptr @.str_390)
  %r1126 = icmp ne i8 %r1125, 0
  store i64 0, ptr %r1127
  br i1 %r1126, label %if_t_245, label %if_e_246
if_t_245:
  %r1128 = load ptr, ptr %r3
  %r1129 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1128, ptr @.str_55)
  %r1130 = call ptr @bs_fs_read(ptr %r1129)
  %r1131 = getelementptr inbounds i8, ptr %r1130, i64 16
  %r1132 = load i64, ptr %r1131
  %r1133 = icmp eq i64 %r1132, 0
  br i1 %r1133, label %coal_fb_248, label %coal_ok_249
coal_fb_248:
  store ptr @.str_4, ptr %r1134
  br label %coal_end_250
coal_ok_249:
  %r1135 = getelementptr inbounds i8, ptr %r1130, i64 24
  %r1136 = load i64, ptr %r1135
  %r1137 = inttoptr i64 %r1136 to ptr
  store ptr %r1137, ptr %r1134
  br label %coal_end_250
coal_end_250:
  %r1138 = load ptr, ptr %r1134
  store ptr %r1138, ptr %r1139
  call void @bs_inc_rc(ptr %r1138)
  %r1140 = load ptr, ptr %r3
  %r1141 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1140, ptr @.str_391)
  store ptr %r1141, ptr %r1142
  %r1143 = load ptr, ptr %r3
  %r1144 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1143, ptr @.str_392)
  store ptr %r1144, ptr %r1145
  %r1146 = load ptr, ptr %r3
  %r1147 = load ptr, ptr %r1139
  %r1148 = call ptr @bs_fn_boundaries_main_bs_compute_check_fp(ptr %r1146, ptr %r1147)
  store ptr %r1148, ptr %r1149
  %r1150 = load ptr, ptr %r1142
  %r1151 = call ptr @bs_fs_read(ptr %r1150)
  %r1152 = getelementptr inbounds i8, ptr %r1151, i64 16
  %r1153 = load i64, ptr %r1152
  %r1154 = icmp eq i64 %r1153, 0
  br i1 %r1154, label %coal_fb_251, label %coal_ok_252
coal_fb_251:
  store ptr @.str_4, ptr %r1155
  br label %coal_end_253
coal_ok_252:
  %r1156 = getelementptr inbounds i8, ptr %r1151, i64 24
  %r1157 = load i64, ptr %r1156
  %r1158 = inttoptr i64 %r1157 to ptr
  store ptr %r1158, ptr %r1155
  br label %coal_end_253
coal_end_253:
  %r1159 = load ptr, ptr %r1155
  %r1160 = load ptr, ptr %r1149
  %r1161 = call i8 @bs_str_eq(ptr %r1159, ptr %r1160)
  %r1162 = icmp ne i8 %r1161, 0
  store i64 0, ptr %r1163
  br i1 %r1162, label %if_t_254, label %if_e_255
if_t_254:
  %r1164 = load ptr, ptr %r3
  %r1165 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r1164, ptr @.str_4)
  %r1166 = getelementptr inbounds i8, ptr %r1165, i64 12
  %r1167 = load i32, ptr %r1166
  %r1168 = zext i32 %r1167 to i64
  store i64 %r1168, ptr %r1169
  %r1170 = load i1, ptr %r4
  store i64 0, ptr %r1171
  br i1 %r1170, label %if_t_257, label %if_e_258
if_t_257:
  %r1172 = load i64, ptr %r1169
  %r1173 = call ptr @bs_int_to_str(i64 %r1172)
  %r1174 = call ptr @bs_str_concat(ptr @.str_393, ptr %r1173)
  %r1175 = call ptr @bs_str_concat(ptr %r1174, ptr @.str_394)
  call void @bs_cli_print(ptr %r1175)
  store i64 0, ptr %r1171
  br label %if_x_259
if_e_258:
  %r1176 = load i64, ptr %r1169
  %r1177 = call ptr @bs_int_to_str(i64 %r1176)
  %r1178 = call ptr @bs_str_concat(ptr @.str_395, ptr %r1177)
  %r1179 = call ptr @bs_str_concat(ptr %r1178, ptr @.str_396)
  call void @bs_cli_print(ptr %r1179)
  store i64 0, ptr %r1171
  br label %if_x_259
if_x_259:
  %r1180 = load i64, ptr %r1171
  %r1181 = load ptr, ptr %r1149
  call void @bs_dec_rc(ptr %r1181)
  %r1182 = load ptr, ptr %r1145
  call void @bs_dec_rc(ptr %r1182)
  %r1183 = load ptr, ptr %r1142
  call void @bs_dec_rc(ptr %r1183)
  %r1184 = load ptr, ptr %r1139
  call void @bs_dec_rc(ptr %r1184)
  %r1185 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r1185)
  %r1186 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r1186)
  %r1187 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1187)
  %r1188 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1188)
  ret i64 0
if_e_255:
  br label %if_x_256
if_x_256:
  %r1189 = load i64, ptr %r1163
  %r1190 = load ptr, ptr %r1139
  %r1191 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1190)
  store ptr %r1191, ptr %r1192
  %r1193 = load ptr, ptr %r3
  %r1194 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r1193)
  store ptr %r1194, ptr %r1195
  %r1196 = load ptr, ptr %r1195
  %r1197 = load ptr, ptr %r1192
  %r1198 = getelementptr inbounds i8, ptr %r1197, i64 32
  %r1199 = load ptr, ptr %r1198
  %r1200 = call ptr @bs_fn_boundaries_main_bs_compute_iface_hash(ptr %r1196, ptr %r1199)
  store ptr %r1200, ptr %r1201
  %r1202 = load ptr, ptr %r1145
  %r1203 = call ptr @bs_fn_boundaries_main_bs_load_kv_cache(ptr %r1202)
  store ptr %r1203, ptr %r1204
  %r1205 = call ptr @bs_map_new()
  store ptr %r1205, ptr %r1206
  %r1207 = load ptr, ptr %r1195
  %r1208 = getelementptr inbounds i8, ptr %r1207, i64 12
  %r1209 = load i32, ptr %r1208
  %r1210 = zext i32 %r1209 to i64
  %r1211 = getelementptr inbounds i8, ptr %r1207, i64 24
  %r1212 = load ptr, ptr %r1211
  store i64 0, ptr %r1213
  br label %f_c_260
f_c_260:
  %r1215 = load i64, ptr %r1213
  %r1216 = icmp slt i64 %r1215, %r1210
  br i1 %r1216, label %f_b_261, label %f_e_263
f_b_261:
  %r1217 = getelementptr inbounds i64, ptr %r1212, i64 %r1215
  %r1218 = load i64, ptr %r1217
  %r1219 = inttoptr i64 %r1218 to ptr
  store ptr %r1219, ptr %r1214
  %r1220 = load ptr, ptr %r1214
  %r1221 = getelementptr inbounds i8, ptr %r1220, i64 96
  %r1222 = load ptr, ptr %r1221
  %r1223 = call ptr @bs_str_concat(ptr %r1222, ptr @.str_109)
  %r1224 = load ptr, ptr %r1201
  %r1225 = call ptr @bs_str_concat(ptr %r1223, ptr %r1224)
  store ptr %r1225, ptr %r1226
  %r1227 = load ptr, ptr %r1204
  %r1228 = load ptr, ptr %r1214
  %r1229 = getelementptr inbounds i8, ptr %r1228, i64 16
  %r1230 = load ptr, ptr %r1229
  %r1231 = call ptr @bs_map_get(ptr %r1227, ptr %r1230)
  %r1232 = getelementptr inbounds i8, ptr %r1231, i64 16
  %r1233 = load i64, ptr %r1232
  %r1234 = icmp eq i64 %r1233, 0
  br i1 %r1234, label %coal_fb_264, label %coal_ok_265
coal_fb_264:
  store ptr @.str_4, ptr %r1235
  br label %coal_end_266
coal_ok_265:
  %r1236 = getelementptr inbounds i8, ptr %r1231, i64 24
  %r1237 = load i64, ptr %r1236
  %r1238 = inttoptr i64 %r1237 to ptr
  store ptr %r1238, ptr %r1235
  br label %coal_end_266
coal_end_266:
  %r1239 = load ptr, ptr %r1235
  %r1240 = load ptr, ptr %r1226
  %r1241 = call i8 @bs_str_eq(ptr %r1239, ptr %r1240)
  %r1242 = icmp ne i8 %r1241, 0
  store i64 0, ptr %r1243
  br i1 %r1242, label %if_t_267, label %if_e_268
if_t_267:
  %r1244 = load ptr, ptr %r1206
  %r1245 = load ptr, ptr %r1214
  %r1246 = getelementptr inbounds i8, ptr %r1245, i64 16
  %r1247 = load ptr, ptr %r1246
  call void @bs_inc_rc(ptr @.str_67)
  %r1248 = ptrtoint ptr @.str_67 to i64
  %r1249 = call ptr @bs_map_set_mut(ptr %r1244, ptr %r1247, i64 %r1248)
  store ptr %r1249, ptr %r1206
  store i64 0, ptr %r1243
  br label %if_x_269
if_e_268:
  br label %if_x_269
if_x_269:
  %r1250 = load i64, ptr %r1243
  br label %f_s_262
f_s_262:
  %r1251 = add i64 %r1215, 1
  store i64 %r1251, ptr %r1213
  br label %f_c_260
f_e_263:
  %r1252 = load ptr, ptr %r1192
  %r1253 = load ptr, ptr %r1195
  %r1254 = load ptr, ptr %r1206
  %r1255 = call ptr @bs_fn_core_check_bs_check_modules_incremental(ptr %r1252, ptr %r1253, ptr %r1254)
  store ptr %r1255, ptr %r1256
  %r1257 = load ptr, ptr %r1256
  %r1258 = getelementptr inbounds i8, ptr %r1257, i64 12
  %r1259 = load i32, ptr %r1258
  %r1260 = zext i32 %r1259 to i64
  %r1261 = icmp sgt i64 %r1260, 0
  store i64 0, ptr %r1262
  br i1 %r1261, label %if_t_270, label %if_e_271
if_t_270:
  %r1263 = load i1, ptr %r4
  store i64 0, ptr %r1264
  br i1 %r1263, label %if_t_273, label %if_e_274
if_t_273:
  %r1265 = load ptr, ptr %r1256
  %r1266 = getelementptr inbounds i8, ptr %r1265, i64 12
  %r1267 = load i32, ptr %r1266
  %r1268 = zext i32 %r1267 to i64
  %r1269 = call ptr @bs_int_to_str(i64 %r1268)
  %r1270 = call ptr @bs_str_concat(ptr @.str_397, ptr %r1269)
  %r1271 = call ptr @bs_str_concat(ptr %r1270, ptr @.str_148)
  call void @bs_cli_print(ptr %r1271)
  store i64 0, ptr %r1264
  br label %if_x_275
if_e_274:
  %r1272 = load ptr, ptr %r1256
  %r1273 = getelementptr inbounds i8, ptr %r1272, i64 12
  %r1274 = load i32, ptr %r1273
  %r1275 = zext i32 %r1274 to i64
  %r1276 = getelementptr inbounds i8, ptr %r1272, i64 24
  %r1277 = load ptr, ptr %r1276
  store i64 0, ptr %r1278
  br label %f_c_276
f_c_276:
  %r1280 = load i64, ptr %r1278
  %r1281 = icmp slt i64 %r1280, %r1275
  br i1 %r1281, label %f_b_277, label %f_e_279
f_b_277:
  %r1282 = getelementptr inbounds i64, ptr %r1277, i64 %r1280
  %r1283 = load i64, ptr %r1282
  %r1284 = inttoptr i64 %r1283 to ptr
  store ptr %r1284, ptr %r1279
  %r1285 = load ptr, ptr %r1279
  %r1286 = call ptr @bs_str_concat(ptr @.str_128, ptr %r1285)
  call void @bs_cli_print(ptr %r1286)
  br label %f_s_278
f_s_278:
  %r1287 = add i64 %r1280, 1
  store i64 %r1287, ptr %r1278
  br label %f_c_276
f_e_279:
  store i64 0, ptr %r1264
  br label %if_x_275
if_x_275:
  %r1288 = load i64, ptr %r1264
  %r1289 = load ptr, ptr %r1256
  call void @bs_dec_rc(ptr %r1289)
  %r1290 = load ptr, ptr %r1206
  call void @bs_dec_rc(ptr %r1290)
  %r1291 = load ptr, ptr %r1204
  call void @bs_dec_rc(ptr %r1291)
  %r1292 = load ptr, ptr %r1201
  call void @bs_dec_rc(ptr %r1292)
  %r1293 = load ptr, ptr %r1195
  call void @bs_dec_rc(ptr %r1293)
  %r1294 = load ptr, ptr %r1192
  call void @bs_dec_rc(ptr %r1294)
  %r1295 = load ptr, ptr %r1149
  call void @bs_dec_rc(ptr %r1295)
  %r1296 = load ptr, ptr %r1145
  call void @bs_dec_rc(ptr %r1296)
  %r1297 = load ptr, ptr %r1142
  call void @bs_dec_rc(ptr %r1297)
  %r1298 = load ptr, ptr %r1139
  call void @bs_dec_rc(ptr %r1298)
  %r1299 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r1299)
  %r1300 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r1300)
  %r1301 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1301)
  %r1302 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1302)
  ret i64 1
if_e_271:
  br label %if_x_272
if_x_272:
  %r1303 = load i64, ptr %r1262
  %r1304 = load ptr, ptr %r3
  %r1305 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1304, ptr @.str_6)
  %r1306 = call ptr @bs_fs_mkdir(ptr %r1305)
  store ptr %r1306, ptr %r1307
  %r1308 = load ptr, ptr %r1142
  %r1309 = load ptr, ptr %r1149
  %r1310 = call ptr @bs_fs_write(ptr %r1308, ptr %r1309)
  store ptr %r1310, ptr %r1311
  %r1312 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1312, ptr %r1313
  %r1314 = load ptr, ptr %r1195
  %r1315 = getelementptr inbounds i8, ptr %r1314, i64 12
  %r1316 = load i32, ptr %r1315
  %r1317 = zext i32 %r1316 to i64
  %r1318 = getelementptr inbounds i8, ptr %r1314, i64 24
  %r1319 = load ptr, ptr %r1318
  store i64 0, ptr %r1320
  br label %f_c_280
f_c_280:
  %r1322 = load i64, ptr %r1320
  %r1323 = icmp slt i64 %r1322, %r1317
  br i1 %r1323, label %f_b_281, label %f_e_283
f_b_281:
  %r1324 = getelementptr inbounds i64, ptr %r1319, i64 %r1322
  %r1325 = load i64, ptr %r1324
  %r1326 = inttoptr i64 %r1325 to ptr
  store ptr %r1326, ptr %r1321
  %r1327 = load ptr, ptr %r1313
  %r1328 = load ptr, ptr %r1321
  %r1329 = getelementptr inbounds i8, ptr %r1328, i64 16
  %r1330 = load ptr, ptr %r1329
  %r1331 = call ptr @bs_str_concat(ptr %r1330, ptr @.str_41)
  %r1332 = load ptr, ptr %r1321
  %r1333 = getelementptr inbounds i8, ptr %r1332, i64 96
  %r1334 = load ptr, ptr %r1333
  %r1335 = call ptr @bs_str_concat(ptr %r1331, ptr %r1334)
  %r1336 = call ptr @bs_str_concat(ptr %r1335, ptr @.str_109)
  %r1337 = load ptr, ptr %r1201
  %r1338 = call ptr @bs_str_concat(ptr %r1336, ptr %r1337)
  call void @bs_inc_rc(ptr %r1338)
  %r1339 = ptrtoint ptr %r1338 to i64
  %r1340 = call ptr @bs_list_push(ptr %r1327, i64 %r1339)
  store ptr %r1340, ptr %r1313
  br label %f_s_282
f_s_282:
  %r1341 = add i64 %r1322, 1
  store i64 %r1341, ptr %r1320
  br label %f_c_280
f_e_283:
  %r1342 = load ptr, ptr %r1145
  %r1343 = load ptr, ptr %r1313
  %r1344 = call ptr @bs_list_join(ptr %r1343, ptr @.str_39)
  %r1345 = call ptr @bs_str_concat(ptr %r1344, ptr @.str_39)
  %r1346 = call ptr @bs_fs_write(ptr %r1342, ptr %r1345)
  store ptr %r1346, ptr %r1347
  %r1348 = load ptr, ptr %r1195
  %r1349 = getelementptr inbounds i8, ptr %r1348, i64 12
  %r1350 = load i32, ptr %r1349
  %r1351 = zext i32 %r1350 to i64
  store i64 %r1351, ptr %r1352
  %r1353 = load i64, ptr %r1352
  %r1354 = load ptr, ptr %r1206
  %r1355 = call i64 @bs_map_len(ptr %r1354)
  %r1356 = sub i64 %r1353, %r1355
  store i64 %r1356, ptr %r1357
  %r1358 = load i1, ptr %r4
  store i64 0, ptr %r1359
  br i1 %r1358, label %if_t_284, label %if_e_285
if_t_284:
  %r1360 = load i64, ptr %r1357
  %r1361 = call ptr @bs_int_to_str(i64 %r1360)
  %r1362 = call ptr @bs_str_concat(ptr @.str_398, ptr %r1361)
  %r1363 = call ptr @bs_str_concat(ptr %r1362, ptr @.str_177)
  %r1364 = load ptr, ptr %r1206
  %r1365 = call i64 @bs_map_len(ptr %r1364)
  %r1366 = call ptr @bs_int_to_str(i64 %r1365)
  %r1367 = call ptr @bs_str_concat(ptr %r1363, ptr %r1366)
  %r1368 = call ptr @bs_str_concat(ptr %r1367, ptr @.str_394)
  call void @bs_cli_print(ptr %r1368)
  store i64 0, ptr %r1359
  br label %if_x_286
if_e_285:
  %r1369 = load i64, ptr %r1352
  %r1370 = call ptr @bs_int_to_str(i64 %r1369)
  %r1371 = call ptr @bs_str_concat(ptr @.str_395, ptr %r1370)
  %r1372 = call ptr @bs_str_concat(ptr %r1371, ptr @.str_399)
  %r1373 = load i64, ptr %r1357
  %r1374 = call ptr @bs_int_to_str(i64 %r1373)
  %r1375 = call ptr @bs_str_concat(ptr %r1372, ptr %r1374)
  %r1376 = call ptr @bs_str_concat(ptr %r1375, ptr @.str_400)
  %r1377 = load ptr, ptr %r1206
  %r1378 = call i64 @bs_map_len(ptr %r1377)
  %r1379 = call ptr @bs_int_to_str(i64 %r1378)
  %r1380 = call ptr @bs_str_concat(ptr %r1376, ptr %r1379)
  %r1381 = call ptr @bs_str_concat(ptr %r1380, ptr @.str_401)
  call void @bs_cli_print(ptr %r1381)
  store i64 0, ptr %r1359
  br label %if_x_286
if_x_286:
  %r1382 = load i64, ptr %r1359
  %r1383 = load ptr, ptr %r1347
  call void @bs_dec_rc(ptr %r1383)
  %r1384 = load ptr, ptr %r1313
  call void @bs_dec_rc(ptr %r1384)
  %r1385 = load ptr, ptr %r1311
  call void @bs_dec_rc(ptr %r1385)
  %r1386 = load ptr, ptr %r1307
  call void @bs_dec_rc(ptr %r1386)
  %r1387 = load ptr, ptr %r1256
  call void @bs_dec_rc(ptr %r1387)
  %r1388 = load ptr, ptr %r1206
  call void @bs_dec_rc(ptr %r1388)
  %r1389 = load ptr, ptr %r1204
  call void @bs_dec_rc(ptr %r1389)
  %r1390 = load ptr, ptr %r1201
  call void @bs_dec_rc(ptr %r1390)
  %r1391 = load ptr, ptr %r1195
  call void @bs_dec_rc(ptr %r1391)
  %r1392 = load ptr, ptr %r1192
  call void @bs_dec_rc(ptr %r1392)
  %r1393 = load ptr, ptr %r1149
  call void @bs_dec_rc(ptr %r1393)
  %r1394 = load ptr, ptr %r1145
  call void @bs_dec_rc(ptr %r1394)
  %r1395 = load ptr, ptr %r1142
  call void @bs_dec_rc(ptr %r1395)
  %r1396 = load ptr, ptr %r1139
  call void @bs_dec_rc(ptr %r1396)
  %r1397 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r1397)
  %r1398 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r1398)
  %r1399 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1399)
  %r1400 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1400)
  ret i64 0
if_e_246:
  br label %if_x_247
if_x_247:
  %r1401 = load i64, ptr %r1127
  %r1402 = load ptr, ptr %r332
  %r1403 = call i8 @bs_str_eq(ptr %r1402, ptr @.str_402)
  %r1404 = icmp ne i8 %r1403, 0
  store i64 0, ptr %r1405
  br i1 %r1404, label %if_t_287, label %if_e_288
if_t_287:
  %r1406 = load ptr, ptr %r20
  %r1407 = getelementptr inbounds i8, ptr %r1406, i64 12
  %r1408 = load i32, ptr %r1407
  %r1409 = zext i32 %r1408 to i64
  %r1410 = icmp sgt i64 %r1409, 1
  store i64 0, ptr %r1411
  br i1 %r1410, label %if_t_290, label %if_e_291
if_t_290:
  %r1412 = load ptr, ptr %r20
  %r1413 = getelementptr inbounds i8, ptr %r1412, i64 24
  %r1414 = load ptr, ptr %r1413
  %r1415 = getelementptr inbounds i64, ptr %r1414, i64 1
  %r1416 = load i64, ptr %r1415
  %r1417 = inttoptr i64 %r1416 to ptr
  call void @bs_inc_rc(ptr %r1417)
  %r1418 = ptrtoint ptr %r1417 to i64
  store i64 %r1418, ptr %r1411
  br label %if_x_292
if_e_291:
  %r1419 = ptrtoint ptr @.str_4 to i64
  store i64 %r1419, ptr %r1411
  br label %if_x_292
if_x_292:
  %r1420 = load i64, ptr %r1411
  %r1421 = inttoptr i64 %r1420 to ptr
  store ptr %r1421, ptr %r1422
  call void @bs_inc_rc(ptr %r1421)
  %r1423 = load ptr, ptr %r3
  %r1424 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1423, ptr @.str_403)
  store ptr %r1424, ptr %r1425
  %r1426 = load ptr, ptr %r1425
  %r1427 = call ptr @bs_fs_read_bytes(ptr %r1426)
  %r1428 = getelementptr inbounds i8, ptr %r1427, i64 16
  %r1429 = load i64, ptr %r1428
  %r1430 = icmp eq i64 %r1429, 0
  br i1 %r1430, label %coal_fb_293, label %coal_ok_294
coal_fb_293:
  %r1432 = trunc i64 0 to i32
  %r1433 = call ptr @bs_alloc(i32 2, i32 %r1432, i64 0)
  store ptr %r1433, ptr %r1431
  br label %coal_end_295
coal_ok_294:
  %r1434 = getelementptr inbounds i8, ptr %r1427, i64 24
  %r1435 = load i64, ptr %r1434
  %r1436 = inttoptr i64 %r1435 to ptr
  store ptr %r1436, ptr %r1431
  br label %coal_end_295
coal_end_295:
  %r1437 = load ptr, ptr %r1431
  store ptr %r1437, ptr %r1438
  call void @bs_inc_rc(ptr %r1437)
  %r1439 = load ptr, ptr %r1438
  %r1440 = getelementptr inbounds i8, ptr %r1439, i64 12
  %r1441 = load i32, ptr %r1440
  %r1442 = zext i32 %r1441 to i64
  %r1443 = icmp slt i64 %r1442, 4
  store i64 0, ptr %r1444
  br i1 %r1443, label %if_t_296, label %if_e_297
if_t_296:
  %r1445 = load ptr, ptr %r3
  %r1446 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r1445)
  store ptr %r1446, ptr %r1447
  %r1448 = load ptr, ptr %r1447
  %r1449 = call ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr %r1448)
  store ptr %r1449, ptr %r1438
  %r1450 = load ptr, ptr %r3
  %r1451 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1450, ptr @.str_6)
  %r1452 = call ptr @bs_fs_mkdir(ptr %r1451)
  store ptr %r1452, ptr %r1453
  %r1454 = load ptr, ptr %r1425
  %r1455 = load ptr, ptr %r1438
  %r1456 = call ptr @bs_fs_write_bytes(ptr %r1454, ptr %r1455)
  store ptr %r1456, ptr %r1457
  %r1458 = load ptr, ptr %r1457
  call void @bs_dec_rc(ptr %r1458)
  %r1459 = load ptr, ptr %r1453
  call void @bs_dec_rc(ptr %r1459)
  %r1460 = load ptr, ptr %r1447
  call void @bs_dec_rc(ptr %r1460)
  store i64 0, ptr %r1444
  br label %if_x_298
if_e_297:
  br label %if_x_298
if_x_298:
  %r1461 = load i64, ptr %r1444
  %r1462 = load ptr, ptr %r1438
  %r1463 = load ptr, ptr %r1422
  %r1464 = call ptr @bs_fn_core_bsc_index_bs_search_index_bsc(ptr %r1462, ptr %r1463)
  store ptr %r1464, ptr %r1465
  %r1466 = load ptr, ptr %r1465
  %r1467 = getelementptr inbounds i8, ptr %r1466, i64 12
  %r1468 = load i32, ptr %r1467
  %r1469 = zext i32 %r1468 to i64
  store i64 %r1469, ptr %r1470
  %r1471 = load ptr, ptr %r1438
  %r1472 = getelementptr inbounds i8, ptr %r1471, i64 12
  %r1473 = load i32, ptr %r1472
  %r1474 = zext i32 %r1473 to i64
  store i64 %r1474, ptr %r1475
  %r1476 = load i1, ptr %r4
  store i64 0, ptr %r1477
  br i1 %r1476, label %if_t_299, label %if_e_300
if_t_299:
  %r1478 = load ptr, ptr %r1465
  %r1479 = call ptr @bs_list_join(ptr %r1478, ptr @.str_39)
  %r1480 = call ptr @bs_json_escape(ptr %r1479)
  store ptr %r1480, ptr %r1481
  %r1482 = load i64, ptr %r1470
  %r1483 = call ptr @bs_int_to_str(i64 %r1482)
  %r1484 = call ptr @bs_str_concat(ptr @.str_404, ptr %r1483)
  %r1485 = call ptr @bs_str_concat(ptr %r1484, ptr @.str_405)
  %r1486 = load i64, ptr %r1475
  %r1487 = call ptr @bs_int_to_str(i64 %r1486)
  %r1488 = call ptr @bs_str_concat(ptr %r1485, ptr %r1487)
  %r1489 = call ptr @bs_str_concat(ptr %r1488, ptr @.str_406)
  %r1490 = load ptr, ptr %r1481
  %r1491 = call ptr @bs_str_concat(ptr %r1489, ptr %r1490)
  %r1492 = call ptr @bs_str_concat(ptr %r1491, ptr @.str_217)
  call void @bs_cli_print(ptr %r1492)
  %r1493 = load ptr, ptr %r1481
  call void @bs_dec_rc(ptr %r1493)
  store i64 0, ptr %r1477
  br label %if_x_301
if_e_300:
  %r1494 = load ptr, ptr %r1422
  %r1495 = call ptr @bs_str_concat(ptr @.str_407, ptr %r1494)
  %r1496 = call ptr @bs_str_concat(ptr %r1495, ptr @.str_408)
  %r1497 = load i64, ptr %r1470
  %r1498 = call ptr @bs_int_to_str(i64 %r1497)
  %r1499 = call ptr @bs_str_concat(ptr %r1496, ptr %r1498)
  %r1500 = call ptr @bs_str_concat(ptr %r1499, ptr @.str_409)
  %r1501 = load i64, ptr %r1475
  %r1502 = call ptr @bs_int_to_str(i64 %r1501)
  %r1503 = call ptr @bs_str_concat(ptr %r1500, ptr %r1502)
  %r1504 = call ptr @bs_str_concat(ptr %r1503, ptr @.str_410)
  call void @bs_cli_print(ptr %r1504)
  %r1505 = load ptr, ptr %r1465
  %r1506 = getelementptr inbounds i8, ptr %r1505, i64 12
  %r1507 = load i32, ptr %r1506
  %r1508 = zext i32 %r1507 to i64
  %r1509 = getelementptr inbounds i8, ptr %r1505, i64 24
  %r1510 = load ptr, ptr %r1509
  store i64 0, ptr %r1511
  br label %f_c_302
f_c_302:
  %r1513 = load i64, ptr %r1511
  %r1514 = icmp slt i64 %r1513, %r1508
  br i1 %r1514, label %f_b_303, label %f_e_305
f_b_303:
  %r1515 = getelementptr inbounds i64, ptr %r1510, i64 %r1513
  %r1516 = load i64, ptr %r1515
  %r1517 = inttoptr i64 %r1516 to ptr
  store ptr %r1517, ptr %r1512
  %r1518 = load ptr, ptr %r1512
  %r1519 = call ptr @bs_str_concat(ptr @.str_269, ptr %r1518)
  call void @bs_cli_print(ptr %r1519)
  br label %f_s_304
f_s_304:
  %r1520 = add i64 %r1513, 1
  store i64 %r1520, ptr %r1511
  br label %f_c_302
f_e_305:
  store i64 0, ptr %r1477
  br label %if_x_301
if_x_301:
  %r1521 = load i64, ptr %r1477
  %r1522 = load ptr, ptr %r1465
  call void @bs_dec_rc(ptr %r1522)
  %r1523 = load ptr, ptr %r1438
  call void @bs_dec_rc(ptr %r1523)
  %r1524 = load ptr, ptr %r1425
  call void @bs_dec_rc(ptr %r1524)
  %r1525 = load ptr, ptr %r1422
  call void @bs_dec_rc(ptr %r1525)
  %r1526 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r1526)
  %r1527 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r1527)
  %r1528 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1528)
  %r1529 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1529)
  ret i64 0
if_e_288:
  br label %if_x_289
if_x_289:
  %r1530 = load i64, ptr %r1405
  %r1531 = load ptr, ptr %r332
  %r1532 = call i8 @bs_str_eq(ptr %r1531, ptr @.str_411)
  %r1533 = icmp ne i8 %r1532, 0
  store i64 0, ptr %r1534
  br i1 %r1533, label %if_t_306, label %if_e_307
if_t_306:
  %r1535 = load ptr, ptr %r3
  %r1536 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1535, ptr @.str_55)
  %r1537 = call ptr @bs_fs_read(ptr %r1536)
  %r1538 = getelementptr inbounds i8, ptr %r1537, i64 16
  %r1539 = load i64, ptr %r1538
  %r1540 = icmp eq i64 %r1539, 0
  br i1 %r1540, label %coal_fb_309, label %coal_ok_310
coal_fb_309:
  store ptr @.str_4, ptr %r1541
  br label %coal_end_311
coal_ok_310:
  %r1542 = getelementptr inbounds i8, ptr %r1537, i64 24
  %r1543 = load i64, ptr %r1542
  %r1544 = inttoptr i64 %r1543 to ptr
  store ptr %r1544, ptr %r1541
  br label %coal_end_311
coal_end_311:
  %r1545 = load ptr, ptr %r1541
  store ptr %r1545, ptr %r1546
  call void @bs_inc_rc(ptr %r1545)
  %r1547 = load ptr, ptr %r1546
  %r1548 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1547)
  store ptr %r1548, ptr %r1549
  %r1550 = load ptr, ptr %r20
  %r1551 = getelementptr inbounds i8, ptr %r1550, i64 12
  %r1552 = load i32, ptr %r1551
  %r1553 = zext i32 %r1552 to i64
  %r1554 = icmp sgt i64 %r1553, 1
  store i64 0, ptr %r1555
  br i1 %r1554, label %if_t_312, label %if_e_313
if_t_312:
  %r1556 = load ptr, ptr %r20
  %r1557 = getelementptr inbounds i8, ptr %r1556, i64 24
  %r1558 = load ptr, ptr %r1557
  %r1559 = getelementptr inbounds i64, ptr %r1558, i64 1
  %r1560 = load i64, ptr %r1559
  %r1561 = inttoptr i64 %r1560 to ptr
  call void @bs_inc_rc(ptr %r1561)
  %r1562 = ptrtoint ptr %r1561 to i64
  store i64 %r1562, ptr %r1555
  br label %if_x_314
if_e_313:
  %r1563 = load ptr, ptr %r3
  %r1564 = load ptr, ptr %r1549
  %r1565 = getelementptr inbounds i8, ptr %r1564, i64 16
  %r1566 = load ptr, ptr %r1565
  %r1567 = call ptr @bs_str_concat(ptr @.str_212, ptr %r1566)
  %r1568 = call ptr @bs_str_concat(ptr %r1567, ptr @.str_412)
  %r1569 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1563, ptr %r1568)
  %r1570 = ptrtoint ptr %r1569 to i64
  store i64 %r1570, ptr %r1555
  br label %if_x_314
if_x_314:
  %r1571 = load i64, ptr %r1555
  %r1572 = inttoptr i64 %r1571 to ptr
  store ptr %r1572, ptr %r1573
  call void @bs_inc_rc(ptr %r1572)
  %r1574 = load ptr, ptr %r3
  %r1575 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r1574)
  store ptr %r1575, ptr %r1576
  %r1577 = load ptr, ptr %r1546
  %r1578 = call i8 @bs_str_eq(ptr %r1577, ptr @.str_4)
  %r1579 = icmp ne i8 %r1578, 0
  %r1580 = xor i1 %r1579, true
  store i64 0, ptr %r1581
  br i1 %r1580, label %if_t_315, label %if_e_316
if_t_315:
  %r1582 = load ptr, ptr %r1576
  %r1583 = load ptr, ptr %r1546
  call void @bs_inc_rc(ptr %r1583)
  %r1584 = ptrtoint ptr %r1583 to i64
  %r1585 = call ptr @bs_map_set_mut(ptr %r1582, ptr @.str_55, i64 %r1584)
  store ptr %r1585, ptr %r1576
  store i64 0, ptr %r1581
  br label %if_x_317
if_e_316:
  br label %if_x_317
if_x_317:
  %r1586 = load i64, ptr %r1581
  store i64 0, ptr %r1587
  %r1588 = load ptr, ptr %r1576
  %r1589 = call ptr @bs_map_keys(ptr %r1588)
  %r1590 = getelementptr inbounds i8, ptr %r1589, i64 12
  %r1591 = load i32, ptr %r1590
  %r1592 = zext i32 %r1591 to i64
  %r1593 = getelementptr inbounds i8, ptr %r1589, i64 24
  %r1594 = load ptr, ptr %r1593
  store i64 0, ptr %r1595
  br label %f_c_318
f_c_318:
  %r1597 = load i64, ptr %r1595
  %r1598 = icmp slt i64 %r1597, %r1592
  br i1 %r1598, label %f_b_319, label %f_e_321
f_b_319:
  %r1599 = getelementptr inbounds i64, ptr %r1594, i64 %r1597
  %r1600 = load i64, ptr %r1599
  %r1601 = inttoptr i64 %r1600 to ptr
  store ptr %r1601, ptr %r1596
  %r1602 = load ptr, ptr %r1576
  %r1603 = load ptr, ptr %r1596
  %r1604 = call ptr @bs_map_get(ptr %r1602, ptr %r1603)
  %r1605 = getelementptr inbounds i8, ptr %r1604, i64 16
  %r1606 = load i64, ptr %r1605
  %r1607 = icmp eq i64 %r1606, 0
  br i1 %r1607, label %coal_fb_322, label %coal_ok_323
coal_fb_322:
  store ptr @.str_4, ptr %r1608
  br label %coal_end_324
coal_ok_323:
  %r1609 = getelementptr inbounds i8, ptr %r1604, i64 24
  %r1610 = load i64, ptr %r1609
  %r1611 = inttoptr i64 %r1610 to ptr
  store ptr %r1611, ptr %r1608
  br label %coal_end_324
coal_end_324:
  %r1612 = load ptr, ptr %r1608
  store ptr %r1612, ptr %r1613
  call void @bs_inc_rc(ptr %r1612)
  %r1614 = load i64, ptr %r1587
  %r1615 = load ptr, ptr %r1613
  %r1616 = getelementptr inbounds i8, ptr %r1615, i64 12
  %r1617 = load i32, ptr %r1616
  %r1618 = zext i32 %r1617 to i64
  %r1619 = add i64 %r1614, %r1618
  store i64 %r1619, ptr %r1587
  %r1620 = load ptr, ptr %r1613
  call void @bs_dec_rc(ptr %r1620)
  br label %f_s_320
f_s_320:
  %r1621 = add i64 %r1597, 1
  store i64 %r1621, ptr %r1595
  br label %f_c_318
f_e_321:
  %r1622 = load ptr, ptr %r1576
  %r1623 = call ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr %r1622)
  store ptr %r1623, ptr %r1624
  %r1625 = load ptr, ptr %r3
  %r1626 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1625, ptr @.str_7)
  %r1627 = call ptr @bs_fs_mkdir(ptr %r1626)
  store ptr %r1627, ptr %r1628
  %r1629 = load ptr, ptr %r1573
  %r1630 = load ptr, ptr %r1624
  %r1631 = call ptr @bs_fs_write_bytes(ptr %r1629, ptr %r1630)
  store ptr %r1631, ptr %r1632
  %r1633 = load ptr, ptr %r1624
  %r1634 = getelementptr inbounds i8, ptr %r1633, i64 12
  %r1635 = load i32, ptr %r1634
  %r1636 = zext i32 %r1635 to i64
  store i64 %r1636, ptr %r1637
  %r1638 = load ptr, ptr %r1576
  %r1639 = call i64 @bs_map_len(ptr %r1638)
  store i64 %r1639, ptr %r1640
  %r1641 = load i64, ptr %r1587
  %r1642 = icmp sgt i64 %r1641, 0
  store i64 0, ptr %r1643
  br i1 %r1642, label %if_t_325, label %if_e_326
if_t_325:
  %r1644 = load i64, ptr %r1637
  %r1645 = mul i64 %r1644, 100
  %r1646 = load i64, ptr %r1587
  %r1647 = sdiv i64 %r1645, %r1646
  store i64 %r1647, ptr %r1643
  br label %if_x_327
if_e_326:
  store i64 100, ptr %r1643
  br label %if_x_327
if_x_327:
  %r1648 = load i64, ptr %r1643
  store i64 %r1648, ptr %r1649
  %r1650 = load i64, ptr %r1640
  %r1651 = call ptr @bs_int_to_str(i64 %r1650)
  %r1652 = call ptr @bs_str_concat(ptr @.str_413, ptr %r1651)
  %r1653 = call ptr @bs_str_concat(ptr %r1652, ptr @.str_414)
  %r1654 = load ptr, ptr %r1573
  %r1655 = call ptr @bs_str_concat(ptr %r1653, ptr %r1654)
  %r1656 = call ptr @bs_str_concat(ptr %r1655, ptr @.str_178)
  %r1657 = load i64, ptr %r1587
  %r1658 = call ptr @bs_int_to_str(i64 %r1657)
  %r1659 = call ptr @bs_str_concat(ptr %r1656, ptr %r1658)
  %r1660 = call ptr @bs_str_concat(ptr %r1659, ptr @.str_415)
  %r1661 = load i64, ptr %r1637
  %r1662 = call ptr @bs_int_to_str(i64 %r1661)
  %r1663 = call ptr @bs_str_concat(ptr %r1660, ptr %r1662)
  %r1664 = call ptr @bs_str_concat(ptr %r1663, ptr @.str_416)
  %r1665 = load i64, ptr %r1649
  %r1666 = call ptr @bs_int_to_str(i64 %r1665)
  %r1667 = call ptr @bs_str_concat(ptr %r1664, ptr %r1666)
  %r1668 = call ptr @bs_str_concat(ptr %r1667, ptr @.str_417)
  call void @bs_cli_print(ptr %r1668)
  %r1669 = load ptr, ptr %r1632
  call void @bs_dec_rc(ptr %r1669)
  %r1670 = load ptr, ptr %r1628
  call void @bs_dec_rc(ptr %r1670)
  %r1671 = load ptr, ptr %r1624
  call void @bs_dec_rc(ptr %r1671)
  %r1672 = load ptr, ptr %r1576
  call void @bs_dec_rc(ptr %r1672)
  %r1673 = load ptr, ptr %r1573
  call void @bs_dec_rc(ptr %r1673)
  %r1674 = load ptr, ptr %r1549
  call void @bs_dec_rc(ptr %r1674)
  %r1675 = load ptr, ptr %r1546
  call void @bs_dec_rc(ptr %r1675)
  %r1676 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r1676)
  %r1677 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r1677)
  %r1678 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1678)
  %r1679 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1679)
  ret i64 0
if_e_307:
  br label %if_x_308
if_x_308:
  %r1680 = load i64, ptr %r1534
  %r1681 = load ptr, ptr %r332
  %r1682 = call i8 @bs_str_eq(ptr %r1681, ptr @.str_418)
  %r1683 = icmp ne i8 %r1682, 0
  store i64 0, ptr %r1684
  br i1 %r1683, label %if_t_328, label %if_e_329
if_t_328:
  %r1685 = load ptr, ptr %r20
  %r1686 = getelementptr inbounds i8, ptr %r1685, i64 12
  %r1687 = load i32, ptr %r1686
  %r1688 = zext i32 %r1687 to i64
  %r1689 = icmp sgt i64 %r1688, 1
  store i64 0, ptr %r1690
  br i1 %r1689, label %if_t_331, label %if_e_332
if_t_331:
  %r1691 = load ptr, ptr %r20
  %r1692 = getelementptr inbounds i8, ptr %r1691, i64 24
  %r1693 = load ptr, ptr %r1692
  %r1694 = getelementptr inbounds i64, ptr %r1693, i64 1
  %r1695 = load i64, ptr %r1694
  %r1696 = inttoptr i64 %r1695 to ptr
  call void @bs_inc_rc(ptr %r1696)
  %r1697 = ptrtoint ptr %r1696 to i64
  store i64 %r1697, ptr %r1690
  br label %if_x_333
if_e_332:
  %r1698 = ptrtoint ptr @.str_4 to i64
  store i64 %r1698, ptr %r1690
  br label %if_x_333
if_x_333:
  %r1699 = load i64, ptr %r1690
  %r1700 = inttoptr i64 %r1699 to ptr
  store ptr %r1700, ptr %r1701
  call void @bs_inc_rc(ptr %r1700)
  %r1702 = load ptr, ptr %r20
  %r1703 = getelementptr inbounds i8, ptr %r1702, i64 12
  %r1704 = load i32, ptr %r1703
  %r1705 = zext i32 %r1704 to i64
  %r1706 = icmp sgt i64 %r1705, 2
  store i64 0, ptr %r1707
  br i1 %r1706, label %if_t_334, label %if_e_335
if_t_334:
  %r1708 = load ptr, ptr %r20
  %r1709 = getelementptr inbounds i8, ptr %r1708, i64 24
  %r1710 = load ptr, ptr %r1709
  %r1711 = getelementptr inbounds i64, ptr %r1710, i64 2
  %r1712 = load i64, ptr %r1711
  %r1713 = inttoptr i64 %r1712 to ptr
  call void @bs_inc_rc(ptr %r1713)
  %r1714 = ptrtoint ptr %r1713 to i64
  store i64 %r1714, ptr %r1707
  br label %if_x_336
if_e_335:
  %r1715 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r1715)
  %r1716 = ptrtoint ptr %r1715 to i64
  store i64 %r1716, ptr %r1707
  br label %if_x_336
if_x_336:
  %r1717 = load i64, ptr %r1707
  %r1718 = inttoptr i64 %r1717 to ptr
  store ptr %r1718, ptr %r1719
  call void @bs_inc_rc(ptr %r1718)
  %r1720 = load ptr, ptr %r1701
  %r1721 = call ptr @bs_fs_read_bytes(ptr %r1720)
  %r1722 = getelementptr inbounds i8, ptr %r1721, i64 16
  %r1723 = load i64, ptr %r1722
  %r1724 = icmp eq i64 %r1723, 0
  br i1 %r1724, label %coal_fb_337, label %coal_ok_338
coal_fb_337:
  %r1726 = trunc i64 0 to i32
  %r1727 = call ptr @bs_alloc(i32 2, i32 %r1726, i64 0)
  store ptr %r1727, ptr %r1725
  br label %coal_end_339
coal_ok_338:
  %r1728 = getelementptr inbounds i8, ptr %r1721, i64 24
  %r1729 = load i64, ptr %r1728
  %r1730 = inttoptr i64 %r1729 to ptr
  store ptr %r1730, ptr %r1725
  br label %coal_end_339
coal_end_339:
  %r1731 = load ptr, ptr %r1725
  store ptr %r1731, ptr %r1732
  call void @bs_inc_rc(ptr %r1731)
  %r1733 = load ptr, ptr %r1732
  %r1734 = call ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr %r1733)
  store ptr %r1734, ptr %r1735
  %r1736 = load ptr, ptr %r1735
  %r1737 = call ptr @bs_map_keys(ptr %r1736)
  store ptr %r1737, ptr %r1738
  %r1739 = load ptr, ptr %r1738
  %r1740 = getelementptr inbounds i8, ptr %r1739, i64 12
  %r1741 = load i32, ptr %r1740
  %r1742 = zext i32 %r1741 to i64
  %r1743 = getelementptr inbounds i8, ptr %r1739, i64 24
  %r1744 = load ptr, ptr %r1743
  store i64 0, ptr %r1745
  br label %f_c_340
f_c_340:
  %r1747 = load i64, ptr %r1745
  %r1748 = icmp slt i64 %r1747, %r1742
  br i1 %r1748, label %f_b_341, label %f_e_343
f_b_341:
  %r1749 = getelementptr inbounds i64, ptr %r1744, i64 %r1747
  %r1750 = load i64, ptr %r1749
  %r1751 = inttoptr i64 %r1750 to ptr
  store ptr %r1751, ptr %r1746
  %r1752 = load ptr, ptr %r1735
  %r1753 = load ptr, ptr %r1746
  %r1754 = call ptr @bs_map_get(ptr %r1752, ptr %r1753)
  %r1755 = getelementptr inbounds i8, ptr %r1754, i64 16
  %r1756 = load i64, ptr %r1755
  %r1757 = icmp eq i64 %r1756, 0
  br i1 %r1757, label %coal_fb_344, label %coal_ok_345
coal_fb_344:
  store ptr @.str_4, ptr %r1758
  br label %coal_end_346
coal_ok_345:
  %r1759 = getelementptr inbounds i8, ptr %r1754, i64 24
  %r1760 = load i64, ptr %r1759
  %r1761 = inttoptr i64 %r1760 to ptr
  store ptr %r1761, ptr %r1758
  br label %coal_end_346
coal_end_346:
  %r1762 = load ptr, ptr %r1758
  store ptr %r1762, ptr %r1763
  call void @bs_inc_rc(ptr %r1762)
  %r1764 = load ptr, ptr %r1719
  %r1765 = load ptr, ptr %r1746
  %r1766 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1764, ptr %r1765)
  %r1767 = load ptr, ptr %r1763
  %r1768 = call ptr @bs_fs_write(ptr %r1766, ptr %r1767)
  store ptr %r1768, ptr %r1769
  %r1770 = load ptr, ptr %r1769
  call void @bs_dec_rc(ptr %r1770)
  %r1771 = load ptr, ptr %r1763
  call void @bs_dec_rc(ptr %r1771)
  br label %f_s_342
f_s_342:
  %r1772 = add i64 %r1747, 1
  store i64 %r1772, ptr %r1745
  br label %f_c_340
f_e_343:
  %r1773 = load ptr, ptr %r1738
  %r1774 = getelementptr inbounds i8, ptr %r1773, i64 12
  %r1775 = load i32, ptr %r1774
  %r1776 = zext i32 %r1775 to i64
  store i64 %r1776, ptr %r1777
  %r1778 = load i64, ptr %r1777
  %r1779 = call ptr @bs_int_to_str(i64 %r1778)
  %r1780 = call ptr @bs_str_concat(ptr @.str_419, ptr %r1779)
  %r1781 = call ptr @bs_str_concat(ptr %r1780, ptr @.str_420)
  %r1782 = load ptr, ptr %r1701
  %r1783 = call ptr @bs_str_concat(ptr %r1781, ptr %r1782)
  %r1784 = call ptr @bs_str_concat(ptr %r1783, ptr @.str_270)
  %r1785 = load ptr, ptr %r1719
  %r1786 = call ptr @bs_str_concat(ptr %r1784, ptr %r1785)
  call void @bs_cli_print(ptr %r1786)
  %r1787 = load ptr, ptr %r1738
  call void @bs_dec_rc(ptr %r1787)
  %r1788 = load ptr, ptr %r1735
  call void @bs_dec_rc(ptr %r1788)
  %r1789 = load ptr, ptr %r1732
  call void @bs_dec_rc(ptr %r1789)
  %r1790 = load ptr, ptr %r1719
  call void @bs_dec_rc(ptr %r1790)
  %r1791 = load ptr, ptr %r1701
  call void @bs_dec_rc(ptr %r1791)
  %r1792 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r1792)
  %r1793 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r1793)
  %r1794 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1794)
  %r1795 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1795)
  ret i64 0
if_e_329:
  br label %if_x_330
if_x_330:
  %r1796 = load i64, ptr %r1684
  %r1797 = load ptr, ptr %r332
  %r1798 = call i8 @bs_str_eq(ptr %r1797, ptr @.str_421)
  %r1799 = icmp ne i8 %r1798, 0
  store i64 0, ptr %r1800
  br i1 %r1799, label %if_t_347, label %if_e_348
if_t_347:
  %r1801 = load ptr, ptr %r20
  %r1802 = getelementptr inbounds i8, ptr %r1801, i64 12
  %r1803 = load i32, ptr %r1802
  %r1804 = zext i32 %r1803 to i64
  %r1805 = icmp sgt i64 %r1804, 1
  store i64 0, ptr %r1806
  br i1 %r1805, label %if_t_350, label %if_e_351
if_t_350:
  %r1807 = load ptr, ptr %r20
  %r1808 = getelementptr inbounds i8, ptr %r1807, i64 24
  %r1809 = load ptr, ptr %r1808
  %r1810 = getelementptr inbounds i64, ptr %r1809, i64 1
  %r1811 = load i64, ptr %r1810
  %r1812 = inttoptr i64 %r1811 to ptr
  call void @bs_inc_rc(ptr %r1812)
  %r1813 = ptrtoint ptr %r1812 to i64
  store i64 %r1813, ptr %r1806
  br label %if_x_352
if_e_351:
  %r1814 = ptrtoint ptr @.str_4 to i64
  store i64 %r1814, ptr %r1806
  br label %if_x_352
if_x_352:
  %r1815 = load i64, ptr %r1806
  %r1816 = inttoptr i64 %r1815 to ptr
  store ptr %r1816, ptr %r1817
  call void @bs_inc_rc(ptr %r1816)
  %r1818 = load ptr, ptr %r20
  %r1819 = getelementptr inbounds i8, ptr %r1818, i64 12
  %r1820 = load i32, ptr %r1819
  %r1821 = zext i32 %r1820 to i64
  %r1822 = icmp sgt i64 %r1821, 2
  store i64 0, ptr %r1823
  br i1 %r1822, label %if_t_353, label %if_e_354
if_t_353:
  %r1824 = load ptr, ptr %r20
  %r1825 = getelementptr inbounds i8, ptr %r1824, i64 24
  %r1826 = load ptr, ptr %r1825
  %r1827 = getelementptr inbounds i64, ptr %r1826, i64 2
  %r1828 = load i64, ptr %r1827
  %r1829 = inttoptr i64 %r1828 to ptr
  call void @bs_inc_rc(ptr %r1829)
  %r1830 = ptrtoint ptr %r1829 to i64
  store i64 %r1830, ptr %r1823
  br label %if_x_355
if_e_354:
  %r1831 = load ptr, ptr %r3
  %r1832 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1831, ptr @.str_422)
  %r1833 = ptrtoint ptr %r1832 to i64
  store i64 %r1833, ptr %r1823
  br label %if_x_355
if_x_355:
  %r1834 = load i64, ptr %r1823
  %r1835 = inttoptr i64 %r1834 to ptr
  store ptr %r1835, ptr %r1836
  call void @bs_inc_rc(ptr %r1835)
  %r1837 = load ptr, ptr %r20
  %r1838 = getelementptr inbounds i8, ptr %r1837, i64 12
  %r1839 = load i32, ptr %r1838
  %r1840 = zext i32 %r1839 to i64
  %r1841 = icmp sgt i64 %r1840, 3
  store i64 0, ptr %r1842
  br i1 %r1841, label %if_t_356, label %if_e_357
if_t_356:
  %r1843 = load ptr, ptr %r20
  %r1844 = getelementptr inbounds i8, ptr %r1843, i64 24
  %r1845 = load ptr, ptr %r1844
  %r1846 = getelementptr inbounds i64, ptr %r1845, i64 3
  %r1847 = load i64, ptr %r1846
  %r1848 = inttoptr i64 %r1847 to ptr
  call void @bs_inc_rc(ptr %r1848)
  %r1849 = ptrtoint ptr %r1848 to i64
  store i64 %r1849, ptr %r1842
  br label %if_x_358
if_e_357:
  %r1850 = ptrtoint ptr @.str_423 to i64
  store i64 %r1850, ptr %r1842
  br label %if_x_358
if_x_358:
  %r1851 = load i64, ptr %r1842
  %r1852 = inttoptr i64 %r1851 to ptr
  store ptr %r1852, ptr %r1853
  call void @bs_inc_rc(ptr %r1852)
  %r1854 = load ptr, ptr %r1817
  %r1855 = call ptr @bs_fs_read_bytes(ptr %r1854)
  %r1856 = getelementptr inbounds i8, ptr %r1855, i64 16
  %r1857 = load i64, ptr %r1856
  %r1858 = icmp eq i64 %r1857, 0
  br i1 %r1858, label %coal_fb_359, label %coal_ok_360
coal_fb_359:
  %r1860 = trunc i64 0 to i32
  %r1861 = call ptr @bs_alloc(i32 2, i32 %r1860, i64 0)
  store ptr %r1861, ptr %r1859
  br label %coal_end_361
coal_ok_360:
  %r1862 = getelementptr inbounds i8, ptr %r1855, i64 24
  %r1863 = load i64, ptr %r1862
  %r1864 = inttoptr i64 %r1863 to ptr
  store ptr %r1864, ptr %r1859
  br label %coal_end_361
coal_end_361:
  %r1865 = load ptr, ptr %r1859
  store ptr %r1865, ptr %r1866
  call void @bs_inc_rc(ptr %r1865)
  %r1867 = load ptr, ptr %r1866
  %r1868 = getelementptr inbounds i8, ptr %r1867, i64 12
  %r1869 = load i32, ptr %r1868
  %r1870 = zext i32 %r1869 to i64
  %r1871 = icmp eq i64 %r1870, 0
  store i64 0, ptr %r1872
  br i1 %r1871, label %if_t_362, label %if_e_363
if_t_362:
  %r1873 = load ptr, ptr %r1817
  %r1874 = call ptr @bs_str_concat(ptr @.str_424, ptr %r1873)
  %r1875 = call ptr @bs_str_concat(ptr %r1874, ptr @.str_54)
  call void @bs_cli_print(ptr %r1875)
  %r1876 = load ptr, ptr %r1866
  call void @bs_dec_rc(ptr %r1876)
  %r1877 = load ptr, ptr %r1853
  call void @bs_dec_rc(ptr %r1877)
  %r1878 = load ptr, ptr %r1836
  call void @bs_dec_rc(ptr %r1878)
  %r1879 = load ptr, ptr %r1817
  call void @bs_dec_rc(ptr %r1879)
  %r1880 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r1880)
  %r1881 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r1881)
  %r1882 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1882)
  %r1883 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1883)
  ret i64 1
if_e_363:
  br label %if_x_364
if_x_364:
  %r1884 = load i64, ptr %r1872
  %r1885 = load ptr, ptr %r1853
  %r1886 = load ptr, ptr %r1817
  %r1887 = load ptr, ptr %r1866
  %r1888 = call ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr %r1885, ptr %r1886, ptr %r1887)
  store ptr %r1888, ptr %r1889
  %r1890 = load ptr, ptr %r1836
  %r1891 = load ptr, ptr %r1889
  %r1892 = call ptr @bs_fs_write(ptr %r1890, ptr %r1891)
  store ptr %r1892, ptr %r1893
  %r1894 = load ptr, ptr %r1866
  %r1895 = getelementptr inbounds i8, ptr %r1894, i64 12
  %r1896 = load i32, ptr %r1895
  %r1897 = zext i32 %r1896 to i64
  store i64 %r1897, ptr %r1898
  %r1899 = load ptr, ptr %r1817
  %r1900 = call ptr @bs_str_concat(ptr @.str_425, ptr %r1899)
  %r1901 = call ptr @bs_str_concat(ptr %r1900, ptr @.str_178)
  %r1902 = load i64, ptr %r1898
  %r1903 = call ptr @bs_int_to_str(i64 %r1902)
  %r1904 = call ptr @bs_str_concat(ptr %r1901, ptr %r1903)
  %r1905 = call ptr @bs_str_concat(ptr %r1904, ptr @.str_426)
  %r1906 = load ptr, ptr %r1836
  %r1907 = call ptr @bs_str_concat(ptr %r1905, ptr %r1906)
  %r1908 = call ptr @bs_str_concat(ptr %r1907, ptr @.str_427)
  %r1909 = load ptr, ptr %r1853
  %r1910 = call ptr @bs_str_concat(ptr %r1908, ptr %r1909)
  %r1911 = call ptr @bs_str_concat(ptr %r1910, ptr @.str_428)
  call void @bs_cli_print(ptr %r1911)
  %r1912 = load ptr, ptr %r1893
  call void @bs_dec_rc(ptr %r1912)
  %r1913 = load ptr, ptr %r1889
  call void @bs_dec_rc(ptr %r1913)
  %r1914 = load ptr, ptr %r1866
  call void @bs_dec_rc(ptr %r1914)
  %r1915 = load ptr, ptr %r1853
  call void @bs_dec_rc(ptr %r1915)
  %r1916 = load ptr, ptr %r1836
  call void @bs_dec_rc(ptr %r1916)
  %r1917 = load ptr, ptr %r1817
  call void @bs_dec_rc(ptr %r1917)
  %r1918 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r1918)
  %r1919 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r1919)
  %r1920 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1920)
  %r1921 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1921)
  ret i64 0
if_e_348:
  br label %if_x_349
if_x_349:
  %r1922 = load i64, ptr %r1800
  %r1923 = load ptr, ptr %r332
  %r1924 = call i8 @bs_str_eq(ptr %r1923, ptr @.str_429)
  %r1925 = icmp ne i8 %r1924, 0
  store i64 0, ptr %r1926
  br i1 %r1925, label %if_t_365, label %if_e_366
if_t_365:
  %r1927 = load ptr, ptr %r20
  %r1928 = getelementptr inbounds i8, ptr %r1927, i64 12
  %r1929 = load i32, ptr %r1928
  %r1930 = zext i32 %r1929 to i64
  %r1931 = icmp sgt i64 %r1930, 1
  store i64 0, ptr %r1932
  br i1 %r1931, label %if_t_368, label %if_e_369
if_t_368:
  %r1933 = load ptr, ptr %r20
  %r1934 = getelementptr inbounds i8, ptr %r1933, i64 24
  %r1935 = load ptr, ptr %r1934
  %r1936 = getelementptr inbounds i64, ptr %r1935, i64 1
  %r1937 = load i64, ptr %r1936
  %r1938 = inttoptr i64 %r1937 to ptr
  call void @bs_inc_rc(ptr %r1938)
  %r1939 = ptrtoint ptr %r1938 to i64
  store i64 %r1939, ptr %r1932
  br label %if_x_370
if_e_369:
  %r1940 = ptrtoint ptr @.str_4 to i64
  store i64 %r1940, ptr %r1932
  br label %if_x_370
if_x_370:
  %r1941 = load i64, ptr %r1932
  %r1942 = inttoptr i64 %r1941 to ptr
  store ptr %r1942, ptr %r1943
  call void @bs_inc_rc(ptr %r1942)
  %r1944 = load ptr, ptr %r3
  %r1945 = load ptr, ptr %r1943
  %r1946 = load i1, ptr %r4
  %r1947 = load i1, ptr %r9
  %r1948 = call i64 @bs_fn_boundaries_main_bs_run_native_tests(ptr %r1944, ptr %r1945, i1 %r1946, i1 %r1947)
  %r1949 = load ptr, ptr %r1943
  call void @bs_dec_rc(ptr %r1949)
  %r1950 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r1950)
  %r1951 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r1951)
  %r1952 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1952)
  %r1953 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1953)
  ret i64 %r1948
if_e_366:
  br label %if_x_367
if_x_367:
  %r1954 = load i64, ptr %r1926
  %r1955 = load ptr, ptr %r332
  %r1956 = call i8 @bs_str_eq(ptr %r1955, ptr @.str_430)
  %r1957 = icmp ne i8 %r1956, 0
  store i64 0, ptr %r1958
  br i1 %r1957, label %if_t_371, label %if_e_372
if_t_371:
  %r1959 = load ptr, ptr %r3
  %r1960 = call i64 @bs_fn_boundaries_main_bs_cmd_lsp(ptr %r1959)
  %r1961 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r1961)
  %r1962 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r1962)
  %r1963 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1963)
  %r1964 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1964)
  ret i64 %r1960
if_e_372:
  br label %if_x_373
if_x_373:
  %r1965 = load i64, ptr %r1958
  %r1966 = load ptr, ptr %r332
  %r1967 = call i8 @bs_str_eq(ptr %r1966, ptr @.str_431)
  %r1968 = icmp ne i8 %r1967, 0
  store i64 0, ptr %r1969
  br i1 %r1968, label %if_t_374, label %if_e_375
if_t_374:
  %r1970 = load ptr, ptr %r3
  %r1971 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1970, ptr @.str_55)
  %r1972 = call ptr @bs_fs_read(ptr %r1971)
  %r1973 = getelementptr inbounds i8, ptr %r1972, i64 16
  %r1974 = load i64, ptr %r1973
  %r1975 = icmp eq i64 %r1974, 0
  br i1 %r1975, label %coal_fb_377, label %coal_ok_378
coal_fb_377:
  store ptr @.str_4, ptr %r1976
  br label %coal_end_379
coal_ok_378:
  %r1977 = getelementptr inbounds i8, ptr %r1972, i64 24
  %r1978 = load i64, ptr %r1977
  %r1979 = inttoptr i64 %r1978 to ptr
  store ptr %r1979, ptr %r1976
  br label %coal_end_379
coal_end_379:
  %r1980 = load ptr, ptr %r1976
  store ptr %r1980, ptr %r1981
  call void @bs_inc_rc(ptr %r1980)
  %r1982 = load ptr, ptr %r1981
  %r1983 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1982)
  store ptr %r1983, ptr %r1984
  %r1986 = load ptr, ptr %r16
  %r1987 = call i8 @bs_str_eq(ptr %r1986, ptr @.str_432)
  %r1988 = icmp ne i8 %r1987, 0
  store i1 %r1988, ptr %r1985
  br i1 %r1988, label %sc_end_381, label %sc_rhs_380
sc_rhs_380:
  %r1989 = load ptr, ptr %r16
  %r1990 = call i8 @bs_str_eq(ptr %r1989, ptr @.str_433)
  %r1991 = icmp ne i8 %r1990, 0
  store i1 %r1991, ptr %r1985
  br label %sc_end_381
sc_end_381:
  %r1992 = load i1, ptr %r1985
  store i64 0, ptr %r1993
  br i1 %r1992, label %if_t_382, label %if_e_383
if_t_382:
  %r1994 = load ptr, ptr %r15
  %r1995 = call i8 @bs_str_eq(ptr %r1994, ptr @.str_4)
  %r1996 = icmp ne i8 %r1995, 0
  %r1997 = xor i1 %r1996, true
  store i64 0, ptr %r1998
  br i1 %r1997, label %if_t_385, label %if_e_386
if_t_385:
  %r1999 = load ptr, ptr %r15
  call void @bs_inc_rc(ptr %r1999)
  %r2000 = ptrtoint ptr %r1999 to i64
  store i64 %r2000, ptr %r1998
  br label %if_x_387
if_e_386:
  %r2001 = load ptr, ptr %r20
  %r2002 = getelementptr inbounds i8, ptr %r2001, i64 12
  %r2003 = load i32, ptr %r2002
  %r2004 = zext i32 %r2003 to i64
  %r2005 = icmp sgt i64 %r2004, 1
  store i64 0, ptr %r2006
  br i1 %r2005, label %if_t_388, label %if_e_389
if_t_388:
  %r2007 = load ptr, ptr %r20
  %r2008 = getelementptr inbounds i8, ptr %r2007, i64 24
  %r2009 = load ptr, ptr %r2008
  %r2010 = getelementptr inbounds i64, ptr %r2009, i64 1
  %r2011 = load i64, ptr %r2010
  %r2012 = inttoptr i64 %r2011 to ptr
  call void @bs_inc_rc(ptr %r2012)
  %r2013 = ptrtoint ptr %r2012 to i64
  store i64 %r2013, ptr %r2006
  br label %if_x_390
if_e_389:
  %r2014 = load ptr, ptr %r3
  %r2015 = load ptr, ptr %r1984
  %r2016 = getelementptr inbounds i8, ptr %r2015, i64 16
  %r2017 = load ptr, ptr %r2016
  %r2018 = call ptr @bs_str_concat(ptr @.str_212, ptr %r2017)
  %r2019 = call ptr @bs_str_concat(ptr %r2018, ptr @.str_434)
  %r2020 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2014, ptr %r2019)
  %r2021 = ptrtoint ptr %r2020 to i64
  store i64 %r2021, ptr %r2006
  br label %if_x_390
if_x_390:
  %r2022 = load i64, ptr %r2006
  %r2023 = inttoptr i64 %r2022 to ptr
  call void @bs_inc_rc(ptr %r2023)
  %r2024 = ptrtoint ptr %r2023 to i64
  store i64 %r2024, ptr %r1998
  br label %if_x_387
if_x_387:
  %r2025 = load i64, ptr %r1998
  %r2026 = inttoptr i64 %r2025 to ptr
  store ptr %r2026, ptr %r2027
  call void @bs_inc_rc(ptr %r2026)
  %r2028 = load ptr, ptr %r3
  %r2029 = load ptr, ptr %r2027
  %r2030 = load i1, ptr %r5
  %r2031 = load i1, ptr %r4
  %r2032 = call i64 @bs_fn_boundaries_main_bs_build_project_wasm(ptr %r2028, ptr %r2029, i1 %r2030, i1 %r2031)
  %r2033 = load ptr, ptr %r2027
  call void @bs_dec_rc(ptr %r2033)
  %r2034 = load ptr, ptr %r1984
  call void @bs_dec_rc(ptr %r2034)
  %r2035 = load ptr, ptr %r1981
  call void @bs_dec_rc(ptr %r2035)
  %r2036 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r2036)
  %r2037 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r2037)
  %r2038 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r2038)
  %r2039 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r2039)
  ret i64 %r2032
if_e_383:
  br label %if_x_384
if_x_384:
  %r2040 = load i64, ptr %r1993
  %r2041 = load i1, ptr %r6
  store i64 0, ptr %r2042
  br i1 %r2041, label %if_t_391, label %if_e_392
if_t_391:
  %r2043 = ptrtoint ptr @.str_172 to i64
  store i64 %r2043, ptr %r2042
  br label %if_x_393
if_e_392:
  %r2044 = ptrtoint ptr @.str_213 to i64
  store i64 %r2044, ptr %r2042
  br label %if_x_393
if_x_393:
  %r2045 = load i64, ptr %r2042
  %r2046 = inttoptr i64 %r2045 to ptr
  store ptr %r2046, ptr %r2047
  call void @bs_inc_rc(ptr %r2046)
  %r2048 = load ptr, ptr %r15
  %r2049 = call i8 @bs_str_eq(ptr %r2048, ptr @.str_4)
  %r2050 = icmp ne i8 %r2049, 0
  %r2051 = xor i1 %r2050, true
  store i64 0, ptr %r2052
  br i1 %r2051, label %if_t_394, label %if_e_395
if_t_394:
  %r2053 = load ptr, ptr %r15
  call void @bs_inc_rc(ptr %r2053)
  %r2054 = ptrtoint ptr %r2053 to i64
  store i64 %r2054, ptr %r2052
  br label %if_x_396
if_e_395:
  %r2055 = load ptr, ptr %r20
  %r2056 = getelementptr inbounds i8, ptr %r2055, i64 12
  %r2057 = load i32, ptr %r2056
  %r2058 = zext i32 %r2057 to i64
  %r2059 = icmp sgt i64 %r2058, 1
  store i64 0, ptr %r2060
  br i1 %r2059, label %if_t_397, label %if_e_398
if_t_397:
  %r2061 = load ptr, ptr %r20
  %r2062 = getelementptr inbounds i8, ptr %r2061, i64 24
  %r2063 = load ptr, ptr %r2062
  %r2064 = getelementptr inbounds i64, ptr %r2063, i64 1
  %r2065 = load i64, ptr %r2064
  %r2066 = inttoptr i64 %r2065 to ptr
  call void @bs_inc_rc(ptr %r2066)
  %r2067 = ptrtoint ptr %r2066 to i64
  store i64 %r2067, ptr %r2060
  br label %if_x_399
if_e_398:
  %r2068 = load ptr, ptr %r3
  %r2069 = load ptr, ptr %r1984
  %r2070 = getelementptr inbounds i8, ptr %r2069, i64 16
  %r2071 = load ptr, ptr %r2070
  %r2072 = call ptr @bs_str_concat(ptr @.str_212, ptr %r2071)
  %r2073 = load ptr, ptr %r2047
  %r2074 = call ptr @bs_str_concat(ptr %r2072, ptr %r2073)
  %r2075 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2068, ptr %r2074)
  %r2076 = ptrtoint ptr %r2075 to i64
  store i64 %r2076, ptr %r2060
  br label %if_x_399
if_x_399:
  %r2077 = load i64, ptr %r2060
  %r2078 = inttoptr i64 %r2077 to ptr
  call void @bs_inc_rc(ptr %r2078)
  %r2079 = ptrtoint ptr %r2078 to i64
  store i64 %r2079, ptr %r2052
  br label %if_x_396
if_x_396:
  %r2080 = load i64, ptr %r2052
  %r2081 = inttoptr i64 %r2080 to ptr
  store ptr %r2081, ptr %r2082
  call void @bs_inc_rc(ptr %r2081)
  %r2083 = load ptr, ptr %r20
  %r2084 = getelementptr inbounds i8, ptr %r2083, i64 12
  %r2085 = load i32, ptr %r2084
  %r2086 = zext i32 %r2085 to i64
  %r2087 = icmp sgt i64 %r2086, 2
  store i64 0, ptr %r2088
  br i1 %r2087, label %if_t_400, label %if_e_401
if_t_400:
  %r2089 = load ptr, ptr %r20
  %r2090 = getelementptr inbounds i8, ptr %r2089, i64 24
  %r2091 = load ptr, ptr %r2090
  %r2092 = getelementptr inbounds i64, ptr %r2091, i64 2
  %r2093 = load i64, ptr %r2092
  %r2094 = inttoptr i64 %r2093 to ptr
  call void @bs_inc_rc(ptr %r2094)
  %r2095 = ptrtoint ptr %r2094 to i64
  store i64 %r2095, ptr %r2088
  br label %if_x_402
if_e_401:
  %r2096 = ptrtoint ptr @.str_435 to i64
  store i64 %r2096, ptr %r2088
  br label %if_x_402
if_x_402:
  %r2097 = load i64, ptr %r2088
  %r2098 = inttoptr i64 %r2097 to ptr
  store ptr %r2098, ptr %r2099
  call void @bs_inc_rc(ptr %r2098)
  %r2100 = load ptr, ptr %r3
  %r2101 = load ptr, ptr %r2082
  %r2102 = load ptr, ptr %r2099
  %r2103 = load i1, ptr %r5
  %r2104 = load i1, ptr %r6
  %r2105 = load i1, ptr %r4
  %r2106 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r2100, ptr %r2101, ptr %r2102, i1 %r2103, i1 %r2104, i1 %r2105, ptr @.str_4, ptr @.str_4)
  %r2107 = load ptr, ptr %r2099
  call void @bs_dec_rc(ptr %r2107)
  %r2108 = load ptr, ptr %r2082
  call void @bs_dec_rc(ptr %r2108)
  %r2109 = load ptr, ptr %r2047
  call void @bs_dec_rc(ptr %r2109)
  %r2110 = load ptr, ptr %r1984
  call void @bs_dec_rc(ptr %r2110)
  %r2111 = load ptr, ptr %r1981
  call void @bs_dec_rc(ptr %r2111)
  %r2112 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r2112)
  %r2113 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r2113)
  %r2114 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r2114)
  %r2115 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r2115)
  ret i64 %r2106
if_e_375:
  br label %if_x_376
if_x_376:
  %r2116 = load i64, ptr %r1969
  %r2117 = load ptr, ptr %r332
  %r2118 = call i8 @bs_str_eq(ptr %r2117, ptr @.str_436)
  %r2119 = icmp ne i8 %r2118, 0
  store i64 0, ptr %r2120
  br i1 %r2119, label %if_t_403, label %if_e_404
if_t_403:
  %r2121 = load ptr, ptr %r3
  %r2122 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2121, ptr @.str_55)
  %r2123 = call ptr @bs_fs_read(ptr %r2122)
  %r2124 = getelementptr inbounds i8, ptr %r2123, i64 16
  %r2125 = load i64, ptr %r2124
  %r2126 = icmp eq i64 %r2125, 0
  br i1 %r2126, label %coal_fb_406, label %coal_ok_407
coal_fb_406:
  store ptr @.str_4, ptr %r2127
  br label %coal_end_408
coal_ok_407:
  %r2128 = getelementptr inbounds i8, ptr %r2123, i64 24
  %r2129 = load i64, ptr %r2128
  %r2130 = inttoptr i64 %r2129 to ptr
  store ptr %r2130, ptr %r2127
  br label %coal_end_408
coal_end_408:
  %r2131 = load ptr, ptr %r2127
  store ptr %r2131, ptr %r2132
  call void @bs_inc_rc(ptr %r2131)
  %r2133 = load ptr, ptr %r2132
  %r2134 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r2133)
  store ptr %r2134, ptr %r2135
  %r2136 = load ptr, ptr %r3
  %r2137 = load ptr, ptr %r2135
  %r2138 = getelementptr inbounds i8, ptr %r2137, i64 16
  %r2139 = load ptr, ptr %r2138
  %r2140 = call ptr @bs_str_concat(ptr @.str_212, ptr %r2139)
  %r2141 = call ptr @bs_str_concat(ptr %r2140, ptr @.str_213)
  %r2142 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2136, ptr %r2141)
  store ptr %r2142, ptr %r2143
  %r2144 = load ptr, ptr %r3
  %r2145 = load ptr, ptr %r2143
  %r2146 = load i1, ptr %r5
  %r2147 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r2144, ptr %r2145, ptr @.str_435, i1 %r2146, i1 false, i1 false, ptr @.str_4, ptr @.str_4)
  store i64 %r2147, ptr %r2148
  %r2149 = load i64, ptr %r2148
  %r2150 = icmp ne i64 %r2149, 0
  store i64 0, ptr %r2151
  br i1 %r2150, label %if_t_409, label %if_e_410
if_t_409:
  %r2152 = load i64, ptr %r2148
  %r2153 = load ptr, ptr %r2143
  call void @bs_dec_rc(ptr %r2153)
  %r2154 = load ptr, ptr %r2135
  call void @bs_dec_rc(ptr %r2154)
  %r2155 = load ptr, ptr %r2132
  call void @bs_dec_rc(ptr %r2155)
  %r2156 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r2156)
  %r2157 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r2157)
  %r2158 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r2158)
  %r2159 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r2159)
  ret i64 %r2152
if_e_410:
  br label %if_x_411
if_x_411:
  %r2160 = load i64, ptr %r2151
  %r2161 = load ptr, ptr %r2143
  %r2162 = load ptr, ptr %r22
  %r2163 = call ptr @bs_proc_exec(ptr %r2161, ptr %r2162)
  store i64 0, ptr %r2164
  %r2165 = getelementptr inbounds i8, ptr %r2163, i64 16
  %r2166 = load i64, ptr %r2165
  %r2167 = icmp eq i64 %r2166, 1
  br i1 %r2167, label %m_arm_413, label %m_next_414
m_arm_413:
  %r2168 = getelementptr inbounds i8, ptr %r2163, i64 24
  %r2169 = load i64, ptr %r2168
  %r2171 = inttoptr i64 %r2169 to ptr
  store ptr %r2171, ptr %r2170
  store i64 0, ptr %r2172
  br i1 true, label %if_t_415, label %if_e_416
if_t_415:
  %r2173 = load ptr, ptr %r2170
  %r2174 = call ptr @bs_str_trim(ptr %r2173)
  store ptr %r2174, ptr %r2175
  %r2176 = load ptr, ptr %r2175
  %r2177 = call i8 @bs_str_eq(ptr %r2176, ptr @.str_4)
  %r2178 = icmp ne i8 %r2177, 0
  %r2179 = xor i1 %r2178, true
  store i64 0, ptr %r2180
  br i1 %r2179, label %if_t_418, label %if_e_419
if_t_418:
  %r2181 = load ptr, ptr %r2175
  call void @bs_cli_print(ptr %r2181)
  store i64 0, ptr %r2180
  br label %if_x_420
if_e_419:
  br label %if_x_420
if_x_420:
  %r2182 = load i64, ptr %r2180
  %r2183 = load ptr, ptr %r2175
  call void @bs_dec_rc(ptr %r2183)
  %r2184 = load ptr, ptr %r2143
  call void @bs_dec_rc(ptr %r2184)
  %r2185 = load ptr, ptr %r2135
  call void @bs_dec_rc(ptr %r2185)
  %r2186 = load ptr, ptr %r2132
  call void @bs_dec_rc(ptr %r2186)
  %r2187 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r2187)
  %r2188 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r2188)
  %r2189 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r2189)
  %r2190 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r2190)
  ret i64 0
if_e_416:
  br label %if_x_417
if_x_417:
  %r2191 = load i64, ptr %r2172
  store i64 %r2191, ptr %r2164
  br label %m_end_412
m_next_414:
  %r2192 = getelementptr inbounds i8, ptr %r2163, i64 16
  %r2193 = load i64, ptr %r2192
  %r2194 = icmp eq i64 %r2193, 0
  br i1 %r2194, label %m_arm_421, label %m_next_422
m_arm_421:
  %r2195 = getelementptr inbounds i8, ptr %r2163, i64 24
  %r2196 = load i64, ptr %r2195
  %r2198 = inttoptr i64 %r2196 to ptr
  store ptr %r2198, ptr %r2197
  store i64 0, ptr %r2199
  br i1 true, label %if_t_423, label %if_e_424
if_t_423:
  %r2200 = load ptr, ptr %r2197
  call void @bs_cli_print(ptr %r2200)
  %r2201 = load ptr, ptr %r2143
  call void @bs_dec_rc(ptr %r2201)
  %r2202 = load ptr, ptr %r2135
  call void @bs_dec_rc(ptr %r2202)
  %r2203 = load ptr, ptr %r2132
  call void @bs_dec_rc(ptr %r2203)
  %r2204 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r2204)
  %r2205 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r2205)
  %r2206 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r2206)
  %r2207 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r2207)
  ret i64 1
if_e_424:
  br label %if_x_425
if_x_425:
  %r2208 = load i64, ptr %r2199
  store i64 %r2208, ptr %r2164
  br label %m_end_412
m_next_422:
  br label %m_end_412
m_end_412:
  %r2209 = load i64, ptr %r2164
  %r2210 = load ptr, ptr %r2143
  call void @bs_dec_rc(ptr %r2210)
  %r2211 = load ptr, ptr %r2135
  call void @bs_dec_rc(ptr %r2211)
  %r2212 = load ptr, ptr %r2132
  call void @bs_dec_rc(ptr %r2212)
  store i64 %r2209, ptr %r2120
  br label %if_x_405
if_e_404:
  br label %if_x_405
if_x_405:
  %r2213 = load i64, ptr %r2120
  %r2214 = load ptr, ptr %r332
  %r2215 = call ptr @bs_str_concat(ptr @.str_437, ptr %r2214)
  %r2216 = call ptr @bs_str_concat(ptr %r2215, ptr @.str_438)
  call void @bs_cli_print(ptr %r2216)
  %r2217 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r2217)
  %r2218 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r2218)
  %r2219 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r2219)
  %r2220 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r2220)
  ret i64 1

}

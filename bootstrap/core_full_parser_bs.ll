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
declare ptr @bs_fn_core_editor_bs_format_bs_source(ptr)
declare ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr)
declare ptr @bs_fn_boundaries_main_bs_join_path(ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_diagnostics_notif(ptr, ptr, ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_word_at(ptr, i64, i64)
declare ptr @bs_fn_core_parser_bs_parse_module_summary(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_compress(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_hover_resp(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_core_bs()
declare ptr @bs_fn_core_graph_bs_render_module_map(ptr)
declare ptr @bs_fn_core_editor_bs_splice_rm(ptr, ptr)
declare ptr @bs_fn_core_lexer_bs_tokenize(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr)
declare i1 @bs_fn_core_editor_bs_src_contains_ident(ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_initialize_resp(ptr)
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
declare ptr @bs_fn_core_lsp_bs_lsp_frame(ptr)
declare i1 @bs_fn_core_editor_bs_is_ident_byte(i64)
declare ptr @bs_fn_core_editor_bs_rename_in_source(ptr, ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr)
declare ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr)
declare ptr @bs_fn_core_editor_bs_auto_imports_for(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_main_bs()
declare ptr @bs_fn_core_graph_bs_render_project_map(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_document_symbols_resp(ptr, ptr, ptr)
declare ptr @bs_fn_core_manifest_bs_parse_manifest(ptr)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr, ptr, i1)
declare ptr @bs_fn_core_editor_bs_impact_symbol_report(ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness_ex(ptr, ptr, ptr, ptr, i1)
declare ptr @bs_fn_core_editor_bs_parse_apply_ops(ptr)
declare ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr, ptr)
declare i64 @bs_fn_core_editor_bs_count_callers(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_mod_path_from_rel(ptr)
declare ptr @bs_fn_core_bsc_index_bs_search_index_bsc(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_extract_symbol_source(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_show_symbol_report(ptr, ptr, ptr)
declare i64 @bs_fn_core_lexer_bs_count_tokens(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_hover_text(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_put(ptr, ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr)
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)

@.str_1 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c";\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0D\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\09\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\22\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\5C\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Unit\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"(\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c")\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"<\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c">\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c">>\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"true\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"false\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"||\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"{\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"|\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c",\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"[\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"]\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"if\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"else\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"match\00" }, align 8
@.str_25 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"}\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"=>\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"return\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"break\00" }, align 8
@.str_29 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"continue\00" }, align 8
@.str_30 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c":\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c".\00" }, align 8
@.str_32 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"with\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"?\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"!\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"-\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"*\00" }, align 8
@.str_37 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"/\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"%\00" }, align 8
@.str_39 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"+\00" }, align 8
@.str_40 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"&\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"^\00" }, align 8
@.str_42 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"<<\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"<=\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c">=\00" }, align 8
@.str_45 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"==\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"!=\00" }, align 8
@.str_47 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"&&\00" }, align 8
@.str_48 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"??\00" }, align 8
@.str_49 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"|>\00" }, align 8
@.str_50 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"let\00" }, align 8
@.str_51 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"mut\00" }, align 8
@.str_52 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"=\00" }, align 8
@.str_53 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"while\00" }, align 8
@.str_54 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"for\00" }, align 8
@.str_55 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"..\00" }, align 8
@.str_56 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"+=\00" }, align 8
@.str_57 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-=\00" }, align 8
@.str_58 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"*=\00" }, align 8
@.str_59 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"boundary\00" }, align 8
@.str_60 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"allow\00" }, align 8
@.str_61 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"use\00" }, align 8
@.str_62 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"example\00" }, align 8
@.str_63 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"verify\00" }, align 8
@.str_64 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"@\00" }, align 8
@.str_65 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"derive\00" }, align 8
@.str_66 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"pub\00" }, align 8
@.str_67 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"type\00" }, align 8
@.str_68 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"enum\00" }, align 8
@.str_69 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"extern\00" }, align 8
@.str_70 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Str\00" }, align 8
@.str_71 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"\22C\22\00" }, align 8
@.str_72 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"fn\00" }, align 8
@.str_73 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"->\00" }, align 8
@.str_74 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"export\00" }, align 8
@.str_75 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"trait\00" }, align 8
@.str_76 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Self\00" }, align 8
@.str_77 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"impl\00" }, align 8
@.str_78 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"test.bs\00" }, align 8

define internal i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r7 = alloca i64
  %r9 = alloca i64
  %r10 = alloca i1
  %r14 = alloca i1
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 12
  %r5 = load i32, ptr %r4
  %r6 = zext i32 %r5 to i64
  store i64 %r6, ptr %r7
  %r8 = load i64, ptr %r2
  store i64 %r8, ptr %r9
  br label %w_c_1
w_c_1:
  %r11 = load i64, ptr %r9
  %r12 = load i64, ptr %r7
  %r13 = icmp slt i64 %r11, %r12
  store i1 %r13, ptr %r10
  br i1 %r13, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r15 = load ptr, ptr %r1
  %r16 = load i64, ptr %r9
  %r17 = getelementptr inbounds i8, ptr %r15, i64 24
  %r18 = load ptr, ptr %r17
  %r19 = getelementptr inbounds i64, ptr %r18, i64 %r16
  %r20 = load i64, ptr %r19
  %r21 = inttoptr i64 %r20 to ptr
  %r22 = getelementptr inbounds i8, ptr %r21, i64 24
  %r23 = load ptr, ptr %r22
  %r24 = call i8 @bs_str_eq(ptr %r23, ptr @.str_1)
  %r25 = icmp ne i8 %r24, 0
  store i1 %r25, ptr %r14
  br i1 %r25, label %sc_end_7, label %sc_rhs_6
sc_rhs_6:
  %r26 = load ptr, ptr %r1
  %r27 = load i64, ptr %r9
  %r28 = getelementptr inbounds i8, ptr %r26, i64 24
  %r29 = load ptr, ptr %r28
  %r30 = getelementptr inbounds i64, ptr %r29, i64 %r27
  %r31 = load i64, ptr %r30
  %r32 = inttoptr i64 %r31 to ptr
  %r33 = getelementptr inbounds i8, ptr %r32, i64 24
  %r34 = load ptr, ptr %r33
  %r35 = call i8 @bs_str_eq(ptr %r34, ptr @.str_2)
  %r36 = icmp ne i8 %r35, 0
  store i1 %r36, ptr %r14
  br label %sc_end_7
sc_end_7:
  %r37 = load i1, ptr %r14
  store i1 %r37, ptr %r10
  br label %sc_end_5
sc_end_5:
  %r38 = load i1, ptr %r10
  br i1 %r38, label %w_b_2, label %w_e_3
w_b_2:
  %r39 = load i64, ptr %r9
  %r40 = add i64 %r39, 1
  store i64 %r40, ptr %r9
  br label %w_c_1
w_e_3:
  %r41 = load i64, ptr %r9
  ret i64 %r41

}

define internal ptr @bs_fn_core_full_parser_bs_unescape_str_lit(ptr %arg_raw) {
entry:
  %r1 = alloca ptr
  %r6 = alloca i64
  %r9 = alloca i64
  %r16 = alloca ptr
  %r21 = alloca i64
  %r23 = alloca ptr
  %r24 = alloca i64
  %r28 = alloca i1
  %r41 = alloca i64
  %r49 = alloca i64
  %r52 = alloca i64
  %r58 = alloca i64
  %r64 = alloca i64
  %r70 = alloca i64
  %r76 = alloca i64
  store ptr %arg_raw, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds i8, ptr %r2, i64 12
  %r4 = load i32, ptr %r3
  %r5 = zext i32 %r4 to i64
  store i64 %r5, ptr %r6
  %r7 = load i64, ptr %r6
  %r8 = icmp slt i64 %r7, 2
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_1, label %if_e_2
if_t_1:
  ret ptr @.str_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r10 = load i64, ptr %r9
  %r11 = inttoptr i64 %r10 to ptr
  %r12 = load ptr, ptr %r1
  %r13 = load i64, ptr %r6
  %r14 = sub i64 %r13, 1
  %r15 = call ptr @bs_str_slice(ptr %r12, i64 1, i64 %r14)
  store ptr %r15, ptr %r16
  %r17 = load ptr, ptr %r16
  %r18 = getelementptr inbounds i8, ptr %r17, i64 12
  %r19 = load i32, ptr %r18
  %r20 = zext i32 %r19 to i64
  store i64 %r20, ptr %r21
  %r22 = call ptr @bs_list_alloc(i64 0)
  store ptr %r22, ptr %r23
  store i64 0, ptr %r24
  br label %w_c_4
w_c_4:
  %r25 = load i64, ptr %r24
  %r26 = load i64, ptr %r21
  %r27 = icmp slt i64 %r25, %r26
  br i1 %r27, label %w_b_5, label %w_e_6
w_b_5:
  %r29 = load ptr, ptr %r16
  %r30 = load i64, ptr %r24
  %r31 = add i64 %r30, 16
  %r32 = getelementptr inbounds i8, ptr %r29, i64 %r31
  %r33 = load i8, ptr %r32
  %r34 = zext i8 %r33 to i64
  %r35 = icmp eq i64 %r34, 92
  store i1 %r35, ptr %r28
  br i1 %r35, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r36 = load i64, ptr %r24
  %r37 = add i64 %r36, 1
  %r38 = load i64, ptr %r21
  %r39 = icmp slt i64 %r37, %r38
  store i1 %r39, ptr %r28
  br label %sc_end_8
sc_end_8:
  %r40 = load i1, ptr %r28
  store i64 0, ptr %r41
  br i1 %r40, label %if_t_9, label %if_e_10
if_t_9:
  %r42 = load ptr, ptr %r16
  %r43 = load i64, ptr %r24
  %r44 = add i64 %r43, 1
  %r45 = add i64 %r44, 16
  %r46 = getelementptr inbounds i8, ptr %r42, i64 %r45
  %r47 = load i8, ptr %r46
  %r48 = zext i8 %r47 to i64
  store i64 %r48, ptr %r49
  %r50 = load i64, ptr %r49
  %r51 = icmp eq i64 %r50, 110
  store i64 0, ptr %r52
  br i1 %r51, label %if_t_12, label %if_e_13
if_t_12:
  %r53 = load ptr, ptr %r23
  call void @bs_inc_rc(ptr @.str_1)
  %r54 = ptrtoint ptr @.str_1 to i64
  %r55 = call ptr @bs_list_push(ptr %r53, i64 %r54)
  store ptr %r55, ptr %r23
  store i64 0, ptr %r52
  br label %if_x_14
if_e_13:
  %r56 = load i64, ptr %r49
  %r57 = icmp eq i64 %r56, 114
  store i64 0, ptr %r58
  br i1 %r57, label %if_t_15, label %if_e_16
if_t_15:
  %r59 = load ptr, ptr %r23
  call void @bs_inc_rc(ptr @.str_4)
  %r60 = ptrtoint ptr @.str_4 to i64
  %r61 = call ptr @bs_list_push(ptr %r59, i64 %r60)
  store ptr %r61, ptr %r23
  store i64 0, ptr %r58
  br label %if_x_17
if_e_16:
  %r62 = load i64, ptr %r49
  %r63 = icmp eq i64 %r62, 116
  store i64 0, ptr %r64
  br i1 %r63, label %if_t_18, label %if_e_19
if_t_18:
  %r65 = load ptr, ptr %r23
  call void @bs_inc_rc(ptr @.str_5)
  %r66 = ptrtoint ptr @.str_5 to i64
  %r67 = call ptr @bs_list_push(ptr %r65, i64 %r66)
  store ptr %r67, ptr %r23
  store i64 0, ptr %r64
  br label %if_x_20
if_e_19:
  %r68 = load i64, ptr %r49
  %r69 = icmp eq i64 %r68, 34
  store i64 0, ptr %r70
  br i1 %r69, label %if_t_21, label %if_e_22
if_t_21:
  %r71 = load ptr, ptr %r23
  call void @bs_inc_rc(ptr @.str_6)
  %r72 = ptrtoint ptr @.str_6 to i64
  %r73 = call ptr @bs_list_push(ptr %r71, i64 %r72)
  store ptr %r73, ptr %r23
  store i64 0, ptr %r70
  br label %if_x_23
if_e_22:
  %r74 = load i64, ptr %r49
  %r75 = icmp eq i64 %r74, 92
  store i64 0, ptr %r76
  br i1 %r75, label %if_t_24, label %if_e_25
if_t_24:
  %r77 = load ptr, ptr %r23
  call void @bs_inc_rc(ptr @.str_7)
  %r78 = ptrtoint ptr @.str_7 to i64
  %r79 = call ptr @bs_list_push(ptr %r77, i64 %r78)
  store ptr %r79, ptr %r23
  store i64 0, ptr %r76
  br label %if_x_26
if_e_25:
  %r80 = load ptr, ptr %r23
  %r81 = load ptr, ptr %r16
  %r82 = load i64, ptr %r24
  %r83 = add i64 %r82, 1
  %r84 = load i64, ptr %r24
  %r85 = add i64 %r84, 2
  %r86 = call ptr @bs_str_slice(ptr %r81, i64 %r83, i64 %r85)
  call void @bs_inc_rc(ptr %r86)
  %r87 = ptrtoint ptr %r86 to i64
  %r88 = call ptr @bs_list_push(ptr %r80, i64 %r87)
  store ptr %r88, ptr %r23
  store i64 0, ptr %r76
  br label %if_x_26
if_x_26:
  %r89 = load i64, ptr %r76
  store i64 %r89, ptr %r70
  br label %if_x_23
if_x_23:
  %r90 = load i64, ptr %r70
  store i64 %r90, ptr %r64
  br label %if_x_20
if_x_20:
  %r91 = load i64, ptr %r64
  store i64 %r91, ptr %r58
  br label %if_x_17
if_x_17:
  %r92 = load i64, ptr %r58
  store i64 %r92, ptr %r52
  br label %if_x_14
if_x_14:
  %r93 = load i64, ptr %r52
  %r94 = load i64, ptr %r24
  %r95 = add i64 %r94, 2
  store i64 %r95, ptr %r24
  br label %w_c_4
if_e_10:
  br label %if_x_11
if_x_11:
  %r96 = load i64, ptr %r41
  %r97 = load ptr, ptr %r23
  %r98 = load ptr, ptr %r16
  %r99 = load i64, ptr %r24
  %r100 = load i64, ptr %r24
  %r101 = add i64 %r100, 1
  %r102 = call ptr @bs_str_slice(ptr %r98, i64 %r99, i64 %r101)
  call void @bs_inc_rc(ptr %r102)
  %r103 = ptrtoint ptr %r102 to i64
  %r104 = call ptr @bs_list_push(ptr %r97, i64 %r103)
  store ptr %r104, ptr %r23
  %r105 = load i64, ptr %r24
  %r106 = add i64 %r105, 1
  store i64 %r106, ptr %r24
  br label %w_c_4
w_e_6:
  %r107 = load ptr, ptr %r23
  %r108 = call ptr @bs_list_join(ptr %r107, ptr @.str_3)
  %r109 = load ptr, ptr %r23
  %r110 = icmp ne ptr %r109, %r108
  br i1 %r110, label %arc_d_27, label %arc_s_28
arc_d_27:
  call void @bs_dec_rc(ptr %r109)
  br label %arc_s_28
arc_s_28:
  %r111 = load ptr, ptr %r16
  %r112 = icmp ne ptr %r111, %r108
  br i1 %r112, label %arc_d_29, label %arc_s_30
arc_d_29:
  call void @bs_dec_rc(ptr %r111)
  br label %arc_s_30
arc_s_30:
  ret ptr %r108

}

define internal ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r7 = alloca i64
  %r11 = alloca i64
  %r15 = alloca i64
  %r22 = alloca i1
  %r23 = alloca i1
  %r53 = alloca i64
  %r62 = alloca ptr
  %r77 = alloca i1
  %r93 = alloca i64
  %r94 = alloca i64
  %r107 = alloca ptr
  %r111 = alloca i64
  %r118 = alloca i64
  %r125 = alloca i64
  %r137 = alloca i64
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 12
  %r5 = load i32, ptr %r4
  %r6 = zext i32 %r5 to i64
  store i64 %r6, ptr %r7
  %r8 = load ptr, ptr %r1
  %r9 = load i64, ptr %r2
  %r10 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r8, i64 %r9)
  store i64 %r10, ptr %r11
  %r12 = load i64, ptr %r11
  %r13 = load i64, ptr %r7
  %r14 = icmp sge i64 %r12, %r13
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_1, label %if_e_2
if_t_1:
  %r16 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  call void @bs_inc_rc(ptr @.str_8)
  %r17 = getelementptr inbounds i8, ptr %r16, i64 16
  store ptr @.str_8, ptr %r17
  %r18 = load i64, ptr %r11
  %r19 = getelementptr inbounds i8, ptr %r16, i64 24
  store i64 %r18, ptr %r19
  ret ptr %r16
if_e_2:
  br label %if_x_3
if_x_3:
  %r20 = load i64, ptr %r15
  %r21 = inttoptr i64 %r20 to ptr
  %r24 = load ptr, ptr %r1
  %r25 = load i64, ptr %r11
  %r26 = getelementptr inbounds i8, ptr %r24, i64 24
  %r27 = load ptr, ptr %r26
  %r28 = getelementptr inbounds i64, ptr %r27, i64 %r25
  %r29 = load i64, ptr %r28
  %r30 = inttoptr i64 %r29 to ptr
  %r31 = getelementptr inbounds i8, ptr %r30, i64 24
  %r32 = load ptr, ptr %r31
  %r33 = call i8 @bs_str_eq(ptr %r32, ptr @.str_9)
  %r34 = icmp ne i8 %r33, 0
  store i1 %r34, ptr %r23
  br i1 %r34, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r35 = load i64, ptr %r11
  %r36 = add i64 %r35, 1
  %r37 = load i64, ptr %r7
  %r38 = icmp slt i64 %r36, %r37
  store i1 %r38, ptr %r23
  br label %sc_end_5
sc_end_5:
  %r39 = load i1, ptr %r23
  store i1 %r39, ptr %r22
  br i1 %r39, label %sc_rhs_6, label %sc_end_7
sc_rhs_6:
  %r40 = load ptr, ptr %r1
  %r41 = load i64, ptr %r11
  %r42 = add i64 %r41, 1
  %r43 = getelementptr inbounds i8, ptr %r40, i64 24
  %r44 = load ptr, ptr %r43
  %r45 = getelementptr inbounds i64, ptr %r44, i64 %r42
  %r46 = load i64, ptr %r45
  %r47 = inttoptr i64 %r46 to ptr
  %r48 = getelementptr inbounds i8, ptr %r47, i64 24
  %r49 = load ptr, ptr %r48
  %r50 = call i8 @bs_str_eq(ptr %r49, ptr @.str_10)
  %r51 = icmp ne i8 %r50, 0
  store i1 %r51, ptr %r22
  br label %sc_end_7
sc_end_7:
  %r52 = load i1, ptr %r22
  store i64 0, ptr %r53
  br i1 %r52, label %if_t_8, label %if_e_9
if_t_8:
  %r54 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  call void @bs_inc_rc(ptr @.str_8)
  %r55 = getelementptr inbounds i8, ptr %r54, i64 16
  store ptr @.str_8, ptr %r55
  %r56 = load i64, ptr %r11
  %r57 = add i64 %r56, 2
  %r58 = getelementptr inbounds i8, ptr %r54, i64 24
  store i64 %r57, ptr %r58
  ret ptr %r54
if_e_9:
  br label %if_x_10
if_x_10:
  %r59 = load i64, ptr %r53
  %r60 = inttoptr i64 %r59 to ptr
  %r61 = call ptr @bs_list_alloc(i64 0)
  store ptr %r61, ptr %r62
  %r63 = load ptr, ptr %r62
  %r64 = load ptr, ptr %r1
  %r65 = load i64, ptr %r11
  %r66 = getelementptr inbounds i8, ptr %r64, i64 24
  %r67 = load ptr, ptr %r66
  %r68 = getelementptr inbounds i64, ptr %r67, i64 %r65
  %r69 = load i64, ptr %r68
  %r70 = inttoptr i64 %r69 to ptr
  %r71 = getelementptr inbounds i8, ptr %r70, i64 24
  %r72 = load ptr, ptr %r71
  call void @bs_inc_rc(ptr %r72)
  %r73 = ptrtoint ptr %r72 to i64
  %r74 = call ptr @bs_list_push(ptr %r63, i64 %r73)
  store ptr %r74, ptr %r62
  %r75 = load i64, ptr %r11
  %r76 = add i64 %r75, 1
  store i64 %r76, ptr %r11
  %r78 = load i64, ptr %r11
  %r79 = load i64, ptr %r7
  %r80 = icmp slt i64 %r78, %r79
  store i1 %r80, ptr %r77
  br i1 %r80, label %sc_rhs_11, label %sc_end_12
sc_rhs_11:
  %r81 = load ptr, ptr %r1
  %r82 = load i64, ptr %r11
  %r83 = getelementptr inbounds i8, ptr %r81, i64 24
  %r84 = load ptr, ptr %r83
  %r85 = getelementptr inbounds i64, ptr %r84, i64 %r82
  %r86 = load i64, ptr %r85
  %r87 = inttoptr i64 %r86 to ptr
  %r88 = getelementptr inbounds i8, ptr %r87, i64 24
  %r89 = load ptr, ptr %r88
  %r90 = call i8 @bs_str_eq(ptr %r89, ptr @.str_11)
  %r91 = icmp ne i8 %r90, 0
  store i1 %r91, ptr %r77
  br label %sc_end_12
sc_end_12:
  %r92 = load i1, ptr %r77
  store i64 0, ptr %r93
  br i1 %r92, label %if_t_13, label %if_e_14
if_t_13:
  store i64 0, ptr %r94
  br label %w_c_16
w_c_16:
  %r95 = load i64, ptr %r11
  %r96 = load i64, ptr %r7
  %r97 = icmp slt i64 %r95, %r96
  br i1 %r97, label %w_b_17, label %w_e_18
w_b_17:
  %r98 = load ptr, ptr %r1
  %r99 = load i64, ptr %r11
  %r100 = getelementptr inbounds i8, ptr %r98, i64 24
  %r101 = load ptr, ptr %r100
  %r102 = getelementptr inbounds i64, ptr %r101, i64 %r99
  %r103 = load i64, ptr %r102
  %r104 = inttoptr i64 %r103 to ptr
  %r105 = getelementptr inbounds i8, ptr %r104, i64 24
  %r106 = load ptr, ptr %r105
  store ptr %r106, ptr %r107
  call void @bs_inc_rc(ptr %r106)
  %r108 = load ptr, ptr %r107
  %r109 = call i8 @bs_str_eq(ptr %r108, ptr @.str_11)
  %r110 = icmp ne i8 %r109, 0
  store i64 0, ptr %r111
  br i1 %r110, label %if_t_19, label %if_e_20
if_t_19:
  %r112 = load i64, ptr %r94
  %r113 = add i64 %r112, 1
  store i64 %r113, ptr %r94
  store i64 0, ptr %r111
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r114 = load i64, ptr %r111
  %r115 = load ptr, ptr %r107
  %r116 = call i8 @bs_str_eq(ptr %r115, ptr @.str_12)
  %r117 = icmp ne i8 %r116, 0
  store i64 0, ptr %r118
  br i1 %r117, label %if_t_22, label %if_e_23
if_t_22:
  %r119 = load i64, ptr %r94
  %r120 = sub i64 %r119, 1
  store i64 %r120, ptr %r94
  store i64 0, ptr %r118
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r121 = load i64, ptr %r118
  %r122 = load ptr, ptr %r107
  %r123 = call i8 @bs_str_eq(ptr %r122, ptr @.str_13)
  %r124 = icmp ne i8 %r123, 0
  store i64 0, ptr %r125
  br i1 %r124, label %if_t_25, label %if_e_26
if_t_25:
  %r126 = load i64, ptr %r94
  %r127 = sub i64 %r126, 2
  store i64 %r127, ptr %r94
  store i64 0, ptr %r125
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r128 = load i64, ptr %r125
  %r129 = load ptr, ptr %r62
  %r130 = load ptr, ptr %r107
  call void @bs_inc_rc(ptr %r130)
  %r131 = ptrtoint ptr %r130 to i64
  %r132 = call ptr @bs_list_push(ptr %r129, i64 %r131)
  store ptr %r132, ptr %r62
  %r133 = load i64, ptr %r11
  %r134 = add i64 %r133, 1
  store i64 %r134, ptr %r11
  %r135 = load i64, ptr %r94
  %r136 = icmp sle i64 %r135, 0
  store i64 0, ptr %r137
  br i1 %r136, label %if_t_28, label %if_e_29
if_t_28:
  br label %w_e_18
if_e_29:
  br label %if_x_30
if_x_30:
  %r138 = load i64, ptr %r137
  %r139 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r139)
  br label %w_c_16
w_e_18:
  store i64 0, ptr %r93
  br label %if_x_15
if_e_14:
  br label %if_x_15
if_x_15:
  %r140 = load i64, ptr %r93
  %r141 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r142 = load ptr, ptr %r62
  %r143 = call ptr @bs_list_join(ptr %r142, ptr @.str_3)
  call void @bs_inc_rc(ptr %r143)
  %r144 = getelementptr inbounds i8, ptr %r141, i64 16
  store ptr %r143, ptr %r144
  %r145 = load i64, ptr %r11
  %r146 = getelementptr inbounds i8, ptr %r141, i64 24
  store i64 %r145, ptr %r146
  %r147 = load ptr, ptr %r62
  %r148 = icmp ne ptr %r147, %r141
  br i1 %r148, label %arc_d_31, label %arc_s_32
arc_d_31:
  call void @bs_dec_rc(ptr %r147)
  br label %arc_s_32
arc_s_32:
  ret ptr %r141

}

define internal i1 @bs_fn_core_full_parser_bs_is_upper_ident(ptr %arg_s) {
entry:
  %r1 = alloca ptr
  %r7 = alloca i64
  %r15 = alloca i64
  %r16 = alloca i1
  store ptr %arg_s, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds i8, ptr %r2, i64 12
  %r4 = load i32, ptr %r3
  %r5 = zext i32 %r4 to i64
  %r6 = icmp eq i64 %r5, 0
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  ret i1 false
if_e_2:
  br label %if_x_3
if_x_3:
  %r8 = load i64, ptr %r7
  %r9 = icmp ne i64 %r8, 0
  %r10 = load ptr, ptr %r1
  %r11 = add i64 0, 16
  %r12 = getelementptr inbounds i8, ptr %r10, i64 %r11
  %r13 = load i8, ptr %r12
  %r14 = zext i8 %r13 to i64
  store i64 %r14, ptr %r15
  %r17 = load i64, ptr %r15
  %r18 = icmp sge i64 %r17, 65
  store i1 %r18, ptr %r16
  br i1 %r18, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r19 = load i64, ptr %r15
  %r20 = icmp sle i64 %r19, 90
  store i1 %r20, ptr %r16
  br label %sc_end_5
sc_end_5:
  %r21 = load i1, ptr %r16
  ret i1 %r21

}

define internal ptr @bs_fn_core_full_parser_bs_parse_primary(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r7 = alloca i64
  %r11 = alloca i64
  %r15 = alloca i64
  %r31 = alloca ptr
  %r35 = alloca ptr
  %r39 = alloca i64
  %r58 = alloca i64
  %r77 = alloca i64
  %r81 = alloca i64
  %r87 = alloca i64
  %r91 = alloca i64
  %r111 = alloca i64
  %r132 = alloca i64
  %r151 = alloca i64
  %r158 = alloca i64
  %r163 = alloca i64
  %r164 = alloca i1
  %r180 = alloca i64
  %r184 = alloca ptr
  %r216 = alloca ptr
  %r244 = alloca i64
  %r247 = alloca i64
  %r249 = alloca ptr
  %r250 = alloca i1
  %r263 = alloca ptr
  %r267 = alloca i64
  %r274 = alloca i64
  %r278 = alloca i1
  %r286 = alloca i64
  %r296 = alloca i64
  %r300 = alloca i64
  %r301 = alloca i1
  %r317 = alloca i64
  %r321 = alloca ptr
  %r353 = alloca ptr
  %r388 = alloca i64
  %r393 = alloca i1
  %r409 = alloca i64
  %r426 = alloca ptr
  %r432 = alloca i64
  %r433 = alloca i1
  %r449 = alloca i64
  %r471 = alloca i64
  %r477 = alloca ptr
  %r478 = alloca i1
  %r498 = alloca ptr
  %r510 = alloca i1
  %r526 = alloca i64
  %r533 = alloca i1
  %r549 = alloca i64
  %r573 = alloca i64
  %r578 = alloca ptr
  %r584 = alloca ptr
  %r590 = alloca i64
  %r594 = alloca i64
  %r596 = alloca ptr
  %r597 = alloca i1
  %r613 = alloca i64
  %r618 = alloca i1
  %r634 = alloca i64
  %r638 = alloca ptr
  %r656 = alloca ptr
  %r700 = alloca i64
  %r705 = alloca ptr
  %r711 = alloca i64
  %r712 = alloca i1
  %r728 = alloca i64
  %r733 = alloca ptr
  %r735 = alloca ptr
  %r742 = alloca i1
  %r758 = alloca i64
  %r761 = alloca ptr
  %r762 = alloca i1
  %r763 = alloca i1
  %r807 = alloca i1
  %r823 = alloca i64
  %r830 = alloca i1
  %r846 = alloca i64
  %r850 = alloca ptr
  %r876 = alloca i1
  %r880 = alloca i1
  %r881 = alloca i1
  %r918 = alloca i64
  %r922 = alloca ptr
  %r962 = alloca ptr
  %r979 = alloca i1
  %r995 = alloca i64
  %r1001 = alloca i1
  %r1017 = alloca i64
  %r1050 = alloca i1
  %r1051 = alloca i1
  %r1059 = alloca i1
  %r1086 = alloca i64
  %r1088 = alloca ptr
  %r1091 = alloca i64
  %r1092 = alloca i1
  %r1104 = alloca i64
  %r1120 = alloca i64
  %r1124 = alloca ptr
  %r1130 = alloca i64
  %r1131 = alloca i1
  %r1147 = alloca i64
  %r1160 = alloca i64
  %r1162 = alloca ptr
  %r1164 = alloca ptr
  %r1165 = alloca i1
  %r1191 = alloca ptr
  %r1194 = alloca i1
  %r1210 = alloca i64
  %r1215 = alloca ptr
  %r1248 = alloca i1
  %r1264 = alloca i64
  %r1271 = alloca i1
  %r1287 = alloca i64
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 12
  %r5 = load i32, ptr %r4
  %r6 = zext i32 %r5 to i64
  store i64 %r6, ptr %r7
  %r8 = load ptr, ptr %r1
  %r9 = load i64, ptr %r2
  %r10 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r8, i64 %r9)
  store i64 %r10, ptr %r11
  %r12 = load i64, ptr %r11
  %r13 = load i64, ptr %r7
  %r14 = icmp sge i64 %r12, %r13
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_1, label %if_e_2
if_t_1:
  %r16 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r17 = call ptr @bs_alloc(i32 7, i32 14, i64 16)
  %r18 = getelementptr inbounds i8, ptr %r17, i64 16
  store i64 14, ptr %r18
  call void @bs_inc_rc(ptr %r17)
  %r19 = getelementptr inbounds i8, ptr %r16, i64 16
  store ptr %r17, ptr %r19
  %r20 = load i64, ptr %r11
  %r21 = getelementptr inbounds i8, ptr %r16, i64 24
  store i64 %r20, ptr %r21
  ret ptr %r16
if_e_2:
  br label %if_x_3
if_x_3:
  %r22 = load i64, ptr %r15
  %r23 = inttoptr i64 %r22 to ptr
  %r24 = load ptr, ptr %r1
  %r25 = load i64, ptr %r11
  %r26 = getelementptr inbounds i8, ptr %r24, i64 24
  %r27 = load ptr, ptr %r26
  %r28 = getelementptr inbounds i64, ptr %r27, i64 %r25
  %r29 = load i64, ptr %r28
  %r30 = inttoptr i64 %r29 to ptr
  store ptr %r30, ptr %r31
  call void @bs_inc_rc(ptr %r30)
  %r32 = load ptr, ptr %r31
  %r33 = getelementptr inbounds i8, ptr %r32, i64 24
  %r34 = load ptr, ptr %r33
  store ptr %r34, ptr %r35
  call void @bs_inc_rc(ptr %r34)
  %r36 = load ptr, ptr %r35
  %r37 = call i8 @bs_str_eq(ptr %r36, ptr @.str_14)
  %r38 = icmp ne i8 %r37, 0
  store i64 0, ptr %r39
  br i1 %r38, label %if_t_4, label %if_e_5
if_t_4:
  %r40 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r41 = call ptr @bs_alloc(i32 7, i32 12, i64 16)
  %r42 = getelementptr inbounds i8, ptr %r41, i64 16
  store i64 12, ptr %r42
  %r43 = zext i1 true to i64
  %r44 = getelementptr inbounds i8, ptr %r41, i64 24
  store i64 %r43, ptr %r44
  call void @bs_inc_rc(ptr %r41)
  %r45 = getelementptr inbounds i8, ptr %r40, i64 16
  store ptr %r41, ptr %r45
  %r46 = load i64, ptr %r11
  %r47 = add i64 %r46, 1
  %r48 = getelementptr inbounds i8, ptr %r40, i64 24
  store i64 %r47, ptr %r48
  %r49 = load ptr, ptr %r35
  %r50 = icmp ne ptr %r49, %r40
  br i1 %r50, label %arc_d_7, label %arc_s_8
arc_d_7:
  call void @bs_dec_rc(ptr %r49)
  br label %arc_s_8
arc_s_8:
  %r51 = load ptr, ptr %r31
  %r52 = icmp ne ptr %r51, %r40
  br i1 %r52, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r51)
  br label %arc_s_10
arc_s_10:
  ret ptr %r40
if_e_5:
  br label %if_x_6
if_x_6:
  %r53 = load i64, ptr %r39
  %r54 = inttoptr i64 %r53 to ptr
  %r55 = load ptr, ptr %r35
  %r56 = call i8 @bs_str_eq(ptr %r55, ptr @.str_15)
  %r57 = icmp ne i8 %r56, 0
  store i64 0, ptr %r58
  br i1 %r57, label %if_t_11, label %if_e_12
if_t_11:
  %r59 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r60 = call ptr @bs_alloc(i32 7, i32 12, i64 16)
  %r61 = getelementptr inbounds i8, ptr %r60, i64 16
  store i64 12, ptr %r61
  %r62 = zext i1 false to i64
  %r63 = getelementptr inbounds i8, ptr %r60, i64 24
  store i64 %r62, ptr %r63
  call void @bs_inc_rc(ptr %r60)
  %r64 = getelementptr inbounds i8, ptr %r59, i64 16
  store ptr %r60, ptr %r64
  %r65 = load i64, ptr %r11
  %r66 = add i64 %r65, 1
  %r67 = getelementptr inbounds i8, ptr %r59, i64 24
  store i64 %r66, ptr %r67
  %r68 = load ptr, ptr %r35
  %r69 = icmp ne ptr %r68, %r59
  br i1 %r69, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r68)
  br label %arc_s_15
arc_s_15:
  %r70 = load ptr, ptr %r31
  %r71 = icmp ne ptr %r70, %r59
  br i1 %r71, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r70)
  br label %arc_s_17
arc_s_17:
  ret ptr %r59
if_e_12:
  br label %if_x_13
if_x_13:
  %r72 = load i64, ptr %r58
  %r73 = inttoptr i64 %r72 to ptr
  %r74 = load ptr, ptr %r31
  %r75 = getelementptr inbounds i8, ptr %r74, i64 16
  %r76 = load ptr, ptr %r75
  store i64 0, ptr %r77
  %r78 = getelementptr inbounds i8, ptr %r76, i64 16
  %r79 = load i64, ptr %r78
  %r80 = icmp eq i64 %r79, 62
  br i1 %r80, label %m_arm_19, label %m_next_20
m_arm_19:
  store i64 0, ptr %r81
  br i1 true, label %if_t_21, label %if_e_22
if_t_21:
  %r82 = load ptr, ptr %r35
  %r83 = call ptr @bs_str_to_int(ptr %r82)
  %r84 = getelementptr inbounds i8, ptr %r83, i64 16
  %r85 = load i64, ptr %r84
  %r86 = icmp eq i64 %r85, 0
  br i1 %r86, label %coal_fb_24, label %coal_ok_25
coal_fb_24:
  store i64 0, ptr %r87
  br label %coal_end_26
coal_ok_25:
  %r88 = getelementptr inbounds i8, ptr %r83, i64 24
  %r89 = load i64, ptr %r88
  store i64 %r89, ptr %r87
  br label %coal_end_26
coal_end_26:
  %r90 = load i64, ptr %r87
  store i64 %r90, ptr %r91
  %r92 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r93 = call ptr @bs_alloc(i32 7, i32 10, i64 16)
  %r94 = getelementptr inbounds i8, ptr %r93, i64 16
  store i64 10, ptr %r94
  %r95 = load i64, ptr %r91
  %r96 = getelementptr inbounds i8, ptr %r93, i64 24
  store i64 %r95, ptr %r96
  call void @bs_inc_rc(ptr %r93)
  %r97 = getelementptr inbounds i8, ptr %r92, i64 16
  store ptr %r93, ptr %r97
  %r98 = load i64, ptr %r11
  %r99 = add i64 %r98, 1
  %r100 = getelementptr inbounds i8, ptr %r92, i64 24
  store i64 %r99, ptr %r100
  %r101 = load ptr, ptr %r35
  %r102 = icmp ne ptr %r101, %r92
  br i1 %r102, label %arc_d_27, label %arc_s_28
arc_d_27:
  call void @bs_dec_rc(ptr %r101)
  br label %arc_s_28
arc_s_28:
  %r103 = load ptr, ptr %r31
  %r104 = icmp ne ptr %r103, %r92
  br i1 %r104, label %arc_d_29, label %arc_s_30
arc_d_29:
  call void @bs_dec_rc(ptr %r103)
  br label %arc_s_30
arc_s_30:
  ret ptr %r92
if_e_22:
  br label %if_x_23
if_x_23:
  %r105 = load i64, ptr %r81
  %r106 = inttoptr i64 %r105 to ptr
  %r107 = ptrtoint ptr %r106 to i64
  store i64 %r107, ptr %r77
  br label %m_end_18
m_next_20:
  %r108 = getelementptr inbounds i8, ptr %r76, i64 16
  %r109 = load i64, ptr %r108
  %r110 = icmp eq i64 %r109, 63
  br i1 %r110, label %m_arm_31, label %m_next_32
m_arm_31:
  store i64 0, ptr %r111
  br i1 true, label %if_t_33, label %if_e_34
if_t_33:
  %r112 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r113 = call ptr @bs_alloc(i32 7, i32 11, i64 16)
  %r114 = getelementptr inbounds i8, ptr %r113, i64 16
  store i64 11, ptr %r114
  %r115 = load ptr, ptr %r35
  call void @bs_inc_rc(ptr %r115)
  %r116 = ptrtoint ptr %r115 to i64
  %r117 = getelementptr inbounds i8, ptr %r113, i64 24
  store i64 %r116, ptr %r117
  call void @bs_inc_rc(ptr %r113)
  %r118 = getelementptr inbounds i8, ptr %r112, i64 16
  store ptr %r113, ptr %r118
  %r119 = load i64, ptr %r11
  %r120 = add i64 %r119, 1
  %r121 = getelementptr inbounds i8, ptr %r112, i64 24
  store i64 %r120, ptr %r121
  %r122 = load ptr, ptr %r35
  %r123 = icmp ne ptr %r122, %r112
  br i1 %r123, label %arc_d_36, label %arc_s_37
arc_d_36:
  call void @bs_dec_rc(ptr %r122)
  br label %arc_s_37
arc_s_37:
  %r124 = load ptr, ptr %r31
  %r125 = icmp ne ptr %r124, %r112
  br i1 %r125, label %arc_d_38, label %arc_s_39
arc_d_38:
  call void @bs_dec_rc(ptr %r124)
  br label %arc_s_39
arc_s_39:
  ret ptr %r112
if_e_34:
  br label %if_x_35
if_x_35:
  %r126 = load i64, ptr %r111
  %r127 = inttoptr i64 %r126 to ptr
  %r128 = ptrtoint ptr %r127 to i64
  store i64 %r128, ptr %r77
  br label %m_end_18
m_next_32:
  %r129 = getelementptr inbounds i8, ptr %r76, i64 16
  %r130 = load i64, ptr %r129
  %r131 = icmp eq i64 %r130, 64
  br i1 %r131, label %m_arm_40, label %m_next_41
m_arm_40:
  store i64 0, ptr %r132
  br i1 true, label %if_t_42, label %if_e_43
if_t_42:
  %r133 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r134 = call ptr @bs_alloc(i32 7, i32 13, i64 16)
  %r135 = getelementptr inbounds i8, ptr %r134, i64 16
  store i64 13, ptr %r135
  %r136 = load ptr, ptr %r35
  %r137 = call ptr @bs_fn_core_full_parser_bs_unescape_str_lit(ptr %r136)
  call void @bs_inc_rc(ptr %r137)
  %r138 = ptrtoint ptr %r137 to i64
  %r139 = getelementptr inbounds i8, ptr %r134, i64 24
  store i64 %r138, ptr %r139
  call void @bs_inc_rc(ptr %r134)
  %r140 = getelementptr inbounds i8, ptr %r133, i64 16
  store ptr %r134, ptr %r140
  %r141 = load i64, ptr %r11
  %r142 = add i64 %r141, 1
  %r143 = getelementptr inbounds i8, ptr %r133, i64 24
  store i64 %r142, ptr %r143
  %r144 = load ptr, ptr %r35
  %r145 = icmp ne ptr %r144, %r133
  br i1 %r145, label %arc_d_45, label %arc_s_46
arc_d_45:
  call void @bs_dec_rc(ptr %r144)
  br label %arc_s_46
arc_s_46:
  %r146 = load ptr, ptr %r31
  %r147 = icmp ne ptr %r146, %r133
  br i1 %r147, label %arc_d_47, label %arc_s_48
arc_d_47:
  call void @bs_dec_rc(ptr %r146)
  br label %arc_s_48
arc_s_48:
  ret ptr %r133
if_e_43:
  br label %if_x_44
if_x_44:
  %r148 = load i64, ptr %r132
  %r149 = inttoptr i64 %r148 to ptr
  %r150 = ptrtoint ptr %r149 to i64
  store i64 %r150, ptr %r77
  br label %m_end_18
m_next_41:
  store i64 0, ptr %r151
  br i1 true, label %if_t_49, label %if_e_50
if_t_49:
  store i64 0, ptr %r151
  br label %if_x_51
if_e_50:
  br label %if_x_51
if_x_51:
  %r152 = load i64, ptr %r151
  store i64 %r152, ptr %r77
  br label %m_end_18
m_end_18:
  %r153 = load i64, ptr %r77
  %r154 = inttoptr i64 %r153 to ptr
  %r155 = load ptr, ptr %r35
  %r156 = call i8 @bs_str_eq(ptr %r155, ptr @.str_16)
  %r157 = icmp ne i8 %r156, 0
  store i64 0, ptr %r158
  br i1 %r157, label %if_t_52, label %if_e_53
if_t_52:
  %r159 = load ptr, ptr %r1
  %r160 = load i64, ptr %r11
  %r161 = add i64 %r160, 1
  %r162 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r159, i64 %r161)
  store i64 %r162, ptr %r163
  %r165 = load i64, ptr %r163
  %r166 = load i64, ptr %r7
  %r167 = icmp slt i64 %r165, %r166
  store i1 %r167, ptr %r164
  br i1 %r167, label %sc_rhs_55, label %sc_end_56
sc_rhs_55:
  %r168 = load ptr, ptr %r1
  %r169 = load i64, ptr %r163
  %r170 = getelementptr inbounds i8, ptr %r168, i64 24
  %r171 = load ptr, ptr %r170
  %r172 = getelementptr inbounds i64, ptr %r171, i64 %r169
  %r173 = load i64, ptr %r172
  %r174 = inttoptr i64 %r173 to ptr
  %r175 = getelementptr inbounds i8, ptr %r174, i64 24
  %r176 = load ptr, ptr %r175
  %r177 = call i8 @bs_str_eq(ptr %r176, ptr @.str_17)
  %r178 = icmp ne i8 %r177, 0
  store i1 %r178, ptr %r164
  br label %sc_end_56
sc_end_56:
  %r179 = load i1, ptr %r164
  store i64 0, ptr %r180
  br i1 %r179, label %if_t_57, label %if_e_58
if_t_57:
  %r181 = load ptr, ptr %r1
  %r182 = load i64, ptr %r163
  %r183 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r181, i64 %r182)
  store ptr %r183, ptr %r184
  %r185 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r186 = call ptr @bs_alloc(i32 7, i32 28, i64 32)
  %r187 = getelementptr inbounds i8, ptr %r186, i64 16
  store i64 28, ptr %r187
  %r188 = call ptr @bs_alloc(i32 7, i32 12, i64 16)
  %r189 = getelementptr inbounds i8, ptr %r188, i64 16
  store i64 12, ptr %r189
  %r190 = zext i1 true to i64
  %r191 = getelementptr inbounds i8, ptr %r188, i64 24
  store i64 %r190, ptr %r191
  call void @bs_inc_rc(ptr %r188)
  %r192 = ptrtoint ptr %r188 to i64
  %r193 = getelementptr inbounds i8, ptr %r186, i64 24
  store i64 %r192, ptr %r193
  %r194 = load ptr, ptr %r184
  %r195 = getelementptr inbounds i8, ptr %r194, i64 16
  %r196 = load ptr, ptr %r195
  call void @bs_inc_rc(ptr %r196)
  %r197 = ptrtoint ptr %r196 to i64
  %r198 = getelementptr inbounds i8, ptr %r186, i64 32
  store i64 %r197, ptr %r198
  %r199 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r199)
  %r200 = ptrtoint ptr %r199 to i64
  %r201 = getelementptr inbounds i8, ptr %r186, i64 40
  store i64 %r200, ptr %r201
  call void @bs_inc_rc(ptr %r186)
  %r202 = getelementptr inbounds i8, ptr %r185, i64 16
  store ptr %r186, ptr %r202
  %r203 = load ptr, ptr %r184
  %r204 = getelementptr inbounds i8, ptr %r203, i64 24
  %r205 = load i64, ptr %r204
  %r206 = getelementptr inbounds i8, ptr %r185, i64 24
  store i64 %r205, ptr %r206
  %r207 = load ptr, ptr %r184
  %r208 = icmp ne ptr %r207, %r185
  br i1 %r208, label %arc_d_60, label %arc_s_61
arc_d_60:
  call void @bs_dec_rc(ptr %r207)
  br label %arc_s_61
arc_s_61:
  %r209 = ptrtoint ptr %r185 to i64
  store i64 %r209, ptr %r180
  br label %if_x_59
if_e_58:
  %r210 = load ptr, ptr %r1
  %r211 = load i64, ptr %r163
  %r212 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r210, i64 %r211)
  %r213 = ptrtoint ptr %r212 to i64
  store i64 %r213, ptr %r180
  br label %if_x_59
if_x_59:
  %r214 = load i64, ptr %r180
  %r215 = inttoptr i64 %r214 to ptr
  store ptr %r215, ptr %r216
  call void @bs_inc_rc(ptr %r215)
  %r217 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r218 = call ptr @bs_alloc(i32 7, i32 27, i64 24)
  %r219 = getelementptr inbounds i8, ptr %r218, i64 16
  store i64 27, ptr %r219
  %r220 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r220)
  %r221 = ptrtoint ptr %r220 to i64
  %r222 = getelementptr inbounds i8, ptr %r218, i64 24
  store i64 %r221, ptr %r222
  %r223 = load ptr, ptr %r216
  %r224 = getelementptr inbounds i8, ptr %r223, i64 16
  %r225 = load ptr, ptr %r224
  call void @bs_inc_rc(ptr %r225)
  %r226 = ptrtoint ptr %r225 to i64
  %r227 = getelementptr inbounds i8, ptr %r218, i64 32
  store i64 %r226, ptr %r227
  call void @bs_inc_rc(ptr %r218)
  %r228 = getelementptr inbounds i8, ptr %r217, i64 16
  store ptr %r218, ptr %r228
  %r229 = load ptr, ptr %r216
  %r230 = getelementptr inbounds i8, ptr %r229, i64 24
  %r231 = load i64, ptr %r230
  %r232 = getelementptr inbounds i8, ptr %r217, i64 24
  store i64 %r231, ptr %r232
  %r233 = load ptr, ptr %r216
  %r234 = icmp ne ptr %r233, %r217
  br i1 %r234, label %arc_d_62, label %arc_s_63
arc_d_62:
  call void @bs_dec_rc(ptr %r233)
  br label %arc_s_63
arc_s_63:
  %r235 = load ptr, ptr %r35
  %r236 = icmp ne ptr %r235, %r217
  br i1 %r236, label %arc_d_64, label %arc_s_65
arc_d_64:
  call void @bs_dec_rc(ptr %r235)
  br label %arc_s_65
arc_s_65:
  %r237 = load ptr, ptr %r31
  %r238 = icmp ne ptr %r237, %r217
  br i1 %r238, label %arc_d_66, label %arc_s_67
arc_d_66:
  call void @bs_dec_rc(ptr %r237)
  br label %arc_s_67
arc_s_67:
  ret ptr %r217
if_e_53:
  br label %if_x_54
if_x_54:
  %r239 = load i64, ptr %r158
  %r240 = inttoptr i64 %r239 to ptr
  %r241 = load ptr, ptr %r35
  %r242 = call i8 @bs_str_eq(ptr %r241, ptr @.str_18)
  %r243 = icmp ne i8 %r242, 0
  store i64 0, ptr %r244
  br i1 %r243, label %if_t_68, label %if_e_69
if_t_68:
  %r245 = load i64, ptr %r11
  %r246 = add i64 %r245, 1
  store i64 %r246, ptr %r247
  %r248 = call ptr @bs_list_alloc(i64 0)
  store ptr %r248, ptr %r249
  store i1 false, ptr %r250
  br label %w_c_71
w_c_71:
  %r251 = load i64, ptr %r247
  %r252 = load i64, ptr %r7
  %r253 = icmp slt i64 %r251, %r252
  br i1 %r253, label %w_b_72, label %w_e_73
w_b_72:
  %r254 = load ptr, ptr %r1
  %r255 = load i64, ptr %r247
  %r256 = getelementptr inbounds i8, ptr %r254, i64 24
  %r257 = load ptr, ptr %r256
  %r258 = getelementptr inbounds i64, ptr %r257, i64 %r255
  %r259 = load i64, ptr %r258
  %r260 = inttoptr i64 %r259 to ptr
  %r261 = getelementptr inbounds i8, ptr %r260, i64 24
  %r262 = load ptr, ptr %r261
  store ptr %r262, ptr %r263
  call void @bs_inc_rc(ptr %r262)
  %r264 = load ptr, ptr %r263
  %r265 = call i8 @bs_str_eq(ptr %r264, ptr @.str_18)
  %r266 = icmp ne i8 %r265, 0
  store i64 0, ptr %r267
  br i1 %r266, label %if_t_74, label %if_e_75
if_t_74:
  store i1 true, ptr %r250
  %r268 = load i64, ptr %r247
  %r269 = add i64 %r268, 1
  store i64 %r269, ptr %r247
  br label %w_e_73
if_e_75:
  br label %if_x_76
if_x_76:
  %r270 = load i64, ptr %r267
  %r271 = load ptr, ptr %r263
  %r272 = call i8 @bs_str_eq(ptr %r271, ptr @.str_19)
  %r273 = icmp ne i8 %r272, 0
  store i64 0, ptr %r274
  br i1 %r273, label %if_t_77, label %if_e_78
if_t_77:
  %r275 = load i64, ptr %r247
  %r276 = add i64 %r275, 1
  store i64 %r276, ptr %r247
  br label %w_c_71
if_e_78:
  br label %if_x_79
if_x_79:
  %r277 = load i64, ptr %r274
  %r279 = load ptr, ptr %r263
  %r280 = call i8 @bs_str_eq(ptr %r279, ptr @.str_1)
  %r281 = icmp ne i8 %r280, 0
  store i1 %r281, ptr %r278
  br i1 %r281, label %sc_end_81, label %sc_rhs_80
sc_rhs_80:
  %r282 = load ptr, ptr %r263
  %r283 = call i8 @bs_str_eq(ptr %r282, ptr @.str_3)
  %r284 = icmp ne i8 %r283, 0
  store i1 %r284, ptr %r278
  br label %sc_end_81
sc_end_81:
  %r285 = load i1, ptr %r278
  store i64 0, ptr %r286
  br i1 %r285, label %if_t_82, label %if_e_83
if_t_82:
  br label %w_e_73
if_e_83:
  br label %if_x_84
if_x_84:
  %r287 = load i64, ptr %r286
  %r288 = load ptr, ptr %r249
  %r289 = load ptr, ptr %r263
  call void @bs_inc_rc(ptr %r289)
  %r290 = ptrtoint ptr %r289 to i64
  %r291 = call ptr @bs_list_push(ptr %r288, i64 %r290)
  store ptr %r291, ptr %r249
  %r292 = load i64, ptr %r247
  %r293 = add i64 %r292, 1
  store i64 %r293, ptr %r247
  %r294 = load ptr, ptr %r263
  call void @bs_dec_rc(ptr %r294)
  br label %w_c_71
w_e_73:
  %r295 = load i1, ptr %r250
  store i64 0, ptr %r296
  br i1 %r295, label %if_t_85, label %if_e_86
if_t_85:
  %r297 = load ptr, ptr %r1
  %r298 = load i64, ptr %r247
  %r299 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r297, i64 %r298)
  store i64 %r299, ptr %r300
  %r302 = load i64, ptr %r300
  %r303 = load i64, ptr %r7
  %r304 = icmp slt i64 %r302, %r303
  store i1 %r304, ptr %r301
  br i1 %r304, label %sc_rhs_88, label %sc_end_89
sc_rhs_88:
  %r305 = load ptr, ptr %r1
  %r306 = load i64, ptr %r300
  %r307 = getelementptr inbounds i8, ptr %r305, i64 24
  %r308 = load ptr, ptr %r307
  %r309 = getelementptr inbounds i64, ptr %r308, i64 %r306
  %r310 = load i64, ptr %r309
  %r311 = inttoptr i64 %r310 to ptr
  %r312 = getelementptr inbounds i8, ptr %r311, i64 24
  %r313 = load ptr, ptr %r312
  %r314 = call i8 @bs_str_eq(ptr %r313, ptr @.str_17)
  %r315 = icmp ne i8 %r314, 0
  store i1 %r315, ptr %r301
  br label %sc_end_89
sc_end_89:
  %r316 = load i1, ptr %r301
  store i64 0, ptr %r317
  br i1 %r316, label %if_t_90, label %if_e_91
if_t_90:
  %r318 = load ptr, ptr %r1
  %r319 = load i64, ptr %r300
  %r320 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r318, i64 %r319)
  store ptr %r320, ptr %r321
  %r322 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r323 = call ptr @bs_alloc(i32 7, i32 28, i64 32)
  %r324 = getelementptr inbounds i8, ptr %r323, i64 16
  store i64 28, ptr %r324
  %r325 = call ptr @bs_alloc(i32 7, i32 12, i64 16)
  %r326 = getelementptr inbounds i8, ptr %r325, i64 16
  store i64 12, ptr %r326
  %r327 = zext i1 true to i64
  %r328 = getelementptr inbounds i8, ptr %r325, i64 24
  store i64 %r327, ptr %r328
  call void @bs_inc_rc(ptr %r325)
  %r329 = ptrtoint ptr %r325 to i64
  %r330 = getelementptr inbounds i8, ptr %r323, i64 24
  store i64 %r329, ptr %r330
  %r331 = load ptr, ptr %r321
  %r332 = getelementptr inbounds i8, ptr %r331, i64 16
  %r333 = load ptr, ptr %r332
  call void @bs_inc_rc(ptr %r333)
  %r334 = ptrtoint ptr %r333 to i64
  %r335 = getelementptr inbounds i8, ptr %r323, i64 32
  store i64 %r334, ptr %r335
  %r336 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r336)
  %r337 = ptrtoint ptr %r336 to i64
  %r338 = getelementptr inbounds i8, ptr %r323, i64 40
  store i64 %r337, ptr %r338
  call void @bs_inc_rc(ptr %r323)
  %r339 = getelementptr inbounds i8, ptr %r322, i64 16
  store ptr %r323, ptr %r339
  %r340 = load ptr, ptr %r321
  %r341 = getelementptr inbounds i8, ptr %r340, i64 24
  %r342 = load i64, ptr %r341
  %r343 = getelementptr inbounds i8, ptr %r322, i64 24
  store i64 %r342, ptr %r343
  %r344 = load ptr, ptr %r321
  %r345 = icmp ne ptr %r344, %r322
  br i1 %r345, label %arc_d_93, label %arc_s_94
arc_d_93:
  call void @bs_dec_rc(ptr %r344)
  br label %arc_s_94
arc_s_94:
  %r346 = ptrtoint ptr %r322 to i64
  store i64 %r346, ptr %r317
  br label %if_x_92
if_e_91:
  %r347 = load ptr, ptr %r1
  %r348 = load i64, ptr %r300
  %r349 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r347, i64 %r348)
  %r350 = ptrtoint ptr %r349 to i64
  store i64 %r350, ptr %r317
  br label %if_x_92
if_x_92:
  %r351 = load i64, ptr %r317
  %r352 = inttoptr i64 %r351 to ptr
  store ptr %r352, ptr %r353
  call void @bs_inc_rc(ptr %r352)
  %r354 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r355 = call ptr @bs_alloc(i32 7, i32 27, i64 24)
  %r356 = getelementptr inbounds i8, ptr %r355, i64 16
  store i64 27, ptr %r356
  %r357 = load ptr, ptr %r249
  call void @bs_inc_rc(ptr %r357)
  %r358 = ptrtoint ptr %r357 to i64
  %r359 = getelementptr inbounds i8, ptr %r355, i64 24
  store i64 %r358, ptr %r359
  %r360 = load ptr, ptr %r353
  %r361 = getelementptr inbounds i8, ptr %r360, i64 16
  %r362 = load ptr, ptr %r361
  call void @bs_inc_rc(ptr %r362)
  %r363 = ptrtoint ptr %r362 to i64
  %r364 = getelementptr inbounds i8, ptr %r355, i64 32
  store i64 %r363, ptr %r364
  call void @bs_inc_rc(ptr %r355)
  %r365 = getelementptr inbounds i8, ptr %r354, i64 16
  store ptr %r355, ptr %r365
  %r366 = load ptr, ptr %r353
  %r367 = getelementptr inbounds i8, ptr %r366, i64 24
  %r368 = load i64, ptr %r367
  %r369 = getelementptr inbounds i8, ptr %r354, i64 24
  store i64 %r368, ptr %r369
  %r370 = load ptr, ptr %r353
  %r371 = icmp ne ptr %r370, %r354
  br i1 %r371, label %arc_d_95, label %arc_s_96
arc_d_95:
  call void @bs_dec_rc(ptr %r370)
  br label %arc_s_96
arc_s_96:
  %r372 = load ptr, ptr %r249
  %r373 = icmp ne ptr %r372, %r354
  br i1 %r373, label %arc_d_97, label %arc_s_98
arc_d_97:
  call void @bs_dec_rc(ptr %r372)
  br label %arc_s_98
arc_s_98:
  %r374 = load ptr, ptr %r35
  %r375 = icmp ne ptr %r374, %r354
  br i1 %r375, label %arc_d_99, label %arc_s_100
arc_d_99:
  call void @bs_dec_rc(ptr %r374)
  br label %arc_s_100
arc_s_100:
  %r376 = load ptr, ptr %r31
  %r377 = icmp ne ptr %r376, %r354
  br i1 %r377, label %arc_d_101, label %arc_s_102
arc_d_101:
  call void @bs_dec_rc(ptr %r376)
  br label %arc_s_102
arc_s_102:
  ret ptr %r354
if_e_86:
  br label %if_x_87
if_x_87:
  %r378 = load i64, ptr %r296
  %r379 = inttoptr i64 %r378 to ptr
  call void @bs_inc_rc(ptr %r379)
  %r380 = load ptr, ptr %r249
  %r381 = icmp ne ptr %r380, %r379
  br i1 %r381, label %arc_d_103, label %arc_s_104
arc_d_103:
  call void @bs_dec_rc(ptr %r380)
  br label %arc_s_104
arc_s_104:
  %r382 = ptrtoint ptr %r379 to i64
  store i64 %r382, ptr %r244
  br label %if_x_70
if_e_69:
  br label %if_x_70
if_x_70:
  %r383 = load i64, ptr %r244
  %r384 = inttoptr i64 %r383 to ptr
  %r385 = load ptr, ptr %r35
  %r386 = call i8 @bs_str_eq(ptr %r385, ptr @.str_9)
  %r387 = icmp ne i8 %r386, 0
  store i64 0, ptr %r388
  br i1 %r387, label %if_t_105, label %if_e_106
if_t_105:
  %r389 = load ptr, ptr %r1
  %r390 = load i64, ptr %r11
  %r391 = add i64 %r390, 1
  %r392 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r389, i64 %r391)
  store i64 %r392, ptr %r11
  %r394 = load i64, ptr %r11
  %r395 = load i64, ptr %r7
  %r396 = icmp slt i64 %r394, %r395
  store i1 %r396, ptr %r393
  br i1 %r396, label %sc_rhs_108, label %sc_end_109
sc_rhs_108:
  %r397 = load ptr, ptr %r1
  %r398 = load i64, ptr %r11
  %r399 = getelementptr inbounds i8, ptr %r397, i64 24
  %r400 = load ptr, ptr %r399
  %r401 = getelementptr inbounds i64, ptr %r400, i64 %r398
  %r402 = load i64, ptr %r401
  %r403 = inttoptr i64 %r402 to ptr
  %r404 = getelementptr inbounds i8, ptr %r403, i64 24
  %r405 = load ptr, ptr %r404
  %r406 = call i8 @bs_str_eq(ptr %r405, ptr @.str_10)
  %r407 = icmp ne i8 %r406, 0
  store i1 %r407, ptr %r393
  br label %sc_end_109
sc_end_109:
  %r408 = load i1, ptr %r393
  store i64 0, ptr %r409
  br i1 %r408, label %if_t_110, label %if_e_111
if_t_110:
  %r410 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r411 = call ptr @bs_alloc(i32 7, i32 14, i64 16)
  %r412 = getelementptr inbounds i8, ptr %r411, i64 16
  store i64 14, ptr %r412
  call void @bs_inc_rc(ptr %r411)
  %r413 = getelementptr inbounds i8, ptr %r410, i64 16
  store ptr %r411, ptr %r413
  %r414 = load i64, ptr %r11
  %r415 = add i64 %r414, 1
  %r416 = getelementptr inbounds i8, ptr %r410, i64 24
  store i64 %r415, ptr %r416
  %r417 = load ptr, ptr %r35
  %r418 = icmp ne ptr %r417, %r410
  br i1 %r418, label %arc_d_113, label %arc_s_114
arc_d_113:
  call void @bs_dec_rc(ptr %r417)
  br label %arc_s_114
arc_s_114:
  %r419 = load ptr, ptr %r31
  %r420 = icmp ne ptr %r419, %r410
  br i1 %r420, label %arc_d_115, label %arc_s_116
arc_d_115:
  call void @bs_dec_rc(ptr %r419)
  br label %arc_s_116
arc_s_116:
  ret ptr %r410
if_e_111:
  br label %if_x_112
if_x_112:
  %r421 = load i64, ptr %r409
  %r422 = inttoptr i64 %r421 to ptr
  %r423 = load ptr, ptr %r1
  %r424 = load i64, ptr %r11
  %r425 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r423, i64 %r424)
  store ptr %r425, ptr %r426
  %r427 = load ptr, ptr %r1
  %r428 = load ptr, ptr %r426
  %r429 = getelementptr inbounds i8, ptr %r428, i64 24
  %r430 = load i64, ptr %r429
  %r431 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r427, i64 %r430)
  store i64 %r431, ptr %r432
  %r434 = load i64, ptr %r432
  %r435 = load i64, ptr %r7
  %r436 = icmp slt i64 %r434, %r435
  store i1 %r436, ptr %r433
  br i1 %r436, label %sc_rhs_117, label %sc_end_118
sc_rhs_117:
  %r437 = load ptr, ptr %r1
  %r438 = load i64, ptr %r432
  %r439 = getelementptr inbounds i8, ptr %r437, i64 24
  %r440 = load ptr, ptr %r439
  %r441 = getelementptr inbounds i64, ptr %r440, i64 %r438
  %r442 = load i64, ptr %r441
  %r443 = inttoptr i64 %r442 to ptr
  %r444 = getelementptr inbounds i8, ptr %r443, i64 24
  %r445 = load ptr, ptr %r444
  %r446 = call i8 @bs_str_eq(ptr %r445, ptr @.str_10)
  %r447 = icmp ne i8 %r446, 0
  store i1 %r447, ptr %r433
  br label %sc_end_118
sc_end_118:
  %r448 = load i1, ptr %r433
  store i64 0, ptr %r449
  br i1 %r448, label %if_t_119, label %if_e_120
if_t_119:
  %r450 = load i64, ptr %r432
  %r451 = add i64 %r450, 1
  store i64 %r451, ptr %r432
  store i64 0, ptr %r449
  br label %if_x_121
if_e_120:
  br label %if_x_121
if_x_121:
  %r452 = load i64, ptr %r449
  %r453 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r454 = load ptr, ptr %r426
  %r455 = getelementptr inbounds i8, ptr %r454, i64 16
  %r456 = load ptr, ptr %r455
  call void @bs_inc_rc(ptr %r456)
  %r457 = getelementptr inbounds i8, ptr %r453, i64 16
  store ptr %r456, ptr %r457
  %r458 = load i64, ptr %r432
  %r459 = getelementptr inbounds i8, ptr %r453, i64 24
  store i64 %r458, ptr %r459
  %r460 = load ptr, ptr %r426
  %r461 = icmp ne ptr %r460, %r453
  br i1 %r461, label %arc_d_122, label %arc_s_123
arc_d_122:
  call void @bs_dec_rc(ptr %r460)
  br label %arc_s_123
arc_s_123:
  %r462 = load ptr, ptr %r35
  %r463 = icmp ne ptr %r462, %r453
  br i1 %r463, label %arc_d_124, label %arc_s_125
arc_d_124:
  call void @bs_dec_rc(ptr %r462)
  br label %arc_s_125
arc_s_125:
  %r464 = load ptr, ptr %r31
  %r465 = icmp ne ptr %r464, %r453
  br i1 %r465, label %arc_d_126, label %arc_s_127
arc_d_126:
  call void @bs_dec_rc(ptr %r464)
  br label %arc_s_127
arc_s_127:
  ret ptr %r453
if_e_106:
  br label %if_x_107
if_x_107:
  %r466 = load i64, ptr %r388
  %r467 = inttoptr i64 %r466 to ptr
  %r468 = load ptr, ptr %r35
  %r469 = call i8 @bs_str_eq(ptr %r468, ptr @.str_20)
  %r470 = icmp ne i8 %r469, 0
  store i64 0, ptr %r471
  br i1 %r470, label %if_t_128, label %if_e_129
if_t_128:
  %r472 = load ptr, ptr %r1
  %r473 = load i64, ptr %r11
  %r474 = add i64 %r473, 1
  %r475 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r472, i64 %r474)
  store i64 %r475, ptr %r11
  %r476 = call ptr @bs_list_alloc(i64 0)
  store ptr %r476, ptr %r477
  br label %w_c_131
w_c_131:
  %r479 = load i64, ptr %r11
  %r480 = load i64, ptr %r7
  %r481 = icmp slt i64 %r479, %r480
  store i1 %r481, ptr %r478
  br i1 %r481, label %sc_rhs_134, label %sc_end_135
sc_rhs_134:
  %r482 = load ptr, ptr %r1
  %r483 = load i64, ptr %r11
  %r484 = getelementptr inbounds i8, ptr %r482, i64 24
  %r485 = load ptr, ptr %r484
  %r486 = getelementptr inbounds i64, ptr %r485, i64 %r483
  %r487 = load i64, ptr %r486
  %r488 = inttoptr i64 %r487 to ptr
  %r489 = getelementptr inbounds i8, ptr %r488, i64 24
  %r490 = load ptr, ptr %r489
  %r491 = call i8 @bs_str_eq(ptr %r490, ptr @.str_21)
  %r492 = icmp ne i8 %r491, 0
  %r493 = xor i1 %r492, true
  store i1 %r493, ptr %r478
  br label %sc_end_135
sc_end_135:
  %r494 = load i1, ptr %r478
  br i1 %r494, label %w_b_132, label %w_e_133
w_b_132:
  %r495 = load ptr, ptr %r1
  %r496 = load i64, ptr %r11
  %r497 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r495, i64 %r496)
  store ptr %r497, ptr %r498
  %r499 = load ptr, ptr %r477
  %r500 = load ptr, ptr %r498
  %r501 = getelementptr inbounds i8, ptr %r500, i64 16
  %r502 = load ptr, ptr %r501
  call void @bs_inc_rc(ptr %r502)
  %r503 = ptrtoint ptr %r502 to i64
  %r504 = call ptr @bs_list_push(ptr %r499, i64 %r503)
  store ptr %r504, ptr %r477
  %r505 = load ptr, ptr %r1
  %r506 = load ptr, ptr %r498
  %r507 = getelementptr inbounds i8, ptr %r506, i64 24
  %r508 = load i64, ptr %r507
  %r509 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r505, i64 %r508)
  store i64 %r509, ptr %r11
  %r511 = load i64, ptr %r11
  %r512 = load i64, ptr %r7
  %r513 = icmp slt i64 %r511, %r512
  store i1 %r513, ptr %r510
  br i1 %r513, label %sc_rhs_136, label %sc_end_137
sc_rhs_136:
  %r514 = load ptr, ptr %r1
  %r515 = load i64, ptr %r11
  %r516 = getelementptr inbounds i8, ptr %r514, i64 24
  %r517 = load ptr, ptr %r516
  %r518 = getelementptr inbounds i64, ptr %r517, i64 %r515
  %r519 = load i64, ptr %r518
  %r520 = inttoptr i64 %r519 to ptr
  %r521 = getelementptr inbounds i8, ptr %r520, i64 24
  %r522 = load ptr, ptr %r521
  %r523 = call i8 @bs_str_eq(ptr %r522, ptr @.str_19)
  %r524 = icmp ne i8 %r523, 0
  store i1 %r524, ptr %r510
  br label %sc_end_137
sc_end_137:
  %r525 = load i1, ptr %r510
  store i64 0, ptr %r526
  br i1 %r525, label %if_t_138, label %if_e_139
if_t_138:
  %r527 = load ptr, ptr %r1
  %r528 = load i64, ptr %r11
  %r529 = add i64 %r528, 1
  %r530 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r527, i64 %r529)
  store i64 %r530, ptr %r11
  store i64 0, ptr %r526
  br label %if_x_140
if_e_139:
  br label %w_e_133
if_x_140:
  %r531 = load i64, ptr %r526
  %r532 = load ptr, ptr %r498
  call void @bs_dec_rc(ptr %r532)
  br label %w_c_131
w_e_133:
  %r534 = load i64, ptr %r11
  %r535 = load i64, ptr %r7
  %r536 = icmp slt i64 %r534, %r535
  store i1 %r536, ptr %r533
  br i1 %r536, label %sc_rhs_141, label %sc_end_142
sc_rhs_141:
  %r537 = load ptr, ptr %r1
  %r538 = load i64, ptr %r11
  %r539 = getelementptr inbounds i8, ptr %r537, i64 24
  %r540 = load ptr, ptr %r539
  %r541 = getelementptr inbounds i64, ptr %r540, i64 %r538
  %r542 = load i64, ptr %r541
  %r543 = inttoptr i64 %r542 to ptr
  %r544 = getelementptr inbounds i8, ptr %r543, i64 24
  %r545 = load ptr, ptr %r544
  %r546 = call i8 @bs_str_eq(ptr %r545, ptr @.str_21)
  %r547 = icmp ne i8 %r546, 0
  store i1 %r547, ptr %r533
  br label %sc_end_142
sc_end_142:
  %r548 = load i1, ptr %r533
  store i64 0, ptr %r549
  br i1 %r548, label %if_t_143, label %if_e_144
if_t_143:
  %r550 = load i64, ptr %r11
  %r551 = add i64 %r550, 1
  store i64 %r551, ptr %r11
  store i64 0, ptr %r549
  br label %if_x_145
if_e_144:
  br label %if_x_145
if_x_145:
  %r552 = load i64, ptr %r549
  %r553 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r554 = call ptr @bs_alloc(i32 7, i32 21, i64 16)
  %r555 = getelementptr inbounds i8, ptr %r554, i64 16
  store i64 21, ptr %r555
  %r556 = load ptr, ptr %r477
  call void @bs_inc_rc(ptr %r556)
  %r557 = ptrtoint ptr %r556 to i64
  %r558 = getelementptr inbounds i8, ptr %r554, i64 24
  store i64 %r557, ptr %r558
  call void @bs_inc_rc(ptr %r554)
  %r559 = getelementptr inbounds i8, ptr %r553, i64 16
  store ptr %r554, ptr %r559
  %r560 = load i64, ptr %r11
  %r561 = getelementptr inbounds i8, ptr %r553, i64 24
  store i64 %r560, ptr %r561
  %r562 = load ptr, ptr %r477
  %r563 = icmp ne ptr %r562, %r553
  br i1 %r563, label %arc_d_146, label %arc_s_147
arc_d_146:
  call void @bs_dec_rc(ptr %r562)
  br label %arc_s_147
arc_s_147:
  %r564 = load ptr, ptr %r35
  %r565 = icmp ne ptr %r564, %r553
  br i1 %r565, label %arc_d_148, label %arc_s_149
arc_d_148:
  call void @bs_dec_rc(ptr %r564)
  br label %arc_s_149
arc_s_149:
  %r566 = load ptr, ptr %r31
  %r567 = icmp ne ptr %r566, %r553
  br i1 %r567, label %arc_d_150, label %arc_s_151
arc_d_150:
  call void @bs_dec_rc(ptr %r566)
  br label %arc_s_151
arc_s_151:
  ret ptr %r553
if_e_129:
  br label %if_x_130
if_x_130:
  %r568 = load i64, ptr %r471
  %r569 = inttoptr i64 %r568 to ptr
  %r570 = load ptr, ptr %r35
  %r571 = call i8 @bs_str_eq(ptr %r570, ptr @.str_22)
  %r572 = icmp ne i8 %r571, 0
  store i64 0, ptr %r573
  br i1 %r572, label %if_t_152, label %if_e_153
if_t_152:
  %r574 = load ptr, ptr %r1
  %r575 = load i64, ptr %r11
  %r576 = add i64 %r575, 1
  %r577 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r574, i64 %r576)
  store ptr %r577, ptr %r578
  %r579 = load ptr, ptr %r1
  %r580 = load ptr, ptr %r578
  %r581 = getelementptr inbounds i8, ptr %r580, i64 24
  %r582 = load i64, ptr %r581
  %r583 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r579, i64 %r582)
  store ptr %r583, ptr %r584
  %r585 = load ptr, ptr %r1
  %r586 = load ptr, ptr %r584
  %r587 = getelementptr inbounds i8, ptr %r586, i64 24
  %r588 = load i64, ptr %r587
  %r589 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r585, i64 %r588)
  store i64 %r589, ptr %r590
  %r591 = load ptr, ptr %r584
  %r592 = getelementptr inbounds i8, ptr %r591, i64 24
  %r593 = load i64, ptr %r592
  store i64 %r593, ptr %r594
  %r595 = call ptr @bs_list_alloc(i64 0)
  store ptr %r595, ptr %r596
  %r598 = load i64, ptr %r590
  %r599 = load i64, ptr %r7
  %r600 = icmp slt i64 %r598, %r599
  store i1 %r600, ptr %r597
  br i1 %r600, label %sc_rhs_155, label %sc_end_156
sc_rhs_155:
  %r601 = load ptr, ptr %r1
  %r602 = load i64, ptr %r590
  %r603 = getelementptr inbounds i8, ptr %r601, i64 24
  %r604 = load ptr, ptr %r603
  %r605 = getelementptr inbounds i64, ptr %r604, i64 %r602
  %r606 = load i64, ptr %r605
  %r607 = inttoptr i64 %r606 to ptr
  %r608 = getelementptr inbounds i8, ptr %r607, i64 24
  %r609 = load ptr, ptr %r608
  %r610 = call i8 @bs_str_eq(ptr %r609, ptr @.str_23)
  %r611 = icmp ne i8 %r610, 0
  store i1 %r611, ptr %r597
  br label %sc_end_156
sc_end_156:
  %r612 = load i1, ptr %r597
  store i64 0, ptr %r613
  br i1 %r612, label %if_t_157, label %if_e_158
if_t_157:
  %r614 = load ptr, ptr %r1
  %r615 = load i64, ptr %r590
  %r616 = add i64 %r615, 1
  %r617 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r614, i64 %r616)
  store i64 %r617, ptr %r594
  %r619 = load i64, ptr %r594
  %r620 = load i64, ptr %r7
  %r621 = icmp slt i64 %r619, %r620
  store i1 %r621, ptr %r618
  br i1 %r621, label %sc_rhs_160, label %sc_end_161
sc_rhs_160:
  %r622 = load ptr, ptr %r1
  %r623 = load i64, ptr %r594
  %r624 = getelementptr inbounds i8, ptr %r622, i64 24
  %r625 = load ptr, ptr %r624
  %r626 = getelementptr inbounds i64, ptr %r625, i64 %r623
  %r627 = load i64, ptr %r626
  %r628 = inttoptr i64 %r627 to ptr
  %r629 = getelementptr inbounds i8, ptr %r628, i64 24
  %r630 = load ptr, ptr %r629
  %r631 = call i8 @bs_str_eq(ptr %r630, ptr @.str_22)
  %r632 = icmp ne i8 %r631, 0
  store i1 %r632, ptr %r618
  br label %sc_end_161
sc_end_161:
  %r633 = load i1, ptr %r618
  store i64 0, ptr %r634
  br i1 %r633, label %if_t_162, label %if_e_163
if_t_162:
  %r635 = load ptr, ptr %r1
  %r636 = load i64, ptr %r594
  %r637 = call ptr @bs_fn_core_full_parser_bs_parse_primary(ptr %r635, i64 %r636)
  store ptr %r637, ptr %r638
  %r639 = load ptr, ptr %r596
  %r640 = call ptr @bs_alloc(i32 7, i32 37, i64 16)
  %r641 = getelementptr inbounds i8, ptr %r640, i64 16
  store i64 37, ptr %r641
  %r642 = load ptr, ptr %r638
  %r643 = getelementptr inbounds i8, ptr %r642, i64 16
  %r644 = load ptr, ptr %r643
  call void @bs_inc_rc(ptr %r644)
  %r645 = ptrtoint ptr %r644 to i64
  %r646 = getelementptr inbounds i8, ptr %r640, i64 24
  store i64 %r645, ptr %r646
  call void @bs_inc_rc(ptr %r640)
  %r647 = ptrtoint ptr %r640 to i64
  %r648 = call ptr @bs_list_push(ptr %r639, i64 %r647)
  store ptr %r648, ptr %r596
  %r649 = load ptr, ptr %r638
  %r650 = getelementptr inbounds i8, ptr %r649, i64 24
  %r651 = load i64, ptr %r650
  store i64 %r651, ptr %r594
  %r652 = load ptr, ptr %r638
  call void @bs_dec_rc(ptr %r652)
  store i64 0, ptr %r634
  br label %if_x_164
if_e_163:
  %r653 = load ptr, ptr %r1
  %r654 = load i64, ptr %r594
  %r655 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r653, i64 %r654)
  store ptr %r655, ptr %r656
  %r657 = load ptr, ptr %r656
  %r658 = getelementptr inbounds i8, ptr %r657, i64 16
  %r659 = load ptr, ptr %r658
  call void @bs_inc_rc(ptr %r659)
  store ptr %r659, ptr %r596
  %r660 = load ptr, ptr %r656
  %r661 = getelementptr inbounds i8, ptr %r660, i64 24
  %r662 = load i64, ptr %r661
  store i64 %r662, ptr %r594
  %r663 = load ptr, ptr %r656
  call void @bs_dec_rc(ptr %r663)
  store i64 0, ptr %r634
  br label %if_x_164
if_x_164:
  %r664 = load i64, ptr %r634
  store i64 %r664, ptr %r613
  br label %if_x_159
if_e_158:
  br label %if_x_159
if_x_159:
  %r665 = load i64, ptr %r613
  %r666 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r667 = call ptr @bs_alloc(i32 7, i32 28, i64 32)
  %r668 = getelementptr inbounds i8, ptr %r667, i64 16
  store i64 28, ptr %r668
  %r669 = load ptr, ptr %r578
  %r670 = getelementptr inbounds i8, ptr %r669, i64 16
  %r671 = load ptr, ptr %r670
  call void @bs_inc_rc(ptr %r671)
  %r672 = ptrtoint ptr %r671 to i64
  %r673 = getelementptr inbounds i8, ptr %r667, i64 24
  store i64 %r672, ptr %r673
  %r674 = load ptr, ptr %r584
  %r675 = getelementptr inbounds i8, ptr %r674, i64 16
  %r676 = load ptr, ptr %r675
  call void @bs_inc_rc(ptr %r676)
  %r677 = ptrtoint ptr %r676 to i64
  %r678 = getelementptr inbounds i8, ptr %r667, i64 32
  store i64 %r677, ptr %r678
  %r679 = load ptr, ptr %r596
  call void @bs_inc_rc(ptr %r679)
  %r680 = ptrtoint ptr %r679 to i64
  %r681 = getelementptr inbounds i8, ptr %r667, i64 40
  store i64 %r680, ptr %r681
  call void @bs_inc_rc(ptr %r667)
  %r682 = getelementptr inbounds i8, ptr %r666, i64 16
  store ptr %r667, ptr %r682
  %r683 = load i64, ptr %r594
  %r684 = getelementptr inbounds i8, ptr %r666, i64 24
  store i64 %r683, ptr %r684
  %r685 = load ptr, ptr %r596
  %r686 = icmp ne ptr %r685, %r666
  br i1 %r686, label %arc_d_165, label %arc_s_166
arc_d_165:
  call void @bs_dec_rc(ptr %r685)
  br label %arc_s_166
arc_s_166:
  %r687 = load ptr, ptr %r584
  %r688 = icmp ne ptr %r687, %r666
  br i1 %r688, label %arc_d_167, label %arc_s_168
arc_d_167:
  call void @bs_dec_rc(ptr %r687)
  br label %arc_s_168
arc_s_168:
  %r689 = load ptr, ptr %r578
  %r690 = icmp ne ptr %r689, %r666
  br i1 %r690, label %arc_d_169, label %arc_s_170
arc_d_169:
  call void @bs_dec_rc(ptr %r689)
  br label %arc_s_170
arc_s_170:
  %r691 = load ptr, ptr %r35
  %r692 = icmp ne ptr %r691, %r666
  br i1 %r692, label %arc_d_171, label %arc_s_172
arc_d_171:
  call void @bs_dec_rc(ptr %r691)
  br label %arc_s_172
arc_s_172:
  %r693 = load ptr, ptr %r31
  %r694 = icmp ne ptr %r693, %r666
  br i1 %r694, label %arc_d_173, label %arc_s_174
arc_d_173:
  call void @bs_dec_rc(ptr %r693)
  br label %arc_s_174
arc_s_174:
  ret ptr %r666
if_e_153:
  br label %if_x_154
if_x_154:
  %r695 = load i64, ptr %r573
  %r696 = inttoptr i64 %r695 to ptr
  %r697 = load ptr, ptr %r35
  %r698 = call i8 @bs_str_eq(ptr %r697, ptr @.str_24)
  %r699 = icmp ne i8 %r698, 0
  store i64 0, ptr %r700
  br i1 %r699, label %if_t_175, label %if_e_176
if_t_175:
  %r701 = load ptr, ptr %r1
  %r702 = load i64, ptr %r11
  %r703 = add i64 %r702, 1
  %r704 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r701, i64 %r703)
  store ptr %r704, ptr %r705
  %r706 = load ptr, ptr %r1
  %r707 = load ptr, ptr %r705
  %r708 = getelementptr inbounds i8, ptr %r707, i64 24
  %r709 = load i64, ptr %r708
  %r710 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r706, i64 %r709)
  store i64 %r710, ptr %r711
  %r713 = load i64, ptr %r711
  %r714 = load i64, ptr %r7
  %r715 = icmp slt i64 %r713, %r714
  store i1 %r715, ptr %r712
  br i1 %r715, label %sc_rhs_178, label %sc_end_179
sc_rhs_178:
  %r716 = load ptr, ptr %r1
  %r717 = load i64, ptr %r711
  %r718 = getelementptr inbounds i8, ptr %r716, i64 24
  %r719 = load ptr, ptr %r718
  %r720 = getelementptr inbounds i64, ptr %r719, i64 %r717
  %r721 = load i64, ptr %r720
  %r722 = inttoptr i64 %r721 to ptr
  %r723 = getelementptr inbounds i8, ptr %r722, i64 24
  %r724 = load ptr, ptr %r723
  %r725 = call i8 @bs_str_eq(ptr %r724, ptr @.str_17)
  %r726 = icmp ne i8 %r725, 0
  store i1 %r726, ptr %r712
  br label %sc_end_179
sc_end_179:
  %r727 = load i1, ptr %r712
  store i64 0, ptr %r728
  br i1 %r727, label %if_t_180, label %if_e_181
if_t_180:
  %r729 = load i64, ptr %r711
  %r730 = add i64 %r729, 1
  store i64 %r730, ptr %r711
  store i64 0, ptr %r728
  br label %if_x_182
if_e_181:
  br label %if_x_182
if_x_182:
  %r731 = load i64, ptr %r728
  %r732 = call ptr @bs_list_alloc(i64 0)
  store ptr %r732, ptr %r733
  %r734 = call ptr @bs_list_alloc(i64 0)
  store ptr %r734, ptr %r735
  br label %w_c_183
w_c_183:
  %r736 = load i64, ptr %r711
  %r737 = load i64, ptr %r7
  %r738 = icmp slt i64 %r736, %r737
  br i1 %r738, label %w_b_184, label %w_e_185
w_b_184:
  %r739 = load ptr, ptr %r1
  %r740 = load i64, ptr %r711
  %r741 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r739, i64 %r740)
  store i64 %r741, ptr %r711
  %r743 = load i64, ptr %r711
  %r744 = load i64, ptr %r7
  %r745 = icmp sge i64 %r743, %r744
  store i1 %r745, ptr %r742
  br i1 %r745, label %sc_end_187, label %sc_rhs_186
sc_rhs_186:
  %r746 = load ptr, ptr %r1
  %r747 = load i64, ptr %r711
  %r748 = getelementptr inbounds i8, ptr %r746, i64 24
  %r749 = load ptr, ptr %r748
  %r750 = getelementptr inbounds i64, ptr %r749, i64 %r747
  %r751 = load i64, ptr %r750
  %r752 = inttoptr i64 %r751 to ptr
  %r753 = getelementptr inbounds i8, ptr %r752, i64 24
  %r754 = load ptr, ptr %r753
  %r755 = call i8 @bs_str_eq(ptr %r754, ptr @.str_25)
  %r756 = icmp ne i8 %r755, 0
  store i1 %r756, ptr %r742
  br label %sc_end_187
sc_end_187:
  %r757 = load i1, ptr %r742
  store i64 0, ptr %r758
  br i1 %r757, label %if_t_188, label %if_e_189
if_t_188:
  br label %w_e_185
if_e_189:
  br label %if_x_190
if_x_190:
  %r759 = load i64, ptr %r758
  %r760 = call ptr @bs_list_alloc(i64 0)
  store ptr %r760, ptr %r761
  br label %w_c_191
w_c_191:
  %r764 = load i64, ptr %r711
  %r765 = load i64, ptr %r7
  %r766 = icmp slt i64 %r764, %r765
  store i1 %r766, ptr %r763
  br i1 %r766, label %sc_rhs_194, label %sc_end_195
sc_rhs_194:
  %r767 = load ptr, ptr %r1
  %r768 = load i64, ptr %r711
  %r769 = getelementptr inbounds i8, ptr %r767, i64 24
  %r770 = load ptr, ptr %r769
  %r771 = getelementptr inbounds i64, ptr %r770, i64 %r768
  %r772 = load i64, ptr %r771
  %r773 = inttoptr i64 %r772 to ptr
  %r774 = getelementptr inbounds i8, ptr %r773, i64 24
  %r775 = load ptr, ptr %r774
  %r776 = call i8 @bs_str_eq(ptr %r775, ptr @.str_26)
  %r777 = icmp ne i8 %r776, 0
  %r778 = xor i1 %r777, true
  store i1 %r778, ptr %r763
  br label %sc_end_195
sc_end_195:
  %r779 = load i1, ptr %r763
  store i1 %r779, ptr %r762
  br i1 %r779, label %sc_rhs_196, label %sc_end_197
sc_rhs_196:
  %r780 = load ptr, ptr %r1
  %r781 = load i64, ptr %r711
  %r782 = getelementptr inbounds i8, ptr %r780, i64 24
  %r783 = load ptr, ptr %r782
  %r784 = getelementptr inbounds i64, ptr %r783, i64 %r781
  %r785 = load i64, ptr %r784
  %r786 = inttoptr i64 %r785 to ptr
  %r787 = getelementptr inbounds i8, ptr %r786, i64 24
  %r788 = load ptr, ptr %r787
  %r789 = call i8 @bs_str_eq(ptr %r788, ptr @.str_25)
  %r790 = icmp ne i8 %r789, 0
  %r791 = xor i1 %r790, true
  store i1 %r791, ptr %r762
  br label %sc_end_197
sc_end_197:
  %r792 = load i1, ptr %r762
  br i1 %r792, label %w_b_192, label %w_e_193
w_b_192:
  %r793 = load ptr, ptr %r761
  %r794 = load ptr, ptr %r1
  %r795 = load i64, ptr %r711
  %r796 = getelementptr inbounds i8, ptr %r794, i64 24
  %r797 = load ptr, ptr %r796
  %r798 = getelementptr inbounds i64, ptr %r797, i64 %r795
  %r799 = load i64, ptr %r798
  %r800 = inttoptr i64 %r799 to ptr
  %r801 = getelementptr inbounds i8, ptr %r800, i64 24
  %r802 = load ptr, ptr %r801
  call void @bs_inc_rc(ptr %r802)
  %r803 = ptrtoint ptr %r802 to i64
  %r804 = call ptr @bs_list_push(ptr %r793, i64 %r803)
  store ptr %r804, ptr %r761
  %r805 = load i64, ptr %r711
  %r806 = add i64 %r805, 1
  store i64 %r806, ptr %r711
  br label %w_c_191
w_e_193:
  %r808 = load i64, ptr %r711
  %r809 = load i64, ptr %r7
  %r810 = icmp slt i64 %r808, %r809
  store i1 %r810, ptr %r807
  br i1 %r810, label %sc_rhs_198, label %sc_end_199
sc_rhs_198:
  %r811 = load ptr, ptr %r1
  %r812 = load i64, ptr %r711
  %r813 = getelementptr inbounds i8, ptr %r811, i64 24
  %r814 = load ptr, ptr %r813
  %r815 = getelementptr inbounds i64, ptr %r814, i64 %r812
  %r816 = load i64, ptr %r815
  %r817 = inttoptr i64 %r816 to ptr
  %r818 = getelementptr inbounds i8, ptr %r817, i64 24
  %r819 = load ptr, ptr %r818
  %r820 = call i8 @bs_str_eq(ptr %r819, ptr @.str_26)
  %r821 = icmp ne i8 %r820, 0
  store i1 %r821, ptr %r807
  br label %sc_end_199
sc_end_199:
  %r822 = load i1, ptr %r807
  store i64 0, ptr %r823
  br i1 %r822, label %if_t_200, label %if_e_201
if_t_200:
  %r824 = load i64, ptr %r711
  %r825 = add i64 %r824, 1
  store i64 %r825, ptr %r711
  store i64 0, ptr %r823
  br label %if_x_202
if_e_201:
  br label %if_x_202
if_x_202:
  %r826 = load i64, ptr %r823
  %r827 = load ptr, ptr %r1
  %r828 = load i64, ptr %r711
  %r829 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r827, i64 %r828)
  store i64 %r829, ptr %r711
  %r831 = load i64, ptr %r711
  %r832 = load i64, ptr %r7
  %r833 = icmp slt i64 %r831, %r832
  store i1 %r833, ptr %r830
  br i1 %r833, label %sc_rhs_203, label %sc_end_204
sc_rhs_203:
  %r834 = load ptr, ptr %r1
  %r835 = load i64, ptr %r711
  %r836 = getelementptr inbounds i8, ptr %r834, i64 24
  %r837 = load ptr, ptr %r836
  %r838 = getelementptr inbounds i64, ptr %r837, i64 %r835
  %r839 = load i64, ptr %r838
  %r840 = inttoptr i64 %r839 to ptr
  %r841 = getelementptr inbounds i8, ptr %r840, i64 24
  %r842 = load ptr, ptr %r841
  %r843 = call i8 @bs_str_eq(ptr %r842, ptr @.str_17)
  %r844 = icmp ne i8 %r843, 0
  store i1 %r844, ptr %r830
  br label %sc_end_204
sc_end_204:
  %r845 = load i1, ptr %r830
  store i64 0, ptr %r846
  br i1 %r845, label %if_t_205, label %if_e_206
if_t_205:
  %r847 = load ptr, ptr %r1
  %r848 = load i64, ptr %r711
  %r849 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r847, i64 %r848)
  store ptr %r849, ptr %r850
  %r851 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r852 = call ptr @bs_alloc(i32 7, i32 28, i64 32)
  %r853 = getelementptr inbounds i8, ptr %r852, i64 16
  store i64 28, ptr %r853
  %r854 = call ptr @bs_alloc(i32 7, i32 12, i64 16)
  %r855 = getelementptr inbounds i8, ptr %r854, i64 16
  store i64 12, ptr %r855
  %r856 = zext i1 true to i64
  %r857 = getelementptr inbounds i8, ptr %r854, i64 24
  store i64 %r856, ptr %r857
  call void @bs_inc_rc(ptr %r854)
  %r858 = ptrtoint ptr %r854 to i64
  %r859 = getelementptr inbounds i8, ptr %r852, i64 24
  store i64 %r858, ptr %r859
  %r860 = load ptr, ptr %r850
  %r861 = getelementptr inbounds i8, ptr %r860, i64 16
  %r862 = load ptr, ptr %r861
  call void @bs_inc_rc(ptr %r862)
  %r863 = ptrtoint ptr %r862 to i64
  %r864 = getelementptr inbounds i8, ptr %r852, i64 32
  store i64 %r863, ptr %r864
  %r865 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r865)
  %r866 = ptrtoint ptr %r865 to i64
  %r867 = getelementptr inbounds i8, ptr %r852, i64 40
  store i64 %r866, ptr %r867
  call void @bs_inc_rc(ptr %r852)
  %r868 = getelementptr inbounds i8, ptr %r851, i64 16
  store ptr %r852, ptr %r868
  %r869 = load ptr, ptr %r850
  %r870 = getelementptr inbounds i8, ptr %r869, i64 24
  %r871 = load i64, ptr %r870
  %r872 = getelementptr inbounds i8, ptr %r851, i64 24
  store i64 %r871, ptr %r872
  %r873 = load ptr, ptr %r850
  %r874 = icmp ne ptr %r873, %r851
  br i1 %r874, label %arc_d_208, label %arc_s_209
arc_d_208:
  call void @bs_dec_rc(ptr %r873)
  br label %arc_s_209
arc_s_209:
  %r875 = ptrtoint ptr %r851 to i64
  store i64 %r875, ptr %r846
  br label %if_x_207
if_e_206:
  %r877 = load i64, ptr %r711
  %r878 = load i64, ptr %r7
  %r879 = icmp slt i64 %r877, %r878
  store i1 %r879, ptr %r876
  br i1 %r879, label %sc_rhs_210, label %sc_end_211
sc_rhs_210:
  %r882 = load ptr, ptr %r1
  %r883 = load i64, ptr %r711
  %r884 = getelementptr inbounds i8, ptr %r882, i64 24
  %r885 = load ptr, ptr %r884
  %r886 = getelementptr inbounds i64, ptr %r885, i64 %r883
  %r887 = load i64, ptr %r886
  %r888 = inttoptr i64 %r887 to ptr
  %r889 = getelementptr inbounds i8, ptr %r888, i64 24
  %r890 = load ptr, ptr %r889
  %r891 = call i8 @bs_str_eq(ptr %r890, ptr @.str_27)
  %r892 = icmp ne i8 %r891, 0
  store i1 %r892, ptr %r881
  br i1 %r892, label %sc_end_213, label %sc_rhs_212
sc_rhs_212:
  %r893 = load ptr, ptr %r1
  %r894 = load i64, ptr %r711
  %r895 = getelementptr inbounds i8, ptr %r893, i64 24
  %r896 = load ptr, ptr %r895
  %r897 = getelementptr inbounds i64, ptr %r896, i64 %r894
  %r898 = load i64, ptr %r897
  %r899 = inttoptr i64 %r898 to ptr
  %r900 = getelementptr inbounds i8, ptr %r899, i64 24
  %r901 = load ptr, ptr %r900
  %r902 = call i8 @bs_str_eq(ptr %r901, ptr @.str_28)
  %r903 = icmp ne i8 %r902, 0
  store i1 %r903, ptr %r881
  br label %sc_end_213
sc_end_213:
  %r904 = load i1, ptr %r881
  store i1 %r904, ptr %r880
  br i1 %r904, label %sc_end_215, label %sc_rhs_214
sc_rhs_214:
  %r905 = load ptr, ptr %r1
  %r906 = load i64, ptr %r711
  %r907 = getelementptr inbounds i8, ptr %r905, i64 24
  %r908 = load ptr, ptr %r907
  %r909 = getelementptr inbounds i64, ptr %r908, i64 %r906
  %r910 = load i64, ptr %r909
  %r911 = inttoptr i64 %r910 to ptr
  %r912 = getelementptr inbounds i8, ptr %r911, i64 24
  %r913 = load ptr, ptr %r912
  %r914 = call i8 @bs_str_eq(ptr %r913, ptr @.str_29)
  %r915 = icmp ne i8 %r914, 0
  store i1 %r915, ptr %r880
  br label %sc_end_215
sc_end_215:
  %r916 = load i1, ptr %r880
  store i1 %r916, ptr %r876
  br label %sc_end_211
sc_end_211:
  %r917 = load i1, ptr %r876
  store i64 0, ptr %r918
  br i1 %r917, label %if_t_216, label %if_e_217
if_t_216:
  %r919 = load ptr, ptr %r1
  %r920 = load i64, ptr %r711
  %r921 = call ptr @bs_fn_core_full_parser_bs_parse_stmt(ptr %r919, i64 %r920)
  store ptr %r921, ptr %r922
  %r923 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r924 = call ptr @bs_alloc(i32 7, i32 28, i64 32)
  %r925 = getelementptr inbounds i8, ptr %r924, i64 16
  store i64 28, ptr %r925
  %r926 = call ptr @bs_alloc(i32 7, i32 12, i64 16)
  %r927 = getelementptr inbounds i8, ptr %r926, i64 16
  store i64 12, ptr %r927
  %r928 = zext i1 true to i64
  %r929 = getelementptr inbounds i8, ptr %r926, i64 24
  store i64 %r928, ptr %r929
  call void @bs_inc_rc(ptr %r926)
  %r930 = ptrtoint ptr %r926 to i64
  %r931 = getelementptr inbounds i8, ptr %r924, i64 24
  store i64 %r930, ptr %r931
  %r932 = call ptr @bs_list_alloc(i64 1)
  %r933 = getelementptr inbounds i8, ptr %r932, i64 24
  %r934 = load ptr, ptr %r933
  %r935 = load ptr, ptr %r922
  %r936 = getelementptr inbounds i8, ptr %r935, i64 16
  %r937 = load ptr, ptr %r936
  call void @bs_inc_rc(ptr %r937)
  %r938 = ptrtoint ptr %r937 to i64
  %r939 = getelementptr inbounds i64, ptr %r934, i64 0
  store i64 %r938, ptr %r939
  call void @bs_inc_rc(ptr %r932)
  %r940 = ptrtoint ptr %r932 to i64
  %r941 = getelementptr inbounds i8, ptr %r924, i64 32
  store i64 %r940, ptr %r941
  %r942 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r942)
  %r943 = ptrtoint ptr %r942 to i64
  %r944 = getelementptr inbounds i8, ptr %r924, i64 40
  store i64 %r943, ptr %r944
  call void @bs_inc_rc(ptr %r924)
  %r945 = getelementptr inbounds i8, ptr %r923, i64 16
  store ptr %r924, ptr %r945
  %r946 = load ptr, ptr %r922
  %r947 = getelementptr inbounds i8, ptr %r946, i64 24
  %r948 = load i64, ptr %r947
  %r949 = getelementptr inbounds i8, ptr %r923, i64 24
  store i64 %r948, ptr %r949
  %r950 = load ptr, ptr %r922
  %r951 = icmp ne ptr %r950, %r923
  br i1 %r951, label %arc_d_219, label %arc_s_220
arc_d_219:
  call void @bs_dec_rc(ptr %r950)
  br label %arc_s_220
arc_s_220:
  %r952 = ptrtoint ptr %r923 to i64
  store i64 %r952, ptr %r918
  br label %if_x_218
if_e_217:
  %r953 = load ptr, ptr %r1
  %r954 = load i64, ptr %r711
  %r955 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r953, i64 %r954)
  %r956 = ptrtoint ptr %r955 to i64
  store i64 %r956, ptr %r918
  br label %if_x_218
if_x_218:
  %r957 = load i64, ptr %r918
  %r958 = inttoptr i64 %r957 to ptr
  call void @bs_inc_rc(ptr %r958)
  %r959 = ptrtoint ptr %r958 to i64
  store i64 %r959, ptr %r846
  br label %if_x_207
if_x_207:
  %r960 = load i64, ptr %r846
  %r961 = inttoptr i64 %r960 to ptr
  store ptr %r961, ptr %r962
  call void @bs_inc_rc(ptr %r961)
  %r963 = load ptr, ptr %r733
  %r964 = load ptr, ptr %r761
  %r965 = call ptr @bs_list_join(ptr %r964, ptr @.str_3)
  call void @bs_inc_rc(ptr %r965)
  %r966 = ptrtoint ptr %r965 to i64
  %r967 = call ptr @bs_list_push(ptr %r963, i64 %r966)
  store ptr %r967, ptr %r733
  %r968 = load ptr, ptr %r735
  %r969 = load ptr, ptr %r962
  %r970 = getelementptr inbounds i8, ptr %r969, i64 16
  %r971 = load ptr, ptr %r970
  call void @bs_inc_rc(ptr %r971)
  %r972 = ptrtoint ptr %r971 to i64
  %r973 = call ptr @bs_list_push(ptr %r968, i64 %r972)
  store ptr %r973, ptr %r735
  %r974 = load ptr, ptr %r1
  %r975 = load ptr, ptr %r962
  %r976 = getelementptr inbounds i8, ptr %r975, i64 24
  %r977 = load i64, ptr %r976
  %r978 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r974, i64 %r977)
  store i64 %r978, ptr %r711
  %r980 = load i64, ptr %r711
  %r981 = load i64, ptr %r7
  %r982 = icmp slt i64 %r980, %r981
  store i1 %r982, ptr %r979
  br i1 %r982, label %sc_rhs_221, label %sc_end_222
sc_rhs_221:
  %r983 = load ptr, ptr %r1
  %r984 = load i64, ptr %r711
  %r985 = getelementptr inbounds i8, ptr %r983, i64 24
  %r986 = load ptr, ptr %r985
  %r987 = getelementptr inbounds i64, ptr %r986, i64 %r984
  %r988 = load i64, ptr %r987
  %r989 = inttoptr i64 %r988 to ptr
  %r990 = getelementptr inbounds i8, ptr %r989, i64 24
  %r991 = load ptr, ptr %r990
  %r992 = call i8 @bs_str_eq(ptr %r991, ptr @.str_19)
  %r993 = icmp ne i8 %r992, 0
  store i1 %r993, ptr %r979
  br label %sc_end_222
sc_end_222:
  %r994 = load i1, ptr %r979
  store i64 0, ptr %r995
  br i1 %r994, label %if_t_223, label %if_e_224
if_t_223:
  %r996 = load i64, ptr %r711
  %r997 = add i64 %r996, 1
  store i64 %r997, ptr %r711
  store i64 0, ptr %r995
  br label %if_x_225
if_e_224:
  br label %if_x_225
if_x_225:
  %r998 = load i64, ptr %r995
  %r999 = load ptr, ptr %r962
  call void @bs_dec_rc(ptr %r999)
  %r1000 = load ptr, ptr %r761
  call void @bs_dec_rc(ptr %r1000)
  br label %w_c_183
w_e_185:
  %r1002 = load i64, ptr %r711
  %r1003 = load i64, ptr %r7
  %r1004 = icmp slt i64 %r1002, %r1003
  store i1 %r1004, ptr %r1001
  br i1 %r1004, label %sc_rhs_226, label %sc_end_227
sc_rhs_226:
  %r1005 = load ptr, ptr %r1
  %r1006 = load i64, ptr %r711
  %r1007 = getelementptr inbounds i8, ptr %r1005, i64 24
  %r1008 = load ptr, ptr %r1007
  %r1009 = getelementptr inbounds i64, ptr %r1008, i64 %r1006
  %r1010 = load i64, ptr %r1009
  %r1011 = inttoptr i64 %r1010 to ptr
  %r1012 = getelementptr inbounds i8, ptr %r1011, i64 24
  %r1013 = load ptr, ptr %r1012
  %r1014 = call i8 @bs_str_eq(ptr %r1013, ptr @.str_25)
  %r1015 = icmp ne i8 %r1014, 0
  store i1 %r1015, ptr %r1001
  br label %sc_end_227
sc_end_227:
  %r1016 = load i1, ptr %r1001
  store i64 0, ptr %r1017
  br i1 %r1016, label %if_t_228, label %if_e_229
if_t_228:
  %r1018 = load i64, ptr %r711
  %r1019 = add i64 %r1018, 1
  store i64 %r1019, ptr %r711
  store i64 0, ptr %r1017
  br label %if_x_230
if_e_229:
  br label %if_x_230
if_x_230:
  %r1020 = load i64, ptr %r1017
  %r1021 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1022 = call ptr @bs_alloc(i32 7, i32 29, i64 32)
  %r1023 = getelementptr inbounds i8, ptr %r1022, i64 16
  store i64 29, ptr %r1023
  %r1024 = load ptr, ptr %r705
  %r1025 = getelementptr inbounds i8, ptr %r1024, i64 16
  %r1026 = load ptr, ptr %r1025
  call void @bs_inc_rc(ptr %r1026)
  %r1027 = ptrtoint ptr %r1026 to i64
  %r1028 = getelementptr inbounds i8, ptr %r1022, i64 24
  store i64 %r1027, ptr %r1028
  %r1029 = load ptr, ptr %r733
  call void @bs_inc_rc(ptr %r1029)
  %r1030 = ptrtoint ptr %r1029 to i64
  %r1031 = getelementptr inbounds i8, ptr %r1022, i64 32
  store i64 %r1030, ptr %r1031
  %r1032 = load ptr, ptr %r735
  call void @bs_inc_rc(ptr %r1032)
  %r1033 = ptrtoint ptr %r1032 to i64
  %r1034 = getelementptr inbounds i8, ptr %r1022, i64 40
  store i64 %r1033, ptr %r1034
  call void @bs_inc_rc(ptr %r1022)
  %r1035 = getelementptr inbounds i8, ptr %r1021, i64 16
  store ptr %r1022, ptr %r1035
  %r1036 = load i64, ptr %r711
  %r1037 = getelementptr inbounds i8, ptr %r1021, i64 24
  store i64 %r1036, ptr %r1037
  %r1038 = load ptr, ptr %r735
  %r1039 = icmp ne ptr %r1038, %r1021
  br i1 %r1039, label %arc_d_231, label %arc_s_232
arc_d_231:
  call void @bs_dec_rc(ptr %r1038)
  br label %arc_s_232
arc_s_232:
  %r1040 = load ptr, ptr %r733
  %r1041 = icmp ne ptr %r1040, %r1021
  br i1 %r1041, label %arc_d_233, label %arc_s_234
arc_d_233:
  call void @bs_dec_rc(ptr %r1040)
  br label %arc_s_234
arc_s_234:
  %r1042 = load ptr, ptr %r705
  %r1043 = icmp ne ptr %r1042, %r1021
  br i1 %r1043, label %arc_d_235, label %arc_s_236
arc_d_235:
  call void @bs_dec_rc(ptr %r1042)
  br label %arc_s_236
arc_s_236:
  %r1044 = load ptr, ptr %r35
  %r1045 = icmp ne ptr %r1044, %r1021
  br i1 %r1045, label %arc_d_237, label %arc_s_238
arc_d_237:
  call void @bs_dec_rc(ptr %r1044)
  br label %arc_s_238
arc_s_238:
  %r1046 = load ptr, ptr %r31
  %r1047 = icmp ne ptr %r1046, %r1021
  br i1 %r1047, label %arc_d_239, label %arc_s_240
arc_d_239:
  call void @bs_dec_rc(ptr %r1046)
  br label %arc_s_240
arc_s_240:
  ret ptr %r1021
if_e_176:
  br label %if_x_177
if_x_177:
  %r1048 = load i64, ptr %r700
  %r1049 = inttoptr i64 %r1048 to ptr
  %r1052 = load ptr, ptr %r35
  %r1053 = call i1 @bs_fn_core_full_parser_bs_is_upper_ident(ptr %r1052)
  store i1 %r1053, ptr %r1051
  br i1 %r1053, label %sc_rhs_241, label %sc_end_242
sc_rhs_241:
  %r1054 = load i64, ptr %r11
  %r1055 = add i64 %r1054, 1
  %r1056 = load i64, ptr %r7
  %r1057 = icmp slt i64 %r1055, %r1056
  store i1 %r1057, ptr %r1051
  br label %sc_end_242
sc_end_242:
  %r1058 = load i1, ptr %r1051
  store i1 %r1058, ptr %r1050
  br i1 %r1058, label %sc_rhs_243, label %sc_end_244
sc_rhs_243:
  %r1060 = load ptr, ptr %r1
  %r1061 = load i64, ptr %r11
  %r1062 = add i64 %r1061, 1
  %r1063 = getelementptr inbounds i8, ptr %r1060, i64 24
  %r1064 = load ptr, ptr %r1063
  %r1065 = getelementptr inbounds i64, ptr %r1064, i64 %r1062
  %r1066 = load i64, ptr %r1065
  %r1067 = inttoptr i64 %r1066 to ptr
  %r1068 = getelementptr inbounds i8, ptr %r1067, i64 24
  %r1069 = load ptr, ptr %r1068
  %r1070 = call i8 @bs_str_eq(ptr %r1069, ptr @.str_17)
  %r1071 = icmp ne i8 %r1070, 0
  store i1 %r1071, ptr %r1059
  br i1 %r1071, label %sc_end_246, label %sc_rhs_245
sc_rhs_245:
  %r1072 = load ptr, ptr %r1
  %r1073 = load i64, ptr %r11
  %r1074 = add i64 %r1073, 1
  %r1075 = getelementptr inbounds i8, ptr %r1072, i64 24
  %r1076 = load ptr, ptr %r1075
  %r1077 = getelementptr inbounds i64, ptr %r1076, i64 %r1074
  %r1078 = load i64, ptr %r1077
  %r1079 = inttoptr i64 %r1078 to ptr
  %r1080 = getelementptr inbounds i8, ptr %r1079, i64 24
  %r1081 = load ptr, ptr %r1080
  %r1082 = call i8 @bs_str_eq(ptr %r1081, ptr @.str_11)
  %r1083 = icmp ne i8 %r1082, 0
  store i1 %r1083, ptr %r1059
  br label %sc_end_246
sc_end_246:
  %r1084 = load i1, ptr %r1059
  store i1 %r1084, ptr %r1050
  br label %sc_end_244
sc_end_244:
  %r1085 = load i1, ptr %r1050
  store i64 0, ptr %r1086
  br i1 %r1085, label %if_t_247, label %if_e_248
if_t_247:
  %r1087 = load ptr, ptr %r35
  store ptr %r1087, ptr %r1088
  call void @bs_inc_rc(ptr %r1087)
  %r1089 = load i64, ptr %r11
  %r1090 = add i64 %r1089, 1
  store i64 %r1090, ptr %r1091
  store i1 false, ptr %r1092
  %r1093 = load ptr, ptr %r1
  %r1094 = load i64, ptr %r1091
  %r1095 = getelementptr inbounds i8, ptr %r1093, i64 24
  %r1096 = load ptr, ptr %r1095
  %r1097 = getelementptr inbounds i64, ptr %r1096, i64 %r1094
  %r1098 = load i64, ptr %r1097
  %r1099 = inttoptr i64 %r1098 to ptr
  %r1100 = getelementptr inbounds i8, ptr %r1099, i64 24
  %r1101 = load ptr, ptr %r1100
  %r1102 = call i8 @bs_str_eq(ptr %r1101, ptr @.str_17)
  %r1103 = icmp ne i8 %r1102, 0
  store i64 0, ptr %r1104
  br i1 %r1103, label %if_t_250, label %if_e_251
if_t_250:
  store i1 true, ptr %r1092
  %r1105 = load ptr, ptr %r1
  %r1106 = load i64, ptr %r1091
  %r1107 = add i64 %r1106, 1
  %r1108 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1105, i64 %r1107)
  store i64 %r1108, ptr %r1091
  store i64 0, ptr %r1104
  br label %if_x_252
if_e_251:
  %r1109 = load ptr, ptr %r1
  %r1110 = load i64, ptr %r1091
  %r1111 = getelementptr inbounds i8, ptr %r1109, i64 24
  %r1112 = load ptr, ptr %r1111
  %r1113 = getelementptr inbounds i64, ptr %r1112, i64 %r1110
  %r1114 = load i64, ptr %r1113
  %r1115 = inttoptr i64 %r1114 to ptr
  %r1116 = getelementptr inbounds i8, ptr %r1115, i64 24
  %r1117 = load ptr, ptr %r1116
  %r1118 = call i8 @bs_str_eq(ptr %r1117, ptr @.str_11)
  %r1119 = icmp ne i8 %r1118, 0
  store i64 0, ptr %r1120
  br i1 %r1119, label %if_t_253, label %if_e_254
if_t_253:
  %r1121 = load ptr, ptr %r1
  %r1122 = load i64, ptr %r11
  %r1123 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1121, i64 %r1122)
  store ptr %r1123, ptr %r1124
  %r1125 = load ptr, ptr %r1
  %r1126 = load ptr, ptr %r1124
  %r1127 = getelementptr inbounds i8, ptr %r1126, i64 24
  %r1128 = load i64, ptr %r1127
  %r1129 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1125, i64 %r1128)
  store i64 %r1129, ptr %r1130
  %r1132 = load i64, ptr %r1130
  %r1133 = load i64, ptr %r7
  %r1134 = icmp slt i64 %r1132, %r1133
  store i1 %r1134, ptr %r1131
  br i1 %r1134, label %sc_rhs_256, label %sc_end_257
sc_rhs_256:
  %r1135 = load ptr, ptr %r1
  %r1136 = load i64, ptr %r1130
  %r1137 = getelementptr inbounds i8, ptr %r1135, i64 24
  %r1138 = load ptr, ptr %r1137
  %r1139 = getelementptr inbounds i64, ptr %r1138, i64 %r1136
  %r1140 = load i64, ptr %r1139
  %r1141 = inttoptr i64 %r1140 to ptr
  %r1142 = getelementptr inbounds i8, ptr %r1141, i64 24
  %r1143 = load ptr, ptr %r1142
  %r1144 = call i8 @bs_str_eq(ptr %r1143, ptr @.str_17)
  %r1145 = icmp ne i8 %r1144, 0
  store i1 %r1145, ptr %r1131
  br label %sc_end_257
sc_end_257:
  %r1146 = load i1, ptr %r1131
  store i64 0, ptr %r1147
  br i1 %r1146, label %if_t_258, label %if_e_259
if_t_258:
  %r1148 = load ptr, ptr %r1124
  %r1149 = getelementptr inbounds i8, ptr %r1148, i64 16
  %r1150 = load ptr, ptr %r1149
  call void @bs_inc_rc(ptr %r1150)
  store ptr %r1150, ptr %r1088
  store i1 true, ptr %r1092
  %r1151 = load ptr, ptr %r1
  %r1152 = load i64, ptr %r1130
  %r1153 = add i64 %r1152, 1
  %r1154 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1151, i64 %r1153)
  store i64 %r1154, ptr %r1091
  store i64 0, ptr %r1147
  br label %if_x_260
if_e_259:
  br label %if_x_260
if_x_260:
  %r1155 = load i64, ptr %r1147
  %r1156 = load ptr, ptr %r1124
  call void @bs_dec_rc(ptr %r1156)
  store i64 %r1155, ptr %r1120
  br label %if_x_255
if_e_254:
  br label %if_x_255
if_x_255:
  %r1157 = load i64, ptr %r1120
  store i64 %r1157, ptr %r1104
  br label %if_x_252
if_x_252:
  %r1158 = load i64, ptr %r1104
  %r1159 = load i1, ptr %r1092
  store i64 0, ptr %r1160
  br i1 %r1159, label %if_t_261, label %if_e_262
if_t_261:
  %r1161 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1161, ptr %r1162
  %r1163 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1163, ptr %r1164
  br label %w_c_264
w_c_264:
  %r1166 = load i64, ptr %r1091
  %r1167 = load i64, ptr %r7
  %r1168 = icmp slt i64 %r1166, %r1167
  store i1 %r1168, ptr %r1165
  br i1 %r1168, label %sc_rhs_267, label %sc_end_268
sc_rhs_267:
  %r1169 = load ptr, ptr %r1
  %r1170 = load i64, ptr %r1091
  %r1171 = getelementptr inbounds i8, ptr %r1169, i64 24
  %r1172 = load ptr, ptr %r1171
  %r1173 = getelementptr inbounds i64, ptr %r1172, i64 %r1170
  %r1174 = load i64, ptr %r1173
  %r1175 = inttoptr i64 %r1174 to ptr
  %r1176 = getelementptr inbounds i8, ptr %r1175, i64 24
  %r1177 = load ptr, ptr %r1176
  %r1178 = call i8 @bs_str_eq(ptr %r1177, ptr @.str_25)
  %r1179 = icmp ne i8 %r1178, 0
  %r1180 = xor i1 %r1179, true
  store i1 %r1180, ptr %r1165
  br label %sc_end_268
sc_end_268:
  %r1181 = load i1, ptr %r1165
  br i1 %r1181, label %w_b_265, label %w_e_266
w_b_265:
  %r1182 = load ptr, ptr %r1
  %r1183 = load i64, ptr %r1091
  %r1184 = getelementptr inbounds i8, ptr %r1182, i64 24
  %r1185 = load ptr, ptr %r1184
  %r1186 = getelementptr inbounds i64, ptr %r1185, i64 %r1183
  %r1187 = load i64, ptr %r1186
  %r1188 = inttoptr i64 %r1187 to ptr
  %r1189 = getelementptr inbounds i8, ptr %r1188, i64 24
  %r1190 = load ptr, ptr %r1189
  store ptr %r1190, ptr %r1191
  call void @bs_inc_rc(ptr %r1190)
  %r1192 = load i64, ptr %r1091
  %r1193 = add i64 %r1192, 1
  store i64 %r1193, ptr %r1091
  %r1195 = load i64, ptr %r1091
  %r1196 = load i64, ptr %r7
  %r1197 = icmp slt i64 %r1195, %r1196
  store i1 %r1197, ptr %r1194
  br i1 %r1197, label %sc_rhs_269, label %sc_end_270
sc_rhs_269:
  %r1198 = load ptr, ptr %r1
  %r1199 = load i64, ptr %r1091
  %r1200 = getelementptr inbounds i8, ptr %r1198, i64 24
  %r1201 = load ptr, ptr %r1200
  %r1202 = getelementptr inbounds i64, ptr %r1201, i64 %r1199
  %r1203 = load i64, ptr %r1202
  %r1204 = inttoptr i64 %r1203 to ptr
  %r1205 = getelementptr inbounds i8, ptr %r1204, i64 24
  %r1206 = load ptr, ptr %r1205
  %r1207 = call i8 @bs_str_eq(ptr %r1206, ptr @.str_30)
  %r1208 = icmp ne i8 %r1207, 0
  store i1 %r1208, ptr %r1194
  br label %sc_end_270
sc_end_270:
  %r1209 = load i1, ptr %r1194
  store i64 0, ptr %r1210
  br i1 %r1209, label %if_t_271, label %if_e_272
if_t_271:
  %r1211 = load ptr, ptr %r1
  %r1212 = load i64, ptr %r1091
  %r1213 = add i64 %r1212, 1
  %r1214 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r1211, i64 %r1213)
  store ptr %r1214, ptr %r1215
  %r1216 = load ptr, ptr %r1162
  %r1217 = load ptr, ptr %r1191
  call void @bs_inc_rc(ptr %r1217)
  %r1218 = ptrtoint ptr %r1217 to i64
  %r1219 = call ptr @bs_list_push(ptr %r1216, i64 %r1218)
  store ptr %r1219, ptr %r1162
  %r1220 = load ptr, ptr %r1164
  %r1221 = load ptr, ptr %r1215
  %r1222 = getelementptr inbounds i8, ptr %r1221, i64 16
  %r1223 = load ptr, ptr %r1222
  call void @bs_inc_rc(ptr %r1223)
  %r1224 = ptrtoint ptr %r1223 to i64
  %r1225 = call ptr @bs_list_push(ptr %r1220, i64 %r1224)
  store ptr %r1225, ptr %r1164
  %r1226 = load ptr, ptr %r1
  %r1227 = load ptr, ptr %r1215
  %r1228 = getelementptr inbounds i8, ptr %r1227, i64 24
  %r1229 = load i64, ptr %r1228
  %r1230 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1226, i64 %r1229)
  store i64 %r1230, ptr %r1091
  %r1231 = load ptr, ptr %r1215
  call void @bs_dec_rc(ptr %r1231)
  store i64 0, ptr %r1210
  br label %if_x_273
if_e_272:
  %r1232 = load ptr, ptr %r1162
  %r1233 = load ptr, ptr %r1191
  call void @bs_inc_rc(ptr %r1233)
  %r1234 = ptrtoint ptr %r1233 to i64
  %r1235 = call ptr @bs_list_push(ptr %r1232, i64 %r1234)
  store ptr %r1235, ptr %r1162
  %r1236 = load ptr, ptr %r1164
  %r1237 = call ptr @bs_alloc(i32 7, i32 15, i64 16)
  %r1238 = getelementptr inbounds i8, ptr %r1237, i64 16
  store i64 15, ptr %r1238
  %r1239 = load ptr, ptr %r1191
  call void @bs_inc_rc(ptr %r1239)
  %r1240 = ptrtoint ptr %r1239 to i64
  %r1241 = getelementptr inbounds i8, ptr %r1237, i64 24
  store i64 %r1240, ptr %r1241
  call void @bs_inc_rc(ptr %r1237)
  %r1242 = ptrtoint ptr %r1237 to i64
  %r1243 = call ptr @bs_list_push(ptr %r1236, i64 %r1242)
  store ptr %r1243, ptr %r1164
  %r1244 = load ptr, ptr %r1
  %r1245 = load i64, ptr %r1091
  %r1246 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1244, i64 %r1245)
  store i64 %r1246, ptr %r1091
  store i64 0, ptr %r1210
  br label %if_x_273
if_x_273:
  %r1247 = load i64, ptr %r1210
  %r1249 = load i64, ptr %r1091
  %r1250 = load i64, ptr %r7
  %r1251 = icmp slt i64 %r1249, %r1250
  store i1 %r1251, ptr %r1248
  br i1 %r1251, label %sc_rhs_274, label %sc_end_275
sc_rhs_274:
  %r1252 = load ptr, ptr %r1
  %r1253 = load i64, ptr %r1091
  %r1254 = getelementptr inbounds i8, ptr %r1252, i64 24
  %r1255 = load ptr, ptr %r1254
  %r1256 = getelementptr inbounds i64, ptr %r1255, i64 %r1253
  %r1257 = load i64, ptr %r1256
  %r1258 = inttoptr i64 %r1257 to ptr
  %r1259 = getelementptr inbounds i8, ptr %r1258, i64 24
  %r1260 = load ptr, ptr %r1259
  %r1261 = call i8 @bs_str_eq(ptr %r1260, ptr @.str_19)
  %r1262 = icmp ne i8 %r1261, 0
  store i1 %r1262, ptr %r1248
  br label %sc_end_275
sc_end_275:
  %r1263 = load i1, ptr %r1248
  store i64 0, ptr %r1264
  br i1 %r1263, label %if_t_276, label %if_e_277
if_t_276:
  %r1265 = load ptr, ptr %r1
  %r1266 = load i64, ptr %r1091
  %r1267 = add i64 %r1266, 1
  %r1268 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1265, i64 %r1267)
  store i64 %r1268, ptr %r1091
  store i64 0, ptr %r1264
  br label %if_x_278
if_e_277:
  br label %w_e_266
if_x_278:
  %r1269 = load i64, ptr %r1264
  %r1270 = load ptr, ptr %r1191
  call void @bs_dec_rc(ptr %r1270)
  br label %w_c_264
w_e_266:
  %r1272 = load i64, ptr %r1091
  %r1273 = load i64, ptr %r7
  %r1274 = icmp slt i64 %r1272, %r1273
  store i1 %r1274, ptr %r1271
  br i1 %r1274, label %sc_rhs_279, label %sc_end_280
sc_rhs_279:
  %r1275 = load ptr, ptr %r1
  %r1276 = load i64, ptr %r1091
  %r1277 = getelementptr inbounds i8, ptr %r1275, i64 24
  %r1278 = load ptr, ptr %r1277
  %r1279 = getelementptr inbounds i64, ptr %r1278, i64 %r1276
  %r1280 = load i64, ptr %r1279
  %r1281 = inttoptr i64 %r1280 to ptr
  %r1282 = getelementptr inbounds i8, ptr %r1281, i64 24
  %r1283 = load ptr, ptr %r1282
  %r1284 = call i8 @bs_str_eq(ptr %r1283, ptr @.str_25)
  %r1285 = icmp ne i8 %r1284, 0
  store i1 %r1285, ptr %r1271
  br label %sc_end_280
sc_end_280:
  %r1286 = load i1, ptr %r1271
  store i64 0, ptr %r1287
  br i1 %r1286, label %if_t_281, label %if_e_282
if_t_281:
  %r1288 = load i64, ptr %r1091
  %r1289 = add i64 %r1288, 1
  store i64 %r1289, ptr %r1091
  store i64 0, ptr %r1287
  br label %if_x_283
if_e_282:
  br label %if_x_283
if_x_283:
  %r1290 = load i64, ptr %r1287
  %r1291 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1292 = call ptr @bs_alloc(i32 7, i32 22, i64 32)
  %r1293 = getelementptr inbounds i8, ptr %r1292, i64 16
  store i64 22, ptr %r1293
  %r1294 = load ptr, ptr %r1088
  call void @bs_inc_rc(ptr %r1294)
  %r1295 = ptrtoint ptr %r1294 to i64
  %r1296 = getelementptr inbounds i8, ptr %r1292, i64 24
  store i64 %r1295, ptr %r1296
  %r1297 = load ptr, ptr %r1162
  call void @bs_inc_rc(ptr %r1297)
  %r1298 = ptrtoint ptr %r1297 to i64
  %r1299 = getelementptr inbounds i8, ptr %r1292, i64 32
  store i64 %r1298, ptr %r1299
  %r1300 = load ptr, ptr %r1164
  call void @bs_inc_rc(ptr %r1300)
  %r1301 = ptrtoint ptr %r1300 to i64
  %r1302 = getelementptr inbounds i8, ptr %r1292, i64 40
  store i64 %r1301, ptr %r1302
  call void @bs_inc_rc(ptr %r1292)
  %r1303 = getelementptr inbounds i8, ptr %r1291, i64 16
  store ptr %r1292, ptr %r1303
  %r1304 = load i64, ptr %r1091
  %r1305 = getelementptr inbounds i8, ptr %r1291, i64 24
  store i64 %r1304, ptr %r1305
  %r1306 = load ptr, ptr %r1164
  %r1307 = icmp ne ptr %r1306, %r1291
  br i1 %r1307, label %arc_d_284, label %arc_s_285
arc_d_284:
  call void @bs_dec_rc(ptr %r1306)
  br label %arc_s_285
arc_s_285:
  %r1308 = load ptr, ptr %r1162
  %r1309 = icmp ne ptr %r1308, %r1291
  br i1 %r1309, label %arc_d_286, label %arc_s_287
arc_d_286:
  call void @bs_dec_rc(ptr %r1308)
  br label %arc_s_287
arc_s_287:
  %r1310 = load ptr, ptr %r1088
  %r1311 = icmp ne ptr %r1310, %r1291
  br i1 %r1311, label %arc_d_288, label %arc_s_289
arc_d_288:
  call void @bs_dec_rc(ptr %r1310)
  br label %arc_s_289
arc_s_289:
  %r1312 = load ptr, ptr %r35
  %r1313 = icmp ne ptr %r1312, %r1291
  br i1 %r1313, label %arc_d_290, label %arc_s_291
arc_d_290:
  call void @bs_dec_rc(ptr %r1312)
  br label %arc_s_291
arc_s_291:
  %r1314 = load ptr, ptr %r31
  %r1315 = icmp ne ptr %r1314, %r1291
  br i1 %r1315, label %arc_d_292, label %arc_s_293
arc_d_292:
  call void @bs_dec_rc(ptr %r1314)
  br label %arc_s_293
arc_s_293:
  ret ptr %r1291
if_e_262:
  br label %if_x_263
if_x_263:
  %r1316 = load i64, ptr %r1160
  %r1317 = inttoptr i64 %r1316 to ptr
  call void @bs_inc_rc(ptr %r1317)
  %r1318 = load ptr, ptr %r1088
  %r1319 = icmp ne ptr %r1318, %r1317
  br i1 %r1319, label %arc_d_294, label %arc_s_295
arc_d_294:
  call void @bs_dec_rc(ptr %r1318)
  br label %arc_s_295
arc_s_295:
  %r1320 = ptrtoint ptr %r1317 to i64
  store i64 %r1320, ptr %r1086
  br label %if_x_249
if_e_248:
  br label %if_x_249
if_x_249:
  %r1321 = load i64, ptr %r1086
  %r1322 = inttoptr i64 %r1321 to ptr
  %r1323 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1324 = call ptr @bs_alloc(i32 7, i32 15, i64 16)
  %r1325 = getelementptr inbounds i8, ptr %r1324, i64 16
  store i64 15, ptr %r1325
  %r1326 = load ptr, ptr %r35
  call void @bs_inc_rc(ptr %r1326)
  %r1327 = ptrtoint ptr %r1326 to i64
  %r1328 = getelementptr inbounds i8, ptr %r1324, i64 24
  store i64 %r1327, ptr %r1328
  call void @bs_inc_rc(ptr %r1324)
  %r1329 = getelementptr inbounds i8, ptr %r1323, i64 16
  store ptr %r1324, ptr %r1329
  %r1330 = load i64, ptr %r11
  %r1331 = add i64 %r1330, 1
  %r1332 = getelementptr inbounds i8, ptr %r1323, i64 24
  store i64 %r1331, ptr %r1332
  %r1333 = load ptr, ptr %r35
  %r1334 = icmp ne ptr %r1333, %r1323
  br i1 %r1334, label %arc_d_296, label %arc_s_297
arc_d_296:
  call void @bs_dec_rc(ptr %r1333)
  br label %arc_s_297
arc_s_297:
  %r1335 = load ptr, ptr %r31
  %r1336 = icmp ne ptr %r1335, %r1323
  br i1 %r1336, label %arc_d_298, label %arc_s_299
arc_d_298:
  call void @bs_dec_rc(ptr %r1335)
  br label %arc_s_299
arc_s_299:
  ret ptr %r1323

}

define internal ptr @bs_fn_core_full_parser_bs_parse_postfix(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r7 = alloca i64
  %r11 = alloca ptr
  %r28 = alloca ptr
  %r32 = alloca i64
  %r37 = alloca i64
  %r38 = alloca i64
  %r39 = alloca i1
  %r40 = alloca i1
  %r56 = alloca ptr
  %r60 = alloca i64
  %r66 = alloca i64
  %r72 = alloca i64
  %r73 = alloca i1
  %r79 = alloca i1
  %r80 = alloca i1
  %r81 = alloca i1
  %r95 = alloca i1
  %r118 = alloca i64
  %r126 = alloca i1
  %r127 = alloca i1
  %r128 = alloca i1
  %r149 = alloca i64
  %r159 = alloca i1
  %r170 = alloca i64
  %r183 = alloca ptr
  %r202 = alloca i1
  %r206 = alloca i1
  %r237 = alloca i64
  %r244 = alloca i64
  %r246 = alloca ptr
  %r247 = alloca i1
  %r267 = alloca ptr
  %r279 = alloca i1
  %r295 = alloca i64
  %r302 = alloca i1
  %r318 = alloca i64
  %r337 = alloca i1
  %r341 = alloca i1
  %r372 = alloca i64
  %r379 = alloca ptr
  %r385 = alloca i64
  %r386 = alloca i1
  %r402 = alloca i64
  %r423 = alloca i1
  %r424 = alloca i1
  %r450 = alloca i64
  %r457 = alloca i64
  %r459 = alloca ptr
  %r461 = alloca ptr
  %r462 = alloca i1
  %r488 = alloca ptr
  %r491 = alloca i1
  %r507 = alloca i64
  %r512 = alloca ptr
  %r545 = alloca i1
  %r561 = alloca i64
  %r568 = alloca i1
  %r584 = alloca i64
  %r609 = alloca i64
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 12
  %r5 = load i32, ptr %r4
  %r6 = zext i32 %r5 to i64
  store i64 %r6, ptr %r7
  %r8 = load ptr, ptr %r1
  %r9 = load i64, ptr %r2
  %r10 = call ptr @bs_fn_core_full_parser_bs_parse_primary(ptr %r8, i64 %r9)
  store ptr %r10, ptr %r11
  br label %w_c_1
w_c_1:
  %r12 = load ptr, ptr %r11
  %r13 = getelementptr inbounds i8, ptr %r12, i64 24
  %r14 = load i64, ptr %r13
  %r15 = load i64, ptr %r7
  %r16 = icmp slt i64 %r14, %r15
  br i1 %r16, label %w_b_2, label %w_e_3
w_b_2:
  %r17 = load ptr, ptr %r1
  %r18 = load ptr, ptr %r11
  %r19 = getelementptr inbounds i8, ptr %r18, i64 24
  %r20 = load i64, ptr %r19
  %r21 = getelementptr inbounds i8, ptr %r17, i64 24
  %r22 = load ptr, ptr %r21
  %r23 = getelementptr inbounds i64, ptr %r22, i64 %r20
  %r24 = load i64, ptr %r23
  %r25 = inttoptr i64 %r24 to ptr
  %r26 = getelementptr inbounds i8, ptr %r25, i64 24
  %r27 = load ptr, ptr %r26
  store ptr %r27, ptr %r28
  call void @bs_inc_rc(ptr %r27)
  %r29 = load ptr, ptr %r28
  %r30 = call i8 @bs_str_eq(ptr %r29, ptr @.str_11)
  %r31 = icmp ne i8 %r30, 0
  store i64 0, ptr %r32
  br i1 %r31, label %if_t_4, label %if_e_5
if_t_4:
  %r33 = load ptr, ptr %r11
  %r34 = getelementptr inbounds i8, ptr %r33, i64 24
  %r35 = load i64, ptr %r34
  %r36 = add i64 %r35, 1
  store i64 %r36, ptr %r37
  store i64 1, ptr %r38
  store i1 true, ptr %r39
  br label %w_c_7
w_c_7:
  %r41 = load i64, ptr %r37
  %r42 = load i64, ptr %r7
  %r43 = icmp slt i64 %r41, %r42
  store i1 %r43, ptr %r40
  br i1 %r43, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r44 = load i64, ptr %r38
  %r45 = icmp sgt i64 %r44, 0
  store i1 %r45, ptr %r40
  br label %sc_end_11
sc_end_11:
  %r46 = load i1, ptr %r40
  br i1 %r46, label %w_b_8, label %w_e_9
w_b_8:
  %r47 = load ptr, ptr %r1
  %r48 = load i64, ptr %r37
  %r49 = getelementptr inbounds i8, ptr %r47, i64 24
  %r50 = load ptr, ptr %r49
  %r51 = getelementptr inbounds i64, ptr %r50, i64 %r48
  %r52 = load i64, ptr %r51
  %r53 = inttoptr i64 %r52 to ptr
  %r54 = getelementptr inbounds i8, ptr %r53, i64 24
  %r55 = load ptr, ptr %r54
  store ptr %r55, ptr %r56
  call void @bs_inc_rc(ptr %r55)
  %r57 = load ptr, ptr %r56
  %r58 = call i8 @bs_str_eq(ptr %r57, ptr @.str_11)
  %r59 = icmp ne i8 %r58, 0
  store i64 0, ptr %r60
  br i1 %r59, label %if_t_12, label %if_e_13
if_t_12:
  %r61 = load i64, ptr %r38
  %r62 = add i64 %r61, 1
  store i64 %r62, ptr %r38
  store i64 0, ptr %r60
  br label %if_x_14
if_e_13:
  %r63 = load ptr, ptr %r56
  %r64 = call i8 @bs_str_eq(ptr %r63, ptr @.str_12)
  %r65 = icmp ne i8 %r64, 0
  store i64 0, ptr %r66
  br i1 %r65, label %if_t_15, label %if_e_16
if_t_15:
  %r67 = load i64, ptr %r38
  %r68 = sub i64 %r67, 1
  store i64 %r68, ptr %r38
  store i64 0, ptr %r66
  br label %if_x_17
if_e_16:
  %r69 = load ptr, ptr %r56
  %r70 = call i8 @bs_str_eq(ptr %r69, ptr @.str_19)
  %r71 = icmp ne i8 %r70, 0
  store i64 0, ptr %r72
  br i1 %r71, label %if_t_18, label %if_e_19
if_t_18:
  store i64 0, ptr %r72
  br label %if_x_20
if_e_19:
  %r74 = load ptr, ptr %r56
  %r75 = getelementptr inbounds i8, ptr %r74, i64 12
  %r76 = load i32, ptr %r75
  %r77 = zext i32 %r76 to i64
  %r78 = icmp sgt i64 %r77, 0
  store i1 %r78, ptr %r73
  br i1 %r78, label %sc_rhs_21, label %sc_end_22
sc_rhs_21:
  %r82 = load ptr, ptr %r56
  %r83 = add i64 0, 16
  %r84 = getelementptr inbounds i8, ptr %r82, i64 %r83
  %r85 = load i8, ptr %r84
  %r86 = zext i8 %r85 to i64
  %r87 = icmp sge i64 %r86, 65
  store i1 %r87, ptr %r81
  br i1 %r87, label %sc_rhs_23, label %sc_end_24
sc_rhs_23:
  %r88 = load ptr, ptr %r56
  %r89 = add i64 0, 16
  %r90 = getelementptr inbounds i8, ptr %r88, i64 %r89
  %r91 = load i8, ptr %r90
  %r92 = zext i8 %r91 to i64
  %r93 = icmp sle i64 %r92, 90
  store i1 %r93, ptr %r81
  br label %sc_end_24
sc_end_24:
  %r94 = load i1, ptr %r81
  store i1 %r94, ptr %r80
  br i1 %r94, label %sc_end_26, label %sc_rhs_25
sc_rhs_25:
  %r96 = load ptr, ptr %r56
  %r97 = add i64 0, 16
  %r98 = getelementptr inbounds i8, ptr %r96, i64 %r97
  %r99 = load i8, ptr %r98
  %r100 = zext i8 %r99 to i64
  %r101 = icmp sge i64 %r100, 97
  store i1 %r101, ptr %r95
  br i1 %r101, label %sc_rhs_27, label %sc_end_28
sc_rhs_27:
  %r102 = load ptr, ptr %r56
  %r103 = add i64 0, 16
  %r104 = getelementptr inbounds i8, ptr %r102, i64 %r103
  %r105 = load i8, ptr %r104
  %r106 = zext i8 %r105 to i64
  %r107 = icmp sle i64 %r106, 122
  store i1 %r107, ptr %r95
  br label %sc_end_28
sc_end_28:
  %r108 = load i1, ptr %r95
  store i1 %r108, ptr %r80
  br label %sc_end_26
sc_end_26:
  %r109 = load i1, ptr %r80
  store i1 %r109, ptr %r79
  br i1 %r109, label %sc_end_30, label %sc_rhs_29
sc_rhs_29:
  %r110 = load ptr, ptr %r56
  %r111 = add i64 0, 16
  %r112 = getelementptr inbounds i8, ptr %r110, i64 %r111
  %r113 = load i8, ptr %r112
  %r114 = zext i8 %r113 to i64
  %r115 = icmp eq i64 %r114, 95
  store i1 %r115, ptr %r79
  br label %sc_end_30
sc_end_30:
  %r116 = load i1, ptr %r79
  store i1 %r116, ptr %r73
  br label %sc_end_22
sc_end_22:
  %r117 = load i1, ptr %r73
  store i64 0, ptr %r118
  br i1 %r117, label %if_t_31, label %if_e_32
if_t_31:
  store i64 0, ptr %r118
  br label %if_x_33
if_e_32:
  store i1 false, ptr %r39
  br label %w_e_9
if_x_33:
  %r119 = load i64, ptr %r118
  store i64 %r119, ptr %r72
  br label %if_x_20
if_x_20:
  %r120 = load i64, ptr %r72
  store i64 %r120, ptr %r66
  br label %if_x_17
if_x_17:
  %r121 = load i64, ptr %r66
  store i64 %r121, ptr %r60
  br label %if_x_14
if_x_14:
  %r122 = load i64, ptr %r60
  %r123 = load i64, ptr %r37
  %r124 = add i64 %r123, 1
  store i64 %r124, ptr %r37
  %r125 = load ptr, ptr %r56
  call void @bs_dec_rc(ptr %r125)
  br label %w_c_7
w_e_9:
  %r129 = load i1, ptr %r39
  store i1 %r129, ptr %r128
  br i1 %r129, label %sc_rhs_34, label %sc_end_35
sc_rhs_34:
  %r130 = load i64, ptr %r38
  %r131 = icmp eq i64 %r130, 0
  store i1 %r131, ptr %r128
  br label %sc_end_35
sc_end_35:
  %r132 = load i1, ptr %r128
  store i1 %r132, ptr %r127
  br i1 %r132, label %sc_rhs_36, label %sc_end_37
sc_rhs_36:
  %r133 = load i64, ptr %r37
  %r134 = load i64, ptr %r7
  %r135 = icmp slt i64 %r133, %r134
  store i1 %r135, ptr %r127
  br label %sc_end_37
sc_end_37:
  %r136 = load i1, ptr %r127
  store i1 %r136, ptr %r126
  br i1 %r136, label %sc_rhs_38, label %sc_end_39
sc_rhs_38:
  %r137 = load ptr, ptr %r1
  %r138 = load i64, ptr %r37
  %r139 = getelementptr inbounds i8, ptr %r137, i64 24
  %r140 = load ptr, ptr %r139
  %r141 = getelementptr inbounds i64, ptr %r140, i64 %r138
  %r142 = load i64, ptr %r141
  %r143 = inttoptr i64 %r142 to ptr
  %r144 = getelementptr inbounds i8, ptr %r143, i64 24
  %r145 = load ptr, ptr %r144
  %r146 = call i8 @bs_str_eq(ptr %r145, ptr @.str_9)
  %r147 = icmp ne i8 %r146, 0
  store i1 %r147, ptr %r126
  br label %sc_end_39
sc_end_39:
  %r148 = load i1, ptr %r126
  store i64 0, ptr %r149
  br i1 %r148, label %if_t_40, label %if_e_41
if_t_40:
  %r150 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r151 = load ptr, ptr %r11
  %r152 = getelementptr inbounds i8, ptr %r151, i64 16
  %r153 = load ptr, ptr %r152
  call void @bs_inc_rc(ptr %r153)
  %r154 = getelementptr inbounds i8, ptr %r150, i64 16
  store ptr %r153, ptr %r154
  %r155 = load i64, ptr %r37
  %r156 = getelementptr inbounds i8, ptr %r150, i64 24
  store i64 %r155, ptr %r156
  store ptr %r150, ptr %r11
  br label %w_c_1
if_e_41:
  br label %if_x_42
if_x_42:
  %r157 = load i64, ptr %r149
  store i64 %r157, ptr %r32
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r158 = load i64, ptr %r32
  %r160 = load ptr, ptr %r28
  %r161 = call i8 @bs_str_eq(ptr %r160, ptr @.str_31)
  %r162 = icmp ne i8 %r161, 0
  store i1 %r162, ptr %r159
  br i1 %r162, label %sc_rhs_43, label %sc_end_44
sc_rhs_43:
  %r163 = load ptr, ptr %r11
  %r164 = getelementptr inbounds i8, ptr %r163, i64 24
  %r165 = load i64, ptr %r164
  %r166 = add i64 %r165, 1
  %r167 = load i64, ptr %r7
  %r168 = icmp slt i64 %r166, %r167
  store i1 %r168, ptr %r159
  br label %sc_end_44
sc_end_44:
  %r169 = load i1, ptr %r159
  store i64 0, ptr %r170
  br i1 %r169, label %if_t_45, label %if_e_46
if_t_45:
  %r171 = load ptr, ptr %r1
  %r172 = load ptr, ptr %r11
  %r173 = getelementptr inbounds i8, ptr %r172, i64 24
  %r174 = load i64, ptr %r173
  %r175 = add i64 %r174, 1
  %r176 = getelementptr inbounds i8, ptr %r171, i64 24
  %r177 = load ptr, ptr %r176
  %r178 = getelementptr inbounds i64, ptr %r177, i64 %r175
  %r179 = load i64, ptr %r178
  %r180 = inttoptr i64 %r179 to ptr
  %r181 = getelementptr inbounds i8, ptr %r180, i64 24
  %r182 = load ptr, ptr %r181
  store ptr %r182, ptr %r183
  call void @bs_inc_rc(ptr %r182)
  %r184 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r185 = call ptr @bs_alloc(i32 7, i32 19, i64 24)
  %r186 = getelementptr inbounds i8, ptr %r185, i64 16
  store i64 19, ptr %r186
  %r187 = load ptr, ptr %r11
  %r188 = getelementptr inbounds i8, ptr %r187, i64 16
  %r189 = load ptr, ptr %r188
  call void @bs_inc_rc(ptr %r189)
  %r190 = ptrtoint ptr %r189 to i64
  %r191 = getelementptr inbounds i8, ptr %r185, i64 24
  store i64 %r190, ptr %r191
  %r192 = load ptr, ptr %r183
  call void @bs_inc_rc(ptr %r192)
  %r193 = ptrtoint ptr %r192 to i64
  %r194 = getelementptr inbounds i8, ptr %r185, i64 32
  store i64 %r193, ptr %r194
  call void @bs_inc_rc(ptr %r185)
  %r195 = getelementptr inbounds i8, ptr %r184, i64 16
  store ptr %r185, ptr %r195
  %r196 = load ptr, ptr %r11
  %r197 = getelementptr inbounds i8, ptr %r196, i64 24
  %r198 = load i64, ptr %r197
  %r199 = add i64 %r198, 2
  %r200 = getelementptr inbounds i8, ptr %r184, i64 24
  store i64 %r199, ptr %r200
  store ptr %r184, ptr %r11
  br label %w_c_1
if_e_46:
  br label %if_x_47
if_x_47:
  %r201 = load i64, ptr %r170
  %r203 = load ptr, ptr %r28
  %r204 = call i8 @bs_str_eq(ptr %r203, ptr @.str_9)
  %r205 = icmp ne i8 %r204, 0
  store i1 %r205, ptr %r202
  br i1 %r205, label %sc_rhs_48, label %sc_end_49
sc_rhs_48:
  %r207 = load ptr, ptr %r11
  %r208 = getelementptr inbounds i8, ptr %r207, i64 24
  %r209 = load i64, ptr %r208
  %r210 = icmp eq i64 %r209, 0
  store i1 %r210, ptr %r206
  br i1 %r210, label %sc_end_51, label %sc_rhs_50
sc_rhs_50:
  %r211 = load ptr, ptr %r1
  %r212 = load ptr, ptr %r11
  %r213 = getelementptr inbounds i8, ptr %r212, i64 24
  %r214 = load i64, ptr %r213
  %r215 = sub i64 %r214, 1
  %r216 = getelementptr inbounds i8, ptr %r211, i64 24
  %r217 = load ptr, ptr %r216
  %r218 = getelementptr inbounds i64, ptr %r217, i64 %r215
  %r219 = load i64, ptr %r218
  %r220 = inttoptr i64 %r219 to ptr
  %r221 = getelementptr inbounds i8, ptr %r220, i64 32
  %r222 = load i64, ptr %r221
  %r223 = load ptr, ptr %r1
  %r224 = load ptr, ptr %r11
  %r225 = getelementptr inbounds i8, ptr %r224, i64 24
  %r226 = load i64, ptr %r225
  %r227 = getelementptr inbounds i8, ptr %r223, i64 24
  %r228 = load ptr, ptr %r227
  %r229 = getelementptr inbounds i64, ptr %r228, i64 %r226
  %r230 = load i64, ptr %r229
  %r231 = inttoptr i64 %r230 to ptr
  %r232 = getelementptr inbounds i8, ptr %r231, i64 32
  %r233 = load i64, ptr %r232
  %r234 = icmp eq i64 %r222, %r233
  store i1 %r234, ptr %r206
  br label %sc_end_51
sc_end_51:
  %r235 = load i1, ptr %r206
  store i1 %r235, ptr %r202
  br label %sc_end_49
sc_end_49:
  %r236 = load i1, ptr %r202
  store i64 0, ptr %r237
  br i1 %r236, label %if_t_52, label %if_e_53
if_t_52:
  %r238 = load ptr, ptr %r1
  %r239 = load ptr, ptr %r11
  %r240 = getelementptr inbounds i8, ptr %r239, i64 24
  %r241 = load i64, ptr %r240
  %r242 = add i64 %r241, 1
  %r243 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r238, i64 %r242)
  store i64 %r243, ptr %r244
  %r245 = call ptr @bs_list_alloc(i64 0)
  store ptr %r245, ptr %r246
  br label %w_c_55
w_c_55:
  %r248 = load i64, ptr %r244
  %r249 = load i64, ptr %r7
  %r250 = icmp slt i64 %r248, %r249
  store i1 %r250, ptr %r247
  br i1 %r250, label %sc_rhs_58, label %sc_end_59
sc_rhs_58:
  %r251 = load ptr, ptr %r1
  %r252 = load i64, ptr %r244
  %r253 = getelementptr inbounds i8, ptr %r251, i64 24
  %r254 = load ptr, ptr %r253
  %r255 = getelementptr inbounds i64, ptr %r254, i64 %r252
  %r256 = load i64, ptr %r255
  %r257 = inttoptr i64 %r256 to ptr
  %r258 = getelementptr inbounds i8, ptr %r257, i64 24
  %r259 = load ptr, ptr %r258
  %r260 = call i8 @bs_str_eq(ptr %r259, ptr @.str_10)
  %r261 = icmp ne i8 %r260, 0
  %r262 = xor i1 %r261, true
  store i1 %r262, ptr %r247
  br label %sc_end_59
sc_end_59:
  %r263 = load i1, ptr %r247
  br i1 %r263, label %w_b_56, label %w_e_57
w_b_56:
  %r264 = load ptr, ptr %r1
  %r265 = load i64, ptr %r244
  %r266 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r264, i64 %r265)
  store ptr %r266, ptr %r267
  %r268 = load ptr, ptr %r246
  %r269 = load ptr, ptr %r267
  %r270 = getelementptr inbounds i8, ptr %r269, i64 16
  %r271 = load ptr, ptr %r270
  call void @bs_inc_rc(ptr %r271)
  %r272 = ptrtoint ptr %r271 to i64
  %r273 = call ptr @bs_list_push(ptr %r268, i64 %r272)
  store ptr %r273, ptr %r246
  %r274 = load ptr, ptr %r1
  %r275 = load ptr, ptr %r267
  %r276 = getelementptr inbounds i8, ptr %r275, i64 24
  %r277 = load i64, ptr %r276
  %r278 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r274, i64 %r277)
  store i64 %r278, ptr %r244
  %r280 = load i64, ptr %r244
  %r281 = load i64, ptr %r7
  %r282 = icmp slt i64 %r280, %r281
  store i1 %r282, ptr %r279
  br i1 %r282, label %sc_rhs_60, label %sc_end_61
sc_rhs_60:
  %r283 = load ptr, ptr %r1
  %r284 = load i64, ptr %r244
  %r285 = getelementptr inbounds i8, ptr %r283, i64 24
  %r286 = load ptr, ptr %r285
  %r287 = getelementptr inbounds i64, ptr %r286, i64 %r284
  %r288 = load i64, ptr %r287
  %r289 = inttoptr i64 %r288 to ptr
  %r290 = getelementptr inbounds i8, ptr %r289, i64 24
  %r291 = load ptr, ptr %r290
  %r292 = call i8 @bs_str_eq(ptr %r291, ptr @.str_19)
  %r293 = icmp ne i8 %r292, 0
  store i1 %r293, ptr %r279
  br label %sc_end_61
sc_end_61:
  %r294 = load i1, ptr %r279
  store i64 0, ptr %r295
  br i1 %r294, label %if_t_62, label %if_e_63
if_t_62:
  %r296 = load ptr, ptr %r1
  %r297 = load i64, ptr %r244
  %r298 = add i64 %r297, 1
  %r299 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r296, i64 %r298)
  store i64 %r299, ptr %r244
  store i64 0, ptr %r295
  br label %if_x_64
if_e_63:
  br label %w_e_57
if_x_64:
  %r300 = load i64, ptr %r295
  %r301 = load ptr, ptr %r267
  call void @bs_dec_rc(ptr %r301)
  br label %w_c_55
w_e_57:
  %r303 = load i64, ptr %r244
  %r304 = load i64, ptr %r7
  %r305 = icmp slt i64 %r303, %r304
  store i1 %r305, ptr %r302
  br i1 %r305, label %sc_rhs_65, label %sc_end_66
sc_rhs_65:
  %r306 = load ptr, ptr %r1
  %r307 = load i64, ptr %r244
  %r308 = getelementptr inbounds i8, ptr %r306, i64 24
  %r309 = load ptr, ptr %r308
  %r310 = getelementptr inbounds i64, ptr %r309, i64 %r307
  %r311 = load i64, ptr %r310
  %r312 = inttoptr i64 %r311 to ptr
  %r313 = getelementptr inbounds i8, ptr %r312, i64 24
  %r314 = load ptr, ptr %r313
  %r315 = call i8 @bs_str_eq(ptr %r314, ptr @.str_10)
  %r316 = icmp ne i8 %r315, 0
  store i1 %r316, ptr %r302
  br label %sc_end_66
sc_end_66:
  %r317 = load i1, ptr %r302
  store i64 0, ptr %r318
  br i1 %r317, label %if_t_67, label %if_e_68
if_t_67:
  %r319 = load i64, ptr %r244
  %r320 = add i64 %r319, 1
  store i64 %r320, ptr %r244
  store i64 0, ptr %r318
  br label %if_x_69
if_e_68:
  br label %if_x_69
if_x_69:
  %r321 = load i64, ptr %r318
  %r322 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r323 = call ptr @bs_alloc(i32 7, i32 18, i64 24)
  %r324 = getelementptr inbounds i8, ptr %r323, i64 16
  store i64 18, ptr %r324
  %r325 = load ptr, ptr %r11
  %r326 = getelementptr inbounds i8, ptr %r325, i64 16
  %r327 = load ptr, ptr %r326
  call void @bs_inc_rc(ptr %r327)
  %r328 = ptrtoint ptr %r327 to i64
  %r329 = getelementptr inbounds i8, ptr %r323, i64 24
  store i64 %r328, ptr %r329
  %r330 = load ptr, ptr %r246
  call void @bs_inc_rc(ptr %r330)
  %r331 = ptrtoint ptr %r330 to i64
  %r332 = getelementptr inbounds i8, ptr %r323, i64 32
  store i64 %r331, ptr %r332
  call void @bs_inc_rc(ptr %r323)
  %r333 = getelementptr inbounds i8, ptr %r322, i64 16
  store ptr %r323, ptr %r333
  %r334 = load i64, ptr %r244
  %r335 = getelementptr inbounds i8, ptr %r322, i64 24
  store i64 %r334, ptr %r335
  store ptr %r322, ptr %r11
  br label %w_c_1
if_e_53:
  br label %if_x_54
if_x_54:
  %r336 = load i64, ptr %r237
  %r338 = load ptr, ptr %r28
  %r339 = call i8 @bs_str_eq(ptr %r338, ptr @.str_20)
  %r340 = icmp ne i8 %r339, 0
  store i1 %r340, ptr %r337
  br i1 %r340, label %sc_rhs_70, label %sc_end_71
sc_rhs_70:
  %r342 = load ptr, ptr %r11
  %r343 = getelementptr inbounds i8, ptr %r342, i64 24
  %r344 = load i64, ptr %r343
  %r345 = icmp eq i64 %r344, 0
  store i1 %r345, ptr %r341
  br i1 %r345, label %sc_end_73, label %sc_rhs_72
sc_rhs_72:
  %r346 = load ptr, ptr %r1
  %r347 = load ptr, ptr %r11
  %r348 = getelementptr inbounds i8, ptr %r347, i64 24
  %r349 = load i64, ptr %r348
  %r350 = sub i64 %r349, 1
  %r351 = getelementptr inbounds i8, ptr %r346, i64 24
  %r352 = load ptr, ptr %r351
  %r353 = getelementptr inbounds i64, ptr %r352, i64 %r350
  %r354 = load i64, ptr %r353
  %r355 = inttoptr i64 %r354 to ptr
  %r356 = getelementptr inbounds i8, ptr %r355, i64 32
  %r357 = load i64, ptr %r356
  %r358 = load ptr, ptr %r1
  %r359 = load ptr, ptr %r11
  %r360 = getelementptr inbounds i8, ptr %r359, i64 24
  %r361 = load i64, ptr %r360
  %r362 = getelementptr inbounds i8, ptr %r358, i64 24
  %r363 = load ptr, ptr %r362
  %r364 = getelementptr inbounds i64, ptr %r363, i64 %r361
  %r365 = load i64, ptr %r364
  %r366 = inttoptr i64 %r365 to ptr
  %r367 = getelementptr inbounds i8, ptr %r366, i64 32
  %r368 = load i64, ptr %r367
  %r369 = icmp eq i64 %r357, %r368
  store i1 %r369, ptr %r341
  br label %sc_end_73
sc_end_73:
  %r370 = load i1, ptr %r341
  store i1 %r370, ptr %r337
  br label %sc_end_71
sc_end_71:
  %r371 = load i1, ptr %r337
  store i64 0, ptr %r372
  br i1 %r371, label %if_t_74, label %if_e_75
if_t_74:
  %r373 = load ptr, ptr %r1
  %r374 = load ptr, ptr %r11
  %r375 = getelementptr inbounds i8, ptr %r374, i64 24
  %r376 = load i64, ptr %r375
  %r377 = add i64 %r376, 1
  %r378 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r373, i64 %r377)
  store ptr %r378, ptr %r379
  %r380 = load ptr, ptr %r1
  %r381 = load ptr, ptr %r379
  %r382 = getelementptr inbounds i8, ptr %r381, i64 24
  %r383 = load i64, ptr %r382
  %r384 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r380, i64 %r383)
  store i64 %r384, ptr %r385
  %r387 = load i64, ptr %r385
  %r388 = load i64, ptr %r7
  %r389 = icmp slt i64 %r387, %r388
  store i1 %r389, ptr %r386
  br i1 %r389, label %sc_rhs_77, label %sc_end_78
sc_rhs_77:
  %r390 = load ptr, ptr %r1
  %r391 = load i64, ptr %r385
  %r392 = getelementptr inbounds i8, ptr %r390, i64 24
  %r393 = load ptr, ptr %r392
  %r394 = getelementptr inbounds i64, ptr %r393, i64 %r391
  %r395 = load i64, ptr %r394
  %r396 = inttoptr i64 %r395 to ptr
  %r397 = getelementptr inbounds i8, ptr %r396, i64 24
  %r398 = load ptr, ptr %r397
  %r399 = call i8 @bs_str_eq(ptr %r398, ptr @.str_21)
  %r400 = icmp ne i8 %r399, 0
  store i1 %r400, ptr %r386
  br label %sc_end_78
sc_end_78:
  %r401 = load i1, ptr %r386
  store i64 0, ptr %r402
  br i1 %r401, label %if_t_79, label %if_e_80
if_t_79:
  %r403 = load i64, ptr %r385
  %r404 = add i64 %r403, 1
  store i64 %r404, ptr %r385
  store i64 0, ptr %r402
  br label %if_x_81
if_e_80:
  br label %if_x_81
if_x_81:
  %r405 = load i64, ptr %r402
  %r406 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r407 = call ptr @bs_alloc(i32 7, i32 20, i64 24)
  %r408 = getelementptr inbounds i8, ptr %r407, i64 16
  store i64 20, ptr %r408
  %r409 = load ptr, ptr %r11
  %r410 = getelementptr inbounds i8, ptr %r409, i64 16
  %r411 = load ptr, ptr %r410
  call void @bs_inc_rc(ptr %r411)
  %r412 = ptrtoint ptr %r411 to i64
  %r413 = getelementptr inbounds i8, ptr %r407, i64 24
  store i64 %r412, ptr %r413
  %r414 = load ptr, ptr %r379
  %r415 = getelementptr inbounds i8, ptr %r414, i64 16
  %r416 = load ptr, ptr %r415
  call void @bs_inc_rc(ptr %r416)
  %r417 = ptrtoint ptr %r416 to i64
  %r418 = getelementptr inbounds i8, ptr %r407, i64 32
  store i64 %r417, ptr %r418
  call void @bs_inc_rc(ptr %r407)
  %r419 = getelementptr inbounds i8, ptr %r406, i64 16
  store ptr %r407, ptr %r419
  %r420 = load i64, ptr %r385
  %r421 = getelementptr inbounds i8, ptr %r406, i64 24
  store i64 %r420, ptr %r421
  store ptr %r406, ptr %r11
  br label %w_c_1
if_e_75:
  br label %if_x_76
if_x_76:
  %r422 = load i64, ptr %r372
  %r425 = load ptr, ptr %r28
  %r426 = call i8 @bs_str_eq(ptr %r425, ptr @.str_32)
  %r427 = icmp ne i8 %r426, 0
  store i1 %r427, ptr %r424
  br i1 %r427, label %sc_rhs_82, label %sc_end_83
sc_rhs_82:
  %r428 = load ptr, ptr %r11
  %r429 = getelementptr inbounds i8, ptr %r428, i64 24
  %r430 = load i64, ptr %r429
  %r431 = add i64 %r430, 1
  %r432 = load i64, ptr %r7
  %r433 = icmp slt i64 %r431, %r432
  store i1 %r433, ptr %r424
  br label %sc_end_83
sc_end_83:
  %r434 = load i1, ptr %r424
  store i1 %r434, ptr %r423
  br i1 %r434, label %sc_rhs_84, label %sc_end_85
sc_rhs_84:
  %r435 = load ptr, ptr %r1
  %r436 = load ptr, ptr %r11
  %r437 = getelementptr inbounds i8, ptr %r436, i64 24
  %r438 = load i64, ptr %r437
  %r439 = add i64 %r438, 1
  %r440 = getelementptr inbounds i8, ptr %r435, i64 24
  %r441 = load ptr, ptr %r440
  %r442 = getelementptr inbounds i64, ptr %r441, i64 %r439
  %r443 = load i64, ptr %r442
  %r444 = inttoptr i64 %r443 to ptr
  %r445 = getelementptr inbounds i8, ptr %r444, i64 24
  %r446 = load ptr, ptr %r445
  %r447 = call i8 @bs_str_eq(ptr %r446, ptr @.str_17)
  %r448 = icmp ne i8 %r447, 0
  store i1 %r448, ptr %r423
  br label %sc_end_85
sc_end_85:
  %r449 = load i1, ptr %r423
  store i64 0, ptr %r450
  br i1 %r449, label %if_t_86, label %if_e_87
if_t_86:
  %r451 = load ptr, ptr %r1
  %r452 = load ptr, ptr %r11
  %r453 = getelementptr inbounds i8, ptr %r452, i64 24
  %r454 = load i64, ptr %r453
  %r455 = add i64 %r454, 2
  %r456 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r451, i64 %r455)
  store i64 %r456, ptr %r457
  %r458 = call ptr @bs_list_alloc(i64 0)
  store ptr %r458, ptr %r459
  %r460 = call ptr @bs_list_alloc(i64 0)
  store ptr %r460, ptr %r461
  br label %w_c_89
w_c_89:
  %r463 = load i64, ptr %r457
  %r464 = load i64, ptr %r7
  %r465 = icmp slt i64 %r463, %r464
  store i1 %r465, ptr %r462
  br i1 %r465, label %sc_rhs_92, label %sc_end_93
sc_rhs_92:
  %r466 = load ptr, ptr %r1
  %r467 = load i64, ptr %r457
  %r468 = getelementptr inbounds i8, ptr %r466, i64 24
  %r469 = load ptr, ptr %r468
  %r470 = getelementptr inbounds i64, ptr %r469, i64 %r467
  %r471 = load i64, ptr %r470
  %r472 = inttoptr i64 %r471 to ptr
  %r473 = getelementptr inbounds i8, ptr %r472, i64 24
  %r474 = load ptr, ptr %r473
  %r475 = call i8 @bs_str_eq(ptr %r474, ptr @.str_25)
  %r476 = icmp ne i8 %r475, 0
  %r477 = xor i1 %r476, true
  store i1 %r477, ptr %r462
  br label %sc_end_93
sc_end_93:
  %r478 = load i1, ptr %r462
  br i1 %r478, label %w_b_90, label %w_e_91
w_b_90:
  %r479 = load ptr, ptr %r1
  %r480 = load i64, ptr %r457
  %r481 = getelementptr inbounds i8, ptr %r479, i64 24
  %r482 = load ptr, ptr %r481
  %r483 = getelementptr inbounds i64, ptr %r482, i64 %r480
  %r484 = load i64, ptr %r483
  %r485 = inttoptr i64 %r484 to ptr
  %r486 = getelementptr inbounds i8, ptr %r485, i64 24
  %r487 = load ptr, ptr %r486
  store ptr %r487, ptr %r488
  call void @bs_inc_rc(ptr %r487)
  %r489 = load i64, ptr %r457
  %r490 = add i64 %r489, 1
  store i64 %r490, ptr %r457
  %r492 = load i64, ptr %r457
  %r493 = load i64, ptr %r7
  %r494 = icmp slt i64 %r492, %r493
  store i1 %r494, ptr %r491
  br i1 %r494, label %sc_rhs_94, label %sc_end_95
sc_rhs_94:
  %r495 = load ptr, ptr %r1
  %r496 = load i64, ptr %r457
  %r497 = getelementptr inbounds i8, ptr %r495, i64 24
  %r498 = load ptr, ptr %r497
  %r499 = getelementptr inbounds i64, ptr %r498, i64 %r496
  %r500 = load i64, ptr %r499
  %r501 = inttoptr i64 %r500 to ptr
  %r502 = getelementptr inbounds i8, ptr %r501, i64 24
  %r503 = load ptr, ptr %r502
  %r504 = call i8 @bs_str_eq(ptr %r503, ptr @.str_30)
  %r505 = icmp ne i8 %r504, 0
  store i1 %r505, ptr %r491
  br label %sc_end_95
sc_end_95:
  %r506 = load i1, ptr %r491
  store i64 0, ptr %r507
  br i1 %r506, label %if_t_96, label %if_e_97
if_t_96:
  %r508 = load ptr, ptr %r1
  %r509 = load i64, ptr %r457
  %r510 = add i64 %r509, 1
  %r511 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r508, i64 %r510)
  store ptr %r511, ptr %r512
  %r513 = load ptr, ptr %r459
  %r514 = load ptr, ptr %r488
  call void @bs_inc_rc(ptr %r514)
  %r515 = ptrtoint ptr %r514 to i64
  %r516 = call ptr @bs_list_push(ptr %r513, i64 %r515)
  store ptr %r516, ptr %r459
  %r517 = load ptr, ptr %r461
  %r518 = load ptr, ptr %r512
  %r519 = getelementptr inbounds i8, ptr %r518, i64 16
  %r520 = load ptr, ptr %r519
  call void @bs_inc_rc(ptr %r520)
  %r521 = ptrtoint ptr %r520 to i64
  %r522 = call ptr @bs_list_push(ptr %r517, i64 %r521)
  store ptr %r522, ptr %r461
  %r523 = load ptr, ptr %r1
  %r524 = load ptr, ptr %r512
  %r525 = getelementptr inbounds i8, ptr %r524, i64 24
  %r526 = load i64, ptr %r525
  %r527 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r523, i64 %r526)
  store i64 %r527, ptr %r457
  %r528 = load ptr, ptr %r512
  call void @bs_dec_rc(ptr %r528)
  store i64 0, ptr %r507
  br label %if_x_98
if_e_97:
  %r529 = load ptr, ptr %r459
  %r530 = load ptr, ptr %r488
  call void @bs_inc_rc(ptr %r530)
  %r531 = ptrtoint ptr %r530 to i64
  %r532 = call ptr @bs_list_push(ptr %r529, i64 %r531)
  store ptr %r532, ptr %r459
  %r533 = load ptr, ptr %r461
  %r534 = call ptr @bs_alloc(i32 7, i32 15, i64 16)
  %r535 = getelementptr inbounds i8, ptr %r534, i64 16
  store i64 15, ptr %r535
  %r536 = load ptr, ptr %r488
  call void @bs_inc_rc(ptr %r536)
  %r537 = ptrtoint ptr %r536 to i64
  %r538 = getelementptr inbounds i8, ptr %r534, i64 24
  store i64 %r537, ptr %r538
  call void @bs_inc_rc(ptr %r534)
  %r539 = ptrtoint ptr %r534 to i64
  %r540 = call ptr @bs_list_push(ptr %r533, i64 %r539)
  store ptr %r540, ptr %r461
  %r541 = load ptr, ptr %r1
  %r542 = load i64, ptr %r457
  %r543 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r541, i64 %r542)
  store i64 %r543, ptr %r457
  store i64 0, ptr %r507
  br label %if_x_98
if_x_98:
  %r544 = load i64, ptr %r507
  %r546 = load i64, ptr %r457
  %r547 = load i64, ptr %r7
  %r548 = icmp slt i64 %r546, %r547
  store i1 %r548, ptr %r545
  br i1 %r548, label %sc_rhs_99, label %sc_end_100
sc_rhs_99:
  %r549 = load ptr, ptr %r1
  %r550 = load i64, ptr %r457
  %r551 = getelementptr inbounds i8, ptr %r549, i64 24
  %r552 = load ptr, ptr %r551
  %r553 = getelementptr inbounds i64, ptr %r552, i64 %r550
  %r554 = load i64, ptr %r553
  %r555 = inttoptr i64 %r554 to ptr
  %r556 = getelementptr inbounds i8, ptr %r555, i64 24
  %r557 = load ptr, ptr %r556
  %r558 = call i8 @bs_str_eq(ptr %r557, ptr @.str_19)
  %r559 = icmp ne i8 %r558, 0
  store i1 %r559, ptr %r545
  br label %sc_end_100
sc_end_100:
  %r560 = load i1, ptr %r545
  store i64 0, ptr %r561
  br i1 %r560, label %if_t_101, label %if_e_102
if_t_101:
  %r562 = load ptr, ptr %r1
  %r563 = load i64, ptr %r457
  %r564 = add i64 %r563, 1
  %r565 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r562, i64 %r564)
  store i64 %r565, ptr %r457
  store i64 0, ptr %r561
  br label %if_x_103
if_e_102:
  br label %w_e_91
if_x_103:
  %r566 = load i64, ptr %r561
  %r567 = load ptr, ptr %r488
  call void @bs_dec_rc(ptr %r567)
  br label %w_c_89
w_e_91:
  %r569 = load i64, ptr %r457
  %r570 = load i64, ptr %r7
  %r571 = icmp slt i64 %r569, %r570
  store i1 %r571, ptr %r568
  br i1 %r571, label %sc_rhs_104, label %sc_end_105
sc_rhs_104:
  %r572 = load ptr, ptr %r1
  %r573 = load i64, ptr %r457
  %r574 = getelementptr inbounds i8, ptr %r572, i64 24
  %r575 = load ptr, ptr %r574
  %r576 = getelementptr inbounds i64, ptr %r575, i64 %r573
  %r577 = load i64, ptr %r576
  %r578 = inttoptr i64 %r577 to ptr
  %r579 = getelementptr inbounds i8, ptr %r578, i64 24
  %r580 = load ptr, ptr %r579
  %r581 = call i8 @bs_str_eq(ptr %r580, ptr @.str_25)
  %r582 = icmp ne i8 %r581, 0
  store i1 %r582, ptr %r568
  br label %sc_end_105
sc_end_105:
  %r583 = load i1, ptr %r568
  store i64 0, ptr %r584
  br i1 %r583, label %if_t_106, label %if_e_107
if_t_106:
  %r585 = load i64, ptr %r457
  %r586 = add i64 %r585, 1
  store i64 %r586, ptr %r457
  store i64 0, ptr %r584
  br label %if_x_108
if_e_107:
  br label %if_x_108
if_x_108:
  %r587 = load i64, ptr %r584
  %r588 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r589 = call ptr @bs_alloc(i32 7, i32 23, i64 32)
  %r590 = getelementptr inbounds i8, ptr %r589, i64 16
  store i64 23, ptr %r590
  %r591 = load ptr, ptr %r11
  %r592 = getelementptr inbounds i8, ptr %r591, i64 16
  %r593 = load ptr, ptr %r592
  call void @bs_inc_rc(ptr %r593)
  %r594 = ptrtoint ptr %r593 to i64
  %r595 = getelementptr inbounds i8, ptr %r589, i64 24
  store i64 %r594, ptr %r595
  %r596 = load ptr, ptr %r459
  call void @bs_inc_rc(ptr %r596)
  %r597 = ptrtoint ptr %r596 to i64
  %r598 = getelementptr inbounds i8, ptr %r589, i64 32
  store i64 %r597, ptr %r598
  %r599 = load ptr, ptr %r461
  call void @bs_inc_rc(ptr %r599)
  %r600 = ptrtoint ptr %r599 to i64
  %r601 = getelementptr inbounds i8, ptr %r589, i64 40
  store i64 %r600, ptr %r601
  call void @bs_inc_rc(ptr %r589)
  %r602 = getelementptr inbounds i8, ptr %r588, i64 16
  store ptr %r589, ptr %r602
  %r603 = load i64, ptr %r457
  %r604 = getelementptr inbounds i8, ptr %r588, i64 24
  store i64 %r603, ptr %r604
  store ptr %r588, ptr %r11
  br label %w_c_1
if_e_87:
  br label %if_x_88
if_x_88:
  %r605 = load i64, ptr %r450
  %r606 = load ptr, ptr %r28
  %r607 = call i8 @bs_str_eq(ptr %r606, ptr @.str_33)
  %r608 = icmp ne i8 %r607, 0
  store i64 0, ptr %r609
  br i1 %r608, label %if_t_109, label %if_e_110
if_t_109:
  %r610 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r611 = call ptr @bs_alloc(i32 7, i32 25, i64 16)
  %r612 = getelementptr inbounds i8, ptr %r611, i64 16
  store i64 25, ptr %r612
  %r613 = load ptr, ptr %r11
  %r614 = getelementptr inbounds i8, ptr %r613, i64 16
  %r615 = load ptr, ptr %r614
  call void @bs_inc_rc(ptr %r615)
  %r616 = ptrtoint ptr %r615 to i64
  %r617 = getelementptr inbounds i8, ptr %r611, i64 24
  store i64 %r616, ptr %r617
  call void @bs_inc_rc(ptr %r611)
  %r618 = getelementptr inbounds i8, ptr %r610, i64 16
  store ptr %r611, ptr %r618
  %r619 = load ptr, ptr %r11
  %r620 = getelementptr inbounds i8, ptr %r619, i64 24
  %r621 = load i64, ptr %r620
  %r622 = add i64 %r621, 1
  %r623 = getelementptr inbounds i8, ptr %r610, i64 24
  store i64 %r622, ptr %r623
  store ptr %r610, ptr %r11
  br label %w_c_1
if_e_110:
  br label %if_x_111
if_x_111:
  %r624 = load i64, ptr %r609
  br label %w_e_3
w_e_3:
  %r625 = load ptr, ptr %r11
  call void @bs_inc_rc(ptr %r625)
  %r626 = load ptr, ptr %r11
  %r627 = icmp ne ptr %r626, %r625
  br i1 %r627, label %arc_d_112, label %arc_s_113
arc_d_112:
  call void @bs_dec_rc(ptr %r626)
  br label %arc_s_113
arc_s_113:
  ret ptr %r625

}

define internal ptr @bs_fn_core_full_parser_bs_parse_unary(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r6 = alloca i64
  %r7 = alloca i1
  %r8 = alloca i1
  %r39 = alloca i64
  %r49 = alloca ptr
  %r54 = alloca ptr
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r3, i64 %r4)
  store i64 %r5, ptr %r6
  %r9 = load i64, ptr %r6
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 12
  %r12 = load i32, ptr %r11
  %r13 = zext i32 %r12 to i64
  %r14 = icmp slt i64 %r9, %r13
  store i1 %r14, ptr %r8
  br i1 %r14, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r15 = load ptr, ptr %r1
  %r16 = load i64, ptr %r6
  %r17 = getelementptr inbounds i8, ptr %r15, i64 24
  %r18 = load ptr, ptr %r17
  %r19 = getelementptr inbounds i64, ptr %r18, i64 %r16
  %r20 = load i64, ptr %r19
  %r21 = inttoptr i64 %r20 to ptr
  %r22 = getelementptr inbounds i8, ptr %r21, i64 24
  %r23 = load ptr, ptr %r22
  %r24 = call i8 @bs_str_eq(ptr %r23, ptr @.str_34)
  %r25 = icmp ne i8 %r24, 0
  store i1 %r25, ptr %r8
  br label %sc_end_2
sc_end_2:
  %r26 = load i1, ptr %r8
  store i1 %r26, ptr %r7
  br i1 %r26, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r27 = load ptr, ptr %r1
  %r28 = load i64, ptr %r6
  %r29 = getelementptr inbounds i8, ptr %r27, i64 24
  %r30 = load ptr, ptr %r29
  %r31 = getelementptr inbounds i64, ptr %r30, i64 %r28
  %r32 = load i64, ptr %r31
  %r33 = inttoptr i64 %r32 to ptr
  %r34 = getelementptr inbounds i8, ptr %r33, i64 24
  %r35 = load ptr, ptr %r34
  %r36 = call i8 @bs_str_eq(ptr %r35, ptr @.str_35)
  %r37 = icmp ne i8 %r36, 0
  store i1 %r37, ptr %r7
  br label %sc_end_4
sc_end_4:
  %r38 = load i1, ptr %r7
  store i64 0, ptr %r39
  br i1 %r38, label %if_t_5, label %if_e_6
if_t_5:
  %r40 = load ptr, ptr %r1
  %r41 = load i64, ptr %r6
  %r42 = getelementptr inbounds i8, ptr %r40, i64 24
  %r43 = load ptr, ptr %r42
  %r44 = getelementptr inbounds i64, ptr %r43, i64 %r41
  %r45 = load i64, ptr %r44
  %r46 = inttoptr i64 %r45 to ptr
  %r47 = getelementptr inbounds i8, ptr %r46, i64 24
  %r48 = load ptr, ptr %r47
  store ptr %r48, ptr %r49
  call void @bs_inc_rc(ptr %r48)
  %r50 = load ptr, ptr %r1
  %r51 = load i64, ptr %r6
  %r52 = add i64 %r51, 1
  %r53 = call ptr @bs_fn_core_full_parser_bs_parse_unary(ptr %r50, i64 %r52)
  store ptr %r53, ptr %r54
  %r55 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r56 = call ptr @bs_alloc(i32 7, i32 16, i64 24)
  %r57 = getelementptr inbounds i8, ptr %r56, i64 16
  store i64 16, ptr %r57
  %r58 = load ptr, ptr %r49
  call void @bs_inc_rc(ptr %r58)
  %r59 = ptrtoint ptr %r58 to i64
  %r60 = getelementptr inbounds i8, ptr %r56, i64 24
  store i64 %r59, ptr %r60
  %r61 = load ptr, ptr %r54
  %r62 = getelementptr inbounds i8, ptr %r61, i64 16
  %r63 = load ptr, ptr %r62
  call void @bs_inc_rc(ptr %r63)
  %r64 = ptrtoint ptr %r63 to i64
  %r65 = getelementptr inbounds i8, ptr %r56, i64 32
  store i64 %r64, ptr %r65
  call void @bs_inc_rc(ptr %r56)
  %r66 = getelementptr inbounds i8, ptr %r55, i64 16
  store ptr %r56, ptr %r66
  %r67 = load ptr, ptr %r54
  %r68 = getelementptr inbounds i8, ptr %r67, i64 24
  %r69 = load i64, ptr %r68
  %r70 = getelementptr inbounds i8, ptr %r55, i64 24
  store i64 %r69, ptr %r70
  %r71 = load ptr, ptr %r54
  %r72 = icmp ne ptr %r71, %r55
  br i1 %r72, label %arc_d_8, label %arc_s_9
arc_d_8:
  call void @bs_dec_rc(ptr %r71)
  br label %arc_s_9
arc_s_9:
  %r73 = load ptr, ptr %r49
  %r74 = icmp ne ptr %r73, %r55
  br i1 %r74, label %arc_d_10, label %arc_s_11
arc_d_10:
  call void @bs_dec_rc(ptr %r73)
  br label %arc_s_11
arc_s_11:
  ret ptr %r55
if_e_6:
  br label %if_x_7
if_x_7:
  %r75 = load i64, ptr %r39
  %r76 = inttoptr i64 %r75 to ptr
  %r77 = load ptr, ptr %r1
  %r78 = load i64, ptr %r6
  %r79 = call ptr @bs_fn_core_full_parser_bs_parse_postfix(ptr %r77, i64 %r78)
  ret ptr %r79

}

define internal ptr @bs_fn_core_full_parser_bs_parse_mul(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r6 = alloca ptr
  %r26 = alloca ptr
  %r27 = alloca i1
  %r28 = alloca i1
  %r40 = alloca i64
  %r47 = alloca ptr
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = call ptr @bs_fn_core_full_parser_bs_parse_unary(ptr %r3, i64 %r4)
  store ptr %r5, ptr %r6
  br label %w_c_1
w_c_1:
  %r7 = load ptr, ptr %r6
  %r8 = getelementptr inbounds i8, ptr %r7, i64 24
  %r9 = load i64, ptr %r8
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 12
  %r12 = load i32, ptr %r11
  %r13 = zext i32 %r12 to i64
  %r14 = icmp slt i64 %r9, %r13
  br i1 %r14, label %w_b_2, label %w_e_3
w_b_2:
  %r15 = load ptr, ptr %r1
  %r16 = load ptr, ptr %r6
  %r17 = getelementptr inbounds i8, ptr %r16, i64 24
  %r18 = load i64, ptr %r17
  %r19 = getelementptr inbounds i8, ptr %r15, i64 24
  %r20 = load ptr, ptr %r19
  %r21 = getelementptr inbounds i64, ptr %r20, i64 %r18
  %r22 = load i64, ptr %r21
  %r23 = inttoptr i64 %r22 to ptr
  %r24 = getelementptr inbounds i8, ptr %r23, i64 24
  %r25 = load ptr, ptr %r24
  store ptr %r25, ptr %r26
  call void @bs_inc_rc(ptr %r25)
  %r29 = load ptr, ptr %r26
  %r30 = call i8 @bs_str_eq(ptr %r29, ptr @.str_36)
  %r31 = icmp ne i8 %r30, 0
  store i1 %r31, ptr %r28
  br i1 %r31, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r32 = load ptr, ptr %r26
  %r33 = call i8 @bs_str_eq(ptr %r32, ptr @.str_37)
  %r34 = icmp ne i8 %r33, 0
  store i1 %r34, ptr %r28
  br label %sc_end_5
sc_end_5:
  %r35 = load i1, ptr %r28
  store i1 %r35, ptr %r27
  br i1 %r35, label %sc_end_7, label %sc_rhs_6
sc_rhs_6:
  %r36 = load ptr, ptr %r26
  %r37 = call i8 @bs_str_eq(ptr %r36, ptr @.str_38)
  %r38 = icmp ne i8 %r37, 0
  store i1 %r38, ptr %r27
  br label %sc_end_7
sc_end_7:
  %r39 = load i1, ptr %r27
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_8, label %if_e_9
if_t_8:
  %r41 = load ptr, ptr %r1
  %r42 = load ptr, ptr %r6
  %r43 = getelementptr inbounds i8, ptr %r42, i64 24
  %r44 = load i64, ptr %r43
  %r45 = add i64 %r44, 1
  %r46 = call ptr @bs_fn_core_full_parser_bs_parse_unary(ptr %r41, i64 %r45)
  store ptr %r46, ptr %r47
  %r48 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r49 = call ptr @bs_alloc(i32 7, i32 17, i64 32)
  %r50 = getelementptr inbounds i8, ptr %r49, i64 16
  store i64 17, ptr %r50
  %r51 = load ptr, ptr %r26
  call void @bs_inc_rc(ptr %r51)
  %r52 = ptrtoint ptr %r51 to i64
  %r53 = getelementptr inbounds i8, ptr %r49, i64 24
  store i64 %r52, ptr %r53
  %r54 = load ptr, ptr %r6
  %r55 = getelementptr inbounds i8, ptr %r54, i64 16
  %r56 = load ptr, ptr %r55
  call void @bs_inc_rc(ptr %r56)
  %r57 = ptrtoint ptr %r56 to i64
  %r58 = getelementptr inbounds i8, ptr %r49, i64 32
  store i64 %r57, ptr %r58
  %r59 = load ptr, ptr %r47
  %r60 = getelementptr inbounds i8, ptr %r59, i64 16
  %r61 = load ptr, ptr %r60
  call void @bs_inc_rc(ptr %r61)
  %r62 = ptrtoint ptr %r61 to i64
  %r63 = getelementptr inbounds i8, ptr %r49, i64 40
  store i64 %r62, ptr %r63
  call void @bs_inc_rc(ptr %r49)
  %r64 = getelementptr inbounds i8, ptr %r48, i64 16
  store ptr %r49, ptr %r64
  %r65 = load ptr, ptr %r47
  %r66 = getelementptr inbounds i8, ptr %r65, i64 24
  %r67 = load i64, ptr %r66
  %r68 = getelementptr inbounds i8, ptr %r48, i64 24
  store i64 %r67, ptr %r68
  store ptr %r48, ptr %r6
  %r69 = load ptr, ptr %r47
  call void @bs_dec_rc(ptr %r69)
  store i64 0, ptr %r40
  br label %if_x_10
if_e_9:
  br label %w_e_3
if_x_10:
  %r70 = load i64, ptr %r40
  %r71 = load ptr, ptr %r26
  call void @bs_dec_rc(ptr %r71)
  br label %w_c_1
w_e_3:
  %r72 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r72)
  %r73 = load ptr, ptr %r6
  %r74 = icmp ne ptr %r73, %r72
  br i1 %r74, label %arc_d_11, label %arc_s_12
arc_d_11:
  call void @bs_dec_rc(ptr %r73)
  br label %arc_s_12
arc_s_12:
  ret ptr %r72

}

define internal ptr @bs_fn_core_full_parser_bs_parse_add(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r6 = alloca ptr
  %r26 = alloca ptr
  %r27 = alloca i1
  %r35 = alloca i64
  %r42 = alloca ptr
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = call ptr @bs_fn_core_full_parser_bs_parse_mul(ptr %r3, i64 %r4)
  store ptr %r5, ptr %r6
  br label %w_c_1
w_c_1:
  %r7 = load ptr, ptr %r6
  %r8 = getelementptr inbounds i8, ptr %r7, i64 24
  %r9 = load i64, ptr %r8
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 12
  %r12 = load i32, ptr %r11
  %r13 = zext i32 %r12 to i64
  %r14 = icmp slt i64 %r9, %r13
  br i1 %r14, label %w_b_2, label %w_e_3
w_b_2:
  %r15 = load ptr, ptr %r1
  %r16 = load ptr, ptr %r6
  %r17 = getelementptr inbounds i8, ptr %r16, i64 24
  %r18 = load i64, ptr %r17
  %r19 = getelementptr inbounds i8, ptr %r15, i64 24
  %r20 = load ptr, ptr %r19
  %r21 = getelementptr inbounds i64, ptr %r20, i64 %r18
  %r22 = load i64, ptr %r21
  %r23 = inttoptr i64 %r22 to ptr
  %r24 = getelementptr inbounds i8, ptr %r23, i64 24
  %r25 = load ptr, ptr %r24
  store ptr %r25, ptr %r26
  call void @bs_inc_rc(ptr %r25)
  %r28 = load ptr, ptr %r26
  %r29 = call i8 @bs_str_eq(ptr %r28, ptr @.str_39)
  %r30 = icmp ne i8 %r29, 0
  store i1 %r30, ptr %r27
  br i1 %r30, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r31 = load ptr, ptr %r26
  %r32 = call i8 @bs_str_eq(ptr %r31, ptr @.str_35)
  %r33 = icmp ne i8 %r32, 0
  store i1 %r33, ptr %r27
  br label %sc_end_5
sc_end_5:
  %r34 = load i1, ptr %r27
  store i64 0, ptr %r35
  br i1 %r34, label %if_t_6, label %if_e_7
if_t_6:
  %r36 = load ptr, ptr %r1
  %r37 = load ptr, ptr %r6
  %r38 = getelementptr inbounds i8, ptr %r37, i64 24
  %r39 = load i64, ptr %r38
  %r40 = add i64 %r39, 1
  %r41 = call ptr @bs_fn_core_full_parser_bs_parse_mul(ptr %r36, i64 %r40)
  store ptr %r41, ptr %r42
  %r43 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r44 = call ptr @bs_alloc(i32 7, i32 17, i64 32)
  %r45 = getelementptr inbounds i8, ptr %r44, i64 16
  store i64 17, ptr %r45
  %r46 = load ptr, ptr %r26
  call void @bs_inc_rc(ptr %r46)
  %r47 = ptrtoint ptr %r46 to i64
  %r48 = getelementptr inbounds i8, ptr %r44, i64 24
  store i64 %r47, ptr %r48
  %r49 = load ptr, ptr %r6
  %r50 = getelementptr inbounds i8, ptr %r49, i64 16
  %r51 = load ptr, ptr %r50
  call void @bs_inc_rc(ptr %r51)
  %r52 = ptrtoint ptr %r51 to i64
  %r53 = getelementptr inbounds i8, ptr %r44, i64 32
  store i64 %r52, ptr %r53
  %r54 = load ptr, ptr %r42
  %r55 = getelementptr inbounds i8, ptr %r54, i64 16
  %r56 = load ptr, ptr %r55
  call void @bs_inc_rc(ptr %r56)
  %r57 = ptrtoint ptr %r56 to i64
  %r58 = getelementptr inbounds i8, ptr %r44, i64 40
  store i64 %r57, ptr %r58
  call void @bs_inc_rc(ptr %r44)
  %r59 = getelementptr inbounds i8, ptr %r43, i64 16
  store ptr %r44, ptr %r59
  %r60 = load ptr, ptr %r42
  %r61 = getelementptr inbounds i8, ptr %r60, i64 24
  %r62 = load i64, ptr %r61
  %r63 = getelementptr inbounds i8, ptr %r43, i64 24
  store i64 %r62, ptr %r63
  store ptr %r43, ptr %r6
  %r64 = load ptr, ptr %r42
  call void @bs_dec_rc(ptr %r64)
  store i64 0, ptr %r35
  br label %if_x_8
if_e_7:
  br label %w_e_3
if_x_8:
  %r65 = load i64, ptr %r35
  %r66 = load ptr, ptr %r26
  call void @bs_dec_rc(ptr %r66)
  br label %w_c_1
w_e_3:
  %r67 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r67)
  %r68 = load ptr, ptr %r6
  %r69 = icmp ne ptr %r68, %r67
  br i1 %r69, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r68)
  br label %arc_s_10
arc_s_10:
  ret ptr %r67

}

define internal ptr @bs_fn_core_full_parser_bs_parse_bit(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r6 = alloca ptr
  %r26 = alloca ptr
  %r27 = alloca i1
  %r28 = alloca i1
  %r29 = alloca i1
  %r30 = alloca i1
  %r50 = alloca i64
  %r57 = alloca ptr
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = call ptr @bs_fn_core_full_parser_bs_parse_add(ptr %r3, i64 %r4)
  store ptr %r5, ptr %r6
  br label %w_c_1
w_c_1:
  %r7 = load ptr, ptr %r6
  %r8 = getelementptr inbounds i8, ptr %r7, i64 24
  %r9 = load i64, ptr %r8
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 12
  %r12 = load i32, ptr %r11
  %r13 = zext i32 %r12 to i64
  %r14 = icmp slt i64 %r9, %r13
  br i1 %r14, label %w_b_2, label %w_e_3
w_b_2:
  %r15 = load ptr, ptr %r1
  %r16 = load ptr, ptr %r6
  %r17 = getelementptr inbounds i8, ptr %r16, i64 24
  %r18 = load i64, ptr %r17
  %r19 = getelementptr inbounds i8, ptr %r15, i64 24
  %r20 = load ptr, ptr %r19
  %r21 = getelementptr inbounds i64, ptr %r20, i64 %r18
  %r22 = load i64, ptr %r21
  %r23 = inttoptr i64 %r22 to ptr
  %r24 = getelementptr inbounds i8, ptr %r23, i64 24
  %r25 = load ptr, ptr %r24
  store ptr %r25, ptr %r26
  call void @bs_inc_rc(ptr %r25)
  %r31 = load ptr, ptr %r26
  %r32 = call i8 @bs_str_eq(ptr %r31, ptr @.str_40)
  %r33 = icmp ne i8 %r32, 0
  store i1 %r33, ptr %r30
  br i1 %r33, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r34 = load ptr, ptr %r26
  %r35 = call i8 @bs_str_eq(ptr %r34, ptr @.str_18)
  %r36 = icmp ne i8 %r35, 0
  store i1 %r36, ptr %r30
  br label %sc_end_5
sc_end_5:
  %r37 = load i1, ptr %r30
  store i1 %r37, ptr %r29
  br i1 %r37, label %sc_end_7, label %sc_rhs_6
sc_rhs_6:
  %r38 = load ptr, ptr %r26
  %r39 = call i8 @bs_str_eq(ptr %r38, ptr @.str_41)
  %r40 = icmp ne i8 %r39, 0
  store i1 %r40, ptr %r29
  br label %sc_end_7
sc_end_7:
  %r41 = load i1, ptr %r29
  store i1 %r41, ptr %r28
  br i1 %r41, label %sc_end_9, label %sc_rhs_8
sc_rhs_8:
  %r42 = load ptr, ptr %r26
  %r43 = call i8 @bs_str_eq(ptr %r42, ptr @.str_42)
  %r44 = icmp ne i8 %r43, 0
  store i1 %r44, ptr %r28
  br label %sc_end_9
sc_end_9:
  %r45 = load i1, ptr %r28
  store i1 %r45, ptr %r27
  br i1 %r45, label %sc_end_11, label %sc_rhs_10
sc_rhs_10:
  %r46 = load ptr, ptr %r26
  %r47 = call i8 @bs_str_eq(ptr %r46, ptr @.str_13)
  %r48 = icmp ne i8 %r47, 0
  store i1 %r48, ptr %r27
  br label %sc_end_11
sc_end_11:
  %r49 = load i1, ptr %r27
  store i64 0, ptr %r50
  br i1 %r49, label %if_t_12, label %if_e_13
if_t_12:
  %r51 = load ptr, ptr %r1
  %r52 = load ptr, ptr %r6
  %r53 = getelementptr inbounds i8, ptr %r52, i64 24
  %r54 = load i64, ptr %r53
  %r55 = add i64 %r54, 1
  %r56 = call ptr @bs_fn_core_full_parser_bs_parse_add(ptr %r51, i64 %r55)
  store ptr %r56, ptr %r57
  %r58 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r59 = call ptr @bs_alloc(i32 7, i32 17, i64 32)
  %r60 = getelementptr inbounds i8, ptr %r59, i64 16
  store i64 17, ptr %r60
  %r61 = load ptr, ptr %r26
  call void @bs_inc_rc(ptr %r61)
  %r62 = ptrtoint ptr %r61 to i64
  %r63 = getelementptr inbounds i8, ptr %r59, i64 24
  store i64 %r62, ptr %r63
  %r64 = load ptr, ptr %r6
  %r65 = getelementptr inbounds i8, ptr %r64, i64 16
  %r66 = load ptr, ptr %r65
  call void @bs_inc_rc(ptr %r66)
  %r67 = ptrtoint ptr %r66 to i64
  %r68 = getelementptr inbounds i8, ptr %r59, i64 32
  store i64 %r67, ptr %r68
  %r69 = load ptr, ptr %r57
  %r70 = getelementptr inbounds i8, ptr %r69, i64 16
  %r71 = load ptr, ptr %r70
  call void @bs_inc_rc(ptr %r71)
  %r72 = ptrtoint ptr %r71 to i64
  %r73 = getelementptr inbounds i8, ptr %r59, i64 40
  store i64 %r72, ptr %r73
  call void @bs_inc_rc(ptr %r59)
  %r74 = getelementptr inbounds i8, ptr %r58, i64 16
  store ptr %r59, ptr %r74
  %r75 = load ptr, ptr %r57
  %r76 = getelementptr inbounds i8, ptr %r75, i64 24
  %r77 = load i64, ptr %r76
  %r78 = getelementptr inbounds i8, ptr %r58, i64 24
  store i64 %r77, ptr %r78
  store ptr %r58, ptr %r6
  %r79 = load ptr, ptr %r57
  call void @bs_dec_rc(ptr %r79)
  store i64 0, ptr %r50
  br label %if_x_14
if_e_13:
  br label %w_e_3
if_x_14:
  %r80 = load i64, ptr %r50
  %r81 = load ptr, ptr %r26
  call void @bs_dec_rc(ptr %r81)
  br label %w_c_1
w_e_3:
  %r82 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r82)
  %r83 = load ptr, ptr %r6
  %r84 = icmp ne ptr %r83, %r82
  br i1 %r84, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r83)
  br label %arc_s_16
arc_s_16:
  ret ptr %r82

}

define internal ptr @bs_fn_core_full_parser_bs_parse_cmp(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r6 = alloca ptr
  %r26 = alloca ptr
  %r27 = alloca i1
  %r28 = alloca i1
  %r29 = alloca i1
  %r45 = alloca i64
  %r52 = alloca ptr
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = call ptr @bs_fn_core_full_parser_bs_parse_bit(ptr %r3, i64 %r4)
  store ptr %r5, ptr %r6
  br label %w_c_1
w_c_1:
  %r7 = load ptr, ptr %r6
  %r8 = getelementptr inbounds i8, ptr %r7, i64 24
  %r9 = load i64, ptr %r8
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 12
  %r12 = load i32, ptr %r11
  %r13 = zext i32 %r12 to i64
  %r14 = icmp slt i64 %r9, %r13
  br i1 %r14, label %w_b_2, label %w_e_3
w_b_2:
  %r15 = load ptr, ptr %r1
  %r16 = load ptr, ptr %r6
  %r17 = getelementptr inbounds i8, ptr %r16, i64 24
  %r18 = load i64, ptr %r17
  %r19 = getelementptr inbounds i8, ptr %r15, i64 24
  %r20 = load ptr, ptr %r19
  %r21 = getelementptr inbounds i64, ptr %r20, i64 %r18
  %r22 = load i64, ptr %r21
  %r23 = inttoptr i64 %r22 to ptr
  %r24 = getelementptr inbounds i8, ptr %r23, i64 24
  %r25 = load ptr, ptr %r24
  store ptr %r25, ptr %r26
  call void @bs_inc_rc(ptr %r25)
  %r30 = load ptr, ptr %r26
  %r31 = call i8 @bs_str_eq(ptr %r30, ptr @.str_11)
  %r32 = icmp ne i8 %r31, 0
  store i1 %r32, ptr %r29
  br i1 %r32, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r33 = load ptr, ptr %r26
  %r34 = call i8 @bs_str_eq(ptr %r33, ptr @.str_43)
  %r35 = icmp ne i8 %r34, 0
  store i1 %r35, ptr %r29
  br label %sc_end_5
sc_end_5:
  %r36 = load i1, ptr %r29
  store i1 %r36, ptr %r28
  br i1 %r36, label %sc_end_7, label %sc_rhs_6
sc_rhs_6:
  %r37 = load ptr, ptr %r26
  %r38 = call i8 @bs_str_eq(ptr %r37, ptr @.str_12)
  %r39 = icmp ne i8 %r38, 0
  store i1 %r39, ptr %r28
  br label %sc_end_7
sc_end_7:
  %r40 = load i1, ptr %r28
  store i1 %r40, ptr %r27
  br i1 %r40, label %sc_end_9, label %sc_rhs_8
sc_rhs_8:
  %r41 = load ptr, ptr %r26
  %r42 = call i8 @bs_str_eq(ptr %r41, ptr @.str_44)
  %r43 = icmp ne i8 %r42, 0
  store i1 %r43, ptr %r27
  br label %sc_end_9
sc_end_9:
  %r44 = load i1, ptr %r27
  store i64 0, ptr %r45
  br i1 %r44, label %if_t_10, label %if_e_11
if_t_10:
  %r46 = load ptr, ptr %r1
  %r47 = load ptr, ptr %r6
  %r48 = getelementptr inbounds i8, ptr %r47, i64 24
  %r49 = load i64, ptr %r48
  %r50 = add i64 %r49, 1
  %r51 = call ptr @bs_fn_core_full_parser_bs_parse_bit(ptr %r46, i64 %r50)
  store ptr %r51, ptr %r52
  %r53 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r54 = call ptr @bs_alloc(i32 7, i32 17, i64 32)
  %r55 = getelementptr inbounds i8, ptr %r54, i64 16
  store i64 17, ptr %r55
  %r56 = load ptr, ptr %r26
  call void @bs_inc_rc(ptr %r56)
  %r57 = ptrtoint ptr %r56 to i64
  %r58 = getelementptr inbounds i8, ptr %r54, i64 24
  store i64 %r57, ptr %r58
  %r59 = load ptr, ptr %r6
  %r60 = getelementptr inbounds i8, ptr %r59, i64 16
  %r61 = load ptr, ptr %r60
  call void @bs_inc_rc(ptr %r61)
  %r62 = ptrtoint ptr %r61 to i64
  %r63 = getelementptr inbounds i8, ptr %r54, i64 32
  store i64 %r62, ptr %r63
  %r64 = load ptr, ptr %r52
  %r65 = getelementptr inbounds i8, ptr %r64, i64 16
  %r66 = load ptr, ptr %r65
  call void @bs_inc_rc(ptr %r66)
  %r67 = ptrtoint ptr %r66 to i64
  %r68 = getelementptr inbounds i8, ptr %r54, i64 40
  store i64 %r67, ptr %r68
  call void @bs_inc_rc(ptr %r54)
  %r69 = getelementptr inbounds i8, ptr %r53, i64 16
  store ptr %r54, ptr %r69
  %r70 = load ptr, ptr %r52
  %r71 = getelementptr inbounds i8, ptr %r70, i64 24
  %r72 = load i64, ptr %r71
  %r73 = getelementptr inbounds i8, ptr %r53, i64 24
  store i64 %r72, ptr %r73
  store ptr %r53, ptr %r6
  %r74 = load ptr, ptr %r52
  call void @bs_dec_rc(ptr %r74)
  store i64 0, ptr %r45
  br label %if_x_12
if_e_11:
  br label %w_e_3
if_x_12:
  %r75 = load i64, ptr %r45
  %r76 = load ptr, ptr %r26
  call void @bs_dec_rc(ptr %r76)
  br label %w_c_1
w_e_3:
  %r77 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r77)
  %r78 = load ptr, ptr %r6
  %r79 = icmp ne ptr %r78, %r77
  br i1 %r79, label %arc_d_13, label %arc_s_14
arc_d_13:
  call void @bs_dec_rc(ptr %r78)
  br label %arc_s_14
arc_s_14:
  ret ptr %r77

}

define internal ptr @bs_fn_core_full_parser_bs_parse_eq(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r6 = alloca ptr
  %r26 = alloca ptr
  %r27 = alloca i1
  %r35 = alloca i64
  %r42 = alloca ptr
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = call ptr @bs_fn_core_full_parser_bs_parse_cmp(ptr %r3, i64 %r4)
  store ptr %r5, ptr %r6
  br label %w_c_1
w_c_1:
  %r7 = load ptr, ptr %r6
  %r8 = getelementptr inbounds i8, ptr %r7, i64 24
  %r9 = load i64, ptr %r8
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 12
  %r12 = load i32, ptr %r11
  %r13 = zext i32 %r12 to i64
  %r14 = icmp slt i64 %r9, %r13
  br i1 %r14, label %w_b_2, label %w_e_3
w_b_2:
  %r15 = load ptr, ptr %r1
  %r16 = load ptr, ptr %r6
  %r17 = getelementptr inbounds i8, ptr %r16, i64 24
  %r18 = load i64, ptr %r17
  %r19 = getelementptr inbounds i8, ptr %r15, i64 24
  %r20 = load ptr, ptr %r19
  %r21 = getelementptr inbounds i64, ptr %r20, i64 %r18
  %r22 = load i64, ptr %r21
  %r23 = inttoptr i64 %r22 to ptr
  %r24 = getelementptr inbounds i8, ptr %r23, i64 24
  %r25 = load ptr, ptr %r24
  store ptr %r25, ptr %r26
  call void @bs_inc_rc(ptr %r25)
  %r28 = load ptr, ptr %r26
  %r29 = call i8 @bs_str_eq(ptr %r28, ptr @.str_45)
  %r30 = icmp ne i8 %r29, 0
  store i1 %r30, ptr %r27
  br i1 %r30, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r31 = load ptr, ptr %r26
  %r32 = call i8 @bs_str_eq(ptr %r31, ptr @.str_46)
  %r33 = icmp ne i8 %r32, 0
  store i1 %r33, ptr %r27
  br label %sc_end_5
sc_end_5:
  %r34 = load i1, ptr %r27
  store i64 0, ptr %r35
  br i1 %r34, label %if_t_6, label %if_e_7
if_t_6:
  %r36 = load ptr, ptr %r1
  %r37 = load ptr, ptr %r6
  %r38 = getelementptr inbounds i8, ptr %r37, i64 24
  %r39 = load i64, ptr %r38
  %r40 = add i64 %r39, 1
  %r41 = call ptr @bs_fn_core_full_parser_bs_parse_cmp(ptr %r36, i64 %r40)
  store ptr %r41, ptr %r42
  %r43 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r44 = call ptr @bs_alloc(i32 7, i32 17, i64 32)
  %r45 = getelementptr inbounds i8, ptr %r44, i64 16
  store i64 17, ptr %r45
  %r46 = load ptr, ptr %r26
  call void @bs_inc_rc(ptr %r46)
  %r47 = ptrtoint ptr %r46 to i64
  %r48 = getelementptr inbounds i8, ptr %r44, i64 24
  store i64 %r47, ptr %r48
  %r49 = load ptr, ptr %r6
  %r50 = getelementptr inbounds i8, ptr %r49, i64 16
  %r51 = load ptr, ptr %r50
  call void @bs_inc_rc(ptr %r51)
  %r52 = ptrtoint ptr %r51 to i64
  %r53 = getelementptr inbounds i8, ptr %r44, i64 32
  store i64 %r52, ptr %r53
  %r54 = load ptr, ptr %r42
  %r55 = getelementptr inbounds i8, ptr %r54, i64 16
  %r56 = load ptr, ptr %r55
  call void @bs_inc_rc(ptr %r56)
  %r57 = ptrtoint ptr %r56 to i64
  %r58 = getelementptr inbounds i8, ptr %r44, i64 40
  store i64 %r57, ptr %r58
  call void @bs_inc_rc(ptr %r44)
  %r59 = getelementptr inbounds i8, ptr %r43, i64 16
  store ptr %r44, ptr %r59
  %r60 = load ptr, ptr %r42
  %r61 = getelementptr inbounds i8, ptr %r60, i64 24
  %r62 = load i64, ptr %r61
  %r63 = getelementptr inbounds i8, ptr %r43, i64 24
  store i64 %r62, ptr %r63
  store ptr %r43, ptr %r6
  %r64 = load ptr, ptr %r42
  call void @bs_dec_rc(ptr %r64)
  store i64 0, ptr %r35
  br label %if_x_8
if_e_7:
  br label %w_e_3
if_x_8:
  %r65 = load i64, ptr %r35
  %r66 = load ptr, ptr %r26
  call void @bs_dec_rc(ptr %r66)
  br label %w_c_1
w_e_3:
  %r67 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r67)
  %r68 = load ptr, ptr %r6
  %r69 = icmp ne ptr %r68, %r67
  br i1 %r69, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r68)
  br label %arc_s_10
arc_s_10:
  ret ptr %r67

}

define internal ptr @bs_fn_core_full_parser_bs_parse_and(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r6 = alloca ptr
  %r7 = alloca i1
  %r36 = alloca ptr
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = call ptr @bs_fn_core_full_parser_bs_parse_eq(ptr %r3, i64 %r4)
  store ptr %r5, ptr %r6
  br label %w_c_1
w_c_1:
  %r8 = load ptr, ptr %r6
  %r9 = getelementptr inbounds i8, ptr %r8, i64 24
  %r10 = load i64, ptr %r9
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 12
  %r13 = load i32, ptr %r12
  %r14 = zext i32 %r13 to i64
  %r15 = icmp slt i64 %r10, %r14
  store i1 %r15, ptr %r7
  br i1 %r15, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r16 = load ptr, ptr %r1
  %r17 = load ptr, ptr %r6
  %r18 = getelementptr inbounds i8, ptr %r17, i64 24
  %r19 = load i64, ptr %r18
  %r20 = getelementptr inbounds i8, ptr %r16, i64 24
  %r21 = load ptr, ptr %r20
  %r22 = getelementptr inbounds i64, ptr %r21, i64 %r19
  %r23 = load i64, ptr %r22
  %r24 = inttoptr i64 %r23 to ptr
  %r25 = getelementptr inbounds i8, ptr %r24, i64 24
  %r26 = load ptr, ptr %r25
  %r27 = call i8 @bs_str_eq(ptr %r26, ptr @.str_47)
  %r28 = icmp ne i8 %r27, 0
  store i1 %r28, ptr %r7
  br label %sc_end_5
sc_end_5:
  %r29 = load i1, ptr %r7
  br i1 %r29, label %w_b_2, label %w_e_3
w_b_2:
  %r30 = load ptr, ptr %r1
  %r31 = load ptr, ptr %r6
  %r32 = getelementptr inbounds i8, ptr %r31, i64 24
  %r33 = load i64, ptr %r32
  %r34 = add i64 %r33, 1
  %r35 = call ptr @bs_fn_core_full_parser_bs_parse_eq(ptr %r30, i64 %r34)
  store ptr %r35, ptr %r36
  %r37 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r38 = call ptr @bs_alloc(i32 7, i32 17, i64 32)
  %r39 = getelementptr inbounds i8, ptr %r38, i64 16
  store i64 17, ptr %r39
  call void @bs_inc_rc(ptr @.str_47)
  %r40 = ptrtoint ptr @.str_47 to i64
  %r41 = getelementptr inbounds i8, ptr %r38, i64 24
  store i64 %r40, ptr %r41
  %r42 = load ptr, ptr %r6
  %r43 = getelementptr inbounds i8, ptr %r42, i64 16
  %r44 = load ptr, ptr %r43
  call void @bs_inc_rc(ptr %r44)
  %r45 = ptrtoint ptr %r44 to i64
  %r46 = getelementptr inbounds i8, ptr %r38, i64 32
  store i64 %r45, ptr %r46
  %r47 = load ptr, ptr %r36
  %r48 = getelementptr inbounds i8, ptr %r47, i64 16
  %r49 = load ptr, ptr %r48
  call void @bs_inc_rc(ptr %r49)
  %r50 = ptrtoint ptr %r49 to i64
  %r51 = getelementptr inbounds i8, ptr %r38, i64 40
  store i64 %r50, ptr %r51
  call void @bs_inc_rc(ptr %r38)
  %r52 = getelementptr inbounds i8, ptr %r37, i64 16
  store ptr %r38, ptr %r52
  %r53 = load ptr, ptr %r36
  %r54 = getelementptr inbounds i8, ptr %r53, i64 24
  %r55 = load i64, ptr %r54
  %r56 = getelementptr inbounds i8, ptr %r37, i64 24
  store i64 %r55, ptr %r56
  store ptr %r37, ptr %r6
  %r57 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r57)
  br label %w_c_1
w_e_3:
  %r58 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r58)
  %r59 = load ptr, ptr %r6
  %r60 = icmp ne ptr %r59, %r58
  br i1 %r60, label %arc_d_6, label %arc_s_7
arc_d_6:
  call void @bs_dec_rc(ptr %r59)
  br label %arc_s_7
arc_s_7:
  ret ptr %r58

}

define internal ptr @bs_fn_core_full_parser_bs_parse_or(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r6 = alloca ptr
  %r7 = alloca i1
  %r36 = alloca ptr
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = call ptr @bs_fn_core_full_parser_bs_parse_and(ptr %r3, i64 %r4)
  store ptr %r5, ptr %r6
  br label %w_c_1
w_c_1:
  %r8 = load ptr, ptr %r6
  %r9 = getelementptr inbounds i8, ptr %r8, i64 24
  %r10 = load i64, ptr %r9
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 12
  %r13 = load i32, ptr %r12
  %r14 = zext i32 %r13 to i64
  %r15 = icmp slt i64 %r10, %r14
  store i1 %r15, ptr %r7
  br i1 %r15, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r16 = load ptr, ptr %r1
  %r17 = load ptr, ptr %r6
  %r18 = getelementptr inbounds i8, ptr %r17, i64 24
  %r19 = load i64, ptr %r18
  %r20 = getelementptr inbounds i8, ptr %r16, i64 24
  %r21 = load ptr, ptr %r20
  %r22 = getelementptr inbounds i64, ptr %r21, i64 %r19
  %r23 = load i64, ptr %r22
  %r24 = inttoptr i64 %r23 to ptr
  %r25 = getelementptr inbounds i8, ptr %r24, i64 24
  %r26 = load ptr, ptr %r25
  %r27 = call i8 @bs_str_eq(ptr %r26, ptr @.str_16)
  %r28 = icmp ne i8 %r27, 0
  store i1 %r28, ptr %r7
  br label %sc_end_5
sc_end_5:
  %r29 = load i1, ptr %r7
  br i1 %r29, label %w_b_2, label %w_e_3
w_b_2:
  %r30 = load ptr, ptr %r1
  %r31 = load ptr, ptr %r6
  %r32 = getelementptr inbounds i8, ptr %r31, i64 24
  %r33 = load i64, ptr %r32
  %r34 = add i64 %r33, 1
  %r35 = call ptr @bs_fn_core_full_parser_bs_parse_and(ptr %r30, i64 %r34)
  store ptr %r35, ptr %r36
  %r37 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r38 = call ptr @bs_alloc(i32 7, i32 17, i64 32)
  %r39 = getelementptr inbounds i8, ptr %r38, i64 16
  store i64 17, ptr %r39
  call void @bs_inc_rc(ptr @.str_16)
  %r40 = ptrtoint ptr @.str_16 to i64
  %r41 = getelementptr inbounds i8, ptr %r38, i64 24
  store i64 %r40, ptr %r41
  %r42 = load ptr, ptr %r6
  %r43 = getelementptr inbounds i8, ptr %r42, i64 16
  %r44 = load ptr, ptr %r43
  call void @bs_inc_rc(ptr %r44)
  %r45 = ptrtoint ptr %r44 to i64
  %r46 = getelementptr inbounds i8, ptr %r38, i64 32
  store i64 %r45, ptr %r46
  %r47 = load ptr, ptr %r36
  %r48 = getelementptr inbounds i8, ptr %r47, i64 16
  %r49 = load ptr, ptr %r48
  call void @bs_inc_rc(ptr %r49)
  %r50 = ptrtoint ptr %r49 to i64
  %r51 = getelementptr inbounds i8, ptr %r38, i64 40
  store i64 %r50, ptr %r51
  call void @bs_inc_rc(ptr %r38)
  %r52 = getelementptr inbounds i8, ptr %r37, i64 16
  store ptr %r38, ptr %r52
  %r53 = load ptr, ptr %r36
  %r54 = getelementptr inbounds i8, ptr %r53, i64 24
  %r55 = load i64, ptr %r54
  %r56 = getelementptr inbounds i8, ptr %r37, i64 24
  store i64 %r55, ptr %r56
  store ptr %r37, ptr %r6
  %r57 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r57)
  br label %w_c_1
w_e_3:
  %r58 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r58)
  %r59 = load ptr, ptr %r6
  %r60 = icmp ne ptr %r59, %r58
  br i1 %r60, label %arc_d_6, label %arc_s_7
arc_d_6:
  call void @bs_dec_rc(ptr %r59)
  br label %arc_s_7
arc_s_7:
  ret ptr %r58

}

define internal ptr @bs_fn_core_full_parser_bs_parse_coalesce(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r6 = alloca ptr
  %r7 = alloca i1
  %r36 = alloca ptr
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = call ptr @bs_fn_core_full_parser_bs_parse_or(ptr %r3, i64 %r4)
  store ptr %r5, ptr %r6
  br label %w_c_1
w_c_1:
  %r8 = load ptr, ptr %r6
  %r9 = getelementptr inbounds i8, ptr %r8, i64 24
  %r10 = load i64, ptr %r9
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 12
  %r13 = load i32, ptr %r12
  %r14 = zext i32 %r13 to i64
  %r15 = icmp slt i64 %r10, %r14
  store i1 %r15, ptr %r7
  br i1 %r15, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r16 = load ptr, ptr %r1
  %r17 = load ptr, ptr %r6
  %r18 = getelementptr inbounds i8, ptr %r17, i64 24
  %r19 = load i64, ptr %r18
  %r20 = getelementptr inbounds i8, ptr %r16, i64 24
  %r21 = load ptr, ptr %r20
  %r22 = getelementptr inbounds i64, ptr %r21, i64 %r19
  %r23 = load i64, ptr %r22
  %r24 = inttoptr i64 %r23 to ptr
  %r25 = getelementptr inbounds i8, ptr %r24, i64 24
  %r26 = load ptr, ptr %r25
  %r27 = call i8 @bs_str_eq(ptr %r26, ptr @.str_48)
  %r28 = icmp ne i8 %r27, 0
  store i1 %r28, ptr %r7
  br label %sc_end_5
sc_end_5:
  %r29 = load i1, ptr %r7
  br i1 %r29, label %w_b_2, label %w_e_3
w_b_2:
  %r30 = load ptr, ptr %r1
  %r31 = load ptr, ptr %r6
  %r32 = getelementptr inbounds i8, ptr %r31, i64 24
  %r33 = load i64, ptr %r32
  %r34 = add i64 %r33, 1
  %r35 = call ptr @bs_fn_core_full_parser_bs_parse_or(ptr %r30, i64 %r34)
  store ptr %r35, ptr %r36
  %r37 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r38 = call ptr @bs_alloc(i32 7, i32 24, i64 24)
  %r39 = getelementptr inbounds i8, ptr %r38, i64 16
  store i64 24, ptr %r39
  %r40 = load ptr, ptr %r6
  %r41 = getelementptr inbounds i8, ptr %r40, i64 16
  %r42 = load ptr, ptr %r41
  call void @bs_inc_rc(ptr %r42)
  %r43 = ptrtoint ptr %r42 to i64
  %r44 = getelementptr inbounds i8, ptr %r38, i64 24
  store i64 %r43, ptr %r44
  %r45 = load ptr, ptr %r36
  %r46 = getelementptr inbounds i8, ptr %r45, i64 16
  %r47 = load ptr, ptr %r46
  call void @bs_inc_rc(ptr %r47)
  %r48 = ptrtoint ptr %r47 to i64
  %r49 = getelementptr inbounds i8, ptr %r38, i64 32
  store i64 %r48, ptr %r49
  call void @bs_inc_rc(ptr %r38)
  %r50 = getelementptr inbounds i8, ptr %r37, i64 16
  store ptr %r38, ptr %r50
  %r51 = load ptr, ptr %r36
  %r52 = getelementptr inbounds i8, ptr %r51, i64 24
  %r53 = load i64, ptr %r52
  %r54 = getelementptr inbounds i8, ptr %r37, i64 24
  store i64 %r53, ptr %r54
  store ptr %r37, ptr %r6
  %r55 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r55)
  br label %w_c_1
w_e_3:
  %r56 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r56)
  %r57 = load ptr, ptr %r6
  %r58 = icmp ne ptr %r57, %r56
  br i1 %r58, label %arc_d_6, label %arc_s_7
arc_d_6:
  call void @bs_dec_rc(ptr %r57)
  br label %arc_s_7
arc_s_7:
  ret ptr %r56

}

define internal ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r6 = alloca ptr
  %r20 = alloca i64
  %r21 = alloca i1
  %r40 = alloca i64
  %r45 = alloca ptr
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = call ptr @bs_fn_core_full_parser_bs_parse_coalesce(ptr %r3, i64 %r4)
  store ptr %r5, ptr %r6
  br label %w_c_1
w_c_1:
  %r7 = load ptr, ptr %r6
  %r8 = getelementptr inbounds i8, ptr %r7, i64 24
  %r9 = load i64, ptr %r8
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 12
  %r12 = load i32, ptr %r11
  %r13 = zext i32 %r12 to i64
  %r14 = icmp slt i64 %r9, %r13
  br i1 %r14, label %w_b_2, label %w_e_3
w_b_2:
  %r15 = load ptr, ptr %r1
  %r16 = load ptr, ptr %r6
  %r17 = getelementptr inbounds i8, ptr %r16, i64 24
  %r18 = load i64, ptr %r17
  %r19 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r15, i64 %r18)
  store i64 %r19, ptr %r20
  %r22 = load i64, ptr %r20
  %r23 = load ptr, ptr %r1
  %r24 = getelementptr inbounds i8, ptr %r23, i64 12
  %r25 = load i32, ptr %r24
  %r26 = zext i32 %r25 to i64
  %r27 = icmp slt i64 %r22, %r26
  store i1 %r27, ptr %r21
  br i1 %r27, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r28 = load ptr, ptr %r1
  %r29 = load i64, ptr %r20
  %r30 = getelementptr inbounds i8, ptr %r28, i64 24
  %r31 = load ptr, ptr %r30
  %r32 = getelementptr inbounds i64, ptr %r31, i64 %r29
  %r33 = load i64, ptr %r32
  %r34 = inttoptr i64 %r33 to ptr
  %r35 = getelementptr inbounds i8, ptr %r34, i64 24
  %r36 = load ptr, ptr %r35
  %r37 = call i8 @bs_str_eq(ptr %r36, ptr @.str_49)
  %r38 = icmp ne i8 %r37, 0
  store i1 %r38, ptr %r21
  br label %sc_end_5
sc_end_5:
  %r39 = load i1, ptr %r21
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_6, label %if_e_7
if_t_6:
  %r41 = load ptr, ptr %r1
  %r42 = load i64, ptr %r20
  %r43 = add i64 %r42, 1
  %r44 = call ptr @bs_fn_core_full_parser_bs_parse_coalesce(ptr %r41, i64 %r43)
  store ptr %r44, ptr %r45
  %r46 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r47 = call ptr @bs_alloc(i32 7, i32 26, i64 24)
  %r48 = getelementptr inbounds i8, ptr %r47, i64 16
  store i64 26, ptr %r48
  %r49 = load ptr, ptr %r6
  %r50 = getelementptr inbounds i8, ptr %r49, i64 16
  %r51 = load ptr, ptr %r50
  call void @bs_inc_rc(ptr %r51)
  %r52 = ptrtoint ptr %r51 to i64
  %r53 = getelementptr inbounds i8, ptr %r47, i64 24
  store i64 %r52, ptr %r53
  %r54 = load ptr, ptr %r45
  %r55 = getelementptr inbounds i8, ptr %r54, i64 16
  %r56 = load ptr, ptr %r55
  call void @bs_inc_rc(ptr %r56)
  %r57 = ptrtoint ptr %r56 to i64
  %r58 = getelementptr inbounds i8, ptr %r47, i64 32
  store i64 %r57, ptr %r58
  call void @bs_inc_rc(ptr %r47)
  %r59 = getelementptr inbounds i8, ptr %r46, i64 16
  store ptr %r47, ptr %r59
  %r60 = load ptr, ptr %r45
  %r61 = getelementptr inbounds i8, ptr %r60, i64 24
  %r62 = load i64, ptr %r61
  %r63 = getelementptr inbounds i8, ptr %r46, i64 24
  store i64 %r62, ptr %r63
  store ptr %r46, ptr %r6
  %r64 = load ptr, ptr %r45
  call void @bs_dec_rc(ptr %r64)
  store i64 0, ptr %r40
  br label %if_x_8
if_e_7:
  br label %w_e_3
if_x_8:
  %r65 = load i64, ptr %r40
  br label %w_c_1
w_e_3:
  %r66 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r66)
  %r67 = load ptr, ptr %r6
  %r68 = icmp ne ptr %r67, %r66
  br i1 %r68, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r67)
  br label %arc_s_10
arc_s_10:
  ret ptr %r66

}

define internal ptr @bs_fn_core_full_parser_bs_parse_stmt(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r7 = alloca i64
  %r11 = alloca i64
  %r15 = alloca i64
  %r37 = alloca ptr
  %r41 = alloca i64
  %r44 = alloca i1
  %r45 = alloca i1
  %r61 = alloca i64
  %r74 = alloca ptr
  %r77 = alloca ptr
  %r78 = alloca i1
  %r94 = alloca i64
  %r99 = alloca ptr
  %r108 = alloca i1
  %r124 = alloca i64
  %r131 = alloca ptr
  %r165 = alloca i64
  %r168 = alloca i64
  %r169 = alloca i1
  %r170 = alloca i1
  %r198 = alloca i64
  %r216 = alloca ptr
  %r239 = alloca i64
  %r254 = alloca i64
  %r269 = alloca i64
  %r274 = alloca ptr
  %r280 = alloca ptr
  %r307 = alloca i1
  %r316 = alloca i64
  %r327 = alloca ptr
  %r332 = alloca ptr
  %r333 = alloca i1
  %r353 = alloca i64
  %r360 = alloca ptr
  %r366 = alloca ptr
  %r416 = alloca ptr
  %r448 = alloca i1
  %r466 = alloca i64
  %r471 = alloca ptr
  %r494 = alloca i1
  %r499 = alloca i1
  %r500 = alloca i1
  %r540 = alloca i64
  %r552 = alloca ptr
  %r557 = alloca ptr
  %r599 = alloca ptr
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 12
  %r5 = load i32, ptr %r4
  %r6 = zext i32 %r5 to i64
  store i64 %r6, ptr %r7
  %r8 = load ptr, ptr %r1
  %r9 = load i64, ptr %r2
  %r10 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r8, i64 %r9)
  store i64 %r10, ptr %r11
  %r12 = load i64, ptr %r11
  %r13 = load i64, ptr %r7
  %r14 = icmp sge i64 %r12, %r13
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_1, label %if_e_2
if_t_1:
  %r16 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r17 = call ptr @bs_alloc(i32 7, i32 37, i64 16)
  %r18 = getelementptr inbounds i8, ptr %r17, i64 16
  store i64 37, ptr %r18
  %r19 = call ptr @bs_alloc(i32 7, i32 14, i64 16)
  %r20 = getelementptr inbounds i8, ptr %r19, i64 16
  store i64 14, ptr %r20
  call void @bs_inc_rc(ptr %r19)
  %r21 = ptrtoint ptr %r19 to i64
  %r22 = getelementptr inbounds i8, ptr %r17, i64 24
  store i64 %r21, ptr %r22
  call void @bs_inc_rc(ptr %r17)
  %r23 = getelementptr inbounds i8, ptr %r16, i64 16
  store ptr %r17, ptr %r23
  %r24 = load i64, ptr %r11
  %r25 = getelementptr inbounds i8, ptr %r16, i64 24
  store i64 %r24, ptr %r25
  ret ptr %r16
if_e_2:
  br label %if_x_3
if_x_3:
  %r26 = load i64, ptr %r15
  %r27 = inttoptr i64 %r26 to ptr
  %r28 = load ptr, ptr %r1
  %r29 = load i64, ptr %r11
  %r30 = getelementptr inbounds i8, ptr %r28, i64 24
  %r31 = load ptr, ptr %r30
  %r32 = getelementptr inbounds i64, ptr %r31, i64 %r29
  %r33 = load i64, ptr %r32
  %r34 = inttoptr i64 %r33 to ptr
  %r35 = getelementptr inbounds i8, ptr %r34, i64 24
  %r36 = load ptr, ptr %r35
  store ptr %r36, ptr %r37
  call void @bs_inc_rc(ptr %r36)
  %r38 = load ptr, ptr %r37
  %r39 = call i8 @bs_str_eq(ptr %r38, ptr @.str_50)
  %r40 = icmp ne i8 %r39, 0
  store i64 0, ptr %r41
  br i1 %r40, label %if_t_4, label %if_e_5
if_t_4:
  %r42 = load i64, ptr %r11
  %r43 = add i64 %r42, 1
  store i64 %r43, ptr %r11
  store i1 false, ptr %r44
  %r46 = load i64, ptr %r11
  %r47 = load i64, ptr %r7
  %r48 = icmp slt i64 %r46, %r47
  store i1 %r48, ptr %r45
  br i1 %r48, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r49 = load ptr, ptr %r1
  %r50 = load i64, ptr %r11
  %r51 = getelementptr inbounds i8, ptr %r49, i64 24
  %r52 = load ptr, ptr %r51
  %r53 = getelementptr inbounds i64, ptr %r52, i64 %r50
  %r54 = load i64, ptr %r53
  %r55 = inttoptr i64 %r54 to ptr
  %r56 = getelementptr inbounds i8, ptr %r55, i64 24
  %r57 = load ptr, ptr %r56
  %r58 = call i8 @bs_str_eq(ptr %r57, ptr @.str_51)
  %r59 = icmp ne i8 %r58, 0
  store i1 %r59, ptr %r45
  br label %sc_end_8
sc_end_8:
  %r60 = load i1, ptr %r45
  store i64 0, ptr %r61
  br i1 %r60, label %if_t_9, label %if_e_10
if_t_9:
  store i1 true, ptr %r44
  %r62 = load i64, ptr %r11
  %r63 = add i64 %r62, 1
  store i64 %r63, ptr %r11
  store i64 0, ptr %r61
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r64 = load i64, ptr %r61
  %r65 = load ptr, ptr %r1
  %r66 = load i64, ptr %r11
  %r67 = getelementptr inbounds i8, ptr %r65, i64 24
  %r68 = load ptr, ptr %r67
  %r69 = getelementptr inbounds i64, ptr %r68, i64 %r66
  %r70 = load i64, ptr %r69
  %r71 = inttoptr i64 %r70 to ptr
  %r72 = getelementptr inbounds i8, ptr %r71, i64 24
  %r73 = load ptr, ptr %r72
  store ptr %r73, ptr %r74
  call void @bs_inc_rc(ptr %r73)
  %r75 = load i64, ptr %r11
  %r76 = add i64 %r75, 1
  store i64 %r76, ptr %r11
  store ptr @.str_3, ptr %r77
  %r79 = load i64, ptr %r11
  %r80 = load i64, ptr %r7
  %r81 = icmp slt i64 %r79, %r80
  store i1 %r81, ptr %r78
  br i1 %r81, label %sc_rhs_12, label %sc_end_13
sc_rhs_12:
  %r82 = load ptr, ptr %r1
  %r83 = load i64, ptr %r11
  %r84 = getelementptr inbounds i8, ptr %r82, i64 24
  %r85 = load ptr, ptr %r84
  %r86 = getelementptr inbounds i64, ptr %r85, i64 %r83
  %r87 = load i64, ptr %r86
  %r88 = inttoptr i64 %r87 to ptr
  %r89 = getelementptr inbounds i8, ptr %r88, i64 24
  %r90 = load ptr, ptr %r89
  %r91 = call i8 @bs_str_eq(ptr %r90, ptr @.str_30)
  %r92 = icmp ne i8 %r91, 0
  store i1 %r92, ptr %r78
  br label %sc_end_13
sc_end_13:
  %r93 = load i1, ptr %r78
  store i64 0, ptr %r94
  br i1 %r93, label %if_t_14, label %if_e_15
if_t_14:
  %r95 = load ptr, ptr %r1
  %r96 = load i64, ptr %r11
  %r97 = add i64 %r96, 1
  %r98 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r95, i64 %r97)
  store ptr %r98, ptr %r99
  %r100 = load ptr, ptr %r99
  %r101 = getelementptr inbounds i8, ptr %r100, i64 16
  %r102 = load ptr, ptr %r101
  call void @bs_inc_rc(ptr %r102)
  store ptr %r102, ptr %r77
  %r103 = load ptr, ptr %r99
  %r104 = getelementptr inbounds i8, ptr %r103, i64 24
  %r105 = load i64, ptr %r104
  store i64 %r105, ptr %r11
  %r106 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r106)
  store i64 0, ptr %r94
  br label %if_x_16
if_e_15:
  br label %if_x_16
if_x_16:
  %r107 = load i64, ptr %r94
  %r109 = load i64, ptr %r11
  %r110 = load i64, ptr %r7
  %r111 = icmp slt i64 %r109, %r110
  store i1 %r111, ptr %r108
  br i1 %r111, label %sc_rhs_17, label %sc_end_18
sc_rhs_17:
  %r112 = load ptr, ptr %r1
  %r113 = load i64, ptr %r11
  %r114 = getelementptr inbounds i8, ptr %r112, i64 24
  %r115 = load ptr, ptr %r114
  %r116 = getelementptr inbounds i64, ptr %r115, i64 %r113
  %r117 = load i64, ptr %r116
  %r118 = inttoptr i64 %r117 to ptr
  %r119 = getelementptr inbounds i8, ptr %r118, i64 24
  %r120 = load ptr, ptr %r119
  %r121 = call i8 @bs_str_eq(ptr %r120, ptr @.str_52)
  %r122 = icmp ne i8 %r121, 0
  store i1 %r122, ptr %r108
  br label %sc_end_18
sc_end_18:
  %r123 = load i1, ptr %r108
  store i64 0, ptr %r124
  br i1 %r123, label %if_t_19, label %if_e_20
if_t_19:
  %r125 = load i64, ptr %r11
  %r126 = add i64 %r125, 1
  store i64 %r126, ptr %r11
  store i64 0, ptr %r124
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r127 = load i64, ptr %r124
  %r128 = load ptr, ptr %r1
  %r129 = load i64, ptr %r11
  %r130 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r128, i64 %r129)
  store ptr %r130, ptr %r131
  %r132 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r133 = call ptr @bs_alloc(i32 7, i32 30, i64 40)
  %r134 = getelementptr inbounds i8, ptr %r133, i64 16
  store i64 30, ptr %r134
  %r135 = load i1, ptr %r44
  %r136 = zext i1 %r135 to i64
  %r137 = getelementptr inbounds i8, ptr %r133, i64 24
  store i64 %r136, ptr %r137
  %r138 = load ptr, ptr %r74
  call void @bs_inc_rc(ptr %r138)
  %r139 = ptrtoint ptr %r138 to i64
  %r140 = getelementptr inbounds i8, ptr %r133, i64 32
  store i64 %r139, ptr %r140
  %r141 = load ptr, ptr %r77
  call void @bs_inc_rc(ptr %r141)
  %r142 = ptrtoint ptr %r141 to i64
  %r143 = getelementptr inbounds i8, ptr %r133, i64 40
  store i64 %r142, ptr %r143
  %r144 = load ptr, ptr %r131
  %r145 = getelementptr inbounds i8, ptr %r144, i64 16
  %r146 = load ptr, ptr %r145
  call void @bs_inc_rc(ptr %r146)
  %r147 = ptrtoint ptr %r146 to i64
  %r148 = getelementptr inbounds i8, ptr %r133, i64 48
  store i64 %r147, ptr %r148
  call void @bs_inc_rc(ptr %r133)
  %r149 = getelementptr inbounds i8, ptr %r132, i64 16
  store ptr %r133, ptr %r149
  %r150 = load ptr, ptr %r131
  %r151 = getelementptr inbounds i8, ptr %r150, i64 24
  %r152 = load i64, ptr %r151
  %r153 = getelementptr inbounds i8, ptr %r132, i64 24
  store i64 %r152, ptr %r153
  %r154 = load ptr, ptr %r131
  %r155 = icmp ne ptr %r154, %r132
  br i1 %r155, label %arc_d_22, label %arc_s_23
arc_d_22:
  call void @bs_dec_rc(ptr %r154)
  br label %arc_s_23
arc_s_23:
  %r156 = load ptr, ptr %r74
  %r157 = icmp ne ptr %r156, %r132
  br i1 %r157, label %arc_d_24, label %arc_s_25
arc_d_24:
  call void @bs_dec_rc(ptr %r156)
  br label %arc_s_25
arc_s_25:
  %r158 = load ptr, ptr %r37
  %r159 = icmp ne ptr %r158, %r132
  br i1 %r159, label %arc_d_26, label %arc_s_27
arc_d_26:
  call void @bs_dec_rc(ptr %r158)
  br label %arc_s_27
arc_s_27:
  ret ptr %r132
if_e_5:
  br label %if_x_6
if_x_6:
  %r160 = load i64, ptr %r41
  %r161 = inttoptr i64 %r160 to ptr
  %r162 = load ptr, ptr %r37
  %r163 = call i8 @bs_str_eq(ptr %r162, ptr @.str_27)
  %r164 = icmp ne i8 %r163, 0
  store i64 0, ptr %r165
  br i1 %r164, label %if_t_28, label %if_e_29
if_t_28:
  %r166 = load i64, ptr %r11
  %r167 = add i64 %r166, 1
  store i64 %r167, ptr %r168
  %r171 = load i64, ptr %r168
  %r172 = load i64, ptr %r7
  %r173 = icmp sge i64 %r171, %r172
  store i1 %r173, ptr %r170
  br i1 %r173, label %sc_end_32, label %sc_rhs_31
sc_rhs_31:
  %r174 = load ptr, ptr %r1
  %r175 = load i64, ptr %r168
  %r176 = getelementptr inbounds i8, ptr %r174, i64 24
  %r177 = load ptr, ptr %r176
  %r178 = getelementptr inbounds i64, ptr %r177, i64 %r175
  %r179 = load i64, ptr %r178
  %r180 = inttoptr i64 %r179 to ptr
  %r181 = getelementptr inbounds i8, ptr %r180, i64 24
  %r182 = load ptr, ptr %r181
  %r183 = call i8 @bs_str_eq(ptr %r182, ptr @.str_1)
  %r184 = icmp ne i8 %r183, 0
  store i1 %r184, ptr %r170
  br label %sc_end_32
sc_end_32:
  %r185 = load i1, ptr %r170
  store i1 %r185, ptr %r169
  br i1 %r185, label %sc_end_34, label %sc_rhs_33
sc_rhs_33:
  %r186 = load ptr, ptr %r1
  %r187 = load i64, ptr %r168
  %r188 = getelementptr inbounds i8, ptr %r186, i64 24
  %r189 = load ptr, ptr %r188
  %r190 = getelementptr inbounds i64, ptr %r189, i64 %r187
  %r191 = load i64, ptr %r190
  %r192 = inttoptr i64 %r191 to ptr
  %r193 = getelementptr inbounds i8, ptr %r192, i64 24
  %r194 = load ptr, ptr %r193
  %r195 = call i8 @bs_str_eq(ptr %r194, ptr @.str_25)
  %r196 = icmp ne i8 %r195, 0
  store i1 %r196, ptr %r169
  br label %sc_end_34
sc_end_34:
  %r197 = load i1, ptr %r169
  store i64 0, ptr %r198
  br i1 %r197, label %if_t_35, label %if_e_36
if_t_35:
  %r199 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r200 = call ptr @bs_alloc(i32 7, i32 32, i64 16)
  %r201 = getelementptr inbounds i8, ptr %r200, i64 16
  store i64 32, ptr %r201
  %r202 = call ptr @bs_alloc(i32 7, i32 14, i64 16)
  %r203 = getelementptr inbounds i8, ptr %r202, i64 16
  store i64 14, ptr %r203
  call void @bs_inc_rc(ptr %r202)
  %r204 = ptrtoint ptr %r202 to i64
  %r205 = getelementptr inbounds i8, ptr %r200, i64 24
  store i64 %r204, ptr %r205
  call void @bs_inc_rc(ptr %r200)
  %r206 = getelementptr inbounds i8, ptr %r199, i64 16
  store ptr %r200, ptr %r206
  %r207 = load i64, ptr %r168
  %r208 = getelementptr inbounds i8, ptr %r199, i64 24
  store i64 %r207, ptr %r208
  %r209 = load ptr, ptr %r37
  %r210 = icmp ne ptr %r209, %r199
  br i1 %r210, label %arc_d_38, label %arc_s_39
arc_d_38:
  call void @bs_dec_rc(ptr %r209)
  br label %arc_s_39
arc_s_39:
  ret ptr %r199
if_e_36:
  br label %if_x_37
if_x_37:
  %r211 = load i64, ptr %r198
  %r212 = inttoptr i64 %r211 to ptr
  %r213 = load ptr, ptr %r1
  %r214 = load i64, ptr %r168
  %r215 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r213, i64 %r214)
  store ptr %r215, ptr %r216
  %r217 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r218 = call ptr @bs_alloc(i32 7, i32 32, i64 16)
  %r219 = getelementptr inbounds i8, ptr %r218, i64 16
  store i64 32, ptr %r219
  %r220 = load ptr, ptr %r216
  %r221 = getelementptr inbounds i8, ptr %r220, i64 16
  %r222 = load ptr, ptr %r221
  call void @bs_inc_rc(ptr %r222)
  %r223 = ptrtoint ptr %r222 to i64
  %r224 = getelementptr inbounds i8, ptr %r218, i64 24
  store i64 %r223, ptr %r224
  call void @bs_inc_rc(ptr %r218)
  %r225 = getelementptr inbounds i8, ptr %r217, i64 16
  store ptr %r218, ptr %r225
  %r226 = load ptr, ptr %r216
  %r227 = getelementptr inbounds i8, ptr %r226, i64 24
  %r228 = load i64, ptr %r227
  %r229 = getelementptr inbounds i8, ptr %r217, i64 24
  store i64 %r228, ptr %r229
  %r230 = load ptr, ptr %r216
  %r231 = icmp ne ptr %r230, %r217
  br i1 %r231, label %arc_d_40, label %arc_s_41
arc_d_40:
  call void @bs_dec_rc(ptr %r230)
  br label %arc_s_41
arc_s_41:
  %r232 = load ptr, ptr %r37
  %r233 = icmp ne ptr %r232, %r217
  br i1 %r233, label %arc_d_42, label %arc_s_43
arc_d_42:
  call void @bs_dec_rc(ptr %r232)
  br label %arc_s_43
arc_s_43:
  ret ptr %r217
if_e_29:
  br label %if_x_30
if_x_30:
  %r234 = load i64, ptr %r165
  %r235 = inttoptr i64 %r234 to ptr
  %r236 = load ptr, ptr %r37
  %r237 = call i8 @bs_str_eq(ptr %r236, ptr @.str_28)
  %r238 = icmp ne i8 %r237, 0
  store i64 0, ptr %r239
  br i1 %r238, label %if_t_44, label %if_e_45
if_t_44:
  %r240 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r241 = call ptr @bs_alloc(i32 7, i32 35, i64 16)
  %r242 = getelementptr inbounds i8, ptr %r241, i64 16
  store i64 35, ptr %r242
  call void @bs_inc_rc(ptr %r241)
  %r243 = getelementptr inbounds i8, ptr %r240, i64 16
  store ptr %r241, ptr %r243
  %r244 = load i64, ptr %r11
  %r245 = add i64 %r244, 1
  %r246 = getelementptr inbounds i8, ptr %r240, i64 24
  store i64 %r245, ptr %r246
  %r247 = load ptr, ptr %r37
  %r248 = icmp ne ptr %r247, %r240
  br i1 %r248, label %arc_d_47, label %arc_s_48
arc_d_47:
  call void @bs_dec_rc(ptr %r247)
  br label %arc_s_48
arc_s_48:
  ret ptr %r240
if_e_45:
  br label %if_x_46
if_x_46:
  %r249 = load i64, ptr %r239
  %r250 = inttoptr i64 %r249 to ptr
  %r251 = load ptr, ptr %r37
  %r252 = call i8 @bs_str_eq(ptr %r251, ptr @.str_29)
  %r253 = icmp ne i8 %r252, 0
  store i64 0, ptr %r254
  br i1 %r253, label %if_t_49, label %if_e_50
if_t_49:
  %r255 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r256 = call ptr @bs_alloc(i32 7, i32 36, i64 16)
  %r257 = getelementptr inbounds i8, ptr %r256, i64 16
  store i64 36, ptr %r257
  call void @bs_inc_rc(ptr %r256)
  %r258 = getelementptr inbounds i8, ptr %r255, i64 16
  store ptr %r256, ptr %r258
  %r259 = load i64, ptr %r11
  %r260 = add i64 %r259, 1
  %r261 = getelementptr inbounds i8, ptr %r255, i64 24
  store i64 %r260, ptr %r261
  %r262 = load ptr, ptr %r37
  %r263 = icmp ne ptr %r262, %r255
  br i1 %r263, label %arc_d_52, label %arc_s_53
arc_d_52:
  call void @bs_dec_rc(ptr %r262)
  br label %arc_s_53
arc_s_53:
  ret ptr %r255
if_e_50:
  br label %if_x_51
if_x_51:
  %r264 = load i64, ptr %r254
  %r265 = inttoptr i64 %r264 to ptr
  %r266 = load ptr, ptr %r37
  %r267 = call i8 @bs_str_eq(ptr %r266, ptr @.str_53)
  %r268 = icmp ne i8 %r267, 0
  store i64 0, ptr %r269
  br i1 %r268, label %if_t_54, label %if_e_55
if_t_54:
  %r270 = load ptr, ptr %r1
  %r271 = load i64, ptr %r11
  %r272 = add i64 %r271, 1
  %r273 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r270, i64 %r272)
  store ptr %r273, ptr %r274
  %r275 = load ptr, ptr %r1
  %r276 = load ptr, ptr %r274
  %r277 = getelementptr inbounds i8, ptr %r276, i64 24
  %r278 = load i64, ptr %r277
  %r279 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r275, i64 %r278)
  store ptr %r279, ptr %r280
  %r281 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r282 = call ptr @bs_alloc(i32 7, i32 33, i64 24)
  %r283 = getelementptr inbounds i8, ptr %r282, i64 16
  store i64 33, ptr %r283
  %r284 = load ptr, ptr %r274
  %r285 = getelementptr inbounds i8, ptr %r284, i64 16
  %r286 = load ptr, ptr %r285
  call void @bs_inc_rc(ptr %r286)
  %r287 = ptrtoint ptr %r286 to i64
  %r288 = getelementptr inbounds i8, ptr %r282, i64 24
  store i64 %r287, ptr %r288
  %r289 = load ptr, ptr %r280
  %r290 = getelementptr inbounds i8, ptr %r289, i64 16
  %r291 = load ptr, ptr %r290
  call void @bs_inc_rc(ptr %r291)
  %r292 = ptrtoint ptr %r291 to i64
  %r293 = getelementptr inbounds i8, ptr %r282, i64 32
  store i64 %r292, ptr %r293
  call void @bs_inc_rc(ptr %r282)
  %r294 = getelementptr inbounds i8, ptr %r281, i64 16
  store ptr %r282, ptr %r294
  %r295 = load ptr, ptr %r280
  %r296 = getelementptr inbounds i8, ptr %r295, i64 24
  %r297 = load i64, ptr %r296
  %r298 = getelementptr inbounds i8, ptr %r281, i64 24
  store i64 %r297, ptr %r298
  %r299 = load ptr, ptr %r280
  %r300 = icmp ne ptr %r299, %r281
  br i1 %r300, label %arc_d_57, label %arc_s_58
arc_d_57:
  call void @bs_dec_rc(ptr %r299)
  br label %arc_s_58
arc_s_58:
  %r301 = load ptr, ptr %r274
  %r302 = icmp ne ptr %r301, %r281
  br i1 %r302, label %arc_d_59, label %arc_s_60
arc_d_59:
  call void @bs_dec_rc(ptr %r301)
  br label %arc_s_60
arc_s_60:
  %r303 = load ptr, ptr %r37
  %r304 = icmp ne ptr %r303, %r281
  br i1 %r304, label %arc_d_61, label %arc_s_62
arc_d_61:
  call void @bs_dec_rc(ptr %r303)
  br label %arc_s_62
arc_s_62:
  ret ptr %r281
if_e_55:
  br label %if_x_56
if_x_56:
  %r305 = load i64, ptr %r269
  %r306 = inttoptr i64 %r305 to ptr
  %r308 = load ptr, ptr %r37
  %r309 = call i8 @bs_str_eq(ptr %r308, ptr @.str_54)
  %r310 = icmp ne i8 %r309, 0
  store i1 %r310, ptr %r307
  br i1 %r310, label %sc_rhs_63, label %sc_end_64
sc_rhs_63:
  %r311 = load i64, ptr %r11
  %r312 = add i64 %r311, 2
  %r313 = load i64, ptr %r7
  %r314 = icmp slt i64 %r312, %r313
  store i1 %r314, ptr %r307
  br label %sc_end_64
sc_end_64:
  %r315 = load i1, ptr %r307
  store i64 0, ptr %r316
  br i1 %r315, label %if_t_65, label %if_e_66
if_t_65:
  %r317 = load ptr, ptr %r1
  %r318 = load i64, ptr %r11
  %r319 = add i64 %r318, 1
  %r320 = getelementptr inbounds i8, ptr %r317, i64 24
  %r321 = load ptr, ptr %r320
  %r322 = getelementptr inbounds i64, ptr %r321, i64 %r319
  %r323 = load i64, ptr %r322
  %r324 = inttoptr i64 %r323 to ptr
  %r325 = getelementptr inbounds i8, ptr %r324, i64 24
  %r326 = load ptr, ptr %r325
  store ptr %r326, ptr %r327
  call void @bs_inc_rc(ptr %r326)
  %r328 = load ptr, ptr %r1
  %r329 = load i64, ptr %r11
  %r330 = add i64 %r329, 3
  %r331 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r328, i64 %r330)
  store ptr %r331, ptr %r332
  %r334 = load ptr, ptr %r332
  %r335 = getelementptr inbounds i8, ptr %r334, i64 24
  %r336 = load i64, ptr %r335
  %r337 = load i64, ptr %r7
  %r338 = icmp slt i64 %r336, %r337
  store i1 %r338, ptr %r333
  br i1 %r338, label %sc_rhs_68, label %sc_end_69
sc_rhs_68:
  %r339 = load ptr, ptr %r1
  %r340 = load ptr, ptr %r332
  %r341 = getelementptr inbounds i8, ptr %r340, i64 24
  %r342 = load i64, ptr %r341
  %r343 = getelementptr inbounds i8, ptr %r339, i64 24
  %r344 = load ptr, ptr %r343
  %r345 = getelementptr inbounds i64, ptr %r344, i64 %r342
  %r346 = load i64, ptr %r345
  %r347 = inttoptr i64 %r346 to ptr
  %r348 = getelementptr inbounds i8, ptr %r347, i64 24
  %r349 = load ptr, ptr %r348
  %r350 = call i8 @bs_str_eq(ptr %r349, ptr @.str_55)
  %r351 = icmp ne i8 %r350, 0
  store i1 %r351, ptr %r333
  br label %sc_end_69
sc_end_69:
  %r352 = load i1, ptr %r333
  store i64 0, ptr %r353
  br i1 %r352, label %if_t_70, label %if_e_71
if_t_70:
  %r354 = load ptr, ptr %r1
  %r355 = load ptr, ptr %r332
  %r356 = getelementptr inbounds i8, ptr %r355, i64 24
  %r357 = load i64, ptr %r356
  %r358 = add i64 %r357, 1
  %r359 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r354, i64 %r358)
  store ptr %r359, ptr %r360
  %r361 = load ptr, ptr %r1
  %r362 = load ptr, ptr %r360
  %r363 = getelementptr inbounds i8, ptr %r362, i64 24
  %r364 = load i64, ptr %r363
  %r365 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r361, i64 %r364)
  store ptr %r365, ptr %r366
  %r367 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r368 = call ptr @bs_alloc(i32 7, i32 34, i64 32)
  %r369 = getelementptr inbounds i8, ptr %r368, i64 16
  store i64 34, ptr %r369
  %r370 = load ptr, ptr %r327
  call void @bs_inc_rc(ptr %r370)
  %r371 = ptrtoint ptr %r370 to i64
  %r372 = getelementptr inbounds i8, ptr %r368, i64 24
  store i64 %r371, ptr %r372
  %r373 = call ptr @bs_alloc(i32 7, i32 17, i64 32)
  %r374 = getelementptr inbounds i8, ptr %r373, i64 16
  store i64 17, ptr %r374
  call void @bs_inc_rc(ptr @.str_55)
  %r375 = ptrtoint ptr @.str_55 to i64
  %r376 = getelementptr inbounds i8, ptr %r373, i64 24
  store i64 %r375, ptr %r376
  %r377 = load ptr, ptr %r332
  %r378 = getelementptr inbounds i8, ptr %r377, i64 16
  %r379 = load ptr, ptr %r378
  call void @bs_inc_rc(ptr %r379)
  %r380 = ptrtoint ptr %r379 to i64
  %r381 = getelementptr inbounds i8, ptr %r373, i64 32
  store i64 %r380, ptr %r381
  %r382 = load ptr, ptr %r360
  %r383 = getelementptr inbounds i8, ptr %r382, i64 16
  %r384 = load ptr, ptr %r383
  call void @bs_inc_rc(ptr %r384)
  %r385 = ptrtoint ptr %r384 to i64
  %r386 = getelementptr inbounds i8, ptr %r373, i64 40
  store i64 %r385, ptr %r386
  call void @bs_inc_rc(ptr %r373)
  %r387 = ptrtoint ptr %r373 to i64
  %r388 = getelementptr inbounds i8, ptr %r368, i64 32
  store i64 %r387, ptr %r388
  %r389 = load ptr, ptr %r366
  %r390 = getelementptr inbounds i8, ptr %r389, i64 16
  %r391 = load ptr, ptr %r390
  call void @bs_inc_rc(ptr %r391)
  %r392 = ptrtoint ptr %r391 to i64
  %r393 = getelementptr inbounds i8, ptr %r368, i64 40
  store i64 %r392, ptr %r393
  call void @bs_inc_rc(ptr %r368)
  %r394 = getelementptr inbounds i8, ptr %r367, i64 16
  store ptr %r368, ptr %r394
  %r395 = load ptr, ptr %r366
  %r396 = getelementptr inbounds i8, ptr %r395, i64 24
  %r397 = load i64, ptr %r396
  %r398 = getelementptr inbounds i8, ptr %r367, i64 24
  store i64 %r397, ptr %r398
  %r399 = load ptr, ptr %r366
  %r400 = icmp ne ptr %r399, %r367
  br i1 %r400, label %arc_d_73, label %arc_s_74
arc_d_73:
  call void @bs_dec_rc(ptr %r399)
  br label %arc_s_74
arc_s_74:
  %r401 = load ptr, ptr %r360
  %r402 = icmp ne ptr %r401, %r367
  br i1 %r402, label %arc_d_75, label %arc_s_76
arc_d_75:
  call void @bs_dec_rc(ptr %r401)
  br label %arc_s_76
arc_s_76:
  %r403 = load ptr, ptr %r332
  %r404 = icmp ne ptr %r403, %r367
  br i1 %r404, label %arc_d_77, label %arc_s_78
arc_d_77:
  call void @bs_dec_rc(ptr %r403)
  br label %arc_s_78
arc_s_78:
  %r405 = load ptr, ptr %r327
  %r406 = icmp ne ptr %r405, %r367
  br i1 %r406, label %arc_d_79, label %arc_s_80
arc_d_79:
  call void @bs_dec_rc(ptr %r405)
  br label %arc_s_80
arc_s_80:
  %r407 = load ptr, ptr %r37
  %r408 = icmp ne ptr %r407, %r367
  br i1 %r408, label %arc_d_81, label %arc_s_82
arc_d_81:
  call void @bs_dec_rc(ptr %r407)
  br label %arc_s_82
arc_s_82:
  ret ptr %r367
if_e_71:
  br label %if_x_72
if_x_72:
  %r409 = load i64, ptr %r353
  %r410 = inttoptr i64 %r409 to ptr
  %r411 = load ptr, ptr %r1
  %r412 = load ptr, ptr %r332
  %r413 = getelementptr inbounds i8, ptr %r412, i64 24
  %r414 = load i64, ptr %r413
  %r415 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r411, i64 %r414)
  store ptr %r415, ptr %r416
  %r417 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r418 = call ptr @bs_alloc(i32 7, i32 34, i64 32)
  %r419 = getelementptr inbounds i8, ptr %r418, i64 16
  store i64 34, ptr %r419
  %r420 = load ptr, ptr %r327
  call void @bs_inc_rc(ptr %r420)
  %r421 = ptrtoint ptr %r420 to i64
  %r422 = getelementptr inbounds i8, ptr %r418, i64 24
  store i64 %r421, ptr %r422
  %r423 = load ptr, ptr %r332
  %r424 = getelementptr inbounds i8, ptr %r423, i64 16
  %r425 = load ptr, ptr %r424
  call void @bs_inc_rc(ptr %r425)
  %r426 = ptrtoint ptr %r425 to i64
  %r427 = getelementptr inbounds i8, ptr %r418, i64 32
  store i64 %r426, ptr %r427
  %r428 = load ptr, ptr %r416
  %r429 = getelementptr inbounds i8, ptr %r428, i64 16
  %r430 = load ptr, ptr %r429
  call void @bs_inc_rc(ptr %r430)
  %r431 = ptrtoint ptr %r430 to i64
  %r432 = getelementptr inbounds i8, ptr %r418, i64 40
  store i64 %r431, ptr %r432
  call void @bs_inc_rc(ptr %r418)
  %r433 = getelementptr inbounds i8, ptr %r417, i64 16
  store ptr %r418, ptr %r433
  %r434 = load ptr, ptr %r416
  %r435 = getelementptr inbounds i8, ptr %r434, i64 24
  %r436 = load i64, ptr %r435
  %r437 = getelementptr inbounds i8, ptr %r417, i64 24
  store i64 %r436, ptr %r437
  %r438 = load ptr, ptr %r416
  %r439 = icmp ne ptr %r438, %r417
  br i1 %r439, label %arc_d_83, label %arc_s_84
arc_d_83:
  call void @bs_dec_rc(ptr %r438)
  br label %arc_s_84
arc_s_84:
  %r440 = load ptr, ptr %r332
  %r441 = icmp ne ptr %r440, %r417
  br i1 %r441, label %arc_d_85, label %arc_s_86
arc_d_85:
  call void @bs_dec_rc(ptr %r440)
  br label %arc_s_86
arc_s_86:
  %r442 = load ptr, ptr %r327
  %r443 = icmp ne ptr %r442, %r417
  br i1 %r443, label %arc_d_87, label %arc_s_88
arc_d_87:
  call void @bs_dec_rc(ptr %r442)
  br label %arc_s_88
arc_s_88:
  %r444 = load ptr, ptr %r37
  %r445 = icmp ne ptr %r444, %r417
  br i1 %r445, label %arc_d_89, label %arc_s_90
arc_d_89:
  call void @bs_dec_rc(ptr %r444)
  br label %arc_s_90
arc_s_90:
  ret ptr %r417
if_e_66:
  br label %if_x_67
if_x_67:
  %r446 = load i64, ptr %r316
  %r447 = inttoptr i64 %r446 to ptr
  %r449 = load i64, ptr %r11
  %r450 = add i64 %r449, 1
  %r451 = load i64, ptr %r7
  %r452 = icmp slt i64 %r450, %r451
  store i1 %r452, ptr %r448
  br i1 %r452, label %sc_rhs_91, label %sc_end_92
sc_rhs_91:
  %r453 = load ptr, ptr %r1
  %r454 = load i64, ptr %r11
  %r455 = add i64 %r454, 1
  %r456 = getelementptr inbounds i8, ptr %r453, i64 24
  %r457 = load ptr, ptr %r456
  %r458 = getelementptr inbounds i64, ptr %r457, i64 %r455
  %r459 = load i64, ptr %r458
  %r460 = inttoptr i64 %r459 to ptr
  %r461 = getelementptr inbounds i8, ptr %r460, i64 24
  %r462 = load ptr, ptr %r461
  %r463 = call i8 @bs_str_eq(ptr %r462, ptr @.str_52)
  %r464 = icmp ne i8 %r463, 0
  store i1 %r464, ptr %r448
  br label %sc_end_92
sc_end_92:
  %r465 = load i1, ptr %r448
  store i64 0, ptr %r466
  br i1 %r465, label %if_t_93, label %if_e_94
if_t_93:
  %r467 = load ptr, ptr %r1
  %r468 = load i64, ptr %r11
  %r469 = add i64 %r468, 2
  %r470 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r467, i64 %r469)
  store ptr %r470, ptr %r471
  %r472 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r473 = call ptr @bs_alloc(i32 7, i32 31, i64 24)
  %r474 = getelementptr inbounds i8, ptr %r473, i64 16
  store i64 31, ptr %r474
  %r475 = load ptr, ptr %r37
  call void @bs_inc_rc(ptr %r475)
  %r476 = ptrtoint ptr %r475 to i64
  %r477 = getelementptr inbounds i8, ptr %r473, i64 24
  store i64 %r476, ptr %r477
  %r478 = load ptr, ptr %r471
  %r479 = getelementptr inbounds i8, ptr %r478, i64 16
  %r480 = load ptr, ptr %r479
  call void @bs_inc_rc(ptr %r480)
  %r481 = ptrtoint ptr %r480 to i64
  %r482 = getelementptr inbounds i8, ptr %r473, i64 32
  store i64 %r481, ptr %r482
  call void @bs_inc_rc(ptr %r473)
  %r483 = getelementptr inbounds i8, ptr %r472, i64 16
  store ptr %r473, ptr %r483
  %r484 = load ptr, ptr %r471
  %r485 = getelementptr inbounds i8, ptr %r484, i64 24
  %r486 = load i64, ptr %r485
  %r487 = getelementptr inbounds i8, ptr %r472, i64 24
  store i64 %r486, ptr %r487
  %r488 = load ptr, ptr %r471
  %r489 = icmp ne ptr %r488, %r472
  br i1 %r489, label %arc_d_96, label %arc_s_97
arc_d_96:
  call void @bs_dec_rc(ptr %r488)
  br label %arc_s_97
arc_s_97:
  %r490 = load ptr, ptr %r37
  %r491 = icmp ne ptr %r490, %r472
  br i1 %r491, label %arc_d_98, label %arc_s_99
arc_d_98:
  call void @bs_dec_rc(ptr %r490)
  br label %arc_s_99
arc_s_99:
  ret ptr %r472
if_e_94:
  br label %if_x_95
if_x_95:
  %r492 = load i64, ptr %r466
  %r493 = inttoptr i64 %r492 to ptr
  %r495 = load i64, ptr %r11
  %r496 = add i64 %r495, 1
  %r497 = load i64, ptr %r7
  %r498 = icmp slt i64 %r496, %r497
  store i1 %r498, ptr %r494
  br i1 %r498, label %sc_rhs_100, label %sc_end_101
sc_rhs_100:
  %r501 = load ptr, ptr %r1
  %r502 = load i64, ptr %r11
  %r503 = add i64 %r502, 1
  %r504 = getelementptr inbounds i8, ptr %r501, i64 24
  %r505 = load ptr, ptr %r504
  %r506 = getelementptr inbounds i64, ptr %r505, i64 %r503
  %r507 = load i64, ptr %r506
  %r508 = inttoptr i64 %r507 to ptr
  %r509 = getelementptr inbounds i8, ptr %r508, i64 24
  %r510 = load ptr, ptr %r509
  %r511 = call i8 @bs_str_eq(ptr %r510, ptr @.str_56)
  %r512 = icmp ne i8 %r511, 0
  store i1 %r512, ptr %r500
  br i1 %r512, label %sc_end_103, label %sc_rhs_102
sc_rhs_102:
  %r513 = load ptr, ptr %r1
  %r514 = load i64, ptr %r11
  %r515 = add i64 %r514, 1
  %r516 = getelementptr inbounds i8, ptr %r513, i64 24
  %r517 = load ptr, ptr %r516
  %r518 = getelementptr inbounds i64, ptr %r517, i64 %r515
  %r519 = load i64, ptr %r518
  %r520 = inttoptr i64 %r519 to ptr
  %r521 = getelementptr inbounds i8, ptr %r520, i64 24
  %r522 = load ptr, ptr %r521
  %r523 = call i8 @bs_str_eq(ptr %r522, ptr @.str_57)
  %r524 = icmp ne i8 %r523, 0
  store i1 %r524, ptr %r500
  br label %sc_end_103
sc_end_103:
  %r525 = load i1, ptr %r500
  store i1 %r525, ptr %r499
  br i1 %r525, label %sc_end_105, label %sc_rhs_104
sc_rhs_104:
  %r526 = load ptr, ptr %r1
  %r527 = load i64, ptr %r11
  %r528 = add i64 %r527, 1
  %r529 = getelementptr inbounds i8, ptr %r526, i64 24
  %r530 = load ptr, ptr %r529
  %r531 = getelementptr inbounds i64, ptr %r530, i64 %r528
  %r532 = load i64, ptr %r531
  %r533 = inttoptr i64 %r532 to ptr
  %r534 = getelementptr inbounds i8, ptr %r533, i64 24
  %r535 = load ptr, ptr %r534
  %r536 = call i8 @bs_str_eq(ptr %r535, ptr @.str_58)
  %r537 = icmp ne i8 %r536, 0
  store i1 %r537, ptr %r499
  br label %sc_end_105
sc_end_105:
  %r538 = load i1, ptr %r499
  store i1 %r538, ptr %r494
  br label %sc_end_101
sc_end_101:
  %r539 = load i1, ptr %r494
  store i64 0, ptr %r540
  br i1 %r539, label %if_t_106, label %if_e_107
if_t_106:
  %r541 = load ptr, ptr %r1
  %r542 = load i64, ptr %r11
  %r543 = add i64 %r542, 1
  %r544 = getelementptr inbounds i8, ptr %r541, i64 24
  %r545 = load ptr, ptr %r544
  %r546 = getelementptr inbounds i64, ptr %r545, i64 %r543
  %r547 = load i64, ptr %r546
  %r548 = inttoptr i64 %r547 to ptr
  %r549 = getelementptr inbounds i8, ptr %r548, i64 24
  %r550 = load ptr, ptr %r549
  %r551 = call ptr @bs_str_slice(ptr %r550, i64 0, i64 1)
  store ptr %r551, ptr %r552
  %r553 = load ptr, ptr %r1
  %r554 = load i64, ptr %r11
  %r555 = add i64 %r554, 2
  %r556 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r553, i64 %r555)
  store ptr %r556, ptr %r557
  %r558 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r559 = call ptr @bs_alloc(i32 7, i32 31, i64 24)
  %r560 = getelementptr inbounds i8, ptr %r559, i64 16
  store i64 31, ptr %r560
  %r561 = load ptr, ptr %r37
  call void @bs_inc_rc(ptr %r561)
  %r562 = ptrtoint ptr %r561 to i64
  %r563 = getelementptr inbounds i8, ptr %r559, i64 24
  store i64 %r562, ptr %r563
  %r564 = call ptr @bs_alloc(i32 7, i32 17, i64 32)
  %r565 = getelementptr inbounds i8, ptr %r564, i64 16
  store i64 17, ptr %r565
  %r566 = load ptr, ptr %r552
  call void @bs_inc_rc(ptr %r566)
  %r567 = ptrtoint ptr %r566 to i64
  %r568 = getelementptr inbounds i8, ptr %r564, i64 24
  store i64 %r567, ptr %r568
  %r569 = call ptr @bs_alloc(i32 7, i32 15, i64 16)
  %r570 = getelementptr inbounds i8, ptr %r569, i64 16
  store i64 15, ptr %r570
  %r571 = load ptr, ptr %r37
  call void @bs_inc_rc(ptr %r571)
  %r572 = ptrtoint ptr %r571 to i64
  %r573 = getelementptr inbounds i8, ptr %r569, i64 24
  store i64 %r572, ptr %r573
  call void @bs_inc_rc(ptr %r569)
  %r574 = ptrtoint ptr %r569 to i64
  %r575 = getelementptr inbounds i8, ptr %r564, i64 32
  store i64 %r574, ptr %r575
  %r576 = load ptr, ptr %r557
  %r577 = getelementptr inbounds i8, ptr %r576, i64 16
  %r578 = load ptr, ptr %r577
  call void @bs_inc_rc(ptr %r578)
  %r579 = ptrtoint ptr %r578 to i64
  %r580 = getelementptr inbounds i8, ptr %r564, i64 40
  store i64 %r579, ptr %r580
  call void @bs_inc_rc(ptr %r564)
  %r581 = ptrtoint ptr %r564 to i64
  %r582 = getelementptr inbounds i8, ptr %r559, i64 32
  store i64 %r581, ptr %r582
  call void @bs_inc_rc(ptr %r559)
  %r583 = getelementptr inbounds i8, ptr %r558, i64 16
  store ptr %r559, ptr %r583
  %r584 = load ptr, ptr %r557
  %r585 = getelementptr inbounds i8, ptr %r584, i64 24
  %r586 = load i64, ptr %r585
  %r587 = getelementptr inbounds i8, ptr %r558, i64 24
  store i64 %r586, ptr %r587
  %r588 = load ptr, ptr %r557
  %r589 = icmp ne ptr %r588, %r558
  br i1 %r589, label %arc_d_109, label %arc_s_110
arc_d_109:
  call void @bs_dec_rc(ptr %r588)
  br label %arc_s_110
arc_s_110:
  %r590 = load ptr, ptr %r552
  %r591 = icmp ne ptr %r590, %r558
  br i1 %r591, label %arc_d_111, label %arc_s_112
arc_d_111:
  call void @bs_dec_rc(ptr %r590)
  br label %arc_s_112
arc_s_112:
  %r592 = load ptr, ptr %r37
  %r593 = icmp ne ptr %r592, %r558
  br i1 %r593, label %arc_d_113, label %arc_s_114
arc_d_113:
  call void @bs_dec_rc(ptr %r592)
  br label %arc_s_114
arc_s_114:
  ret ptr %r558
if_e_107:
  br label %if_x_108
if_x_108:
  %r594 = load i64, ptr %r540
  %r595 = inttoptr i64 %r594 to ptr
  %r596 = load ptr, ptr %r1
  %r597 = load i64, ptr %r11
  %r598 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r596, i64 %r597)
  store ptr %r598, ptr %r599
  %r600 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r601 = call ptr @bs_alloc(i32 7, i32 37, i64 16)
  %r602 = getelementptr inbounds i8, ptr %r601, i64 16
  store i64 37, ptr %r602
  %r603 = load ptr, ptr %r599
  %r604 = getelementptr inbounds i8, ptr %r603, i64 16
  %r605 = load ptr, ptr %r604
  call void @bs_inc_rc(ptr %r605)
  %r606 = ptrtoint ptr %r605 to i64
  %r607 = getelementptr inbounds i8, ptr %r601, i64 24
  store i64 %r606, ptr %r607
  call void @bs_inc_rc(ptr %r601)
  %r608 = getelementptr inbounds i8, ptr %r600, i64 16
  store ptr %r601, ptr %r608
  %r609 = load ptr, ptr %r599
  %r610 = getelementptr inbounds i8, ptr %r609, i64 24
  %r611 = load i64, ptr %r610
  %r612 = getelementptr inbounds i8, ptr %r600, i64 24
  store i64 %r611, ptr %r612
  %r613 = load ptr, ptr %r599
  %r614 = icmp ne ptr %r613, %r600
  br i1 %r614, label %arc_d_115, label %arc_s_116
arc_d_115:
  call void @bs_dec_rc(ptr %r613)
  br label %arc_s_116
arc_s_116:
  %r615 = load ptr, ptr %r37
  %r616 = icmp ne ptr %r615, %r600
  br i1 %r616, label %arc_d_117, label %arc_s_118
arc_d_117:
  call void @bs_dec_rc(ptr %r615)
  br label %arc_s_118
arc_s_118:
  ret ptr %r600

}

define internal ptr @bs_fn_core_full_parser_bs_parse_block(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r7 = alloca i64
  %r11 = alloca i64
  %r12 = alloca i1
  %r28 = alloca i64
  %r33 = alloca ptr
  %r40 = alloca i1
  %r56 = alloca i64
  %r61 = alloca ptr
  %r73 = alloca i64
  %r81 = alloca i1
  %r97 = alloca i64
  store ptr %arg_toks, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 12
  %r5 = load i32, ptr %r4
  %r6 = zext i32 %r5 to i64
  store i64 %r6, ptr %r7
  %r8 = load ptr, ptr %r1
  %r9 = load i64, ptr %r2
  %r10 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r8, i64 %r9)
  store i64 %r10, ptr %r11
  %r13 = load i64, ptr %r11
  %r14 = load i64, ptr %r7
  %r15 = icmp slt i64 %r13, %r14
  store i1 %r15, ptr %r12
  br i1 %r15, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r16 = load ptr, ptr %r1
  %r17 = load i64, ptr %r11
  %r18 = getelementptr inbounds i8, ptr %r16, i64 24
  %r19 = load ptr, ptr %r18
  %r20 = getelementptr inbounds i64, ptr %r19, i64 %r17
  %r21 = load i64, ptr %r20
  %r22 = inttoptr i64 %r21 to ptr
  %r23 = getelementptr inbounds i8, ptr %r22, i64 24
  %r24 = load ptr, ptr %r23
  %r25 = call i8 @bs_str_eq(ptr %r24, ptr @.str_17)
  %r26 = icmp ne i8 %r25, 0
  store i1 %r26, ptr %r12
  br label %sc_end_2
sc_end_2:
  %r27 = load i1, ptr %r12
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_3, label %if_e_4
if_t_3:
  %r29 = load i64, ptr %r11
  %r30 = add i64 %r29, 1
  store i64 %r30, ptr %r11
  store i64 0, ptr %r28
  br label %if_x_5
if_e_4:
  br label %if_x_5
if_x_5:
  %r31 = load i64, ptr %r28
  %r32 = call ptr @bs_list_alloc(i64 0)
  store ptr %r32, ptr %r33
  br label %w_c_6
w_c_6:
  %r34 = load i64, ptr %r11
  %r35 = load i64, ptr %r7
  %r36 = icmp slt i64 %r34, %r35
  br i1 %r36, label %w_b_7, label %w_e_8
w_b_7:
  %r37 = load ptr, ptr %r1
  %r38 = load i64, ptr %r11
  %r39 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r37, i64 %r38)
  store i64 %r39, ptr %r11
  %r41 = load i64, ptr %r11
  %r42 = load i64, ptr %r7
  %r43 = icmp sge i64 %r41, %r42
  store i1 %r43, ptr %r40
  br i1 %r43, label %sc_end_10, label %sc_rhs_9
sc_rhs_9:
  %r44 = load ptr, ptr %r1
  %r45 = load i64, ptr %r11
  %r46 = getelementptr inbounds i8, ptr %r44, i64 24
  %r47 = load ptr, ptr %r46
  %r48 = getelementptr inbounds i64, ptr %r47, i64 %r45
  %r49 = load i64, ptr %r48
  %r50 = inttoptr i64 %r49 to ptr
  %r51 = getelementptr inbounds i8, ptr %r50, i64 24
  %r52 = load ptr, ptr %r51
  %r53 = call i8 @bs_str_eq(ptr %r52, ptr @.str_25)
  %r54 = icmp ne i8 %r53, 0
  store i1 %r54, ptr %r40
  br label %sc_end_10
sc_end_10:
  %r55 = load i1, ptr %r40
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_11, label %if_e_12
if_t_11:
  br label %w_e_8
if_e_12:
  br label %if_x_13
if_x_13:
  %r57 = load i64, ptr %r56
  %r58 = load ptr, ptr %r1
  %r59 = load i64, ptr %r11
  %r60 = call ptr @bs_fn_core_full_parser_bs_parse_stmt(ptr %r58, i64 %r59)
  store ptr %r60, ptr %r61
  %r62 = load ptr, ptr %r33
  %r63 = load ptr, ptr %r61
  %r64 = getelementptr inbounds i8, ptr %r63, i64 16
  %r65 = load ptr, ptr %r64
  call void @bs_inc_rc(ptr %r65)
  %r66 = ptrtoint ptr %r65 to i64
  %r67 = call ptr @bs_list_push(ptr %r62, i64 %r66)
  store ptr %r67, ptr %r33
  %r68 = load ptr, ptr %r61
  %r69 = getelementptr inbounds i8, ptr %r68, i64 24
  %r70 = load i64, ptr %r69
  %r71 = load i64, ptr %r11
  %r72 = icmp sle i64 %r70, %r71
  store i64 0, ptr %r73
  br i1 %r72, label %if_t_14, label %if_e_15
if_t_14:
  %r74 = load i64, ptr %r11
  %r75 = add i64 %r74, 1
  store i64 %r75, ptr %r11
  store i64 0, ptr %r73
  br label %if_x_16
if_e_15:
  %r76 = load ptr, ptr %r61
  %r77 = getelementptr inbounds i8, ptr %r76, i64 24
  %r78 = load i64, ptr %r77
  store i64 %r78, ptr %r11
  store i64 0, ptr %r73
  br label %if_x_16
if_x_16:
  %r79 = load i64, ptr %r73
  %r80 = load ptr, ptr %r61
  call void @bs_dec_rc(ptr %r80)
  br label %w_c_6
w_e_8:
  %r82 = load i64, ptr %r11
  %r83 = load i64, ptr %r7
  %r84 = icmp slt i64 %r82, %r83
  store i1 %r84, ptr %r81
  br i1 %r84, label %sc_rhs_17, label %sc_end_18
sc_rhs_17:
  %r85 = load ptr, ptr %r1
  %r86 = load i64, ptr %r11
  %r87 = getelementptr inbounds i8, ptr %r85, i64 24
  %r88 = load ptr, ptr %r87
  %r89 = getelementptr inbounds i64, ptr %r88, i64 %r86
  %r90 = load i64, ptr %r89
  %r91 = inttoptr i64 %r90 to ptr
  %r92 = getelementptr inbounds i8, ptr %r91, i64 24
  %r93 = load ptr, ptr %r92
  %r94 = call i8 @bs_str_eq(ptr %r93, ptr @.str_25)
  %r95 = icmp ne i8 %r94, 0
  store i1 %r95, ptr %r81
  br label %sc_end_18
sc_end_18:
  %r96 = load i1, ptr %r81
  store i64 0, ptr %r97
  br i1 %r96, label %if_t_19, label %if_e_20
if_t_19:
  %r98 = load i64, ptr %r11
  %r99 = add i64 %r98, 1
  store i64 %r99, ptr %r11
  store i64 0, ptr %r97
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r100 = load i64, ptr %r97
  %r101 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r102 = load ptr, ptr %r33
  call void @bs_inc_rc(ptr %r102)
  %r103 = getelementptr inbounds i8, ptr %r101, i64 16
  store ptr %r102, ptr %r103
  %r104 = load i64, ptr %r11
  %r105 = getelementptr inbounds i8, ptr %r101, i64 24
  store i64 %r104, ptr %r105
  %r106 = load ptr, ptr %r33
  %r107 = icmp ne ptr %r106, %r101
  br i1 %r107, label %arc_d_22, label %arc_s_23
arc_d_22:
  call void @bs_dec_rc(ptr %r106)
  br label %arc_s_23
arc_s_23:
  ret ptr %r101

}

define ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %arg_rel_path, ptr %arg_src) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  %r10 = alloca i64
  %r11 = alloca i1
  %r13 = alloca ptr
  %r15 = alloca ptr
  %r17 = alloca ptr
  %r19 = alloca ptr
  %r21 = alloca ptr
  %r23 = alloca ptr
  %r25 = alloca ptr
  %r27 = alloca ptr
  %r28 = alloca i64
  %r35 = alloca i1
  %r51 = alloca i64
  %r62 = alloca ptr
  %r63 = alloca i1
  %r64 = alloca i1
  %r86 = alloca i64
  %r89 = alloca i1
  %r115 = alloca ptr
  %r116 = alloca i1
  %r117 = alloca i1
  %r132 = alloca i64
  %r144 = alloca i64
  %r152 = alloca i64
  %r156 = alloca ptr
  %r158 = alloca ptr
  %r159 = alloca i1
  %r160 = alloca i1
  %r201 = alloca i64
  %r204 = alloca i1
  %r221 = alloca i1
  %r247 = alloca i64
  %r266 = alloca i64
  %r283 = alloca i64
  %r299 = alloca i1
  %r311 = alloca i64
  %r317 = alloca i64
  %r329 = alloca ptr
  %r330 = alloca i64
  %r370 = alloca i64
  %r373 = alloca i64
  %r388 = alloca i64
  %r403 = alloca i64
  %r408 = alloca i64
  %r416 = alloca i1
  %r424 = alloca i64
  %r425 = alloca i1
  %r444 = alloca i64
  %r459 = alloca i64
  %r473 = alloca i64
  %r478 = alloca i64
  %r488 = alloca ptr
  %r489 = alloca i1
  %r507 = alloca i1
  %r523 = alloca i64
  %r526 = alloca i1
  %r542 = alloca i64
  %r545 = alloca i1
  %r571 = alloca ptr
  %r572 = alloca i1
  %r582 = alloca i64
  %r591 = alloca i1
  %r607 = alloca i64
  %r612 = alloca i1
  %r635 = alloca i1
  %r651 = alloca i64
  %r653 = alloca i1
  %r665 = alloca i64
  %r671 = alloca i64
  %r683 = alloca ptr
  %r684 = alloca i1
  %r693 = alloca i64
  %r704 = alloca ptr
  %r710 = alloca ptr
  %r711 = alloca i1
  %r727 = alloca i64
  %r730 = alloca i1
  %r747 = alloca i1
  %r773 = alloca i64
  %r789 = alloca i1
  %r805 = alloca i64
  %r813 = alloca i1
  %r829 = alloca i64
  %r834 = alloca ptr
  %r841 = alloca i1
  %r857 = alloca i64
  %r868 = alloca ptr
  %r871 = alloca i1
  %r887 = alloca i64
  %r894 = alloca ptr
  %r910 = alloca i1
  %r926 = alloca i64
  %r932 = alloca i1
  %r948 = alloca i64
  %r967 = alloca i1
  %r976 = alloca i64
  %r987 = alloca ptr
  %r993 = alloca ptr
  %r994 = alloca i1
  %r1010 = alloca i64
  %r1013 = alloca i1
  %r1030 = alloca i1
  %r1056 = alloca i64
  %r1072 = alloca i1
  %r1088 = alloca i64
  %r1096 = alloca i1
  %r1112 = alloca i64
  %r1117 = alloca ptr
  %r1124 = alloca i1
  %r1140 = alloca i64
  %r1151 = alloca ptr
  %r1155 = alloca ptr
  %r1156 = alloca i1
  %r1172 = alloca i64
  %r1177 = alloca i1
  %r1197 = alloca ptr
  %r1209 = alloca i1
  %r1225 = alloca i64
  %r1232 = alloca i1
  %r1248 = alloca i64
  %r1264 = alloca i1
  %r1280 = alloca i64
  %r1286 = alloca i1
  %r1302 = alloca i64
  %r1322 = alloca i64
  %r1325 = alloca i1
  %r1329 = alloca i1
  %r1339 = alloca i1
  %r1363 = alloca i64
  %r1367 = alloca i1
  %r1383 = alloca i64
  %r1395 = alloca ptr
  %r1398 = alloca i1
  %r1414 = alloca i64
  %r1419 = alloca ptr
  %r1426 = alloca i1
  %r1442 = alloca i64
  %r1453 = alloca ptr
  %r1456 = alloca i1
  %r1472 = alloca i64
  %r1479 = alloca ptr
  %r1495 = alloca i1
  %r1511 = alloca i64
  %r1517 = alloca i1
  %r1533 = alloca i64
  %r1537 = alloca ptr
  %r1538 = alloca i1
  %r1554 = alloca i64
  %r1559 = alloca ptr
  %r1587 = alloca i1
  %r1591 = alloca i64
  %r1594 = alloca i1
  %r1598 = alloca i1
  %r1608 = alloca i1
  %r1632 = alloca i64
  %r1639 = alloca i64
  %r1651 = alloca i1
  %r1660 = alloca i64
  %r1671 = alloca ptr
  %r1676 = alloca i1
  %r1692 = alloca i64
  %r1697 = alloca ptr
  %r1704 = alloca i1
  %r1720 = alloca i64
  %r1722 = alloca i1
  %r1739 = alloca i64
  %r1750 = alloca ptr
  %r1755 = alloca i1
  %r1771 = alloca i64
  %r1776 = alloca ptr
  %r1783 = alloca i1
  %r1799 = alloca i64
  %r1810 = alloca ptr
  %r1813 = alloca ptr
  %r1814 = alloca i1
  %r1830 = alloca i64
  %r1835 = alloca ptr
  %r1857 = alloca i1
  %r1873 = alloca i64
  %r1878 = alloca i1
  %r1894 = alloca i64
  %r1898 = alloca ptr
  %r1899 = alloca i1
  %r1915 = alloca i64
  %r1920 = alloca ptr
  %r1942 = alloca i1
  %r1958 = alloca i64
  %r1973 = alloca i1
  %r1982 = alloca i64
  %r1993 = alloca ptr
  %r1998 = alloca ptr
  %r2000 = alloca ptr
  %r2001 = alloca i1
  %r2002 = alloca i1
  %r2023 = alloca i64
  %r2040 = alloca i1
  %r2056 = alloca i64
  %r2061 = alloca ptr
  %r2068 = alloca i1
  %r2084 = alloca i64
  %r2086 = alloca i1
  %r2098 = alloca i64
  %r2102 = alloca i1
  %r2103 = alloca i1
  %r2124 = alloca i64
  %r2135 = alloca ptr
  %r2140 = alloca i1
  %r2156 = alloca i64
  %r2161 = alloca ptr
  %r2168 = alloca i1
  %r2184 = alloca i64
  %r2195 = alloca ptr
  %r2199 = alloca ptr
  %r2200 = alloca i1
  %r2216 = alloca i64
  %r2221 = alloca ptr
  %r2243 = alloca i1
  %r2259 = alloca i64
  %r2265 = alloca i1
  %r2281 = alloca i64
  %r2285 = alloca ptr
  %r2289 = alloca i1
  %r2305 = alloca i64
  %r2310 = alloca ptr
  %r2322 = alloca ptr
  %r2348 = alloca i1
  %r2364 = alloca i64
  %r2379 = alloca i1
  %r2388 = alloca i64
  %r2399 = alloca ptr
  %r2405 = alloca ptr
  %r2406 = alloca i1
  %r2422 = alloca i64
  %r2425 = alloca i1
  %r2442 = alloca i1
  %r2468 = alloca i64
  %r2484 = alloca i1
  %r2500 = alloca i64
  %r2508 = alloca i1
  %r2524 = alloca i64
  %r2529 = alloca ptr
  %r2536 = alloca i1
  %r2552 = alloca i64
  %r2563 = alloca ptr
  %r2566 = alloca i1
  %r2582 = alloca i64
  %r2589 = alloca ptr
  %r2605 = alloca i1
  %r2621 = alloca i64
  %r2627 = alloca i1
  %r2643 = alloca i64
  %r2647 = alloca ptr
  %r2651 = alloca i1
  %r2667 = alloca i64
  %r2672 = alloca ptr
  %r2684 = alloca ptr
  %r2687 = alloca i1
  store ptr %arg_rel_path, ptr %r1
  store ptr %arg_src, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = call ptr @bs_fn_core_lexer_bs_tokenize(ptr %r3)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 12
  %r8 = load i32, ptr %r7
  %r9 = zext i32 %r8 to i64
  store i64 %r9, ptr %r10
  store i1 true, ptr %r11
  %r12 = call ptr @bs_list_alloc(i64 0)
  store ptr %r12, ptr %r13
  %r14 = call ptr @bs_list_alloc(i64 0)
  store ptr %r14, ptr %r15
  %r16 = call ptr @bs_list_alloc(i64 0)
  store ptr %r16, ptr %r17
  %r18 = call ptr @bs_list_alloc(i64 0)
  store ptr %r18, ptr %r19
  %r20 = call ptr @bs_list_alloc(i64 0)
  store ptr %r20, ptr %r21
  %r22 = call ptr @bs_list_alloc(i64 0)
  store ptr %r22, ptr %r23
  %r24 = call ptr @bs_list_alloc(i64 0)
  store ptr %r24, ptr %r25
  %r26 = call ptr @bs_list_alloc(i64 0)
  store ptr %r26, ptr %r27
  store i64 0, ptr %r28
  br label %w_c_1
w_c_1:
  %r29 = load i64, ptr %r28
  %r30 = load i64, ptr %r10
  %r31 = icmp slt i64 %r29, %r30
  br i1 %r31, label %w_b_2, label %w_e_3
w_b_2:
  %r32 = load ptr, ptr %r5
  %r33 = load i64, ptr %r28
  %r34 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r32, i64 %r33)
  store i64 %r34, ptr %r28
  %r36 = load i64, ptr %r28
  %r37 = load i64, ptr %r10
  %r38 = icmp sge i64 %r36, %r37
  store i1 %r38, ptr %r35
  br i1 %r38, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r39 = load ptr, ptr %r5
  %r40 = load i64, ptr %r28
  %r41 = getelementptr inbounds i8, ptr %r39, i64 24
  %r42 = load ptr, ptr %r41
  %r43 = getelementptr inbounds i64, ptr %r42, i64 %r40
  %r44 = load i64, ptr %r43
  %r45 = inttoptr i64 %r44 to ptr
  %r46 = getelementptr inbounds i8, ptr %r45, i64 24
  %r47 = load ptr, ptr %r46
  %r48 = call i8 @bs_str_eq(ptr %r47, ptr @.str_3)
  %r49 = icmp ne i8 %r48, 0
  store i1 %r49, ptr %r35
  br label %sc_end_5
sc_end_5:
  %r50 = load i1, ptr %r35
  store i64 0, ptr %r51
  br i1 %r50, label %if_t_6, label %if_e_7
if_t_6:
  br label %w_e_3
if_e_7:
  br label %if_x_8
if_x_8:
  %r52 = load i64, ptr %r51
  %r53 = load ptr, ptr %r5
  %r54 = load i64, ptr %r28
  %r55 = getelementptr inbounds i8, ptr %r53, i64 24
  %r56 = load ptr, ptr %r55
  %r57 = getelementptr inbounds i64, ptr %r56, i64 %r54
  %r58 = load i64, ptr %r57
  %r59 = inttoptr i64 %r58 to ptr
  %r60 = getelementptr inbounds i8, ptr %r59, i64 24
  %r61 = load ptr, ptr %r60
  store ptr %r61, ptr %r62
  call void @bs_inc_rc(ptr %r61)
  %r65 = load ptr, ptr %r62
  %r66 = call i8 @bs_str_eq(ptr %r65, ptr @.str_59)
  %r67 = icmp ne i8 %r66, 0
  store i1 %r67, ptr %r64
  br i1 %r67, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r68 = load i64, ptr %r28
  %r69 = add i64 %r68, 1
  %r70 = load i64, ptr %r10
  %r71 = icmp slt i64 %r69, %r70
  store i1 %r71, ptr %r64
  br label %sc_end_10
sc_end_10:
  %r72 = load i1, ptr %r64
  store i1 %r72, ptr %r63
  br i1 %r72, label %sc_rhs_11, label %sc_end_12
sc_rhs_11:
  %r73 = load ptr, ptr %r5
  %r74 = load i64, ptr %r28
  %r75 = add i64 %r74, 1
  %r76 = getelementptr inbounds i8, ptr %r73, i64 24
  %r77 = load ptr, ptr %r76
  %r78 = getelementptr inbounds i64, ptr %r77, i64 %r75
  %r79 = load i64, ptr %r78
  %r80 = inttoptr i64 %r79 to ptr
  %r81 = getelementptr inbounds i8, ptr %r80, i64 24
  %r82 = load ptr, ptr %r81
  %r83 = call i8 @bs_str_eq(ptr %r82, ptr @.str_60)
  %r84 = icmp ne i8 %r83, 0
  store i1 %r84, ptr %r63
  br label %sc_end_12
sc_end_12:
  %r85 = load i1, ptr %r63
  store i64 0, ptr %r86
  br i1 %r85, label %if_t_13, label %if_e_14
if_t_13:
  store i1 false, ptr %r11
  %r87 = load i64, ptr %r28
  %r88 = add i64 %r87, 2
  store i64 %r88, ptr %r28
  br label %w_c_16
w_c_16:
  %r90 = load i64, ptr %r28
  %r91 = load i64, ptr %r10
  %r92 = icmp slt i64 %r90, %r91
  store i1 %r92, ptr %r89
  br i1 %r92, label %sc_rhs_19, label %sc_end_20
sc_rhs_19:
  %r93 = load ptr, ptr %r5
  %r94 = load i64, ptr %r28
  %r95 = getelementptr inbounds i8, ptr %r93, i64 24
  %r96 = load ptr, ptr %r95
  %r97 = getelementptr inbounds i64, ptr %r96, i64 %r94
  %r98 = load i64, ptr %r97
  %r99 = inttoptr i64 %r98 to ptr
  %r100 = getelementptr inbounds i8, ptr %r99, i64 24
  %r101 = load ptr, ptr %r100
  %r102 = call i8 @bs_str_eq(ptr %r101, ptr @.str_25)
  %r103 = icmp ne i8 %r102, 0
  %r104 = xor i1 %r103, true
  store i1 %r104, ptr %r89
  br label %sc_end_20
sc_end_20:
  %r105 = load i1, ptr %r89
  br i1 %r105, label %w_b_17, label %w_e_18
w_b_17:
  %r106 = load ptr, ptr %r5
  %r107 = load i64, ptr %r28
  %r108 = getelementptr inbounds i8, ptr %r106, i64 24
  %r109 = load ptr, ptr %r108
  %r110 = getelementptr inbounds i64, ptr %r109, i64 %r107
  %r111 = load i64, ptr %r110
  %r112 = inttoptr i64 %r111 to ptr
  %r113 = getelementptr inbounds i8, ptr %r112, i64 24
  %r114 = load ptr, ptr %r113
  store ptr %r114, ptr %r115
  call void @bs_inc_rc(ptr %r114)
  %r118 = load ptr, ptr %r115
  %r119 = call i8 @bs_str_eq(ptr %r118, ptr @.str_17)
  %r120 = icmp ne i8 %r119, 0
  %r121 = xor i1 %r120, true
  store i1 %r121, ptr %r117
  br i1 %r121, label %sc_rhs_21, label %sc_end_22
sc_rhs_21:
  %r122 = load ptr, ptr %r115
  %r123 = call i8 @bs_str_eq(ptr %r122, ptr @.str_19)
  %r124 = icmp ne i8 %r123, 0
  %r125 = xor i1 %r124, true
  store i1 %r125, ptr %r117
  br label %sc_end_22
sc_end_22:
  %r126 = load i1, ptr %r117
  store i1 %r126, ptr %r116
  br i1 %r126, label %sc_rhs_23, label %sc_end_24
sc_rhs_23:
  %r127 = load ptr, ptr %r115
  %r128 = call i8 @bs_str_eq(ptr %r127, ptr @.str_1)
  %r129 = icmp ne i8 %r128, 0
  %r130 = xor i1 %r129, true
  store i1 %r130, ptr %r116
  br label %sc_end_24
sc_end_24:
  %r131 = load i1, ptr %r116
  store i64 0, ptr %r132
  br i1 %r131, label %if_t_25, label %if_e_26
if_t_25:
  %r133 = load ptr, ptr %r13
  %r134 = load ptr, ptr %r115
  call void @bs_inc_rc(ptr %r134)
  %r135 = ptrtoint ptr %r134 to i64
  %r136 = call ptr @bs_list_push(ptr %r133, i64 %r135)
  store ptr %r136, ptr %r13
  store i64 0, ptr %r132
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r137 = load i64, ptr %r132
  %r138 = load i64, ptr %r28
  %r139 = add i64 %r138, 1
  store i64 %r139, ptr %r28
  %r140 = load ptr, ptr %r115
  call void @bs_dec_rc(ptr %r140)
  br label %w_c_16
w_e_18:
  %r141 = load i64, ptr %r28
  %r142 = load i64, ptr %r10
  %r143 = icmp slt i64 %r141, %r142
  store i64 0, ptr %r144
  br i1 %r143, label %if_t_28, label %if_e_29
if_t_28:
  %r145 = load i64, ptr %r28
  %r146 = add i64 %r145, 1
  store i64 %r146, ptr %r28
  store i64 0, ptr %r144
  br label %if_x_30
if_e_29:
  br label %if_x_30
if_x_30:
  %r147 = load i64, ptr %r144
  br label %w_c_1
if_e_14:
  br label %if_x_15
if_x_15:
  %r148 = load i64, ptr %r86
  %r149 = load ptr, ptr %r62
  %r150 = call i8 @bs_str_eq(ptr %r149, ptr @.str_61)
  %r151 = icmp ne i8 %r150, 0
  store i64 0, ptr %r152
  br i1 %r151, label %if_t_31, label %if_e_32
if_t_31:
  %r153 = load i64, ptr %r28
  %r154 = add i64 %r153, 1
  store i64 %r154, ptr %r28
  %r155 = call ptr @bs_list_alloc(i64 0)
  store ptr %r155, ptr %r156
  %r157 = call ptr @bs_list_alloc(i64 0)
  store ptr %r157, ptr %r158
  br label %w_c_34
w_c_34:
  %r161 = load i64, ptr %r28
  %r162 = load i64, ptr %r10
  %r163 = icmp slt i64 %r161, %r162
  store i1 %r163, ptr %r160
  br i1 %r163, label %sc_rhs_37, label %sc_end_38
sc_rhs_37:
  %r164 = load ptr, ptr %r5
  %r165 = load i64, ptr %r28
  %r166 = getelementptr inbounds i8, ptr %r164, i64 24
  %r167 = load ptr, ptr %r166
  %r168 = getelementptr inbounds i64, ptr %r167, i64 %r165
  %r169 = load i64, ptr %r168
  %r170 = inttoptr i64 %r169 to ptr
  %r171 = getelementptr inbounds i8, ptr %r170, i64 24
  %r172 = load ptr, ptr %r171
  %r173 = call i8 @bs_str_eq(ptr %r172, ptr @.str_1)
  %r174 = icmp ne i8 %r173, 0
  %r175 = xor i1 %r174, true
  store i1 %r175, ptr %r160
  br label %sc_end_38
sc_end_38:
  %r176 = load i1, ptr %r160
  store i1 %r176, ptr %r159
  br i1 %r176, label %sc_rhs_39, label %sc_end_40
sc_rhs_39:
  %r177 = load ptr, ptr %r5
  %r178 = load i64, ptr %r28
  %r179 = getelementptr inbounds i8, ptr %r177, i64 24
  %r180 = load ptr, ptr %r179
  %r181 = getelementptr inbounds i64, ptr %r180, i64 %r178
  %r182 = load i64, ptr %r181
  %r183 = inttoptr i64 %r182 to ptr
  %r184 = getelementptr inbounds i8, ptr %r183, i64 24
  %r185 = load ptr, ptr %r184
  %r186 = call i8 @bs_str_eq(ptr %r185, ptr @.str_3)
  %r187 = icmp ne i8 %r186, 0
  %r188 = xor i1 %r187, true
  store i1 %r188, ptr %r159
  br label %sc_end_40
sc_end_40:
  %r189 = load i1, ptr %r159
  br i1 %r189, label %w_b_35, label %w_e_36
w_b_35:
  %r190 = load ptr, ptr %r5
  %r191 = load i64, ptr %r28
  %r192 = getelementptr inbounds i8, ptr %r190, i64 24
  %r193 = load ptr, ptr %r192
  %r194 = getelementptr inbounds i64, ptr %r193, i64 %r191
  %r195 = load i64, ptr %r194
  %r196 = inttoptr i64 %r195 to ptr
  %r197 = getelementptr inbounds i8, ptr %r196, i64 24
  %r198 = load ptr, ptr %r197
  %r199 = call i8 @bs_str_eq(ptr %r198, ptr @.str_17)
  %r200 = icmp ne i8 %r199, 0
  store i64 0, ptr %r201
  br i1 %r200, label %if_t_41, label %if_e_42
if_t_41:
  %r202 = load i64, ptr %r28
  %r203 = add i64 %r202, 1
  store i64 %r203, ptr %r28
  br label %w_c_44
w_c_44:
  %r205 = load i64, ptr %r28
  %r206 = load i64, ptr %r10
  %r207 = icmp slt i64 %r205, %r206
  store i1 %r207, ptr %r204
  br i1 %r207, label %sc_rhs_47, label %sc_end_48
sc_rhs_47:
  %r208 = load ptr, ptr %r5
  %r209 = load i64, ptr %r28
  %r210 = getelementptr inbounds i8, ptr %r208, i64 24
  %r211 = load ptr, ptr %r210
  %r212 = getelementptr inbounds i64, ptr %r211, i64 %r209
  %r213 = load i64, ptr %r212
  %r214 = inttoptr i64 %r213 to ptr
  %r215 = getelementptr inbounds i8, ptr %r214, i64 24
  %r216 = load ptr, ptr %r215
  %r217 = call i8 @bs_str_eq(ptr %r216, ptr @.str_25)
  %r218 = icmp ne i8 %r217, 0
  %r219 = xor i1 %r218, true
  store i1 %r219, ptr %r204
  br label %sc_end_48
sc_end_48:
  %r220 = load i1, ptr %r204
  br i1 %r220, label %w_b_45, label %w_e_46
w_b_45:
  %r222 = load ptr, ptr %r5
  %r223 = load i64, ptr %r28
  %r224 = getelementptr inbounds i8, ptr %r222, i64 24
  %r225 = load ptr, ptr %r224
  %r226 = getelementptr inbounds i64, ptr %r225, i64 %r223
  %r227 = load i64, ptr %r226
  %r228 = inttoptr i64 %r227 to ptr
  %r229 = getelementptr inbounds i8, ptr %r228, i64 24
  %r230 = load ptr, ptr %r229
  %r231 = call i8 @bs_str_eq(ptr %r230, ptr @.str_19)
  %r232 = icmp ne i8 %r231, 0
  %r233 = xor i1 %r232, true
  store i1 %r233, ptr %r221
  br i1 %r233, label %sc_rhs_49, label %sc_end_50
sc_rhs_49:
  %r234 = load ptr, ptr %r5
  %r235 = load i64, ptr %r28
  %r236 = getelementptr inbounds i8, ptr %r234, i64 24
  %r237 = load ptr, ptr %r236
  %r238 = getelementptr inbounds i64, ptr %r237, i64 %r235
  %r239 = load i64, ptr %r238
  %r240 = inttoptr i64 %r239 to ptr
  %r241 = getelementptr inbounds i8, ptr %r240, i64 24
  %r242 = load ptr, ptr %r241
  %r243 = call i8 @bs_str_eq(ptr %r242, ptr @.str_1)
  %r244 = icmp ne i8 %r243, 0
  %r245 = xor i1 %r244, true
  store i1 %r245, ptr %r221
  br label %sc_end_50
sc_end_50:
  %r246 = load i1, ptr %r221
  store i64 0, ptr %r247
  br i1 %r246, label %if_t_51, label %if_e_52
if_t_51:
  %r248 = load ptr, ptr %r158
  %r249 = load ptr, ptr %r5
  %r250 = load i64, ptr %r28
  %r251 = getelementptr inbounds i8, ptr %r249, i64 24
  %r252 = load ptr, ptr %r251
  %r253 = getelementptr inbounds i64, ptr %r252, i64 %r250
  %r254 = load i64, ptr %r253
  %r255 = inttoptr i64 %r254 to ptr
  %r256 = getelementptr inbounds i8, ptr %r255, i64 24
  %r257 = load ptr, ptr %r256
  call void @bs_inc_rc(ptr %r257)
  %r258 = ptrtoint ptr %r257 to i64
  %r259 = call ptr @bs_list_push(ptr %r248, i64 %r258)
  store ptr %r259, ptr %r158
  store i64 0, ptr %r247
  br label %if_x_53
if_e_52:
  br label %if_x_53
if_x_53:
  %r260 = load i64, ptr %r247
  %r261 = load i64, ptr %r28
  %r262 = add i64 %r261, 1
  store i64 %r262, ptr %r28
  br label %w_c_44
w_e_46:
  %r263 = load i64, ptr %r28
  %r264 = load i64, ptr %r10
  %r265 = icmp slt i64 %r263, %r264
  store i64 0, ptr %r266
  br i1 %r265, label %if_t_54, label %if_e_55
if_t_54:
  %r267 = load i64, ptr %r28
  %r268 = add i64 %r267, 1
  store i64 %r268, ptr %r28
  store i64 0, ptr %r266
  br label %if_x_56
if_e_55:
  br label %if_x_56
if_x_56:
  %r269 = load i64, ptr %r266
  br label %w_e_36
if_e_42:
  br label %if_x_43
if_x_43:
  %r270 = load i64, ptr %r201
  %r271 = load ptr, ptr %r5
  %r272 = load i64, ptr %r28
  %r273 = getelementptr inbounds i8, ptr %r271, i64 24
  %r274 = load ptr, ptr %r273
  %r275 = getelementptr inbounds i64, ptr %r274, i64 %r272
  %r276 = load i64, ptr %r275
  %r277 = inttoptr i64 %r276 to ptr
  %r278 = getelementptr inbounds i8, ptr %r277, i64 24
  %r279 = load ptr, ptr %r278
  %r280 = call i8 @bs_str_eq(ptr %r279, ptr @.str_31)
  %r281 = icmp ne i8 %r280, 0
  %r282 = xor i1 %r281, true
  store i64 0, ptr %r283
  br i1 %r282, label %if_t_57, label %if_e_58
if_t_57:
  %r284 = load ptr, ptr %r156
  %r285 = load ptr, ptr %r5
  %r286 = load i64, ptr %r28
  %r287 = getelementptr inbounds i8, ptr %r285, i64 24
  %r288 = load ptr, ptr %r287
  %r289 = getelementptr inbounds i64, ptr %r288, i64 %r286
  %r290 = load i64, ptr %r289
  %r291 = inttoptr i64 %r290 to ptr
  %r292 = getelementptr inbounds i8, ptr %r291, i64 24
  %r293 = load ptr, ptr %r292
  call void @bs_inc_rc(ptr %r293)
  %r294 = ptrtoint ptr %r293 to i64
  %r295 = call ptr @bs_list_push(ptr %r284, i64 %r294)
  store ptr %r295, ptr %r156
  store i64 0, ptr %r283
  br label %if_x_59
if_e_58:
  br label %if_x_59
if_x_59:
  %r296 = load i64, ptr %r283
  %r297 = load i64, ptr %r28
  %r298 = add i64 %r297, 1
  store i64 %r298, ptr %r28
  br label %w_c_34
w_e_36:
  %r300 = load ptr, ptr %r158
  %r301 = getelementptr inbounds i8, ptr %r300, i64 12
  %r302 = load i32, ptr %r301
  %r303 = zext i32 %r302 to i64
  %r304 = icmp eq i64 %r303, 0
  store i1 %r304, ptr %r299
  br i1 %r304, label %sc_rhs_60, label %sc_end_61
sc_rhs_60:
  %r305 = load ptr, ptr %r156
  %r306 = getelementptr inbounds i8, ptr %r305, i64 12
  %r307 = load i32, ptr %r306
  %r308 = zext i32 %r307 to i64
  %r309 = icmp sge i64 %r308, 2
  store i1 %r309, ptr %r299
  br label %sc_end_61
sc_end_61:
  %r310 = load i1, ptr %r299
  store i64 0, ptr %r311
  br i1 %r310, label %if_t_62, label %if_e_63
if_t_62:
  %r312 = load ptr, ptr %r156
  %r313 = getelementptr inbounds i8, ptr %r312, i64 12
  %r314 = load i32, ptr %r313
  %r315 = zext i32 %r314 to i64
  %r316 = sub i64 %r315, 1
  store i64 %r316, ptr %r317
  %r318 = load ptr, ptr %r158
  %r319 = load ptr, ptr %r156
  %r320 = load i64, ptr %r317
  %r321 = getelementptr inbounds i8, ptr %r319, i64 24
  %r322 = load ptr, ptr %r321
  %r323 = getelementptr inbounds i64, ptr %r322, i64 %r320
  %r324 = load i64, ptr %r323
  %r325 = inttoptr i64 %r324 to ptr
  call void @bs_inc_rc(ptr %r325)
  %r326 = ptrtoint ptr %r325 to i64
  %r327 = call ptr @bs_list_push(ptr %r318, i64 %r326)
  store ptr %r327, ptr %r158
  %r328 = call ptr @bs_list_alloc(i64 0)
  store ptr %r328, ptr %r329
  store i64 0, ptr %r330
  br label %w_c_65
w_c_65:
  %r331 = load i64, ptr %r330
  %r332 = load i64, ptr %r317
  %r333 = icmp slt i64 %r331, %r332
  br i1 %r333, label %w_b_66, label %w_e_67
w_b_66:
  %r334 = load ptr, ptr %r329
  %r335 = load ptr, ptr %r156
  %r336 = load i64, ptr %r330
  %r337 = getelementptr inbounds i8, ptr %r335, i64 24
  %r338 = load ptr, ptr %r337
  %r339 = getelementptr inbounds i64, ptr %r338, i64 %r336
  %r340 = load i64, ptr %r339
  %r341 = inttoptr i64 %r340 to ptr
  call void @bs_inc_rc(ptr %r341)
  %r342 = ptrtoint ptr %r341 to i64
  %r343 = call ptr @bs_list_push(ptr %r334, i64 %r342)
  store ptr %r343, ptr %r329
  %r344 = load i64, ptr %r330
  %r345 = add i64 %r344, 1
  store i64 %r345, ptr %r330
  br label %w_c_65
w_e_67:
  %r346 = load ptr, ptr %r15
  %r347 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r348 = load ptr, ptr %r329
  %r349 = call ptr @bs_list_join(ptr %r348, ptr @.str_31)
  call void @bs_inc_rc(ptr %r349)
  %r350 = getelementptr inbounds i8, ptr %r347, i64 16
  store ptr %r349, ptr %r350
  %r351 = load ptr, ptr %r158
  call void @bs_inc_rc(ptr %r351)
  %r352 = getelementptr inbounds i8, ptr %r347, i64 24
  store ptr %r351, ptr %r352
  call void @bs_inc_rc(ptr %r347)
  %r353 = ptrtoint ptr %r347 to i64
  %r354 = call ptr @bs_list_push(ptr %r346, i64 %r353)
  store ptr %r354, ptr %r15
  %r355 = load ptr, ptr %r329
  call void @bs_dec_rc(ptr %r355)
  store i64 0, ptr %r311
  br label %if_x_64
if_e_63:
  %r356 = load ptr, ptr %r15
  %r357 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r358 = load ptr, ptr %r156
  %r359 = call ptr @bs_list_join(ptr %r358, ptr @.str_31)
  call void @bs_inc_rc(ptr %r359)
  %r360 = getelementptr inbounds i8, ptr %r357, i64 16
  store ptr %r359, ptr %r360
  %r361 = load ptr, ptr %r158
  call void @bs_inc_rc(ptr %r361)
  %r362 = getelementptr inbounds i8, ptr %r357, i64 24
  store ptr %r361, ptr %r362
  call void @bs_inc_rc(ptr %r357)
  %r363 = ptrtoint ptr %r357 to i64
  %r364 = call ptr @bs_list_push(ptr %r356, i64 %r363)
  store ptr %r364, ptr %r15
  store i64 0, ptr %r311
  br label %if_x_64
if_x_64:
  %r365 = load i64, ptr %r311
  br label %w_c_1
if_e_32:
  br label %if_x_33
if_x_33:
  %r366 = load i64, ptr %r152
  %r367 = load ptr, ptr %r62
  %r368 = call i8 @bs_str_eq(ptr %r367, ptr @.str_62)
  %r369 = icmp ne i8 %r368, 0
  store i64 0, ptr %r370
  br i1 %r369, label %if_t_68, label %if_e_69
if_t_68:
  %r371 = load i64, ptr %r28
  %r372 = add i64 %r371, 1
  store i64 %r372, ptr %r28
  store i64 0, ptr %r373
  br label %w_c_71
w_c_71:
  %r374 = load i64, ptr %r28
  %r375 = load i64, ptr %r10
  %r376 = icmp slt i64 %r374, %r375
  br i1 %r376, label %w_b_72, label %w_e_73
w_b_72:
  %r377 = load ptr, ptr %r5
  %r378 = load i64, ptr %r28
  %r379 = getelementptr inbounds i8, ptr %r377, i64 24
  %r380 = load ptr, ptr %r379
  %r381 = getelementptr inbounds i64, ptr %r380, i64 %r378
  %r382 = load i64, ptr %r381
  %r383 = inttoptr i64 %r382 to ptr
  %r384 = getelementptr inbounds i8, ptr %r383, i64 24
  %r385 = load ptr, ptr %r384
  %r386 = call i8 @bs_str_eq(ptr %r385, ptr @.str_17)
  %r387 = icmp ne i8 %r386, 0
  store i64 0, ptr %r388
  br i1 %r387, label %if_t_74, label %if_e_75
if_t_74:
  %r389 = load i64, ptr %r373
  %r390 = add i64 %r389, 1
  store i64 %r390, ptr %r373
  store i64 0, ptr %r388
  br label %if_x_76
if_e_75:
  br label %if_x_76
if_x_76:
  %r391 = load i64, ptr %r388
  %r392 = load ptr, ptr %r5
  %r393 = load i64, ptr %r28
  %r394 = getelementptr inbounds i8, ptr %r392, i64 24
  %r395 = load ptr, ptr %r394
  %r396 = getelementptr inbounds i64, ptr %r395, i64 %r393
  %r397 = load i64, ptr %r396
  %r398 = inttoptr i64 %r397 to ptr
  %r399 = getelementptr inbounds i8, ptr %r398, i64 24
  %r400 = load ptr, ptr %r399
  %r401 = call i8 @bs_str_eq(ptr %r400, ptr @.str_25)
  %r402 = icmp ne i8 %r401, 0
  store i64 0, ptr %r403
  br i1 %r402, label %if_t_77, label %if_e_78
if_t_77:
  %r404 = load i64, ptr %r373
  %r405 = sub i64 %r404, 1
  store i64 %r405, ptr %r373
  %r406 = load i64, ptr %r373
  %r407 = icmp sle i64 %r406, 0
  store i64 0, ptr %r408
  br i1 %r407, label %if_t_80, label %if_e_81
if_t_80:
  %r409 = load i64, ptr %r28
  %r410 = add i64 %r409, 1
  store i64 %r410, ptr %r28
  br label %w_e_73
if_e_81:
  br label %if_x_82
if_x_82:
  %r411 = load i64, ptr %r408
  store i64 %r411, ptr %r403
  br label %if_x_79
if_e_78:
  br label %if_x_79
if_x_79:
  %r412 = load i64, ptr %r403
  %r413 = load i64, ptr %r28
  %r414 = add i64 %r413, 1
  store i64 %r414, ptr %r28
  br label %w_c_71
w_e_73:
  br label %w_c_1
if_e_69:
  br label %if_x_70
if_x_70:
  %r415 = load i64, ptr %r370
  %r417 = load ptr, ptr %r62
  %r418 = call i8 @bs_str_eq(ptr %r417, ptr @.str_62)
  %r419 = icmp ne i8 %r418, 0
  store i1 %r419, ptr %r416
  br i1 %r419, label %sc_end_84, label %sc_rhs_83
sc_rhs_83:
  %r420 = load ptr, ptr %r62
  %r421 = call i8 @bs_str_eq(ptr %r420, ptr @.str_63)
  %r422 = icmp ne i8 %r421, 0
  store i1 %r422, ptr %r416
  br label %sc_end_84
sc_end_84:
  %r423 = load i1, ptr %r416
  store i64 0, ptr %r424
  br i1 %r423, label %if_t_85, label %if_e_86
if_t_85:
  br label %w_c_88
w_c_88:
  %r426 = load i64, ptr %r28
  %r427 = load i64, ptr %r10
  %r428 = icmp slt i64 %r426, %r427
  store i1 %r428, ptr %r425
  br i1 %r428, label %sc_rhs_91, label %sc_end_92
sc_rhs_91:
  %r429 = load ptr, ptr %r5
  %r430 = load i64, ptr %r28
  %r431 = getelementptr inbounds i8, ptr %r429, i64 24
  %r432 = load ptr, ptr %r431
  %r433 = getelementptr inbounds i64, ptr %r432, i64 %r430
  %r434 = load i64, ptr %r433
  %r435 = inttoptr i64 %r434 to ptr
  %r436 = getelementptr inbounds i8, ptr %r435, i64 24
  %r437 = load ptr, ptr %r436
  %r438 = call i8 @bs_str_eq(ptr %r437, ptr @.str_17)
  %r439 = icmp ne i8 %r438, 0
  %r440 = xor i1 %r439, true
  store i1 %r440, ptr %r425
  br label %sc_end_92
sc_end_92:
  %r441 = load i1, ptr %r425
  br i1 %r441, label %w_b_89, label %w_e_90
w_b_89:
  %r442 = load i64, ptr %r28
  %r443 = add i64 %r442, 1
  store i64 %r443, ptr %r28
  br label %w_c_88
w_e_90:
  store i64 0, ptr %r444
  br label %w_c_93
w_c_93:
  %r445 = load i64, ptr %r28
  %r446 = load i64, ptr %r10
  %r447 = icmp slt i64 %r445, %r446
  br i1 %r447, label %w_b_94, label %w_e_95
w_b_94:
  %r448 = load ptr, ptr %r5
  %r449 = load i64, ptr %r28
  %r450 = getelementptr inbounds i8, ptr %r448, i64 24
  %r451 = load ptr, ptr %r450
  %r452 = getelementptr inbounds i64, ptr %r451, i64 %r449
  %r453 = load i64, ptr %r452
  %r454 = inttoptr i64 %r453 to ptr
  %r455 = getelementptr inbounds i8, ptr %r454, i64 24
  %r456 = load ptr, ptr %r455
  %r457 = call i8 @bs_str_eq(ptr %r456, ptr @.str_17)
  %r458 = icmp ne i8 %r457, 0
  store i64 0, ptr %r459
  br i1 %r458, label %if_t_96, label %if_e_97
if_t_96:
  %r460 = load i64, ptr %r444
  %r461 = add i64 %r460, 1
  store i64 %r461, ptr %r444
  store i64 0, ptr %r459
  br label %if_x_98
if_e_97:
  %r462 = load ptr, ptr %r5
  %r463 = load i64, ptr %r28
  %r464 = getelementptr inbounds i8, ptr %r462, i64 24
  %r465 = load ptr, ptr %r464
  %r466 = getelementptr inbounds i64, ptr %r465, i64 %r463
  %r467 = load i64, ptr %r466
  %r468 = inttoptr i64 %r467 to ptr
  %r469 = getelementptr inbounds i8, ptr %r468, i64 24
  %r470 = load ptr, ptr %r469
  %r471 = call i8 @bs_str_eq(ptr %r470, ptr @.str_25)
  %r472 = icmp ne i8 %r471, 0
  store i64 0, ptr %r473
  br i1 %r472, label %if_t_99, label %if_e_100
if_t_99:
  %r474 = load i64, ptr %r444
  %r475 = sub i64 %r474, 1
  store i64 %r475, ptr %r444
  %r476 = load i64, ptr %r444
  %r477 = icmp sle i64 %r476, 0
  store i64 0, ptr %r478
  br i1 %r477, label %if_t_102, label %if_e_103
if_t_102:
  %r479 = load i64, ptr %r28
  %r480 = add i64 %r479, 1
  store i64 %r480, ptr %r28
  br label %w_e_95
if_e_103:
  br label %if_x_104
if_x_104:
  %r481 = load i64, ptr %r478
  store i64 %r481, ptr %r473
  br label %if_x_101
if_e_100:
  br label %if_x_101
if_x_101:
  %r482 = load i64, ptr %r473
  store i64 %r482, ptr %r459
  br label %if_x_98
if_x_98:
  %r483 = load i64, ptr %r459
  %r484 = load i64, ptr %r28
  %r485 = add i64 %r484, 1
  store i64 %r485, ptr %r28
  br label %w_c_93
w_e_95:
  br label %w_c_1
if_e_86:
  br label %if_x_87
if_x_87:
  %r486 = load i64, ptr %r424
  %r487 = call ptr @bs_list_alloc(i64 0)
  store ptr %r487, ptr %r488
  br label %w_c_105
w_c_105:
  %r490 = load i64, ptr %r28
  %r491 = load i64, ptr %r10
  %r492 = icmp slt i64 %r490, %r491
  store i1 %r492, ptr %r489
  br i1 %r492, label %sc_rhs_108, label %sc_end_109
sc_rhs_108:
  %r493 = load ptr, ptr %r5
  %r494 = load i64, ptr %r28
  %r495 = getelementptr inbounds i8, ptr %r493, i64 24
  %r496 = load ptr, ptr %r495
  %r497 = getelementptr inbounds i64, ptr %r496, i64 %r494
  %r498 = load i64, ptr %r497
  %r499 = inttoptr i64 %r498 to ptr
  %r500 = getelementptr inbounds i8, ptr %r499, i64 24
  %r501 = load ptr, ptr %r500
  %r502 = call i8 @bs_str_eq(ptr %r501, ptr @.str_64)
  %r503 = icmp ne i8 %r502, 0
  store i1 %r503, ptr %r489
  br label %sc_end_109
sc_end_109:
  %r504 = load i1, ptr %r489
  br i1 %r504, label %w_b_106, label %w_e_107
w_b_106:
  %r505 = load i64, ptr %r28
  %r506 = add i64 %r505, 1
  store i64 %r506, ptr %r28
  %r508 = load i64, ptr %r28
  %r509 = load i64, ptr %r10
  %r510 = icmp slt i64 %r508, %r509
  store i1 %r510, ptr %r507
  br i1 %r510, label %sc_rhs_110, label %sc_end_111
sc_rhs_110:
  %r511 = load ptr, ptr %r5
  %r512 = load i64, ptr %r28
  %r513 = getelementptr inbounds i8, ptr %r511, i64 24
  %r514 = load ptr, ptr %r513
  %r515 = getelementptr inbounds i64, ptr %r514, i64 %r512
  %r516 = load i64, ptr %r515
  %r517 = inttoptr i64 %r516 to ptr
  %r518 = getelementptr inbounds i8, ptr %r517, i64 24
  %r519 = load ptr, ptr %r518
  %r520 = call i8 @bs_str_eq(ptr %r519, ptr @.str_65)
  %r521 = icmp ne i8 %r520, 0
  store i1 %r521, ptr %r507
  br label %sc_end_111
sc_end_111:
  %r522 = load i1, ptr %r507
  store i64 0, ptr %r523
  br i1 %r522, label %if_t_112, label %if_e_113
if_t_112:
  %r524 = load i64, ptr %r28
  %r525 = add i64 %r524, 1
  store i64 %r525, ptr %r28
  %r527 = load i64, ptr %r28
  %r528 = load i64, ptr %r10
  %r529 = icmp slt i64 %r527, %r528
  store i1 %r529, ptr %r526
  br i1 %r529, label %sc_rhs_115, label %sc_end_116
sc_rhs_115:
  %r530 = load ptr, ptr %r5
  %r531 = load i64, ptr %r28
  %r532 = getelementptr inbounds i8, ptr %r530, i64 24
  %r533 = load ptr, ptr %r532
  %r534 = getelementptr inbounds i64, ptr %r533, i64 %r531
  %r535 = load i64, ptr %r534
  %r536 = inttoptr i64 %r535 to ptr
  %r537 = getelementptr inbounds i8, ptr %r536, i64 24
  %r538 = load ptr, ptr %r537
  %r539 = call i8 @bs_str_eq(ptr %r538, ptr @.str_9)
  %r540 = icmp ne i8 %r539, 0
  store i1 %r540, ptr %r526
  br label %sc_end_116
sc_end_116:
  %r541 = load i1, ptr %r526
  store i64 0, ptr %r542
  br i1 %r541, label %if_t_117, label %if_e_118
if_t_117:
  %r543 = load i64, ptr %r28
  %r544 = add i64 %r543, 1
  store i64 %r544, ptr %r28
  br label %w_c_120
w_c_120:
  %r546 = load i64, ptr %r28
  %r547 = load i64, ptr %r10
  %r548 = icmp slt i64 %r546, %r547
  store i1 %r548, ptr %r545
  br i1 %r548, label %sc_rhs_123, label %sc_end_124
sc_rhs_123:
  %r549 = load ptr, ptr %r5
  %r550 = load i64, ptr %r28
  %r551 = getelementptr inbounds i8, ptr %r549, i64 24
  %r552 = load ptr, ptr %r551
  %r553 = getelementptr inbounds i64, ptr %r552, i64 %r550
  %r554 = load i64, ptr %r553
  %r555 = inttoptr i64 %r554 to ptr
  %r556 = getelementptr inbounds i8, ptr %r555, i64 24
  %r557 = load ptr, ptr %r556
  %r558 = call i8 @bs_str_eq(ptr %r557, ptr @.str_10)
  %r559 = icmp ne i8 %r558, 0
  %r560 = xor i1 %r559, true
  store i1 %r560, ptr %r545
  br label %sc_end_124
sc_end_124:
  %r561 = load i1, ptr %r545
  br i1 %r561, label %w_b_121, label %w_e_122
w_b_121:
  %r562 = load ptr, ptr %r5
  %r563 = load i64, ptr %r28
  %r564 = getelementptr inbounds i8, ptr %r562, i64 24
  %r565 = load ptr, ptr %r564
  %r566 = getelementptr inbounds i64, ptr %r565, i64 %r563
  %r567 = load i64, ptr %r566
  %r568 = inttoptr i64 %r567 to ptr
  %r569 = getelementptr inbounds i8, ptr %r568, i64 24
  %r570 = load ptr, ptr %r569
  store ptr %r570, ptr %r571
  call void @bs_inc_rc(ptr %r570)
  %r573 = load ptr, ptr %r571
  %r574 = call i8 @bs_str_eq(ptr %r573, ptr @.str_19)
  %r575 = icmp ne i8 %r574, 0
  %r576 = xor i1 %r575, true
  store i1 %r576, ptr %r572
  br i1 %r576, label %sc_rhs_125, label %sc_end_126
sc_rhs_125:
  %r577 = load ptr, ptr %r571
  %r578 = call i8 @bs_str_eq(ptr %r577, ptr @.str_1)
  %r579 = icmp ne i8 %r578, 0
  %r580 = xor i1 %r579, true
  store i1 %r580, ptr %r572
  br label %sc_end_126
sc_end_126:
  %r581 = load i1, ptr %r572
  store i64 0, ptr %r582
  br i1 %r581, label %if_t_127, label %if_e_128
if_t_127:
  %r583 = load ptr, ptr %r488
  %r584 = load ptr, ptr %r571
  call void @bs_inc_rc(ptr %r584)
  %r585 = ptrtoint ptr %r584 to i64
  %r586 = call ptr @bs_list_push(ptr %r583, i64 %r585)
  store ptr %r586, ptr %r488
  store i64 0, ptr %r582
  br label %if_x_129
if_e_128:
  br label %if_x_129
if_x_129:
  %r587 = load i64, ptr %r582
  %r588 = load i64, ptr %r28
  %r589 = add i64 %r588, 1
  store i64 %r589, ptr %r28
  %r590 = load ptr, ptr %r571
  call void @bs_dec_rc(ptr %r590)
  br label %w_c_120
w_e_122:
  %r592 = load i64, ptr %r28
  %r593 = load i64, ptr %r10
  %r594 = icmp slt i64 %r592, %r593
  store i1 %r594, ptr %r591
  br i1 %r594, label %sc_rhs_130, label %sc_end_131
sc_rhs_130:
  %r595 = load ptr, ptr %r5
  %r596 = load i64, ptr %r28
  %r597 = getelementptr inbounds i8, ptr %r595, i64 24
  %r598 = load ptr, ptr %r597
  %r599 = getelementptr inbounds i64, ptr %r598, i64 %r596
  %r600 = load i64, ptr %r599
  %r601 = inttoptr i64 %r600 to ptr
  %r602 = getelementptr inbounds i8, ptr %r601, i64 24
  %r603 = load ptr, ptr %r602
  %r604 = call i8 @bs_str_eq(ptr %r603, ptr @.str_10)
  %r605 = icmp ne i8 %r604, 0
  store i1 %r605, ptr %r591
  br label %sc_end_131
sc_end_131:
  %r606 = load i1, ptr %r591
  store i64 0, ptr %r607
  br i1 %r606, label %if_t_132, label %if_e_133
if_t_132:
  %r608 = load i64, ptr %r28
  %r609 = add i64 %r608, 1
  store i64 %r609, ptr %r28
  store i64 0, ptr %r607
  br label %if_x_134
if_e_133:
  br label %if_x_134
if_x_134:
  %r610 = load i64, ptr %r607
  store i64 %r610, ptr %r542
  br label %if_x_119
if_e_118:
  br label %if_x_119
if_x_119:
  %r611 = load i64, ptr %r542
  store i64 %r611, ptr %r523
  br label %if_x_114
if_e_113:
  br label %w_c_135
w_c_135:
  %r613 = load i64, ptr %r28
  %r614 = load i64, ptr %r10
  %r615 = icmp slt i64 %r613, %r614
  store i1 %r615, ptr %r612
  br i1 %r615, label %sc_rhs_138, label %sc_end_139
sc_rhs_138:
  %r616 = load ptr, ptr %r5
  %r617 = load i64, ptr %r28
  %r618 = getelementptr inbounds i8, ptr %r616, i64 24
  %r619 = load ptr, ptr %r618
  %r620 = getelementptr inbounds i64, ptr %r619, i64 %r617
  %r621 = load i64, ptr %r620
  %r622 = inttoptr i64 %r621 to ptr
  %r623 = getelementptr inbounds i8, ptr %r622, i64 24
  %r624 = load ptr, ptr %r623
  %r625 = call i8 @bs_str_eq(ptr %r624, ptr @.str_1)
  %r626 = icmp ne i8 %r625, 0
  %r627 = xor i1 %r626, true
  store i1 %r627, ptr %r612
  br label %sc_end_139
sc_end_139:
  %r628 = load i1, ptr %r612
  br i1 %r628, label %w_b_136, label %w_e_137
w_b_136:
  %r629 = load i64, ptr %r28
  %r630 = add i64 %r629, 1
  store i64 %r630, ptr %r28
  br label %w_c_135
w_e_137:
  store i64 0, ptr %r523
  br label %if_x_114
if_x_114:
  %r631 = load i64, ptr %r523
  %r632 = load ptr, ptr %r5
  %r633 = load i64, ptr %r28
  %r634 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r632, i64 %r633)
  store i64 %r634, ptr %r28
  br label %w_c_105
w_e_107:
  %r636 = load i64, ptr %r28
  %r637 = load i64, ptr %r10
  %r638 = icmp sge i64 %r636, %r637
  store i1 %r638, ptr %r635
  br i1 %r638, label %sc_end_141, label %sc_rhs_140
sc_rhs_140:
  %r639 = load ptr, ptr %r5
  %r640 = load i64, ptr %r28
  %r641 = getelementptr inbounds i8, ptr %r639, i64 24
  %r642 = load ptr, ptr %r641
  %r643 = getelementptr inbounds i64, ptr %r642, i64 %r640
  %r644 = load i64, ptr %r643
  %r645 = inttoptr i64 %r644 to ptr
  %r646 = getelementptr inbounds i8, ptr %r645, i64 24
  %r647 = load ptr, ptr %r646
  %r648 = call i8 @bs_str_eq(ptr %r647, ptr @.str_3)
  %r649 = icmp ne i8 %r648, 0
  store i1 %r649, ptr %r635
  br label %sc_end_141
sc_end_141:
  %r650 = load i1, ptr %r635
  store i64 0, ptr %r651
  br i1 %r650, label %if_t_142, label %if_e_143
if_t_142:
  br label %w_e_3
if_e_143:
  br label %if_x_144
if_x_144:
  %r652 = load i64, ptr %r651
  store i1 false, ptr %r653
  %r654 = load ptr, ptr %r5
  %r655 = load i64, ptr %r28
  %r656 = getelementptr inbounds i8, ptr %r654, i64 24
  %r657 = load ptr, ptr %r656
  %r658 = getelementptr inbounds i64, ptr %r657, i64 %r655
  %r659 = load i64, ptr %r658
  %r660 = inttoptr i64 %r659 to ptr
  %r661 = getelementptr inbounds i8, ptr %r660, i64 24
  %r662 = load ptr, ptr %r661
  %r663 = call i8 @bs_str_eq(ptr %r662, ptr @.str_66)
  %r664 = icmp ne i8 %r663, 0
  store i64 0, ptr %r665
  br i1 %r664, label %if_t_145, label %if_e_146
if_t_145:
  store i1 true, ptr %r653
  %r666 = load i64, ptr %r28
  %r667 = add i64 %r666, 1
  store i64 %r667, ptr %r28
  %r668 = load i64, ptr %r28
  %r669 = load i64, ptr %r10
  %r670 = icmp sge i64 %r668, %r669
  store i64 0, ptr %r671
  br i1 %r670, label %if_t_148, label %if_e_149
if_t_148:
  br label %w_e_3
if_e_149:
  br label %if_x_150
if_x_150:
  %r672 = load i64, ptr %r671
  store i64 %r672, ptr %r665
  br label %if_x_147
if_e_146:
  br label %if_x_147
if_x_147:
  %r673 = load i64, ptr %r665
  %r674 = load ptr, ptr %r5
  %r675 = load i64, ptr %r28
  %r676 = getelementptr inbounds i8, ptr %r674, i64 24
  %r677 = load ptr, ptr %r676
  %r678 = getelementptr inbounds i64, ptr %r677, i64 %r675
  %r679 = load i64, ptr %r678
  %r680 = inttoptr i64 %r679 to ptr
  %r681 = getelementptr inbounds i8, ptr %r680, i64 24
  %r682 = load ptr, ptr %r681
  store ptr %r682, ptr %r683
  call void @bs_inc_rc(ptr %r682)
  %r685 = load ptr, ptr %r683
  %r686 = call i8 @bs_str_eq(ptr %r685, ptr @.str_67)
  %r687 = icmp ne i8 %r686, 0
  store i1 %r687, ptr %r684
  br i1 %r687, label %sc_rhs_151, label %sc_end_152
sc_rhs_151:
  %r688 = load i64, ptr %r28
  %r689 = add i64 %r688, 1
  %r690 = load i64, ptr %r10
  %r691 = icmp slt i64 %r689, %r690
  store i1 %r691, ptr %r684
  br label %sc_end_152
sc_end_152:
  %r692 = load i1, ptr %r684
  store i64 0, ptr %r693
  br i1 %r692, label %if_t_153, label %if_e_154
if_t_153:
  %r694 = load ptr, ptr %r5
  %r695 = load i64, ptr %r28
  %r696 = add i64 %r695, 1
  %r697 = getelementptr inbounds i8, ptr %r694, i64 24
  %r698 = load ptr, ptr %r697
  %r699 = getelementptr inbounds i64, ptr %r698, i64 %r696
  %r700 = load i64, ptr %r699
  %r701 = inttoptr i64 %r700 to ptr
  %r702 = getelementptr inbounds i8, ptr %r701, i64 24
  %r703 = load ptr, ptr %r702
  store ptr %r703, ptr %r704
  call void @bs_inc_rc(ptr %r703)
  %r705 = load ptr, ptr %r5
  %r706 = load i64, ptr %r28
  %r707 = add i64 %r706, 2
  %r708 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r705, i64 %r707)
  store i64 %r708, ptr %r28
  %r709 = call ptr @bs_list_alloc(i64 0)
  store ptr %r709, ptr %r710
  %r712 = load i64, ptr %r28
  %r713 = load i64, ptr %r10
  %r714 = icmp slt i64 %r712, %r713
  store i1 %r714, ptr %r711
  br i1 %r714, label %sc_rhs_156, label %sc_end_157
sc_rhs_156:
  %r715 = load ptr, ptr %r5
  %r716 = load i64, ptr %r28
  %r717 = getelementptr inbounds i8, ptr %r715, i64 24
  %r718 = load ptr, ptr %r717
  %r719 = getelementptr inbounds i64, ptr %r718, i64 %r716
  %r720 = load i64, ptr %r719
  %r721 = inttoptr i64 %r720 to ptr
  %r722 = getelementptr inbounds i8, ptr %r721, i64 24
  %r723 = load ptr, ptr %r722
  %r724 = call i8 @bs_str_eq(ptr %r723, ptr @.str_11)
  %r725 = icmp ne i8 %r724, 0
  store i1 %r725, ptr %r711
  br label %sc_end_157
sc_end_157:
  %r726 = load i1, ptr %r711
  store i64 0, ptr %r727
  br i1 %r726, label %if_t_158, label %if_e_159
if_t_158:
  %r728 = load i64, ptr %r28
  %r729 = add i64 %r728, 1
  store i64 %r729, ptr %r28
  br label %w_c_161
w_c_161:
  %r731 = load i64, ptr %r28
  %r732 = load i64, ptr %r10
  %r733 = icmp slt i64 %r731, %r732
  store i1 %r733, ptr %r730
  br i1 %r733, label %sc_rhs_164, label %sc_end_165
sc_rhs_164:
  %r734 = load ptr, ptr %r5
  %r735 = load i64, ptr %r28
  %r736 = getelementptr inbounds i8, ptr %r734, i64 24
  %r737 = load ptr, ptr %r736
  %r738 = getelementptr inbounds i64, ptr %r737, i64 %r735
  %r739 = load i64, ptr %r738
  %r740 = inttoptr i64 %r739 to ptr
  %r741 = getelementptr inbounds i8, ptr %r740, i64 24
  %r742 = load ptr, ptr %r741
  %r743 = call i8 @bs_str_eq(ptr %r742, ptr @.str_12)
  %r744 = icmp ne i8 %r743, 0
  %r745 = xor i1 %r744, true
  store i1 %r745, ptr %r730
  br label %sc_end_165
sc_end_165:
  %r746 = load i1, ptr %r730
  br i1 %r746, label %w_b_162, label %w_e_163
w_b_162:
  %r748 = load ptr, ptr %r5
  %r749 = load i64, ptr %r28
  %r750 = getelementptr inbounds i8, ptr %r748, i64 24
  %r751 = load ptr, ptr %r750
  %r752 = getelementptr inbounds i64, ptr %r751, i64 %r749
  %r753 = load i64, ptr %r752
  %r754 = inttoptr i64 %r753 to ptr
  %r755 = getelementptr inbounds i8, ptr %r754, i64 24
  %r756 = load ptr, ptr %r755
  %r757 = call i8 @bs_str_eq(ptr %r756, ptr @.str_19)
  %r758 = icmp ne i8 %r757, 0
  %r759 = xor i1 %r758, true
  store i1 %r759, ptr %r747
  br i1 %r759, label %sc_rhs_166, label %sc_end_167
sc_rhs_166:
  %r760 = load ptr, ptr %r5
  %r761 = load i64, ptr %r28
  %r762 = getelementptr inbounds i8, ptr %r760, i64 24
  %r763 = load ptr, ptr %r762
  %r764 = getelementptr inbounds i64, ptr %r763, i64 %r761
  %r765 = load i64, ptr %r764
  %r766 = inttoptr i64 %r765 to ptr
  %r767 = getelementptr inbounds i8, ptr %r766, i64 24
  %r768 = load ptr, ptr %r767
  %r769 = call i8 @bs_str_eq(ptr %r768, ptr @.str_1)
  %r770 = icmp ne i8 %r769, 0
  %r771 = xor i1 %r770, true
  store i1 %r771, ptr %r747
  br label %sc_end_167
sc_end_167:
  %r772 = load i1, ptr %r747
  store i64 0, ptr %r773
  br i1 %r772, label %if_t_168, label %if_e_169
if_t_168:
  %r774 = load ptr, ptr %r710
  %r775 = load ptr, ptr %r5
  %r776 = load i64, ptr %r28
  %r777 = getelementptr inbounds i8, ptr %r775, i64 24
  %r778 = load ptr, ptr %r777
  %r779 = getelementptr inbounds i64, ptr %r778, i64 %r776
  %r780 = load i64, ptr %r779
  %r781 = inttoptr i64 %r780 to ptr
  %r782 = getelementptr inbounds i8, ptr %r781, i64 24
  %r783 = load ptr, ptr %r782
  call void @bs_inc_rc(ptr %r783)
  %r784 = ptrtoint ptr %r783 to i64
  %r785 = call ptr @bs_list_push(ptr %r774, i64 %r784)
  store ptr %r785, ptr %r710
  store i64 0, ptr %r773
  br label %if_x_170
if_e_169:
  br label %if_x_170
if_x_170:
  %r786 = load i64, ptr %r773
  %r787 = load i64, ptr %r28
  %r788 = add i64 %r787, 1
  store i64 %r788, ptr %r28
  br label %w_c_161
w_e_163:
  %r790 = load i64, ptr %r28
  %r791 = load i64, ptr %r10
  %r792 = icmp slt i64 %r790, %r791
  store i1 %r792, ptr %r789
  br i1 %r792, label %sc_rhs_171, label %sc_end_172
sc_rhs_171:
  %r793 = load ptr, ptr %r5
  %r794 = load i64, ptr %r28
  %r795 = getelementptr inbounds i8, ptr %r793, i64 24
  %r796 = load ptr, ptr %r795
  %r797 = getelementptr inbounds i64, ptr %r796, i64 %r794
  %r798 = load i64, ptr %r797
  %r799 = inttoptr i64 %r798 to ptr
  %r800 = getelementptr inbounds i8, ptr %r799, i64 24
  %r801 = load ptr, ptr %r800
  %r802 = call i8 @bs_str_eq(ptr %r801, ptr @.str_12)
  %r803 = icmp ne i8 %r802, 0
  store i1 %r803, ptr %r789
  br label %sc_end_172
sc_end_172:
  %r804 = load i1, ptr %r789
  store i64 0, ptr %r805
  br i1 %r804, label %if_t_173, label %if_e_174
if_t_173:
  %r806 = load i64, ptr %r28
  %r807 = add i64 %r806, 1
  store i64 %r807, ptr %r28
  store i64 0, ptr %r805
  br label %if_x_175
if_e_174:
  br label %if_x_175
if_x_175:
  %r808 = load i64, ptr %r805
  %r809 = load ptr, ptr %r5
  %r810 = load i64, ptr %r28
  %r811 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r809, i64 %r810)
  store i64 %r811, ptr %r28
  store i64 0, ptr %r727
  br label %if_x_160
if_e_159:
  br label %if_x_160
if_x_160:
  %r812 = load i64, ptr %r727
  %r814 = load i64, ptr %r28
  %r815 = load i64, ptr %r10
  %r816 = icmp slt i64 %r814, %r815
  store i1 %r816, ptr %r813
  br i1 %r816, label %sc_rhs_176, label %sc_end_177
sc_rhs_176:
  %r817 = load ptr, ptr %r5
  %r818 = load i64, ptr %r28
  %r819 = getelementptr inbounds i8, ptr %r817, i64 24
  %r820 = load ptr, ptr %r819
  %r821 = getelementptr inbounds i64, ptr %r820, i64 %r818
  %r822 = load i64, ptr %r821
  %r823 = inttoptr i64 %r822 to ptr
  %r824 = getelementptr inbounds i8, ptr %r823, i64 24
  %r825 = load ptr, ptr %r824
  %r826 = call i8 @bs_str_eq(ptr %r825, ptr @.str_17)
  %r827 = icmp ne i8 %r826, 0
  store i1 %r827, ptr %r813
  br label %sc_end_177
sc_end_177:
  %r828 = load i1, ptr %r813
  store i64 0, ptr %r829
  br i1 %r828, label %if_t_178, label %if_e_179
if_t_178:
  %r830 = load i64, ptr %r28
  %r831 = add i64 %r830, 1
  store i64 %r831, ptr %r28
  store i64 0, ptr %r829
  br label %if_x_180
if_e_179:
  br label %if_x_180
if_x_180:
  %r832 = load i64, ptr %r829
  %r833 = call ptr @bs_list_alloc(i64 0)
  store ptr %r833, ptr %r834
  br label %w_c_181
w_c_181:
  %r835 = load i64, ptr %r28
  %r836 = load i64, ptr %r10
  %r837 = icmp slt i64 %r835, %r836
  br i1 %r837, label %w_b_182, label %w_e_183
w_b_182:
  %r838 = load ptr, ptr %r5
  %r839 = load i64, ptr %r28
  %r840 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r838, i64 %r839)
  store i64 %r840, ptr %r28
  %r842 = load i64, ptr %r28
  %r843 = load i64, ptr %r10
  %r844 = icmp sge i64 %r842, %r843
  store i1 %r844, ptr %r841
  br i1 %r844, label %sc_end_185, label %sc_rhs_184
sc_rhs_184:
  %r845 = load ptr, ptr %r5
  %r846 = load i64, ptr %r28
  %r847 = getelementptr inbounds i8, ptr %r845, i64 24
  %r848 = load ptr, ptr %r847
  %r849 = getelementptr inbounds i64, ptr %r848, i64 %r846
  %r850 = load i64, ptr %r849
  %r851 = inttoptr i64 %r850 to ptr
  %r852 = getelementptr inbounds i8, ptr %r851, i64 24
  %r853 = load ptr, ptr %r852
  %r854 = call i8 @bs_str_eq(ptr %r853, ptr @.str_25)
  %r855 = icmp ne i8 %r854, 0
  store i1 %r855, ptr %r841
  br label %sc_end_185
sc_end_185:
  %r856 = load i1, ptr %r841
  store i64 0, ptr %r857
  br i1 %r856, label %if_t_186, label %if_e_187
if_t_186:
  br label %w_e_183
if_e_187:
  br label %if_x_188
if_x_188:
  %r858 = load i64, ptr %r857
  %r859 = load ptr, ptr %r5
  %r860 = load i64, ptr %r28
  %r861 = getelementptr inbounds i8, ptr %r859, i64 24
  %r862 = load ptr, ptr %r861
  %r863 = getelementptr inbounds i64, ptr %r862, i64 %r860
  %r864 = load i64, ptr %r863
  %r865 = inttoptr i64 %r864 to ptr
  %r866 = getelementptr inbounds i8, ptr %r865, i64 24
  %r867 = load ptr, ptr %r866
  store ptr %r867, ptr %r868
  call void @bs_inc_rc(ptr %r867)
  %r869 = load i64, ptr %r28
  %r870 = add i64 %r869, 1
  store i64 %r870, ptr %r28
  %r872 = load i64, ptr %r28
  %r873 = load i64, ptr %r10
  %r874 = icmp slt i64 %r872, %r873
  store i1 %r874, ptr %r871
  br i1 %r874, label %sc_rhs_189, label %sc_end_190
sc_rhs_189:
  %r875 = load ptr, ptr %r5
  %r876 = load i64, ptr %r28
  %r877 = getelementptr inbounds i8, ptr %r875, i64 24
  %r878 = load ptr, ptr %r877
  %r879 = getelementptr inbounds i64, ptr %r878, i64 %r876
  %r880 = load i64, ptr %r879
  %r881 = inttoptr i64 %r880 to ptr
  %r882 = getelementptr inbounds i8, ptr %r881, i64 24
  %r883 = load ptr, ptr %r882
  %r884 = call i8 @bs_str_eq(ptr %r883, ptr @.str_30)
  %r885 = icmp ne i8 %r884, 0
  store i1 %r885, ptr %r871
  br label %sc_end_190
sc_end_190:
  %r886 = load i1, ptr %r871
  store i64 0, ptr %r887
  br i1 %r886, label %if_t_191, label %if_e_192
if_t_191:
  %r888 = load i64, ptr %r28
  %r889 = add i64 %r888, 1
  store i64 %r889, ptr %r28
  store i64 0, ptr %r887
  br label %if_x_193
if_e_192:
  br label %if_x_193
if_x_193:
  %r890 = load i64, ptr %r887
  %r891 = load ptr, ptr %r5
  %r892 = load i64, ptr %r28
  %r893 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r891, i64 %r892)
  store ptr %r893, ptr %r894
  %r895 = load ptr, ptr %r834
  %r896 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r897 = load ptr, ptr %r868
  call void @bs_inc_rc(ptr %r897)
  %r898 = getelementptr inbounds i8, ptr %r896, i64 16
  store ptr %r897, ptr %r898
  %r899 = load ptr, ptr %r894
  %r900 = getelementptr inbounds i8, ptr %r899, i64 16
  %r901 = load ptr, ptr %r900
  call void @bs_inc_rc(ptr %r901)
  %r902 = getelementptr inbounds i8, ptr %r896, i64 24
  store ptr %r901, ptr %r902
  call void @bs_inc_rc(ptr %r896)
  %r903 = ptrtoint ptr %r896 to i64
  %r904 = call ptr @bs_list_push(ptr %r895, i64 %r903)
  store ptr %r904, ptr %r834
  %r905 = load ptr, ptr %r5
  %r906 = load ptr, ptr %r894
  %r907 = getelementptr inbounds i8, ptr %r906, i64 24
  %r908 = load i64, ptr %r907
  %r909 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r905, i64 %r908)
  store i64 %r909, ptr %r28
  %r911 = load i64, ptr %r28
  %r912 = load i64, ptr %r10
  %r913 = icmp slt i64 %r911, %r912
  store i1 %r913, ptr %r910
  br i1 %r913, label %sc_rhs_194, label %sc_end_195
sc_rhs_194:
  %r914 = load ptr, ptr %r5
  %r915 = load i64, ptr %r28
  %r916 = getelementptr inbounds i8, ptr %r914, i64 24
  %r917 = load ptr, ptr %r916
  %r918 = getelementptr inbounds i64, ptr %r917, i64 %r915
  %r919 = load i64, ptr %r918
  %r920 = inttoptr i64 %r919 to ptr
  %r921 = getelementptr inbounds i8, ptr %r920, i64 24
  %r922 = load ptr, ptr %r921
  %r923 = call i8 @bs_str_eq(ptr %r922, ptr @.str_19)
  %r924 = icmp ne i8 %r923, 0
  store i1 %r924, ptr %r910
  br label %sc_end_195
sc_end_195:
  %r925 = load i1, ptr %r910
  store i64 0, ptr %r926
  br i1 %r925, label %if_t_196, label %if_e_197
if_t_196:
  %r927 = load i64, ptr %r28
  %r928 = add i64 %r927, 1
  store i64 %r928, ptr %r28
  store i64 0, ptr %r926
  br label %if_x_198
if_e_197:
  br label %if_x_198
if_x_198:
  %r929 = load i64, ptr %r926
  %r930 = load ptr, ptr %r894
  call void @bs_dec_rc(ptr %r930)
  %r931 = load ptr, ptr %r868
  call void @bs_dec_rc(ptr %r931)
  br label %w_c_181
w_e_183:
  %r933 = load i64, ptr %r28
  %r934 = load i64, ptr %r10
  %r935 = icmp slt i64 %r933, %r934
  store i1 %r935, ptr %r932
  br i1 %r935, label %sc_rhs_199, label %sc_end_200
sc_rhs_199:
  %r936 = load ptr, ptr %r5
  %r937 = load i64, ptr %r28
  %r938 = getelementptr inbounds i8, ptr %r936, i64 24
  %r939 = load ptr, ptr %r938
  %r940 = getelementptr inbounds i64, ptr %r939, i64 %r937
  %r941 = load i64, ptr %r940
  %r942 = inttoptr i64 %r941 to ptr
  %r943 = getelementptr inbounds i8, ptr %r942, i64 24
  %r944 = load ptr, ptr %r943
  %r945 = call i8 @bs_str_eq(ptr %r944, ptr @.str_25)
  %r946 = icmp ne i8 %r945, 0
  store i1 %r946, ptr %r932
  br label %sc_end_200
sc_end_200:
  %r947 = load i1, ptr %r932
  store i64 0, ptr %r948
  br i1 %r947, label %if_t_201, label %if_e_202
if_t_201:
  %r949 = load i64, ptr %r28
  %r950 = add i64 %r949, 1
  store i64 %r950, ptr %r28
  store i64 0, ptr %r948
  br label %if_x_203
if_e_202:
  br label %if_x_203
if_x_203:
  %r951 = load i64, ptr %r948
  %r952 = load ptr, ptr %r17
  %r953 = call ptr @bs_alloc(i32 6, i32 5, i64 40)
  %r954 = load i1, ptr %r653
  %r955 = getelementptr inbounds i8, ptr %r953, i64 16
  store i1 %r954, ptr %r955
  %r956 = load ptr, ptr %r704
  call void @bs_inc_rc(ptr %r956)
  %r957 = getelementptr inbounds i8, ptr %r953, i64 24
  store ptr %r956, ptr %r957
  %r958 = load ptr, ptr %r710
  call void @bs_inc_rc(ptr %r958)
  %r959 = getelementptr inbounds i8, ptr %r953, i64 32
  store ptr %r958, ptr %r959
  %r960 = load ptr, ptr %r834
  call void @bs_inc_rc(ptr %r960)
  %r961 = getelementptr inbounds i8, ptr %r953, i64 40
  store ptr %r960, ptr %r961
  %r962 = load ptr, ptr %r488
  call void @bs_inc_rc(ptr %r962)
  %r963 = getelementptr inbounds i8, ptr %r953, i64 48
  store ptr %r962, ptr %r963
  call void @bs_inc_rc(ptr %r953)
  %r964 = ptrtoint ptr %r953 to i64
  %r965 = call ptr @bs_list_push(ptr %r952, i64 %r964)
  store ptr %r965, ptr %r17
  br label %w_c_1
if_e_154:
  br label %if_x_155
if_x_155:
  %r966 = load i64, ptr %r693
  %r968 = load ptr, ptr %r683
  %r969 = call i8 @bs_str_eq(ptr %r968, ptr @.str_68)
  %r970 = icmp ne i8 %r969, 0
  store i1 %r970, ptr %r967
  br i1 %r970, label %sc_rhs_204, label %sc_end_205
sc_rhs_204:
  %r971 = load i64, ptr %r28
  %r972 = add i64 %r971, 1
  %r973 = load i64, ptr %r10
  %r974 = icmp slt i64 %r972, %r973
  store i1 %r974, ptr %r967
  br label %sc_end_205
sc_end_205:
  %r975 = load i1, ptr %r967
  store i64 0, ptr %r976
  br i1 %r975, label %if_t_206, label %if_e_207
if_t_206:
  %r977 = load ptr, ptr %r5
  %r978 = load i64, ptr %r28
  %r979 = add i64 %r978, 1
  %r980 = getelementptr inbounds i8, ptr %r977, i64 24
  %r981 = load ptr, ptr %r980
  %r982 = getelementptr inbounds i64, ptr %r981, i64 %r979
  %r983 = load i64, ptr %r982
  %r984 = inttoptr i64 %r983 to ptr
  %r985 = getelementptr inbounds i8, ptr %r984, i64 24
  %r986 = load ptr, ptr %r985
  store ptr %r986, ptr %r987
  call void @bs_inc_rc(ptr %r986)
  %r988 = load ptr, ptr %r5
  %r989 = load i64, ptr %r28
  %r990 = add i64 %r989, 2
  %r991 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r988, i64 %r990)
  store i64 %r991, ptr %r28
  %r992 = call ptr @bs_list_alloc(i64 0)
  store ptr %r992, ptr %r993
  %r995 = load i64, ptr %r28
  %r996 = load i64, ptr %r10
  %r997 = icmp slt i64 %r995, %r996
  store i1 %r997, ptr %r994
  br i1 %r997, label %sc_rhs_209, label %sc_end_210
sc_rhs_209:
  %r998 = load ptr, ptr %r5
  %r999 = load i64, ptr %r28
  %r1000 = getelementptr inbounds i8, ptr %r998, i64 24
  %r1001 = load ptr, ptr %r1000
  %r1002 = getelementptr inbounds i64, ptr %r1001, i64 %r999
  %r1003 = load i64, ptr %r1002
  %r1004 = inttoptr i64 %r1003 to ptr
  %r1005 = getelementptr inbounds i8, ptr %r1004, i64 24
  %r1006 = load ptr, ptr %r1005
  %r1007 = call i8 @bs_str_eq(ptr %r1006, ptr @.str_11)
  %r1008 = icmp ne i8 %r1007, 0
  store i1 %r1008, ptr %r994
  br label %sc_end_210
sc_end_210:
  %r1009 = load i1, ptr %r994
  store i64 0, ptr %r1010
  br i1 %r1009, label %if_t_211, label %if_e_212
if_t_211:
  %r1011 = load i64, ptr %r28
  %r1012 = add i64 %r1011, 1
  store i64 %r1012, ptr %r28
  br label %w_c_214
w_c_214:
  %r1014 = load i64, ptr %r28
  %r1015 = load i64, ptr %r10
  %r1016 = icmp slt i64 %r1014, %r1015
  store i1 %r1016, ptr %r1013
  br i1 %r1016, label %sc_rhs_217, label %sc_end_218
sc_rhs_217:
  %r1017 = load ptr, ptr %r5
  %r1018 = load i64, ptr %r28
  %r1019 = getelementptr inbounds i8, ptr %r1017, i64 24
  %r1020 = load ptr, ptr %r1019
  %r1021 = getelementptr inbounds i64, ptr %r1020, i64 %r1018
  %r1022 = load i64, ptr %r1021
  %r1023 = inttoptr i64 %r1022 to ptr
  %r1024 = getelementptr inbounds i8, ptr %r1023, i64 24
  %r1025 = load ptr, ptr %r1024
  %r1026 = call i8 @bs_str_eq(ptr %r1025, ptr @.str_12)
  %r1027 = icmp ne i8 %r1026, 0
  %r1028 = xor i1 %r1027, true
  store i1 %r1028, ptr %r1013
  br label %sc_end_218
sc_end_218:
  %r1029 = load i1, ptr %r1013
  br i1 %r1029, label %w_b_215, label %w_e_216
w_b_215:
  %r1031 = load ptr, ptr %r5
  %r1032 = load i64, ptr %r28
  %r1033 = getelementptr inbounds i8, ptr %r1031, i64 24
  %r1034 = load ptr, ptr %r1033
  %r1035 = getelementptr inbounds i64, ptr %r1034, i64 %r1032
  %r1036 = load i64, ptr %r1035
  %r1037 = inttoptr i64 %r1036 to ptr
  %r1038 = getelementptr inbounds i8, ptr %r1037, i64 24
  %r1039 = load ptr, ptr %r1038
  %r1040 = call i8 @bs_str_eq(ptr %r1039, ptr @.str_19)
  %r1041 = icmp ne i8 %r1040, 0
  %r1042 = xor i1 %r1041, true
  store i1 %r1042, ptr %r1030
  br i1 %r1042, label %sc_rhs_219, label %sc_end_220
sc_rhs_219:
  %r1043 = load ptr, ptr %r5
  %r1044 = load i64, ptr %r28
  %r1045 = getelementptr inbounds i8, ptr %r1043, i64 24
  %r1046 = load ptr, ptr %r1045
  %r1047 = getelementptr inbounds i64, ptr %r1046, i64 %r1044
  %r1048 = load i64, ptr %r1047
  %r1049 = inttoptr i64 %r1048 to ptr
  %r1050 = getelementptr inbounds i8, ptr %r1049, i64 24
  %r1051 = load ptr, ptr %r1050
  %r1052 = call i8 @bs_str_eq(ptr %r1051, ptr @.str_1)
  %r1053 = icmp ne i8 %r1052, 0
  %r1054 = xor i1 %r1053, true
  store i1 %r1054, ptr %r1030
  br label %sc_end_220
sc_end_220:
  %r1055 = load i1, ptr %r1030
  store i64 0, ptr %r1056
  br i1 %r1055, label %if_t_221, label %if_e_222
if_t_221:
  %r1057 = load ptr, ptr %r993
  %r1058 = load ptr, ptr %r5
  %r1059 = load i64, ptr %r28
  %r1060 = getelementptr inbounds i8, ptr %r1058, i64 24
  %r1061 = load ptr, ptr %r1060
  %r1062 = getelementptr inbounds i64, ptr %r1061, i64 %r1059
  %r1063 = load i64, ptr %r1062
  %r1064 = inttoptr i64 %r1063 to ptr
  %r1065 = getelementptr inbounds i8, ptr %r1064, i64 24
  %r1066 = load ptr, ptr %r1065
  call void @bs_inc_rc(ptr %r1066)
  %r1067 = ptrtoint ptr %r1066 to i64
  %r1068 = call ptr @bs_list_push(ptr %r1057, i64 %r1067)
  store ptr %r1068, ptr %r993
  store i64 0, ptr %r1056
  br label %if_x_223
if_e_222:
  br label %if_x_223
if_x_223:
  %r1069 = load i64, ptr %r1056
  %r1070 = load i64, ptr %r28
  %r1071 = add i64 %r1070, 1
  store i64 %r1071, ptr %r28
  br label %w_c_214
w_e_216:
  %r1073 = load i64, ptr %r28
  %r1074 = load i64, ptr %r10
  %r1075 = icmp slt i64 %r1073, %r1074
  store i1 %r1075, ptr %r1072
  br i1 %r1075, label %sc_rhs_224, label %sc_end_225
sc_rhs_224:
  %r1076 = load ptr, ptr %r5
  %r1077 = load i64, ptr %r28
  %r1078 = getelementptr inbounds i8, ptr %r1076, i64 24
  %r1079 = load ptr, ptr %r1078
  %r1080 = getelementptr inbounds i64, ptr %r1079, i64 %r1077
  %r1081 = load i64, ptr %r1080
  %r1082 = inttoptr i64 %r1081 to ptr
  %r1083 = getelementptr inbounds i8, ptr %r1082, i64 24
  %r1084 = load ptr, ptr %r1083
  %r1085 = call i8 @bs_str_eq(ptr %r1084, ptr @.str_12)
  %r1086 = icmp ne i8 %r1085, 0
  store i1 %r1086, ptr %r1072
  br label %sc_end_225
sc_end_225:
  %r1087 = load i1, ptr %r1072
  store i64 0, ptr %r1088
  br i1 %r1087, label %if_t_226, label %if_e_227
if_t_226:
  %r1089 = load i64, ptr %r28
  %r1090 = add i64 %r1089, 1
  store i64 %r1090, ptr %r28
  store i64 0, ptr %r1088
  br label %if_x_228
if_e_227:
  br label %if_x_228
if_x_228:
  %r1091 = load i64, ptr %r1088
  %r1092 = load ptr, ptr %r5
  %r1093 = load i64, ptr %r28
  %r1094 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1092, i64 %r1093)
  store i64 %r1094, ptr %r28
  store i64 0, ptr %r1010
  br label %if_x_213
if_e_212:
  br label %if_x_213
if_x_213:
  %r1095 = load i64, ptr %r1010
  %r1097 = load i64, ptr %r28
  %r1098 = load i64, ptr %r10
  %r1099 = icmp slt i64 %r1097, %r1098
  store i1 %r1099, ptr %r1096
  br i1 %r1099, label %sc_rhs_229, label %sc_end_230
sc_rhs_229:
  %r1100 = load ptr, ptr %r5
  %r1101 = load i64, ptr %r28
  %r1102 = getelementptr inbounds i8, ptr %r1100, i64 24
  %r1103 = load ptr, ptr %r1102
  %r1104 = getelementptr inbounds i64, ptr %r1103, i64 %r1101
  %r1105 = load i64, ptr %r1104
  %r1106 = inttoptr i64 %r1105 to ptr
  %r1107 = getelementptr inbounds i8, ptr %r1106, i64 24
  %r1108 = load ptr, ptr %r1107
  %r1109 = call i8 @bs_str_eq(ptr %r1108, ptr @.str_17)
  %r1110 = icmp ne i8 %r1109, 0
  store i1 %r1110, ptr %r1096
  br label %sc_end_230
sc_end_230:
  %r1111 = load i1, ptr %r1096
  store i64 0, ptr %r1112
  br i1 %r1111, label %if_t_231, label %if_e_232
if_t_231:
  %r1113 = load i64, ptr %r28
  %r1114 = add i64 %r1113, 1
  store i64 %r1114, ptr %r28
  store i64 0, ptr %r1112
  br label %if_x_233
if_e_232:
  br label %if_x_233
if_x_233:
  %r1115 = load i64, ptr %r1112
  %r1116 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1116, ptr %r1117
  br label %w_c_234
w_c_234:
  %r1118 = load i64, ptr %r28
  %r1119 = load i64, ptr %r10
  %r1120 = icmp slt i64 %r1118, %r1119
  br i1 %r1120, label %w_b_235, label %w_e_236
w_b_235:
  %r1121 = load ptr, ptr %r5
  %r1122 = load i64, ptr %r28
  %r1123 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1121, i64 %r1122)
  store i64 %r1123, ptr %r28
  %r1125 = load i64, ptr %r28
  %r1126 = load i64, ptr %r10
  %r1127 = icmp sge i64 %r1125, %r1126
  store i1 %r1127, ptr %r1124
  br i1 %r1127, label %sc_end_238, label %sc_rhs_237
sc_rhs_237:
  %r1128 = load ptr, ptr %r5
  %r1129 = load i64, ptr %r28
  %r1130 = getelementptr inbounds i8, ptr %r1128, i64 24
  %r1131 = load ptr, ptr %r1130
  %r1132 = getelementptr inbounds i64, ptr %r1131, i64 %r1129
  %r1133 = load i64, ptr %r1132
  %r1134 = inttoptr i64 %r1133 to ptr
  %r1135 = getelementptr inbounds i8, ptr %r1134, i64 24
  %r1136 = load ptr, ptr %r1135
  %r1137 = call i8 @bs_str_eq(ptr %r1136, ptr @.str_25)
  %r1138 = icmp ne i8 %r1137, 0
  store i1 %r1138, ptr %r1124
  br label %sc_end_238
sc_end_238:
  %r1139 = load i1, ptr %r1124
  store i64 0, ptr %r1140
  br i1 %r1139, label %if_t_239, label %if_e_240
if_t_239:
  br label %w_e_236
if_e_240:
  br label %if_x_241
if_x_241:
  %r1141 = load i64, ptr %r1140
  %r1142 = load ptr, ptr %r5
  %r1143 = load i64, ptr %r28
  %r1144 = getelementptr inbounds i8, ptr %r1142, i64 24
  %r1145 = load ptr, ptr %r1144
  %r1146 = getelementptr inbounds i64, ptr %r1145, i64 %r1143
  %r1147 = load i64, ptr %r1146
  %r1148 = inttoptr i64 %r1147 to ptr
  %r1149 = getelementptr inbounds i8, ptr %r1148, i64 24
  %r1150 = load ptr, ptr %r1149
  store ptr %r1150, ptr %r1151
  call void @bs_inc_rc(ptr %r1150)
  %r1152 = load i64, ptr %r28
  %r1153 = add i64 %r1152, 1
  store i64 %r1153, ptr %r28
  %r1154 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1154, ptr %r1155
  %r1157 = load i64, ptr %r28
  %r1158 = load i64, ptr %r10
  %r1159 = icmp slt i64 %r1157, %r1158
  store i1 %r1159, ptr %r1156
  br i1 %r1159, label %sc_rhs_242, label %sc_end_243
sc_rhs_242:
  %r1160 = load ptr, ptr %r5
  %r1161 = load i64, ptr %r28
  %r1162 = getelementptr inbounds i8, ptr %r1160, i64 24
  %r1163 = load ptr, ptr %r1162
  %r1164 = getelementptr inbounds i64, ptr %r1163, i64 %r1161
  %r1165 = load i64, ptr %r1164
  %r1166 = inttoptr i64 %r1165 to ptr
  %r1167 = getelementptr inbounds i8, ptr %r1166, i64 24
  %r1168 = load ptr, ptr %r1167
  %r1169 = call i8 @bs_str_eq(ptr %r1168, ptr @.str_9)
  %r1170 = icmp ne i8 %r1169, 0
  store i1 %r1170, ptr %r1156
  br label %sc_end_243
sc_end_243:
  %r1171 = load i1, ptr %r1156
  store i64 0, ptr %r1172
  br i1 %r1171, label %if_t_244, label %if_e_245
if_t_244:
  %r1173 = load ptr, ptr %r5
  %r1174 = load i64, ptr %r28
  %r1175 = add i64 %r1174, 1
  %r1176 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1173, i64 %r1175)
  store i64 %r1176, ptr %r28
  br label %w_c_247
w_c_247:
  %r1178 = load i64, ptr %r28
  %r1179 = load i64, ptr %r10
  %r1180 = icmp slt i64 %r1178, %r1179
  store i1 %r1180, ptr %r1177
  br i1 %r1180, label %sc_rhs_250, label %sc_end_251
sc_rhs_250:
  %r1181 = load ptr, ptr %r5
  %r1182 = load i64, ptr %r28
  %r1183 = getelementptr inbounds i8, ptr %r1181, i64 24
  %r1184 = load ptr, ptr %r1183
  %r1185 = getelementptr inbounds i64, ptr %r1184, i64 %r1182
  %r1186 = load i64, ptr %r1185
  %r1187 = inttoptr i64 %r1186 to ptr
  %r1188 = getelementptr inbounds i8, ptr %r1187, i64 24
  %r1189 = load ptr, ptr %r1188
  %r1190 = call i8 @bs_str_eq(ptr %r1189, ptr @.str_10)
  %r1191 = icmp ne i8 %r1190, 0
  %r1192 = xor i1 %r1191, true
  store i1 %r1192, ptr %r1177
  br label %sc_end_251
sc_end_251:
  %r1193 = load i1, ptr %r1177
  br i1 %r1193, label %w_b_248, label %w_e_249
w_b_248:
  %r1194 = load ptr, ptr %r5
  %r1195 = load i64, ptr %r28
  %r1196 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1194, i64 %r1195)
  store ptr %r1196, ptr %r1197
  %r1198 = load ptr, ptr %r1155
  %r1199 = load ptr, ptr %r1197
  %r1200 = getelementptr inbounds i8, ptr %r1199, i64 16
  %r1201 = load ptr, ptr %r1200
  call void @bs_inc_rc(ptr %r1201)
  %r1202 = ptrtoint ptr %r1201 to i64
  %r1203 = call ptr @bs_list_push(ptr %r1198, i64 %r1202)
  store ptr %r1203, ptr %r1155
  %r1204 = load ptr, ptr %r5
  %r1205 = load ptr, ptr %r1197
  %r1206 = getelementptr inbounds i8, ptr %r1205, i64 24
  %r1207 = load i64, ptr %r1206
  %r1208 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1204, i64 %r1207)
  store i64 %r1208, ptr %r28
  %r1210 = load i64, ptr %r28
  %r1211 = load i64, ptr %r10
  %r1212 = icmp slt i64 %r1210, %r1211
  store i1 %r1212, ptr %r1209
  br i1 %r1212, label %sc_rhs_252, label %sc_end_253
sc_rhs_252:
  %r1213 = load ptr, ptr %r5
  %r1214 = load i64, ptr %r28
  %r1215 = getelementptr inbounds i8, ptr %r1213, i64 24
  %r1216 = load ptr, ptr %r1215
  %r1217 = getelementptr inbounds i64, ptr %r1216, i64 %r1214
  %r1218 = load i64, ptr %r1217
  %r1219 = inttoptr i64 %r1218 to ptr
  %r1220 = getelementptr inbounds i8, ptr %r1219, i64 24
  %r1221 = load ptr, ptr %r1220
  %r1222 = call i8 @bs_str_eq(ptr %r1221, ptr @.str_19)
  %r1223 = icmp ne i8 %r1222, 0
  store i1 %r1223, ptr %r1209
  br label %sc_end_253
sc_end_253:
  %r1224 = load i1, ptr %r1209
  store i64 0, ptr %r1225
  br i1 %r1224, label %if_t_254, label %if_e_255
if_t_254:
  %r1226 = load ptr, ptr %r5
  %r1227 = load i64, ptr %r28
  %r1228 = add i64 %r1227, 1
  %r1229 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1226, i64 %r1228)
  store i64 %r1229, ptr %r28
  store i64 0, ptr %r1225
  br label %if_x_256
if_e_255:
  br label %w_e_249
if_x_256:
  %r1230 = load i64, ptr %r1225
  %r1231 = load ptr, ptr %r1197
  call void @bs_dec_rc(ptr %r1231)
  br label %w_c_247
w_e_249:
  %r1233 = load i64, ptr %r28
  %r1234 = load i64, ptr %r10
  %r1235 = icmp slt i64 %r1233, %r1234
  store i1 %r1235, ptr %r1232
  br i1 %r1235, label %sc_rhs_257, label %sc_end_258
sc_rhs_257:
  %r1236 = load ptr, ptr %r5
  %r1237 = load i64, ptr %r28
  %r1238 = getelementptr inbounds i8, ptr %r1236, i64 24
  %r1239 = load ptr, ptr %r1238
  %r1240 = getelementptr inbounds i64, ptr %r1239, i64 %r1237
  %r1241 = load i64, ptr %r1240
  %r1242 = inttoptr i64 %r1241 to ptr
  %r1243 = getelementptr inbounds i8, ptr %r1242, i64 24
  %r1244 = load ptr, ptr %r1243
  %r1245 = call i8 @bs_str_eq(ptr %r1244, ptr @.str_10)
  %r1246 = icmp ne i8 %r1245, 0
  store i1 %r1246, ptr %r1232
  br label %sc_end_258
sc_end_258:
  %r1247 = load i1, ptr %r1232
  store i64 0, ptr %r1248
  br i1 %r1247, label %if_t_259, label %if_e_260
if_t_259:
  %r1249 = load i64, ptr %r28
  %r1250 = add i64 %r1249, 1
  store i64 %r1250, ptr %r28
  store i64 0, ptr %r1248
  br label %if_x_261
if_e_260:
  br label %if_x_261
if_x_261:
  %r1251 = load i64, ptr %r1248
  store i64 %r1251, ptr %r1172
  br label %if_x_246
if_e_245:
  br label %if_x_246
if_x_246:
  %r1252 = load i64, ptr %r1172
  %r1253 = load ptr, ptr %r1117
  %r1254 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1255 = load ptr, ptr %r1151
  call void @bs_inc_rc(ptr %r1255)
  %r1256 = getelementptr inbounds i8, ptr %r1254, i64 16
  store ptr %r1255, ptr %r1256
  %r1257 = load ptr, ptr %r1155
  call void @bs_inc_rc(ptr %r1257)
  %r1258 = getelementptr inbounds i8, ptr %r1254, i64 24
  store ptr %r1257, ptr %r1258
  call void @bs_inc_rc(ptr %r1254)
  %r1259 = ptrtoint ptr %r1254 to i64
  %r1260 = call ptr @bs_list_push(ptr %r1253, i64 %r1259)
  store ptr %r1260, ptr %r1117
  %r1261 = load ptr, ptr %r5
  %r1262 = load i64, ptr %r28
  %r1263 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1261, i64 %r1262)
  store i64 %r1263, ptr %r28
  %r1265 = load i64, ptr %r28
  %r1266 = load i64, ptr %r10
  %r1267 = icmp slt i64 %r1265, %r1266
  store i1 %r1267, ptr %r1264
  br i1 %r1267, label %sc_rhs_262, label %sc_end_263
sc_rhs_262:
  %r1268 = load ptr, ptr %r5
  %r1269 = load i64, ptr %r28
  %r1270 = getelementptr inbounds i8, ptr %r1268, i64 24
  %r1271 = load ptr, ptr %r1270
  %r1272 = getelementptr inbounds i64, ptr %r1271, i64 %r1269
  %r1273 = load i64, ptr %r1272
  %r1274 = inttoptr i64 %r1273 to ptr
  %r1275 = getelementptr inbounds i8, ptr %r1274, i64 24
  %r1276 = load ptr, ptr %r1275
  %r1277 = call i8 @bs_str_eq(ptr %r1276, ptr @.str_19)
  %r1278 = icmp ne i8 %r1277, 0
  store i1 %r1278, ptr %r1264
  br label %sc_end_263
sc_end_263:
  %r1279 = load i1, ptr %r1264
  store i64 0, ptr %r1280
  br i1 %r1279, label %if_t_264, label %if_e_265
if_t_264:
  %r1281 = load i64, ptr %r28
  %r1282 = add i64 %r1281, 1
  store i64 %r1282, ptr %r28
  store i64 0, ptr %r1280
  br label %if_x_266
if_e_265:
  br label %if_x_266
if_x_266:
  %r1283 = load i64, ptr %r1280
  %r1284 = load ptr, ptr %r1155
  call void @bs_dec_rc(ptr %r1284)
  %r1285 = load ptr, ptr %r1151
  call void @bs_dec_rc(ptr %r1285)
  br label %w_c_234
w_e_236:
  %r1287 = load i64, ptr %r28
  %r1288 = load i64, ptr %r10
  %r1289 = icmp slt i64 %r1287, %r1288
  store i1 %r1289, ptr %r1286
  br i1 %r1289, label %sc_rhs_267, label %sc_end_268
sc_rhs_267:
  %r1290 = load ptr, ptr %r5
  %r1291 = load i64, ptr %r28
  %r1292 = getelementptr inbounds i8, ptr %r1290, i64 24
  %r1293 = load ptr, ptr %r1292
  %r1294 = getelementptr inbounds i64, ptr %r1293, i64 %r1291
  %r1295 = load i64, ptr %r1294
  %r1296 = inttoptr i64 %r1295 to ptr
  %r1297 = getelementptr inbounds i8, ptr %r1296, i64 24
  %r1298 = load ptr, ptr %r1297
  %r1299 = call i8 @bs_str_eq(ptr %r1298, ptr @.str_25)
  %r1300 = icmp ne i8 %r1299, 0
  store i1 %r1300, ptr %r1286
  br label %sc_end_268
sc_end_268:
  %r1301 = load i1, ptr %r1286
  store i64 0, ptr %r1302
  br i1 %r1301, label %if_t_269, label %if_e_270
if_t_269:
  %r1303 = load i64, ptr %r28
  %r1304 = add i64 %r1303, 1
  store i64 %r1304, ptr %r28
  store i64 0, ptr %r1302
  br label %if_x_271
if_e_270:
  br label %if_x_271
if_x_271:
  %r1305 = load i64, ptr %r1302
  %r1306 = load ptr, ptr %r19
  %r1307 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1308 = load i1, ptr %r653
  %r1309 = getelementptr inbounds i8, ptr %r1307, i64 16
  store i1 %r1308, ptr %r1309
  %r1310 = load ptr, ptr %r987
  call void @bs_inc_rc(ptr %r1310)
  %r1311 = getelementptr inbounds i8, ptr %r1307, i64 24
  store ptr %r1310, ptr %r1311
  %r1312 = load ptr, ptr %r993
  call void @bs_inc_rc(ptr %r1312)
  %r1313 = getelementptr inbounds i8, ptr %r1307, i64 32
  store ptr %r1312, ptr %r1313
  %r1314 = load ptr, ptr %r1117
  call void @bs_inc_rc(ptr %r1314)
  %r1315 = getelementptr inbounds i8, ptr %r1307, i64 40
  store ptr %r1314, ptr %r1315
  call void @bs_inc_rc(ptr %r1307)
  %r1316 = ptrtoint ptr %r1307 to i64
  %r1317 = call ptr @bs_list_push(ptr %r1306, i64 %r1316)
  store ptr %r1317, ptr %r19
  br label %w_c_1
if_e_207:
  br label %if_x_208
if_x_208:
  %r1318 = load i64, ptr %r976
  %r1319 = load ptr, ptr %r683
  %r1320 = call i8 @bs_str_eq(ptr %r1319, ptr @.str_69)
  %r1321 = icmp ne i8 %r1320, 0
  store i64 0, ptr %r1322
  br i1 %r1321, label %if_t_272, label %if_e_273
if_t_272:
  %r1323 = load i64, ptr %r28
  %r1324 = add i64 %r1323, 1
  store i64 %r1324, ptr %r28
  %r1326 = load i64, ptr %r28
  %r1327 = load i64, ptr %r10
  %r1328 = icmp slt i64 %r1326, %r1327
  store i1 %r1328, ptr %r1325
  br i1 %r1328, label %sc_rhs_275, label %sc_end_276
sc_rhs_275:
  %r1330 = load ptr, ptr %r5
  %r1331 = load i64, ptr %r28
  %r1332 = getelementptr inbounds i8, ptr %r1330, i64 24
  %r1333 = load ptr, ptr %r1332
  %r1334 = getelementptr inbounds i64, ptr %r1333, i64 %r1331
  %r1335 = load i64, ptr %r1334
  %r1336 = inttoptr i64 %r1335 to ptr
  %r1337 = getelementptr inbounds i8, ptr %r1336, i64 16
  %r1338 = load ptr, ptr %r1337
  store i1 false, ptr %r1339
  %r1340 = icmp eq ptr %r1338, @.str_70
  br i1 %r1340, label %eqg_s_277, label %eqg_c_278
eqg_s_277:
  store i1 true, ptr %r1339
  br label %eqg_x_280
eqg_c_278:
  %r1341 = icmp eq ptr %r1338, null
  %r1342 = icmp eq ptr @.str_70, null
  %r1343 = or i1 %r1341, %r1342
  br i1 %r1343, label %eqg_x_280, label %eqg_d_279
eqg_d_279:
  %r1344 = getelementptr inbounds i8, ptr %r1338, i64 16
  %r1345 = load i64, ptr %r1344
  %r1346 = getelementptr inbounds i8, ptr @.str_70, i64 16
  %r1347 = load i64, ptr %r1346
  %r1348 = icmp eq i64 %r1345, %r1347
  store i1 %r1348, ptr %r1339
  br label %eqg_x_280
eqg_x_280:
  %r1349 = load i1, ptr %r1339
  store i1 %r1349, ptr %r1329
  br i1 %r1349, label %sc_end_282, label %sc_rhs_281
sc_rhs_281:
  %r1350 = load ptr, ptr %r5
  %r1351 = load i64, ptr %r28
  %r1352 = getelementptr inbounds i8, ptr %r1350, i64 24
  %r1353 = load ptr, ptr %r1352
  %r1354 = getelementptr inbounds i64, ptr %r1353, i64 %r1351
  %r1355 = load i64, ptr %r1354
  %r1356 = inttoptr i64 %r1355 to ptr
  %r1357 = getelementptr inbounds i8, ptr %r1356, i64 24
  %r1358 = load ptr, ptr %r1357
  %r1359 = call i8 @bs_str_eq(ptr %r1358, ptr @.str_71)
  %r1360 = icmp ne i8 %r1359, 0
  store i1 %r1360, ptr %r1329
  br label %sc_end_282
sc_end_282:
  %r1361 = load i1, ptr %r1329
  store i1 %r1361, ptr %r1325
  br label %sc_end_276
sc_end_276:
  %r1362 = load i1, ptr %r1325
  store i64 0, ptr %r1363
  br i1 %r1362, label %if_t_283, label %if_e_284
if_t_283:
  %r1364 = load i64, ptr %r28
  %r1365 = add i64 %r1364, 1
  store i64 %r1365, ptr %r28
  store i64 0, ptr %r1363
  br label %if_x_285
if_e_284:
  br label %if_x_285
if_x_285:
  %r1366 = load i64, ptr %r1363
  %r1368 = load i64, ptr %r28
  %r1369 = load i64, ptr %r10
  %r1370 = icmp slt i64 %r1368, %r1369
  store i1 %r1370, ptr %r1367
  br i1 %r1370, label %sc_rhs_286, label %sc_end_287
sc_rhs_286:
  %r1371 = load ptr, ptr %r5
  %r1372 = load i64, ptr %r28
  %r1373 = getelementptr inbounds i8, ptr %r1371, i64 24
  %r1374 = load ptr, ptr %r1373
  %r1375 = getelementptr inbounds i64, ptr %r1374, i64 %r1372
  %r1376 = load i64, ptr %r1375
  %r1377 = inttoptr i64 %r1376 to ptr
  %r1378 = getelementptr inbounds i8, ptr %r1377, i64 24
  %r1379 = load ptr, ptr %r1378
  %r1380 = call i8 @bs_str_eq(ptr %r1379, ptr @.str_72)
  %r1381 = icmp ne i8 %r1380, 0
  store i1 %r1381, ptr %r1367
  br label %sc_end_287
sc_end_287:
  %r1382 = load i1, ptr %r1367
  store i64 0, ptr %r1383
  br i1 %r1382, label %if_t_288, label %if_e_289
if_t_288:
  %r1384 = load i64, ptr %r28
  %r1385 = add i64 %r1384, 1
  store i64 %r1385, ptr %r28
  %r1386 = load ptr, ptr %r5
  %r1387 = load i64, ptr %r28
  %r1388 = getelementptr inbounds i8, ptr %r1386, i64 24
  %r1389 = load ptr, ptr %r1388
  %r1390 = getelementptr inbounds i64, ptr %r1389, i64 %r1387
  %r1391 = load i64, ptr %r1390
  %r1392 = inttoptr i64 %r1391 to ptr
  %r1393 = getelementptr inbounds i8, ptr %r1392, i64 24
  %r1394 = load ptr, ptr %r1393
  store ptr %r1394, ptr %r1395
  call void @bs_inc_rc(ptr %r1394)
  %r1396 = load i64, ptr %r28
  %r1397 = add i64 %r1396, 1
  store i64 %r1397, ptr %r28
  %r1399 = load i64, ptr %r28
  %r1400 = load i64, ptr %r10
  %r1401 = icmp slt i64 %r1399, %r1400
  store i1 %r1401, ptr %r1398
  br i1 %r1401, label %sc_rhs_291, label %sc_end_292
sc_rhs_291:
  %r1402 = load ptr, ptr %r5
  %r1403 = load i64, ptr %r28
  %r1404 = getelementptr inbounds i8, ptr %r1402, i64 24
  %r1405 = load ptr, ptr %r1404
  %r1406 = getelementptr inbounds i64, ptr %r1405, i64 %r1403
  %r1407 = load i64, ptr %r1406
  %r1408 = inttoptr i64 %r1407 to ptr
  %r1409 = getelementptr inbounds i8, ptr %r1408, i64 24
  %r1410 = load ptr, ptr %r1409
  %r1411 = call i8 @bs_str_eq(ptr %r1410, ptr @.str_9)
  %r1412 = icmp ne i8 %r1411, 0
  store i1 %r1412, ptr %r1398
  br label %sc_end_292
sc_end_292:
  %r1413 = load i1, ptr %r1398
  store i64 0, ptr %r1414
  br i1 %r1413, label %if_t_293, label %if_e_294
if_t_293:
  %r1415 = load i64, ptr %r28
  %r1416 = add i64 %r1415, 1
  store i64 %r1416, ptr %r28
  store i64 0, ptr %r1414
  br label %if_x_295
if_e_294:
  br label %if_x_295
if_x_295:
  %r1417 = load i64, ptr %r1414
  %r1418 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1418, ptr %r1419
  br label %w_c_296
w_c_296:
  %r1420 = load i64, ptr %r28
  %r1421 = load i64, ptr %r10
  %r1422 = icmp slt i64 %r1420, %r1421
  br i1 %r1422, label %w_b_297, label %w_e_298
w_b_297:
  %r1423 = load ptr, ptr %r5
  %r1424 = load i64, ptr %r28
  %r1425 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1423, i64 %r1424)
  store i64 %r1425, ptr %r28
  %r1427 = load i64, ptr %r28
  %r1428 = load i64, ptr %r10
  %r1429 = icmp sge i64 %r1427, %r1428
  store i1 %r1429, ptr %r1426
  br i1 %r1429, label %sc_end_300, label %sc_rhs_299
sc_rhs_299:
  %r1430 = load ptr, ptr %r5
  %r1431 = load i64, ptr %r28
  %r1432 = getelementptr inbounds i8, ptr %r1430, i64 24
  %r1433 = load ptr, ptr %r1432
  %r1434 = getelementptr inbounds i64, ptr %r1433, i64 %r1431
  %r1435 = load i64, ptr %r1434
  %r1436 = inttoptr i64 %r1435 to ptr
  %r1437 = getelementptr inbounds i8, ptr %r1436, i64 24
  %r1438 = load ptr, ptr %r1437
  %r1439 = call i8 @bs_str_eq(ptr %r1438, ptr @.str_10)
  %r1440 = icmp ne i8 %r1439, 0
  store i1 %r1440, ptr %r1426
  br label %sc_end_300
sc_end_300:
  %r1441 = load i1, ptr %r1426
  store i64 0, ptr %r1442
  br i1 %r1441, label %if_t_301, label %if_e_302
if_t_301:
  br label %w_e_298
if_e_302:
  br label %if_x_303
if_x_303:
  %r1443 = load i64, ptr %r1442
  %r1444 = load ptr, ptr %r5
  %r1445 = load i64, ptr %r28
  %r1446 = getelementptr inbounds i8, ptr %r1444, i64 24
  %r1447 = load ptr, ptr %r1446
  %r1448 = getelementptr inbounds i64, ptr %r1447, i64 %r1445
  %r1449 = load i64, ptr %r1448
  %r1450 = inttoptr i64 %r1449 to ptr
  %r1451 = getelementptr inbounds i8, ptr %r1450, i64 24
  %r1452 = load ptr, ptr %r1451
  store ptr %r1452, ptr %r1453
  call void @bs_inc_rc(ptr %r1452)
  %r1454 = load i64, ptr %r28
  %r1455 = add i64 %r1454, 1
  store i64 %r1455, ptr %r28
  %r1457 = load i64, ptr %r28
  %r1458 = load i64, ptr %r10
  %r1459 = icmp slt i64 %r1457, %r1458
  store i1 %r1459, ptr %r1456
  br i1 %r1459, label %sc_rhs_304, label %sc_end_305
sc_rhs_304:
  %r1460 = load ptr, ptr %r5
  %r1461 = load i64, ptr %r28
  %r1462 = getelementptr inbounds i8, ptr %r1460, i64 24
  %r1463 = load ptr, ptr %r1462
  %r1464 = getelementptr inbounds i64, ptr %r1463, i64 %r1461
  %r1465 = load i64, ptr %r1464
  %r1466 = inttoptr i64 %r1465 to ptr
  %r1467 = getelementptr inbounds i8, ptr %r1466, i64 24
  %r1468 = load ptr, ptr %r1467
  %r1469 = call i8 @bs_str_eq(ptr %r1468, ptr @.str_30)
  %r1470 = icmp ne i8 %r1469, 0
  store i1 %r1470, ptr %r1456
  br label %sc_end_305
sc_end_305:
  %r1471 = load i1, ptr %r1456
  store i64 0, ptr %r1472
  br i1 %r1471, label %if_t_306, label %if_e_307
if_t_306:
  %r1473 = load i64, ptr %r28
  %r1474 = add i64 %r1473, 1
  store i64 %r1474, ptr %r28
  store i64 0, ptr %r1472
  br label %if_x_308
if_e_307:
  br label %if_x_308
if_x_308:
  %r1475 = load i64, ptr %r1472
  %r1476 = load ptr, ptr %r5
  %r1477 = load i64, ptr %r28
  %r1478 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1476, i64 %r1477)
  store ptr %r1478, ptr %r1479
  %r1480 = load ptr, ptr %r1419
  %r1481 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1482 = load ptr, ptr %r1453
  call void @bs_inc_rc(ptr %r1482)
  %r1483 = getelementptr inbounds i8, ptr %r1481, i64 16
  store ptr %r1482, ptr %r1483
  %r1484 = load ptr, ptr %r1479
  %r1485 = getelementptr inbounds i8, ptr %r1484, i64 16
  %r1486 = load ptr, ptr %r1485
  call void @bs_inc_rc(ptr %r1486)
  %r1487 = getelementptr inbounds i8, ptr %r1481, i64 24
  store ptr %r1486, ptr %r1487
  call void @bs_inc_rc(ptr %r1481)
  %r1488 = ptrtoint ptr %r1481 to i64
  %r1489 = call ptr @bs_list_push(ptr %r1480, i64 %r1488)
  store ptr %r1489, ptr %r1419
  %r1490 = load ptr, ptr %r5
  %r1491 = load ptr, ptr %r1479
  %r1492 = getelementptr inbounds i8, ptr %r1491, i64 24
  %r1493 = load i64, ptr %r1492
  %r1494 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1490, i64 %r1493)
  store i64 %r1494, ptr %r28
  %r1496 = load i64, ptr %r28
  %r1497 = load i64, ptr %r10
  %r1498 = icmp slt i64 %r1496, %r1497
  store i1 %r1498, ptr %r1495
  br i1 %r1498, label %sc_rhs_309, label %sc_end_310
sc_rhs_309:
  %r1499 = load ptr, ptr %r5
  %r1500 = load i64, ptr %r28
  %r1501 = getelementptr inbounds i8, ptr %r1499, i64 24
  %r1502 = load ptr, ptr %r1501
  %r1503 = getelementptr inbounds i64, ptr %r1502, i64 %r1500
  %r1504 = load i64, ptr %r1503
  %r1505 = inttoptr i64 %r1504 to ptr
  %r1506 = getelementptr inbounds i8, ptr %r1505, i64 24
  %r1507 = load ptr, ptr %r1506
  %r1508 = call i8 @bs_str_eq(ptr %r1507, ptr @.str_19)
  %r1509 = icmp ne i8 %r1508, 0
  store i1 %r1509, ptr %r1495
  br label %sc_end_310
sc_end_310:
  %r1510 = load i1, ptr %r1495
  store i64 0, ptr %r1511
  br i1 %r1510, label %if_t_311, label %if_e_312
if_t_311:
  %r1512 = load i64, ptr %r28
  %r1513 = add i64 %r1512, 1
  store i64 %r1513, ptr %r28
  store i64 0, ptr %r1511
  br label %if_x_313
if_e_312:
  br label %if_x_313
if_x_313:
  %r1514 = load i64, ptr %r1511
  %r1515 = load ptr, ptr %r1479
  call void @bs_dec_rc(ptr %r1515)
  %r1516 = load ptr, ptr %r1453
  call void @bs_dec_rc(ptr %r1516)
  br label %w_c_296
w_e_298:
  %r1518 = load i64, ptr %r28
  %r1519 = load i64, ptr %r10
  %r1520 = icmp slt i64 %r1518, %r1519
  store i1 %r1520, ptr %r1517
  br i1 %r1520, label %sc_rhs_314, label %sc_end_315
sc_rhs_314:
  %r1521 = load ptr, ptr %r5
  %r1522 = load i64, ptr %r28
  %r1523 = getelementptr inbounds i8, ptr %r1521, i64 24
  %r1524 = load ptr, ptr %r1523
  %r1525 = getelementptr inbounds i64, ptr %r1524, i64 %r1522
  %r1526 = load i64, ptr %r1525
  %r1527 = inttoptr i64 %r1526 to ptr
  %r1528 = getelementptr inbounds i8, ptr %r1527, i64 24
  %r1529 = load ptr, ptr %r1528
  %r1530 = call i8 @bs_str_eq(ptr %r1529, ptr @.str_10)
  %r1531 = icmp ne i8 %r1530, 0
  store i1 %r1531, ptr %r1517
  br label %sc_end_315
sc_end_315:
  %r1532 = load i1, ptr %r1517
  store i64 0, ptr %r1533
  br i1 %r1532, label %if_t_316, label %if_e_317
if_t_316:
  %r1534 = load i64, ptr %r28
  %r1535 = add i64 %r1534, 1
  store i64 %r1535, ptr %r28
  store i64 0, ptr %r1533
  br label %if_x_318
if_e_317:
  br label %if_x_318
if_x_318:
  %r1536 = load i64, ptr %r1533
  store ptr @.str_8, ptr %r1537
  %r1539 = load i64, ptr %r28
  %r1540 = load i64, ptr %r10
  %r1541 = icmp slt i64 %r1539, %r1540
  store i1 %r1541, ptr %r1538
  br i1 %r1541, label %sc_rhs_319, label %sc_end_320
sc_rhs_319:
  %r1542 = load ptr, ptr %r5
  %r1543 = load i64, ptr %r28
  %r1544 = getelementptr inbounds i8, ptr %r1542, i64 24
  %r1545 = load ptr, ptr %r1544
  %r1546 = getelementptr inbounds i64, ptr %r1545, i64 %r1543
  %r1547 = load i64, ptr %r1546
  %r1548 = inttoptr i64 %r1547 to ptr
  %r1549 = getelementptr inbounds i8, ptr %r1548, i64 24
  %r1550 = load ptr, ptr %r1549
  %r1551 = call i8 @bs_str_eq(ptr %r1550, ptr @.str_73)
  %r1552 = icmp ne i8 %r1551, 0
  store i1 %r1552, ptr %r1538
  br label %sc_end_320
sc_end_320:
  %r1553 = load i1, ptr %r1538
  store i64 0, ptr %r1554
  br i1 %r1553, label %if_t_321, label %if_e_322
if_t_321:
  %r1555 = load ptr, ptr %r5
  %r1556 = load i64, ptr %r28
  %r1557 = add i64 %r1556, 1
  %r1558 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1555, i64 %r1557)
  store ptr %r1558, ptr %r1559
  %r1560 = load ptr, ptr %r1559
  %r1561 = getelementptr inbounds i8, ptr %r1560, i64 16
  %r1562 = load ptr, ptr %r1561
  call void @bs_inc_rc(ptr %r1562)
  store ptr %r1562, ptr %r1537
  %r1563 = load ptr, ptr %r1559
  %r1564 = getelementptr inbounds i8, ptr %r1563, i64 24
  %r1565 = load i64, ptr %r1564
  store i64 %r1565, ptr %r28
  %r1566 = load ptr, ptr %r1559
  call void @bs_dec_rc(ptr %r1566)
  store i64 0, ptr %r1554
  br label %if_x_323
if_e_322:
  br label %if_x_323
if_x_323:
  %r1567 = load i64, ptr %r1554
  %r1568 = load ptr, ptr %r27
  %r1569 = call ptr @bs_alloc(i32 6, i32 7, i64 56)
  %r1570 = load i1, ptr %r653
  %r1571 = getelementptr inbounds i8, ptr %r1569, i64 16
  store i1 %r1570, ptr %r1571
  %r1572 = getelementptr inbounds i8, ptr %r1569, i64 24
  store i1 false, ptr %r1572
  %r1573 = load ptr, ptr %r1395
  call void @bs_inc_rc(ptr %r1573)
  %r1574 = getelementptr inbounds i8, ptr %r1569, i64 32
  store ptr %r1573, ptr %r1574
  %r1575 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r1575)
  %r1576 = getelementptr inbounds i8, ptr %r1569, i64 40
  store ptr %r1575, ptr %r1576
  %r1577 = load ptr, ptr %r1419
  call void @bs_inc_rc(ptr %r1577)
  %r1578 = getelementptr inbounds i8, ptr %r1569, i64 48
  store ptr %r1577, ptr %r1578
  %r1579 = load ptr, ptr %r1537
  call void @bs_inc_rc(ptr %r1579)
  %r1580 = getelementptr inbounds i8, ptr %r1569, i64 56
  store ptr %r1579, ptr %r1580
  %r1581 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r1581)
  %r1582 = getelementptr inbounds i8, ptr %r1569, i64 64
  store ptr %r1581, ptr %r1582
  call void @bs_inc_rc(ptr %r1569)
  %r1583 = ptrtoint ptr %r1569 to i64
  %r1584 = call ptr @bs_list_push(ptr %r1568, i64 %r1583)
  store ptr %r1584, ptr %r27
  br label %w_c_1
if_e_289:
  br label %if_x_290
if_x_290:
  %r1585 = load i64, ptr %r1383
  br label %w_c_1
if_e_273:
  br label %if_x_274
if_x_274:
  %r1586 = load i64, ptr %r1322
  store i1 false, ptr %r1587
  %r1588 = load ptr, ptr %r683
  %r1589 = call i8 @bs_str_eq(ptr %r1588, ptr @.str_74)
  %r1590 = icmp ne i8 %r1589, 0
  store i64 0, ptr %r1591
  br i1 %r1590, label %if_t_324, label %if_e_325
if_t_324:
  store i1 true, ptr %r1587
  %r1592 = load i64, ptr %r28
  %r1593 = add i64 %r1592, 1
  store i64 %r1593, ptr %r28
  %r1595 = load i64, ptr %r28
  %r1596 = load i64, ptr %r10
  %r1597 = icmp slt i64 %r1595, %r1596
  store i1 %r1597, ptr %r1594
  br i1 %r1597, label %sc_rhs_327, label %sc_end_328
sc_rhs_327:
  %r1599 = load ptr, ptr %r5
  %r1600 = load i64, ptr %r28
  %r1601 = getelementptr inbounds i8, ptr %r1599, i64 24
  %r1602 = load ptr, ptr %r1601
  %r1603 = getelementptr inbounds i64, ptr %r1602, i64 %r1600
  %r1604 = load i64, ptr %r1603
  %r1605 = inttoptr i64 %r1604 to ptr
  %r1606 = getelementptr inbounds i8, ptr %r1605, i64 16
  %r1607 = load ptr, ptr %r1606
  store i1 false, ptr %r1608
  %r1609 = icmp eq ptr %r1607, @.str_70
  br i1 %r1609, label %eqg_s_329, label %eqg_c_330
eqg_s_329:
  store i1 true, ptr %r1608
  br label %eqg_x_332
eqg_c_330:
  %r1610 = icmp eq ptr %r1607, null
  %r1611 = icmp eq ptr @.str_70, null
  %r1612 = or i1 %r1610, %r1611
  br i1 %r1612, label %eqg_x_332, label %eqg_d_331
eqg_d_331:
  %r1613 = getelementptr inbounds i8, ptr %r1607, i64 16
  %r1614 = load i64, ptr %r1613
  %r1615 = getelementptr inbounds i8, ptr @.str_70, i64 16
  %r1616 = load i64, ptr %r1615
  %r1617 = icmp eq i64 %r1614, %r1616
  store i1 %r1617, ptr %r1608
  br label %eqg_x_332
eqg_x_332:
  %r1618 = load i1, ptr %r1608
  store i1 %r1618, ptr %r1598
  br i1 %r1618, label %sc_end_334, label %sc_rhs_333
sc_rhs_333:
  %r1619 = load ptr, ptr %r5
  %r1620 = load i64, ptr %r28
  %r1621 = getelementptr inbounds i8, ptr %r1619, i64 24
  %r1622 = load ptr, ptr %r1621
  %r1623 = getelementptr inbounds i64, ptr %r1622, i64 %r1620
  %r1624 = load i64, ptr %r1623
  %r1625 = inttoptr i64 %r1624 to ptr
  %r1626 = getelementptr inbounds i8, ptr %r1625, i64 24
  %r1627 = load ptr, ptr %r1626
  %r1628 = call i8 @bs_str_eq(ptr %r1627, ptr @.str_71)
  %r1629 = icmp ne i8 %r1628, 0
  store i1 %r1629, ptr %r1598
  br label %sc_end_334
sc_end_334:
  %r1630 = load i1, ptr %r1598
  store i1 %r1630, ptr %r1594
  br label %sc_end_328
sc_end_328:
  %r1631 = load i1, ptr %r1594
  store i64 0, ptr %r1632
  br i1 %r1631, label %if_t_335, label %if_e_336
if_t_335:
  %r1633 = load i64, ptr %r28
  %r1634 = add i64 %r1633, 1
  store i64 %r1634, ptr %r28
  store i64 0, ptr %r1632
  br label %if_x_337
if_e_336:
  br label %if_x_337
if_x_337:
  %r1635 = load i64, ptr %r1632
  %r1636 = load i64, ptr %r28
  %r1637 = load i64, ptr %r10
  %r1638 = icmp slt i64 %r1636, %r1637
  store i64 0, ptr %r1639
  br i1 %r1638, label %if_t_338, label %if_e_339
if_t_338:
  %r1640 = load ptr, ptr %r5
  %r1641 = load i64, ptr %r28
  %r1642 = getelementptr inbounds i8, ptr %r1640, i64 24
  %r1643 = load ptr, ptr %r1642
  %r1644 = getelementptr inbounds i64, ptr %r1643, i64 %r1641
  %r1645 = load i64, ptr %r1644
  %r1646 = inttoptr i64 %r1645 to ptr
  %r1647 = getelementptr inbounds i8, ptr %r1646, i64 24
  %r1648 = load ptr, ptr %r1647
  call void @bs_inc_rc(ptr %r1648)
  store ptr %r1648, ptr %r683
  store i64 0, ptr %r1639
  br label %if_x_340
if_e_339:
  br label %if_x_340
if_x_340:
  %r1649 = load i64, ptr %r1639
  store i64 %r1649, ptr %r1591
  br label %if_x_326
if_e_325:
  br label %if_x_326
if_x_326:
  %r1650 = load i64, ptr %r1591
  %r1652 = load ptr, ptr %r683
  %r1653 = call i8 @bs_str_eq(ptr %r1652, ptr @.str_75)
  %r1654 = icmp ne i8 %r1653, 0
  store i1 %r1654, ptr %r1651
  br i1 %r1654, label %sc_rhs_341, label %sc_end_342
sc_rhs_341:
  %r1655 = load i64, ptr %r28
  %r1656 = add i64 %r1655, 1
  %r1657 = load i64, ptr %r10
  %r1658 = icmp slt i64 %r1656, %r1657
  store i1 %r1658, ptr %r1651
  br label %sc_end_342
sc_end_342:
  %r1659 = load i1, ptr %r1651
  store i64 0, ptr %r1660
  br i1 %r1659, label %if_t_343, label %if_e_344
if_t_343:
  %r1661 = load ptr, ptr %r5
  %r1662 = load i64, ptr %r28
  %r1663 = add i64 %r1662, 1
  %r1664 = getelementptr inbounds i8, ptr %r1661, i64 24
  %r1665 = load ptr, ptr %r1664
  %r1666 = getelementptr inbounds i64, ptr %r1665, i64 %r1663
  %r1667 = load i64, ptr %r1666
  %r1668 = inttoptr i64 %r1667 to ptr
  %r1669 = getelementptr inbounds i8, ptr %r1668, i64 24
  %r1670 = load ptr, ptr %r1669
  store ptr %r1670, ptr %r1671
  call void @bs_inc_rc(ptr %r1670)
  %r1672 = load ptr, ptr %r5
  %r1673 = load i64, ptr %r28
  %r1674 = add i64 %r1673, 2
  %r1675 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1672, i64 %r1674)
  store i64 %r1675, ptr %r28
  %r1677 = load i64, ptr %r28
  %r1678 = load i64, ptr %r10
  %r1679 = icmp slt i64 %r1677, %r1678
  store i1 %r1679, ptr %r1676
  br i1 %r1679, label %sc_rhs_346, label %sc_end_347
sc_rhs_346:
  %r1680 = load ptr, ptr %r5
  %r1681 = load i64, ptr %r28
  %r1682 = getelementptr inbounds i8, ptr %r1680, i64 24
  %r1683 = load ptr, ptr %r1682
  %r1684 = getelementptr inbounds i64, ptr %r1683, i64 %r1681
  %r1685 = load i64, ptr %r1684
  %r1686 = inttoptr i64 %r1685 to ptr
  %r1687 = getelementptr inbounds i8, ptr %r1686, i64 24
  %r1688 = load ptr, ptr %r1687
  %r1689 = call i8 @bs_str_eq(ptr %r1688, ptr @.str_17)
  %r1690 = icmp ne i8 %r1689, 0
  store i1 %r1690, ptr %r1676
  br label %sc_end_347
sc_end_347:
  %r1691 = load i1, ptr %r1676
  store i64 0, ptr %r1692
  br i1 %r1691, label %if_t_348, label %if_e_349
if_t_348:
  %r1693 = load i64, ptr %r28
  %r1694 = add i64 %r1693, 1
  store i64 %r1694, ptr %r28
  store i64 0, ptr %r1692
  br label %if_x_350
if_e_349:
  br label %if_x_350
if_x_350:
  %r1695 = load i64, ptr %r1692
  %r1696 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1696, ptr %r1697
  br label %w_c_351
w_c_351:
  %r1698 = load i64, ptr %r28
  %r1699 = load i64, ptr %r10
  %r1700 = icmp slt i64 %r1698, %r1699
  br i1 %r1700, label %w_b_352, label %w_e_353
w_b_352:
  %r1701 = load ptr, ptr %r5
  %r1702 = load i64, ptr %r28
  %r1703 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1701, i64 %r1702)
  store i64 %r1703, ptr %r28
  %r1705 = load i64, ptr %r28
  %r1706 = load i64, ptr %r10
  %r1707 = icmp sge i64 %r1705, %r1706
  store i1 %r1707, ptr %r1704
  br i1 %r1707, label %sc_end_355, label %sc_rhs_354
sc_rhs_354:
  %r1708 = load ptr, ptr %r5
  %r1709 = load i64, ptr %r28
  %r1710 = getelementptr inbounds i8, ptr %r1708, i64 24
  %r1711 = load ptr, ptr %r1710
  %r1712 = getelementptr inbounds i64, ptr %r1711, i64 %r1709
  %r1713 = load i64, ptr %r1712
  %r1714 = inttoptr i64 %r1713 to ptr
  %r1715 = getelementptr inbounds i8, ptr %r1714, i64 24
  %r1716 = load ptr, ptr %r1715
  %r1717 = call i8 @bs_str_eq(ptr %r1716, ptr @.str_25)
  %r1718 = icmp ne i8 %r1717, 0
  store i1 %r1718, ptr %r1704
  br label %sc_end_355
sc_end_355:
  %r1719 = load i1, ptr %r1704
  store i64 0, ptr %r1720
  br i1 %r1719, label %if_t_356, label %if_e_357
if_t_356:
  br label %w_e_353
if_e_357:
  br label %if_x_358
if_x_358:
  %r1721 = load i64, ptr %r1720
  %r1723 = load ptr, ptr %r5
  %r1724 = load i64, ptr %r28
  %r1725 = getelementptr inbounds i8, ptr %r1723, i64 24
  %r1726 = load ptr, ptr %r1725
  %r1727 = getelementptr inbounds i64, ptr %r1726, i64 %r1724
  %r1728 = load i64, ptr %r1727
  %r1729 = inttoptr i64 %r1728 to ptr
  %r1730 = getelementptr inbounds i8, ptr %r1729, i64 24
  %r1731 = load ptr, ptr %r1730
  %r1732 = call i8 @bs_str_eq(ptr %r1731, ptr @.str_72)
  %r1733 = icmp ne i8 %r1732, 0
  store i1 %r1733, ptr %r1722
  br i1 %r1733, label %sc_rhs_359, label %sc_end_360
sc_rhs_359:
  %r1734 = load i64, ptr %r28
  %r1735 = add i64 %r1734, 1
  %r1736 = load i64, ptr %r10
  %r1737 = icmp slt i64 %r1735, %r1736
  store i1 %r1737, ptr %r1722
  br label %sc_end_360
sc_end_360:
  %r1738 = load i1, ptr %r1722
  store i64 0, ptr %r1739
  br i1 %r1738, label %if_t_361, label %if_e_362
if_t_361:
  %r1740 = load ptr, ptr %r5
  %r1741 = load i64, ptr %r28
  %r1742 = add i64 %r1741, 1
  %r1743 = getelementptr inbounds i8, ptr %r1740, i64 24
  %r1744 = load ptr, ptr %r1743
  %r1745 = getelementptr inbounds i64, ptr %r1744, i64 %r1742
  %r1746 = load i64, ptr %r1745
  %r1747 = inttoptr i64 %r1746 to ptr
  %r1748 = getelementptr inbounds i8, ptr %r1747, i64 24
  %r1749 = load ptr, ptr %r1748
  store ptr %r1749, ptr %r1750
  call void @bs_inc_rc(ptr %r1749)
  %r1751 = load ptr, ptr %r5
  %r1752 = load i64, ptr %r28
  %r1753 = add i64 %r1752, 2
  %r1754 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1751, i64 %r1753)
  store i64 %r1754, ptr %r28
  %r1756 = load i64, ptr %r28
  %r1757 = load i64, ptr %r10
  %r1758 = icmp slt i64 %r1756, %r1757
  store i1 %r1758, ptr %r1755
  br i1 %r1758, label %sc_rhs_364, label %sc_end_365
sc_rhs_364:
  %r1759 = load ptr, ptr %r5
  %r1760 = load i64, ptr %r28
  %r1761 = getelementptr inbounds i8, ptr %r1759, i64 24
  %r1762 = load ptr, ptr %r1761
  %r1763 = getelementptr inbounds i64, ptr %r1762, i64 %r1760
  %r1764 = load i64, ptr %r1763
  %r1765 = inttoptr i64 %r1764 to ptr
  %r1766 = getelementptr inbounds i8, ptr %r1765, i64 24
  %r1767 = load ptr, ptr %r1766
  %r1768 = call i8 @bs_str_eq(ptr %r1767, ptr @.str_9)
  %r1769 = icmp ne i8 %r1768, 0
  store i1 %r1769, ptr %r1755
  br label %sc_end_365
sc_end_365:
  %r1770 = load i1, ptr %r1755
  store i64 0, ptr %r1771
  br i1 %r1770, label %if_t_366, label %if_e_367
if_t_366:
  %r1772 = load i64, ptr %r28
  %r1773 = add i64 %r1772, 1
  store i64 %r1773, ptr %r28
  store i64 0, ptr %r1771
  br label %if_x_368
if_e_367:
  br label %if_x_368
if_x_368:
  %r1774 = load i64, ptr %r1771
  %r1775 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1775, ptr %r1776
  br label %w_c_369
w_c_369:
  %r1777 = load i64, ptr %r28
  %r1778 = load i64, ptr %r10
  %r1779 = icmp slt i64 %r1777, %r1778
  br i1 %r1779, label %w_b_370, label %w_e_371
w_b_370:
  %r1780 = load ptr, ptr %r5
  %r1781 = load i64, ptr %r28
  %r1782 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1780, i64 %r1781)
  store i64 %r1782, ptr %r28
  %r1784 = load i64, ptr %r28
  %r1785 = load i64, ptr %r10
  %r1786 = icmp sge i64 %r1784, %r1785
  store i1 %r1786, ptr %r1783
  br i1 %r1786, label %sc_end_373, label %sc_rhs_372
sc_rhs_372:
  %r1787 = load ptr, ptr %r5
  %r1788 = load i64, ptr %r28
  %r1789 = getelementptr inbounds i8, ptr %r1787, i64 24
  %r1790 = load ptr, ptr %r1789
  %r1791 = getelementptr inbounds i64, ptr %r1790, i64 %r1788
  %r1792 = load i64, ptr %r1791
  %r1793 = inttoptr i64 %r1792 to ptr
  %r1794 = getelementptr inbounds i8, ptr %r1793, i64 24
  %r1795 = load ptr, ptr %r1794
  %r1796 = call i8 @bs_str_eq(ptr %r1795, ptr @.str_10)
  %r1797 = icmp ne i8 %r1796, 0
  store i1 %r1797, ptr %r1783
  br label %sc_end_373
sc_end_373:
  %r1798 = load i1, ptr %r1783
  store i64 0, ptr %r1799
  br i1 %r1798, label %if_t_374, label %if_e_375
if_t_374:
  br label %w_e_371
if_e_375:
  br label %if_x_376
if_x_376:
  %r1800 = load i64, ptr %r1799
  %r1801 = load ptr, ptr %r5
  %r1802 = load i64, ptr %r28
  %r1803 = getelementptr inbounds i8, ptr %r1801, i64 24
  %r1804 = load ptr, ptr %r1803
  %r1805 = getelementptr inbounds i64, ptr %r1804, i64 %r1802
  %r1806 = load i64, ptr %r1805
  %r1807 = inttoptr i64 %r1806 to ptr
  %r1808 = getelementptr inbounds i8, ptr %r1807, i64 24
  %r1809 = load ptr, ptr %r1808
  store ptr %r1809, ptr %r1810
  call void @bs_inc_rc(ptr %r1809)
  %r1811 = load i64, ptr %r28
  %r1812 = add i64 %r1811, 1
  store i64 %r1812, ptr %r28
  store ptr @.str_76, ptr %r1813
  %r1815 = load i64, ptr %r28
  %r1816 = load i64, ptr %r10
  %r1817 = icmp slt i64 %r1815, %r1816
  store i1 %r1817, ptr %r1814
  br i1 %r1817, label %sc_rhs_377, label %sc_end_378
sc_rhs_377:
  %r1818 = load ptr, ptr %r5
  %r1819 = load i64, ptr %r28
  %r1820 = getelementptr inbounds i8, ptr %r1818, i64 24
  %r1821 = load ptr, ptr %r1820
  %r1822 = getelementptr inbounds i64, ptr %r1821, i64 %r1819
  %r1823 = load i64, ptr %r1822
  %r1824 = inttoptr i64 %r1823 to ptr
  %r1825 = getelementptr inbounds i8, ptr %r1824, i64 24
  %r1826 = load ptr, ptr %r1825
  %r1827 = call i8 @bs_str_eq(ptr %r1826, ptr @.str_30)
  %r1828 = icmp ne i8 %r1827, 0
  store i1 %r1828, ptr %r1814
  br label %sc_end_378
sc_end_378:
  %r1829 = load i1, ptr %r1814
  store i64 0, ptr %r1830
  br i1 %r1829, label %if_t_379, label %if_e_380
if_t_379:
  %r1831 = load ptr, ptr %r5
  %r1832 = load i64, ptr %r28
  %r1833 = add i64 %r1832, 1
  %r1834 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1831, i64 %r1833)
  store ptr %r1834, ptr %r1835
  %r1836 = load ptr, ptr %r1835
  %r1837 = getelementptr inbounds i8, ptr %r1836, i64 16
  %r1838 = load ptr, ptr %r1837
  call void @bs_inc_rc(ptr %r1838)
  store ptr %r1838, ptr %r1813
  %r1839 = load ptr, ptr %r5
  %r1840 = load ptr, ptr %r1835
  %r1841 = getelementptr inbounds i8, ptr %r1840, i64 24
  %r1842 = load i64, ptr %r1841
  %r1843 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1839, i64 %r1842)
  store i64 %r1843, ptr %r28
  %r1844 = load ptr, ptr %r1835
  call void @bs_dec_rc(ptr %r1844)
  store i64 0, ptr %r1830
  br label %if_x_381
if_e_380:
  %r1845 = load ptr, ptr %r5
  %r1846 = load i64, ptr %r28
  %r1847 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1845, i64 %r1846)
  store i64 %r1847, ptr %r28
  store i64 0, ptr %r1830
  br label %if_x_381
if_x_381:
  %r1848 = load i64, ptr %r1830
  %r1849 = load ptr, ptr %r1776
  %r1850 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1851 = load ptr, ptr %r1810
  call void @bs_inc_rc(ptr %r1851)
  %r1852 = getelementptr inbounds i8, ptr %r1850, i64 16
  store ptr %r1851, ptr %r1852
  %r1853 = load ptr, ptr %r1813
  call void @bs_inc_rc(ptr %r1853)
  %r1854 = getelementptr inbounds i8, ptr %r1850, i64 24
  store ptr %r1853, ptr %r1854
  call void @bs_inc_rc(ptr %r1850)
  %r1855 = ptrtoint ptr %r1850 to i64
  %r1856 = call ptr @bs_list_push(ptr %r1849, i64 %r1855)
  store ptr %r1856, ptr %r1776
  %r1858 = load i64, ptr %r28
  %r1859 = load i64, ptr %r10
  %r1860 = icmp slt i64 %r1858, %r1859
  store i1 %r1860, ptr %r1857
  br i1 %r1860, label %sc_rhs_382, label %sc_end_383
sc_rhs_382:
  %r1861 = load ptr, ptr %r5
  %r1862 = load i64, ptr %r28
  %r1863 = getelementptr inbounds i8, ptr %r1861, i64 24
  %r1864 = load ptr, ptr %r1863
  %r1865 = getelementptr inbounds i64, ptr %r1864, i64 %r1862
  %r1866 = load i64, ptr %r1865
  %r1867 = inttoptr i64 %r1866 to ptr
  %r1868 = getelementptr inbounds i8, ptr %r1867, i64 24
  %r1869 = load ptr, ptr %r1868
  %r1870 = call i8 @bs_str_eq(ptr %r1869, ptr @.str_19)
  %r1871 = icmp ne i8 %r1870, 0
  store i1 %r1871, ptr %r1857
  br label %sc_end_383
sc_end_383:
  %r1872 = load i1, ptr %r1857
  store i64 0, ptr %r1873
  br i1 %r1872, label %if_t_384, label %if_e_385
if_t_384:
  %r1874 = load i64, ptr %r28
  %r1875 = add i64 %r1874, 1
  store i64 %r1875, ptr %r28
  store i64 0, ptr %r1873
  br label %if_x_386
if_e_385:
  br label %if_x_386
if_x_386:
  %r1876 = load i64, ptr %r1873
  %r1877 = load ptr, ptr %r1810
  call void @bs_dec_rc(ptr %r1877)
  br label %w_c_369
w_e_371:
  %r1879 = load i64, ptr %r28
  %r1880 = load i64, ptr %r10
  %r1881 = icmp slt i64 %r1879, %r1880
  store i1 %r1881, ptr %r1878
  br i1 %r1881, label %sc_rhs_387, label %sc_end_388
sc_rhs_387:
  %r1882 = load ptr, ptr %r5
  %r1883 = load i64, ptr %r28
  %r1884 = getelementptr inbounds i8, ptr %r1882, i64 24
  %r1885 = load ptr, ptr %r1884
  %r1886 = getelementptr inbounds i64, ptr %r1885, i64 %r1883
  %r1887 = load i64, ptr %r1886
  %r1888 = inttoptr i64 %r1887 to ptr
  %r1889 = getelementptr inbounds i8, ptr %r1888, i64 24
  %r1890 = load ptr, ptr %r1889
  %r1891 = call i8 @bs_str_eq(ptr %r1890, ptr @.str_10)
  %r1892 = icmp ne i8 %r1891, 0
  store i1 %r1892, ptr %r1878
  br label %sc_end_388
sc_end_388:
  %r1893 = load i1, ptr %r1878
  store i64 0, ptr %r1894
  br i1 %r1893, label %if_t_389, label %if_e_390
if_t_389:
  %r1895 = load i64, ptr %r28
  %r1896 = add i64 %r1895, 1
  store i64 %r1896, ptr %r28
  store i64 0, ptr %r1894
  br label %if_x_391
if_e_390:
  br label %if_x_391
if_x_391:
  %r1897 = load i64, ptr %r1894
  store ptr @.str_8, ptr %r1898
  %r1900 = load i64, ptr %r28
  %r1901 = load i64, ptr %r10
  %r1902 = icmp slt i64 %r1900, %r1901
  store i1 %r1902, ptr %r1899
  br i1 %r1902, label %sc_rhs_392, label %sc_end_393
sc_rhs_392:
  %r1903 = load ptr, ptr %r5
  %r1904 = load i64, ptr %r28
  %r1905 = getelementptr inbounds i8, ptr %r1903, i64 24
  %r1906 = load ptr, ptr %r1905
  %r1907 = getelementptr inbounds i64, ptr %r1906, i64 %r1904
  %r1908 = load i64, ptr %r1907
  %r1909 = inttoptr i64 %r1908 to ptr
  %r1910 = getelementptr inbounds i8, ptr %r1909, i64 24
  %r1911 = load ptr, ptr %r1910
  %r1912 = call i8 @bs_str_eq(ptr %r1911, ptr @.str_73)
  %r1913 = icmp ne i8 %r1912, 0
  store i1 %r1913, ptr %r1899
  br label %sc_end_393
sc_end_393:
  %r1914 = load i1, ptr %r1899
  store i64 0, ptr %r1915
  br i1 %r1914, label %if_t_394, label %if_e_395
if_t_394:
  %r1916 = load ptr, ptr %r5
  %r1917 = load i64, ptr %r28
  %r1918 = add i64 %r1917, 1
  %r1919 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1916, i64 %r1918)
  store ptr %r1919, ptr %r1920
  %r1921 = load ptr, ptr %r1920
  %r1922 = getelementptr inbounds i8, ptr %r1921, i64 16
  %r1923 = load ptr, ptr %r1922
  call void @bs_inc_rc(ptr %r1923)
  store ptr %r1923, ptr %r1898
  %r1924 = load ptr, ptr %r1920
  %r1925 = getelementptr inbounds i8, ptr %r1924, i64 24
  %r1926 = load i64, ptr %r1925
  store i64 %r1926, ptr %r28
  %r1927 = load ptr, ptr %r1920
  call void @bs_dec_rc(ptr %r1927)
  store i64 0, ptr %r1915
  br label %if_x_396
if_e_395:
  br label %if_x_396
if_x_396:
  %r1928 = load i64, ptr %r1915
  %r1929 = load ptr, ptr %r1697
  %r1930 = call ptr @bs_alloc(i32 6, i32 3, i64 24)
  %r1931 = load ptr, ptr %r1750
  call void @bs_inc_rc(ptr %r1931)
  %r1932 = getelementptr inbounds i8, ptr %r1930, i64 16
  store ptr %r1931, ptr %r1932
  %r1933 = load ptr, ptr %r1776
  call void @bs_inc_rc(ptr %r1933)
  %r1934 = getelementptr inbounds i8, ptr %r1930, i64 24
  store ptr %r1933, ptr %r1934
  %r1935 = load ptr, ptr %r1898
  call void @bs_inc_rc(ptr %r1935)
  %r1936 = getelementptr inbounds i8, ptr %r1930, i64 32
  store ptr %r1935, ptr %r1936
  call void @bs_inc_rc(ptr %r1930)
  %r1937 = ptrtoint ptr %r1930 to i64
  %r1938 = call ptr @bs_list_push(ptr %r1929, i64 %r1937)
  store ptr %r1938, ptr %r1697
  br label %w_c_351
if_e_362:
  br label %if_x_363
if_x_363:
  %r1939 = load i64, ptr %r1739
  %r1940 = load i64, ptr %r28
  %r1941 = add i64 %r1940, 1
  store i64 %r1941, ptr %r28
  br label %w_c_351
w_e_353:
  %r1943 = load i64, ptr %r28
  %r1944 = load i64, ptr %r10
  %r1945 = icmp slt i64 %r1943, %r1944
  store i1 %r1945, ptr %r1942
  br i1 %r1945, label %sc_rhs_397, label %sc_end_398
sc_rhs_397:
  %r1946 = load ptr, ptr %r5
  %r1947 = load i64, ptr %r28
  %r1948 = getelementptr inbounds i8, ptr %r1946, i64 24
  %r1949 = load ptr, ptr %r1948
  %r1950 = getelementptr inbounds i64, ptr %r1949, i64 %r1947
  %r1951 = load i64, ptr %r1950
  %r1952 = inttoptr i64 %r1951 to ptr
  %r1953 = getelementptr inbounds i8, ptr %r1952, i64 24
  %r1954 = load ptr, ptr %r1953
  %r1955 = call i8 @bs_str_eq(ptr %r1954, ptr @.str_25)
  %r1956 = icmp ne i8 %r1955, 0
  store i1 %r1956, ptr %r1942
  br label %sc_end_398
sc_end_398:
  %r1957 = load i1, ptr %r1942
  store i64 0, ptr %r1958
  br i1 %r1957, label %if_t_399, label %if_e_400
if_t_399:
  %r1959 = load i64, ptr %r28
  %r1960 = add i64 %r1959, 1
  store i64 %r1960, ptr %r28
  store i64 0, ptr %r1958
  br label %if_x_401
if_e_400:
  br label %if_x_401
if_x_401:
  %r1961 = load i64, ptr %r1958
  %r1962 = load ptr, ptr %r21
  %r1963 = call ptr @bs_alloc(i32 6, i32 3, i64 24)
  %r1964 = load i1, ptr %r653
  %r1965 = getelementptr inbounds i8, ptr %r1963, i64 16
  store i1 %r1964, ptr %r1965
  %r1966 = load ptr, ptr %r1671
  call void @bs_inc_rc(ptr %r1966)
  %r1967 = getelementptr inbounds i8, ptr %r1963, i64 24
  store ptr %r1966, ptr %r1967
  %r1968 = load ptr, ptr %r1697
  call void @bs_inc_rc(ptr %r1968)
  %r1969 = getelementptr inbounds i8, ptr %r1963, i64 32
  store ptr %r1968, ptr %r1969
  call void @bs_inc_rc(ptr %r1963)
  %r1970 = ptrtoint ptr %r1963 to i64
  %r1971 = call ptr @bs_list_push(ptr %r1962, i64 %r1970)
  store ptr %r1971, ptr %r21
  br label %w_c_1
if_e_344:
  br label %if_x_345
if_x_345:
  %r1972 = load i64, ptr %r1660
  %r1974 = load ptr, ptr %r683
  %r1975 = call i8 @bs_str_eq(ptr %r1974, ptr @.str_77)
  %r1976 = icmp ne i8 %r1975, 0
  store i1 %r1976, ptr %r1973
  br i1 %r1976, label %sc_rhs_402, label %sc_end_403
sc_rhs_402:
  %r1977 = load i64, ptr %r28
  %r1978 = add i64 %r1977, 1
  %r1979 = load i64, ptr %r10
  %r1980 = icmp slt i64 %r1978, %r1979
  store i1 %r1980, ptr %r1973
  br label %sc_end_403
sc_end_403:
  %r1981 = load i1, ptr %r1973
  store i64 0, ptr %r1982
  br i1 %r1981, label %if_t_404, label %if_e_405
if_t_404:
  %r1983 = load ptr, ptr %r5
  %r1984 = load i64, ptr %r28
  %r1985 = add i64 %r1984, 1
  %r1986 = getelementptr inbounds i8, ptr %r1983, i64 24
  %r1987 = load ptr, ptr %r1986
  %r1988 = getelementptr inbounds i64, ptr %r1987, i64 %r1985
  %r1989 = load i64, ptr %r1988
  %r1990 = inttoptr i64 %r1989 to ptr
  %r1991 = getelementptr inbounds i8, ptr %r1990, i64 24
  %r1992 = load ptr, ptr %r1991
  store ptr %r1992, ptr %r1993
  call void @bs_inc_rc(ptr %r1992)
  %r1994 = load ptr, ptr %r5
  %r1995 = load i64, ptr %r28
  %r1996 = add i64 %r1995, 2
  %r1997 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1994, i64 %r1996)
  store i64 %r1997, ptr %r28
  store ptr @.str_3, ptr %r1998
  %r1999 = load ptr, ptr %r1993
  store ptr %r1999, ptr %r2000
  call void @bs_inc_rc(ptr %r1999)
  %r2003 = load i64, ptr %r28
  %r2004 = load i64, ptr %r10
  %r2005 = icmp slt i64 %r2003, %r2004
  store i1 %r2005, ptr %r2002
  br i1 %r2005, label %sc_rhs_407, label %sc_end_408
sc_rhs_407:
  %r2006 = load ptr, ptr %r5
  %r2007 = load i64, ptr %r28
  %r2008 = getelementptr inbounds i8, ptr %r2006, i64 24
  %r2009 = load ptr, ptr %r2008
  %r2010 = getelementptr inbounds i64, ptr %r2009, i64 %r2007
  %r2011 = load i64, ptr %r2010
  %r2012 = inttoptr i64 %r2011 to ptr
  %r2013 = getelementptr inbounds i8, ptr %r2012, i64 24
  %r2014 = load ptr, ptr %r2013
  %r2015 = call i8 @bs_str_eq(ptr %r2014, ptr @.str_54)
  %r2016 = icmp ne i8 %r2015, 0
  store i1 %r2016, ptr %r2002
  br label %sc_end_408
sc_end_408:
  %r2017 = load i1, ptr %r2002
  store i1 %r2017, ptr %r2001
  br i1 %r2017, label %sc_rhs_409, label %sc_end_410
sc_rhs_409:
  %r2018 = load i64, ptr %r28
  %r2019 = add i64 %r2018, 1
  %r2020 = load i64, ptr %r10
  %r2021 = icmp slt i64 %r2019, %r2020
  store i1 %r2021, ptr %r2001
  br label %sc_end_410
sc_end_410:
  %r2022 = load i1, ptr %r2001
  store i64 0, ptr %r2023
  br i1 %r2022, label %if_t_411, label %if_e_412
if_t_411:
  %r2024 = load ptr, ptr %r1993
  call void @bs_inc_rc(ptr %r2024)
  store ptr %r2024, ptr %r1998
  %r2025 = load ptr, ptr %r5
  %r2026 = load i64, ptr %r28
  %r2027 = add i64 %r2026, 1
  %r2028 = getelementptr inbounds i8, ptr %r2025, i64 24
  %r2029 = load ptr, ptr %r2028
  %r2030 = getelementptr inbounds i64, ptr %r2029, i64 %r2027
  %r2031 = load i64, ptr %r2030
  %r2032 = inttoptr i64 %r2031 to ptr
  %r2033 = getelementptr inbounds i8, ptr %r2032, i64 24
  %r2034 = load ptr, ptr %r2033
  call void @bs_inc_rc(ptr %r2034)
  store ptr %r2034, ptr %r2000
  %r2035 = load ptr, ptr %r5
  %r2036 = load i64, ptr %r28
  %r2037 = add i64 %r2036, 2
  %r2038 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r2035, i64 %r2037)
  store i64 %r2038, ptr %r28
  store i64 0, ptr %r2023
  br label %if_x_413
if_e_412:
  br label %if_x_413
if_x_413:
  %r2039 = load i64, ptr %r2023
  %r2041 = load i64, ptr %r28
  %r2042 = load i64, ptr %r10
  %r2043 = icmp slt i64 %r2041, %r2042
  store i1 %r2043, ptr %r2040
  br i1 %r2043, label %sc_rhs_414, label %sc_end_415
sc_rhs_414:
  %r2044 = load ptr, ptr %r5
  %r2045 = load i64, ptr %r28
  %r2046 = getelementptr inbounds i8, ptr %r2044, i64 24
  %r2047 = load ptr, ptr %r2046
  %r2048 = getelementptr inbounds i64, ptr %r2047, i64 %r2045
  %r2049 = load i64, ptr %r2048
  %r2050 = inttoptr i64 %r2049 to ptr
  %r2051 = getelementptr inbounds i8, ptr %r2050, i64 24
  %r2052 = load ptr, ptr %r2051
  %r2053 = call i8 @bs_str_eq(ptr %r2052, ptr @.str_17)
  %r2054 = icmp ne i8 %r2053, 0
  store i1 %r2054, ptr %r2040
  br label %sc_end_415
sc_end_415:
  %r2055 = load i1, ptr %r2040
  store i64 0, ptr %r2056
  br i1 %r2055, label %if_t_416, label %if_e_417
if_t_416:
  %r2057 = load i64, ptr %r28
  %r2058 = add i64 %r2057, 1
  store i64 %r2058, ptr %r28
  store i64 0, ptr %r2056
  br label %if_x_418
if_e_417:
  br label %if_x_418
if_x_418:
  %r2059 = load i64, ptr %r2056
  %r2060 = call ptr @bs_list_alloc(i64 0)
  store ptr %r2060, ptr %r2061
  br label %w_c_419
w_c_419:
  %r2062 = load i64, ptr %r28
  %r2063 = load i64, ptr %r10
  %r2064 = icmp slt i64 %r2062, %r2063
  br i1 %r2064, label %w_b_420, label %w_e_421
w_b_420:
  %r2065 = load ptr, ptr %r5
  %r2066 = load i64, ptr %r28
  %r2067 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r2065, i64 %r2066)
  store i64 %r2067, ptr %r28
  %r2069 = load i64, ptr %r28
  %r2070 = load i64, ptr %r10
  %r2071 = icmp sge i64 %r2069, %r2070
  store i1 %r2071, ptr %r2068
  br i1 %r2071, label %sc_end_423, label %sc_rhs_422
sc_rhs_422:
  %r2072 = load ptr, ptr %r5
  %r2073 = load i64, ptr %r28
  %r2074 = getelementptr inbounds i8, ptr %r2072, i64 24
  %r2075 = load ptr, ptr %r2074
  %r2076 = getelementptr inbounds i64, ptr %r2075, i64 %r2073
  %r2077 = load i64, ptr %r2076
  %r2078 = inttoptr i64 %r2077 to ptr
  %r2079 = getelementptr inbounds i8, ptr %r2078, i64 24
  %r2080 = load ptr, ptr %r2079
  %r2081 = call i8 @bs_str_eq(ptr %r2080, ptr @.str_25)
  %r2082 = icmp ne i8 %r2081, 0
  store i1 %r2082, ptr %r2068
  br label %sc_end_423
sc_end_423:
  %r2083 = load i1, ptr %r2068
  store i64 0, ptr %r2084
  br i1 %r2083, label %if_t_424, label %if_e_425
if_t_424:
  br label %w_e_421
if_e_425:
  br label %if_x_426
if_x_426:
  %r2085 = load i64, ptr %r2084
  store i1 true, ptr %r2086
  %r2087 = load ptr, ptr %r5
  %r2088 = load i64, ptr %r28
  %r2089 = getelementptr inbounds i8, ptr %r2087, i64 24
  %r2090 = load ptr, ptr %r2089
  %r2091 = getelementptr inbounds i64, ptr %r2090, i64 %r2088
  %r2092 = load i64, ptr %r2091
  %r2093 = inttoptr i64 %r2092 to ptr
  %r2094 = getelementptr inbounds i8, ptr %r2093, i64 24
  %r2095 = load ptr, ptr %r2094
  %r2096 = call i8 @bs_str_eq(ptr %r2095, ptr @.str_66)
  %r2097 = icmp ne i8 %r2096, 0
  store i64 0, ptr %r2098
  br i1 %r2097, label %if_t_427, label %if_e_428
if_t_427:
  store i1 true, ptr %r2086
  %r2099 = load i64, ptr %r28
  %r2100 = add i64 %r2099, 1
  store i64 %r2100, ptr %r28
  store i64 0, ptr %r2098
  br label %if_x_429
if_e_428:
  br label %if_x_429
if_x_429:
  %r2101 = load i64, ptr %r2098
  %r2104 = load i64, ptr %r28
  %r2105 = load i64, ptr %r10
  %r2106 = icmp slt i64 %r2104, %r2105
  store i1 %r2106, ptr %r2103
  br i1 %r2106, label %sc_rhs_430, label %sc_end_431
sc_rhs_430:
  %r2107 = load ptr, ptr %r5
  %r2108 = load i64, ptr %r28
  %r2109 = getelementptr inbounds i8, ptr %r2107, i64 24
  %r2110 = load ptr, ptr %r2109
  %r2111 = getelementptr inbounds i64, ptr %r2110, i64 %r2108
  %r2112 = load i64, ptr %r2111
  %r2113 = inttoptr i64 %r2112 to ptr
  %r2114 = getelementptr inbounds i8, ptr %r2113, i64 24
  %r2115 = load ptr, ptr %r2114
  %r2116 = call i8 @bs_str_eq(ptr %r2115, ptr @.str_72)
  %r2117 = icmp ne i8 %r2116, 0
  store i1 %r2117, ptr %r2103
  br label %sc_end_431
sc_end_431:
  %r2118 = load i1, ptr %r2103
  store i1 %r2118, ptr %r2102
  br i1 %r2118, label %sc_rhs_432, label %sc_end_433
sc_rhs_432:
  %r2119 = load i64, ptr %r28
  %r2120 = add i64 %r2119, 1
  %r2121 = load i64, ptr %r10
  %r2122 = icmp slt i64 %r2120, %r2121
  store i1 %r2122, ptr %r2102
  br label %sc_end_433
sc_end_433:
  %r2123 = load i1, ptr %r2102
  store i64 0, ptr %r2124
  br i1 %r2123, label %if_t_434, label %if_e_435
if_t_434:
  %r2125 = load ptr, ptr %r5
  %r2126 = load i64, ptr %r28
  %r2127 = add i64 %r2126, 1
  %r2128 = getelementptr inbounds i8, ptr %r2125, i64 24
  %r2129 = load ptr, ptr %r2128
  %r2130 = getelementptr inbounds i64, ptr %r2129, i64 %r2127
  %r2131 = load i64, ptr %r2130
  %r2132 = inttoptr i64 %r2131 to ptr
  %r2133 = getelementptr inbounds i8, ptr %r2132, i64 24
  %r2134 = load ptr, ptr %r2133
  store ptr %r2134, ptr %r2135
  call void @bs_inc_rc(ptr %r2134)
  %r2136 = load ptr, ptr %r5
  %r2137 = load i64, ptr %r28
  %r2138 = add i64 %r2137, 2
  %r2139 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r2136, i64 %r2138)
  store i64 %r2139, ptr %r28
  %r2141 = load i64, ptr %r28
  %r2142 = load i64, ptr %r10
  %r2143 = icmp slt i64 %r2141, %r2142
  store i1 %r2143, ptr %r2140
  br i1 %r2143, label %sc_rhs_437, label %sc_end_438
sc_rhs_437:
  %r2144 = load ptr, ptr %r5
  %r2145 = load i64, ptr %r28
  %r2146 = getelementptr inbounds i8, ptr %r2144, i64 24
  %r2147 = load ptr, ptr %r2146
  %r2148 = getelementptr inbounds i64, ptr %r2147, i64 %r2145
  %r2149 = load i64, ptr %r2148
  %r2150 = inttoptr i64 %r2149 to ptr
  %r2151 = getelementptr inbounds i8, ptr %r2150, i64 24
  %r2152 = load ptr, ptr %r2151
  %r2153 = call i8 @bs_str_eq(ptr %r2152, ptr @.str_9)
  %r2154 = icmp ne i8 %r2153, 0
  store i1 %r2154, ptr %r2140
  br label %sc_end_438
sc_end_438:
  %r2155 = load i1, ptr %r2140
  store i64 0, ptr %r2156
  br i1 %r2155, label %if_t_439, label %if_e_440
if_t_439:
  %r2157 = load i64, ptr %r28
  %r2158 = add i64 %r2157, 1
  store i64 %r2158, ptr %r28
  store i64 0, ptr %r2156
  br label %if_x_441
if_e_440:
  br label %if_x_441
if_x_441:
  %r2159 = load i64, ptr %r2156
  %r2160 = call ptr @bs_list_alloc(i64 0)
  store ptr %r2160, ptr %r2161
  br label %w_c_442
w_c_442:
  %r2162 = load i64, ptr %r28
  %r2163 = load i64, ptr %r10
  %r2164 = icmp slt i64 %r2162, %r2163
  br i1 %r2164, label %w_b_443, label %w_e_444
w_b_443:
  %r2165 = load ptr, ptr %r5
  %r2166 = load i64, ptr %r28
  %r2167 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r2165, i64 %r2166)
  store i64 %r2167, ptr %r28
  %r2169 = load i64, ptr %r28
  %r2170 = load i64, ptr %r10
  %r2171 = icmp sge i64 %r2169, %r2170
  store i1 %r2171, ptr %r2168
  br i1 %r2171, label %sc_end_446, label %sc_rhs_445
sc_rhs_445:
  %r2172 = load ptr, ptr %r5
  %r2173 = load i64, ptr %r28
  %r2174 = getelementptr inbounds i8, ptr %r2172, i64 24
  %r2175 = load ptr, ptr %r2174
  %r2176 = getelementptr inbounds i64, ptr %r2175, i64 %r2173
  %r2177 = load i64, ptr %r2176
  %r2178 = inttoptr i64 %r2177 to ptr
  %r2179 = getelementptr inbounds i8, ptr %r2178, i64 24
  %r2180 = load ptr, ptr %r2179
  %r2181 = call i8 @bs_str_eq(ptr %r2180, ptr @.str_10)
  %r2182 = icmp ne i8 %r2181, 0
  store i1 %r2182, ptr %r2168
  br label %sc_end_446
sc_end_446:
  %r2183 = load i1, ptr %r2168
  store i64 0, ptr %r2184
  br i1 %r2183, label %if_t_447, label %if_e_448
if_t_447:
  br label %w_e_444
if_e_448:
  br label %if_x_449
if_x_449:
  %r2185 = load i64, ptr %r2184
  %r2186 = load ptr, ptr %r5
  %r2187 = load i64, ptr %r28
  %r2188 = getelementptr inbounds i8, ptr %r2186, i64 24
  %r2189 = load ptr, ptr %r2188
  %r2190 = getelementptr inbounds i64, ptr %r2189, i64 %r2187
  %r2191 = load i64, ptr %r2190
  %r2192 = inttoptr i64 %r2191 to ptr
  %r2193 = getelementptr inbounds i8, ptr %r2192, i64 24
  %r2194 = load ptr, ptr %r2193
  store ptr %r2194, ptr %r2195
  call void @bs_inc_rc(ptr %r2194)
  %r2196 = load i64, ptr %r28
  %r2197 = add i64 %r2196, 1
  store i64 %r2197, ptr %r28
  %r2198 = load ptr, ptr %r2000
  store ptr %r2198, ptr %r2199
  call void @bs_inc_rc(ptr %r2198)
  %r2201 = load i64, ptr %r28
  %r2202 = load i64, ptr %r10
  %r2203 = icmp slt i64 %r2201, %r2202
  store i1 %r2203, ptr %r2200
  br i1 %r2203, label %sc_rhs_450, label %sc_end_451
sc_rhs_450:
  %r2204 = load ptr, ptr %r5
  %r2205 = load i64, ptr %r28
  %r2206 = getelementptr inbounds i8, ptr %r2204, i64 24
  %r2207 = load ptr, ptr %r2206
  %r2208 = getelementptr inbounds i64, ptr %r2207, i64 %r2205
  %r2209 = load i64, ptr %r2208
  %r2210 = inttoptr i64 %r2209 to ptr
  %r2211 = getelementptr inbounds i8, ptr %r2210, i64 24
  %r2212 = load ptr, ptr %r2211
  %r2213 = call i8 @bs_str_eq(ptr %r2212, ptr @.str_30)
  %r2214 = icmp ne i8 %r2213, 0
  store i1 %r2214, ptr %r2200
  br label %sc_end_451
sc_end_451:
  %r2215 = load i1, ptr %r2200
  store i64 0, ptr %r2216
  br i1 %r2215, label %if_t_452, label %if_e_453
if_t_452:
  %r2217 = load ptr, ptr %r5
  %r2218 = load i64, ptr %r28
  %r2219 = add i64 %r2218, 1
  %r2220 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r2217, i64 %r2219)
  store ptr %r2220, ptr %r2221
  %r2222 = load ptr, ptr %r2221
  %r2223 = getelementptr inbounds i8, ptr %r2222, i64 16
  %r2224 = load ptr, ptr %r2223
  call void @bs_inc_rc(ptr %r2224)
  store ptr %r2224, ptr %r2199
  %r2225 = load ptr, ptr %r5
  %r2226 = load ptr, ptr %r2221
  %r2227 = getelementptr inbounds i8, ptr %r2226, i64 24
  %r2228 = load i64, ptr %r2227
  %r2229 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r2225, i64 %r2228)
  store i64 %r2229, ptr %r28
  %r2230 = load ptr, ptr %r2221
  call void @bs_dec_rc(ptr %r2230)
  store i64 0, ptr %r2216
  br label %if_x_454
if_e_453:
  %r2231 = load ptr, ptr %r5
  %r2232 = load i64, ptr %r28
  %r2233 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r2231, i64 %r2232)
  store i64 %r2233, ptr %r28
  store i64 0, ptr %r2216
  br label %if_x_454
if_x_454:
  %r2234 = load i64, ptr %r2216
  %r2235 = load ptr, ptr %r2161
  %r2236 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r2237 = load ptr, ptr %r2195
  call void @bs_inc_rc(ptr %r2237)
  %r2238 = getelementptr inbounds i8, ptr %r2236, i64 16
  store ptr %r2237, ptr %r2238
  %r2239 = load ptr, ptr %r2199
  call void @bs_inc_rc(ptr %r2239)
  %r2240 = getelementptr inbounds i8, ptr %r2236, i64 24
  store ptr %r2239, ptr %r2240
  call void @bs_inc_rc(ptr %r2236)
  %r2241 = ptrtoint ptr %r2236 to i64
  %r2242 = call ptr @bs_list_push(ptr %r2235, i64 %r2241)
  store ptr %r2242, ptr %r2161
  %r2244 = load i64, ptr %r28
  %r2245 = load i64, ptr %r10
  %r2246 = icmp slt i64 %r2244, %r2245
  store i1 %r2246, ptr %r2243
  br i1 %r2246, label %sc_rhs_455, label %sc_end_456
sc_rhs_455:
  %r2247 = load ptr, ptr %r5
  %r2248 = load i64, ptr %r28
  %r2249 = getelementptr inbounds i8, ptr %r2247, i64 24
  %r2250 = load ptr, ptr %r2249
  %r2251 = getelementptr inbounds i64, ptr %r2250, i64 %r2248
  %r2252 = load i64, ptr %r2251
  %r2253 = inttoptr i64 %r2252 to ptr
  %r2254 = getelementptr inbounds i8, ptr %r2253, i64 24
  %r2255 = load ptr, ptr %r2254
  %r2256 = call i8 @bs_str_eq(ptr %r2255, ptr @.str_19)
  %r2257 = icmp ne i8 %r2256, 0
  store i1 %r2257, ptr %r2243
  br label %sc_end_456
sc_end_456:
  %r2258 = load i1, ptr %r2243
  store i64 0, ptr %r2259
  br i1 %r2258, label %if_t_457, label %if_e_458
if_t_457:
  %r2260 = load i64, ptr %r28
  %r2261 = add i64 %r2260, 1
  store i64 %r2261, ptr %r28
  store i64 0, ptr %r2259
  br label %if_x_459
if_e_458:
  br label %if_x_459
if_x_459:
  %r2262 = load i64, ptr %r2259
  %r2263 = load ptr, ptr %r2199
  call void @bs_dec_rc(ptr %r2263)
  %r2264 = load ptr, ptr %r2195
  call void @bs_dec_rc(ptr %r2264)
  br label %w_c_442
w_e_444:
  %r2266 = load i64, ptr %r28
  %r2267 = load i64, ptr %r10
  %r2268 = icmp slt i64 %r2266, %r2267
  store i1 %r2268, ptr %r2265
  br i1 %r2268, label %sc_rhs_460, label %sc_end_461
sc_rhs_460:
  %r2269 = load ptr, ptr %r5
  %r2270 = load i64, ptr %r28
  %r2271 = getelementptr inbounds i8, ptr %r2269, i64 24
  %r2272 = load ptr, ptr %r2271
  %r2273 = getelementptr inbounds i64, ptr %r2272, i64 %r2270
  %r2274 = load i64, ptr %r2273
  %r2275 = inttoptr i64 %r2274 to ptr
  %r2276 = getelementptr inbounds i8, ptr %r2275, i64 24
  %r2277 = load ptr, ptr %r2276
  %r2278 = call i8 @bs_str_eq(ptr %r2277, ptr @.str_10)
  %r2279 = icmp ne i8 %r2278, 0
  store i1 %r2279, ptr %r2265
  br label %sc_end_461
sc_end_461:
  %r2280 = load i1, ptr %r2265
  store i64 0, ptr %r2281
  br i1 %r2280, label %if_t_462, label %if_e_463
if_t_462:
  %r2282 = load i64, ptr %r28
  %r2283 = add i64 %r2282, 1
  store i64 %r2283, ptr %r28
  store i64 0, ptr %r2281
  br label %if_x_464
if_e_463:
  br label %if_x_464
if_x_464:
  %r2284 = load i64, ptr %r2281
  store ptr @.str_8, ptr %r2285
  %r2286 = load ptr, ptr %r5
  %r2287 = load i64, ptr %r28
  %r2288 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r2286, i64 %r2287)
  store i64 %r2288, ptr %r28
  %r2290 = load i64, ptr %r28
  %r2291 = load i64, ptr %r10
  %r2292 = icmp slt i64 %r2290, %r2291
  store i1 %r2292, ptr %r2289
  br i1 %r2292, label %sc_rhs_465, label %sc_end_466
sc_rhs_465:
  %r2293 = load ptr, ptr %r5
  %r2294 = load i64, ptr %r28
  %r2295 = getelementptr inbounds i8, ptr %r2293, i64 24
  %r2296 = load ptr, ptr %r2295
  %r2297 = getelementptr inbounds i64, ptr %r2296, i64 %r2294
  %r2298 = load i64, ptr %r2297
  %r2299 = inttoptr i64 %r2298 to ptr
  %r2300 = getelementptr inbounds i8, ptr %r2299, i64 24
  %r2301 = load ptr, ptr %r2300
  %r2302 = call i8 @bs_str_eq(ptr %r2301, ptr @.str_73)
  %r2303 = icmp ne i8 %r2302, 0
  store i1 %r2303, ptr %r2289
  br label %sc_end_466
sc_end_466:
  %r2304 = load i1, ptr %r2289
  store i64 0, ptr %r2305
  br i1 %r2304, label %if_t_467, label %if_e_468
if_t_467:
  %r2306 = load ptr, ptr %r5
  %r2307 = load i64, ptr %r28
  %r2308 = add i64 %r2307, 1
  %r2309 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r2306, i64 %r2308)
  store ptr %r2309, ptr %r2310
  %r2311 = load ptr, ptr %r2310
  %r2312 = getelementptr inbounds i8, ptr %r2311, i64 16
  %r2313 = load ptr, ptr %r2312
  call void @bs_inc_rc(ptr %r2313)
  store ptr %r2313, ptr %r2285
  %r2314 = load ptr, ptr %r2310
  %r2315 = getelementptr inbounds i8, ptr %r2314, i64 24
  %r2316 = load i64, ptr %r2315
  store i64 %r2316, ptr %r28
  %r2317 = load ptr, ptr %r2310
  call void @bs_dec_rc(ptr %r2317)
  store i64 0, ptr %r2305
  br label %if_x_469
if_e_468:
  br label %if_x_469
if_x_469:
  %r2318 = load i64, ptr %r2305
  %r2319 = load ptr, ptr %r5
  %r2320 = load i64, ptr %r28
  %r2321 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r2319, i64 %r2320)
  store ptr %r2321, ptr %r2322
  %r2323 = load ptr, ptr %r2061
  %r2324 = call ptr @bs_alloc(i32 6, i32 7, i64 56)
  %r2325 = load i1, ptr %r2086
  %r2326 = getelementptr inbounds i8, ptr %r2324, i64 16
  store i1 %r2325, ptr %r2326
  %r2327 = getelementptr inbounds i8, ptr %r2324, i64 24
  store i1 false, ptr %r2327
  %r2328 = load ptr, ptr %r2135
  call void @bs_inc_rc(ptr %r2328)
  %r2329 = getelementptr inbounds i8, ptr %r2324, i64 32
  store ptr %r2328, ptr %r2329
  %r2330 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r2330)
  %r2331 = getelementptr inbounds i8, ptr %r2324, i64 40
  store ptr %r2330, ptr %r2331
  %r2332 = load ptr, ptr %r2161
  call void @bs_inc_rc(ptr %r2332)
  %r2333 = getelementptr inbounds i8, ptr %r2324, i64 48
  store ptr %r2332, ptr %r2333
  %r2334 = load ptr, ptr %r2285
  call void @bs_inc_rc(ptr %r2334)
  %r2335 = getelementptr inbounds i8, ptr %r2324, i64 56
  store ptr %r2334, ptr %r2335
  %r2336 = load ptr, ptr %r2322
  %r2337 = getelementptr inbounds i8, ptr %r2336, i64 16
  %r2338 = load ptr, ptr %r2337
  call void @bs_inc_rc(ptr %r2338)
  %r2339 = getelementptr inbounds i8, ptr %r2324, i64 64
  store ptr %r2338, ptr %r2339
  call void @bs_inc_rc(ptr %r2324)
  %r2340 = ptrtoint ptr %r2324 to i64
  %r2341 = call ptr @bs_list_push(ptr %r2323, i64 %r2340)
  store ptr %r2341, ptr %r2061
  %r2342 = load ptr, ptr %r2322
  %r2343 = getelementptr inbounds i8, ptr %r2342, i64 24
  %r2344 = load i64, ptr %r2343
  store i64 %r2344, ptr %r28
  br label %w_c_419
if_e_435:
  br label %if_x_436
if_x_436:
  %r2345 = load i64, ptr %r2124
  %r2346 = load i64, ptr %r28
  %r2347 = add i64 %r2346, 1
  store i64 %r2347, ptr %r28
  br label %w_c_419
w_e_421:
  %r2349 = load i64, ptr %r28
  %r2350 = load i64, ptr %r10
  %r2351 = icmp slt i64 %r2349, %r2350
  store i1 %r2351, ptr %r2348
  br i1 %r2351, label %sc_rhs_470, label %sc_end_471
sc_rhs_470:
  %r2352 = load ptr, ptr %r5
  %r2353 = load i64, ptr %r28
  %r2354 = getelementptr inbounds i8, ptr %r2352, i64 24
  %r2355 = load ptr, ptr %r2354
  %r2356 = getelementptr inbounds i64, ptr %r2355, i64 %r2353
  %r2357 = load i64, ptr %r2356
  %r2358 = inttoptr i64 %r2357 to ptr
  %r2359 = getelementptr inbounds i8, ptr %r2358, i64 24
  %r2360 = load ptr, ptr %r2359
  %r2361 = call i8 @bs_str_eq(ptr %r2360, ptr @.str_25)
  %r2362 = icmp ne i8 %r2361, 0
  store i1 %r2362, ptr %r2348
  br label %sc_end_471
sc_end_471:
  %r2363 = load i1, ptr %r2348
  store i64 0, ptr %r2364
  br i1 %r2363, label %if_t_472, label %if_e_473
if_t_472:
  %r2365 = load i64, ptr %r28
  %r2366 = add i64 %r2365, 1
  store i64 %r2366, ptr %r28
  store i64 0, ptr %r2364
  br label %if_x_474
if_e_473:
  br label %if_x_474
if_x_474:
  %r2367 = load i64, ptr %r2364
  %r2368 = load ptr, ptr %r23
  %r2369 = call ptr @bs_alloc(i32 6, i32 3, i64 24)
  %r2370 = load ptr, ptr %r1998
  call void @bs_inc_rc(ptr %r2370)
  %r2371 = getelementptr inbounds i8, ptr %r2369, i64 16
  store ptr %r2370, ptr %r2371
  %r2372 = load ptr, ptr %r2000
  call void @bs_inc_rc(ptr %r2372)
  %r2373 = getelementptr inbounds i8, ptr %r2369, i64 24
  store ptr %r2372, ptr %r2373
  %r2374 = load ptr, ptr %r2061
  call void @bs_inc_rc(ptr %r2374)
  %r2375 = getelementptr inbounds i8, ptr %r2369, i64 32
  store ptr %r2374, ptr %r2375
  call void @bs_inc_rc(ptr %r2369)
  %r2376 = ptrtoint ptr %r2369 to i64
  %r2377 = call ptr @bs_list_push(ptr %r2368, i64 %r2376)
  store ptr %r2377, ptr %r23
  br label %w_c_1
if_e_405:
  br label %if_x_406
if_x_406:
  %r2378 = load i64, ptr %r1982
  %r2380 = load ptr, ptr %r683
  %r2381 = call i8 @bs_str_eq(ptr %r2380, ptr @.str_72)
  %r2382 = icmp ne i8 %r2381, 0
  store i1 %r2382, ptr %r2379
  br i1 %r2382, label %sc_rhs_475, label %sc_end_476
sc_rhs_475:
  %r2383 = load i64, ptr %r28
  %r2384 = add i64 %r2383, 1
  %r2385 = load i64, ptr %r10
  %r2386 = icmp slt i64 %r2384, %r2385
  store i1 %r2386, ptr %r2379
  br label %sc_end_476
sc_end_476:
  %r2387 = load i1, ptr %r2379
  store i64 0, ptr %r2388
  br i1 %r2387, label %if_t_477, label %if_e_478
if_t_477:
  %r2389 = load ptr, ptr %r5
  %r2390 = load i64, ptr %r28
  %r2391 = add i64 %r2390, 1
  %r2392 = getelementptr inbounds i8, ptr %r2389, i64 24
  %r2393 = load ptr, ptr %r2392
  %r2394 = getelementptr inbounds i64, ptr %r2393, i64 %r2391
  %r2395 = load i64, ptr %r2394
  %r2396 = inttoptr i64 %r2395 to ptr
  %r2397 = getelementptr inbounds i8, ptr %r2396, i64 24
  %r2398 = load ptr, ptr %r2397
  store ptr %r2398, ptr %r2399
  call void @bs_inc_rc(ptr %r2398)
  %r2400 = load ptr, ptr %r5
  %r2401 = load i64, ptr %r28
  %r2402 = add i64 %r2401, 2
  %r2403 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r2400, i64 %r2402)
  store i64 %r2403, ptr %r28
  %r2404 = call ptr @bs_list_alloc(i64 0)
  store ptr %r2404, ptr %r2405
  %r2407 = load i64, ptr %r28
  %r2408 = load i64, ptr %r10
  %r2409 = icmp slt i64 %r2407, %r2408
  store i1 %r2409, ptr %r2406
  br i1 %r2409, label %sc_rhs_480, label %sc_end_481
sc_rhs_480:
  %r2410 = load ptr, ptr %r5
  %r2411 = load i64, ptr %r28
  %r2412 = getelementptr inbounds i8, ptr %r2410, i64 24
  %r2413 = load ptr, ptr %r2412
  %r2414 = getelementptr inbounds i64, ptr %r2413, i64 %r2411
  %r2415 = load i64, ptr %r2414
  %r2416 = inttoptr i64 %r2415 to ptr
  %r2417 = getelementptr inbounds i8, ptr %r2416, i64 24
  %r2418 = load ptr, ptr %r2417
  %r2419 = call i8 @bs_str_eq(ptr %r2418, ptr @.str_11)
  %r2420 = icmp ne i8 %r2419, 0
  store i1 %r2420, ptr %r2406
  br label %sc_end_481
sc_end_481:
  %r2421 = load i1, ptr %r2406
  store i64 0, ptr %r2422
  br i1 %r2421, label %if_t_482, label %if_e_483
if_t_482:
  %r2423 = load i64, ptr %r28
  %r2424 = add i64 %r2423, 1
  store i64 %r2424, ptr %r28
  br label %w_c_485
w_c_485:
  %r2426 = load i64, ptr %r28
  %r2427 = load i64, ptr %r10
  %r2428 = icmp slt i64 %r2426, %r2427
  store i1 %r2428, ptr %r2425
  br i1 %r2428, label %sc_rhs_488, label %sc_end_489
sc_rhs_488:
  %r2429 = load ptr, ptr %r5
  %r2430 = load i64, ptr %r28
  %r2431 = getelementptr inbounds i8, ptr %r2429, i64 24
  %r2432 = load ptr, ptr %r2431
  %r2433 = getelementptr inbounds i64, ptr %r2432, i64 %r2430
  %r2434 = load i64, ptr %r2433
  %r2435 = inttoptr i64 %r2434 to ptr
  %r2436 = getelementptr inbounds i8, ptr %r2435, i64 24
  %r2437 = load ptr, ptr %r2436
  %r2438 = call i8 @bs_str_eq(ptr %r2437, ptr @.str_12)
  %r2439 = icmp ne i8 %r2438, 0
  %r2440 = xor i1 %r2439, true
  store i1 %r2440, ptr %r2425
  br label %sc_end_489
sc_end_489:
  %r2441 = load i1, ptr %r2425
  br i1 %r2441, label %w_b_486, label %w_e_487
w_b_486:
  %r2443 = load ptr, ptr %r5
  %r2444 = load i64, ptr %r28
  %r2445 = getelementptr inbounds i8, ptr %r2443, i64 24
  %r2446 = load ptr, ptr %r2445
  %r2447 = getelementptr inbounds i64, ptr %r2446, i64 %r2444
  %r2448 = load i64, ptr %r2447
  %r2449 = inttoptr i64 %r2448 to ptr
  %r2450 = getelementptr inbounds i8, ptr %r2449, i64 24
  %r2451 = load ptr, ptr %r2450
  %r2452 = call i8 @bs_str_eq(ptr %r2451, ptr @.str_19)
  %r2453 = icmp ne i8 %r2452, 0
  %r2454 = xor i1 %r2453, true
  store i1 %r2454, ptr %r2442
  br i1 %r2454, label %sc_rhs_490, label %sc_end_491
sc_rhs_490:
  %r2455 = load ptr, ptr %r5
  %r2456 = load i64, ptr %r28
  %r2457 = getelementptr inbounds i8, ptr %r2455, i64 24
  %r2458 = load ptr, ptr %r2457
  %r2459 = getelementptr inbounds i64, ptr %r2458, i64 %r2456
  %r2460 = load i64, ptr %r2459
  %r2461 = inttoptr i64 %r2460 to ptr
  %r2462 = getelementptr inbounds i8, ptr %r2461, i64 24
  %r2463 = load ptr, ptr %r2462
  %r2464 = call i8 @bs_str_eq(ptr %r2463, ptr @.str_1)
  %r2465 = icmp ne i8 %r2464, 0
  %r2466 = xor i1 %r2465, true
  store i1 %r2466, ptr %r2442
  br label %sc_end_491
sc_end_491:
  %r2467 = load i1, ptr %r2442
  store i64 0, ptr %r2468
  br i1 %r2467, label %if_t_492, label %if_e_493
if_t_492:
  %r2469 = load ptr, ptr %r2405
  %r2470 = load ptr, ptr %r5
  %r2471 = load i64, ptr %r28
  %r2472 = getelementptr inbounds i8, ptr %r2470, i64 24
  %r2473 = load ptr, ptr %r2472
  %r2474 = getelementptr inbounds i64, ptr %r2473, i64 %r2471
  %r2475 = load i64, ptr %r2474
  %r2476 = inttoptr i64 %r2475 to ptr
  %r2477 = getelementptr inbounds i8, ptr %r2476, i64 24
  %r2478 = load ptr, ptr %r2477
  call void @bs_inc_rc(ptr %r2478)
  %r2479 = ptrtoint ptr %r2478 to i64
  %r2480 = call ptr @bs_list_push(ptr %r2469, i64 %r2479)
  store ptr %r2480, ptr %r2405
  store i64 0, ptr %r2468
  br label %if_x_494
if_e_493:
  br label %if_x_494
if_x_494:
  %r2481 = load i64, ptr %r2468
  %r2482 = load i64, ptr %r28
  %r2483 = add i64 %r2482, 1
  store i64 %r2483, ptr %r28
  br label %w_c_485
w_e_487:
  %r2485 = load i64, ptr %r28
  %r2486 = load i64, ptr %r10
  %r2487 = icmp slt i64 %r2485, %r2486
  store i1 %r2487, ptr %r2484
  br i1 %r2487, label %sc_rhs_495, label %sc_end_496
sc_rhs_495:
  %r2488 = load ptr, ptr %r5
  %r2489 = load i64, ptr %r28
  %r2490 = getelementptr inbounds i8, ptr %r2488, i64 24
  %r2491 = load ptr, ptr %r2490
  %r2492 = getelementptr inbounds i64, ptr %r2491, i64 %r2489
  %r2493 = load i64, ptr %r2492
  %r2494 = inttoptr i64 %r2493 to ptr
  %r2495 = getelementptr inbounds i8, ptr %r2494, i64 24
  %r2496 = load ptr, ptr %r2495
  %r2497 = call i8 @bs_str_eq(ptr %r2496, ptr @.str_12)
  %r2498 = icmp ne i8 %r2497, 0
  store i1 %r2498, ptr %r2484
  br label %sc_end_496
sc_end_496:
  %r2499 = load i1, ptr %r2484
  store i64 0, ptr %r2500
  br i1 %r2499, label %if_t_497, label %if_e_498
if_t_497:
  %r2501 = load i64, ptr %r28
  %r2502 = add i64 %r2501, 1
  store i64 %r2502, ptr %r28
  store i64 0, ptr %r2500
  br label %if_x_499
if_e_498:
  br label %if_x_499
if_x_499:
  %r2503 = load i64, ptr %r2500
  %r2504 = load ptr, ptr %r5
  %r2505 = load i64, ptr %r28
  %r2506 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r2504, i64 %r2505)
  store i64 %r2506, ptr %r28
  store i64 0, ptr %r2422
  br label %if_x_484
if_e_483:
  br label %if_x_484
if_x_484:
  %r2507 = load i64, ptr %r2422
  %r2509 = load i64, ptr %r28
  %r2510 = load i64, ptr %r10
  %r2511 = icmp slt i64 %r2509, %r2510
  store i1 %r2511, ptr %r2508
  br i1 %r2511, label %sc_rhs_500, label %sc_end_501
sc_rhs_500:
  %r2512 = load ptr, ptr %r5
  %r2513 = load i64, ptr %r28
  %r2514 = getelementptr inbounds i8, ptr %r2512, i64 24
  %r2515 = load ptr, ptr %r2514
  %r2516 = getelementptr inbounds i64, ptr %r2515, i64 %r2513
  %r2517 = load i64, ptr %r2516
  %r2518 = inttoptr i64 %r2517 to ptr
  %r2519 = getelementptr inbounds i8, ptr %r2518, i64 24
  %r2520 = load ptr, ptr %r2519
  %r2521 = call i8 @bs_str_eq(ptr %r2520, ptr @.str_9)
  %r2522 = icmp ne i8 %r2521, 0
  store i1 %r2522, ptr %r2508
  br label %sc_end_501
sc_end_501:
  %r2523 = load i1, ptr %r2508
  store i64 0, ptr %r2524
  br i1 %r2523, label %if_t_502, label %if_e_503
if_t_502:
  %r2525 = load i64, ptr %r28
  %r2526 = add i64 %r2525, 1
  store i64 %r2526, ptr %r28
  store i64 0, ptr %r2524
  br label %if_x_504
if_e_503:
  br label %if_x_504
if_x_504:
  %r2527 = load i64, ptr %r2524
  %r2528 = call ptr @bs_list_alloc(i64 0)
  store ptr %r2528, ptr %r2529
  br label %w_c_505
w_c_505:
  %r2530 = load i64, ptr %r28
  %r2531 = load i64, ptr %r10
  %r2532 = icmp slt i64 %r2530, %r2531
  br i1 %r2532, label %w_b_506, label %w_e_507
w_b_506:
  %r2533 = load ptr, ptr %r5
  %r2534 = load i64, ptr %r28
  %r2535 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r2533, i64 %r2534)
  store i64 %r2535, ptr %r28
  %r2537 = load i64, ptr %r28
  %r2538 = load i64, ptr %r10
  %r2539 = icmp sge i64 %r2537, %r2538
  store i1 %r2539, ptr %r2536
  br i1 %r2539, label %sc_end_509, label %sc_rhs_508
sc_rhs_508:
  %r2540 = load ptr, ptr %r5
  %r2541 = load i64, ptr %r28
  %r2542 = getelementptr inbounds i8, ptr %r2540, i64 24
  %r2543 = load ptr, ptr %r2542
  %r2544 = getelementptr inbounds i64, ptr %r2543, i64 %r2541
  %r2545 = load i64, ptr %r2544
  %r2546 = inttoptr i64 %r2545 to ptr
  %r2547 = getelementptr inbounds i8, ptr %r2546, i64 24
  %r2548 = load ptr, ptr %r2547
  %r2549 = call i8 @bs_str_eq(ptr %r2548, ptr @.str_10)
  %r2550 = icmp ne i8 %r2549, 0
  store i1 %r2550, ptr %r2536
  br label %sc_end_509
sc_end_509:
  %r2551 = load i1, ptr %r2536
  store i64 0, ptr %r2552
  br i1 %r2551, label %if_t_510, label %if_e_511
if_t_510:
  br label %w_e_507
if_e_511:
  br label %if_x_512
if_x_512:
  %r2553 = load i64, ptr %r2552
  %r2554 = load ptr, ptr %r5
  %r2555 = load i64, ptr %r28
  %r2556 = getelementptr inbounds i8, ptr %r2554, i64 24
  %r2557 = load ptr, ptr %r2556
  %r2558 = getelementptr inbounds i64, ptr %r2557, i64 %r2555
  %r2559 = load i64, ptr %r2558
  %r2560 = inttoptr i64 %r2559 to ptr
  %r2561 = getelementptr inbounds i8, ptr %r2560, i64 24
  %r2562 = load ptr, ptr %r2561
  store ptr %r2562, ptr %r2563
  call void @bs_inc_rc(ptr %r2562)
  %r2564 = load i64, ptr %r28
  %r2565 = add i64 %r2564, 1
  store i64 %r2565, ptr %r28
  %r2567 = load i64, ptr %r28
  %r2568 = load i64, ptr %r10
  %r2569 = icmp slt i64 %r2567, %r2568
  store i1 %r2569, ptr %r2566
  br i1 %r2569, label %sc_rhs_513, label %sc_end_514
sc_rhs_513:
  %r2570 = load ptr, ptr %r5
  %r2571 = load i64, ptr %r28
  %r2572 = getelementptr inbounds i8, ptr %r2570, i64 24
  %r2573 = load ptr, ptr %r2572
  %r2574 = getelementptr inbounds i64, ptr %r2573, i64 %r2571
  %r2575 = load i64, ptr %r2574
  %r2576 = inttoptr i64 %r2575 to ptr
  %r2577 = getelementptr inbounds i8, ptr %r2576, i64 24
  %r2578 = load ptr, ptr %r2577
  %r2579 = call i8 @bs_str_eq(ptr %r2578, ptr @.str_30)
  %r2580 = icmp ne i8 %r2579, 0
  store i1 %r2580, ptr %r2566
  br label %sc_end_514
sc_end_514:
  %r2581 = load i1, ptr %r2566
  store i64 0, ptr %r2582
  br i1 %r2581, label %if_t_515, label %if_e_516
if_t_515:
  %r2583 = load i64, ptr %r28
  %r2584 = add i64 %r2583, 1
  store i64 %r2584, ptr %r28
  store i64 0, ptr %r2582
  br label %if_x_517
if_e_516:
  br label %if_x_517
if_x_517:
  %r2585 = load i64, ptr %r2582
  %r2586 = load ptr, ptr %r5
  %r2587 = load i64, ptr %r28
  %r2588 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r2586, i64 %r2587)
  store ptr %r2588, ptr %r2589
  %r2590 = load ptr, ptr %r2529
  %r2591 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r2592 = load ptr, ptr %r2563
  call void @bs_inc_rc(ptr %r2592)
  %r2593 = getelementptr inbounds i8, ptr %r2591, i64 16
  store ptr %r2592, ptr %r2593
  %r2594 = load ptr, ptr %r2589
  %r2595 = getelementptr inbounds i8, ptr %r2594, i64 16
  %r2596 = load ptr, ptr %r2595
  call void @bs_inc_rc(ptr %r2596)
  %r2597 = getelementptr inbounds i8, ptr %r2591, i64 24
  store ptr %r2596, ptr %r2597
  call void @bs_inc_rc(ptr %r2591)
  %r2598 = ptrtoint ptr %r2591 to i64
  %r2599 = call ptr @bs_list_push(ptr %r2590, i64 %r2598)
  store ptr %r2599, ptr %r2529
  %r2600 = load ptr, ptr %r5
  %r2601 = load ptr, ptr %r2589
  %r2602 = getelementptr inbounds i8, ptr %r2601, i64 24
  %r2603 = load i64, ptr %r2602
  %r2604 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r2600, i64 %r2603)
  store i64 %r2604, ptr %r28
  %r2606 = load i64, ptr %r28
  %r2607 = load i64, ptr %r10
  %r2608 = icmp slt i64 %r2606, %r2607
  store i1 %r2608, ptr %r2605
  br i1 %r2608, label %sc_rhs_518, label %sc_end_519
sc_rhs_518:
  %r2609 = load ptr, ptr %r5
  %r2610 = load i64, ptr %r28
  %r2611 = getelementptr inbounds i8, ptr %r2609, i64 24
  %r2612 = load ptr, ptr %r2611
  %r2613 = getelementptr inbounds i64, ptr %r2612, i64 %r2610
  %r2614 = load i64, ptr %r2613
  %r2615 = inttoptr i64 %r2614 to ptr
  %r2616 = getelementptr inbounds i8, ptr %r2615, i64 24
  %r2617 = load ptr, ptr %r2616
  %r2618 = call i8 @bs_str_eq(ptr %r2617, ptr @.str_19)
  %r2619 = icmp ne i8 %r2618, 0
  store i1 %r2619, ptr %r2605
  br label %sc_end_519
sc_end_519:
  %r2620 = load i1, ptr %r2605
  store i64 0, ptr %r2621
  br i1 %r2620, label %if_t_520, label %if_e_521
if_t_520:
  %r2622 = load i64, ptr %r28
  %r2623 = add i64 %r2622, 1
  store i64 %r2623, ptr %r28
  store i64 0, ptr %r2621
  br label %if_x_522
if_e_521:
  br label %if_x_522
if_x_522:
  %r2624 = load i64, ptr %r2621
  %r2625 = load ptr, ptr %r2589
  call void @bs_dec_rc(ptr %r2625)
  %r2626 = load ptr, ptr %r2563
  call void @bs_dec_rc(ptr %r2626)
  br label %w_c_505
w_e_507:
  %r2628 = load i64, ptr %r28
  %r2629 = load i64, ptr %r10
  %r2630 = icmp slt i64 %r2628, %r2629
  store i1 %r2630, ptr %r2627
  br i1 %r2630, label %sc_rhs_523, label %sc_end_524
sc_rhs_523:
  %r2631 = load ptr, ptr %r5
  %r2632 = load i64, ptr %r28
  %r2633 = getelementptr inbounds i8, ptr %r2631, i64 24
  %r2634 = load ptr, ptr %r2633
  %r2635 = getelementptr inbounds i64, ptr %r2634, i64 %r2632
  %r2636 = load i64, ptr %r2635
  %r2637 = inttoptr i64 %r2636 to ptr
  %r2638 = getelementptr inbounds i8, ptr %r2637, i64 24
  %r2639 = load ptr, ptr %r2638
  %r2640 = call i8 @bs_str_eq(ptr %r2639, ptr @.str_10)
  %r2641 = icmp ne i8 %r2640, 0
  store i1 %r2641, ptr %r2627
  br label %sc_end_524
sc_end_524:
  %r2642 = load i1, ptr %r2627
  store i64 0, ptr %r2643
  br i1 %r2642, label %if_t_525, label %if_e_526
if_t_525:
  %r2644 = load i64, ptr %r28
  %r2645 = add i64 %r2644, 1
  store i64 %r2645, ptr %r28
  store i64 0, ptr %r2643
  br label %if_x_527
if_e_526:
  br label %if_x_527
if_x_527:
  %r2646 = load i64, ptr %r2643
  store ptr @.str_8, ptr %r2647
  %r2648 = load ptr, ptr %r5
  %r2649 = load i64, ptr %r28
  %r2650 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r2648, i64 %r2649)
  store i64 %r2650, ptr %r28
  %r2652 = load i64, ptr %r28
  %r2653 = load i64, ptr %r10
  %r2654 = icmp slt i64 %r2652, %r2653
  store i1 %r2654, ptr %r2651
  br i1 %r2654, label %sc_rhs_528, label %sc_end_529
sc_rhs_528:
  %r2655 = load ptr, ptr %r5
  %r2656 = load i64, ptr %r28
  %r2657 = getelementptr inbounds i8, ptr %r2655, i64 24
  %r2658 = load ptr, ptr %r2657
  %r2659 = getelementptr inbounds i64, ptr %r2658, i64 %r2656
  %r2660 = load i64, ptr %r2659
  %r2661 = inttoptr i64 %r2660 to ptr
  %r2662 = getelementptr inbounds i8, ptr %r2661, i64 24
  %r2663 = load ptr, ptr %r2662
  %r2664 = call i8 @bs_str_eq(ptr %r2663, ptr @.str_73)
  %r2665 = icmp ne i8 %r2664, 0
  store i1 %r2665, ptr %r2651
  br label %sc_end_529
sc_end_529:
  %r2666 = load i1, ptr %r2651
  store i64 0, ptr %r2667
  br i1 %r2666, label %if_t_530, label %if_e_531
if_t_530:
  %r2668 = load ptr, ptr %r5
  %r2669 = load i64, ptr %r28
  %r2670 = add i64 %r2669, 1
  %r2671 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r2668, i64 %r2670)
  store ptr %r2671, ptr %r2672
  %r2673 = load ptr, ptr %r2672
  %r2674 = getelementptr inbounds i8, ptr %r2673, i64 16
  %r2675 = load ptr, ptr %r2674
  call void @bs_inc_rc(ptr %r2675)
  store ptr %r2675, ptr %r2647
  %r2676 = load ptr, ptr %r2672
  %r2677 = getelementptr inbounds i8, ptr %r2676, i64 24
  %r2678 = load i64, ptr %r2677
  store i64 %r2678, ptr %r28
  %r2679 = load ptr, ptr %r2672
  call void @bs_dec_rc(ptr %r2679)
  store i64 0, ptr %r2667
  br label %if_x_532
if_e_531:
  br label %if_x_532
if_x_532:
  %r2680 = load i64, ptr %r2667
  %r2681 = load ptr, ptr %r5
  %r2682 = load i64, ptr %r28
  %r2683 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r2681, i64 %r2682)
  store ptr %r2683, ptr %r2684
  %r2685 = load ptr, ptr %r25
  %r2686 = call ptr @bs_alloc(i32 6, i32 7, i64 56)
  %r2688 = load i1, ptr %r653
  store i1 %r2688, ptr %r2687
  br i1 %r2688, label %sc_end_534, label %sc_rhs_533
sc_rhs_533:
  %r2689 = load i1, ptr %r1587
  store i1 %r2689, ptr %r2687
  br label %sc_end_534
sc_end_534:
  %r2690 = load i1, ptr %r2687
  %r2691 = getelementptr inbounds i8, ptr %r2686, i64 16
  store i1 %r2690, ptr %r2691
  %r2692 = load i1, ptr %r1587
  %r2693 = getelementptr inbounds i8, ptr %r2686, i64 24
  store i1 %r2692, ptr %r2693
  %r2694 = load ptr, ptr %r2399
  call void @bs_inc_rc(ptr %r2694)
  %r2695 = getelementptr inbounds i8, ptr %r2686, i64 32
  store ptr %r2694, ptr %r2695
  %r2696 = load ptr, ptr %r2405
  call void @bs_inc_rc(ptr %r2696)
  %r2697 = getelementptr inbounds i8, ptr %r2686, i64 40
  store ptr %r2696, ptr %r2697
  %r2698 = load ptr, ptr %r2529
  call void @bs_inc_rc(ptr %r2698)
  %r2699 = getelementptr inbounds i8, ptr %r2686, i64 48
  store ptr %r2698, ptr %r2699
  %r2700 = load ptr, ptr %r2647
  call void @bs_inc_rc(ptr %r2700)
  %r2701 = getelementptr inbounds i8, ptr %r2686, i64 56
  store ptr %r2700, ptr %r2701
  %r2702 = load ptr, ptr %r2684
  %r2703 = getelementptr inbounds i8, ptr %r2702, i64 16
  %r2704 = load ptr, ptr %r2703
  call void @bs_inc_rc(ptr %r2704)
  %r2705 = getelementptr inbounds i8, ptr %r2686, i64 64
  store ptr %r2704, ptr %r2705
  call void @bs_inc_rc(ptr %r2686)
  %r2706 = ptrtoint ptr %r2686 to i64
  %r2707 = call ptr @bs_list_push(ptr %r2685, i64 %r2706)
  store ptr %r2707, ptr %r25
  %r2708 = load ptr, ptr %r2684
  %r2709 = getelementptr inbounds i8, ptr %r2708, i64 24
  %r2710 = load i64, ptr %r2709
  store i64 %r2710, ptr %r28
  br label %w_c_1
if_e_478:
  br label %if_x_479
if_x_479:
  %r2711 = load i64, ptr %r2388
  %r2712 = load i64, ptr %r28
  %r2713 = add i64 %r2712, 1
  store i64 %r2713, ptr %r28
  %r2714 = load ptr, ptr %r683
  call void @bs_dec_rc(ptr %r2714)
  %r2715 = load ptr, ptr %r488
  call void @bs_dec_rc(ptr %r2715)
  %r2716 = load ptr, ptr %r62
  call void @bs_dec_rc(ptr %r2716)
  br label %w_c_1
w_e_3:
  %r2717 = call ptr @bs_alloc(i32 6, i32 11, i64 88)
  %r2718 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r2718)
  %r2719 = getelementptr inbounds i8, ptr %r2717, i64 16
  store ptr %r2718, ptr %r2719
  %r2720 = load i1, ptr %r11
  %r2721 = getelementptr inbounds i8, ptr %r2717, i64 24
  store i1 %r2720, ptr %r2721
  %r2722 = load ptr, ptr %r13
  call void @bs_inc_rc(ptr %r2722)
  %r2723 = getelementptr inbounds i8, ptr %r2717, i64 32
  store ptr %r2722, ptr %r2723
  %r2724 = load ptr, ptr %r15
  call void @bs_inc_rc(ptr %r2724)
  %r2725 = getelementptr inbounds i8, ptr %r2717, i64 40
  store ptr %r2724, ptr %r2725
  %r2726 = load ptr, ptr %r17
  call void @bs_inc_rc(ptr %r2726)
  %r2727 = getelementptr inbounds i8, ptr %r2717, i64 48
  store ptr %r2726, ptr %r2727
  %r2728 = load ptr, ptr %r19
  call void @bs_inc_rc(ptr %r2728)
  %r2729 = getelementptr inbounds i8, ptr %r2717, i64 56
  store ptr %r2728, ptr %r2729
  %r2730 = load ptr, ptr %r21
  call void @bs_inc_rc(ptr %r2730)
  %r2731 = getelementptr inbounds i8, ptr %r2717, i64 64
  store ptr %r2730, ptr %r2731
  %r2732 = load ptr, ptr %r23
  call void @bs_inc_rc(ptr %r2732)
  %r2733 = getelementptr inbounds i8, ptr %r2717, i64 72
  store ptr %r2732, ptr %r2733
  %r2734 = load ptr, ptr %r25
  call void @bs_inc_rc(ptr %r2734)
  %r2735 = getelementptr inbounds i8, ptr %r2717, i64 80
  store ptr %r2734, ptr %r2735
  %r2736 = load ptr, ptr %r27
  call void @bs_inc_rc(ptr %r2736)
  %r2737 = getelementptr inbounds i8, ptr %r2717, i64 88
  store ptr %r2736, ptr %r2737
  %r2738 = load ptr, ptr %r2
  %r2739 = call ptr @bs_sha256(ptr %r2738)
  call void @bs_inc_rc(ptr %r2739)
  %r2740 = getelementptr inbounds i8, ptr %r2717, i64 96
  store ptr %r2739, ptr %r2740
  %r2741 = load ptr, ptr %r27
  %r2742 = icmp ne ptr %r2741, %r2717
  br i1 %r2742, label %arc_d_535, label %arc_s_536
arc_d_535:
  call void @bs_dec_rc(ptr %r2741)
  br label %arc_s_536
arc_s_536:
  %r2743 = load ptr, ptr %r25
  %r2744 = icmp ne ptr %r2743, %r2717
  br i1 %r2744, label %arc_d_537, label %arc_s_538
arc_d_537:
  call void @bs_dec_rc(ptr %r2743)
  br label %arc_s_538
arc_s_538:
  %r2745 = load ptr, ptr %r23
  %r2746 = icmp ne ptr %r2745, %r2717
  br i1 %r2746, label %arc_d_539, label %arc_s_540
arc_d_539:
  call void @bs_dec_rc(ptr %r2745)
  br label %arc_s_540
arc_s_540:
  %r2747 = load ptr, ptr %r21
  %r2748 = icmp ne ptr %r2747, %r2717
  br i1 %r2748, label %arc_d_541, label %arc_s_542
arc_d_541:
  call void @bs_dec_rc(ptr %r2747)
  br label %arc_s_542
arc_s_542:
  %r2749 = load ptr, ptr %r19
  %r2750 = icmp ne ptr %r2749, %r2717
  br i1 %r2750, label %arc_d_543, label %arc_s_544
arc_d_543:
  call void @bs_dec_rc(ptr %r2749)
  br label %arc_s_544
arc_s_544:
  %r2751 = load ptr, ptr %r17
  %r2752 = icmp ne ptr %r2751, %r2717
  br i1 %r2752, label %arc_d_545, label %arc_s_546
arc_d_545:
  call void @bs_dec_rc(ptr %r2751)
  br label %arc_s_546
arc_s_546:
  %r2753 = load ptr, ptr %r15
  %r2754 = icmp ne ptr %r2753, %r2717
  br i1 %r2754, label %arc_d_547, label %arc_s_548
arc_d_547:
  call void @bs_dec_rc(ptr %r2753)
  br label %arc_s_548
arc_s_548:
  %r2755 = load ptr, ptr %r13
  %r2756 = icmp ne ptr %r2755, %r2717
  br i1 %r2756, label %arc_d_549, label %arc_s_550
arc_d_549:
  call void @bs_dec_rc(ptr %r2755)
  br label %arc_s_550
arc_s_550:
  %r2757 = load ptr, ptr %r5
  %r2758 = icmp ne ptr %r2757, %r2717
  br i1 %r2758, label %arc_d_551, label %arc_s_552
arc_d_551:
  call void @bs_dec_rc(ptr %r2757)
  br label %arc_s_552
arc_s_552:
  ret ptr %r2717

}

define i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr %arg_src) {
entry:
  %r1 = alloca ptr
  store ptr %arg_src, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr @.str_78, ptr %r2)
  %r4 = getelementptr inbounds i8, ptr %r3, i64 80
  %r5 = load ptr, ptr %r4
  %r6 = getelementptr inbounds i8, ptr %r5, i64 12
  %r7 = load i32, ptr %r6
  %r8 = zext i32 %r7 to i64
  ret i64 %r8

}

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
declare ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr, ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_definition_resp(ptr, ptr, ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_extract_verifies(ptr, ptr)
declare i64 @bs_fn_core_lsp_bs_lsp_find_sym_line(ptr, ptr)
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
declare i1 @bs_fn_core_editor_bs_src_contains_ident(ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_initialize_resp(ptr)
declare ptr @bs_fn_core_tokens_bs_keyword_kind(ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_toml(ptr)
declare ptr @bs_fn_core_check_bs_check_modules_incremental(ptr, ptr, ptr)
declare i64 @bs_main()
declare ptr @bs_fn_core_check_bs_check_modules(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_decompress(ptr)
declare ptr @bs_fn_core_editor_bs_materialize_map_file(ptr)
declare ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_frame(ptr)
declare i1 @bs_fn_core_editor_bs_is_ident_byte(i64)
declare ptr @bs_fn_core_lsp_bs_lsp_document_symbols_resp(ptr, ptr, ptr)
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
declare ptr @bs_fn_core_lsp_bs_lsp_hover_text(ptr, ptr)
declare ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr, ptr)
declare i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr)
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_put(ptr, ptr, ptr)

@.str_1 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"/\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"_\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\5C\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c".\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"int\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Unit\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"i64\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"i8\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"i32\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"float\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"double\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"bool\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"i1\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"ptr\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"0.0\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"false\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"null\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"0\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"@\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c" = private constant [\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c" x i8] c\22\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\22\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"ptr null\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"ptr @\00" }, align 8
@.str_25 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c", \00" }, align 8
@.str_26 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" = constant [\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c" x ptr] [\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"]\00" }, align 8
@.str_29 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"_LEN = constant i64 \00" }, align 8
@.str_30 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [49 x i8] } { i64 -1, i32 1, i32 48, [49 x i8] c"; Brainstorm self-hosted baked capability policy\00" }, align 8
@.str_32 = private constant { i64, i32, i32, [42 x i8] } { i64 -1, i32 1, i32 41, [42 x i8] c"@BS_PKG_VERSION_DATA = private constant [\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [52 x i8] } { i64 -1, i32 1, i32 51, [52 x i8] c"@BS_PKG_VERSION = constant ptr @BS_PKG_VERSION_DATA\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"@BS_POLICY_CLI = constant i64 \00" }, align 8
@.str_35 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"@BS_POLICY_CLOCK = constant i64 \00" }, align 8
@.str_36 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"@BS_POLICY_NET = constant i64 \00" }, align 8
@.str_37 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"BS_POLICY_FS_READ\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"BS_POLICY_FS_WRITE\00" }, align 8
@.str_39 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"BS_POLICY_ENV\00" }, align 8
@.str_40 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"BS_POLICY_HTTP\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"BS_POLICY_PROC\00" }, align 8
@.str_42 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"; Brainstorm self-hosted LLVM IR\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"declare ptr @bs_alloc(i32, i32, i64)\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"declare void @bs_inc_rc(ptr)\00" }, align 8
@.str_45 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"declare void @bs_dec_rc(ptr)\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"declare void @bs_assign_dec(ptr, ptr)\00" }, align 8
@.str_47 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c"declare ptr @bs_record_reuse(ptr, i64)\00" }, align 8
@.str_48 = private constant { i64, i32, i32, [35 x i8] } { i64 -1, i32 1, i32 34, [35 x i8] c"declare ptr @bs_enum_new(i64, i64)\00" }, align 8
@.str_49 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"declare ptr @bs_list_alloc(i64)\00" }, align 8
@.str_50 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"declare ptr @bs_list_push(ptr, i64)\00" }, align 8
@.str_51 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"declare ptr @bs_list_join(ptr, ptr)\00" }, align 8
@.str_52 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c"declare ptr @bs_str_new(ptr, i64)\00" }, align 8
@.str_53 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"declare ptr @bs_str_concat(ptr, ptr)\00" }, align 8
@.str_54 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"declare i8 @bs_str_eq(ptr, ptr)\00" }, align 8
@.str_55 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"declare i64 @bs_str_len(ptr)\00" }, align 8
@.str_56 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"declare ptr @bs_str_trim(ptr)\00" }, align 8
@.str_57 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"declare ptr @bs_str_upper(ptr)\00" }, align 8
@.str_58 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"declare ptr @bs_str_lower(ptr)\00" }, align 8
@.str_59 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"declare i8 @bs_str_contains(ptr, ptr)\00" }, align 8
@.str_60 = private constant { i64, i32, i32, [41 x i8] } { i64 -1, i32 1, i32 40, [41 x i8] c"declare i8 @bs_str_starts_with(ptr, ptr)\00" }, align 8
@.str_61 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c"declare i8 @bs_str_ends_with(ptr, ptr)\00" }, align 8
@.str_62 = private constant { i64, i32, i32, [41 x i8] } { i64 -1, i32 1, i32 40, [41 x i8] c"declare ptr @bs_str_slice(ptr, i64, i64)\00" }, align 8
@.str_63 = private constant { i64, i32, i32, [43 x i8] } { i64 -1, i32 1, i32 42, [43 x i8] c"declare ptr @bs_str_replace(ptr, ptr, ptr)\00" }, align 8
@.str_64 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c"declare i64 @bs_str_index_of(ptr, ptr)\00" }, align 8
@.str_65 = private constant { i64, i32, i32, [49 x i8] } { i64 -1, i32 1, i32 48, [49 x i8] c"declare i64 @bs_str_index_of_from(ptr, ptr, i64)\00" }, align 8
@.str_66 = private constant { i64, i32, i32, [51 x i8] } { i64 -1, i32 1, i32 50, [51 x i8] c"declare i64 @bs_str_count_byte(ptr, i64, i64, i64)\00" }, align 8
@.str_67 = private constant { i64, i32, i32, [44 x i8] } { i64 -1, i32 1, i32 43, [44 x i8] c"declare i64 @bs_str_last_index_of(ptr, ptr)\00" }, align 8
@.str_68 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"declare ptr @bs_str_split(ptr, ptr)\00" }, align 8
@.str_69 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"declare ptr @bs_str_lines(ptr)\00" }, align 8
@.str_70 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"declare ptr @bs_str_to_int(ptr)\00" }, align 8
@.str_71 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"declare ptr @bs_int_to_str(i64)\00" }, align 8
@.str_72 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"declare ptr @bs_bool_to_str(i8)\00" }, align 8
@.str_73 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"declare ptr @bs_float_to_str(double)\00" }, align 8
@.str_74 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"declare ptr @bs_bytes_from_str(ptr)\00" }, align 8
@.str_75 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c"declare ptr @bs_bytes_to_hex(ptr)\00" }, align 8
@.str_76 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"declare ptr @bs_bytes_from_hex(ptr)\00" }, align 8
@.str_77 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"declare void @bs_arena_begin()\00" }, align 8
@.str_78 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"declare void @bs_arena_end()\00" }, align 8
@.str_79 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"declare i64 @bs_arena_used()\00" }, align 8
@.str_80 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c"declare ptr @bs_arena_persist_str(ptr)\00" }, align 8
@.str_81 = private constant { i64, i32, i32, [41 x i8] } { i64 -1, i32 1, i32 40, [41 x i8] c"declare ptr @bs_arena_persist_bytes(ptr)\00" }, align 8
@.str_82 = private constant { i64, i32, i32, [43 x i8] } { i64 -1, i32 1, i32 42, [43 x i8] c"declare ptr @bs_bytes_slice(ptr, i64, i64)\00" }, align 8
@.str_83 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c"declare ptr @bs_bytes_append(ptr, ptr)\00" }, align 8
@.str_84 = private constant { i64, i32, i32, [41 x i8] } { i64 -1, i32 1, i32 40, [41 x i8] c"declare i64 @bs_bytes_read_i32(ptr, i64)\00" }, align 8
@.str_85 = private constant { i64, i32, i32, [48 x i8] } { i64 -1, i32 1, i32 47, [48 x i8] c"declare void @bs_bytes_write_i32(ptr, i64, i64)\00" }, align 8
@.str_86 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"declare ptr @bs_intbuf_from_list(ptr)\00" }, align 8
@.str_87 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c"declare ptr @bs_floatbuf_from_list(ptr)\00" }, align 8
@.str_88 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"declare ptr @bs_bytebuf_new()\00" }, align 8
@.str_89 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c"declare void @bs_bytebuf_push(ptr, i64)\00" }, align 8
@.str_90 = private constant { i64, i32, i32, [46 x i8] } { i64 -1, i32 1, i32 45, [46 x i8] c"declare void @bs_bytebuf_push_bytes(ptr, ptr)\00" }, align 8
@.str_91 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"declare i64 @bs_bytebuf_len(ptr)\00" }, align 8
@.str_92 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"declare ptr @bs_bytebuf_to_bytes(ptr)\00" }, align 8
@.str_93 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"declare ptr @bs_bytebuf_to_list(ptr)\00" }, align 8
@.str_94 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"declare ptr @bs_strbuf_new()\00" }, align 8
@.str_95 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c"declare void @bs_strbuf_push(ptr, ptr)\00" }, align 8
@.str_96 = private constant { i64, i32, i32, [44 x i8] } { i64 -1, i32 1, i32 43, [44 x i8] c"declare void @bs_strbuf_push_line(ptr, ptr)\00" }, align 8
@.str_97 = private constant { i64, i32, i32, [43 x i8] } { i64 -1, i32 1, i32 42, [43 x i8] c"declare void @bs_strbuf_push_int(ptr, i64)\00" }, align 8
@.str_98 = private constant { i64, i32, i32, [44 x i8] } { i64 -1, i32 1, i32 43, [44 x i8] c"declare void @bs_strbuf_push_byte(ptr, i64)\00" }, align 8
@.str_99 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"declare i64 @bs_strbuf_len(ptr)\00" }, align 8
@.str_100 = private constant { i64, i32, i32, [35 x i8] } { i64 -1, i32 1, i32 34, [35 x i8] c"declare ptr @bs_strbuf_to_str(ptr)\00" }, align 8
@.str_101 = private constant { i64, i32, i32, [35 x i8] } { i64 -1, i32 1, i32 34, [35 x i8] c"declare void @bs_strbuf_clear(ptr)\00" }, align 8
@.str_102 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c"declare ptr @bs_bitset_alloc(i64)\00" }, align 8
@.str_103 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"declare void @bs_bitset_set(ptr, i64)\00" }, align 8
@.str_104 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c"declare void @bs_bitset_clear(ptr, i64)\00" }, align 8
@.str_105 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"declare i8 @bs_bitset_test(ptr, i64)\00" }, align 8
@.str_106 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c"declare i64 @bs_bitset_count(ptr)\00" }, align 8
@.str_107 = private constant { i64, i32, i32, [35 x i8] } { i64 -1, i32 1, i32 34, [35 x i8] c"declare void @bs_bitset_reset(ptr)\00" }, align 8
@.str_108 = private constant { i64, i32, i32, [54 x i8] } { i64 -1, i32 1, i32 53, [54 x i8] c"declare i64 @bs_simd_dot_i64(ptr, ptr, i64, i64, i64)\00" }, align 8
@.str_109 = private constant { i64, i32, i32, [53 x i8] } { i64 -1, i32 1, i32 52, [53 x i8] c"declare i64 @bs_simd_dot_i8(ptr, ptr, i64, i64, i64)\00" }, align 8
@.str_110 = private constant { i64, i32, i32, [53 x i8] } { i64 -1, i32 1, i32 52, [53 x i8] c"declare i64 @bs_simd_sad_u8(ptr, ptr, i64, i64, i64)\00" }, align 8
@.str_111 = private constant { i64, i32, i32, [50 x i8] } { i64 -1, i32 1, i32 49, [50 x i8] c"declare void @bs_simd_add_i64(ptr, ptr, ptr, i64)\00" }, align 8
@.str_112 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"declare i64 @bs_par_num_cpus()\00" }, align 8
@.str_113 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"declare ptr @bs_par_map_int(ptr, ptr)\00" }, align 8
@.str_114 = private constant { i64, i32, i32, [47 x i8] } { i64 -1, i32 1, i32 46, [47 x i8] c"declare ptr @bs_par_run_workers(i64, ptr, ptr)\00" }, align 8
@.str_115 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"declare ptr @bs_intmap_new()\00" }, align 8
@.str_116 = private constant { i64, i32, i32, [42 x i8] } { i64 -1, i32 1, i32 41, [42 x i8] c"declare ptr @bs_intmap_set(ptr, i64, i64)\00" }, align 8
@.str_117 = private constant { i64, i32, i32, [46 x i8] } { i64 -1, i32 1, i32 45, [46 x i8] c"declare ptr @bs_intmap_set_mut(ptr, i64, i64)\00" }, align 8
@.str_118 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"declare ptr @bs_intmap_get(ptr, i64)\00" }, align 8
@.str_119 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"declare i8 @bs_intmap_has(ptr, i64)\00" }, align 8
@.str_120 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c"declare ptr @bs_intmap_remove(ptr, i64)\00" }, align 8
@.str_121 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"declare i64 @bs_intmap_len(ptr)\00" }, align 8
@.str_122 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"declare ptr @bs_intmap_keys(ptr)\00" }, align 8
@.str_123 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c"declare ptr @bs_map_new()\00" }, align 8
@.str_124 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c"declare ptr @bs_map_set(ptr, ptr, i64)\00" }, align 8
@.str_125 = private constant { i64, i32, i32, [43 x i8] } { i64 -1, i32 1, i32 42, [43 x i8] c"declare ptr @bs_map_set_mut(ptr, ptr, i64)\00" }, align 8
@.str_126 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"declare ptr @bs_map_remove(ptr, ptr)\00" }, align 8
@.str_127 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c"declare ptr @bs_map_get(ptr, ptr)\00" }, align 8
@.str_128 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"declare ptr @bs_map_get_ptr(ptr, ptr)\00" }, align 8
@.str_129 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"declare i8 @bs_map_has(ptr, ptr)\00" }, align 8
@.str_130 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"declare i64 @bs_map_len(ptr)\00" }, align 8
@.str_131 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"declare ptr @bs_map_keys(ptr)\00" }, align 8
@.str_132 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c"declare i8 @bs_json_is_valid(ptr)\00" }, align 8
@.str_133 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c"declare ptr @bs_json_get_str(ptr, ptr)\00" }, align 8
@.str_134 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c"declare ptr @bs_json_get_int(ptr, ptr)\00" }, align 8
@.str_135 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c"declare ptr @bs_json_get_bool(ptr, ptr)\00" }, align 8
@.str_136 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c"declare ptr @bs_json_get_list(ptr, ptr)\00" }, align 8
@.str_137 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c"declare ptr @bs_json_get_raw(ptr, ptr)\00" }, align 8
@.str_138 = private constant { i64, i32, i32, [41 x i8] } { i64 -1, i32 1, i32 40, [41 x i8] c"declare ptr @bs_json_get_float(ptr, ptr)\00" }, align 8
@.str_139 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"declare ptr @bs_json_escape(ptr)\00" }, align 8
@.str_140 = private constant { i64, i32, i32, [27 x i8] } { i64 -1, i32 1, i32 26, [27 x i8] c"declare ptr @bs_chan_new()\00" }, align 8
@.str_141 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"declare i64 @bs_chan_send(ptr, i64)\00" }, align 8
@.str_142 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"declare ptr @bs_chan_recv(ptr)\00" }, align 8
@.str_143 = private constant { i64, i32, i32, [35 x i8] } { i64 -1, i32 1, i32 34, [35 x i8] c"declare ptr @bs_chan_try_recv(ptr)\00" }, align 8
@.str_144 = private constant { i64, i32, i32, [44 x i8] } { i64 -1, i32 1, i32 43, [44 x i8] c"declare ptr @bs_chan_recv_timeout(ptr, i64)\00" }, align 8
@.str_145 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"declare i64 @bs_chan_close(ptr)\00" }, align 8
@.str_146 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"declare i64 @bs_chan_len(ptr)\00" }, align 8
@.str_147 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"declare ptr @bs_task_spawn(ptr)\00" }, align 8
@.str_148 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"declare i64 @bs_task_await(ptr)\00" }, align 8
@.str_149 = private constant { i64, i32, i32, [45 x i8] } { i64 -1, i32 1, i32 44, [45 x i8] c"declare ptr @bs_task_await_timeout(ptr, i64)\00" }, align 8
@.str_150 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"declare ptr @bs_task_all(ptr)\00" }, align 8
@.str_151 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"declare void @bs_sleep_ms(i64)\00" }, align 8
@.str_152 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"declare void @bs_cli_print(ptr)\00" }, align 8
@.str_153 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"declare ptr @bs_cli_arg(i64)\00" }, align 8
@.str_154 = private constant { i64, i32, i32, [27 x i8] } { i64 -1, i32 1, i32 26, [27 x i8] c"declare ptr @bs_cli_args()\00" }, align 8
@.str_155 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"declare ptr @bs_cli_read_stdin()\00" }, align 8
@.str_156 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"declare ptr @bs_cli_read_line()\00" }, align 8
@.str_157 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"declare ptr @bs_cli_read_exact(i64)\00" }, align 8
@.str_158 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"declare void @bs_cli_write_raw(ptr)\00" }, align 8
@.str_159 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"declare i64 @bs_clock_now_unix()\00" }, align 8
@.str_160 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"declare i64 @bs_clock_now_ms()\00" }, align 8
@.str_161 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"declare ptr @bs_fs_read(ptr)\00" }, align 8
@.str_162 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"declare ptr @bs_fs_mmap(ptr)\00" }, align 8
@.str_163 = private constant { i64, i32, i32, [52 x i8] } { i64 -1, i32 1, i32 51, [52 x i8] c"declare i64 @bs_mmap_find_range(ptr, ptr, i64, i64)\00" }, align 8
@.str_164 = private constant { i64, i32, i32, [51 x i8] } { i64 -1, i32 1, i32 50, [51 x i8] c"declare i64 @bs_mmap_find_byte(ptr, i64, i64, i64)\00" }, align 8
@.str_165 = private constant { i64, i32, i32, [52 x i8] } { i64 -1, i32 1, i32 51, [52 x i8] c"declare i64 @bs_mmap_count_byte(ptr, i64, i64, i64)\00" }, align 8
@.str_166 = private constant { i64, i32, i32, [46 x i8] } { i64 -1, i32 1, i32 45, [46 x i8] c"declare ptr @bs_mmap_slice_str(ptr, i64, i64)\00" }, align 8
@.str_167 = private constant { i64, i32, i32, [35 x i8] } { i64 -1, i32 1, i32 34, [35 x i8] c"declare ptr @bs_fs_write(ptr, ptr)\00" }, align 8
@.str_168 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"declare ptr @bs_fs_append(ptr, ptr)\00" }, align 8
@.str_169 = private constant { i64, i32, i32, [35 x i8] } { i64 -1, i32 1, i32 34, [35 x i8] c"declare ptr @bs_fs_read_bytes(ptr)\00" }, align 8
@.str_170 = private constant { i64, i32, i32, [41 x i8] } { i64 -1, i32 1, i32 40, [41 x i8] c"declare ptr @bs_fs_write_bytes(ptr, ptr)\00" }, align 8
@.str_171 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"declare i8 @bs_fs_exists(ptr)\00" }, align 8
@.str_172 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"declare i8 @bs_fs_is_dir(ptr)\00" }, align 8
@.str_173 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"declare ptr @bs_fs_list_dir(ptr)\00" }, align 8
@.str_174 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"declare ptr @bs_fs_mkdir(ptr)\00" }, align 8
@.str_175 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"declare ptr @bs_fs_remove(ptr)\00" }, align 8
@.str_176 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"declare ptr @bs_env_get(ptr)\00" }, align 8
@.str_177 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"declare ptr @bs_pkg_version()\00" }, align 8
@.str_178 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"declare ptr @bs_proc_exec(ptr, ptr)\00" }, align 8
@.str_179 = private constant { i64, i32, i32, [42 x i8] } { i64 -1, i32 1, i32 41, [42 x i8] c"declare ptr @bs_proc_exec_batch(ptr, ptr)\00" }, align 8
@.str_180 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"declare ptr @bs_http_get(ptr)\00" }, align 8
@.str_181 = private constant { i64, i32, i32, [41 x i8] } { i64 -1, i32 1, i32 40, [41 x i8] c"declare ptr @bs_http_post_json(ptr, ptr)\00" }, align 8
@.str_182 = private constant { i64, i32, i32, [54 x i8] } { i64 -1, i32 1, i32 53, [54 x i8] c"declare ptr @bs_http_request_hdrs(ptr, ptr, ptr, ptr)\00" }, align 8
@.str_183 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c"declare ptr @bs_sha256(ptr)\00" }, align 8
@.str_184 = private constant { i64, i32, i32, [45 x i8] } { i64 -1, i32 1, i32 44, [45 x i8] c"declare ptr @bs_crypto_hmac_sha256(ptr, ptr)\00" }, align 8
@.str_185 = private constant { i64, i32, i32, [49 x i8] } { i64 -1, i32 1, i32 48, [49 x i8] c"declare ptr @bs_crypto_kdf_sha256(ptr, ptr, i64)\00" }, align 8
@.str_186 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c"declare ptr @bs_crypto_random_hex(i64)\00" }, align 8
@.str_187 = private constant { i64, i32, i32, [57 x i8] } { i64 -1, i32 1, i32 56, [57 x i8] c"declare double @bs_simd_dot_f64(ptr, ptr, i64, i64, i64)\00" }, align 8
@.str_188 = private constant { i64, i32, i32, [56 x i8] } { i64 -1, i32 1, i32 55, [56 x i8] c"declare double @bs_simd_l2_f64(ptr, ptr, i64, i64, i64)\00" }, align 8
@.str_189 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"declare ptr @bs_net_listen(i64)\00" }, align 8
@.str_190 = private constant { i64, i32, i32, [42 x i8] } { i64 -1, i32 1, i32 41, [42 x i8] c"declare ptr @bs_net_listen_addr(ptr, i64)\00" }, align 8
@.str_191 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"declare ptr @bs_net_accept(i64)\00" }, align 8
@.str_192 = private constant { i64, i32, i32, [35 x i8] } { i64 -1, i32 1, i32 34, [35 x i8] c"declare ptr @bs_net_read(i64, i64)\00" }, align 8
@.str_193 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"declare ptr @bs_net_write(i64, ptr)\00" }, align 8
@.str_194 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"declare void @bs_net_close(i64)\00" }, align 8
@.str_195 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"declare ptr @bs_net_connect(ptr, i64)\00" }, align 8
@.str_196 = private constant { i64, i32, i32, [41 x i8] } { i64 -1, i32 1, i32 40, [41 x i8] c"declare ptr @bs_net_read_bytes(i64, i64)\00" }, align 8
@.str_197 = private constant { i64, i32, i32, [42 x i8] } { i64 -1, i32 1, i32 41, [42 x i8] c"declare ptr @bs_net_write_bytes(i64, ptr)\00" }, align 8
@.str_198 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"declare i64 @bs_net_serve(i64, ptr)\00" }, align 8
@.str_199 = private constant { i64, i32, i32, [27 x i8] } { i64 -1, i32 1, i32 26, [27 x i8] c"declare void @bs_todo(ptr)\00" }, align 8
@.str_200 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"declare double @llvm.sqrt.f64(double)\00" }, align 8
@.str_201 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"declare double @llvm.fabs.f64(double)\00" }, align 8
@.str_202 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"declare double @llvm.log.f64(double)\00" }, align 8
@.str_203 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"declare double @llvm.log2.f64(double)\00" }, align 8
@.str_204 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"declare double @llvm.exp.f64(double)\00" }, align 8

define internal i64 @bs_fn_core_llvm_policy_bs_hex_byte(i64 %arg_n) {
entry:
  %r1 = alloca i64
  %r4 = alloca i64
  store i64 %arg_n, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp slt i64 %r2, 10
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = load i64, ptr %r1
  %r6 = add i64 48, %r5
  store i64 %r6, ptr %r4
  br label %if_x_3
if_e_2:
  %r7 = load i64, ptr %r1
  %r8 = add i64 55, %r7
  store i64 %r8, ptr %r4
  br label %if_x_3
if_x_3:
  %r9 = load i64, ptr %r4
  ret i64 %r9

}

define ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr %arg_s) {
entry:
  %r1 = alloca ptr
  %r6 = alloca i64
  %r8 = alloca ptr
  %r9 = alloca i64
  %r19 = alloca i64
  %r20 = alloca i1
  %r21 = alloca i1
  %r22 = alloca i1
  %r34 = alloca i64
  store ptr %arg_s, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds i8, ptr %r2, i64 12
  %r4 = load i32, ptr %r3
  %r5 = zext i32 %r4 to i64
  store i64 %r5, ptr %r6
  %r7 = call ptr @bs_bytebuf_new()
  store ptr %r7, ptr %r8
  store i64 0, ptr %r9
  br label %w_c_1
w_c_1:
  %r10 = load i64, ptr %r9
  %r11 = load i64, ptr %r6
  %r12 = icmp slt i64 %r10, %r11
  br i1 %r12, label %w_b_2, label %w_e_3
w_b_2:
  %r13 = load ptr, ptr %r1
  %r14 = load i64, ptr %r9
  %r15 = add i64 %r14, 16
  %r16 = getelementptr inbounds i8, ptr %r13, i64 %r15
  %r17 = load i8, ptr %r16
  %r18 = zext i8 %r17 to i64
  store i64 %r18, ptr %r19
  %r23 = load i64, ptr %r19
  %r24 = icmp sge i64 %r23, 32
  store i1 %r24, ptr %r22
  br i1 %r24, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r25 = load i64, ptr %r19
  %r26 = icmp sle i64 %r25, 126
  store i1 %r26, ptr %r22
  br label %sc_end_5
sc_end_5:
  %r27 = load i1, ptr %r22
  store i1 %r27, ptr %r21
  br i1 %r27, label %sc_rhs_6, label %sc_end_7
sc_rhs_6:
  %r28 = load i64, ptr %r19
  %r29 = icmp ne i64 %r28, 34
  store i1 %r29, ptr %r21
  br label %sc_end_7
sc_end_7:
  %r30 = load i1, ptr %r21
  store i1 %r30, ptr %r20
  br i1 %r30, label %sc_rhs_8, label %sc_end_9
sc_rhs_8:
  %r31 = load i64, ptr %r19
  %r32 = icmp ne i64 %r31, 92
  store i1 %r32, ptr %r20
  br label %sc_end_9
sc_end_9:
  %r33 = load i1, ptr %r20
  store i64 0, ptr %r34
  br i1 %r33, label %if_t_10, label %if_e_11
if_t_10:
  %r35 = load ptr, ptr %r8
  %r36 = load i64, ptr %r19
  call void @bs_bytebuf_push(ptr %r35, i64 %r36)
  store i64 0, ptr %r34
  br label %if_x_12
if_e_11:
  %r37 = load ptr, ptr %r8
  call void @bs_bytebuf_push(ptr %r37, i64 92)
  %r38 = load ptr, ptr %r8
  %r39 = load i64, ptr %r19
  %r40 = ashr i64 %r39, 4
  %r41 = and i64 %r40, 15
  %r42 = call i64 @bs_fn_core_llvm_policy_bs_hex_byte(i64 %r41)
  call void @bs_bytebuf_push(ptr %r38, i64 %r42)
  %r43 = load ptr, ptr %r8
  %r44 = load i64, ptr %r19
  %r45 = and i64 %r44, 15
  %r46 = call i64 @bs_fn_core_llvm_policy_bs_hex_byte(i64 %r45)
  call void @bs_bytebuf_push(ptr %r43, i64 %r46)
  store i64 0, ptr %r34
  br label %if_x_12
if_x_12:
  %r47 = load i64, ptr %r34
  %r48 = load i64, ptr %r9
  %r49 = add i64 %r48, 1
  store i64 %r49, ptr %r9
  br label %w_c_1
w_e_3:
  %r50 = load ptr, ptr %r8
  call void @bs_bytebuf_push(ptr %r50, i64 92)
  %r51 = load ptr, ptr %r8
  call void @bs_bytebuf_push(ptr %r51, i64 48)
  %r52 = load ptr, ptr %r8
  call void @bs_bytebuf_push(ptr %r52, i64 48)
  %r53 = load ptr, ptr %r8
  %r54 = call ptr @bs_bytebuf_to_bytes(ptr %r53)
  %r55 = getelementptr inbounds i8, ptr %r54, i64 12
  %r56 = load i32, ptr %r55
  %r57 = zext i32 %r56 to i64
  %r58 = getelementptr inbounds i8, ptr %r54, i64 16
  %r59 = call ptr @bs_str_new(ptr %r58, i64 %r57)
  %r60 = load ptr, ptr %r8
  %r61 = icmp ne ptr %r60, %r59
  br i1 %r61, label %arc_d_13, label %arc_s_14
arc_d_13:
  call void @bs_dec_rc(ptr %r60)
  br label %arc_s_14
arc_s_14:
  ret ptr %r59

}

define ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr %arg_rel) {
entry:
  %r1 = alloca ptr
  store ptr %arg_rel, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_str_replace(ptr %r2, ptr @.str_1, ptr @.str_2)
  %r4 = call ptr @bs_str_replace(ptr %r3, ptr @.str_3, ptr @.str_2)
  %r5 = call ptr @bs_str_replace(ptr %r4, ptr @.str_4, ptr @.str_2)
  ret ptr %r5

}

define ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %arg_ty) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i1
  %r10 = alloca i64
  %r16 = alloca i64
  %r22 = alloca i64
  %r28 = alloca i64
  %r34 = alloca i64
  %r37 = alloca i1
  %r38 = alloca i1
  %r58 = alloca i64
  store ptr %arg_ty, ptr %r1
  %r3 = load ptr, ptr %r1
  %r4 = call i8 @bs_str_eq(ptr %r3, ptr @.str_5)
  %r5 = icmp ne i8 %r4, 0
  store i1 %r5, ptr %r2
  br i1 %r5, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r6 = load ptr, ptr %r1
  %r7 = call i8 @bs_str_eq(ptr %r6, ptr @.str_6)
  %r8 = icmp ne i8 %r7, 0
  store i1 %r8, ptr %r2
  br label %sc_end_2
sc_end_2:
  %r9 = load i1, ptr %r2
  store i64 0, ptr %r10
  br i1 %r9, label %if_t_3, label %if_e_4
if_t_3:
  ret ptr @.str_7
if_e_4:
  br label %if_x_5
if_x_5:
  %r11 = load i64, ptr %r10
  %r12 = inttoptr i64 %r11 to ptr
  %r13 = load ptr, ptr %r1
  %r14 = call i8 @bs_str_eq(ptr %r13, ptr @.str_8)
  %r15 = icmp ne i8 %r14, 0
  store i64 0, ptr %r16
  br i1 %r15, label %if_t_6, label %if_e_7
if_t_6:
  ret ptr @.str_8
if_e_7:
  br label %if_x_8
if_x_8:
  %r17 = load i64, ptr %r16
  %r18 = inttoptr i64 %r17 to ptr
  %r19 = load ptr, ptr %r1
  %r20 = call i8 @bs_str_eq(ptr %r19, ptr @.str_9)
  %r21 = icmp ne i8 %r20, 0
  store i64 0, ptr %r22
  br i1 %r21, label %if_t_9, label %if_e_10
if_t_9:
  ret ptr @.str_9
if_e_10:
  br label %if_x_11
if_x_11:
  %r23 = load i64, ptr %r22
  %r24 = inttoptr i64 %r23 to ptr
  %r25 = load ptr, ptr %r1
  %r26 = call i8 @bs_str_eq(ptr %r25, ptr @.str_10)
  %r27 = icmp ne i8 %r26, 0
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_12, label %if_e_13
if_t_12:
  ret ptr @.str_11
if_e_13:
  br label %if_x_14
if_x_14:
  %r29 = load i64, ptr %r28
  %r30 = inttoptr i64 %r29 to ptr
  %r31 = load ptr, ptr %r1
  %r32 = call i8 @bs_str_eq(ptr %r31, ptr @.str_12)
  %r33 = icmp ne i8 %r32, 0
  store i64 0, ptr %r34
  br i1 %r33, label %if_t_15, label %if_e_16
if_t_15:
  ret ptr @.str_13
if_e_16:
  br label %if_x_17
if_x_17:
  %r35 = load i64, ptr %r34
  %r36 = inttoptr i64 %r35 to ptr
  %r39 = load ptr, ptr %r1
  %r40 = getelementptr inbounds i8, ptr %r39, i64 12
  %r41 = load i32, ptr %r40
  %r42 = zext i32 %r41 to i64
  %r43 = icmp eq i64 %r42, 1
  store i1 %r43, ptr %r38
  br i1 %r43, label %sc_rhs_18, label %sc_end_19
sc_rhs_18:
  %r44 = load ptr, ptr %r1
  %r45 = add i64 0, 16
  %r46 = getelementptr inbounds i8, ptr %r44, i64 %r45
  %r47 = load i8, ptr %r46
  %r48 = zext i8 %r47 to i64
  %r49 = icmp sge i64 %r48, 65
  store i1 %r49, ptr %r38
  br label %sc_end_19
sc_end_19:
  %r50 = load i1, ptr %r38
  store i1 %r50, ptr %r37
  br i1 %r50, label %sc_rhs_20, label %sc_end_21
sc_rhs_20:
  %r51 = load ptr, ptr %r1
  %r52 = add i64 0, 16
  %r53 = getelementptr inbounds i8, ptr %r51, i64 %r52
  %r54 = load i8, ptr %r53
  %r55 = zext i8 %r54 to i64
  %r56 = icmp sle i64 %r55, 90
  store i1 %r56, ptr %r37
  br label %sc_end_21
sc_end_21:
  %r57 = load i1, ptr %r37
  store i64 0, ptr %r58
  br i1 %r57, label %if_t_22, label %if_e_23
if_t_22:
  ret ptr @.str_7
if_e_23:
  br label %if_x_24
if_x_24:
  %r59 = load i64, ptr %r58
  %r60 = inttoptr i64 %r59 to ptr
  ret ptr @.str_14

}

define ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr %arg_ll) {
entry:
  %r1 = alloca ptr
  %r5 = alloca i64
  %r11 = alloca i64
  %r17 = alloca i64
  store ptr %arg_ll, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i8 @bs_str_eq(ptr %r2, ptr @.str_11)
  %r4 = icmp ne i8 %r3, 0
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  ret ptr @.str_15
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r5
  %r7 = inttoptr i64 %r6 to ptr
  %r8 = load ptr, ptr %r1
  %r9 = call i8 @bs_str_eq(ptr %r8, ptr @.str_13)
  %r10 = icmp ne i8 %r9, 0
  store i64 0, ptr %r11
  br i1 %r10, label %if_t_4, label %if_e_5
if_t_4:
  ret ptr @.str_16
if_e_5:
  br label %if_x_6
if_x_6:
  %r12 = load i64, ptr %r11
  %r13 = inttoptr i64 %r12 to ptr
  %r14 = load ptr, ptr %r1
  %r15 = call i8 @bs_str_eq(ptr %r14, ptr @.str_14)
  %r16 = icmp ne i8 %r15, 0
  store i64 0, ptr %r17
  br i1 %r16, label %if_t_7, label %if_e_8
if_t_7:
  ret ptr @.str_17
if_e_8:
  br label %if_x_9
if_x_9:
  %r18 = load i64, ptr %r17
  %r19 = inttoptr i64 %r18 to ptr
  ret ptr @.str_18

}

define internal ptr @bs_fn_core_llvm_policy_bs_emit_str_array(ptr %arg_prefix, ptr %arg_items) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca ptr
  %r9 = alloca i64
  %r10 = alloca i64
  %r21 = alloca ptr
  %r24 = alloca ptr
  %r30 = alloca i64
  %r54 = alloca i64
  %r57 = alloca i64
  %r59 = alloca ptr
  %r62 = alloca i64
  %r66 = alloca i64
  %r84 = alloca ptr
  store ptr %arg_prefix, ptr %r1
  store ptr %arg_items, ptr %r2
  %r3 = call ptr @bs_list_alloc(i64 0)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r2
  %r6 = getelementptr inbounds i8, ptr %r5, i64 12
  %r7 = load i32, ptr %r6
  %r8 = zext i32 %r7 to i64
  store i64 %r8, ptr %r9
  store i64 0, ptr %r10
  br label %w_c_1
w_c_1:
  %r11 = load i64, ptr %r10
  %r12 = load i64, ptr %r9
  %r13 = icmp slt i64 %r11, %r12
  br i1 %r13, label %w_b_2, label %w_e_3
w_b_2:
  %r14 = load ptr, ptr %r2
  %r15 = load i64, ptr %r10
  %r16 = getelementptr inbounds i8, ptr %r14, i64 24
  %r17 = load ptr, ptr %r16
  %r18 = getelementptr inbounds i64, ptr %r17, i64 %r15
  %r19 = load i64, ptr %r18
  %r20 = inttoptr i64 %r19 to ptr
  store ptr %r20, ptr %r21
  call void @bs_inc_rc(ptr %r20)
  %r22 = load ptr, ptr %r21
  %r23 = call ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr %r22)
  store ptr %r23, ptr %r24
  %r25 = load ptr, ptr %r21
  %r26 = getelementptr inbounds i8, ptr %r25, i64 12
  %r27 = load i32, ptr %r26
  %r28 = zext i32 %r27 to i64
  %r29 = add i64 %r28, 1
  store i64 %r29, ptr %r30
  %r31 = load ptr, ptr %r4
  %r32 = load ptr, ptr %r1
  %r33 = call ptr @bs_str_concat(ptr @.str_19, ptr %r32)
  %r34 = call ptr @bs_str_concat(ptr %r33, ptr @.str_2)
  %r35 = load i64, ptr %r10
  %r36 = call ptr @bs_int_to_str(i64 %r35)
  %r37 = call ptr @bs_str_concat(ptr %r34, ptr %r36)
  %r38 = call ptr @bs_str_concat(ptr %r37, ptr @.str_20)
  %r39 = load i64, ptr %r30
  %r40 = call ptr @bs_int_to_str(i64 %r39)
  %r41 = call ptr @bs_str_concat(ptr %r38, ptr %r40)
  %r42 = call ptr @bs_str_concat(ptr %r41, ptr @.str_21)
  %r43 = load ptr, ptr %r24
  %r44 = call ptr @bs_str_concat(ptr %r42, ptr %r43)
  %r45 = call ptr @bs_str_concat(ptr %r44, ptr @.str_22)
  call void @bs_inc_rc(ptr %r45)
  %r46 = ptrtoint ptr %r45 to i64
  %r47 = call ptr @bs_list_push(ptr %r31, i64 %r46)
  store ptr %r47, ptr %r4
  %r48 = load i64, ptr %r10
  %r49 = add i64 %r48, 1
  store i64 %r49, ptr %r10
  %r50 = load ptr, ptr %r24
  call void @bs_dec_rc(ptr %r50)
  %r51 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r51)
  br label %w_c_1
w_e_3:
  %r52 = load i64, ptr %r9
  %r53 = icmp sgt i64 %r52, 0
  store i64 0, ptr %r54
  br i1 %r53, label %if_t_4, label %if_e_5
if_t_4:
  %r55 = load i64, ptr %r9
  store i64 %r55, ptr %r54
  br label %if_x_6
if_e_5:
  store i64 1, ptr %r54
  br label %if_x_6
if_x_6:
  %r56 = load i64, ptr %r54
  store i64 %r56, ptr %r57
  %r58 = call ptr @bs_list_alloc(i64 0)
  store ptr %r58, ptr %r59
  %r60 = load i64, ptr %r9
  %r61 = icmp eq i64 %r60, 0
  store i64 0, ptr %r62
  br i1 %r61, label %if_t_7, label %if_e_8
if_t_7:
  %r63 = load ptr, ptr %r59
  call void @bs_inc_rc(ptr @.str_23)
  %r64 = ptrtoint ptr @.str_23 to i64
  %r65 = call ptr @bs_list_push(ptr %r63, i64 %r64)
  store ptr %r65, ptr %r59
  store i64 0, ptr %r62
  br label %if_x_9
if_e_8:
  store i64 0, ptr %r66
  br label %w_c_10
w_c_10:
  %r67 = load i64, ptr %r66
  %r68 = load i64, ptr %r9
  %r69 = icmp slt i64 %r67, %r68
  br i1 %r69, label %w_b_11, label %w_e_12
w_b_11:
  %r70 = load ptr, ptr %r59
  %r71 = load ptr, ptr %r1
  %r72 = call ptr @bs_str_concat(ptr @.str_24, ptr %r71)
  %r73 = call ptr @bs_str_concat(ptr %r72, ptr @.str_2)
  %r74 = load i64, ptr %r66
  %r75 = call ptr @bs_int_to_str(i64 %r74)
  %r76 = call ptr @bs_str_concat(ptr %r73, ptr %r75)
  call void @bs_inc_rc(ptr %r76)
  %r77 = ptrtoint ptr %r76 to i64
  %r78 = call ptr @bs_list_push(ptr %r70, i64 %r77)
  store ptr %r78, ptr %r59
  %r79 = load i64, ptr %r66
  %r80 = add i64 %r79, 1
  store i64 %r80, ptr %r66
  br label %w_c_10
w_e_12:
  store i64 0, ptr %r62
  br label %if_x_9
if_x_9:
  %r81 = load i64, ptr %r62
  %r82 = load ptr, ptr %r59
  %r83 = call ptr @bs_list_join(ptr %r82, ptr @.str_25)
  store ptr %r83, ptr %r84
  %r85 = load ptr, ptr %r4
  %r86 = load ptr, ptr %r1
  %r87 = call ptr @bs_str_concat(ptr @.str_19, ptr %r86)
  %r88 = call ptr @bs_str_concat(ptr %r87, ptr @.str_26)
  %r89 = load i64, ptr %r57
  %r90 = call ptr @bs_int_to_str(i64 %r89)
  %r91 = call ptr @bs_str_concat(ptr %r88, ptr %r90)
  %r92 = call ptr @bs_str_concat(ptr %r91, ptr @.str_27)
  %r93 = load ptr, ptr %r84
  %r94 = call ptr @bs_str_concat(ptr %r92, ptr %r93)
  %r95 = call ptr @bs_str_concat(ptr %r94, ptr @.str_28)
  call void @bs_inc_rc(ptr %r95)
  %r96 = ptrtoint ptr %r95 to i64
  %r97 = call ptr @bs_list_push(ptr %r85, i64 %r96)
  store ptr %r97, ptr %r4
  %r98 = load ptr, ptr %r4
  %r99 = load ptr, ptr %r1
  %r100 = call ptr @bs_str_concat(ptr @.str_19, ptr %r99)
  %r101 = call ptr @bs_str_concat(ptr %r100, ptr @.str_29)
  %r102 = load i64, ptr %r9
  %r103 = call ptr @bs_int_to_str(i64 %r102)
  %r104 = call ptr @bs_str_concat(ptr %r101, ptr %r103)
  call void @bs_inc_rc(ptr %r104)
  %r105 = ptrtoint ptr %r104 to i64
  %r106 = call ptr @bs_list_push(ptr %r98, i64 %r105)
  store ptr %r106, ptr %r4
  %r107 = load ptr, ptr %r4
  %r108 = call ptr @bs_list_join(ptr %r107, ptr @.str_30)
  %r109 = load ptr, ptr %r84
  %r110 = icmp ne ptr %r109, %r108
  br i1 %r110, label %arc_d_13, label %arc_s_14
arc_d_13:
  call void @bs_dec_rc(ptr %r109)
  br label %arc_s_14
arc_s_14:
  %r111 = load ptr, ptr %r59
  %r112 = icmp ne ptr %r111, %r108
  br i1 %r112, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r111)
  br label %arc_s_16
arc_s_16:
  %r113 = load ptr, ptr %r4
  %r114 = icmp ne ptr %r113, %r108
  br i1 %r114, label %arc_d_17, label %arc_s_18
arc_d_17:
  call void @bs_dec_rc(ptr %r113)
  br label %arc_s_18
arc_s_18:
  ret ptr %r108

}

define ptr @bs_fn_core_llvm_policy_bs_emit_policy_ll(ptr %arg_m) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r10 = alloca i64
  %r12 = alloca i64
  %r16 = alloca i64
  %r18 = alloca i64
  %r22 = alloca i64
  %r24 = alloca i64
  %r29 = alloca ptr
  %r37 = alloca i64
  store ptr %arg_m, ptr %r1
  %r2 = call ptr @bs_list_alloc(i64 0)
  store ptr %r2, ptr %r3
  %r4 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr @.str_31)
  %r5 = ptrtoint ptr @.str_31 to i64
  %r6 = call ptr @bs_list_push(ptr %r4, i64 %r5)
  store ptr %r6, ptr %r3
  %r7 = load ptr, ptr %r1
  %r8 = getelementptr inbounds i8, ptr %r7, i64 40
  %r9 = load i1, ptr %r8
  store i64 0, ptr %r10
  br i1 %r9, label %if_t_1, label %if_e_2
if_t_1:
  store i64 1, ptr %r10
  br label %if_x_3
if_e_2:
  store i64 0, ptr %r10
  br label %if_x_3
if_x_3:
  %r11 = load i64, ptr %r10
  store i64 %r11, ptr %r12
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 48
  %r15 = load i1, ptr %r14
  store i64 0, ptr %r16
  br i1 %r15, label %if_t_4, label %if_e_5
if_t_4:
  store i64 1, ptr %r16
  br label %if_x_6
if_e_5:
  store i64 0, ptr %r16
  br label %if_x_6
if_x_6:
  %r17 = load i64, ptr %r16
  store i64 %r17, ptr %r18
  %r19 = load ptr, ptr %r1
  %r20 = getelementptr inbounds i8, ptr %r19, i64 56
  %r21 = load i1, ptr %r20
  store i64 0, ptr %r22
  br i1 %r21, label %if_t_7, label %if_e_8
if_t_7:
  store i64 1, ptr %r22
  br label %if_x_9
if_e_8:
  store i64 0, ptr %r22
  br label %if_x_9
if_x_9:
  %r23 = load i64, ptr %r22
  store i64 %r23, ptr %r24
  %r25 = load ptr, ptr %r1
  %r26 = getelementptr inbounds i8, ptr %r25, i64 24
  %r27 = load ptr, ptr %r26
  %r28 = call ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr %r27)
  store ptr %r28, ptr %r29
  %r30 = load ptr, ptr %r1
  %r31 = getelementptr inbounds i8, ptr %r30, i64 24
  %r32 = load ptr, ptr %r31
  %r33 = getelementptr inbounds i8, ptr %r32, i64 12
  %r34 = load i32, ptr %r33
  %r35 = zext i32 %r34 to i64
  %r36 = add i64 %r35, 1
  store i64 %r36, ptr %r37
  %r38 = load ptr, ptr %r3
  %r39 = load i64, ptr %r37
  %r40 = call ptr @bs_int_to_str(i64 %r39)
  %r41 = call ptr @bs_str_concat(ptr @.str_32, ptr %r40)
  %r42 = call ptr @bs_str_concat(ptr %r41, ptr @.str_21)
  %r43 = load ptr, ptr %r29
  %r44 = call ptr @bs_str_concat(ptr %r42, ptr %r43)
  %r45 = call ptr @bs_str_concat(ptr %r44, ptr @.str_22)
  call void @bs_inc_rc(ptr %r45)
  %r46 = ptrtoint ptr %r45 to i64
  %r47 = call ptr @bs_list_push(ptr %r38, i64 %r46)
  store ptr %r47, ptr %r3
  %r48 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr @.str_33)
  %r49 = ptrtoint ptr @.str_33 to i64
  %r50 = call ptr @bs_list_push(ptr %r48, i64 %r49)
  store ptr %r50, ptr %r3
  %r51 = load ptr, ptr %r3
  %r52 = load i64, ptr %r12
  %r53 = call ptr @bs_int_to_str(i64 %r52)
  %r54 = call ptr @bs_str_concat(ptr @.str_34, ptr %r53)
  call void @bs_inc_rc(ptr %r54)
  %r55 = ptrtoint ptr %r54 to i64
  %r56 = call ptr @bs_list_push(ptr %r51, i64 %r55)
  store ptr %r56, ptr %r3
  %r57 = load ptr, ptr %r3
  %r58 = load i64, ptr %r18
  %r59 = call ptr @bs_int_to_str(i64 %r58)
  %r60 = call ptr @bs_str_concat(ptr @.str_35, ptr %r59)
  call void @bs_inc_rc(ptr %r60)
  %r61 = ptrtoint ptr %r60 to i64
  %r62 = call ptr @bs_list_push(ptr %r57, i64 %r61)
  store ptr %r62, ptr %r3
  %r63 = load ptr, ptr %r3
  %r64 = load i64, ptr %r24
  %r65 = call ptr @bs_int_to_str(i64 %r64)
  %r66 = call ptr @bs_str_concat(ptr @.str_36, ptr %r65)
  call void @bs_inc_rc(ptr %r66)
  %r67 = ptrtoint ptr %r66 to i64
  %r68 = call ptr @bs_list_push(ptr %r63, i64 %r67)
  store ptr %r68, ptr %r3
  %r69 = load ptr, ptr %r3
  %r70 = load ptr, ptr %r1
  %r71 = getelementptr inbounds i8, ptr %r70, i64 72
  %r72 = load ptr, ptr %r71
  %r73 = call ptr @bs_fn_core_llvm_policy_bs_emit_str_array(ptr @.str_37, ptr %r72)
  call void @bs_inc_rc(ptr %r73)
  %r74 = ptrtoint ptr %r73 to i64
  %r75 = call ptr @bs_list_push(ptr %r69, i64 %r74)
  store ptr %r75, ptr %r3
  %r76 = load ptr, ptr %r3
  %r77 = load ptr, ptr %r1
  %r78 = getelementptr inbounds i8, ptr %r77, i64 80
  %r79 = load ptr, ptr %r78
  %r80 = call ptr @bs_fn_core_llvm_policy_bs_emit_str_array(ptr @.str_38, ptr %r79)
  call void @bs_inc_rc(ptr %r80)
  %r81 = ptrtoint ptr %r80 to i64
  %r82 = call ptr @bs_list_push(ptr %r76, i64 %r81)
  store ptr %r82, ptr %r3
  %r83 = load ptr, ptr %r3
  %r84 = load ptr, ptr %r1
  %r85 = getelementptr inbounds i8, ptr %r84, i64 88
  %r86 = load ptr, ptr %r85
  %r87 = call ptr @bs_fn_core_llvm_policy_bs_emit_str_array(ptr @.str_39, ptr %r86)
  call void @bs_inc_rc(ptr %r87)
  %r88 = ptrtoint ptr %r87 to i64
  %r89 = call ptr @bs_list_push(ptr %r83, i64 %r88)
  store ptr %r89, ptr %r3
  %r90 = load ptr, ptr %r3
  %r91 = load ptr, ptr %r1
  %r92 = getelementptr inbounds i8, ptr %r91, i64 96
  %r93 = load ptr, ptr %r92
  %r94 = call ptr @bs_fn_core_llvm_policy_bs_emit_str_array(ptr @.str_40, ptr %r93)
  call void @bs_inc_rc(ptr %r94)
  %r95 = ptrtoint ptr %r94 to i64
  %r96 = call ptr @bs_list_push(ptr %r90, i64 %r95)
  store ptr %r96, ptr %r3
  %r97 = load ptr, ptr %r3
  %r98 = load ptr, ptr %r1
  %r99 = getelementptr inbounds i8, ptr %r98, i64 104
  %r100 = load ptr, ptr %r99
  %r101 = call ptr @bs_fn_core_llvm_policy_bs_emit_str_array(ptr @.str_41, ptr %r100)
  call void @bs_inc_rc(ptr %r101)
  %r102 = ptrtoint ptr %r101 to i64
  %r103 = call ptr @bs_list_push(ptr %r97, i64 %r102)
  store ptr %r103, ptr %r3
  %r104 = load ptr, ptr %r3
  %r105 = call ptr @bs_list_join(ptr %r104, ptr @.str_30)
  %r106 = load ptr, ptr %r29
  %r107 = icmp ne ptr %r106, %r105
  br i1 %r107, label %arc_d_10, label %arc_s_11
arc_d_10:
  call void @bs_dec_rc(ptr %r106)
  br label %arc_s_11
arc_s_11:
  %r108 = load ptr, ptr %r3
  %r109 = icmp ne ptr %r108, %r105
  br i1 %r109, label %arc_d_12, label %arc_s_13
arc_d_12:
  call void @bs_dec_rc(ptr %r108)
  br label %arc_s_13
arc_s_13:
  ret ptr %r105

}

define ptr @bs_fn_core_llvm_policy_bs_emit_runtime_decls() {
entry:
  %r2 = alloca ptr
  %r1 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1, ptr %r2
  %r3 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_42)
  %r4 = ptrtoint ptr @.str_42 to i64
  %r5 = call ptr @bs_list_push(ptr %r3, i64 %r4)
  store ptr %r5, ptr %r2
  %r6 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_43)
  %r7 = ptrtoint ptr @.str_43 to i64
  %r8 = call ptr @bs_list_push(ptr %r6, i64 %r7)
  store ptr %r8, ptr %r2
  %r9 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_44)
  %r10 = ptrtoint ptr @.str_44 to i64
  %r11 = call ptr @bs_list_push(ptr %r9, i64 %r10)
  store ptr %r11, ptr %r2
  %r12 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_45)
  %r13 = ptrtoint ptr @.str_45 to i64
  %r14 = call ptr @bs_list_push(ptr %r12, i64 %r13)
  store ptr %r14, ptr %r2
  %r15 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_46)
  %r16 = ptrtoint ptr @.str_46 to i64
  %r17 = call ptr @bs_list_push(ptr %r15, i64 %r16)
  store ptr %r17, ptr %r2
  %r18 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_47)
  %r19 = ptrtoint ptr @.str_47 to i64
  %r20 = call ptr @bs_list_push(ptr %r18, i64 %r19)
  store ptr %r20, ptr %r2
  %r21 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_48)
  %r22 = ptrtoint ptr @.str_48 to i64
  %r23 = call ptr @bs_list_push(ptr %r21, i64 %r22)
  store ptr %r23, ptr %r2
  %r24 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_49)
  %r25 = ptrtoint ptr @.str_49 to i64
  %r26 = call ptr @bs_list_push(ptr %r24, i64 %r25)
  store ptr %r26, ptr %r2
  %r27 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_50)
  %r28 = ptrtoint ptr @.str_50 to i64
  %r29 = call ptr @bs_list_push(ptr %r27, i64 %r28)
  store ptr %r29, ptr %r2
  %r30 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_51)
  %r31 = ptrtoint ptr @.str_51 to i64
  %r32 = call ptr @bs_list_push(ptr %r30, i64 %r31)
  store ptr %r32, ptr %r2
  %r33 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_52)
  %r34 = ptrtoint ptr @.str_52 to i64
  %r35 = call ptr @bs_list_push(ptr %r33, i64 %r34)
  store ptr %r35, ptr %r2
  %r36 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_53)
  %r37 = ptrtoint ptr @.str_53 to i64
  %r38 = call ptr @bs_list_push(ptr %r36, i64 %r37)
  store ptr %r38, ptr %r2
  %r39 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_54)
  %r40 = ptrtoint ptr @.str_54 to i64
  %r41 = call ptr @bs_list_push(ptr %r39, i64 %r40)
  store ptr %r41, ptr %r2
  %r42 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_55)
  %r43 = ptrtoint ptr @.str_55 to i64
  %r44 = call ptr @bs_list_push(ptr %r42, i64 %r43)
  store ptr %r44, ptr %r2
  %r45 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_56)
  %r46 = ptrtoint ptr @.str_56 to i64
  %r47 = call ptr @bs_list_push(ptr %r45, i64 %r46)
  store ptr %r47, ptr %r2
  %r48 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_57)
  %r49 = ptrtoint ptr @.str_57 to i64
  %r50 = call ptr @bs_list_push(ptr %r48, i64 %r49)
  store ptr %r50, ptr %r2
  %r51 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_58)
  %r52 = ptrtoint ptr @.str_58 to i64
  %r53 = call ptr @bs_list_push(ptr %r51, i64 %r52)
  store ptr %r53, ptr %r2
  %r54 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_59)
  %r55 = ptrtoint ptr @.str_59 to i64
  %r56 = call ptr @bs_list_push(ptr %r54, i64 %r55)
  store ptr %r56, ptr %r2
  %r57 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_60)
  %r58 = ptrtoint ptr @.str_60 to i64
  %r59 = call ptr @bs_list_push(ptr %r57, i64 %r58)
  store ptr %r59, ptr %r2
  %r60 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_61)
  %r61 = ptrtoint ptr @.str_61 to i64
  %r62 = call ptr @bs_list_push(ptr %r60, i64 %r61)
  store ptr %r62, ptr %r2
  %r63 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_62)
  %r64 = ptrtoint ptr @.str_62 to i64
  %r65 = call ptr @bs_list_push(ptr %r63, i64 %r64)
  store ptr %r65, ptr %r2
  %r66 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_63)
  %r67 = ptrtoint ptr @.str_63 to i64
  %r68 = call ptr @bs_list_push(ptr %r66, i64 %r67)
  store ptr %r68, ptr %r2
  %r69 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_64)
  %r70 = ptrtoint ptr @.str_64 to i64
  %r71 = call ptr @bs_list_push(ptr %r69, i64 %r70)
  store ptr %r71, ptr %r2
  %r72 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_65)
  %r73 = ptrtoint ptr @.str_65 to i64
  %r74 = call ptr @bs_list_push(ptr %r72, i64 %r73)
  store ptr %r74, ptr %r2
  %r75 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_66)
  %r76 = ptrtoint ptr @.str_66 to i64
  %r77 = call ptr @bs_list_push(ptr %r75, i64 %r76)
  store ptr %r77, ptr %r2
  %r78 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_67)
  %r79 = ptrtoint ptr @.str_67 to i64
  %r80 = call ptr @bs_list_push(ptr %r78, i64 %r79)
  store ptr %r80, ptr %r2
  %r81 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_68)
  %r82 = ptrtoint ptr @.str_68 to i64
  %r83 = call ptr @bs_list_push(ptr %r81, i64 %r82)
  store ptr %r83, ptr %r2
  %r84 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_69)
  %r85 = ptrtoint ptr @.str_69 to i64
  %r86 = call ptr @bs_list_push(ptr %r84, i64 %r85)
  store ptr %r86, ptr %r2
  %r87 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_70)
  %r88 = ptrtoint ptr @.str_70 to i64
  %r89 = call ptr @bs_list_push(ptr %r87, i64 %r88)
  store ptr %r89, ptr %r2
  %r90 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_71)
  %r91 = ptrtoint ptr @.str_71 to i64
  %r92 = call ptr @bs_list_push(ptr %r90, i64 %r91)
  store ptr %r92, ptr %r2
  %r93 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_72)
  %r94 = ptrtoint ptr @.str_72 to i64
  %r95 = call ptr @bs_list_push(ptr %r93, i64 %r94)
  store ptr %r95, ptr %r2
  %r96 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_73)
  %r97 = ptrtoint ptr @.str_73 to i64
  %r98 = call ptr @bs_list_push(ptr %r96, i64 %r97)
  store ptr %r98, ptr %r2
  %r99 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_74)
  %r100 = ptrtoint ptr @.str_74 to i64
  %r101 = call ptr @bs_list_push(ptr %r99, i64 %r100)
  store ptr %r101, ptr %r2
  %r102 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_75)
  %r103 = ptrtoint ptr @.str_75 to i64
  %r104 = call ptr @bs_list_push(ptr %r102, i64 %r103)
  store ptr %r104, ptr %r2
  %r105 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_76)
  %r106 = ptrtoint ptr @.str_76 to i64
  %r107 = call ptr @bs_list_push(ptr %r105, i64 %r106)
  store ptr %r107, ptr %r2
  %r108 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_77)
  %r109 = ptrtoint ptr @.str_77 to i64
  %r110 = call ptr @bs_list_push(ptr %r108, i64 %r109)
  store ptr %r110, ptr %r2
  %r111 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_78)
  %r112 = ptrtoint ptr @.str_78 to i64
  %r113 = call ptr @bs_list_push(ptr %r111, i64 %r112)
  store ptr %r113, ptr %r2
  %r114 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_79)
  %r115 = ptrtoint ptr @.str_79 to i64
  %r116 = call ptr @bs_list_push(ptr %r114, i64 %r115)
  store ptr %r116, ptr %r2
  %r117 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_80)
  %r118 = ptrtoint ptr @.str_80 to i64
  %r119 = call ptr @bs_list_push(ptr %r117, i64 %r118)
  store ptr %r119, ptr %r2
  %r120 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_81)
  %r121 = ptrtoint ptr @.str_81 to i64
  %r122 = call ptr @bs_list_push(ptr %r120, i64 %r121)
  store ptr %r122, ptr %r2
  %r123 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_82)
  %r124 = ptrtoint ptr @.str_82 to i64
  %r125 = call ptr @bs_list_push(ptr %r123, i64 %r124)
  store ptr %r125, ptr %r2
  %r126 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_83)
  %r127 = ptrtoint ptr @.str_83 to i64
  %r128 = call ptr @bs_list_push(ptr %r126, i64 %r127)
  store ptr %r128, ptr %r2
  %r129 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_84)
  %r130 = ptrtoint ptr @.str_84 to i64
  %r131 = call ptr @bs_list_push(ptr %r129, i64 %r130)
  store ptr %r131, ptr %r2
  %r132 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_85)
  %r133 = ptrtoint ptr @.str_85 to i64
  %r134 = call ptr @bs_list_push(ptr %r132, i64 %r133)
  store ptr %r134, ptr %r2
  %r135 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_86)
  %r136 = ptrtoint ptr @.str_86 to i64
  %r137 = call ptr @bs_list_push(ptr %r135, i64 %r136)
  store ptr %r137, ptr %r2
  %r138 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_87)
  %r139 = ptrtoint ptr @.str_87 to i64
  %r140 = call ptr @bs_list_push(ptr %r138, i64 %r139)
  store ptr %r140, ptr %r2
  %r141 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_88)
  %r142 = ptrtoint ptr @.str_88 to i64
  %r143 = call ptr @bs_list_push(ptr %r141, i64 %r142)
  store ptr %r143, ptr %r2
  %r144 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_89)
  %r145 = ptrtoint ptr @.str_89 to i64
  %r146 = call ptr @bs_list_push(ptr %r144, i64 %r145)
  store ptr %r146, ptr %r2
  %r147 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_90)
  %r148 = ptrtoint ptr @.str_90 to i64
  %r149 = call ptr @bs_list_push(ptr %r147, i64 %r148)
  store ptr %r149, ptr %r2
  %r150 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_91)
  %r151 = ptrtoint ptr @.str_91 to i64
  %r152 = call ptr @bs_list_push(ptr %r150, i64 %r151)
  store ptr %r152, ptr %r2
  %r153 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_92)
  %r154 = ptrtoint ptr @.str_92 to i64
  %r155 = call ptr @bs_list_push(ptr %r153, i64 %r154)
  store ptr %r155, ptr %r2
  %r156 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_93)
  %r157 = ptrtoint ptr @.str_93 to i64
  %r158 = call ptr @bs_list_push(ptr %r156, i64 %r157)
  store ptr %r158, ptr %r2
  %r159 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_94)
  %r160 = ptrtoint ptr @.str_94 to i64
  %r161 = call ptr @bs_list_push(ptr %r159, i64 %r160)
  store ptr %r161, ptr %r2
  %r162 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_95)
  %r163 = ptrtoint ptr @.str_95 to i64
  %r164 = call ptr @bs_list_push(ptr %r162, i64 %r163)
  store ptr %r164, ptr %r2
  %r165 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_96)
  %r166 = ptrtoint ptr @.str_96 to i64
  %r167 = call ptr @bs_list_push(ptr %r165, i64 %r166)
  store ptr %r167, ptr %r2
  %r168 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_97)
  %r169 = ptrtoint ptr @.str_97 to i64
  %r170 = call ptr @bs_list_push(ptr %r168, i64 %r169)
  store ptr %r170, ptr %r2
  %r171 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_98)
  %r172 = ptrtoint ptr @.str_98 to i64
  %r173 = call ptr @bs_list_push(ptr %r171, i64 %r172)
  store ptr %r173, ptr %r2
  %r174 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_99)
  %r175 = ptrtoint ptr @.str_99 to i64
  %r176 = call ptr @bs_list_push(ptr %r174, i64 %r175)
  store ptr %r176, ptr %r2
  %r177 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_100)
  %r178 = ptrtoint ptr @.str_100 to i64
  %r179 = call ptr @bs_list_push(ptr %r177, i64 %r178)
  store ptr %r179, ptr %r2
  %r180 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_101)
  %r181 = ptrtoint ptr @.str_101 to i64
  %r182 = call ptr @bs_list_push(ptr %r180, i64 %r181)
  store ptr %r182, ptr %r2
  %r183 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_102)
  %r184 = ptrtoint ptr @.str_102 to i64
  %r185 = call ptr @bs_list_push(ptr %r183, i64 %r184)
  store ptr %r185, ptr %r2
  %r186 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_103)
  %r187 = ptrtoint ptr @.str_103 to i64
  %r188 = call ptr @bs_list_push(ptr %r186, i64 %r187)
  store ptr %r188, ptr %r2
  %r189 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_104)
  %r190 = ptrtoint ptr @.str_104 to i64
  %r191 = call ptr @bs_list_push(ptr %r189, i64 %r190)
  store ptr %r191, ptr %r2
  %r192 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_105)
  %r193 = ptrtoint ptr @.str_105 to i64
  %r194 = call ptr @bs_list_push(ptr %r192, i64 %r193)
  store ptr %r194, ptr %r2
  %r195 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_106)
  %r196 = ptrtoint ptr @.str_106 to i64
  %r197 = call ptr @bs_list_push(ptr %r195, i64 %r196)
  store ptr %r197, ptr %r2
  %r198 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_107)
  %r199 = ptrtoint ptr @.str_107 to i64
  %r200 = call ptr @bs_list_push(ptr %r198, i64 %r199)
  store ptr %r200, ptr %r2
  %r201 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_108)
  %r202 = ptrtoint ptr @.str_108 to i64
  %r203 = call ptr @bs_list_push(ptr %r201, i64 %r202)
  store ptr %r203, ptr %r2
  %r204 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_109)
  %r205 = ptrtoint ptr @.str_109 to i64
  %r206 = call ptr @bs_list_push(ptr %r204, i64 %r205)
  store ptr %r206, ptr %r2
  %r207 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_110)
  %r208 = ptrtoint ptr @.str_110 to i64
  %r209 = call ptr @bs_list_push(ptr %r207, i64 %r208)
  store ptr %r209, ptr %r2
  %r210 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_111)
  %r211 = ptrtoint ptr @.str_111 to i64
  %r212 = call ptr @bs_list_push(ptr %r210, i64 %r211)
  store ptr %r212, ptr %r2
  %r213 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_112)
  %r214 = ptrtoint ptr @.str_112 to i64
  %r215 = call ptr @bs_list_push(ptr %r213, i64 %r214)
  store ptr %r215, ptr %r2
  %r216 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_113)
  %r217 = ptrtoint ptr @.str_113 to i64
  %r218 = call ptr @bs_list_push(ptr %r216, i64 %r217)
  store ptr %r218, ptr %r2
  %r219 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_114)
  %r220 = ptrtoint ptr @.str_114 to i64
  %r221 = call ptr @bs_list_push(ptr %r219, i64 %r220)
  store ptr %r221, ptr %r2
  %r222 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_115)
  %r223 = ptrtoint ptr @.str_115 to i64
  %r224 = call ptr @bs_list_push(ptr %r222, i64 %r223)
  store ptr %r224, ptr %r2
  %r225 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_116)
  %r226 = ptrtoint ptr @.str_116 to i64
  %r227 = call ptr @bs_list_push(ptr %r225, i64 %r226)
  store ptr %r227, ptr %r2
  %r228 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_117)
  %r229 = ptrtoint ptr @.str_117 to i64
  %r230 = call ptr @bs_list_push(ptr %r228, i64 %r229)
  store ptr %r230, ptr %r2
  %r231 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_118)
  %r232 = ptrtoint ptr @.str_118 to i64
  %r233 = call ptr @bs_list_push(ptr %r231, i64 %r232)
  store ptr %r233, ptr %r2
  %r234 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_119)
  %r235 = ptrtoint ptr @.str_119 to i64
  %r236 = call ptr @bs_list_push(ptr %r234, i64 %r235)
  store ptr %r236, ptr %r2
  %r237 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_120)
  %r238 = ptrtoint ptr @.str_120 to i64
  %r239 = call ptr @bs_list_push(ptr %r237, i64 %r238)
  store ptr %r239, ptr %r2
  %r240 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_121)
  %r241 = ptrtoint ptr @.str_121 to i64
  %r242 = call ptr @bs_list_push(ptr %r240, i64 %r241)
  store ptr %r242, ptr %r2
  %r243 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_122)
  %r244 = ptrtoint ptr @.str_122 to i64
  %r245 = call ptr @bs_list_push(ptr %r243, i64 %r244)
  store ptr %r245, ptr %r2
  %r246 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_123)
  %r247 = ptrtoint ptr @.str_123 to i64
  %r248 = call ptr @bs_list_push(ptr %r246, i64 %r247)
  store ptr %r248, ptr %r2
  %r249 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_124)
  %r250 = ptrtoint ptr @.str_124 to i64
  %r251 = call ptr @bs_list_push(ptr %r249, i64 %r250)
  store ptr %r251, ptr %r2
  %r252 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_125)
  %r253 = ptrtoint ptr @.str_125 to i64
  %r254 = call ptr @bs_list_push(ptr %r252, i64 %r253)
  store ptr %r254, ptr %r2
  %r255 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_126)
  %r256 = ptrtoint ptr @.str_126 to i64
  %r257 = call ptr @bs_list_push(ptr %r255, i64 %r256)
  store ptr %r257, ptr %r2
  %r258 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_127)
  %r259 = ptrtoint ptr @.str_127 to i64
  %r260 = call ptr @bs_list_push(ptr %r258, i64 %r259)
  store ptr %r260, ptr %r2
  %r261 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_128)
  %r262 = ptrtoint ptr @.str_128 to i64
  %r263 = call ptr @bs_list_push(ptr %r261, i64 %r262)
  store ptr %r263, ptr %r2
  %r264 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_129)
  %r265 = ptrtoint ptr @.str_129 to i64
  %r266 = call ptr @bs_list_push(ptr %r264, i64 %r265)
  store ptr %r266, ptr %r2
  %r267 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_130)
  %r268 = ptrtoint ptr @.str_130 to i64
  %r269 = call ptr @bs_list_push(ptr %r267, i64 %r268)
  store ptr %r269, ptr %r2
  %r270 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_131)
  %r271 = ptrtoint ptr @.str_131 to i64
  %r272 = call ptr @bs_list_push(ptr %r270, i64 %r271)
  store ptr %r272, ptr %r2
  %r273 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_132)
  %r274 = ptrtoint ptr @.str_132 to i64
  %r275 = call ptr @bs_list_push(ptr %r273, i64 %r274)
  store ptr %r275, ptr %r2
  %r276 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_133)
  %r277 = ptrtoint ptr @.str_133 to i64
  %r278 = call ptr @bs_list_push(ptr %r276, i64 %r277)
  store ptr %r278, ptr %r2
  %r279 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_134)
  %r280 = ptrtoint ptr @.str_134 to i64
  %r281 = call ptr @bs_list_push(ptr %r279, i64 %r280)
  store ptr %r281, ptr %r2
  %r282 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_135)
  %r283 = ptrtoint ptr @.str_135 to i64
  %r284 = call ptr @bs_list_push(ptr %r282, i64 %r283)
  store ptr %r284, ptr %r2
  %r285 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_136)
  %r286 = ptrtoint ptr @.str_136 to i64
  %r287 = call ptr @bs_list_push(ptr %r285, i64 %r286)
  store ptr %r287, ptr %r2
  %r288 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_137)
  %r289 = ptrtoint ptr @.str_137 to i64
  %r290 = call ptr @bs_list_push(ptr %r288, i64 %r289)
  store ptr %r290, ptr %r2
  %r291 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_138)
  %r292 = ptrtoint ptr @.str_138 to i64
  %r293 = call ptr @bs_list_push(ptr %r291, i64 %r292)
  store ptr %r293, ptr %r2
  %r294 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_139)
  %r295 = ptrtoint ptr @.str_139 to i64
  %r296 = call ptr @bs_list_push(ptr %r294, i64 %r295)
  store ptr %r296, ptr %r2
  %r297 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_140)
  %r298 = ptrtoint ptr @.str_140 to i64
  %r299 = call ptr @bs_list_push(ptr %r297, i64 %r298)
  store ptr %r299, ptr %r2
  %r300 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_141)
  %r301 = ptrtoint ptr @.str_141 to i64
  %r302 = call ptr @bs_list_push(ptr %r300, i64 %r301)
  store ptr %r302, ptr %r2
  %r303 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_142)
  %r304 = ptrtoint ptr @.str_142 to i64
  %r305 = call ptr @bs_list_push(ptr %r303, i64 %r304)
  store ptr %r305, ptr %r2
  %r306 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_143)
  %r307 = ptrtoint ptr @.str_143 to i64
  %r308 = call ptr @bs_list_push(ptr %r306, i64 %r307)
  store ptr %r308, ptr %r2
  %r309 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_144)
  %r310 = ptrtoint ptr @.str_144 to i64
  %r311 = call ptr @bs_list_push(ptr %r309, i64 %r310)
  store ptr %r311, ptr %r2
  %r312 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_145)
  %r313 = ptrtoint ptr @.str_145 to i64
  %r314 = call ptr @bs_list_push(ptr %r312, i64 %r313)
  store ptr %r314, ptr %r2
  %r315 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_146)
  %r316 = ptrtoint ptr @.str_146 to i64
  %r317 = call ptr @bs_list_push(ptr %r315, i64 %r316)
  store ptr %r317, ptr %r2
  %r318 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_147)
  %r319 = ptrtoint ptr @.str_147 to i64
  %r320 = call ptr @bs_list_push(ptr %r318, i64 %r319)
  store ptr %r320, ptr %r2
  %r321 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_148)
  %r322 = ptrtoint ptr @.str_148 to i64
  %r323 = call ptr @bs_list_push(ptr %r321, i64 %r322)
  store ptr %r323, ptr %r2
  %r324 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_149)
  %r325 = ptrtoint ptr @.str_149 to i64
  %r326 = call ptr @bs_list_push(ptr %r324, i64 %r325)
  store ptr %r326, ptr %r2
  %r327 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_150)
  %r328 = ptrtoint ptr @.str_150 to i64
  %r329 = call ptr @bs_list_push(ptr %r327, i64 %r328)
  store ptr %r329, ptr %r2
  %r330 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_151)
  %r331 = ptrtoint ptr @.str_151 to i64
  %r332 = call ptr @bs_list_push(ptr %r330, i64 %r331)
  store ptr %r332, ptr %r2
  %r333 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_152)
  %r334 = ptrtoint ptr @.str_152 to i64
  %r335 = call ptr @bs_list_push(ptr %r333, i64 %r334)
  store ptr %r335, ptr %r2
  %r336 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_153)
  %r337 = ptrtoint ptr @.str_153 to i64
  %r338 = call ptr @bs_list_push(ptr %r336, i64 %r337)
  store ptr %r338, ptr %r2
  %r339 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_154)
  %r340 = ptrtoint ptr @.str_154 to i64
  %r341 = call ptr @bs_list_push(ptr %r339, i64 %r340)
  store ptr %r341, ptr %r2
  %r342 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_155)
  %r343 = ptrtoint ptr @.str_155 to i64
  %r344 = call ptr @bs_list_push(ptr %r342, i64 %r343)
  store ptr %r344, ptr %r2
  %r345 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_156)
  %r346 = ptrtoint ptr @.str_156 to i64
  %r347 = call ptr @bs_list_push(ptr %r345, i64 %r346)
  store ptr %r347, ptr %r2
  %r348 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_157)
  %r349 = ptrtoint ptr @.str_157 to i64
  %r350 = call ptr @bs_list_push(ptr %r348, i64 %r349)
  store ptr %r350, ptr %r2
  %r351 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_158)
  %r352 = ptrtoint ptr @.str_158 to i64
  %r353 = call ptr @bs_list_push(ptr %r351, i64 %r352)
  store ptr %r353, ptr %r2
  %r354 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_159)
  %r355 = ptrtoint ptr @.str_159 to i64
  %r356 = call ptr @bs_list_push(ptr %r354, i64 %r355)
  store ptr %r356, ptr %r2
  %r357 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_160)
  %r358 = ptrtoint ptr @.str_160 to i64
  %r359 = call ptr @bs_list_push(ptr %r357, i64 %r358)
  store ptr %r359, ptr %r2
  %r360 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_161)
  %r361 = ptrtoint ptr @.str_161 to i64
  %r362 = call ptr @bs_list_push(ptr %r360, i64 %r361)
  store ptr %r362, ptr %r2
  %r363 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_162)
  %r364 = ptrtoint ptr @.str_162 to i64
  %r365 = call ptr @bs_list_push(ptr %r363, i64 %r364)
  store ptr %r365, ptr %r2
  %r366 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_163)
  %r367 = ptrtoint ptr @.str_163 to i64
  %r368 = call ptr @bs_list_push(ptr %r366, i64 %r367)
  store ptr %r368, ptr %r2
  %r369 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_164)
  %r370 = ptrtoint ptr @.str_164 to i64
  %r371 = call ptr @bs_list_push(ptr %r369, i64 %r370)
  store ptr %r371, ptr %r2
  %r372 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_165)
  %r373 = ptrtoint ptr @.str_165 to i64
  %r374 = call ptr @bs_list_push(ptr %r372, i64 %r373)
  store ptr %r374, ptr %r2
  %r375 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_166)
  %r376 = ptrtoint ptr @.str_166 to i64
  %r377 = call ptr @bs_list_push(ptr %r375, i64 %r376)
  store ptr %r377, ptr %r2
  %r378 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_167)
  %r379 = ptrtoint ptr @.str_167 to i64
  %r380 = call ptr @bs_list_push(ptr %r378, i64 %r379)
  store ptr %r380, ptr %r2
  %r381 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_168)
  %r382 = ptrtoint ptr @.str_168 to i64
  %r383 = call ptr @bs_list_push(ptr %r381, i64 %r382)
  store ptr %r383, ptr %r2
  %r384 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_169)
  %r385 = ptrtoint ptr @.str_169 to i64
  %r386 = call ptr @bs_list_push(ptr %r384, i64 %r385)
  store ptr %r386, ptr %r2
  %r387 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_170)
  %r388 = ptrtoint ptr @.str_170 to i64
  %r389 = call ptr @bs_list_push(ptr %r387, i64 %r388)
  store ptr %r389, ptr %r2
  %r390 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_171)
  %r391 = ptrtoint ptr @.str_171 to i64
  %r392 = call ptr @bs_list_push(ptr %r390, i64 %r391)
  store ptr %r392, ptr %r2
  %r393 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_172)
  %r394 = ptrtoint ptr @.str_172 to i64
  %r395 = call ptr @bs_list_push(ptr %r393, i64 %r394)
  store ptr %r395, ptr %r2
  %r396 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_173)
  %r397 = ptrtoint ptr @.str_173 to i64
  %r398 = call ptr @bs_list_push(ptr %r396, i64 %r397)
  store ptr %r398, ptr %r2
  %r399 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_174)
  %r400 = ptrtoint ptr @.str_174 to i64
  %r401 = call ptr @bs_list_push(ptr %r399, i64 %r400)
  store ptr %r401, ptr %r2
  %r402 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_175)
  %r403 = ptrtoint ptr @.str_175 to i64
  %r404 = call ptr @bs_list_push(ptr %r402, i64 %r403)
  store ptr %r404, ptr %r2
  %r405 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_176)
  %r406 = ptrtoint ptr @.str_176 to i64
  %r407 = call ptr @bs_list_push(ptr %r405, i64 %r406)
  store ptr %r407, ptr %r2
  %r408 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_177)
  %r409 = ptrtoint ptr @.str_177 to i64
  %r410 = call ptr @bs_list_push(ptr %r408, i64 %r409)
  store ptr %r410, ptr %r2
  %r411 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_178)
  %r412 = ptrtoint ptr @.str_178 to i64
  %r413 = call ptr @bs_list_push(ptr %r411, i64 %r412)
  store ptr %r413, ptr %r2
  %r414 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_179)
  %r415 = ptrtoint ptr @.str_179 to i64
  %r416 = call ptr @bs_list_push(ptr %r414, i64 %r415)
  store ptr %r416, ptr %r2
  %r417 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_180)
  %r418 = ptrtoint ptr @.str_180 to i64
  %r419 = call ptr @bs_list_push(ptr %r417, i64 %r418)
  store ptr %r419, ptr %r2
  %r420 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_181)
  %r421 = ptrtoint ptr @.str_181 to i64
  %r422 = call ptr @bs_list_push(ptr %r420, i64 %r421)
  store ptr %r422, ptr %r2
  %r423 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_182)
  %r424 = ptrtoint ptr @.str_182 to i64
  %r425 = call ptr @bs_list_push(ptr %r423, i64 %r424)
  store ptr %r425, ptr %r2
  %r426 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_183)
  %r427 = ptrtoint ptr @.str_183 to i64
  %r428 = call ptr @bs_list_push(ptr %r426, i64 %r427)
  store ptr %r428, ptr %r2
  %r429 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_184)
  %r430 = ptrtoint ptr @.str_184 to i64
  %r431 = call ptr @bs_list_push(ptr %r429, i64 %r430)
  store ptr %r431, ptr %r2
  %r432 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_185)
  %r433 = ptrtoint ptr @.str_185 to i64
  %r434 = call ptr @bs_list_push(ptr %r432, i64 %r433)
  store ptr %r434, ptr %r2
  %r435 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_186)
  %r436 = ptrtoint ptr @.str_186 to i64
  %r437 = call ptr @bs_list_push(ptr %r435, i64 %r436)
  store ptr %r437, ptr %r2
  %r438 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_187)
  %r439 = ptrtoint ptr @.str_187 to i64
  %r440 = call ptr @bs_list_push(ptr %r438, i64 %r439)
  store ptr %r440, ptr %r2
  %r441 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_188)
  %r442 = ptrtoint ptr @.str_188 to i64
  %r443 = call ptr @bs_list_push(ptr %r441, i64 %r442)
  store ptr %r443, ptr %r2
  %r444 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_189)
  %r445 = ptrtoint ptr @.str_189 to i64
  %r446 = call ptr @bs_list_push(ptr %r444, i64 %r445)
  store ptr %r446, ptr %r2
  %r447 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_190)
  %r448 = ptrtoint ptr @.str_190 to i64
  %r449 = call ptr @bs_list_push(ptr %r447, i64 %r448)
  store ptr %r449, ptr %r2
  %r450 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_191)
  %r451 = ptrtoint ptr @.str_191 to i64
  %r452 = call ptr @bs_list_push(ptr %r450, i64 %r451)
  store ptr %r452, ptr %r2
  %r453 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_192)
  %r454 = ptrtoint ptr @.str_192 to i64
  %r455 = call ptr @bs_list_push(ptr %r453, i64 %r454)
  store ptr %r455, ptr %r2
  %r456 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_193)
  %r457 = ptrtoint ptr @.str_193 to i64
  %r458 = call ptr @bs_list_push(ptr %r456, i64 %r457)
  store ptr %r458, ptr %r2
  %r459 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_194)
  %r460 = ptrtoint ptr @.str_194 to i64
  %r461 = call ptr @bs_list_push(ptr %r459, i64 %r460)
  store ptr %r461, ptr %r2
  %r462 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_195)
  %r463 = ptrtoint ptr @.str_195 to i64
  %r464 = call ptr @bs_list_push(ptr %r462, i64 %r463)
  store ptr %r464, ptr %r2
  %r465 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_196)
  %r466 = ptrtoint ptr @.str_196 to i64
  %r467 = call ptr @bs_list_push(ptr %r465, i64 %r466)
  store ptr %r467, ptr %r2
  %r468 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_197)
  %r469 = ptrtoint ptr @.str_197 to i64
  %r470 = call ptr @bs_list_push(ptr %r468, i64 %r469)
  store ptr %r470, ptr %r2
  %r471 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_198)
  %r472 = ptrtoint ptr @.str_198 to i64
  %r473 = call ptr @bs_list_push(ptr %r471, i64 %r472)
  store ptr %r473, ptr %r2
  %r474 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_199)
  %r475 = ptrtoint ptr @.str_199 to i64
  %r476 = call ptr @bs_list_push(ptr %r474, i64 %r475)
  store ptr %r476, ptr %r2
  %r477 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_200)
  %r478 = ptrtoint ptr @.str_200 to i64
  %r479 = call ptr @bs_list_push(ptr %r477, i64 %r478)
  store ptr %r479, ptr %r2
  %r480 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_201)
  %r481 = ptrtoint ptr @.str_201 to i64
  %r482 = call ptr @bs_list_push(ptr %r480, i64 %r481)
  store ptr %r482, ptr %r2
  %r483 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_202)
  %r484 = ptrtoint ptr @.str_202 to i64
  %r485 = call ptr @bs_list_push(ptr %r483, i64 %r484)
  store ptr %r485, ptr %r2
  %r486 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_203)
  %r487 = ptrtoint ptr @.str_203 to i64
  %r488 = call ptr @bs_list_push(ptr %r486, i64 %r487)
  store ptr %r488, ptr %r2
  %r489 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr @.str_204)
  %r490 = ptrtoint ptr @.str_204 to i64
  %r491 = call ptr @bs_list_push(ptr %r489, i64 %r490)
  store ptr %r491, ptr %r2
  %r492 = load ptr, ptr %r2
  %r493 = call ptr @bs_list_join(ptr %r492, ptr @.str_30)
  %r494 = load ptr, ptr %r2
  %r495 = icmp ne ptr %r494, %r493
  br i1 %r495, label %arc_d_1, label %arc_s_2
arc_d_1:
  call void @bs_dec_rc(ptr %r494)
  br label %arc_s_2
arc_s_2:
  ret ptr %r493

}

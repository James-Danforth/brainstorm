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
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_put(ptr, ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr)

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
@.str_75 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"test.bs\00" }, align 8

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
  %r24 = alloca i64
  %r31 = alloca i1
  %r47 = alloca i64
  %r58 = alloca ptr
  %r59 = alloca i1
  %r60 = alloca i1
  %r82 = alloca i64
  %r85 = alloca i1
  %r111 = alloca ptr
  %r112 = alloca i1
  %r113 = alloca i1
  %r128 = alloca i64
  %r140 = alloca i64
  %r148 = alloca i64
  %r152 = alloca ptr
  %r154 = alloca ptr
  %r155 = alloca i1
  %r156 = alloca i1
  %r197 = alloca i64
  %r200 = alloca i1
  %r217 = alloca i1
  %r243 = alloca i64
  %r262 = alloca i64
  %r279 = alloca i64
  %r295 = alloca i1
  %r307 = alloca i64
  %r313 = alloca i64
  %r325 = alloca ptr
  %r326 = alloca i64
  %r366 = alloca i64
  %r369 = alloca i64
  %r384 = alloca i64
  %r399 = alloca i64
  %r404 = alloca i64
  %r412 = alloca i1
  %r420 = alloca i64
  %r421 = alloca i1
  %r440 = alloca i64
  %r455 = alloca i64
  %r469 = alloca i64
  %r474 = alloca i64
  %r484 = alloca ptr
  %r485 = alloca i1
  %r503 = alloca i1
  %r519 = alloca i64
  %r522 = alloca i1
  %r538 = alloca i64
  %r541 = alloca i1
  %r567 = alloca ptr
  %r568 = alloca i1
  %r578 = alloca i64
  %r587 = alloca i1
  %r603 = alloca i64
  %r608 = alloca i1
  %r631 = alloca i1
  %r647 = alloca i64
  %r649 = alloca i1
  %r661 = alloca i64
  %r667 = alloca i64
  %r679 = alloca ptr
  %r680 = alloca i1
  %r689 = alloca i64
  %r700 = alloca ptr
  %r706 = alloca ptr
  %r707 = alloca i1
  %r723 = alloca i64
  %r726 = alloca i1
  %r743 = alloca i1
  %r769 = alloca i64
  %r785 = alloca i1
  %r801 = alloca i64
  %r809 = alloca i1
  %r825 = alloca i64
  %r830 = alloca ptr
  %r837 = alloca i1
  %r853 = alloca i64
  %r864 = alloca ptr
  %r867 = alloca i1
  %r883 = alloca i64
  %r890 = alloca ptr
  %r906 = alloca i1
  %r922 = alloca i64
  %r928 = alloca i1
  %r944 = alloca i64
  %r963 = alloca i1
  %r972 = alloca i64
  %r983 = alloca ptr
  %r989 = alloca ptr
  %r990 = alloca i1
  %r1006 = alloca i64
  %r1009 = alloca i1
  %r1026 = alloca i1
  %r1052 = alloca i64
  %r1068 = alloca i1
  %r1084 = alloca i64
  %r1092 = alloca i1
  %r1108 = alloca i64
  %r1113 = alloca ptr
  %r1120 = alloca i1
  %r1136 = alloca i64
  %r1147 = alloca ptr
  %r1151 = alloca ptr
  %r1152 = alloca i1
  %r1168 = alloca i64
  %r1173 = alloca i1
  %r1193 = alloca ptr
  %r1205 = alloca i1
  %r1221 = alloca i64
  %r1228 = alloca i1
  %r1244 = alloca i64
  %r1260 = alloca i1
  %r1276 = alloca i64
  %r1282 = alloca i1
  %r1298 = alloca i64
  %r1318 = alloca i64
  %r1321 = alloca i1
  %r1325 = alloca i1
  %r1335 = alloca i1
  %r1359 = alloca i64
  %r1363 = alloca i1
  %r1379 = alloca i64
  %r1391 = alloca ptr
  %r1394 = alloca i1
  %r1410 = alloca i64
  %r1415 = alloca ptr
  %r1422 = alloca i1
  %r1438 = alloca i64
  %r1449 = alloca ptr
  %r1452 = alloca i1
  %r1468 = alloca i64
  %r1475 = alloca ptr
  %r1491 = alloca i1
  %r1507 = alloca i64
  %r1513 = alloca i1
  %r1529 = alloca i64
  %r1533 = alloca ptr
  %r1534 = alloca i1
  %r1550 = alloca i64
  %r1555 = alloca ptr
  %r1583 = alloca i1
  %r1587 = alloca i64
  %r1590 = alloca i1
  %r1594 = alloca i1
  %r1604 = alloca i1
  %r1628 = alloca i64
  %r1635 = alloca i64
  %r1647 = alloca i1
  %r1656 = alloca i64
  %r1667 = alloca ptr
  %r1673 = alloca ptr
  %r1674 = alloca i1
  %r1690 = alloca i64
  %r1693 = alloca i1
  %r1710 = alloca i1
  %r1736 = alloca i64
  %r1752 = alloca i1
  %r1768 = alloca i64
  %r1776 = alloca i1
  %r1792 = alloca i64
  %r1797 = alloca ptr
  %r1804 = alloca i1
  %r1820 = alloca i64
  %r1831 = alloca ptr
  %r1834 = alloca i1
  %r1850 = alloca i64
  %r1857 = alloca ptr
  %r1873 = alloca i1
  %r1889 = alloca i64
  %r1895 = alloca i1
  %r1911 = alloca i64
  %r1915 = alloca ptr
  %r1919 = alloca i1
  %r1935 = alloca i64
  %r1940 = alloca ptr
  %r1952 = alloca ptr
  %r1955 = alloca i1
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
  store i64 0, ptr %r24
  br label %w_c_1
w_c_1:
  %r25 = load i64, ptr %r24
  %r26 = load i64, ptr %r10
  %r27 = icmp slt i64 %r25, %r26
  br i1 %r27, label %w_b_2, label %w_e_3
w_b_2:
  %r28 = load ptr, ptr %r5
  %r29 = load i64, ptr %r24
  %r30 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r28, i64 %r29)
  store i64 %r30, ptr %r24
  %r32 = load i64, ptr %r24
  %r33 = load i64, ptr %r10
  %r34 = icmp sge i64 %r32, %r33
  store i1 %r34, ptr %r31
  br i1 %r34, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r35 = load ptr, ptr %r5
  %r36 = load i64, ptr %r24
  %r37 = getelementptr inbounds i8, ptr %r35, i64 24
  %r38 = load ptr, ptr %r37
  %r39 = getelementptr inbounds i64, ptr %r38, i64 %r36
  %r40 = load i64, ptr %r39
  %r41 = inttoptr i64 %r40 to ptr
  %r42 = getelementptr inbounds i8, ptr %r41, i64 24
  %r43 = load ptr, ptr %r42
  %r44 = call i8 @bs_str_eq(ptr %r43, ptr @.str_3)
  %r45 = icmp ne i8 %r44, 0
  store i1 %r45, ptr %r31
  br label %sc_end_5
sc_end_5:
  %r46 = load i1, ptr %r31
  store i64 0, ptr %r47
  br i1 %r46, label %if_t_6, label %if_e_7
if_t_6:
  br label %w_e_3
if_e_7:
  br label %if_x_8
if_x_8:
  %r48 = load i64, ptr %r47
  %r49 = load ptr, ptr %r5
  %r50 = load i64, ptr %r24
  %r51 = getelementptr inbounds i8, ptr %r49, i64 24
  %r52 = load ptr, ptr %r51
  %r53 = getelementptr inbounds i64, ptr %r52, i64 %r50
  %r54 = load i64, ptr %r53
  %r55 = inttoptr i64 %r54 to ptr
  %r56 = getelementptr inbounds i8, ptr %r55, i64 24
  %r57 = load ptr, ptr %r56
  store ptr %r57, ptr %r58
  call void @bs_inc_rc(ptr %r57)
  %r61 = load ptr, ptr %r58
  %r62 = call i8 @bs_str_eq(ptr %r61, ptr @.str_59)
  %r63 = icmp ne i8 %r62, 0
  store i1 %r63, ptr %r60
  br i1 %r63, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r64 = load i64, ptr %r24
  %r65 = add i64 %r64, 1
  %r66 = load i64, ptr %r10
  %r67 = icmp slt i64 %r65, %r66
  store i1 %r67, ptr %r60
  br label %sc_end_10
sc_end_10:
  %r68 = load i1, ptr %r60
  store i1 %r68, ptr %r59
  br i1 %r68, label %sc_rhs_11, label %sc_end_12
sc_rhs_11:
  %r69 = load ptr, ptr %r5
  %r70 = load i64, ptr %r24
  %r71 = add i64 %r70, 1
  %r72 = getelementptr inbounds i8, ptr %r69, i64 24
  %r73 = load ptr, ptr %r72
  %r74 = getelementptr inbounds i64, ptr %r73, i64 %r71
  %r75 = load i64, ptr %r74
  %r76 = inttoptr i64 %r75 to ptr
  %r77 = getelementptr inbounds i8, ptr %r76, i64 24
  %r78 = load ptr, ptr %r77
  %r79 = call i8 @bs_str_eq(ptr %r78, ptr @.str_60)
  %r80 = icmp ne i8 %r79, 0
  store i1 %r80, ptr %r59
  br label %sc_end_12
sc_end_12:
  %r81 = load i1, ptr %r59
  store i64 0, ptr %r82
  br i1 %r81, label %if_t_13, label %if_e_14
if_t_13:
  store i1 false, ptr %r11
  %r83 = load i64, ptr %r24
  %r84 = add i64 %r83, 2
  store i64 %r84, ptr %r24
  br label %w_c_16
w_c_16:
  %r86 = load i64, ptr %r24
  %r87 = load i64, ptr %r10
  %r88 = icmp slt i64 %r86, %r87
  store i1 %r88, ptr %r85
  br i1 %r88, label %sc_rhs_19, label %sc_end_20
sc_rhs_19:
  %r89 = load ptr, ptr %r5
  %r90 = load i64, ptr %r24
  %r91 = getelementptr inbounds i8, ptr %r89, i64 24
  %r92 = load ptr, ptr %r91
  %r93 = getelementptr inbounds i64, ptr %r92, i64 %r90
  %r94 = load i64, ptr %r93
  %r95 = inttoptr i64 %r94 to ptr
  %r96 = getelementptr inbounds i8, ptr %r95, i64 24
  %r97 = load ptr, ptr %r96
  %r98 = call i8 @bs_str_eq(ptr %r97, ptr @.str_25)
  %r99 = icmp ne i8 %r98, 0
  %r100 = xor i1 %r99, true
  store i1 %r100, ptr %r85
  br label %sc_end_20
sc_end_20:
  %r101 = load i1, ptr %r85
  br i1 %r101, label %w_b_17, label %w_e_18
w_b_17:
  %r102 = load ptr, ptr %r5
  %r103 = load i64, ptr %r24
  %r104 = getelementptr inbounds i8, ptr %r102, i64 24
  %r105 = load ptr, ptr %r104
  %r106 = getelementptr inbounds i64, ptr %r105, i64 %r103
  %r107 = load i64, ptr %r106
  %r108 = inttoptr i64 %r107 to ptr
  %r109 = getelementptr inbounds i8, ptr %r108, i64 24
  %r110 = load ptr, ptr %r109
  store ptr %r110, ptr %r111
  call void @bs_inc_rc(ptr %r110)
  %r114 = load ptr, ptr %r111
  %r115 = call i8 @bs_str_eq(ptr %r114, ptr @.str_17)
  %r116 = icmp ne i8 %r115, 0
  %r117 = xor i1 %r116, true
  store i1 %r117, ptr %r113
  br i1 %r117, label %sc_rhs_21, label %sc_end_22
sc_rhs_21:
  %r118 = load ptr, ptr %r111
  %r119 = call i8 @bs_str_eq(ptr %r118, ptr @.str_19)
  %r120 = icmp ne i8 %r119, 0
  %r121 = xor i1 %r120, true
  store i1 %r121, ptr %r113
  br label %sc_end_22
sc_end_22:
  %r122 = load i1, ptr %r113
  store i1 %r122, ptr %r112
  br i1 %r122, label %sc_rhs_23, label %sc_end_24
sc_rhs_23:
  %r123 = load ptr, ptr %r111
  %r124 = call i8 @bs_str_eq(ptr %r123, ptr @.str_1)
  %r125 = icmp ne i8 %r124, 0
  %r126 = xor i1 %r125, true
  store i1 %r126, ptr %r112
  br label %sc_end_24
sc_end_24:
  %r127 = load i1, ptr %r112
  store i64 0, ptr %r128
  br i1 %r127, label %if_t_25, label %if_e_26
if_t_25:
  %r129 = load ptr, ptr %r13
  %r130 = load ptr, ptr %r111
  call void @bs_inc_rc(ptr %r130)
  %r131 = ptrtoint ptr %r130 to i64
  %r132 = call ptr @bs_list_push(ptr %r129, i64 %r131)
  store ptr %r132, ptr %r13
  store i64 0, ptr %r128
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r133 = load i64, ptr %r128
  %r134 = load i64, ptr %r24
  %r135 = add i64 %r134, 1
  store i64 %r135, ptr %r24
  %r136 = load ptr, ptr %r111
  call void @bs_dec_rc(ptr %r136)
  br label %w_c_16
w_e_18:
  %r137 = load i64, ptr %r24
  %r138 = load i64, ptr %r10
  %r139 = icmp slt i64 %r137, %r138
  store i64 0, ptr %r140
  br i1 %r139, label %if_t_28, label %if_e_29
if_t_28:
  %r141 = load i64, ptr %r24
  %r142 = add i64 %r141, 1
  store i64 %r142, ptr %r24
  store i64 0, ptr %r140
  br label %if_x_30
if_e_29:
  br label %if_x_30
if_x_30:
  %r143 = load i64, ptr %r140
  br label %w_c_1
if_e_14:
  br label %if_x_15
if_x_15:
  %r144 = load i64, ptr %r82
  %r145 = load ptr, ptr %r58
  %r146 = call i8 @bs_str_eq(ptr %r145, ptr @.str_61)
  %r147 = icmp ne i8 %r146, 0
  store i64 0, ptr %r148
  br i1 %r147, label %if_t_31, label %if_e_32
if_t_31:
  %r149 = load i64, ptr %r24
  %r150 = add i64 %r149, 1
  store i64 %r150, ptr %r24
  %r151 = call ptr @bs_list_alloc(i64 0)
  store ptr %r151, ptr %r152
  %r153 = call ptr @bs_list_alloc(i64 0)
  store ptr %r153, ptr %r154
  br label %w_c_34
w_c_34:
  %r157 = load i64, ptr %r24
  %r158 = load i64, ptr %r10
  %r159 = icmp slt i64 %r157, %r158
  store i1 %r159, ptr %r156
  br i1 %r159, label %sc_rhs_37, label %sc_end_38
sc_rhs_37:
  %r160 = load ptr, ptr %r5
  %r161 = load i64, ptr %r24
  %r162 = getelementptr inbounds i8, ptr %r160, i64 24
  %r163 = load ptr, ptr %r162
  %r164 = getelementptr inbounds i64, ptr %r163, i64 %r161
  %r165 = load i64, ptr %r164
  %r166 = inttoptr i64 %r165 to ptr
  %r167 = getelementptr inbounds i8, ptr %r166, i64 24
  %r168 = load ptr, ptr %r167
  %r169 = call i8 @bs_str_eq(ptr %r168, ptr @.str_1)
  %r170 = icmp ne i8 %r169, 0
  %r171 = xor i1 %r170, true
  store i1 %r171, ptr %r156
  br label %sc_end_38
sc_end_38:
  %r172 = load i1, ptr %r156
  store i1 %r172, ptr %r155
  br i1 %r172, label %sc_rhs_39, label %sc_end_40
sc_rhs_39:
  %r173 = load ptr, ptr %r5
  %r174 = load i64, ptr %r24
  %r175 = getelementptr inbounds i8, ptr %r173, i64 24
  %r176 = load ptr, ptr %r175
  %r177 = getelementptr inbounds i64, ptr %r176, i64 %r174
  %r178 = load i64, ptr %r177
  %r179 = inttoptr i64 %r178 to ptr
  %r180 = getelementptr inbounds i8, ptr %r179, i64 24
  %r181 = load ptr, ptr %r180
  %r182 = call i8 @bs_str_eq(ptr %r181, ptr @.str_3)
  %r183 = icmp ne i8 %r182, 0
  %r184 = xor i1 %r183, true
  store i1 %r184, ptr %r155
  br label %sc_end_40
sc_end_40:
  %r185 = load i1, ptr %r155
  br i1 %r185, label %w_b_35, label %w_e_36
w_b_35:
  %r186 = load ptr, ptr %r5
  %r187 = load i64, ptr %r24
  %r188 = getelementptr inbounds i8, ptr %r186, i64 24
  %r189 = load ptr, ptr %r188
  %r190 = getelementptr inbounds i64, ptr %r189, i64 %r187
  %r191 = load i64, ptr %r190
  %r192 = inttoptr i64 %r191 to ptr
  %r193 = getelementptr inbounds i8, ptr %r192, i64 24
  %r194 = load ptr, ptr %r193
  %r195 = call i8 @bs_str_eq(ptr %r194, ptr @.str_17)
  %r196 = icmp ne i8 %r195, 0
  store i64 0, ptr %r197
  br i1 %r196, label %if_t_41, label %if_e_42
if_t_41:
  %r198 = load i64, ptr %r24
  %r199 = add i64 %r198, 1
  store i64 %r199, ptr %r24
  br label %w_c_44
w_c_44:
  %r201 = load i64, ptr %r24
  %r202 = load i64, ptr %r10
  %r203 = icmp slt i64 %r201, %r202
  store i1 %r203, ptr %r200
  br i1 %r203, label %sc_rhs_47, label %sc_end_48
sc_rhs_47:
  %r204 = load ptr, ptr %r5
  %r205 = load i64, ptr %r24
  %r206 = getelementptr inbounds i8, ptr %r204, i64 24
  %r207 = load ptr, ptr %r206
  %r208 = getelementptr inbounds i64, ptr %r207, i64 %r205
  %r209 = load i64, ptr %r208
  %r210 = inttoptr i64 %r209 to ptr
  %r211 = getelementptr inbounds i8, ptr %r210, i64 24
  %r212 = load ptr, ptr %r211
  %r213 = call i8 @bs_str_eq(ptr %r212, ptr @.str_25)
  %r214 = icmp ne i8 %r213, 0
  %r215 = xor i1 %r214, true
  store i1 %r215, ptr %r200
  br label %sc_end_48
sc_end_48:
  %r216 = load i1, ptr %r200
  br i1 %r216, label %w_b_45, label %w_e_46
w_b_45:
  %r218 = load ptr, ptr %r5
  %r219 = load i64, ptr %r24
  %r220 = getelementptr inbounds i8, ptr %r218, i64 24
  %r221 = load ptr, ptr %r220
  %r222 = getelementptr inbounds i64, ptr %r221, i64 %r219
  %r223 = load i64, ptr %r222
  %r224 = inttoptr i64 %r223 to ptr
  %r225 = getelementptr inbounds i8, ptr %r224, i64 24
  %r226 = load ptr, ptr %r225
  %r227 = call i8 @bs_str_eq(ptr %r226, ptr @.str_19)
  %r228 = icmp ne i8 %r227, 0
  %r229 = xor i1 %r228, true
  store i1 %r229, ptr %r217
  br i1 %r229, label %sc_rhs_49, label %sc_end_50
sc_rhs_49:
  %r230 = load ptr, ptr %r5
  %r231 = load i64, ptr %r24
  %r232 = getelementptr inbounds i8, ptr %r230, i64 24
  %r233 = load ptr, ptr %r232
  %r234 = getelementptr inbounds i64, ptr %r233, i64 %r231
  %r235 = load i64, ptr %r234
  %r236 = inttoptr i64 %r235 to ptr
  %r237 = getelementptr inbounds i8, ptr %r236, i64 24
  %r238 = load ptr, ptr %r237
  %r239 = call i8 @bs_str_eq(ptr %r238, ptr @.str_1)
  %r240 = icmp ne i8 %r239, 0
  %r241 = xor i1 %r240, true
  store i1 %r241, ptr %r217
  br label %sc_end_50
sc_end_50:
  %r242 = load i1, ptr %r217
  store i64 0, ptr %r243
  br i1 %r242, label %if_t_51, label %if_e_52
if_t_51:
  %r244 = load ptr, ptr %r154
  %r245 = load ptr, ptr %r5
  %r246 = load i64, ptr %r24
  %r247 = getelementptr inbounds i8, ptr %r245, i64 24
  %r248 = load ptr, ptr %r247
  %r249 = getelementptr inbounds i64, ptr %r248, i64 %r246
  %r250 = load i64, ptr %r249
  %r251 = inttoptr i64 %r250 to ptr
  %r252 = getelementptr inbounds i8, ptr %r251, i64 24
  %r253 = load ptr, ptr %r252
  call void @bs_inc_rc(ptr %r253)
  %r254 = ptrtoint ptr %r253 to i64
  %r255 = call ptr @bs_list_push(ptr %r244, i64 %r254)
  store ptr %r255, ptr %r154
  store i64 0, ptr %r243
  br label %if_x_53
if_e_52:
  br label %if_x_53
if_x_53:
  %r256 = load i64, ptr %r243
  %r257 = load i64, ptr %r24
  %r258 = add i64 %r257, 1
  store i64 %r258, ptr %r24
  br label %w_c_44
w_e_46:
  %r259 = load i64, ptr %r24
  %r260 = load i64, ptr %r10
  %r261 = icmp slt i64 %r259, %r260
  store i64 0, ptr %r262
  br i1 %r261, label %if_t_54, label %if_e_55
if_t_54:
  %r263 = load i64, ptr %r24
  %r264 = add i64 %r263, 1
  store i64 %r264, ptr %r24
  store i64 0, ptr %r262
  br label %if_x_56
if_e_55:
  br label %if_x_56
if_x_56:
  %r265 = load i64, ptr %r262
  br label %w_e_36
if_e_42:
  br label %if_x_43
if_x_43:
  %r266 = load i64, ptr %r197
  %r267 = load ptr, ptr %r5
  %r268 = load i64, ptr %r24
  %r269 = getelementptr inbounds i8, ptr %r267, i64 24
  %r270 = load ptr, ptr %r269
  %r271 = getelementptr inbounds i64, ptr %r270, i64 %r268
  %r272 = load i64, ptr %r271
  %r273 = inttoptr i64 %r272 to ptr
  %r274 = getelementptr inbounds i8, ptr %r273, i64 24
  %r275 = load ptr, ptr %r274
  %r276 = call i8 @bs_str_eq(ptr %r275, ptr @.str_31)
  %r277 = icmp ne i8 %r276, 0
  %r278 = xor i1 %r277, true
  store i64 0, ptr %r279
  br i1 %r278, label %if_t_57, label %if_e_58
if_t_57:
  %r280 = load ptr, ptr %r152
  %r281 = load ptr, ptr %r5
  %r282 = load i64, ptr %r24
  %r283 = getelementptr inbounds i8, ptr %r281, i64 24
  %r284 = load ptr, ptr %r283
  %r285 = getelementptr inbounds i64, ptr %r284, i64 %r282
  %r286 = load i64, ptr %r285
  %r287 = inttoptr i64 %r286 to ptr
  %r288 = getelementptr inbounds i8, ptr %r287, i64 24
  %r289 = load ptr, ptr %r288
  call void @bs_inc_rc(ptr %r289)
  %r290 = ptrtoint ptr %r289 to i64
  %r291 = call ptr @bs_list_push(ptr %r280, i64 %r290)
  store ptr %r291, ptr %r152
  store i64 0, ptr %r279
  br label %if_x_59
if_e_58:
  br label %if_x_59
if_x_59:
  %r292 = load i64, ptr %r279
  %r293 = load i64, ptr %r24
  %r294 = add i64 %r293, 1
  store i64 %r294, ptr %r24
  br label %w_c_34
w_e_36:
  %r296 = load ptr, ptr %r154
  %r297 = getelementptr inbounds i8, ptr %r296, i64 12
  %r298 = load i32, ptr %r297
  %r299 = zext i32 %r298 to i64
  %r300 = icmp eq i64 %r299, 0
  store i1 %r300, ptr %r295
  br i1 %r300, label %sc_rhs_60, label %sc_end_61
sc_rhs_60:
  %r301 = load ptr, ptr %r152
  %r302 = getelementptr inbounds i8, ptr %r301, i64 12
  %r303 = load i32, ptr %r302
  %r304 = zext i32 %r303 to i64
  %r305 = icmp sge i64 %r304, 2
  store i1 %r305, ptr %r295
  br label %sc_end_61
sc_end_61:
  %r306 = load i1, ptr %r295
  store i64 0, ptr %r307
  br i1 %r306, label %if_t_62, label %if_e_63
if_t_62:
  %r308 = load ptr, ptr %r152
  %r309 = getelementptr inbounds i8, ptr %r308, i64 12
  %r310 = load i32, ptr %r309
  %r311 = zext i32 %r310 to i64
  %r312 = sub i64 %r311, 1
  store i64 %r312, ptr %r313
  %r314 = load ptr, ptr %r154
  %r315 = load ptr, ptr %r152
  %r316 = load i64, ptr %r313
  %r317 = getelementptr inbounds i8, ptr %r315, i64 24
  %r318 = load ptr, ptr %r317
  %r319 = getelementptr inbounds i64, ptr %r318, i64 %r316
  %r320 = load i64, ptr %r319
  %r321 = inttoptr i64 %r320 to ptr
  call void @bs_inc_rc(ptr %r321)
  %r322 = ptrtoint ptr %r321 to i64
  %r323 = call ptr @bs_list_push(ptr %r314, i64 %r322)
  store ptr %r323, ptr %r154
  %r324 = call ptr @bs_list_alloc(i64 0)
  store ptr %r324, ptr %r325
  store i64 0, ptr %r326
  br label %w_c_65
w_c_65:
  %r327 = load i64, ptr %r326
  %r328 = load i64, ptr %r313
  %r329 = icmp slt i64 %r327, %r328
  br i1 %r329, label %w_b_66, label %w_e_67
w_b_66:
  %r330 = load ptr, ptr %r325
  %r331 = load ptr, ptr %r152
  %r332 = load i64, ptr %r326
  %r333 = getelementptr inbounds i8, ptr %r331, i64 24
  %r334 = load ptr, ptr %r333
  %r335 = getelementptr inbounds i64, ptr %r334, i64 %r332
  %r336 = load i64, ptr %r335
  %r337 = inttoptr i64 %r336 to ptr
  call void @bs_inc_rc(ptr %r337)
  %r338 = ptrtoint ptr %r337 to i64
  %r339 = call ptr @bs_list_push(ptr %r330, i64 %r338)
  store ptr %r339, ptr %r325
  %r340 = load i64, ptr %r326
  %r341 = add i64 %r340, 1
  store i64 %r341, ptr %r326
  br label %w_c_65
w_e_67:
  %r342 = load ptr, ptr %r15
  %r343 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r344 = load ptr, ptr %r325
  %r345 = call ptr @bs_list_join(ptr %r344, ptr @.str_31)
  call void @bs_inc_rc(ptr %r345)
  %r346 = getelementptr inbounds i8, ptr %r343, i64 16
  store ptr %r345, ptr %r346
  %r347 = load ptr, ptr %r154
  call void @bs_inc_rc(ptr %r347)
  %r348 = getelementptr inbounds i8, ptr %r343, i64 24
  store ptr %r347, ptr %r348
  call void @bs_inc_rc(ptr %r343)
  %r349 = ptrtoint ptr %r343 to i64
  %r350 = call ptr @bs_list_push(ptr %r342, i64 %r349)
  store ptr %r350, ptr %r15
  %r351 = load ptr, ptr %r325
  call void @bs_dec_rc(ptr %r351)
  store i64 0, ptr %r307
  br label %if_x_64
if_e_63:
  %r352 = load ptr, ptr %r15
  %r353 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r354 = load ptr, ptr %r152
  %r355 = call ptr @bs_list_join(ptr %r354, ptr @.str_31)
  call void @bs_inc_rc(ptr %r355)
  %r356 = getelementptr inbounds i8, ptr %r353, i64 16
  store ptr %r355, ptr %r356
  %r357 = load ptr, ptr %r154
  call void @bs_inc_rc(ptr %r357)
  %r358 = getelementptr inbounds i8, ptr %r353, i64 24
  store ptr %r357, ptr %r358
  call void @bs_inc_rc(ptr %r353)
  %r359 = ptrtoint ptr %r353 to i64
  %r360 = call ptr @bs_list_push(ptr %r352, i64 %r359)
  store ptr %r360, ptr %r15
  store i64 0, ptr %r307
  br label %if_x_64
if_x_64:
  %r361 = load i64, ptr %r307
  br label %w_c_1
if_e_32:
  br label %if_x_33
if_x_33:
  %r362 = load i64, ptr %r148
  %r363 = load ptr, ptr %r58
  %r364 = call i8 @bs_str_eq(ptr %r363, ptr @.str_62)
  %r365 = icmp ne i8 %r364, 0
  store i64 0, ptr %r366
  br i1 %r365, label %if_t_68, label %if_e_69
if_t_68:
  %r367 = load i64, ptr %r24
  %r368 = add i64 %r367, 1
  store i64 %r368, ptr %r24
  store i64 0, ptr %r369
  br label %w_c_71
w_c_71:
  %r370 = load i64, ptr %r24
  %r371 = load i64, ptr %r10
  %r372 = icmp slt i64 %r370, %r371
  br i1 %r372, label %w_b_72, label %w_e_73
w_b_72:
  %r373 = load ptr, ptr %r5
  %r374 = load i64, ptr %r24
  %r375 = getelementptr inbounds i8, ptr %r373, i64 24
  %r376 = load ptr, ptr %r375
  %r377 = getelementptr inbounds i64, ptr %r376, i64 %r374
  %r378 = load i64, ptr %r377
  %r379 = inttoptr i64 %r378 to ptr
  %r380 = getelementptr inbounds i8, ptr %r379, i64 24
  %r381 = load ptr, ptr %r380
  %r382 = call i8 @bs_str_eq(ptr %r381, ptr @.str_17)
  %r383 = icmp ne i8 %r382, 0
  store i64 0, ptr %r384
  br i1 %r383, label %if_t_74, label %if_e_75
if_t_74:
  %r385 = load i64, ptr %r369
  %r386 = add i64 %r385, 1
  store i64 %r386, ptr %r369
  store i64 0, ptr %r384
  br label %if_x_76
if_e_75:
  br label %if_x_76
if_x_76:
  %r387 = load i64, ptr %r384
  %r388 = load ptr, ptr %r5
  %r389 = load i64, ptr %r24
  %r390 = getelementptr inbounds i8, ptr %r388, i64 24
  %r391 = load ptr, ptr %r390
  %r392 = getelementptr inbounds i64, ptr %r391, i64 %r389
  %r393 = load i64, ptr %r392
  %r394 = inttoptr i64 %r393 to ptr
  %r395 = getelementptr inbounds i8, ptr %r394, i64 24
  %r396 = load ptr, ptr %r395
  %r397 = call i8 @bs_str_eq(ptr %r396, ptr @.str_25)
  %r398 = icmp ne i8 %r397, 0
  store i64 0, ptr %r399
  br i1 %r398, label %if_t_77, label %if_e_78
if_t_77:
  %r400 = load i64, ptr %r369
  %r401 = sub i64 %r400, 1
  store i64 %r401, ptr %r369
  %r402 = load i64, ptr %r369
  %r403 = icmp sle i64 %r402, 0
  store i64 0, ptr %r404
  br i1 %r403, label %if_t_80, label %if_e_81
if_t_80:
  %r405 = load i64, ptr %r24
  %r406 = add i64 %r405, 1
  store i64 %r406, ptr %r24
  br label %w_e_73
if_e_81:
  br label %if_x_82
if_x_82:
  %r407 = load i64, ptr %r404
  store i64 %r407, ptr %r399
  br label %if_x_79
if_e_78:
  br label %if_x_79
if_x_79:
  %r408 = load i64, ptr %r399
  %r409 = load i64, ptr %r24
  %r410 = add i64 %r409, 1
  store i64 %r410, ptr %r24
  br label %w_c_71
w_e_73:
  br label %w_c_1
if_e_69:
  br label %if_x_70
if_x_70:
  %r411 = load i64, ptr %r366
  %r413 = load ptr, ptr %r58
  %r414 = call i8 @bs_str_eq(ptr %r413, ptr @.str_62)
  %r415 = icmp ne i8 %r414, 0
  store i1 %r415, ptr %r412
  br i1 %r415, label %sc_end_84, label %sc_rhs_83
sc_rhs_83:
  %r416 = load ptr, ptr %r58
  %r417 = call i8 @bs_str_eq(ptr %r416, ptr @.str_63)
  %r418 = icmp ne i8 %r417, 0
  store i1 %r418, ptr %r412
  br label %sc_end_84
sc_end_84:
  %r419 = load i1, ptr %r412
  store i64 0, ptr %r420
  br i1 %r419, label %if_t_85, label %if_e_86
if_t_85:
  br label %w_c_88
w_c_88:
  %r422 = load i64, ptr %r24
  %r423 = load i64, ptr %r10
  %r424 = icmp slt i64 %r422, %r423
  store i1 %r424, ptr %r421
  br i1 %r424, label %sc_rhs_91, label %sc_end_92
sc_rhs_91:
  %r425 = load ptr, ptr %r5
  %r426 = load i64, ptr %r24
  %r427 = getelementptr inbounds i8, ptr %r425, i64 24
  %r428 = load ptr, ptr %r427
  %r429 = getelementptr inbounds i64, ptr %r428, i64 %r426
  %r430 = load i64, ptr %r429
  %r431 = inttoptr i64 %r430 to ptr
  %r432 = getelementptr inbounds i8, ptr %r431, i64 24
  %r433 = load ptr, ptr %r432
  %r434 = call i8 @bs_str_eq(ptr %r433, ptr @.str_17)
  %r435 = icmp ne i8 %r434, 0
  %r436 = xor i1 %r435, true
  store i1 %r436, ptr %r421
  br label %sc_end_92
sc_end_92:
  %r437 = load i1, ptr %r421
  br i1 %r437, label %w_b_89, label %w_e_90
w_b_89:
  %r438 = load i64, ptr %r24
  %r439 = add i64 %r438, 1
  store i64 %r439, ptr %r24
  br label %w_c_88
w_e_90:
  store i64 0, ptr %r440
  br label %w_c_93
w_c_93:
  %r441 = load i64, ptr %r24
  %r442 = load i64, ptr %r10
  %r443 = icmp slt i64 %r441, %r442
  br i1 %r443, label %w_b_94, label %w_e_95
w_b_94:
  %r444 = load ptr, ptr %r5
  %r445 = load i64, ptr %r24
  %r446 = getelementptr inbounds i8, ptr %r444, i64 24
  %r447 = load ptr, ptr %r446
  %r448 = getelementptr inbounds i64, ptr %r447, i64 %r445
  %r449 = load i64, ptr %r448
  %r450 = inttoptr i64 %r449 to ptr
  %r451 = getelementptr inbounds i8, ptr %r450, i64 24
  %r452 = load ptr, ptr %r451
  %r453 = call i8 @bs_str_eq(ptr %r452, ptr @.str_17)
  %r454 = icmp ne i8 %r453, 0
  store i64 0, ptr %r455
  br i1 %r454, label %if_t_96, label %if_e_97
if_t_96:
  %r456 = load i64, ptr %r440
  %r457 = add i64 %r456, 1
  store i64 %r457, ptr %r440
  store i64 0, ptr %r455
  br label %if_x_98
if_e_97:
  %r458 = load ptr, ptr %r5
  %r459 = load i64, ptr %r24
  %r460 = getelementptr inbounds i8, ptr %r458, i64 24
  %r461 = load ptr, ptr %r460
  %r462 = getelementptr inbounds i64, ptr %r461, i64 %r459
  %r463 = load i64, ptr %r462
  %r464 = inttoptr i64 %r463 to ptr
  %r465 = getelementptr inbounds i8, ptr %r464, i64 24
  %r466 = load ptr, ptr %r465
  %r467 = call i8 @bs_str_eq(ptr %r466, ptr @.str_25)
  %r468 = icmp ne i8 %r467, 0
  store i64 0, ptr %r469
  br i1 %r468, label %if_t_99, label %if_e_100
if_t_99:
  %r470 = load i64, ptr %r440
  %r471 = sub i64 %r470, 1
  store i64 %r471, ptr %r440
  %r472 = load i64, ptr %r440
  %r473 = icmp sle i64 %r472, 0
  store i64 0, ptr %r474
  br i1 %r473, label %if_t_102, label %if_e_103
if_t_102:
  %r475 = load i64, ptr %r24
  %r476 = add i64 %r475, 1
  store i64 %r476, ptr %r24
  br label %w_e_95
if_e_103:
  br label %if_x_104
if_x_104:
  %r477 = load i64, ptr %r474
  store i64 %r477, ptr %r469
  br label %if_x_101
if_e_100:
  br label %if_x_101
if_x_101:
  %r478 = load i64, ptr %r469
  store i64 %r478, ptr %r455
  br label %if_x_98
if_x_98:
  %r479 = load i64, ptr %r455
  %r480 = load i64, ptr %r24
  %r481 = add i64 %r480, 1
  store i64 %r481, ptr %r24
  br label %w_c_93
w_e_95:
  br label %w_c_1
if_e_86:
  br label %if_x_87
if_x_87:
  %r482 = load i64, ptr %r420
  %r483 = call ptr @bs_list_alloc(i64 0)
  store ptr %r483, ptr %r484
  br label %w_c_105
w_c_105:
  %r486 = load i64, ptr %r24
  %r487 = load i64, ptr %r10
  %r488 = icmp slt i64 %r486, %r487
  store i1 %r488, ptr %r485
  br i1 %r488, label %sc_rhs_108, label %sc_end_109
sc_rhs_108:
  %r489 = load ptr, ptr %r5
  %r490 = load i64, ptr %r24
  %r491 = getelementptr inbounds i8, ptr %r489, i64 24
  %r492 = load ptr, ptr %r491
  %r493 = getelementptr inbounds i64, ptr %r492, i64 %r490
  %r494 = load i64, ptr %r493
  %r495 = inttoptr i64 %r494 to ptr
  %r496 = getelementptr inbounds i8, ptr %r495, i64 24
  %r497 = load ptr, ptr %r496
  %r498 = call i8 @bs_str_eq(ptr %r497, ptr @.str_64)
  %r499 = icmp ne i8 %r498, 0
  store i1 %r499, ptr %r485
  br label %sc_end_109
sc_end_109:
  %r500 = load i1, ptr %r485
  br i1 %r500, label %w_b_106, label %w_e_107
w_b_106:
  %r501 = load i64, ptr %r24
  %r502 = add i64 %r501, 1
  store i64 %r502, ptr %r24
  %r504 = load i64, ptr %r24
  %r505 = load i64, ptr %r10
  %r506 = icmp slt i64 %r504, %r505
  store i1 %r506, ptr %r503
  br i1 %r506, label %sc_rhs_110, label %sc_end_111
sc_rhs_110:
  %r507 = load ptr, ptr %r5
  %r508 = load i64, ptr %r24
  %r509 = getelementptr inbounds i8, ptr %r507, i64 24
  %r510 = load ptr, ptr %r509
  %r511 = getelementptr inbounds i64, ptr %r510, i64 %r508
  %r512 = load i64, ptr %r511
  %r513 = inttoptr i64 %r512 to ptr
  %r514 = getelementptr inbounds i8, ptr %r513, i64 24
  %r515 = load ptr, ptr %r514
  %r516 = call i8 @bs_str_eq(ptr %r515, ptr @.str_65)
  %r517 = icmp ne i8 %r516, 0
  store i1 %r517, ptr %r503
  br label %sc_end_111
sc_end_111:
  %r518 = load i1, ptr %r503
  store i64 0, ptr %r519
  br i1 %r518, label %if_t_112, label %if_e_113
if_t_112:
  %r520 = load i64, ptr %r24
  %r521 = add i64 %r520, 1
  store i64 %r521, ptr %r24
  %r523 = load i64, ptr %r24
  %r524 = load i64, ptr %r10
  %r525 = icmp slt i64 %r523, %r524
  store i1 %r525, ptr %r522
  br i1 %r525, label %sc_rhs_115, label %sc_end_116
sc_rhs_115:
  %r526 = load ptr, ptr %r5
  %r527 = load i64, ptr %r24
  %r528 = getelementptr inbounds i8, ptr %r526, i64 24
  %r529 = load ptr, ptr %r528
  %r530 = getelementptr inbounds i64, ptr %r529, i64 %r527
  %r531 = load i64, ptr %r530
  %r532 = inttoptr i64 %r531 to ptr
  %r533 = getelementptr inbounds i8, ptr %r532, i64 24
  %r534 = load ptr, ptr %r533
  %r535 = call i8 @bs_str_eq(ptr %r534, ptr @.str_9)
  %r536 = icmp ne i8 %r535, 0
  store i1 %r536, ptr %r522
  br label %sc_end_116
sc_end_116:
  %r537 = load i1, ptr %r522
  store i64 0, ptr %r538
  br i1 %r537, label %if_t_117, label %if_e_118
if_t_117:
  %r539 = load i64, ptr %r24
  %r540 = add i64 %r539, 1
  store i64 %r540, ptr %r24
  br label %w_c_120
w_c_120:
  %r542 = load i64, ptr %r24
  %r543 = load i64, ptr %r10
  %r544 = icmp slt i64 %r542, %r543
  store i1 %r544, ptr %r541
  br i1 %r544, label %sc_rhs_123, label %sc_end_124
sc_rhs_123:
  %r545 = load ptr, ptr %r5
  %r546 = load i64, ptr %r24
  %r547 = getelementptr inbounds i8, ptr %r545, i64 24
  %r548 = load ptr, ptr %r547
  %r549 = getelementptr inbounds i64, ptr %r548, i64 %r546
  %r550 = load i64, ptr %r549
  %r551 = inttoptr i64 %r550 to ptr
  %r552 = getelementptr inbounds i8, ptr %r551, i64 24
  %r553 = load ptr, ptr %r552
  %r554 = call i8 @bs_str_eq(ptr %r553, ptr @.str_10)
  %r555 = icmp ne i8 %r554, 0
  %r556 = xor i1 %r555, true
  store i1 %r556, ptr %r541
  br label %sc_end_124
sc_end_124:
  %r557 = load i1, ptr %r541
  br i1 %r557, label %w_b_121, label %w_e_122
w_b_121:
  %r558 = load ptr, ptr %r5
  %r559 = load i64, ptr %r24
  %r560 = getelementptr inbounds i8, ptr %r558, i64 24
  %r561 = load ptr, ptr %r560
  %r562 = getelementptr inbounds i64, ptr %r561, i64 %r559
  %r563 = load i64, ptr %r562
  %r564 = inttoptr i64 %r563 to ptr
  %r565 = getelementptr inbounds i8, ptr %r564, i64 24
  %r566 = load ptr, ptr %r565
  store ptr %r566, ptr %r567
  call void @bs_inc_rc(ptr %r566)
  %r569 = load ptr, ptr %r567
  %r570 = call i8 @bs_str_eq(ptr %r569, ptr @.str_19)
  %r571 = icmp ne i8 %r570, 0
  %r572 = xor i1 %r571, true
  store i1 %r572, ptr %r568
  br i1 %r572, label %sc_rhs_125, label %sc_end_126
sc_rhs_125:
  %r573 = load ptr, ptr %r567
  %r574 = call i8 @bs_str_eq(ptr %r573, ptr @.str_1)
  %r575 = icmp ne i8 %r574, 0
  %r576 = xor i1 %r575, true
  store i1 %r576, ptr %r568
  br label %sc_end_126
sc_end_126:
  %r577 = load i1, ptr %r568
  store i64 0, ptr %r578
  br i1 %r577, label %if_t_127, label %if_e_128
if_t_127:
  %r579 = load ptr, ptr %r484
  %r580 = load ptr, ptr %r567
  call void @bs_inc_rc(ptr %r580)
  %r581 = ptrtoint ptr %r580 to i64
  %r582 = call ptr @bs_list_push(ptr %r579, i64 %r581)
  store ptr %r582, ptr %r484
  store i64 0, ptr %r578
  br label %if_x_129
if_e_128:
  br label %if_x_129
if_x_129:
  %r583 = load i64, ptr %r578
  %r584 = load i64, ptr %r24
  %r585 = add i64 %r584, 1
  store i64 %r585, ptr %r24
  %r586 = load ptr, ptr %r567
  call void @bs_dec_rc(ptr %r586)
  br label %w_c_120
w_e_122:
  %r588 = load i64, ptr %r24
  %r589 = load i64, ptr %r10
  %r590 = icmp slt i64 %r588, %r589
  store i1 %r590, ptr %r587
  br i1 %r590, label %sc_rhs_130, label %sc_end_131
sc_rhs_130:
  %r591 = load ptr, ptr %r5
  %r592 = load i64, ptr %r24
  %r593 = getelementptr inbounds i8, ptr %r591, i64 24
  %r594 = load ptr, ptr %r593
  %r595 = getelementptr inbounds i64, ptr %r594, i64 %r592
  %r596 = load i64, ptr %r595
  %r597 = inttoptr i64 %r596 to ptr
  %r598 = getelementptr inbounds i8, ptr %r597, i64 24
  %r599 = load ptr, ptr %r598
  %r600 = call i8 @bs_str_eq(ptr %r599, ptr @.str_10)
  %r601 = icmp ne i8 %r600, 0
  store i1 %r601, ptr %r587
  br label %sc_end_131
sc_end_131:
  %r602 = load i1, ptr %r587
  store i64 0, ptr %r603
  br i1 %r602, label %if_t_132, label %if_e_133
if_t_132:
  %r604 = load i64, ptr %r24
  %r605 = add i64 %r604, 1
  store i64 %r605, ptr %r24
  store i64 0, ptr %r603
  br label %if_x_134
if_e_133:
  br label %if_x_134
if_x_134:
  %r606 = load i64, ptr %r603
  store i64 %r606, ptr %r538
  br label %if_x_119
if_e_118:
  br label %if_x_119
if_x_119:
  %r607 = load i64, ptr %r538
  store i64 %r607, ptr %r519
  br label %if_x_114
if_e_113:
  br label %w_c_135
w_c_135:
  %r609 = load i64, ptr %r24
  %r610 = load i64, ptr %r10
  %r611 = icmp slt i64 %r609, %r610
  store i1 %r611, ptr %r608
  br i1 %r611, label %sc_rhs_138, label %sc_end_139
sc_rhs_138:
  %r612 = load ptr, ptr %r5
  %r613 = load i64, ptr %r24
  %r614 = getelementptr inbounds i8, ptr %r612, i64 24
  %r615 = load ptr, ptr %r614
  %r616 = getelementptr inbounds i64, ptr %r615, i64 %r613
  %r617 = load i64, ptr %r616
  %r618 = inttoptr i64 %r617 to ptr
  %r619 = getelementptr inbounds i8, ptr %r618, i64 24
  %r620 = load ptr, ptr %r619
  %r621 = call i8 @bs_str_eq(ptr %r620, ptr @.str_1)
  %r622 = icmp ne i8 %r621, 0
  %r623 = xor i1 %r622, true
  store i1 %r623, ptr %r608
  br label %sc_end_139
sc_end_139:
  %r624 = load i1, ptr %r608
  br i1 %r624, label %w_b_136, label %w_e_137
w_b_136:
  %r625 = load i64, ptr %r24
  %r626 = add i64 %r625, 1
  store i64 %r626, ptr %r24
  br label %w_c_135
w_e_137:
  store i64 0, ptr %r519
  br label %if_x_114
if_x_114:
  %r627 = load i64, ptr %r519
  %r628 = load ptr, ptr %r5
  %r629 = load i64, ptr %r24
  %r630 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r628, i64 %r629)
  store i64 %r630, ptr %r24
  br label %w_c_105
w_e_107:
  %r632 = load i64, ptr %r24
  %r633 = load i64, ptr %r10
  %r634 = icmp sge i64 %r632, %r633
  store i1 %r634, ptr %r631
  br i1 %r634, label %sc_end_141, label %sc_rhs_140
sc_rhs_140:
  %r635 = load ptr, ptr %r5
  %r636 = load i64, ptr %r24
  %r637 = getelementptr inbounds i8, ptr %r635, i64 24
  %r638 = load ptr, ptr %r637
  %r639 = getelementptr inbounds i64, ptr %r638, i64 %r636
  %r640 = load i64, ptr %r639
  %r641 = inttoptr i64 %r640 to ptr
  %r642 = getelementptr inbounds i8, ptr %r641, i64 24
  %r643 = load ptr, ptr %r642
  %r644 = call i8 @bs_str_eq(ptr %r643, ptr @.str_3)
  %r645 = icmp ne i8 %r644, 0
  store i1 %r645, ptr %r631
  br label %sc_end_141
sc_end_141:
  %r646 = load i1, ptr %r631
  store i64 0, ptr %r647
  br i1 %r646, label %if_t_142, label %if_e_143
if_t_142:
  br label %w_e_3
if_e_143:
  br label %if_x_144
if_x_144:
  %r648 = load i64, ptr %r647
  store i1 false, ptr %r649
  %r650 = load ptr, ptr %r5
  %r651 = load i64, ptr %r24
  %r652 = getelementptr inbounds i8, ptr %r650, i64 24
  %r653 = load ptr, ptr %r652
  %r654 = getelementptr inbounds i64, ptr %r653, i64 %r651
  %r655 = load i64, ptr %r654
  %r656 = inttoptr i64 %r655 to ptr
  %r657 = getelementptr inbounds i8, ptr %r656, i64 24
  %r658 = load ptr, ptr %r657
  %r659 = call i8 @bs_str_eq(ptr %r658, ptr @.str_66)
  %r660 = icmp ne i8 %r659, 0
  store i64 0, ptr %r661
  br i1 %r660, label %if_t_145, label %if_e_146
if_t_145:
  store i1 true, ptr %r649
  %r662 = load i64, ptr %r24
  %r663 = add i64 %r662, 1
  store i64 %r663, ptr %r24
  %r664 = load i64, ptr %r24
  %r665 = load i64, ptr %r10
  %r666 = icmp sge i64 %r664, %r665
  store i64 0, ptr %r667
  br i1 %r666, label %if_t_148, label %if_e_149
if_t_148:
  br label %w_e_3
if_e_149:
  br label %if_x_150
if_x_150:
  %r668 = load i64, ptr %r667
  store i64 %r668, ptr %r661
  br label %if_x_147
if_e_146:
  br label %if_x_147
if_x_147:
  %r669 = load i64, ptr %r661
  %r670 = load ptr, ptr %r5
  %r671 = load i64, ptr %r24
  %r672 = getelementptr inbounds i8, ptr %r670, i64 24
  %r673 = load ptr, ptr %r672
  %r674 = getelementptr inbounds i64, ptr %r673, i64 %r671
  %r675 = load i64, ptr %r674
  %r676 = inttoptr i64 %r675 to ptr
  %r677 = getelementptr inbounds i8, ptr %r676, i64 24
  %r678 = load ptr, ptr %r677
  store ptr %r678, ptr %r679
  call void @bs_inc_rc(ptr %r678)
  %r681 = load ptr, ptr %r679
  %r682 = call i8 @bs_str_eq(ptr %r681, ptr @.str_67)
  %r683 = icmp ne i8 %r682, 0
  store i1 %r683, ptr %r680
  br i1 %r683, label %sc_rhs_151, label %sc_end_152
sc_rhs_151:
  %r684 = load i64, ptr %r24
  %r685 = add i64 %r684, 1
  %r686 = load i64, ptr %r10
  %r687 = icmp slt i64 %r685, %r686
  store i1 %r687, ptr %r680
  br label %sc_end_152
sc_end_152:
  %r688 = load i1, ptr %r680
  store i64 0, ptr %r689
  br i1 %r688, label %if_t_153, label %if_e_154
if_t_153:
  %r690 = load ptr, ptr %r5
  %r691 = load i64, ptr %r24
  %r692 = add i64 %r691, 1
  %r693 = getelementptr inbounds i8, ptr %r690, i64 24
  %r694 = load ptr, ptr %r693
  %r695 = getelementptr inbounds i64, ptr %r694, i64 %r692
  %r696 = load i64, ptr %r695
  %r697 = inttoptr i64 %r696 to ptr
  %r698 = getelementptr inbounds i8, ptr %r697, i64 24
  %r699 = load ptr, ptr %r698
  store ptr %r699, ptr %r700
  call void @bs_inc_rc(ptr %r699)
  %r701 = load ptr, ptr %r5
  %r702 = load i64, ptr %r24
  %r703 = add i64 %r702, 2
  %r704 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r701, i64 %r703)
  store i64 %r704, ptr %r24
  %r705 = call ptr @bs_list_alloc(i64 0)
  store ptr %r705, ptr %r706
  %r708 = load i64, ptr %r24
  %r709 = load i64, ptr %r10
  %r710 = icmp slt i64 %r708, %r709
  store i1 %r710, ptr %r707
  br i1 %r710, label %sc_rhs_156, label %sc_end_157
sc_rhs_156:
  %r711 = load ptr, ptr %r5
  %r712 = load i64, ptr %r24
  %r713 = getelementptr inbounds i8, ptr %r711, i64 24
  %r714 = load ptr, ptr %r713
  %r715 = getelementptr inbounds i64, ptr %r714, i64 %r712
  %r716 = load i64, ptr %r715
  %r717 = inttoptr i64 %r716 to ptr
  %r718 = getelementptr inbounds i8, ptr %r717, i64 24
  %r719 = load ptr, ptr %r718
  %r720 = call i8 @bs_str_eq(ptr %r719, ptr @.str_11)
  %r721 = icmp ne i8 %r720, 0
  store i1 %r721, ptr %r707
  br label %sc_end_157
sc_end_157:
  %r722 = load i1, ptr %r707
  store i64 0, ptr %r723
  br i1 %r722, label %if_t_158, label %if_e_159
if_t_158:
  %r724 = load i64, ptr %r24
  %r725 = add i64 %r724, 1
  store i64 %r725, ptr %r24
  br label %w_c_161
w_c_161:
  %r727 = load i64, ptr %r24
  %r728 = load i64, ptr %r10
  %r729 = icmp slt i64 %r727, %r728
  store i1 %r729, ptr %r726
  br i1 %r729, label %sc_rhs_164, label %sc_end_165
sc_rhs_164:
  %r730 = load ptr, ptr %r5
  %r731 = load i64, ptr %r24
  %r732 = getelementptr inbounds i8, ptr %r730, i64 24
  %r733 = load ptr, ptr %r732
  %r734 = getelementptr inbounds i64, ptr %r733, i64 %r731
  %r735 = load i64, ptr %r734
  %r736 = inttoptr i64 %r735 to ptr
  %r737 = getelementptr inbounds i8, ptr %r736, i64 24
  %r738 = load ptr, ptr %r737
  %r739 = call i8 @bs_str_eq(ptr %r738, ptr @.str_12)
  %r740 = icmp ne i8 %r739, 0
  %r741 = xor i1 %r740, true
  store i1 %r741, ptr %r726
  br label %sc_end_165
sc_end_165:
  %r742 = load i1, ptr %r726
  br i1 %r742, label %w_b_162, label %w_e_163
w_b_162:
  %r744 = load ptr, ptr %r5
  %r745 = load i64, ptr %r24
  %r746 = getelementptr inbounds i8, ptr %r744, i64 24
  %r747 = load ptr, ptr %r746
  %r748 = getelementptr inbounds i64, ptr %r747, i64 %r745
  %r749 = load i64, ptr %r748
  %r750 = inttoptr i64 %r749 to ptr
  %r751 = getelementptr inbounds i8, ptr %r750, i64 24
  %r752 = load ptr, ptr %r751
  %r753 = call i8 @bs_str_eq(ptr %r752, ptr @.str_19)
  %r754 = icmp ne i8 %r753, 0
  %r755 = xor i1 %r754, true
  store i1 %r755, ptr %r743
  br i1 %r755, label %sc_rhs_166, label %sc_end_167
sc_rhs_166:
  %r756 = load ptr, ptr %r5
  %r757 = load i64, ptr %r24
  %r758 = getelementptr inbounds i8, ptr %r756, i64 24
  %r759 = load ptr, ptr %r758
  %r760 = getelementptr inbounds i64, ptr %r759, i64 %r757
  %r761 = load i64, ptr %r760
  %r762 = inttoptr i64 %r761 to ptr
  %r763 = getelementptr inbounds i8, ptr %r762, i64 24
  %r764 = load ptr, ptr %r763
  %r765 = call i8 @bs_str_eq(ptr %r764, ptr @.str_1)
  %r766 = icmp ne i8 %r765, 0
  %r767 = xor i1 %r766, true
  store i1 %r767, ptr %r743
  br label %sc_end_167
sc_end_167:
  %r768 = load i1, ptr %r743
  store i64 0, ptr %r769
  br i1 %r768, label %if_t_168, label %if_e_169
if_t_168:
  %r770 = load ptr, ptr %r706
  %r771 = load ptr, ptr %r5
  %r772 = load i64, ptr %r24
  %r773 = getelementptr inbounds i8, ptr %r771, i64 24
  %r774 = load ptr, ptr %r773
  %r775 = getelementptr inbounds i64, ptr %r774, i64 %r772
  %r776 = load i64, ptr %r775
  %r777 = inttoptr i64 %r776 to ptr
  %r778 = getelementptr inbounds i8, ptr %r777, i64 24
  %r779 = load ptr, ptr %r778
  call void @bs_inc_rc(ptr %r779)
  %r780 = ptrtoint ptr %r779 to i64
  %r781 = call ptr @bs_list_push(ptr %r770, i64 %r780)
  store ptr %r781, ptr %r706
  store i64 0, ptr %r769
  br label %if_x_170
if_e_169:
  br label %if_x_170
if_x_170:
  %r782 = load i64, ptr %r769
  %r783 = load i64, ptr %r24
  %r784 = add i64 %r783, 1
  store i64 %r784, ptr %r24
  br label %w_c_161
w_e_163:
  %r786 = load i64, ptr %r24
  %r787 = load i64, ptr %r10
  %r788 = icmp slt i64 %r786, %r787
  store i1 %r788, ptr %r785
  br i1 %r788, label %sc_rhs_171, label %sc_end_172
sc_rhs_171:
  %r789 = load ptr, ptr %r5
  %r790 = load i64, ptr %r24
  %r791 = getelementptr inbounds i8, ptr %r789, i64 24
  %r792 = load ptr, ptr %r791
  %r793 = getelementptr inbounds i64, ptr %r792, i64 %r790
  %r794 = load i64, ptr %r793
  %r795 = inttoptr i64 %r794 to ptr
  %r796 = getelementptr inbounds i8, ptr %r795, i64 24
  %r797 = load ptr, ptr %r796
  %r798 = call i8 @bs_str_eq(ptr %r797, ptr @.str_12)
  %r799 = icmp ne i8 %r798, 0
  store i1 %r799, ptr %r785
  br label %sc_end_172
sc_end_172:
  %r800 = load i1, ptr %r785
  store i64 0, ptr %r801
  br i1 %r800, label %if_t_173, label %if_e_174
if_t_173:
  %r802 = load i64, ptr %r24
  %r803 = add i64 %r802, 1
  store i64 %r803, ptr %r24
  store i64 0, ptr %r801
  br label %if_x_175
if_e_174:
  br label %if_x_175
if_x_175:
  %r804 = load i64, ptr %r801
  %r805 = load ptr, ptr %r5
  %r806 = load i64, ptr %r24
  %r807 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r805, i64 %r806)
  store i64 %r807, ptr %r24
  store i64 0, ptr %r723
  br label %if_x_160
if_e_159:
  br label %if_x_160
if_x_160:
  %r808 = load i64, ptr %r723
  %r810 = load i64, ptr %r24
  %r811 = load i64, ptr %r10
  %r812 = icmp slt i64 %r810, %r811
  store i1 %r812, ptr %r809
  br i1 %r812, label %sc_rhs_176, label %sc_end_177
sc_rhs_176:
  %r813 = load ptr, ptr %r5
  %r814 = load i64, ptr %r24
  %r815 = getelementptr inbounds i8, ptr %r813, i64 24
  %r816 = load ptr, ptr %r815
  %r817 = getelementptr inbounds i64, ptr %r816, i64 %r814
  %r818 = load i64, ptr %r817
  %r819 = inttoptr i64 %r818 to ptr
  %r820 = getelementptr inbounds i8, ptr %r819, i64 24
  %r821 = load ptr, ptr %r820
  %r822 = call i8 @bs_str_eq(ptr %r821, ptr @.str_17)
  %r823 = icmp ne i8 %r822, 0
  store i1 %r823, ptr %r809
  br label %sc_end_177
sc_end_177:
  %r824 = load i1, ptr %r809
  store i64 0, ptr %r825
  br i1 %r824, label %if_t_178, label %if_e_179
if_t_178:
  %r826 = load i64, ptr %r24
  %r827 = add i64 %r826, 1
  store i64 %r827, ptr %r24
  store i64 0, ptr %r825
  br label %if_x_180
if_e_179:
  br label %if_x_180
if_x_180:
  %r828 = load i64, ptr %r825
  %r829 = call ptr @bs_list_alloc(i64 0)
  store ptr %r829, ptr %r830
  br label %w_c_181
w_c_181:
  %r831 = load i64, ptr %r24
  %r832 = load i64, ptr %r10
  %r833 = icmp slt i64 %r831, %r832
  br i1 %r833, label %w_b_182, label %w_e_183
w_b_182:
  %r834 = load ptr, ptr %r5
  %r835 = load i64, ptr %r24
  %r836 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r834, i64 %r835)
  store i64 %r836, ptr %r24
  %r838 = load i64, ptr %r24
  %r839 = load i64, ptr %r10
  %r840 = icmp sge i64 %r838, %r839
  store i1 %r840, ptr %r837
  br i1 %r840, label %sc_end_185, label %sc_rhs_184
sc_rhs_184:
  %r841 = load ptr, ptr %r5
  %r842 = load i64, ptr %r24
  %r843 = getelementptr inbounds i8, ptr %r841, i64 24
  %r844 = load ptr, ptr %r843
  %r845 = getelementptr inbounds i64, ptr %r844, i64 %r842
  %r846 = load i64, ptr %r845
  %r847 = inttoptr i64 %r846 to ptr
  %r848 = getelementptr inbounds i8, ptr %r847, i64 24
  %r849 = load ptr, ptr %r848
  %r850 = call i8 @bs_str_eq(ptr %r849, ptr @.str_25)
  %r851 = icmp ne i8 %r850, 0
  store i1 %r851, ptr %r837
  br label %sc_end_185
sc_end_185:
  %r852 = load i1, ptr %r837
  store i64 0, ptr %r853
  br i1 %r852, label %if_t_186, label %if_e_187
if_t_186:
  br label %w_e_183
if_e_187:
  br label %if_x_188
if_x_188:
  %r854 = load i64, ptr %r853
  %r855 = load ptr, ptr %r5
  %r856 = load i64, ptr %r24
  %r857 = getelementptr inbounds i8, ptr %r855, i64 24
  %r858 = load ptr, ptr %r857
  %r859 = getelementptr inbounds i64, ptr %r858, i64 %r856
  %r860 = load i64, ptr %r859
  %r861 = inttoptr i64 %r860 to ptr
  %r862 = getelementptr inbounds i8, ptr %r861, i64 24
  %r863 = load ptr, ptr %r862
  store ptr %r863, ptr %r864
  call void @bs_inc_rc(ptr %r863)
  %r865 = load i64, ptr %r24
  %r866 = add i64 %r865, 1
  store i64 %r866, ptr %r24
  %r868 = load i64, ptr %r24
  %r869 = load i64, ptr %r10
  %r870 = icmp slt i64 %r868, %r869
  store i1 %r870, ptr %r867
  br i1 %r870, label %sc_rhs_189, label %sc_end_190
sc_rhs_189:
  %r871 = load ptr, ptr %r5
  %r872 = load i64, ptr %r24
  %r873 = getelementptr inbounds i8, ptr %r871, i64 24
  %r874 = load ptr, ptr %r873
  %r875 = getelementptr inbounds i64, ptr %r874, i64 %r872
  %r876 = load i64, ptr %r875
  %r877 = inttoptr i64 %r876 to ptr
  %r878 = getelementptr inbounds i8, ptr %r877, i64 24
  %r879 = load ptr, ptr %r878
  %r880 = call i8 @bs_str_eq(ptr %r879, ptr @.str_30)
  %r881 = icmp ne i8 %r880, 0
  store i1 %r881, ptr %r867
  br label %sc_end_190
sc_end_190:
  %r882 = load i1, ptr %r867
  store i64 0, ptr %r883
  br i1 %r882, label %if_t_191, label %if_e_192
if_t_191:
  %r884 = load i64, ptr %r24
  %r885 = add i64 %r884, 1
  store i64 %r885, ptr %r24
  store i64 0, ptr %r883
  br label %if_x_193
if_e_192:
  br label %if_x_193
if_x_193:
  %r886 = load i64, ptr %r883
  %r887 = load ptr, ptr %r5
  %r888 = load i64, ptr %r24
  %r889 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r887, i64 %r888)
  store ptr %r889, ptr %r890
  %r891 = load ptr, ptr %r830
  %r892 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r893 = load ptr, ptr %r864
  call void @bs_inc_rc(ptr %r893)
  %r894 = getelementptr inbounds i8, ptr %r892, i64 16
  store ptr %r893, ptr %r894
  %r895 = load ptr, ptr %r890
  %r896 = getelementptr inbounds i8, ptr %r895, i64 16
  %r897 = load ptr, ptr %r896
  call void @bs_inc_rc(ptr %r897)
  %r898 = getelementptr inbounds i8, ptr %r892, i64 24
  store ptr %r897, ptr %r898
  call void @bs_inc_rc(ptr %r892)
  %r899 = ptrtoint ptr %r892 to i64
  %r900 = call ptr @bs_list_push(ptr %r891, i64 %r899)
  store ptr %r900, ptr %r830
  %r901 = load ptr, ptr %r5
  %r902 = load ptr, ptr %r890
  %r903 = getelementptr inbounds i8, ptr %r902, i64 24
  %r904 = load i64, ptr %r903
  %r905 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r901, i64 %r904)
  store i64 %r905, ptr %r24
  %r907 = load i64, ptr %r24
  %r908 = load i64, ptr %r10
  %r909 = icmp slt i64 %r907, %r908
  store i1 %r909, ptr %r906
  br i1 %r909, label %sc_rhs_194, label %sc_end_195
sc_rhs_194:
  %r910 = load ptr, ptr %r5
  %r911 = load i64, ptr %r24
  %r912 = getelementptr inbounds i8, ptr %r910, i64 24
  %r913 = load ptr, ptr %r912
  %r914 = getelementptr inbounds i64, ptr %r913, i64 %r911
  %r915 = load i64, ptr %r914
  %r916 = inttoptr i64 %r915 to ptr
  %r917 = getelementptr inbounds i8, ptr %r916, i64 24
  %r918 = load ptr, ptr %r917
  %r919 = call i8 @bs_str_eq(ptr %r918, ptr @.str_19)
  %r920 = icmp ne i8 %r919, 0
  store i1 %r920, ptr %r906
  br label %sc_end_195
sc_end_195:
  %r921 = load i1, ptr %r906
  store i64 0, ptr %r922
  br i1 %r921, label %if_t_196, label %if_e_197
if_t_196:
  %r923 = load i64, ptr %r24
  %r924 = add i64 %r923, 1
  store i64 %r924, ptr %r24
  store i64 0, ptr %r922
  br label %if_x_198
if_e_197:
  br label %if_x_198
if_x_198:
  %r925 = load i64, ptr %r922
  %r926 = load ptr, ptr %r890
  call void @bs_dec_rc(ptr %r926)
  %r927 = load ptr, ptr %r864
  call void @bs_dec_rc(ptr %r927)
  br label %w_c_181
w_e_183:
  %r929 = load i64, ptr %r24
  %r930 = load i64, ptr %r10
  %r931 = icmp slt i64 %r929, %r930
  store i1 %r931, ptr %r928
  br i1 %r931, label %sc_rhs_199, label %sc_end_200
sc_rhs_199:
  %r932 = load ptr, ptr %r5
  %r933 = load i64, ptr %r24
  %r934 = getelementptr inbounds i8, ptr %r932, i64 24
  %r935 = load ptr, ptr %r934
  %r936 = getelementptr inbounds i64, ptr %r935, i64 %r933
  %r937 = load i64, ptr %r936
  %r938 = inttoptr i64 %r937 to ptr
  %r939 = getelementptr inbounds i8, ptr %r938, i64 24
  %r940 = load ptr, ptr %r939
  %r941 = call i8 @bs_str_eq(ptr %r940, ptr @.str_25)
  %r942 = icmp ne i8 %r941, 0
  store i1 %r942, ptr %r928
  br label %sc_end_200
sc_end_200:
  %r943 = load i1, ptr %r928
  store i64 0, ptr %r944
  br i1 %r943, label %if_t_201, label %if_e_202
if_t_201:
  %r945 = load i64, ptr %r24
  %r946 = add i64 %r945, 1
  store i64 %r946, ptr %r24
  store i64 0, ptr %r944
  br label %if_x_203
if_e_202:
  br label %if_x_203
if_x_203:
  %r947 = load i64, ptr %r944
  %r948 = load ptr, ptr %r17
  %r949 = call ptr @bs_alloc(i32 6, i32 5, i64 40)
  %r950 = load i1, ptr %r649
  %r951 = getelementptr inbounds i8, ptr %r949, i64 16
  store i1 %r950, ptr %r951
  %r952 = load ptr, ptr %r700
  call void @bs_inc_rc(ptr %r952)
  %r953 = getelementptr inbounds i8, ptr %r949, i64 24
  store ptr %r952, ptr %r953
  %r954 = load ptr, ptr %r706
  call void @bs_inc_rc(ptr %r954)
  %r955 = getelementptr inbounds i8, ptr %r949, i64 32
  store ptr %r954, ptr %r955
  %r956 = load ptr, ptr %r830
  call void @bs_inc_rc(ptr %r956)
  %r957 = getelementptr inbounds i8, ptr %r949, i64 40
  store ptr %r956, ptr %r957
  %r958 = load ptr, ptr %r484
  call void @bs_inc_rc(ptr %r958)
  %r959 = getelementptr inbounds i8, ptr %r949, i64 48
  store ptr %r958, ptr %r959
  call void @bs_inc_rc(ptr %r949)
  %r960 = ptrtoint ptr %r949 to i64
  %r961 = call ptr @bs_list_push(ptr %r948, i64 %r960)
  store ptr %r961, ptr %r17
  br label %w_c_1
if_e_154:
  br label %if_x_155
if_x_155:
  %r962 = load i64, ptr %r689
  %r964 = load ptr, ptr %r679
  %r965 = call i8 @bs_str_eq(ptr %r964, ptr @.str_68)
  %r966 = icmp ne i8 %r965, 0
  store i1 %r966, ptr %r963
  br i1 %r966, label %sc_rhs_204, label %sc_end_205
sc_rhs_204:
  %r967 = load i64, ptr %r24
  %r968 = add i64 %r967, 1
  %r969 = load i64, ptr %r10
  %r970 = icmp slt i64 %r968, %r969
  store i1 %r970, ptr %r963
  br label %sc_end_205
sc_end_205:
  %r971 = load i1, ptr %r963
  store i64 0, ptr %r972
  br i1 %r971, label %if_t_206, label %if_e_207
if_t_206:
  %r973 = load ptr, ptr %r5
  %r974 = load i64, ptr %r24
  %r975 = add i64 %r974, 1
  %r976 = getelementptr inbounds i8, ptr %r973, i64 24
  %r977 = load ptr, ptr %r976
  %r978 = getelementptr inbounds i64, ptr %r977, i64 %r975
  %r979 = load i64, ptr %r978
  %r980 = inttoptr i64 %r979 to ptr
  %r981 = getelementptr inbounds i8, ptr %r980, i64 24
  %r982 = load ptr, ptr %r981
  store ptr %r982, ptr %r983
  call void @bs_inc_rc(ptr %r982)
  %r984 = load ptr, ptr %r5
  %r985 = load i64, ptr %r24
  %r986 = add i64 %r985, 2
  %r987 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r984, i64 %r986)
  store i64 %r987, ptr %r24
  %r988 = call ptr @bs_list_alloc(i64 0)
  store ptr %r988, ptr %r989
  %r991 = load i64, ptr %r24
  %r992 = load i64, ptr %r10
  %r993 = icmp slt i64 %r991, %r992
  store i1 %r993, ptr %r990
  br i1 %r993, label %sc_rhs_209, label %sc_end_210
sc_rhs_209:
  %r994 = load ptr, ptr %r5
  %r995 = load i64, ptr %r24
  %r996 = getelementptr inbounds i8, ptr %r994, i64 24
  %r997 = load ptr, ptr %r996
  %r998 = getelementptr inbounds i64, ptr %r997, i64 %r995
  %r999 = load i64, ptr %r998
  %r1000 = inttoptr i64 %r999 to ptr
  %r1001 = getelementptr inbounds i8, ptr %r1000, i64 24
  %r1002 = load ptr, ptr %r1001
  %r1003 = call i8 @bs_str_eq(ptr %r1002, ptr @.str_11)
  %r1004 = icmp ne i8 %r1003, 0
  store i1 %r1004, ptr %r990
  br label %sc_end_210
sc_end_210:
  %r1005 = load i1, ptr %r990
  store i64 0, ptr %r1006
  br i1 %r1005, label %if_t_211, label %if_e_212
if_t_211:
  %r1007 = load i64, ptr %r24
  %r1008 = add i64 %r1007, 1
  store i64 %r1008, ptr %r24
  br label %w_c_214
w_c_214:
  %r1010 = load i64, ptr %r24
  %r1011 = load i64, ptr %r10
  %r1012 = icmp slt i64 %r1010, %r1011
  store i1 %r1012, ptr %r1009
  br i1 %r1012, label %sc_rhs_217, label %sc_end_218
sc_rhs_217:
  %r1013 = load ptr, ptr %r5
  %r1014 = load i64, ptr %r24
  %r1015 = getelementptr inbounds i8, ptr %r1013, i64 24
  %r1016 = load ptr, ptr %r1015
  %r1017 = getelementptr inbounds i64, ptr %r1016, i64 %r1014
  %r1018 = load i64, ptr %r1017
  %r1019 = inttoptr i64 %r1018 to ptr
  %r1020 = getelementptr inbounds i8, ptr %r1019, i64 24
  %r1021 = load ptr, ptr %r1020
  %r1022 = call i8 @bs_str_eq(ptr %r1021, ptr @.str_12)
  %r1023 = icmp ne i8 %r1022, 0
  %r1024 = xor i1 %r1023, true
  store i1 %r1024, ptr %r1009
  br label %sc_end_218
sc_end_218:
  %r1025 = load i1, ptr %r1009
  br i1 %r1025, label %w_b_215, label %w_e_216
w_b_215:
  %r1027 = load ptr, ptr %r5
  %r1028 = load i64, ptr %r24
  %r1029 = getelementptr inbounds i8, ptr %r1027, i64 24
  %r1030 = load ptr, ptr %r1029
  %r1031 = getelementptr inbounds i64, ptr %r1030, i64 %r1028
  %r1032 = load i64, ptr %r1031
  %r1033 = inttoptr i64 %r1032 to ptr
  %r1034 = getelementptr inbounds i8, ptr %r1033, i64 24
  %r1035 = load ptr, ptr %r1034
  %r1036 = call i8 @bs_str_eq(ptr %r1035, ptr @.str_19)
  %r1037 = icmp ne i8 %r1036, 0
  %r1038 = xor i1 %r1037, true
  store i1 %r1038, ptr %r1026
  br i1 %r1038, label %sc_rhs_219, label %sc_end_220
sc_rhs_219:
  %r1039 = load ptr, ptr %r5
  %r1040 = load i64, ptr %r24
  %r1041 = getelementptr inbounds i8, ptr %r1039, i64 24
  %r1042 = load ptr, ptr %r1041
  %r1043 = getelementptr inbounds i64, ptr %r1042, i64 %r1040
  %r1044 = load i64, ptr %r1043
  %r1045 = inttoptr i64 %r1044 to ptr
  %r1046 = getelementptr inbounds i8, ptr %r1045, i64 24
  %r1047 = load ptr, ptr %r1046
  %r1048 = call i8 @bs_str_eq(ptr %r1047, ptr @.str_1)
  %r1049 = icmp ne i8 %r1048, 0
  %r1050 = xor i1 %r1049, true
  store i1 %r1050, ptr %r1026
  br label %sc_end_220
sc_end_220:
  %r1051 = load i1, ptr %r1026
  store i64 0, ptr %r1052
  br i1 %r1051, label %if_t_221, label %if_e_222
if_t_221:
  %r1053 = load ptr, ptr %r989
  %r1054 = load ptr, ptr %r5
  %r1055 = load i64, ptr %r24
  %r1056 = getelementptr inbounds i8, ptr %r1054, i64 24
  %r1057 = load ptr, ptr %r1056
  %r1058 = getelementptr inbounds i64, ptr %r1057, i64 %r1055
  %r1059 = load i64, ptr %r1058
  %r1060 = inttoptr i64 %r1059 to ptr
  %r1061 = getelementptr inbounds i8, ptr %r1060, i64 24
  %r1062 = load ptr, ptr %r1061
  call void @bs_inc_rc(ptr %r1062)
  %r1063 = ptrtoint ptr %r1062 to i64
  %r1064 = call ptr @bs_list_push(ptr %r1053, i64 %r1063)
  store ptr %r1064, ptr %r989
  store i64 0, ptr %r1052
  br label %if_x_223
if_e_222:
  br label %if_x_223
if_x_223:
  %r1065 = load i64, ptr %r1052
  %r1066 = load i64, ptr %r24
  %r1067 = add i64 %r1066, 1
  store i64 %r1067, ptr %r24
  br label %w_c_214
w_e_216:
  %r1069 = load i64, ptr %r24
  %r1070 = load i64, ptr %r10
  %r1071 = icmp slt i64 %r1069, %r1070
  store i1 %r1071, ptr %r1068
  br i1 %r1071, label %sc_rhs_224, label %sc_end_225
sc_rhs_224:
  %r1072 = load ptr, ptr %r5
  %r1073 = load i64, ptr %r24
  %r1074 = getelementptr inbounds i8, ptr %r1072, i64 24
  %r1075 = load ptr, ptr %r1074
  %r1076 = getelementptr inbounds i64, ptr %r1075, i64 %r1073
  %r1077 = load i64, ptr %r1076
  %r1078 = inttoptr i64 %r1077 to ptr
  %r1079 = getelementptr inbounds i8, ptr %r1078, i64 24
  %r1080 = load ptr, ptr %r1079
  %r1081 = call i8 @bs_str_eq(ptr %r1080, ptr @.str_12)
  %r1082 = icmp ne i8 %r1081, 0
  store i1 %r1082, ptr %r1068
  br label %sc_end_225
sc_end_225:
  %r1083 = load i1, ptr %r1068
  store i64 0, ptr %r1084
  br i1 %r1083, label %if_t_226, label %if_e_227
if_t_226:
  %r1085 = load i64, ptr %r24
  %r1086 = add i64 %r1085, 1
  store i64 %r1086, ptr %r24
  store i64 0, ptr %r1084
  br label %if_x_228
if_e_227:
  br label %if_x_228
if_x_228:
  %r1087 = load i64, ptr %r1084
  %r1088 = load ptr, ptr %r5
  %r1089 = load i64, ptr %r24
  %r1090 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1088, i64 %r1089)
  store i64 %r1090, ptr %r24
  store i64 0, ptr %r1006
  br label %if_x_213
if_e_212:
  br label %if_x_213
if_x_213:
  %r1091 = load i64, ptr %r1006
  %r1093 = load i64, ptr %r24
  %r1094 = load i64, ptr %r10
  %r1095 = icmp slt i64 %r1093, %r1094
  store i1 %r1095, ptr %r1092
  br i1 %r1095, label %sc_rhs_229, label %sc_end_230
sc_rhs_229:
  %r1096 = load ptr, ptr %r5
  %r1097 = load i64, ptr %r24
  %r1098 = getelementptr inbounds i8, ptr %r1096, i64 24
  %r1099 = load ptr, ptr %r1098
  %r1100 = getelementptr inbounds i64, ptr %r1099, i64 %r1097
  %r1101 = load i64, ptr %r1100
  %r1102 = inttoptr i64 %r1101 to ptr
  %r1103 = getelementptr inbounds i8, ptr %r1102, i64 24
  %r1104 = load ptr, ptr %r1103
  %r1105 = call i8 @bs_str_eq(ptr %r1104, ptr @.str_17)
  %r1106 = icmp ne i8 %r1105, 0
  store i1 %r1106, ptr %r1092
  br label %sc_end_230
sc_end_230:
  %r1107 = load i1, ptr %r1092
  store i64 0, ptr %r1108
  br i1 %r1107, label %if_t_231, label %if_e_232
if_t_231:
  %r1109 = load i64, ptr %r24
  %r1110 = add i64 %r1109, 1
  store i64 %r1110, ptr %r24
  store i64 0, ptr %r1108
  br label %if_x_233
if_e_232:
  br label %if_x_233
if_x_233:
  %r1111 = load i64, ptr %r1108
  %r1112 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1112, ptr %r1113
  br label %w_c_234
w_c_234:
  %r1114 = load i64, ptr %r24
  %r1115 = load i64, ptr %r10
  %r1116 = icmp slt i64 %r1114, %r1115
  br i1 %r1116, label %w_b_235, label %w_e_236
w_b_235:
  %r1117 = load ptr, ptr %r5
  %r1118 = load i64, ptr %r24
  %r1119 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1117, i64 %r1118)
  store i64 %r1119, ptr %r24
  %r1121 = load i64, ptr %r24
  %r1122 = load i64, ptr %r10
  %r1123 = icmp sge i64 %r1121, %r1122
  store i1 %r1123, ptr %r1120
  br i1 %r1123, label %sc_end_238, label %sc_rhs_237
sc_rhs_237:
  %r1124 = load ptr, ptr %r5
  %r1125 = load i64, ptr %r24
  %r1126 = getelementptr inbounds i8, ptr %r1124, i64 24
  %r1127 = load ptr, ptr %r1126
  %r1128 = getelementptr inbounds i64, ptr %r1127, i64 %r1125
  %r1129 = load i64, ptr %r1128
  %r1130 = inttoptr i64 %r1129 to ptr
  %r1131 = getelementptr inbounds i8, ptr %r1130, i64 24
  %r1132 = load ptr, ptr %r1131
  %r1133 = call i8 @bs_str_eq(ptr %r1132, ptr @.str_25)
  %r1134 = icmp ne i8 %r1133, 0
  store i1 %r1134, ptr %r1120
  br label %sc_end_238
sc_end_238:
  %r1135 = load i1, ptr %r1120
  store i64 0, ptr %r1136
  br i1 %r1135, label %if_t_239, label %if_e_240
if_t_239:
  br label %w_e_236
if_e_240:
  br label %if_x_241
if_x_241:
  %r1137 = load i64, ptr %r1136
  %r1138 = load ptr, ptr %r5
  %r1139 = load i64, ptr %r24
  %r1140 = getelementptr inbounds i8, ptr %r1138, i64 24
  %r1141 = load ptr, ptr %r1140
  %r1142 = getelementptr inbounds i64, ptr %r1141, i64 %r1139
  %r1143 = load i64, ptr %r1142
  %r1144 = inttoptr i64 %r1143 to ptr
  %r1145 = getelementptr inbounds i8, ptr %r1144, i64 24
  %r1146 = load ptr, ptr %r1145
  store ptr %r1146, ptr %r1147
  call void @bs_inc_rc(ptr %r1146)
  %r1148 = load i64, ptr %r24
  %r1149 = add i64 %r1148, 1
  store i64 %r1149, ptr %r24
  %r1150 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1150, ptr %r1151
  %r1153 = load i64, ptr %r24
  %r1154 = load i64, ptr %r10
  %r1155 = icmp slt i64 %r1153, %r1154
  store i1 %r1155, ptr %r1152
  br i1 %r1155, label %sc_rhs_242, label %sc_end_243
sc_rhs_242:
  %r1156 = load ptr, ptr %r5
  %r1157 = load i64, ptr %r24
  %r1158 = getelementptr inbounds i8, ptr %r1156, i64 24
  %r1159 = load ptr, ptr %r1158
  %r1160 = getelementptr inbounds i64, ptr %r1159, i64 %r1157
  %r1161 = load i64, ptr %r1160
  %r1162 = inttoptr i64 %r1161 to ptr
  %r1163 = getelementptr inbounds i8, ptr %r1162, i64 24
  %r1164 = load ptr, ptr %r1163
  %r1165 = call i8 @bs_str_eq(ptr %r1164, ptr @.str_9)
  %r1166 = icmp ne i8 %r1165, 0
  store i1 %r1166, ptr %r1152
  br label %sc_end_243
sc_end_243:
  %r1167 = load i1, ptr %r1152
  store i64 0, ptr %r1168
  br i1 %r1167, label %if_t_244, label %if_e_245
if_t_244:
  %r1169 = load ptr, ptr %r5
  %r1170 = load i64, ptr %r24
  %r1171 = add i64 %r1170, 1
  %r1172 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1169, i64 %r1171)
  store i64 %r1172, ptr %r24
  br label %w_c_247
w_c_247:
  %r1174 = load i64, ptr %r24
  %r1175 = load i64, ptr %r10
  %r1176 = icmp slt i64 %r1174, %r1175
  store i1 %r1176, ptr %r1173
  br i1 %r1176, label %sc_rhs_250, label %sc_end_251
sc_rhs_250:
  %r1177 = load ptr, ptr %r5
  %r1178 = load i64, ptr %r24
  %r1179 = getelementptr inbounds i8, ptr %r1177, i64 24
  %r1180 = load ptr, ptr %r1179
  %r1181 = getelementptr inbounds i64, ptr %r1180, i64 %r1178
  %r1182 = load i64, ptr %r1181
  %r1183 = inttoptr i64 %r1182 to ptr
  %r1184 = getelementptr inbounds i8, ptr %r1183, i64 24
  %r1185 = load ptr, ptr %r1184
  %r1186 = call i8 @bs_str_eq(ptr %r1185, ptr @.str_10)
  %r1187 = icmp ne i8 %r1186, 0
  %r1188 = xor i1 %r1187, true
  store i1 %r1188, ptr %r1173
  br label %sc_end_251
sc_end_251:
  %r1189 = load i1, ptr %r1173
  br i1 %r1189, label %w_b_248, label %w_e_249
w_b_248:
  %r1190 = load ptr, ptr %r5
  %r1191 = load i64, ptr %r24
  %r1192 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1190, i64 %r1191)
  store ptr %r1192, ptr %r1193
  %r1194 = load ptr, ptr %r1151
  %r1195 = load ptr, ptr %r1193
  %r1196 = getelementptr inbounds i8, ptr %r1195, i64 16
  %r1197 = load ptr, ptr %r1196
  call void @bs_inc_rc(ptr %r1197)
  %r1198 = ptrtoint ptr %r1197 to i64
  %r1199 = call ptr @bs_list_push(ptr %r1194, i64 %r1198)
  store ptr %r1199, ptr %r1151
  %r1200 = load ptr, ptr %r5
  %r1201 = load ptr, ptr %r1193
  %r1202 = getelementptr inbounds i8, ptr %r1201, i64 24
  %r1203 = load i64, ptr %r1202
  %r1204 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1200, i64 %r1203)
  store i64 %r1204, ptr %r24
  %r1206 = load i64, ptr %r24
  %r1207 = load i64, ptr %r10
  %r1208 = icmp slt i64 %r1206, %r1207
  store i1 %r1208, ptr %r1205
  br i1 %r1208, label %sc_rhs_252, label %sc_end_253
sc_rhs_252:
  %r1209 = load ptr, ptr %r5
  %r1210 = load i64, ptr %r24
  %r1211 = getelementptr inbounds i8, ptr %r1209, i64 24
  %r1212 = load ptr, ptr %r1211
  %r1213 = getelementptr inbounds i64, ptr %r1212, i64 %r1210
  %r1214 = load i64, ptr %r1213
  %r1215 = inttoptr i64 %r1214 to ptr
  %r1216 = getelementptr inbounds i8, ptr %r1215, i64 24
  %r1217 = load ptr, ptr %r1216
  %r1218 = call i8 @bs_str_eq(ptr %r1217, ptr @.str_19)
  %r1219 = icmp ne i8 %r1218, 0
  store i1 %r1219, ptr %r1205
  br label %sc_end_253
sc_end_253:
  %r1220 = load i1, ptr %r1205
  store i64 0, ptr %r1221
  br i1 %r1220, label %if_t_254, label %if_e_255
if_t_254:
  %r1222 = load ptr, ptr %r5
  %r1223 = load i64, ptr %r24
  %r1224 = add i64 %r1223, 1
  %r1225 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1222, i64 %r1224)
  store i64 %r1225, ptr %r24
  store i64 0, ptr %r1221
  br label %if_x_256
if_e_255:
  br label %w_e_249
if_x_256:
  %r1226 = load i64, ptr %r1221
  %r1227 = load ptr, ptr %r1193
  call void @bs_dec_rc(ptr %r1227)
  br label %w_c_247
w_e_249:
  %r1229 = load i64, ptr %r24
  %r1230 = load i64, ptr %r10
  %r1231 = icmp slt i64 %r1229, %r1230
  store i1 %r1231, ptr %r1228
  br i1 %r1231, label %sc_rhs_257, label %sc_end_258
sc_rhs_257:
  %r1232 = load ptr, ptr %r5
  %r1233 = load i64, ptr %r24
  %r1234 = getelementptr inbounds i8, ptr %r1232, i64 24
  %r1235 = load ptr, ptr %r1234
  %r1236 = getelementptr inbounds i64, ptr %r1235, i64 %r1233
  %r1237 = load i64, ptr %r1236
  %r1238 = inttoptr i64 %r1237 to ptr
  %r1239 = getelementptr inbounds i8, ptr %r1238, i64 24
  %r1240 = load ptr, ptr %r1239
  %r1241 = call i8 @bs_str_eq(ptr %r1240, ptr @.str_10)
  %r1242 = icmp ne i8 %r1241, 0
  store i1 %r1242, ptr %r1228
  br label %sc_end_258
sc_end_258:
  %r1243 = load i1, ptr %r1228
  store i64 0, ptr %r1244
  br i1 %r1243, label %if_t_259, label %if_e_260
if_t_259:
  %r1245 = load i64, ptr %r24
  %r1246 = add i64 %r1245, 1
  store i64 %r1246, ptr %r24
  store i64 0, ptr %r1244
  br label %if_x_261
if_e_260:
  br label %if_x_261
if_x_261:
  %r1247 = load i64, ptr %r1244
  store i64 %r1247, ptr %r1168
  br label %if_x_246
if_e_245:
  br label %if_x_246
if_x_246:
  %r1248 = load i64, ptr %r1168
  %r1249 = load ptr, ptr %r1113
  %r1250 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1251 = load ptr, ptr %r1147
  call void @bs_inc_rc(ptr %r1251)
  %r1252 = getelementptr inbounds i8, ptr %r1250, i64 16
  store ptr %r1251, ptr %r1252
  %r1253 = load ptr, ptr %r1151
  call void @bs_inc_rc(ptr %r1253)
  %r1254 = getelementptr inbounds i8, ptr %r1250, i64 24
  store ptr %r1253, ptr %r1254
  call void @bs_inc_rc(ptr %r1250)
  %r1255 = ptrtoint ptr %r1250 to i64
  %r1256 = call ptr @bs_list_push(ptr %r1249, i64 %r1255)
  store ptr %r1256, ptr %r1113
  %r1257 = load ptr, ptr %r5
  %r1258 = load i64, ptr %r24
  %r1259 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1257, i64 %r1258)
  store i64 %r1259, ptr %r24
  %r1261 = load i64, ptr %r24
  %r1262 = load i64, ptr %r10
  %r1263 = icmp slt i64 %r1261, %r1262
  store i1 %r1263, ptr %r1260
  br i1 %r1263, label %sc_rhs_262, label %sc_end_263
sc_rhs_262:
  %r1264 = load ptr, ptr %r5
  %r1265 = load i64, ptr %r24
  %r1266 = getelementptr inbounds i8, ptr %r1264, i64 24
  %r1267 = load ptr, ptr %r1266
  %r1268 = getelementptr inbounds i64, ptr %r1267, i64 %r1265
  %r1269 = load i64, ptr %r1268
  %r1270 = inttoptr i64 %r1269 to ptr
  %r1271 = getelementptr inbounds i8, ptr %r1270, i64 24
  %r1272 = load ptr, ptr %r1271
  %r1273 = call i8 @bs_str_eq(ptr %r1272, ptr @.str_19)
  %r1274 = icmp ne i8 %r1273, 0
  store i1 %r1274, ptr %r1260
  br label %sc_end_263
sc_end_263:
  %r1275 = load i1, ptr %r1260
  store i64 0, ptr %r1276
  br i1 %r1275, label %if_t_264, label %if_e_265
if_t_264:
  %r1277 = load i64, ptr %r24
  %r1278 = add i64 %r1277, 1
  store i64 %r1278, ptr %r24
  store i64 0, ptr %r1276
  br label %if_x_266
if_e_265:
  br label %if_x_266
if_x_266:
  %r1279 = load i64, ptr %r1276
  %r1280 = load ptr, ptr %r1151
  call void @bs_dec_rc(ptr %r1280)
  %r1281 = load ptr, ptr %r1147
  call void @bs_dec_rc(ptr %r1281)
  br label %w_c_234
w_e_236:
  %r1283 = load i64, ptr %r24
  %r1284 = load i64, ptr %r10
  %r1285 = icmp slt i64 %r1283, %r1284
  store i1 %r1285, ptr %r1282
  br i1 %r1285, label %sc_rhs_267, label %sc_end_268
sc_rhs_267:
  %r1286 = load ptr, ptr %r5
  %r1287 = load i64, ptr %r24
  %r1288 = getelementptr inbounds i8, ptr %r1286, i64 24
  %r1289 = load ptr, ptr %r1288
  %r1290 = getelementptr inbounds i64, ptr %r1289, i64 %r1287
  %r1291 = load i64, ptr %r1290
  %r1292 = inttoptr i64 %r1291 to ptr
  %r1293 = getelementptr inbounds i8, ptr %r1292, i64 24
  %r1294 = load ptr, ptr %r1293
  %r1295 = call i8 @bs_str_eq(ptr %r1294, ptr @.str_25)
  %r1296 = icmp ne i8 %r1295, 0
  store i1 %r1296, ptr %r1282
  br label %sc_end_268
sc_end_268:
  %r1297 = load i1, ptr %r1282
  store i64 0, ptr %r1298
  br i1 %r1297, label %if_t_269, label %if_e_270
if_t_269:
  %r1299 = load i64, ptr %r24
  %r1300 = add i64 %r1299, 1
  store i64 %r1300, ptr %r24
  store i64 0, ptr %r1298
  br label %if_x_271
if_e_270:
  br label %if_x_271
if_x_271:
  %r1301 = load i64, ptr %r1298
  %r1302 = load ptr, ptr %r19
  %r1303 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1304 = load i1, ptr %r649
  %r1305 = getelementptr inbounds i8, ptr %r1303, i64 16
  store i1 %r1304, ptr %r1305
  %r1306 = load ptr, ptr %r983
  call void @bs_inc_rc(ptr %r1306)
  %r1307 = getelementptr inbounds i8, ptr %r1303, i64 24
  store ptr %r1306, ptr %r1307
  %r1308 = load ptr, ptr %r989
  call void @bs_inc_rc(ptr %r1308)
  %r1309 = getelementptr inbounds i8, ptr %r1303, i64 32
  store ptr %r1308, ptr %r1309
  %r1310 = load ptr, ptr %r1113
  call void @bs_inc_rc(ptr %r1310)
  %r1311 = getelementptr inbounds i8, ptr %r1303, i64 40
  store ptr %r1310, ptr %r1311
  call void @bs_inc_rc(ptr %r1303)
  %r1312 = ptrtoint ptr %r1303 to i64
  %r1313 = call ptr @bs_list_push(ptr %r1302, i64 %r1312)
  store ptr %r1313, ptr %r19
  br label %w_c_1
if_e_207:
  br label %if_x_208
if_x_208:
  %r1314 = load i64, ptr %r972
  %r1315 = load ptr, ptr %r679
  %r1316 = call i8 @bs_str_eq(ptr %r1315, ptr @.str_69)
  %r1317 = icmp ne i8 %r1316, 0
  store i64 0, ptr %r1318
  br i1 %r1317, label %if_t_272, label %if_e_273
if_t_272:
  %r1319 = load i64, ptr %r24
  %r1320 = add i64 %r1319, 1
  store i64 %r1320, ptr %r24
  %r1322 = load i64, ptr %r24
  %r1323 = load i64, ptr %r10
  %r1324 = icmp slt i64 %r1322, %r1323
  store i1 %r1324, ptr %r1321
  br i1 %r1324, label %sc_rhs_275, label %sc_end_276
sc_rhs_275:
  %r1326 = load ptr, ptr %r5
  %r1327 = load i64, ptr %r24
  %r1328 = getelementptr inbounds i8, ptr %r1326, i64 24
  %r1329 = load ptr, ptr %r1328
  %r1330 = getelementptr inbounds i64, ptr %r1329, i64 %r1327
  %r1331 = load i64, ptr %r1330
  %r1332 = inttoptr i64 %r1331 to ptr
  %r1333 = getelementptr inbounds i8, ptr %r1332, i64 16
  %r1334 = load ptr, ptr %r1333
  store i1 false, ptr %r1335
  %r1336 = icmp eq ptr %r1334, @.str_70
  br i1 %r1336, label %eqg_s_277, label %eqg_c_278
eqg_s_277:
  store i1 true, ptr %r1335
  br label %eqg_x_280
eqg_c_278:
  %r1337 = icmp eq ptr %r1334, null
  %r1338 = icmp eq ptr @.str_70, null
  %r1339 = or i1 %r1337, %r1338
  br i1 %r1339, label %eqg_x_280, label %eqg_d_279
eqg_d_279:
  %r1340 = getelementptr inbounds i8, ptr %r1334, i64 16
  %r1341 = load i64, ptr %r1340
  %r1342 = getelementptr inbounds i8, ptr @.str_70, i64 16
  %r1343 = load i64, ptr %r1342
  %r1344 = icmp eq i64 %r1341, %r1343
  store i1 %r1344, ptr %r1335
  br label %eqg_x_280
eqg_x_280:
  %r1345 = load i1, ptr %r1335
  store i1 %r1345, ptr %r1325
  br i1 %r1345, label %sc_end_282, label %sc_rhs_281
sc_rhs_281:
  %r1346 = load ptr, ptr %r5
  %r1347 = load i64, ptr %r24
  %r1348 = getelementptr inbounds i8, ptr %r1346, i64 24
  %r1349 = load ptr, ptr %r1348
  %r1350 = getelementptr inbounds i64, ptr %r1349, i64 %r1347
  %r1351 = load i64, ptr %r1350
  %r1352 = inttoptr i64 %r1351 to ptr
  %r1353 = getelementptr inbounds i8, ptr %r1352, i64 24
  %r1354 = load ptr, ptr %r1353
  %r1355 = call i8 @bs_str_eq(ptr %r1354, ptr @.str_71)
  %r1356 = icmp ne i8 %r1355, 0
  store i1 %r1356, ptr %r1325
  br label %sc_end_282
sc_end_282:
  %r1357 = load i1, ptr %r1325
  store i1 %r1357, ptr %r1321
  br label %sc_end_276
sc_end_276:
  %r1358 = load i1, ptr %r1321
  store i64 0, ptr %r1359
  br i1 %r1358, label %if_t_283, label %if_e_284
if_t_283:
  %r1360 = load i64, ptr %r24
  %r1361 = add i64 %r1360, 1
  store i64 %r1361, ptr %r24
  store i64 0, ptr %r1359
  br label %if_x_285
if_e_284:
  br label %if_x_285
if_x_285:
  %r1362 = load i64, ptr %r1359
  %r1364 = load i64, ptr %r24
  %r1365 = load i64, ptr %r10
  %r1366 = icmp slt i64 %r1364, %r1365
  store i1 %r1366, ptr %r1363
  br i1 %r1366, label %sc_rhs_286, label %sc_end_287
sc_rhs_286:
  %r1367 = load ptr, ptr %r5
  %r1368 = load i64, ptr %r24
  %r1369 = getelementptr inbounds i8, ptr %r1367, i64 24
  %r1370 = load ptr, ptr %r1369
  %r1371 = getelementptr inbounds i64, ptr %r1370, i64 %r1368
  %r1372 = load i64, ptr %r1371
  %r1373 = inttoptr i64 %r1372 to ptr
  %r1374 = getelementptr inbounds i8, ptr %r1373, i64 24
  %r1375 = load ptr, ptr %r1374
  %r1376 = call i8 @bs_str_eq(ptr %r1375, ptr @.str_72)
  %r1377 = icmp ne i8 %r1376, 0
  store i1 %r1377, ptr %r1363
  br label %sc_end_287
sc_end_287:
  %r1378 = load i1, ptr %r1363
  store i64 0, ptr %r1379
  br i1 %r1378, label %if_t_288, label %if_e_289
if_t_288:
  %r1380 = load i64, ptr %r24
  %r1381 = add i64 %r1380, 1
  store i64 %r1381, ptr %r24
  %r1382 = load ptr, ptr %r5
  %r1383 = load i64, ptr %r24
  %r1384 = getelementptr inbounds i8, ptr %r1382, i64 24
  %r1385 = load ptr, ptr %r1384
  %r1386 = getelementptr inbounds i64, ptr %r1385, i64 %r1383
  %r1387 = load i64, ptr %r1386
  %r1388 = inttoptr i64 %r1387 to ptr
  %r1389 = getelementptr inbounds i8, ptr %r1388, i64 24
  %r1390 = load ptr, ptr %r1389
  store ptr %r1390, ptr %r1391
  call void @bs_inc_rc(ptr %r1390)
  %r1392 = load i64, ptr %r24
  %r1393 = add i64 %r1392, 1
  store i64 %r1393, ptr %r24
  %r1395 = load i64, ptr %r24
  %r1396 = load i64, ptr %r10
  %r1397 = icmp slt i64 %r1395, %r1396
  store i1 %r1397, ptr %r1394
  br i1 %r1397, label %sc_rhs_291, label %sc_end_292
sc_rhs_291:
  %r1398 = load ptr, ptr %r5
  %r1399 = load i64, ptr %r24
  %r1400 = getelementptr inbounds i8, ptr %r1398, i64 24
  %r1401 = load ptr, ptr %r1400
  %r1402 = getelementptr inbounds i64, ptr %r1401, i64 %r1399
  %r1403 = load i64, ptr %r1402
  %r1404 = inttoptr i64 %r1403 to ptr
  %r1405 = getelementptr inbounds i8, ptr %r1404, i64 24
  %r1406 = load ptr, ptr %r1405
  %r1407 = call i8 @bs_str_eq(ptr %r1406, ptr @.str_9)
  %r1408 = icmp ne i8 %r1407, 0
  store i1 %r1408, ptr %r1394
  br label %sc_end_292
sc_end_292:
  %r1409 = load i1, ptr %r1394
  store i64 0, ptr %r1410
  br i1 %r1409, label %if_t_293, label %if_e_294
if_t_293:
  %r1411 = load i64, ptr %r24
  %r1412 = add i64 %r1411, 1
  store i64 %r1412, ptr %r24
  store i64 0, ptr %r1410
  br label %if_x_295
if_e_294:
  br label %if_x_295
if_x_295:
  %r1413 = load i64, ptr %r1410
  %r1414 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1414, ptr %r1415
  br label %w_c_296
w_c_296:
  %r1416 = load i64, ptr %r24
  %r1417 = load i64, ptr %r10
  %r1418 = icmp slt i64 %r1416, %r1417
  br i1 %r1418, label %w_b_297, label %w_e_298
w_b_297:
  %r1419 = load ptr, ptr %r5
  %r1420 = load i64, ptr %r24
  %r1421 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1419, i64 %r1420)
  store i64 %r1421, ptr %r24
  %r1423 = load i64, ptr %r24
  %r1424 = load i64, ptr %r10
  %r1425 = icmp sge i64 %r1423, %r1424
  store i1 %r1425, ptr %r1422
  br i1 %r1425, label %sc_end_300, label %sc_rhs_299
sc_rhs_299:
  %r1426 = load ptr, ptr %r5
  %r1427 = load i64, ptr %r24
  %r1428 = getelementptr inbounds i8, ptr %r1426, i64 24
  %r1429 = load ptr, ptr %r1428
  %r1430 = getelementptr inbounds i64, ptr %r1429, i64 %r1427
  %r1431 = load i64, ptr %r1430
  %r1432 = inttoptr i64 %r1431 to ptr
  %r1433 = getelementptr inbounds i8, ptr %r1432, i64 24
  %r1434 = load ptr, ptr %r1433
  %r1435 = call i8 @bs_str_eq(ptr %r1434, ptr @.str_10)
  %r1436 = icmp ne i8 %r1435, 0
  store i1 %r1436, ptr %r1422
  br label %sc_end_300
sc_end_300:
  %r1437 = load i1, ptr %r1422
  store i64 0, ptr %r1438
  br i1 %r1437, label %if_t_301, label %if_e_302
if_t_301:
  br label %w_e_298
if_e_302:
  br label %if_x_303
if_x_303:
  %r1439 = load i64, ptr %r1438
  %r1440 = load ptr, ptr %r5
  %r1441 = load i64, ptr %r24
  %r1442 = getelementptr inbounds i8, ptr %r1440, i64 24
  %r1443 = load ptr, ptr %r1442
  %r1444 = getelementptr inbounds i64, ptr %r1443, i64 %r1441
  %r1445 = load i64, ptr %r1444
  %r1446 = inttoptr i64 %r1445 to ptr
  %r1447 = getelementptr inbounds i8, ptr %r1446, i64 24
  %r1448 = load ptr, ptr %r1447
  store ptr %r1448, ptr %r1449
  call void @bs_inc_rc(ptr %r1448)
  %r1450 = load i64, ptr %r24
  %r1451 = add i64 %r1450, 1
  store i64 %r1451, ptr %r24
  %r1453 = load i64, ptr %r24
  %r1454 = load i64, ptr %r10
  %r1455 = icmp slt i64 %r1453, %r1454
  store i1 %r1455, ptr %r1452
  br i1 %r1455, label %sc_rhs_304, label %sc_end_305
sc_rhs_304:
  %r1456 = load ptr, ptr %r5
  %r1457 = load i64, ptr %r24
  %r1458 = getelementptr inbounds i8, ptr %r1456, i64 24
  %r1459 = load ptr, ptr %r1458
  %r1460 = getelementptr inbounds i64, ptr %r1459, i64 %r1457
  %r1461 = load i64, ptr %r1460
  %r1462 = inttoptr i64 %r1461 to ptr
  %r1463 = getelementptr inbounds i8, ptr %r1462, i64 24
  %r1464 = load ptr, ptr %r1463
  %r1465 = call i8 @bs_str_eq(ptr %r1464, ptr @.str_30)
  %r1466 = icmp ne i8 %r1465, 0
  store i1 %r1466, ptr %r1452
  br label %sc_end_305
sc_end_305:
  %r1467 = load i1, ptr %r1452
  store i64 0, ptr %r1468
  br i1 %r1467, label %if_t_306, label %if_e_307
if_t_306:
  %r1469 = load i64, ptr %r24
  %r1470 = add i64 %r1469, 1
  store i64 %r1470, ptr %r24
  store i64 0, ptr %r1468
  br label %if_x_308
if_e_307:
  br label %if_x_308
if_x_308:
  %r1471 = load i64, ptr %r1468
  %r1472 = load ptr, ptr %r5
  %r1473 = load i64, ptr %r24
  %r1474 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1472, i64 %r1473)
  store ptr %r1474, ptr %r1475
  %r1476 = load ptr, ptr %r1415
  %r1477 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1478 = load ptr, ptr %r1449
  call void @bs_inc_rc(ptr %r1478)
  %r1479 = getelementptr inbounds i8, ptr %r1477, i64 16
  store ptr %r1478, ptr %r1479
  %r1480 = load ptr, ptr %r1475
  %r1481 = getelementptr inbounds i8, ptr %r1480, i64 16
  %r1482 = load ptr, ptr %r1481
  call void @bs_inc_rc(ptr %r1482)
  %r1483 = getelementptr inbounds i8, ptr %r1477, i64 24
  store ptr %r1482, ptr %r1483
  call void @bs_inc_rc(ptr %r1477)
  %r1484 = ptrtoint ptr %r1477 to i64
  %r1485 = call ptr @bs_list_push(ptr %r1476, i64 %r1484)
  store ptr %r1485, ptr %r1415
  %r1486 = load ptr, ptr %r5
  %r1487 = load ptr, ptr %r1475
  %r1488 = getelementptr inbounds i8, ptr %r1487, i64 24
  %r1489 = load i64, ptr %r1488
  %r1490 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1486, i64 %r1489)
  store i64 %r1490, ptr %r24
  %r1492 = load i64, ptr %r24
  %r1493 = load i64, ptr %r10
  %r1494 = icmp slt i64 %r1492, %r1493
  store i1 %r1494, ptr %r1491
  br i1 %r1494, label %sc_rhs_309, label %sc_end_310
sc_rhs_309:
  %r1495 = load ptr, ptr %r5
  %r1496 = load i64, ptr %r24
  %r1497 = getelementptr inbounds i8, ptr %r1495, i64 24
  %r1498 = load ptr, ptr %r1497
  %r1499 = getelementptr inbounds i64, ptr %r1498, i64 %r1496
  %r1500 = load i64, ptr %r1499
  %r1501 = inttoptr i64 %r1500 to ptr
  %r1502 = getelementptr inbounds i8, ptr %r1501, i64 24
  %r1503 = load ptr, ptr %r1502
  %r1504 = call i8 @bs_str_eq(ptr %r1503, ptr @.str_19)
  %r1505 = icmp ne i8 %r1504, 0
  store i1 %r1505, ptr %r1491
  br label %sc_end_310
sc_end_310:
  %r1506 = load i1, ptr %r1491
  store i64 0, ptr %r1507
  br i1 %r1506, label %if_t_311, label %if_e_312
if_t_311:
  %r1508 = load i64, ptr %r24
  %r1509 = add i64 %r1508, 1
  store i64 %r1509, ptr %r24
  store i64 0, ptr %r1507
  br label %if_x_313
if_e_312:
  br label %if_x_313
if_x_313:
  %r1510 = load i64, ptr %r1507
  %r1511 = load ptr, ptr %r1475
  call void @bs_dec_rc(ptr %r1511)
  %r1512 = load ptr, ptr %r1449
  call void @bs_dec_rc(ptr %r1512)
  br label %w_c_296
w_e_298:
  %r1514 = load i64, ptr %r24
  %r1515 = load i64, ptr %r10
  %r1516 = icmp slt i64 %r1514, %r1515
  store i1 %r1516, ptr %r1513
  br i1 %r1516, label %sc_rhs_314, label %sc_end_315
sc_rhs_314:
  %r1517 = load ptr, ptr %r5
  %r1518 = load i64, ptr %r24
  %r1519 = getelementptr inbounds i8, ptr %r1517, i64 24
  %r1520 = load ptr, ptr %r1519
  %r1521 = getelementptr inbounds i64, ptr %r1520, i64 %r1518
  %r1522 = load i64, ptr %r1521
  %r1523 = inttoptr i64 %r1522 to ptr
  %r1524 = getelementptr inbounds i8, ptr %r1523, i64 24
  %r1525 = load ptr, ptr %r1524
  %r1526 = call i8 @bs_str_eq(ptr %r1525, ptr @.str_10)
  %r1527 = icmp ne i8 %r1526, 0
  store i1 %r1527, ptr %r1513
  br label %sc_end_315
sc_end_315:
  %r1528 = load i1, ptr %r1513
  store i64 0, ptr %r1529
  br i1 %r1528, label %if_t_316, label %if_e_317
if_t_316:
  %r1530 = load i64, ptr %r24
  %r1531 = add i64 %r1530, 1
  store i64 %r1531, ptr %r24
  store i64 0, ptr %r1529
  br label %if_x_318
if_e_317:
  br label %if_x_318
if_x_318:
  %r1532 = load i64, ptr %r1529
  store ptr @.str_8, ptr %r1533
  %r1535 = load i64, ptr %r24
  %r1536 = load i64, ptr %r10
  %r1537 = icmp slt i64 %r1535, %r1536
  store i1 %r1537, ptr %r1534
  br i1 %r1537, label %sc_rhs_319, label %sc_end_320
sc_rhs_319:
  %r1538 = load ptr, ptr %r5
  %r1539 = load i64, ptr %r24
  %r1540 = getelementptr inbounds i8, ptr %r1538, i64 24
  %r1541 = load ptr, ptr %r1540
  %r1542 = getelementptr inbounds i64, ptr %r1541, i64 %r1539
  %r1543 = load i64, ptr %r1542
  %r1544 = inttoptr i64 %r1543 to ptr
  %r1545 = getelementptr inbounds i8, ptr %r1544, i64 24
  %r1546 = load ptr, ptr %r1545
  %r1547 = call i8 @bs_str_eq(ptr %r1546, ptr @.str_73)
  %r1548 = icmp ne i8 %r1547, 0
  store i1 %r1548, ptr %r1534
  br label %sc_end_320
sc_end_320:
  %r1549 = load i1, ptr %r1534
  store i64 0, ptr %r1550
  br i1 %r1549, label %if_t_321, label %if_e_322
if_t_321:
  %r1551 = load ptr, ptr %r5
  %r1552 = load i64, ptr %r24
  %r1553 = add i64 %r1552, 1
  %r1554 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1551, i64 %r1553)
  store ptr %r1554, ptr %r1555
  %r1556 = load ptr, ptr %r1555
  %r1557 = getelementptr inbounds i8, ptr %r1556, i64 16
  %r1558 = load ptr, ptr %r1557
  call void @bs_inc_rc(ptr %r1558)
  store ptr %r1558, ptr %r1533
  %r1559 = load ptr, ptr %r1555
  %r1560 = getelementptr inbounds i8, ptr %r1559, i64 24
  %r1561 = load i64, ptr %r1560
  store i64 %r1561, ptr %r24
  %r1562 = load ptr, ptr %r1555
  call void @bs_dec_rc(ptr %r1562)
  store i64 0, ptr %r1550
  br label %if_x_323
if_e_322:
  br label %if_x_323
if_x_323:
  %r1563 = load i64, ptr %r1550
  %r1564 = load ptr, ptr %r23
  %r1565 = call ptr @bs_alloc(i32 6, i32 7, i64 56)
  %r1566 = load i1, ptr %r649
  %r1567 = getelementptr inbounds i8, ptr %r1565, i64 16
  store i1 %r1566, ptr %r1567
  %r1568 = getelementptr inbounds i8, ptr %r1565, i64 24
  store i1 false, ptr %r1568
  %r1569 = load ptr, ptr %r1391
  call void @bs_inc_rc(ptr %r1569)
  %r1570 = getelementptr inbounds i8, ptr %r1565, i64 32
  store ptr %r1569, ptr %r1570
  %r1571 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r1571)
  %r1572 = getelementptr inbounds i8, ptr %r1565, i64 40
  store ptr %r1571, ptr %r1572
  %r1573 = load ptr, ptr %r1415
  call void @bs_inc_rc(ptr %r1573)
  %r1574 = getelementptr inbounds i8, ptr %r1565, i64 48
  store ptr %r1573, ptr %r1574
  %r1575 = load ptr, ptr %r1533
  call void @bs_inc_rc(ptr %r1575)
  %r1576 = getelementptr inbounds i8, ptr %r1565, i64 56
  store ptr %r1575, ptr %r1576
  %r1577 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r1577)
  %r1578 = getelementptr inbounds i8, ptr %r1565, i64 64
  store ptr %r1577, ptr %r1578
  call void @bs_inc_rc(ptr %r1565)
  %r1579 = ptrtoint ptr %r1565 to i64
  %r1580 = call ptr @bs_list_push(ptr %r1564, i64 %r1579)
  store ptr %r1580, ptr %r23
  br label %w_c_1
if_e_289:
  br label %if_x_290
if_x_290:
  %r1581 = load i64, ptr %r1379
  br label %w_c_1
if_e_273:
  br label %if_x_274
if_x_274:
  %r1582 = load i64, ptr %r1318
  store i1 false, ptr %r1583
  %r1584 = load ptr, ptr %r679
  %r1585 = call i8 @bs_str_eq(ptr %r1584, ptr @.str_74)
  %r1586 = icmp ne i8 %r1585, 0
  store i64 0, ptr %r1587
  br i1 %r1586, label %if_t_324, label %if_e_325
if_t_324:
  store i1 true, ptr %r1583
  %r1588 = load i64, ptr %r24
  %r1589 = add i64 %r1588, 1
  store i64 %r1589, ptr %r24
  %r1591 = load i64, ptr %r24
  %r1592 = load i64, ptr %r10
  %r1593 = icmp slt i64 %r1591, %r1592
  store i1 %r1593, ptr %r1590
  br i1 %r1593, label %sc_rhs_327, label %sc_end_328
sc_rhs_327:
  %r1595 = load ptr, ptr %r5
  %r1596 = load i64, ptr %r24
  %r1597 = getelementptr inbounds i8, ptr %r1595, i64 24
  %r1598 = load ptr, ptr %r1597
  %r1599 = getelementptr inbounds i64, ptr %r1598, i64 %r1596
  %r1600 = load i64, ptr %r1599
  %r1601 = inttoptr i64 %r1600 to ptr
  %r1602 = getelementptr inbounds i8, ptr %r1601, i64 16
  %r1603 = load ptr, ptr %r1602
  store i1 false, ptr %r1604
  %r1605 = icmp eq ptr %r1603, @.str_70
  br i1 %r1605, label %eqg_s_329, label %eqg_c_330
eqg_s_329:
  store i1 true, ptr %r1604
  br label %eqg_x_332
eqg_c_330:
  %r1606 = icmp eq ptr %r1603, null
  %r1607 = icmp eq ptr @.str_70, null
  %r1608 = or i1 %r1606, %r1607
  br i1 %r1608, label %eqg_x_332, label %eqg_d_331
eqg_d_331:
  %r1609 = getelementptr inbounds i8, ptr %r1603, i64 16
  %r1610 = load i64, ptr %r1609
  %r1611 = getelementptr inbounds i8, ptr @.str_70, i64 16
  %r1612 = load i64, ptr %r1611
  %r1613 = icmp eq i64 %r1610, %r1612
  store i1 %r1613, ptr %r1604
  br label %eqg_x_332
eqg_x_332:
  %r1614 = load i1, ptr %r1604
  store i1 %r1614, ptr %r1594
  br i1 %r1614, label %sc_end_334, label %sc_rhs_333
sc_rhs_333:
  %r1615 = load ptr, ptr %r5
  %r1616 = load i64, ptr %r24
  %r1617 = getelementptr inbounds i8, ptr %r1615, i64 24
  %r1618 = load ptr, ptr %r1617
  %r1619 = getelementptr inbounds i64, ptr %r1618, i64 %r1616
  %r1620 = load i64, ptr %r1619
  %r1621 = inttoptr i64 %r1620 to ptr
  %r1622 = getelementptr inbounds i8, ptr %r1621, i64 24
  %r1623 = load ptr, ptr %r1622
  %r1624 = call i8 @bs_str_eq(ptr %r1623, ptr @.str_71)
  %r1625 = icmp ne i8 %r1624, 0
  store i1 %r1625, ptr %r1594
  br label %sc_end_334
sc_end_334:
  %r1626 = load i1, ptr %r1594
  store i1 %r1626, ptr %r1590
  br label %sc_end_328
sc_end_328:
  %r1627 = load i1, ptr %r1590
  store i64 0, ptr %r1628
  br i1 %r1627, label %if_t_335, label %if_e_336
if_t_335:
  %r1629 = load i64, ptr %r24
  %r1630 = add i64 %r1629, 1
  store i64 %r1630, ptr %r24
  store i64 0, ptr %r1628
  br label %if_x_337
if_e_336:
  br label %if_x_337
if_x_337:
  %r1631 = load i64, ptr %r1628
  %r1632 = load i64, ptr %r24
  %r1633 = load i64, ptr %r10
  %r1634 = icmp slt i64 %r1632, %r1633
  store i64 0, ptr %r1635
  br i1 %r1634, label %if_t_338, label %if_e_339
if_t_338:
  %r1636 = load ptr, ptr %r5
  %r1637 = load i64, ptr %r24
  %r1638 = getelementptr inbounds i8, ptr %r1636, i64 24
  %r1639 = load ptr, ptr %r1638
  %r1640 = getelementptr inbounds i64, ptr %r1639, i64 %r1637
  %r1641 = load i64, ptr %r1640
  %r1642 = inttoptr i64 %r1641 to ptr
  %r1643 = getelementptr inbounds i8, ptr %r1642, i64 24
  %r1644 = load ptr, ptr %r1643
  call void @bs_inc_rc(ptr %r1644)
  store ptr %r1644, ptr %r679
  store i64 0, ptr %r1635
  br label %if_x_340
if_e_339:
  br label %if_x_340
if_x_340:
  %r1645 = load i64, ptr %r1635
  store i64 %r1645, ptr %r1587
  br label %if_x_326
if_e_325:
  br label %if_x_326
if_x_326:
  %r1646 = load i64, ptr %r1587
  %r1648 = load ptr, ptr %r679
  %r1649 = call i8 @bs_str_eq(ptr %r1648, ptr @.str_72)
  %r1650 = icmp ne i8 %r1649, 0
  store i1 %r1650, ptr %r1647
  br i1 %r1650, label %sc_rhs_341, label %sc_end_342
sc_rhs_341:
  %r1651 = load i64, ptr %r24
  %r1652 = add i64 %r1651, 1
  %r1653 = load i64, ptr %r10
  %r1654 = icmp slt i64 %r1652, %r1653
  store i1 %r1654, ptr %r1647
  br label %sc_end_342
sc_end_342:
  %r1655 = load i1, ptr %r1647
  store i64 0, ptr %r1656
  br i1 %r1655, label %if_t_343, label %if_e_344
if_t_343:
  %r1657 = load ptr, ptr %r5
  %r1658 = load i64, ptr %r24
  %r1659 = add i64 %r1658, 1
  %r1660 = getelementptr inbounds i8, ptr %r1657, i64 24
  %r1661 = load ptr, ptr %r1660
  %r1662 = getelementptr inbounds i64, ptr %r1661, i64 %r1659
  %r1663 = load i64, ptr %r1662
  %r1664 = inttoptr i64 %r1663 to ptr
  %r1665 = getelementptr inbounds i8, ptr %r1664, i64 24
  %r1666 = load ptr, ptr %r1665
  store ptr %r1666, ptr %r1667
  call void @bs_inc_rc(ptr %r1666)
  %r1668 = load ptr, ptr %r5
  %r1669 = load i64, ptr %r24
  %r1670 = add i64 %r1669, 2
  %r1671 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1668, i64 %r1670)
  store i64 %r1671, ptr %r24
  %r1672 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1672, ptr %r1673
  %r1675 = load i64, ptr %r24
  %r1676 = load i64, ptr %r10
  %r1677 = icmp slt i64 %r1675, %r1676
  store i1 %r1677, ptr %r1674
  br i1 %r1677, label %sc_rhs_346, label %sc_end_347
sc_rhs_346:
  %r1678 = load ptr, ptr %r5
  %r1679 = load i64, ptr %r24
  %r1680 = getelementptr inbounds i8, ptr %r1678, i64 24
  %r1681 = load ptr, ptr %r1680
  %r1682 = getelementptr inbounds i64, ptr %r1681, i64 %r1679
  %r1683 = load i64, ptr %r1682
  %r1684 = inttoptr i64 %r1683 to ptr
  %r1685 = getelementptr inbounds i8, ptr %r1684, i64 24
  %r1686 = load ptr, ptr %r1685
  %r1687 = call i8 @bs_str_eq(ptr %r1686, ptr @.str_11)
  %r1688 = icmp ne i8 %r1687, 0
  store i1 %r1688, ptr %r1674
  br label %sc_end_347
sc_end_347:
  %r1689 = load i1, ptr %r1674
  store i64 0, ptr %r1690
  br i1 %r1689, label %if_t_348, label %if_e_349
if_t_348:
  %r1691 = load i64, ptr %r24
  %r1692 = add i64 %r1691, 1
  store i64 %r1692, ptr %r24
  br label %w_c_351
w_c_351:
  %r1694 = load i64, ptr %r24
  %r1695 = load i64, ptr %r10
  %r1696 = icmp slt i64 %r1694, %r1695
  store i1 %r1696, ptr %r1693
  br i1 %r1696, label %sc_rhs_354, label %sc_end_355
sc_rhs_354:
  %r1697 = load ptr, ptr %r5
  %r1698 = load i64, ptr %r24
  %r1699 = getelementptr inbounds i8, ptr %r1697, i64 24
  %r1700 = load ptr, ptr %r1699
  %r1701 = getelementptr inbounds i64, ptr %r1700, i64 %r1698
  %r1702 = load i64, ptr %r1701
  %r1703 = inttoptr i64 %r1702 to ptr
  %r1704 = getelementptr inbounds i8, ptr %r1703, i64 24
  %r1705 = load ptr, ptr %r1704
  %r1706 = call i8 @bs_str_eq(ptr %r1705, ptr @.str_12)
  %r1707 = icmp ne i8 %r1706, 0
  %r1708 = xor i1 %r1707, true
  store i1 %r1708, ptr %r1693
  br label %sc_end_355
sc_end_355:
  %r1709 = load i1, ptr %r1693
  br i1 %r1709, label %w_b_352, label %w_e_353
w_b_352:
  %r1711 = load ptr, ptr %r5
  %r1712 = load i64, ptr %r24
  %r1713 = getelementptr inbounds i8, ptr %r1711, i64 24
  %r1714 = load ptr, ptr %r1713
  %r1715 = getelementptr inbounds i64, ptr %r1714, i64 %r1712
  %r1716 = load i64, ptr %r1715
  %r1717 = inttoptr i64 %r1716 to ptr
  %r1718 = getelementptr inbounds i8, ptr %r1717, i64 24
  %r1719 = load ptr, ptr %r1718
  %r1720 = call i8 @bs_str_eq(ptr %r1719, ptr @.str_19)
  %r1721 = icmp ne i8 %r1720, 0
  %r1722 = xor i1 %r1721, true
  store i1 %r1722, ptr %r1710
  br i1 %r1722, label %sc_rhs_356, label %sc_end_357
sc_rhs_356:
  %r1723 = load ptr, ptr %r5
  %r1724 = load i64, ptr %r24
  %r1725 = getelementptr inbounds i8, ptr %r1723, i64 24
  %r1726 = load ptr, ptr %r1725
  %r1727 = getelementptr inbounds i64, ptr %r1726, i64 %r1724
  %r1728 = load i64, ptr %r1727
  %r1729 = inttoptr i64 %r1728 to ptr
  %r1730 = getelementptr inbounds i8, ptr %r1729, i64 24
  %r1731 = load ptr, ptr %r1730
  %r1732 = call i8 @bs_str_eq(ptr %r1731, ptr @.str_1)
  %r1733 = icmp ne i8 %r1732, 0
  %r1734 = xor i1 %r1733, true
  store i1 %r1734, ptr %r1710
  br label %sc_end_357
sc_end_357:
  %r1735 = load i1, ptr %r1710
  store i64 0, ptr %r1736
  br i1 %r1735, label %if_t_358, label %if_e_359
if_t_358:
  %r1737 = load ptr, ptr %r1673
  %r1738 = load ptr, ptr %r5
  %r1739 = load i64, ptr %r24
  %r1740 = getelementptr inbounds i8, ptr %r1738, i64 24
  %r1741 = load ptr, ptr %r1740
  %r1742 = getelementptr inbounds i64, ptr %r1741, i64 %r1739
  %r1743 = load i64, ptr %r1742
  %r1744 = inttoptr i64 %r1743 to ptr
  %r1745 = getelementptr inbounds i8, ptr %r1744, i64 24
  %r1746 = load ptr, ptr %r1745
  call void @bs_inc_rc(ptr %r1746)
  %r1747 = ptrtoint ptr %r1746 to i64
  %r1748 = call ptr @bs_list_push(ptr %r1737, i64 %r1747)
  store ptr %r1748, ptr %r1673
  store i64 0, ptr %r1736
  br label %if_x_360
if_e_359:
  br label %if_x_360
if_x_360:
  %r1749 = load i64, ptr %r1736
  %r1750 = load i64, ptr %r24
  %r1751 = add i64 %r1750, 1
  store i64 %r1751, ptr %r24
  br label %w_c_351
w_e_353:
  %r1753 = load i64, ptr %r24
  %r1754 = load i64, ptr %r10
  %r1755 = icmp slt i64 %r1753, %r1754
  store i1 %r1755, ptr %r1752
  br i1 %r1755, label %sc_rhs_361, label %sc_end_362
sc_rhs_361:
  %r1756 = load ptr, ptr %r5
  %r1757 = load i64, ptr %r24
  %r1758 = getelementptr inbounds i8, ptr %r1756, i64 24
  %r1759 = load ptr, ptr %r1758
  %r1760 = getelementptr inbounds i64, ptr %r1759, i64 %r1757
  %r1761 = load i64, ptr %r1760
  %r1762 = inttoptr i64 %r1761 to ptr
  %r1763 = getelementptr inbounds i8, ptr %r1762, i64 24
  %r1764 = load ptr, ptr %r1763
  %r1765 = call i8 @bs_str_eq(ptr %r1764, ptr @.str_12)
  %r1766 = icmp ne i8 %r1765, 0
  store i1 %r1766, ptr %r1752
  br label %sc_end_362
sc_end_362:
  %r1767 = load i1, ptr %r1752
  store i64 0, ptr %r1768
  br i1 %r1767, label %if_t_363, label %if_e_364
if_t_363:
  %r1769 = load i64, ptr %r24
  %r1770 = add i64 %r1769, 1
  store i64 %r1770, ptr %r24
  store i64 0, ptr %r1768
  br label %if_x_365
if_e_364:
  br label %if_x_365
if_x_365:
  %r1771 = load i64, ptr %r1768
  %r1772 = load ptr, ptr %r5
  %r1773 = load i64, ptr %r24
  %r1774 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1772, i64 %r1773)
  store i64 %r1774, ptr %r24
  store i64 0, ptr %r1690
  br label %if_x_350
if_e_349:
  br label %if_x_350
if_x_350:
  %r1775 = load i64, ptr %r1690
  %r1777 = load i64, ptr %r24
  %r1778 = load i64, ptr %r10
  %r1779 = icmp slt i64 %r1777, %r1778
  store i1 %r1779, ptr %r1776
  br i1 %r1779, label %sc_rhs_366, label %sc_end_367
sc_rhs_366:
  %r1780 = load ptr, ptr %r5
  %r1781 = load i64, ptr %r24
  %r1782 = getelementptr inbounds i8, ptr %r1780, i64 24
  %r1783 = load ptr, ptr %r1782
  %r1784 = getelementptr inbounds i64, ptr %r1783, i64 %r1781
  %r1785 = load i64, ptr %r1784
  %r1786 = inttoptr i64 %r1785 to ptr
  %r1787 = getelementptr inbounds i8, ptr %r1786, i64 24
  %r1788 = load ptr, ptr %r1787
  %r1789 = call i8 @bs_str_eq(ptr %r1788, ptr @.str_9)
  %r1790 = icmp ne i8 %r1789, 0
  store i1 %r1790, ptr %r1776
  br label %sc_end_367
sc_end_367:
  %r1791 = load i1, ptr %r1776
  store i64 0, ptr %r1792
  br i1 %r1791, label %if_t_368, label %if_e_369
if_t_368:
  %r1793 = load i64, ptr %r24
  %r1794 = add i64 %r1793, 1
  store i64 %r1794, ptr %r24
  store i64 0, ptr %r1792
  br label %if_x_370
if_e_369:
  br label %if_x_370
if_x_370:
  %r1795 = load i64, ptr %r1792
  %r1796 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1796, ptr %r1797
  br label %w_c_371
w_c_371:
  %r1798 = load i64, ptr %r24
  %r1799 = load i64, ptr %r10
  %r1800 = icmp slt i64 %r1798, %r1799
  br i1 %r1800, label %w_b_372, label %w_e_373
w_b_372:
  %r1801 = load ptr, ptr %r5
  %r1802 = load i64, ptr %r24
  %r1803 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1801, i64 %r1802)
  store i64 %r1803, ptr %r24
  %r1805 = load i64, ptr %r24
  %r1806 = load i64, ptr %r10
  %r1807 = icmp sge i64 %r1805, %r1806
  store i1 %r1807, ptr %r1804
  br i1 %r1807, label %sc_end_375, label %sc_rhs_374
sc_rhs_374:
  %r1808 = load ptr, ptr %r5
  %r1809 = load i64, ptr %r24
  %r1810 = getelementptr inbounds i8, ptr %r1808, i64 24
  %r1811 = load ptr, ptr %r1810
  %r1812 = getelementptr inbounds i64, ptr %r1811, i64 %r1809
  %r1813 = load i64, ptr %r1812
  %r1814 = inttoptr i64 %r1813 to ptr
  %r1815 = getelementptr inbounds i8, ptr %r1814, i64 24
  %r1816 = load ptr, ptr %r1815
  %r1817 = call i8 @bs_str_eq(ptr %r1816, ptr @.str_10)
  %r1818 = icmp ne i8 %r1817, 0
  store i1 %r1818, ptr %r1804
  br label %sc_end_375
sc_end_375:
  %r1819 = load i1, ptr %r1804
  store i64 0, ptr %r1820
  br i1 %r1819, label %if_t_376, label %if_e_377
if_t_376:
  br label %w_e_373
if_e_377:
  br label %if_x_378
if_x_378:
  %r1821 = load i64, ptr %r1820
  %r1822 = load ptr, ptr %r5
  %r1823 = load i64, ptr %r24
  %r1824 = getelementptr inbounds i8, ptr %r1822, i64 24
  %r1825 = load ptr, ptr %r1824
  %r1826 = getelementptr inbounds i64, ptr %r1825, i64 %r1823
  %r1827 = load i64, ptr %r1826
  %r1828 = inttoptr i64 %r1827 to ptr
  %r1829 = getelementptr inbounds i8, ptr %r1828, i64 24
  %r1830 = load ptr, ptr %r1829
  store ptr %r1830, ptr %r1831
  call void @bs_inc_rc(ptr %r1830)
  %r1832 = load i64, ptr %r24
  %r1833 = add i64 %r1832, 1
  store i64 %r1833, ptr %r24
  %r1835 = load i64, ptr %r24
  %r1836 = load i64, ptr %r10
  %r1837 = icmp slt i64 %r1835, %r1836
  store i1 %r1837, ptr %r1834
  br i1 %r1837, label %sc_rhs_379, label %sc_end_380
sc_rhs_379:
  %r1838 = load ptr, ptr %r5
  %r1839 = load i64, ptr %r24
  %r1840 = getelementptr inbounds i8, ptr %r1838, i64 24
  %r1841 = load ptr, ptr %r1840
  %r1842 = getelementptr inbounds i64, ptr %r1841, i64 %r1839
  %r1843 = load i64, ptr %r1842
  %r1844 = inttoptr i64 %r1843 to ptr
  %r1845 = getelementptr inbounds i8, ptr %r1844, i64 24
  %r1846 = load ptr, ptr %r1845
  %r1847 = call i8 @bs_str_eq(ptr %r1846, ptr @.str_30)
  %r1848 = icmp ne i8 %r1847, 0
  store i1 %r1848, ptr %r1834
  br label %sc_end_380
sc_end_380:
  %r1849 = load i1, ptr %r1834
  store i64 0, ptr %r1850
  br i1 %r1849, label %if_t_381, label %if_e_382
if_t_381:
  %r1851 = load i64, ptr %r24
  %r1852 = add i64 %r1851, 1
  store i64 %r1852, ptr %r24
  store i64 0, ptr %r1850
  br label %if_x_383
if_e_382:
  br label %if_x_383
if_x_383:
  %r1853 = load i64, ptr %r1850
  %r1854 = load ptr, ptr %r5
  %r1855 = load i64, ptr %r24
  %r1856 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1854, i64 %r1855)
  store ptr %r1856, ptr %r1857
  %r1858 = load ptr, ptr %r1797
  %r1859 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1860 = load ptr, ptr %r1831
  call void @bs_inc_rc(ptr %r1860)
  %r1861 = getelementptr inbounds i8, ptr %r1859, i64 16
  store ptr %r1860, ptr %r1861
  %r1862 = load ptr, ptr %r1857
  %r1863 = getelementptr inbounds i8, ptr %r1862, i64 16
  %r1864 = load ptr, ptr %r1863
  call void @bs_inc_rc(ptr %r1864)
  %r1865 = getelementptr inbounds i8, ptr %r1859, i64 24
  store ptr %r1864, ptr %r1865
  call void @bs_inc_rc(ptr %r1859)
  %r1866 = ptrtoint ptr %r1859 to i64
  %r1867 = call ptr @bs_list_push(ptr %r1858, i64 %r1866)
  store ptr %r1867, ptr %r1797
  %r1868 = load ptr, ptr %r5
  %r1869 = load ptr, ptr %r1857
  %r1870 = getelementptr inbounds i8, ptr %r1869, i64 24
  %r1871 = load i64, ptr %r1870
  %r1872 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1868, i64 %r1871)
  store i64 %r1872, ptr %r24
  %r1874 = load i64, ptr %r24
  %r1875 = load i64, ptr %r10
  %r1876 = icmp slt i64 %r1874, %r1875
  store i1 %r1876, ptr %r1873
  br i1 %r1876, label %sc_rhs_384, label %sc_end_385
sc_rhs_384:
  %r1877 = load ptr, ptr %r5
  %r1878 = load i64, ptr %r24
  %r1879 = getelementptr inbounds i8, ptr %r1877, i64 24
  %r1880 = load ptr, ptr %r1879
  %r1881 = getelementptr inbounds i64, ptr %r1880, i64 %r1878
  %r1882 = load i64, ptr %r1881
  %r1883 = inttoptr i64 %r1882 to ptr
  %r1884 = getelementptr inbounds i8, ptr %r1883, i64 24
  %r1885 = load ptr, ptr %r1884
  %r1886 = call i8 @bs_str_eq(ptr %r1885, ptr @.str_19)
  %r1887 = icmp ne i8 %r1886, 0
  store i1 %r1887, ptr %r1873
  br label %sc_end_385
sc_end_385:
  %r1888 = load i1, ptr %r1873
  store i64 0, ptr %r1889
  br i1 %r1888, label %if_t_386, label %if_e_387
if_t_386:
  %r1890 = load i64, ptr %r24
  %r1891 = add i64 %r1890, 1
  store i64 %r1891, ptr %r24
  store i64 0, ptr %r1889
  br label %if_x_388
if_e_387:
  br label %if_x_388
if_x_388:
  %r1892 = load i64, ptr %r1889
  %r1893 = load ptr, ptr %r1857
  call void @bs_dec_rc(ptr %r1893)
  %r1894 = load ptr, ptr %r1831
  call void @bs_dec_rc(ptr %r1894)
  br label %w_c_371
w_e_373:
  %r1896 = load i64, ptr %r24
  %r1897 = load i64, ptr %r10
  %r1898 = icmp slt i64 %r1896, %r1897
  store i1 %r1898, ptr %r1895
  br i1 %r1898, label %sc_rhs_389, label %sc_end_390
sc_rhs_389:
  %r1899 = load ptr, ptr %r5
  %r1900 = load i64, ptr %r24
  %r1901 = getelementptr inbounds i8, ptr %r1899, i64 24
  %r1902 = load ptr, ptr %r1901
  %r1903 = getelementptr inbounds i64, ptr %r1902, i64 %r1900
  %r1904 = load i64, ptr %r1903
  %r1905 = inttoptr i64 %r1904 to ptr
  %r1906 = getelementptr inbounds i8, ptr %r1905, i64 24
  %r1907 = load ptr, ptr %r1906
  %r1908 = call i8 @bs_str_eq(ptr %r1907, ptr @.str_10)
  %r1909 = icmp ne i8 %r1908, 0
  store i1 %r1909, ptr %r1895
  br label %sc_end_390
sc_end_390:
  %r1910 = load i1, ptr %r1895
  store i64 0, ptr %r1911
  br i1 %r1910, label %if_t_391, label %if_e_392
if_t_391:
  %r1912 = load i64, ptr %r24
  %r1913 = add i64 %r1912, 1
  store i64 %r1913, ptr %r24
  store i64 0, ptr %r1911
  br label %if_x_393
if_e_392:
  br label %if_x_393
if_x_393:
  %r1914 = load i64, ptr %r1911
  store ptr @.str_8, ptr %r1915
  %r1916 = load ptr, ptr %r5
  %r1917 = load i64, ptr %r24
  %r1918 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1916, i64 %r1917)
  store i64 %r1918, ptr %r24
  %r1920 = load i64, ptr %r24
  %r1921 = load i64, ptr %r10
  %r1922 = icmp slt i64 %r1920, %r1921
  store i1 %r1922, ptr %r1919
  br i1 %r1922, label %sc_rhs_394, label %sc_end_395
sc_rhs_394:
  %r1923 = load ptr, ptr %r5
  %r1924 = load i64, ptr %r24
  %r1925 = getelementptr inbounds i8, ptr %r1923, i64 24
  %r1926 = load ptr, ptr %r1925
  %r1927 = getelementptr inbounds i64, ptr %r1926, i64 %r1924
  %r1928 = load i64, ptr %r1927
  %r1929 = inttoptr i64 %r1928 to ptr
  %r1930 = getelementptr inbounds i8, ptr %r1929, i64 24
  %r1931 = load ptr, ptr %r1930
  %r1932 = call i8 @bs_str_eq(ptr %r1931, ptr @.str_73)
  %r1933 = icmp ne i8 %r1932, 0
  store i1 %r1933, ptr %r1919
  br label %sc_end_395
sc_end_395:
  %r1934 = load i1, ptr %r1919
  store i64 0, ptr %r1935
  br i1 %r1934, label %if_t_396, label %if_e_397
if_t_396:
  %r1936 = load ptr, ptr %r5
  %r1937 = load i64, ptr %r24
  %r1938 = add i64 %r1937, 1
  %r1939 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1936, i64 %r1938)
  store ptr %r1939, ptr %r1940
  %r1941 = load ptr, ptr %r1940
  %r1942 = getelementptr inbounds i8, ptr %r1941, i64 16
  %r1943 = load ptr, ptr %r1942
  call void @bs_inc_rc(ptr %r1943)
  store ptr %r1943, ptr %r1915
  %r1944 = load ptr, ptr %r1940
  %r1945 = getelementptr inbounds i8, ptr %r1944, i64 24
  %r1946 = load i64, ptr %r1945
  store i64 %r1946, ptr %r24
  %r1947 = load ptr, ptr %r1940
  call void @bs_dec_rc(ptr %r1947)
  store i64 0, ptr %r1935
  br label %if_x_398
if_e_397:
  br label %if_x_398
if_x_398:
  %r1948 = load i64, ptr %r1935
  %r1949 = load ptr, ptr %r5
  %r1950 = load i64, ptr %r24
  %r1951 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r1949, i64 %r1950)
  store ptr %r1951, ptr %r1952
  %r1953 = load ptr, ptr %r21
  %r1954 = call ptr @bs_alloc(i32 6, i32 7, i64 56)
  %r1956 = load i1, ptr %r649
  store i1 %r1956, ptr %r1955
  br i1 %r1956, label %sc_end_400, label %sc_rhs_399
sc_rhs_399:
  %r1957 = load i1, ptr %r1583
  store i1 %r1957, ptr %r1955
  br label %sc_end_400
sc_end_400:
  %r1958 = load i1, ptr %r1955
  %r1959 = getelementptr inbounds i8, ptr %r1954, i64 16
  store i1 %r1958, ptr %r1959
  %r1960 = load i1, ptr %r1583
  %r1961 = getelementptr inbounds i8, ptr %r1954, i64 24
  store i1 %r1960, ptr %r1961
  %r1962 = load ptr, ptr %r1667
  call void @bs_inc_rc(ptr %r1962)
  %r1963 = getelementptr inbounds i8, ptr %r1954, i64 32
  store ptr %r1962, ptr %r1963
  %r1964 = load ptr, ptr %r1673
  call void @bs_inc_rc(ptr %r1964)
  %r1965 = getelementptr inbounds i8, ptr %r1954, i64 40
  store ptr %r1964, ptr %r1965
  %r1966 = load ptr, ptr %r1797
  call void @bs_inc_rc(ptr %r1966)
  %r1967 = getelementptr inbounds i8, ptr %r1954, i64 48
  store ptr %r1966, ptr %r1967
  %r1968 = load ptr, ptr %r1915
  call void @bs_inc_rc(ptr %r1968)
  %r1969 = getelementptr inbounds i8, ptr %r1954, i64 56
  store ptr %r1968, ptr %r1969
  %r1970 = load ptr, ptr %r1952
  %r1971 = getelementptr inbounds i8, ptr %r1970, i64 16
  %r1972 = load ptr, ptr %r1971
  call void @bs_inc_rc(ptr %r1972)
  %r1973 = getelementptr inbounds i8, ptr %r1954, i64 64
  store ptr %r1972, ptr %r1973
  call void @bs_inc_rc(ptr %r1954)
  %r1974 = ptrtoint ptr %r1954 to i64
  %r1975 = call ptr @bs_list_push(ptr %r1953, i64 %r1974)
  store ptr %r1975, ptr %r21
  %r1976 = load ptr, ptr %r1952
  %r1977 = getelementptr inbounds i8, ptr %r1976, i64 24
  %r1978 = load i64, ptr %r1977
  store i64 %r1978, ptr %r24
  br label %w_c_1
if_e_344:
  br label %if_x_345
if_x_345:
  %r1979 = load i64, ptr %r1656
  %r1980 = load i64, ptr %r24
  %r1981 = add i64 %r1980, 1
  store i64 %r1981, ptr %r24
  %r1982 = load ptr, ptr %r679
  call void @bs_dec_rc(ptr %r1982)
  %r1983 = load ptr, ptr %r484
  call void @bs_dec_rc(ptr %r1983)
  %r1984 = load ptr, ptr %r58
  call void @bs_dec_rc(ptr %r1984)
  br label %w_c_1
w_e_3:
  %r1985 = call ptr @bs_alloc(i32 6, i32 9, i64 72)
  %r1986 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r1986)
  %r1987 = getelementptr inbounds i8, ptr %r1985, i64 16
  store ptr %r1986, ptr %r1987
  %r1988 = load i1, ptr %r11
  %r1989 = getelementptr inbounds i8, ptr %r1985, i64 24
  store i1 %r1988, ptr %r1989
  %r1990 = load ptr, ptr %r13
  call void @bs_inc_rc(ptr %r1990)
  %r1991 = getelementptr inbounds i8, ptr %r1985, i64 32
  store ptr %r1990, ptr %r1991
  %r1992 = load ptr, ptr %r15
  call void @bs_inc_rc(ptr %r1992)
  %r1993 = getelementptr inbounds i8, ptr %r1985, i64 40
  store ptr %r1992, ptr %r1993
  %r1994 = load ptr, ptr %r17
  call void @bs_inc_rc(ptr %r1994)
  %r1995 = getelementptr inbounds i8, ptr %r1985, i64 48
  store ptr %r1994, ptr %r1995
  %r1996 = load ptr, ptr %r19
  call void @bs_inc_rc(ptr %r1996)
  %r1997 = getelementptr inbounds i8, ptr %r1985, i64 56
  store ptr %r1996, ptr %r1997
  %r1998 = load ptr, ptr %r21
  call void @bs_inc_rc(ptr %r1998)
  %r1999 = getelementptr inbounds i8, ptr %r1985, i64 64
  store ptr %r1998, ptr %r1999
  %r2000 = load ptr, ptr %r23
  call void @bs_inc_rc(ptr %r2000)
  %r2001 = getelementptr inbounds i8, ptr %r1985, i64 72
  store ptr %r2000, ptr %r2001
  %r2002 = load ptr, ptr %r2
  %r2003 = call ptr @bs_sha256(ptr %r2002)
  call void @bs_inc_rc(ptr %r2003)
  %r2004 = getelementptr inbounds i8, ptr %r1985, i64 80
  store ptr %r2003, ptr %r2004
  %r2005 = load ptr, ptr %r23
  %r2006 = icmp ne ptr %r2005, %r1985
  br i1 %r2006, label %arc_d_401, label %arc_s_402
arc_d_401:
  call void @bs_dec_rc(ptr %r2005)
  br label %arc_s_402
arc_s_402:
  %r2007 = load ptr, ptr %r21
  %r2008 = icmp ne ptr %r2007, %r1985
  br i1 %r2008, label %arc_d_403, label %arc_s_404
arc_d_403:
  call void @bs_dec_rc(ptr %r2007)
  br label %arc_s_404
arc_s_404:
  %r2009 = load ptr, ptr %r19
  %r2010 = icmp ne ptr %r2009, %r1985
  br i1 %r2010, label %arc_d_405, label %arc_s_406
arc_d_405:
  call void @bs_dec_rc(ptr %r2009)
  br label %arc_s_406
arc_s_406:
  %r2011 = load ptr, ptr %r17
  %r2012 = icmp ne ptr %r2011, %r1985
  br i1 %r2012, label %arc_d_407, label %arc_s_408
arc_d_407:
  call void @bs_dec_rc(ptr %r2011)
  br label %arc_s_408
arc_s_408:
  %r2013 = load ptr, ptr %r15
  %r2014 = icmp ne ptr %r2013, %r1985
  br i1 %r2014, label %arc_d_409, label %arc_s_410
arc_d_409:
  call void @bs_dec_rc(ptr %r2013)
  br label %arc_s_410
arc_s_410:
  %r2015 = load ptr, ptr %r13
  %r2016 = icmp ne ptr %r2015, %r1985
  br i1 %r2016, label %arc_d_411, label %arc_s_412
arc_d_411:
  call void @bs_dec_rc(ptr %r2015)
  br label %arc_s_412
arc_s_412:
  %r2017 = load ptr, ptr %r5
  %r2018 = icmp ne ptr %r2017, %r1985
  br i1 %r2018, label %arc_d_413, label %arc_s_414
arc_d_413:
  call void @bs_dec_rc(ptr %r2017)
  br label %arc_s_414
arc_s_414:
  ret ptr %r1985
}

define i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr %arg_src) {
entry:
  %r1 = alloca ptr
  store ptr %arg_src, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr @.str_75, ptr %r2)
  %r4 = getelementptr inbounds i8, ptr %r3, i64 64
  %r5 = load ptr, ptr %r4
  %r6 = getelementptr inbounds i8, ptr %r5, i64 12
  %r7 = load i32, ptr %r6
  %r8 = zext i32 %r7 to i64
  ret i64 %r8
}

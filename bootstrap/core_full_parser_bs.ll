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
declare ptr @bs_json_escape(ptr)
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
@.str_16 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"|\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"[\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"]\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c",\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"if\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"else\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"match\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"{\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"}\00" }, align 8
@.str_25 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"=>\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"return\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"break\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"continue\00" }, align 8
@.str_29 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c":\00" }, align 8
@.str_30 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c".\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"with\00" }, align 8
@.str_32 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"?\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"!\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"-\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"*\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"/\00" }, align 8
@.str_37 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"%\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"+\00" }, align 8
@.str_39 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"&\00" }, align 8
@.str_40 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"^\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"<<\00" }, align 8
@.str_42 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"<=\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c">=\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"==\00" }, align 8
@.str_45 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"!=\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"&&\00" }, align 8
@.str_47 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"||\00" }, align 8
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
@.str_64 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"pub\00" }, align 8
@.str_65 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"type\00" }, align 8
@.str_66 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"enum\00" }, align 8
@.str_67 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"extern\00" }, align 8
@.str_68 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Str\00" }, align 8
@.str_69 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"\22C\22\00" }, align 8
@.str_70 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"fn\00" }, align 8
@.str_71 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"->\00" }, align 8
@.str_72 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"test.bs\00" }, align 8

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
  %r155 = alloca i1
  %r156 = alloca i1
  %r178 = alloca i64
  %r189 = alloca ptr
  %r194 = alloca ptr
  %r224 = alloca i64
  %r229 = alloca i1
  %r245 = alloca i64
  %r262 = alloca ptr
  %r268 = alloca i64
  %r269 = alloca i1
  %r285 = alloca i64
  %r307 = alloca i64
  %r313 = alloca ptr
  %r314 = alloca i1
  %r334 = alloca ptr
  %r346 = alloca i1
  %r362 = alloca i64
  %r369 = alloca i1
  %r385 = alloca i64
  %r409 = alloca i64
  %r414 = alloca ptr
  %r420 = alloca ptr
  %r426 = alloca i64
  %r428 = alloca ptr
  %r429 = alloca i1
  %r445 = alloca i64
  %r450 = alloca i1
  %r466 = alloca i64
  %r470 = alloca ptr
  %r488 = alloca ptr
  %r532 = alloca i64
  %r537 = alloca ptr
  %r543 = alloca i64
  %r544 = alloca i1
  %r560 = alloca i64
  %r565 = alloca ptr
  %r567 = alloca ptr
  %r574 = alloca i1
  %r590 = alloca i64
  %r593 = alloca ptr
  %r594 = alloca i1
  %r595 = alloca i1
  %r639 = alloca i1
  %r655 = alloca i64
  %r662 = alloca i1
  %r678 = alloca i64
  %r682 = alloca ptr
  %r708 = alloca i1
  %r712 = alloca i1
  %r713 = alloca i1
  %r750 = alloca i64
  %r754 = alloca ptr
  %r794 = alloca ptr
  %r811 = alloca i1
  %r827 = alloca i64
  %r833 = alloca i1
  %r849 = alloca i64
  %r882 = alloca i1
  %r883 = alloca i1
  %r891 = alloca i1
  %r918 = alloca i64
  %r920 = alloca ptr
  %r923 = alloca i64
  %r924 = alloca i1
  %r936 = alloca i64
  %r952 = alloca i64
  %r956 = alloca ptr
  %r962 = alloca i64
  %r963 = alloca i1
  %r979 = alloca i64
  %r992 = alloca i64
  %r994 = alloca ptr
  %r996 = alloca ptr
  %r997 = alloca i1
  %r1023 = alloca ptr
  %r1026 = alloca i1
  %r1042 = alloca i64
  %r1047 = alloca ptr
  %r1080 = alloca i1
  %r1096 = alloca i64
  %r1103 = alloca i1
  %r1119 = alloca i64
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
  %r157 = load ptr, ptr %r35
  %r158 = call i8 @bs_str_eq(ptr %r157, ptr @.str_16)
  %r159 = icmp ne i8 %r158, 0
  store i1 %r159, ptr %r156
  br i1 %r159, label %sc_rhs_52, label %sc_end_53
sc_rhs_52:
  %r160 = load i64, ptr %r11
  %r161 = add i64 %r160, 2
  %r162 = load i64, ptr %r7
  %r163 = icmp slt i64 %r161, %r162
  store i1 %r163, ptr %r156
  br label %sc_end_53
sc_end_53:
  %r164 = load i1, ptr %r156
  store i1 %r164, ptr %r155
  br i1 %r164, label %sc_rhs_54, label %sc_end_55
sc_rhs_54:
  %r165 = load ptr, ptr %r1
  %r166 = load i64, ptr %r11
  %r167 = add i64 %r166, 2
  %r168 = getelementptr inbounds i8, ptr %r165, i64 24
  %r169 = load ptr, ptr %r168
  %r170 = getelementptr inbounds i64, ptr %r169, i64 %r167
  %r171 = load i64, ptr %r170
  %r172 = inttoptr i64 %r171 to ptr
  %r173 = getelementptr inbounds i8, ptr %r172, i64 24
  %r174 = load ptr, ptr %r173
  %r175 = call i8 @bs_str_eq(ptr %r174, ptr @.str_16)
  %r176 = icmp ne i8 %r175, 0
  store i1 %r176, ptr %r155
  br label %sc_end_55
sc_end_55:
  %r177 = load i1, ptr %r155
  store i64 0, ptr %r178
  br i1 %r177, label %if_t_56, label %if_e_57
if_t_56:
  %r179 = load ptr, ptr %r1
  %r180 = load i64, ptr %r11
  %r181 = add i64 %r180, 1
  %r182 = getelementptr inbounds i8, ptr %r179, i64 24
  %r183 = load ptr, ptr %r182
  %r184 = getelementptr inbounds i64, ptr %r183, i64 %r181
  %r185 = load i64, ptr %r184
  %r186 = inttoptr i64 %r185 to ptr
  %r187 = getelementptr inbounds i8, ptr %r186, i64 24
  %r188 = load ptr, ptr %r187
  store ptr %r188, ptr %r189
  call void @bs_inc_rc(ptr %r188)
  %r190 = load ptr, ptr %r1
  %r191 = load i64, ptr %r11
  %r192 = add i64 %r191, 3
  %r193 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r190, i64 %r192)
  store ptr %r193, ptr %r194
  %r195 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r196 = call ptr @bs_alloc(i32 7, i32 27, i64 24)
  %r197 = getelementptr inbounds i8, ptr %r196, i64 16
  store i64 27, ptr %r197
  %r198 = load ptr, ptr %r189
  call void @bs_inc_rc(ptr %r198)
  %r199 = ptrtoint ptr %r198 to i64
  %r200 = getelementptr inbounds i8, ptr %r196, i64 24
  store i64 %r199, ptr %r200
  %r201 = load ptr, ptr %r194
  %r202 = getelementptr inbounds i8, ptr %r201, i64 16
  %r203 = load ptr, ptr %r202
  call void @bs_inc_rc(ptr %r203)
  %r204 = ptrtoint ptr %r203 to i64
  %r205 = getelementptr inbounds i8, ptr %r196, i64 32
  store i64 %r204, ptr %r205
  call void @bs_inc_rc(ptr %r196)
  %r206 = getelementptr inbounds i8, ptr %r195, i64 16
  store ptr %r196, ptr %r206
  %r207 = load ptr, ptr %r194
  %r208 = getelementptr inbounds i8, ptr %r207, i64 24
  %r209 = load i64, ptr %r208
  %r210 = getelementptr inbounds i8, ptr %r195, i64 24
  store i64 %r209, ptr %r210
  %r211 = load ptr, ptr %r194
  %r212 = icmp ne ptr %r211, %r195
  br i1 %r212, label %arc_d_59, label %arc_s_60
arc_d_59:
  call void @bs_dec_rc(ptr %r211)
  br label %arc_s_60
arc_s_60:
  %r213 = load ptr, ptr %r189
  %r214 = icmp ne ptr %r213, %r195
  br i1 %r214, label %arc_d_61, label %arc_s_62
arc_d_61:
  call void @bs_dec_rc(ptr %r213)
  br label %arc_s_62
arc_s_62:
  %r215 = load ptr, ptr %r35
  %r216 = icmp ne ptr %r215, %r195
  br i1 %r216, label %arc_d_63, label %arc_s_64
arc_d_63:
  call void @bs_dec_rc(ptr %r215)
  br label %arc_s_64
arc_s_64:
  %r217 = load ptr, ptr %r31
  %r218 = icmp ne ptr %r217, %r195
  br i1 %r218, label %arc_d_65, label %arc_s_66
arc_d_65:
  call void @bs_dec_rc(ptr %r217)
  br label %arc_s_66
arc_s_66:
  ret ptr %r195
if_e_57:
  br label %if_x_58
if_x_58:
  %r219 = load i64, ptr %r178
  %r220 = inttoptr i64 %r219 to ptr
  %r221 = load ptr, ptr %r35
  %r222 = call i8 @bs_str_eq(ptr %r221, ptr @.str_9)
  %r223 = icmp ne i8 %r222, 0
  store i64 0, ptr %r224
  br i1 %r223, label %if_t_67, label %if_e_68
if_t_67:
  %r225 = load ptr, ptr %r1
  %r226 = load i64, ptr %r11
  %r227 = add i64 %r226, 1
  %r228 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r225, i64 %r227)
  store i64 %r228, ptr %r11
  %r230 = load i64, ptr %r11
  %r231 = load i64, ptr %r7
  %r232 = icmp slt i64 %r230, %r231
  store i1 %r232, ptr %r229
  br i1 %r232, label %sc_rhs_70, label %sc_end_71
sc_rhs_70:
  %r233 = load ptr, ptr %r1
  %r234 = load i64, ptr %r11
  %r235 = getelementptr inbounds i8, ptr %r233, i64 24
  %r236 = load ptr, ptr %r235
  %r237 = getelementptr inbounds i64, ptr %r236, i64 %r234
  %r238 = load i64, ptr %r237
  %r239 = inttoptr i64 %r238 to ptr
  %r240 = getelementptr inbounds i8, ptr %r239, i64 24
  %r241 = load ptr, ptr %r240
  %r242 = call i8 @bs_str_eq(ptr %r241, ptr @.str_10)
  %r243 = icmp ne i8 %r242, 0
  store i1 %r243, ptr %r229
  br label %sc_end_71
sc_end_71:
  %r244 = load i1, ptr %r229
  store i64 0, ptr %r245
  br i1 %r244, label %if_t_72, label %if_e_73
if_t_72:
  %r246 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r247 = call ptr @bs_alloc(i32 7, i32 14, i64 16)
  %r248 = getelementptr inbounds i8, ptr %r247, i64 16
  store i64 14, ptr %r248
  call void @bs_inc_rc(ptr %r247)
  %r249 = getelementptr inbounds i8, ptr %r246, i64 16
  store ptr %r247, ptr %r249
  %r250 = load i64, ptr %r11
  %r251 = add i64 %r250, 1
  %r252 = getelementptr inbounds i8, ptr %r246, i64 24
  store i64 %r251, ptr %r252
  %r253 = load ptr, ptr %r35
  %r254 = icmp ne ptr %r253, %r246
  br i1 %r254, label %arc_d_75, label %arc_s_76
arc_d_75:
  call void @bs_dec_rc(ptr %r253)
  br label %arc_s_76
arc_s_76:
  %r255 = load ptr, ptr %r31
  %r256 = icmp ne ptr %r255, %r246
  br i1 %r256, label %arc_d_77, label %arc_s_78
arc_d_77:
  call void @bs_dec_rc(ptr %r255)
  br label %arc_s_78
arc_s_78:
  ret ptr %r246
if_e_73:
  br label %if_x_74
if_x_74:
  %r257 = load i64, ptr %r245
  %r258 = inttoptr i64 %r257 to ptr
  %r259 = load ptr, ptr %r1
  %r260 = load i64, ptr %r11
  %r261 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r259, i64 %r260)
  store ptr %r261, ptr %r262
  %r263 = load ptr, ptr %r1
  %r264 = load ptr, ptr %r262
  %r265 = getelementptr inbounds i8, ptr %r264, i64 24
  %r266 = load i64, ptr %r265
  %r267 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r263, i64 %r266)
  store i64 %r267, ptr %r268
  %r270 = load i64, ptr %r268
  %r271 = load i64, ptr %r7
  %r272 = icmp slt i64 %r270, %r271
  store i1 %r272, ptr %r269
  br i1 %r272, label %sc_rhs_79, label %sc_end_80
sc_rhs_79:
  %r273 = load ptr, ptr %r1
  %r274 = load i64, ptr %r268
  %r275 = getelementptr inbounds i8, ptr %r273, i64 24
  %r276 = load ptr, ptr %r275
  %r277 = getelementptr inbounds i64, ptr %r276, i64 %r274
  %r278 = load i64, ptr %r277
  %r279 = inttoptr i64 %r278 to ptr
  %r280 = getelementptr inbounds i8, ptr %r279, i64 24
  %r281 = load ptr, ptr %r280
  %r282 = call i8 @bs_str_eq(ptr %r281, ptr @.str_10)
  %r283 = icmp ne i8 %r282, 0
  store i1 %r283, ptr %r269
  br label %sc_end_80
sc_end_80:
  %r284 = load i1, ptr %r269
  store i64 0, ptr %r285
  br i1 %r284, label %if_t_81, label %if_e_82
if_t_81:
  %r286 = load i64, ptr %r268
  %r287 = add i64 %r286, 1
  store i64 %r287, ptr %r268
  store i64 0, ptr %r285
  br label %if_x_83
if_e_82:
  br label %if_x_83
if_x_83:
  %r288 = load i64, ptr %r285
  %r289 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r290 = load ptr, ptr %r262
  %r291 = getelementptr inbounds i8, ptr %r290, i64 16
  %r292 = load ptr, ptr %r291
  call void @bs_inc_rc(ptr %r292)
  %r293 = getelementptr inbounds i8, ptr %r289, i64 16
  store ptr %r292, ptr %r293
  %r294 = load i64, ptr %r268
  %r295 = getelementptr inbounds i8, ptr %r289, i64 24
  store i64 %r294, ptr %r295
  %r296 = load ptr, ptr %r262
  %r297 = icmp ne ptr %r296, %r289
  br i1 %r297, label %arc_d_84, label %arc_s_85
arc_d_84:
  call void @bs_dec_rc(ptr %r296)
  br label %arc_s_85
arc_s_85:
  %r298 = load ptr, ptr %r35
  %r299 = icmp ne ptr %r298, %r289
  br i1 %r299, label %arc_d_86, label %arc_s_87
arc_d_86:
  call void @bs_dec_rc(ptr %r298)
  br label %arc_s_87
arc_s_87:
  %r300 = load ptr, ptr %r31
  %r301 = icmp ne ptr %r300, %r289
  br i1 %r301, label %arc_d_88, label %arc_s_89
arc_d_88:
  call void @bs_dec_rc(ptr %r300)
  br label %arc_s_89
arc_s_89:
  ret ptr %r289
if_e_68:
  br label %if_x_69
if_x_69:
  %r302 = load i64, ptr %r224
  %r303 = inttoptr i64 %r302 to ptr
  %r304 = load ptr, ptr %r35
  %r305 = call i8 @bs_str_eq(ptr %r304, ptr @.str_17)
  %r306 = icmp ne i8 %r305, 0
  store i64 0, ptr %r307
  br i1 %r306, label %if_t_90, label %if_e_91
if_t_90:
  %r308 = load ptr, ptr %r1
  %r309 = load i64, ptr %r11
  %r310 = add i64 %r309, 1
  %r311 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r308, i64 %r310)
  store i64 %r311, ptr %r11
  %r312 = call ptr @bs_list_alloc(i64 0)
  store ptr %r312, ptr %r313
  br label %w_c_93
w_c_93:
  %r315 = load i64, ptr %r11
  %r316 = load i64, ptr %r7
  %r317 = icmp slt i64 %r315, %r316
  store i1 %r317, ptr %r314
  br i1 %r317, label %sc_rhs_96, label %sc_end_97
sc_rhs_96:
  %r318 = load ptr, ptr %r1
  %r319 = load i64, ptr %r11
  %r320 = getelementptr inbounds i8, ptr %r318, i64 24
  %r321 = load ptr, ptr %r320
  %r322 = getelementptr inbounds i64, ptr %r321, i64 %r319
  %r323 = load i64, ptr %r322
  %r324 = inttoptr i64 %r323 to ptr
  %r325 = getelementptr inbounds i8, ptr %r324, i64 24
  %r326 = load ptr, ptr %r325
  %r327 = call i8 @bs_str_eq(ptr %r326, ptr @.str_18)
  %r328 = icmp ne i8 %r327, 0
  %r329 = xor i1 %r328, true
  store i1 %r329, ptr %r314
  br label %sc_end_97
sc_end_97:
  %r330 = load i1, ptr %r314
  br i1 %r330, label %w_b_94, label %w_e_95
w_b_94:
  %r331 = load ptr, ptr %r1
  %r332 = load i64, ptr %r11
  %r333 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r331, i64 %r332)
  store ptr %r333, ptr %r334
  %r335 = load ptr, ptr %r313
  %r336 = load ptr, ptr %r334
  %r337 = getelementptr inbounds i8, ptr %r336, i64 16
  %r338 = load ptr, ptr %r337
  call void @bs_inc_rc(ptr %r338)
  %r339 = ptrtoint ptr %r338 to i64
  %r340 = call ptr @bs_list_push(ptr %r335, i64 %r339)
  store ptr %r340, ptr %r313
  %r341 = load ptr, ptr %r1
  %r342 = load ptr, ptr %r334
  %r343 = getelementptr inbounds i8, ptr %r342, i64 24
  %r344 = load i64, ptr %r343
  %r345 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r341, i64 %r344)
  store i64 %r345, ptr %r11
  %r347 = load i64, ptr %r11
  %r348 = load i64, ptr %r7
  %r349 = icmp slt i64 %r347, %r348
  store i1 %r349, ptr %r346
  br i1 %r349, label %sc_rhs_98, label %sc_end_99
sc_rhs_98:
  %r350 = load ptr, ptr %r1
  %r351 = load i64, ptr %r11
  %r352 = getelementptr inbounds i8, ptr %r350, i64 24
  %r353 = load ptr, ptr %r352
  %r354 = getelementptr inbounds i64, ptr %r353, i64 %r351
  %r355 = load i64, ptr %r354
  %r356 = inttoptr i64 %r355 to ptr
  %r357 = getelementptr inbounds i8, ptr %r356, i64 24
  %r358 = load ptr, ptr %r357
  %r359 = call i8 @bs_str_eq(ptr %r358, ptr @.str_19)
  %r360 = icmp ne i8 %r359, 0
  store i1 %r360, ptr %r346
  br label %sc_end_99
sc_end_99:
  %r361 = load i1, ptr %r346
  store i64 0, ptr %r362
  br i1 %r361, label %if_t_100, label %if_e_101
if_t_100:
  %r363 = load ptr, ptr %r1
  %r364 = load i64, ptr %r11
  %r365 = add i64 %r364, 1
  %r366 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r363, i64 %r365)
  store i64 %r366, ptr %r11
  store i64 0, ptr %r362
  br label %if_x_102
if_e_101:
  br label %w_e_95
if_x_102:
  %r367 = load i64, ptr %r362
  %r368 = load ptr, ptr %r334
  call void @bs_dec_rc(ptr %r368)
  br label %w_c_93
w_e_95:
  %r370 = load i64, ptr %r11
  %r371 = load i64, ptr %r7
  %r372 = icmp slt i64 %r370, %r371
  store i1 %r372, ptr %r369
  br i1 %r372, label %sc_rhs_103, label %sc_end_104
sc_rhs_103:
  %r373 = load ptr, ptr %r1
  %r374 = load i64, ptr %r11
  %r375 = getelementptr inbounds i8, ptr %r373, i64 24
  %r376 = load ptr, ptr %r375
  %r377 = getelementptr inbounds i64, ptr %r376, i64 %r374
  %r378 = load i64, ptr %r377
  %r379 = inttoptr i64 %r378 to ptr
  %r380 = getelementptr inbounds i8, ptr %r379, i64 24
  %r381 = load ptr, ptr %r380
  %r382 = call i8 @bs_str_eq(ptr %r381, ptr @.str_18)
  %r383 = icmp ne i8 %r382, 0
  store i1 %r383, ptr %r369
  br label %sc_end_104
sc_end_104:
  %r384 = load i1, ptr %r369
  store i64 0, ptr %r385
  br i1 %r384, label %if_t_105, label %if_e_106
if_t_105:
  %r386 = load i64, ptr %r11
  %r387 = add i64 %r386, 1
  store i64 %r387, ptr %r11
  store i64 0, ptr %r385
  br label %if_x_107
if_e_106:
  br label %if_x_107
if_x_107:
  %r388 = load i64, ptr %r385
  %r389 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r390 = call ptr @bs_alloc(i32 7, i32 21, i64 16)
  %r391 = getelementptr inbounds i8, ptr %r390, i64 16
  store i64 21, ptr %r391
  %r392 = load ptr, ptr %r313
  call void @bs_inc_rc(ptr %r392)
  %r393 = ptrtoint ptr %r392 to i64
  %r394 = getelementptr inbounds i8, ptr %r390, i64 24
  store i64 %r393, ptr %r394
  call void @bs_inc_rc(ptr %r390)
  %r395 = getelementptr inbounds i8, ptr %r389, i64 16
  store ptr %r390, ptr %r395
  %r396 = load i64, ptr %r11
  %r397 = getelementptr inbounds i8, ptr %r389, i64 24
  store i64 %r396, ptr %r397
  %r398 = load ptr, ptr %r313
  %r399 = icmp ne ptr %r398, %r389
  br i1 %r399, label %arc_d_108, label %arc_s_109
arc_d_108:
  call void @bs_dec_rc(ptr %r398)
  br label %arc_s_109
arc_s_109:
  %r400 = load ptr, ptr %r35
  %r401 = icmp ne ptr %r400, %r389
  br i1 %r401, label %arc_d_110, label %arc_s_111
arc_d_110:
  call void @bs_dec_rc(ptr %r400)
  br label %arc_s_111
arc_s_111:
  %r402 = load ptr, ptr %r31
  %r403 = icmp ne ptr %r402, %r389
  br i1 %r403, label %arc_d_112, label %arc_s_113
arc_d_112:
  call void @bs_dec_rc(ptr %r402)
  br label %arc_s_113
arc_s_113:
  ret ptr %r389
if_e_91:
  br label %if_x_92
if_x_92:
  %r404 = load i64, ptr %r307
  %r405 = inttoptr i64 %r404 to ptr
  %r406 = load ptr, ptr %r35
  %r407 = call i8 @bs_str_eq(ptr %r406, ptr @.str_20)
  %r408 = icmp ne i8 %r407, 0
  store i64 0, ptr %r409
  br i1 %r408, label %if_t_114, label %if_e_115
if_t_114:
  %r410 = load ptr, ptr %r1
  %r411 = load i64, ptr %r11
  %r412 = add i64 %r411, 1
  %r413 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r410, i64 %r412)
  store ptr %r413, ptr %r414
  %r415 = load ptr, ptr %r1
  %r416 = load ptr, ptr %r414
  %r417 = getelementptr inbounds i8, ptr %r416, i64 24
  %r418 = load i64, ptr %r417
  %r419 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r415, i64 %r418)
  store ptr %r419, ptr %r420
  %r421 = load ptr, ptr %r1
  %r422 = load ptr, ptr %r420
  %r423 = getelementptr inbounds i8, ptr %r422, i64 24
  %r424 = load i64, ptr %r423
  %r425 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r421, i64 %r424)
  store i64 %r425, ptr %r426
  %r427 = call ptr @bs_list_alloc(i64 0)
  store ptr %r427, ptr %r428
  %r430 = load i64, ptr %r426
  %r431 = load i64, ptr %r7
  %r432 = icmp slt i64 %r430, %r431
  store i1 %r432, ptr %r429
  br i1 %r432, label %sc_rhs_117, label %sc_end_118
sc_rhs_117:
  %r433 = load ptr, ptr %r1
  %r434 = load i64, ptr %r426
  %r435 = getelementptr inbounds i8, ptr %r433, i64 24
  %r436 = load ptr, ptr %r435
  %r437 = getelementptr inbounds i64, ptr %r436, i64 %r434
  %r438 = load i64, ptr %r437
  %r439 = inttoptr i64 %r438 to ptr
  %r440 = getelementptr inbounds i8, ptr %r439, i64 24
  %r441 = load ptr, ptr %r440
  %r442 = call i8 @bs_str_eq(ptr %r441, ptr @.str_21)
  %r443 = icmp ne i8 %r442, 0
  store i1 %r443, ptr %r429
  br label %sc_end_118
sc_end_118:
  %r444 = load i1, ptr %r429
  store i64 0, ptr %r445
  br i1 %r444, label %if_t_119, label %if_e_120
if_t_119:
  %r446 = load ptr, ptr %r1
  %r447 = load i64, ptr %r426
  %r448 = add i64 %r447, 1
  %r449 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r446, i64 %r448)
  store i64 %r449, ptr %r426
  %r451 = load i64, ptr %r426
  %r452 = load i64, ptr %r7
  %r453 = icmp slt i64 %r451, %r452
  store i1 %r453, ptr %r450
  br i1 %r453, label %sc_rhs_122, label %sc_end_123
sc_rhs_122:
  %r454 = load ptr, ptr %r1
  %r455 = load i64, ptr %r426
  %r456 = getelementptr inbounds i8, ptr %r454, i64 24
  %r457 = load ptr, ptr %r456
  %r458 = getelementptr inbounds i64, ptr %r457, i64 %r455
  %r459 = load i64, ptr %r458
  %r460 = inttoptr i64 %r459 to ptr
  %r461 = getelementptr inbounds i8, ptr %r460, i64 24
  %r462 = load ptr, ptr %r461
  %r463 = call i8 @bs_str_eq(ptr %r462, ptr @.str_20)
  %r464 = icmp ne i8 %r463, 0
  store i1 %r464, ptr %r450
  br label %sc_end_123
sc_end_123:
  %r465 = load i1, ptr %r450
  store i64 0, ptr %r466
  br i1 %r465, label %if_t_124, label %if_e_125
if_t_124:
  %r467 = load ptr, ptr %r1
  %r468 = load i64, ptr %r426
  %r469 = call ptr @bs_fn_core_full_parser_bs_parse_primary(ptr %r467, i64 %r468)
  store ptr %r469, ptr %r470
  %r471 = load ptr, ptr %r428
  %r472 = call ptr @bs_alloc(i32 7, i32 37, i64 16)
  %r473 = getelementptr inbounds i8, ptr %r472, i64 16
  store i64 37, ptr %r473
  %r474 = load ptr, ptr %r470
  %r475 = getelementptr inbounds i8, ptr %r474, i64 16
  %r476 = load ptr, ptr %r475
  call void @bs_inc_rc(ptr %r476)
  %r477 = ptrtoint ptr %r476 to i64
  %r478 = getelementptr inbounds i8, ptr %r472, i64 24
  store i64 %r477, ptr %r478
  call void @bs_inc_rc(ptr %r472)
  %r479 = ptrtoint ptr %r472 to i64
  %r480 = call ptr @bs_list_push(ptr %r471, i64 %r479)
  store ptr %r480, ptr %r428
  %r481 = load ptr, ptr %r470
  %r482 = getelementptr inbounds i8, ptr %r481, i64 24
  %r483 = load i64, ptr %r482
  store i64 %r483, ptr %r426
  %r484 = load ptr, ptr %r470
  call void @bs_dec_rc(ptr %r484)
  store i64 0, ptr %r466
  br label %if_x_126
if_e_125:
  %r485 = load ptr, ptr %r1
  %r486 = load i64, ptr %r426
  %r487 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r485, i64 %r486)
  store ptr %r487, ptr %r488
  %r489 = load ptr, ptr %r488
  %r490 = getelementptr inbounds i8, ptr %r489, i64 16
  %r491 = load ptr, ptr %r490
  call void @bs_inc_rc(ptr %r491)
  store ptr %r491, ptr %r428
  %r492 = load ptr, ptr %r488
  %r493 = getelementptr inbounds i8, ptr %r492, i64 24
  %r494 = load i64, ptr %r493
  store i64 %r494, ptr %r426
  %r495 = load ptr, ptr %r488
  call void @bs_dec_rc(ptr %r495)
  store i64 0, ptr %r466
  br label %if_x_126
if_x_126:
  %r496 = load i64, ptr %r466
  store i64 %r496, ptr %r445
  br label %if_x_121
if_e_120:
  br label %if_x_121
if_x_121:
  %r497 = load i64, ptr %r445
  %r498 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r499 = call ptr @bs_alloc(i32 7, i32 28, i64 32)
  %r500 = getelementptr inbounds i8, ptr %r499, i64 16
  store i64 28, ptr %r500
  %r501 = load ptr, ptr %r414
  %r502 = getelementptr inbounds i8, ptr %r501, i64 16
  %r503 = load ptr, ptr %r502
  call void @bs_inc_rc(ptr %r503)
  %r504 = ptrtoint ptr %r503 to i64
  %r505 = getelementptr inbounds i8, ptr %r499, i64 24
  store i64 %r504, ptr %r505
  %r506 = load ptr, ptr %r420
  %r507 = getelementptr inbounds i8, ptr %r506, i64 16
  %r508 = load ptr, ptr %r507
  call void @bs_inc_rc(ptr %r508)
  %r509 = ptrtoint ptr %r508 to i64
  %r510 = getelementptr inbounds i8, ptr %r499, i64 32
  store i64 %r509, ptr %r510
  %r511 = load ptr, ptr %r428
  call void @bs_inc_rc(ptr %r511)
  %r512 = ptrtoint ptr %r511 to i64
  %r513 = getelementptr inbounds i8, ptr %r499, i64 40
  store i64 %r512, ptr %r513
  call void @bs_inc_rc(ptr %r499)
  %r514 = getelementptr inbounds i8, ptr %r498, i64 16
  store ptr %r499, ptr %r514
  %r515 = load i64, ptr %r426
  %r516 = getelementptr inbounds i8, ptr %r498, i64 24
  store i64 %r515, ptr %r516
  %r517 = load ptr, ptr %r428
  %r518 = icmp ne ptr %r517, %r498
  br i1 %r518, label %arc_d_127, label %arc_s_128
arc_d_127:
  call void @bs_dec_rc(ptr %r517)
  br label %arc_s_128
arc_s_128:
  %r519 = load ptr, ptr %r420
  %r520 = icmp ne ptr %r519, %r498
  br i1 %r520, label %arc_d_129, label %arc_s_130
arc_d_129:
  call void @bs_dec_rc(ptr %r519)
  br label %arc_s_130
arc_s_130:
  %r521 = load ptr, ptr %r414
  %r522 = icmp ne ptr %r521, %r498
  br i1 %r522, label %arc_d_131, label %arc_s_132
arc_d_131:
  call void @bs_dec_rc(ptr %r521)
  br label %arc_s_132
arc_s_132:
  %r523 = load ptr, ptr %r35
  %r524 = icmp ne ptr %r523, %r498
  br i1 %r524, label %arc_d_133, label %arc_s_134
arc_d_133:
  call void @bs_dec_rc(ptr %r523)
  br label %arc_s_134
arc_s_134:
  %r525 = load ptr, ptr %r31
  %r526 = icmp ne ptr %r525, %r498
  br i1 %r526, label %arc_d_135, label %arc_s_136
arc_d_135:
  call void @bs_dec_rc(ptr %r525)
  br label %arc_s_136
arc_s_136:
  ret ptr %r498
if_e_115:
  br label %if_x_116
if_x_116:
  %r527 = load i64, ptr %r409
  %r528 = inttoptr i64 %r527 to ptr
  %r529 = load ptr, ptr %r35
  %r530 = call i8 @bs_str_eq(ptr %r529, ptr @.str_22)
  %r531 = icmp ne i8 %r530, 0
  store i64 0, ptr %r532
  br i1 %r531, label %if_t_137, label %if_e_138
if_t_137:
  %r533 = load ptr, ptr %r1
  %r534 = load i64, ptr %r11
  %r535 = add i64 %r534, 1
  %r536 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r533, i64 %r535)
  store ptr %r536, ptr %r537
  %r538 = load ptr, ptr %r1
  %r539 = load ptr, ptr %r537
  %r540 = getelementptr inbounds i8, ptr %r539, i64 24
  %r541 = load i64, ptr %r540
  %r542 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r538, i64 %r541)
  store i64 %r542, ptr %r543
  %r545 = load i64, ptr %r543
  %r546 = load i64, ptr %r7
  %r547 = icmp slt i64 %r545, %r546
  store i1 %r547, ptr %r544
  br i1 %r547, label %sc_rhs_140, label %sc_end_141
sc_rhs_140:
  %r548 = load ptr, ptr %r1
  %r549 = load i64, ptr %r543
  %r550 = getelementptr inbounds i8, ptr %r548, i64 24
  %r551 = load ptr, ptr %r550
  %r552 = getelementptr inbounds i64, ptr %r551, i64 %r549
  %r553 = load i64, ptr %r552
  %r554 = inttoptr i64 %r553 to ptr
  %r555 = getelementptr inbounds i8, ptr %r554, i64 24
  %r556 = load ptr, ptr %r555
  %r557 = call i8 @bs_str_eq(ptr %r556, ptr @.str_23)
  %r558 = icmp ne i8 %r557, 0
  store i1 %r558, ptr %r544
  br label %sc_end_141
sc_end_141:
  %r559 = load i1, ptr %r544
  store i64 0, ptr %r560
  br i1 %r559, label %if_t_142, label %if_e_143
if_t_142:
  %r561 = load i64, ptr %r543
  %r562 = add i64 %r561, 1
  store i64 %r562, ptr %r543
  store i64 0, ptr %r560
  br label %if_x_144
if_e_143:
  br label %if_x_144
if_x_144:
  %r563 = load i64, ptr %r560
  %r564 = call ptr @bs_list_alloc(i64 0)
  store ptr %r564, ptr %r565
  %r566 = call ptr @bs_list_alloc(i64 0)
  store ptr %r566, ptr %r567
  br label %w_c_145
w_c_145:
  %r568 = load i64, ptr %r543
  %r569 = load i64, ptr %r7
  %r570 = icmp slt i64 %r568, %r569
  br i1 %r570, label %w_b_146, label %w_e_147
w_b_146:
  %r571 = load ptr, ptr %r1
  %r572 = load i64, ptr %r543
  %r573 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r571, i64 %r572)
  store i64 %r573, ptr %r543
  %r575 = load i64, ptr %r543
  %r576 = load i64, ptr %r7
  %r577 = icmp sge i64 %r575, %r576
  store i1 %r577, ptr %r574
  br i1 %r577, label %sc_end_149, label %sc_rhs_148
sc_rhs_148:
  %r578 = load ptr, ptr %r1
  %r579 = load i64, ptr %r543
  %r580 = getelementptr inbounds i8, ptr %r578, i64 24
  %r581 = load ptr, ptr %r580
  %r582 = getelementptr inbounds i64, ptr %r581, i64 %r579
  %r583 = load i64, ptr %r582
  %r584 = inttoptr i64 %r583 to ptr
  %r585 = getelementptr inbounds i8, ptr %r584, i64 24
  %r586 = load ptr, ptr %r585
  %r587 = call i8 @bs_str_eq(ptr %r586, ptr @.str_24)
  %r588 = icmp ne i8 %r587, 0
  store i1 %r588, ptr %r574
  br label %sc_end_149
sc_end_149:
  %r589 = load i1, ptr %r574
  store i64 0, ptr %r590
  br i1 %r589, label %if_t_150, label %if_e_151
if_t_150:
  br label %w_e_147
if_e_151:
  br label %if_x_152
if_x_152:
  %r591 = load i64, ptr %r590
  %r592 = call ptr @bs_list_alloc(i64 0)
  store ptr %r592, ptr %r593
  br label %w_c_153
w_c_153:
  %r596 = load i64, ptr %r543
  %r597 = load i64, ptr %r7
  %r598 = icmp slt i64 %r596, %r597
  store i1 %r598, ptr %r595
  br i1 %r598, label %sc_rhs_156, label %sc_end_157
sc_rhs_156:
  %r599 = load ptr, ptr %r1
  %r600 = load i64, ptr %r543
  %r601 = getelementptr inbounds i8, ptr %r599, i64 24
  %r602 = load ptr, ptr %r601
  %r603 = getelementptr inbounds i64, ptr %r602, i64 %r600
  %r604 = load i64, ptr %r603
  %r605 = inttoptr i64 %r604 to ptr
  %r606 = getelementptr inbounds i8, ptr %r605, i64 24
  %r607 = load ptr, ptr %r606
  %r608 = call i8 @bs_str_eq(ptr %r607, ptr @.str_25)
  %r609 = icmp ne i8 %r608, 0
  %r610 = xor i1 %r609, true
  store i1 %r610, ptr %r595
  br label %sc_end_157
sc_end_157:
  %r611 = load i1, ptr %r595
  store i1 %r611, ptr %r594
  br i1 %r611, label %sc_rhs_158, label %sc_end_159
sc_rhs_158:
  %r612 = load ptr, ptr %r1
  %r613 = load i64, ptr %r543
  %r614 = getelementptr inbounds i8, ptr %r612, i64 24
  %r615 = load ptr, ptr %r614
  %r616 = getelementptr inbounds i64, ptr %r615, i64 %r613
  %r617 = load i64, ptr %r616
  %r618 = inttoptr i64 %r617 to ptr
  %r619 = getelementptr inbounds i8, ptr %r618, i64 24
  %r620 = load ptr, ptr %r619
  %r621 = call i8 @bs_str_eq(ptr %r620, ptr @.str_24)
  %r622 = icmp ne i8 %r621, 0
  %r623 = xor i1 %r622, true
  store i1 %r623, ptr %r594
  br label %sc_end_159
sc_end_159:
  %r624 = load i1, ptr %r594
  br i1 %r624, label %w_b_154, label %w_e_155
w_b_154:
  %r625 = load ptr, ptr %r593
  %r626 = load ptr, ptr %r1
  %r627 = load i64, ptr %r543
  %r628 = getelementptr inbounds i8, ptr %r626, i64 24
  %r629 = load ptr, ptr %r628
  %r630 = getelementptr inbounds i64, ptr %r629, i64 %r627
  %r631 = load i64, ptr %r630
  %r632 = inttoptr i64 %r631 to ptr
  %r633 = getelementptr inbounds i8, ptr %r632, i64 24
  %r634 = load ptr, ptr %r633
  call void @bs_inc_rc(ptr %r634)
  %r635 = ptrtoint ptr %r634 to i64
  %r636 = call ptr @bs_list_push(ptr %r625, i64 %r635)
  store ptr %r636, ptr %r593
  %r637 = load i64, ptr %r543
  %r638 = add i64 %r637, 1
  store i64 %r638, ptr %r543
  br label %w_c_153
w_e_155:
  %r640 = load i64, ptr %r543
  %r641 = load i64, ptr %r7
  %r642 = icmp slt i64 %r640, %r641
  store i1 %r642, ptr %r639
  br i1 %r642, label %sc_rhs_160, label %sc_end_161
sc_rhs_160:
  %r643 = load ptr, ptr %r1
  %r644 = load i64, ptr %r543
  %r645 = getelementptr inbounds i8, ptr %r643, i64 24
  %r646 = load ptr, ptr %r645
  %r647 = getelementptr inbounds i64, ptr %r646, i64 %r644
  %r648 = load i64, ptr %r647
  %r649 = inttoptr i64 %r648 to ptr
  %r650 = getelementptr inbounds i8, ptr %r649, i64 24
  %r651 = load ptr, ptr %r650
  %r652 = call i8 @bs_str_eq(ptr %r651, ptr @.str_25)
  %r653 = icmp ne i8 %r652, 0
  store i1 %r653, ptr %r639
  br label %sc_end_161
sc_end_161:
  %r654 = load i1, ptr %r639
  store i64 0, ptr %r655
  br i1 %r654, label %if_t_162, label %if_e_163
if_t_162:
  %r656 = load i64, ptr %r543
  %r657 = add i64 %r656, 1
  store i64 %r657, ptr %r543
  store i64 0, ptr %r655
  br label %if_x_164
if_e_163:
  br label %if_x_164
if_x_164:
  %r658 = load i64, ptr %r655
  %r659 = load ptr, ptr %r1
  %r660 = load i64, ptr %r543
  %r661 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r659, i64 %r660)
  store i64 %r661, ptr %r543
  %r663 = load i64, ptr %r543
  %r664 = load i64, ptr %r7
  %r665 = icmp slt i64 %r663, %r664
  store i1 %r665, ptr %r662
  br i1 %r665, label %sc_rhs_165, label %sc_end_166
sc_rhs_165:
  %r666 = load ptr, ptr %r1
  %r667 = load i64, ptr %r543
  %r668 = getelementptr inbounds i8, ptr %r666, i64 24
  %r669 = load ptr, ptr %r668
  %r670 = getelementptr inbounds i64, ptr %r669, i64 %r667
  %r671 = load i64, ptr %r670
  %r672 = inttoptr i64 %r671 to ptr
  %r673 = getelementptr inbounds i8, ptr %r672, i64 24
  %r674 = load ptr, ptr %r673
  %r675 = call i8 @bs_str_eq(ptr %r674, ptr @.str_23)
  %r676 = icmp ne i8 %r675, 0
  store i1 %r676, ptr %r662
  br label %sc_end_166
sc_end_166:
  %r677 = load i1, ptr %r662
  store i64 0, ptr %r678
  br i1 %r677, label %if_t_167, label %if_e_168
if_t_167:
  %r679 = load ptr, ptr %r1
  %r680 = load i64, ptr %r543
  %r681 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r679, i64 %r680)
  store ptr %r681, ptr %r682
  %r683 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r684 = call ptr @bs_alloc(i32 7, i32 28, i64 32)
  %r685 = getelementptr inbounds i8, ptr %r684, i64 16
  store i64 28, ptr %r685
  %r686 = call ptr @bs_alloc(i32 7, i32 12, i64 16)
  %r687 = getelementptr inbounds i8, ptr %r686, i64 16
  store i64 12, ptr %r687
  %r688 = zext i1 true to i64
  %r689 = getelementptr inbounds i8, ptr %r686, i64 24
  store i64 %r688, ptr %r689
  call void @bs_inc_rc(ptr %r686)
  %r690 = ptrtoint ptr %r686 to i64
  %r691 = getelementptr inbounds i8, ptr %r684, i64 24
  store i64 %r690, ptr %r691
  %r692 = load ptr, ptr %r682
  %r693 = getelementptr inbounds i8, ptr %r692, i64 16
  %r694 = load ptr, ptr %r693
  call void @bs_inc_rc(ptr %r694)
  %r695 = ptrtoint ptr %r694 to i64
  %r696 = getelementptr inbounds i8, ptr %r684, i64 32
  store i64 %r695, ptr %r696
  %r697 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r697)
  %r698 = ptrtoint ptr %r697 to i64
  %r699 = getelementptr inbounds i8, ptr %r684, i64 40
  store i64 %r698, ptr %r699
  call void @bs_inc_rc(ptr %r684)
  %r700 = getelementptr inbounds i8, ptr %r683, i64 16
  store ptr %r684, ptr %r700
  %r701 = load ptr, ptr %r682
  %r702 = getelementptr inbounds i8, ptr %r701, i64 24
  %r703 = load i64, ptr %r702
  %r704 = getelementptr inbounds i8, ptr %r683, i64 24
  store i64 %r703, ptr %r704
  %r705 = load ptr, ptr %r682
  %r706 = icmp ne ptr %r705, %r683
  br i1 %r706, label %arc_d_170, label %arc_s_171
arc_d_170:
  call void @bs_dec_rc(ptr %r705)
  br label %arc_s_171
arc_s_171:
  %r707 = ptrtoint ptr %r683 to i64
  store i64 %r707, ptr %r678
  br label %if_x_169
if_e_168:
  %r709 = load i64, ptr %r543
  %r710 = load i64, ptr %r7
  %r711 = icmp slt i64 %r709, %r710
  store i1 %r711, ptr %r708
  br i1 %r711, label %sc_rhs_172, label %sc_end_173
sc_rhs_172:
  %r714 = load ptr, ptr %r1
  %r715 = load i64, ptr %r543
  %r716 = getelementptr inbounds i8, ptr %r714, i64 24
  %r717 = load ptr, ptr %r716
  %r718 = getelementptr inbounds i64, ptr %r717, i64 %r715
  %r719 = load i64, ptr %r718
  %r720 = inttoptr i64 %r719 to ptr
  %r721 = getelementptr inbounds i8, ptr %r720, i64 24
  %r722 = load ptr, ptr %r721
  %r723 = call i8 @bs_str_eq(ptr %r722, ptr @.str_26)
  %r724 = icmp ne i8 %r723, 0
  store i1 %r724, ptr %r713
  br i1 %r724, label %sc_end_175, label %sc_rhs_174
sc_rhs_174:
  %r725 = load ptr, ptr %r1
  %r726 = load i64, ptr %r543
  %r727 = getelementptr inbounds i8, ptr %r725, i64 24
  %r728 = load ptr, ptr %r727
  %r729 = getelementptr inbounds i64, ptr %r728, i64 %r726
  %r730 = load i64, ptr %r729
  %r731 = inttoptr i64 %r730 to ptr
  %r732 = getelementptr inbounds i8, ptr %r731, i64 24
  %r733 = load ptr, ptr %r732
  %r734 = call i8 @bs_str_eq(ptr %r733, ptr @.str_27)
  %r735 = icmp ne i8 %r734, 0
  store i1 %r735, ptr %r713
  br label %sc_end_175
sc_end_175:
  %r736 = load i1, ptr %r713
  store i1 %r736, ptr %r712
  br i1 %r736, label %sc_end_177, label %sc_rhs_176
sc_rhs_176:
  %r737 = load ptr, ptr %r1
  %r738 = load i64, ptr %r543
  %r739 = getelementptr inbounds i8, ptr %r737, i64 24
  %r740 = load ptr, ptr %r739
  %r741 = getelementptr inbounds i64, ptr %r740, i64 %r738
  %r742 = load i64, ptr %r741
  %r743 = inttoptr i64 %r742 to ptr
  %r744 = getelementptr inbounds i8, ptr %r743, i64 24
  %r745 = load ptr, ptr %r744
  %r746 = call i8 @bs_str_eq(ptr %r745, ptr @.str_28)
  %r747 = icmp ne i8 %r746, 0
  store i1 %r747, ptr %r712
  br label %sc_end_177
sc_end_177:
  %r748 = load i1, ptr %r712
  store i1 %r748, ptr %r708
  br label %sc_end_173
sc_end_173:
  %r749 = load i1, ptr %r708
  store i64 0, ptr %r750
  br i1 %r749, label %if_t_178, label %if_e_179
if_t_178:
  %r751 = load ptr, ptr %r1
  %r752 = load i64, ptr %r543
  %r753 = call ptr @bs_fn_core_full_parser_bs_parse_stmt(ptr %r751, i64 %r752)
  store ptr %r753, ptr %r754
  %r755 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r756 = call ptr @bs_alloc(i32 7, i32 28, i64 32)
  %r757 = getelementptr inbounds i8, ptr %r756, i64 16
  store i64 28, ptr %r757
  %r758 = call ptr @bs_alloc(i32 7, i32 12, i64 16)
  %r759 = getelementptr inbounds i8, ptr %r758, i64 16
  store i64 12, ptr %r759
  %r760 = zext i1 true to i64
  %r761 = getelementptr inbounds i8, ptr %r758, i64 24
  store i64 %r760, ptr %r761
  call void @bs_inc_rc(ptr %r758)
  %r762 = ptrtoint ptr %r758 to i64
  %r763 = getelementptr inbounds i8, ptr %r756, i64 24
  store i64 %r762, ptr %r763
  %r764 = call ptr @bs_list_alloc(i64 1)
  %r765 = getelementptr inbounds i8, ptr %r764, i64 24
  %r766 = load ptr, ptr %r765
  %r767 = load ptr, ptr %r754
  %r768 = getelementptr inbounds i8, ptr %r767, i64 16
  %r769 = load ptr, ptr %r768
  call void @bs_inc_rc(ptr %r769)
  %r770 = ptrtoint ptr %r769 to i64
  %r771 = getelementptr inbounds i64, ptr %r766, i64 0
  store i64 %r770, ptr %r771
  call void @bs_inc_rc(ptr %r764)
  %r772 = ptrtoint ptr %r764 to i64
  %r773 = getelementptr inbounds i8, ptr %r756, i64 32
  store i64 %r772, ptr %r773
  %r774 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r774)
  %r775 = ptrtoint ptr %r774 to i64
  %r776 = getelementptr inbounds i8, ptr %r756, i64 40
  store i64 %r775, ptr %r776
  call void @bs_inc_rc(ptr %r756)
  %r777 = getelementptr inbounds i8, ptr %r755, i64 16
  store ptr %r756, ptr %r777
  %r778 = load ptr, ptr %r754
  %r779 = getelementptr inbounds i8, ptr %r778, i64 24
  %r780 = load i64, ptr %r779
  %r781 = getelementptr inbounds i8, ptr %r755, i64 24
  store i64 %r780, ptr %r781
  %r782 = load ptr, ptr %r754
  %r783 = icmp ne ptr %r782, %r755
  br i1 %r783, label %arc_d_181, label %arc_s_182
arc_d_181:
  call void @bs_dec_rc(ptr %r782)
  br label %arc_s_182
arc_s_182:
  %r784 = ptrtoint ptr %r755 to i64
  store i64 %r784, ptr %r750
  br label %if_x_180
if_e_179:
  %r785 = load ptr, ptr %r1
  %r786 = load i64, ptr %r543
  %r787 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r785, i64 %r786)
  %r788 = ptrtoint ptr %r787 to i64
  store i64 %r788, ptr %r750
  br label %if_x_180
if_x_180:
  %r789 = load i64, ptr %r750
  %r790 = inttoptr i64 %r789 to ptr
  call void @bs_inc_rc(ptr %r790)
  %r791 = ptrtoint ptr %r790 to i64
  store i64 %r791, ptr %r678
  br label %if_x_169
if_x_169:
  %r792 = load i64, ptr %r678
  %r793 = inttoptr i64 %r792 to ptr
  store ptr %r793, ptr %r794
  call void @bs_inc_rc(ptr %r793)
  %r795 = load ptr, ptr %r565
  %r796 = load ptr, ptr %r593
  %r797 = call ptr @bs_list_join(ptr %r796, ptr @.str_3)
  call void @bs_inc_rc(ptr %r797)
  %r798 = ptrtoint ptr %r797 to i64
  %r799 = call ptr @bs_list_push(ptr %r795, i64 %r798)
  store ptr %r799, ptr %r565
  %r800 = load ptr, ptr %r567
  %r801 = load ptr, ptr %r794
  %r802 = getelementptr inbounds i8, ptr %r801, i64 16
  %r803 = load ptr, ptr %r802
  call void @bs_inc_rc(ptr %r803)
  %r804 = ptrtoint ptr %r803 to i64
  %r805 = call ptr @bs_list_push(ptr %r800, i64 %r804)
  store ptr %r805, ptr %r567
  %r806 = load ptr, ptr %r1
  %r807 = load ptr, ptr %r794
  %r808 = getelementptr inbounds i8, ptr %r807, i64 24
  %r809 = load i64, ptr %r808
  %r810 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r806, i64 %r809)
  store i64 %r810, ptr %r543
  %r812 = load i64, ptr %r543
  %r813 = load i64, ptr %r7
  %r814 = icmp slt i64 %r812, %r813
  store i1 %r814, ptr %r811
  br i1 %r814, label %sc_rhs_183, label %sc_end_184
sc_rhs_183:
  %r815 = load ptr, ptr %r1
  %r816 = load i64, ptr %r543
  %r817 = getelementptr inbounds i8, ptr %r815, i64 24
  %r818 = load ptr, ptr %r817
  %r819 = getelementptr inbounds i64, ptr %r818, i64 %r816
  %r820 = load i64, ptr %r819
  %r821 = inttoptr i64 %r820 to ptr
  %r822 = getelementptr inbounds i8, ptr %r821, i64 24
  %r823 = load ptr, ptr %r822
  %r824 = call i8 @bs_str_eq(ptr %r823, ptr @.str_19)
  %r825 = icmp ne i8 %r824, 0
  store i1 %r825, ptr %r811
  br label %sc_end_184
sc_end_184:
  %r826 = load i1, ptr %r811
  store i64 0, ptr %r827
  br i1 %r826, label %if_t_185, label %if_e_186
if_t_185:
  %r828 = load i64, ptr %r543
  %r829 = add i64 %r828, 1
  store i64 %r829, ptr %r543
  store i64 0, ptr %r827
  br label %if_x_187
if_e_186:
  br label %if_x_187
if_x_187:
  %r830 = load i64, ptr %r827
  %r831 = load ptr, ptr %r794
  call void @bs_dec_rc(ptr %r831)
  %r832 = load ptr, ptr %r593
  call void @bs_dec_rc(ptr %r832)
  br label %w_c_145
w_e_147:
  %r834 = load i64, ptr %r543
  %r835 = load i64, ptr %r7
  %r836 = icmp slt i64 %r834, %r835
  store i1 %r836, ptr %r833
  br i1 %r836, label %sc_rhs_188, label %sc_end_189
sc_rhs_188:
  %r837 = load ptr, ptr %r1
  %r838 = load i64, ptr %r543
  %r839 = getelementptr inbounds i8, ptr %r837, i64 24
  %r840 = load ptr, ptr %r839
  %r841 = getelementptr inbounds i64, ptr %r840, i64 %r838
  %r842 = load i64, ptr %r841
  %r843 = inttoptr i64 %r842 to ptr
  %r844 = getelementptr inbounds i8, ptr %r843, i64 24
  %r845 = load ptr, ptr %r844
  %r846 = call i8 @bs_str_eq(ptr %r845, ptr @.str_24)
  %r847 = icmp ne i8 %r846, 0
  store i1 %r847, ptr %r833
  br label %sc_end_189
sc_end_189:
  %r848 = load i1, ptr %r833
  store i64 0, ptr %r849
  br i1 %r848, label %if_t_190, label %if_e_191
if_t_190:
  %r850 = load i64, ptr %r543
  %r851 = add i64 %r850, 1
  store i64 %r851, ptr %r543
  store i64 0, ptr %r849
  br label %if_x_192
if_e_191:
  br label %if_x_192
if_x_192:
  %r852 = load i64, ptr %r849
  %r853 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r854 = call ptr @bs_alloc(i32 7, i32 29, i64 32)
  %r855 = getelementptr inbounds i8, ptr %r854, i64 16
  store i64 29, ptr %r855
  %r856 = load ptr, ptr %r537
  %r857 = getelementptr inbounds i8, ptr %r856, i64 16
  %r858 = load ptr, ptr %r857
  call void @bs_inc_rc(ptr %r858)
  %r859 = ptrtoint ptr %r858 to i64
  %r860 = getelementptr inbounds i8, ptr %r854, i64 24
  store i64 %r859, ptr %r860
  %r861 = load ptr, ptr %r565
  call void @bs_inc_rc(ptr %r861)
  %r862 = ptrtoint ptr %r861 to i64
  %r863 = getelementptr inbounds i8, ptr %r854, i64 32
  store i64 %r862, ptr %r863
  %r864 = load ptr, ptr %r567
  call void @bs_inc_rc(ptr %r864)
  %r865 = ptrtoint ptr %r864 to i64
  %r866 = getelementptr inbounds i8, ptr %r854, i64 40
  store i64 %r865, ptr %r866
  call void @bs_inc_rc(ptr %r854)
  %r867 = getelementptr inbounds i8, ptr %r853, i64 16
  store ptr %r854, ptr %r867
  %r868 = load i64, ptr %r543
  %r869 = getelementptr inbounds i8, ptr %r853, i64 24
  store i64 %r868, ptr %r869
  %r870 = load ptr, ptr %r567
  %r871 = icmp ne ptr %r870, %r853
  br i1 %r871, label %arc_d_193, label %arc_s_194
arc_d_193:
  call void @bs_dec_rc(ptr %r870)
  br label %arc_s_194
arc_s_194:
  %r872 = load ptr, ptr %r565
  %r873 = icmp ne ptr %r872, %r853
  br i1 %r873, label %arc_d_195, label %arc_s_196
arc_d_195:
  call void @bs_dec_rc(ptr %r872)
  br label %arc_s_196
arc_s_196:
  %r874 = load ptr, ptr %r537
  %r875 = icmp ne ptr %r874, %r853
  br i1 %r875, label %arc_d_197, label %arc_s_198
arc_d_197:
  call void @bs_dec_rc(ptr %r874)
  br label %arc_s_198
arc_s_198:
  %r876 = load ptr, ptr %r35
  %r877 = icmp ne ptr %r876, %r853
  br i1 %r877, label %arc_d_199, label %arc_s_200
arc_d_199:
  call void @bs_dec_rc(ptr %r876)
  br label %arc_s_200
arc_s_200:
  %r878 = load ptr, ptr %r31
  %r879 = icmp ne ptr %r878, %r853
  br i1 %r879, label %arc_d_201, label %arc_s_202
arc_d_201:
  call void @bs_dec_rc(ptr %r878)
  br label %arc_s_202
arc_s_202:
  ret ptr %r853
if_e_138:
  br label %if_x_139
if_x_139:
  %r880 = load i64, ptr %r532
  %r881 = inttoptr i64 %r880 to ptr
  %r884 = load ptr, ptr %r35
  %r885 = call i1 @bs_fn_core_full_parser_bs_is_upper_ident(ptr %r884)
  store i1 %r885, ptr %r883
  br i1 %r885, label %sc_rhs_203, label %sc_end_204
sc_rhs_203:
  %r886 = load i64, ptr %r11
  %r887 = add i64 %r886, 1
  %r888 = load i64, ptr %r7
  %r889 = icmp slt i64 %r887, %r888
  store i1 %r889, ptr %r883
  br label %sc_end_204
sc_end_204:
  %r890 = load i1, ptr %r883
  store i1 %r890, ptr %r882
  br i1 %r890, label %sc_rhs_205, label %sc_end_206
sc_rhs_205:
  %r892 = load ptr, ptr %r1
  %r893 = load i64, ptr %r11
  %r894 = add i64 %r893, 1
  %r895 = getelementptr inbounds i8, ptr %r892, i64 24
  %r896 = load ptr, ptr %r895
  %r897 = getelementptr inbounds i64, ptr %r896, i64 %r894
  %r898 = load i64, ptr %r897
  %r899 = inttoptr i64 %r898 to ptr
  %r900 = getelementptr inbounds i8, ptr %r899, i64 24
  %r901 = load ptr, ptr %r900
  %r902 = call i8 @bs_str_eq(ptr %r901, ptr @.str_23)
  %r903 = icmp ne i8 %r902, 0
  store i1 %r903, ptr %r891
  br i1 %r903, label %sc_end_208, label %sc_rhs_207
sc_rhs_207:
  %r904 = load ptr, ptr %r1
  %r905 = load i64, ptr %r11
  %r906 = add i64 %r905, 1
  %r907 = getelementptr inbounds i8, ptr %r904, i64 24
  %r908 = load ptr, ptr %r907
  %r909 = getelementptr inbounds i64, ptr %r908, i64 %r906
  %r910 = load i64, ptr %r909
  %r911 = inttoptr i64 %r910 to ptr
  %r912 = getelementptr inbounds i8, ptr %r911, i64 24
  %r913 = load ptr, ptr %r912
  %r914 = call i8 @bs_str_eq(ptr %r913, ptr @.str_11)
  %r915 = icmp ne i8 %r914, 0
  store i1 %r915, ptr %r891
  br label %sc_end_208
sc_end_208:
  %r916 = load i1, ptr %r891
  store i1 %r916, ptr %r882
  br label %sc_end_206
sc_end_206:
  %r917 = load i1, ptr %r882
  store i64 0, ptr %r918
  br i1 %r917, label %if_t_209, label %if_e_210
if_t_209:
  %r919 = load ptr, ptr %r35
  store ptr %r919, ptr %r920
  call void @bs_inc_rc(ptr %r919)
  %r921 = load i64, ptr %r11
  %r922 = add i64 %r921, 1
  store i64 %r922, ptr %r923
  store i1 false, ptr %r924
  %r925 = load ptr, ptr %r1
  %r926 = load i64, ptr %r923
  %r927 = getelementptr inbounds i8, ptr %r925, i64 24
  %r928 = load ptr, ptr %r927
  %r929 = getelementptr inbounds i64, ptr %r928, i64 %r926
  %r930 = load i64, ptr %r929
  %r931 = inttoptr i64 %r930 to ptr
  %r932 = getelementptr inbounds i8, ptr %r931, i64 24
  %r933 = load ptr, ptr %r932
  %r934 = call i8 @bs_str_eq(ptr %r933, ptr @.str_23)
  %r935 = icmp ne i8 %r934, 0
  store i64 0, ptr %r936
  br i1 %r935, label %if_t_212, label %if_e_213
if_t_212:
  store i1 true, ptr %r924
  %r937 = load ptr, ptr %r1
  %r938 = load i64, ptr %r923
  %r939 = add i64 %r938, 1
  %r940 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r937, i64 %r939)
  store i64 %r940, ptr %r923
  store i64 0, ptr %r936
  br label %if_x_214
if_e_213:
  %r941 = load ptr, ptr %r1
  %r942 = load i64, ptr %r923
  %r943 = getelementptr inbounds i8, ptr %r941, i64 24
  %r944 = load ptr, ptr %r943
  %r945 = getelementptr inbounds i64, ptr %r944, i64 %r942
  %r946 = load i64, ptr %r945
  %r947 = inttoptr i64 %r946 to ptr
  %r948 = getelementptr inbounds i8, ptr %r947, i64 24
  %r949 = load ptr, ptr %r948
  %r950 = call i8 @bs_str_eq(ptr %r949, ptr @.str_11)
  %r951 = icmp ne i8 %r950, 0
  store i64 0, ptr %r952
  br i1 %r951, label %if_t_215, label %if_e_216
if_t_215:
  %r953 = load ptr, ptr %r1
  %r954 = load i64, ptr %r11
  %r955 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r953, i64 %r954)
  store ptr %r955, ptr %r956
  %r957 = load ptr, ptr %r1
  %r958 = load ptr, ptr %r956
  %r959 = getelementptr inbounds i8, ptr %r958, i64 24
  %r960 = load i64, ptr %r959
  %r961 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r957, i64 %r960)
  store i64 %r961, ptr %r962
  %r964 = load i64, ptr %r962
  %r965 = load i64, ptr %r7
  %r966 = icmp slt i64 %r964, %r965
  store i1 %r966, ptr %r963
  br i1 %r966, label %sc_rhs_218, label %sc_end_219
sc_rhs_218:
  %r967 = load ptr, ptr %r1
  %r968 = load i64, ptr %r962
  %r969 = getelementptr inbounds i8, ptr %r967, i64 24
  %r970 = load ptr, ptr %r969
  %r971 = getelementptr inbounds i64, ptr %r970, i64 %r968
  %r972 = load i64, ptr %r971
  %r973 = inttoptr i64 %r972 to ptr
  %r974 = getelementptr inbounds i8, ptr %r973, i64 24
  %r975 = load ptr, ptr %r974
  %r976 = call i8 @bs_str_eq(ptr %r975, ptr @.str_23)
  %r977 = icmp ne i8 %r976, 0
  store i1 %r977, ptr %r963
  br label %sc_end_219
sc_end_219:
  %r978 = load i1, ptr %r963
  store i64 0, ptr %r979
  br i1 %r978, label %if_t_220, label %if_e_221
if_t_220:
  %r980 = load ptr, ptr %r956
  %r981 = getelementptr inbounds i8, ptr %r980, i64 16
  %r982 = load ptr, ptr %r981
  call void @bs_inc_rc(ptr %r982)
  store ptr %r982, ptr %r920
  store i1 true, ptr %r924
  %r983 = load ptr, ptr %r1
  %r984 = load i64, ptr %r962
  %r985 = add i64 %r984, 1
  %r986 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r983, i64 %r985)
  store i64 %r986, ptr %r923
  store i64 0, ptr %r979
  br label %if_x_222
if_e_221:
  br label %if_x_222
if_x_222:
  %r987 = load i64, ptr %r979
  %r988 = load ptr, ptr %r956
  call void @bs_dec_rc(ptr %r988)
  store i64 %r987, ptr %r952
  br label %if_x_217
if_e_216:
  br label %if_x_217
if_x_217:
  %r989 = load i64, ptr %r952
  store i64 %r989, ptr %r936
  br label %if_x_214
if_x_214:
  %r990 = load i64, ptr %r936
  %r991 = load i1, ptr %r924
  store i64 0, ptr %r992
  br i1 %r991, label %if_t_223, label %if_e_224
if_t_223:
  %r993 = call ptr @bs_list_alloc(i64 0)
  store ptr %r993, ptr %r994
  %r995 = call ptr @bs_list_alloc(i64 0)
  store ptr %r995, ptr %r996
  br label %w_c_226
w_c_226:
  %r998 = load i64, ptr %r923
  %r999 = load i64, ptr %r7
  %r1000 = icmp slt i64 %r998, %r999
  store i1 %r1000, ptr %r997
  br i1 %r1000, label %sc_rhs_229, label %sc_end_230
sc_rhs_229:
  %r1001 = load ptr, ptr %r1
  %r1002 = load i64, ptr %r923
  %r1003 = getelementptr inbounds i8, ptr %r1001, i64 24
  %r1004 = load ptr, ptr %r1003
  %r1005 = getelementptr inbounds i64, ptr %r1004, i64 %r1002
  %r1006 = load i64, ptr %r1005
  %r1007 = inttoptr i64 %r1006 to ptr
  %r1008 = getelementptr inbounds i8, ptr %r1007, i64 24
  %r1009 = load ptr, ptr %r1008
  %r1010 = call i8 @bs_str_eq(ptr %r1009, ptr @.str_24)
  %r1011 = icmp ne i8 %r1010, 0
  %r1012 = xor i1 %r1011, true
  store i1 %r1012, ptr %r997
  br label %sc_end_230
sc_end_230:
  %r1013 = load i1, ptr %r997
  br i1 %r1013, label %w_b_227, label %w_e_228
w_b_227:
  %r1014 = load ptr, ptr %r1
  %r1015 = load i64, ptr %r923
  %r1016 = getelementptr inbounds i8, ptr %r1014, i64 24
  %r1017 = load ptr, ptr %r1016
  %r1018 = getelementptr inbounds i64, ptr %r1017, i64 %r1015
  %r1019 = load i64, ptr %r1018
  %r1020 = inttoptr i64 %r1019 to ptr
  %r1021 = getelementptr inbounds i8, ptr %r1020, i64 24
  %r1022 = load ptr, ptr %r1021
  store ptr %r1022, ptr %r1023
  call void @bs_inc_rc(ptr %r1022)
  %r1024 = load i64, ptr %r923
  %r1025 = add i64 %r1024, 1
  store i64 %r1025, ptr %r923
  %r1027 = load i64, ptr %r923
  %r1028 = load i64, ptr %r7
  %r1029 = icmp slt i64 %r1027, %r1028
  store i1 %r1029, ptr %r1026
  br i1 %r1029, label %sc_rhs_231, label %sc_end_232
sc_rhs_231:
  %r1030 = load ptr, ptr %r1
  %r1031 = load i64, ptr %r923
  %r1032 = getelementptr inbounds i8, ptr %r1030, i64 24
  %r1033 = load ptr, ptr %r1032
  %r1034 = getelementptr inbounds i64, ptr %r1033, i64 %r1031
  %r1035 = load i64, ptr %r1034
  %r1036 = inttoptr i64 %r1035 to ptr
  %r1037 = getelementptr inbounds i8, ptr %r1036, i64 24
  %r1038 = load ptr, ptr %r1037
  %r1039 = call i8 @bs_str_eq(ptr %r1038, ptr @.str_29)
  %r1040 = icmp ne i8 %r1039, 0
  store i1 %r1040, ptr %r1026
  br label %sc_end_232
sc_end_232:
  %r1041 = load i1, ptr %r1026
  store i64 0, ptr %r1042
  br i1 %r1041, label %if_t_233, label %if_e_234
if_t_233:
  %r1043 = load ptr, ptr %r1
  %r1044 = load i64, ptr %r923
  %r1045 = add i64 %r1044, 1
  %r1046 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r1043, i64 %r1045)
  store ptr %r1046, ptr %r1047
  %r1048 = load ptr, ptr %r994
  %r1049 = load ptr, ptr %r1023
  call void @bs_inc_rc(ptr %r1049)
  %r1050 = ptrtoint ptr %r1049 to i64
  %r1051 = call ptr @bs_list_push(ptr %r1048, i64 %r1050)
  store ptr %r1051, ptr %r994
  %r1052 = load ptr, ptr %r996
  %r1053 = load ptr, ptr %r1047
  %r1054 = getelementptr inbounds i8, ptr %r1053, i64 16
  %r1055 = load ptr, ptr %r1054
  call void @bs_inc_rc(ptr %r1055)
  %r1056 = ptrtoint ptr %r1055 to i64
  %r1057 = call ptr @bs_list_push(ptr %r1052, i64 %r1056)
  store ptr %r1057, ptr %r996
  %r1058 = load ptr, ptr %r1
  %r1059 = load ptr, ptr %r1047
  %r1060 = getelementptr inbounds i8, ptr %r1059, i64 24
  %r1061 = load i64, ptr %r1060
  %r1062 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1058, i64 %r1061)
  store i64 %r1062, ptr %r923
  %r1063 = load ptr, ptr %r1047
  call void @bs_dec_rc(ptr %r1063)
  store i64 0, ptr %r1042
  br label %if_x_235
if_e_234:
  %r1064 = load ptr, ptr %r994
  %r1065 = load ptr, ptr %r1023
  call void @bs_inc_rc(ptr %r1065)
  %r1066 = ptrtoint ptr %r1065 to i64
  %r1067 = call ptr @bs_list_push(ptr %r1064, i64 %r1066)
  store ptr %r1067, ptr %r994
  %r1068 = load ptr, ptr %r996
  %r1069 = call ptr @bs_alloc(i32 7, i32 15, i64 16)
  %r1070 = getelementptr inbounds i8, ptr %r1069, i64 16
  store i64 15, ptr %r1070
  %r1071 = load ptr, ptr %r1023
  call void @bs_inc_rc(ptr %r1071)
  %r1072 = ptrtoint ptr %r1071 to i64
  %r1073 = getelementptr inbounds i8, ptr %r1069, i64 24
  store i64 %r1072, ptr %r1073
  call void @bs_inc_rc(ptr %r1069)
  %r1074 = ptrtoint ptr %r1069 to i64
  %r1075 = call ptr @bs_list_push(ptr %r1068, i64 %r1074)
  store ptr %r1075, ptr %r996
  %r1076 = load ptr, ptr %r1
  %r1077 = load i64, ptr %r923
  %r1078 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1076, i64 %r1077)
  store i64 %r1078, ptr %r923
  store i64 0, ptr %r1042
  br label %if_x_235
if_x_235:
  %r1079 = load i64, ptr %r1042
  %r1081 = load i64, ptr %r923
  %r1082 = load i64, ptr %r7
  %r1083 = icmp slt i64 %r1081, %r1082
  store i1 %r1083, ptr %r1080
  br i1 %r1083, label %sc_rhs_236, label %sc_end_237
sc_rhs_236:
  %r1084 = load ptr, ptr %r1
  %r1085 = load i64, ptr %r923
  %r1086 = getelementptr inbounds i8, ptr %r1084, i64 24
  %r1087 = load ptr, ptr %r1086
  %r1088 = getelementptr inbounds i64, ptr %r1087, i64 %r1085
  %r1089 = load i64, ptr %r1088
  %r1090 = inttoptr i64 %r1089 to ptr
  %r1091 = getelementptr inbounds i8, ptr %r1090, i64 24
  %r1092 = load ptr, ptr %r1091
  %r1093 = call i8 @bs_str_eq(ptr %r1092, ptr @.str_19)
  %r1094 = icmp ne i8 %r1093, 0
  store i1 %r1094, ptr %r1080
  br label %sc_end_237
sc_end_237:
  %r1095 = load i1, ptr %r1080
  store i64 0, ptr %r1096
  br i1 %r1095, label %if_t_238, label %if_e_239
if_t_238:
  %r1097 = load ptr, ptr %r1
  %r1098 = load i64, ptr %r923
  %r1099 = add i64 %r1098, 1
  %r1100 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1097, i64 %r1099)
  store i64 %r1100, ptr %r923
  store i64 0, ptr %r1096
  br label %if_x_240
if_e_239:
  br label %w_e_228
if_x_240:
  %r1101 = load i64, ptr %r1096
  %r1102 = load ptr, ptr %r1023
  call void @bs_dec_rc(ptr %r1102)
  br label %w_c_226
w_e_228:
  %r1104 = load i64, ptr %r923
  %r1105 = load i64, ptr %r7
  %r1106 = icmp slt i64 %r1104, %r1105
  store i1 %r1106, ptr %r1103
  br i1 %r1106, label %sc_rhs_241, label %sc_end_242
sc_rhs_241:
  %r1107 = load ptr, ptr %r1
  %r1108 = load i64, ptr %r923
  %r1109 = getelementptr inbounds i8, ptr %r1107, i64 24
  %r1110 = load ptr, ptr %r1109
  %r1111 = getelementptr inbounds i64, ptr %r1110, i64 %r1108
  %r1112 = load i64, ptr %r1111
  %r1113 = inttoptr i64 %r1112 to ptr
  %r1114 = getelementptr inbounds i8, ptr %r1113, i64 24
  %r1115 = load ptr, ptr %r1114
  %r1116 = call i8 @bs_str_eq(ptr %r1115, ptr @.str_24)
  %r1117 = icmp ne i8 %r1116, 0
  store i1 %r1117, ptr %r1103
  br label %sc_end_242
sc_end_242:
  %r1118 = load i1, ptr %r1103
  store i64 0, ptr %r1119
  br i1 %r1118, label %if_t_243, label %if_e_244
if_t_243:
  %r1120 = load i64, ptr %r923
  %r1121 = add i64 %r1120, 1
  store i64 %r1121, ptr %r923
  store i64 0, ptr %r1119
  br label %if_x_245
if_e_244:
  br label %if_x_245
if_x_245:
  %r1122 = load i64, ptr %r1119
  %r1123 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1124 = call ptr @bs_alloc(i32 7, i32 22, i64 32)
  %r1125 = getelementptr inbounds i8, ptr %r1124, i64 16
  store i64 22, ptr %r1125
  %r1126 = load ptr, ptr %r920
  call void @bs_inc_rc(ptr %r1126)
  %r1127 = ptrtoint ptr %r1126 to i64
  %r1128 = getelementptr inbounds i8, ptr %r1124, i64 24
  store i64 %r1127, ptr %r1128
  %r1129 = load ptr, ptr %r994
  call void @bs_inc_rc(ptr %r1129)
  %r1130 = ptrtoint ptr %r1129 to i64
  %r1131 = getelementptr inbounds i8, ptr %r1124, i64 32
  store i64 %r1130, ptr %r1131
  %r1132 = load ptr, ptr %r996
  call void @bs_inc_rc(ptr %r1132)
  %r1133 = ptrtoint ptr %r1132 to i64
  %r1134 = getelementptr inbounds i8, ptr %r1124, i64 40
  store i64 %r1133, ptr %r1134
  call void @bs_inc_rc(ptr %r1124)
  %r1135 = getelementptr inbounds i8, ptr %r1123, i64 16
  store ptr %r1124, ptr %r1135
  %r1136 = load i64, ptr %r923
  %r1137 = getelementptr inbounds i8, ptr %r1123, i64 24
  store i64 %r1136, ptr %r1137
  %r1138 = load ptr, ptr %r996
  %r1139 = icmp ne ptr %r1138, %r1123
  br i1 %r1139, label %arc_d_246, label %arc_s_247
arc_d_246:
  call void @bs_dec_rc(ptr %r1138)
  br label %arc_s_247
arc_s_247:
  %r1140 = load ptr, ptr %r994
  %r1141 = icmp ne ptr %r1140, %r1123
  br i1 %r1141, label %arc_d_248, label %arc_s_249
arc_d_248:
  call void @bs_dec_rc(ptr %r1140)
  br label %arc_s_249
arc_s_249:
  %r1142 = load ptr, ptr %r920
  %r1143 = icmp ne ptr %r1142, %r1123
  br i1 %r1143, label %arc_d_250, label %arc_s_251
arc_d_250:
  call void @bs_dec_rc(ptr %r1142)
  br label %arc_s_251
arc_s_251:
  %r1144 = load ptr, ptr %r35
  %r1145 = icmp ne ptr %r1144, %r1123
  br i1 %r1145, label %arc_d_252, label %arc_s_253
arc_d_252:
  call void @bs_dec_rc(ptr %r1144)
  br label %arc_s_253
arc_s_253:
  %r1146 = load ptr, ptr %r31
  %r1147 = icmp ne ptr %r1146, %r1123
  br i1 %r1147, label %arc_d_254, label %arc_s_255
arc_d_254:
  call void @bs_dec_rc(ptr %r1146)
  br label %arc_s_255
arc_s_255:
  ret ptr %r1123
if_e_224:
  br label %if_x_225
if_x_225:
  %r1148 = load i64, ptr %r992
  %r1149 = inttoptr i64 %r1148 to ptr
  call void @bs_inc_rc(ptr %r1149)
  %r1150 = load ptr, ptr %r920
  %r1151 = icmp ne ptr %r1150, %r1149
  br i1 %r1151, label %arc_d_256, label %arc_s_257
arc_d_256:
  call void @bs_dec_rc(ptr %r1150)
  br label %arc_s_257
arc_s_257:
  %r1152 = ptrtoint ptr %r1149 to i64
  store i64 %r1152, ptr %r918
  br label %if_x_211
if_e_210:
  br label %if_x_211
if_x_211:
  %r1153 = load i64, ptr %r918
  %r1154 = inttoptr i64 %r1153 to ptr
  %r1155 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1156 = call ptr @bs_alloc(i32 7, i32 15, i64 16)
  %r1157 = getelementptr inbounds i8, ptr %r1156, i64 16
  store i64 15, ptr %r1157
  %r1158 = load ptr, ptr %r35
  call void @bs_inc_rc(ptr %r1158)
  %r1159 = ptrtoint ptr %r1158 to i64
  %r1160 = getelementptr inbounds i8, ptr %r1156, i64 24
  store i64 %r1159, ptr %r1160
  call void @bs_inc_rc(ptr %r1156)
  %r1161 = getelementptr inbounds i8, ptr %r1155, i64 16
  store ptr %r1156, ptr %r1161
  %r1162 = load i64, ptr %r11
  %r1163 = add i64 %r1162, 1
  %r1164 = getelementptr inbounds i8, ptr %r1155, i64 24
  store i64 %r1163, ptr %r1164
  %r1165 = load ptr, ptr %r35
  %r1166 = icmp ne ptr %r1165, %r1155
  br i1 %r1166, label %arc_d_258, label %arc_s_259
arc_d_258:
  call void @bs_dec_rc(ptr %r1165)
  br label %arc_s_259
arc_s_259:
  %r1167 = load ptr, ptr %r31
  %r1168 = icmp ne ptr %r1167, %r1155
  br i1 %r1168, label %arc_d_260, label %arc_s_261
arc_d_260:
  call void @bs_dec_rc(ptr %r1167)
  br label %arc_s_261
arc_s_261:
  ret ptr %r1155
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
  %r205 = alloca i64
  %r212 = alloca i64
  %r214 = alloca ptr
  %r215 = alloca i1
  %r235 = alloca ptr
  %r247 = alloca i1
  %r263 = alloca i64
  %r270 = alloca i1
  %r286 = alloca i64
  %r308 = alloca i64
  %r315 = alloca ptr
  %r321 = alloca i64
  %r322 = alloca i1
  %r338 = alloca i64
  %r359 = alloca i1
  %r360 = alloca i1
  %r386 = alloca i64
  %r393 = alloca i64
  %r395 = alloca ptr
  %r397 = alloca ptr
  %r398 = alloca i1
  %r424 = alloca ptr
  %r427 = alloca i1
  %r443 = alloca i64
  %r448 = alloca ptr
  %r481 = alloca i1
  %r497 = alloca i64
  %r504 = alloca i1
  %r520 = alloca i64
  %r545 = alloca i64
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
  %r161 = call i8 @bs_str_eq(ptr %r160, ptr @.str_30)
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
  %r202 = load ptr, ptr %r28
  %r203 = call i8 @bs_str_eq(ptr %r202, ptr @.str_9)
  %r204 = icmp ne i8 %r203, 0
  store i64 0, ptr %r205
  br i1 %r204, label %if_t_48, label %if_e_49
if_t_48:
  %r206 = load ptr, ptr %r1
  %r207 = load ptr, ptr %r11
  %r208 = getelementptr inbounds i8, ptr %r207, i64 24
  %r209 = load i64, ptr %r208
  %r210 = add i64 %r209, 1
  %r211 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r206, i64 %r210)
  store i64 %r211, ptr %r212
  %r213 = call ptr @bs_list_alloc(i64 0)
  store ptr %r213, ptr %r214
  br label %w_c_51
w_c_51:
  %r216 = load i64, ptr %r212
  %r217 = load i64, ptr %r7
  %r218 = icmp slt i64 %r216, %r217
  store i1 %r218, ptr %r215
  br i1 %r218, label %sc_rhs_54, label %sc_end_55
sc_rhs_54:
  %r219 = load ptr, ptr %r1
  %r220 = load i64, ptr %r212
  %r221 = getelementptr inbounds i8, ptr %r219, i64 24
  %r222 = load ptr, ptr %r221
  %r223 = getelementptr inbounds i64, ptr %r222, i64 %r220
  %r224 = load i64, ptr %r223
  %r225 = inttoptr i64 %r224 to ptr
  %r226 = getelementptr inbounds i8, ptr %r225, i64 24
  %r227 = load ptr, ptr %r226
  %r228 = call i8 @bs_str_eq(ptr %r227, ptr @.str_10)
  %r229 = icmp ne i8 %r228, 0
  %r230 = xor i1 %r229, true
  store i1 %r230, ptr %r215
  br label %sc_end_55
sc_end_55:
  %r231 = load i1, ptr %r215
  br i1 %r231, label %w_b_52, label %w_e_53
w_b_52:
  %r232 = load ptr, ptr %r1
  %r233 = load i64, ptr %r212
  %r234 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r232, i64 %r233)
  store ptr %r234, ptr %r235
  %r236 = load ptr, ptr %r214
  %r237 = load ptr, ptr %r235
  %r238 = getelementptr inbounds i8, ptr %r237, i64 16
  %r239 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr %r239)
  %r240 = ptrtoint ptr %r239 to i64
  %r241 = call ptr @bs_list_push(ptr %r236, i64 %r240)
  store ptr %r241, ptr %r214
  %r242 = load ptr, ptr %r1
  %r243 = load ptr, ptr %r235
  %r244 = getelementptr inbounds i8, ptr %r243, i64 24
  %r245 = load i64, ptr %r244
  %r246 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r242, i64 %r245)
  store i64 %r246, ptr %r212
  %r248 = load i64, ptr %r212
  %r249 = load i64, ptr %r7
  %r250 = icmp slt i64 %r248, %r249
  store i1 %r250, ptr %r247
  br i1 %r250, label %sc_rhs_56, label %sc_end_57
sc_rhs_56:
  %r251 = load ptr, ptr %r1
  %r252 = load i64, ptr %r212
  %r253 = getelementptr inbounds i8, ptr %r251, i64 24
  %r254 = load ptr, ptr %r253
  %r255 = getelementptr inbounds i64, ptr %r254, i64 %r252
  %r256 = load i64, ptr %r255
  %r257 = inttoptr i64 %r256 to ptr
  %r258 = getelementptr inbounds i8, ptr %r257, i64 24
  %r259 = load ptr, ptr %r258
  %r260 = call i8 @bs_str_eq(ptr %r259, ptr @.str_19)
  %r261 = icmp ne i8 %r260, 0
  store i1 %r261, ptr %r247
  br label %sc_end_57
sc_end_57:
  %r262 = load i1, ptr %r247
  store i64 0, ptr %r263
  br i1 %r262, label %if_t_58, label %if_e_59
if_t_58:
  %r264 = load ptr, ptr %r1
  %r265 = load i64, ptr %r212
  %r266 = add i64 %r265, 1
  %r267 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r264, i64 %r266)
  store i64 %r267, ptr %r212
  store i64 0, ptr %r263
  br label %if_x_60
if_e_59:
  br label %w_e_53
if_x_60:
  %r268 = load i64, ptr %r263
  %r269 = load ptr, ptr %r235
  call void @bs_dec_rc(ptr %r269)
  br label %w_c_51
w_e_53:
  %r271 = load i64, ptr %r212
  %r272 = load i64, ptr %r7
  %r273 = icmp slt i64 %r271, %r272
  store i1 %r273, ptr %r270
  br i1 %r273, label %sc_rhs_61, label %sc_end_62
sc_rhs_61:
  %r274 = load ptr, ptr %r1
  %r275 = load i64, ptr %r212
  %r276 = getelementptr inbounds i8, ptr %r274, i64 24
  %r277 = load ptr, ptr %r276
  %r278 = getelementptr inbounds i64, ptr %r277, i64 %r275
  %r279 = load i64, ptr %r278
  %r280 = inttoptr i64 %r279 to ptr
  %r281 = getelementptr inbounds i8, ptr %r280, i64 24
  %r282 = load ptr, ptr %r281
  %r283 = call i8 @bs_str_eq(ptr %r282, ptr @.str_10)
  %r284 = icmp ne i8 %r283, 0
  store i1 %r284, ptr %r270
  br label %sc_end_62
sc_end_62:
  %r285 = load i1, ptr %r270
  store i64 0, ptr %r286
  br i1 %r285, label %if_t_63, label %if_e_64
if_t_63:
  %r287 = load i64, ptr %r212
  %r288 = add i64 %r287, 1
  store i64 %r288, ptr %r212
  store i64 0, ptr %r286
  br label %if_x_65
if_e_64:
  br label %if_x_65
if_x_65:
  %r289 = load i64, ptr %r286
  %r290 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r291 = call ptr @bs_alloc(i32 7, i32 18, i64 24)
  %r292 = getelementptr inbounds i8, ptr %r291, i64 16
  store i64 18, ptr %r292
  %r293 = load ptr, ptr %r11
  %r294 = getelementptr inbounds i8, ptr %r293, i64 16
  %r295 = load ptr, ptr %r294
  call void @bs_inc_rc(ptr %r295)
  %r296 = ptrtoint ptr %r295 to i64
  %r297 = getelementptr inbounds i8, ptr %r291, i64 24
  store i64 %r296, ptr %r297
  %r298 = load ptr, ptr %r214
  call void @bs_inc_rc(ptr %r298)
  %r299 = ptrtoint ptr %r298 to i64
  %r300 = getelementptr inbounds i8, ptr %r291, i64 32
  store i64 %r299, ptr %r300
  call void @bs_inc_rc(ptr %r291)
  %r301 = getelementptr inbounds i8, ptr %r290, i64 16
  store ptr %r291, ptr %r301
  %r302 = load i64, ptr %r212
  %r303 = getelementptr inbounds i8, ptr %r290, i64 24
  store i64 %r302, ptr %r303
  store ptr %r290, ptr %r11
  br label %w_c_1
if_e_49:
  br label %if_x_50
if_x_50:
  %r304 = load i64, ptr %r205
  %r305 = load ptr, ptr %r28
  %r306 = call i8 @bs_str_eq(ptr %r305, ptr @.str_17)
  %r307 = icmp ne i8 %r306, 0
  store i64 0, ptr %r308
  br i1 %r307, label %if_t_66, label %if_e_67
if_t_66:
  %r309 = load ptr, ptr %r1
  %r310 = load ptr, ptr %r11
  %r311 = getelementptr inbounds i8, ptr %r310, i64 24
  %r312 = load i64, ptr %r311
  %r313 = add i64 %r312, 1
  %r314 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r309, i64 %r313)
  store ptr %r314, ptr %r315
  %r316 = load ptr, ptr %r1
  %r317 = load ptr, ptr %r315
  %r318 = getelementptr inbounds i8, ptr %r317, i64 24
  %r319 = load i64, ptr %r318
  %r320 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r316, i64 %r319)
  store i64 %r320, ptr %r321
  %r323 = load i64, ptr %r321
  %r324 = load i64, ptr %r7
  %r325 = icmp slt i64 %r323, %r324
  store i1 %r325, ptr %r322
  br i1 %r325, label %sc_rhs_69, label %sc_end_70
sc_rhs_69:
  %r326 = load ptr, ptr %r1
  %r327 = load i64, ptr %r321
  %r328 = getelementptr inbounds i8, ptr %r326, i64 24
  %r329 = load ptr, ptr %r328
  %r330 = getelementptr inbounds i64, ptr %r329, i64 %r327
  %r331 = load i64, ptr %r330
  %r332 = inttoptr i64 %r331 to ptr
  %r333 = getelementptr inbounds i8, ptr %r332, i64 24
  %r334 = load ptr, ptr %r333
  %r335 = call i8 @bs_str_eq(ptr %r334, ptr @.str_18)
  %r336 = icmp ne i8 %r335, 0
  store i1 %r336, ptr %r322
  br label %sc_end_70
sc_end_70:
  %r337 = load i1, ptr %r322
  store i64 0, ptr %r338
  br i1 %r337, label %if_t_71, label %if_e_72
if_t_71:
  %r339 = load i64, ptr %r321
  %r340 = add i64 %r339, 1
  store i64 %r340, ptr %r321
  store i64 0, ptr %r338
  br label %if_x_73
if_e_72:
  br label %if_x_73
if_x_73:
  %r341 = load i64, ptr %r338
  %r342 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r343 = call ptr @bs_alloc(i32 7, i32 20, i64 24)
  %r344 = getelementptr inbounds i8, ptr %r343, i64 16
  store i64 20, ptr %r344
  %r345 = load ptr, ptr %r11
  %r346 = getelementptr inbounds i8, ptr %r345, i64 16
  %r347 = load ptr, ptr %r346
  call void @bs_inc_rc(ptr %r347)
  %r348 = ptrtoint ptr %r347 to i64
  %r349 = getelementptr inbounds i8, ptr %r343, i64 24
  store i64 %r348, ptr %r349
  %r350 = load ptr, ptr %r315
  %r351 = getelementptr inbounds i8, ptr %r350, i64 16
  %r352 = load ptr, ptr %r351
  call void @bs_inc_rc(ptr %r352)
  %r353 = ptrtoint ptr %r352 to i64
  %r354 = getelementptr inbounds i8, ptr %r343, i64 32
  store i64 %r353, ptr %r354
  call void @bs_inc_rc(ptr %r343)
  %r355 = getelementptr inbounds i8, ptr %r342, i64 16
  store ptr %r343, ptr %r355
  %r356 = load i64, ptr %r321
  %r357 = getelementptr inbounds i8, ptr %r342, i64 24
  store i64 %r356, ptr %r357
  store ptr %r342, ptr %r11
  br label %w_c_1
if_e_67:
  br label %if_x_68
if_x_68:
  %r358 = load i64, ptr %r308
  %r361 = load ptr, ptr %r28
  %r362 = call i8 @bs_str_eq(ptr %r361, ptr @.str_31)
  %r363 = icmp ne i8 %r362, 0
  store i1 %r363, ptr %r360
  br i1 %r363, label %sc_rhs_74, label %sc_end_75
sc_rhs_74:
  %r364 = load ptr, ptr %r11
  %r365 = getelementptr inbounds i8, ptr %r364, i64 24
  %r366 = load i64, ptr %r365
  %r367 = add i64 %r366, 1
  %r368 = load i64, ptr %r7
  %r369 = icmp slt i64 %r367, %r368
  store i1 %r369, ptr %r360
  br label %sc_end_75
sc_end_75:
  %r370 = load i1, ptr %r360
  store i1 %r370, ptr %r359
  br i1 %r370, label %sc_rhs_76, label %sc_end_77
sc_rhs_76:
  %r371 = load ptr, ptr %r1
  %r372 = load ptr, ptr %r11
  %r373 = getelementptr inbounds i8, ptr %r372, i64 24
  %r374 = load i64, ptr %r373
  %r375 = add i64 %r374, 1
  %r376 = getelementptr inbounds i8, ptr %r371, i64 24
  %r377 = load ptr, ptr %r376
  %r378 = getelementptr inbounds i64, ptr %r377, i64 %r375
  %r379 = load i64, ptr %r378
  %r380 = inttoptr i64 %r379 to ptr
  %r381 = getelementptr inbounds i8, ptr %r380, i64 24
  %r382 = load ptr, ptr %r381
  %r383 = call i8 @bs_str_eq(ptr %r382, ptr @.str_23)
  %r384 = icmp ne i8 %r383, 0
  store i1 %r384, ptr %r359
  br label %sc_end_77
sc_end_77:
  %r385 = load i1, ptr %r359
  store i64 0, ptr %r386
  br i1 %r385, label %if_t_78, label %if_e_79
if_t_78:
  %r387 = load ptr, ptr %r1
  %r388 = load ptr, ptr %r11
  %r389 = getelementptr inbounds i8, ptr %r388, i64 24
  %r390 = load i64, ptr %r389
  %r391 = add i64 %r390, 2
  %r392 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r387, i64 %r391)
  store i64 %r392, ptr %r393
  %r394 = call ptr @bs_list_alloc(i64 0)
  store ptr %r394, ptr %r395
  %r396 = call ptr @bs_list_alloc(i64 0)
  store ptr %r396, ptr %r397
  br label %w_c_81
w_c_81:
  %r399 = load i64, ptr %r393
  %r400 = load i64, ptr %r7
  %r401 = icmp slt i64 %r399, %r400
  store i1 %r401, ptr %r398
  br i1 %r401, label %sc_rhs_84, label %sc_end_85
sc_rhs_84:
  %r402 = load ptr, ptr %r1
  %r403 = load i64, ptr %r393
  %r404 = getelementptr inbounds i8, ptr %r402, i64 24
  %r405 = load ptr, ptr %r404
  %r406 = getelementptr inbounds i64, ptr %r405, i64 %r403
  %r407 = load i64, ptr %r406
  %r408 = inttoptr i64 %r407 to ptr
  %r409 = getelementptr inbounds i8, ptr %r408, i64 24
  %r410 = load ptr, ptr %r409
  %r411 = call i8 @bs_str_eq(ptr %r410, ptr @.str_24)
  %r412 = icmp ne i8 %r411, 0
  %r413 = xor i1 %r412, true
  store i1 %r413, ptr %r398
  br label %sc_end_85
sc_end_85:
  %r414 = load i1, ptr %r398
  br i1 %r414, label %w_b_82, label %w_e_83
w_b_82:
  %r415 = load ptr, ptr %r1
  %r416 = load i64, ptr %r393
  %r417 = getelementptr inbounds i8, ptr %r415, i64 24
  %r418 = load ptr, ptr %r417
  %r419 = getelementptr inbounds i64, ptr %r418, i64 %r416
  %r420 = load i64, ptr %r419
  %r421 = inttoptr i64 %r420 to ptr
  %r422 = getelementptr inbounds i8, ptr %r421, i64 24
  %r423 = load ptr, ptr %r422
  store ptr %r423, ptr %r424
  call void @bs_inc_rc(ptr %r423)
  %r425 = load i64, ptr %r393
  %r426 = add i64 %r425, 1
  store i64 %r426, ptr %r393
  %r428 = load i64, ptr %r393
  %r429 = load i64, ptr %r7
  %r430 = icmp slt i64 %r428, %r429
  store i1 %r430, ptr %r427
  br i1 %r430, label %sc_rhs_86, label %sc_end_87
sc_rhs_86:
  %r431 = load ptr, ptr %r1
  %r432 = load i64, ptr %r393
  %r433 = getelementptr inbounds i8, ptr %r431, i64 24
  %r434 = load ptr, ptr %r433
  %r435 = getelementptr inbounds i64, ptr %r434, i64 %r432
  %r436 = load i64, ptr %r435
  %r437 = inttoptr i64 %r436 to ptr
  %r438 = getelementptr inbounds i8, ptr %r437, i64 24
  %r439 = load ptr, ptr %r438
  %r440 = call i8 @bs_str_eq(ptr %r439, ptr @.str_29)
  %r441 = icmp ne i8 %r440, 0
  store i1 %r441, ptr %r427
  br label %sc_end_87
sc_end_87:
  %r442 = load i1, ptr %r427
  store i64 0, ptr %r443
  br i1 %r442, label %if_t_88, label %if_e_89
if_t_88:
  %r444 = load ptr, ptr %r1
  %r445 = load i64, ptr %r393
  %r446 = add i64 %r445, 1
  %r447 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r444, i64 %r446)
  store ptr %r447, ptr %r448
  %r449 = load ptr, ptr %r395
  %r450 = load ptr, ptr %r424
  call void @bs_inc_rc(ptr %r450)
  %r451 = ptrtoint ptr %r450 to i64
  %r452 = call ptr @bs_list_push(ptr %r449, i64 %r451)
  store ptr %r452, ptr %r395
  %r453 = load ptr, ptr %r397
  %r454 = load ptr, ptr %r448
  %r455 = getelementptr inbounds i8, ptr %r454, i64 16
  %r456 = load ptr, ptr %r455
  call void @bs_inc_rc(ptr %r456)
  %r457 = ptrtoint ptr %r456 to i64
  %r458 = call ptr @bs_list_push(ptr %r453, i64 %r457)
  store ptr %r458, ptr %r397
  %r459 = load ptr, ptr %r1
  %r460 = load ptr, ptr %r448
  %r461 = getelementptr inbounds i8, ptr %r460, i64 24
  %r462 = load i64, ptr %r461
  %r463 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r459, i64 %r462)
  store i64 %r463, ptr %r393
  %r464 = load ptr, ptr %r448
  call void @bs_dec_rc(ptr %r464)
  store i64 0, ptr %r443
  br label %if_x_90
if_e_89:
  %r465 = load ptr, ptr %r395
  %r466 = load ptr, ptr %r424
  call void @bs_inc_rc(ptr %r466)
  %r467 = ptrtoint ptr %r466 to i64
  %r468 = call ptr @bs_list_push(ptr %r465, i64 %r467)
  store ptr %r468, ptr %r395
  %r469 = load ptr, ptr %r397
  %r470 = call ptr @bs_alloc(i32 7, i32 15, i64 16)
  %r471 = getelementptr inbounds i8, ptr %r470, i64 16
  store i64 15, ptr %r471
  %r472 = load ptr, ptr %r424
  call void @bs_inc_rc(ptr %r472)
  %r473 = ptrtoint ptr %r472 to i64
  %r474 = getelementptr inbounds i8, ptr %r470, i64 24
  store i64 %r473, ptr %r474
  call void @bs_inc_rc(ptr %r470)
  %r475 = ptrtoint ptr %r470 to i64
  %r476 = call ptr @bs_list_push(ptr %r469, i64 %r475)
  store ptr %r476, ptr %r397
  %r477 = load ptr, ptr %r1
  %r478 = load i64, ptr %r393
  %r479 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r477, i64 %r478)
  store i64 %r479, ptr %r393
  store i64 0, ptr %r443
  br label %if_x_90
if_x_90:
  %r480 = load i64, ptr %r443
  %r482 = load i64, ptr %r393
  %r483 = load i64, ptr %r7
  %r484 = icmp slt i64 %r482, %r483
  store i1 %r484, ptr %r481
  br i1 %r484, label %sc_rhs_91, label %sc_end_92
sc_rhs_91:
  %r485 = load ptr, ptr %r1
  %r486 = load i64, ptr %r393
  %r487 = getelementptr inbounds i8, ptr %r485, i64 24
  %r488 = load ptr, ptr %r487
  %r489 = getelementptr inbounds i64, ptr %r488, i64 %r486
  %r490 = load i64, ptr %r489
  %r491 = inttoptr i64 %r490 to ptr
  %r492 = getelementptr inbounds i8, ptr %r491, i64 24
  %r493 = load ptr, ptr %r492
  %r494 = call i8 @bs_str_eq(ptr %r493, ptr @.str_19)
  %r495 = icmp ne i8 %r494, 0
  store i1 %r495, ptr %r481
  br label %sc_end_92
sc_end_92:
  %r496 = load i1, ptr %r481
  store i64 0, ptr %r497
  br i1 %r496, label %if_t_93, label %if_e_94
if_t_93:
  %r498 = load ptr, ptr %r1
  %r499 = load i64, ptr %r393
  %r500 = add i64 %r499, 1
  %r501 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r498, i64 %r500)
  store i64 %r501, ptr %r393
  store i64 0, ptr %r497
  br label %if_x_95
if_e_94:
  br label %w_e_83
if_x_95:
  %r502 = load i64, ptr %r497
  %r503 = load ptr, ptr %r424
  call void @bs_dec_rc(ptr %r503)
  br label %w_c_81
w_e_83:
  %r505 = load i64, ptr %r393
  %r506 = load i64, ptr %r7
  %r507 = icmp slt i64 %r505, %r506
  store i1 %r507, ptr %r504
  br i1 %r507, label %sc_rhs_96, label %sc_end_97
sc_rhs_96:
  %r508 = load ptr, ptr %r1
  %r509 = load i64, ptr %r393
  %r510 = getelementptr inbounds i8, ptr %r508, i64 24
  %r511 = load ptr, ptr %r510
  %r512 = getelementptr inbounds i64, ptr %r511, i64 %r509
  %r513 = load i64, ptr %r512
  %r514 = inttoptr i64 %r513 to ptr
  %r515 = getelementptr inbounds i8, ptr %r514, i64 24
  %r516 = load ptr, ptr %r515
  %r517 = call i8 @bs_str_eq(ptr %r516, ptr @.str_24)
  %r518 = icmp ne i8 %r517, 0
  store i1 %r518, ptr %r504
  br label %sc_end_97
sc_end_97:
  %r519 = load i1, ptr %r504
  store i64 0, ptr %r520
  br i1 %r519, label %if_t_98, label %if_e_99
if_t_98:
  %r521 = load i64, ptr %r393
  %r522 = add i64 %r521, 1
  store i64 %r522, ptr %r393
  store i64 0, ptr %r520
  br label %if_x_100
if_e_99:
  br label %if_x_100
if_x_100:
  %r523 = load i64, ptr %r520
  %r524 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r525 = call ptr @bs_alloc(i32 7, i32 23, i64 32)
  %r526 = getelementptr inbounds i8, ptr %r525, i64 16
  store i64 23, ptr %r526
  %r527 = load ptr, ptr %r11
  %r528 = getelementptr inbounds i8, ptr %r527, i64 16
  %r529 = load ptr, ptr %r528
  call void @bs_inc_rc(ptr %r529)
  %r530 = ptrtoint ptr %r529 to i64
  %r531 = getelementptr inbounds i8, ptr %r525, i64 24
  store i64 %r530, ptr %r531
  %r532 = load ptr, ptr %r395
  call void @bs_inc_rc(ptr %r532)
  %r533 = ptrtoint ptr %r532 to i64
  %r534 = getelementptr inbounds i8, ptr %r525, i64 32
  store i64 %r533, ptr %r534
  %r535 = load ptr, ptr %r397
  call void @bs_inc_rc(ptr %r535)
  %r536 = ptrtoint ptr %r535 to i64
  %r537 = getelementptr inbounds i8, ptr %r525, i64 40
  store i64 %r536, ptr %r537
  call void @bs_inc_rc(ptr %r525)
  %r538 = getelementptr inbounds i8, ptr %r524, i64 16
  store ptr %r525, ptr %r538
  %r539 = load i64, ptr %r393
  %r540 = getelementptr inbounds i8, ptr %r524, i64 24
  store i64 %r539, ptr %r540
  store ptr %r524, ptr %r11
  br label %w_c_1
if_e_79:
  br label %if_x_80
if_x_80:
  %r541 = load i64, ptr %r386
  %r542 = load ptr, ptr %r28
  %r543 = call i8 @bs_str_eq(ptr %r542, ptr @.str_32)
  %r544 = icmp ne i8 %r543, 0
  store i64 0, ptr %r545
  br i1 %r544, label %if_t_101, label %if_e_102
if_t_101:
  %r546 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r547 = call ptr @bs_alloc(i32 7, i32 25, i64 16)
  %r548 = getelementptr inbounds i8, ptr %r547, i64 16
  store i64 25, ptr %r548
  %r549 = load ptr, ptr %r11
  %r550 = getelementptr inbounds i8, ptr %r549, i64 16
  %r551 = load ptr, ptr %r550
  call void @bs_inc_rc(ptr %r551)
  %r552 = ptrtoint ptr %r551 to i64
  %r553 = getelementptr inbounds i8, ptr %r547, i64 24
  store i64 %r552, ptr %r553
  call void @bs_inc_rc(ptr %r547)
  %r554 = getelementptr inbounds i8, ptr %r546, i64 16
  store ptr %r547, ptr %r554
  %r555 = load ptr, ptr %r11
  %r556 = getelementptr inbounds i8, ptr %r555, i64 24
  %r557 = load i64, ptr %r556
  %r558 = add i64 %r557, 1
  %r559 = getelementptr inbounds i8, ptr %r546, i64 24
  store i64 %r558, ptr %r559
  store ptr %r546, ptr %r11
  br label %w_c_1
if_e_102:
  br label %if_x_103
if_x_103:
  %r560 = load i64, ptr %r545
  br label %w_e_3
w_e_3:
  %r561 = load ptr, ptr %r11
  call void @bs_inc_rc(ptr %r561)
  %r562 = load ptr, ptr %r11
  %r563 = icmp ne ptr %r562, %r561
  br i1 %r563, label %arc_d_104, label %arc_s_105
arc_d_104:
  call void @bs_dec_rc(ptr %r562)
  br label %arc_s_105
arc_s_105:
  ret ptr %r561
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
  %r24 = call i8 @bs_str_eq(ptr %r23, ptr @.str_33)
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
  %r36 = call i8 @bs_str_eq(ptr %r35, ptr @.str_34)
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
  %r30 = call i8 @bs_str_eq(ptr %r29, ptr @.str_35)
  %r31 = icmp ne i8 %r30, 0
  store i1 %r31, ptr %r28
  br i1 %r31, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r32 = load ptr, ptr %r26
  %r33 = call i8 @bs_str_eq(ptr %r32, ptr @.str_36)
  %r34 = icmp ne i8 %r33, 0
  store i1 %r34, ptr %r28
  br label %sc_end_5
sc_end_5:
  %r35 = load i1, ptr %r28
  store i1 %r35, ptr %r27
  br i1 %r35, label %sc_end_7, label %sc_rhs_6
sc_rhs_6:
  %r36 = load ptr, ptr %r26
  %r37 = call i8 @bs_str_eq(ptr %r36, ptr @.str_37)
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
  %r29 = call i8 @bs_str_eq(ptr %r28, ptr @.str_38)
  %r30 = icmp ne i8 %r29, 0
  store i1 %r30, ptr %r27
  br i1 %r30, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r31 = load ptr, ptr %r26
  %r32 = call i8 @bs_str_eq(ptr %r31, ptr @.str_34)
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
  %r32 = call i8 @bs_str_eq(ptr %r31, ptr @.str_39)
  %r33 = icmp ne i8 %r32, 0
  store i1 %r33, ptr %r30
  br i1 %r33, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r34 = load ptr, ptr %r26
  %r35 = call i8 @bs_str_eq(ptr %r34, ptr @.str_16)
  %r36 = icmp ne i8 %r35, 0
  store i1 %r36, ptr %r30
  br label %sc_end_5
sc_end_5:
  %r37 = load i1, ptr %r30
  store i1 %r37, ptr %r29
  br i1 %r37, label %sc_end_7, label %sc_rhs_6
sc_rhs_6:
  %r38 = load ptr, ptr %r26
  %r39 = call i8 @bs_str_eq(ptr %r38, ptr @.str_40)
  %r40 = icmp ne i8 %r39, 0
  store i1 %r40, ptr %r29
  br label %sc_end_7
sc_end_7:
  %r41 = load i1, ptr %r29
  store i1 %r41, ptr %r28
  br i1 %r41, label %sc_end_9, label %sc_rhs_8
sc_rhs_8:
  %r42 = load ptr, ptr %r26
  %r43 = call i8 @bs_str_eq(ptr %r42, ptr @.str_41)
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
  %r34 = call i8 @bs_str_eq(ptr %r33, ptr @.str_42)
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
  %r42 = call i8 @bs_str_eq(ptr %r41, ptr @.str_43)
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
  %r29 = call i8 @bs_str_eq(ptr %r28, ptr @.str_44)
  %r30 = icmp ne i8 %r29, 0
  store i1 %r30, ptr %r27
  br i1 %r30, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r31 = load ptr, ptr %r26
  %r32 = call i8 @bs_str_eq(ptr %r31, ptr @.str_45)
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
  %r27 = call i8 @bs_str_eq(ptr %r26, ptr @.str_46)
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
  call void @bs_inc_rc(ptr @.str_46)
  %r40 = ptrtoint ptr @.str_46 to i64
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
  %r35 = call ptr @bs_fn_core_full_parser_bs_parse_and(ptr %r30, i64 %r34)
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
  %r91 = call i8 @bs_str_eq(ptr %r90, ptr @.str_29)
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
  %r163 = call i8 @bs_str_eq(ptr %r162, ptr @.str_26)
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
  %r195 = call i8 @bs_str_eq(ptr %r194, ptr @.str_24)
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
  %r237 = call i8 @bs_str_eq(ptr %r236, ptr @.str_27)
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
  %r252 = call i8 @bs_str_eq(ptr %r251, ptr @.str_28)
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
  %r25 = call i8 @bs_str_eq(ptr %r24, ptr @.str_23)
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
  %r53 = call i8 @bs_str_eq(ptr %r52, ptr @.str_24)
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
  %r94 = call i8 @bs_str_eq(ptr %r93, ptr @.str_24)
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
  %r483 = alloca i1
  %r487 = alloca i64
  %r493 = alloca i64
  %r505 = alloca ptr
  %r506 = alloca i1
  %r515 = alloca i64
  %r526 = alloca ptr
  %r532 = alloca ptr
  %r533 = alloca i1
  %r549 = alloca i64
  %r552 = alloca i1
  %r569 = alloca i1
  %r595 = alloca i64
  %r611 = alloca i1
  %r627 = alloca i64
  %r635 = alloca i1
  %r651 = alloca i64
  %r656 = alloca ptr
  %r663 = alloca i1
  %r679 = alloca i64
  %r690 = alloca ptr
  %r693 = alloca i1
  %r709 = alloca i64
  %r716 = alloca ptr
  %r732 = alloca i1
  %r748 = alloca i64
  %r754 = alloca i1
  %r770 = alloca i64
  %r787 = alloca i1
  %r796 = alloca i64
  %r807 = alloca ptr
  %r813 = alloca ptr
  %r814 = alloca i1
  %r830 = alloca i64
  %r833 = alloca i1
  %r850 = alloca i1
  %r876 = alloca i64
  %r892 = alloca i1
  %r908 = alloca i64
  %r916 = alloca i1
  %r932 = alloca i64
  %r937 = alloca ptr
  %r944 = alloca i1
  %r960 = alloca i64
  %r971 = alloca ptr
  %r975 = alloca ptr
  %r976 = alloca i1
  %r992 = alloca i64
  %r997 = alloca i1
  %r1017 = alloca ptr
  %r1029 = alloca i1
  %r1045 = alloca i64
  %r1052 = alloca i1
  %r1068 = alloca i64
  %r1084 = alloca i1
  %r1100 = alloca i64
  %r1106 = alloca i1
  %r1122 = alloca i64
  %r1142 = alloca i64
  %r1145 = alloca i1
  %r1149 = alloca i1
  %r1159 = alloca i1
  %r1183 = alloca i64
  %r1187 = alloca i1
  %r1203 = alloca i64
  %r1215 = alloca ptr
  %r1218 = alloca i1
  %r1234 = alloca i64
  %r1239 = alloca ptr
  %r1246 = alloca i1
  %r1262 = alloca i64
  %r1273 = alloca ptr
  %r1276 = alloca i1
  %r1292 = alloca i64
  %r1299 = alloca ptr
  %r1315 = alloca i1
  %r1331 = alloca i64
  %r1337 = alloca i1
  %r1353 = alloca i64
  %r1357 = alloca ptr
  %r1358 = alloca i1
  %r1374 = alloca i64
  %r1379 = alloca ptr
  %r1406 = alloca i1
  %r1415 = alloca i64
  %r1426 = alloca ptr
  %r1432 = alloca ptr
  %r1433 = alloca i1
  %r1449 = alloca i64
  %r1452 = alloca i1
  %r1469 = alloca i1
  %r1495 = alloca i64
  %r1511 = alloca i1
  %r1527 = alloca i64
  %r1535 = alloca i1
  %r1551 = alloca i64
  %r1556 = alloca ptr
  %r1563 = alloca i1
  %r1579 = alloca i64
  %r1590 = alloca ptr
  %r1593 = alloca i1
  %r1609 = alloca i64
  %r1616 = alloca ptr
  %r1632 = alloca i1
  %r1648 = alloca i64
  %r1654 = alloca i1
  %r1670 = alloca i64
  %r1674 = alloca ptr
  %r1678 = alloca i1
  %r1694 = alloca i64
  %r1699 = alloca ptr
  %r1711 = alloca ptr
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
  %r98 = call i8 @bs_str_eq(ptr %r97, ptr @.str_24)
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
  %r115 = call i8 @bs_str_eq(ptr %r114, ptr @.str_23)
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
  %r195 = call i8 @bs_str_eq(ptr %r194, ptr @.str_23)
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
  %r213 = call i8 @bs_str_eq(ptr %r212, ptr @.str_24)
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
  %r276 = call i8 @bs_str_eq(ptr %r275, ptr @.str_30)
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
  %r345 = call ptr @bs_list_join(ptr %r344, ptr @.str_30)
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
  %r355 = call ptr @bs_list_join(ptr %r354, ptr @.str_30)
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
  %r382 = call i8 @bs_str_eq(ptr %r381, ptr @.str_23)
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
  %r397 = call i8 @bs_str_eq(ptr %r396, ptr @.str_24)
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
  %r434 = call i8 @bs_str_eq(ptr %r433, ptr @.str_23)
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
  %r453 = call i8 @bs_str_eq(ptr %r452, ptr @.str_23)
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
  %r467 = call i8 @bs_str_eq(ptr %r466, ptr @.str_24)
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
  store i1 false, ptr %r483
  %r484 = load ptr, ptr %r58
  %r485 = call i8 @bs_str_eq(ptr %r484, ptr @.str_64)
  %r486 = icmp ne i8 %r485, 0
  store i64 0, ptr %r487
  br i1 %r486, label %if_t_105, label %if_e_106
if_t_105:
  store i1 true, ptr %r483
  %r488 = load i64, ptr %r24
  %r489 = add i64 %r488, 1
  store i64 %r489, ptr %r24
  %r490 = load i64, ptr %r24
  %r491 = load i64, ptr %r10
  %r492 = icmp sge i64 %r490, %r491
  store i64 0, ptr %r493
  br i1 %r492, label %if_t_108, label %if_e_109
if_t_108:
  br label %w_e_3
if_e_109:
  br label %if_x_110
if_x_110:
  %r494 = load i64, ptr %r493
  store i64 %r494, ptr %r487
  br label %if_x_107
if_e_106:
  br label %if_x_107
if_x_107:
  %r495 = load i64, ptr %r487
  %r496 = load ptr, ptr %r5
  %r497 = load i64, ptr %r24
  %r498 = getelementptr inbounds i8, ptr %r496, i64 24
  %r499 = load ptr, ptr %r498
  %r500 = getelementptr inbounds i64, ptr %r499, i64 %r497
  %r501 = load i64, ptr %r500
  %r502 = inttoptr i64 %r501 to ptr
  %r503 = getelementptr inbounds i8, ptr %r502, i64 24
  %r504 = load ptr, ptr %r503
  store ptr %r504, ptr %r505
  call void @bs_inc_rc(ptr %r504)
  %r507 = load ptr, ptr %r505
  %r508 = call i8 @bs_str_eq(ptr %r507, ptr @.str_65)
  %r509 = icmp ne i8 %r508, 0
  store i1 %r509, ptr %r506
  br i1 %r509, label %sc_rhs_111, label %sc_end_112
sc_rhs_111:
  %r510 = load i64, ptr %r24
  %r511 = add i64 %r510, 1
  %r512 = load i64, ptr %r10
  %r513 = icmp slt i64 %r511, %r512
  store i1 %r513, ptr %r506
  br label %sc_end_112
sc_end_112:
  %r514 = load i1, ptr %r506
  store i64 0, ptr %r515
  br i1 %r514, label %if_t_113, label %if_e_114
if_t_113:
  %r516 = load ptr, ptr %r5
  %r517 = load i64, ptr %r24
  %r518 = add i64 %r517, 1
  %r519 = getelementptr inbounds i8, ptr %r516, i64 24
  %r520 = load ptr, ptr %r519
  %r521 = getelementptr inbounds i64, ptr %r520, i64 %r518
  %r522 = load i64, ptr %r521
  %r523 = inttoptr i64 %r522 to ptr
  %r524 = getelementptr inbounds i8, ptr %r523, i64 24
  %r525 = load ptr, ptr %r524
  store ptr %r525, ptr %r526
  call void @bs_inc_rc(ptr %r525)
  %r527 = load ptr, ptr %r5
  %r528 = load i64, ptr %r24
  %r529 = add i64 %r528, 2
  %r530 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r527, i64 %r529)
  store i64 %r530, ptr %r24
  %r531 = call ptr @bs_list_alloc(i64 0)
  store ptr %r531, ptr %r532
  %r534 = load i64, ptr %r24
  %r535 = load i64, ptr %r10
  %r536 = icmp slt i64 %r534, %r535
  store i1 %r536, ptr %r533
  br i1 %r536, label %sc_rhs_116, label %sc_end_117
sc_rhs_116:
  %r537 = load ptr, ptr %r5
  %r538 = load i64, ptr %r24
  %r539 = getelementptr inbounds i8, ptr %r537, i64 24
  %r540 = load ptr, ptr %r539
  %r541 = getelementptr inbounds i64, ptr %r540, i64 %r538
  %r542 = load i64, ptr %r541
  %r543 = inttoptr i64 %r542 to ptr
  %r544 = getelementptr inbounds i8, ptr %r543, i64 24
  %r545 = load ptr, ptr %r544
  %r546 = call i8 @bs_str_eq(ptr %r545, ptr @.str_11)
  %r547 = icmp ne i8 %r546, 0
  store i1 %r547, ptr %r533
  br label %sc_end_117
sc_end_117:
  %r548 = load i1, ptr %r533
  store i64 0, ptr %r549
  br i1 %r548, label %if_t_118, label %if_e_119
if_t_118:
  %r550 = load i64, ptr %r24
  %r551 = add i64 %r550, 1
  store i64 %r551, ptr %r24
  br label %w_c_121
w_c_121:
  %r553 = load i64, ptr %r24
  %r554 = load i64, ptr %r10
  %r555 = icmp slt i64 %r553, %r554
  store i1 %r555, ptr %r552
  br i1 %r555, label %sc_rhs_124, label %sc_end_125
sc_rhs_124:
  %r556 = load ptr, ptr %r5
  %r557 = load i64, ptr %r24
  %r558 = getelementptr inbounds i8, ptr %r556, i64 24
  %r559 = load ptr, ptr %r558
  %r560 = getelementptr inbounds i64, ptr %r559, i64 %r557
  %r561 = load i64, ptr %r560
  %r562 = inttoptr i64 %r561 to ptr
  %r563 = getelementptr inbounds i8, ptr %r562, i64 24
  %r564 = load ptr, ptr %r563
  %r565 = call i8 @bs_str_eq(ptr %r564, ptr @.str_12)
  %r566 = icmp ne i8 %r565, 0
  %r567 = xor i1 %r566, true
  store i1 %r567, ptr %r552
  br label %sc_end_125
sc_end_125:
  %r568 = load i1, ptr %r552
  br i1 %r568, label %w_b_122, label %w_e_123
w_b_122:
  %r570 = load ptr, ptr %r5
  %r571 = load i64, ptr %r24
  %r572 = getelementptr inbounds i8, ptr %r570, i64 24
  %r573 = load ptr, ptr %r572
  %r574 = getelementptr inbounds i64, ptr %r573, i64 %r571
  %r575 = load i64, ptr %r574
  %r576 = inttoptr i64 %r575 to ptr
  %r577 = getelementptr inbounds i8, ptr %r576, i64 24
  %r578 = load ptr, ptr %r577
  %r579 = call i8 @bs_str_eq(ptr %r578, ptr @.str_19)
  %r580 = icmp ne i8 %r579, 0
  %r581 = xor i1 %r580, true
  store i1 %r581, ptr %r569
  br i1 %r581, label %sc_rhs_126, label %sc_end_127
sc_rhs_126:
  %r582 = load ptr, ptr %r5
  %r583 = load i64, ptr %r24
  %r584 = getelementptr inbounds i8, ptr %r582, i64 24
  %r585 = load ptr, ptr %r584
  %r586 = getelementptr inbounds i64, ptr %r585, i64 %r583
  %r587 = load i64, ptr %r586
  %r588 = inttoptr i64 %r587 to ptr
  %r589 = getelementptr inbounds i8, ptr %r588, i64 24
  %r590 = load ptr, ptr %r589
  %r591 = call i8 @bs_str_eq(ptr %r590, ptr @.str_1)
  %r592 = icmp ne i8 %r591, 0
  %r593 = xor i1 %r592, true
  store i1 %r593, ptr %r569
  br label %sc_end_127
sc_end_127:
  %r594 = load i1, ptr %r569
  store i64 0, ptr %r595
  br i1 %r594, label %if_t_128, label %if_e_129
if_t_128:
  %r596 = load ptr, ptr %r532
  %r597 = load ptr, ptr %r5
  %r598 = load i64, ptr %r24
  %r599 = getelementptr inbounds i8, ptr %r597, i64 24
  %r600 = load ptr, ptr %r599
  %r601 = getelementptr inbounds i64, ptr %r600, i64 %r598
  %r602 = load i64, ptr %r601
  %r603 = inttoptr i64 %r602 to ptr
  %r604 = getelementptr inbounds i8, ptr %r603, i64 24
  %r605 = load ptr, ptr %r604
  call void @bs_inc_rc(ptr %r605)
  %r606 = ptrtoint ptr %r605 to i64
  %r607 = call ptr @bs_list_push(ptr %r596, i64 %r606)
  store ptr %r607, ptr %r532
  store i64 0, ptr %r595
  br label %if_x_130
if_e_129:
  br label %if_x_130
if_x_130:
  %r608 = load i64, ptr %r595
  %r609 = load i64, ptr %r24
  %r610 = add i64 %r609, 1
  store i64 %r610, ptr %r24
  br label %w_c_121
w_e_123:
  %r612 = load i64, ptr %r24
  %r613 = load i64, ptr %r10
  %r614 = icmp slt i64 %r612, %r613
  store i1 %r614, ptr %r611
  br i1 %r614, label %sc_rhs_131, label %sc_end_132
sc_rhs_131:
  %r615 = load ptr, ptr %r5
  %r616 = load i64, ptr %r24
  %r617 = getelementptr inbounds i8, ptr %r615, i64 24
  %r618 = load ptr, ptr %r617
  %r619 = getelementptr inbounds i64, ptr %r618, i64 %r616
  %r620 = load i64, ptr %r619
  %r621 = inttoptr i64 %r620 to ptr
  %r622 = getelementptr inbounds i8, ptr %r621, i64 24
  %r623 = load ptr, ptr %r622
  %r624 = call i8 @bs_str_eq(ptr %r623, ptr @.str_12)
  %r625 = icmp ne i8 %r624, 0
  store i1 %r625, ptr %r611
  br label %sc_end_132
sc_end_132:
  %r626 = load i1, ptr %r611
  store i64 0, ptr %r627
  br i1 %r626, label %if_t_133, label %if_e_134
if_t_133:
  %r628 = load i64, ptr %r24
  %r629 = add i64 %r628, 1
  store i64 %r629, ptr %r24
  store i64 0, ptr %r627
  br label %if_x_135
if_e_134:
  br label %if_x_135
if_x_135:
  %r630 = load i64, ptr %r627
  %r631 = load ptr, ptr %r5
  %r632 = load i64, ptr %r24
  %r633 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r631, i64 %r632)
  store i64 %r633, ptr %r24
  store i64 0, ptr %r549
  br label %if_x_120
if_e_119:
  br label %if_x_120
if_x_120:
  %r634 = load i64, ptr %r549
  %r636 = load i64, ptr %r24
  %r637 = load i64, ptr %r10
  %r638 = icmp slt i64 %r636, %r637
  store i1 %r638, ptr %r635
  br i1 %r638, label %sc_rhs_136, label %sc_end_137
sc_rhs_136:
  %r639 = load ptr, ptr %r5
  %r640 = load i64, ptr %r24
  %r641 = getelementptr inbounds i8, ptr %r639, i64 24
  %r642 = load ptr, ptr %r641
  %r643 = getelementptr inbounds i64, ptr %r642, i64 %r640
  %r644 = load i64, ptr %r643
  %r645 = inttoptr i64 %r644 to ptr
  %r646 = getelementptr inbounds i8, ptr %r645, i64 24
  %r647 = load ptr, ptr %r646
  %r648 = call i8 @bs_str_eq(ptr %r647, ptr @.str_23)
  %r649 = icmp ne i8 %r648, 0
  store i1 %r649, ptr %r635
  br label %sc_end_137
sc_end_137:
  %r650 = load i1, ptr %r635
  store i64 0, ptr %r651
  br i1 %r650, label %if_t_138, label %if_e_139
if_t_138:
  %r652 = load i64, ptr %r24
  %r653 = add i64 %r652, 1
  store i64 %r653, ptr %r24
  store i64 0, ptr %r651
  br label %if_x_140
if_e_139:
  br label %if_x_140
if_x_140:
  %r654 = load i64, ptr %r651
  %r655 = call ptr @bs_list_alloc(i64 0)
  store ptr %r655, ptr %r656
  br label %w_c_141
w_c_141:
  %r657 = load i64, ptr %r24
  %r658 = load i64, ptr %r10
  %r659 = icmp slt i64 %r657, %r658
  br i1 %r659, label %w_b_142, label %w_e_143
w_b_142:
  %r660 = load ptr, ptr %r5
  %r661 = load i64, ptr %r24
  %r662 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r660, i64 %r661)
  store i64 %r662, ptr %r24
  %r664 = load i64, ptr %r24
  %r665 = load i64, ptr %r10
  %r666 = icmp sge i64 %r664, %r665
  store i1 %r666, ptr %r663
  br i1 %r666, label %sc_end_145, label %sc_rhs_144
sc_rhs_144:
  %r667 = load ptr, ptr %r5
  %r668 = load i64, ptr %r24
  %r669 = getelementptr inbounds i8, ptr %r667, i64 24
  %r670 = load ptr, ptr %r669
  %r671 = getelementptr inbounds i64, ptr %r670, i64 %r668
  %r672 = load i64, ptr %r671
  %r673 = inttoptr i64 %r672 to ptr
  %r674 = getelementptr inbounds i8, ptr %r673, i64 24
  %r675 = load ptr, ptr %r674
  %r676 = call i8 @bs_str_eq(ptr %r675, ptr @.str_24)
  %r677 = icmp ne i8 %r676, 0
  store i1 %r677, ptr %r663
  br label %sc_end_145
sc_end_145:
  %r678 = load i1, ptr %r663
  store i64 0, ptr %r679
  br i1 %r678, label %if_t_146, label %if_e_147
if_t_146:
  br label %w_e_143
if_e_147:
  br label %if_x_148
if_x_148:
  %r680 = load i64, ptr %r679
  %r681 = load ptr, ptr %r5
  %r682 = load i64, ptr %r24
  %r683 = getelementptr inbounds i8, ptr %r681, i64 24
  %r684 = load ptr, ptr %r683
  %r685 = getelementptr inbounds i64, ptr %r684, i64 %r682
  %r686 = load i64, ptr %r685
  %r687 = inttoptr i64 %r686 to ptr
  %r688 = getelementptr inbounds i8, ptr %r687, i64 24
  %r689 = load ptr, ptr %r688
  store ptr %r689, ptr %r690
  call void @bs_inc_rc(ptr %r689)
  %r691 = load i64, ptr %r24
  %r692 = add i64 %r691, 1
  store i64 %r692, ptr %r24
  %r694 = load i64, ptr %r24
  %r695 = load i64, ptr %r10
  %r696 = icmp slt i64 %r694, %r695
  store i1 %r696, ptr %r693
  br i1 %r696, label %sc_rhs_149, label %sc_end_150
sc_rhs_149:
  %r697 = load ptr, ptr %r5
  %r698 = load i64, ptr %r24
  %r699 = getelementptr inbounds i8, ptr %r697, i64 24
  %r700 = load ptr, ptr %r699
  %r701 = getelementptr inbounds i64, ptr %r700, i64 %r698
  %r702 = load i64, ptr %r701
  %r703 = inttoptr i64 %r702 to ptr
  %r704 = getelementptr inbounds i8, ptr %r703, i64 24
  %r705 = load ptr, ptr %r704
  %r706 = call i8 @bs_str_eq(ptr %r705, ptr @.str_29)
  %r707 = icmp ne i8 %r706, 0
  store i1 %r707, ptr %r693
  br label %sc_end_150
sc_end_150:
  %r708 = load i1, ptr %r693
  store i64 0, ptr %r709
  br i1 %r708, label %if_t_151, label %if_e_152
if_t_151:
  %r710 = load i64, ptr %r24
  %r711 = add i64 %r710, 1
  store i64 %r711, ptr %r24
  store i64 0, ptr %r709
  br label %if_x_153
if_e_152:
  br label %if_x_153
if_x_153:
  %r712 = load i64, ptr %r709
  %r713 = load ptr, ptr %r5
  %r714 = load i64, ptr %r24
  %r715 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r713, i64 %r714)
  store ptr %r715, ptr %r716
  %r717 = load ptr, ptr %r656
  %r718 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r719 = load ptr, ptr %r690
  call void @bs_inc_rc(ptr %r719)
  %r720 = getelementptr inbounds i8, ptr %r718, i64 16
  store ptr %r719, ptr %r720
  %r721 = load ptr, ptr %r716
  %r722 = getelementptr inbounds i8, ptr %r721, i64 16
  %r723 = load ptr, ptr %r722
  call void @bs_inc_rc(ptr %r723)
  %r724 = getelementptr inbounds i8, ptr %r718, i64 24
  store ptr %r723, ptr %r724
  call void @bs_inc_rc(ptr %r718)
  %r725 = ptrtoint ptr %r718 to i64
  %r726 = call ptr @bs_list_push(ptr %r717, i64 %r725)
  store ptr %r726, ptr %r656
  %r727 = load ptr, ptr %r5
  %r728 = load ptr, ptr %r716
  %r729 = getelementptr inbounds i8, ptr %r728, i64 24
  %r730 = load i64, ptr %r729
  %r731 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r727, i64 %r730)
  store i64 %r731, ptr %r24
  %r733 = load i64, ptr %r24
  %r734 = load i64, ptr %r10
  %r735 = icmp slt i64 %r733, %r734
  store i1 %r735, ptr %r732
  br i1 %r735, label %sc_rhs_154, label %sc_end_155
sc_rhs_154:
  %r736 = load ptr, ptr %r5
  %r737 = load i64, ptr %r24
  %r738 = getelementptr inbounds i8, ptr %r736, i64 24
  %r739 = load ptr, ptr %r738
  %r740 = getelementptr inbounds i64, ptr %r739, i64 %r737
  %r741 = load i64, ptr %r740
  %r742 = inttoptr i64 %r741 to ptr
  %r743 = getelementptr inbounds i8, ptr %r742, i64 24
  %r744 = load ptr, ptr %r743
  %r745 = call i8 @bs_str_eq(ptr %r744, ptr @.str_19)
  %r746 = icmp ne i8 %r745, 0
  store i1 %r746, ptr %r732
  br label %sc_end_155
sc_end_155:
  %r747 = load i1, ptr %r732
  store i64 0, ptr %r748
  br i1 %r747, label %if_t_156, label %if_e_157
if_t_156:
  %r749 = load i64, ptr %r24
  %r750 = add i64 %r749, 1
  store i64 %r750, ptr %r24
  store i64 0, ptr %r748
  br label %if_x_158
if_e_157:
  br label %if_x_158
if_x_158:
  %r751 = load i64, ptr %r748
  %r752 = load ptr, ptr %r716
  call void @bs_dec_rc(ptr %r752)
  %r753 = load ptr, ptr %r690
  call void @bs_dec_rc(ptr %r753)
  br label %w_c_141
w_e_143:
  %r755 = load i64, ptr %r24
  %r756 = load i64, ptr %r10
  %r757 = icmp slt i64 %r755, %r756
  store i1 %r757, ptr %r754
  br i1 %r757, label %sc_rhs_159, label %sc_end_160
sc_rhs_159:
  %r758 = load ptr, ptr %r5
  %r759 = load i64, ptr %r24
  %r760 = getelementptr inbounds i8, ptr %r758, i64 24
  %r761 = load ptr, ptr %r760
  %r762 = getelementptr inbounds i64, ptr %r761, i64 %r759
  %r763 = load i64, ptr %r762
  %r764 = inttoptr i64 %r763 to ptr
  %r765 = getelementptr inbounds i8, ptr %r764, i64 24
  %r766 = load ptr, ptr %r765
  %r767 = call i8 @bs_str_eq(ptr %r766, ptr @.str_24)
  %r768 = icmp ne i8 %r767, 0
  store i1 %r768, ptr %r754
  br label %sc_end_160
sc_end_160:
  %r769 = load i1, ptr %r754
  store i64 0, ptr %r770
  br i1 %r769, label %if_t_161, label %if_e_162
if_t_161:
  %r771 = load i64, ptr %r24
  %r772 = add i64 %r771, 1
  store i64 %r772, ptr %r24
  store i64 0, ptr %r770
  br label %if_x_163
if_e_162:
  br label %if_x_163
if_x_163:
  %r773 = load i64, ptr %r770
  %r774 = load ptr, ptr %r17
  %r775 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r776 = load i1, ptr %r483
  %r777 = getelementptr inbounds i8, ptr %r775, i64 16
  store i1 %r776, ptr %r777
  %r778 = load ptr, ptr %r526
  call void @bs_inc_rc(ptr %r778)
  %r779 = getelementptr inbounds i8, ptr %r775, i64 24
  store ptr %r778, ptr %r779
  %r780 = load ptr, ptr %r532
  call void @bs_inc_rc(ptr %r780)
  %r781 = getelementptr inbounds i8, ptr %r775, i64 32
  store ptr %r780, ptr %r781
  %r782 = load ptr, ptr %r656
  call void @bs_inc_rc(ptr %r782)
  %r783 = getelementptr inbounds i8, ptr %r775, i64 40
  store ptr %r782, ptr %r783
  call void @bs_inc_rc(ptr %r775)
  %r784 = ptrtoint ptr %r775 to i64
  %r785 = call ptr @bs_list_push(ptr %r774, i64 %r784)
  store ptr %r785, ptr %r17
  br label %w_c_1
if_e_114:
  br label %if_x_115
if_x_115:
  %r786 = load i64, ptr %r515
  %r788 = load ptr, ptr %r505
  %r789 = call i8 @bs_str_eq(ptr %r788, ptr @.str_66)
  %r790 = icmp ne i8 %r789, 0
  store i1 %r790, ptr %r787
  br i1 %r790, label %sc_rhs_164, label %sc_end_165
sc_rhs_164:
  %r791 = load i64, ptr %r24
  %r792 = add i64 %r791, 1
  %r793 = load i64, ptr %r10
  %r794 = icmp slt i64 %r792, %r793
  store i1 %r794, ptr %r787
  br label %sc_end_165
sc_end_165:
  %r795 = load i1, ptr %r787
  store i64 0, ptr %r796
  br i1 %r795, label %if_t_166, label %if_e_167
if_t_166:
  %r797 = load ptr, ptr %r5
  %r798 = load i64, ptr %r24
  %r799 = add i64 %r798, 1
  %r800 = getelementptr inbounds i8, ptr %r797, i64 24
  %r801 = load ptr, ptr %r800
  %r802 = getelementptr inbounds i64, ptr %r801, i64 %r799
  %r803 = load i64, ptr %r802
  %r804 = inttoptr i64 %r803 to ptr
  %r805 = getelementptr inbounds i8, ptr %r804, i64 24
  %r806 = load ptr, ptr %r805
  store ptr %r806, ptr %r807
  call void @bs_inc_rc(ptr %r806)
  %r808 = load ptr, ptr %r5
  %r809 = load i64, ptr %r24
  %r810 = add i64 %r809, 2
  %r811 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r808, i64 %r810)
  store i64 %r811, ptr %r24
  %r812 = call ptr @bs_list_alloc(i64 0)
  store ptr %r812, ptr %r813
  %r815 = load i64, ptr %r24
  %r816 = load i64, ptr %r10
  %r817 = icmp slt i64 %r815, %r816
  store i1 %r817, ptr %r814
  br i1 %r817, label %sc_rhs_169, label %sc_end_170
sc_rhs_169:
  %r818 = load ptr, ptr %r5
  %r819 = load i64, ptr %r24
  %r820 = getelementptr inbounds i8, ptr %r818, i64 24
  %r821 = load ptr, ptr %r820
  %r822 = getelementptr inbounds i64, ptr %r821, i64 %r819
  %r823 = load i64, ptr %r822
  %r824 = inttoptr i64 %r823 to ptr
  %r825 = getelementptr inbounds i8, ptr %r824, i64 24
  %r826 = load ptr, ptr %r825
  %r827 = call i8 @bs_str_eq(ptr %r826, ptr @.str_11)
  %r828 = icmp ne i8 %r827, 0
  store i1 %r828, ptr %r814
  br label %sc_end_170
sc_end_170:
  %r829 = load i1, ptr %r814
  store i64 0, ptr %r830
  br i1 %r829, label %if_t_171, label %if_e_172
if_t_171:
  %r831 = load i64, ptr %r24
  %r832 = add i64 %r831, 1
  store i64 %r832, ptr %r24
  br label %w_c_174
w_c_174:
  %r834 = load i64, ptr %r24
  %r835 = load i64, ptr %r10
  %r836 = icmp slt i64 %r834, %r835
  store i1 %r836, ptr %r833
  br i1 %r836, label %sc_rhs_177, label %sc_end_178
sc_rhs_177:
  %r837 = load ptr, ptr %r5
  %r838 = load i64, ptr %r24
  %r839 = getelementptr inbounds i8, ptr %r837, i64 24
  %r840 = load ptr, ptr %r839
  %r841 = getelementptr inbounds i64, ptr %r840, i64 %r838
  %r842 = load i64, ptr %r841
  %r843 = inttoptr i64 %r842 to ptr
  %r844 = getelementptr inbounds i8, ptr %r843, i64 24
  %r845 = load ptr, ptr %r844
  %r846 = call i8 @bs_str_eq(ptr %r845, ptr @.str_12)
  %r847 = icmp ne i8 %r846, 0
  %r848 = xor i1 %r847, true
  store i1 %r848, ptr %r833
  br label %sc_end_178
sc_end_178:
  %r849 = load i1, ptr %r833
  br i1 %r849, label %w_b_175, label %w_e_176
w_b_175:
  %r851 = load ptr, ptr %r5
  %r852 = load i64, ptr %r24
  %r853 = getelementptr inbounds i8, ptr %r851, i64 24
  %r854 = load ptr, ptr %r853
  %r855 = getelementptr inbounds i64, ptr %r854, i64 %r852
  %r856 = load i64, ptr %r855
  %r857 = inttoptr i64 %r856 to ptr
  %r858 = getelementptr inbounds i8, ptr %r857, i64 24
  %r859 = load ptr, ptr %r858
  %r860 = call i8 @bs_str_eq(ptr %r859, ptr @.str_19)
  %r861 = icmp ne i8 %r860, 0
  %r862 = xor i1 %r861, true
  store i1 %r862, ptr %r850
  br i1 %r862, label %sc_rhs_179, label %sc_end_180
sc_rhs_179:
  %r863 = load ptr, ptr %r5
  %r864 = load i64, ptr %r24
  %r865 = getelementptr inbounds i8, ptr %r863, i64 24
  %r866 = load ptr, ptr %r865
  %r867 = getelementptr inbounds i64, ptr %r866, i64 %r864
  %r868 = load i64, ptr %r867
  %r869 = inttoptr i64 %r868 to ptr
  %r870 = getelementptr inbounds i8, ptr %r869, i64 24
  %r871 = load ptr, ptr %r870
  %r872 = call i8 @bs_str_eq(ptr %r871, ptr @.str_1)
  %r873 = icmp ne i8 %r872, 0
  %r874 = xor i1 %r873, true
  store i1 %r874, ptr %r850
  br label %sc_end_180
sc_end_180:
  %r875 = load i1, ptr %r850
  store i64 0, ptr %r876
  br i1 %r875, label %if_t_181, label %if_e_182
if_t_181:
  %r877 = load ptr, ptr %r813
  %r878 = load ptr, ptr %r5
  %r879 = load i64, ptr %r24
  %r880 = getelementptr inbounds i8, ptr %r878, i64 24
  %r881 = load ptr, ptr %r880
  %r882 = getelementptr inbounds i64, ptr %r881, i64 %r879
  %r883 = load i64, ptr %r882
  %r884 = inttoptr i64 %r883 to ptr
  %r885 = getelementptr inbounds i8, ptr %r884, i64 24
  %r886 = load ptr, ptr %r885
  call void @bs_inc_rc(ptr %r886)
  %r887 = ptrtoint ptr %r886 to i64
  %r888 = call ptr @bs_list_push(ptr %r877, i64 %r887)
  store ptr %r888, ptr %r813
  store i64 0, ptr %r876
  br label %if_x_183
if_e_182:
  br label %if_x_183
if_x_183:
  %r889 = load i64, ptr %r876
  %r890 = load i64, ptr %r24
  %r891 = add i64 %r890, 1
  store i64 %r891, ptr %r24
  br label %w_c_174
w_e_176:
  %r893 = load i64, ptr %r24
  %r894 = load i64, ptr %r10
  %r895 = icmp slt i64 %r893, %r894
  store i1 %r895, ptr %r892
  br i1 %r895, label %sc_rhs_184, label %sc_end_185
sc_rhs_184:
  %r896 = load ptr, ptr %r5
  %r897 = load i64, ptr %r24
  %r898 = getelementptr inbounds i8, ptr %r896, i64 24
  %r899 = load ptr, ptr %r898
  %r900 = getelementptr inbounds i64, ptr %r899, i64 %r897
  %r901 = load i64, ptr %r900
  %r902 = inttoptr i64 %r901 to ptr
  %r903 = getelementptr inbounds i8, ptr %r902, i64 24
  %r904 = load ptr, ptr %r903
  %r905 = call i8 @bs_str_eq(ptr %r904, ptr @.str_12)
  %r906 = icmp ne i8 %r905, 0
  store i1 %r906, ptr %r892
  br label %sc_end_185
sc_end_185:
  %r907 = load i1, ptr %r892
  store i64 0, ptr %r908
  br i1 %r907, label %if_t_186, label %if_e_187
if_t_186:
  %r909 = load i64, ptr %r24
  %r910 = add i64 %r909, 1
  store i64 %r910, ptr %r24
  store i64 0, ptr %r908
  br label %if_x_188
if_e_187:
  br label %if_x_188
if_x_188:
  %r911 = load i64, ptr %r908
  %r912 = load ptr, ptr %r5
  %r913 = load i64, ptr %r24
  %r914 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r912, i64 %r913)
  store i64 %r914, ptr %r24
  store i64 0, ptr %r830
  br label %if_x_173
if_e_172:
  br label %if_x_173
if_x_173:
  %r915 = load i64, ptr %r830
  %r917 = load i64, ptr %r24
  %r918 = load i64, ptr %r10
  %r919 = icmp slt i64 %r917, %r918
  store i1 %r919, ptr %r916
  br i1 %r919, label %sc_rhs_189, label %sc_end_190
sc_rhs_189:
  %r920 = load ptr, ptr %r5
  %r921 = load i64, ptr %r24
  %r922 = getelementptr inbounds i8, ptr %r920, i64 24
  %r923 = load ptr, ptr %r922
  %r924 = getelementptr inbounds i64, ptr %r923, i64 %r921
  %r925 = load i64, ptr %r924
  %r926 = inttoptr i64 %r925 to ptr
  %r927 = getelementptr inbounds i8, ptr %r926, i64 24
  %r928 = load ptr, ptr %r927
  %r929 = call i8 @bs_str_eq(ptr %r928, ptr @.str_23)
  %r930 = icmp ne i8 %r929, 0
  store i1 %r930, ptr %r916
  br label %sc_end_190
sc_end_190:
  %r931 = load i1, ptr %r916
  store i64 0, ptr %r932
  br i1 %r931, label %if_t_191, label %if_e_192
if_t_191:
  %r933 = load i64, ptr %r24
  %r934 = add i64 %r933, 1
  store i64 %r934, ptr %r24
  store i64 0, ptr %r932
  br label %if_x_193
if_e_192:
  br label %if_x_193
if_x_193:
  %r935 = load i64, ptr %r932
  %r936 = call ptr @bs_list_alloc(i64 0)
  store ptr %r936, ptr %r937
  br label %w_c_194
w_c_194:
  %r938 = load i64, ptr %r24
  %r939 = load i64, ptr %r10
  %r940 = icmp slt i64 %r938, %r939
  br i1 %r940, label %w_b_195, label %w_e_196
w_b_195:
  %r941 = load ptr, ptr %r5
  %r942 = load i64, ptr %r24
  %r943 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r941, i64 %r942)
  store i64 %r943, ptr %r24
  %r945 = load i64, ptr %r24
  %r946 = load i64, ptr %r10
  %r947 = icmp sge i64 %r945, %r946
  store i1 %r947, ptr %r944
  br i1 %r947, label %sc_end_198, label %sc_rhs_197
sc_rhs_197:
  %r948 = load ptr, ptr %r5
  %r949 = load i64, ptr %r24
  %r950 = getelementptr inbounds i8, ptr %r948, i64 24
  %r951 = load ptr, ptr %r950
  %r952 = getelementptr inbounds i64, ptr %r951, i64 %r949
  %r953 = load i64, ptr %r952
  %r954 = inttoptr i64 %r953 to ptr
  %r955 = getelementptr inbounds i8, ptr %r954, i64 24
  %r956 = load ptr, ptr %r955
  %r957 = call i8 @bs_str_eq(ptr %r956, ptr @.str_24)
  %r958 = icmp ne i8 %r957, 0
  store i1 %r958, ptr %r944
  br label %sc_end_198
sc_end_198:
  %r959 = load i1, ptr %r944
  store i64 0, ptr %r960
  br i1 %r959, label %if_t_199, label %if_e_200
if_t_199:
  br label %w_e_196
if_e_200:
  br label %if_x_201
if_x_201:
  %r961 = load i64, ptr %r960
  %r962 = load ptr, ptr %r5
  %r963 = load i64, ptr %r24
  %r964 = getelementptr inbounds i8, ptr %r962, i64 24
  %r965 = load ptr, ptr %r964
  %r966 = getelementptr inbounds i64, ptr %r965, i64 %r963
  %r967 = load i64, ptr %r966
  %r968 = inttoptr i64 %r967 to ptr
  %r969 = getelementptr inbounds i8, ptr %r968, i64 24
  %r970 = load ptr, ptr %r969
  store ptr %r970, ptr %r971
  call void @bs_inc_rc(ptr %r970)
  %r972 = load i64, ptr %r24
  %r973 = add i64 %r972, 1
  store i64 %r973, ptr %r24
  %r974 = call ptr @bs_list_alloc(i64 0)
  store ptr %r974, ptr %r975
  %r977 = load i64, ptr %r24
  %r978 = load i64, ptr %r10
  %r979 = icmp slt i64 %r977, %r978
  store i1 %r979, ptr %r976
  br i1 %r979, label %sc_rhs_202, label %sc_end_203
sc_rhs_202:
  %r980 = load ptr, ptr %r5
  %r981 = load i64, ptr %r24
  %r982 = getelementptr inbounds i8, ptr %r980, i64 24
  %r983 = load ptr, ptr %r982
  %r984 = getelementptr inbounds i64, ptr %r983, i64 %r981
  %r985 = load i64, ptr %r984
  %r986 = inttoptr i64 %r985 to ptr
  %r987 = getelementptr inbounds i8, ptr %r986, i64 24
  %r988 = load ptr, ptr %r987
  %r989 = call i8 @bs_str_eq(ptr %r988, ptr @.str_9)
  %r990 = icmp ne i8 %r989, 0
  store i1 %r990, ptr %r976
  br label %sc_end_203
sc_end_203:
  %r991 = load i1, ptr %r976
  store i64 0, ptr %r992
  br i1 %r991, label %if_t_204, label %if_e_205
if_t_204:
  %r993 = load ptr, ptr %r5
  %r994 = load i64, ptr %r24
  %r995 = add i64 %r994, 1
  %r996 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r993, i64 %r995)
  store i64 %r996, ptr %r24
  br label %w_c_207
w_c_207:
  %r998 = load i64, ptr %r24
  %r999 = load i64, ptr %r10
  %r1000 = icmp slt i64 %r998, %r999
  store i1 %r1000, ptr %r997
  br i1 %r1000, label %sc_rhs_210, label %sc_end_211
sc_rhs_210:
  %r1001 = load ptr, ptr %r5
  %r1002 = load i64, ptr %r24
  %r1003 = getelementptr inbounds i8, ptr %r1001, i64 24
  %r1004 = load ptr, ptr %r1003
  %r1005 = getelementptr inbounds i64, ptr %r1004, i64 %r1002
  %r1006 = load i64, ptr %r1005
  %r1007 = inttoptr i64 %r1006 to ptr
  %r1008 = getelementptr inbounds i8, ptr %r1007, i64 24
  %r1009 = load ptr, ptr %r1008
  %r1010 = call i8 @bs_str_eq(ptr %r1009, ptr @.str_10)
  %r1011 = icmp ne i8 %r1010, 0
  %r1012 = xor i1 %r1011, true
  store i1 %r1012, ptr %r997
  br label %sc_end_211
sc_end_211:
  %r1013 = load i1, ptr %r997
  br i1 %r1013, label %w_b_208, label %w_e_209
w_b_208:
  %r1014 = load ptr, ptr %r5
  %r1015 = load i64, ptr %r24
  %r1016 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1014, i64 %r1015)
  store ptr %r1016, ptr %r1017
  %r1018 = load ptr, ptr %r975
  %r1019 = load ptr, ptr %r1017
  %r1020 = getelementptr inbounds i8, ptr %r1019, i64 16
  %r1021 = load ptr, ptr %r1020
  call void @bs_inc_rc(ptr %r1021)
  %r1022 = ptrtoint ptr %r1021 to i64
  %r1023 = call ptr @bs_list_push(ptr %r1018, i64 %r1022)
  store ptr %r1023, ptr %r975
  %r1024 = load ptr, ptr %r5
  %r1025 = load ptr, ptr %r1017
  %r1026 = getelementptr inbounds i8, ptr %r1025, i64 24
  %r1027 = load i64, ptr %r1026
  %r1028 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1024, i64 %r1027)
  store i64 %r1028, ptr %r24
  %r1030 = load i64, ptr %r24
  %r1031 = load i64, ptr %r10
  %r1032 = icmp slt i64 %r1030, %r1031
  store i1 %r1032, ptr %r1029
  br i1 %r1032, label %sc_rhs_212, label %sc_end_213
sc_rhs_212:
  %r1033 = load ptr, ptr %r5
  %r1034 = load i64, ptr %r24
  %r1035 = getelementptr inbounds i8, ptr %r1033, i64 24
  %r1036 = load ptr, ptr %r1035
  %r1037 = getelementptr inbounds i64, ptr %r1036, i64 %r1034
  %r1038 = load i64, ptr %r1037
  %r1039 = inttoptr i64 %r1038 to ptr
  %r1040 = getelementptr inbounds i8, ptr %r1039, i64 24
  %r1041 = load ptr, ptr %r1040
  %r1042 = call i8 @bs_str_eq(ptr %r1041, ptr @.str_19)
  %r1043 = icmp ne i8 %r1042, 0
  store i1 %r1043, ptr %r1029
  br label %sc_end_213
sc_end_213:
  %r1044 = load i1, ptr %r1029
  store i64 0, ptr %r1045
  br i1 %r1044, label %if_t_214, label %if_e_215
if_t_214:
  %r1046 = load ptr, ptr %r5
  %r1047 = load i64, ptr %r24
  %r1048 = add i64 %r1047, 1
  %r1049 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1046, i64 %r1048)
  store i64 %r1049, ptr %r24
  store i64 0, ptr %r1045
  br label %if_x_216
if_e_215:
  br label %w_e_209
if_x_216:
  %r1050 = load i64, ptr %r1045
  %r1051 = load ptr, ptr %r1017
  call void @bs_dec_rc(ptr %r1051)
  br label %w_c_207
w_e_209:
  %r1053 = load i64, ptr %r24
  %r1054 = load i64, ptr %r10
  %r1055 = icmp slt i64 %r1053, %r1054
  store i1 %r1055, ptr %r1052
  br i1 %r1055, label %sc_rhs_217, label %sc_end_218
sc_rhs_217:
  %r1056 = load ptr, ptr %r5
  %r1057 = load i64, ptr %r24
  %r1058 = getelementptr inbounds i8, ptr %r1056, i64 24
  %r1059 = load ptr, ptr %r1058
  %r1060 = getelementptr inbounds i64, ptr %r1059, i64 %r1057
  %r1061 = load i64, ptr %r1060
  %r1062 = inttoptr i64 %r1061 to ptr
  %r1063 = getelementptr inbounds i8, ptr %r1062, i64 24
  %r1064 = load ptr, ptr %r1063
  %r1065 = call i8 @bs_str_eq(ptr %r1064, ptr @.str_10)
  %r1066 = icmp ne i8 %r1065, 0
  store i1 %r1066, ptr %r1052
  br label %sc_end_218
sc_end_218:
  %r1067 = load i1, ptr %r1052
  store i64 0, ptr %r1068
  br i1 %r1067, label %if_t_219, label %if_e_220
if_t_219:
  %r1069 = load i64, ptr %r24
  %r1070 = add i64 %r1069, 1
  store i64 %r1070, ptr %r24
  store i64 0, ptr %r1068
  br label %if_x_221
if_e_220:
  br label %if_x_221
if_x_221:
  %r1071 = load i64, ptr %r1068
  store i64 %r1071, ptr %r992
  br label %if_x_206
if_e_205:
  br label %if_x_206
if_x_206:
  %r1072 = load i64, ptr %r992
  %r1073 = load ptr, ptr %r937
  %r1074 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1075 = load ptr, ptr %r971
  call void @bs_inc_rc(ptr %r1075)
  %r1076 = getelementptr inbounds i8, ptr %r1074, i64 16
  store ptr %r1075, ptr %r1076
  %r1077 = load ptr, ptr %r975
  call void @bs_inc_rc(ptr %r1077)
  %r1078 = getelementptr inbounds i8, ptr %r1074, i64 24
  store ptr %r1077, ptr %r1078
  call void @bs_inc_rc(ptr %r1074)
  %r1079 = ptrtoint ptr %r1074 to i64
  %r1080 = call ptr @bs_list_push(ptr %r1073, i64 %r1079)
  store ptr %r1080, ptr %r937
  %r1081 = load ptr, ptr %r5
  %r1082 = load i64, ptr %r24
  %r1083 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1081, i64 %r1082)
  store i64 %r1083, ptr %r24
  %r1085 = load i64, ptr %r24
  %r1086 = load i64, ptr %r10
  %r1087 = icmp slt i64 %r1085, %r1086
  store i1 %r1087, ptr %r1084
  br i1 %r1087, label %sc_rhs_222, label %sc_end_223
sc_rhs_222:
  %r1088 = load ptr, ptr %r5
  %r1089 = load i64, ptr %r24
  %r1090 = getelementptr inbounds i8, ptr %r1088, i64 24
  %r1091 = load ptr, ptr %r1090
  %r1092 = getelementptr inbounds i64, ptr %r1091, i64 %r1089
  %r1093 = load i64, ptr %r1092
  %r1094 = inttoptr i64 %r1093 to ptr
  %r1095 = getelementptr inbounds i8, ptr %r1094, i64 24
  %r1096 = load ptr, ptr %r1095
  %r1097 = call i8 @bs_str_eq(ptr %r1096, ptr @.str_19)
  %r1098 = icmp ne i8 %r1097, 0
  store i1 %r1098, ptr %r1084
  br label %sc_end_223
sc_end_223:
  %r1099 = load i1, ptr %r1084
  store i64 0, ptr %r1100
  br i1 %r1099, label %if_t_224, label %if_e_225
if_t_224:
  %r1101 = load i64, ptr %r24
  %r1102 = add i64 %r1101, 1
  store i64 %r1102, ptr %r24
  store i64 0, ptr %r1100
  br label %if_x_226
if_e_225:
  br label %if_x_226
if_x_226:
  %r1103 = load i64, ptr %r1100
  %r1104 = load ptr, ptr %r975
  call void @bs_dec_rc(ptr %r1104)
  %r1105 = load ptr, ptr %r971
  call void @bs_dec_rc(ptr %r1105)
  br label %w_c_194
w_e_196:
  %r1107 = load i64, ptr %r24
  %r1108 = load i64, ptr %r10
  %r1109 = icmp slt i64 %r1107, %r1108
  store i1 %r1109, ptr %r1106
  br i1 %r1109, label %sc_rhs_227, label %sc_end_228
sc_rhs_227:
  %r1110 = load ptr, ptr %r5
  %r1111 = load i64, ptr %r24
  %r1112 = getelementptr inbounds i8, ptr %r1110, i64 24
  %r1113 = load ptr, ptr %r1112
  %r1114 = getelementptr inbounds i64, ptr %r1113, i64 %r1111
  %r1115 = load i64, ptr %r1114
  %r1116 = inttoptr i64 %r1115 to ptr
  %r1117 = getelementptr inbounds i8, ptr %r1116, i64 24
  %r1118 = load ptr, ptr %r1117
  %r1119 = call i8 @bs_str_eq(ptr %r1118, ptr @.str_24)
  %r1120 = icmp ne i8 %r1119, 0
  store i1 %r1120, ptr %r1106
  br label %sc_end_228
sc_end_228:
  %r1121 = load i1, ptr %r1106
  store i64 0, ptr %r1122
  br i1 %r1121, label %if_t_229, label %if_e_230
if_t_229:
  %r1123 = load i64, ptr %r24
  %r1124 = add i64 %r1123, 1
  store i64 %r1124, ptr %r24
  store i64 0, ptr %r1122
  br label %if_x_231
if_e_230:
  br label %if_x_231
if_x_231:
  %r1125 = load i64, ptr %r1122
  %r1126 = load ptr, ptr %r19
  %r1127 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1128 = load i1, ptr %r483
  %r1129 = getelementptr inbounds i8, ptr %r1127, i64 16
  store i1 %r1128, ptr %r1129
  %r1130 = load ptr, ptr %r807
  call void @bs_inc_rc(ptr %r1130)
  %r1131 = getelementptr inbounds i8, ptr %r1127, i64 24
  store ptr %r1130, ptr %r1131
  %r1132 = load ptr, ptr %r813
  call void @bs_inc_rc(ptr %r1132)
  %r1133 = getelementptr inbounds i8, ptr %r1127, i64 32
  store ptr %r1132, ptr %r1133
  %r1134 = load ptr, ptr %r937
  call void @bs_inc_rc(ptr %r1134)
  %r1135 = getelementptr inbounds i8, ptr %r1127, i64 40
  store ptr %r1134, ptr %r1135
  call void @bs_inc_rc(ptr %r1127)
  %r1136 = ptrtoint ptr %r1127 to i64
  %r1137 = call ptr @bs_list_push(ptr %r1126, i64 %r1136)
  store ptr %r1137, ptr %r19
  br label %w_c_1
if_e_167:
  br label %if_x_168
if_x_168:
  %r1138 = load i64, ptr %r796
  %r1139 = load ptr, ptr %r505
  %r1140 = call i8 @bs_str_eq(ptr %r1139, ptr @.str_67)
  %r1141 = icmp ne i8 %r1140, 0
  store i64 0, ptr %r1142
  br i1 %r1141, label %if_t_232, label %if_e_233
if_t_232:
  %r1143 = load i64, ptr %r24
  %r1144 = add i64 %r1143, 1
  store i64 %r1144, ptr %r24
  %r1146 = load i64, ptr %r24
  %r1147 = load i64, ptr %r10
  %r1148 = icmp slt i64 %r1146, %r1147
  store i1 %r1148, ptr %r1145
  br i1 %r1148, label %sc_rhs_235, label %sc_end_236
sc_rhs_235:
  %r1150 = load ptr, ptr %r5
  %r1151 = load i64, ptr %r24
  %r1152 = getelementptr inbounds i8, ptr %r1150, i64 24
  %r1153 = load ptr, ptr %r1152
  %r1154 = getelementptr inbounds i64, ptr %r1153, i64 %r1151
  %r1155 = load i64, ptr %r1154
  %r1156 = inttoptr i64 %r1155 to ptr
  %r1157 = getelementptr inbounds i8, ptr %r1156, i64 16
  %r1158 = load ptr, ptr %r1157
  store i1 false, ptr %r1159
  %r1160 = icmp eq ptr %r1158, @.str_68
  br i1 %r1160, label %eqg_s_237, label %eqg_c_238
eqg_s_237:
  store i1 true, ptr %r1159
  br label %eqg_x_240
eqg_c_238:
  %r1161 = icmp eq ptr %r1158, null
  %r1162 = icmp eq ptr @.str_68, null
  %r1163 = or i1 %r1161, %r1162
  br i1 %r1163, label %eqg_x_240, label %eqg_d_239
eqg_d_239:
  %r1164 = getelementptr inbounds i8, ptr %r1158, i64 16
  %r1165 = load i64, ptr %r1164
  %r1166 = getelementptr inbounds i8, ptr @.str_68, i64 16
  %r1167 = load i64, ptr %r1166
  %r1168 = icmp eq i64 %r1165, %r1167
  store i1 %r1168, ptr %r1159
  br label %eqg_x_240
eqg_x_240:
  %r1169 = load i1, ptr %r1159
  store i1 %r1169, ptr %r1149
  br i1 %r1169, label %sc_end_242, label %sc_rhs_241
sc_rhs_241:
  %r1170 = load ptr, ptr %r5
  %r1171 = load i64, ptr %r24
  %r1172 = getelementptr inbounds i8, ptr %r1170, i64 24
  %r1173 = load ptr, ptr %r1172
  %r1174 = getelementptr inbounds i64, ptr %r1173, i64 %r1171
  %r1175 = load i64, ptr %r1174
  %r1176 = inttoptr i64 %r1175 to ptr
  %r1177 = getelementptr inbounds i8, ptr %r1176, i64 24
  %r1178 = load ptr, ptr %r1177
  %r1179 = call i8 @bs_str_eq(ptr %r1178, ptr @.str_69)
  %r1180 = icmp ne i8 %r1179, 0
  store i1 %r1180, ptr %r1149
  br label %sc_end_242
sc_end_242:
  %r1181 = load i1, ptr %r1149
  store i1 %r1181, ptr %r1145
  br label %sc_end_236
sc_end_236:
  %r1182 = load i1, ptr %r1145
  store i64 0, ptr %r1183
  br i1 %r1182, label %if_t_243, label %if_e_244
if_t_243:
  %r1184 = load i64, ptr %r24
  %r1185 = add i64 %r1184, 1
  store i64 %r1185, ptr %r24
  store i64 0, ptr %r1183
  br label %if_x_245
if_e_244:
  br label %if_x_245
if_x_245:
  %r1186 = load i64, ptr %r1183
  %r1188 = load i64, ptr %r24
  %r1189 = load i64, ptr %r10
  %r1190 = icmp slt i64 %r1188, %r1189
  store i1 %r1190, ptr %r1187
  br i1 %r1190, label %sc_rhs_246, label %sc_end_247
sc_rhs_246:
  %r1191 = load ptr, ptr %r5
  %r1192 = load i64, ptr %r24
  %r1193 = getelementptr inbounds i8, ptr %r1191, i64 24
  %r1194 = load ptr, ptr %r1193
  %r1195 = getelementptr inbounds i64, ptr %r1194, i64 %r1192
  %r1196 = load i64, ptr %r1195
  %r1197 = inttoptr i64 %r1196 to ptr
  %r1198 = getelementptr inbounds i8, ptr %r1197, i64 24
  %r1199 = load ptr, ptr %r1198
  %r1200 = call i8 @bs_str_eq(ptr %r1199, ptr @.str_70)
  %r1201 = icmp ne i8 %r1200, 0
  store i1 %r1201, ptr %r1187
  br label %sc_end_247
sc_end_247:
  %r1202 = load i1, ptr %r1187
  store i64 0, ptr %r1203
  br i1 %r1202, label %if_t_248, label %if_e_249
if_t_248:
  %r1204 = load i64, ptr %r24
  %r1205 = add i64 %r1204, 1
  store i64 %r1205, ptr %r24
  %r1206 = load ptr, ptr %r5
  %r1207 = load i64, ptr %r24
  %r1208 = getelementptr inbounds i8, ptr %r1206, i64 24
  %r1209 = load ptr, ptr %r1208
  %r1210 = getelementptr inbounds i64, ptr %r1209, i64 %r1207
  %r1211 = load i64, ptr %r1210
  %r1212 = inttoptr i64 %r1211 to ptr
  %r1213 = getelementptr inbounds i8, ptr %r1212, i64 24
  %r1214 = load ptr, ptr %r1213
  store ptr %r1214, ptr %r1215
  call void @bs_inc_rc(ptr %r1214)
  %r1216 = load i64, ptr %r24
  %r1217 = add i64 %r1216, 1
  store i64 %r1217, ptr %r24
  %r1219 = load i64, ptr %r24
  %r1220 = load i64, ptr %r10
  %r1221 = icmp slt i64 %r1219, %r1220
  store i1 %r1221, ptr %r1218
  br i1 %r1221, label %sc_rhs_251, label %sc_end_252
sc_rhs_251:
  %r1222 = load ptr, ptr %r5
  %r1223 = load i64, ptr %r24
  %r1224 = getelementptr inbounds i8, ptr %r1222, i64 24
  %r1225 = load ptr, ptr %r1224
  %r1226 = getelementptr inbounds i64, ptr %r1225, i64 %r1223
  %r1227 = load i64, ptr %r1226
  %r1228 = inttoptr i64 %r1227 to ptr
  %r1229 = getelementptr inbounds i8, ptr %r1228, i64 24
  %r1230 = load ptr, ptr %r1229
  %r1231 = call i8 @bs_str_eq(ptr %r1230, ptr @.str_9)
  %r1232 = icmp ne i8 %r1231, 0
  store i1 %r1232, ptr %r1218
  br label %sc_end_252
sc_end_252:
  %r1233 = load i1, ptr %r1218
  store i64 0, ptr %r1234
  br i1 %r1233, label %if_t_253, label %if_e_254
if_t_253:
  %r1235 = load i64, ptr %r24
  %r1236 = add i64 %r1235, 1
  store i64 %r1236, ptr %r24
  store i64 0, ptr %r1234
  br label %if_x_255
if_e_254:
  br label %if_x_255
if_x_255:
  %r1237 = load i64, ptr %r1234
  %r1238 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1238, ptr %r1239
  br label %w_c_256
w_c_256:
  %r1240 = load i64, ptr %r24
  %r1241 = load i64, ptr %r10
  %r1242 = icmp slt i64 %r1240, %r1241
  br i1 %r1242, label %w_b_257, label %w_e_258
w_b_257:
  %r1243 = load ptr, ptr %r5
  %r1244 = load i64, ptr %r24
  %r1245 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1243, i64 %r1244)
  store i64 %r1245, ptr %r24
  %r1247 = load i64, ptr %r24
  %r1248 = load i64, ptr %r10
  %r1249 = icmp sge i64 %r1247, %r1248
  store i1 %r1249, ptr %r1246
  br i1 %r1249, label %sc_end_260, label %sc_rhs_259
sc_rhs_259:
  %r1250 = load ptr, ptr %r5
  %r1251 = load i64, ptr %r24
  %r1252 = getelementptr inbounds i8, ptr %r1250, i64 24
  %r1253 = load ptr, ptr %r1252
  %r1254 = getelementptr inbounds i64, ptr %r1253, i64 %r1251
  %r1255 = load i64, ptr %r1254
  %r1256 = inttoptr i64 %r1255 to ptr
  %r1257 = getelementptr inbounds i8, ptr %r1256, i64 24
  %r1258 = load ptr, ptr %r1257
  %r1259 = call i8 @bs_str_eq(ptr %r1258, ptr @.str_10)
  %r1260 = icmp ne i8 %r1259, 0
  store i1 %r1260, ptr %r1246
  br label %sc_end_260
sc_end_260:
  %r1261 = load i1, ptr %r1246
  store i64 0, ptr %r1262
  br i1 %r1261, label %if_t_261, label %if_e_262
if_t_261:
  br label %w_e_258
if_e_262:
  br label %if_x_263
if_x_263:
  %r1263 = load i64, ptr %r1262
  %r1264 = load ptr, ptr %r5
  %r1265 = load i64, ptr %r24
  %r1266 = getelementptr inbounds i8, ptr %r1264, i64 24
  %r1267 = load ptr, ptr %r1266
  %r1268 = getelementptr inbounds i64, ptr %r1267, i64 %r1265
  %r1269 = load i64, ptr %r1268
  %r1270 = inttoptr i64 %r1269 to ptr
  %r1271 = getelementptr inbounds i8, ptr %r1270, i64 24
  %r1272 = load ptr, ptr %r1271
  store ptr %r1272, ptr %r1273
  call void @bs_inc_rc(ptr %r1272)
  %r1274 = load i64, ptr %r24
  %r1275 = add i64 %r1274, 1
  store i64 %r1275, ptr %r24
  %r1277 = load i64, ptr %r24
  %r1278 = load i64, ptr %r10
  %r1279 = icmp slt i64 %r1277, %r1278
  store i1 %r1279, ptr %r1276
  br i1 %r1279, label %sc_rhs_264, label %sc_end_265
sc_rhs_264:
  %r1280 = load ptr, ptr %r5
  %r1281 = load i64, ptr %r24
  %r1282 = getelementptr inbounds i8, ptr %r1280, i64 24
  %r1283 = load ptr, ptr %r1282
  %r1284 = getelementptr inbounds i64, ptr %r1283, i64 %r1281
  %r1285 = load i64, ptr %r1284
  %r1286 = inttoptr i64 %r1285 to ptr
  %r1287 = getelementptr inbounds i8, ptr %r1286, i64 24
  %r1288 = load ptr, ptr %r1287
  %r1289 = call i8 @bs_str_eq(ptr %r1288, ptr @.str_29)
  %r1290 = icmp ne i8 %r1289, 0
  store i1 %r1290, ptr %r1276
  br label %sc_end_265
sc_end_265:
  %r1291 = load i1, ptr %r1276
  store i64 0, ptr %r1292
  br i1 %r1291, label %if_t_266, label %if_e_267
if_t_266:
  %r1293 = load i64, ptr %r24
  %r1294 = add i64 %r1293, 1
  store i64 %r1294, ptr %r24
  store i64 0, ptr %r1292
  br label %if_x_268
if_e_267:
  br label %if_x_268
if_x_268:
  %r1295 = load i64, ptr %r1292
  %r1296 = load ptr, ptr %r5
  %r1297 = load i64, ptr %r24
  %r1298 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1296, i64 %r1297)
  store ptr %r1298, ptr %r1299
  %r1300 = load ptr, ptr %r1239
  %r1301 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1302 = load ptr, ptr %r1273
  call void @bs_inc_rc(ptr %r1302)
  %r1303 = getelementptr inbounds i8, ptr %r1301, i64 16
  store ptr %r1302, ptr %r1303
  %r1304 = load ptr, ptr %r1299
  %r1305 = getelementptr inbounds i8, ptr %r1304, i64 16
  %r1306 = load ptr, ptr %r1305
  call void @bs_inc_rc(ptr %r1306)
  %r1307 = getelementptr inbounds i8, ptr %r1301, i64 24
  store ptr %r1306, ptr %r1307
  call void @bs_inc_rc(ptr %r1301)
  %r1308 = ptrtoint ptr %r1301 to i64
  %r1309 = call ptr @bs_list_push(ptr %r1300, i64 %r1308)
  store ptr %r1309, ptr %r1239
  %r1310 = load ptr, ptr %r5
  %r1311 = load ptr, ptr %r1299
  %r1312 = getelementptr inbounds i8, ptr %r1311, i64 24
  %r1313 = load i64, ptr %r1312
  %r1314 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1310, i64 %r1313)
  store i64 %r1314, ptr %r24
  %r1316 = load i64, ptr %r24
  %r1317 = load i64, ptr %r10
  %r1318 = icmp slt i64 %r1316, %r1317
  store i1 %r1318, ptr %r1315
  br i1 %r1318, label %sc_rhs_269, label %sc_end_270
sc_rhs_269:
  %r1319 = load ptr, ptr %r5
  %r1320 = load i64, ptr %r24
  %r1321 = getelementptr inbounds i8, ptr %r1319, i64 24
  %r1322 = load ptr, ptr %r1321
  %r1323 = getelementptr inbounds i64, ptr %r1322, i64 %r1320
  %r1324 = load i64, ptr %r1323
  %r1325 = inttoptr i64 %r1324 to ptr
  %r1326 = getelementptr inbounds i8, ptr %r1325, i64 24
  %r1327 = load ptr, ptr %r1326
  %r1328 = call i8 @bs_str_eq(ptr %r1327, ptr @.str_19)
  %r1329 = icmp ne i8 %r1328, 0
  store i1 %r1329, ptr %r1315
  br label %sc_end_270
sc_end_270:
  %r1330 = load i1, ptr %r1315
  store i64 0, ptr %r1331
  br i1 %r1330, label %if_t_271, label %if_e_272
if_t_271:
  %r1332 = load i64, ptr %r24
  %r1333 = add i64 %r1332, 1
  store i64 %r1333, ptr %r24
  store i64 0, ptr %r1331
  br label %if_x_273
if_e_272:
  br label %if_x_273
if_x_273:
  %r1334 = load i64, ptr %r1331
  %r1335 = load ptr, ptr %r1299
  call void @bs_dec_rc(ptr %r1335)
  %r1336 = load ptr, ptr %r1273
  call void @bs_dec_rc(ptr %r1336)
  br label %w_c_256
w_e_258:
  %r1338 = load i64, ptr %r24
  %r1339 = load i64, ptr %r10
  %r1340 = icmp slt i64 %r1338, %r1339
  store i1 %r1340, ptr %r1337
  br i1 %r1340, label %sc_rhs_274, label %sc_end_275
sc_rhs_274:
  %r1341 = load ptr, ptr %r5
  %r1342 = load i64, ptr %r24
  %r1343 = getelementptr inbounds i8, ptr %r1341, i64 24
  %r1344 = load ptr, ptr %r1343
  %r1345 = getelementptr inbounds i64, ptr %r1344, i64 %r1342
  %r1346 = load i64, ptr %r1345
  %r1347 = inttoptr i64 %r1346 to ptr
  %r1348 = getelementptr inbounds i8, ptr %r1347, i64 24
  %r1349 = load ptr, ptr %r1348
  %r1350 = call i8 @bs_str_eq(ptr %r1349, ptr @.str_10)
  %r1351 = icmp ne i8 %r1350, 0
  store i1 %r1351, ptr %r1337
  br label %sc_end_275
sc_end_275:
  %r1352 = load i1, ptr %r1337
  store i64 0, ptr %r1353
  br i1 %r1352, label %if_t_276, label %if_e_277
if_t_276:
  %r1354 = load i64, ptr %r24
  %r1355 = add i64 %r1354, 1
  store i64 %r1355, ptr %r24
  store i64 0, ptr %r1353
  br label %if_x_278
if_e_277:
  br label %if_x_278
if_x_278:
  %r1356 = load i64, ptr %r1353
  store ptr @.str_8, ptr %r1357
  %r1359 = load i64, ptr %r24
  %r1360 = load i64, ptr %r10
  %r1361 = icmp slt i64 %r1359, %r1360
  store i1 %r1361, ptr %r1358
  br i1 %r1361, label %sc_rhs_279, label %sc_end_280
sc_rhs_279:
  %r1362 = load ptr, ptr %r5
  %r1363 = load i64, ptr %r24
  %r1364 = getelementptr inbounds i8, ptr %r1362, i64 24
  %r1365 = load ptr, ptr %r1364
  %r1366 = getelementptr inbounds i64, ptr %r1365, i64 %r1363
  %r1367 = load i64, ptr %r1366
  %r1368 = inttoptr i64 %r1367 to ptr
  %r1369 = getelementptr inbounds i8, ptr %r1368, i64 24
  %r1370 = load ptr, ptr %r1369
  %r1371 = call i8 @bs_str_eq(ptr %r1370, ptr @.str_71)
  %r1372 = icmp ne i8 %r1371, 0
  store i1 %r1372, ptr %r1358
  br label %sc_end_280
sc_end_280:
  %r1373 = load i1, ptr %r1358
  store i64 0, ptr %r1374
  br i1 %r1373, label %if_t_281, label %if_e_282
if_t_281:
  %r1375 = load ptr, ptr %r5
  %r1376 = load i64, ptr %r24
  %r1377 = add i64 %r1376, 1
  %r1378 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1375, i64 %r1377)
  store ptr %r1378, ptr %r1379
  %r1380 = load ptr, ptr %r1379
  %r1381 = getelementptr inbounds i8, ptr %r1380, i64 16
  %r1382 = load ptr, ptr %r1381
  call void @bs_inc_rc(ptr %r1382)
  store ptr %r1382, ptr %r1357
  %r1383 = load ptr, ptr %r1379
  %r1384 = getelementptr inbounds i8, ptr %r1383, i64 24
  %r1385 = load i64, ptr %r1384
  store i64 %r1385, ptr %r24
  %r1386 = load ptr, ptr %r1379
  call void @bs_dec_rc(ptr %r1386)
  store i64 0, ptr %r1374
  br label %if_x_283
if_e_282:
  br label %if_x_283
if_x_283:
  %r1387 = load i64, ptr %r1374
  %r1388 = load ptr, ptr %r23
  %r1389 = call ptr @bs_alloc(i32 6, i32 6, i64 48)
  %r1390 = load i1, ptr %r483
  %r1391 = getelementptr inbounds i8, ptr %r1389, i64 16
  store i1 %r1390, ptr %r1391
  %r1392 = load ptr, ptr %r1215
  call void @bs_inc_rc(ptr %r1392)
  %r1393 = getelementptr inbounds i8, ptr %r1389, i64 24
  store ptr %r1392, ptr %r1393
  %r1394 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r1394)
  %r1395 = getelementptr inbounds i8, ptr %r1389, i64 32
  store ptr %r1394, ptr %r1395
  %r1396 = load ptr, ptr %r1239
  call void @bs_inc_rc(ptr %r1396)
  %r1397 = getelementptr inbounds i8, ptr %r1389, i64 40
  store ptr %r1396, ptr %r1397
  %r1398 = load ptr, ptr %r1357
  call void @bs_inc_rc(ptr %r1398)
  %r1399 = getelementptr inbounds i8, ptr %r1389, i64 48
  store ptr %r1398, ptr %r1399
  %r1400 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r1400)
  %r1401 = getelementptr inbounds i8, ptr %r1389, i64 56
  store ptr %r1400, ptr %r1401
  call void @bs_inc_rc(ptr %r1389)
  %r1402 = ptrtoint ptr %r1389 to i64
  %r1403 = call ptr @bs_list_push(ptr %r1388, i64 %r1402)
  store ptr %r1403, ptr %r23
  br label %w_c_1
if_e_249:
  br label %if_x_250
if_x_250:
  %r1404 = load i64, ptr %r1203
  br label %w_c_1
if_e_233:
  br label %if_x_234
if_x_234:
  %r1405 = load i64, ptr %r1142
  %r1407 = load ptr, ptr %r505
  %r1408 = call i8 @bs_str_eq(ptr %r1407, ptr @.str_70)
  %r1409 = icmp ne i8 %r1408, 0
  store i1 %r1409, ptr %r1406
  br i1 %r1409, label %sc_rhs_284, label %sc_end_285
sc_rhs_284:
  %r1410 = load i64, ptr %r24
  %r1411 = add i64 %r1410, 1
  %r1412 = load i64, ptr %r10
  %r1413 = icmp slt i64 %r1411, %r1412
  store i1 %r1413, ptr %r1406
  br label %sc_end_285
sc_end_285:
  %r1414 = load i1, ptr %r1406
  store i64 0, ptr %r1415
  br i1 %r1414, label %if_t_286, label %if_e_287
if_t_286:
  %r1416 = load ptr, ptr %r5
  %r1417 = load i64, ptr %r24
  %r1418 = add i64 %r1417, 1
  %r1419 = getelementptr inbounds i8, ptr %r1416, i64 24
  %r1420 = load ptr, ptr %r1419
  %r1421 = getelementptr inbounds i64, ptr %r1420, i64 %r1418
  %r1422 = load i64, ptr %r1421
  %r1423 = inttoptr i64 %r1422 to ptr
  %r1424 = getelementptr inbounds i8, ptr %r1423, i64 24
  %r1425 = load ptr, ptr %r1424
  store ptr %r1425, ptr %r1426
  call void @bs_inc_rc(ptr %r1425)
  %r1427 = load ptr, ptr %r5
  %r1428 = load i64, ptr %r24
  %r1429 = add i64 %r1428, 2
  %r1430 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1427, i64 %r1429)
  store i64 %r1430, ptr %r24
  %r1431 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1431, ptr %r1432
  %r1434 = load i64, ptr %r24
  %r1435 = load i64, ptr %r10
  %r1436 = icmp slt i64 %r1434, %r1435
  store i1 %r1436, ptr %r1433
  br i1 %r1436, label %sc_rhs_289, label %sc_end_290
sc_rhs_289:
  %r1437 = load ptr, ptr %r5
  %r1438 = load i64, ptr %r24
  %r1439 = getelementptr inbounds i8, ptr %r1437, i64 24
  %r1440 = load ptr, ptr %r1439
  %r1441 = getelementptr inbounds i64, ptr %r1440, i64 %r1438
  %r1442 = load i64, ptr %r1441
  %r1443 = inttoptr i64 %r1442 to ptr
  %r1444 = getelementptr inbounds i8, ptr %r1443, i64 24
  %r1445 = load ptr, ptr %r1444
  %r1446 = call i8 @bs_str_eq(ptr %r1445, ptr @.str_11)
  %r1447 = icmp ne i8 %r1446, 0
  store i1 %r1447, ptr %r1433
  br label %sc_end_290
sc_end_290:
  %r1448 = load i1, ptr %r1433
  store i64 0, ptr %r1449
  br i1 %r1448, label %if_t_291, label %if_e_292
if_t_291:
  %r1450 = load i64, ptr %r24
  %r1451 = add i64 %r1450, 1
  store i64 %r1451, ptr %r24
  br label %w_c_294
w_c_294:
  %r1453 = load i64, ptr %r24
  %r1454 = load i64, ptr %r10
  %r1455 = icmp slt i64 %r1453, %r1454
  store i1 %r1455, ptr %r1452
  br i1 %r1455, label %sc_rhs_297, label %sc_end_298
sc_rhs_297:
  %r1456 = load ptr, ptr %r5
  %r1457 = load i64, ptr %r24
  %r1458 = getelementptr inbounds i8, ptr %r1456, i64 24
  %r1459 = load ptr, ptr %r1458
  %r1460 = getelementptr inbounds i64, ptr %r1459, i64 %r1457
  %r1461 = load i64, ptr %r1460
  %r1462 = inttoptr i64 %r1461 to ptr
  %r1463 = getelementptr inbounds i8, ptr %r1462, i64 24
  %r1464 = load ptr, ptr %r1463
  %r1465 = call i8 @bs_str_eq(ptr %r1464, ptr @.str_12)
  %r1466 = icmp ne i8 %r1465, 0
  %r1467 = xor i1 %r1466, true
  store i1 %r1467, ptr %r1452
  br label %sc_end_298
sc_end_298:
  %r1468 = load i1, ptr %r1452
  br i1 %r1468, label %w_b_295, label %w_e_296
w_b_295:
  %r1470 = load ptr, ptr %r5
  %r1471 = load i64, ptr %r24
  %r1472 = getelementptr inbounds i8, ptr %r1470, i64 24
  %r1473 = load ptr, ptr %r1472
  %r1474 = getelementptr inbounds i64, ptr %r1473, i64 %r1471
  %r1475 = load i64, ptr %r1474
  %r1476 = inttoptr i64 %r1475 to ptr
  %r1477 = getelementptr inbounds i8, ptr %r1476, i64 24
  %r1478 = load ptr, ptr %r1477
  %r1479 = call i8 @bs_str_eq(ptr %r1478, ptr @.str_19)
  %r1480 = icmp ne i8 %r1479, 0
  %r1481 = xor i1 %r1480, true
  store i1 %r1481, ptr %r1469
  br i1 %r1481, label %sc_rhs_299, label %sc_end_300
sc_rhs_299:
  %r1482 = load ptr, ptr %r5
  %r1483 = load i64, ptr %r24
  %r1484 = getelementptr inbounds i8, ptr %r1482, i64 24
  %r1485 = load ptr, ptr %r1484
  %r1486 = getelementptr inbounds i64, ptr %r1485, i64 %r1483
  %r1487 = load i64, ptr %r1486
  %r1488 = inttoptr i64 %r1487 to ptr
  %r1489 = getelementptr inbounds i8, ptr %r1488, i64 24
  %r1490 = load ptr, ptr %r1489
  %r1491 = call i8 @bs_str_eq(ptr %r1490, ptr @.str_1)
  %r1492 = icmp ne i8 %r1491, 0
  %r1493 = xor i1 %r1492, true
  store i1 %r1493, ptr %r1469
  br label %sc_end_300
sc_end_300:
  %r1494 = load i1, ptr %r1469
  store i64 0, ptr %r1495
  br i1 %r1494, label %if_t_301, label %if_e_302
if_t_301:
  %r1496 = load ptr, ptr %r1432
  %r1497 = load ptr, ptr %r5
  %r1498 = load i64, ptr %r24
  %r1499 = getelementptr inbounds i8, ptr %r1497, i64 24
  %r1500 = load ptr, ptr %r1499
  %r1501 = getelementptr inbounds i64, ptr %r1500, i64 %r1498
  %r1502 = load i64, ptr %r1501
  %r1503 = inttoptr i64 %r1502 to ptr
  %r1504 = getelementptr inbounds i8, ptr %r1503, i64 24
  %r1505 = load ptr, ptr %r1504
  call void @bs_inc_rc(ptr %r1505)
  %r1506 = ptrtoint ptr %r1505 to i64
  %r1507 = call ptr @bs_list_push(ptr %r1496, i64 %r1506)
  store ptr %r1507, ptr %r1432
  store i64 0, ptr %r1495
  br label %if_x_303
if_e_302:
  br label %if_x_303
if_x_303:
  %r1508 = load i64, ptr %r1495
  %r1509 = load i64, ptr %r24
  %r1510 = add i64 %r1509, 1
  store i64 %r1510, ptr %r24
  br label %w_c_294
w_e_296:
  %r1512 = load i64, ptr %r24
  %r1513 = load i64, ptr %r10
  %r1514 = icmp slt i64 %r1512, %r1513
  store i1 %r1514, ptr %r1511
  br i1 %r1514, label %sc_rhs_304, label %sc_end_305
sc_rhs_304:
  %r1515 = load ptr, ptr %r5
  %r1516 = load i64, ptr %r24
  %r1517 = getelementptr inbounds i8, ptr %r1515, i64 24
  %r1518 = load ptr, ptr %r1517
  %r1519 = getelementptr inbounds i64, ptr %r1518, i64 %r1516
  %r1520 = load i64, ptr %r1519
  %r1521 = inttoptr i64 %r1520 to ptr
  %r1522 = getelementptr inbounds i8, ptr %r1521, i64 24
  %r1523 = load ptr, ptr %r1522
  %r1524 = call i8 @bs_str_eq(ptr %r1523, ptr @.str_12)
  %r1525 = icmp ne i8 %r1524, 0
  store i1 %r1525, ptr %r1511
  br label %sc_end_305
sc_end_305:
  %r1526 = load i1, ptr %r1511
  store i64 0, ptr %r1527
  br i1 %r1526, label %if_t_306, label %if_e_307
if_t_306:
  %r1528 = load i64, ptr %r24
  %r1529 = add i64 %r1528, 1
  store i64 %r1529, ptr %r24
  store i64 0, ptr %r1527
  br label %if_x_308
if_e_307:
  br label %if_x_308
if_x_308:
  %r1530 = load i64, ptr %r1527
  %r1531 = load ptr, ptr %r5
  %r1532 = load i64, ptr %r24
  %r1533 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1531, i64 %r1532)
  store i64 %r1533, ptr %r24
  store i64 0, ptr %r1449
  br label %if_x_293
if_e_292:
  br label %if_x_293
if_x_293:
  %r1534 = load i64, ptr %r1449
  %r1536 = load i64, ptr %r24
  %r1537 = load i64, ptr %r10
  %r1538 = icmp slt i64 %r1536, %r1537
  store i1 %r1538, ptr %r1535
  br i1 %r1538, label %sc_rhs_309, label %sc_end_310
sc_rhs_309:
  %r1539 = load ptr, ptr %r5
  %r1540 = load i64, ptr %r24
  %r1541 = getelementptr inbounds i8, ptr %r1539, i64 24
  %r1542 = load ptr, ptr %r1541
  %r1543 = getelementptr inbounds i64, ptr %r1542, i64 %r1540
  %r1544 = load i64, ptr %r1543
  %r1545 = inttoptr i64 %r1544 to ptr
  %r1546 = getelementptr inbounds i8, ptr %r1545, i64 24
  %r1547 = load ptr, ptr %r1546
  %r1548 = call i8 @bs_str_eq(ptr %r1547, ptr @.str_9)
  %r1549 = icmp ne i8 %r1548, 0
  store i1 %r1549, ptr %r1535
  br label %sc_end_310
sc_end_310:
  %r1550 = load i1, ptr %r1535
  store i64 0, ptr %r1551
  br i1 %r1550, label %if_t_311, label %if_e_312
if_t_311:
  %r1552 = load i64, ptr %r24
  %r1553 = add i64 %r1552, 1
  store i64 %r1553, ptr %r24
  store i64 0, ptr %r1551
  br label %if_x_313
if_e_312:
  br label %if_x_313
if_x_313:
  %r1554 = load i64, ptr %r1551
  %r1555 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1555, ptr %r1556
  br label %w_c_314
w_c_314:
  %r1557 = load i64, ptr %r24
  %r1558 = load i64, ptr %r10
  %r1559 = icmp slt i64 %r1557, %r1558
  br i1 %r1559, label %w_b_315, label %w_e_316
w_b_315:
  %r1560 = load ptr, ptr %r5
  %r1561 = load i64, ptr %r24
  %r1562 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1560, i64 %r1561)
  store i64 %r1562, ptr %r24
  %r1564 = load i64, ptr %r24
  %r1565 = load i64, ptr %r10
  %r1566 = icmp sge i64 %r1564, %r1565
  store i1 %r1566, ptr %r1563
  br i1 %r1566, label %sc_end_318, label %sc_rhs_317
sc_rhs_317:
  %r1567 = load ptr, ptr %r5
  %r1568 = load i64, ptr %r24
  %r1569 = getelementptr inbounds i8, ptr %r1567, i64 24
  %r1570 = load ptr, ptr %r1569
  %r1571 = getelementptr inbounds i64, ptr %r1570, i64 %r1568
  %r1572 = load i64, ptr %r1571
  %r1573 = inttoptr i64 %r1572 to ptr
  %r1574 = getelementptr inbounds i8, ptr %r1573, i64 24
  %r1575 = load ptr, ptr %r1574
  %r1576 = call i8 @bs_str_eq(ptr %r1575, ptr @.str_10)
  %r1577 = icmp ne i8 %r1576, 0
  store i1 %r1577, ptr %r1563
  br label %sc_end_318
sc_end_318:
  %r1578 = load i1, ptr %r1563
  store i64 0, ptr %r1579
  br i1 %r1578, label %if_t_319, label %if_e_320
if_t_319:
  br label %w_e_316
if_e_320:
  br label %if_x_321
if_x_321:
  %r1580 = load i64, ptr %r1579
  %r1581 = load ptr, ptr %r5
  %r1582 = load i64, ptr %r24
  %r1583 = getelementptr inbounds i8, ptr %r1581, i64 24
  %r1584 = load ptr, ptr %r1583
  %r1585 = getelementptr inbounds i64, ptr %r1584, i64 %r1582
  %r1586 = load i64, ptr %r1585
  %r1587 = inttoptr i64 %r1586 to ptr
  %r1588 = getelementptr inbounds i8, ptr %r1587, i64 24
  %r1589 = load ptr, ptr %r1588
  store ptr %r1589, ptr %r1590
  call void @bs_inc_rc(ptr %r1589)
  %r1591 = load i64, ptr %r24
  %r1592 = add i64 %r1591, 1
  store i64 %r1592, ptr %r24
  %r1594 = load i64, ptr %r24
  %r1595 = load i64, ptr %r10
  %r1596 = icmp slt i64 %r1594, %r1595
  store i1 %r1596, ptr %r1593
  br i1 %r1596, label %sc_rhs_322, label %sc_end_323
sc_rhs_322:
  %r1597 = load ptr, ptr %r5
  %r1598 = load i64, ptr %r24
  %r1599 = getelementptr inbounds i8, ptr %r1597, i64 24
  %r1600 = load ptr, ptr %r1599
  %r1601 = getelementptr inbounds i64, ptr %r1600, i64 %r1598
  %r1602 = load i64, ptr %r1601
  %r1603 = inttoptr i64 %r1602 to ptr
  %r1604 = getelementptr inbounds i8, ptr %r1603, i64 24
  %r1605 = load ptr, ptr %r1604
  %r1606 = call i8 @bs_str_eq(ptr %r1605, ptr @.str_29)
  %r1607 = icmp ne i8 %r1606, 0
  store i1 %r1607, ptr %r1593
  br label %sc_end_323
sc_end_323:
  %r1608 = load i1, ptr %r1593
  store i64 0, ptr %r1609
  br i1 %r1608, label %if_t_324, label %if_e_325
if_t_324:
  %r1610 = load i64, ptr %r24
  %r1611 = add i64 %r1610, 1
  store i64 %r1611, ptr %r24
  store i64 0, ptr %r1609
  br label %if_x_326
if_e_325:
  br label %if_x_326
if_x_326:
  %r1612 = load i64, ptr %r1609
  %r1613 = load ptr, ptr %r5
  %r1614 = load i64, ptr %r24
  %r1615 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1613, i64 %r1614)
  store ptr %r1615, ptr %r1616
  %r1617 = load ptr, ptr %r1556
  %r1618 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1619 = load ptr, ptr %r1590
  call void @bs_inc_rc(ptr %r1619)
  %r1620 = getelementptr inbounds i8, ptr %r1618, i64 16
  store ptr %r1619, ptr %r1620
  %r1621 = load ptr, ptr %r1616
  %r1622 = getelementptr inbounds i8, ptr %r1621, i64 16
  %r1623 = load ptr, ptr %r1622
  call void @bs_inc_rc(ptr %r1623)
  %r1624 = getelementptr inbounds i8, ptr %r1618, i64 24
  store ptr %r1623, ptr %r1624
  call void @bs_inc_rc(ptr %r1618)
  %r1625 = ptrtoint ptr %r1618 to i64
  %r1626 = call ptr @bs_list_push(ptr %r1617, i64 %r1625)
  store ptr %r1626, ptr %r1556
  %r1627 = load ptr, ptr %r5
  %r1628 = load ptr, ptr %r1616
  %r1629 = getelementptr inbounds i8, ptr %r1628, i64 24
  %r1630 = load i64, ptr %r1629
  %r1631 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1627, i64 %r1630)
  store i64 %r1631, ptr %r24
  %r1633 = load i64, ptr %r24
  %r1634 = load i64, ptr %r10
  %r1635 = icmp slt i64 %r1633, %r1634
  store i1 %r1635, ptr %r1632
  br i1 %r1635, label %sc_rhs_327, label %sc_end_328
sc_rhs_327:
  %r1636 = load ptr, ptr %r5
  %r1637 = load i64, ptr %r24
  %r1638 = getelementptr inbounds i8, ptr %r1636, i64 24
  %r1639 = load ptr, ptr %r1638
  %r1640 = getelementptr inbounds i64, ptr %r1639, i64 %r1637
  %r1641 = load i64, ptr %r1640
  %r1642 = inttoptr i64 %r1641 to ptr
  %r1643 = getelementptr inbounds i8, ptr %r1642, i64 24
  %r1644 = load ptr, ptr %r1643
  %r1645 = call i8 @bs_str_eq(ptr %r1644, ptr @.str_19)
  %r1646 = icmp ne i8 %r1645, 0
  store i1 %r1646, ptr %r1632
  br label %sc_end_328
sc_end_328:
  %r1647 = load i1, ptr %r1632
  store i64 0, ptr %r1648
  br i1 %r1647, label %if_t_329, label %if_e_330
if_t_329:
  %r1649 = load i64, ptr %r24
  %r1650 = add i64 %r1649, 1
  store i64 %r1650, ptr %r24
  store i64 0, ptr %r1648
  br label %if_x_331
if_e_330:
  br label %if_x_331
if_x_331:
  %r1651 = load i64, ptr %r1648
  %r1652 = load ptr, ptr %r1616
  call void @bs_dec_rc(ptr %r1652)
  %r1653 = load ptr, ptr %r1590
  call void @bs_dec_rc(ptr %r1653)
  br label %w_c_314
w_e_316:
  %r1655 = load i64, ptr %r24
  %r1656 = load i64, ptr %r10
  %r1657 = icmp slt i64 %r1655, %r1656
  store i1 %r1657, ptr %r1654
  br i1 %r1657, label %sc_rhs_332, label %sc_end_333
sc_rhs_332:
  %r1658 = load ptr, ptr %r5
  %r1659 = load i64, ptr %r24
  %r1660 = getelementptr inbounds i8, ptr %r1658, i64 24
  %r1661 = load ptr, ptr %r1660
  %r1662 = getelementptr inbounds i64, ptr %r1661, i64 %r1659
  %r1663 = load i64, ptr %r1662
  %r1664 = inttoptr i64 %r1663 to ptr
  %r1665 = getelementptr inbounds i8, ptr %r1664, i64 24
  %r1666 = load ptr, ptr %r1665
  %r1667 = call i8 @bs_str_eq(ptr %r1666, ptr @.str_10)
  %r1668 = icmp ne i8 %r1667, 0
  store i1 %r1668, ptr %r1654
  br label %sc_end_333
sc_end_333:
  %r1669 = load i1, ptr %r1654
  store i64 0, ptr %r1670
  br i1 %r1669, label %if_t_334, label %if_e_335
if_t_334:
  %r1671 = load i64, ptr %r24
  %r1672 = add i64 %r1671, 1
  store i64 %r1672, ptr %r24
  store i64 0, ptr %r1670
  br label %if_x_336
if_e_335:
  br label %if_x_336
if_x_336:
  %r1673 = load i64, ptr %r1670
  store ptr @.str_8, ptr %r1674
  %r1675 = load ptr, ptr %r5
  %r1676 = load i64, ptr %r24
  %r1677 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1675, i64 %r1676)
  store i64 %r1677, ptr %r24
  %r1679 = load i64, ptr %r24
  %r1680 = load i64, ptr %r10
  %r1681 = icmp slt i64 %r1679, %r1680
  store i1 %r1681, ptr %r1678
  br i1 %r1681, label %sc_rhs_337, label %sc_end_338
sc_rhs_337:
  %r1682 = load ptr, ptr %r5
  %r1683 = load i64, ptr %r24
  %r1684 = getelementptr inbounds i8, ptr %r1682, i64 24
  %r1685 = load ptr, ptr %r1684
  %r1686 = getelementptr inbounds i64, ptr %r1685, i64 %r1683
  %r1687 = load i64, ptr %r1686
  %r1688 = inttoptr i64 %r1687 to ptr
  %r1689 = getelementptr inbounds i8, ptr %r1688, i64 24
  %r1690 = load ptr, ptr %r1689
  %r1691 = call i8 @bs_str_eq(ptr %r1690, ptr @.str_71)
  %r1692 = icmp ne i8 %r1691, 0
  store i1 %r1692, ptr %r1678
  br label %sc_end_338
sc_end_338:
  %r1693 = load i1, ptr %r1678
  store i64 0, ptr %r1694
  br i1 %r1693, label %if_t_339, label %if_e_340
if_t_339:
  %r1695 = load ptr, ptr %r5
  %r1696 = load i64, ptr %r24
  %r1697 = add i64 %r1696, 1
  %r1698 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1695, i64 %r1697)
  store ptr %r1698, ptr %r1699
  %r1700 = load ptr, ptr %r1699
  %r1701 = getelementptr inbounds i8, ptr %r1700, i64 16
  %r1702 = load ptr, ptr %r1701
  call void @bs_inc_rc(ptr %r1702)
  store ptr %r1702, ptr %r1674
  %r1703 = load ptr, ptr %r1699
  %r1704 = getelementptr inbounds i8, ptr %r1703, i64 24
  %r1705 = load i64, ptr %r1704
  store i64 %r1705, ptr %r24
  %r1706 = load ptr, ptr %r1699
  call void @bs_dec_rc(ptr %r1706)
  store i64 0, ptr %r1694
  br label %if_x_341
if_e_340:
  br label %if_x_341
if_x_341:
  %r1707 = load i64, ptr %r1694
  %r1708 = load ptr, ptr %r5
  %r1709 = load i64, ptr %r24
  %r1710 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r1708, i64 %r1709)
  store ptr %r1710, ptr %r1711
  %r1712 = load ptr, ptr %r21
  %r1713 = call ptr @bs_alloc(i32 6, i32 6, i64 48)
  %r1714 = load i1, ptr %r483
  %r1715 = getelementptr inbounds i8, ptr %r1713, i64 16
  store i1 %r1714, ptr %r1715
  %r1716 = load ptr, ptr %r1426
  call void @bs_inc_rc(ptr %r1716)
  %r1717 = getelementptr inbounds i8, ptr %r1713, i64 24
  store ptr %r1716, ptr %r1717
  %r1718 = load ptr, ptr %r1432
  call void @bs_inc_rc(ptr %r1718)
  %r1719 = getelementptr inbounds i8, ptr %r1713, i64 32
  store ptr %r1718, ptr %r1719
  %r1720 = load ptr, ptr %r1556
  call void @bs_inc_rc(ptr %r1720)
  %r1721 = getelementptr inbounds i8, ptr %r1713, i64 40
  store ptr %r1720, ptr %r1721
  %r1722 = load ptr, ptr %r1674
  call void @bs_inc_rc(ptr %r1722)
  %r1723 = getelementptr inbounds i8, ptr %r1713, i64 48
  store ptr %r1722, ptr %r1723
  %r1724 = load ptr, ptr %r1711
  %r1725 = getelementptr inbounds i8, ptr %r1724, i64 16
  %r1726 = load ptr, ptr %r1725
  call void @bs_inc_rc(ptr %r1726)
  %r1727 = getelementptr inbounds i8, ptr %r1713, i64 56
  store ptr %r1726, ptr %r1727
  call void @bs_inc_rc(ptr %r1713)
  %r1728 = ptrtoint ptr %r1713 to i64
  %r1729 = call ptr @bs_list_push(ptr %r1712, i64 %r1728)
  store ptr %r1729, ptr %r21
  %r1730 = load ptr, ptr %r1711
  %r1731 = getelementptr inbounds i8, ptr %r1730, i64 24
  %r1732 = load i64, ptr %r1731
  store i64 %r1732, ptr %r24
  br label %w_c_1
if_e_287:
  br label %if_x_288
if_x_288:
  %r1733 = load i64, ptr %r1415
  %r1734 = load i64, ptr %r24
  %r1735 = add i64 %r1734, 1
  store i64 %r1735, ptr %r24
  %r1736 = load ptr, ptr %r505
  call void @bs_dec_rc(ptr %r1736)
  %r1737 = load ptr, ptr %r58
  call void @bs_dec_rc(ptr %r1737)
  br label %w_c_1
w_e_3:
  %r1738 = call ptr @bs_alloc(i32 6, i32 9, i64 72)
  %r1739 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r1739)
  %r1740 = getelementptr inbounds i8, ptr %r1738, i64 16
  store ptr %r1739, ptr %r1740
  %r1741 = load i1, ptr %r11
  %r1742 = getelementptr inbounds i8, ptr %r1738, i64 24
  store i1 %r1741, ptr %r1742
  %r1743 = load ptr, ptr %r13
  call void @bs_inc_rc(ptr %r1743)
  %r1744 = getelementptr inbounds i8, ptr %r1738, i64 32
  store ptr %r1743, ptr %r1744
  %r1745 = load ptr, ptr %r15
  call void @bs_inc_rc(ptr %r1745)
  %r1746 = getelementptr inbounds i8, ptr %r1738, i64 40
  store ptr %r1745, ptr %r1746
  %r1747 = load ptr, ptr %r17
  call void @bs_inc_rc(ptr %r1747)
  %r1748 = getelementptr inbounds i8, ptr %r1738, i64 48
  store ptr %r1747, ptr %r1748
  %r1749 = load ptr, ptr %r19
  call void @bs_inc_rc(ptr %r1749)
  %r1750 = getelementptr inbounds i8, ptr %r1738, i64 56
  store ptr %r1749, ptr %r1750
  %r1751 = load ptr, ptr %r21
  call void @bs_inc_rc(ptr %r1751)
  %r1752 = getelementptr inbounds i8, ptr %r1738, i64 64
  store ptr %r1751, ptr %r1752
  %r1753 = load ptr, ptr %r23
  call void @bs_inc_rc(ptr %r1753)
  %r1754 = getelementptr inbounds i8, ptr %r1738, i64 72
  store ptr %r1753, ptr %r1754
  %r1755 = load ptr, ptr %r2
  %r1756 = call ptr @bs_sha256(ptr %r1755)
  call void @bs_inc_rc(ptr %r1756)
  %r1757 = getelementptr inbounds i8, ptr %r1738, i64 80
  store ptr %r1756, ptr %r1757
  %r1758 = load ptr, ptr %r23
  %r1759 = icmp ne ptr %r1758, %r1738
  br i1 %r1759, label %arc_d_342, label %arc_s_343
arc_d_342:
  call void @bs_dec_rc(ptr %r1758)
  br label %arc_s_343
arc_s_343:
  %r1760 = load ptr, ptr %r21
  %r1761 = icmp ne ptr %r1760, %r1738
  br i1 %r1761, label %arc_d_344, label %arc_s_345
arc_d_344:
  call void @bs_dec_rc(ptr %r1760)
  br label %arc_s_345
arc_s_345:
  %r1762 = load ptr, ptr %r19
  %r1763 = icmp ne ptr %r1762, %r1738
  br i1 %r1763, label %arc_d_346, label %arc_s_347
arc_d_346:
  call void @bs_dec_rc(ptr %r1762)
  br label %arc_s_347
arc_s_347:
  %r1764 = load ptr, ptr %r17
  %r1765 = icmp ne ptr %r1764, %r1738
  br i1 %r1765, label %arc_d_348, label %arc_s_349
arc_d_348:
  call void @bs_dec_rc(ptr %r1764)
  br label %arc_s_349
arc_s_349:
  %r1766 = load ptr, ptr %r15
  %r1767 = icmp ne ptr %r1766, %r1738
  br i1 %r1767, label %arc_d_350, label %arc_s_351
arc_d_350:
  call void @bs_dec_rc(ptr %r1766)
  br label %arc_s_351
arc_s_351:
  %r1768 = load ptr, ptr %r13
  %r1769 = icmp ne ptr %r1768, %r1738
  br i1 %r1769, label %arc_d_352, label %arc_s_353
arc_d_352:
  call void @bs_dec_rc(ptr %r1768)
  br label %arc_s_353
arc_s_353:
  %r1770 = load ptr, ptr %r5
  %r1771 = icmp ne ptr %r1770, %r1738
  br i1 %r1771, label %arc_d_354, label %arc_s_355
arc_d_354:
  call void @bs_dec_rc(ptr %r1770)
  br label %arc_s_355
arc_s_355:
  ret ptr %r1738
}

define i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr %arg_src) {
entry:
  %r1 = alloca ptr
  store ptr %arg_src, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr @.str_72, ptr %r2)
  %r4 = getelementptr inbounds i8, ptr %r3, i64 64
  %r5 = load ptr, ptr %r4
  %r6 = getelementptr inbounds i8, ptr %r5, i64 12
  %r7 = load i32, ptr %r6
  %r8 = zext i32 %r7 to i64
  ret i64 %r8
}

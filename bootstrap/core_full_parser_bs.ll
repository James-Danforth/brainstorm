; Brainstorm self-hosted LLVM IR
declare ptr @bs_alloc(i32, i32, i64)
declare void @bs_inc_rc(ptr)
declare void @bs_dec_rc(ptr)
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
declare i64 @bs_str_last_index_of(ptr, ptr)
declare ptr @bs_str_split(ptr, ptr)
declare ptr @bs_str_lines(ptr)
declare ptr @bs_str_to_int(ptr)
declare ptr @bs_int_to_str(i64)
declare ptr @bs_bool_to_str(i8)
declare ptr @bs_float_to_str(double)
declare ptr @bs_bytes_from_str(ptr)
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
declare i64 @bs_simd_dot_i64(ptr, ptr, i64, i64, i64)
declare i64 @bs_simd_dot_i8(ptr, ptr, i64, i64, i64)
declare i64 @bs_simd_sad_u8(ptr, ptr, i64, i64, i64)
declare void @bs_simd_add_i64(ptr, ptr, ptr, i64)
declare i64 @bs_par_num_cpus()
declare ptr @bs_par_map_int(ptr, ptr)
declare ptr @bs_intmap_new()
declare ptr @bs_intmap_set(ptr, i64, i64)
declare ptr @bs_intmap_get(ptr, i64)
declare i8 @bs_intmap_has(ptr, i64)
declare ptr @bs_intmap_remove(ptr, i64)
declare i64 @bs_intmap_len(ptr)
declare ptr @bs_intmap_keys(ptr)
declare ptr @bs_map_new()
declare ptr @bs_map_set(ptr, ptr, i64)
declare ptr @bs_map_remove(ptr, ptr)
declare ptr @bs_map_get(ptr, ptr)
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
declare ptr @bs_proc_exec(ptr, ptr)
declare ptr @bs_http_get(ptr)
declare ptr @bs_http_post_json(ptr, ptr)
declare ptr @bs_http_request_hdrs(ptr, ptr, ptr, ptr)
declare ptr @bs_sha256(ptr)
declare ptr @bs_crypto_hmac_sha256(ptr, ptr)
declare ptr @bs_crypto_random_hex(i64)
declare double @bs_simd_dot_f64(ptr, ptr, i64, i64, i64)
declare double @bs_simd_l2_f64(ptr, ptr, i64, i64, i64)
declare ptr @bs_net_listen(i64)
declare ptr @bs_net_listen_addr(ptr, i64)
declare ptr @bs_net_accept(i64)
declare ptr @bs_net_read(i64, i64)
declare ptr @bs_net_write(i64, ptr)
declare void @bs_net_close(i64)
declare void @bs_todo(ptr)
declare double @llvm.sqrt.f64(double)
declare double @llvm.fabs.f64(double)
declare double @llvm.log.f64(double)
declare double @llvm.log2.f64(double)
declare double @llvm.exp.f64(double)
declare ptr @bs_fn_boundaries_main_bs_join_path(ptr, ptr)
declare ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr, ptr)
declare i64 @bs_main()
declare ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr)
declare ptr @bs_fn_core_bsc_index_bs_search_index_bsc(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_compress(ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_decompress(ptr)
declare ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr)
declare ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr)
declare ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr, ptr, ptr)
declare ptr @bs_fn_core_check_bs_check_modules(ptr, ptr)
declare i1 @bs_fn_core_editor_bs_is_ident_byte(i64)
declare ptr @bs_fn_core_editor_bs_extract_symbol_source(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_put(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_rm(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_rename_in_source(ptr, ptr, ptr)
declare i1 @bs_fn_core_editor_bs_src_contains_ident(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_mod_path_from_rel(ptr)
declare ptr @bs_fn_core_editor_bs_auto_imports_for(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_parse_apply_ops(ptr)
declare ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr)
declare ptr @bs_fn_core_editor_bs_materialize_map_file(ptr)
declare ptr @bs_fn_core_editor_bs_show_symbol_report(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_impact_symbol_report(ptr, ptr)
declare i64 @bs_fn_core_editor_bs_count_callers(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_format_bs_source(ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_toml(ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_core_bs()
declare ptr @bs_fn_core_editor_bs_scaffold_main_bs()
declare ptr @bs_fn_core_graph_bs_render_module_map(ptr)
declare ptr @bs_fn_core_graph_bs_render_project_map(ptr)
declare ptr @bs_fn_core_lexer_bs_tokenize(ptr)
declare i64 @bs_fn_core_lexer_bs_count_tokens(ptr)
declare ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr, ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_policy_ll(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_runtime_decls()
declare ptr @bs_fn_core_manifest_bs_parse_manifest(ptr)
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)
declare ptr @bs_fn_core_parser_bs_parse_module_summary(ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_extract_examples(ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr, ptr, i1)
declare ptr @bs_fn_core_tokens_bs_keyword_kind(ptr)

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
@.str_63 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"pub\00" }, align 8
@.str_64 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"type\00" }, align 8
@.str_65 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"enum\00" }, align 8
@.str_66 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"fn\00" }, align 8
@.str_67 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"->\00" }, align 8
@.str_68 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"test.bs\00" }, align 8

define i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %arg_toks, i64 %arg_pos) {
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

define ptr @bs_fn_core_full_parser_bs_unescape_str_lit(ptr %arg_raw) {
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

define ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %arg_toks, i64 %arg_pos) {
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

define i1 @bs_fn_core_full_parser_bs_is_upper_ident(ptr %arg_s) {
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

define ptr @bs_fn_core_full_parser_bs_parse_primary(ptr %arg_toks, i64 %arg_pos) {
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
  %r333 = alloca ptr
  %r345 = alloca i1
  %r361 = alloca i64
  %r368 = alloca i1
  %r384 = alloca i64
  %r408 = alloca i64
  %r413 = alloca ptr
  %r419 = alloca ptr
  %r425 = alloca i64
  %r427 = alloca ptr
  %r428 = alloca i1
  %r444 = alloca i64
  %r449 = alloca i1
  %r465 = alloca i64
  %r469 = alloca ptr
  %r487 = alloca ptr
  %r531 = alloca i64
  %r536 = alloca ptr
  %r542 = alloca i64
  %r543 = alloca i1
  %r559 = alloca i64
  %r564 = alloca ptr
  %r566 = alloca ptr
  %r573 = alloca i1
  %r589 = alloca i64
  %r592 = alloca ptr
  %r593 = alloca i1
  %r594 = alloca i1
  %r636 = alloca i1
  %r652 = alloca i64
  %r659 = alloca i1
  %r675 = alloca i64
  %r679 = alloca ptr
  %r705 = alloca i1
  %r709 = alloca i1
  %r710 = alloca i1
  %r747 = alloca i64
  %r751 = alloca ptr
  %r791 = alloca ptr
  %r808 = alloca i1
  %r824 = alloca i64
  %r830 = alloca i1
  %r846 = alloca i64
  %r879 = alloca i1
  %r880 = alloca i1
  %r901 = alloca i64
  %r906 = alloca i64
  %r908 = alloca ptr
  %r910 = alloca ptr
  %r911 = alloca i1
  %r936 = alloca ptr
  %r939 = alloca i1
  %r955 = alloca i64
  %r960 = alloca ptr
  %r993 = alloca i1
  %r1009 = alloca i64
  %r1016 = alloca i1
  %r1032 = alloca i64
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
  %r328 = icmp eq i8 %r327, 0
  store i1 %r328, ptr %r314
  br label %sc_end_97
sc_end_97:
  %r329 = load i1, ptr %r314
  br i1 %r329, label %w_b_94, label %w_e_95
w_b_94:
  %r330 = load ptr, ptr %r1
  %r331 = load i64, ptr %r11
  %r332 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r330, i64 %r331)
  store ptr %r332, ptr %r333
  %r334 = load ptr, ptr %r313
  %r335 = load ptr, ptr %r333
  %r336 = getelementptr inbounds i8, ptr %r335, i64 16
  %r337 = load ptr, ptr %r336
  call void @bs_inc_rc(ptr %r337)
  %r338 = ptrtoint ptr %r337 to i64
  %r339 = call ptr @bs_list_push(ptr %r334, i64 %r338)
  store ptr %r339, ptr %r313
  %r340 = load ptr, ptr %r1
  %r341 = load ptr, ptr %r333
  %r342 = getelementptr inbounds i8, ptr %r341, i64 24
  %r343 = load i64, ptr %r342
  %r344 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r340, i64 %r343)
  store i64 %r344, ptr %r11
  %r346 = load i64, ptr %r11
  %r347 = load i64, ptr %r7
  %r348 = icmp slt i64 %r346, %r347
  store i1 %r348, ptr %r345
  br i1 %r348, label %sc_rhs_98, label %sc_end_99
sc_rhs_98:
  %r349 = load ptr, ptr %r1
  %r350 = load i64, ptr %r11
  %r351 = getelementptr inbounds i8, ptr %r349, i64 24
  %r352 = load ptr, ptr %r351
  %r353 = getelementptr inbounds i64, ptr %r352, i64 %r350
  %r354 = load i64, ptr %r353
  %r355 = inttoptr i64 %r354 to ptr
  %r356 = getelementptr inbounds i8, ptr %r355, i64 24
  %r357 = load ptr, ptr %r356
  %r358 = call i8 @bs_str_eq(ptr %r357, ptr @.str_19)
  %r359 = icmp ne i8 %r358, 0
  store i1 %r359, ptr %r345
  br label %sc_end_99
sc_end_99:
  %r360 = load i1, ptr %r345
  store i64 0, ptr %r361
  br i1 %r360, label %if_t_100, label %if_e_101
if_t_100:
  %r362 = load ptr, ptr %r1
  %r363 = load i64, ptr %r11
  %r364 = add i64 %r363, 1
  %r365 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r362, i64 %r364)
  store i64 %r365, ptr %r11
  store i64 0, ptr %r361
  br label %if_x_102
if_e_101:
  br label %w_e_95
if_x_102:
  %r366 = load i64, ptr %r361
  %r367 = load ptr, ptr %r333
  call void @bs_dec_rc(ptr %r367)
  br label %w_c_93
w_e_95:
  %r369 = load i64, ptr %r11
  %r370 = load i64, ptr %r7
  %r371 = icmp slt i64 %r369, %r370
  store i1 %r371, ptr %r368
  br i1 %r371, label %sc_rhs_103, label %sc_end_104
sc_rhs_103:
  %r372 = load ptr, ptr %r1
  %r373 = load i64, ptr %r11
  %r374 = getelementptr inbounds i8, ptr %r372, i64 24
  %r375 = load ptr, ptr %r374
  %r376 = getelementptr inbounds i64, ptr %r375, i64 %r373
  %r377 = load i64, ptr %r376
  %r378 = inttoptr i64 %r377 to ptr
  %r379 = getelementptr inbounds i8, ptr %r378, i64 24
  %r380 = load ptr, ptr %r379
  %r381 = call i8 @bs_str_eq(ptr %r380, ptr @.str_18)
  %r382 = icmp ne i8 %r381, 0
  store i1 %r382, ptr %r368
  br label %sc_end_104
sc_end_104:
  %r383 = load i1, ptr %r368
  store i64 0, ptr %r384
  br i1 %r383, label %if_t_105, label %if_e_106
if_t_105:
  %r385 = load i64, ptr %r11
  %r386 = add i64 %r385, 1
  store i64 %r386, ptr %r11
  store i64 0, ptr %r384
  br label %if_x_107
if_e_106:
  br label %if_x_107
if_x_107:
  %r387 = load i64, ptr %r384
  %r388 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r389 = call ptr @bs_alloc(i32 7, i32 21, i64 16)
  %r390 = getelementptr inbounds i8, ptr %r389, i64 16
  store i64 21, ptr %r390
  %r391 = load ptr, ptr %r313
  call void @bs_inc_rc(ptr %r391)
  %r392 = ptrtoint ptr %r391 to i64
  %r393 = getelementptr inbounds i8, ptr %r389, i64 24
  store i64 %r392, ptr %r393
  call void @bs_inc_rc(ptr %r389)
  %r394 = getelementptr inbounds i8, ptr %r388, i64 16
  store ptr %r389, ptr %r394
  %r395 = load i64, ptr %r11
  %r396 = getelementptr inbounds i8, ptr %r388, i64 24
  store i64 %r395, ptr %r396
  %r397 = load ptr, ptr %r313
  %r398 = icmp ne ptr %r397, %r388
  br i1 %r398, label %arc_d_108, label %arc_s_109
arc_d_108:
  call void @bs_dec_rc(ptr %r397)
  br label %arc_s_109
arc_s_109:
  %r399 = load ptr, ptr %r35
  %r400 = icmp ne ptr %r399, %r388
  br i1 %r400, label %arc_d_110, label %arc_s_111
arc_d_110:
  call void @bs_dec_rc(ptr %r399)
  br label %arc_s_111
arc_s_111:
  %r401 = load ptr, ptr %r31
  %r402 = icmp ne ptr %r401, %r388
  br i1 %r402, label %arc_d_112, label %arc_s_113
arc_d_112:
  call void @bs_dec_rc(ptr %r401)
  br label %arc_s_113
arc_s_113:
  ret ptr %r388
if_e_91:
  br label %if_x_92
if_x_92:
  %r403 = load i64, ptr %r307
  %r404 = inttoptr i64 %r403 to ptr
  %r405 = load ptr, ptr %r35
  %r406 = call i8 @bs_str_eq(ptr %r405, ptr @.str_20)
  %r407 = icmp ne i8 %r406, 0
  store i64 0, ptr %r408
  br i1 %r407, label %if_t_114, label %if_e_115
if_t_114:
  %r409 = load ptr, ptr %r1
  %r410 = load i64, ptr %r11
  %r411 = add i64 %r410, 1
  %r412 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r409, i64 %r411)
  store ptr %r412, ptr %r413
  %r414 = load ptr, ptr %r1
  %r415 = load ptr, ptr %r413
  %r416 = getelementptr inbounds i8, ptr %r415, i64 24
  %r417 = load i64, ptr %r416
  %r418 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r414, i64 %r417)
  store ptr %r418, ptr %r419
  %r420 = load ptr, ptr %r1
  %r421 = load ptr, ptr %r419
  %r422 = getelementptr inbounds i8, ptr %r421, i64 24
  %r423 = load i64, ptr %r422
  %r424 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r420, i64 %r423)
  store i64 %r424, ptr %r425
  %r426 = call ptr @bs_list_alloc(i64 0)
  store ptr %r426, ptr %r427
  %r429 = load i64, ptr %r425
  %r430 = load i64, ptr %r7
  %r431 = icmp slt i64 %r429, %r430
  store i1 %r431, ptr %r428
  br i1 %r431, label %sc_rhs_117, label %sc_end_118
sc_rhs_117:
  %r432 = load ptr, ptr %r1
  %r433 = load i64, ptr %r425
  %r434 = getelementptr inbounds i8, ptr %r432, i64 24
  %r435 = load ptr, ptr %r434
  %r436 = getelementptr inbounds i64, ptr %r435, i64 %r433
  %r437 = load i64, ptr %r436
  %r438 = inttoptr i64 %r437 to ptr
  %r439 = getelementptr inbounds i8, ptr %r438, i64 24
  %r440 = load ptr, ptr %r439
  %r441 = call i8 @bs_str_eq(ptr %r440, ptr @.str_21)
  %r442 = icmp ne i8 %r441, 0
  store i1 %r442, ptr %r428
  br label %sc_end_118
sc_end_118:
  %r443 = load i1, ptr %r428
  store i64 0, ptr %r444
  br i1 %r443, label %if_t_119, label %if_e_120
if_t_119:
  %r445 = load ptr, ptr %r1
  %r446 = load i64, ptr %r425
  %r447 = add i64 %r446, 1
  %r448 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r445, i64 %r447)
  store i64 %r448, ptr %r425
  %r450 = load i64, ptr %r425
  %r451 = load i64, ptr %r7
  %r452 = icmp slt i64 %r450, %r451
  store i1 %r452, ptr %r449
  br i1 %r452, label %sc_rhs_122, label %sc_end_123
sc_rhs_122:
  %r453 = load ptr, ptr %r1
  %r454 = load i64, ptr %r425
  %r455 = getelementptr inbounds i8, ptr %r453, i64 24
  %r456 = load ptr, ptr %r455
  %r457 = getelementptr inbounds i64, ptr %r456, i64 %r454
  %r458 = load i64, ptr %r457
  %r459 = inttoptr i64 %r458 to ptr
  %r460 = getelementptr inbounds i8, ptr %r459, i64 24
  %r461 = load ptr, ptr %r460
  %r462 = call i8 @bs_str_eq(ptr %r461, ptr @.str_20)
  %r463 = icmp ne i8 %r462, 0
  store i1 %r463, ptr %r449
  br label %sc_end_123
sc_end_123:
  %r464 = load i1, ptr %r449
  store i64 0, ptr %r465
  br i1 %r464, label %if_t_124, label %if_e_125
if_t_124:
  %r466 = load ptr, ptr %r1
  %r467 = load i64, ptr %r425
  %r468 = call ptr @bs_fn_core_full_parser_bs_parse_primary(ptr %r466, i64 %r467)
  store ptr %r468, ptr %r469
  %r470 = load ptr, ptr %r427
  %r471 = call ptr @bs_alloc(i32 7, i32 37, i64 16)
  %r472 = getelementptr inbounds i8, ptr %r471, i64 16
  store i64 37, ptr %r472
  %r473 = load ptr, ptr %r469
  %r474 = getelementptr inbounds i8, ptr %r473, i64 16
  %r475 = load ptr, ptr %r474
  call void @bs_inc_rc(ptr %r475)
  %r476 = ptrtoint ptr %r475 to i64
  %r477 = getelementptr inbounds i8, ptr %r471, i64 24
  store i64 %r476, ptr %r477
  call void @bs_inc_rc(ptr %r471)
  %r478 = ptrtoint ptr %r471 to i64
  %r479 = call ptr @bs_list_push(ptr %r470, i64 %r478)
  store ptr %r479, ptr %r427
  %r480 = load ptr, ptr %r469
  %r481 = getelementptr inbounds i8, ptr %r480, i64 24
  %r482 = load i64, ptr %r481
  store i64 %r482, ptr %r425
  %r483 = load ptr, ptr %r469
  call void @bs_dec_rc(ptr %r483)
  store i64 0, ptr %r465
  br label %if_x_126
if_e_125:
  %r484 = load ptr, ptr %r1
  %r485 = load i64, ptr %r425
  %r486 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r484, i64 %r485)
  store ptr %r486, ptr %r487
  %r488 = load ptr, ptr %r487
  %r489 = getelementptr inbounds i8, ptr %r488, i64 16
  %r490 = load ptr, ptr %r489
  call void @bs_inc_rc(ptr %r490)
  store ptr %r490, ptr %r427
  %r491 = load ptr, ptr %r487
  %r492 = getelementptr inbounds i8, ptr %r491, i64 24
  %r493 = load i64, ptr %r492
  store i64 %r493, ptr %r425
  %r494 = load ptr, ptr %r487
  call void @bs_dec_rc(ptr %r494)
  store i64 0, ptr %r465
  br label %if_x_126
if_x_126:
  %r495 = load i64, ptr %r465
  store i64 %r495, ptr %r444
  br label %if_x_121
if_e_120:
  br label %if_x_121
if_x_121:
  %r496 = load i64, ptr %r444
  %r497 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r498 = call ptr @bs_alloc(i32 7, i32 28, i64 32)
  %r499 = getelementptr inbounds i8, ptr %r498, i64 16
  store i64 28, ptr %r499
  %r500 = load ptr, ptr %r413
  %r501 = getelementptr inbounds i8, ptr %r500, i64 16
  %r502 = load ptr, ptr %r501
  call void @bs_inc_rc(ptr %r502)
  %r503 = ptrtoint ptr %r502 to i64
  %r504 = getelementptr inbounds i8, ptr %r498, i64 24
  store i64 %r503, ptr %r504
  %r505 = load ptr, ptr %r419
  %r506 = getelementptr inbounds i8, ptr %r505, i64 16
  %r507 = load ptr, ptr %r506
  call void @bs_inc_rc(ptr %r507)
  %r508 = ptrtoint ptr %r507 to i64
  %r509 = getelementptr inbounds i8, ptr %r498, i64 32
  store i64 %r508, ptr %r509
  %r510 = load ptr, ptr %r427
  call void @bs_inc_rc(ptr %r510)
  %r511 = ptrtoint ptr %r510 to i64
  %r512 = getelementptr inbounds i8, ptr %r498, i64 40
  store i64 %r511, ptr %r512
  call void @bs_inc_rc(ptr %r498)
  %r513 = getelementptr inbounds i8, ptr %r497, i64 16
  store ptr %r498, ptr %r513
  %r514 = load i64, ptr %r425
  %r515 = getelementptr inbounds i8, ptr %r497, i64 24
  store i64 %r514, ptr %r515
  %r516 = load ptr, ptr %r427
  %r517 = icmp ne ptr %r516, %r497
  br i1 %r517, label %arc_d_127, label %arc_s_128
arc_d_127:
  call void @bs_dec_rc(ptr %r516)
  br label %arc_s_128
arc_s_128:
  %r518 = load ptr, ptr %r419
  %r519 = icmp ne ptr %r518, %r497
  br i1 %r519, label %arc_d_129, label %arc_s_130
arc_d_129:
  call void @bs_dec_rc(ptr %r518)
  br label %arc_s_130
arc_s_130:
  %r520 = load ptr, ptr %r413
  %r521 = icmp ne ptr %r520, %r497
  br i1 %r521, label %arc_d_131, label %arc_s_132
arc_d_131:
  call void @bs_dec_rc(ptr %r520)
  br label %arc_s_132
arc_s_132:
  %r522 = load ptr, ptr %r35
  %r523 = icmp ne ptr %r522, %r497
  br i1 %r523, label %arc_d_133, label %arc_s_134
arc_d_133:
  call void @bs_dec_rc(ptr %r522)
  br label %arc_s_134
arc_s_134:
  %r524 = load ptr, ptr %r31
  %r525 = icmp ne ptr %r524, %r497
  br i1 %r525, label %arc_d_135, label %arc_s_136
arc_d_135:
  call void @bs_dec_rc(ptr %r524)
  br label %arc_s_136
arc_s_136:
  ret ptr %r497
if_e_115:
  br label %if_x_116
if_x_116:
  %r526 = load i64, ptr %r408
  %r527 = inttoptr i64 %r526 to ptr
  %r528 = load ptr, ptr %r35
  %r529 = call i8 @bs_str_eq(ptr %r528, ptr @.str_22)
  %r530 = icmp ne i8 %r529, 0
  store i64 0, ptr %r531
  br i1 %r530, label %if_t_137, label %if_e_138
if_t_137:
  %r532 = load ptr, ptr %r1
  %r533 = load i64, ptr %r11
  %r534 = add i64 %r533, 1
  %r535 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r532, i64 %r534)
  store ptr %r535, ptr %r536
  %r537 = load ptr, ptr %r1
  %r538 = load ptr, ptr %r536
  %r539 = getelementptr inbounds i8, ptr %r538, i64 24
  %r540 = load i64, ptr %r539
  %r541 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r537, i64 %r540)
  store i64 %r541, ptr %r542
  %r544 = load i64, ptr %r542
  %r545 = load i64, ptr %r7
  %r546 = icmp slt i64 %r544, %r545
  store i1 %r546, ptr %r543
  br i1 %r546, label %sc_rhs_140, label %sc_end_141
sc_rhs_140:
  %r547 = load ptr, ptr %r1
  %r548 = load i64, ptr %r542
  %r549 = getelementptr inbounds i8, ptr %r547, i64 24
  %r550 = load ptr, ptr %r549
  %r551 = getelementptr inbounds i64, ptr %r550, i64 %r548
  %r552 = load i64, ptr %r551
  %r553 = inttoptr i64 %r552 to ptr
  %r554 = getelementptr inbounds i8, ptr %r553, i64 24
  %r555 = load ptr, ptr %r554
  %r556 = call i8 @bs_str_eq(ptr %r555, ptr @.str_23)
  %r557 = icmp ne i8 %r556, 0
  store i1 %r557, ptr %r543
  br label %sc_end_141
sc_end_141:
  %r558 = load i1, ptr %r543
  store i64 0, ptr %r559
  br i1 %r558, label %if_t_142, label %if_e_143
if_t_142:
  %r560 = load i64, ptr %r542
  %r561 = add i64 %r560, 1
  store i64 %r561, ptr %r542
  store i64 0, ptr %r559
  br label %if_x_144
if_e_143:
  br label %if_x_144
if_x_144:
  %r562 = load i64, ptr %r559
  %r563 = call ptr @bs_list_alloc(i64 0)
  store ptr %r563, ptr %r564
  %r565 = call ptr @bs_list_alloc(i64 0)
  store ptr %r565, ptr %r566
  br label %w_c_145
w_c_145:
  %r567 = load i64, ptr %r542
  %r568 = load i64, ptr %r7
  %r569 = icmp slt i64 %r567, %r568
  br i1 %r569, label %w_b_146, label %w_e_147
w_b_146:
  %r570 = load ptr, ptr %r1
  %r571 = load i64, ptr %r542
  %r572 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r570, i64 %r571)
  store i64 %r572, ptr %r542
  %r574 = load i64, ptr %r542
  %r575 = load i64, ptr %r7
  %r576 = icmp sge i64 %r574, %r575
  store i1 %r576, ptr %r573
  br i1 %r576, label %sc_end_149, label %sc_rhs_148
sc_rhs_148:
  %r577 = load ptr, ptr %r1
  %r578 = load i64, ptr %r542
  %r579 = getelementptr inbounds i8, ptr %r577, i64 24
  %r580 = load ptr, ptr %r579
  %r581 = getelementptr inbounds i64, ptr %r580, i64 %r578
  %r582 = load i64, ptr %r581
  %r583 = inttoptr i64 %r582 to ptr
  %r584 = getelementptr inbounds i8, ptr %r583, i64 24
  %r585 = load ptr, ptr %r584
  %r586 = call i8 @bs_str_eq(ptr %r585, ptr @.str_24)
  %r587 = icmp ne i8 %r586, 0
  store i1 %r587, ptr %r573
  br label %sc_end_149
sc_end_149:
  %r588 = load i1, ptr %r573
  store i64 0, ptr %r589
  br i1 %r588, label %if_t_150, label %if_e_151
if_t_150:
  br label %w_e_147
if_e_151:
  br label %if_x_152
if_x_152:
  %r590 = load i64, ptr %r589
  %r591 = call ptr @bs_list_alloc(i64 0)
  store ptr %r591, ptr %r592
  br label %w_c_153
w_c_153:
  %r595 = load i64, ptr %r542
  %r596 = load i64, ptr %r7
  %r597 = icmp slt i64 %r595, %r596
  store i1 %r597, ptr %r594
  br i1 %r597, label %sc_rhs_156, label %sc_end_157
sc_rhs_156:
  %r598 = load ptr, ptr %r1
  %r599 = load i64, ptr %r542
  %r600 = getelementptr inbounds i8, ptr %r598, i64 24
  %r601 = load ptr, ptr %r600
  %r602 = getelementptr inbounds i64, ptr %r601, i64 %r599
  %r603 = load i64, ptr %r602
  %r604 = inttoptr i64 %r603 to ptr
  %r605 = getelementptr inbounds i8, ptr %r604, i64 24
  %r606 = load ptr, ptr %r605
  %r607 = call i8 @bs_str_eq(ptr %r606, ptr @.str_25)
  %r608 = icmp eq i8 %r607, 0
  store i1 %r608, ptr %r594
  br label %sc_end_157
sc_end_157:
  %r609 = load i1, ptr %r594
  store i1 %r609, ptr %r593
  br i1 %r609, label %sc_rhs_158, label %sc_end_159
sc_rhs_158:
  %r610 = load ptr, ptr %r1
  %r611 = load i64, ptr %r542
  %r612 = getelementptr inbounds i8, ptr %r610, i64 24
  %r613 = load ptr, ptr %r612
  %r614 = getelementptr inbounds i64, ptr %r613, i64 %r611
  %r615 = load i64, ptr %r614
  %r616 = inttoptr i64 %r615 to ptr
  %r617 = getelementptr inbounds i8, ptr %r616, i64 24
  %r618 = load ptr, ptr %r617
  %r619 = call i8 @bs_str_eq(ptr %r618, ptr @.str_24)
  %r620 = icmp eq i8 %r619, 0
  store i1 %r620, ptr %r593
  br label %sc_end_159
sc_end_159:
  %r621 = load i1, ptr %r593
  br i1 %r621, label %w_b_154, label %w_e_155
w_b_154:
  %r622 = load ptr, ptr %r592
  %r623 = load ptr, ptr %r1
  %r624 = load i64, ptr %r542
  %r625 = getelementptr inbounds i8, ptr %r623, i64 24
  %r626 = load ptr, ptr %r625
  %r627 = getelementptr inbounds i64, ptr %r626, i64 %r624
  %r628 = load i64, ptr %r627
  %r629 = inttoptr i64 %r628 to ptr
  %r630 = getelementptr inbounds i8, ptr %r629, i64 24
  %r631 = load ptr, ptr %r630
  call void @bs_inc_rc(ptr %r631)
  %r632 = ptrtoint ptr %r631 to i64
  %r633 = call ptr @bs_list_push(ptr %r622, i64 %r632)
  store ptr %r633, ptr %r592
  %r634 = load i64, ptr %r542
  %r635 = add i64 %r634, 1
  store i64 %r635, ptr %r542
  br label %w_c_153
w_e_155:
  %r637 = load i64, ptr %r542
  %r638 = load i64, ptr %r7
  %r639 = icmp slt i64 %r637, %r638
  store i1 %r639, ptr %r636
  br i1 %r639, label %sc_rhs_160, label %sc_end_161
sc_rhs_160:
  %r640 = load ptr, ptr %r1
  %r641 = load i64, ptr %r542
  %r642 = getelementptr inbounds i8, ptr %r640, i64 24
  %r643 = load ptr, ptr %r642
  %r644 = getelementptr inbounds i64, ptr %r643, i64 %r641
  %r645 = load i64, ptr %r644
  %r646 = inttoptr i64 %r645 to ptr
  %r647 = getelementptr inbounds i8, ptr %r646, i64 24
  %r648 = load ptr, ptr %r647
  %r649 = call i8 @bs_str_eq(ptr %r648, ptr @.str_25)
  %r650 = icmp ne i8 %r649, 0
  store i1 %r650, ptr %r636
  br label %sc_end_161
sc_end_161:
  %r651 = load i1, ptr %r636
  store i64 0, ptr %r652
  br i1 %r651, label %if_t_162, label %if_e_163
if_t_162:
  %r653 = load i64, ptr %r542
  %r654 = add i64 %r653, 1
  store i64 %r654, ptr %r542
  store i64 0, ptr %r652
  br label %if_x_164
if_e_163:
  br label %if_x_164
if_x_164:
  %r655 = load i64, ptr %r652
  %r656 = load ptr, ptr %r1
  %r657 = load i64, ptr %r542
  %r658 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r656, i64 %r657)
  store i64 %r658, ptr %r542
  %r660 = load i64, ptr %r542
  %r661 = load i64, ptr %r7
  %r662 = icmp slt i64 %r660, %r661
  store i1 %r662, ptr %r659
  br i1 %r662, label %sc_rhs_165, label %sc_end_166
sc_rhs_165:
  %r663 = load ptr, ptr %r1
  %r664 = load i64, ptr %r542
  %r665 = getelementptr inbounds i8, ptr %r663, i64 24
  %r666 = load ptr, ptr %r665
  %r667 = getelementptr inbounds i64, ptr %r666, i64 %r664
  %r668 = load i64, ptr %r667
  %r669 = inttoptr i64 %r668 to ptr
  %r670 = getelementptr inbounds i8, ptr %r669, i64 24
  %r671 = load ptr, ptr %r670
  %r672 = call i8 @bs_str_eq(ptr %r671, ptr @.str_23)
  %r673 = icmp ne i8 %r672, 0
  store i1 %r673, ptr %r659
  br label %sc_end_166
sc_end_166:
  %r674 = load i1, ptr %r659
  store i64 0, ptr %r675
  br i1 %r674, label %if_t_167, label %if_e_168
if_t_167:
  %r676 = load ptr, ptr %r1
  %r677 = load i64, ptr %r542
  %r678 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r676, i64 %r677)
  store ptr %r678, ptr %r679
  %r680 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r681 = call ptr @bs_alloc(i32 7, i32 28, i64 32)
  %r682 = getelementptr inbounds i8, ptr %r681, i64 16
  store i64 28, ptr %r682
  %r683 = call ptr @bs_alloc(i32 7, i32 12, i64 16)
  %r684 = getelementptr inbounds i8, ptr %r683, i64 16
  store i64 12, ptr %r684
  %r685 = zext i1 true to i64
  %r686 = getelementptr inbounds i8, ptr %r683, i64 24
  store i64 %r685, ptr %r686
  call void @bs_inc_rc(ptr %r683)
  %r687 = ptrtoint ptr %r683 to i64
  %r688 = getelementptr inbounds i8, ptr %r681, i64 24
  store i64 %r687, ptr %r688
  %r689 = load ptr, ptr %r679
  %r690 = getelementptr inbounds i8, ptr %r689, i64 16
  %r691 = load ptr, ptr %r690
  call void @bs_inc_rc(ptr %r691)
  %r692 = ptrtoint ptr %r691 to i64
  %r693 = getelementptr inbounds i8, ptr %r681, i64 32
  store i64 %r692, ptr %r693
  %r694 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r694)
  %r695 = ptrtoint ptr %r694 to i64
  %r696 = getelementptr inbounds i8, ptr %r681, i64 40
  store i64 %r695, ptr %r696
  call void @bs_inc_rc(ptr %r681)
  %r697 = getelementptr inbounds i8, ptr %r680, i64 16
  store ptr %r681, ptr %r697
  %r698 = load ptr, ptr %r679
  %r699 = getelementptr inbounds i8, ptr %r698, i64 24
  %r700 = load i64, ptr %r699
  %r701 = getelementptr inbounds i8, ptr %r680, i64 24
  store i64 %r700, ptr %r701
  %r702 = load ptr, ptr %r679
  %r703 = icmp ne ptr %r702, %r680
  br i1 %r703, label %arc_d_170, label %arc_s_171
arc_d_170:
  call void @bs_dec_rc(ptr %r702)
  br label %arc_s_171
arc_s_171:
  %r704 = ptrtoint ptr %r680 to i64
  store i64 %r704, ptr %r675
  br label %if_x_169
if_e_168:
  %r706 = load i64, ptr %r542
  %r707 = load i64, ptr %r7
  %r708 = icmp slt i64 %r706, %r707
  store i1 %r708, ptr %r705
  br i1 %r708, label %sc_rhs_172, label %sc_end_173
sc_rhs_172:
  %r711 = load ptr, ptr %r1
  %r712 = load i64, ptr %r542
  %r713 = getelementptr inbounds i8, ptr %r711, i64 24
  %r714 = load ptr, ptr %r713
  %r715 = getelementptr inbounds i64, ptr %r714, i64 %r712
  %r716 = load i64, ptr %r715
  %r717 = inttoptr i64 %r716 to ptr
  %r718 = getelementptr inbounds i8, ptr %r717, i64 24
  %r719 = load ptr, ptr %r718
  %r720 = call i8 @bs_str_eq(ptr %r719, ptr @.str_26)
  %r721 = icmp ne i8 %r720, 0
  store i1 %r721, ptr %r710
  br i1 %r721, label %sc_end_175, label %sc_rhs_174
sc_rhs_174:
  %r722 = load ptr, ptr %r1
  %r723 = load i64, ptr %r542
  %r724 = getelementptr inbounds i8, ptr %r722, i64 24
  %r725 = load ptr, ptr %r724
  %r726 = getelementptr inbounds i64, ptr %r725, i64 %r723
  %r727 = load i64, ptr %r726
  %r728 = inttoptr i64 %r727 to ptr
  %r729 = getelementptr inbounds i8, ptr %r728, i64 24
  %r730 = load ptr, ptr %r729
  %r731 = call i8 @bs_str_eq(ptr %r730, ptr @.str_27)
  %r732 = icmp ne i8 %r731, 0
  store i1 %r732, ptr %r710
  br label %sc_end_175
sc_end_175:
  %r733 = load i1, ptr %r710
  store i1 %r733, ptr %r709
  br i1 %r733, label %sc_end_177, label %sc_rhs_176
sc_rhs_176:
  %r734 = load ptr, ptr %r1
  %r735 = load i64, ptr %r542
  %r736 = getelementptr inbounds i8, ptr %r734, i64 24
  %r737 = load ptr, ptr %r736
  %r738 = getelementptr inbounds i64, ptr %r737, i64 %r735
  %r739 = load i64, ptr %r738
  %r740 = inttoptr i64 %r739 to ptr
  %r741 = getelementptr inbounds i8, ptr %r740, i64 24
  %r742 = load ptr, ptr %r741
  %r743 = call i8 @bs_str_eq(ptr %r742, ptr @.str_28)
  %r744 = icmp ne i8 %r743, 0
  store i1 %r744, ptr %r709
  br label %sc_end_177
sc_end_177:
  %r745 = load i1, ptr %r709
  store i1 %r745, ptr %r705
  br label %sc_end_173
sc_end_173:
  %r746 = load i1, ptr %r705
  store i64 0, ptr %r747
  br i1 %r746, label %if_t_178, label %if_e_179
if_t_178:
  %r748 = load ptr, ptr %r1
  %r749 = load i64, ptr %r542
  %r750 = call ptr @bs_fn_core_full_parser_bs_parse_stmt(ptr %r748, i64 %r749)
  store ptr %r750, ptr %r751
  %r752 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r753 = call ptr @bs_alloc(i32 7, i32 28, i64 32)
  %r754 = getelementptr inbounds i8, ptr %r753, i64 16
  store i64 28, ptr %r754
  %r755 = call ptr @bs_alloc(i32 7, i32 12, i64 16)
  %r756 = getelementptr inbounds i8, ptr %r755, i64 16
  store i64 12, ptr %r756
  %r757 = zext i1 true to i64
  %r758 = getelementptr inbounds i8, ptr %r755, i64 24
  store i64 %r757, ptr %r758
  call void @bs_inc_rc(ptr %r755)
  %r759 = ptrtoint ptr %r755 to i64
  %r760 = getelementptr inbounds i8, ptr %r753, i64 24
  store i64 %r759, ptr %r760
  %r761 = call ptr @bs_list_alloc(i64 1)
  %r762 = getelementptr inbounds i8, ptr %r761, i64 24
  %r763 = load ptr, ptr %r762
  %r764 = load ptr, ptr %r751
  %r765 = getelementptr inbounds i8, ptr %r764, i64 16
  %r766 = load ptr, ptr %r765
  call void @bs_inc_rc(ptr %r766)
  %r767 = ptrtoint ptr %r766 to i64
  %r768 = getelementptr inbounds i64, ptr %r763, i64 0
  store i64 %r767, ptr %r768
  call void @bs_inc_rc(ptr %r761)
  %r769 = ptrtoint ptr %r761 to i64
  %r770 = getelementptr inbounds i8, ptr %r753, i64 32
  store i64 %r769, ptr %r770
  %r771 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r771)
  %r772 = ptrtoint ptr %r771 to i64
  %r773 = getelementptr inbounds i8, ptr %r753, i64 40
  store i64 %r772, ptr %r773
  call void @bs_inc_rc(ptr %r753)
  %r774 = getelementptr inbounds i8, ptr %r752, i64 16
  store ptr %r753, ptr %r774
  %r775 = load ptr, ptr %r751
  %r776 = getelementptr inbounds i8, ptr %r775, i64 24
  %r777 = load i64, ptr %r776
  %r778 = getelementptr inbounds i8, ptr %r752, i64 24
  store i64 %r777, ptr %r778
  %r779 = load ptr, ptr %r751
  %r780 = icmp ne ptr %r779, %r752
  br i1 %r780, label %arc_d_181, label %arc_s_182
arc_d_181:
  call void @bs_dec_rc(ptr %r779)
  br label %arc_s_182
arc_s_182:
  %r781 = ptrtoint ptr %r752 to i64
  store i64 %r781, ptr %r747
  br label %if_x_180
if_e_179:
  %r782 = load ptr, ptr %r1
  %r783 = load i64, ptr %r542
  %r784 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r782, i64 %r783)
  %r785 = ptrtoint ptr %r784 to i64
  store i64 %r785, ptr %r747
  br label %if_x_180
if_x_180:
  %r786 = load i64, ptr %r747
  %r787 = inttoptr i64 %r786 to ptr
  %r788 = ptrtoint ptr %r787 to i64
  store i64 %r788, ptr %r675
  br label %if_x_169
if_x_169:
  %r789 = load i64, ptr %r675
  %r790 = inttoptr i64 %r789 to ptr
  store ptr %r790, ptr %r791
  call void @bs_inc_rc(ptr %r790)
  %r792 = load ptr, ptr %r564
  %r793 = load ptr, ptr %r592
  %r794 = call ptr @bs_list_join(ptr %r793, ptr @.str_3)
  call void @bs_inc_rc(ptr %r794)
  %r795 = ptrtoint ptr %r794 to i64
  %r796 = call ptr @bs_list_push(ptr %r792, i64 %r795)
  store ptr %r796, ptr %r564
  %r797 = load ptr, ptr %r566
  %r798 = load ptr, ptr %r791
  %r799 = getelementptr inbounds i8, ptr %r798, i64 16
  %r800 = load ptr, ptr %r799
  call void @bs_inc_rc(ptr %r800)
  %r801 = ptrtoint ptr %r800 to i64
  %r802 = call ptr @bs_list_push(ptr %r797, i64 %r801)
  store ptr %r802, ptr %r566
  %r803 = load ptr, ptr %r1
  %r804 = load ptr, ptr %r791
  %r805 = getelementptr inbounds i8, ptr %r804, i64 24
  %r806 = load i64, ptr %r805
  %r807 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r803, i64 %r806)
  store i64 %r807, ptr %r542
  %r809 = load i64, ptr %r542
  %r810 = load i64, ptr %r7
  %r811 = icmp slt i64 %r809, %r810
  store i1 %r811, ptr %r808
  br i1 %r811, label %sc_rhs_183, label %sc_end_184
sc_rhs_183:
  %r812 = load ptr, ptr %r1
  %r813 = load i64, ptr %r542
  %r814 = getelementptr inbounds i8, ptr %r812, i64 24
  %r815 = load ptr, ptr %r814
  %r816 = getelementptr inbounds i64, ptr %r815, i64 %r813
  %r817 = load i64, ptr %r816
  %r818 = inttoptr i64 %r817 to ptr
  %r819 = getelementptr inbounds i8, ptr %r818, i64 24
  %r820 = load ptr, ptr %r819
  %r821 = call i8 @bs_str_eq(ptr %r820, ptr @.str_19)
  %r822 = icmp ne i8 %r821, 0
  store i1 %r822, ptr %r808
  br label %sc_end_184
sc_end_184:
  %r823 = load i1, ptr %r808
  store i64 0, ptr %r824
  br i1 %r823, label %if_t_185, label %if_e_186
if_t_185:
  %r825 = load i64, ptr %r542
  %r826 = add i64 %r825, 1
  store i64 %r826, ptr %r542
  store i64 0, ptr %r824
  br label %if_x_187
if_e_186:
  br label %if_x_187
if_x_187:
  %r827 = load i64, ptr %r824
  %r828 = load ptr, ptr %r791
  call void @bs_dec_rc(ptr %r828)
  %r829 = load ptr, ptr %r592
  call void @bs_dec_rc(ptr %r829)
  br label %w_c_145
w_e_147:
  %r831 = load i64, ptr %r542
  %r832 = load i64, ptr %r7
  %r833 = icmp slt i64 %r831, %r832
  store i1 %r833, ptr %r830
  br i1 %r833, label %sc_rhs_188, label %sc_end_189
sc_rhs_188:
  %r834 = load ptr, ptr %r1
  %r835 = load i64, ptr %r542
  %r836 = getelementptr inbounds i8, ptr %r834, i64 24
  %r837 = load ptr, ptr %r836
  %r838 = getelementptr inbounds i64, ptr %r837, i64 %r835
  %r839 = load i64, ptr %r838
  %r840 = inttoptr i64 %r839 to ptr
  %r841 = getelementptr inbounds i8, ptr %r840, i64 24
  %r842 = load ptr, ptr %r841
  %r843 = call i8 @bs_str_eq(ptr %r842, ptr @.str_24)
  %r844 = icmp ne i8 %r843, 0
  store i1 %r844, ptr %r830
  br label %sc_end_189
sc_end_189:
  %r845 = load i1, ptr %r830
  store i64 0, ptr %r846
  br i1 %r845, label %if_t_190, label %if_e_191
if_t_190:
  %r847 = load i64, ptr %r542
  %r848 = add i64 %r847, 1
  store i64 %r848, ptr %r542
  store i64 0, ptr %r846
  br label %if_x_192
if_e_191:
  br label %if_x_192
if_x_192:
  %r849 = load i64, ptr %r846
  %r850 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r851 = call ptr @bs_alloc(i32 7, i32 29, i64 32)
  %r852 = getelementptr inbounds i8, ptr %r851, i64 16
  store i64 29, ptr %r852
  %r853 = load ptr, ptr %r536
  %r854 = getelementptr inbounds i8, ptr %r853, i64 16
  %r855 = load ptr, ptr %r854
  call void @bs_inc_rc(ptr %r855)
  %r856 = ptrtoint ptr %r855 to i64
  %r857 = getelementptr inbounds i8, ptr %r851, i64 24
  store i64 %r856, ptr %r857
  %r858 = load ptr, ptr %r564
  call void @bs_inc_rc(ptr %r858)
  %r859 = ptrtoint ptr %r858 to i64
  %r860 = getelementptr inbounds i8, ptr %r851, i64 32
  store i64 %r859, ptr %r860
  %r861 = load ptr, ptr %r566
  call void @bs_inc_rc(ptr %r861)
  %r862 = ptrtoint ptr %r861 to i64
  %r863 = getelementptr inbounds i8, ptr %r851, i64 40
  store i64 %r862, ptr %r863
  call void @bs_inc_rc(ptr %r851)
  %r864 = getelementptr inbounds i8, ptr %r850, i64 16
  store ptr %r851, ptr %r864
  %r865 = load i64, ptr %r542
  %r866 = getelementptr inbounds i8, ptr %r850, i64 24
  store i64 %r865, ptr %r866
  %r867 = load ptr, ptr %r566
  %r868 = icmp ne ptr %r867, %r850
  br i1 %r868, label %arc_d_193, label %arc_s_194
arc_d_193:
  call void @bs_dec_rc(ptr %r867)
  br label %arc_s_194
arc_s_194:
  %r869 = load ptr, ptr %r564
  %r870 = icmp ne ptr %r869, %r850
  br i1 %r870, label %arc_d_195, label %arc_s_196
arc_d_195:
  call void @bs_dec_rc(ptr %r869)
  br label %arc_s_196
arc_s_196:
  %r871 = load ptr, ptr %r536
  %r872 = icmp ne ptr %r871, %r850
  br i1 %r872, label %arc_d_197, label %arc_s_198
arc_d_197:
  call void @bs_dec_rc(ptr %r871)
  br label %arc_s_198
arc_s_198:
  %r873 = load ptr, ptr %r35
  %r874 = icmp ne ptr %r873, %r850
  br i1 %r874, label %arc_d_199, label %arc_s_200
arc_d_199:
  call void @bs_dec_rc(ptr %r873)
  br label %arc_s_200
arc_s_200:
  %r875 = load ptr, ptr %r31
  %r876 = icmp ne ptr %r875, %r850
  br i1 %r876, label %arc_d_201, label %arc_s_202
arc_d_201:
  call void @bs_dec_rc(ptr %r875)
  br label %arc_s_202
arc_s_202:
  ret ptr %r850
if_e_138:
  br label %if_x_139
if_x_139:
  %r877 = load i64, ptr %r531
  %r878 = inttoptr i64 %r877 to ptr
  %r881 = load ptr, ptr %r35
  %r882 = call i1 @bs_fn_core_full_parser_bs_is_upper_ident(ptr %r881)
  store i1 %r882, ptr %r880
  br i1 %r882, label %sc_rhs_203, label %sc_end_204
sc_rhs_203:
  %r883 = load i64, ptr %r11
  %r884 = add i64 %r883, 1
  %r885 = load i64, ptr %r7
  %r886 = icmp slt i64 %r884, %r885
  store i1 %r886, ptr %r880
  br label %sc_end_204
sc_end_204:
  %r887 = load i1, ptr %r880
  store i1 %r887, ptr %r879
  br i1 %r887, label %sc_rhs_205, label %sc_end_206
sc_rhs_205:
  %r888 = load ptr, ptr %r1
  %r889 = load i64, ptr %r11
  %r890 = add i64 %r889, 1
  %r891 = getelementptr inbounds i8, ptr %r888, i64 24
  %r892 = load ptr, ptr %r891
  %r893 = getelementptr inbounds i64, ptr %r892, i64 %r890
  %r894 = load i64, ptr %r893
  %r895 = inttoptr i64 %r894 to ptr
  %r896 = getelementptr inbounds i8, ptr %r895, i64 24
  %r897 = load ptr, ptr %r896
  %r898 = call i8 @bs_str_eq(ptr %r897, ptr @.str_23)
  %r899 = icmp ne i8 %r898, 0
  store i1 %r899, ptr %r879
  br label %sc_end_206
sc_end_206:
  %r900 = load i1, ptr %r879
  store i64 0, ptr %r901
  br i1 %r900, label %if_t_207, label %if_e_208
if_t_207:
  %r902 = load ptr, ptr %r1
  %r903 = load i64, ptr %r11
  %r904 = add i64 %r903, 2
  %r905 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r902, i64 %r904)
  store i64 %r905, ptr %r906
  %r907 = call ptr @bs_list_alloc(i64 0)
  store ptr %r907, ptr %r908
  %r909 = call ptr @bs_list_alloc(i64 0)
  store ptr %r909, ptr %r910
  br label %w_c_210
w_c_210:
  %r912 = load i64, ptr %r906
  %r913 = load i64, ptr %r7
  %r914 = icmp slt i64 %r912, %r913
  store i1 %r914, ptr %r911
  br i1 %r914, label %sc_rhs_213, label %sc_end_214
sc_rhs_213:
  %r915 = load ptr, ptr %r1
  %r916 = load i64, ptr %r906
  %r917 = getelementptr inbounds i8, ptr %r915, i64 24
  %r918 = load ptr, ptr %r917
  %r919 = getelementptr inbounds i64, ptr %r918, i64 %r916
  %r920 = load i64, ptr %r919
  %r921 = inttoptr i64 %r920 to ptr
  %r922 = getelementptr inbounds i8, ptr %r921, i64 24
  %r923 = load ptr, ptr %r922
  %r924 = call i8 @bs_str_eq(ptr %r923, ptr @.str_24)
  %r925 = icmp eq i8 %r924, 0
  store i1 %r925, ptr %r911
  br label %sc_end_214
sc_end_214:
  %r926 = load i1, ptr %r911
  br i1 %r926, label %w_b_211, label %w_e_212
w_b_211:
  %r927 = load ptr, ptr %r1
  %r928 = load i64, ptr %r906
  %r929 = getelementptr inbounds i8, ptr %r927, i64 24
  %r930 = load ptr, ptr %r929
  %r931 = getelementptr inbounds i64, ptr %r930, i64 %r928
  %r932 = load i64, ptr %r931
  %r933 = inttoptr i64 %r932 to ptr
  %r934 = getelementptr inbounds i8, ptr %r933, i64 24
  %r935 = load ptr, ptr %r934
  store ptr %r935, ptr %r936
  call void @bs_inc_rc(ptr %r935)
  %r937 = load i64, ptr %r906
  %r938 = add i64 %r937, 1
  store i64 %r938, ptr %r906
  %r940 = load i64, ptr %r906
  %r941 = load i64, ptr %r7
  %r942 = icmp slt i64 %r940, %r941
  store i1 %r942, ptr %r939
  br i1 %r942, label %sc_rhs_215, label %sc_end_216
sc_rhs_215:
  %r943 = load ptr, ptr %r1
  %r944 = load i64, ptr %r906
  %r945 = getelementptr inbounds i8, ptr %r943, i64 24
  %r946 = load ptr, ptr %r945
  %r947 = getelementptr inbounds i64, ptr %r946, i64 %r944
  %r948 = load i64, ptr %r947
  %r949 = inttoptr i64 %r948 to ptr
  %r950 = getelementptr inbounds i8, ptr %r949, i64 24
  %r951 = load ptr, ptr %r950
  %r952 = call i8 @bs_str_eq(ptr %r951, ptr @.str_29)
  %r953 = icmp ne i8 %r952, 0
  store i1 %r953, ptr %r939
  br label %sc_end_216
sc_end_216:
  %r954 = load i1, ptr %r939
  store i64 0, ptr %r955
  br i1 %r954, label %if_t_217, label %if_e_218
if_t_217:
  %r956 = load ptr, ptr %r1
  %r957 = load i64, ptr %r906
  %r958 = add i64 %r957, 1
  %r959 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r956, i64 %r958)
  store ptr %r959, ptr %r960
  %r961 = load ptr, ptr %r908
  %r962 = load ptr, ptr %r936
  call void @bs_inc_rc(ptr %r962)
  %r963 = ptrtoint ptr %r962 to i64
  %r964 = call ptr @bs_list_push(ptr %r961, i64 %r963)
  store ptr %r964, ptr %r908
  %r965 = load ptr, ptr %r910
  %r966 = load ptr, ptr %r960
  %r967 = getelementptr inbounds i8, ptr %r966, i64 16
  %r968 = load ptr, ptr %r967
  call void @bs_inc_rc(ptr %r968)
  %r969 = ptrtoint ptr %r968 to i64
  %r970 = call ptr @bs_list_push(ptr %r965, i64 %r969)
  store ptr %r970, ptr %r910
  %r971 = load ptr, ptr %r1
  %r972 = load ptr, ptr %r960
  %r973 = getelementptr inbounds i8, ptr %r972, i64 24
  %r974 = load i64, ptr %r973
  %r975 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r971, i64 %r974)
  store i64 %r975, ptr %r906
  %r976 = load ptr, ptr %r960
  call void @bs_dec_rc(ptr %r976)
  store i64 0, ptr %r955
  br label %if_x_219
if_e_218:
  %r977 = load ptr, ptr %r908
  %r978 = load ptr, ptr %r936
  call void @bs_inc_rc(ptr %r978)
  %r979 = ptrtoint ptr %r978 to i64
  %r980 = call ptr @bs_list_push(ptr %r977, i64 %r979)
  store ptr %r980, ptr %r908
  %r981 = load ptr, ptr %r910
  %r982 = call ptr @bs_alloc(i32 7, i32 15, i64 16)
  %r983 = getelementptr inbounds i8, ptr %r982, i64 16
  store i64 15, ptr %r983
  %r984 = load ptr, ptr %r936
  call void @bs_inc_rc(ptr %r984)
  %r985 = ptrtoint ptr %r984 to i64
  %r986 = getelementptr inbounds i8, ptr %r982, i64 24
  store i64 %r985, ptr %r986
  call void @bs_inc_rc(ptr %r982)
  %r987 = ptrtoint ptr %r982 to i64
  %r988 = call ptr @bs_list_push(ptr %r981, i64 %r987)
  store ptr %r988, ptr %r910
  %r989 = load ptr, ptr %r1
  %r990 = load i64, ptr %r906
  %r991 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r989, i64 %r990)
  store i64 %r991, ptr %r906
  store i64 0, ptr %r955
  br label %if_x_219
if_x_219:
  %r992 = load i64, ptr %r955
  %r994 = load i64, ptr %r906
  %r995 = load i64, ptr %r7
  %r996 = icmp slt i64 %r994, %r995
  store i1 %r996, ptr %r993
  br i1 %r996, label %sc_rhs_220, label %sc_end_221
sc_rhs_220:
  %r997 = load ptr, ptr %r1
  %r998 = load i64, ptr %r906
  %r999 = getelementptr inbounds i8, ptr %r997, i64 24
  %r1000 = load ptr, ptr %r999
  %r1001 = getelementptr inbounds i64, ptr %r1000, i64 %r998
  %r1002 = load i64, ptr %r1001
  %r1003 = inttoptr i64 %r1002 to ptr
  %r1004 = getelementptr inbounds i8, ptr %r1003, i64 24
  %r1005 = load ptr, ptr %r1004
  %r1006 = call i8 @bs_str_eq(ptr %r1005, ptr @.str_19)
  %r1007 = icmp ne i8 %r1006, 0
  store i1 %r1007, ptr %r993
  br label %sc_end_221
sc_end_221:
  %r1008 = load i1, ptr %r993
  store i64 0, ptr %r1009
  br i1 %r1008, label %if_t_222, label %if_e_223
if_t_222:
  %r1010 = load ptr, ptr %r1
  %r1011 = load i64, ptr %r906
  %r1012 = add i64 %r1011, 1
  %r1013 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1010, i64 %r1012)
  store i64 %r1013, ptr %r906
  store i64 0, ptr %r1009
  br label %if_x_224
if_e_223:
  br label %w_e_212
if_x_224:
  %r1014 = load i64, ptr %r1009
  %r1015 = load ptr, ptr %r936
  call void @bs_dec_rc(ptr %r1015)
  br label %w_c_210
w_e_212:
  %r1017 = load i64, ptr %r906
  %r1018 = load i64, ptr %r7
  %r1019 = icmp slt i64 %r1017, %r1018
  store i1 %r1019, ptr %r1016
  br i1 %r1019, label %sc_rhs_225, label %sc_end_226
sc_rhs_225:
  %r1020 = load ptr, ptr %r1
  %r1021 = load i64, ptr %r906
  %r1022 = getelementptr inbounds i8, ptr %r1020, i64 24
  %r1023 = load ptr, ptr %r1022
  %r1024 = getelementptr inbounds i64, ptr %r1023, i64 %r1021
  %r1025 = load i64, ptr %r1024
  %r1026 = inttoptr i64 %r1025 to ptr
  %r1027 = getelementptr inbounds i8, ptr %r1026, i64 24
  %r1028 = load ptr, ptr %r1027
  %r1029 = call i8 @bs_str_eq(ptr %r1028, ptr @.str_24)
  %r1030 = icmp ne i8 %r1029, 0
  store i1 %r1030, ptr %r1016
  br label %sc_end_226
sc_end_226:
  %r1031 = load i1, ptr %r1016
  store i64 0, ptr %r1032
  br i1 %r1031, label %if_t_227, label %if_e_228
if_t_227:
  %r1033 = load i64, ptr %r906
  %r1034 = add i64 %r1033, 1
  store i64 %r1034, ptr %r906
  store i64 0, ptr %r1032
  br label %if_x_229
if_e_228:
  br label %if_x_229
if_x_229:
  %r1035 = load i64, ptr %r1032
  %r1036 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1037 = call ptr @bs_alloc(i32 7, i32 22, i64 32)
  %r1038 = getelementptr inbounds i8, ptr %r1037, i64 16
  store i64 22, ptr %r1038
  %r1039 = load ptr, ptr %r35
  call void @bs_inc_rc(ptr %r1039)
  %r1040 = ptrtoint ptr %r1039 to i64
  %r1041 = getelementptr inbounds i8, ptr %r1037, i64 24
  store i64 %r1040, ptr %r1041
  %r1042 = load ptr, ptr %r908
  call void @bs_inc_rc(ptr %r1042)
  %r1043 = ptrtoint ptr %r1042 to i64
  %r1044 = getelementptr inbounds i8, ptr %r1037, i64 32
  store i64 %r1043, ptr %r1044
  %r1045 = load ptr, ptr %r910
  call void @bs_inc_rc(ptr %r1045)
  %r1046 = ptrtoint ptr %r1045 to i64
  %r1047 = getelementptr inbounds i8, ptr %r1037, i64 40
  store i64 %r1046, ptr %r1047
  call void @bs_inc_rc(ptr %r1037)
  %r1048 = getelementptr inbounds i8, ptr %r1036, i64 16
  store ptr %r1037, ptr %r1048
  %r1049 = load i64, ptr %r906
  %r1050 = getelementptr inbounds i8, ptr %r1036, i64 24
  store i64 %r1049, ptr %r1050
  %r1051 = load ptr, ptr %r910
  %r1052 = icmp ne ptr %r1051, %r1036
  br i1 %r1052, label %arc_d_230, label %arc_s_231
arc_d_230:
  call void @bs_dec_rc(ptr %r1051)
  br label %arc_s_231
arc_s_231:
  %r1053 = load ptr, ptr %r908
  %r1054 = icmp ne ptr %r1053, %r1036
  br i1 %r1054, label %arc_d_232, label %arc_s_233
arc_d_232:
  call void @bs_dec_rc(ptr %r1053)
  br label %arc_s_233
arc_s_233:
  %r1055 = load ptr, ptr %r35
  %r1056 = icmp ne ptr %r1055, %r1036
  br i1 %r1056, label %arc_d_234, label %arc_s_235
arc_d_234:
  call void @bs_dec_rc(ptr %r1055)
  br label %arc_s_235
arc_s_235:
  %r1057 = load ptr, ptr %r31
  %r1058 = icmp ne ptr %r1057, %r1036
  br i1 %r1058, label %arc_d_236, label %arc_s_237
arc_d_236:
  call void @bs_dec_rc(ptr %r1057)
  br label %arc_s_237
arc_s_237:
  ret ptr %r1036
if_e_208:
  br label %if_x_209
if_x_209:
  %r1059 = load i64, ptr %r901
  %r1060 = inttoptr i64 %r1059 to ptr
  %r1061 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1062 = call ptr @bs_alloc(i32 7, i32 15, i64 16)
  %r1063 = getelementptr inbounds i8, ptr %r1062, i64 16
  store i64 15, ptr %r1063
  %r1064 = load ptr, ptr %r35
  call void @bs_inc_rc(ptr %r1064)
  %r1065 = ptrtoint ptr %r1064 to i64
  %r1066 = getelementptr inbounds i8, ptr %r1062, i64 24
  store i64 %r1065, ptr %r1066
  call void @bs_inc_rc(ptr %r1062)
  %r1067 = getelementptr inbounds i8, ptr %r1061, i64 16
  store ptr %r1062, ptr %r1067
  %r1068 = load i64, ptr %r11
  %r1069 = add i64 %r1068, 1
  %r1070 = getelementptr inbounds i8, ptr %r1061, i64 24
  store i64 %r1069, ptr %r1070
  %r1071 = load ptr, ptr %r35
  %r1072 = icmp ne ptr %r1071, %r1061
  br i1 %r1072, label %arc_d_238, label %arc_s_239
arc_d_238:
  call void @bs_dec_rc(ptr %r1071)
  br label %arc_s_239
arc_s_239:
  %r1073 = load ptr, ptr %r31
  %r1074 = icmp ne ptr %r1073, %r1061
  br i1 %r1074, label %arc_d_240, label %arc_s_241
arc_d_240:
  call void @bs_dec_rc(ptr %r1073)
  br label %arc_s_241
arc_s_241:
  ret ptr %r1061
}

define ptr @bs_fn_core_full_parser_bs_parse_postfix(ptr %arg_toks, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r7 = alloca i64
  %r11 = alloca ptr
  %r28 = alloca ptr
  %r29 = alloca i1
  %r40 = alloca i64
  %r53 = alloca ptr
  %r75 = alloca i64
  %r82 = alloca i64
  %r84 = alloca ptr
  %r85 = alloca i1
  %r104 = alloca ptr
  %r116 = alloca i1
  %r132 = alloca i64
  %r139 = alloca i1
  %r155 = alloca i64
  %r177 = alloca i64
  %r184 = alloca ptr
  %r190 = alloca i64
  %r191 = alloca i1
  %r207 = alloca i64
  %r228 = alloca i1
  %r229 = alloca i1
  %r255 = alloca i64
  %r262 = alloca i64
  %r264 = alloca ptr
  %r266 = alloca ptr
  %r267 = alloca i1
  %r292 = alloca ptr
  %r295 = alloca i1
  %r311 = alloca i64
  %r316 = alloca ptr
  %r349 = alloca i1
  %r365 = alloca i64
  %r372 = alloca i1
  %r388 = alloca i64
  %r413 = alloca i64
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
  %r30 = load ptr, ptr %r28
  %r31 = call i8 @bs_str_eq(ptr %r30, ptr @.str_30)
  %r32 = icmp ne i8 %r31, 0
  store i1 %r32, ptr %r29
  br i1 %r32, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r33 = load ptr, ptr %r11
  %r34 = getelementptr inbounds i8, ptr %r33, i64 24
  %r35 = load i64, ptr %r34
  %r36 = add i64 %r35, 1
  %r37 = load i64, ptr %r7
  %r38 = icmp slt i64 %r36, %r37
  store i1 %r38, ptr %r29
  br label %sc_end_5
sc_end_5:
  %r39 = load i1, ptr %r29
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_6, label %if_e_7
if_t_6:
  %r41 = load ptr, ptr %r1
  %r42 = load ptr, ptr %r11
  %r43 = getelementptr inbounds i8, ptr %r42, i64 24
  %r44 = load i64, ptr %r43
  %r45 = add i64 %r44, 1
  %r46 = getelementptr inbounds i8, ptr %r41, i64 24
  %r47 = load ptr, ptr %r46
  %r48 = getelementptr inbounds i64, ptr %r47, i64 %r45
  %r49 = load i64, ptr %r48
  %r50 = inttoptr i64 %r49 to ptr
  %r51 = getelementptr inbounds i8, ptr %r50, i64 24
  %r52 = load ptr, ptr %r51
  store ptr %r52, ptr %r53
  call void @bs_inc_rc(ptr %r52)
  %r54 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r55 = call ptr @bs_alloc(i32 7, i32 19, i64 24)
  %r56 = getelementptr inbounds i8, ptr %r55, i64 16
  store i64 19, ptr %r56
  %r57 = load ptr, ptr %r11
  %r58 = getelementptr inbounds i8, ptr %r57, i64 16
  %r59 = load ptr, ptr %r58
  call void @bs_inc_rc(ptr %r59)
  %r60 = ptrtoint ptr %r59 to i64
  %r61 = getelementptr inbounds i8, ptr %r55, i64 24
  store i64 %r60, ptr %r61
  %r62 = load ptr, ptr %r53
  call void @bs_inc_rc(ptr %r62)
  %r63 = ptrtoint ptr %r62 to i64
  %r64 = getelementptr inbounds i8, ptr %r55, i64 32
  store i64 %r63, ptr %r64
  call void @bs_inc_rc(ptr %r55)
  %r65 = getelementptr inbounds i8, ptr %r54, i64 16
  store ptr %r55, ptr %r65
  %r66 = load ptr, ptr %r11
  %r67 = getelementptr inbounds i8, ptr %r66, i64 24
  %r68 = load i64, ptr %r67
  %r69 = add i64 %r68, 2
  %r70 = getelementptr inbounds i8, ptr %r54, i64 24
  store i64 %r69, ptr %r70
  store ptr %r54, ptr %r11
  br label %w_c_1
if_e_7:
  br label %if_x_8
if_x_8:
  %r71 = load i64, ptr %r40
  %r72 = load ptr, ptr %r28
  %r73 = call i8 @bs_str_eq(ptr %r72, ptr @.str_9)
  %r74 = icmp ne i8 %r73, 0
  store i64 0, ptr %r75
  br i1 %r74, label %if_t_9, label %if_e_10
if_t_9:
  %r76 = load ptr, ptr %r1
  %r77 = load ptr, ptr %r11
  %r78 = getelementptr inbounds i8, ptr %r77, i64 24
  %r79 = load i64, ptr %r78
  %r80 = add i64 %r79, 1
  %r81 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r76, i64 %r80)
  store i64 %r81, ptr %r82
  %r83 = call ptr @bs_list_alloc(i64 0)
  store ptr %r83, ptr %r84
  br label %w_c_12
w_c_12:
  %r86 = load i64, ptr %r82
  %r87 = load i64, ptr %r7
  %r88 = icmp slt i64 %r86, %r87
  store i1 %r88, ptr %r85
  br i1 %r88, label %sc_rhs_15, label %sc_end_16
sc_rhs_15:
  %r89 = load ptr, ptr %r1
  %r90 = load i64, ptr %r82
  %r91 = getelementptr inbounds i8, ptr %r89, i64 24
  %r92 = load ptr, ptr %r91
  %r93 = getelementptr inbounds i64, ptr %r92, i64 %r90
  %r94 = load i64, ptr %r93
  %r95 = inttoptr i64 %r94 to ptr
  %r96 = getelementptr inbounds i8, ptr %r95, i64 24
  %r97 = load ptr, ptr %r96
  %r98 = call i8 @bs_str_eq(ptr %r97, ptr @.str_10)
  %r99 = icmp eq i8 %r98, 0
  store i1 %r99, ptr %r85
  br label %sc_end_16
sc_end_16:
  %r100 = load i1, ptr %r85
  br i1 %r100, label %w_b_13, label %w_e_14
w_b_13:
  %r101 = load ptr, ptr %r1
  %r102 = load i64, ptr %r82
  %r103 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r101, i64 %r102)
  store ptr %r103, ptr %r104
  %r105 = load ptr, ptr %r84
  %r106 = load ptr, ptr %r104
  %r107 = getelementptr inbounds i8, ptr %r106, i64 16
  %r108 = load ptr, ptr %r107
  call void @bs_inc_rc(ptr %r108)
  %r109 = ptrtoint ptr %r108 to i64
  %r110 = call ptr @bs_list_push(ptr %r105, i64 %r109)
  store ptr %r110, ptr %r84
  %r111 = load ptr, ptr %r1
  %r112 = load ptr, ptr %r104
  %r113 = getelementptr inbounds i8, ptr %r112, i64 24
  %r114 = load i64, ptr %r113
  %r115 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r111, i64 %r114)
  store i64 %r115, ptr %r82
  %r117 = load i64, ptr %r82
  %r118 = load i64, ptr %r7
  %r119 = icmp slt i64 %r117, %r118
  store i1 %r119, ptr %r116
  br i1 %r119, label %sc_rhs_17, label %sc_end_18
sc_rhs_17:
  %r120 = load ptr, ptr %r1
  %r121 = load i64, ptr %r82
  %r122 = getelementptr inbounds i8, ptr %r120, i64 24
  %r123 = load ptr, ptr %r122
  %r124 = getelementptr inbounds i64, ptr %r123, i64 %r121
  %r125 = load i64, ptr %r124
  %r126 = inttoptr i64 %r125 to ptr
  %r127 = getelementptr inbounds i8, ptr %r126, i64 24
  %r128 = load ptr, ptr %r127
  %r129 = call i8 @bs_str_eq(ptr %r128, ptr @.str_19)
  %r130 = icmp ne i8 %r129, 0
  store i1 %r130, ptr %r116
  br label %sc_end_18
sc_end_18:
  %r131 = load i1, ptr %r116
  store i64 0, ptr %r132
  br i1 %r131, label %if_t_19, label %if_e_20
if_t_19:
  %r133 = load ptr, ptr %r1
  %r134 = load i64, ptr %r82
  %r135 = add i64 %r134, 1
  %r136 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r133, i64 %r135)
  store i64 %r136, ptr %r82
  store i64 0, ptr %r132
  br label %if_x_21
if_e_20:
  br label %w_e_14
if_x_21:
  %r137 = load i64, ptr %r132
  %r138 = load ptr, ptr %r104
  call void @bs_dec_rc(ptr %r138)
  br label %w_c_12
w_e_14:
  %r140 = load i64, ptr %r82
  %r141 = load i64, ptr %r7
  %r142 = icmp slt i64 %r140, %r141
  store i1 %r142, ptr %r139
  br i1 %r142, label %sc_rhs_22, label %sc_end_23
sc_rhs_22:
  %r143 = load ptr, ptr %r1
  %r144 = load i64, ptr %r82
  %r145 = getelementptr inbounds i8, ptr %r143, i64 24
  %r146 = load ptr, ptr %r145
  %r147 = getelementptr inbounds i64, ptr %r146, i64 %r144
  %r148 = load i64, ptr %r147
  %r149 = inttoptr i64 %r148 to ptr
  %r150 = getelementptr inbounds i8, ptr %r149, i64 24
  %r151 = load ptr, ptr %r150
  %r152 = call i8 @bs_str_eq(ptr %r151, ptr @.str_10)
  %r153 = icmp ne i8 %r152, 0
  store i1 %r153, ptr %r139
  br label %sc_end_23
sc_end_23:
  %r154 = load i1, ptr %r139
  store i64 0, ptr %r155
  br i1 %r154, label %if_t_24, label %if_e_25
if_t_24:
  %r156 = load i64, ptr %r82
  %r157 = add i64 %r156, 1
  store i64 %r157, ptr %r82
  store i64 0, ptr %r155
  br label %if_x_26
if_e_25:
  br label %if_x_26
if_x_26:
  %r158 = load i64, ptr %r155
  %r159 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r160 = call ptr @bs_alloc(i32 7, i32 18, i64 24)
  %r161 = getelementptr inbounds i8, ptr %r160, i64 16
  store i64 18, ptr %r161
  %r162 = load ptr, ptr %r11
  %r163 = getelementptr inbounds i8, ptr %r162, i64 16
  %r164 = load ptr, ptr %r163
  call void @bs_inc_rc(ptr %r164)
  %r165 = ptrtoint ptr %r164 to i64
  %r166 = getelementptr inbounds i8, ptr %r160, i64 24
  store i64 %r165, ptr %r166
  %r167 = load ptr, ptr %r84
  call void @bs_inc_rc(ptr %r167)
  %r168 = ptrtoint ptr %r167 to i64
  %r169 = getelementptr inbounds i8, ptr %r160, i64 32
  store i64 %r168, ptr %r169
  call void @bs_inc_rc(ptr %r160)
  %r170 = getelementptr inbounds i8, ptr %r159, i64 16
  store ptr %r160, ptr %r170
  %r171 = load i64, ptr %r82
  %r172 = getelementptr inbounds i8, ptr %r159, i64 24
  store i64 %r171, ptr %r172
  store ptr %r159, ptr %r11
  br label %w_c_1
if_e_10:
  br label %if_x_11
if_x_11:
  %r173 = load i64, ptr %r75
  %r174 = load ptr, ptr %r28
  %r175 = call i8 @bs_str_eq(ptr %r174, ptr @.str_17)
  %r176 = icmp ne i8 %r175, 0
  store i64 0, ptr %r177
  br i1 %r176, label %if_t_27, label %if_e_28
if_t_27:
  %r178 = load ptr, ptr %r1
  %r179 = load ptr, ptr %r11
  %r180 = getelementptr inbounds i8, ptr %r179, i64 24
  %r181 = load i64, ptr %r180
  %r182 = add i64 %r181, 1
  %r183 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r178, i64 %r182)
  store ptr %r183, ptr %r184
  %r185 = load ptr, ptr %r1
  %r186 = load ptr, ptr %r184
  %r187 = getelementptr inbounds i8, ptr %r186, i64 24
  %r188 = load i64, ptr %r187
  %r189 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r185, i64 %r188)
  store i64 %r189, ptr %r190
  %r192 = load i64, ptr %r190
  %r193 = load i64, ptr %r7
  %r194 = icmp slt i64 %r192, %r193
  store i1 %r194, ptr %r191
  br i1 %r194, label %sc_rhs_30, label %sc_end_31
sc_rhs_30:
  %r195 = load ptr, ptr %r1
  %r196 = load i64, ptr %r190
  %r197 = getelementptr inbounds i8, ptr %r195, i64 24
  %r198 = load ptr, ptr %r197
  %r199 = getelementptr inbounds i64, ptr %r198, i64 %r196
  %r200 = load i64, ptr %r199
  %r201 = inttoptr i64 %r200 to ptr
  %r202 = getelementptr inbounds i8, ptr %r201, i64 24
  %r203 = load ptr, ptr %r202
  %r204 = call i8 @bs_str_eq(ptr %r203, ptr @.str_18)
  %r205 = icmp ne i8 %r204, 0
  store i1 %r205, ptr %r191
  br label %sc_end_31
sc_end_31:
  %r206 = load i1, ptr %r191
  store i64 0, ptr %r207
  br i1 %r206, label %if_t_32, label %if_e_33
if_t_32:
  %r208 = load i64, ptr %r190
  %r209 = add i64 %r208, 1
  store i64 %r209, ptr %r190
  store i64 0, ptr %r207
  br label %if_x_34
if_e_33:
  br label %if_x_34
if_x_34:
  %r210 = load i64, ptr %r207
  %r211 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r212 = call ptr @bs_alloc(i32 7, i32 20, i64 24)
  %r213 = getelementptr inbounds i8, ptr %r212, i64 16
  store i64 20, ptr %r213
  %r214 = load ptr, ptr %r11
  %r215 = getelementptr inbounds i8, ptr %r214, i64 16
  %r216 = load ptr, ptr %r215
  call void @bs_inc_rc(ptr %r216)
  %r217 = ptrtoint ptr %r216 to i64
  %r218 = getelementptr inbounds i8, ptr %r212, i64 24
  store i64 %r217, ptr %r218
  %r219 = load ptr, ptr %r184
  %r220 = getelementptr inbounds i8, ptr %r219, i64 16
  %r221 = load ptr, ptr %r220
  call void @bs_inc_rc(ptr %r221)
  %r222 = ptrtoint ptr %r221 to i64
  %r223 = getelementptr inbounds i8, ptr %r212, i64 32
  store i64 %r222, ptr %r223
  call void @bs_inc_rc(ptr %r212)
  %r224 = getelementptr inbounds i8, ptr %r211, i64 16
  store ptr %r212, ptr %r224
  %r225 = load i64, ptr %r190
  %r226 = getelementptr inbounds i8, ptr %r211, i64 24
  store i64 %r225, ptr %r226
  store ptr %r211, ptr %r11
  br label %w_c_1
if_e_28:
  br label %if_x_29
if_x_29:
  %r227 = load i64, ptr %r177
  %r230 = load ptr, ptr %r28
  %r231 = call i8 @bs_str_eq(ptr %r230, ptr @.str_31)
  %r232 = icmp ne i8 %r231, 0
  store i1 %r232, ptr %r229
  br i1 %r232, label %sc_rhs_35, label %sc_end_36
sc_rhs_35:
  %r233 = load ptr, ptr %r11
  %r234 = getelementptr inbounds i8, ptr %r233, i64 24
  %r235 = load i64, ptr %r234
  %r236 = add i64 %r235, 1
  %r237 = load i64, ptr %r7
  %r238 = icmp slt i64 %r236, %r237
  store i1 %r238, ptr %r229
  br label %sc_end_36
sc_end_36:
  %r239 = load i1, ptr %r229
  store i1 %r239, ptr %r228
  br i1 %r239, label %sc_rhs_37, label %sc_end_38
sc_rhs_37:
  %r240 = load ptr, ptr %r1
  %r241 = load ptr, ptr %r11
  %r242 = getelementptr inbounds i8, ptr %r241, i64 24
  %r243 = load i64, ptr %r242
  %r244 = add i64 %r243, 1
  %r245 = getelementptr inbounds i8, ptr %r240, i64 24
  %r246 = load ptr, ptr %r245
  %r247 = getelementptr inbounds i64, ptr %r246, i64 %r244
  %r248 = load i64, ptr %r247
  %r249 = inttoptr i64 %r248 to ptr
  %r250 = getelementptr inbounds i8, ptr %r249, i64 24
  %r251 = load ptr, ptr %r250
  %r252 = call i8 @bs_str_eq(ptr %r251, ptr @.str_23)
  %r253 = icmp ne i8 %r252, 0
  store i1 %r253, ptr %r228
  br label %sc_end_38
sc_end_38:
  %r254 = load i1, ptr %r228
  store i64 0, ptr %r255
  br i1 %r254, label %if_t_39, label %if_e_40
if_t_39:
  %r256 = load ptr, ptr %r1
  %r257 = load ptr, ptr %r11
  %r258 = getelementptr inbounds i8, ptr %r257, i64 24
  %r259 = load i64, ptr %r258
  %r260 = add i64 %r259, 2
  %r261 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r256, i64 %r260)
  store i64 %r261, ptr %r262
  %r263 = call ptr @bs_list_alloc(i64 0)
  store ptr %r263, ptr %r264
  %r265 = call ptr @bs_list_alloc(i64 0)
  store ptr %r265, ptr %r266
  br label %w_c_42
w_c_42:
  %r268 = load i64, ptr %r262
  %r269 = load i64, ptr %r7
  %r270 = icmp slt i64 %r268, %r269
  store i1 %r270, ptr %r267
  br i1 %r270, label %sc_rhs_45, label %sc_end_46
sc_rhs_45:
  %r271 = load ptr, ptr %r1
  %r272 = load i64, ptr %r262
  %r273 = getelementptr inbounds i8, ptr %r271, i64 24
  %r274 = load ptr, ptr %r273
  %r275 = getelementptr inbounds i64, ptr %r274, i64 %r272
  %r276 = load i64, ptr %r275
  %r277 = inttoptr i64 %r276 to ptr
  %r278 = getelementptr inbounds i8, ptr %r277, i64 24
  %r279 = load ptr, ptr %r278
  %r280 = call i8 @bs_str_eq(ptr %r279, ptr @.str_24)
  %r281 = icmp eq i8 %r280, 0
  store i1 %r281, ptr %r267
  br label %sc_end_46
sc_end_46:
  %r282 = load i1, ptr %r267
  br i1 %r282, label %w_b_43, label %w_e_44
w_b_43:
  %r283 = load ptr, ptr %r1
  %r284 = load i64, ptr %r262
  %r285 = getelementptr inbounds i8, ptr %r283, i64 24
  %r286 = load ptr, ptr %r285
  %r287 = getelementptr inbounds i64, ptr %r286, i64 %r284
  %r288 = load i64, ptr %r287
  %r289 = inttoptr i64 %r288 to ptr
  %r290 = getelementptr inbounds i8, ptr %r289, i64 24
  %r291 = load ptr, ptr %r290
  store ptr %r291, ptr %r292
  call void @bs_inc_rc(ptr %r291)
  %r293 = load i64, ptr %r262
  %r294 = add i64 %r293, 1
  store i64 %r294, ptr %r262
  %r296 = load i64, ptr %r262
  %r297 = load i64, ptr %r7
  %r298 = icmp slt i64 %r296, %r297
  store i1 %r298, ptr %r295
  br i1 %r298, label %sc_rhs_47, label %sc_end_48
sc_rhs_47:
  %r299 = load ptr, ptr %r1
  %r300 = load i64, ptr %r262
  %r301 = getelementptr inbounds i8, ptr %r299, i64 24
  %r302 = load ptr, ptr %r301
  %r303 = getelementptr inbounds i64, ptr %r302, i64 %r300
  %r304 = load i64, ptr %r303
  %r305 = inttoptr i64 %r304 to ptr
  %r306 = getelementptr inbounds i8, ptr %r305, i64 24
  %r307 = load ptr, ptr %r306
  %r308 = call i8 @bs_str_eq(ptr %r307, ptr @.str_29)
  %r309 = icmp ne i8 %r308, 0
  store i1 %r309, ptr %r295
  br label %sc_end_48
sc_end_48:
  %r310 = load i1, ptr %r295
  store i64 0, ptr %r311
  br i1 %r310, label %if_t_49, label %if_e_50
if_t_49:
  %r312 = load ptr, ptr %r1
  %r313 = load i64, ptr %r262
  %r314 = add i64 %r313, 1
  %r315 = call ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %r312, i64 %r314)
  store ptr %r315, ptr %r316
  %r317 = load ptr, ptr %r264
  %r318 = load ptr, ptr %r292
  call void @bs_inc_rc(ptr %r318)
  %r319 = ptrtoint ptr %r318 to i64
  %r320 = call ptr @bs_list_push(ptr %r317, i64 %r319)
  store ptr %r320, ptr %r264
  %r321 = load ptr, ptr %r266
  %r322 = load ptr, ptr %r316
  %r323 = getelementptr inbounds i8, ptr %r322, i64 16
  %r324 = load ptr, ptr %r323
  call void @bs_inc_rc(ptr %r324)
  %r325 = ptrtoint ptr %r324 to i64
  %r326 = call ptr @bs_list_push(ptr %r321, i64 %r325)
  store ptr %r326, ptr %r266
  %r327 = load ptr, ptr %r1
  %r328 = load ptr, ptr %r316
  %r329 = getelementptr inbounds i8, ptr %r328, i64 24
  %r330 = load i64, ptr %r329
  %r331 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r327, i64 %r330)
  store i64 %r331, ptr %r262
  %r332 = load ptr, ptr %r316
  call void @bs_dec_rc(ptr %r332)
  store i64 0, ptr %r311
  br label %if_x_51
if_e_50:
  %r333 = load ptr, ptr %r264
  %r334 = load ptr, ptr %r292
  call void @bs_inc_rc(ptr %r334)
  %r335 = ptrtoint ptr %r334 to i64
  %r336 = call ptr @bs_list_push(ptr %r333, i64 %r335)
  store ptr %r336, ptr %r264
  %r337 = load ptr, ptr %r266
  %r338 = call ptr @bs_alloc(i32 7, i32 15, i64 16)
  %r339 = getelementptr inbounds i8, ptr %r338, i64 16
  store i64 15, ptr %r339
  %r340 = load ptr, ptr %r292
  call void @bs_inc_rc(ptr %r340)
  %r341 = ptrtoint ptr %r340 to i64
  %r342 = getelementptr inbounds i8, ptr %r338, i64 24
  store i64 %r341, ptr %r342
  call void @bs_inc_rc(ptr %r338)
  %r343 = ptrtoint ptr %r338 to i64
  %r344 = call ptr @bs_list_push(ptr %r337, i64 %r343)
  store ptr %r344, ptr %r266
  %r345 = load ptr, ptr %r1
  %r346 = load i64, ptr %r262
  %r347 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r345, i64 %r346)
  store i64 %r347, ptr %r262
  store i64 0, ptr %r311
  br label %if_x_51
if_x_51:
  %r348 = load i64, ptr %r311
  %r350 = load i64, ptr %r262
  %r351 = load i64, ptr %r7
  %r352 = icmp slt i64 %r350, %r351
  store i1 %r352, ptr %r349
  br i1 %r352, label %sc_rhs_52, label %sc_end_53
sc_rhs_52:
  %r353 = load ptr, ptr %r1
  %r354 = load i64, ptr %r262
  %r355 = getelementptr inbounds i8, ptr %r353, i64 24
  %r356 = load ptr, ptr %r355
  %r357 = getelementptr inbounds i64, ptr %r356, i64 %r354
  %r358 = load i64, ptr %r357
  %r359 = inttoptr i64 %r358 to ptr
  %r360 = getelementptr inbounds i8, ptr %r359, i64 24
  %r361 = load ptr, ptr %r360
  %r362 = call i8 @bs_str_eq(ptr %r361, ptr @.str_19)
  %r363 = icmp ne i8 %r362, 0
  store i1 %r363, ptr %r349
  br label %sc_end_53
sc_end_53:
  %r364 = load i1, ptr %r349
  store i64 0, ptr %r365
  br i1 %r364, label %if_t_54, label %if_e_55
if_t_54:
  %r366 = load ptr, ptr %r1
  %r367 = load i64, ptr %r262
  %r368 = add i64 %r367, 1
  %r369 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r366, i64 %r368)
  store i64 %r369, ptr %r262
  store i64 0, ptr %r365
  br label %if_x_56
if_e_55:
  br label %w_e_44
if_x_56:
  %r370 = load i64, ptr %r365
  %r371 = load ptr, ptr %r292
  call void @bs_dec_rc(ptr %r371)
  br label %w_c_42
w_e_44:
  %r373 = load i64, ptr %r262
  %r374 = load i64, ptr %r7
  %r375 = icmp slt i64 %r373, %r374
  store i1 %r375, ptr %r372
  br i1 %r375, label %sc_rhs_57, label %sc_end_58
sc_rhs_57:
  %r376 = load ptr, ptr %r1
  %r377 = load i64, ptr %r262
  %r378 = getelementptr inbounds i8, ptr %r376, i64 24
  %r379 = load ptr, ptr %r378
  %r380 = getelementptr inbounds i64, ptr %r379, i64 %r377
  %r381 = load i64, ptr %r380
  %r382 = inttoptr i64 %r381 to ptr
  %r383 = getelementptr inbounds i8, ptr %r382, i64 24
  %r384 = load ptr, ptr %r383
  %r385 = call i8 @bs_str_eq(ptr %r384, ptr @.str_24)
  %r386 = icmp ne i8 %r385, 0
  store i1 %r386, ptr %r372
  br label %sc_end_58
sc_end_58:
  %r387 = load i1, ptr %r372
  store i64 0, ptr %r388
  br i1 %r387, label %if_t_59, label %if_e_60
if_t_59:
  %r389 = load i64, ptr %r262
  %r390 = add i64 %r389, 1
  store i64 %r390, ptr %r262
  store i64 0, ptr %r388
  br label %if_x_61
if_e_60:
  br label %if_x_61
if_x_61:
  %r391 = load i64, ptr %r388
  %r392 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r393 = call ptr @bs_alloc(i32 7, i32 23, i64 32)
  %r394 = getelementptr inbounds i8, ptr %r393, i64 16
  store i64 23, ptr %r394
  %r395 = load ptr, ptr %r11
  %r396 = getelementptr inbounds i8, ptr %r395, i64 16
  %r397 = load ptr, ptr %r396
  call void @bs_inc_rc(ptr %r397)
  %r398 = ptrtoint ptr %r397 to i64
  %r399 = getelementptr inbounds i8, ptr %r393, i64 24
  store i64 %r398, ptr %r399
  %r400 = load ptr, ptr %r264
  call void @bs_inc_rc(ptr %r400)
  %r401 = ptrtoint ptr %r400 to i64
  %r402 = getelementptr inbounds i8, ptr %r393, i64 32
  store i64 %r401, ptr %r402
  %r403 = load ptr, ptr %r266
  call void @bs_inc_rc(ptr %r403)
  %r404 = ptrtoint ptr %r403 to i64
  %r405 = getelementptr inbounds i8, ptr %r393, i64 40
  store i64 %r404, ptr %r405
  call void @bs_inc_rc(ptr %r393)
  %r406 = getelementptr inbounds i8, ptr %r392, i64 16
  store ptr %r393, ptr %r406
  %r407 = load i64, ptr %r262
  %r408 = getelementptr inbounds i8, ptr %r392, i64 24
  store i64 %r407, ptr %r408
  store ptr %r392, ptr %r11
  br label %w_c_1
if_e_40:
  br label %if_x_41
if_x_41:
  %r409 = load i64, ptr %r255
  %r410 = load ptr, ptr %r28
  %r411 = call i8 @bs_str_eq(ptr %r410, ptr @.str_32)
  %r412 = icmp ne i8 %r411, 0
  store i64 0, ptr %r413
  br i1 %r412, label %if_t_62, label %if_e_63
if_t_62:
  %r414 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r415 = call ptr @bs_alloc(i32 7, i32 25, i64 16)
  %r416 = getelementptr inbounds i8, ptr %r415, i64 16
  store i64 25, ptr %r416
  %r417 = load ptr, ptr %r11
  %r418 = getelementptr inbounds i8, ptr %r417, i64 16
  %r419 = load ptr, ptr %r418
  call void @bs_inc_rc(ptr %r419)
  %r420 = ptrtoint ptr %r419 to i64
  %r421 = getelementptr inbounds i8, ptr %r415, i64 24
  store i64 %r420, ptr %r421
  call void @bs_inc_rc(ptr %r415)
  %r422 = getelementptr inbounds i8, ptr %r414, i64 16
  store ptr %r415, ptr %r422
  %r423 = load ptr, ptr %r11
  %r424 = getelementptr inbounds i8, ptr %r423, i64 24
  %r425 = load i64, ptr %r424
  %r426 = add i64 %r425, 1
  %r427 = getelementptr inbounds i8, ptr %r414, i64 24
  store i64 %r426, ptr %r427
  store ptr %r414, ptr %r11
  br label %w_c_1
if_e_63:
  br label %if_x_64
if_x_64:
  %r428 = load i64, ptr %r413
  br label %w_e_3
w_e_3:
  %r429 = load ptr, ptr %r11
  call void @bs_inc_rc(ptr %r429)
  %r430 = load ptr, ptr %r11
  %r431 = icmp ne ptr %r430, %r429
  br i1 %r431, label %arc_d_65, label %arc_s_66
arc_d_65:
  call void @bs_dec_rc(ptr %r430)
  br label %arc_s_66
arc_s_66:
  ret ptr %r429
}

define ptr @bs_fn_core_full_parser_bs_parse_unary(ptr %arg_toks, i64 %arg_pos) {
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

define ptr @bs_fn_core_full_parser_bs_parse_mul(ptr %arg_toks, i64 %arg_pos) {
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

define ptr @bs_fn_core_full_parser_bs_parse_add(ptr %arg_toks, i64 %arg_pos) {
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

define ptr @bs_fn_core_full_parser_bs_parse_bit(ptr %arg_toks, i64 %arg_pos) {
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

define ptr @bs_fn_core_full_parser_bs_parse_cmp(ptr %arg_toks, i64 %arg_pos) {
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

define ptr @bs_fn_core_full_parser_bs_parse_eq(ptr %arg_toks, i64 %arg_pos) {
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

define ptr @bs_fn_core_full_parser_bs_parse_and(ptr %arg_toks, i64 %arg_pos) {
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

define ptr @bs_fn_core_full_parser_bs_parse_or(ptr %arg_toks, i64 %arg_pos) {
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

define ptr @bs_fn_core_full_parser_bs_parse_coalesce(ptr %arg_toks, i64 %arg_pos) {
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

define ptr @bs_fn_core_full_parser_bs_parse_expr(ptr %arg_toks, i64 %arg_pos) {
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

define ptr @bs_fn_core_full_parser_bs_parse_stmt(ptr %arg_toks, i64 %arg_pos) {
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

define ptr @bs_fn_core_full_parser_bs_parse_block(ptr %arg_toks, i64 %arg_pos) {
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
  %r22 = alloca i64
  %r29 = alloca i1
  %r45 = alloca i64
  %r56 = alloca ptr
  %r57 = alloca i1
  %r58 = alloca i1
  %r80 = alloca i64
  %r83 = alloca i1
  %r108 = alloca ptr
  %r109 = alloca i1
  %r110 = alloca i1
  %r122 = alloca i64
  %r134 = alloca i64
  %r142 = alloca i64
  %r146 = alloca ptr
  %r148 = alloca ptr
  %r149 = alloca i1
  %r150 = alloca i1
  %r189 = alloca i64
  %r192 = alloca i1
  %r208 = alloca i1
  %r232 = alloca i64
  %r251 = alloca i64
  %r267 = alloca i64
  %r283 = alloca i1
  %r295 = alloca i64
  %r301 = alloca i64
  %r313 = alloca ptr
  %r314 = alloca i64
  %r354 = alloca i64
  %r357 = alloca i64
  %r372 = alloca i64
  %r387 = alloca i64
  %r392 = alloca i64
  %r400 = alloca i1
  %r404 = alloca i64
  %r410 = alloca i64
  %r422 = alloca ptr
  %r423 = alloca i1
  %r432 = alloca i64
  %r443 = alloca ptr
  %r448 = alloca i1
  %r464 = alloca i64
  %r469 = alloca ptr
  %r476 = alloca i1
  %r492 = alloca i64
  %r503 = alloca ptr
  %r506 = alloca i1
  %r522 = alloca i64
  %r529 = alloca ptr
  %r545 = alloca i1
  %r561 = alloca i64
  %r567 = alloca i1
  %r583 = alloca i64
  %r598 = alloca i1
  %r607 = alloca i64
  %r618 = alloca ptr
  %r623 = alloca i1
  %r639 = alloca i64
  %r644 = alloca ptr
  %r651 = alloca i1
  %r667 = alloca i64
  %r678 = alloca ptr
  %r682 = alloca ptr
  %r683 = alloca i1
  %r699 = alloca i64
  %r704 = alloca i1
  %r723 = alloca ptr
  %r735 = alloca i1
  %r751 = alloca i64
  %r758 = alloca i1
  %r774 = alloca i64
  %r790 = alloca i1
  %r806 = alloca i64
  %r812 = alloca i1
  %r828 = alloca i64
  %r843 = alloca i1
  %r852 = alloca i64
  %r863 = alloca ptr
  %r868 = alloca i1
  %r884 = alloca i64
  %r889 = alloca ptr
  %r896 = alloca i1
  %r912 = alloca i64
  %r923 = alloca ptr
  %r926 = alloca i1
  %r942 = alloca i64
  %r949 = alloca ptr
  %r965 = alloca i1
  %r981 = alloca i64
  %r987 = alloca i1
  %r1003 = alloca i64
  %r1007 = alloca ptr
  %r1011 = alloca i1
  %r1027 = alloca i64
  %r1032 = alloca ptr
  %r1044 = alloca ptr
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
  store i64 0, ptr %r22
  br label %w_c_1
w_c_1:
  %r23 = load i64, ptr %r22
  %r24 = load i64, ptr %r10
  %r25 = icmp slt i64 %r23, %r24
  br i1 %r25, label %w_b_2, label %w_e_3
w_b_2:
  %r26 = load ptr, ptr %r5
  %r27 = load i64, ptr %r22
  %r28 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r26, i64 %r27)
  store i64 %r28, ptr %r22
  %r30 = load i64, ptr %r22
  %r31 = load i64, ptr %r10
  %r32 = icmp sge i64 %r30, %r31
  store i1 %r32, ptr %r29
  br i1 %r32, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r33 = load ptr, ptr %r5
  %r34 = load i64, ptr %r22
  %r35 = getelementptr inbounds i8, ptr %r33, i64 24
  %r36 = load ptr, ptr %r35
  %r37 = getelementptr inbounds i64, ptr %r36, i64 %r34
  %r38 = load i64, ptr %r37
  %r39 = inttoptr i64 %r38 to ptr
  %r40 = getelementptr inbounds i8, ptr %r39, i64 24
  %r41 = load ptr, ptr %r40
  %r42 = call i8 @bs_str_eq(ptr %r41, ptr @.str_3)
  %r43 = icmp ne i8 %r42, 0
  store i1 %r43, ptr %r29
  br label %sc_end_5
sc_end_5:
  %r44 = load i1, ptr %r29
  store i64 0, ptr %r45
  br i1 %r44, label %if_t_6, label %if_e_7
if_t_6:
  br label %w_e_3
if_e_7:
  br label %if_x_8
if_x_8:
  %r46 = load i64, ptr %r45
  %r47 = load ptr, ptr %r5
  %r48 = load i64, ptr %r22
  %r49 = getelementptr inbounds i8, ptr %r47, i64 24
  %r50 = load ptr, ptr %r49
  %r51 = getelementptr inbounds i64, ptr %r50, i64 %r48
  %r52 = load i64, ptr %r51
  %r53 = inttoptr i64 %r52 to ptr
  %r54 = getelementptr inbounds i8, ptr %r53, i64 24
  %r55 = load ptr, ptr %r54
  store ptr %r55, ptr %r56
  call void @bs_inc_rc(ptr %r55)
  %r59 = load ptr, ptr %r56
  %r60 = call i8 @bs_str_eq(ptr %r59, ptr @.str_59)
  %r61 = icmp ne i8 %r60, 0
  store i1 %r61, ptr %r58
  br i1 %r61, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r62 = load i64, ptr %r22
  %r63 = add i64 %r62, 1
  %r64 = load i64, ptr %r10
  %r65 = icmp slt i64 %r63, %r64
  store i1 %r65, ptr %r58
  br label %sc_end_10
sc_end_10:
  %r66 = load i1, ptr %r58
  store i1 %r66, ptr %r57
  br i1 %r66, label %sc_rhs_11, label %sc_end_12
sc_rhs_11:
  %r67 = load ptr, ptr %r5
  %r68 = load i64, ptr %r22
  %r69 = add i64 %r68, 1
  %r70 = getelementptr inbounds i8, ptr %r67, i64 24
  %r71 = load ptr, ptr %r70
  %r72 = getelementptr inbounds i64, ptr %r71, i64 %r69
  %r73 = load i64, ptr %r72
  %r74 = inttoptr i64 %r73 to ptr
  %r75 = getelementptr inbounds i8, ptr %r74, i64 24
  %r76 = load ptr, ptr %r75
  %r77 = call i8 @bs_str_eq(ptr %r76, ptr @.str_60)
  %r78 = icmp ne i8 %r77, 0
  store i1 %r78, ptr %r57
  br label %sc_end_12
sc_end_12:
  %r79 = load i1, ptr %r57
  store i64 0, ptr %r80
  br i1 %r79, label %if_t_13, label %if_e_14
if_t_13:
  store i1 false, ptr %r11
  %r81 = load i64, ptr %r22
  %r82 = add i64 %r81, 2
  store i64 %r82, ptr %r22
  br label %w_c_16
w_c_16:
  %r84 = load i64, ptr %r22
  %r85 = load i64, ptr %r10
  %r86 = icmp slt i64 %r84, %r85
  store i1 %r86, ptr %r83
  br i1 %r86, label %sc_rhs_19, label %sc_end_20
sc_rhs_19:
  %r87 = load ptr, ptr %r5
  %r88 = load i64, ptr %r22
  %r89 = getelementptr inbounds i8, ptr %r87, i64 24
  %r90 = load ptr, ptr %r89
  %r91 = getelementptr inbounds i64, ptr %r90, i64 %r88
  %r92 = load i64, ptr %r91
  %r93 = inttoptr i64 %r92 to ptr
  %r94 = getelementptr inbounds i8, ptr %r93, i64 24
  %r95 = load ptr, ptr %r94
  %r96 = call i8 @bs_str_eq(ptr %r95, ptr @.str_24)
  %r97 = icmp eq i8 %r96, 0
  store i1 %r97, ptr %r83
  br label %sc_end_20
sc_end_20:
  %r98 = load i1, ptr %r83
  br i1 %r98, label %w_b_17, label %w_e_18
w_b_17:
  %r99 = load ptr, ptr %r5
  %r100 = load i64, ptr %r22
  %r101 = getelementptr inbounds i8, ptr %r99, i64 24
  %r102 = load ptr, ptr %r101
  %r103 = getelementptr inbounds i64, ptr %r102, i64 %r100
  %r104 = load i64, ptr %r103
  %r105 = inttoptr i64 %r104 to ptr
  %r106 = getelementptr inbounds i8, ptr %r105, i64 24
  %r107 = load ptr, ptr %r106
  store ptr %r107, ptr %r108
  call void @bs_inc_rc(ptr %r107)
  %r111 = load ptr, ptr %r108
  %r112 = call i8 @bs_str_eq(ptr %r111, ptr @.str_23)
  %r113 = icmp eq i8 %r112, 0
  store i1 %r113, ptr %r110
  br i1 %r113, label %sc_rhs_21, label %sc_end_22
sc_rhs_21:
  %r114 = load ptr, ptr %r108
  %r115 = call i8 @bs_str_eq(ptr %r114, ptr @.str_19)
  %r116 = icmp eq i8 %r115, 0
  store i1 %r116, ptr %r110
  br label %sc_end_22
sc_end_22:
  %r117 = load i1, ptr %r110
  store i1 %r117, ptr %r109
  br i1 %r117, label %sc_rhs_23, label %sc_end_24
sc_rhs_23:
  %r118 = load ptr, ptr %r108
  %r119 = call i8 @bs_str_eq(ptr %r118, ptr @.str_1)
  %r120 = icmp eq i8 %r119, 0
  store i1 %r120, ptr %r109
  br label %sc_end_24
sc_end_24:
  %r121 = load i1, ptr %r109
  store i64 0, ptr %r122
  br i1 %r121, label %if_t_25, label %if_e_26
if_t_25:
  %r123 = load ptr, ptr %r13
  %r124 = load ptr, ptr %r108
  call void @bs_inc_rc(ptr %r124)
  %r125 = ptrtoint ptr %r124 to i64
  %r126 = call ptr @bs_list_push(ptr %r123, i64 %r125)
  store ptr %r126, ptr %r13
  store i64 0, ptr %r122
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r127 = load i64, ptr %r122
  %r128 = load i64, ptr %r22
  %r129 = add i64 %r128, 1
  store i64 %r129, ptr %r22
  %r130 = load ptr, ptr %r108
  call void @bs_dec_rc(ptr %r130)
  br label %w_c_16
w_e_18:
  %r131 = load i64, ptr %r22
  %r132 = load i64, ptr %r10
  %r133 = icmp slt i64 %r131, %r132
  store i64 0, ptr %r134
  br i1 %r133, label %if_t_28, label %if_e_29
if_t_28:
  %r135 = load i64, ptr %r22
  %r136 = add i64 %r135, 1
  store i64 %r136, ptr %r22
  store i64 0, ptr %r134
  br label %if_x_30
if_e_29:
  br label %if_x_30
if_x_30:
  %r137 = load i64, ptr %r134
  br label %w_c_1
if_e_14:
  br label %if_x_15
if_x_15:
  %r138 = load i64, ptr %r80
  %r139 = load ptr, ptr %r56
  %r140 = call i8 @bs_str_eq(ptr %r139, ptr @.str_61)
  %r141 = icmp ne i8 %r140, 0
  store i64 0, ptr %r142
  br i1 %r141, label %if_t_31, label %if_e_32
if_t_31:
  %r143 = load i64, ptr %r22
  %r144 = add i64 %r143, 1
  store i64 %r144, ptr %r22
  %r145 = call ptr @bs_list_alloc(i64 0)
  store ptr %r145, ptr %r146
  %r147 = call ptr @bs_list_alloc(i64 0)
  store ptr %r147, ptr %r148
  br label %w_c_34
w_c_34:
  %r151 = load i64, ptr %r22
  %r152 = load i64, ptr %r10
  %r153 = icmp slt i64 %r151, %r152
  store i1 %r153, ptr %r150
  br i1 %r153, label %sc_rhs_37, label %sc_end_38
sc_rhs_37:
  %r154 = load ptr, ptr %r5
  %r155 = load i64, ptr %r22
  %r156 = getelementptr inbounds i8, ptr %r154, i64 24
  %r157 = load ptr, ptr %r156
  %r158 = getelementptr inbounds i64, ptr %r157, i64 %r155
  %r159 = load i64, ptr %r158
  %r160 = inttoptr i64 %r159 to ptr
  %r161 = getelementptr inbounds i8, ptr %r160, i64 24
  %r162 = load ptr, ptr %r161
  %r163 = call i8 @bs_str_eq(ptr %r162, ptr @.str_1)
  %r164 = icmp eq i8 %r163, 0
  store i1 %r164, ptr %r150
  br label %sc_end_38
sc_end_38:
  %r165 = load i1, ptr %r150
  store i1 %r165, ptr %r149
  br i1 %r165, label %sc_rhs_39, label %sc_end_40
sc_rhs_39:
  %r166 = load ptr, ptr %r5
  %r167 = load i64, ptr %r22
  %r168 = getelementptr inbounds i8, ptr %r166, i64 24
  %r169 = load ptr, ptr %r168
  %r170 = getelementptr inbounds i64, ptr %r169, i64 %r167
  %r171 = load i64, ptr %r170
  %r172 = inttoptr i64 %r171 to ptr
  %r173 = getelementptr inbounds i8, ptr %r172, i64 24
  %r174 = load ptr, ptr %r173
  %r175 = call i8 @bs_str_eq(ptr %r174, ptr @.str_3)
  %r176 = icmp eq i8 %r175, 0
  store i1 %r176, ptr %r149
  br label %sc_end_40
sc_end_40:
  %r177 = load i1, ptr %r149
  br i1 %r177, label %w_b_35, label %w_e_36
w_b_35:
  %r178 = load ptr, ptr %r5
  %r179 = load i64, ptr %r22
  %r180 = getelementptr inbounds i8, ptr %r178, i64 24
  %r181 = load ptr, ptr %r180
  %r182 = getelementptr inbounds i64, ptr %r181, i64 %r179
  %r183 = load i64, ptr %r182
  %r184 = inttoptr i64 %r183 to ptr
  %r185 = getelementptr inbounds i8, ptr %r184, i64 24
  %r186 = load ptr, ptr %r185
  %r187 = call i8 @bs_str_eq(ptr %r186, ptr @.str_23)
  %r188 = icmp ne i8 %r187, 0
  store i64 0, ptr %r189
  br i1 %r188, label %if_t_41, label %if_e_42
if_t_41:
  %r190 = load i64, ptr %r22
  %r191 = add i64 %r190, 1
  store i64 %r191, ptr %r22
  br label %w_c_44
w_c_44:
  %r193 = load i64, ptr %r22
  %r194 = load i64, ptr %r10
  %r195 = icmp slt i64 %r193, %r194
  store i1 %r195, ptr %r192
  br i1 %r195, label %sc_rhs_47, label %sc_end_48
sc_rhs_47:
  %r196 = load ptr, ptr %r5
  %r197 = load i64, ptr %r22
  %r198 = getelementptr inbounds i8, ptr %r196, i64 24
  %r199 = load ptr, ptr %r198
  %r200 = getelementptr inbounds i64, ptr %r199, i64 %r197
  %r201 = load i64, ptr %r200
  %r202 = inttoptr i64 %r201 to ptr
  %r203 = getelementptr inbounds i8, ptr %r202, i64 24
  %r204 = load ptr, ptr %r203
  %r205 = call i8 @bs_str_eq(ptr %r204, ptr @.str_24)
  %r206 = icmp eq i8 %r205, 0
  store i1 %r206, ptr %r192
  br label %sc_end_48
sc_end_48:
  %r207 = load i1, ptr %r192
  br i1 %r207, label %w_b_45, label %w_e_46
w_b_45:
  %r209 = load ptr, ptr %r5
  %r210 = load i64, ptr %r22
  %r211 = getelementptr inbounds i8, ptr %r209, i64 24
  %r212 = load ptr, ptr %r211
  %r213 = getelementptr inbounds i64, ptr %r212, i64 %r210
  %r214 = load i64, ptr %r213
  %r215 = inttoptr i64 %r214 to ptr
  %r216 = getelementptr inbounds i8, ptr %r215, i64 24
  %r217 = load ptr, ptr %r216
  %r218 = call i8 @bs_str_eq(ptr %r217, ptr @.str_19)
  %r219 = icmp eq i8 %r218, 0
  store i1 %r219, ptr %r208
  br i1 %r219, label %sc_rhs_49, label %sc_end_50
sc_rhs_49:
  %r220 = load ptr, ptr %r5
  %r221 = load i64, ptr %r22
  %r222 = getelementptr inbounds i8, ptr %r220, i64 24
  %r223 = load ptr, ptr %r222
  %r224 = getelementptr inbounds i64, ptr %r223, i64 %r221
  %r225 = load i64, ptr %r224
  %r226 = inttoptr i64 %r225 to ptr
  %r227 = getelementptr inbounds i8, ptr %r226, i64 24
  %r228 = load ptr, ptr %r227
  %r229 = call i8 @bs_str_eq(ptr %r228, ptr @.str_1)
  %r230 = icmp eq i8 %r229, 0
  store i1 %r230, ptr %r208
  br label %sc_end_50
sc_end_50:
  %r231 = load i1, ptr %r208
  store i64 0, ptr %r232
  br i1 %r231, label %if_t_51, label %if_e_52
if_t_51:
  %r233 = load ptr, ptr %r148
  %r234 = load ptr, ptr %r5
  %r235 = load i64, ptr %r22
  %r236 = getelementptr inbounds i8, ptr %r234, i64 24
  %r237 = load ptr, ptr %r236
  %r238 = getelementptr inbounds i64, ptr %r237, i64 %r235
  %r239 = load i64, ptr %r238
  %r240 = inttoptr i64 %r239 to ptr
  %r241 = getelementptr inbounds i8, ptr %r240, i64 24
  %r242 = load ptr, ptr %r241
  call void @bs_inc_rc(ptr %r242)
  %r243 = ptrtoint ptr %r242 to i64
  %r244 = call ptr @bs_list_push(ptr %r233, i64 %r243)
  store ptr %r244, ptr %r148
  store i64 0, ptr %r232
  br label %if_x_53
if_e_52:
  br label %if_x_53
if_x_53:
  %r245 = load i64, ptr %r232
  %r246 = load i64, ptr %r22
  %r247 = add i64 %r246, 1
  store i64 %r247, ptr %r22
  br label %w_c_44
w_e_46:
  %r248 = load i64, ptr %r22
  %r249 = load i64, ptr %r10
  %r250 = icmp slt i64 %r248, %r249
  store i64 0, ptr %r251
  br i1 %r250, label %if_t_54, label %if_e_55
if_t_54:
  %r252 = load i64, ptr %r22
  %r253 = add i64 %r252, 1
  store i64 %r253, ptr %r22
  store i64 0, ptr %r251
  br label %if_x_56
if_e_55:
  br label %if_x_56
if_x_56:
  %r254 = load i64, ptr %r251
  br label %w_e_36
if_e_42:
  br label %if_x_43
if_x_43:
  %r255 = load i64, ptr %r189
  %r256 = load ptr, ptr %r5
  %r257 = load i64, ptr %r22
  %r258 = getelementptr inbounds i8, ptr %r256, i64 24
  %r259 = load ptr, ptr %r258
  %r260 = getelementptr inbounds i64, ptr %r259, i64 %r257
  %r261 = load i64, ptr %r260
  %r262 = inttoptr i64 %r261 to ptr
  %r263 = getelementptr inbounds i8, ptr %r262, i64 24
  %r264 = load ptr, ptr %r263
  %r265 = call i8 @bs_str_eq(ptr %r264, ptr @.str_30)
  %r266 = icmp eq i8 %r265, 0
  store i64 0, ptr %r267
  br i1 %r266, label %if_t_57, label %if_e_58
if_t_57:
  %r268 = load ptr, ptr %r146
  %r269 = load ptr, ptr %r5
  %r270 = load i64, ptr %r22
  %r271 = getelementptr inbounds i8, ptr %r269, i64 24
  %r272 = load ptr, ptr %r271
  %r273 = getelementptr inbounds i64, ptr %r272, i64 %r270
  %r274 = load i64, ptr %r273
  %r275 = inttoptr i64 %r274 to ptr
  %r276 = getelementptr inbounds i8, ptr %r275, i64 24
  %r277 = load ptr, ptr %r276
  call void @bs_inc_rc(ptr %r277)
  %r278 = ptrtoint ptr %r277 to i64
  %r279 = call ptr @bs_list_push(ptr %r268, i64 %r278)
  store ptr %r279, ptr %r146
  store i64 0, ptr %r267
  br label %if_x_59
if_e_58:
  br label %if_x_59
if_x_59:
  %r280 = load i64, ptr %r267
  %r281 = load i64, ptr %r22
  %r282 = add i64 %r281, 1
  store i64 %r282, ptr %r22
  br label %w_c_34
w_e_36:
  %r284 = load ptr, ptr %r148
  %r285 = getelementptr inbounds i8, ptr %r284, i64 12
  %r286 = load i32, ptr %r285
  %r287 = zext i32 %r286 to i64
  %r288 = icmp eq i64 %r287, 0
  store i1 %r288, ptr %r283
  br i1 %r288, label %sc_rhs_60, label %sc_end_61
sc_rhs_60:
  %r289 = load ptr, ptr %r146
  %r290 = getelementptr inbounds i8, ptr %r289, i64 12
  %r291 = load i32, ptr %r290
  %r292 = zext i32 %r291 to i64
  %r293 = icmp sge i64 %r292, 2
  store i1 %r293, ptr %r283
  br label %sc_end_61
sc_end_61:
  %r294 = load i1, ptr %r283
  store i64 0, ptr %r295
  br i1 %r294, label %if_t_62, label %if_e_63
if_t_62:
  %r296 = load ptr, ptr %r146
  %r297 = getelementptr inbounds i8, ptr %r296, i64 12
  %r298 = load i32, ptr %r297
  %r299 = zext i32 %r298 to i64
  %r300 = sub i64 %r299, 1
  store i64 %r300, ptr %r301
  %r302 = load ptr, ptr %r148
  %r303 = load ptr, ptr %r146
  %r304 = load i64, ptr %r301
  %r305 = getelementptr inbounds i8, ptr %r303, i64 24
  %r306 = load ptr, ptr %r305
  %r307 = getelementptr inbounds i64, ptr %r306, i64 %r304
  %r308 = load i64, ptr %r307
  %r309 = inttoptr i64 %r308 to ptr
  call void @bs_inc_rc(ptr %r309)
  %r310 = ptrtoint ptr %r309 to i64
  %r311 = call ptr @bs_list_push(ptr %r302, i64 %r310)
  store ptr %r311, ptr %r148
  %r312 = call ptr @bs_list_alloc(i64 0)
  store ptr %r312, ptr %r313
  store i64 0, ptr %r314
  br label %w_c_65
w_c_65:
  %r315 = load i64, ptr %r314
  %r316 = load i64, ptr %r301
  %r317 = icmp slt i64 %r315, %r316
  br i1 %r317, label %w_b_66, label %w_e_67
w_b_66:
  %r318 = load ptr, ptr %r313
  %r319 = load ptr, ptr %r146
  %r320 = load i64, ptr %r314
  %r321 = getelementptr inbounds i8, ptr %r319, i64 24
  %r322 = load ptr, ptr %r321
  %r323 = getelementptr inbounds i64, ptr %r322, i64 %r320
  %r324 = load i64, ptr %r323
  %r325 = inttoptr i64 %r324 to ptr
  call void @bs_inc_rc(ptr %r325)
  %r326 = ptrtoint ptr %r325 to i64
  %r327 = call ptr @bs_list_push(ptr %r318, i64 %r326)
  store ptr %r327, ptr %r313
  %r328 = load i64, ptr %r314
  %r329 = add i64 %r328, 1
  store i64 %r329, ptr %r314
  br label %w_c_65
w_e_67:
  %r330 = load ptr, ptr %r15
  %r331 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r332 = load ptr, ptr %r313
  %r333 = call ptr @bs_list_join(ptr %r332, ptr @.str_30)
  call void @bs_inc_rc(ptr %r333)
  %r334 = getelementptr inbounds i8, ptr %r331, i64 16
  store ptr %r333, ptr %r334
  %r335 = load ptr, ptr %r148
  call void @bs_inc_rc(ptr %r335)
  %r336 = getelementptr inbounds i8, ptr %r331, i64 24
  store ptr %r335, ptr %r336
  call void @bs_inc_rc(ptr %r331)
  %r337 = ptrtoint ptr %r331 to i64
  %r338 = call ptr @bs_list_push(ptr %r330, i64 %r337)
  store ptr %r338, ptr %r15
  %r339 = load ptr, ptr %r313
  call void @bs_dec_rc(ptr %r339)
  store i64 0, ptr %r295
  br label %if_x_64
if_e_63:
  %r340 = load ptr, ptr %r15
  %r341 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r342 = load ptr, ptr %r146
  %r343 = call ptr @bs_list_join(ptr %r342, ptr @.str_30)
  call void @bs_inc_rc(ptr %r343)
  %r344 = getelementptr inbounds i8, ptr %r341, i64 16
  store ptr %r343, ptr %r344
  %r345 = load ptr, ptr %r148
  call void @bs_inc_rc(ptr %r345)
  %r346 = getelementptr inbounds i8, ptr %r341, i64 24
  store ptr %r345, ptr %r346
  call void @bs_inc_rc(ptr %r341)
  %r347 = ptrtoint ptr %r341 to i64
  %r348 = call ptr @bs_list_push(ptr %r340, i64 %r347)
  store ptr %r348, ptr %r15
  store i64 0, ptr %r295
  br label %if_x_64
if_x_64:
  %r349 = load i64, ptr %r295
  br label %w_c_1
if_e_32:
  br label %if_x_33
if_x_33:
  %r350 = load i64, ptr %r142
  %r351 = load ptr, ptr %r56
  %r352 = call i8 @bs_str_eq(ptr %r351, ptr @.str_62)
  %r353 = icmp ne i8 %r352, 0
  store i64 0, ptr %r354
  br i1 %r353, label %if_t_68, label %if_e_69
if_t_68:
  %r355 = load i64, ptr %r22
  %r356 = add i64 %r355, 1
  store i64 %r356, ptr %r22
  store i64 0, ptr %r357
  br label %w_c_71
w_c_71:
  %r358 = load i64, ptr %r22
  %r359 = load i64, ptr %r10
  %r360 = icmp slt i64 %r358, %r359
  br i1 %r360, label %w_b_72, label %w_e_73
w_b_72:
  %r361 = load ptr, ptr %r5
  %r362 = load i64, ptr %r22
  %r363 = getelementptr inbounds i8, ptr %r361, i64 24
  %r364 = load ptr, ptr %r363
  %r365 = getelementptr inbounds i64, ptr %r364, i64 %r362
  %r366 = load i64, ptr %r365
  %r367 = inttoptr i64 %r366 to ptr
  %r368 = getelementptr inbounds i8, ptr %r367, i64 24
  %r369 = load ptr, ptr %r368
  %r370 = call i8 @bs_str_eq(ptr %r369, ptr @.str_23)
  %r371 = icmp ne i8 %r370, 0
  store i64 0, ptr %r372
  br i1 %r371, label %if_t_74, label %if_e_75
if_t_74:
  %r373 = load i64, ptr %r357
  %r374 = add i64 %r373, 1
  store i64 %r374, ptr %r357
  store i64 0, ptr %r372
  br label %if_x_76
if_e_75:
  br label %if_x_76
if_x_76:
  %r375 = load i64, ptr %r372
  %r376 = load ptr, ptr %r5
  %r377 = load i64, ptr %r22
  %r378 = getelementptr inbounds i8, ptr %r376, i64 24
  %r379 = load ptr, ptr %r378
  %r380 = getelementptr inbounds i64, ptr %r379, i64 %r377
  %r381 = load i64, ptr %r380
  %r382 = inttoptr i64 %r381 to ptr
  %r383 = getelementptr inbounds i8, ptr %r382, i64 24
  %r384 = load ptr, ptr %r383
  %r385 = call i8 @bs_str_eq(ptr %r384, ptr @.str_24)
  %r386 = icmp ne i8 %r385, 0
  store i64 0, ptr %r387
  br i1 %r386, label %if_t_77, label %if_e_78
if_t_77:
  %r388 = load i64, ptr %r357
  %r389 = sub i64 %r388, 1
  store i64 %r389, ptr %r357
  %r390 = load i64, ptr %r357
  %r391 = icmp sle i64 %r390, 0
  store i64 0, ptr %r392
  br i1 %r391, label %if_t_80, label %if_e_81
if_t_80:
  %r393 = load i64, ptr %r22
  %r394 = add i64 %r393, 1
  store i64 %r394, ptr %r22
  br label %w_e_73
if_e_81:
  br label %if_x_82
if_x_82:
  %r395 = load i64, ptr %r392
  store i64 %r395, ptr %r387
  br label %if_x_79
if_e_78:
  br label %if_x_79
if_x_79:
  %r396 = load i64, ptr %r387
  %r397 = load i64, ptr %r22
  %r398 = add i64 %r397, 1
  store i64 %r398, ptr %r22
  br label %w_c_71
w_e_73:
  br label %w_c_1
if_e_69:
  br label %if_x_70
if_x_70:
  %r399 = load i64, ptr %r354
  store i1 false, ptr %r400
  %r401 = load ptr, ptr %r56
  %r402 = call i8 @bs_str_eq(ptr %r401, ptr @.str_63)
  %r403 = icmp ne i8 %r402, 0
  store i64 0, ptr %r404
  br i1 %r403, label %if_t_83, label %if_e_84
if_t_83:
  store i1 true, ptr %r400
  %r405 = load i64, ptr %r22
  %r406 = add i64 %r405, 1
  store i64 %r406, ptr %r22
  %r407 = load i64, ptr %r22
  %r408 = load i64, ptr %r10
  %r409 = icmp sge i64 %r407, %r408
  store i64 0, ptr %r410
  br i1 %r409, label %if_t_86, label %if_e_87
if_t_86:
  br label %w_e_3
if_e_87:
  br label %if_x_88
if_x_88:
  %r411 = load i64, ptr %r410
  store i64 %r411, ptr %r404
  br label %if_x_85
if_e_84:
  br label %if_x_85
if_x_85:
  %r412 = load i64, ptr %r404
  %r413 = load ptr, ptr %r5
  %r414 = load i64, ptr %r22
  %r415 = getelementptr inbounds i8, ptr %r413, i64 24
  %r416 = load ptr, ptr %r415
  %r417 = getelementptr inbounds i64, ptr %r416, i64 %r414
  %r418 = load i64, ptr %r417
  %r419 = inttoptr i64 %r418 to ptr
  %r420 = getelementptr inbounds i8, ptr %r419, i64 24
  %r421 = load ptr, ptr %r420
  store ptr %r421, ptr %r422
  call void @bs_inc_rc(ptr %r421)
  %r424 = load ptr, ptr %r422
  %r425 = call i8 @bs_str_eq(ptr %r424, ptr @.str_64)
  %r426 = icmp ne i8 %r425, 0
  store i1 %r426, ptr %r423
  br i1 %r426, label %sc_rhs_89, label %sc_end_90
sc_rhs_89:
  %r427 = load i64, ptr %r22
  %r428 = add i64 %r427, 1
  %r429 = load i64, ptr %r10
  %r430 = icmp slt i64 %r428, %r429
  store i1 %r430, ptr %r423
  br label %sc_end_90
sc_end_90:
  %r431 = load i1, ptr %r423
  store i64 0, ptr %r432
  br i1 %r431, label %if_t_91, label %if_e_92
if_t_91:
  %r433 = load ptr, ptr %r5
  %r434 = load i64, ptr %r22
  %r435 = add i64 %r434, 1
  %r436 = getelementptr inbounds i8, ptr %r433, i64 24
  %r437 = load ptr, ptr %r436
  %r438 = getelementptr inbounds i64, ptr %r437, i64 %r435
  %r439 = load i64, ptr %r438
  %r440 = inttoptr i64 %r439 to ptr
  %r441 = getelementptr inbounds i8, ptr %r440, i64 24
  %r442 = load ptr, ptr %r441
  store ptr %r442, ptr %r443
  call void @bs_inc_rc(ptr %r442)
  %r444 = load ptr, ptr %r5
  %r445 = load i64, ptr %r22
  %r446 = add i64 %r445, 2
  %r447 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r444, i64 %r446)
  store i64 %r447, ptr %r22
  %r449 = load i64, ptr %r22
  %r450 = load i64, ptr %r10
  %r451 = icmp slt i64 %r449, %r450
  store i1 %r451, ptr %r448
  br i1 %r451, label %sc_rhs_94, label %sc_end_95
sc_rhs_94:
  %r452 = load ptr, ptr %r5
  %r453 = load i64, ptr %r22
  %r454 = getelementptr inbounds i8, ptr %r452, i64 24
  %r455 = load ptr, ptr %r454
  %r456 = getelementptr inbounds i64, ptr %r455, i64 %r453
  %r457 = load i64, ptr %r456
  %r458 = inttoptr i64 %r457 to ptr
  %r459 = getelementptr inbounds i8, ptr %r458, i64 24
  %r460 = load ptr, ptr %r459
  %r461 = call i8 @bs_str_eq(ptr %r460, ptr @.str_23)
  %r462 = icmp ne i8 %r461, 0
  store i1 %r462, ptr %r448
  br label %sc_end_95
sc_end_95:
  %r463 = load i1, ptr %r448
  store i64 0, ptr %r464
  br i1 %r463, label %if_t_96, label %if_e_97
if_t_96:
  %r465 = load i64, ptr %r22
  %r466 = add i64 %r465, 1
  store i64 %r466, ptr %r22
  store i64 0, ptr %r464
  br label %if_x_98
if_e_97:
  br label %if_x_98
if_x_98:
  %r467 = load i64, ptr %r464
  %r468 = call ptr @bs_list_alloc(i64 0)
  store ptr %r468, ptr %r469
  br label %w_c_99
w_c_99:
  %r470 = load i64, ptr %r22
  %r471 = load i64, ptr %r10
  %r472 = icmp slt i64 %r470, %r471
  br i1 %r472, label %w_b_100, label %w_e_101
w_b_100:
  %r473 = load ptr, ptr %r5
  %r474 = load i64, ptr %r22
  %r475 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r473, i64 %r474)
  store i64 %r475, ptr %r22
  %r477 = load i64, ptr %r22
  %r478 = load i64, ptr %r10
  %r479 = icmp sge i64 %r477, %r478
  store i1 %r479, ptr %r476
  br i1 %r479, label %sc_end_103, label %sc_rhs_102
sc_rhs_102:
  %r480 = load ptr, ptr %r5
  %r481 = load i64, ptr %r22
  %r482 = getelementptr inbounds i8, ptr %r480, i64 24
  %r483 = load ptr, ptr %r482
  %r484 = getelementptr inbounds i64, ptr %r483, i64 %r481
  %r485 = load i64, ptr %r484
  %r486 = inttoptr i64 %r485 to ptr
  %r487 = getelementptr inbounds i8, ptr %r486, i64 24
  %r488 = load ptr, ptr %r487
  %r489 = call i8 @bs_str_eq(ptr %r488, ptr @.str_24)
  %r490 = icmp ne i8 %r489, 0
  store i1 %r490, ptr %r476
  br label %sc_end_103
sc_end_103:
  %r491 = load i1, ptr %r476
  store i64 0, ptr %r492
  br i1 %r491, label %if_t_104, label %if_e_105
if_t_104:
  br label %w_e_101
if_e_105:
  br label %if_x_106
if_x_106:
  %r493 = load i64, ptr %r492
  %r494 = load ptr, ptr %r5
  %r495 = load i64, ptr %r22
  %r496 = getelementptr inbounds i8, ptr %r494, i64 24
  %r497 = load ptr, ptr %r496
  %r498 = getelementptr inbounds i64, ptr %r497, i64 %r495
  %r499 = load i64, ptr %r498
  %r500 = inttoptr i64 %r499 to ptr
  %r501 = getelementptr inbounds i8, ptr %r500, i64 24
  %r502 = load ptr, ptr %r501
  store ptr %r502, ptr %r503
  call void @bs_inc_rc(ptr %r502)
  %r504 = load i64, ptr %r22
  %r505 = add i64 %r504, 1
  store i64 %r505, ptr %r22
  %r507 = load i64, ptr %r22
  %r508 = load i64, ptr %r10
  %r509 = icmp slt i64 %r507, %r508
  store i1 %r509, ptr %r506
  br i1 %r509, label %sc_rhs_107, label %sc_end_108
sc_rhs_107:
  %r510 = load ptr, ptr %r5
  %r511 = load i64, ptr %r22
  %r512 = getelementptr inbounds i8, ptr %r510, i64 24
  %r513 = load ptr, ptr %r512
  %r514 = getelementptr inbounds i64, ptr %r513, i64 %r511
  %r515 = load i64, ptr %r514
  %r516 = inttoptr i64 %r515 to ptr
  %r517 = getelementptr inbounds i8, ptr %r516, i64 24
  %r518 = load ptr, ptr %r517
  %r519 = call i8 @bs_str_eq(ptr %r518, ptr @.str_29)
  %r520 = icmp ne i8 %r519, 0
  store i1 %r520, ptr %r506
  br label %sc_end_108
sc_end_108:
  %r521 = load i1, ptr %r506
  store i64 0, ptr %r522
  br i1 %r521, label %if_t_109, label %if_e_110
if_t_109:
  %r523 = load i64, ptr %r22
  %r524 = add i64 %r523, 1
  store i64 %r524, ptr %r22
  store i64 0, ptr %r522
  br label %if_x_111
if_e_110:
  br label %if_x_111
if_x_111:
  %r525 = load i64, ptr %r522
  %r526 = load ptr, ptr %r5
  %r527 = load i64, ptr %r22
  %r528 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r526, i64 %r527)
  store ptr %r528, ptr %r529
  %r530 = load ptr, ptr %r469
  %r531 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r532 = load ptr, ptr %r503
  call void @bs_inc_rc(ptr %r532)
  %r533 = getelementptr inbounds i8, ptr %r531, i64 16
  store ptr %r532, ptr %r533
  %r534 = load ptr, ptr %r529
  %r535 = getelementptr inbounds i8, ptr %r534, i64 16
  %r536 = load ptr, ptr %r535
  call void @bs_inc_rc(ptr %r536)
  %r537 = getelementptr inbounds i8, ptr %r531, i64 24
  store ptr %r536, ptr %r537
  call void @bs_inc_rc(ptr %r531)
  %r538 = ptrtoint ptr %r531 to i64
  %r539 = call ptr @bs_list_push(ptr %r530, i64 %r538)
  store ptr %r539, ptr %r469
  %r540 = load ptr, ptr %r5
  %r541 = load ptr, ptr %r529
  %r542 = getelementptr inbounds i8, ptr %r541, i64 24
  %r543 = load i64, ptr %r542
  %r544 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r540, i64 %r543)
  store i64 %r544, ptr %r22
  %r546 = load i64, ptr %r22
  %r547 = load i64, ptr %r10
  %r548 = icmp slt i64 %r546, %r547
  store i1 %r548, ptr %r545
  br i1 %r548, label %sc_rhs_112, label %sc_end_113
sc_rhs_112:
  %r549 = load ptr, ptr %r5
  %r550 = load i64, ptr %r22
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
  br label %sc_end_113
sc_end_113:
  %r560 = load i1, ptr %r545
  store i64 0, ptr %r561
  br i1 %r560, label %if_t_114, label %if_e_115
if_t_114:
  %r562 = load i64, ptr %r22
  %r563 = add i64 %r562, 1
  store i64 %r563, ptr %r22
  store i64 0, ptr %r561
  br label %if_x_116
if_e_115:
  br label %if_x_116
if_x_116:
  %r564 = load i64, ptr %r561
  %r565 = load ptr, ptr %r529
  call void @bs_dec_rc(ptr %r565)
  %r566 = load ptr, ptr %r503
  call void @bs_dec_rc(ptr %r566)
  br label %w_c_99
w_e_101:
  %r568 = load i64, ptr %r22
  %r569 = load i64, ptr %r10
  %r570 = icmp slt i64 %r568, %r569
  store i1 %r570, ptr %r567
  br i1 %r570, label %sc_rhs_117, label %sc_end_118
sc_rhs_117:
  %r571 = load ptr, ptr %r5
  %r572 = load i64, ptr %r22
  %r573 = getelementptr inbounds i8, ptr %r571, i64 24
  %r574 = load ptr, ptr %r573
  %r575 = getelementptr inbounds i64, ptr %r574, i64 %r572
  %r576 = load i64, ptr %r575
  %r577 = inttoptr i64 %r576 to ptr
  %r578 = getelementptr inbounds i8, ptr %r577, i64 24
  %r579 = load ptr, ptr %r578
  %r580 = call i8 @bs_str_eq(ptr %r579, ptr @.str_24)
  %r581 = icmp ne i8 %r580, 0
  store i1 %r581, ptr %r567
  br label %sc_end_118
sc_end_118:
  %r582 = load i1, ptr %r567
  store i64 0, ptr %r583
  br i1 %r582, label %if_t_119, label %if_e_120
if_t_119:
  %r584 = load i64, ptr %r22
  %r585 = add i64 %r584, 1
  store i64 %r585, ptr %r22
  store i64 0, ptr %r583
  br label %if_x_121
if_e_120:
  br label %if_x_121
if_x_121:
  %r586 = load i64, ptr %r583
  %r587 = load ptr, ptr %r17
  %r588 = call ptr @bs_alloc(i32 6, i32 3, i64 24)
  %r589 = load i1, ptr %r400
  %r590 = getelementptr inbounds i8, ptr %r588, i64 16
  store i1 %r589, ptr %r590
  %r591 = load ptr, ptr %r443
  call void @bs_inc_rc(ptr %r591)
  %r592 = getelementptr inbounds i8, ptr %r588, i64 24
  store ptr %r591, ptr %r592
  %r593 = load ptr, ptr %r469
  call void @bs_inc_rc(ptr %r593)
  %r594 = getelementptr inbounds i8, ptr %r588, i64 32
  store ptr %r593, ptr %r594
  call void @bs_inc_rc(ptr %r588)
  %r595 = ptrtoint ptr %r588 to i64
  %r596 = call ptr @bs_list_push(ptr %r587, i64 %r595)
  store ptr %r596, ptr %r17
  br label %w_c_1
if_e_92:
  br label %if_x_93
if_x_93:
  %r597 = load i64, ptr %r432
  %r599 = load ptr, ptr %r422
  %r600 = call i8 @bs_str_eq(ptr %r599, ptr @.str_65)
  %r601 = icmp ne i8 %r600, 0
  store i1 %r601, ptr %r598
  br i1 %r601, label %sc_rhs_122, label %sc_end_123
sc_rhs_122:
  %r602 = load i64, ptr %r22
  %r603 = add i64 %r602, 1
  %r604 = load i64, ptr %r10
  %r605 = icmp slt i64 %r603, %r604
  store i1 %r605, ptr %r598
  br label %sc_end_123
sc_end_123:
  %r606 = load i1, ptr %r598
  store i64 0, ptr %r607
  br i1 %r606, label %if_t_124, label %if_e_125
if_t_124:
  %r608 = load ptr, ptr %r5
  %r609 = load i64, ptr %r22
  %r610 = add i64 %r609, 1
  %r611 = getelementptr inbounds i8, ptr %r608, i64 24
  %r612 = load ptr, ptr %r611
  %r613 = getelementptr inbounds i64, ptr %r612, i64 %r610
  %r614 = load i64, ptr %r613
  %r615 = inttoptr i64 %r614 to ptr
  %r616 = getelementptr inbounds i8, ptr %r615, i64 24
  %r617 = load ptr, ptr %r616
  store ptr %r617, ptr %r618
  call void @bs_inc_rc(ptr %r617)
  %r619 = load ptr, ptr %r5
  %r620 = load i64, ptr %r22
  %r621 = add i64 %r620, 2
  %r622 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r619, i64 %r621)
  store i64 %r622, ptr %r22
  %r624 = load i64, ptr %r22
  %r625 = load i64, ptr %r10
  %r626 = icmp slt i64 %r624, %r625
  store i1 %r626, ptr %r623
  br i1 %r626, label %sc_rhs_127, label %sc_end_128
sc_rhs_127:
  %r627 = load ptr, ptr %r5
  %r628 = load i64, ptr %r22
  %r629 = getelementptr inbounds i8, ptr %r627, i64 24
  %r630 = load ptr, ptr %r629
  %r631 = getelementptr inbounds i64, ptr %r630, i64 %r628
  %r632 = load i64, ptr %r631
  %r633 = inttoptr i64 %r632 to ptr
  %r634 = getelementptr inbounds i8, ptr %r633, i64 24
  %r635 = load ptr, ptr %r634
  %r636 = call i8 @bs_str_eq(ptr %r635, ptr @.str_23)
  %r637 = icmp ne i8 %r636, 0
  store i1 %r637, ptr %r623
  br label %sc_end_128
sc_end_128:
  %r638 = load i1, ptr %r623
  store i64 0, ptr %r639
  br i1 %r638, label %if_t_129, label %if_e_130
if_t_129:
  %r640 = load i64, ptr %r22
  %r641 = add i64 %r640, 1
  store i64 %r641, ptr %r22
  store i64 0, ptr %r639
  br label %if_x_131
if_e_130:
  br label %if_x_131
if_x_131:
  %r642 = load i64, ptr %r639
  %r643 = call ptr @bs_list_alloc(i64 0)
  store ptr %r643, ptr %r644
  br label %w_c_132
w_c_132:
  %r645 = load i64, ptr %r22
  %r646 = load i64, ptr %r10
  %r647 = icmp slt i64 %r645, %r646
  br i1 %r647, label %w_b_133, label %w_e_134
w_b_133:
  %r648 = load ptr, ptr %r5
  %r649 = load i64, ptr %r22
  %r650 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r648, i64 %r649)
  store i64 %r650, ptr %r22
  %r652 = load i64, ptr %r22
  %r653 = load i64, ptr %r10
  %r654 = icmp sge i64 %r652, %r653
  store i1 %r654, ptr %r651
  br i1 %r654, label %sc_end_136, label %sc_rhs_135
sc_rhs_135:
  %r655 = load ptr, ptr %r5
  %r656 = load i64, ptr %r22
  %r657 = getelementptr inbounds i8, ptr %r655, i64 24
  %r658 = load ptr, ptr %r657
  %r659 = getelementptr inbounds i64, ptr %r658, i64 %r656
  %r660 = load i64, ptr %r659
  %r661 = inttoptr i64 %r660 to ptr
  %r662 = getelementptr inbounds i8, ptr %r661, i64 24
  %r663 = load ptr, ptr %r662
  %r664 = call i8 @bs_str_eq(ptr %r663, ptr @.str_24)
  %r665 = icmp ne i8 %r664, 0
  store i1 %r665, ptr %r651
  br label %sc_end_136
sc_end_136:
  %r666 = load i1, ptr %r651
  store i64 0, ptr %r667
  br i1 %r666, label %if_t_137, label %if_e_138
if_t_137:
  br label %w_e_134
if_e_138:
  br label %if_x_139
if_x_139:
  %r668 = load i64, ptr %r667
  %r669 = load ptr, ptr %r5
  %r670 = load i64, ptr %r22
  %r671 = getelementptr inbounds i8, ptr %r669, i64 24
  %r672 = load ptr, ptr %r671
  %r673 = getelementptr inbounds i64, ptr %r672, i64 %r670
  %r674 = load i64, ptr %r673
  %r675 = inttoptr i64 %r674 to ptr
  %r676 = getelementptr inbounds i8, ptr %r675, i64 24
  %r677 = load ptr, ptr %r676
  store ptr %r677, ptr %r678
  call void @bs_inc_rc(ptr %r677)
  %r679 = load i64, ptr %r22
  %r680 = add i64 %r679, 1
  store i64 %r680, ptr %r22
  %r681 = call ptr @bs_list_alloc(i64 0)
  store ptr %r681, ptr %r682
  %r684 = load i64, ptr %r22
  %r685 = load i64, ptr %r10
  %r686 = icmp slt i64 %r684, %r685
  store i1 %r686, ptr %r683
  br i1 %r686, label %sc_rhs_140, label %sc_end_141
sc_rhs_140:
  %r687 = load ptr, ptr %r5
  %r688 = load i64, ptr %r22
  %r689 = getelementptr inbounds i8, ptr %r687, i64 24
  %r690 = load ptr, ptr %r689
  %r691 = getelementptr inbounds i64, ptr %r690, i64 %r688
  %r692 = load i64, ptr %r691
  %r693 = inttoptr i64 %r692 to ptr
  %r694 = getelementptr inbounds i8, ptr %r693, i64 24
  %r695 = load ptr, ptr %r694
  %r696 = call i8 @bs_str_eq(ptr %r695, ptr @.str_9)
  %r697 = icmp ne i8 %r696, 0
  store i1 %r697, ptr %r683
  br label %sc_end_141
sc_end_141:
  %r698 = load i1, ptr %r683
  store i64 0, ptr %r699
  br i1 %r698, label %if_t_142, label %if_e_143
if_t_142:
  %r700 = load ptr, ptr %r5
  %r701 = load i64, ptr %r22
  %r702 = add i64 %r701, 1
  %r703 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r700, i64 %r702)
  store i64 %r703, ptr %r22
  br label %w_c_145
w_c_145:
  %r705 = load i64, ptr %r22
  %r706 = load i64, ptr %r10
  %r707 = icmp slt i64 %r705, %r706
  store i1 %r707, ptr %r704
  br i1 %r707, label %sc_rhs_148, label %sc_end_149
sc_rhs_148:
  %r708 = load ptr, ptr %r5
  %r709 = load i64, ptr %r22
  %r710 = getelementptr inbounds i8, ptr %r708, i64 24
  %r711 = load ptr, ptr %r710
  %r712 = getelementptr inbounds i64, ptr %r711, i64 %r709
  %r713 = load i64, ptr %r712
  %r714 = inttoptr i64 %r713 to ptr
  %r715 = getelementptr inbounds i8, ptr %r714, i64 24
  %r716 = load ptr, ptr %r715
  %r717 = call i8 @bs_str_eq(ptr %r716, ptr @.str_10)
  %r718 = icmp eq i8 %r717, 0
  store i1 %r718, ptr %r704
  br label %sc_end_149
sc_end_149:
  %r719 = load i1, ptr %r704
  br i1 %r719, label %w_b_146, label %w_e_147
w_b_146:
  %r720 = load ptr, ptr %r5
  %r721 = load i64, ptr %r22
  %r722 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r720, i64 %r721)
  store ptr %r722, ptr %r723
  %r724 = load ptr, ptr %r682
  %r725 = load ptr, ptr %r723
  %r726 = getelementptr inbounds i8, ptr %r725, i64 16
  %r727 = load ptr, ptr %r726
  call void @bs_inc_rc(ptr %r727)
  %r728 = ptrtoint ptr %r727 to i64
  %r729 = call ptr @bs_list_push(ptr %r724, i64 %r728)
  store ptr %r729, ptr %r682
  %r730 = load ptr, ptr %r5
  %r731 = load ptr, ptr %r723
  %r732 = getelementptr inbounds i8, ptr %r731, i64 24
  %r733 = load i64, ptr %r732
  %r734 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r730, i64 %r733)
  store i64 %r734, ptr %r22
  %r736 = load i64, ptr %r22
  %r737 = load i64, ptr %r10
  %r738 = icmp slt i64 %r736, %r737
  store i1 %r738, ptr %r735
  br i1 %r738, label %sc_rhs_150, label %sc_end_151
sc_rhs_150:
  %r739 = load ptr, ptr %r5
  %r740 = load i64, ptr %r22
  %r741 = getelementptr inbounds i8, ptr %r739, i64 24
  %r742 = load ptr, ptr %r741
  %r743 = getelementptr inbounds i64, ptr %r742, i64 %r740
  %r744 = load i64, ptr %r743
  %r745 = inttoptr i64 %r744 to ptr
  %r746 = getelementptr inbounds i8, ptr %r745, i64 24
  %r747 = load ptr, ptr %r746
  %r748 = call i8 @bs_str_eq(ptr %r747, ptr @.str_19)
  %r749 = icmp ne i8 %r748, 0
  store i1 %r749, ptr %r735
  br label %sc_end_151
sc_end_151:
  %r750 = load i1, ptr %r735
  store i64 0, ptr %r751
  br i1 %r750, label %if_t_152, label %if_e_153
if_t_152:
  %r752 = load ptr, ptr %r5
  %r753 = load i64, ptr %r22
  %r754 = add i64 %r753, 1
  %r755 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r752, i64 %r754)
  store i64 %r755, ptr %r22
  store i64 0, ptr %r751
  br label %if_x_154
if_e_153:
  br label %w_e_147
if_x_154:
  %r756 = load i64, ptr %r751
  %r757 = load ptr, ptr %r723
  call void @bs_dec_rc(ptr %r757)
  br label %w_c_145
w_e_147:
  %r759 = load i64, ptr %r22
  %r760 = load i64, ptr %r10
  %r761 = icmp slt i64 %r759, %r760
  store i1 %r761, ptr %r758
  br i1 %r761, label %sc_rhs_155, label %sc_end_156
sc_rhs_155:
  %r762 = load ptr, ptr %r5
  %r763 = load i64, ptr %r22
  %r764 = getelementptr inbounds i8, ptr %r762, i64 24
  %r765 = load ptr, ptr %r764
  %r766 = getelementptr inbounds i64, ptr %r765, i64 %r763
  %r767 = load i64, ptr %r766
  %r768 = inttoptr i64 %r767 to ptr
  %r769 = getelementptr inbounds i8, ptr %r768, i64 24
  %r770 = load ptr, ptr %r769
  %r771 = call i8 @bs_str_eq(ptr %r770, ptr @.str_10)
  %r772 = icmp ne i8 %r771, 0
  store i1 %r772, ptr %r758
  br label %sc_end_156
sc_end_156:
  %r773 = load i1, ptr %r758
  store i64 0, ptr %r774
  br i1 %r773, label %if_t_157, label %if_e_158
if_t_157:
  %r775 = load i64, ptr %r22
  %r776 = add i64 %r775, 1
  store i64 %r776, ptr %r22
  store i64 0, ptr %r774
  br label %if_x_159
if_e_158:
  br label %if_x_159
if_x_159:
  %r777 = load i64, ptr %r774
  store i64 %r777, ptr %r699
  br label %if_x_144
if_e_143:
  br label %if_x_144
if_x_144:
  %r778 = load i64, ptr %r699
  %r779 = load ptr, ptr %r644
  %r780 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r781 = load ptr, ptr %r678
  call void @bs_inc_rc(ptr %r781)
  %r782 = getelementptr inbounds i8, ptr %r780, i64 16
  store ptr %r781, ptr %r782
  %r783 = load ptr, ptr %r682
  call void @bs_inc_rc(ptr %r783)
  %r784 = getelementptr inbounds i8, ptr %r780, i64 24
  store ptr %r783, ptr %r784
  call void @bs_inc_rc(ptr %r780)
  %r785 = ptrtoint ptr %r780 to i64
  %r786 = call ptr @bs_list_push(ptr %r779, i64 %r785)
  store ptr %r786, ptr %r644
  %r787 = load ptr, ptr %r5
  %r788 = load i64, ptr %r22
  %r789 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r787, i64 %r788)
  store i64 %r789, ptr %r22
  %r791 = load i64, ptr %r22
  %r792 = load i64, ptr %r10
  %r793 = icmp slt i64 %r791, %r792
  store i1 %r793, ptr %r790
  br i1 %r793, label %sc_rhs_160, label %sc_end_161
sc_rhs_160:
  %r794 = load ptr, ptr %r5
  %r795 = load i64, ptr %r22
  %r796 = getelementptr inbounds i8, ptr %r794, i64 24
  %r797 = load ptr, ptr %r796
  %r798 = getelementptr inbounds i64, ptr %r797, i64 %r795
  %r799 = load i64, ptr %r798
  %r800 = inttoptr i64 %r799 to ptr
  %r801 = getelementptr inbounds i8, ptr %r800, i64 24
  %r802 = load ptr, ptr %r801
  %r803 = call i8 @bs_str_eq(ptr %r802, ptr @.str_19)
  %r804 = icmp ne i8 %r803, 0
  store i1 %r804, ptr %r790
  br label %sc_end_161
sc_end_161:
  %r805 = load i1, ptr %r790
  store i64 0, ptr %r806
  br i1 %r805, label %if_t_162, label %if_e_163
if_t_162:
  %r807 = load i64, ptr %r22
  %r808 = add i64 %r807, 1
  store i64 %r808, ptr %r22
  store i64 0, ptr %r806
  br label %if_x_164
if_e_163:
  br label %if_x_164
if_x_164:
  %r809 = load i64, ptr %r806
  %r810 = load ptr, ptr %r682
  call void @bs_dec_rc(ptr %r810)
  %r811 = load ptr, ptr %r678
  call void @bs_dec_rc(ptr %r811)
  br label %w_c_132
w_e_134:
  %r813 = load i64, ptr %r22
  %r814 = load i64, ptr %r10
  %r815 = icmp slt i64 %r813, %r814
  store i1 %r815, ptr %r812
  br i1 %r815, label %sc_rhs_165, label %sc_end_166
sc_rhs_165:
  %r816 = load ptr, ptr %r5
  %r817 = load i64, ptr %r22
  %r818 = getelementptr inbounds i8, ptr %r816, i64 24
  %r819 = load ptr, ptr %r818
  %r820 = getelementptr inbounds i64, ptr %r819, i64 %r817
  %r821 = load i64, ptr %r820
  %r822 = inttoptr i64 %r821 to ptr
  %r823 = getelementptr inbounds i8, ptr %r822, i64 24
  %r824 = load ptr, ptr %r823
  %r825 = call i8 @bs_str_eq(ptr %r824, ptr @.str_24)
  %r826 = icmp ne i8 %r825, 0
  store i1 %r826, ptr %r812
  br label %sc_end_166
sc_end_166:
  %r827 = load i1, ptr %r812
  store i64 0, ptr %r828
  br i1 %r827, label %if_t_167, label %if_e_168
if_t_167:
  %r829 = load i64, ptr %r22
  %r830 = add i64 %r829, 1
  store i64 %r830, ptr %r22
  store i64 0, ptr %r828
  br label %if_x_169
if_e_168:
  br label %if_x_169
if_x_169:
  %r831 = load i64, ptr %r828
  %r832 = load ptr, ptr %r19
  %r833 = call ptr @bs_alloc(i32 6, i32 3, i64 24)
  %r834 = load i1, ptr %r400
  %r835 = getelementptr inbounds i8, ptr %r833, i64 16
  store i1 %r834, ptr %r835
  %r836 = load ptr, ptr %r618
  call void @bs_inc_rc(ptr %r836)
  %r837 = getelementptr inbounds i8, ptr %r833, i64 24
  store ptr %r836, ptr %r837
  %r838 = load ptr, ptr %r644
  call void @bs_inc_rc(ptr %r838)
  %r839 = getelementptr inbounds i8, ptr %r833, i64 32
  store ptr %r838, ptr %r839
  call void @bs_inc_rc(ptr %r833)
  %r840 = ptrtoint ptr %r833 to i64
  %r841 = call ptr @bs_list_push(ptr %r832, i64 %r840)
  store ptr %r841, ptr %r19
  br label %w_c_1
if_e_125:
  br label %if_x_126
if_x_126:
  %r842 = load i64, ptr %r607
  %r844 = load ptr, ptr %r422
  %r845 = call i8 @bs_str_eq(ptr %r844, ptr @.str_66)
  %r846 = icmp ne i8 %r845, 0
  store i1 %r846, ptr %r843
  br i1 %r846, label %sc_rhs_170, label %sc_end_171
sc_rhs_170:
  %r847 = load i64, ptr %r22
  %r848 = add i64 %r847, 1
  %r849 = load i64, ptr %r10
  %r850 = icmp slt i64 %r848, %r849
  store i1 %r850, ptr %r843
  br label %sc_end_171
sc_end_171:
  %r851 = load i1, ptr %r843
  store i64 0, ptr %r852
  br i1 %r851, label %if_t_172, label %if_e_173
if_t_172:
  %r853 = load ptr, ptr %r5
  %r854 = load i64, ptr %r22
  %r855 = add i64 %r854, 1
  %r856 = getelementptr inbounds i8, ptr %r853, i64 24
  %r857 = load ptr, ptr %r856
  %r858 = getelementptr inbounds i64, ptr %r857, i64 %r855
  %r859 = load i64, ptr %r858
  %r860 = inttoptr i64 %r859 to ptr
  %r861 = getelementptr inbounds i8, ptr %r860, i64 24
  %r862 = load ptr, ptr %r861
  store ptr %r862, ptr %r863
  call void @bs_inc_rc(ptr %r862)
  %r864 = load ptr, ptr %r5
  %r865 = load i64, ptr %r22
  %r866 = add i64 %r865, 2
  %r867 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r864, i64 %r866)
  store i64 %r867, ptr %r22
  %r869 = load i64, ptr %r22
  %r870 = load i64, ptr %r10
  %r871 = icmp slt i64 %r869, %r870
  store i1 %r871, ptr %r868
  br i1 %r871, label %sc_rhs_175, label %sc_end_176
sc_rhs_175:
  %r872 = load ptr, ptr %r5
  %r873 = load i64, ptr %r22
  %r874 = getelementptr inbounds i8, ptr %r872, i64 24
  %r875 = load ptr, ptr %r874
  %r876 = getelementptr inbounds i64, ptr %r875, i64 %r873
  %r877 = load i64, ptr %r876
  %r878 = inttoptr i64 %r877 to ptr
  %r879 = getelementptr inbounds i8, ptr %r878, i64 24
  %r880 = load ptr, ptr %r879
  %r881 = call i8 @bs_str_eq(ptr %r880, ptr @.str_9)
  %r882 = icmp ne i8 %r881, 0
  store i1 %r882, ptr %r868
  br label %sc_end_176
sc_end_176:
  %r883 = load i1, ptr %r868
  store i64 0, ptr %r884
  br i1 %r883, label %if_t_177, label %if_e_178
if_t_177:
  %r885 = load i64, ptr %r22
  %r886 = add i64 %r885, 1
  store i64 %r886, ptr %r22
  store i64 0, ptr %r884
  br label %if_x_179
if_e_178:
  br label %if_x_179
if_x_179:
  %r887 = load i64, ptr %r884
  %r888 = call ptr @bs_list_alloc(i64 0)
  store ptr %r888, ptr %r889
  br label %w_c_180
w_c_180:
  %r890 = load i64, ptr %r22
  %r891 = load i64, ptr %r10
  %r892 = icmp slt i64 %r890, %r891
  br i1 %r892, label %w_b_181, label %w_e_182
w_b_181:
  %r893 = load ptr, ptr %r5
  %r894 = load i64, ptr %r22
  %r895 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r893, i64 %r894)
  store i64 %r895, ptr %r22
  %r897 = load i64, ptr %r22
  %r898 = load i64, ptr %r10
  %r899 = icmp sge i64 %r897, %r898
  store i1 %r899, ptr %r896
  br i1 %r899, label %sc_end_184, label %sc_rhs_183
sc_rhs_183:
  %r900 = load ptr, ptr %r5
  %r901 = load i64, ptr %r22
  %r902 = getelementptr inbounds i8, ptr %r900, i64 24
  %r903 = load ptr, ptr %r902
  %r904 = getelementptr inbounds i64, ptr %r903, i64 %r901
  %r905 = load i64, ptr %r904
  %r906 = inttoptr i64 %r905 to ptr
  %r907 = getelementptr inbounds i8, ptr %r906, i64 24
  %r908 = load ptr, ptr %r907
  %r909 = call i8 @bs_str_eq(ptr %r908, ptr @.str_10)
  %r910 = icmp ne i8 %r909, 0
  store i1 %r910, ptr %r896
  br label %sc_end_184
sc_end_184:
  %r911 = load i1, ptr %r896
  store i64 0, ptr %r912
  br i1 %r911, label %if_t_185, label %if_e_186
if_t_185:
  br label %w_e_182
if_e_186:
  br label %if_x_187
if_x_187:
  %r913 = load i64, ptr %r912
  %r914 = load ptr, ptr %r5
  %r915 = load i64, ptr %r22
  %r916 = getelementptr inbounds i8, ptr %r914, i64 24
  %r917 = load ptr, ptr %r916
  %r918 = getelementptr inbounds i64, ptr %r917, i64 %r915
  %r919 = load i64, ptr %r918
  %r920 = inttoptr i64 %r919 to ptr
  %r921 = getelementptr inbounds i8, ptr %r920, i64 24
  %r922 = load ptr, ptr %r921
  store ptr %r922, ptr %r923
  call void @bs_inc_rc(ptr %r922)
  %r924 = load i64, ptr %r22
  %r925 = add i64 %r924, 1
  store i64 %r925, ptr %r22
  %r927 = load i64, ptr %r22
  %r928 = load i64, ptr %r10
  %r929 = icmp slt i64 %r927, %r928
  store i1 %r929, ptr %r926
  br i1 %r929, label %sc_rhs_188, label %sc_end_189
sc_rhs_188:
  %r930 = load ptr, ptr %r5
  %r931 = load i64, ptr %r22
  %r932 = getelementptr inbounds i8, ptr %r930, i64 24
  %r933 = load ptr, ptr %r932
  %r934 = getelementptr inbounds i64, ptr %r933, i64 %r931
  %r935 = load i64, ptr %r934
  %r936 = inttoptr i64 %r935 to ptr
  %r937 = getelementptr inbounds i8, ptr %r936, i64 24
  %r938 = load ptr, ptr %r937
  %r939 = call i8 @bs_str_eq(ptr %r938, ptr @.str_29)
  %r940 = icmp ne i8 %r939, 0
  store i1 %r940, ptr %r926
  br label %sc_end_189
sc_end_189:
  %r941 = load i1, ptr %r926
  store i64 0, ptr %r942
  br i1 %r941, label %if_t_190, label %if_e_191
if_t_190:
  %r943 = load i64, ptr %r22
  %r944 = add i64 %r943, 1
  store i64 %r944, ptr %r22
  store i64 0, ptr %r942
  br label %if_x_192
if_e_191:
  br label %if_x_192
if_x_192:
  %r945 = load i64, ptr %r942
  %r946 = load ptr, ptr %r5
  %r947 = load i64, ptr %r22
  %r948 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r946, i64 %r947)
  store ptr %r948, ptr %r949
  %r950 = load ptr, ptr %r889
  %r951 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r952 = load ptr, ptr %r923
  call void @bs_inc_rc(ptr %r952)
  %r953 = getelementptr inbounds i8, ptr %r951, i64 16
  store ptr %r952, ptr %r953
  %r954 = load ptr, ptr %r949
  %r955 = getelementptr inbounds i8, ptr %r954, i64 16
  %r956 = load ptr, ptr %r955
  call void @bs_inc_rc(ptr %r956)
  %r957 = getelementptr inbounds i8, ptr %r951, i64 24
  store ptr %r956, ptr %r957
  call void @bs_inc_rc(ptr %r951)
  %r958 = ptrtoint ptr %r951 to i64
  %r959 = call ptr @bs_list_push(ptr %r950, i64 %r958)
  store ptr %r959, ptr %r889
  %r960 = load ptr, ptr %r5
  %r961 = load ptr, ptr %r949
  %r962 = getelementptr inbounds i8, ptr %r961, i64 24
  %r963 = load i64, ptr %r962
  %r964 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r960, i64 %r963)
  store i64 %r964, ptr %r22
  %r966 = load i64, ptr %r22
  %r967 = load i64, ptr %r10
  %r968 = icmp slt i64 %r966, %r967
  store i1 %r968, ptr %r965
  br i1 %r968, label %sc_rhs_193, label %sc_end_194
sc_rhs_193:
  %r969 = load ptr, ptr %r5
  %r970 = load i64, ptr %r22
  %r971 = getelementptr inbounds i8, ptr %r969, i64 24
  %r972 = load ptr, ptr %r971
  %r973 = getelementptr inbounds i64, ptr %r972, i64 %r970
  %r974 = load i64, ptr %r973
  %r975 = inttoptr i64 %r974 to ptr
  %r976 = getelementptr inbounds i8, ptr %r975, i64 24
  %r977 = load ptr, ptr %r976
  %r978 = call i8 @bs_str_eq(ptr %r977, ptr @.str_19)
  %r979 = icmp ne i8 %r978, 0
  store i1 %r979, ptr %r965
  br label %sc_end_194
sc_end_194:
  %r980 = load i1, ptr %r965
  store i64 0, ptr %r981
  br i1 %r980, label %if_t_195, label %if_e_196
if_t_195:
  %r982 = load i64, ptr %r22
  %r983 = add i64 %r982, 1
  store i64 %r983, ptr %r22
  store i64 0, ptr %r981
  br label %if_x_197
if_e_196:
  br label %if_x_197
if_x_197:
  %r984 = load i64, ptr %r981
  %r985 = load ptr, ptr %r949
  call void @bs_dec_rc(ptr %r985)
  %r986 = load ptr, ptr %r923
  call void @bs_dec_rc(ptr %r986)
  br label %w_c_180
w_e_182:
  %r988 = load i64, ptr %r22
  %r989 = load i64, ptr %r10
  %r990 = icmp slt i64 %r988, %r989
  store i1 %r990, ptr %r987
  br i1 %r990, label %sc_rhs_198, label %sc_end_199
sc_rhs_198:
  %r991 = load ptr, ptr %r5
  %r992 = load i64, ptr %r22
  %r993 = getelementptr inbounds i8, ptr %r991, i64 24
  %r994 = load ptr, ptr %r993
  %r995 = getelementptr inbounds i64, ptr %r994, i64 %r992
  %r996 = load i64, ptr %r995
  %r997 = inttoptr i64 %r996 to ptr
  %r998 = getelementptr inbounds i8, ptr %r997, i64 24
  %r999 = load ptr, ptr %r998
  %r1000 = call i8 @bs_str_eq(ptr %r999, ptr @.str_10)
  %r1001 = icmp ne i8 %r1000, 0
  store i1 %r1001, ptr %r987
  br label %sc_end_199
sc_end_199:
  %r1002 = load i1, ptr %r987
  store i64 0, ptr %r1003
  br i1 %r1002, label %if_t_200, label %if_e_201
if_t_200:
  %r1004 = load i64, ptr %r22
  %r1005 = add i64 %r1004, 1
  store i64 %r1005, ptr %r22
  store i64 0, ptr %r1003
  br label %if_x_202
if_e_201:
  br label %if_x_202
if_x_202:
  %r1006 = load i64, ptr %r1003
  store ptr @.str_8, ptr %r1007
  %r1008 = load ptr, ptr %r5
  %r1009 = load i64, ptr %r22
  %r1010 = call i64 @bs_fn_core_full_parser_bs_skip_nl(ptr %r1008, i64 %r1009)
  store i64 %r1010, ptr %r22
  %r1012 = load i64, ptr %r22
  %r1013 = load i64, ptr %r10
  %r1014 = icmp slt i64 %r1012, %r1013
  store i1 %r1014, ptr %r1011
  br i1 %r1014, label %sc_rhs_203, label %sc_end_204
sc_rhs_203:
  %r1015 = load ptr, ptr %r5
  %r1016 = load i64, ptr %r22
  %r1017 = getelementptr inbounds i8, ptr %r1015, i64 24
  %r1018 = load ptr, ptr %r1017
  %r1019 = getelementptr inbounds i64, ptr %r1018, i64 %r1016
  %r1020 = load i64, ptr %r1019
  %r1021 = inttoptr i64 %r1020 to ptr
  %r1022 = getelementptr inbounds i8, ptr %r1021, i64 24
  %r1023 = load ptr, ptr %r1022
  %r1024 = call i8 @bs_str_eq(ptr %r1023, ptr @.str_67)
  %r1025 = icmp ne i8 %r1024, 0
  store i1 %r1025, ptr %r1011
  br label %sc_end_204
sc_end_204:
  %r1026 = load i1, ptr %r1011
  store i64 0, ptr %r1027
  br i1 %r1026, label %if_t_205, label %if_e_206
if_t_205:
  %r1028 = load ptr, ptr %r5
  %r1029 = load i64, ptr %r22
  %r1030 = add i64 %r1029, 1
  %r1031 = call ptr @bs_fn_core_full_parser_bs_parse_type_str(ptr %r1028, i64 %r1030)
  store ptr %r1031, ptr %r1032
  %r1033 = load ptr, ptr %r1032
  %r1034 = getelementptr inbounds i8, ptr %r1033, i64 16
  %r1035 = load ptr, ptr %r1034
  call void @bs_inc_rc(ptr %r1035)
  store ptr %r1035, ptr %r1007
  %r1036 = load ptr, ptr %r1032
  %r1037 = getelementptr inbounds i8, ptr %r1036, i64 24
  %r1038 = load i64, ptr %r1037
  store i64 %r1038, ptr %r22
  %r1039 = load ptr, ptr %r1032
  call void @bs_dec_rc(ptr %r1039)
  store i64 0, ptr %r1027
  br label %if_x_207
if_e_206:
  br label %if_x_207
if_x_207:
  %r1040 = load i64, ptr %r1027
  %r1041 = load ptr, ptr %r5
  %r1042 = load i64, ptr %r22
  %r1043 = call ptr @bs_fn_core_full_parser_bs_parse_block(ptr %r1041, i64 %r1042)
  store ptr %r1043, ptr %r1044
  %r1045 = load ptr, ptr %r21
  %r1046 = call ptr @bs_alloc(i32 6, i32 5, i64 40)
  %r1047 = load i1, ptr %r400
  %r1048 = getelementptr inbounds i8, ptr %r1046, i64 16
  store i1 %r1047, ptr %r1048
  %r1049 = load ptr, ptr %r863
  call void @bs_inc_rc(ptr %r1049)
  %r1050 = getelementptr inbounds i8, ptr %r1046, i64 24
  store ptr %r1049, ptr %r1050
  %r1051 = load ptr, ptr %r889
  call void @bs_inc_rc(ptr %r1051)
  %r1052 = getelementptr inbounds i8, ptr %r1046, i64 32
  store ptr %r1051, ptr %r1052
  %r1053 = load ptr, ptr %r1007
  call void @bs_inc_rc(ptr %r1053)
  %r1054 = getelementptr inbounds i8, ptr %r1046, i64 40
  store ptr %r1053, ptr %r1054
  %r1055 = load ptr, ptr %r1044
  %r1056 = getelementptr inbounds i8, ptr %r1055, i64 16
  %r1057 = load ptr, ptr %r1056
  call void @bs_inc_rc(ptr %r1057)
  %r1058 = getelementptr inbounds i8, ptr %r1046, i64 48
  store ptr %r1057, ptr %r1058
  call void @bs_inc_rc(ptr %r1046)
  %r1059 = ptrtoint ptr %r1046 to i64
  %r1060 = call ptr @bs_list_push(ptr %r1045, i64 %r1059)
  store ptr %r1060, ptr %r21
  %r1061 = load ptr, ptr %r1044
  %r1062 = getelementptr inbounds i8, ptr %r1061, i64 24
  %r1063 = load i64, ptr %r1062
  store i64 %r1063, ptr %r22
  br label %w_c_1
if_e_173:
  br label %if_x_174
if_x_174:
  %r1064 = load i64, ptr %r852
  %r1065 = load i64, ptr %r22
  %r1066 = add i64 %r1065, 1
  store i64 %r1066, ptr %r22
  %r1067 = load ptr, ptr %r422
  call void @bs_dec_rc(ptr %r1067)
  %r1068 = load ptr, ptr %r56
  call void @bs_dec_rc(ptr %r1068)
  br label %w_c_1
w_e_3:
  %r1069 = call ptr @bs_alloc(i32 6, i32 8, i64 64)
  %r1070 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r1070)
  %r1071 = getelementptr inbounds i8, ptr %r1069, i64 16
  store ptr %r1070, ptr %r1071
  %r1072 = load i1, ptr %r11
  %r1073 = getelementptr inbounds i8, ptr %r1069, i64 24
  store i1 %r1072, ptr %r1073
  %r1074 = load ptr, ptr %r13
  call void @bs_inc_rc(ptr %r1074)
  %r1075 = getelementptr inbounds i8, ptr %r1069, i64 32
  store ptr %r1074, ptr %r1075
  %r1076 = load ptr, ptr %r15
  call void @bs_inc_rc(ptr %r1076)
  %r1077 = getelementptr inbounds i8, ptr %r1069, i64 40
  store ptr %r1076, ptr %r1077
  %r1078 = load ptr, ptr %r17
  call void @bs_inc_rc(ptr %r1078)
  %r1079 = getelementptr inbounds i8, ptr %r1069, i64 48
  store ptr %r1078, ptr %r1079
  %r1080 = load ptr, ptr %r19
  call void @bs_inc_rc(ptr %r1080)
  %r1081 = getelementptr inbounds i8, ptr %r1069, i64 56
  store ptr %r1080, ptr %r1081
  %r1082 = load ptr, ptr %r21
  call void @bs_inc_rc(ptr %r1082)
  %r1083 = getelementptr inbounds i8, ptr %r1069, i64 64
  store ptr %r1082, ptr %r1083
  %r1084 = load ptr, ptr %r2
  %r1085 = call ptr @bs_sha256(ptr %r1084)
  call void @bs_inc_rc(ptr %r1085)
  %r1086 = getelementptr inbounds i8, ptr %r1069, i64 72
  store ptr %r1085, ptr %r1086
  %r1087 = load ptr, ptr %r21
  %r1088 = icmp ne ptr %r1087, %r1069
  br i1 %r1088, label %arc_d_208, label %arc_s_209
arc_d_208:
  call void @bs_dec_rc(ptr %r1087)
  br label %arc_s_209
arc_s_209:
  %r1089 = load ptr, ptr %r19
  %r1090 = icmp ne ptr %r1089, %r1069
  br i1 %r1090, label %arc_d_210, label %arc_s_211
arc_d_210:
  call void @bs_dec_rc(ptr %r1089)
  br label %arc_s_211
arc_s_211:
  %r1091 = load ptr, ptr %r17
  %r1092 = icmp ne ptr %r1091, %r1069
  br i1 %r1092, label %arc_d_212, label %arc_s_213
arc_d_212:
  call void @bs_dec_rc(ptr %r1091)
  br label %arc_s_213
arc_s_213:
  %r1093 = load ptr, ptr %r15
  %r1094 = icmp ne ptr %r1093, %r1069
  br i1 %r1094, label %arc_d_214, label %arc_s_215
arc_d_214:
  call void @bs_dec_rc(ptr %r1093)
  br label %arc_s_215
arc_s_215:
  %r1095 = load ptr, ptr %r13
  %r1096 = icmp ne ptr %r1095, %r1069
  br i1 %r1096, label %arc_d_216, label %arc_s_217
arc_d_216:
  call void @bs_dec_rc(ptr %r1095)
  br label %arc_s_217
arc_s_217:
  %r1097 = load ptr, ptr %r5
  %r1098 = icmp ne ptr %r1097, %r1069
  br i1 %r1098, label %arc_d_218, label %arc_s_219
arc_d_218:
  call void @bs_dec_rc(ptr %r1097)
  br label %arc_s_219
arc_s_219:
  ret ptr %r1069
}

define i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr %arg_src) {
entry:
  %r1 = alloca ptr
  store ptr %arg_src, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr @.str_68, ptr %r2)
  %r4 = getelementptr inbounds i8, ptr %r3, i64 64
  %r5 = load ptr, ptr %r4
  %r6 = getelementptr inbounds i8, ptr %r5, i64 12
  %r7 = load i32, ptr %r6
  %r8 = zext i32 %r7 to i64
  ret i64 %r8
}

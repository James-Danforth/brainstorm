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
declare ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr, ptr)
declare i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr)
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
declare ptr @bs_fn_core_tokens_bs_keyword_kind(ptr)

@.str_1 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"example \00" }, align 8
@.str_2 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"{\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"}\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"->\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"given \00" }, align 8
@.str_6 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"(\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c")\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"boundary allow { Cli }\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"::\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c".\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"1\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"use \00" }, align 8
@.str_14 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"pub fn main() -> int {\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"  let mut passed = 0\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"  let mut failed = 0\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"  let act_\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c" = \00" }, align 8
@.str_19 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"  let exp_\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"  if act_\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c" == exp_\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c" {\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"    passed = passed + 1\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"  } else {\00" }, align 8
@.str_25 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"    failed = failed + 1\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"    Cli.print(\22[FAIL] \00" }, align 8
@.str_27 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" act={act_\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"} exp={exp_\00" }, align 8
@.str_29 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"}\22)\00" }, align 8
@.str_30 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"  }\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [56 x i8] } { i64 -1, i32 1, i32 55, [56 x i8] c"  let ok_s = if failed == 0 { \22true\22 } else { \22false\22 }\00" }, align 8
@.str_32 = private constant { i64, i32, i32, [84 x i8] } { i64 -1, i32 1, i32 83, [84 x i8] c"  Cli.print(\22{\5C\22ok\5C\22:{ok_s},\5C\22passed\5C\22:{passed},\5C\22failed\5C\22:{failed},\5C\22cached\5C\22:0}\22)\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [55 x i8] } { i64 -1, i32 1, i32 54, [55 x i8] c"  Cli.print(\22Tests: {passed} passed, {failed} failed\22)\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"  if failed > 0 { return 1 }\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"  0\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8

define ptr @bs_fn_core_test_gen_bs_extract_examples(ptr %arg_rel_path, ptr %arg_src) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  %r10 = alloca i64
  %r12 = alloca ptr
  %r13 = alloca i64
  %r25 = alloca ptr
  %r26 = alloca i1
  %r34 = alloca i64
  %r43 = alloca ptr
  %r45 = alloca ptr
  %r59 = alloca ptr
  %r63 = alloca i64
  %r70 = alloca i64
  %r73 = alloca ptr
  %r79 = alloca i64
  %r87 = alloca ptr
  %r91 = alloca i64
  %r101 = alloca ptr
  %r102 = alloca i64
  %r124 = alloca ptr
  %r125 = alloca i1
  %r133 = alloca i64
  %r146 = alloca ptr
  store ptr %arg_rel_path, ptr %r1
  store ptr %arg_src, ptr %r2
  %r3 = load ptr, ptr %r2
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
  %r24 = call ptr @bs_str_trim(ptr %r23)
  store ptr %r24, ptr %r25
  %r27 = load ptr, ptr %r25
  %r28 = call i8 @bs_str_starts_with(ptr %r27, ptr @.str_1)
  %r29 = icmp ne i8 %r28, 0
  store i1 %r29, ptr %r26
  br i1 %r29, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r30 = load ptr, ptr %r25
  %r31 = call i8 @bs_str_ends_with(ptr %r30, ptr @.str_2)
  %r32 = icmp ne i8 %r31, 0
  store i1 %r32, ptr %r26
  br label %sc_end_5
sc_end_5:
  %r33 = load i1, ptr %r26
  store i64 0, ptr %r34
  br i1 %r33, label %if_t_6, label %if_e_7
if_t_6:
  %r35 = load ptr, ptr %r25
  %r36 = load ptr, ptr %r25
  %r37 = getelementptr inbounds i8, ptr %r36, i64 12
  %r38 = load i32, ptr %r37
  %r39 = zext i32 %r38 to i64
  %r40 = sub i64 %r39, 1
  %r41 = call ptr @bs_str_slice(ptr %r35, i64 8, i64 %r40)
  %r42 = call ptr @bs_str_trim(ptr %r41)
  store ptr %r42, ptr %r43
  %r44 = load ptr, ptr %r43
  store ptr %r44, ptr %r45
  call void @bs_inc_rc(ptr %r44)
  %r46 = load i64, ptr %r13
  %r47 = add i64 %r46, 1
  store i64 %r47, ptr %r13
  br label %w_c_9
w_c_9:
  %r48 = load i64, ptr %r13
  %r49 = load i64, ptr %r10
  %r50 = icmp slt i64 %r48, %r49
  br i1 %r50, label %w_b_10, label %w_e_11
w_b_10:
  %r51 = load ptr, ptr %r5
  %r52 = load i64, ptr %r13
  %r53 = getelementptr inbounds i8, ptr %r51, i64 24
  %r54 = load ptr, ptr %r53
  %r55 = getelementptr inbounds i64, ptr %r54, i64 %r52
  %r56 = load i64, ptr %r55
  %r57 = inttoptr i64 %r56 to ptr
  %r58 = call ptr @bs_str_trim(ptr %r57)
  store ptr %r58, ptr %r59
  %r60 = load ptr, ptr %r59
  %r61 = call i8 @bs_str_eq(ptr %r60, ptr @.str_3)
  %r62 = icmp ne i8 %r61, 0
  store i64 0, ptr %r63
  br i1 %r62, label %if_t_12, label %if_e_13
if_t_12:
  %r64 = load i64, ptr %r13
  %r65 = add i64 %r64, 1
  store i64 %r65, ptr %r13
  br label %w_e_11
if_e_13:
  br label %if_x_14
if_x_14:
  %r66 = load i64, ptr %r63
  %r67 = load ptr, ptr %r59
  %r68 = call i8 @bs_str_contains(ptr %r67, ptr @.str_4)
  %r69 = icmp ne i8 %r68, 0
  store i64 0, ptr %r70
  br i1 %r69, label %if_t_15, label %if_e_16
if_t_15:
  %r71 = load ptr, ptr %r59
  %r72 = call ptr @bs_str_split(ptr %r71, ptr @.str_4)
  store ptr %r72, ptr %r73
  %r74 = load ptr, ptr %r73
  %r75 = getelementptr inbounds i8, ptr %r74, i64 12
  %r76 = load i32, ptr %r75
  %r77 = zext i32 %r76 to i64
  %r78 = icmp sge i64 %r77, 2
  store i64 0, ptr %r79
  br i1 %r78, label %if_t_18, label %if_e_19
if_t_18:
  %r80 = load ptr, ptr %r73
  %r81 = getelementptr inbounds i8, ptr %r80, i64 24
  %r82 = load ptr, ptr %r81
  %r83 = getelementptr inbounds i64, ptr %r82, i64 0
  %r84 = load i64, ptr %r83
  %r85 = inttoptr i64 %r84 to ptr
  %r86 = call ptr @bs_str_trim(ptr %r85)
  store ptr %r86, ptr %r87
  %r88 = load ptr, ptr %r87
  %r89 = call i8 @bs_str_starts_with(ptr %r88, ptr @.str_5)
  %r90 = icmp ne i8 %r89, 0
  store i64 0, ptr %r91
  br i1 %r90, label %if_t_21, label %if_e_22
if_t_21:
  %r92 = load ptr, ptr %r87
  %r93 = load ptr, ptr %r87
  %r94 = getelementptr inbounds i8, ptr %r93, i64 12
  %r95 = load i32, ptr %r94
  %r96 = zext i32 %r95 to i64
  %r97 = call ptr @bs_str_slice(ptr %r92, i64 6, i64 %r96)
  %r98 = call ptr @bs_str_trim(ptr %r97)
  store ptr %r98, ptr %r87
  store i64 0, ptr %r91
  br label %if_x_23
if_e_22:
  br label %if_x_23
if_x_23:
  %r99 = load i64, ptr %r91
  %r100 = call ptr @bs_list_alloc(i64 0)
  store ptr %r100, ptr %r101
  store i64 1, ptr %r102
  br label %w_c_24
w_c_24:
  %r103 = load i64, ptr %r102
  %r104 = load ptr, ptr %r73
  %r105 = getelementptr inbounds i8, ptr %r104, i64 12
  %r106 = load i32, ptr %r105
  %r107 = zext i32 %r106 to i64
  %r108 = icmp slt i64 %r103, %r107
  br i1 %r108, label %w_b_25, label %w_e_26
w_b_25:
  %r109 = load ptr, ptr %r101
  %r110 = load ptr, ptr %r73
  %r111 = load i64, ptr %r102
  %r112 = getelementptr inbounds i8, ptr %r110, i64 24
  %r113 = load ptr, ptr %r112
  %r114 = getelementptr inbounds i64, ptr %r113, i64 %r111
  %r115 = load i64, ptr %r114
  %r116 = inttoptr i64 %r115 to ptr
  call void @bs_inc_rc(ptr %r116)
  %r117 = ptrtoint ptr %r116 to i64
  %r118 = call ptr @bs_list_push(ptr %r109, i64 %r117)
  store ptr %r118, ptr %r101
  %r119 = load i64, ptr %r102
  %r120 = add i64 %r119, 1
  store i64 %r120, ptr %r102
  br label %w_c_24
w_e_26:
  %r121 = load ptr, ptr %r101
  %r122 = call ptr @bs_list_join(ptr %r121, ptr @.str_4)
  %r123 = call ptr @bs_str_trim(ptr %r122)
  store ptr %r123, ptr %r124
  %r126 = load ptr, ptr %r87
  %r127 = call i8 @bs_str_starts_with(ptr %r126, ptr @.str_6)
  %r128 = icmp ne i8 %r127, 0
  store i1 %r128, ptr %r125
  br i1 %r128, label %sc_rhs_27, label %sc_end_28
sc_rhs_27:
  %r129 = load ptr, ptr %r87
  %r130 = call i8 @bs_str_ends_with(ptr %r129, ptr @.str_7)
  %r131 = icmp ne i8 %r130, 0
  store i1 %r131, ptr %r125
  br label %sc_end_28
sc_end_28:
  %r132 = load i1, ptr %r125
  store i64 0, ptr %r133
  br i1 %r132, label %if_t_29, label %if_e_30
if_t_29:
  %r134 = load ptr, ptr %r87
  %r135 = load ptr, ptr %r87
  %r136 = getelementptr inbounds i8, ptr %r135, i64 12
  %r137 = load i32, ptr %r136
  %r138 = zext i32 %r137 to i64
  %r139 = sub i64 %r138, 1
  %r140 = call ptr @bs_str_slice(ptr %r134, i64 1, i64 %r139)
  %r141 = ptrtoint ptr %r140 to i64
  store i64 %r141, ptr %r133
  br label %if_x_31
if_e_30:
  %r142 = load ptr, ptr %r87
  %r143 = ptrtoint ptr %r142 to i64
  store i64 %r143, ptr %r133
  br label %if_x_31
if_x_31:
  %r144 = load i64, ptr %r133
  %r145 = inttoptr i64 %r144 to ptr
  store ptr %r145, ptr %r146
  call void @bs_inc_rc(ptr %r145)
  %r147 = load ptr, ptr %r12
  %r148 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r149 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r149)
  %r150 = getelementptr inbounds i8, ptr %r148, i64 16
  store ptr %r149, ptr %r150
  %r151 = load ptr, ptr %r45
  call void @bs_inc_rc(ptr %r151)
  %r152 = getelementptr inbounds i8, ptr %r148, i64 24
  store ptr %r151, ptr %r152
  %r153 = load ptr, ptr %r146
  call void @bs_inc_rc(ptr %r153)
  %r154 = getelementptr inbounds i8, ptr %r148, i64 32
  store ptr %r153, ptr %r154
  %r155 = load ptr, ptr %r124
  call void @bs_inc_rc(ptr %r155)
  %r156 = getelementptr inbounds i8, ptr %r148, i64 40
  store ptr %r155, ptr %r156
  call void @bs_inc_rc(ptr %r148)
  %r157 = ptrtoint ptr %r148 to i64
  %r158 = call ptr @bs_list_push(ptr %r147, i64 %r157)
  store ptr %r158, ptr %r12
  %r159 = load ptr, ptr %r146
  call void @bs_dec_rc(ptr %r159)
  %r160 = load ptr, ptr %r124
  call void @bs_dec_rc(ptr %r160)
  %r161 = load ptr, ptr %r101
  call void @bs_dec_rc(ptr %r161)
  %r162 = load ptr, ptr %r87
  call void @bs_dec_rc(ptr %r162)
  store i64 0, ptr %r79
  br label %if_x_20
if_e_19:
  br label %if_x_20
if_x_20:
  %r163 = load i64, ptr %r79
  %r164 = load ptr, ptr %r73
  call void @bs_dec_rc(ptr %r164)
  store i64 %r163, ptr %r70
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r165 = load i64, ptr %r70
  %r166 = load i64, ptr %r13
  %r167 = add i64 %r166, 1
  store i64 %r167, ptr %r13
  %r168 = load ptr, ptr %r59
  call void @bs_dec_rc(ptr %r168)
  br label %w_c_9
w_e_11:
  br label %w_c_1
if_e_7:
  br label %if_x_8
if_x_8:
  %r169 = load i64, ptr %r34
  %r170 = load i64, ptr %r13
  %r171 = add i64 %r170, 1
  store i64 %r171, ptr %r13
  %r172 = load ptr, ptr %r25
  call void @bs_dec_rc(ptr %r172)
  br label %w_c_1
w_e_3:
  %r173 = load ptr, ptr %r12
  call void @bs_inc_rc(ptr %r173)
  %r174 = load ptr, ptr %r12
  %r175 = icmp ne ptr %r174, %r173
  br i1 %r175, label %arc_d_32, label %arc_s_33
arc_d_32:
  call void @bs_dec_rc(ptr %r174)
  br label %arc_s_33
arc_s_33:
  %r176 = load ptr, ptr %r5
  %r177 = icmp ne ptr %r176, %r173
  br i1 %r177, label %arc_d_34, label %arc_s_35
arc_d_34:
  call void @bs_dec_rc(ptr %r176)
  br label %arc_s_35
arc_s_35:
  ret ptr %r173
}

define ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr %arg_cases, ptr %arg_filter_sym, i1 %arg_as_json) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r5 = alloca ptr
  %r10 = alloca ptr
  %r12 = alloca ptr
  %r19 = alloca i64
  %r20 = alloca ptr
  %r26 = alloca i1
  %r27 = alloca i1
  %r50 = alloca i64
  %r60 = alloca ptr
  %r67 = alloca ptr
  %r74 = alloca i64
  %r99 = alloca i64
  %r106 = alloca i64
  %r107 = alloca ptr
  %r116 = alloca ptr
  %r120 = alloca ptr
  %r124 = alloca ptr
  %r131 = alloca ptr
  %r177 = alloca i64
  %r203 = alloca i64
  store ptr %arg_cases, ptr %r1
  store ptr %arg_filter_sym, ptr %r2
  store i1 %arg_as_json, ptr %r3
  %r4 = call ptr @bs_list_alloc(i64 0)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_8)
  %r7 = ptrtoint ptr @.str_8 to i64
  %r8 = call ptr @bs_list_push(ptr %r6, i64 %r7)
  store ptr %r8, ptr %r5
  %r9 = call ptr @bs_map_new()
  store ptr %r9, ptr %r10
  %r11 = call ptr @bs_list_alloc(i64 0)
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r1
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
  %r28 = load ptr, ptr %r2
  %r29 = call i8 @bs_str_eq(ptr %r28, ptr @.str_9)
  %r30 = icmp eq i8 %r29, 0
  store i1 %r30, ptr %r27
  br i1 %r30, label %sc_rhs_5, label %sc_end_6
sc_rhs_5:
  %r31 = load ptr, ptr %r20
  %r32 = getelementptr inbounds i8, ptr %r31, i64 24
  %r33 = load ptr, ptr %r32
  %r34 = load ptr, ptr %r2
  %r35 = call i8 @bs_str_eq(ptr %r33, ptr %r34)
  %r36 = icmp eq i8 %r35, 0
  store i1 %r36, ptr %r27
  br label %sc_end_6
sc_end_6:
  %r37 = load i1, ptr %r27
  store i1 %r37, ptr %r26
  br i1 %r37, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r38 = load ptr, ptr %r20
  %r39 = getelementptr inbounds i8, ptr %r38, i64 16
  %r40 = load ptr, ptr %r39
  %r41 = call ptr @bs_str_concat(ptr %r40, ptr @.str_10)
  %r42 = load ptr, ptr %r20
  %r43 = getelementptr inbounds i8, ptr %r42, i64 24
  %r44 = load ptr, ptr %r43
  %r45 = call ptr @bs_str_concat(ptr %r41, ptr %r44)
  %r46 = load ptr, ptr %r2
  %r47 = call i8 @bs_str_eq(ptr %r45, ptr %r46)
  %r48 = icmp eq i8 %r47, 0
  store i1 %r48, ptr %r26
  br label %sc_end_8
sc_end_8:
  %r49 = load i1, ptr %r26
  store i64 0, ptr %r50
  br i1 %r49, label %if_t_9, label %if_e_10
if_t_9:
  br label %f_s_3
if_e_10:
  br label %if_x_11
if_x_11:
  %r51 = load i64, ptr %r50
  %r52 = load ptr, ptr %r12
  %r53 = load ptr, ptr %r20
  call void @bs_inc_rc(ptr %r53)
  %r54 = ptrtoint ptr %r53 to i64
  %r55 = call ptr @bs_list_push(ptr %r52, i64 %r54)
  store ptr %r55, ptr %r12
  %r56 = load ptr, ptr %r20
  %r57 = getelementptr inbounds i8, ptr %r56, i64 16
  %r58 = load ptr, ptr %r57
  %r59 = call ptr @bs_fn_core_editor_bs_mod_path_from_rel(ptr %r58)
  store ptr %r59, ptr %r60
  %r61 = load ptr, ptr %r60
  %r62 = call ptr @bs_str_concat(ptr %r61, ptr @.str_11)
  %r63 = load ptr, ptr %r20
  %r64 = getelementptr inbounds i8, ptr %r63, i64 24
  %r65 = load ptr, ptr %r64
  %r66 = call ptr @bs_str_concat(ptr %r62, ptr %r65)
  store ptr %r66, ptr %r67
  %r68 = load ptr, ptr %r10
  %r69 = load ptr, ptr %r67
  %r70 = call i8 @bs_map_has(ptr %r68, ptr %r69)
  %r71 = icmp ne i8 %r70, 0
  %r73 = xor i1 %r71, true
  store i64 0, ptr %r74
  br i1 %r73, label %if_t_12, label %if_e_13
if_t_12:
  %r75 = load ptr, ptr %r10
  %r76 = load ptr, ptr %r67
  call void @bs_inc_rc(ptr @.str_12)
  %r77 = ptrtoint ptr @.str_12 to i64
  %r78 = call ptr @bs_map_set(ptr %r75, ptr %r76, i64 %r77)
  store ptr %r78, ptr %r10
  %r79 = load ptr, ptr %r5
  %r80 = load ptr, ptr %r67
  %r81 = call ptr @bs_str_concat(ptr @.str_13, ptr %r80)
  call void @bs_inc_rc(ptr %r81)
  %r82 = ptrtoint ptr %r81 to i64
  %r83 = call ptr @bs_list_push(ptr %r79, i64 %r82)
  store ptr %r83, ptr %r5
  store i64 0, ptr %r74
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r84 = load i64, ptr %r74
  %r85 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r85)
  br label %f_s_3
f_s_3:
  %r86 = add i64 %r21, 1
  store i64 %r86, ptr %r19
  br label %f_c_1
f_e_4:
  %r87 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_9)
  %r88 = ptrtoint ptr @.str_9 to i64
  %r89 = call ptr @bs_list_push(ptr %r87, i64 %r88)
  store ptr %r89, ptr %r5
  %r90 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_14)
  %r91 = ptrtoint ptr @.str_14 to i64
  %r92 = call ptr @bs_list_push(ptr %r90, i64 %r91)
  store ptr %r92, ptr %r5
  %r93 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_15)
  %r94 = ptrtoint ptr @.str_15 to i64
  %r95 = call ptr @bs_list_push(ptr %r93, i64 %r94)
  store ptr %r95, ptr %r5
  %r96 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_16)
  %r97 = ptrtoint ptr @.str_16 to i64
  %r98 = call ptr @bs_list_push(ptr %r96, i64 %r97)
  store ptr %r98, ptr %r5
  store i64 0, ptr %r99
  %r100 = load ptr, ptr %r12
  %r101 = getelementptr inbounds i8, ptr %r100, i64 12
  %r102 = load i32, ptr %r101
  %r103 = zext i32 %r102 to i64
  %r104 = getelementptr inbounds i8, ptr %r100, i64 24
  %r105 = load ptr, ptr %r104
  store i64 0, ptr %r106
  br label %f_c_15
f_c_15:
  %r108 = load i64, ptr %r106
  %r109 = icmp slt i64 %r108, %r103
  br i1 %r109, label %f_b_16, label %f_e_18
f_b_16:
  %r110 = getelementptr inbounds i64, ptr %r105, i64 %r108
  %r111 = load i64, ptr %r110
  %r112 = inttoptr i64 %r111 to ptr
  store ptr %r112, ptr %r107
  %r113 = load ptr, ptr %r107
  %r114 = getelementptr inbounds i8, ptr %r113, i64 24
  %r115 = load ptr, ptr %r114
  store ptr %r115, ptr %r116
  call void @bs_inc_rc(ptr %r115)
  %r117 = load ptr, ptr %r107
  %r118 = getelementptr inbounds i8, ptr %r117, i64 32
  %r119 = load ptr, ptr %r118
  store ptr %r119, ptr %r120
  call void @bs_inc_rc(ptr %r119)
  %r121 = load ptr, ptr %r107
  %r122 = getelementptr inbounds i8, ptr %r121, i64 40
  %r123 = load ptr, ptr %r122
  store ptr %r123, ptr %r124
  call void @bs_inc_rc(ptr %r123)
  %r125 = load ptr, ptr %r107
  %r126 = getelementptr inbounds i8, ptr %r125, i64 16
  %r127 = load ptr, ptr %r126
  %r128 = call ptr @bs_str_concat(ptr %r127, ptr @.str_10)
  %r129 = load ptr, ptr %r116
  %r130 = call ptr @bs_str_concat(ptr %r128, ptr %r129)
  store ptr %r130, ptr %r131
  %r132 = load ptr, ptr %r5
  %r133 = load i64, ptr %r99
  %r134 = call ptr @bs_int_to_str(i64 %r133)
  %r135 = call ptr @bs_str_concat(ptr @.str_17, ptr %r134)
  %r136 = call ptr @bs_str_concat(ptr %r135, ptr @.str_18)
  %r137 = load ptr, ptr %r116
  %r138 = call ptr @bs_str_concat(ptr %r136, ptr %r137)
  %r139 = call ptr @bs_str_concat(ptr %r138, ptr @.str_6)
  %r140 = load ptr, ptr %r120
  %r141 = call ptr @bs_str_concat(ptr %r139, ptr %r140)
  %r142 = call ptr @bs_str_concat(ptr %r141, ptr @.str_7)
  call void @bs_inc_rc(ptr %r142)
  %r143 = ptrtoint ptr %r142 to i64
  %r144 = call ptr @bs_list_push(ptr %r132, i64 %r143)
  store ptr %r144, ptr %r5
  %r145 = load ptr, ptr %r5
  %r146 = load i64, ptr %r99
  %r147 = call ptr @bs_int_to_str(i64 %r146)
  %r148 = call ptr @bs_str_concat(ptr @.str_19, ptr %r147)
  %r149 = call ptr @bs_str_concat(ptr %r148, ptr @.str_18)
  %r150 = load ptr, ptr %r124
  %r151 = call ptr @bs_str_concat(ptr %r149, ptr %r150)
  call void @bs_inc_rc(ptr %r151)
  %r152 = ptrtoint ptr %r151 to i64
  %r153 = call ptr @bs_list_push(ptr %r145, i64 %r152)
  store ptr %r153, ptr %r5
  %r154 = load ptr, ptr %r5
  %r155 = load i64, ptr %r99
  %r156 = call ptr @bs_int_to_str(i64 %r155)
  %r157 = call ptr @bs_str_concat(ptr @.str_20, ptr %r156)
  %r158 = call ptr @bs_str_concat(ptr %r157, ptr @.str_21)
  %r159 = load i64, ptr %r99
  %r160 = call ptr @bs_int_to_str(i64 %r159)
  %r161 = call ptr @bs_str_concat(ptr %r158, ptr %r160)
  %r162 = call ptr @bs_str_concat(ptr %r161, ptr @.str_22)
  call void @bs_inc_rc(ptr %r162)
  %r163 = ptrtoint ptr %r162 to i64
  %r164 = call ptr @bs_list_push(ptr %r154, i64 %r163)
  store ptr %r164, ptr %r5
  %r165 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_23)
  %r166 = ptrtoint ptr @.str_23 to i64
  %r167 = call ptr @bs_list_push(ptr %r165, i64 %r166)
  store ptr %r167, ptr %r5
  %r168 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_24)
  %r169 = ptrtoint ptr @.str_24 to i64
  %r170 = call ptr @bs_list_push(ptr %r168, i64 %r169)
  store ptr %r170, ptr %r5
  %r171 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_25)
  %r172 = ptrtoint ptr @.str_25 to i64
  %r173 = call ptr @bs_list_push(ptr %r171, i64 %r172)
  store ptr %r173, ptr %r5
  %r174 = load i1, ptr %r3
  %r176 = xor i1 %r174, true
  store i64 0, ptr %r177
  br i1 %r176, label %if_t_19, label %if_e_20
if_t_19:
  %r178 = load ptr, ptr %r5
  %r179 = load ptr, ptr %r131
  %r180 = call ptr @bs_str_concat(ptr @.str_26, ptr %r179)
  %r181 = call ptr @bs_str_concat(ptr %r180, ptr @.str_27)
  %r182 = load i64, ptr %r99
  %r183 = call ptr @bs_int_to_str(i64 %r182)
  %r184 = call ptr @bs_str_concat(ptr %r181, ptr %r183)
  %r185 = call ptr @bs_str_concat(ptr %r184, ptr @.str_28)
  %r186 = load i64, ptr %r99
  %r187 = call ptr @bs_int_to_str(i64 %r186)
  %r188 = call ptr @bs_str_concat(ptr %r185, ptr %r187)
  %r189 = call ptr @bs_str_concat(ptr %r188, ptr @.str_29)
  call void @bs_inc_rc(ptr %r189)
  %r190 = ptrtoint ptr %r189 to i64
  %r191 = call ptr @bs_list_push(ptr %r178, i64 %r190)
  store ptr %r191, ptr %r5
  store i64 0, ptr %r177
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r192 = load i64, ptr %r177
  %r193 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_30)
  %r194 = ptrtoint ptr @.str_30 to i64
  %r195 = call ptr @bs_list_push(ptr %r193, i64 %r194)
  store ptr %r195, ptr %r5
  %r196 = load i64, ptr %r99
  %r197 = add i64 %r196, 1
  store i64 %r197, ptr %r99
  %r198 = load ptr, ptr %r124
  call void @bs_dec_rc(ptr %r198)
  %r199 = load ptr, ptr %r120
  call void @bs_dec_rc(ptr %r199)
  %r200 = load ptr, ptr %r116
  call void @bs_dec_rc(ptr %r200)
  br label %f_s_17
f_s_17:
  %r201 = add i64 %r108, 1
  store i64 %r201, ptr %r106
  br label %f_c_15
f_e_18:
  %r202 = load i1, ptr %r3
  store i64 0, ptr %r203
  br i1 %r202, label %if_t_22, label %if_e_23
if_t_22:
  %r204 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_31)
  %r205 = ptrtoint ptr @.str_31 to i64
  %r206 = call ptr @bs_list_push(ptr %r204, i64 %r205)
  store ptr %r206, ptr %r5
  %r207 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_32)
  %r208 = ptrtoint ptr @.str_32 to i64
  %r209 = call ptr @bs_list_push(ptr %r207, i64 %r208)
  store ptr %r209, ptr %r5
  store i64 0, ptr %r203
  br label %if_x_24
if_e_23:
  %r210 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_33)
  %r211 = ptrtoint ptr @.str_33 to i64
  %r212 = call ptr @bs_list_push(ptr %r210, i64 %r211)
  store ptr %r212, ptr %r5
  store i64 0, ptr %r203
  br label %if_x_24
if_x_24:
  %r213 = load i64, ptr %r203
  %r214 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_34)
  %r215 = ptrtoint ptr @.str_34 to i64
  %r216 = call ptr @bs_list_push(ptr %r214, i64 %r215)
  store ptr %r216, ptr %r5
  %r217 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_35)
  %r218 = ptrtoint ptr @.str_35 to i64
  %r219 = call ptr @bs_list_push(ptr %r217, i64 %r218)
  store ptr %r219, ptr %r5
  %r220 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_3)
  %r221 = ptrtoint ptr @.str_3 to i64
  %r222 = call ptr @bs_list_push(ptr %r220, i64 %r221)
  store ptr %r222, ptr %r5
  %r223 = load ptr, ptr %r5
  %r224 = call ptr @bs_list_join(ptr %r223, ptr @.str_36)
  %r225 = call ptr @bs_str_concat(ptr %r224, ptr @.str_36)
  %r226 = load ptr, ptr %r12
  %r227 = icmp ne ptr %r226, %r225
  br i1 %r227, label %arc_d_25, label %arc_s_26
arc_d_25:
  call void @bs_dec_rc(ptr %r226)
  br label %arc_s_26
arc_s_26:
  %r228 = load ptr, ptr %r10
  %r229 = icmp ne ptr %r228, %r225
  br i1 %r229, label %arc_d_27, label %arc_s_28
arc_d_27:
  call void @bs_dec_rc(ptr %r228)
  br label %arc_s_28
arc_s_28:
  %r230 = load ptr, ptr %r5
  %r231 = icmp ne ptr %r230, %r225
  br i1 %r231, label %arc_d_29, label %arc_s_30
arc_d_29:
  call void @bs_dec_rc(ptr %r230)
  br label %arc_s_30
arc_s_30:
  ret ptr %r225
}

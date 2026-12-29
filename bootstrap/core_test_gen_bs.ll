; Brainstorm v2 LLVM IR
declare ptr @bs_alloc(i32, i32, i64)
declare void @bs_inc_rc(ptr)
declare void @bs_dec_rc(ptr)
declare ptr @bs_record_reuse(ptr, i64)
declare ptr @bs_enum_new(i64, i64)
declare ptr @bs_list_alloc(i64)
declare ptr @bs_list_push(ptr, i64)
declare ptr @bs_list_join(ptr, ptr)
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
declare ptr @bs_str_split(ptr, ptr)
declare ptr @bs_str_lines(ptr)
declare ptr @bs_str_to_int(ptr)
declare ptr @bs_int_to_str(i64)
declare ptr @bs_bool_to_str(i8)
declare ptr @bs_float_to_str(double)
declare ptr @bs_bytes_from_str(ptr)
declare ptr @bs_map_new()
declare ptr @bs_map_set(ptr, ptr, i64)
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
declare ptr @bs_fs_read(ptr)
declare ptr @bs_fs_write(ptr, ptr)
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
declare void @bs_todo(ptr)
declare double @llvm.sqrt.f64(double)
declare double @llvm.fabs.f64(double)
declare double @llvm.log.f64(double)
declare double @llvm.log2.f64(double)
declare double @llvm.exp.f64(double)
declare ptr @bs_fn_core_editor_bs_auto_imports_for(ptr, ptr, ptr)
declare ptr @bs_fn_core_check_bs_check_modules(ptr, ptr)
declare i64 @bs_fn_core_editor_bs_count_callers(ptr, ptr)
declare i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr)
declare i64 @bs_fn_core_lexer_bs_count_tokens(ptr)
declare ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr, ptr)
declare ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr, ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_policy_ll(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_runtime_decls()
declare ptr @bs_fn_core_editor_bs_extract_symbol_source(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_format_bs_source(ptr)
declare ptr @bs_fn_core_editor_bs_impact_symbol_report(ptr, ptr)
declare i1 @bs_fn_core_editor_bs_is_ident_byte(i64)
declare ptr @bs_fn_boundaries_main_bs_join_path(ptr, ptr)
declare ptr @bs_fn_core_tokens_bs_keyword_kind(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr)
declare i64 @bs_main()
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_materialize_map_file(ptr)
declare ptr @bs_fn_core_editor_bs_mod_path_from_rel(ptr)
declare ptr @bs_fn_core_editor_bs_parse_apply_ops(ptr)
declare ptr @bs_fn_core_manifest_bs_parse_manifest(ptr)
declare ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr)
declare ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr, ptr)
declare ptr @bs_fn_core_parser_bs_parse_module_summary(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_rename_in_source(ptr, ptr, ptr)
declare ptr @bs_fn_core_graph_bs_render_module_map(ptr)
declare ptr @bs_fn_core_graph_bs_render_project_map(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_core_bs()
declare ptr @bs_fn_core_editor_bs_scaffold_main_bs()
declare ptr @bs_fn_core_editor_bs_scaffold_toml(ptr)
declare ptr @bs_fn_core_editor_bs_show_symbol_report(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_put(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_rm(ptr, ptr)
declare i1 @bs_fn_core_editor_bs_src_contains_ident(ptr, ptr)
declare ptr @bs_fn_core_lexer_bs_tokenize(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr)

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
  store ptr %arg_rel_path, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_src, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = call ptr @bs_str_lines(ptr %r3)
  %r5 = alloca ptr
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r5
  %r7 = getelementptr i8, ptr %r6, i64 12
  %r8 = load i32, ptr %r7
  %r9 = zext i32 %r8 to i64
  %r10 = alloca i64
  store i64 %r9, ptr %r10
  %r11 = call ptr @bs_list_alloc(i64 0)
  %r12 = alloca ptr
  store ptr %r11, ptr %r12
  %r13 = alloca i64
  store i64 0, ptr %r13
  br label %while_cond_1
while_cond_1:
  %r14 = load i64, ptr %r13
  %r15 = load i64, ptr %r10
  %r16 = icmp slt i64 %r14, %r15
  br i1 %r16, label %while_body_2, label %while_end_3
while_body_2:
  %r17 = load ptr, ptr %r5
  %r18 = load i64, ptr %r13
  %r19 = getelementptr inbounds i8, ptr %r17, i64 24
  %r20 = load ptr, ptr %r19
  %r21 = getelementptr inbounds i64, ptr %r20, i64 %r18
  %r22 = load i64, ptr %r21
  %r23 = inttoptr i64 %r22 to ptr
  %r24 = call ptr @bs_str_trim(ptr %r23)
  %r25 = alloca ptr
  store ptr %r24, ptr %r25
  %r26 = alloca i1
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
  %r34 = alloca i64
  br i1 %r33, label %if_then_6, label %if_else_7
if_then_6:
  %r35 = load ptr, ptr %r25
  %r36 = load ptr, ptr %r25
  %r37 = getelementptr i8, ptr %r36, i64 12
  %r38 = load i32, ptr %r37
  %r39 = zext i32 %r38 to i64
  %r40 = sub i64 %r39, 1
  %r41 = call ptr @bs_str_slice(ptr %r35, i64 8, i64 %r40)
  %r42 = call ptr @bs_str_trim(ptr %r41)
  %r43 = alloca ptr
  store ptr %r42, ptr %r43
  %r44 = load ptr, ptr %r43
  %r45 = alloca ptr
  store ptr %r44, ptr %r45
  call void @bs_inc_rc(ptr %r44)
  %r46 = load i64, ptr %r13
  %r47 = add i64 %r46, 1
  store i64 %r47, ptr %r13
  br label %while_cond_9
while_cond_9:
  %r48 = load i64, ptr %r13
  %r49 = load i64, ptr %r10
  %r50 = icmp slt i64 %r48, %r49
  br i1 %r50, label %while_body_10, label %while_end_11
while_body_10:
  %r51 = load ptr, ptr %r5
  %r52 = load i64, ptr %r13
  %r53 = getelementptr inbounds i8, ptr %r51, i64 24
  %r54 = load ptr, ptr %r53
  %r55 = getelementptr inbounds i64, ptr %r54, i64 %r52
  %r56 = load i64, ptr %r55
  %r57 = inttoptr i64 %r56 to ptr
  %r58 = call ptr @bs_str_trim(ptr %r57)
  %r59 = alloca ptr
  store ptr %r58, ptr %r59
  %r60 = load ptr, ptr %r59
  %r61 = call i8 @bs_str_eq(ptr %r60, ptr @.str_3)
  %r62 = icmp ne i8 %r61, 0
  %r63 = alloca i64
  br i1 %r62, label %if_then_12, label %if_else_13
if_then_12:
  %r64 = load i64, ptr %r13
  %r65 = add i64 %r64, 1
  store i64 %r65, ptr %r13
  br label %while_end_11
if_else_13:
  store i64 0, ptr %r63
  br label %if_end_14
if_end_14:
  %r66 = load i64, ptr %r63
  %r67 = load ptr, ptr %r59
  %r68 = call i8 @bs_str_contains(ptr %r67, ptr @.str_4)
  %r69 = icmp ne i8 %r68, 0
  %r70 = alloca i64
  br i1 %r69, label %if_then_15, label %if_else_16
if_then_15:
  %r71 = load ptr, ptr %r59
  %r72 = call ptr @bs_str_split(ptr %r71, ptr @.str_4)
  %r73 = alloca ptr
  store ptr %r72, ptr %r73
  %r74 = load ptr, ptr %r73
  %r75 = getelementptr i8, ptr %r74, i64 12
  %r76 = load i32, ptr %r75
  %r77 = zext i32 %r76 to i64
  %r78 = icmp sge i64 %r77, 2
  %r79 = alloca i64
  br i1 %r78, label %if_then_18, label %if_else_19
if_then_18:
  %r80 = load ptr, ptr %r73
  %r81 = getelementptr inbounds i8, ptr %r80, i64 24
  %r82 = load ptr, ptr %r81
  %r83 = getelementptr inbounds i64, ptr %r82, i64 0
  %r84 = load i64, ptr %r83
  %r85 = inttoptr i64 %r84 to ptr
  %r86 = call ptr @bs_str_trim(ptr %r85)
  %r87 = alloca ptr
  store ptr %r86, ptr %r87
  %r88 = load ptr, ptr %r87
  %r89 = call i8 @bs_str_starts_with(ptr %r88, ptr @.str_5)
  %r90 = icmp ne i8 %r89, 0
  %r91 = alloca i64
  br i1 %r90, label %if_then_21, label %if_else_22
if_then_21:
  %r92 = load ptr, ptr %r87
  %r93 = load ptr, ptr %r87
  %r94 = getelementptr i8, ptr %r93, i64 12
  %r95 = load i32, ptr %r94
  %r96 = zext i32 %r95 to i64
  %r97 = call ptr @bs_str_slice(ptr %r92, i64 6, i64 %r96)
  %r98 = call ptr @bs_str_trim(ptr %r97)
  store ptr %r98, ptr %r87
  store i64 0, ptr %r91
  br label %if_end_23
if_else_22:
  store i64 0, ptr %r91
  br label %if_end_23
if_end_23:
  %r99 = load i64, ptr %r91
  %r100 = call ptr @bs_list_alloc(i64 0)
  %r101 = alloca ptr
  store ptr %r100, ptr %r101
  %r102 = alloca i64
  store i64 1, ptr %r102
  br label %while_cond_24
while_cond_24:
  %r103 = load i64, ptr %r102
  %r104 = load ptr, ptr %r73
  %r105 = getelementptr i8, ptr %r104, i64 12
  %r106 = load i32, ptr %r105
  %r107 = zext i32 %r106 to i64
  %r108 = icmp slt i64 %r103, %r107
  br i1 %r108, label %while_body_25, label %while_end_26
while_body_25:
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
  br label %while_cond_24
while_end_26:
  %r121 = load ptr, ptr %r101
  %r122 = call ptr @bs_list_join(ptr %r121, ptr @.str_4)
  %r123 = call ptr @bs_str_trim(ptr %r122)
  %r124 = alloca ptr
  store ptr %r123, ptr %r124
  %r125 = alloca i1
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
  %r133 = alloca ptr
  br i1 %r132, label %if_then_29, label %if_else_30
if_then_29:
  %r134 = load ptr, ptr %r87
  %r135 = load ptr, ptr %r87
  %r136 = getelementptr i8, ptr %r135, i64 12
  %r137 = load i32, ptr %r136
  %r138 = zext i32 %r137 to i64
  %r139 = sub i64 %r138, 1
  %r140 = call ptr @bs_str_slice(ptr %r134, i64 1, i64 %r139)
  store ptr %r140, ptr %r133
  br label %if_end_31
if_else_30:
  %r141 = load ptr, ptr %r87
  store ptr %r141, ptr %r133
  br label %if_end_31
if_end_31:
  %r142 = load ptr, ptr %r133
  %r143 = alloca ptr
  store ptr %r142, ptr %r143
  call void @bs_inc_rc(ptr %r142)
  %r144 = load ptr, ptr %r12
  %r145 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r146 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r146)
  %r147 = getelementptr i8, ptr %r145, i64 16
  store ptr %r146, ptr %r147
  %r148 = load ptr, ptr %r45
  call void @bs_inc_rc(ptr %r148)
  %r149 = getelementptr i8, ptr %r145, i64 24
  store ptr %r148, ptr %r149
  %r150 = load ptr, ptr %r143
  call void @bs_inc_rc(ptr %r150)
  %r151 = getelementptr i8, ptr %r145, i64 32
  store ptr %r150, ptr %r151
  %r152 = load ptr, ptr %r124
  call void @bs_inc_rc(ptr %r152)
  %r153 = getelementptr i8, ptr %r145, i64 40
  store ptr %r152, ptr %r153
  call void @bs_inc_rc(ptr %r145)
  %r154 = ptrtoint ptr %r145 to i64
  %r155 = call ptr @bs_list_push(ptr %r144, i64 %r154)
  store ptr %r155, ptr %r12
  %r156 = load ptr, ptr %r143
  call void @bs_dec_rc(ptr %r156)
  %r157 = load ptr, ptr %r124
  call void @bs_dec_rc(ptr %r157)
  %r158 = load ptr, ptr %r101
  call void @bs_dec_rc(ptr %r158)
  %r159 = load ptr, ptr %r87
  call void @bs_dec_rc(ptr %r159)
  store i64 0, ptr %r79
  br label %if_end_20
if_else_19:
  store i64 0, ptr %r79
  br label %if_end_20
if_end_20:
  %r160 = load i64, ptr %r79
  %r161 = load ptr, ptr %r73
  call void @bs_dec_rc(ptr %r161)
  store i64 %r160, ptr %r70
  br label %if_end_17
if_else_16:
  store i64 0, ptr %r70
  br label %if_end_17
if_end_17:
  %r162 = load i64, ptr %r70
  %r163 = load i64, ptr %r13
  %r164 = add i64 %r163, 1
  store i64 %r164, ptr %r13
  %r165 = load ptr, ptr %r59
  call void @bs_dec_rc(ptr %r165)
  br label %while_cond_9
while_end_11:
  br label %while_cond_1
if_else_7:
  store i64 0, ptr %r34
  br label %if_end_8
if_end_8:
  %r166 = load i64, ptr %r34
  %r167 = load i64, ptr %r13
  %r168 = add i64 %r167, 1
  store i64 %r168, ptr %r13
  %r169 = load ptr, ptr %r25
  call void @bs_dec_rc(ptr %r169)
  br label %while_cond_1
while_end_3:
  %r170 = load ptr, ptr %r12
  %r171 = load ptr, ptr %r12
  %r172 = icmp ne ptr %r171, %r170
  br i1 %r172, label %drop_32, label %skip_drop_33
drop_32:
  call void @bs_dec_rc(ptr %r171)
  br label %skip_drop_33
skip_drop_33:
  %r173 = load ptr, ptr %r5
  %r174 = icmp ne ptr %r173, %r170
  br i1 %r174, label %drop_34, label %skip_drop_35
drop_34:
  call void @bs_dec_rc(ptr %r173)
  br label %skip_drop_35
skip_drop_35:
  call void @bs_inc_rc(ptr %r170)
  ret ptr %r170
}

define ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr %arg_cases, ptr %arg_filter_sym, i1 %arg_as_json) {
entry:
  %r1 = alloca ptr
  store ptr %arg_cases, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_filter_sym, ptr %r2
  %r3 = alloca i1
  store i1 %arg_as_json, ptr %r3
  %r4 = call ptr @bs_list_alloc(i64 0)
  %r5 = alloca ptr
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_8)
  %r7 = ptrtoint ptr @.str_8 to i64
  %r8 = call ptr @bs_list_push(ptr %r6, i64 %r7)
  store ptr %r8, ptr %r5
  %r9 = call ptr @bs_map_new()
  %r10 = alloca ptr
  store ptr %r9, ptr %r10
  %r11 = call ptr @bs_list_alloc(i64 0)
  %r12 = alloca ptr
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 12
  %r15 = load i32, ptr %r14
  %r16 = zext i32 %r15 to i64
  %r17 = getelementptr inbounds i8, ptr %r13, i64 24
  %r18 = load ptr, ptr %r17
  %r19 = alloca i64
  store i64 0, ptr %r19
  %r20 = alloca ptr
  br label %for_cond_1
for_cond_1:
  %r21 = load i64, ptr %r19
  %r22 = icmp slt i64 %r21, %r16
  br i1 %r22, label %for_body_2, label %for_end_4
for_body_2:
  %r23 = getelementptr inbounds i64, ptr %r18, i64 %r21
  %r24 = load i64, ptr %r23
  %r25 = inttoptr i64 %r24 to ptr
  store ptr %r25, ptr %r20
  %r26 = alloca i1
  %r27 = alloca i1
  %r28 = load ptr, ptr %r2
  %r29 = call i8 @bs_str_eq(ptr %r28, ptr @.str_9)
  %r30 = icmp eq i8 %r29, 0
  store i1 %r30, ptr %r27
  br i1 %r30, label %sc_rhs_5, label %sc_end_6
sc_rhs_5:
  %r31 = load ptr, ptr %r20
  %r32 = getelementptr i8, ptr %r31, i64 24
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
  %r50 = alloca i64
  br i1 %r49, label %if_then_9, label %if_else_10
if_then_9:
  br label %for_step_3
if_else_10:
  store i64 0, ptr %r50
  br label %if_end_11
if_end_11:
  %r51 = load i64, ptr %r50
  %r52 = load ptr, ptr %r12
  %r53 = load ptr, ptr %r20
  call void @bs_inc_rc(ptr %r53)
  %r54 = ptrtoint ptr %r53 to i64
  %r55 = call ptr @bs_list_push(ptr %r52, i64 %r54)
  store ptr %r55, ptr %r12
  %r56 = load ptr, ptr %r20
  %r57 = getelementptr i8, ptr %r56, i64 16
  %r58 = load ptr, ptr %r57
  %r59 = call ptr @bs_fn_core_editor_bs_mod_path_from_rel(ptr %r58)
  %r60 = alloca ptr
  store ptr %r59, ptr %r60
  %r61 = load ptr, ptr %r60
  %r62 = call ptr @bs_str_concat(ptr %r61, ptr @.str_11)
  %r63 = load ptr, ptr %r20
  %r64 = getelementptr inbounds i8, ptr %r63, i64 24
  %r65 = load ptr, ptr %r64
  %r66 = call ptr @bs_str_concat(ptr %r62, ptr %r65)
  %r67 = alloca ptr
  store ptr %r66, ptr %r67
  %r68 = load ptr, ptr %r10
  %r69 = load ptr, ptr %r67
  %r70 = call i8 @bs_map_has(ptr %r68, ptr %r69)
  %r71 = icmp ne i8 %r70, 0
  %r72 = xor i1 %r71, true
  %r73 = alloca i64
  br i1 %r72, label %if_then_12, label %if_else_13
if_then_12:
  %r74 = load ptr, ptr %r10
  %r75 = load ptr, ptr %r67
  call void @bs_inc_rc(ptr @.str_12)
  %r76 = ptrtoint ptr @.str_12 to i64
  %r77 = call ptr @bs_map_set(ptr %r74, ptr %r75, i64 %r76)
  store ptr %r77, ptr %r10
  %r78 = load ptr, ptr %r5
  %r79 = load ptr, ptr %r67
  %r80 = call ptr @bs_str_concat(ptr @.str_13, ptr %r79)
  call void @bs_inc_rc(ptr %r80)
  %r81 = ptrtoint ptr %r80 to i64
  %r82 = call ptr @bs_list_push(ptr %r78, i64 %r81)
  store ptr %r82, ptr %r5
  store i64 0, ptr %r73
  br label %if_end_14
if_else_13:
  store i64 0, ptr %r73
  br label %if_end_14
if_end_14:
  %r83 = load i64, ptr %r73
  %r84 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r84)
  br label %for_step_3
for_step_3:
  %r85 = add i64 %r21, 1
  store i64 %r85, ptr %r19
  br label %for_cond_1
for_end_4:
  %r86 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_9)
  %r87 = ptrtoint ptr @.str_9 to i64
  %r88 = call ptr @bs_list_push(ptr %r86, i64 %r87)
  store ptr %r88, ptr %r5
  %r89 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_14)
  %r90 = ptrtoint ptr @.str_14 to i64
  %r91 = call ptr @bs_list_push(ptr %r89, i64 %r90)
  store ptr %r91, ptr %r5
  %r92 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_15)
  %r93 = ptrtoint ptr @.str_15 to i64
  %r94 = call ptr @bs_list_push(ptr %r92, i64 %r93)
  store ptr %r94, ptr %r5
  %r95 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_16)
  %r96 = ptrtoint ptr @.str_16 to i64
  %r97 = call ptr @bs_list_push(ptr %r95, i64 %r96)
  store ptr %r97, ptr %r5
  %r98 = alloca i64
  store i64 0, ptr %r98
  %r99 = load ptr, ptr %r12
  %r100 = getelementptr inbounds i8, ptr %r99, i64 12
  %r101 = load i32, ptr %r100
  %r102 = zext i32 %r101 to i64
  %r103 = getelementptr inbounds i8, ptr %r99, i64 24
  %r104 = load ptr, ptr %r103
  %r105 = alloca i64
  store i64 0, ptr %r105
  %r106 = alloca ptr
  br label %for_cond_15
for_cond_15:
  %r107 = load i64, ptr %r105
  %r108 = icmp slt i64 %r107, %r102
  br i1 %r108, label %for_body_16, label %for_end_18
for_body_16:
  %r109 = getelementptr inbounds i64, ptr %r104, i64 %r107
  %r110 = load i64, ptr %r109
  %r111 = inttoptr i64 %r110 to ptr
  store ptr %r111, ptr %r106
  %r112 = load ptr, ptr %r106
  %r113 = getelementptr i8, ptr %r112, i64 24
  %r114 = load ptr, ptr %r113
  %r115 = alloca ptr
  store ptr %r114, ptr %r115
  call void @bs_inc_rc(ptr %r114)
  %r116 = load ptr, ptr %r106
  %r117 = getelementptr i8, ptr %r116, i64 32
  %r118 = load ptr, ptr %r117
  %r119 = alloca ptr
  store ptr %r118, ptr %r119
  call void @bs_inc_rc(ptr %r118)
  %r120 = load ptr, ptr %r106
  %r121 = getelementptr i8, ptr %r120, i64 40
  %r122 = load ptr, ptr %r121
  %r123 = alloca ptr
  store ptr %r122, ptr %r123
  call void @bs_inc_rc(ptr %r122)
  %r124 = load ptr, ptr %r106
  %r125 = getelementptr inbounds i8, ptr %r124, i64 16
  %r126 = load ptr, ptr %r125
  %r127 = call ptr @bs_str_concat(ptr %r126, ptr @.str_10)
  %r128 = load ptr, ptr %r115
  %r129 = call ptr @bs_str_concat(ptr %r127, ptr %r128)
  %r130 = alloca ptr
  store ptr %r129, ptr %r130
  %r131 = load ptr, ptr %r5
  %r132 = load i64, ptr %r98
  %r133 = call ptr @bs_int_to_str(i64 %r132)
  %r134 = call ptr @bs_str_concat(ptr @.str_17, ptr %r133)
  %r135 = call ptr @bs_str_concat(ptr %r134, ptr @.str_18)
  %r136 = load ptr, ptr %r115
  %r137 = call ptr @bs_str_concat(ptr %r135, ptr %r136)
  %r138 = call ptr @bs_str_concat(ptr %r137, ptr @.str_6)
  %r139 = load ptr, ptr %r119
  %r140 = call ptr @bs_str_concat(ptr %r138, ptr %r139)
  %r141 = call ptr @bs_str_concat(ptr %r140, ptr @.str_7)
  call void @bs_inc_rc(ptr %r141)
  %r142 = ptrtoint ptr %r141 to i64
  %r143 = call ptr @bs_list_push(ptr %r131, i64 %r142)
  store ptr %r143, ptr %r5
  %r144 = load ptr, ptr %r5
  %r145 = load i64, ptr %r98
  %r146 = call ptr @bs_int_to_str(i64 %r145)
  %r147 = call ptr @bs_str_concat(ptr @.str_19, ptr %r146)
  %r148 = call ptr @bs_str_concat(ptr %r147, ptr @.str_18)
  %r149 = load ptr, ptr %r123
  %r150 = call ptr @bs_str_concat(ptr %r148, ptr %r149)
  call void @bs_inc_rc(ptr %r150)
  %r151 = ptrtoint ptr %r150 to i64
  %r152 = call ptr @bs_list_push(ptr %r144, i64 %r151)
  store ptr %r152, ptr %r5
  %r153 = load ptr, ptr %r5
  %r154 = load i64, ptr %r98
  %r155 = call ptr @bs_int_to_str(i64 %r154)
  %r156 = call ptr @bs_str_concat(ptr @.str_20, ptr %r155)
  %r157 = call ptr @bs_str_concat(ptr %r156, ptr @.str_21)
  %r158 = load i64, ptr %r98
  %r159 = call ptr @bs_int_to_str(i64 %r158)
  %r160 = call ptr @bs_str_concat(ptr %r157, ptr %r159)
  %r161 = call ptr @bs_str_concat(ptr %r160, ptr @.str_22)
  call void @bs_inc_rc(ptr %r161)
  %r162 = ptrtoint ptr %r161 to i64
  %r163 = call ptr @bs_list_push(ptr %r153, i64 %r162)
  store ptr %r163, ptr %r5
  %r164 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_23)
  %r165 = ptrtoint ptr @.str_23 to i64
  %r166 = call ptr @bs_list_push(ptr %r164, i64 %r165)
  store ptr %r166, ptr %r5
  %r167 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_24)
  %r168 = ptrtoint ptr @.str_24 to i64
  %r169 = call ptr @bs_list_push(ptr %r167, i64 %r168)
  store ptr %r169, ptr %r5
  %r170 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_25)
  %r171 = ptrtoint ptr @.str_25 to i64
  %r172 = call ptr @bs_list_push(ptr %r170, i64 %r171)
  store ptr %r172, ptr %r5
  %r173 = load i1, ptr %r3
  %r174 = xor i1 %r173, true
  %r175 = alloca i64
  br i1 %r174, label %if_then_19, label %if_else_20
if_then_19:
  %r176 = load ptr, ptr %r5
  %r177 = load ptr, ptr %r130
  %r178 = call ptr @bs_str_concat(ptr @.str_26, ptr %r177)
  %r179 = call ptr @bs_str_concat(ptr %r178, ptr @.str_27)
  %r180 = load i64, ptr %r98
  %r181 = call ptr @bs_int_to_str(i64 %r180)
  %r182 = call ptr @bs_str_concat(ptr %r179, ptr %r181)
  %r183 = call ptr @bs_str_concat(ptr %r182, ptr @.str_28)
  %r184 = load i64, ptr %r98
  %r185 = call ptr @bs_int_to_str(i64 %r184)
  %r186 = call ptr @bs_str_concat(ptr %r183, ptr %r185)
  %r187 = call ptr @bs_str_concat(ptr %r186, ptr @.str_29)
  call void @bs_inc_rc(ptr %r187)
  %r188 = ptrtoint ptr %r187 to i64
  %r189 = call ptr @bs_list_push(ptr %r176, i64 %r188)
  store ptr %r189, ptr %r5
  store i64 0, ptr %r175
  br label %if_end_21
if_else_20:
  store i64 0, ptr %r175
  br label %if_end_21
if_end_21:
  %r190 = load i64, ptr %r175
  %r191 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_30)
  %r192 = ptrtoint ptr @.str_30 to i64
  %r193 = call ptr @bs_list_push(ptr %r191, i64 %r192)
  store ptr %r193, ptr %r5
  %r194 = load i64, ptr %r98
  %r195 = add i64 %r194, 1
  store i64 %r195, ptr %r98
  %r196 = load ptr, ptr %r123
  call void @bs_dec_rc(ptr %r196)
  %r197 = load ptr, ptr %r119
  call void @bs_dec_rc(ptr %r197)
  %r198 = load ptr, ptr %r115
  call void @bs_dec_rc(ptr %r198)
  br label %for_step_17
for_step_17:
  %r199 = add i64 %r107, 1
  store i64 %r199, ptr %r105
  br label %for_cond_15
for_end_18:
  %r200 = load i1, ptr %r3
  %r201 = alloca i64
  br i1 %r200, label %if_then_22, label %if_else_23
if_then_22:
  %r202 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_31)
  %r203 = ptrtoint ptr @.str_31 to i64
  %r204 = call ptr @bs_list_push(ptr %r202, i64 %r203)
  store ptr %r204, ptr %r5
  %r205 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_32)
  %r206 = ptrtoint ptr @.str_32 to i64
  %r207 = call ptr @bs_list_push(ptr %r205, i64 %r206)
  store ptr %r207, ptr %r5
  store i64 0, ptr %r201
  br label %if_end_24
if_else_23:
  %r208 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_33)
  %r209 = ptrtoint ptr @.str_33 to i64
  %r210 = call ptr @bs_list_push(ptr %r208, i64 %r209)
  store ptr %r210, ptr %r5
  store i64 0, ptr %r201
  br label %if_end_24
if_end_24:
  %r211 = load i64, ptr %r201
  %r212 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_34)
  %r213 = ptrtoint ptr @.str_34 to i64
  %r214 = call ptr @bs_list_push(ptr %r212, i64 %r213)
  store ptr %r214, ptr %r5
  %r215 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_35)
  %r216 = ptrtoint ptr @.str_35 to i64
  %r217 = call ptr @bs_list_push(ptr %r215, i64 %r216)
  store ptr %r217, ptr %r5
  %r218 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr @.str_3)
  %r219 = ptrtoint ptr @.str_3 to i64
  %r220 = call ptr @bs_list_push(ptr %r218, i64 %r219)
  store ptr %r220, ptr %r5
  %r221 = load ptr, ptr %r5
  %r222 = call ptr @bs_list_join(ptr %r221, ptr @.str_36)
  %r223 = call ptr @bs_str_concat(ptr %r222, ptr @.str_36)
  %r224 = load ptr, ptr %r12
  %r225 = icmp ne ptr %r224, %r223
  br i1 %r225, label %drop_25, label %skip_drop_26
drop_25:
  call void @bs_dec_rc(ptr %r224)
  br label %skip_drop_26
skip_drop_26:
  %r226 = load ptr, ptr %r10
  %r227 = icmp ne ptr %r226, %r223
  br i1 %r227, label %drop_27, label %skip_drop_28
drop_27:
  call void @bs_dec_rc(ptr %r226)
  br label %skip_drop_28
skip_drop_28:
  %r228 = load ptr, ptr %r5
  %r229 = icmp ne ptr %r228, %r223
  br i1 %r229, label %drop_29, label %skip_drop_30
drop_29:
  call void @bs_dec_rc(ptr %r228)
  br label %skip_drop_30
skip_drop_30:
  ret ptr %r223
}

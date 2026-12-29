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
declare ptr @bs_fn_core_test_gen_bs_extract_examples(ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr, ptr, i1)
declare ptr @bs_fn_core_tokens_bs_keyword_kind(ptr)

@.str_1 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"boundary\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"allow\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"}\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"{\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c",\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"use\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"pub\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"fn\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"pub \00" }, align 8
@.str_12 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"fn \00" }, align 8
@.str_13 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c", \00" }, align 8
@.str_14 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c":\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c": \00" }, align 8
@.str_16 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"->\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c" -> \00" }, align 8
@.str_18 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"todo\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"(\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"type\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"enum\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c" \00" }, align 8

define ptr @bs_fn_core_parser_bs_parse_module_summary(ptr %arg_rel_path, ptr %arg_src) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  %r10 = alloca i64
  %r11 = alloca i1
  %r13 = alloca ptr
  %r15 = alloca ptr
  %r17 = alloca ptr
  %r18 = alloca i64
  %r29 = alloca ptr
  %r30 = alloca i1
  %r31 = alloca i1
  %r55 = alloca i64
  %r58 = alloca i1
  %r81 = alloca ptr
  %r82 = alloca i1
  %r83 = alloca i1
  %r101 = alloca i64
  %r120 = alloca i64
  %r124 = alloca ptr
  %r125 = alloca i1
  %r126 = alloca i1
  %r174 = alloca i1
  %r180 = alloca i64
  %r186 = alloca i64
  %r196 = alloca ptr
  %r197 = alloca i1
  %r208 = alloca i64
  %r219 = alloca ptr
  %r221 = alloca ptr
  %r223 = alloca i64
  %r233 = alloca i1
  %r234 = alloca i1
  %r271 = alloca ptr
  %r275 = alloca i64
  %r282 = alloca i64
  %r289 = alloca i64
  %r296 = alloca i64
  %r308 = alloca i64
  %r309 = alloca i1
  %r311 = alloca ptr
  %r324 = alloca ptr
  %r328 = alloca i64
  %r335 = alloca i64
  %r340 = alloca i64
  %r345 = alloca i1
  %r346 = alloca i1
  %r368 = alloca i64
  %r390 = alloca i1
  %r396 = alloca i1
  %r408 = alloca i64
  %r412 = alloca ptr
  %r423 = alloca ptr
  %r425 = alloca ptr
  %r427 = alloca i64
  %r441 = alloca i64
  %r454 = alloca ptr
  %r458 = alloca i64
  %r465 = alloca i64
  %r470 = alloca i64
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
  store i64 0, ptr %r18
  br label %w_c_1
w_c_1:
  %r19 = load i64, ptr %r18
  %r20 = load i64, ptr %r10
  %r21 = icmp slt i64 %r19, %r20
  br i1 %r21, label %w_b_2, label %w_e_3
w_b_2:
  %r22 = load ptr, ptr %r5
  %r23 = load i64, ptr %r18
  %r24 = getelementptr inbounds i8, ptr %r22, i64 24
  %r25 = load ptr, ptr %r24
  %r26 = getelementptr inbounds i64, ptr %r25, i64 %r23
  %r27 = load i64, ptr %r26
  %r28 = inttoptr i64 %r27 to ptr
  store ptr %r28, ptr %r29
  call void @bs_inc_rc(ptr %r28)
  %r32 = load ptr, ptr %r29
  %r33 = getelementptr inbounds i8, ptr %r32, i64 24
  %r34 = load ptr, ptr %r33
  %r35 = call i8 @bs_str_eq(ptr %r34, ptr @.str_1)
  %r36 = icmp ne i8 %r35, 0
  store i1 %r36, ptr %r31
  br i1 %r36, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r37 = load i64, ptr %r18
  %r38 = add i64 %r37, 1
  %r39 = load i64, ptr %r10
  %r40 = icmp slt i64 %r38, %r39
  store i1 %r40, ptr %r31
  br label %sc_end_5
sc_end_5:
  %r41 = load i1, ptr %r31
  store i1 %r41, ptr %r30
  br i1 %r41, label %sc_rhs_6, label %sc_end_7
sc_rhs_6:
  %r42 = load ptr, ptr %r5
  %r43 = load i64, ptr %r18
  %r44 = add i64 %r43, 1
  %r45 = getelementptr inbounds i8, ptr %r42, i64 24
  %r46 = load ptr, ptr %r45
  %r47 = getelementptr inbounds i64, ptr %r46, i64 %r44
  %r48 = load i64, ptr %r47
  %r49 = inttoptr i64 %r48 to ptr
  %r50 = getelementptr inbounds i8, ptr %r49, i64 24
  %r51 = load ptr, ptr %r50
  %r52 = call i8 @bs_str_eq(ptr %r51, ptr @.str_2)
  %r53 = icmp ne i8 %r52, 0
  store i1 %r53, ptr %r30
  br label %sc_end_7
sc_end_7:
  %r54 = load i1, ptr %r30
  store i64 0, ptr %r55
  br i1 %r54, label %if_t_8, label %if_e_9
if_t_8:
  store i1 false, ptr %r11
  %r56 = load i64, ptr %r18
  %r57 = add i64 %r56, 2
  store i64 %r57, ptr %r18
  br label %w_c_11
w_c_11:
  %r59 = load i64, ptr %r18
  %r60 = load i64, ptr %r10
  %r61 = icmp slt i64 %r59, %r60
  store i1 %r61, ptr %r58
  br i1 %r61, label %sc_rhs_14, label %sc_end_15
sc_rhs_14:
  %r62 = load ptr, ptr %r5
  %r63 = load i64, ptr %r18
  %r64 = getelementptr inbounds i8, ptr %r62, i64 24
  %r65 = load ptr, ptr %r64
  %r66 = getelementptr inbounds i64, ptr %r65, i64 %r63
  %r67 = load i64, ptr %r66
  %r68 = inttoptr i64 %r67 to ptr
  %r69 = getelementptr inbounds i8, ptr %r68, i64 24
  %r70 = load ptr, ptr %r69
  %r71 = call i8 @bs_str_eq(ptr %r70, ptr @.str_3)
  %r72 = icmp eq i8 %r71, 0
  store i1 %r72, ptr %r58
  br label %sc_end_15
sc_end_15:
  %r73 = load i1, ptr %r58
  br i1 %r73, label %w_b_12, label %w_e_13
w_b_12:
  %r74 = load ptr, ptr %r5
  %r75 = load i64, ptr %r18
  %r76 = getelementptr inbounds i8, ptr %r74, i64 24
  %r77 = load ptr, ptr %r76
  %r78 = getelementptr inbounds i64, ptr %r77, i64 %r75
  %r79 = load i64, ptr %r78
  %r80 = inttoptr i64 %r79 to ptr
  store ptr %r80, ptr %r81
  call void @bs_inc_rc(ptr %r80)
  %r84 = load ptr, ptr %r81
  %r85 = getelementptr inbounds i8, ptr %r84, i64 24
  %r86 = load ptr, ptr %r85
  %r87 = call i8 @bs_str_eq(ptr %r86, ptr @.str_4)
  %r88 = icmp eq i8 %r87, 0
  store i1 %r88, ptr %r83
  br i1 %r88, label %sc_rhs_16, label %sc_end_17
sc_rhs_16:
  %r89 = load ptr, ptr %r81
  %r90 = getelementptr inbounds i8, ptr %r89, i64 24
  %r91 = load ptr, ptr %r90
  %r92 = call i8 @bs_str_eq(ptr %r91, ptr @.str_5)
  %r93 = icmp eq i8 %r92, 0
  store i1 %r93, ptr %r83
  br label %sc_end_17
sc_end_17:
  %r94 = load i1, ptr %r83
  store i1 %r94, ptr %r82
  br i1 %r94, label %sc_rhs_18, label %sc_end_19
sc_rhs_18:
  %r95 = load ptr, ptr %r81
  %r96 = getelementptr inbounds i8, ptr %r95, i64 24
  %r97 = load ptr, ptr %r96
  %r98 = call i8 @bs_str_eq(ptr %r97, ptr @.str_6)
  %r99 = icmp eq i8 %r98, 0
  store i1 %r99, ptr %r82
  br label %sc_end_19
sc_end_19:
  %r100 = load i1, ptr %r82
  store i64 0, ptr %r101
  br i1 %r100, label %if_t_20, label %if_e_21
if_t_20:
  %r102 = load ptr, ptr %r13
  %r103 = load ptr, ptr %r81
  %r104 = getelementptr inbounds i8, ptr %r103, i64 24
  %r105 = load ptr, ptr %r104
  call void @bs_inc_rc(ptr %r105)
  %r106 = ptrtoint ptr %r105 to i64
  %r107 = call ptr @bs_list_push(ptr %r102, i64 %r106)
  store ptr %r107, ptr %r13
  store i64 0, ptr %r101
  br label %if_x_22
if_e_21:
  br label %if_x_22
if_x_22:
  %r108 = load i64, ptr %r101
  %r109 = load i64, ptr %r18
  %r110 = add i64 %r109, 1
  store i64 %r110, ptr %r18
  %r111 = load ptr, ptr %r81
  call void @bs_dec_rc(ptr %r111)
  br label %w_c_11
w_e_13:
  %r112 = load i64, ptr %r18
  %r113 = add i64 %r112, 1
  store i64 %r113, ptr %r18
  br label %w_c_1
if_e_9:
  br label %if_x_10
if_x_10:
  %r114 = load i64, ptr %r55
  %r115 = load ptr, ptr %r29
  %r116 = getelementptr inbounds i8, ptr %r115, i64 24
  %r117 = load ptr, ptr %r116
  %r118 = call i8 @bs_str_eq(ptr %r117, ptr @.str_7)
  %r119 = icmp ne i8 %r118, 0
  store i64 0, ptr %r120
  br i1 %r119, label %if_t_23, label %if_e_24
if_t_23:
  %r121 = load i64, ptr %r18
  %r122 = add i64 %r121, 1
  store i64 %r122, ptr %r18
  %r123 = call ptr @bs_list_alloc(i64 0)
  store ptr %r123, ptr %r124
  br label %w_c_26
w_c_26:
  %r127 = load i64, ptr %r18
  %r128 = load i64, ptr %r10
  %r129 = icmp slt i64 %r127, %r128
  store i1 %r129, ptr %r126
  br i1 %r129, label %sc_rhs_29, label %sc_end_30
sc_rhs_29:
  %r130 = load ptr, ptr %r5
  %r131 = load i64, ptr %r18
  %r132 = getelementptr inbounds i8, ptr %r130, i64 24
  %r133 = load ptr, ptr %r132
  %r134 = getelementptr inbounds i64, ptr %r133, i64 %r131
  %r135 = load i64, ptr %r134
  %r136 = inttoptr i64 %r135 to ptr
  %r137 = getelementptr inbounds i8, ptr %r136, i64 24
  %r138 = load ptr, ptr %r137
  %r139 = call i8 @bs_str_eq(ptr %r138, ptr @.str_6)
  %r140 = icmp eq i8 %r139, 0
  store i1 %r140, ptr %r126
  br label %sc_end_30
sc_end_30:
  %r141 = load i1, ptr %r126
  store i1 %r141, ptr %r125
  br i1 %r141, label %sc_rhs_31, label %sc_end_32
sc_rhs_31:
  %r142 = load ptr, ptr %r5
  %r143 = load i64, ptr %r18
  %r144 = getelementptr inbounds i8, ptr %r142, i64 24
  %r145 = load ptr, ptr %r144
  %r146 = getelementptr inbounds i64, ptr %r145, i64 %r143
  %r147 = load i64, ptr %r146
  %r148 = inttoptr i64 %r147 to ptr
  %r149 = getelementptr inbounds i8, ptr %r148, i64 24
  %r150 = load ptr, ptr %r149
  %r151 = call i8 @bs_str_eq(ptr %r150, ptr @.str_8)
  %r152 = icmp eq i8 %r151, 0
  store i1 %r152, ptr %r125
  br label %sc_end_32
sc_end_32:
  %r153 = load i1, ptr %r125
  br i1 %r153, label %w_b_27, label %w_e_28
w_b_27:
  %r154 = load ptr, ptr %r124
  %r155 = load ptr, ptr %r5
  %r156 = load i64, ptr %r18
  %r157 = getelementptr inbounds i8, ptr %r155, i64 24
  %r158 = load ptr, ptr %r157
  %r159 = getelementptr inbounds i64, ptr %r158, i64 %r156
  %r160 = load i64, ptr %r159
  %r161 = inttoptr i64 %r160 to ptr
  %r162 = getelementptr inbounds i8, ptr %r161, i64 24
  %r163 = load ptr, ptr %r162
  call void @bs_inc_rc(ptr %r163)
  %r164 = ptrtoint ptr %r163 to i64
  %r165 = call ptr @bs_list_push(ptr %r154, i64 %r164)
  store ptr %r165, ptr %r124
  %r166 = load i64, ptr %r18
  %r167 = add i64 %r166, 1
  store i64 %r167, ptr %r18
  br label %w_c_26
w_e_28:
  %r168 = load ptr, ptr %r15
  %r169 = load ptr, ptr %r124
  %r170 = call ptr @bs_list_join(ptr %r169, ptr @.str_8)
  call void @bs_inc_rc(ptr %r170)
  %r171 = ptrtoint ptr %r170 to i64
  %r172 = call ptr @bs_list_push(ptr %r168, i64 %r171)
  store ptr %r172, ptr %r15
  br label %w_c_1
if_e_24:
  br label %if_x_25
if_x_25:
  %r173 = load i64, ptr %r120
  store i1 false, ptr %r174
  %r175 = load ptr, ptr %r29
  %r176 = getelementptr inbounds i8, ptr %r175, i64 24
  %r177 = load ptr, ptr %r176
  %r178 = call i8 @bs_str_eq(ptr %r177, ptr @.str_9)
  %r179 = icmp ne i8 %r178, 0
  store i64 0, ptr %r180
  br i1 %r179, label %if_t_33, label %if_e_34
if_t_33:
  store i1 true, ptr %r174
  %r181 = load i64, ptr %r18
  %r182 = add i64 %r181, 1
  store i64 %r182, ptr %r18
  %r183 = load i64, ptr %r18
  %r184 = load i64, ptr %r10
  %r185 = icmp sge i64 %r183, %r184
  store i64 0, ptr %r186
  br i1 %r185, label %if_t_36, label %if_e_37
if_t_36:
  br label %w_e_3
if_e_37:
  br label %if_x_38
if_x_38:
  %r187 = load i64, ptr %r186
  store i64 %r187, ptr %r180
  br label %if_x_35
if_e_34:
  br label %if_x_35
if_x_35:
  %r188 = load i64, ptr %r180
  %r189 = load ptr, ptr %r5
  %r190 = load i64, ptr %r18
  %r191 = getelementptr inbounds i8, ptr %r189, i64 24
  %r192 = load ptr, ptr %r191
  %r193 = getelementptr inbounds i64, ptr %r192, i64 %r190
  %r194 = load i64, ptr %r193
  %r195 = inttoptr i64 %r194 to ptr
  store ptr %r195, ptr %r196
  call void @bs_inc_rc(ptr %r195)
  %r198 = load ptr, ptr %r196
  %r199 = getelementptr inbounds i8, ptr %r198, i64 24
  %r200 = load ptr, ptr %r199
  %r201 = call i8 @bs_str_eq(ptr %r200, ptr @.str_10)
  %r202 = icmp ne i8 %r201, 0
  store i1 %r202, ptr %r197
  br i1 %r202, label %sc_rhs_39, label %sc_end_40
sc_rhs_39:
  %r203 = load i64, ptr %r18
  %r204 = add i64 %r203, 1
  %r205 = load i64, ptr %r10
  %r206 = icmp slt i64 %r204, %r205
  store i1 %r206, ptr %r197
  br label %sc_end_40
sc_end_40:
  %r207 = load i1, ptr %r197
  store i64 0, ptr %r208
  br i1 %r207, label %if_t_41, label %if_e_42
if_t_41:
  %r209 = load ptr, ptr %r5
  %r210 = load i64, ptr %r18
  %r211 = add i64 %r210, 1
  %r212 = getelementptr inbounds i8, ptr %r209, i64 24
  %r213 = load ptr, ptr %r212
  %r214 = getelementptr inbounds i64, ptr %r213, i64 %r211
  %r215 = load i64, ptr %r214
  %r216 = inttoptr i64 %r215 to ptr
  %r217 = getelementptr inbounds i8, ptr %r216, i64 24
  %r218 = load ptr, ptr %r217
  store ptr %r218, ptr %r219
  call void @bs_inc_rc(ptr %r218)
  %r220 = call ptr @bs_list_alloc(i64 0)
  store ptr %r220, ptr %r221
  %r222 = load i1, ptr %r174
  store i64 0, ptr %r223
  br i1 %r222, label %if_t_44, label %if_e_45
if_t_44:
  %r224 = load ptr, ptr %r221
  call void @bs_inc_rc(ptr @.str_11)
  %r225 = ptrtoint ptr @.str_11 to i64
  %r226 = call ptr @bs_list_push(ptr %r224, i64 %r225)
  store ptr %r226, ptr %r221
  store i64 0, ptr %r223
  br label %if_x_46
if_e_45:
  br label %if_x_46
if_x_46:
  %r227 = load i64, ptr %r223
  %r228 = load ptr, ptr %r221
  call void @bs_inc_rc(ptr @.str_12)
  %r229 = ptrtoint ptr @.str_12 to i64
  %r230 = call ptr @bs_list_push(ptr %r228, i64 %r229)
  store ptr %r230, ptr %r221
  %r231 = load i64, ptr %r18
  %r232 = add i64 %r231, 1
  store i64 %r232, ptr %r18
  br label %w_c_47
w_c_47:
  %r235 = load i64, ptr %r18
  %r236 = load i64, ptr %r10
  %r237 = icmp slt i64 %r235, %r236
  store i1 %r237, ptr %r234
  br i1 %r237, label %sc_rhs_50, label %sc_end_51
sc_rhs_50:
  %r238 = load ptr, ptr %r5
  %r239 = load i64, ptr %r18
  %r240 = getelementptr inbounds i8, ptr %r238, i64 24
  %r241 = load ptr, ptr %r240
  %r242 = getelementptr inbounds i64, ptr %r241, i64 %r239
  %r243 = load i64, ptr %r242
  %r244 = inttoptr i64 %r243 to ptr
  %r245 = getelementptr inbounds i8, ptr %r244, i64 24
  %r246 = load ptr, ptr %r245
  %r247 = call i8 @bs_str_eq(ptr %r246, ptr @.str_4)
  %r248 = icmp eq i8 %r247, 0
  store i1 %r248, ptr %r234
  br label %sc_end_51
sc_end_51:
  %r249 = load i1, ptr %r234
  store i1 %r249, ptr %r233
  br i1 %r249, label %sc_rhs_52, label %sc_end_53
sc_rhs_52:
  %r250 = load ptr, ptr %r5
  %r251 = load i64, ptr %r18
  %r252 = getelementptr inbounds i8, ptr %r250, i64 24
  %r253 = load ptr, ptr %r252
  %r254 = getelementptr inbounds i64, ptr %r253, i64 %r251
  %r255 = load i64, ptr %r254
  %r256 = inttoptr i64 %r255 to ptr
  %r257 = getelementptr inbounds i8, ptr %r256, i64 24
  %r258 = load ptr, ptr %r257
  %r259 = call i8 @bs_str_eq(ptr %r258, ptr @.str_8)
  %r260 = icmp eq i8 %r259, 0
  store i1 %r260, ptr %r233
  br label %sc_end_53
sc_end_53:
  %r261 = load i1, ptr %r233
  br i1 %r261, label %w_b_48, label %w_e_49
w_b_48:
  %r262 = load ptr, ptr %r5
  %r263 = load i64, ptr %r18
  %r264 = getelementptr inbounds i8, ptr %r262, i64 24
  %r265 = load ptr, ptr %r264
  %r266 = getelementptr inbounds i64, ptr %r265, i64 %r263
  %r267 = load i64, ptr %r266
  %r268 = inttoptr i64 %r267 to ptr
  %r269 = getelementptr inbounds i8, ptr %r268, i64 24
  %r270 = load ptr, ptr %r269
  store ptr %r270, ptr %r271
  call void @bs_inc_rc(ptr %r270)
  %r272 = load ptr, ptr %r271
  %r273 = call i8 @bs_str_eq(ptr %r272, ptr @.str_5)
  %r274 = icmp ne i8 %r273, 0
  store i64 0, ptr %r275
  br i1 %r274, label %if_t_54, label %if_e_55
if_t_54:
  %r276 = load ptr, ptr %r221
  call void @bs_inc_rc(ptr @.str_13)
  %r277 = ptrtoint ptr @.str_13 to i64
  %r278 = call ptr @bs_list_push(ptr %r276, i64 %r277)
  store ptr %r278, ptr %r221
  store i64 0, ptr %r275
  br label %if_x_56
if_e_55:
  %r279 = load ptr, ptr %r271
  %r280 = call i8 @bs_str_eq(ptr %r279, ptr @.str_14)
  %r281 = icmp ne i8 %r280, 0
  store i64 0, ptr %r282
  br i1 %r281, label %if_t_57, label %if_e_58
if_t_57:
  %r283 = load ptr, ptr %r221
  call void @bs_inc_rc(ptr @.str_15)
  %r284 = ptrtoint ptr @.str_15 to i64
  %r285 = call ptr @bs_list_push(ptr %r283, i64 %r284)
  store ptr %r285, ptr %r221
  store i64 0, ptr %r282
  br label %if_x_59
if_e_58:
  %r286 = load ptr, ptr %r271
  %r287 = call i8 @bs_str_eq(ptr %r286, ptr @.str_16)
  %r288 = icmp ne i8 %r287, 0
  store i64 0, ptr %r289
  br i1 %r288, label %if_t_60, label %if_e_61
if_t_60:
  %r290 = load ptr, ptr %r221
  call void @bs_inc_rc(ptr @.str_17)
  %r291 = ptrtoint ptr @.str_17 to i64
  %r292 = call ptr @bs_list_push(ptr %r290, i64 %r291)
  store ptr %r292, ptr %r221
  store i64 0, ptr %r289
  br label %if_x_62
if_e_61:
  %r293 = load ptr, ptr %r271
  %r294 = call i8 @bs_str_eq(ptr %r293, ptr @.str_6)
  %r295 = icmp eq i8 %r294, 0
  store i64 0, ptr %r296
  br i1 %r295, label %if_t_63, label %if_e_64
if_t_63:
  %r297 = load ptr, ptr %r221
  %r298 = load ptr, ptr %r271
  call void @bs_inc_rc(ptr %r298)
  %r299 = ptrtoint ptr %r298 to i64
  %r300 = call ptr @bs_list_push(ptr %r297, i64 %r299)
  store ptr %r300, ptr %r221
  store i64 0, ptr %r296
  br label %if_x_65
if_e_64:
  br label %if_x_65
if_x_65:
  %r301 = load i64, ptr %r296
  store i64 %r301, ptr %r289
  br label %if_x_62
if_x_62:
  %r302 = load i64, ptr %r289
  store i64 %r302, ptr %r282
  br label %if_x_59
if_x_59:
  %r303 = load i64, ptr %r282
  store i64 %r303, ptr %r275
  br label %if_x_56
if_x_56:
  %r304 = load i64, ptr %r275
  %r305 = load i64, ptr %r18
  %r306 = add i64 %r305, 1
  store i64 %r306, ptr %r18
  %r307 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r307)
  br label %w_c_47
w_e_49:
  store i64 0, ptr %r308
  store i1 false, ptr %r309
  %r310 = call ptr @bs_list_alloc(i64 0)
  store ptr %r310, ptr %r311
  br label %w_c_66
w_c_66:
  %r312 = load i64, ptr %r18
  %r313 = load i64, ptr %r10
  %r314 = icmp slt i64 %r312, %r313
  br i1 %r314, label %w_b_67, label %w_e_68
w_b_67:
  %r315 = load ptr, ptr %r5
  %r316 = load i64, ptr %r18
  %r317 = getelementptr inbounds i8, ptr %r315, i64 24
  %r318 = load ptr, ptr %r317
  %r319 = getelementptr inbounds i64, ptr %r318, i64 %r316
  %r320 = load i64, ptr %r319
  %r321 = inttoptr i64 %r320 to ptr
  %r322 = getelementptr inbounds i8, ptr %r321, i64 24
  %r323 = load ptr, ptr %r322
  store ptr %r323, ptr %r324
  call void @bs_inc_rc(ptr %r323)
  %r325 = load ptr, ptr %r324
  %r326 = call i8 @bs_str_eq(ptr %r325, ptr @.str_4)
  %r327 = icmp ne i8 %r326, 0
  store i64 0, ptr %r328
  br i1 %r327, label %if_t_69, label %if_e_70
if_t_69:
  %r329 = load i64, ptr %r308
  %r330 = add i64 %r329, 1
  store i64 %r330, ptr %r308
  store i64 0, ptr %r328
  br label %if_x_71
if_e_70:
  br label %if_x_71
if_x_71:
  %r331 = load i64, ptr %r328
  %r332 = load ptr, ptr %r324
  %r333 = call i8 @bs_str_eq(ptr %r332, ptr @.str_3)
  %r334 = icmp ne i8 %r333, 0
  store i64 0, ptr %r335
  br i1 %r334, label %if_t_72, label %if_e_73
if_t_72:
  %r336 = load i64, ptr %r308
  %r337 = sub i64 %r336, 1
  store i64 %r337, ptr %r308
  %r338 = load i64, ptr %r308
  %r339 = icmp sle i64 %r338, 0
  store i64 0, ptr %r340
  br i1 %r339, label %if_t_75, label %if_e_76
if_t_75:
  %r341 = load i64, ptr %r18
  %r342 = add i64 %r341, 1
  store i64 %r342, ptr %r18
  br label %w_e_68
if_e_76:
  br label %if_x_77
if_x_77:
  %r343 = load i64, ptr %r340
  store i64 %r343, ptr %r335
  br label %if_x_74
if_e_73:
  br label %if_x_74
if_x_74:
  %r344 = load i64, ptr %r335
  %r347 = load ptr, ptr %r324
  %r348 = call i8 @bs_str_eq(ptr %r347, ptr @.str_18)
  %r349 = icmp ne i8 %r348, 0
  store i1 %r349, ptr %r346
  br i1 %r349, label %sc_rhs_78, label %sc_end_79
sc_rhs_78:
  %r350 = load i64, ptr %r18
  %r351 = add i64 %r350, 1
  %r352 = load i64, ptr %r10
  %r353 = icmp slt i64 %r351, %r352
  store i1 %r353, ptr %r346
  br label %sc_end_79
sc_end_79:
  %r354 = load i1, ptr %r346
  store i1 %r354, ptr %r345
  br i1 %r354, label %sc_rhs_80, label %sc_end_81
sc_rhs_80:
  %r355 = load ptr, ptr %r5
  %r356 = load i64, ptr %r18
  %r357 = add i64 %r356, 1
  %r358 = getelementptr inbounds i8, ptr %r355, i64 24
  %r359 = load ptr, ptr %r358
  %r360 = getelementptr inbounds i64, ptr %r359, i64 %r357
  %r361 = load i64, ptr %r360
  %r362 = inttoptr i64 %r361 to ptr
  %r363 = getelementptr inbounds i8, ptr %r362, i64 24
  %r364 = load ptr, ptr %r363
  %r365 = call i8 @bs_str_eq(ptr %r364, ptr @.str_19)
  %r366 = icmp ne i8 %r365, 0
  store i1 %r366, ptr %r345
  br label %sc_end_81
sc_end_81:
  %r367 = load i1, ptr %r345
  store i64 0, ptr %r368
  br i1 %r367, label %if_t_82, label %if_e_83
if_t_82:
  store i1 true, ptr %r309
  store i64 0, ptr %r368
  br label %if_x_84
if_e_83:
  br label %if_x_84
if_x_84:
  %r369 = load i64, ptr %r368
  %r370 = load i64, ptr %r18
  %r371 = add i64 %r370, 1
  store i64 %r371, ptr %r18
  %r372 = load ptr, ptr %r324
  call void @bs_dec_rc(ptr %r372)
  br label %w_c_66
w_e_68:
  %r373 = load ptr, ptr %r17
  %r374 = call ptr @bs_alloc(i32 6, i32 6, i64 48)
  call void @bs_inc_rc(ptr @.str_10)
  %r375 = getelementptr inbounds i8, ptr %r374, i64 16
  store ptr @.str_10, ptr %r375
  %r376 = load i1, ptr %r174
  %r377 = getelementptr inbounds i8, ptr %r374, i64 24
  store i1 %r376, ptr %r377
  %r378 = load ptr, ptr %r219
  call void @bs_inc_rc(ptr %r378)
  %r379 = getelementptr inbounds i8, ptr %r374, i64 32
  store ptr %r378, ptr %r379
  %r380 = load ptr, ptr %r221
  %r381 = call ptr @bs_list_join(ptr %r380, ptr @.str_8)
  call void @bs_inc_rc(ptr %r381)
  %r382 = getelementptr inbounds i8, ptr %r374, i64 40
  store ptr %r381, ptr %r382
  %r383 = load i1, ptr %r309
  %r384 = getelementptr inbounds i8, ptr %r374, i64 48
  store i1 %r383, ptr %r384
  %r385 = load ptr, ptr %r311
  call void @bs_inc_rc(ptr %r385)
  %r386 = getelementptr inbounds i8, ptr %r374, i64 56
  store ptr %r385, ptr %r386
  call void @bs_inc_rc(ptr %r374)
  %r387 = ptrtoint ptr %r374 to i64
  %r388 = call ptr @bs_list_push(ptr %r373, i64 %r387)
  store ptr %r388, ptr %r17
  br label %w_c_1
if_e_42:
  br label %if_x_43
if_x_43:
  %r389 = load i64, ptr %r208
  %r391 = load ptr, ptr %r196
  %r392 = getelementptr inbounds i8, ptr %r391, i64 24
  %r393 = load ptr, ptr %r392
  %r394 = call i8 @bs_str_eq(ptr %r393, ptr @.str_20)
  %r395 = icmp ne i8 %r394, 0
  store i1 %r395, ptr %r390
  br i1 %r395, label %sc_end_86, label %sc_rhs_85
sc_rhs_85:
  %r397 = load ptr, ptr %r196
  %r398 = getelementptr inbounds i8, ptr %r397, i64 24
  %r399 = load ptr, ptr %r398
  %r400 = call i8 @bs_str_eq(ptr %r399, ptr @.str_21)
  %r401 = icmp ne i8 %r400, 0
  store i1 %r401, ptr %r396
  br i1 %r401, label %sc_rhs_87, label %sc_end_88
sc_rhs_87:
  %r402 = load i64, ptr %r18
  %r403 = add i64 %r402, 1
  %r404 = load i64, ptr %r10
  %r405 = icmp slt i64 %r403, %r404
  store i1 %r405, ptr %r396
  br label %sc_end_88
sc_end_88:
  %r406 = load i1, ptr %r396
  store i1 %r406, ptr %r390
  br label %sc_end_86
sc_end_86:
  %r407 = load i1, ptr %r390
  store i64 0, ptr %r408
  br i1 %r407, label %if_t_89, label %if_e_90
if_t_89:
  %r409 = load ptr, ptr %r196
  %r410 = getelementptr inbounds i8, ptr %r409, i64 24
  %r411 = load ptr, ptr %r410
  store ptr %r411, ptr %r412
  call void @bs_inc_rc(ptr %r411)
  %r413 = load ptr, ptr %r5
  %r414 = load i64, ptr %r18
  %r415 = add i64 %r414, 1
  %r416 = getelementptr inbounds i8, ptr %r413, i64 24
  %r417 = load ptr, ptr %r416
  %r418 = getelementptr inbounds i64, ptr %r417, i64 %r415
  %r419 = load i64, ptr %r418
  %r420 = inttoptr i64 %r419 to ptr
  %r421 = getelementptr inbounds i8, ptr %r420, i64 24
  %r422 = load ptr, ptr %r421
  store ptr %r422, ptr %r423
  call void @bs_inc_rc(ptr %r422)
  %r424 = call ptr @bs_list_alloc(i64 0)
  store ptr %r424, ptr %r425
  %r426 = load i1, ptr %r174
  store i64 0, ptr %r427
  br i1 %r426, label %if_t_92, label %if_e_93
if_t_92:
  %r428 = load ptr, ptr %r425
  call void @bs_inc_rc(ptr @.str_11)
  %r429 = ptrtoint ptr @.str_11 to i64
  %r430 = call ptr @bs_list_push(ptr %r428, i64 %r429)
  store ptr %r430, ptr %r425
  store i64 0, ptr %r427
  br label %if_x_94
if_e_93:
  br label %if_x_94
if_x_94:
  %r431 = load i64, ptr %r427
  %r432 = load ptr, ptr %r425
  %r433 = load ptr, ptr %r412
  %r434 = call ptr @bs_str_concat(ptr %r433, ptr @.str_22)
  %r435 = load ptr, ptr %r423
  %r436 = call ptr @bs_str_concat(ptr %r434, ptr %r435)
  call void @bs_inc_rc(ptr %r436)
  %r437 = ptrtoint ptr %r436 to i64
  %r438 = call ptr @bs_list_push(ptr %r432, i64 %r437)
  store ptr %r438, ptr %r425
  %r439 = load i64, ptr %r18
  %r440 = add i64 %r439, 2
  store i64 %r440, ptr %r18
  store i64 0, ptr %r441
  br label %w_c_95
w_c_95:
  %r442 = load i64, ptr %r18
  %r443 = load i64, ptr %r10
  %r444 = icmp slt i64 %r442, %r443
  br i1 %r444, label %w_b_96, label %w_e_97
w_b_96:
  %r445 = load ptr, ptr %r5
  %r446 = load i64, ptr %r18
  %r447 = getelementptr inbounds i8, ptr %r445, i64 24
  %r448 = load ptr, ptr %r447
  %r449 = getelementptr inbounds i64, ptr %r448, i64 %r446
  %r450 = load i64, ptr %r449
  %r451 = inttoptr i64 %r450 to ptr
  %r452 = getelementptr inbounds i8, ptr %r451, i64 24
  %r453 = load ptr, ptr %r452
  store ptr %r453, ptr %r454
  call void @bs_inc_rc(ptr %r453)
  %r455 = load ptr, ptr %r454
  %r456 = call i8 @bs_str_eq(ptr %r455, ptr @.str_4)
  %r457 = icmp ne i8 %r456, 0
  store i64 0, ptr %r458
  br i1 %r457, label %if_t_98, label %if_e_99
if_t_98:
  %r459 = load i64, ptr %r441
  %r460 = add i64 %r459, 1
  store i64 %r460, ptr %r441
  store i64 0, ptr %r458
  br label %if_x_100
if_e_99:
  br label %if_x_100
if_x_100:
  %r461 = load i64, ptr %r458
  %r462 = load ptr, ptr %r454
  %r463 = call i8 @bs_str_eq(ptr %r462, ptr @.str_3)
  %r464 = icmp ne i8 %r463, 0
  store i64 0, ptr %r465
  br i1 %r464, label %if_t_101, label %if_e_102
if_t_101:
  %r466 = load i64, ptr %r441
  %r467 = sub i64 %r466, 1
  store i64 %r467, ptr %r441
  %r468 = load i64, ptr %r441
  %r469 = icmp sle i64 %r468, 0
  store i64 0, ptr %r470
  br i1 %r469, label %if_t_104, label %if_e_105
if_t_104:
  %r471 = load i64, ptr %r18
  %r472 = add i64 %r471, 1
  store i64 %r472, ptr %r18
  br label %w_e_97
if_e_105:
  br label %if_x_106
if_x_106:
  %r473 = load i64, ptr %r470
  store i64 %r473, ptr %r465
  br label %if_x_103
if_e_102:
  br label %if_x_103
if_x_103:
  %r474 = load i64, ptr %r465
  %r475 = load i64, ptr %r18
  %r476 = add i64 %r475, 1
  store i64 %r476, ptr %r18
  %r477 = load ptr, ptr %r454
  call void @bs_dec_rc(ptr %r477)
  br label %w_c_95
w_e_97:
  %r478 = load ptr, ptr %r17
  %r479 = call ptr @bs_alloc(i32 6, i32 6, i64 48)
  %r480 = load ptr, ptr %r412
  call void @bs_inc_rc(ptr %r480)
  %r481 = getelementptr inbounds i8, ptr %r479, i64 16
  store ptr %r480, ptr %r481
  %r482 = load i1, ptr %r174
  %r483 = getelementptr inbounds i8, ptr %r479, i64 24
  store i1 %r482, ptr %r483
  %r484 = load ptr, ptr %r423
  call void @bs_inc_rc(ptr %r484)
  %r485 = getelementptr inbounds i8, ptr %r479, i64 32
  store ptr %r484, ptr %r485
  %r486 = load ptr, ptr %r425
  %r487 = call ptr @bs_list_join(ptr %r486, ptr @.str_8)
  call void @bs_inc_rc(ptr %r487)
  %r488 = getelementptr inbounds i8, ptr %r479, i64 40
  store ptr %r487, ptr %r488
  %r489 = getelementptr inbounds i8, ptr %r479, i64 48
  store i1 false, ptr %r489
  %r490 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r490)
  %r491 = getelementptr inbounds i8, ptr %r479, i64 56
  store ptr %r490, ptr %r491
  call void @bs_inc_rc(ptr %r479)
  %r492 = ptrtoint ptr %r479 to i64
  %r493 = call ptr @bs_list_push(ptr %r478, i64 %r492)
  store ptr %r493, ptr %r17
  br label %w_c_1
if_e_90:
  br label %if_x_91
if_x_91:
  %r494 = load i64, ptr %r408
  %r495 = load i64, ptr %r18
  %r496 = add i64 %r495, 1
  store i64 %r496, ptr %r18
  %r497 = load ptr, ptr %r196
  call void @bs_dec_rc(ptr %r497)
  %r498 = load ptr, ptr %r29
  call void @bs_dec_rc(ptr %r498)
  br label %w_c_1
w_e_3:
  %r499 = call ptr @bs_alloc(i32 6, i32 6, i64 48)
  %r500 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r500)
  %r501 = getelementptr inbounds i8, ptr %r499, i64 16
  store ptr %r500, ptr %r501
  %r502 = load i1, ptr %r11
  %r503 = getelementptr inbounds i8, ptr %r499, i64 24
  store i1 %r502, ptr %r503
  %r504 = load ptr, ptr %r13
  call void @bs_inc_rc(ptr %r504)
  %r505 = getelementptr inbounds i8, ptr %r499, i64 32
  store ptr %r504, ptr %r505
  %r506 = load ptr, ptr %r15
  call void @bs_inc_rc(ptr %r506)
  %r507 = getelementptr inbounds i8, ptr %r499, i64 40
  store ptr %r506, ptr %r507
  %r508 = load ptr, ptr %r17
  call void @bs_inc_rc(ptr %r508)
  %r509 = getelementptr inbounds i8, ptr %r499, i64 48
  store ptr %r508, ptr %r509
  %r510 = load ptr, ptr %r2
  %r511 = call ptr @bs_sha256(ptr %r510)
  call void @bs_inc_rc(ptr %r511)
  %r512 = getelementptr inbounds i8, ptr %r499, i64 56
  store ptr %r511, ptr %r512
  %r513 = load ptr, ptr %r17
  %r514 = icmp ne ptr %r513, %r499
  br i1 %r514, label %arc_d_107, label %arc_s_108
arc_d_107:
  call void @bs_dec_rc(ptr %r513)
  br label %arc_s_108
arc_s_108:
  %r515 = load ptr, ptr %r15
  %r516 = icmp ne ptr %r515, %r499
  br i1 %r516, label %arc_d_109, label %arc_s_110
arc_d_109:
  call void @bs_dec_rc(ptr %r515)
  br label %arc_s_110
arc_s_110:
  %r517 = load ptr, ptr %r13
  %r518 = icmp ne ptr %r517, %r499
  br i1 %r518, label %arc_d_111, label %arc_s_112
arc_d_111:
  call void @bs_dec_rc(ptr %r517)
  br label %arc_s_112
arc_s_112:
  %r519 = load ptr, ptr %r5
  %r520 = icmp ne ptr %r519, %r499
  br i1 %r520, label %arc_d_113, label %arc_s_114
arc_d_113:
  call void @bs_dec_rc(ptr %r519)
  br label %arc_s_114
arc_s_114:
  ret ptr %r499
}

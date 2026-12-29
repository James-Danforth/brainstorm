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
declare ptr @bs_fn_core_parser_bs_parse_module_summary(ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_extract_examples(ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr, ptr, i1)
declare ptr @bs_fn_core_tokens_bs_keyword_kind(ptr)

@.str_1 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"\5C\5C\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\5C\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"app\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"boundaries/main.bs\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"[\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"]\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"name = \00" }, align 8
@.str_9 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\22\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"entry = \00" }, align 8
@.str_11 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"cli = true\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"clock = true\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"net = true\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"[capabilities.fs]\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"read =\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"write =\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"env =\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"http =\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"proc =\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Cli\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Clock\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Net\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"Fs\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Http\00" }, align 8
@.str_25 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Env\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Proc\00" }, align 8

define ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %arg_raw) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r8 = alloca i64
  %r9 = alloca i64
  %r20 = alloca i64
  %r24 = alloca i64
  %r34 = alloca i64
  %r35 = alloca i1
  %r43 = alloca i64
  %r49 = alloca i64
  %r58 = alloca ptr
  store ptr %arg_raw, ptr %r1
  %r2 = call ptr @bs_list_alloc(i64 0)
  store ptr %r2, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds i8, ptr %r4, i64 12
  %r6 = load i32, ptr %r5
  %r7 = zext i32 %r6 to i64
  store i64 %r7, ptr %r8
  store i64 0, ptr %r9
  br label %w_c_1
w_c_1:
  %r10 = load i64, ptr %r9
  %r11 = load i64, ptr %r8
  %r12 = icmp slt i64 %r10, %r11
  br i1 %r12, label %w_b_2, label %w_e_3
w_b_2:
  %r13 = load ptr, ptr %r1
  %r14 = load i64, ptr %r9
  %r15 = add i64 %r14, 16
  %r16 = getelementptr inbounds i8, ptr %r13, i64 %r15
  %r17 = load i8, ptr %r16
  %r18 = zext i8 %r17 to i64
  %r19 = icmp eq i64 %r18, 34
  store i64 0, ptr %r20
  br i1 %r19, label %if_t_4, label %if_e_5
if_t_4:
  %r21 = load i64, ptr %r9
  %r22 = add i64 %r21, 1
  store i64 %r22, ptr %r9
  %r23 = load i64, ptr %r9
  store i64 %r23, ptr %r24
  br label %w_c_7
w_c_7:
  %r25 = load i64, ptr %r9
  %r26 = load i64, ptr %r8
  %r27 = icmp slt i64 %r25, %r26
  br i1 %r27, label %w_b_8, label %w_e_9
w_b_8:
  %r28 = load ptr, ptr %r1
  %r29 = load i64, ptr %r9
  %r30 = add i64 %r29, 16
  %r31 = getelementptr inbounds i8, ptr %r28, i64 %r30
  %r32 = load i8, ptr %r31
  %r33 = zext i8 %r32 to i64
  store i64 %r33, ptr %r34
  %r36 = load i64, ptr %r34
  %r37 = icmp eq i64 %r36, 92
  store i1 %r37, ptr %r35
  br i1 %r37, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r38 = load i64, ptr %r9
  %r39 = add i64 %r38, 1
  %r40 = load i64, ptr %r8
  %r41 = icmp slt i64 %r39, %r40
  store i1 %r41, ptr %r35
  br label %sc_end_11
sc_end_11:
  %r42 = load i1, ptr %r35
  store i64 0, ptr %r43
  br i1 %r42, label %if_t_12, label %if_e_13
if_t_12:
  %r44 = load i64, ptr %r9
  %r45 = add i64 %r44, 2
  store i64 %r45, ptr %r9
  br label %w_c_7
if_e_13:
  br label %if_x_14
if_x_14:
  %r46 = load i64, ptr %r43
  %r47 = load i64, ptr %r34
  %r48 = icmp eq i64 %r47, 34
  store i64 0, ptr %r49
  br i1 %r48, label %if_t_15, label %if_e_16
if_t_15:
  br label %w_e_9
if_e_16:
  br label %if_x_17
if_x_17:
  %r50 = load i64, ptr %r49
  %r51 = load i64, ptr %r9
  %r52 = add i64 %r51, 1
  store i64 %r52, ptr %r9
  br label %w_c_7
w_e_9:
  %r53 = load ptr, ptr %r1
  %r54 = load i64, ptr %r24
  %r55 = load i64, ptr %r9
  %r56 = call ptr @bs_str_slice(ptr %r53, i64 %r54, i64 %r55)
  %r57 = call ptr @bs_str_replace(ptr %r56, ptr @.str_1, ptr @.str_2)
  store ptr %r57, ptr %r58
  %r59 = load ptr, ptr %r3
  %r60 = load ptr, ptr %r58
  call void @bs_inc_rc(ptr %r60)
  %r61 = ptrtoint ptr %r60 to i64
  %r62 = call ptr @bs_list_push(ptr %r59, i64 %r61)
  store ptr %r62, ptr %r3
  %r63 = load ptr, ptr %r58
  call void @bs_dec_rc(ptr %r63)
  store i64 0, ptr %r20
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r64 = load i64, ptr %r20
  %r65 = load i64, ptr %r9
  %r66 = add i64 %r65, 1
  store i64 %r66, ptr %r9
  br label %w_c_1
w_e_3:
  %r67 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r67)
  %r68 = load ptr, ptr %r3
  %r69 = icmp ne ptr %r68, %r67
  br i1 %r69, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r68)
  br label %arc_s_19
arc_s_19:
  ret ptr %r67
}

define ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %arg_toml_text) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca i1
  %r5 = alloca i1
  %r6 = alloca i1
  %r8 = alloca ptr
  %r10 = alloca ptr
  %r12 = alloca ptr
  %r14 = alloca ptr
  %r16 = alloca ptr
  %r17 = alloca ptr
  %r25 = alloca i64
  %r26 = alloca ptr
  %r34 = alloca ptr
  %r35 = alloca i1
  %r43 = alloca i64
  %r49 = alloca i64
  %r57 = alloca i64
  %r65 = alloca i64
  %r69 = alloca i64
  %r73 = alloca i64
  %r74 = alloca i1
  %r82 = alloca i64
  %r85 = alloca i1
  %r93 = alloca i64
  %r99 = alloca i64
  %r105 = alloca i64
  %r111 = alloca i64
  store ptr %arg_toml_text, ptr %r1
  store ptr @.str_3, ptr %r2
  store ptr @.str_4, ptr %r3
  store i1 false, ptr %r4
  store i1 false, ptr %r5
  store i1 false, ptr %r6
  %r7 = call ptr @bs_list_alloc(i64 0)
  store ptr %r7, ptr %r8
  %r9 = call ptr @bs_list_alloc(i64 0)
  store ptr %r9, ptr %r10
  %r11 = call ptr @bs_list_alloc(i64 0)
  store ptr %r11, ptr %r12
  %r13 = call ptr @bs_list_alloc(i64 0)
  store ptr %r13, ptr %r14
  %r15 = call ptr @bs_list_alloc(i64 0)
  store ptr %r15, ptr %r16
  store ptr @.str_5, ptr %r17
  %r18 = load ptr, ptr %r1
  %r19 = call ptr @bs_str_lines(ptr %r18)
  %r20 = getelementptr inbounds i8, ptr %r19, i64 12
  %r21 = load i32, ptr %r20
  %r22 = zext i32 %r21 to i64
  %r23 = getelementptr inbounds i8, ptr %r19, i64 24
  %r24 = load ptr, ptr %r23
  store i64 0, ptr %r25
  br label %f_c_1
f_c_1:
  %r27 = load i64, ptr %r25
  %r28 = icmp slt i64 %r27, %r22
  br i1 %r28, label %f_b_2, label %f_e_4
f_b_2:
  %r29 = getelementptr inbounds i64, ptr %r24, i64 %r27
  %r30 = load i64, ptr %r29
  %r31 = inttoptr i64 %r30 to ptr
  store ptr %r31, ptr %r26
  %r32 = load ptr, ptr %r26
  %r33 = call ptr @bs_str_trim(ptr %r32)
  store ptr %r33, ptr %r34
  %r36 = load ptr, ptr %r34
  %r37 = call i8 @bs_str_starts_with(ptr %r36, ptr @.str_6)
  %r38 = icmp ne i8 %r37, 0
  store i1 %r38, ptr %r35
  br i1 %r38, label %sc_rhs_5, label %sc_end_6
sc_rhs_5:
  %r39 = load ptr, ptr %r34
  %r40 = call i8 @bs_str_ends_with(ptr %r39, ptr @.str_7)
  %r41 = icmp ne i8 %r40, 0
  store i1 %r41, ptr %r35
  br label %sc_end_6
sc_end_6:
  %r42 = load i1, ptr %r35
  store i64 0, ptr %r43
  br i1 %r42, label %if_t_7, label %if_e_8
if_t_7:
  %r44 = load ptr, ptr %r34
  call void @bs_inc_rc(ptr %r44)
  store ptr %r44, ptr %r17
  br label %f_s_3
if_e_8:
  br label %if_x_9
if_x_9:
  %r45 = load i64, ptr %r43
  %r46 = load ptr, ptr %r34
  %r47 = call i8 @bs_str_starts_with(ptr %r46, ptr @.str_8)
  %r48 = icmp ne i8 %r47, 0
  store i64 0, ptr %r49
  br i1 %r48, label %if_t_10, label %if_e_11
if_t_10:
  %r50 = load ptr, ptr %r34
  %r51 = call ptr @bs_str_replace(ptr %r50, ptr @.str_8, ptr @.str_5)
  %r52 = call ptr @bs_str_replace(ptr %r51, ptr @.str_9, ptr @.str_5)
  %r53 = call ptr @bs_str_trim(ptr %r52)
  store ptr %r53, ptr %r2
  store i64 0, ptr %r49
  br label %if_x_12
if_e_11:
  %r54 = load ptr, ptr %r34
  %r55 = call i8 @bs_str_starts_with(ptr %r54, ptr @.str_10)
  %r56 = icmp ne i8 %r55, 0
  store i64 0, ptr %r57
  br i1 %r56, label %if_t_13, label %if_e_14
if_t_13:
  %r58 = load ptr, ptr %r34
  %r59 = call ptr @bs_str_replace(ptr %r58, ptr @.str_10, ptr @.str_5)
  %r60 = call ptr @bs_str_replace(ptr %r59, ptr @.str_9, ptr @.str_5)
  %r61 = call ptr @bs_str_trim(ptr %r60)
  store ptr %r61, ptr %r3
  store i64 0, ptr %r57
  br label %if_x_15
if_e_14:
  %r62 = load ptr, ptr %r34
  %r63 = call i8 @bs_str_eq(ptr %r62, ptr @.str_11)
  %r64 = icmp ne i8 %r63, 0
  store i64 0, ptr %r65
  br i1 %r64, label %if_t_16, label %if_e_17
if_t_16:
  store i1 true, ptr %r4
  store i64 0, ptr %r65
  br label %if_x_18
if_e_17:
  %r66 = load ptr, ptr %r34
  %r67 = call i8 @bs_str_eq(ptr %r66, ptr @.str_12)
  %r68 = icmp ne i8 %r67, 0
  store i64 0, ptr %r69
  br i1 %r68, label %if_t_19, label %if_e_20
if_t_19:
  store i1 true, ptr %r5
  store i64 0, ptr %r69
  br label %if_x_21
if_e_20:
  %r70 = load ptr, ptr %r34
  %r71 = call i8 @bs_str_eq(ptr %r70, ptr @.str_13)
  %r72 = icmp ne i8 %r71, 0
  store i64 0, ptr %r73
  br i1 %r72, label %if_t_22, label %if_e_23
if_t_22:
  store i1 true, ptr %r6
  store i64 0, ptr %r73
  br label %if_x_24
if_e_23:
  %r75 = load ptr, ptr %r17
  %r76 = call i8 @bs_str_eq(ptr %r75, ptr @.str_14)
  %r77 = icmp ne i8 %r76, 0
  store i1 %r77, ptr %r74
  br i1 %r77, label %sc_rhs_25, label %sc_end_26
sc_rhs_25:
  %r78 = load ptr, ptr %r34
  %r79 = call i8 @bs_str_starts_with(ptr %r78, ptr @.str_15)
  %r80 = icmp ne i8 %r79, 0
  store i1 %r80, ptr %r74
  br label %sc_end_26
sc_end_26:
  %r81 = load i1, ptr %r74
  store i64 0, ptr %r82
  br i1 %r81, label %if_t_27, label %if_e_28
if_t_27:
  %r83 = load ptr, ptr %r34
  %r84 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r83)
  store ptr %r84, ptr %r8
  store i64 0, ptr %r82
  br label %if_x_29
if_e_28:
  %r86 = load ptr, ptr %r17
  %r87 = call i8 @bs_str_eq(ptr %r86, ptr @.str_14)
  %r88 = icmp ne i8 %r87, 0
  store i1 %r88, ptr %r85
  br i1 %r88, label %sc_rhs_30, label %sc_end_31
sc_rhs_30:
  %r89 = load ptr, ptr %r34
  %r90 = call i8 @bs_str_starts_with(ptr %r89, ptr @.str_16)
  %r91 = icmp ne i8 %r90, 0
  store i1 %r91, ptr %r85
  br label %sc_end_31
sc_end_31:
  %r92 = load i1, ptr %r85
  store i64 0, ptr %r93
  br i1 %r92, label %if_t_32, label %if_e_33
if_t_32:
  %r94 = load ptr, ptr %r34
  %r95 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r94)
  store ptr %r95, ptr %r10
  store i64 0, ptr %r93
  br label %if_x_34
if_e_33:
  %r96 = load ptr, ptr %r34
  %r97 = call i8 @bs_str_starts_with(ptr %r96, ptr @.str_17)
  %r98 = icmp ne i8 %r97, 0
  store i64 0, ptr %r99
  br i1 %r98, label %if_t_35, label %if_e_36
if_t_35:
  %r100 = load ptr, ptr %r34
  %r101 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r100)
  store ptr %r101, ptr %r12
  store i64 0, ptr %r99
  br label %if_x_37
if_e_36:
  %r102 = load ptr, ptr %r34
  %r103 = call i8 @bs_str_starts_with(ptr %r102, ptr @.str_18)
  %r104 = icmp ne i8 %r103, 0
  store i64 0, ptr %r105
  br i1 %r104, label %if_t_38, label %if_e_39
if_t_38:
  %r106 = load ptr, ptr %r34
  %r107 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r106)
  store ptr %r107, ptr %r14
  store i64 0, ptr %r105
  br label %if_x_40
if_e_39:
  %r108 = load ptr, ptr %r34
  %r109 = call i8 @bs_str_starts_with(ptr %r108, ptr @.str_19)
  %r110 = icmp ne i8 %r109, 0
  store i64 0, ptr %r111
  br i1 %r110, label %if_t_41, label %if_e_42
if_t_41:
  %r112 = load ptr, ptr %r34
  %r113 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r112)
  store ptr %r113, ptr %r16
  store i64 0, ptr %r111
  br label %if_x_43
if_e_42:
  br label %if_x_43
if_x_43:
  %r114 = load i64, ptr %r111
  store i64 %r114, ptr %r105
  br label %if_x_40
if_x_40:
  %r115 = load i64, ptr %r105
  store i64 %r115, ptr %r99
  br label %if_x_37
if_x_37:
  %r116 = load i64, ptr %r99
  store i64 %r116, ptr %r93
  br label %if_x_34
if_x_34:
  %r117 = load i64, ptr %r93
  store i64 %r117, ptr %r82
  br label %if_x_29
if_x_29:
  %r118 = load i64, ptr %r82
  store i64 %r118, ptr %r73
  br label %if_x_24
if_x_24:
  %r119 = load i64, ptr %r73
  store i64 %r119, ptr %r69
  br label %if_x_21
if_x_21:
  %r120 = load i64, ptr %r69
  store i64 %r120, ptr %r65
  br label %if_x_18
if_x_18:
  %r121 = load i64, ptr %r65
  store i64 %r121, ptr %r57
  br label %if_x_15
if_x_15:
  %r122 = load i64, ptr %r57
  store i64 %r122, ptr %r49
  br label %if_x_12
if_x_12:
  %r123 = load i64, ptr %r49
  %r124 = load ptr, ptr %r34
  call void @bs_dec_rc(ptr %r124)
  br label %f_s_3
f_s_3:
  %r125 = add i64 %r27, 1
  store i64 %r125, ptr %r25
  br label %f_c_1
f_e_4:
  %r126 = call ptr @bs_alloc(i32 6, i32 10, i64 80)
  %r127 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r127)
  %r128 = getelementptr inbounds i8, ptr %r126, i64 16
  store ptr %r127, ptr %r128
  %r129 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r129)
  %r130 = getelementptr inbounds i8, ptr %r126, i64 24
  store ptr %r129, ptr %r130
  %r131 = load i1, ptr %r4
  %r132 = getelementptr inbounds i8, ptr %r126, i64 32
  store i1 %r131, ptr %r132
  %r133 = load i1, ptr %r5
  %r134 = getelementptr inbounds i8, ptr %r126, i64 40
  store i1 %r133, ptr %r134
  %r135 = load i1, ptr %r6
  %r136 = getelementptr inbounds i8, ptr %r126, i64 48
  store i1 %r135, ptr %r136
  %r137 = load ptr, ptr %r8
  call void @bs_inc_rc(ptr %r137)
  %r138 = getelementptr inbounds i8, ptr %r126, i64 56
  store ptr %r137, ptr %r138
  %r139 = load ptr, ptr %r10
  call void @bs_inc_rc(ptr %r139)
  %r140 = getelementptr inbounds i8, ptr %r126, i64 64
  store ptr %r139, ptr %r140
  %r141 = load ptr, ptr %r12
  call void @bs_inc_rc(ptr %r141)
  %r142 = getelementptr inbounds i8, ptr %r126, i64 72
  store ptr %r141, ptr %r142
  %r143 = load ptr, ptr %r14
  call void @bs_inc_rc(ptr %r143)
  %r144 = getelementptr inbounds i8, ptr %r126, i64 80
  store ptr %r143, ptr %r144
  %r145 = load ptr, ptr %r16
  call void @bs_inc_rc(ptr %r145)
  %r146 = getelementptr inbounds i8, ptr %r126, i64 88
  store ptr %r145, ptr %r146
  %r147 = load ptr, ptr %r16
  %r148 = icmp ne ptr %r147, %r126
  br i1 %r148, label %arc_d_44, label %arc_s_45
arc_d_44:
  call void @bs_dec_rc(ptr %r147)
  br label %arc_s_45
arc_s_45:
  %r149 = load ptr, ptr %r14
  %r150 = icmp ne ptr %r149, %r126
  br i1 %r150, label %arc_d_46, label %arc_s_47
arc_d_46:
  call void @bs_dec_rc(ptr %r149)
  br label %arc_s_47
arc_s_47:
  %r151 = load ptr, ptr %r12
  %r152 = icmp ne ptr %r151, %r126
  br i1 %r152, label %arc_d_48, label %arc_s_49
arc_d_48:
  call void @bs_dec_rc(ptr %r151)
  br label %arc_s_49
arc_s_49:
  %r153 = load ptr, ptr %r10
  %r154 = icmp ne ptr %r153, %r126
  br i1 %r154, label %arc_d_50, label %arc_s_51
arc_d_50:
  call void @bs_dec_rc(ptr %r153)
  br label %arc_s_51
arc_s_51:
  %r155 = load ptr, ptr %r8
  %r156 = icmp ne ptr %r155, %r126
  br i1 %r156, label %arc_d_52, label %arc_s_53
arc_d_52:
  call void @bs_dec_rc(ptr %r155)
  br label %arc_s_53
arc_s_53:
  ret ptr %r126
}

define i1 @bs_fn_core_manifest_bs_manifest_allows(ptr %arg_m, ptr %arg_cap) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca i64
  %r25 = alloca i1
  store ptr %arg_m, ptr %r1
  store ptr %arg_cap, ptr %r2
  %r3 = load ptr, ptr %r2
  store i64 0, ptr %r4
  %r5 = call i8 @bs_str_eq(ptr %r3, ptr @.str_20)
  %r6 = icmp ne i8 %r5, 0
  br i1 %r6, label %m_arm_2, label %m_next_3
m_arm_2:
  %r7 = load ptr, ptr %r1
  %r8 = getelementptr inbounds i8, ptr %r7, i64 32
  %r9 = load i1, ptr %r8
  %r10 = zext i1 %r9 to i64
  store i64 %r10, ptr %r4
  br label %m_end_1
m_next_3:
  %r11 = call i8 @bs_str_eq(ptr %r3, ptr @.str_21)
  %r12 = icmp ne i8 %r11, 0
  br i1 %r12, label %m_arm_4, label %m_next_5
m_arm_4:
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 40
  %r15 = load i1, ptr %r14
  %r16 = zext i1 %r15 to i64
  store i64 %r16, ptr %r4
  br label %m_end_1
m_next_5:
  %r17 = call i8 @bs_str_eq(ptr %r3, ptr @.str_22)
  %r18 = icmp ne i8 %r17, 0
  br i1 %r18, label %m_arm_6, label %m_next_7
m_arm_6:
  %r19 = load ptr, ptr %r1
  %r20 = getelementptr inbounds i8, ptr %r19, i64 48
  %r21 = load i1, ptr %r20
  %r22 = zext i1 %r21 to i64
  store i64 %r22, ptr %r4
  br label %m_end_1
m_next_7:
  %r23 = call i8 @bs_str_eq(ptr %r3, ptr @.str_23)
  %r24 = icmp ne i8 %r23, 0
  br i1 %r24, label %m_arm_8, label %m_next_9
m_arm_8:
  %r26 = load ptr, ptr %r1
  %r27 = getelementptr inbounds i8, ptr %r26, i64 56
  %r28 = load ptr, ptr %r27
  %r29 = getelementptr inbounds i8, ptr %r28, i64 12
  %r30 = load i32, ptr %r29
  %r31 = zext i32 %r30 to i64
  %r32 = icmp sgt i64 %r31, 0
  store i1 %r32, ptr %r25
  br i1 %r32, label %sc_end_11, label %sc_rhs_10
sc_rhs_10:
  %r33 = load ptr, ptr %r1
  %r34 = getelementptr inbounds i8, ptr %r33, i64 64
  %r35 = load ptr, ptr %r34
  %r36 = getelementptr inbounds i8, ptr %r35, i64 12
  %r37 = load i32, ptr %r36
  %r38 = zext i32 %r37 to i64
  %r39 = icmp sgt i64 %r38, 0
  store i1 %r39, ptr %r25
  br label %sc_end_11
sc_end_11:
  %r40 = load i1, ptr %r25
  %r41 = zext i1 %r40 to i64
  store i64 %r41, ptr %r4
  br label %m_end_1
m_next_9:
  %r42 = call i8 @bs_str_eq(ptr %r3, ptr @.str_24)
  %r43 = icmp ne i8 %r42, 0
  br i1 %r43, label %m_arm_12, label %m_next_13
m_arm_12:
  %r44 = load ptr, ptr %r1
  %r45 = getelementptr inbounds i8, ptr %r44, i64 80
  %r46 = load ptr, ptr %r45
  %r47 = getelementptr inbounds i8, ptr %r46, i64 12
  %r48 = load i32, ptr %r47
  %r49 = zext i32 %r48 to i64
  %r50 = icmp sgt i64 %r49, 0
  %r51 = zext i1 %r50 to i64
  store i64 %r51, ptr %r4
  br label %m_end_1
m_next_13:
  %r52 = call i8 @bs_str_eq(ptr %r3, ptr @.str_25)
  %r53 = icmp ne i8 %r52, 0
  br i1 %r53, label %m_arm_14, label %m_next_15
m_arm_14:
  %r54 = load ptr, ptr %r1
  %r55 = getelementptr inbounds i8, ptr %r54, i64 72
  %r56 = load ptr, ptr %r55
  %r57 = getelementptr inbounds i8, ptr %r56, i64 12
  %r58 = load i32, ptr %r57
  %r59 = zext i32 %r58 to i64
  %r60 = icmp sgt i64 %r59, 0
  %r61 = zext i1 %r60 to i64
  store i64 %r61, ptr %r4
  br label %m_end_1
m_next_15:
  %r62 = call i8 @bs_str_eq(ptr %r3, ptr @.str_26)
  %r63 = icmp ne i8 %r62, 0
  br i1 %r63, label %m_arm_16, label %m_next_17
m_arm_16:
  %r64 = load ptr, ptr %r1
  %r65 = getelementptr inbounds i8, ptr %r64, i64 88
  %r66 = load ptr, ptr %r65
  %r67 = getelementptr inbounds i8, ptr %r66, i64 12
  %r68 = load i32, ptr %r67
  %r69 = zext i32 %r68 to i64
  %r70 = icmp sgt i64 %r69, 0
  %r71 = zext i1 %r70 to i64
  store i64 %r71, ptr %r4
  br label %m_end_1
m_next_17:
  %r72 = zext i1 false to i64
  store i64 %r72, ptr %r4
  br label %m_end_1
m_end_1:
  %r73 = load i64, ptr %r4
  %r74 = icmp ne i64 %r73, 0
  ret i1 %r74
}

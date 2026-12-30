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
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr, ptr, i1)
declare ptr @bs_fn_core_editor_bs_rename_in_source(ptr, ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr)
declare ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr)
declare ptr @bs_fn_core_editor_bs_auto_imports_for(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_main_bs()
declare ptr @bs_fn_core_graph_bs_render_project_map(ptr)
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
declare ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr, ptr)
declare i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr)
declare ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_put(ptr, ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr)

@.str_1 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c" =\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\22\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"\5C\5C\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\5C\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"app\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"boundaries/main.bs\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"#\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"[\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"]\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"[dependencies]\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"=\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"{\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"git\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"path\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"url\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"sha256\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"url:\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"tag\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"branch\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"git:\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"path:\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c".bspkg\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"http://\00" }, align 8
@.str_25 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"https://\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"git@\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"name = \00" }, align 8
@.str_28 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"entry = \00" }, align 8
@.str_29 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"cli = true\00" }, align 8
@.str_30 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"clock = true\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"net = true\00" }, align 8
@.str_32 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"[capabilities.fs]\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"read =\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"write =\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"env =\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"http =\00" }, align 8
@.str_37 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"proc =\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Cli\00" }, align 8
@.str_39 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Clock\00" }, align 8
@.str_40 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Net\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"Fs\00" }, align 8
@.str_42 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Http\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Env\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Proc\00" }, align 8

define internal ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %arg_raw, ptr %arg_key) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  %r9 = alloca i64
  %r12 = alloca i64
  %r28 = alloca ptr
  %r34 = alloca i64
  %r46 = alloca i64
  %r49 = alloca i64
  store ptr %arg_raw, ptr %r1
  store ptr %arg_key, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = call ptr @bs_str_concat(ptr %r3, ptr @.str_1)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r1
  %r7 = load ptr, ptr %r5
  %r8 = call i64 @bs_str_index_of(ptr %r6, ptr %r7)
  store i64 %r8, ptr %r9
  %r10 = load i64, ptr %r9
  %r11 = icmp slt i64 %r10, 0
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_1, label %if_e_2
if_t_1:
  ret ptr @.str_2
if_e_2:
  br label %if_x_3
if_x_3:
  %r13 = load i64, ptr %r12
  %r14 = inttoptr i64 %r13 to ptr
  %r15 = load ptr, ptr %r1
  %r16 = load i64, ptr %r9
  %r17 = load ptr, ptr %r5
  %r18 = getelementptr inbounds i8, ptr %r17, i64 12
  %r19 = load i32, ptr %r18
  %r20 = zext i32 %r19 to i64
  %r21 = add i64 %r16, %r20
  %r22 = load ptr, ptr %r1
  %r23 = getelementptr inbounds i8, ptr %r22, i64 12
  %r24 = load i32, ptr %r23
  %r25 = zext i32 %r24 to i64
  %r26 = call ptr @bs_str_slice(ptr %r15, i64 %r21, i64 %r25)
  %r27 = call ptr @bs_str_trim(ptr %r26)
  store ptr %r27, ptr %r28
  %r29 = load ptr, ptr %r28
  %r30 = call i8 @bs_str_starts_with(ptr %r29, ptr @.str_3)
  %r31 = icmp ne i8 %r30, 0
  %r33 = xor i1 %r31, true
  store i64 0, ptr %r34
  br i1 %r33, label %if_t_4, label %if_e_5
if_t_4:
  %r35 = load ptr, ptr %r28
  %r36 = icmp ne ptr %r35, @.str_2
  br i1 %r36, label %arc_d_7, label %arc_s_8
arc_d_7:
  call void @bs_dec_rc(ptr %r35)
  br label %arc_s_8
arc_s_8:
  ret ptr @.str_2
if_e_5:
  br label %if_x_6
if_x_6:
  %r37 = load i64, ptr %r34
  %r38 = inttoptr i64 %r37 to ptr
  %r39 = load ptr, ptr %r28
  %r40 = load ptr, ptr %r28
  %r41 = getelementptr inbounds i8, ptr %r40, i64 12
  %r42 = load i32, ptr %r41
  %r43 = zext i32 %r42 to i64
  %r44 = call ptr @bs_str_slice(ptr %r39, i64 1, i64 %r43)
  %r45 = call i64 @bs_str_index_of(ptr %r44, ptr @.str_3)
  store i64 %r45, ptr %r46
  %r47 = load i64, ptr %r46
  %r48 = icmp slt i64 %r47, 0
  store i64 0, ptr %r49
  br i1 %r48, label %if_t_9, label %if_e_10
if_t_9:
  %r50 = load ptr, ptr %r28
  %r51 = icmp ne ptr %r50, @.str_2
  br i1 %r51, label %arc_d_12, label %arc_s_13
arc_d_12:
  call void @bs_dec_rc(ptr %r50)
  br label %arc_s_13
arc_s_13:
  ret ptr @.str_2
if_e_10:
  br label %if_x_11
if_x_11:
  %r52 = load i64, ptr %r49
  %r53 = inttoptr i64 %r52 to ptr
  %r54 = load ptr, ptr %r28
  %r55 = load i64, ptr %r46
  %r56 = add i64 1, %r55
  %r57 = call ptr @bs_str_slice(ptr %r54, i64 1, i64 %r56)
  %r58 = load ptr, ptr %r28
  %r59 = icmp ne ptr %r58, %r57
  br i1 %r59, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r58)
  br label %arc_s_15
arc_s_15:
  ret ptr %r57
}

define internal ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %arg_raw) {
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
  %r57 = call ptr @bs_str_replace(ptr %r56, ptr @.str_4, ptr @.str_5)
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
  %r18 = alloca ptr
  %r19 = alloca ptr
  %r27 = alloca i64
  %r28 = alloca ptr
  %r36 = alloca ptr
  %r37 = alloca i1
  %r45 = alloca i64
  %r47 = alloca i1
  %r55 = alloca i64
  %r61 = alloca i64
  %r64 = alloca i64
  %r67 = alloca i64
  %r72 = alloca ptr
  %r82 = alloca ptr
  %r86 = alloca i64
  %r89 = alloca ptr
  %r92 = alloca ptr
  %r95 = alloca ptr
  %r98 = alloca ptr
  %r103 = alloca i64
  %r117 = alloca i64
  %r120 = alloca ptr
  %r124 = alloca i64
  %r142 = alloca i64
  %r159 = alloca ptr
  %r160 = alloca i1
  %r164 = alloca i1
  %r173 = alloca i64
  %r181 = alloca i1
  %r182 = alloca i1
  %r194 = alloca i64
  %r206 = alloca i64
  %r225 = alloca i64
  %r233 = alloca i64
  %r241 = alloca i64
  %r245 = alloca i64
  %r249 = alloca i64
  %r250 = alloca i1
  %r258 = alloca i64
  %r261 = alloca i1
  %r269 = alloca i64
  %r275 = alloca i64
  %r281 = alloca i64
  %r287 = alloca i64
  store ptr %arg_toml_text, ptr %r1
  store ptr @.str_6, ptr %r2
  store ptr @.str_7, ptr %r3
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
  %r17 = call ptr @bs_map_new()
  store ptr %r17, ptr %r18
  store ptr @.str_2, ptr %r19
  %r20 = load ptr, ptr %r1
  %r21 = call ptr @bs_str_lines(ptr %r20)
  %r22 = getelementptr inbounds i8, ptr %r21, i64 12
  %r23 = load i32, ptr %r22
  %r24 = zext i32 %r23 to i64
  %r25 = getelementptr inbounds i8, ptr %r21, i64 24
  %r26 = load ptr, ptr %r25
  store i64 0, ptr %r27
  br label %f_c_1
f_c_1:
  %r29 = load i64, ptr %r27
  %r30 = icmp slt i64 %r29, %r24
  br i1 %r30, label %f_b_2, label %f_e_4
f_b_2:
  %r31 = getelementptr inbounds i64, ptr %r26, i64 %r29
  %r32 = load i64, ptr %r31
  %r33 = inttoptr i64 %r32 to ptr
  store ptr %r33, ptr %r28
  %r34 = load ptr, ptr %r28
  %r35 = call ptr @bs_str_trim(ptr %r34)
  store ptr %r35, ptr %r36
  %r38 = load ptr, ptr %r36
  %r39 = call i8 @bs_str_eq(ptr %r38, ptr @.str_2)
  %r40 = icmp ne i8 %r39, 0
  store i1 %r40, ptr %r37
  br i1 %r40, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r41 = load ptr, ptr %r36
  %r42 = call i8 @bs_str_starts_with(ptr %r41, ptr @.str_8)
  %r43 = icmp ne i8 %r42, 0
  store i1 %r43, ptr %r37
  br label %sc_end_6
sc_end_6:
  %r44 = load i1, ptr %r37
  store i64 0, ptr %r45
  br i1 %r44, label %if_t_7, label %if_e_8
if_t_7:
  br label %f_s_3
if_e_8:
  br label %if_x_9
if_x_9:
  %r46 = load i64, ptr %r45
  %r48 = load ptr, ptr %r36
  %r49 = call i8 @bs_str_starts_with(ptr %r48, ptr @.str_9)
  %r50 = icmp ne i8 %r49, 0
  store i1 %r50, ptr %r47
  br i1 %r50, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r51 = load ptr, ptr %r36
  %r52 = call i8 @bs_str_ends_with(ptr %r51, ptr @.str_10)
  %r53 = icmp ne i8 %r52, 0
  store i1 %r53, ptr %r47
  br label %sc_end_11
sc_end_11:
  %r54 = load i1, ptr %r47
  store i64 0, ptr %r55
  br i1 %r54, label %if_t_12, label %if_e_13
if_t_12:
  %r56 = load ptr, ptr %r36
  call void @bs_inc_rc(ptr %r56)
  store ptr %r56, ptr %r19
  br label %f_s_3
if_e_13:
  br label %if_x_14
if_x_14:
  %r57 = load i64, ptr %r55
  %r58 = load ptr, ptr %r19
  %r59 = call i8 @bs_str_eq(ptr %r58, ptr @.str_11)
  %r60 = icmp ne i8 %r59, 0
  store i64 0, ptr %r61
  br i1 %r60, label %if_t_15, label %if_e_16
if_t_15:
  %r62 = load ptr, ptr %r36
  %r63 = call i64 @bs_str_index_of(ptr %r62, ptr @.str_12)
  store i64 %r63, ptr %r64
  %r65 = load i64, ptr %r64
  %r66 = icmp sgt i64 %r65, 0
  store i64 0, ptr %r67
  br i1 %r66, label %if_t_18, label %if_e_19
if_t_18:
  %r68 = load ptr, ptr %r36
  %r69 = load i64, ptr %r64
  %r70 = call ptr @bs_str_slice(ptr %r68, i64 0, i64 %r69)
  %r71 = call ptr @bs_str_trim(ptr %r70)
  store ptr %r71, ptr %r72
  %r73 = load ptr, ptr %r36
  %r74 = load i64, ptr %r64
  %r75 = add i64 %r74, 1
  %r76 = load ptr, ptr %r36
  %r77 = getelementptr inbounds i8, ptr %r76, i64 12
  %r78 = load i32, ptr %r77
  %r79 = zext i32 %r78 to i64
  %r80 = call ptr @bs_str_slice(ptr %r73, i64 %r75, i64 %r79)
  %r81 = call ptr @bs_str_trim(ptr %r80)
  store ptr %r81, ptr %r82
  %r83 = load ptr, ptr %r82
  %r84 = call i8 @bs_str_starts_with(ptr %r83, ptr @.str_13)
  %r85 = icmp ne i8 %r84, 0
  store i64 0, ptr %r86
  br i1 %r85, label %if_t_21, label %if_e_22
if_t_21:
  %r87 = load ptr, ptr %r82
  %r88 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r87, ptr @.str_14)
  store ptr %r88, ptr %r89
  %r90 = load ptr, ptr %r82
  %r91 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r90, ptr @.str_15)
  store ptr %r91, ptr %r92
  %r93 = load ptr, ptr %r82
  %r94 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r93, ptr @.str_16)
  store ptr %r94, ptr %r95
  %r96 = load ptr, ptr %r82
  %r97 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r96, ptr @.str_17)
  store ptr %r97, ptr %r98
  %r99 = load ptr, ptr %r95
  %r100 = call i8 @bs_str_eq(ptr %r99, ptr @.str_2)
  %r101 = icmp ne i8 %r100, 0
  %r102 = xor i1 %r101, true
  store i64 0, ptr %r103
  br i1 %r102, label %if_t_24, label %if_e_25
if_t_24:
  %r104 = load ptr, ptr %r18
  %r105 = load ptr, ptr %r72
  %r106 = load ptr, ptr %r95
  %r107 = call ptr @bs_str_concat(ptr @.str_18, ptr %r106)
  %r108 = call ptr @bs_str_concat(ptr %r107, ptr @.str_8)
  %r109 = load ptr, ptr %r98
  %r110 = call ptr @bs_str_concat(ptr %r108, ptr %r109)
  call void @bs_inc_rc(ptr %r110)
  %r111 = ptrtoint ptr %r110 to i64
  %r112 = call ptr @bs_map_set_mut(ptr %r104, ptr %r105, i64 %r111)
  store ptr %r112, ptr %r18
  store i64 0, ptr %r103
  br label %if_x_26
if_e_25:
  %r113 = load ptr, ptr %r89
  %r114 = call i8 @bs_str_eq(ptr %r113, ptr @.str_2)
  %r115 = icmp ne i8 %r114, 0
  %r116 = xor i1 %r115, true
  store i64 0, ptr %r117
  br i1 %r116, label %if_t_27, label %if_e_28
if_t_27:
  %r118 = load ptr, ptr %r82
  %r119 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r118, ptr @.str_19)
  store ptr %r119, ptr %r120
  %r121 = load ptr, ptr %r120
  %r122 = call i8 @bs_str_eq(ptr %r121, ptr @.str_2)
  %r123 = icmp ne i8 %r122, 0
  store i64 0, ptr %r124
  br i1 %r123, label %if_t_30, label %if_e_31
if_t_30:
  %r125 = load ptr, ptr %r82
  %r126 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r125, ptr @.str_20)
  store ptr %r126, ptr %r120
  store i64 0, ptr %r124
  br label %if_x_32
if_e_31:
  br label %if_x_32
if_x_32:
  %r127 = load i64, ptr %r124
  %r128 = load ptr, ptr %r18
  %r129 = load ptr, ptr %r72
  %r130 = load ptr, ptr %r89
  %r131 = call ptr @bs_str_concat(ptr @.str_21, ptr %r130)
  %r132 = call ptr @bs_str_concat(ptr %r131, ptr @.str_8)
  %r133 = load ptr, ptr %r120
  %r134 = call ptr @bs_str_concat(ptr %r132, ptr %r133)
  call void @bs_inc_rc(ptr %r134)
  %r135 = ptrtoint ptr %r134 to i64
  %r136 = call ptr @bs_map_set_mut(ptr %r128, ptr %r129, i64 %r135)
  store ptr %r136, ptr %r18
  %r137 = load ptr, ptr %r120
  call void @bs_dec_rc(ptr %r137)
  store i64 0, ptr %r117
  br label %if_x_29
if_e_28:
  %r138 = load ptr, ptr %r92
  %r139 = call i8 @bs_str_eq(ptr %r138, ptr @.str_2)
  %r140 = icmp ne i8 %r139, 0
  %r141 = xor i1 %r140, true
  store i64 0, ptr %r142
  br i1 %r141, label %if_t_33, label %if_e_34
if_t_33:
  %r143 = load ptr, ptr %r18
  %r144 = load ptr, ptr %r72
  %r145 = load ptr, ptr %r92
  %r146 = call ptr @bs_str_concat(ptr @.str_22, ptr %r145)
  call void @bs_inc_rc(ptr %r146)
  %r147 = ptrtoint ptr %r146 to i64
  %r148 = call ptr @bs_map_set_mut(ptr %r143, ptr %r144, i64 %r147)
  store ptr %r148, ptr %r18
  store i64 0, ptr %r142
  br label %if_x_35
if_e_34:
  br label %if_x_35
if_x_35:
  %r149 = load i64, ptr %r142
  store i64 %r149, ptr %r117
  br label %if_x_29
if_x_29:
  %r150 = load i64, ptr %r117
  store i64 %r150, ptr %r103
  br label %if_x_26
if_x_26:
  %r151 = load i64, ptr %r103
  %r152 = load ptr, ptr %r98
  call void @bs_dec_rc(ptr %r152)
  %r153 = load ptr, ptr %r95
  call void @bs_dec_rc(ptr %r153)
  %r154 = load ptr, ptr %r92
  call void @bs_dec_rc(ptr %r154)
  %r155 = load ptr, ptr %r89
  call void @bs_dec_rc(ptr %r155)
  store i64 %r151, ptr %r86
  br label %if_x_23
if_e_22:
  %r156 = load ptr, ptr %r82
  %r157 = call ptr @bs_str_replace(ptr %r156, ptr @.str_3, ptr @.str_2)
  %r158 = call ptr @bs_str_trim(ptr %r157)
  store ptr %r158, ptr %r159
  %r161 = load ptr, ptr %r159
  %r162 = call i8 @bs_str_ends_with(ptr %r161, ptr @.str_23)
  %r163 = icmp ne i8 %r162, 0
  store i1 %r163, ptr %r160
  br i1 %r163, label %sc_rhs_36, label %sc_end_37
sc_rhs_36:
  %r165 = load ptr, ptr %r159
  %r166 = call i8 @bs_str_starts_with(ptr %r165, ptr @.str_24)
  %r167 = icmp ne i8 %r166, 0
  store i1 %r167, ptr %r164
  br i1 %r167, label %sc_end_39, label %sc_rhs_38
sc_rhs_38:
  %r168 = load ptr, ptr %r159
  %r169 = call i8 @bs_str_starts_with(ptr %r168, ptr @.str_25)
  %r170 = icmp ne i8 %r169, 0
  store i1 %r170, ptr %r164
  br label %sc_end_39
sc_end_39:
  %r171 = load i1, ptr %r164
  store i1 %r171, ptr %r160
  br label %sc_end_37
sc_end_37:
  %r172 = load i1, ptr %r160
  store i64 0, ptr %r173
  br i1 %r172, label %if_t_40, label %if_e_41
if_t_40:
  %r174 = load ptr, ptr %r18
  %r175 = load ptr, ptr %r72
  %r176 = load ptr, ptr %r159
  %r177 = call ptr @bs_str_concat(ptr @.str_18, ptr %r176)
  %r178 = call ptr @bs_str_concat(ptr %r177, ptr @.str_8)
  call void @bs_inc_rc(ptr %r178)
  %r179 = ptrtoint ptr %r178 to i64
  %r180 = call ptr @bs_map_set_mut(ptr %r174, ptr %r175, i64 %r179)
  store ptr %r180, ptr %r18
  store i64 0, ptr %r173
  br label %if_x_42
if_e_41:
  %r183 = load ptr, ptr %r159
  %r184 = call i8 @bs_str_starts_with(ptr %r183, ptr @.str_24)
  %r185 = icmp ne i8 %r184, 0
  store i1 %r185, ptr %r182
  br i1 %r185, label %sc_end_44, label %sc_rhs_43
sc_rhs_43:
  %r186 = load ptr, ptr %r159
  %r187 = call i8 @bs_str_starts_with(ptr %r186, ptr @.str_25)
  %r188 = icmp ne i8 %r187, 0
  store i1 %r188, ptr %r182
  br label %sc_end_44
sc_end_44:
  %r189 = load i1, ptr %r182
  store i1 %r189, ptr %r181
  br i1 %r189, label %sc_end_46, label %sc_rhs_45
sc_rhs_45:
  %r190 = load ptr, ptr %r159
  %r191 = call i8 @bs_str_starts_with(ptr %r190, ptr @.str_26)
  %r192 = icmp ne i8 %r191, 0
  store i1 %r192, ptr %r181
  br label %sc_end_46
sc_end_46:
  %r193 = load i1, ptr %r181
  store i64 0, ptr %r194
  br i1 %r193, label %if_t_47, label %if_e_48
if_t_47:
  %r195 = load ptr, ptr %r18
  %r196 = load ptr, ptr %r72
  %r197 = load ptr, ptr %r159
  %r198 = call ptr @bs_str_concat(ptr @.str_21, ptr %r197)
  %r199 = call ptr @bs_str_concat(ptr %r198, ptr @.str_8)
  call void @bs_inc_rc(ptr %r199)
  %r200 = ptrtoint ptr %r199 to i64
  %r201 = call ptr @bs_map_set_mut(ptr %r195, ptr %r196, i64 %r200)
  store ptr %r201, ptr %r18
  store i64 0, ptr %r194
  br label %if_x_49
if_e_48:
  %r202 = load ptr, ptr %r159
  %r203 = call i8 @bs_str_eq(ptr %r202, ptr @.str_2)
  %r204 = icmp ne i8 %r203, 0
  %r205 = xor i1 %r204, true
  store i64 0, ptr %r206
  br i1 %r205, label %if_t_50, label %if_e_51
if_t_50:
  %r207 = load ptr, ptr %r18
  %r208 = load ptr, ptr %r72
  %r209 = load ptr, ptr %r159
  %r210 = call ptr @bs_str_concat(ptr @.str_22, ptr %r209)
  call void @bs_inc_rc(ptr %r210)
  %r211 = ptrtoint ptr %r210 to i64
  %r212 = call ptr @bs_map_set_mut(ptr %r207, ptr %r208, i64 %r211)
  store ptr %r212, ptr %r18
  store i64 0, ptr %r206
  br label %if_x_52
if_e_51:
  br label %if_x_52
if_x_52:
  %r213 = load i64, ptr %r206
  store i64 %r213, ptr %r194
  br label %if_x_49
if_x_49:
  %r214 = load i64, ptr %r194
  store i64 %r214, ptr %r173
  br label %if_x_42
if_x_42:
  %r215 = load i64, ptr %r173
  %r216 = load ptr, ptr %r159
  call void @bs_dec_rc(ptr %r216)
  store i64 %r215, ptr %r86
  br label %if_x_23
if_x_23:
  %r217 = load i64, ptr %r86
  %r218 = load ptr, ptr %r82
  call void @bs_dec_rc(ptr %r218)
  %r219 = load ptr, ptr %r72
  call void @bs_dec_rc(ptr %r219)
  store i64 %r217, ptr %r67
  br label %if_x_20
if_e_19:
  br label %if_x_20
if_x_20:
  %r220 = load i64, ptr %r67
  br label %f_s_3
if_e_16:
  br label %if_x_17
if_x_17:
  %r221 = load i64, ptr %r61
  %r222 = load ptr, ptr %r36
  %r223 = call i8 @bs_str_starts_with(ptr %r222, ptr @.str_27)
  %r224 = icmp ne i8 %r223, 0
  store i64 0, ptr %r225
  br i1 %r224, label %if_t_53, label %if_e_54
if_t_53:
  %r226 = load ptr, ptr %r36
  %r227 = call ptr @bs_str_replace(ptr %r226, ptr @.str_27, ptr @.str_2)
  %r228 = call ptr @bs_str_replace(ptr %r227, ptr @.str_3, ptr @.str_2)
  %r229 = call ptr @bs_str_trim(ptr %r228)
  store ptr %r229, ptr %r2
  store i64 0, ptr %r225
  br label %if_x_55
if_e_54:
  %r230 = load ptr, ptr %r36
  %r231 = call i8 @bs_str_starts_with(ptr %r230, ptr @.str_28)
  %r232 = icmp ne i8 %r231, 0
  store i64 0, ptr %r233
  br i1 %r232, label %if_t_56, label %if_e_57
if_t_56:
  %r234 = load ptr, ptr %r36
  %r235 = call ptr @bs_str_replace(ptr %r234, ptr @.str_28, ptr @.str_2)
  %r236 = call ptr @bs_str_replace(ptr %r235, ptr @.str_3, ptr @.str_2)
  %r237 = call ptr @bs_str_trim(ptr %r236)
  store ptr %r237, ptr %r3
  store i64 0, ptr %r233
  br label %if_x_58
if_e_57:
  %r238 = load ptr, ptr %r36
  %r239 = call i8 @bs_str_eq(ptr %r238, ptr @.str_29)
  %r240 = icmp ne i8 %r239, 0
  store i64 0, ptr %r241
  br i1 %r240, label %if_t_59, label %if_e_60
if_t_59:
  store i1 true, ptr %r4
  store i64 0, ptr %r241
  br label %if_x_61
if_e_60:
  %r242 = load ptr, ptr %r36
  %r243 = call i8 @bs_str_eq(ptr %r242, ptr @.str_30)
  %r244 = icmp ne i8 %r243, 0
  store i64 0, ptr %r245
  br i1 %r244, label %if_t_62, label %if_e_63
if_t_62:
  store i1 true, ptr %r5
  store i64 0, ptr %r245
  br label %if_x_64
if_e_63:
  %r246 = load ptr, ptr %r36
  %r247 = call i8 @bs_str_eq(ptr %r246, ptr @.str_31)
  %r248 = icmp ne i8 %r247, 0
  store i64 0, ptr %r249
  br i1 %r248, label %if_t_65, label %if_e_66
if_t_65:
  store i1 true, ptr %r6
  store i64 0, ptr %r249
  br label %if_x_67
if_e_66:
  %r251 = load ptr, ptr %r19
  %r252 = call i8 @bs_str_eq(ptr %r251, ptr @.str_32)
  %r253 = icmp ne i8 %r252, 0
  store i1 %r253, ptr %r250
  br i1 %r253, label %sc_rhs_68, label %sc_end_69
sc_rhs_68:
  %r254 = load ptr, ptr %r36
  %r255 = call i8 @bs_str_starts_with(ptr %r254, ptr @.str_33)
  %r256 = icmp ne i8 %r255, 0
  store i1 %r256, ptr %r250
  br label %sc_end_69
sc_end_69:
  %r257 = load i1, ptr %r250
  store i64 0, ptr %r258
  br i1 %r257, label %if_t_70, label %if_e_71
if_t_70:
  %r259 = load ptr, ptr %r36
  %r260 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r259)
  store ptr %r260, ptr %r8
  store i64 0, ptr %r258
  br label %if_x_72
if_e_71:
  %r262 = load ptr, ptr %r19
  %r263 = call i8 @bs_str_eq(ptr %r262, ptr @.str_32)
  %r264 = icmp ne i8 %r263, 0
  store i1 %r264, ptr %r261
  br i1 %r264, label %sc_rhs_73, label %sc_end_74
sc_rhs_73:
  %r265 = load ptr, ptr %r36
  %r266 = call i8 @bs_str_starts_with(ptr %r265, ptr @.str_34)
  %r267 = icmp ne i8 %r266, 0
  store i1 %r267, ptr %r261
  br label %sc_end_74
sc_end_74:
  %r268 = load i1, ptr %r261
  store i64 0, ptr %r269
  br i1 %r268, label %if_t_75, label %if_e_76
if_t_75:
  %r270 = load ptr, ptr %r36
  %r271 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r270)
  store ptr %r271, ptr %r10
  store i64 0, ptr %r269
  br label %if_x_77
if_e_76:
  %r272 = load ptr, ptr %r36
  %r273 = call i8 @bs_str_starts_with(ptr %r272, ptr @.str_35)
  %r274 = icmp ne i8 %r273, 0
  store i64 0, ptr %r275
  br i1 %r274, label %if_t_78, label %if_e_79
if_t_78:
  %r276 = load ptr, ptr %r36
  %r277 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r276)
  store ptr %r277, ptr %r12
  store i64 0, ptr %r275
  br label %if_x_80
if_e_79:
  %r278 = load ptr, ptr %r36
  %r279 = call i8 @bs_str_starts_with(ptr %r278, ptr @.str_36)
  %r280 = icmp ne i8 %r279, 0
  store i64 0, ptr %r281
  br i1 %r280, label %if_t_81, label %if_e_82
if_t_81:
  %r282 = load ptr, ptr %r36
  %r283 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r282)
  store ptr %r283, ptr %r14
  store i64 0, ptr %r281
  br label %if_x_83
if_e_82:
  %r284 = load ptr, ptr %r36
  %r285 = call i8 @bs_str_starts_with(ptr %r284, ptr @.str_37)
  %r286 = icmp ne i8 %r285, 0
  store i64 0, ptr %r287
  br i1 %r286, label %if_t_84, label %if_e_85
if_t_84:
  %r288 = load ptr, ptr %r36
  %r289 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r288)
  store ptr %r289, ptr %r16
  store i64 0, ptr %r287
  br label %if_x_86
if_e_85:
  br label %if_x_86
if_x_86:
  %r290 = load i64, ptr %r287
  store i64 %r290, ptr %r281
  br label %if_x_83
if_x_83:
  %r291 = load i64, ptr %r281
  store i64 %r291, ptr %r275
  br label %if_x_80
if_x_80:
  %r292 = load i64, ptr %r275
  store i64 %r292, ptr %r269
  br label %if_x_77
if_x_77:
  %r293 = load i64, ptr %r269
  store i64 %r293, ptr %r258
  br label %if_x_72
if_x_72:
  %r294 = load i64, ptr %r258
  store i64 %r294, ptr %r249
  br label %if_x_67
if_x_67:
  %r295 = load i64, ptr %r249
  store i64 %r295, ptr %r245
  br label %if_x_64
if_x_64:
  %r296 = load i64, ptr %r245
  store i64 %r296, ptr %r241
  br label %if_x_61
if_x_61:
  %r297 = load i64, ptr %r241
  store i64 %r297, ptr %r233
  br label %if_x_58
if_x_58:
  %r298 = load i64, ptr %r233
  store i64 %r298, ptr %r225
  br label %if_x_55
if_x_55:
  %r299 = load i64, ptr %r225
  %r300 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r300)
  br label %f_s_3
f_s_3:
  %r301 = add i64 %r29, 1
  store i64 %r301, ptr %r27
  br label %f_c_1
f_e_4:
  %r302 = call ptr @bs_alloc(i32 6, i32 11, i64 88)
  %r303 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r303)
  %r304 = getelementptr inbounds i8, ptr %r302, i64 16
  store ptr %r303, ptr %r304
  %r305 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r305)
  %r306 = getelementptr inbounds i8, ptr %r302, i64 24
  store ptr %r305, ptr %r306
  %r307 = load i1, ptr %r4
  %r308 = getelementptr inbounds i8, ptr %r302, i64 32
  store i1 %r307, ptr %r308
  %r309 = load i1, ptr %r5
  %r310 = getelementptr inbounds i8, ptr %r302, i64 40
  store i1 %r309, ptr %r310
  %r311 = load i1, ptr %r6
  %r312 = getelementptr inbounds i8, ptr %r302, i64 48
  store i1 %r311, ptr %r312
  %r313 = load ptr, ptr %r8
  call void @bs_inc_rc(ptr %r313)
  %r314 = getelementptr inbounds i8, ptr %r302, i64 56
  store ptr %r313, ptr %r314
  %r315 = load ptr, ptr %r10
  call void @bs_inc_rc(ptr %r315)
  %r316 = getelementptr inbounds i8, ptr %r302, i64 64
  store ptr %r315, ptr %r316
  %r317 = load ptr, ptr %r12
  call void @bs_inc_rc(ptr %r317)
  %r318 = getelementptr inbounds i8, ptr %r302, i64 72
  store ptr %r317, ptr %r318
  %r319 = load ptr, ptr %r14
  call void @bs_inc_rc(ptr %r319)
  %r320 = getelementptr inbounds i8, ptr %r302, i64 80
  store ptr %r319, ptr %r320
  %r321 = load ptr, ptr %r16
  call void @bs_inc_rc(ptr %r321)
  %r322 = getelementptr inbounds i8, ptr %r302, i64 88
  store ptr %r321, ptr %r322
  %r323 = load ptr, ptr %r18
  call void @bs_inc_rc(ptr %r323)
  %r324 = getelementptr inbounds i8, ptr %r302, i64 96
  store ptr %r323, ptr %r324
  %r325 = load ptr, ptr %r18
  %r326 = icmp ne ptr %r325, %r302
  br i1 %r326, label %arc_d_87, label %arc_s_88
arc_d_87:
  call void @bs_dec_rc(ptr %r325)
  br label %arc_s_88
arc_s_88:
  %r327 = load ptr, ptr %r16
  %r328 = icmp ne ptr %r327, %r302
  br i1 %r328, label %arc_d_89, label %arc_s_90
arc_d_89:
  call void @bs_dec_rc(ptr %r327)
  br label %arc_s_90
arc_s_90:
  %r329 = load ptr, ptr %r14
  %r330 = icmp ne ptr %r329, %r302
  br i1 %r330, label %arc_d_91, label %arc_s_92
arc_d_91:
  call void @bs_dec_rc(ptr %r329)
  br label %arc_s_92
arc_s_92:
  %r331 = load ptr, ptr %r12
  %r332 = icmp ne ptr %r331, %r302
  br i1 %r332, label %arc_d_93, label %arc_s_94
arc_d_93:
  call void @bs_dec_rc(ptr %r331)
  br label %arc_s_94
arc_s_94:
  %r333 = load ptr, ptr %r10
  %r334 = icmp ne ptr %r333, %r302
  br i1 %r334, label %arc_d_95, label %arc_s_96
arc_d_95:
  call void @bs_dec_rc(ptr %r333)
  br label %arc_s_96
arc_s_96:
  %r335 = load ptr, ptr %r8
  %r336 = icmp ne ptr %r335, %r302
  br i1 %r336, label %arc_d_97, label %arc_s_98
arc_d_97:
  call void @bs_dec_rc(ptr %r335)
  br label %arc_s_98
arc_s_98:
  ret ptr %r302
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
  %r5 = call i8 @bs_str_eq(ptr %r3, ptr @.str_38)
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
  %r11 = call i8 @bs_str_eq(ptr %r3, ptr @.str_39)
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
  %r17 = call i8 @bs_str_eq(ptr %r3, ptr @.str_40)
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
  %r23 = call i8 @bs_str_eq(ptr %r3, ptr @.str_41)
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
  %r42 = call i8 @bs_str_eq(ptr %r3, ptr @.str_42)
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
  %r52 = call i8 @bs_str_eq(ptr %r3, ptr @.str_43)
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
  %r62 = call i8 @bs_str_eq(ptr %r3, ptr @.str_44)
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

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
@.str_7 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"0.0.0\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"boundaries/main.bs\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"#\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"[\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"]\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"[dependencies]\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"=\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"{\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"git\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"path\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"url\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"sha256\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"url:\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"tag\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"branch\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"git:\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"path:\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c".bspkg\00" }, align 8
@.str_25 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"http://\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"https://\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"git@\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"name = \00" }, align 8
@.str_29 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"version = \00" }, align 8
@.str_30 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"entry = \00" }, align 8
@.str_31 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"cli = true\00" }, align 8
@.str_32 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"clock = true\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"net = true\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"[capabilities.fs]\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"read =\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"write =\00" }, align 8
@.str_37 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"env =\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"http =\00" }, align 8
@.str_39 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"proc =\00" }, align 8
@.str_40 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Cli\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Clock\00" }, align 8
@.str_42 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Net\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"Fs\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Http\00" }, align 8
@.str_45 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Env\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Proc\00" }, align 8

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
  %r4 = alloca ptr
  %r5 = alloca i1
  %r6 = alloca i1
  %r7 = alloca i1
  %r9 = alloca ptr
  %r11 = alloca ptr
  %r13 = alloca ptr
  %r15 = alloca ptr
  %r17 = alloca ptr
  %r19 = alloca ptr
  %r20 = alloca ptr
  %r28 = alloca i64
  %r29 = alloca ptr
  %r37 = alloca ptr
  %r38 = alloca i1
  %r46 = alloca i64
  %r48 = alloca i1
  %r56 = alloca i64
  %r62 = alloca i64
  %r65 = alloca i64
  %r68 = alloca i64
  %r73 = alloca ptr
  %r83 = alloca ptr
  %r87 = alloca i64
  %r90 = alloca ptr
  %r93 = alloca ptr
  %r96 = alloca ptr
  %r99 = alloca ptr
  %r104 = alloca i64
  %r118 = alloca i64
  %r121 = alloca ptr
  %r125 = alloca i64
  %r143 = alloca i64
  %r160 = alloca ptr
  %r161 = alloca i1
  %r165 = alloca i1
  %r174 = alloca i64
  %r182 = alloca i1
  %r183 = alloca i1
  %r195 = alloca i64
  %r207 = alloca i64
  %r226 = alloca i64
  %r234 = alloca i64
  %r242 = alloca i64
  %r250 = alloca i64
  %r254 = alloca i64
  %r258 = alloca i64
  %r259 = alloca i1
  %r267 = alloca i64
  %r270 = alloca i1
  %r278 = alloca i64
  %r284 = alloca i64
  %r290 = alloca i64
  %r296 = alloca i64
  store ptr %arg_toml_text, ptr %r1
  store ptr @.str_6, ptr %r2
  store ptr @.str_7, ptr %r3
  store ptr @.str_8, ptr %r4
  store i1 false, ptr %r5
  store i1 false, ptr %r6
  store i1 false, ptr %r7
  %r8 = call ptr @bs_list_alloc(i64 0)
  store ptr %r8, ptr %r9
  %r10 = call ptr @bs_list_alloc(i64 0)
  store ptr %r10, ptr %r11
  %r12 = call ptr @bs_list_alloc(i64 0)
  store ptr %r12, ptr %r13
  %r14 = call ptr @bs_list_alloc(i64 0)
  store ptr %r14, ptr %r15
  %r16 = call ptr @bs_list_alloc(i64 0)
  store ptr %r16, ptr %r17
  %r18 = call ptr @bs_map_new()
  store ptr %r18, ptr %r19
  store ptr @.str_2, ptr %r20
  %r21 = load ptr, ptr %r1
  %r22 = call ptr @bs_str_lines(ptr %r21)
  %r23 = getelementptr inbounds i8, ptr %r22, i64 12
  %r24 = load i32, ptr %r23
  %r25 = zext i32 %r24 to i64
  %r26 = getelementptr inbounds i8, ptr %r22, i64 24
  %r27 = load ptr, ptr %r26
  store i64 0, ptr %r28
  br label %f_c_1
f_c_1:
  %r30 = load i64, ptr %r28
  %r31 = icmp slt i64 %r30, %r25
  br i1 %r31, label %f_b_2, label %f_e_4
f_b_2:
  %r32 = getelementptr inbounds i64, ptr %r27, i64 %r30
  %r33 = load i64, ptr %r32
  %r34 = inttoptr i64 %r33 to ptr
  store ptr %r34, ptr %r29
  %r35 = load ptr, ptr %r29
  %r36 = call ptr @bs_str_trim(ptr %r35)
  store ptr %r36, ptr %r37
  %r39 = load ptr, ptr %r37
  %r40 = call i8 @bs_str_eq(ptr %r39, ptr @.str_2)
  %r41 = icmp ne i8 %r40, 0
  store i1 %r41, ptr %r38
  br i1 %r41, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r42 = load ptr, ptr %r37
  %r43 = call i8 @bs_str_starts_with(ptr %r42, ptr @.str_9)
  %r44 = icmp ne i8 %r43, 0
  store i1 %r44, ptr %r38
  br label %sc_end_6
sc_end_6:
  %r45 = load i1, ptr %r38
  store i64 0, ptr %r46
  br i1 %r45, label %if_t_7, label %if_e_8
if_t_7:
  br label %f_s_3
if_e_8:
  br label %if_x_9
if_x_9:
  %r47 = load i64, ptr %r46
  %r49 = load ptr, ptr %r37
  %r50 = call i8 @bs_str_starts_with(ptr %r49, ptr @.str_10)
  %r51 = icmp ne i8 %r50, 0
  store i1 %r51, ptr %r48
  br i1 %r51, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r52 = load ptr, ptr %r37
  %r53 = call i8 @bs_str_ends_with(ptr %r52, ptr @.str_11)
  %r54 = icmp ne i8 %r53, 0
  store i1 %r54, ptr %r48
  br label %sc_end_11
sc_end_11:
  %r55 = load i1, ptr %r48
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_12, label %if_e_13
if_t_12:
  %r57 = load ptr, ptr %r37
  call void @bs_inc_rc(ptr %r57)
  store ptr %r57, ptr %r20
  br label %f_s_3
if_e_13:
  br label %if_x_14
if_x_14:
  %r58 = load i64, ptr %r56
  %r59 = load ptr, ptr %r20
  %r60 = call i8 @bs_str_eq(ptr %r59, ptr @.str_12)
  %r61 = icmp ne i8 %r60, 0
  store i64 0, ptr %r62
  br i1 %r61, label %if_t_15, label %if_e_16
if_t_15:
  %r63 = load ptr, ptr %r37
  %r64 = call i64 @bs_str_index_of(ptr %r63, ptr @.str_13)
  store i64 %r64, ptr %r65
  %r66 = load i64, ptr %r65
  %r67 = icmp sgt i64 %r66, 0
  store i64 0, ptr %r68
  br i1 %r67, label %if_t_18, label %if_e_19
if_t_18:
  %r69 = load ptr, ptr %r37
  %r70 = load i64, ptr %r65
  %r71 = call ptr @bs_str_slice(ptr %r69, i64 0, i64 %r70)
  %r72 = call ptr @bs_str_trim(ptr %r71)
  store ptr %r72, ptr %r73
  %r74 = load ptr, ptr %r37
  %r75 = load i64, ptr %r65
  %r76 = add i64 %r75, 1
  %r77 = load ptr, ptr %r37
  %r78 = getelementptr inbounds i8, ptr %r77, i64 12
  %r79 = load i32, ptr %r78
  %r80 = zext i32 %r79 to i64
  %r81 = call ptr @bs_str_slice(ptr %r74, i64 %r76, i64 %r80)
  %r82 = call ptr @bs_str_trim(ptr %r81)
  store ptr %r82, ptr %r83
  %r84 = load ptr, ptr %r83
  %r85 = call i8 @bs_str_starts_with(ptr %r84, ptr @.str_14)
  %r86 = icmp ne i8 %r85, 0
  store i64 0, ptr %r87
  br i1 %r86, label %if_t_21, label %if_e_22
if_t_21:
  %r88 = load ptr, ptr %r83
  %r89 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r88, ptr @.str_15)
  store ptr %r89, ptr %r90
  %r91 = load ptr, ptr %r83
  %r92 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r91, ptr @.str_16)
  store ptr %r92, ptr %r93
  %r94 = load ptr, ptr %r83
  %r95 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r94, ptr @.str_17)
  store ptr %r95, ptr %r96
  %r97 = load ptr, ptr %r83
  %r98 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r97, ptr @.str_18)
  store ptr %r98, ptr %r99
  %r100 = load ptr, ptr %r96
  %r101 = call i8 @bs_str_eq(ptr %r100, ptr @.str_2)
  %r102 = icmp ne i8 %r101, 0
  %r103 = xor i1 %r102, true
  store i64 0, ptr %r104
  br i1 %r103, label %if_t_24, label %if_e_25
if_t_24:
  %r105 = load ptr, ptr %r19
  %r106 = load ptr, ptr %r73
  %r107 = load ptr, ptr %r96
  %r108 = call ptr @bs_str_concat(ptr @.str_19, ptr %r107)
  %r109 = call ptr @bs_str_concat(ptr %r108, ptr @.str_9)
  %r110 = load ptr, ptr %r99
  %r111 = call ptr @bs_str_concat(ptr %r109, ptr %r110)
  call void @bs_inc_rc(ptr %r111)
  %r112 = ptrtoint ptr %r111 to i64
  %r113 = call ptr @bs_map_set_mut(ptr %r105, ptr %r106, i64 %r112)
  store ptr %r113, ptr %r19
  store i64 0, ptr %r104
  br label %if_x_26
if_e_25:
  %r114 = load ptr, ptr %r90
  %r115 = call i8 @bs_str_eq(ptr %r114, ptr @.str_2)
  %r116 = icmp ne i8 %r115, 0
  %r117 = xor i1 %r116, true
  store i64 0, ptr %r118
  br i1 %r117, label %if_t_27, label %if_e_28
if_t_27:
  %r119 = load ptr, ptr %r83
  %r120 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r119, ptr @.str_20)
  store ptr %r120, ptr %r121
  %r122 = load ptr, ptr %r121
  %r123 = call i8 @bs_str_eq(ptr %r122, ptr @.str_2)
  %r124 = icmp ne i8 %r123, 0
  store i64 0, ptr %r125
  br i1 %r124, label %if_t_30, label %if_e_31
if_t_30:
  %r126 = load ptr, ptr %r83
  %r127 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r126, ptr @.str_21)
  store ptr %r127, ptr %r121
  store i64 0, ptr %r125
  br label %if_x_32
if_e_31:
  br label %if_x_32
if_x_32:
  %r128 = load i64, ptr %r125
  %r129 = load ptr, ptr %r19
  %r130 = load ptr, ptr %r73
  %r131 = load ptr, ptr %r90
  %r132 = call ptr @bs_str_concat(ptr @.str_22, ptr %r131)
  %r133 = call ptr @bs_str_concat(ptr %r132, ptr @.str_9)
  %r134 = load ptr, ptr %r121
  %r135 = call ptr @bs_str_concat(ptr %r133, ptr %r134)
  call void @bs_inc_rc(ptr %r135)
  %r136 = ptrtoint ptr %r135 to i64
  %r137 = call ptr @bs_map_set_mut(ptr %r129, ptr %r130, i64 %r136)
  store ptr %r137, ptr %r19
  %r138 = load ptr, ptr %r121
  call void @bs_dec_rc(ptr %r138)
  store i64 0, ptr %r118
  br label %if_x_29
if_e_28:
  %r139 = load ptr, ptr %r93
  %r140 = call i8 @bs_str_eq(ptr %r139, ptr @.str_2)
  %r141 = icmp ne i8 %r140, 0
  %r142 = xor i1 %r141, true
  store i64 0, ptr %r143
  br i1 %r142, label %if_t_33, label %if_e_34
if_t_33:
  %r144 = load ptr, ptr %r19
  %r145 = load ptr, ptr %r73
  %r146 = load ptr, ptr %r93
  %r147 = call ptr @bs_str_concat(ptr @.str_23, ptr %r146)
  call void @bs_inc_rc(ptr %r147)
  %r148 = ptrtoint ptr %r147 to i64
  %r149 = call ptr @bs_map_set_mut(ptr %r144, ptr %r145, i64 %r148)
  store ptr %r149, ptr %r19
  store i64 0, ptr %r143
  br label %if_x_35
if_e_34:
  br label %if_x_35
if_x_35:
  %r150 = load i64, ptr %r143
  store i64 %r150, ptr %r118
  br label %if_x_29
if_x_29:
  %r151 = load i64, ptr %r118
  store i64 %r151, ptr %r104
  br label %if_x_26
if_x_26:
  %r152 = load i64, ptr %r104
  %r153 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r153)
  %r154 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r154)
  %r155 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r155)
  %r156 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r156)
  store i64 %r152, ptr %r87
  br label %if_x_23
if_e_22:
  %r157 = load ptr, ptr %r83
  %r158 = call ptr @bs_str_replace(ptr %r157, ptr @.str_3, ptr @.str_2)
  %r159 = call ptr @bs_str_trim(ptr %r158)
  store ptr %r159, ptr %r160
  %r162 = load ptr, ptr %r160
  %r163 = call i8 @bs_str_ends_with(ptr %r162, ptr @.str_24)
  %r164 = icmp ne i8 %r163, 0
  store i1 %r164, ptr %r161
  br i1 %r164, label %sc_rhs_36, label %sc_end_37
sc_rhs_36:
  %r166 = load ptr, ptr %r160
  %r167 = call i8 @bs_str_starts_with(ptr %r166, ptr @.str_25)
  %r168 = icmp ne i8 %r167, 0
  store i1 %r168, ptr %r165
  br i1 %r168, label %sc_end_39, label %sc_rhs_38
sc_rhs_38:
  %r169 = load ptr, ptr %r160
  %r170 = call i8 @bs_str_starts_with(ptr %r169, ptr @.str_26)
  %r171 = icmp ne i8 %r170, 0
  store i1 %r171, ptr %r165
  br label %sc_end_39
sc_end_39:
  %r172 = load i1, ptr %r165
  store i1 %r172, ptr %r161
  br label %sc_end_37
sc_end_37:
  %r173 = load i1, ptr %r161
  store i64 0, ptr %r174
  br i1 %r173, label %if_t_40, label %if_e_41
if_t_40:
  %r175 = load ptr, ptr %r19
  %r176 = load ptr, ptr %r73
  %r177 = load ptr, ptr %r160
  %r178 = call ptr @bs_str_concat(ptr @.str_19, ptr %r177)
  %r179 = call ptr @bs_str_concat(ptr %r178, ptr @.str_9)
  call void @bs_inc_rc(ptr %r179)
  %r180 = ptrtoint ptr %r179 to i64
  %r181 = call ptr @bs_map_set_mut(ptr %r175, ptr %r176, i64 %r180)
  store ptr %r181, ptr %r19
  store i64 0, ptr %r174
  br label %if_x_42
if_e_41:
  %r184 = load ptr, ptr %r160
  %r185 = call i8 @bs_str_starts_with(ptr %r184, ptr @.str_25)
  %r186 = icmp ne i8 %r185, 0
  store i1 %r186, ptr %r183
  br i1 %r186, label %sc_end_44, label %sc_rhs_43
sc_rhs_43:
  %r187 = load ptr, ptr %r160
  %r188 = call i8 @bs_str_starts_with(ptr %r187, ptr @.str_26)
  %r189 = icmp ne i8 %r188, 0
  store i1 %r189, ptr %r183
  br label %sc_end_44
sc_end_44:
  %r190 = load i1, ptr %r183
  store i1 %r190, ptr %r182
  br i1 %r190, label %sc_end_46, label %sc_rhs_45
sc_rhs_45:
  %r191 = load ptr, ptr %r160
  %r192 = call i8 @bs_str_starts_with(ptr %r191, ptr @.str_27)
  %r193 = icmp ne i8 %r192, 0
  store i1 %r193, ptr %r182
  br label %sc_end_46
sc_end_46:
  %r194 = load i1, ptr %r182
  store i64 0, ptr %r195
  br i1 %r194, label %if_t_47, label %if_e_48
if_t_47:
  %r196 = load ptr, ptr %r19
  %r197 = load ptr, ptr %r73
  %r198 = load ptr, ptr %r160
  %r199 = call ptr @bs_str_concat(ptr @.str_22, ptr %r198)
  %r200 = call ptr @bs_str_concat(ptr %r199, ptr @.str_9)
  call void @bs_inc_rc(ptr %r200)
  %r201 = ptrtoint ptr %r200 to i64
  %r202 = call ptr @bs_map_set_mut(ptr %r196, ptr %r197, i64 %r201)
  store ptr %r202, ptr %r19
  store i64 0, ptr %r195
  br label %if_x_49
if_e_48:
  %r203 = load ptr, ptr %r160
  %r204 = call i8 @bs_str_eq(ptr %r203, ptr @.str_2)
  %r205 = icmp ne i8 %r204, 0
  %r206 = xor i1 %r205, true
  store i64 0, ptr %r207
  br i1 %r206, label %if_t_50, label %if_e_51
if_t_50:
  %r208 = load ptr, ptr %r19
  %r209 = load ptr, ptr %r73
  %r210 = load ptr, ptr %r160
  %r211 = call ptr @bs_str_concat(ptr @.str_23, ptr %r210)
  call void @bs_inc_rc(ptr %r211)
  %r212 = ptrtoint ptr %r211 to i64
  %r213 = call ptr @bs_map_set_mut(ptr %r208, ptr %r209, i64 %r212)
  store ptr %r213, ptr %r19
  store i64 0, ptr %r207
  br label %if_x_52
if_e_51:
  br label %if_x_52
if_x_52:
  %r214 = load i64, ptr %r207
  store i64 %r214, ptr %r195
  br label %if_x_49
if_x_49:
  %r215 = load i64, ptr %r195
  store i64 %r215, ptr %r174
  br label %if_x_42
if_x_42:
  %r216 = load i64, ptr %r174
  %r217 = load ptr, ptr %r160
  call void @bs_dec_rc(ptr %r217)
  store i64 %r216, ptr %r87
  br label %if_x_23
if_x_23:
  %r218 = load i64, ptr %r87
  %r219 = load ptr, ptr %r83
  call void @bs_dec_rc(ptr %r219)
  %r220 = load ptr, ptr %r73
  call void @bs_dec_rc(ptr %r220)
  store i64 %r218, ptr %r68
  br label %if_x_20
if_e_19:
  br label %if_x_20
if_x_20:
  %r221 = load i64, ptr %r68
  br label %f_s_3
if_e_16:
  br label %if_x_17
if_x_17:
  %r222 = load i64, ptr %r62
  %r223 = load ptr, ptr %r37
  %r224 = call i8 @bs_str_starts_with(ptr %r223, ptr @.str_28)
  %r225 = icmp ne i8 %r224, 0
  store i64 0, ptr %r226
  br i1 %r225, label %if_t_53, label %if_e_54
if_t_53:
  %r227 = load ptr, ptr %r37
  %r228 = call ptr @bs_str_replace(ptr %r227, ptr @.str_28, ptr @.str_2)
  %r229 = call ptr @bs_str_replace(ptr %r228, ptr @.str_3, ptr @.str_2)
  %r230 = call ptr @bs_str_trim(ptr %r229)
  store ptr %r230, ptr %r2
  store i64 0, ptr %r226
  br label %if_x_55
if_e_54:
  %r231 = load ptr, ptr %r37
  %r232 = call i8 @bs_str_starts_with(ptr %r231, ptr @.str_29)
  %r233 = icmp ne i8 %r232, 0
  store i64 0, ptr %r234
  br i1 %r233, label %if_t_56, label %if_e_57
if_t_56:
  %r235 = load ptr, ptr %r37
  %r236 = call ptr @bs_str_replace(ptr %r235, ptr @.str_29, ptr @.str_2)
  %r237 = call ptr @bs_str_replace(ptr %r236, ptr @.str_3, ptr @.str_2)
  %r238 = call ptr @bs_str_trim(ptr %r237)
  store ptr %r238, ptr %r3
  store i64 0, ptr %r234
  br label %if_x_58
if_e_57:
  %r239 = load ptr, ptr %r37
  %r240 = call i8 @bs_str_starts_with(ptr %r239, ptr @.str_30)
  %r241 = icmp ne i8 %r240, 0
  store i64 0, ptr %r242
  br i1 %r241, label %if_t_59, label %if_e_60
if_t_59:
  %r243 = load ptr, ptr %r37
  %r244 = call ptr @bs_str_replace(ptr %r243, ptr @.str_30, ptr @.str_2)
  %r245 = call ptr @bs_str_replace(ptr %r244, ptr @.str_3, ptr @.str_2)
  %r246 = call ptr @bs_str_trim(ptr %r245)
  store ptr %r246, ptr %r4
  store i64 0, ptr %r242
  br label %if_x_61
if_e_60:
  %r247 = load ptr, ptr %r37
  %r248 = call i8 @bs_str_eq(ptr %r247, ptr @.str_31)
  %r249 = icmp ne i8 %r248, 0
  store i64 0, ptr %r250
  br i1 %r249, label %if_t_62, label %if_e_63
if_t_62:
  store i1 true, ptr %r5
  store i64 0, ptr %r250
  br label %if_x_64
if_e_63:
  %r251 = load ptr, ptr %r37
  %r252 = call i8 @bs_str_eq(ptr %r251, ptr @.str_32)
  %r253 = icmp ne i8 %r252, 0
  store i64 0, ptr %r254
  br i1 %r253, label %if_t_65, label %if_e_66
if_t_65:
  store i1 true, ptr %r6
  store i64 0, ptr %r254
  br label %if_x_67
if_e_66:
  %r255 = load ptr, ptr %r37
  %r256 = call i8 @bs_str_eq(ptr %r255, ptr @.str_33)
  %r257 = icmp ne i8 %r256, 0
  store i64 0, ptr %r258
  br i1 %r257, label %if_t_68, label %if_e_69
if_t_68:
  store i1 true, ptr %r7
  store i64 0, ptr %r258
  br label %if_x_70
if_e_69:
  %r260 = load ptr, ptr %r20
  %r261 = call i8 @bs_str_eq(ptr %r260, ptr @.str_34)
  %r262 = icmp ne i8 %r261, 0
  store i1 %r262, ptr %r259
  br i1 %r262, label %sc_rhs_71, label %sc_end_72
sc_rhs_71:
  %r263 = load ptr, ptr %r37
  %r264 = call i8 @bs_str_starts_with(ptr %r263, ptr @.str_35)
  %r265 = icmp ne i8 %r264, 0
  store i1 %r265, ptr %r259
  br label %sc_end_72
sc_end_72:
  %r266 = load i1, ptr %r259
  store i64 0, ptr %r267
  br i1 %r266, label %if_t_73, label %if_e_74
if_t_73:
  %r268 = load ptr, ptr %r37
  %r269 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r268)
  store ptr %r269, ptr %r9
  store i64 0, ptr %r267
  br label %if_x_75
if_e_74:
  %r271 = load ptr, ptr %r20
  %r272 = call i8 @bs_str_eq(ptr %r271, ptr @.str_34)
  %r273 = icmp ne i8 %r272, 0
  store i1 %r273, ptr %r270
  br i1 %r273, label %sc_rhs_76, label %sc_end_77
sc_rhs_76:
  %r274 = load ptr, ptr %r37
  %r275 = call i8 @bs_str_starts_with(ptr %r274, ptr @.str_36)
  %r276 = icmp ne i8 %r275, 0
  store i1 %r276, ptr %r270
  br label %sc_end_77
sc_end_77:
  %r277 = load i1, ptr %r270
  store i64 0, ptr %r278
  br i1 %r277, label %if_t_78, label %if_e_79
if_t_78:
  %r279 = load ptr, ptr %r37
  %r280 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r279)
  store ptr %r280, ptr %r11
  store i64 0, ptr %r278
  br label %if_x_80
if_e_79:
  %r281 = load ptr, ptr %r37
  %r282 = call i8 @bs_str_starts_with(ptr %r281, ptr @.str_37)
  %r283 = icmp ne i8 %r282, 0
  store i64 0, ptr %r284
  br i1 %r283, label %if_t_81, label %if_e_82
if_t_81:
  %r285 = load ptr, ptr %r37
  %r286 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r285)
  store ptr %r286, ptr %r13
  store i64 0, ptr %r284
  br label %if_x_83
if_e_82:
  %r287 = load ptr, ptr %r37
  %r288 = call i8 @bs_str_starts_with(ptr %r287, ptr @.str_38)
  %r289 = icmp ne i8 %r288, 0
  store i64 0, ptr %r290
  br i1 %r289, label %if_t_84, label %if_e_85
if_t_84:
  %r291 = load ptr, ptr %r37
  %r292 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r291)
  store ptr %r292, ptr %r15
  store i64 0, ptr %r290
  br label %if_x_86
if_e_85:
  %r293 = load ptr, ptr %r37
  %r294 = call i8 @bs_str_starts_with(ptr %r293, ptr @.str_39)
  %r295 = icmp ne i8 %r294, 0
  store i64 0, ptr %r296
  br i1 %r295, label %if_t_87, label %if_e_88
if_t_87:
  %r297 = load ptr, ptr %r37
  %r298 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r297)
  store ptr %r298, ptr %r17
  store i64 0, ptr %r296
  br label %if_x_89
if_e_88:
  br label %if_x_89
if_x_89:
  %r299 = load i64, ptr %r296
  store i64 %r299, ptr %r290
  br label %if_x_86
if_x_86:
  %r300 = load i64, ptr %r290
  store i64 %r300, ptr %r284
  br label %if_x_83
if_x_83:
  %r301 = load i64, ptr %r284
  store i64 %r301, ptr %r278
  br label %if_x_80
if_x_80:
  %r302 = load i64, ptr %r278
  store i64 %r302, ptr %r267
  br label %if_x_75
if_x_75:
  %r303 = load i64, ptr %r267
  store i64 %r303, ptr %r258
  br label %if_x_70
if_x_70:
  %r304 = load i64, ptr %r258
  store i64 %r304, ptr %r254
  br label %if_x_67
if_x_67:
  %r305 = load i64, ptr %r254
  store i64 %r305, ptr %r250
  br label %if_x_64
if_x_64:
  %r306 = load i64, ptr %r250
  store i64 %r306, ptr %r242
  br label %if_x_61
if_x_61:
  %r307 = load i64, ptr %r242
  store i64 %r307, ptr %r234
  br label %if_x_58
if_x_58:
  %r308 = load i64, ptr %r234
  store i64 %r308, ptr %r226
  br label %if_x_55
if_x_55:
  %r309 = load i64, ptr %r226
  %r310 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r310)
  br label %f_s_3
f_s_3:
  %r311 = add i64 %r30, 1
  store i64 %r311, ptr %r28
  br label %f_c_1
f_e_4:
  %r312 = call ptr @bs_alloc(i32 6, i32 12, i64 96)
  %r313 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r313)
  %r314 = getelementptr inbounds i8, ptr %r312, i64 16
  store ptr %r313, ptr %r314
  %r315 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r315)
  %r316 = getelementptr inbounds i8, ptr %r312, i64 24
  store ptr %r315, ptr %r316
  %r317 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r317)
  %r318 = getelementptr inbounds i8, ptr %r312, i64 32
  store ptr %r317, ptr %r318
  %r319 = load i1, ptr %r5
  %r320 = getelementptr inbounds i8, ptr %r312, i64 40
  store i1 %r319, ptr %r320
  %r321 = load i1, ptr %r6
  %r322 = getelementptr inbounds i8, ptr %r312, i64 48
  store i1 %r321, ptr %r322
  %r323 = load i1, ptr %r7
  %r324 = getelementptr inbounds i8, ptr %r312, i64 56
  store i1 %r323, ptr %r324
  %r325 = load ptr, ptr %r9
  call void @bs_inc_rc(ptr %r325)
  %r326 = getelementptr inbounds i8, ptr %r312, i64 64
  store ptr %r325, ptr %r326
  %r327 = load ptr, ptr %r11
  call void @bs_inc_rc(ptr %r327)
  %r328 = getelementptr inbounds i8, ptr %r312, i64 72
  store ptr %r327, ptr %r328
  %r329 = load ptr, ptr %r13
  call void @bs_inc_rc(ptr %r329)
  %r330 = getelementptr inbounds i8, ptr %r312, i64 80
  store ptr %r329, ptr %r330
  %r331 = load ptr, ptr %r15
  call void @bs_inc_rc(ptr %r331)
  %r332 = getelementptr inbounds i8, ptr %r312, i64 88
  store ptr %r331, ptr %r332
  %r333 = load ptr, ptr %r17
  call void @bs_inc_rc(ptr %r333)
  %r334 = getelementptr inbounds i8, ptr %r312, i64 96
  store ptr %r333, ptr %r334
  %r335 = load ptr, ptr %r19
  call void @bs_inc_rc(ptr %r335)
  %r336 = getelementptr inbounds i8, ptr %r312, i64 104
  store ptr %r335, ptr %r336
  %r337 = load ptr, ptr %r19
  %r338 = icmp ne ptr %r337, %r312
  br i1 %r338, label %arc_d_90, label %arc_s_91
arc_d_90:
  call void @bs_dec_rc(ptr %r337)
  br label %arc_s_91
arc_s_91:
  %r339 = load ptr, ptr %r17
  %r340 = icmp ne ptr %r339, %r312
  br i1 %r340, label %arc_d_92, label %arc_s_93
arc_d_92:
  call void @bs_dec_rc(ptr %r339)
  br label %arc_s_93
arc_s_93:
  %r341 = load ptr, ptr %r15
  %r342 = icmp ne ptr %r341, %r312
  br i1 %r342, label %arc_d_94, label %arc_s_95
arc_d_94:
  call void @bs_dec_rc(ptr %r341)
  br label %arc_s_95
arc_s_95:
  %r343 = load ptr, ptr %r13
  %r344 = icmp ne ptr %r343, %r312
  br i1 %r344, label %arc_d_96, label %arc_s_97
arc_d_96:
  call void @bs_dec_rc(ptr %r343)
  br label %arc_s_97
arc_s_97:
  %r345 = load ptr, ptr %r11
  %r346 = icmp ne ptr %r345, %r312
  br i1 %r346, label %arc_d_98, label %arc_s_99
arc_d_98:
  call void @bs_dec_rc(ptr %r345)
  br label %arc_s_99
arc_s_99:
  %r347 = load ptr, ptr %r9
  %r348 = icmp ne ptr %r347, %r312
  br i1 %r348, label %arc_d_100, label %arc_s_101
arc_d_100:
  call void @bs_dec_rc(ptr %r347)
  br label %arc_s_101
arc_s_101:
  ret ptr %r312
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
  %r5 = call i8 @bs_str_eq(ptr %r3, ptr @.str_40)
  %r6 = icmp ne i8 %r5, 0
  br i1 %r6, label %m_arm_2, label %m_next_3
m_arm_2:
  %r7 = load ptr, ptr %r1
  %r8 = getelementptr inbounds i8, ptr %r7, i64 40
  %r9 = load i1, ptr %r8
  %r10 = zext i1 %r9 to i64
  store i64 %r10, ptr %r4
  br label %m_end_1
m_next_3:
  %r11 = call i8 @bs_str_eq(ptr %r3, ptr @.str_41)
  %r12 = icmp ne i8 %r11, 0
  br i1 %r12, label %m_arm_4, label %m_next_5
m_arm_4:
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 48
  %r15 = load i1, ptr %r14
  %r16 = zext i1 %r15 to i64
  store i64 %r16, ptr %r4
  br label %m_end_1
m_next_5:
  %r17 = call i8 @bs_str_eq(ptr %r3, ptr @.str_42)
  %r18 = icmp ne i8 %r17, 0
  br i1 %r18, label %m_arm_6, label %m_next_7
m_arm_6:
  %r19 = load ptr, ptr %r1
  %r20 = getelementptr inbounds i8, ptr %r19, i64 56
  %r21 = load i1, ptr %r20
  %r22 = zext i1 %r21 to i64
  store i64 %r22, ptr %r4
  br label %m_end_1
m_next_7:
  %r23 = call i8 @bs_str_eq(ptr %r3, ptr @.str_43)
  %r24 = icmp ne i8 %r23, 0
  br i1 %r24, label %m_arm_8, label %m_next_9
m_arm_8:
  %r26 = load ptr, ptr %r1
  %r27 = getelementptr inbounds i8, ptr %r26, i64 64
  %r28 = load ptr, ptr %r27
  %r29 = getelementptr inbounds i8, ptr %r28, i64 12
  %r30 = load i32, ptr %r29
  %r31 = zext i32 %r30 to i64
  %r32 = icmp sgt i64 %r31, 0
  store i1 %r32, ptr %r25
  br i1 %r32, label %sc_end_11, label %sc_rhs_10
sc_rhs_10:
  %r33 = load ptr, ptr %r1
  %r34 = getelementptr inbounds i8, ptr %r33, i64 72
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
  %r42 = call i8 @bs_str_eq(ptr %r3, ptr @.str_44)
  %r43 = icmp ne i8 %r42, 0
  br i1 %r43, label %m_arm_12, label %m_next_13
m_arm_12:
  %r44 = load ptr, ptr %r1
  %r45 = getelementptr inbounds i8, ptr %r44, i64 88
  %r46 = load ptr, ptr %r45
  %r47 = getelementptr inbounds i8, ptr %r46, i64 12
  %r48 = load i32, ptr %r47
  %r49 = zext i32 %r48 to i64
  %r50 = icmp sgt i64 %r49, 0
  %r51 = zext i1 %r50 to i64
  store i64 %r51, ptr %r4
  br label %m_end_1
m_next_13:
  %r52 = call i8 @bs_str_eq(ptr %r3, ptr @.str_45)
  %r53 = icmp ne i8 %r52, 0
  br i1 %r53, label %m_arm_14, label %m_next_15
m_arm_14:
  %r54 = load ptr, ptr %r1
  %r55 = getelementptr inbounds i8, ptr %r54, i64 80
  %r56 = load ptr, ptr %r55
  %r57 = getelementptr inbounds i8, ptr %r56, i64 12
  %r58 = load i32, ptr %r57
  %r59 = zext i32 %r58 to i64
  %r60 = icmp sgt i64 %r59, 0
  %r61 = zext i1 %r60 to i64
  store i64 %r61, ptr %r4
  br label %m_end_1
m_next_15:
  %r62 = call i8 @bs_str_eq(ptr %r3, ptr @.str_46)
  %r63 = icmp ne i8 %r62, 0
  br i1 %r63, label %m_arm_16, label %m_next_17
m_arm_16:
  %r64 = load ptr, ptr %r1
  %r65 = getelementptr inbounds i8, ptr %r64, i64 96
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

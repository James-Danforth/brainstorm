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
declare ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr)
declare ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr, ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_definition_resp(ptr, ptr, ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_extract_verifies(ptr, ptr)
declare i64 @bs_fn_core_lsp_bs_lsp_find_sym_line(ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_policy_ll(ptr)
declare ptr @bs_fn_core_editor_bs_format_bs_source(ptr)
declare ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr)
declare ptr @bs_fn_boundaries_main_bs_join_path(ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_diagnostics_notif(ptr, ptr, ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_word_at(ptr, i64, i64)
declare ptr @bs_fn_core_parser_bs_parse_module_summary(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_compress(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_hover_resp(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_core_bs()
declare ptr @bs_fn_core_editor_bs_splice_rm(ptr, ptr)
declare ptr @bs_fn_core_lexer_bs_tokenize(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr)
declare i1 @bs_fn_core_editor_bs_src_contains_ident(ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_initialize_resp(ptr)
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
declare ptr @bs_fn_core_lsp_bs_lsp_frame(ptr)
declare i1 @bs_fn_core_editor_bs_is_ident_byte(i64)
declare ptr @bs_fn_core_lsp_bs_lsp_document_symbols_resp(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_rename_in_source(ptr, ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr)
declare ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr)
declare ptr @bs_fn_core_editor_bs_auto_imports_for(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_main_bs()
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
declare ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr)

@.str_1 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" [pure]\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c", \00" }, align 8
@.str_3 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c" [boundary: \00" }, align 8
@.str_4 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"]\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"  [todo]\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"  \00" }, align 8
@.str_8 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8

define ptr @bs_fn_core_graph_bs_render_module_map(ptr %arg_m) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r7 = alloca i64
  %r17 = alloca ptr
  %r30 = alloca ptr
  %r43 = alloca i64
  %r44 = alloca ptr
  %r53 = alloca i64
  %r58 = alloca ptr
  store ptr %arg_m, ptr %r1
  %r2 = call ptr @bs_list_alloc(i64 0)
  store ptr %r2, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds i8, ptr %r4, i64 24
  %r6 = load i1, ptr %r5
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 16
  %r10 = load ptr, ptr %r9
  %r11 = call ptr @bs_str_concat(ptr %r10, ptr @.str_1)
  %r12 = ptrtoint ptr %r11 to i64
  store i64 %r12, ptr %r7
  br label %if_x_3
if_e_2:
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 32
  %r15 = load ptr, ptr %r14
  %r16 = call ptr @bs_list_join(ptr %r15, ptr @.str_2)
  store ptr %r16, ptr %r17
  %r18 = load ptr, ptr %r1
  %r19 = getelementptr inbounds i8, ptr %r18, i64 16
  %r20 = load ptr, ptr %r19
  %r21 = call ptr @bs_str_concat(ptr %r20, ptr @.str_3)
  %r22 = load ptr, ptr %r17
  %r23 = call ptr @bs_str_concat(ptr %r21, ptr %r22)
  %r24 = call ptr @bs_str_concat(ptr %r23, ptr @.str_4)
  %r25 = load ptr, ptr %r17
  %r26 = icmp ne ptr %r25, %r24
  br i1 %r26, label %arc_d_4, label %arc_s_5
arc_d_4:
  call void @bs_dec_rc(ptr %r25)
  br label %arc_s_5
arc_s_5:
  %r27 = ptrtoint ptr %r24 to i64
  store i64 %r27, ptr %r7
  br label %if_x_3
if_x_3:
  %r28 = load i64, ptr %r7
  %r29 = inttoptr i64 %r28 to ptr
  store ptr %r29, ptr %r30
  call void @bs_inc_rc(ptr %r29)
  %r31 = load ptr, ptr %r3
  %r32 = load ptr, ptr %r30
  call void @bs_inc_rc(ptr %r32)
  %r33 = ptrtoint ptr %r32 to i64
  %r34 = call ptr @bs_list_push(ptr %r31, i64 %r33)
  store ptr %r34, ptr %r3
  %r35 = load ptr, ptr %r1
  %r36 = getelementptr inbounds i8, ptr %r35, i64 48
  %r37 = load ptr, ptr %r36
  %r38 = getelementptr inbounds i8, ptr %r37, i64 12
  %r39 = load i32, ptr %r38
  %r40 = zext i32 %r39 to i64
  %r41 = getelementptr inbounds i8, ptr %r37, i64 24
  %r42 = load ptr, ptr %r41
  store i64 0, ptr %r43
  br label %f_c_6
f_c_6:
  %r45 = load i64, ptr %r43
  %r46 = icmp slt i64 %r45, %r40
  br i1 %r46, label %f_b_7, label %f_e_9
f_b_7:
  %r47 = getelementptr inbounds i64, ptr %r42, i64 %r45
  %r48 = load i64, ptr %r47
  %r49 = inttoptr i64 %r48 to ptr
  store ptr %r49, ptr %r44
  %r50 = load ptr, ptr %r44
  %r51 = getelementptr inbounds i8, ptr %r50, i64 48
  %r52 = load i1, ptr %r51
  store i64 0, ptr %r53
  br i1 %r52, label %if_t_10, label %if_e_11
if_t_10:
  %r54 = ptrtoint ptr @.str_5 to i64
  store i64 %r54, ptr %r53
  br label %if_x_12
if_e_11:
  %r55 = ptrtoint ptr @.str_6 to i64
  store i64 %r55, ptr %r53
  br label %if_x_12
if_x_12:
  %r56 = load i64, ptr %r53
  %r57 = inttoptr i64 %r56 to ptr
  store ptr %r57, ptr %r58
  call void @bs_inc_rc(ptr %r57)
  %r59 = load ptr, ptr %r3
  %r60 = load ptr, ptr %r44
  %r61 = getelementptr inbounds i8, ptr %r60, i64 40
  %r62 = load ptr, ptr %r61
  %r63 = call ptr @bs_str_concat(ptr @.str_7, ptr %r62)
  %r64 = load ptr, ptr %r58
  %r65 = call ptr @bs_str_concat(ptr %r63, ptr %r64)
  call void @bs_inc_rc(ptr %r65)
  %r66 = ptrtoint ptr %r65 to i64
  %r67 = call ptr @bs_list_push(ptr %r59, i64 %r66)
  store ptr %r67, ptr %r3
  %r68 = load ptr, ptr %r58
  call void @bs_dec_rc(ptr %r68)
  br label %f_s_8
f_s_8:
  %r69 = add i64 %r45, 1
  store i64 %r69, ptr %r43
  br label %f_c_6
f_e_9:
  %r70 = load ptr, ptr %r3
  %r71 = call ptr @bs_list_join(ptr %r70, ptr @.str_8)
  %r72 = load ptr, ptr %r30
  %r73 = icmp ne ptr %r72, %r71
  br i1 %r73, label %arc_d_13, label %arc_s_14
arc_d_13:
  call void @bs_dec_rc(ptr %r72)
  br label %arc_s_14
arc_s_14:
  %r74 = load ptr, ptr %r3
  %r75 = icmp ne ptr %r74, %r71
  br i1 %r75, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r74)
  br label %arc_s_16
arc_s_16:
  ret ptr %r71

}

define ptr @bs_fn_core_graph_bs_render_project_map(ptr %arg_mods) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r10 = alloca i64
  %r11 = alloca ptr
  store ptr %arg_mods, ptr %r1
  %r2 = call ptr @bs_list_alloc(i64 0)
  store ptr %r2, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds i8, ptr %r4, i64 12
  %r6 = load i32, ptr %r5
  %r7 = zext i32 %r6 to i64
  %r8 = getelementptr inbounds i8, ptr %r4, i64 24
  %r9 = load ptr, ptr %r8
  store i64 0, ptr %r10
  br label %f_c_1
f_c_1:
  %r12 = load i64, ptr %r10
  %r13 = icmp slt i64 %r12, %r7
  br i1 %r13, label %f_b_2, label %f_e_4
f_b_2:
  %r14 = getelementptr inbounds i64, ptr %r9, i64 %r12
  %r15 = load i64, ptr %r14
  %r16 = inttoptr i64 %r15 to ptr
  store ptr %r16, ptr %r11
  %r17 = load ptr, ptr %r3
  %r18 = load ptr, ptr %r11
  %r19 = call ptr @bs_fn_core_graph_bs_render_module_map(ptr %r18)
  call void @bs_inc_rc(ptr %r19)
  %r20 = ptrtoint ptr %r19 to i64
  %r21 = call ptr @bs_list_push(ptr %r17, i64 %r20)
  store ptr %r21, ptr %r3
  br label %f_s_3
f_s_3:
  %r22 = add i64 %r12, 1
  store i64 %r22, ptr %r10
  br label %f_c_1
f_e_4:
  %r23 = load ptr, ptr %r3
  %r24 = call ptr @bs_list_join(ptr %r23, ptr @.str_8)
  %r25 = load ptr, ptr %r3
  %r26 = icmp ne ptr %r25, %r24
  br i1 %r26, label %arc_d_5, label %arc_s_6
arc_d_5:
  call void @bs_dec_rc(ptr %r25)
  br label %arc_s_6
arc_s_6:
  ret ptr %r24

}

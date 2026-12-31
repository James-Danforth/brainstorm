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
declare ptr @bs_fn_core_graph_bs_render_module_map(ptr)
declare ptr @bs_fn_core_editor_bs_splice_rm(ptr, ptr)
declare ptr @bs_fn_core_lexer_bs_tokenize(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr)
declare i1 @bs_fn_core_editor_bs_src_contains_ident(ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_initialize_resp(ptr)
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
declare ptr @bs_fn_core_graph_bs_render_project_map(ptr)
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

@.str_1 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"boundary\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"allow\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"use\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"pub\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"type\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"enum\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"fn\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"example\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"given\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"let\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"mut\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"if\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"else\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"match\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"for\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"in\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"while\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"break\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"continue\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"return\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"with\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"true\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"false\00" }, align 8

define ptr @bs_fn_core_tokens_bs_keyword_kind(ptr %arg_word) {
entry:
  %r1 = alloca ptr
  %r3 = alloca i64
  store ptr %arg_word, ptr %r1
  %r2 = load ptr, ptr %r1
  store i64 0, ptr %r3
  %r4 = call i8 @bs_str_eq(ptr %r2, ptr @.str_1)
  %r5 = icmp ne i8 %r4, 0
  br i1 %r5, label %m_arm_2, label %m_next_3
m_arm_2:
  %r6 = call ptr @bs_alloc(i32 7, i32 38, i64 16)
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  store i64 38, ptr %r7
  %r8 = ptrtoint ptr %r6 to i64
  store i64 %r8, ptr %r3
  br label %m_end_1
m_next_3:
  %r9 = call i8 @bs_str_eq(ptr %r2, ptr @.str_2)
  %r10 = icmp ne i8 %r9, 0
  br i1 %r10, label %m_arm_4, label %m_next_5
m_arm_4:
  %r11 = call ptr @bs_alloc(i32 7, i32 39, i64 16)
  %r12 = getelementptr inbounds i8, ptr %r11, i64 16
  store i64 39, ptr %r12
  %r13 = ptrtoint ptr %r11 to i64
  store i64 %r13, ptr %r3
  br label %m_end_1
m_next_5:
  %r14 = call i8 @bs_str_eq(ptr %r2, ptr @.str_3)
  %r15 = icmp ne i8 %r14, 0
  br i1 %r15, label %m_arm_6, label %m_next_7
m_arm_6:
  %r16 = call ptr @bs_alloc(i32 7, i32 40, i64 16)
  %r17 = getelementptr inbounds i8, ptr %r16, i64 16
  store i64 40, ptr %r17
  %r18 = ptrtoint ptr %r16 to i64
  store i64 %r18, ptr %r3
  br label %m_end_1
m_next_7:
  %r19 = call i8 @bs_str_eq(ptr %r2, ptr @.str_4)
  %r20 = icmp ne i8 %r19, 0
  br i1 %r20, label %m_arm_8, label %m_next_9
m_arm_8:
  %r21 = call ptr @bs_alloc(i32 7, i32 41, i64 16)
  %r22 = getelementptr inbounds i8, ptr %r21, i64 16
  store i64 41, ptr %r22
  %r23 = ptrtoint ptr %r21 to i64
  store i64 %r23, ptr %r3
  br label %m_end_1
m_next_9:
  %r24 = call i8 @bs_str_eq(ptr %r2, ptr @.str_5)
  %r25 = icmp ne i8 %r24, 0
  br i1 %r25, label %m_arm_10, label %m_next_11
m_arm_10:
  %r26 = call ptr @bs_alloc(i32 7, i32 42, i64 16)
  %r27 = getelementptr inbounds i8, ptr %r26, i64 16
  store i64 42, ptr %r27
  %r28 = ptrtoint ptr %r26 to i64
  store i64 %r28, ptr %r3
  br label %m_end_1
m_next_11:
  %r29 = call i8 @bs_str_eq(ptr %r2, ptr @.str_6)
  %r30 = icmp ne i8 %r29, 0
  br i1 %r30, label %m_arm_12, label %m_next_13
m_arm_12:
  %r31 = call ptr @bs_alloc(i32 7, i32 43, i64 16)
  %r32 = getelementptr inbounds i8, ptr %r31, i64 16
  store i64 43, ptr %r32
  %r33 = ptrtoint ptr %r31 to i64
  store i64 %r33, ptr %r3
  br label %m_end_1
m_next_13:
  %r34 = call i8 @bs_str_eq(ptr %r2, ptr @.str_7)
  %r35 = icmp ne i8 %r34, 0
  br i1 %r35, label %m_arm_14, label %m_next_15
m_arm_14:
  %r36 = call ptr @bs_alloc(i32 7, i32 44, i64 16)
  %r37 = getelementptr inbounds i8, ptr %r36, i64 16
  store i64 44, ptr %r37
  %r38 = ptrtoint ptr %r36 to i64
  store i64 %r38, ptr %r3
  br label %m_end_1
m_next_15:
  %r39 = call i8 @bs_str_eq(ptr %r2, ptr @.str_8)
  %r40 = icmp ne i8 %r39, 0
  br i1 %r40, label %m_arm_16, label %m_next_17
m_arm_16:
  %r41 = call ptr @bs_alloc(i32 7, i32 45, i64 16)
  %r42 = getelementptr inbounds i8, ptr %r41, i64 16
  store i64 45, ptr %r42
  %r43 = ptrtoint ptr %r41 to i64
  store i64 %r43, ptr %r3
  br label %m_end_1
m_next_17:
  %r44 = call i8 @bs_str_eq(ptr %r2, ptr @.str_9)
  %r45 = icmp ne i8 %r44, 0
  br i1 %r45, label %m_arm_18, label %m_next_19
m_arm_18:
  %r46 = call ptr @bs_alloc(i32 7, i32 46, i64 16)
  %r47 = getelementptr inbounds i8, ptr %r46, i64 16
  store i64 46, ptr %r47
  %r48 = ptrtoint ptr %r46 to i64
  store i64 %r48, ptr %r3
  br label %m_end_1
m_next_19:
  %r49 = call i8 @bs_str_eq(ptr %r2, ptr @.str_10)
  %r50 = icmp ne i8 %r49, 0
  br i1 %r50, label %m_arm_20, label %m_next_21
m_arm_20:
  %r51 = call ptr @bs_alloc(i32 7, i32 47, i64 16)
  %r52 = getelementptr inbounds i8, ptr %r51, i64 16
  store i64 47, ptr %r52
  %r53 = ptrtoint ptr %r51 to i64
  store i64 %r53, ptr %r3
  br label %m_end_1
m_next_21:
  %r54 = call i8 @bs_str_eq(ptr %r2, ptr @.str_11)
  %r55 = icmp ne i8 %r54, 0
  br i1 %r55, label %m_arm_22, label %m_next_23
m_arm_22:
  %r56 = call ptr @bs_alloc(i32 7, i32 48, i64 16)
  %r57 = getelementptr inbounds i8, ptr %r56, i64 16
  store i64 48, ptr %r57
  %r58 = ptrtoint ptr %r56 to i64
  store i64 %r58, ptr %r3
  br label %m_end_1
m_next_23:
  %r59 = call i8 @bs_str_eq(ptr %r2, ptr @.str_12)
  %r60 = icmp ne i8 %r59, 0
  br i1 %r60, label %m_arm_24, label %m_next_25
m_arm_24:
  %r61 = call ptr @bs_alloc(i32 7, i32 49, i64 16)
  %r62 = getelementptr inbounds i8, ptr %r61, i64 16
  store i64 49, ptr %r62
  %r63 = ptrtoint ptr %r61 to i64
  store i64 %r63, ptr %r3
  br label %m_end_1
m_next_25:
  %r64 = call i8 @bs_str_eq(ptr %r2, ptr @.str_13)
  %r65 = icmp ne i8 %r64, 0
  br i1 %r65, label %m_arm_26, label %m_next_27
m_arm_26:
  %r66 = call ptr @bs_alloc(i32 7, i32 50, i64 16)
  %r67 = getelementptr inbounds i8, ptr %r66, i64 16
  store i64 50, ptr %r67
  %r68 = ptrtoint ptr %r66 to i64
  store i64 %r68, ptr %r3
  br label %m_end_1
m_next_27:
  %r69 = call i8 @bs_str_eq(ptr %r2, ptr @.str_14)
  %r70 = icmp ne i8 %r69, 0
  br i1 %r70, label %m_arm_28, label %m_next_29
m_arm_28:
  %r71 = call ptr @bs_alloc(i32 7, i32 51, i64 16)
  %r72 = getelementptr inbounds i8, ptr %r71, i64 16
  store i64 51, ptr %r72
  %r73 = ptrtoint ptr %r71 to i64
  store i64 %r73, ptr %r3
  br label %m_end_1
m_next_29:
  %r74 = call i8 @bs_str_eq(ptr %r2, ptr @.str_15)
  %r75 = icmp ne i8 %r74, 0
  br i1 %r75, label %m_arm_30, label %m_next_31
m_arm_30:
  %r76 = call ptr @bs_alloc(i32 7, i32 52, i64 16)
  %r77 = getelementptr inbounds i8, ptr %r76, i64 16
  store i64 52, ptr %r77
  %r78 = ptrtoint ptr %r76 to i64
  store i64 %r78, ptr %r3
  br label %m_end_1
m_next_31:
  %r79 = call i8 @bs_str_eq(ptr %r2, ptr @.str_16)
  %r80 = icmp ne i8 %r79, 0
  br i1 %r80, label %m_arm_32, label %m_next_33
m_arm_32:
  %r81 = call ptr @bs_alloc(i32 7, i32 53, i64 16)
  %r82 = getelementptr inbounds i8, ptr %r81, i64 16
  store i64 53, ptr %r82
  %r83 = ptrtoint ptr %r81 to i64
  store i64 %r83, ptr %r3
  br label %m_end_1
m_next_33:
  %r84 = call i8 @bs_str_eq(ptr %r2, ptr @.str_17)
  %r85 = icmp ne i8 %r84, 0
  br i1 %r85, label %m_arm_34, label %m_next_35
m_arm_34:
  %r86 = call ptr @bs_alloc(i32 7, i32 54, i64 16)
  %r87 = getelementptr inbounds i8, ptr %r86, i64 16
  store i64 54, ptr %r87
  %r88 = ptrtoint ptr %r86 to i64
  store i64 %r88, ptr %r3
  br label %m_end_1
m_next_35:
  %r89 = call i8 @bs_str_eq(ptr %r2, ptr @.str_18)
  %r90 = icmp ne i8 %r89, 0
  br i1 %r90, label %m_arm_36, label %m_next_37
m_arm_36:
  %r91 = call ptr @bs_alloc(i32 7, i32 55, i64 16)
  %r92 = getelementptr inbounds i8, ptr %r91, i64 16
  store i64 55, ptr %r92
  %r93 = ptrtoint ptr %r91 to i64
  store i64 %r93, ptr %r3
  br label %m_end_1
m_next_37:
  %r94 = call i8 @bs_str_eq(ptr %r2, ptr @.str_19)
  %r95 = icmp ne i8 %r94, 0
  br i1 %r95, label %m_arm_38, label %m_next_39
m_arm_38:
  %r96 = call ptr @bs_alloc(i32 7, i32 56, i64 16)
  %r97 = getelementptr inbounds i8, ptr %r96, i64 16
  store i64 56, ptr %r97
  %r98 = ptrtoint ptr %r96 to i64
  store i64 %r98, ptr %r3
  br label %m_end_1
m_next_39:
  %r99 = call i8 @bs_str_eq(ptr %r2, ptr @.str_20)
  %r100 = icmp ne i8 %r99, 0
  br i1 %r100, label %m_arm_40, label %m_next_41
m_arm_40:
  %r101 = call ptr @bs_alloc(i32 7, i32 57, i64 16)
  %r102 = getelementptr inbounds i8, ptr %r101, i64 16
  store i64 57, ptr %r102
  %r103 = ptrtoint ptr %r101 to i64
  store i64 %r103, ptr %r3
  br label %m_end_1
m_next_41:
  %r104 = call i8 @bs_str_eq(ptr %r2, ptr @.str_21)
  %r105 = icmp ne i8 %r104, 0
  br i1 %r105, label %m_arm_42, label %m_next_43
m_arm_42:
  %r106 = call ptr @bs_alloc(i32 7, i32 58, i64 16)
  %r107 = getelementptr inbounds i8, ptr %r106, i64 16
  store i64 58, ptr %r107
  %r108 = ptrtoint ptr %r106 to i64
  store i64 %r108, ptr %r3
  br label %m_end_1
m_next_43:
  %r109 = call i8 @bs_str_eq(ptr %r2, ptr @.str_22)
  %r110 = icmp ne i8 %r109, 0
  br i1 %r110, label %m_arm_44, label %m_next_45
m_arm_44:
  %r111 = call ptr @bs_alloc(i32 7, i32 59, i64 16)
  %r112 = getelementptr inbounds i8, ptr %r111, i64 16
  store i64 59, ptr %r112
  %r113 = ptrtoint ptr %r111 to i64
  store i64 %r113, ptr %r3
  br label %m_end_1
m_next_45:
  %r114 = call i8 @bs_str_eq(ptr %r2, ptr @.str_23)
  %r115 = icmp ne i8 %r114, 0
  br i1 %r115, label %m_arm_46, label %m_next_47
m_arm_46:
  %r116 = call ptr @bs_alloc(i32 7, i32 60, i64 16)
  %r117 = getelementptr inbounds i8, ptr %r116, i64 16
  store i64 60, ptr %r117
  %r118 = ptrtoint ptr %r116 to i64
  store i64 %r118, ptr %r3
  br label %m_end_1
m_next_47:
  %r119 = call ptr @bs_alloc(i32 7, i32 61, i64 16)
  %r120 = getelementptr inbounds i8, ptr %r119, i64 16
  store i64 61, ptr %r120
  %r121 = ptrtoint ptr %r119 to i64
  store i64 %r121, ptr %r3
  br label %m_end_1
m_end_1:
  %r122 = load i64, ptr %r3
  %r123 = inttoptr i64 %r122 to ptr
  call void @bs_inc_rc(ptr %r123)
  ret ptr %r123

}

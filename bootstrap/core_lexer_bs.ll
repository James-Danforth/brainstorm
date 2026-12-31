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
declare ptr @bs_fn_core_editor_bs_rename_in_source(ptr, ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr)
declare ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr)
declare ptr @bs_fn_core_editor_bs_auto_imports_for(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_main_bs()
declare ptr @bs_fn_core_graph_bs_render_project_map(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_document_symbols_resp(ptr, ptr, ptr)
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
declare ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr, ptr)
declare i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_hover_text(ptr, ptr)
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_put(ptr, ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr)

@.str_1 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8

define ptr @bs_fn_core_lexer_bs_tokenize(ptr %arg_src) {
entry:
  %r1 = alloca ptr
  %r6 = alloca i64
  %r8 = alloca ptr
  %r9 = alloca i64
  %r10 = alloca i64
  %r11 = alloca i64
  %r21 = alloca i64
  %r22 = alloca i1
  %r23 = alloca i1
  %r32 = alloca i64
  %r40 = alloca i64
  %r58 = alloca i1
  %r59 = alloca i1
  %r76 = alloca i64
  %r77 = alloca i1
  %r94 = alloca i64
  %r96 = alloca i64
  %r98 = alloca i64
  %r112 = alloca i64
  %r113 = alloca i1
  %r121 = alloca i64
  %r129 = alloca i64
  %r143 = alloca ptr
  %r160 = alloca i64
  %r162 = alloca i64
  %r164 = alloca i64
  %r165 = alloca i1
  %r166 = alloca i1
  %r182 = alloca i1
  %r183 = alloca i1
  %r205 = alloca i64
  %r210 = alloca i1
  %r231 = alloca ptr
  %r233 = alloca i64
  %r242 = alloca ptr
  %r258 = alloca i64
  %r260 = alloca i64
  %r262 = alloca i64
  %r263 = alloca i1
  %r283 = alloca ptr
  %r286 = alloca ptr
  %r304 = alloca i64
  %r312 = alloca i64
  %r313 = alloca i1
  %r314 = alloca i1
  %r315 = alloca i1
  %r316 = alloca i1
  %r317 = alloca i1
  %r318 = alloca i1
  %r319 = alloca i1
  %r320 = alloca i1
  %r321 = alloca i1
  %r322 = alloca i1
  %r323 = alloca i1
  %r326 = alloca i1
  %r333 = alloca i1
  %r336 = alloca i1
  %r344 = alloca i1
  %r347 = alloca i1
  %r355 = alloca i1
  %r362 = alloca i1
  %r369 = alloca i1
  %r372 = alloca i1
  %r380 = alloca i1
  %r383 = alloca i1
  %r391 = alloca i1
  %r398 = alloca i1
  %r405 = alloca i1
  %r412 = alloca i1
  %r419 = alloca i1
  %r421 = alloca i64
  %r427 = alloca ptr
  %r452 = alloca ptr
  store ptr %arg_src, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds i8, ptr %r2, i64 12
  %r4 = load i32, ptr %r3
  %r5 = zext i32 %r4 to i64
  store i64 %r5, ptr %r6
  %r7 = call ptr @bs_list_alloc(i64 0)
  store ptr %r7, ptr %r8
  store i64 0, ptr %r9
  store i64 1, ptr %r10
  store i64 1, ptr %r11
  br label %w_c_1
w_c_1:
  %r12 = load i64, ptr %r9
  %r13 = load i64, ptr %r6
  %r14 = icmp slt i64 %r12, %r13
  br i1 %r14, label %w_b_2, label %w_e_3
w_b_2:
  %r15 = load ptr, ptr %r1
  %r16 = load i64, ptr %r9
  %r17 = add i64 %r16, 16
  %r18 = getelementptr inbounds i8, ptr %r15, i64 %r17
  %r19 = load i8, ptr %r18
  %r20 = zext i8 %r19 to i64
  store i64 %r20, ptr %r21
  %r24 = load i64, ptr %r21
  %r25 = icmp eq i64 %r24, 32
  store i1 %r25, ptr %r23
  br i1 %r25, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r26 = load i64, ptr %r21
  %r27 = icmp eq i64 %r26, 9
  store i1 %r27, ptr %r23
  br label %sc_end_5
sc_end_5:
  %r28 = load i1, ptr %r23
  store i1 %r28, ptr %r22
  br i1 %r28, label %sc_end_7, label %sc_rhs_6
sc_rhs_6:
  %r29 = load i64, ptr %r21
  %r30 = icmp eq i64 %r29, 13
  store i1 %r30, ptr %r22
  br label %sc_end_7
sc_end_7:
  %r31 = load i1, ptr %r22
  store i64 0, ptr %r32
  br i1 %r31, label %if_t_8, label %if_e_9
if_t_8:
  %r33 = load i64, ptr %r9
  %r34 = add i64 %r33, 1
  store i64 %r34, ptr %r9
  %r35 = load i64, ptr %r11
  %r36 = add i64 %r35, 1
  store i64 %r36, ptr %r11
  br label %w_c_1
if_e_9:
  br label %if_x_10
if_x_10:
  %r37 = load i64, ptr %r32
  %r38 = load i64, ptr %r21
  %r39 = icmp eq i64 %r38, 10
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_11, label %if_e_12
if_t_11:
  %r41 = load ptr, ptr %r8
  %r42 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r43 = call ptr @bs_alloc(i32 7, i32 66, i64 16)
  %r44 = getelementptr inbounds i8, ptr %r43, i64 16
  store i64 66, ptr %r44
  call void @bs_inc_rc(ptr %r43)
  %r45 = getelementptr inbounds i8, ptr %r42, i64 16
  store ptr %r43, ptr %r45
  call void @bs_inc_rc(ptr @.str_1)
  %r46 = getelementptr inbounds i8, ptr %r42, i64 24
  store ptr @.str_1, ptr %r46
  %r47 = load i64, ptr %r10
  %r48 = getelementptr inbounds i8, ptr %r42, i64 32
  store i64 %r47, ptr %r48
  %r49 = load i64, ptr %r11
  %r50 = getelementptr inbounds i8, ptr %r42, i64 40
  store i64 %r49, ptr %r50
  call void @bs_inc_rc(ptr %r42)
  %r51 = ptrtoint ptr %r42 to i64
  %r52 = call ptr @bs_list_push(ptr %r41, i64 %r51)
  store ptr %r52, ptr %r8
  %r53 = load i64, ptr %r9
  %r54 = add i64 %r53, 1
  store i64 %r54, ptr %r9
  %r55 = load i64, ptr %r10
  %r56 = add i64 %r55, 1
  store i64 %r56, ptr %r10
  store i64 1, ptr %r11
  br label %w_c_1
if_e_12:
  br label %if_x_13
if_x_13:
  %r57 = load i64, ptr %r40
  %r60 = load i64, ptr %r21
  %r61 = icmp eq i64 %r60, 47
  store i1 %r61, ptr %r59
  br i1 %r61, label %sc_rhs_14, label %sc_end_15
sc_rhs_14:
  %r62 = load i64, ptr %r9
  %r63 = add i64 %r62, 1
  %r64 = load i64, ptr %r6
  %r65 = icmp slt i64 %r63, %r64
  store i1 %r65, ptr %r59
  br label %sc_end_15
sc_end_15:
  %r66 = load i1, ptr %r59
  store i1 %r66, ptr %r58
  br i1 %r66, label %sc_rhs_16, label %sc_end_17
sc_rhs_16:
  %r67 = load ptr, ptr %r1
  %r68 = load i64, ptr %r9
  %r69 = add i64 %r68, 1
  %r70 = add i64 %r69, 16
  %r71 = getelementptr inbounds i8, ptr %r67, i64 %r70
  %r72 = load i8, ptr %r71
  %r73 = zext i8 %r72 to i64
  %r74 = icmp eq i64 %r73, 47
  store i1 %r74, ptr %r58
  br label %sc_end_17
sc_end_17:
  %r75 = load i1, ptr %r58
  store i64 0, ptr %r76
  br i1 %r75, label %if_t_18, label %if_e_19
if_t_18:
  br label %w_c_21
w_c_21:
  %r78 = load i64, ptr %r9
  %r79 = load i64, ptr %r6
  %r80 = icmp slt i64 %r78, %r79
  store i1 %r80, ptr %r77
  br i1 %r80, label %sc_rhs_24, label %sc_end_25
sc_rhs_24:
  %r81 = load ptr, ptr %r1
  %r82 = load i64, ptr %r9
  %r83 = add i64 %r82, 16
  %r84 = getelementptr inbounds i8, ptr %r81, i64 %r83
  %r85 = load i8, ptr %r84
  %r86 = zext i8 %r85 to i64
  %r87 = icmp ne i64 %r86, 10
  store i1 %r87, ptr %r77
  br label %sc_end_25
sc_end_25:
  %r88 = load i1, ptr %r77
  br i1 %r88, label %w_b_22, label %w_e_23
w_b_22:
  %r89 = load i64, ptr %r9
  %r90 = add i64 %r89, 1
  store i64 %r90, ptr %r9
  br label %w_c_21
w_e_23:
  br label %w_c_1
if_e_19:
  br label %if_x_20
if_x_20:
  %r91 = load i64, ptr %r76
  %r92 = load i64, ptr %r21
  %r93 = icmp eq i64 %r92, 34
  store i64 0, ptr %r94
  br i1 %r93, label %if_t_26, label %if_e_27
if_t_26:
  %r95 = load i64, ptr %r9
  store i64 %r95, ptr %r96
  %r97 = load i64, ptr %r11
  store i64 %r97, ptr %r98
  %r99 = load i64, ptr %r9
  %r100 = add i64 %r99, 1
  store i64 %r100, ptr %r9
  %r101 = load i64, ptr %r11
  %r102 = add i64 %r101, 1
  store i64 %r102, ptr %r11
  br label %w_c_29
w_c_29:
  %r103 = load i64, ptr %r9
  %r104 = load i64, ptr %r6
  %r105 = icmp slt i64 %r103, %r104
  br i1 %r105, label %w_b_30, label %w_e_31
w_b_30:
  %r106 = load ptr, ptr %r1
  %r107 = load i64, ptr %r9
  %r108 = add i64 %r107, 16
  %r109 = getelementptr inbounds i8, ptr %r106, i64 %r108
  %r110 = load i8, ptr %r109
  %r111 = zext i8 %r110 to i64
  store i64 %r111, ptr %r112
  %r114 = load i64, ptr %r112
  %r115 = icmp eq i64 %r114, 92
  store i1 %r115, ptr %r113
  br i1 %r115, label %sc_rhs_32, label %sc_end_33
sc_rhs_32:
  %r116 = load i64, ptr %r9
  %r117 = add i64 %r116, 1
  %r118 = load i64, ptr %r6
  %r119 = icmp slt i64 %r117, %r118
  store i1 %r119, ptr %r113
  br label %sc_end_33
sc_end_33:
  %r120 = load i1, ptr %r113
  store i64 0, ptr %r121
  br i1 %r120, label %if_t_34, label %if_e_35
if_t_34:
  %r122 = load i64, ptr %r9
  %r123 = add i64 %r122, 2
  store i64 %r123, ptr %r9
  %r124 = load i64, ptr %r11
  %r125 = add i64 %r124, 2
  store i64 %r125, ptr %r11
  br label %w_c_29
if_e_35:
  br label %if_x_36
if_x_36:
  %r126 = load i64, ptr %r121
  %r127 = load i64, ptr %r112
  %r128 = icmp eq i64 %r127, 34
  store i64 0, ptr %r129
  br i1 %r128, label %if_t_37, label %if_e_38
if_t_37:
  %r130 = load i64, ptr %r9
  %r131 = add i64 %r130, 1
  store i64 %r131, ptr %r9
  %r132 = load i64, ptr %r11
  %r133 = add i64 %r132, 1
  store i64 %r133, ptr %r11
  br label %w_e_31
if_e_38:
  br label %if_x_39
if_x_39:
  %r134 = load i64, ptr %r129
  %r135 = load i64, ptr %r9
  %r136 = add i64 %r135, 1
  store i64 %r136, ptr %r9
  %r137 = load i64, ptr %r11
  %r138 = add i64 %r137, 1
  store i64 %r138, ptr %r11
  br label %w_c_29
w_e_31:
  %r139 = load ptr, ptr %r1
  %r140 = load i64, ptr %r96
  %r141 = load i64, ptr %r9
  %r142 = call ptr @bs_str_slice(ptr %r139, i64 %r140, i64 %r141)
  store ptr %r142, ptr %r143
  %r144 = load ptr, ptr %r8
  %r145 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r146 = call ptr @bs_alloc(i32 7, i32 64, i64 16)
  %r147 = getelementptr inbounds i8, ptr %r146, i64 16
  store i64 64, ptr %r147
  call void @bs_inc_rc(ptr %r146)
  %r148 = getelementptr inbounds i8, ptr %r145, i64 16
  store ptr %r146, ptr %r148
  %r149 = load ptr, ptr %r143
  call void @bs_inc_rc(ptr %r149)
  %r150 = getelementptr inbounds i8, ptr %r145, i64 24
  store ptr %r149, ptr %r150
  %r151 = load i64, ptr %r10
  %r152 = getelementptr inbounds i8, ptr %r145, i64 32
  store i64 %r151, ptr %r152
  %r153 = load i64, ptr %r98
  %r154 = getelementptr inbounds i8, ptr %r145, i64 40
  store i64 %r153, ptr %r154
  call void @bs_inc_rc(ptr %r145)
  %r155 = ptrtoint ptr %r145 to i64
  %r156 = call ptr @bs_list_push(ptr %r144, i64 %r155)
  store ptr %r156, ptr %r8
  br label %w_c_1
if_e_27:
  br label %if_x_28
if_x_28:
  %r157 = load i64, ptr %r94
  %r158 = load i64, ptr %r21
  %r159 = call i1 @bs_fn_core_lexer_bs_is_digit(i64 %r158)
  store i64 0, ptr %r160
  br i1 %r159, label %if_t_40, label %if_e_41
if_t_40:
  %r161 = load i64, ptr %r9
  store i64 %r161, ptr %r162
  %r163 = load i64, ptr %r11
  store i64 %r163, ptr %r164
  store i1 false, ptr %r165
  br label %w_c_43
w_c_43:
  %r167 = load i64, ptr %r9
  %r168 = load i64, ptr %r6
  %r169 = icmp slt i64 %r167, %r168
  store i1 %r169, ptr %r166
  br i1 %r169, label %sc_rhs_46, label %sc_end_47
sc_rhs_46:
  %r170 = load ptr, ptr %r1
  %r171 = load i64, ptr %r9
  %r172 = add i64 %r171, 16
  %r173 = getelementptr inbounds i8, ptr %r170, i64 %r172
  %r174 = load i8, ptr %r173
  %r175 = zext i8 %r174 to i64
  %r176 = call i1 @bs_fn_core_lexer_bs_is_digit(i64 %r175)
  store i1 %r176, ptr %r166
  br label %sc_end_47
sc_end_47:
  %r177 = load i1, ptr %r166
  br i1 %r177, label %w_b_44, label %w_e_45
w_b_44:
  %r178 = load i64, ptr %r9
  %r179 = add i64 %r178, 1
  store i64 %r179, ptr %r9
  %r180 = load i64, ptr %r11
  %r181 = add i64 %r180, 1
  store i64 %r181, ptr %r11
  br label %w_c_43
w_e_45:
  %r184 = load i64, ptr %r9
  %r185 = add i64 %r184, 1
  %r186 = load i64, ptr %r6
  %r187 = icmp slt i64 %r185, %r186
  store i1 %r187, ptr %r183
  br i1 %r187, label %sc_rhs_48, label %sc_end_49
sc_rhs_48:
  %r188 = load ptr, ptr %r1
  %r189 = load i64, ptr %r9
  %r190 = add i64 %r189, 16
  %r191 = getelementptr inbounds i8, ptr %r188, i64 %r190
  %r192 = load i8, ptr %r191
  %r193 = zext i8 %r192 to i64
  %r194 = icmp eq i64 %r193, 46
  store i1 %r194, ptr %r183
  br label %sc_end_49
sc_end_49:
  %r195 = load i1, ptr %r183
  store i1 %r195, ptr %r182
  br i1 %r195, label %sc_rhs_50, label %sc_end_51
sc_rhs_50:
  %r196 = load ptr, ptr %r1
  %r197 = load i64, ptr %r9
  %r198 = add i64 %r197, 1
  %r199 = add i64 %r198, 16
  %r200 = getelementptr inbounds i8, ptr %r196, i64 %r199
  %r201 = load i8, ptr %r200
  %r202 = zext i8 %r201 to i64
  %r203 = call i1 @bs_fn_core_lexer_bs_is_digit(i64 %r202)
  store i1 %r203, ptr %r182
  br label %sc_end_51
sc_end_51:
  %r204 = load i1, ptr %r182
  store i64 0, ptr %r205
  br i1 %r204, label %if_t_52, label %if_e_53
if_t_52:
  store i1 true, ptr %r165
  %r206 = load i64, ptr %r9
  %r207 = add i64 %r206, 1
  store i64 %r207, ptr %r9
  %r208 = load i64, ptr %r11
  %r209 = add i64 %r208, 1
  store i64 %r209, ptr %r11
  br label %w_c_55
w_c_55:
  %r211 = load i64, ptr %r9
  %r212 = load i64, ptr %r6
  %r213 = icmp slt i64 %r211, %r212
  store i1 %r213, ptr %r210
  br i1 %r213, label %sc_rhs_58, label %sc_end_59
sc_rhs_58:
  %r214 = load ptr, ptr %r1
  %r215 = load i64, ptr %r9
  %r216 = add i64 %r215, 16
  %r217 = getelementptr inbounds i8, ptr %r214, i64 %r216
  %r218 = load i8, ptr %r217
  %r219 = zext i8 %r218 to i64
  %r220 = call i1 @bs_fn_core_lexer_bs_is_digit(i64 %r219)
  store i1 %r220, ptr %r210
  br label %sc_end_59
sc_end_59:
  %r221 = load i1, ptr %r210
  br i1 %r221, label %w_b_56, label %w_e_57
w_b_56:
  %r222 = load i64, ptr %r9
  %r223 = add i64 %r222, 1
  store i64 %r223, ptr %r9
  %r224 = load i64, ptr %r11
  %r225 = add i64 %r224, 1
  store i64 %r225, ptr %r11
  br label %w_c_55
w_e_57:
  store i64 0, ptr %r205
  br label %if_x_54
if_e_53:
  br label %if_x_54
if_x_54:
  %r226 = load i64, ptr %r205
  %r227 = load ptr, ptr %r1
  %r228 = load i64, ptr %r162
  %r229 = load i64, ptr %r9
  %r230 = call ptr @bs_str_slice(ptr %r227, i64 %r228, i64 %r229)
  store ptr %r230, ptr %r231
  %r232 = load i1, ptr %r165
  store i64 0, ptr %r233
  br i1 %r232, label %if_t_60, label %if_e_61
if_t_60:
  %r234 = call ptr @bs_alloc(i32 7, i32 63, i64 16)
  %r235 = getelementptr inbounds i8, ptr %r234, i64 16
  store i64 63, ptr %r235
  call void @bs_inc_rc(ptr %r234)
  %r236 = ptrtoint ptr %r234 to i64
  store i64 %r236, ptr %r233
  br label %if_x_62
if_e_61:
  %r237 = call ptr @bs_alloc(i32 7, i32 62, i64 16)
  %r238 = getelementptr inbounds i8, ptr %r237, i64 16
  store i64 62, ptr %r238
  call void @bs_inc_rc(ptr %r237)
  %r239 = ptrtoint ptr %r237 to i64
  store i64 %r239, ptr %r233
  br label %if_x_62
if_x_62:
  %r240 = load i64, ptr %r233
  %r241 = inttoptr i64 %r240 to ptr
  store ptr %r241, ptr %r242
  call void @bs_inc_rc(ptr %r241)
  %r243 = load ptr, ptr %r8
  %r244 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r245 = load ptr, ptr %r242
  call void @bs_inc_rc(ptr %r245)
  %r246 = getelementptr inbounds i8, ptr %r244, i64 16
  store ptr %r245, ptr %r246
  %r247 = load ptr, ptr %r231
  call void @bs_inc_rc(ptr %r247)
  %r248 = getelementptr inbounds i8, ptr %r244, i64 24
  store ptr %r247, ptr %r248
  %r249 = load i64, ptr %r10
  %r250 = getelementptr inbounds i8, ptr %r244, i64 32
  store i64 %r249, ptr %r250
  %r251 = load i64, ptr %r164
  %r252 = getelementptr inbounds i8, ptr %r244, i64 40
  store i64 %r251, ptr %r252
  call void @bs_inc_rc(ptr %r244)
  %r253 = ptrtoint ptr %r244 to i64
  %r254 = call ptr @bs_list_push(ptr %r243, i64 %r253)
  store ptr %r254, ptr %r8
  br label %w_c_1
if_e_41:
  br label %if_x_42
if_x_42:
  %r255 = load i64, ptr %r160
  %r256 = load i64, ptr %r21
  %r257 = call i1 @bs_fn_core_lexer_bs_is_ident_start(i64 %r256)
  store i64 0, ptr %r258
  br i1 %r257, label %if_t_63, label %if_e_64
if_t_63:
  %r259 = load i64, ptr %r9
  store i64 %r259, ptr %r260
  %r261 = load i64, ptr %r11
  store i64 %r261, ptr %r262
  br label %w_c_66
w_c_66:
  %r264 = load i64, ptr %r9
  %r265 = load i64, ptr %r6
  %r266 = icmp slt i64 %r264, %r265
  store i1 %r266, ptr %r263
  br i1 %r266, label %sc_rhs_69, label %sc_end_70
sc_rhs_69:
  %r267 = load ptr, ptr %r1
  %r268 = load i64, ptr %r9
  %r269 = add i64 %r268, 16
  %r270 = getelementptr inbounds i8, ptr %r267, i64 %r269
  %r271 = load i8, ptr %r270
  %r272 = zext i8 %r271 to i64
  %r273 = call i1 @bs_fn_core_lexer_bs_is_ident_cont(i64 %r272)
  store i1 %r273, ptr %r263
  br label %sc_end_70
sc_end_70:
  %r274 = load i1, ptr %r263
  br i1 %r274, label %w_b_67, label %w_e_68
w_b_67:
  %r275 = load i64, ptr %r9
  %r276 = add i64 %r275, 1
  store i64 %r276, ptr %r9
  %r277 = load i64, ptr %r11
  %r278 = add i64 %r277, 1
  store i64 %r278, ptr %r11
  br label %w_c_66
w_e_68:
  %r279 = load ptr, ptr %r1
  %r280 = load i64, ptr %r260
  %r281 = load i64, ptr %r9
  %r282 = call ptr @bs_str_slice(ptr %r279, i64 %r280, i64 %r281)
  store ptr %r282, ptr %r283
  %r284 = load ptr, ptr %r283
  %r285 = call ptr @bs_fn_core_tokens_bs_keyword_kind(ptr %r284)
  store ptr %r285, ptr %r286
  %r287 = load ptr, ptr %r8
  %r288 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r289 = load ptr, ptr %r286
  call void @bs_inc_rc(ptr %r289)
  %r290 = getelementptr inbounds i8, ptr %r288, i64 16
  store ptr %r289, ptr %r290
  %r291 = load ptr, ptr %r283
  call void @bs_inc_rc(ptr %r291)
  %r292 = getelementptr inbounds i8, ptr %r288, i64 24
  store ptr %r291, ptr %r292
  %r293 = load i64, ptr %r10
  %r294 = getelementptr inbounds i8, ptr %r288, i64 32
  store i64 %r293, ptr %r294
  %r295 = load i64, ptr %r262
  %r296 = getelementptr inbounds i8, ptr %r288, i64 40
  store i64 %r295, ptr %r296
  call void @bs_inc_rc(ptr %r288)
  %r297 = ptrtoint ptr %r288 to i64
  %r298 = call ptr @bs_list_push(ptr %r287, i64 %r297)
  store ptr %r298, ptr %r8
  br label %w_c_1
if_e_64:
  br label %if_x_65
if_x_65:
  %r299 = load i64, ptr %r258
  %r300 = load i64, ptr %r9
  %r301 = add i64 %r300, 1
  %r302 = load i64, ptr %r6
  %r303 = icmp slt i64 %r301, %r302
  store i64 0, ptr %r304
  br i1 %r303, label %if_t_71, label %if_e_72
if_t_71:
  %r305 = load ptr, ptr %r1
  %r306 = load i64, ptr %r9
  %r307 = add i64 %r306, 1
  %r308 = add i64 %r307, 16
  %r309 = getelementptr inbounds i8, ptr %r305, i64 %r308
  %r310 = load i8, ptr %r309
  %r311 = zext i8 %r310 to i64
  store i64 %r311, ptr %r312
  %r324 = load i64, ptr %r21
  %r325 = icmp eq i64 %r324, 45
  store i1 %r325, ptr %r323
  br i1 %r325, label %sc_rhs_74, label %sc_end_75
sc_rhs_74:
  %r327 = load i64, ptr %r312
  %r328 = icmp eq i64 %r327, 62
  store i1 %r328, ptr %r326
  br i1 %r328, label %sc_end_77, label %sc_rhs_76
sc_rhs_76:
  %r329 = load i64, ptr %r312
  %r330 = icmp eq i64 %r329, 61
  store i1 %r330, ptr %r326
  br label %sc_end_77
sc_end_77:
  %r331 = load i1, ptr %r326
  store i1 %r331, ptr %r323
  br label %sc_end_75
sc_end_75:
  %r332 = load i1, ptr %r323
  store i1 %r332, ptr %r322
  br i1 %r332, label %sc_end_79, label %sc_rhs_78
sc_rhs_78:
  %r334 = load i64, ptr %r21
  %r335 = icmp eq i64 %r334, 61
  store i1 %r335, ptr %r333
  br i1 %r335, label %sc_rhs_80, label %sc_end_81
sc_rhs_80:
  %r337 = load i64, ptr %r312
  %r338 = icmp eq i64 %r337, 62
  store i1 %r338, ptr %r336
  br i1 %r338, label %sc_end_83, label %sc_rhs_82
sc_rhs_82:
  %r339 = load i64, ptr %r312
  %r340 = icmp eq i64 %r339, 61
  store i1 %r340, ptr %r336
  br label %sc_end_83
sc_end_83:
  %r341 = load i1, ptr %r336
  store i1 %r341, ptr %r333
  br label %sc_end_81
sc_end_81:
  %r342 = load i1, ptr %r333
  store i1 %r342, ptr %r322
  br label %sc_end_79
sc_end_79:
  %r343 = load i1, ptr %r322
  store i1 %r343, ptr %r321
  br i1 %r343, label %sc_end_85, label %sc_rhs_84
sc_rhs_84:
  %r345 = load i64, ptr %r21
  %r346 = icmp eq i64 %r345, 124
  store i1 %r346, ptr %r344
  br i1 %r346, label %sc_rhs_86, label %sc_end_87
sc_rhs_86:
  %r348 = load i64, ptr %r312
  %r349 = icmp eq i64 %r348, 62
  store i1 %r349, ptr %r347
  br i1 %r349, label %sc_end_89, label %sc_rhs_88
sc_rhs_88:
  %r350 = load i64, ptr %r312
  %r351 = icmp eq i64 %r350, 124
  store i1 %r351, ptr %r347
  br label %sc_end_89
sc_end_89:
  %r352 = load i1, ptr %r347
  store i1 %r352, ptr %r344
  br label %sc_end_87
sc_end_87:
  %r353 = load i1, ptr %r344
  store i1 %r353, ptr %r321
  br label %sc_end_85
sc_end_85:
  %r354 = load i1, ptr %r321
  store i1 %r354, ptr %r320
  br i1 %r354, label %sc_end_91, label %sc_rhs_90
sc_rhs_90:
  %r356 = load i64, ptr %r21
  %r357 = icmp eq i64 %r356, 63
  store i1 %r357, ptr %r355
  br i1 %r357, label %sc_rhs_92, label %sc_end_93
sc_rhs_92:
  %r358 = load i64, ptr %r312
  %r359 = icmp eq i64 %r358, 63
  store i1 %r359, ptr %r355
  br label %sc_end_93
sc_end_93:
  %r360 = load i1, ptr %r355
  store i1 %r360, ptr %r320
  br label %sc_end_91
sc_end_91:
  %r361 = load i1, ptr %r320
  store i1 %r361, ptr %r319
  br i1 %r361, label %sc_end_95, label %sc_rhs_94
sc_rhs_94:
  %r363 = load i64, ptr %r21
  %r364 = icmp eq i64 %r363, 33
  store i1 %r364, ptr %r362
  br i1 %r364, label %sc_rhs_96, label %sc_end_97
sc_rhs_96:
  %r365 = load i64, ptr %r312
  %r366 = icmp eq i64 %r365, 61
  store i1 %r366, ptr %r362
  br label %sc_end_97
sc_end_97:
  %r367 = load i1, ptr %r362
  store i1 %r367, ptr %r319
  br label %sc_end_95
sc_end_95:
  %r368 = load i1, ptr %r319
  store i1 %r368, ptr %r318
  br i1 %r368, label %sc_end_99, label %sc_rhs_98
sc_rhs_98:
  %r370 = load i64, ptr %r21
  %r371 = icmp eq i64 %r370, 60
  store i1 %r371, ptr %r369
  br i1 %r371, label %sc_rhs_100, label %sc_end_101
sc_rhs_100:
  %r373 = load i64, ptr %r312
  %r374 = icmp eq i64 %r373, 61
  store i1 %r374, ptr %r372
  br i1 %r374, label %sc_end_103, label %sc_rhs_102
sc_rhs_102:
  %r375 = load i64, ptr %r312
  %r376 = icmp eq i64 %r375, 60
  store i1 %r376, ptr %r372
  br label %sc_end_103
sc_end_103:
  %r377 = load i1, ptr %r372
  store i1 %r377, ptr %r369
  br label %sc_end_101
sc_end_101:
  %r378 = load i1, ptr %r369
  store i1 %r378, ptr %r318
  br label %sc_end_99
sc_end_99:
  %r379 = load i1, ptr %r318
  store i1 %r379, ptr %r317
  br i1 %r379, label %sc_end_105, label %sc_rhs_104
sc_rhs_104:
  %r381 = load i64, ptr %r21
  %r382 = icmp eq i64 %r381, 62
  store i1 %r382, ptr %r380
  br i1 %r382, label %sc_rhs_106, label %sc_end_107
sc_rhs_106:
  %r384 = load i64, ptr %r312
  %r385 = icmp eq i64 %r384, 61
  store i1 %r385, ptr %r383
  br i1 %r385, label %sc_end_109, label %sc_rhs_108
sc_rhs_108:
  %r386 = load i64, ptr %r312
  %r387 = icmp eq i64 %r386, 62
  store i1 %r387, ptr %r383
  br label %sc_end_109
sc_end_109:
  %r388 = load i1, ptr %r383
  store i1 %r388, ptr %r380
  br label %sc_end_107
sc_end_107:
  %r389 = load i1, ptr %r380
  store i1 %r389, ptr %r317
  br label %sc_end_105
sc_end_105:
  %r390 = load i1, ptr %r317
  store i1 %r390, ptr %r316
  br i1 %r390, label %sc_end_111, label %sc_rhs_110
sc_rhs_110:
  %r392 = load i64, ptr %r21
  %r393 = icmp eq i64 %r392, 38
  store i1 %r393, ptr %r391
  br i1 %r393, label %sc_rhs_112, label %sc_end_113
sc_rhs_112:
  %r394 = load i64, ptr %r312
  %r395 = icmp eq i64 %r394, 38
  store i1 %r395, ptr %r391
  br label %sc_end_113
sc_end_113:
  %r396 = load i1, ptr %r391
  store i1 %r396, ptr %r316
  br label %sc_end_111
sc_end_111:
  %r397 = load i1, ptr %r316
  store i1 %r397, ptr %r315
  br i1 %r397, label %sc_end_115, label %sc_rhs_114
sc_rhs_114:
  %r399 = load i64, ptr %r21
  %r400 = icmp eq i64 %r399, 43
  store i1 %r400, ptr %r398
  br i1 %r400, label %sc_rhs_116, label %sc_end_117
sc_rhs_116:
  %r401 = load i64, ptr %r312
  %r402 = icmp eq i64 %r401, 61
  store i1 %r402, ptr %r398
  br label %sc_end_117
sc_end_117:
  %r403 = load i1, ptr %r398
  store i1 %r403, ptr %r315
  br label %sc_end_115
sc_end_115:
  %r404 = load i1, ptr %r315
  store i1 %r404, ptr %r314
  br i1 %r404, label %sc_end_119, label %sc_rhs_118
sc_rhs_118:
  %r406 = load i64, ptr %r21
  %r407 = icmp eq i64 %r406, 42
  store i1 %r407, ptr %r405
  br i1 %r407, label %sc_rhs_120, label %sc_end_121
sc_rhs_120:
  %r408 = load i64, ptr %r312
  %r409 = icmp eq i64 %r408, 61
  store i1 %r409, ptr %r405
  br label %sc_end_121
sc_end_121:
  %r410 = load i1, ptr %r405
  store i1 %r410, ptr %r314
  br label %sc_end_119
sc_end_119:
  %r411 = load i1, ptr %r314
  store i1 %r411, ptr %r313
  br i1 %r411, label %sc_end_123, label %sc_rhs_122
sc_rhs_122:
  %r413 = load i64, ptr %r21
  %r414 = icmp eq i64 %r413, 46
  store i1 %r414, ptr %r412
  br i1 %r414, label %sc_rhs_124, label %sc_end_125
sc_rhs_124:
  %r415 = load i64, ptr %r312
  %r416 = icmp eq i64 %r415, 46
  store i1 %r416, ptr %r412
  br label %sc_end_125
sc_end_125:
  %r417 = load i1, ptr %r412
  store i1 %r417, ptr %r313
  br label %sc_end_123
sc_end_123:
  %r418 = load i1, ptr %r313
  store i1 %r418, ptr %r419
  %r420 = load i1, ptr %r419
  store i64 0, ptr %r421
  br i1 %r420, label %if_t_126, label %if_e_127
if_t_126:
  %r422 = load ptr, ptr %r1
  %r423 = load i64, ptr %r9
  %r424 = load i64, ptr %r9
  %r425 = add i64 %r424, 2
  %r426 = call ptr @bs_str_slice(ptr %r422, i64 %r423, i64 %r425)
  store ptr %r426, ptr %r427
  %r428 = load ptr, ptr %r8
  %r429 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r430 = call ptr @bs_alloc(i32 7, i32 65, i64 16)
  %r431 = getelementptr inbounds i8, ptr %r430, i64 16
  store i64 65, ptr %r431
  call void @bs_inc_rc(ptr %r430)
  %r432 = getelementptr inbounds i8, ptr %r429, i64 16
  store ptr %r430, ptr %r432
  %r433 = load ptr, ptr %r427
  call void @bs_inc_rc(ptr %r433)
  %r434 = getelementptr inbounds i8, ptr %r429, i64 24
  store ptr %r433, ptr %r434
  %r435 = load i64, ptr %r10
  %r436 = getelementptr inbounds i8, ptr %r429, i64 32
  store i64 %r435, ptr %r436
  %r437 = load i64, ptr %r11
  %r438 = getelementptr inbounds i8, ptr %r429, i64 40
  store i64 %r437, ptr %r438
  call void @bs_inc_rc(ptr %r429)
  %r439 = ptrtoint ptr %r429 to i64
  %r440 = call ptr @bs_list_push(ptr %r428, i64 %r439)
  store ptr %r440, ptr %r8
  %r441 = load i64, ptr %r9
  %r442 = add i64 %r441, 2
  store i64 %r442, ptr %r9
  %r443 = load i64, ptr %r11
  %r444 = add i64 %r443, 2
  store i64 %r444, ptr %r11
  br label %w_c_1
if_e_127:
  br label %if_x_128
if_x_128:
  %r445 = load i64, ptr %r421
  store i64 %r445, ptr %r304
  br label %if_x_73
if_e_72:
  br label %if_x_73
if_x_73:
  %r446 = load i64, ptr %r304
  %r447 = load ptr, ptr %r1
  %r448 = load i64, ptr %r9
  %r449 = load i64, ptr %r9
  %r450 = add i64 %r449, 1
  %r451 = call ptr @bs_str_slice(ptr %r447, i64 %r448, i64 %r450)
  store ptr %r451, ptr %r452
  %r453 = load ptr, ptr %r8
  %r454 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r455 = call ptr @bs_alloc(i32 7, i32 65, i64 16)
  %r456 = getelementptr inbounds i8, ptr %r455, i64 16
  store i64 65, ptr %r456
  call void @bs_inc_rc(ptr %r455)
  %r457 = getelementptr inbounds i8, ptr %r454, i64 16
  store ptr %r455, ptr %r457
  %r458 = load ptr, ptr %r452
  call void @bs_inc_rc(ptr %r458)
  %r459 = getelementptr inbounds i8, ptr %r454, i64 24
  store ptr %r458, ptr %r459
  %r460 = load i64, ptr %r10
  %r461 = getelementptr inbounds i8, ptr %r454, i64 32
  store i64 %r460, ptr %r461
  %r462 = load i64, ptr %r11
  %r463 = getelementptr inbounds i8, ptr %r454, i64 40
  store i64 %r462, ptr %r463
  call void @bs_inc_rc(ptr %r454)
  %r464 = ptrtoint ptr %r454 to i64
  %r465 = call ptr @bs_list_push(ptr %r453, i64 %r464)
  store ptr %r465, ptr %r8
  %r466 = load i64, ptr %r9
  %r467 = add i64 %r466, 1
  store i64 %r467, ptr %r9
  %r468 = load i64, ptr %r11
  %r469 = add i64 %r468, 1
  store i64 %r469, ptr %r11
  %r470 = load ptr, ptr %r452
  call void @bs_dec_rc(ptr %r470)
  br label %w_c_1
w_e_3:
  %r471 = load ptr, ptr %r8
  %r472 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r473 = call ptr @bs_alloc(i32 7, i32 67, i64 16)
  %r474 = getelementptr inbounds i8, ptr %r473, i64 16
  store i64 67, ptr %r474
  call void @bs_inc_rc(ptr %r473)
  %r475 = getelementptr inbounds i8, ptr %r472, i64 16
  store ptr %r473, ptr %r475
  call void @bs_inc_rc(ptr @.str_2)
  %r476 = getelementptr inbounds i8, ptr %r472, i64 24
  store ptr @.str_2, ptr %r476
  %r477 = load i64, ptr %r10
  %r478 = getelementptr inbounds i8, ptr %r472, i64 32
  store i64 %r477, ptr %r478
  %r479 = load i64, ptr %r11
  %r480 = getelementptr inbounds i8, ptr %r472, i64 40
  store i64 %r479, ptr %r480
  call void @bs_inc_rc(ptr %r472)
  %r481 = ptrtoint ptr %r472 to i64
  %r482 = call ptr @bs_list_push(ptr %r471, i64 %r481)
  store ptr %r482, ptr %r8
  %r483 = load ptr, ptr %r8
  call void @bs_inc_rc(ptr %r483)
  %r484 = load ptr, ptr %r8
  %r485 = icmp ne ptr %r484, %r483
  br i1 %r485, label %arc_d_129, label %arc_s_130
arc_d_129:
  call void @bs_dec_rc(ptr %r484)
  br label %arc_s_130
arc_s_130:
  ret ptr %r483

}

define internal i1 @bs_fn_core_lexer_bs_is_ident_start(i64 %arg_b) {
entry:
  %r1 = alloca i64
  %r2 = alloca i1
  %r3 = alloca i1
  %r4 = alloca i1
  %r10 = alloca i1
  store i64 %arg_b, ptr %r1
  %r5 = load i64, ptr %r1
  %r6 = icmp sge i64 %r5, 65
  store i1 %r6, ptr %r4
  br i1 %r6, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r7 = load i64, ptr %r1
  %r8 = icmp sle i64 %r7, 90
  store i1 %r8, ptr %r4
  br label %sc_end_2
sc_end_2:
  %r9 = load i1, ptr %r4
  store i1 %r9, ptr %r3
  br i1 %r9, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r11 = load i64, ptr %r1
  %r12 = icmp sge i64 %r11, 97
  store i1 %r12, ptr %r10
  br i1 %r12, label %sc_rhs_5, label %sc_end_6
sc_rhs_5:
  %r13 = load i64, ptr %r1
  %r14 = icmp sle i64 %r13, 122
  store i1 %r14, ptr %r10
  br label %sc_end_6
sc_end_6:
  %r15 = load i1, ptr %r10
  store i1 %r15, ptr %r3
  br label %sc_end_4
sc_end_4:
  %r16 = load i1, ptr %r3
  store i1 %r16, ptr %r2
  br i1 %r16, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r17 = load i64, ptr %r1
  %r18 = icmp eq i64 %r17, 95
  store i1 %r18, ptr %r2
  br label %sc_end_8
sc_end_8:
  %r19 = load i1, ptr %r2
  ret i1 %r19

}

define internal i1 @bs_fn_core_lexer_bs_is_digit(i64 %arg_b) {
entry:
  %r1 = alloca i64
  %r2 = alloca i1
  store i64 %arg_b, ptr %r1
  %r3 = load i64, ptr %r1
  %r4 = icmp sge i64 %r3, 48
  store i1 %r4, ptr %r2
  br i1 %r4, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r5 = load i64, ptr %r1
  %r6 = icmp sle i64 %r5, 57
  store i1 %r6, ptr %r2
  br label %sc_end_2
sc_end_2:
  %r7 = load i1, ptr %r2
  ret i1 %r7

}

define internal i1 @bs_fn_core_lexer_bs_is_ident_cont(i64 %arg_b) {
entry:
  %r1 = alloca i64
  %r2 = alloca i1
  store i64 %arg_b, ptr %r1
  %r3 = load i64, ptr %r1
  %r4 = call i1 @bs_fn_core_lexer_bs_is_ident_start(i64 %r3)
  store i1 %r4, ptr %r2
  br i1 %r4, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r5 = load i64, ptr %r1
  %r6 = call i1 @bs_fn_core_lexer_bs_is_digit(i64 %r5)
  store i1 %r6, ptr %r2
  br label %sc_end_2
sc_end_2:
  %r7 = load i1, ptr %r2
  ret i1 %r7

}

define i64 @bs_fn_core_lexer_bs_count_tokens(ptr %arg_src) {
entry:
  %r1 = alloca ptr
  store ptr %arg_src, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_core_lexer_bs_tokenize(ptr %r2)
  %r4 = getelementptr inbounds i8, ptr %r3, i64 12
  %r5 = load i32, ptr %r4
  %r6 = zext i32 %r5 to i64
  ret i64 %r6

}

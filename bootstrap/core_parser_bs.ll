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
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_compress(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_hover_resp(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_core_bs()
declare ptr @bs_fn_core_graph_bs_render_module_map(ptr)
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
  %r82 = alloca ptr
  %r83 = alloca i1
  %r84 = alloca i1
  %r105 = alloca i64
  %r124 = alloca i64
  %r128 = alloca ptr
  %r129 = alloca i1
  %r130 = alloca i1
  %r180 = alloca i1
  %r186 = alloca i64
  %r192 = alloca i64
  %r202 = alloca ptr
  %r203 = alloca i1
  %r214 = alloca i64
  %r225 = alloca ptr
  %r227 = alloca ptr
  %r229 = alloca i64
  %r239 = alloca i1
  %r240 = alloca i1
  %r279 = alloca ptr
  %r283 = alloca i64
  %r290 = alloca i64
  %r297 = alloca i64
  %r305 = alloca i64
  %r317 = alloca i64
  %r318 = alloca i1
  %r320 = alloca ptr
  %r333 = alloca ptr
  %r337 = alloca i64
  %r344 = alloca i64
  %r349 = alloca i64
  %r354 = alloca i1
  %r355 = alloca i1
  %r377 = alloca i64
  %r399 = alloca i1
  %r405 = alloca i1
  %r417 = alloca i64
  %r421 = alloca ptr
  %r432 = alloca ptr
  %r434 = alloca ptr
  %r436 = alloca i64
  %r450 = alloca i64
  %r463 = alloca ptr
  %r467 = alloca i64
  %r474 = alloca i64
  %r479 = alloca i64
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
  %r72 = icmp ne i8 %r71, 0
  %r73 = xor i1 %r72, true
  store i1 %r73, ptr %r58
  br label %sc_end_15
sc_end_15:
  %r74 = load i1, ptr %r58
  br i1 %r74, label %w_b_12, label %w_e_13
w_b_12:
  %r75 = load ptr, ptr %r5
  %r76 = load i64, ptr %r18
  %r77 = getelementptr inbounds i8, ptr %r75, i64 24
  %r78 = load ptr, ptr %r77
  %r79 = getelementptr inbounds i64, ptr %r78, i64 %r76
  %r80 = load i64, ptr %r79
  %r81 = inttoptr i64 %r80 to ptr
  store ptr %r81, ptr %r82
  call void @bs_inc_rc(ptr %r81)
  %r85 = load ptr, ptr %r82
  %r86 = getelementptr inbounds i8, ptr %r85, i64 24
  %r87 = load ptr, ptr %r86
  %r88 = call i8 @bs_str_eq(ptr %r87, ptr @.str_4)
  %r89 = icmp ne i8 %r88, 0
  %r90 = xor i1 %r89, true
  store i1 %r90, ptr %r84
  br i1 %r90, label %sc_rhs_16, label %sc_end_17
sc_rhs_16:
  %r91 = load ptr, ptr %r82
  %r92 = getelementptr inbounds i8, ptr %r91, i64 24
  %r93 = load ptr, ptr %r92
  %r94 = call i8 @bs_str_eq(ptr %r93, ptr @.str_5)
  %r95 = icmp ne i8 %r94, 0
  %r96 = xor i1 %r95, true
  store i1 %r96, ptr %r84
  br label %sc_end_17
sc_end_17:
  %r97 = load i1, ptr %r84
  store i1 %r97, ptr %r83
  br i1 %r97, label %sc_rhs_18, label %sc_end_19
sc_rhs_18:
  %r98 = load ptr, ptr %r82
  %r99 = getelementptr inbounds i8, ptr %r98, i64 24
  %r100 = load ptr, ptr %r99
  %r101 = call i8 @bs_str_eq(ptr %r100, ptr @.str_6)
  %r102 = icmp ne i8 %r101, 0
  %r103 = xor i1 %r102, true
  store i1 %r103, ptr %r83
  br label %sc_end_19
sc_end_19:
  %r104 = load i1, ptr %r83
  store i64 0, ptr %r105
  br i1 %r104, label %if_t_20, label %if_e_21
if_t_20:
  %r106 = load ptr, ptr %r13
  %r107 = load ptr, ptr %r82
  %r108 = getelementptr inbounds i8, ptr %r107, i64 24
  %r109 = load ptr, ptr %r108
  call void @bs_inc_rc(ptr %r109)
  %r110 = ptrtoint ptr %r109 to i64
  %r111 = call ptr @bs_list_push(ptr %r106, i64 %r110)
  store ptr %r111, ptr %r13
  store i64 0, ptr %r105
  br label %if_x_22
if_e_21:
  br label %if_x_22
if_x_22:
  %r112 = load i64, ptr %r105
  %r113 = load i64, ptr %r18
  %r114 = add i64 %r113, 1
  store i64 %r114, ptr %r18
  %r115 = load ptr, ptr %r82
  call void @bs_dec_rc(ptr %r115)
  br label %w_c_11
w_e_13:
  %r116 = load i64, ptr %r18
  %r117 = add i64 %r116, 1
  store i64 %r117, ptr %r18
  br label %w_c_1
if_e_9:
  br label %if_x_10
if_x_10:
  %r118 = load i64, ptr %r55
  %r119 = load ptr, ptr %r29
  %r120 = getelementptr inbounds i8, ptr %r119, i64 24
  %r121 = load ptr, ptr %r120
  %r122 = call i8 @bs_str_eq(ptr %r121, ptr @.str_7)
  %r123 = icmp ne i8 %r122, 0
  store i64 0, ptr %r124
  br i1 %r123, label %if_t_23, label %if_e_24
if_t_23:
  %r125 = load i64, ptr %r18
  %r126 = add i64 %r125, 1
  store i64 %r126, ptr %r18
  %r127 = call ptr @bs_list_alloc(i64 0)
  store ptr %r127, ptr %r128
  br label %w_c_26
w_c_26:
  %r131 = load i64, ptr %r18
  %r132 = load i64, ptr %r10
  %r133 = icmp slt i64 %r131, %r132
  store i1 %r133, ptr %r130
  br i1 %r133, label %sc_rhs_29, label %sc_end_30
sc_rhs_29:
  %r134 = load ptr, ptr %r5
  %r135 = load i64, ptr %r18
  %r136 = getelementptr inbounds i8, ptr %r134, i64 24
  %r137 = load ptr, ptr %r136
  %r138 = getelementptr inbounds i64, ptr %r137, i64 %r135
  %r139 = load i64, ptr %r138
  %r140 = inttoptr i64 %r139 to ptr
  %r141 = getelementptr inbounds i8, ptr %r140, i64 24
  %r142 = load ptr, ptr %r141
  %r143 = call i8 @bs_str_eq(ptr %r142, ptr @.str_6)
  %r144 = icmp ne i8 %r143, 0
  %r145 = xor i1 %r144, true
  store i1 %r145, ptr %r130
  br label %sc_end_30
sc_end_30:
  %r146 = load i1, ptr %r130
  store i1 %r146, ptr %r129
  br i1 %r146, label %sc_rhs_31, label %sc_end_32
sc_rhs_31:
  %r147 = load ptr, ptr %r5
  %r148 = load i64, ptr %r18
  %r149 = getelementptr inbounds i8, ptr %r147, i64 24
  %r150 = load ptr, ptr %r149
  %r151 = getelementptr inbounds i64, ptr %r150, i64 %r148
  %r152 = load i64, ptr %r151
  %r153 = inttoptr i64 %r152 to ptr
  %r154 = getelementptr inbounds i8, ptr %r153, i64 24
  %r155 = load ptr, ptr %r154
  %r156 = call i8 @bs_str_eq(ptr %r155, ptr @.str_8)
  %r157 = icmp ne i8 %r156, 0
  %r158 = xor i1 %r157, true
  store i1 %r158, ptr %r129
  br label %sc_end_32
sc_end_32:
  %r159 = load i1, ptr %r129
  br i1 %r159, label %w_b_27, label %w_e_28
w_b_27:
  %r160 = load ptr, ptr %r128
  %r161 = load ptr, ptr %r5
  %r162 = load i64, ptr %r18
  %r163 = getelementptr inbounds i8, ptr %r161, i64 24
  %r164 = load ptr, ptr %r163
  %r165 = getelementptr inbounds i64, ptr %r164, i64 %r162
  %r166 = load i64, ptr %r165
  %r167 = inttoptr i64 %r166 to ptr
  %r168 = getelementptr inbounds i8, ptr %r167, i64 24
  %r169 = load ptr, ptr %r168
  call void @bs_inc_rc(ptr %r169)
  %r170 = ptrtoint ptr %r169 to i64
  %r171 = call ptr @bs_list_push(ptr %r160, i64 %r170)
  store ptr %r171, ptr %r128
  %r172 = load i64, ptr %r18
  %r173 = add i64 %r172, 1
  store i64 %r173, ptr %r18
  br label %w_c_26
w_e_28:
  %r174 = load ptr, ptr %r15
  %r175 = load ptr, ptr %r128
  %r176 = call ptr @bs_list_join(ptr %r175, ptr @.str_8)
  call void @bs_inc_rc(ptr %r176)
  %r177 = ptrtoint ptr %r176 to i64
  %r178 = call ptr @bs_list_push(ptr %r174, i64 %r177)
  store ptr %r178, ptr %r15
  br label %w_c_1
if_e_24:
  br label %if_x_25
if_x_25:
  %r179 = load i64, ptr %r124
  store i1 false, ptr %r180
  %r181 = load ptr, ptr %r29
  %r182 = getelementptr inbounds i8, ptr %r181, i64 24
  %r183 = load ptr, ptr %r182
  %r184 = call i8 @bs_str_eq(ptr %r183, ptr @.str_9)
  %r185 = icmp ne i8 %r184, 0
  store i64 0, ptr %r186
  br i1 %r185, label %if_t_33, label %if_e_34
if_t_33:
  store i1 true, ptr %r180
  %r187 = load i64, ptr %r18
  %r188 = add i64 %r187, 1
  store i64 %r188, ptr %r18
  %r189 = load i64, ptr %r18
  %r190 = load i64, ptr %r10
  %r191 = icmp sge i64 %r189, %r190
  store i64 0, ptr %r192
  br i1 %r191, label %if_t_36, label %if_e_37
if_t_36:
  br label %w_e_3
if_e_37:
  br label %if_x_38
if_x_38:
  %r193 = load i64, ptr %r192
  store i64 %r193, ptr %r186
  br label %if_x_35
if_e_34:
  br label %if_x_35
if_x_35:
  %r194 = load i64, ptr %r186
  %r195 = load ptr, ptr %r5
  %r196 = load i64, ptr %r18
  %r197 = getelementptr inbounds i8, ptr %r195, i64 24
  %r198 = load ptr, ptr %r197
  %r199 = getelementptr inbounds i64, ptr %r198, i64 %r196
  %r200 = load i64, ptr %r199
  %r201 = inttoptr i64 %r200 to ptr
  store ptr %r201, ptr %r202
  call void @bs_inc_rc(ptr %r201)
  %r204 = load ptr, ptr %r202
  %r205 = getelementptr inbounds i8, ptr %r204, i64 24
  %r206 = load ptr, ptr %r205
  %r207 = call i8 @bs_str_eq(ptr %r206, ptr @.str_10)
  %r208 = icmp ne i8 %r207, 0
  store i1 %r208, ptr %r203
  br i1 %r208, label %sc_rhs_39, label %sc_end_40
sc_rhs_39:
  %r209 = load i64, ptr %r18
  %r210 = add i64 %r209, 1
  %r211 = load i64, ptr %r10
  %r212 = icmp slt i64 %r210, %r211
  store i1 %r212, ptr %r203
  br label %sc_end_40
sc_end_40:
  %r213 = load i1, ptr %r203
  store i64 0, ptr %r214
  br i1 %r213, label %if_t_41, label %if_e_42
if_t_41:
  %r215 = load ptr, ptr %r5
  %r216 = load i64, ptr %r18
  %r217 = add i64 %r216, 1
  %r218 = getelementptr inbounds i8, ptr %r215, i64 24
  %r219 = load ptr, ptr %r218
  %r220 = getelementptr inbounds i64, ptr %r219, i64 %r217
  %r221 = load i64, ptr %r220
  %r222 = inttoptr i64 %r221 to ptr
  %r223 = getelementptr inbounds i8, ptr %r222, i64 24
  %r224 = load ptr, ptr %r223
  store ptr %r224, ptr %r225
  call void @bs_inc_rc(ptr %r224)
  %r226 = call ptr @bs_list_alloc(i64 0)
  store ptr %r226, ptr %r227
  %r228 = load i1, ptr %r180
  store i64 0, ptr %r229
  br i1 %r228, label %if_t_44, label %if_e_45
if_t_44:
  %r230 = load ptr, ptr %r227
  call void @bs_inc_rc(ptr @.str_11)
  %r231 = ptrtoint ptr @.str_11 to i64
  %r232 = call ptr @bs_list_push(ptr %r230, i64 %r231)
  store ptr %r232, ptr %r227
  store i64 0, ptr %r229
  br label %if_x_46
if_e_45:
  br label %if_x_46
if_x_46:
  %r233 = load i64, ptr %r229
  %r234 = load ptr, ptr %r227
  call void @bs_inc_rc(ptr @.str_12)
  %r235 = ptrtoint ptr @.str_12 to i64
  %r236 = call ptr @bs_list_push(ptr %r234, i64 %r235)
  store ptr %r236, ptr %r227
  %r237 = load i64, ptr %r18
  %r238 = add i64 %r237, 1
  store i64 %r238, ptr %r18
  br label %w_c_47
w_c_47:
  %r241 = load i64, ptr %r18
  %r242 = load i64, ptr %r10
  %r243 = icmp slt i64 %r241, %r242
  store i1 %r243, ptr %r240
  br i1 %r243, label %sc_rhs_50, label %sc_end_51
sc_rhs_50:
  %r244 = load ptr, ptr %r5
  %r245 = load i64, ptr %r18
  %r246 = getelementptr inbounds i8, ptr %r244, i64 24
  %r247 = load ptr, ptr %r246
  %r248 = getelementptr inbounds i64, ptr %r247, i64 %r245
  %r249 = load i64, ptr %r248
  %r250 = inttoptr i64 %r249 to ptr
  %r251 = getelementptr inbounds i8, ptr %r250, i64 24
  %r252 = load ptr, ptr %r251
  %r253 = call i8 @bs_str_eq(ptr %r252, ptr @.str_4)
  %r254 = icmp ne i8 %r253, 0
  %r255 = xor i1 %r254, true
  store i1 %r255, ptr %r240
  br label %sc_end_51
sc_end_51:
  %r256 = load i1, ptr %r240
  store i1 %r256, ptr %r239
  br i1 %r256, label %sc_rhs_52, label %sc_end_53
sc_rhs_52:
  %r257 = load ptr, ptr %r5
  %r258 = load i64, ptr %r18
  %r259 = getelementptr inbounds i8, ptr %r257, i64 24
  %r260 = load ptr, ptr %r259
  %r261 = getelementptr inbounds i64, ptr %r260, i64 %r258
  %r262 = load i64, ptr %r261
  %r263 = inttoptr i64 %r262 to ptr
  %r264 = getelementptr inbounds i8, ptr %r263, i64 24
  %r265 = load ptr, ptr %r264
  %r266 = call i8 @bs_str_eq(ptr %r265, ptr @.str_8)
  %r267 = icmp ne i8 %r266, 0
  %r268 = xor i1 %r267, true
  store i1 %r268, ptr %r239
  br label %sc_end_53
sc_end_53:
  %r269 = load i1, ptr %r239
  br i1 %r269, label %w_b_48, label %w_e_49
w_b_48:
  %r270 = load ptr, ptr %r5
  %r271 = load i64, ptr %r18
  %r272 = getelementptr inbounds i8, ptr %r270, i64 24
  %r273 = load ptr, ptr %r272
  %r274 = getelementptr inbounds i64, ptr %r273, i64 %r271
  %r275 = load i64, ptr %r274
  %r276 = inttoptr i64 %r275 to ptr
  %r277 = getelementptr inbounds i8, ptr %r276, i64 24
  %r278 = load ptr, ptr %r277
  store ptr %r278, ptr %r279
  call void @bs_inc_rc(ptr %r278)
  %r280 = load ptr, ptr %r279
  %r281 = call i8 @bs_str_eq(ptr %r280, ptr @.str_5)
  %r282 = icmp ne i8 %r281, 0
  store i64 0, ptr %r283
  br i1 %r282, label %if_t_54, label %if_e_55
if_t_54:
  %r284 = load ptr, ptr %r227
  call void @bs_inc_rc(ptr @.str_13)
  %r285 = ptrtoint ptr @.str_13 to i64
  %r286 = call ptr @bs_list_push(ptr %r284, i64 %r285)
  store ptr %r286, ptr %r227
  store i64 0, ptr %r283
  br label %if_x_56
if_e_55:
  %r287 = load ptr, ptr %r279
  %r288 = call i8 @bs_str_eq(ptr %r287, ptr @.str_14)
  %r289 = icmp ne i8 %r288, 0
  store i64 0, ptr %r290
  br i1 %r289, label %if_t_57, label %if_e_58
if_t_57:
  %r291 = load ptr, ptr %r227
  call void @bs_inc_rc(ptr @.str_15)
  %r292 = ptrtoint ptr @.str_15 to i64
  %r293 = call ptr @bs_list_push(ptr %r291, i64 %r292)
  store ptr %r293, ptr %r227
  store i64 0, ptr %r290
  br label %if_x_59
if_e_58:
  %r294 = load ptr, ptr %r279
  %r295 = call i8 @bs_str_eq(ptr %r294, ptr @.str_16)
  %r296 = icmp ne i8 %r295, 0
  store i64 0, ptr %r297
  br i1 %r296, label %if_t_60, label %if_e_61
if_t_60:
  %r298 = load ptr, ptr %r227
  call void @bs_inc_rc(ptr @.str_17)
  %r299 = ptrtoint ptr @.str_17 to i64
  %r300 = call ptr @bs_list_push(ptr %r298, i64 %r299)
  store ptr %r300, ptr %r227
  store i64 0, ptr %r297
  br label %if_x_62
if_e_61:
  %r301 = load ptr, ptr %r279
  %r302 = call i8 @bs_str_eq(ptr %r301, ptr @.str_6)
  %r303 = icmp ne i8 %r302, 0
  %r304 = xor i1 %r303, true
  store i64 0, ptr %r305
  br i1 %r304, label %if_t_63, label %if_e_64
if_t_63:
  %r306 = load ptr, ptr %r227
  %r307 = load ptr, ptr %r279
  call void @bs_inc_rc(ptr %r307)
  %r308 = ptrtoint ptr %r307 to i64
  %r309 = call ptr @bs_list_push(ptr %r306, i64 %r308)
  store ptr %r309, ptr %r227
  store i64 0, ptr %r305
  br label %if_x_65
if_e_64:
  br label %if_x_65
if_x_65:
  %r310 = load i64, ptr %r305
  store i64 %r310, ptr %r297
  br label %if_x_62
if_x_62:
  %r311 = load i64, ptr %r297
  store i64 %r311, ptr %r290
  br label %if_x_59
if_x_59:
  %r312 = load i64, ptr %r290
  store i64 %r312, ptr %r283
  br label %if_x_56
if_x_56:
  %r313 = load i64, ptr %r283
  %r314 = load i64, ptr %r18
  %r315 = add i64 %r314, 1
  store i64 %r315, ptr %r18
  %r316 = load ptr, ptr %r279
  call void @bs_dec_rc(ptr %r316)
  br label %w_c_47
w_e_49:
  store i64 0, ptr %r317
  store i1 false, ptr %r318
  %r319 = call ptr @bs_list_alloc(i64 0)
  store ptr %r319, ptr %r320
  br label %w_c_66
w_c_66:
  %r321 = load i64, ptr %r18
  %r322 = load i64, ptr %r10
  %r323 = icmp slt i64 %r321, %r322
  br i1 %r323, label %w_b_67, label %w_e_68
w_b_67:
  %r324 = load ptr, ptr %r5
  %r325 = load i64, ptr %r18
  %r326 = getelementptr inbounds i8, ptr %r324, i64 24
  %r327 = load ptr, ptr %r326
  %r328 = getelementptr inbounds i64, ptr %r327, i64 %r325
  %r329 = load i64, ptr %r328
  %r330 = inttoptr i64 %r329 to ptr
  %r331 = getelementptr inbounds i8, ptr %r330, i64 24
  %r332 = load ptr, ptr %r331
  store ptr %r332, ptr %r333
  call void @bs_inc_rc(ptr %r332)
  %r334 = load ptr, ptr %r333
  %r335 = call i8 @bs_str_eq(ptr %r334, ptr @.str_4)
  %r336 = icmp ne i8 %r335, 0
  store i64 0, ptr %r337
  br i1 %r336, label %if_t_69, label %if_e_70
if_t_69:
  %r338 = load i64, ptr %r317
  %r339 = add i64 %r338, 1
  store i64 %r339, ptr %r317
  store i64 0, ptr %r337
  br label %if_x_71
if_e_70:
  br label %if_x_71
if_x_71:
  %r340 = load i64, ptr %r337
  %r341 = load ptr, ptr %r333
  %r342 = call i8 @bs_str_eq(ptr %r341, ptr @.str_3)
  %r343 = icmp ne i8 %r342, 0
  store i64 0, ptr %r344
  br i1 %r343, label %if_t_72, label %if_e_73
if_t_72:
  %r345 = load i64, ptr %r317
  %r346 = sub i64 %r345, 1
  store i64 %r346, ptr %r317
  %r347 = load i64, ptr %r317
  %r348 = icmp sle i64 %r347, 0
  store i64 0, ptr %r349
  br i1 %r348, label %if_t_75, label %if_e_76
if_t_75:
  %r350 = load i64, ptr %r18
  %r351 = add i64 %r350, 1
  store i64 %r351, ptr %r18
  br label %w_e_68
if_e_76:
  br label %if_x_77
if_x_77:
  %r352 = load i64, ptr %r349
  store i64 %r352, ptr %r344
  br label %if_x_74
if_e_73:
  br label %if_x_74
if_x_74:
  %r353 = load i64, ptr %r344
  %r356 = load ptr, ptr %r333
  %r357 = call i8 @bs_str_eq(ptr %r356, ptr @.str_18)
  %r358 = icmp ne i8 %r357, 0
  store i1 %r358, ptr %r355
  br i1 %r358, label %sc_rhs_78, label %sc_end_79
sc_rhs_78:
  %r359 = load i64, ptr %r18
  %r360 = add i64 %r359, 1
  %r361 = load i64, ptr %r10
  %r362 = icmp slt i64 %r360, %r361
  store i1 %r362, ptr %r355
  br label %sc_end_79
sc_end_79:
  %r363 = load i1, ptr %r355
  store i1 %r363, ptr %r354
  br i1 %r363, label %sc_rhs_80, label %sc_end_81
sc_rhs_80:
  %r364 = load ptr, ptr %r5
  %r365 = load i64, ptr %r18
  %r366 = add i64 %r365, 1
  %r367 = getelementptr inbounds i8, ptr %r364, i64 24
  %r368 = load ptr, ptr %r367
  %r369 = getelementptr inbounds i64, ptr %r368, i64 %r366
  %r370 = load i64, ptr %r369
  %r371 = inttoptr i64 %r370 to ptr
  %r372 = getelementptr inbounds i8, ptr %r371, i64 24
  %r373 = load ptr, ptr %r372
  %r374 = call i8 @bs_str_eq(ptr %r373, ptr @.str_19)
  %r375 = icmp ne i8 %r374, 0
  store i1 %r375, ptr %r354
  br label %sc_end_81
sc_end_81:
  %r376 = load i1, ptr %r354
  store i64 0, ptr %r377
  br i1 %r376, label %if_t_82, label %if_e_83
if_t_82:
  store i1 true, ptr %r318
  store i64 0, ptr %r377
  br label %if_x_84
if_e_83:
  br label %if_x_84
if_x_84:
  %r378 = load i64, ptr %r377
  %r379 = load i64, ptr %r18
  %r380 = add i64 %r379, 1
  store i64 %r380, ptr %r18
  %r381 = load ptr, ptr %r333
  call void @bs_dec_rc(ptr %r381)
  br label %w_c_66
w_e_68:
  %r382 = load ptr, ptr %r17
  %r383 = call ptr @bs_alloc(i32 6, i32 6, i64 48)
  call void @bs_inc_rc(ptr @.str_10)
  %r384 = getelementptr inbounds i8, ptr %r383, i64 16
  store ptr @.str_10, ptr %r384
  %r385 = load i1, ptr %r180
  %r386 = getelementptr inbounds i8, ptr %r383, i64 24
  store i1 %r385, ptr %r386
  %r387 = load ptr, ptr %r225
  call void @bs_inc_rc(ptr %r387)
  %r388 = getelementptr inbounds i8, ptr %r383, i64 32
  store ptr %r387, ptr %r388
  %r389 = load ptr, ptr %r227
  %r390 = call ptr @bs_list_join(ptr %r389, ptr @.str_8)
  call void @bs_inc_rc(ptr %r390)
  %r391 = getelementptr inbounds i8, ptr %r383, i64 40
  store ptr %r390, ptr %r391
  %r392 = load i1, ptr %r318
  %r393 = getelementptr inbounds i8, ptr %r383, i64 48
  store i1 %r392, ptr %r393
  %r394 = load ptr, ptr %r320
  call void @bs_inc_rc(ptr %r394)
  %r395 = getelementptr inbounds i8, ptr %r383, i64 56
  store ptr %r394, ptr %r395
  call void @bs_inc_rc(ptr %r383)
  %r396 = ptrtoint ptr %r383 to i64
  %r397 = call ptr @bs_list_push(ptr %r382, i64 %r396)
  store ptr %r397, ptr %r17
  br label %w_c_1
if_e_42:
  br label %if_x_43
if_x_43:
  %r398 = load i64, ptr %r214
  %r400 = load ptr, ptr %r202
  %r401 = getelementptr inbounds i8, ptr %r400, i64 24
  %r402 = load ptr, ptr %r401
  %r403 = call i8 @bs_str_eq(ptr %r402, ptr @.str_20)
  %r404 = icmp ne i8 %r403, 0
  store i1 %r404, ptr %r399
  br i1 %r404, label %sc_end_86, label %sc_rhs_85
sc_rhs_85:
  %r406 = load ptr, ptr %r202
  %r407 = getelementptr inbounds i8, ptr %r406, i64 24
  %r408 = load ptr, ptr %r407
  %r409 = call i8 @bs_str_eq(ptr %r408, ptr @.str_21)
  %r410 = icmp ne i8 %r409, 0
  store i1 %r410, ptr %r405
  br i1 %r410, label %sc_rhs_87, label %sc_end_88
sc_rhs_87:
  %r411 = load i64, ptr %r18
  %r412 = add i64 %r411, 1
  %r413 = load i64, ptr %r10
  %r414 = icmp slt i64 %r412, %r413
  store i1 %r414, ptr %r405
  br label %sc_end_88
sc_end_88:
  %r415 = load i1, ptr %r405
  store i1 %r415, ptr %r399
  br label %sc_end_86
sc_end_86:
  %r416 = load i1, ptr %r399
  store i64 0, ptr %r417
  br i1 %r416, label %if_t_89, label %if_e_90
if_t_89:
  %r418 = load ptr, ptr %r202
  %r419 = getelementptr inbounds i8, ptr %r418, i64 24
  %r420 = load ptr, ptr %r419
  store ptr %r420, ptr %r421
  call void @bs_inc_rc(ptr %r420)
  %r422 = load ptr, ptr %r5
  %r423 = load i64, ptr %r18
  %r424 = add i64 %r423, 1
  %r425 = getelementptr inbounds i8, ptr %r422, i64 24
  %r426 = load ptr, ptr %r425
  %r427 = getelementptr inbounds i64, ptr %r426, i64 %r424
  %r428 = load i64, ptr %r427
  %r429 = inttoptr i64 %r428 to ptr
  %r430 = getelementptr inbounds i8, ptr %r429, i64 24
  %r431 = load ptr, ptr %r430
  store ptr %r431, ptr %r432
  call void @bs_inc_rc(ptr %r431)
  %r433 = call ptr @bs_list_alloc(i64 0)
  store ptr %r433, ptr %r434
  %r435 = load i1, ptr %r180
  store i64 0, ptr %r436
  br i1 %r435, label %if_t_92, label %if_e_93
if_t_92:
  %r437 = load ptr, ptr %r434
  call void @bs_inc_rc(ptr @.str_11)
  %r438 = ptrtoint ptr @.str_11 to i64
  %r439 = call ptr @bs_list_push(ptr %r437, i64 %r438)
  store ptr %r439, ptr %r434
  store i64 0, ptr %r436
  br label %if_x_94
if_e_93:
  br label %if_x_94
if_x_94:
  %r440 = load i64, ptr %r436
  %r441 = load ptr, ptr %r434
  %r442 = load ptr, ptr %r421
  %r443 = call ptr @bs_str_concat(ptr %r442, ptr @.str_22)
  %r444 = load ptr, ptr %r432
  %r445 = call ptr @bs_str_concat(ptr %r443, ptr %r444)
  call void @bs_inc_rc(ptr %r445)
  %r446 = ptrtoint ptr %r445 to i64
  %r447 = call ptr @bs_list_push(ptr %r441, i64 %r446)
  store ptr %r447, ptr %r434
  %r448 = load i64, ptr %r18
  %r449 = add i64 %r448, 2
  store i64 %r449, ptr %r18
  store i64 0, ptr %r450
  br label %w_c_95
w_c_95:
  %r451 = load i64, ptr %r18
  %r452 = load i64, ptr %r10
  %r453 = icmp slt i64 %r451, %r452
  br i1 %r453, label %w_b_96, label %w_e_97
w_b_96:
  %r454 = load ptr, ptr %r5
  %r455 = load i64, ptr %r18
  %r456 = getelementptr inbounds i8, ptr %r454, i64 24
  %r457 = load ptr, ptr %r456
  %r458 = getelementptr inbounds i64, ptr %r457, i64 %r455
  %r459 = load i64, ptr %r458
  %r460 = inttoptr i64 %r459 to ptr
  %r461 = getelementptr inbounds i8, ptr %r460, i64 24
  %r462 = load ptr, ptr %r461
  store ptr %r462, ptr %r463
  call void @bs_inc_rc(ptr %r462)
  %r464 = load ptr, ptr %r463
  %r465 = call i8 @bs_str_eq(ptr %r464, ptr @.str_4)
  %r466 = icmp ne i8 %r465, 0
  store i64 0, ptr %r467
  br i1 %r466, label %if_t_98, label %if_e_99
if_t_98:
  %r468 = load i64, ptr %r450
  %r469 = add i64 %r468, 1
  store i64 %r469, ptr %r450
  store i64 0, ptr %r467
  br label %if_x_100
if_e_99:
  br label %if_x_100
if_x_100:
  %r470 = load i64, ptr %r467
  %r471 = load ptr, ptr %r463
  %r472 = call i8 @bs_str_eq(ptr %r471, ptr @.str_3)
  %r473 = icmp ne i8 %r472, 0
  store i64 0, ptr %r474
  br i1 %r473, label %if_t_101, label %if_e_102
if_t_101:
  %r475 = load i64, ptr %r450
  %r476 = sub i64 %r475, 1
  store i64 %r476, ptr %r450
  %r477 = load i64, ptr %r450
  %r478 = icmp sle i64 %r477, 0
  store i64 0, ptr %r479
  br i1 %r478, label %if_t_104, label %if_e_105
if_t_104:
  %r480 = load i64, ptr %r18
  %r481 = add i64 %r480, 1
  store i64 %r481, ptr %r18
  br label %w_e_97
if_e_105:
  br label %if_x_106
if_x_106:
  %r482 = load i64, ptr %r479
  store i64 %r482, ptr %r474
  br label %if_x_103
if_e_102:
  br label %if_x_103
if_x_103:
  %r483 = load i64, ptr %r474
  %r484 = load i64, ptr %r18
  %r485 = add i64 %r484, 1
  store i64 %r485, ptr %r18
  %r486 = load ptr, ptr %r463
  call void @bs_dec_rc(ptr %r486)
  br label %w_c_95
w_e_97:
  %r487 = load ptr, ptr %r17
  %r488 = call ptr @bs_alloc(i32 6, i32 6, i64 48)
  %r489 = load ptr, ptr %r421
  call void @bs_inc_rc(ptr %r489)
  %r490 = getelementptr inbounds i8, ptr %r488, i64 16
  store ptr %r489, ptr %r490
  %r491 = load i1, ptr %r180
  %r492 = getelementptr inbounds i8, ptr %r488, i64 24
  store i1 %r491, ptr %r492
  %r493 = load ptr, ptr %r432
  call void @bs_inc_rc(ptr %r493)
  %r494 = getelementptr inbounds i8, ptr %r488, i64 32
  store ptr %r493, ptr %r494
  %r495 = load ptr, ptr %r434
  %r496 = call ptr @bs_list_join(ptr %r495, ptr @.str_8)
  call void @bs_inc_rc(ptr %r496)
  %r497 = getelementptr inbounds i8, ptr %r488, i64 40
  store ptr %r496, ptr %r497
  %r498 = getelementptr inbounds i8, ptr %r488, i64 48
  store i1 false, ptr %r498
  %r499 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r499)
  %r500 = getelementptr inbounds i8, ptr %r488, i64 56
  store ptr %r499, ptr %r500
  call void @bs_inc_rc(ptr %r488)
  %r501 = ptrtoint ptr %r488 to i64
  %r502 = call ptr @bs_list_push(ptr %r487, i64 %r501)
  store ptr %r502, ptr %r17
  br label %w_c_1
if_e_90:
  br label %if_x_91
if_x_91:
  %r503 = load i64, ptr %r417
  %r504 = load i64, ptr %r18
  %r505 = add i64 %r504, 1
  store i64 %r505, ptr %r18
  %r506 = load ptr, ptr %r202
  call void @bs_dec_rc(ptr %r506)
  %r507 = load ptr, ptr %r29
  call void @bs_dec_rc(ptr %r507)
  br label %w_c_1
w_e_3:
  %r508 = call ptr @bs_alloc(i32 6, i32 6, i64 48)
  %r509 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r509)
  %r510 = getelementptr inbounds i8, ptr %r508, i64 16
  store ptr %r509, ptr %r510
  %r511 = load i1, ptr %r11
  %r512 = getelementptr inbounds i8, ptr %r508, i64 24
  store i1 %r511, ptr %r512
  %r513 = load ptr, ptr %r13
  call void @bs_inc_rc(ptr %r513)
  %r514 = getelementptr inbounds i8, ptr %r508, i64 32
  store ptr %r513, ptr %r514
  %r515 = load ptr, ptr %r15
  call void @bs_inc_rc(ptr %r515)
  %r516 = getelementptr inbounds i8, ptr %r508, i64 40
  store ptr %r515, ptr %r516
  %r517 = load ptr, ptr %r17
  call void @bs_inc_rc(ptr %r517)
  %r518 = getelementptr inbounds i8, ptr %r508, i64 48
  store ptr %r517, ptr %r518
  %r519 = load ptr, ptr %r2
  %r520 = call ptr @bs_sha256(ptr %r519)
  call void @bs_inc_rc(ptr %r520)
  %r521 = getelementptr inbounds i8, ptr %r508, i64 56
  store ptr %r520, ptr %r521
  %r522 = load ptr, ptr %r17
  %r523 = icmp ne ptr %r522, %r508
  br i1 %r523, label %arc_d_107, label %arc_s_108
arc_d_107:
  call void @bs_dec_rc(ptr %r522)
  br label %arc_s_108
arc_s_108:
  %r524 = load ptr, ptr %r15
  %r525 = icmp ne ptr %r524, %r508
  br i1 %r525, label %arc_d_109, label %arc_s_110
arc_d_109:
  call void @bs_dec_rc(ptr %r524)
  br label %arc_s_110
arc_s_110:
  %r526 = load ptr, ptr %r13
  %r527 = icmp ne ptr %r526, %r508
  br i1 %r527, label %arc_d_111, label %arc_s_112
arc_d_111:
  call void @bs_dec_rc(ptr %r526)
  br label %arc_s_112
arc_s_112:
  %r528 = load ptr, ptr %r5
  %r529 = icmp ne ptr %r528, %r508
  br i1 %r529, label %arc_d_113, label %arc_s_114
arc_d_113:
  call void @bs_dec_rc(ptr %r528)
  br label %arc_s_114
arc_s_114:
  ret ptr %r508

}

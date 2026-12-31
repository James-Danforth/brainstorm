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
@.str_34 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"ffi = true\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"[capabilities.fs]\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"read =\00" }, align 8
@.str_37 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"write =\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"env =\00" }, align 8
@.str_39 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"http =\00" }, align 8
@.str_40 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"proc =\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Cli\00" }, align 8
@.str_42 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Clock\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Net\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Ffi\00" }, align 8
@.str_45 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"Fs\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Http\00" }, align 8
@.str_47 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Env\00" }, align 8
@.str_48 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Proc\00" }, align 8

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
  %r8 = alloca i1
  %r10 = alloca ptr
  %r12 = alloca ptr
  %r14 = alloca ptr
  %r16 = alloca ptr
  %r18 = alloca ptr
  %r20 = alloca ptr
  %r21 = alloca ptr
  %r29 = alloca i64
  %r30 = alloca ptr
  %r38 = alloca ptr
  %r39 = alloca i1
  %r47 = alloca i64
  %r49 = alloca i1
  %r57 = alloca i64
  %r63 = alloca i64
  %r66 = alloca i64
  %r69 = alloca i64
  %r74 = alloca ptr
  %r84 = alloca ptr
  %r88 = alloca i64
  %r91 = alloca ptr
  %r94 = alloca ptr
  %r97 = alloca ptr
  %r100 = alloca ptr
  %r105 = alloca i64
  %r119 = alloca i64
  %r122 = alloca ptr
  %r126 = alloca i64
  %r144 = alloca i64
  %r161 = alloca ptr
  %r162 = alloca i1
  %r166 = alloca i1
  %r175 = alloca i64
  %r183 = alloca i1
  %r184 = alloca i1
  %r196 = alloca i64
  %r208 = alloca i64
  %r227 = alloca i64
  %r235 = alloca i64
  %r243 = alloca i64
  %r251 = alloca i64
  %r255 = alloca i64
  %r259 = alloca i64
  %r263 = alloca i64
  %r264 = alloca i1
  %r272 = alloca i64
  %r275 = alloca i1
  %r283 = alloca i64
  %r289 = alloca i64
  %r295 = alloca i64
  %r301 = alloca i64
  store ptr %arg_toml_text, ptr %r1
  store ptr @.str_6, ptr %r2
  store ptr @.str_7, ptr %r3
  store ptr @.str_8, ptr %r4
  store i1 false, ptr %r5
  store i1 false, ptr %r6
  store i1 false, ptr %r7
  store i1 false, ptr %r8
  %r9 = call ptr @bs_list_alloc(i64 0)
  store ptr %r9, ptr %r10
  %r11 = call ptr @bs_list_alloc(i64 0)
  store ptr %r11, ptr %r12
  %r13 = call ptr @bs_list_alloc(i64 0)
  store ptr %r13, ptr %r14
  %r15 = call ptr @bs_list_alloc(i64 0)
  store ptr %r15, ptr %r16
  %r17 = call ptr @bs_list_alloc(i64 0)
  store ptr %r17, ptr %r18
  %r19 = call ptr @bs_map_new()
  store ptr %r19, ptr %r20
  store ptr @.str_2, ptr %r21
  %r22 = load ptr, ptr %r1
  %r23 = call ptr @bs_str_lines(ptr %r22)
  %r24 = getelementptr inbounds i8, ptr %r23, i64 12
  %r25 = load i32, ptr %r24
  %r26 = zext i32 %r25 to i64
  %r27 = getelementptr inbounds i8, ptr %r23, i64 24
  %r28 = load ptr, ptr %r27
  store i64 0, ptr %r29
  br label %f_c_1
f_c_1:
  %r31 = load i64, ptr %r29
  %r32 = icmp slt i64 %r31, %r26
  br i1 %r32, label %f_b_2, label %f_e_4
f_b_2:
  %r33 = getelementptr inbounds i64, ptr %r28, i64 %r31
  %r34 = load i64, ptr %r33
  %r35 = inttoptr i64 %r34 to ptr
  store ptr %r35, ptr %r30
  %r36 = load ptr, ptr %r30
  %r37 = call ptr @bs_str_trim(ptr %r36)
  store ptr %r37, ptr %r38
  %r40 = load ptr, ptr %r38
  %r41 = call i8 @bs_str_eq(ptr %r40, ptr @.str_2)
  %r42 = icmp ne i8 %r41, 0
  store i1 %r42, ptr %r39
  br i1 %r42, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r43 = load ptr, ptr %r38
  %r44 = call i8 @bs_str_starts_with(ptr %r43, ptr @.str_9)
  %r45 = icmp ne i8 %r44, 0
  store i1 %r45, ptr %r39
  br label %sc_end_6
sc_end_6:
  %r46 = load i1, ptr %r39
  store i64 0, ptr %r47
  br i1 %r46, label %if_t_7, label %if_e_8
if_t_7:
  br label %f_s_3
if_e_8:
  br label %if_x_9
if_x_9:
  %r48 = load i64, ptr %r47
  %r50 = load ptr, ptr %r38
  %r51 = call i8 @bs_str_starts_with(ptr %r50, ptr @.str_10)
  %r52 = icmp ne i8 %r51, 0
  store i1 %r52, ptr %r49
  br i1 %r52, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r53 = load ptr, ptr %r38
  %r54 = call i8 @bs_str_ends_with(ptr %r53, ptr @.str_11)
  %r55 = icmp ne i8 %r54, 0
  store i1 %r55, ptr %r49
  br label %sc_end_11
sc_end_11:
  %r56 = load i1, ptr %r49
  store i64 0, ptr %r57
  br i1 %r56, label %if_t_12, label %if_e_13
if_t_12:
  %r58 = load ptr, ptr %r38
  call void @bs_inc_rc(ptr %r58)
  store ptr %r58, ptr %r21
  br label %f_s_3
if_e_13:
  br label %if_x_14
if_x_14:
  %r59 = load i64, ptr %r57
  %r60 = load ptr, ptr %r21
  %r61 = call i8 @bs_str_eq(ptr %r60, ptr @.str_12)
  %r62 = icmp ne i8 %r61, 0
  store i64 0, ptr %r63
  br i1 %r62, label %if_t_15, label %if_e_16
if_t_15:
  %r64 = load ptr, ptr %r38
  %r65 = call i64 @bs_str_index_of(ptr %r64, ptr @.str_13)
  store i64 %r65, ptr %r66
  %r67 = load i64, ptr %r66
  %r68 = icmp sgt i64 %r67, 0
  store i64 0, ptr %r69
  br i1 %r68, label %if_t_18, label %if_e_19
if_t_18:
  %r70 = load ptr, ptr %r38
  %r71 = load i64, ptr %r66
  %r72 = call ptr @bs_str_slice(ptr %r70, i64 0, i64 %r71)
  %r73 = call ptr @bs_str_trim(ptr %r72)
  store ptr %r73, ptr %r74
  %r75 = load ptr, ptr %r38
  %r76 = load i64, ptr %r66
  %r77 = add i64 %r76, 1
  %r78 = load ptr, ptr %r38
  %r79 = getelementptr inbounds i8, ptr %r78, i64 12
  %r80 = load i32, ptr %r79
  %r81 = zext i32 %r80 to i64
  %r82 = call ptr @bs_str_slice(ptr %r75, i64 %r77, i64 %r81)
  %r83 = call ptr @bs_str_trim(ptr %r82)
  store ptr %r83, ptr %r84
  %r85 = load ptr, ptr %r84
  %r86 = call i8 @bs_str_starts_with(ptr %r85, ptr @.str_14)
  %r87 = icmp ne i8 %r86, 0
  store i64 0, ptr %r88
  br i1 %r87, label %if_t_21, label %if_e_22
if_t_21:
  %r89 = load ptr, ptr %r84
  %r90 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r89, ptr @.str_15)
  store ptr %r90, ptr %r91
  %r92 = load ptr, ptr %r84
  %r93 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r92, ptr @.str_16)
  store ptr %r93, ptr %r94
  %r95 = load ptr, ptr %r84
  %r96 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r95, ptr @.str_17)
  store ptr %r96, ptr %r97
  %r98 = load ptr, ptr %r84
  %r99 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r98, ptr @.str_18)
  store ptr %r99, ptr %r100
  %r101 = load ptr, ptr %r97
  %r102 = call i8 @bs_str_eq(ptr %r101, ptr @.str_2)
  %r103 = icmp ne i8 %r102, 0
  %r104 = xor i1 %r103, true
  store i64 0, ptr %r105
  br i1 %r104, label %if_t_24, label %if_e_25
if_t_24:
  %r106 = load ptr, ptr %r20
  %r107 = load ptr, ptr %r74
  %r108 = load ptr, ptr %r97
  %r109 = call ptr @bs_str_concat(ptr @.str_19, ptr %r108)
  %r110 = call ptr @bs_str_concat(ptr %r109, ptr @.str_9)
  %r111 = load ptr, ptr %r100
  %r112 = call ptr @bs_str_concat(ptr %r110, ptr %r111)
  call void @bs_inc_rc(ptr %r112)
  %r113 = ptrtoint ptr %r112 to i64
  %r114 = call ptr @bs_map_set_mut(ptr %r106, ptr %r107, i64 %r113)
  store ptr %r114, ptr %r20
  store i64 0, ptr %r105
  br label %if_x_26
if_e_25:
  %r115 = load ptr, ptr %r91
  %r116 = call i8 @bs_str_eq(ptr %r115, ptr @.str_2)
  %r117 = icmp ne i8 %r116, 0
  %r118 = xor i1 %r117, true
  store i64 0, ptr %r119
  br i1 %r118, label %if_t_27, label %if_e_28
if_t_27:
  %r120 = load ptr, ptr %r84
  %r121 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r120, ptr @.str_20)
  store ptr %r121, ptr %r122
  %r123 = load ptr, ptr %r122
  %r124 = call i8 @bs_str_eq(ptr %r123, ptr @.str_2)
  %r125 = icmp ne i8 %r124, 0
  store i64 0, ptr %r126
  br i1 %r125, label %if_t_30, label %if_e_31
if_t_30:
  %r127 = load ptr, ptr %r84
  %r128 = call ptr @bs_fn_core_manifest_bs_extract_kv_str(ptr %r127, ptr @.str_21)
  store ptr %r128, ptr %r122
  store i64 0, ptr %r126
  br label %if_x_32
if_e_31:
  br label %if_x_32
if_x_32:
  %r129 = load i64, ptr %r126
  %r130 = load ptr, ptr %r20
  %r131 = load ptr, ptr %r74
  %r132 = load ptr, ptr %r91
  %r133 = call ptr @bs_str_concat(ptr @.str_22, ptr %r132)
  %r134 = call ptr @bs_str_concat(ptr %r133, ptr @.str_9)
  %r135 = load ptr, ptr %r122
  %r136 = call ptr @bs_str_concat(ptr %r134, ptr %r135)
  call void @bs_inc_rc(ptr %r136)
  %r137 = ptrtoint ptr %r136 to i64
  %r138 = call ptr @bs_map_set_mut(ptr %r130, ptr %r131, i64 %r137)
  store ptr %r138, ptr %r20
  %r139 = load ptr, ptr %r122
  call void @bs_dec_rc(ptr %r139)
  store i64 0, ptr %r119
  br label %if_x_29
if_e_28:
  %r140 = load ptr, ptr %r94
  %r141 = call i8 @bs_str_eq(ptr %r140, ptr @.str_2)
  %r142 = icmp ne i8 %r141, 0
  %r143 = xor i1 %r142, true
  store i64 0, ptr %r144
  br i1 %r143, label %if_t_33, label %if_e_34
if_t_33:
  %r145 = load ptr, ptr %r20
  %r146 = load ptr, ptr %r74
  %r147 = load ptr, ptr %r94
  %r148 = call ptr @bs_str_concat(ptr @.str_23, ptr %r147)
  call void @bs_inc_rc(ptr %r148)
  %r149 = ptrtoint ptr %r148 to i64
  %r150 = call ptr @bs_map_set_mut(ptr %r145, ptr %r146, i64 %r149)
  store ptr %r150, ptr %r20
  store i64 0, ptr %r144
  br label %if_x_35
if_e_34:
  br label %if_x_35
if_x_35:
  %r151 = load i64, ptr %r144
  store i64 %r151, ptr %r119
  br label %if_x_29
if_x_29:
  %r152 = load i64, ptr %r119
  store i64 %r152, ptr %r105
  br label %if_x_26
if_x_26:
  %r153 = load i64, ptr %r105
  %r154 = load ptr, ptr %r100
  call void @bs_dec_rc(ptr %r154)
  %r155 = load ptr, ptr %r97
  call void @bs_dec_rc(ptr %r155)
  %r156 = load ptr, ptr %r94
  call void @bs_dec_rc(ptr %r156)
  %r157 = load ptr, ptr %r91
  call void @bs_dec_rc(ptr %r157)
  store i64 %r153, ptr %r88
  br label %if_x_23
if_e_22:
  %r158 = load ptr, ptr %r84
  %r159 = call ptr @bs_str_replace(ptr %r158, ptr @.str_3, ptr @.str_2)
  %r160 = call ptr @bs_str_trim(ptr %r159)
  store ptr %r160, ptr %r161
  %r163 = load ptr, ptr %r161
  %r164 = call i8 @bs_str_ends_with(ptr %r163, ptr @.str_24)
  %r165 = icmp ne i8 %r164, 0
  store i1 %r165, ptr %r162
  br i1 %r165, label %sc_rhs_36, label %sc_end_37
sc_rhs_36:
  %r167 = load ptr, ptr %r161
  %r168 = call i8 @bs_str_starts_with(ptr %r167, ptr @.str_25)
  %r169 = icmp ne i8 %r168, 0
  store i1 %r169, ptr %r166
  br i1 %r169, label %sc_end_39, label %sc_rhs_38
sc_rhs_38:
  %r170 = load ptr, ptr %r161
  %r171 = call i8 @bs_str_starts_with(ptr %r170, ptr @.str_26)
  %r172 = icmp ne i8 %r171, 0
  store i1 %r172, ptr %r166
  br label %sc_end_39
sc_end_39:
  %r173 = load i1, ptr %r166
  store i1 %r173, ptr %r162
  br label %sc_end_37
sc_end_37:
  %r174 = load i1, ptr %r162
  store i64 0, ptr %r175
  br i1 %r174, label %if_t_40, label %if_e_41
if_t_40:
  %r176 = load ptr, ptr %r20
  %r177 = load ptr, ptr %r74
  %r178 = load ptr, ptr %r161
  %r179 = call ptr @bs_str_concat(ptr @.str_19, ptr %r178)
  %r180 = call ptr @bs_str_concat(ptr %r179, ptr @.str_9)
  call void @bs_inc_rc(ptr %r180)
  %r181 = ptrtoint ptr %r180 to i64
  %r182 = call ptr @bs_map_set_mut(ptr %r176, ptr %r177, i64 %r181)
  store ptr %r182, ptr %r20
  store i64 0, ptr %r175
  br label %if_x_42
if_e_41:
  %r185 = load ptr, ptr %r161
  %r186 = call i8 @bs_str_starts_with(ptr %r185, ptr @.str_25)
  %r187 = icmp ne i8 %r186, 0
  store i1 %r187, ptr %r184
  br i1 %r187, label %sc_end_44, label %sc_rhs_43
sc_rhs_43:
  %r188 = load ptr, ptr %r161
  %r189 = call i8 @bs_str_starts_with(ptr %r188, ptr @.str_26)
  %r190 = icmp ne i8 %r189, 0
  store i1 %r190, ptr %r184
  br label %sc_end_44
sc_end_44:
  %r191 = load i1, ptr %r184
  store i1 %r191, ptr %r183
  br i1 %r191, label %sc_end_46, label %sc_rhs_45
sc_rhs_45:
  %r192 = load ptr, ptr %r161
  %r193 = call i8 @bs_str_starts_with(ptr %r192, ptr @.str_27)
  %r194 = icmp ne i8 %r193, 0
  store i1 %r194, ptr %r183
  br label %sc_end_46
sc_end_46:
  %r195 = load i1, ptr %r183
  store i64 0, ptr %r196
  br i1 %r195, label %if_t_47, label %if_e_48
if_t_47:
  %r197 = load ptr, ptr %r20
  %r198 = load ptr, ptr %r74
  %r199 = load ptr, ptr %r161
  %r200 = call ptr @bs_str_concat(ptr @.str_22, ptr %r199)
  %r201 = call ptr @bs_str_concat(ptr %r200, ptr @.str_9)
  call void @bs_inc_rc(ptr %r201)
  %r202 = ptrtoint ptr %r201 to i64
  %r203 = call ptr @bs_map_set_mut(ptr %r197, ptr %r198, i64 %r202)
  store ptr %r203, ptr %r20
  store i64 0, ptr %r196
  br label %if_x_49
if_e_48:
  %r204 = load ptr, ptr %r161
  %r205 = call i8 @bs_str_eq(ptr %r204, ptr @.str_2)
  %r206 = icmp ne i8 %r205, 0
  %r207 = xor i1 %r206, true
  store i64 0, ptr %r208
  br i1 %r207, label %if_t_50, label %if_e_51
if_t_50:
  %r209 = load ptr, ptr %r20
  %r210 = load ptr, ptr %r74
  %r211 = load ptr, ptr %r161
  %r212 = call ptr @bs_str_concat(ptr @.str_23, ptr %r211)
  call void @bs_inc_rc(ptr %r212)
  %r213 = ptrtoint ptr %r212 to i64
  %r214 = call ptr @bs_map_set_mut(ptr %r209, ptr %r210, i64 %r213)
  store ptr %r214, ptr %r20
  store i64 0, ptr %r208
  br label %if_x_52
if_e_51:
  br label %if_x_52
if_x_52:
  %r215 = load i64, ptr %r208
  store i64 %r215, ptr %r196
  br label %if_x_49
if_x_49:
  %r216 = load i64, ptr %r196
  store i64 %r216, ptr %r175
  br label %if_x_42
if_x_42:
  %r217 = load i64, ptr %r175
  %r218 = load ptr, ptr %r161
  call void @bs_dec_rc(ptr %r218)
  store i64 %r217, ptr %r88
  br label %if_x_23
if_x_23:
  %r219 = load i64, ptr %r88
  %r220 = load ptr, ptr %r84
  call void @bs_dec_rc(ptr %r220)
  %r221 = load ptr, ptr %r74
  call void @bs_dec_rc(ptr %r221)
  store i64 %r219, ptr %r69
  br label %if_x_20
if_e_19:
  br label %if_x_20
if_x_20:
  %r222 = load i64, ptr %r69
  br label %f_s_3
if_e_16:
  br label %if_x_17
if_x_17:
  %r223 = load i64, ptr %r63
  %r224 = load ptr, ptr %r38
  %r225 = call i8 @bs_str_starts_with(ptr %r224, ptr @.str_28)
  %r226 = icmp ne i8 %r225, 0
  store i64 0, ptr %r227
  br i1 %r226, label %if_t_53, label %if_e_54
if_t_53:
  %r228 = load ptr, ptr %r38
  %r229 = call ptr @bs_str_replace(ptr %r228, ptr @.str_28, ptr @.str_2)
  %r230 = call ptr @bs_str_replace(ptr %r229, ptr @.str_3, ptr @.str_2)
  %r231 = call ptr @bs_str_trim(ptr %r230)
  store ptr %r231, ptr %r2
  store i64 0, ptr %r227
  br label %if_x_55
if_e_54:
  %r232 = load ptr, ptr %r38
  %r233 = call i8 @bs_str_starts_with(ptr %r232, ptr @.str_29)
  %r234 = icmp ne i8 %r233, 0
  store i64 0, ptr %r235
  br i1 %r234, label %if_t_56, label %if_e_57
if_t_56:
  %r236 = load ptr, ptr %r38
  %r237 = call ptr @bs_str_replace(ptr %r236, ptr @.str_29, ptr @.str_2)
  %r238 = call ptr @bs_str_replace(ptr %r237, ptr @.str_3, ptr @.str_2)
  %r239 = call ptr @bs_str_trim(ptr %r238)
  store ptr %r239, ptr %r3
  store i64 0, ptr %r235
  br label %if_x_58
if_e_57:
  %r240 = load ptr, ptr %r38
  %r241 = call i8 @bs_str_starts_with(ptr %r240, ptr @.str_30)
  %r242 = icmp ne i8 %r241, 0
  store i64 0, ptr %r243
  br i1 %r242, label %if_t_59, label %if_e_60
if_t_59:
  %r244 = load ptr, ptr %r38
  %r245 = call ptr @bs_str_replace(ptr %r244, ptr @.str_30, ptr @.str_2)
  %r246 = call ptr @bs_str_replace(ptr %r245, ptr @.str_3, ptr @.str_2)
  %r247 = call ptr @bs_str_trim(ptr %r246)
  store ptr %r247, ptr %r4
  store i64 0, ptr %r243
  br label %if_x_61
if_e_60:
  %r248 = load ptr, ptr %r38
  %r249 = call i8 @bs_str_eq(ptr %r248, ptr @.str_31)
  %r250 = icmp ne i8 %r249, 0
  store i64 0, ptr %r251
  br i1 %r250, label %if_t_62, label %if_e_63
if_t_62:
  store i1 true, ptr %r5
  store i64 0, ptr %r251
  br label %if_x_64
if_e_63:
  %r252 = load ptr, ptr %r38
  %r253 = call i8 @bs_str_eq(ptr %r252, ptr @.str_32)
  %r254 = icmp ne i8 %r253, 0
  store i64 0, ptr %r255
  br i1 %r254, label %if_t_65, label %if_e_66
if_t_65:
  store i1 true, ptr %r6
  store i64 0, ptr %r255
  br label %if_x_67
if_e_66:
  %r256 = load ptr, ptr %r38
  %r257 = call i8 @bs_str_eq(ptr %r256, ptr @.str_33)
  %r258 = icmp ne i8 %r257, 0
  store i64 0, ptr %r259
  br i1 %r258, label %if_t_68, label %if_e_69
if_t_68:
  store i1 true, ptr %r7
  store i64 0, ptr %r259
  br label %if_x_70
if_e_69:
  %r260 = load ptr, ptr %r38
  %r261 = call i8 @bs_str_eq(ptr %r260, ptr @.str_34)
  %r262 = icmp ne i8 %r261, 0
  store i64 0, ptr %r263
  br i1 %r262, label %if_t_71, label %if_e_72
if_t_71:
  store i1 true, ptr %r8
  store i64 0, ptr %r263
  br label %if_x_73
if_e_72:
  %r265 = load ptr, ptr %r21
  %r266 = call i8 @bs_str_eq(ptr %r265, ptr @.str_35)
  %r267 = icmp ne i8 %r266, 0
  store i1 %r267, ptr %r264
  br i1 %r267, label %sc_rhs_74, label %sc_end_75
sc_rhs_74:
  %r268 = load ptr, ptr %r38
  %r269 = call i8 @bs_str_starts_with(ptr %r268, ptr @.str_36)
  %r270 = icmp ne i8 %r269, 0
  store i1 %r270, ptr %r264
  br label %sc_end_75
sc_end_75:
  %r271 = load i1, ptr %r264
  store i64 0, ptr %r272
  br i1 %r271, label %if_t_76, label %if_e_77
if_t_76:
  %r273 = load ptr, ptr %r38
  %r274 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r273)
  store ptr %r274, ptr %r10
  store i64 0, ptr %r272
  br label %if_x_78
if_e_77:
  %r276 = load ptr, ptr %r21
  %r277 = call i8 @bs_str_eq(ptr %r276, ptr @.str_35)
  %r278 = icmp ne i8 %r277, 0
  store i1 %r278, ptr %r275
  br i1 %r278, label %sc_rhs_79, label %sc_end_80
sc_rhs_79:
  %r279 = load ptr, ptr %r38
  %r280 = call i8 @bs_str_starts_with(ptr %r279, ptr @.str_37)
  %r281 = icmp ne i8 %r280, 0
  store i1 %r281, ptr %r275
  br label %sc_end_80
sc_end_80:
  %r282 = load i1, ptr %r275
  store i64 0, ptr %r283
  br i1 %r282, label %if_t_81, label %if_e_82
if_t_81:
  %r284 = load ptr, ptr %r38
  %r285 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r284)
  store ptr %r285, ptr %r12
  store i64 0, ptr %r283
  br label %if_x_83
if_e_82:
  %r286 = load ptr, ptr %r38
  %r287 = call i8 @bs_str_starts_with(ptr %r286, ptr @.str_38)
  %r288 = icmp ne i8 %r287, 0
  store i64 0, ptr %r289
  br i1 %r288, label %if_t_84, label %if_e_85
if_t_84:
  %r290 = load ptr, ptr %r38
  %r291 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r290)
  store ptr %r291, ptr %r14
  store i64 0, ptr %r289
  br label %if_x_86
if_e_85:
  %r292 = load ptr, ptr %r38
  %r293 = call i8 @bs_str_starts_with(ptr %r292, ptr @.str_39)
  %r294 = icmp ne i8 %r293, 0
  store i64 0, ptr %r295
  br i1 %r294, label %if_t_87, label %if_e_88
if_t_87:
  %r296 = load ptr, ptr %r38
  %r297 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r296)
  store ptr %r297, ptr %r16
  store i64 0, ptr %r295
  br label %if_x_89
if_e_88:
  %r298 = load ptr, ptr %r38
  %r299 = call i8 @bs_str_starts_with(ptr %r298, ptr @.str_40)
  %r300 = icmp ne i8 %r299, 0
  store i64 0, ptr %r301
  br i1 %r300, label %if_t_90, label %if_e_91
if_t_90:
  %r302 = load ptr, ptr %r38
  %r303 = call ptr @bs_fn_core_manifest_bs_parse_str_array(ptr %r302)
  store ptr %r303, ptr %r18
  store i64 0, ptr %r301
  br label %if_x_92
if_e_91:
  br label %if_x_92
if_x_92:
  %r304 = load i64, ptr %r301
  store i64 %r304, ptr %r295
  br label %if_x_89
if_x_89:
  %r305 = load i64, ptr %r295
  store i64 %r305, ptr %r289
  br label %if_x_86
if_x_86:
  %r306 = load i64, ptr %r289
  store i64 %r306, ptr %r283
  br label %if_x_83
if_x_83:
  %r307 = load i64, ptr %r283
  store i64 %r307, ptr %r272
  br label %if_x_78
if_x_78:
  %r308 = load i64, ptr %r272
  store i64 %r308, ptr %r263
  br label %if_x_73
if_x_73:
  %r309 = load i64, ptr %r263
  store i64 %r309, ptr %r259
  br label %if_x_70
if_x_70:
  %r310 = load i64, ptr %r259
  store i64 %r310, ptr %r255
  br label %if_x_67
if_x_67:
  %r311 = load i64, ptr %r255
  store i64 %r311, ptr %r251
  br label %if_x_64
if_x_64:
  %r312 = load i64, ptr %r251
  store i64 %r312, ptr %r243
  br label %if_x_61
if_x_61:
  %r313 = load i64, ptr %r243
  store i64 %r313, ptr %r235
  br label %if_x_58
if_x_58:
  %r314 = load i64, ptr %r235
  store i64 %r314, ptr %r227
  br label %if_x_55
if_x_55:
  %r315 = load i64, ptr %r227
  %r316 = load ptr, ptr %r38
  call void @bs_dec_rc(ptr %r316)
  br label %f_s_3
f_s_3:
  %r317 = add i64 %r31, 1
  store i64 %r317, ptr %r29
  br label %f_c_1
f_e_4:
  %r318 = call ptr @bs_alloc(i32 6, i32 13, i64 104)
  %r319 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r319)
  %r320 = getelementptr inbounds i8, ptr %r318, i64 16
  store ptr %r319, ptr %r320
  %r321 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r321)
  %r322 = getelementptr inbounds i8, ptr %r318, i64 24
  store ptr %r321, ptr %r322
  %r323 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r323)
  %r324 = getelementptr inbounds i8, ptr %r318, i64 32
  store ptr %r323, ptr %r324
  %r325 = load i1, ptr %r5
  %r326 = getelementptr inbounds i8, ptr %r318, i64 40
  store i1 %r325, ptr %r326
  %r327 = load i1, ptr %r6
  %r328 = getelementptr inbounds i8, ptr %r318, i64 48
  store i1 %r327, ptr %r328
  %r329 = load i1, ptr %r7
  %r330 = getelementptr inbounds i8, ptr %r318, i64 56
  store i1 %r329, ptr %r330
  %r331 = load i1, ptr %r8
  %r332 = getelementptr inbounds i8, ptr %r318, i64 64
  store i1 %r331, ptr %r332
  %r333 = load ptr, ptr %r10
  call void @bs_inc_rc(ptr %r333)
  %r334 = getelementptr inbounds i8, ptr %r318, i64 72
  store ptr %r333, ptr %r334
  %r335 = load ptr, ptr %r12
  call void @bs_inc_rc(ptr %r335)
  %r336 = getelementptr inbounds i8, ptr %r318, i64 80
  store ptr %r335, ptr %r336
  %r337 = load ptr, ptr %r14
  call void @bs_inc_rc(ptr %r337)
  %r338 = getelementptr inbounds i8, ptr %r318, i64 88
  store ptr %r337, ptr %r338
  %r339 = load ptr, ptr %r16
  call void @bs_inc_rc(ptr %r339)
  %r340 = getelementptr inbounds i8, ptr %r318, i64 96
  store ptr %r339, ptr %r340
  %r341 = load ptr, ptr %r18
  call void @bs_inc_rc(ptr %r341)
  %r342 = getelementptr inbounds i8, ptr %r318, i64 104
  store ptr %r341, ptr %r342
  %r343 = load ptr, ptr %r20
  call void @bs_inc_rc(ptr %r343)
  %r344 = getelementptr inbounds i8, ptr %r318, i64 112
  store ptr %r343, ptr %r344
  %r345 = load ptr, ptr %r20
  %r346 = icmp ne ptr %r345, %r318
  br i1 %r346, label %arc_d_93, label %arc_s_94
arc_d_93:
  call void @bs_dec_rc(ptr %r345)
  br label %arc_s_94
arc_s_94:
  %r347 = load ptr, ptr %r18
  %r348 = icmp ne ptr %r347, %r318
  br i1 %r348, label %arc_d_95, label %arc_s_96
arc_d_95:
  call void @bs_dec_rc(ptr %r347)
  br label %arc_s_96
arc_s_96:
  %r349 = load ptr, ptr %r16
  %r350 = icmp ne ptr %r349, %r318
  br i1 %r350, label %arc_d_97, label %arc_s_98
arc_d_97:
  call void @bs_dec_rc(ptr %r349)
  br label %arc_s_98
arc_s_98:
  %r351 = load ptr, ptr %r14
  %r352 = icmp ne ptr %r351, %r318
  br i1 %r352, label %arc_d_99, label %arc_s_100
arc_d_99:
  call void @bs_dec_rc(ptr %r351)
  br label %arc_s_100
arc_s_100:
  %r353 = load ptr, ptr %r12
  %r354 = icmp ne ptr %r353, %r318
  br i1 %r354, label %arc_d_101, label %arc_s_102
arc_d_101:
  call void @bs_dec_rc(ptr %r353)
  br label %arc_s_102
arc_s_102:
  %r355 = load ptr, ptr %r10
  %r356 = icmp ne ptr %r355, %r318
  br i1 %r356, label %arc_d_103, label %arc_s_104
arc_d_103:
  call void @bs_dec_rc(ptr %r355)
  br label %arc_s_104
arc_s_104:
  ret ptr %r318

}

define i1 @bs_fn_core_manifest_bs_manifest_allows(ptr %arg_m, ptr %arg_cap) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca i64
  %r31 = alloca i1
  store ptr %arg_m, ptr %r1
  store ptr %arg_cap, ptr %r2
  %r3 = load ptr, ptr %r2
  store i64 0, ptr %r4
  %r5 = call i8 @bs_str_eq(ptr %r3, ptr @.str_41)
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
  %r11 = call i8 @bs_str_eq(ptr %r3, ptr @.str_42)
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
  %r17 = call i8 @bs_str_eq(ptr %r3, ptr @.str_43)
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
  %r23 = call i8 @bs_str_eq(ptr %r3, ptr @.str_44)
  %r24 = icmp ne i8 %r23, 0
  br i1 %r24, label %m_arm_8, label %m_next_9
m_arm_8:
  %r25 = load ptr, ptr %r1
  %r26 = getelementptr inbounds i8, ptr %r25, i64 64
  %r27 = load i1, ptr %r26
  %r28 = zext i1 %r27 to i64
  store i64 %r28, ptr %r4
  br label %m_end_1
m_next_9:
  %r29 = call i8 @bs_str_eq(ptr %r3, ptr @.str_45)
  %r30 = icmp ne i8 %r29, 0
  br i1 %r30, label %m_arm_10, label %m_next_11
m_arm_10:
  %r32 = load ptr, ptr %r1
  %r33 = getelementptr inbounds i8, ptr %r32, i64 72
  %r34 = load ptr, ptr %r33
  %r35 = getelementptr inbounds i8, ptr %r34, i64 12
  %r36 = load i32, ptr %r35
  %r37 = zext i32 %r36 to i64
  %r38 = icmp sgt i64 %r37, 0
  store i1 %r38, ptr %r31
  br i1 %r38, label %sc_end_13, label %sc_rhs_12
sc_rhs_12:
  %r39 = load ptr, ptr %r1
  %r40 = getelementptr inbounds i8, ptr %r39, i64 80
  %r41 = load ptr, ptr %r40
  %r42 = getelementptr inbounds i8, ptr %r41, i64 12
  %r43 = load i32, ptr %r42
  %r44 = zext i32 %r43 to i64
  %r45 = icmp sgt i64 %r44, 0
  store i1 %r45, ptr %r31
  br label %sc_end_13
sc_end_13:
  %r46 = load i1, ptr %r31
  %r47 = zext i1 %r46 to i64
  store i64 %r47, ptr %r4
  br label %m_end_1
m_next_11:
  %r48 = call i8 @bs_str_eq(ptr %r3, ptr @.str_46)
  %r49 = icmp ne i8 %r48, 0
  br i1 %r49, label %m_arm_14, label %m_next_15
m_arm_14:
  %r50 = load ptr, ptr %r1
  %r51 = getelementptr inbounds i8, ptr %r50, i64 96
  %r52 = load ptr, ptr %r51
  %r53 = getelementptr inbounds i8, ptr %r52, i64 12
  %r54 = load i32, ptr %r53
  %r55 = zext i32 %r54 to i64
  %r56 = icmp sgt i64 %r55, 0
  %r57 = zext i1 %r56 to i64
  store i64 %r57, ptr %r4
  br label %m_end_1
m_next_15:
  %r58 = call i8 @bs_str_eq(ptr %r3, ptr @.str_47)
  %r59 = icmp ne i8 %r58, 0
  br i1 %r59, label %m_arm_16, label %m_next_17
m_arm_16:
  %r60 = load ptr, ptr %r1
  %r61 = getelementptr inbounds i8, ptr %r60, i64 88
  %r62 = load ptr, ptr %r61
  %r63 = getelementptr inbounds i8, ptr %r62, i64 12
  %r64 = load i32, ptr %r63
  %r65 = zext i32 %r64 to i64
  %r66 = icmp sgt i64 %r65, 0
  %r67 = zext i1 %r66 to i64
  store i64 %r67, ptr %r4
  br label %m_end_1
m_next_17:
  %r68 = call i8 @bs_str_eq(ptr %r3, ptr @.str_48)
  %r69 = icmp ne i8 %r68, 0
  br i1 %r69, label %m_arm_18, label %m_next_19
m_arm_18:
  %r70 = load ptr, ptr %r1
  %r71 = getelementptr inbounds i8, ptr %r70, i64 104
  %r72 = load ptr, ptr %r71
  %r73 = getelementptr inbounds i8, ptr %r72, i64 12
  %r74 = load i32, ptr %r73
  %r75 = zext i32 %r74 to i64
  %r76 = icmp sgt i64 %r75, 0
  %r77 = zext i1 %r76 to i64
  store i64 %r77, ptr %r4
  br label %m_end_1
m_next_19:
  %r78 = zext i1 false to i64
  store i64 %r78, ptr %r4
  br label %m_end_1
m_end_1:
  %r79 = load i64, ptr %r4
  %r80 = icmp ne i64 %r79, 0
  ret i1 %r80

}

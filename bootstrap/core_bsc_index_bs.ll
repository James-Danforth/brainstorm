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
declare ptr @bs_fn_core_lsp_bs_lsp_word_at(ptr, i64, i64)
declare ptr @bs_fn_core_lsp_bs_lsp_diagnostics_notif(ptr, ptr, ptr, ptr)
declare ptr @bs_fn_core_parser_bs_parse_module_summary(ptr, ptr)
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
declare ptr @bs_fn_core_editor_bs_materialize_map_file(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_runtime_decls()
declare i1 @bs_fn_core_editor_bs_is_ident_byte(i64)
declare ptr @bs_fn_core_lsp_bs_lsp_frame(ptr)
declare ptr @bs_fn_core_editor_bs_rename_in_source(ptr, ptr, ptr)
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
declare ptr @bs_fn_core_editor_bs_mod_path_from_rel(ptr)
declare ptr @bs_fn_core_editor_bs_extract_symbol_source(ptr, ptr)
declare i64 @bs_fn_core_editor_bs_count_callers(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_show_symbol_report(ptr, ptr, ptr)
declare i64 @bs_fn_core_lexer_bs_count_tokens(ptr)
declare ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr, ptr)
declare i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_hover_text(ptr, ptr)
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_put(ptr, ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr)

@.str_1 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"BSI1\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c":\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c" (\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c")\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"BSP1\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c", \00" }, align 8
@.str_8 = private constant { i64, i32, i32, [46 x i8] } { i64 -1, i32 1, i32 45, [46 x i8] c"// Auto-generated by `brainstorm embed` from \00" }, align 8
@.str_9 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"B -> \00" }, align 8
@.str_10 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"B)\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"pub fn \00" }, align 8
@.str_12 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"_compressed() -> List<int> {\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"  [\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"]\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"}\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"_bytes() -> Bytes {\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"  let src = \00" }, align 8
@.str_18 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"_compressed()\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"  let n = src.len()\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"  let mut out_len = 0\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"  let mut sh = 0\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"  let mut p = 0\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"  while p < n {\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"    let b = src[p]\00" }, align 8
@.str_25 = private constant { i64, i32, i32, [42 x i8] } { i64 -1, i32 1, i32 41, [42 x i8] c"    out_len = out_len | ((b & 127) << sh)\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"    p += 1\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"    if (b & 128) == 0 { break }\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"    sh += 7\00" }, align 8
@.str_29 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"  }\00" }, align 8
@.str_30 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"  let out = Bytes.alloc(out_len)\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"  let mut op = 0\00" }, align 8
@.str_32 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c"  while p < n && op < out_len {\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"    let tag = src[p]\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c"    if (tag & 128) != 0 {\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c"      let ml = tag & 127\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"      let mut dist = 0\00" }, align 8
@.str_37 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"      let mut dsh = 0\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"      while p < n {\00" }, align 8
@.str_39 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"        let db = src[p]\00" }, align 8
@.str_40 = private constant { i64, i32, i32, [42 x i8] } { i64 -1, i32 1, i32 41, [42 x i8] c"        dist = dist | ((db & 127) << dsh)\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"        p += 1\00" }, align 8
@.str_42 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"        if (db & 128) == 0 { break }\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"        dsh += 7\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"      }\00" }, align 8
@.str_45 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"      let mut k = 0\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"      while k < ml && op < out_len {\00" }, align 8
@.str_47 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c"        out.set(op, out.get(op - dist))\00" }, align 8
@.str_48 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"        op += 1\00" }, align 8
@.str_49 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"        k += 1\00" }, align 8
@.str_50 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"    } else {\00" }, align 8
@.str_51 = private constant { i64, i32, i32, [47 x i8] } { i64 -1, i32 1, i32 46, [47 x i8] c"      while k < tag && p < n && op < out_len {\00" }, align 8
@.str_52 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c"        out.set(op, src[p])\00" }, align 8
@.str_53 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"    }\00" }, align 8
@.str_54 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"  out\00" }, align 8
@.str_55 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8

define internal i64 @bs_fn_core_bsc_index_bs_bsi_push_varint(ptr %arg_bb, i64 %arg_n_in) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r5 = alloca i64
  %r8 = alloca i64
  store ptr %arg_bb, ptr %r1
  store i64 %arg_n_in, ptr %r2
  %r3 = load i64, ptr %r2
  %r4 = icmp slt i64 %r3, 0
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  store i64 0, ptr %r5
  br label %if_x_3
if_e_2:
  %r6 = load i64, ptr %r2
  store i64 %r6, ptr %r5
  br label %if_x_3
if_x_3:
  %r7 = load i64, ptr %r5
  store i64 %r7, ptr %r8
  br label %w_c_4
w_c_4:
  %r9 = load i64, ptr %r8
  %r10 = icmp sge i64 %r9, 128
  br i1 %r10, label %w_b_5, label %w_e_6
w_b_5:
  %r11 = load ptr, ptr %r1
  %r12 = load i64, ptr %r8
  %r13 = and i64 %r12, 127
  %r14 = or i64 %r13, 128
  call void @bs_bytebuf_push(ptr %r11, i64 %r14)
  %r15 = load i64, ptr %r8
  %r16 = ashr i64 %r15, 7
  store i64 %r16, ptr %r8
  br label %w_c_4
w_e_6:
  %r17 = load ptr, ptr %r1
  %r18 = load i64, ptr %r8
  %r19 = and i64 %r18, 127
  call void @bs_bytebuf_push(ptr %r17, i64 %r19)
  ret i64 0

}

define internal ptr @bs_fn_core_bsc_index_bs_bsi_read_varint(ptr %arg_raw, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r4 = alloca i64
  %r6 = alloca i64
  %r11 = alloca i64
  %r21 = alloca i64
  %r33 = alloca i64
  store ptr %arg_raw, ptr %r1
  store i64 %arg_pos, ptr %r2
  store i64 0, ptr %r3
  store i64 0, ptr %r4
  %r5 = load i64, ptr %r2
  store i64 %r5, ptr %r6
  %r7 = load ptr, ptr %r1
  %r8 = getelementptr inbounds i8, ptr %r7, i64 12
  %r9 = load i32, ptr %r8
  %r10 = zext i32 %r9 to i64
  store i64 %r10, ptr %r11
  br label %w_c_1
w_c_1:
  %r12 = load i64, ptr %r6
  %r13 = load i64, ptr %r11
  %r14 = icmp slt i64 %r12, %r13
  br i1 %r14, label %w_b_2, label %w_e_3
w_b_2:
  %r15 = load ptr, ptr %r1
  %r16 = load i64, ptr %r6
  %r17 = add i64 %r16, 16
  %r18 = getelementptr inbounds i8, ptr %r15, i64 %r17
  %r19 = load i8, ptr %r18
  %r20 = zext i8 %r19 to i64
  store i64 %r20, ptr %r21
  %r22 = load i64, ptr %r3
  %r23 = load i64, ptr %r21
  %r24 = and i64 %r23, 127
  %r25 = load i64, ptr %r4
  %r26 = shl i64 %r24, %r25
  %r27 = or i64 %r22, %r26
  store i64 %r27, ptr %r3
  %r28 = load i64, ptr %r6
  %r29 = add i64 %r28, 1
  store i64 %r29, ptr %r6
  %r30 = load i64, ptr %r21
  %r31 = and i64 %r30, 128
  %r32 = icmp eq i64 %r31, 0
  store i64 0, ptr %r33
  br i1 %r32, label %if_t_4, label %if_e_5
if_t_4:
  br label %w_e_3
if_e_5:
  br label %if_x_6
if_x_6:
  %r34 = load i64, ptr %r33
  %r35 = load i64, ptr %r4
  %r36 = add i64 %r35, 7
  store i64 %r36, ptr %r4
  br label %w_c_1
w_e_3:
  %r37 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r38 = load i64, ptr %r3
  %r39 = getelementptr inbounds i8, ptr %r37, i64 16
  store i64 %r38, ptr %r39
  %r40 = load i64, ptr %r6
  %r41 = getelementptr inbounds i8, ptr %r37, i64 24
  store i64 %r40, ptr %r41
  ret ptr %r37

}

define internal i64 @bs_fn_core_bsc_index_bs_bsi_push_str(ptr %arg_bb, ptr %arg_s) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  store ptr %arg_bb, ptr %r1
  store ptr %arg_s, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = call ptr @bs_bytes_from_str(ptr %r3)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r1
  %r7 = load ptr, ptr %r5
  %r8 = getelementptr inbounds i8, ptr %r7, i64 12
  %r9 = load i32, ptr %r8
  %r10 = zext i32 %r9 to i64
  %r11 = call i64 @bs_fn_core_bsc_index_bs_bsi_push_varint(ptr %r6, i64 %r10)
  %r12 = load ptr, ptr %r1
  %r13 = load ptr, ptr %r5
  call void @bs_bytebuf_push_bytes(ptr %r12, ptr %r13)
  %r14 = load ptr, ptr %r5
  call void @bs_dec_rc(ptr %r14)
  ret i64 0

}

define internal ptr @bs_fn_core_bsc_index_bs_bsi_read_str(ptr %arg_raw, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r6 = alloca ptr
  %r19 = alloca ptr
  store ptr %arg_raw, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = call ptr @bs_fn_core_bsc_index_bs_bsi_read_varint(ptr %r3, i64 %r4)
  store ptr %r5, ptr %r6
  %r7 = load ptr, ptr %r1
  %r8 = load ptr, ptr %r6
  %r9 = getelementptr inbounds i8, ptr %r8, i64 24
  %r10 = load i64, ptr %r9
  %r11 = load ptr, ptr %r6
  %r12 = getelementptr inbounds i8, ptr %r11, i64 24
  %r13 = load i64, ptr %r12
  %r14 = load ptr, ptr %r6
  %r15 = getelementptr inbounds i8, ptr %r14, i64 16
  %r16 = load i64, ptr %r15
  %r17 = add i64 %r13, %r16
  %r18 = call ptr @bs_bytes_slice(ptr %r7, i64 %r10, i64 %r17)
  store ptr %r18, ptr %r19
  %r20 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r21 = load ptr, ptr %r19
  %r22 = getelementptr inbounds i8, ptr %r21, i64 12
  %r23 = load i32, ptr %r22
  %r24 = zext i32 %r23 to i64
  %r25 = getelementptr inbounds i8, ptr %r21, i64 16
  %r26 = call ptr @bs_str_new(ptr %r25, i64 %r24)
  call void @bs_inc_rc(ptr %r26)
  %r27 = getelementptr inbounds i8, ptr %r20, i64 16
  store ptr %r26, ptr %r27
  %r28 = load ptr, ptr %r6
  %r29 = getelementptr inbounds i8, ptr %r28, i64 24
  %r30 = load i64, ptr %r29
  %r31 = load ptr, ptr %r6
  %r32 = getelementptr inbounds i8, ptr %r31, i64 16
  %r33 = load i64, ptr %r32
  %r34 = add i64 %r30, %r33
  %r35 = getelementptr inbounds i8, ptr %r20, i64 24
  store i64 %r34, ptr %r35
  %r36 = load ptr, ptr %r19
  %r37 = icmp ne ptr %r36, %r20
  br i1 %r37, label %arc_d_1, label %arc_s_2
arc_d_1:
  call void @bs_dec_rc(ptr %r36)
  br label %arc_s_2
arc_s_2:
  %r38 = load ptr, ptr %r6
  %r39 = icmp ne ptr %r38, %r20
  br i1 %r39, label %arc_d_3, label %arc_s_4
arc_d_3:
  call void @bs_dec_rc(ptr %r38)
  br label %arc_s_4
arc_s_4:
  ret ptr %r20

}

define internal i1 @bs_fn_core_bsc_index_bs_bsi_is_ident(i64 %arg_b) {
entry:
  %r1 = alloca i64
  %r2 = alloca i1
  %r3 = alloca i1
  %r4 = alloca i1
  %r5 = alloca i1
  %r11 = alloca i1
  %r18 = alloca i1
  store i64 %arg_b, ptr %r1
  %r6 = load i64, ptr %r1
  %r7 = icmp sge i64 %r6, 65
  store i1 %r7, ptr %r5
  br i1 %r7, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r8 = load i64, ptr %r1
  %r9 = icmp sle i64 %r8, 90
  store i1 %r9, ptr %r5
  br label %sc_end_2
sc_end_2:
  %r10 = load i1, ptr %r5
  store i1 %r10, ptr %r4
  br i1 %r10, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r12 = load i64, ptr %r1
  %r13 = icmp sge i64 %r12, 97
  store i1 %r13, ptr %r11
  br i1 %r13, label %sc_rhs_5, label %sc_end_6
sc_rhs_5:
  %r14 = load i64, ptr %r1
  %r15 = icmp sle i64 %r14, 122
  store i1 %r15, ptr %r11
  br label %sc_end_6
sc_end_6:
  %r16 = load i1, ptr %r11
  store i1 %r16, ptr %r4
  br label %sc_end_4
sc_end_4:
  %r17 = load i1, ptr %r4
  store i1 %r17, ptr %r3
  br i1 %r17, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r19 = load i64, ptr %r1
  %r20 = icmp sge i64 %r19, 48
  store i1 %r20, ptr %r18
  br i1 %r20, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r21 = load i64, ptr %r1
  %r22 = icmp sle i64 %r21, 57
  store i1 %r22, ptr %r18
  br label %sc_end_10
sc_end_10:
  %r23 = load i1, ptr %r18
  store i1 %r23, ptr %r3
  br label %sc_end_8
sc_end_8:
  %r24 = load i1, ptr %r3
  store i1 %r24, ptr %r2
  br i1 %r24, label %sc_end_12, label %sc_rhs_11
sc_rhs_11:
  %r25 = load i64, ptr %r1
  %r26 = icmp eq i64 %r25, 95
  store i1 %r26, ptr %r2
  br label %sc_end_12
sc_end_12:
  %r27 = load i1, ptr %r2
  ret i1 %r27

}

define internal ptr @bs_fn_core_bsc_index_bs_bsi_extract_tokens(ptr %arg_line) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r8 = alloca i64
  %r9 = alloca i64
  %r20 = alloca i64
  %r22 = alloca i64
  %r23 = alloca i1
  %r41 = alloca i64
  store ptr %arg_line, ptr %r1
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
  %r19 = call i1 @bs_fn_core_bsc_index_bs_bsi_is_ident(i64 %r18)
  store i64 0, ptr %r20
  br i1 %r19, label %if_t_4, label %if_e_5
if_t_4:
  %r21 = load i64, ptr %r9
  store i64 %r21, ptr %r22
  br label %w_c_7
w_c_7:
  %r24 = load i64, ptr %r9
  %r25 = load i64, ptr %r8
  %r26 = icmp slt i64 %r24, %r25
  store i1 %r26, ptr %r23
  br i1 %r26, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r27 = load ptr, ptr %r1
  %r28 = load i64, ptr %r9
  %r29 = add i64 %r28, 16
  %r30 = getelementptr inbounds i8, ptr %r27, i64 %r29
  %r31 = load i8, ptr %r30
  %r32 = zext i8 %r31 to i64
  %r33 = call i1 @bs_fn_core_bsc_index_bs_bsi_is_ident(i64 %r32)
  store i1 %r33, ptr %r23
  br label %sc_end_11
sc_end_11:
  %r34 = load i1, ptr %r23
  br i1 %r34, label %w_b_8, label %w_e_9
w_b_8:
  %r35 = load i64, ptr %r9
  %r36 = add i64 %r35, 1
  store i64 %r36, ptr %r9
  br label %w_c_7
w_e_9:
  %r37 = load i64, ptr %r9
  %r38 = load i64, ptr %r22
  %r39 = sub i64 %r37, %r38
  %r40 = icmp sge i64 %r39, 2
  store i64 0, ptr %r41
  br i1 %r40, label %if_t_12, label %if_e_13
if_t_12:
  %r42 = load ptr, ptr %r3
  %r43 = load ptr, ptr %r1
  %r44 = load i64, ptr %r22
  %r45 = load i64, ptr %r9
  %r46 = call ptr @bs_str_slice(ptr %r43, i64 %r44, i64 %r45)
  %r47 = call ptr @bs_str_lower(ptr %r46)
  call void @bs_inc_rc(ptr %r47)
  %r48 = ptrtoint ptr %r47 to i64
  %r49 = call ptr @bs_list_push(ptr %r42, i64 %r48)
  store ptr %r49, ptr %r3
  store i64 0, ptr %r41
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r50 = load i64, ptr %r41
  store i64 %r50, ptr %r20
  br label %if_x_6
if_e_5:
  %r51 = load i64, ptr %r9
  %r52 = add i64 %r51, 1
  store i64 %r52, ptr %r9
  store i64 0, ptr %r20
  br label %if_x_6
if_x_6:
  %r53 = load i64, ptr %r20
  br label %w_c_1
w_e_3:
  %r54 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r54)
  %r55 = load ptr, ptr %r3
  %r56 = icmp ne ptr %r55, %r54
  br i1 %r56, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r55)
  br label %arc_s_16
arc_s_16:
  ret ptr %r54

}

define ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr %arg_sources) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r7 = alloca i64
  %r21 = alloca ptr
  %r28 = alloca ptr
  %r33 = alloca ptr
  %r36 = alloca ptr
  %r37 = alloca i64
  %r52 = alloca ptr
  %r54 = alloca ptr
  %r61 = alloca i64
  %r62 = alloca ptr
  %r74 = alloca i64
  %r83 = alloca i64
  %r87 = alloca i64
  %r93 = alloca ptr
  %r95 = alloca i64
  %r107 = alloca i64
  %r131 = alloca ptr
  %r146 = alloca i64
  %r147 = alloca ptr
  %r159 = alloca ptr
  %r172 = alloca i64
  %r173 = alloca ptr
  %r188 = alloca ptr
  %r194 = alloca ptr
  %r201 = alloca i64
  %r208 = alloca i64
  %r209 = alloca i64
  store ptr %arg_sources, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_map_keys(ptr %r2)
  store ptr %r3, ptr %r4
  %r5 = call ptr @bs_map_new()
  store ptr %r5, ptr %r6
  store i64 0, ptr %r7
  br label %w_c_1
w_c_1:
  %r8 = load i64, ptr %r7
  %r9 = load ptr, ptr %r4
  %r10 = getelementptr inbounds i8, ptr %r9, i64 12
  %r11 = load i32, ptr %r10
  %r12 = zext i32 %r11 to i64
  %r13 = icmp slt i64 %r8, %r12
  br i1 %r13, label %w_b_2, label %w_e_3
w_b_2:
  %r14 = load ptr, ptr %r4
  %r15 = load i64, ptr %r7
  %r16 = getelementptr inbounds i8, ptr %r14, i64 24
  %r17 = load ptr, ptr %r16
  %r18 = getelementptr inbounds i64, ptr %r17, i64 %r15
  %r19 = load i64, ptr %r18
  %r20 = inttoptr i64 %r19 to ptr
  store ptr %r20, ptr %r21
  call void @bs_inc_rc(ptr %r20)
  %r22 = load ptr, ptr %r1
  %r23 = load ptr, ptr %r21
  %r24 = call ptr @bs_map_get(ptr %r22, ptr %r23)
  %r25 = getelementptr inbounds i8, ptr %r24, i64 16
  %r26 = load i64, ptr %r25
  %r27 = icmp eq i64 %r26, 0
  br i1 %r27, label %coal_fb_4, label %coal_ok_5
coal_fb_4:
  store ptr @.str_1, ptr %r28
  br label %coal_end_6
coal_ok_5:
  %r29 = getelementptr inbounds i8, ptr %r24, i64 24
  %r30 = load i64, ptr %r29
  %r31 = inttoptr i64 %r30 to ptr
  store ptr %r31, ptr %r28
  br label %coal_end_6
coal_end_6:
  %r32 = load ptr, ptr %r28
  store ptr %r32, ptr %r33
  call void @bs_inc_rc(ptr %r32)
  %r34 = load ptr, ptr %r33
  %r35 = call ptr @bs_str_lines(ptr %r34)
  store ptr %r35, ptr %r36
  store i64 0, ptr %r37
  br label %w_c_7
w_c_7:
  %r38 = load i64, ptr %r37
  %r39 = load ptr, ptr %r36
  %r40 = getelementptr inbounds i8, ptr %r39, i64 12
  %r41 = load i32, ptr %r40
  %r42 = zext i32 %r41 to i64
  %r43 = icmp slt i64 %r38, %r42
  br i1 %r43, label %w_b_8, label %w_e_9
w_b_8:
  %r44 = load ptr, ptr %r36
  %r45 = load i64, ptr %r37
  %r46 = getelementptr inbounds i8, ptr %r44, i64 24
  %r47 = load ptr, ptr %r46
  %r48 = getelementptr inbounds i64, ptr %r47, i64 %r45
  %r49 = load i64, ptr %r48
  %r50 = inttoptr i64 %r49 to ptr
  %r51 = call ptr @bs_fn_core_bsc_index_bs_bsi_extract_tokens(ptr %r50)
  store ptr %r51, ptr %r52
  %r53 = call ptr @bs_map_new()
  store ptr %r53, ptr %r54
  %r55 = load ptr, ptr %r52
  %r56 = getelementptr inbounds i8, ptr %r55, i64 12
  %r57 = load i32, ptr %r56
  %r58 = zext i32 %r57 to i64
  %r59 = getelementptr inbounds i8, ptr %r55, i64 24
  %r60 = load ptr, ptr %r59
  store i64 0, ptr %r61
  br label %f_c_10
f_c_10:
  %r63 = load i64, ptr %r61
  %r64 = icmp slt i64 %r63, %r58
  br i1 %r64, label %f_b_11, label %f_e_13
f_b_11:
  %r65 = getelementptr inbounds i64, ptr %r60, i64 %r63
  %r66 = load i64, ptr %r65
  %r67 = inttoptr i64 %r66 to ptr
  store ptr %r67, ptr %r62
  %r68 = load ptr, ptr %r54
  %r69 = load ptr, ptr %r62
  %r70 = call i8 @bs_map_has(ptr %r68, ptr %r69)
  %r71 = icmp ne i8 %r70, 0
  %r73 = xor i1 %r71, true
  store i64 0, ptr %r74
  br i1 %r73, label %if_t_14, label %if_e_15
if_t_14:
  %r75 = load ptr, ptr %r54
  %r76 = load ptr, ptr %r62
  %r77 = call ptr @bs_map_set_mut(ptr %r75, ptr %r76, i64 1)
  store ptr %r77, ptr %r54
  %r78 = load i64, ptr %r7
  %r79 = shl i64 %r78, 20
  %r80 = load i64, ptr %r37
  %r81 = add i64 %r80, 1
  %r82 = or i64 %r79, %r81
  store i64 %r82, ptr %r83
  %r84 = load ptr, ptr %r6
  %r85 = load ptr, ptr %r62
  %r86 = call ptr @bs_map_get(ptr %r84, ptr %r85)
  store i64 0, ptr %r87
  %r88 = getelementptr inbounds i8, ptr %r86, i64 16
  %r89 = load i64, ptr %r88
  %r90 = icmp eq i64 %r89, 1
  br i1 %r90, label %m_arm_18, label %m_next_19
m_arm_18:
  %r91 = getelementptr inbounds i8, ptr %r86, i64 24
  %r92 = load i64, ptr %r91
  %r94 = inttoptr i64 %r92 to ptr
  store ptr %r94, ptr %r93
  store i64 0, ptr %r95
  br i1 true, label %if_t_20, label %if_e_21
if_t_20:
  %r96 = load ptr, ptr %r6
  %r97 = load ptr, ptr %r62
  %r98 = load ptr, ptr %r93
  %r99 = load i64, ptr %r83
  %r100 = call ptr @bs_list_push(ptr %r98, i64 %r99)
  call void @bs_inc_rc(ptr %r100)
  %r101 = ptrtoint ptr %r100 to i64
  %r102 = call ptr @bs_map_set_mut(ptr %r96, ptr %r97, i64 %r101)
  store ptr %r102, ptr %r6
  store i64 0, ptr %r95
  br label %if_x_22
if_e_21:
  br label %if_x_22
if_x_22:
  %r103 = load i64, ptr %r95
  store i64 %r103, ptr %r87
  br label %m_end_17
m_next_19:
  %r104 = getelementptr inbounds i8, ptr %r86, i64 16
  %r105 = load i64, ptr %r104
  %r106 = icmp eq i64 %r105, 0
  br i1 %r106, label %m_arm_23, label %m_next_24
m_arm_23:
  store i64 0, ptr %r107
  br i1 true, label %if_t_25, label %if_e_26
if_t_25:
  %r108 = load ptr, ptr %r6
  %r109 = load ptr, ptr %r62
  %r110 = call ptr @bs_list_alloc(i64 1)
  %r111 = getelementptr inbounds i8, ptr %r110, i64 24
  %r112 = load ptr, ptr %r111
  %r113 = load i64, ptr %r83
  %r114 = getelementptr inbounds i64, ptr %r112, i64 0
  store i64 %r113, ptr %r114
  call void @bs_inc_rc(ptr %r110)
  %r115 = ptrtoint ptr %r110 to i64
  %r116 = call ptr @bs_map_set_mut(ptr %r108, ptr %r109, i64 %r115)
  store ptr %r116, ptr %r6
  store i64 0, ptr %r107
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r117 = load i64, ptr %r107
  store i64 %r117, ptr %r87
  br label %m_end_17
m_next_24:
  br label %m_end_17
m_end_17:
  %r118 = load i64, ptr %r87
  store i64 %r118, ptr %r74
  br label %if_x_16
if_e_15:
  br label %if_x_16
if_x_16:
  %r119 = load i64, ptr %r74
  br label %f_s_12
f_s_12:
  %r120 = add i64 %r63, 1
  store i64 %r120, ptr %r61
  br label %f_c_10
f_e_13:
  %r121 = load i64, ptr %r37
  %r122 = add i64 %r121, 1
  store i64 %r122, ptr %r37
  %r123 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r123)
  %r124 = load ptr, ptr %r52
  call void @bs_dec_rc(ptr %r124)
  br label %w_c_7
w_e_9:
  %r125 = load i64, ptr %r7
  %r126 = add i64 %r125, 1
  store i64 %r126, ptr %r7
  %r127 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r127)
  %r128 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r128)
  %r129 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r129)
  br label %w_c_1
w_e_3:
  %r130 = call ptr @bs_bytebuf_new()
  store ptr %r130, ptr %r131
  %r132 = load ptr, ptr %r131
  %r133 = call ptr @bs_bytes_from_str(ptr @.str_2)
  call void @bs_bytebuf_push_bytes(ptr %r132, ptr %r133)
  %r134 = load ptr, ptr %r131
  %r135 = load ptr, ptr %r4
  %r136 = getelementptr inbounds i8, ptr %r135, i64 12
  %r137 = load i32, ptr %r136
  %r138 = zext i32 %r137 to i64
  %r139 = call i64 @bs_fn_core_bsc_index_bs_bsi_push_varint(ptr %r134, i64 %r138)
  %r140 = load ptr, ptr %r4
  %r141 = getelementptr inbounds i8, ptr %r140, i64 12
  %r142 = load i32, ptr %r141
  %r143 = zext i32 %r142 to i64
  %r144 = getelementptr inbounds i8, ptr %r140, i64 24
  %r145 = load ptr, ptr %r144
  store i64 0, ptr %r146
  br label %f_c_28
f_c_28:
  %r148 = load i64, ptr %r146
  %r149 = icmp slt i64 %r148, %r143
  br i1 %r149, label %f_b_29, label %f_e_31
f_b_29:
  %r150 = getelementptr inbounds i64, ptr %r145, i64 %r148
  %r151 = load i64, ptr %r150
  %r152 = inttoptr i64 %r151 to ptr
  store ptr %r152, ptr %r147
  %r153 = load ptr, ptr %r131
  %r154 = load ptr, ptr %r147
  %r155 = call i64 @bs_fn_core_bsc_index_bs_bsi_push_str(ptr %r153, ptr %r154)
  br label %f_s_30
f_s_30:
  %r156 = add i64 %r148, 1
  store i64 %r156, ptr %r146
  br label %f_c_28
f_e_31:
  %r157 = load ptr, ptr %r6
  %r158 = call ptr @bs_map_keys(ptr %r157)
  store ptr %r158, ptr %r159
  %r160 = load ptr, ptr %r131
  %r161 = load ptr, ptr %r159
  %r162 = getelementptr inbounds i8, ptr %r161, i64 12
  %r163 = load i32, ptr %r162
  %r164 = zext i32 %r163 to i64
  %r165 = call i64 @bs_fn_core_bsc_index_bs_bsi_push_varint(ptr %r160, i64 %r164)
  %r166 = load ptr, ptr %r159
  %r167 = getelementptr inbounds i8, ptr %r166, i64 12
  %r168 = load i32, ptr %r167
  %r169 = zext i32 %r168 to i64
  %r170 = getelementptr inbounds i8, ptr %r166, i64 24
  %r171 = load ptr, ptr %r170
  store i64 0, ptr %r172
  br label %f_c_32
f_c_32:
  %r174 = load i64, ptr %r172
  %r175 = icmp slt i64 %r174, %r169
  br i1 %r175, label %f_b_33, label %f_e_35
f_b_33:
  %r176 = getelementptr inbounds i64, ptr %r171, i64 %r174
  %r177 = load i64, ptr %r176
  %r178 = inttoptr i64 %r177 to ptr
  store ptr %r178, ptr %r173
  %r179 = load ptr, ptr %r131
  %r180 = load ptr, ptr %r173
  %r181 = call i64 @bs_fn_core_bsc_index_bs_bsi_push_str(ptr %r179, ptr %r180)
  %r182 = load ptr, ptr %r6
  %r183 = load ptr, ptr %r173
  %r184 = call ptr @bs_map_get(ptr %r182, ptr %r183)
  %r185 = getelementptr inbounds i8, ptr %r184, i64 16
  %r186 = load i64, ptr %r185
  %r187 = icmp eq i64 %r186, 0
  br i1 %r187, label %coal_fb_36, label %coal_ok_37
coal_fb_36:
  %r189 = call ptr @bs_list_alloc(i64 0)
  store ptr %r189, ptr %r188
  br label %coal_end_38
coal_ok_37:
  %r190 = getelementptr inbounds i8, ptr %r184, i64 24
  %r191 = load i64, ptr %r190
  %r192 = inttoptr i64 %r191 to ptr
  store ptr %r192, ptr %r188
  br label %coal_end_38
coal_end_38:
  %r193 = load ptr, ptr %r188
  store ptr %r193, ptr %r194
  call void @bs_inc_rc(ptr %r193)
  %r195 = load ptr, ptr %r131
  %r196 = load ptr, ptr %r194
  %r197 = getelementptr inbounds i8, ptr %r196, i64 12
  %r198 = load i32, ptr %r197
  %r199 = zext i32 %r198 to i64
  %r200 = call i64 @bs_fn_core_bsc_index_bs_bsi_push_varint(ptr %r195, i64 %r199)
  store i64 0, ptr %r201
  %r202 = load ptr, ptr %r194
  %r203 = getelementptr inbounds i8, ptr %r202, i64 12
  %r204 = load i32, ptr %r203
  %r205 = zext i32 %r204 to i64
  %r206 = getelementptr inbounds i8, ptr %r202, i64 24
  %r207 = load ptr, ptr %r206
  store i64 0, ptr %r208
  br label %f_c_39
f_c_39:
  %r210 = load i64, ptr %r208
  %r211 = icmp slt i64 %r210, %r205
  br i1 %r211, label %f_b_40, label %f_e_42
f_b_40:
  %r212 = getelementptr inbounds i64, ptr %r207, i64 %r210
  %r213 = load i64, ptr %r212
  store i64 %r213, ptr %r209
  %r214 = load ptr, ptr %r131
  %r215 = load i64, ptr %r209
  %r216 = load i64, ptr %r201
  %r217 = sub i64 %r215, %r216
  %r218 = call i64 @bs_fn_core_bsc_index_bs_bsi_push_varint(ptr %r214, i64 %r217)
  %r219 = load i64, ptr %r209
  store i64 %r219, ptr %r201
  br label %f_s_41
f_s_41:
  %r220 = add i64 %r210, 1
  store i64 %r220, ptr %r208
  br label %f_c_39
f_e_42:
  %r221 = load ptr, ptr %r194
  call void @bs_dec_rc(ptr %r221)
  br label %f_s_34
f_s_34:
  %r222 = add i64 %r174, 1
  store i64 %r222, ptr %r172
  br label %f_c_32
f_e_35:
  %r223 = load ptr, ptr %r131
  %r224 = call ptr @bs_bytebuf_to_bytes(ptr %r223)
  %r225 = load ptr, ptr %r159
  %r226 = icmp ne ptr %r225, %r224
  br i1 %r226, label %arc_d_43, label %arc_s_44
arc_d_43:
  call void @bs_dec_rc(ptr %r225)
  br label %arc_s_44
arc_s_44:
  %r227 = load ptr, ptr %r131
  %r228 = icmp ne ptr %r227, %r224
  br i1 %r228, label %arc_d_45, label %arc_s_46
arc_d_45:
  call void @bs_dec_rc(ptr %r227)
  br label %arc_s_46
arc_s_46:
  %r229 = load ptr, ptr %r6
  %r230 = icmp ne ptr %r229, %r224
  br i1 %r230, label %arc_d_47, label %arc_s_48
arc_d_47:
  call void @bs_dec_rc(ptr %r229)
  br label %arc_s_48
arc_s_48:
  %r231 = load ptr, ptr %r4
  %r232 = icmp ne ptr %r231, %r224
  br i1 %r232, label %arc_d_49, label %arc_s_50
arc_d_49:
  call void @bs_dec_rc(ptr %r231)
  br label %arc_s_50
arc_s_50:
  ret ptr %r224

}

define ptr @bs_fn_core_bsc_index_bs_search_index_bsc(ptr %arg_idx, ptr %arg_query) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r20 = alloca i64
  %r27 = alloca ptr
  %r31 = alloca i64
  %r39 = alloca ptr
  %r43 = alloca i64
  %r45 = alloca ptr
  %r46 = alloca i64
  %r55 = alloca ptr
  %r71 = alloca ptr
  %r76 = alloca ptr
  %r77 = alloca i64
  %r86 = alloca ptr
  %r90 = alloca ptr
  %r96 = alloca ptr
  %r100 = alloca i1
  %r110 = alloca i1
  %r111 = alloca i64
  %r112 = alloca i64
  %r121 = alloca ptr
  %r131 = alloca i64
  %r134 = alloca i64
  %r137 = alloca i64
  %r138 = alloca i1
  %r148 = alloca i64
  %r156 = alloca ptr
  store ptr %arg_idx, ptr %r1
  store ptr %arg_query, ptr %r2
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds i8, ptr %r4, i64 12
  %r6 = load i32, ptr %r5
  %r7 = zext i32 %r6 to i64
  %r8 = icmp slt i64 %r7, 4
  store i1 %r8, ptr %r3
  br i1 %r8, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r9 = load ptr, ptr %r1
  %r10 = call ptr @bs_bytes_slice(ptr %r9, i64 0, i64 4)
  %r11 = getelementptr inbounds i8, ptr %r10, i64 12
  %r12 = load i32, ptr %r11
  %r13 = zext i32 %r12 to i64
  %r14 = getelementptr inbounds i8, ptr %r10, i64 16
  %r15 = call ptr @bs_str_new(ptr %r14, i64 %r13)
  %r16 = call i8 @bs_str_eq(ptr %r15, ptr @.str_2)
  %r17 = icmp ne i8 %r16, 0
  %r18 = xor i1 %r17, true
  store i1 %r18, ptr %r3
  br label %sc_end_2
sc_end_2:
  %r19 = load i1, ptr %r3
  store i64 0, ptr %r20
  br i1 %r19, label %if_t_3, label %if_e_4
if_t_3:
  %r21 = call ptr @bs_list_alloc(i64 0)
  ret ptr %r21
if_e_4:
  br label %if_x_5
if_x_5:
  %r22 = load i64, ptr %r20
  %r23 = inttoptr i64 %r22 to ptr
  %r24 = load ptr, ptr %r2
  %r25 = call ptr @bs_str_trim(ptr %r24)
  %r26 = call ptr @bs_str_lower(ptr %r25)
  store ptr %r26, ptr %r27
  %r28 = load ptr, ptr %r27
  %r29 = call i8 @bs_str_eq(ptr %r28, ptr @.str_1)
  %r30 = icmp ne i8 %r29, 0
  store i64 0, ptr %r31
  br i1 %r30, label %if_t_6, label %if_e_7
if_t_6:
  %r32 = call ptr @bs_list_alloc(i64 0)
  %r33 = load ptr, ptr %r27
  %r34 = icmp ne ptr %r33, %r32
  br i1 %r34, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r33)
  br label %arc_s_10
arc_s_10:
  ret ptr %r32
if_e_7:
  br label %if_x_8
if_x_8:
  %r35 = load i64, ptr %r31
  %r36 = inttoptr i64 %r35 to ptr
  %r37 = load ptr, ptr %r1
  %r38 = call ptr @bs_fn_core_bsc_index_bs_bsi_read_varint(ptr %r37, i64 4)
  store ptr %r38, ptr %r39
  %r40 = load ptr, ptr %r39
  %r41 = getelementptr inbounds i8, ptr %r40, i64 24
  %r42 = load i64, ptr %r41
  store i64 %r42, ptr %r43
  %r44 = call ptr @bs_list_alloc(i64 0)
  store ptr %r44, ptr %r45
  store i64 0, ptr %r46
  br label %w_c_11
w_c_11:
  %r47 = load i64, ptr %r46
  %r48 = load ptr, ptr %r39
  %r49 = getelementptr inbounds i8, ptr %r48, i64 16
  %r50 = load i64, ptr %r49
  %r51 = icmp slt i64 %r47, %r50
  br i1 %r51, label %w_b_12, label %w_e_13
w_b_12:
  %r52 = load ptr, ptr %r1
  %r53 = load i64, ptr %r43
  %r54 = call ptr @bs_fn_core_bsc_index_bs_bsi_read_str(ptr %r52, i64 %r53)
  store ptr %r54, ptr %r55
  %r56 = load ptr, ptr %r45
  %r57 = load ptr, ptr %r55
  %r58 = getelementptr inbounds i8, ptr %r57, i64 16
  %r59 = load ptr, ptr %r58
  call void @bs_inc_rc(ptr %r59)
  %r60 = ptrtoint ptr %r59 to i64
  %r61 = call ptr @bs_list_push(ptr %r56, i64 %r60)
  store ptr %r61, ptr %r45
  %r62 = load ptr, ptr %r55
  %r63 = getelementptr inbounds i8, ptr %r62, i64 24
  %r64 = load i64, ptr %r63
  store i64 %r64, ptr %r43
  %r65 = load i64, ptr %r46
  %r66 = add i64 %r65, 1
  store i64 %r66, ptr %r46
  %r67 = load ptr, ptr %r55
  call void @bs_dec_rc(ptr %r67)
  br label %w_c_11
w_e_13:
  %r68 = load ptr, ptr %r1
  %r69 = load i64, ptr %r43
  %r70 = call ptr @bs_fn_core_bsc_index_bs_bsi_read_varint(ptr %r68, i64 %r69)
  store ptr %r70, ptr %r71
  %r72 = load ptr, ptr %r71
  %r73 = getelementptr inbounds i8, ptr %r72, i64 24
  %r74 = load i64, ptr %r73
  store i64 %r74, ptr %r43
  %r75 = call ptr @bs_list_alloc(i64 0)
  store ptr %r75, ptr %r76
  store i64 0, ptr %r77
  br label %w_c_14
w_c_14:
  %r78 = load i64, ptr %r77
  %r79 = load ptr, ptr %r71
  %r80 = getelementptr inbounds i8, ptr %r79, i64 16
  %r81 = load i64, ptr %r80
  %r82 = icmp slt i64 %r78, %r81
  br i1 %r82, label %w_b_15, label %w_e_16
w_b_15:
  %r83 = load ptr, ptr %r1
  %r84 = load i64, ptr %r43
  %r85 = call ptr @bs_fn_core_bsc_index_bs_bsi_read_str(ptr %r83, i64 %r84)
  store ptr %r85, ptr %r86
  %r87 = load ptr, ptr %r86
  %r88 = getelementptr inbounds i8, ptr %r87, i64 16
  %r89 = load ptr, ptr %r88
  store ptr %r89, ptr %r90
  call void @bs_inc_rc(ptr %r89)
  %r91 = load ptr, ptr %r1
  %r92 = load ptr, ptr %r86
  %r93 = getelementptr inbounds i8, ptr %r92, i64 24
  %r94 = load i64, ptr %r93
  %r95 = call ptr @bs_fn_core_bsc_index_bs_bsi_read_varint(ptr %r91, i64 %r94)
  store ptr %r95, ptr %r96
  %r97 = load ptr, ptr %r96
  %r98 = getelementptr inbounds i8, ptr %r97, i64 24
  %r99 = load i64, ptr %r98
  store i64 %r99, ptr %r43
  %r101 = load ptr, ptr %r90
  %r102 = load ptr, ptr %r27
  %r103 = call i8 @bs_str_eq(ptr %r101, ptr %r102)
  %r104 = icmp ne i8 %r103, 0
  store i1 %r104, ptr %r100
  br i1 %r104, label %sc_end_18, label %sc_rhs_17
sc_rhs_17:
  %r105 = load ptr, ptr %r90
  %r106 = load ptr, ptr %r27
  %r107 = call i8 @bs_str_contains(ptr %r105, ptr %r106)
  %r108 = icmp ne i8 %r107, 0
  store i1 %r108, ptr %r100
  br label %sc_end_18
sc_end_18:
  %r109 = load i1, ptr %r100
  store i1 %r109, ptr %r110
  store i64 0, ptr %r111
  store i64 0, ptr %r112
  br label %w_c_19
w_c_19:
  %r113 = load i64, ptr %r112
  %r114 = load ptr, ptr %r96
  %r115 = getelementptr inbounds i8, ptr %r114, i64 16
  %r116 = load i64, ptr %r115
  %r117 = icmp slt i64 %r113, %r116
  br i1 %r117, label %w_b_20, label %w_e_21
w_b_20:
  %r118 = load ptr, ptr %r1
  %r119 = load i64, ptr %r43
  %r120 = call ptr @bs_fn_core_bsc_index_bs_bsi_read_varint(ptr %r118, i64 %r119)
  store ptr %r120, ptr %r121
  %r122 = load ptr, ptr %r121
  %r123 = getelementptr inbounds i8, ptr %r122, i64 24
  %r124 = load i64, ptr %r123
  store i64 %r124, ptr %r43
  %r125 = load i64, ptr %r111
  %r126 = load ptr, ptr %r121
  %r127 = getelementptr inbounds i8, ptr %r126, i64 16
  %r128 = load i64, ptr %r127
  %r129 = add i64 %r125, %r128
  store i64 %r129, ptr %r111
  %r130 = load i1, ptr %r110
  store i64 0, ptr %r131
  br i1 %r130, label %if_t_22, label %if_e_23
if_t_22:
  %r132 = load i64, ptr %r111
  %r133 = ashr i64 %r132, 20
  store i64 %r133, ptr %r134
  %r135 = load i64, ptr %r111
  %r136 = and i64 %r135, 1048575
  store i64 %r136, ptr %r137
  %r139 = load i64, ptr %r134
  %r140 = icmp sge i64 %r139, 0
  store i1 %r140, ptr %r138
  br i1 %r140, label %sc_rhs_25, label %sc_end_26
sc_rhs_25:
  %r141 = load i64, ptr %r134
  %r142 = load ptr, ptr %r45
  %r143 = getelementptr inbounds i8, ptr %r142, i64 12
  %r144 = load i32, ptr %r143
  %r145 = zext i32 %r144 to i64
  %r146 = icmp slt i64 %r141, %r145
  store i1 %r146, ptr %r138
  br label %sc_end_26
sc_end_26:
  %r147 = load i1, ptr %r138
  store i64 0, ptr %r148
  br i1 %r147, label %if_t_27, label %if_e_28
if_t_27:
  %r149 = load ptr, ptr %r45
  %r150 = load i64, ptr %r134
  %r151 = getelementptr inbounds i8, ptr %r149, i64 24
  %r152 = load ptr, ptr %r151
  %r153 = getelementptr inbounds i64, ptr %r152, i64 %r150
  %r154 = load i64, ptr %r153
  %r155 = inttoptr i64 %r154 to ptr
  store ptr %r155, ptr %r156
  call void @bs_inc_rc(ptr %r155)
  %r157 = load ptr, ptr %r76
  %r158 = load ptr, ptr %r156
  %r159 = call ptr @bs_str_concat(ptr %r158, ptr @.str_3)
  %r160 = load i64, ptr %r137
  %r161 = call ptr @bs_int_to_str(i64 %r160)
  %r162 = call ptr @bs_str_concat(ptr %r159, ptr %r161)
  %r163 = call ptr @bs_str_concat(ptr %r162, ptr @.str_4)
  %r164 = load ptr, ptr %r90
  %r165 = call ptr @bs_str_concat(ptr %r163, ptr %r164)
  %r166 = call ptr @bs_str_concat(ptr %r165, ptr @.str_5)
  call void @bs_inc_rc(ptr %r166)
  %r167 = ptrtoint ptr %r166 to i64
  %r168 = call ptr @bs_list_push(ptr %r157, i64 %r167)
  store ptr %r168, ptr %r76
  %r169 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r169)
  store i64 0, ptr %r148
  br label %if_x_29
if_e_28:
  br label %if_x_29
if_x_29:
  %r170 = load i64, ptr %r148
  store i64 %r170, ptr %r131
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r171 = load i64, ptr %r131
  %r172 = load i64, ptr %r112
  %r173 = add i64 %r172, 1
  store i64 %r173, ptr %r112
  %r174 = load ptr, ptr %r121
  call void @bs_dec_rc(ptr %r174)
  br label %w_c_19
w_e_21:
  %r175 = load i64, ptr %r77
  %r176 = add i64 %r175, 1
  store i64 %r176, ptr %r77
  %r177 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r177)
  %r178 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r178)
  %r179 = load ptr, ptr %r86
  call void @bs_dec_rc(ptr %r179)
  br label %w_c_14
w_e_16:
  %r180 = load ptr, ptr %r76
  call void @bs_inc_rc(ptr %r180)
  %r181 = load ptr, ptr %r76
  %r182 = icmp ne ptr %r181, %r180
  br i1 %r182, label %arc_d_30, label %arc_s_31
arc_d_30:
  call void @bs_dec_rc(ptr %r181)
  br label %arc_s_31
arc_s_31:
  %r183 = load ptr, ptr %r71
  %r184 = icmp ne ptr %r183, %r180
  br i1 %r184, label %arc_d_32, label %arc_s_33
arc_d_32:
  call void @bs_dec_rc(ptr %r183)
  br label %arc_s_33
arc_s_33:
  %r185 = load ptr, ptr %r45
  %r186 = icmp ne ptr %r185, %r180
  br i1 %r186, label %arc_d_34, label %arc_s_35
arc_d_34:
  call void @bs_dec_rc(ptr %r185)
  br label %arc_s_35
arc_s_35:
  %r187 = load ptr, ptr %r39
  %r188 = icmp ne ptr %r187, %r180
  br i1 %r188, label %arc_d_36, label %arc_s_37
arc_d_36:
  call void @bs_dec_rc(ptr %r187)
  br label %arc_s_37
arc_s_37:
  %r189 = load ptr, ptr %r27
  %r190 = icmp ne ptr %r189, %r180
  br i1 %r190, label %arc_d_38, label %arc_s_39
arc_d_38:
  call void @bs_dec_rc(ptr %r189)
  br label %arc_s_39
arc_s_39:
  ret ptr %r180

}

define ptr @bs_fn_core_bsc_index_bs_bsi_lz77_compress(ptr %arg_raw) {
entry:
  %r1 = alloca ptr
  %r6 = alloca i64
  %r8 = alloca ptr
  %r15 = alloca ptr
  %r16 = alloca i64
  %r27 = alloca i64
  %r31 = alloca i64
  %r32 = alloca i64
  %r37 = alloca i64
  %r63 = alloca i64
  %r70 = alloca i64
  %r77 = alloca i1
  %r85 = alloca i64
  %r86 = alloca i64
  %r87 = alloca i1
  %r88 = alloca i1
  %r119 = alloca i64
  %r129 = alloca i64
  %r140 = alloca i64
  %r141 = alloca i64
  %r142 = alloca i1
  %r149 = alloca i1
  %r157 = alloca i64
  %r183 = alloca i64
  %r190 = alloca i64
  %r191 = alloca i1
  %r192 = alloca i1
  %r193 = alloca i1
  %r194 = alloca i1
  %r195 = alloca i1
  %r265 = alloca i64
  %r280 = alloca i64
  store ptr %arg_raw, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds i8, ptr %r2, i64 12
  %r4 = load i32, ptr %r3
  %r5 = zext i32 %r4 to i64
  store i64 %r5, ptr %r6
  %r7 = call ptr @bs_bytebuf_new()
  store ptr %r7, ptr %r8
  %r9 = load ptr, ptr %r8
  %r10 = load i64, ptr %r6
  %r11 = call i64 @bs_fn_core_bsc_index_bs_bsi_push_varint(ptr %r9, i64 %r10)
  %r12 = trunc i64 4096 to i32
  %r13 = mul i64 4096, 8
  %r14 = call ptr @bs_alloc(i32 3, i32 %r12, i64 %r13)
  store ptr %r14, ptr %r15
  store i64 0, ptr %r16
  br label %w_c_1
w_c_1:
  %r17 = load i64, ptr %r16
  %r18 = icmp slt i64 %r17, 4096
  br i1 %r18, label %w_b_2, label %w_e_3
w_b_2:
  %r19 = load ptr, ptr %r15
  %r20 = load i64, ptr %r16
  %r21 = sub i64 0, 1
  %r22 = mul i64 %r20, 8
  %r23 = add i64 %r22, 16
  %r24 = getelementptr inbounds i8, ptr %r19, i64 %r23
  store i64 %r21, ptr %r24
  %r25 = load i64, ptr %r16
  %r26 = add i64 %r25, 1
  store i64 %r26, ptr %r16
  br label %w_c_1
w_e_3:
  store i64 0, ptr %r27
  br label %w_c_4
w_c_4:
  %r28 = load i64, ptr %r27
  %r29 = load i64, ptr %r6
  %r30 = icmp slt i64 %r28, %r29
  br i1 %r30, label %w_b_5, label %w_e_6
w_b_5:
  store i64 0, ptr %r31
  store i64 0, ptr %r32
  %r33 = load i64, ptr %r27
  %r34 = add i64 %r33, 3
  %r35 = load i64, ptr %r6
  %r36 = icmp slt i64 %r34, %r35
  store i64 0, ptr %r37
  br i1 %r36, label %if_t_7, label %if_e_8
if_t_7:
  %r38 = load ptr, ptr %r1
  %r39 = load i64, ptr %r27
  %r40 = add i64 %r39, 16
  %r41 = getelementptr inbounds i8, ptr %r38, i64 %r40
  %r42 = load i8, ptr %r41
  %r43 = zext i8 %r42 to i64
  %r44 = mul i64 %r43, 31
  %r45 = load ptr, ptr %r1
  %r46 = load i64, ptr %r27
  %r47 = add i64 %r46, 1
  %r48 = add i64 %r47, 16
  %r49 = getelementptr inbounds i8, ptr %r45, i64 %r48
  %r50 = load i8, ptr %r49
  %r51 = zext i8 %r50 to i64
  %r52 = mul i64 %r51, 17
  %r53 = add i64 %r44, %r52
  %r54 = load ptr, ptr %r1
  %r55 = load i64, ptr %r27
  %r56 = add i64 %r55, 2
  %r57 = add i64 %r56, 16
  %r58 = getelementptr inbounds i8, ptr %r54, i64 %r57
  %r59 = load i8, ptr %r58
  %r60 = zext i8 %r59 to i64
  %r61 = add i64 %r53, %r60
  %r62 = and i64 %r61, 4095
  store i64 %r62, ptr %r63
  %r64 = load ptr, ptr %r15
  %r65 = load i64, ptr %r63
  %r66 = mul i64 %r65, 8
  %r67 = add i64 %r66, 16
  %r68 = getelementptr inbounds i8, ptr %r64, i64 %r67
  %r69 = load i64, ptr %r68
  store i64 %r69, ptr %r70
  %r71 = load ptr, ptr %r15
  %r72 = load i64, ptr %r63
  %r73 = load i64, ptr %r27
  %r74 = mul i64 %r72, 8
  %r75 = add i64 %r74, 16
  %r76 = getelementptr inbounds i8, ptr %r71, i64 %r75
  store i64 %r73, ptr %r76
  %r78 = load i64, ptr %r70
  %r79 = icmp sge i64 %r78, 0
  store i1 %r79, ptr %r77
  br i1 %r79, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r80 = load i64, ptr %r27
  %r81 = load i64, ptr %r70
  %r82 = sub i64 %r80, %r81
  %r83 = icmp sle i64 %r82, 8192
  store i1 %r83, ptr %r77
  br label %sc_end_11
sc_end_11:
  %r84 = load i1, ptr %r77
  store i64 0, ptr %r85
  br i1 %r84, label %if_t_12, label %if_e_13
if_t_12:
  store i64 0, ptr %r86
  br label %w_c_15
w_c_15:
  %r89 = load i64, ptr %r86
  %r90 = icmp slt i64 %r89, 63
  store i1 %r90, ptr %r88
  br i1 %r90, label %sc_rhs_18, label %sc_end_19
sc_rhs_18:
  %r91 = load i64, ptr %r27
  %r92 = load i64, ptr %r86
  %r93 = add i64 %r91, %r92
  %r94 = load i64, ptr %r6
  %r95 = icmp slt i64 %r93, %r94
  store i1 %r95, ptr %r88
  br label %sc_end_19
sc_end_19:
  %r96 = load i1, ptr %r88
  store i1 %r96, ptr %r87
  br i1 %r96, label %sc_rhs_20, label %sc_end_21
sc_rhs_20:
  %r97 = load ptr, ptr %r1
  %r98 = load i64, ptr %r70
  %r99 = load i64, ptr %r86
  %r100 = add i64 %r98, %r99
  %r101 = add i64 %r100, 16
  %r102 = getelementptr inbounds i8, ptr %r97, i64 %r101
  %r103 = load i8, ptr %r102
  %r104 = zext i8 %r103 to i64
  %r105 = load ptr, ptr %r1
  %r106 = load i64, ptr %r27
  %r107 = load i64, ptr %r86
  %r108 = add i64 %r106, %r107
  %r109 = add i64 %r108, 16
  %r110 = getelementptr inbounds i8, ptr %r105, i64 %r109
  %r111 = load i8, ptr %r110
  %r112 = zext i8 %r111 to i64
  %r113 = icmp eq i64 %r104, %r112
  store i1 %r113, ptr %r87
  br label %sc_end_21
sc_end_21:
  %r114 = load i1, ptr %r87
  br i1 %r114, label %w_b_16, label %w_e_17
w_b_16:
  %r115 = load i64, ptr %r86
  %r116 = add i64 %r115, 1
  store i64 %r116, ptr %r86
  br label %w_c_15
w_e_17:
  %r117 = load i64, ptr %r86
  %r118 = icmp sge i64 %r117, 4
  store i64 0, ptr %r119
  br i1 %r118, label %if_t_22, label %if_e_23
if_t_22:
  %r120 = load i64, ptr %r86
  store i64 %r120, ptr %r31
  %r121 = load i64, ptr %r27
  %r122 = load i64, ptr %r70
  %r123 = sub i64 %r121, %r122
  store i64 %r123, ptr %r32
  store i64 0, ptr %r119
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r124 = load i64, ptr %r119
  store i64 %r124, ptr %r85
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r125 = load i64, ptr %r85
  store i64 %r125, ptr %r37
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r126 = load i64, ptr %r37
  %r127 = load i64, ptr %r31
  %r128 = icmp sge i64 %r127, 4
  store i64 0, ptr %r129
  br i1 %r128, label %if_t_25, label %if_e_26
if_t_25:
  %r130 = load ptr, ptr %r8
  %r131 = load i64, ptr %r31
  %r132 = or i64 128, %r131
  call void @bs_bytebuf_push(ptr %r130, i64 %r132)
  %r133 = load ptr, ptr %r8
  %r134 = load i64, ptr %r32
  %r135 = call i64 @bs_fn_core_bsc_index_bs_bsi_push_varint(ptr %r133, i64 %r134)
  %r136 = load i64, ptr %r27
  %r137 = load i64, ptr %r31
  %r138 = add i64 %r136, %r137
  store i64 %r138, ptr %r27
  store i64 0, ptr %r129
  br label %if_x_27
if_e_26:
  %r139 = load i64, ptr %r27
  store i64 %r139, ptr %r140
  store i64 0, ptr %r141
  br label %w_c_28
w_c_28:
  %r143 = load i64, ptr %r27
  %r144 = load i64, ptr %r6
  %r145 = icmp slt i64 %r143, %r144
  store i1 %r145, ptr %r142
  br i1 %r145, label %sc_rhs_31, label %sc_end_32
sc_rhs_31:
  %r146 = load i64, ptr %r141
  %r147 = icmp slt i64 %r146, 127
  store i1 %r147, ptr %r142
  br label %sc_end_32
sc_end_32:
  %r148 = load i1, ptr %r142
  br i1 %r148, label %w_b_29, label %w_e_30
w_b_29:
  %r150 = load i64, ptr %r27
  %r151 = add i64 %r150, 3
  %r152 = load i64, ptr %r6
  %r153 = icmp slt i64 %r151, %r152
  store i1 %r153, ptr %r149
  br i1 %r153, label %sc_rhs_33, label %sc_end_34
sc_rhs_33:
  %r154 = load i64, ptr %r141
  %r155 = icmp sgt i64 %r154, 0
  store i1 %r155, ptr %r149
  br label %sc_end_34
sc_end_34:
  %r156 = load i1, ptr %r149
  store i64 0, ptr %r157
  br i1 %r156, label %if_t_35, label %if_e_36
if_t_35:
  %r158 = load ptr, ptr %r1
  %r159 = load i64, ptr %r27
  %r160 = add i64 %r159, 16
  %r161 = getelementptr inbounds i8, ptr %r158, i64 %r160
  %r162 = load i8, ptr %r161
  %r163 = zext i8 %r162 to i64
  %r164 = mul i64 %r163, 31
  %r165 = load ptr, ptr %r1
  %r166 = load i64, ptr %r27
  %r167 = add i64 %r166, 1
  %r168 = add i64 %r167, 16
  %r169 = getelementptr inbounds i8, ptr %r165, i64 %r168
  %r170 = load i8, ptr %r169
  %r171 = zext i8 %r170 to i64
  %r172 = mul i64 %r171, 17
  %r173 = add i64 %r164, %r172
  %r174 = load ptr, ptr %r1
  %r175 = load i64, ptr %r27
  %r176 = add i64 %r175, 2
  %r177 = add i64 %r176, 16
  %r178 = getelementptr inbounds i8, ptr %r174, i64 %r177
  %r179 = load i8, ptr %r178
  %r180 = zext i8 %r179 to i64
  %r181 = add i64 %r173, %r180
  %r182 = and i64 %r181, 4095
  store i64 %r182, ptr %r183
  %r184 = load ptr, ptr %r15
  %r185 = load i64, ptr %r183
  %r186 = mul i64 %r185, 8
  %r187 = add i64 %r186, 16
  %r188 = getelementptr inbounds i8, ptr %r184, i64 %r187
  %r189 = load i64, ptr %r188
  store i64 %r189, ptr %r190
  %r196 = load i64, ptr %r190
  %r197 = icmp sge i64 %r196, 0
  store i1 %r197, ptr %r195
  br i1 %r197, label %sc_rhs_38, label %sc_end_39
sc_rhs_38:
  %r198 = load i64, ptr %r27
  %r199 = load i64, ptr %r190
  %r200 = sub i64 %r198, %r199
  %r201 = icmp sle i64 %r200, 8192
  store i1 %r201, ptr %r195
  br label %sc_end_39
sc_end_39:
  %r202 = load i1, ptr %r195
  store i1 %r202, ptr %r194
  br i1 %r202, label %sc_rhs_40, label %sc_end_41
sc_rhs_40:
  %r203 = load ptr, ptr %r1
  %r204 = load i64, ptr %r190
  %r205 = add i64 %r204, 16
  %r206 = getelementptr inbounds i8, ptr %r203, i64 %r205
  %r207 = load i8, ptr %r206
  %r208 = zext i8 %r207 to i64
  %r209 = load ptr, ptr %r1
  %r210 = load i64, ptr %r27
  %r211 = add i64 %r210, 16
  %r212 = getelementptr inbounds i8, ptr %r209, i64 %r211
  %r213 = load i8, ptr %r212
  %r214 = zext i8 %r213 to i64
  %r215 = icmp eq i64 %r208, %r214
  store i1 %r215, ptr %r194
  br label %sc_end_41
sc_end_41:
  %r216 = load i1, ptr %r194
  store i1 %r216, ptr %r193
  br i1 %r216, label %sc_rhs_42, label %sc_end_43
sc_rhs_42:
  %r217 = load ptr, ptr %r1
  %r218 = load i64, ptr %r190
  %r219 = add i64 %r218, 1
  %r220 = add i64 %r219, 16
  %r221 = getelementptr inbounds i8, ptr %r217, i64 %r220
  %r222 = load i8, ptr %r221
  %r223 = zext i8 %r222 to i64
  %r224 = load ptr, ptr %r1
  %r225 = load i64, ptr %r27
  %r226 = add i64 %r225, 1
  %r227 = add i64 %r226, 16
  %r228 = getelementptr inbounds i8, ptr %r224, i64 %r227
  %r229 = load i8, ptr %r228
  %r230 = zext i8 %r229 to i64
  %r231 = icmp eq i64 %r223, %r230
  store i1 %r231, ptr %r193
  br label %sc_end_43
sc_end_43:
  %r232 = load i1, ptr %r193
  store i1 %r232, ptr %r192
  br i1 %r232, label %sc_rhs_44, label %sc_end_45
sc_rhs_44:
  %r233 = load ptr, ptr %r1
  %r234 = load i64, ptr %r190
  %r235 = add i64 %r234, 2
  %r236 = add i64 %r235, 16
  %r237 = getelementptr inbounds i8, ptr %r233, i64 %r236
  %r238 = load i8, ptr %r237
  %r239 = zext i8 %r238 to i64
  %r240 = load ptr, ptr %r1
  %r241 = load i64, ptr %r27
  %r242 = add i64 %r241, 2
  %r243 = add i64 %r242, 16
  %r244 = getelementptr inbounds i8, ptr %r240, i64 %r243
  %r245 = load i8, ptr %r244
  %r246 = zext i8 %r245 to i64
  %r247 = icmp eq i64 %r239, %r246
  store i1 %r247, ptr %r192
  br label %sc_end_45
sc_end_45:
  %r248 = load i1, ptr %r192
  store i1 %r248, ptr %r191
  br i1 %r248, label %sc_rhs_46, label %sc_end_47
sc_rhs_46:
  %r249 = load ptr, ptr %r1
  %r250 = load i64, ptr %r190
  %r251 = add i64 %r250, 3
  %r252 = add i64 %r251, 16
  %r253 = getelementptr inbounds i8, ptr %r249, i64 %r252
  %r254 = load i8, ptr %r253
  %r255 = zext i8 %r254 to i64
  %r256 = load ptr, ptr %r1
  %r257 = load i64, ptr %r27
  %r258 = add i64 %r257, 3
  %r259 = add i64 %r258, 16
  %r260 = getelementptr inbounds i8, ptr %r256, i64 %r259
  %r261 = load i8, ptr %r260
  %r262 = zext i8 %r261 to i64
  %r263 = icmp eq i64 %r255, %r262
  store i1 %r263, ptr %r191
  br label %sc_end_47
sc_end_47:
  %r264 = load i1, ptr %r191
  store i64 0, ptr %r265
  br i1 %r264, label %if_t_48, label %if_e_49
if_t_48:
  br label %w_e_30
if_e_49:
  br label %if_x_50
if_x_50:
  %r266 = load i64, ptr %r265
  %r267 = load ptr, ptr %r15
  %r268 = load i64, ptr %r183
  %r269 = load i64, ptr %r27
  %r270 = mul i64 %r268, 8
  %r271 = add i64 %r270, 16
  %r272 = getelementptr inbounds i8, ptr %r267, i64 %r271
  store i64 %r269, ptr %r272
  store i64 0, ptr %r157
  br label %if_x_37
if_e_36:
  br label %if_x_37
if_x_37:
  %r273 = load i64, ptr %r157
  %r274 = load i64, ptr %r27
  %r275 = add i64 %r274, 1
  store i64 %r275, ptr %r27
  %r276 = load i64, ptr %r141
  %r277 = add i64 %r276, 1
  store i64 %r277, ptr %r141
  br label %w_c_28
w_e_30:
  %r278 = load ptr, ptr %r8
  %r279 = load i64, ptr %r141
  call void @bs_bytebuf_push(ptr %r278, i64 %r279)
  store i64 0, ptr %r280
  br label %w_c_51
w_c_51:
  %r281 = load i64, ptr %r280
  %r282 = load i64, ptr %r141
  %r283 = icmp slt i64 %r281, %r282
  br i1 %r283, label %w_b_52, label %w_e_53
w_b_52:
  %r284 = load ptr, ptr %r8
  %r285 = load ptr, ptr %r1
  %r286 = load i64, ptr %r140
  %r287 = load i64, ptr %r280
  %r288 = add i64 %r286, %r287
  %r289 = add i64 %r288, 16
  %r290 = getelementptr inbounds i8, ptr %r285, i64 %r289
  %r291 = load i8, ptr %r290
  %r292 = zext i8 %r291 to i64
  call void @bs_bytebuf_push(ptr %r284, i64 %r292)
  %r293 = load i64, ptr %r280
  %r294 = add i64 %r293, 1
  store i64 %r294, ptr %r280
  br label %w_c_51
w_e_53:
  store i64 0, ptr %r129
  br label %if_x_27
if_x_27:
  %r295 = load i64, ptr %r129
  br label %w_c_4
w_e_6:
  %r296 = load ptr, ptr %r8
  %r297 = call ptr @bs_bytebuf_to_bytes(ptr %r296)
  %r298 = load ptr, ptr %r15
  %r299 = icmp ne ptr %r298, %r297
  br i1 %r299, label %arc_d_54, label %arc_s_55
arc_d_54:
  call void @bs_dec_rc(ptr %r298)
  br label %arc_s_55
arc_s_55:
  %r300 = load ptr, ptr %r8
  %r301 = icmp ne ptr %r300, %r297
  br i1 %r301, label %arc_d_56, label %arc_s_57
arc_d_56:
  call void @bs_dec_rc(ptr %r300)
  br label %arc_s_57
arc_s_57:
  ret ptr %r297

}

define ptr @bs_fn_core_bsc_index_bs_bsi_lz77_decompress(ptr %arg_comp) {
entry:
  %r1 = alloca ptr
  %r7 = alloca i64
  %r14 = alloca ptr
  %r18 = alloca i64
  %r22 = alloca ptr
  %r26 = alloca i64
  %r27 = alloca i64
  %r32 = alloca i64
  %r33 = alloca i1
  %r47 = alloca i64
  %r53 = alloca i64
  %r56 = alloca i64
  %r60 = alloca ptr
  %r67 = alloca i64
  %r68 = alloca i64
  %r69 = alloca i1
  %r95 = alloca i64
  %r96 = alloca i1
  %r97 = alloca i1
  store ptr %arg_comp, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds i8, ptr %r2, i64 12
  %r4 = load i32, ptr %r3
  %r5 = zext i32 %r4 to i64
  %r6 = icmp eq i64 %r5, 0
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  %r8 = trunc i64 0 to i32
  %r9 = call ptr @bs_alloc(i32 2, i32 %r8, i64 0)
  ret ptr %r9
if_e_2:
  br label %if_x_3
if_x_3:
  %r10 = load i64, ptr %r7
  %r11 = inttoptr i64 %r10 to ptr
  %r12 = load ptr, ptr %r1
  %r13 = call ptr @bs_fn_core_bsc_index_bs_bsi_read_varint(ptr %r12, i64 0)
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r14
  %r16 = getelementptr inbounds i8, ptr %r15, i64 16
  %r17 = load i64, ptr %r16
  store i64 %r17, ptr %r18
  %r19 = load i64, ptr %r18
  %r20 = trunc i64 %r19 to i32
  %r21 = call ptr @bs_alloc(i32 2, i32 %r20, i64 %r19)
  store ptr %r21, ptr %r22
  %r23 = load ptr, ptr %r14
  %r24 = getelementptr inbounds i8, ptr %r23, i64 24
  %r25 = load i64, ptr %r24
  store i64 %r25, ptr %r26
  store i64 0, ptr %r27
  %r28 = load ptr, ptr %r1
  %r29 = getelementptr inbounds i8, ptr %r28, i64 12
  %r30 = load i32, ptr %r29
  %r31 = zext i32 %r30 to i64
  store i64 %r31, ptr %r32
  br label %w_c_4
w_c_4:
  %r34 = load i64, ptr %r26
  %r35 = load i64, ptr %r32
  %r36 = icmp slt i64 %r34, %r35
  store i1 %r36, ptr %r33
  br i1 %r36, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r37 = load i64, ptr %r27
  %r38 = load i64, ptr %r18
  %r39 = icmp slt i64 %r37, %r38
  store i1 %r39, ptr %r33
  br label %sc_end_8
sc_end_8:
  %r40 = load i1, ptr %r33
  br i1 %r40, label %w_b_5, label %w_e_6
w_b_5:
  %r41 = load ptr, ptr %r1
  %r42 = load i64, ptr %r26
  %r43 = add i64 %r42, 16
  %r44 = getelementptr inbounds i8, ptr %r41, i64 %r43
  %r45 = load i8, ptr %r44
  %r46 = zext i8 %r45 to i64
  store i64 %r46, ptr %r47
  %r48 = load i64, ptr %r26
  %r49 = add i64 %r48, 1
  store i64 %r49, ptr %r26
  %r50 = load i64, ptr %r47
  %r51 = and i64 %r50, 128
  %r52 = icmp ne i64 %r51, 0
  store i64 0, ptr %r53
  br i1 %r52, label %if_t_9, label %if_e_10
if_t_9:
  %r54 = load i64, ptr %r47
  %r55 = and i64 %r54, 127
  store i64 %r55, ptr %r56
  %r57 = load ptr, ptr %r1
  %r58 = load i64, ptr %r26
  %r59 = call ptr @bs_fn_core_bsc_index_bs_bsi_read_varint(ptr %r57, i64 %r58)
  store ptr %r59, ptr %r60
  %r61 = load ptr, ptr %r60
  %r62 = getelementptr inbounds i8, ptr %r61, i64 24
  %r63 = load i64, ptr %r62
  store i64 %r63, ptr %r26
  %r64 = load ptr, ptr %r60
  %r65 = getelementptr inbounds i8, ptr %r64, i64 16
  %r66 = load i64, ptr %r65
  store i64 %r66, ptr %r67
  store i64 0, ptr %r68
  br label %w_c_12
w_c_12:
  %r70 = load i64, ptr %r68
  %r71 = load i64, ptr %r56
  %r72 = icmp slt i64 %r70, %r71
  store i1 %r72, ptr %r69
  br i1 %r72, label %sc_rhs_15, label %sc_end_16
sc_rhs_15:
  %r73 = load i64, ptr %r27
  %r74 = load i64, ptr %r18
  %r75 = icmp slt i64 %r73, %r74
  store i1 %r75, ptr %r69
  br label %sc_end_16
sc_end_16:
  %r76 = load i1, ptr %r69
  br i1 %r76, label %w_b_13, label %w_e_14
w_b_13:
  %r77 = load ptr, ptr %r22
  %r78 = load i64, ptr %r27
  %r79 = load ptr, ptr %r22
  %r80 = load i64, ptr %r27
  %r81 = load i64, ptr %r67
  %r82 = sub i64 %r80, %r81
  %r83 = add i64 %r82, 16
  %r84 = getelementptr inbounds i8, ptr %r79, i64 %r83
  %r85 = load i8, ptr %r84
  %r86 = zext i8 %r85 to i64
  %r87 = add i64 %r78, 16
  %r88 = getelementptr inbounds i8, ptr %r77, i64 %r87
  %r89 = trunc i64 %r86 to i8
  store i8 %r89, ptr %r88
  %r90 = load i64, ptr %r27
  %r91 = add i64 %r90, 1
  store i64 %r91, ptr %r27
  %r92 = load i64, ptr %r68
  %r93 = add i64 %r92, 1
  store i64 %r93, ptr %r68
  br label %w_c_12
w_e_14:
  %r94 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r94)
  store i64 0, ptr %r53
  br label %if_x_11
if_e_10:
  store i64 0, ptr %r95
  br label %w_c_17
w_c_17:
  %r98 = load i64, ptr %r95
  %r99 = load i64, ptr %r47
  %r100 = icmp slt i64 %r98, %r99
  store i1 %r100, ptr %r97
  br i1 %r100, label %sc_rhs_20, label %sc_end_21
sc_rhs_20:
  %r101 = load i64, ptr %r26
  %r102 = load i64, ptr %r32
  %r103 = icmp slt i64 %r101, %r102
  store i1 %r103, ptr %r97
  br label %sc_end_21
sc_end_21:
  %r104 = load i1, ptr %r97
  store i1 %r104, ptr %r96
  br i1 %r104, label %sc_rhs_22, label %sc_end_23
sc_rhs_22:
  %r105 = load i64, ptr %r27
  %r106 = load i64, ptr %r18
  %r107 = icmp slt i64 %r105, %r106
  store i1 %r107, ptr %r96
  br label %sc_end_23
sc_end_23:
  %r108 = load i1, ptr %r96
  br i1 %r108, label %w_b_18, label %w_e_19
w_b_18:
  %r109 = load ptr, ptr %r22
  %r110 = load i64, ptr %r27
  %r111 = load ptr, ptr %r1
  %r112 = load i64, ptr %r26
  %r113 = add i64 %r112, 16
  %r114 = getelementptr inbounds i8, ptr %r111, i64 %r113
  %r115 = load i8, ptr %r114
  %r116 = zext i8 %r115 to i64
  %r117 = add i64 %r110, 16
  %r118 = getelementptr inbounds i8, ptr %r109, i64 %r117
  %r119 = trunc i64 %r116 to i8
  store i8 %r119, ptr %r118
  %r120 = load i64, ptr %r27
  %r121 = add i64 %r120, 1
  store i64 %r121, ptr %r27
  %r122 = load i64, ptr %r26
  %r123 = add i64 %r122, 1
  store i64 %r123, ptr %r26
  %r124 = load i64, ptr %r95
  %r125 = add i64 %r124, 1
  store i64 %r125, ptr %r95
  br label %w_c_17
w_e_19:
  store i64 0, ptr %r53
  br label %if_x_11
if_x_11:
  %r126 = load i64, ptr %r53
  br label %w_c_4
w_e_6:
  %r127 = load ptr, ptr %r22
  call void @bs_inc_rc(ptr %r127)
  %r128 = load ptr, ptr %r22
  %r129 = icmp ne ptr %r128, %r127
  br i1 %r129, label %arc_d_24, label %arc_s_25
arc_d_24:
  call void @bs_dec_rc(ptr %r128)
  br label %arc_s_25
arc_s_25:
  %r130 = load ptr, ptr %r14
  %r131 = icmp ne ptr %r130, %r127
  br i1 %r131, label %arc_d_26, label %arc_s_27
arc_d_26:
  call void @bs_dec_rc(ptr %r130)
  br label %arc_s_27
arc_s_27:
  ret ptr %r127

}

define ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr %arg_files) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r6 = alloca ptr
  %r19 = alloca i64
  %r20 = alloca ptr
  %r32 = alloca ptr
  %r37 = alloca ptr
  %r48 = alloca ptr
  %r56 = alloca ptr
  %r59 = alloca ptr
  %r61 = alloca ptr
  store ptr %arg_files, ptr %r1
  %r2 = call ptr @bs_bytebuf_new()
  store ptr %r2, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = call ptr @bs_map_keys(ptr %r4)
  store ptr %r5, ptr %r6
  %r7 = load ptr, ptr %r3
  %r8 = load ptr, ptr %r6
  %r9 = getelementptr inbounds i8, ptr %r8, i64 12
  %r10 = load i32, ptr %r9
  %r11 = zext i32 %r10 to i64
  %r12 = call i64 @bs_fn_core_bsc_index_bs_bsi_push_varint(ptr %r7, i64 %r11)
  %r13 = load ptr, ptr %r6
  %r14 = getelementptr inbounds i8, ptr %r13, i64 12
  %r15 = load i32, ptr %r14
  %r16 = zext i32 %r15 to i64
  %r17 = getelementptr inbounds i8, ptr %r13, i64 24
  %r18 = load ptr, ptr %r17
  store i64 0, ptr %r19
  br label %f_c_1
f_c_1:
  %r21 = load i64, ptr %r19
  %r22 = icmp slt i64 %r21, %r16
  br i1 %r22, label %f_b_2, label %f_e_4
f_b_2:
  %r23 = getelementptr inbounds i64, ptr %r18, i64 %r21
  %r24 = load i64, ptr %r23
  %r25 = inttoptr i64 %r24 to ptr
  store ptr %r25, ptr %r20
  %r26 = load ptr, ptr %r1
  %r27 = load ptr, ptr %r20
  %r28 = call ptr @bs_map_get(ptr %r26, ptr %r27)
  %r29 = getelementptr inbounds i8, ptr %r28, i64 16
  %r30 = load i64, ptr %r29
  %r31 = icmp eq i64 %r30, 0
  br i1 %r31, label %coal_fb_5, label %coal_ok_6
coal_fb_5:
  store ptr @.str_1, ptr %r32
  br label %coal_end_7
coal_ok_6:
  %r33 = getelementptr inbounds i8, ptr %r28, i64 24
  %r34 = load i64, ptr %r33
  %r35 = inttoptr i64 %r34 to ptr
  store ptr %r35, ptr %r32
  br label %coal_end_7
coal_end_7:
  %r36 = load ptr, ptr %r32
  store ptr %r36, ptr %r37
  call void @bs_inc_rc(ptr %r36)
  %r38 = load ptr, ptr %r3
  %r39 = load ptr, ptr %r20
  %r40 = call i64 @bs_fn_core_bsc_index_bs_bsi_push_str(ptr %r38, ptr %r39)
  %r41 = load ptr, ptr %r3
  %r42 = load ptr, ptr %r37
  %r43 = call i64 @bs_fn_core_bsc_index_bs_bsi_push_str(ptr %r41, ptr %r42)
  %r44 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r44)
  br label %f_s_3
f_s_3:
  %r45 = add i64 %r21, 1
  store i64 %r45, ptr %r19
  br label %f_c_1
f_e_4:
  %r46 = load ptr, ptr %r3
  %r47 = call ptr @bs_bytebuf_to_bytes(ptr %r46)
  store ptr %r47, ptr %r48
  %r49 = load ptr, ptr %r48
  %r50 = getelementptr inbounds i8, ptr %r49, i64 12
  %r51 = load i32, ptr %r50
  %r52 = zext i32 %r51 to i64
  %r53 = getelementptr inbounds i8, ptr %r49, i64 16
  %r54 = call ptr @bs_str_new(ptr %r53, i64 %r52)
  %r55 = call ptr @bs_sha256(ptr %r54)
  store ptr %r55, ptr %r56
  %r57 = load ptr, ptr %r48
  %r58 = call ptr @bs_fn_core_bsc_index_bs_bsi_lz77_compress(ptr %r57)
  store ptr %r58, ptr %r59
  %r60 = call ptr @bs_bytebuf_new()
  store ptr %r60, ptr %r61
  %r62 = load ptr, ptr %r61
  %r63 = call ptr @bs_bytes_from_str(ptr @.str_6)
  call void @bs_bytebuf_push_bytes(ptr %r62, ptr %r63)
  %r64 = load ptr, ptr %r61
  %r65 = load ptr, ptr %r56
  %r66 = call i64 @bs_fn_core_bsc_index_bs_bsi_push_str(ptr %r64, ptr %r65)
  %r67 = load ptr, ptr %r61
  %r68 = load ptr, ptr %r59
  call void @bs_bytebuf_push_bytes(ptr %r67, ptr %r68)
  %r69 = load ptr, ptr %r61
  %r70 = call ptr @bs_bytebuf_to_bytes(ptr %r69)
  %r71 = load ptr, ptr %r61
  %r72 = icmp ne ptr %r71, %r70
  br i1 %r72, label %arc_d_8, label %arc_s_9
arc_d_8:
  call void @bs_dec_rc(ptr %r71)
  br label %arc_s_9
arc_s_9:
  %r73 = load ptr, ptr %r59
  %r74 = icmp ne ptr %r73, %r70
  br i1 %r74, label %arc_d_10, label %arc_s_11
arc_d_10:
  call void @bs_dec_rc(ptr %r73)
  br label %arc_s_11
arc_s_11:
  %r75 = load ptr, ptr %r56
  %r76 = icmp ne ptr %r75, %r70
  br i1 %r76, label %arc_d_12, label %arc_s_13
arc_d_12:
  call void @bs_dec_rc(ptr %r75)
  br label %arc_s_13
arc_s_13:
  %r77 = load ptr, ptr %r48
  %r78 = icmp ne ptr %r77, %r70
  br i1 %r78, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r77)
  br label %arc_s_15
arc_s_15:
  %r79 = load ptr, ptr %r6
  %r80 = icmp ne ptr %r79, %r70
  br i1 %r80, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r79)
  br label %arc_s_17
arc_s_17:
  %r81 = load ptr, ptr %r3
  %r82 = icmp ne ptr %r81, %r70
  br i1 %r82, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r81)
  br label %arc_s_19
arc_s_19:
  ret ptr %r70

}

define ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr %arg_raw) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca i1
  %r21 = alloca i64
  %r29 = alloca ptr
  %r39 = alloca ptr
  %r42 = alloca ptr
  %r45 = alloca ptr
  %r49 = alloca i64
  %r50 = alloca i64
  %r59 = alloca ptr
  %r65 = alloca ptr
  store ptr %arg_raw, ptr %r1
  %r2 = call ptr @bs_map_new()
  store ptr %r2, ptr %r3
  %r5 = load ptr, ptr %r1
  %r6 = getelementptr inbounds i8, ptr %r5, i64 12
  %r7 = load i32, ptr %r6
  %r8 = zext i32 %r7 to i64
  %r9 = icmp slt i64 %r8, 4
  store i1 %r9, ptr %r4
  br i1 %r9, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r10 = load ptr, ptr %r1
  %r11 = call ptr @bs_bytes_slice(ptr %r10, i64 0, i64 4)
  %r12 = getelementptr inbounds i8, ptr %r11, i64 12
  %r13 = load i32, ptr %r12
  %r14 = zext i32 %r13 to i64
  %r15 = getelementptr inbounds i8, ptr %r11, i64 16
  %r16 = call ptr @bs_str_new(ptr %r15, i64 %r14)
  %r17 = call i8 @bs_str_eq(ptr %r16, ptr @.str_6)
  %r18 = icmp ne i8 %r17, 0
  %r19 = xor i1 %r18, true
  store i1 %r19, ptr %r4
  br label %sc_end_2
sc_end_2:
  %r20 = load i1, ptr %r4
  store i64 0, ptr %r21
  br i1 %r20, label %if_t_3, label %if_e_4
if_t_3:
  %r22 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r22)
  %r23 = load ptr, ptr %r3
  %r24 = icmp ne ptr %r23, %r22
  br i1 %r24, label %arc_d_6, label %arc_s_7
arc_d_6:
  call void @bs_dec_rc(ptr %r23)
  br label %arc_s_7
arc_s_7:
  ret ptr %r22
if_e_4:
  br label %if_x_5
if_x_5:
  %r25 = load i64, ptr %r21
  %r26 = inttoptr i64 %r25 to ptr
  %r27 = load ptr, ptr %r1
  %r28 = call ptr @bs_fn_core_bsc_index_bs_bsi_read_str(ptr %r27, i64 4)
  store ptr %r28, ptr %r29
  %r30 = load ptr, ptr %r1
  %r31 = load ptr, ptr %r29
  %r32 = getelementptr inbounds i8, ptr %r31, i64 24
  %r33 = load i64, ptr %r32
  %r34 = load ptr, ptr %r1
  %r35 = getelementptr inbounds i8, ptr %r34, i64 12
  %r36 = load i32, ptr %r35
  %r37 = zext i32 %r36 to i64
  %r38 = call ptr @bs_bytes_slice(ptr %r30, i64 %r33, i64 %r37)
  store ptr %r38, ptr %r39
  %r40 = load ptr, ptr %r39
  %r41 = call ptr @bs_fn_core_bsc_index_bs_bsi_lz77_decompress(ptr %r40)
  store ptr %r41, ptr %r42
  %r43 = load ptr, ptr %r42
  %r44 = call ptr @bs_fn_core_bsc_index_bs_bsi_read_varint(ptr %r43, i64 0)
  store ptr %r44, ptr %r45
  %r46 = load ptr, ptr %r45
  %r47 = getelementptr inbounds i8, ptr %r46, i64 24
  %r48 = load i64, ptr %r47
  store i64 %r48, ptr %r49
  store i64 0, ptr %r50
  br label %w_c_8
w_c_8:
  %r51 = load i64, ptr %r50
  %r52 = load ptr, ptr %r45
  %r53 = getelementptr inbounds i8, ptr %r52, i64 16
  %r54 = load i64, ptr %r53
  %r55 = icmp slt i64 %r51, %r54
  br i1 %r55, label %w_b_9, label %w_e_10
w_b_9:
  %r56 = load ptr, ptr %r42
  %r57 = load i64, ptr %r49
  %r58 = call ptr @bs_fn_core_bsc_index_bs_bsi_read_str(ptr %r56, i64 %r57)
  store ptr %r58, ptr %r59
  %r60 = load ptr, ptr %r42
  %r61 = load ptr, ptr %r59
  %r62 = getelementptr inbounds i8, ptr %r61, i64 24
  %r63 = load i64, ptr %r62
  %r64 = call ptr @bs_fn_core_bsc_index_bs_bsi_read_str(ptr %r60, i64 %r63)
  store ptr %r64, ptr %r65
  %r66 = load ptr, ptr %r3
  %r67 = load ptr, ptr %r59
  %r68 = getelementptr inbounds i8, ptr %r67, i64 16
  %r69 = load ptr, ptr %r68
  %r70 = load ptr, ptr %r65
  %r71 = getelementptr inbounds i8, ptr %r70, i64 16
  %r72 = load ptr, ptr %r71
  call void @bs_inc_rc(ptr %r72)
  %r73 = ptrtoint ptr %r72 to i64
  %r74 = call ptr @bs_map_set_mut(ptr %r66, ptr %r69, i64 %r73)
  store ptr %r74, ptr %r3
  %r75 = load ptr, ptr %r65
  %r76 = getelementptr inbounds i8, ptr %r75, i64 24
  %r77 = load i64, ptr %r76
  store i64 %r77, ptr %r49
  %r78 = load i64, ptr %r50
  %r79 = add i64 %r78, 1
  store i64 %r79, ptr %r50
  %r80 = load ptr, ptr %r65
  call void @bs_dec_rc(ptr %r80)
  %r81 = load ptr, ptr %r59
  call void @bs_dec_rc(ptr %r81)
  br label %w_c_8
w_e_10:
  %r82 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r82)
  %r83 = load ptr, ptr %r45
  %r84 = icmp ne ptr %r83, %r82
  br i1 %r84, label %arc_d_11, label %arc_s_12
arc_d_11:
  call void @bs_dec_rc(ptr %r83)
  br label %arc_s_12
arc_s_12:
  %r85 = load ptr, ptr %r42
  %r86 = icmp ne ptr %r85, %r82
  br i1 %r86, label %arc_d_13, label %arc_s_14
arc_d_13:
  call void @bs_dec_rc(ptr %r85)
  br label %arc_s_14
arc_s_14:
  %r87 = load ptr, ptr %r39
  %r88 = icmp ne ptr %r87, %r82
  br i1 %r88, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r87)
  br label %arc_s_16
arc_s_16:
  %r89 = load ptr, ptr %r29
  %r90 = icmp ne ptr %r89, %r82
  br i1 %r90, label %arc_d_17, label %arc_s_18
arc_d_17:
  call void @bs_dec_rc(ptr %r89)
  br label %arc_s_18
arc_s_18:
  %r91 = load ptr, ptr %r3
  %r92 = icmp ne ptr %r91, %r82
  br i1 %r92, label %arc_d_19, label %arc_s_20
arc_d_19:
  call void @bs_dec_rc(ptr %r91)
  br label %arc_s_20
arc_s_20:
  ret ptr %r82

}

define ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr %arg_sym_name, ptr %arg_asset_name, ptr %arg_raw) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r6 = alloca ptr
  %r8 = alloca ptr
  %r9 = alloca i64
  %r22 = alloca i64
  %r34 = alloca i64
  %r39 = alloca i64
  %r42 = alloca ptr
  %r44 = alloca ptr
  store ptr %arg_sym_name, ptr %r1
  store ptr %arg_asset_name, ptr %r2
  store ptr %arg_raw, ptr %r3
  %r4 = load ptr, ptr %r3
  %r5 = call ptr @bs_fn_core_bsc_index_bs_bsi_lz77_compress(ptr %r4)
  store ptr %r5, ptr %r6
  %r7 = call ptr @bs_list_alloc(i64 0)
  store ptr %r7, ptr %r8
  store i64 0, ptr %r9
  br label %w_c_1
w_c_1:
  %r10 = load i64, ptr %r9
  %r11 = load ptr, ptr %r6
  %r12 = getelementptr inbounds i8, ptr %r11, i64 12
  %r13 = load i32, ptr %r12
  %r14 = zext i32 %r13 to i64
  %r15 = icmp slt i64 %r10, %r14
  br i1 %r15, label %w_b_2, label %w_e_3
w_b_2:
  %r16 = load ptr, ptr %r6
  %r17 = load i64, ptr %r9
  %r18 = add i64 %r17, 16
  %r19 = getelementptr inbounds i8, ptr %r16, i64 %r18
  %r20 = load i8, ptr %r19
  %r21 = zext i8 %r20 to i64
  store i64 %r21, ptr %r22
  %r23 = load ptr, ptr %r8
  %r24 = load i64, ptr %r22
  %r25 = call ptr @bs_int_to_str(i64 %r24)
  call void @bs_inc_rc(ptr %r25)
  %r26 = ptrtoint ptr %r25 to i64
  %r27 = call ptr @bs_list_push(ptr %r23, i64 %r26)
  store ptr %r27, ptr %r8
  %r28 = load i64, ptr %r9
  %r29 = add i64 %r28, 1
  store i64 %r29, ptr %r9
  br label %w_c_1
w_e_3:
  %r30 = load ptr, ptr %r3
  %r31 = getelementptr inbounds i8, ptr %r30, i64 12
  %r32 = load i32, ptr %r31
  %r33 = zext i32 %r32 to i64
  store i64 %r33, ptr %r34
  %r35 = load ptr, ptr %r6
  %r36 = getelementptr inbounds i8, ptr %r35, i64 12
  %r37 = load i32, ptr %r36
  %r38 = zext i32 %r37 to i64
  store i64 %r38, ptr %r39
  %r40 = load ptr, ptr %r8
  %r41 = call ptr @bs_list_join(ptr %r40, ptr @.str_7)
  store ptr %r41, ptr %r42
  %r43 = call ptr @bs_list_alloc(i64 0)
  store ptr %r43, ptr %r44
  %r45 = load ptr, ptr %r44
  %r46 = load ptr, ptr %r2
  %r47 = call ptr @bs_str_concat(ptr @.str_8, ptr %r46)
  %r48 = call ptr @bs_str_concat(ptr %r47, ptr @.str_4)
  %r49 = load i64, ptr %r34
  %r50 = call ptr @bs_int_to_str(i64 %r49)
  %r51 = call ptr @bs_str_concat(ptr %r48, ptr %r50)
  %r52 = call ptr @bs_str_concat(ptr %r51, ptr @.str_9)
  %r53 = load i64, ptr %r39
  %r54 = call ptr @bs_int_to_str(i64 %r53)
  %r55 = call ptr @bs_str_concat(ptr %r52, ptr %r54)
  %r56 = call ptr @bs_str_concat(ptr %r55, ptr @.str_10)
  call void @bs_inc_rc(ptr %r56)
  %r57 = ptrtoint ptr %r56 to i64
  %r58 = call ptr @bs_list_push(ptr %r45, i64 %r57)
  store ptr %r58, ptr %r44
  %r59 = load ptr, ptr %r44
  %r60 = load ptr, ptr %r1
  %r61 = call ptr @bs_str_concat(ptr @.str_11, ptr %r60)
  %r62 = call ptr @bs_str_concat(ptr %r61, ptr @.str_12)
  call void @bs_inc_rc(ptr %r62)
  %r63 = ptrtoint ptr %r62 to i64
  %r64 = call ptr @bs_list_push(ptr %r59, i64 %r63)
  store ptr %r64, ptr %r44
  %r65 = load ptr, ptr %r44
  %r66 = load ptr, ptr %r42
  %r67 = call ptr @bs_str_concat(ptr @.str_13, ptr %r66)
  %r68 = call ptr @bs_str_concat(ptr %r67, ptr @.str_14)
  call void @bs_inc_rc(ptr %r68)
  %r69 = ptrtoint ptr %r68 to i64
  %r70 = call ptr @bs_list_push(ptr %r65, i64 %r69)
  store ptr %r70, ptr %r44
  %r71 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_15)
  %r72 = ptrtoint ptr @.str_15 to i64
  %r73 = call ptr @bs_list_push(ptr %r71, i64 %r72)
  store ptr %r73, ptr %r44
  %r74 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_1)
  %r75 = ptrtoint ptr @.str_1 to i64
  %r76 = call ptr @bs_list_push(ptr %r74, i64 %r75)
  store ptr %r76, ptr %r44
  %r77 = load ptr, ptr %r44
  %r78 = load ptr, ptr %r1
  %r79 = call ptr @bs_str_concat(ptr @.str_11, ptr %r78)
  %r80 = call ptr @bs_str_concat(ptr %r79, ptr @.str_16)
  call void @bs_inc_rc(ptr %r80)
  %r81 = ptrtoint ptr %r80 to i64
  %r82 = call ptr @bs_list_push(ptr %r77, i64 %r81)
  store ptr %r82, ptr %r44
  %r83 = load ptr, ptr %r44
  %r84 = load ptr, ptr %r1
  %r85 = call ptr @bs_str_concat(ptr @.str_17, ptr %r84)
  %r86 = call ptr @bs_str_concat(ptr %r85, ptr @.str_18)
  call void @bs_inc_rc(ptr %r86)
  %r87 = ptrtoint ptr %r86 to i64
  %r88 = call ptr @bs_list_push(ptr %r83, i64 %r87)
  store ptr %r88, ptr %r44
  %r89 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_19)
  %r90 = ptrtoint ptr @.str_19 to i64
  %r91 = call ptr @bs_list_push(ptr %r89, i64 %r90)
  store ptr %r91, ptr %r44
  %r92 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_20)
  %r93 = ptrtoint ptr @.str_20 to i64
  %r94 = call ptr @bs_list_push(ptr %r92, i64 %r93)
  store ptr %r94, ptr %r44
  %r95 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_21)
  %r96 = ptrtoint ptr @.str_21 to i64
  %r97 = call ptr @bs_list_push(ptr %r95, i64 %r96)
  store ptr %r97, ptr %r44
  %r98 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_22)
  %r99 = ptrtoint ptr @.str_22 to i64
  %r100 = call ptr @bs_list_push(ptr %r98, i64 %r99)
  store ptr %r100, ptr %r44
  %r101 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_23)
  %r102 = ptrtoint ptr @.str_23 to i64
  %r103 = call ptr @bs_list_push(ptr %r101, i64 %r102)
  store ptr %r103, ptr %r44
  %r104 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_24)
  %r105 = ptrtoint ptr @.str_24 to i64
  %r106 = call ptr @bs_list_push(ptr %r104, i64 %r105)
  store ptr %r106, ptr %r44
  %r107 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_25)
  %r108 = ptrtoint ptr @.str_25 to i64
  %r109 = call ptr @bs_list_push(ptr %r107, i64 %r108)
  store ptr %r109, ptr %r44
  %r110 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_26)
  %r111 = ptrtoint ptr @.str_26 to i64
  %r112 = call ptr @bs_list_push(ptr %r110, i64 %r111)
  store ptr %r112, ptr %r44
  %r113 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_27)
  %r114 = ptrtoint ptr @.str_27 to i64
  %r115 = call ptr @bs_list_push(ptr %r113, i64 %r114)
  store ptr %r115, ptr %r44
  %r116 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_28)
  %r117 = ptrtoint ptr @.str_28 to i64
  %r118 = call ptr @bs_list_push(ptr %r116, i64 %r117)
  store ptr %r118, ptr %r44
  %r119 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_29)
  %r120 = ptrtoint ptr @.str_29 to i64
  %r121 = call ptr @bs_list_push(ptr %r119, i64 %r120)
  store ptr %r121, ptr %r44
  %r122 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_30)
  %r123 = ptrtoint ptr @.str_30 to i64
  %r124 = call ptr @bs_list_push(ptr %r122, i64 %r123)
  store ptr %r124, ptr %r44
  %r125 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_31)
  %r126 = ptrtoint ptr @.str_31 to i64
  %r127 = call ptr @bs_list_push(ptr %r125, i64 %r126)
  store ptr %r127, ptr %r44
  %r128 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_32)
  %r129 = ptrtoint ptr @.str_32 to i64
  %r130 = call ptr @bs_list_push(ptr %r128, i64 %r129)
  store ptr %r130, ptr %r44
  %r131 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_33)
  %r132 = ptrtoint ptr @.str_33 to i64
  %r133 = call ptr @bs_list_push(ptr %r131, i64 %r132)
  store ptr %r133, ptr %r44
  %r134 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_26)
  %r135 = ptrtoint ptr @.str_26 to i64
  %r136 = call ptr @bs_list_push(ptr %r134, i64 %r135)
  store ptr %r136, ptr %r44
  %r137 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_34)
  %r138 = ptrtoint ptr @.str_34 to i64
  %r139 = call ptr @bs_list_push(ptr %r137, i64 %r138)
  store ptr %r139, ptr %r44
  %r140 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_35)
  %r141 = ptrtoint ptr @.str_35 to i64
  %r142 = call ptr @bs_list_push(ptr %r140, i64 %r141)
  store ptr %r142, ptr %r44
  %r143 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_36)
  %r144 = ptrtoint ptr @.str_36 to i64
  %r145 = call ptr @bs_list_push(ptr %r143, i64 %r144)
  store ptr %r145, ptr %r44
  %r146 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_37)
  %r147 = ptrtoint ptr @.str_37 to i64
  %r148 = call ptr @bs_list_push(ptr %r146, i64 %r147)
  store ptr %r148, ptr %r44
  %r149 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_38)
  %r150 = ptrtoint ptr @.str_38 to i64
  %r151 = call ptr @bs_list_push(ptr %r149, i64 %r150)
  store ptr %r151, ptr %r44
  %r152 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_39)
  %r153 = ptrtoint ptr @.str_39 to i64
  %r154 = call ptr @bs_list_push(ptr %r152, i64 %r153)
  store ptr %r154, ptr %r44
  %r155 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_40)
  %r156 = ptrtoint ptr @.str_40 to i64
  %r157 = call ptr @bs_list_push(ptr %r155, i64 %r156)
  store ptr %r157, ptr %r44
  %r158 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_41)
  %r159 = ptrtoint ptr @.str_41 to i64
  %r160 = call ptr @bs_list_push(ptr %r158, i64 %r159)
  store ptr %r160, ptr %r44
  %r161 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_42)
  %r162 = ptrtoint ptr @.str_42 to i64
  %r163 = call ptr @bs_list_push(ptr %r161, i64 %r162)
  store ptr %r163, ptr %r44
  %r164 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_43)
  %r165 = ptrtoint ptr @.str_43 to i64
  %r166 = call ptr @bs_list_push(ptr %r164, i64 %r165)
  store ptr %r166, ptr %r44
  %r167 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_44)
  %r168 = ptrtoint ptr @.str_44 to i64
  %r169 = call ptr @bs_list_push(ptr %r167, i64 %r168)
  store ptr %r169, ptr %r44
  %r170 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_45)
  %r171 = ptrtoint ptr @.str_45 to i64
  %r172 = call ptr @bs_list_push(ptr %r170, i64 %r171)
  store ptr %r172, ptr %r44
  %r173 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_46)
  %r174 = ptrtoint ptr @.str_46 to i64
  %r175 = call ptr @bs_list_push(ptr %r173, i64 %r174)
  store ptr %r175, ptr %r44
  %r176 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_47)
  %r177 = ptrtoint ptr @.str_47 to i64
  %r178 = call ptr @bs_list_push(ptr %r176, i64 %r177)
  store ptr %r178, ptr %r44
  %r179 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_48)
  %r180 = ptrtoint ptr @.str_48 to i64
  %r181 = call ptr @bs_list_push(ptr %r179, i64 %r180)
  store ptr %r181, ptr %r44
  %r182 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_49)
  %r183 = ptrtoint ptr @.str_49 to i64
  %r184 = call ptr @bs_list_push(ptr %r182, i64 %r183)
  store ptr %r184, ptr %r44
  %r185 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_44)
  %r186 = ptrtoint ptr @.str_44 to i64
  %r187 = call ptr @bs_list_push(ptr %r185, i64 %r186)
  store ptr %r187, ptr %r44
  %r188 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_50)
  %r189 = ptrtoint ptr @.str_50 to i64
  %r190 = call ptr @bs_list_push(ptr %r188, i64 %r189)
  store ptr %r190, ptr %r44
  %r191 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_45)
  %r192 = ptrtoint ptr @.str_45 to i64
  %r193 = call ptr @bs_list_push(ptr %r191, i64 %r192)
  store ptr %r193, ptr %r44
  %r194 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_51)
  %r195 = ptrtoint ptr @.str_51 to i64
  %r196 = call ptr @bs_list_push(ptr %r194, i64 %r195)
  store ptr %r196, ptr %r44
  %r197 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_52)
  %r198 = ptrtoint ptr @.str_52 to i64
  %r199 = call ptr @bs_list_push(ptr %r197, i64 %r198)
  store ptr %r199, ptr %r44
  %r200 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_48)
  %r201 = ptrtoint ptr @.str_48 to i64
  %r202 = call ptr @bs_list_push(ptr %r200, i64 %r201)
  store ptr %r202, ptr %r44
  %r203 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_41)
  %r204 = ptrtoint ptr @.str_41 to i64
  %r205 = call ptr @bs_list_push(ptr %r203, i64 %r204)
  store ptr %r205, ptr %r44
  %r206 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_49)
  %r207 = ptrtoint ptr @.str_49 to i64
  %r208 = call ptr @bs_list_push(ptr %r206, i64 %r207)
  store ptr %r208, ptr %r44
  %r209 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_44)
  %r210 = ptrtoint ptr @.str_44 to i64
  %r211 = call ptr @bs_list_push(ptr %r209, i64 %r210)
  store ptr %r211, ptr %r44
  %r212 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_53)
  %r213 = ptrtoint ptr @.str_53 to i64
  %r214 = call ptr @bs_list_push(ptr %r212, i64 %r213)
  store ptr %r214, ptr %r44
  %r215 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_29)
  %r216 = ptrtoint ptr @.str_29 to i64
  %r217 = call ptr @bs_list_push(ptr %r215, i64 %r216)
  store ptr %r217, ptr %r44
  %r218 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_54)
  %r219 = ptrtoint ptr @.str_54 to i64
  %r220 = call ptr @bs_list_push(ptr %r218, i64 %r219)
  store ptr %r220, ptr %r44
  %r221 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr @.str_15)
  %r222 = ptrtoint ptr @.str_15 to i64
  %r223 = call ptr @bs_list_push(ptr %r221, i64 %r222)
  store ptr %r223, ptr %r44
  %r224 = load ptr, ptr %r44
  %r225 = call ptr @bs_list_join(ptr %r224, ptr @.str_55)
  %r226 = load ptr, ptr %r44
  %r227 = icmp ne ptr %r226, %r225
  br i1 %r227, label %arc_d_4, label %arc_s_5
arc_d_4:
  call void @bs_dec_rc(ptr %r226)
  br label %arc_s_5
arc_s_5:
  %r228 = load ptr, ptr %r42
  %r229 = icmp ne ptr %r228, %r225
  br i1 %r229, label %arc_d_6, label %arc_s_7
arc_d_6:
  call void @bs_dec_rc(ptr %r228)
  br label %arc_s_7
arc_s_7:
  %r230 = load ptr, ptr %r8
  %r231 = icmp ne ptr %r230, %r225
  br i1 %r231, label %arc_d_8, label %arc_s_9
arc_d_8:
  call void @bs_dec_rc(ptr %r230)
  br label %arc_s_9
arc_s_9:
  %r232 = load ptr, ptr %r6
  %r233 = icmp ne ptr %r232, %r225
  br i1 %r233, label %arc_d_10, label %arc_s_11
arc_d_10:
  call void @bs_dec_rc(ptr %r232)
  br label %arc_s_11
arc_s_11:
  ret ptr %r225

}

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
declare ptr @bs_fn_core_parser_bs_parse_module_summary(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_core_bs()
declare ptr @bs_fn_core_graph_bs_render_module_map(ptr)
declare ptr @bs_fn_core_editor_bs_splice_rm(ptr, ptr)
declare ptr @bs_fn_core_lexer_bs_tokenize(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr)
declare i1 @bs_fn_core_editor_bs_src_contains_ident(ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_initialize_resp(ptr)
declare ptr @bs_fn_core_tokens_bs_keyword_kind(ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_toml(ptr)
declare i64 @bs_main()
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_decompress(ptr)
declare ptr @bs_fn_core_editor_bs_materialize_map_file(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_runtime_decls()
declare ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_frame(ptr)
declare i1 @bs_fn_core_editor_bs_is_ident_byte(i64)
declare ptr @bs_fn_core_lsp_bs_lsp_document_symbols_resp(ptr, ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr)
declare ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr)
declare ptr @bs_fn_core_editor_bs_rename_in_source(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_auto_imports_for(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_main_bs()
declare ptr @bs_fn_core_graph_bs_render_project_map(ptr)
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
declare i64 @bs_fn_core_lexer_bs_count_tokens(ptr)
declare ptr @bs_fn_core_editor_bs_show_symbol_report(ptr, ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_hover_text(ptr, ptr)
declare ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr, ptr)
declare i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr)
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_put(ptr, ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr)

@.str_1 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" (did you mean `\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"`?)\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"<\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Any\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Unit\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"()\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"List<\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"List<Any>\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Map<\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"Option<\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"Result<\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"Channel<\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Task<\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Fn(\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c">\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c",\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"Fs\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Cli\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Env\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Clock\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Http\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Proc\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Net\00" }, align 8
@.str_25 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Ffi\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"int\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"float\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"bool\00" }, align 8
@.str_29 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"str\00" }, align 8
@.str_30 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Json\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Math\00" }, align 8
@.str_32 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"Crypto\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Map\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Bytes\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"IntBuf\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"FloatBuf\00" }, align 8
@.str_37 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"RawPtr\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"todo\00" }, align 8
@.str_39 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"!\00" }, align 8
@.str_40 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"==\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"!=\00" }, align 8
@.str_42 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"<=\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c">=\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"&&\00" }, align 8
@.str_45 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"||\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"+\00" }, align 8
@.str_47 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c".\00" }, align 8
@.str_48 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0206 \00" }, align 8
@.str_49 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"::\00" }, align 8
@.str_50 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c": type `\00" }, align 8
@.str_51 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"` has no field `\00" }, align 8
@.str_52 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"`\00" }, align 8
@.str_53 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c": unknown record type `\00" }, align 8
@.str_54 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"Fn()->\00" }, align 8
@.str_55 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c")->\00" }, align 8
@.str_56 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"_\00" }, align 8
@.str_57 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"(\00" }, align 8
@.str_58 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0208 \00" }, align 8
@.str_59 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c": non-exhaustive match on `\00" }, align 8
@.str_60 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"` \E2\80\94 missing variant `\00" }, align 8
@.str_61 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0305 \00" }, align 8
@.str_62 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c": uses `RawPtr.\00" }, align 8
@.str_63 = private constant { i64, i32, i32, [35 x i8] } { i64 -1, i32 1, i32 34, [35 x i8] c"` without `boundary allow { Ffi }`\00" }, align 8
@.str_64 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"version\00" }, align 8
@.str_65 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0304 \00" }, align 8
@.str_66 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c": uses capability `\00" }, align 8
@.str_67 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"` without `boundary allow { \00" }, align 8
@.str_68 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c" }`\00" }, align 8
@.str_69 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"read_text\00" }, align 8
@.str_70 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"Result<str, str>\00" }, align 8
@.str_71 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"list_dir\00" }, align 8
@.str_72 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"Result<List<str>, str>\00" }, align 8
@.str_73 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"exists\00" }, align 8
@.str_74 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"is_dir\00" }, align 8
@.str_75 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"arg\00" }, align 8
@.str_76 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option<str>\00" }, align 8
@.str_77 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"args\00" }, align 8
@.str_78 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"List<str>\00" }, align 8
@.str_79 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"read_stdin\00" }, align 8
@.str_80 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"read_line\00" }, align 8
@.str_81 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"read_exact\00" }, align 8
@.str_82 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"write_raw\00" }, align 8
@.str_83 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"get\00" }, align 8
@.str_84 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"now_unix\00" }, align 8
@.str_85 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"now_ms\00" }, align 8
@.str_86 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"exec\00" }, align 8
@.str_87 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"exec_batch\00" }, align 8
@.str_88 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"sha256\00" }, align 8
@.str_89 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"hmac_sha256\00" }, align 8
@.str_90 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"random_hex\00" }, align 8
@.str_91 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"kdf_sha256\00" }, align 8
@.str_92 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"listen\00" }, align 8
@.str_93 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"listen_addr\00" }, align 8
@.str_94 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"accept\00" }, align 8
@.str_95 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"Result<int, str>\00" }, align 8
@.str_96 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"read\00" }, align 8
@.str_97 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"write\00" }, align 8
@.str_98 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"Result<Unit, str>\00" }, align 8
@.str_99 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"close\00" }, align 8
@.str_100 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"append_text\00" }, align 8
@.str_101 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Simd\00" }, align 8
@.str_102 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"dot_f64\00" }, align 8
@.str_103 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"l2_f64\00" }, align 8
@.str_104 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"escape\00" }, align 8
@.str_105 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"is_valid\00" }, align 8
@.str_106 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"get_str\00" }, align 8
@.str_107 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"get_int\00" }, align 8
@.str_108 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option<int>\00" }, align 8
@.str_109 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"get_bool\00" }, align 8
@.str_110 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"Option<bool>\00" }, align 8
@.str_111 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"get_list\00" }, align 8
@.str_112 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"Option<List<str>>\00" }, align 8
@.str_113 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"new\00" }, align 8
@.str_114 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Map<str, Any>\00" }, align 8
@.str_115 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"IntMap\00" }, align 8
@.str_116 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Par\00" }, align 8
@.str_117 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"map_int\00" }, align 8
@.str_118 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"List<int>\00" }, align 8
@.str_119 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"ByteBuf\00" }, align 8
@.str_120 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"StrBuf\00" }, align 8
@.str_121 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"BitSet\00" }, align 8
@.str_122 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Arena\00" }, align 8
@.str_123 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"begin\00" }, align 8
@.str_124 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"end\00" }, align 8
@.str_125 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"used\00" }, align 8
@.str_126 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"persist_str\00" }, align 8
@.str_127 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"persist_bytes\00" }, align 8
@.str_128 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"num_cpus\00" }, align 8
@.str_129 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"Channel\00" }, align 8
@.str_130 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"Channel<Any>\00" }, align 8
@.str_131 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Task\00" }, align 8
@.str_132 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"spawn\00" }, align 8
@.str_133 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Task<Any>\00" }, align 8
@.str_134 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"all\00" }, align 8
@.str_135 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"sleep_ms\00" }, align 8
@.str_136 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"from_json\00" }, align 8
@.str_137 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"dot_i64\00" }, align 8
@.str_138 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"dot_i8\00" }, align 8
@.str_139 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"sad_u8\00" }, align 8
@.str_140 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"add_i64\00" }, align 8
@.str_141 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"read_bytes\00" }, align 8
@.str_142 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"Result<Bytes, str>\00" }, align 8
@.str_143 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"len\00" }, align 8
@.str_144 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"byte_at\00" }, align 8
@.str_145 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"read_i32\00" }, align 8
@.str_146 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"index_of\00" }, align 8
@.str_147 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"last_index_of\00" }, align 8
@.str_148 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"to_json\00" }, align 8
@.str_149 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"send\00" }, align 8
@.str_150 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"recv\00" }, align 8
@.str_151 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"try_recv\00" }, align 8
@.str_152 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"recv_timeout\00" }, align 8
@.str_153 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option<Any>\00" }, align 8
@.str_154 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"await\00" }, align 8
@.str_155 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"await_timeout\00" }, align 8
@.str_156 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"any\00" }, align 8
@.str_157 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"each\00" }, align 8
@.str_158 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"find\00" }, align 8
@.str_159 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"fold\00" }, align 8
@.str_160 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"keys\00" }, align 8
@.str_161 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"set\00" }, align 8
@.str_162 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"write_i32\00" }, align 8
@.str_163 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"push_bytes\00" }, align 8
@.str_164 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_bytes\00" }, align 8
@.str_165 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"slice\00" }, align 8
@.str_166 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"append\00" }, align 8
@.str_167 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"to_list\00" }, align 8
@.str_168 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"push\00" }, align 8
@.str_169 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"trim\00" }, align 8
@.str_170 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_upper\00" }, align 8
@.str_171 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_lower\00" }, align 8
@.str_172 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"replace\00" }, align 8
@.str_173 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"join\00" }, align 8
@.str_174 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"to_str\00" }, align 8
@.str_175 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"contains\00" }, align 8
@.str_176 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"starts_with\00" }, align 8
@.str_177 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"ends_with\00" }, align 8
@.str_178 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"has\00" }, align 8
@.str_179 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"split\00" }, align 8
@.str_180 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"lines\00" }, align 8
@.str_181 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"remove\00" }, align 8
@.str_182 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"filter\00" }, align 8
@.str_183 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"map\00" }, align 8
@.str_184 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"->\00" }, align 8
@.str_185 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0202 \00" }, align 8
@.str_186 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c": `\00" }, align 8
@.str_187 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"` expects \00" }, align 8
@.str_188 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" arg(s), got \00" }, align 8
@.str_189 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0203 \00" }, align 8
@.str_190 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c": arg `\00" }, align 8
@.str_191 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"` of `\00" }, align 8
@.str_192 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"` expects `\00" }, align 8
@.str_193 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"`, got `\00" }, align 8
@.str_194 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0201 \00" }, align 8
@.str_195 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c": unknown function `\00" }, align 8
@.str_196 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0205 \00" }, align 8
@.str_197 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c": `let \00" }, align 8
@.str_198 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c": \00" }, align 8
@.str_199 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"` got `\00" }, align 8
@.str_200 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"1\00" }, align 8
@.str_201 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0207 \00" }, align 8
@.str_202 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c": cannot assign to immutable variable `\00" }, align 8
@.str_203 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"` (use `let mut \00" }, align 8
@.str_204 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"`)\00" }, align 8
@.str_205 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0204 \00" }, align 8
@.str_206 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c": return expects `\00" }, align 8
@.str_207 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Some\00" }, align 8
@.str_208 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"None\00" }, align 8
@.str_209 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"Ok\00" }, align 8
@.str_210 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"Result<Any, Any>\00" }, align 8
@.str_211 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Err\00" }, align 8
@.str_212 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option.Some\00" }, align 8
@.str_213 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option.None\00" }, align 8
@.str_214 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Result.Ok\00" }, align 8
@.str_215 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"Result.Err\00" }, align 8
@.str_216 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".bs\00" }, align 8
@.str_217 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"/\00" }, align 8
@.str_218 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"core/\00" }, align 8
@.str_219 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0301 \00" }, align 8
@.str_220 = private constant { i64, i32, i32, [52 x i8] } { i64 -1, i32 1, i32 51, [52 x i8] c": core/ module cannot declare boundary capabilities\00" }, align 8
@.str_221 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0303 \00" }, align 8
@.str_222 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c": capability `\00" }, align 8
@.str_223 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"` not allowed by brainstorm.toml\00" }, align 8
@.str_224 = private constant { i64, i32, i32, [50 x i8] } { i64 -1, i32 1, i32 49, [50 x i8] c": extern \22C\22 fn requires `boundary allow { Ffi }`\00" }, align 8
@.str_225 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0302 \00" }, align 8
@.str_226 = private constant { i64, i32, i32, [46 x i8] } { i64 -1, i32 1, i32 45, [46 x i8] c": pure module cannot import boundary module `\00" }, align 8
@.str_227 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0209 \00" }, align 8
@.str_228 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c": unknown trait `\00" }, align 8
@.str_229 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"` in `impl \00" }, align 8
@.str_230 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" for \00" }, align 8
@.str_231 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c": `impl \00" }, align 8
@.str_232 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"` method `\00" }, align 8
@.str_233 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"` has \00" }, align 8
@.str_234 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c" params, trait requires \00" }, align 8
@.str_235 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c"` missing required method `\00" }, align 8

define internal ptr @bs_fn_core_check_bs_suggest_similar(ptr %arg_needle, ptr %arg_candidates) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  %r12 = alloca i64
  %r13 = alloca ptr
  %r21 = alloca ptr
  %r22 = alloca i1
  %r23 = alloca i1
  %r38 = alloca i64
  %r56 = alloca i64
  %r59 = alloca ptr
  %r66 = alloca i64
  %r67 = alloca ptr
  %r78 = alloca i64
  store ptr %arg_needle, ptr %r1
  store ptr %arg_candidates, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call ptr @bs_str_lower(ptr %r3)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = getelementptr inbounds i8, ptr %r6, i64 12
  %r8 = load i32, ptr %r7
  %r9 = zext i32 %r8 to i64
  %r10 = getelementptr inbounds i8, ptr %r6, i64 24
  %r11 = load ptr, ptr %r10
  store i64 0, ptr %r12
  br label %f_c_1
f_c_1:
  %r14 = load i64, ptr %r12
  %r15 = icmp slt i64 %r14, %r9
  br i1 %r15, label %f_b_2, label %f_e_4
f_b_2:
  %r16 = getelementptr inbounds i64, ptr %r11, i64 %r14
  %r17 = load i64, ptr %r16
  %r18 = inttoptr i64 %r17 to ptr
  store ptr %r18, ptr %r13
  %r19 = load ptr, ptr %r13
  %r20 = call ptr @bs_str_lower(ptr %r19)
  store ptr %r20, ptr %r21
  %r24 = load ptr, ptr %r21
  %r25 = load ptr, ptr %r5
  %r26 = call i8 @bs_str_eq(ptr %r24, ptr %r25)
  %r27 = icmp ne i8 %r26, 0
  store i1 %r27, ptr %r23
  br i1 %r27, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r28 = load ptr, ptr %r21
  %r29 = load ptr, ptr %r5
  %r30 = call i8 @bs_str_starts_with(ptr %r28, ptr %r29)
  %r31 = icmp ne i8 %r30, 0
  store i1 %r31, ptr %r23
  br label %sc_end_6
sc_end_6:
  %r32 = load i1, ptr %r23
  store i1 %r32, ptr %r22
  br i1 %r32, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r33 = load ptr, ptr %r5
  %r34 = load ptr, ptr %r21
  %r35 = call i8 @bs_str_starts_with(ptr %r33, ptr %r34)
  %r36 = icmp ne i8 %r35, 0
  store i1 %r36, ptr %r22
  br label %sc_end_8
sc_end_8:
  %r37 = load i1, ptr %r22
  store i64 0, ptr %r38
  br i1 %r37, label %if_t_9, label %if_e_10
if_t_9:
  %r39 = load ptr, ptr %r13
  %r40 = call ptr @bs_str_concat(ptr @.str_1, ptr %r39)
  %r41 = call ptr @bs_str_concat(ptr %r40, ptr @.str_2)
  %r42 = load ptr, ptr %r21
  %r43 = icmp ne ptr %r42, %r41
  br i1 %r43, label %arc_d_12, label %arc_s_13
arc_d_12:
  call void @bs_dec_rc(ptr %r42)
  br label %arc_s_13
arc_s_13:
  %r44 = load ptr, ptr %r5
  %r45 = icmp ne ptr %r44, %r41
  br i1 %r45, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r44)
  br label %arc_s_15
arc_s_15:
  ret ptr %r41
if_e_10:
  br label %if_x_11
if_x_11:
  %r46 = load i64, ptr %r38
  %r47 = inttoptr i64 %r46 to ptr
  call void @bs_inc_rc(ptr %r47)
  %r48 = load ptr, ptr %r21
  %r49 = icmp ne ptr %r48, %r47
  br i1 %r49, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r48)
  br label %arc_s_17
arc_s_17:
  br label %f_s_3
f_s_3:
  %r50 = add i64 %r14, 1
  store i64 %r50, ptr %r12
  br label %f_c_1
f_e_4:
  %r51 = load ptr, ptr %r5
  %r52 = getelementptr inbounds i8, ptr %r51, i64 12
  %r53 = load i32, ptr %r52
  %r54 = zext i32 %r53 to i64
  %r55 = icmp sge i64 %r54, 3
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_18, label %if_e_19
if_t_18:
  %r57 = load ptr, ptr %r5
  %r58 = call ptr @bs_str_slice(ptr %r57, i64 0, i64 3)
  store ptr %r58, ptr %r59
  %r60 = load ptr, ptr %r2
  %r61 = getelementptr inbounds i8, ptr %r60, i64 12
  %r62 = load i32, ptr %r61
  %r63 = zext i32 %r62 to i64
  %r64 = getelementptr inbounds i8, ptr %r60, i64 24
  %r65 = load ptr, ptr %r64
  store i64 0, ptr %r66
  br label %f_c_21
f_c_21:
  %r68 = load i64, ptr %r66
  %r69 = icmp slt i64 %r68, %r63
  br i1 %r69, label %f_b_22, label %f_e_24
f_b_22:
  %r70 = getelementptr inbounds i64, ptr %r65, i64 %r68
  %r71 = load i64, ptr %r70
  %r72 = inttoptr i64 %r71 to ptr
  store ptr %r72, ptr %r67
  %r73 = load ptr, ptr %r67
  %r74 = call ptr @bs_str_lower(ptr %r73)
  %r75 = load ptr, ptr %r59
  %r76 = call i8 @bs_str_starts_with(ptr %r74, ptr %r75)
  %r77 = icmp ne i8 %r76, 0
  store i64 0, ptr %r78
  br i1 %r77, label %if_t_25, label %if_e_26
if_t_25:
  %r79 = load ptr, ptr %r67
  %r80 = call ptr @bs_str_concat(ptr @.str_1, ptr %r79)
  %r81 = call ptr @bs_str_concat(ptr %r80, ptr @.str_2)
  %r82 = load ptr, ptr %r59
  %r83 = icmp ne ptr %r82, %r81
  br i1 %r83, label %arc_d_28, label %arc_s_29
arc_d_28:
  call void @bs_dec_rc(ptr %r82)
  br label %arc_s_29
arc_s_29:
  %r84 = load ptr, ptr %r5
  %r85 = icmp ne ptr %r84, %r81
  br i1 %r85, label %arc_d_30, label %arc_s_31
arc_d_30:
  call void @bs_dec_rc(ptr %r84)
  br label %arc_s_31
arc_s_31:
  ret ptr %r81
if_e_26:
  br label %if_x_27
if_x_27:
  %r86 = load i64, ptr %r78
  %r87 = inttoptr i64 %r86 to ptr
  call void @bs_inc_rc(ptr %r87)
  br label %f_s_23
f_s_23:
  %r88 = add i64 %r68, 1
  store i64 %r88, ptr %r66
  br label %f_c_21
f_e_24:
  %r89 = load ptr, ptr %r59
  call void @bs_dec_rc(ptr %r89)
  store i64 0, ptr %r56
  br label %if_x_20
if_e_19:
  br label %if_x_20
if_x_20:
  %r90 = load i64, ptr %r56
  %r91 = load ptr, ptr %r5
  %r92 = icmp ne ptr %r91, @.str_3
  br i1 %r92, label %arc_d_32, label %arc_s_33
arc_d_32:
  call void @bs_dec_rc(ptr %r91)
  br label %arc_s_33
arc_s_33:
  ret ptr @.str_3

}

define internal i1 @bs_fn_core_check_bs_is_gen_ty(ptr %arg_ty) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i1
  %r3 = alloca i1
  store ptr %arg_ty, ptr %r1
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds i8, ptr %r4, i64 12
  %r6 = load i32, ptr %r5
  %r7 = zext i32 %r6 to i64
  %r8 = icmp eq i64 %r7, 1
  store i1 %r8, ptr %r3
  br i1 %r8, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r9 = load ptr, ptr %r1
  %r10 = add i64 0, 16
  %r11 = getelementptr inbounds i8, ptr %r9, i64 %r10
  %r12 = load i8, ptr %r11
  %r13 = zext i8 %r12 to i64
  %r14 = icmp sge i64 %r13, 65
  store i1 %r14, ptr %r3
  br label %sc_end_2
sc_end_2:
  %r15 = load i1, ptr %r3
  store i1 %r15, ptr %r2
  br i1 %r15, label %sc_rhs_3, label %sc_end_4
sc_rhs_3:
  %r16 = load ptr, ptr %r1
  %r17 = add i64 0, 16
  %r18 = getelementptr inbounds i8, ptr %r16, i64 %r17
  %r19 = load i8, ptr %r18
  %r20 = zext i8 %r19 to i64
  %r21 = icmp sle i64 %r20, 90
  store i1 %r21, ptr %r2
  br label %sc_end_4
sc_end_4:
  %r22 = load i1, ptr %r2
  ret i1 %r22

}

define internal ptr @bs_fn_core_check_bs_base_ty(ptr %arg_ty) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r7 = alloca i64
  store ptr %arg_ty, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i64 @bs_str_index_of(ptr %r2, ptr @.str_4)
  store i64 %r3, ptr %r4
  %r5 = load i64, ptr %r4
  %r6 = icmp sgt i64 %r5, 0
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  %r8 = load ptr, ptr %r1
  %r9 = load i64, ptr %r4
  %r10 = call ptr @bs_str_slice(ptr %r8, i64 0, i64 %r9)
  ret ptr %r10
if_e_2:
  br label %if_x_3
if_x_3:
  %r11 = load i64, ptr %r7
  %r12 = inttoptr i64 %r11 to ptr
  %r13 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r13)
  ret ptr %r13

}

define internal i1 @bs_fn_core_check_bs_types_compatible(ptr %arg_expected, ptr %arg_actual) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r4 = alloca i1
  %r5 = alloca i1
  %r21 = alloca i64
  %r24 = alloca i1
  %r30 = alloca i64
  %r37 = alloca i64
  %r40 = alloca i1
  %r47 = alloca i1
  %r56 = alloca i64
  %r59 = alloca i1
  %r67 = alloca i64
  %r70 = alloca i1
  %r78 = alloca i64
  %r81 = alloca i1
  %r89 = alloca i64
  %r92 = alloca i1
  %r100 = alloca i64
  %r103 = alloca i1
  %r111 = alloca i64
  %r114 = alloca i1
  %r122 = alloca i64
  %r125 = alloca i1
  %r133 = alloca i64
  %r136 = alloca i1
  %r144 = alloca i64
  %r147 = alloca i1
  %r155 = alloca i64
  store ptr %arg_expected, ptr %r1
  store ptr %arg_actual, ptr %r2
  %r6 = load ptr, ptr %r1
  %r7 = call i8 @bs_str_eq(ptr %r6, ptr @.str_3)
  %r8 = icmp ne i8 %r7, 0
  store i1 %r8, ptr %r5
  br i1 %r8, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r9 = load ptr, ptr %r2
  %r10 = call i8 @bs_str_eq(ptr %r9, ptr @.str_3)
  %r11 = icmp ne i8 %r10, 0
  store i1 %r11, ptr %r5
  br label %sc_end_2
sc_end_2:
  %r12 = load i1, ptr %r5
  store i1 %r12, ptr %r4
  br i1 %r12, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r13 = load ptr, ptr %r1
  %r14 = call i8 @bs_str_eq(ptr %r13, ptr @.str_5)
  %r15 = icmp ne i8 %r14, 0
  store i1 %r15, ptr %r4
  br label %sc_end_4
sc_end_4:
  %r16 = load i1, ptr %r4
  store i1 %r16, ptr %r3
  br i1 %r16, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r17 = load ptr, ptr %r2
  %r18 = call i8 @bs_str_eq(ptr %r17, ptr @.str_5)
  %r19 = icmp ne i8 %r18, 0
  store i1 %r19, ptr %r3
  br label %sc_end_6
sc_end_6:
  %r20 = load i1, ptr %r3
  store i64 0, ptr %r21
  br i1 %r20, label %if_t_7, label %if_e_8
if_t_7:
  ret i1 true
if_e_8:
  br label %if_x_9
if_x_9:
  %r22 = load i64, ptr %r21
  %r23 = icmp ne i64 %r22, 0
  %r25 = load ptr, ptr %r1
  %r26 = call i1 @bs_fn_core_check_bs_is_gen_ty(ptr %r25)
  store i1 %r26, ptr %r24
  br i1 %r26, label %sc_end_11, label %sc_rhs_10
sc_rhs_10:
  %r27 = load ptr, ptr %r2
  %r28 = call i1 @bs_fn_core_check_bs_is_gen_ty(ptr %r27)
  store i1 %r28, ptr %r24
  br label %sc_end_11
sc_end_11:
  %r29 = load i1, ptr %r24
  store i64 0, ptr %r30
  br i1 %r29, label %if_t_12, label %if_e_13
if_t_12:
  ret i1 true
if_e_13:
  br label %if_x_14
if_x_14:
  %r31 = load i64, ptr %r30
  %r32 = icmp ne i64 %r31, 0
  %r33 = load ptr, ptr %r1
  %r34 = load ptr, ptr %r2
  %r35 = call i8 @bs_str_eq(ptr %r33, ptr %r34)
  %r36 = icmp ne i8 %r35, 0
  store i64 0, ptr %r37
  br i1 %r36, label %if_t_15, label %if_e_16
if_t_15:
  ret i1 true
if_e_16:
  br label %if_x_17
if_x_17:
  %r38 = load i64, ptr %r37
  %r39 = icmp ne i64 %r38, 0
  %r41 = load ptr, ptr %r1
  %r42 = call ptr @bs_fn_core_check_bs_base_ty(ptr %r41)
  %r43 = load ptr, ptr %r2
  %r44 = call ptr @bs_fn_core_check_bs_base_ty(ptr %r43)
  %r45 = call i8 @bs_str_eq(ptr %r42, ptr %r44)
  %r46 = icmp ne i8 %r45, 0
  store i1 %r46, ptr %r40
  br i1 %r46, label %sc_rhs_18, label %sc_end_19
sc_rhs_18:
  %r48 = load ptr, ptr %r1
  %r49 = call i8 @bs_str_contains(ptr %r48, ptr @.str_4)
  %r50 = icmp ne i8 %r49, 0
  store i1 %r50, ptr %r47
  br i1 %r50, label %sc_end_21, label %sc_rhs_20
sc_rhs_20:
  %r51 = load ptr, ptr %r2
  %r52 = call i8 @bs_str_contains(ptr %r51, ptr @.str_4)
  %r53 = icmp ne i8 %r52, 0
  store i1 %r53, ptr %r47
  br label %sc_end_21
sc_end_21:
  %r54 = load i1, ptr %r47
  store i1 %r54, ptr %r40
  br label %sc_end_19
sc_end_19:
  %r55 = load i1, ptr %r40
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_22, label %if_e_23
if_t_22:
  ret i1 true
if_e_23:
  br label %if_x_24
if_x_24:
  %r57 = load i64, ptr %r56
  %r58 = icmp ne i64 %r57, 0
  %r60 = load ptr, ptr %r1
  %r61 = call i8 @bs_str_eq(ptr %r60, ptr @.str_6)
  %r62 = icmp ne i8 %r61, 0
  store i1 %r62, ptr %r59
  br i1 %r62, label %sc_rhs_25, label %sc_end_26
sc_rhs_25:
  %r63 = load ptr, ptr %r2
  %r64 = call i8 @bs_str_eq(ptr %r63, ptr @.str_7)
  %r65 = icmp ne i8 %r64, 0
  store i1 %r65, ptr %r59
  br label %sc_end_26
sc_end_26:
  %r66 = load i1, ptr %r59
  store i64 0, ptr %r67
  br i1 %r66, label %if_t_27, label %if_e_28
if_t_27:
  ret i1 true
if_e_28:
  br label %if_x_29
if_x_29:
  %r68 = load i64, ptr %r67
  %r69 = icmp ne i64 %r68, 0
  %r71 = load ptr, ptr %r1
  %r72 = call i8 @bs_str_eq(ptr %r71, ptr @.str_7)
  %r73 = icmp ne i8 %r72, 0
  store i1 %r73, ptr %r70
  br i1 %r73, label %sc_rhs_30, label %sc_end_31
sc_rhs_30:
  %r74 = load ptr, ptr %r2
  %r75 = call i8 @bs_str_eq(ptr %r74, ptr @.str_6)
  %r76 = icmp ne i8 %r75, 0
  store i1 %r76, ptr %r70
  br label %sc_end_31
sc_end_31:
  %r77 = load i1, ptr %r70
  store i64 0, ptr %r78
  br i1 %r77, label %if_t_32, label %if_e_33
if_t_32:
  ret i1 true
if_e_33:
  br label %if_x_34
if_x_34:
  %r79 = load i64, ptr %r78
  %r80 = icmp ne i64 %r79, 0
  %r82 = load ptr, ptr %r1
  %r83 = call i8 @bs_str_starts_with(ptr %r82, ptr @.str_8)
  %r84 = icmp ne i8 %r83, 0
  store i1 %r84, ptr %r81
  br i1 %r84, label %sc_rhs_35, label %sc_end_36
sc_rhs_35:
  %r85 = load ptr, ptr %r2
  %r86 = call i8 @bs_str_eq(ptr %r85, ptr @.str_9)
  %r87 = icmp ne i8 %r86, 0
  store i1 %r87, ptr %r81
  br label %sc_end_36
sc_end_36:
  %r88 = load i1, ptr %r81
  store i64 0, ptr %r89
  br i1 %r88, label %if_t_37, label %if_e_38
if_t_37:
  ret i1 true
if_e_38:
  br label %if_x_39
if_x_39:
  %r90 = load i64, ptr %r89
  %r91 = icmp ne i64 %r90, 0
  %r93 = load ptr, ptr %r1
  %r94 = call i8 @bs_str_starts_with(ptr %r93, ptr @.str_10)
  %r95 = icmp ne i8 %r94, 0
  store i1 %r95, ptr %r92
  br i1 %r95, label %sc_rhs_40, label %sc_end_41
sc_rhs_40:
  %r96 = load ptr, ptr %r2
  %r97 = call i8 @bs_str_starts_with(ptr %r96, ptr @.str_10)
  %r98 = icmp ne i8 %r97, 0
  store i1 %r98, ptr %r92
  br label %sc_end_41
sc_end_41:
  %r99 = load i1, ptr %r92
  store i64 0, ptr %r100
  br i1 %r99, label %if_t_42, label %if_e_43
if_t_42:
  ret i1 true
if_e_43:
  br label %if_x_44
if_x_44:
  %r101 = load i64, ptr %r100
  %r102 = icmp ne i64 %r101, 0
  %r104 = load ptr, ptr %r1
  %r105 = call i8 @bs_str_starts_with(ptr %r104, ptr @.str_11)
  %r106 = icmp ne i8 %r105, 0
  store i1 %r106, ptr %r103
  br i1 %r106, label %sc_rhs_45, label %sc_end_46
sc_rhs_45:
  %r107 = load ptr, ptr %r2
  %r108 = call i8 @bs_str_starts_with(ptr %r107, ptr @.str_11)
  %r109 = icmp ne i8 %r108, 0
  store i1 %r109, ptr %r103
  br label %sc_end_46
sc_end_46:
  %r110 = load i1, ptr %r103
  store i64 0, ptr %r111
  br i1 %r110, label %if_t_47, label %if_e_48
if_t_47:
  ret i1 true
if_e_48:
  br label %if_x_49
if_x_49:
  %r112 = load i64, ptr %r111
  %r113 = icmp ne i64 %r112, 0
  %r115 = load ptr, ptr %r1
  %r116 = call i8 @bs_str_starts_with(ptr %r115, ptr @.str_12)
  %r117 = icmp ne i8 %r116, 0
  store i1 %r117, ptr %r114
  br i1 %r117, label %sc_rhs_50, label %sc_end_51
sc_rhs_50:
  %r118 = load ptr, ptr %r2
  %r119 = call i8 @bs_str_starts_with(ptr %r118, ptr @.str_12)
  %r120 = icmp ne i8 %r119, 0
  store i1 %r120, ptr %r114
  br label %sc_end_51
sc_end_51:
  %r121 = load i1, ptr %r114
  store i64 0, ptr %r122
  br i1 %r121, label %if_t_52, label %if_e_53
if_t_52:
  ret i1 true
if_e_53:
  br label %if_x_54
if_x_54:
  %r123 = load i64, ptr %r122
  %r124 = icmp ne i64 %r123, 0
  %r126 = load ptr, ptr %r1
  %r127 = call i8 @bs_str_starts_with(ptr %r126, ptr @.str_13)
  %r128 = icmp ne i8 %r127, 0
  store i1 %r128, ptr %r125
  br i1 %r128, label %sc_rhs_55, label %sc_end_56
sc_rhs_55:
  %r129 = load ptr, ptr %r2
  %r130 = call i8 @bs_str_starts_with(ptr %r129, ptr @.str_13)
  %r131 = icmp ne i8 %r130, 0
  store i1 %r131, ptr %r125
  br label %sc_end_56
sc_end_56:
  %r132 = load i1, ptr %r125
  store i64 0, ptr %r133
  br i1 %r132, label %if_t_57, label %if_e_58
if_t_57:
  ret i1 true
if_e_58:
  br label %if_x_59
if_x_59:
  %r134 = load i64, ptr %r133
  %r135 = icmp ne i64 %r134, 0
  %r137 = load ptr, ptr %r1
  %r138 = call i8 @bs_str_starts_with(ptr %r137, ptr @.str_14)
  %r139 = icmp ne i8 %r138, 0
  store i1 %r139, ptr %r136
  br i1 %r139, label %sc_rhs_60, label %sc_end_61
sc_rhs_60:
  %r140 = load ptr, ptr %r2
  %r141 = call i8 @bs_str_starts_with(ptr %r140, ptr @.str_14)
  %r142 = icmp ne i8 %r141, 0
  store i1 %r142, ptr %r136
  br label %sc_end_61
sc_end_61:
  %r143 = load i1, ptr %r136
  store i64 0, ptr %r144
  br i1 %r143, label %if_t_62, label %if_e_63
if_t_62:
  ret i1 true
if_e_63:
  br label %if_x_64
if_x_64:
  %r145 = load i64, ptr %r144
  %r146 = icmp ne i64 %r145, 0
  %r148 = load ptr, ptr %r1
  %r149 = call i8 @bs_str_starts_with(ptr %r148, ptr @.str_15)
  %r150 = icmp ne i8 %r149, 0
  store i1 %r150, ptr %r147
  br i1 %r150, label %sc_rhs_65, label %sc_end_66
sc_rhs_65:
  %r151 = load ptr, ptr %r2
  %r152 = call i8 @bs_str_starts_with(ptr %r151, ptr @.str_15)
  %r153 = icmp ne i8 %r152, 0
  store i1 %r153, ptr %r147
  br label %sc_end_66
sc_end_66:
  %r154 = load i1, ptr %r147
  store i64 0, ptr %r155
  br i1 %r154, label %if_t_67, label %if_e_68
if_t_67:
  ret i1 true
if_e_68:
  br label %if_x_69
if_x_69:
  %r156 = load i64, ptr %r155
  %r157 = icmp ne i64 %r156, 0
  ret i1 false

}

define internal ptr @bs_fn_core_check_bs_list_elem_ty(ptr %arg_ty) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i1
  %r10 = alloca i64
  store ptr %arg_ty, ptr %r1
  %r3 = load ptr, ptr %r1
  %r4 = call i8 @bs_str_starts_with(ptr %r3, ptr @.str_8)
  %r5 = icmp ne i8 %r4, 0
  store i1 %r5, ptr %r2
  br i1 %r5, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r6 = load ptr, ptr %r1
  %r7 = call i8 @bs_str_ends_with(ptr %r6, ptr @.str_16)
  %r8 = icmp ne i8 %r7, 0
  store i1 %r8, ptr %r2
  br label %sc_end_2
sc_end_2:
  %r9 = load i1, ptr %r2
  store i64 0, ptr %r10
  br i1 %r9, label %if_t_3, label %if_e_4
if_t_3:
  %r11 = load ptr, ptr %r1
  %r12 = load ptr, ptr %r1
  %r13 = getelementptr inbounds i8, ptr %r12, i64 12
  %r14 = load i32, ptr %r13
  %r15 = zext i32 %r14 to i64
  %r16 = sub i64 %r15, 1
  %r17 = call ptr @bs_str_slice(ptr %r11, i64 5, i64 %r16)
  ret ptr %r17
if_e_4:
  br label %if_x_5
if_x_5:
  %r18 = load i64, ptr %r10
  %r19 = inttoptr i64 %r18 to ptr
  ret ptr @.str_5

}

define internal ptr @bs_fn_core_check_bs_opt_res_inner(ptr %arg_ty) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i1
  %r10 = alloca i64
  %r20 = alloca i1
  %r28 = alloca i64
  %r36 = alloca ptr
  %r39 = alloca ptr
  %r45 = alloca i64
  store ptr %arg_ty, ptr %r1
  %r3 = load ptr, ptr %r1
  %r4 = call i8 @bs_str_starts_with(ptr %r3, ptr @.str_11)
  %r5 = icmp ne i8 %r4, 0
  store i1 %r5, ptr %r2
  br i1 %r5, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r6 = load ptr, ptr %r1
  %r7 = call i8 @bs_str_ends_with(ptr %r6, ptr @.str_16)
  %r8 = icmp ne i8 %r7, 0
  store i1 %r8, ptr %r2
  br label %sc_end_2
sc_end_2:
  %r9 = load i1, ptr %r2
  store i64 0, ptr %r10
  br i1 %r9, label %if_t_3, label %if_e_4
if_t_3:
  %r11 = load ptr, ptr %r1
  %r12 = load ptr, ptr %r1
  %r13 = getelementptr inbounds i8, ptr %r12, i64 12
  %r14 = load i32, ptr %r13
  %r15 = zext i32 %r14 to i64
  %r16 = sub i64 %r15, 1
  %r17 = call ptr @bs_str_slice(ptr %r11, i64 7, i64 %r16)
  ret ptr %r17
if_e_4:
  br label %if_x_5
if_x_5:
  %r18 = load i64, ptr %r10
  %r19 = inttoptr i64 %r18 to ptr
  %r21 = load ptr, ptr %r1
  %r22 = call i8 @bs_str_starts_with(ptr %r21, ptr @.str_12)
  %r23 = icmp ne i8 %r22, 0
  store i1 %r23, ptr %r20
  br i1 %r23, label %sc_rhs_6, label %sc_end_7
sc_rhs_6:
  %r24 = load ptr, ptr %r1
  %r25 = call i8 @bs_str_ends_with(ptr %r24, ptr @.str_16)
  %r26 = icmp ne i8 %r25, 0
  store i1 %r26, ptr %r20
  br label %sc_end_7
sc_end_7:
  %r27 = load i1, ptr %r20
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_8, label %if_e_9
if_t_8:
  %r29 = load ptr, ptr %r1
  %r30 = load ptr, ptr %r1
  %r31 = getelementptr inbounds i8, ptr %r30, i64 12
  %r32 = load i32, ptr %r31
  %r33 = zext i32 %r32 to i64
  %r34 = sub i64 %r33, 1
  %r35 = call ptr @bs_str_slice(ptr %r29, i64 7, i64 %r34)
  store ptr %r35, ptr %r36
  %r37 = load ptr, ptr %r36
  %r38 = call ptr @bs_str_split(ptr %r37, ptr @.str_17)
  store ptr %r38, ptr %r39
  %r40 = load ptr, ptr %r39
  %r41 = getelementptr inbounds i8, ptr %r40, i64 12
  %r42 = load i32, ptr %r41
  %r43 = zext i32 %r42 to i64
  %r44 = icmp sge i64 %r43, 1
  store i64 0, ptr %r45
  br i1 %r44, label %if_t_11, label %if_e_12
if_t_11:
  %r46 = load ptr, ptr %r39
  %r47 = getelementptr inbounds i8, ptr %r46, i64 24
  %r48 = load ptr, ptr %r47
  %r49 = getelementptr inbounds i64, ptr %r48, i64 0
  %r50 = load i64, ptr %r49
  %r51 = inttoptr i64 %r50 to ptr
  %r52 = call ptr @bs_str_trim(ptr %r51)
  %r53 = load ptr, ptr %r39
  %r54 = icmp ne ptr %r53, %r52
  br i1 %r54, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r53)
  br label %arc_s_15
arc_s_15:
  %r55 = load ptr, ptr %r36
  %r56 = icmp ne ptr %r55, %r52
  br i1 %r56, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r55)
  br label %arc_s_17
arc_s_17:
  ret ptr %r52
if_e_12:
  br label %if_x_13
if_x_13:
  %r57 = load i64, ptr %r45
  %r58 = inttoptr i64 %r57 to ptr
  call void @bs_inc_rc(ptr %r58)
  %r59 = load ptr, ptr %r39
  %r60 = icmp ne ptr %r59, %r58
  br i1 %r60, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r59)
  br label %arc_s_19
arc_s_19:
  %r61 = load ptr, ptr %r36
  %r62 = icmp ne ptr %r61, %r58
  br i1 %r62, label %arc_d_20, label %arc_s_21
arc_d_20:
  call void @bs_dec_rc(ptr %r61)
  br label %arc_s_21
arc_s_21:
  %r63 = ptrtoint ptr %r58 to i64
  store i64 %r63, ptr %r28
  br label %if_x_10
if_e_9:
  br label %if_x_10
if_x_10:
  %r64 = load i64, ptr %r28
  %r65 = inttoptr i64 %r64 to ptr
  ret ptr @.str_5

}

define internal i1 @bs_fn_core_check_bs_is_capability_ns(ptr %arg_ns) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i1
  %r3 = alloca i1
  %r4 = alloca i1
  %r5 = alloca i1
  %r6 = alloca i1
  %r7 = alloca i1
  %r8 = alloca i1
  store ptr %arg_ns, ptr %r1
  %r9 = load ptr, ptr %r1
  %r10 = call i8 @bs_str_eq(ptr %r9, ptr @.str_18)
  %r11 = icmp ne i8 %r10, 0
  store i1 %r11, ptr %r8
  br i1 %r11, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r12 = load ptr, ptr %r1
  %r13 = call i8 @bs_str_eq(ptr %r12, ptr @.str_19)
  %r14 = icmp ne i8 %r13, 0
  store i1 %r14, ptr %r8
  br label %sc_end_2
sc_end_2:
  %r15 = load i1, ptr %r8
  store i1 %r15, ptr %r7
  br i1 %r15, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r16 = load ptr, ptr %r1
  %r17 = call i8 @bs_str_eq(ptr %r16, ptr @.str_20)
  %r18 = icmp ne i8 %r17, 0
  store i1 %r18, ptr %r7
  br label %sc_end_4
sc_end_4:
  %r19 = load i1, ptr %r7
  store i1 %r19, ptr %r6
  br i1 %r19, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r20 = load ptr, ptr %r1
  %r21 = call i8 @bs_str_eq(ptr %r20, ptr @.str_21)
  %r22 = icmp ne i8 %r21, 0
  store i1 %r22, ptr %r6
  br label %sc_end_6
sc_end_6:
  %r23 = load i1, ptr %r6
  store i1 %r23, ptr %r5
  br i1 %r23, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r24 = load ptr, ptr %r1
  %r25 = call i8 @bs_str_eq(ptr %r24, ptr @.str_22)
  %r26 = icmp ne i8 %r25, 0
  store i1 %r26, ptr %r5
  br label %sc_end_8
sc_end_8:
  %r27 = load i1, ptr %r5
  store i1 %r27, ptr %r4
  br i1 %r27, label %sc_end_10, label %sc_rhs_9
sc_rhs_9:
  %r28 = load ptr, ptr %r1
  %r29 = call i8 @bs_str_eq(ptr %r28, ptr @.str_23)
  %r30 = icmp ne i8 %r29, 0
  store i1 %r30, ptr %r4
  br label %sc_end_10
sc_end_10:
  %r31 = load i1, ptr %r4
  store i1 %r31, ptr %r3
  br i1 %r31, label %sc_end_12, label %sc_rhs_11
sc_rhs_11:
  %r32 = load ptr, ptr %r1
  %r33 = call i8 @bs_str_eq(ptr %r32, ptr @.str_24)
  %r34 = icmp ne i8 %r33, 0
  store i1 %r34, ptr %r3
  br label %sc_end_12
sc_end_12:
  %r35 = load i1, ptr %r3
  store i1 %r35, ptr %r2
  br i1 %r35, label %sc_end_14, label %sc_rhs_13
sc_rhs_13:
  %r36 = load ptr, ptr %r1
  %r37 = call i8 @bs_str_eq(ptr %r36, ptr @.str_25)
  %r38 = icmp ne i8 %r37, 0
  store i1 %r38, ptr %r2
  br label %sc_end_14
sc_end_14:
  %r39 = load i1, ptr %r2
  ret i1 %r39

}

define internal i1 @bs_fn_core_check_bs_has_cap(ptr %arg_caps, ptr %arg_cap) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r9 = alloca i64
  %r10 = alloca ptr
  %r20 = alloca i64
  store ptr %arg_caps, ptr %r1
  store ptr %arg_cap, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 12
  %r5 = load i32, ptr %r4
  %r6 = zext i32 %r5 to i64
  %r7 = getelementptr inbounds i8, ptr %r3, i64 24
  %r8 = load ptr, ptr %r7
  store i64 0, ptr %r9
  br label %f_c_1
f_c_1:
  %r11 = load i64, ptr %r9
  %r12 = icmp slt i64 %r11, %r6
  br i1 %r12, label %f_b_2, label %f_e_4
f_b_2:
  %r13 = getelementptr inbounds i64, ptr %r8, i64 %r11
  %r14 = load i64, ptr %r13
  %r15 = inttoptr i64 %r14 to ptr
  store ptr %r15, ptr %r10
  %r16 = load ptr, ptr %r10
  %r17 = load ptr, ptr %r2
  %r18 = call i8 @bs_str_eq(ptr %r16, ptr %r17)
  %r19 = icmp ne i8 %r18, 0
  store i64 0, ptr %r20
  br i1 %r19, label %if_t_5, label %if_e_6
if_t_5:
  ret i1 true
if_e_6:
  br label %if_x_7
if_x_7:
  %r21 = load i64, ptr %r20
  %r22 = icmp ne i64 %r21, 0
  br label %f_s_3
f_s_3:
  %r23 = add i64 %r11, 1
  store i64 %r23, ptr %r9
  br label %f_c_1
f_e_4:
  ret i1 false

}

define internal ptr @bs_fn_core_check_bs_push_diag(ptr %arg_ctx, ptr %arg_msg) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  store ptr %arg_msg, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call ptr @bs_record_reuse(ptr %r3, i64 14)
  %r5 = load ptr, ptr %r1
  %r6 = getelementptr inbounds i8, ptr %r5, i64 120
  %r7 = load ptr, ptr %r6
  %r8 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r8)
  %r9 = ptrtoint ptr %r8 to i64
  %r10 = call ptr @bs_list_push(ptr %r7, i64 %r9)
  call void @bs_inc_rc(ptr %r10)
  %r11 = getelementptr inbounds i8, ptr %r4, i64 120
  store ptr %r10, ptr %r11
  call void @bs_inc_rc(ptr %r4)
  ret ptr %r4

}

define internal ptr @bs_fn_core_check_bs_check_expr(ptr %arg_ctx, ptr %arg_e) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca i64
  %r12 = alloca i64
  %r23 = alloca ptr
  %r35 = alloca i1
  %r47 = alloca ptr
  %r67 = alloca ptr
  %r69 = alloca i64
  %r76 = alloca i64
  %r88 = alloca ptr
  %r104 = alloca i64
  %r116 = alloca ptr
  %r132 = alloca i64
  %r141 = alloca i1
  %r142 = alloca i1
  %r143 = alloca i1
  %r144 = alloca i1
  %r145 = alloca i1
  %r146 = alloca i1
  %r147 = alloca i1
  %r148 = alloca i1
  %r149 = alloca i1
  %r188 = alloca i64
  %r203 = alloca i64
  %r226 = alloca ptr
  %r230 = alloca ptr
  %r232 = alloca i64
  %r236 = alloca ptr
  %r240 = alloca i64
  %r273 = alloca ptr
  %r277 = alloca ptr
  %r281 = alloca ptr
  %r283 = alloca i64
  %r287 = alloca ptr
  %r293 = alloca ptr
  %r294 = alloca i1
  %r295 = alloca i1
  %r296 = alloca i1
  %r297 = alloca i1
  %r298 = alloca i1
  %r299 = alloca i1
  %r300 = alloca i1
  %r332 = alloca i64
  %r347 = alloca i1
  %r351 = alloca i1
  %r364 = alloca i64
  %r401 = alloca ptr
  %r405 = alloca ptr
  %r407 = alloca i64
  %r409 = alloca i64
  %r415 = alloca ptr
  %r417 = alloca i64
  %r422 = alloca ptr
  %r429 = alloca i64
  %r441 = alloca ptr
  %r456 = alloca i64
  %r463 = alloca ptr
  %r475 = alloca i64
  %r486 = alloca ptr
  %r492 = alloca ptr
  %r494 = alloca ptr
  %r501 = alloca i64
  %r502 = alloca ptr
  %r514 = alloca i64
  %r542 = alloca ptr
  %r584 = alloca ptr
  %r588 = alloca ptr
  %r590 = alloca i64
  %r594 = alloca ptr
  %r600 = alloca ptr
  %r624 = alloca ptr
  %r626 = alloca i64
  %r627 = alloca ptr
  %r628 = alloca i64
  %r644 = alloca ptr
  %r648 = alloca i1
  %r658 = alloca i64
  %r682 = alloca ptr
  %r686 = alloca ptr
  %r690 = alloca ptr
  %r692 = alloca i64
  %r699 = alloca i64
  %r700 = alloca ptr
  %r709 = alloca ptr
  %r717 = alloca ptr
  %r726 = alloca i64
  %r733 = alloca ptr
  %r772 = alloca ptr
  %r778 = alloca ptr
  %r780 = alloca ptr
  %r787 = alloca i64
  %r788 = alloca ptr
  %r807 = alloca i64
  %r808 = alloca ptr
  %r814 = alloca i1
  %r821 = alloca i64
  %r822 = alloca ptr
  %r832 = alloca i64
  %r838 = alloca i64
  %r842 = alloca ptr
  %r886 = alloca ptr
  %r890 = alloca ptr
  %r894 = alloca ptr
  %r896 = alloca i64
  %r900 = alloca ptr
  %r910 = alloca i64
  %r911 = alloca ptr
  %r920 = alloca ptr
  %r934 = alloca i64
  %r945 = alloca ptr
  %r951 = alloca ptr
  %r953 = alloca ptr
  %r960 = alloca i64
  %r961 = alloca ptr
  %r980 = alloca i64
  %r981 = alloca ptr
  %r987 = alloca i1
  %r994 = alloca i64
  %r995 = alloca ptr
  %r1005 = alloca i64
  %r1011 = alloca i64
  %r1015 = alloca ptr
  %r1062 = alloca ptr
  %r1066 = alloca ptr
  %r1068 = alloca i64
  %r1072 = alloca ptr
  %r1078 = alloca ptr
  %r1083 = alloca ptr
  %r1088 = alloca i64
  %r1097 = alloca ptr
  %r1122 = alloca ptr
  %r1124 = alloca i64
  %r1128 = alloca ptr
  %r1150 = alloca ptr
  %r1154 = alloca ptr
  %r1156 = alloca i64
  %r1160 = alloca ptr
  %r1165 = alloca i64
  %r1171 = alloca ptr
  %r1173 = alloca i64
  %r1180 = alloca i64
  %r1192 = alloca ptr
  %r1217 = alloca ptr
  %r1221 = alloca ptr
  %r1223 = alloca i64
  %r1230 = alloca ptr
  %r1237 = alloca i64
  %r1238 = alloca ptr
  %r1276 = alloca ptr
  %r1280 = alloca ptr
  %r1282 = alloca i64
  %r1286 = alloca ptr
  %r1290 = alloca ptr
  %r1297 = alloca i64
  %r1298 = alloca ptr
  %r1315 = alloca ptr
  %r1321 = alloca i64
  %r1341 = alloca ptr
  %r1369 = alloca ptr
  %r1373 = alloca ptr
  %r1385 = alloca ptr
  %r1389 = alloca ptr
  %r1393 = alloca ptr
  %r1395 = alloca i64
  %r1399 = alloca ptr
  %r1405 = alloca ptr
  %r1411 = alloca ptr
  %r1412 = alloca i1
  %r1426 = alloca i64
  %r1437 = alloca ptr
  %r1462 = alloca ptr
  %r1466 = alloca ptr
  %r1470 = alloca ptr
  %r1472 = alloca i64
  %r1476 = alloca ptr
  %r1488 = alloca i64
  %r1499 = alloca ptr
  %r1505 = alloca ptr
  %r1506 = alloca i1
  %r1513 = alloca i64
  %r1514 = alloca ptr
  %r1522 = alloca ptr
  %r1526 = alloca i64
  %r1533 = alloca i64
  %r1540 = alloca i64
  %r1541 = alloca ptr
  %r1547 = alloca i1
  %r1554 = alloca i64
  %r1555 = alloca ptr
  %r1563 = alloca ptr
  %r1564 = alloca i1
  %r1565 = alloca i1
  %r1566 = alloca i1
  %r1598 = alloca i64
  %r1605 = alloca i64
  %r1636 = alloca ptr
  %r1637 = alloca i64
  %r1653 = alloca ptr
  %r1657 = alloca i1
  %r1667 = alloca i64
  store ptr %arg_ctx, ptr %r1
  store ptr %arg_e, ptr %r2
  %r3 = load ptr, ptr %r1
  store ptr %r3, ptr %r4
  call void @bs_inc_rc(ptr %r3)
  %r5 = load ptr, ptr %r2
  store i64 0, ptr %r6
  %r7 = getelementptr inbounds i8, ptr %r5, i64 16
  %r8 = load i64, ptr %r7
  %r9 = icmp eq i64 %r8, 10
  br i1 %r9, label %m_arm_2, label %m_next_3
m_arm_2:
  %r10 = getelementptr inbounds i8, ptr %r5, i64 24
  %r11 = load i64, ptr %r10
  store i64 %r11, ptr %r12
  %r13 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r14 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r14)
  %r15 = getelementptr inbounds i8, ptr %r13, i64 16
  store ptr %r14, ptr %r15
  call void @bs_inc_rc(ptr @.str_26)
  %r16 = getelementptr inbounds i8, ptr %r13, i64 24
  store ptr @.str_26, ptr %r16
  %r17 = ptrtoint ptr %r13 to i64
  store i64 %r17, ptr %r6
  br label %m_end_1
m_next_3:
  %r18 = getelementptr inbounds i8, ptr %r5, i64 16
  %r19 = load i64, ptr %r18
  %r20 = icmp eq i64 %r19, 11
  br i1 %r20, label %m_arm_4, label %m_next_5
m_arm_4:
  %r21 = getelementptr inbounds i8, ptr %r5, i64 24
  %r22 = load i64, ptr %r21
  %r24 = inttoptr i64 %r22 to ptr
  store ptr %r24, ptr %r23
  %r25 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r26 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r26)
  %r27 = getelementptr inbounds i8, ptr %r25, i64 16
  store ptr %r26, ptr %r27
  call void @bs_inc_rc(ptr @.str_27)
  %r28 = getelementptr inbounds i8, ptr %r25, i64 24
  store ptr @.str_27, ptr %r28
  %r29 = ptrtoint ptr %r25 to i64
  store i64 %r29, ptr %r6
  br label %m_end_1
m_next_5:
  %r30 = getelementptr inbounds i8, ptr %r5, i64 16
  %r31 = load i64, ptr %r30
  %r32 = icmp eq i64 %r31, 12
  br i1 %r32, label %m_arm_6, label %m_next_7
m_arm_6:
  %r33 = getelementptr inbounds i8, ptr %r5, i64 24
  %r34 = load i64, ptr %r33
  %r36 = icmp ne i64 %r34, 0
  store i1 %r36, ptr %r35
  %r37 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r38 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r38)
  %r39 = getelementptr inbounds i8, ptr %r37, i64 16
  store ptr %r38, ptr %r39
  call void @bs_inc_rc(ptr @.str_28)
  %r40 = getelementptr inbounds i8, ptr %r37, i64 24
  store ptr @.str_28, ptr %r40
  %r41 = ptrtoint ptr %r37 to i64
  store i64 %r41, ptr %r6
  br label %m_end_1
m_next_7:
  %r42 = getelementptr inbounds i8, ptr %r5, i64 16
  %r43 = load i64, ptr %r42
  %r44 = icmp eq i64 %r43, 13
  br i1 %r44, label %m_arm_8, label %m_next_9
m_arm_8:
  %r45 = getelementptr inbounds i8, ptr %r5, i64 24
  %r46 = load i64, ptr %r45
  %r48 = inttoptr i64 %r46 to ptr
  store ptr %r48, ptr %r47
  %r49 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r50 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r50)
  %r51 = getelementptr inbounds i8, ptr %r49, i64 16
  store ptr %r50, ptr %r51
  call void @bs_inc_rc(ptr @.str_29)
  %r52 = getelementptr inbounds i8, ptr %r49, i64 24
  store ptr @.str_29, ptr %r52
  %r53 = ptrtoint ptr %r49 to i64
  store i64 %r53, ptr %r6
  br label %m_end_1
m_next_9:
  %r54 = getelementptr inbounds i8, ptr %r5, i64 16
  %r55 = load i64, ptr %r54
  %r56 = icmp eq i64 %r55, 14
  br i1 %r56, label %m_arm_10, label %m_next_11
m_arm_10:
  %r57 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r58 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r58)
  %r59 = getelementptr inbounds i8, ptr %r57, i64 16
  store ptr %r58, ptr %r59
  call void @bs_inc_rc(ptr @.str_6)
  %r60 = getelementptr inbounds i8, ptr %r57, i64 24
  store ptr @.str_6, ptr %r60
  %r61 = ptrtoint ptr %r57 to i64
  store i64 %r61, ptr %r6
  br label %m_end_1
m_next_11:
  %r62 = getelementptr inbounds i8, ptr %r5, i64 16
  %r63 = load i64, ptr %r62
  %r64 = icmp eq i64 %r63, 15
  br i1 %r64, label %m_arm_12, label %m_next_13
m_arm_12:
  %r65 = getelementptr inbounds i8, ptr %r5, i64 24
  %r66 = load i64, ptr %r65
  %r68 = inttoptr i64 %r66 to ptr
  store ptr %r68, ptr %r67
  store i64 0, ptr %r69
  br i1 true, label %if_t_14, label %if_e_15
if_t_14:
  %r70 = load ptr, ptr %r4
  %r71 = getelementptr inbounds i8, ptr %r70, i64 56
  %r72 = load ptr, ptr %r71
  %r73 = load ptr, ptr %r67
  %r74 = call i8 @bs_map_has(ptr %r72, ptr %r73)
  %r75 = icmp ne i8 %r74, 0
  store i64 0, ptr %r76
  br i1 %r75, label %if_t_17, label %if_e_18
if_t_17:
  %r77 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r78 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r78)
  %r79 = getelementptr inbounds i8, ptr %r77, i64 16
  store ptr %r78, ptr %r79
  %r80 = load ptr, ptr %r4
  %r81 = getelementptr inbounds i8, ptr %r80, i64 56
  %r82 = load ptr, ptr %r81
  %r83 = load ptr, ptr %r67
  %r84 = call ptr @bs_map_get(ptr %r82, ptr %r83)
  %r85 = getelementptr inbounds i8, ptr %r84, i64 16
  %r86 = load i64, ptr %r85
  %r87 = icmp eq i64 %r86, 0
  br i1 %r87, label %coal_fb_20, label %coal_ok_21
coal_fb_20:
  store ptr @.str_5, ptr %r88
  br label %coal_end_22
coal_ok_21:
  %r89 = getelementptr inbounds i8, ptr %r84, i64 24
  %r90 = load i64, ptr %r89
  %r91 = inttoptr i64 %r90 to ptr
  store ptr %r91, ptr %r88
  br label %coal_end_22
coal_end_22:
  %r92 = load ptr, ptr %r88
  call void @bs_inc_rc(ptr %r92)
  %r93 = getelementptr inbounds i8, ptr %r77, i64 24
  store ptr %r92, ptr %r93
  %r94 = load ptr, ptr %r4
  %r95 = icmp ne ptr %r94, %r77
  br i1 %r95, label %arc_d_23, label %arc_s_24
arc_d_23:
  call void @bs_dec_rc(ptr %r94)
  br label %arc_s_24
arc_s_24:
  ret ptr %r77
if_e_18:
  br label %if_x_19
if_x_19:
  %r96 = load i64, ptr %r76
  %r97 = inttoptr i64 %r96 to ptr
  %r98 = load ptr, ptr %r4
  %r99 = getelementptr inbounds i8, ptr %r98, i64 96
  %r100 = load ptr, ptr %r99
  %r101 = load ptr, ptr %r67
  %r102 = call i8 @bs_map_has(ptr %r100, ptr %r101)
  %r103 = icmp ne i8 %r102, 0
  store i64 0, ptr %r104
  br i1 %r103, label %if_t_25, label %if_e_26
if_t_25:
  %r105 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r106 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r106)
  %r107 = getelementptr inbounds i8, ptr %r105, i64 16
  store ptr %r106, ptr %r107
  %r108 = load ptr, ptr %r4
  %r109 = getelementptr inbounds i8, ptr %r108, i64 96
  %r110 = load ptr, ptr %r109
  %r111 = load ptr, ptr %r67
  %r112 = call ptr @bs_map_get(ptr %r110, ptr %r111)
  %r113 = getelementptr inbounds i8, ptr %r112, i64 16
  %r114 = load i64, ptr %r113
  %r115 = icmp eq i64 %r114, 0
  br i1 %r115, label %coal_fb_28, label %coal_ok_29
coal_fb_28:
  store ptr @.str_5, ptr %r116
  br label %coal_end_30
coal_ok_29:
  %r117 = getelementptr inbounds i8, ptr %r112, i64 24
  %r118 = load i64, ptr %r117
  %r119 = inttoptr i64 %r118 to ptr
  store ptr %r119, ptr %r116
  br label %coal_end_30
coal_end_30:
  %r120 = load ptr, ptr %r116
  call void @bs_inc_rc(ptr %r120)
  %r121 = getelementptr inbounds i8, ptr %r105, i64 24
  store ptr %r120, ptr %r121
  %r122 = load ptr, ptr %r4
  %r123 = icmp ne ptr %r122, %r105
  br i1 %r123, label %arc_d_31, label %arc_s_32
arc_d_31:
  call void @bs_dec_rc(ptr %r122)
  br label %arc_s_32
arc_s_32:
  ret ptr %r105
if_e_26:
  br label %if_x_27
if_x_27:
  %r124 = load i64, ptr %r104
  %r125 = inttoptr i64 %r124 to ptr
  %r126 = load ptr, ptr %r4
  %r127 = getelementptr inbounds i8, ptr %r126, i64 80
  %r128 = load ptr, ptr %r127
  %r129 = load ptr, ptr %r67
  %r130 = call i8 @bs_map_has(ptr %r128, ptr %r129)
  %r131 = icmp ne i8 %r130, 0
  store i64 0, ptr %r132
  br i1 %r131, label %if_t_33, label %if_e_34
if_t_33:
  %r133 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r134 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r134)
  %r135 = getelementptr inbounds i8, ptr %r133, i64 16
  store ptr %r134, ptr %r135
  call void @bs_inc_rc(ptr @.str_5)
  %r136 = getelementptr inbounds i8, ptr %r133, i64 24
  store ptr @.str_5, ptr %r136
  %r137 = load ptr, ptr %r4
  %r138 = icmp ne ptr %r137, %r133
  br i1 %r138, label %arc_d_36, label %arc_s_37
arc_d_36:
  call void @bs_dec_rc(ptr %r137)
  br label %arc_s_37
arc_s_37:
  ret ptr %r133
if_e_34:
  br label %if_x_35
if_x_35:
  %r139 = load i64, ptr %r132
  %r140 = inttoptr i64 %r139 to ptr
  %r150 = load ptr, ptr %r67
  %r151 = call i1 @bs_fn_core_check_bs_is_capability_ns(ptr %r150)
  store i1 %r151, ptr %r149
  br i1 %r151, label %sc_end_39, label %sc_rhs_38
sc_rhs_38:
  %r152 = load ptr, ptr %r67
  %r153 = call i8 @bs_str_eq(ptr %r152, ptr @.str_30)
  %r154 = icmp ne i8 %r153, 0
  store i1 %r154, ptr %r149
  br label %sc_end_39
sc_end_39:
  %r155 = load i1, ptr %r149
  store i1 %r155, ptr %r148
  br i1 %r155, label %sc_end_41, label %sc_rhs_40
sc_rhs_40:
  %r156 = load ptr, ptr %r67
  %r157 = call i8 @bs_str_eq(ptr %r156, ptr @.str_31)
  %r158 = icmp ne i8 %r157, 0
  store i1 %r158, ptr %r148
  br label %sc_end_41
sc_end_41:
  %r159 = load i1, ptr %r148
  store i1 %r159, ptr %r147
  br i1 %r159, label %sc_end_43, label %sc_rhs_42
sc_rhs_42:
  %r160 = load ptr, ptr %r67
  %r161 = call i8 @bs_str_eq(ptr %r160, ptr @.str_32)
  %r162 = icmp ne i8 %r161, 0
  store i1 %r162, ptr %r147
  br label %sc_end_43
sc_end_43:
  %r163 = load i1, ptr %r147
  store i1 %r163, ptr %r146
  br i1 %r163, label %sc_end_45, label %sc_rhs_44
sc_rhs_44:
  %r164 = load ptr, ptr %r67
  %r165 = call i8 @bs_str_eq(ptr %r164, ptr @.str_33)
  %r166 = icmp ne i8 %r165, 0
  store i1 %r166, ptr %r146
  br label %sc_end_45
sc_end_45:
  %r167 = load i1, ptr %r146
  store i1 %r167, ptr %r145
  br i1 %r167, label %sc_end_47, label %sc_rhs_46
sc_rhs_46:
  %r168 = load ptr, ptr %r67
  %r169 = call i8 @bs_str_eq(ptr %r168, ptr @.str_34)
  %r170 = icmp ne i8 %r169, 0
  store i1 %r170, ptr %r145
  br label %sc_end_47
sc_end_47:
  %r171 = load i1, ptr %r145
  store i1 %r171, ptr %r144
  br i1 %r171, label %sc_end_49, label %sc_rhs_48
sc_rhs_48:
  %r172 = load ptr, ptr %r67
  %r173 = call i8 @bs_str_eq(ptr %r172, ptr @.str_35)
  %r174 = icmp ne i8 %r173, 0
  store i1 %r174, ptr %r144
  br label %sc_end_49
sc_end_49:
  %r175 = load i1, ptr %r144
  store i1 %r175, ptr %r143
  br i1 %r175, label %sc_end_51, label %sc_rhs_50
sc_rhs_50:
  %r176 = load ptr, ptr %r67
  %r177 = call i8 @bs_str_eq(ptr %r176, ptr @.str_36)
  %r178 = icmp ne i8 %r177, 0
  store i1 %r178, ptr %r143
  br label %sc_end_51
sc_end_51:
  %r179 = load i1, ptr %r143
  store i1 %r179, ptr %r142
  br i1 %r179, label %sc_end_53, label %sc_rhs_52
sc_rhs_52:
  %r180 = load ptr, ptr %r67
  %r181 = call i8 @bs_str_eq(ptr %r180, ptr @.str_37)
  %r182 = icmp ne i8 %r181, 0
  store i1 %r182, ptr %r142
  br label %sc_end_53
sc_end_53:
  %r183 = load i1, ptr %r142
  store i1 %r183, ptr %r141
  br i1 %r183, label %sc_end_55, label %sc_rhs_54
sc_rhs_54:
  %r184 = load ptr, ptr %r67
  %r185 = call i8 @bs_str_eq(ptr %r184, ptr @.str_38)
  %r186 = icmp ne i8 %r185, 0
  store i1 %r186, ptr %r141
  br label %sc_end_55
sc_end_55:
  %r187 = load i1, ptr %r141
  store i64 0, ptr %r188
  br i1 %r187, label %if_t_56, label %if_e_57
if_t_56:
  %r189 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r190 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r190)
  %r191 = getelementptr inbounds i8, ptr %r189, i64 16
  store ptr %r190, ptr %r191
  call void @bs_inc_rc(ptr @.str_5)
  %r192 = getelementptr inbounds i8, ptr %r189, i64 24
  store ptr @.str_5, ptr %r192
  %r193 = load ptr, ptr %r4
  %r194 = icmp ne ptr %r193, %r189
  br i1 %r194, label %arc_d_59, label %arc_s_60
arc_d_59:
  call void @bs_dec_rc(ptr %r193)
  br label %arc_s_60
arc_s_60:
  ret ptr %r189
if_e_57:
  br label %if_x_58
if_x_58:
  %r195 = load i64, ptr %r188
  %r196 = inttoptr i64 %r195 to ptr
  %r197 = load ptr, ptr %r4
  %r198 = getelementptr inbounds i8, ptr %r197, i64 88
  %r199 = load ptr, ptr %r198
  %r200 = load ptr, ptr %r67
  %r201 = call i8 @bs_map_has(ptr %r199, ptr %r200)
  %r202 = icmp ne i8 %r201, 0
  store i64 0, ptr %r203
  br i1 %r202, label %if_t_61, label %if_e_62
if_t_61:
  %r204 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r205 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r205)
  %r206 = getelementptr inbounds i8, ptr %r204, i64 16
  store ptr %r205, ptr %r206
  %r207 = load ptr, ptr %r67
  call void @bs_inc_rc(ptr %r207)
  %r208 = getelementptr inbounds i8, ptr %r204, i64 24
  store ptr %r207, ptr %r208
  %r209 = load ptr, ptr %r4
  %r210 = icmp ne ptr %r209, %r204
  br i1 %r210, label %arc_d_64, label %arc_s_65
arc_d_64:
  call void @bs_dec_rc(ptr %r209)
  br label %arc_s_65
arc_s_65:
  ret ptr %r204
if_e_62:
  br label %if_x_63
if_x_63:
  %r211 = load i64, ptr %r203
  %r212 = inttoptr i64 %r211 to ptr
  %r213 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r214 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r214)
  %r215 = getelementptr inbounds i8, ptr %r213, i64 16
  store ptr %r214, ptr %r215
  call void @bs_inc_rc(ptr @.str_5)
  %r216 = getelementptr inbounds i8, ptr %r213, i64 24
  store ptr @.str_5, ptr %r216
  %r217 = ptrtoint ptr %r213 to i64
  store i64 %r217, ptr %r69
  br label %if_x_16
if_e_15:
  br label %if_x_16
if_x_16:
  %r218 = load i64, ptr %r69
  %r219 = inttoptr i64 %r218 to ptr
  %r220 = ptrtoint ptr %r219 to i64
  store i64 %r220, ptr %r6
  br label %m_end_1
m_next_13:
  %r221 = getelementptr inbounds i8, ptr %r5, i64 16
  %r222 = load i64, ptr %r221
  %r223 = icmp eq i64 %r222, 16
  br i1 %r223, label %m_arm_66, label %m_next_67
m_arm_66:
  %r224 = getelementptr inbounds i8, ptr %r5, i64 24
  %r225 = load i64, ptr %r224
  %r227 = inttoptr i64 %r225 to ptr
  store ptr %r227, ptr %r226
  %r228 = getelementptr inbounds i8, ptr %r5, i64 32
  %r229 = load i64, ptr %r228
  %r231 = inttoptr i64 %r229 to ptr
  store ptr %r231, ptr %r230
  store i64 0, ptr %r232
  br i1 true, label %if_t_68, label %if_e_69
if_t_68:
  %r233 = load ptr, ptr %r4
  %r234 = load ptr, ptr %r230
  %r235 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r233, ptr %r234)
  store ptr %r235, ptr %r236
  %r237 = load ptr, ptr %r226
  %r238 = call i8 @bs_str_eq(ptr %r237, ptr @.str_39)
  %r239 = icmp ne i8 %r238, 0
  store i64 0, ptr %r240
  br i1 %r239, label %if_t_71, label %if_e_72
if_t_71:
  %r241 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r242 = load ptr, ptr %r236
  %r243 = getelementptr inbounds i8, ptr %r242, i64 16
  %r244 = load ptr, ptr %r243
  call void @bs_inc_rc(ptr %r244)
  %r245 = getelementptr inbounds i8, ptr %r241, i64 16
  store ptr %r244, ptr %r245
  call void @bs_inc_rc(ptr @.str_28)
  %r246 = getelementptr inbounds i8, ptr %r241, i64 24
  store ptr @.str_28, ptr %r246
  %r247 = load ptr, ptr %r236
  %r248 = icmp ne ptr %r247, %r241
  br i1 %r248, label %arc_d_74, label %arc_s_75
arc_d_74:
  call void @bs_dec_rc(ptr %r247)
  br label %arc_s_75
arc_s_75:
  %r249 = load ptr, ptr %r4
  %r250 = icmp ne ptr %r249, %r241
  br i1 %r250, label %arc_d_76, label %arc_s_77
arc_d_76:
  call void @bs_dec_rc(ptr %r249)
  br label %arc_s_77
arc_s_77:
  ret ptr %r241
if_e_72:
  br label %if_x_73
if_x_73:
  %r251 = load i64, ptr %r240
  %r252 = inttoptr i64 %r251 to ptr
  %r253 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r254 = load ptr, ptr %r236
  %r255 = getelementptr inbounds i8, ptr %r254, i64 16
  %r256 = load ptr, ptr %r255
  call void @bs_inc_rc(ptr %r256)
  %r257 = getelementptr inbounds i8, ptr %r253, i64 16
  store ptr %r256, ptr %r257
  %r258 = load ptr, ptr %r236
  %r259 = getelementptr inbounds i8, ptr %r258, i64 24
  %r260 = load ptr, ptr %r259
  call void @bs_inc_rc(ptr %r260)
  %r261 = getelementptr inbounds i8, ptr %r253, i64 24
  store ptr %r260, ptr %r261
  %r262 = load ptr, ptr %r236
  %r263 = icmp ne ptr %r262, %r253
  br i1 %r263, label %arc_d_78, label %arc_s_79
arc_d_78:
  call void @bs_dec_rc(ptr %r262)
  br label %arc_s_79
arc_s_79:
  %r264 = ptrtoint ptr %r253 to i64
  store i64 %r264, ptr %r232
  br label %if_x_70
if_e_69:
  br label %if_x_70
if_x_70:
  %r265 = load i64, ptr %r232
  %r266 = inttoptr i64 %r265 to ptr
  %r267 = ptrtoint ptr %r266 to i64
  store i64 %r267, ptr %r6
  br label %m_end_1
m_next_67:
  %r268 = getelementptr inbounds i8, ptr %r5, i64 16
  %r269 = load i64, ptr %r268
  %r270 = icmp eq i64 %r269, 17
  br i1 %r270, label %m_arm_80, label %m_next_81
m_arm_80:
  %r271 = getelementptr inbounds i8, ptr %r5, i64 24
  %r272 = load i64, ptr %r271
  %r274 = inttoptr i64 %r272 to ptr
  store ptr %r274, ptr %r273
  %r275 = getelementptr inbounds i8, ptr %r5, i64 32
  %r276 = load i64, ptr %r275
  %r278 = inttoptr i64 %r276 to ptr
  store ptr %r278, ptr %r277
  %r279 = getelementptr inbounds i8, ptr %r5, i64 40
  %r280 = load i64, ptr %r279
  %r282 = inttoptr i64 %r280 to ptr
  store ptr %r282, ptr %r281
  store i64 0, ptr %r283
  br i1 true, label %if_t_82, label %if_e_83
if_t_82:
  %r284 = load ptr, ptr %r4
  %r285 = load ptr, ptr %r277
  %r286 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r284, ptr %r285)
  store ptr %r286, ptr %r287
  %r288 = load ptr, ptr %r287
  %r289 = getelementptr inbounds i8, ptr %r288, i64 16
  %r290 = load ptr, ptr %r289
  %r291 = load ptr, ptr %r281
  %r292 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r290, ptr %r291)
  store ptr %r292, ptr %r293
  %r301 = load ptr, ptr %r273
  %r302 = call i8 @bs_str_eq(ptr %r301, ptr @.str_40)
  %r303 = icmp ne i8 %r302, 0
  store i1 %r303, ptr %r300
  br i1 %r303, label %sc_end_86, label %sc_rhs_85
sc_rhs_85:
  %r304 = load ptr, ptr %r273
  %r305 = call i8 @bs_str_eq(ptr %r304, ptr @.str_41)
  %r306 = icmp ne i8 %r305, 0
  store i1 %r306, ptr %r300
  br label %sc_end_86
sc_end_86:
  %r307 = load i1, ptr %r300
  store i1 %r307, ptr %r299
  br i1 %r307, label %sc_end_88, label %sc_rhs_87
sc_rhs_87:
  %r308 = load ptr, ptr %r273
  %r309 = call i8 @bs_str_eq(ptr %r308, ptr @.str_4)
  %r310 = icmp ne i8 %r309, 0
  store i1 %r310, ptr %r299
  br label %sc_end_88
sc_end_88:
  %r311 = load i1, ptr %r299
  store i1 %r311, ptr %r298
  br i1 %r311, label %sc_end_90, label %sc_rhs_89
sc_rhs_89:
  %r312 = load ptr, ptr %r273
  %r313 = call i8 @bs_str_eq(ptr %r312, ptr @.str_42)
  %r314 = icmp ne i8 %r313, 0
  store i1 %r314, ptr %r298
  br label %sc_end_90
sc_end_90:
  %r315 = load i1, ptr %r298
  store i1 %r315, ptr %r297
  br i1 %r315, label %sc_end_92, label %sc_rhs_91
sc_rhs_91:
  %r316 = load ptr, ptr %r273
  %r317 = call i8 @bs_str_eq(ptr %r316, ptr @.str_16)
  %r318 = icmp ne i8 %r317, 0
  store i1 %r318, ptr %r297
  br label %sc_end_92
sc_end_92:
  %r319 = load i1, ptr %r297
  store i1 %r319, ptr %r296
  br i1 %r319, label %sc_end_94, label %sc_rhs_93
sc_rhs_93:
  %r320 = load ptr, ptr %r273
  %r321 = call i8 @bs_str_eq(ptr %r320, ptr @.str_43)
  %r322 = icmp ne i8 %r321, 0
  store i1 %r322, ptr %r296
  br label %sc_end_94
sc_end_94:
  %r323 = load i1, ptr %r296
  store i1 %r323, ptr %r295
  br i1 %r323, label %sc_end_96, label %sc_rhs_95
sc_rhs_95:
  %r324 = load ptr, ptr %r273
  %r325 = call i8 @bs_str_eq(ptr %r324, ptr @.str_44)
  %r326 = icmp ne i8 %r325, 0
  store i1 %r326, ptr %r295
  br label %sc_end_96
sc_end_96:
  %r327 = load i1, ptr %r295
  store i1 %r327, ptr %r294
  br i1 %r327, label %sc_end_98, label %sc_rhs_97
sc_rhs_97:
  %r328 = load ptr, ptr %r273
  %r329 = call i8 @bs_str_eq(ptr %r328, ptr @.str_45)
  %r330 = icmp ne i8 %r329, 0
  store i1 %r330, ptr %r294
  br label %sc_end_98
sc_end_98:
  %r331 = load i1, ptr %r294
  store i64 0, ptr %r332
  br i1 %r331, label %if_t_99, label %if_e_100
if_t_99:
  %r333 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r334 = load ptr, ptr %r293
  %r335 = getelementptr inbounds i8, ptr %r334, i64 16
  %r336 = load ptr, ptr %r335
  call void @bs_inc_rc(ptr %r336)
  %r337 = getelementptr inbounds i8, ptr %r333, i64 16
  store ptr %r336, ptr %r337
  call void @bs_inc_rc(ptr @.str_28)
  %r338 = getelementptr inbounds i8, ptr %r333, i64 24
  store ptr @.str_28, ptr %r338
  %r339 = load ptr, ptr %r293
  %r340 = icmp ne ptr %r339, %r333
  br i1 %r340, label %arc_d_102, label %arc_s_103
arc_d_102:
  call void @bs_dec_rc(ptr %r339)
  br label %arc_s_103
arc_s_103:
  %r341 = load ptr, ptr %r287
  %r342 = icmp ne ptr %r341, %r333
  br i1 %r342, label %arc_d_104, label %arc_s_105
arc_d_104:
  call void @bs_dec_rc(ptr %r341)
  br label %arc_s_105
arc_s_105:
  %r343 = load ptr, ptr %r4
  %r344 = icmp ne ptr %r343, %r333
  br i1 %r344, label %arc_d_106, label %arc_s_107
arc_d_106:
  call void @bs_dec_rc(ptr %r343)
  br label %arc_s_107
arc_s_107:
  ret ptr %r333
if_e_100:
  br label %if_x_101
if_x_101:
  %r345 = load i64, ptr %r332
  %r346 = inttoptr i64 %r345 to ptr
  %r348 = load ptr, ptr %r273
  %r349 = call i8 @bs_str_eq(ptr %r348, ptr @.str_46)
  %r350 = icmp ne i8 %r349, 0
  store i1 %r350, ptr %r347
  br i1 %r350, label %sc_rhs_108, label %sc_end_109
sc_rhs_108:
  %r352 = load ptr, ptr %r287
  %r353 = getelementptr inbounds i8, ptr %r352, i64 24
  %r354 = load ptr, ptr %r353
  %r355 = call i8 @bs_str_eq(ptr %r354, ptr @.str_29)
  %r356 = icmp ne i8 %r355, 0
  store i1 %r356, ptr %r351
  br i1 %r356, label %sc_end_111, label %sc_rhs_110
sc_rhs_110:
  %r357 = load ptr, ptr %r293
  %r358 = getelementptr inbounds i8, ptr %r357, i64 24
  %r359 = load ptr, ptr %r358
  %r360 = call i8 @bs_str_eq(ptr %r359, ptr @.str_29)
  %r361 = icmp ne i8 %r360, 0
  store i1 %r361, ptr %r351
  br label %sc_end_111
sc_end_111:
  %r362 = load i1, ptr %r351
  store i1 %r362, ptr %r347
  br label %sc_end_109
sc_end_109:
  %r363 = load i1, ptr %r347
  store i64 0, ptr %r364
  br i1 %r363, label %if_t_112, label %if_e_113
if_t_112:
  %r365 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r366 = load ptr, ptr %r293
  %r367 = getelementptr inbounds i8, ptr %r366, i64 16
  %r368 = load ptr, ptr %r367
  call void @bs_inc_rc(ptr %r368)
  %r369 = getelementptr inbounds i8, ptr %r365, i64 16
  store ptr %r368, ptr %r369
  call void @bs_inc_rc(ptr @.str_29)
  %r370 = getelementptr inbounds i8, ptr %r365, i64 24
  store ptr @.str_29, ptr %r370
  %r371 = load ptr, ptr %r293
  %r372 = icmp ne ptr %r371, %r365
  br i1 %r372, label %arc_d_115, label %arc_s_116
arc_d_115:
  call void @bs_dec_rc(ptr %r371)
  br label %arc_s_116
arc_s_116:
  %r373 = load ptr, ptr %r287
  %r374 = icmp ne ptr %r373, %r365
  br i1 %r374, label %arc_d_117, label %arc_s_118
arc_d_117:
  call void @bs_dec_rc(ptr %r373)
  br label %arc_s_118
arc_s_118:
  %r375 = load ptr, ptr %r4
  %r376 = icmp ne ptr %r375, %r365
  br i1 %r376, label %arc_d_119, label %arc_s_120
arc_d_119:
  call void @bs_dec_rc(ptr %r375)
  br label %arc_s_120
arc_s_120:
  ret ptr %r365
if_e_113:
  br label %if_x_114
if_x_114:
  %r377 = load i64, ptr %r364
  %r378 = inttoptr i64 %r377 to ptr
  %r379 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r380 = load ptr, ptr %r293
  %r381 = getelementptr inbounds i8, ptr %r380, i64 16
  %r382 = load ptr, ptr %r381
  call void @bs_inc_rc(ptr %r382)
  %r383 = getelementptr inbounds i8, ptr %r379, i64 16
  store ptr %r382, ptr %r383
  %r384 = load ptr, ptr %r287
  %r385 = getelementptr inbounds i8, ptr %r384, i64 24
  %r386 = load ptr, ptr %r385
  call void @bs_inc_rc(ptr %r386)
  %r387 = getelementptr inbounds i8, ptr %r379, i64 24
  store ptr %r386, ptr %r387
  %r388 = load ptr, ptr %r293
  %r389 = icmp ne ptr %r388, %r379
  br i1 %r389, label %arc_d_121, label %arc_s_122
arc_d_121:
  call void @bs_dec_rc(ptr %r388)
  br label %arc_s_122
arc_s_122:
  %r390 = load ptr, ptr %r287
  %r391 = icmp ne ptr %r390, %r379
  br i1 %r391, label %arc_d_123, label %arc_s_124
arc_d_123:
  call void @bs_dec_rc(ptr %r390)
  br label %arc_s_124
arc_s_124:
  %r392 = ptrtoint ptr %r379 to i64
  store i64 %r392, ptr %r283
  br label %if_x_84
if_e_83:
  br label %if_x_84
if_x_84:
  %r393 = load i64, ptr %r283
  %r394 = inttoptr i64 %r393 to ptr
  %r395 = ptrtoint ptr %r394 to i64
  store i64 %r395, ptr %r6
  br label %m_end_1
m_next_81:
  %r396 = getelementptr inbounds i8, ptr %r5, i64 16
  %r397 = load i64, ptr %r396
  %r398 = icmp eq i64 %r397, 19
  br i1 %r398, label %m_arm_125, label %m_next_126
m_arm_125:
  %r399 = getelementptr inbounds i8, ptr %r5, i64 24
  %r400 = load i64, ptr %r399
  %r402 = inttoptr i64 %r400 to ptr
  store ptr %r402, ptr %r401
  %r403 = getelementptr inbounds i8, ptr %r5, i64 32
  %r404 = load i64, ptr %r403
  %r406 = inttoptr i64 %r404 to ptr
  store ptr %r406, ptr %r405
  store i64 0, ptr %r407
  br i1 true, label %if_t_127, label %if_e_128
if_t_127:
  %r408 = load ptr, ptr %r401
  store i64 0, ptr %r409
  %r410 = getelementptr inbounds i8, ptr %r408, i64 16
  %r411 = load i64, ptr %r410
  %r412 = icmp eq i64 %r411, 15
  br i1 %r412, label %m_arm_131, label %m_next_132
m_arm_131:
  %r413 = getelementptr inbounds i8, ptr %r408, i64 24
  %r414 = load i64, ptr %r413
  %r416 = inttoptr i64 %r414 to ptr
  store ptr %r416, ptr %r415
  store i64 0, ptr %r417
  br i1 true, label %if_t_133, label %if_e_134
if_t_133:
  %r418 = load ptr, ptr %r415
  %r419 = call ptr @bs_str_concat(ptr %r418, ptr @.str_47)
  %r420 = load ptr, ptr %r405
  %r421 = call ptr @bs_str_concat(ptr %r419, ptr %r420)
  store ptr %r421, ptr %r422
  %r423 = load ptr, ptr %r4
  %r424 = getelementptr inbounds i8, ptr %r423, i64 96
  %r425 = load ptr, ptr %r424
  %r426 = load ptr, ptr %r422
  %r427 = call i8 @bs_map_has(ptr %r425, ptr %r426)
  %r428 = icmp ne i8 %r427, 0
  store i64 0, ptr %r429
  br i1 %r428, label %if_t_136, label %if_e_137
if_t_136:
  %r430 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r431 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r431)
  %r432 = getelementptr inbounds i8, ptr %r430, i64 16
  store ptr %r431, ptr %r432
  %r433 = load ptr, ptr %r4
  %r434 = getelementptr inbounds i8, ptr %r433, i64 96
  %r435 = load ptr, ptr %r434
  %r436 = load ptr, ptr %r422
  %r437 = call ptr @bs_map_get(ptr %r435, ptr %r436)
  %r438 = getelementptr inbounds i8, ptr %r437, i64 16
  %r439 = load i64, ptr %r438
  %r440 = icmp eq i64 %r439, 0
  br i1 %r440, label %coal_fb_139, label %coal_ok_140
coal_fb_139:
  %r442 = load ptr, ptr %r415
  store ptr %r442, ptr %r441
  br label %coal_end_141
coal_ok_140:
  %r443 = getelementptr inbounds i8, ptr %r437, i64 24
  %r444 = load i64, ptr %r443
  %r445 = inttoptr i64 %r444 to ptr
  store ptr %r445, ptr %r441
  br label %coal_end_141
coal_end_141:
  %r446 = load ptr, ptr %r441
  call void @bs_inc_rc(ptr %r446)
  %r447 = getelementptr inbounds i8, ptr %r430, i64 24
  store ptr %r446, ptr %r447
  %r448 = load ptr, ptr %r4
  %r449 = icmp ne ptr %r448, %r430
  br i1 %r449, label %arc_d_142, label %arc_s_143
arc_d_142:
  call void @bs_dec_rc(ptr %r448)
  br label %arc_s_143
arc_s_143:
  ret ptr %r430
if_e_137:
  br label %if_x_138
if_x_138:
  %r450 = load i64, ptr %r429
  %r451 = inttoptr i64 %r450 to ptr
  call void @bs_inc_rc(ptr %r451)
  %r452 = ptrtoint ptr %r451 to i64
  store i64 %r452, ptr %r417
  br label %if_x_135
if_e_134:
  br label %if_x_135
if_x_135:
  %r453 = load i64, ptr %r417
  %r454 = inttoptr i64 %r453 to ptr
  %r455 = ptrtoint ptr %r454 to i64
  store i64 %r455, ptr %r409
  br label %m_end_130
m_next_132:
  store i64 0, ptr %r456
  br i1 true, label %if_t_144, label %if_e_145
if_t_144:
  store i64 0, ptr %r456
  br label %if_x_146
if_e_145:
  br label %if_x_146
if_x_146:
  %r457 = load i64, ptr %r456
  store i64 %r457, ptr %r409
  br label %m_end_130
m_end_130:
  %r458 = load i64, ptr %r409
  %r459 = inttoptr i64 %r458 to ptr
  %r460 = load ptr, ptr %r4
  %r461 = load ptr, ptr %r401
  %r462 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r460, ptr %r461)
  store ptr %r462, ptr %r463
  %r464 = load ptr, ptr %r463
  %r465 = getelementptr inbounds i8, ptr %r464, i64 16
  %r466 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r466)
  store ptr %r466, ptr %r4
  %r467 = load ptr, ptr %r4
  %r468 = getelementptr inbounds i8, ptr %r467, i64 88
  %r469 = load ptr, ptr %r468
  %r470 = load ptr, ptr %r463
  %r471 = getelementptr inbounds i8, ptr %r470, i64 24
  %r472 = load ptr, ptr %r471
  %r473 = call i8 @bs_map_has(ptr %r469, ptr %r472)
  %r474 = icmp ne i8 %r473, 0
  store i64 0, ptr %r475
  br i1 %r474, label %if_t_147, label %if_e_148
if_t_147:
  %r476 = load ptr, ptr %r4
  %r477 = getelementptr inbounds i8, ptr %r476, i64 88
  %r478 = load ptr, ptr %r477
  %r479 = load ptr, ptr %r463
  %r480 = getelementptr inbounds i8, ptr %r479, i64 24
  %r481 = load ptr, ptr %r480
  %r482 = call ptr @bs_map_get(ptr %r478, ptr %r481)
  %r483 = getelementptr inbounds i8, ptr %r482, i64 16
  %r484 = load i64, ptr %r483
  %r485 = icmp eq i64 %r484, 0
  br i1 %r485, label %coal_fb_150, label %coal_ok_151
coal_fb_150:
  %r487 = call ptr @bs_list_alloc(i64 0)
  store ptr %r487, ptr %r486
  br label %coal_end_152
coal_ok_151:
  %r488 = getelementptr inbounds i8, ptr %r482, i64 24
  %r489 = load i64, ptr %r488
  %r490 = inttoptr i64 %r489 to ptr
  store ptr %r490, ptr %r486
  br label %coal_end_152
coal_end_152:
  %r491 = load ptr, ptr %r486
  store ptr %r491, ptr %r492
  call void @bs_inc_rc(ptr %r491)
  %r493 = call ptr @bs_list_alloc(i64 0)
  store ptr %r493, ptr %r494
  %r495 = load ptr, ptr %r492
  %r496 = getelementptr inbounds i8, ptr %r495, i64 12
  %r497 = load i32, ptr %r496
  %r498 = zext i32 %r497 to i64
  %r499 = getelementptr inbounds i8, ptr %r495, i64 24
  %r500 = load ptr, ptr %r499
  store i64 0, ptr %r501
  br label %f_c_153
f_c_153:
  %r503 = load i64, ptr %r501
  %r504 = icmp slt i64 %r503, %r498
  br i1 %r504, label %f_b_154, label %f_e_156
f_b_154:
  %r505 = getelementptr inbounds i64, ptr %r500, i64 %r503
  %r506 = load i64, ptr %r505
  %r507 = inttoptr i64 %r506 to ptr
  store ptr %r507, ptr %r502
  %r508 = load ptr, ptr %r502
  %r509 = getelementptr inbounds i8, ptr %r508, i64 16
  %r510 = load ptr, ptr %r509
  %r511 = load ptr, ptr %r405
  %r512 = call i8 @bs_str_eq(ptr %r510, ptr %r511)
  %r513 = icmp ne i8 %r512, 0
  store i64 0, ptr %r514
  br i1 %r513, label %if_t_157, label %if_e_158
if_t_157:
  %r515 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r516 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r516)
  %r517 = getelementptr inbounds i8, ptr %r515, i64 16
  store ptr %r516, ptr %r517
  %r518 = load ptr, ptr %r502
  %r519 = getelementptr inbounds i8, ptr %r518, i64 24
  %r520 = load ptr, ptr %r519
  call void @bs_inc_rc(ptr %r520)
  %r521 = getelementptr inbounds i8, ptr %r515, i64 24
  store ptr %r520, ptr %r521
  %r522 = load ptr, ptr %r494
  %r523 = icmp ne ptr %r522, %r515
  br i1 %r523, label %arc_d_160, label %arc_s_161
arc_d_160:
  call void @bs_dec_rc(ptr %r522)
  br label %arc_s_161
arc_s_161:
  %r524 = load ptr, ptr %r492
  %r525 = icmp ne ptr %r524, %r515
  br i1 %r525, label %arc_d_162, label %arc_s_163
arc_d_162:
  call void @bs_dec_rc(ptr %r524)
  br label %arc_s_163
arc_s_163:
  %r526 = load ptr, ptr %r463
  %r527 = icmp ne ptr %r526, %r515
  br i1 %r527, label %arc_d_164, label %arc_s_165
arc_d_164:
  call void @bs_dec_rc(ptr %r526)
  br label %arc_s_165
arc_s_165:
  %r528 = load ptr, ptr %r4
  %r529 = icmp ne ptr %r528, %r515
  br i1 %r529, label %arc_d_166, label %arc_s_167
arc_d_166:
  call void @bs_dec_rc(ptr %r528)
  br label %arc_s_167
arc_s_167:
  ret ptr %r515
if_e_158:
  br label %if_x_159
if_x_159:
  %r530 = load i64, ptr %r514
  %r531 = inttoptr i64 %r530 to ptr
  %r532 = load ptr, ptr %r494
  %r533 = load ptr, ptr %r502
  %r534 = getelementptr inbounds i8, ptr %r533, i64 16
  %r535 = load ptr, ptr %r534
  call void @bs_inc_rc(ptr %r535)
  %r536 = ptrtoint ptr %r535 to i64
  %r537 = call ptr @bs_list_push(ptr %r532, i64 %r536)
  store ptr %r537, ptr %r494
  br label %f_s_155
f_s_155:
  %r538 = add i64 %r503, 1
  store i64 %r538, ptr %r501
  br label %f_c_153
f_e_156:
  %r539 = load ptr, ptr %r405
  %r540 = load ptr, ptr %r494
  %r541 = call ptr @bs_fn_core_check_bs_suggest_similar(ptr %r539, ptr %r540)
  store ptr %r541, ptr %r542
  %r543 = load ptr, ptr %r4
  %r544 = load ptr, ptr %r4
  %r545 = getelementptr inbounds i8, ptr %r544, i64 16
  %r546 = load ptr, ptr %r545
  %r547 = call ptr @bs_str_concat(ptr @.str_48, ptr %r546)
  %r548 = call ptr @bs_str_concat(ptr %r547, ptr @.str_49)
  %r549 = load ptr, ptr %r4
  %r550 = getelementptr inbounds i8, ptr %r549, i64 24
  %r551 = load ptr, ptr %r550
  %r552 = call ptr @bs_str_concat(ptr %r548, ptr %r551)
  %r553 = call ptr @bs_str_concat(ptr %r552, ptr @.str_50)
  %r554 = load ptr, ptr %r463
  %r555 = getelementptr inbounds i8, ptr %r554, i64 24
  %r556 = load ptr, ptr %r555
  %r557 = call ptr @bs_str_concat(ptr %r553, ptr %r556)
  %r558 = call ptr @bs_str_concat(ptr %r557, ptr @.str_51)
  %r559 = load ptr, ptr %r405
  %r560 = call ptr @bs_str_concat(ptr %r558, ptr %r559)
  %r561 = call ptr @bs_str_concat(ptr %r560, ptr @.str_52)
  %r562 = load ptr, ptr %r542
  %r563 = call ptr @bs_str_concat(ptr %r561, ptr %r562)
  %r564 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r543, ptr %r563)
  store ptr %r564, ptr %r4
  %r565 = load ptr, ptr %r542
  call void @bs_dec_rc(ptr %r565)
  %r566 = load ptr, ptr %r494
  call void @bs_dec_rc(ptr %r566)
  %r567 = load ptr, ptr %r492
  call void @bs_dec_rc(ptr %r567)
  store i64 0, ptr %r475
  br label %if_x_149
if_e_148:
  br label %if_x_149
if_x_149:
  %r568 = load i64, ptr %r475
  %r569 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r570 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r570)
  %r571 = getelementptr inbounds i8, ptr %r569, i64 16
  store ptr %r570, ptr %r571
  call void @bs_inc_rc(ptr @.str_5)
  %r572 = getelementptr inbounds i8, ptr %r569, i64 24
  store ptr @.str_5, ptr %r572
  %r573 = load ptr, ptr %r463
  %r574 = icmp ne ptr %r573, %r569
  br i1 %r574, label %arc_d_168, label %arc_s_169
arc_d_168:
  call void @bs_dec_rc(ptr %r573)
  br label %arc_s_169
arc_s_169:
  %r575 = ptrtoint ptr %r569 to i64
  store i64 %r575, ptr %r407
  br label %if_x_129
if_e_128:
  br label %if_x_129
if_x_129:
  %r576 = load i64, ptr %r407
  %r577 = inttoptr i64 %r576 to ptr
  %r578 = ptrtoint ptr %r577 to i64
  store i64 %r578, ptr %r6
  br label %m_end_1
m_next_126:
  %r579 = getelementptr inbounds i8, ptr %r5, i64 16
  %r580 = load i64, ptr %r579
  %r581 = icmp eq i64 %r580, 20
  br i1 %r581, label %m_arm_170, label %m_next_171
m_arm_170:
  %r582 = getelementptr inbounds i8, ptr %r5, i64 24
  %r583 = load i64, ptr %r582
  %r585 = inttoptr i64 %r583 to ptr
  store ptr %r585, ptr %r584
  %r586 = getelementptr inbounds i8, ptr %r5, i64 32
  %r587 = load i64, ptr %r586
  %r589 = inttoptr i64 %r587 to ptr
  store ptr %r589, ptr %r588
  store i64 0, ptr %r590
  br i1 true, label %if_t_172, label %if_e_173
if_t_172:
  %r591 = load ptr, ptr %r4
  %r592 = load ptr, ptr %r584
  %r593 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r591, ptr %r592)
  store ptr %r593, ptr %r594
  %r595 = load ptr, ptr %r594
  %r596 = getelementptr inbounds i8, ptr %r595, i64 16
  %r597 = load ptr, ptr %r596
  %r598 = load ptr, ptr %r588
  %r599 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r597, ptr %r598)
  store ptr %r599, ptr %r600
  %r601 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r602 = load ptr, ptr %r600
  %r603 = getelementptr inbounds i8, ptr %r602, i64 16
  %r604 = load ptr, ptr %r603
  call void @bs_inc_rc(ptr %r604)
  %r605 = getelementptr inbounds i8, ptr %r601, i64 16
  store ptr %r604, ptr %r605
  %r606 = load ptr, ptr %r594
  %r607 = getelementptr inbounds i8, ptr %r606, i64 24
  %r608 = load ptr, ptr %r607
  %r609 = call ptr @bs_fn_core_check_bs_list_elem_ty(ptr %r608)
  call void @bs_inc_rc(ptr %r609)
  %r610 = getelementptr inbounds i8, ptr %r601, i64 24
  store ptr %r609, ptr %r610
  %r611 = load ptr, ptr %r600
  %r612 = icmp ne ptr %r611, %r601
  br i1 %r612, label %arc_d_175, label %arc_s_176
arc_d_175:
  call void @bs_dec_rc(ptr %r611)
  br label %arc_s_176
arc_s_176:
  %r613 = load ptr, ptr %r594
  %r614 = icmp ne ptr %r613, %r601
  br i1 %r614, label %arc_d_177, label %arc_s_178
arc_d_177:
  call void @bs_dec_rc(ptr %r613)
  br label %arc_s_178
arc_s_178:
  %r615 = ptrtoint ptr %r601 to i64
  store i64 %r615, ptr %r590
  br label %if_x_174
if_e_173:
  br label %if_x_174
if_x_174:
  %r616 = load i64, ptr %r590
  %r617 = inttoptr i64 %r616 to ptr
  %r618 = ptrtoint ptr %r617 to i64
  store i64 %r618, ptr %r6
  br label %m_end_1
m_next_171:
  %r619 = getelementptr inbounds i8, ptr %r5, i64 16
  %r620 = load i64, ptr %r619
  %r621 = icmp eq i64 %r620, 21
  br i1 %r621, label %m_arm_179, label %m_next_180
m_arm_179:
  %r622 = getelementptr inbounds i8, ptr %r5, i64 24
  %r623 = load i64, ptr %r622
  %r625 = inttoptr i64 %r623 to ptr
  store ptr %r625, ptr %r624
  store i64 0, ptr %r626
  br i1 true, label %if_t_181, label %if_e_182
if_t_181:
  store ptr @.str_5, ptr %r627
  store i64 0, ptr %r628
  br label %w_c_184
w_c_184:
  %r629 = load i64, ptr %r628
  %r630 = load ptr, ptr %r624
  %r631 = getelementptr inbounds i8, ptr %r630, i64 12
  %r632 = load i32, ptr %r631
  %r633 = zext i32 %r632 to i64
  %r634 = icmp slt i64 %r629, %r633
  br i1 %r634, label %w_b_185, label %w_e_186
w_b_185:
  %r635 = load ptr, ptr %r4
  %r636 = load ptr, ptr %r624
  %r637 = load i64, ptr %r628
  %r638 = getelementptr inbounds i8, ptr %r636, i64 24
  %r639 = load ptr, ptr %r638
  %r640 = getelementptr inbounds i64, ptr %r639, i64 %r637
  %r641 = load i64, ptr %r640
  %r642 = inttoptr i64 %r641 to ptr
  %r643 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r635, ptr %r642)
  store ptr %r643, ptr %r644
  %r645 = load ptr, ptr %r644
  %r646 = getelementptr inbounds i8, ptr %r645, i64 16
  %r647 = load ptr, ptr %r646
  call void @bs_inc_rc(ptr %r647)
  store ptr %r647, ptr %r4
  %r649 = load i64, ptr %r628
  %r650 = icmp eq i64 %r649, 0
  store i1 %r650, ptr %r648
  br i1 %r650, label %sc_rhs_187, label %sc_end_188
sc_rhs_187:
  %r651 = load ptr, ptr %r644
  %r652 = getelementptr inbounds i8, ptr %r651, i64 24
  %r653 = load ptr, ptr %r652
  %r654 = call i8 @bs_str_eq(ptr %r653, ptr @.str_3)
  %r655 = icmp ne i8 %r654, 0
  %r656 = xor i1 %r655, true
  store i1 %r656, ptr %r648
  br label %sc_end_188
sc_end_188:
  %r657 = load i1, ptr %r648
  store i64 0, ptr %r658
  br i1 %r657, label %if_t_189, label %if_e_190
if_t_189:
  %r659 = load ptr, ptr %r644
  %r660 = getelementptr inbounds i8, ptr %r659, i64 24
  %r661 = load ptr, ptr %r660
  call void @bs_inc_rc(ptr %r661)
  store ptr %r661, ptr %r627
  store i64 0, ptr %r658
  br label %if_x_191
if_e_190:
  br label %if_x_191
if_x_191:
  %r662 = load i64, ptr %r658
  %r663 = load i64, ptr %r628
  %r664 = add i64 %r663, 1
  store i64 %r664, ptr %r628
  %r665 = load ptr, ptr %r644
  call void @bs_dec_rc(ptr %r665)
  br label %w_c_184
w_e_186:
  %r666 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r667 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r667)
  %r668 = getelementptr inbounds i8, ptr %r666, i64 16
  store ptr %r667, ptr %r668
  %r669 = load ptr, ptr %r627
  %r670 = call ptr @bs_str_concat(ptr @.str_8, ptr %r669)
  %r671 = call ptr @bs_str_concat(ptr %r670, ptr @.str_16)
  call void @bs_inc_rc(ptr %r671)
  %r672 = getelementptr inbounds i8, ptr %r666, i64 24
  store ptr %r671, ptr %r672
  %r673 = ptrtoint ptr %r666 to i64
  store i64 %r673, ptr %r626
  br label %if_x_183
if_e_182:
  br label %if_x_183
if_x_183:
  %r674 = load i64, ptr %r626
  %r675 = inttoptr i64 %r674 to ptr
  %r676 = ptrtoint ptr %r675 to i64
  store i64 %r676, ptr %r6
  br label %m_end_1
m_next_180:
  %r677 = getelementptr inbounds i8, ptr %r5, i64 16
  %r678 = load i64, ptr %r677
  %r679 = icmp eq i64 %r678, 22
  br i1 %r679, label %m_arm_192, label %m_next_193
m_arm_192:
  %r680 = getelementptr inbounds i8, ptr %r5, i64 24
  %r681 = load i64, ptr %r680
  %r683 = inttoptr i64 %r681 to ptr
  store ptr %r683, ptr %r682
  %r684 = getelementptr inbounds i8, ptr %r5, i64 32
  %r685 = load i64, ptr %r684
  %r687 = inttoptr i64 %r685 to ptr
  store ptr %r687, ptr %r686
  %r688 = getelementptr inbounds i8, ptr %r5, i64 40
  %r689 = load i64, ptr %r688
  %r691 = inttoptr i64 %r689 to ptr
  store ptr %r691, ptr %r690
  store i64 0, ptr %r692
  br i1 true, label %if_t_194, label %if_e_195
if_t_194:
  %r693 = load ptr, ptr %r690
  %r694 = getelementptr inbounds i8, ptr %r693, i64 12
  %r695 = load i32, ptr %r694
  %r696 = zext i32 %r695 to i64
  %r697 = getelementptr inbounds i8, ptr %r693, i64 24
  %r698 = load ptr, ptr %r697
  store i64 0, ptr %r699
  br label %f_c_197
f_c_197:
  %r701 = load i64, ptr %r699
  %r702 = icmp slt i64 %r701, %r696
  br i1 %r702, label %f_b_198, label %f_e_200
f_b_198:
  %r703 = getelementptr inbounds i64, ptr %r698, i64 %r701
  %r704 = load i64, ptr %r703
  %r705 = inttoptr i64 %r704 to ptr
  store ptr %r705, ptr %r700
  %r706 = load ptr, ptr %r4
  %r707 = load ptr, ptr %r700
  %r708 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r706, ptr %r707)
  store ptr %r708, ptr %r709
  %r710 = load ptr, ptr %r709
  %r711 = getelementptr inbounds i8, ptr %r710, i64 16
  %r712 = load ptr, ptr %r711
  call void @bs_inc_rc(ptr %r712)
  store ptr %r712, ptr %r4
  %r713 = load ptr, ptr %r709
  call void @bs_dec_rc(ptr %r713)
  br label %f_s_199
f_s_199:
  %r714 = add i64 %r701, 1
  store i64 %r714, ptr %r699
  br label %f_c_197
f_e_200:
  %r715 = load ptr, ptr %r682
  %r716 = call ptr @bs_fn_core_check_bs_base_ty(ptr %r715)
  store ptr %r716, ptr %r717
  %r718 = load ptr, ptr %r4
  %r719 = getelementptr inbounds i8, ptr %r718, i64 88
  %r720 = load ptr, ptr %r719
  %r721 = load ptr, ptr %r717
  %r722 = call i8 @bs_map_has(ptr %r720, ptr %r721)
  %r723 = icmp ne i8 %r722, 0
  %r725 = xor i1 %r723, true
  store i64 0, ptr %r726
  br i1 %r725, label %if_t_201, label %if_e_202
if_t_201:
  %r727 = load ptr, ptr %r717
  %r728 = load ptr, ptr %r4
  %r729 = getelementptr inbounds i8, ptr %r728, i64 88
  %r730 = load ptr, ptr %r729
  %r731 = call ptr @bs_map_keys(ptr %r730)
  %r732 = call ptr @bs_fn_core_check_bs_suggest_similar(ptr %r727, ptr %r731)
  store ptr %r732, ptr %r733
  %r734 = load ptr, ptr %r4
  %r735 = load ptr, ptr %r4
  %r736 = getelementptr inbounds i8, ptr %r735, i64 16
  %r737 = load ptr, ptr %r736
  %r738 = call ptr @bs_str_concat(ptr @.str_48, ptr %r737)
  %r739 = call ptr @bs_str_concat(ptr %r738, ptr @.str_49)
  %r740 = load ptr, ptr %r4
  %r741 = getelementptr inbounds i8, ptr %r740, i64 24
  %r742 = load ptr, ptr %r741
  %r743 = call ptr @bs_str_concat(ptr %r739, ptr %r742)
  %r744 = call ptr @bs_str_concat(ptr %r743, ptr @.str_53)
  %r745 = load ptr, ptr %r682
  %r746 = call ptr @bs_str_concat(ptr %r744, ptr %r745)
  %r747 = call ptr @bs_str_concat(ptr %r746, ptr @.str_52)
  %r748 = load ptr, ptr %r733
  %r749 = call ptr @bs_str_concat(ptr %r747, ptr %r748)
  %r750 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r734, ptr %r749)
  store ptr %r750, ptr %r4
  %r751 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r752 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r752)
  %r753 = getelementptr inbounds i8, ptr %r751, i64 16
  store ptr %r752, ptr %r753
  %r754 = load ptr, ptr %r682
  call void @bs_inc_rc(ptr %r754)
  %r755 = getelementptr inbounds i8, ptr %r751, i64 24
  store ptr %r754, ptr %r755
  %r756 = load ptr, ptr %r733
  %r757 = icmp ne ptr %r756, %r751
  br i1 %r757, label %arc_d_204, label %arc_s_205
arc_d_204:
  call void @bs_dec_rc(ptr %r756)
  br label %arc_s_205
arc_s_205:
  %r758 = load ptr, ptr %r717
  %r759 = icmp ne ptr %r758, %r751
  br i1 %r759, label %arc_d_206, label %arc_s_207
arc_d_206:
  call void @bs_dec_rc(ptr %r758)
  br label %arc_s_207
arc_s_207:
  %r760 = load ptr, ptr %r4
  %r761 = icmp ne ptr %r760, %r751
  br i1 %r761, label %arc_d_208, label %arc_s_209
arc_d_208:
  call void @bs_dec_rc(ptr %r760)
  br label %arc_s_209
arc_s_209:
  ret ptr %r751
if_e_202:
  br label %if_x_203
if_x_203:
  %r762 = load i64, ptr %r726
  %r763 = inttoptr i64 %r762 to ptr
  %r764 = load ptr, ptr %r4
  %r765 = getelementptr inbounds i8, ptr %r764, i64 88
  %r766 = load ptr, ptr %r765
  %r767 = load ptr, ptr %r717
  %r768 = call ptr @bs_map_get(ptr %r766, ptr %r767)
  %r769 = getelementptr inbounds i8, ptr %r768, i64 16
  %r770 = load i64, ptr %r769
  %r771 = icmp eq i64 %r770, 0
  br i1 %r771, label %coal_fb_210, label %coal_ok_211
coal_fb_210:
  %r773 = call ptr @bs_list_alloc(i64 0)
  store ptr %r773, ptr %r772
  br label %coal_end_212
coal_ok_211:
  %r774 = getelementptr inbounds i8, ptr %r768, i64 24
  %r775 = load i64, ptr %r774
  %r776 = inttoptr i64 %r775 to ptr
  store ptr %r776, ptr %r772
  br label %coal_end_212
coal_end_212:
  %r777 = load ptr, ptr %r772
  store ptr %r777, ptr %r778
  call void @bs_inc_rc(ptr %r777)
  %r779 = call ptr @bs_list_alloc(i64 0)
  store ptr %r779, ptr %r780
  %r781 = load ptr, ptr %r778
  %r782 = getelementptr inbounds i8, ptr %r781, i64 12
  %r783 = load i32, ptr %r782
  %r784 = zext i32 %r783 to i64
  %r785 = getelementptr inbounds i8, ptr %r781, i64 24
  %r786 = load ptr, ptr %r785
  store i64 0, ptr %r787
  br label %f_c_213
f_c_213:
  %r789 = load i64, ptr %r787
  %r790 = icmp slt i64 %r789, %r784
  br i1 %r790, label %f_b_214, label %f_e_216
f_b_214:
  %r791 = getelementptr inbounds i64, ptr %r786, i64 %r789
  %r792 = load i64, ptr %r791
  %r793 = inttoptr i64 %r792 to ptr
  store ptr %r793, ptr %r788
  %r794 = load ptr, ptr %r780
  %r795 = load ptr, ptr %r788
  %r796 = getelementptr inbounds i8, ptr %r795, i64 16
  %r797 = load ptr, ptr %r796
  call void @bs_inc_rc(ptr %r797)
  %r798 = ptrtoint ptr %r797 to i64
  %r799 = call ptr @bs_list_push(ptr %r794, i64 %r798)
  store ptr %r799, ptr %r780
  br label %f_s_215
f_s_215:
  %r800 = add i64 %r789, 1
  store i64 %r800, ptr %r787
  br label %f_c_213
f_e_216:
  %r801 = load ptr, ptr %r686
  %r802 = getelementptr inbounds i8, ptr %r801, i64 12
  %r803 = load i32, ptr %r802
  %r804 = zext i32 %r803 to i64
  %r805 = getelementptr inbounds i8, ptr %r801, i64 24
  %r806 = load ptr, ptr %r805
  store i64 0, ptr %r807
  br label %f_c_217
f_c_217:
  %r809 = load i64, ptr %r807
  %r810 = icmp slt i64 %r809, %r804
  br i1 %r810, label %f_b_218, label %f_e_220
f_b_218:
  %r811 = getelementptr inbounds i64, ptr %r806, i64 %r809
  %r812 = load i64, ptr %r811
  %r813 = inttoptr i64 %r812 to ptr
  store ptr %r813, ptr %r808
  store i1 false, ptr %r814
  %r815 = load ptr, ptr %r780
  %r816 = getelementptr inbounds i8, ptr %r815, i64 12
  %r817 = load i32, ptr %r816
  %r818 = zext i32 %r817 to i64
  %r819 = getelementptr inbounds i8, ptr %r815, i64 24
  %r820 = load ptr, ptr %r819
  store i64 0, ptr %r821
  br label %f_c_221
f_c_221:
  %r823 = load i64, ptr %r821
  %r824 = icmp slt i64 %r823, %r818
  br i1 %r824, label %f_b_222, label %f_e_224
f_b_222:
  %r825 = getelementptr inbounds i64, ptr %r820, i64 %r823
  %r826 = load i64, ptr %r825
  %r827 = inttoptr i64 %r826 to ptr
  store ptr %r827, ptr %r822
  %r828 = load ptr, ptr %r822
  %r829 = load ptr, ptr %r808
  %r830 = call i8 @bs_str_eq(ptr %r828, ptr %r829)
  %r831 = icmp ne i8 %r830, 0
  store i64 0, ptr %r832
  br i1 %r831, label %if_t_225, label %if_e_226
if_t_225:
  store i1 true, ptr %r814
  br label %f_e_224
if_e_226:
  br label %if_x_227
if_x_227:
  %r833 = load i64, ptr %r832
  br label %f_s_223
f_s_223:
  %r834 = add i64 %r823, 1
  store i64 %r834, ptr %r821
  br label %f_c_221
f_e_224:
  %r835 = load i1, ptr %r814
  %r837 = xor i1 %r835, true
  store i64 0, ptr %r838
  br i1 %r837, label %if_t_228, label %if_e_229
if_t_228:
  %r839 = load ptr, ptr %r808
  %r840 = load ptr, ptr %r780
  %r841 = call ptr @bs_fn_core_check_bs_suggest_similar(ptr %r839, ptr %r840)
  store ptr %r841, ptr %r842
  %r843 = load ptr, ptr %r4
  %r844 = load ptr, ptr %r4
  %r845 = getelementptr inbounds i8, ptr %r844, i64 16
  %r846 = load ptr, ptr %r845
  %r847 = call ptr @bs_str_concat(ptr @.str_48, ptr %r846)
  %r848 = call ptr @bs_str_concat(ptr %r847, ptr @.str_49)
  %r849 = load ptr, ptr %r4
  %r850 = getelementptr inbounds i8, ptr %r849, i64 24
  %r851 = load ptr, ptr %r850
  %r852 = call ptr @bs_str_concat(ptr %r848, ptr %r851)
  %r853 = call ptr @bs_str_concat(ptr %r852, ptr @.str_50)
  %r854 = load ptr, ptr %r682
  %r855 = call ptr @bs_str_concat(ptr %r853, ptr %r854)
  %r856 = call ptr @bs_str_concat(ptr %r855, ptr @.str_51)
  %r857 = load ptr, ptr %r808
  %r858 = call ptr @bs_str_concat(ptr %r856, ptr %r857)
  %r859 = call ptr @bs_str_concat(ptr %r858, ptr @.str_52)
  %r860 = load ptr, ptr %r842
  %r861 = call ptr @bs_str_concat(ptr %r859, ptr %r860)
  %r862 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r843, ptr %r861)
  store ptr %r862, ptr %r4
  %r863 = load ptr, ptr %r842
  call void @bs_dec_rc(ptr %r863)
  store i64 0, ptr %r838
  br label %if_x_230
if_e_229:
  br label %if_x_230
if_x_230:
  %r864 = load i64, ptr %r838
  br label %f_s_219
f_s_219:
  %r865 = add i64 %r809, 1
  store i64 %r865, ptr %r807
  br label %f_c_217
f_e_220:
  %r866 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r867 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r867)
  %r868 = getelementptr inbounds i8, ptr %r866, i64 16
  store ptr %r867, ptr %r868
  %r869 = load ptr, ptr %r682
  call void @bs_inc_rc(ptr %r869)
  %r870 = getelementptr inbounds i8, ptr %r866, i64 24
  store ptr %r869, ptr %r870
  %r871 = load ptr, ptr %r780
  %r872 = icmp ne ptr %r871, %r866
  br i1 %r872, label %arc_d_231, label %arc_s_232
arc_d_231:
  call void @bs_dec_rc(ptr %r871)
  br label %arc_s_232
arc_s_232:
  %r873 = load ptr, ptr %r778
  %r874 = icmp ne ptr %r873, %r866
  br i1 %r874, label %arc_d_233, label %arc_s_234
arc_d_233:
  call void @bs_dec_rc(ptr %r873)
  br label %arc_s_234
arc_s_234:
  %r875 = load ptr, ptr %r717
  %r876 = icmp ne ptr %r875, %r866
  br i1 %r876, label %arc_d_235, label %arc_s_236
arc_d_235:
  call void @bs_dec_rc(ptr %r875)
  br label %arc_s_236
arc_s_236:
  %r877 = ptrtoint ptr %r866 to i64
  store i64 %r877, ptr %r692
  br label %if_x_196
if_e_195:
  br label %if_x_196
if_x_196:
  %r878 = load i64, ptr %r692
  %r879 = inttoptr i64 %r878 to ptr
  %r880 = ptrtoint ptr %r879 to i64
  store i64 %r880, ptr %r6
  br label %m_end_1
m_next_193:
  %r881 = getelementptr inbounds i8, ptr %r5, i64 16
  %r882 = load i64, ptr %r881
  %r883 = icmp eq i64 %r882, 23
  br i1 %r883, label %m_arm_237, label %m_next_238
m_arm_237:
  %r884 = getelementptr inbounds i8, ptr %r5, i64 24
  %r885 = load i64, ptr %r884
  %r887 = inttoptr i64 %r885 to ptr
  store ptr %r887, ptr %r886
  %r888 = getelementptr inbounds i8, ptr %r5, i64 32
  %r889 = load i64, ptr %r888
  %r891 = inttoptr i64 %r889 to ptr
  store ptr %r891, ptr %r890
  %r892 = getelementptr inbounds i8, ptr %r5, i64 40
  %r893 = load i64, ptr %r892
  %r895 = inttoptr i64 %r893 to ptr
  store ptr %r895, ptr %r894
  store i64 0, ptr %r896
  br i1 true, label %if_t_239, label %if_e_240
if_t_239:
  %r897 = load ptr, ptr %r4
  %r898 = load ptr, ptr %r886
  %r899 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r897, ptr %r898)
  store ptr %r899, ptr %r900
  %r901 = load ptr, ptr %r900
  %r902 = getelementptr inbounds i8, ptr %r901, i64 16
  %r903 = load ptr, ptr %r902
  call void @bs_inc_rc(ptr %r903)
  store ptr %r903, ptr %r4
  %r904 = load ptr, ptr %r894
  %r905 = getelementptr inbounds i8, ptr %r904, i64 12
  %r906 = load i32, ptr %r905
  %r907 = zext i32 %r906 to i64
  %r908 = getelementptr inbounds i8, ptr %r904, i64 24
  %r909 = load ptr, ptr %r908
  store i64 0, ptr %r910
  br label %f_c_242
f_c_242:
  %r912 = load i64, ptr %r910
  %r913 = icmp slt i64 %r912, %r907
  br i1 %r913, label %f_b_243, label %f_e_245
f_b_243:
  %r914 = getelementptr inbounds i64, ptr %r909, i64 %r912
  %r915 = load i64, ptr %r914
  %r916 = inttoptr i64 %r915 to ptr
  store ptr %r916, ptr %r911
  %r917 = load ptr, ptr %r4
  %r918 = load ptr, ptr %r911
  %r919 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r917, ptr %r918)
  store ptr %r919, ptr %r920
  %r921 = load ptr, ptr %r920
  %r922 = getelementptr inbounds i8, ptr %r921, i64 16
  %r923 = load ptr, ptr %r922
  call void @bs_inc_rc(ptr %r923)
  store ptr %r923, ptr %r4
  %r924 = load ptr, ptr %r920
  call void @bs_dec_rc(ptr %r924)
  br label %f_s_244
f_s_244:
  %r925 = add i64 %r912, 1
  store i64 %r925, ptr %r910
  br label %f_c_242
f_e_245:
  %r926 = load ptr, ptr %r4
  %r927 = getelementptr inbounds i8, ptr %r926, i64 88
  %r928 = load ptr, ptr %r927
  %r929 = load ptr, ptr %r900
  %r930 = getelementptr inbounds i8, ptr %r929, i64 24
  %r931 = load ptr, ptr %r930
  %r932 = call i8 @bs_map_has(ptr %r928, ptr %r931)
  %r933 = icmp ne i8 %r932, 0
  store i64 0, ptr %r934
  br i1 %r933, label %if_t_246, label %if_e_247
if_t_246:
  %r935 = load ptr, ptr %r4
  %r936 = getelementptr inbounds i8, ptr %r935, i64 88
  %r937 = load ptr, ptr %r936
  %r938 = load ptr, ptr %r900
  %r939 = getelementptr inbounds i8, ptr %r938, i64 24
  %r940 = load ptr, ptr %r939
  %r941 = call ptr @bs_map_get(ptr %r937, ptr %r940)
  %r942 = getelementptr inbounds i8, ptr %r941, i64 16
  %r943 = load i64, ptr %r942
  %r944 = icmp eq i64 %r943, 0
  br i1 %r944, label %coal_fb_249, label %coal_ok_250
coal_fb_249:
  %r946 = call ptr @bs_list_alloc(i64 0)
  store ptr %r946, ptr %r945
  br label %coal_end_251
coal_ok_250:
  %r947 = getelementptr inbounds i8, ptr %r941, i64 24
  %r948 = load i64, ptr %r947
  %r949 = inttoptr i64 %r948 to ptr
  store ptr %r949, ptr %r945
  br label %coal_end_251
coal_end_251:
  %r950 = load ptr, ptr %r945
  store ptr %r950, ptr %r951
  call void @bs_inc_rc(ptr %r950)
  %r952 = call ptr @bs_list_alloc(i64 0)
  store ptr %r952, ptr %r953
  %r954 = load ptr, ptr %r951
  %r955 = getelementptr inbounds i8, ptr %r954, i64 12
  %r956 = load i32, ptr %r955
  %r957 = zext i32 %r956 to i64
  %r958 = getelementptr inbounds i8, ptr %r954, i64 24
  %r959 = load ptr, ptr %r958
  store i64 0, ptr %r960
  br label %f_c_252
f_c_252:
  %r962 = load i64, ptr %r960
  %r963 = icmp slt i64 %r962, %r957
  br i1 %r963, label %f_b_253, label %f_e_255
f_b_253:
  %r964 = getelementptr inbounds i64, ptr %r959, i64 %r962
  %r965 = load i64, ptr %r964
  %r966 = inttoptr i64 %r965 to ptr
  store ptr %r966, ptr %r961
  %r967 = load ptr, ptr %r953
  %r968 = load ptr, ptr %r961
  %r969 = getelementptr inbounds i8, ptr %r968, i64 16
  %r970 = load ptr, ptr %r969
  call void @bs_inc_rc(ptr %r970)
  %r971 = ptrtoint ptr %r970 to i64
  %r972 = call ptr @bs_list_push(ptr %r967, i64 %r971)
  store ptr %r972, ptr %r953
  br label %f_s_254
f_s_254:
  %r973 = add i64 %r962, 1
  store i64 %r973, ptr %r960
  br label %f_c_252
f_e_255:
  %r974 = load ptr, ptr %r890
  %r975 = getelementptr inbounds i8, ptr %r974, i64 12
  %r976 = load i32, ptr %r975
  %r977 = zext i32 %r976 to i64
  %r978 = getelementptr inbounds i8, ptr %r974, i64 24
  %r979 = load ptr, ptr %r978
  store i64 0, ptr %r980
  br label %f_c_256
f_c_256:
  %r982 = load i64, ptr %r980
  %r983 = icmp slt i64 %r982, %r977
  br i1 %r983, label %f_b_257, label %f_e_259
f_b_257:
  %r984 = getelementptr inbounds i64, ptr %r979, i64 %r982
  %r985 = load i64, ptr %r984
  %r986 = inttoptr i64 %r985 to ptr
  store ptr %r986, ptr %r981
  store i1 false, ptr %r987
  %r988 = load ptr, ptr %r953
  %r989 = getelementptr inbounds i8, ptr %r988, i64 12
  %r990 = load i32, ptr %r989
  %r991 = zext i32 %r990 to i64
  %r992 = getelementptr inbounds i8, ptr %r988, i64 24
  %r993 = load ptr, ptr %r992
  store i64 0, ptr %r994
  br label %f_c_260
f_c_260:
  %r996 = load i64, ptr %r994
  %r997 = icmp slt i64 %r996, %r991
  br i1 %r997, label %f_b_261, label %f_e_263
f_b_261:
  %r998 = getelementptr inbounds i64, ptr %r993, i64 %r996
  %r999 = load i64, ptr %r998
  %r1000 = inttoptr i64 %r999 to ptr
  store ptr %r1000, ptr %r995
  %r1001 = load ptr, ptr %r995
  %r1002 = load ptr, ptr %r981
  %r1003 = call i8 @bs_str_eq(ptr %r1001, ptr %r1002)
  %r1004 = icmp ne i8 %r1003, 0
  store i64 0, ptr %r1005
  br i1 %r1004, label %if_t_264, label %if_e_265
if_t_264:
  store i1 true, ptr %r987
  br label %f_e_263
if_e_265:
  br label %if_x_266
if_x_266:
  %r1006 = load i64, ptr %r1005
  br label %f_s_262
f_s_262:
  %r1007 = add i64 %r996, 1
  store i64 %r1007, ptr %r994
  br label %f_c_260
f_e_263:
  %r1008 = load i1, ptr %r987
  %r1010 = xor i1 %r1008, true
  store i64 0, ptr %r1011
  br i1 %r1010, label %if_t_267, label %if_e_268
if_t_267:
  %r1012 = load ptr, ptr %r981
  %r1013 = load ptr, ptr %r953
  %r1014 = call ptr @bs_fn_core_check_bs_suggest_similar(ptr %r1012, ptr %r1013)
  store ptr %r1014, ptr %r1015
  %r1016 = load ptr, ptr %r4
  %r1017 = load ptr, ptr %r4
  %r1018 = getelementptr inbounds i8, ptr %r1017, i64 16
  %r1019 = load ptr, ptr %r1018
  %r1020 = call ptr @bs_str_concat(ptr @.str_48, ptr %r1019)
  %r1021 = call ptr @bs_str_concat(ptr %r1020, ptr @.str_49)
  %r1022 = load ptr, ptr %r4
  %r1023 = getelementptr inbounds i8, ptr %r1022, i64 24
  %r1024 = load ptr, ptr %r1023
  %r1025 = call ptr @bs_str_concat(ptr %r1021, ptr %r1024)
  %r1026 = call ptr @bs_str_concat(ptr %r1025, ptr @.str_50)
  %r1027 = load ptr, ptr %r900
  %r1028 = getelementptr inbounds i8, ptr %r1027, i64 24
  %r1029 = load ptr, ptr %r1028
  %r1030 = call ptr @bs_str_concat(ptr %r1026, ptr %r1029)
  %r1031 = call ptr @bs_str_concat(ptr %r1030, ptr @.str_51)
  %r1032 = load ptr, ptr %r981
  %r1033 = call ptr @bs_str_concat(ptr %r1031, ptr %r1032)
  %r1034 = call ptr @bs_str_concat(ptr %r1033, ptr @.str_52)
  %r1035 = load ptr, ptr %r1015
  %r1036 = call ptr @bs_str_concat(ptr %r1034, ptr %r1035)
  %r1037 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1016, ptr %r1036)
  store ptr %r1037, ptr %r4
  %r1038 = load ptr, ptr %r1015
  call void @bs_dec_rc(ptr %r1038)
  store i64 0, ptr %r1011
  br label %if_x_269
if_e_268:
  br label %if_x_269
if_x_269:
  %r1039 = load i64, ptr %r1011
  br label %f_s_258
f_s_258:
  %r1040 = add i64 %r982, 1
  store i64 %r1040, ptr %r980
  br label %f_c_256
f_e_259:
  %r1041 = load ptr, ptr %r953
  call void @bs_dec_rc(ptr %r1041)
  %r1042 = load ptr, ptr %r951
  call void @bs_dec_rc(ptr %r1042)
  store i64 0, ptr %r934
  br label %if_x_248
if_e_247:
  br label %if_x_248
if_x_248:
  %r1043 = load i64, ptr %r934
  %r1044 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1045 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1045)
  %r1046 = getelementptr inbounds i8, ptr %r1044, i64 16
  store ptr %r1045, ptr %r1046
  %r1047 = load ptr, ptr %r900
  %r1048 = getelementptr inbounds i8, ptr %r1047, i64 24
  %r1049 = load ptr, ptr %r1048
  call void @bs_inc_rc(ptr %r1049)
  %r1050 = getelementptr inbounds i8, ptr %r1044, i64 24
  store ptr %r1049, ptr %r1050
  %r1051 = load ptr, ptr %r900
  %r1052 = icmp ne ptr %r1051, %r1044
  br i1 %r1052, label %arc_d_270, label %arc_s_271
arc_d_270:
  call void @bs_dec_rc(ptr %r1051)
  br label %arc_s_271
arc_s_271:
  %r1053 = ptrtoint ptr %r1044 to i64
  store i64 %r1053, ptr %r896
  br label %if_x_241
if_e_240:
  br label %if_x_241
if_x_241:
  %r1054 = load i64, ptr %r896
  %r1055 = inttoptr i64 %r1054 to ptr
  %r1056 = ptrtoint ptr %r1055 to i64
  store i64 %r1056, ptr %r6
  br label %m_end_1
m_next_238:
  %r1057 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1058 = load i64, ptr %r1057
  %r1059 = icmp eq i64 %r1058, 24
  br i1 %r1059, label %m_arm_272, label %m_next_273
m_arm_272:
  %r1060 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1061 = load i64, ptr %r1060
  %r1063 = inttoptr i64 %r1061 to ptr
  store ptr %r1063, ptr %r1062
  %r1064 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1065 = load i64, ptr %r1064
  %r1067 = inttoptr i64 %r1065 to ptr
  store ptr %r1067, ptr %r1066
  store i64 0, ptr %r1068
  br i1 true, label %if_t_274, label %if_e_275
if_t_274:
  %r1069 = load ptr, ptr %r4
  %r1070 = load ptr, ptr %r1062
  %r1071 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1069, ptr %r1070)
  store ptr %r1071, ptr %r1072
  %r1073 = load ptr, ptr %r1072
  %r1074 = getelementptr inbounds i8, ptr %r1073, i64 16
  %r1075 = load ptr, ptr %r1074
  %r1076 = load ptr, ptr %r1066
  %r1077 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1075, ptr %r1076)
  store ptr %r1077, ptr %r1078
  %r1079 = load ptr, ptr %r1072
  %r1080 = getelementptr inbounds i8, ptr %r1079, i64 24
  %r1081 = load ptr, ptr %r1080
  %r1082 = call ptr @bs_fn_core_check_bs_opt_res_inner(ptr %r1081)
  store ptr %r1082, ptr %r1083
  %r1084 = load ptr, ptr %r1083
  %r1085 = call i8 @bs_str_eq(ptr %r1084, ptr @.str_5)
  %r1086 = icmp ne i8 %r1085, 0
  %r1087 = xor i1 %r1086, true
  store i64 0, ptr %r1088
  br i1 %r1087, label %if_t_277, label %if_e_278
if_t_277:
  %r1089 = load ptr, ptr %r1083
  call void @bs_inc_rc(ptr %r1089)
  %r1090 = ptrtoint ptr %r1089 to i64
  store i64 %r1090, ptr %r1088
  br label %if_x_279
if_e_278:
  %r1091 = load ptr, ptr %r1078
  %r1092 = getelementptr inbounds i8, ptr %r1091, i64 24
  %r1093 = load ptr, ptr %r1092
  call void @bs_inc_rc(ptr %r1093)
  %r1094 = ptrtoint ptr %r1093 to i64
  store i64 %r1094, ptr %r1088
  br label %if_x_279
if_x_279:
  %r1095 = load i64, ptr %r1088
  %r1096 = inttoptr i64 %r1095 to ptr
  store ptr %r1096, ptr %r1097
  call void @bs_inc_rc(ptr %r1096)
  %r1098 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1099 = load ptr, ptr %r1078
  %r1100 = getelementptr inbounds i8, ptr %r1099, i64 16
  %r1101 = load ptr, ptr %r1100
  call void @bs_inc_rc(ptr %r1101)
  %r1102 = getelementptr inbounds i8, ptr %r1098, i64 16
  store ptr %r1101, ptr %r1102
  %r1103 = load ptr, ptr %r1097
  call void @bs_inc_rc(ptr %r1103)
  %r1104 = getelementptr inbounds i8, ptr %r1098, i64 24
  store ptr %r1103, ptr %r1104
  %r1105 = load ptr, ptr %r1097
  %r1106 = icmp ne ptr %r1105, %r1098
  br i1 %r1106, label %arc_d_280, label %arc_s_281
arc_d_280:
  call void @bs_dec_rc(ptr %r1105)
  br label %arc_s_281
arc_s_281:
  %r1107 = load ptr, ptr %r1083
  %r1108 = icmp ne ptr %r1107, %r1098
  br i1 %r1108, label %arc_d_282, label %arc_s_283
arc_d_282:
  call void @bs_dec_rc(ptr %r1107)
  br label %arc_s_283
arc_s_283:
  %r1109 = load ptr, ptr %r1078
  %r1110 = icmp ne ptr %r1109, %r1098
  br i1 %r1110, label %arc_d_284, label %arc_s_285
arc_d_284:
  call void @bs_dec_rc(ptr %r1109)
  br label %arc_s_285
arc_s_285:
  %r1111 = load ptr, ptr %r1072
  %r1112 = icmp ne ptr %r1111, %r1098
  br i1 %r1112, label %arc_d_286, label %arc_s_287
arc_d_286:
  call void @bs_dec_rc(ptr %r1111)
  br label %arc_s_287
arc_s_287:
  %r1113 = ptrtoint ptr %r1098 to i64
  store i64 %r1113, ptr %r1068
  br label %if_x_276
if_e_275:
  br label %if_x_276
if_x_276:
  %r1114 = load i64, ptr %r1068
  %r1115 = inttoptr i64 %r1114 to ptr
  %r1116 = ptrtoint ptr %r1115 to i64
  store i64 %r1116, ptr %r6
  br label %m_end_1
m_next_273:
  %r1117 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1118 = load i64, ptr %r1117
  %r1119 = icmp eq i64 %r1118, 25
  br i1 %r1119, label %m_arm_288, label %m_next_289
m_arm_288:
  %r1120 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1121 = load i64, ptr %r1120
  %r1123 = inttoptr i64 %r1121 to ptr
  store ptr %r1123, ptr %r1122
  store i64 0, ptr %r1124
  br i1 true, label %if_t_290, label %if_e_291
if_t_290:
  %r1125 = load ptr, ptr %r4
  %r1126 = load ptr, ptr %r1122
  %r1127 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1125, ptr %r1126)
  store ptr %r1127, ptr %r1128
  %r1129 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1130 = load ptr, ptr %r1128
  %r1131 = getelementptr inbounds i8, ptr %r1130, i64 16
  %r1132 = load ptr, ptr %r1131
  call void @bs_inc_rc(ptr %r1132)
  %r1133 = getelementptr inbounds i8, ptr %r1129, i64 16
  store ptr %r1132, ptr %r1133
  %r1134 = load ptr, ptr %r1128
  %r1135 = getelementptr inbounds i8, ptr %r1134, i64 24
  %r1136 = load ptr, ptr %r1135
  %r1137 = call ptr @bs_fn_core_check_bs_opt_res_inner(ptr %r1136)
  call void @bs_inc_rc(ptr %r1137)
  %r1138 = getelementptr inbounds i8, ptr %r1129, i64 24
  store ptr %r1137, ptr %r1138
  %r1139 = load ptr, ptr %r1128
  %r1140 = icmp ne ptr %r1139, %r1129
  br i1 %r1140, label %arc_d_293, label %arc_s_294
arc_d_293:
  call void @bs_dec_rc(ptr %r1139)
  br label %arc_s_294
arc_s_294:
  %r1141 = ptrtoint ptr %r1129 to i64
  store i64 %r1141, ptr %r1124
  br label %if_x_292
if_e_291:
  br label %if_x_292
if_x_292:
  %r1142 = load i64, ptr %r1124
  %r1143 = inttoptr i64 %r1142 to ptr
  %r1144 = ptrtoint ptr %r1143 to i64
  store i64 %r1144, ptr %r6
  br label %m_end_1
m_next_289:
  %r1145 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1146 = load i64, ptr %r1145
  %r1147 = icmp eq i64 %r1146, 26
  br i1 %r1147, label %m_arm_295, label %m_next_296
m_arm_295:
  %r1148 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1149 = load i64, ptr %r1148
  %r1151 = inttoptr i64 %r1149 to ptr
  store ptr %r1151, ptr %r1150
  %r1152 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1153 = load i64, ptr %r1152
  %r1155 = inttoptr i64 %r1153 to ptr
  store ptr %r1155, ptr %r1154
  store i64 0, ptr %r1156
  br i1 true, label %if_t_297, label %if_e_298
if_t_297:
  %r1157 = load ptr, ptr %r4
  %r1158 = load ptr, ptr %r1150
  %r1159 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1157, ptr %r1158)
  store ptr %r1159, ptr %r1160
  %r1161 = load ptr, ptr %r1160
  %r1162 = getelementptr inbounds i8, ptr %r1161, i64 16
  %r1163 = load ptr, ptr %r1162
  call void @bs_inc_rc(ptr %r1163)
  store ptr %r1163, ptr %r4
  %r1164 = load ptr, ptr %r1154
  store i64 0, ptr %r1165
  %r1166 = getelementptr inbounds i8, ptr %r1164, i64 16
  %r1167 = load i64, ptr %r1166
  %r1168 = icmp eq i64 %r1167, 15
  br i1 %r1168, label %m_arm_301, label %m_next_302
m_arm_301:
  %r1169 = getelementptr inbounds i8, ptr %r1164, i64 24
  %r1170 = load i64, ptr %r1169
  %r1172 = inttoptr i64 %r1170 to ptr
  store ptr %r1172, ptr %r1171
  store i64 0, ptr %r1173
  br i1 true, label %if_t_303, label %if_e_304
if_t_303:
  %r1174 = load ptr, ptr %r4
  %r1175 = getelementptr inbounds i8, ptr %r1174, i64 80
  %r1176 = load ptr, ptr %r1175
  %r1177 = load ptr, ptr %r1171
  %r1178 = call i8 @bs_map_has(ptr %r1176, ptr %r1177)
  %r1179 = icmp ne i8 %r1178, 0
  store i64 0, ptr %r1180
  br i1 %r1179, label %if_t_306, label %if_e_307
if_t_306:
  %r1181 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1182 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1182)
  %r1183 = getelementptr inbounds i8, ptr %r1181, i64 16
  store ptr %r1182, ptr %r1183
  %r1184 = load ptr, ptr %r4
  %r1185 = getelementptr inbounds i8, ptr %r1184, i64 80
  %r1186 = load ptr, ptr %r1185
  %r1187 = load ptr, ptr %r1171
  %r1188 = call ptr @bs_map_get(ptr %r1186, ptr %r1187)
  %r1189 = getelementptr inbounds i8, ptr %r1188, i64 16
  %r1190 = load i64, ptr %r1189
  %r1191 = icmp eq i64 %r1190, 0
  br i1 %r1191, label %coal_fb_309, label %coal_ok_310
coal_fb_309:
  store ptr @.str_5, ptr %r1192
  br label %coal_end_311
coal_ok_310:
  %r1193 = getelementptr inbounds i8, ptr %r1188, i64 24
  %r1194 = load i64, ptr %r1193
  %r1195 = inttoptr i64 %r1194 to ptr
  store ptr %r1195, ptr %r1192
  br label %coal_end_311
coal_end_311:
  %r1196 = load ptr, ptr %r1192
  call void @bs_inc_rc(ptr %r1196)
  %r1197 = getelementptr inbounds i8, ptr %r1181, i64 24
  store ptr %r1196, ptr %r1197
  %r1198 = load ptr, ptr %r1160
  %r1199 = icmp ne ptr %r1198, %r1181
  br i1 %r1199, label %arc_d_312, label %arc_s_313
arc_d_312:
  call void @bs_dec_rc(ptr %r1198)
  br label %arc_s_313
arc_s_313:
  %r1200 = load ptr, ptr %r4
  %r1201 = icmp ne ptr %r1200, %r1181
  br i1 %r1201, label %arc_d_314, label %arc_s_315
arc_d_314:
  call void @bs_dec_rc(ptr %r1200)
  br label %arc_s_315
arc_s_315:
  ret ptr %r1181
if_e_307:
  br label %if_x_308
if_x_308:
  %r1202 = load i64, ptr %r1180
  %r1203 = inttoptr i64 %r1202 to ptr
  %r1204 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1205 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1205)
  %r1206 = getelementptr inbounds i8, ptr %r1204, i64 16
  store ptr %r1205, ptr %r1206
  call void @bs_inc_rc(ptr @.str_5)
  %r1207 = getelementptr inbounds i8, ptr %r1204, i64 24
  store ptr @.str_5, ptr %r1207
  %r1208 = ptrtoint ptr %r1204 to i64
  store i64 %r1208, ptr %r1173
  br label %if_x_305
if_e_304:
  br label %if_x_305
if_x_305:
  %r1209 = load i64, ptr %r1173
  %r1210 = inttoptr i64 %r1209 to ptr
  %r1211 = ptrtoint ptr %r1210 to i64
  store i64 %r1211, ptr %r1165
  br label %m_end_300
m_next_302:
  %r1212 = getelementptr inbounds i8, ptr %r1164, i64 16
  %r1213 = load i64, ptr %r1212
  %r1214 = icmp eq i64 %r1213, 18
  br i1 %r1214, label %m_arm_316, label %m_next_317
m_arm_316:
  %r1215 = getelementptr inbounds i8, ptr %r1164, i64 24
  %r1216 = load i64, ptr %r1215
  %r1218 = inttoptr i64 %r1216 to ptr
  store ptr %r1218, ptr %r1217
  %r1219 = getelementptr inbounds i8, ptr %r1164, i64 32
  %r1220 = load i64, ptr %r1219
  %r1222 = inttoptr i64 %r1220 to ptr
  store ptr %r1222, ptr %r1221
  store i64 0, ptr %r1223
  br i1 true, label %if_t_318, label %if_e_319
if_t_318:
  %r1224 = call ptr @bs_list_alloc(i64 1)
  %r1225 = getelementptr inbounds i8, ptr %r1224, i64 24
  %r1226 = load ptr, ptr %r1225
  %r1227 = load ptr, ptr %r1150
  call void @bs_inc_rc(ptr %r1227)
  %r1228 = ptrtoint ptr %r1227 to i64
  %r1229 = getelementptr inbounds i64, ptr %r1226, i64 0
  store i64 %r1228, ptr %r1229
  store ptr %r1224, ptr %r1230
  %r1231 = load ptr, ptr %r1221
  %r1232 = getelementptr inbounds i8, ptr %r1231, i64 12
  %r1233 = load i32, ptr %r1232
  %r1234 = zext i32 %r1233 to i64
  %r1235 = getelementptr inbounds i8, ptr %r1231, i64 24
  %r1236 = load ptr, ptr %r1235
  store i64 0, ptr %r1237
  br label %f_c_321
f_c_321:
  %r1239 = load i64, ptr %r1237
  %r1240 = icmp slt i64 %r1239, %r1234
  br i1 %r1240, label %f_b_322, label %f_e_324
f_b_322:
  %r1241 = getelementptr inbounds i64, ptr %r1236, i64 %r1239
  %r1242 = load i64, ptr %r1241
  %r1243 = inttoptr i64 %r1242 to ptr
  store ptr %r1243, ptr %r1238
  %r1244 = load ptr, ptr %r1230
  %r1245 = load ptr, ptr %r1238
  call void @bs_inc_rc(ptr %r1245)
  %r1246 = ptrtoint ptr %r1245 to i64
  %r1247 = call ptr @bs_list_push(ptr %r1244, i64 %r1246)
  store ptr %r1247, ptr %r1230
  br label %f_s_323
f_s_323:
  %r1248 = add i64 %r1239, 1
  store i64 %r1248, ptr %r1237
  br label %f_c_321
f_e_324:
  %r1249 = load ptr, ptr %r4
  %r1250 = load ptr, ptr %r1217
  %r1251 = load ptr, ptr %r1230
  %r1252 = call ptr @bs_fn_core_check_bs_check_call(ptr %r1249, ptr %r1250, ptr %r1251)
  %r1253 = load ptr, ptr %r1230
  %r1254 = icmp ne ptr %r1253, %r1252
  br i1 %r1254, label %arc_d_325, label %arc_s_326
arc_d_325:
  call void @bs_dec_rc(ptr %r1253)
  br label %arc_s_326
arc_s_326:
  %r1255 = ptrtoint ptr %r1252 to i64
  store i64 %r1255, ptr %r1223
  br label %if_x_320
if_e_319:
  br label %if_x_320
if_x_320:
  %r1256 = load i64, ptr %r1223
  %r1257 = inttoptr i64 %r1256 to ptr
  %r1258 = ptrtoint ptr %r1257 to i64
  store i64 %r1258, ptr %r1165
  br label %m_end_300
m_next_317:
  %r1259 = load ptr, ptr %r4
  %r1260 = load ptr, ptr %r1154
  %r1261 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1259, ptr %r1260)
  %r1262 = ptrtoint ptr %r1261 to i64
  store i64 %r1262, ptr %r1165
  br label %m_end_300
m_end_300:
  %r1263 = load i64, ptr %r1165
  %r1264 = inttoptr i64 %r1263 to ptr
  call void @bs_inc_rc(ptr %r1264)
  %r1265 = load ptr, ptr %r1160
  %r1266 = icmp ne ptr %r1265, %r1264
  br i1 %r1266, label %arc_d_327, label %arc_s_328
arc_d_327:
  call void @bs_dec_rc(ptr %r1265)
  br label %arc_s_328
arc_s_328:
  %r1267 = ptrtoint ptr %r1264 to i64
  store i64 %r1267, ptr %r1156
  br label %if_x_299
if_e_298:
  br label %if_x_299
if_x_299:
  %r1268 = load i64, ptr %r1156
  %r1269 = inttoptr i64 %r1268 to ptr
  %r1270 = ptrtoint ptr %r1269 to i64
  store i64 %r1270, ptr %r6
  br label %m_end_1
m_next_296:
  %r1271 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1272 = load i64, ptr %r1271
  %r1273 = icmp eq i64 %r1272, 27
  br i1 %r1273, label %m_arm_329, label %m_next_330
m_arm_329:
  %r1274 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1275 = load i64, ptr %r1274
  %r1277 = inttoptr i64 %r1275 to ptr
  store ptr %r1277, ptr %r1276
  %r1278 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1279 = load i64, ptr %r1278
  %r1281 = inttoptr i64 %r1279 to ptr
  store ptr %r1281, ptr %r1280
  store i64 0, ptr %r1282
  br i1 true, label %if_t_331, label %if_e_332
if_t_331:
  %r1283 = load ptr, ptr %r4
  %r1284 = getelementptr inbounds i8, ptr %r1283, i64 56
  %r1285 = load ptr, ptr %r1284
  store ptr %r1285, ptr %r1286
  call void @bs_inc_rc(ptr %r1285)
  %r1287 = load ptr, ptr %r4
  %r1288 = getelementptr inbounds i8, ptr %r1287, i64 56
  %r1289 = load ptr, ptr %r1288
  store ptr %r1289, ptr %r1290
  call void @bs_inc_rc(ptr %r1289)
  %r1291 = load ptr, ptr %r1276
  %r1292 = getelementptr inbounds i8, ptr %r1291, i64 12
  %r1293 = load i32, ptr %r1292
  %r1294 = zext i32 %r1293 to i64
  %r1295 = getelementptr inbounds i8, ptr %r1291, i64 24
  %r1296 = load ptr, ptr %r1295
  store i64 0, ptr %r1297
  br label %f_c_334
f_c_334:
  %r1299 = load i64, ptr %r1297
  %r1300 = icmp slt i64 %r1299, %r1294
  br i1 %r1300, label %f_b_335, label %f_e_337
f_b_335:
  %r1301 = getelementptr inbounds i64, ptr %r1296, i64 %r1299
  %r1302 = load i64, ptr %r1301
  %r1303 = inttoptr i64 %r1302 to ptr
  store ptr %r1303, ptr %r1298
  %r1304 = load ptr, ptr %r1290
  %r1305 = load ptr, ptr %r1298
  call void @bs_inc_rc(ptr @.str_5)
  %r1306 = ptrtoint ptr @.str_5 to i64
  %r1307 = call ptr @bs_map_set_mut(ptr %r1304, ptr %r1305, i64 %r1306)
  store ptr %r1307, ptr %r1290
  br label %f_s_336
f_s_336:
  %r1308 = add i64 %r1299, 1
  store i64 %r1308, ptr %r1297
  br label %f_c_334
f_e_337:
  %r1309 = load ptr, ptr %r4
  %r1310 = call ptr @bs_record_reuse(ptr %r1309, i64 14)
  %r1311 = load ptr, ptr %r1290
  call void @bs_inc_rc(ptr %r1311)
  %r1312 = getelementptr inbounds i8, ptr %r1310, i64 56
  store ptr %r1311, ptr %r1312
  %r1313 = load ptr, ptr %r1280
  %r1314 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1310, ptr %r1313)
  store ptr %r1314, ptr %r1315
  %r1316 = load ptr, ptr %r1276
  %r1317 = getelementptr inbounds i8, ptr %r1316, i64 12
  %r1318 = load i32, ptr %r1317
  %r1319 = zext i32 %r1318 to i64
  %r1320 = icmp eq i64 %r1319, 0
  store i64 0, ptr %r1321
  br i1 %r1320, label %if_t_338, label %if_e_339
if_t_338:
  %r1322 = load ptr, ptr %r1315
  %r1323 = getelementptr inbounds i8, ptr %r1322, i64 24
  %r1324 = load ptr, ptr %r1323
  %r1325 = call ptr @bs_str_concat(ptr @.str_54, ptr %r1324)
  %r1326 = ptrtoint ptr %r1325 to i64
  store i64 %r1326, ptr %r1321
  br label %if_x_340
if_e_339:
  %r1327 = load ptr, ptr %r1276
  %r1328 = getelementptr inbounds i8, ptr %r1327, i64 12
  %r1329 = load i32, ptr %r1328
  %r1330 = zext i32 %r1329 to i64
  %r1331 = call ptr @bs_int_to_str(i64 %r1330)
  %r1332 = call ptr @bs_str_concat(ptr @.str_15, ptr %r1331)
  %r1333 = call ptr @bs_str_concat(ptr %r1332, ptr @.str_55)
  %r1334 = load ptr, ptr %r1315
  %r1335 = getelementptr inbounds i8, ptr %r1334, i64 24
  %r1336 = load ptr, ptr %r1335
  %r1337 = call ptr @bs_str_concat(ptr %r1333, ptr %r1336)
  %r1338 = ptrtoint ptr %r1337 to i64
  store i64 %r1338, ptr %r1321
  br label %if_x_340
if_x_340:
  %r1339 = load i64, ptr %r1321
  %r1340 = inttoptr i64 %r1339 to ptr
  store ptr %r1340, ptr %r1341
  call void @bs_inc_rc(ptr %r1340)
  %r1342 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1343 = load ptr, ptr %r1315
  %r1344 = getelementptr inbounds i8, ptr %r1343, i64 16
  %r1345 = load ptr, ptr %r1344
  %r1346 = call ptr @bs_record_reuse(ptr %r1345, i64 14)
  %r1347 = load ptr, ptr %r1286
  call void @bs_inc_rc(ptr %r1347)
  %r1348 = getelementptr inbounds i8, ptr %r1346, i64 56
  store ptr %r1347, ptr %r1348
  call void @bs_inc_rc(ptr %r1346)
  %r1349 = getelementptr inbounds i8, ptr %r1342, i64 16
  store ptr %r1346, ptr %r1349
  %r1350 = load ptr, ptr %r1341
  call void @bs_inc_rc(ptr %r1350)
  %r1351 = getelementptr inbounds i8, ptr %r1342, i64 24
  store ptr %r1350, ptr %r1351
  %r1352 = load ptr, ptr %r1341
  %r1353 = icmp ne ptr %r1352, %r1342
  br i1 %r1353, label %arc_d_341, label %arc_s_342
arc_d_341:
  call void @bs_dec_rc(ptr %r1352)
  br label %arc_s_342
arc_s_342:
  %r1354 = load ptr, ptr %r1315
  %r1355 = icmp ne ptr %r1354, %r1342
  br i1 %r1355, label %arc_d_343, label %arc_s_344
arc_d_343:
  call void @bs_dec_rc(ptr %r1354)
  br label %arc_s_344
arc_s_344:
  %r1356 = load ptr, ptr %r1290
  %r1357 = icmp ne ptr %r1356, %r1342
  br i1 %r1357, label %arc_d_345, label %arc_s_346
arc_d_345:
  call void @bs_dec_rc(ptr %r1356)
  br label %arc_s_346
arc_s_346:
  %r1358 = load ptr, ptr %r1286
  %r1359 = icmp ne ptr %r1358, %r1342
  br i1 %r1359, label %arc_d_347, label %arc_s_348
arc_d_347:
  call void @bs_dec_rc(ptr %r1358)
  br label %arc_s_348
arc_s_348:
  %r1360 = ptrtoint ptr %r1342 to i64
  store i64 %r1360, ptr %r1282
  br label %if_x_333
if_e_332:
  br label %if_x_333
if_x_333:
  %r1361 = load i64, ptr %r1282
  %r1362 = inttoptr i64 %r1361 to ptr
  %r1363 = ptrtoint ptr %r1362 to i64
  store i64 %r1363, ptr %r6
  br label %m_end_1
m_next_330:
  %r1364 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1365 = load i64, ptr %r1364
  %r1366 = icmp eq i64 %r1365, 18
  br i1 %r1366, label %m_arm_349, label %m_next_350
m_arm_349:
  %r1367 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1368 = load i64, ptr %r1367
  %r1370 = inttoptr i64 %r1368 to ptr
  store ptr %r1370, ptr %r1369
  %r1371 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1372 = load i64, ptr %r1371
  %r1374 = inttoptr i64 %r1372 to ptr
  store ptr %r1374, ptr %r1373
  %r1375 = load ptr, ptr %r4
  %r1376 = load ptr, ptr %r1369
  %r1377 = load ptr, ptr %r1373
  %r1378 = call ptr @bs_fn_core_check_bs_check_call(ptr %r1375, ptr %r1376, ptr %r1377)
  %r1379 = ptrtoint ptr %r1378 to i64
  store i64 %r1379, ptr %r6
  br label %m_end_1
m_next_350:
  %r1380 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1381 = load i64, ptr %r1380
  %r1382 = icmp eq i64 %r1381, 28
  br i1 %r1382, label %m_arm_351, label %m_next_352
m_arm_351:
  %r1383 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1384 = load i64, ptr %r1383
  %r1386 = inttoptr i64 %r1384 to ptr
  store ptr %r1386, ptr %r1385
  %r1387 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1388 = load i64, ptr %r1387
  %r1390 = inttoptr i64 %r1388 to ptr
  store ptr %r1390, ptr %r1389
  %r1391 = getelementptr inbounds i8, ptr %r5, i64 40
  %r1392 = load i64, ptr %r1391
  %r1394 = inttoptr i64 %r1392 to ptr
  store ptr %r1394, ptr %r1393
  store i64 0, ptr %r1395
  br i1 true, label %if_t_353, label %if_e_354
if_t_353:
  %r1396 = load ptr, ptr %r4
  %r1397 = load ptr, ptr %r1385
  %r1398 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1396, ptr %r1397)
  store ptr %r1398, ptr %r1399
  %r1400 = load ptr, ptr %r1399
  %r1401 = getelementptr inbounds i8, ptr %r1400, i64 16
  %r1402 = load ptr, ptr %r1401
  %r1403 = load ptr, ptr %r1389
  %r1404 = call ptr @bs_fn_core_check_bs_check_block(ptr %r1402, ptr %r1403)
  store ptr %r1404, ptr %r1405
  %r1406 = load ptr, ptr %r1405
  %r1407 = getelementptr inbounds i8, ptr %r1406, i64 16
  %r1408 = load ptr, ptr %r1407
  %r1409 = load ptr, ptr %r1393
  %r1410 = call ptr @bs_fn_core_check_bs_check_block(ptr %r1408, ptr %r1409)
  store ptr %r1410, ptr %r1411
  %r1413 = load ptr, ptr %r1405
  %r1414 = getelementptr inbounds i8, ptr %r1413, i64 24
  %r1415 = load ptr, ptr %r1414
  %r1416 = call i8 @bs_str_eq(ptr %r1415, ptr @.str_3)
  %r1417 = icmp ne i8 %r1416, 0
  %r1418 = xor i1 %r1417, true
  store i1 %r1418, ptr %r1412
  br i1 %r1418, label %sc_rhs_356, label %sc_end_357
sc_rhs_356:
  %r1419 = load ptr, ptr %r1405
  %r1420 = getelementptr inbounds i8, ptr %r1419, i64 24
  %r1421 = load ptr, ptr %r1420
  %r1422 = call i8 @bs_str_eq(ptr %r1421, ptr @.str_6)
  %r1423 = icmp ne i8 %r1422, 0
  %r1424 = xor i1 %r1423, true
  store i1 %r1424, ptr %r1412
  br label %sc_end_357
sc_end_357:
  %r1425 = load i1, ptr %r1412
  store i64 0, ptr %r1426
  br i1 %r1425, label %if_t_358, label %if_e_359
if_t_358:
  %r1427 = load ptr, ptr %r1405
  %r1428 = getelementptr inbounds i8, ptr %r1427, i64 24
  %r1429 = load ptr, ptr %r1428
  call void @bs_inc_rc(ptr %r1429)
  %r1430 = ptrtoint ptr %r1429 to i64
  store i64 %r1430, ptr %r1426
  br label %if_x_360
if_e_359:
  %r1431 = load ptr, ptr %r1411
  %r1432 = getelementptr inbounds i8, ptr %r1431, i64 24
  %r1433 = load ptr, ptr %r1432
  call void @bs_inc_rc(ptr %r1433)
  %r1434 = ptrtoint ptr %r1433 to i64
  store i64 %r1434, ptr %r1426
  br label %if_x_360
if_x_360:
  %r1435 = load i64, ptr %r1426
  %r1436 = inttoptr i64 %r1435 to ptr
  store ptr %r1436, ptr %r1437
  call void @bs_inc_rc(ptr %r1436)
  %r1438 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1439 = load ptr, ptr %r1411
  %r1440 = getelementptr inbounds i8, ptr %r1439, i64 16
  %r1441 = load ptr, ptr %r1440
  call void @bs_inc_rc(ptr %r1441)
  %r1442 = getelementptr inbounds i8, ptr %r1438, i64 16
  store ptr %r1441, ptr %r1442
  %r1443 = load ptr, ptr %r1437
  call void @bs_inc_rc(ptr %r1443)
  %r1444 = getelementptr inbounds i8, ptr %r1438, i64 24
  store ptr %r1443, ptr %r1444
  %r1445 = load ptr, ptr %r1437
  %r1446 = icmp ne ptr %r1445, %r1438
  br i1 %r1446, label %arc_d_361, label %arc_s_362
arc_d_361:
  call void @bs_dec_rc(ptr %r1445)
  br label %arc_s_362
arc_s_362:
  %r1447 = load ptr, ptr %r1411
  %r1448 = icmp ne ptr %r1447, %r1438
  br i1 %r1448, label %arc_d_363, label %arc_s_364
arc_d_363:
  call void @bs_dec_rc(ptr %r1447)
  br label %arc_s_364
arc_s_364:
  %r1449 = load ptr, ptr %r1405
  %r1450 = icmp ne ptr %r1449, %r1438
  br i1 %r1450, label %arc_d_365, label %arc_s_366
arc_d_365:
  call void @bs_dec_rc(ptr %r1449)
  br label %arc_s_366
arc_s_366:
  %r1451 = load ptr, ptr %r1399
  %r1452 = icmp ne ptr %r1451, %r1438
  br i1 %r1452, label %arc_d_367, label %arc_s_368
arc_d_367:
  call void @bs_dec_rc(ptr %r1451)
  br label %arc_s_368
arc_s_368:
  %r1453 = ptrtoint ptr %r1438 to i64
  store i64 %r1453, ptr %r1395
  br label %if_x_355
if_e_354:
  br label %if_x_355
if_x_355:
  %r1454 = load i64, ptr %r1395
  %r1455 = inttoptr i64 %r1454 to ptr
  %r1456 = ptrtoint ptr %r1455 to i64
  store i64 %r1456, ptr %r6
  br label %m_end_1
m_next_352:
  %r1457 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1458 = load i64, ptr %r1457
  %r1459 = icmp eq i64 %r1458, 29
  br i1 %r1459, label %m_arm_369, label %m_next_370
m_arm_369:
  %r1460 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1461 = load i64, ptr %r1460
  %r1463 = inttoptr i64 %r1461 to ptr
  store ptr %r1463, ptr %r1462
  %r1464 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1465 = load i64, ptr %r1464
  %r1467 = inttoptr i64 %r1465 to ptr
  store ptr %r1467, ptr %r1466
  %r1468 = getelementptr inbounds i8, ptr %r5, i64 40
  %r1469 = load i64, ptr %r1468
  %r1471 = inttoptr i64 %r1469 to ptr
  store ptr %r1471, ptr %r1470
  store i64 0, ptr %r1472
  br i1 true, label %if_t_371, label %if_e_372
if_t_371:
  %r1473 = load ptr, ptr %r4
  %r1474 = load ptr, ptr %r1462
  %r1475 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1473, ptr %r1474)
  store ptr %r1475, ptr %r1476
  %r1477 = load ptr, ptr %r1476
  %r1478 = getelementptr inbounds i8, ptr %r1477, i64 16
  %r1479 = load ptr, ptr %r1478
  call void @bs_inc_rc(ptr %r1479)
  store ptr %r1479, ptr %r4
  %r1480 = load ptr, ptr %r4
  %r1481 = getelementptr inbounds i8, ptr %r1480, i64 104
  %r1482 = load ptr, ptr %r1481
  %r1483 = load ptr, ptr %r1476
  %r1484 = getelementptr inbounds i8, ptr %r1483, i64 24
  %r1485 = load ptr, ptr %r1484
  %r1486 = call i8 @bs_map_has(ptr %r1482, ptr %r1485)
  %r1487 = icmp ne i8 %r1486, 0
  store i64 0, ptr %r1488
  br i1 %r1487, label %if_t_374, label %if_e_375
if_t_374:
  %r1489 = load ptr, ptr %r4
  %r1490 = getelementptr inbounds i8, ptr %r1489, i64 104
  %r1491 = load ptr, ptr %r1490
  %r1492 = load ptr, ptr %r1476
  %r1493 = getelementptr inbounds i8, ptr %r1492, i64 24
  %r1494 = load ptr, ptr %r1493
  %r1495 = call ptr @bs_map_get(ptr %r1491, ptr %r1494)
  %r1496 = getelementptr inbounds i8, ptr %r1495, i64 16
  %r1497 = load i64, ptr %r1496
  %r1498 = icmp eq i64 %r1497, 0
  br i1 %r1498, label %coal_fb_377, label %coal_ok_378
coal_fb_377:
  %r1500 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1500, ptr %r1499
  br label %coal_end_379
coal_ok_378:
  %r1501 = getelementptr inbounds i8, ptr %r1495, i64 24
  %r1502 = load i64, ptr %r1501
  %r1503 = inttoptr i64 %r1502 to ptr
  store ptr %r1503, ptr %r1499
  br label %coal_end_379
coal_end_379:
  %r1504 = load ptr, ptr %r1499
  store ptr %r1504, ptr %r1505
  call void @bs_inc_rc(ptr %r1504)
  store i1 false, ptr %r1506
  %r1507 = load ptr, ptr %r1466
  %r1508 = getelementptr inbounds i8, ptr %r1507, i64 12
  %r1509 = load i32, ptr %r1508
  %r1510 = zext i32 %r1509 to i64
  %r1511 = getelementptr inbounds i8, ptr %r1507, i64 24
  %r1512 = load ptr, ptr %r1511
  store i64 0, ptr %r1513
  br label %f_c_380
f_c_380:
  %r1515 = load i64, ptr %r1513
  %r1516 = icmp slt i64 %r1515, %r1510
  br i1 %r1516, label %f_b_381, label %f_e_383
f_b_381:
  %r1517 = getelementptr inbounds i64, ptr %r1512, i64 %r1515
  %r1518 = load i64, ptr %r1517
  %r1519 = inttoptr i64 %r1518 to ptr
  store ptr %r1519, ptr %r1514
  %r1520 = load ptr, ptr %r1514
  %r1521 = call ptr @bs_str_trim(ptr %r1520)
  store ptr %r1521, ptr %r1522
  %r1523 = load ptr, ptr %r1522
  %r1524 = call i8 @bs_str_eq(ptr %r1523, ptr @.str_56)
  %r1525 = icmp ne i8 %r1524, 0
  store i64 0, ptr %r1526
  br i1 %r1525, label %if_t_384, label %if_e_385
if_t_384:
  store i1 true, ptr %r1506
  br label %f_e_383
if_e_385:
  br label %if_x_386
if_x_386:
  %r1527 = load i64, ptr %r1526
  %r1528 = load ptr, ptr %r1522
  call void @bs_dec_rc(ptr %r1528)
  br label %f_s_382
f_s_382:
  %r1529 = add i64 %r1515, 1
  store i64 %r1529, ptr %r1513
  br label %f_c_380
f_e_383:
  %r1530 = load i1, ptr %r1506
  %r1532 = xor i1 %r1530, true
  store i64 0, ptr %r1533
  br i1 %r1532, label %if_t_387, label %if_e_388
if_t_387:
  %r1534 = load ptr, ptr %r1505
  %r1535 = getelementptr inbounds i8, ptr %r1534, i64 12
  %r1536 = load i32, ptr %r1535
  %r1537 = zext i32 %r1536 to i64
  %r1538 = getelementptr inbounds i8, ptr %r1534, i64 24
  %r1539 = load ptr, ptr %r1538
  store i64 0, ptr %r1540
  br label %f_c_390
f_c_390:
  %r1542 = load i64, ptr %r1540
  %r1543 = icmp slt i64 %r1542, %r1537
  br i1 %r1543, label %f_b_391, label %f_e_393
f_b_391:
  %r1544 = getelementptr inbounds i64, ptr %r1539, i64 %r1542
  %r1545 = load i64, ptr %r1544
  %r1546 = inttoptr i64 %r1545 to ptr
  store ptr %r1546, ptr %r1541
  store i1 false, ptr %r1547
  %r1548 = load ptr, ptr %r1466
  %r1549 = getelementptr inbounds i8, ptr %r1548, i64 12
  %r1550 = load i32, ptr %r1549
  %r1551 = zext i32 %r1550 to i64
  %r1552 = getelementptr inbounds i8, ptr %r1548, i64 24
  %r1553 = load ptr, ptr %r1552
  store i64 0, ptr %r1554
  br label %f_c_394
f_c_394:
  %r1556 = load i64, ptr %r1554
  %r1557 = icmp slt i64 %r1556, %r1551
  br i1 %r1557, label %f_b_395, label %f_e_397
f_b_395:
  %r1558 = getelementptr inbounds i64, ptr %r1553, i64 %r1556
  %r1559 = load i64, ptr %r1558
  %r1560 = inttoptr i64 %r1559 to ptr
  store ptr %r1560, ptr %r1555
  %r1561 = load ptr, ptr %r1555
  %r1562 = call ptr @bs_str_trim(ptr %r1561)
  store ptr %r1562, ptr %r1563
  %r1567 = load ptr, ptr %r1563
  %r1568 = load ptr, ptr %r1541
  %r1569 = call i8 @bs_str_eq(ptr %r1567, ptr %r1568)
  %r1570 = icmp ne i8 %r1569, 0
  store i1 %r1570, ptr %r1566
  br i1 %r1570, label %sc_end_399, label %sc_rhs_398
sc_rhs_398:
  %r1571 = load ptr, ptr %r1563
  %r1572 = load ptr, ptr %r1476
  %r1573 = getelementptr inbounds i8, ptr %r1572, i64 24
  %r1574 = load ptr, ptr %r1573
  %r1575 = call ptr @bs_str_concat(ptr %r1574, ptr @.str_47)
  %r1576 = load ptr, ptr %r1541
  %r1577 = call ptr @bs_str_concat(ptr %r1575, ptr %r1576)
  %r1578 = call i8 @bs_str_eq(ptr %r1571, ptr %r1577)
  %r1579 = icmp ne i8 %r1578, 0
  store i1 %r1579, ptr %r1566
  br label %sc_end_399
sc_end_399:
  %r1580 = load i1, ptr %r1566
  store i1 %r1580, ptr %r1565
  br i1 %r1580, label %sc_end_401, label %sc_rhs_400
sc_rhs_400:
  %r1581 = load ptr, ptr %r1563
  %r1582 = load ptr, ptr %r1541
  %r1583 = call ptr @bs_str_concat(ptr %r1582, ptr @.str_57)
  %r1584 = call i8 @bs_str_starts_with(ptr %r1581, ptr %r1583)
  %r1585 = icmp ne i8 %r1584, 0
  store i1 %r1585, ptr %r1565
  br label %sc_end_401
sc_end_401:
  %r1586 = load i1, ptr %r1565
  store i1 %r1586, ptr %r1564
  br i1 %r1586, label %sc_end_403, label %sc_rhs_402
sc_rhs_402:
  %r1587 = load ptr, ptr %r1563
  %r1588 = load ptr, ptr %r1476
  %r1589 = getelementptr inbounds i8, ptr %r1588, i64 24
  %r1590 = load ptr, ptr %r1589
  %r1591 = call ptr @bs_str_concat(ptr %r1590, ptr @.str_47)
  %r1592 = load ptr, ptr %r1541
  %r1593 = call ptr @bs_str_concat(ptr %r1591, ptr %r1592)
  %r1594 = call ptr @bs_str_concat(ptr %r1593, ptr @.str_57)
  %r1595 = call i8 @bs_str_starts_with(ptr %r1587, ptr %r1594)
  %r1596 = icmp ne i8 %r1595, 0
  store i1 %r1596, ptr %r1564
  br label %sc_end_403
sc_end_403:
  %r1597 = load i1, ptr %r1564
  store i64 0, ptr %r1598
  br i1 %r1597, label %if_t_404, label %if_e_405
if_t_404:
  store i1 true, ptr %r1547
  br label %f_e_397
if_e_405:
  br label %if_x_406
if_x_406:
  %r1599 = load i64, ptr %r1598
  %r1600 = load ptr, ptr %r1563
  call void @bs_dec_rc(ptr %r1600)
  br label %f_s_396
f_s_396:
  %r1601 = add i64 %r1556, 1
  store i64 %r1601, ptr %r1554
  br label %f_c_394
f_e_397:
  %r1602 = load i1, ptr %r1547
  %r1604 = xor i1 %r1602, true
  store i64 0, ptr %r1605
  br i1 %r1604, label %if_t_407, label %if_e_408
if_t_407:
  %r1606 = load ptr, ptr %r4
  %r1607 = load ptr, ptr %r4
  %r1608 = getelementptr inbounds i8, ptr %r1607, i64 16
  %r1609 = load ptr, ptr %r1608
  %r1610 = call ptr @bs_str_concat(ptr @.str_58, ptr %r1609)
  %r1611 = call ptr @bs_str_concat(ptr %r1610, ptr @.str_49)
  %r1612 = load ptr, ptr %r4
  %r1613 = getelementptr inbounds i8, ptr %r1612, i64 24
  %r1614 = load ptr, ptr %r1613
  %r1615 = call ptr @bs_str_concat(ptr %r1611, ptr %r1614)
  %r1616 = call ptr @bs_str_concat(ptr %r1615, ptr @.str_59)
  %r1617 = load ptr, ptr %r1476
  %r1618 = getelementptr inbounds i8, ptr %r1617, i64 24
  %r1619 = load ptr, ptr %r1618
  %r1620 = call ptr @bs_str_concat(ptr %r1616, ptr %r1619)
  %r1621 = call ptr @bs_str_concat(ptr %r1620, ptr @.str_60)
  %r1622 = load ptr, ptr %r1476
  %r1623 = getelementptr inbounds i8, ptr %r1622, i64 24
  %r1624 = load ptr, ptr %r1623
  %r1625 = call ptr @bs_str_concat(ptr %r1621, ptr %r1624)
  %r1626 = call ptr @bs_str_concat(ptr %r1625, ptr @.str_47)
  %r1627 = load ptr, ptr %r1541
  %r1628 = call ptr @bs_str_concat(ptr %r1626, ptr %r1627)
  %r1629 = call ptr @bs_str_concat(ptr %r1628, ptr @.str_52)
  %r1630 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1606, ptr %r1629)
  store ptr %r1630, ptr %r4
  store i64 0, ptr %r1605
  br label %if_x_409
if_e_408:
  br label %if_x_409
if_x_409:
  %r1631 = load i64, ptr %r1605
  br label %f_s_392
f_s_392:
  %r1632 = add i64 %r1542, 1
  store i64 %r1632, ptr %r1540
  br label %f_c_390
f_e_393:
  store i64 0, ptr %r1533
  br label %if_x_389
if_e_388:
  br label %if_x_389
if_x_389:
  %r1633 = load i64, ptr %r1533
  %r1634 = load ptr, ptr %r1505
  call void @bs_dec_rc(ptr %r1634)
  store i64 %r1633, ptr %r1488
  br label %if_x_376
if_e_375:
  br label %if_x_376
if_x_376:
  %r1635 = load i64, ptr %r1488
  store ptr @.str_5, ptr %r1636
  store i64 0, ptr %r1637
  br label %w_c_410
w_c_410:
  %r1638 = load i64, ptr %r1637
  %r1639 = load ptr, ptr %r1470
  %r1640 = getelementptr inbounds i8, ptr %r1639, i64 12
  %r1641 = load i32, ptr %r1640
  %r1642 = zext i32 %r1641 to i64
  %r1643 = icmp slt i64 %r1638, %r1642
  br i1 %r1643, label %w_b_411, label %w_e_412
w_b_411:
  %r1644 = load ptr, ptr %r4
  %r1645 = load ptr, ptr %r1470
  %r1646 = load i64, ptr %r1637
  %r1647 = getelementptr inbounds i8, ptr %r1645, i64 24
  %r1648 = load ptr, ptr %r1647
  %r1649 = getelementptr inbounds i64, ptr %r1648, i64 %r1646
  %r1650 = load i64, ptr %r1649
  %r1651 = inttoptr i64 %r1650 to ptr
  %r1652 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1644, ptr %r1651)
  store ptr %r1652, ptr %r1653
  %r1654 = load ptr, ptr %r1653
  %r1655 = getelementptr inbounds i8, ptr %r1654, i64 16
  %r1656 = load ptr, ptr %r1655
  call void @bs_inc_rc(ptr %r1656)
  store ptr %r1656, ptr %r4
  %r1658 = load i64, ptr %r1637
  %r1659 = icmp eq i64 %r1658, 0
  store i1 %r1659, ptr %r1657
  br i1 %r1659, label %sc_rhs_413, label %sc_end_414
sc_rhs_413:
  %r1660 = load ptr, ptr %r1653
  %r1661 = getelementptr inbounds i8, ptr %r1660, i64 24
  %r1662 = load ptr, ptr %r1661
  %r1663 = call i8 @bs_str_eq(ptr %r1662, ptr @.str_3)
  %r1664 = icmp ne i8 %r1663, 0
  %r1665 = xor i1 %r1664, true
  store i1 %r1665, ptr %r1657
  br label %sc_end_414
sc_end_414:
  %r1666 = load i1, ptr %r1657
  store i64 0, ptr %r1667
  br i1 %r1666, label %if_t_415, label %if_e_416
if_t_415:
  %r1668 = load ptr, ptr %r1653
  %r1669 = getelementptr inbounds i8, ptr %r1668, i64 24
  %r1670 = load ptr, ptr %r1669
  call void @bs_inc_rc(ptr %r1670)
  store ptr %r1670, ptr %r1636
  store i64 0, ptr %r1667
  br label %if_x_417
if_e_416:
  br label %if_x_417
if_x_417:
  %r1671 = load i64, ptr %r1667
  %r1672 = load i64, ptr %r1637
  %r1673 = add i64 %r1672, 1
  store i64 %r1673, ptr %r1637
  %r1674 = load ptr, ptr %r1653
  call void @bs_dec_rc(ptr %r1674)
  br label %w_c_410
w_e_412:
  %r1675 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1676 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1676)
  %r1677 = getelementptr inbounds i8, ptr %r1675, i64 16
  store ptr %r1676, ptr %r1677
  %r1678 = load ptr, ptr %r1636
  call void @bs_inc_rc(ptr %r1678)
  %r1679 = getelementptr inbounds i8, ptr %r1675, i64 24
  store ptr %r1678, ptr %r1679
  %r1680 = load ptr, ptr %r1476
  %r1681 = icmp ne ptr %r1680, %r1675
  br i1 %r1681, label %arc_d_418, label %arc_s_419
arc_d_418:
  call void @bs_dec_rc(ptr %r1680)
  br label %arc_s_419
arc_s_419:
  %r1682 = ptrtoint ptr %r1675 to i64
  store i64 %r1682, ptr %r1472
  br label %if_x_373
if_e_372:
  br label %if_x_373
if_x_373:
  %r1683 = load i64, ptr %r1472
  %r1684 = inttoptr i64 %r1683 to ptr
  %r1685 = ptrtoint ptr %r1684 to i64
  store i64 %r1685, ptr %r6
  br label %m_end_1
m_next_370:
  br label %m_end_1
m_end_1:
  %r1686 = load i64, ptr %r6
  %r1687 = inttoptr i64 %r1686 to ptr
  call void @bs_inc_rc(ptr %r1687)
  %r1688 = load ptr, ptr %r4
  %r1689 = icmp ne ptr %r1688, %r1687
  br i1 %r1689, label %arc_d_420, label %arc_s_421
arc_d_420:
  call void @bs_dec_rc(ptr %r1688)
  br label %arc_s_421
arc_s_421:
  ret ptr %r1687

}

define internal ptr @bs_fn_core_check_bs_check_call(ptr %arg_ctx, ptr %arg_callee, ptr %arg_args) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r5 = alloca ptr
  %r7 = alloca i64
  %r13 = alloca ptr
  %r17 = alloca ptr
  %r19 = alloca i64
  %r21 = alloca i64
  %r27 = alloca ptr
  %r29 = alloca i64
  %r33 = alloca i64
  %r34 = alloca i1
  %r45 = alloca i64
  %r63 = alloca i1
  %r66 = alloca i1
  %r77 = alloca i64
  %r78 = alloca i1
  %r90 = alloca i64
  %r120 = alloca i64
  %r121 = alloca ptr
  %r130 = alloca ptr
  %r136 = alloca i1
  %r144 = alloca i64
  %r153 = alloca i1
  %r161 = alloca i64
  %r170 = alloca i1
  %r174 = alloca i1
  %r183 = alloca i64
  %r192 = alloca i1
  %r200 = alloca i64
  %r209 = alloca i1
  %r217 = alloca i64
  %r226 = alloca i1
  %r234 = alloca i64
  %r243 = alloca i1
  %r251 = alloca i64
  %r260 = alloca i1
  %r268 = alloca i64
  %r277 = alloca i1
  %r285 = alloca i64
  %r294 = alloca i1
  %r302 = alloca i64
  %r311 = alloca i1
  %r315 = alloca i1
  %r324 = alloca i64
  %r333 = alloca i1
  %r337 = alloca i1
  %r346 = alloca i64
  %r358 = alloca i64
  %r367 = alloca i1
  %r371 = alloca i1
  %r372 = alloca i1
  %r385 = alloca i64
  %r394 = alloca i1
  %r402 = alloca i64
  %r411 = alloca i1
  %r415 = alloca i1
  %r416 = alloca i1
  %r429 = alloca i64
  %r438 = alloca i1
  %r446 = alloca i64
  %r455 = alloca i1
  %r463 = alloca i64
  %r472 = alloca i1
  %r480 = alloca i64
  %r489 = alloca i1
  %r497 = alloca i64
  %r506 = alloca i1
  %r510 = alloca i1
  %r519 = alloca i64
  %r528 = alloca i1
  %r536 = alloca i64
  %r545 = alloca i1
  %r553 = alloca i64
  %r562 = alloca i1
  %r570 = alloca i64
  %r579 = alloca i1
  %r587 = alloca i64
  %r596 = alloca i1
  %r604 = alloca i64
  %r613 = alloca i1
  %r621 = alloca i64
  %r630 = alloca i1
  %r638 = alloca i64
  %r647 = alloca i1
  %r655 = alloca i64
  %r664 = alloca i1
  %r672 = alloca i64
  %r684 = alloca i64
  %r696 = alloca i64
  %r708 = alloca i64
  %r720 = alloca i64
  %r732 = alloca i64
  %r744 = alloca i64
  %r753 = alloca i1
  %r757 = alloca i1
  %r766 = alloca i64
  %r775 = alloca i1
  %r783 = alloca i64
  %r792 = alloca i1
  %r800 = alloca i64
  %r809 = alloca i1
  %r817 = alloca i64
  %r826 = alloca i1
  %r834 = alloca i64
  %r843 = alloca i1
  %r851 = alloca i64
  %r860 = alloca i1
  %r868 = alloca i64
  %r877 = alloca i1
  %r885 = alloca i64
  %r894 = alloca i1
  %r902 = alloca i64
  %r911 = alloca i1
  %r922 = alloca i64
  %r934 = alloca i1
  %r938 = alloca i1
  %r939 = alloca i1
  %r952 = alloca i64
  %r961 = alloca i1
  %r969 = alloca i64
  %r978 = alloca i1
  %r986 = alloca i64
  %r998 = alloca i64
  %r1011 = alloca ptr
  %r1018 = alloca i64
  %r1030 = alloca ptr
  %r1045 = alloca i64
  %r1052 = alloca ptr
  %r1062 = alloca i64
  %r1063 = alloca ptr
  %r1072 = alloca ptr
  %r1078 = alloca i1
  %r1079 = alloca i1
  %r1080 = alloca i1
  %r1081 = alloca i1
  %r1101 = alloca i64
  %r1119 = alloca ptr
  %r1126 = alloca i64
  %r1138 = alloca ptr
  %r1153 = alloca i64
  %r1164 = alloca i1
  %r1174 = alloca i64
  %r1185 = alloca i1
  %r1186 = alloca i1
  %r1187 = alloca i1
  %r1205 = alloca i64
  %r1216 = alloca i1
  %r1226 = alloca i64
  %r1237 = alloca i1
  %r1247 = alloca i64
  %r1258 = alloca i1
  %r1268 = alloca i64
  %r1279 = alloca i1
  %r1287 = alloca i64
  %r1301 = alloca i64
  %r1315 = alloca i64
  %r1329 = alloca i64
  %r1340 = alloca i1
  %r1350 = alloca i64
  %r1361 = alloca i1
  %r1371 = alloca i64
  %r1382 = alloca i1
  %r1386 = alloca i1
  %r1399 = alloca i64
  %r1410 = alloca i1
  %r1420 = alloca i64
  %r1431 = alloca i1
  %r1435 = alloca i1
  %r1436 = alloca i1
  %r1455 = alloca i64
  %r1466 = alloca i1
  %r1474 = alloca i64
  %r1485 = alloca i1
  %r1486 = alloca i1
  %r1490 = alloca i1
  %r1501 = alloca i1
  %r1512 = alloca i64
  %r1523 = alloca i1
  %r1533 = alloca i64
  %r1544 = alloca i1
  %r1554 = alloca i64
  %r1565 = alloca i1
  %r1566 = alloca i1
  %r1567 = alloca i1
  %r1568 = alloca i1
  %r1569 = alloca i1
  %r1570 = alloca i1
  %r1598 = alloca i64
  %r1609 = alloca i1
  %r1610 = alloca i1
  %r1611 = alloca i1
  %r1627 = alloca i64
  %r1638 = alloca i1
  %r1639 = alloca i1
  %r1651 = alloca i64
  %r1662 = alloca i1
  %r1663 = alloca i1
  %r1664 = alloca i1
  %r1680 = alloca i64
  %r1697 = alloca i64
  %r1724 = alloca ptr
  %r1726 = alloca i64
  %r1728 = alloca ptr
  %r1735 = alloca i64
  %r1736 = alloca ptr
  %r1745 = alloca ptr
  %r1763 = alloca i64
  %r1772 = alloca ptr
  %r1777 = alloca ptr
  %r1781 = alloca i64
  %r1785 = alloca i64
  %r1788 = alloca i64
  %r1801 = alloca ptr
  %r1822 = alloca i1
  %r1823 = alloca i1
  %r1835 = alloca i64
  %r1852 = alloca i64
  %r1864 = alloca ptr
  %r1882 = alloca i64
  %r1891 = alloca ptr
  %r1897 = alloca ptr
  %r1907 = alloca i64
  %r1912 = alloca i64
  %r1917 = alloca i64
  %r1940 = alloca i64
  %r1966 = alloca i64
  %r1976 = alloca ptr
  %r1986 = alloca ptr
  %r1994 = alloca ptr
  %r2037 = alloca ptr
  %r2057 = alloca ptr
  %r2087 = alloca i64
  %r2094 = alloca i64
  %r2095 = alloca ptr
  %r2104 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  store ptr %arg_callee, ptr %r2
  store ptr %arg_args, ptr %r3
  %r4 = load ptr, ptr %r1
  store ptr %r4, ptr %r5
  call void @bs_inc_rc(ptr %r4)
  %r6 = load ptr, ptr %r2
  store i64 0, ptr %r7
  %r8 = getelementptr inbounds i8, ptr %r6, i64 16
  %r9 = load i64, ptr %r8
  %r10 = icmp eq i64 %r9, 19
  br i1 %r10, label %m_arm_2, label %m_next_3
m_arm_2:
  %r11 = getelementptr inbounds i8, ptr %r6, i64 24
  %r12 = load i64, ptr %r11
  %r14 = inttoptr i64 %r12 to ptr
  store ptr %r14, ptr %r13
  %r15 = getelementptr inbounds i8, ptr %r6, i64 32
  %r16 = load i64, ptr %r15
  %r18 = inttoptr i64 %r16 to ptr
  store ptr %r18, ptr %r17
  store i64 0, ptr %r19
  br i1 true, label %if_t_4, label %if_e_5
if_t_4:
  %r20 = load ptr, ptr %r13
  store i64 0, ptr %r21
  %r22 = getelementptr inbounds i8, ptr %r20, i64 16
  %r23 = load i64, ptr %r22
  %r24 = icmp eq i64 %r23, 15
  br i1 %r24, label %m_arm_8, label %m_next_9
m_arm_8:
  %r25 = getelementptr inbounds i8, ptr %r20, i64 24
  %r26 = load i64, ptr %r25
  %r28 = inttoptr i64 %r26 to ptr
  store ptr %r28, ptr %r27
  store i64 0, ptr %r29
  br i1 true, label %if_t_10, label %if_e_11
if_t_10:
  %r30 = load ptr, ptr %r27
  %r31 = call i8 @bs_str_eq(ptr %r30, ptr @.str_37)
  %r32 = icmp ne i8 %r31, 0
  store i64 0, ptr %r33
  br i1 %r32, label %if_t_13, label %if_e_14
if_t_13:
  %r35 = load ptr, ptr %r5
  %r36 = getelementptr inbounds i8, ptr %r35, i64 32
  %r37 = load i1, ptr %r36
  store i1 %r37, ptr %r34
  br i1 %r37, label %sc_end_17, label %sc_rhs_16
sc_rhs_16:
  %r38 = load ptr, ptr %r5
  %r39 = getelementptr inbounds i8, ptr %r38, i64 40
  %r40 = load ptr, ptr %r39
  %r41 = call i1 @bs_fn_core_check_bs_has_cap(ptr %r40, ptr @.str_25)
  %r43 = xor i1 %r41, true
  store i1 %r43, ptr %r34
  br label %sc_end_17
sc_end_17:
  %r44 = load i1, ptr %r34
  store i64 0, ptr %r45
  br i1 %r44, label %if_t_18, label %if_e_19
if_t_18:
  %r46 = load ptr, ptr %r5
  %r47 = load ptr, ptr %r5
  %r48 = getelementptr inbounds i8, ptr %r47, i64 16
  %r49 = load ptr, ptr %r48
  %r50 = call ptr @bs_str_concat(ptr @.str_61, ptr %r49)
  %r51 = call ptr @bs_str_concat(ptr %r50, ptr @.str_49)
  %r52 = load ptr, ptr %r5
  %r53 = getelementptr inbounds i8, ptr %r52, i64 24
  %r54 = load ptr, ptr %r53
  %r55 = call ptr @bs_str_concat(ptr %r51, ptr %r54)
  %r56 = call ptr @bs_str_concat(ptr %r55, ptr @.str_62)
  %r57 = load ptr, ptr %r17
  %r58 = call ptr @bs_str_concat(ptr %r56, ptr %r57)
  %r59 = call ptr @bs_str_concat(ptr %r58, ptr @.str_63)
  %r60 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r46, ptr %r59)
  store ptr %r60, ptr %r5
  store i64 0, ptr %r45
  br label %if_x_20
if_e_19:
  br label %if_x_20
if_x_20:
  %r61 = load i64, ptr %r45
  store i64 %r61, ptr %r33
  br label %if_x_15
if_e_14:
  br label %if_x_15
if_x_15:
  %r62 = load i64, ptr %r33
  %r64 = load ptr, ptr %r27
  %r65 = call i1 @bs_fn_core_check_bs_is_capability_ns(ptr %r64)
  store i1 %r65, ptr %r63
  br i1 %r65, label %sc_rhs_21, label %sc_end_22
sc_rhs_21:
  %r67 = load ptr, ptr %r27
  %r68 = call i8 @bs_str_eq(ptr %r67, ptr @.str_20)
  %r69 = icmp ne i8 %r68, 0
  store i1 %r69, ptr %r66
  br i1 %r69, label %sc_rhs_23, label %sc_end_24
sc_rhs_23:
  %r70 = load ptr, ptr %r17
  %r71 = call i8 @bs_str_eq(ptr %r70, ptr @.str_64)
  %r72 = icmp ne i8 %r71, 0
  store i1 %r72, ptr %r66
  br label %sc_end_24
sc_end_24:
  %r73 = load i1, ptr %r66
  %r75 = xor i1 %r73, true
  store i1 %r75, ptr %r63
  br label %sc_end_22
sc_end_22:
  %r76 = load i1, ptr %r63
  store i64 0, ptr %r77
  br i1 %r76, label %if_t_25, label %if_e_26
if_t_25:
  %r79 = load ptr, ptr %r5
  %r80 = getelementptr inbounds i8, ptr %r79, i64 32
  %r81 = load i1, ptr %r80
  store i1 %r81, ptr %r78
  br i1 %r81, label %sc_end_29, label %sc_rhs_28
sc_rhs_28:
  %r82 = load ptr, ptr %r5
  %r83 = getelementptr inbounds i8, ptr %r82, i64 40
  %r84 = load ptr, ptr %r83
  %r85 = load ptr, ptr %r27
  %r86 = call i1 @bs_fn_core_check_bs_has_cap(ptr %r84, ptr %r85)
  %r88 = xor i1 %r86, true
  store i1 %r88, ptr %r78
  br label %sc_end_29
sc_end_29:
  %r89 = load i1, ptr %r78
  store i64 0, ptr %r90
  br i1 %r89, label %if_t_30, label %if_e_31
if_t_30:
  %r91 = load ptr, ptr %r5
  %r92 = load ptr, ptr %r5
  %r93 = getelementptr inbounds i8, ptr %r92, i64 16
  %r94 = load ptr, ptr %r93
  %r95 = call ptr @bs_str_concat(ptr @.str_65, ptr %r94)
  %r96 = call ptr @bs_str_concat(ptr %r95, ptr @.str_49)
  %r97 = load ptr, ptr %r5
  %r98 = getelementptr inbounds i8, ptr %r97, i64 24
  %r99 = load ptr, ptr %r98
  %r100 = call ptr @bs_str_concat(ptr %r96, ptr %r99)
  %r101 = call ptr @bs_str_concat(ptr %r100, ptr @.str_66)
  %r102 = load ptr, ptr %r27
  %r103 = call ptr @bs_str_concat(ptr %r101, ptr %r102)
  %r104 = call ptr @bs_str_concat(ptr %r103, ptr @.str_47)
  %r105 = load ptr, ptr %r17
  %r106 = call ptr @bs_str_concat(ptr %r104, ptr %r105)
  %r107 = call ptr @bs_str_concat(ptr %r106, ptr @.str_67)
  %r108 = load ptr, ptr %r27
  %r109 = call ptr @bs_str_concat(ptr %r107, ptr %r108)
  %r110 = call ptr @bs_str_concat(ptr %r109, ptr @.str_68)
  %r111 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r91, ptr %r110)
  store ptr %r111, ptr %r5
  store i64 0, ptr %r90
  br label %if_x_32
if_e_31:
  br label %if_x_32
if_x_32:
  %r112 = load i64, ptr %r90
  store i64 %r112, ptr %r77
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r113 = load i64, ptr %r77
  %r114 = load ptr, ptr %r3
  %r115 = getelementptr inbounds i8, ptr %r114, i64 12
  %r116 = load i32, ptr %r115
  %r117 = zext i32 %r116 to i64
  %r118 = getelementptr inbounds i8, ptr %r114, i64 24
  %r119 = load ptr, ptr %r118
  store i64 0, ptr %r120
  br label %f_c_33
f_c_33:
  %r122 = load i64, ptr %r120
  %r123 = icmp slt i64 %r122, %r117
  br i1 %r123, label %f_b_34, label %f_e_36
f_b_34:
  %r124 = getelementptr inbounds i64, ptr %r119, i64 %r122
  %r125 = load i64, ptr %r124
  %r126 = inttoptr i64 %r125 to ptr
  store ptr %r126, ptr %r121
  %r127 = load ptr, ptr %r5
  %r128 = load ptr, ptr %r121
  %r129 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r127, ptr %r128)
  store ptr %r129, ptr %r130
  %r131 = load ptr, ptr %r130
  %r132 = getelementptr inbounds i8, ptr %r131, i64 16
  %r133 = load ptr, ptr %r132
  call void @bs_inc_rc(ptr %r133)
  store ptr %r133, ptr %r5
  %r134 = load ptr, ptr %r130
  call void @bs_dec_rc(ptr %r134)
  br label %f_s_35
f_s_35:
  %r135 = add i64 %r122, 1
  store i64 %r135, ptr %r120
  br label %f_c_33
f_e_36:
  %r137 = load ptr, ptr %r27
  %r138 = call i8 @bs_str_eq(ptr %r137, ptr @.str_18)
  %r139 = icmp ne i8 %r138, 0
  store i1 %r139, ptr %r136
  br i1 %r139, label %sc_rhs_37, label %sc_end_38
sc_rhs_37:
  %r140 = load ptr, ptr %r17
  %r141 = call i8 @bs_str_eq(ptr %r140, ptr @.str_69)
  %r142 = icmp ne i8 %r141, 0
  store i1 %r142, ptr %r136
  br label %sc_end_38
sc_end_38:
  %r143 = load i1, ptr %r136
  store i64 0, ptr %r144
  br i1 %r143, label %if_t_39, label %if_e_40
if_t_39:
  %r145 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r146 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r146)
  %r147 = getelementptr inbounds i8, ptr %r145, i64 16
  store ptr %r146, ptr %r147
  call void @bs_inc_rc(ptr @.str_70)
  %r148 = getelementptr inbounds i8, ptr %r145, i64 24
  store ptr @.str_70, ptr %r148
  %r149 = load ptr, ptr %r5
  %r150 = icmp ne ptr %r149, %r145
  br i1 %r150, label %arc_d_42, label %arc_s_43
arc_d_42:
  call void @bs_dec_rc(ptr %r149)
  br label %arc_s_43
arc_s_43:
  ret ptr %r145
if_e_40:
  br label %if_x_41
if_x_41:
  %r151 = load i64, ptr %r144
  %r152 = inttoptr i64 %r151 to ptr
  %r154 = load ptr, ptr %r27
  %r155 = call i8 @bs_str_eq(ptr %r154, ptr @.str_18)
  %r156 = icmp ne i8 %r155, 0
  store i1 %r156, ptr %r153
  br i1 %r156, label %sc_rhs_44, label %sc_end_45
sc_rhs_44:
  %r157 = load ptr, ptr %r17
  %r158 = call i8 @bs_str_eq(ptr %r157, ptr @.str_71)
  %r159 = icmp ne i8 %r158, 0
  store i1 %r159, ptr %r153
  br label %sc_end_45
sc_end_45:
  %r160 = load i1, ptr %r153
  store i64 0, ptr %r161
  br i1 %r160, label %if_t_46, label %if_e_47
if_t_46:
  %r162 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r163 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r163)
  %r164 = getelementptr inbounds i8, ptr %r162, i64 16
  store ptr %r163, ptr %r164
  call void @bs_inc_rc(ptr @.str_72)
  %r165 = getelementptr inbounds i8, ptr %r162, i64 24
  store ptr @.str_72, ptr %r165
  %r166 = load ptr, ptr %r5
  %r167 = icmp ne ptr %r166, %r162
  br i1 %r167, label %arc_d_49, label %arc_s_50
arc_d_49:
  call void @bs_dec_rc(ptr %r166)
  br label %arc_s_50
arc_s_50:
  ret ptr %r162
if_e_47:
  br label %if_x_48
if_x_48:
  %r168 = load i64, ptr %r161
  %r169 = inttoptr i64 %r168 to ptr
  %r171 = load ptr, ptr %r27
  %r172 = call i8 @bs_str_eq(ptr %r171, ptr @.str_18)
  %r173 = icmp ne i8 %r172, 0
  store i1 %r173, ptr %r170
  br i1 %r173, label %sc_rhs_51, label %sc_end_52
sc_rhs_51:
  %r175 = load ptr, ptr %r17
  %r176 = call i8 @bs_str_eq(ptr %r175, ptr @.str_73)
  %r177 = icmp ne i8 %r176, 0
  store i1 %r177, ptr %r174
  br i1 %r177, label %sc_end_54, label %sc_rhs_53
sc_rhs_53:
  %r178 = load ptr, ptr %r17
  %r179 = call i8 @bs_str_eq(ptr %r178, ptr @.str_74)
  %r180 = icmp ne i8 %r179, 0
  store i1 %r180, ptr %r174
  br label %sc_end_54
sc_end_54:
  %r181 = load i1, ptr %r174
  store i1 %r181, ptr %r170
  br label %sc_end_52
sc_end_52:
  %r182 = load i1, ptr %r170
  store i64 0, ptr %r183
  br i1 %r182, label %if_t_55, label %if_e_56
if_t_55:
  %r184 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r185 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r185)
  %r186 = getelementptr inbounds i8, ptr %r184, i64 16
  store ptr %r185, ptr %r186
  call void @bs_inc_rc(ptr @.str_28)
  %r187 = getelementptr inbounds i8, ptr %r184, i64 24
  store ptr @.str_28, ptr %r187
  %r188 = load ptr, ptr %r5
  %r189 = icmp ne ptr %r188, %r184
  br i1 %r189, label %arc_d_58, label %arc_s_59
arc_d_58:
  call void @bs_dec_rc(ptr %r188)
  br label %arc_s_59
arc_s_59:
  ret ptr %r184
if_e_56:
  br label %if_x_57
if_x_57:
  %r190 = load i64, ptr %r183
  %r191 = inttoptr i64 %r190 to ptr
  %r193 = load ptr, ptr %r27
  %r194 = call i8 @bs_str_eq(ptr %r193, ptr @.str_19)
  %r195 = icmp ne i8 %r194, 0
  store i1 %r195, ptr %r192
  br i1 %r195, label %sc_rhs_60, label %sc_end_61
sc_rhs_60:
  %r196 = load ptr, ptr %r17
  %r197 = call i8 @bs_str_eq(ptr %r196, ptr @.str_75)
  %r198 = icmp ne i8 %r197, 0
  store i1 %r198, ptr %r192
  br label %sc_end_61
sc_end_61:
  %r199 = load i1, ptr %r192
  store i64 0, ptr %r200
  br i1 %r199, label %if_t_62, label %if_e_63
if_t_62:
  %r201 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r202 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r202)
  %r203 = getelementptr inbounds i8, ptr %r201, i64 16
  store ptr %r202, ptr %r203
  call void @bs_inc_rc(ptr @.str_76)
  %r204 = getelementptr inbounds i8, ptr %r201, i64 24
  store ptr @.str_76, ptr %r204
  %r205 = load ptr, ptr %r5
  %r206 = icmp ne ptr %r205, %r201
  br i1 %r206, label %arc_d_65, label %arc_s_66
arc_d_65:
  call void @bs_dec_rc(ptr %r205)
  br label %arc_s_66
arc_s_66:
  ret ptr %r201
if_e_63:
  br label %if_x_64
if_x_64:
  %r207 = load i64, ptr %r200
  %r208 = inttoptr i64 %r207 to ptr
  %r210 = load ptr, ptr %r27
  %r211 = call i8 @bs_str_eq(ptr %r210, ptr @.str_19)
  %r212 = icmp ne i8 %r211, 0
  store i1 %r212, ptr %r209
  br i1 %r212, label %sc_rhs_67, label %sc_end_68
sc_rhs_67:
  %r213 = load ptr, ptr %r17
  %r214 = call i8 @bs_str_eq(ptr %r213, ptr @.str_77)
  %r215 = icmp ne i8 %r214, 0
  store i1 %r215, ptr %r209
  br label %sc_end_68
sc_end_68:
  %r216 = load i1, ptr %r209
  store i64 0, ptr %r217
  br i1 %r216, label %if_t_69, label %if_e_70
if_t_69:
  %r218 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r219 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r219)
  %r220 = getelementptr inbounds i8, ptr %r218, i64 16
  store ptr %r219, ptr %r220
  call void @bs_inc_rc(ptr @.str_78)
  %r221 = getelementptr inbounds i8, ptr %r218, i64 24
  store ptr @.str_78, ptr %r221
  %r222 = load ptr, ptr %r5
  %r223 = icmp ne ptr %r222, %r218
  br i1 %r223, label %arc_d_72, label %arc_s_73
arc_d_72:
  call void @bs_dec_rc(ptr %r222)
  br label %arc_s_73
arc_s_73:
  ret ptr %r218
if_e_70:
  br label %if_x_71
if_x_71:
  %r224 = load i64, ptr %r217
  %r225 = inttoptr i64 %r224 to ptr
  %r227 = load ptr, ptr %r27
  %r228 = call i8 @bs_str_eq(ptr %r227, ptr @.str_19)
  %r229 = icmp ne i8 %r228, 0
  store i1 %r229, ptr %r226
  br i1 %r229, label %sc_rhs_74, label %sc_end_75
sc_rhs_74:
  %r230 = load ptr, ptr %r17
  %r231 = call i8 @bs_str_eq(ptr %r230, ptr @.str_79)
  %r232 = icmp ne i8 %r231, 0
  store i1 %r232, ptr %r226
  br label %sc_end_75
sc_end_75:
  %r233 = load i1, ptr %r226
  store i64 0, ptr %r234
  br i1 %r233, label %if_t_76, label %if_e_77
if_t_76:
  %r235 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r236 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r236)
  %r237 = getelementptr inbounds i8, ptr %r235, i64 16
  store ptr %r236, ptr %r237
  call void @bs_inc_rc(ptr @.str_29)
  %r238 = getelementptr inbounds i8, ptr %r235, i64 24
  store ptr @.str_29, ptr %r238
  %r239 = load ptr, ptr %r5
  %r240 = icmp ne ptr %r239, %r235
  br i1 %r240, label %arc_d_79, label %arc_s_80
arc_d_79:
  call void @bs_dec_rc(ptr %r239)
  br label %arc_s_80
arc_s_80:
  ret ptr %r235
if_e_77:
  br label %if_x_78
if_x_78:
  %r241 = load i64, ptr %r234
  %r242 = inttoptr i64 %r241 to ptr
  %r244 = load ptr, ptr %r27
  %r245 = call i8 @bs_str_eq(ptr %r244, ptr @.str_19)
  %r246 = icmp ne i8 %r245, 0
  store i1 %r246, ptr %r243
  br i1 %r246, label %sc_rhs_81, label %sc_end_82
sc_rhs_81:
  %r247 = load ptr, ptr %r17
  %r248 = call i8 @bs_str_eq(ptr %r247, ptr @.str_80)
  %r249 = icmp ne i8 %r248, 0
  store i1 %r249, ptr %r243
  br label %sc_end_82
sc_end_82:
  %r250 = load i1, ptr %r243
  store i64 0, ptr %r251
  br i1 %r250, label %if_t_83, label %if_e_84
if_t_83:
  %r252 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r253 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r253)
  %r254 = getelementptr inbounds i8, ptr %r252, i64 16
  store ptr %r253, ptr %r254
  call void @bs_inc_rc(ptr @.str_76)
  %r255 = getelementptr inbounds i8, ptr %r252, i64 24
  store ptr @.str_76, ptr %r255
  %r256 = load ptr, ptr %r5
  %r257 = icmp ne ptr %r256, %r252
  br i1 %r257, label %arc_d_86, label %arc_s_87
arc_d_86:
  call void @bs_dec_rc(ptr %r256)
  br label %arc_s_87
arc_s_87:
  ret ptr %r252
if_e_84:
  br label %if_x_85
if_x_85:
  %r258 = load i64, ptr %r251
  %r259 = inttoptr i64 %r258 to ptr
  %r261 = load ptr, ptr %r27
  %r262 = call i8 @bs_str_eq(ptr %r261, ptr @.str_19)
  %r263 = icmp ne i8 %r262, 0
  store i1 %r263, ptr %r260
  br i1 %r263, label %sc_rhs_88, label %sc_end_89
sc_rhs_88:
  %r264 = load ptr, ptr %r17
  %r265 = call i8 @bs_str_eq(ptr %r264, ptr @.str_81)
  %r266 = icmp ne i8 %r265, 0
  store i1 %r266, ptr %r260
  br label %sc_end_89
sc_end_89:
  %r267 = load i1, ptr %r260
  store i64 0, ptr %r268
  br i1 %r267, label %if_t_90, label %if_e_91
if_t_90:
  %r269 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r270 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r270)
  %r271 = getelementptr inbounds i8, ptr %r269, i64 16
  store ptr %r270, ptr %r271
  call void @bs_inc_rc(ptr @.str_29)
  %r272 = getelementptr inbounds i8, ptr %r269, i64 24
  store ptr @.str_29, ptr %r272
  %r273 = load ptr, ptr %r5
  %r274 = icmp ne ptr %r273, %r269
  br i1 %r274, label %arc_d_93, label %arc_s_94
arc_d_93:
  call void @bs_dec_rc(ptr %r273)
  br label %arc_s_94
arc_s_94:
  ret ptr %r269
if_e_91:
  br label %if_x_92
if_x_92:
  %r275 = load i64, ptr %r268
  %r276 = inttoptr i64 %r275 to ptr
  %r278 = load ptr, ptr %r27
  %r279 = call i8 @bs_str_eq(ptr %r278, ptr @.str_19)
  %r280 = icmp ne i8 %r279, 0
  store i1 %r280, ptr %r277
  br i1 %r280, label %sc_rhs_95, label %sc_end_96
sc_rhs_95:
  %r281 = load ptr, ptr %r17
  %r282 = call i8 @bs_str_eq(ptr %r281, ptr @.str_82)
  %r283 = icmp ne i8 %r282, 0
  store i1 %r283, ptr %r277
  br label %sc_end_96
sc_end_96:
  %r284 = load i1, ptr %r277
  store i64 0, ptr %r285
  br i1 %r284, label %if_t_97, label %if_e_98
if_t_97:
  %r286 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r287 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r287)
  %r288 = getelementptr inbounds i8, ptr %r286, i64 16
  store ptr %r287, ptr %r288
  call void @bs_inc_rc(ptr @.str_6)
  %r289 = getelementptr inbounds i8, ptr %r286, i64 24
  store ptr @.str_6, ptr %r289
  %r290 = load ptr, ptr %r5
  %r291 = icmp ne ptr %r290, %r286
  br i1 %r291, label %arc_d_100, label %arc_s_101
arc_d_100:
  call void @bs_dec_rc(ptr %r290)
  br label %arc_s_101
arc_s_101:
  ret ptr %r286
if_e_98:
  br label %if_x_99
if_x_99:
  %r292 = load i64, ptr %r285
  %r293 = inttoptr i64 %r292 to ptr
  %r295 = load ptr, ptr %r27
  %r296 = call i8 @bs_str_eq(ptr %r295, ptr @.str_20)
  %r297 = icmp ne i8 %r296, 0
  store i1 %r297, ptr %r294
  br i1 %r297, label %sc_rhs_102, label %sc_end_103
sc_rhs_102:
  %r298 = load ptr, ptr %r17
  %r299 = call i8 @bs_str_eq(ptr %r298, ptr @.str_83)
  %r300 = icmp ne i8 %r299, 0
  store i1 %r300, ptr %r294
  br label %sc_end_103
sc_end_103:
  %r301 = load i1, ptr %r294
  store i64 0, ptr %r302
  br i1 %r301, label %if_t_104, label %if_e_105
if_t_104:
  %r303 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r304 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r304)
  %r305 = getelementptr inbounds i8, ptr %r303, i64 16
  store ptr %r304, ptr %r305
  call void @bs_inc_rc(ptr @.str_76)
  %r306 = getelementptr inbounds i8, ptr %r303, i64 24
  store ptr @.str_76, ptr %r306
  %r307 = load ptr, ptr %r5
  %r308 = icmp ne ptr %r307, %r303
  br i1 %r308, label %arc_d_107, label %arc_s_108
arc_d_107:
  call void @bs_dec_rc(ptr %r307)
  br label %arc_s_108
arc_s_108:
  ret ptr %r303
if_e_105:
  br label %if_x_106
if_x_106:
  %r309 = load i64, ptr %r302
  %r310 = inttoptr i64 %r309 to ptr
  %r312 = load ptr, ptr %r27
  %r313 = call i8 @bs_str_eq(ptr %r312, ptr @.str_21)
  %r314 = icmp ne i8 %r313, 0
  store i1 %r314, ptr %r311
  br i1 %r314, label %sc_rhs_109, label %sc_end_110
sc_rhs_109:
  %r316 = load ptr, ptr %r17
  %r317 = call i8 @bs_str_eq(ptr %r316, ptr @.str_84)
  %r318 = icmp ne i8 %r317, 0
  store i1 %r318, ptr %r315
  br i1 %r318, label %sc_end_112, label %sc_rhs_111
sc_rhs_111:
  %r319 = load ptr, ptr %r17
  %r320 = call i8 @bs_str_eq(ptr %r319, ptr @.str_85)
  %r321 = icmp ne i8 %r320, 0
  store i1 %r321, ptr %r315
  br label %sc_end_112
sc_end_112:
  %r322 = load i1, ptr %r315
  store i1 %r322, ptr %r311
  br label %sc_end_110
sc_end_110:
  %r323 = load i1, ptr %r311
  store i64 0, ptr %r324
  br i1 %r323, label %if_t_113, label %if_e_114
if_t_113:
  %r325 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r326 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r326)
  %r327 = getelementptr inbounds i8, ptr %r325, i64 16
  store ptr %r326, ptr %r327
  call void @bs_inc_rc(ptr @.str_26)
  %r328 = getelementptr inbounds i8, ptr %r325, i64 24
  store ptr @.str_26, ptr %r328
  %r329 = load ptr, ptr %r5
  %r330 = icmp ne ptr %r329, %r325
  br i1 %r330, label %arc_d_116, label %arc_s_117
arc_d_116:
  call void @bs_dec_rc(ptr %r329)
  br label %arc_s_117
arc_s_117:
  ret ptr %r325
if_e_114:
  br label %if_x_115
if_x_115:
  %r331 = load i64, ptr %r324
  %r332 = inttoptr i64 %r331 to ptr
  %r334 = load ptr, ptr %r27
  %r335 = call i8 @bs_str_eq(ptr %r334, ptr @.str_23)
  %r336 = icmp ne i8 %r335, 0
  store i1 %r336, ptr %r333
  br i1 %r336, label %sc_rhs_118, label %sc_end_119
sc_rhs_118:
  %r338 = load ptr, ptr %r17
  %r339 = call i8 @bs_str_eq(ptr %r338, ptr @.str_86)
  %r340 = icmp ne i8 %r339, 0
  store i1 %r340, ptr %r337
  br i1 %r340, label %sc_end_121, label %sc_rhs_120
sc_rhs_120:
  %r341 = load ptr, ptr %r17
  %r342 = call i8 @bs_str_eq(ptr %r341, ptr @.str_87)
  %r343 = icmp ne i8 %r342, 0
  store i1 %r343, ptr %r337
  br label %sc_end_121
sc_end_121:
  %r344 = load i1, ptr %r337
  store i1 %r344, ptr %r333
  br label %sc_end_119
sc_end_119:
  %r345 = load i1, ptr %r333
  store i64 0, ptr %r346
  br i1 %r345, label %if_t_122, label %if_e_123
if_t_122:
  %r347 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r348 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r348)
  %r349 = getelementptr inbounds i8, ptr %r347, i64 16
  store ptr %r348, ptr %r349
  call void @bs_inc_rc(ptr @.str_70)
  %r350 = getelementptr inbounds i8, ptr %r347, i64 24
  store ptr @.str_70, ptr %r350
  %r351 = load ptr, ptr %r5
  %r352 = icmp ne ptr %r351, %r347
  br i1 %r352, label %arc_d_125, label %arc_s_126
arc_d_125:
  call void @bs_dec_rc(ptr %r351)
  br label %arc_s_126
arc_s_126:
  ret ptr %r347
if_e_123:
  br label %if_x_124
if_x_124:
  %r353 = load i64, ptr %r346
  %r354 = inttoptr i64 %r353 to ptr
  %r355 = load ptr, ptr %r27
  %r356 = call i8 @bs_str_eq(ptr %r355, ptr @.str_22)
  %r357 = icmp ne i8 %r356, 0
  store i64 0, ptr %r358
  br i1 %r357, label %if_t_127, label %if_e_128
if_t_127:
  %r359 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r360 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r360)
  %r361 = getelementptr inbounds i8, ptr %r359, i64 16
  store ptr %r360, ptr %r361
  call void @bs_inc_rc(ptr @.str_70)
  %r362 = getelementptr inbounds i8, ptr %r359, i64 24
  store ptr @.str_70, ptr %r362
  %r363 = load ptr, ptr %r5
  %r364 = icmp ne ptr %r363, %r359
  br i1 %r364, label %arc_d_130, label %arc_s_131
arc_d_130:
  call void @bs_dec_rc(ptr %r363)
  br label %arc_s_131
arc_s_131:
  ret ptr %r359
if_e_128:
  br label %if_x_129
if_x_129:
  %r365 = load i64, ptr %r358
  %r366 = inttoptr i64 %r365 to ptr
  %r368 = load ptr, ptr %r27
  %r369 = call i8 @bs_str_eq(ptr %r368, ptr @.str_32)
  %r370 = icmp ne i8 %r369, 0
  store i1 %r370, ptr %r367
  br i1 %r370, label %sc_rhs_132, label %sc_end_133
sc_rhs_132:
  %r373 = load ptr, ptr %r17
  %r374 = call i8 @bs_str_eq(ptr %r373, ptr @.str_88)
  %r375 = icmp ne i8 %r374, 0
  store i1 %r375, ptr %r372
  br i1 %r375, label %sc_end_135, label %sc_rhs_134
sc_rhs_134:
  %r376 = load ptr, ptr %r17
  %r377 = call i8 @bs_str_eq(ptr %r376, ptr @.str_89)
  %r378 = icmp ne i8 %r377, 0
  store i1 %r378, ptr %r372
  br label %sc_end_135
sc_end_135:
  %r379 = load i1, ptr %r372
  store i1 %r379, ptr %r371
  br i1 %r379, label %sc_end_137, label %sc_rhs_136
sc_rhs_136:
  %r380 = load ptr, ptr %r17
  %r381 = call i8 @bs_str_eq(ptr %r380, ptr @.str_90)
  %r382 = icmp ne i8 %r381, 0
  store i1 %r382, ptr %r371
  br label %sc_end_137
sc_end_137:
  %r383 = load i1, ptr %r371
  store i1 %r383, ptr %r367
  br label %sc_end_133
sc_end_133:
  %r384 = load i1, ptr %r367
  store i64 0, ptr %r385
  br i1 %r384, label %if_t_138, label %if_e_139
if_t_138:
  %r386 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r387 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r387)
  %r388 = getelementptr inbounds i8, ptr %r386, i64 16
  store ptr %r387, ptr %r388
  call void @bs_inc_rc(ptr @.str_29)
  %r389 = getelementptr inbounds i8, ptr %r386, i64 24
  store ptr @.str_29, ptr %r389
  %r390 = load ptr, ptr %r5
  %r391 = icmp ne ptr %r390, %r386
  br i1 %r391, label %arc_d_141, label %arc_s_142
arc_d_141:
  call void @bs_dec_rc(ptr %r390)
  br label %arc_s_142
arc_s_142:
  ret ptr %r386
if_e_139:
  br label %if_x_140
if_x_140:
  %r392 = load i64, ptr %r385
  %r393 = inttoptr i64 %r392 to ptr
  %r395 = load ptr, ptr %r27
  %r396 = call i8 @bs_str_eq(ptr %r395, ptr @.str_32)
  %r397 = icmp ne i8 %r396, 0
  store i1 %r397, ptr %r394
  br i1 %r397, label %sc_rhs_143, label %sc_end_144
sc_rhs_143:
  %r398 = load ptr, ptr %r17
  %r399 = call i8 @bs_str_eq(ptr %r398, ptr @.str_91)
  %r400 = icmp ne i8 %r399, 0
  store i1 %r400, ptr %r394
  br label %sc_end_144
sc_end_144:
  %r401 = load i1, ptr %r394
  store i64 0, ptr %r402
  br i1 %r401, label %if_t_145, label %if_e_146
if_t_145:
  %r403 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r404 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r404)
  %r405 = getelementptr inbounds i8, ptr %r403, i64 16
  store ptr %r404, ptr %r405
  call void @bs_inc_rc(ptr @.str_34)
  %r406 = getelementptr inbounds i8, ptr %r403, i64 24
  store ptr @.str_34, ptr %r406
  %r407 = load ptr, ptr %r5
  %r408 = icmp ne ptr %r407, %r403
  br i1 %r408, label %arc_d_148, label %arc_s_149
arc_d_148:
  call void @bs_dec_rc(ptr %r407)
  br label %arc_s_149
arc_s_149:
  ret ptr %r403
if_e_146:
  br label %if_x_147
if_x_147:
  %r409 = load i64, ptr %r402
  %r410 = inttoptr i64 %r409 to ptr
  %r412 = load ptr, ptr %r27
  %r413 = call i8 @bs_str_eq(ptr %r412, ptr @.str_24)
  %r414 = icmp ne i8 %r413, 0
  store i1 %r414, ptr %r411
  br i1 %r414, label %sc_rhs_150, label %sc_end_151
sc_rhs_150:
  %r417 = load ptr, ptr %r17
  %r418 = call i8 @bs_str_eq(ptr %r417, ptr @.str_92)
  %r419 = icmp ne i8 %r418, 0
  store i1 %r419, ptr %r416
  br i1 %r419, label %sc_end_153, label %sc_rhs_152
sc_rhs_152:
  %r420 = load ptr, ptr %r17
  %r421 = call i8 @bs_str_eq(ptr %r420, ptr @.str_93)
  %r422 = icmp ne i8 %r421, 0
  store i1 %r422, ptr %r416
  br label %sc_end_153
sc_end_153:
  %r423 = load i1, ptr %r416
  store i1 %r423, ptr %r415
  br i1 %r423, label %sc_end_155, label %sc_rhs_154
sc_rhs_154:
  %r424 = load ptr, ptr %r17
  %r425 = call i8 @bs_str_eq(ptr %r424, ptr @.str_94)
  %r426 = icmp ne i8 %r425, 0
  store i1 %r426, ptr %r415
  br label %sc_end_155
sc_end_155:
  %r427 = load i1, ptr %r415
  store i1 %r427, ptr %r411
  br label %sc_end_151
sc_end_151:
  %r428 = load i1, ptr %r411
  store i64 0, ptr %r429
  br i1 %r428, label %if_t_156, label %if_e_157
if_t_156:
  %r430 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r431 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r431)
  %r432 = getelementptr inbounds i8, ptr %r430, i64 16
  store ptr %r431, ptr %r432
  call void @bs_inc_rc(ptr @.str_95)
  %r433 = getelementptr inbounds i8, ptr %r430, i64 24
  store ptr @.str_95, ptr %r433
  %r434 = load ptr, ptr %r5
  %r435 = icmp ne ptr %r434, %r430
  br i1 %r435, label %arc_d_159, label %arc_s_160
arc_d_159:
  call void @bs_dec_rc(ptr %r434)
  br label %arc_s_160
arc_s_160:
  ret ptr %r430
if_e_157:
  br label %if_x_158
if_x_158:
  %r436 = load i64, ptr %r429
  %r437 = inttoptr i64 %r436 to ptr
  %r439 = load ptr, ptr %r27
  %r440 = call i8 @bs_str_eq(ptr %r439, ptr @.str_24)
  %r441 = icmp ne i8 %r440, 0
  store i1 %r441, ptr %r438
  br i1 %r441, label %sc_rhs_161, label %sc_end_162
sc_rhs_161:
  %r442 = load ptr, ptr %r17
  %r443 = call i8 @bs_str_eq(ptr %r442, ptr @.str_96)
  %r444 = icmp ne i8 %r443, 0
  store i1 %r444, ptr %r438
  br label %sc_end_162
sc_end_162:
  %r445 = load i1, ptr %r438
  store i64 0, ptr %r446
  br i1 %r445, label %if_t_163, label %if_e_164
if_t_163:
  %r447 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r448 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r448)
  %r449 = getelementptr inbounds i8, ptr %r447, i64 16
  store ptr %r448, ptr %r449
  call void @bs_inc_rc(ptr @.str_70)
  %r450 = getelementptr inbounds i8, ptr %r447, i64 24
  store ptr @.str_70, ptr %r450
  %r451 = load ptr, ptr %r5
  %r452 = icmp ne ptr %r451, %r447
  br i1 %r452, label %arc_d_166, label %arc_s_167
arc_d_166:
  call void @bs_dec_rc(ptr %r451)
  br label %arc_s_167
arc_s_167:
  ret ptr %r447
if_e_164:
  br label %if_x_165
if_x_165:
  %r453 = load i64, ptr %r446
  %r454 = inttoptr i64 %r453 to ptr
  %r456 = load ptr, ptr %r27
  %r457 = call i8 @bs_str_eq(ptr %r456, ptr @.str_24)
  %r458 = icmp ne i8 %r457, 0
  store i1 %r458, ptr %r455
  br i1 %r458, label %sc_rhs_168, label %sc_end_169
sc_rhs_168:
  %r459 = load ptr, ptr %r17
  %r460 = call i8 @bs_str_eq(ptr %r459, ptr @.str_97)
  %r461 = icmp ne i8 %r460, 0
  store i1 %r461, ptr %r455
  br label %sc_end_169
sc_end_169:
  %r462 = load i1, ptr %r455
  store i64 0, ptr %r463
  br i1 %r462, label %if_t_170, label %if_e_171
if_t_170:
  %r464 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r465 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r465)
  %r466 = getelementptr inbounds i8, ptr %r464, i64 16
  store ptr %r465, ptr %r466
  call void @bs_inc_rc(ptr @.str_98)
  %r467 = getelementptr inbounds i8, ptr %r464, i64 24
  store ptr @.str_98, ptr %r467
  %r468 = load ptr, ptr %r5
  %r469 = icmp ne ptr %r468, %r464
  br i1 %r469, label %arc_d_173, label %arc_s_174
arc_d_173:
  call void @bs_dec_rc(ptr %r468)
  br label %arc_s_174
arc_s_174:
  ret ptr %r464
if_e_171:
  br label %if_x_172
if_x_172:
  %r470 = load i64, ptr %r463
  %r471 = inttoptr i64 %r470 to ptr
  %r473 = load ptr, ptr %r27
  %r474 = call i8 @bs_str_eq(ptr %r473, ptr @.str_24)
  %r475 = icmp ne i8 %r474, 0
  store i1 %r475, ptr %r472
  br i1 %r475, label %sc_rhs_175, label %sc_end_176
sc_rhs_175:
  %r476 = load ptr, ptr %r17
  %r477 = call i8 @bs_str_eq(ptr %r476, ptr @.str_99)
  %r478 = icmp ne i8 %r477, 0
  store i1 %r478, ptr %r472
  br label %sc_end_176
sc_end_176:
  %r479 = load i1, ptr %r472
  store i64 0, ptr %r480
  br i1 %r479, label %if_t_177, label %if_e_178
if_t_177:
  %r481 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r482 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r482)
  %r483 = getelementptr inbounds i8, ptr %r481, i64 16
  store ptr %r482, ptr %r483
  call void @bs_inc_rc(ptr @.str_6)
  %r484 = getelementptr inbounds i8, ptr %r481, i64 24
  store ptr @.str_6, ptr %r484
  %r485 = load ptr, ptr %r5
  %r486 = icmp ne ptr %r485, %r481
  br i1 %r486, label %arc_d_180, label %arc_s_181
arc_d_180:
  call void @bs_dec_rc(ptr %r485)
  br label %arc_s_181
arc_s_181:
  ret ptr %r481
if_e_178:
  br label %if_x_179
if_x_179:
  %r487 = load i64, ptr %r480
  %r488 = inttoptr i64 %r487 to ptr
  %r490 = load ptr, ptr %r27
  %r491 = call i8 @bs_str_eq(ptr %r490, ptr @.str_18)
  %r492 = icmp ne i8 %r491, 0
  store i1 %r492, ptr %r489
  br i1 %r492, label %sc_rhs_182, label %sc_end_183
sc_rhs_182:
  %r493 = load ptr, ptr %r17
  %r494 = call i8 @bs_str_eq(ptr %r493, ptr @.str_100)
  %r495 = icmp ne i8 %r494, 0
  store i1 %r495, ptr %r489
  br label %sc_end_183
sc_end_183:
  %r496 = load i1, ptr %r489
  store i64 0, ptr %r497
  br i1 %r496, label %if_t_184, label %if_e_185
if_t_184:
  %r498 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r499 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r499)
  %r500 = getelementptr inbounds i8, ptr %r498, i64 16
  store ptr %r499, ptr %r500
  call void @bs_inc_rc(ptr @.str_98)
  %r501 = getelementptr inbounds i8, ptr %r498, i64 24
  store ptr @.str_98, ptr %r501
  %r502 = load ptr, ptr %r5
  %r503 = icmp ne ptr %r502, %r498
  br i1 %r503, label %arc_d_187, label %arc_s_188
arc_d_187:
  call void @bs_dec_rc(ptr %r502)
  br label %arc_s_188
arc_s_188:
  ret ptr %r498
if_e_185:
  br label %if_x_186
if_x_186:
  %r504 = load i64, ptr %r497
  %r505 = inttoptr i64 %r504 to ptr
  %r507 = load ptr, ptr %r27
  %r508 = call i8 @bs_str_eq(ptr %r507, ptr @.str_101)
  %r509 = icmp ne i8 %r508, 0
  store i1 %r509, ptr %r506
  br i1 %r509, label %sc_rhs_189, label %sc_end_190
sc_rhs_189:
  %r511 = load ptr, ptr %r17
  %r512 = call i8 @bs_str_eq(ptr %r511, ptr @.str_102)
  %r513 = icmp ne i8 %r512, 0
  store i1 %r513, ptr %r510
  br i1 %r513, label %sc_end_192, label %sc_rhs_191
sc_rhs_191:
  %r514 = load ptr, ptr %r17
  %r515 = call i8 @bs_str_eq(ptr %r514, ptr @.str_103)
  %r516 = icmp ne i8 %r515, 0
  store i1 %r516, ptr %r510
  br label %sc_end_192
sc_end_192:
  %r517 = load i1, ptr %r510
  store i1 %r517, ptr %r506
  br label %sc_end_190
sc_end_190:
  %r518 = load i1, ptr %r506
  store i64 0, ptr %r519
  br i1 %r518, label %if_t_193, label %if_e_194
if_t_193:
  %r520 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r521 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r521)
  %r522 = getelementptr inbounds i8, ptr %r520, i64 16
  store ptr %r521, ptr %r522
  call void @bs_inc_rc(ptr @.str_27)
  %r523 = getelementptr inbounds i8, ptr %r520, i64 24
  store ptr @.str_27, ptr %r523
  %r524 = load ptr, ptr %r5
  %r525 = icmp ne ptr %r524, %r520
  br i1 %r525, label %arc_d_196, label %arc_s_197
arc_d_196:
  call void @bs_dec_rc(ptr %r524)
  br label %arc_s_197
arc_s_197:
  ret ptr %r520
if_e_194:
  br label %if_x_195
if_x_195:
  %r526 = load i64, ptr %r519
  %r527 = inttoptr i64 %r526 to ptr
  %r529 = load ptr, ptr %r27
  %r530 = call i8 @bs_str_eq(ptr %r529, ptr @.str_30)
  %r531 = icmp ne i8 %r530, 0
  store i1 %r531, ptr %r528
  br i1 %r531, label %sc_rhs_198, label %sc_end_199
sc_rhs_198:
  %r532 = load ptr, ptr %r17
  %r533 = call i8 @bs_str_eq(ptr %r532, ptr @.str_104)
  %r534 = icmp ne i8 %r533, 0
  store i1 %r534, ptr %r528
  br label %sc_end_199
sc_end_199:
  %r535 = load i1, ptr %r528
  store i64 0, ptr %r536
  br i1 %r535, label %if_t_200, label %if_e_201
if_t_200:
  %r537 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r538 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r538)
  %r539 = getelementptr inbounds i8, ptr %r537, i64 16
  store ptr %r538, ptr %r539
  call void @bs_inc_rc(ptr @.str_29)
  %r540 = getelementptr inbounds i8, ptr %r537, i64 24
  store ptr @.str_29, ptr %r540
  %r541 = load ptr, ptr %r5
  %r542 = icmp ne ptr %r541, %r537
  br i1 %r542, label %arc_d_203, label %arc_s_204
arc_d_203:
  call void @bs_dec_rc(ptr %r541)
  br label %arc_s_204
arc_s_204:
  ret ptr %r537
if_e_201:
  br label %if_x_202
if_x_202:
  %r543 = load i64, ptr %r536
  %r544 = inttoptr i64 %r543 to ptr
  %r546 = load ptr, ptr %r27
  %r547 = call i8 @bs_str_eq(ptr %r546, ptr @.str_30)
  %r548 = icmp ne i8 %r547, 0
  store i1 %r548, ptr %r545
  br i1 %r548, label %sc_rhs_205, label %sc_end_206
sc_rhs_205:
  %r549 = load ptr, ptr %r17
  %r550 = call i8 @bs_str_eq(ptr %r549, ptr @.str_105)
  %r551 = icmp ne i8 %r550, 0
  store i1 %r551, ptr %r545
  br label %sc_end_206
sc_end_206:
  %r552 = load i1, ptr %r545
  store i64 0, ptr %r553
  br i1 %r552, label %if_t_207, label %if_e_208
if_t_207:
  %r554 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r555 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r555)
  %r556 = getelementptr inbounds i8, ptr %r554, i64 16
  store ptr %r555, ptr %r556
  call void @bs_inc_rc(ptr @.str_28)
  %r557 = getelementptr inbounds i8, ptr %r554, i64 24
  store ptr @.str_28, ptr %r557
  %r558 = load ptr, ptr %r5
  %r559 = icmp ne ptr %r558, %r554
  br i1 %r559, label %arc_d_210, label %arc_s_211
arc_d_210:
  call void @bs_dec_rc(ptr %r558)
  br label %arc_s_211
arc_s_211:
  ret ptr %r554
if_e_208:
  br label %if_x_209
if_x_209:
  %r560 = load i64, ptr %r553
  %r561 = inttoptr i64 %r560 to ptr
  %r563 = load ptr, ptr %r27
  %r564 = call i8 @bs_str_eq(ptr %r563, ptr @.str_30)
  %r565 = icmp ne i8 %r564, 0
  store i1 %r565, ptr %r562
  br i1 %r565, label %sc_rhs_212, label %sc_end_213
sc_rhs_212:
  %r566 = load ptr, ptr %r17
  %r567 = call i8 @bs_str_eq(ptr %r566, ptr @.str_106)
  %r568 = icmp ne i8 %r567, 0
  store i1 %r568, ptr %r562
  br label %sc_end_213
sc_end_213:
  %r569 = load i1, ptr %r562
  store i64 0, ptr %r570
  br i1 %r569, label %if_t_214, label %if_e_215
if_t_214:
  %r571 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r572 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r572)
  %r573 = getelementptr inbounds i8, ptr %r571, i64 16
  store ptr %r572, ptr %r573
  call void @bs_inc_rc(ptr @.str_76)
  %r574 = getelementptr inbounds i8, ptr %r571, i64 24
  store ptr @.str_76, ptr %r574
  %r575 = load ptr, ptr %r5
  %r576 = icmp ne ptr %r575, %r571
  br i1 %r576, label %arc_d_217, label %arc_s_218
arc_d_217:
  call void @bs_dec_rc(ptr %r575)
  br label %arc_s_218
arc_s_218:
  ret ptr %r571
if_e_215:
  br label %if_x_216
if_x_216:
  %r577 = load i64, ptr %r570
  %r578 = inttoptr i64 %r577 to ptr
  %r580 = load ptr, ptr %r27
  %r581 = call i8 @bs_str_eq(ptr %r580, ptr @.str_30)
  %r582 = icmp ne i8 %r581, 0
  store i1 %r582, ptr %r579
  br i1 %r582, label %sc_rhs_219, label %sc_end_220
sc_rhs_219:
  %r583 = load ptr, ptr %r17
  %r584 = call i8 @bs_str_eq(ptr %r583, ptr @.str_107)
  %r585 = icmp ne i8 %r584, 0
  store i1 %r585, ptr %r579
  br label %sc_end_220
sc_end_220:
  %r586 = load i1, ptr %r579
  store i64 0, ptr %r587
  br i1 %r586, label %if_t_221, label %if_e_222
if_t_221:
  %r588 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r589 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r589)
  %r590 = getelementptr inbounds i8, ptr %r588, i64 16
  store ptr %r589, ptr %r590
  call void @bs_inc_rc(ptr @.str_108)
  %r591 = getelementptr inbounds i8, ptr %r588, i64 24
  store ptr @.str_108, ptr %r591
  %r592 = load ptr, ptr %r5
  %r593 = icmp ne ptr %r592, %r588
  br i1 %r593, label %arc_d_224, label %arc_s_225
arc_d_224:
  call void @bs_dec_rc(ptr %r592)
  br label %arc_s_225
arc_s_225:
  ret ptr %r588
if_e_222:
  br label %if_x_223
if_x_223:
  %r594 = load i64, ptr %r587
  %r595 = inttoptr i64 %r594 to ptr
  %r597 = load ptr, ptr %r27
  %r598 = call i8 @bs_str_eq(ptr %r597, ptr @.str_30)
  %r599 = icmp ne i8 %r598, 0
  store i1 %r599, ptr %r596
  br i1 %r599, label %sc_rhs_226, label %sc_end_227
sc_rhs_226:
  %r600 = load ptr, ptr %r17
  %r601 = call i8 @bs_str_eq(ptr %r600, ptr @.str_109)
  %r602 = icmp ne i8 %r601, 0
  store i1 %r602, ptr %r596
  br label %sc_end_227
sc_end_227:
  %r603 = load i1, ptr %r596
  store i64 0, ptr %r604
  br i1 %r603, label %if_t_228, label %if_e_229
if_t_228:
  %r605 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r606 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r606)
  %r607 = getelementptr inbounds i8, ptr %r605, i64 16
  store ptr %r606, ptr %r607
  call void @bs_inc_rc(ptr @.str_110)
  %r608 = getelementptr inbounds i8, ptr %r605, i64 24
  store ptr @.str_110, ptr %r608
  %r609 = load ptr, ptr %r5
  %r610 = icmp ne ptr %r609, %r605
  br i1 %r610, label %arc_d_231, label %arc_s_232
arc_d_231:
  call void @bs_dec_rc(ptr %r609)
  br label %arc_s_232
arc_s_232:
  ret ptr %r605
if_e_229:
  br label %if_x_230
if_x_230:
  %r611 = load i64, ptr %r604
  %r612 = inttoptr i64 %r611 to ptr
  %r614 = load ptr, ptr %r27
  %r615 = call i8 @bs_str_eq(ptr %r614, ptr @.str_30)
  %r616 = icmp ne i8 %r615, 0
  store i1 %r616, ptr %r613
  br i1 %r616, label %sc_rhs_233, label %sc_end_234
sc_rhs_233:
  %r617 = load ptr, ptr %r17
  %r618 = call i8 @bs_str_eq(ptr %r617, ptr @.str_111)
  %r619 = icmp ne i8 %r618, 0
  store i1 %r619, ptr %r613
  br label %sc_end_234
sc_end_234:
  %r620 = load i1, ptr %r613
  store i64 0, ptr %r621
  br i1 %r620, label %if_t_235, label %if_e_236
if_t_235:
  %r622 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r623 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r623)
  %r624 = getelementptr inbounds i8, ptr %r622, i64 16
  store ptr %r623, ptr %r624
  call void @bs_inc_rc(ptr @.str_112)
  %r625 = getelementptr inbounds i8, ptr %r622, i64 24
  store ptr @.str_112, ptr %r625
  %r626 = load ptr, ptr %r5
  %r627 = icmp ne ptr %r626, %r622
  br i1 %r627, label %arc_d_238, label %arc_s_239
arc_d_238:
  call void @bs_dec_rc(ptr %r626)
  br label %arc_s_239
arc_s_239:
  ret ptr %r622
if_e_236:
  br label %if_x_237
if_x_237:
  %r628 = load i64, ptr %r621
  %r629 = inttoptr i64 %r628 to ptr
  %r631 = load ptr, ptr %r27
  %r632 = call i8 @bs_str_eq(ptr %r631, ptr @.str_33)
  %r633 = icmp ne i8 %r632, 0
  store i1 %r633, ptr %r630
  br i1 %r633, label %sc_rhs_240, label %sc_end_241
sc_rhs_240:
  %r634 = load ptr, ptr %r17
  %r635 = call i8 @bs_str_eq(ptr %r634, ptr @.str_113)
  %r636 = icmp ne i8 %r635, 0
  store i1 %r636, ptr %r630
  br label %sc_end_241
sc_end_241:
  %r637 = load i1, ptr %r630
  store i64 0, ptr %r638
  br i1 %r637, label %if_t_242, label %if_e_243
if_t_242:
  %r639 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r640 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r640)
  %r641 = getelementptr inbounds i8, ptr %r639, i64 16
  store ptr %r640, ptr %r641
  call void @bs_inc_rc(ptr @.str_114)
  %r642 = getelementptr inbounds i8, ptr %r639, i64 24
  store ptr @.str_114, ptr %r642
  %r643 = load ptr, ptr %r5
  %r644 = icmp ne ptr %r643, %r639
  br i1 %r644, label %arc_d_245, label %arc_s_246
arc_d_245:
  call void @bs_dec_rc(ptr %r643)
  br label %arc_s_246
arc_s_246:
  ret ptr %r639
if_e_243:
  br label %if_x_244
if_x_244:
  %r645 = load i64, ptr %r638
  %r646 = inttoptr i64 %r645 to ptr
  %r648 = load ptr, ptr %r27
  %r649 = call i8 @bs_str_eq(ptr %r648, ptr @.str_115)
  %r650 = icmp ne i8 %r649, 0
  store i1 %r650, ptr %r647
  br i1 %r650, label %sc_rhs_247, label %sc_end_248
sc_rhs_247:
  %r651 = load ptr, ptr %r17
  %r652 = call i8 @bs_str_eq(ptr %r651, ptr @.str_113)
  %r653 = icmp ne i8 %r652, 0
  store i1 %r653, ptr %r647
  br label %sc_end_248
sc_end_248:
  %r654 = load i1, ptr %r647
  store i64 0, ptr %r655
  br i1 %r654, label %if_t_249, label %if_e_250
if_t_249:
  %r656 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r657 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r657)
  %r658 = getelementptr inbounds i8, ptr %r656, i64 16
  store ptr %r657, ptr %r658
  call void @bs_inc_rc(ptr @.str_115)
  %r659 = getelementptr inbounds i8, ptr %r656, i64 24
  store ptr @.str_115, ptr %r659
  %r660 = load ptr, ptr %r5
  %r661 = icmp ne ptr %r660, %r656
  br i1 %r661, label %arc_d_252, label %arc_s_253
arc_d_252:
  call void @bs_dec_rc(ptr %r660)
  br label %arc_s_253
arc_s_253:
  ret ptr %r656
if_e_250:
  br label %if_x_251
if_x_251:
  %r662 = load i64, ptr %r655
  %r663 = inttoptr i64 %r662 to ptr
  %r665 = load ptr, ptr %r27
  %r666 = call i8 @bs_str_eq(ptr %r665, ptr @.str_116)
  %r667 = icmp ne i8 %r666, 0
  store i1 %r667, ptr %r664
  br i1 %r667, label %sc_rhs_254, label %sc_end_255
sc_rhs_254:
  %r668 = load ptr, ptr %r17
  %r669 = call i8 @bs_str_eq(ptr %r668, ptr @.str_117)
  %r670 = icmp ne i8 %r669, 0
  store i1 %r670, ptr %r664
  br label %sc_end_255
sc_end_255:
  %r671 = load i1, ptr %r664
  store i64 0, ptr %r672
  br i1 %r671, label %if_t_256, label %if_e_257
if_t_256:
  %r673 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r674 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r674)
  %r675 = getelementptr inbounds i8, ptr %r673, i64 16
  store ptr %r674, ptr %r675
  call void @bs_inc_rc(ptr @.str_118)
  %r676 = getelementptr inbounds i8, ptr %r673, i64 24
  store ptr @.str_118, ptr %r676
  %r677 = load ptr, ptr %r5
  %r678 = icmp ne ptr %r677, %r673
  br i1 %r678, label %arc_d_259, label %arc_s_260
arc_d_259:
  call void @bs_dec_rc(ptr %r677)
  br label %arc_s_260
arc_s_260:
  ret ptr %r673
if_e_257:
  br label %if_x_258
if_x_258:
  %r679 = load i64, ptr %r672
  %r680 = inttoptr i64 %r679 to ptr
  %r681 = load ptr, ptr %r27
  %r682 = call i8 @bs_str_eq(ptr %r681, ptr @.str_34)
  %r683 = icmp ne i8 %r682, 0
  store i64 0, ptr %r684
  br i1 %r683, label %if_t_261, label %if_e_262
if_t_261:
  %r685 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r686 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r686)
  %r687 = getelementptr inbounds i8, ptr %r685, i64 16
  store ptr %r686, ptr %r687
  call void @bs_inc_rc(ptr @.str_34)
  %r688 = getelementptr inbounds i8, ptr %r685, i64 24
  store ptr @.str_34, ptr %r688
  %r689 = load ptr, ptr %r5
  %r690 = icmp ne ptr %r689, %r685
  br i1 %r690, label %arc_d_264, label %arc_s_265
arc_d_264:
  call void @bs_dec_rc(ptr %r689)
  br label %arc_s_265
arc_s_265:
  ret ptr %r685
if_e_262:
  br label %if_x_263
if_x_263:
  %r691 = load i64, ptr %r684
  %r692 = inttoptr i64 %r691 to ptr
  %r693 = load ptr, ptr %r27
  %r694 = call i8 @bs_str_eq(ptr %r693, ptr @.str_35)
  %r695 = icmp ne i8 %r694, 0
  store i64 0, ptr %r696
  br i1 %r695, label %if_t_266, label %if_e_267
if_t_266:
  %r697 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r698 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r698)
  %r699 = getelementptr inbounds i8, ptr %r697, i64 16
  store ptr %r698, ptr %r699
  call void @bs_inc_rc(ptr @.str_35)
  %r700 = getelementptr inbounds i8, ptr %r697, i64 24
  store ptr @.str_35, ptr %r700
  %r701 = load ptr, ptr %r5
  %r702 = icmp ne ptr %r701, %r697
  br i1 %r702, label %arc_d_269, label %arc_s_270
arc_d_269:
  call void @bs_dec_rc(ptr %r701)
  br label %arc_s_270
arc_s_270:
  ret ptr %r697
if_e_267:
  br label %if_x_268
if_x_268:
  %r703 = load i64, ptr %r696
  %r704 = inttoptr i64 %r703 to ptr
  %r705 = load ptr, ptr %r27
  %r706 = call i8 @bs_str_eq(ptr %r705, ptr @.str_36)
  %r707 = icmp ne i8 %r706, 0
  store i64 0, ptr %r708
  br i1 %r707, label %if_t_271, label %if_e_272
if_t_271:
  %r709 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r710 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r710)
  %r711 = getelementptr inbounds i8, ptr %r709, i64 16
  store ptr %r710, ptr %r711
  call void @bs_inc_rc(ptr @.str_36)
  %r712 = getelementptr inbounds i8, ptr %r709, i64 24
  store ptr @.str_36, ptr %r712
  %r713 = load ptr, ptr %r5
  %r714 = icmp ne ptr %r713, %r709
  br i1 %r714, label %arc_d_274, label %arc_s_275
arc_d_274:
  call void @bs_dec_rc(ptr %r713)
  br label %arc_s_275
arc_s_275:
  ret ptr %r709
if_e_272:
  br label %if_x_273
if_x_273:
  %r715 = load i64, ptr %r708
  %r716 = inttoptr i64 %r715 to ptr
  %r717 = load ptr, ptr %r27
  %r718 = call i8 @bs_str_eq(ptr %r717, ptr @.str_119)
  %r719 = icmp ne i8 %r718, 0
  store i64 0, ptr %r720
  br i1 %r719, label %if_t_276, label %if_e_277
if_t_276:
  %r721 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r722 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r722)
  %r723 = getelementptr inbounds i8, ptr %r721, i64 16
  store ptr %r722, ptr %r723
  call void @bs_inc_rc(ptr @.str_119)
  %r724 = getelementptr inbounds i8, ptr %r721, i64 24
  store ptr @.str_119, ptr %r724
  %r725 = load ptr, ptr %r5
  %r726 = icmp ne ptr %r725, %r721
  br i1 %r726, label %arc_d_279, label %arc_s_280
arc_d_279:
  call void @bs_dec_rc(ptr %r725)
  br label %arc_s_280
arc_s_280:
  ret ptr %r721
if_e_277:
  br label %if_x_278
if_x_278:
  %r727 = load i64, ptr %r720
  %r728 = inttoptr i64 %r727 to ptr
  %r729 = load ptr, ptr %r27
  %r730 = call i8 @bs_str_eq(ptr %r729, ptr @.str_120)
  %r731 = icmp ne i8 %r730, 0
  store i64 0, ptr %r732
  br i1 %r731, label %if_t_281, label %if_e_282
if_t_281:
  %r733 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r734 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r734)
  %r735 = getelementptr inbounds i8, ptr %r733, i64 16
  store ptr %r734, ptr %r735
  call void @bs_inc_rc(ptr @.str_120)
  %r736 = getelementptr inbounds i8, ptr %r733, i64 24
  store ptr @.str_120, ptr %r736
  %r737 = load ptr, ptr %r5
  %r738 = icmp ne ptr %r737, %r733
  br i1 %r738, label %arc_d_284, label %arc_s_285
arc_d_284:
  call void @bs_dec_rc(ptr %r737)
  br label %arc_s_285
arc_s_285:
  ret ptr %r733
if_e_282:
  br label %if_x_283
if_x_283:
  %r739 = load i64, ptr %r732
  %r740 = inttoptr i64 %r739 to ptr
  %r741 = load ptr, ptr %r27
  %r742 = call i8 @bs_str_eq(ptr %r741, ptr @.str_121)
  %r743 = icmp ne i8 %r742, 0
  store i64 0, ptr %r744
  br i1 %r743, label %if_t_286, label %if_e_287
if_t_286:
  %r745 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r746 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r746)
  %r747 = getelementptr inbounds i8, ptr %r745, i64 16
  store ptr %r746, ptr %r747
  call void @bs_inc_rc(ptr @.str_121)
  %r748 = getelementptr inbounds i8, ptr %r745, i64 24
  store ptr @.str_121, ptr %r748
  %r749 = load ptr, ptr %r5
  %r750 = icmp ne ptr %r749, %r745
  br i1 %r750, label %arc_d_289, label %arc_s_290
arc_d_289:
  call void @bs_dec_rc(ptr %r749)
  br label %arc_s_290
arc_s_290:
  ret ptr %r745
if_e_287:
  br label %if_x_288
if_x_288:
  %r751 = load i64, ptr %r744
  %r752 = inttoptr i64 %r751 to ptr
  %r754 = load ptr, ptr %r27
  %r755 = call i8 @bs_str_eq(ptr %r754, ptr @.str_122)
  %r756 = icmp ne i8 %r755, 0
  store i1 %r756, ptr %r753
  br i1 %r756, label %sc_rhs_291, label %sc_end_292
sc_rhs_291:
  %r758 = load ptr, ptr %r17
  %r759 = call i8 @bs_str_eq(ptr %r758, ptr @.str_123)
  %r760 = icmp ne i8 %r759, 0
  store i1 %r760, ptr %r757
  br i1 %r760, label %sc_end_294, label %sc_rhs_293
sc_rhs_293:
  %r761 = load ptr, ptr %r17
  %r762 = call i8 @bs_str_eq(ptr %r761, ptr @.str_124)
  %r763 = icmp ne i8 %r762, 0
  store i1 %r763, ptr %r757
  br label %sc_end_294
sc_end_294:
  %r764 = load i1, ptr %r757
  store i1 %r764, ptr %r753
  br label %sc_end_292
sc_end_292:
  %r765 = load i1, ptr %r753
  store i64 0, ptr %r766
  br i1 %r765, label %if_t_295, label %if_e_296
if_t_295:
  %r767 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r768 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r768)
  %r769 = getelementptr inbounds i8, ptr %r767, i64 16
  store ptr %r768, ptr %r769
  call void @bs_inc_rc(ptr @.str_6)
  %r770 = getelementptr inbounds i8, ptr %r767, i64 24
  store ptr @.str_6, ptr %r770
  %r771 = load ptr, ptr %r5
  %r772 = icmp ne ptr %r771, %r767
  br i1 %r772, label %arc_d_298, label %arc_s_299
arc_d_298:
  call void @bs_dec_rc(ptr %r771)
  br label %arc_s_299
arc_s_299:
  ret ptr %r767
if_e_296:
  br label %if_x_297
if_x_297:
  %r773 = load i64, ptr %r766
  %r774 = inttoptr i64 %r773 to ptr
  %r776 = load ptr, ptr %r27
  %r777 = call i8 @bs_str_eq(ptr %r776, ptr @.str_122)
  %r778 = icmp ne i8 %r777, 0
  store i1 %r778, ptr %r775
  br i1 %r778, label %sc_rhs_300, label %sc_end_301
sc_rhs_300:
  %r779 = load ptr, ptr %r17
  %r780 = call i8 @bs_str_eq(ptr %r779, ptr @.str_125)
  %r781 = icmp ne i8 %r780, 0
  store i1 %r781, ptr %r775
  br label %sc_end_301
sc_end_301:
  %r782 = load i1, ptr %r775
  store i64 0, ptr %r783
  br i1 %r782, label %if_t_302, label %if_e_303
if_t_302:
  %r784 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r785 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r785)
  %r786 = getelementptr inbounds i8, ptr %r784, i64 16
  store ptr %r785, ptr %r786
  call void @bs_inc_rc(ptr @.str_26)
  %r787 = getelementptr inbounds i8, ptr %r784, i64 24
  store ptr @.str_26, ptr %r787
  %r788 = load ptr, ptr %r5
  %r789 = icmp ne ptr %r788, %r784
  br i1 %r789, label %arc_d_305, label %arc_s_306
arc_d_305:
  call void @bs_dec_rc(ptr %r788)
  br label %arc_s_306
arc_s_306:
  ret ptr %r784
if_e_303:
  br label %if_x_304
if_x_304:
  %r790 = load i64, ptr %r783
  %r791 = inttoptr i64 %r790 to ptr
  %r793 = load ptr, ptr %r27
  %r794 = call i8 @bs_str_eq(ptr %r793, ptr @.str_122)
  %r795 = icmp ne i8 %r794, 0
  store i1 %r795, ptr %r792
  br i1 %r795, label %sc_rhs_307, label %sc_end_308
sc_rhs_307:
  %r796 = load ptr, ptr %r17
  %r797 = call i8 @bs_str_eq(ptr %r796, ptr @.str_126)
  %r798 = icmp ne i8 %r797, 0
  store i1 %r798, ptr %r792
  br label %sc_end_308
sc_end_308:
  %r799 = load i1, ptr %r792
  store i64 0, ptr %r800
  br i1 %r799, label %if_t_309, label %if_e_310
if_t_309:
  %r801 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r802 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r802)
  %r803 = getelementptr inbounds i8, ptr %r801, i64 16
  store ptr %r802, ptr %r803
  call void @bs_inc_rc(ptr @.str_29)
  %r804 = getelementptr inbounds i8, ptr %r801, i64 24
  store ptr @.str_29, ptr %r804
  %r805 = load ptr, ptr %r5
  %r806 = icmp ne ptr %r805, %r801
  br i1 %r806, label %arc_d_312, label %arc_s_313
arc_d_312:
  call void @bs_dec_rc(ptr %r805)
  br label %arc_s_313
arc_s_313:
  ret ptr %r801
if_e_310:
  br label %if_x_311
if_x_311:
  %r807 = load i64, ptr %r800
  %r808 = inttoptr i64 %r807 to ptr
  %r810 = load ptr, ptr %r27
  %r811 = call i8 @bs_str_eq(ptr %r810, ptr @.str_122)
  %r812 = icmp ne i8 %r811, 0
  store i1 %r812, ptr %r809
  br i1 %r812, label %sc_rhs_314, label %sc_end_315
sc_rhs_314:
  %r813 = load ptr, ptr %r17
  %r814 = call i8 @bs_str_eq(ptr %r813, ptr @.str_127)
  %r815 = icmp ne i8 %r814, 0
  store i1 %r815, ptr %r809
  br label %sc_end_315
sc_end_315:
  %r816 = load i1, ptr %r809
  store i64 0, ptr %r817
  br i1 %r816, label %if_t_316, label %if_e_317
if_t_316:
  %r818 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r819 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r819)
  %r820 = getelementptr inbounds i8, ptr %r818, i64 16
  store ptr %r819, ptr %r820
  call void @bs_inc_rc(ptr @.str_34)
  %r821 = getelementptr inbounds i8, ptr %r818, i64 24
  store ptr @.str_34, ptr %r821
  %r822 = load ptr, ptr %r5
  %r823 = icmp ne ptr %r822, %r818
  br i1 %r823, label %arc_d_319, label %arc_s_320
arc_d_319:
  call void @bs_dec_rc(ptr %r822)
  br label %arc_s_320
arc_s_320:
  ret ptr %r818
if_e_317:
  br label %if_x_318
if_x_318:
  %r824 = load i64, ptr %r817
  %r825 = inttoptr i64 %r824 to ptr
  %r827 = load ptr, ptr %r27
  %r828 = call i8 @bs_str_eq(ptr %r827, ptr @.str_116)
  %r829 = icmp ne i8 %r828, 0
  store i1 %r829, ptr %r826
  br i1 %r829, label %sc_rhs_321, label %sc_end_322
sc_rhs_321:
  %r830 = load ptr, ptr %r17
  %r831 = call i8 @bs_str_eq(ptr %r830, ptr @.str_128)
  %r832 = icmp ne i8 %r831, 0
  store i1 %r832, ptr %r826
  br label %sc_end_322
sc_end_322:
  %r833 = load i1, ptr %r826
  store i64 0, ptr %r834
  br i1 %r833, label %if_t_323, label %if_e_324
if_t_323:
  %r835 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r836 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r836)
  %r837 = getelementptr inbounds i8, ptr %r835, i64 16
  store ptr %r836, ptr %r837
  call void @bs_inc_rc(ptr @.str_26)
  %r838 = getelementptr inbounds i8, ptr %r835, i64 24
  store ptr @.str_26, ptr %r838
  %r839 = load ptr, ptr %r5
  %r840 = icmp ne ptr %r839, %r835
  br i1 %r840, label %arc_d_326, label %arc_s_327
arc_d_326:
  call void @bs_dec_rc(ptr %r839)
  br label %arc_s_327
arc_s_327:
  ret ptr %r835
if_e_324:
  br label %if_x_325
if_x_325:
  %r841 = load i64, ptr %r834
  %r842 = inttoptr i64 %r841 to ptr
  %r844 = load ptr, ptr %r27
  %r845 = call i8 @bs_str_eq(ptr %r844, ptr @.str_129)
  %r846 = icmp ne i8 %r845, 0
  store i1 %r846, ptr %r843
  br i1 %r846, label %sc_rhs_328, label %sc_end_329
sc_rhs_328:
  %r847 = load ptr, ptr %r17
  %r848 = call i8 @bs_str_eq(ptr %r847, ptr @.str_113)
  %r849 = icmp ne i8 %r848, 0
  store i1 %r849, ptr %r843
  br label %sc_end_329
sc_end_329:
  %r850 = load i1, ptr %r843
  store i64 0, ptr %r851
  br i1 %r850, label %if_t_330, label %if_e_331
if_t_330:
  %r852 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r853 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r853)
  %r854 = getelementptr inbounds i8, ptr %r852, i64 16
  store ptr %r853, ptr %r854
  call void @bs_inc_rc(ptr @.str_130)
  %r855 = getelementptr inbounds i8, ptr %r852, i64 24
  store ptr @.str_130, ptr %r855
  %r856 = load ptr, ptr %r5
  %r857 = icmp ne ptr %r856, %r852
  br i1 %r857, label %arc_d_333, label %arc_s_334
arc_d_333:
  call void @bs_dec_rc(ptr %r856)
  br label %arc_s_334
arc_s_334:
  ret ptr %r852
if_e_331:
  br label %if_x_332
if_x_332:
  %r858 = load i64, ptr %r851
  %r859 = inttoptr i64 %r858 to ptr
  %r861 = load ptr, ptr %r27
  %r862 = call i8 @bs_str_eq(ptr %r861, ptr @.str_131)
  %r863 = icmp ne i8 %r862, 0
  store i1 %r863, ptr %r860
  br i1 %r863, label %sc_rhs_335, label %sc_end_336
sc_rhs_335:
  %r864 = load ptr, ptr %r17
  %r865 = call i8 @bs_str_eq(ptr %r864, ptr @.str_132)
  %r866 = icmp ne i8 %r865, 0
  store i1 %r866, ptr %r860
  br label %sc_end_336
sc_end_336:
  %r867 = load i1, ptr %r860
  store i64 0, ptr %r868
  br i1 %r867, label %if_t_337, label %if_e_338
if_t_337:
  %r869 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r870 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r870)
  %r871 = getelementptr inbounds i8, ptr %r869, i64 16
  store ptr %r870, ptr %r871
  call void @bs_inc_rc(ptr @.str_133)
  %r872 = getelementptr inbounds i8, ptr %r869, i64 24
  store ptr @.str_133, ptr %r872
  %r873 = load ptr, ptr %r5
  %r874 = icmp ne ptr %r873, %r869
  br i1 %r874, label %arc_d_340, label %arc_s_341
arc_d_340:
  call void @bs_dec_rc(ptr %r873)
  br label %arc_s_341
arc_s_341:
  ret ptr %r869
if_e_338:
  br label %if_x_339
if_x_339:
  %r875 = load i64, ptr %r868
  %r876 = inttoptr i64 %r875 to ptr
  %r878 = load ptr, ptr %r27
  %r879 = call i8 @bs_str_eq(ptr %r878, ptr @.str_131)
  %r880 = icmp ne i8 %r879, 0
  store i1 %r880, ptr %r877
  br i1 %r880, label %sc_rhs_342, label %sc_end_343
sc_rhs_342:
  %r881 = load ptr, ptr %r17
  %r882 = call i8 @bs_str_eq(ptr %r881, ptr @.str_134)
  %r883 = icmp ne i8 %r882, 0
  store i1 %r883, ptr %r877
  br label %sc_end_343
sc_end_343:
  %r884 = load i1, ptr %r877
  store i64 0, ptr %r885
  br i1 %r884, label %if_t_344, label %if_e_345
if_t_344:
  %r886 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r887 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r887)
  %r888 = getelementptr inbounds i8, ptr %r886, i64 16
  store ptr %r887, ptr %r888
  call void @bs_inc_rc(ptr @.str_9)
  %r889 = getelementptr inbounds i8, ptr %r886, i64 24
  store ptr @.str_9, ptr %r889
  %r890 = load ptr, ptr %r5
  %r891 = icmp ne ptr %r890, %r886
  br i1 %r891, label %arc_d_347, label %arc_s_348
arc_d_347:
  call void @bs_dec_rc(ptr %r890)
  br label %arc_s_348
arc_s_348:
  ret ptr %r886
if_e_345:
  br label %if_x_346
if_x_346:
  %r892 = load i64, ptr %r885
  %r893 = inttoptr i64 %r892 to ptr
  %r895 = load ptr, ptr %r27
  %r896 = call i8 @bs_str_eq(ptr %r895, ptr @.str_131)
  %r897 = icmp ne i8 %r896, 0
  store i1 %r897, ptr %r894
  br i1 %r897, label %sc_rhs_349, label %sc_end_350
sc_rhs_349:
  %r898 = load ptr, ptr %r17
  %r899 = call i8 @bs_str_eq(ptr %r898, ptr @.str_135)
  %r900 = icmp ne i8 %r899, 0
  store i1 %r900, ptr %r894
  br label %sc_end_350
sc_end_350:
  %r901 = load i1, ptr %r894
  store i64 0, ptr %r902
  br i1 %r901, label %if_t_351, label %if_e_352
if_t_351:
  %r903 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r904 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r904)
  %r905 = getelementptr inbounds i8, ptr %r903, i64 16
  store ptr %r904, ptr %r905
  call void @bs_inc_rc(ptr @.str_6)
  %r906 = getelementptr inbounds i8, ptr %r903, i64 24
  store ptr @.str_6, ptr %r906
  %r907 = load ptr, ptr %r5
  %r908 = icmp ne ptr %r907, %r903
  br i1 %r908, label %arc_d_354, label %arc_s_355
arc_d_354:
  call void @bs_dec_rc(ptr %r907)
  br label %arc_s_355
arc_s_355:
  ret ptr %r903
if_e_352:
  br label %if_x_353
if_x_353:
  %r909 = load i64, ptr %r902
  %r910 = inttoptr i64 %r909 to ptr
  %r912 = load ptr, ptr %r17
  %r913 = call i8 @bs_str_eq(ptr %r912, ptr @.str_136)
  %r914 = icmp ne i8 %r913, 0
  store i1 %r914, ptr %r911
  br i1 %r914, label %sc_rhs_356, label %sc_end_357
sc_rhs_356:
  %r915 = load ptr, ptr %r5
  %r916 = getelementptr inbounds i8, ptr %r915, i64 88
  %r917 = load ptr, ptr %r916
  %r918 = load ptr, ptr %r27
  %r919 = call i8 @bs_map_has(ptr %r917, ptr %r918)
  %r920 = icmp ne i8 %r919, 0
  store i1 %r920, ptr %r911
  br label %sc_end_357
sc_end_357:
  %r921 = load i1, ptr %r911
  store i64 0, ptr %r922
  br i1 %r921, label %if_t_358, label %if_e_359
if_t_358:
  %r923 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r924 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r924)
  %r925 = getelementptr inbounds i8, ptr %r923, i64 16
  store ptr %r924, ptr %r925
  %r926 = load ptr, ptr %r27
  %r927 = call ptr @bs_str_concat(ptr @.str_11, ptr %r926)
  %r928 = call ptr @bs_str_concat(ptr %r927, ptr @.str_16)
  call void @bs_inc_rc(ptr %r928)
  %r929 = getelementptr inbounds i8, ptr %r923, i64 24
  store ptr %r928, ptr %r929
  %r930 = load ptr, ptr %r5
  %r931 = icmp ne ptr %r930, %r923
  br i1 %r931, label %arc_d_361, label %arc_s_362
arc_d_361:
  call void @bs_dec_rc(ptr %r930)
  br label %arc_s_362
arc_s_362:
  ret ptr %r923
if_e_359:
  br label %if_x_360
if_x_360:
  %r932 = load i64, ptr %r922
  %r933 = inttoptr i64 %r932 to ptr
  %r935 = load ptr, ptr %r27
  %r936 = call i8 @bs_str_eq(ptr %r935, ptr @.str_101)
  %r937 = icmp ne i8 %r936, 0
  store i1 %r937, ptr %r934
  br i1 %r937, label %sc_rhs_363, label %sc_end_364
sc_rhs_363:
  %r940 = load ptr, ptr %r17
  %r941 = call i8 @bs_str_eq(ptr %r940, ptr @.str_137)
  %r942 = icmp ne i8 %r941, 0
  store i1 %r942, ptr %r939
  br i1 %r942, label %sc_end_366, label %sc_rhs_365
sc_rhs_365:
  %r943 = load ptr, ptr %r17
  %r944 = call i8 @bs_str_eq(ptr %r943, ptr @.str_138)
  %r945 = icmp ne i8 %r944, 0
  store i1 %r945, ptr %r939
  br label %sc_end_366
sc_end_366:
  %r946 = load i1, ptr %r939
  store i1 %r946, ptr %r938
  br i1 %r946, label %sc_end_368, label %sc_rhs_367
sc_rhs_367:
  %r947 = load ptr, ptr %r17
  %r948 = call i8 @bs_str_eq(ptr %r947, ptr @.str_139)
  %r949 = icmp ne i8 %r948, 0
  store i1 %r949, ptr %r938
  br label %sc_end_368
sc_end_368:
  %r950 = load i1, ptr %r938
  store i1 %r950, ptr %r934
  br label %sc_end_364
sc_end_364:
  %r951 = load i1, ptr %r934
  store i64 0, ptr %r952
  br i1 %r951, label %if_t_369, label %if_e_370
if_t_369:
  %r953 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r954 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r954)
  %r955 = getelementptr inbounds i8, ptr %r953, i64 16
  store ptr %r954, ptr %r955
  call void @bs_inc_rc(ptr @.str_26)
  %r956 = getelementptr inbounds i8, ptr %r953, i64 24
  store ptr @.str_26, ptr %r956
  %r957 = load ptr, ptr %r5
  %r958 = icmp ne ptr %r957, %r953
  br i1 %r958, label %arc_d_372, label %arc_s_373
arc_d_372:
  call void @bs_dec_rc(ptr %r957)
  br label %arc_s_373
arc_s_373:
  ret ptr %r953
if_e_370:
  br label %if_x_371
if_x_371:
  %r959 = load i64, ptr %r952
  %r960 = inttoptr i64 %r959 to ptr
  %r962 = load ptr, ptr %r27
  %r963 = call i8 @bs_str_eq(ptr %r962, ptr @.str_101)
  %r964 = icmp ne i8 %r963, 0
  store i1 %r964, ptr %r961
  br i1 %r964, label %sc_rhs_374, label %sc_end_375
sc_rhs_374:
  %r965 = load ptr, ptr %r17
  %r966 = call i8 @bs_str_eq(ptr %r965, ptr @.str_140)
  %r967 = icmp ne i8 %r966, 0
  store i1 %r967, ptr %r961
  br label %sc_end_375
sc_end_375:
  %r968 = load i1, ptr %r961
  store i64 0, ptr %r969
  br i1 %r968, label %if_t_376, label %if_e_377
if_t_376:
  %r970 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r971 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r971)
  %r972 = getelementptr inbounds i8, ptr %r970, i64 16
  store ptr %r971, ptr %r972
  call void @bs_inc_rc(ptr @.str_6)
  %r973 = getelementptr inbounds i8, ptr %r970, i64 24
  store ptr @.str_6, ptr %r973
  %r974 = load ptr, ptr %r5
  %r975 = icmp ne ptr %r974, %r970
  br i1 %r975, label %arc_d_379, label %arc_s_380
arc_d_379:
  call void @bs_dec_rc(ptr %r974)
  br label %arc_s_380
arc_s_380:
  ret ptr %r970
if_e_377:
  br label %if_x_378
if_x_378:
  %r976 = load i64, ptr %r969
  %r977 = inttoptr i64 %r976 to ptr
  %r979 = load ptr, ptr %r27
  %r980 = call i8 @bs_str_eq(ptr %r979, ptr @.str_18)
  %r981 = icmp ne i8 %r980, 0
  store i1 %r981, ptr %r978
  br i1 %r981, label %sc_rhs_381, label %sc_end_382
sc_rhs_381:
  %r982 = load ptr, ptr %r17
  %r983 = call i8 @bs_str_eq(ptr %r982, ptr @.str_141)
  %r984 = icmp ne i8 %r983, 0
  store i1 %r984, ptr %r978
  br label %sc_end_382
sc_end_382:
  %r985 = load i1, ptr %r978
  store i64 0, ptr %r986
  br i1 %r985, label %if_t_383, label %if_e_384
if_t_383:
  %r987 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r988 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r988)
  %r989 = getelementptr inbounds i8, ptr %r987, i64 16
  store ptr %r988, ptr %r989
  call void @bs_inc_rc(ptr @.str_142)
  %r990 = getelementptr inbounds i8, ptr %r987, i64 24
  store ptr @.str_142, ptr %r990
  %r991 = load ptr, ptr %r5
  %r992 = icmp ne ptr %r991, %r987
  br i1 %r992, label %arc_d_386, label %arc_s_387
arc_d_386:
  call void @bs_dec_rc(ptr %r991)
  br label %arc_s_387
arc_s_387:
  ret ptr %r987
if_e_384:
  br label %if_x_385
if_x_385:
  %r993 = load i64, ptr %r986
  %r994 = inttoptr i64 %r993 to ptr
  %r995 = load ptr, ptr %r27
  %r996 = call i8 @bs_str_eq(ptr %r995, ptr @.str_31)
  %r997 = icmp ne i8 %r996, 0
  store i64 0, ptr %r998
  br i1 %r997, label %if_t_388, label %if_e_389
if_t_388:
  %r999 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1000 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1000)
  %r1001 = getelementptr inbounds i8, ptr %r999, i64 16
  store ptr %r1000, ptr %r1001
  call void @bs_inc_rc(ptr @.str_27)
  %r1002 = getelementptr inbounds i8, ptr %r999, i64 24
  store ptr @.str_27, ptr %r1002
  %r1003 = load ptr, ptr %r5
  %r1004 = icmp ne ptr %r1003, %r999
  br i1 %r1004, label %arc_d_391, label %arc_s_392
arc_d_391:
  call void @bs_dec_rc(ptr %r1003)
  br label %arc_s_392
arc_s_392:
  ret ptr %r999
if_e_389:
  br label %if_x_390
if_x_390:
  %r1005 = load i64, ptr %r998
  %r1006 = inttoptr i64 %r1005 to ptr
  %r1007 = load ptr, ptr %r27
  %r1008 = call ptr @bs_str_concat(ptr %r1007, ptr @.str_47)
  %r1009 = load ptr, ptr %r17
  %r1010 = call ptr @bs_str_concat(ptr %r1008, ptr %r1009)
  store ptr %r1010, ptr %r1011
  %r1012 = load ptr, ptr %r5
  %r1013 = getelementptr inbounds i8, ptr %r1012, i64 96
  %r1014 = load ptr, ptr %r1013
  %r1015 = load ptr, ptr %r1011
  %r1016 = call i8 @bs_map_has(ptr %r1014, ptr %r1015)
  %r1017 = icmp ne i8 %r1016, 0
  store i64 0, ptr %r1018
  br i1 %r1017, label %if_t_393, label %if_e_394
if_t_393:
  %r1019 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1020 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1020)
  %r1021 = getelementptr inbounds i8, ptr %r1019, i64 16
  store ptr %r1020, ptr %r1021
  %r1022 = load ptr, ptr %r5
  %r1023 = getelementptr inbounds i8, ptr %r1022, i64 96
  %r1024 = load ptr, ptr %r1023
  %r1025 = load ptr, ptr %r1011
  %r1026 = call ptr @bs_map_get(ptr %r1024, ptr %r1025)
  %r1027 = getelementptr inbounds i8, ptr %r1026, i64 16
  %r1028 = load i64, ptr %r1027
  %r1029 = icmp eq i64 %r1028, 0
  br i1 %r1029, label %coal_fb_396, label %coal_ok_397
coal_fb_396:
  %r1031 = load ptr, ptr %r27
  store ptr %r1031, ptr %r1030
  br label %coal_end_398
coal_ok_397:
  %r1032 = getelementptr inbounds i8, ptr %r1026, i64 24
  %r1033 = load i64, ptr %r1032
  %r1034 = inttoptr i64 %r1033 to ptr
  store ptr %r1034, ptr %r1030
  br label %coal_end_398
coal_end_398:
  %r1035 = load ptr, ptr %r1030
  call void @bs_inc_rc(ptr %r1035)
  %r1036 = getelementptr inbounds i8, ptr %r1019, i64 24
  store ptr %r1035, ptr %r1036
  %r1037 = load ptr, ptr %r5
  %r1038 = icmp ne ptr %r1037, %r1019
  br i1 %r1038, label %arc_d_399, label %arc_s_400
arc_d_399:
  call void @bs_dec_rc(ptr %r1037)
  br label %arc_s_400
arc_s_400:
  ret ptr %r1019
if_e_394:
  br label %if_x_395
if_x_395:
  %r1039 = load i64, ptr %r1018
  %r1040 = inttoptr i64 %r1039 to ptr
  call void @bs_inc_rc(ptr %r1040)
  %r1041 = ptrtoint ptr %r1040 to i64
  store i64 %r1041, ptr %r29
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r1042 = load i64, ptr %r29
  %r1043 = inttoptr i64 %r1042 to ptr
  %r1044 = ptrtoint ptr %r1043 to i64
  store i64 %r1044, ptr %r21
  br label %m_end_7
m_next_9:
  store i64 0, ptr %r1045
  br i1 true, label %if_t_401, label %if_e_402
if_t_401:
  store i64 0, ptr %r1045
  br label %if_x_403
if_e_402:
  br label %if_x_403
if_x_403:
  %r1046 = load i64, ptr %r1045
  store i64 %r1046, ptr %r21
  br label %m_end_7
m_end_7:
  %r1047 = load i64, ptr %r21
  %r1048 = inttoptr i64 %r1047 to ptr
  %r1049 = load ptr, ptr %r5
  %r1050 = load ptr, ptr %r13
  %r1051 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1049, ptr %r1050)
  store ptr %r1051, ptr %r1052
  %r1053 = load ptr, ptr %r1052
  %r1054 = getelementptr inbounds i8, ptr %r1053, i64 16
  %r1055 = load ptr, ptr %r1054
  call void @bs_inc_rc(ptr %r1055)
  store ptr %r1055, ptr %r5
  %r1056 = load ptr, ptr %r3
  %r1057 = getelementptr inbounds i8, ptr %r1056, i64 12
  %r1058 = load i32, ptr %r1057
  %r1059 = zext i32 %r1058 to i64
  %r1060 = getelementptr inbounds i8, ptr %r1056, i64 24
  %r1061 = load ptr, ptr %r1060
  store i64 0, ptr %r1062
  br label %f_c_404
f_c_404:
  %r1064 = load i64, ptr %r1062
  %r1065 = icmp slt i64 %r1064, %r1059
  br i1 %r1065, label %f_b_405, label %f_e_407
f_b_405:
  %r1066 = getelementptr inbounds i64, ptr %r1061, i64 %r1064
  %r1067 = load i64, ptr %r1066
  %r1068 = inttoptr i64 %r1067 to ptr
  store ptr %r1068, ptr %r1063
  %r1069 = load ptr, ptr %r5
  %r1070 = load ptr, ptr %r1063
  %r1071 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1069, ptr %r1070)
  store ptr %r1071, ptr %r1072
  %r1073 = load ptr, ptr %r1072
  %r1074 = getelementptr inbounds i8, ptr %r1073, i64 16
  %r1075 = load ptr, ptr %r1074
  call void @bs_inc_rc(ptr %r1075)
  store ptr %r1075, ptr %r5
  %r1076 = load ptr, ptr %r1072
  call void @bs_dec_rc(ptr %r1076)
  br label %f_s_406
f_s_406:
  %r1077 = add i64 %r1064, 1
  store i64 %r1077, ptr %r1062
  br label %f_c_404
f_e_407:
  %r1082 = load ptr, ptr %r17
  %r1083 = call i8 @bs_str_eq(ptr %r1082, ptr @.str_143)
  %r1084 = icmp ne i8 %r1083, 0
  store i1 %r1084, ptr %r1081
  br i1 %r1084, label %sc_end_409, label %sc_rhs_408
sc_rhs_408:
  %r1085 = load ptr, ptr %r17
  %r1086 = call i8 @bs_str_eq(ptr %r1085, ptr @.str_144)
  %r1087 = icmp ne i8 %r1086, 0
  store i1 %r1087, ptr %r1081
  br label %sc_end_409
sc_end_409:
  %r1088 = load i1, ptr %r1081
  store i1 %r1088, ptr %r1080
  br i1 %r1088, label %sc_end_411, label %sc_rhs_410
sc_rhs_410:
  %r1089 = load ptr, ptr %r17
  %r1090 = call i8 @bs_str_eq(ptr %r1089, ptr @.str_145)
  %r1091 = icmp ne i8 %r1090, 0
  store i1 %r1091, ptr %r1080
  br label %sc_end_411
sc_end_411:
  %r1092 = load i1, ptr %r1080
  store i1 %r1092, ptr %r1079
  br i1 %r1092, label %sc_end_413, label %sc_rhs_412
sc_rhs_412:
  %r1093 = load ptr, ptr %r17
  %r1094 = call i8 @bs_str_eq(ptr %r1093, ptr @.str_146)
  %r1095 = icmp ne i8 %r1094, 0
  store i1 %r1095, ptr %r1079
  br label %sc_end_413
sc_end_413:
  %r1096 = load i1, ptr %r1079
  store i1 %r1096, ptr %r1078
  br i1 %r1096, label %sc_end_415, label %sc_rhs_414
sc_rhs_414:
  %r1097 = load ptr, ptr %r17
  %r1098 = call i8 @bs_str_eq(ptr %r1097, ptr @.str_147)
  %r1099 = icmp ne i8 %r1098, 0
  store i1 %r1099, ptr %r1078
  br label %sc_end_415
sc_end_415:
  %r1100 = load i1, ptr %r1078
  store i64 0, ptr %r1101
  br i1 %r1100, label %if_t_416, label %if_e_417
if_t_416:
  %r1102 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1103 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1103)
  %r1104 = getelementptr inbounds i8, ptr %r1102, i64 16
  store ptr %r1103, ptr %r1104
  call void @bs_inc_rc(ptr @.str_26)
  %r1105 = getelementptr inbounds i8, ptr %r1102, i64 24
  store ptr @.str_26, ptr %r1105
  %r1106 = load ptr, ptr %r1052
  %r1107 = icmp ne ptr %r1106, %r1102
  br i1 %r1107, label %arc_d_419, label %arc_s_420
arc_d_419:
  call void @bs_dec_rc(ptr %r1106)
  br label %arc_s_420
arc_s_420:
  %r1108 = load ptr, ptr %r5
  %r1109 = icmp ne ptr %r1108, %r1102
  br i1 %r1109, label %arc_d_421, label %arc_s_422
arc_d_421:
  call void @bs_dec_rc(ptr %r1108)
  br label %arc_s_422
arc_s_422:
  ret ptr %r1102
if_e_417:
  br label %if_x_418
if_x_418:
  %r1110 = load i64, ptr %r1101
  %r1111 = inttoptr i64 %r1110 to ptr
  %r1112 = load ptr, ptr %r1052
  %r1113 = getelementptr inbounds i8, ptr %r1112, i64 24
  %r1114 = load ptr, ptr %r1113
  %r1115 = call ptr @bs_fn_core_check_bs_base_ty(ptr %r1114)
  %r1116 = call ptr @bs_str_concat(ptr %r1115, ptr @.str_47)
  %r1117 = load ptr, ptr %r17
  %r1118 = call ptr @bs_str_concat(ptr %r1116, ptr %r1117)
  store ptr %r1118, ptr %r1119
  %r1120 = load ptr, ptr %r5
  %r1121 = getelementptr inbounds i8, ptr %r1120, i64 112
  %r1122 = load ptr, ptr %r1121
  %r1123 = load ptr, ptr %r1119
  %r1124 = call i8 @bs_map_has(ptr %r1122, ptr %r1123)
  %r1125 = icmp ne i8 %r1124, 0
  store i64 0, ptr %r1126
  br i1 %r1125, label %if_t_423, label %if_e_424
if_t_423:
  %r1127 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1128 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1128)
  %r1129 = getelementptr inbounds i8, ptr %r1127, i64 16
  store ptr %r1128, ptr %r1129
  %r1130 = load ptr, ptr %r5
  %r1131 = getelementptr inbounds i8, ptr %r1130, i64 112
  %r1132 = load ptr, ptr %r1131
  %r1133 = load ptr, ptr %r1119
  %r1134 = call ptr @bs_map_get(ptr %r1132, ptr %r1133)
  %r1135 = getelementptr inbounds i8, ptr %r1134, i64 16
  %r1136 = load i64, ptr %r1135
  %r1137 = icmp eq i64 %r1136, 0
  br i1 %r1137, label %coal_fb_426, label %coal_ok_427
coal_fb_426:
  store ptr @.str_5, ptr %r1138
  br label %coal_end_428
coal_ok_427:
  %r1139 = getelementptr inbounds i8, ptr %r1134, i64 24
  %r1140 = load i64, ptr %r1139
  %r1141 = inttoptr i64 %r1140 to ptr
  store ptr %r1141, ptr %r1138
  br label %coal_end_428
coal_end_428:
  %r1142 = load ptr, ptr %r1138
  call void @bs_inc_rc(ptr %r1142)
  %r1143 = getelementptr inbounds i8, ptr %r1127, i64 24
  store ptr %r1142, ptr %r1143
  %r1144 = load ptr, ptr %r1052
  %r1145 = icmp ne ptr %r1144, %r1127
  br i1 %r1145, label %arc_d_429, label %arc_s_430
arc_d_429:
  call void @bs_dec_rc(ptr %r1144)
  br label %arc_s_430
arc_s_430:
  %r1146 = load ptr, ptr %r5
  %r1147 = icmp ne ptr %r1146, %r1127
  br i1 %r1147, label %arc_d_431, label %arc_s_432
arc_d_431:
  call void @bs_dec_rc(ptr %r1146)
  br label %arc_s_432
arc_s_432:
  ret ptr %r1127
if_e_424:
  br label %if_x_425
if_x_425:
  %r1148 = load i64, ptr %r1126
  %r1149 = inttoptr i64 %r1148 to ptr
  %r1150 = load ptr, ptr %r17
  %r1151 = call i8 @bs_str_eq(ptr %r1150, ptr @.str_148)
  %r1152 = icmp ne i8 %r1151, 0
  store i64 0, ptr %r1153
  br i1 %r1152, label %if_t_433, label %if_e_434
if_t_433:
  %r1154 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1155 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1155)
  %r1156 = getelementptr inbounds i8, ptr %r1154, i64 16
  store ptr %r1155, ptr %r1156
  call void @bs_inc_rc(ptr @.str_29)
  %r1157 = getelementptr inbounds i8, ptr %r1154, i64 24
  store ptr @.str_29, ptr %r1157
  %r1158 = load ptr, ptr %r1052
  %r1159 = icmp ne ptr %r1158, %r1154
  br i1 %r1159, label %arc_d_436, label %arc_s_437
arc_d_436:
  call void @bs_dec_rc(ptr %r1158)
  br label %arc_s_437
arc_s_437:
  %r1160 = load ptr, ptr %r5
  %r1161 = icmp ne ptr %r1160, %r1154
  br i1 %r1161, label %arc_d_438, label %arc_s_439
arc_d_438:
  call void @bs_dec_rc(ptr %r1160)
  br label %arc_s_439
arc_s_439:
  ret ptr %r1154
if_e_434:
  br label %if_x_435
if_x_435:
  %r1162 = load i64, ptr %r1153
  %r1163 = inttoptr i64 %r1162 to ptr
  %r1165 = load ptr, ptr %r17
  %r1166 = call i8 @bs_str_eq(ptr %r1165, ptr @.str_149)
  %r1167 = icmp ne i8 %r1166, 0
  store i1 %r1167, ptr %r1164
  br i1 %r1167, label %sc_rhs_440, label %sc_end_441
sc_rhs_440:
  %r1168 = load ptr, ptr %r1052
  %r1169 = getelementptr inbounds i8, ptr %r1168, i64 24
  %r1170 = load ptr, ptr %r1169
  %r1171 = call i8 @bs_str_starts_with(ptr %r1170, ptr @.str_129)
  %r1172 = icmp ne i8 %r1171, 0
  store i1 %r1172, ptr %r1164
  br label %sc_end_441
sc_end_441:
  %r1173 = load i1, ptr %r1164
  store i64 0, ptr %r1174
  br i1 %r1173, label %if_t_442, label %if_e_443
if_t_442:
  %r1175 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1176 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1176)
  %r1177 = getelementptr inbounds i8, ptr %r1175, i64 16
  store ptr %r1176, ptr %r1177
  call void @bs_inc_rc(ptr @.str_28)
  %r1178 = getelementptr inbounds i8, ptr %r1175, i64 24
  store ptr @.str_28, ptr %r1178
  %r1179 = load ptr, ptr %r1052
  %r1180 = icmp ne ptr %r1179, %r1175
  br i1 %r1180, label %arc_d_445, label %arc_s_446
arc_d_445:
  call void @bs_dec_rc(ptr %r1179)
  br label %arc_s_446
arc_s_446:
  %r1181 = load ptr, ptr %r5
  %r1182 = icmp ne ptr %r1181, %r1175
  br i1 %r1182, label %arc_d_447, label %arc_s_448
arc_d_447:
  call void @bs_dec_rc(ptr %r1181)
  br label %arc_s_448
arc_s_448:
  ret ptr %r1175
if_e_443:
  br label %if_x_444
if_x_444:
  %r1183 = load i64, ptr %r1174
  %r1184 = inttoptr i64 %r1183 to ptr
  %r1188 = load ptr, ptr %r17
  %r1189 = call i8 @bs_str_eq(ptr %r1188, ptr @.str_150)
  %r1190 = icmp ne i8 %r1189, 0
  store i1 %r1190, ptr %r1187
  br i1 %r1190, label %sc_end_450, label %sc_rhs_449
sc_rhs_449:
  %r1191 = load ptr, ptr %r17
  %r1192 = call i8 @bs_str_eq(ptr %r1191, ptr @.str_151)
  %r1193 = icmp ne i8 %r1192, 0
  store i1 %r1193, ptr %r1187
  br label %sc_end_450
sc_end_450:
  %r1194 = load i1, ptr %r1187
  store i1 %r1194, ptr %r1186
  br i1 %r1194, label %sc_end_452, label %sc_rhs_451
sc_rhs_451:
  %r1195 = load ptr, ptr %r17
  %r1196 = call i8 @bs_str_eq(ptr %r1195, ptr @.str_152)
  %r1197 = icmp ne i8 %r1196, 0
  store i1 %r1197, ptr %r1186
  br label %sc_end_452
sc_end_452:
  %r1198 = load i1, ptr %r1186
  store i1 %r1198, ptr %r1185
  br i1 %r1198, label %sc_rhs_453, label %sc_end_454
sc_rhs_453:
  %r1199 = load ptr, ptr %r1052
  %r1200 = getelementptr inbounds i8, ptr %r1199, i64 24
  %r1201 = load ptr, ptr %r1200
  %r1202 = call i8 @bs_str_starts_with(ptr %r1201, ptr @.str_129)
  %r1203 = icmp ne i8 %r1202, 0
  store i1 %r1203, ptr %r1185
  br label %sc_end_454
sc_end_454:
  %r1204 = load i1, ptr %r1185
  store i64 0, ptr %r1205
  br i1 %r1204, label %if_t_455, label %if_e_456
if_t_455:
  %r1206 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1207 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1207)
  %r1208 = getelementptr inbounds i8, ptr %r1206, i64 16
  store ptr %r1207, ptr %r1208
  call void @bs_inc_rc(ptr @.str_153)
  %r1209 = getelementptr inbounds i8, ptr %r1206, i64 24
  store ptr @.str_153, ptr %r1209
  %r1210 = load ptr, ptr %r1052
  %r1211 = icmp ne ptr %r1210, %r1206
  br i1 %r1211, label %arc_d_458, label %arc_s_459
arc_d_458:
  call void @bs_dec_rc(ptr %r1210)
  br label %arc_s_459
arc_s_459:
  %r1212 = load ptr, ptr %r5
  %r1213 = icmp ne ptr %r1212, %r1206
  br i1 %r1213, label %arc_d_460, label %arc_s_461
arc_d_460:
  call void @bs_dec_rc(ptr %r1212)
  br label %arc_s_461
arc_s_461:
  ret ptr %r1206
if_e_456:
  br label %if_x_457
if_x_457:
  %r1214 = load i64, ptr %r1205
  %r1215 = inttoptr i64 %r1214 to ptr
  %r1217 = load ptr, ptr %r17
  %r1218 = call i8 @bs_str_eq(ptr %r1217, ptr @.str_99)
  %r1219 = icmp ne i8 %r1218, 0
  store i1 %r1219, ptr %r1216
  br i1 %r1219, label %sc_rhs_462, label %sc_end_463
sc_rhs_462:
  %r1220 = load ptr, ptr %r1052
  %r1221 = getelementptr inbounds i8, ptr %r1220, i64 24
  %r1222 = load ptr, ptr %r1221
  %r1223 = call i8 @bs_str_starts_with(ptr %r1222, ptr @.str_129)
  %r1224 = icmp ne i8 %r1223, 0
  store i1 %r1224, ptr %r1216
  br label %sc_end_463
sc_end_463:
  %r1225 = load i1, ptr %r1216
  store i64 0, ptr %r1226
  br i1 %r1225, label %if_t_464, label %if_e_465
if_t_464:
  %r1227 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1228 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1228)
  %r1229 = getelementptr inbounds i8, ptr %r1227, i64 16
  store ptr %r1228, ptr %r1229
  call void @bs_inc_rc(ptr @.str_6)
  %r1230 = getelementptr inbounds i8, ptr %r1227, i64 24
  store ptr @.str_6, ptr %r1230
  %r1231 = load ptr, ptr %r1052
  %r1232 = icmp ne ptr %r1231, %r1227
  br i1 %r1232, label %arc_d_467, label %arc_s_468
arc_d_467:
  call void @bs_dec_rc(ptr %r1231)
  br label %arc_s_468
arc_s_468:
  %r1233 = load ptr, ptr %r5
  %r1234 = icmp ne ptr %r1233, %r1227
  br i1 %r1234, label %arc_d_469, label %arc_s_470
arc_d_469:
  call void @bs_dec_rc(ptr %r1233)
  br label %arc_s_470
arc_s_470:
  ret ptr %r1227
if_e_465:
  br label %if_x_466
if_x_466:
  %r1235 = load i64, ptr %r1226
  %r1236 = inttoptr i64 %r1235 to ptr
  %r1238 = load ptr, ptr %r17
  %r1239 = call i8 @bs_str_eq(ptr %r1238, ptr @.str_154)
  %r1240 = icmp ne i8 %r1239, 0
  store i1 %r1240, ptr %r1237
  br i1 %r1240, label %sc_rhs_471, label %sc_end_472
sc_rhs_471:
  %r1241 = load ptr, ptr %r1052
  %r1242 = getelementptr inbounds i8, ptr %r1241, i64 24
  %r1243 = load ptr, ptr %r1242
  %r1244 = call i8 @bs_str_starts_with(ptr %r1243, ptr @.str_131)
  %r1245 = icmp ne i8 %r1244, 0
  store i1 %r1245, ptr %r1237
  br label %sc_end_472
sc_end_472:
  %r1246 = load i1, ptr %r1237
  store i64 0, ptr %r1247
  br i1 %r1246, label %if_t_473, label %if_e_474
if_t_473:
  %r1248 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1249 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1249)
  %r1250 = getelementptr inbounds i8, ptr %r1248, i64 16
  store ptr %r1249, ptr %r1250
  call void @bs_inc_rc(ptr @.str_5)
  %r1251 = getelementptr inbounds i8, ptr %r1248, i64 24
  store ptr @.str_5, ptr %r1251
  %r1252 = load ptr, ptr %r1052
  %r1253 = icmp ne ptr %r1252, %r1248
  br i1 %r1253, label %arc_d_476, label %arc_s_477
arc_d_476:
  call void @bs_dec_rc(ptr %r1252)
  br label %arc_s_477
arc_s_477:
  %r1254 = load ptr, ptr %r5
  %r1255 = icmp ne ptr %r1254, %r1248
  br i1 %r1255, label %arc_d_478, label %arc_s_479
arc_d_478:
  call void @bs_dec_rc(ptr %r1254)
  br label %arc_s_479
arc_s_479:
  ret ptr %r1248
if_e_474:
  br label %if_x_475
if_x_475:
  %r1256 = load i64, ptr %r1247
  %r1257 = inttoptr i64 %r1256 to ptr
  %r1259 = load ptr, ptr %r17
  %r1260 = call i8 @bs_str_eq(ptr %r1259, ptr @.str_155)
  %r1261 = icmp ne i8 %r1260, 0
  store i1 %r1261, ptr %r1258
  br i1 %r1261, label %sc_rhs_480, label %sc_end_481
sc_rhs_480:
  %r1262 = load ptr, ptr %r1052
  %r1263 = getelementptr inbounds i8, ptr %r1262, i64 24
  %r1264 = load ptr, ptr %r1263
  %r1265 = call i8 @bs_str_starts_with(ptr %r1264, ptr @.str_131)
  %r1266 = icmp ne i8 %r1265, 0
  store i1 %r1266, ptr %r1258
  br label %sc_end_481
sc_end_481:
  %r1267 = load i1, ptr %r1258
  store i64 0, ptr %r1268
  br i1 %r1267, label %if_t_482, label %if_e_483
if_t_482:
  %r1269 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1270 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1270)
  %r1271 = getelementptr inbounds i8, ptr %r1269, i64 16
  store ptr %r1270, ptr %r1271
  call void @bs_inc_rc(ptr @.str_153)
  %r1272 = getelementptr inbounds i8, ptr %r1269, i64 24
  store ptr @.str_153, ptr %r1272
  %r1273 = load ptr, ptr %r1052
  %r1274 = icmp ne ptr %r1273, %r1269
  br i1 %r1274, label %arc_d_485, label %arc_s_486
arc_d_485:
  call void @bs_dec_rc(ptr %r1273)
  br label %arc_s_486
arc_s_486:
  %r1275 = load ptr, ptr %r5
  %r1276 = icmp ne ptr %r1275, %r1269
  br i1 %r1276, label %arc_d_487, label %arc_s_488
arc_d_487:
  call void @bs_dec_rc(ptr %r1275)
  br label %arc_s_488
arc_s_488:
  ret ptr %r1269
if_e_483:
  br label %if_x_484
if_x_484:
  %r1277 = load i64, ptr %r1268
  %r1278 = inttoptr i64 %r1277 to ptr
  %r1280 = load ptr, ptr %r17
  %r1281 = call i8 @bs_str_eq(ptr %r1280, ptr @.str_156)
  %r1282 = icmp ne i8 %r1281, 0
  store i1 %r1282, ptr %r1279
  br i1 %r1282, label %sc_end_490, label %sc_rhs_489
sc_rhs_489:
  %r1283 = load ptr, ptr %r17
  %r1284 = call i8 @bs_str_eq(ptr %r1283, ptr @.str_134)
  %r1285 = icmp ne i8 %r1284, 0
  store i1 %r1285, ptr %r1279
  br label %sc_end_490
sc_end_490:
  %r1286 = load i1, ptr %r1279
  store i64 0, ptr %r1287
  br i1 %r1286, label %if_t_491, label %if_e_492
if_t_491:
  %r1288 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1289 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1289)
  %r1290 = getelementptr inbounds i8, ptr %r1288, i64 16
  store ptr %r1289, ptr %r1290
  call void @bs_inc_rc(ptr @.str_28)
  %r1291 = getelementptr inbounds i8, ptr %r1288, i64 24
  store ptr @.str_28, ptr %r1291
  %r1292 = load ptr, ptr %r1052
  %r1293 = icmp ne ptr %r1292, %r1288
  br i1 %r1293, label %arc_d_494, label %arc_s_495
arc_d_494:
  call void @bs_dec_rc(ptr %r1292)
  br label %arc_s_495
arc_s_495:
  %r1294 = load ptr, ptr %r5
  %r1295 = icmp ne ptr %r1294, %r1288
  br i1 %r1295, label %arc_d_496, label %arc_s_497
arc_d_496:
  call void @bs_dec_rc(ptr %r1294)
  br label %arc_s_497
arc_s_497:
  ret ptr %r1288
if_e_492:
  br label %if_x_493
if_x_493:
  %r1296 = load i64, ptr %r1287
  %r1297 = inttoptr i64 %r1296 to ptr
  %r1298 = load ptr, ptr %r17
  %r1299 = call i8 @bs_str_eq(ptr %r1298, ptr @.str_157)
  %r1300 = icmp ne i8 %r1299, 0
  store i64 0, ptr %r1301
  br i1 %r1300, label %if_t_498, label %if_e_499
if_t_498:
  %r1302 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1303 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1303)
  %r1304 = getelementptr inbounds i8, ptr %r1302, i64 16
  store ptr %r1303, ptr %r1304
  call void @bs_inc_rc(ptr @.str_6)
  %r1305 = getelementptr inbounds i8, ptr %r1302, i64 24
  store ptr @.str_6, ptr %r1305
  %r1306 = load ptr, ptr %r1052
  %r1307 = icmp ne ptr %r1306, %r1302
  br i1 %r1307, label %arc_d_501, label %arc_s_502
arc_d_501:
  call void @bs_dec_rc(ptr %r1306)
  br label %arc_s_502
arc_s_502:
  %r1308 = load ptr, ptr %r5
  %r1309 = icmp ne ptr %r1308, %r1302
  br i1 %r1309, label %arc_d_503, label %arc_s_504
arc_d_503:
  call void @bs_dec_rc(ptr %r1308)
  br label %arc_s_504
arc_s_504:
  ret ptr %r1302
if_e_499:
  br label %if_x_500
if_x_500:
  %r1310 = load i64, ptr %r1301
  %r1311 = inttoptr i64 %r1310 to ptr
  %r1312 = load ptr, ptr %r17
  %r1313 = call i8 @bs_str_eq(ptr %r1312, ptr @.str_158)
  %r1314 = icmp ne i8 %r1313, 0
  store i64 0, ptr %r1315
  br i1 %r1314, label %if_t_505, label %if_e_506
if_t_505:
  %r1316 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1317 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1317)
  %r1318 = getelementptr inbounds i8, ptr %r1316, i64 16
  store ptr %r1317, ptr %r1318
  call void @bs_inc_rc(ptr @.str_153)
  %r1319 = getelementptr inbounds i8, ptr %r1316, i64 24
  store ptr @.str_153, ptr %r1319
  %r1320 = load ptr, ptr %r1052
  %r1321 = icmp ne ptr %r1320, %r1316
  br i1 %r1321, label %arc_d_508, label %arc_s_509
arc_d_508:
  call void @bs_dec_rc(ptr %r1320)
  br label %arc_s_509
arc_s_509:
  %r1322 = load ptr, ptr %r5
  %r1323 = icmp ne ptr %r1322, %r1316
  br i1 %r1323, label %arc_d_510, label %arc_s_511
arc_d_510:
  call void @bs_dec_rc(ptr %r1322)
  br label %arc_s_511
arc_s_511:
  ret ptr %r1316
if_e_506:
  br label %if_x_507
if_x_507:
  %r1324 = load i64, ptr %r1315
  %r1325 = inttoptr i64 %r1324 to ptr
  %r1326 = load ptr, ptr %r17
  %r1327 = call i8 @bs_str_eq(ptr %r1326, ptr @.str_159)
  %r1328 = icmp ne i8 %r1327, 0
  store i64 0, ptr %r1329
  br i1 %r1328, label %if_t_512, label %if_e_513
if_t_512:
  %r1330 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1331 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1331)
  %r1332 = getelementptr inbounds i8, ptr %r1330, i64 16
  store ptr %r1331, ptr %r1332
  call void @bs_inc_rc(ptr @.str_5)
  %r1333 = getelementptr inbounds i8, ptr %r1330, i64 24
  store ptr @.str_5, ptr %r1333
  %r1334 = load ptr, ptr %r1052
  %r1335 = icmp ne ptr %r1334, %r1330
  br i1 %r1335, label %arc_d_515, label %arc_s_516
arc_d_515:
  call void @bs_dec_rc(ptr %r1334)
  br label %arc_s_516
arc_s_516:
  %r1336 = load ptr, ptr %r5
  %r1337 = icmp ne ptr %r1336, %r1330
  br i1 %r1337, label %arc_d_517, label %arc_s_518
arc_d_517:
  call void @bs_dec_rc(ptr %r1336)
  br label %arc_s_518
arc_s_518:
  ret ptr %r1330
if_e_513:
  br label %if_x_514
if_x_514:
  %r1338 = load i64, ptr %r1329
  %r1339 = inttoptr i64 %r1338 to ptr
  %r1341 = load ptr, ptr %r17
  %r1342 = call i8 @bs_str_eq(ptr %r1341, ptr @.str_83)
  %r1343 = icmp ne i8 %r1342, 0
  store i1 %r1343, ptr %r1340
  br i1 %r1343, label %sc_rhs_519, label %sc_end_520
sc_rhs_519:
  %r1344 = load ptr, ptr %r1052
  %r1345 = getelementptr inbounds i8, ptr %r1344, i64 24
  %r1346 = load ptr, ptr %r1345
  %r1347 = call i8 @bs_str_eq(ptr %r1346, ptr @.str_115)
  %r1348 = icmp ne i8 %r1347, 0
  store i1 %r1348, ptr %r1340
  br label %sc_end_520
sc_end_520:
  %r1349 = load i1, ptr %r1340
  store i64 0, ptr %r1350
  br i1 %r1349, label %if_t_521, label %if_e_522
if_t_521:
  %r1351 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1352 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1352)
  %r1353 = getelementptr inbounds i8, ptr %r1351, i64 16
  store ptr %r1352, ptr %r1353
  call void @bs_inc_rc(ptr @.str_108)
  %r1354 = getelementptr inbounds i8, ptr %r1351, i64 24
  store ptr @.str_108, ptr %r1354
  %r1355 = load ptr, ptr %r1052
  %r1356 = icmp ne ptr %r1355, %r1351
  br i1 %r1356, label %arc_d_524, label %arc_s_525
arc_d_524:
  call void @bs_dec_rc(ptr %r1355)
  br label %arc_s_525
arc_s_525:
  %r1357 = load ptr, ptr %r5
  %r1358 = icmp ne ptr %r1357, %r1351
  br i1 %r1358, label %arc_d_526, label %arc_s_527
arc_d_526:
  call void @bs_dec_rc(ptr %r1357)
  br label %arc_s_527
arc_s_527:
  ret ptr %r1351
if_e_522:
  br label %if_x_523
if_x_523:
  %r1359 = load i64, ptr %r1350
  %r1360 = inttoptr i64 %r1359 to ptr
  %r1362 = load ptr, ptr %r17
  %r1363 = call i8 @bs_str_eq(ptr %r1362, ptr @.str_160)
  %r1364 = icmp ne i8 %r1363, 0
  store i1 %r1364, ptr %r1361
  br i1 %r1364, label %sc_rhs_528, label %sc_end_529
sc_rhs_528:
  %r1365 = load ptr, ptr %r1052
  %r1366 = getelementptr inbounds i8, ptr %r1365, i64 24
  %r1367 = load ptr, ptr %r1366
  %r1368 = call i8 @bs_str_eq(ptr %r1367, ptr @.str_115)
  %r1369 = icmp ne i8 %r1368, 0
  store i1 %r1369, ptr %r1361
  br label %sc_end_529
sc_end_529:
  %r1370 = load i1, ptr %r1361
  store i64 0, ptr %r1371
  br i1 %r1370, label %if_t_530, label %if_e_531
if_t_530:
  %r1372 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1373 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1373)
  %r1374 = getelementptr inbounds i8, ptr %r1372, i64 16
  store ptr %r1373, ptr %r1374
  call void @bs_inc_rc(ptr @.str_118)
  %r1375 = getelementptr inbounds i8, ptr %r1372, i64 24
  store ptr @.str_118, ptr %r1375
  %r1376 = load ptr, ptr %r1052
  %r1377 = icmp ne ptr %r1376, %r1372
  br i1 %r1377, label %arc_d_533, label %arc_s_534
arc_d_533:
  call void @bs_dec_rc(ptr %r1376)
  br label %arc_s_534
arc_s_534:
  %r1378 = load ptr, ptr %r5
  %r1379 = icmp ne ptr %r1378, %r1372
  br i1 %r1379, label %arc_d_535, label %arc_s_536
arc_d_535:
  call void @bs_dec_rc(ptr %r1378)
  br label %arc_s_536
arc_s_536:
  ret ptr %r1372
if_e_531:
  br label %if_x_532
if_x_532:
  %r1380 = load i64, ptr %r1371
  %r1381 = inttoptr i64 %r1380 to ptr
  %r1383 = load ptr, ptr %r17
  %r1384 = call i8 @bs_str_eq(ptr %r1383, ptr @.str_83)
  %r1385 = icmp ne i8 %r1384, 0
  store i1 %r1385, ptr %r1382
  br i1 %r1385, label %sc_rhs_537, label %sc_end_538
sc_rhs_537:
  %r1387 = load ptr, ptr %r1052
  %r1388 = getelementptr inbounds i8, ptr %r1387, i64 24
  %r1389 = load ptr, ptr %r1388
  %r1390 = call i8 @bs_str_eq(ptr %r1389, ptr @.str_34)
  %r1391 = icmp ne i8 %r1390, 0
  store i1 %r1391, ptr %r1386
  br i1 %r1391, label %sc_end_540, label %sc_rhs_539
sc_rhs_539:
  %r1392 = load ptr, ptr %r1052
  %r1393 = getelementptr inbounds i8, ptr %r1392, i64 24
  %r1394 = load ptr, ptr %r1393
  %r1395 = call i8 @bs_str_eq(ptr %r1394, ptr @.str_35)
  %r1396 = icmp ne i8 %r1395, 0
  store i1 %r1396, ptr %r1386
  br label %sc_end_540
sc_end_540:
  %r1397 = load i1, ptr %r1386
  store i1 %r1397, ptr %r1382
  br label %sc_end_538
sc_end_538:
  %r1398 = load i1, ptr %r1382
  store i64 0, ptr %r1399
  br i1 %r1398, label %if_t_541, label %if_e_542
if_t_541:
  %r1400 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1401 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1401)
  %r1402 = getelementptr inbounds i8, ptr %r1400, i64 16
  store ptr %r1401, ptr %r1402
  call void @bs_inc_rc(ptr @.str_26)
  %r1403 = getelementptr inbounds i8, ptr %r1400, i64 24
  store ptr @.str_26, ptr %r1403
  %r1404 = load ptr, ptr %r1052
  %r1405 = icmp ne ptr %r1404, %r1400
  br i1 %r1405, label %arc_d_544, label %arc_s_545
arc_d_544:
  call void @bs_dec_rc(ptr %r1404)
  br label %arc_s_545
arc_s_545:
  %r1406 = load ptr, ptr %r5
  %r1407 = icmp ne ptr %r1406, %r1400
  br i1 %r1407, label %arc_d_546, label %arc_s_547
arc_d_546:
  call void @bs_dec_rc(ptr %r1406)
  br label %arc_s_547
arc_s_547:
  ret ptr %r1400
if_e_542:
  br label %if_x_543
if_x_543:
  %r1408 = load i64, ptr %r1399
  %r1409 = inttoptr i64 %r1408 to ptr
  %r1411 = load ptr, ptr %r17
  %r1412 = call i8 @bs_str_eq(ptr %r1411, ptr @.str_83)
  %r1413 = icmp ne i8 %r1412, 0
  store i1 %r1413, ptr %r1410
  br i1 %r1413, label %sc_rhs_548, label %sc_end_549
sc_rhs_548:
  %r1414 = load ptr, ptr %r1052
  %r1415 = getelementptr inbounds i8, ptr %r1414, i64 24
  %r1416 = load ptr, ptr %r1415
  %r1417 = call i8 @bs_str_eq(ptr %r1416, ptr @.str_36)
  %r1418 = icmp ne i8 %r1417, 0
  store i1 %r1418, ptr %r1410
  br label %sc_end_549
sc_end_549:
  %r1419 = load i1, ptr %r1410
  store i64 0, ptr %r1420
  br i1 %r1419, label %if_t_550, label %if_e_551
if_t_550:
  %r1421 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1422 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1422)
  %r1423 = getelementptr inbounds i8, ptr %r1421, i64 16
  store ptr %r1422, ptr %r1423
  call void @bs_inc_rc(ptr @.str_27)
  %r1424 = getelementptr inbounds i8, ptr %r1421, i64 24
  store ptr @.str_27, ptr %r1424
  %r1425 = load ptr, ptr %r1052
  %r1426 = icmp ne ptr %r1425, %r1421
  br i1 %r1426, label %arc_d_553, label %arc_s_554
arc_d_553:
  call void @bs_dec_rc(ptr %r1425)
  br label %arc_s_554
arc_s_554:
  %r1427 = load ptr, ptr %r5
  %r1428 = icmp ne ptr %r1427, %r1421
  br i1 %r1428, label %arc_d_555, label %arc_s_556
arc_d_555:
  call void @bs_dec_rc(ptr %r1427)
  br label %arc_s_556
arc_s_556:
  ret ptr %r1421
if_e_551:
  br label %if_x_552
if_x_552:
  %r1429 = load i64, ptr %r1420
  %r1430 = inttoptr i64 %r1429 to ptr
  %r1432 = load ptr, ptr %r17
  %r1433 = call i8 @bs_str_eq(ptr %r1432, ptr @.str_161)
  %r1434 = icmp ne i8 %r1433, 0
  store i1 %r1434, ptr %r1431
  br i1 %r1434, label %sc_rhs_557, label %sc_end_558
sc_rhs_557:
  %r1437 = load ptr, ptr %r1052
  %r1438 = getelementptr inbounds i8, ptr %r1437, i64 24
  %r1439 = load ptr, ptr %r1438
  %r1440 = call i8 @bs_str_eq(ptr %r1439, ptr @.str_34)
  %r1441 = icmp ne i8 %r1440, 0
  store i1 %r1441, ptr %r1436
  br i1 %r1441, label %sc_end_560, label %sc_rhs_559
sc_rhs_559:
  %r1442 = load ptr, ptr %r1052
  %r1443 = getelementptr inbounds i8, ptr %r1442, i64 24
  %r1444 = load ptr, ptr %r1443
  %r1445 = call i8 @bs_str_eq(ptr %r1444, ptr @.str_35)
  %r1446 = icmp ne i8 %r1445, 0
  store i1 %r1446, ptr %r1436
  br label %sc_end_560
sc_end_560:
  %r1447 = load i1, ptr %r1436
  store i1 %r1447, ptr %r1435
  br i1 %r1447, label %sc_end_562, label %sc_rhs_561
sc_rhs_561:
  %r1448 = load ptr, ptr %r1052
  %r1449 = getelementptr inbounds i8, ptr %r1448, i64 24
  %r1450 = load ptr, ptr %r1449
  %r1451 = call i8 @bs_str_eq(ptr %r1450, ptr @.str_36)
  %r1452 = icmp ne i8 %r1451, 0
  store i1 %r1452, ptr %r1435
  br label %sc_end_562
sc_end_562:
  %r1453 = load i1, ptr %r1435
  store i1 %r1453, ptr %r1431
  br label %sc_end_558
sc_end_558:
  %r1454 = load i1, ptr %r1431
  store i64 0, ptr %r1455
  br i1 %r1454, label %if_t_563, label %if_e_564
if_t_563:
  %r1456 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1457 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1457)
  %r1458 = getelementptr inbounds i8, ptr %r1456, i64 16
  store ptr %r1457, ptr %r1458
  call void @bs_inc_rc(ptr @.str_6)
  %r1459 = getelementptr inbounds i8, ptr %r1456, i64 24
  store ptr @.str_6, ptr %r1459
  %r1460 = load ptr, ptr %r1052
  %r1461 = icmp ne ptr %r1460, %r1456
  br i1 %r1461, label %arc_d_566, label %arc_s_567
arc_d_566:
  call void @bs_dec_rc(ptr %r1460)
  br label %arc_s_567
arc_s_567:
  %r1462 = load ptr, ptr %r5
  %r1463 = icmp ne ptr %r1462, %r1456
  br i1 %r1463, label %arc_d_568, label %arc_s_569
arc_d_568:
  call void @bs_dec_rc(ptr %r1462)
  br label %arc_s_569
arc_s_569:
  ret ptr %r1456
if_e_564:
  br label %if_x_565
if_x_565:
  %r1464 = load i64, ptr %r1455
  %r1465 = inttoptr i64 %r1464 to ptr
  %r1467 = load ptr, ptr %r17
  %r1468 = call i8 @bs_str_eq(ptr %r1467, ptr @.str_162)
  %r1469 = icmp ne i8 %r1468, 0
  store i1 %r1469, ptr %r1466
  br i1 %r1469, label %sc_end_571, label %sc_rhs_570
sc_rhs_570:
  %r1470 = load ptr, ptr %r17
  %r1471 = call i8 @bs_str_eq(ptr %r1470, ptr @.str_163)
  %r1472 = icmp ne i8 %r1471, 0
  store i1 %r1472, ptr %r1466
  br label %sc_end_571
sc_end_571:
  %r1473 = load i1, ptr %r1466
  store i64 0, ptr %r1474
  br i1 %r1473, label %if_t_572, label %if_e_573
if_t_572:
  %r1475 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1476 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1476)
  %r1477 = getelementptr inbounds i8, ptr %r1475, i64 16
  store ptr %r1476, ptr %r1477
  call void @bs_inc_rc(ptr @.str_6)
  %r1478 = getelementptr inbounds i8, ptr %r1475, i64 24
  store ptr @.str_6, ptr %r1478
  %r1479 = load ptr, ptr %r1052
  %r1480 = icmp ne ptr %r1479, %r1475
  br i1 %r1480, label %arc_d_575, label %arc_s_576
arc_d_575:
  call void @bs_dec_rc(ptr %r1479)
  br label %arc_s_576
arc_s_576:
  %r1481 = load ptr, ptr %r5
  %r1482 = icmp ne ptr %r1481, %r1475
  br i1 %r1482, label %arc_d_577, label %arc_s_578
arc_d_577:
  call void @bs_dec_rc(ptr %r1481)
  br label %arc_s_578
arc_s_578:
  ret ptr %r1475
if_e_573:
  br label %if_x_574
if_x_574:
  %r1483 = load i64, ptr %r1474
  %r1484 = inttoptr i64 %r1483 to ptr
  %r1487 = load ptr, ptr %r17
  %r1488 = call i8 @bs_str_eq(ptr %r1487, ptr @.str_164)
  %r1489 = icmp ne i8 %r1488, 0
  store i1 %r1489, ptr %r1486
  br i1 %r1489, label %sc_end_580, label %sc_rhs_579
sc_rhs_579:
  %r1491 = load ptr, ptr %r17
  %r1492 = call i8 @bs_str_eq(ptr %r1491, ptr @.str_165)
  %r1493 = icmp ne i8 %r1492, 0
  store i1 %r1493, ptr %r1490
  br i1 %r1493, label %sc_rhs_581, label %sc_end_582
sc_rhs_581:
  %r1494 = load ptr, ptr %r1052
  %r1495 = getelementptr inbounds i8, ptr %r1494, i64 24
  %r1496 = load ptr, ptr %r1495
  %r1497 = call i8 @bs_str_eq(ptr %r1496, ptr @.str_34)
  %r1498 = icmp ne i8 %r1497, 0
  store i1 %r1498, ptr %r1490
  br label %sc_end_582
sc_end_582:
  %r1499 = load i1, ptr %r1490
  store i1 %r1499, ptr %r1486
  br label %sc_end_580
sc_end_580:
  %r1500 = load i1, ptr %r1486
  store i1 %r1500, ptr %r1485
  br i1 %r1500, label %sc_end_584, label %sc_rhs_583
sc_rhs_583:
  %r1502 = load ptr, ptr %r17
  %r1503 = call i8 @bs_str_eq(ptr %r1502, ptr @.str_166)
  %r1504 = icmp ne i8 %r1503, 0
  store i1 %r1504, ptr %r1501
  br i1 %r1504, label %sc_rhs_585, label %sc_end_586
sc_rhs_585:
  %r1505 = load ptr, ptr %r1052
  %r1506 = getelementptr inbounds i8, ptr %r1505, i64 24
  %r1507 = load ptr, ptr %r1506
  %r1508 = call i8 @bs_str_eq(ptr %r1507, ptr @.str_34)
  %r1509 = icmp ne i8 %r1508, 0
  store i1 %r1509, ptr %r1501
  br label %sc_end_586
sc_end_586:
  %r1510 = load i1, ptr %r1501
  store i1 %r1510, ptr %r1485
  br label %sc_end_584
sc_end_584:
  %r1511 = load i1, ptr %r1485
  store i64 0, ptr %r1512
  br i1 %r1511, label %if_t_587, label %if_e_588
if_t_587:
  %r1513 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1514 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1514)
  %r1515 = getelementptr inbounds i8, ptr %r1513, i64 16
  store ptr %r1514, ptr %r1515
  call void @bs_inc_rc(ptr @.str_34)
  %r1516 = getelementptr inbounds i8, ptr %r1513, i64 24
  store ptr @.str_34, ptr %r1516
  %r1517 = load ptr, ptr %r1052
  %r1518 = icmp ne ptr %r1517, %r1513
  br i1 %r1518, label %arc_d_590, label %arc_s_591
arc_d_590:
  call void @bs_dec_rc(ptr %r1517)
  br label %arc_s_591
arc_s_591:
  %r1519 = load ptr, ptr %r5
  %r1520 = icmp ne ptr %r1519, %r1513
  br i1 %r1520, label %arc_d_592, label %arc_s_593
arc_d_592:
  call void @bs_dec_rc(ptr %r1519)
  br label %arc_s_593
arc_s_593:
  ret ptr %r1513
if_e_588:
  br label %if_x_589
if_x_589:
  %r1521 = load i64, ptr %r1512
  %r1522 = inttoptr i64 %r1521 to ptr
  %r1524 = load ptr, ptr %r17
  %r1525 = call i8 @bs_str_eq(ptr %r1524, ptr @.str_167)
  %r1526 = icmp ne i8 %r1525, 0
  store i1 %r1526, ptr %r1523
  br i1 %r1526, label %sc_rhs_594, label %sc_end_595
sc_rhs_594:
  %r1527 = load ptr, ptr %r1052
  %r1528 = getelementptr inbounds i8, ptr %r1527, i64 24
  %r1529 = load ptr, ptr %r1528
  %r1530 = call i8 @bs_str_eq(ptr %r1529, ptr @.str_119)
  %r1531 = icmp ne i8 %r1530, 0
  store i1 %r1531, ptr %r1523
  br label %sc_end_595
sc_end_595:
  %r1532 = load i1, ptr %r1523
  store i64 0, ptr %r1533
  br i1 %r1532, label %if_t_596, label %if_e_597
if_t_596:
  %r1534 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1535 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1535)
  %r1536 = getelementptr inbounds i8, ptr %r1534, i64 16
  store ptr %r1535, ptr %r1536
  call void @bs_inc_rc(ptr @.str_118)
  %r1537 = getelementptr inbounds i8, ptr %r1534, i64 24
  store ptr @.str_118, ptr %r1537
  %r1538 = load ptr, ptr %r1052
  %r1539 = icmp ne ptr %r1538, %r1534
  br i1 %r1539, label %arc_d_599, label %arc_s_600
arc_d_599:
  call void @bs_dec_rc(ptr %r1538)
  br label %arc_s_600
arc_s_600:
  %r1540 = load ptr, ptr %r5
  %r1541 = icmp ne ptr %r1540, %r1534
  br i1 %r1541, label %arc_d_601, label %arc_s_602
arc_d_601:
  call void @bs_dec_rc(ptr %r1540)
  br label %arc_s_602
arc_s_602:
  ret ptr %r1534
if_e_597:
  br label %if_x_598
if_x_598:
  %r1542 = load i64, ptr %r1533
  %r1543 = inttoptr i64 %r1542 to ptr
  %r1545 = load ptr, ptr %r17
  %r1546 = call i8 @bs_str_eq(ptr %r1545, ptr @.str_168)
  %r1547 = icmp ne i8 %r1546, 0
  store i1 %r1547, ptr %r1544
  br i1 %r1547, label %sc_rhs_603, label %sc_end_604
sc_rhs_603:
  %r1548 = load ptr, ptr %r1052
  %r1549 = getelementptr inbounds i8, ptr %r1548, i64 24
  %r1550 = load ptr, ptr %r1549
  %r1551 = call i8 @bs_str_eq(ptr %r1550, ptr @.str_119)
  %r1552 = icmp ne i8 %r1551, 0
  store i1 %r1552, ptr %r1544
  br label %sc_end_604
sc_end_604:
  %r1553 = load i1, ptr %r1544
  store i64 0, ptr %r1554
  br i1 %r1553, label %if_t_605, label %if_e_606
if_t_605:
  %r1555 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1556 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1556)
  %r1557 = getelementptr inbounds i8, ptr %r1555, i64 16
  store ptr %r1556, ptr %r1557
  call void @bs_inc_rc(ptr @.str_6)
  %r1558 = getelementptr inbounds i8, ptr %r1555, i64 24
  store ptr @.str_6, ptr %r1558
  %r1559 = load ptr, ptr %r1052
  %r1560 = icmp ne ptr %r1559, %r1555
  br i1 %r1560, label %arc_d_608, label %arc_s_609
arc_d_608:
  call void @bs_dec_rc(ptr %r1559)
  br label %arc_s_609
arc_s_609:
  %r1561 = load ptr, ptr %r5
  %r1562 = icmp ne ptr %r1561, %r1555
  br i1 %r1562, label %arc_d_610, label %arc_s_611
arc_d_610:
  call void @bs_dec_rc(ptr %r1561)
  br label %arc_s_611
arc_s_611:
  ret ptr %r1555
if_e_606:
  br label %if_x_607
if_x_607:
  %r1563 = load i64, ptr %r1554
  %r1564 = inttoptr i64 %r1563 to ptr
  %r1571 = load ptr, ptr %r17
  %r1572 = call i8 @bs_str_eq(ptr %r1571, ptr @.str_169)
  %r1573 = icmp ne i8 %r1572, 0
  store i1 %r1573, ptr %r1570
  br i1 %r1573, label %sc_end_613, label %sc_rhs_612
sc_rhs_612:
  %r1574 = load ptr, ptr %r17
  %r1575 = call i8 @bs_str_eq(ptr %r1574, ptr @.str_170)
  %r1576 = icmp ne i8 %r1575, 0
  store i1 %r1576, ptr %r1570
  br label %sc_end_613
sc_end_613:
  %r1577 = load i1, ptr %r1570
  store i1 %r1577, ptr %r1569
  br i1 %r1577, label %sc_end_615, label %sc_rhs_614
sc_rhs_614:
  %r1578 = load ptr, ptr %r17
  %r1579 = call i8 @bs_str_eq(ptr %r1578, ptr @.str_171)
  %r1580 = icmp ne i8 %r1579, 0
  store i1 %r1580, ptr %r1569
  br label %sc_end_615
sc_end_615:
  %r1581 = load i1, ptr %r1569
  store i1 %r1581, ptr %r1568
  br i1 %r1581, label %sc_end_617, label %sc_rhs_616
sc_rhs_616:
  %r1582 = load ptr, ptr %r17
  %r1583 = call i8 @bs_str_eq(ptr %r1582, ptr @.str_172)
  %r1584 = icmp ne i8 %r1583, 0
  store i1 %r1584, ptr %r1568
  br label %sc_end_617
sc_end_617:
  %r1585 = load i1, ptr %r1568
  store i1 %r1585, ptr %r1567
  br i1 %r1585, label %sc_end_619, label %sc_rhs_618
sc_rhs_618:
  %r1586 = load ptr, ptr %r17
  %r1587 = call i8 @bs_str_eq(ptr %r1586, ptr @.str_165)
  %r1588 = icmp ne i8 %r1587, 0
  store i1 %r1588, ptr %r1567
  br label %sc_end_619
sc_end_619:
  %r1589 = load i1, ptr %r1567
  store i1 %r1589, ptr %r1566
  br i1 %r1589, label %sc_end_621, label %sc_rhs_620
sc_rhs_620:
  %r1590 = load ptr, ptr %r17
  %r1591 = call i8 @bs_str_eq(ptr %r1590, ptr @.str_173)
  %r1592 = icmp ne i8 %r1591, 0
  store i1 %r1592, ptr %r1566
  br label %sc_end_621
sc_end_621:
  %r1593 = load i1, ptr %r1566
  store i1 %r1593, ptr %r1565
  br i1 %r1593, label %sc_end_623, label %sc_rhs_622
sc_rhs_622:
  %r1594 = load ptr, ptr %r17
  %r1595 = call i8 @bs_str_eq(ptr %r1594, ptr @.str_174)
  %r1596 = icmp ne i8 %r1595, 0
  store i1 %r1596, ptr %r1565
  br label %sc_end_623
sc_end_623:
  %r1597 = load i1, ptr %r1565
  store i64 0, ptr %r1598
  br i1 %r1597, label %if_t_624, label %if_e_625
if_t_624:
  %r1599 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1600 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1600)
  %r1601 = getelementptr inbounds i8, ptr %r1599, i64 16
  store ptr %r1600, ptr %r1601
  call void @bs_inc_rc(ptr @.str_29)
  %r1602 = getelementptr inbounds i8, ptr %r1599, i64 24
  store ptr @.str_29, ptr %r1602
  %r1603 = load ptr, ptr %r1052
  %r1604 = icmp ne ptr %r1603, %r1599
  br i1 %r1604, label %arc_d_627, label %arc_s_628
arc_d_627:
  call void @bs_dec_rc(ptr %r1603)
  br label %arc_s_628
arc_s_628:
  %r1605 = load ptr, ptr %r5
  %r1606 = icmp ne ptr %r1605, %r1599
  br i1 %r1606, label %arc_d_629, label %arc_s_630
arc_d_629:
  call void @bs_dec_rc(ptr %r1605)
  br label %arc_s_630
arc_s_630:
  ret ptr %r1599
if_e_625:
  br label %if_x_626
if_x_626:
  %r1607 = load i64, ptr %r1598
  %r1608 = inttoptr i64 %r1607 to ptr
  %r1612 = load ptr, ptr %r17
  %r1613 = call i8 @bs_str_eq(ptr %r1612, ptr @.str_175)
  %r1614 = icmp ne i8 %r1613, 0
  store i1 %r1614, ptr %r1611
  br i1 %r1614, label %sc_end_632, label %sc_rhs_631
sc_rhs_631:
  %r1615 = load ptr, ptr %r17
  %r1616 = call i8 @bs_str_eq(ptr %r1615, ptr @.str_176)
  %r1617 = icmp ne i8 %r1616, 0
  store i1 %r1617, ptr %r1611
  br label %sc_end_632
sc_end_632:
  %r1618 = load i1, ptr %r1611
  store i1 %r1618, ptr %r1610
  br i1 %r1618, label %sc_end_634, label %sc_rhs_633
sc_rhs_633:
  %r1619 = load ptr, ptr %r17
  %r1620 = call i8 @bs_str_eq(ptr %r1619, ptr @.str_177)
  %r1621 = icmp ne i8 %r1620, 0
  store i1 %r1621, ptr %r1610
  br label %sc_end_634
sc_end_634:
  %r1622 = load i1, ptr %r1610
  store i1 %r1622, ptr %r1609
  br i1 %r1622, label %sc_end_636, label %sc_rhs_635
sc_rhs_635:
  %r1623 = load ptr, ptr %r17
  %r1624 = call i8 @bs_str_eq(ptr %r1623, ptr @.str_178)
  %r1625 = icmp ne i8 %r1624, 0
  store i1 %r1625, ptr %r1609
  br label %sc_end_636
sc_end_636:
  %r1626 = load i1, ptr %r1609
  store i64 0, ptr %r1627
  br i1 %r1626, label %if_t_637, label %if_e_638
if_t_637:
  %r1628 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1629 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1629)
  %r1630 = getelementptr inbounds i8, ptr %r1628, i64 16
  store ptr %r1629, ptr %r1630
  call void @bs_inc_rc(ptr @.str_28)
  %r1631 = getelementptr inbounds i8, ptr %r1628, i64 24
  store ptr @.str_28, ptr %r1631
  %r1632 = load ptr, ptr %r1052
  %r1633 = icmp ne ptr %r1632, %r1628
  br i1 %r1633, label %arc_d_640, label %arc_s_641
arc_d_640:
  call void @bs_dec_rc(ptr %r1632)
  br label %arc_s_641
arc_s_641:
  %r1634 = load ptr, ptr %r5
  %r1635 = icmp ne ptr %r1634, %r1628
  br i1 %r1635, label %arc_d_642, label %arc_s_643
arc_d_642:
  call void @bs_dec_rc(ptr %r1634)
  br label %arc_s_643
arc_s_643:
  ret ptr %r1628
if_e_638:
  br label %if_x_639
if_x_639:
  %r1636 = load i64, ptr %r1627
  %r1637 = inttoptr i64 %r1636 to ptr
  %r1640 = load ptr, ptr %r17
  %r1641 = call i8 @bs_str_eq(ptr %r1640, ptr @.str_179)
  %r1642 = icmp ne i8 %r1641, 0
  store i1 %r1642, ptr %r1639
  br i1 %r1642, label %sc_end_645, label %sc_rhs_644
sc_rhs_644:
  %r1643 = load ptr, ptr %r17
  %r1644 = call i8 @bs_str_eq(ptr %r1643, ptr @.str_180)
  %r1645 = icmp ne i8 %r1644, 0
  store i1 %r1645, ptr %r1639
  br label %sc_end_645
sc_end_645:
  %r1646 = load i1, ptr %r1639
  store i1 %r1646, ptr %r1638
  br i1 %r1646, label %sc_end_647, label %sc_rhs_646
sc_rhs_646:
  %r1647 = load ptr, ptr %r17
  %r1648 = call i8 @bs_str_eq(ptr %r1647, ptr @.str_160)
  %r1649 = icmp ne i8 %r1648, 0
  store i1 %r1649, ptr %r1638
  br label %sc_end_647
sc_end_647:
  %r1650 = load i1, ptr %r1638
  store i64 0, ptr %r1651
  br i1 %r1650, label %if_t_648, label %if_e_649
if_t_648:
  %r1652 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1653 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1653)
  %r1654 = getelementptr inbounds i8, ptr %r1652, i64 16
  store ptr %r1653, ptr %r1654
  call void @bs_inc_rc(ptr @.str_78)
  %r1655 = getelementptr inbounds i8, ptr %r1652, i64 24
  store ptr @.str_78, ptr %r1655
  %r1656 = load ptr, ptr %r1052
  %r1657 = icmp ne ptr %r1656, %r1652
  br i1 %r1657, label %arc_d_651, label %arc_s_652
arc_d_651:
  call void @bs_dec_rc(ptr %r1656)
  br label %arc_s_652
arc_s_652:
  %r1658 = load ptr, ptr %r5
  %r1659 = icmp ne ptr %r1658, %r1652
  br i1 %r1659, label %arc_d_653, label %arc_s_654
arc_d_653:
  call void @bs_dec_rc(ptr %r1658)
  br label %arc_s_654
arc_s_654:
  ret ptr %r1652
if_e_649:
  br label %if_x_650
if_x_650:
  %r1660 = load i64, ptr %r1651
  %r1661 = inttoptr i64 %r1660 to ptr
  %r1665 = load ptr, ptr %r17
  %r1666 = call i8 @bs_str_eq(ptr %r1665, ptr @.str_168)
  %r1667 = icmp ne i8 %r1666, 0
  store i1 %r1667, ptr %r1664
  br i1 %r1667, label %sc_end_656, label %sc_rhs_655
sc_rhs_655:
  %r1668 = load ptr, ptr %r17
  %r1669 = call i8 @bs_str_eq(ptr %r1668, ptr @.str_161)
  %r1670 = icmp ne i8 %r1669, 0
  store i1 %r1670, ptr %r1664
  br label %sc_end_656
sc_end_656:
  %r1671 = load i1, ptr %r1664
  store i1 %r1671, ptr %r1663
  br i1 %r1671, label %sc_end_658, label %sc_rhs_657
sc_rhs_657:
  %r1672 = load ptr, ptr %r17
  %r1673 = call i8 @bs_str_eq(ptr %r1672, ptr @.str_181)
  %r1674 = icmp ne i8 %r1673, 0
  store i1 %r1674, ptr %r1663
  br label %sc_end_658
sc_end_658:
  %r1675 = load i1, ptr %r1663
  store i1 %r1675, ptr %r1662
  br i1 %r1675, label %sc_end_660, label %sc_rhs_659
sc_rhs_659:
  %r1676 = load ptr, ptr %r17
  %r1677 = call i8 @bs_str_eq(ptr %r1676, ptr @.str_182)
  %r1678 = icmp ne i8 %r1677, 0
  store i1 %r1678, ptr %r1662
  br label %sc_end_660
sc_end_660:
  %r1679 = load i1, ptr %r1662
  store i64 0, ptr %r1680
  br i1 %r1679, label %if_t_661, label %if_e_662
if_t_661:
  %r1681 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1682 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1682)
  %r1683 = getelementptr inbounds i8, ptr %r1681, i64 16
  store ptr %r1682, ptr %r1683
  %r1684 = load ptr, ptr %r1052
  %r1685 = getelementptr inbounds i8, ptr %r1684, i64 24
  %r1686 = load ptr, ptr %r1685
  call void @bs_inc_rc(ptr %r1686)
  %r1687 = getelementptr inbounds i8, ptr %r1681, i64 24
  store ptr %r1686, ptr %r1687
  %r1688 = load ptr, ptr %r1052
  %r1689 = icmp ne ptr %r1688, %r1681
  br i1 %r1689, label %arc_d_664, label %arc_s_665
arc_d_664:
  call void @bs_dec_rc(ptr %r1688)
  br label %arc_s_665
arc_s_665:
  %r1690 = load ptr, ptr %r5
  %r1691 = icmp ne ptr %r1690, %r1681
  br i1 %r1691, label %arc_d_666, label %arc_s_667
arc_d_666:
  call void @bs_dec_rc(ptr %r1690)
  br label %arc_s_667
arc_s_667:
  ret ptr %r1681
if_e_662:
  br label %if_x_663
if_x_663:
  %r1692 = load i64, ptr %r1680
  %r1693 = inttoptr i64 %r1692 to ptr
  %r1694 = load ptr, ptr %r17
  %r1695 = call i8 @bs_str_eq(ptr %r1694, ptr @.str_183)
  %r1696 = icmp ne i8 %r1695, 0
  store i64 0, ptr %r1697
  br i1 %r1696, label %if_t_668, label %if_e_669
if_t_668:
  %r1698 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1699 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1699)
  %r1700 = getelementptr inbounds i8, ptr %r1698, i64 16
  store ptr %r1699, ptr %r1700
  call void @bs_inc_rc(ptr @.str_9)
  %r1701 = getelementptr inbounds i8, ptr %r1698, i64 24
  store ptr @.str_9, ptr %r1701
  %r1702 = load ptr, ptr %r1052
  %r1703 = icmp ne ptr %r1702, %r1698
  br i1 %r1703, label %arc_d_671, label %arc_s_672
arc_d_671:
  call void @bs_dec_rc(ptr %r1702)
  br label %arc_s_672
arc_s_672:
  %r1704 = load ptr, ptr %r5
  %r1705 = icmp ne ptr %r1704, %r1698
  br i1 %r1705, label %arc_d_673, label %arc_s_674
arc_d_673:
  call void @bs_dec_rc(ptr %r1704)
  br label %arc_s_674
arc_s_674:
  ret ptr %r1698
if_e_669:
  br label %if_x_670
if_x_670:
  %r1706 = load i64, ptr %r1697
  %r1707 = inttoptr i64 %r1706 to ptr
  %r1708 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1709 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1709)
  %r1710 = getelementptr inbounds i8, ptr %r1708, i64 16
  store ptr %r1709, ptr %r1710
  call void @bs_inc_rc(ptr @.str_5)
  %r1711 = getelementptr inbounds i8, ptr %r1708, i64 24
  store ptr @.str_5, ptr %r1711
  %r1712 = load ptr, ptr %r1052
  %r1713 = icmp ne ptr %r1712, %r1708
  br i1 %r1713, label %arc_d_675, label %arc_s_676
arc_d_675:
  call void @bs_dec_rc(ptr %r1712)
  br label %arc_s_676
arc_s_676:
  %r1714 = load ptr, ptr %r5
  %r1715 = icmp ne ptr %r1714, %r1708
  br i1 %r1715, label %arc_d_677, label %arc_s_678
arc_d_677:
  call void @bs_dec_rc(ptr %r1714)
  br label %arc_s_678
arc_s_678:
  ret ptr %r1708
if_e_5:
  br label %if_x_6
if_x_6:
  %r1716 = load i64, ptr %r19
  %r1717 = inttoptr i64 %r1716 to ptr
  %r1718 = ptrtoint ptr %r1717 to i64
  store i64 %r1718, ptr %r7
  br label %m_end_1
m_next_3:
  %r1719 = getelementptr inbounds i8, ptr %r6, i64 16
  %r1720 = load i64, ptr %r1719
  %r1721 = icmp eq i64 %r1720, 15
  br i1 %r1721, label %m_arm_679, label %m_next_680
m_arm_679:
  %r1722 = getelementptr inbounds i8, ptr %r6, i64 24
  %r1723 = load i64, ptr %r1722
  %r1725 = inttoptr i64 %r1723 to ptr
  store ptr %r1725, ptr %r1724
  store i64 0, ptr %r1726
  br i1 true, label %if_t_681, label %if_e_682
if_t_681:
  %r1727 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1727, ptr %r1728
  %r1729 = load ptr, ptr %r3
  %r1730 = getelementptr inbounds i8, ptr %r1729, i64 12
  %r1731 = load i32, ptr %r1730
  %r1732 = zext i32 %r1731 to i64
  %r1733 = getelementptr inbounds i8, ptr %r1729, i64 24
  %r1734 = load ptr, ptr %r1733
  store i64 0, ptr %r1735
  br label %f_c_684
f_c_684:
  %r1737 = load i64, ptr %r1735
  %r1738 = icmp slt i64 %r1737, %r1732
  br i1 %r1738, label %f_b_685, label %f_e_687
f_b_685:
  %r1739 = getelementptr inbounds i64, ptr %r1734, i64 %r1737
  %r1740 = load i64, ptr %r1739
  %r1741 = inttoptr i64 %r1740 to ptr
  store ptr %r1741, ptr %r1736
  %r1742 = load ptr, ptr %r5
  %r1743 = load ptr, ptr %r1736
  %r1744 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1742, ptr %r1743)
  store ptr %r1744, ptr %r1745
  %r1746 = load ptr, ptr %r1745
  %r1747 = getelementptr inbounds i8, ptr %r1746, i64 16
  %r1748 = load ptr, ptr %r1747
  call void @bs_inc_rc(ptr %r1748)
  store ptr %r1748, ptr %r5
  %r1749 = load ptr, ptr %r1728
  %r1750 = load ptr, ptr %r1745
  %r1751 = getelementptr inbounds i8, ptr %r1750, i64 24
  %r1752 = load ptr, ptr %r1751
  call void @bs_inc_rc(ptr %r1752)
  %r1753 = ptrtoint ptr %r1752 to i64
  %r1754 = call ptr @bs_list_push(ptr %r1749, i64 %r1753)
  store ptr %r1754, ptr %r1728
  %r1755 = load ptr, ptr %r1745
  call void @bs_dec_rc(ptr %r1755)
  br label %f_s_686
f_s_686:
  %r1756 = add i64 %r1737, 1
  store i64 %r1756, ptr %r1735
  br label %f_c_684
f_e_687:
  %r1757 = load ptr, ptr %r5
  %r1758 = getelementptr inbounds i8, ptr %r1757, i64 56
  %r1759 = load ptr, ptr %r1758
  %r1760 = load ptr, ptr %r1724
  %r1761 = call i8 @bs_map_has(ptr %r1759, ptr %r1760)
  %r1762 = icmp ne i8 %r1761, 0
  store i64 0, ptr %r1763
  br i1 %r1762, label %if_t_688, label %if_e_689
if_t_688:
  %r1764 = load ptr, ptr %r5
  %r1765 = getelementptr inbounds i8, ptr %r1764, i64 56
  %r1766 = load ptr, ptr %r1765
  %r1767 = load ptr, ptr %r1724
  %r1768 = call ptr @bs_map_get(ptr %r1766, ptr %r1767)
  %r1769 = getelementptr inbounds i8, ptr %r1768, i64 16
  %r1770 = load i64, ptr %r1769
  %r1771 = icmp eq i64 %r1770, 0
  br i1 %r1771, label %coal_fb_691, label %coal_ok_692
coal_fb_691:
  store ptr @.str_3, ptr %r1772
  br label %coal_end_693
coal_ok_692:
  %r1773 = getelementptr inbounds i8, ptr %r1768, i64 24
  %r1774 = load i64, ptr %r1773
  %r1775 = inttoptr i64 %r1774 to ptr
  store ptr %r1775, ptr %r1772
  br label %coal_end_693
coal_end_693:
  %r1776 = load ptr, ptr %r1772
  store ptr %r1776, ptr %r1777
  call void @bs_inc_rc(ptr %r1776)
  %r1778 = load ptr, ptr %r1777
  %r1779 = call i8 @bs_str_starts_with(ptr %r1778, ptr @.str_15)
  %r1780 = icmp ne i8 %r1779, 0
  store i64 0, ptr %r1781
  br i1 %r1780, label %if_t_694, label %if_e_695
if_t_694:
  %r1782 = load ptr, ptr %r1777
  %r1783 = call i8 @bs_str_contains(ptr %r1782, ptr @.str_184)
  %r1784 = icmp ne i8 %r1783, 0
  store i64 0, ptr %r1785
  br i1 %r1784, label %if_t_697, label %if_e_698
if_t_697:
  %r1786 = load ptr, ptr %r1777
  %r1787 = call i64 @bs_str_index_of(ptr %r1786, ptr @.str_184)
  store i64 %r1787, ptr %r1788
  %r1789 = load ptr, ptr %r1777
  %r1790 = load i64, ptr %r1788
  %r1791 = add i64 %r1790, 2
  %r1792 = load ptr, ptr %r1777
  %r1793 = getelementptr inbounds i8, ptr %r1792, i64 12
  %r1794 = load i32, ptr %r1793
  %r1795 = zext i32 %r1794 to i64
  %r1796 = call ptr @bs_str_slice(ptr %r1789, i64 %r1791, i64 %r1795)
  %r1797 = ptrtoint ptr %r1796 to i64
  store i64 %r1797, ptr %r1785
  br label %if_x_699
if_e_698:
  %r1798 = ptrtoint ptr @.str_5 to i64
  store i64 %r1798, ptr %r1785
  br label %if_x_699
if_x_699:
  %r1799 = load i64, ptr %r1785
  %r1800 = inttoptr i64 %r1799 to ptr
  store ptr %r1800, ptr %r1801
  call void @bs_inc_rc(ptr %r1800)
  %r1802 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1803 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1803)
  %r1804 = getelementptr inbounds i8, ptr %r1802, i64 16
  store ptr %r1803, ptr %r1804
  %r1805 = load ptr, ptr %r1801
  call void @bs_inc_rc(ptr %r1805)
  %r1806 = getelementptr inbounds i8, ptr %r1802, i64 24
  store ptr %r1805, ptr %r1806
  %r1807 = load ptr, ptr %r1801
  %r1808 = icmp ne ptr %r1807, %r1802
  br i1 %r1808, label %arc_d_700, label %arc_s_701
arc_d_700:
  call void @bs_dec_rc(ptr %r1807)
  br label %arc_s_701
arc_s_701:
  %r1809 = load ptr, ptr %r1777
  %r1810 = icmp ne ptr %r1809, %r1802
  br i1 %r1810, label %arc_d_702, label %arc_s_703
arc_d_702:
  call void @bs_dec_rc(ptr %r1809)
  br label %arc_s_703
arc_s_703:
  %r1811 = load ptr, ptr %r1728
  %r1812 = icmp ne ptr %r1811, %r1802
  br i1 %r1812, label %arc_d_704, label %arc_s_705
arc_d_704:
  call void @bs_dec_rc(ptr %r1811)
  br label %arc_s_705
arc_s_705:
  %r1813 = load ptr, ptr %r5
  %r1814 = icmp ne ptr %r1813, %r1802
  br i1 %r1814, label %arc_d_706, label %arc_s_707
arc_d_706:
  call void @bs_dec_rc(ptr %r1813)
  br label %arc_s_707
arc_s_707:
  ret ptr %r1802
if_e_695:
  br label %if_x_696
if_x_696:
  %r1815 = load i64, ptr %r1781
  %r1816 = inttoptr i64 %r1815 to ptr
  call void @bs_inc_rc(ptr %r1816)
  %r1817 = load ptr, ptr %r1777
  %r1818 = icmp ne ptr %r1817, %r1816
  br i1 %r1818, label %arc_d_708, label %arc_s_709
arc_d_708:
  call void @bs_dec_rc(ptr %r1817)
  br label %arc_s_709
arc_s_709:
  %r1819 = ptrtoint ptr %r1816 to i64
  store i64 %r1819, ptr %r1763
  br label %if_x_690
if_e_689:
  br label %if_x_690
if_x_690:
  %r1820 = load i64, ptr %r1763
  %r1821 = inttoptr i64 %r1820 to ptr
  %r1824 = load ptr, ptr %r1724
  %r1825 = call i8 @bs_str_eq(ptr %r1824, ptr @.str_38)
  %r1826 = icmp ne i8 %r1825, 0
  store i1 %r1826, ptr %r1823
  br i1 %r1826, label %sc_end_711, label %sc_rhs_710
sc_rhs_710:
  %r1827 = load ptr, ptr %r1724
  %r1828 = call i8 @bs_str_eq(ptr %r1827, ptr @.str_183)
  %r1829 = icmp ne i8 %r1828, 0
  store i1 %r1829, ptr %r1823
  br label %sc_end_711
sc_end_711:
  %r1830 = load i1, ptr %r1823
  store i1 %r1830, ptr %r1822
  br i1 %r1830, label %sc_end_713, label %sc_rhs_712
sc_rhs_712:
  %r1831 = load ptr, ptr %r1724
  %r1832 = call i8 @bs_str_eq(ptr %r1831, ptr @.str_182)
  %r1833 = icmp ne i8 %r1832, 0
  store i1 %r1833, ptr %r1822
  br label %sc_end_713
sc_end_713:
  %r1834 = load i1, ptr %r1822
  store i64 0, ptr %r1835
  br i1 %r1834, label %if_t_714, label %if_e_715
if_t_714:
  %r1836 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1837 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1837)
  %r1838 = getelementptr inbounds i8, ptr %r1836, i64 16
  store ptr %r1837, ptr %r1838
  call void @bs_inc_rc(ptr @.str_5)
  %r1839 = getelementptr inbounds i8, ptr %r1836, i64 24
  store ptr @.str_5, ptr %r1839
  %r1840 = load ptr, ptr %r1728
  %r1841 = icmp ne ptr %r1840, %r1836
  br i1 %r1841, label %arc_d_717, label %arc_s_718
arc_d_717:
  call void @bs_dec_rc(ptr %r1840)
  br label %arc_s_718
arc_s_718:
  %r1842 = load ptr, ptr %r5
  %r1843 = icmp ne ptr %r1842, %r1836
  br i1 %r1843, label %arc_d_719, label %arc_s_720
arc_d_719:
  call void @bs_dec_rc(ptr %r1842)
  br label %arc_s_720
arc_s_720:
  ret ptr %r1836
if_e_715:
  br label %if_x_716
if_x_716:
  %r1844 = load i64, ptr %r1835
  %r1845 = inttoptr i64 %r1844 to ptr
  %r1846 = load ptr, ptr %r5
  %r1847 = getelementptr inbounds i8, ptr %r1846, i64 96
  %r1848 = load ptr, ptr %r1847
  %r1849 = load ptr, ptr %r1724
  %r1850 = call i8 @bs_map_has(ptr %r1848, ptr %r1849)
  %r1851 = icmp ne i8 %r1850, 0
  store i64 0, ptr %r1852
  br i1 %r1851, label %if_t_721, label %if_e_722
if_t_721:
  %r1853 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1854 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1854)
  %r1855 = getelementptr inbounds i8, ptr %r1853, i64 16
  store ptr %r1854, ptr %r1855
  %r1856 = load ptr, ptr %r5
  %r1857 = getelementptr inbounds i8, ptr %r1856, i64 96
  %r1858 = load ptr, ptr %r1857
  %r1859 = load ptr, ptr %r1724
  %r1860 = call ptr @bs_map_get(ptr %r1858, ptr %r1859)
  %r1861 = getelementptr inbounds i8, ptr %r1860, i64 16
  %r1862 = load i64, ptr %r1861
  %r1863 = icmp eq i64 %r1862, 0
  br i1 %r1863, label %coal_fb_724, label %coal_ok_725
coal_fb_724:
  store ptr @.str_5, ptr %r1864
  br label %coal_end_726
coal_ok_725:
  %r1865 = getelementptr inbounds i8, ptr %r1860, i64 24
  %r1866 = load i64, ptr %r1865
  %r1867 = inttoptr i64 %r1866 to ptr
  store ptr %r1867, ptr %r1864
  br label %coal_end_726
coal_end_726:
  %r1868 = load ptr, ptr %r1864
  call void @bs_inc_rc(ptr %r1868)
  %r1869 = getelementptr inbounds i8, ptr %r1853, i64 24
  store ptr %r1868, ptr %r1869
  %r1870 = load ptr, ptr %r1728
  %r1871 = icmp ne ptr %r1870, %r1853
  br i1 %r1871, label %arc_d_727, label %arc_s_728
arc_d_727:
  call void @bs_dec_rc(ptr %r1870)
  br label %arc_s_728
arc_s_728:
  %r1872 = load ptr, ptr %r5
  %r1873 = icmp ne ptr %r1872, %r1853
  br i1 %r1873, label %arc_d_729, label %arc_s_730
arc_d_729:
  call void @bs_dec_rc(ptr %r1872)
  br label %arc_s_730
arc_s_730:
  ret ptr %r1853
if_e_722:
  br label %if_x_723
if_x_723:
  %r1874 = load i64, ptr %r1852
  %r1875 = inttoptr i64 %r1874 to ptr
  %r1876 = load ptr, ptr %r5
  %r1877 = getelementptr inbounds i8, ptr %r1876, i64 72
  %r1878 = load ptr, ptr %r1877
  %r1879 = load ptr, ptr %r1724
  %r1880 = call i8 @bs_map_has(ptr %r1878, ptr %r1879)
  %r1881 = icmp ne i8 %r1880, 0
  store i64 0, ptr %r1882
  br i1 %r1881, label %if_t_731, label %if_e_732
if_t_731:
  %r1883 = load ptr, ptr %r5
  %r1884 = getelementptr inbounds i8, ptr %r1883, i64 72
  %r1885 = load ptr, ptr %r1884
  %r1886 = load ptr, ptr %r1724
  %r1887 = call ptr @bs_map_get(ptr %r1885, ptr %r1886)
  %r1888 = getelementptr inbounds i8, ptr %r1887, i64 16
  %r1889 = load i64, ptr %r1888
  %r1890 = icmp eq i64 %r1889, 0
  br i1 %r1890, label %coal_fb_734, label %coal_ok_735
coal_fb_734:
  %r1892 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1892, ptr %r1891
  br label %coal_end_736
coal_ok_735:
  %r1893 = getelementptr inbounds i8, ptr %r1887, i64 24
  %r1894 = load i64, ptr %r1893
  %r1895 = inttoptr i64 %r1894 to ptr
  store ptr %r1895, ptr %r1891
  br label %coal_end_736
coal_end_736:
  %r1896 = load ptr, ptr %r1891
  store ptr %r1896, ptr %r1897
  call void @bs_inc_rc(ptr %r1896)
  %r1898 = load ptr, ptr %r3
  %r1899 = getelementptr inbounds i8, ptr %r1898, i64 12
  %r1900 = load i32, ptr %r1899
  %r1901 = zext i32 %r1900 to i64
  %r1902 = load ptr, ptr %r1897
  %r1903 = getelementptr inbounds i8, ptr %r1902, i64 12
  %r1904 = load i32, ptr %r1903
  %r1905 = zext i32 %r1904 to i64
  %r1906 = icmp ne i64 %r1901, %r1905
  store i64 0, ptr %r1907
  br i1 %r1906, label %if_t_737, label %if_e_738
if_t_737:
  %r1908 = load ptr, ptr %r1897
  %r1909 = getelementptr inbounds i8, ptr %r1908, i64 12
  %r1910 = load i32, ptr %r1909
  %r1911 = zext i32 %r1910 to i64
  store i64 %r1911, ptr %r1912
  %r1913 = load ptr, ptr %r3
  %r1914 = getelementptr inbounds i8, ptr %r1913, i64 12
  %r1915 = load i32, ptr %r1914
  %r1916 = zext i32 %r1915 to i64
  store i64 %r1916, ptr %r1917
  %r1918 = load ptr, ptr %r5
  %r1919 = load ptr, ptr %r5
  %r1920 = getelementptr inbounds i8, ptr %r1919, i64 16
  %r1921 = load ptr, ptr %r1920
  %r1922 = call ptr @bs_str_concat(ptr @.str_185, ptr %r1921)
  %r1923 = call ptr @bs_str_concat(ptr %r1922, ptr @.str_49)
  %r1924 = load ptr, ptr %r5
  %r1925 = getelementptr inbounds i8, ptr %r1924, i64 24
  %r1926 = load ptr, ptr %r1925
  %r1927 = call ptr @bs_str_concat(ptr %r1923, ptr %r1926)
  %r1928 = call ptr @bs_str_concat(ptr %r1927, ptr @.str_186)
  %r1929 = load ptr, ptr %r1724
  %r1930 = call ptr @bs_str_concat(ptr %r1928, ptr %r1929)
  %r1931 = call ptr @bs_str_concat(ptr %r1930, ptr @.str_187)
  %r1932 = load i64, ptr %r1912
  %r1933 = call ptr @bs_int_to_str(i64 %r1932)
  %r1934 = call ptr @bs_str_concat(ptr %r1931, ptr %r1933)
  %r1935 = call ptr @bs_str_concat(ptr %r1934, ptr @.str_188)
  %r1936 = load i64, ptr %r1917
  %r1937 = call ptr @bs_int_to_str(i64 %r1936)
  %r1938 = call ptr @bs_str_concat(ptr %r1935, ptr %r1937)
  %r1939 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1918, ptr %r1938)
  store ptr %r1939, ptr %r5
  store i64 0, ptr %r1907
  br label %if_x_739
if_e_738:
  store i64 0, ptr %r1940
  br label %w_c_740
w_c_740:
  %r1941 = load i64, ptr %r1940
  %r1942 = load ptr, ptr %r1897
  %r1943 = getelementptr inbounds i8, ptr %r1942, i64 12
  %r1944 = load i32, ptr %r1943
  %r1945 = zext i32 %r1944 to i64
  %r1946 = icmp slt i64 %r1941, %r1945
  br i1 %r1946, label %w_b_741, label %w_e_742
w_b_741:
  %r1947 = load ptr, ptr %r1897
  %r1948 = load i64, ptr %r1940
  %r1949 = getelementptr inbounds i8, ptr %r1947, i64 24
  %r1950 = load ptr, ptr %r1949
  %r1951 = getelementptr inbounds i64, ptr %r1950, i64 %r1948
  %r1952 = load i64, ptr %r1951
  %r1953 = inttoptr i64 %r1952 to ptr
  %r1954 = getelementptr inbounds i8, ptr %r1953, i64 24
  %r1955 = load ptr, ptr %r1954
  %r1956 = load ptr, ptr %r1728
  %r1957 = load i64, ptr %r1940
  %r1958 = getelementptr inbounds i8, ptr %r1956, i64 24
  %r1959 = load ptr, ptr %r1958
  %r1960 = getelementptr inbounds i64, ptr %r1959, i64 %r1957
  %r1961 = load i64, ptr %r1960
  %r1962 = inttoptr i64 %r1961 to ptr
  %r1963 = call i1 @bs_fn_core_check_bs_types_compatible(ptr %r1955, ptr %r1962)
  %r1965 = xor i1 %r1963, true
  store i64 0, ptr %r1966
  br i1 %r1965, label %if_t_743, label %if_e_744
if_t_743:
  %r1967 = load ptr, ptr %r1897
  %r1968 = load i64, ptr %r1940
  %r1969 = getelementptr inbounds i8, ptr %r1967, i64 24
  %r1970 = load ptr, ptr %r1969
  %r1971 = getelementptr inbounds i64, ptr %r1970, i64 %r1968
  %r1972 = load i64, ptr %r1971
  %r1973 = inttoptr i64 %r1972 to ptr
  %r1974 = getelementptr inbounds i8, ptr %r1973, i64 16
  %r1975 = load ptr, ptr %r1974
  store ptr %r1975, ptr %r1976
  call void @bs_inc_rc(ptr %r1975)
  %r1977 = load ptr, ptr %r1897
  %r1978 = load i64, ptr %r1940
  %r1979 = getelementptr inbounds i8, ptr %r1977, i64 24
  %r1980 = load ptr, ptr %r1979
  %r1981 = getelementptr inbounds i64, ptr %r1980, i64 %r1978
  %r1982 = load i64, ptr %r1981
  %r1983 = inttoptr i64 %r1982 to ptr
  %r1984 = getelementptr inbounds i8, ptr %r1983, i64 24
  %r1985 = load ptr, ptr %r1984
  store ptr %r1985, ptr %r1986
  call void @bs_inc_rc(ptr %r1985)
  %r1987 = load ptr, ptr %r1728
  %r1988 = load i64, ptr %r1940
  %r1989 = getelementptr inbounds i8, ptr %r1987, i64 24
  %r1990 = load ptr, ptr %r1989
  %r1991 = getelementptr inbounds i64, ptr %r1990, i64 %r1988
  %r1992 = load i64, ptr %r1991
  %r1993 = inttoptr i64 %r1992 to ptr
  store ptr %r1993, ptr %r1994
  call void @bs_inc_rc(ptr %r1993)
  %r1995 = load ptr, ptr %r5
  %r1996 = load ptr, ptr %r5
  %r1997 = getelementptr inbounds i8, ptr %r1996, i64 16
  %r1998 = load ptr, ptr %r1997
  %r1999 = call ptr @bs_str_concat(ptr @.str_189, ptr %r1998)
  %r2000 = call ptr @bs_str_concat(ptr %r1999, ptr @.str_49)
  %r2001 = load ptr, ptr %r5
  %r2002 = getelementptr inbounds i8, ptr %r2001, i64 24
  %r2003 = load ptr, ptr %r2002
  %r2004 = call ptr @bs_str_concat(ptr %r2000, ptr %r2003)
  %r2005 = call ptr @bs_str_concat(ptr %r2004, ptr @.str_190)
  %r2006 = load ptr, ptr %r1976
  %r2007 = call ptr @bs_str_concat(ptr %r2005, ptr %r2006)
  %r2008 = call ptr @bs_str_concat(ptr %r2007, ptr @.str_191)
  %r2009 = load ptr, ptr %r1724
  %r2010 = call ptr @bs_str_concat(ptr %r2008, ptr %r2009)
  %r2011 = call ptr @bs_str_concat(ptr %r2010, ptr @.str_192)
  %r2012 = load ptr, ptr %r1986
  %r2013 = call ptr @bs_str_concat(ptr %r2011, ptr %r2012)
  %r2014 = call ptr @bs_str_concat(ptr %r2013, ptr @.str_193)
  %r2015 = load ptr, ptr %r1994
  %r2016 = call ptr @bs_str_concat(ptr %r2014, ptr %r2015)
  %r2017 = call ptr @bs_str_concat(ptr %r2016, ptr @.str_52)
  %r2018 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1995, ptr %r2017)
  store ptr %r2018, ptr %r5
  %r2019 = load ptr, ptr %r1994
  call void @bs_dec_rc(ptr %r2019)
  %r2020 = load ptr, ptr %r1986
  call void @bs_dec_rc(ptr %r2020)
  %r2021 = load ptr, ptr %r1976
  call void @bs_dec_rc(ptr %r2021)
  store i64 0, ptr %r1966
  br label %if_x_745
if_e_744:
  br label %if_x_745
if_x_745:
  %r2022 = load i64, ptr %r1966
  %r2023 = load i64, ptr %r1940
  %r2024 = add i64 %r2023, 1
  store i64 %r2024, ptr %r1940
  br label %w_c_740
w_e_742:
  store i64 0, ptr %r1907
  br label %if_x_739
if_x_739:
  %r2025 = load i64, ptr %r1907
  %r2026 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r2027 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2027)
  %r2028 = getelementptr inbounds i8, ptr %r2026, i64 16
  store ptr %r2027, ptr %r2028
  %r2029 = load ptr, ptr %r5
  %r2030 = getelementptr inbounds i8, ptr %r2029, i64 80
  %r2031 = load ptr, ptr %r2030
  %r2032 = load ptr, ptr %r1724
  %r2033 = call ptr @bs_map_get(ptr %r2031, ptr %r2032)
  %r2034 = getelementptr inbounds i8, ptr %r2033, i64 16
  %r2035 = load i64, ptr %r2034
  %r2036 = icmp eq i64 %r2035, 0
  br i1 %r2036, label %coal_fb_746, label %coal_ok_747
coal_fb_746:
  store ptr @.str_5, ptr %r2037
  br label %coal_end_748
coal_ok_747:
  %r2038 = getelementptr inbounds i8, ptr %r2033, i64 24
  %r2039 = load i64, ptr %r2038
  %r2040 = inttoptr i64 %r2039 to ptr
  store ptr %r2040, ptr %r2037
  br label %coal_end_748
coal_end_748:
  %r2041 = load ptr, ptr %r2037
  call void @bs_inc_rc(ptr %r2041)
  %r2042 = getelementptr inbounds i8, ptr %r2026, i64 24
  store ptr %r2041, ptr %r2042
  %r2043 = load ptr, ptr %r1897
  %r2044 = icmp ne ptr %r2043, %r2026
  br i1 %r2044, label %arc_d_749, label %arc_s_750
arc_d_749:
  call void @bs_dec_rc(ptr %r2043)
  br label %arc_s_750
arc_s_750:
  %r2045 = load ptr, ptr %r1728
  %r2046 = icmp ne ptr %r2045, %r2026
  br i1 %r2046, label %arc_d_751, label %arc_s_752
arc_d_751:
  call void @bs_dec_rc(ptr %r2045)
  br label %arc_s_752
arc_s_752:
  %r2047 = load ptr, ptr %r5
  %r2048 = icmp ne ptr %r2047, %r2026
  br i1 %r2048, label %arc_d_753, label %arc_s_754
arc_d_753:
  call void @bs_dec_rc(ptr %r2047)
  br label %arc_s_754
arc_s_754:
  ret ptr %r2026
if_e_732:
  br label %if_x_733
if_x_733:
  %r2049 = load i64, ptr %r1882
  %r2050 = inttoptr i64 %r2049 to ptr
  %r2051 = load ptr, ptr %r1724
  %r2052 = load ptr, ptr %r5
  %r2053 = getelementptr inbounds i8, ptr %r2052, i64 80
  %r2054 = load ptr, ptr %r2053
  %r2055 = call ptr @bs_map_keys(ptr %r2054)
  %r2056 = call ptr @bs_fn_core_check_bs_suggest_similar(ptr %r2051, ptr %r2055)
  store ptr %r2056, ptr %r2057
  %r2058 = load ptr, ptr %r5
  %r2059 = load ptr, ptr %r5
  %r2060 = getelementptr inbounds i8, ptr %r2059, i64 16
  %r2061 = load ptr, ptr %r2060
  %r2062 = call ptr @bs_str_concat(ptr @.str_194, ptr %r2061)
  %r2063 = call ptr @bs_str_concat(ptr %r2062, ptr @.str_49)
  %r2064 = load ptr, ptr %r5
  %r2065 = getelementptr inbounds i8, ptr %r2064, i64 24
  %r2066 = load ptr, ptr %r2065
  %r2067 = call ptr @bs_str_concat(ptr %r2063, ptr %r2066)
  %r2068 = call ptr @bs_str_concat(ptr %r2067, ptr @.str_195)
  %r2069 = load ptr, ptr %r1724
  %r2070 = call ptr @bs_str_concat(ptr %r2068, ptr %r2069)
  %r2071 = call ptr @bs_str_concat(ptr %r2070, ptr @.str_52)
  %r2072 = load ptr, ptr %r2057
  %r2073 = call ptr @bs_str_concat(ptr %r2071, ptr %r2072)
  %r2074 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r2058, ptr %r2073)
  store ptr %r2074, ptr %r5
  %r2075 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r2076 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2076)
  %r2077 = getelementptr inbounds i8, ptr %r2075, i64 16
  store ptr %r2076, ptr %r2077
  call void @bs_inc_rc(ptr @.str_5)
  %r2078 = getelementptr inbounds i8, ptr %r2075, i64 24
  store ptr @.str_5, ptr %r2078
  %r2079 = load ptr, ptr %r2057
  %r2080 = icmp ne ptr %r2079, %r2075
  br i1 %r2080, label %arc_d_755, label %arc_s_756
arc_d_755:
  call void @bs_dec_rc(ptr %r2079)
  br label %arc_s_756
arc_s_756:
  %r2081 = load ptr, ptr %r1728
  %r2082 = icmp ne ptr %r2081, %r2075
  br i1 %r2082, label %arc_d_757, label %arc_s_758
arc_d_757:
  call void @bs_dec_rc(ptr %r2081)
  br label %arc_s_758
arc_s_758:
  %r2083 = ptrtoint ptr %r2075 to i64
  store i64 %r2083, ptr %r1726
  br label %if_x_683
if_e_682:
  br label %if_x_683
if_x_683:
  %r2084 = load i64, ptr %r1726
  %r2085 = inttoptr i64 %r2084 to ptr
  %r2086 = ptrtoint ptr %r2085 to i64
  store i64 %r2086, ptr %r7
  br label %m_end_1
m_next_680:
  store i64 0, ptr %r2087
  br i1 true, label %if_t_759, label %if_e_760
if_t_759:
  %r2088 = load ptr, ptr %r3
  %r2089 = getelementptr inbounds i8, ptr %r2088, i64 12
  %r2090 = load i32, ptr %r2089
  %r2091 = zext i32 %r2090 to i64
  %r2092 = getelementptr inbounds i8, ptr %r2088, i64 24
  %r2093 = load ptr, ptr %r2092
  store i64 0, ptr %r2094
  br label %f_c_762
f_c_762:
  %r2096 = load i64, ptr %r2094
  %r2097 = icmp slt i64 %r2096, %r2091
  br i1 %r2097, label %f_b_763, label %f_e_765
f_b_763:
  %r2098 = getelementptr inbounds i64, ptr %r2093, i64 %r2096
  %r2099 = load i64, ptr %r2098
  %r2100 = inttoptr i64 %r2099 to ptr
  store ptr %r2100, ptr %r2095
  %r2101 = load ptr, ptr %r5
  %r2102 = load ptr, ptr %r2095
  %r2103 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r2101, ptr %r2102)
  store ptr %r2103, ptr %r2104
  %r2105 = load ptr, ptr %r2104
  %r2106 = getelementptr inbounds i8, ptr %r2105, i64 16
  %r2107 = load ptr, ptr %r2106
  call void @bs_inc_rc(ptr %r2107)
  store ptr %r2107, ptr %r5
  %r2108 = load ptr, ptr %r2104
  call void @bs_dec_rc(ptr %r2108)
  br label %f_s_764
f_s_764:
  %r2109 = add i64 %r2096, 1
  store i64 %r2109, ptr %r2094
  br label %f_c_762
f_e_765:
  %r2110 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r2111 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2111)
  %r2112 = getelementptr inbounds i8, ptr %r2110, i64 16
  store ptr %r2111, ptr %r2112
  call void @bs_inc_rc(ptr @.str_5)
  %r2113 = getelementptr inbounds i8, ptr %r2110, i64 24
  store ptr @.str_5, ptr %r2113
  %r2114 = ptrtoint ptr %r2110 to i64
  store i64 %r2114, ptr %r2087
  br label %if_x_761
if_e_760:
  br label %if_x_761
if_x_761:
  %r2115 = load i64, ptr %r2087
  %r2116 = inttoptr i64 %r2115 to ptr
  %r2117 = ptrtoint ptr %r2116 to i64
  store i64 %r2117, ptr %r7
  br label %m_end_1
m_end_1:
  %r2118 = load i64, ptr %r7
  %r2119 = inttoptr i64 %r2118 to ptr
  call void @bs_inc_rc(ptr %r2119)
  %r2120 = load ptr, ptr %r5
  %r2121 = icmp ne ptr %r2120, %r2119
  br i1 %r2121, label %arc_d_766, label %arc_s_767
arc_d_766:
  call void @bs_dec_rc(ptr %r2120)
  br label %arc_s_767
arc_s_767:
  ret ptr %r2119

}

define internal ptr @bs_fn_core_check_bs_check_stmt(ptr %arg_ctx, ptr %arg_st) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca i64
  %r12 = alloca i1
  %r16 = alloca ptr
  %r20 = alloca ptr
  %r24 = alloca ptr
  %r26 = alloca i64
  %r30 = alloca ptr
  %r34 = alloca i1
  %r47 = alloca i64
  %r76 = alloca i64
  %r85 = alloca ptr
  %r97 = alloca i64
  %r125 = alloca ptr
  %r129 = alloca ptr
  %r131 = alloca i64
  %r135 = alloca ptr
  %r139 = alloca i1
  %r155 = alloca i64
  %r190 = alloca ptr
  %r192 = alloca i64
  %r196 = alloca ptr
  %r200 = alloca i1
  %r201 = alloca i1
  %r225 = alloca i64
  %r267 = alloca ptr
  %r271 = alloca ptr
  %r273 = alloca i64
  %r277 = alloca ptr
  %r283 = alloca ptr
  %r303 = alloca ptr
  %r307 = alloca ptr
  %r311 = alloca ptr
  %r313 = alloca i64
  %r317 = alloca ptr
  %r323 = alloca ptr
  %r329 = alloca ptr
  %r334 = alloca ptr
  %r345 = alloca ptr
  %r349 = alloca ptr
  %r398 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  store ptr %arg_st, ptr %r2
  %r3 = load ptr, ptr %r1
  store ptr %r3, ptr %r4
  call void @bs_inc_rc(ptr %r3)
  %r5 = load ptr, ptr %r2
  store i64 0, ptr %r6
  %r7 = getelementptr inbounds i8, ptr %r5, i64 16
  %r8 = load i64, ptr %r7
  %r9 = icmp eq i64 %r8, 30
  br i1 %r9, label %m_arm_2, label %m_next_3
m_arm_2:
  %r10 = getelementptr inbounds i8, ptr %r5, i64 24
  %r11 = load i64, ptr %r10
  %r13 = icmp ne i64 %r11, 0
  store i1 %r13, ptr %r12
  %r14 = getelementptr inbounds i8, ptr %r5, i64 32
  %r15 = load i64, ptr %r14
  %r17 = inttoptr i64 %r15 to ptr
  store ptr %r17, ptr %r16
  %r18 = getelementptr inbounds i8, ptr %r5, i64 40
  %r19 = load i64, ptr %r18
  %r21 = inttoptr i64 %r19 to ptr
  store ptr %r21, ptr %r20
  %r22 = getelementptr inbounds i8, ptr %r5, i64 48
  %r23 = load i64, ptr %r22
  %r25 = inttoptr i64 %r23 to ptr
  store ptr %r25, ptr %r24
  store i64 0, ptr %r26
  br i1 true, label %if_t_4, label %if_e_5
if_t_4:
  %r27 = load ptr, ptr %r4
  %r28 = load ptr, ptr %r24
  %r29 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r27, ptr %r28)
  store ptr %r29, ptr %r30
  %r31 = load ptr, ptr %r30
  %r32 = getelementptr inbounds i8, ptr %r31, i64 16
  %r33 = load ptr, ptr %r32
  call void @bs_inc_rc(ptr %r33)
  store ptr %r33, ptr %r4
  %r35 = load ptr, ptr %r20
  %r36 = call i8 @bs_str_eq(ptr %r35, ptr @.str_3)
  %r37 = icmp ne i8 %r36, 0
  %r38 = xor i1 %r37, true
  store i1 %r38, ptr %r34
  br i1 %r38, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r39 = load ptr, ptr %r20
  %r40 = load ptr, ptr %r30
  %r41 = getelementptr inbounds i8, ptr %r40, i64 24
  %r42 = load ptr, ptr %r41
  %r43 = call i1 @bs_fn_core_check_bs_types_compatible(ptr %r39, ptr %r42)
  %r45 = xor i1 %r43, true
  store i1 %r45, ptr %r34
  br label %sc_end_8
sc_end_8:
  %r46 = load i1, ptr %r34
  store i64 0, ptr %r47
  br i1 %r46, label %if_t_9, label %if_e_10
if_t_9:
  %r48 = load ptr, ptr %r4
  %r49 = load ptr, ptr %r4
  %r50 = getelementptr inbounds i8, ptr %r49, i64 16
  %r51 = load ptr, ptr %r50
  %r52 = call ptr @bs_str_concat(ptr @.str_196, ptr %r51)
  %r53 = call ptr @bs_str_concat(ptr %r52, ptr @.str_49)
  %r54 = load ptr, ptr %r4
  %r55 = getelementptr inbounds i8, ptr %r54, i64 24
  %r56 = load ptr, ptr %r55
  %r57 = call ptr @bs_str_concat(ptr %r53, ptr %r56)
  %r58 = call ptr @bs_str_concat(ptr %r57, ptr @.str_197)
  %r59 = load ptr, ptr %r16
  %r60 = call ptr @bs_str_concat(ptr %r58, ptr %r59)
  %r61 = call ptr @bs_str_concat(ptr %r60, ptr @.str_198)
  %r62 = load ptr, ptr %r20
  %r63 = call ptr @bs_str_concat(ptr %r61, ptr %r62)
  %r64 = call ptr @bs_str_concat(ptr %r63, ptr @.str_199)
  %r65 = load ptr, ptr %r30
  %r66 = getelementptr inbounds i8, ptr %r65, i64 24
  %r67 = load ptr, ptr %r66
  %r68 = call ptr @bs_str_concat(ptr %r64, ptr %r67)
  %r69 = call ptr @bs_str_concat(ptr %r68, ptr @.str_52)
  %r70 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r48, ptr %r69)
  store ptr %r70, ptr %r4
  store i64 0, ptr %r47
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r71 = load i64, ptr %r47
  %r72 = load ptr, ptr %r20
  %r73 = call i8 @bs_str_eq(ptr %r72, ptr @.str_3)
  %r74 = icmp ne i8 %r73, 0
  %r75 = xor i1 %r74, true
  store i64 0, ptr %r76
  br i1 %r75, label %if_t_12, label %if_e_13
if_t_12:
  %r77 = load ptr, ptr %r20
  call void @bs_inc_rc(ptr %r77)
  %r78 = ptrtoint ptr %r77 to i64
  store i64 %r78, ptr %r76
  br label %if_x_14
if_e_13:
  %r79 = load ptr, ptr %r30
  %r80 = getelementptr inbounds i8, ptr %r79, i64 24
  %r81 = load ptr, ptr %r80
  call void @bs_inc_rc(ptr %r81)
  %r82 = ptrtoint ptr %r81 to i64
  store i64 %r82, ptr %r76
  br label %if_x_14
if_x_14:
  %r83 = load i64, ptr %r76
  %r84 = inttoptr i64 %r83 to ptr
  store ptr %r84, ptr %r85
  call void @bs_inc_rc(ptr %r84)
  %r86 = load ptr, ptr %r4
  %r87 = call ptr @bs_record_reuse(ptr %r86, i64 14)
  %r88 = load ptr, ptr %r4
  %r89 = getelementptr inbounds i8, ptr %r88, i64 56
  %r90 = load ptr, ptr %r89
  %r91 = load ptr, ptr %r16
  %r92 = load ptr, ptr %r85
  call void @bs_inc_rc(ptr %r92)
  %r93 = ptrtoint ptr %r92 to i64
  %r94 = call ptr @bs_map_set(ptr %r90, ptr %r91, i64 %r93)
  call void @bs_inc_rc(ptr %r94)
  %r95 = getelementptr inbounds i8, ptr %r87, i64 56
  store ptr %r94, ptr %r95
  call void @bs_inc_rc(ptr %r87)
  store ptr %r87, ptr %r4
  %r96 = load i1, ptr %r12
  store i64 0, ptr %r97
  br i1 %r96, label %if_t_15, label %if_e_16
if_t_15:
  %r98 = load ptr, ptr %r4
  %r99 = call ptr @bs_record_reuse(ptr %r98, i64 14)
  %r100 = load ptr, ptr %r4
  %r101 = getelementptr inbounds i8, ptr %r100, i64 64
  %r102 = load ptr, ptr %r101
  %r103 = load ptr, ptr %r16
  call void @bs_inc_rc(ptr @.str_200)
  %r104 = ptrtoint ptr @.str_200 to i64
  %r105 = call ptr @bs_map_set(ptr %r102, ptr %r103, i64 %r104)
  call void @bs_inc_rc(ptr %r105)
  %r106 = getelementptr inbounds i8, ptr %r99, i64 64
  store ptr %r105, ptr %r106
  call void @bs_inc_rc(ptr %r99)
  store ptr %r99, ptr %r4
  store i64 0, ptr %r97
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r107 = load i64, ptr %r97
  %r108 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r109 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r109)
  %r110 = getelementptr inbounds i8, ptr %r108, i64 16
  store ptr %r109, ptr %r110
  call void @bs_inc_rc(ptr @.str_6)
  %r111 = getelementptr inbounds i8, ptr %r108, i64 24
  store ptr @.str_6, ptr %r111
  %r112 = load ptr, ptr %r85
  %r113 = icmp ne ptr %r112, %r108
  br i1 %r113, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r112)
  br label %arc_s_19
arc_s_19:
  %r114 = load ptr, ptr %r30
  %r115 = icmp ne ptr %r114, %r108
  br i1 %r115, label %arc_d_20, label %arc_s_21
arc_d_20:
  call void @bs_dec_rc(ptr %r114)
  br label %arc_s_21
arc_s_21:
  %r116 = ptrtoint ptr %r108 to i64
  store i64 %r116, ptr %r26
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r117 = load i64, ptr %r26
  %r118 = inttoptr i64 %r117 to ptr
  %r119 = ptrtoint ptr %r118 to i64
  store i64 %r119, ptr %r6
  br label %m_end_1
m_next_3:
  %r120 = getelementptr inbounds i8, ptr %r5, i64 16
  %r121 = load i64, ptr %r120
  %r122 = icmp eq i64 %r121, 31
  br i1 %r122, label %m_arm_22, label %m_next_23
m_arm_22:
  %r123 = getelementptr inbounds i8, ptr %r5, i64 24
  %r124 = load i64, ptr %r123
  %r126 = inttoptr i64 %r124 to ptr
  store ptr %r126, ptr %r125
  %r127 = getelementptr inbounds i8, ptr %r5, i64 32
  %r128 = load i64, ptr %r127
  %r130 = inttoptr i64 %r128 to ptr
  store ptr %r130, ptr %r129
  store i64 0, ptr %r131
  br i1 true, label %if_t_24, label %if_e_25
if_t_24:
  %r132 = load ptr, ptr %r4
  %r133 = load ptr, ptr %r129
  %r134 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r132, ptr %r133)
  store ptr %r134, ptr %r135
  %r136 = load ptr, ptr %r135
  %r137 = getelementptr inbounds i8, ptr %r136, i64 16
  %r138 = load ptr, ptr %r137
  call void @bs_inc_rc(ptr %r138)
  store ptr %r138, ptr %r4
  %r140 = load ptr, ptr %r4
  %r141 = getelementptr inbounds i8, ptr %r140, i64 56
  %r142 = load ptr, ptr %r141
  %r143 = load ptr, ptr %r125
  %r144 = call i8 @bs_map_has(ptr %r142, ptr %r143)
  %r145 = icmp ne i8 %r144, 0
  store i1 %r145, ptr %r139
  br i1 %r145, label %sc_rhs_27, label %sc_end_28
sc_rhs_27:
  %r146 = load ptr, ptr %r4
  %r147 = getelementptr inbounds i8, ptr %r146, i64 64
  %r148 = load ptr, ptr %r147
  %r149 = load ptr, ptr %r125
  %r150 = call i8 @bs_map_has(ptr %r148, ptr %r149)
  %r151 = icmp ne i8 %r150, 0
  %r153 = xor i1 %r151, true
  store i1 %r153, ptr %r139
  br label %sc_end_28
sc_end_28:
  %r154 = load i1, ptr %r139
  store i64 0, ptr %r155
  br i1 %r154, label %if_t_29, label %if_e_30
if_t_29:
  %r156 = load ptr, ptr %r4
  %r157 = load ptr, ptr %r4
  %r158 = getelementptr inbounds i8, ptr %r157, i64 16
  %r159 = load ptr, ptr %r158
  %r160 = call ptr @bs_str_concat(ptr @.str_201, ptr %r159)
  %r161 = call ptr @bs_str_concat(ptr %r160, ptr @.str_49)
  %r162 = load ptr, ptr %r4
  %r163 = getelementptr inbounds i8, ptr %r162, i64 24
  %r164 = load ptr, ptr %r163
  %r165 = call ptr @bs_str_concat(ptr %r161, ptr %r164)
  %r166 = call ptr @bs_str_concat(ptr %r165, ptr @.str_202)
  %r167 = load ptr, ptr %r125
  %r168 = call ptr @bs_str_concat(ptr %r166, ptr %r167)
  %r169 = call ptr @bs_str_concat(ptr %r168, ptr @.str_203)
  %r170 = load ptr, ptr %r125
  %r171 = call ptr @bs_str_concat(ptr %r169, ptr %r170)
  %r172 = call ptr @bs_str_concat(ptr %r171, ptr @.str_204)
  %r173 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r156, ptr %r172)
  store ptr %r173, ptr %r4
  store i64 0, ptr %r155
  br label %if_x_31
if_e_30:
  br label %if_x_31
if_x_31:
  %r174 = load i64, ptr %r155
  %r175 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r176 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r176)
  %r177 = getelementptr inbounds i8, ptr %r175, i64 16
  store ptr %r176, ptr %r177
  call void @bs_inc_rc(ptr @.str_6)
  %r178 = getelementptr inbounds i8, ptr %r175, i64 24
  store ptr @.str_6, ptr %r178
  %r179 = load ptr, ptr %r135
  %r180 = icmp ne ptr %r179, %r175
  br i1 %r180, label %arc_d_32, label %arc_s_33
arc_d_32:
  call void @bs_dec_rc(ptr %r179)
  br label %arc_s_33
arc_s_33:
  %r181 = ptrtoint ptr %r175 to i64
  store i64 %r181, ptr %r131
  br label %if_x_26
if_e_25:
  br label %if_x_26
if_x_26:
  %r182 = load i64, ptr %r131
  %r183 = inttoptr i64 %r182 to ptr
  %r184 = ptrtoint ptr %r183 to i64
  store i64 %r184, ptr %r6
  br label %m_end_1
m_next_23:
  %r185 = getelementptr inbounds i8, ptr %r5, i64 16
  %r186 = load i64, ptr %r185
  %r187 = icmp eq i64 %r186, 32
  br i1 %r187, label %m_arm_34, label %m_next_35
m_arm_34:
  %r188 = getelementptr inbounds i8, ptr %r5, i64 24
  %r189 = load i64, ptr %r188
  %r191 = inttoptr i64 %r189 to ptr
  store ptr %r191, ptr %r190
  store i64 0, ptr %r192
  br i1 true, label %if_t_36, label %if_e_37
if_t_36:
  %r193 = load ptr, ptr %r4
  %r194 = load ptr, ptr %r190
  %r195 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r193, ptr %r194)
  store ptr %r195, ptr %r196
  %r197 = load ptr, ptr %r196
  %r198 = getelementptr inbounds i8, ptr %r197, i64 16
  %r199 = load ptr, ptr %r198
  call void @bs_inc_rc(ptr %r199)
  store ptr %r199, ptr %r4
  %r202 = load ptr, ptr %r4
  %r203 = getelementptr inbounds i8, ptr %r202, i64 48
  %r204 = load ptr, ptr %r203
  %r205 = call i8 @bs_str_eq(ptr %r204, ptr @.str_3)
  %r206 = icmp ne i8 %r205, 0
  %r207 = xor i1 %r206, true
  store i1 %r207, ptr %r201
  br i1 %r207, label %sc_rhs_39, label %sc_end_40
sc_rhs_39:
  %r208 = load ptr, ptr %r4
  %r209 = getelementptr inbounds i8, ptr %r208, i64 48
  %r210 = load ptr, ptr %r209
  %r211 = call i8 @bs_str_eq(ptr %r210, ptr @.str_6)
  %r212 = icmp ne i8 %r211, 0
  %r213 = xor i1 %r212, true
  store i1 %r213, ptr %r201
  br label %sc_end_40
sc_end_40:
  %r214 = load i1, ptr %r201
  store i1 %r214, ptr %r200
  br i1 %r214, label %sc_rhs_41, label %sc_end_42
sc_rhs_41:
  %r215 = load ptr, ptr %r4
  %r216 = getelementptr inbounds i8, ptr %r215, i64 48
  %r217 = load ptr, ptr %r216
  %r218 = load ptr, ptr %r196
  %r219 = getelementptr inbounds i8, ptr %r218, i64 24
  %r220 = load ptr, ptr %r219
  %r221 = call i1 @bs_fn_core_check_bs_types_compatible(ptr %r217, ptr %r220)
  %r223 = xor i1 %r221, true
  store i1 %r223, ptr %r200
  br label %sc_end_42
sc_end_42:
  %r224 = load i1, ptr %r200
  store i64 0, ptr %r225
  br i1 %r224, label %if_t_43, label %if_e_44
if_t_43:
  %r226 = load ptr, ptr %r4
  %r227 = load ptr, ptr %r4
  %r228 = getelementptr inbounds i8, ptr %r227, i64 16
  %r229 = load ptr, ptr %r228
  %r230 = call ptr @bs_str_concat(ptr @.str_205, ptr %r229)
  %r231 = call ptr @bs_str_concat(ptr %r230, ptr @.str_49)
  %r232 = load ptr, ptr %r4
  %r233 = getelementptr inbounds i8, ptr %r232, i64 24
  %r234 = load ptr, ptr %r233
  %r235 = call ptr @bs_str_concat(ptr %r231, ptr %r234)
  %r236 = call ptr @bs_str_concat(ptr %r235, ptr @.str_206)
  %r237 = load ptr, ptr %r4
  %r238 = getelementptr inbounds i8, ptr %r237, i64 48
  %r239 = load ptr, ptr %r238
  %r240 = call ptr @bs_str_concat(ptr %r236, ptr %r239)
  %r241 = call ptr @bs_str_concat(ptr %r240, ptr @.str_193)
  %r242 = load ptr, ptr %r196
  %r243 = getelementptr inbounds i8, ptr %r242, i64 24
  %r244 = load ptr, ptr %r243
  %r245 = call ptr @bs_str_concat(ptr %r241, ptr %r244)
  %r246 = call ptr @bs_str_concat(ptr %r245, ptr @.str_52)
  %r247 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r226, ptr %r246)
  store ptr %r247, ptr %r4
  store i64 0, ptr %r225
  br label %if_x_45
if_e_44:
  br label %if_x_45
if_x_45:
  %r248 = load i64, ptr %r225
  %r249 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r250 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r250)
  %r251 = getelementptr inbounds i8, ptr %r249, i64 16
  store ptr %r250, ptr %r251
  %r252 = load ptr, ptr %r196
  %r253 = getelementptr inbounds i8, ptr %r252, i64 24
  %r254 = load ptr, ptr %r253
  call void @bs_inc_rc(ptr %r254)
  %r255 = getelementptr inbounds i8, ptr %r249, i64 24
  store ptr %r254, ptr %r255
  %r256 = load ptr, ptr %r196
  %r257 = icmp ne ptr %r256, %r249
  br i1 %r257, label %arc_d_46, label %arc_s_47
arc_d_46:
  call void @bs_dec_rc(ptr %r256)
  br label %arc_s_47
arc_s_47:
  %r258 = ptrtoint ptr %r249 to i64
  store i64 %r258, ptr %r192
  br label %if_x_38
if_e_37:
  br label %if_x_38
if_x_38:
  %r259 = load i64, ptr %r192
  %r260 = inttoptr i64 %r259 to ptr
  %r261 = ptrtoint ptr %r260 to i64
  store i64 %r261, ptr %r6
  br label %m_end_1
m_next_35:
  %r262 = getelementptr inbounds i8, ptr %r5, i64 16
  %r263 = load i64, ptr %r262
  %r264 = icmp eq i64 %r263, 33
  br i1 %r264, label %m_arm_48, label %m_next_49
m_arm_48:
  %r265 = getelementptr inbounds i8, ptr %r5, i64 24
  %r266 = load i64, ptr %r265
  %r268 = inttoptr i64 %r266 to ptr
  store ptr %r268, ptr %r267
  %r269 = getelementptr inbounds i8, ptr %r5, i64 32
  %r270 = load i64, ptr %r269
  %r272 = inttoptr i64 %r270 to ptr
  store ptr %r272, ptr %r271
  store i64 0, ptr %r273
  br i1 true, label %if_t_50, label %if_e_51
if_t_50:
  %r274 = load ptr, ptr %r4
  %r275 = load ptr, ptr %r267
  %r276 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r274, ptr %r275)
  store ptr %r276, ptr %r277
  %r278 = load ptr, ptr %r277
  %r279 = getelementptr inbounds i8, ptr %r278, i64 16
  %r280 = load ptr, ptr %r279
  %r281 = load ptr, ptr %r271
  %r282 = call ptr @bs_fn_core_check_bs_check_block(ptr %r280, ptr %r281)
  store ptr %r282, ptr %r283
  %r284 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r285 = load ptr, ptr %r283
  %r286 = getelementptr inbounds i8, ptr %r285, i64 16
  %r287 = load ptr, ptr %r286
  call void @bs_inc_rc(ptr %r287)
  %r288 = getelementptr inbounds i8, ptr %r284, i64 16
  store ptr %r287, ptr %r288
  call void @bs_inc_rc(ptr @.str_6)
  %r289 = getelementptr inbounds i8, ptr %r284, i64 24
  store ptr @.str_6, ptr %r289
  %r290 = load ptr, ptr %r283
  %r291 = icmp ne ptr %r290, %r284
  br i1 %r291, label %arc_d_53, label %arc_s_54
arc_d_53:
  call void @bs_dec_rc(ptr %r290)
  br label %arc_s_54
arc_s_54:
  %r292 = load ptr, ptr %r277
  %r293 = icmp ne ptr %r292, %r284
  br i1 %r293, label %arc_d_55, label %arc_s_56
arc_d_55:
  call void @bs_dec_rc(ptr %r292)
  br label %arc_s_56
arc_s_56:
  %r294 = ptrtoint ptr %r284 to i64
  store i64 %r294, ptr %r273
  br label %if_x_52
if_e_51:
  br label %if_x_52
if_x_52:
  %r295 = load i64, ptr %r273
  %r296 = inttoptr i64 %r295 to ptr
  %r297 = ptrtoint ptr %r296 to i64
  store i64 %r297, ptr %r6
  br label %m_end_1
m_next_49:
  %r298 = getelementptr inbounds i8, ptr %r5, i64 16
  %r299 = load i64, ptr %r298
  %r300 = icmp eq i64 %r299, 34
  br i1 %r300, label %m_arm_57, label %m_next_58
m_arm_57:
  %r301 = getelementptr inbounds i8, ptr %r5, i64 24
  %r302 = load i64, ptr %r301
  %r304 = inttoptr i64 %r302 to ptr
  store ptr %r304, ptr %r303
  %r305 = getelementptr inbounds i8, ptr %r5, i64 32
  %r306 = load i64, ptr %r305
  %r308 = inttoptr i64 %r306 to ptr
  store ptr %r308, ptr %r307
  %r309 = getelementptr inbounds i8, ptr %r5, i64 40
  %r310 = load i64, ptr %r309
  %r312 = inttoptr i64 %r310 to ptr
  store ptr %r312, ptr %r311
  store i64 0, ptr %r313
  br i1 true, label %if_t_59, label %if_e_60
if_t_59:
  %r314 = load ptr, ptr %r4
  %r315 = load ptr, ptr %r307
  %r316 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r314, ptr %r315)
  store ptr %r316, ptr %r317
  %r318 = load ptr, ptr %r317
  %r319 = getelementptr inbounds i8, ptr %r318, i64 16
  %r320 = load ptr, ptr %r319
  %r321 = getelementptr inbounds i8, ptr %r320, i64 56
  %r322 = load ptr, ptr %r321
  store ptr %r322, ptr %r323
  call void @bs_inc_rc(ptr %r322)
  %r324 = load ptr, ptr %r317
  %r325 = getelementptr inbounds i8, ptr %r324, i64 16
  %r326 = load ptr, ptr %r325
  %r327 = getelementptr inbounds i8, ptr %r326, i64 64
  %r328 = load ptr, ptr %r327
  store ptr %r328, ptr %r329
  call void @bs_inc_rc(ptr %r328)
  %r330 = load ptr, ptr %r317
  %r331 = getelementptr inbounds i8, ptr %r330, i64 24
  %r332 = load ptr, ptr %r331
  %r333 = call ptr @bs_fn_core_check_bs_list_elem_ty(ptr %r332)
  store ptr %r333, ptr %r334
  %r335 = load ptr, ptr %r317
  %r336 = getelementptr inbounds i8, ptr %r335, i64 16
  %r337 = load ptr, ptr %r336
  %r338 = call ptr @bs_record_reuse(ptr %r337, i64 14)
  %r339 = load ptr, ptr %r323
  %r340 = load ptr, ptr %r303
  %r341 = load ptr, ptr %r334
  call void @bs_inc_rc(ptr %r341)
  %r342 = ptrtoint ptr %r341 to i64
  %r343 = call ptr @bs_map_set(ptr %r339, ptr %r340, i64 %r342)
  call void @bs_inc_rc(ptr %r343)
  %r344 = getelementptr inbounds i8, ptr %r338, i64 56
  store ptr %r343, ptr %r344
  store ptr %r338, ptr %r345
  call void @bs_inc_rc(ptr %r338)
  %r346 = load ptr, ptr %r345
  %r347 = load ptr, ptr %r311
  %r348 = call ptr @bs_fn_core_check_bs_check_block(ptr %r346, ptr %r347)
  store ptr %r348, ptr %r349
  %r350 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r351 = load ptr, ptr %r349
  %r352 = getelementptr inbounds i8, ptr %r351, i64 16
  %r353 = load ptr, ptr %r352
  %r354 = call ptr @bs_record_reuse(ptr %r353, i64 14)
  %r355 = load ptr, ptr %r323
  call void @bs_inc_rc(ptr %r355)
  %r356 = getelementptr inbounds i8, ptr %r354, i64 56
  store ptr %r355, ptr %r356
  %r357 = load ptr, ptr %r329
  call void @bs_inc_rc(ptr %r357)
  %r358 = getelementptr inbounds i8, ptr %r354, i64 64
  store ptr %r357, ptr %r358
  call void @bs_inc_rc(ptr %r354)
  %r359 = getelementptr inbounds i8, ptr %r350, i64 16
  store ptr %r354, ptr %r359
  call void @bs_inc_rc(ptr @.str_6)
  %r360 = getelementptr inbounds i8, ptr %r350, i64 24
  store ptr @.str_6, ptr %r360
  %r361 = load ptr, ptr %r349
  %r362 = icmp ne ptr %r361, %r350
  br i1 %r362, label %arc_d_62, label %arc_s_63
arc_d_62:
  call void @bs_dec_rc(ptr %r361)
  br label %arc_s_63
arc_s_63:
  %r363 = load ptr, ptr %r345
  %r364 = icmp ne ptr %r363, %r350
  br i1 %r364, label %arc_d_64, label %arc_s_65
arc_d_64:
  call void @bs_dec_rc(ptr %r363)
  br label %arc_s_65
arc_s_65:
  %r365 = load ptr, ptr %r334
  %r366 = icmp ne ptr %r365, %r350
  br i1 %r366, label %arc_d_66, label %arc_s_67
arc_d_66:
  call void @bs_dec_rc(ptr %r365)
  br label %arc_s_67
arc_s_67:
  %r367 = load ptr, ptr %r329
  %r368 = icmp ne ptr %r367, %r350
  br i1 %r368, label %arc_d_68, label %arc_s_69
arc_d_68:
  call void @bs_dec_rc(ptr %r367)
  br label %arc_s_69
arc_s_69:
  %r369 = load ptr, ptr %r323
  %r370 = icmp ne ptr %r369, %r350
  br i1 %r370, label %arc_d_70, label %arc_s_71
arc_d_70:
  call void @bs_dec_rc(ptr %r369)
  br label %arc_s_71
arc_s_71:
  %r371 = load ptr, ptr %r317
  %r372 = icmp ne ptr %r371, %r350
  br i1 %r372, label %arc_d_72, label %arc_s_73
arc_d_72:
  call void @bs_dec_rc(ptr %r371)
  br label %arc_s_73
arc_s_73:
  %r373 = ptrtoint ptr %r350 to i64
  store i64 %r373, ptr %r313
  br label %if_x_61
if_e_60:
  br label %if_x_61
if_x_61:
  %r374 = load i64, ptr %r313
  %r375 = inttoptr i64 %r374 to ptr
  %r376 = ptrtoint ptr %r375 to i64
  store i64 %r376, ptr %r6
  br label %m_end_1
m_next_58:
  %r377 = getelementptr inbounds i8, ptr %r5, i64 16
  %r378 = load i64, ptr %r377
  %r379 = icmp eq i64 %r378, 35
  br i1 %r379, label %m_arm_74, label %m_next_75
m_arm_74:
  %r380 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r381 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r381)
  %r382 = getelementptr inbounds i8, ptr %r380, i64 16
  store ptr %r381, ptr %r382
  call void @bs_inc_rc(ptr @.str_6)
  %r383 = getelementptr inbounds i8, ptr %r380, i64 24
  store ptr @.str_6, ptr %r383
  %r384 = ptrtoint ptr %r380 to i64
  store i64 %r384, ptr %r6
  br label %m_end_1
m_next_75:
  %r385 = getelementptr inbounds i8, ptr %r5, i64 16
  %r386 = load i64, ptr %r385
  %r387 = icmp eq i64 %r386, 36
  br i1 %r387, label %m_arm_76, label %m_next_77
m_arm_76:
  %r388 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r389 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r389)
  %r390 = getelementptr inbounds i8, ptr %r388, i64 16
  store ptr %r389, ptr %r390
  call void @bs_inc_rc(ptr @.str_6)
  %r391 = getelementptr inbounds i8, ptr %r388, i64 24
  store ptr @.str_6, ptr %r391
  %r392 = ptrtoint ptr %r388 to i64
  store i64 %r392, ptr %r6
  br label %m_end_1
m_next_77:
  %r393 = getelementptr inbounds i8, ptr %r5, i64 16
  %r394 = load i64, ptr %r393
  %r395 = icmp eq i64 %r394, 37
  br i1 %r395, label %m_arm_78, label %m_next_79
m_arm_78:
  %r396 = getelementptr inbounds i8, ptr %r5, i64 24
  %r397 = load i64, ptr %r396
  %r399 = inttoptr i64 %r397 to ptr
  store ptr %r399, ptr %r398
  %r400 = load ptr, ptr %r4
  %r401 = load ptr, ptr %r398
  %r402 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r400, ptr %r401)
  %r403 = ptrtoint ptr %r402 to i64
  store i64 %r403, ptr %r6
  br label %m_end_1
m_next_79:
  br label %m_end_1
m_end_1:
  %r404 = load i64, ptr %r6
  %r405 = inttoptr i64 %r404 to ptr
  call void @bs_inc_rc(ptr %r405)
  %r406 = load ptr, ptr %r4
  %r407 = icmp ne ptr %r406, %r405
  br i1 %r407, label %arc_d_80, label %arc_s_81
arc_d_80:
  call void @bs_dec_rc(ptr %r406)
  br label %arc_s_81
arc_s_81:
  ret ptr %r405

}

define internal ptr @bs_fn_core_check_bs_check_block(ptr %arg_ctx, ptr %arg_stmts) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca ptr
  %r5 = alloca ptr
  %r12 = alloca i64
  %r13 = alloca ptr
  %r22 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  store ptr %arg_stmts, ptr %r2
  %r3 = load ptr, ptr %r1
  store ptr %r3, ptr %r4
  call void @bs_inc_rc(ptr %r3)
  store ptr @.str_6, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = getelementptr inbounds i8, ptr %r6, i64 12
  %r8 = load i32, ptr %r7
  %r9 = zext i32 %r8 to i64
  %r10 = getelementptr inbounds i8, ptr %r6, i64 24
  %r11 = load ptr, ptr %r10
  store i64 0, ptr %r12
  br label %f_c_1
f_c_1:
  %r14 = load i64, ptr %r12
  %r15 = icmp slt i64 %r14, %r9
  br i1 %r15, label %f_b_2, label %f_e_4
f_b_2:
  %r16 = getelementptr inbounds i64, ptr %r11, i64 %r14
  %r17 = load i64, ptr %r16
  %r18 = inttoptr i64 %r17 to ptr
  store ptr %r18, ptr %r13
  %r19 = load ptr, ptr %r4
  %r20 = load ptr, ptr %r13
  %r21 = call ptr @bs_fn_core_check_bs_check_stmt(ptr %r19, ptr %r20)
  store ptr %r21, ptr %r22
  %r23 = load ptr, ptr %r22
  %r24 = getelementptr inbounds i8, ptr %r23, i64 16
  %r25 = load ptr, ptr %r24
  call void @bs_inc_rc(ptr %r25)
  store ptr %r25, ptr %r4
  %r26 = load ptr, ptr %r22
  %r27 = getelementptr inbounds i8, ptr %r26, i64 24
  %r28 = load ptr, ptr %r27
  call void @bs_inc_rc(ptr %r28)
  store ptr %r28, ptr %r5
  %r29 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r29)
  br label %f_s_3
f_s_3:
  %r30 = add i64 %r14, 1
  store i64 %r30, ptr %r12
  br label %f_c_1
f_e_4:
  %r31 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r32 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r32)
  %r33 = getelementptr inbounds i8, ptr %r31, i64 16
  store ptr %r32, ptr %r33
  %r34 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r34)
  %r35 = getelementptr inbounds i8, ptr %r31, i64 24
  store ptr %r34, ptr %r35
  %r36 = load ptr, ptr %r4
  %r37 = icmp ne ptr %r36, %r31
  br i1 %r37, label %arc_d_5, label %arc_s_6
arc_d_5:
  call void @bs_dec_rc(ptr %r36)
  br label %arc_s_6
arc_s_6:
  ret ptr %r31

}

define ptr @bs_fn_core_check_bs_check_modules(ptr %arg_manifest, ptr %arg_mods) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  store ptr %arg_manifest, ptr %r1
  store ptr %arg_mods, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load ptr, ptr %r2
  %r5 = call ptr @bs_map_new()
  %r6 = call ptr @bs_fn_core_check_bs_check_modules_incremental(ptr %r3, ptr %r4, ptr %r5)
  ret ptr %r6

}

define ptr @bs_fn_core_check_bs_check_modules_incremental(ptr %arg_manifest, ptr %arg_mods, ptr %arg_skip_paths) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r5 = alloca ptr
  %r7 = alloca ptr
  %r9 = alloca ptr
  %r27 = alloca ptr
  %r29 = alloca ptr
  %r31 = alloca ptr
  %r33 = alloca ptr
  %r35 = alloca ptr
  %r37 = alloca ptr
  %r44 = alloca i64
  %r45 = alloca ptr
  %r56 = alloca i64
  %r62 = alloca ptr
  %r72 = alloca i64
  %r90 = alloca i64
  %r91 = alloca ptr
  %r102 = alloca i64
  %r126 = alloca i64
  %r127 = alloca ptr
  %r151 = alloca i64
  %r152 = alloca ptr
  %r159 = alloca ptr
  %r168 = alloca i64
  %r169 = alloca ptr
  %r221 = alloca i64
  %r222 = alloca ptr
  %r246 = alloca i64
  %r247 = alloca ptr
  %r261 = alloca i64
  %r262 = alloca ptr
  %r292 = alloca i64
  %r293 = alloca ptr
  %r302 = alloca i64
  %r331 = alloca i64
  %r332 = alloca ptr
  %r338 = alloca i1
  %r349 = alloca i64
  %r367 = alloca i64
  %r395 = alloca i64
  %r396 = alloca ptr
  %r408 = alloca i64
  %r413 = alloca i64
  %r422 = alloca i64
  %r423 = alloca ptr
  %r435 = alloca i64
  %r453 = alloca ptr
  %r455 = alloca ptr
  %r464 = alloca i64
  %r465 = alloca ptr
  %r498 = alloca i64
  %r499 = alloca ptr
  %r532 = alloca i64
  %r533 = alloca ptr
  %r540 = alloca ptr
  %r549 = alloca i64
  %r550 = alloca ptr
  %r605 = alloca ptr
  %r611 = alloca ptr
  %r629 = alloca i64
  %r630 = alloca ptr
  %r642 = alloca i64
  %r651 = alloca i64
  %r683 = alloca ptr
  %r689 = alloca ptr
  %r696 = alloca i64
  %r697 = alloca ptr
  %r703 = alloca i1
  %r712 = alloca i64
  %r713 = alloca ptr
  %r727 = alloca i64
  %r741 = alloca i64
  %r788 = alloca i64
  %r825 = alloca i64
  %r826 = alloca ptr
  %r833 = alloca ptr
  %r842 = alloca i64
  %r843 = alloca ptr
  %r903 = alloca ptr
  %r909 = alloca ptr
  store ptr %arg_manifest, ptr %r1
  store ptr %arg_mods, ptr %r2
  store ptr %arg_skip_paths, ptr %r3
  %r4 = call ptr @bs_list_alloc(i64 0)
  store ptr %r4, ptr %r5
  %r6 = call ptr @bs_map_new()
  store ptr %r6, ptr %r7
  %r8 = call ptr @bs_map_new()
  store ptr %r8, ptr %r9
  %r10 = call ptr @bs_map_new()
  call void @bs_inc_rc(ptr @.str_153)
  %r11 = ptrtoint ptr @.str_153 to i64
  %r12 = call ptr @bs_map_set(ptr %r10, ptr @.str_207, i64 %r11)
  call void @bs_inc_rc(ptr @.str_153)
  %r13 = ptrtoint ptr @.str_153 to i64
  %r14 = call ptr @bs_map_set(ptr %r12, ptr @.str_208, i64 %r13)
  call void @bs_inc_rc(ptr @.str_210)
  %r15 = ptrtoint ptr @.str_210 to i64
  %r16 = call ptr @bs_map_set(ptr %r14, ptr @.str_209, i64 %r15)
  call void @bs_inc_rc(ptr @.str_210)
  %r17 = ptrtoint ptr @.str_210 to i64
  %r18 = call ptr @bs_map_set(ptr %r16, ptr @.str_211, i64 %r17)
  call void @bs_inc_rc(ptr @.str_153)
  %r19 = ptrtoint ptr @.str_153 to i64
  %r20 = call ptr @bs_map_set(ptr %r18, ptr @.str_212, i64 %r19)
  call void @bs_inc_rc(ptr @.str_153)
  %r21 = ptrtoint ptr @.str_153 to i64
  %r22 = call ptr @bs_map_set(ptr %r20, ptr @.str_213, i64 %r21)
  call void @bs_inc_rc(ptr @.str_210)
  %r23 = ptrtoint ptr @.str_210 to i64
  %r24 = call ptr @bs_map_set(ptr %r22, ptr @.str_214, i64 %r23)
  call void @bs_inc_rc(ptr @.str_210)
  %r25 = ptrtoint ptr @.str_210 to i64
  %r26 = call ptr @bs_map_set(ptr %r24, ptr @.str_215, i64 %r25)
  store ptr %r26, ptr %r27
  %r28 = call ptr @bs_map_new()
  store ptr %r28, ptr %r29
  %r30 = call ptr @bs_map_new()
  store ptr %r30, ptr %r31
  %r32 = call ptr @bs_map_new()
  store ptr %r32, ptr %r33
  %r34 = call ptr @bs_map_new()
  store ptr %r34, ptr %r35
  %r36 = call ptr @bs_map_new()
  store ptr %r36, ptr %r37
  %r38 = load ptr, ptr %r2
  %r39 = getelementptr inbounds i8, ptr %r38, i64 12
  %r40 = load i32, ptr %r39
  %r41 = zext i32 %r40 to i64
  %r42 = getelementptr inbounds i8, ptr %r38, i64 24
  %r43 = load ptr, ptr %r42
  store i64 0, ptr %r44
  br label %f_c_1
f_c_1:
  %r46 = load i64, ptr %r44
  %r47 = icmp slt i64 %r46, %r41
  br i1 %r47, label %f_b_2, label %f_e_4
f_b_2:
  %r48 = getelementptr inbounds i64, ptr %r43, i64 %r46
  %r49 = load i64, ptr %r48
  %r50 = inttoptr i64 %r49 to ptr
  store ptr %r50, ptr %r45
  %r51 = load ptr, ptr %r45
  %r52 = getelementptr inbounds i8, ptr %r51, i64 24
  %r53 = load i1, ptr %r52
  %r55 = xor i1 %r53, true
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_5, label %if_e_6
if_t_5:
  %r57 = load ptr, ptr %r45
  %r58 = getelementptr inbounds i8, ptr %r57, i64 16
  %r59 = load ptr, ptr %r58
  %r60 = call ptr @bs_str_replace(ptr %r59, ptr @.str_216, ptr @.str_3)
  %r61 = call ptr @bs_str_replace(ptr %r60, ptr @.str_217, ptr @.str_47)
  store ptr %r61, ptr %r62
  %r63 = load ptr, ptr %r7
  %r64 = load ptr, ptr %r62
  call void @bs_inc_rc(ptr @.str_200)
  %r65 = ptrtoint ptr @.str_200 to i64
  %r66 = call ptr @bs_map_set_mut(ptr %r63, ptr %r64, i64 %r65)
  store ptr %r66, ptr %r7
  %r67 = load ptr, ptr %r45
  %r68 = getelementptr inbounds i8, ptr %r67, i64 16
  %r69 = load ptr, ptr %r68
  %r70 = call i8 @bs_str_starts_with(ptr %r69, ptr @.str_218)
  %r71 = icmp ne i8 %r70, 0
  store i64 0, ptr %r72
  br i1 %r71, label %if_t_8, label %if_e_9
if_t_8:
  %r73 = load ptr, ptr %r5
  %r74 = load ptr, ptr %r45
  %r75 = getelementptr inbounds i8, ptr %r74, i64 16
  %r76 = load ptr, ptr %r75
  %r77 = call ptr @bs_str_concat(ptr @.str_219, ptr %r76)
  %r78 = call ptr @bs_str_concat(ptr %r77, ptr @.str_220)
  call void @bs_inc_rc(ptr %r78)
  %r79 = ptrtoint ptr %r78 to i64
  %r80 = call ptr @bs_list_push(ptr %r73, i64 %r79)
  store ptr %r80, ptr %r5
  store i64 0, ptr %r72
  br label %if_x_10
if_e_9:
  br label %if_x_10
if_x_10:
  %r81 = load i64, ptr %r72
  %r82 = load ptr, ptr %r45
  %r83 = getelementptr inbounds i8, ptr %r82, i64 32
  %r84 = load ptr, ptr %r83
  %r85 = getelementptr inbounds i8, ptr %r84, i64 12
  %r86 = load i32, ptr %r85
  %r87 = zext i32 %r86 to i64
  %r88 = getelementptr inbounds i8, ptr %r84, i64 24
  %r89 = load ptr, ptr %r88
  store i64 0, ptr %r90
  br label %f_c_11
f_c_11:
  %r92 = load i64, ptr %r90
  %r93 = icmp slt i64 %r92, %r87
  br i1 %r93, label %f_b_12, label %f_e_14
f_b_12:
  %r94 = getelementptr inbounds i64, ptr %r89, i64 %r92
  %r95 = load i64, ptr %r94
  %r96 = inttoptr i64 %r95 to ptr
  store ptr %r96, ptr %r91
  %r97 = load ptr, ptr %r1
  %r98 = load ptr, ptr %r91
  %r99 = call i1 @bs_fn_core_manifest_bs_manifest_allows(ptr %r97, ptr %r98)
  %r101 = xor i1 %r99, true
  store i64 0, ptr %r102
  br i1 %r101, label %if_t_15, label %if_e_16
if_t_15:
  %r103 = load ptr, ptr %r5
  %r104 = load ptr, ptr %r45
  %r105 = getelementptr inbounds i8, ptr %r104, i64 16
  %r106 = load ptr, ptr %r105
  %r107 = call ptr @bs_str_concat(ptr @.str_221, ptr %r106)
  %r108 = call ptr @bs_str_concat(ptr %r107, ptr @.str_222)
  %r109 = load ptr, ptr %r91
  %r110 = call ptr @bs_str_concat(ptr %r108, ptr %r109)
  %r111 = call ptr @bs_str_concat(ptr %r110, ptr @.str_223)
  call void @bs_inc_rc(ptr %r111)
  %r112 = ptrtoint ptr %r111 to i64
  %r113 = call ptr @bs_list_push(ptr %r103, i64 %r112)
  store ptr %r113, ptr %r5
  store i64 0, ptr %r102
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r114 = load i64, ptr %r102
  br label %f_s_13
f_s_13:
  %r115 = add i64 %r92, 1
  store i64 %r115, ptr %r90
  br label %f_c_11
f_e_14:
  %r116 = load ptr, ptr %r62
  call void @bs_dec_rc(ptr %r116)
  store i64 0, ptr %r56
  br label %if_x_7
if_e_6:
  br label %if_x_7
if_x_7:
  %r117 = load i64, ptr %r56
  %r118 = load ptr, ptr %r45
  %r119 = getelementptr inbounds i8, ptr %r118, i64 48
  %r120 = load ptr, ptr %r119
  %r121 = getelementptr inbounds i8, ptr %r120, i64 12
  %r122 = load i32, ptr %r121
  %r123 = zext i32 %r122 to i64
  %r124 = getelementptr inbounds i8, ptr %r120, i64 24
  %r125 = load ptr, ptr %r124
  store i64 0, ptr %r126
  br label %f_c_18
f_c_18:
  %r128 = load i64, ptr %r126
  %r129 = icmp slt i64 %r128, %r123
  br i1 %r129, label %f_b_19, label %f_e_21
f_b_19:
  %r130 = getelementptr inbounds i64, ptr %r125, i64 %r128
  %r131 = load i64, ptr %r130
  %r132 = inttoptr i64 %r131 to ptr
  store ptr %r132, ptr %r127
  %r133 = load ptr, ptr %r9
  %r134 = load ptr, ptr %r127
  %r135 = getelementptr inbounds i8, ptr %r134, i64 24
  %r136 = load ptr, ptr %r135
  %r137 = load ptr, ptr %r127
  %r138 = getelementptr inbounds i8, ptr %r137, i64 40
  %r139 = load ptr, ptr %r138
  call void @bs_inc_rc(ptr %r139)
  %r140 = ptrtoint ptr %r139 to i64
  %r141 = call ptr @bs_map_set_mut(ptr %r133, ptr %r136, i64 %r140)
  store ptr %r141, ptr %r9
  br label %f_s_20
f_s_20:
  %r142 = add i64 %r128, 1
  store i64 %r142, ptr %r126
  br label %f_c_18
f_e_21:
  %r143 = load ptr, ptr %r45
  %r144 = getelementptr inbounds i8, ptr %r143, i64 56
  %r145 = load ptr, ptr %r144
  %r146 = getelementptr inbounds i8, ptr %r145, i64 12
  %r147 = load i32, ptr %r146
  %r148 = zext i32 %r147 to i64
  %r149 = getelementptr inbounds i8, ptr %r145, i64 24
  %r150 = load ptr, ptr %r149
  store i64 0, ptr %r151
  br label %f_c_22
f_c_22:
  %r153 = load i64, ptr %r151
  %r154 = icmp slt i64 %r153, %r148
  br i1 %r154, label %f_b_23, label %f_e_25
f_b_23:
  %r155 = getelementptr inbounds i64, ptr %r150, i64 %r153
  %r156 = load i64, ptr %r155
  %r157 = inttoptr i64 %r156 to ptr
  store ptr %r157, ptr %r152
  %r158 = call ptr @bs_list_alloc(i64 0)
  store ptr %r158, ptr %r159
  %r160 = load ptr, ptr %r152
  %r161 = getelementptr inbounds i8, ptr %r160, i64 40
  %r162 = load ptr, ptr %r161
  %r163 = getelementptr inbounds i8, ptr %r162, i64 12
  %r164 = load i32, ptr %r163
  %r165 = zext i32 %r164 to i64
  %r166 = getelementptr inbounds i8, ptr %r162, i64 24
  %r167 = load ptr, ptr %r166
  store i64 0, ptr %r168
  br label %f_c_26
f_c_26:
  %r170 = load i64, ptr %r168
  %r171 = icmp slt i64 %r170, %r165
  br i1 %r171, label %f_b_27, label %f_e_29
f_b_27:
  %r172 = getelementptr inbounds i64, ptr %r167, i64 %r170
  %r173 = load i64, ptr %r172
  %r174 = inttoptr i64 %r173 to ptr
  store ptr %r174, ptr %r169
  %r175 = load ptr, ptr %r159
  %r176 = load ptr, ptr %r169
  %r177 = getelementptr inbounds i8, ptr %r176, i64 16
  %r178 = load ptr, ptr %r177
  call void @bs_inc_rc(ptr %r178)
  %r179 = ptrtoint ptr %r178 to i64
  %r180 = call ptr @bs_list_push(ptr %r175, i64 %r179)
  store ptr %r180, ptr %r159
  %r181 = load ptr, ptr %r27
  %r182 = load ptr, ptr %r169
  %r183 = getelementptr inbounds i8, ptr %r182, i64 16
  %r184 = load ptr, ptr %r183
  %r185 = load ptr, ptr %r152
  %r186 = getelementptr inbounds i8, ptr %r185, i64 24
  %r187 = load ptr, ptr %r186
  call void @bs_inc_rc(ptr %r187)
  %r188 = ptrtoint ptr %r187 to i64
  %r189 = call ptr @bs_map_set(ptr %r181, ptr %r184, i64 %r188)
  %r190 = load ptr, ptr %r152
  %r191 = getelementptr inbounds i8, ptr %r190, i64 24
  %r192 = load ptr, ptr %r191
  %r193 = call ptr @bs_str_concat(ptr %r192, ptr @.str_47)
  %r194 = load ptr, ptr %r169
  %r195 = getelementptr inbounds i8, ptr %r194, i64 16
  %r196 = load ptr, ptr %r195
  %r197 = call ptr @bs_str_concat(ptr %r193, ptr %r196)
  %r198 = load ptr, ptr %r152
  %r199 = getelementptr inbounds i8, ptr %r198, i64 24
  %r200 = load ptr, ptr %r199
  call void @bs_inc_rc(ptr %r200)
  %r201 = ptrtoint ptr %r200 to i64
  %r202 = call ptr @bs_map_set(ptr %r189, ptr %r197, i64 %r201)
  store ptr %r202, ptr %r27
  br label %f_s_28
f_s_28:
  %r203 = add i64 %r170, 1
  store i64 %r203, ptr %r168
  br label %f_c_26
f_e_29:
  %r204 = load ptr, ptr %r29
  %r205 = load ptr, ptr %r152
  %r206 = getelementptr inbounds i8, ptr %r205, i64 24
  %r207 = load ptr, ptr %r206
  %r208 = load ptr, ptr %r159
  call void @bs_inc_rc(ptr %r208)
  %r209 = ptrtoint ptr %r208 to i64
  %r210 = call ptr @bs_map_set_mut(ptr %r204, ptr %r207, i64 %r209)
  store ptr %r210, ptr %r29
  %r211 = load ptr, ptr %r159
  call void @bs_dec_rc(ptr %r211)
  br label %f_s_24
f_s_24:
  %r212 = add i64 %r153, 1
  store i64 %r212, ptr %r151
  br label %f_c_22
f_e_25:
  %r213 = load ptr, ptr %r45
  %r214 = getelementptr inbounds i8, ptr %r213, i64 64
  %r215 = load ptr, ptr %r214
  %r216 = getelementptr inbounds i8, ptr %r215, i64 12
  %r217 = load i32, ptr %r216
  %r218 = zext i32 %r217 to i64
  %r219 = getelementptr inbounds i8, ptr %r215, i64 24
  %r220 = load ptr, ptr %r219
  store i64 0, ptr %r221
  br label %f_c_30
f_c_30:
  %r223 = load i64, ptr %r221
  %r224 = icmp slt i64 %r223, %r218
  br i1 %r224, label %f_b_31, label %f_e_33
f_b_31:
  %r225 = getelementptr inbounds i64, ptr %r220, i64 %r223
  %r226 = load i64, ptr %r225
  %r227 = inttoptr i64 %r226 to ptr
  store ptr %r227, ptr %r222
  %r228 = load ptr, ptr %r31
  %r229 = load ptr, ptr %r222
  %r230 = getelementptr inbounds i8, ptr %r229, i64 24
  %r231 = load ptr, ptr %r230
  %r232 = load ptr, ptr %r222
  %r233 = getelementptr inbounds i8, ptr %r232, i64 32
  %r234 = load ptr, ptr %r233
  call void @bs_inc_rc(ptr %r234)
  %r235 = ptrtoint ptr %r234 to i64
  %r236 = call ptr @bs_map_set_mut(ptr %r228, ptr %r231, i64 %r235)
  store ptr %r236, ptr %r31
  br label %f_s_32
f_s_32:
  %r237 = add i64 %r223, 1
  store i64 %r237, ptr %r221
  br label %f_c_30
f_e_33:
  %r238 = load ptr, ptr %r45
  %r239 = getelementptr inbounds i8, ptr %r238, i64 72
  %r240 = load ptr, ptr %r239
  %r241 = getelementptr inbounds i8, ptr %r240, i64 12
  %r242 = load i32, ptr %r241
  %r243 = zext i32 %r242 to i64
  %r244 = getelementptr inbounds i8, ptr %r240, i64 24
  %r245 = load ptr, ptr %r244
  store i64 0, ptr %r246
  br label %f_c_34
f_c_34:
  %r248 = load i64, ptr %r246
  %r249 = icmp slt i64 %r248, %r243
  br i1 %r249, label %f_b_35, label %f_e_37
f_b_35:
  %r250 = getelementptr inbounds i64, ptr %r245, i64 %r248
  %r251 = load i64, ptr %r250
  %r252 = inttoptr i64 %r251 to ptr
  store ptr %r252, ptr %r247
  %r253 = load ptr, ptr %r247
  %r254 = getelementptr inbounds i8, ptr %r253, i64 32
  %r255 = load ptr, ptr %r254
  %r256 = getelementptr inbounds i8, ptr %r255, i64 12
  %r257 = load i32, ptr %r256
  %r258 = zext i32 %r257 to i64
  %r259 = getelementptr inbounds i8, ptr %r255, i64 24
  %r260 = load ptr, ptr %r259
  store i64 0, ptr %r261
  br label %f_c_38
f_c_38:
  %r263 = load i64, ptr %r261
  %r264 = icmp slt i64 %r263, %r258
  br i1 %r264, label %f_b_39, label %f_e_41
f_b_39:
  %r265 = getelementptr inbounds i64, ptr %r260, i64 %r263
  %r266 = load i64, ptr %r265
  %r267 = inttoptr i64 %r266 to ptr
  store ptr %r267, ptr %r262
  %r268 = load ptr, ptr %r33
  %r269 = load ptr, ptr %r247
  %r270 = getelementptr inbounds i8, ptr %r269, i64 24
  %r271 = load ptr, ptr %r270
  %r272 = call ptr @bs_str_concat(ptr %r271, ptr @.str_47)
  %r273 = load ptr, ptr %r262
  %r274 = getelementptr inbounds i8, ptr %r273, i64 32
  %r275 = load ptr, ptr %r274
  %r276 = call ptr @bs_str_concat(ptr %r272, ptr %r275)
  %r277 = load ptr, ptr %r262
  %r278 = getelementptr inbounds i8, ptr %r277, i64 56
  %r279 = load ptr, ptr %r278
  call void @bs_inc_rc(ptr %r279)
  %r280 = ptrtoint ptr %r279 to i64
  %r281 = call ptr @bs_map_set_mut(ptr %r268, ptr %r276, i64 %r280)
  store ptr %r281, ptr %r33
  br label %f_s_40
f_s_40:
  %r282 = add i64 %r263, 1
  store i64 %r282, ptr %r261
  br label %f_c_38
f_e_41:
  br label %f_s_36
f_s_36:
  %r283 = add i64 %r248, 1
  store i64 %r283, ptr %r246
  br label %f_c_34
f_e_37:
  %r284 = load ptr, ptr %r45
  %r285 = getelementptr inbounds i8, ptr %r284, i64 80
  %r286 = load ptr, ptr %r285
  %r287 = getelementptr inbounds i8, ptr %r286, i64 12
  %r288 = load i32, ptr %r287
  %r289 = zext i32 %r288 to i64
  %r290 = getelementptr inbounds i8, ptr %r286, i64 24
  %r291 = load ptr, ptr %r290
  store i64 0, ptr %r292
  br label %f_c_42
f_c_42:
  %r294 = load i64, ptr %r292
  %r295 = icmp slt i64 %r294, %r289
  br i1 %r295, label %f_b_43, label %f_e_45
f_b_43:
  %r296 = getelementptr inbounds i64, ptr %r291, i64 %r294
  %r297 = load i64, ptr %r296
  %r298 = inttoptr i64 %r297 to ptr
  store ptr %r298, ptr %r293
  %r299 = load ptr, ptr %r293
  %r300 = getelementptr inbounds i8, ptr %r299, i64 16
  %r301 = load i1, ptr %r300
  store i64 0, ptr %r302
  br i1 %r301, label %if_t_46, label %if_e_47
if_t_46:
  %r303 = load ptr, ptr %r35
  %r304 = load ptr, ptr %r293
  %r305 = getelementptr inbounds i8, ptr %r304, i64 32
  %r306 = load ptr, ptr %r305
  %r307 = load ptr, ptr %r293
  %r308 = getelementptr inbounds i8, ptr %r307, i64 48
  %r309 = load ptr, ptr %r308
  call void @bs_inc_rc(ptr %r309)
  %r310 = ptrtoint ptr %r309 to i64
  %r311 = call ptr @bs_map_set_mut(ptr %r303, ptr %r306, i64 %r310)
  store ptr %r311, ptr %r35
  %r312 = load ptr, ptr %r37
  %r313 = load ptr, ptr %r293
  %r314 = getelementptr inbounds i8, ptr %r313, i64 32
  %r315 = load ptr, ptr %r314
  %r316 = load ptr, ptr %r293
  %r317 = getelementptr inbounds i8, ptr %r316, i64 56
  %r318 = load ptr, ptr %r317
  call void @bs_inc_rc(ptr %r318)
  %r319 = ptrtoint ptr %r318 to i64
  %r320 = call ptr @bs_map_set_mut(ptr %r312, ptr %r315, i64 %r319)
  store ptr %r320, ptr %r37
  store i64 0, ptr %r302
  br label %if_x_48
if_e_47:
  br label %if_x_48
if_x_48:
  %r321 = load i64, ptr %r302
  br label %f_s_44
f_s_44:
  %r322 = add i64 %r294, 1
  store i64 %r322, ptr %r292
  br label %f_c_42
f_e_45:
  %r323 = load ptr, ptr %r45
  %r324 = getelementptr inbounds i8, ptr %r323, i64 88
  %r325 = load ptr, ptr %r324
  %r326 = getelementptr inbounds i8, ptr %r325, i64 12
  %r327 = load i32, ptr %r326
  %r328 = zext i32 %r327 to i64
  %r329 = getelementptr inbounds i8, ptr %r325, i64 24
  %r330 = load ptr, ptr %r329
  store i64 0, ptr %r331
  br label %f_c_49
f_c_49:
  %r333 = load i64, ptr %r331
  %r334 = icmp slt i64 %r333, %r328
  br i1 %r334, label %f_b_50, label %f_e_52
f_b_50:
  %r335 = getelementptr inbounds i64, ptr %r330, i64 %r333
  %r336 = load i64, ptr %r335
  %r337 = inttoptr i64 %r336 to ptr
  store ptr %r337, ptr %r332
  %r339 = load ptr, ptr %r45
  %r340 = getelementptr inbounds i8, ptr %r339, i64 24
  %r341 = load i1, ptr %r340
  store i1 %r341, ptr %r338
  br i1 %r341, label %sc_end_54, label %sc_rhs_53
sc_rhs_53:
  %r342 = load ptr, ptr %r45
  %r343 = getelementptr inbounds i8, ptr %r342, i64 32
  %r344 = load ptr, ptr %r343
  %r345 = call i1 @bs_fn_core_check_bs_has_cap(ptr %r344, ptr @.str_25)
  %r347 = xor i1 %r345, true
  store i1 %r347, ptr %r338
  br label %sc_end_54
sc_end_54:
  %r348 = load i1, ptr %r338
  store i64 0, ptr %r349
  br i1 %r348, label %if_t_55, label %if_e_56
if_t_55:
  %r350 = load ptr, ptr %r5
  %r351 = load ptr, ptr %r45
  %r352 = getelementptr inbounds i8, ptr %r351, i64 16
  %r353 = load ptr, ptr %r352
  %r354 = call ptr @bs_str_concat(ptr @.str_61, ptr %r353)
  %r355 = call ptr @bs_str_concat(ptr %r354, ptr @.str_49)
  %r356 = load ptr, ptr %r332
  %r357 = getelementptr inbounds i8, ptr %r356, i64 32
  %r358 = load ptr, ptr %r357
  %r359 = call ptr @bs_str_concat(ptr %r355, ptr %r358)
  %r360 = call ptr @bs_str_concat(ptr %r359, ptr @.str_224)
  call void @bs_inc_rc(ptr %r360)
  %r361 = ptrtoint ptr %r360 to i64
  %r362 = call ptr @bs_list_push(ptr %r350, i64 %r361)
  store ptr %r362, ptr %r5
  store i64 0, ptr %r349
  br label %if_x_57
if_e_56:
  br label %if_x_57
if_x_57:
  %r363 = load i64, ptr %r349
  %r364 = load ptr, ptr %r332
  %r365 = getelementptr inbounds i8, ptr %r364, i64 16
  %r366 = load i1, ptr %r365
  store i64 0, ptr %r367
  br i1 %r366, label %if_t_58, label %if_e_59
if_t_58:
  %r368 = load ptr, ptr %r35
  %r369 = load ptr, ptr %r332
  %r370 = getelementptr inbounds i8, ptr %r369, i64 32
  %r371 = load ptr, ptr %r370
  %r372 = load ptr, ptr %r332
  %r373 = getelementptr inbounds i8, ptr %r372, i64 48
  %r374 = load ptr, ptr %r373
  call void @bs_inc_rc(ptr %r374)
  %r375 = ptrtoint ptr %r374 to i64
  %r376 = call ptr @bs_map_set_mut(ptr %r368, ptr %r371, i64 %r375)
  store ptr %r376, ptr %r35
  %r377 = load ptr, ptr %r37
  %r378 = load ptr, ptr %r332
  %r379 = getelementptr inbounds i8, ptr %r378, i64 32
  %r380 = load ptr, ptr %r379
  %r381 = load ptr, ptr %r332
  %r382 = getelementptr inbounds i8, ptr %r381, i64 56
  %r383 = load ptr, ptr %r382
  call void @bs_inc_rc(ptr %r383)
  %r384 = ptrtoint ptr %r383 to i64
  %r385 = call ptr @bs_map_set_mut(ptr %r377, ptr %r380, i64 %r384)
  store ptr %r385, ptr %r37
  store i64 0, ptr %r367
  br label %if_x_60
if_e_59:
  br label %if_x_60
if_x_60:
  %r386 = load i64, ptr %r367
  br label %f_s_51
f_s_51:
  %r387 = add i64 %r333, 1
  store i64 %r387, ptr %r331
  br label %f_c_49
f_e_52:
  br label %f_s_3
f_s_3:
  %r388 = add i64 %r46, 1
  store i64 %r388, ptr %r44
  br label %f_c_1
f_e_4:
  %r389 = load ptr, ptr %r2
  %r390 = getelementptr inbounds i8, ptr %r389, i64 12
  %r391 = load i32, ptr %r390
  %r392 = zext i32 %r391 to i64
  %r393 = getelementptr inbounds i8, ptr %r389, i64 24
  %r394 = load ptr, ptr %r393
  store i64 0, ptr %r395
  br label %f_c_61
f_c_61:
  %r397 = load i64, ptr %r395
  %r398 = icmp slt i64 %r397, %r392
  br i1 %r398, label %f_b_62, label %f_e_64
f_b_62:
  %r399 = getelementptr inbounds i64, ptr %r394, i64 %r397
  %r400 = load i64, ptr %r399
  %r401 = inttoptr i64 %r400 to ptr
  store ptr %r401, ptr %r396
  %r402 = load ptr, ptr %r3
  %r403 = load ptr, ptr %r396
  %r404 = getelementptr inbounds i8, ptr %r403, i64 16
  %r405 = load ptr, ptr %r404
  %r406 = call i8 @bs_map_has(ptr %r402, ptr %r405)
  %r407 = icmp ne i8 %r406, 0
  store i64 0, ptr %r408
  br i1 %r407, label %if_t_65, label %if_e_66
if_t_65:
  br label %f_s_63
if_e_66:
  br label %if_x_67
if_x_67:
  %r409 = load i64, ptr %r408
  %r410 = load ptr, ptr %r396
  %r411 = getelementptr inbounds i8, ptr %r410, i64 24
  %r412 = load i1, ptr %r411
  store i64 0, ptr %r413
  br i1 %r412, label %if_t_68, label %if_e_69
if_t_68:
  %r414 = load ptr, ptr %r396
  %r415 = getelementptr inbounds i8, ptr %r414, i64 40
  %r416 = load ptr, ptr %r415
  %r417 = getelementptr inbounds i8, ptr %r416, i64 12
  %r418 = load i32, ptr %r417
  %r419 = zext i32 %r418 to i64
  %r420 = getelementptr inbounds i8, ptr %r416, i64 24
  %r421 = load ptr, ptr %r420
  store i64 0, ptr %r422
  br label %f_c_71
f_c_71:
  %r424 = load i64, ptr %r422
  %r425 = icmp slt i64 %r424, %r419
  br i1 %r425, label %f_b_72, label %f_e_74
f_b_72:
  %r426 = getelementptr inbounds i64, ptr %r421, i64 %r424
  %r427 = load i64, ptr %r426
  %r428 = inttoptr i64 %r427 to ptr
  store ptr %r428, ptr %r423
  %r429 = load ptr, ptr %r7
  %r430 = load ptr, ptr %r423
  %r431 = getelementptr inbounds i8, ptr %r430, i64 16
  %r432 = load ptr, ptr %r431
  %r433 = call i8 @bs_map_has(ptr %r429, ptr %r432)
  %r434 = icmp ne i8 %r433, 0
  store i64 0, ptr %r435
  br i1 %r434, label %if_t_75, label %if_e_76
if_t_75:
  %r436 = load ptr, ptr %r5
  %r437 = load ptr, ptr %r396
  %r438 = getelementptr inbounds i8, ptr %r437, i64 16
  %r439 = load ptr, ptr %r438
  %r440 = call ptr @bs_str_concat(ptr @.str_225, ptr %r439)
  %r441 = call ptr @bs_str_concat(ptr %r440, ptr @.str_226)
  %r442 = load ptr, ptr %r423
  %r443 = getelementptr inbounds i8, ptr %r442, i64 16
  %r444 = load ptr, ptr %r443
  %r445 = call ptr @bs_str_concat(ptr %r441, ptr %r444)
  %r446 = call ptr @bs_str_concat(ptr %r445, ptr @.str_52)
  call void @bs_inc_rc(ptr %r446)
  %r447 = ptrtoint ptr %r446 to i64
  %r448 = call ptr @bs_list_push(ptr %r436, i64 %r447)
  store ptr %r448, ptr %r5
  store i64 0, ptr %r435
  br label %if_x_77
if_e_76:
  br label %if_x_77
if_x_77:
  %r449 = load i64, ptr %r435
  br label %f_s_73
f_s_73:
  %r450 = add i64 %r424, 1
  store i64 %r450, ptr %r422
  br label %f_c_71
f_e_74:
  store i64 0, ptr %r413
  br label %if_x_70
if_e_69:
  br label %if_x_70
if_x_70:
  %r451 = load i64, ptr %r413
  %r452 = load ptr, ptr %r35
  store ptr %r452, ptr %r453
  call void @bs_inc_rc(ptr %r452)
  %r454 = load ptr, ptr %r37
  store ptr %r454, ptr %r455
  call void @bs_inc_rc(ptr %r454)
  %r456 = load ptr, ptr %r396
  %r457 = getelementptr inbounds i8, ptr %r456, i64 80
  %r458 = load ptr, ptr %r457
  %r459 = getelementptr inbounds i8, ptr %r458, i64 12
  %r460 = load i32, ptr %r459
  %r461 = zext i32 %r460 to i64
  %r462 = getelementptr inbounds i8, ptr %r458, i64 24
  %r463 = load ptr, ptr %r462
  store i64 0, ptr %r464
  br label %f_c_78
f_c_78:
  %r466 = load i64, ptr %r464
  %r467 = icmp slt i64 %r466, %r461
  br i1 %r467, label %f_b_79, label %f_e_81
f_b_79:
  %r468 = getelementptr inbounds i64, ptr %r463, i64 %r466
  %r469 = load i64, ptr %r468
  %r470 = inttoptr i64 %r469 to ptr
  store ptr %r470, ptr %r465
  %r471 = load ptr, ptr %r453
  %r472 = load ptr, ptr %r465
  %r473 = getelementptr inbounds i8, ptr %r472, i64 32
  %r474 = load ptr, ptr %r473
  %r475 = load ptr, ptr %r465
  %r476 = getelementptr inbounds i8, ptr %r475, i64 48
  %r477 = load ptr, ptr %r476
  call void @bs_inc_rc(ptr %r477)
  %r478 = ptrtoint ptr %r477 to i64
  %r479 = call ptr @bs_map_set_mut(ptr %r471, ptr %r474, i64 %r478)
  store ptr %r479, ptr %r453
  %r480 = load ptr, ptr %r455
  %r481 = load ptr, ptr %r465
  %r482 = getelementptr inbounds i8, ptr %r481, i64 32
  %r483 = load ptr, ptr %r482
  %r484 = load ptr, ptr %r465
  %r485 = getelementptr inbounds i8, ptr %r484, i64 56
  %r486 = load ptr, ptr %r485
  call void @bs_inc_rc(ptr %r486)
  %r487 = ptrtoint ptr %r486 to i64
  %r488 = call ptr @bs_map_set_mut(ptr %r480, ptr %r483, i64 %r487)
  store ptr %r488, ptr %r455
  br label %f_s_80
f_s_80:
  %r489 = add i64 %r466, 1
  store i64 %r489, ptr %r464
  br label %f_c_78
f_e_81:
  %r490 = load ptr, ptr %r396
  %r491 = getelementptr inbounds i8, ptr %r490, i64 88
  %r492 = load ptr, ptr %r491
  %r493 = getelementptr inbounds i8, ptr %r492, i64 12
  %r494 = load i32, ptr %r493
  %r495 = zext i32 %r494 to i64
  %r496 = getelementptr inbounds i8, ptr %r492, i64 24
  %r497 = load ptr, ptr %r496
  store i64 0, ptr %r498
  br label %f_c_82
f_c_82:
  %r500 = load i64, ptr %r498
  %r501 = icmp slt i64 %r500, %r495
  br i1 %r501, label %f_b_83, label %f_e_85
f_b_83:
  %r502 = getelementptr inbounds i64, ptr %r497, i64 %r500
  %r503 = load i64, ptr %r502
  %r504 = inttoptr i64 %r503 to ptr
  store ptr %r504, ptr %r499
  %r505 = load ptr, ptr %r453
  %r506 = load ptr, ptr %r499
  %r507 = getelementptr inbounds i8, ptr %r506, i64 32
  %r508 = load ptr, ptr %r507
  %r509 = load ptr, ptr %r499
  %r510 = getelementptr inbounds i8, ptr %r509, i64 48
  %r511 = load ptr, ptr %r510
  call void @bs_inc_rc(ptr %r511)
  %r512 = ptrtoint ptr %r511 to i64
  %r513 = call ptr @bs_map_set_mut(ptr %r505, ptr %r508, i64 %r512)
  store ptr %r513, ptr %r453
  %r514 = load ptr, ptr %r455
  %r515 = load ptr, ptr %r499
  %r516 = getelementptr inbounds i8, ptr %r515, i64 32
  %r517 = load ptr, ptr %r516
  %r518 = load ptr, ptr %r499
  %r519 = getelementptr inbounds i8, ptr %r518, i64 56
  %r520 = load ptr, ptr %r519
  call void @bs_inc_rc(ptr %r520)
  %r521 = ptrtoint ptr %r520 to i64
  %r522 = call ptr @bs_map_set_mut(ptr %r514, ptr %r517, i64 %r521)
  store ptr %r522, ptr %r455
  br label %f_s_84
f_s_84:
  %r523 = add i64 %r500, 1
  store i64 %r523, ptr %r498
  br label %f_c_82
f_e_85:
  %r524 = load ptr, ptr %r396
  %r525 = getelementptr inbounds i8, ptr %r524, i64 80
  %r526 = load ptr, ptr %r525
  %r527 = getelementptr inbounds i8, ptr %r526, i64 12
  %r528 = load i32, ptr %r527
  %r529 = zext i32 %r528 to i64
  %r530 = getelementptr inbounds i8, ptr %r526, i64 24
  %r531 = load ptr, ptr %r530
  store i64 0, ptr %r532
  br label %f_c_86
f_c_86:
  %r534 = load i64, ptr %r532
  %r535 = icmp slt i64 %r534, %r529
  br i1 %r535, label %f_b_87, label %f_e_89
f_b_87:
  %r536 = getelementptr inbounds i64, ptr %r531, i64 %r534
  %r537 = load i64, ptr %r536
  %r538 = inttoptr i64 %r537 to ptr
  store ptr %r538, ptr %r533
  %r539 = call ptr @bs_map_new()
  store ptr %r539, ptr %r540
  %r541 = load ptr, ptr %r533
  %r542 = getelementptr inbounds i8, ptr %r541, i64 48
  %r543 = load ptr, ptr %r542
  %r544 = getelementptr inbounds i8, ptr %r543, i64 12
  %r545 = load i32, ptr %r544
  %r546 = zext i32 %r545 to i64
  %r547 = getelementptr inbounds i8, ptr %r543, i64 24
  %r548 = load ptr, ptr %r547
  store i64 0, ptr %r549
  br label %f_c_90
f_c_90:
  %r551 = load i64, ptr %r549
  %r552 = icmp slt i64 %r551, %r546
  br i1 %r552, label %f_b_91, label %f_e_93
f_b_91:
  %r553 = getelementptr inbounds i64, ptr %r548, i64 %r551
  %r554 = load i64, ptr %r553
  %r555 = inttoptr i64 %r554 to ptr
  store ptr %r555, ptr %r550
  %r556 = load ptr, ptr %r540
  %r557 = load ptr, ptr %r550
  %r558 = getelementptr inbounds i8, ptr %r557, i64 16
  %r559 = load ptr, ptr %r558
  %r560 = load ptr, ptr %r550
  %r561 = getelementptr inbounds i8, ptr %r560, i64 24
  %r562 = load ptr, ptr %r561
  call void @bs_inc_rc(ptr %r562)
  %r563 = ptrtoint ptr %r562 to i64
  %r564 = call ptr @bs_map_set_mut(ptr %r556, ptr %r559, i64 %r563)
  store ptr %r564, ptr %r540
  br label %f_s_92
f_s_92:
  %r565 = add i64 %r551, 1
  store i64 %r565, ptr %r549
  br label %f_c_90
f_e_93:
  %r566 = call ptr @bs_alloc(i32 6, i32 14, i64 112)
  %r567 = load ptr, ptr %r396
  %r568 = getelementptr inbounds i8, ptr %r567, i64 16
  %r569 = load ptr, ptr %r568
  call void @bs_inc_rc(ptr %r569)
  %r570 = getelementptr inbounds i8, ptr %r566, i64 16
  store ptr %r569, ptr %r570
  %r571 = load ptr, ptr %r533
  %r572 = getelementptr inbounds i8, ptr %r571, i64 32
  %r573 = load ptr, ptr %r572
  call void @bs_inc_rc(ptr %r573)
  %r574 = getelementptr inbounds i8, ptr %r566, i64 24
  store ptr %r573, ptr %r574
  %r575 = load ptr, ptr %r396
  %r576 = getelementptr inbounds i8, ptr %r575, i64 24
  %r577 = load i1, ptr %r576
  %r578 = getelementptr inbounds i8, ptr %r566, i64 32
  store i1 %r577, ptr %r578
  %r579 = load ptr, ptr %r396
  %r580 = getelementptr inbounds i8, ptr %r579, i64 32
  %r581 = load ptr, ptr %r580
  call void @bs_inc_rc(ptr %r581)
  %r582 = getelementptr inbounds i8, ptr %r566, i64 40
  store ptr %r581, ptr %r582
  %r583 = load ptr, ptr %r533
  %r584 = getelementptr inbounds i8, ptr %r583, i64 56
  %r585 = load ptr, ptr %r584
  call void @bs_inc_rc(ptr %r585)
  %r586 = getelementptr inbounds i8, ptr %r566, i64 48
  store ptr %r585, ptr %r586
  %r587 = load ptr, ptr %r540
  call void @bs_inc_rc(ptr %r587)
  %r588 = getelementptr inbounds i8, ptr %r566, i64 56
  store ptr %r587, ptr %r588
  %r589 = call ptr @bs_map_new()
  call void @bs_inc_rc(ptr %r589)
  %r590 = getelementptr inbounds i8, ptr %r566, i64 64
  store ptr %r589, ptr %r590
  %r591 = load ptr, ptr %r453
  call void @bs_inc_rc(ptr %r591)
  %r592 = getelementptr inbounds i8, ptr %r566, i64 72
  store ptr %r591, ptr %r592
  %r593 = load ptr, ptr %r455
  call void @bs_inc_rc(ptr %r593)
  %r594 = getelementptr inbounds i8, ptr %r566, i64 80
  store ptr %r593, ptr %r594
  %r595 = load ptr, ptr %r9
  call void @bs_inc_rc(ptr %r595)
  %r596 = getelementptr inbounds i8, ptr %r566, i64 88
  store ptr %r595, ptr %r596
  %r597 = load ptr, ptr %r27
  call void @bs_inc_rc(ptr %r597)
  %r598 = getelementptr inbounds i8, ptr %r566, i64 96
  store ptr %r597, ptr %r598
  %r599 = load ptr, ptr %r29
  call void @bs_inc_rc(ptr %r599)
  %r600 = getelementptr inbounds i8, ptr %r566, i64 104
  store ptr %r599, ptr %r600
  %r601 = load ptr, ptr %r33
  call void @bs_inc_rc(ptr %r601)
  %r602 = getelementptr inbounds i8, ptr %r566, i64 112
  store ptr %r601, ptr %r602
  %r603 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r603)
  %r604 = getelementptr inbounds i8, ptr %r566, i64 120
  store ptr %r603, ptr %r604
  store ptr %r566, ptr %r605
  %r606 = load ptr, ptr %r605
  %r607 = load ptr, ptr %r533
  %r608 = getelementptr inbounds i8, ptr %r607, i64 64
  %r609 = load ptr, ptr %r608
  %r610 = call ptr @bs_fn_core_check_bs_check_block(ptr %r606, ptr %r609)
  store ptr %r610, ptr %r611
  %r612 = load ptr, ptr %r611
  %r613 = getelementptr inbounds i8, ptr %r612, i64 16
  %r614 = load ptr, ptr %r613
  %r615 = getelementptr inbounds i8, ptr %r614, i64 120
  %r616 = load ptr, ptr %r615
  call void @bs_inc_rc(ptr %r616)
  store ptr %r616, ptr %r5
  %r617 = load ptr, ptr %r611
  call void @bs_dec_rc(ptr %r617)
  %r618 = load ptr, ptr %r605
  call void @bs_dec_rc(ptr %r618)
  %r619 = load ptr, ptr %r540
  call void @bs_dec_rc(ptr %r619)
  br label %f_s_88
f_s_88:
  %r620 = add i64 %r534, 1
  store i64 %r620, ptr %r532
  br label %f_c_86
f_e_89:
  %r621 = load ptr, ptr %r396
  %r622 = getelementptr inbounds i8, ptr %r621, i64 72
  %r623 = load ptr, ptr %r622
  %r624 = getelementptr inbounds i8, ptr %r623, i64 12
  %r625 = load i32, ptr %r624
  %r626 = zext i32 %r625 to i64
  %r627 = getelementptr inbounds i8, ptr %r623, i64 24
  %r628 = load ptr, ptr %r627
  store i64 0, ptr %r629
  br label %f_c_94
f_c_94:
  %r631 = load i64, ptr %r629
  %r632 = icmp slt i64 %r631, %r626
  br i1 %r632, label %f_b_95, label %f_e_97
f_b_95:
  %r633 = getelementptr inbounds i64, ptr %r628, i64 %r631
  %r634 = load i64, ptr %r633
  %r635 = inttoptr i64 %r634 to ptr
  store ptr %r635, ptr %r630
  %r636 = load ptr, ptr %r630
  %r637 = getelementptr inbounds i8, ptr %r636, i64 16
  %r638 = load ptr, ptr %r637
  %r639 = call i8 @bs_str_eq(ptr %r638, ptr @.str_3)
  %r640 = icmp ne i8 %r639, 0
  %r641 = xor i1 %r640, true
  store i64 0, ptr %r642
  br i1 %r641, label %if_t_98, label %if_e_99
if_t_98:
  %r643 = load ptr, ptr %r31
  %r644 = load ptr, ptr %r630
  %r645 = getelementptr inbounds i8, ptr %r644, i64 16
  %r646 = load ptr, ptr %r645
  %r647 = call i8 @bs_map_has(ptr %r643, ptr %r646)
  %r648 = icmp ne i8 %r647, 0
  %r650 = xor i1 %r648, true
  store i64 0, ptr %r651
  br i1 %r650, label %if_t_101, label %if_e_102
if_t_101:
  %r652 = load ptr, ptr %r5
  %r653 = load ptr, ptr %r396
  %r654 = getelementptr inbounds i8, ptr %r653, i64 16
  %r655 = load ptr, ptr %r654
  %r656 = call ptr @bs_str_concat(ptr @.str_227, ptr %r655)
  %r657 = call ptr @bs_str_concat(ptr %r656, ptr @.str_228)
  %r658 = load ptr, ptr %r630
  %r659 = getelementptr inbounds i8, ptr %r658, i64 16
  %r660 = load ptr, ptr %r659
  %r661 = call ptr @bs_str_concat(ptr %r657, ptr %r660)
  %r662 = call ptr @bs_str_concat(ptr %r661, ptr @.str_229)
  %r663 = load ptr, ptr %r630
  %r664 = getelementptr inbounds i8, ptr %r663, i64 16
  %r665 = load ptr, ptr %r664
  %r666 = call ptr @bs_str_concat(ptr %r662, ptr %r665)
  %r667 = call ptr @bs_str_concat(ptr %r666, ptr @.str_230)
  %r668 = load ptr, ptr %r630
  %r669 = getelementptr inbounds i8, ptr %r668, i64 24
  %r670 = load ptr, ptr %r669
  %r671 = call ptr @bs_str_concat(ptr %r667, ptr %r670)
  %r672 = call ptr @bs_str_concat(ptr %r671, ptr @.str_52)
  call void @bs_inc_rc(ptr %r672)
  %r673 = ptrtoint ptr %r672 to i64
  %r674 = call ptr @bs_list_push(ptr %r652, i64 %r673)
  store ptr %r674, ptr %r5
  store i64 0, ptr %r651
  br label %if_x_103
if_e_102:
  %r675 = load ptr, ptr %r31
  %r676 = load ptr, ptr %r630
  %r677 = getelementptr inbounds i8, ptr %r676, i64 16
  %r678 = load ptr, ptr %r677
  %r679 = call ptr @bs_map_get(ptr %r675, ptr %r678)
  %r680 = getelementptr inbounds i8, ptr %r679, i64 16
  %r681 = load i64, ptr %r680
  %r682 = icmp eq i64 %r681, 0
  br i1 %r682, label %coal_fb_104, label %coal_ok_105
coal_fb_104:
  %r684 = call ptr @bs_list_alloc(i64 0)
  store ptr %r684, ptr %r683
  br label %coal_end_106
coal_ok_105:
  %r685 = getelementptr inbounds i8, ptr %r679, i64 24
  %r686 = load i64, ptr %r685
  %r687 = inttoptr i64 %r686 to ptr
  store ptr %r687, ptr %r683
  br label %coal_end_106
coal_end_106:
  %r688 = load ptr, ptr %r683
  store ptr %r688, ptr %r689
  call void @bs_inc_rc(ptr %r688)
  %r690 = load ptr, ptr %r689
  %r691 = getelementptr inbounds i8, ptr %r690, i64 12
  %r692 = load i32, ptr %r691
  %r693 = zext i32 %r692 to i64
  %r694 = getelementptr inbounds i8, ptr %r690, i64 24
  %r695 = load ptr, ptr %r694
  store i64 0, ptr %r696
  br label %f_c_107
f_c_107:
  %r698 = load i64, ptr %r696
  %r699 = icmp slt i64 %r698, %r693
  br i1 %r699, label %f_b_108, label %f_e_110
f_b_108:
  %r700 = getelementptr inbounds i64, ptr %r695, i64 %r698
  %r701 = load i64, ptr %r700
  %r702 = inttoptr i64 %r701 to ptr
  store ptr %r702, ptr %r697
  store i1 false, ptr %r703
  %r704 = load ptr, ptr %r630
  %r705 = getelementptr inbounds i8, ptr %r704, i64 32
  %r706 = load ptr, ptr %r705
  %r707 = getelementptr inbounds i8, ptr %r706, i64 12
  %r708 = load i32, ptr %r707
  %r709 = zext i32 %r708 to i64
  %r710 = getelementptr inbounds i8, ptr %r706, i64 24
  %r711 = load ptr, ptr %r710
  store i64 0, ptr %r712
  br label %f_c_111
f_c_111:
  %r714 = load i64, ptr %r712
  %r715 = icmp slt i64 %r714, %r709
  br i1 %r715, label %f_b_112, label %f_e_114
f_b_112:
  %r716 = getelementptr inbounds i64, ptr %r711, i64 %r714
  %r717 = load i64, ptr %r716
  %r718 = inttoptr i64 %r717 to ptr
  store ptr %r718, ptr %r713
  %r719 = load ptr, ptr %r713
  %r720 = getelementptr inbounds i8, ptr %r719, i64 32
  %r721 = load ptr, ptr %r720
  %r722 = load ptr, ptr %r697
  %r723 = getelementptr inbounds i8, ptr %r722, i64 16
  %r724 = load ptr, ptr %r723
  %r725 = call i8 @bs_str_eq(ptr %r721, ptr %r724)
  %r726 = icmp ne i8 %r725, 0
  store i64 0, ptr %r727
  br i1 %r726, label %if_t_115, label %if_e_116
if_t_115:
  store i1 true, ptr %r703
  %r728 = load ptr, ptr %r713
  %r729 = getelementptr inbounds i8, ptr %r728, i64 48
  %r730 = load ptr, ptr %r729
  %r731 = getelementptr inbounds i8, ptr %r730, i64 12
  %r732 = load i32, ptr %r731
  %r733 = zext i32 %r732 to i64
  %r734 = load ptr, ptr %r697
  %r735 = getelementptr inbounds i8, ptr %r734, i64 24
  %r736 = load ptr, ptr %r735
  %r737 = getelementptr inbounds i8, ptr %r736, i64 12
  %r738 = load i32, ptr %r737
  %r739 = zext i32 %r738 to i64
  %r740 = icmp ne i64 %r733, %r739
  store i64 0, ptr %r741
  br i1 %r740, label %if_t_118, label %if_e_119
if_t_118:
  %r742 = load ptr, ptr %r5
  %r743 = load ptr, ptr %r396
  %r744 = getelementptr inbounds i8, ptr %r743, i64 16
  %r745 = load ptr, ptr %r744
  %r746 = call ptr @bs_str_concat(ptr @.str_227, ptr %r745)
  %r747 = call ptr @bs_str_concat(ptr %r746, ptr @.str_231)
  %r748 = load ptr, ptr %r630
  %r749 = getelementptr inbounds i8, ptr %r748, i64 16
  %r750 = load ptr, ptr %r749
  %r751 = call ptr @bs_str_concat(ptr %r747, ptr %r750)
  %r752 = call ptr @bs_str_concat(ptr %r751, ptr @.str_230)
  %r753 = load ptr, ptr %r630
  %r754 = getelementptr inbounds i8, ptr %r753, i64 24
  %r755 = load ptr, ptr %r754
  %r756 = call ptr @bs_str_concat(ptr %r752, ptr %r755)
  %r757 = call ptr @bs_str_concat(ptr %r756, ptr @.str_232)
  %r758 = load ptr, ptr %r713
  %r759 = getelementptr inbounds i8, ptr %r758, i64 32
  %r760 = load ptr, ptr %r759
  %r761 = call ptr @bs_str_concat(ptr %r757, ptr %r760)
  %r762 = call ptr @bs_str_concat(ptr %r761, ptr @.str_233)
  %r763 = load ptr, ptr %r713
  %r764 = getelementptr inbounds i8, ptr %r763, i64 48
  %r765 = load ptr, ptr %r764
  %r766 = getelementptr inbounds i8, ptr %r765, i64 12
  %r767 = load i32, ptr %r766
  %r768 = zext i32 %r767 to i64
  %r769 = call ptr @bs_int_to_str(i64 %r768)
  %r770 = call ptr @bs_str_concat(ptr %r762, ptr %r769)
  %r771 = call ptr @bs_str_concat(ptr %r770, ptr @.str_234)
  %r772 = load ptr, ptr %r697
  %r773 = getelementptr inbounds i8, ptr %r772, i64 24
  %r774 = load ptr, ptr %r773
  %r775 = getelementptr inbounds i8, ptr %r774, i64 12
  %r776 = load i32, ptr %r775
  %r777 = zext i32 %r776 to i64
  %r778 = call ptr @bs_int_to_str(i64 %r777)
  %r779 = call ptr @bs_str_concat(ptr %r771, ptr %r778)
  call void @bs_inc_rc(ptr %r779)
  %r780 = ptrtoint ptr %r779 to i64
  %r781 = call ptr @bs_list_push(ptr %r742, i64 %r780)
  store ptr %r781, ptr %r5
  store i64 0, ptr %r741
  br label %if_x_120
if_e_119:
  br label %if_x_120
if_x_120:
  %r782 = load i64, ptr %r741
  br label %f_e_114
if_e_116:
  br label %if_x_117
if_x_117:
  %r783 = load i64, ptr %r727
  br label %f_s_113
f_s_113:
  %r784 = add i64 %r714, 1
  store i64 %r784, ptr %r712
  br label %f_c_111
f_e_114:
  %r785 = load i1, ptr %r703
  %r787 = xor i1 %r785, true
  store i64 0, ptr %r788
  br i1 %r787, label %if_t_121, label %if_e_122
if_t_121:
  %r789 = load ptr, ptr %r5
  %r790 = load ptr, ptr %r396
  %r791 = getelementptr inbounds i8, ptr %r790, i64 16
  %r792 = load ptr, ptr %r791
  %r793 = call ptr @bs_str_concat(ptr @.str_227, ptr %r792)
  %r794 = call ptr @bs_str_concat(ptr %r793, ptr @.str_231)
  %r795 = load ptr, ptr %r630
  %r796 = getelementptr inbounds i8, ptr %r795, i64 16
  %r797 = load ptr, ptr %r796
  %r798 = call ptr @bs_str_concat(ptr %r794, ptr %r797)
  %r799 = call ptr @bs_str_concat(ptr %r798, ptr @.str_230)
  %r800 = load ptr, ptr %r630
  %r801 = getelementptr inbounds i8, ptr %r800, i64 24
  %r802 = load ptr, ptr %r801
  %r803 = call ptr @bs_str_concat(ptr %r799, ptr %r802)
  %r804 = call ptr @bs_str_concat(ptr %r803, ptr @.str_235)
  %r805 = load ptr, ptr %r697
  %r806 = getelementptr inbounds i8, ptr %r805, i64 16
  %r807 = load ptr, ptr %r806
  %r808 = call ptr @bs_str_concat(ptr %r804, ptr %r807)
  %r809 = call ptr @bs_str_concat(ptr %r808, ptr @.str_52)
  call void @bs_inc_rc(ptr %r809)
  %r810 = ptrtoint ptr %r809 to i64
  %r811 = call ptr @bs_list_push(ptr %r789, i64 %r810)
  store ptr %r811, ptr %r5
  store i64 0, ptr %r788
  br label %if_x_123
if_e_122:
  br label %if_x_123
if_x_123:
  %r812 = load i64, ptr %r788
  br label %f_s_109
f_s_109:
  %r813 = add i64 %r698, 1
  store i64 %r813, ptr %r696
  br label %f_c_107
f_e_110:
  %r814 = load ptr, ptr %r689
  call void @bs_dec_rc(ptr %r814)
  store i64 0, ptr %r651
  br label %if_x_103
if_x_103:
  %r815 = load i64, ptr %r651
  store i64 %r815, ptr %r642
  br label %if_x_100
if_e_99:
  br label %if_x_100
if_x_100:
  %r816 = load i64, ptr %r642
  %r817 = load ptr, ptr %r630
  %r818 = getelementptr inbounds i8, ptr %r817, i64 32
  %r819 = load ptr, ptr %r818
  %r820 = getelementptr inbounds i8, ptr %r819, i64 12
  %r821 = load i32, ptr %r820
  %r822 = zext i32 %r821 to i64
  %r823 = getelementptr inbounds i8, ptr %r819, i64 24
  %r824 = load ptr, ptr %r823
  store i64 0, ptr %r825
  br label %f_c_124
f_c_124:
  %r827 = load i64, ptr %r825
  %r828 = icmp slt i64 %r827, %r822
  br i1 %r828, label %f_b_125, label %f_e_127
f_b_125:
  %r829 = getelementptr inbounds i64, ptr %r824, i64 %r827
  %r830 = load i64, ptr %r829
  %r831 = inttoptr i64 %r830 to ptr
  store ptr %r831, ptr %r826
  %r832 = call ptr @bs_map_new()
  store ptr %r832, ptr %r833
  %r834 = load ptr, ptr %r826
  %r835 = getelementptr inbounds i8, ptr %r834, i64 48
  %r836 = load ptr, ptr %r835
  %r837 = getelementptr inbounds i8, ptr %r836, i64 12
  %r838 = load i32, ptr %r837
  %r839 = zext i32 %r838 to i64
  %r840 = getelementptr inbounds i8, ptr %r836, i64 24
  %r841 = load ptr, ptr %r840
  store i64 0, ptr %r842
  br label %f_c_128
f_c_128:
  %r844 = load i64, ptr %r842
  %r845 = icmp slt i64 %r844, %r839
  br i1 %r845, label %f_b_129, label %f_e_131
f_b_129:
  %r846 = getelementptr inbounds i64, ptr %r841, i64 %r844
  %r847 = load i64, ptr %r846
  %r848 = inttoptr i64 %r847 to ptr
  store ptr %r848, ptr %r843
  %r849 = load ptr, ptr %r833
  %r850 = load ptr, ptr %r843
  %r851 = getelementptr inbounds i8, ptr %r850, i64 16
  %r852 = load ptr, ptr %r851
  %r853 = load ptr, ptr %r843
  %r854 = getelementptr inbounds i8, ptr %r853, i64 24
  %r855 = load ptr, ptr %r854
  call void @bs_inc_rc(ptr %r855)
  %r856 = ptrtoint ptr %r855 to i64
  %r857 = call ptr @bs_map_set_mut(ptr %r849, ptr %r852, i64 %r856)
  store ptr %r857, ptr %r833
  br label %f_s_130
f_s_130:
  %r858 = add i64 %r844, 1
  store i64 %r858, ptr %r842
  br label %f_c_128
f_e_131:
  %r859 = call ptr @bs_alloc(i32 6, i32 14, i64 112)
  %r860 = load ptr, ptr %r396
  %r861 = getelementptr inbounds i8, ptr %r860, i64 16
  %r862 = load ptr, ptr %r861
  call void @bs_inc_rc(ptr %r862)
  %r863 = getelementptr inbounds i8, ptr %r859, i64 16
  store ptr %r862, ptr %r863
  %r864 = load ptr, ptr %r630
  %r865 = getelementptr inbounds i8, ptr %r864, i64 24
  %r866 = load ptr, ptr %r865
  %r867 = call ptr @bs_str_concat(ptr %r866, ptr @.str_47)
  %r868 = load ptr, ptr %r826
  %r869 = getelementptr inbounds i8, ptr %r868, i64 32
  %r870 = load ptr, ptr %r869
  %r871 = call ptr @bs_str_concat(ptr %r867, ptr %r870)
  call void @bs_inc_rc(ptr %r871)
  %r872 = getelementptr inbounds i8, ptr %r859, i64 24
  store ptr %r871, ptr %r872
  %r873 = load ptr, ptr %r396
  %r874 = getelementptr inbounds i8, ptr %r873, i64 24
  %r875 = load i1, ptr %r874
  %r876 = getelementptr inbounds i8, ptr %r859, i64 32
  store i1 %r875, ptr %r876
  %r877 = load ptr, ptr %r396
  %r878 = getelementptr inbounds i8, ptr %r877, i64 32
  %r879 = load ptr, ptr %r878
  call void @bs_inc_rc(ptr %r879)
  %r880 = getelementptr inbounds i8, ptr %r859, i64 40
  store ptr %r879, ptr %r880
  %r881 = load ptr, ptr %r826
  %r882 = getelementptr inbounds i8, ptr %r881, i64 56
  %r883 = load ptr, ptr %r882
  call void @bs_inc_rc(ptr %r883)
  %r884 = getelementptr inbounds i8, ptr %r859, i64 48
  store ptr %r883, ptr %r884
  %r885 = load ptr, ptr %r833
  call void @bs_inc_rc(ptr %r885)
  %r886 = getelementptr inbounds i8, ptr %r859, i64 56
  store ptr %r885, ptr %r886
  %r887 = call ptr @bs_map_new()
  call void @bs_inc_rc(ptr %r887)
  %r888 = getelementptr inbounds i8, ptr %r859, i64 64
  store ptr %r887, ptr %r888
  %r889 = load ptr, ptr %r453
  call void @bs_inc_rc(ptr %r889)
  %r890 = getelementptr inbounds i8, ptr %r859, i64 72
  store ptr %r889, ptr %r890
  %r891 = load ptr, ptr %r455
  call void @bs_inc_rc(ptr %r891)
  %r892 = getelementptr inbounds i8, ptr %r859, i64 80
  store ptr %r891, ptr %r892
  %r893 = load ptr, ptr %r9
  call void @bs_inc_rc(ptr %r893)
  %r894 = getelementptr inbounds i8, ptr %r859, i64 88
  store ptr %r893, ptr %r894
  %r895 = load ptr, ptr %r27
  call void @bs_inc_rc(ptr %r895)
  %r896 = getelementptr inbounds i8, ptr %r859, i64 96
  store ptr %r895, ptr %r896
  %r897 = load ptr, ptr %r29
  call void @bs_inc_rc(ptr %r897)
  %r898 = getelementptr inbounds i8, ptr %r859, i64 104
  store ptr %r897, ptr %r898
  %r899 = load ptr, ptr %r33
  call void @bs_inc_rc(ptr %r899)
  %r900 = getelementptr inbounds i8, ptr %r859, i64 112
  store ptr %r899, ptr %r900
  %r901 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r901)
  %r902 = getelementptr inbounds i8, ptr %r859, i64 120
  store ptr %r901, ptr %r902
  store ptr %r859, ptr %r903
  %r904 = load ptr, ptr %r903
  %r905 = load ptr, ptr %r826
  %r906 = getelementptr inbounds i8, ptr %r905, i64 64
  %r907 = load ptr, ptr %r906
  %r908 = call ptr @bs_fn_core_check_bs_check_block(ptr %r904, ptr %r907)
  store ptr %r908, ptr %r909
  %r910 = load ptr, ptr %r909
  %r911 = getelementptr inbounds i8, ptr %r910, i64 16
  %r912 = load ptr, ptr %r911
  %r913 = getelementptr inbounds i8, ptr %r912, i64 120
  %r914 = load ptr, ptr %r913
  call void @bs_inc_rc(ptr %r914)
  store ptr %r914, ptr %r5
  %r915 = load ptr, ptr %r909
  call void @bs_dec_rc(ptr %r915)
  %r916 = load ptr, ptr %r903
  call void @bs_dec_rc(ptr %r916)
  %r917 = load ptr, ptr %r833
  call void @bs_dec_rc(ptr %r917)
  br label %f_s_126
f_s_126:
  %r918 = add i64 %r827, 1
  store i64 %r918, ptr %r825
  br label %f_c_124
f_e_127:
  br label %f_s_96
f_s_96:
  %r919 = add i64 %r631, 1
  store i64 %r919, ptr %r629
  br label %f_c_94
f_e_97:
  %r920 = load ptr, ptr %r455
  call void @bs_dec_rc(ptr %r920)
  %r921 = load ptr, ptr %r453
  call void @bs_dec_rc(ptr %r921)
  br label %f_s_63
f_s_63:
  %r922 = add i64 %r397, 1
  store i64 %r922, ptr %r395
  br label %f_c_61
f_e_64:
  %r923 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r923)
  %r924 = load ptr, ptr %r37
  %r925 = icmp ne ptr %r924, %r923
  br i1 %r925, label %arc_d_132, label %arc_s_133
arc_d_132:
  call void @bs_dec_rc(ptr %r924)
  br label %arc_s_133
arc_s_133:
  %r926 = load ptr, ptr %r35
  %r927 = icmp ne ptr %r926, %r923
  br i1 %r927, label %arc_d_134, label %arc_s_135
arc_d_134:
  call void @bs_dec_rc(ptr %r926)
  br label %arc_s_135
arc_s_135:
  %r928 = load ptr, ptr %r33
  %r929 = icmp ne ptr %r928, %r923
  br i1 %r929, label %arc_d_136, label %arc_s_137
arc_d_136:
  call void @bs_dec_rc(ptr %r928)
  br label %arc_s_137
arc_s_137:
  %r930 = load ptr, ptr %r31
  %r931 = icmp ne ptr %r930, %r923
  br i1 %r931, label %arc_d_138, label %arc_s_139
arc_d_138:
  call void @bs_dec_rc(ptr %r930)
  br label %arc_s_139
arc_s_139:
  %r932 = load ptr, ptr %r29
  %r933 = icmp ne ptr %r932, %r923
  br i1 %r933, label %arc_d_140, label %arc_s_141
arc_d_140:
  call void @bs_dec_rc(ptr %r932)
  br label %arc_s_141
arc_s_141:
  %r934 = load ptr, ptr %r27
  %r935 = icmp ne ptr %r934, %r923
  br i1 %r935, label %arc_d_142, label %arc_s_143
arc_d_142:
  call void @bs_dec_rc(ptr %r934)
  br label %arc_s_143
arc_s_143:
  %r936 = load ptr, ptr %r9
  %r937 = icmp ne ptr %r936, %r923
  br i1 %r937, label %arc_d_144, label %arc_s_145
arc_d_144:
  call void @bs_dec_rc(ptr %r936)
  br label %arc_s_145
arc_s_145:
  %r938 = load ptr, ptr %r7
  %r939 = icmp ne ptr %r938, %r923
  br i1 %r939, label %arc_d_146, label %arc_s_147
arc_d_146:
  call void @bs_dec_rc(ptr %r938)
  br label %arc_s_147
arc_s_147:
  %r940 = load ptr, ptr %r5
  %r941 = icmp ne ptr %r940, %r923
  br i1 %r941, label %arc_d_148, label %arc_s_149
arc_d_148:
  call void @bs_dec_rc(ptr %r940)
  br label %arc_s_149
arc_s_149:
  ret ptr %r923

}

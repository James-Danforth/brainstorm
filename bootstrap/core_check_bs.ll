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
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_compress(ptr)
declare ptr @bs_fn_core_parser_bs_parse_module_summary(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_core_bs()
declare ptr @bs_fn_core_graph_bs_render_module_map(ptr)
declare ptr @bs_fn_core_editor_bs_splice_rm(ptr, ptr)
declare ptr @bs_fn_core_lexer_bs_tokenize(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr)
declare i1 @bs_fn_core_editor_bs_src_contains_ident(ptr, ptr)
declare ptr @bs_fn_core_tokens_bs_keyword_kind(ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_toml(ptr)
declare i64 @bs_main()
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_decompress(ptr)
declare ptr @bs_fn_core_editor_bs_materialize_map_file(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_runtime_decls()
declare ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr)
declare i1 @bs_fn_core_editor_bs_is_ident_byte(i64)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr, ptr, i1)
declare ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr)
declare ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr)
declare ptr @bs_fn_core_editor_bs_rename_in_source(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_auto_imports_for(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_main_bs()
declare ptr @bs_fn_core_graph_bs_render_project_map(ptr)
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
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)
declare ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr, ptr)
declare i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr)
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
@.str_80 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"get\00" }, align 8
@.str_81 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"now_unix\00" }, align 8
@.str_82 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"now_ms\00" }, align 8
@.str_83 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"exec\00" }, align 8
@.str_84 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"exec_batch\00" }, align 8
@.str_85 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"sha256\00" }, align 8
@.str_86 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"hmac_sha256\00" }, align 8
@.str_87 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"random_hex\00" }, align 8
@.str_88 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"kdf_sha256\00" }, align 8
@.str_89 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"listen\00" }, align 8
@.str_90 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"listen_addr\00" }, align 8
@.str_91 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"accept\00" }, align 8
@.str_92 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"Result<int, str>\00" }, align 8
@.str_93 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"read\00" }, align 8
@.str_94 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"write\00" }, align 8
@.str_95 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"Result<Unit, str>\00" }, align 8
@.str_96 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"close\00" }, align 8
@.str_97 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"append_text\00" }, align 8
@.str_98 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Simd\00" }, align 8
@.str_99 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"dot_f64\00" }, align 8
@.str_100 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"l2_f64\00" }, align 8
@.str_101 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"escape\00" }, align 8
@.str_102 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"is_valid\00" }, align 8
@.str_103 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"get_str\00" }, align 8
@.str_104 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"get_int\00" }, align 8
@.str_105 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option<int>\00" }, align 8
@.str_106 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"get_bool\00" }, align 8
@.str_107 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"Option<bool>\00" }, align 8
@.str_108 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"get_list\00" }, align 8
@.str_109 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"Option<List<str>>\00" }, align 8
@.str_110 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"new\00" }, align 8
@.str_111 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Map<str, Any>\00" }, align 8
@.str_112 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"IntMap\00" }, align 8
@.str_113 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Par\00" }, align 8
@.str_114 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"map_int\00" }, align 8
@.str_115 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"List<int>\00" }, align 8
@.str_116 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"ByteBuf\00" }, align 8
@.str_117 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"StrBuf\00" }, align 8
@.str_118 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"BitSet\00" }, align 8
@.str_119 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Arena\00" }, align 8
@.str_120 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"begin\00" }, align 8
@.str_121 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"end\00" }, align 8
@.str_122 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"used\00" }, align 8
@.str_123 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"persist_str\00" }, align 8
@.str_124 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"persist_bytes\00" }, align 8
@.str_125 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"num_cpus\00" }, align 8
@.str_126 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"Channel\00" }, align 8
@.str_127 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"Channel<Any>\00" }, align 8
@.str_128 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Task\00" }, align 8
@.str_129 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"spawn\00" }, align 8
@.str_130 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Task<Any>\00" }, align 8
@.str_131 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"all\00" }, align 8
@.str_132 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"sleep_ms\00" }, align 8
@.str_133 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"from_json\00" }, align 8
@.str_134 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"dot_i64\00" }, align 8
@.str_135 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"dot_i8\00" }, align 8
@.str_136 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"sad_u8\00" }, align 8
@.str_137 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"add_i64\00" }, align 8
@.str_138 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"read_bytes\00" }, align 8
@.str_139 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"Result<Bytes, str>\00" }, align 8
@.str_140 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"len\00" }, align 8
@.str_141 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"byte_at\00" }, align 8
@.str_142 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"read_i32\00" }, align 8
@.str_143 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"index_of\00" }, align 8
@.str_144 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"last_index_of\00" }, align 8
@.str_145 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"to_json\00" }, align 8
@.str_146 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"send\00" }, align 8
@.str_147 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"recv\00" }, align 8
@.str_148 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"try_recv\00" }, align 8
@.str_149 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"recv_timeout\00" }, align 8
@.str_150 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option<Any>\00" }, align 8
@.str_151 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"await\00" }, align 8
@.str_152 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"await_timeout\00" }, align 8
@.str_153 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"any\00" }, align 8
@.str_154 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"each\00" }, align 8
@.str_155 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"find\00" }, align 8
@.str_156 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"fold\00" }, align 8
@.str_157 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"keys\00" }, align 8
@.str_158 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"set\00" }, align 8
@.str_159 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"write_i32\00" }, align 8
@.str_160 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"push_bytes\00" }, align 8
@.str_161 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_bytes\00" }, align 8
@.str_162 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"slice\00" }, align 8
@.str_163 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"append\00" }, align 8
@.str_164 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"to_list\00" }, align 8
@.str_165 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"push\00" }, align 8
@.str_166 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"trim\00" }, align 8
@.str_167 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_upper\00" }, align 8
@.str_168 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_lower\00" }, align 8
@.str_169 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"replace\00" }, align 8
@.str_170 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"join\00" }, align 8
@.str_171 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"to_str\00" }, align 8
@.str_172 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"contains\00" }, align 8
@.str_173 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"starts_with\00" }, align 8
@.str_174 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"ends_with\00" }, align 8
@.str_175 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"has\00" }, align 8
@.str_176 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"split\00" }, align 8
@.str_177 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"lines\00" }, align 8
@.str_178 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"remove\00" }, align 8
@.str_179 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"filter\00" }, align 8
@.str_180 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"map\00" }, align 8
@.str_181 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"->\00" }, align 8
@.str_182 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0202 \00" }, align 8
@.str_183 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c": `\00" }, align 8
@.str_184 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"` expects \00" }, align 8
@.str_185 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" arg(s), got \00" }, align 8
@.str_186 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0203 \00" }, align 8
@.str_187 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c": arg `\00" }, align 8
@.str_188 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"` of `\00" }, align 8
@.str_189 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"` expects `\00" }, align 8
@.str_190 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"`, got `\00" }, align 8
@.str_191 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0201 \00" }, align 8
@.str_192 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c": unknown function `\00" }, align 8
@.str_193 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0205 \00" }, align 8
@.str_194 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c": `let \00" }, align 8
@.str_195 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c": \00" }, align 8
@.str_196 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"` got `\00" }, align 8
@.str_197 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"1\00" }, align 8
@.str_198 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0207 \00" }, align 8
@.str_199 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c": cannot assign to immutable variable `\00" }, align 8
@.str_200 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"` (use `let mut \00" }, align 8
@.str_201 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"`)\00" }, align 8
@.str_202 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0204 \00" }, align 8
@.str_203 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c": return expects `\00" }, align 8
@.str_204 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Some\00" }, align 8
@.str_205 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"None\00" }, align 8
@.str_206 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"Ok\00" }, align 8
@.str_207 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"Result<Any, Any>\00" }, align 8
@.str_208 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Err\00" }, align 8
@.str_209 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option.Some\00" }, align 8
@.str_210 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option.None\00" }, align 8
@.str_211 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Result.Ok\00" }, align 8
@.str_212 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"Result.Err\00" }, align 8
@.str_213 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".bs\00" }, align 8
@.str_214 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"/\00" }, align 8
@.str_215 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"core/\00" }, align 8
@.str_216 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0301 \00" }, align 8
@.str_217 = private constant { i64, i32, i32, [52 x i8] } { i64 -1, i32 1, i32 51, [52 x i8] c": core/ module cannot declare boundary capabilities\00" }, align 8
@.str_218 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0303 \00" }, align 8
@.str_219 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c": capability `\00" }, align 8
@.str_220 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"` not allowed by brainstorm.toml\00" }, align 8
@.str_221 = private constant { i64, i32, i32, [50 x i8] } { i64 -1, i32 1, i32 49, [50 x i8] c": extern \22C\22 fn requires `boundary allow { Ffi }`\00" }, align 8
@.str_222 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0302 \00" }, align 8
@.str_223 = private constant { i64, i32, i32, [46 x i8] } { i64 -1, i32 1, i32 45, [46 x i8] c": pure module cannot import boundary module `\00" }, align 8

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
  %r4 = call ptr @bs_record_reuse(ptr %r3, i64 13)
  %r5 = load ptr, ptr %r1
  %r6 = getelementptr inbounds i8, ptr %r5, i64 112
  %r7 = load ptr, ptr %r6
  %r8 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r8)
  %r9 = ptrtoint ptr %r8 to i64
  %r10 = call ptr @bs_list_push(ptr %r7, i64 %r9)
  call void @bs_inc_rc(ptr %r10)
  %r11 = getelementptr inbounds i8, ptr %r4, i64 112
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
  %r1310 = call ptr @bs_record_reuse(ptr %r1309, i64 13)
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
  %r1346 = call ptr @bs_record_reuse(ptr %r1345, i64 13)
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
  %r264 = alloca i1
  %r273 = alloca i64
  %r282 = alloca i1
  %r286 = alloca i1
  %r295 = alloca i64
  %r307 = alloca i64
  %r316 = alloca i1
  %r320 = alloca i1
  %r321 = alloca i1
  %r334 = alloca i64
  %r343 = alloca i1
  %r351 = alloca i64
  %r360 = alloca i1
  %r364 = alloca i1
  %r365 = alloca i1
  %r378 = alloca i64
  %r387 = alloca i1
  %r395 = alloca i64
  %r404 = alloca i1
  %r412 = alloca i64
  %r421 = alloca i1
  %r429 = alloca i64
  %r438 = alloca i1
  %r446 = alloca i64
  %r455 = alloca i1
  %r459 = alloca i1
  %r468 = alloca i64
  %r477 = alloca i1
  %r485 = alloca i64
  %r494 = alloca i1
  %r502 = alloca i64
  %r511 = alloca i1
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
  %r633 = alloca i64
  %r645 = alloca i64
  %r657 = alloca i64
  %r669 = alloca i64
  %r681 = alloca i64
  %r693 = alloca i64
  %r702 = alloca i1
  %r706 = alloca i1
  %r715 = alloca i64
  %r724 = alloca i1
  %r732 = alloca i64
  %r741 = alloca i1
  %r749 = alloca i64
  %r758 = alloca i1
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
  %r871 = alloca i64
  %r883 = alloca i1
  %r887 = alloca i1
  %r888 = alloca i1
  %r901 = alloca i64
  %r910 = alloca i1
  %r918 = alloca i64
  %r927 = alloca i1
  %r935 = alloca i64
  %r947 = alloca i64
  %r960 = alloca ptr
  %r967 = alloca i64
  %r979 = alloca ptr
  %r994 = alloca i64
  %r1001 = alloca ptr
  %r1011 = alloca i64
  %r1012 = alloca ptr
  %r1021 = alloca ptr
  %r1027 = alloca i1
  %r1028 = alloca i1
  %r1029 = alloca i1
  %r1030 = alloca i1
  %r1050 = alloca i64
  %r1064 = alloca i64
  %r1075 = alloca i1
  %r1085 = alloca i64
  %r1096 = alloca i1
  %r1097 = alloca i1
  %r1098 = alloca i1
  %r1116 = alloca i64
  %r1127 = alloca i1
  %r1137 = alloca i64
  %r1148 = alloca i1
  %r1158 = alloca i64
  %r1169 = alloca i1
  %r1179 = alloca i64
  %r1190 = alloca i1
  %r1198 = alloca i64
  %r1212 = alloca i64
  %r1226 = alloca i64
  %r1240 = alloca i64
  %r1251 = alloca i1
  %r1261 = alloca i64
  %r1272 = alloca i1
  %r1282 = alloca i64
  %r1293 = alloca i1
  %r1297 = alloca i1
  %r1310 = alloca i64
  %r1321 = alloca i1
  %r1331 = alloca i64
  %r1342 = alloca i1
  %r1346 = alloca i1
  %r1347 = alloca i1
  %r1366 = alloca i64
  %r1377 = alloca i1
  %r1385 = alloca i64
  %r1396 = alloca i1
  %r1397 = alloca i1
  %r1401 = alloca i1
  %r1412 = alloca i1
  %r1423 = alloca i64
  %r1434 = alloca i1
  %r1444 = alloca i64
  %r1455 = alloca i1
  %r1465 = alloca i64
  %r1476 = alloca i1
  %r1477 = alloca i1
  %r1478 = alloca i1
  %r1479 = alloca i1
  %r1480 = alloca i1
  %r1481 = alloca i1
  %r1509 = alloca i64
  %r1520 = alloca i1
  %r1521 = alloca i1
  %r1522 = alloca i1
  %r1538 = alloca i64
  %r1549 = alloca i1
  %r1550 = alloca i1
  %r1562 = alloca i64
  %r1573 = alloca i1
  %r1574 = alloca i1
  %r1575 = alloca i1
  %r1591 = alloca i64
  %r1608 = alloca i64
  %r1635 = alloca ptr
  %r1637 = alloca i64
  %r1639 = alloca ptr
  %r1646 = alloca i64
  %r1647 = alloca ptr
  %r1656 = alloca ptr
  %r1674 = alloca i64
  %r1683 = alloca ptr
  %r1688 = alloca ptr
  %r1692 = alloca i64
  %r1696 = alloca i64
  %r1699 = alloca i64
  %r1712 = alloca ptr
  %r1733 = alloca i1
  %r1734 = alloca i1
  %r1746 = alloca i64
  %r1763 = alloca i64
  %r1775 = alloca ptr
  %r1793 = alloca i64
  %r1802 = alloca ptr
  %r1808 = alloca ptr
  %r1818 = alloca i64
  %r1823 = alloca i64
  %r1828 = alloca i64
  %r1851 = alloca i64
  %r1877 = alloca i64
  %r1887 = alloca ptr
  %r1897 = alloca ptr
  %r1905 = alloca ptr
  %r1948 = alloca ptr
  %r1968 = alloca ptr
  %r1998 = alloca i64
  %r2005 = alloca i64
  %r2006 = alloca ptr
  %r2015 = alloca ptr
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
  %r245 = call i8 @bs_str_eq(ptr %r244, ptr @.str_20)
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
  %r262 = call i8 @bs_str_eq(ptr %r261, ptr @.str_21)
  %r263 = icmp ne i8 %r262, 0
  store i1 %r263, ptr %r260
  br i1 %r263, label %sc_rhs_88, label %sc_end_89
sc_rhs_88:
  %r265 = load ptr, ptr %r17
  %r266 = call i8 @bs_str_eq(ptr %r265, ptr @.str_81)
  %r267 = icmp ne i8 %r266, 0
  store i1 %r267, ptr %r264
  br i1 %r267, label %sc_end_91, label %sc_rhs_90
sc_rhs_90:
  %r268 = load ptr, ptr %r17
  %r269 = call i8 @bs_str_eq(ptr %r268, ptr @.str_82)
  %r270 = icmp ne i8 %r269, 0
  store i1 %r270, ptr %r264
  br label %sc_end_91
sc_end_91:
  %r271 = load i1, ptr %r264
  store i1 %r271, ptr %r260
  br label %sc_end_89
sc_end_89:
  %r272 = load i1, ptr %r260
  store i64 0, ptr %r273
  br i1 %r272, label %if_t_92, label %if_e_93
if_t_92:
  %r274 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r275 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r275)
  %r276 = getelementptr inbounds i8, ptr %r274, i64 16
  store ptr %r275, ptr %r276
  call void @bs_inc_rc(ptr @.str_26)
  %r277 = getelementptr inbounds i8, ptr %r274, i64 24
  store ptr @.str_26, ptr %r277
  %r278 = load ptr, ptr %r5
  %r279 = icmp ne ptr %r278, %r274
  br i1 %r279, label %arc_d_95, label %arc_s_96
arc_d_95:
  call void @bs_dec_rc(ptr %r278)
  br label %arc_s_96
arc_s_96:
  ret ptr %r274
if_e_93:
  br label %if_x_94
if_x_94:
  %r280 = load i64, ptr %r273
  %r281 = inttoptr i64 %r280 to ptr
  %r283 = load ptr, ptr %r27
  %r284 = call i8 @bs_str_eq(ptr %r283, ptr @.str_23)
  %r285 = icmp ne i8 %r284, 0
  store i1 %r285, ptr %r282
  br i1 %r285, label %sc_rhs_97, label %sc_end_98
sc_rhs_97:
  %r287 = load ptr, ptr %r17
  %r288 = call i8 @bs_str_eq(ptr %r287, ptr @.str_83)
  %r289 = icmp ne i8 %r288, 0
  store i1 %r289, ptr %r286
  br i1 %r289, label %sc_end_100, label %sc_rhs_99
sc_rhs_99:
  %r290 = load ptr, ptr %r17
  %r291 = call i8 @bs_str_eq(ptr %r290, ptr @.str_84)
  %r292 = icmp ne i8 %r291, 0
  store i1 %r292, ptr %r286
  br label %sc_end_100
sc_end_100:
  %r293 = load i1, ptr %r286
  store i1 %r293, ptr %r282
  br label %sc_end_98
sc_end_98:
  %r294 = load i1, ptr %r282
  store i64 0, ptr %r295
  br i1 %r294, label %if_t_101, label %if_e_102
if_t_101:
  %r296 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r297 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r297)
  %r298 = getelementptr inbounds i8, ptr %r296, i64 16
  store ptr %r297, ptr %r298
  call void @bs_inc_rc(ptr @.str_70)
  %r299 = getelementptr inbounds i8, ptr %r296, i64 24
  store ptr @.str_70, ptr %r299
  %r300 = load ptr, ptr %r5
  %r301 = icmp ne ptr %r300, %r296
  br i1 %r301, label %arc_d_104, label %arc_s_105
arc_d_104:
  call void @bs_dec_rc(ptr %r300)
  br label %arc_s_105
arc_s_105:
  ret ptr %r296
if_e_102:
  br label %if_x_103
if_x_103:
  %r302 = load i64, ptr %r295
  %r303 = inttoptr i64 %r302 to ptr
  %r304 = load ptr, ptr %r27
  %r305 = call i8 @bs_str_eq(ptr %r304, ptr @.str_22)
  %r306 = icmp ne i8 %r305, 0
  store i64 0, ptr %r307
  br i1 %r306, label %if_t_106, label %if_e_107
if_t_106:
  %r308 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r309 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r309)
  %r310 = getelementptr inbounds i8, ptr %r308, i64 16
  store ptr %r309, ptr %r310
  call void @bs_inc_rc(ptr @.str_70)
  %r311 = getelementptr inbounds i8, ptr %r308, i64 24
  store ptr @.str_70, ptr %r311
  %r312 = load ptr, ptr %r5
  %r313 = icmp ne ptr %r312, %r308
  br i1 %r313, label %arc_d_109, label %arc_s_110
arc_d_109:
  call void @bs_dec_rc(ptr %r312)
  br label %arc_s_110
arc_s_110:
  ret ptr %r308
if_e_107:
  br label %if_x_108
if_x_108:
  %r314 = load i64, ptr %r307
  %r315 = inttoptr i64 %r314 to ptr
  %r317 = load ptr, ptr %r27
  %r318 = call i8 @bs_str_eq(ptr %r317, ptr @.str_32)
  %r319 = icmp ne i8 %r318, 0
  store i1 %r319, ptr %r316
  br i1 %r319, label %sc_rhs_111, label %sc_end_112
sc_rhs_111:
  %r322 = load ptr, ptr %r17
  %r323 = call i8 @bs_str_eq(ptr %r322, ptr @.str_85)
  %r324 = icmp ne i8 %r323, 0
  store i1 %r324, ptr %r321
  br i1 %r324, label %sc_end_114, label %sc_rhs_113
sc_rhs_113:
  %r325 = load ptr, ptr %r17
  %r326 = call i8 @bs_str_eq(ptr %r325, ptr @.str_86)
  %r327 = icmp ne i8 %r326, 0
  store i1 %r327, ptr %r321
  br label %sc_end_114
sc_end_114:
  %r328 = load i1, ptr %r321
  store i1 %r328, ptr %r320
  br i1 %r328, label %sc_end_116, label %sc_rhs_115
sc_rhs_115:
  %r329 = load ptr, ptr %r17
  %r330 = call i8 @bs_str_eq(ptr %r329, ptr @.str_87)
  %r331 = icmp ne i8 %r330, 0
  store i1 %r331, ptr %r320
  br label %sc_end_116
sc_end_116:
  %r332 = load i1, ptr %r320
  store i1 %r332, ptr %r316
  br label %sc_end_112
sc_end_112:
  %r333 = load i1, ptr %r316
  store i64 0, ptr %r334
  br i1 %r333, label %if_t_117, label %if_e_118
if_t_117:
  %r335 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r336 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r336)
  %r337 = getelementptr inbounds i8, ptr %r335, i64 16
  store ptr %r336, ptr %r337
  call void @bs_inc_rc(ptr @.str_29)
  %r338 = getelementptr inbounds i8, ptr %r335, i64 24
  store ptr @.str_29, ptr %r338
  %r339 = load ptr, ptr %r5
  %r340 = icmp ne ptr %r339, %r335
  br i1 %r340, label %arc_d_120, label %arc_s_121
arc_d_120:
  call void @bs_dec_rc(ptr %r339)
  br label %arc_s_121
arc_s_121:
  ret ptr %r335
if_e_118:
  br label %if_x_119
if_x_119:
  %r341 = load i64, ptr %r334
  %r342 = inttoptr i64 %r341 to ptr
  %r344 = load ptr, ptr %r27
  %r345 = call i8 @bs_str_eq(ptr %r344, ptr @.str_32)
  %r346 = icmp ne i8 %r345, 0
  store i1 %r346, ptr %r343
  br i1 %r346, label %sc_rhs_122, label %sc_end_123
sc_rhs_122:
  %r347 = load ptr, ptr %r17
  %r348 = call i8 @bs_str_eq(ptr %r347, ptr @.str_88)
  %r349 = icmp ne i8 %r348, 0
  store i1 %r349, ptr %r343
  br label %sc_end_123
sc_end_123:
  %r350 = load i1, ptr %r343
  store i64 0, ptr %r351
  br i1 %r350, label %if_t_124, label %if_e_125
if_t_124:
  %r352 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r353 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r353)
  %r354 = getelementptr inbounds i8, ptr %r352, i64 16
  store ptr %r353, ptr %r354
  call void @bs_inc_rc(ptr @.str_34)
  %r355 = getelementptr inbounds i8, ptr %r352, i64 24
  store ptr @.str_34, ptr %r355
  %r356 = load ptr, ptr %r5
  %r357 = icmp ne ptr %r356, %r352
  br i1 %r357, label %arc_d_127, label %arc_s_128
arc_d_127:
  call void @bs_dec_rc(ptr %r356)
  br label %arc_s_128
arc_s_128:
  ret ptr %r352
if_e_125:
  br label %if_x_126
if_x_126:
  %r358 = load i64, ptr %r351
  %r359 = inttoptr i64 %r358 to ptr
  %r361 = load ptr, ptr %r27
  %r362 = call i8 @bs_str_eq(ptr %r361, ptr @.str_24)
  %r363 = icmp ne i8 %r362, 0
  store i1 %r363, ptr %r360
  br i1 %r363, label %sc_rhs_129, label %sc_end_130
sc_rhs_129:
  %r366 = load ptr, ptr %r17
  %r367 = call i8 @bs_str_eq(ptr %r366, ptr @.str_89)
  %r368 = icmp ne i8 %r367, 0
  store i1 %r368, ptr %r365
  br i1 %r368, label %sc_end_132, label %sc_rhs_131
sc_rhs_131:
  %r369 = load ptr, ptr %r17
  %r370 = call i8 @bs_str_eq(ptr %r369, ptr @.str_90)
  %r371 = icmp ne i8 %r370, 0
  store i1 %r371, ptr %r365
  br label %sc_end_132
sc_end_132:
  %r372 = load i1, ptr %r365
  store i1 %r372, ptr %r364
  br i1 %r372, label %sc_end_134, label %sc_rhs_133
sc_rhs_133:
  %r373 = load ptr, ptr %r17
  %r374 = call i8 @bs_str_eq(ptr %r373, ptr @.str_91)
  %r375 = icmp ne i8 %r374, 0
  store i1 %r375, ptr %r364
  br label %sc_end_134
sc_end_134:
  %r376 = load i1, ptr %r364
  store i1 %r376, ptr %r360
  br label %sc_end_130
sc_end_130:
  %r377 = load i1, ptr %r360
  store i64 0, ptr %r378
  br i1 %r377, label %if_t_135, label %if_e_136
if_t_135:
  %r379 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r380 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r380)
  %r381 = getelementptr inbounds i8, ptr %r379, i64 16
  store ptr %r380, ptr %r381
  call void @bs_inc_rc(ptr @.str_92)
  %r382 = getelementptr inbounds i8, ptr %r379, i64 24
  store ptr @.str_92, ptr %r382
  %r383 = load ptr, ptr %r5
  %r384 = icmp ne ptr %r383, %r379
  br i1 %r384, label %arc_d_138, label %arc_s_139
arc_d_138:
  call void @bs_dec_rc(ptr %r383)
  br label %arc_s_139
arc_s_139:
  ret ptr %r379
if_e_136:
  br label %if_x_137
if_x_137:
  %r385 = load i64, ptr %r378
  %r386 = inttoptr i64 %r385 to ptr
  %r388 = load ptr, ptr %r27
  %r389 = call i8 @bs_str_eq(ptr %r388, ptr @.str_24)
  %r390 = icmp ne i8 %r389, 0
  store i1 %r390, ptr %r387
  br i1 %r390, label %sc_rhs_140, label %sc_end_141
sc_rhs_140:
  %r391 = load ptr, ptr %r17
  %r392 = call i8 @bs_str_eq(ptr %r391, ptr @.str_93)
  %r393 = icmp ne i8 %r392, 0
  store i1 %r393, ptr %r387
  br label %sc_end_141
sc_end_141:
  %r394 = load i1, ptr %r387
  store i64 0, ptr %r395
  br i1 %r394, label %if_t_142, label %if_e_143
if_t_142:
  %r396 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r397 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r397)
  %r398 = getelementptr inbounds i8, ptr %r396, i64 16
  store ptr %r397, ptr %r398
  call void @bs_inc_rc(ptr @.str_70)
  %r399 = getelementptr inbounds i8, ptr %r396, i64 24
  store ptr @.str_70, ptr %r399
  %r400 = load ptr, ptr %r5
  %r401 = icmp ne ptr %r400, %r396
  br i1 %r401, label %arc_d_145, label %arc_s_146
arc_d_145:
  call void @bs_dec_rc(ptr %r400)
  br label %arc_s_146
arc_s_146:
  ret ptr %r396
if_e_143:
  br label %if_x_144
if_x_144:
  %r402 = load i64, ptr %r395
  %r403 = inttoptr i64 %r402 to ptr
  %r405 = load ptr, ptr %r27
  %r406 = call i8 @bs_str_eq(ptr %r405, ptr @.str_24)
  %r407 = icmp ne i8 %r406, 0
  store i1 %r407, ptr %r404
  br i1 %r407, label %sc_rhs_147, label %sc_end_148
sc_rhs_147:
  %r408 = load ptr, ptr %r17
  %r409 = call i8 @bs_str_eq(ptr %r408, ptr @.str_94)
  %r410 = icmp ne i8 %r409, 0
  store i1 %r410, ptr %r404
  br label %sc_end_148
sc_end_148:
  %r411 = load i1, ptr %r404
  store i64 0, ptr %r412
  br i1 %r411, label %if_t_149, label %if_e_150
if_t_149:
  %r413 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r414 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r414)
  %r415 = getelementptr inbounds i8, ptr %r413, i64 16
  store ptr %r414, ptr %r415
  call void @bs_inc_rc(ptr @.str_95)
  %r416 = getelementptr inbounds i8, ptr %r413, i64 24
  store ptr @.str_95, ptr %r416
  %r417 = load ptr, ptr %r5
  %r418 = icmp ne ptr %r417, %r413
  br i1 %r418, label %arc_d_152, label %arc_s_153
arc_d_152:
  call void @bs_dec_rc(ptr %r417)
  br label %arc_s_153
arc_s_153:
  ret ptr %r413
if_e_150:
  br label %if_x_151
if_x_151:
  %r419 = load i64, ptr %r412
  %r420 = inttoptr i64 %r419 to ptr
  %r422 = load ptr, ptr %r27
  %r423 = call i8 @bs_str_eq(ptr %r422, ptr @.str_24)
  %r424 = icmp ne i8 %r423, 0
  store i1 %r424, ptr %r421
  br i1 %r424, label %sc_rhs_154, label %sc_end_155
sc_rhs_154:
  %r425 = load ptr, ptr %r17
  %r426 = call i8 @bs_str_eq(ptr %r425, ptr @.str_96)
  %r427 = icmp ne i8 %r426, 0
  store i1 %r427, ptr %r421
  br label %sc_end_155
sc_end_155:
  %r428 = load i1, ptr %r421
  store i64 0, ptr %r429
  br i1 %r428, label %if_t_156, label %if_e_157
if_t_156:
  %r430 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r431 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r431)
  %r432 = getelementptr inbounds i8, ptr %r430, i64 16
  store ptr %r431, ptr %r432
  call void @bs_inc_rc(ptr @.str_6)
  %r433 = getelementptr inbounds i8, ptr %r430, i64 24
  store ptr @.str_6, ptr %r433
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
  %r440 = call i8 @bs_str_eq(ptr %r439, ptr @.str_18)
  %r441 = icmp ne i8 %r440, 0
  store i1 %r441, ptr %r438
  br i1 %r441, label %sc_rhs_161, label %sc_end_162
sc_rhs_161:
  %r442 = load ptr, ptr %r17
  %r443 = call i8 @bs_str_eq(ptr %r442, ptr @.str_97)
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
  call void @bs_inc_rc(ptr @.str_95)
  %r450 = getelementptr inbounds i8, ptr %r447, i64 24
  store ptr @.str_95, ptr %r450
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
  %r457 = call i8 @bs_str_eq(ptr %r456, ptr @.str_98)
  %r458 = icmp ne i8 %r457, 0
  store i1 %r458, ptr %r455
  br i1 %r458, label %sc_rhs_168, label %sc_end_169
sc_rhs_168:
  %r460 = load ptr, ptr %r17
  %r461 = call i8 @bs_str_eq(ptr %r460, ptr @.str_99)
  %r462 = icmp ne i8 %r461, 0
  store i1 %r462, ptr %r459
  br i1 %r462, label %sc_end_171, label %sc_rhs_170
sc_rhs_170:
  %r463 = load ptr, ptr %r17
  %r464 = call i8 @bs_str_eq(ptr %r463, ptr @.str_100)
  %r465 = icmp ne i8 %r464, 0
  store i1 %r465, ptr %r459
  br label %sc_end_171
sc_end_171:
  %r466 = load i1, ptr %r459
  store i1 %r466, ptr %r455
  br label %sc_end_169
sc_end_169:
  %r467 = load i1, ptr %r455
  store i64 0, ptr %r468
  br i1 %r467, label %if_t_172, label %if_e_173
if_t_172:
  %r469 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r470 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r470)
  %r471 = getelementptr inbounds i8, ptr %r469, i64 16
  store ptr %r470, ptr %r471
  call void @bs_inc_rc(ptr @.str_27)
  %r472 = getelementptr inbounds i8, ptr %r469, i64 24
  store ptr @.str_27, ptr %r472
  %r473 = load ptr, ptr %r5
  %r474 = icmp ne ptr %r473, %r469
  br i1 %r474, label %arc_d_175, label %arc_s_176
arc_d_175:
  call void @bs_dec_rc(ptr %r473)
  br label %arc_s_176
arc_s_176:
  ret ptr %r469
if_e_173:
  br label %if_x_174
if_x_174:
  %r475 = load i64, ptr %r468
  %r476 = inttoptr i64 %r475 to ptr
  %r478 = load ptr, ptr %r27
  %r479 = call i8 @bs_str_eq(ptr %r478, ptr @.str_30)
  %r480 = icmp ne i8 %r479, 0
  store i1 %r480, ptr %r477
  br i1 %r480, label %sc_rhs_177, label %sc_end_178
sc_rhs_177:
  %r481 = load ptr, ptr %r17
  %r482 = call i8 @bs_str_eq(ptr %r481, ptr @.str_101)
  %r483 = icmp ne i8 %r482, 0
  store i1 %r483, ptr %r477
  br label %sc_end_178
sc_end_178:
  %r484 = load i1, ptr %r477
  store i64 0, ptr %r485
  br i1 %r484, label %if_t_179, label %if_e_180
if_t_179:
  %r486 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r487 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r487)
  %r488 = getelementptr inbounds i8, ptr %r486, i64 16
  store ptr %r487, ptr %r488
  call void @bs_inc_rc(ptr @.str_29)
  %r489 = getelementptr inbounds i8, ptr %r486, i64 24
  store ptr @.str_29, ptr %r489
  %r490 = load ptr, ptr %r5
  %r491 = icmp ne ptr %r490, %r486
  br i1 %r491, label %arc_d_182, label %arc_s_183
arc_d_182:
  call void @bs_dec_rc(ptr %r490)
  br label %arc_s_183
arc_s_183:
  ret ptr %r486
if_e_180:
  br label %if_x_181
if_x_181:
  %r492 = load i64, ptr %r485
  %r493 = inttoptr i64 %r492 to ptr
  %r495 = load ptr, ptr %r27
  %r496 = call i8 @bs_str_eq(ptr %r495, ptr @.str_30)
  %r497 = icmp ne i8 %r496, 0
  store i1 %r497, ptr %r494
  br i1 %r497, label %sc_rhs_184, label %sc_end_185
sc_rhs_184:
  %r498 = load ptr, ptr %r17
  %r499 = call i8 @bs_str_eq(ptr %r498, ptr @.str_102)
  %r500 = icmp ne i8 %r499, 0
  store i1 %r500, ptr %r494
  br label %sc_end_185
sc_end_185:
  %r501 = load i1, ptr %r494
  store i64 0, ptr %r502
  br i1 %r501, label %if_t_186, label %if_e_187
if_t_186:
  %r503 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r504 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r504)
  %r505 = getelementptr inbounds i8, ptr %r503, i64 16
  store ptr %r504, ptr %r505
  call void @bs_inc_rc(ptr @.str_28)
  %r506 = getelementptr inbounds i8, ptr %r503, i64 24
  store ptr @.str_28, ptr %r506
  %r507 = load ptr, ptr %r5
  %r508 = icmp ne ptr %r507, %r503
  br i1 %r508, label %arc_d_189, label %arc_s_190
arc_d_189:
  call void @bs_dec_rc(ptr %r507)
  br label %arc_s_190
arc_s_190:
  ret ptr %r503
if_e_187:
  br label %if_x_188
if_x_188:
  %r509 = load i64, ptr %r502
  %r510 = inttoptr i64 %r509 to ptr
  %r512 = load ptr, ptr %r27
  %r513 = call i8 @bs_str_eq(ptr %r512, ptr @.str_30)
  %r514 = icmp ne i8 %r513, 0
  store i1 %r514, ptr %r511
  br i1 %r514, label %sc_rhs_191, label %sc_end_192
sc_rhs_191:
  %r515 = load ptr, ptr %r17
  %r516 = call i8 @bs_str_eq(ptr %r515, ptr @.str_103)
  %r517 = icmp ne i8 %r516, 0
  store i1 %r517, ptr %r511
  br label %sc_end_192
sc_end_192:
  %r518 = load i1, ptr %r511
  store i64 0, ptr %r519
  br i1 %r518, label %if_t_193, label %if_e_194
if_t_193:
  %r520 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r521 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r521)
  %r522 = getelementptr inbounds i8, ptr %r520, i64 16
  store ptr %r521, ptr %r522
  call void @bs_inc_rc(ptr @.str_76)
  %r523 = getelementptr inbounds i8, ptr %r520, i64 24
  store ptr @.str_76, ptr %r523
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
  call void @bs_inc_rc(ptr @.str_105)
  %r540 = getelementptr inbounds i8, ptr %r537, i64 24
  store ptr @.str_105, ptr %r540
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
  %r550 = call i8 @bs_str_eq(ptr %r549, ptr @.str_106)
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
  call void @bs_inc_rc(ptr @.str_107)
  %r557 = getelementptr inbounds i8, ptr %r554, i64 24
  store ptr @.str_107, ptr %r557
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
  %r567 = call i8 @bs_str_eq(ptr %r566, ptr @.str_108)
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
  call void @bs_inc_rc(ptr @.str_109)
  %r574 = getelementptr inbounds i8, ptr %r571, i64 24
  store ptr @.str_109, ptr %r574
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
  %r581 = call i8 @bs_str_eq(ptr %r580, ptr @.str_33)
  %r582 = icmp ne i8 %r581, 0
  store i1 %r582, ptr %r579
  br i1 %r582, label %sc_rhs_219, label %sc_end_220
sc_rhs_219:
  %r583 = load ptr, ptr %r17
  %r584 = call i8 @bs_str_eq(ptr %r583, ptr @.str_110)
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
  call void @bs_inc_rc(ptr @.str_111)
  %r591 = getelementptr inbounds i8, ptr %r588, i64 24
  store ptr @.str_111, ptr %r591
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
  %r598 = call i8 @bs_str_eq(ptr %r597, ptr @.str_112)
  %r599 = icmp ne i8 %r598, 0
  store i1 %r599, ptr %r596
  br i1 %r599, label %sc_rhs_226, label %sc_end_227
sc_rhs_226:
  %r600 = load ptr, ptr %r17
  %r601 = call i8 @bs_str_eq(ptr %r600, ptr @.str_110)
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
  call void @bs_inc_rc(ptr @.str_112)
  %r608 = getelementptr inbounds i8, ptr %r605, i64 24
  store ptr @.str_112, ptr %r608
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
  %r615 = call i8 @bs_str_eq(ptr %r614, ptr @.str_113)
  %r616 = icmp ne i8 %r615, 0
  store i1 %r616, ptr %r613
  br i1 %r616, label %sc_rhs_233, label %sc_end_234
sc_rhs_233:
  %r617 = load ptr, ptr %r17
  %r618 = call i8 @bs_str_eq(ptr %r617, ptr @.str_114)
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
  call void @bs_inc_rc(ptr @.str_115)
  %r625 = getelementptr inbounds i8, ptr %r622, i64 24
  store ptr @.str_115, ptr %r625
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
  %r630 = load ptr, ptr %r27
  %r631 = call i8 @bs_str_eq(ptr %r630, ptr @.str_34)
  %r632 = icmp ne i8 %r631, 0
  store i64 0, ptr %r633
  br i1 %r632, label %if_t_240, label %if_e_241
if_t_240:
  %r634 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r635 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r635)
  %r636 = getelementptr inbounds i8, ptr %r634, i64 16
  store ptr %r635, ptr %r636
  call void @bs_inc_rc(ptr @.str_34)
  %r637 = getelementptr inbounds i8, ptr %r634, i64 24
  store ptr @.str_34, ptr %r637
  %r638 = load ptr, ptr %r5
  %r639 = icmp ne ptr %r638, %r634
  br i1 %r639, label %arc_d_243, label %arc_s_244
arc_d_243:
  call void @bs_dec_rc(ptr %r638)
  br label %arc_s_244
arc_s_244:
  ret ptr %r634
if_e_241:
  br label %if_x_242
if_x_242:
  %r640 = load i64, ptr %r633
  %r641 = inttoptr i64 %r640 to ptr
  %r642 = load ptr, ptr %r27
  %r643 = call i8 @bs_str_eq(ptr %r642, ptr @.str_35)
  %r644 = icmp ne i8 %r643, 0
  store i64 0, ptr %r645
  br i1 %r644, label %if_t_245, label %if_e_246
if_t_245:
  %r646 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r647 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r647)
  %r648 = getelementptr inbounds i8, ptr %r646, i64 16
  store ptr %r647, ptr %r648
  call void @bs_inc_rc(ptr @.str_35)
  %r649 = getelementptr inbounds i8, ptr %r646, i64 24
  store ptr @.str_35, ptr %r649
  %r650 = load ptr, ptr %r5
  %r651 = icmp ne ptr %r650, %r646
  br i1 %r651, label %arc_d_248, label %arc_s_249
arc_d_248:
  call void @bs_dec_rc(ptr %r650)
  br label %arc_s_249
arc_s_249:
  ret ptr %r646
if_e_246:
  br label %if_x_247
if_x_247:
  %r652 = load i64, ptr %r645
  %r653 = inttoptr i64 %r652 to ptr
  %r654 = load ptr, ptr %r27
  %r655 = call i8 @bs_str_eq(ptr %r654, ptr @.str_36)
  %r656 = icmp ne i8 %r655, 0
  store i64 0, ptr %r657
  br i1 %r656, label %if_t_250, label %if_e_251
if_t_250:
  %r658 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r659 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r659)
  %r660 = getelementptr inbounds i8, ptr %r658, i64 16
  store ptr %r659, ptr %r660
  call void @bs_inc_rc(ptr @.str_36)
  %r661 = getelementptr inbounds i8, ptr %r658, i64 24
  store ptr @.str_36, ptr %r661
  %r662 = load ptr, ptr %r5
  %r663 = icmp ne ptr %r662, %r658
  br i1 %r663, label %arc_d_253, label %arc_s_254
arc_d_253:
  call void @bs_dec_rc(ptr %r662)
  br label %arc_s_254
arc_s_254:
  ret ptr %r658
if_e_251:
  br label %if_x_252
if_x_252:
  %r664 = load i64, ptr %r657
  %r665 = inttoptr i64 %r664 to ptr
  %r666 = load ptr, ptr %r27
  %r667 = call i8 @bs_str_eq(ptr %r666, ptr @.str_116)
  %r668 = icmp ne i8 %r667, 0
  store i64 0, ptr %r669
  br i1 %r668, label %if_t_255, label %if_e_256
if_t_255:
  %r670 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r671 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r671)
  %r672 = getelementptr inbounds i8, ptr %r670, i64 16
  store ptr %r671, ptr %r672
  call void @bs_inc_rc(ptr @.str_116)
  %r673 = getelementptr inbounds i8, ptr %r670, i64 24
  store ptr @.str_116, ptr %r673
  %r674 = load ptr, ptr %r5
  %r675 = icmp ne ptr %r674, %r670
  br i1 %r675, label %arc_d_258, label %arc_s_259
arc_d_258:
  call void @bs_dec_rc(ptr %r674)
  br label %arc_s_259
arc_s_259:
  ret ptr %r670
if_e_256:
  br label %if_x_257
if_x_257:
  %r676 = load i64, ptr %r669
  %r677 = inttoptr i64 %r676 to ptr
  %r678 = load ptr, ptr %r27
  %r679 = call i8 @bs_str_eq(ptr %r678, ptr @.str_117)
  %r680 = icmp ne i8 %r679, 0
  store i64 0, ptr %r681
  br i1 %r680, label %if_t_260, label %if_e_261
if_t_260:
  %r682 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r683 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r683)
  %r684 = getelementptr inbounds i8, ptr %r682, i64 16
  store ptr %r683, ptr %r684
  call void @bs_inc_rc(ptr @.str_117)
  %r685 = getelementptr inbounds i8, ptr %r682, i64 24
  store ptr @.str_117, ptr %r685
  %r686 = load ptr, ptr %r5
  %r687 = icmp ne ptr %r686, %r682
  br i1 %r687, label %arc_d_263, label %arc_s_264
arc_d_263:
  call void @bs_dec_rc(ptr %r686)
  br label %arc_s_264
arc_s_264:
  ret ptr %r682
if_e_261:
  br label %if_x_262
if_x_262:
  %r688 = load i64, ptr %r681
  %r689 = inttoptr i64 %r688 to ptr
  %r690 = load ptr, ptr %r27
  %r691 = call i8 @bs_str_eq(ptr %r690, ptr @.str_118)
  %r692 = icmp ne i8 %r691, 0
  store i64 0, ptr %r693
  br i1 %r692, label %if_t_265, label %if_e_266
if_t_265:
  %r694 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r695 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r695)
  %r696 = getelementptr inbounds i8, ptr %r694, i64 16
  store ptr %r695, ptr %r696
  call void @bs_inc_rc(ptr @.str_118)
  %r697 = getelementptr inbounds i8, ptr %r694, i64 24
  store ptr @.str_118, ptr %r697
  %r698 = load ptr, ptr %r5
  %r699 = icmp ne ptr %r698, %r694
  br i1 %r699, label %arc_d_268, label %arc_s_269
arc_d_268:
  call void @bs_dec_rc(ptr %r698)
  br label %arc_s_269
arc_s_269:
  ret ptr %r694
if_e_266:
  br label %if_x_267
if_x_267:
  %r700 = load i64, ptr %r693
  %r701 = inttoptr i64 %r700 to ptr
  %r703 = load ptr, ptr %r27
  %r704 = call i8 @bs_str_eq(ptr %r703, ptr @.str_119)
  %r705 = icmp ne i8 %r704, 0
  store i1 %r705, ptr %r702
  br i1 %r705, label %sc_rhs_270, label %sc_end_271
sc_rhs_270:
  %r707 = load ptr, ptr %r17
  %r708 = call i8 @bs_str_eq(ptr %r707, ptr @.str_120)
  %r709 = icmp ne i8 %r708, 0
  store i1 %r709, ptr %r706
  br i1 %r709, label %sc_end_273, label %sc_rhs_272
sc_rhs_272:
  %r710 = load ptr, ptr %r17
  %r711 = call i8 @bs_str_eq(ptr %r710, ptr @.str_121)
  %r712 = icmp ne i8 %r711, 0
  store i1 %r712, ptr %r706
  br label %sc_end_273
sc_end_273:
  %r713 = load i1, ptr %r706
  store i1 %r713, ptr %r702
  br label %sc_end_271
sc_end_271:
  %r714 = load i1, ptr %r702
  store i64 0, ptr %r715
  br i1 %r714, label %if_t_274, label %if_e_275
if_t_274:
  %r716 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r717 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r717)
  %r718 = getelementptr inbounds i8, ptr %r716, i64 16
  store ptr %r717, ptr %r718
  call void @bs_inc_rc(ptr @.str_6)
  %r719 = getelementptr inbounds i8, ptr %r716, i64 24
  store ptr @.str_6, ptr %r719
  %r720 = load ptr, ptr %r5
  %r721 = icmp ne ptr %r720, %r716
  br i1 %r721, label %arc_d_277, label %arc_s_278
arc_d_277:
  call void @bs_dec_rc(ptr %r720)
  br label %arc_s_278
arc_s_278:
  ret ptr %r716
if_e_275:
  br label %if_x_276
if_x_276:
  %r722 = load i64, ptr %r715
  %r723 = inttoptr i64 %r722 to ptr
  %r725 = load ptr, ptr %r27
  %r726 = call i8 @bs_str_eq(ptr %r725, ptr @.str_119)
  %r727 = icmp ne i8 %r726, 0
  store i1 %r727, ptr %r724
  br i1 %r727, label %sc_rhs_279, label %sc_end_280
sc_rhs_279:
  %r728 = load ptr, ptr %r17
  %r729 = call i8 @bs_str_eq(ptr %r728, ptr @.str_122)
  %r730 = icmp ne i8 %r729, 0
  store i1 %r730, ptr %r724
  br label %sc_end_280
sc_end_280:
  %r731 = load i1, ptr %r724
  store i64 0, ptr %r732
  br i1 %r731, label %if_t_281, label %if_e_282
if_t_281:
  %r733 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r734 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r734)
  %r735 = getelementptr inbounds i8, ptr %r733, i64 16
  store ptr %r734, ptr %r735
  call void @bs_inc_rc(ptr @.str_26)
  %r736 = getelementptr inbounds i8, ptr %r733, i64 24
  store ptr @.str_26, ptr %r736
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
  %r742 = load ptr, ptr %r27
  %r743 = call i8 @bs_str_eq(ptr %r742, ptr @.str_119)
  %r744 = icmp ne i8 %r743, 0
  store i1 %r744, ptr %r741
  br i1 %r744, label %sc_rhs_286, label %sc_end_287
sc_rhs_286:
  %r745 = load ptr, ptr %r17
  %r746 = call i8 @bs_str_eq(ptr %r745, ptr @.str_123)
  %r747 = icmp ne i8 %r746, 0
  store i1 %r747, ptr %r741
  br label %sc_end_287
sc_end_287:
  %r748 = load i1, ptr %r741
  store i64 0, ptr %r749
  br i1 %r748, label %if_t_288, label %if_e_289
if_t_288:
  %r750 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r751 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r751)
  %r752 = getelementptr inbounds i8, ptr %r750, i64 16
  store ptr %r751, ptr %r752
  call void @bs_inc_rc(ptr @.str_29)
  %r753 = getelementptr inbounds i8, ptr %r750, i64 24
  store ptr @.str_29, ptr %r753
  %r754 = load ptr, ptr %r5
  %r755 = icmp ne ptr %r754, %r750
  br i1 %r755, label %arc_d_291, label %arc_s_292
arc_d_291:
  call void @bs_dec_rc(ptr %r754)
  br label %arc_s_292
arc_s_292:
  ret ptr %r750
if_e_289:
  br label %if_x_290
if_x_290:
  %r756 = load i64, ptr %r749
  %r757 = inttoptr i64 %r756 to ptr
  %r759 = load ptr, ptr %r27
  %r760 = call i8 @bs_str_eq(ptr %r759, ptr @.str_119)
  %r761 = icmp ne i8 %r760, 0
  store i1 %r761, ptr %r758
  br i1 %r761, label %sc_rhs_293, label %sc_end_294
sc_rhs_293:
  %r762 = load ptr, ptr %r17
  %r763 = call i8 @bs_str_eq(ptr %r762, ptr @.str_124)
  %r764 = icmp ne i8 %r763, 0
  store i1 %r764, ptr %r758
  br label %sc_end_294
sc_end_294:
  %r765 = load i1, ptr %r758
  store i64 0, ptr %r766
  br i1 %r765, label %if_t_295, label %if_e_296
if_t_295:
  %r767 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r768 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r768)
  %r769 = getelementptr inbounds i8, ptr %r767, i64 16
  store ptr %r768, ptr %r769
  call void @bs_inc_rc(ptr @.str_34)
  %r770 = getelementptr inbounds i8, ptr %r767, i64 24
  store ptr @.str_34, ptr %r770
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
  %r777 = call i8 @bs_str_eq(ptr %r776, ptr @.str_113)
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
  %r794 = call i8 @bs_str_eq(ptr %r793, ptr @.str_126)
  %r795 = icmp ne i8 %r794, 0
  store i1 %r795, ptr %r792
  br i1 %r795, label %sc_rhs_307, label %sc_end_308
sc_rhs_307:
  %r796 = load ptr, ptr %r17
  %r797 = call i8 @bs_str_eq(ptr %r796, ptr @.str_110)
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
  call void @bs_inc_rc(ptr @.str_127)
  %r804 = getelementptr inbounds i8, ptr %r801, i64 24
  store ptr @.str_127, ptr %r804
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
  %r811 = call i8 @bs_str_eq(ptr %r810, ptr @.str_128)
  %r812 = icmp ne i8 %r811, 0
  store i1 %r812, ptr %r809
  br i1 %r812, label %sc_rhs_314, label %sc_end_315
sc_rhs_314:
  %r813 = load ptr, ptr %r17
  %r814 = call i8 @bs_str_eq(ptr %r813, ptr @.str_129)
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
  call void @bs_inc_rc(ptr @.str_130)
  %r821 = getelementptr inbounds i8, ptr %r818, i64 24
  store ptr @.str_130, ptr %r821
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
  %r828 = call i8 @bs_str_eq(ptr %r827, ptr @.str_128)
  %r829 = icmp ne i8 %r828, 0
  store i1 %r829, ptr %r826
  br i1 %r829, label %sc_rhs_321, label %sc_end_322
sc_rhs_321:
  %r830 = load ptr, ptr %r17
  %r831 = call i8 @bs_str_eq(ptr %r830, ptr @.str_131)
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
  call void @bs_inc_rc(ptr @.str_9)
  %r838 = getelementptr inbounds i8, ptr %r835, i64 24
  store ptr @.str_9, ptr %r838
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
  %r845 = call i8 @bs_str_eq(ptr %r844, ptr @.str_128)
  %r846 = icmp ne i8 %r845, 0
  store i1 %r846, ptr %r843
  br i1 %r846, label %sc_rhs_328, label %sc_end_329
sc_rhs_328:
  %r847 = load ptr, ptr %r17
  %r848 = call i8 @bs_str_eq(ptr %r847, ptr @.str_132)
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
  call void @bs_inc_rc(ptr @.str_6)
  %r855 = getelementptr inbounds i8, ptr %r852, i64 24
  store ptr @.str_6, ptr %r855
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
  %r861 = load ptr, ptr %r17
  %r862 = call i8 @bs_str_eq(ptr %r861, ptr @.str_133)
  %r863 = icmp ne i8 %r862, 0
  store i1 %r863, ptr %r860
  br i1 %r863, label %sc_rhs_335, label %sc_end_336
sc_rhs_335:
  %r864 = load ptr, ptr %r5
  %r865 = getelementptr inbounds i8, ptr %r864, i64 88
  %r866 = load ptr, ptr %r865
  %r867 = load ptr, ptr %r27
  %r868 = call i8 @bs_map_has(ptr %r866, ptr %r867)
  %r869 = icmp ne i8 %r868, 0
  store i1 %r869, ptr %r860
  br label %sc_end_336
sc_end_336:
  %r870 = load i1, ptr %r860
  store i64 0, ptr %r871
  br i1 %r870, label %if_t_337, label %if_e_338
if_t_337:
  %r872 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r873 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r873)
  %r874 = getelementptr inbounds i8, ptr %r872, i64 16
  store ptr %r873, ptr %r874
  %r875 = load ptr, ptr %r27
  %r876 = call ptr @bs_str_concat(ptr @.str_11, ptr %r875)
  %r877 = call ptr @bs_str_concat(ptr %r876, ptr @.str_16)
  call void @bs_inc_rc(ptr %r877)
  %r878 = getelementptr inbounds i8, ptr %r872, i64 24
  store ptr %r877, ptr %r878
  %r879 = load ptr, ptr %r5
  %r880 = icmp ne ptr %r879, %r872
  br i1 %r880, label %arc_d_340, label %arc_s_341
arc_d_340:
  call void @bs_dec_rc(ptr %r879)
  br label %arc_s_341
arc_s_341:
  ret ptr %r872
if_e_338:
  br label %if_x_339
if_x_339:
  %r881 = load i64, ptr %r871
  %r882 = inttoptr i64 %r881 to ptr
  %r884 = load ptr, ptr %r27
  %r885 = call i8 @bs_str_eq(ptr %r884, ptr @.str_98)
  %r886 = icmp ne i8 %r885, 0
  store i1 %r886, ptr %r883
  br i1 %r886, label %sc_rhs_342, label %sc_end_343
sc_rhs_342:
  %r889 = load ptr, ptr %r17
  %r890 = call i8 @bs_str_eq(ptr %r889, ptr @.str_134)
  %r891 = icmp ne i8 %r890, 0
  store i1 %r891, ptr %r888
  br i1 %r891, label %sc_end_345, label %sc_rhs_344
sc_rhs_344:
  %r892 = load ptr, ptr %r17
  %r893 = call i8 @bs_str_eq(ptr %r892, ptr @.str_135)
  %r894 = icmp ne i8 %r893, 0
  store i1 %r894, ptr %r888
  br label %sc_end_345
sc_end_345:
  %r895 = load i1, ptr %r888
  store i1 %r895, ptr %r887
  br i1 %r895, label %sc_end_347, label %sc_rhs_346
sc_rhs_346:
  %r896 = load ptr, ptr %r17
  %r897 = call i8 @bs_str_eq(ptr %r896, ptr @.str_136)
  %r898 = icmp ne i8 %r897, 0
  store i1 %r898, ptr %r887
  br label %sc_end_347
sc_end_347:
  %r899 = load i1, ptr %r887
  store i1 %r899, ptr %r883
  br label %sc_end_343
sc_end_343:
  %r900 = load i1, ptr %r883
  store i64 0, ptr %r901
  br i1 %r900, label %if_t_348, label %if_e_349
if_t_348:
  %r902 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r903 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r903)
  %r904 = getelementptr inbounds i8, ptr %r902, i64 16
  store ptr %r903, ptr %r904
  call void @bs_inc_rc(ptr @.str_26)
  %r905 = getelementptr inbounds i8, ptr %r902, i64 24
  store ptr @.str_26, ptr %r905
  %r906 = load ptr, ptr %r5
  %r907 = icmp ne ptr %r906, %r902
  br i1 %r907, label %arc_d_351, label %arc_s_352
arc_d_351:
  call void @bs_dec_rc(ptr %r906)
  br label %arc_s_352
arc_s_352:
  ret ptr %r902
if_e_349:
  br label %if_x_350
if_x_350:
  %r908 = load i64, ptr %r901
  %r909 = inttoptr i64 %r908 to ptr
  %r911 = load ptr, ptr %r27
  %r912 = call i8 @bs_str_eq(ptr %r911, ptr @.str_98)
  %r913 = icmp ne i8 %r912, 0
  store i1 %r913, ptr %r910
  br i1 %r913, label %sc_rhs_353, label %sc_end_354
sc_rhs_353:
  %r914 = load ptr, ptr %r17
  %r915 = call i8 @bs_str_eq(ptr %r914, ptr @.str_137)
  %r916 = icmp ne i8 %r915, 0
  store i1 %r916, ptr %r910
  br label %sc_end_354
sc_end_354:
  %r917 = load i1, ptr %r910
  store i64 0, ptr %r918
  br i1 %r917, label %if_t_355, label %if_e_356
if_t_355:
  %r919 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r920 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r920)
  %r921 = getelementptr inbounds i8, ptr %r919, i64 16
  store ptr %r920, ptr %r921
  call void @bs_inc_rc(ptr @.str_6)
  %r922 = getelementptr inbounds i8, ptr %r919, i64 24
  store ptr @.str_6, ptr %r922
  %r923 = load ptr, ptr %r5
  %r924 = icmp ne ptr %r923, %r919
  br i1 %r924, label %arc_d_358, label %arc_s_359
arc_d_358:
  call void @bs_dec_rc(ptr %r923)
  br label %arc_s_359
arc_s_359:
  ret ptr %r919
if_e_356:
  br label %if_x_357
if_x_357:
  %r925 = load i64, ptr %r918
  %r926 = inttoptr i64 %r925 to ptr
  %r928 = load ptr, ptr %r27
  %r929 = call i8 @bs_str_eq(ptr %r928, ptr @.str_18)
  %r930 = icmp ne i8 %r929, 0
  store i1 %r930, ptr %r927
  br i1 %r930, label %sc_rhs_360, label %sc_end_361
sc_rhs_360:
  %r931 = load ptr, ptr %r17
  %r932 = call i8 @bs_str_eq(ptr %r931, ptr @.str_138)
  %r933 = icmp ne i8 %r932, 0
  store i1 %r933, ptr %r927
  br label %sc_end_361
sc_end_361:
  %r934 = load i1, ptr %r927
  store i64 0, ptr %r935
  br i1 %r934, label %if_t_362, label %if_e_363
if_t_362:
  %r936 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r937 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r937)
  %r938 = getelementptr inbounds i8, ptr %r936, i64 16
  store ptr %r937, ptr %r938
  call void @bs_inc_rc(ptr @.str_139)
  %r939 = getelementptr inbounds i8, ptr %r936, i64 24
  store ptr @.str_139, ptr %r939
  %r940 = load ptr, ptr %r5
  %r941 = icmp ne ptr %r940, %r936
  br i1 %r941, label %arc_d_365, label %arc_s_366
arc_d_365:
  call void @bs_dec_rc(ptr %r940)
  br label %arc_s_366
arc_s_366:
  ret ptr %r936
if_e_363:
  br label %if_x_364
if_x_364:
  %r942 = load i64, ptr %r935
  %r943 = inttoptr i64 %r942 to ptr
  %r944 = load ptr, ptr %r27
  %r945 = call i8 @bs_str_eq(ptr %r944, ptr @.str_31)
  %r946 = icmp ne i8 %r945, 0
  store i64 0, ptr %r947
  br i1 %r946, label %if_t_367, label %if_e_368
if_t_367:
  %r948 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r949 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r949)
  %r950 = getelementptr inbounds i8, ptr %r948, i64 16
  store ptr %r949, ptr %r950
  call void @bs_inc_rc(ptr @.str_27)
  %r951 = getelementptr inbounds i8, ptr %r948, i64 24
  store ptr @.str_27, ptr %r951
  %r952 = load ptr, ptr %r5
  %r953 = icmp ne ptr %r952, %r948
  br i1 %r953, label %arc_d_370, label %arc_s_371
arc_d_370:
  call void @bs_dec_rc(ptr %r952)
  br label %arc_s_371
arc_s_371:
  ret ptr %r948
if_e_368:
  br label %if_x_369
if_x_369:
  %r954 = load i64, ptr %r947
  %r955 = inttoptr i64 %r954 to ptr
  %r956 = load ptr, ptr %r27
  %r957 = call ptr @bs_str_concat(ptr %r956, ptr @.str_47)
  %r958 = load ptr, ptr %r17
  %r959 = call ptr @bs_str_concat(ptr %r957, ptr %r958)
  store ptr %r959, ptr %r960
  %r961 = load ptr, ptr %r5
  %r962 = getelementptr inbounds i8, ptr %r961, i64 96
  %r963 = load ptr, ptr %r962
  %r964 = load ptr, ptr %r960
  %r965 = call i8 @bs_map_has(ptr %r963, ptr %r964)
  %r966 = icmp ne i8 %r965, 0
  store i64 0, ptr %r967
  br i1 %r966, label %if_t_372, label %if_e_373
if_t_372:
  %r968 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r969 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r969)
  %r970 = getelementptr inbounds i8, ptr %r968, i64 16
  store ptr %r969, ptr %r970
  %r971 = load ptr, ptr %r5
  %r972 = getelementptr inbounds i8, ptr %r971, i64 96
  %r973 = load ptr, ptr %r972
  %r974 = load ptr, ptr %r960
  %r975 = call ptr @bs_map_get(ptr %r973, ptr %r974)
  %r976 = getelementptr inbounds i8, ptr %r975, i64 16
  %r977 = load i64, ptr %r976
  %r978 = icmp eq i64 %r977, 0
  br i1 %r978, label %coal_fb_375, label %coal_ok_376
coal_fb_375:
  %r980 = load ptr, ptr %r27
  store ptr %r980, ptr %r979
  br label %coal_end_377
coal_ok_376:
  %r981 = getelementptr inbounds i8, ptr %r975, i64 24
  %r982 = load i64, ptr %r981
  %r983 = inttoptr i64 %r982 to ptr
  store ptr %r983, ptr %r979
  br label %coal_end_377
coal_end_377:
  %r984 = load ptr, ptr %r979
  call void @bs_inc_rc(ptr %r984)
  %r985 = getelementptr inbounds i8, ptr %r968, i64 24
  store ptr %r984, ptr %r985
  %r986 = load ptr, ptr %r5
  %r987 = icmp ne ptr %r986, %r968
  br i1 %r987, label %arc_d_378, label %arc_s_379
arc_d_378:
  call void @bs_dec_rc(ptr %r986)
  br label %arc_s_379
arc_s_379:
  ret ptr %r968
if_e_373:
  br label %if_x_374
if_x_374:
  %r988 = load i64, ptr %r967
  %r989 = inttoptr i64 %r988 to ptr
  call void @bs_inc_rc(ptr %r989)
  %r990 = ptrtoint ptr %r989 to i64
  store i64 %r990, ptr %r29
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r991 = load i64, ptr %r29
  %r992 = inttoptr i64 %r991 to ptr
  %r993 = ptrtoint ptr %r992 to i64
  store i64 %r993, ptr %r21
  br label %m_end_7
m_next_9:
  store i64 0, ptr %r994
  br i1 true, label %if_t_380, label %if_e_381
if_t_380:
  store i64 0, ptr %r994
  br label %if_x_382
if_e_381:
  br label %if_x_382
if_x_382:
  %r995 = load i64, ptr %r994
  store i64 %r995, ptr %r21
  br label %m_end_7
m_end_7:
  %r996 = load i64, ptr %r21
  %r997 = inttoptr i64 %r996 to ptr
  %r998 = load ptr, ptr %r5
  %r999 = load ptr, ptr %r13
  %r1000 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r998, ptr %r999)
  store ptr %r1000, ptr %r1001
  %r1002 = load ptr, ptr %r1001
  %r1003 = getelementptr inbounds i8, ptr %r1002, i64 16
  %r1004 = load ptr, ptr %r1003
  call void @bs_inc_rc(ptr %r1004)
  store ptr %r1004, ptr %r5
  %r1005 = load ptr, ptr %r3
  %r1006 = getelementptr inbounds i8, ptr %r1005, i64 12
  %r1007 = load i32, ptr %r1006
  %r1008 = zext i32 %r1007 to i64
  %r1009 = getelementptr inbounds i8, ptr %r1005, i64 24
  %r1010 = load ptr, ptr %r1009
  store i64 0, ptr %r1011
  br label %f_c_383
f_c_383:
  %r1013 = load i64, ptr %r1011
  %r1014 = icmp slt i64 %r1013, %r1008
  br i1 %r1014, label %f_b_384, label %f_e_386
f_b_384:
  %r1015 = getelementptr inbounds i64, ptr %r1010, i64 %r1013
  %r1016 = load i64, ptr %r1015
  %r1017 = inttoptr i64 %r1016 to ptr
  store ptr %r1017, ptr %r1012
  %r1018 = load ptr, ptr %r5
  %r1019 = load ptr, ptr %r1012
  %r1020 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1018, ptr %r1019)
  store ptr %r1020, ptr %r1021
  %r1022 = load ptr, ptr %r1021
  %r1023 = getelementptr inbounds i8, ptr %r1022, i64 16
  %r1024 = load ptr, ptr %r1023
  call void @bs_inc_rc(ptr %r1024)
  store ptr %r1024, ptr %r5
  %r1025 = load ptr, ptr %r1021
  call void @bs_dec_rc(ptr %r1025)
  br label %f_s_385
f_s_385:
  %r1026 = add i64 %r1013, 1
  store i64 %r1026, ptr %r1011
  br label %f_c_383
f_e_386:
  %r1031 = load ptr, ptr %r17
  %r1032 = call i8 @bs_str_eq(ptr %r1031, ptr @.str_140)
  %r1033 = icmp ne i8 %r1032, 0
  store i1 %r1033, ptr %r1030
  br i1 %r1033, label %sc_end_388, label %sc_rhs_387
sc_rhs_387:
  %r1034 = load ptr, ptr %r17
  %r1035 = call i8 @bs_str_eq(ptr %r1034, ptr @.str_141)
  %r1036 = icmp ne i8 %r1035, 0
  store i1 %r1036, ptr %r1030
  br label %sc_end_388
sc_end_388:
  %r1037 = load i1, ptr %r1030
  store i1 %r1037, ptr %r1029
  br i1 %r1037, label %sc_end_390, label %sc_rhs_389
sc_rhs_389:
  %r1038 = load ptr, ptr %r17
  %r1039 = call i8 @bs_str_eq(ptr %r1038, ptr @.str_142)
  %r1040 = icmp ne i8 %r1039, 0
  store i1 %r1040, ptr %r1029
  br label %sc_end_390
sc_end_390:
  %r1041 = load i1, ptr %r1029
  store i1 %r1041, ptr %r1028
  br i1 %r1041, label %sc_end_392, label %sc_rhs_391
sc_rhs_391:
  %r1042 = load ptr, ptr %r17
  %r1043 = call i8 @bs_str_eq(ptr %r1042, ptr @.str_143)
  %r1044 = icmp ne i8 %r1043, 0
  store i1 %r1044, ptr %r1028
  br label %sc_end_392
sc_end_392:
  %r1045 = load i1, ptr %r1028
  store i1 %r1045, ptr %r1027
  br i1 %r1045, label %sc_end_394, label %sc_rhs_393
sc_rhs_393:
  %r1046 = load ptr, ptr %r17
  %r1047 = call i8 @bs_str_eq(ptr %r1046, ptr @.str_144)
  %r1048 = icmp ne i8 %r1047, 0
  store i1 %r1048, ptr %r1027
  br label %sc_end_394
sc_end_394:
  %r1049 = load i1, ptr %r1027
  store i64 0, ptr %r1050
  br i1 %r1049, label %if_t_395, label %if_e_396
if_t_395:
  %r1051 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1052 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1052)
  %r1053 = getelementptr inbounds i8, ptr %r1051, i64 16
  store ptr %r1052, ptr %r1053
  call void @bs_inc_rc(ptr @.str_26)
  %r1054 = getelementptr inbounds i8, ptr %r1051, i64 24
  store ptr @.str_26, ptr %r1054
  %r1055 = load ptr, ptr %r1001
  %r1056 = icmp ne ptr %r1055, %r1051
  br i1 %r1056, label %arc_d_398, label %arc_s_399
arc_d_398:
  call void @bs_dec_rc(ptr %r1055)
  br label %arc_s_399
arc_s_399:
  %r1057 = load ptr, ptr %r5
  %r1058 = icmp ne ptr %r1057, %r1051
  br i1 %r1058, label %arc_d_400, label %arc_s_401
arc_d_400:
  call void @bs_dec_rc(ptr %r1057)
  br label %arc_s_401
arc_s_401:
  ret ptr %r1051
if_e_396:
  br label %if_x_397
if_x_397:
  %r1059 = load i64, ptr %r1050
  %r1060 = inttoptr i64 %r1059 to ptr
  %r1061 = load ptr, ptr %r17
  %r1062 = call i8 @bs_str_eq(ptr %r1061, ptr @.str_145)
  %r1063 = icmp ne i8 %r1062, 0
  store i64 0, ptr %r1064
  br i1 %r1063, label %if_t_402, label %if_e_403
if_t_402:
  %r1065 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1066 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1066)
  %r1067 = getelementptr inbounds i8, ptr %r1065, i64 16
  store ptr %r1066, ptr %r1067
  call void @bs_inc_rc(ptr @.str_29)
  %r1068 = getelementptr inbounds i8, ptr %r1065, i64 24
  store ptr @.str_29, ptr %r1068
  %r1069 = load ptr, ptr %r1001
  %r1070 = icmp ne ptr %r1069, %r1065
  br i1 %r1070, label %arc_d_405, label %arc_s_406
arc_d_405:
  call void @bs_dec_rc(ptr %r1069)
  br label %arc_s_406
arc_s_406:
  %r1071 = load ptr, ptr %r5
  %r1072 = icmp ne ptr %r1071, %r1065
  br i1 %r1072, label %arc_d_407, label %arc_s_408
arc_d_407:
  call void @bs_dec_rc(ptr %r1071)
  br label %arc_s_408
arc_s_408:
  ret ptr %r1065
if_e_403:
  br label %if_x_404
if_x_404:
  %r1073 = load i64, ptr %r1064
  %r1074 = inttoptr i64 %r1073 to ptr
  %r1076 = load ptr, ptr %r17
  %r1077 = call i8 @bs_str_eq(ptr %r1076, ptr @.str_146)
  %r1078 = icmp ne i8 %r1077, 0
  store i1 %r1078, ptr %r1075
  br i1 %r1078, label %sc_rhs_409, label %sc_end_410
sc_rhs_409:
  %r1079 = load ptr, ptr %r1001
  %r1080 = getelementptr inbounds i8, ptr %r1079, i64 24
  %r1081 = load ptr, ptr %r1080
  %r1082 = call i8 @bs_str_starts_with(ptr %r1081, ptr @.str_126)
  %r1083 = icmp ne i8 %r1082, 0
  store i1 %r1083, ptr %r1075
  br label %sc_end_410
sc_end_410:
  %r1084 = load i1, ptr %r1075
  store i64 0, ptr %r1085
  br i1 %r1084, label %if_t_411, label %if_e_412
if_t_411:
  %r1086 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1087 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1087)
  %r1088 = getelementptr inbounds i8, ptr %r1086, i64 16
  store ptr %r1087, ptr %r1088
  call void @bs_inc_rc(ptr @.str_28)
  %r1089 = getelementptr inbounds i8, ptr %r1086, i64 24
  store ptr @.str_28, ptr %r1089
  %r1090 = load ptr, ptr %r1001
  %r1091 = icmp ne ptr %r1090, %r1086
  br i1 %r1091, label %arc_d_414, label %arc_s_415
arc_d_414:
  call void @bs_dec_rc(ptr %r1090)
  br label %arc_s_415
arc_s_415:
  %r1092 = load ptr, ptr %r5
  %r1093 = icmp ne ptr %r1092, %r1086
  br i1 %r1093, label %arc_d_416, label %arc_s_417
arc_d_416:
  call void @bs_dec_rc(ptr %r1092)
  br label %arc_s_417
arc_s_417:
  ret ptr %r1086
if_e_412:
  br label %if_x_413
if_x_413:
  %r1094 = load i64, ptr %r1085
  %r1095 = inttoptr i64 %r1094 to ptr
  %r1099 = load ptr, ptr %r17
  %r1100 = call i8 @bs_str_eq(ptr %r1099, ptr @.str_147)
  %r1101 = icmp ne i8 %r1100, 0
  store i1 %r1101, ptr %r1098
  br i1 %r1101, label %sc_end_419, label %sc_rhs_418
sc_rhs_418:
  %r1102 = load ptr, ptr %r17
  %r1103 = call i8 @bs_str_eq(ptr %r1102, ptr @.str_148)
  %r1104 = icmp ne i8 %r1103, 0
  store i1 %r1104, ptr %r1098
  br label %sc_end_419
sc_end_419:
  %r1105 = load i1, ptr %r1098
  store i1 %r1105, ptr %r1097
  br i1 %r1105, label %sc_end_421, label %sc_rhs_420
sc_rhs_420:
  %r1106 = load ptr, ptr %r17
  %r1107 = call i8 @bs_str_eq(ptr %r1106, ptr @.str_149)
  %r1108 = icmp ne i8 %r1107, 0
  store i1 %r1108, ptr %r1097
  br label %sc_end_421
sc_end_421:
  %r1109 = load i1, ptr %r1097
  store i1 %r1109, ptr %r1096
  br i1 %r1109, label %sc_rhs_422, label %sc_end_423
sc_rhs_422:
  %r1110 = load ptr, ptr %r1001
  %r1111 = getelementptr inbounds i8, ptr %r1110, i64 24
  %r1112 = load ptr, ptr %r1111
  %r1113 = call i8 @bs_str_starts_with(ptr %r1112, ptr @.str_126)
  %r1114 = icmp ne i8 %r1113, 0
  store i1 %r1114, ptr %r1096
  br label %sc_end_423
sc_end_423:
  %r1115 = load i1, ptr %r1096
  store i64 0, ptr %r1116
  br i1 %r1115, label %if_t_424, label %if_e_425
if_t_424:
  %r1117 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1118 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1118)
  %r1119 = getelementptr inbounds i8, ptr %r1117, i64 16
  store ptr %r1118, ptr %r1119
  call void @bs_inc_rc(ptr @.str_150)
  %r1120 = getelementptr inbounds i8, ptr %r1117, i64 24
  store ptr @.str_150, ptr %r1120
  %r1121 = load ptr, ptr %r1001
  %r1122 = icmp ne ptr %r1121, %r1117
  br i1 %r1122, label %arc_d_427, label %arc_s_428
arc_d_427:
  call void @bs_dec_rc(ptr %r1121)
  br label %arc_s_428
arc_s_428:
  %r1123 = load ptr, ptr %r5
  %r1124 = icmp ne ptr %r1123, %r1117
  br i1 %r1124, label %arc_d_429, label %arc_s_430
arc_d_429:
  call void @bs_dec_rc(ptr %r1123)
  br label %arc_s_430
arc_s_430:
  ret ptr %r1117
if_e_425:
  br label %if_x_426
if_x_426:
  %r1125 = load i64, ptr %r1116
  %r1126 = inttoptr i64 %r1125 to ptr
  %r1128 = load ptr, ptr %r17
  %r1129 = call i8 @bs_str_eq(ptr %r1128, ptr @.str_96)
  %r1130 = icmp ne i8 %r1129, 0
  store i1 %r1130, ptr %r1127
  br i1 %r1130, label %sc_rhs_431, label %sc_end_432
sc_rhs_431:
  %r1131 = load ptr, ptr %r1001
  %r1132 = getelementptr inbounds i8, ptr %r1131, i64 24
  %r1133 = load ptr, ptr %r1132
  %r1134 = call i8 @bs_str_starts_with(ptr %r1133, ptr @.str_126)
  %r1135 = icmp ne i8 %r1134, 0
  store i1 %r1135, ptr %r1127
  br label %sc_end_432
sc_end_432:
  %r1136 = load i1, ptr %r1127
  store i64 0, ptr %r1137
  br i1 %r1136, label %if_t_433, label %if_e_434
if_t_433:
  %r1138 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1139 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1139)
  %r1140 = getelementptr inbounds i8, ptr %r1138, i64 16
  store ptr %r1139, ptr %r1140
  call void @bs_inc_rc(ptr @.str_6)
  %r1141 = getelementptr inbounds i8, ptr %r1138, i64 24
  store ptr @.str_6, ptr %r1141
  %r1142 = load ptr, ptr %r1001
  %r1143 = icmp ne ptr %r1142, %r1138
  br i1 %r1143, label %arc_d_436, label %arc_s_437
arc_d_436:
  call void @bs_dec_rc(ptr %r1142)
  br label %arc_s_437
arc_s_437:
  %r1144 = load ptr, ptr %r5
  %r1145 = icmp ne ptr %r1144, %r1138
  br i1 %r1145, label %arc_d_438, label %arc_s_439
arc_d_438:
  call void @bs_dec_rc(ptr %r1144)
  br label %arc_s_439
arc_s_439:
  ret ptr %r1138
if_e_434:
  br label %if_x_435
if_x_435:
  %r1146 = load i64, ptr %r1137
  %r1147 = inttoptr i64 %r1146 to ptr
  %r1149 = load ptr, ptr %r17
  %r1150 = call i8 @bs_str_eq(ptr %r1149, ptr @.str_151)
  %r1151 = icmp ne i8 %r1150, 0
  store i1 %r1151, ptr %r1148
  br i1 %r1151, label %sc_rhs_440, label %sc_end_441
sc_rhs_440:
  %r1152 = load ptr, ptr %r1001
  %r1153 = getelementptr inbounds i8, ptr %r1152, i64 24
  %r1154 = load ptr, ptr %r1153
  %r1155 = call i8 @bs_str_starts_with(ptr %r1154, ptr @.str_128)
  %r1156 = icmp ne i8 %r1155, 0
  store i1 %r1156, ptr %r1148
  br label %sc_end_441
sc_end_441:
  %r1157 = load i1, ptr %r1148
  store i64 0, ptr %r1158
  br i1 %r1157, label %if_t_442, label %if_e_443
if_t_442:
  %r1159 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1160 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1160)
  %r1161 = getelementptr inbounds i8, ptr %r1159, i64 16
  store ptr %r1160, ptr %r1161
  call void @bs_inc_rc(ptr @.str_5)
  %r1162 = getelementptr inbounds i8, ptr %r1159, i64 24
  store ptr @.str_5, ptr %r1162
  %r1163 = load ptr, ptr %r1001
  %r1164 = icmp ne ptr %r1163, %r1159
  br i1 %r1164, label %arc_d_445, label %arc_s_446
arc_d_445:
  call void @bs_dec_rc(ptr %r1163)
  br label %arc_s_446
arc_s_446:
  %r1165 = load ptr, ptr %r5
  %r1166 = icmp ne ptr %r1165, %r1159
  br i1 %r1166, label %arc_d_447, label %arc_s_448
arc_d_447:
  call void @bs_dec_rc(ptr %r1165)
  br label %arc_s_448
arc_s_448:
  ret ptr %r1159
if_e_443:
  br label %if_x_444
if_x_444:
  %r1167 = load i64, ptr %r1158
  %r1168 = inttoptr i64 %r1167 to ptr
  %r1170 = load ptr, ptr %r17
  %r1171 = call i8 @bs_str_eq(ptr %r1170, ptr @.str_152)
  %r1172 = icmp ne i8 %r1171, 0
  store i1 %r1172, ptr %r1169
  br i1 %r1172, label %sc_rhs_449, label %sc_end_450
sc_rhs_449:
  %r1173 = load ptr, ptr %r1001
  %r1174 = getelementptr inbounds i8, ptr %r1173, i64 24
  %r1175 = load ptr, ptr %r1174
  %r1176 = call i8 @bs_str_starts_with(ptr %r1175, ptr @.str_128)
  %r1177 = icmp ne i8 %r1176, 0
  store i1 %r1177, ptr %r1169
  br label %sc_end_450
sc_end_450:
  %r1178 = load i1, ptr %r1169
  store i64 0, ptr %r1179
  br i1 %r1178, label %if_t_451, label %if_e_452
if_t_451:
  %r1180 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1181 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1181)
  %r1182 = getelementptr inbounds i8, ptr %r1180, i64 16
  store ptr %r1181, ptr %r1182
  call void @bs_inc_rc(ptr @.str_150)
  %r1183 = getelementptr inbounds i8, ptr %r1180, i64 24
  store ptr @.str_150, ptr %r1183
  %r1184 = load ptr, ptr %r1001
  %r1185 = icmp ne ptr %r1184, %r1180
  br i1 %r1185, label %arc_d_454, label %arc_s_455
arc_d_454:
  call void @bs_dec_rc(ptr %r1184)
  br label %arc_s_455
arc_s_455:
  %r1186 = load ptr, ptr %r5
  %r1187 = icmp ne ptr %r1186, %r1180
  br i1 %r1187, label %arc_d_456, label %arc_s_457
arc_d_456:
  call void @bs_dec_rc(ptr %r1186)
  br label %arc_s_457
arc_s_457:
  ret ptr %r1180
if_e_452:
  br label %if_x_453
if_x_453:
  %r1188 = load i64, ptr %r1179
  %r1189 = inttoptr i64 %r1188 to ptr
  %r1191 = load ptr, ptr %r17
  %r1192 = call i8 @bs_str_eq(ptr %r1191, ptr @.str_153)
  %r1193 = icmp ne i8 %r1192, 0
  store i1 %r1193, ptr %r1190
  br i1 %r1193, label %sc_end_459, label %sc_rhs_458
sc_rhs_458:
  %r1194 = load ptr, ptr %r17
  %r1195 = call i8 @bs_str_eq(ptr %r1194, ptr @.str_131)
  %r1196 = icmp ne i8 %r1195, 0
  store i1 %r1196, ptr %r1190
  br label %sc_end_459
sc_end_459:
  %r1197 = load i1, ptr %r1190
  store i64 0, ptr %r1198
  br i1 %r1197, label %if_t_460, label %if_e_461
if_t_460:
  %r1199 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1200 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1200)
  %r1201 = getelementptr inbounds i8, ptr %r1199, i64 16
  store ptr %r1200, ptr %r1201
  call void @bs_inc_rc(ptr @.str_28)
  %r1202 = getelementptr inbounds i8, ptr %r1199, i64 24
  store ptr @.str_28, ptr %r1202
  %r1203 = load ptr, ptr %r1001
  %r1204 = icmp ne ptr %r1203, %r1199
  br i1 %r1204, label %arc_d_463, label %arc_s_464
arc_d_463:
  call void @bs_dec_rc(ptr %r1203)
  br label %arc_s_464
arc_s_464:
  %r1205 = load ptr, ptr %r5
  %r1206 = icmp ne ptr %r1205, %r1199
  br i1 %r1206, label %arc_d_465, label %arc_s_466
arc_d_465:
  call void @bs_dec_rc(ptr %r1205)
  br label %arc_s_466
arc_s_466:
  ret ptr %r1199
if_e_461:
  br label %if_x_462
if_x_462:
  %r1207 = load i64, ptr %r1198
  %r1208 = inttoptr i64 %r1207 to ptr
  %r1209 = load ptr, ptr %r17
  %r1210 = call i8 @bs_str_eq(ptr %r1209, ptr @.str_154)
  %r1211 = icmp ne i8 %r1210, 0
  store i64 0, ptr %r1212
  br i1 %r1211, label %if_t_467, label %if_e_468
if_t_467:
  %r1213 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1214 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1214)
  %r1215 = getelementptr inbounds i8, ptr %r1213, i64 16
  store ptr %r1214, ptr %r1215
  call void @bs_inc_rc(ptr @.str_6)
  %r1216 = getelementptr inbounds i8, ptr %r1213, i64 24
  store ptr @.str_6, ptr %r1216
  %r1217 = load ptr, ptr %r1001
  %r1218 = icmp ne ptr %r1217, %r1213
  br i1 %r1218, label %arc_d_470, label %arc_s_471
arc_d_470:
  call void @bs_dec_rc(ptr %r1217)
  br label %arc_s_471
arc_s_471:
  %r1219 = load ptr, ptr %r5
  %r1220 = icmp ne ptr %r1219, %r1213
  br i1 %r1220, label %arc_d_472, label %arc_s_473
arc_d_472:
  call void @bs_dec_rc(ptr %r1219)
  br label %arc_s_473
arc_s_473:
  ret ptr %r1213
if_e_468:
  br label %if_x_469
if_x_469:
  %r1221 = load i64, ptr %r1212
  %r1222 = inttoptr i64 %r1221 to ptr
  %r1223 = load ptr, ptr %r17
  %r1224 = call i8 @bs_str_eq(ptr %r1223, ptr @.str_155)
  %r1225 = icmp ne i8 %r1224, 0
  store i64 0, ptr %r1226
  br i1 %r1225, label %if_t_474, label %if_e_475
if_t_474:
  %r1227 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1228 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1228)
  %r1229 = getelementptr inbounds i8, ptr %r1227, i64 16
  store ptr %r1228, ptr %r1229
  call void @bs_inc_rc(ptr @.str_150)
  %r1230 = getelementptr inbounds i8, ptr %r1227, i64 24
  store ptr @.str_150, ptr %r1230
  %r1231 = load ptr, ptr %r1001
  %r1232 = icmp ne ptr %r1231, %r1227
  br i1 %r1232, label %arc_d_477, label %arc_s_478
arc_d_477:
  call void @bs_dec_rc(ptr %r1231)
  br label %arc_s_478
arc_s_478:
  %r1233 = load ptr, ptr %r5
  %r1234 = icmp ne ptr %r1233, %r1227
  br i1 %r1234, label %arc_d_479, label %arc_s_480
arc_d_479:
  call void @bs_dec_rc(ptr %r1233)
  br label %arc_s_480
arc_s_480:
  ret ptr %r1227
if_e_475:
  br label %if_x_476
if_x_476:
  %r1235 = load i64, ptr %r1226
  %r1236 = inttoptr i64 %r1235 to ptr
  %r1237 = load ptr, ptr %r17
  %r1238 = call i8 @bs_str_eq(ptr %r1237, ptr @.str_156)
  %r1239 = icmp ne i8 %r1238, 0
  store i64 0, ptr %r1240
  br i1 %r1239, label %if_t_481, label %if_e_482
if_t_481:
  %r1241 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1242 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1242)
  %r1243 = getelementptr inbounds i8, ptr %r1241, i64 16
  store ptr %r1242, ptr %r1243
  call void @bs_inc_rc(ptr @.str_5)
  %r1244 = getelementptr inbounds i8, ptr %r1241, i64 24
  store ptr @.str_5, ptr %r1244
  %r1245 = load ptr, ptr %r1001
  %r1246 = icmp ne ptr %r1245, %r1241
  br i1 %r1246, label %arc_d_484, label %arc_s_485
arc_d_484:
  call void @bs_dec_rc(ptr %r1245)
  br label %arc_s_485
arc_s_485:
  %r1247 = load ptr, ptr %r5
  %r1248 = icmp ne ptr %r1247, %r1241
  br i1 %r1248, label %arc_d_486, label %arc_s_487
arc_d_486:
  call void @bs_dec_rc(ptr %r1247)
  br label %arc_s_487
arc_s_487:
  ret ptr %r1241
if_e_482:
  br label %if_x_483
if_x_483:
  %r1249 = load i64, ptr %r1240
  %r1250 = inttoptr i64 %r1249 to ptr
  %r1252 = load ptr, ptr %r17
  %r1253 = call i8 @bs_str_eq(ptr %r1252, ptr @.str_80)
  %r1254 = icmp ne i8 %r1253, 0
  store i1 %r1254, ptr %r1251
  br i1 %r1254, label %sc_rhs_488, label %sc_end_489
sc_rhs_488:
  %r1255 = load ptr, ptr %r1001
  %r1256 = getelementptr inbounds i8, ptr %r1255, i64 24
  %r1257 = load ptr, ptr %r1256
  %r1258 = call i8 @bs_str_eq(ptr %r1257, ptr @.str_112)
  %r1259 = icmp ne i8 %r1258, 0
  store i1 %r1259, ptr %r1251
  br label %sc_end_489
sc_end_489:
  %r1260 = load i1, ptr %r1251
  store i64 0, ptr %r1261
  br i1 %r1260, label %if_t_490, label %if_e_491
if_t_490:
  %r1262 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1263 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1263)
  %r1264 = getelementptr inbounds i8, ptr %r1262, i64 16
  store ptr %r1263, ptr %r1264
  call void @bs_inc_rc(ptr @.str_105)
  %r1265 = getelementptr inbounds i8, ptr %r1262, i64 24
  store ptr @.str_105, ptr %r1265
  %r1266 = load ptr, ptr %r1001
  %r1267 = icmp ne ptr %r1266, %r1262
  br i1 %r1267, label %arc_d_493, label %arc_s_494
arc_d_493:
  call void @bs_dec_rc(ptr %r1266)
  br label %arc_s_494
arc_s_494:
  %r1268 = load ptr, ptr %r5
  %r1269 = icmp ne ptr %r1268, %r1262
  br i1 %r1269, label %arc_d_495, label %arc_s_496
arc_d_495:
  call void @bs_dec_rc(ptr %r1268)
  br label %arc_s_496
arc_s_496:
  ret ptr %r1262
if_e_491:
  br label %if_x_492
if_x_492:
  %r1270 = load i64, ptr %r1261
  %r1271 = inttoptr i64 %r1270 to ptr
  %r1273 = load ptr, ptr %r17
  %r1274 = call i8 @bs_str_eq(ptr %r1273, ptr @.str_157)
  %r1275 = icmp ne i8 %r1274, 0
  store i1 %r1275, ptr %r1272
  br i1 %r1275, label %sc_rhs_497, label %sc_end_498
sc_rhs_497:
  %r1276 = load ptr, ptr %r1001
  %r1277 = getelementptr inbounds i8, ptr %r1276, i64 24
  %r1278 = load ptr, ptr %r1277
  %r1279 = call i8 @bs_str_eq(ptr %r1278, ptr @.str_112)
  %r1280 = icmp ne i8 %r1279, 0
  store i1 %r1280, ptr %r1272
  br label %sc_end_498
sc_end_498:
  %r1281 = load i1, ptr %r1272
  store i64 0, ptr %r1282
  br i1 %r1281, label %if_t_499, label %if_e_500
if_t_499:
  %r1283 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1284 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1284)
  %r1285 = getelementptr inbounds i8, ptr %r1283, i64 16
  store ptr %r1284, ptr %r1285
  call void @bs_inc_rc(ptr @.str_115)
  %r1286 = getelementptr inbounds i8, ptr %r1283, i64 24
  store ptr @.str_115, ptr %r1286
  %r1287 = load ptr, ptr %r1001
  %r1288 = icmp ne ptr %r1287, %r1283
  br i1 %r1288, label %arc_d_502, label %arc_s_503
arc_d_502:
  call void @bs_dec_rc(ptr %r1287)
  br label %arc_s_503
arc_s_503:
  %r1289 = load ptr, ptr %r5
  %r1290 = icmp ne ptr %r1289, %r1283
  br i1 %r1290, label %arc_d_504, label %arc_s_505
arc_d_504:
  call void @bs_dec_rc(ptr %r1289)
  br label %arc_s_505
arc_s_505:
  ret ptr %r1283
if_e_500:
  br label %if_x_501
if_x_501:
  %r1291 = load i64, ptr %r1282
  %r1292 = inttoptr i64 %r1291 to ptr
  %r1294 = load ptr, ptr %r17
  %r1295 = call i8 @bs_str_eq(ptr %r1294, ptr @.str_80)
  %r1296 = icmp ne i8 %r1295, 0
  store i1 %r1296, ptr %r1293
  br i1 %r1296, label %sc_rhs_506, label %sc_end_507
sc_rhs_506:
  %r1298 = load ptr, ptr %r1001
  %r1299 = getelementptr inbounds i8, ptr %r1298, i64 24
  %r1300 = load ptr, ptr %r1299
  %r1301 = call i8 @bs_str_eq(ptr %r1300, ptr @.str_34)
  %r1302 = icmp ne i8 %r1301, 0
  store i1 %r1302, ptr %r1297
  br i1 %r1302, label %sc_end_509, label %sc_rhs_508
sc_rhs_508:
  %r1303 = load ptr, ptr %r1001
  %r1304 = getelementptr inbounds i8, ptr %r1303, i64 24
  %r1305 = load ptr, ptr %r1304
  %r1306 = call i8 @bs_str_eq(ptr %r1305, ptr @.str_35)
  %r1307 = icmp ne i8 %r1306, 0
  store i1 %r1307, ptr %r1297
  br label %sc_end_509
sc_end_509:
  %r1308 = load i1, ptr %r1297
  store i1 %r1308, ptr %r1293
  br label %sc_end_507
sc_end_507:
  %r1309 = load i1, ptr %r1293
  store i64 0, ptr %r1310
  br i1 %r1309, label %if_t_510, label %if_e_511
if_t_510:
  %r1311 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1312 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1312)
  %r1313 = getelementptr inbounds i8, ptr %r1311, i64 16
  store ptr %r1312, ptr %r1313
  call void @bs_inc_rc(ptr @.str_26)
  %r1314 = getelementptr inbounds i8, ptr %r1311, i64 24
  store ptr @.str_26, ptr %r1314
  %r1315 = load ptr, ptr %r1001
  %r1316 = icmp ne ptr %r1315, %r1311
  br i1 %r1316, label %arc_d_513, label %arc_s_514
arc_d_513:
  call void @bs_dec_rc(ptr %r1315)
  br label %arc_s_514
arc_s_514:
  %r1317 = load ptr, ptr %r5
  %r1318 = icmp ne ptr %r1317, %r1311
  br i1 %r1318, label %arc_d_515, label %arc_s_516
arc_d_515:
  call void @bs_dec_rc(ptr %r1317)
  br label %arc_s_516
arc_s_516:
  ret ptr %r1311
if_e_511:
  br label %if_x_512
if_x_512:
  %r1319 = load i64, ptr %r1310
  %r1320 = inttoptr i64 %r1319 to ptr
  %r1322 = load ptr, ptr %r17
  %r1323 = call i8 @bs_str_eq(ptr %r1322, ptr @.str_80)
  %r1324 = icmp ne i8 %r1323, 0
  store i1 %r1324, ptr %r1321
  br i1 %r1324, label %sc_rhs_517, label %sc_end_518
sc_rhs_517:
  %r1325 = load ptr, ptr %r1001
  %r1326 = getelementptr inbounds i8, ptr %r1325, i64 24
  %r1327 = load ptr, ptr %r1326
  %r1328 = call i8 @bs_str_eq(ptr %r1327, ptr @.str_36)
  %r1329 = icmp ne i8 %r1328, 0
  store i1 %r1329, ptr %r1321
  br label %sc_end_518
sc_end_518:
  %r1330 = load i1, ptr %r1321
  store i64 0, ptr %r1331
  br i1 %r1330, label %if_t_519, label %if_e_520
if_t_519:
  %r1332 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1333 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1333)
  %r1334 = getelementptr inbounds i8, ptr %r1332, i64 16
  store ptr %r1333, ptr %r1334
  call void @bs_inc_rc(ptr @.str_27)
  %r1335 = getelementptr inbounds i8, ptr %r1332, i64 24
  store ptr @.str_27, ptr %r1335
  %r1336 = load ptr, ptr %r1001
  %r1337 = icmp ne ptr %r1336, %r1332
  br i1 %r1337, label %arc_d_522, label %arc_s_523
arc_d_522:
  call void @bs_dec_rc(ptr %r1336)
  br label %arc_s_523
arc_s_523:
  %r1338 = load ptr, ptr %r5
  %r1339 = icmp ne ptr %r1338, %r1332
  br i1 %r1339, label %arc_d_524, label %arc_s_525
arc_d_524:
  call void @bs_dec_rc(ptr %r1338)
  br label %arc_s_525
arc_s_525:
  ret ptr %r1332
if_e_520:
  br label %if_x_521
if_x_521:
  %r1340 = load i64, ptr %r1331
  %r1341 = inttoptr i64 %r1340 to ptr
  %r1343 = load ptr, ptr %r17
  %r1344 = call i8 @bs_str_eq(ptr %r1343, ptr @.str_158)
  %r1345 = icmp ne i8 %r1344, 0
  store i1 %r1345, ptr %r1342
  br i1 %r1345, label %sc_rhs_526, label %sc_end_527
sc_rhs_526:
  %r1348 = load ptr, ptr %r1001
  %r1349 = getelementptr inbounds i8, ptr %r1348, i64 24
  %r1350 = load ptr, ptr %r1349
  %r1351 = call i8 @bs_str_eq(ptr %r1350, ptr @.str_34)
  %r1352 = icmp ne i8 %r1351, 0
  store i1 %r1352, ptr %r1347
  br i1 %r1352, label %sc_end_529, label %sc_rhs_528
sc_rhs_528:
  %r1353 = load ptr, ptr %r1001
  %r1354 = getelementptr inbounds i8, ptr %r1353, i64 24
  %r1355 = load ptr, ptr %r1354
  %r1356 = call i8 @bs_str_eq(ptr %r1355, ptr @.str_35)
  %r1357 = icmp ne i8 %r1356, 0
  store i1 %r1357, ptr %r1347
  br label %sc_end_529
sc_end_529:
  %r1358 = load i1, ptr %r1347
  store i1 %r1358, ptr %r1346
  br i1 %r1358, label %sc_end_531, label %sc_rhs_530
sc_rhs_530:
  %r1359 = load ptr, ptr %r1001
  %r1360 = getelementptr inbounds i8, ptr %r1359, i64 24
  %r1361 = load ptr, ptr %r1360
  %r1362 = call i8 @bs_str_eq(ptr %r1361, ptr @.str_36)
  %r1363 = icmp ne i8 %r1362, 0
  store i1 %r1363, ptr %r1346
  br label %sc_end_531
sc_end_531:
  %r1364 = load i1, ptr %r1346
  store i1 %r1364, ptr %r1342
  br label %sc_end_527
sc_end_527:
  %r1365 = load i1, ptr %r1342
  store i64 0, ptr %r1366
  br i1 %r1365, label %if_t_532, label %if_e_533
if_t_532:
  %r1367 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1368 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1368)
  %r1369 = getelementptr inbounds i8, ptr %r1367, i64 16
  store ptr %r1368, ptr %r1369
  call void @bs_inc_rc(ptr @.str_6)
  %r1370 = getelementptr inbounds i8, ptr %r1367, i64 24
  store ptr @.str_6, ptr %r1370
  %r1371 = load ptr, ptr %r1001
  %r1372 = icmp ne ptr %r1371, %r1367
  br i1 %r1372, label %arc_d_535, label %arc_s_536
arc_d_535:
  call void @bs_dec_rc(ptr %r1371)
  br label %arc_s_536
arc_s_536:
  %r1373 = load ptr, ptr %r5
  %r1374 = icmp ne ptr %r1373, %r1367
  br i1 %r1374, label %arc_d_537, label %arc_s_538
arc_d_537:
  call void @bs_dec_rc(ptr %r1373)
  br label %arc_s_538
arc_s_538:
  ret ptr %r1367
if_e_533:
  br label %if_x_534
if_x_534:
  %r1375 = load i64, ptr %r1366
  %r1376 = inttoptr i64 %r1375 to ptr
  %r1378 = load ptr, ptr %r17
  %r1379 = call i8 @bs_str_eq(ptr %r1378, ptr @.str_159)
  %r1380 = icmp ne i8 %r1379, 0
  store i1 %r1380, ptr %r1377
  br i1 %r1380, label %sc_end_540, label %sc_rhs_539
sc_rhs_539:
  %r1381 = load ptr, ptr %r17
  %r1382 = call i8 @bs_str_eq(ptr %r1381, ptr @.str_160)
  %r1383 = icmp ne i8 %r1382, 0
  store i1 %r1383, ptr %r1377
  br label %sc_end_540
sc_end_540:
  %r1384 = load i1, ptr %r1377
  store i64 0, ptr %r1385
  br i1 %r1384, label %if_t_541, label %if_e_542
if_t_541:
  %r1386 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1387 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1387)
  %r1388 = getelementptr inbounds i8, ptr %r1386, i64 16
  store ptr %r1387, ptr %r1388
  call void @bs_inc_rc(ptr @.str_6)
  %r1389 = getelementptr inbounds i8, ptr %r1386, i64 24
  store ptr @.str_6, ptr %r1389
  %r1390 = load ptr, ptr %r1001
  %r1391 = icmp ne ptr %r1390, %r1386
  br i1 %r1391, label %arc_d_544, label %arc_s_545
arc_d_544:
  call void @bs_dec_rc(ptr %r1390)
  br label %arc_s_545
arc_s_545:
  %r1392 = load ptr, ptr %r5
  %r1393 = icmp ne ptr %r1392, %r1386
  br i1 %r1393, label %arc_d_546, label %arc_s_547
arc_d_546:
  call void @bs_dec_rc(ptr %r1392)
  br label %arc_s_547
arc_s_547:
  ret ptr %r1386
if_e_542:
  br label %if_x_543
if_x_543:
  %r1394 = load i64, ptr %r1385
  %r1395 = inttoptr i64 %r1394 to ptr
  %r1398 = load ptr, ptr %r17
  %r1399 = call i8 @bs_str_eq(ptr %r1398, ptr @.str_161)
  %r1400 = icmp ne i8 %r1399, 0
  store i1 %r1400, ptr %r1397
  br i1 %r1400, label %sc_end_549, label %sc_rhs_548
sc_rhs_548:
  %r1402 = load ptr, ptr %r17
  %r1403 = call i8 @bs_str_eq(ptr %r1402, ptr @.str_162)
  %r1404 = icmp ne i8 %r1403, 0
  store i1 %r1404, ptr %r1401
  br i1 %r1404, label %sc_rhs_550, label %sc_end_551
sc_rhs_550:
  %r1405 = load ptr, ptr %r1001
  %r1406 = getelementptr inbounds i8, ptr %r1405, i64 24
  %r1407 = load ptr, ptr %r1406
  %r1408 = call i8 @bs_str_eq(ptr %r1407, ptr @.str_34)
  %r1409 = icmp ne i8 %r1408, 0
  store i1 %r1409, ptr %r1401
  br label %sc_end_551
sc_end_551:
  %r1410 = load i1, ptr %r1401
  store i1 %r1410, ptr %r1397
  br label %sc_end_549
sc_end_549:
  %r1411 = load i1, ptr %r1397
  store i1 %r1411, ptr %r1396
  br i1 %r1411, label %sc_end_553, label %sc_rhs_552
sc_rhs_552:
  %r1413 = load ptr, ptr %r17
  %r1414 = call i8 @bs_str_eq(ptr %r1413, ptr @.str_163)
  %r1415 = icmp ne i8 %r1414, 0
  store i1 %r1415, ptr %r1412
  br i1 %r1415, label %sc_rhs_554, label %sc_end_555
sc_rhs_554:
  %r1416 = load ptr, ptr %r1001
  %r1417 = getelementptr inbounds i8, ptr %r1416, i64 24
  %r1418 = load ptr, ptr %r1417
  %r1419 = call i8 @bs_str_eq(ptr %r1418, ptr @.str_34)
  %r1420 = icmp ne i8 %r1419, 0
  store i1 %r1420, ptr %r1412
  br label %sc_end_555
sc_end_555:
  %r1421 = load i1, ptr %r1412
  store i1 %r1421, ptr %r1396
  br label %sc_end_553
sc_end_553:
  %r1422 = load i1, ptr %r1396
  store i64 0, ptr %r1423
  br i1 %r1422, label %if_t_556, label %if_e_557
if_t_556:
  %r1424 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1425 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1425)
  %r1426 = getelementptr inbounds i8, ptr %r1424, i64 16
  store ptr %r1425, ptr %r1426
  call void @bs_inc_rc(ptr @.str_34)
  %r1427 = getelementptr inbounds i8, ptr %r1424, i64 24
  store ptr @.str_34, ptr %r1427
  %r1428 = load ptr, ptr %r1001
  %r1429 = icmp ne ptr %r1428, %r1424
  br i1 %r1429, label %arc_d_559, label %arc_s_560
arc_d_559:
  call void @bs_dec_rc(ptr %r1428)
  br label %arc_s_560
arc_s_560:
  %r1430 = load ptr, ptr %r5
  %r1431 = icmp ne ptr %r1430, %r1424
  br i1 %r1431, label %arc_d_561, label %arc_s_562
arc_d_561:
  call void @bs_dec_rc(ptr %r1430)
  br label %arc_s_562
arc_s_562:
  ret ptr %r1424
if_e_557:
  br label %if_x_558
if_x_558:
  %r1432 = load i64, ptr %r1423
  %r1433 = inttoptr i64 %r1432 to ptr
  %r1435 = load ptr, ptr %r17
  %r1436 = call i8 @bs_str_eq(ptr %r1435, ptr @.str_164)
  %r1437 = icmp ne i8 %r1436, 0
  store i1 %r1437, ptr %r1434
  br i1 %r1437, label %sc_rhs_563, label %sc_end_564
sc_rhs_563:
  %r1438 = load ptr, ptr %r1001
  %r1439 = getelementptr inbounds i8, ptr %r1438, i64 24
  %r1440 = load ptr, ptr %r1439
  %r1441 = call i8 @bs_str_eq(ptr %r1440, ptr @.str_116)
  %r1442 = icmp ne i8 %r1441, 0
  store i1 %r1442, ptr %r1434
  br label %sc_end_564
sc_end_564:
  %r1443 = load i1, ptr %r1434
  store i64 0, ptr %r1444
  br i1 %r1443, label %if_t_565, label %if_e_566
if_t_565:
  %r1445 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1446 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1446)
  %r1447 = getelementptr inbounds i8, ptr %r1445, i64 16
  store ptr %r1446, ptr %r1447
  call void @bs_inc_rc(ptr @.str_115)
  %r1448 = getelementptr inbounds i8, ptr %r1445, i64 24
  store ptr @.str_115, ptr %r1448
  %r1449 = load ptr, ptr %r1001
  %r1450 = icmp ne ptr %r1449, %r1445
  br i1 %r1450, label %arc_d_568, label %arc_s_569
arc_d_568:
  call void @bs_dec_rc(ptr %r1449)
  br label %arc_s_569
arc_s_569:
  %r1451 = load ptr, ptr %r5
  %r1452 = icmp ne ptr %r1451, %r1445
  br i1 %r1452, label %arc_d_570, label %arc_s_571
arc_d_570:
  call void @bs_dec_rc(ptr %r1451)
  br label %arc_s_571
arc_s_571:
  ret ptr %r1445
if_e_566:
  br label %if_x_567
if_x_567:
  %r1453 = load i64, ptr %r1444
  %r1454 = inttoptr i64 %r1453 to ptr
  %r1456 = load ptr, ptr %r17
  %r1457 = call i8 @bs_str_eq(ptr %r1456, ptr @.str_165)
  %r1458 = icmp ne i8 %r1457, 0
  store i1 %r1458, ptr %r1455
  br i1 %r1458, label %sc_rhs_572, label %sc_end_573
sc_rhs_572:
  %r1459 = load ptr, ptr %r1001
  %r1460 = getelementptr inbounds i8, ptr %r1459, i64 24
  %r1461 = load ptr, ptr %r1460
  %r1462 = call i8 @bs_str_eq(ptr %r1461, ptr @.str_116)
  %r1463 = icmp ne i8 %r1462, 0
  store i1 %r1463, ptr %r1455
  br label %sc_end_573
sc_end_573:
  %r1464 = load i1, ptr %r1455
  store i64 0, ptr %r1465
  br i1 %r1464, label %if_t_574, label %if_e_575
if_t_574:
  %r1466 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1467 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1467)
  %r1468 = getelementptr inbounds i8, ptr %r1466, i64 16
  store ptr %r1467, ptr %r1468
  call void @bs_inc_rc(ptr @.str_6)
  %r1469 = getelementptr inbounds i8, ptr %r1466, i64 24
  store ptr @.str_6, ptr %r1469
  %r1470 = load ptr, ptr %r1001
  %r1471 = icmp ne ptr %r1470, %r1466
  br i1 %r1471, label %arc_d_577, label %arc_s_578
arc_d_577:
  call void @bs_dec_rc(ptr %r1470)
  br label %arc_s_578
arc_s_578:
  %r1472 = load ptr, ptr %r5
  %r1473 = icmp ne ptr %r1472, %r1466
  br i1 %r1473, label %arc_d_579, label %arc_s_580
arc_d_579:
  call void @bs_dec_rc(ptr %r1472)
  br label %arc_s_580
arc_s_580:
  ret ptr %r1466
if_e_575:
  br label %if_x_576
if_x_576:
  %r1474 = load i64, ptr %r1465
  %r1475 = inttoptr i64 %r1474 to ptr
  %r1482 = load ptr, ptr %r17
  %r1483 = call i8 @bs_str_eq(ptr %r1482, ptr @.str_166)
  %r1484 = icmp ne i8 %r1483, 0
  store i1 %r1484, ptr %r1481
  br i1 %r1484, label %sc_end_582, label %sc_rhs_581
sc_rhs_581:
  %r1485 = load ptr, ptr %r17
  %r1486 = call i8 @bs_str_eq(ptr %r1485, ptr @.str_167)
  %r1487 = icmp ne i8 %r1486, 0
  store i1 %r1487, ptr %r1481
  br label %sc_end_582
sc_end_582:
  %r1488 = load i1, ptr %r1481
  store i1 %r1488, ptr %r1480
  br i1 %r1488, label %sc_end_584, label %sc_rhs_583
sc_rhs_583:
  %r1489 = load ptr, ptr %r17
  %r1490 = call i8 @bs_str_eq(ptr %r1489, ptr @.str_168)
  %r1491 = icmp ne i8 %r1490, 0
  store i1 %r1491, ptr %r1480
  br label %sc_end_584
sc_end_584:
  %r1492 = load i1, ptr %r1480
  store i1 %r1492, ptr %r1479
  br i1 %r1492, label %sc_end_586, label %sc_rhs_585
sc_rhs_585:
  %r1493 = load ptr, ptr %r17
  %r1494 = call i8 @bs_str_eq(ptr %r1493, ptr @.str_169)
  %r1495 = icmp ne i8 %r1494, 0
  store i1 %r1495, ptr %r1479
  br label %sc_end_586
sc_end_586:
  %r1496 = load i1, ptr %r1479
  store i1 %r1496, ptr %r1478
  br i1 %r1496, label %sc_end_588, label %sc_rhs_587
sc_rhs_587:
  %r1497 = load ptr, ptr %r17
  %r1498 = call i8 @bs_str_eq(ptr %r1497, ptr @.str_162)
  %r1499 = icmp ne i8 %r1498, 0
  store i1 %r1499, ptr %r1478
  br label %sc_end_588
sc_end_588:
  %r1500 = load i1, ptr %r1478
  store i1 %r1500, ptr %r1477
  br i1 %r1500, label %sc_end_590, label %sc_rhs_589
sc_rhs_589:
  %r1501 = load ptr, ptr %r17
  %r1502 = call i8 @bs_str_eq(ptr %r1501, ptr @.str_170)
  %r1503 = icmp ne i8 %r1502, 0
  store i1 %r1503, ptr %r1477
  br label %sc_end_590
sc_end_590:
  %r1504 = load i1, ptr %r1477
  store i1 %r1504, ptr %r1476
  br i1 %r1504, label %sc_end_592, label %sc_rhs_591
sc_rhs_591:
  %r1505 = load ptr, ptr %r17
  %r1506 = call i8 @bs_str_eq(ptr %r1505, ptr @.str_171)
  %r1507 = icmp ne i8 %r1506, 0
  store i1 %r1507, ptr %r1476
  br label %sc_end_592
sc_end_592:
  %r1508 = load i1, ptr %r1476
  store i64 0, ptr %r1509
  br i1 %r1508, label %if_t_593, label %if_e_594
if_t_593:
  %r1510 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1511 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1511)
  %r1512 = getelementptr inbounds i8, ptr %r1510, i64 16
  store ptr %r1511, ptr %r1512
  call void @bs_inc_rc(ptr @.str_29)
  %r1513 = getelementptr inbounds i8, ptr %r1510, i64 24
  store ptr @.str_29, ptr %r1513
  %r1514 = load ptr, ptr %r1001
  %r1515 = icmp ne ptr %r1514, %r1510
  br i1 %r1515, label %arc_d_596, label %arc_s_597
arc_d_596:
  call void @bs_dec_rc(ptr %r1514)
  br label %arc_s_597
arc_s_597:
  %r1516 = load ptr, ptr %r5
  %r1517 = icmp ne ptr %r1516, %r1510
  br i1 %r1517, label %arc_d_598, label %arc_s_599
arc_d_598:
  call void @bs_dec_rc(ptr %r1516)
  br label %arc_s_599
arc_s_599:
  ret ptr %r1510
if_e_594:
  br label %if_x_595
if_x_595:
  %r1518 = load i64, ptr %r1509
  %r1519 = inttoptr i64 %r1518 to ptr
  %r1523 = load ptr, ptr %r17
  %r1524 = call i8 @bs_str_eq(ptr %r1523, ptr @.str_172)
  %r1525 = icmp ne i8 %r1524, 0
  store i1 %r1525, ptr %r1522
  br i1 %r1525, label %sc_end_601, label %sc_rhs_600
sc_rhs_600:
  %r1526 = load ptr, ptr %r17
  %r1527 = call i8 @bs_str_eq(ptr %r1526, ptr @.str_173)
  %r1528 = icmp ne i8 %r1527, 0
  store i1 %r1528, ptr %r1522
  br label %sc_end_601
sc_end_601:
  %r1529 = load i1, ptr %r1522
  store i1 %r1529, ptr %r1521
  br i1 %r1529, label %sc_end_603, label %sc_rhs_602
sc_rhs_602:
  %r1530 = load ptr, ptr %r17
  %r1531 = call i8 @bs_str_eq(ptr %r1530, ptr @.str_174)
  %r1532 = icmp ne i8 %r1531, 0
  store i1 %r1532, ptr %r1521
  br label %sc_end_603
sc_end_603:
  %r1533 = load i1, ptr %r1521
  store i1 %r1533, ptr %r1520
  br i1 %r1533, label %sc_end_605, label %sc_rhs_604
sc_rhs_604:
  %r1534 = load ptr, ptr %r17
  %r1535 = call i8 @bs_str_eq(ptr %r1534, ptr @.str_175)
  %r1536 = icmp ne i8 %r1535, 0
  store i1 %r1536, ptr %r1520
  br label %sc_end_605
sc_end_605:
  %r1537 = load i1, ptr %r1520
  store i64 0, ptr %r1538
  br i1 %r1537, label %if_t_606, label %if_e_607
if_t_606:
  %r1539 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1540 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1540)
  %r1541 = getelementptr inbounds i8, ptr %r1539, i64 16
  store ptr %r1540, ptr %r1541
  call void @bs_inc_rc(ptr @.str_28)
  %r1542 = getelementptr inbounds i8, ptr %r1539, i64 24
  store ptr @.str_28, ptr %r1542
  %r1543 = load ptr, ptr %r1001
  %r1544 = icmp ne ptr %r1543, %r1539
  br i1 %r1544, label %arc_d_609, label %arc_s_610
arc_d_609:
  call void @bs_dec_rc(ptr %r1543)
  br label %arc_s_610
arc_s_610:
  %r1545 = load ptr, ptr %r5
  %r1546 = icmp ne ptr %r1545, %r1539
  br i1 %r1546, label %arc_d_611, label %arc_s_612
arc_d_611:
  call void @bs_dec_rc(ptr %r1545)
  br label %arc_s_612
arc_s_612:
  ret ptr %r1539
if_e_607:
  br label %if_x_608
if_x_608:
  %r1547 = load i64, ptr %r1538
  %r1548 = inttoptr i64 %r1547 to ptr
  %r1551 = load ptr, ptr %r17
  %r1552 = call i8 @bs_str_eq(ptr %r1551, ptr @.str_176)
  %r1553 = icmp ne i8 %r1552, 0
  store i1 %r1553, ptr %r1550
  br i1 %r1553, label %sc_end_614, label %sc_rhs_613
sc_rhs_613:
  %r1554 = load ptr, ptr %r17
  %r1555 = call i8 @bs_str_eq(ptr %r1554, ptr @.str_177)
  %r1556 = icmp ne i8 %r1555, 0
  store i1 %r1556, ptr %r1550
  br label %sc_end_614
sc_end_614:
  %r1557 = load i1, ptr %r1550
  store i1 %r1557, ptr %r1549
  br i1 %r1557, label %sc_end_616, label %sc_rhs_615
sc_rhs_615:
  %r1558 = load ptr, ptr %r17
  %r1559 = call i8 @bs_str_eq(ptr %r1558, ptr @.str_157)
  %r1560 = icmp ne i8 %r1559, 0
  store i1 %r1560, ptr %r1549
  br label %sc_end_616
sc_end_616:
  %r1561 = load i1, ptr %r1549
  store i64 0, ptr %r1562
  br i1 %r1561, label %if_t_617, label %if_e_618
if_t_617:
  %r1563 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1564 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1564)
  %r1565 = getelementptr inbounds i8, ptr %r1563, i64 16
  store ptr %r1564, ptr %r1565
  call void @bs_inc_rc(ptr @.str_78)
  %r1566 = getelementptr inbounds i8, ptr %r1563, i64 24
  store ptr @.str_78, ptr %r1566
  %r1567 = load ptr, ptr %r1001
  %r1568 = icmp ne ptr %r1567, %r1563
  br i1 %r1568, label %arc_d_620, label %arc_s_621
arc_d_620:
  call void @bs_dec_rc(ptr %r1567)
  br label %arc_s_621
arc_s_621:
  %r1569 = load ptr, ptr %r5
  %r1570 = icmp ne ptr %r1569, %r1563
  br i1 %r1570, label %arc_d_622, label %arc_s_623
arc_d_622:
  call void @bs_dec_rc(ptr %r1569)
  br label %arc_s_623
arc_s_623:
  ret ptr %r1563
if_e_618:
  br label %if_x_619
if_x_619:
  %r1571 = load i64, ptr %r1562
  %r1572 = inttoptr i64 %r1571 to ptr
  %r1576 = load ptr, ptr %r17
  %r1577 = call i8 @bs_str_eq(ptr %r1576, ptr @.str_165)
  %r1578 = icmp ne i8 %r1577, 0
  store i1 %r1578, ptr %r1575
  br i1 %r1578, label %sc_end_625, label %sc_rhs_624
sc_rhs_624:
  %r1579 = load ptr, ptr %r17
  %r1580 = call i8 @bs_str_eq(ptr %r1579, ptr @.str_158)
  %r1581 = icmp ne i8 %r1580, 0
  store i1 %r1581, ptr %r1575
  br label %sc_end_625
sc_end_625:
  %r1582 = load i1, ptr %r1575
  store i1 %r1582, ptr %r1574
  br i1 %r1582, label %sc_end_627, label %sc_rhs_626
sc_rhs_626:
  %r1583 = load ptr, ptr %r17
  %r1584 = call i8 @bs_str_eq(ptr %r1583, ptr @.str_178)
  %r1585 = icmp ne i8 %r1584, 0
  store i1 %r1585, ptr %r1574
  br label %sc_end_627
sc_end_627:
  %r1586 = load i1, ptr %r1574
  store i1 %r1586, ptr %r1573
  br i1 %r1586, label %sc_end_629, label %sc_rhs_628
sc_rhs_628:
  %r1587 = load ptr, ptr %r17
  %r1588 = call i8 @bs_str_eq(ptr %r1587, ptr @.str_179)
  %r1589 = icmp ne i8 %r1588, 0
  store i1 %r1589, ptr %r1573
  br label %sc_end_629
sc_end_629:
  %r1590 = load i1, ptr %r1573
  store i64 0, ptr %r1591
  br i1 %r1590, label %if_t_630, label %if_e_631
if_t_630:
  %r1592 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1593 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1593)
  %r1594 = getelementptr inbounds i8, ptr %r1592, i64 16
  store ptr %r1593, ptr %r1594
  %r1595 = load ptr, ptr %r1001
  %r1596 = getelementptr inbounds i8, ptr %r1595, i64 24
  %r1597 = load ptr, ptr %r1596
  call void @bs_inc_rc(ptr %r1597)
  %r1598 = getelementptr inbounds i8, ptr %r1592, i64 24
  store ptr %r1597, ptr %r1598
  %r1599 = load ptr, ptr %r1001
  %r1600 = icmp ne ptr %r1599, %r1592
  br i1 %r1600, label %arc_d_633, label %arc_s_634
arc_d_633:
  call void @bs_dec_rc(ptr %r1599)
  br label %arc_s_634
arc_s_634:
  %r1601 = load ptr, ptr %r5
  %r1602 = icmp ne ptr %r1601, %r1592
  br i1 %r1602, label %arc_d_635, label %arc_s_636
arc_d_635:
  call void @bs_dec_rc(ptr %r1601)
  br label %arc_s_636
arc_s_636:
  ret ptr %r1592
if_e_631:
  br label %if_x_632
if_x_632:
  %r1603 = load i64, ptr %r1591
  %r1604 = inttoptr i64 %r1603 to ptr
  %r1605 = load ptr, ptr %r17
  %r1606 = call i8 @bs_str_eq(ptr %r1605, ptr @.str_180)
  %r1607 = icmp ne i8 %r1606, 0
  store i64 0, ptr %r1608
  br i1 %r1607, label %if_t_637, label %if_e_638
if_t_637:
  %r1609 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1610 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1610)
  %r1611 = getelementptr inbounds i8, ptr %r1609, i64 16
  store ptr %r1610, ptr %r1611
  call void @bs_inc_rc(ptr @.str_9)
  %r1612 = getelementptr inbounds i8, ptr %r1609, i64 24
  store ptr @.str_9, ptr %r1612
  %r1613 = load ptr, ptr %r1001
  %r1614 = icmp ne ptr %r1613, %r1609
  br i1 %r1614, label %arc_d_640, label %arc_s_641
arc_d_640:
  call void @bs_dec_rc(ptr %r1613)
  br label %arc_s_641
arc_s_641:
  %r1615 = load ptr, ptr %r5
  %r1616 = icmp ne ptr %r1615, %r1609
  br i1 %r1616, label %arc_d_642, label %arc_s_643
arc_d_642:
  call void @bs_dec_rc(ptr %r1615)
  br label %arc_s_643
arc_s_643:
  ret ptr %r1609
if_e_638:
  br label %if_x_639
if_x_639:
  %r1617 = load i64, ptr %r1608
  %r1618 = inttoptr i64 %r1617 to ptr
  %r1619 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1620 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1620)
  %r1621 = getelementptr inbounds i8, ptr %r1619, i64 16
  store ptr %r1620, ptr %r1621
  call void @bs_inc_rc(ptr @.str_5)
  %r1622 = getelementptr inbounds i8, ptr %r1619, i64 24
  store ptr @.str_5, ptr %r1622
  %r1623 = load ptr, ptr %r1001
  %r1624 = icmp ne ptr %r1623, %r1619
  br i1 %r1624, label %arc_d_644, label %arc_s_645
arc_d_644:
  call void @bs_dec_rc(ptr %r1623)
  br label %arc_s_645
arc_s_645:
  %r1625 = load ptr, ptr %r5
  %r1626 = icmp ne ptr %r1625, %r1619
  br i1 %r1626, label %arc_d_646, label %arc_s_647
arc_d_646:
  call void @bs_dec_rc(ptr %r1625)
  br label %arc_s_647
arc_s_647:
  ret ptr %r1619
if_e_5:
  br label %if_x_6
if_x_6:
  %r1627 = load i64, ptr %r19
  %r1628 = inttoptr i64 %r1627 to ptr
  %r1629 = ptrtoint ptr %r1628 to i64
  store i64 %r1629, ptr %r7
  br label %m_end_1
m_next_3:
  %r1630 = getelementptr inbounds i8, ptr %r6, i64 16
  %r1631 = load i64, ptr %r1630
  %r1632 = icmp eq i64 %r1631, 15
  br i1 %r1632, label %m_arm_648, label %m_next_649
m_arm_648:
  %r1633 = getelementptr inbounds i8, ptr %r6, i64 24
  %r1634 = load i64, ptr %r1633
  %r1636 = inttoptr i64 %r1634 to ptr
  store ptr %r1636, ptr %r1635
  store i64 0, ptr %r1637
  br i1 true, label %if_t_650, label %if_e_651
if_t_650:
  %r1638 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1638, ptr %r1639
  %r1640 = load ptr, ptr %r3
  %r1641 = getelementptr inbounds i8, ptr %r1640, i64 12
  %r1642 = load i32, ptr %r1641
  %r1643 = zext i32 %r1642 to i64
  %r1644 = getelementptr inbounds i8, ptr %r1640, i64 24
  %r1645 = load ptr, ptr %r1644
  store i64 0, ptr %r1646
  br label %f_c_653
f_c_653:
  %r1648 = load i64, ptr %r1646
  %r1649 = icmp slt i64 %r1648, %r1643
  br i1 %r1649, label %f_b_654, label %f_e_656
f_b_654:
  %r1650 = getelementptr inbounds i64, ptr %r1645, i64 %r1648
  %r1651 = load i64, ptr %r1650
  %r1652 = inttoptr i64 %r1651 to ptr
  store ptr %r1652, ptr %r1647
  %r1653 = load ptr, ptr %r5
  %r1654 = load ptr, ptr %r1647
  %r1655 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1653, ptr %r1654)
  store ptr %r1655, ptr %r1656
  %r1657 = load ptr, ptr %r1656
  %r1658 = getelementptr inbounds i8, ptr %r1657, i64 16
  %r1659 = load ptr, ptr %r1658
  call void @bs_inc_rc(ptr %r1659)
  store ptr %r1659, ptr %r5
  %r1660 = load ptr, ptr %r1639
  %r1661 = load ptr, ptr %r1656
  %r1662 = getelementptr inbounds i8, ptr %r1661, i64 24
  %r1663 = load ptr, ptr %r1662
  call void @bs_inc_rc(ptr %r1663)
  %r1664 = ptrtoint ptr %r1663 to i64
  %r1665 = call ptr @bs_list_push(ptr %r1660, i64 %r1664)
  store ptr %r1665, ptr %r1639
  %r1666 = load ptr, ptr %r1656
  call void @bs_dec_rc(ptr %r1666)
  br label %f_s_655
f_s_655:
  %r1667 = add i64 %r1648, 1
  store i64 %r1667, ptr %r1646
  br label %f_c_653
f_e_656:
  %r1668 = load ptr, ptr %r5
  %r1669 = getelementptr inbounds i8, ptr %r1668, i64 56
  %r1670 = load ptr, ptr %r1669
  %r1671 = load ptr, ptr %r1635
  %r1672 = call i8 @bs_map_has(ptr %r1670, ptr %r1671)
  %r1673 = icmp ne i8 %r1672, 0
  store i64 0, ptr %r1674
  br i1 %r1673, label %if_t_657, label %if_e_658
if_t_657:
  %r1675 = load ptr, ptr %r5
  %r1676 = getelementptr inbounds i8, ptr %r1675, i64 56
  %r1677 = load ptr, ptr %r1676
  %r1678 = load ptr, ptr %r1635
  %r1679 = call ptr @bs_map_get(ptr %r1677, ptr %r1678)
  %r1680 = getelementptr inbounds i8, ptr %r1679, i64 16
  %r1681 = load i64, ptr %r1680
  %r1682 = icmp eq i64 %r1681, 0
  br i1 %r1682, label %coal_fb_660, label %coal_ok_661
coal_fb_660:
  store ptr @.str_3, ptr %r1683
  br label %coal_end_662
coal_ok_661:
  %r1684 = getelementptr inbounds i8, ptr %r1679, i64 24
  %r1685 = load i64, ptr %r1684
  %r1686 = inttoptr i64 %r1685 to ptr
  store ptr %r1686, ptr %r1683
  br label %coal_end_662
coal_end_662:
  %r1687 = load ptr, ptr %r1683
  store ptr %r1687, ptr %r1688
  call void @bs_inc_rc(ptr %r1687)
  %r1689 = load ptr, ptr %r1688
  %r1690 = call i8 @bs_str_starts_with(ptr %r1689, ptr @.str_15)
  %r1691 = icmp ne i8 %r1690, 0
  store i64 0, ptr %r1692
  br i1 %r1691, label %if_t_663, label %if_e_664
if_t_663:
  %r1693 = load ptr, ptr %r1688
  %r1694 = call i8 @bs_str_contains(ptr %r1693, ptr @.str_181)
  %r1695 = icmp ne i8 %r1694, 0
  store i64 0, ptr %r1696
  br i1 %r1695, label %if_t_666, label %if_e_667
if_t_666:
  %r1697 = load ptr, ptr %r1688
  %r1698 = call i64 @bs_str_index_of(ptr %r1697, ptr @.str_181)
  store i64 %r1698, ptr %r1699
  %r1700 = load ptr, ptr %r1688
  %r1701 = load i64, ptr %r1699
  %r1702 = add i64 %r1701, 2
  %r1703 = load ptr, ptr %r1688
  %r1704 = getelementptr inbounds i8, ptr %r1703, i64 12
  %r1705 = load i32, ptr %r1704
  %r1706 = zext i32 %r1705 to i64
  %r1707 = call ptr @bs_str_slice(ptr %r1700, i64 %r1702, i64 %r1706)
  %r1708 = ptrtoint ptr %r1707 to i64
  store i64 %r1708, ptr %r1696
  br label %if_x_668
if_e_667:
  %r1709 = ptrtoint ptr @.str_5 to i64
  store i64 %r1709, ptr %r1696
  br label %if_x_668
if_x_668:
  %r1710 = load i64, ptr %r1696
  %r1711 = inttoptr i64 %r1710 to ptr
  store ptr %r1711, ptr %r1712
  call void @bs_inc_rc(ptr %r1711)
  %r1713 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1714 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1714)
  %r1715 = getelementptr inbounds i8, ptr %r1713, i64 16
  store ptr %r1714, ptr %r1715
  %r1716 = load ptr, ptr %r1712
  call void @bs_inc_rc(ptr %r1716)
  %r1717 = getelementptr inbounds i8, ptr %r1713, i64 24
  store ptr %r1716, ptr %r1717
  %r1718 = load ptr, ptr %r1712
  %r1719 = icmp ne ptr %r1718, %r1713
  br i1 %r1719, label %arc_d_669, label %arc_s_670
arc_d_669:
  call void @bs_dec_rc(ptr %r1718)
  br label %arc_s_670
arc_s_670:
  %r1720 = load ptr, ptr %r1688
  %r1721 = icmp ne ptr %r1720, %r1713
  br i1 %r1721, label %arc_d_671, label %arc_s_672
arc_d_671:
  call void @bs_dec_rc(ptr %r1720)
  br label %arc_s_672
arc_s_672:
  %r1722 = load ptr, ptr %r1639
  %r1723 = icmp ne ptr %r1722, %r1713
  br i1 %r1723, label %arc_d_673, label %arc_s_674
arc_d_673:
  call void @bs_dec_rc(ptr %r1722)
  br label %arc_s_674
arc_s_674:
  %r1724 = load ptr, ptr %r5
  %r1725 = icmp ne ptr %r1724, %r1713
  br i1 %r1725, label %arc_d_675, label %arc_s_676
arc_d_675:
  call void @bs_dec_rc(ptr %r1724)
  br label %arc_s_676
arc_s_676:
  ret ptr %r1713
if_e_664:
  br label %if_x_665
if_x_665:
  %r1726 = load i64, ptr %r1692
  %r1727 = inttoptr i64 %r1726 to ptr
  call void @bs_inc_rc(ptr %r1727)
  %r1728 = load ptr, ptr %r1688
  %r1729 = icmp ne ptr %r1728, %r1727
  br i1 %r1729, label %arc_d_677, label %arc_s_678
arc_d_677:
  call void @bs_dec_rc(ptr %r1728)
  br label %arc_s_678
arc_s_678:
  %r1730 = ptrtoint ptr %r1727 to i64
  store i64 %r1730, ptr %r1674
  br label %if_x_659
if_e_658:
  br label %if_x_659
if_x_659:
  %r1731 = load i64, ptr %r1674
  %r1732 = inttoptr i64 %r1731 to ptr
  %r1735 = load ptr, ptr %r1635
  %r1736 = call i8 @bs_str_eq(ptr %r1735, ptr @.str_38)
  %r1737 = icmp ne i8 %r1736, 0
  store i1 %r1737, ptr %r1734
  br i1 %r1737, label %sc_end_680, label %sc_rhs_679
sc_rhs_679:
  %r1738 = load ptr, ptr %r1635
  %r1739 = call i8 @bs_str_eq(ptr %r1738, ptr @.str_180)
  %r1740 = icmp ne i8 %r1739, 0
  store i1 %r1740, ptr %r1734
  br label %sc_end_680
sc_end_680:
  %r1741 = load i1, ptr %r1734
  store i1 %r1741, ptr %r1733
  br i1 %r1741, label %sc_end_682, label %sc_rhs_681
sc_rhs_681:
  %r1742 = load ptr, ptr %r1635
  %r1743 = call i8 @bs_str_eq(ptr %r1742, ptr @.str_179)
  %r1744 = icmp ne i8 %r1743, 0
  store i1 %r1744, ptr %r1733
  br label %sc_end_682
sc_end_682:
  %r1745 = load i1, ptr %r1733
  store i64 0, ptr %r1746
  br i1 %r1745, label %if_t_683, label %if_e_684
if_t_683:
  %r1747 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1748 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1748)
  %r1749 = getelementptr inbounds i8, ptr %r1747, i64 16
  store ptr %r1748, ptr %r1749
  call void @bs_inc_rc(ptr @.str_5)
  %r1750 = getelementptr inbounds i8, ptr %r1747, i64 24
  store ptr @.str_5, ptr %r1750
  %r1751 = load ptr, ptr %r1639
  %r1752 = icmp ne ptr %r1751, %r1747
  br i1 %r1752, label %arc_d_686, label %arc_s_687
arc_d_686:
  call void @bs_dec_rc(ptr %r1751)
  br label %arc_s_687
arc_s_687:
  %r1753 = load ptr, ptr %r5
  %r1754 = icmp ne ptr %r1753, %r1747
  br i1 %r1754, label %arc_d_688, label %arc_s_689
arc_d_688:
  call void @bs_dec_rc(ptr %r1753)
  br label %arc_s_689
arc_s_689:
  ret ptr %r1747
if_e_684:
  br label %if_x_685
if_x_685:
  %r1755 = load i64, ptr %r1746
  %r1756 = inttoptr i64 %r1755 to ptr
  %r1757 = load ptr, ptr %r5
  %r1758 = getelementptr inbounds i8, ptr %r1757, i64 96
  %r1759 = load ptr, ptr %r1758
  %r1760 = load ptr, ptr %r1635
  %r1761 = call i8 @bs_map_has(ptr %r1759, ptr %r1760)
  %r1762 = icmp ne i8 %r1761, 0
  store i64 0, ptr %r1763
  br i1 %r1762, label %if_t_690, label %if_e_691
if_t_690:
  %r1764 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1765 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1765)
  %r1766 = getelementptr inbounds i8, ptr %r1764, i64 16
  store ptr %r1765, ptr %r1766
  %r1767 = load ptr, ptr %r5
  %r1768 = getelementptr inbounds i8, ptr %r1767, i64 96
  %r1769 = load ptr, ptr %r1768
  %r1770 = load ptr, ptr %r1635
  %r1771 = call ptr @bs_map_get(ptr %r1769, ptr %r1770)
  %r1772 = getelementptr inbounds i8, ptr %r1771, i64 16
  %r1773 = load i64, ptr %r1772
  %r1774 = icmp eq i64 %r1773, 0
  br i1 %r1774, label %coal_fb_693, label %coal_ok_694
coal_fb_693:
  store ptr @.str_5, ptr %r1775
  br label %coal_end_695
coal_ok_694:
  %r1776 = getelementptr inbounds i8, ptr %r1771, i64 24
  %r1777 = load i64, ptr %r1776
  %r1778 = inttoptr i64 %r1777 to ptr
  store ptr %r1778, ptr %r1775
  br label %coal_end_695
coal_end_695:
  %r1779 = load ptr, ptr %r1775
  call void @bs_inc_rc(ptr %r1779)
  %r1780 = getelementptr inbounds i8, ptr %r1764, i64 24
  store ptr %r1779, ptr %r1780
  %r1781 = load ptr, ptr %r1639
  %r1782 = icmp ne ptr %r1781, %r1764
  br i1 %r1782, label %arc_d_696, label %arc_s_697
arc_d_696:
  call void @bs_dec_rc(ptr %r1781)
  br label %arc_s_697
arc_s_697:
  %r1783 = load ptr, ptr %r5
  %r1784 = icmp ne ptr %r1783, %r1764
  br i1 %r1784, label %arc_d_698, label %arc_s_699
arc_d_698:
  call void @bs_dec_rc(ptr %r1783)
  br label %arc_s_699
arc_s_699:
  ret ptr %r1764
if_e_691:
  br label %if_x_692
if_x_692:
  %r1785 = load i64, ptr %r1763
  %r1786 = inttoptr i64 %r1785 to ptr
  %r1787 = load ptr, ptr %r5
  %r1788 = getelementptr inbounds i8, ptr %r1787, i64 72
  %r1789 = load ptr, ptr %r1788
  %r1790 = load ptr, ptr %r1635
  %r1791 = call i8 @bs_map_has(ptr %r1789, ptr %r1790)
  %r1792 = icmp ne i8 %r1791, 0
  store i64 0, ptr %r1793
  br i1 %r1792, label %if_t_700, label %if_e_701
if_t_700:
  %r1794 = load ptr, ptr %r5
  %r1795 = getelementptr inbounds i8, ptr %r1794, i64 72
  %r1796 = load ptr, ptr %r1795
  %r1797 = load ptr, ptr %r1635
  %r1798 = call ptr @bs_map_get(ptr %r1796, ptr %r1797)
  %r1799 = getelementptr inbounds i8, ptr %r1798, i64 16
  %r1800 = load i64, ptr %r1799
  %r1801 = icmp eq i64 %r1800, 0
  br i1 %r1801, label %coal_fb_703, label %coal_ok_704
coal_fb_703:
  %r1803 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1803, ptr %r1802
  br label %coal_end_705
coal_ok_704:
  %r1804 = getelementptr inbounds i8, ptr %r1798, i64 24
  %r1805 = load i64, ptr %r1804
  %r1806 = inttoptr i64 %r1805 to ptr
  store ptr %r1806, ptr %r1802
  br label %coal_end_705
coal_end_705:
  %r1807 = load ptr, ptr %r1802
  store ptr %r1807, ptr %r1808
  call void @bs_inc_rc(ptr %r1807)
  %r1809 = load ptr, ptr %r3
  %r1810 = getelementptr inbounds i8, ptr %r1809, i64 12
  %r1811 = load i32, ptr %r1810
  %r1812 = zext i32 %r1811 to i64
  %r1813 = load ptr, ptr %r1808
  %r1814 = getelementptr inbounds i8, ptr %r1813, i64 12
  %r1815 = load i32, ptr %r1814
  %r1816 = zext i32 %r1815 to i64
  %r1817 = icmp ne i64 %r1812, %r1816
  store i64 0, ptr %r1818
  br i1 %r1817, label %if_t_706, label %if_e_707
if_t_706:
  %r1819 = load ptr, ptr %r1808
  %r1820 = getelementptr inbounds i8, ptr %r1819, i64 12
  %r1821 = load i32, ptr %r1820
  %r1822 = zext i32 %r1821 to i64
  store i64 %r1822, ptr %r1823
  %r1824 = load ptr, ptr %r3
  %r1825 = getelementptr inbounds i8, ptr %r1824, i64 12
  %r1826 = load i32, ptr %r1825
  %r1827 = zext i32 %r1826 to i64
  store i64 %r1827, ptr %r1828
  %r1829 = load ptr, ptr %r5
  %r1830 = load ptr, ptr %r5
  %r1831 = getelementptr inbounds i8, ptr %r1830, i64 16
  %r1832 = load ptr, ptr %r1831
  %r1833 = call ptr @bs_str_concat(ptr @.str_182, ptr %r1832)
  %r1834 = call ptr @bs_str_concat(ptr %r1833, ptr @.str_49)
  %r1835 = load ptr, ptr %r5
  %r1836 = getelementptr inbounds i8, ptr %r1835, i64 24
  %r1837 = load ptr, ptr %r1836
  %r1838 = call ptr @bs_str_concat(ptr %r1834, ptr %r1837)
  %r1839 = call ptr @bs_str_concat(ptr %r1838, ptr @.str_183)
  %r1840 = load ptr, ptr %r1635
  %r1841 = call ptr @bs_str_concat(ptr %r1839, ptr %r1840)
  %r1842 = call ptr @bs_str_concat(ptr %r1841, ptr @.str_184)
  %r1843 = load i64, ptr %r1823
  %r1844 = call ptr @bs_int_to_str(i64 %r1843)
  %r1845 = call ptr @bs_str_concat(ptr %r1842, ptr %r1844)
  %r1846 = call ptr @bs_str_concat(ptr %r1845, ptr @.str_185)
  %r1847 = load i64, ptr %r1828
  %r1848 = call ptr @bs_int_to_str(i64 %r1847)
  %r1849 = call ptr @bs_str_concat(ptr %r1846, ptr %r1848)
  %r1850 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1829, ptr %r1849)
  store ptr %r1850, ptr %r5
  store i64 0, ptr %r1818
  br label %if_x_708
if_e_707:
  store i64 0, ptr %r1851
  br label %w_c_709
w_c_709:
  %r1852 = load i64, ptr %r1851
  %r1853 = load ptr, ptr %r1808
  %r1854 = getelementptr inbounds i8, ptr %r1853, i64 12
  %r1855 = load i32, ptr %r1854
  %r1856 = zext i32 %r1855 to i64
  %r1857 = icmp slt i64 %r1852, %r1856
  br i1 %r1857, label %w_b_710, label %w_e_711
w_b_710:
  %r1858 = load ptr, ptr %r1808
  %r1859 = load i64, ptr %r1851
  %r1860 = getelementptr inbounds i8, ptr %r1858, i64 24
  %r1861 = load ptr, ptr %r1860
  %r1862 = getelementptr inbounds i64, ptr %r1861, i64 %r1859
  %r1863 = load i64, ptr %r1862
  %r1864 = inttoptr i64 %r1863 to ptr
  %r1865 = getelementptr inbounds i8, ptr %r1864, i64 24
  %r1866 = load ptr, ptr %r1865
  %r1867 = load ptr, ptr %r1639
  %r1868 = load i64, ptr %r1851
  %r1869 = getelementptr inbounds i8, ptr %r1867, i64 24
  %r1870 = load ptr, ptr %r1869
  %r1871 = getelementptr inbounds i64, ptr %r1870, i64 %r1868
  %r1872 = load i64, ptr %r1871
  %r1873 = inttoptr i64 %r1872 to ptr
  %r1874 = call i1 @bs_fn_core_check_bs_types_compatible(ptr %r1866, ptr %r1873)
  %r1876 = xor i1 %r1874, true
  store i64 0, ptr %r1877
  br i1 %r1876, label %if_t_712, label %if_e_713
if_t_712:
  %r1878 = load ptr, ptr %r1808
  %r1879 = load i64, ptr %r1851
  %r1880 = getelementptr inbounds i8, ptr %r1878, i64 24
  %r1881 = load ptr, ptr %r1880
  %r1882 = getelementptr inbounds i64, ptr %r1881, i64 %r1879
  %r1883 = load i64, ptr %r1882
  %r1884 = inttoptr i64 %r1883 to ptr
  %r1885 = getelementptr inbounds i8, ptr %r1884, i64 16
  %r1886 = load ptr, ptr %r1885
  store ptr %r1886, ptr %r1887
  call void @bs_inc_rc(ptr %r1886)
  %r1888 = load ptr, ptr %r1808
  %r1889 = load i64, ptr %r1851
  %r1890 = getelementptr inbounds i8, ptr %r1888, i64 24
  %r1891 = load ptr, ptr %r1890
  %r1892 = getelementptr inbounds i64, ptr %r1891, i64 %r1889
  %r1893 = load i64, ptr %r1892
  %r1894 = inttoptr i64 %r1893 to ptr
  %r1895 = getelementptr inbounds i8, ptr %r1894, i64 24
  %r1896 = load ptr, ptr %r1895
  store ptr %r1896, ptr %r1897
  call void @bs_inc_rc(ptr %r1896)
  %r1898 = load ptr, ptr %r1639
  %r1899 = load i64, ptr %r1851
  %r1900 = getelementptr inbounds i8, ptr %r1898, i64 24
  %r1901 = load ptr, ptr %r1900
  %r1902 = getelementptr inbounds i64, ptr %r1901, i64 %r1899
  %r1903 = load i64, ptr %r1902
  %r1904 = inttoptr i64 %r1903 to ptr
  store ptr %r1904, ptr %r1905
  call void @bs_inc_rc(ptr %r1904)
  %r1906 = load ptr, ptr %r5
  %r1907 = load ptr, ptr %r5
  %r1908 = getelementptr inbounds i8, ptr %r1907, i64 16
  %r1909 = load ptr, ptr %r1908
  %r1910 = call ptr @bs_str_concat(ptr @.str_186, ptr %r1909)
  %r1911 = call ptr @bs_str_concat(ptr %r1910, ptr @.str_49)
  %r1912 = load ptr, ptr %r5
  %r1913 = getelementptr inbounds i8, ptr %r1912, i64 24
  %r1914 = load ptr, ptr %r1913
  %r1915 = call ptr @bs_str_concat(ptr %r1911, ptr %r1914)
  %r1916 = call ptr @bs_str_concat(ptr %r1915, ptr @.str_187)
  %r1917 = load ptr, ptr %r1887
  %r1918 = call ptr @bs_str_concat(ptr %r1916, ptr %r1917)
  %r1919 = call ptr @bs_str_concat(ptr %r1918, ptr @.str_188)
  %r1920 = load ptr, ptr %r1635
  %r1921 = call ptr @bs_str_concat(ptr %r1919, ptr %r1920)
  %r1922 = call ptr @bs_str_concat(ptr %r1921, ptr @.str_189)
  %r1923 = load ptr, ptr %r1897
  %r1924 = call ptr @bs_str_concat(ptr %r1922, ptr %r1923)
  %r1925 = call ptr @bs_str_concat(ptr %r1924, ptr @.str_190)
  %r1926 = load ptr, ptr %r1905
  %r1927 = call ptr @bs_str_concat(ptr %r1925, ptr %r1926)
  %r1928 = call ptr @bs_str_concat(ptr %r1927, ptr @.str_52)
  %r1929 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1906, ptr %r1928)
  store ptr %r1929, ptr %r5
  %r1930 = load ptr, ptr %r1905
  call void @bs_dec_rc(ptr %r1930)
  %r1931 = load ptr, ptr %r1897
  call void @bs_dec_rc(ptr %r1931)
  %r1932 = load ptr, ptr %r1887
  call void @bs_dec_rc(ptr %r1932)
  store i64 0, ptr %r1877
  br label %if_x_714
if_e_713:
  br label %if_x_714
if_x_714:
  %r1933 = load i64, ptr %r1877
  %r1934 = load i64, ptr %r1851
  %r1935 = add i64 %r1934, 1
  store i64 %r1935, ptr %r1851
  br label %w_c_709
w_e_711:
  store i64 0, ptr %r1818
  br label %if_x_708
if_x_708:
  %r1936 = load i64, ptr %r1818
  %r1937 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1938 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1938)
  %r1939 = getelementptr inbounds i8, ptr %r1937, i64 16
  store ptr %r1938, ptr %r1939
  %r1940 = load ptr, ptr %r5
  %r1941 = getelementptr inbounds i8, ptr %r1940, i64 80
  %r1942 = load ptr, ptr %r1941
  %r1943 = load ptr, ptr %r1635
  %r1944 = call ptr @bs_map_get(ptr %r1942, ptr %r1943)
  %r1945 = getelementptr inbounds i8, ptr %r1944, i64 16
  %r1946 = load i64, ptr %r1945
  %r1947 = icmp eq i64 %r1946, 0
  br i1 %r1947, label %coal_fb_715, label %coal_ok_716
coal_fb_715:
  store ptr @.str_5, ptr %r1948
  br label %coal_end_717
coal_ok_716:
  %r1949 = getelementptr inbounds i8, ptr %r1944, i64 24
  %r1950 = load i64, ptr %r1949
  %r1951 = inttoptr i64 %r1950 to ptr
  store ptr %r1951, ptr %r1948
  br label %coal_end_717
coal_end_717:
  %r1952 = load ptr, ptr %r1948
  call void @bs_inc_rc(ptr %r1952)
  %r1953 = getelementptr inbounds i8, ptr %r1937, i64 24
  store ptr %r1952, ptr %r1953
  %r1954 = load ptr, ptr %r1808
  %r1955 = icmp ne ptr %r1954, %r1937
  br i1 %r1955, label %arc_d_718, label %arc_s_719
arc_d_718:
  call void @bs_dec_rc(ptr %r1954)
  br label %arc_s_719
arc_s_719:
  %r1956 = load ptr, ptr %r1639
  %r1957 = icmp ne ptr %r1956, %r1937
  br i1 %r1957, label %arc_d_720, label %arc_s_721
arc_d_720:
  call void @bs_dec_rc(ptr %r1956)
  br label %arc_s_721
arc_s_721:
  %r1958 = load ptr, ptr %r5
  %r1959 = icmp ne ptr %r1958, %r1937
  br i1 %r1959, label %arc_d_722, label %arc_s_723
arc_d_722:
  call void @bs_dec_rc(ptr %r1958)
  br label %arc_s_723
arc_s_723:
  ret ptr %r1937
if_e_701:
  br label %if_x_702
if_x_702:
  %r1960 = load i64, ptr %r1793
  %r1961 = inttoptr i64 %r1960 to ptr
  %r1962 = load ptr, ptr %r1635
  %r1963 = load ptr, ptr %r5
  %r1964 = getelementptr inbounds i8, ptr %r1963, i64 80
  %r1965 = load ptr, ptr %r1964
  %r1966 = call ptr @bs_map_keys(ptr %r1965)
  %r1967 = call ptr @bs_fn_core_check_bs_suggest_similar(ptr %r1962, ptr %r1966)
  store ptr %r1967, ptr %r1968
  %r1969 = load ptr, ptr %r5
  %r1970 = load ptr, ptr %r5
  %r1971 = getelementptr inbounds i8, ptr %r1970, i64 16
  %r1972 = load ptr, ptr %r1971
  %r1973 = call ptr @bs_str_concat(ptr @.str_191, ptr %r1972)
  %r1974 = call ptr @bs_str_concat(ptr %r1973, ptr @.str_49)
  %r1975 = load ptr, ptr %r5
  %r1976 = getelementptr inbounds i8, ptr %r1975, i64 24
  %r1977 = load ptr, ptr %r1976
  %r1978 = call ptr @bs_str_concat(ptr %r1974, ptr %r1977)
  %r1979 = call ptr @bs_str_concat(ptr %r1978, ptr @.str_192)
  %r1980 = load ptr, ptr %r1635
  %r1981 = call ptr @bs_str_concat(ptr %r1979, ptr %r1980)
  %r1982 = call ptr @bs_str_concat(ptr %r1981, ptr @.str_52)
  %r1983 = load ptr, ptr %r1968
  %r1984 = call ptr @bs_str_concat(ptr %r1982, ptr %r1983)
  %r1985 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1969, ptr %r1984)
  store ptr %r1985, ptr %r5
  %r1986 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1987 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1987)
  %r1988 = getelementptr inbounds i8, ptr %r1986, i64 16
  store ptr %r1987, ptr %r1988
  call void @bs_inc_rc(ptr @.str_5)
  %r1989 = getelementptr inbounds i8, ptr %r1986, i64 24
  store ptr @.str_5, ptr %r1989
  %r1990 = load ptr, ptr %r1968
  %r1991 = icmp ne ptr %r1990, %r1986
  br i1 %r1991, label %arc_d_724, label %arc_s_725
arc_d_724:
  call void @bs_dec_rc(ptr %r1990)
  br label %arc_s_725
arc_s_725:
  %r1992 = load ptr, ptr %r1639
  %r1993 = icmp ne ptr %r1992, %r1986
  br i1 %r1993, label %arc_d_726, label %arc_s_727
arc_d_726:
  call void @bs_dec_rc(ptr %r1992)
  br label %arc_s_727
arc_s_727:
  %r1994 = ptrtoint ptr %r1986 to i64
  store i64 %r1994, ptr %r1637
  br label %if_x_652
if_e_651:
  br label %if_x_652
if_x_652:
  %r1995 = load i64, ptr %r1637
  %r1996 = inttoptr i64 %r1995 to ptr
  %r1997 = ptrtoint ptr %r1996 to i64
  store i64 %r1997, ptr %r7
  br label %m_end_1
m_next_649:
  store i64 0, ptr %r1998
  br i1 true, label %if_t_728, label %if_e_729
if_t_728:
  %r1999 = load ptr, ptr %r3
  %r2000 = getelementptr inbounds i8, ptr %r1999, i64 12
  %r2001 = load i32, ptr %r2000
  %r2002 = zext i32 %r2001 to i64
  %r2003 = getelementptr inbounds i8, ptr %r1999, i64 24
  %r2004 = load ptr, ptr %r2003
  store i64 0, ptr %r2005
  br label %f_c_731
f_c_731:
  %r2007 = load i64, ptr %r2005
  %r2008 = icmp slt i64 %r2007, %r2002
  br i1 %r2008, label %f_b_732, label %f_e_734
f_b_732:
  %r2009 = getelementptr inbounds i64, ptr %r2004, i64 %r2007
  %r2010 = load i64, ptr %r2009
  %r2011 = inttoptr i64 %r2010 to ptr
  store ptr %r2011, ptr %r2006
  %r2012 = load ptr, ptr %r5
  %r2013 = load ptr, ptr %r2006
  %r2014 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r2012, ptr %r2013)
  store ptr %r2014, ptr %r2015
  %r2016 = load ptr, ptr %r2015
  %r2017 = getelementptr inbounds i8, ptr %r2016, i64 16
  %r2018 = load ptr, ptr %r2017
  call void @bs_inc_rc(ptr %r2018)
  store ptr %r2018, ptr %r5
  %r2019 = load ptr, ptr %r2015
  call void @bs_dec_rc(ptr %r2019)
  br label %f_s_733
f_s_733:
  %r2020 = add i64 %r2007, 1
  store i64 %r2020, ptr %r2005
  br label %f_c_731
f_e_734:
  %r2021 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r2022 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2022)
  %r2023 = getelementptr inbounds i8, ptr %r2021, i64 16
  store ptr %r2022, ptr %r2023
  call void @bs_inc_rc(ptr @.str_5)
  %r2024 = getelementptr inbounds i8, ptr %r2021, i64 24
  store ptr @.str_5, ptr %r2024
  %r2025 = ptrtoint ptr %r2021 to i64
  store i64 %r2025, ptr %r1998
  br label %if_x_730
if_e_729:
  br label %if_x_730
if_x_730:
  %r2026 = load i64, ptr %r1998
  %r2027 = inttoptr i64 %r2026 to ptr
  %r2028 = ptrtoint ptr %r2027 to i64
  store i64 %r2028, ptr %r7
  br label %m_end_1
m_end_1:
  %r2029 = load i64, ptr %r7
  %r2030 = inttoptr i64 %r2029 to ptr
  call void @bs_inc_rc(ptr %r2030)
  %r2031 = load ptr, ptr %r5
  %r2032 = icmp ne ptr %r2031, %r2030
  br i1 %r2032, label %arc_d_735, label %arc_s_736
arc_d_735:
  call void @bs_dec_rc(ptr %r2031)
  br label %arc_s_736
arc_s_736:
  ret ptr %r2030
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
  %r52 = call ptr @bs_str_concat(ptr @.str_193, ptr %r51)
  %r53 = call ptr @bs_str_concat(ptr %r52, ptr @.str_49)
  %r54 = load ptr, ptr %r4
  %r55 = getelementptr inbounds i8, ptr %r54, i64 24
  %r56 = load ptr, ptr %r55
  %r57 = call ptr @bs_str_concat(ptr %r53, ptr %r56)
  %r58 = call ptr @bs_str_concat(ptr %r57, ptr @.str_194)
  %r59 = load ptr, ptr %r16
  %r60 = call ptr @bs_str_concat(ptr %r58, ptr %r59)
  %r61 = call ptr @bs_str_concat(ptr %r60, ptr @.str_195)
  %r62 = load ptr, ptr %r20
  %r63 = call ptr @bs_str_concat(ptr %r61, ptr %r62)
  %r64 = call ptr @bs_str_concat(ptr %r63, ptr @.str_196)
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
  %r87 = call ptr @bs_record_reuse(ptr %r86, i64 13)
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
  %r99 = call ptr @bs_record_reuse(ptr %r98, i64 13)
  %r100 = load ptr, ptr %r4
  %r101 = getelementptr inbounds i8, ptr %r100, i64 64
  %r102 = load ptr, ptr %r101
  %r103 = load ptr, ptr %r16
  call void @bs_inc_rc(ptr @.str_197)
  %r104 = ptrtoint ptr @.str_197 to i64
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
  %r160 = call ptr @bs_str_concat(ptr @.str_198, ptr %r159)
  %r161 = call ptr @bs_str_concat(ptr %r160, ptr @.str_49)
  %r162 = load ptr, ptr %r4
  %r163 = getelementptr inbounds i8, ptr %r162, i64 24
  %r164 = load ptr, ptr %r163
  %r165 = call ptr @bs_str_concat(ptr %r161, ptr %r164)
  %r166 = call ptr @bs_str_concat(ptr %r165, ptr @.str_199)
  %r167 = load ptr, ptr %r125
  %r168 = call ptr @bs_str_concat(ptr %r166, ptr %r167)
  %r169 = call ptr @bs_str_concat(ptr %r168, ptr @.str_200)
  %r170 = load ptr, ptr %r125
  %r171 = call ptr @bs_str_concat(ptr %r169, ptr %r170)
  %r172 = call ptr @bs_str_concat(ptr %r171, ptr @.str_201)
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
  %r230 = call ptr @bs_str_concat(ptr @.str_202, ptr %r229)
  %r231 = call ptr @bs_str_concat(ptr %r230, ptr @.str_49)
  %r232 = load ptr, ptr %r4
  %r233 = getelementptr inbounds i8, ptr %r232, i64 24
  %r234 = load ptr, ptr %r233
  %r235 = call ptr @bs_str_concat(ptr %r231, ptr %r234)
  %r236 = call ptr @bs_str_concat(ptr %r235, ptr @.str_203)
  %r237 = load ptr, ptr %r4
  %r238 = getelementptr inbounds i8, ptr %r237, i64 48
  %r239 = load ptr, ptr %r238
  %r240 = call ptr @bs_str_concat(ptr %r236, ptr %r239)
  %r241 = call ptr @bs_str_concat(ptr %r240, ptr @.str_190)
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
  %r338 = call ptr @bs_record_reuse(ptr %r337, i64 13)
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
  %r354 = call ptr @bs_record_reuse(ptr %r353, i64 13)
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
  %r40 = alloca i64
  %r41 = alloca ptr
  %r52 = alloca i64
  %r58 = alloca ptr
  %r68 = alloca i64
  %r86 = alloca i64
  %r87 = alloca ptr
  %r98 = alloca i64
  %r122 = alloca i64
  %r123 = alloca ptr
  %r147 = alloca i64
  %r148 = alloca ptr
  %r155 = alloca ptr
  %r164 = alloca i64
  %r165 = alloca ptr
  %r217 = alloca i64
  %r218 = alloca ptr
  %r227 = alloca i64
  %r256 = alloca i64
  %r257 = alloca ptr
  %r263 = alloca i1
  %r274 = alloca i64
  %r292 = alloca i64
  %r320 = alloca i64
  %r321 = alloca ptr
  %r333 = alloca i64
  %r338 = alloca i64
  %r347 = alloca i64
  %r348 = alloca ptr
  %r360 = alloca i64
  %r378 = alloca ptr
  %r380 = alloca ptr
  %r389 = alloca i64
  %r390 = alloca ptr
  %r423 = alloca i64
  %r424 = alloca ptr
  %r457 = alloca i64
  %r458 = alloca ptr
  %r465 = alloca ptr
  %r474 = alloca i64
  %r475 = alloca ptr
  %r528 = alloca ptr
  %r534 = alloca ptr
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
  call void @bs_inc_rc(ptr @.str_150)
  %r11 = ptrtoint ptr @.str_150 to i64
  %r12 = call ptr @bs_map_set(ptr %r10, ptr @.str_204, i64 %r11)
  call void @bs_inc_rc(ptr @.str_150)
  %r13 = ptrtoint ptr @.str_150 to i64
  %r14 = call ptr @bs_map_set(ptr %r12, ptr @.str_205, i64 %r13)
  call void @bs_inc_rc(ptr @.str_207)
  %r15 = ptrtoint ptr @.str_207 to i64
  %r16 = call ptr @bs_map_set(ptr %r14, ptr @.str_206, i64 %r15)
  call void @bs_inc_rc(ptr @.str_207)
  %r17 = ptrtoint ptr @.str_207 to i64
  %r18 = call ptr @bs_map_set(ptr %r16, ptr @.str_208, i64 %r17)
  call void @bs_inc_rc(ptr @.str_150)
  %r19 = ptrtoint ptr @.str_150 to i64
  %r20 = call ptr @bs_map_set(ptr %r18, ptr @.str_209, i64 %r19)
  call void @bs_inc_rc(ptr @.str_150)
  %r21 = ptrtoint ptr @.str_150 to i64
  %r22 = call ptr @bs_map_set(ptr %r20, ptr @.str_210, i64 %r21)
  call void @bs_inc_rc(ptr @.str_207)
  %r23 = ptrtoint ptr @.str_207 to i64
  %r24 = call ptr @bs_map_set(ptr %r22, ptr @.str_211, i64 %r23)
  call void @bs_inc_rc(ptr @.str_207)
  %r25 = ptrtoint ptr @.str_207 to i64
  %r26 = call ptr @bs_map_set(ptr %r24, ptr @.str_212, i64 %r25)
  store ptr %r26, ptr %r27
  %r28 = call ptr @bs_map_new()
  store ptr %r28, ptr %r29
  %r30 = call ptr @bs_map_new()
  store ptr %r30, ptr %r31
  %r32 = call ptr @bs_map_new()
  store ptr %r32, ptr %r33
  %r34 = load ptr, ptr %r2
  %r35 = getelementptr inbounds i8, ptr %r34, i64 12
  %r36 = load i32, ptr %r35
  %r37 = zext i32 %r36 to i64
  %r38 = getelementptr inbounds i8, ptr %r34, i64 24
  %r39 = load ptr, ptr %r38
  store i64 0, ptr %r40
  br label %f_c_1
f_c_1:
  %r42 = load i64, ptr %r40
  %r43 = icmp slt i64 %r42, %r37
  br i1 %r43, label %f_b_2, label %f_e_4
f_b_2:
  %r44 = getelementptr inbounds i64, ptr %r39, i64 %r42
  %r45 = load i64, ptr %r44
  %r46 = inttoptr i64 %r45 to ptr
  store ptr %r46, ptr %r41
  %r47 = load ptr, ptr %r41
  %r48 = getelementptr inbounds i8, ptr %r47, i64 24
  %r49 = load i1, ptr %r48
  %r51 = xor i1 %r49, true
  store i64 0, ptr %r52
  br i1 %r51, label %if_t_5, label %if_e_6
if_t_5:
  %r53 = load ptr, ptr %r41
  %r54 = getelementptr inbounds i8, ptr %r53, i64 16
  %r55 = load ptr, ptr %r54
  %r56 = call ptr @bs_str_replace(ptr %r55, ptr @.str_213, ptr @.str_3)
  %r57 = call ptr @bs_str_replace(ptr %r56, ptr @.str_214, ptr @.str_47)
  store ptr %r57, ptr %r58
  %r59 = load ptr, ptr %r7
  %r60 = load ptr, ptr %r58
  call void @bs_inc_rc(ptr @.str_197)
  %r61 = ptrtoint ptr @.str_197 to i64
  %r62 = call ptr @bs_map_set_mut(ptr %r59, ptr %r60, i64 %r61)
  store ptr %r62, ptr %r7
  %r63 = load ptr, ptr %r41
  %r64 = getelementptr inbounds i8, ptr %r63, i64 16
  %r65 = load ptr, ptr %r64
  %r66 = call i8 @bs_str_starts_with(ptr %r65, ptr @.str_215)
  %r67 = icmp ne i8 %r66, 0
  store i64 0, ptr %r68
  br i1 %r67, label %if_t_8, label %if_e_9
if_t_8:
  %r69 = load ptr, ptr %r5
  %r70 = load ptr, ptr %r41
  %r71 = getelementptr inbounds i8, ptr %r70, i64 16
  %r72 = load ptr, ptr %r71
  %r73 = call ptr @bs_str_concat(ptr @.str_216, ptr %r72)
  %r74 = call ptr @bs_str_concat(ptr %r73, ptr @.str_217)
  call void @bs_inc_rc(ptr %r74)
  %r75 = ptrtoint ptr %r74 to i64
  %r76 = call ptr @bs_list_push(ptr %r69, i64 %r75)
  store ptr %r76, ptr %r5
  store i64 0, ptr %r68
  br label %if_x_10
if_e_9:
  br label %if_x_10
if_x_10:
  %r77 = load i64, ptr %r68
  %r78 = load ptr, ptr %r41
  %r79 = getelementptr inbounds i8, ptr %r78, i64 32
  %r80 = load ptr, ptr %r79
  %r81 = getelementptr inbounds i8, ptr %r80, i64 12
  %r82 = load i32, ptr %r81
  %r83 = zext i32 %r82 to i64
  %r84 = getelementptr inbounds i8, ptr %r80, i64 24
  %r85 = load ptr, ptr %r84
  store i64 0, ptr %r86
  br label %f_c_11
f_c_11:
  %r88 = load i64, ptr %r86
  %r89 = icmp slt i64 %r88, %r83
  br i1 %r89, label %f_b_12, label %f_e_14
f_b_12:
  %r90 = getelementptr inbounds i64, ptr %r85, i64 %r88
  %r91 = load i64, ptr %r90
  %r92 = inttoptr i64 %r91 to ptr
  store ptr %r92, ptr %r87
  %r93 = load ptr, ptr %r1
  %r94 = load ptr, ptr %r87
  %r95 = call i1 @bs_fn_core_manifest_bs_manifest_allows(ptr %r93, ptr %r94)
  %r97 = xor i1 %r95, true
  store i64 0, ptr %r98
  br i1 %r97, label %if_t_15, label %if_e_16
if_t_15:
  %r99 = load ptr, ptr %r5
  %r100 = load ptr, ptr %r41
  %r101 = getelementptr inbounds i8, ptr %r100, i64 16
  %r102 = load ptr, ptr %r101
  %r103 = call ptr @bs_str_concat(ptr @.str_218, ptr %r102)
  %r104 = call ptr @bs_str_concat(ptr %r103, ptr @.str_219)
  %r105 = load ptr, ptr %r87
  %r106 = call ptr @bs_str_concat(ptr %r104, ptr %r105)
  %r107 = call ptr @bs_str_concat(ptr %r106, ptr @.str_220)
  call void @bs_inc_rc(ptr %r107)
  %r108 = ptrtoint ptr %r107 to i64
  %r109 = call ptr @bs_list_push(ptr %r99, i64 %r108)
  store ptr %r109, ptr %r5
  store i64 0, ptr %r98
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r110 = load i64, ptr %r98
  br label %f_s_13
f_s_13:
  %r111 = add i64 %r88, 1
  store i64 %r111, ptr %r86
  br label %f_c_11
f_e_14:
  %r112 = load ptr, ptr %r58
  call void @bs_dec_rc(ptr %r112)
  store i64 0, ptr %r52
  br label %if_x_7
if_e_6:
  br label %if_x_7
if_x_7:
  %r113 = load i64, ptr %r52
  %r114 = load ptr, ptr %r41
  %r115 = getelementptr inbounds i8, ptr %r114, i64 48
  %r116 = load ptr, ptr %r115
  %r117 = getelementptr inbounds i8, ptr %r116, i64 12
  %r118 = load i32, ptr %r117
  %r119 = zext i32 %r118 to i64
  %r120 = getelementptr inbounds i8, ptr %r116, i64 24
  %r121 = load ptr, ptr %r120
  store i64 0, ptr %r122
  br label %f_c_18
f_c_18:
  %r124 = load i64, ptr %r122
  %r125 = icmp slt i64 %r124, %r119
  br i1 %r125, label %f_b_19, label %f_e_21
f_b_19:
  %r126 = getelementptr inbounds i64, ptr %r121, i64 %r124
  %r127 = load i64, ptr %r126
  %r128 = inttoptr i64 %r127 to ptr
  store ptr %r128, ptr %r123
  %r129 = load ptr, ptr %r9
  %r130 = load ptr, ptr %r123
  %r131 = getelementptr inbounds i8, ptr %r130, i64 24
  %r132 = load ptr, ptr %r131
  %r133 = load ptr, ptr %r123
  %r134 = getelementptr inbounds i8, ptr %r133, i64 40
  %r135 = load ptr, ptr %r134
  call void @bs_inc_rc(ptr %r135)
  %r136 = ptrtoint ptr %r135 to i64
  %r137 = call ptr @bs_map_set_mut(ptr %r129, ptr %r132, i64 %r136)
  store ptr %r137, ptr %r9
  br label %f_s_20
f_s_20:
  %r138 = add i64 %r124, 1
  store i64 %r138, ptr %r122
  br label %f_c_18
f_e_21:
  %r139 = load ptr, ptr %r41
  %r140 = getelementptr inbounds i8, ptr %r139, i64 56
  %r141 = load ptr, ptr %r140
  %r142 = getelementptr inbounds i8, ptr %r141, i64 12
  %r143 = load i32, ptr %r142
  %r144 = zext i32 %r143 to i64
  %r145 = getelementptr inbounds i8, ptr %r141, i64 24
  %r146 = load ptr, ptr %r145
  store i64 0, ptr %r147
  br label %f_c_22
f_c_22:
  %r149 = load i64, ptr %r147
  %r150 = icmp slt i64 %r149, %r144
  br i1 %r150, label %f_b_23, label %f_e_25
f_b_23:
  %r151 = getelementptr inbounds i64, ptr %r146, i64 %r149
  %r152 = load i64, ptr %r151
  %r153 = inttoptr i64 %r152 to ptr
  store ptr %r153, ptr %r148
  %r154 = call ptr @bs_list_alloc(i64 0)
  store ptr %r154, ptr %r155
  %r156 = load ptr, ptr %r148
  %r157 = getelementptr inbounds i8, ptr %r156, i64 40
  %r158 = load ptr, ptr %r157
  %r159 = getelementptr inbounds i8, ptr %r158, i64 12
  %r160 = load i32, ptr %r159
  %r161 = zext i32 %r160 to i64
  %r162 = getelementptr inbounds i8, ptr %r158, i64 24
  %r163 = load ptr, ptr %r162
  store i64 0, ptr %r164
  br label %f_c_26
f_c_26:
  %r166 = load i64, ptr %r164
  %r167 = icmp slt i64 %r166, %r161
  br i1 %r167, label %f_b_27, label %f_e_29
f_b_27:
  %r168 = getelementptr inbounds i64, ptr %r163, i64 %r166
  %r169 = load i64, ptr %r168
  %r170 = inttoptr i64 %r169 to ptr
  store ptr %r170, ptr %r165
  %r171 = load ptr, ptr %r155
  %r172 = load ptr, ptr %r165
  %r173 = getelementptr inbounds i8, ptr %r172, i64 16
  %r174 = load ptr, ptr %r173
  call void @bs_inc_rc(ptr %r174)
  %r175 = ptrtoint ptr %r174 to i64
  %r176 = call ptr @bs_list_push(ptr %r171, i64 %r175)
  store ptr %r176, ptr %r155
  %r177 = load ptr, ptr %r27
  %r178 = load ptr, ptr %r165
  %r179 = getelementptr inbounds i8, ptr %r178, i64 16
  %r180 = load ptr, ptr %r179
  %r181 = load ptr, ptr %r148
  %r182 = getelementptr inbounds i8, ptr %r181, i64 24
  %r183 = load ptr, ptr %r182
  call void @bs_inc_rc(ptr %r183)
  %r184 = ptrtoint ptr %r183 to i64
  %r185 = call ptr @bs_map_set(ptr %r177, ptr %r180, i64 %r184)
  %r186 = load ptr, ptr %r148
  %r187 = getelementptr inbounds i8, ptr %r186, i64 24
  %r188 = load ptr, ptr %r187
  %r189 = call ptr @bs_str_concat(ptr %r188, ptr @.str_47)
  %r190 = load ptr, ptr %r165
  %r191 = getelementptr inbounds i8, ptr %r190, i64 16
  %r192 = load ptr, ptr %r191
  %r193 = call ptr @bs_str_concat(ptr %r189, ptr %r192)
  %r194 = load ptr, ptr %r148
  %r195 = getelementptr inbounds i8, ptr %r194, i64 24
  %r196 = load ptr, ptr %r195
  call void @bs_inc_rc(ptr %r196)
  %r197 = ptrtoint ptr %r196 to i64
  %r198 = call ptr @bs_map_set(ptr %r185, ptr %r193, i64 %r197)
  store ptr %r198, ptr %r27
  br label %f_s_28
f_s_28:
  %r199 = add i64 %r166, 1
  store i64 %r199, ptr %r164
  br label %f_c_26
f_e_29:
  %r200 = load ptr, ptr %r29
  %r201 = load ptr, ptr %r148
  %r202 = getelementptr inbounds i8, ptr %r201, i64 24
  %r203 = load ptr, ptr %r202
  %r204 = load ptr, ptr %r155
  call void @bs_inc_rc(ptr %r204)
  %r205 = ptrtoint ptr %r204 to i64
  %r206 = call ptr @bs_map_set_mut(ptr %r200, ptr %r203, i64 %r205)
  store ptr %r206, ptr %r29
  %r207 = load ptr, ptr %r155
  call void @bs_dec_rc(ptr %r207)
  br label %f_s_24
f_s_24:
  %r208 = add i64 %r149, 1
  store i64 %r208, ptr %r147
  br label %f_c_22
f_e_25:
  %r209 = load ptr, ptr %r41
  %r210 = getelementptr inbounds i8, ptr %r209, i64 64
  %r211 = load ptr, ptr %r210
  %r212 = getelementptr inbounds i8, ptr %r211, i64 12
  %r213 = load i32, ptr %r212
  %r214 = zext i32 %r213 to i64
  %r215 = getelementptr inbounds i8, ptr %r211, i64 24
  %r216 = load ptr, ptr %r215
  store i64 0, ptr %r217
  br label %f_c_30
f_c_30:
  %r219 = load i64, ptr %r217
  %r220 = icmp slt i64 %r219, %r214
  br i1 %r220, label %f_b_31, label %f_e_33
f_b_31:
  %r221 = getelementptr inbounds i64, ptr %r216, i64 %r219
  %r222 = load i64, ptr %r221
  %r223 = inttoptr i64 %r222 to ptr
  store ptr %r223, ptr %r218
  %r224 = load ptr, ptr %r218
  %r225 = getelementptr inbounds i8, ptr %r224, i64 16
  %r226 = load i1, ptr %r225
  store i64 0, ptr %r227
  br i1 %r226, label %if_t_34, label %if_e_35
if_t_34:
  %r228 = load ptr, ptr %r31
  %r229 = load ptr, ptr %r218
  %r230 = getelementptr inbounds i8, ptr %r229, i64 32
  %r231 = load ptr, ptr %r230
  %r232 = load ptr, ptr %r218
  %r233 = getelementptr inbounds i8, ptr %r232, i64 48
  %r234 = load ptr, ptr %r233
  call void @bs_inc_rc(ptr %r234)
  %r235 = ptrtoint ptr %r234 to i64
  %r236 = call ptr @bs_map_set_mut(ptr %r228, ptr %r231, i64 %r235)
  store ptr %r236, ptr %r31
  %r237 = load ptr, ptr %r33
  %r238 = load ptr, ptr %r218
  %r239 = getelementptr inbounds i8, ptr %r238, i64 32
  %r240 = load ptr, ptr %r239
  %r241 = load ptr, ptr %r218
  %r242 = getelementptr inbounds i8, ptr %r241, i64 56
  %r243 = load ptr, ptr %r242
  call void @bs_inc_rc(ptr %r243)
  %r244 = ptrtoint ptr %r243 to i64
  %r245 = call ptr @bs_map_set_mut(ptr %r237, ptr %r240, i64 %r244)
  store ptr %r245, ptr %r33
  store i64 0, ptr %r227
  br label %if_x_36
if_e_35:
  br label %if_x_36
if_x_36:
  %r246 = load i64, ptr %r227
  br label %f_s_32
f_s_32:
  %r247 = add i64 %r219, 1
  store i64 %r247, ptr %r217
  br label %f_c_30
f_e_33:
  %r248 = load ptr, ptr %r41
  %r249 = getelementptr inbounds i8, ptr %r248, i64 72
  %r250 = load ptr, ptr %r249
  %r251 = getelementptr inbounds i8, ptr %r250, i64 12
  %r252 = load i32, ptr %r251
  %r253 = zext i32 %r252 to i64
  %r254 = getelementptr inbounds i8, ptr %r250, i64 24
  %r255 = load ptr, ptr %r254
  store i64 0, ptr %r256
  br label %f_c_37
f_c_37:
  %r258 = load i64, ptr %r256
  %r259 = icmp slt i64 %r258, %r253
  br i1 %r259, label %f_b_38, label %f_e_40
f_b_38:
  %r260 = getelementptr inbounds i64, ptr %r255, i64 %r258
  %r261 = load i64, ptr %r260
  %r262 = inttoptr i64 %r261 to ptr
  store ptr %r262, ptr %r257
  %r264 = load ptr, ptr %r41
  %r265 = getelementptr inbounds i8, ptr %r264, i64 24
  %r266 = load i1, ptr %r265
  store i1 %r266, ptr %r263
  br i1 %r266, label %sc_end_42, label %sc_rhs_41
sc_rhs_41:
  %r267 = load ptr, ptr %r41
  %r268 = getelementptr inbounds i8, ptr %r267, i64 32
  %r269 = load ptr, ptr %r268
  %r270 = call i1 @bs_fn_core_check_bs_has_cap(ptr %r269, ptr @.str_25)
  %r272 = xor i1 %r270, true
  store i1 %r272, ptr %r263
  br label %sc_end_42
sc_end_42:
  %r273 = load i1, ptr %r263
  store i64 0, ptr %r274
  br i1 %r273, label %if_t_43, label %if_e_44
if_t_43:
  %r275 = load ptr, ptr %r5
  %r276 = load ptr, ptr %r41
  %r277 = getelementptr inbounds i8, ptr %r276, i64 16
  %r278 = load ptr, ptr %r277
  %r279 = call ptr @bs_str_concat(ptr @.str_61, ptr %r278)
  %r280 = call ptr @bs_str_concat(ptr %r279, ptr @.str_49)
  %r281 = load ptr, ptr %r257
  %r282 = getelementptr inbounds i8, ptr %r281, i64 32
  %r283 = load ptr, ptr %r282
  %r284 = call ptr @bs_str_concat(ptr %r280, ptr %r283)
  %r285 = call ptr @bs_str_concat(ptr %r284, ptr @.str_221)
  call void @bs_inc_rc(ptr %r285)
  %r286 = ptrtoint ptr %r285 to i64
  %r287 = call ptr @bs_list_push(ptr %r275, i64 %r286)
  store ptr %r287, ptr %r5
  store i64 0, ptr %r274
  br label %if_x_45
if_e_44:
  br label %if_x_45
if_x_45:
  %r288 = load i64, ptr %r274
  %r289 = load ptr, ptr %r257
  %r290 = getelementptr inbounds i8, ptr %r289, i64 16
  %r291 = load i1, ptr %r290
  store i64 0, ptr %r292
  br i1 %r291, label %if_t_46, label %if_e_47
if_t_46:
  %r293 = load ptr, ptr %r31
  %r294 = load ptr, ptr %r257
  %r295 = getelementptr inbounds i8, ptr %r294, i64 32
  %r296 = load ptr, ptr %r295
  %r297 = load ptr, ptr %r257
  %r298 = getelementptr inbounds i8, ptr %r297, i64 48
  %r299 = load ptr, ptr %r298
  call void @bs_inc_rc(ptr %r299)
  %r300 = ptrtoint ptr %r299 to i64
  %r301 = call ptr @bs_map_set_mut(ptr %r293, ptr %r296, i64 %r300)
  store ptr %r301, ptr %r31
  %r302 = load ptr, ptr %r33
  %r303 = load ptr, ptr %r257
  %r304 = getelementptr inbounds i8, ptr %r303, i64 32
  %r305 = load ptr, ptr %r304
  %r306 = load ptr, ptr %r257
  %r307 = getelementptr inbounds i8, ptr %r306, i64 56
  %r308 = load ptr, ptr %r307
  call void @bs_inc_rc(ptr %r308)
  %r309 = ptrtoint ptr %r308 to i64
  %r310 = call ptr @bs_map_set_mut(ptr %r302, ptr %r305, i64 %r309)
  store ptr %r310, ptr %r33
  store i64 0, ptr %r292
  br label %if_x_48
if_e_47:
  br label %if_x_48
if_x_48:
  %r311 = load i64, ptr %r292
  br label %f_s_39
f_s_39:
  %r312 = add i64 %r258, 1
  store i64 %r312, ptr %r256
  br label %f_c_37
f_e_40:
  br label %f_s_3
f_s_3:
  %r313 = add i64 %r42, 1
  store i64 %r313, ptr %r40
  br label %f_c_1
f_e_4:
  %r314 = load ptr, ptr %r2
  %r315 = getelementptr inbounds i8, ptr %r314, i64 12
  %r316 = load i32, ptr %r315
  %r317 = zext i32 %r316 to i64
  %r318 = getelementptr inbounds i8, ptr %r314, i64 24
  %r319 = load ptr, ptr %r318
  store i64 0, ptr %r320
  br label %f_c_49
f_c_49:
  %r322 = load i64, ptr %r320
  %r323 = icmp slt i64 %r322, %r317
  br i1 %r323, label %f_b_50, label %f_e_52
f_b_50:
  %r324 = getelementptr inbounds i64, ptr %r319, i64 %r322
  %r325 = load i64, ptr %r324
  %r326 = inttoptr i64 %r325 to ptr
  store ptr %r326, ptr %r321
  %r327 = load ptr, ptr %r3
  %r328 = load ptr, ptr %r321
  %r329 = getelementptr inbounds i8, ptr %r328, i64 16
  %r330 = load ptr, ptr %r329
  %r331 = call i8 @bs_map_has(ptr %r327, ptr %r330)
  %r332 = icmp ne i8 %r331, 0
  store i64 0, ptr %r333
  br i1 %r332, label %if_t_53, label %if_e_54
if_t_53:
  br label %f_s_51
if_e_54:
  br label %if_x_55
if_x_55:
  %r334 = load i64, ptr %r333
  %r335 = load ptr, ptr %r321
  %r336 = getelementptr inbounds i8, ptr %r335, i64 24
  %r337 = load i1, ptr %r336
  store i64 0, ptr %r338
  br i1 %r337, label %if_t_56, label %if_e_57
if_t_56:
  %r339 = load ptr, ptr %r321
  %r340 = getelementptr inbounds i8, ptr %r339, i64 40
  %r341 = load ptr, ptr %r340
  %r342 = getelementptr inbounds i8, ptr %r341, i64 12
  %r343 = load i32, ptr %r342
  %r344 = zext i32 %r343 to i64
  %r345 = getelementptr inbounds i8, ptr %r341, i64 24
  %r346 = load ptr, ptr %r345
  store i64 0, ptr %r347
  br label %f_c_59
f_c_59:
  %r349 = load i64, ptr %r347
  %r350 = icmp slt i64 %r349, %r344
  br i1 %r350, label %f_b_60, label %f_e_62
f_b_60:
  %r351 = getelementptr inbounds i64, ptr %r346, i64 %r349
  %r352 = load i64, ptr %r351
  %r353 = inttoptr i64 %r352 to ptr
  store ptr %r353, ptr %r348
  %r354 = load ptr, ptr %r7
  %r355 = load ptr, ptr %r348
  %r356 = getelementptr inbounds i8, ptr %r355, i64 16
  %r357 = load ptr, ptr %r356
  %r358 = call i8 @bs_map_has(ptr %r354, ptr %r357)
  %r359 = icmp ne i8 %r358, 0
  store i64 0, ptr %r360
  br i1 %r359, label %if_t_63, label %if_e_64
if_t_63:
  %r361 = load ptr, ptr %r5
  %r362 = load ptr, ptr %r321
  %r363 = getelementptr inbounds i8, ptr %r362, i64 16
  %r364 = load ptr, ptr %r363
  %r365 = call ptr @bs_str_concat(ptr @.str_222, ptr %r364)
  %r366 = call ptr @bs_str_concat(ptr %r365, ptr @.str_223)
  %r367 = load ptr, ptr %r348
  %r368 = getelementptr inbounds i8, ptr %r367, i64 16
  %r369 = load ptr, ptr %r368
  %r370 = call ptr @bs_str_concat(ptr %r366, ptr %r369)
  %r371 = call ptr @bs_str_concat(ptr %r370, ptr @.str_52)
  call void @bs_inc_rc(ptr %r371)
  %r372 = ptrtoint ptr %r371 to i64
  %r373 = call ptr @bs_list_push(ptr %r361, i64 %r372)
  store ptr %r373, ptr %r5
  store i64 0, ptr %r360
  br label %if_x_65
if_e_64:
  br label %if_x_65
if_x_65:
  %r374 = load i64, ptr %r360
  br label %f_s_61
f_s_61:
  %r375 = add i64 %r349, 1
  store i64 %r375, ptr %r347
  br label %f_c_59
f_e_62:
  store i64 0, ptr %r338
  br label %if_x_58
if_e_57:
  br label %if_x_58
if_x_58:
  %r376 = load i64, ptr %r338
  %r377 = load ptr, ptr %r31
  store ptr %r377, ptr %r378
  call void @bs_inc_rc(ptr %r377)
  %r379 = load ptr, ptr %r33
  store ptr %r379, ptr %r380
  call void @bs_inc_rc(ptr %r379)
  %r381 = load ptr, ptr %r321
  %r382 = getelementptr inbounds i8, ptr %r381, i64 64
  %r383 = load ptr, ptr %r382
  %r384 = getelementptr inbounds i8, ptr %r383, i64 12
  %r385 = load i32, ptr %r384
  %r386 = zext i32 %r385 to i64
  %r387 = getelementptr inbounds i8, ptr %r383, i64 24
  %r388 = load ptr, ptr %r387
  store i64 0, ptr %r389
  br label %f_c_66
f_c_66:
  %r391 = load i64, ptr %r389
  %r392 = icmp slt i64 %r391, %r386
  br i1 %r392, label %f_b_67, label %f_e_69
f_b_67:
  %r393 = getelementptr inbounds i64, ptr %r388, i64 %r391
  %r394 = load i64, ptr %r393
  %r395 = inttoptr i64 %r394 to ptr
  store ptr %r395, ptr %r390
  %r396 = load ptr, ptr %r378
  %r397 = load ptr, ptr %r390
  %r398 = getelementptr inbounds i8, ptr %r397, i64 32
  %r399 = load ptr, ptr %r398
  %r400 = load ptr, ptr %r390
  %r401 = getelementptr inbounds i8, ptr %r400, i64 48
  %r402 = load ptr, ptr %r401
  call void @bs_inc_rc(ptr %r402)
  %r403 = ptrtoint ptr %r402 to i64
  %r404 = call ptr @bs_map_set_mut(ptr %r396, ptr %r399, i64 %r403)
  store ptr %r404, ptr %r378
  %r405 = load ptr, ptr %r380
  %r406 = load ptr, ptr %r390
  %r407 = getelementptr inbounds i8, ptr %r406, i64 32
  %r408 = load ptr, ptr %r407
  %r409 = load ptr, ptr %r390
  %r410 = getelementptr inbounds i8, ptr %r409, i64 56
  %r411 = load ptr, ptr %r410
  call void @bs_inc_rc(ptr %r411)
  %r412 = ptrtoint ptr %r411 to i64
  %r413 = call ptr @bs_map_set_mut(ptr %r405, ptr %r408, i64 %r412)
  store ptr %r413, ptr %r380
  br label %f_s_68
f_s_68:
  %r414 = add i64 %r391, 1
  store i64 %r414, ptr %r389
  br label %f_c_66
f_e_69:
  %r415 = load ptr, ptr %r321
  %r416 = getelementptr inbounds i8, ptr %r415, i64 72
  %r417 = load ptr, ptr %r416
  %r418 = getelementptr inbounds i8, ptr %r417, i64 12
  %r419 = load i32, ptr %r418
  %r420 = zext i32 %r419 to i64
  %r421 = getelementptr inbounds i8, ptr %r417, i64 24
  %r422 = load ptr, ptr %r421
  store i64 0, ptr %r423
  br label %f_c_70
f_c_70:
  %r425 = load i64, ptr %r423
  %r426 = icmp slt i64 %r425, %r420
  br i1 %r426, label %f_b_71, label %f_e_73
f_b_71:
  %r427 = getelementptr inbounds i64, ptr %r422, i64 %r425
  %r428 = load i64, ptr %r427
  %r429 = inttoptr i64 %r428 to ptr
  store ptr %r429, ptr %r424
  %r430 = load ptr, ptr %r378
  %r431 = load ptr, ptr %r424
  %r432 = getelementptr inbounds i8, ptr %r431, i64 32
  %r433 = load ptr, ptr %r432
  %r434 = load ptr, ptr %r424
  %r435 = getelementptr inbounds i8, ptr %r434, i64 48
  %r436 = load ptr, ptr %r435
  call void @bs_inc_rc(ptr %r436)
  %r437 = ptrtoint ptr %r436 to i64
  %r438 = call ptr @bs_map_set_mut(ptr %r430, ptr %r433, i64 %r437)
  store ptr %r438, ptr %r378
  %r439 = load ptr, ptr %r380
  %r440 = load ptr, ptr %r424
  %r441 = getelementptr inbounds i8, ptr %r440, i64 32
  %r442 = load ptr, ptr %r441
  %r443 = load ptr, ptr %r424
  %r444 = getelementptr inbounds i8, ptr %r443, i64 56
  %r445 = load ptr, ptr %r444
  call void @bs_inc_rc(ptr %r445)
  %r446 = ptrtoint ptr %r445 to i64
  %r447 = call ptr @bs_map_set_mut(ptr %r439, ptr %r442, i64 %r446)
  store ptr %r447, ptr %r380
  br label %f_s_72
f_s_72:
  %r448 = add i64 %r425, 1
  store i64 %r448, ptr %r423
  br label %f_c_70
f_e_73:
  %r449 = load ptr, ptr %r321
  %r450 = getelementptr inbounds i8, ptr %r449, i64 64
  %r451 = load ptr, ptr %r450
  %r452 = getelementptr inbounds i8, ptr %r451, i64 12
  %r453 = load i32, ptr %r452
  %r454 = zext i32 %r453 to i64
  %r455 = getelementptr inbounds i8, ptr %r451, i64 24
  %r456 = load ptr, ptr %r455
  store i64 0, ptr %r457
  br label %f_c_74
f_c_74:
  %r459 = load i64, ptr %r457
  %r460 = icmp slt i64 %r459, %r454
  br i1 %r460, label %f_b_75, label %f_e_77
f_b_75:
  %r461 = getelementptr inbounds i64, ptr %r456, i64 %r459
  %r462 = load i64, ptr %r461
  %r463 = inttoptr i64 %r462 to ptr
  store ptr %r463, ptr %r458
  %r464 = call ptr @bs_map_new()
  store ptr %r464, ptr %r465
  %r466 = load ptr, ptr %r458
  %r467 = getelementptr inbounds i8, ptr %r466, i64 48
  %r468 = load ptr, ptr %r467
  %r469 = getelementptr inbounds i8, ptr %r468, i64 12
  %r470 = load i32, ptr %r469
  %r471 = zext i32 %r470 to i64
  %r472 = getelementptr inbounds i8, ptr %r468, i64 24
  %r473 = load ptr, ptr %r472
  store i64 0, ptr %r474
  br label %f_c_78
f_c_78:
  %r476 = load i64, ptr %r474
  %r477 = icmp slt i64 %r476, %r471
  br i1 %r477, label %f_b_79, label %f_e_81
f_b_79:
  %r478 = getelementptr inbounds i64, ptr %r473, i64 %r476
  %r479 = load i64, ptr %r478
  %r480 = inttoptr i64 %r479 to ptr
  store ptr %r480, ptr %r475
  %r481 = load ptr, ptr %r465
  %r482 = load ptr, ptr %r475
  %r483 = getelementptr inbounds i8, ptr %r482, i64 16
  %r484 = load ptr, ptr %r483
  %r485 = load ptr, ptr %r475
  %r486 = getelementptr inbounds i8, ptr %r485, i64 24
  %r487 = load ptr, ptr %r486
  call void @bs_inc_rc(ptr %r487)
  %r488 = ptrtoint ptr %r487 to i64
  %r489 = call ptr @bs_map_set_mut(ptr %r481, ptr %r484, i64 %r488)
  store ptr %r489, ptr %r465
  br label %f_s_80
f_s_80:
  %r490 = add i64 %r476, 1
  store i64 %r490, ptr %r474
  br label %f_c_78
f_e_81:
  %r491 = call ptr @bs_alloc(i32 6, i32 13, i64 104)
  %r492 = load ptr, ptr %r321
  %r493 = getelementptr inbounds i8, ptr %r492, i64 16
  %r494 = load ptr, ptr %r493
  call void @bs_inc_rc(ptr %r494)
  %r495 = getelementptr inbounds i8, ptr %r491, i64 16
  store ptr %r494, ptr %r495
  %r496 = load ptr, ptr %r458
  %r497 = getelementptr inbounds i8, ptr %r496, i64 32
  %r498 = load ptr, ptr %r497
  call void @bs_inc_rc(ptr %r498)
  %r499 = getelementptr inbounds i8, ptr %r491, i64 24
  store ptr %r498, ptr %r499
  %r500 = load ptr, ptr %r321
  %r501 = getelementptr inbounds i8, ptr %r500, i64 24
  %r502 = load i1, ptr %r501
  %r503 = getelementptr inbounds i8, ptr %r491, i64 32
  store i1 %r502, ptr %r503
  %r504 = load ptr, ptr %r321
  %r505 = getelementptr inbounds i8, ptr %r504, i64 32
  %r506 = load ptr, ptr %r505
  call void @bs_inc_rc(ptr %r506)
  %r507 = getelementptr inbounds i8, ptr %r491, i64 40
  store ptr %r506, ptr %r507
  %r508 = load ptr, ptr %r458
  %r509 = getelementptr inbounds i8, ptr %r508, i64 56
  %r510 = load ptr, ptr %r509
  call void @bs_inc_rc(ptr %r510)
  %r511 = getelementptr inbounds i8, ptr %r491, i64 48
  store ptr %r510, ptr %r511
  %r512 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r512)
  %r513 = getelementptr inbounds i8, ptr %r491, i64 56
  store ptr %r512, ptr %r513
  %r514 = call ptr @bs_map_new()
  call void @bs_inc_rc(ptr %r514)
  %r515 = getelementptr inbounds i8, ptr %r491, i64 64
  store ptr %r514, ptr %r515
  %r516 = load ptr, ptr %r378
  call void @bs_inc_rc(ptr %r516)
  %r517 = getelementptr inbounds i8, ptr %r491, i64 72
  store ptr %r516, ptr %r517
  %r518 = load ptr, ptr %r380
  call void @bs_inc_rc(ptr %r518)
  %r519 = getelementptr inbounds i8, ptr %r491, i64 80
  store ptr %r518, ptr %r519
  %r520 = load ptr, ptr %r9
  call void @bs_inc_rc(ptr %r520)
  %r521 = getelementptr inbounds i8, ptr %r491, i64 88
  store ptr %r520, ptr %r521
  %r522 = load ptr, ptr %r27
  call void @bs_inc_rc(ptr %r522)
  %r523 = getelementptr inbounds i8, ptr %r491, i64 96
  store ptr %r522, ptr %r523
  %r524 = load ptr, ptr %r29
  call void @bs_inc_rc(ptr %r524)
  %r525 = getelementptr inbounds i8, ptr %r491, i64 104
  store ptr %r524, ptr %r525
  %r526 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r526)
  %r527 = getelementptr inbounds i8, ptr %r491, i64 112
  store ptr %r526, ptr %r527
  store ptr %r491, ptr %r528
  %r529 = load ptr, ptr %r528
  %r530 = load ptr, ptr %r458
  %r531 = getelementptr inbounds i8, ptr %r530, i64 64
  %r532 = load ptr, ptr %r531
  %r533 = call ptr @bs_fn_core_check_bs_check_block(ptr %r529, ptr %r532)
  store ptr %r533, ptr %r534
  %r535 = load ptr, ptr %r534
  %r536 = getelementptr inbounds i8, ptr %r535, i64 16
  %r537 = load ptr, ptr %r536
  %r538 = getelementptr inbounds i8, ptr %r537, i64 112
  %r539 = load ptr, ptr %r538
  call void @bs_inc_rc(ptr %r539)
  store ptr %r539, ptr %r5
  %r540 = load ptr, ptr %r534
  call void @bs_dec_rc(ptr %r540)
  %r541 = load ptr, ptr %r528
  call void @bs_dec_rc(ptr %r541)
  %r542 = load ptr, ptr %r465
  call void @bs_dec_rc(ptr %r542)
  br label %f_s_76
f_s_76:
  %r543 = add i64 %r459, 1
  store i64 %r543, ptr %r457
  br label %f_c_74
f_e_77:
  %r544 = load ptr, ptr %r380
  call void @bs_dec_rc(ptr %r544)
  %r545 = load ptr, ptr %r378
  call void @bs_dec_rc(ptr %r545)
  br label %f_s_51
f_s_51:
  %r546 = add i64 %r322, 1
  store i64 %r546, ptr %r320
  br label %f_c_49
f_e_52:
  %r547 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r547)
  %r548 = load ptr, ptr %r33
  %r549 = icmp ne ptr %r548, %r547
  br i1 %r549, label %arc_d_82, label %arc_s_83
arc_d_82:
  call void @bs_dec_rc(ptr %r548)
  br label %arc_s_83
arc_s_83:
  %r550 = load ptr, ptr %r31
  %r551 = icmp ne ptr %r550, %r547
  br i1 %r551, label %arc_d_84, label %arc_s_85
arc_d_84:
  call void @bs_dec_rc(ptr %r550)
  br label %arc_s_85
arc_s_85:
  %r552 = load ptr, ptr %r29
  %r553 = icmp ne ptr %r552, %r547
  br i1 %r553, label %arc_d_86, label %arc_s_87
arc_d_86:
  call void @bs_dec_rc(ptr %r552)
  br label %arc_s_87
arc_s_87:
  %r554 = load ptr, ptr %r27
  %r555 = icmp ne ptr %r554, %r547
  br i1 %r555, label %arc_d_88, label %arc_s_89
arc_d_88:
  call void @bs_dec_rc(ptr %r554)
  br label %arc_s_89
arc_s_89:
  %r556 = load ptr, ptr %r9
  %r557 = icmp ne ptr %r556, %r547
  br i1 %r557, label %arc_d_90, label %arc_s_91
arc_d_90:
  call void @bs_dec_rc(ptr %r556)
  br label %arc_s_91
arc_s_91:
  %r558 = load ptr, ptr %r7
  %r559 = icmp ne ptr %r558, %r547
  br i1 %r559, label %arc_d_92, label %arc_s_93
arc_d_92:
  call void @bs_dec_rc(ptr %r558)
  br label %arc_s_93
arc_s_93:
  %r560 = load ptr, ptr %r5
  %r561 = icmp ne ptr %r560, %r547
  br i1 %r561, label %arc_d_94, label %arc_s_95
arc_d_94:
  call void @bs_dec_rc(ptr %r560)
  br label %arc_s_95
arc_s_95:
  ret ptr %r547
}

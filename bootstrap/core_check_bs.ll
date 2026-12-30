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
@.str_13 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c">\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c",\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"Fs\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Cli\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Env\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Clock\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Http\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Proc\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Net\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"int\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"float\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"bool\00" }, align 8
@.str_25 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"str\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Json\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Math\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"Crypto\00" }, align 8
@.str_29 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Map\00" }, align 8
@.str_30 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Bytes\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"IntBuf\00" }, align 8
@.str_32 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"FloatBuf\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"todo\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"!\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"==\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"!=\00" }, align 8
@.str_37 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"<=\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c">=\00" }, align 8
@.str_39 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"&&\00" }, align 8
@.str_40 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"||\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"+\00" }, align 8
@.str_42 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c".\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0206 \00" }, align 8
@.str_44 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"::\00" }, align 8
@.str_45 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c": type `\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"` has no field `\00" }, align 8
@.str_47 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"`\00" }, align 8
@.str_48 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c": unknown record type `\00" }, align 8
@.str_49 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"_\00" }, align 8
@.str_50 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"(\00" }, align 8
@.str_51 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0208 \00" }, align 8
@.str_52 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c": non-exhaustive match on `\00" }, align 8
@.str_53 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"` \E2\80\94 missing variant `\00" }, align 8
@.str_54 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"version\00" }, align 8
@.str_55 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0304 \00" }, align 8
@.str_56 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c": uses capability `\00" }, align 8
@.str_57 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"` without `boundary allow { \00" }, align 8
@.str_58 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c" }`\00" }, align 8
@.str_59 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"read_text\00" }, align 8
@.str_60 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"Result<str, str>\00" }, align 8
@.str_61 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"list_dir\00" }, align 8
@.str_62 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"Result<List<str>, str>\00" }, align 8
@.str_63 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"exists\00" }, align 8
@.str_64 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"is_dir\00" }, align 8
@.str_65 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"arg\00" }, align 8
@.str_66 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option<str>\00" }, align 8
@.str_67 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"args\00" }, align 8
@.str_68 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"List<str>\00" }, align 8
@.str_69 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"read_stdin\00" }, align 8
@.str_70 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"get\00" }, align 8
@.str_71 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"now_unix\00" }, align 8
@.str_72 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"now_ms\00" }, align 8
@.str_73 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"exec\00" }, align 8
@.str_74 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"exec_batch\00" }, align 8
@.str_75 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"sha256\00" }, align 8
@.str_76 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"hmac_sha256\00" }, align 8
@.str_77 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"random_hex\00" }, align 8
@.str_78 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"kdf_sha256\00" }, align 8
@.str_79 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"listen\00" }, align 8
@.str_80 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"listen_addr\00" }, align 8
@.str_81 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"accept\00" }, align 8
@.str_82 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"Result<int, str>\00" }, align 8
@.str_83 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"read\00" }, align 8
@.str_84 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"write\00" }, align 8
@.str_85 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"Result<Unit, str>\00" }, align 8
@.str_86 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"close\00" }, align 8
@.str_87 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"append_text\00" }, align 8
@.str_88 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Simd\00" }, align 8
@.str_89 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"dot_f64\00" }, align 8
@.str_90 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"l2_f64\00" }, align 8
@.str_91 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"escape\00" }, align 8
@.str_92 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"is_valid\00" }, align 8
@.str_93 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"get_str\00" }, align 8
@.str_94 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"get_int\00" }, align 8
@.str_95 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option<int>\00" }, align 8
@.str_96 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"get_bool\00" }, align 8
@.str_97 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"Option<bool>\00" }, align 8
@.str_98 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"get_list\00" }, align 8
@.str_99 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"Option<List<str>>\00" }, align 8
@.str_100 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"new\00" }, align 8
@.str_101 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Map<str, Any>\00" }, align 8
@.str_102 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"IntMap\00" }, align 8
@.str_103 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Par\00" }, align 8
@.str_104 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"map_int\00" }, align 8
@.str_105 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"List<int>\00" }, align 8
@.str_106 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"ByteBuf\00" }, align 8
@.str_107 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"StrBuf\00" }, align 8
@.str_108 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"BitSet\00" }, align 8
@.str_109 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Arena\00" }, align 8
@.str_110 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"begin\00" }, align 8
@.str_111 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"end\00" }, align 8
@.str_112 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"used\00" }, align 8
@.str_113 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"persist_str\00" }, align 8
@.str_114 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"persist_bytes\00" }, align 8
@.str_115 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"num_cpus\00" }, align 8
@.str_116 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"dot_i64\00" }, align 8
@.str_117 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"dot_i8\00" }, align 8
@.str_118 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"sad_u8\00" }, align 8
@.str_119 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"add_i64\00" }, align 8
@.str_120 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"read_bytes\00" }, align 8
@.str_121 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"Result<Bytes, str>\00" }, align 8
@.str_122 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"len\00" }, align 8
@.str_123 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"byte_at\00" }, align 8
@.str_124 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"read_i32\00" }, align 8
@.str_125 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"index_of\00" }, align 8
@.str_126 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"last_index_of\00" }, align 8
@.str_127 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"keys\00" }, align 8
@.str_128 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"set\00" }, align 8
@.str_129 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"write_i32\00" }, align 8
@.str_130 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"push_bytes\00" }, align 8
@.str_131 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_bytes\00" }, align 8
@.str_132 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"slice\00" }, align 8
@.str_133 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"append\00" }, align 8
@.str_134 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"to_list\00" }, align 8
@.str_135 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"push\00" }, align 8
@.str_136 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"trim\00" }, align 8
@.str_137 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_upper\00" }, align 8
@.str_138 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_lower\00" }, align 8
@.str_139 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"replace\00" }, align 8
@.str_140 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"join\00" }, align 8
@.str_141 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"to_str\00" }, align 8
@.str_142 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"contains\00" }, align 8
@.str_143 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"starts_with\00" }, align 8
@.str_144 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"ends_with\00" }, align 8
@.str_145 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"has\00" }, align 8
@.str_146 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"split\00" }, align 8
@.str_147 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"lines\00" }, align 8
@.str_148 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"remove\00" }, align 8
@.str_149 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"filter\00" }, align 8
@.str_150 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"map\00" }, align 8
@.str_151 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0202 \00" }, align 8
@.str_152 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c": `\00" }, align 8
@.str_153 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"` expects \00" }, align 8
@.str_154 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" arg(s), got \00" }, align 8
@.str_155 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0203 \00" }, align 8
@.str_156 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c": arg `\00" }, align 8
@.str_157 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"` of `\00" }, align 8
@.str_158 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"` expects `\00" }, align 8
@.str_159 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"`, got `\00" }, align 8
@.str_160 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0201 \00" }, align 8
@.str_161 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c": unknown function `\00" }, align 8
@.str_162 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0205 \00" }, align 8
@.str_163 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c": `let \00" }, align 8
@.str_164 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c": \00" }, align 8
@.str_165 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"` got `\00" }, align 8
@.str_166 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"1\00" }, align 8
@.str_167 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0207 \00" }, align 8
@.str_168 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c": cannot assign to immutable variable `\00" }, align 8
@.str_169 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"` (use `let mut \00" }, align 8
@.str_170 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"`)\00" }, align 8
@.str_171 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0204 \00" }, align 8
@.str_172 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c": return expects `\00" }, align 8
@.str_173 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Some\00" }, align 8
@.str_174 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option<Any>\00" }, align 8
@.str_175 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"None\00" }, align 8
@.str_176 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"Ok\00" }, align 8
@.str_177 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"Result<Any, Any>\00" }, align 8
@.str_178 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Err\00" }, align 8
@.str_179 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option.Some\00" }, align 8
@.str_180 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option.None\00" }, align 8
@.str_181 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Result.Ok\00" }, align 8
@.str_182 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"Result.Err\00" }, align 8
@.str_183 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".bs\00" }, align 8
@.str_184 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"/\00" }, align 8
@.str_185 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"core/\00" }, align 8
@.str_186 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0301 \00" }, align 8
@.str_187 = private constant { i64, i32, i32, [52 x i8] } { i64 -1, i32 1, i32 51, [52 x i8] c": core/ module cannot declare boundary capabilities\00" }, align 8
@.str_188 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0303 \00" }, align 8
@.str_189 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c": capability `\00" }, align 8
@.str_190 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"` not allowed by brainstorm.toml\00" }, align 8
@.str_191 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0302 \00" }, align 8
@.str_192 = private constant { i64, i32, i32, [46 x i8] } { i64 -1, i32 1, i32 45, [46 x i8] c": pure module cannot import boundary module `\00" }, align 8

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
  %r7 = call i8 @bs_str_ends_with(ptr %r6, ptr @.str_13)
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
  %r7 = call i8 @bs_str_ends_with(ptr %r6, ptr @.str_13)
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
  %r25 = call i8 @bs_str_ends_with(ptr %r24, ptr @.str_13)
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
  %r38 = call ptr @bs_str_split(ptr %r37, ptr @.str_14)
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
  store ptr %arg_ns, ptr %r1
  %r8 = load ptr, ptr %r1
  %r9 = call i8 @bs_str_eq(ptr %r8, ptr @.str_15)
  %r10 = icmp ne i8 %r9, 0
  store i1 %r10, ptr %r7
  br i1 %r10, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r11 = load ptr, ptr %r1
  %r12 = call i8 @bs_str_eq(ptr %r11, ptr @.str_16)
  %r13 = icmp ne i8 %r12, 0
  store i1 %r13, ptr %r7
  br label %sc_end_2
sc_end_2:
  %r14 = load i1, ptr %r7
  store i1 %r14, ptr %r6
  br i1 %r14, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r15 = load ptr, ptr %r1
  %r16 = call i8 @bs_str_eq(ptr %r15, ptr @.str_17)
  %r17 = icmp ne i8 %r16, 0
  store i1 %r17, ptr %r6
  br label %sc_end_4
sc_end_4:
  %r18 = load i1, ptr %r6
  store i1 %r18, ptr %r5
  br i1 %r18, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r19 = load ptr, ptr %r1
  %r20 = call i8 @bs_str_eq(ptr %r19, ptr @.str_18)
  %r21 = icmp ne i8 %r20, 0
  store i1 %r21, ptr %r5
  br label %sc_end_6
sc_end_6:
  %r22 = load i1, ptr %r5
  store i1 %r22, ptr %r4
  br i1 %r22, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r23 = load ptr, ptr %r1
  %r24 = call i8 @bs_str_eq(ptr %r23, ptr @.str_19)
  %r25 = icmp ne i8 %r24, 0
  store i1 %r25, ptr %r4
  br label %sc_end_8
sc_end_8:
  %r26 = load i1, ptr %r4
  store i1 %r26, ptr %r3
  br i1 %r26, label %sc_end_10, label %sc_rhs_9
sc_rhs_9:
  %r27 = load ptr, ptr %r1
  %r28 = call i8 @bs_str_eq(ptr %r27, ptr @.str_20)
  %r29 = icmp ne i8 %r28, 0
  store i1 %r29, ptr %r3
  br label %sc_end_10
sc_end_10:
  %r30 = load i1, ptr %r3
  store i1 %r30, ptr %r2
  br i1 %r30, label %sc_end_12, label %sc_rhs_11
sc_rhs_11:
  %r31 = load ptr, ptr %r1
  %r32 = call i8 @bs_str_eq(ptr %r31, ptr @.str_21)
  %r33 = icmp ne i8 %r32, 0
  store i1 %r33, ptr %r2
  br label %sc_end_12
sc_end_12:
  %r34 = load i1, ptr %r2
  ret i1 %r34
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
  %r183 = alloca i64
  %r198 = alloca i64
  %r221 = alloca ptr
  %r225 = alloca ptr
  %r227 = alloca i64
  %r231 = alloca ptr
  %r235 = alloca i64
  %r268 = alloca ptr
  %r272 = alloca ptr
  %r276 = alloca ptr
  %r278 = alloca i64
  %r282 = alloca ptr
  %r288 = alloca ptr
  %r289 = alloca i1
  %r290 = alloca i1
  %r291 = alloca i1
  %r292 = alloca i1
  %r293 = alloca i1
  %r294 = alloca i1
  %r295 = alloca i1
  %r327 = alloca i64
  %r342 = alloca i1
  %r346 = alloca i1
  %r359 = alloca i64
  %r396 = alloca ptr
  %r400 = alloca ptr
  %r402 = alloca i64
  %r404 = alloca i64
  %r410 = alloca ptr
  %r412 = alloca i64
  %r417 = alloca ptr
  %r424 = alloca i64
  %r436 = alloca ptr
  %r451 = alloca i64
  %r458 = alloca ptr
  %r470 = alloca i64
  %r481 = alloca ptr
  %r487 = alloca ptr
  %r489 = alloca ptr
  %r496 = alloca i64
  %r497 = alloca ptr
  %r509 = alloca i64
  %r537 = alloca ptr
  %r579 = alloca ptr
  %r583 = alloca ptr
  %r585 = alloca i64
  %r589 = alloca ptr
  %r595 = alloca ptr
  %r619 = alloca ptr
  %r621 = alloca i64
  %r622 = alloca ptr
  %r623 = alloca i64
  %r639 = alloca ptr
  %r643 = alloca i1
  %r653 = alloca i64
  %r677 = alloca ptr
  %r681 = alloca ptr
  %r685 = alloca ptr
  %r687 = alloca i64
  %r694 = alloca i64
  %r695 = alloca ptr
  %r704 = alloca ptr
  %r712 = alloca ptr
  %r721 = alloca i64
  %r728 = alloca ptr
  %r767 = alloca ptr
  %r773 = alloca ptr
  %r775 = alloca ptr
  %r782 = alloca i64
  %r783 = alloca ptr
  %r802 = alloca i64
  %r803 = alloca ptr
  %r809 = alloca i1
  %r816 = alloca i64
  %r817 = alloca ptr
  %r827 = alloca i64
  %r833 = alloca i64
  %r837 = alloca ptr
  %r881 = alloca ptr
  %r885 = alloca ptr
  %r889 = alloca ptr
  %r891 = alloca i64
  %r895 = alloca ptr
  %r905 = alloca i64
  %r906 = alloca ptr
  %r915 = alloca ptr
  %r929 = alloca i64
  %r940 = alloca ptr
  %r946 = alloca ptr
  %r948 = alloca ptr
  %r955 = alloca i64
  %r956 = alloca ptr
  %r975 = alloca i64
  %r976 = alloca ptr
  %r982 = alloca i1
  %r989 = alloca i64
  %r990 = alloca ptr
  %r1000 = alloca i64
  %r1006 = alloca i64
  %r1010 = alloca ptr
  %r1057 = alloca ptr
  %r1061 = alloca ptr
  %r1063 = alloca i64
  %r1067 = alloca ptr
  %r1073 = alloca ptr
  %r1078 = alloca ptr
  %r1083 = alloca i64
  %r1092 = alloca ptr
  %r1117 = alloca ptr
  %r1119 = alloca i64
  %r1123 = alloca ptr
  %r1145 = alloca ptr
  %r1149 = alloca ptr
  %r1151 = alloca i64
  %r1155 = alloca ptr
  %r1160 = alloca i64
  %r1166 = alloca ptr
  %r1168 = alloca i64
  %r1175 = alloca i64
  %r1187 = alloca ptr
  %r1212 = alloca ptr
  %r1216 = alloca ptr
  %r1218 = alloca i64
  %r1225 = alloca ptr
  %r1232 = alloca i64
  %r1233 = alloca ptr
  %r1271 = alloca ptr
  %r1275 = alloca ptr
  %r1277 = alloca i64
  %r1281 = alloca ptr
  %r1294 = alloca ptr
  %r1320 = alloca ptr
  %r1324 = alloca ptr
  %r1336 = alloca ptr
  %r1340 = alloca ptr
  %r1344 = alloca ptr
  %r1346 = alloca i64
  %r1350 = alloca ptr
  %r1356 = alloca ptr
  %r1362 = alloca ptr
  %r1363 = alloca i1
  %r1377 = alloca i64
  %r1388 = alloca ptr
  %r1413 = alloca ptr
  %r1417 = alloca ptr
  %r1421 = alloca ptr
  %r1423 = alloca i64
  %r1427 = alloca ptr
  %r1439 = alloca i64
  %r1450 = alloca ptr
  %r1456 = alloca ptr
  %r1457 = alloca i1
  %r1464 = alloca i64
  %r1465 = alloca ptr
  %r1473 = alloca ptr
  %r1477 = alloca i64
  %r1484 = alloca i64
  %r1491 = alloca i64
  %r1492 = alloca ptr
  %r1498 = alloca i1
  %r1505 = alloca i64
  %r1506 = alloca ptr
  %r1514 = alloca ptr
  %r1515 = alloca i1
  %r1516 = alloca i1
  %r1517 = alloca i1
  %r1549 = alloca i64
  %r1556 = alloca i64
  %r1587 = alloca ptr
  %r1588 = alloca i64
  %r1604 = alloca ptr
  %r1608 = alloca i1
  %r1618 = alloca i64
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
  call void @bs_inc_rc(ptr @.str_22)
  %r16 = getelementptr inbounds i8, ptr %r13, i64 24
  store ptr @.str_22, ptr %r16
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
  call void @bs_inc_rc(ptr @.str_23)
  %r28 = getelementptr inbounds i8, ptr %r25, i64 24
  store ptr @.str_23, ptr %r28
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
  call void @bs_inc_rc(ptr @.str_24)
  %r40 = getelementptr inbounds i8, ptr %r37, i64 24
  store ptr @.str_24, ptr %r40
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
  call void @bs_inc_rc(ptr @.str_25)
  %r52 = getelementptr inbounds i8, ptr %r49, i64 24
  store ptr @.str_25, ptr %r52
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
  %r149 = load ptr, ptr %r67
  %r150 = call i1 @bs_fn_core_check_bs_is_capability_ns(ptr %r149)
  store i1 %r150, ptr %r148
  br i1 %r150, label %sc_end_39, label %sc_rhs_38
sc_rhs_38:
  %r151 = load ptr, ptr %r67
  %r152 = call i8 @bs_str_eq(ptr %r151, ptr @.str_26)
  %r153 = icmp ne i8 %r152, 0
  store i1 %r153, ptr %r148
  br label %sc_end_39
sc_end_39:
  %r154 = load i1, ptr %r148
  store i1 %r154, ptr %r147
  br i1 %r154, label %sc_end_41, label %sc_rhs_40
sc_rhs_40:
  %r155 = load ptr, ptr %r67
  %r156 = call i8 @bs_str_eq(ptr %r155, ptr @.str_27)
  %r157 = icmp ne i8 %r156, 0
  store i1 %r157, ptr %r147
  br label %sc_end_41
sc_end_41:
  %r158 = load i1, ptr %r147
  store i1 %r158, ptr %r146
  br i1 %r158, label %sc_end_43, label %sc_rhs_42
sc_rhs_42:
  %r159 = load ptr, ptr %r67
  %r160 = call i8 @bs_str_eq(ptr %r159, ptr @.str_28)
  %r161 = icmp ne i8 %r160, 0
  store i1 %r161, ptr %r146
  br label %sc_end_43
sc_end_43:
  %r162 = load i1, ptr %r146
  store i1 %r162, ptr %r145
  br i1 %r162, label %sc_end_45, label %sc_rhs_44
sc_rhs_44:
  %r163 = load ptr, ptr %r67
  %r164 = call i8 @bs_str_eq(ptr %r163, ptr @.str_29)
  %r165 = icmp ne i8 %r164, 0
  store i1 %r165, ptr %r145
  br label %sc_end_45
sc_end_45:
  %r166 = load i1, ptr %r145
  store i1 %r166, ptr %r144
  br i1 %r166, label %sc_end_47, label %sc_rhs_46
sc_rhs_46:
  %r167 = load ptr, ptr %r67
  %r168 = call i8 @bs_str_eq(ptr %r167, ptr @.str_30)
  %r169 = icmp ne i8 %r168, 0
  store i1 %r169, ptr %r144
  br label %sc_end_47
sc_end_47:
  %r170 = load i1, ptr %r144
  store i1 %r170, ptr %r143
  br i1 %r170, label %sc_end_49, label %sc_rhs_48
sc_rhs_48:
  %r171 = load ptr, ptr %r67
  %r172 = call i8 @bs_str_eq(ptr %r171, ptr @.str_31)
  %r173 = icmp ne i8 %r172, 0
  store i1 %r173, ptr %r143
  br label %sc_end_49
sc_end_49:
  %r174 = load i1, ptr %r143
  store i1 %r174, ptr %r142
  br i1 %r174, label %sc_end_51, label %sc_rhs_50
sc_rhs_50:
  %r175 = load ptr, ptr %r67
  %r176 = call i8 @bs_str_eq(ptr %r175, ptr @.str_32)
  %r177 = icmp ne i8 %r176, 0
  store i1 %r177, ptr %r142
  br label %sc_end_51
sc_end_51:
  %r178 = load i1, ptr %r142
  store i1 %r178, ptr %r141
  br i1 %r178, label %sc_end_53, label %sc_rhs_52
sc_rhs_52:
  %r179 = load ptr, ptr %r67
  %r180 = call i8 @bs_str_eq(ptr %r179, ptr @.str_33)
  %r181 = icmp ne i8 %r180, 0
  store i1 %r181, ptr %r141
  br label %sc_end_53
sc_end_53:
  %r182 = load i1, ptr %r141
  store i64 0, ptr %r183
  br i1 %r182, label %if_t_54, label %if_e_55
if_t_54:
  %r184 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r185 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r185)
  %r186 = getelementptr inbounds i8, ptr %r184, i64 16
  store ptr %r185, ptr %r186
  call void @bs_inc_rc(ptr @.str_5)
  %r187 = getelementptr inbounds i8, ptr %r184, i64 24
  store ptr @.str_5, ptr %r187
  %r188 = load ptr, ptr %r4
  %r189 = icmp ne ptr %r188, %r184
  br i1 %r189, label %arc_d_57, label %arc_s_58
arc_d_57:
  call void @bs_dec_rc(ptr %r188)
  br label %arc_s_58
arc_s_58:
  ret ptr %r184
if_e_55:
  br label %if_x_56
if_x_56:
  %r190 = load i64, ptr %r183
  %r191 = inttoptr i64 %r190 to ptr
  %r192 = load ptr, ptr %r4
  %r193 = getelementptr inbounds i8, ptr %r192, i64 88
  %r194 = load ptr, ptr %r193
  %r195 = load ptr, ptr %r67
  %r196 = call i8 @bs_map_has(ptr %r194, ptr %r195)
  %r197 = icmp ne i8 %r196, 0
  store i64 0, ptr %r198
  br i1 %r197, label %if_t_59, label %if_e_60
if_t_59:
  %r199 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r200 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r200)
  %r201 = getelementptr inbounds i8, ptr %r199, i64 16
  store ptr %r200, ptr %r201
  %r202 = load ptr, ptr %r67
  call void @bs_inc_rc(ptr %r202)
  %r203 = getelementptr inbounds i8, ptr %r199, i64 24
  store ptr %r202, ptr %r203
  %r204 = load ptr, ptr %r4
  %r205 = icmp ne ptr %r204, %r199
  br i1 %r205, label %arc_d_62, label %arc_s_63
arc_d_62:
  call void @bs_dec_rc(ptr %r204)
  br label %arc_s_63
arc_s_63:
  ret ptr %r199
if_e_60:
  br label %if_x_61
if_x_61:
  %r206 = load i64, ptr %r198
  %r207 = inttoptr i64 %r206 to ptr
  %r208 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r209 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r209)
  %r210 = getelementptr inbounds i8, ptr %r208, i64 16
  store ptr %r209, ptr %r210
  call void @bs_inc_rc(ptr @.str_5)
  %r211 = getelementptr inbounds i8, ptr %r208, i64 24
  store ptr @.str_5, ptr %r211
  %r212 = ptrtoint ptr %r208 to i64
  store i64 %r212, ptr %r69
  br label %if_x_16
if_e_15:
  br label %if_x_16
if_x_16:
  %r213 = load i64, ptr %r69
  %r214 = inttoptr i64 %r213 to ptr
  %r215 = ptrtoint ptr %r214 to i64
  store i64 %r215, ptr %r6
  br label %m_end_1
m_next_13:
  %r216 = getelementptr inbounds i8, ptr %r5, i64 16
  %r217 = load i64, ptr %r216
  %r218 = icmp eq i64 %r217, 16
  br i1 %r218, label %m_arm_64, label %m_next_65
m_arm_64:
  %r219 = getelementptr inbounds i8, ptr %r5, i64 24
  %r220 = load i64, ptr %r219
  %r222 = inttoptr i64 %r220 to ptr
  store ptr %r222, ptr %r221
  %r223 = getelementptr inbounds i8, ptr %r5, i64 32
  %r224 = load i64, ptr %r223
  %r226 = inttoptr i64 %r224 to ptr
  store ptr %r226, ptr %r225
  store i64 0, ptr %r227
  br i1 true, label %if_t_66, label %if_e_67
if_t_66:
  %r228 = load ptr, ptr %r4
  %r229 = load ptr, ptr %r225
  %r230 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r228, ptr %r229)
  store ptr %r230, ptr %r231
  %r232 = load ptr, ptr %r221
  %r233 = call i8 @bs_str_eq(ptr %r232, ptr @.str_34)
  %r234 = icmp ne i8 %r233, 0
  store i64 0, ptr %r235
  br i1 %r234, label %if_t_69, label %if_e_70
if_t_69:
  %r236 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r237 = load ptr, ptr %r231
  %r238 = getelementptr inbounds i8, ptr %r237, i64 16
  %r239 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr %r239)
  %r240 = getelementptr inbounds i8, ptr %r236, i64 16
  store ptr %r239, ptr %r240
  call void @bs_inc_rc(ptr @.str_24)
  %r241 = getelementptr inbounds i8, ptr %r236, i64 24
  store ptr @.str_24, ptr %r241
  %r242 = load ptr, ptr %r231
  %r243 = icmp ne ptr %r242, %r236
  br i1 %r243, label %arc_d_72, label %arc_s_73
arc_d_72:
  call void @bs_dec_rc(ptr %r242)
  br label %arc_s_73
arc_s_73:
  %r244 = load ptr, ptr %r4
  %r245 = icmp ne ptr %r244, %r236
  br i1 %r245, label %arc_d_74, label %arc_s_75
arc_d_74:
  call void @bs_dec_rc(ptr %r244)
  br label %arc_s_75
arc_s_75:
  ret ptr %r236
if_e_70:
  br label %if_x_71
if_x_71:
  %r246 = load i64, ptr %r235
  %r247 = inttoptr i64 %r246 to ptr
  %r248 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r249 = load ptr, ptr %r231
  %r250 = getelementptr inbounds i8, ptr %r249, i64 16
  %r251 = load ptr, ptr %r250
  call void @bs_inc_rc(ptr %r251)
  %r252 = getelementptr inbounds i8, ptr %r248, i64 16
  store ptr %r251, ptr %r252
  %r253 = load ptr, ptr %r231
  %r254 = getelementptr inbounds i8, ptr %r253, i64 24
  %r255 = load ptr, ptr %r254
  call void @bs_inc_rc(ptr %r255)
  %r256 = getelementptr inbounds i8, ptr %r248, i64 24
  store ptr %r255, ptr %r256
  %r257 = load ptr, ptr %r231
  %r258 = icmp ne ptr %r257, %r248
  br i1 %r258, label %arc_d_76, label %arc_s_77
arc_d_76:
  call void @bs_dec_rc(ptr %r257)
  br label %arc_s_77
arc_s_77:
  %r259 = ptrtoint ptr %r248 to i64
  store i64 %r259, ptr %r227
  br label %if_x_68
if_e_67:
  br label %if_x_68
if_x_68:
  %r260 = load i64, ptr %r227
  %r261 = inttoptr i64 %r260 to ptr
  %r262 = ptrtoint ptr %r261 to i64
  store i64 %r262, ptr %r6
  br label %m_end_1
m_next_65:
  %r263 = getelementptr inbounds i8, ptr %r5, i64 16
  %r264 = load i64, ptr %r263
  %r265 = icmp eq i64 %r264, 17
  br i1 %r265, label %m_arm_78, label %m_next_79
m_arm_78:
  %r266 = getelementptr inbounds i8, ptr %r5, i64 24
  %r267 = load i64, ptr %r266
  %r269 = inttoptr i64 %r267 to ptr
  store ptr %r269, ptr %r268
  %r270 = getelementptr inbounds i8, ptr %r5, i64 32
  %r271 = load i64, ptr %r270
  %r273 = inttoptr i64 %r271 to ptr
  store ptr %r273, ptr %r272
  %r274 = getelementptr inbounds i8, ptr %r5, i64 40
  %r275 = load i64, ptr %r274
  %r277 = inttoptr i64 %r275 to ptr
  store ptr %r277, ptr %r276
  store i64 0, ptr %r278
  br i1 true, label %if_t_80, label %if_e_81
if_t_80:
  %r279 = load ptr, ptr %r4
  %r280 = load ptr, ptr %r272
  %r281 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r279, ptr %r280)
  store ptr %r281, ptr %r282
  %r283 = load ptr, ptr %r282
  %r284 = getelementptr inbounds i8, ptr %r283, i64 16
  %r285 = load ptr, ptr %r284
  %r286 = load ptr, ptr %r276
  %r287 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r285, ptr %r286)
  store ptr %r287, ptr %r288
  %r296 = load ptr, ptr %r268
  %r297 = call i8 @bs_str_eq(ptr %r296, ptr @.str_35)
  %r298 = icmp ne i8 %r297, 0
  store i1 %r298, ptr %r295
  br i1 %r298, label %sc_end_84, label %sc_rhs_83
sc_rhs_83:
  %r299 = load ptr, ptr %r268
  %r300 = call i8 @bs_str_eq(ptr %r299, ptr @.str_36)
  %r301 = icmp ne i8 %r300, 0
  store i1 %r301, ptr %r295
  br label %sc_end_84
sc_end_84:
  %r302 = load i1, ptr %r295
  store i1 %r302, ptr %r294
  br i1 %r302, label %sc_end_86, label %sc_rhs_85
sc_rhs_85:
  %r303 = load ptr, ptr %r268
  %r304 = call i8 @bs_str_eq(ptr %r303, ptr @.str_4)
  %r305 = icmp ne i8 %r304, 0
  store i1 %r305, ptr %r294
  br label %sc_end_86
sc_end_86:
  %r306 = load i1, ptr %r294
  store i1 %r306, ptr %r293
  br i1 %r306, label %sc_end_88, label %sc_rhs_87
sc_rhs_87:
  %r307 = load ptr, ptr %r268
  %r308 = call i8 @bs_str_eq(ptr %r307, ptr @.str_37)
  %r309 = icmp ne i8 %r308, 0
  store i1 %r309, ptr %r293
  br label %sc_end_88
sc_end_88:
  %r310 = load i1, ptr %r293
  store i1 %r310, ptr %r292
  br i1 %r310, label %sc_end_90, label %sc_rhs_89
sc_rhs_89:
  %r311 = load ptr, ptr %r268
  %r312 = call i8 @bs_str_eq(ptr %r311, ptr @.str_13)
  %r313 = icmp ne i8 %r312, 0
  store i1 %r313, ptr %r292
  br label %sc_end_90
sc_end_90:
  %r314 = load i1, ptr %r292
  store i1 %r314, ptr %r291
  br i1 %r314, label %sc_end_92, label %sc_rhs_91
sc_rhs_91:
  %r315 = load ptr, ptr %r268
  %r316 = call i8 @bs_str_eq(ptr %r315, ptr @.str_38)
  %r317 = icmp ne i8 %r316, 0
  store i1 %r317, ptr %r291
  br label %sc_end_92
sc_end_92:
  %r318 = load i1, ptr %r291
  store i1 %r318, ptr %r290
  br i1 %r318, label %sc_end_94, label %sc_rhs_93
sc_rhs_93:
  %r319 = load ptr, ptr %r268
  %r320 = call i8 @bs_str_eq(ptr %r319, ptr @.str_39)
  %r321 = icmp ne i8 %r320, 0
  store i1 %r321, ptr %r290
  br label %sc_end_94
sc_end_94:
  %r322 = load i1, ptr %r290
  store i1 %r322, ptr %r289
  br i1 %r322, label %sc_end_96, label %sc_rhs_95
sc_rhs_95:
  %r323 = load ptr, ptr %r268
  %r324 = call i8 @bs_str_eq(ptr %r323, ptr @.str_40)
  %r325 = icmp ne i8 %r324, 0
  store i1 %r325, ptr %r289
  br label %sc_end_96
sc_end_96:
  %r326 = load i1, ptr %r289
  store i64 0, ptr %r327
  br i1 %r326, label %if_t_97, label %if_e_98
if_t_97:
  %r328 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r329 = load ptr, ptr %r288
  %r330 = getelementptr inbounds i8, ptr %r329, i64 16
  %r331 = load ptr, ptr %r330
  call void @bs_inc_rc(ptr %r331)
  %r332 = getelementptr inbounds i8, ptr %r328, i64 16
  store ptr %r331, ptr %r332
  call void @bs_inc_rc(ptr @.str_24)
  %r333 = getelementptr inbounds i8, ptr %r328, i64 24
  store ptr @.str_24, ptr %r333
  %r334 = load ptr, ptr %r288
  %r335 = icmp ne ptr %r334, %r328
  br i1 %r335, label %arc_d_100, label %arc_s_101
arc_d_100:
  call void @bs_dec_rc(ptr %r334)
  br label %arc_s_101
arc_s_101:
  %r336 = load ptr, ptr %r282
  %r337 = icmp ne ptr %r336, %r328
  br i1 %r337, label %arc_d_102, label %arc_s_103
arc_d_102:
  call void @bs_dec_rc(ptr %r336)
  br label %arc_s_103
arc_s_103:
  %r338 = load ptr, ptr %r4
  %r339 = icmp ne ptr %r338, %r328
  br i1 %r339, label %arc_d_104, label %arc_s_105
arc_d_104:
  call void @bs_dec_rc(ptr %r338)
  br label %arc_s_105
arc_s_105:
  ret ptr %r328
if_e_98:
  br label %if_x_99
if_x_99:
  %r340 = load i64, ptr %r327
  %r341 = inttoptr i64 %r340 to ptr
  %r343 = load ptr, ptr %r268
  %r344 = call i8 @bs_str_eq(ptr %r343, ptr @.str_41)
  %r345 = icmp ne i8 %r344, 0
  store i1 %r345, ptr %r342
  br i1 %r345, label %sc_rhs_106, label %sc_end_107
sc_rhs_106:
  %r347 = load ptr, ptr %r282
  %r348 = getelementptr inbounds i8, ptr %r347, i64 24
  %r349 = load ptr, ptr %r348
  %r350 = call i8 @bs_str_eq(ptr %r349, ptr @.str_25)
  %r351 = icmp ne i8 %r350, 0
  store i1 %r351, ptr %r346
  br i1 %r351, label %sc_end_109, label %sc_rhs_108
sc_rhs_108:
  %r352 = load ptr, ptr %r288
  %r353 = getelementptr inbounds i8, ptr %r352, i64 24
  %r354 = load ptr, ptr %r353
  %r355 = call i8 @bs_str_eq(ptr %r354, ptr @.str_25)
  %r356 = icmp ne i8 %r355, 0
  store i1 %r356, ptr %r346
  br label %sc_end_109
sc_end_109:
  %r357 = load i1, ptr %r346
  store i1 %r357, ptr %r342
  br label %sc_end_107
sc_end_107:
  %r358 = load i1, ptr %r342
  store i64 0, ptr %r359
  br i1 %r358, label %if_t_110, label %if_e_111
if_t_110:
  %r360 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r361 = load ptr, ptr %r288
  %r362 = getelementptr inbounds i8, ptr %r361, i64 16
  %r363 = load ptr, ptr %r362
  call void @bs_inc_rc(ptr %r363)
  %r364 = getelementptr inbounds i8, ptr %r360, i64 16
  store ptr %r363, ptr %r364
  call void @bs_inc_rc(ptr @.str_25)
  %r365 = getelementptr inbounds i8, ptr %r360, i64 24
  store ptr @.str_25, ptr %r365
  %r366 = load ptr, ptr %r288
  %r367 = icmp ne ptr %r366, %r360
  br i1 %r367, label %arc_d_113, label %arc_s_114
arc_d_113:
  call void @bs_dec_rc(ptr %r366)
  br label %arc_s_114
arc_s_114:
  %r368 = load ptr, ptr %r282
  %r369 = icmp ne ptr %r368, %r360
  br i1 %r369, label %arc_d_115, label %arc_s_116
arc_d_115:
  call void @bs_dec_rc(ptr %r368)
  br label %arc_s_116
arc_s_116:
  %r370 = load ptr, ptr %r4
  %r371 = icmp ne ptr %r370, %r360
  br i1 %r371, label %arc_d_117, label %arc_s_118
arc_d_117:
  call void @bs_dec_rc(ptr %r370)
  br label %arc_s_118
arc_s_118:
  ret ptr %r360
if_e_111:
  br label %if_x_112
if_x_112:
  %r372 = load i64, ptr %r359
  %r373 = inttoptr i64 %r372 to ptr
  %r374 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r375 = load ptr, ptr %r288
  %r376 = getelementptr inbounds i8, ptr %r375, i64 16
  %r377 = load ptr, ptr %r376
  call void @bs_inc_rc(ptr %r377)
  %r378 = getelementptr inbounds i8, ptr %r374, i64 16
  store ptr %r377, ptr %r378
  %r379 = load ptr, ptr %r282
  %r380 = getelementptr inbounds i8, ptr %r379, i64 24
  %r381 = load ptr, ptr %r380
  call void @bs_inc_rc(ptr %r381)
  %r382 = getelementptr inbounds i8, ptr %r374, i64 24
  store ptr %r381, ptr %r382
  %r383 = load ptr, ptr %r288
  %r384 = icmp ne ptr %r383, %r374
  br i1 %r384, label %arc_d_119, label %arc_s_120
arc_d_119:
  call void @bs_dec_rc(ptr %r383)
  br label %arc_s_120
arc_s_120:
  %r385 = load ptr, ptr %r282
  %r386 = icmp ne ptr %r385, %r374
  br i1 %r386, label %arc_d_121, label %arc_s_122
arc_d_121:
  call void @bs_dec_rc(ptr %r385)
  br label %arc_s_122
arc_s_122:
  %r387 = ptrtoint ptr %r374 to i64
  store i64 %r387, ptr %r278
  br label %if_x_82
if_e_81:
  br label %if_x_82
if_x_82:
  %r388 = load i64, ptr %r278
  %r389 = inttoptr i64 %r388 to ptr
  %r390 = ptrtoint ptr %r389 to i64
  store i64 %r390, ptr %r6
  br label %m_end_1
m_next_79:
  %r391 = getelementptr inbounds i8, ptr %r5, i64 16
  %r392 = load i64, ptr %r391
  %r393 = icmp eq i64 %r392, 19
  br i1 %r393, label %m_arm_123, label %m_next_124
m_arm_123:
  %r394 = getelementptr inbounds i8, ptr %r5, i64 24
  %r395 = load i64, ptr %r394
  %r397 = inttoptr i64 %r395 to ptr
  store ptr %r397, ptr %r396
  %r398 = getelementptr inbounds i8, ptr %r5, i64 32
  %r399 = load i64, ptr %r398
  %r401 = inttoptr i64 %r399 to ptr
  store ptr %r401, ptr %r400
  store i64 0, ptr %r402
  br i1 true, label %if_t_125, label %if_e_126
if_t_125:
  %r403 = load ptr, ptr %r396
  store i64 0, ptr %r404
  %r405 = getelementptr inbounds i8, ptr %r403, i64 16
  %r406 = load i64, ptr %r405
  %r407 = icmp eq i64 %r406, 15
  br i1 %r407, label %m_arm_129, label %m_next_130
m_arm_129:
  %r408 = getelementptr inbounds i8, ptr %r403, i64 24
  %r409 = load i64, ptr %r408
  %r411 = inttoptr i64 %r409 to ptr
  store ptr %r411, ptr %r410
  store i64 0, ptr %r412
  br i1 true, label %if_t_131, label %if_e_132
if_t_131:
  %r413 = load ptr, ptr %r410
  %r414 = call ptr @bs_str_concat(ptr %r413, ptr @.str_42)
  %r415 = load ptr, ptr %r400
  %r416 = call ptr @bs_str_concat(ptr %r414, ptr %r415)
  store ptr %r416, ptr %r417
  %r418 = load ptr, ptr %r4
  %r419 = getelementptr inbounds i8, ptr %r418, i64 96
  %r420 = load ptr, ptr %r419
  %r421 = load ptr, ptr %r417
  %r422 = call i8 @bs_map_has(ptr %r420, ptr %r421)
  %r423 = icmp ne i8 %r422, 0
  store i64 0, ptr %r424
  br i1 %r423, label %if_t_134, label %if_e_135
if_t_134:
  %r425 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r426 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r426)
  %r427 = getelementptr inbounds i8, ptr %r425, i64 16
  store ptr %r426, ptr %r427
  %r428 = load ptr, ptr %r4
  %r429 = getelementptr inbounds i8, ptr %r428, i64 96
  %r430 = load ptr, ptr %r429
  %r431 = load ptr, ptr %r417
  %r432 = call ptr @bs_map_get(ptr %r430, ptr %r431)
  %r433 = getelementptr inbounds i8, ptr %r432, i64 16
  %r434 = load i64, ptr %r433
  %r435 = icmp eq i64 %r434, 0
  br i1 %r435, label %coal_fb_137, label %coal_ok_138
coal_fb_137:
  %r437 = load ptr, ptr %r410
  store ptr %r437, ptr %r436
  br label %coal_end_139
coal_ok_138:
  %r438 = getelementptr inbounds i8, ptr %r432, i64 24
  %r439 = load i64, ptr %r438
  %r440 = inttoptr i64 %r439 to ptr
  store ptr %r440, ptr %r436
  br label %coal_end_139
coal_end_139:
  %r441 = load ptr, ptr %r436
  call void @bs_inc_rc(ptr %r441)
  %r442 = getelementptr inbounds i8, ptr %r425, i64 24
  store ptr %r441, ptr %r442
  %r443 = load ptr, ptr %r4
  %r444 = icmp ne ptr %r443, %r425
  br i1 %r444, label %arc_d_140, label %arc_s_141
arc_d_140:
  call void @bs_dec_rc(ptr %r443)
  br label %arc_s_141
arc_s_141:
  ret ptr %r425
if_e_135:
  br label %if_x_136
if_x_136:
  %r445 = load i64, ptr %r424
  %r446 = inttoptr i64 %r445 to ptr
  call void @bs_inc_rc(ptr %r446)
  %r447 = ptrtoint ptr %r446 to i64
  store i64 %r447, ptr %r412
  br label %if_x_133
if_e_132:
  br label %if_x_133
if_x_133:
  %r448 = load i64, ptr %r412
  %r449 = inttoptr i64 %r448 to ptr
  %r450 = ptrtoint ptr %r449 to i64
  store i64 %r450, ptr %r404
  br label %m_end_128
m_next_130:
  store i64 0, ptr %r451
  br i1 true, label %if_t_142, label %if_e_143
if_t_142:
  store i64 0, ptr %r451
  br label %if_x_144
if_e_143:
  br label %if_x_144
if_x_144:
  %r452 = load i64, ptr %r451
  store i64 %r452, ptr %r404
  br label %m_end_128
m_end_128:
  %r453 = load i64, ptr %r404
  %r454 = inttoptr i64 %r453 to ptr
  %r455 = load ptr, ptr %r4
  %r456 = load ptr, ptr %r396
  %r457 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r455, ptr %r456)
  store ptr %r457, ptr %r458
  %r459 = load ptr, ptr %r458
  %r460 = getelementptr inbounds i8, ptr %r459, i64 16
  %r461 = load ptr, ptr %r460
  call void @bs_inc_rc(ptr %r461)
  store ptr %r461, ptr %r4
  %r462 = load ptr, ptr %r4
  %r463 = getelementptr inbounds i8, ptr %r462, i64 88
  %r464 = load ptr, ptr %r463
  %r465 = load ptr, ptr %r458
  %r466 = getelementptr inbounds i8, ptr %r465, i64 24
  %r467 = load ptr, ptr %r466
  %r468 = call i8 @bs_map_has(ptr %r464, ptr %r467)
  %r469 = icmp ne i8 %r468, 0
  store i64 0, ptr %r470
  br i1 %r469, label %if_t_145, label %if_e_146
if_t_145:
  %r471 = load ptr, ptr %r4
  %r472 = getelementptr inbounds i8, ptr %r471, i64 88
  %r473 = load ptr, ptr %r472
  %r474 = load ptr, ptr %r458
  %r475 = getelementptr inbounds i8, ptr %r474, i64 24
  %r476 = load ptr, ptr %r475
  %r477 = call ptr @bs_map_get(ptr %r473, ptr %r476)
  %r478 = getelementptr inbounds i8, ptr %r477, i64 16
  %r479 = load i64, ptr %r478
  %r480 = icmp eq i64 %r479, 0
  br i1 %r480, label %coal_fb_148, label %coal_ok_149
coal_fb_148:
  %r482 = call ptr @bs_list_alloc(i64 0)
  store ptr %r482, ptr %r481
  br label %coal_end_150
coal_ok_149:
  %r483 = getelementptr inbounds i8, ptr %r477, i64 24
  %r484 = load i64, ptr %r483
  %r485 = inttoptr i64 %r484 to ptr
  store ptr %r485, ptr %r481
  br label %coal_end_150
coal_end_150:
  %r486 = load ptr, ptr %r481
  store ptr %r486, ptr %r487
  call void @bs_inc_rc(ptr %r486)
  %r488 = call ptr @bs_list_alloc(i64 0)
  store ptr %r488, ptr %r489
  %r490 = load ptr, ptr %r487
  %r491 = getelementptr inbounds i8, ptr %r490, i64 12
  %r492 = load i32, ptr %r491
  %r493 = zext i32 %r492 to i64
  %r494 = getelementptr inbounds i8, ptr %r490, i64 24
  %r495 = load ptr, ptr %r494
  store i64 0, ptr %r496
  br label %f_c_151
f_c_151:
  %r498 = load i64, ptr %r496
  %r499 = icmp slt i64 %r498, %r493
  br i1 %r499, label %f_b_152, label %f_e_154
f_b_152:
  %r500 = getelementptr inbounds i64, ptr %r495, i64 %r498
  %r501 = load i64, ptr %r500
  %r502 = inttoptr i64 %r501 to ptr
  store ptr %r502, ptr %r497
  %r503 = load ptr, ptr %r497
  %r504 = getelementptr inbounds i8, ptr %r503, i64 16
  %r505 = load ptr, ptr %r504
  %r506 = load ptr, ptr %r400
  %r507 = call i8 @bs_str_eq(ptr %r505, ptr %r506)
  %r508 = icmp ne i8 %r507, 0
  store i64 0, ptr %r509
  br i1 %r508, label %if_t_155, label %if_e_156
if_t_155:
  %r510 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r511 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r511)
  %r512 = getelementptr inbounds i8, ptr %r510, i64 16
  store ptr %r511, ptr %r512
  %r513 = load ptr, ptr %r497
  %r514 = getelementptr inbounds i8, ptr %r513, i64 24
  %r515 = load ptr, ptr %r514
  call void @bs_inc_rc(ptr %r515)
  %r516 = getelementptr inbounds i8, ptr %r510, i64 24
  store ptr %r515, ptr %r516
  %r517 = load ptr, ptr %r489
  %r518 = icmp ne ptr %r517, %r510
  br i1 %r518, label %arc_d_158, label %arc_s_159
arc_d_158:
  call void @bs_dec_rc(ptr %r517)
  br label %arc_s_159
arc_s_159:
  %r519 = load ptr, ptr %r487
  %r520 = icmp ne ptr %r519, %r510
  br i1 %r520, label %arc_d_160, label %arc_s_161
arc_d_160:
  call void @bs_dec_rc(ptr %r519)
  br label %arc_s_161
arc_s_161:
  %r521 = load ptr, ptr %r458
  %r522 = icmp ne ptr %r521, %r510
  br i1 %r522, label %arc_d_162, label %arc_s_163
arc_d_162:
  call void @bs_dec_rc(ptr %r521)
  br label %arc_s_163
arc_s_163:
  %r523 = load ptr, ptr %r4
  %r524 = icmp ne ptr %r523, %r510
  br i1 %r524, label %arc_d_164, label %arc_s_165
arc_d_164:
  call void @bs_dec_rc(ptr %r523)
  br label %arc_s_165
arc_s_165:
  ret ptr %r510
if_e_156:
  br label %if_x_157
if_x_157:
  %r525 = load i64, ptr %r509
  %r526 = inttoptr i64 %r525 to ptr
  %r527 = load ptr, ptr %r489
  %r528 = load ptr, ptr %r497
  %r529 = getelementptr inbounds i8, ptr %r528, i64 16
  %r530 = load ptr, ptr %r529
  call void @bs_inc_rc(ptr %r530)
  %r531 = ptrtoint ptr %r530 to i64
  %r532 = call ptr @bs_list_push(ptr %r527, i64 %r531)
  store ptr %r532, ptr %r489
  br label %f_s_153
f_s_153:
  %r533 = add i64 %r498, 1
  store i64 %r533, ptr %r496
  br label %f_c_151
f_e_154:
  %r534 = load ptr, ptr %r400
  %r535 = load ptr, ptr %r489
  %r536 = call ptr @bs_fn_core_check_bs_suggest_similar(ptr %r534, ptr %r535)
  store ptr %r536, ptr %r537
  %r538 = load ptr, ptr %r4
  %r539 = load ptr, ptr %r4
  %r540 = getelementptr inbounds i8, ptr %r539, i64 16
  %r541 = load ptr, ptr %r540
  %r542 = call ptr @bs_str_concat(ptr @.str_43, ptr %r541)
  %r543 = call ptr @bs_str_concat(ptr %r542, ptr @.str_44)
  %r544 = load ptr, ptr %r4
  %r545 = getelementptr inbounds i8, ptr %r544, i64 24
  %r546 = load ptr, ptr %r545
  %r547 = call ptr @bs_str_concat(ptr %r543, ptr %r546)
  %r548 = call ptr @bs_str_concat(ptr %r547, ptr @.str_45)
  %r549 = load ptr, ptr %r458
  %r550 = getelementptr inbounds i8, ptr %r549, i64 24
  %r551 = load ptr, ptr %r550
  %r552 = call ptr @bs_str_concat(ptr %r548, ptr %r551)
  %r553 = call ptr @bs_str_concat(ptr %r552, ptr @.str_46)
  %r554 = load ptr, ptr %r400
  %r555 = call ptr @bs_str_concat(ptr %r553, ptr %r554)
  %r556 = call ptr @bs_str_concat(ptr %r555, ptr @.str_47)
  %r557 = load ptr, ptr %r537
  %r558 = call ptr @bs_str_concat(ptr %r556, ptr %r557)
  %r559 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r538, ptr %r558)
  store ptr %r559, ptr %r4
  %r560 = load ptr, ptr %r537
  call void @bs_dec_rc(ptr %r560)
  %r561 = load ptr, ptr %r489
  call void @bs_dec_rc(ptr %r561)
  %r562 = load ptr, ptr %r487
  call void @bs_dec_rc(ptr %r562)
  store i64 0, ptr %r470
  br label %if_x_147
if_e_146:
  br label %if_x_147
if_x_147:
  %r563 = load i64, ptr %r470
  %r564 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r565 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r565)
  %r566 = getelementptr inbounds i8, ptr %r564, i64 16
  store ptr %r565, ptr %r566
  call void @bs_inc_rc(ptr @.str_5)
  %r567 = getelementptr inbounds i8, ptr %r564, i64 24
  store ptr @.str_5, ptr %r567
  %r568 = load ptr, ptr %r458
  %r569 = icmp ne ptr %r568, %r564
  br i1 %r569, label %arc_d_166, label %arc_s_167
arc_d_166:
  call void @bs_dec_rc(ptr %r568)
  br label %arc_s_167
arc_s_167:
  %r570 = ptrtoint ptr %r564 to i64
  store i64 %r570, ptr %r402
  br label %if_x_127
if_e_126:
  br label %if_x_127
if_x_127:
  %r571 = load i64, ptr %r402
  %r572 = inttoptr i64 %r571 to ptr
  %r573 = ptrtoint ptr %r572 to i64
  store i64 %r573, ptr %r6
  br label %m_end_1
m_next_124:
  %r574 = getelementptr inbounds i8, ptr %r5, i64 16
  %r575 = load i64, ptr %r574
  %r576 = icmp eq i64 %r575, 20
  br i1 %r576, label %m_arm_168, label %m_next_169
m_arm_168:
  %r577 = getelementptr inbounds i8, ptr %r5, i64 24
  %r578 = load i64, ptr %r577
  %r580 = inttoptr i64 %r578 to ptr
  store ptr %r580, ptr %r579
  %r581 = getelementptr inbounds i8, ptr %r5, i64 32
  %r582 = load i64, ptr %r581
  %r584 = inttoptr i64 %r582 to ptr
  store ptr %r584, ptr %r583
  store i64 0, ptr %r585
  br i1 true, label %if_t_170, label %if_e_171
if_t_170:
  %r586 = load ptr, ptr %r4
  %r587 = load ptr, ptr %r579
  %r588 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r586, ptr %r587)
  store ptr %r588, ptr %r589
  %r590 = load ptr, ptr %r589
  %r591 = getelementptr inbounds i8, ptr %r590, i64 16
  %r592 = load ptr, ptr %r591
  %r593 = load ptr, ptr %r583
  %r594 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r592, ptr %r593)
  store ptr %r594, ptr %r595
  %r596 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r597 = load ptr, ptr %r595
  %r598 = getelementptr inbounds i8, ptr %r597, i64 16
  %r599 = load ptr, ptr %r598
  call void @bs_inc_rc(ptr %r599)
  %r600 = getelementptr inbounds i8, ptr %r596, i64 16
  store ptr %r599, ptr %r600
  %r601 = load ptr, ptr %r589
  %r602 = getelementptr inbounds i8, ptr %r601, i64 24
  %r603 = load ptr, ptr %r602
  %r604 = call ptr @bs_fn_core_check_bs_list_elem_ty(ptr %r603)
  call void @bs_inc_rc(ptr %r604)
  %r605 = getelementptr inbounds i8, ptr %r596, i64 24
  store ptr %r604, ptr %r605
  %r606 = load ptr, ptr %r595
  %r607 = icmp ne ptr %r606, %r596
  br i1 %r607, label %arc_d_173, label %arc_s_174
arc_d_173:
  call void @bs_dec_rc(ptr %r606)
  br label %arc_s_174
arc_s_174:
  %r608 = load ptr, ptr %r589
  %r609 = icmp ne ptr %r608, %r596
  br i1 %r609, label %arc_d_175, label %arc_s_176
arc_d_175:
  call void @bs_dec_rc(ptr %r608)
  br label %arc_s_176
arc_s_176:
  %r610 = ptrtoint ptr %r596 to i64
  store i64 %r610, ptr %r585
  br label %if_x_172
if_e_171:
  br label %if_x_172
if_x_172:
  %r611 = load i64, ptr %r585
  %r612 = inttoptr i64 %r611 to ptr
  %r613 = ptrtoint ptr %r612 to i64
  store i64 %r613, ptr %r6
  br label %m_end_1
m_next_169:
  %r614 = getelementptr inbounds i8, ptr %r5, i64 16
  %r615 = load i64, ptr %r614
  %r616 = icmp eq i64 %r615, 21
  br i1 %r616, label %m_arm_177, label %m_next_178
m_arm_177:
  %r617 = getelementptr inbounds i8, ptr %r5, i64 24
  %r618 = load i64, ptr %r617
  %r620 = inttoptr i64 %r618 to ptr
  store ptr %r620, ptr %r619
  store i64 0, ptr %r621
  br i1 true, label %if_t_179, label %if_e_180
if_t_179:
  store ptr @.str_5, ptr %r622
  store i64 0, ptr %r623
  br label %w_c_182
w_c_182:
  %r624 = load i64, ptr %r623
  %r625 = load ptr, ptr %r619
  %r626 = getelementptr inbounds i8, ptr %r625, i64 12
  %r627 = load i32, ptr %r626
  %r628 = zext i32 %r627 to i64
  %r629 = icmp slt i64 %r624, %r628
  br i1 %r629, label %w_b_183, label %w_e_184
w_b_183:
  %r630 = load ptr, ptr %r4
  %r631 = load ptr, ptr %r619
  %r632 = load i64, ptr %r623
  %r633 = getelementptr inbounds i8, ptr %r631, i64 24
  %r634 = load ptr, ptr %r633
  %r635 = getelementptr inbounds i64, ptr %r634, i64 %r632
  %r636 = load i64, ptr %r635
  %r637 = inttoptr i64 %r636 to ptr
  %r638 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r630, ptr %r637)
  store ptr %r638, ptr %r639
  %r640 = load ptr, ptr %r639
  %r641 = getelementptr inbounds i8, ptr %r640, i64 16
  %r642 = load ptr, ptr %r641
  call void @bs_inc_rc(ptr %r642)
  store ptr %r642, ptr %r4
  %r644 = load i64, ptr %r623
  %r645 = icmp eq i64 %r644, 0
  store i1 %r645, ptr %r643
  br i1 %r645, label %sc_rhs_185, label %sc_end_186
sc_rhs_185:
  %r646 = load ptr, ptr %r639
  %r647 = getelementptr inbounds i8, ptr %r646, i64 24
  %r648 = load ptr, ptr %r647
  %r649 = call i8 @bs_str_eq(ptr %r648, ptr @.str_3)
  %r650 = icmp ne i8 %r649, 0
  %r651 = xor i1 %r650, true
  store i1 %r651, ptr %r643
  br label %sc_end_186
sc_end_186:
  %r652 = load i1, ptr %r643
  store i64 0, ptr %r653
  br i1 %r652, label %if_t_187, label %if_e_188
if_t_187:
  %r654 = load ptr, ptr %r639
  %r655 = getelementptr inbounds i8, ptr %r654, i64 24
  %r656 = load ptr, ptr %r655
  call void @bs_inc_rc(ptr %r656)
  store ptr %r656, ptr %r622
  store i64 0, ptr %r653
  br label %if_x_189
if_e_188:
  br label %if_x_189
if_x_189:
  %r657 = load i64, ptr %r653
  %r658 = load i64, ptr %r623
  %r659 = add i64 %r658, 1
  store i64 %r659, ptr %r623
  %r660 = load ptr, ptr %r639
  call void @bs_dec_rc(ptr %r660)
  br label %w_c_182
w_e_184:
  %r661 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r662 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r662)
  %r663 = getelementptr inbounds i8, ptr %r661, i64 16
  store ptr %r662, ptr %r663
  %r664 = load ptr, ptr %r622
  %r665 = call ptr @bs_str_concat(ptr @.str_8, ptr %r664)
  %r666 = call ptr @bs_str_concat(ptr %r665, ptr @.str_13)
  call void @bs_inc_rc(ptr %r666)
  %r667 = getelementptr inbounds i8, ptr %r661, i64 24
  store ptr %r666, ptr %r667
  %r668 = ptrtoint ptr %r661 to i64
  store i64 %r668, ptr %r621
  br label %if_x_181
if_e_180:
  br label %if_x_181
if_x_181:
  %r669 = load i64, ptr %r621
  %r670 = inttoptr i64 %r669 to ptr
  %r671 = ptrtoint ptr %r670 to i64
  store i64 %r671, ptr %r6
  br label %m_end_1
m_next_178:
  %r672 = getelementptr inbounds i8, ptr %r5, i64 16
  %r673 = load i64, ptr %r672
  %r674 = icmp eq i64 %r673, 22
  br i1 %r674, label %m_arm_190, label %m_next_191
m_arm_190:
  %r675 = getelementptr inbounds i8, ptr %r5, i64 24
  %r676 = load i64, ptr %r675
  %r678 = inttoptr i64 %r676 to ptr
  store ptr %r678, ptr %r677
  %r679 = getelementptr inbounds i8, ptr %r5, i64 32
  %r680 = load i64, ptr %r679
  %r682 = inttoptr i64 %r680 to ptr
  store ptr %r682, ptr %r681
  %r683 = getelementptr inbounds i8, ptr %r5, i64 40
  %r684 = load i64, ptr %r683
  %r686 = inttoptr i64 %r684 to ptr
  store ptr %r686, ptr %r685
  store i64 0, ptr %r687
  br i1 true, label %if_t_192, label %if_e_193
if_t_192:
  %r688 = load ptr, ptr %r685
  %r689 = getelementptr inbounds i8, ptr %r688, i64 12
  %r690 = load i32, ptr %r689
  %r691 = zext i32 %r690 to i64
  %r692 = getelementptr inbounds i8, ptr %r688, i64 24
  %r693 = load ptr, ptr %r692
  store i64 0, ptr %r694
  br label %f_c_195
f_c_195:
  %r696 = load i64, ptr %r694
  %r697 = icmp slt i64 %r696, %r691
  br i1 %r697, label %f_b_196, label %f_e_198
f_b_196:
  %r698 = getelementptr inbounds i64, ptr %r693, i64 %r696
  %r699 = load i64, ptr %r698
  %r700 = inttoptr i64 %r699 to ptr
  store ptr %r700, ptr %r695
  %r701 = load ptr, ptr %r4
  %r702 = load ptr, ptr %r695
  %r703 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r701, ptr %r702)
  store ptr %r703, ptr %r704
  %r705 = load ptr, ptr %r704
  %r706 = getelementptr inbounds i8, ptr %r705, i64 16
  %r707 = load ptr, ptr %r706
  call void @bs_inc_rc(ptr %r707)
  store ptr %r707, ptr %r4
  %r708 = load ptr, ptr %r704
  call void @bs_dec_rc(ptr %r708)
  br label %f_s_197
f_s_197:
  %r709 = add i64 %r696, 1
  store i64 %r709, ptr %r694
  br label %f_c_195
f_e_198:
  %r710 = load ptr, ptr %r677
  %r711 = call ptr @bs_fn_core_check_bs_base_ty(ptr %r710)
  store ptr %r711, ptr %r712
  %r713 = load ptr, ptr %r4
  %r714 = getelementptr inbounds i8, ptr %r713, i64 88
  %r715 = load ptr, ptr %r714
  %r716 = load ptr, ptr %r712
  %r717 = call i8 @bs_map_has(ptr %r715, ptr %r716)
  %r718 = icmp ne i8 %r717, 0
  %r720 = xor i1 %r718, true
  store i64 0, ptr %r721
  br i1 %r720, label %if_t_199, label %if_e_200
if_t_199:
  %r722 = load ptr, ptr %r712
  %r723 = load ptr, ptr %r4
  %r724 = getelementptr inbounds i8, ptr %r723, i64 88
  %r725 = load ptr, ptr %r724
  %r726 = call ptr @bs_map_keys(ptr %r725)
  %r727 = call ptr @bs_fn_core_check_bs_suggest_similar(ptr %r722, ptr %r726)
  store ptr %r727, ptr %r728
  %r729 = load ptr, ptr %r4
  %r730 = load ptr, ptr %r4
  %r731 = getelementptr inbounds i8, ptr %r730, i64 16
  %r732 = load ptr, ptr %r731
  %r733 = call ptr @bs_str_concat(ptr @.str_43, ptr %r732)
  %r734 = call ptr @bs_str_concat(ptr %r733, ptr @.str_44)
  %r735 = load ptr, ptr %r4
  %r736 = getelementptr inbounds i8, ptr %r735, i64 24
  %r737 = load ptr, ptr %r736
  %r738 = call ptr @bs_str_concat(ptr %r734, ptr %r737)
  %r739 = call ptr @bs_str_concat(ptr %r738, ptr @.str_48)
  %r740 = load ptr, ptr %r677
  %r741 = call ptr @bs_str_concat(ptr %r739, ptr %r740)
  %r742 = call ptr @bs_str_concat(ptr %r741, ptr @.str_47)
  %r743 = load ptr, ptr %r728
  %r744 = call ptr @bs_str_concat(ptr %r742, ptr %r743)
  %r745 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r729, ptr %r744)
  store ptr %r745, ptr %r4
  %r746 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r747 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r747)
  %r748 = getelementptr inbounds i8, ptr %r746, i64 16
  store ptr %r747, ptr %r748
  %r749 = load ptr, ptr %r677
  call void @bs_inc_rc(ptr %r749)
  %r750 = getelementptr inbounds i8, ptr %r746, i64 24
  store ptr %r749, ptr %r750
  %r751 = load ptr, ptr %r728
  %r752 = icmp ne ptr %r751, %r746
  br i1 %r752, label %arc_d_202, label %arc_s_203
arc_d_202:
  call void @bs_dec_rc(ptr %r751)
  br label %arc_s_203
arc_s_203:
  %r753 = load ptr, ptr %r712
  %r754 = icmp ne ptr %r753, %r746
  br i1 %r754, label %arc_d_204, label %arc_s_205
arc_d_204:
  call void @bs_dec_rc(ptr %r753)
  br label %arc_s_205
arc_s_205:
  %r755 = load ptr, ptr %r4
  %r756 = icmp ne ptr %r755, %r746
  br i1 %r756, label %arc_d_206, label %arc_s_207
arc_d_206:
  call void @bs_dec_rc(ptr %r755)
  br label %arc_s_207
arc_s_207:
  ret ptr %r746
if_e_200:
  br label %if_x_201
if_x_201:
  %r757 = load i64, ptr %r721
  %r758 = inttoptr i64 %r757 to ptr
  %r759 = load ptr, ptr %r4
  %r760 = getelementptr inbounds i8, ptr %r759, i64 88
  %r761 = load ptr, ptr %r760
  %r762 = load ptr, ptr %r712
  %r763 = call ptr @bs_map_get(ptr %r761, ptr %r762)
  %r764 = getelementptr inbounds i8, ptr %r763, i64 16
  %r765 = load i64, ptr %r764
  %r766 = icmp eq i64 %r765, 0
  br i1 %r766, label %coal_fb_208, label %coal_ok_209
coal_fb_208:
  %r768 = call ptr @bs_list_alloc(i64 0)
  store ptr %r768, ptr %r767
  br label %coal_end_210
coal_ok_209:
  %r769 = getelementptr inbounds i8, ptr %r763, i64 24
  %r770 = load i64, ptr %r769
  %r771 = inttoptr i64 %r770 to ptr
  store ptr %r771, ptr %r767
  br label %coal_end_210
coal_end_210:
  %r772 = load ptr, ptr %r767
  store ptr %r772, ptr %r773
  call void @bs_inc_rc(ptr %r772)
  %r774 = call ptr @bs_list_alloc(i64 0)
  store ptr %r774, ptr %r775
  %r776 = load ptr, ptr %r773
  %r777 = getelementptr inbounds i8, ptr %r776, i64 12
  %r778 = load i32, ptr %r777
  %r779 = zext i32 %r778 to i64
  %r780 = getelementptr inbounds i8, ptr %r776, i64 24
  %r781 = load ptr, ptr %r780
  store i64 0, ptr %r782
  br label %f_c_211
f_c_211:
  %r784 = load i64, ptr %r782
  %r785 = icmp slt i64 %r784, %r779
  br i1 %r785, label %f_b_212, label %f_e_214
f_b_212:
  %r786 = getelementptr inbounds i64, ptr %r781, i64 %r784
  %r787 = load i64, ptr %r786
  %r788 = inttoptr i64 %r787 to ptr
  store ptr %r788, ptr %r783
  %r789 = load ptr, ptr %r775
  %r790 = load ptr, ptr %r783
  %r791 = getelementptr inbounds i8, ptr %r790, i64 16
  %r792 = load ptr, ptr %r791
  call void @bs_inc_rc(ptr %r792)
  %r793 = ptrtoint ptr %r792 to i64
  %r794 = call ptr @bs_list_push(ptr %r789, i64 %r793)
  store ptr %r794, ptr %r775
  br label %f_s_213
f_s_213:
  %r795 = add i64 %r784, 1
  store i64 %r795, ptr %r782
  br label %f_c_211
f_e_214:
  %r796 = load ptr, ptr %r681
  %r797 = getelementptr inbounds i8, ptr %r796, i64 12
  %r798 = load i32, ptr %r797
  %r799 = zext i32 %r798 to i64
  %r800 = getelementptr inbounds i8, ptr %r796, i64 24
  %r801 = load ptr, ptr %r800
  store i64 0, ptr %r802
  br label %f_c_215
f_c_215:
  %r804 = load i64, ptr %r802
  %r805 = icmp slt i64 %r804, %r799
  br i1 %r805, label %f_b_216, label %f_e_218
f_b_216:
  %r806 = getelementptr inbounds i64, ptr %r801, i64 %r804
  %r807 = load i64, ptr %r806
  %r808 = inttoptr i64 %r807 to ptr
  store ptr %r808, ptr %r803
  store i1 false, ptr %r809
  %r810 = load ptr, ptr %r775
  %r811 = getelementptr inbounds i8, ptr %r810, i64 12
  %r812 = load i32, ptr %r811
  %r813 = zext i32 %r812 to i64
  %r814 = getelementptr inbounds i8, ptr %r810, i64 24
  %r815 = load ptr, ptr %r814
  store i64 0, ptr %r816
  br label %f_c_219
f_c_219:
  %r818 = load i64, ptr %r816
  %r819 = icmp slt i64 %r818, %r813
  br i1 %r819, label %f_b_220, label %f_e_222
f_b_220:
  %r820 = getelementptr inbounds i64, ptr %r815, i64 %r818
  %r821 = load i64, ptr %r820
  %r822 = inttoptr i64 %r821 to ptr
  store ptr %r822, ptr %r817
  %r823 = load ptr, ptr %r817
  %r824 = load ptr, ptr %r803
  %r825 = call i8 @bs_str_eq(ptr %r823, ptr %r824)
  %r826 = icmp ne i8 %r825, 0
  store i64 0, ptr %r827
  br i1 %r826, label %if_t_223, label %if_e_224
if_t_223:
  store i1 true, ptr %r809
  br label %f_e_222
if_e_224:
  br label %if_x_225
if_x_225:
  %r828 = load i64, ptr %r827
  br label %f_s_221
f_s_221:
  %r829 = add i64 %r818, 1
  store i64 %r829, ptr %r816
  br label %f_c_219
f_e_222:
  %r830 = load i1, ptr %r809
  %r832 = xor i1 %r830, true
  store i64 0, ptr %r833
  br i1 %r832, label %if_t_226, label %if_e_227
if_t_226:
  %r834 = load ptr, ptr %r803
  %r835 = load ptr, ptr %r775
  %r836 = call ptr @bs_fn_core_check_bs_suggest_similar(ptr %r834, ptr %r835)
  store ptr %r836, ptr %r837
  %r838 = load ptr, ptr %r4
  %r839 = load ptr, ptr %r4
  %r840 = getelementptr inbounds i8, ptr %r839, i64 16
  %r841 = load ptr, ptr %r840
  %r842 = call ptr @bs_str_concat(ptr @.str_43, ptr %r841)
  %r843 = call ptr @bs_str_concat(ptr %r842, ptr @.str_44)
  %r844 = load ptr, ptr %r4
  %r845 = getelementptr inbounds i8, ptr %r844, i64 24
  %r846 = load ptr, ptr %r845
  %r847 = call ptr @bs_str_concat(ptr %r843, ptr %r846)
  %r848 = call ptr @bs_str_concat(ptr %r847, ptr @.str_45)
  %r849 = load ptr, ptr %r677
  %r850 = call ptr @bs_str_concat(ptr %r848, ptr %r849)
  %r851 = call ptr @bs_str_concat(ptr %r850, ptr @.str_46)
  %r852 = load ptr, ptr %r803
  %r853 = call ptr @bs_str_concat(ptr %r851, ptr %r852)
  %r854 = call ptr @bs_str_concat(ptr %r853, ptr @.str_47)
  %r855 = load ptr, ptr %r837
  %r856 = call ptr @bs_str_concat(ptr %r854, ptr %r855)
  %r857 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r838, ptr %r856)
  store ptr %r857, ptr %r4
  %r858 = load ptr, ptr %r837
  call void @bs_dec_rc(ptr %r858)
  store i64 0, ptr %r833
  br label %if_x_228
if_e_227:
  br label %if_x_228
if_x_228:
  %r859 = load i64, ptr %r833
  br label %f_s_217
f_s_217:
  %r860 = add i64 %r804, 1
  store i64 %r860, ptr %r802
  br label %f_c_215
f_e_218:
  %r861 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r862 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r862)
  %r863 = getelementptr inbounds i8, ptr %r861, i64 16
  store ptr %r862, ptr %r863
  %r864 = load ptr, ptr %r677
  call void @bs_inc_rc(ptr %r864)
  %r865 = getelementptr inbounds i8, ptr %r861, i64 24
  store ptr %r864, ptr %r865
  %r866 = load ptr, ptr %r775
  %r867 = icmp ne ptr %r866, %r861
  br i1 %r867, label %arc_d_229, label %arc_s_230
arc_d_229:
  call void @bs_dec_rc(ptr %r866)
  br label %arc_s_230
arc_s_230:
  %r868 = load ptr, ptr %r773
  %r869 = icmp ne ptr %r868, %r861
  br i1 %r869, label %arc_d_231, label %arc_s_232
arc_d_231:
  call void @bs_dec_rc(ptr %r868)
  br label %arc_s_232
arc_s_232:
  %r870 = load ptr, ptr %r712
  %r871 = icmp ne ptr %r870, %r861
  br i1 %r871, label %arc_d_233, label %arc_s_234
arc_d_233:
  call void @bs_dec_rc(ptr %r870)
  br label %arc_s_234
arc_s_234:
  %r872 = ptrtoint ptr %r861 to i64
  store i64 %r872, ptr %r687
  br label %if_x_194
if_e_193:
  br label %if_x_194
if_x_194:
  %r873 = load i64, ptr %r687
  %r874 = inttoptr i64 %r873 to ptr
  %r875 = ptrtoint ptr %r874 to i64
  store i64 %r875, ptr %r6
  br label %m_end_1
m_next_191:
  %r876 = getelementptr inbounds i8, ptr %r5, i64 16
  %r877 = load i64, ptr %r876
  %r878 = icmp eq i64 %r877, 23
  br i1 %r878, label %m_arm_235, label %m_next_236
m_arm_235:
  %r879 = getelementptr inbounds i8, ptr %r5, i64 24
  %r880 = load i64, ptr %r879
  %r882 = inttoptr i64 %r880 to ptr
  store ptr %r882, ptr %r881
  %r883 = getelementptr inbounds i8, ptr %r5, i64 32
  %r884 = load i64, ptr %r883
  %r886 = inttoptr i64 %r884 to ptr
  store ptr %r886, ptr %r885
  %r887 = getelementptr inbounds i8, ptr %r5, i64 40
  %r888 = load i64, ptr %r887
  %r890 = inttoptr i64 %r888 to ptr
  store ptr %r890, ptr %r889
  store i64 0, ptr %r891
  br i1 true, label %if_t_237, label %if_e_238
if_t_237:
  %r892 = load ptr, ptr %r4
  %r893 = load ptr, ptr %r881
  %r894 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r892, ptr %r893)
  store ptr %r894, ptr %r895
  %r896 = load ptr, ptr %r895
  %r897 = getelementptr inbounds i8, ptr %r896, i64 16
  %r898 = load ptr, ptr %r897
  call void @bs_inc_rc(ptr %r898)
  store ptr %r898, ptr %r4
  %r899 = load ptr, ptr %r889
  %r900 = getelementptr inbounds i8, ptr %r899, i64 12
  %r901 = load i32, ptr %r900
  %r902 = zext i32 %r901 to i64
  %r903 = getelementptr inbounds i8, ptr %r899, i64 24
  %r904 = load ptr, ptr %r903
  store i64 0, ptr %r905
  br label %f_c_240
f_c_240:
  %r907 = load i64, ptr %r905
  %r908 = icmp slt i64 %r907, %r902
  br i1 %r908, label %f_b_241, label %f_e_243
f_b_241:
  %r909 = getelementptr inbounds i64, ptr %r904, i64 %r907
  %r910 = load i64, ptr %r909
  %r911 = inttoptr i64 %r910 to ptr
  store ptr %r911, ptr %r906
  %r912 = load ptr, ptr %r4
  %r913 = load ptr, ptr %r906
  %r914 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r912, ptr %r913)
  store ptr %r914, ptr %r915
  %r916 = load ptr, ptr %r915
  %r917 = getelementptr inbounds i8, ptr %r916, i64 16
  %r918 = load ptr, ptr %r917
  call void @bs_inc_rc(ptr %r918)
  store ptr %r918, ptr %r4
  %r919 = load ptr, ptr %r915
  call void @bs_dec_rc(ptr %r919)
  br label %f_s_242
f_s_242:
  %r920 = add i64 %r907, 1
  store i64 %r920, ptr %r905
  br label %f_c_240
f_e_243:
  %r921 = load ptr, ptr %r4
  %r922 = getelementptr inbounds i8, ptr %r921, i64 88
  %r923 = load ptr, ptr %r922
  %r924 = load ptr, ptr %r895
  %r925 = getelementptr inbounds i8, ptr %r924, i64 24
  %r926 = load ptr, ptr %r925
  %r927 = call i8 @bs_map_has(ptr %r923, ptr %r926)
  %r928 = icmp ne i8 %r927, 0
  store i64 0, ptr %r929
  br i1 %r928, label %if_t_244, label %if_e_245
if_t_244:
  %r930 = load ptr, ptr %r4
  %r931 = getelementptr inbounds i8, ptr %r930, i64 88
  %r932 = load ptr, ptr %r931
  %r933 = load ptr, ptr %r895
  %r934 = getelementptr inbounds i8, ptr %r933, i64 24
  %r935 = load ptr, ptr %r934
  %r936 = call ptr @bs_map_get(ptr %r932, ptr %r935)
  %r937 = getelementptr inbounds i8, ptr %r936, i64 16
  %r938 = load i64, ptr %r937
  %r939 = icmp eq i64 %r938, 0
  br i1 %r939, label %coal_fb_247, label %coal_ok_248
coal_fb_247:
  %r941 = call ptr @bs_list_alloc(i64 0)
  store ptr %r941, ptr %r940
  br label %coal_end_249
coal_ok_248:
  %r942 = getelementptr inbounds i8, ptr %r936, i64 24
  %r943 = load i64, ptr %r942
  %r944 = inttoptr i64 %r943 to ptr
  store ptr %r944, ptr %r940
  br label %coal_end_249
coal_end_249:
  %r945 = load ptr, ptr %r940
  store ptr %r945, ptr %r946
  call void @bs_inc_rc(ptr %r945)
  %r947 = call ptr @bs_list_alloc(i64 0)
  store ptr %r947, ptr %r948
  %r949 = load ptr, ptr %r946
  %r950 = getelementptr inbounds i8, ptr %r949, i64 12
  %r951 = load i32, ptr %r950
  %r952 = zext i32 %r951 to i64
  %r953 = getelementptr inbounds i8, ptr %r949, i64 24
  %r954 = load ptr, ptr %r953
  store i64 0, ptr %r955
  br label %f_c_250
f_c_250:
  %r957 = load i64, ptr %r955
  %r958 = icmp slt i64 %r957, %r952
  br i1 %r958, label %f_b_251, label %f_e_253
f_b_251:
  %r959 = getelementptr inbounds i64, ptr %r954, i64 %r957
  %r960 = load i64, ptr %r959
  %r961 = inttoptr i64 %r960 to ptr
  store ptr %r961, ptr %r956
  %r962 = load ptr, ptr %r948
  %r963 = load ptr, ptr %r956
  %r964 = getelementptr inbounds i8, ptr %r963, i64 16
  %r965 = load ptr, ptr %r964
  call void @bs_inc_rc(ptr %r965)
  %r966 = ptrtoint ptr %r965 to i64
  %r967 = call ptr @bs_list_push(ptr %r962, i64 %r966)
  store ptr %r967, ptr %r948
  br label %f_s_252
f_s_252:
  %r968 = add i64 %r957, 1
  store i64 %r968, ptr %r955
  br label %f_c_250
f_e_253:
  %r969 = load ptr, ptr %r885
  %r970 = getelementptr inbounds i8, ptr %r969, i64 12
  %r971 = load i32, ptr %r970
  %r972 = zext i32 %r971 to i64
  %r973 = getelementptr inbounds i8, ptr %r969, i64 24
  %r974 = load ptr, ptr %r973
  store i64 0, ptr %r975
  br label %f_c_254
f_c_254:
  %r977 = load i64, ptr %r975
  %r978 = icmp slt i64 %r977, %r972
  br i1 %r978, label %f_b_255, label %f_e_257
f_b_255:
  %r979 = getelementptr inbounds i64, ptr %r974, i64 %r977
  %r980 = load i64, ptr %r979
  %r981 = inttoptr i64 %r980 to ptr
  store ptr %r981, ptr %r976
  store i1 false, ptr %r982
  %r983 = load ptr, ptr %r948
  %r984 = getelementptr inbounds i8, ptr %r983, i64 12
  %r985 = load i32, ptr %r984
  %r986 = zext i32 %r985 to i64
  %r987 = getelementptr inbounds i8, ptr %r983, i64 24
  %r988 = load ptr, ptr %r987
  store i64 0, ptr %r989
  br label %f_c_258
f_c_258:
  %r991 = load i64, ptr %r989
  %r992 = icmp slt i64 %r991, %r986
  br i1 %r992, label %f_b_259, label %f_e_261
f_b_259:
  %r993 = getelementptr inbounds i64, ptr %r988, i64 %r991
  %r994 = load i64, ptr %r993
  %r995 = inttoptr i64 %r994 to ptr
  store ptr %r995, ptr %r990
  %r996 = load ptr, ptr %r990
  %r997 = load ptr, ptr %r976
  %r998 = call i8 @bs_str_eq(ptr %r996, ptr %r997)
  %r999 = icmp ne i8 %r998, 0
  store i64 0, ptr %r1000
  br i1 %r999, label %if_t_262, label %if_e_263
if_t_262:
  store i1 true, ptr %r982
  br label %f_e_261
if_e_263:
  br label %if_x_264
if_x_264:
  %r1001 = load i64, ptr %r1000
  br label %f_s_260
f_s_260:
  %r1002 = add i64 %r991, 1
  store i64 %r1002, ptr %r989
  br label %f_c_258
f_e_261:
  %r1003 = load i1, ptr %r982
  %r1005 = xor i1 %r1003, true
  store i64 0, ptr %r1006
  br i1 %r1005, label %if_t_265, label %if_e_266
if_t_265:
  %r1007 = load ptr, ptr %r976
  %r1008 = load ptr, ptr %r948
  %r1009 = call ptr @bs_fn_core_check_bs_suggest_similar(ptr %r1007, ptr %r1008)
  store ptr %r1009, ptr %r1010
  %r1011 = load ptr, ptr %r4
  %r1012 = load ptr, ptr %r4
  %r1013 = getelementptr inbounds i8, ptr %r1012, i64 16
  %r1014 = load ptr, ptr %r1013
  %r1015 = call ptr @bs_str_concat(ptr @.str_43, ptr %r1014)
  %r1016 = call ptr @bs_str_concat(ptr %r1015, ptr @.str_44)
  %r1017 = load ptr, ptr %r4
  %r1018 = getelementptr inbounds i8, ptr %r1017, i64 24
  %r1019 = load ptr, ptr %r1018
  %r1020 = call ptr @bs_str_concat(ptr %r1016, ptr %r1019)
  %r1021 = call ptr @bs_str_concat(ptr %r1020, ptr @.str_45)
  %r1022 = load ptr, ptr %r895
  %r1023 = getelementptr inbounds i8, ptr %r1022, i64 24
  %r1024 = load ptr, ptr %r1023
  %r1025 = call ptr @bs_str_concat(ptr %r1021, ptr %r1024)
  %r1026 = call ptr @bs_str_concat(ptr %r1025, ptr @.str_46)
  %r1027 = load ptr, ptr %r976
  %r1028 = call ptr @bs_str_concat(ptr %r1026, ptr %r1027)
  %r1029 = call ptr @bs_str_concat(ptr %r1028, ptr @.str_47)
  %r1030 = load ptr, ptr %r1010
  %r1031 = call ptr @bs_str_concat(ptr %r1029, ptr %r1030)
  %r1032 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1011, ptr %r1031)
  store ptr %r1032, ptr %r4
  %r1033 = load ptr, ptr %r1010
  call void @bs_dec_rc(ptr %r1033)
  store i64 0, ptr %r1006
  br label %if_x_267
if_e_266:
  br label %if_x_267
if_x_267:
  %r1034 = load i64, ptr %r1006
  br label %f_s_256
f_s_256:
  %r1035 = add i64 %r977, 1
  store i64 %r1035, ptr %r975
  br label %f_c_254
f_e_257:
  %r1036 = load ptr, ptr %r948
  call void @bs_dec_rc(ptr %r1036)
  %r1037 = load ptr, ptr %r946
  call void @bs_dec_rc(ptr %r1037)
  store i64 0, ptr %r929
  br label %if_x_246
if_e_245:
  br label %if_x_246
if_x_246:
  %r1038 = load i64, ptr %r929
  %r1039 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1040 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1040)
  %r1041 = getelementptr inbounds i8, ptr %r1039, i64 16
  store ptr %r1040, ptr %r1041
  %r1042 = load ptr, ptr %r895
  %r1043 = getelementptr inbounds i8, ptr %r1042, i64 24
  %r1044 = load ptr, ptr %r1043
  call void @bs_inc_rc(ptr %r1044)
  %r1045 = getelementptr inbounds i8, ptr %r1039, i64 24
  store ptr %r1044, ptr %r1045
  %r1046 = load ptr, ptr %r895
  %r1047 = icmp ne ptr %r1046, %r1039
  br i1 %r1047, label %arc_d_268, label %arc_s_269
arc_d_268:
  call void @bs_dec_rc(ptr %r1046)
  br label %arc_s_269
arc_s_269:
  %r1048 = ptrtoint ptr %r1039 to i64
  store i64 %r1048, ptr %r891
  br label %if_x_239
if_e_238:
  br label %if_x_239
if_x_239:
  %r1049 = load i64, ptr %r891
  %r1050 = inttoptr i64 %r1049 to ptr
  %r1051 = ptrtoint ptr %r1050 to i64
  store i64 %r1051, ptr %r6
  br label %m_end_1
m_next_236:
  %r1052 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1053 = load i64, ptr %r1052
  %r1054 = icmp eq i64 %r1053, 24
  br i1 %r1054, label %m_arm_270, label %m_next_271
m_arm_270:
  %r1055 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1056 = load i64, ptr %r1055
  %r1058 = inttoptr i64 %r1056 to ptr
  store ptr %r1058, ptr %r1057
  %r1059 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1060 = load i64, ptr %r1059
  %r1062 = inttoptr i64 %r1060 to ptr
  store ptr %r1062, ptr %r1061
  store i64 0, ptr %r1063
  br i1 true, label %if_t_272, label %if_e_273
if_t_272:
  %r1064 = load ptr, ptr %r4
  %r1065 = load ptr, ptr %r1057
  %r1066 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1064, ptr %r1065)
  store ptr %r1066, ptr %r1067
  %r1068 = load ptr, ptr %r1067
  %r1069 = getelementptr inbounds i8, ptr %r1068, i64 16
  %r1070 = load ptr, ptr %r1069
  %r1071 = load ptr, ptr %r1061
  %r1072 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1070, ptr %r1071)
  store ptr %r1072, ptr %r1073
  %r1074 = load ptr, ptr %r1067
  %r1075 = getelementptr inbounds i8, ptr %r1074, i64 24
  %r1076 = load ptr, ptr %r1075
  %r1077 = call ptr @bs_fn_core_check_bs_opt_res_inner(ptr %r1076)
  store ptr %r1077, ptr %r1078
  %r1079 = load ptr, ptr %r1078
  %r1080 = call i8 @bs_str_eq(ptr %r1079, ptr @.str_5)
  %r1081 = icmp ne i8 %r1080, 0
  %r1082 = xor i1 %r1081, true
  store i64 0, ptr %r1083
  br i1 %r1082, label %if_t_275, label %if_e_276
if_t_275:
  %r1084 = load ptr, ptr %r1078
  call void @bs_inc_rc(ptr %r1084)
  %r1085 = ptrtoint ptr %r1084 to i64
  store i64 %r1085, ptr %r1083
  br label %if_x_277
if_e_276:
  %r1086 = load ptr, ptr %r1073
  %r1087 = getelementptr inbounds i8, ptr %r1086, i64 24
  %r1088 = load ptr, ptr %r1087
  call void @bs_inc_rc(ptr %r1088)
  %r1089 = ptrtoint ptr %r1088 to i64
  store i64 %r1089, ptr %r1083
  br label %if_x_277
if_x_277:
  %r1090 = load i64, ptr %r1083
  %r1091 = inttoptr i64 %r1090 to ptr
  store ptr %r1091, ptr %r1092
  call void @bs_inc_rc(ptr %r1091)
  %r1093 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1094 = load ptr, ptr %r1073
  %r1095 = getelementptr inbounds i8, ptr %r1094, i64 16
  %r1096 = load ptr, ptr %r1095
  call void @bs_inc_rc(ptr %r1096)
  %r1097 = getelementptr inbounds i8, ptr %r1093, i64 16
  store ptr %r1096, ptr %r1097
  %r1098 = load ptr, ptr %r1092
  call void @bs_inc_rc(ptr %r1098)
  %r1099 = getelementptr inbounds i8, ptr %r1093, i64 24
  store ptr %r1098, ptr %r1099
  %r1100 = load ptr, ptr %r1092
  %r1101 = icmp ne ptr %r1100, %r1093
  br i1 %r1101, label %arc_d_278, label %arc_s_279
arc_d_278:
  call void @bs_dec_rc(ptr %r1100)
  br label %arc_s_279
arc_s_279:
  %r1102 = load ptr, ptr %r1078
  %r1103 = icmp ne ptr %r1102, %r1093
  br i1 %r1103, label %arc_d_280, label %arc_s_281
arc_d_280:
  call void @bs_dec_rc(ptr %r1102)
  br label %arc_s_281
arc_s_281:
  %r1104 = load ptr, ptr %r1073
  %r1105 = icmp ne ptr %r1104, %r1093
  br i1 %r1105, label %arc_d_282, label %arc_s_283
arc_d_282:
  call void @bs_dec_rc(ptr %r1104)
  br label %arc_s_283
arc_s_283:
  %r1106 = load ptr, ptr %r1067
  %r1107 = icmp ne ptr %r1106, %r1093
  br i1 %r1107, label %arc_d_284, label %arc_s_285
arc_d_284:
  call void @bs_dec_rc(ptr %r1106)
  br label %arc_s_285
arc_s_285:
  %r1108 = ptrtoint ptr %r1093 to i64
  store i64 %r1108, ptr %r1063
  br label %if_x_274
if_e_273:
  br label %if_x_274
if_x_274:
  %r1109 = load i64, ptr %r1063
  %r1110 = inttoptr i64 %r1109 to ptr
  %r1111 = ptrtoint ptr %r1110 to i64
  store i64 %r1111, ptr %r6
  br label %m_end_1
m_next_271:
  %r1112 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1113 = load i64, ptr %r1112
  %r1114 = icmp eq i64 %r1113, 25
  br i1 %r1114, label %m_arm_286, label %m_next_287
m_arm_286:
  %r1115 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1116 = load i64, ptr %r1115
  %r1118 = inttoptr i64 %r1116 to ptr
  store ptr %r1118, ptr %r1117
  store i64 0, ptr %r1119
  br i1 true, label %if_t_288, label %if_e_289
if_t_288:
  %r1120 = load ptr, ptr %r4
  %r1121 = load ptr, ptr %r1117
  %r1122 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1120, ptr %r1121)
  store ptr %r1122, ptr %r1123
  %r1124 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1125 = load ptr, ptr %r1123
  %r1126 = getelementptr inbounds i8, ptr %r1125, i64 16
  %r1127 = load ptr, ptr %r1126
  call void @bs_inc_rc(ptr %r1127)
  %r1128 = getelementptr inbounds i8, ptr %r1124, i64 16
  store ptr %r1127, ptr %r1128
  %r1129 = load ptr, ptr %r1123
  %r1130 = getelementptr inbounds i8, ptr %r1129, i64 24
  %r1131 = load ptr, ptr %r1130
  %r1132 = call ptr @bs_fn_core_check_bs_opt_res_inner(ptr %r1131)
  call void @bs_inc_rc(ptr %r1132)
  %r1133 = getelementptr inbounds i8, ptr %r1124, i64 24
  store ptr %r1132, ptr %r1133
  %r1134 = load ptr, ptr %r1123
  %r1135 = icmp ne ptr %r1134, %r1124
  br i1 %r1135, label %arc_d_291, label %arc_s_292
arc_d_291:
  call void @bs_dec_rc(ptr %r1134)
  br label %arc_s_292
arc_s_292:
  %r1136 = ptrtoint ptr %r1124 to i64
  store i64 %r1136, ptr %r1119
  br label %if_x_290
if_e_289:
  br label %if_x_290
if_x_290:
  %r1137 = load i64, ptr %r1119
  %r1138 = inttoptr i64 %r1137 to ptr
  %r1139 = ptrtoint ptr %r1138 to i64
  store i64 %r1139, ptr %r6
  br label %m_end_1
m_next_287:
  %r1140 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1141 = load i64, ptr %r1140
  %r1142 = icmp eq i64 %r1141, 26
  br i1 %r1142, label %m_arm_293, label %m_next_294
m_arm_293:
  %r1143 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1144 = load i64, ptr %r1143
  %r1146 = inttoptr i64 %r1144 to ptr
  store ptr %r1146, ptr %r1145
  %r1147 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1148 = load i64, ptr %r1147
  %r1150 = inttoptr i64 %r1148 to ptr
  store ptr %r1150, ptr %r1149
  store i64 0, ptr %r1151
  br i1 true, label %if_t_295, label %if_e_296
if_t_295:
  %r1152 = load ptr, ptr %r4
  %r1153 = load ptr, ptr %r1145
  %r1154 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1152, ptr %r1153)
  store ptr %r1154, ptr %r1155
  %r1156 = load ptr, ptr %r1155
  %r1157 = getelementptr inbounds i8, ptr %r1156, i64 16
  %r1158 = load ptr, ptr %r1157
  call void @bs_inc_rc(ptr %r1158)
  store ptr %r1158, ptr %r4
  %r1159 = load ptr, ptr %r1149
  store i64 0, ptr %r1160
  %r1161 = getelementptr inbounds i8, ptr %r1159, i64 16
  %r1162 = load i64, ptr %r1161
  %r1163 = icmp eq i64 %r1162, 15
  br i1 %r1163, label %m_arm_299, label %m_next_300
m_arm_299:
  %r1164 = getelementptr inbounds i8, ptr %r1159, i64 24
  %r1165 = load i64, ptr %r1164
  %r1167 = inttoptr i64 %r1165 to ptr
  store ptr %r1167, ptr %r1166
  store i64 0, ptr %r1168
  br i1 true, label %if_t_301, label %if_e_302
if_t_301:
  %r1169 = load ptr, ptr %r4
  %r1170 = getelementptr inbounds i8, ptr %r1169, i64 80
  %r1171 = load ptr, ptr %r1170
  %r1172 = load ptr, ptr %r1166
  %r1173 = call i8 @bs_map_has(ptr %r1171, ptr %r1172)
  %r1174 = icmp ne i8 %r1173, 0
  store i64 0, ptr %r1175
  br i1 %r1174, label %if_t_304, label %if_e_305
if_t_304:
  %r1176 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1177 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1177)
  %r1178 = getelementptr inbounds i8, ptr %r1176, i64 16
  store ptr %r1177, ptr %r1178
  %r1179 = load ptr, ptr %r4
  %r1180 = getelementptr inbounds i8, ptr %r1179, i64 80
  %r1181 = load ptr, ptr %r1180
  %r1182 = load ptr, ptr %r1166
  %r1183 = call ptr @bs_map_get(ptr %r1181, ptr %r1182)
  %r1184 = getelementptr inbounds i8, ptr %r1183, i64 16
  %r1185 = load i64, ptr %r1184
  %r1186 = icmp eq i64 %r1185, 0
  br i1 %r1186, label %coal_fb_307, label %coal_ok_308
coal_fb_307:
  store ptr @.str_5, ptr %r1187
  br label %coal_end_309
coal_ok_308:
  %r1188 = getelementptr inbounds i8, ptr %r1183, i64 24
  %r1189 = load i64, ptr %r1188
  %r1190 = inttoptr i64 %r1189 to ptr
  store ptr %r1190, ptr %r1187
  br label %coal_end_309
coal_end_309:
  %r1191 = load ptr, ptr %r1187
  call void @bs_inc_rc(ptr %r1191)
  %r1192 = getelementptr inbounds i8, ptr %r1176, i64 24
  store ptr %r1191, ptr %r1192
  %r1193 = load ptr, ptr %r1155
  %r1194 = icmp ne ptr %r1193, %r1176
  br i1 %r1194, label %arc_d_310, label %arc_s_311
arc_d_310:
  call void @bs_dec_rc(ptr %r1193)
  br label %arc_s_311
arc_s_311:
  %r1195 = load ptr, ptr %r4
  %r1196 = icmp ne ptr %r1195, %r1176
  br i1 %r1196, label %arc_d_312, label %arc_s_313
arc_d_312:
  call void @bs_dec_rc(ptr %r1195)
  br label %arc_s_313
arc_s_313:
  ret ptr %r1176
if_e_305:
  br label %if_x_306
if_x_306:
  %r1197 = load i64, ptr %r1175
  %r1198 = inttoptr i64 %r1197 to ptr
  %r1199 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1200 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1200)
  %r1201 = getelementptr inbounds i8, ptr %r1199, i64 16
  store ptr %r1200, ptr %r1201
  call void @bs_inc_rc(ptr @.str_5)
  %r1202 = getelementptr inbounds i8, ptr %r1199, i64 24
  store ptr @.str_5, ptr %r1202
  %r1203 = ptrtoint ptr %r1199 to i64
  store i64 %r1203, ptr %r1168
  br label %if_x_303
if_e_302:
  br label %if_x_303
if_x_303:
  %r1204 = load i64, ptr %r1168
  %r1205 = inttoptr i64 %r1204 to ptr
  %r1206 = ptrtoint ptr %r1205 to i64
  store i64 %r1206, ptr %r1160
  br label %m_end_298
m_next_300:
  %r1207 = getelementptr inbounds i8, ptr %r1159, i64 16
  %r1208 = load i64, ptr %r1207
  %r1209 = icmp eq i64 %r1208, 18
  br i1 %r1209, label %m_arm_314, label %m_next_315
m_arm_314:
  %r1210 = getelementptr inbounds i8, ptr %r1159, i64 24
  %r1211 = load i64, ptr %r1210
  %r1213 = inttoptr i64 %r1211 to ptr
  store ptr %r1213, ptr %r1212
  %r1214 = getelementptr inbounds i8, ptr %r1159, i64 32
  %r1215 = load i64, ptr %r1214
  %r1217 = inttoptr i64 %r1215 to ptr
  store ptr %r1217, ptr %r1216
  store i64 0, ptr %r1218
  br i1 true, label %if_t_316, label %if_e_317
if_t_316:
  %r1219 = call ptr @bs_list_alloc(i64 1)
  %r1220 = getelementptr inbounds i8, ptr %r1219, i64 24
  %r1221 = load ptr, ptr %r1220
  %r1222 = load ptr, ptr %r1145
  call void @bs_inc_rc(ptr %r1222)
  %r1223 = ptrtoint ptr %r1222 to i64
  %r1224 = getelementptr inbounds i64, ptr %r1221, i64 0
  store i64 %r1223, ptr %r1224
  store ptr %r1219, ptr %r1225
  %r1226 = load ptr, ptr %r1216
  %r1227 = getelementptr inbounds i8, ptr %r1226, i64 12
  %r1228 = load i32, ptr %r1227
  %r1229 = zext i32 %r1228 to i64
  %r1230 = getelementptr inbounds i8, ptr %r1226, i64 24
  %r1231 = load ptr, ptr %r1230
  store i64 0, ptr %r1232
  br label %f_c_319
f_c_319:
  %r1234 = load i64, ptr %r1232
  %r1235 = icmp slt i64 %r1234, %r1229
  br i1 %r1235, label %f_b_320, label %f_e_322
f_b_320:
  %r1236 = getelementptr inbounds i64, ptr %r1231, i64 %r1234
  %r1237 = load i64, ptr %r1236
  %r1238 = inttoptr i64 %r1237 to ptr
  store ptr %r1238, ptr %r1233
  %r1239 = load ptr, ptr %r1225
  %r1240 = load ptr, ptr %r1233
  call void @bs_inc_rc(ptr %r1240)
  %r1241 = ptrtoint ptr %r1240 to i64
  %r1242 = call ptr @bs_list_push(ptr %r1239, i64 %r1241)
  store ptr %r1242, ptr %r1225
  br label %f_s_321
f_s_321:
  %r1243 = add i64 %r1234, 1
  store i64 %r1243, ptr %r1232
  br label %f_c_319
f_e_322:
  %r1244 = load ptr, ptr %r4
  %r1245 = load ptr, ptr %r1212
  %r1246 = load ptr, ptr %r1225
  %r1247 = call ptr @bs_fn_core_check_bs_check_call(ptr %r1244, ptr %r1245, ptr %r1246)
  %r1248 = load ptr, ptr %r1225
  %r1249 = icmp ne ptr %r1248, %r1247
  br i1 %r1249, label %arc_d_323, label %arc_s_324
arc_d_323:
  call void @bs_dec_rc(ptr %r1248)
  br label %arc_s_324
arc_s_324:
  %r1250 = ptrtoint ptr %r1247 to i64
  store i64 %r1250, ptr %r1218
  br label %if_x_318
if_e_317:
  br label %if_x_318
if_x_318:
  %r1251 = load i64, ptr %r1218
  %r1252 = inttoptr i64 %r1251 to ptr
  %r1253 = ptrtoint ptr %r1252 to i64
  store i64 %r1253, ptr %r1160
  br label %m_end_298
m_next_315:
  %r1254 = load ptr, ptr %r4
  %r1255 = load ptr, ptr %r1149
  %r1256 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1254, ptr %r1255)
  %r1257 = ptrtoint ptr %r1256 to i64
  store i64 %r1257, ptr %r1160
  br label %m_end_298
m_end_298:
  %r1258 = load i64, ptr %r1160
  %r1259 = inttoptr i64 %r1258 to ptr
  call void @bs_inc_rc(ptr %r1259)
  %r1260 = load ptr, ptr %r1155
  %r1261 = icmp ne ptr %r1260, %r1259
  br i1 %r1261, label %arc_d_325, label %arc_s_326
arc_d_325:
  call void @bs_dec_rc(ptr %r1260)
  br label %arc_s_326
arc_s_326:
  %r1262 = ptrtoint ptr %r1259 to i64
  store i64 %r1262, ptr %r1151
  br label %if_x_297
if_e_296:
  br label %if_x_297
if_x_297:
  %r1263 = load i64, ptr %r1151
  %r1264 = inttoptr i64 %r1263 to ptr
  %r1265 = ptrtoint ptr %r1264 to i64
  store i64 %r1265, ptr %r6
  br label %m_end_1
m_next_294:
  %r1266 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1267 = load i64, ptr %r1266
  %r1268 = icmp eq i64 %r1267, 27
  br i1 %r1268, label %m_arm_327, label %m_next_328
m_arm_327:
  %r1269 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1270 = load i64, ptr %r1269
  %r1272 = inttoptr i64 %r1270 to ptr
  store ptr %r1272, ptr %r1271
  %r1273 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1274 = load i64, ptr %r1273
  %r1276 = inttoptr i64 %r1274 to ptr
  store ptr %r1276, ptr %r1275
  store i64 0, ptr %r1277
  br i1 true, label %if_t_329, label %if_e_330
if_t_329:
  %r1278 = load ptr, ptr %r4
  %r1279 = getelementptr inbounds i8, ptr %r1278, i64 56
  %r1280 = load ptr, ptr %r1279
  store ptr %r1280, ptr %r1281
  call void @bs_inc_rc(ptr %r1280)
  %r1282 = load ptr, ptr %r4
  %r1283 = call ptr @bs_record_reuse(ptr %r1282, i64 13)
  %r1284 = load ptr, ptr %r4
  %r1285 = getelementptr inbounds i8, ptr %r1284, i64 56
  %r1286 = load ptr, ptr %r1285
  %r1287 = load ptr, ptr %r1271
  call void @bs_inc_rc(ptr @.str_5)
  %r1288 = ptrtoint ptr @.str_5 to i64
  %r1289 = call ptr @bs_map_set(ptr %r1286, ptr %r1287, i64 %r1288)
  call void @bs_inc_rc(ptr %r1289)
  %r1290 = getelementptr inbounds i8, ptr %r1283, i64 56
  store ptr %r1289, ptr %r1290
  call void @bs_inc_rc(ptr %r1283)
  store ptr %r1283, ptr %r4
  %r1291 = load ptr, ptr %r4
  %r1292 = load ptr, ptr %r1275
  %r1293 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1291, ptr %r1292)
  store ptr %r1293, ptr %r1294
  %r1295 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1296 = load ptr, ptr %r1294
  %r1297 = getelementptr inbounds i8, ptr %r1296, i64 16
  %r1298 = load ptr, ptr %r1297
  %r1299 = call ptr @bs_record_reuse(ptr %r1298, i64 13)
  %r1300 = load ptr, ptr %r1281
  call void @bs_inc_rc(ptr %r1300)
  %r1301 = getelementptr inbounds i8, ptr %r1299, i64 56
  store ptr %r1300, ptr %r1301
  call void @bs_inc_rc(ptr %r1299)
  %r1302 = getelementptr inbounds i8, ptr %r1295, i64 16
  store ptr %r1299, ptr %r1302
  %r1303 = load ptr, ptr %r1294
  %r1304 = getelementptr inbounds i8, ptr %r1303, i64 24
  %r1305 = load ptr, ptr %r1304
  call void @bs_inc_rc(ptr %r1305)
  %r1306 = getelementptr inbounds i8, ptr %r1295, i64 24
  store ptr %r1305, ptr %r1306
  %r1307 = load ptr, ptr %r1294
  %r1308 = icmp ne ptr %r1307, %r1295
  br i1 %r1308, label %arc_d_332, label %arc_s_333
arc_d_332:
  call void @bs_dec_rc(ptr %r1307)
  br label %arc_s_333
arc_s_333:
  %r1309 = load ptr, ptr %r1281
  %r1310 = icmp ne ptr %r1309, %r1295
  br i1 %r1310, label %arc_d_334, label %arc_s_335
arc_d_334:
  call void @bs_dec_rc(ptr %r1309)
  br label %arc_s_335
arc_s_335:
  %r1311 = ptrtoint ptr %r1295 to i64
  store i64 %r1311, ptr %r1277
  br label %if_x_331
if_e_330:
  br label %if_x_331
if_x_331:
  %r1312 = load i64, ptr %r1277
  %r1313 = inttoptr i64 %r1312 to ptr
  %r1314 = ptrtoint ptr %r1313 to i64
  store i64 %r1314, ptr %r6
  br label %m_end_1
m_next_328:
  %r1315 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1316 = load i64, ptr %r1315
  %r1317 = icmp eq i64 %r1316, 18
  br i1 %r1317, label %m_arm_336, label %m_next_337
m_arm_336:
  %r1318 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1319 = load i64, ptr %r1318
  %r1321 = inttoptr i64 %r1319 to ptr
  store ptr %r1321, ptr %r1320
  %r1322 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1323 = load i64, ptr %r1322
  %r1325 = inttoptr i64 %r1323 to ptr
  store ptr %r1325, ptr %r1324
  %r1326 = load ptr, ptr %r4
  %r1327 = load ptr, ptr %r1320
  %r1328 = load ptr, ptr %r1324
  %r1329 = call ptr @bs_fn_core_check_bs_check_call(ptr %r1326, ptr %r1327, ptr %r1328)
  %r1330 = ptrtoint ptr %r1329 to i64
  store i64 %r1330, ptr %r6
  br label %m_end_1
m_next_337:
  %r1331 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1332 = load i64, ptr %r1331
  %r1333 = icmp eq i64 %r1332, 28
  br i1 %r1333, label %m_arm_338, label %m_next_339
m_arm_338:
  %r1334 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1335 = load i64, ptr %r1334
  %r1337 = inttoptr i64 %r1335 to ptr
  store ptr %r1337, ptr %r1336
  %r1338 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1339 = load i64, ptr %r1338
  %r1341 = inttoptr i64 %r1339 to ptr
  store ptr %r1341, ptr %r1340
  %r1342 = getelementptr inbounds i8, ptr %r5, i64 40
  %r1343 = load i64, ptr %r1342
  %r1345 = inttoptr i64 %r1343 to ptr
  store ptr %r1345, ptr %r1344
  store i64 0, ptr %r1346
  br i1 true, label %if_t_340, label %if_e_341
if_t_340:
  %r1347 = load ptr, ptr %r4
  %r1348 = load ptr, ptr %r1336
  %r1349 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1347, ptr %r1348)
  store ptr %r1349, ptr %r1350
  %r1351 = load ptr, ptr %r1350
  %r1352 = getelementptr inbounds i8, ptr %r1351, i64 16
  %r1353 = load ptr, ptr %r1352
  %r1354 = load ptr, ptr %r1340
  %r1355 = call ptr @bs_fn_core_check_bs_check_block(ptr %r1353, ptr %r1354)
  store ptr %r1355, ptr %r1356
  %r1357 = load ptr, ptr %r1356
  %r1358 = getelementptr inbounds i8, ptr %r1357, i64 16
  %r1359 = load ptr, ptr %r1358
  %r1360 = load ptr, ptr %r1344
  %r1361 = call ptr @bs_fn_core_check_bs_check_block(ptr %r1359, ptr %r1360)
  store ptr %r1361, ptr %r1362
  %r1364 = load ptr, ptr %r1356
  %r1365 = getelementptr inbounds i8, ptr %r1364, i64 24
  %r1366 = load ptr, ptr %r1365
  %r1367 = call i8 @bs_str_eq(ptr %r1366, ptr @.str_3)
  %r1368 = icmp ne i8 %r1367, 0
  %r1369 = xor i1 %r1368, true
  store i1 %r1369, ptr %r1363
  br i1 %r1369, label %sc_rhs_343, label %sc_end_344
sc_rhs_343:
  %r1370 = load ptr, ptr %r1356
  %r1371 = getelementptr inbounds i8, ptr %r1370, i64 24
  %r1372 = load ptr, ptr %r1371
  %r1373 = call i8 @bs_str_eq(ptr %r1372, ptr @.str_6)
  %r1374 = icmp ne i8 %r1373, 0
  %r1375 = xor i1 %r1374, true
  store i1 %r1375, ptr %r1363
  br label %sc_end_344
sc_end_344:
  %r1376 = load i1, ptr %r1363
  store i64 0, ptr %r1377
  br i1 %r1376, label %if_t_345, label %if_e_346
if_t_345:
  %r1378 = load ptr, ptr %r1356
  %r1379 = getelementptr inbounds i8, ptr %r1378, i64 24
  %r1380 = load ptr, ptr %r1379
  call void @bs_inc_rc(ptr %r1380)
  %r1381 = ptrtoint ptr %r1380 to i64
  store i64 %r1381, ptr %r1377
  br label %if_x_347
if_e_346:
  %r1382 = load ptr, ptr %r1362
  %r1383 = getelementptr inbounds i8, ptr %r1382, i64 24
  %r1384 = load ptr, ptr %r1383
  call void @bs_inc_rc(ptr %r1384)
  %r1385 = ptrtoint ptr %r1384 to i64
  store i64 %r1385, ptr %r1377
  br label %if_x_347
if_x_347:
  %r1386 = load i64, ptr %r1377
  %r1387 = inttoptr i64 %r1386 to ptr
  store ptr %r1387, ptr %r1388
  call void @bs_inc_rc(ptr %r1387)
  %r1389 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1390 = load ptr, ptr %r1362
  %r1391 = getelementptr inbounds i8, ptr %r1390, i64 16
  %r1392 = load ptr, ptr %r1391
  call void @bs_inc_rc(ptr %r1392)
  %r1393 = getelementptr inbounds i8, ptr %r1389, i64 16
  store ptr %r1392, ptr %r1393
  %r1394 = load ptr, ptr %r1388
  call void @bs_inc_rc(ptr %r1394)
  %r1395 = getelementptr inbounds i8, ptr %r1389, i64 24
  store ptr %r1394, ptr %r1395
  %r1396 = load ptr, ptr %r1388
  %r1397 = icmp ne ptr %r1396, %r1389
  br i1 %r1397, label %arc_d_348, label %arc_s_349
arc_d_348:
  call void @bs_dec_rc(ptr %r1396)
  br label %arc_s_349
arc_s_349:
  %r1398 = load ptr, ptr %r1362
  %r1399 = icmp ne ptr %r1398, %r1389
  br i1 %r1399, label %arc_d_350, label %arc_s_351
arc_d_350:
  call void @bs_dec_rc(ptr %r1398)
  br label %arc_s_351
arc_s_351:
  %r1400 = load ptr, ptr %r1356
  %r1401 = icmp ne ptr %r1400, %r1389
  br i1 %r1401, label %arc_d_352, label %arc_s_353
arc_d_352:
  call void @bs_dec_rc(ptr %r1400)
  br label %arc_s_353
arc_s_353:
  %r1402 = load ptr, ptr %r1350
  %r1403 = icmp ne ptr %r1402, %r1389
  br i1 %r1403, label %arc_d_354, label %arc_s_355
arc_d_354:
  call void @bs_dec_rc(ptr %r1402)
  br label %arc_s_355
arc_s_355:
  %r1404 = ptrtoint ptr %r1389 to i64
  store i64 %r1404, ptr %r1346
  br label %if_x_342
if_e_341:
  br label %if_x_342
if_x_342:
  %r1405 = load i64, ptr %r1346
  %r1406 = inttoptr i64 %r1405 to ptr
  %r1407 = ptrtoint ptr %r1406 to i64
  store i64 %r1407, ptr %r6
  br label %m_end_1
m_next_339:
  %r1408 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1409 = load i64, ptr %r1408
  %r1410 = icmp eq i64 %r1409, 29
  br i1 %r1410, label %m_arm_356, label %m_next_357
m_arm_356:
  %r1411 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1412 = load i64, ptr %r1411
  %r1414 = inttoptr i64 %r1412 to ptr
  store ptr %r1414, ptr %r1413
  %r1415 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1416 = load i64, ptr %r1415
  %r1418 = inttoptr i64 %r1416 to ptr
  store ptr %r1418, ptr %r1417
  %r1419 = getelementptr inbounds i8, ptr %r5, i64 40
  %r1420 = load i64, ptr %r1419
  %r1422 = inttoptr i64 %r1420 to ptr
  store ptr %r1422, ptr %r1421
  store i64 0, ptr %r1423
  br i1 true, label %if_t_358, label %if_e_359
if_t_358:
  %r1424 = load ptr, ptr %r4
  %r1425 = load ptr, ptr %r1413
  %r1426 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1424, ptr %r1425)
  store ptr %r1426, ptr %r1427
  %r1428 = load ptr, ptr %r1427
  %r1429 = getelementptr inbounds i8, ptr %r1428, i64 16
  %r1430 = load ptr, ptr %r1429
  call void @bs_inc_rc(ptr %r1430)
  store ptr %r1430, ptr %r4
  %r1431 = load ptr, ptr %r4
  %r1432 = getelementptr inbounds i8, ptr %r1431, i64 104
  %r1433 = load ptr, ptr %r1432
  %r1434 = load ptr, ptr %r1427
  %r1435 = getelementptr inbounds i8, ptr %r1434, i64 24
  %r1436 = load ptr, ptr %r1435
  %r1437 = call i8 @bs_map_has(ptr %r1433, ptr %r1436)
  %r1438 = icmp ne i8 %r1437, 0
  store i64 0, ptr %r1439
  br i1 %r1438, label %if_t_361, label %if_e_362
if_t_361:
  %r1440 = load ptr, ptr %r4
  %r1441 = getelementptr inbounds i8, ptr %r1440, i64 104
  %r1442 = load ptr, ptr %r1441
  %r1443 = load ptr, ptr %r1427
  %r1444 = getelementptr inbounds i8, ptr %r1443, i64 24
  %r1445 = load ptr, ptr %r1444
  %r1446 = call ptr @bs_map_get(ptr %r1442, ptr %r1445)
  %r1447 = getelementptr inbounds i8, ptr %r1446, i64 16
  %r1448 = load i64, ptr %r1447
  %r1449 = icmp eq i64 %r1448, 0
  br i1 %r1449, label %coal_fb_364, label %coal_ok_365
coal_fb_364:
  %r1451 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1451, ptr %r1450
  br label %coal_end_366
coal_ok_365:
  %r1452 = getelementptr inbounds i8, ptr %r1446, i64 24
  %r1453 = load i64, ptr %r1452
  %r1454 = inttoptr i64 %r1453 to ptr
  store ptr %r1454, ptr %r1450
  br label %coal_end_366
coal_end_366:
  %r1455 = load ptr, ptr %r1450
  store ptr %r1455, ptr %r1456
  call void @bs_inc_rc(ptr %r1455)
  store i1 false, ptr %r1457
  %r1458 = load ptr, ptr %r1417
  %r1459 = getelementptr inbounds i8, ptr %r1458, i64 12
  %r1460 = load i32, ptr %r1459
  %r1461 = zext i32 %r1460 to i64
  %r1462 = getelementptr inbounds i8, ptr %r1458, i64 24
  %r1463 = load ptr, ptr %r1462
  store i64 0, ptr %r1464
  br label %f_c_367
f_c_367:
  %r1466 = load i64, ptr %r1464
  %r1467 = icmp slt i64 %r1466, %r1461
  br i1 %r1467, label %f_b_368, label %f_e_370
f_b_368:
  %r1468 = getelementptr inbounds i64, ptr %r1463, i64 %r1466
  %r1469 = load i64, ptr %r1468
  %r1470 = inttoptr i64 %r1469 to ptr
  store ptr %r1470, ptr %r1465
  %r1471 = load ptr, ptr %r1465
  %r1472 = call ptr @bs_str_trim(ptr %r1471)
  store ptr %r1472, ptr %r1473
  %r1474 = load ptr, ptr %r1473
  %r1475 = call i8 @bs_str_eq(ptr %r1474, ptr @.str_49)
  %r1476 = icmp ne i8 %r1475, 0
  store i64 0, ptr %r1477
  br i1 %r1476, label %if_t_371, label %if_e_372
if_t_371:
  store i1 true, ptr %r1457
  br label %f_e_370
if_e_372:
  br label %if_x_373
if_x_373:
  %r1478 = load i64, ptr %r1477
  %r1479 = load ptr, ptr %r1473
  call void @bs_dec_rc(ptr %r1479)
  br label %f_s_369
f_s_369:
  %r1480 = add i64 %r1466, 1
  store i64 %r1480, ptr %r1464
  br label %f_c_367
f_e_370:
  %r1481 = load i1, ptr %r1457
  %r1483 = xor i1 %r1481, true
  store i64 0, ptr %r1484
  br i1 %r1483, label %if_t_374, label %if_e_375
if_t_374:
  %r1485 = load ptr, ptr %r1456
  %r1486 = getelementptr inbounds i8, ptr %r1485, i64 12
  %r1487 = load i32, ptr %r1486
  %r1488 = zext i32 %r1487 to i64
  %r1489 = getelementptr inbounds i8, ptr %r1485, i64 24
  %r1490 = load ptr, ptr %r1489
  store i64 0, ptr %r1491
  br label %f_c_377
f_c_377:
  %r1493 = load i64, ptr %r1491
  %r1494 = icmp slt i64 %r1493, %r1488
  br i1 %r1494, label %f_b_378, label %f_e_380
f_b_378:
  %r1495 = getelementptr inbounds i64, ptr %r1490, i64 %r1493
  %r1496 = load i64, ptr %r1495
  %r1497 = inttoptr i64 %r1496 to ptr
  store ptr %r1497, ptr %r1492
  store i1 false, ptr %r1498
  %r1499 = load ptr, ptr %r1417
  %r1500 = getelementptr inbounds i8, ptr %r1499, i64 12
  %r1501 = load i32, ptr %r1500
  %r1502 = zext i32 %r1501 to i64
  %r1503 = getelementptr inbounds i8, ptr %r1499, i64 24
  %r1504 = load ptr, ptr %r1503
  store i64 0, ptr %r1505
  br label %f_c_381
f_c_381:
  %r1507 = load i64, ptr %r1505
  %r1508 = icmp slt i64 %r1507, %r1502
  br i1 %r1508, label %f_b_382, label %f_e_384
f_b_382:
  %r1509 = getelementptr inbounds i64, ptr %r1504, i64 %r1507
  %r1510 = load i64, ptr %r1509
  %r1511 = inttoptr i64 %r1510 to ptr
  store ptr %r1511, ptr %r1506
  %r1512 = load ptr, ptr %r1506
  %r1513 = call ptr @bs_str_trim(ptr %r1512)
  store ptr %r1513, ptr %r1514
  %r1518 = load ptr, ptr %r1514
  %r1519 = load ptr, ptr %r1492
  %r1520 = call i8 @bs_str_eq(ptr %r1518, ptr %r1519)
  %r1521 = icmp ne i8 %r1520, 0
  store i1 %r1521, ptr %r1517
  br i1 %r1521, label %sc_end_386, label %sc_rhs_385
sc_rhs_385:
  %r1522 = load ptr, ptr %r1514
  %r1523 = load ptr, ptr %r1427
  %r1524 = getelementptr inbounds i8, ptr %r1523, i64 24
  %r1525 = load ptr, ptr %r1524
  %r1526 = call ptr @bs_str_concat(ptr %r1525, ptr @.str_42)
  %r1527 = load ptr, ptr %r1492
  %r1528 = call ptr @bs_str_concat(ptr %r1526, ptr %r1527)
  %r1529 = call i8 @bs_str_eq(ptr %r1522, ptr %r1528)
  %r1530 = icmp ne i8 %r1529, 0
  store i1 %r1530, ptr %r1517
  br label %sc_end_386
sc_end_386:
  %r1531 = load i1, ptr %r1517
  store i1 %r1531, ptr %r1516
  br i1 %r1531, label %sc_end_388, label %sc_rhs_387
sc_rhs_387:
  %r1532 = load ptr, ptr %r1514
  %r1533 = load ptr, ptr %r1492
  %r1534 = call ptr @bs_str_concat(ptr %r1533, ptr @.str_50)
  %r1535 = call i8 @bs_str_starts_with(ptr %r1532, ptr %r1534)
  %r1536 = icmp ne i8 %r1535, 0
  store i1 %r1536, ptr %r1516
  br label %sc_end_388
sc_end_388:
  %r1537 = load i1, ptr %r1516
  store i1 %r1537, ptr %r1515
  br i1 %r1537, label %sc_end_390, label %sc_rhs_389
sc_rhs_389:
  %r1538 = load ptr, ptr %r1514
  %r1539 = load ptr, ptr %r1427
  %r1540 = getelementptr inbounds i8, ptr %r1539, i64 24
  %r1541 = load ptr, ptr %r1540
  %r1542 = call ptr @bs_str_concat(ptr %r1541, ptr @.str_42)
  %r1543 = load ptr, ptr %r1492
  %r1544 = call ptr @bs_str_concat(ptr %r1542, ptr %r1543)
  %r1545 = call ptr @bs_str_concat(ptr %r1544, ptr @.str_50)
  %r1546 = call i8 @bs_str_starts_with(ptr %r1538, ptr %r1545)
  %r1547 = icmp ne i8 %r1546, 0
  store i1 %r1547, ptr %r1515
  br label %sc_end_390
sc_end_390:
  %r1548 = load i1, ptr %r1515
  store i64 0, ptr %r1549
  br i1 %r1548, label %if_t_391, label %if_e_392
if_t_391:
  store i1 true, ptr %r1498
  br label %f_e_384
if_e_392:
  br label %if_x_393
if_x_393:
  %r1550 = load i64, ptr %r1549
  %r1551 = load ptr, ptr %r1514
  call void @bs_dec_rc(ptr %r1551)
  br label %f_s_383
f_s_383:
  %r1552 = add i64 %r1507, 1
  store i64 %r1552, ptr %r1505
  br label %f_c_381
f_e_384:
  %r1553 = load i1, ptr %r1498
  %r1555 = xor i1 %r1553, true
  store i64 0, ptr %r1556
  br i1 %r1555, label %if_t_394, label %if_e_395
if_t_394:
  %r1557 = load ptr, ptr %r4
  %r1558 = load ptr, ptr %r4
  %r1559 = getelementptr inbounds i8, ptr %r1558, i64 16
  %r1560 = load ptr, ptr %r1559
  %r1561 = call ptr @bs_str_concat(ptr @.str_51, ptr %r1560)
  %r1562 = call ptr @bs_str_concat(ptr %r1561, ptr @.str_44)
  %r1563 = load ptr, ptr %r4
  %r1564 = getelementptr inbounds i8, ptr %r1563, i64 24
  %r1565 = load ptr, ptr %r1564
  %r1566 = call ptr @bs_str_concat(ptr %r1562, ptr %r1565)
  %r1567 = call ptr @bs_str_concat(ptr %r1566, ptr @.str_52)
  %r1568 = load ptr, ptr %r1427
  %r1569 = getelementptr inbounds i8, ptr %r1568, i64 24
  %r1570 = load ptr, ptr %r1569
  %r1571 = call ptr @bs_str_concat(ptr %r1567, ptr %r1570)
  %r1572 = call ptr @bs_str_concat(ptr %r1571, ptr @.str_53)
  %r1573 = load ptr, ptr %r1427
  %r1574 = getelementptr inbounds i8, ptr %r1573, i64 24
  %r1575 = load ptr, ptr %r1574
  %r1576 = call ptr @bs_str_concat(ptr %r1572, ptr %r1575)
  %r1577 = call ptr @bs_str_concat(ptr %r1576, ptr @.str_42)
  %r1578 = load ptr, ptr %r1492
  %r1579 = call ptr @bs_str_concat(ptr %r1577, ptr %r1578)
  %r1580 = call ptr @bs_str_concat(ptr %r1579, ptr @.str_47)
  %r1581 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1557, ptr %r1580)
  store ptr %r1581, ptr %r4
  store i64 0, ptr %r1556
  br label %if_x_396
if_e_395:
  br label %if_x_396
if_x_396:
  %r1582 = load i64, ptr %r1556
  br label %f_s_379
f_s_379:
  %r1583 = add i64 %r1493, 1
  store i64 %r1583, ptr %r1491
  br label %f_c_377
f_e_380:
  store i64 0, ptr %r1484
  br label %if_x_376
if_e_375:
  br label %if_x_376
if_x_376:
  %r1584 = load i64, ptr %r1484
  %r1585 = load ptr, ptr %r1456
  call void @bs_dec_rc(ptr %r1585)
  store i64 %r1584, ptr %r1439
  br label %if_x_363
if_e_362:
  br label %if_x_363
if_x_363:
  %r1586 = load i64, ptr %r1439
  store ptr @.str_5, ptr %r1587
  store i64 0, ptr %r1588
  br label %w_c_397
w_c_397:
  %r1589 = load i64, ptr %r1588
  %r1590 = load ptr, ptr %r1421
  %r1591 = getelementptr inbounds i8, ptr %r1590, i64 12
  %r1592 = load i32, ptr %r1591
  %r1593 = zext i32 %r1592 to i64
  %r1594 = icmp slt i64 %r1589, %r1593
  br i1 %r1594, label %w_b_398, label %w_e_399
w_b_398:
  %r1595 = load ptr, ptr %r4
  %r1596 = load ptr, ptr %r1421
  %r1597 = load i64, ptr %r1588
  %r1598 = getelementptr inbounds i8, ptr %r1596, i64 24
  %r1599 = load ptr, ptr %r1598
  %r1600 = getelementptr inbounds i64, ptr %r1599, i64 %r1597
  %r1601 = load i64, ptr %r1600
  %r1602 = inttoptr i64 %r1601 to ptr
  %r1603 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1595, ptr %r1602)
  store ptr %r1603, ptr %r1604
  %r1605 = load ptr, ptr %r1604
  %r1606 = getelementptr inbounds i8, ptr %r1605, i64 16
  %r1607 = load ptr, ptr %r1606
  call void @bs_inc_rc(ptr %r1607)
  store ptr %r1607, ptr %r4
  %r1609 = load i64, ptr %r1588
  %r1610 = icmp eq i64 %r1609, 0
  store i1 %r1610, ptr %r1608
  br i1 %r1610, label %sc_rhs_400, label %sc_end_401
sc_rhs_400:
  %r1611 = load ptr, ptr %r1604
  %r1612 = getelementptr inbounds i8, ptr %r1611, i64 24
  %r1613 = load ptr, ptr %r1612
  %r1614 = call i8 @bs_str_eq(ptr %r1613, ptr @.str_3)
  %r1615 = icmp ne i8 %r1614, 0
  %r1616 = xor i1 %r1615, true
  store i1 %r1616, ptr %r1608
  br label %sc_end_401
sc_end_401:
  %r1617 = load i1, ptr %r1608
  store i64 0, ptr %r1618
  br i1 %r1617, label %if_t_402, label %if_e_403
if_t_402:
  %r1619 = load ptr, ptr %r1604
  %r1620 = getelementptr inbounds i8, ptr %r1619, i64 24
  %r1621 = load ptr, ptr %r1620
  call void @bs_inc_rc(ptr %r1621)
  store ptr %r1621, ptr %r1587
  store i64 0, ptr %r1618
  br label %if_x_404
if_e_403:
  br label %if_x_404
if_x_404:
  %r1622 = load i64, ptr %r1618
  %r1623 = load i64, ptr %r1588
  %r1624 = add i64 %r1623, 1
  store i64 %r1624, ptr %r1588
  %r1625 = load ptr, ptr %r1604
  call void @bs_dec_rc(ptr %r1625)
  br label %w_c_397
w_e_399:
  %r1626 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1627 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1627)
  %r1628 = getelementptr inbounds i8, ptr %r1626, i64 16
  store ptr %r1627, ptr %r1628
  %r1629 = load ptr, ptr %r1587
  call void @bs_inc_rc(ptr %r1629)
  %r1630 = getelementptr inbounds i8, ptr %r1626, i64 24
  store ptr %r1629, ptr %r1630
  %r1631 = load ptr, ptr %r1427
  %r1632 = icmp ne ptr %r1631, %r1626
  br i1 %r1632, label %arc_d_405, label %arc_s_406
arc_d_405:
  call void @bs_dec_rc(ptr %r1631)
  br label %arc_s_406
arc_s_406:
  %r1633 = ptrtoint ptr %r1626 to i64
  store i64 %r1633, ptr %r1423
  br label %if_x_360
if_e_359:
  br label %if_x_360
if_x_360:
  %r1634 = load i64, ptr %r1423
  %r1635 = inttoptr i64 %r1634 to ptr
  %r1636 = ptrtoint ptr %r1635 to i64
  store i64 %r1636, ptr %r6
  br label %m_end_1
m_next_357:
  br label %m_end_1
m_end_1:
  %r1637 = load i64, ptr %r6
  %r1638 = inttoptr i64 %r1637 to ptr
  call void @bs_inc_rc(ptr %r1638)
  %r1639 = load ptr, ptr %r4
  %r1640 = icmp ne ptr %r1639, %r1638
  br i1 %r1640, label %arc_d_407, label %arc_s_408
arc_d_407:
  call void @bs_dec_rc(ptr %r1639)
  br label %arc_s_408
arc_s_408:
  ret ptr %r1638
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
  %r30 = alloca i1
  %r33 = alloca i1
  %r44 = alloca i64
  %r45 = alloca i1
  %r57 = alloca i64
  %r87 = alloca i64
  %r88 = alloca ptr
  %r97 = alloca ptr
  %r103 = alloca i1
  %r111 = alloca i64
  %r120 = alloca i1
  %r128 = alloca i64
  %r137 = alloca i1
  %r141 = alloca i1
  %r150 = alloca i64
  %r159 = alloca i1
  %r167 = alloca i64
  %r176 = alloca i1
  %r184 = alloca i64
  %r193 = alloca i1
  %r201 = alloca i64
  %r210 = alloca i1
  %r218 = alloca i64
  %r227 = alloca i1
  %r231 = alloca i1
  %r240 = alloca i64
  %r249 = alloca i1
  %r253 = alloca i1
  %r262 = alloca i64
  %r274 = alloca i64
  %r283 = alloca i1
  %r287 = alloca i1
  %r288 = alloca i1
  %r301 = alloca i64
  %r310 = alloca i1
  %r318 = alloca i64
  %r327 = alloca i1
  %r331 = alloca i1
  %r332 = alloca i1
  %r345 = alloca i64
  %r354 = alloca i1
  %r362 = alloca i64
  %r371 = alloca i1
  %r379 = alloca i64
  %r388 = alloca i1
  %r396 = alloca i64
  %r405 = alloca i1
  %r413 = alloca i64
  %r422 = alloca i1
  %r426 = alloca i1
  %r435 = alloca i64
  %r444 = alloca i1
  %r452 = alloca i64
  %r461 = alloca i1
  %r469 = alloca i64
  %r478 = alloca i1
  %r486 = alloca i64
  %r495 = alloca i1
  %r503 = alloca i64
  %r512 = alloca i1
  %r520 = alloca i64
  %r529 = alloca i1
  %r537 = alloca i64
  %r546 = alloca i1
  %r554 = alloca i64
  %r563 = alloca i1
  %r571 = alloca i64
  %r580 = alloca i1
  %r588 = alloca i64
  %r600 = alloca i64
  %r612 = alloca i64
  %r624 = alloca i64
  %r636 = alloca i64
  %r648 = alloca i64
  %r660 = alloca i64
  %r669 = alloca i1
  %r673 = alloca i1
  %r682 = alloca i64
  %r691 = alloca i1
  %r699 = alloca i64
  %r708 = alloca i1
  %r716 = alloca i64
  %r725 = alloca i1
  %r733 = alloca i64
  %r742 = alloca i1
  %r750 = alloca i64
  %r759 = alloca i1
  %r763 = alloca i1
  %r764 = alloca i1
  %r777 = alloca i64
  %r786 = alloca i1
  %r794 = alloca i64
  %r803 = alloca i1
  %r811 = alloca i64
  %r823 = alloca i64
  %r836 = alloca ptr
  %r843 = alloca i64
  %r855 = alloca ptr
  %r870 = alloca i64
  %r877 = alloca ptr
  %r887 = alloca i64
  %r888 = alloca ptr
  %r897 = alloca ptr
  %r903 = alloca i1
  %r904 = alloca i1
  %r905 = alloca i1
  %r906 = alloca i1
  %r926 = alloca i64
  %r937 = alloca i1
  %r947 = alloca i64
  %r958 = alloca i1
  %r968 = alloca i64
  %r979 = alloca i1
  %r983 = alloca i1
  %r996 = alloca i64
  %r1007 = alloca i1
  %r1017 = alloca i64
  %r1028 = alloca i1
  %r1032 = alloca i1
  %r1033 = alloca i1
  %r1052 = alloca i64
  %r1063 = alloca i1
  %r1071 = alloca i64
  %r1082 = alloca i1
  %r1083 = alloca i1
  %r1087 = alloca i1
  %r1098 = alloca i1
  %r1109 = alloca i64
  %r1120 = alloca i1
  %r1130 = alloca i64
  %r1141 = alloca i1
  %r1151 = alloca i64
  %r1162 = alloca i1
  %r1163 = alloca i1
  %r1164 = alloca i1
  %r1165 = alloca i1
  %r1166 = alloca i1
  %r1167 = alloca i1
  %r1195 = alloca i64
  %r1206 = alloca i1
  %r1207 = alloca i1
  %r1208 = alloca i1
  %r1224 = alloca i64
  %r1235 = alloca i1
  %r1236 = alloca i1
  %r1248 = alloca i64
  %r1259 = alloca i1
  %r1260 = alloca i1
  %r1261 = alloca i1
  %r1277 = alloca i64
  %r1294 = alloca i64
  %r1321 = alloca ptr
  %r1323 = alloca i64
  %r1325 = alloca ptr
  %r1332 = alloca i64
  %r1333 = alloca ptr
  %r1342 = alloca ptr
  %r1354 = alloca i1
  %r1355 = alloca i1
  %r1367 = alloca i64
  %r1384 = alloca i64
  %r1396 = alloca ptr
  %r1414 = alloca i64
  %r1423 = alloca ptr
  %r1429 = alloca ptr
  %r1439 = alloca i64
  %r1444 = alloca i64
  %r1449 = alloca i64
  %r1472 = alloca i64
  %r1498 = alloca i64
  %r1508 = alloca ptr
  %r1518 = alloca ptr
  %r1526 = alloca ptr
  %r1569 = alloca ptr
  %r1589 = alloca ptr
  %r1619 = alloca i64
  %r1626 = alloca i64
  %r1627 = alloca ptr
  %r1636 = alloca ptr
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
  %r31 = load ptr, ptr %r27
  %r32 = call i1 @bs_fn_core_check_bs_is_capability_ns(ptr %r31)
  store i1 %r32, ptr %r30
  br i1 %r32, label %sc_rhs_13, label %sc_end_14
sc_rhs_13:
  %r34 = load ptr, ptr %r27
  %r35 = call i8 @bs_str_eq(ptr %r34, ptr @.str_17)
  %r36 = icmp ne i8 %r35, 0
  store i1 %r36, ptr %r33
  br i1 %r36, label %sc_rhs_15, label %sc_end_16
sc_rhs_15:
  %r37 = load ptr, ptr %r17
  %r38 = call i8 @bs_str_eq(ptr %r37, ptr @.str_54)
  %r39 = icmp ne i8 %r38, 0
  store i1 %r39, ptr %r33
  br label %sc_end_16
sc_end_16:
  %r40 = load i1, ptr %r33
  %r42 = xor i1 %r40, true
  store i1 %r42, ptr %r30
  br label %sc_end_14
sc_end_14:
  %r43 = load i1, ptr %r30
  store i64 0, ptr %r44
  br i1 %r43, label %if_t_17, label %if_e_18
if_t_17:
  %r46 = load ptr, ptr %r5
  %r47 = getelementptr inbounds i8, ptr %r46, i64 32
  %r48 = load i1, ptr %r47
  store i1 %r48, ptr %r45
  br i1 %r48, label %sc_end_21, label %sc_rhs_20
sc_rhs_20:
  %r49 = load ptr, ptr %r5
  %r50 = getelementptr inbounds i8, ptr %r49, i64 40
  %r51 = load ptr, ptr %r50
  %r52 = load ptr, ptr %r27
  %r53 = call i1 @bs_fn_core_check_bs_has_cap(ptr %r51, ptr %r52)
  %r55 = xor i1 %r53, true
  store i1 %r55, ptr %r45
  br label %sc_end_21
sc_end_21:
  %r56 = load i1, ptr %r45
  store i64 0, ptr %r57
  br i1 %r56, label %if_t_22, label %if_e_23
if_t_22:
  %r58 = load ptr, ptr %r5
  %r59 = load ptr, ptr %r5
  %r60 = getelementptr inbounds i8, ptr %r59, i64 16
  %r61 = load ptr, ptr %r60
  %r62 = call ptr @bs_str_concat(ptr @.str_55, ptr %r61)
  %r63 = call ptr @bs_str_concat(ptr %r62, ptr @.str_44)
  %r64 = load ptr, ptr %r5
  %r65 = getelementptr inbounds i8, ptr %r64, i64 24
  %r66 = load ptr, ptr %r65
  %r67 = call ptr @bs_str_concat(ptr %r63, ptr %r66)
  %r68 = call ptr @bs_str_concat(ptr %r67, ptr @.str_56)
  %r69 = load ptr, ptr %r27
  %r70 = call ptr @bs_str_concat(ptr %r68, ptr %r69)
  %r71 = call ptr @bs_str_concat(ptr %r70, ptr @.str_42)
  %r72 = load ptr, ptr %r17
  %r73 = call ptr @bs_str_concat(ptr %r71, ptr %r72)
  %r74 = call ptr @bs_str_concat(ptr %r73, ptr @.str_57)
  %r75 = load ptr, ptr %r27
  %r76 = call ptr @bs_str_concat(ptr %r74, ptr %r75)
  %r77 = call ptr @bs_str_concat(ptr %r76, ptr @.str_58)
  %r78 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r58, ptr %r77)
  store ptr %r78, ptr %r5
  store i64 0, ptr %r57
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r79 = load i64, ptr %r57
  store i64 %r79, ptr %r44
  br label %if_x_19
if_e_18:
  br label %if_x_19
if_x_19:
  %r80 = load i64, ptr %r44
  %r81 = load ptr, ptr %r3
  %r82 = getelementptr inbounds i8, ptr %r81, i64 12
  %r83 = load i32, ptr %r82
  %r84 = zext i32 %r83 to i64
  %r85 = getelementptr inbounds i8, ptr %r81, i64 24
  %r86 = load ptr, ptr %r85
  store i64 0, ptr %r87
  br label %f_c_25
f_c_25:
  %r89 = load i64, ptr %r87
  %r90 = icmp slt i64 %r89, %r84
  br i1 %r90, label %f_b_26, label %f_e_28
f_b_26:
  %r91 = getelementptr inbounds i64, ptr %r86, i64 %r89
  %r92 = load i64, ptr %r91
  %r93 = inttoptr i64 %r92 to ptr
  store ptr %r93, ptr %r88
  %r94 = load ptr, ptr %r5
  %r95 = load ptr, ptr %r88
  %r96 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r94, ptr %r95)
  store ptr %r96, ptr %r97
  %r98 = load ptr, ptr %r97
  %r99 = getelementptr inbounds i8, ptr %r98, i64 16
  %r100 = load ptr, ptr %r99
  call void @bs_inc_rc(ptr %r100)
  store ptr %r100, ptr %r5
  %r101 = load ptr, ptr %r97
  call void @bs_dec_rc(ptr %r101)
  br label %f_s_27
f_s_27:
  %r102 = add i64 %r89, 1
  store i64 %r102, ptr %r87
  br label %f_c_25
f_e_28:
  %r104 = load ptr, ptr %r27
  %r105 = call i8 @bs_str_eq(ptr %r104, ptr @.str_15)
  %r106 = icmp ne i8 %r105, 0
  store i1 %r106, ptr %r103
  br i1 %r106, label %sc_rhs_29, label %sc_end_30
sc_rhs_29:
  %r107 = load ptr, ptr %r17
  %r108 = call i8 @bs_str_eq(ptr %r107, ptr @.str_59)
  %r109 = icmp ne i8 %r108, 0
  store i1 %r109, ptr %r103
  br label %sc_end_30
sc_end_30:
  %r110 = load i1, ptr %r103
  store i64 0, ptr %r111
  br i1 %r110, label %if_t_31, label %if_e_32
if_t_31:
  %r112 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r113 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r113)
  %r114 = getelementptr inbounds i8, ptr %r112, i64 16
  store ptr %r113, ptr %r114
  call void @bs_inc_rc(ptr @.str_60)
  %r115 = getelementptr inbounds i8, ptr %r112, i64 24
  store ptr @.str_60, ptr %r115
  %r116 = load ptr, ptr %r5
  %r117 = icmp ne ptr %r116, %r112
  br i1 %r117, label %arc_d_34, label %arc_s_35
arc_d_34:
  call void @bs_dec_rc(ptr %r116)
  br label %arc_s_35
arc_s_35:
  ret ptr %r112
if_e_32:
  br label %if_x_33
if_x_33:
  %r118 = load i64, ptr %r111
  %r119 = inttoptr i64 %r118 to ptr
  %r121 = load ptr, ptr %r27
  %r122 = call i8 @bs_str_eq(ptr %r121, ptr @.str_15)
  %r123 = icmp ne i8 %r122, 0
  store i1 %r123, ptr %r120
  br i1 %r123, label %sc_rhs_36, label %sc_end_37
sc_rhs_36:
  %r124 = load ptr, ptr %r17
  %r125 = call i8 @bs_str_eq(ptr %r124, ptr @.str_61)
  %r126 = icmp ne i8 %r125, 0
  store i1 %r126, ptr %r120
  br label %sc_end_37
sc_end_37:
  %r127 = load i1, ptr %r120
  store i64 0, ptr %r128
  br i1 %r127, label %if_t_38, label %if_e_39
if_t_38:
  %r129 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r130 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r130)
  %r131 = getelementptr inbounds i8, ptr %r129, i64 16
  store ptr %r130, ptr %r131
  call void @bs_inc_rc(ptr @.str_62)
  %r132 = getelementptr inbounds i8, ptr %r129, i64 24
  store ptr @.str_62, ptr %r132
  %r133 = load ptr, ptr %r5
  %r134 = icmp ne ptr %r133, %r129
  br i1 %r134, label %arc_d_41, label %arc_s_42
arc_d_41:
  call void @bs_dec_rc(ptr %r133)
  br label %arc_s_42
arc_s_42:
  ret ptr %r129
if_e_39:
  br label %if_x_40
if_x_40:
  %r135 = load i64, ptr %r128
  %r136 = inttoptr i64 %r135 to ptr
  %r138 = load ptr, ptr %r27
  %r139 = call i8 @bs_str_eq(ptr %r138, ptr @.str_15)
  %r140 = icmp ne i8 %r139, 0
  store i1 %r140, ptr %r137
  br i1 %r140, label %sc_rhs_43, label %sc_end_44
sc_rhs_43:
  %r142 = load ptr, ptr %r17
  %r143 = call i8 @bs_str_eq(ptr %r142, ptr @.str_63)
  %r144 = icmp ne i8 %r143, 0
  store i1 %r144, ptr %r141
  br i1 %r144, label %sc_end_46, label %sc_rhs_45
sc_rhs_45:
  %r145 = load ptr, ptr %r17
  %r146 = call i8 @bs_str_eq(ptr %r145, ptr @.str_64)
  %r147 = icmp ne i8 %r146, 0
  store i1 %r147, ptr %r141
  br label %sc_end_46
sc_end_46:
  %r148 = load i1, ptr %r141
  store i1 %r148, ptr %r137
  br label %sc_end_44
sc_end_44:
  %r149 = load i1, ptr %r137
  store i64 0, ptr %r150
  br i1 %r149, label %if_t_47, label %if_e_48
if_t_47:
  %r151 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r152 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r152)
  %r153 = getelementptr inbounds i8, ptr %r151, i64 16
  store ptr %r152, ptr %r153
  call void @bs_inc_rc(ptr @.str_24)
  %r154 = getelementptr inbounds i8, ptr %r151, i64 24
  store ptr @.str_24, ptr %r154
  %r155 = load ptr, ptr %r5
  %r156 = icmp ne ptr %r155, %r151
  br i1 %r156, label %arc_d_50, label %arc_s_51
arc_d_50:
  call void @bs_dec_rc(ptr %r155)
  br label %arc_s_51
arc_s_51:
  ret ptr %r151
if_e_48:
  br label %if_x_49
if_x_49:
  %r157 = load i64, ptr %r150
  %r158 = inttoptr i64 %r157 to ptr
  %r160 = load ptr, ptr %r27
  %r161 = call i8 @bs_str_eq(ptr %r160, ptr @.str_16)
  %r162 = icmp ne i8 %r161, 0
  store i1 %r162, ptr %r159
  br i1 %r162, label %sc_rhs_52, label %sc_end_53
sc_rhs_52:
  %r163 = load ptr, ptr %r17
  %r164 = call i8 @bs_str_eq(ptr %r163, ptr @.str_65)
  %r165 = icmp ne i8 %r164, 0
  store i1 %r165, ptr %r159
  br label %sc_end_53
sc_end_53:
  %r166 = load i1, ptr %r159
  store i64 0, ptr %r167
  br i1 %r166, label %if_t_54, label %if_e_55
if_t_54:
  %r168 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r169 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r169)
  %r170 = getelementptr inbounds i8, ptr %r168, i64 16
  store ptr %r169, ptr %r170
  call void @bs_inc_rc(ptr @.str_66)
  %r171 = getelementptr inbounds i8, ptr %r168, i64 24
  store ptr @.str_66, ptr %r171
  %r172 = load ptr, ptr %r5
  %r173 = icmp ne ptr %r172, %r168
  br i1 %r173, label %arc_d_57, label %arc_s_58
arc_d_57:
  call void @bs_dec_rc(ptr %r172)
  br label %arc_s_58
arc_s_58:
  ret ptr %r168
if_e_55:
  br label %if_x_56
if_x_56:
  %r174 = load i64, ptr %r167
  %r175 = inttoptr i64 %r174 to ptr
  %r177 = load ptr, ptr %r27
  %r178 = call i8 @bs_str_eq(ptr %r177, ptr @.str_16)
  %r179 = icmp ne i8 %r178, 0
  store i1 %r179, ptr %r176
  br i1 %r179, label %sc_rhs_59, label %sc_end_60
sc_rhs_59:
  %r180 = load ptr, ptr %r17
  %r181 = call i8 @bs_str_eq(ptr %r180, ptr @.str_67)
  %r182 = icmp ne i8 %r181, 0
  store i1 %r182, ptr %r176
  br label %sc_end_60
sc_end_60:
  %r183 = load i1, ptr %r176
  store i64 0, ptr %r184
  br i1 %r183, label %if_t_61, label %if_e_62
if_t_61:
  %r185 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r186 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r186)
  %r187 = getelementptr inbounds i8, ptr %r185, i64 16
  store ptr %r186, ptr %r187
  call void @bs_inc_rc(ptr @.str_68)
  %r188 = getelementptr inbounds i8, ptr %r185, i64 24
  store ptr @.str_68, ptr %r188
  %r189 = load ptr, ptr %r5
  %r190 = icmp ne ptr %r189, %r185
  br i1 %r190, label %arc_d_64, label %arc_s_65
arc_d_64:
  call void @bs_dec_rc(ptr %r189)
  br label %arc_s_65
arc_s_65:
  ret ptr %r185
if_e_62:
  br label %if_x_63
if_x_63:
  %r191 = load i64, ptr %r184
  %r192 = inttoptr i64 %r191 to ptr
  %r194 = load ptr, ptr %r27
  %r195 = call i8 @bs_str_eq(ptr %r194, ptr @.str_16)
  %r196 = icmp ne i8 %r195, 0
  store i1 %r196, ptr %r193
  br i1 %r196, label %sc_rhs_66, label %sc_end_67
sc_rhs_66:
  %r197 = load ptr, ptr %r17
  %r198 = call i8 @bs_str_eq(ptr %r197, ptr @.str_69)
  %r199 = icmp ne i8 %r198, 0
  store i1 %r199, ptr %r193
  br label %sc_end_67
sc_end_67:
  %r200 = load i1, ptr %r193
  store i64 0, ptr %r201
  br i1 %r200, label %if_t_68, label %if_e_69
if_t_68:
  %r202 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r203 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r203)
  %r204 = getelementptr inbounds i8, ptr %r202, i64 16
  store ptr %r203, ptr %r204
  call void @bs_inc_rc(ptr @.str_25)
  %r205 = getelementptr inbounds i8, ptr %r202, i64 24
  store ptr @.str_25, ptr %r205
  %r206 = load ptr, ptr %r5
  %r207 = icmp ne ptr %r206, %r202
  br i1 %r207, label %arc_d_71, label %arc_s_72
arc_d_71:
  call void @bs_dec_rc(ptr %r206)
  br label %arc_s_72
arc_s_72:
  ret ptr %r202
if_e_69:
  br label %if_x_70
if_x_70:
  %r208 = load i64, ptr %r201
  %r209 = inttoptr i64 %r208 to ptr
  %r211 = load ptr, ptr %r27
  %r212 = call i8 @bs_str_eq(ptr %r211, ptr @.str_17)
  %r213 = icmp ne i8 %r212, 0
  store i1 %r213, ptr %r210
  br i1 %r213, label %sc_rhs_73, label %sc_end_74
sc_rhs_73:
  %r214 = load ptr, ptr %r17
  %r215 = call i8 @bs_str_eq(ptr %r214, ptr @.str_70)
  %r216 = icmp ne i8 %r215, 0
  store i1 %r216, ptr %r210
  br label %sc_end_74
sc_end_74:
  %r217 = load i1, ptr %r210
  store i64 0, ptr %r218
  br i1 %r217, label %if_t_75, label %if_e_76
if_t_75:
  %r219 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r220 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r220)
  %r221 = getelementptr inbounds i8, ptr %r219, i64 16
  store ptr %r220, ptr %r221
  call void @bs_inc_rc(ptr @.str_66)
  %r222 = getelementptr inbounds i8, ptr %r219, i64 24
  store ptr @.str_66, ptr %r222
  %r223 = load ptr, ptr %r5
  %r224 = icmp ne ptr %r223, %r219
  br i1 %r224, label %arc_d_78, label %arc_s_79
arc_d_78:
  call void @bs_dec_rc(ptr %r223)
  br label %arc_s_79
arc_s_79:
  ret ptr %r219
if_e_76:
  br label %if_x_77
if_x_77:
  %r225 = load i64, ptr %r218
  %r226 = inttoptr i64 %r225 to ptr
  %r228 = load ptr, ptr %r27
  %r229 = call i8 @bs_str_eq(ptr %r228, ptr @.str_18)
  %r230 = icmp ne i8 %r229, 0
  store i1 %r230, ptr %r227
  br i1 %r230, label %sc_rhs_80, label %sc_end_81
sc_rhs_80:
  %r232 = load ptr, ptr %r17
  %r233 = call i8 @bs_str_eq(ptr %r232, ptr @.str_71)
  %r234 = icmp ne i8 %r233, 0
  store i1 %r234, ptr %r231
  br i1 %r234, label %sc_end_83, label %sc_rhs_82
sc_rhs_82:
  %r235 = load ptr, ptr %r17
  %r236 = call i8 @bs_str_eq(ptr %r235, ptr @.str_72)
  %r237 = icmp ne i8 %r236, 0
  store i1 %r237, ptr %r231
  br label %sc_end_83
sc_end_83:
  %r238 = load i1, ptr %r231
  store i1 %r238, ptr %r227
  br label %sc_end_81
sc_end_81:
  %r239 = load i1, ptr %r227
  store i64 0, ptr %r240
  br i1 %r239, label %if_t_84, label %if_e_85
if_t_84:
  %r241 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r242 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r242)
  %r243 = getelementptr inbounds i8, ptr %r241, i64 16
  store ptr %r242, ptr %r243
  call void @bs_inc_rc(ptr @.str_22)
  %r244 = getelementptr inbounds i8, ptr %r241, i64 24
  store ptr @.str_22, ptr %r244
  %r245 = load ptr, ptr %r5
  %r246 = icmp ne ptr %r245, %r241
  br i1 %r246, label %arc_d_87, label %arc_s_88
arc_d_87:
  call void @bs_dec_rc(ptr %r245)
  br label %arc_s_88
arc_s_88:
  ret ptr %r241
if_e_85:
  br label %if_x_86
if_x_86:
  %r247 = load i64, ptr %r240
  %r248 = inttoptr i64 %r247 to ptr
  %r250 = load ptr, ptr %r27
  %r251 = call i8 @bs_str_eq(ptr %r250, ptr @.str_20)
  %r252 = icmp ne i8 %r251, 0
  store i1 %r252, ptr %r249
  br i1 %r252, label %sc_rhs_89, label %sc_end_90
sc_rhs_89:
  %r254 = load ptr, ptr %r17
  %r255 = call i8 @bs_str_eq(ptr %r254, ptr @.str_73)
  %r256 = icmp ne i8 %r255, 0
  store i1 %r256, ptr %r253
  br i1 %r256, label %sc_end_92, label %sc_rhs_91
sc_rhs_91:
  %r257 = load ptr, ptr %r17
  %r258 = call i8 @bs_str_eq(ptr %r257, ptr @.str_74)
  %r259 = icmp ne i8 %r258, 0
  store i1 %r259, ptr %r253
  br label %sc_end_92
sc_end_92:
  %r260 = load i1, ptr %r253
  store i1 %r260, ptr %r249
  br label %sc_end_90
sc_end_90:
  %r261 = load i1, ptr %r249
  store i64 0, ptr %r262
  br i1 %r261, label %if_t_93, label %if_e_94
if_t_93:
  %r263 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r264 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r264)
  %r265 = getelementptr inbounds i8, ptr %r263, i64 16
  store ptr %r264, ptr %r265
  call void @bs_inc_rc(ptr @.str_60)
  %r266 = getelementptr inbounds i8, ptr %r263, i64 24
  store ptr @.str_60, ptr %r266
  %r267 = load ptr, ptr %r5
  %r268 = icmp ne ptr %r267, %r263
  br i1 %r268, label %arc_d_96, label %arc_s_97
arc_d_96:
  call void @bs_dec_rc(ptr %r267)
  br label %arc_s_97
arc_s_97:
  ret ptr %r263
if_e_94:
  br label %if_x_95
if_x_95:
  %r269 = load i64, ptr %r262
  %r270 = inttoptr i64 %r269 to ptr
  %r271 = load ptr, ptr %r27
  %r272 = call i8 @bs_str_eq(ptr %r271, ptr @.str_19)
  %r273 = icmp ne i8 %r272, 0
  store i64 0, ptr %r274
  br i1 %r273, label %if_t_98, label %if_e_99
if_t_98:
  %r275 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r276 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r276)
  %r277 = getelementptr inbounds i8, ptr %r275, i64 16
  store ptr %r276, ptr %r277
  call void @bs_inc_rc(ptr @.str_60)
  %r278 = getelementptr inbounds i8, ptr %r275, i64 24
  store ptr @.str_60, ptr %r278
  %r279 = load ptr, ptr %r5
  %r280 = icmp ne ptr %r279, %r275
  br i1 %r280, label %arc_d_101, label %arc_s_102
arc_d_101:
  call void @bs_dec_rc(ptr %r279)
  br label %arc_s_102
arc_s_102:
  ret ptr %r275
if_e_99:
  br label %if_x_100
if_x_100:
  %r281 = load i64, ptr %r274
  %r282 = inttoptr i64 %r281 to ptr
  %r284 = load ptr, ptr %r27
  %r285 = call i8 @bs_str_eq(ptr %r284, ptr @.str_28)
  %r286 = icmp ne i8 %r285, 0
  store i1 %r286, ptr %r283
  br i1 %r286, label %sc_rhs_103, label %sc_end_104
sc_rhs_103:
  %r289 = load ptr, ptr %r17
  %r290 = call i8 @bs_str_eq(ptr %r289, ptr @.str_75)
  %r291 = icmp ne i8 %r290, 0
  store i1 %r291, ptr %r288
  br i1 %r291, label %sc_end_106, label %sc_rhs_105
sc_rhs_105:
  %r292 = load ptr, ptr %r17
  %r293 = call i8 @bs_str_eq(ptr %r292, ptr @.str_76)
  %r294 = icmp ne i8 %r293, 0
  store i1 %r294, ptr %r288
  br label %sc_end_106
sc_end_106:
  %r295 = load i1, ptr %r288
  store i1 %r295, ptr %r287
  br i1 %r295, label %sc_end_108, label %sc_rhs_107
sc_rhs_107:
  %r296 = load ptr, ptr %r17
  %r297 = call i8 @bs_str_eq(ptr %r296, ptr @.str_77)
  %r298 = icmp ne i8 %r297, 0
  store i1 %r298, ptr %r287
  br label %sc_end_108
sc_end_108:
  %r299 = load i1, ptr %r287
  store i1 %r299, ptr %r283
  br label %sc_end_104
sc_end_104:
  %r300 = load i1, ptr %r283
  store i64 0, ptr %r301
  br i1 %r300, label %if_t_109, label %if_e_110
if_t_109:
  %r302 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r303 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r303)
  %r304 = getelementptr inbounds i8, ptr %r302, i64 16
  store ptr %r303, ptr %r304
  call void @bs_inc_rc(ptr @.str_25)
  %r305 = getelementptr inbounds i8, ptr %r302, i64 24
  store ptr @.str_25, ptr %r305
  %r306 = load ptr, ptr %r5
  %r307 = icmp ne ptr %r306, %r302
  br i1 %r307, label %arc_d_112, label %arc_s_113
arc_d_112:
  call void @bs_dec_rc(ptr %r306)
  br label %arc_s_113
arc_s_113:
  ret ptr %r302
if_e_110:
  br label %if_x_111
if_x_111:
  %r308 = load i64, ptr %r301
  %r309 = inttoptr i64 %r308 to ptr
  %r311 = load ptr, ptr %r27
  %r312 = call i8 @bs_str_eq(ptr %r311, ptr @.str_28)
  %r313 = icmp ne i8 %r312, 0
  store i1 %r313, ptr %r310
  br i1 %r313, label %sc_rhs_114, label %sc_end_115
sc_rhs_114:
  %r314 = load ptr, ptr %r17
  %r315 = call i8 @bs_str_eq(ptr %r314, ptr @.str_78)
  %r316 = icmp ne i8 %r315, 0
  store i1 %r316, ptr %r310
  br label %sc_end_115
sc_end_115:
  %r317 = load i1, ptr %r310
  store i64 0, ptr %r318
  br i1 %r317, label %if_t_116, label %if_e_117
if_t_116:
  %r319 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r320 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r320)
  %r321 = getelementptr inbounds i8, ptr %r319, i64 16
  store ptr %r320, ptr %r321
  call void @bs_inc_rc(ptr @.str_30)
  %r322 = getelementptr inbounds i8, ptr %r319, i64 24
  store ptr @.str_30, ptr %r322
  %r323 = load ptr, ptr %r5
  %r324 = icmp ne ptr %r323, %r319
  br i1 %r324, label %arc_d_119, label %arc_s_120
arc_d_119:
  call void @bs_dec_rc(ptr %r323)
  br label %arc_s_120
arc_s_120:
  ret ptr %r319
if_e_117:
  br label %if_x_118
if_x_118:
  %r325 = load i64, ptr %r318
  %r326 = inttoptr i64 %r325 to ptr
  %r328 = load ptr, ptr %r27
  %r329 = call i8 @bs_str_eq(ptr %r328, ptr @.str_21)
  %r330 = icmp ne i8 %r329, 0
  store i1 %r330, ptr %r327
  br i1 %r330, label %sc_rhs_121, label %sc_end_122
sc_rhs_121:
  %r333 = load ptr, ptr %r17
  %r334 = call i8 @bs_str_eq(ptr %r333, ptr @.str_79)
  %r335 = icmp ne i8 %r334, 0
  store i1 %r335, ptr %r332
  br i1 %r335, label %sc_end_124, label %sc_rhs_123
sc_rhs_123:
  %r336 = load ptr, ptr %r17
  %r337 = call i8 @bs_str_eq(ptr %r336, ptr @.str_80)
  %r338 = icmp ne i8 %r337, 0
  store i1 %r338, ptr %r332
  br label %sc_end_124
sc_end_124:
  %r339 = load i1, ptr %r332
  store i1 %r339, ptr %r331
  br i1 %r339, label %sc_end_126, label %sc_rhs_125
sc_rhs_125:
  %r340 = load ptr, ptr %r17
  %r341 = call i8 @bs_str_eq(ptr %r340, ptr @.str_81)
  %r342 = icmp ne i8 %r341, 0
  store i1 %r342, ptr %r331
  br label %sc_end_126
sc_end_126:
  %r343 = load i1, ptr %r331
  store i1 %r343, ptr %r327
  br label %sc_end_122
sc_end_122:
  %r344 = load i1, ptr %r327
  store i64 0, ptr %r345
  br i1 %r344, label %if_t_127, label %if_e_128
if_t_127:
  %r346 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r347 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r347)
  %r348 = getelementptr inbounds i8, ptr %r346, i64 16
  store ptr %r347, ptr %r348
  call void @bs_inc_rc(ptr @.str_82)
  %r349 = getelementptr inbounds i8, ptr %r346, i64 24
  store ptr @.str_82, ptr %r349
  %r350 = load ptr, ptr %r5
  %r351 = icmp ne ptr %r350, %r346
  br i1 %r351, label %arc_d_130, label %arc_s_131
arc_d_130:
  call void @bs_dec_rc(ptr %r350)
  br label %arc_s_131
arc_s_131:
  ret ptr %r346
if_e_128:
  br label %if_x_129
if_x_129:
  %r352 = load i64, ptr %r345
  %r353 = inttoptr i64 %r352 to ptr
  %r355 = load ptr, ptr %r27
  %r356 = call i8 @bs_str_eq(ptr %r355, ptr @.str_21)
  %r357 = icmp ne i8 %r356, 0
  store i1 %r357, ptr %r354
  br i1 %r357, label %sc_rhs_132, label %sc_end_133
sc_rhs_132:
  %r358 = load ptr, ptr %r17
  %r359 = call i8 @bs_str_eq(ptr %r358, ptr @.str_83)
  %r360 = icmp ne i8 %r359, 0
  store i1 %r360, ptr %r354
  br label %sc_end_133
sc_end_133:
  %r361 = load i1, ptr %r354
  store i64 0, ptr %r362
  br i1 %r361, label %if_t_134, label %if_e_135
if_t_134:
  %r363 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r364 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r364)
  %r365 = getelementptr inbounds i8, ptr %r363, i64 16
  store ptr %r364, ptr %r365
  call void @bs_inc_rc(ptr @.str_60)
  %r366 = getelementptr inbounds i8, ptr %r363, i64 24
  store ptr @.str_60, ptr %r366
  %r367 = load ptr, ptr %r5
  %r368 = icmp ne ptr %r367, %r363
  br i1 %r368, label %arc_d_137, label %arc_s_138
arc_d_137:
  call void @bs_dec_rc(ptr %r367)
  br label %arc_s_138
arc_s_138:
  ret ptr %r363
if_e_135:
  br label %if_x_136
if_x_136:
  %r369 = load i64, ptr %r362
  %r370 = inttoptr i64 %r369 to ptr
  %r372 = load ptr, ptr %r27
  %r373 = call i8 @bs_str_eq(ptr %r372, ptr @.str_21)
  %r374 = icmp ne i8 %r373, 0
  store i1 %r374, ptr %r371
  br i1 %r374, label %sc_rhs_139, label %sc_end_140
sc_rhs_139:
  %r375 = load ptr, ptr %r17
  %r376 = call i8 @bs_str_eq(ptr %r375, ptr @.str_84)
  %r377 = icmp ne i8 %r376, 0
  store i1 %r377, ptr %r371
  br label %sc_end_140
sc_end_140:
  %r378 = load i1, ptr %r371
  store i64 0, ptr %r379
  br i1 %r378, label %if_t_141, label %if_e_142
if_t_141:
  %r380 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r381 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r381)
  %r382 = getelementptr inbounds i8, ptr %r380, i64 16
  store ptr %r381, ptr %r382
  call void @bs_inc_rc(ptr @.str_85)
  %r383 = getelementptr inbounds i8, ptr %r380, i64 24
  store ptr @.str_85, ptr %r383
  %r384 = load ptr, ptr %r5
  %r385 = icmp ne ptr %r384, %r380
  br i1 %r385, label %arc_d_144, label %arc_s_145
arc_d_144:
  call void @bs_dec_rc(ptr %r384)
  br label %arc_s_145
arc_s_145:
  ret ptr %r380
if_e_142:
  br label %if_x_143
if_x_143:
  %r386 = load i64, ptr %r379
  %r387 = inttoptr i64 %r386 to ptr
  %r389 = load ptr, ptr %r27
  %r390 = call i8 @bs_str_eq(ptr %r389, ptr @.str_21)
  %r391 = icmp ne i8 %r390, 0
  store i1 %r391, ptr %r388
  br i1 %r391, label %sc_rhs_146, label %sc_end_147
sc_rhs_146:
  %r392 = load ptr, ptr %r17
  %r393 = call i8 @bs_str_eq(ptr %r392, ptr @.str_86)
  %r394 = icmp ne i8 %r393, 0
  store i1 %r394, ptr %r388
  br label %sc_end_147
sc_end_147:
  %r395 = load i1, ptr %r388
  store i64 0, ptr %r396
  br i1 %r395, label %if_t_148, label %if_e_149
if_t_148:
  %r397 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r398 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r398)
  %r399 = getelementptr inbounds i8, ptr %r397, i64 16
  store ptr %r398, ptr %r399
  call void @bs_inc_rc(ptr @.str_6)
  %r400 = getelementptr inbounds i8, ptr %r397, i64 24
  store ptr @.str_6, ptr %r400
  %r401 = load ptr, ptr %r5
  %r402 = icmp ne ptr %r401, %r397
  br i1 %r402, label %arc_d_151, label %arc_s_152
arc_d_151:
  call void @bs_dec_rc(ptr %r401)
  br label %arc_s_152
arc_s_152:
  ret ptr %r397
if_e_149:
  br label %if_x_150
if_x_150:
  %r403 = load i64, ptr %r396
  %r404 = inttoptr i64 %r403 to ptr
  %r406 = load ptr, ptr %r27
  %r407 = call i8 @bs_str_eq(ptr %r406, ptr @.str_15)
  %r408 = icmp ne i8 %r407, 0
  store i1 %r408, ptr %r405
  br i1 %r408, label %sc_rhs_153, label %sc_end_154
sc_rhs_153:
  %r409 = load ptr, ptr %r17
  %r410 = call i8 @bs_str_eq(ptr %r409, ptr @.str_87)
  %r411 = icmp ne i8 %r410, 0
  store i1 %r411, ptr %r405
  br label %sc_end_154
sc_end_154:
  %r412 = load i1, ptr %r405
  store i64 0, ptr %r413
  br i1 %r412, label %if_t_155, label %if_e_156
if_t_155:
  %r414 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r415 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r415)
  %r416 = getelementptr inbounds i8, ptr %r414, i64 16
  store ptr %r415, ptr %r416
  call void @bs_inc_rc(ptr @.str_85)
  %r417 = getelementptr inbounds i8, ptr %r414, i64 24
  store ptr @.str_85, ptr %r417
  %r418 = load ptr, ptr %r5
  %r419 = icmp ne ptr %r418, %r414
  br i1 %r419, label %arc_d_158, label %arc_s_159
arc_d_158:
  call void @bs_dec_rc(ptr %r418)
  br label %arc_s_159
arc_s_159:
  ret ptr %r414
if_e_156:
  br label %if_x_157
if_x_157:
  %r420 = load i64, ptr %r413
  %r421 = inttoptr i64 %r420 to ptr
  %r423 = load ptr, ptr %r27
  %r424 = call i8 @bs_str_eq(ptr %r423, ptr @.str_88)
  %r425 = icmp ne i8 %r424, 0
  store i1 %r425, ptr %r422
  br i1 %r425, label %sc_rhs_160, label %sc_end_161
sc_rhs_160:
  %r427 = load ptr, ptr %r17
  %r428 = call i8 @bs_str_eq(ptr %r427, ptr @.str_89)
  %r429 = icmp ne i8 %r428, 0
  store i1 %r429, ptr %r426
  br i1 %r429, label %sc_end_163, label %sc_rhs_162
sc_rhs_162:
  %r430 = load ptr, ptr %r17
  %r431 = call i8 @bs_str_eq(ptr %r430, ptr @.str_90)
  %r432 = icmp ne i8 %r431, 0
  store i1 %r432, ptr %r426
  br label %sc_end_163
sc_end_163:
  %r433 = load i1, ptr %r426
  store i1 %r433, ptr %r422
  br label %sc_end_161
sc_end_161:
  %r434 = load i1, ptr %r422
  store i64 0, ptr %r435
  br i1 %r434, label %if_t_164, label %if_e_165
if_t_164:
  %r436 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r437 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r437)
  %r438 = getelementptr inbounds i8, ptr %r436, i64 16
  store ptr %r437, ptr %r438
  call void @bs_inc_rc(ptr @.str_23)
  %r439 = getelementptr inbounds i8, ptr %r436, i64 24
  store ptr @.str_23, ptr %r439
  %r440 = load ptr, ptr %r5
  %r441 = icmp ne ptr %r440, %r436
  br i1 %r441, label %arc_d_167, label %arc_s_168
arc_d_167:
  call void @bs_dec_rc(ptr %r440)
  br label %arc_s_168
arc_s_168:
  ret ptr %r436
if_e_165:
  br label %if_x_166
if_x_166:
  %r442 = load i64, ptr %r435
  %r443 = inttoptr i64 %r442 to ptr
  %r445 = load ptr, ptr %r27
  %r446 = call i8 @bs_str_eq(ptr %r445, ptr @.str_26)
  %r447 = icmp ne i8 %r446, 0
  store i1 %r447, ptr %r444
  br i1 %r447, label %sc_rhs_169, label %sc_end_170
sc_rhs_169:
  %r448 = load ptr, ptr %r17
  %r449 = call i8 @bs_str_eq(ptr %r448, ptr @.str_91)
  %r450 = icmp ne i8 %r449, 0
  store i1 %r450, ptr %r444
  br label %sc_end_170
sc_end_170:
  %r451 = load i1, ptr %r444
  store i64 0, ptr %r452
  br i1 %r451, label %if_t_171, label %if_e_172
if_t_171:
  %r453 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r454 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r454)
  %r455 = getelementptr inbounds i8, ptr %r453, i64 16
  store ptr %r454, ptr %r455
  call void @bs_inc_rc(ptr @.str_25)
  %r456 = getelementptr inbounds i8, ptr %r453, i64 24
  store ptr @.str_25, ptr %r456
  %r457 = load ptr, ptr %r5
  %r458 = icmp ne ptr %r457, %r453
  br i1 %r458, label %arc_d_174, label %arc_s_175
arc_d_174:
  call void @bs_dec_rc(ptr %r457)
  br label %arc_s_175
arc_s_175:
  ret ptr %r453
if_e_172:
  br label %if_x_173
if_x_173:
  %r459 = load i64, ptr %r452
  %r460 = inttoptr i64 %r459 to ptr
  %r462 = load ptr, ptr %r27
  %r463 = call i8 @bs_str_eq(ptr %r462, ptr @.str_26)
  %r464 = icmp ne i8 %r463, 0
  store i1 %r464, ptr %r461
  br i1 %r464, label %sc_rhs_176, label %sc_end_177
sc_rhs_176:
  %r465 = load ptr, ptr %r17
  %r466 = call i8 @bs_str_eq(ptr %r465, ptr @.str_92)
  %r467 = icmp ne i8 %r466, 0
  store i1 %r467, ptr %r461
  br label %sc_end_177
sc_end_177:
  %r468 = load i1, ptr %r461
  store i64 0, ptr %r469
  br i1 %r468, label %if_t_178, label %if_e_179
if_t_178:
  %r470 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r471 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r471)
  %r472 = getelementptr inbounds i8, ptr %r470, i64 16
  store ptr %r471, ptr %r472
  call void @bs_inc_rc(ptr @.str_24)
  %r473 = getelementptr inbounds i8, ptr %r470, i64 24
  store ptr @.str_24, ptr %r473
  %r474 = load ptr, ptr %r5
  %r475 = icmp ne ptr %r474, %r470
  br i1 %r475, label %arc_d_181, label %arc_s_182
arc_d_181:
  call void @bs_dec_rc(ptr %r474)
  br label %arc_s_182
arc_s_182:
  ret ptr %r470
if_e_179:
  br label %if_x_180
if_x_180:
  %r476 = load i64, ptr %r469
  %r477 = inttoptr i64 %r476 to ptr
  %r479 = load ptr, ptr %r27
  %r480 = call i8 @bs_str_eq(ptr %r479, ptr @.str_26)
  %r481 = icmp ne i8 %r480, 0
  store i1 %r481, ptr %r478
  br i1 %r481, label %sc_rhs_183, label %sc_end_184
sc_rhs_183:
  %r482 = load ptr, ptr %r17
  %r483 = call i8 @bs_str_eq(ptr %r482, ptr @.str_93)
  %r484 = icmp ne i8 %r483, 0
  store i1 %r484, ptr %r478
  br label %sc_end_184
sc_end_184:
  %r485 = load i1, ptr %r478
  store i64 0, ptr %r486
  br i1 %r485, label %if_t_185, label %if_e_186
if_t_185:
  %r487 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r488 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r488)
  %r489 = getelementptr inbounds i8, ptr %r487, i64 16
  store ptr %r488, ptr %r489
  call void @bs_inc_rc(ptr @.str_66)
  %r490 = getelementptr inbounds i8, ptr %r487, i64 24
  store ptr @.str_66, ptr %r490
  %r491 = load ptr, ptr %r5
  %r492 = icmp ne ptr %r491, %r487
  br i1 %r492, label %arc_d_188, label %arc_s_189
arc_d_188:
  call void @bs_dec_rc(ptr %r491)
  br label %arc_s_189
arc_s_189:
  ret ptr %r487
if_e_186:
  br label %if_x_187
if_x_187:
  %r493 = load i64, ptr %r486
  %r494 = inttoptr i64 %r493 to ptr
  %r496 = load ptr, ptr %r27
  %r497 = call i8 @bs_str_eq(ptr %r496, ptr @.str_26)
  %r498 = icmp ne i8 %r497, 0
  store i1 %r498, ptr %r495
  br i1 %r498, label %sc_rhs_190, label %sc_end_191
sc_rhs_190:
  %r499 = load ptr, ptr %r17
  %r500 = call i8 @bs_str_eq(ptr %r499, ptr @.str_94)
  %r501 = icmp ne i8 %r500, 0
  store i1 %r501, ptr %r495
  br label %sc_end_191
sc_end_191:
  %r502 = load i1, ptr %r495
  store i64 0, ptr %r503
  br i1 %r502, label %if_t_192, label %if_e_193
if_t_192:
  %r504 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r505 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r505)
  %r506 = getelementptr inbounds i8, ptr %r504, i64 16
  store ptr %r505, ptr %r506
  call void @bs_inc_rc(ptr @.str_95)
  %r507 = getelementptr inbounds i8, ptr %r504, i64 24
  store ptr @.str_95, ptr %r507
  %r508 = load ptr, ptr %r5
  %r509 = icmp ne ptr %r508, %r504
  br i1 %r509, label %arc_d_195, label %arc_s_196
arc_d_195:
  call void @bs_dec_rc(ptr %r508)
  br label %arc_s_196
arc_s_196:
  ret ptr %r504
if_e_193:
  br label %if_x_194
if_x_194:
  %r510 = load i64, ptr %r503
  %r511 = inttoptr i64 %r510 to ptr
  %r513 = load ptr, ptr %r27
  %r514 = call i8 @bs_str_eq(ptr %r513, ptr @.str_26)
  %r515 = icmp ne i8 %r514, 0
  store i1 %r515, ptr %r512
  br i1 %r515, label %sc_rhs_197, label %sc_end_198
sc_rhs_197:
  %r516 = load ptr, ptr %r17
  %r517 = call i8 @bs_str_eq(ptr %r516, ptr @.str_96)
  %r518 = icmp ne i8 %r517, 0
  store i1 %r518, ptr %r512
  br label %sc_end_198
sc_end_198:
  %r519 = load i1, ptr %r512
  store i64 0, ptr %r520
  br i1 %r519, label %if_t_199, label %if_e_200
if_t_199:
  %r521 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r522 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r522)
  %r523 = getelementptr inbounds i8, ptr %r521, i64 16
  store ptr %r522, ptr %r523
  call void @bs_inc_rc(ptr @.str_97)
  %r524 = getelementptr inbounds i8, ptr %r521, i64 24
  store ptr @.str_97, ptr %r524
  %r525 = load ptr, ptr %r5
  %r526 = icmp ne ptr %r525, %r521
  br i1 %r526, label %arc_d_202, label %arc_s_203
arc_d_202:
  call void @bs_dec_rc(ptr %r525)
  br label %arc_s_203
arc_s_203:
  ret ptr %r521
if_e_200:
  br label %if_x_201
if_x_201:
  %r527 = load i64, ptr %r520
  %r528 = inttoptr i64 %r527 to ptr
  %r530 = load ptr, ptr %r27
  %r531 = call i8 @bs_str_eq(ptr %r530, ptr @.str_26)
  %r532 = icmp ne i8 %r531, 0
  store i1 %r532, ptr %r529
  br i1 %r532, label %sc_rhs_204, label %sc_end_205
sc_rhs_204:
  %r533 = load ptr, ptr %r17
  %r534 = call i8 @bs_str_eq(ptr %r533, ptr @.str_98)
  %r535 = icmp ne i8 %r534, 0
  store i1 %r535, ptr %r529
  br label %sc_end_205
sc_end_205:
  %r536 = load i1, ptr %r529
  store i64 0, ptr %r537
  br i1 %r536, label %if_t_206, label %if_e_207
if_t_206:
  %r538 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r539 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r539)
  %r540 = getelementptr inbounds i8, ptr %r538, i64 16
  store ptr %r539, ptr %r540
  call void @bs_inc_rc(ptr @.str_99)
  %r541 = getelementptr inbounds i8, ptr %r538, i64 24
  store ptr @.str_99, ptr %r541
  %r542 = load ptr, ptr %r5
  %r543 = icmp ne ptr %r542, %r538
  br i1 %r543, label %arc_d_209, label %arc_s_210
arc_d_209:
  call void @bs_dec_rc(ptr %r542)
  br label %arc_s_210
arc_s_210:
  ret ptr %r538
if_e_207:
  br label %if_x_208
if_x_208:
  %r544 = load i64, ptr %r537
  %r545 = inttoptr i64 %r544 to ptr
  %r547 = load ptr, ptr %r27
  %r548 = call i8 @bs_str_eq(ptr %r547, ptr @.str_29)
  %r549 = icmp ne i8 %r548, 0
  store i1 %r549, ptr %r546
  br i1 %r549, label %sc_rhs_211, label %sc_end_212
sc_rhs_211:
  %r550 = load ptr, ptr %r17
  %r551 = call i8 @bs_str_eq(ptr %r550, ptr @.str_100)
  %r552 = icmp ne i8 %r551, 0
  store i1 %r552, ptr %r546
  br label %sc_end_212
sc_end_212:
  %r553 = load i1, ptr %r546
  store i64 0, ptr %r554
  br i1 %r553, label %if_t_213, label %if_e_214
if_t_213:
  %r555 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r556 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r556)
  %r557 = getelementptr inbounds i8, ptr %r555, i64 16
  store ptr %r556, ptr %r557
  call void @bs_inc_rc(ptr @.str_101)
  %r558 = getelementptr inbounds i8, ptr %r555, i64 24
  store ptr @.str_101, ptr %r558
  %r559 = load ptr, ptr %r5
  %r560 = icmp ne ptr %r559, %r555
  br i1 %r560, label %arc_d_216, label %arc_s_217
arc_d_216:
  call void @bs_dec_rc(ptr %r559)
  br label %arc_s_217
arc_s_217:
  ret ptr %r555
if_e_214:
  br label %if_x_215
if_x_215:
  %r561 = load i64, ptr %r554
  %r562 = inttoptr i64 %r561 to ptr
  %r564 = load ptr, ptr %r27
  %r565 = call i8 @bs_str_eq(ptr %r564, ptr @.str_102)
  %r566 = icmp ne i8 %r565, 0
  store i1 %r566, ptr %r563
  br i1 %r566, label %sc_rhs_218, label %sc_end_219
sc_rhs_218:
  %r567 = load ptr, ptr %r17
  %r568 = call i8 @bs_str_eq(ptr %r567, ptr @.str_100)
  %r569 = icmp ne i8 %r568, 0
  store i1 %r569, ptr %r563
  br label %sc_end_219
sc_end_219:
  %r570 = load i1, ptr %r563
  store i64 0, ptr %r571
  br i1 %r570, label %if_t_220, label %if_e_221
if_t_220:
  %r572 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r573 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r573)
  %r574 = getelementptr inbounds i8, ptr %r572, i64 16
  store ptr %r573, ptr %r574
  call void @bs_inc_rc(ptr @.str_102)
  %r575 = getelementptr inbounds i8, ptr %r572, i64 24
  store ptr @.str_102, ptr %r575
  %r576 = load ptr, ptr %r5
  %r577 = icmp ne ptr %r576, %r572
  br i1 %r577, label %arc_d_223, label %arc_s_224
arc_d_223:
  call void @bs_dec_rc(ptr %r576)
  br label %arc_s_224
arc_s_224:
  ret ptr %r572
if_e_221:
  br label %if_x_222
if_x_222:
  %r578 = load i64, ptr %r571
  %r579 = inttoptr i64 %r578 to ptr
  %r581 = load ptr, ptr %r27
  %r582 = call i8 @bs_str_eq(ptr %r581, ptr @.str_103)
  %r583 = icmp ne i8 %r582, 0
  store i1 %r583, ptr %r580
  br i1 %r583, label %sc_rhs_225, label %sc_end_226
sc_rhs_225:
  %r584 = load ptr, ptr %r17
  %r585 = call i8 @bs_str_eq(ptr %r584, ptr @.str_104)
  %r586 = icmp ne i8 %r585, 0
  store i1 %r586, ptr %r580
  br label %sc_end_226
sc_end_226:
  %r587 = load i1, ptr %r580
  store i64 0, ptr %r588
  br i1 %r587, label %if_t_227, label %if_e_228
if_t_227:
  %r589 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r590 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r590)
  %r591 = getelementptr inbounds i8, ptr %r589, i64 16
  store ptr %r590, ptr %r591
  call void @bs_inc_rc(ptr @.str_105)
  %r592 = getelementptr inbounds i8, ptr %r589, i64 24
  store ptr @.str_105, ptr %r592
  %r593 = load ptr, ptr %r5
  %r594 = icmp ne ptr %r593, %r589
  br i1 %r594, label %arc_d_230, label %arc_s_231
arc_d_230:
  call void @bs_dec_rc(ptr %r593)
  br label %arc_s_231
arc_s_231:
  ret ptr %r589
if_e_228:
  br label %if_x_229
if_x_229:
  %r595 = load i64, ptr %r588
  %r596 = inttoptr i64 %r595 to ptr
  %r597 = load ptr, ptr %r27
  %r598 = call i8 @bs_str_eq(ptr %r597, ptr @.str_30)
  %r599 = icmp ne i8 %r598, 0
  store i64 0, ptr %r600
  br i1 %r599, label %if_t_232, label %if_e_233
if_t_232:
  %r601 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r602 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r602)
  %r603 = getelementptr inbounds i8, ptr %r601, i64 16
  store ptr %r602, ptr %r603
  call void @bs_inc_rc(ptr @.str_30)
  %r604 = getelementptr inbounds i8, ptr %r601, i64 24
  store ptr @.str_30, ptr %r604
  %r605 = load ptr, ptr %r5
  %r606 = icmp ne ptr %r605, %r601
  br i1 %r606, label %arc_d_235, label %arc_s_236
arc_d_235:
  call void @bs_dec_rc(ptr %r605)
  br label %arc_s_236
arc_s_236:
  ret ptr %r601
if_e_233:
  br label %if_x_234
if_x_234:
  %r607 = load i64, ptr %r600
  %r608 = inttoptr i64 %r607 to ptr
  %r609 = load ptr, ptr %r27
  %r610 = call i8 @bs_str_eq(ptr %r609, ptr @.str_31)
  %r611 = icmp ne i8 %r610, 0
  store i64 0, ptr %r612
  br i1 %r611, label %if_t_237, label %if_e_238
if_t_237:
  %r613 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r614 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r614)
  %r615 = getelementptr inbounds i8, ptr %r613, i64 16
  store ptr %r614, ptr %r615
  call void @bs_inc_rc(ptr @.str_31)
  %r616 = getelementptr inbounds i8, ptr %r613, i64 24
  store ptr @.str_31, ptr %r616
  %r617 = load ptr, ptr %r5
  %r618 = icmp ne ptr %r617, %r613
  br i1 %r618, label %arc_d_240, label %arc_s_241
arc_d_240:
  call void @bs_dec_rc(ptr %r617)
  br label %arc_s_241
arc_s_241:
  ret ptr %r613
if_e_238:
  br label %if_x_239
if_x_239:
  %r619 = load i64, ptr %r612
  %r620 = inttoptr i64 %r619 to ptr
  %r621 = load ptr, ptr %r27
  %r622 = call i8 @bs_str_eq(ptr %r621, ptr @.str_32)
  %r623 = icmp ne i8 %r622, 0
  store i64 0, ptr %r624
  br i1 %r623, label %if_t_242, label %if_e_243
if_t_242:
  %r625 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r626 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r626)
  %r627 = getelementptr inbounds i8, ptr %r625, i64 16
  store ptr %r626, ptr %r627
  call void @bs_inc_rc(ptr @.str_32)
  %r628 = getelementptr inbounds i8, ptr %r625, i64 24
  store ptr @.str_32, ptr %r628
  %r629 = load ptr, ptr %r5
  %r630 = icmp ne ptr %r629, %r625
  br i1 %r630, label %arc_d_245, label %arc_s_246
arc_d_245:
  call void @bs_dec_rc(ptr %r629)
  br label %arc_s_246
arc_s_246:
  ret ptr %r625
if_e_243:
  br label %if_x_244
if_x_244:
  %r631 = load i64, ptr %r624
  %r632 = inttoptr i64 %r631 to ptr
  %r633 = load ptr, ptr %r27
  %r634 = call i8 @bs_str_eq(ptr %r633, ptr @.str_106)
  %r635 = icmp ne i8 %r634, 0
  store i64 0, ptr %r636
  br i1 %r635, label %if_t_247, label %if_e_248
if_t_247:
  %r637 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r638 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r638)
  %r639 = getelementptr inbounds i8, ptr %r637, i64 16
  store ptr %r638, ptr %r639
  call void @bs_inc_rc(ptr @.str_106)
  %r640 = getelementptr inbounds i8, ptr %r637, i64 24
  store ptr @.str_106, ptr %r640
  %r641 = load ptr, ptr %r5
  %r642 = icmp ne ptr %r641, %r637
  br i1 %r642, label %arc_d_250, label %arc_s_251
arc_d_250:
  call void @bs_dec_rc(ptr %r641)
  br label %arc_s_251
arc_s_251:
  ret ptr %r637
if_e_248:
  br label %if_x_249
if_x_249:
  %r643 = load i64, ptr %r636
  %r644 = inttoptr i64 %r643 to ptr
  %r645 = load ptr, ptr %r27
  %r646 = call i8 @bs_str_eq(ptr %r645, ptr @.str_107)
  %r647 = icmp ne i8 %r646, 0
  store i64 0, ptr %r648
  br i1 %r647, label %if_t_252, label %if_e_253
if_t_252:
  %r649 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r650 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r650)
  %r651 = getelementptr inbounds i8, ptr %r649, i64 16
  store ptr %r650, ptr %r651
  call void @bs_inc_rc(ptr @.str_107)
  %r652 = getelementptr inbounds i8, ptr %r649, i64 24
  store ptr @.str_107, ptr %r652
  %r653 = load ptr, ptr %r5
  %r654 = icmp ne ptr %r653, %r649
  br i1 %r654, label %arc_d_255, label %arc_s_256
arc_d_255:
  call void @bs_dec_rc(ptr %r653)
  br label %arc_s_256
arc_s_256:
  ret ptr %r649
if_e_253:
  br label %if_x_254
if_x_254:
  %r655 = load i64, ptr %r648
  %r656 = inttoptr i64 %r655 to ptr
  %r657 = load ptr, ptr %r27
  %r658 = call i8 @bs_str_eq(ptr %r657, ptr @.str_108)
  %r659 = icmp ne i8 %r658, 0
  store i64 0, ptr %r660
  br i1 %r659, label %if_t_257, label %if_e_258
if_t_257:
  %r661 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r662 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r662)
  %r663 = getelementptr inbounds i8, ptr %r661, i64 16
  store ptr %r662, ptr %r663
  call void @bs_inc_rc(ptr @.str_108)
  %r664 = getelementptr inbounds i8, ptr %r661, i64 24
  store ptr @.str_108, ptr %r664
  %r665 = load ptr, ptr %r5
  %r666 = icmp ne ptr %r665, %r661
  br i1 %r666, label %arc_d_260, label %arc_s_261
arc_d_260:
  call void @bs_dec_rc(ptr %r665)
  br label %arc_s_261
arc_s_261:
  ret ptr %r661
if_e_258:
  br label %if_x_259
if_x_259:
  %r667 = load i64, ptr %r660
  %r668 = inttoptr i64 %r667 to ptr
  %r670 = load ptr, ptr %r27
  %r671 = call i8 @bs_str_eq(ptr %r670, ptr @.str_109)
  %r672 = icmp ne i8 %r671, 0
  store i1 %r672, ptr %r669
  br i1 %r672, label %sc_rhs_262, label %sc_end_263
sc_rhs_262:
  %r674 = load ptr, ptr %r17
  %r675 = call i8 @bs_str_eq(ptr %r674, ptr @.str_110)
  %r676 = icmp ne i8 %r675, 0
  store i1 %r676, ptr %r673
  br i1 %r676, label %sc_end_265, label %sc_rhs_264
sc_rhs_264:
  %r677 = load ptr, ptr %r17
  %r678 = call i8 @bs_str_eq(ptr %r677, ptr @.str_111)
  %r679 = icmp ne i8 %r678, 0
  store i1 %r679, ptr %r673
  br label %sc_end_265
sc_end_265:
  %r680 = load i1, ptr %r673
  store i1 %r680, ptr %r669
  br label %sc_end_263
sc_end_263:
  %r681 = load i1, ptr %r669
  store i64 0, ptr %r682
  br i1 %r681, label %if_t_266, label %if_e_267
if_t_266:
  %r683 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r684 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r684)
  %r685 = getelementptr inbounds i8, ptr %r683, i64 16
  store ptr %r684, ptr %r685
  call void @bs_inc_rc(ptr @.str_6)
  %r686 = getelementptr inbounds i8, ptr %r683, i64 24
  store ptr @.str_6, ptr %r686
  %r687 = load ptr, ptr %r5
  %r688 = icmp ne ptr %r687, %r683
  br i1 %r688, label %arc_d_269, label %arc_s_270
arc_d_269:
  call void @bs_dec_rc(ptr %r687)
  br label %arc_s_270
arc_s_270:
  ret ptr %r683
if_e_267:
  br label %if_x_268
if_x_268:
  %r689 = load i64, ptr %r682
  %r690 = inttoptr i64 %r689 to ptr
  %r692 = load ptr, ptr %r27
  %r693 = call i8 @bs_str_eq(ptr %r692, ptr @.str_109)
  %r694 = icmp ne i8 %r693, 0
  store i1 %r694, ptr %r691
  br i1 %r694, label %sc_rhs_271, label %sc_end_272
sc_rhs_271:
  %r695 = load ptr, ptr %r17
  %r696 = call i8 @bs_str_eq(ptr %r695, ptr @.str_112)
  %r697 = icmp ne i8 %r696, 0
  store i1 %r697, ptr %r691
  br label %sc_end_272
sc_end_272:
  %r698 = load i1, ptr %r691
  store i64 0, ptr %r699
  br i1 %r698, label %if_t_273, label %if_e_274
if_t_273:
  %r700 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r701 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r701)
  %r702 = getelementptr inbounds i8, ptr %r700, i64 16
  store ptr %r701, ptr %r702
  call void @bs_inc_rc(ptr @.str_22)
  %r703 = getelementptr inbounds i8, ptr %r700, i64 24
  store ptr @.str_22, ptr %r703
  %r704 = load ptr, ptr %r5
  %r705 = icmp ne ptr %r704, %r700
  br i1 %r705, label %arc_d_276, label %arc_s_277
arc_d_276:
  call void @bs_dec_rc(ptr %r704)
  br label %arc_s_277
arc_s_277:
  ret ptr %r700
if_e_274:
  br label %if_x_275
if_x_275:
  %r706 = load i64, ptr %r699
  %r707 = inttoptr i64 %r706 to ptr
  %r709 = load ptr, ptr %r27
  %r710 = call i8 @bs_str_eq(ptr %r709, ptr @.str_109)
  %r711 = icmp ne i8 %r710, 0
  store i1 %r711, ptr %r708
  br i1 %r711, label %sc_rhs_278, label %sc_end_279
sc_rhs_278:
  %r712 = load ptr, ptr %r17
  %r713 = call i8 @bs_str_eq(ptr %r712, ptr @.str_113)
  %r714 = icmp ne i8 %r713, 0
  store i1 %r714, ptr %r708
  br label %sc_end_279
sc_end_279:
  %r715 = load i1, ptr %r708
  store i64 0, ptr %r716
  br i1 %r715, label %if_t_280, label %if_e_281
if_t_280:
  %r717 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r718 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r718)
  %r719 = getelementptr inbounds i8, ptr %r717, i64 16
  store ptr %r718, ptr %r719
  call void @bs_inc_rc(ptr @.str_25)
  %r720 = getelementptr inbounds i8, ptr %r717, i64 24
  store ptr @.str_25, ptr %r720
  %r721 = load ptr, ptr %r5
  %r722 = icmp ne ptr %r721, %r717
  br i1 %r722, label %arc_d_283, label %arc_s_284
arc_d_283:
  call void @bs_dec_rc(ptr %r721)
  br label %arc_s_284
arc_s_284:
  ret ptr %r717
if_e_281:
  br label %if_x_282
if_x_282:
  %r723 = load i64, ptr %r716
  %r724 = inttoptr i64 %r723 to ptr
  %r726 = load ptr, ptr %r27
  %r727 = call i8 @bs_str_eq(ptr %r726, ptr @.str_109)
  %r728 = icmp ne i8 %r727, 0
  store i1 %r728, ptr %r725
  br i1 %r728, label %sc_rhs_285, label %sc_end_286
sc_rhs_285:
  %r729 = load ptr, ptr %r17
  %r730 = call i8 @bs_str_eq(ptr %r729, ptr @.str_114)
  %r731 = icmp ne i8 %r730, 0
  store i1 %r731, ptr %r725
  br label %sc_end_286
sc_end_286:
  %r732 = load i1, ptr %r725
  store i64 0, ptr %r733
  br i1 %r732, label %if_t_287, label %if_e_288
if_t_287:
  %r734 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r735 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r735)
  %r736 = getelementptr inbounds i8, ptr %r734, i64 16
  store ptr %r735, ptr %r736
  call void @bs_inc_rc(ptr @.str_30)
  %r737 = getelementptr inbounds i8, ptr %r734, i64 24
  store ptr @.str_30, ptr %r737
  %r738 = load ptr, ptr %r5
  %r739 = icmp ne ptr %r738, %r734
  br i1 %r739, label %arc_d_290, label %arc_s_291
arc_d_290:
  call void @bs_dec_rc(ptr %r738)
  br label %arc_s_291
arc_s_291:
  ret ptr %r734
if_e_288:
  br label %if_x_289
if_x_289:
  %r740 = load i64, ptr %r733
  %r741 = inttoptr i64 %r740 to ptr
  %r743 = load ptr, ptr %r27
  %r744 = call i8 @bs_str_eq(ptr %r743, ptr @.str_103)
  %r745 = icmp ne i8 %r744, 0
  store i1 %r745, ptr %r742
  br i1 %r745, label %sc_rhs_292, label %sc_end_293
sc_rhs_292:
  %r746 = load ptr, ptr %r17
  %r747 = call i8 @bs_str_eq(ptr %r746, ptr @.str_115)
  %r748 = icmp ne i8 %r747, 0
  store i1 %r748, ptr %r742
  br label %sc_end_293
sc_end_293:
  %r749 = load i1, ptr %r742
  store i64 0, ptr %r750
  br i1 %r749, label %if_t_294, label %if_e_295
if_t_294:
  %r751 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r752 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r752)
  %r753 = getelementptr inbounds i8, ptr %r751, i64 16
  store ptr %r752, ptr %r753
  call void @bs_inc_rc(ptr @.str_22)
  %r754 = getelementptr inbounds i8, ptr %r751, i64 24
  store ptr @.str_22, ptr %r754
  %r755 = load ptr, ptr %r5
  %r756 = icmp ne ptr %r755, %r751
  br i1 %r756, label %arc_d_297, label %arc_s_298
arc_d_297:
  call void @bs_dec_rc(ptr %r755)
  br label %arc_s_298
arc_s_298:
  ret ptr %r751
if_e_295:
  br label %if_x_296
if_x_296:
  %r757 = load i64, ptr %r750
  %r758 = inttoptr i64 %r757 to ptr
  %r760 = load ptr, ptr %r27
  %r761 = call i8 @bs_str_eq(ptr %r760, ptr @.str_88)
  %r762 = icmp ne i8 %r761, 0
  store i1 %r762, ptr %r759
  br i1 %r762, label %sc_rhs_299, label %sc_end_300
sc_rhs_299:
  %r765 = load ptr, ptr %r17
  %r766 = call i8 @bs_str_eq(ptr %r765, ptr @.str_116)
  %r767 = icmp ne i8 %r766, 0
  store i1 %r767, ptr %r764
  br i1 %r767, label %sc_end_302, label %sc_rhs_301
sc_rhs_301:
  %r768 = load ptr, ptr %r17
  %r769 = call i8 @bs_str_eq(ptr %r768, ptr @.str_117)
  %r770 = icmp ne i8 %r769, 0
  store i1 %r770, ptr %r764
  br label %sc_end_302
sc_end_302:
  %r771 = load i1, ptr %r764
  store i1 %r771, ptr %r763
  br i1 %r771, label %sc_end_304, label %sc_rhs_303
sc_rhs_303:
  %r772 = load ptr, ptr %r17
  %r773 = call i8 @bs_str_eq(ptr %r772, ptr @.str_118)
  %r774 = icmp ne i8 %r773, 0
  store i1 %r774, ptr %r763
  br label %sc_end_304
sc_end_304:
  %r775 = load i1, ptr %r763
  store i1 %r775, ptr %r759
  br label %sc_end_300
sc_end_300:
  %r776 = load i1, ptr %r759
  store i64 0, ptr %r777
  br i1 %r776, label %if_t_305, label %if_e_306
if_t_305:
  %r778 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r779 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r779)
  %r780 = getelementptr inbounds i8, ptr %r778, i64 16
  store ptr %r779, ptr %r780
  call void @bs_inc_rc(ptr @.str_22)
  %r781 = getelementptr inbounds i8, ptr %r778, i64 24
  store ptr @.str_22, ptr %r781
  %r782 = load ptr, ptr %r5
  %r783 = icmp ne ptr %r782, %r778
  br i1 %r783, label %arc_d_308, label %arc_s_309
arc_d_308:
  call void @bs_dec_rc(ptr %r782)
  br label %arc_s_309
arc_s_309:
  ret ptr %r778
if_e_306:
  br label %if_x_307
if_x_307:
  %r784 = load i64, ptr %r777
  %r785 = inttoptr i64 %r784 to ptr
  %r787 = load ptr, ptr %r27
  %r788 = call i8 @bs_str_eq(ptr %r787, ptr @.str_88)
  %r789 = icmp ne i8 %r788, 0
  store i1 %r789, ptr %r786
  br i1 %r789, label %sc_rhs_310, label %sc_end_311
sc_rhs_310:
  %r790 = load ptr, ptr %r17
  %r791 = call i8 @bs_str_eq(ptr %r790, ptr @.str_119)
  %r792 = icmp ne i8 %r791, 0
  store i1 %r792, ptr %r786
  br label %sc_end_311
sc_end_311:
  %r793 = load i1, ptr %r786
  store i64 0, ptr %r794
  br i1 %r793, label %if_t_312, label %if_e_313
if_t_312:
  %r795 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r796 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r796)
  %r797 = getelementptr inbounds i8, ptr %r795, i64 16
  store ptr %r796, ptr %r797
  call void @bs_inc_rc(ptr @.str_6)
  %r798 = getelementptr inbounds i8, ptr %r795, i64 24
  store ptr @.str_6, ptr %r798
  %r799 = load ptr, ptr %r5
  %r800 = icmp ne ptr %r799, %r795
  br i1 %r800, label %arc_d_315, label %arc_s_316
arc_d_315:
  call void @bs_dec_rc(ptr %r799)
  br label %arc_s_316
arc_s_316:
  ret ptr %r795
if_e_313:
  br label %if_x_314
if_x_314:
  %r801 = load i64, ptr %r794
  %r802 = inttoptr i64 %r801 to ptr
  %r804 = load ptr, ptr %r27
  %r805 = call i8 @bs_str_eq(ptr %r804, ptr @.str_15)
  %r806 = icmp ne i8 %r805, 0
  store i1 %r806, ptr %r803
  br i1 %r806, label %sc_rhs_317, label %sc_end_318
sc_rhs_317:
  %r807 = load ptr, ptr %r17
  %r808 = call i8 @bs_str_eq(ptr %r807, ptr @.str_120)
  %r809 = icmp ne i8 %r808, 0
  store i1 %r809, ptr %r803
  br label %sc_end_318
sc_end_318:
  %r810 = load i1, ptr %r803
  store i64 0, ptr %r811
  br i1 %r810, label %if_t_319, label %if_e_320
if_t_319:
  %r812 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r813 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r813)
  %r814 = getelementptr inbounds i8, ptr %r812, i64 16
  store ptr %r813, ptr %r814
  call void @bs_inc_rc(ptr @.str_121)
  %r815 = getelementptr inbounds i8, ptr %r812, i64 24
  store ptr @.str_121, ptr %r815
  %r816 = load ptr, ptr %r5
  %r817 = icmp ne ptr %r816, %r812
  br i1 %r817, label %arc_d_322, label %arc_s_323
arc_d_322:
  call void @bs_dec_rc(ptr %r816)
  br label %arc_s_323
arc_s_323:
  ret ptr %r812
if_e_320:
  br label %if_x_321
if_x_321:
  %r818 = load i64, ptr %r811
  %r819 = inttoptr i64 %r818 to ptr
  %r820 = load ptr, ptr %r27
  %r821 = call i8 @bs_str_eq(ptr %r820, ptr @.str_27)
  %r822 = icmp ne i8 %r821, 0
  store i64 0, ptr %r823
  br i1 %r822, label %if_t_324, label %if_e_325
if_t_324:
  %r824 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r825 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r825)
  %r826 = getelementptr inbounds i8, ptr %r824, i64 16
  store ptr %r825, ptr %r826
  call void @bs_inc_rc(ptr @.str_23)
  %r827 = getelementptr inbounds i8, ptr %r824, i64 24
  store ptr @.str_23, ptr %r827
  %r828 = load ptr, ptr %r5
  %r829 = icmp ne ptr %r828, %r824
  br i1 %r829, label %arc_d_327, label %arc_s_328
arc_d_327:
  call void @bs_dec_rc(ptr %r828)
  br label %arc_s_328
arc_s_328:
  ret ptr %r824
if_e_325:
  br label %if_x_326
if_x_326:
  %r830 = load i64, ptr %r823
  %r831 = inttoptr i64 %r830 to ptr
  %r832 = load ptr, ptr %r27
  %r833 = call ptr @bs_str_concat(ptr %r832, ptr @.str_42)
  %r834 = load ptr, ptr %r17
  %r835 = call ptr @bs_str_concat(ptr %r833, ptr %r834)
  store ptr %r835, ptr %r836
  %r837 = load ptr, ptr %r5
  %r838 = getelementptr inbounds i8, ptr %r837, i64 96
  %r839 = load ptr, ptr %r838
  %r840 = load ptr, ptr %r836
  %r841 = call i8 @bs_map_has(ptr %r839, ptr %r840)
  %r842 = icmp ne i8 %r841, 0
  store i64 0, ptr %r843
  br i1 %r842, label %if_t_329, label %if_e_330
if_t_329:
  %r844 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r845 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r845)
  %r846 = getelementptr inbounds i8, ptr %r844, i64 16
  store ptr %r845, ptr %r846
  %r847 = load ptr, ptr %r5
  %r848 = getelementptr inbounds i8, ptr %r847, i64 96
  %r849 = load ptr, ptr %r848
  %r850 = load ptr, ptr %r836
  %r851 = call ptr @bs_map_get(ptr %r849, ptr %r850)
  %r852 = getelementptr inbounds i8, ptr %r851, i64 16
  %r853 = load i64, ptr %r852
  %r854 = icmp eq i64 %r853, 0
  br i1 %r854, label %coal_fb_332, label %coal_ok_333
coal_fb_332:
  %r856 = load ptr, ptr %r27
  store ptr %r856, ptr %r855
  br label %coal_end_334
coal_ok_333:
  %r857 = getelementptr inbounds i8, ptr %r851, i64 24
  %r858 = load i64, ptr %r857
  %r859 = inttoptr i64 %r858 to ptr
  store ptr %r859, ptr %r855
  br label %coal_end_334
coal_end_334:
  %r860 = load ptr, ptr %r855
  call void @bs_inc_rc(ptr %r860)
  %r861 = getelementptr inbounds i8, ptr %r844, i64 24
  store ptr %r860, ptr %r861
  %r862 = load ptr, ptr %r5
  %r863 = icmp ne ptr %r862, %r844
  br i1 %r863, label %arc_d_335, label %arc_s_336
arc_d_335:
  call void @bs_dec_rc(ptr %r862)
  br label %arc_s_336
arc_s_336:
  ret ptr %r844
if_e_330:
  br label %if_x_331
if_x_331:
  %r864 = load i64, ptr %r843
  %r865 = inttoptr i64 %r864 to ptr
  call void @bs_inc_rc(ptr %r865)
  %r866 = ptrtoint ptr %r865 to i64
  store i64 %r866, ptr %r29
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r867 = load i64, ptr %r29
  %r868 = inttoptr i64 %r867 to ptr
  %r869 = ptrtoint ptr %r868 to i64
  store i64 %r869, ptr %r21
  br label %m_end_7
m_next_9:
  store i64 0, ptr %r870
  br i1 true, label %if_t_337, label %if_e_338
if_t_337:
  store i64 0, ptr %r870
  br label %if_x_339
if_e_338:
  br label %if_x_339
if_x_339:
  %r871 = load i64, ptr %r870
  store i64 %r871, ptr %r21
  br label %m_end_7
m_end_7:
  %r872 = load i64, ptr %r21
  %r873 = inttoptr i64 %r872 to ptr
  %r874 = load ptr, ptr %r5
  %r875 = load ptr, ptr %r13
  %r876 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r874, ptr %r875)
  store ptr %r876, ptr %r877
  %r878 = load ptr, ptr %r877
  %r879 = getelementptr inbounds i8, ptr %r878, i64 16
  %r880 = load ptr, ptr %r879
  call void @bs_inc_rc(ptr %r880)
  store ptr %r880, ptr %r5
  %r881 = load ptr, ptr %r3
  %r882 = getelementptr inbounds i8, ptr %r881, i64 12
  %r883 = load i32, ptr %r882
  %r884 = zext i32 %r883 to i64
  %r885 = getelementptr inbounds i8, ptr %r881, i64 24
  %r886 = load ptr, ptr %r885
  store i64 0, ptr %r887
  br label %f_c_340
f_c_340:
  %r889 = load i64, ptr %r887
  %r890 = icmp slt i64 %r889, %r884
  br i1 %r890, label %f_b_341, label %f_e_343
f_b_341:
  %r891 = getelementptr inbounds i64, ptr %r886, i64 %r889
  %r892 = load i64, ptr %r891
  %r893 = inttoptr i64 %r892 to ptr
  store ptr %r893, ptr %r888
  %r894 = load ptr, ptr %r5
  %r895 = load ptr, ptr %r888
  %r896 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r894, ptr %r895)
  store ptr %r896, ptr %r897
  %r898 = load ptr, ptr %r897
  %r899 = getelementptr inbounds i8, ptr %r898, i64 16
  %r900 = load ptr, ptr %r899
  call void @bs_inc_rc(ptr %r900)
  store ptr %r900, ptr %r5
  %r901 = load ptr, ptr %r897
  call void @bs_dec_rc(ptr %r901)
  br label %f_s_342
f_s_342:
  %r902 = add i64 %r889, 1
  store i64 %r902, ptr %r887
  br label %f_c_340
f_e_343:
  %r907 = load ptr, ptr %r17
  %r908 = call i8 @bs_str_eq(ptr %r907, ptr @.str_122)
  %r909 = icmp ne i8 %r908, 0
  store i1 %r909, ptr %r906
  br i1 %r909, label %sc_end_345, label %sc_rhs_344
sc_rhs_344:
  %r910 = load ptr, ptr %r17
  %r911 = call i8 @bs_str_eq(ptr %r910, ptr @.str_123)
  %r912 = icmp ne i8 %r911, 0
  store i1 %r912, ptr %r906
  br label %sc_end_345
sc_end_345:
  %r913 = load i1, ptr %r906
  store i1 %r913, ptr %r905
  br i1 %r913, label %sc_end_347, label %sc_rhs_346
sc_rhs_346:
  %r914 = load ptr, ptr %r17
  %r915 = call i8 @bs_str_eq(ptr %r914, ptr @.str_124)
  %r916 = icmp ne i8 %r915, 0
  store i1 %r916, ptr %r905
  br label %sc_end_347
sc_end_347:
  %r917 = load i1, ptr %r905
  store i1 %r917, ptr %r904
  br i1 %r917, label %sc_end_349, label %sc_rhs_348
sc_rhs_348:
  %r918 = load ptr, ptr %r17
  %r919 = call i8 @bs_str_eq(ptr %r918, ptr @.str_125)
  %r920 = icmp ne i8 %r919, 0
  store i1 %r920, ptr %r904
  br label %sc_end_349
sc_end_349:
  %r921 = load i1, ptr %r904
  store i1 %r921, ptr %r903
  br i1 %r921, label %sc_end_351, label %sc_rhs_350
sc_rhs_350:
  %r922 = load ptr, ptr %r17
  %r923 = call i8 @bs_str_eq(ptr %r922, ptr @.str_126)
  %r924 = icmp ne i8 %r923, 0
  store i1 %r924, ptr %r903
  br label %sc_end_351
sc_end_351:
  %r925 = load i1, ptr %r903
  store i64 0, ptr %r926
  br i1 %r925, label %if_t_352, label %if_e_353
if_t_352:
  %r927 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r928 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r928)
  %r929 = getelementptr inbounds i8, ptr %r927, i64 16
  store ptr %r928, ptr %r929
  call void @bs_inc_rc(ptr @.str_22)
  %r930 = getelementptr inbounds i8, ptr %r927, i64 24
  store ptr @.str_22, ptr %r930
  %r931 = load ptr, ptr %r877
  %r932 = icmp ne ptr %r931, %r927
  br i1 %r932, label %arc_d_355, label %arc_s_356
arc_d_355:
  call void @bs_dec_rc(ptr %r931)
  br label %arc_s_356
arc_s_356:
  %r933 = load ptr, ptr %r5
  %r934 = icmp ne ptr %r933, %r927
  br i1 %r934, label %arc_d_357, label %arc_s_358
arc_d_357:
  call void @bs_dec_rc(ptr %r933)
  br label %arc_s_358
arc_s_358:
  ret ptr %r927
if_e_353:
  br label %if_x_354
if_x_354:
  %r935 = load i64, ptr %r926
  %r936 = inttoptr i64 %r935 to ptr
  %r938 = load ptr, ptr %r17
  %r939 = call i8 @bs_str_eq(ptr %r938, ptr @.str_70)
  %r940 = icmp ne i8 %r939, 0
  store i1 %r940, ptr %r937
  br i1 %r940, label %sc_rhs_359, label %sc_end_360
sc_rhs_359:
  %r941 = load ptr, ptr %r877
  %r942 = getelementptr inbounds i8, ptr %r941, i64 24
  %r943 = load ptr, ptr %r942
  %r944 = call i8 @bs_str_eq(ptr %r943, ptr @.str_102)
  %r945 = icmp ne i8 %r944, 0
  store i1 %r945, ptr %r937
  br label %sc_end_360
sc_end_360:
  %r946 = load i1, ptr %r937
  store i64 0, ptr %r947
  br i1 %r946, label %if_t_361, label %if_e_362
if_t_361:
  %r948 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r949 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r949)
  %r950 = getelementptr inbounds i8, ptr %r948, i64 16
  store ptr %r949, ptr %r950
  call void @bs_inc_rc(ptr @.str_95)
  %r951 = getelementptr inbounds i8, ptr %r948, i64 24
  store ptr @.str_95, ptr %r951
  %r952 = load ptr, ptr %r877
  %r953 = icmp ne ptr %r952, %r948
  br i1 %r953, label %arc_d_364, label %arc_s_365
arc_d_364:
  call void @bs_dec_rc(ptr %r952)
  br label %arc_s_365
arc_s_365:
  %r954 = load ptr, ptr %r5
  %r955 = icmp ne ptr %r954, %r948
  br i1 %r955, label %arc_d_366, label %arc_s_367
arc_d_366:
  call void @bs_dec_rc(ptr %r954)
  br label %arc_s_367
arc_s_367:
  ret ptr %r948
if_e_362:
  br label %if_x_363
if_x_363:
  %r956 = load i64, ptr %r947
  %r957 = inttoptr i64 %r956 to ptr
  %r959 = load ptr, ptr %r17
  %r960 = call i8 @bs_str_eq(ptr %r959, ptr @.str_127)
  %r961 = icmp ne i8 %r960, 0
  store i1 %r961, ptr %r958
  br i1 %r961, label %sc_rhs_368, label %sc_end_369
sc_rhs_368:
  %r962 = load ptr, ptr %r877
  %r963 = getelementptr inbounds i8, ptr %r962, i64 24
  %r964 = load ptr, ptr %r963
  %r965 = call i8 @bs_str_eq(ptr %r964, ptr @.str_102)
  %r966 = icmp ne i8 %r965, 0
  store i1 %r966, ptr %r958
  br label %sc_end_369
sc_end_369:
  %r967 = load i1, ptr %r958
  store i64 0, ptr %r968
  br i1 %r967, label %if_t_370, label %if_e_371
if_t_370:
  %r969 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r970 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r970)
  %r971 = getelementptr inbounds i8, ptr %r969, i64 16
  store ptr %r970, ptr %r971
  call void @bs_inc_rc(ptr @.str_105)
  %r972 = getelementptr inbounds i8, ptr %r969, i64 24
  store ptr @.str_105, ptr %r972
  %r973 = load ptr, ptr %r877
  %r974 = icmp ne ptr %r973, %r969
  br i1 %r974, label %arc_d_373, label %arc_s_374
arc_d_373:
  call void @bs_dec_rc(ptr %r973)
  br label %arc_s_374
arc_s_374:
  %r975 = load ptr, ptr %r5
  %r976 = icmp ne ptr %r975, %r969
  br i1 %r976, label %arc_d_375, label %arc_s_376
arc_d_375:
  call void @bs_dec_rc(ptr %r975)
  br label %arc_s_376
arc_s_376:
  ret ptr %r969
if_e_371:
  br label %if_x_372
if_x_372:
  %r977 = load i64, ptr %r968
  %r978 = inttoptr i64 %r977 to ptr
  %r980 = load ptr, ptr %r17
  %r981 = call i8 @bs_str_eq(ptr %r980, ptr @.str_70)
  %r982 = icmp ne i8 %r981, 0
  store i1 %r982, ptr %r979
  br i1 %r982, label %sc_rhs_377, label %sc_end_378
sc_rhs_377:
  %r984 = load ptr, ptr %r877
  %r985 = getelementptr inbounds i8, ptr %r984, i64 24
  %r986 = load ptr, ptr %r985
  %r987 = call i8 @bs_str_eq(ptr %r986, ptr @.str_30)
  %r988 = icmp ne i8 %r987, 0
  store i1 %r988, ptr %r983
  br i1 %r988, label %sc_end_380, label %sc_rhs_379
sc_rhs_379:
  %r989 = load ptr, ptr %r877
  %r990 = getelementptr inbounds i8, ptr %r989, i64 24
  %r991 = load ptr, ptr %r990
  %r992 = call i8 @bs_str_eq(ptr %r991, ptr @.str_31)
  %r993 = icmp ne i8 %r992, 0
  store i1 %r993, ptr %r983
  br label %sc_end_380
sc_end_380:
  %r994 = load i1, ptr %r983
  store i1 %r994, ptr %r979
  br label %sc_end_378
sc_end_378:
  %r995 = load i1, ptr %r979
  store i64 0, ptr %r996
  br i1 %r995, label %if_t_381, label %if_e_382
if_t_381:
  %r997 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r998 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r998)
  %r999 = getelementptr inbounds i8, ptr %r997, i64 16
  store ptr %r998, ptr %r999
  call void @bs_inc_rc(ptr @.str_22)
  %r1000 = getelementptr inbounds i8, ptr %r997, i64 24
  store ptr @.str_22, ptr %r1000
  %r1001 = load ptr, ptr %r877
  %r1002 = icmp ne ptr %r1001, %r997
  br i1 %r1002, label %arc_d_384, label %arc_s_385
arc_d_384:
  call void @bs_dec_rc(ptr %r1001)
  br label %arc_s_385
arc_s_385:
  %r1003 = load ptr, ptr %r5
  %r1004 = icmp ne ptr %r1003, %r997
  br i1 %r1004, label %arc_d_386, label %arc_s_387
arc_d_386:
  call void @bs_dec_rc(ptr %r1003)
  br label %arc_s_387
arc_s_387:
  ret ptr %r997
if_e_382:
  br label %if_x_383
if_x_383:
  %r1005 = load i64, ptr %r996
  %r1006 = inttoptr i64 %r1005 to ptr
  %r1008 = load ptr, ptr %r17
  %r1009 = call i8 @bs_str_eq(ptr %r1008, ptr @.str_70)
  %r1010 = icmp ne i8 %r1009, 0
  store i1 %r1010, ptr %r1007
  br i1 %r1010, label %sc_rhs_388, label %sc_end_389
sc_rhs_388:
  %r1011 = load ptr, ptr %r877
  %r1012 = getelementptr inbounds i8, ptr %r1011, i64 24
  %r1013 = load ptr, ptr %r1012
  %r1014 = call i8 @bs_str_eq(ptr %r1013, ptr @.str_32)
  %r1015 = icmp ne i8 %r1014, 0
  store i1 %r1015, ptr %r1007
  br label %sc_end_389
sc_end_389:
  %r1016 = load i1, ptr %r1007
  store i64 0, ptr %r1017
  br i1 %r1016, label %if_t_390, label %if_e_391
if_t_390:
  %r1018 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1019 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1019)
  %r1020 = getelementptr inbounds i8, ptr %r1018, i64 16
  store ptr %r1019, ptr %r1020
  call void @bs_inc_rc(ptr @.str_23)
  %r1021 = getelementptr inbounds i8, ptr %r1018, i64 24
  store ptr @.str_23, ptr %r1021
  %r1022 = load ptr, ptr %r877
  %r1023 = icmp ne ptr %r1022, %r1018
  br i1 %r1023, label %arc_d_393, label %arc_s_394
arc_d_393:
  call void @bs_dec_rc(ptr %r1022)
  br label %arc_s_394
arc_s_394:
  %r1024 = load ptr, ptr %r5
  %r1025 = icmp ne ptr %r1024, %r1018
  br i1 %r1025, label %arc_d_395, label %arc_s_396
arc_d_395:
  call void @bs_dec_rc(ptr %r1024)
  br label %arc_s_396
arc_s_396:
  ret ptr %r1018
if_e_391:
  br label %if_x_392
if_x_392:
  %r1026 = load i64, ptr %r1017
  %r1027 = inttoptr i64 %r1026 to ptr
  %r1029 = load ptr, ptr %r17
  %r1030 = call i8 @bs_str_eq(ptr %r1029, ptr @.str_128)
  %r1031 = icmp ne i8 %r1030, 0
  store i1 %r1031, ptr %r1028
  br i1 %r1031, label %sc_rhs_397, label %sc_end_398
sc_rhs_397:
  %r1034 = load ptr, ptr %r877
  %r1035 = getelementptr inbounds i8, ptr %r1034, i64 24
  %r1036 = load ptr, ptr %r1035
  %r1037 = call i8 @bs_str_eq(ptr %r1036, ptr @.str_30)
  %r1038 = icmp ne i8 %r1037, 0
  store i1 %r1038, ptr %r1033
  br i1 %r1038, label %sc_end_400, label %sc_rhs_399
sc_rhs_399:
  %r1039 = load ptr, ptr %r877
  %r1040 = getelementptr inbounds i8, ptr %r1039, i64 24
  %r1041 = load ptr, ptr %r1040
  %r1042 = call i8 @bs_str_eq(ptr %r1041, ptr @.str_31)
  %r1043 = icmp ne i8 %r1042, 0
  store i1 %r1043, ptr %r1033
  br label %sc_end_400
sc_end_400:
  %r1044 = load i1, ptr %r1033
  store i1 %r1044, ptr %r1032
  br i1 %r1044, label %sc_end_402, label %sc_rhs_401
sc_rhs_401:
  %r1045 = load ptr, ptr %r877
  %r1046 = getelementptr inbounds i8, ptr %r1045, i64 24
  %r1047 = load ptr, ptr %r1046
  %r1048 = call i8 @bs_str_eq(ptr %r1047, ptr @.str_32)
  %r1049 = icmp ne i8 %r1048, 0
  store i1 %r1049, ptr %r1032
  br label %sc_end_402
sc_end_402:
  %r1050 = load i1, ptr %r1032
  store i1 %r1050, ptr %r1028
  br label %sc_end_398
sc_end_398:
  %r1051 = load i1, ptr %r1028
  store i64 0, ptr %r1052
  br i1 %r1051, label %if_t_403, label %if_e_404
if_t_403:
  %r1053 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1054 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1054)
  %r1055 = getelementptr inbounds i8, ptr %r1053, i64 16
  store ptr %r1054, ptr %r1055
  call void @bs_inc_rc(ptr @.str_6)
  %r1056 = getelementptr inbounds i8, ptr %r1053, i64 24
  store ptr @.str_6, ptr %r1056
  %r1057 = load ptr, ptr %r877
  %r1058 = icmp ne ptr %r1057, %r1053
  br i1 %r1058, label %arc_d_406, label %arc_s_407
arc_d_406:
  call void @bs_dec_rc(ptr %r1057)
  br label %arc_s_407
arc_s_407:
  %r1059 = load ptr, ptr %r5
  %r1060 = icmp ne ptr %r1059, %r1053
  br i1 %r1060, label %arc_d_408, label %arc_s_409
arc_d_408:
  call void @bs_dec_rc(ptr %r1059)
  br label %arc_s_409
arc_s_409:
  ret ptr %r1053
if_e_404:
  br label %if_x_405
if_x_405:
  %r1061 = load i64, ptr %r1052
  %r1062 = inttoptr i64 %r1061 to ptr
  %r1064 = load ptr, ptr %r17
  %r1065 = call i8 @bs_str_eq(ptr %r1064, ptr @.str_129)
  %r1066 = icmp ne i8 %r1065, 0
  store i1 %r1066, ptr %r1063
  br i1 %r1066, label %sc_end_411, label %sc_rhs_410
sc_rhs_410:
  %r1067 = load ptr, ptr %r17
  %r1068 = call i8 @bs_str_eq(ptr %r1067, ptr @.str_130)
  %r1069 = icmp ne i8 %r1068, 0
  store i1 %r1069, ptr %r1063
  br label %sc_end_411
sc_end_411:
  %r1070 = load i1, ptr %r1063
  store i64 0, ptr %r1071
  br i1 %r1070, label %if_t_412, label %if_e_413
if_t_412:
  %r1072 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1073 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1073)
  %r1074 = getelementptr inbounds i8, ptr %r1072, i64 16
  store ptr %r1073, ptr %r1074
  call void @bs_inc_rc(ptr @.str_6)
  %r1075 = getelementptr inbounds i8, ptr %r1072, i64 24
  store ptr @.str_6, ptr %r1075
  %r1076 = load ptr, ptr %r877
  %r1077 = icmp ne ptr %r1076, %r1072
  br i1 %r1077, label %arc_d_415, label %arc_s_416
arc_d_415:
  call void @bs_dec_rc(ptr %r1076)
  br label %arc_s_416
arc_s_416:
  %r1078 = load ptr, ptr %r5
  %r1079 = icmp ne ptr %r1078, %r1072
  br i1 %r1079, label %arc_d_417, label %arc_s_418
arc_d_417:
  call void @bs_dec_rc(ptr %r1078)
  br label %arc_s_418
arc_s_418:
  ret ptr %r1072
if_e_413:
  br label %if_x_414
if_x_414:
  %r1080 = load i64, ptr %r1071
  %r1081 = inttoptr i64 %r1080 to ptr
  %r1084 = load ptr, ptr %r17
  %r1085 = call i8 @bs_str_eq(ptr %r1084, ptr @.str_131)
  %r1086 = icmp ne i8 %r1085, 0
  store i1 %r1086, ptr %r1083
  br i1 %r1086, label %sc_end_420, label %sc_rhs_419
sc_rhs_419:
  %r1088 = load ptr, ptr %r17
  %r1089 = call i8 @bs_str_eq(ptr %r1088, ptr @.str_132)
  %r1090 = icmp ne i8 %r1089, 0
  store i1 %r1090, ptr %r1087
  br i1 %r1090, label %sc_rhs_421, label %sc_end_422
sc_rhs_421:
  %r1091 = load ptr, ptr %r877
  %r1092 = getelementptr inbounds i8, ptr %r1091, i64 24
  %r1093 = load ptr, ptr %r1092
  %r1094 = call i8 @bs_str_eq(ptr %r1093, ptr @.str_30)
  %r1095 = icmp ne i8 %r1094, 0
  store i1 %r1095, ptr %r1087
  br label %sc_end_422
sc_end_422:
  %r1096 = load i1, ptr %r1087
  store i1 %r1096, ptr %r1083
  br label %sc_end_420
sc_end_420:
  %r1097 = load i1, ptr %r1083
  store i1 %r1097, ptr %r1082
  br i1 %r1097, label %sc_end_424, label %sc_rhs_423
sc_rhs_423:
  %r1099 = load ptr, ptr %r17
  %r1100 = call i8 @bs_str_eq(ptr %r1099, ptr @.str_133)
  %r1101 = icmp ne i8 %r1100, 0
  store i1 %r1101, ptr %r1098
  br i1 %r1101, label %sc_rhs_425, label %sc_end_426
sc_rhs_425:
  %r1102 = load ptr, ptr %r877
  %r1103 = getelementptr inbounds i8, ptr %r1102, i64 24
  %r1104 = load ptr, ptr %r1103
  %r1105 = call i8 @bs_str_eq(ptr %r1104, ptr @.str_30)
  %r1106 = icmp ne i8 %r1105, 0
  store i1 %r1106, ptr %r1098
  br label %sc_end_426
sc_end_426:
  %r1107 = load i1, ptr %r1098
  store i1 %r1107, ptr %r1082
  br label %sc_end_424
sc_end_424:
  %r1108 = load i1, ptr %r1082
  store i64 0, ptr %r1109
  br i1 %r1108, label %if_t_427, label %if_e_428
if_t_427:
  %r1110 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1111 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1111)
  %r1112 = getelementptr inbounds i8, ptr %r1110, i64 16
  store ptr %r1111, ptr %r1112
  call void @bs_inc_rc(ptr @.str_30)
  %r1113 = getelementptr inbounds i8, ptr %r1110, i64 24
  store ptr @.str_30, ptr %r1113
  %r1114 = load ptr, ptr %r877
  %r1115 = icmp ne ptr %r1114, %r1110
  br i1 %r1115, label %arc_d_430, label %arc_s_431
arc_d_430:
  call void @bs_dec_rc(ptr %r1114)
  br label %arc_s_431
arc_s_431:
  %r1116 = load ptr, ptr %r5
  %r1117 = icmp ne ptr %r1116, %r1110
  br i1 %r1117, label %arc_d_432, label %arc_s_433
arc_d_432:
  call void @bs_dec_rc(ptr %r1116)
  br label %arc_s_433
arc_s_433:
  ret ptr %r1110
if_e_428:
  br label %if_x_429
if_x_429:
  %r1118 = load i64, ptr %r1109
  %r1119 = inttoptr i64 %r1118 to ptr
  %r1121 = load ptr, ptr %r17
  %r1122 = call i8 @bs_str_eq(ptr %r1121, ptr @.str_134)
  %r1123 = icmp ne i8 %r1122, 0
  store i1 %r1123, ptr %r1120
  br i1 %r1123, label %sc_rhs_434, label %sc_end_435
sc_rhs_434:
  %r1124 = load ptr, ptr %r877
  %r1125 = getelementptr inbounds i8, ptr %r1124, i64 24
  %r1126 = load ptr, ptr %r1125
  %r1127 = call i8 @bs_str_eq(ptr %r1126, ptr @.str_106)
  %r1128 = icmp ne i8 %r1127, 0
  store i1 %r1128, ptr %r1120
  br label %sc_end_435
sc_end_435:
  %r1129 = load i1, ptr %r1120
  store i64 0, ptr %r1130
  br i1 %r1129, label %if_t_436, label %if_e_437
if_t_436:
  %r1131 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1132 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1132)
  %r1133 = getelementptr inbounds i8, ptr %r1131, i64 16
  store ptr %r1132, ptr %r1133
  call void @bs_inc_rc(ptr @.str_105)
  %r1134 = getelementptr inbounds i8, ptr %r1131, i64 24
  store ptr @.str_105, ptr %r1134
  %r1135 = load ptr, ptr %r877
  %r1136 = icmp ne ptr %r1135, %r1131
  br i1 %r1136, label %arc_d_439, label %arc_s_440
arc_d_439:
  call void @bs_dec_rc(ptr %r1135)
  br label %arc_s_440
arc_s_440:
  %r1137 = load ptr, ptr %r5
  %r1138 = icmp ne ptr %r1137, %r1131
  br i1 %r1138, label %arc_d_441, label %arc_s_442
arc_d_441:
  call void @bs_dec_rc(ptr %r1137)
  br label %arc_s_442
arc_s_442:
  ret ptr %r1131
if_e_437:
  br label %if_x_438
if_x_438:
  %r1139 = load i64, ptr %r1130
  %r1140 = inttoptr i64 %r1139 to ptr
  %r1142 = load ptr, ptr %r17
  %r1143 = call i8 @bs_str_eq(ptr %r1142, ptr @.str_135)
  %r1144 = icmp ne i8 %r1143, 0
  store i1 %r1144, ptr %r1141
  br i1 %r1144, label %sc_rhs_443, label %sc_end_444
sc_rhs_443:
  %r1145 = load ptr, ptr %r877
  %r1146 = getelementptr inbounds i8, ptr %r1145, i64 24
  %r1147 = load ptr, ptr %r1146
  %r1148 = call i8 @bs_str_eq(ptr %r1147, ptr @.str_106)
  %r1149 = icmp ne i8 %r1148, 0
  store i1 %r1149, ptr %r1141
  br label %sc_end_444
sc_end_444:
  %r1150 = load i1, ptr %r1141
  store i64 0, ptr %r1151
  br i1 %r1150, label %if_t_445, label %if_e_446
if_t_445:
  %r1152 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1153 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1153)
  %r1154 = getelementptr inbounds i8, ptr %r1152, i64 16
  store ptr %r1153, ptr %r1154
  call void @bs_inc_rc(ptr @.str_6)
  %r1155 = getelementptr inbounds i8, ptr %r1152, i64 24
  store ptr @.str_6, ptr %r1155
  %r1156 = load ptr, ptr %r877
  %r1157 = icmp ne ptr %r1156, %r1152
  br i1 %r1157, label %arc_d_448, label %arc_s_449
arc_d_448:
  call void @bs_dec_rc(ptr %r1156)
  br label %arc_s_449
arc_s_449:
  %r1158 = load ptr, ptr %r5
  %r1159 = icmp ne ptr %r1158, %r1152
  br i1 %r1159, label %arc_d_450, label %arc_s_451
arc_d_450:
  call void @bs_dec_rc(ptr %r1158)
  br label %arc_s_451
arc_s_451:
  ret ptr %r1152
if_e_446:
  br label %if_x_447
if_x_447:
  %r1160 = load i64, ptr %r1151
  %r1161 = inttoptr i64 %r1160 to ptr
  %r1168 = load ptr, ptr %r17
  %r1169 = call i8 @bs_str_eq(ptr %r1168, ptr @.str_136)
  %r1170 = icmp ne i8 %r1169, 0
  store i1 %r1170, ptr %r1167
  br i1 %r1170, label %sc_end_453, label %sc_rhs_452
sc_rhs_452:
  %r1171 = load ptr, ptr %r17
  %r1172 = call i8 @bs_str_eq(ptr %r1171, ptr @.str_137)
  %r1173 = icmp ne i8 %r1172, 0
  store i1 %r1173, ptr %r1167
  br label %sc_end_453
sc_end_453:
  %r1174 = load i1, ptr %r1167
  store i1 %r1174, ptr %r1166
  br i1 %r1174, label %sc_end_455, label %sc_rhs_454
sc_rhs_454:
  %r1175 = load ptr, ptr %r17
  %r1176 = call i8 @bs_str_eq(ptr %r1175, ptr @.str_138)
  %r1177 = icmp ne i8 %r1176, 0
  store i1 %r1177, ptr %r1166
  br label %sc_end_455
sc_end_455:
  %r1178 = load i1, ptr %r1166
  store i1 %r1178, ptr %r1165
  br i1 %r1178, label %sc_end_457, label %sc_rhs_456
sc_rhs_456:
  %r1179 = load ptr, ptr %r17
  %r1180 = call i8 @bs_str_eq(ptr %r1179, ptr @.str_139)
  %r1181 = icmp ne i8 %r1180, 0
  store i1 %r1181, ptr %r1165
  br label %sc_end_457
sc_end_457:
  %r1182 = load i1, ptr %r1165
  store i1 %r1182, ptr %r1164
  br i1 %r1182, label %sc_end_459, label %sc_rhs_458
sc_rhs_458:
  %r1183 = load ptr, ptr %r17
  %r1184 = call i8 @bs_str_eq(ptr %r1183, ptr @.str_132)
  %r1185 = icmp ne i8 %r1184, 0
  store i1 %r1185, ptr %r1164
  br label %sc_end_459
sc_end_459:
  %r1186 = load i1, ptr %r1164
  store i1 %r1186, ptr %r1163
  br i1 %r1186, label %sc_end_461, label %sc_rhs_460
sc_rhs_460:
  %r1187 = load ptr, ptr %r17
  %r1188 = call i8 @bs_str_eq(ptr %r1187, ptr @.str_140)
  %r1189 = icmp ne i8 %r1188, 0
  store i1 %r1189, ptr %r1163
  br label %sc_end_461
sc_end_461:
  %r1190 = load i1, ptr %r1163
  store i1 %r1190, ptr %r1162
  br i1 %r1190, label %sc_end_463, label %sc_rhs_462
sc_rhs_462:
  %r1191 = load ptr, ptr %r17
  %r1192 = call i8 @bs_str_eq(ptr %r1191, ptr @.str_141)
  %r1193 = icmp ne i8 %r1192, 0
  store i1 %r1193, ptr %r1162
  br label %sc_end_463
sc_end_463:
  %r1194 = load i1, ptr %r1162
  store i64 0, ptr %r1195
  br i1 %r1194, label %if_t_464, label %if_e_465
if_t_464:
  %r1196 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1197 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1197)
  %r1198 = getelementptr inbounds i8, ptr %r1196, i64 16
  store ptr %r1197, ptr %r1198
  call void @bs_inc_rc(ptr @.str_25)
  %r1199 = getelementptr inbounds i8, ptr %r1196, i64 24
  store ptr @.str_25, ptr %r1199
  %r1200 = load ptr, ptr %r877
  %r1201 = icmp ne ptr %r1200, %r1196
  br i1 %r1201, label %arc_d_467, label %arc_s_468
arc_d_467:
  call void @bs_dec_rc(ptr %r1200)
  br label %arc_s_468
arc_s_468:
  %r1202 = load ptr, ptr %r5
  %r1203 = icmp ne ptr %r1202, %r1196
  br i1 %r1203, label %arc_d_469, label %arc_s_470
arc_d_469:
  call void @bs_dec_rc(ptr %r1202)
  br label %arc_s_470
arc_s_470:
  ret ptr %r1196
if_e_465:
  br label %if_x_466
if_x_466:
  %r1204 = load i64, ptr %r1195
  %r1205 = inttoptr i64 %r1204 to ptr
  %r1209 = load ptr, ptr %r17
  %r1210 = call i8 @bs_str_eq(ptr %r1209, ptr @.str_142)
  %r1211 = icmp ne i8 %r1210, 0
  store i1 %r1211, ptr %r1208
  br i1 %r1211, label %sc_end_472, label %sc_rhs_471
sc_rhs_471:
  %r1212 = load ptr, ptr %r17
  %r1213 = call i8 @bs_str_eq(ptr %r1212, ptr @.str_143)
  %r1214 = icmp ne i8 %r1213, 0
  store i1 %r1214, ptr %r1208
  br label %sc_end_472
sc_end_472:
  %r1215 = load i1, ptr %r1208
  store i1 %r1215, ptr %r1207
  br i1 %r1215, label %sc_end_474, label %sc_rhs_473
sc_rhs_473:
  %r1216 = load ptr, ptr %r17
  %r1217 = call i8 @bs_str_eq(ptr %r1216, ptr @.str_144)
  %r1218 = icmp ne i8 %r1217, 0
  store i1 %r1218, ptr %r1207
  br label %sc_end_474
sc_end_474:
  %r1219 = load i1, ptr %r1207
  store i1 %r1219, ptr %r1206
  br i1 %r1219, label %sc_end_476, label %sc_rhs_475
sc_rhs_475:
  %r1220 = load ptr, ptr %r17
  %r1221 = call i8 @bs_str_eq(ptr %r1220, ptr @.str_145)
  %r1222 = icmp ne i8 %r1221, 0
  store i1 %r1222, ptr %r1206
  br label %sc_end_476
sc_end_476:
  %r1223 = load i1, ptr %r1206
  store i64 0, ptr %r1224
  br i1 %r1223, label %if_t_477, label %if_e_478
if_t_477:
  %r1225 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1226 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1226)
  %r1227 = getelementptr inbounds i8, ptr %r1225, i64 16
  store ptr %r1226, ptr %r1227
  call void @bs_inc_rc(ptr @.str_24)
  %r1228 = getelementptr inbounds i8, ptr %r1225, i64 24
  store ptr @.str_24, ptr %r1228
  %r1229 = load ptr, ptr %r877
  %r1230 = icmp ne ptr %r1229, %r1225
  br i1 %r1230, label %arc_d_480, label %arc_s_481
arc_d_480:
  call void @bs_dec_rc(ptr %r1229)
  br label %arc_s_481
arc_s_481:
  %r1231 = load ptr, ptr %r5
  %r1232 = icmp ne ptr %r1231, %r1225
  br i1 %r1232, label %arc_d_482, label %arc_s_483
arc_d_482:
  call void @bs_dec_rc(ptr %r1231)
  br label %arc_s_483
arc_s_483:
  ret ptr %r1225
if_e_478:
  br label %if_x_479
if_x_479:
  %r1233 = load i64, ptr %r1224
  %r1234 = inttoptr i64 %r1233 to ptr
  %r1237 = load ptr, ptr %r17
  %r1238 = call i8 @bs_str_eq(ptr %r1237, ptr @.str_146)
  %r1239 = icmp ne i8 %r1238, 0
  store i1 %r1239, ptr %r1236
  br i1 %r1239, label %sc_end_485, label %sc_rhs_484
sc_rhs_484:
  %r1240 = load ptr, ptr %r17
  %r1241 = call i8 @bs_str_eq(ptr %r1240, ptr @.str_147)
  %r1242 = icmp ne i8 %r1241, 0
  store i1 %r1242, ptr %r1236
  br label %sc_end_485
sc_end_485:
  %r1243 = load i1, ptr %r1236
  store i1 %r1243, ptr %r1235
  br i1 %r1243, label %sc_end_487, label %sc_rhs_486
sc_rhs_486:
  %r1244 = load ptr, ptr %r17
  %r1245 = call i8 @bs_str_eq(ptr %r1244, ptr @.str_127)
  %r1246 = icmp ne i8 %r1245, 0
  store i1 %r1246, ptr %r1235
  br label %sc_end_487
sc_end_487:
  %r1247 = load i1, ptr %r1235
  store i64 0, ptr %r1248
  br i1 %r1247, label %if_t_488, label %if_e_489
if_t_488:
  %r1249 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1250 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1250)
  %r1251 = getelementptr inbounds i8, ptr %r1249, i64 16
  store ptr %r1250, ptr %r1251
  call void @bs_inc_rc(ptr @.str_68)
  %r1252 = getelementptr inbounds i8, ptr %r1249, i64 24
  store ptr @.str_68, ptr %r1252
  %r1253 = load ptr, ptr %r877
  %r1254 = icmp ne ptr %r1253, %r1249
  br i1 %r1254, label %arc_d_491, label %arc_s_492
arc_d_491:
  call void @bs_dec_rc(ptr %r1253)
  br label %arc_s_492
arc_s_492:
  %r1255 = load ptr, ptr %r5
  %r1256 = icmp ne ptr %r1255, %r1249
  br i1 %r1256, label %arc_d_493, label %arc_s_494
arc_d_493:
  call void @bs_dec_rc(ptr %r1255)
  br label %arc_s_494
arc_s_494:
  ret ptr %r1249
if_e_489:
  br label %if_x_490
if_x_490:
  %r1257 = load i64, ptr %r1248
  %r1258 = inttoptr i64 %r1257 to ptr
  %r1262 = load ptr, ptr %r17
  %r1263 = call i8 @bs_str_eq(ptr %r1262, ptr @.str_135)
  %r1264 = icmp ne i8 %r1263, 0
  store i1 %r1264, ptr %r1261
  br i1 %r1264, label %sc_end_496, label %sc_rhs_495
sc_rhs_495:
  %r1265 = load ptr, ptr %r17
  %r1266 = call i8 @bs_str_eq(ptr %r1265, ptr @.str_128)
  %r1267 = icmp ne i8 %r1266, 0
  store i1 %r1267, ptr %r1261
  br label %sc_end_496
sc_end_496:
  %r1268 = load i1, ptr %r1261
  store i1 %r1268, ptr %r1260
  br i1 %r1268, label %sc_end_498, label %sc_rhs_497
sc_rhs_497:
  %r1269 = load ptr, ptr %r17
  %r1270 = call i8 @bs_str_eq(ptr %r1269, ptr @.str_148)
  %r1271 = icmp ne i8 %r1270, 0
  store i1 %r1271, ptr %r1260
  br label %sc_end_498
sc_end_498:
  %r1272 = load i1, ptr %r1260
  store i1 %r1272, ptr %r1259
  br i1 %r1272, label %sc_end_500, label %sc_rhs_499
sc_rhs_499:
  %r1273 = load ptr, ptr %r17
  %r1274 = call i8 @bs_str_eq(ptr %r1273, ptr @.str_149)
  %r1275 = icmp ne i8 %r1274, 0
  store i1 %r1275, ptr %r1259
  br label %sc_end_500
sc_end_500:
  %r1276 = load i1, ptr %r1259
  store i64 0, ptr %r1277
  br i1 %r1276, label %if_t_501, label %if_e_502
if_t_501:
  %r1278 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1279 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1279)
  %r1280 = getelementptr inbounds i8, ptr %r1278, i64 16
  store ptr %r1279, ptr %r1280
  %r1281 = load ptr, ptr %r877
  %r1282 = getelementptr inbounds i8, ptr %r1281, i64 24
  %r1283 = load ptr, ptr %r1282
  call void @bs_inc_rc(ptr %r1283)
  %r1284 = getelementptr inbounds i8, ptr %r1278, i64 24
  store ptr %r1283, ptr %r1284
  %r1285 = load ptr, ptr %r877
  %r1286 = icmp ne ptr %r1285, %r1278
  br i1 %r1286, label %arc_d_504, label %arc_s_505
arc_d_504:
  call void @bs_dec_rc(ptr %r1285)
  br label %arc_s_505
arc_s_505:
  %r1287 = load ptr, ptr %r5
  %r1288 = icmp ne ptr %r1287, %r1278
  br i1 %r1288, label %arc_d_506, label %arc_s_507
arc_d_506:
  call void @bs_dec_rc(ptr %r1287)
  br label %arc_s_507
arc_s_507:
  ret ptr %r1278
if_e_502:
  br label %if_x_503
if_x_503:
  %r1289 = load i64, ptr %r1277
  %r1290 = inttoptr i64 %r1289 to ptr
  %r1291 = load ptr, ptr %r17
  %r1292 = call i8 @bs_str_eq(ptr %r1291, ptr @.str_150)
  %r1293 = icmp ne i8 %r1292, 0
  store i64 0, ptr %r1294
  br i1 %r1293, label %if_t_508, label %if_e_509
if_t_508:
  %r1295 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1296 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1296)
  %r1297 = getelementptr inbounds i8, ptr %r1295, i64 16
  store ptr %r1296, ptr %r1297
  call void @bs_inc_rc(ptr @.str_9)
  %r1298 = getelementptr inbounds i8, ptr %r1295, i64 24
  store ptr @.str_9, ptr %r1298
  %r1299 = load ptr, ptr %r877
  %r1300 = icmp ne ptr %r1299, %r1295
  br i1 %r1300, label %arc_d_511, label %arc_s_512
arc_d_511:
  call void @bs_dec_rc(ptr %r1299)
  br label %arc_s_512
arc_s_512:
  %r1301 = load ptr, ptr %r5
  %r1302 = icmp ne ptr %r1301, %r1295
  br i1 %r1302, label %arc_d_513, label %arc_s_514
arc_d_513:
  call void @bs_dec_rc(ptr %r1301)
  br label %arc_s_514
arc_s_514:
  ret ptr %r1295
if_e_509:
  br label %if_x_510
if_x_510:
  %r1303 = load i64, ptr %r1294
  %r1304 = inttoptr i64 %r1303 to ptr
  %r1305 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1306 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1306)
  %r1307 = getelementptr inbounds i8, ptr %r1305, i64 16
  store ptr %r1306, ptr %r1307
  call void @bs_inc_rc(ptr @.str_5)
  %r1308 = getelementptr inbounds i8, ptr %r1305, i64 24
  store ptr @.str_5, ptr %r1308
  %r1309 = load ptr, ptr %r877
  %r1310 = icmp ne ptr %r1309, %r1305
  br i1 %r1310, label %arc_d_515, label %arc_s_516
arc_d_515:
  call void @bs_dec_rc(ptr %r1309)
  br label %arc_s_516
arc_s_516:
  %r1311 = load ptr, ptr %r5
  %r1312 = icmp ne ptr %r1311, %r1305
  br i1 %r1312, label %arc_d_517, label %arc_s_518
arc_d_517:
  call void @bs_dec_rc(ptr %r1311)
  br label %arc_s_518
arc_s_518:
  ret ptr %r1305
if_e_5:
  br label %if_x_6
if_x_6:
  %r1313 = load i64, ptr %r19
  %r1314 = inttoptr i64 %r1313 to ptr
  %r1315 = ptrtoint ptr %r1314 to i64
  store i64 %r1315, ptr %r7
  br label %m_end_1
m_next_3:
  %r1316 = getelementptr inbounds i8, ptr %r6, i64 16
  %r1317 = load i64, ptr %r1316
  %r1318 = icmp eq i64 %r1317, 15
  br i1 %r1318, label %m_arm_519, label %m_next_520
m_arm_519:
  %r1319 = getelementptr inbounds i8, ptr %r6, i64 24
  %r1320 = load i64, ptr %r1319
  %r1322 = inttoptr i64 %r1320 to ptr
  store ptr %r1322, ptr %r1321
  store i64 0, ptr %r1323
  br i1 true, label %if_t_521, label %if_e_522
if_t_521:
  %r1324 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1324, ptr %r1325
  %r1326 = load ptr, ptr %r3
  %r1327 = getelementptr inbounds i8, ptr %r1326, i64 12
  %r1328 = load i32, ptr %r1327
  %r1329 = zext i32 %r1328 to i64
  %r1330 = getelementptr inbounds i8, ptr %r1326, i64 24
  %r1331 = load ptr, ptr %r1330
  store i64 0, ptr %r1332
  br label %f_c_524
f_c_524:
  %r1334 = load i64, ptr %r1332
  %r1335 = icmp slt i64 %r1334, %r1329
  br i1 %r1335, label %f_b_525, label %f_e_527
f_b_525:
  %r1336 = getelementptr inbounds i64, ptr %r1331, i64 %r1334
  %r1337 = load i64, ptr %r1336
  %r1338 = inttoptr i64 %r1337 to ptr
  store ptr %r1338, ptr %r1333
  %r1339 = load ptr, ptr %r5
  %r1340 = load ptr, ptr %r1333
  %r1341 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1339, ptr %r1340)
  store ptr %r1341, ptr %r1342
  %r1343 = load ptr, ptr %r1342
  %r1344 = getelementptr inbounds i8, ptr %r1343, i64 16
  %r1345 = load ptr, ptr %r1344
  call void @bs_inc_rc(ptr %r1345)
  store ptr %r1345, ptr %r5
  %r1346 = load ptr, ptr %r1325
  %r1347 = load ptr, ptr %r1342
  %r1348 = getelementptr inbounds i8, ptr %r1347, i64 24
  %r1349 = load ptr, ptr %r1348
  call void @bs_inc_rc(ptr %r1349)
  %r1350 = ptrtoint ptr %r1349 to i64
  %r1351 = call ptr @bs_list_push(ptr %r1346, i64 %r1350)
  store ptr %r1351, ptr %r1325
  %r1352 = load ptr, ptr %r1342
  call void @bs_dec_rc(ptr %r1352)
  br label %f_s_526
f_s_526:
  %r1353 = add i64 %r1334, 1
  store i64 %r1353, ptr %r1332
  br label %f_c_524
f_e_527:
  %r1356 = load ptr, ptr %r1321
  %r1357 = call i8 @bs_str_eq(ptr %r1356, ptr @.str_33)
  %r1358 = icmp ne i8 %r1357, 0
  store i1 %r1358, ptr %r1355
  br i1 %r1358, label %sc_end_529, label %sc_rhs_528
sc_rhs_528:
  %r1359 = load ptr, ptr %r1321
  %r1360 = call i8 @bs_str_eq(ptr %r1359, ptr @.str_150)
  %r1361 = icmp ne i8 %r1360, 0
  store i1 %r1361, ptr %r1355
  br label %sc_end_529
sc_end_529:
  %r1362 = load i1, ptr %r1355
  store i1 %r1362, ptr %r1354
  br i1 %r1362, label %sc_end_531, label %sc_rhs_530
sc_rhs_530:
  %r1363 = load ptr, ptr %r1321
  %r1364 = call i8 @bs_str_eq(ptr %r1363, ptr @.str_149)
  %r1365 = icmp ne i8 %r1364, 0
  store i1 %r1365, ptr %r1354
  br label %sc_end_531
sc_end_531:
  %r1366 = load i1, ptr %r1354
  store i64 0, ptr %r1367
  br i1 %r1366, label %if_t_532, label %if_e_533
if_t_532:
  %r1368 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1369 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1369)
  %r1370 = getelementptr inbounds i8, ptr %r1368, i64 16
  store ptr %r1369, ptr %r1370
  call void @bs_inc_rc(ptr @.str_5)
  %r1371 = getelementptr inbounds i8, ptr %r1368, i64 24
  store ptr @.str_5, ptr %r1371
  %r1372 = load ptr, ptr %r1325
  %r1373 = icmp ne ptr %r1372, %r1368
  br i1 %r1373, label %arc_d_535, label %arc_s_536
arc_d_535:
  call void @bs_dec_rc(ptr %r1372)
  br label %arc_s_536
arc_s_536:
  %r1374 = load ptr, ptr %r5
  %r1375 = icmp ne ptr %r1374, %r1368
  br i1 %r1375, label %arc_d_537, label %arc_s_538
arc_d_537:
  call void @bs_dec_rc(ptr %r1374)
  br label %arc_s_538
arc_s_538:
  ret ptr %r1368
if_e_533:
  br label %if_x_534
if_x_534:
  %r1376 = load i64, ptr %r1367
  %r1377 = inttoptr i64 %r1376 to ptr
  %r1378 = load ptr, ptr %r5
  %r1379 = getelementptr inbounds i8, ptr %r1378, i64 96
  %r1380 = load ptr, ptr %r1379
  %r1381 = load ptr, ptr %r1321
  %r1382 = call i8 @bs_map_has(ptr %r1380, ptr %r1381)
  %r1383 = icmp ne i8 %r1382, 0
  store i64 0, ptr %r1384
  br i1 %r1383, label %if_t_539, label %if_e_540
if_t_539:
  %r1385 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1386 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1386)
  %r1387 = getelementptr inbounds i8, ptr %r1385, i64 16
  store ptr %r1386, ptr %r1387
  %r1388 = load ptr, ptr %r5
  %r1389 = getelementptr inbounds i8, ptr %r1388, i64 96
  %r1390 = load ptr, ptr %r1389
  %r1391 = load ptr, ptr %r1321
  %r1392 = call ptr @bs_map_get(ptr %r1390, ptr %r1391)
  %r1393 = getelementptr inbounds i8, ptr %r1392, i64 16
  %r1394 = load i64, ptr %r1393
  %r1395 = icmp eq i64 %r1394, 0
  br i1 %r1395, label %coal_fb_542, label %coal_ok_543
coal_fb_542:
  store ptr @.str_5, ptr %r1396
  br label %coal_end_544
coal_ok_543:
  %r1397 = getelementptr inbounds i8, ptr %r1392, i64 24
  %r1398 = load i64, ptr %r1397
  %r1399 = inttoptr i64 %r1398 to ptr
  store ptr %r1399, ptr %r1396
  br label %coal_end_544
coal_end_544:
  %r1400 = load ptr, ptr %r1396
  call void @bs_inc_rc(ptr %r1400)
  %r1401 = getelementptr inbounds i8, ptr %r1385, i64 24
  store ptr %r1400, ptr %r1401
  %r1402 = load ptr, ptr %r1325
  %r1403 = icmp ne ptr %r1402, %r1385
  br i1 %r1403, label %arc_d_545, label %arc_s_546
arc_d_545:
  call void @bs_dec_rc(ptr %r1402)
  br label %arc_s_546
arc_s_546:
  %r1404 = load ptr, ptr %r5
  %r1405 = icmp ne ptr %r1404, %r1385
  br i1 %r1405, label %arc_d_547, label %arc_s_548
arc_d_547:
  call void @bs_dec_rc(ptr %r1404)
  br label %arc_s_548
arc_s_548:
  ret ptr %r1385
if_e_540:
  br label %if_x_541
if_x_541:
  %r1406 = load i64, ptr %r1384
  %r1407 = inttoptr i64 %r1406 to ptr
  %r1408 = load ptr, ptr %r5
  %r1409 = getelementptr inbounds i8, ptr %r1408, i64 72
  %r1410 = load ptr, ptr %r1409
  %r1411 = load ptr, ptr %r1321
  %r1412 = call i8 @bs_map_has(ptr %r1410, ptr %r1411)
  %r1413 = icmp ne i8 %r1412, 0
  store i64 0, ptr %r1414
  br i1 %r1413, label %if_t_549, label %if_e_550
if_t_549:
  %r1415 = load ptr, ptr %r5
  %r1416 = getelementptr inbounds i8, ptr %r1415, i64 72
  %r1417 = load ptr, ptr %r1416
  %r1418 = load ptr, ptr %r1321
  %r1419 = call ptr @bs_map_get(ptr %r1417, ptr %r1418)
  %r1420 = getelementptr inbounds i8, ptr %r1419, i64 16
  %r1421 = load i64, ptr %r1420
  %r1422 = icmp eq i64 %r1421, 0
  br i1 %r1422, label %coal_fb_552, label %coal_ok_553
coal_fb_552:
  %r1424 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1424, ptr %r1423
  br label %coal_end_554
coal_ok_553:
  %r1425 = getelementptr inbounds i8, ptr %r1419, i64 24
  %r1426 = load i64, ptr %r1425
  %r1427 = inttoptr i64 %r1426 to ptr
  store ptr %r1427, ptr %r1423
  br label %coal_end_554
coal_end_554:
  %r1428 = load ptr, ptr %r1423
  store ptr %r1428, ptr %r1429
  call void @bs_inc_rc(ptr %r1428)
  %r1430 = load ptr, ptr %r3
  %r1431 = getelementptr inbounds i8, ptr %r1430, i64 12
  %r1432 = load i32, ptr %r1431
  %r1433 = zext i32 %r1432 to i64
  %r1434 = load ptr, ptr %r1429
  %r1435 = getelementptr inbounds i8, ptr %r1434, i64 12
  %r1436 = load i32, ptr %r1435
  %r1437 = zext i32 %r1436 to i64
  %r1438 = icmp ne i64 %r1433, %r1437
  store i64 0, ptr %r1439
  br i1 %r1438, label %if_t_555, label %if_e_556
if_t_555:
  %r1440 = load ptr, ptr %r1429
  %r1441 = getelementptr inbounds i8, ptr %r1440, i64 12
  %r1442 = load i32, ptr %r1441
  %r1443 = zext i32 %r1442 to i64
  store i64 %r1443, ptr %r1444
  %r1445 = load ptr, ptr %r3
  %r1446 = getelementptr inbounds i8, ptr %r1445, i64 12
  %r1447 = load i32, ptr %r1446
  %r1448 = zext i32 %r1447 to i64
  store i64 %r1448, ptr %r1449
  %r1450 = load ptr, ptr %r5
  %r1451 = load ptr, ptr %r5
  %r1452 = getelementptr inbounds i8, ptr %r1451, i64 16
  %r1453 = load ptr, ptr %r1452
  %r1454 = call ptr @bs_str_concat(ptr @.str_151, ptr %r1453)
  %r1455 = call ptr @bs_str_concat(ptr %r1454, ptr @.str_44)
  %r1456 = load ptr, ptr %r5
  %r1457 = getelementptr inbounds i8, ptr %r1456, i64 24
  %r1458 = load ptr, ptr %r1457
  %r1459 = call ptr @bs_str_concat(ptr %r1455, ptr %r1458)
  %r1460 = call ptr @bs_str_concat(ptr %r1459, ptr @.str_152)
  %r1461 = load ptr, ptr %r1321
  %r1462 = call ptr @bs_str_concat(ptr %r1460, ptr %r1461)
  %r1463 = call ptr @bs_str_concat(ptr %r1462, ptr @.str_153)
  %r1464 = load i64, ptr %r1444
  %r1465 = call ptr @bs_int_to_str(i64 %r1464)
  %r1466 = call ptr @bs_str_concat(ptr %r1463, ptr %r1465)
  %r1467 = call ptr @bs_str_concat(ptr %r1466, ptr @.str_154)
  %r1468 = load i64, ptr %r1449
  %r1469 = call ptr @bs_int_to_str(i64 %r1468)
  %r1470 = call ptr @bs_str_concat(ptr %r1467, ptr %r1469)
  %r1471 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1450, ptr %r1470)
  store ptr %r1471, ptr %r5
  store i64 0, ptr %r1439
  br label %if_x_557
if_e_556:
  store i64 0, ptr %r1472
  br label %w_c_558
w_c_558:
  %r1473 = load i64, ptr %r1472
  %r1474 = load ptr, ptr %r1429
  %r1475 = getelementptr inbounds i8, ptr %r1474, i64 12
  %r1476 = load i32, ptr %r1475
  %r1477 = zext i32 %r1476 to i64
  %r1478 = icmp slt i64 %r1473, %r1477
  br i1 %r1478, label %w_b_559, label %w_e_560
w_b_559:
  %r1479 = load ptr, ptr %r1429
  %r1480 = load i64, ptr %r1472
  %r1481 = getelementptr inbounds i8, ptr %r1479, i64 24
  %r1482 = load ptr, ptr %r1481
  %r1483 = getelementptr inbounds i64, ptr %r1482, i64 %r1480
  %r1484 = load i64, ptr %r1483
  %r1485 = inttoptr i64 %r1484 to ptr
  %r1486 = getelementptr inbounds i8, ptr %r1485, i64 24
  %r1487 = load ptr, ptr %r1486
  %r1488 = load ptr, ptr %r1325
  %r1489 = load i64, ptr %r1472
  %r1490 = getelementptr inbounds i8, ptr %r1488, i64 24
  %r1491 = load ptr, ptr %r1490
  %r1492 = getelementptr inbounds i64, ptr %r1491, i64 %r1489
  %r1493 = load i64, ptr %r1492
  %r1494 = inttoptr i64 %r1493 to ptr
  %r1495 = call i1 @bs_fn_core_check_bs_types_compatible(ptr %r1487, ptr %r1494)
  %r1497 = xor i1 %r1495, true
  store i64 0, ptr %r1498
  br i1 %r1497, label %if_t_561, label %if_e_562
if_t_561:
  %r1499 = load ptr, ptr %r1429
  %r1500 = load i64, ptr %r1472
  %r1501 = getelementptr inbounds i8, ptr %r1499, i64 24
  %r1502 = load ptr, ptr %r1501
  %r1503 = getelementptr inbounds i64, ptr %r1502, i64 %r1500
  %r1504 = load i64, ptr %r1503
  %r1505 = inttoptr i64 %r1504 to ptr
  %r1506 = getelementptr inbounds i8, ptr %r1505, i64 16
  %r1507 = load ptr, ptr %r1506
  store ptr %r1507, ptr %r1508
  call void @bs_inc_rc(ptr %r1507)
  %r1509 = load ptr, ptr %r1429
  %r1510 = load i64, ptr %r1472
  %r1511 = getelementptr inbounds i8, ptr %r1509, i64 24
  %r1512 = load ptr, ptr %r1511
  %r1513 = getelementptr inbounds i64, ptr %r1512, i64 %r1510
  %r1514 = load i64, ptr %r1513
  %r1515 = inttoptr i64 %r1514 to ptr
  %r1516 = getelementptr inbounds i8, ptr %r1515, i64 24
  %r1517 = load ptr, ptr %r1516
  store ptr %r1517, ptr %r1518
  call void @bs_inc_rc(ptr %r1517)
  %r1519 = load ptr, ptr %r1325
  %r1520 = load i64, ptr %r1472
  %r1521 = getelementptr inbounds i8, ptr %r1519, i64 24
  %r1522 = load ptr, ptr %r1521
  %r1523 = getelementptr inbounds i64, ptr %r1522, i64 %r1520
  %r1524 = load i64, ptr %r1523
  %r1525 = inttoptr i64 %r1524 to ptr
  store ptr %r1525, ptr %r1526
  call void @bs_inc_rc(ptr %r1525)
  %r1527 = load ptr, ptr %r5
  %r1528 = load ptr, ptr %r5
  %r1529 = getelementptr inbounds i8, ptr %r1528, i64 16
  %r1530 = load ptr, ptr %r1529
  %r1531 = call ptr @bs_str_concat(ptr @.str_155, ptr %r1530)
  %r1532 = call ptr @bs_str_concat(ptr %r1531, ptr @.str_44)
  %r1533 = load ptr, ptr %r5
  %r1534 = getelementptr inbounds i8, ptr %r1533, i64 24
  %r1535 = load ptr, ptr %r1534
  %r1536 = call ptr @bs_str_concat(ptr %r1532, ptr %r1535)
  %r1537 = call ptr @bs_str_concat(ptr %r1536, ptr @.str_156)
  %r1538 = load ptr, ptr %r1508
  %r1539 = call ptr @bs_str_concat(ptr %r1537, ptr %r1538)
  %r1540 = call ptr @bs_str_concat(ptr %r1539, ptr @.str_157)
  %r1541 = load ptr, ptr %r1321
  %r1542 = call ptr @bs_str_concat(ptr %r1540, ptr %r1541)
  %r1543 = call ptr @bs_str_concat(ptr %r1542, ptr @.str_158)
  %r1544 = load ptr, ptr %r1518
  %r1545 = call ptr @bs_str_concat(ptr %r1543, ptr %r1544)
  %r1546 = call ptr @bs_str_concat(ptr %r1545, ptr @.str_159)
  %r1547 = load ptr, ptr %r1526
  %r1548 = call ptr @bs_str_concat(ptr %r1546, ptr %r1547)
  %r1549 = call ptr @bs_str_concat(ptr %r1548, ptr @.str_47)
  %r1550 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1527, ptr %r1549)
  store ptr %r1550, ptr %r5
  %r1551 = load ptr, ptr %r1526
  call void @bs_dec_rc(ptr %r1551)
  %r1552 = load ptr, ptr %r1518
  call void @bs_dec_rc(ptr %r1552)
  %r1553 = load ptr, ptr %r1508
  call void @bs_dec_rc(ptr %r1553)
  store i64 0, ptr %r1498
  br label %if_x_563
if_e_562:
  br label %if_x_563
if_x_563:
  %r1554 = load i64, ptr %r1498
  %r1555 = load i64, ptr %r1472
  %r1556 = add i64 %r1555, 1
  store i64 %r1556, ptr %r1472
  br label %w_c_558
w_e_560:
  store i64 0, ptr %r1439
  br label %if_x_557
if_x_557:
  %r1557 = load i64, ptr %r1439
  %r1558 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1559 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1559)
  %r1560 = getelementptr inbounds i8, ptr %r1558, i64 16
  store ptr %r1559, ptr %r1560
  %r1561 = load ptr, ptr %r5
  %r1562 = getelementptr inbounds i8, ptr %r1561, i64 80
  %r1563 = load ptr, ptr %r1562
  %r1564 = load ptr, ptr %r1321
  %r1565 = call ptr @bs_map_get(ptr %r1563, ptr %r1564)
  %r1566 = getelementptr inbounds i8, ptr %r1565, i64 16
  %r1567 = load i64, ptr %r1566
  %r1568 = icmp eq i64 %r1567, 0
  br i1 %r1568, label %coal_fb_564, label %coal_ok_565
coal_fb_564:
  store ptr @.str_5, ptr %r1569
  br label %coal_end_566
coal_ok_565:
  %r1570 = getelementptr inbounds i8, ptr %r1565, i64 24
  %r1571 = load i64, ptr %r1570
  %r1572 = inttoptr i64 %r1571 to ptr
  store ptr %r1572, ptr %r1569
  br label %coal_end_566
coal_end_566:
  %r1573 = load ptr, ptr %r1569
  call void @bs_inc_rc(ptr %r1573)
  %r1574 = getelementptr inbounds i8, ptr %r1558, i64 24
  store ptr %r1573, ptr %r1574
  %r1575 = load ptr, ptr %r1429
  %r1576 = icmp ne ptr %r1575, %r1558
  br i1 %r1576, label %arc_d_567, label %arc_s_568
arc_d_567:
  call void @bs_dec_rc(ptr %r1575)
  br label %arc_s_568
arc_s_568:
  %r1577 = load ptr, ptr %r1325
  %r1578 = icmp ne ptr %r1577, %r1558
  br i1 %r1578, label %arc_d_569, label %arc_s_570
arc_d_569:
  call void @bs_dec_rc(ptr %r1577)
  br label %arc_s_570
arc_s_570:
  %r1579 = load ptr, ptr %r5
  %r1580 = icmp ne ptr %r1579, %r1558
  br i1 %r1580, label %arc_d_571, label %arc_s_572
arc_d_571:
  call void @bs_dec_rc(ptr %r1579)
  br label %arc_s_572
arc_s_572:
  ret ptr %r1558
if_e_550:
  br label %if_x_551
if_x_551:
  %r1581 = load i64, ptr %r1414
  %r1582 = inttoptr i64 %r1581 to ptr
  %r1583 = load ptr, ptr %r1321
  %r1584 = load ptr, ptr %r5
  %r1585 = getelementptr inbounds i8, ptr %r1584, i64 80
  %r1586 = load ptr, ptr %r1585
  %r1587 = call ptr @bs_map_keys(ptr %r1586)
  %r1588 = call ptr @bs_fn_core_check_bs_suggest_similar(ptr %r1583, ptr %r1587)
  store ptr %r1588, ptr %r1589
  %r1590 = load ptr, ptr %r5
  %r1591 = load ptr, ptr %r5
  %r1592 = getelementptr inbounds i8, ptr %r1591, i64 16
  %r1593 = load ptr, ptr %r1592
  %r1594 = call ptr @bs_str_concat(ptr @.str_160, ptr %r1593)
  %r1595 = call ptr @bs_str_concat(ptr %r1594, ptr @.str_44)
  %r1596 = load ptr, ptr %r5
  %r1597 = getelementptr inbounds i8, ptr %r1596, i64 24
  %r1598 = load ptr, ptr %r1597
  %r1599 = call ptr @bs_str_concat(ptr %r1595, ptr %r1598)
  %r1600 = call ptr @bs_str_concat(ptr %r1599, ptr @.str_161)
  %r1601 = load ptr, ptr %r1321
  %r1602 = call ptr @bs_str_concat(ptr %r1600, ptr %r1601)
  %r1603 = call ptr @bs_str_concat(ptr %r1602, ptr @.str_47)
  %r1604 = load ptr, ptr %r1589
  %r1605 = call ptr @bs_str_concat(ptr %r1603, ptr %r1604)
  %r1606 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1590, ptr %r1605)
  store ptr %r1606, ptr %r5
  %r1607 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1608 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1608)
  %r1609 = getelementptr inbounds i8, ptr %r1607, i64 16
  store ptr %r1608, ptr %r1609
  call void @bs_inc_rc(ptr @.str_5)
  %r1610 = getelementptr inbounds i8, ptr %r1607, i64 24
  store ptr @.str_5, ptr %r1610
  %r1611 = load ptr, ptr %r1589
  %r1612 = icmp ne ptr %r1611, %r1607
  br i1 %r1612, label %arc_d_573, label %arc_s_574
arc_d_573:
  call void @bs_dec_rc(ptr %r1611)
  br label %arc_s_574
arc_s_574:
  %r1613 = load ptr, ptr %r1325
  %r1614 = icmp ne ptr %r1613, %r1607
  br i1 %r1614, label %arc_d_575, label %arc_s_576
arc_d_575:
  call void @bs_dec_rc(ptr %r1613)
  br label %arc_s_576
arc_s_576:
  %r1615 = ptrtoint ptr %r1607 to i64
  store i64 %r1615, ptr %r1323
  br label %if_x_523
if_e_522:
  br label %if_x_523
if_x_523:
  %r1616 = load i64, ptr %r1323
  %r1617 = inttoptr i64 %r1616 to ptr
  %r1618 = ptrtoint ptr %r1617 to i64
  store i64 %r1618, ptr %r7
  br label %m_end_1
m_next_520:
  store i64 0, ptr %r1619
  br i1 true, label %if_t_577, label %if_e_578
if_t_577:
  %r1620 = load ptr, ptr %r3
  %r1621 = getelementptr inbounds i8, ptr %r1620, i64 12
  %r1622 = load i32, ptr %r1621
  %r1623 = zext i32 %r1622 to i64
  %r1624 = getelementptr inbounds i8, ptr %r1620, i64 24
  %r1625 = load ptr, ptr %r1624
  store i64 0, ptr %r1626
  br label %f_c_580
f_c_580:
  %r1628 = load i64, ptr %r1626
  %r1629 = icmp slt i64 %r1628, %r1623
  br i1 %r1629, label %f_b_581, label %f_e_583
f_b_581:
  %r1630 = getelementptr inbounds i64, ptr %r1625, i64 %r1628
  %r1631 = load i64, ptr %r1630
  %r1632 = inttoptr i64 %r1631 to ptr
  store ptr %r1632, ptr %r1627
  %r1633 = load ptr, ptr %r5
  %r1634 = load ptr, ptr %r1627
  %r1635 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1633, ptr %r1634)
  store ptr %r1635, ptr %r1636
  %r1637 = load ptr, ptr %r1636
  %r1638 = getelementptr inbounds i8, ptr %r1637, i64 16
  %r1639 = load ptr, ptr %r1638
  call void @bs_inc_rc(ptr %r1639)
  store ptr %r1639, ptr %r5
  %r1640 = load ptr, ptr %r1636
  call void @bs_dec_rc(ptr %r1640)
  br label %f_s_582
f_s_582:
  %r1641 = add i64 %r1628, 1
  store i64 %r1641, ptr %r1626
  br label %f_c_580
f_e_583:
  %r1642 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1643 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1643)
  %r1644 = getelementptr inbounds i8, ptr %r1642, i64 16
  store ptr %r1643, ptr %r1644
  call void @bs_inc_rc(ptr @.str_5)
  %r1645 = getelementptr inbounds i8, ptr %r1642, i64 24
  store ptr @.str_5, ptr %r1645
  %r1646 = ptrtoint ptr %r1642 to i64
  store i64 %r1646, ptr %r1619
  br label %if_x_579
if_e_578:
  br label %if_x_579
if_x_579:
  %r1647 = load i64, ptr %r1619
  %r1648 = inttoptr i64 %r1647 to ptr
  %r1649 = ptrtoint ptr %r1648 to i64
  store i64 %r1649, ptr %r7
  br label %m_end_1
m_end_1:
  %r1650 = load i64, ptr %r7
  %r1651 = inttoptr i64 %r1650 to ptr
  call void @bs_inc_rc(ptr %r1651)
  %r1652 = load ptr, ptr %r5
  %r1653 = icmp ne ptr %r1652, %r1651
  br i1 %r1653, label %arc_d_584, label %arc_s_585
arc_d_584:
  call void @bs_dec_rc(ptr %r1652)
  br label %arc_s_585
arc_s_585:
  ret ptr %r1651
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
  %r52 = call ptr @bs_str_concat(ptr @.str_162, ptr %r51)
  %r53 = call ptr @bs_str_concat(ptr %r52, ptr @.str_44)
  %r54 = load ptr, ptr %r4
  %r55 = getelementptr inbounds i8, ptr %r54, i64 24
  %r56 = load ptr, ptr %r55
  %r57 = call ptr @bs_str_concat(ptr %r53, ptr %r56)
  %r58 = call ptr @bs_str_concat(ptr %r57, ptr @.str_163)
  %r59 = load ptr, ptr %r16
  %r60 = call ptr @bs_str_concat(ptr %r58, ptr %r59)
  %r61 = call ptr @bs_str_concat(ptr %r60, ptr @.str_164)
  %r62 = load ptr, ptr %r20
  %r63 = call ptr @bs_str_concat(ptr %r61, ptr %r62)
  %r64 = call ptr @bs_str_concat(ptr %r63, ptr @.str_165)
  %r65 = load ptr, ptr %r30
  %r66 = getelementptr inbounds i8, ptr %r65, i64 24
  %r67 = load ptr, ptr %r66
  %r68 = call ptr @bs_str_concat(ptr %r64, ptr %r67)
  %r69 = call ptr @bs_str_concat(ptr %r68, ptr @.str_47)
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
  call void @bs_inc_rc(ptr @.str_166)
  %r104 = ptrtoint ptr @.str_166 to i64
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
  %r160 = call ptr @bs_str_concat(ptr @.str_167, ptr %r159)
  %r161 = call ptr @bs_str_concat(ptr %r160, ptr @.str_44)
  %r162 = load ptr, ptr %r4
  %r163 = getelementptr inbounds i8, ptr %r162, i64 24
  %r164 = load ptr, ptr %r163
  %r165 = call ptr @bs_str_concat(ptr %r161, ptr %r164)
  %r166 = call ptr @bs_str_concat(ptr %r165, ptr @.str_168)
  %r167 = load ptr, ptr %r125
  %r168 = call ptr @bs_str_concat(ptr %r166, ptr %r167)
  %r169 = call ptr @bs_str_concat(ptr %r168, ptr @.str_169)
  %r170 = load ptr, ptr %r125
  %r171 = call ptr @bs_str_concat(ptr %r169, ptr %r170)
  %r172 = call ptr @bs_str_concat(ptr %r171, ptr @.str_170)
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
  %r230 = call ptr @bs_str_concat(ptr @.str_171, ptr %r229)
  %r231 = call ptr @bs_str_concat(ptr %r230, ptr @.str_44)
  %r232 = load ptr, ptr %r4
  %r233 = getelementptr inbounds i8, ptr %r232, i64 24
  %r234 = load ptr, ptr %r233
  %r235 = call ptr @bs_str_concat(ptr %r231, ptr %r234)
  %r236 = call ptr @bs_str_concat(ptr %r235, ptr @.str_172)
  %r237 = load ptr, ptr %r4
  %r238 = getelementptr inbounds i8, ptr %r237, i64 48
  %r239 = load ptr, ptr %r238
  %r240 = call ptr @bs_str_concat(ptr %r236, ptr %r239)
  %r241 = call ptr @bs_str_concat(ptr %r240, ptr @.str_159)
  %r242 = load ptr, ptr %r196
  %r243 = getelementptr inbounds i8, ptr %r242, i64 24
  %r244 = load ptr, ptr %r243
  %r245 = call ptr @bs_str_concat(ptr %r241, ptr %r244)
  %r246 = call ptr @bs_str_concat(ptr %r245, ptr @.str_47)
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
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r8 = alloca ptr
  %r26 = alloca ptr
  %r28 = alloca ptr
  %r30 = alloca ptr
  %r32 = alloca ptr
  %r39 = alloca i64
  %r40 = alloca ptr
  %r51 = alloca i64
  %r57 = alloca ptr
  %r67 = alloca i64
  %r85 = alloca i64
  %r86 = alloca ptr
  %r97 = alloca i64
  %r121 = alloca i64
  %r122 = alloca ptr
  %r146 = alloca i64
  %r147 = alloca ptr
  %r154 = alloca ptr
  %r163 = alloca i64
  %r164 = alloca ptr
  %r216 = alloca i64
  %r217 = alloca ptr
  %r226 = alloca i64
  %r254 = alloca i64
  %r255 = alloca ptr
  %r264 = alloca i64
  %r273 = alloca i64
  %r274 = alloca ptr
  %r286 = alloca i64
  %r304 = alloca ptr
  %r306 = alloca ptr
  %r315 = alloca i64
  %r316 = alloca ptr
  %r349 = alloca i64
  %r350 = alloca ptr
  %r357 = alloca ptr
  %r366 = alloca i64
  %r367 = alloca ptr
  %r420 = alloca ptr
  %r426 = alloca ptr
  store ptr %arg_manifest, ptr %r1
  store ptr %arg_mods, ptr %r2
  %r3 = call ptr @bs_list_alloc(i64 0)
  store ptr %r3, ptr %r4
  %r5 = call ptr @bs_map_new()
  store ptr %r5, ptr %r6
  %r7 = call ptr @bs_map_new()
  store ptr %r7, ptr %r8
  %r9 = call ptr @bs_map_new()
  call void @bs_inc_rc(ptr @.str_174)
  %r10 = ptrtoint ptr @.str_174 to i64
  %r11 = call ptr @bs_map_set(ptr %r9, ptr @.str_173, i64 %r10)
  call void @bs_inc_rc(ptr @.str_174)
  %r12 = ptrtoint ptr @.str_174 to i64
  %r13 = call ptr @bs_map_set(ptr %r11, ptr @.str_175, i64 %r12)
  call void @bs_inc_rc(ptr @.str_177)
  %r14 = ptrtoint ptr @.str_177 to i64
  %r15 = call ptr @bs_map_set(ptr %r13, ptr @.str_176, i64 %r14)
  call void @bs_inc_rc(ptr @.str_177)
  %r16 = ptrtoint ptr @.str_177 to i64
  %r17 = call ptr @bs_map_set(ptr %r15, ptr @.str_178, i64 %r16)
  call void @bs_inc_rc(ptr @.str_174)
  %r18 = ptrtoint ptr @.str_174 to i64
  %r19 = call ptr @bs_map_set(ptr %r17, ptr @.str_179, i64 %r18)
  call void @bs_inc_rc(ptr @.str_174)
  %r20 = ptrtoint ptr @.str_174 to i64
  %r21 = call ptr @bs_map_set(ptr %r19, ptr @.str_180, i64 %r20)
  call void @bs_inc_rc(ptr @.str_177)
  %r22 = ptrtoint ptr @.str_177 to i64
  %r23 = call ptr @bs_map_set(ptr %r21, ptr @.str_181, i64 %r22)
  call void @bs_inc_rc(ptr @.str_177)
  %r24 = ptrtoint ptr @.str_177 to i64
  %r25 = call ptr @bs_map_set(ptr %r23, ptr @.str_182, i64 %r24)
  store ptr %r25, ptr %r26
  %r27 = call ptr @bs_map_new()
  store ptr %r27, ptr %r28
  %r29 = call ptr @bs_map_new()
  store ptr %r29, ptr %r30
  %r31 = call ptr @bs_map_new()
  store ptr %r31, ptr %r32
  %r33 = load ptr, ptr %r2
  %r34 = getelementptr inbounds i8, ptr %r33, i64 12
  %r35 = load i32, ptr %r34
  %r36 = zext i32 %r35 to i64
  %r37 = getelementptr inbounds i8, ptr %r33, i64 24
  %r38 = load ptr, ptr %r37
  store i64 0, ptr %r39
  br label %f_c_1
f_c_1:
  %r41 = load i64, ptr %r39
  %r42 = icmp slt i64 %r41, %r36
  br i1 %r42, label %f_b_2, label %f_e_4
f_b_2:
  %r43 = getelementptr inbounds i64, ptr %r38, i64 %r41
  %r44 = load i64, ptr %r43
  %r45 = inttoptr i64 %r44 to ptr
  store ptr %r45, ptr %r40
  %r46 = load ptr, ptr %r40
  %r47 = getelementptr inbounds i8, ptr %r46, i64 24
  %r48 = load i1, ptr %r47
  %r50 = xor i1 %r48, true
  store i64 0, ptr %r51
  br i1 %r50, label %if_t_5, label %if_e_6
if_t_5:
  %r52 = load ptr, ptr %r40
  %r53 = getelementptr inbounds i8, ptr %r52, i64 16
  %r54 = load ptr, ptr %r53
  %r55 = call ptr @bs_str_replace(ptr %r54, ptr @.str_183, ptr @.str_3)
  %r56 = call ptr @bs_str_replace(ptr %r55, ptr @.str_184, ptr @.str_42)
  store ptr %r56, ptr %r57
  %r58 = load ptr, ptr %r6
  %r59 = load ptr, ptr %r57
  call void @bs_inc_rc(ptr @.str_166)
  %r60 = ptrtoint ptr @.str_166 to i64
  %r61 = call ptr @bs_map_set_mut(ptr %r58, ptr %r59, i64 %r60)
  store ptr %r61, ptr %r6
  %r62 = load ptr, ptr %r40
  %r63 = getelementptr inbounds i8, ptr %r62, i64 16
  %r64 = load ptr, ptr %r63
  %r65 = call i8 @bs_str_starts_with(ptr %r64, ptr @.str_185)
  %r66 = icmp ne i8 %r65, 0
  store i64 0, ptr %r67
  br i1 %r66, label %if_t_8, label %if_e_9
if_t_8:
  %r68 = load ptr, ptr %r4
  %r69 = load ptr, ptr %r40
  %r70 = getelementptr inbounds i8, ptr %r69, i64 16
  %r71 = load ptr, ptr %r70
  %r72 = call ptr @bs_str_concat(ptr @.str_186, ptr %r71)
  %r73 = call ptr @bs_str_concat(ptr %r72, ptr @.str_187)
  call void @bs_inc_rc(ptr %r73)
  %r74 = ptrtoint ptr %r73 to i64
  %r75 = call ptr @bs_list_push(ptr %r68, i64 %r74)
  store ptr %r75, ptr %r4
  store i64 0, ptr %r67
  br label %if_x_10
if_e_9:
  br label %if_x_10
if_x_10:
  %r76 = load i64, ptr %r67
  %r77 = load ptr, ptr %r40
  %r78 = getelementptr inbounds i8, ptr %r77, i64 32
  %r79 = load ptr, ptr %r78
  %r80 = getelementptr inbounds i8, ptr %r79, i64 12
  %r81 = load i32, ptr %r80
  %r82 = zext i32 %r81 to i64
  %r83 = getelementptr inbounds i8, ptr %r79, i64 24
  %r84 = load ptr, ptr %r83
  store i64 0, ptr %r85
  br label %f_c_11
f_c_11:
  %r87 = load i64, ptr %r85
  %r88 = icmp slt i64 %r87, %r82
  br i1 %r88, label %f_b_12, label %f_e_14
f_b_12:
  %r89 = getelementptr inbounds i64, ptr %r84, i64 %r87
  %r90 = load i64, ptr %r89
  %r91 = inttoptr i64 %r90 to ptr
  store ptr %r91, ptr %r86
  %r92 = load ptr, ptr %r1
  %r93 = load ptr, ptr %r86
  %r94 = call i1 @bs_fn_core_manifest_bs_manifest_allows(ptr %r92, ptr %r93)
  %r96 = xor i1 %r94, true
  store i64 0, ptr %r97
  br i1 %r96, label %if_t_15, label %if_e_16
if_t_15:
  %r98 = load ptr, ptr %r4
  %r99 = load ptr, ptr %r40
  %r100 = getelementptr inbounds i8, ptr %r99, i64 16
  %r101 = load ptr, ptr %r100
  %r102 = call ptr @bs_str_concat(ptr @.str_188, ptr %r101)
  %r103 = call ptr @bs_str_concat(ptr %r102, ptr @.str_189)
  %r104 = load ptr, ptr %r86
  %r105 = call ptr @bs_str_concat(ptr %r103, ptr %r104)
  %r106 = call ptr @bs_str_concat(ptr %r105, ptr @.str_190)
  call void @bs_inc_rc(ptr %r106)
  %r107 = ptrtoint ptr %r106 to i64
  %r108 = call ptr @bs_list_push(ptr %r98, i64 %r107)
  store ptr %r108, ptr %r4
  store i64 0, ptr %r97
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r109 = load i64, ptr %r97
  br label %f_s_13
f_s_13:
  %r110 = add i64 %r87, 1
  store i64 %r110, ptr %r85
  br label %f_c_11
f_e_14:
  %r111 = load ptr, ptr %r57
  call void @bs_dec_rc(ptr %r111)
  store i64 0, ptr %r51
  br label %if_x_7
if_e_6:
  br label %if_x_7
if_x_7:
  %r112 = load i64, ptr %r51
  %r113 = load ptr, ptr %r40
  %r114 = getelementptr inbounds i8, ptr %r113, i64 48
  %r115 = load ptr, ptr %r114
  %r116 = getelementptr inbounds i8, ptr %r115, i64 12
  %r117 = load i32, ptr %r116
  %r118 = zext i32 %r117 to i64
  %r119 = getelementptr inbounds i8, ptr %r115, i64 24
  %r120 = load ptr, ptr %r119
  store i64 0, ptr %r121
  br label %f_c_18
f_c_18:
  %r123 = load i64, ptr %r121
  %r124 = icmp slt i64 %r123, %r118
  br i1 %r124, label %f_b_19, label %f_e_21
f_b_19:
  %r125 = getelementptr inbounds i64, ptr %r120, i64 %r123
  %r126 = load i64, ptr %r125
  %r127 = inttoptr i64 %r126 to ptr
  store ptr %r127, ptr %r122
  %r128 = load ptr, ptr %r8
  %r129 = load ptr, ptr %r122
  %r130 = getelementptr inbounds i8, ptr %r129, i64 24
  %r131 = load ptr, ptr %r130
  %r132 = load ptr, ptr %r122
  %r133 = getelementptr inbounds i8, ptr %r132, i64 40
  %r134 = load ptr, ptr %r133
  call void @bs_inc_rc(ptr %r134)
  %r135 = ptrtoint ptr %r134 to i64
  %r136 = call ptr @bs_map_set_mut(ptr %r128, ptr %r131, i64 %r135)
  store ptr %r136, ptr %r8
  br label %f_s_20
f_s_20:
  %r137 = add i64 %r123, 1
  store i64 %r137, ptr %r121
  br label %f_c_18
f_e_21:
  %r138 = load ptr, ptr %r40
  %r139 = getelementptr inbounds i8, ptr %r138, i64 56
  %r140 = load ptr, ptr %r139
  %r141 = getelementptr inbounds i8, ptr %r140, i64 12
  %r142 = load i32, ptr %r141
  %r143 = zext i32 %r142 to i64
  %r144 = getelementptr inbounds i8, ptr %r140, i64 24
  %r145 = load ptr, ptr %r144
  store i64 0, ptr %r146
  br label %f_c_22
f_c_22:
  %r148 = load i64, ptr %r146
  %r149 = icmp slt i64 %r148, %r143
  br i1 %r149, label %f_b_23, label %f_e_25
f_b_23:
  %r150 = getelementptr inbounds i64, ptr %r145, i64 %r148
  %r151 = load i64, ptr %r150
  %r152 = inttoptr i64 %r151 to ptr
  store ptr %r152, ptr %r147
  %r153 = call ptr @bs_list_alloc(i64 0)
  store ptr %r153, ptr %r154
  %r155 = load ptr, ptr %r147
  %r156 = getelementptr inbounds i8, ptr %r155, i64 40
  %r157 = load ptr, ptr %r156
  %r158 = getelementptr inbounds i8, ptr %r157, i64 12
  %r159 = load i32, ptr %r158
  %r160 = zext i32 %r159 to i64
  %r161 = getelementptr inbounds i8, ptr %r157, i64 24
  %r162 = load ptr, ptr %r161
  store i64 0, ptr %r163
  br label %f_c_26
f_c_26:
  %r165 = load i64, ptr %r163
  %r166 = icmp slt i64 %r165, %r160
  br i1 %r166, label %f_b_27, label %f_e_29
f_b_27:
  %r167 = getelementptr inbounds i64, ptr %r162, i64 %r165
  %r168 = load i64, ptr %r167
  %r169 = inttoptr i64 %r168 to ptr
  store ptr %r169, ptr %r164
  %r170 = load ptr, ptr %r154
  %r171 = load ptr, ptr %r164
  %r172 = getelementptr inbounds i8, ptr %r171, i64 16
  %r173 = load ptr, ptr %r172
  call void @bs_inc_rc(ptr %r173)
  %r174 = ptrtoint ptr %r173 to i64
  %r175 = call ptr @bs_list_push(ptr %r170, i64 %r174)
  store ptr %r175, ptr %r154
  %r176 = load ptr, ptr %r26
  %r177 = load ptr, ptr %r164
  %r178 = getelementptr inbounds i8, ptr %r177, i64 16
  %r179 = load ptr, ptr %r178
  %r180 = load ptr, ptr %r147
  %r181 = getelementptr inbounds i8, ptr %r180, i64 24
  %r182 = load ptr, ptr %r181
  call void @bs_inc_rc(ptr %r182)
  %r183 = ptrtoint ptr %r182 to i64
  %r184 = call ptr @bs_map_set(ptr %r176, ptr %r179, i64 %r183)
  %r185 = load ptr, ptr %r147
  %r186 = getelementptr inbounds i8, ptr %r185, i64 24
  %r187 = load ptr, ptr %r186
  %r188 = call ptr @bs_str_concat(ptr %r187, ptr @.str_42)
  %r189 = load ptr, ptr %r164
  %r190 = getelementptr inbounds i8, ptr %r189, i64 16
  %r191 = load ptr, ptr %r190
  %r192 = call ptr @bs_str_concat(ptr %r188, ptr %r191)
  %r193 = load ptr, ptr %r147
  %r194 = getelementptr inbounds i8, ptr %r193, i64 24
  %r195 = load ptr, ptr %r194
  call void @bs_inc_rc(ptr %r195)
  %r196 = ptrtoint ptr %r195 to i64
  %r197 = call ptr @bs_map_set(ptr %r184, ptr %r192, i64 %r196)
  store ptr %r197, ptr %r26
  br label %f_s_28
f_s_28:
  %r198 = add i64 %r165, 1
  store i64 %r198, ptr %r163
  br label %f_c_26
f_e_29:
  %r199 = load ptr, ptr %r28
  %r200 = load ptr, ptr %r147
  %r201 = getelementptr inbounds i8, ptr %r200, i64 24
  %r202 = load ptr, ptr %r201
  %r203 = load ptr, ptr %r154
  call void @bs_inc_rc(ptr %r203)
  %r204 = ptrtoint ptr %r203 to i64
  %r205 = call ptr @bs_map_set_mut(ptr %r199, ptr %r202, i64 %r204)
  store ptr %r205, ptr %r28
  %r206 = load ptr, ptr %r154
  call void @bs_dec_rc(ptr %r206)
  br label %f_s_24
f_s_24:
  %r207 = add i64 %r148, 1
  store i64 %r207, ptr %r146
  br label %f_c_22
f_e_25:
  %r208 = load ptr, ptr %r40
  %r209 = getelementptr inbounds i8, ptr %r208, i64 64
  %r210 = load ptr, ptr %r209
  %r211 = getelementptr inbounds i8, ptr %r210, i64 12
  %r212 = load i32, ptr %r211
  %r213 = zext i32 %r212 to i64
  %r214 = getelementptr inbounds i8, ptr %r210, i64 24
  %r215 = load ptr, ptr %r214
  store i64 0, ptr %r216
  br label %f_c_30
f_c_30:
  %r218 = load i64, ptr %r216
  %r219 = icmp slt i64 %r218, %r213
  br i1 %r219, label %f_b_31, label %f_e_33
f_b_31:
  %r220 = getelementptr inbounds i64, ptr %r215, i64 %r218
  %r221 = load i64, ptr %r220
  %r222 = inttoptr i64 %r221 to ptr
  store ptr %r222, ptr %r217
  %r223 = load ptr, ptr %r217
  %r224 = getelementptr inbounds i8, ptr %r223, i64 16
  %r225 = load i1, ptr %r224
  store i64 0, ptr %r226
  br i1 %r225, label %if_t_34, label %if_e_35
if_t_34:
  %r227 = load ptr, ptr %r30
  %r228 = load ptr, ptr %r217
  %r229 = getelementptr inbounds i8, ptr %r228, i64 24
  %r230 = load ptr, ptr %r229
  %r231 = load ptr, ptr %r217
  %r232 = getelementptr inbounds i8, ptr %r231, i64 40
  %r233 = load ptr, ptr %r232
  call void @bs_inc_rc(ptr %r233)
  %r234 = ptrtoint ptr %r233 to i64
  %r235 = call ptr @bs_map_set_mut(ptr %r227, ptr %r230, i64 %r234)
  store ptr %r235, ptr %r30
  %r236 = load ptr, ptr %r32
  %r237 = load ptr, ptr %r217
  %r238 = getelementptr inbounds i8, ptr %r237, i64 24
  %r239 = load ptr, ptr %r238
  %r240 = load ptr, ptr %r217
  %r241 = getelementptr inbounds i8, ptr %r240, i64 48
  %r242 = load ptr, ptr %r241
  call void @bs_inc_rc(ptr %r242)
  %r243 = ptrtoint ptr %r242 to i64
  %r244 = call ptr @bs_map_set_mut(ptr %r236, ptr %r239, i64 %r243)
  store ptr %r244, ptr %r32
  store i64 0, ptr %r226
  br label %if_x_36
if_e_35:
  br label %if_x_36
if_x_36:
  %r245 = load i64, ptr %r226
  br label %f_s_32
f_s_32:
  %r246 = add i64 %r218, 1
  store i64 %r246, ptr %r216
  br label %f_c_30
f_e_33:
  br label %f_s_3
f_s_3:
  %r247 = add i64 %r41, 1
  store i64 %r247, ptr %r39
  br label %f_c_1
f_e_4:
  %r248 = load ptr, ptr %r2
  %r249 = getelementptr inbounds i8, ptr %r248, i64 12
  %r250 = load i32, ptr %r249
  %r251 = zext i32 %r250 to i64
  %r252 = getelementptr inbounds i8, ptr %r248, i64 24
  %r253 = load ptr, ptr %r252
  store i64 0, ptr %r254
  br label %f_c_37
f_c_37:
  %r256 = load i64, ptr %r254
  %r257 = icmp slt i64 %r256, %r251
  br i1 %r257, label %f_b_38, label %f_e_40
f_b_38:
  %r258 = getelementptr inbounds i64, ptr %r253, i64 %r256
  %r259 = load i64, ptr %r258
  %r260 = inttoptr i64 %r259 to ptr
  store ptr %r260, ptr %r255
  %r261 = load ptr, ptr %r255
  %r262 = getelementptr inbounds i8, ptr %r261, i64 24
  %r263 = load i1, ptr %r262
  store i64 0, ptr %r264
  br i1 %r263, label %if_t_41, label %if_e_42
if_t_41:
  %r265 = load ptr, ptr %r255
  %r266 = getelementptr inbounds i8, ptr %r265, i64 40
  %r267 = load ptr, ptr %r266
  %r268 = getelementptr inbounds i8, ptr %r267, i64 12
  %r269 = load i32, ptr %r268
  %r270 = zext i32 %r269 to i64
  %r271 = getelementptr inbounds i8, ptr %r267, i64 24
  %r272 = load ptr, ptr %r271
  store i64 0, ptr %r273
  br label %f_c_44
f_c_44:
  %r275 = load i64, ptr %r273
  %r276 = icmp slt i64 %r275, %r270
  br i1 %r276, label %f_b_45, label %f_e_47
f_b_45:
  %r277 = getelementptr inbounds i64, ptr %r272, i64 %r275
  %r278 = load i64, ptr %r277
  %r279 = inttoptr i64 %r278 to ptr
  store ptr %r279, ptr %r274
  %r280 = load ptr, ptr %r6
  %r281 = load ptr, ptr %r274
  %r282 = getelementptr inbounds i8, ptr %r281, i64 16
  %r283 = load ptr, ptr %r282
  %r284 = call i8 @bs_map_has(ptr %r280, ptr %r283)
  %r285 = icmp ne i8 %r284, 0
  store i64 0, ptr %r286
  br i1 %r285, label %if_t_48, label %if_e_49
if_t_48:
  %r287 = load ptr, ptr %r4
  %r288 = load ptr, ptr %r255
  %r289 = getelementptr inbounds i8, ptr %r288, i64 16
  %r290 = load ptr, ptr %r289
  %r291 = call ptr @bs_str_concat(ptr @.str_191, ptr %r290)
  %r292 = call ptr @bs_str_concat(ptr %r291, ptr @.str_192)
  %r293 = load ptr, ptr %r274
  %r294 = getelementptr inbounds i8, ptr %r293, i64 16
  %r295 = load ptr, ptr %r294
  %r296 = call ptr @bs_str_concat(ptr %r292, ptr %r295)
  %r297 = call ptr @bs_str_concat(ptr %r296, ptr @.str_47)
  call void @bs_inc_rc(ptr %r297)
  %r298 = ptrtoint ptr %r297 to i64
  %r299 = call ptr @bs_list_push(ptr %r287, i64 %r298)
  store ptr %r299, ptr %r4
  store i64 0, ptr %r286
  br label %if_x_50
if_e_49:
  br label %if_x_50
if_x_50:
  %r300 = load i64, ptr %r286
  br label %f_s_46
f_s_46:
  %r301 = add i64 %r275, 1
  store i64 %r301, ptr %r273
  br label %f_c_44
f_e_47:
  store i64 0, ptr %r264
  br label %if_x_43
if_e_42:
  br label %if_x_43
if_x_43:
  %r302 = load i64, ptr %r264
  %r303 = load ptr, ptr %r30
  store ptr %r303, ptr %r304
  call void @bs_inc_rc(ptr %r303)
  %r305 = load ptr, ptr %r32
  store ptr %r305, ptr %r306
  call void @bs_inc_rc(ptr %r305)
  %r307 = load ptr, ptr %r255
  %r308 = getelementptr inbounds i8, ptr %r307, i64 64
  %r309 = load ptr, ptr %r308
  %r310 = getelementptr inbounds i8, ptr %r309, i64 12
  %r311 = load i32, ptr %r310
  %r312 = zext i32 %r311 to i64
  %r313 = getelementptr inbounds i8, ptr %r309, i64 24
  %r314 = load ptr, ptr %r313
  store i64 0, ptr %r315
  br label %f_c_51
f_c_51:
  %r317 = load i64, ptr %r315
  %r318 = icmp slt i64 %r317, %r312
  br i1 %r318, label %f_b_52, label %f_e_54
f_b_52:
  %r319 = getelementptr inbounds i64, ptr %r314, i64 %r317
  %r320 = load i64, ptr %r319
  %r321 = inttoptr i64 %r320 to ptr
  store ptr %r321, ptr %r316
  %r322 = load ptr, ptr %r304
  %r323 = load ptr, ptr %r316
  %r324 = getelementptr inbounds i8, ptr %r323, i64 24
  %r325 = load ptr, ptr %r324
  %r326 = load ptr, ptr %r316
  %r327 = getelementptr inbounds i8, ptr %r326, i64 40
  %r328 = load ptr, ptr %r327
  call void @bs_inc_rc(ptr %r328)
  %r329 = ptrtoint ptr %r328 to i64
  %r330 = call ptr @bs_map_set_mut(ptr %r322, ptr %r325, i64 %r329)
  store ptr %r330, ptr %r304
  %r331 = load ptr, ptr %r306
  %r332 = load ptr, ptr %r316
  %r333 = getelementptr inbounds i8, ptr %r332, i64 24
  %r334 = load ptr, ptr %r333
  %r335 = load ptr, ptr %r316
  %r336 = getelementptr inbounds i8, ptr %r335, i64 48
  %r337 = load ptr, ptr %r336
  call void @bs_inc_rc(ptr %r337)
  %r338 = ptrtoint ptr %r337 to i64
  %r339 = call ptr @bs_map_set_mut(ptr %r331, ptr %r334, i64 %r338)
  store ptr %r339, ptr %r306
  br label %f_s_53
f_s_53:
  %r340 = add i64 %r317, 1
  store i64 %r340, ptr %r315
  br label %f_c_51
f_e_54:
  %r341 = load ptr, ptr %r255
  %r342 = getelementptr inbounds i8, ptr %r341, i64 64
  %r343 = load ptr, ptr %r342
  %r344 = getelementptr inbounds i8, ptr %r343, i64 12
  %r345 = load i32, ptr %r344
  %r346 = zext i32 %r345 to i64
  %r347 = getelementptr inbounds i8, ptr %r343, i64 24
  %r348 = load ptr, ptr %r347
  store i64 0, ptr %r349
  br label %f_c_55
f_c_55:
  %r351 = load i64, ptr %r349
  %r352 = icmp slt i64 %r351, %r346
  br i1 %r352, label %f_b_56, label %f_e_58
f_b_56:
  %r353 = getelementptr inbounds i64, ptr %r348, i64 %r351
  %r354 = load i64, ptr %r353
  %r355 = inttoptr i64 %r354 to ptr
  store ptr %r355, ptr %r350
  %r356 = call ptr @bs_map_new()
  store ptr %r356, ptr %r357
  %r358 = load ptr, ptr %r350
  %r359 = getelementptr inbounds i8, ptr %r358, i64 40
  %r360 = load ptr, ptr %r359
  %r361 = getelementptr inbounds i8, ptr %r360, i64 12
  %r362 = load i32, ptr %r361
  %r363 = zext i32 %r362 to i64
  %r364 = getelementptr inbounds i8, ptr %r360, i64 24
  %r365 = load ptr, ptr %r364
  store i64 0, ptr %r366
  br label %f_c_59
f_c_59:
  %r368 = load i64, ptr %r366
  %r369 = icmp slt i64 %r368, %r363
  br i1 %r369, label %f_b_60, label %f_e_62
f_b_60:
  %r370 = getelementptr inbounds i64, ptr %r365, i64 %r368
  %r371 = load i64, ptr %r370
  %r372 = inttoptr i64 %r371 to ptr
  store ptr %r372, ptr %r367
  %r373 = load ptr, ptr %r357
  %r374 = load ptr, ptr %r367
  %r375 = getelementptr inbounds i8, ptr %r374, i64 16
  %r376 = load ptr, ptr %r375
  %r377 = load ptr, ptr %r367
  %r378 = getelementptr inbounds i8, ptr %r377, i64 24
  %r379 = load ptr, ptr %r378
  call void @bs_inc_rc(ptr %r379)
  %r380 = ptrtoint ptr %r379 to i64
  %r381 = call ptr @bs_map_set_mut(ptr %r373, ptr %r376, i64 %r380)
  store ptr %r381, ptr %r357
  br label %f_s_61
f_s_61:
  %r382 = add i64 %r368, 1
  store i64 %r382, ptr %r366
  br label %f_c_59
f_e_62:
  %r383 = call ptr @bs_alloc(i32 6, i32 13, i64 104)
  %r384 = load ptr, ptr %r255
  %r385 = getelementptr inbounds i8, ptr %r384, i64 16
  %r386 = load ptr, ptr %r385
  call void @bs_inc_rc(ptr %r386)
  %r387 = getelementptr inbounds i8, ptr %r383, i64 16
  store ptr %r386, ptr %r387
  %r388 = load ptr, ptr %r350
  %r389 = getelementptr inbounds i8, ptr %r388, i64 24
  %r390 = load ptr, ptr %r389
  call void @bs_inc_rc(ptr %r390)
  %r391 = getelementptr inbounds i8, ptr %r383, i64 24
  store ptr %r390, ptr %r391
  %r392 = load ptr, ptr %r255
  %r393 = getelementptr inbounds i8, ptr %r392, i64 24
  %r394 = load i1, ptr %r393
  %r395 = getelementptr inbounds i8, ptr %r383, i64 32
  store i1 %r394, ptr %r395
  %r396 = load ptr, ptr %r255
  %r397 = getelementptr inbounds i8, ptr %r396, i64 32
  %r398 = load ptr, ptr %r397
  call void @bs_inc_rc(ptr %r398)
  %r399 = getelementptr inbounds i8, ptr %r383, i64 40
  store ptr %r398, ptr %r399
  %r400 = load ptr, ptr %r350
  %r401 = getelementptr inbounds i8, ptr %r400, i64 48
  %r402 = load ptr, ptr %r401
  call void @bs_inc_rc(ptr %r402)
  %r403 = getelementptr inbounds i8, ptr %r383, i64 48
  store ptr %r402, ptr %r403
  %r404 = load ptr, ptr %r357
  call void @bs_inc_rc(ptr %r404)
  %r405 = getelementptr inbounds i8, ptr %r383, i64 56
  store ptr %r404, ptr %r405
  %r406 = call ptr @bs_map_new()
  call void @bs_inc_rc(ptr %r406)
  %r407 = getelementptr inbounds i8, ptr %r383, i64 64
  store ptr %r406, ptr %r407
  %r408 = load ptr, ptr %r304
  call void @bs_inc_rc(ptr %r408)
  %r409 = getelementptr inbounds i8, ptr %r383, i64 72
  store ptr %r408, ptr %r409
  %r410 = load ptr, ptr %r306
  call void @bs_inc_rc(ptr %r410)
  %r411 = getelementptr inbounds i8, ptr %r383, i64 80
  store ptr %r410, ptr %r411
  %r412 = load ptr, ptr %r8
  call void @bs_inc_rc(ptr %r412)
  %r413 = getelementptr inbounds i8, ptr %r383, i64 88
  store ptr %r412, ptr %r413
  %r414 = load ptr, ptr %r26
  call void @bs_inc_rc(ptr %r414)
  %r415 = getelementptr inbounds i8, ptr %r383, i64 96
  store ptr %r414, ptr %r415
  %r416 = load ptr, ptr %r28
  call void @bs_inc_rc(ptr %r416)
  %r417 = getelementptr inbounds i8, ptr %r383, i64 104
  store ptr %r416, ptr %r417
  %r418 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r418)
  %r419 = getelementptr inbounds i8, ptr %r383, i64 112
  store ptr %r418, ptr %r419
  store ptr %r383, ptr %r420
  %r421 = load ptr, ptr %r420
  %r422 = load ptr, ptr %r350
  %r423 = getelementptr inbounds i8, ptr %r422, i64 56
  %r424 = load ptr, ptr %r423
  %r425 = call ptr @bs_fn_core_check_bs_check_block(ptr %r421, ptr %r424)
  store ptr %r425, ptr %r426
  %r427 = load ptr, ptr %r426
  %r428 = getelementptr inbounds i8, ptr %r427, i64 16
  %r429 = load ptr, ptr %r428
  %r430 = getelementptr inbounds i8, ptr %r429, i64 112
  %r431 = load ptr, ptr %r430
  call void @bs_inc_rc(ptr %r431)
  store ptr %r431, ptr %r4
  %r432 = load ptr, ptr %r426
  call void @bs_dec_rc(ptr %r432)
  %r433 = load ptr, ptr %r420
  call void @bs_dec_rc(ptr %r433)
  %r434 = load ptr, ptr %r357
  call void @bs_dec_rc(ptr %r434)
  br label %f_s_57
f_s_57:
  %r435 = add i64 %r351, 1
  store i64 %r435, ptr %r349
  br label %f_c_55
f_e_58:
  %r436 = load ptr, ptr %r306
  call void @bs_dec_rc(ptr %r436)
  %r437 = load ptr, ptr %r304
  call void @bs_dec_rc(ptr %r437)
  br label %f_s_39
f_s_39:
  %r438 = add i64 %r256, 1
  store i64 %r438, ptr %r254
  br label %f_c_37
f_e_40:
  %r439 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r439)
  %r440 = load ptr, ptr %r32
  %r441 = icmp ne ptr %r440, %r439
  br i1 %r441, label %arc_d_63, label %arc_s_64
arc_d_63:
  call void @bs_dec_rc(ptr %r440)
  br label %arc_s_64
arc_s_64:
  %r442 = load ptr, ptr %r30
  %r443 = icmp ne ptr %r442, %r439
  br i1 %r443, label %arc_d_65, label %arc_s_66
arc_d_65:
  call void @bs_dec_rc(ptr %r442)
  br label %arc_s_66
arc_s_66:
  %r444 = load ptr, ptr %r28
  %r445 = icmp ne ptr %r444, %r439
  br i1 %r445, label %arc_d_67, label %arc_s_68
arc_d_67:
  call void @bs_dec_rc(ptr %r444)
  br label %arc_s_68
arc_s_68:
  %r446 = load ptr, ptr %r26
  %r447 = icmp ne ptr %r446, %r439
  br i1 %r447, label %arc_d_69, label %arc_s_70
arc_d_69:
  call void @bs_dec_rc(ptr %r446)
  br label %arc_s_70
arc_s_70:
  %r448 = load ptr, ptr %r8
  %r449 = icmp ne ptr %r448, %r439
  br i1 %r449, label %arc_d_71, label %arc_s_72
arc_d_71:
  call void @bs_dec_rc(ptr %r448)
  br label %arc_s_72
arc_s_72:
  %r450 = load ptr, ptr %r6
  %r451 = icmp ne ptr %r450, %r439
  br i1 %r451, label %arc_d_73, label %arc_s_74
arc_d_73:
  call void @bs_dec_rc(ptr %r450)
  br label %arc_s_74
arc_s_74:
  %r452 = load ptr, ptr %r4
  %r453 = icmp ne ptr %r452, %r439
  br i1 %r453, label %arc_d_75, label %arc_s_76
arc_d_75:
  call void @bs_dec_rc(ptr %r452)
  br label %arc_s_76
arc_s_76:
  ret ptr %r439
}

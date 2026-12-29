; Brainstorm self-hosted LLVM IR
declare ptr @bs_alloc(i32, i32, i64)
declare void @bs_inc_rc(ptr)
declare void @bs_dec_rc(ptr)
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
declare i64 @bs_str_last_index_of(ptr, ptr)
declare ptr @bs_str_split(ptr, ptr)
declare ptr @bs_str_lines(ptr)
declare ptr @bs_str_to_int(ptr)
declare ptr @bs_int_to_str(i64)
declare ptr @bs_bool_to_str(i8)
declare ptr @bs_float_to_str(double)
declare ptr @bs_bytes_from_str(ptr)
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
declare i64 @bs_simd_dot_i64(ptr, ptr, i64, i64, i64)
declare i64 @bs_simd_dot_i8(ptr, ptr, i64, i64, i64)
declare i64 @bs_simd_sad_u8(ptr, ptr, i64, i64, i64)
declare void @bs_simd_add_i64(ptr, ptr, ptr, i64)
declare i64 @bs_par_num_cpus()
declare ptr @bs_par_map_int(ptr, ptr)
declare ptr @bs_intmap_new()
declare ptr @bs_intmap_set(ptr, i64, i64)
declare ptr @bs_intmap_get(ptr, i64)
declare i8 @bs_intmap_has(ptr, i64)
declare ptr @bs_intmap_remove(ptr, i64)
declare i64 @bs_intmap_len(ptr)
declare ptr @bs_intmap_keys(ptr)
declare ptr @bs_map_new()
declare ptr @bs_map_set(ptr, ptr, i64)
declare ptr @bs_map_remove(ptr, ptr)
declare ptr @bs_map_get(ptr, ptr)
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
declare ptr @bs_proc_exec(ptr, ptr)
declare ptr @bs_http_get(ptr)
declare ptr @bs_http_post_json(ptr, ptr)
declare ptr @bs_http_request_hdrs(ptr, ptr, ptr, ptr)
declare ptr @bs_sha256(ptr)
declare ptr @bs_crypto_hmac_sha256(ptr, ptr)
declare ptr @bs_crypto_random_hex(i64)
declare double @bs_simd_dot_f64(ptr, ptr, i64, i64, i64)
declare double @bs_simd_l2_f64(ptr, ptr, i64, i64, i64)
declare ptr @bs_net_listen(i64)
declare ptr @bs_net_listen_addr(ptr, i64)
declare ptr @bs_net_accept(i64)
declare ptr @bs_net_read(i64, i64)
declare ptr @bs_net_write(i64, ptr)
declare void @bs_net_close(i64)
declare void @bs_todo(ptr)
declare double @llvm.sqrt.f64(double)
declare double @llvm.fabs.f64(double)
declare double @llvm.log.f64(double)
declare double @llvm.log2.f64(double)
declare double @llvm.exp.f64(double)
declare ptr @bs_fn_boundaries_main_bs_join_path(ptr, ptr)
declare ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr, ptr)
declare i64 @bs_main()
declare ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr)
declare ptr @bs_fn_core_bsc_index_bs_search_index_bsc(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_compress(ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_decompress(ptr)
declare ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr)
declare ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr)
declare ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr, ptr, ptr)
declare i1 @bs_fn_core_editor_bs_is_ident_byte(i64)
declare ptr @bs_fn_core_editor_bs_extract_symbol_source(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_put(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_rm(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_rename_in_source(ptr, ptr, ptr)
declare i1 @bs_fn_core_editor_bs_src_contains_ident(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_mod_path_from_rel(ptr)
declare ptr @bs_fn_core_editor_bs_auto_imports_for(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_parse_apply_ops(ptr)
declare ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr)
declare ptr @bs_fn_core_editor_bs_materialize_map_file(ptr)
declare ptr @bs_fn_core_editor_bs_show_symbol_report(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_impact_symbol_report(ptr, ptr)
declare i64 @bs_fn_core_editor_bs_count_callers(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_format_bs_source(ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_toml(ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_core_bs()
declare ptr @bs_fn_core_editor_bs_scaffold_main_bs()
declare ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr, ptr)
declare i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr)
declare ptr @bs_fn_core_graph_bs_render_module_map(ptr)
declare ptr @bs_fn_core_graph_bs_render_project_map(ptr)
declare ptr @bs_fn_core_lexer_bs_tokenize(ptr)
declare i64 @bs_fn_core_lexer_bs_count_tokens(ptr)
declare ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr, ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_policy_ll(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_runtime_decls()
declare ptr @bs_fn_core_manifest_bs_parse_manifest(ptr)
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)
declare ptr @bs_fn_core_parser_bs_parse_module_summary(ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_extract_examples(ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr, ptr, i1)
declare ptr @bs_fn_core_tokens_bs_keyword_kind(ptr)

@.str_1 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" (did you mean `\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"`?)\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Any\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Unit\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"()\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"List<\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"List<Any>\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Map<\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"Option<\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"Result<\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c">\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c",\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"Fs\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Cli\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Env\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Clock\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Http\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Proc\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Net\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"int\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"float\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"bool\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"str\00" }, align 8
@.str_25 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Json\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Math\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"Crypto\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Map\00" }, align 8
@.str_29 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Bytes\00" }, align 8
@.str_30 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"IntBuf\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"FloatBuf\00" }, align 8
@.str_32 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"todo\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"!\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"==\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"!=\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"<\00" }, align 8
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
@.str_54 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0304 \00" }, align 8
@.str_55 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c": uses capability `\00" }, align 8
@.str_56 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"` without `boundary allow { \00" }, align 8
@.str_57 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c" }`\00" }, align 8
@.str_58 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"read_text\00" }, align 8
@.str_59 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"Result<str, str>\00" }, align 8
@.str_60 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"list_dir\00" }, align 8
@.str_61 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"Result<List<str>, str>\00" }, align 8
@.str_62 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"exists\00" }, align 8
@.str_63 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"is_dir\00" }, align 8
@.str_64 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"arg\00" }, align 8
@.str_65 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option<str>\00" }, align 8
@.str_66 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"args\00" }, align 8
@.str_67 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"List<str>\00" }, align 8
@.str_68 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"read_stdin\00" }, align 8
@.str_69 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"get\00" }, align 8
@.str_70 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"now_unix\00" }, align 8
@.str_71 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"now_ms\00" }, align 8
@.str_72 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"exec\00" }, align 8
@.str_73 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"sha256\00" }, align 8
@.str_74 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"hmac_sha256\00" }, align 8
@.str_75 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"random_hex\00" }, align 8
@.str_76 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"listen\00" }, align 8
@.str_77 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"listen_addr\00" }, align 8
@.str_78 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"accept\00" }, align 8
@.str_79 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"Result<int, str>\00" }, align 8
@.str_80 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"read\00" }, align 8
@.str_81 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"write\00" }, align 8
@.str_82 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"Result<Unit, str>\00" }, align 8
@.str_83 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"close\00" }, align 8
@.str_84 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"append_text\00" }, align 8
@.str_85 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Simd\00" }, align 8
@.str_86 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"dot_f64\00" }, align 8
@.str_87 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"l2_f64\00" }, align 8
@.str_88 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"escape\00" }, align 8
@.str_89 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"is_valid\00" }, align 8
@.str_90 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"get_str\00" }, align 8
@.str_91 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"get_int\00" }, align 8
@.str_92 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option<int>\00" }, align 8
@.str_93 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"get_bool\00" }, align 8
@.str_94 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"Option<bool>\00" }, align 8
@.str_95 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"get_list\00" }, align 8
@.str_96 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"Option<List<str>>\00" }, align 8
@.str_97 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"new\00" }, align 8
@.str_98 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Map<str, Any>\00" }, align 8
@.str_99 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"IntMap\00" }, align 8
@.str_100 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Par\00" }, align 8
@.str_101 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"map_int\00" }, align 8
@.str_102 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"List<int>\00" }, align 8
@.str_103 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"ByteBuf\00" }, align 8
@.str_104 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"num_cpus\00" }, align 8
@.str_105 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"dot_i64\00" }, align 8
@.str_106 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"dot_i8\00" }, align 8
@.str_107 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"sad_u8\00" }, align 8
@.str_108 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"add_i64\00" }, align 8
@.str_109 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"read_bytes\00" }, align 8
@.str_110 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"Result<Bytes, str>\00" }, align 8
@.str_111 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"len\00" }, align 8
@.str_112 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"byte_at\00" }, align 8
@.str_113 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"read_i32\00" }, align 8
@.str_114 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"index_of\00" }, align 8
@.str_115 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"last_index_of\00" }, align 8
@.str_116 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"keys\00" }, align 8
@.str_117 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"set\00" }, align 8
@.str_118 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"write_i32\00" }, align 8
@.str_119 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"push_bytes\00" }, align 8
@.str_120 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_bytes\00" }, align 8
@.str_121 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"slice\00" }, align 8
@.str_122 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"append\00" }, align 8
@.str_123 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"to_list\00" }, align 8
@.str_124 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"push\00" }, align 8
@.str_125 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"trim\00" }, align 8
@.str_126 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_upper\00" }, align 8
@.str_127 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_lower\00" }, align 8
@.str_128 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"replace\00" }, align 8
@.str_129 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"join\00" }, align 8
@.str_130 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"to_str\00" }, align 8
@.str_131 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"contains\00" }, align 8
@.str_132 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"starts_with\00" }, align 8
@.str_133 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"ends_with\00" }, align 8
@.str_134 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"has\00" }, align 8
@.str_135 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"split\00" }, align 8
@.str_136 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"lines\00" }, align 8
@.str_137 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"remove\00" }, align 8
@.str_138 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"filter\00" }, align 8
@.str_139 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"map\00" }, align 8
@.str_140 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0202 \00" }, align 8
@.str_141 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c": `\00" }, align 8
@.str_142 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"` expects \00" }, align 8
@.str_143 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" arg(s), got \00" }, align 8
@.str_144 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0203 \00" }, align 8
@.str_145 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c": arg `\00" }, align 8
@.str_146 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"` of `\00" }, align 8
@.str_147 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"` expects `\00" }, align 8
@.str_148 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"`, got `\00" }, align 8
@.str_149 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0201 \00" }, align 8
@.str_150 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c": unknown function `\00" }, align 8
@.str_151 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0205 \00" }, align 8
@.str_152 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c": `let \00" }, align 8
@.str_153 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c": \00" }, align 8
@.str_154 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"` got `\00" }, align 8
@.str_155 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"1\00" }, align 8
@.str_156 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0207 \00" }, align 8
@.str_157 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c": cannot assign to immutable variable `\00" }, align 8
@.str_158 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"` (use `let mut \00" }, align 8
@.str_159 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"`)\00" }, align 8
@.str_160 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0204 \00" }, align 8
@.str_161 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c": return expects `\00" }, align 8
@.str_162 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Some\00" }, align 8
@.str_163 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option<Any>\00" }, align 8
@.str_164 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"None\00" }, align 8
@.str_165 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"Ok\00" }, align 8
@.str_166 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"Result<Any, Any>\00" }, align 8
@.str_167 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Err\00" }, align 8
@.str_168 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option.Some\00" }, align 8
@.str_169 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option.None\00" }, align 8
@.str_170 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Result.Ok\00" }, align 8
@.str_171 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"Result.Err\00" }, align 8
@.str_172 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".bs\00" }, align 8
@.str_173 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"/\00" }, align 8
@.str_174 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"core/\00" }, align 8
@.str_175 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0301 \00" }, align 8
@.str_176 = private constant { i64, i32, i32, [52 x i8] } { i64 -1, i32 1, i32 51, [52 x i8] c": core/ module cannot declare boundary capabilities\00" }, align 8
@.str_177 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0303 \00" }, align 8
@.str_178 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c": capability `\00" }, align 8
@.str_179 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"` not allowed by brainstorm.toml\00" }, align 8
@.str_180 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"E0302 \00" }, align 8
@.str_181 = private constant { i64, i32, i32, [46 x i8] } { i64 -1, i32 1, i32 45, [46 x i8] c": pure module cannot import boundary module `\00" }, align 8

define ptr @bs_fn_core_check_bs_suggest_similar(ptr %arg_needle, ptr %arg_candidates) {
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

define i1 @bs_fn_core_check_bs_types_compatible(ptr %arg_expected, ptr %arg_actual) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r4 = alloca i1
  %r5 = alloca i1
  %r21 = alloca i64
  %r28 = alloca i64
  %r31 = alloca i1
  %r39 = alloca i64
  %r42 = alloca i1
  %r50 = alloca i64
  %r53 = alloca i1
  %r61 = alloca i64
  %r64 = alloca i1
  %r72 = alloca i64
  %r75 = alloca i1
  %r83 = alloca i64
  %r86 = alloca i1
  %r94 = alloca i64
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
  %r14 = call i8 @bs_str_eq(ptr %r13, ptr @.str_4)
  %r15 = icmp ne i8 %r14, 0
  store i1 %r15, ptr %r4
  br label %sc_end_4
sc_end_4:
  %r16 = load i1, ptr %r4
  store i1 %r16, ptr %r3
  br i1 %r16, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r17 = load ptr, ptr %r2
  %r18 = call i8 @bs_str_eq(ptr %r17, ptr @.str_4)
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
  %r24 = load ptr, ptr %r1
  %r25 = load ptr, ptr %r2
  %r26 = call i8 @bs_str_eq(ptr %r24, ptr %r25)
  %r27 = icmp ne i8 %r26, 0
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_10, label %if_e_11
if_t_10:
  ret i1 true
if_e_11:
  br label %if_x_12
if_x_12:
  %r29 = load i64, ptr %r28
  %r30 = icmp ne i64 %r29, 0
  %r32 = load ptr, ptr %r1
  %r33 = call i8 @bs_str_eq(ptr %r32, ptr @.str_5)
  %r34 = icmp ne i8 %r33, 0
  store i1 %r34, ptr %r31
  br i1 %r34, label %sc_rhs_13, label %sc_end_14
sc_rhs_13:
  %r35 = load ptr, ptr %r2
  %r36 = call i8 @bs_str_eq(ptr %r35, ptr @.str_6)
  %r37 = icmp ne i8 %r36, 0
  store i1 %r37, ptr %r31
  br label %sc_end_14
sc_end_14:
  %r38 = load i1, ptr %r31
  store i64 0, ptr %r39
  br i1 %r38, label %if_t_15, label %if_e_16
if_t_15:
  ret i1 true
if_e_16:
  br label %if_x_17
if_x_17:
  %r40 = load i64, ptr %r39
  %r41 = icmp ne i64 %r40, 0
  %r43 = load ptr, ptr %r1
  %r44 = call i8 @bs_str_eq(ptr %r43, ptr @.str_6)
  %r45 = icmp ne i8 %r44, 0
  store i1 %r45, ptr %r42
  br i1 %r45, label %sc_rhs_18, label %sc_end_19
sc_rhs_18:
  %r46 = load ptr, ptr %r2
  %r47 = call i8 @bs_str_eq(ptr %r46, ptr @.str_5)
  %r48 = icmp ne i8 %r47, 0
  store i1 %r48, ptr %r42
  br label %sc_end_19
sc_end_19:
  %r49 = load i1, ptr %r42
  store i64 0, ptr %r50
  br i1 %r49, label %if_t_20, label %if_e_21
if_t_20:
  ret i1 true
if_e_21:
  br label %if_x_22
if_x_22:
  %r51 = load i64, ptr %r50
  %r52 = icmp ne i64 %r51, 0
  %r54 = load ptr, ptr %r1
  %r55 = call i8 @bs_str_starts_with(ptr %r54, ptr @.str_7)
  %r56 = icmp ne i8 %r55, 0
  store i1 %r56, ptr %r53
  br i1 %r56, label %sc_rhs_23, label %sc_end_24
sc_rhs_23:
  %r57 = load ptr, ptr %r2
  %r58 = call i8 @bs_str_eq(ptr %r57, ptr @.str_8)
  %r59 = icmp ne i8 %r58, 0
  store i1 %r59, ptr %r53
  br label %sc_end_24
sc_end_24:
  %r60 = load i1, ptr %r53
  store i64 0, ptr %r61
  br i1 %r60, label %if_t_25, label %if_e_26
if_t_25:
  ret i1 true
if_e_26:
  br label %if_x_27
if_x_27:
  %r62 = load i64, ptr %r61
  %r63 = icmp ne i64 %r62, 0
  %r65 = load ptr, ptr %r1
  %r66 = call i8 @bs_str_starts_with(ptr %r65, ptr @.str_9)
  %r67 = icmp ne i8 %r66, 0
  store i1 %r67, ptr %r64
  br i1 %r67, label %sc_rhs_28, label %sc_end_29
sc_rhs_28:
  %r68 = load ptr, ptr %r2
  %r69 = call i8 @bs_str_starts_with(ptr %r68, ptr @.str_9)
  %r70 = icmp ne i8 %r69, 0
  store i1 %r70, ptr %r64
  br label %sc_end_29
sc_end_29:
  %r71 = load i1, ptr %r64
  store i64 0, ptr %r72
  br i1 %r71, label %if_t_30, label %if_e_31
if_t_30:
  ret i1 true
if_e_31:
  br label %if_x_32
if_x_32:
  %r73 = load i64, ptr %r72
  %r74 = icmp ne i64 %r73, 0
  %r76 = load ptr, ptr %r1
  %r77 = call i8 @bs_str_starts_with(ptr %r76, ptr @.str_10)
  %r78 = icmp ne i8 %r77, 0
  store i1 %r78, ptr %r75
  br i1 %r78, label %sc_rhs_33, label %sc_end_34
sc_rhs_33:
  %r79 = load ptr, ptr %r2
  %r80 = call i8 @bs_str_starts_with(ptr %r79, ptr @.str_10)
  %r81 = icmp ne i8 %r80, 0
  store i1 %r81, ptr %r75
  br label %sc_end_34
sc_end_34:
  %r82 = load i1, ptr %r75
  store i64 0, ptr %r83
  br i1 %r82, label %if_t_35, label %if_e_36
if_t_35:
  ret i1 true
if_e_36:
  br label %if_x_37
if_x_37:
  %r84 = load i64, ptr %r83
  %r85 = icmp ne i64 %r84, 0
  %r87 = load ptr, ptr %r1
  %r88 = call i8 @bs_str_starts_with(ptr %r87, ptr @.str_11)
  %r89 = icmp ne i8 %r88, 0
  store i1 %r89, ptr %r86
  br i1 %r89, label %sc_rhs_38, label %sc_end_39
sc_rhs_38:
  %r90 = load ptr, ptr %r2
  %r91 = call i8 @bs_str_starts_with(ptr %r90, ptr @.str_11)
  %r92 = icmp ne i8 %r91, 0
  store i1 %r92, ptr %r86
  br label %sc_end_39
sc_end_39:
  %r93 = load i1, ptr %r86
  store i64 0, ptr %r94
  br i1 %r93, label %if_t_40, label %if_e_41
if_t_40:
  ret i1 true
if_e_41:
  br label %if_x_42
if_x_42:
  %r95 = load i64, ptr %r94
  %r96 = icmp ne i64 %r95, 0
  ret i1 false
}

define ptr @bs_fn_core_check_bs_list_elem_ty(ptr %arg_ty) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i1
  %r10 = alloca i64
  store ptr %arg_ty, ptr %r1
  %r3 = load ptr, ptr %r1
  %r4 = call i8 @bs_str_starts_with(ptr %r3, ptr @.str_7)
  %r5 = icmp ne i8 %r4, 0
  store i1 %r5, ptr %r2
  br i1 %r5, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r6 = load ptr, ptr %r1
  %r7 = call i8 @bs_str_ends_with(ptr %r6, ptr @.str_12)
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
  ret ptr @.str_4
}

define ptr @bs_fn_core_check_bs_opt_res_inner(ptr %arg_ty) {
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
  %r4 = call i8 @bs_str_starts_with(ptr %r3, ptr @.str_10)
  %r5 = icmp ne i8 %r4, 0
  store i1 %r5, ptr %r2
  br i1 %r5, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r6 = load ptr, ptr %r1
  %r7 = call i8 @bs_str_ends_with(ptr %r6, ptr @.str_12)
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
  %r22 = call i8 @bs_str_starts_with(ptr %r21, ptr @.str_11)
  %r23 = icmp ne i8 %r22, 0
  store i1 %r23, ptr %r20
  br i1 %r23, label %sc_rhs_6, label %sc_end_7
sc_rhs_6:
  %r24 = load ptr, ptr %r1
  %r25 = call i8 @bs_str_ends_with(ptr %r24, ptr @.str_12)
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
  %r38 = call ptr @bs_str_split(ptr %r37, ptr @.str_13)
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
  ret ptr @.str_4
}

define i1 @bs_fn_core_check_bs_is_capability_ns(ptr %arg_ns) {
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
  %r9 = call i8 @bs_str_eq(ptr %r8, ptr @.str_14)
  %r10 = icmp ne i8 %r9, 0
  store i1 %r10, ptr %r7
  br i1 %r10, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r11 = load ptr, ptr %r1
  %r12 = call i8 @bs_str_eq(ptr %r11, ptr @.str_15)
  %r13 = icmp ne i8 %r12, 0
  store i1 %r13, ptr %r7
  br label %sc_end_2
sc_end_2:
  %r14 = load i1, ptr %r7
  store i1 %r14, ptr %r6
  br i1 %r14, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r15 = load ptr, ptr %r1
  %r16 = call i8 @bs_str_eq(ptr %r15, ptr @.str_16)
  %r17 = icmp ne i8 %r16, 0
  store i1 %r17, ptr %r6
  br label %sc_end_4
sc_end_4:
  %r18 = load i1, ptr %r6
  store i1 %r18, ptr %r5
  br i1 %r18, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r19 = load ptr, ptr %r1
  %r20 = call i8 @bs_str_eq(ptr %r19, ptr @.str_17)
  %r21 = icmp ne i8 %r20, 0
  store i1 %r21, ptr %r5
  br label %sc_end_6
sc_end_6:
  %r22 = load i1, ptr %r5
  store i1 %r22, ptr %r4
  br i1 %r22, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r23 = load ptr, ptr %r1
  %r24 = call i8 @bs_str_eq(ptr %r23, ptr @.str_18)
  %r25 = icmp ne i8 %r24, 0
  store i1 %r25, ptr %r4
  br label %sc_end_8
sc_end_8:
  %r26 = load i1, ptr %r4
  store i1 %r26, ptr %r3
  br i1 %r26, label %sc_end_10, label %sc_rhs_9
sc_rhs_9:
  %r27 = load ptr, ptr %r1
  %r28 = call i8 @bs_str_eq(ptr %r27, ptr @.str_19)
  %r29 = icmp ne i8 %r28, 0
  store i1 %r29, ptr %r3
  br label %sc_end_10
sc_end_10:
  %r30 = load i1, ptr %r3
  store i1 %r30, ptr %r2
  br i1 %r30, label %sc_end_12, label %sc_rhs_11
sc_rhs_11:
  %r31 = load ptr, ptr %r1
  %r32 = call i8 @bs_str_eq(ptr %r31, ptr @.str_20)
  %r33 = icmp ne i8 %r32, 0
  store i1 %r33, ptr %r2
  br label %sc_end_12
sc_end_12:
  %r34 = load i1, ptr %r2
  ret i1 %r34
}

define i1 @bs_fn_core_check_bs_has_cap(ptr %arg_caps, ptr %arg_cap) {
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

define ptr @bs_fn_core_check_bs_push_diag(ptr %arg_ctx, ptr %arg_msg) {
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
  ret ptr %r4
}

define ptr @bs_fn_core_check_bs_check_expr(ptr %arg_ctx, ptr %arg_e) {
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
  %r652 = alloca i64
  %r676 = alloca ptr
  %r680 = alloca ptr
  %r684 = alloca ptr
  %r686 = alloca i64
  %r693 = alloca i64
  %r694 = alloca ptr
  %r703 = alloca ptr
  %r717 = alloca i64
  %r724 = alloca ptr
  %r761 = alloca ptr
  %r767 = alloca ptr
  %r769 = alloca ptr
  %r776 = alloca i64
  %r777 = alloca ptr
  %r796 = alloca i64
  %r797 = alloca ptr
  %r803 = alloca i1
  %r810 = alloca i64
  %r811 = alloca ptr
  %r821 = alloca i64
  %r827 = alloca i64
  %r831 = alloca ptr
  %r873 = alloca ptr
  %r877 = alloca ptr
  %r881 = alloca ptr
  %r883 = alloca i64
  %r887 = alloca ptr
  %r897 = alloca i64
  %r898 = alloca ptr
  %r907 = alloca ptr
  %r921 = alloca i64
  %r932 = alloca ptr
  %r938 = alloca ptr
  %r940 = alloca ptr
  %r947 = alloca i64
  %r948 = alloca ptr
  %r967 = alloca i64
  %r968 = alloca ptr
  %r974 = alloca i1
  %r981 = alloca i64
  %r982 = alloca ptr
  %r992 = alloca i64
  %r998 = alloca i64
  %r1002 = alloca ptr
  %r1049 = alloca ptr
  %r1053 = alloca ptr
  %r1055 = alloca i64
  %r1059 = alloca ptr
  %r1065 = alloca ptr
  %r1070 = alloca ptr
  %r1074 = alloca i64
  %r1083 = alloca ptr
  %r1108 = alloca ptr
  %r1110 = alloca i64
  %r1114 = alloca ptr
  %r1136 = alloca ptr
  %r1140 = alloca ptr
  %r1142 = alloca i64
  %r1146 = alloca ptr
  %r1151 = alloca i64
  %r1157 = alloca ptr
  %r1159 = alloca i64
  %r1166 = alloca i64
  %r1178 = alloca ptr
  %r1203 = alloca ptr
  %r1207 = alloca ptr
  %r1209 = alloca i64
  %r1216 = alloca ptr
  %r1223 = alloca i64
  %r1224 = alloca ptr
  %r1262 = alloca ptr
  %r1266 = alloca ptr
  %r1268 = alloca i64
  %r1272 = alloca ptr
  %r1285 = alloca ptr
  %r1311 = alloca ptr
  %r1315 = alloca ptr
  %r1327 = alloca ptr
  %r1331 = alloca ptr
  %r1335 = alloca ptr
  %r1337 = alloca i64
  %r1341 = alloca ptr
  %r1347 = alloca ptr
  %r1353 = alloca ptr
  %r1354 = alloca i1
  %r1366 = alloca i64
  %r1377 = alloca ptr
  %r1402 = alloca ptr
  %r1406 = alloca ptr
  %r1410 = alloca ptr
  %r1412 = alloca i64
  %r1416 = alloca ptr
  %r1428 = alloca i64
  %r1439 = alloca ptr
  %r1445 = alloca ptr
  %r1446 = alloca i1
  %r1453 = alloca i64
  %r1454 = alloca ptr
  %r1462 = alloca ptr
  %r1466 = alloca i64
  %r1473 = alloca i64
  %r1480 = alloca i64
  %r1481 = alloca ptr
  %r1487 = alloca i1
  %r1494 = alloca i64
  %r1495 = alloca ptr
  %r1503 = alloca ptr
  %r1504 = alloca i1
  %r1505 = alloca i1
  %r1506 = alloca i1
  %r1538 = alloca i64
  %r1545 = alloca i64
  %r1576 = alloca ptr
  %r1577 = alloca i64
  %r1593 = alloca ptr
  %r1597 = alloca i1
  %r1606 = alloca i64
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
  call void @bs_inc_rc(ptr @.str_21)
  %r16 = getelementptr inbounds i8, ptr %r13, i64 24
  store ptr @.str_21, ptr %r16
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
  call void @bs_inc_rc(ptr @.str_22)
  %r28 = getelementptr inbounds i8, ptr %r25, i64 24
  store ptr @.str_22, ptr %r28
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
  call void @bs_inc_rc(ptr @.str_23)
  %r40 = getelementptr inbounds i8, ptr %r37, i64 24
  store ptr @.str_23, ptr %r40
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
  call void @bs_inc_rc(ptr @.str_24)
  %r52 = getelementptr inbounds i8, ptr %r49, i64 24
  store ptr @.str_24, ptr %r52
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
  call void @bs_inc_rc(ptr @.str_5)
  %r60 = getelementptr inbounds i8, ptr %r57, i64 24
  store ptr @.str_5, ptr %r60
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
  store ptr @.str_4, ptr %r88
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
  store ptr @.str_4, ptr %r116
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
  call void @bs_inc_rc(ptr @.str_4)
  %r136 = getelementptr inbounds i8, ptr %r133, i64 24
  store ptr @.str_4, ptr %r136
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
  %r152 = call i8 @bs_str_eq(ptr %r151, ptr @.str_25)
  %r153 = icmp ne i8 %r152, 0
  store i1 %r153, ptr %r148
  br label %sc_end_39
sc_end_39:
  %r154 = load i1, ptr %r148
  store i1 %r154, ptr %r147
  br i1 %r154, label %sc_end_41, label %sc_rhs_40
sc_rhs_40:
  %r155 = load ptr, ptr %r67
  %r156 = call i8 @bs_str_eq(ptr %r155, ptr @.str_26)
  %r157 = icmp ne i8 %r156, 0
  store i1 %r157, ptr %r147
  br label %sc_end_41
sc_end_41:
  %r158 = load i1, ptr %r147
  store i1 %r158, ptr %r146
  br i1 %r158, label %sc_end_43, label %sc_rhs_42
sc_rhs_42:
  %r159 = load ptr, ptr %r67
  %r160 = call i8 @bs_str_eq(ptr %r159, ptr @.str_27)
  %r161 = icmp ne i8 %r160, 0
  store i1 %r161, ptr %r146
  br label %sc_end_43
sc_end_43:
  %r162 = load i1, ptr %r146
  store i1 %r162, ptr %r145
  br i1 %r162, label %sc_end_45, label %sc_rhs_44
sc_rhs_44:
  %r163 = load ptr, ptr %r67
  %r164 = call i8 @bs_str_eq(ptr %r163, ptr @.str_28)
  %r165 = icmp ne i8 %r164, 0
  store i1 %r165, ptr %r145
  br label %sc_end_45
sc_end_45:
  %r166 = load i1, ptr %r145
  store i1 %r166, ptr %r144
  br i1 %r166, label %sc_end_47, label %sc_rhs_46
sc_rhs_46:
  %r167 = load ptr, ptr %r67
  %r168 = call i8 @bs_str_eq(ptr %r167, ptr @.str_29)
  %r169 = icmp ne i8 %r168, 0
  store i1 %r169, ptr %r144
  br label %sc_end_47
sc_end_47:
  %r170 = load i1, ptr %r144
  store i1 %r170, ptr %r143
  br i1 %r170, label %sc_end_49, label %sc_rhs_48
sc_rhs_48:
  %r171 = load ptr, ptr %r67
  %r172 = call i8 @bs_str_eq(ptr %r171, ptr @.str_30)
  %r173 = icmp ne i8 %r172, 0
  store i1 %r173, ptr %r143
  br label %sc_end_49
sc_end_49:
  %r174 = load i1, ptr %r143
  store i1 %r174, ptr %r142
  br i1 %r174, label %sc_end_51, label %sc_rhs_50
sc_rhs_50:
  %r175 = load ptr, ptr %r67
  %r176 = call i8 @bs_str_eq(ptr %r175, ptr @.str_31)
  %r177 = icmp ne i8 %r176, 0
  store i1 %r177, ptr %r142
  br label %sc_end_51
sc_end_51:
  %r178 = load i1, ptr %r142
  store i1 %r178, ptr %r141
  br i1 %r178, label %sc_end_53, label %sc_rhs_52
sc_rhs_52:
  %r179 = load ptr, ptr %r67
  %r180 = call i8 @bs_str_eq(ptr %r179, ptr @.str_32)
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
  call void @bs_inc_rc(ptr @.str_4)
  %r187 = getelementptr inbounds i8, ptr %r184, i64 24
  store ptr @.str_4, ptr %r187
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
  call void @bs_inc_rc(ptr @.str_4)
  %r211 = getelementptr inbounds i8, ptr %r208, i64 24
  store ptr @.str_4, ptr %r211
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
  %r233 = call i8 @bs_str_eq(ptr %r232, ptr @.str_33)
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
  call void @bs_inc_rc(ptr @.str_23)
  %r241 = getelementptr inbounds i8, ptr %r236, i64 24
  store ptr @.str_23, ptr %r241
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
  %r297 = call i8 @bs_str_eq(ptr %r296, ptr @.str_34)
  %r298 = icmp ne i8 %r297, 0
  store i1 %r298, ptr %r295
  br i1 %r298, label %sc_end_84, label %sc_rhs_83
sc_rhs_83:
  %r299 = load ptr, ptr %r268
  %r300 = call i8 @bs_str_eq(ptr %r299, ptr @.str_35)
  %r301 = icmp ne i8 %r300, 0
  store i1 %r301, ptr %r295
  br label %sc_end_84
sc_end_84:
  %r302 = load i1, ptr %r295
  store i1 %r302, ptr %r294
  br i1 %r302, label %sc_end_86, label %sc_rhs_85
sc_rhs_85:
  %r303 = load ptr, ptr %r268
  %r304 = call i8 @bs_str_eq(ptr %r303, ptr @.str_36)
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
  %r312 = call i8 @bs_str_eq(ptr %r311, ptr @.str_12)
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
  call void @bs_inc_rc(ptr @.str_23)
  %r333 = getelementptr inbounds i8, ptr %r328, i64 24
  store ptr @.str_23, ptr %r333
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
  %r350 = call i8 @bs_str_eq(ptr %r349, ptr @.str_24)
  %r351 = icmp ne i8 %r350, 0
  store i1 %r351, ptr %r346
  br i1 %r351, label %sc_end_109, label %sc_rhs_108
sc_rhs_108:
  %r352 = load ptr, ptr %r288
  %r353 = getelementptr inbounds i8, ptr %r352, i64 24
  %r354 = load ptr, ptr %r353
  %r355 = call i8 @bs_str_eq(ptr %r354, ptr @.str_24)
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
  call void @bs_inc_rc(ptr @.str_24)
  %r365 = getelementptr inbounds i8, ptr %r360, i64 24
  store ptr @.str_24, ptr %r365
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
  call void @bs_inc_rc(ptr @.str_4)
  %r567 = getelementptr inbounds i8, ptr %r564, i64 24
  store ptr @.str_4, ptr %r567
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
  store ptr @.str_4, ptr %r622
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
  %r650 = icmp eq i8 %r649, 0
  store i1 %r650, ptr %r643
  br label %sc_end_186
sc_end_186:
  %r651 = load i1, ptr %r643
  store i64 0, ptr %r652
  br i1 %r651, label %if_t_187, label %if_e_188
if_t_187:
  %r653 = load ptr, ptr %r639
  %r654 = getelementptr inbounds i8, ptr %r653, i64 24
  %r655 = load ptr, ptr %r654
  call void @bs_inc_rc(ptr %r655)
  store ptr %r655, ptr %r622
  store i64 0, ptr %r652
  br label %if_x_189
if_e_188:
  br label %if_x_189
if_x_189:
  %r656 = load i64, ptr %r652
  %r657 = load i64, ptr %r623
  %r658 = add i64 %r657, 1
  store i64 %r658, ptr %r623
  %r659 = load ptr, ptr %r639
  call void @bs_dec_rc(ptr %r659)
  br label %w_c_182
w_e_184:
  %r660 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r661 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r661)
  %r662 = getelementptr inbounds i8, ptr %r660, i64 16
  store ptr %r661, ptr %r662
  %r663 = load ptr, ptr %r622
  %r664 = call ptr @bs_str_concat(ptr @.str_7, ptr %r663)
  %r665 = call ptr @bs_str_concat(ptr %r664, ptr @.str_12)
  call void @bs_inc_rc(ptr %r665)
  %r666 = getelementptr inbounds i8, ptr %r660, i64 24
  store ptr %r665, ptr %r666
  %r667 = ptrtoint ptr %r660 to i64
  store i64 %r667, ptr %r621
  br label %if_x_181
if_e_180:
  br label %if_x_181
if_x_181:
  %r668 = load i64, ptr %r621
  %r669 = inttoptr i64 %r668 to ptr
  %r670 = ptrtoint ptr %r669 to i64
  store i64 %r670, ptr %r6
  br label %m_end_1
m_next_178:
  %r671 = getelementptr inbounds i8, ptr %r5, i64 16
  %r672 = load i64, ptr %r671
  %r673 = icmp eq i64 %r672, 22
  br i1 %r673, label %m_arm_190, label %m_next_191
m_arm_190:
  %r674 = getelementptr inbounds i8, ptr %r5, i64 24
  %r675 = load i64, ptr %r674
  %r677 = inttoptr i64 %r675 to ptr
  store ptr %r677, ptr %r676
  %r678 = getelementptr inbounds i8, ptr %r5, i64 32
  %r679 = load i64, ptr %r678
  %r681 = inttoptr i64 %r679 to ptr
  store ptr %r681, ptr %r680
  %r682 = getelementptr inbounds i8, ptr %r5, i64 40
  %r683 = load i64, ptr %r682
  %r685 = inttoptr i64 %r683 to ptr
  store ptr %r685, ptr %r684
  store i64 0, ptr %r686
  br i1 true, label %if_t_192, label %if_e_193
if_t_192:
  %r687 = load ptr, ptr %r684
  %r688 = getelementptr inbounds i8, ptr %r687, i64 12
  %r689 = load i32, ptr %r688
  %r690 = zext i32 %r689 to i64
  %r691 = getelementptr inbounds i8, ptr %r687, i64 24
  %r692 = load ptr, ptr %r691
  store i64 0, ptr %r693
  br label %f_c_195
f_c_195:
  %r695 = load i64, ptr %r693
  %r696 = icmp slt i64 %r695, %r690
  br i1 %r696, label %f_b_196, label %f_e_198
f_b_196:
  %r697 = getelementptr inbounds i64, ptr %r692, i64 %r695
  %r698 = load i64, ptr %r697
  %r699 = inttoptr i64 %r698 to ptr
  store ptr %r699, ptr %r694
  %r700 = load ptr, ptr %r4
  %r701 = load ptr, ptr %r694
  %r702 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r700, ptr %r701)
  store ptr %r702, ptr %r703
  %r704 = load ptr, ptr %r703
  %r705 = getelementptr inbounds i8, ptr %r704, i64 16
  %r706 = load ptr, ptr %r705
  call void @bs_inc_rc(ptr %r706)
  store ptr %r706, ptr %r4
  %r707 = load ptr, ptr %r703
  call void @bs_dec_rc(ptr %r707)
  br label %f_s_197
f_s_197:
  %r708 = add i64 %r695, 1
  store i64 %r708, ptr %r693
  br label %f_c_195
f_e_198:
  %r709 = load ptr, ptr %r4
  %r710 = getelementptr inbounds i8, ptr %r709, i64 88
  %r711 = load ptr, ptr %r710
  %r712 = load ptr, ptr %r676
  %r713 = call i8 @bs_map_has(ptr %r711, ptr %r712)
  %r714 = icmp ne i8 %r713, 0
  %r716 = xor i1 %r714, true
  store i64 0, ptr %r717
  br i1 %r716, label %if_t_199, label %if_e_200
if_t_199:
  %r718 = load ptr, ptr %r676
  %r719 = load ptr, ptr %r4
  %r720 = getelementptr inbounds i8, ptr %r719, i64 88
  %r721 = load ptr, ptr %r720
  %r722 = call ptr @bs_map_keys(ptr %r721)
  %r723 = call ptr @bs_fn_core_check_bs_suggest_similar(ptr %r718, ptr %r722)
  store ptr %r723, ptr %r724
  %r725 = load ptr, ptr %r4
  %r726 = load ptr, ptr %r4
  %r727 = getelementptr inbounds i8, ptr %r726, i64 16
  %r728 = load ptr, ptr %r727
  %r729 = call ptr @bs_str_concat(ptr @.str_43, ptr %r728)
  %r730 = call ptr @bs_str_concat(ptr %r729, ptr @.str_44)
  %r731 = load ptr, ptr %r4
  %r732 = getelementptr inbounds i8, ptr %r731, i64 24
  %r733 = load ptr, ptr %r732
  %r734 = call ptr @bs_str_concat(ptr %r730, ptr %r733)
  %r735 = call ptr @bs_str_concat(ptr %r734, ptr @.str_48)
  %r736 = load ptr, ptr %r676
  %r737 = call ptr @bs_str_concat(ptr %r735, ptr %r736)
  %r738 = call ptr @bs_str_concat(ptr %r737, ptr @.str_47)
  %r739 = load ptr, ptr %r724
  %r740 = call ptr @bs_str_concat(ptr %r738, ptr %r739)
  %r741 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r725, ptr %r740)
  store ptr %r741, ptr %r4
  %r742 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r743 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r743)
  %r744 = getelementptr inbounds i8, ptr %r742, i64 16
  store ptr %r743, ptr %r744
  %r745 = load ptr, ptr %r676
  call void @bs_inc_rc(ptr %r745)
  %r746 = getelementptr inbounds i8, ptr %r742, i64 24
  store ptr %r745, ptr %r746
  %r747 = load ptr, ptr %r724
  %r748 = icmp ne ptr %r747, %r742
  br i1 %r748, label %arc_d_202, label %arc_s_203
arc_d_202:
  call void @bs_dec_rc(ptr %r747)
  br label %arc_s_203
arc_s_203:
  %r749 = load ptr, ptr %r4
  %r750 = icmp ne ptr %r749, %r742
  br i1 %r750, label %arc_d_204, label %arc_s_205
arc_d_204:
  call void @bs_dec_rc(ptr %r749)
  br label %arc_s_205
arc_s_205:
  ret ptr %r742
if_e_200:
  br label %if_x_201
if_x_201:
  %r751 = load i64, ptr %r717
  %r752 = inttoptr i64 %r751 to ptr
  %r753 = load ptr, ptr %r4
  %r754 = getelementptr inbounds i8, ptr %r753, i64 88
  %r755 = load ptr, ptr %r754
  %r756 = load ptr, ptr %r676
  %r757 = call ptr @bs_map_get(ptr %r755, ptr %r756)
  %r758 = getelementptr inbounds i8, ptr %r757, i64 16
  %r759 = load i64, ptr %r758
  %r760 = icmp eq i64 %r759, 0
  br i1 %r760, label %coal_fb_206, label %coal_ok_207
coal_fb_206:
  %r762 = call ptr @bs_list_alloc(i64 0)
  store ptr %r762, ptr %r761
  br label %coal_end_208
coal_ok_207:
  %r763 = getelementptr inbounds i8, ptr %r757, i64 24
  %r764 = load i64, ptr %r763
  %r765 = inttoptr i64 %r764 to ptr
  store ptr %r765, ptr %r761
  br label %coal_end_208
coal_end_208:
  %r766 = load ptr, ptr %r761
  store ptr %r766, ptr %r767
  call void @bs_inc_rc(ptr %r766)
  %r768 = call ptr @bs_list_alloc(i64 0)
  store ptr %r768, ptr %r769
  %r770 = load ptr, ptr %r767
  %r771 = getelementptr inbounds i8, ptr %r770, i64 12
  %r772 = load i32, ptr %r771
  %r773 = zext i32 %r772 to i64
  %r774 = getelementptr inbounds i8, ptr %r770, i64 24
  %r775 = load ptr, ptr %r774
  store i64 0, ptr %r776
  br label %f_c_209
f_c_209:
  %r778 = load i64, ptr %r776
  %r779 = icmp slt i64 %r778, %r773
  br i1 %r779, label %f_b_210, label %f_e_212
f_b_210:
  %r780 = getelementptr inbounds i64, ptr %r775, i64 %r778
  %r781 = load i64, ptr %r780
  %r782 = inttoptr i64 %r781 to ptr
  store ptr %r782, ptr %r777
  %r783 = load ptr, ptr %r769
  %r784 = load ptr, ptr %r777
  %r785 = getelementptr inbounds i8, ptr %r784, i64 16
  %r786 = load ptr, ptr %r785
  call void @bs_inc_rc(ptr %r786)
  %r787 = ptrtoint ptr %r786 to i64
  %r788 = call ptr @bs_list_push(ptr %r783, i64 %r787)
  store ptr %r788, ptr %r769
  br label %f_s_211
f_s_211:
  %r789 = add i64 %r778, 1
  store i64 %r789, ptr %r776
  br label %f_c_209
f_e_212:
  %r790 = load ptr, ptr %r680
  %r791 = getelementptr inbounds i8, ptr %r790, i64 12
  %r792 = load i32, ptr %r791
  %r793 = zext i32 %r792 to i64
  %r794 = getelementptr inbounds i8, ptr %r790, i64 24
  %r795 = load ptr, ptr %r794
  store i64 0, ptr %r796
  br label %f_c_213
f_c_213:
  %r798 = load i64, ptr %r796
  %r799 = icmp slt i64 %r798, %r793
  br i1 %r799, label %f_b_214, label %f_e_216
f_b_214:
  %r800 = getelementptr inbounds i64, ptr %r795, i64 %r798
  %r801 = load i64, ptr %r800
  %r802 = inttoptr i64 %r801 to ptr
  store ptr %r802, ptr %r797
  store i1 false, ptr %r803
  %r804 = load ptr, ptr %r769
  %r805 = getelementptr inbounds i8, ptr %r804, i64 12
  %r806 = load i32, ptr %r805
  %r807 = zext i32 %r806 to i64
  %r808 = getelementptr inbounds i8, ptr %r804, i64 24
  %r809 = load ptr, ptr %r808
  store i64 0, ptr %r810
  br label %f_c_217
f_c_217:
  %r812 = load i64, ptr %r810
  %r813 = icmp slt i64 %r812, %r807
  br i1 %r813, label %f_b_218, label %f_e_220
f_b_218:
  %r814 = getelementptr inbounds i64, ptr %r809, i64 %r812
  %r815 = load i64, ptr %r814
  %r816 = inttoptr i64 %r815 to ptr
  store ptr %r816, ptr %r811
  %r817 = load ptr, ptr %r811
  %r818 = load ptr, ptr %r797
  %r819 = call i8 @bs_str_eq(ptr %r817, ptr %r818)
  %r820 = icmp ne i8 %r819, 0
  store i64 0, ptr %r821
  br i1 %r820, label %if_t_221, label %if_e_222
if_t_221:
  store i1 true, ptr %r803
  br label %f_e_220
if_e_222:
  br label %if_x_223
if_x_223:
  %r822 = load i64, ptr %r821
  br label %f_s_219
f_s_219:
  %r823 = add i64 %r812, 1
  store i64 %r823, ptr %r810
  br label %f_c_217
f_e_220:
  %r824 = load i1, ptr %r803
  %r826 = xor i1 %r824, true
  store i64 0, ptr %r827
  br i1 %r826, label %if_t_224, label %if_e_225
if_t_224:
  %r828 = load ptr, ptr %r797
  %r829 = load ptr, ptr %r769
  %r830 = call ptr @bs_fn_core_check_bs_suggest_similar(ptr %r828, ptr %r829)
  store ptr %r830, ptr %r831
  %r832 = load ptr, ptr %r4
  %r833 = load ptr, ptr %r4
  %r834 = getelementptr inbounds i8, ptr %r833, i64 16
  %r835 = load ptr, ptr %r834
  %r836 = call ptr @bs_str_concat(ptr @.str_43, ptr %r835)
  %r837 = call ptr @bs_str_concat(ptr %r836, ptr @.str_44)
  %r838 = load ptr, ptr %r4
  %r839 = getelementptr inbounds i8, ptr %r838, i64 24
  %r840 = load ptr, ptr %r839
  %r841 = call ptr @bs_str_concat(ptr %r837, ptr %r840)
  %r842 = call ptr @bs_str_concat(ptr %r841, ptr @.str_45)
  %r843 = load ptr, ptr %r676
  %r844 = call ptr @bs_str_concat(ptr %r842, ptr %r843)
  %r845 = call ptr @bs_str_concat(ptr %r844, ptr @.str_46)
  %r846 = load ptr, ptr %r797
  %r847 = call ptr @bs_str_concat(ptr %r845, ptr %r846)
  %r848 = call ptr @bs_str_concat(ptr %r847, ptr @.str_47)
  %r849 = load ptr, ptr %r831
  %r850 = call ptr @bs_str_concat(ptr %r848, ptr %r849)
  %r851 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r832, ptr %r850)
  store ptr %r851, ptr %r4
  %r852 = load ptr, ptr %r831
  call void @bs_dec_rc(ptr %r852)
  store i64 0, ptr %r827
  br label %if_x_226
if_e_225:
  br label %if_x_226
if_x_226:
  %r853 = load i64, ptr %r827
  br label %f_s_215
f_s_215:
  %r854 = add i64 %r798, 1
  store i64 %r854, ptr %r796
  br label %f_c_213
f_e_216:
  %r855 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r856 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r856)
  %r857 = getelementptr inbounds i8, ptr %r855, i64 16
  store ptr %r856, ptr %r857
  %r858 = load ptr, ptr %r676
  call void @bs_inc_rc(ptr %r858)
  %r859 = getelementptr inbounds i8, ptr %r855, i64 24
  store ptr %r858, ptr %r859
  %r860 = load ptr, ptr %r769
  %r861 = icmp ne ptr %r860, %r855
  br i1 %r861, label %arc_d_227, label %arc_s_228
arc_d_227:
  call void @bs_dec_rc(ptr %r860)
  br label %arc_s_228
arc_s_228:
  %r862 = load ptr, ptr %r767
  %r863 = icmp ne ptr %r862, %r855
  br i1 %r863, label %arc_d_229, label %arc_s_230
arc_d_229:
  call void @bs_dec_rc(ptr %r862)
  br label %arc_s_230
arc_s_230:
  %r864 = ptrtoint ptr %r855 to i64
  store i64 %r864, ptr %r686
  br label %if_x_194
if_e_193:
  br label %if_x_194
if_x_194:
  %r865 = load i64, ptr %r686
  %r866 = inttoptr i64 %r865 to ptr
  %r867 = ptrtoint ptr %r866 to i64
  store i64 %r867, ptr %r6
  br label %m_end_1
m_next_191:
  %r868 = getelementptr inbounds i8, ptr %r5, i64 16
  %r869 = load i64, ptr %r868
  %r870 = icmp eq i64 %r869, 23
  br i1 %r870, label %m_arm_231, label %m_next_232
m_arm_231:
  %r871 = getelementptr inbounds i8, ptr %r5, i64 24
  %r872 = load i64, ptr %r871
  %r874 = inttoptr i64 %r872 to ptr
  store ptr %r874, ptr %r873
  %r875 = getelementptr inbounds i8, ptr %r5, i64 32
  %r876 = load i64, ptr %r875
  %r878 = inttoptr i64 %r876 to ptr
  store ptr %r878, ptr %r877
  %r879 = getelementptr inbounds i8, ptr %r5, i64 40
  %r880 = load i64, ptr %r879
  %r882 = inttoptr i64 %r880 to ptr
  store ptr %r882, ptr %r881
  store i64 0, ptr %r883
  br i1 true, label %if_t_233, label %if_e_234
if_t_233:
  %r884 = load ptr, ptr %r4
  %r885 = load ptr, ptr %r873
  %r886 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r884, ptr %r885)
  store ptr %r886, ptr %r887
  %r888 = load ptr, ptr %r887
  %r889 = getelementptr inbounds i8, ptr %r888, i64 16
  %r890 = load ptr, ptr %r889
  call void @bs_inc_rc(ptr %r890)
  store ptr %r890, ptr %r4
  %r891 = load ptr, ptr %r881
  %r892 = getelementptr inbounds i8, ptr %r891, i64 12
  %r893 = load i32, ptr %r892
  %r894 = zext i32 %r893 to i64
  %r895 = getelementptr inbounds i8, ptr %r891, i64 24
  %r896 = load ptr, ptr %r895
  store i64 0, ptr %r897
  br label %f_c_236
f_c_236:
  %r899 = load i64, ptr %r897
  %r900 = icmp slt i64 %r899, %r894
  br i1 %r900, label %f_b_237, label %f_e_239
f_b_237:
  %r901 = getelementptr inbounds i64, ptr %r896, i64 %r899
  %r902 = load i64, ptr %r901
  %r903 = inttoptr i64 %r902 to ptr
  store ptr %r903, ptr %r898
  %r904 = load ptr, ptr %r4
  %r905 = load ptr, ptr %r898
  %r906 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r904, ptr %r905)
  store ptr %r906, ptr %r907
  %r908 = load ptr, ptr %r907
  %r909 = getelementptr inbounds i8, ptr %r908, i64 16
  %r910 = load ptr, ptr %r909
  call void @bs_inc_rc(ptr %r910)
  store ptr %r910, ptr %r4
  %r911 = load ptr, ptr %r907
  call void @bs_dec_rc(ptr %r911)
  br label %f_s_238
f_s_238:
  %r912 = add i64 %r899, 1
  store i64 %r912, ptr %r897
  br label %f_c_236
f_e_239:
  %r913 = load ptr, ptr %r4
  %r914 = getelementptr inbounds i8, ptr %r913, i64 88
  %r915 = load ptr, ptr %r914
  %r916 = load ptr, ptr %r887
  %r917 = getelementptr inbounds i8, ptr %r916, i64 24
  %r918 = load ptr, ptr %r917
  %r919 = call i8 @bs_map_has(ptr %r915, ptr %r918)
  %r920 = icmp ne i8 %r919, 0
  store i64 0, ptr %r921
  br i1 %r920, label %if_t_240, label %if_e_241
if_t_240:
  %r922 = load ptr, ptr %r4
  %r923 = getelementptr inbounds i8, ptr %r922, i64 88
  %r924 = load ptr, ptr %r923
  %r925 = load ptr, ptr %r887
  %r926 = getelementptr inbounds i8, ptr %r925, i64 24
  %r927 = load ptr, ptr %r926
  %r928 = call ptr @bs_map_get(ptr %r924, ptr %r927)
  %r929 = getelementptr inbounds i8, ptr %r928, i64 16
  %r930 = load i64, ptr %r929
  %r931 = icmp eq i64 %r930, 0
  br i1 %r931, label %coal_fb_243, label %coal_ok_244
coal_fb_243:
  %r933 = call ptr @bs_list_alloc(i64 0)
  store ptr %r933, ptr %r932
  br label %coal_end_245
coal_ok_244:
  %r934 = getelementptr inbounds i8, ptr %r928, i64 24
  %r935 = load i64, ptr %r934
  %r936 = inttoptr i64 %r935 to ptr
  store ptr %r936, ptr %r932
  br label %coal_end_245
coal_end_245:
  %r937 = load ptr, ptr %r932
  store ptr %r937, ptr %r938
  call void @bs_inc_rc(ptr %r937)
  %r939 = call ptr @bs_list_alloc(i64 0)
  store ptr %r939, ptr %r940
  %r941 = load ptr, ptr %r938
  %r942 = getelementptr inbounds i8, ptr %r941, i64 12
  %r943 = load i32, ptr %r942
  %r944 = zext i32 %r943 to i64
  %r945 = getelementptr inbounds i8, ptr %r941, i64 24
  %r946 = load ptr, ptr %r945
  store i64 0, ptr %r947
  br label %f_c_246
f_c_246:
  %r949 = load i64, ptr %r947
  %r950 = icmp slt i64 %r949, %r944
  br i1 %r950, label %f_b_247, label %f_e_249
f_b_247:
  %r951 = getelementptr inbounds i64, ptr %r946, i64 %r949
  %r952 = load i64, ptr %r951
  %r953 = inttoptr i64 %r952 to ptr
  store ptr %r953, ptr %r948
  %r954 = load ptr, ptr %r940
  %r955 = load ptr, ptr %r948
  %r956 = getelementptr inbounds i8, ptr %r955, i64 16
  %r957 = load ptr, ptr %r956
  call void @bs_inc_rc(ptr %r957)
  %r958 = ptrtoint ptr %r957 to i64
  %r959 = call ptr @bs_list_push(ptr %r954, i64 %r958)
  store ptr %r959, ptr %r940
  br label %f_s_248
f_s_248:
  %r960 = add i64 %r949, 1
  store i64 %r960, ptr %r947
  br label %f_c_246
f_e_249:
  %r961 = load ptr, ptr %r877
  %r962 = getelementptr inbounds i8, ptr %r961, i64 12
  %r963 = load i32, ptr %r962
  %r964 = zext i32 %r963 to i64
  %r965 = getelementptr inbounds i8, ptr %r961, i64 24
  %r966 = load ptr, ptr %r965
  store i64 0, ptr %r967
  br label %f_c_250
f_c_250:
  %r969 = load i64, ptr %r967
  %r970 = icmp slt i64 %r969, %r964
  br i1 %r970, label %f_b_251, label %f_e_253
f_b_251:
  %r971 = getelementptr inbounds i64, ptr %r966, i64 %r969
  %r972 = load i64, ptr %r971
  %r973 = inttoptr i64 %r972 to ptr
  store ptr %r973, ptr %r968
  store i1 false, ptr %r974
  %r975 = load ptr, ptr %r940
  %r976 = getelementptr inbounds i8, ptr %r975, i64 12
  %r977 = load i32, ptr %r976
  %r978 = zext i32 %r977 to i64
  %r979 = getelementptr inbounds i8, ptr %r975, i64 24
  %r980 = load ptr, ptr %r979
  store i64 0, ptr %r981
  br label %f_c_254
f_c_254:
  %r983 = load i64, ptr %r981
  %r984 = icmp slt i64 %r983, %r978
  br i1 %r984, label %f_b_255, label %f_e_257
f_b_255:
  %r985 = getelementptr inbounds i64, ptr %r980, i64 %r983
  %r986 = load i64, ptr %r985
  %r987 = inttoptr i64 %r986 to ptr
  store ptr %r987, ptr %r982
  %r988 = load ptr, ptr %r982
  %r989 = load ptr, ptr %r968
  %r990 = call i8 @bs_str_eq(ptr %r988, ptr %r989)
  %r991 = icmp ne i8 %r990, 0
  store i64 0, ptr %r992
  br i1 %r991, label %if_t_258, label %if_e_259
if_t_258:
  store i1 true, ptr %r974
  br label %f_e_257
if_e_259:
  br label %if_x_260
if_x_260:
  %r993 = load i64, ptr %r992
  br label %f_s_256
f_s_256:
  %r994 = add i64 %r983, 1
  store i64 %r994, ptr %r981
  br label %f_c_254
f_e_257:
  %r995 = load i1, ptr %r974
  %r997 = xor i1 %r995, true
  store i64 0, ptr %r998
  br i1 %r997, label %if_t_261, label %if_e_262
if_t_261:
  %r999 = load ptr, ptr %r968
  %r1000 = load ptr, ptr %r940
  %r1001 = call ptr @bs_fn_core_check_bs_suggest_similar(ptr %r999, ptr %r1000)
  store ptr %r1001, ptr %r1002
  %r1003 = load ptr, ptr %r4
  %r1004 = load ptr, ptr %r4
  %r1005 = getelementptr inbounds i8, ptr %r1004, i64 16
  %r1006 = load ptr, ptr %r1005
  %r1007 = call ptr @bs_str_concat(ptr @.str_43, ptr %r1006)
  %r1008 = call ptr @bs_str_concat(ptr %r1007, ptr @.str_44)
  %r1009 = load ptr, ptr %r4
  %r1010 = getelementptr inbounds i8, ptr %r1009, i64 24
  %r1011 = load ptr, ptr %r1010
  %r1012 = call ptr @bs_str_concat(ptr %r1008, ptr %r1011)
  %r1013 = call ptr @bs_str_concat(ptr %r1012, ptr @.str_45)
  %r1014 = load ptr, ptr %r887
  %r1015 = getelementptr inbounds i8, ptr %r1014, i64 24
  %r1016 = load ptr, ptr %r1015
  %r1017 = call ptr @bs_str_concat(ptr %r1013, ptr %r1016)
  %r1018 = call ptr @bs_str_concat(ptr %r1017, ptr @.str_46)
  %r1019 = load ptr, ptr %r968
  %r1020 = call ptr @bs_str_concat(ptr %r1018, ptr %r1019)
  %r1021 = call ptr @bs_str_concat(ptr %r1020, ptr @.str_47)
  %r1022 = load ptr, ptr %r1002
  %r1023 = call ptr @bs_str_concat(ptr %r1021, ptr %r1022)
  %r1024 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1003, ptr %r1023)
  store ptr %r1024, ptr %r4
  %r1025 = load ptr, ptr %r1002
  call void @bs_dec_rc(ptr %r1025)
  store i64 0, ptr %r998
  br label %if_x_263
if_e_262:
  br label %if_x_263
if_x_263:
  %r1026 = load i64, ptr %r998
  br label %f_s_252
f_s_252:
  %r1027 = add i64 %r969, 1
  store i64 %r1027, ptr %r967
  br label %f_c_250
f_e_253:
  %r1028 = load ptr, ptr %r940
  call void @bs_dec_rc(ptr %r1028)
  %r1029 = load ptr, ptr %r938
  call void @bs_dec_rc(ptr %r1029)
  store i64 0, ptr %r921
  br label %if_x_242
if_e_241:
  br label %if_x_242
if_x_242:
  %r1030 = load i64, ptr %r921
  %r1031 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1032 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1032)
  %r1033 = getelementptr inbounds i8, ptr %r1031, i64 16
  store ptr %r1032, ptr %r1033
  %r1034 = load ptr, ptr %r887
  %r1035 = getelementptr inbounds i8, ptr %r1034, i64 24
  %r1036 = load ptr, ptr %r1035
  call void @bs_inc_rc(ptr %r1036)
  %r1037 = getelementptr inbounds i8, ptr %r1031, i64 24
  store ptr %r1036, ptr %r1037
  %r1038 = load ptr, ptr %r887
  %r1039 = icmp ne ptr %r1038, %r1031
  br i1 %r1039, label %arc_d_264, label %arc_s_265
arc_d_264:
  call void @bs_dec_rc(ptr %r1038)
  br label %arc_s_265
arc_s_265:
  %r1040 = ptrtoint ptr %r1031 to i64
  store i64 %r1040, ptr %r883
  br label %if_x_235
if_e_234:
  br label %if_x_235
if_x_235:
  %r1041 = load i64, ptr %r883
  %r1042 = inttoptr i64 %r1041 to ptr
  %r1043 = ptrtoint ptr %r1042 to i64
  store i64 %r1043, ptr %r6
  br label %m_end_1
m_next_232:
  %r1044 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1045 = load i64, ptr %r1044
  %r1046 = icmp eq i64 %r1045, 24
  br i1 %r1046, label %m_arm_266, label %m_next_267
m_arm_266:
  %r1047 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1048 = load i64, ptr %r1047
  %r1050 = inttoptr i64 %r1048 to ptr
  store ptr %r1050, ptr %r1049
  %r1051 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1052 = load i64, ptr %r1051
  %r1054 = inttoptr i64 %r1052 to ptr
  store ptr %r1054, ptr %r1053
  store i64 0, ptr %r1055
  br i1 true, label %if_t_268, label %if_e_269
if_t_268:
  %r1056 = load ptr, ptr %r4
  %r1057 = load ptr, ptr %r1049
  %r1058 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1056, ptr %r1057)
  store ptr %r1058, ptr %r1059
  %r1060 = load ptr, ptr %r1059
  %r1061 = getelementptr inbounds i8, ptr %r1060, i64 16
  %r1062 = load ptr, ptr %r1061
  %r1063 = load ptr, ptr %r1053
  %r1064 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1062, ptr %r1063)
  store ptr %r1064, ptr %r1065
  %r1066 = load ptr, ptr %r1059
  %r1067 = getelementptr inbounds i8, ptr %r1066, i64 24
  %r1068 = load ptr, ptr %r1067
  %r1069 = call ptr @bs_fn_core_check_bs_opt_res_inner(ptr %r1068)
  store ptr %r1069, ptr %r1070
  %r1071 = load ptr, ptr %r1070
  %r1072 = call i8 @bs_str_eq(ptr %r1071, ptr @.str_4)
  %r1073 = icmp eq i8 %r1072, 0
  store i64 0, ptr %r1074
  br i1 %r1073, label %if_t_271, label %if_e_272
if_t_271:
  %r1075 = load ptr, ptr %r1070
  %r1076 = ptrtoint ptr %r1075 to i64
  store i64 %r1076, ptr %r1074
  br label %if_x_273
if_e_272:
  %r1077 = load ptr, ptr %r1065
  %r1078 = getelementptr inbounds i8, ptr %r1077, i64 24
  %r1079 = load ptr, ptr %r1078
  %r1080 = ptrtoint ptr %r1079 to i64
  store i64 %r1080, ptr %r1074
  br label %if_x_273
if_x_273:
  %r1081 = load i64, ptr %r1074
  %r1082 = inttoptr i64 %r1081 to ptr
  store ptr %r1082, ptr %r1083
  call void @bs_inc_rc(ptr %r1082)
  %r1084 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1085 = load ptr, ptr %r1065
  %r1086 = getelementptr inbounds i8, ptr %r1085, i64 16
  %r1087 = load ptr, ptr %r1086
  call void @bs_inc_rc(ptr %r1087)
  %r1088 = getelementptr inbounds i8, ptr %r1084, i64 16
  store ptr %r1087, ptr %r1088
  %r1089 = load ptr, ptr %r1083
  call void @bs_inc_rc(ptr %r1089)
  %r1090 = getelementptr inbounds i8, ptr %r1084, i64 24
  store ptr %r1089, ptr %r1090
  %r1091 = load ptr, ptr %r1083
  %r1092 = icmp ne ptr %r1091, %r1084
  br i1 %r1092, label %arc_d_274, label %arc_s_275
arc_d_274:
  call void @bs_dec_rc(ptr %r1091)
  br label %arc_s_275
arc_s_275:
  %r1093 = load ptr, ptr %r1070
  %r1094 = icmp ne ptr %r1093, %r1084
  br i1 %r1094, label %arc_d_276, label %arc_s_277
arc_d_276:
  call void @bs_dec_rc(ptr %r1093)
  br label %arc_s_277
arc_s_277:
  %r1095 = load ptr, ptr %r1065
  %r1096 = icmp ne ptr %r1095, %r1084
  br i1 %r1096, label %arc_d_278, label %arc_s_279
arc_d_278:
  call void @bs_dec_rc(ptr %r1095)
  br label %arc_s_279
arc_s_279:
  %r1097 = load ptr, ptr %r1059
  %r1098 = icmp ne ptr %r1097, %r1084
  br i1 %r1098, label %arc_d_280, label %arc_s_281
arc_d_280:
  call void @bs_dec_rc(ptr %r1097)
  br label %arc_s_281
arc_s_281:
  %r1099 = ptrtoint ptr %r1084 to i64
  store i64 %r1099, ptr %r1055
  br label %if_x_270
if_e_269:
  br label %if_x_270
if_x_270:
  %r1100 = load i64, ptr %r1055
  %r1101 = inttoptr i64 %r1100 to ptr
  %r1102 = ptrtoint ptr %r1101 to i64
  store i64 %r1102, ptr %r6
  br label %m_end_1
m_next_267:
  %r1103 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1104 = load i64, ptr %r1103
  %r1105 = icmp eq i64 %r1104, 25
  br i1 %r1105, label %m_arm_282, label %m_next_283
m_arm_282:
  %r1106 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1107 = load i64, ptr %r1106
  %r1109 = inttoptr i64 %r1107 to ptr
  store ptr %r1109, ptr %r1108
  store i64 0, ptr %r1110
  br i1 true, label %if_t_284, label %if_e_285
if_t_284:
  %r1111 = load ptr, ptr %r4
  %r1112 = load ptr, ptr %r1108
  %r1113 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1111, ptr %r1112)
  store ptr %r1113, ptr %r1114
  %r1115 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1116 = load ptr, ptr %r1114
  %r1117 = getelementptr inbounds i8, ptr %r1116, i64 16
  %r1118 = load ptr, ptr %r1117
  call void @bs_inc_rc(ptr %r1118)
  %r1119 = getelementptr inbounds i8, ptr %r1115, i64 16
  store ptr %r1118, ptr %r1119
  %r1120 = load ptr, ptr %r1114
  %r1121 = getelementptr inbounds i8, ptr %r1120, i64 24
  %r1122 = load ptr, ptr %r1121
  %r1123 = call ptr @bs_fn_core_check_bs_opt_res_inner(ptr %r1122)
  call void @bs_inc_rc(ptr %r1123)
  %r1124 = getelementptr inbounds i8, ptr %r1115, i64 24
  store ptr %r1123, ptr %r1124
  %r1125 = load ptr, ptr %r1114
  %r1126 = icmp ne ptr %r1125, %r1115
  br i1 %r1126, label %arc_d_287, label %arc_s_288
arc_d_287:
  call void @bs_dec_rc(ptr %r1125)
  br label %arc_s_288
arc_s_288:
  %r1127 = ptrtoint ptr %r1115 to i64
  store i64 %r1127, ptr %r1110
  br label %if_x_286
if_e_285:
  br label %if_x_286
if_x_286:
  %r1128 = load i64, ptr %r1110
  %r1129 = inttoptr i64 %r1128 to ptr
  %r1130 = ptrtoint ptr %r1129 to i64
  store i64 %r1130, ptr %r6
  br label %m_end_1
m_next_283:
  %r1131 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1132 = load i64, ptr %r1131
  %r1133 = icmp eq i64 %r1132, 26
  br i1 %r1133, label %m_arm_289, label %m_next_290
m_arm_289:
  %r1134 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1135 = load i64, ptr %r1134
  %r1137 = inttoptr i64 %r1135 to ptr
  store ptr %r1137, ptr %r1136
  %r1138 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1139 = load i64, ptr %r1138
  %r1141 = inttoptr i64 %r1139 to ptr
  store ptr %r1141, ptr %r1140
  store i64 0, ptr %r1142
  br i1 true, label %if_t_291, label %if_e_292
if_t_291:
  %r1143 = load ptr, ptr %r4
  %r1144 = load ptr, ptr %r1136
  %r1145 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1143, ptr %r1144)
  store ptr %r1145, ptr %r1146
  %r1147 = load ptr, ptr %r1146
  %r1148 = getelementptr inbounds i8, ptr %r1147, i64 16
  %r1149 = load ptr, ptr %r1148
  call void @bs_inc_rc(ptr %r1149)
  store ptr %r1149, ptr %r4
  %r1150 = load ptr, ptr %r1140
  store i64 0, ptr %r1151
  %r1152 = getelementptr inbounds i8, ptr %r1150, i64 16
  %r1153 = load i64, ptr %r1152
  %r1154 = icmp eq i64 %r1153, 15
  br i1 %r1154, label %m_arm_295, label %m_next_296
m_arm_295:
  %r1155 = getelementptr inbounds i8, ptr %r1150, i64 24
  %r1156 = load i64, ptr %r1155
  %r1158 = inttoptr i64 %r1156 to ptr
  store ptr %r1158, ptr %r1157
  store i64 0, ptr %r1159
  br i1 true, label %if_t_297, label %if_e_298
if_t_297:
  %r1160 = load ptr, ptr %r4
  %r1161 = getelementptr inbounds i8, ptr %r1160, i64 80
  %r1162 = load ptr, ptr %r1161
  %r1163 = load ptr, ptr %r1157
  %r1164 = call i8 @bs_map_has(ptr %r1162, ptr %r1163)
  %r1165 = icmp ne i8 %r1164, 0
  store i64 0, ptr %r1166
  br i1 %r1165, label %if_t_300, label %if_e_301
if_t_300:
  %r1167 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1168 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1168)
  %r1169 = getelementptr inbounds i8, ptr %r1167, i64 16
  store ptr %r1168, ptr %r1169
  %r1170 = load ptr, ptr %r4
  %r1171 = getelementptr inbounds i8, ptr %r1170, i64 80
  %r1172 = load ptr, ptr %r1171
  %r1173 = load ptr, ptr %r1157
  %r1174 = call ptr @bs_map_get(ptr %r1172, ptr %r1173)
  %r1175 = getelementptr inbounds i8, ptr %r1174, i64 16
  %r1176 = load i64, ptr %r1175
  %r1177 = icmp eq i64 %r1176, 0
  br i1 %r1177, label %coal_fb_303, label %coal_ok_304
coal_fb_303:
  store ptr @.str_4, ptr %r1178
  br label %coal_end_305
coal_ok_304:
  %r1179 = getelementptr inbounds i8, ptr %r1174, i64 24
  %r1180 = load i64, ptr %r1179
  %r1181 = inttoptr i64 %r1180 to ptr
  store ptr %r1181, ptr %r1178
  br label %coal_end_305
coal_end_305:
  %r1182 = load ptr, ptr %r1178
  call void @bs_inc_rc(ptr %r1182)
  %r1183 = getelementptr inbounds i8, ptr %r1167, i64 24
  store ptr %r1182, ptr %r1183
  %r1184 = load ptr, ptr %r1146
  %r1185 = icmp ne ptr %r1184, %r1167
  br i1 %r1185, label %arc_d_306, label %arc_s_307
arc_d_306:
  call void @bs_dec_rc(ptr %r1184)
  br label %arc_s_307
arc_s_307:
  %r1186 = load ptr, ptr %r4
  %r1187 = icmp ne ptr %r1186, %r1167
  br i1 %r1187, label %arc_d_308, label %arc_s_309
arc_d_308:
  call void @bs_dec_rc(ptr %r1186)
  br label %arc_s_309
arc_s_309:
  ret ptr %r1167
if_e_301:
  br label %if_x_302
if_x_302:
  %r1188 = load i64, ptr %r1166
  %r1189 = inttoptr i64 %r1188 to ptr
  %r1190 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1191 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1191)
  %r1192 = getelementptr inbounds i8, ptr %r1190, i64 16
  store ptr %r1191, ptr %r1192
  call void @bs_inc_rc(ptr @.str_4)
  %r1193 = getelementptr inbounds i8, ptr %r1190, i64 24
  store ptr @.str_4, ptr %r1193
  %r1194 = ptrtoint ptr %r1190 to i64
  store i64 %r1194, ptr %r1159
  br label %if_x_299
if_e_298:
  br label %if_x_299
if_x_299:
  %r1195 = load i64, ptr %r1159
  %r1196 = inttoptr i64 %r1195 to ptr
  %r1197 = ptrtoint ptr %r1196 to i64
  store i64 %r1197, ptr %r1151
  br label %m_end_294
m_next_296:
  %r1198 = getelementptr inbounds i8, ptr %r1150, i64 16
  %r1199 = load i64, ptr %r1198
  %r1200 = icmp eq i64 %r1199, 18
  br i1 %r1200, label %m_arm_310, label %m_next_311
m_arm_310:
  %r1201 = getelementptr inbounds i8, ptr %r1150, i64 24
  %r1202 = load i64, ptr %r1201
  %r1204 = inttoptr i64 %r1202 to ptr
  store ptr %r1204, ptr %r1203
  %r1205 = getelementptr inbounds i8, ptr %r1150, i64 32
  %r1206 = load i64, ptr %r1205
  %r1208 = inttoptr i64 %r1206 to ptr
  store ptr %r1208, ptr %r1207
  store i64 0, ptr %r1209
  br i1 true, label %if_t_312, label %if_e_313
if_t_312:
  %r1210 = call ptr @bs_list_alloc(i64 1)
  %r1211 = getelementptr inbounds i8, ptr %r1210, i64 24
  %r1212 = load ptr, ptr %r1211
  %r1213 = load ptr, ptr %r1136
  call void @bs_inc_rc(ptr %r1213)
  %r1214 = ptrtoint ptr %r1213 to i64
  %r1215 = getelementptr inbounds i64, ptr %r1212, i64 0
  store i64 %r1214, ptr %r1215
  store ptr %r1210, ptr %r1216
  %r1217 = load ptr, ptr %r1207
  %r1218 = getelementptr inbounds i8, ptr %r1217, i64 12
  %r1219 = load i32, ptr %r1218
  %r1220 = zext i32 %r1219 to i64
  %r1221 = getelementptr inbounds i8, ptr %r1217, i64 24
  %r1222 = load ptr, ptr %r1221
  store i64 0, ptr %r1223
  br label %f_c_315
f_c_315:
  %r1225 = load i64, ptr %r1223
  %r1226 = icmp slt i64 %r1225, %r1220
  br i1 %r1226, label %f_b_316, label %f_e_318
f_b_316:
  %r1227 = getelementptr inbounds i64, ptr %r1222, i64 %r1225
  %r1228 = load i64, ptr %r1227
  %r1229 = inttoptr i64 %r1228 to ptr
  store ptr %r1229, ptr %r1224
  %r1230 = load ptr, ptr %r1216
  %r1231 = load ptr, ptr %r1224
  call void @bs_inc_rc(ptr %r1231)
  %r1232 = ptrtoint ptr %r1231 to i64
  %r1233 = call ptr @bs_list_push(ptr %r1230, i64 %r1232)
  store ptr %r1233, ptr %r1216
  br label %f_s_317
f_s_317:
  %r1234 = add i64 %r1225, 1
  store i64 %r1234, ptr %r1223
  br label %f_c_315
f_e_318:
  %r1235 = load ptr, ptr %r4
  %r1236 = load ptr, ptr %r1203
  %r1237 = load ptr, ptr %r1216
  %r1238 = call ptr @bs_fn_core_check_bs_check_call(ptr %r1235, ptr %r1236, ptr %r1237)
  %r1239 = load ptr, ptr %r1216
  %r1240 = icmp ne ptr %r1239, %r1238
  br i1 %r1240, label %arc_d_319, label %arc_s_320
arc_d_319:
  call void @bs_dec_rc(ptr %r1239)
  br label %arc_s_320
arc_s_320:
  %r1241 = ptrtoint ptr %r1238 to i64
  store i64 %r1241, ptr %r1209
  br label %if_x_314
if_e_313:
  br label %if_x_314
if_x_314:
  %r1242 = load i64, ptr %r1209
  %r1243 = inttoptr i64 %r1242 to ptr
  %r1244 = ptrtoint ptr %r1243 to i64
  store i64 %r1244, ptr %r1151
  br label %m_end_294
m_next_311:
  %r1245 = load ptr, ptr %r4
  %r1246 = load ptr, ptr %r1140
  %r1247 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1245, ptr %r1246)
  %r1248 = ptrtoint ptr %r1247 to i64
  store i64 %r1248, ptr %r1151
  br label %m_end_294
m_end_294:
  %r1249 = load i64, ptr %r1151
  %r1250 = inttoptr i64 %r1249 to ptr
  call void @bs_inc_rc(ptr %r1250)
  %r1251 = load ptr, ptr %r1146
  %r1252 = icmp ne ptr %r1251, %r1250
  br i1 %r1252, label %arc_d_321, label %arc_s_322
arc_d_321:
  call void @bs_dec_rc(ptr %r1251)
  br label %arc_s_322
arc_s_322:
  %r1253 = ptrtoint ptr %r1250 to i64
  store i64 %r1253, ptr %r1142
  br label %if_x_293
if_e_292:
  br label %if_x_293
if_x_293:
  %r1254 = load i64, ptr %r1142
  %r1255 = inttoptr i64 %r1254 to ptr
  %r1256 = ptrtoint ptr %r1255 to i64
  store i64 %r1256, ptr %r6
  br label %m_end_1
m_next_290:
  %r1257 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1258 = load i64, ptr %r1257
  %r1259 = icmp eq i64 %r1258, 27
  br i1 %r1259, label %m_arm_323, label %m_next_324
m_arm_323:
  %r1260 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1261 = load i64, ptr %r1260
  %r1263 = inttoptr i64 %r1261 to ptr
  store ptr %r1263, ptr %r1262
  %r1264 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1265 = load i64, ptr %r1264
  %r1267 = inttoptr i64 %r1265 to ptr
  store ptr %r1267, ptr %r1266
  store i64 0, ptr %r1268
  br i1 true, label %if_t_325, label %if_e_326
if_t_325:
  %r1269 = load ptr, ptr %r4
  %r1270 = getelementptr inbounds i8, ptr %r1269, i64 56
  %r1271 = load ptr, ptr %r1270
  store ptr %r1271, ptr %r1272
  call void @bs_inc_rc(ptr %r1271)
  %r1273 = load ptr, ptr %r4
  %r1274 = call ptr @bs_record_reuse(ptr %r1273, i64 13)
  %r1275 = load ptr, ptr %r4
  %r1276 = getelementptr inbounds i8, ptr %r1275, i64 56
  %r1277 = load ptr, ptr %r1276
  %r1278 = load ptr, ptr %r1262
  call void @bs_inc_rc(ptr @.str_4)
  %r1279 = ptrtoint ptr @.str_4 to i64
  %r1280 = call ptr @bs_map_set(ptr %r1277, ptr %r1278, i64 %r1279)
  call void @bs_inc_rc(ptr %r1280)
  %r1281 = getelementptr inbounds i8, ptr %r1274, i64 56
  store ptr %r1280, ptr %r1281
  call void @bs_inc_rc(ptr %r1274)
  store ptr %r1274, ptr %r4
  %r1282 = load ptr, ptr %r4
  %r1283 = load ptr, ptr %r1266
  %r1284 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1282, ptr %r1283)
  store ptr %r1284, ptr %r1285
  %r1286 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1287 = load ptr, ptr %r1285
  %r1288 = getelementptr inbounds i8, ptr %r1287, i64 16
  %r1289 = load ptr, ptr %r1288
  %r1290 = call ptr @bs_record_reuse(ptr %r1289, i64 13)
  %r1291 = load ptr, ptr %r1272
  call void @bs_inc_rc(ptr %r1291)
  %r1292 = getelementptr inbounds i8, ptr %r1290, i64 56
  store ptr %r1291, ptr %r1292
  call void @bs_inc_rc(ptr %r1290)
  %r1293 = getelementptr inbounds i8, ptr %r1286, i64 16
  store ptr %r1290, ptr %r1293
  %r1294 = load ptr, ptr %r1285
  %r1295 = getelementptr inbounds i8, ptr %r1294, i64 24
  %r1296 = load ptr, ptr %r1295
  call void @bs_inc_rc(ptr %r1296)
  %r1297 = getelementptr inbounds i8, ptr %r1286, i64 24
  store ptr %r1296, ptr %r1297
  %r1298 = load ptr, ptr %r1285
  %r1299 = icmp ne ptr %r1298, %r1286
  br i1 %r1299, label %arc_d_328, label %arc_s_329
arc_d_328:
  call void @bs_dec_rc(ptr %r1298)
  br label %arc_s_329
arc_s_329:
  %r1300 = load ptr, ptr %r1272
  %r1301 = icmp ne ptr %r1300, %r1286
  br i1 %r1301, label %arc_d_330, label %arc_s_331
arc_d_330:
  call void @bs_dec_rc(ptr %r1300)
  br label %arc_s_331
arc_s_331:
  %r1302 = ptrtoint ptr %r1286 to i64
  store i64 %r1302, ptr %r1268
  br label %if_x_327
if_e_326:
  br label %if_x_327
if_x_327:
  %r1303 = load i64, ptr %r1268
  %r1304 = inttoptr i64 %r1303 to ptr
  %r1305 = ptrtoint ptr %r1304 to i64
  store i64 %r1305, ptr %r6
  br label %m_end_1
m_next_324:
  %r1306 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1307 = load i64, ptr %r1306
  %r1308 = icmp eq i64 %r1307, 18
  br i1 %r1308, label %m_arm_332, label %m_next_333
m_arm_332:
  %r1309 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1310 = load i64, ptr %r1309
  %r1312 = inttoptr i64 %r1310 to ptr
  store ptr %r1312, ptr %r1311
  %r1313 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1314 = load i64, ptr %r1313
  %r1316 = inttoptr i64 %r1314 to ptr
  store ptr %r1316, ptr %r1315
  %r1317 = load ptr, ptr %r4
  %r1318 = load ptr, ptr %r1311
  %r1319 = load ptr, ptr %r1315
  %r1320 = call ptr @bs_fn_core_check_bs_check_call(ptr %r1317, ptr %r1318, ptr %r1319)
  %r1321 = ptrtoint ptr %r1320 to i64
  store i64 %r1321, ptr %r6
  br label %m_end_1
m_next_333:
  %r1322 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1323 = load i64, ptr %r1322
  %r1324 = icmp eq i64 %r1323, 28
  br i1 %r1324, label %m_arm_334, label %m_next_335
m_arm_334:
  %r1325 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1326 = load i64, ptr %r1325
  %r1328 = inttoptr i64 %r1326 to ptr
  store ptr %r1328, ptr %r1327
  %r1329 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1330 = load i64, ptr %r1329
  %r1332 = inttoptr i64 %r1330 to ptr
  store ptr %r1332, ptr %r1331
  %r1333 = getelementptr inbounds i8, ptr %r5, i64 40
  %r1334 = load i64, ptr %r1333
  %r1336 = inttoptr i64 %r1334 to ptr
  store ptr %r1336, ptr %r1335
  store i64 0, ptr %r1337
  br i1 true, label %if_t_336, label %if_e_337
if_t_336:
  %r1338 = load ptr, ptr %r4
  %r1339 = load ptr, ptr %r1327
  %r1340 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1338, ptr %r1339)
  store ptr %r1340, ptr %r1341
  %r1342 = load ptr, ptr %r1341
  %r1343 = getelementptr inbounds i8, ptr %r1342, i64 16
  %r1344 = load ptr, ptr %r1343
  %r1345 = load ptr, ptr %r1331
  %r1346 = call ptr @bs_fn_core_check_bs_check_block(ptr %r1344, ptr %r1345)
  store ptr %r1346, ptr %r1347
  %r1348 = load ptr, ptr %r1347
  %r1349 = getelementptr inbounds i8, ptr %r1348, i64 16
  %r1350 = load ptr, ptr %r1349
  %r1351 = load ptr, ptr %r1335
  %r1352 = call ptr @bs_fn_core_check_bs_check_block(ptr %r1350, ptr %r1351)
  store ptr %r1352, ptr %r1353
  %r1355 = load ptr, ptr %r1347
  %r1356 = getelementptr inbounds i8, ptr %r1355, i64 24
  %r1357 = load ptr, ptr %r1356
  %r1358 = call i8 @bs_str_eq(ptr %r1357, ptr @.str_3)
  %r1359 = icmp eq i8 %r1358, 0
  store i1 %r1359, ptr %r1354
  br i1 %r1359, label %sc_rhs_339, label %sc_end_340
sc_rhs_339:
  %r1360 = load ptr, ptr %r1347
  %r1361 = getelementptr inbounds i8, ptr %r1360, i64 24
  %r1362 = load ptr, ptr %r1361
  %r1363 = call i8 @bs_str_eq(ptr %r1362, ptr @.str_5)
  %r1364 = icmp eq i8 %r1363, 0
  store i1 %r1364, ptr %r1354
  br label %sc_end_340
sc_end_340:
  %r1365 = load i1, ptr %r1354
  store i64 0, ptr %r1366
  br i1 %r1365, label %if_t_341, label %if_e_342
if_t_341:
  %r1367 = load ptr, ptr %r1347
  %r1368 = getelementptr inbounds i8, ptr %r1367, i64 24
  %r1369 = load ptr, ptr %r1368
  %r1370 = ptrtoint ptr %r1369 to i64
  store i64 %r1370, ptr %r1366
  br label %if_x_343
if_e_342:
  %r1371 = load ptr, ptr %r1353
  %r1372 = getelementptr inbounds i8, ptr %r1371, i64 24
  %r1373 = load ptr, ptr %r1372
  %r1374 = ptrtoint ptr %r1373 to i64
  store i64 %r1374, ptr %r1366
  br label %if_x_343
if_x_343:
  %r1375 = load i64, ptr %r1366
  %r1376 = inttoptr i64 %r1375 to ptr
  store ptr %r1376, ptr %r1377
  call void @bs_inc_rc(ptr %r1376)
  %r1378 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1379 = load ptr, ptr %r1353
  %r1380 = getelementptr inbounds i8, ptr %r1379, i64 16
  %r1381 = load ptr, ptr %r1380
  call void @bs_inc_rc(ptr %r1381)
  %r1382 = getelementptr inbounds i8, ptr %r1378, i64 16
  store ptr %r1381, ptr %r1382
  %r1383 = load ptr, ptr %r1377
  call void @bs_inc_rc(ptr %r1383)
  %r1384 = getelementptr inbounds i8, ptr %r1378, i64 24
  store ptr %r1383, ptr %r1384
  %r1385 = load ptr, ptr %r1377
  %r1386 = icmp ne ptr %r1385, %r1378
  br i1 %r1386, label %arc_d_344, label %arc_s_345
arc_d_344:
  call void @bs_dec_rc(ptr %r1385)
  br label %arc_s_345
arc_s_345:
  %r1387 = load ptr, ptr %r1353
  %r1388 = icmp ne ptr %r1387, %r1378
  br i1 %r1388, label %arc_d_346, label %arc_s_347
arc_d_346:
  call void @bs_dec_rc(ptr %r1387)
  br label %arc_s_347
arc_s_347:
  %r1389 = load ptr, ptr %r1347
  %r1390 = icmp ne ptr %r1389, %r1378
  br i1 %r1390, label %arc_d_348, label %arc_s_349
arc_d_348:
  call void @bs_dec_rc(ptr %r1389)
  br label %arc_s_349
arc_s_349:
  %r1391 = load ptr, ptr %r1341
  %r1392 = icmp ne ptr %r1391, %r1378
  br i1 %r1392, label %arc_d_350, label %arc_s_351
arc_d_350:
  call void @bs_dec_rc(ptr %r1391)
  br label %arc_s_351
arc_s_351:
  %r1393 = ptrtoint ptr %r1378 to i64
  store i64 %r1393, ptr %r1337
  br label %if_x_338
if_e_337:
  br label %if_x_338
if_x_338:
  %r1394 = load i64, ptr %r1337
  %r1395 = inttoptr i64 %r1394 to ptr
  %r1396 = ptrtoint ptr %r1395 to i64
  store i64 %r1396, ptr %r6
  br label %m_end_1
m_next_335:
  %r1397 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1398 = load i64, ptr %r1397
  %r1399 = icmp eq i64 %r1398, 29
  br i1 %r1399, label %m_arm_352, label %m_next_353
m_arm_352:
  %r1400 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1401 = load i64, ptr %r1400
  %r1403 = inttoptr i64 %r1401 to ptr
  store ptr %r1403, ptr %r1402
  %r1404 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1405 = load i64, ptr %r1404
  %r1407 = inttoptr i64 %r1405 to ptr
  store ptr %r1407, ptr %r1406
  %r1408 = getelementptr inbounds i8, ptr %r5, i64 40
  %r1409 = load i64, ptr %r1408
  %r1411 = inttoptr i64 %r1409 to ptr
  store ptr %r1411, ptr %r1410
  store i64 0, ptr %r1412
  br i1 true, label %if_t_354, label %if_e_355
if_t_354:
  %r1413 = load ptr, ptr %r4
  %r1414 = load ptr, ptr %r1402
  %r1415 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1413, ptr %r1414)
  store ptr %r1415, ptr %r1416
  %r1417 = load ptr, ptr %r1416
  %r1418 = getelementptr inbounds i8, ptr %r1417, i64 16
  %r1419 = load ptr, ptr %r1418
  call void @bs_inc_rc(ptr %r1419)
  store ptr %r1419, ptr %r4
  %r1420 = load ptr, ptr %r4
  %r1421 = getelementptr inbounds i8, ptr %r1420, i64 104
  %r1422 = load ptr, ptr %r1421
  %r1423 = load ptr, ptr %r1416
  %r1424 = getelementptr inbounds i8, ptr %r1423, i64 24
  %r1425 = load ptr, ptr %r1424
  %r1426 = call i8 @bs_map_has(ptr %r1422, ptr %r1425)
  %r1427 = icmp ne i8 %r1426, 0
  store i64 0, ptr %r1428
  br i1 %r1427, label %if_t_357, label %if_e_358
if_t_357:
  %r1429 = load ptr, ptr %r4
  %r1430 = getelementptr inbounds i8, ptr %r1429, i64 104
  %r1431 = load ptr, ptr %r1430
  %r1432 = load ptr, ptr %r1416
  %r1433 = getelementptr inbounds i8, ptr %r1432, i64 24
  %r1434 = load ptr, ptr %r1433
  %r1435 = call ptr @bs_map_get(ptr %r1431, ptr %r1434)
  %r1436 = getelementptr inbounds i8, ptr %r1435, i64 16
  %r1437 = load i64, ptr %r1436
  %r1438 = icmp eq i64 %r1437, 0
  br i1 %r1438, label %coal_fb_360, label %coal_ok_361
coal_fb_360:
  %r1440 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1440, ptr %r1439
  br label %coal_end_362
coal_ok_361:
  %r1441 = getelementptr inbounds i8, ptr %r1435, i64 24
  %r1442 = load i64, ptr %r1441
  %r1443 = inttoptr i64 %r1442 to ptr
  store ptr %r1443, ptr %r1439
  br label %coal_end_362
coal_end_362:
  %r1444 = load ptr, ptr %r1439
  store ptr %r1444, ptr %r1445
  call void @bs_inc_rc(ptr %r1444)
  store i1 false, ptr %r1446
  %r1447 = load ptr, ptr %r1406
  %r1448 = getelementptr inbounds i8, ptr %r1447, i64 12
  %r1449 = load i32, ptr %r1448
  %r1450 = zext i32 %r1449 to i64
  %r1451 = getelementptr inbounds i8, ptr %r1447, i64 24
  %r1452 = load ptr, ptr %r1451
  store i64 0, ptr %r1453
  br label %f_c_363
f_c_363:
  %r1455 = load i64, ptr %r1453
  %r1456 = icmp slt i64 %r1455, %r1450
  br i1 %r1456, label %f_b_364, label %f_e_366
f_b_364:
  %r1457 = getelementptr inbounds i64, ptr %r1452, i64 %r1455
  %r1458 = load i64, ptr %r1457
  %r1459 = inttoptr i64 %r1458 to ptr
  store ptr %r1459, ptr %r1454
  %r1460 = load ptr, ptr %r1454
  %r1461 = call ptr @bs_str_trim(ptr %r1460)
  store ptr %r1461, ptr %r1462
  %r1463 = load ptr, ptr %r1462
  %r1464 = call i8 @bs_str_eq(ptr %r1463, ptr @.str_49)
  %r1465 = icmp ne i8 %r1464, 0
  store i64 0, ptr %r1466
  br i1 %r1465, label %if_t_367, label %if_e_368
if_t_367:
  store i1 true, ptr %r1446
  br label %f_e_366
if_e_368:
  br label %if_x_369
if_x_369:
  %r1467 = load i64, ptr %r1466
  %r1468 = load ptr, ptr %r1462
  call void @bs_dec_rc(ptr %r1468)
  br label %f_s_365
f_s_365:
  %r1469 = add i64 %r1455, 1
  store i64 %r1469, ptr %r1453
  br label %f_c_363
f_e_366:
  %r1470 = load i1, ptr %r1446
  %r1472 = xor i1 %r1470, true
  store i64 0, ptr %r1473
  br i1 %r1472, label %if_t_370, label %if_e_371
if_t_370:
  %r1474 = load ptr, ptr %r1445
  %r1475 = getelementptr inbounds i8, ptr %r1474, i64 12
  %r1476 = load i32, ptr %r1475
  %r1477 = zext i32 %r1476 to i64
  %r1478 = getelementptr inbounds i8, ptr %r1474, i64 24
  %r1479 = load ptr, ptr %r1478
  store i64 0, ptr %r1480
  br label %f_c_373
f_c_373:
  %r1482 = load i64, ptr %r1480
  %r1483 = icmp slt i64 %r1482, %r1477
  br i1 %r1483, label %f_b_374, label %f_e_376
f_b_374:
  %r1484 = getelementptr inbounds i64, ptr %r1479, i64 %r1482
  %r1485 = load i64, ptr %r1484
  %r1486 = inttoptr i64 %r1485 to ptr
  store ptr %r1486, ptr %r1481
  store i1 false, ptr %r1487
  %r1488 = load ptr, ptr %r1406
  %r1489 = getelementptr inbounds i8, ptr %r1488, i64 12
  %r1490 = load i32, ptr %r1489
  %r1491 = zext i32 %r1490 to i64
  %r1492 = getelementptr inbounds i8, ptr %r1488, i64 24
  %r1493 = load ptr, ptr %r1492
  store i64 0, ptr %r1494
  br label %f_c_377
f_c_377:
  %r1496 = load i64, ptr %r1494
  %r1497 = icmp slt i64 %r1496, %r1491
  br i1 %r1497, label %f_b_378, label %f_e_380
f_b_378:
  %r1498 = getelementptr inbounds i64, ptr %r1493, i64 %r1496
  %r1499 = load i64, ptr %r1498
  %r1500 = inttoptr i64 %r1499 to ptr
  store ptr %r1500, ptr %r1495
  %r1501 = load ptr, ptr %r1495
  %r1502 = call ptr @bs_str_trim(ptr %r1501)
  store ptr %r1502, ptr %r1503
  %r1507 = load ptr, ptr %r1503
  %r1508 = load ptr, ptr %r1481
  %r1509 = call i8 @bs_str_eq(ptr %r1507, ptr %r1508)
  %r1510 = icmp ne i8 %r1509, 0
  store i1 %r1510, ptr %r1506
  br i1 %r1510, label %sc_end_382, label %sc_rhs_381
sc_rhs_381:
  %r1511 = load ptr, ptr %r1503
  %r1512 = load ptr, ptr %r1416
  %r1513 = getelementptr inbounds i8, ptr %r1512, i64 24
  %r1514 = load ptr, ptr %r1513
  %r1515 = call ptr @bs_str_concat(ptr %r1514, ptr @.str_42)
  %r1516 = load ptr, ptr %r1481
  %r1517 = call ptr @bs_str_concat(ptr %r1515, ptr %r1516)
  %r1518 = call i8 @bs_str_eq(ptr %r1511, ptr %r1517)
  %r1519 = icmp ne i8 %r1518, 0
  store i1 %r1519, ptr %r1506
  br label %sc_end_382
sc_end_382:
  %r1520 = load i1, ptr %r1506
  store i1 %r1520, ptr %r1505
  br i1 %r1520, label %sc_end_384, label %sc_rhs_383
sc_rhs_383:
  %r1521 = load ptr, ptr %r1503
  %r1522 = load ptr, ptr %r1481
  %r1523 = call ptr @bs_str_concat(ptr %r1522, ptr @.str_50)
  %r1524 = call i8 @bs_str_starts_with(ptr %r1521, ptr %r1523)
  %r1525 = icmp ne i8 %r1524, 0
  store i1 %r1525, ptr %r1505
  br label %sc_end_384
sc_end_384:
  %r1526 = load i1, ptr %r1505
  store i1 %r1526, ptr %r1504
  br i1 %r1526, label %sc_end_386, label %sc_rhs_385
sc_rhs_385:
  %r1527 = load ptr, ptr %r1503
  %r1528 = load ptr, ptr %r1416
  %r1529 = getelementptr inbounds i8, ptr %r1528, i64 24
  %r1530 = load ptr, ptr %r1529
  %r1531 = call ptr @bs_str_concat(ptr %r1530, ptr @.str_42)
  %r1532 = load ptr, ptr %r1481
  %r1533 = call ptr @bs_str_concat(ptr %r1531, ptr %r1532)
  %r1534 = call ptr @bs_str_concat(ptr %r1533, ptr @.str_50)
  %r1535 = call i8 @bs_str_starts_with(ptr %r1527, ptr %r1534)
  %r1536 = icmp ne i8 %r1535, 0
  store i1 %r1536, ptr %r1504
  br label %sc_end_386
sc_end_386:
  %r1537 = load i1, ptr %r1504
  store i64 0, ptr %r1538
  br i1 %r1537, label %if_t_387, label %if_e_388
if_t_387:
  store i1 true, ptr %r1487
  br label %f_e_380
if_e_388:
  br label %if_x_389
if_x_389:
  %r1539 = load i64, ptr %r1538
  %r1540 = load ptr, ptr %r1503
  call void @bs_dec_rc(ptr %r1540)
  br label %f_s_379
f_s_379:
  %r1541 = add i64 %r1496, 1
  store i64 %r1541, ptr %r1494
  br label %f_c_377
f_e_380:
  %r1542 = load i1, ptr %r1487
  %r1544 = xor i1 %r1542, true
  store i64 0, ptr %r1545
  br i1 %r1544, label %if_t_390, label %if_e_391
if_t_390:
  %r1546 = load ptr, ptr %r4
  %r1547 = load ptr, ptr %r4
  %r1548 = getelementptr inbounds i8, ptr %r1547, i64 16
  %r1549 = load ptr, ptr %r1548
  %r1550 = call ptr @bs_str_concat(ptr @.str_51, ptr %r1549)
  %r1551 = call ptr @bs_str_concat(ptr %r1550, ptr @.str_44)
  %r1552 = load ptr, ptr %r4
  %r1553 = getelementptr inbounds i8, ptr %r1552, i64 24
  %r1554 = load ptr, ptr %r1553
  %r1555 = call ptr @bs_str_concat(ptr %r1551, ptr %r1554)
  %r1556 = call ptr @bs_str_concat(ptr %r1555, ptr @.str_52)
  %r1557 = load ptr, ptr %r1416
  %r1558 = getelementptr inbounds i8, ptr %r1557, i64 24
  %r1559 = load ptr, ptr %r1558
  %r1560 = call ptr @bs_str_concat(ptr %r1556, ptr %r1559)
  %r1561 = call ptr @bs_str_concat(ptr %r1560, ptr @.str_53)
  %r1562 = load ptr, ptr %r1416
  %r1563 = getelementptr inbounds i8, ptr %r1562, i64 24
  %r1564 = load ptr, ptr %r1563
  %r1565 = call ptr @bs_str_concat(ptr %r1561, ptr %r1564)
  %r1566 = call ptr @bs_str_concat(ptr %r1565, ptr @.str_42)
  %r1567 = load ptr, ptr %r1481
  %r1568 = call ptr @bs_str_concat(ptr %r1566, ptr %r1567)
  %r1569 = call ptr @bs_str_concat(ptr %r1568, ptr @.str_47)
  %r1570 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1546, ptr %r1569)
  store ptr %r1570, ptr %r4
  store i64 0, ptr %r1545
  br label %if_x_392
if_e_391:
  br label %if_x_392
if_x_392:
  %r1571 = load i64, ptr %r1545
  br label %f_s_375
f_s_375:
  %r1572 = add i64 %r1482, 1
  store i64 %r1572, ptr %r1480
  br label %f_c_373
f_e_376:
  store i64 0, ptr %r1473
  br label %if_x_372
if_e_371:
  br label %if_x_372
if_x_372:
  %r1573 = load i64, ptr %r1473
  %r1574 = load ptr, ptr %r1445
  call void @bs_dec_rc(ptr %r1574)
  store i64 %r1573, ptr %r1428
  br label %if_x_359
if_e_358:
  br label %if_x_359
if_x_359:
  %r1575 = load i64, ptr %r1428
  store ptr @.str_4, ptr %r1576
  store i64 0, ptr %r1577
  br label %w_c_393
w_c_393:
  %r1578 = load i64, ptr %r1577
  %r1579 = load ptr, ptr %r1410
  %r1580 = getelementptr inbounds i8, ptr %r1579, i64 12
  %r1581 = load i32, ptr %r1580
  %r1582 = zext i32 %r1581 to i64
  %r1583 = icmp slt i64 %r1578, %r1582
  br i1 %r1583, label %w_b_394, label %w_e_395
w_b_394:
  %r1584 = load ptr, ptr %r4
  %r1585 = load ptr, ptr %r1410
  %r1586 = load i64, ptr %r1577
  %r1587 = getelementptr inbounds i8, ptr %r1585, i64 24
  %r1588 = load ptr, ptr %r1587
  %r1589 = getelementptr inbounds i64, ptr %r1588, i64 %r1586
  %r1590 = load i64, ptr %r1589
  %r1591 = inttoptr i64 %r1590 to ptr
  %r1592 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1584, ptr %r1591)
  store ptr %r1592, ptr %r1593
  %r1594 = load ptr, ptr %r1593
  %r1595 = getelementptr inbounds i8, ptr %r1594, i64 16
  %r1596 = load ptr, ptr %r1595
  call void @bs_inc_rc(ptr %r1596)
  store ptr %r1596, ptr %r4
  %r1598 = load i64, ptr %r1577
  %r1599 = icmp eq i64 %r1598, 0
  store i1 %r1599, ptr %r1597
  br i1 %r1599, label %sc_rhs_396, label %sc_end_397
sc_rhs_396:
  %r1600 = load ptr, ptr %r1593
  %r1601 = getelementptr inbounds i8, ptr %r1600, i64 24
  %r1602 = load ptr, ptr %r1601
  %r1603 = call i8 @bs_str_eq(ptr %r1602, ptr @.str_3)
  %r1604 = icmp eq i8 %r1603, 0
  store i1 %r1604, ptr %r1597
  br label %sc_end_397
sc_end_397:
  %r1605 = load i1, ptr %r1597
  store i64 0, ptr %r1606
  br i1 %r1605, label %if_t_398, label %if_e_399
if_t_398:
  %r1607 = load ptr, ptr %r1593
  %r1608 = getelementptr inbounds i8, ptr %r1607, i64 24
  %r1609 = load ptr, ptr %r1608
  call void @bs_inc_rc(ptr %r1609)
  store ptr %r1609, ptr %r1576
  store i64 0, ptr %r1606
  br label %if_x_400
if_e_399:
  br label %if_x_400
if_x_400:
  %r1610 = load i64, ptr %r1606
  %r1611 = load i64, ptr %r1577
  %r1612 = add i64 %r1611, 1
  store i64 %r1612, ptr %r1577
  %r1613 = load ptr, ptr %r1593
  call void @bs_dec_rc(ptr %r1613)
  br label %w_c_393
w_e_395:
  %r1614 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1615 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1615)
  %r1616 = getelementptr inbounds i8, ptr %r1614, i64 16
  store ptr %r1615, ptr %r1616
  %r1617 = load ptr, ptr %r1576
  call void @bs_inc_rc(ptr %r1617)
  %r1618 = getelementptr inbounds i8, ptr %r1614, i64 24
  store ptr %r1617, ptr %r1618
  %r1619 = load ptr, ptr %r1416
  %r1620 = icmp ne ptr %r1619, %r1614
  br i1 %r1620, label %arc_d_401, label %arc_s_402
arc_d_401:
  call void @bs_dec_rc(ptr %r1619)
  br label %arc_s_402
arc_s_402:
  %r1621 = ptrtoint ptr %r1614 to i64
  store i64 %r1621, ptr %r1412
  br label %if_x_356
if_e_355:
  br label %if_x_356
if_x_356:
  %r1622 = load i64, ptr %r1412
  %r1623 = inttoptr i64 %r1622 to ptr
  %r1624 = ptrtoint ptr %r1623 to i64
  store i64 %r1624, ptr %r6
  br label %m_end_1
m_next_353:
  br label %m_end_1
m_end_1:
  %r1625 = load i64, ptr %r6
  %r1626 = inttoptr i64 %r1625 to ptr
  call void @bs_inc_rc(ptr %r1626)
  %r1627 = load ptr, ptr %r4
  %r1628 = icmp ne ptr %r1627, %r1626
  br i1 %r1628, label %arc_d_403, label %arc_s_404
arc_d_403:
  call void @bs_dec_rc(ptr %r1627)
  br label %arc_s_404
arc_s_404:
  ret ptr %r1626
}

define ptr @bs_fn_core_check_bs_check_call(ptr %arg_ctx, ptr %arg_callee, ptr %arg_args) {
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
  %r32 = alloca i64
  %r33 = alloca i1
  %r45 = alloca i64
  %r75 = alloca i64
  %r76 = alloca ptr
  %r85 = alloca ptr
  %r91 = alloca i1
  %r99 = alloca i64
  %r108 = alloca i1
  %r116 = alloca i64
  %r125 = alloca i1
  %r129 = alloca i1
  %r138 = alloca i64
  %r147 = alloca i1
  %r155 = alloca i64
  %r164 = alloca i1
  %r172 = alloca i64
  %r181 = alloca i1
  %r189 = alloca i64
  %r198 = alloca i1
  %r206 = alloca i64
  %r215 = alloca i1
  %r219 = alloca i1
  %r228 = alloca i64
  %r237 = alloca i1
  %r245 = alloca i64
  %r257 = alloca i64
  %r266 = alloca i1
  %r270 = alloca i1
  %r271 = alloca i1
  %r284 = alloca i64
  %r293 = alloca i1
  %r297 = alloca i1
  %r298 = alloca i1
  %r311 = alloca i64
  %r320 = alloca i1
  %r328 = alloca i64
  %r337 = alloca i1
  %r345 = alloca i64
  %r354 = alloca i1
  %r362 = alloca i64
  %r371 = alloca i1
  %r379 = alloca i64
  %r388 = alloca i1
  %r392 = alloca i1
  %r401 = alloca i64
  %r410 = alloca i1
  %r418 = alloca i64
  %r427 = alloca i1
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
  %r566 = alloca i64
  %r578 = alloca i64
  %r590 = alloca i64
  %r602 = alloca i64
  %r611 = alloca i1
  %r619 = alloca i64
  %r628 = alloca i1
  %r632 = alloca i1
  %r633 = alloca i1
  %r646 = alloca i64
  %r655 = alloca i1
  %r663 = alloca i64
  %r672 = alloca i1
  %r680 = alloca i64
  %r692 = alloca i64
  %r705 = alloca ptr
  %r712 = alloca i64
  %r724 = alloca ptr
  %r739 = alloca i64
  %r746 = alloca ptr
  %r756 = alloca i64
  %r757 = alloca ptr
  %r766 = alloca ptr
  %r772 = alloca i1
  %r773 = alloca i1
  %r774 = alloca i1
  %r775 = alloca i1
  %r795 = alloca i64
  %r806 = alloca i1
  %r816 = alloca i64
  %r827 = alloca i1
  %r837 = alloca i64
  %r848 = alloca i1
  %r852 = alloca i1
  %r865 = alloca i64
  %r876 = alloca i1
  %r886 = alloca i64
  %r897 = alloca i1
  %r901 = alloca i1
  %r902 = alloca i1
  %r921 = alloca i64
  %r932 = alloca i1
  %r940 = alloca i64
  %r951 = alloca i1
  %r952 = alloca i1
  %r956 = alloca i1
  %r967 = alloca i1
  %r978 = alloca i64
  %r989 = alloca i1
  %r999 = alloca i64
  %r1010 = alloca i1
  %r1020 = alloca i64
  %r1031 = alloca i1
  %r1032 = alloca i1
  %r1033 = alloca i1
  %r1034 = alloca i1
  %r1035 = alloca i1
  %r1036 = alloca i1
  %r1064 = alloca i64
  %r1075 = alloca i1
  %r1076 = alloca i1
  %r1077 = alloca i1
  %r1093 = alloca i64
  %r1104 = alloca i1
  %r1105 = alloca i1
  %r1117 = alloca i64
  %r1128 = alloca i1
  %r1129 = alloca i1
  %r1130 = alloca i1
  %r1146 = alloca i64
  %r1163 = alloca i64
  %r1190 = alloca ptr
  %r1192 = alloca i64
  %r1194 = alloca ptr
  %r1201 = alloca i64
  %r1202 = alloca ptr
  %r1211 = alloca ptr
  %r1223 = alloca i1
  %r1224 = alloca i1
  %r1236 = alloca i64
  %r1253 = alloca i64
  %r1265 = alloca ptr
  %r1283 = alloca i64
  %r1292 = alloca ptr
  %r1298 = alloca ptr
  %r1308 = alloca i64
  %r1313 = alloca i64
  %r1318 = alloca i64
  %r1341 = alloca i64
  %r1367 = alloca i64
  %r1377 = alloca ptr
  %r1387 = alloca ptr
  %r1395 = alloca ptr
  %r1438 = alloca ptr
  %r1458 = alloca ptr
  %r1488 = alloca i64
  %r1495 = alloca i64
  %r1496 = alloca ptr
  %r1505 = alloca ptr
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
  %r31 = call i1 @bs_fn_core_check_bs_is_capability_ns(ptr %r30)
  store i64 0, ptr %r32
  br i1 %r31, label %if_t_13, label %if_e_14
if_t_13:
  %r34 = load ptr, ptr %r5
  %r35 = getelementptr inbounds i8, ptr %r34, i64 32
  %r36 = load i1, ptr %r35
  store i1 %r36, ptr %r33
  br i1 %r36, label %sc_end_17, label %sc_rhs_16
sc_rhs_16:
  %r37 = load ptr, ptr %r5
  %r38 = getelementptr inbounds i8, ptr %r37, i64 40
  %r39 = load ptr, ptr %r38
  %r40 = load ptr, ptr %r27
  %r41 = call i1 @bs_fn_core_check_bs_has_cap(ptr %r39, ptr %r40)
  %r43 = xor i1 %r41, true
  store i1 %r43, ptr %r33
  br label %sc_end_17
sc_end_17:
  %r44 = load i1, ptr %r33
  store i64 0, ptr %r45
  br i1 %r44, label %if_t_18, label %if_e_19
if_t_18:
  %r46 = load ptr, ptr %r5
  %r47 = load ptr, ptr %r5
  %r48 = getelementptr inbounds i8, ptr %r47, i64 16
  %r49 = load ptr, ptr %r48
  %r50 = call ptr @bs_str_concat(ptr @.str_54, ptr %r49)
  %r51 = call ptr @bs_str_concat(ptr %r50, ptr @.str_44)
  %r52 = load ptr, ptr %r5
  %r53 = getelementptr inbounds i8, ptr %r52, i64 24
  %r54 = load ptr, ptr %r53
  %r55 = call ptr @bs_str_concat(ptr %r51, ptr %r54)
  %r56 = call ptr @bs_str_concat(ptr %r55, ptr @.str_55)
  %r57 = load ptr, ptr %r27
  %r58 = call ptr @bs_str_concat(ptr %r56, ptr %r57)
  %r59 = call ptr @bs_str_concat(ptr %r58, ptr @.str_42)
  %r60 = load ptr, ptr %r17
  %r61 = call ptr @bs_str_concat(ptr %r59, ptr %r60)
  %r62 = call ptr @bs_str_concat(ptr %r61, ptr @.str_56)
  %r63 = load ptr, ptr %r27
  %r64 = call ptr @bs_str_concat(ptr %r62, ptr %r63)
  %r65 = call ptr @bs_str_concat(ptr %r64, ptr @.str_57)
  %r66 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r46, ptr %r65)
  store ptr %r66, ptr %r5
  store i64 0, ptr %r45
  br label %if_x_20
if_e_19:
  br label %if_x_20
if_x_20:
  %r67 = load i64, ptr %r45
  store i64 %r67, ptr %r32
  br label %if_x_15
if_e_14:
  br label %if_x_15
if_x_15:
  %r68 = load i64, ptr %r32
  %r69 = load ptr, ptr %r3
  %r70 = getelementptr inbounds i8, ptr %r69, i64 12
  %r71 = load i32, ptr %r70
  %r72 = zext i32 %r71 to i64
  %r73 = getelementptr inbounds i8, ptr %r69, i64 24
  %r74 = load ptr, ptr %r73
  store i64 0, ptr %r75
  br label %f_c_21
f_c_21:
  %r77 = load i64, ptr %r75
  %r78 = icmp slt i64 %r77, %r72
  br i1 %r78, label %f_b_22, label %f_e_24
f_b_22:
  %r79 = getelementptr inbounds i64, ptr %r74, i64 %r77
  %r80 = load i64, ptr %r79
  %r81 = inttoptr i64 %r80 to ptr
  store ptr %r81, ptr %r76
  %r82 = load ptr, ptr %r5
  %r83 = load ptr, ptr %r76
  %r84 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r82, ptr %r83)
  store ptr %r84, ptr %r85
  %r86 = load ptr, ptr %r85
  %r87 = getelementptr inbounds i8, ptr %r86, i64 16
  %r88 = load ptr, ptr %r87
  call void @bs_inc_rc(ptr %r88)
  store ptr %r88, ptr %r5
  %r89 = load ptr, ptr %r85
  call void @bs_dec_rc(ptr %r89)
  br label %f_s_23
f_s_23:
  %r90 = add i64 %r77, 1
  store i64 %r90, ptr %r75
  br label %f_c_21
f_e_24:
  %r92 = load ptr, ptr %r27
  %r93 = call i8 @bs_str_eq(ptr %r92, ptr @.str_14)
  %r94 = icmp ne i8 %r93, 0
  store i1 %r94, ptr %r91
  br i1 %r94, label %sc_rhs_25, label %sc_end_26
sc_rhs_25:
  %r95 = load ptr, ptr %r17
  %r96 = call i8 @bs_str_eq(ptr %r95, ptr @.str_58)
  %r97 = icmp ne i8 %r96, 0
  store i1 %r97, ptr %r91
  br label %sc_end_26
sc_end_26:
  %r98 = load i1, ptr %r91
  store i64 0, ptr %r99
  br i1 %r98, label %if_t_27, label %if_e_28
if_t_27:
  %r100 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r101 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r101)
  %r102 = getelementptr inbounds i8, ptr %r100, i64 16
  store ptr %r101, ptr %r102
  call void @bs_inc_rc(ptr @.str_59)
  %r103 = getelementptr inbounds i8, ptr %r100, i64 24
  store ptr @.str_59, ptr %r103
  %r104 = load ptr, ptr %r5
  %r105 = icmp ne ptr %r104, %r100
  br i1 %r105, label %arc_d_30, label %arc_s_31
arc_d_30:
  call void @bs_dec_rc(ptr %r104)
  br label %arc_s_31
arc_s_31:
  ret ptr %r100
if_e_28:
  br label %if_x_29
if_x_29:
  %r106 = load i64, ptr %r99
  %r107 = inttoptr i64 %r106 to ptr
  %r109 = load ptr, ptr %r27
  %r110 = call i8 @bs_str_eq(ptr %r109, ptr @.str_14)
  %r111 = icmp ne i8 %r110, 0
  store i1 %r111, ptr %r108
  br i1 %r111, label %sc_rhs_32, label %sc_end_33
sc_rhs_32:
  %r112 = load ptr, ptr %r17
  %r113 = call i8 @bs_str_eq(ptr %r112, ptr @.str_60)
  %r114 = icmp ne i8 %r113, 0
  store i1 %r114, ptr %r108
  br label %sc_end_33
sc_end_33:
  %r115 = load i1, ptr %r108
  store i64 0, ptr %r116
  br i1 %r115, label %if_t_34, label %if_e_35
if_t_34:
  %r117 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r118 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r118)
  %r119 = getelementptr inbounds i8, ptr %r117, i64 16
  store ptr %r118, ptr %r119
  call void @bs_inc_rc(ptr @.str_61)
  %r120 = getelementptr inbounds i8, ptr %r117, i64 24
  store ptr @.str_61, ptr %r120
  %r121 = load ptr, ptr %r5
  %r122 = icmp ne ptr %r121, %r117
  br i1 %r122, label %arc_d_37, label %arc_s_38
arc_d_37:
  call void @bs_dec_rc(ptr %r121)
  br label %arc_s_38
arc_s_38:
  ret ptr %r117
if_e_35:
  br label %if_x_36
if_x_36:
  %r123 = load i64, ptr %r116
  %r124 = inttoptr i64 %r123 to ptr
  %r126 = load ptr, ptr %r27
  %r127 = call i8 @bs_str_eq(ptr %r126, ptr @.str_14)
  %r128 = icmp ne i8 %r127, 0
  store i1 %r128, ptr %r125
  br i1 %r128, label %sc_rhs_39, label %sc_end_40
sc_rhs_39:
  %r130 = load ptr, ptr %r17
  %r131 = call i8 @bs_str_eq(ptr %r130, ptr @.str_62)
  %r132 = icmp ne i8 %r131, 0
  store i1 %r132, ptr %r129
  br i1 %r132, label %sc_end_42, label %sc_rhs_41
sc_rhs_41:
  %r133 = load ptr, ptr %r17
  %r134 = call i8 @bs_str_eq(ptr %r133, ptr @.str_63)
  %r135 = icmp ne i8 %r134, 0
  store i1 %r135, ptr %r129
  br label %sc_end_42
sc_end_42:
  %r136 = load i1, ptr %r129
  store i1 %r136, ptr %r125
  br label %sc_end_40
sc_end_40:
  %r137 = load i1, ptr %r125
  store i64 0, ptr %r138
  br i1 %r137, label %if_t_43, label %if_e_44
if_t_43:
  %r139 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r140 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r140)
  %r141 = getelementptr inbounds i8, ptr %r139, i64 16
  store ptr %r140, ptr %r141
  call void @bs_inc_rc(ptr @.str_23)
  %r142 = getelementptr inbounds i8, ptr %r139, i64 24
  store ptr @.str_23, ptr %r142
  %r143 = load ptr, ptr %r5
  %r144 = icmp ne ptr %r143, %r139
  br i1 %r144, label %arc_d_46, label %arc_s_47
arc_d_46:
  call void @bs_dec_rc(ptr %r143)
  br label %arc_s_47
arc_s_47:
  ret ptr %r139
if_e_44:
  br label %if_x_45
if_x_45:
  %r145 = load i64, ptr %r138
  %r146 = inttoptr i64 %r145 to ptr
  %r148 = load ptr, ptr %r27
  %r149 = call i8 @bs_str_eq(ptr %r148, ptr @.str_15)
  %r150 = icmp ne i8 %r149, 0
  store i1 %r150, ptr %r147
  br i1 %r150, label %sc_rhs_48, label %sc_end_49
sc_rhs_48:
  %r151 = load ptr, ptr %r17
  %r152 = call i8 @bs_str_eq(ptr %r151, ptr @.str_64)
  %r153 = icmp ne i8 %r152, 0
  store i1 %r153, ptr %r147
  br label %sc_end_49
sc_end_49:
  %r154 = load i1, ptr %r147
  store i64 0, ptr %r155
  br i1 %r154, label %if_t_50, label %if_e_51
if_t_50:
  %r156 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r157 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r157)
  %r158 = getelementptr inbounds i8, ptr %r156, i64 16
  store ptr %r157, ptr %r158
  call void @bs_inc_rc(ptr @.str_65)
  %r159 = getelementptr inbounds i8, ptr %r156, i64 24
  store ptr @.str_65, ptr %r159
  %r160 = load ptr, ptr %r5
  %r161 = icmp ne ptr %r160, %r156
  br i1 %r161, label %arc_d_53, label %arc_s_54
arc_d_53:
  call void @bs_dec_rc(ptr %r160)
  br label %arc_s_54
arc_s_54:
  ret ptr %r156
if_e_51:
  br label %if_x_52
if_x_52:
  %r162 = load i64, ptr %r155
  %r163 = inttoptr i64 %r162 to ptr
  %r165 = load ptr, ptr %r27
  %r166 = call i8 @bs_str_eq(ptr %r165, ptr @.str_15)
  %r167 = icmp ne i8 %r166, 0
  store i1 %r167, ptr %r164
  br i1 %r167, label %sc_rhs_55, label %sc_end_56
sc_rhs_55:
  %r168 = load ptr, ptr %r17
  %r169 = call i8 @bs_str_eq(ptr %r168, ptr @.str_66)
  %r170 = icmp ne i8 %r169, 0
  store i1 %r170, ptr %r164
  br label %sc_end_56
sc_end_56:
  %r171 = load i1, ptr %r164
  store i64 0, ptr %r172
  br i1 %r171, label %if_t_57, label %if_e_58
if_t_57:
  %r173 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r174 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r174)
  %r175 = getelementptr inbounds i8, ptr %r173, i64 16
  store ptr %r174, ptr %r175
  call void @bs_inc_rc(ptr @.str_67)
  %r176 = getelementptr inbounds i8, ptr %r173, i64 24
  store ptr @.str_67, ptr %r176
  %r177 = load ptr, ptr %r5
  %r178 = icmp ne ptr %r177, %r173
  br i1 %r178, label %arc_d_60, label %arc_s_61
arc_d_60:
  call void @bs_dec_rc(ptr %r177)
  br label %arc_s_61
arc_s_61:
  ret ptr %r173
if_e_58:
  br label %if_x_59
if_x_59:
  %r179 = load i64, ptr %r172
  %r180 = inttoptr i64 %r179 to ptr
  %r182 = load ptr, ptr %r27
  %r183 = call i8 @bs_str_eq(ptr %r182, ptr @.str_15)
  %r184 = icmp ne i8 %r183, 0
  store i1 %r184, ptr %r181
  br i1 %r184, label %sc_rhs_62, label %sc_end_63
sc_rhs_62:
  %r185 = load ptr, ptr %r17
  %r186 = call i8 @bs_str_eq(ptr %r185, ptr @.str_68)
  %r187 = icmp ne i8 %r186, 0
  store i1 %r187, ptr %r181
  br label %sc_end_63
sc_end_63:
  %r188 = load i1, ptr %r181
  store i64 0, ptr %r189
  br i1 %r188, label %if_t_64, label %if_e_65
if_t_64:
  %r190 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r191 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r191)
  %r192 = getelementptr inbounds i8, ptr %r190, i64 16
  store ptr %r191, ptr %r192
  call void @bs_inc_rc(ptr @.str_24)
  %r193 = getelementptr inbounds i8, ptr %r190, i64 24
  store ptr @.str_24, ptr %r193
  %r194 = load ptr, ptr %r5
  %r195 = icmp ne ptr %r194, %r190
  br i1 %r195, label %arc_d_67, label %arc_s_68
arc_d_67:
  call void @bs_dec_rc(ptr %r194)
  br label %arc_s_68
arc_s_68:
  ret ptr %r190
if_e_65:
  br label %if_x_66
if_x_66:
  %r196 = load i64, ptr %r189
  %r197 = inttoptr i64 %r196 to ptr
  %r199 = load ptr, ptr %r27
  %r200 = call i8 @bs_str_eq(ptr %r199, ptr @.str_16)
  %r201 = icmp ne i8 %r200, 0
  store i1 %r201, ptr %r198
  br i1 %r201, label %sc_rhs_69, label %sc_end_70
sc_rhs_69:
  %r202 = load ptr, ptr %r17
  %r203 = call i8 @bs_str_eq(ptr %r202, ptr @.str_69)
  %r204 = icmp ne i8 %r203, 0
  store i1 %r204, ptr %r198
  br label %sc_end_70
sc_end_70:
  %r205 = load i1, ptr %r198
  store i64 0, ptr %r206
  br i1 %r205, label %if_t_71, label %if_e_72
if_t_71:
  %r207 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r208 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r208)
  %r209 = getelementptr inbounds i8, ptr %r207, i64 16
  store ptr %r208, ptr %r209
  call void @bs_inc_rc(ptr @.str_65)
  %r210 = getelementptr inbounds i8, ptr %r207, i64 24
  store ptr @.str_65, ptr %r210
  %r211 = load ptr, ptr %r5
  %r212 = icmp ne ptr %r211, %r207
  br i1 %r212, label %arc_d_74, label %arc_s_75
arc_d_74:
  call void @bs_dec_rc(ptr %r211)
  br label %arc_s_75
arc_s_75:
  ret ptr %r207
if_e_72:
  br label %if_x_73
if_x_73:
  %r213 = load i64, ptr %r206
  %r214 = inttoptr i64 %r213 to ptr
  %r216 = load ptr, ptr %r27
  %r217 = call i8 @bs_str_eq(ptr %r216, ptr @.str_17)
  %r218 = icmp ne i8 %r217, 0
  store i1 %r218, ptr %r215
  br i1 %r218, label %sc_rhs_76, label %sc_end_77
sc_rhs_76:
  %r220 = load ptr, ptr %r17
  %r221 = call i8 @bs_str_eq(ptr %r220, ptr @.str_70)
  %r222 = icmp ne i8 %r221, 0
  store i1 %r222, ptr %r219
  br i1 %r222, label %sc_end_79, label %sc_rhs_78
sc_rhs_78:
  %r223 = load ptr, ptr %r17
  %r224 = call i8 @bs_str_eq(ptr %r223, ptr @.str_71)
  %r225 = icmp ne i8 %r224, 0
  store i1 %r225, ptr %r219
  br label %sc_end_79
sc_end_79:
  %r226 = load i1, ptr %r219
  store i1 %r226, ptr %r215
  br label %sc_end_77
sc_end_77:
  %r227 = load i1, ptr %r215
  store i64 0, ptr %r228
  br i1 %r227, label %if_t_80, label %if_e_81
if_t_80:
  %r229 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r230 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r230)
  %r231 = getelementptr inbounds i8, ptr %r229, i64 16
  store ptr %r230, ptr %r231
  call void @bs_inc_rc(ptr @.str_21)
  %r232 = getelementptr inbounds i8, ptr %r229, i64 24
  store ptr @.str_21, ptr %r232
  %r233 = load ptr, ptr %r5
  %r234 = icmp ne ptr %r233, %r229
  br i1 %r234, label %arc_d_83, label %arc_s_84
arc_d_83:
  call void @bs_dec_rc(ptr %r233)
  br label %arc_s_84
arc_s_84:
  ret ptr %r229
if_e_81:
  br label %if_x_82
if_x_82:
  %r235 = load i64, ptr %r228
  %r236 = inttoptr i64 %r235 to ptr
  %r238 = load ptr, ptr %r27
  %r239 = call i8 @bs_str_eq(ptr %r238, ptr @.str_19)
  %r240 = icmp ne i8 %r239, 0
  store i1 %r240, ptr %r237
  br i1 %r240, label %sc_rhs_85, label %sc_end_86
sc_rhs_85:
  %r241 = load ptr, ptr %r17
  %r242 = call i8 @bs_str_eq(ptr %r241, ptr @.str_72)
  %r243 = icmp ne i8 %r242, 0
  store i1 %r243, ptr %r237
  br label %sc_end_86
sc_end_86:
  %r244 = load i1, ptr %r237
  store i64 0, ptr %r245
  br i1 %r244, label %if_t_87, label %if_e_88
if_t_87:
  %r246 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r247 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r247)
  %r248 = getelementptr inbounds i8, ptr %r246, i64 16
  store ptr %r247, ptr %r248
  call void @bs_inc_rc(ptr @.str_59)
  %r249 = getelementptr inbounds i8, ptr %r246, i64 24
  store ptr @.str_59, ptr %r249
  %r250 = load ptr, ptr %r5
  %r251 = icmp ne ptr %r250, %r246
  br i1 %r251, label %arc_d_90, label %arc_s_91
arc_d_90:
  call void @bs_dec_rc(ptr %r250)
  br label %arc_s_91
arc_s_91:
  ret ptr %r246
if_e_88:
  br label %if_x_89
if_x_89:
  %r252 = load i64, ptr %r245
  %r253 = inttoptr i64 %r252 to ptr
  %r254 = load ptr, ptr %r27
  %r255 = call i8 @bs_str_eq(ptr %r254, ptr @.str_18)
  %r256 = icmp ne i8 %r255, 0
  store i64 0, ptr %r257
  br i1 %r256, label %if_t_92, label %if_e_93
if_t_92:
  %r258 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r259 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r259)
  %r260 = getelementptr inbounds i8, ptr %r258, i64 16
  store ptr %r259, ptr %r260
  call void @bs_inc_rc(ptr @.str_59)
  %r261 = getelementptr inbounds i8, ptr %r258, i64 24
  store ptr @.str_59, ptr %r261
  %r262 = load ptr, ptr %r5
  %r263 = icmp ne ptr %r262, %r258
  br i1 %r263, label %arc_d_95, label %arc_s_96
arc_d_95:
  call void @bs_dec_rc(ptr %r262)
  br label %arc_s_96
arc_s_96:
  ret ptr %r258
if_e_93:
  br label %if_x_94
if_x_94:
  %r264 = load i64, ptr %r257
  %r265 = inttoptr i64 %r264 to ptr
  %r267 = load ptr, ptr %r27
  %r268 = call i8 @bs_str_eq(ptr %r267, ptr @.str_27)
  %r269 = icmp ne i8 %r268, 0
  store i1 %r269, ptr %r266
  br i1 %r269, label %sc_rhs_97, label %sc_end_98
sc_rhs_97:
  %r272 = load ptr, ptr %r17
  %r273 = call i8 @bs_str_eq(ptr %r272, ptr @.str_73)
  %r274 = icmp ne i8 %r273, 0
  store i1 %r274, ptr %r271
  br i1 %r274, label %sc_end_100, label %sc_rhs_99
sc_rhs_99:
  %r275 = load ptr, ptr %r17
  %r276 = call i8 @bs_str_eq(ptr %r275, ptr @.str_74)
  %r277 = icmp ne i8 %r276, 0
  store i1 %r277, ptr %r271
  br label %sc_end_100
sc_end_100:
  %r278 = load i1, ptr %r271
  store i1 %r278, ptr %r270
  br i1 %r278, label %sc_end_102, label %sc_rhs_101
sc_rhs_101:
  %r279 = load ptr, ptr %r17
  %r280 = call i8 @bs_str_eq(ptr %r279, ptr @.str_75)
  %r281 = icmp ne i8 %r280, 0
  store i1 %r281, ptr %r270
  br label %sc_end_102
sc_end_102:
  %r282 = load i1, ptr %r270
  store i1 %r282, ptr %r266
  br label %sc_end_98
sc_end_98:
  %r283 = load i1, ptr %r266
  store i64 0, ptr %r284
  br i1 %r283, label %if_t_103, label %if_e_104
if_t_103:
  %r285 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r286 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r286)
  %r287 = getelementptr inbounds i8, ptr %r285, i64 16
  store ptr %r286, ptr %r287
  call void @bs_inc_rc(ptr @.str_24)
  %r288 = getelementptr inbounds i8, ptr %r285, i64 24
  store ptr @.str_24, ptr %r288
  %r289 = load ptr, ptr %r5
  %r290 = icmp ne ptr %r289, %r285
  br i1 %r290, label %arc_d_106, label %arc_s_107
arc_d_106:
  call void @bs_dec_rc(ptr %r289)
  br label %arc_s_107
arc_s_107:
  ret ptr %r285
if_e_104:
  br label %if_x_105
if_x_105:
  %r291 = load i64, ptr %r284
  %r292 = inttoptr i64 %r291 to ptr
  %r294 = load ptr, ptr %r27
  %r295 = call i8 @bs_str_eq(ptr %r294, ptr @.str_20)
  %r296 = icmp ne i8 %r295, 0
  store i1 %r296, ptr %r293
  br i1 %r296, label %sc_rhs_108, label %sc_end_109
sc_rhs_108:
  %r299 = load ptr, ptr %r17
  %r300 = call i8 @bs_str_eq(ptr %r299, ptr @.str_76)
  %r301 = icmp ne i8 %r300, 0
  store i1 %r301, ptr %r298
  br i1 %r301, label %sc_end_111, label %sc_rhs_110
sc_rhs_110:
  %r302 = load ptr, ptr %r17
  %r303 = call i8 @bs_str_eq(ptr %r302, ptr @.str_77)
  %r304 = icmp ne i8 %r303, 0
  store i1 %r304, ptr %r298
  br label %sc_end_111
sc_end_111:
  %r305 = load i1, ptr %r298
  store i1 %r305, ptr %r297
  br i1 %r305, label %sc_end_113, label %sc_rhs_112
sc_rhs_112:
  %r306 = load ptr, ptr %r17
  %r307 = call i8 @bs_str_eq(ptr %r306, ptr @.str_78)
  %r308 = icmp ne i8 %r307, 0
  store i1 %r308, ptr %r297
  br label %sc_end_113
sc_end_113:
  %r309 = load i1, ptr %r297
  store i1 %r309, ptr %r293
  br label %sc_end_109
sc_end_109:
  %r310 = load i1, ptr %r293
  store i64 0, ptr %r311
  br i1 %r310, label %if_t_114, label %if_e_115
if_t_114:
  %r312 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r313 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r313)
  %r314 = getelementptr inbounds i8, ptr %r312, i64 16
  store ptr %r313, ptr %r314
  call void @bs_inc_rc(ptr @.str_79)
  %r315 = getelementptr inbounds i8, ptr %r312, i64 24
  store ptr @.str_79, ptr %r315
  %r316 = load ptr, ptr %r5
  %r317 = icmp ne ptr %r316, %r312
  br i1 %r317, label %arc_d_117, label %arc_s_118
arc_d_117:
  call void @bs_dec_rc(ptr %r316)
  br label %arc_s_118
arc_s_118:
  ret ptr %r312
if_e_115:
  br label %if_x_116
if_x_116:
  %r318 = load i64, ptr %r311
  %r319 = inttoptr i64 %r318 to ptr
  %r321 = load ptr, ptr %r27
  %r322 = call i8 @bs_str_eq(ptr %r321, ptr @.str_20)
  %r323 = icmp ne i8 %r322, 0
  store i1 %r323, ptr %r320
  br i1 %r323, label %sc_rhs_119, label %sc_end_120
sc_rhs_119:
  %r324 = load ptr, ptr %r17
  %r325 = call i8 @bs_str_eq(ptr %r324, ptr @.str_80)
  %r326 = icmp ne i8 %r325, 0
  store i1 %r326, ptr %r320
  br label %sc_end_120
sc_end_120:
  %r327 = load i1, ptr %r320
  store i64 0, ptr %r328
  br i1 %r327, label %if_t_121, label %if_e_122
if_t_121:
  %r329 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r330 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r330)
  %r331 = getelementptr inbounds i8, ptr %r329, i64 16
  store ptr %r330, ptr %r331
  call void @bs_inc_rc(ptr @.str_59)
  %r332 = getelementptr inbounds i8, ptr %r329, i64 24
  store ptr @.str_59, ptr %r332
  %r333 = load ptr, ptr %r5
  %r334 = icmp ne ptr %r333, %r329
  br i1 %r334, label %arc_d_124, label %arc_s_125
arc_d_124:
  call void @bs_dec_rc(ptr %r333)
  br label %arc_s_125
arc_s_125:
  ret ptr %r329
if_e_122:
  br label %if_x_123
if_x_123:
  %r335 = load i64, ptr %r328
  %r336 = inttoptr i64 %r335 to ptr
  %r338 = load ptr, ptr %r27
  %r339 = call i8 @bs_str_eq(ptr %r338, ptr @.str_20)
  %r340 = icmp ne i8 %r339, 0
  store i1 %r340, ptr %r337
  br i1 %r340, label %sc_rhs_126, label %sc_end_127
sc_rhs_126:
  %r341 = load ptr, ptr %r17
  %r342 = call i8 @bs_str_eq(ptr %r341, ptr @.str_81)
  %r343 = icmp ne i8 %r342, 0
  store i1 %r343, ptr %r337
  br label %sc_end_127
sc_end_127:
  %r344 = load i1, ptr %r337
  store i64 0, ptr %r345
  br i1 %r344, label %if_t_128, label %if_e_129
if_t_128:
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
  br i1 %r351, label %arc_d_131, label %arc_s_132
arc_d_131:
  call void @bs_dec_rc(ptr %r350)
  br label %arc_s_132
arc_s_132:
  ret ptr %r346
if_e_129:
  br label %if_x_130
if_x_130:
  %r352 = load i64, ptr %r345
  %r353 = inttoptr i64 %r352 to ptr
  %r355 = load ptr, ptr %r27
  %r356 = call i8 @bs_str_eq(ptr %r355, ptr @.str_20)
  %r357 = icmp ne i8 %r356, 0
  store i1 %r357, ptr %r354
  br i1 %r357, label %sc_rhs_133, label %sc_end_134
sc_rhs_133:
  %r358 = load ptr, ptr %r17
  %r359 = call i8 @bs_str_eq(ptr %r358, ptr @.str_83)
  %r360 = icmp ne i8 %r359, 0
  store i1 %r360, ptr %r354
  br label %sc_end_134
sc_end_134:
  %r361 = load i1, ptr %r354
  store i64 0, ptr %r362
  br i1 %r361, label %if_t_135, label %if_e_136
if_t_135:
  %r363 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r364 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r364)
  %r365 = getelementptr inbounds i8, ptr %r363, i64 16
  store ptr %r364, ptr %r365
  call void @bs_inc_rc(ptr @.str_5)
  %r366 = getelementptr inbounds i8, ptr %r363, i64 24
  store ptr @.str_5, ptr %r366
  %r367 = load ptr, ptr %r5
  %r368 = icmp ne ptr %r367, %r363
  br i1 %r368, label %arc_d_138, label %arc_s_139
arc_d_138:
  call void @bs_dec_rc(ptr %r367)
  br label %arc_s_139
arc_s_139:
  ret ptr %r363
if_e_136:
  br label %if_x_137
if_x_137:
  %r369 = load i64, ptr %r362
  %r370 = inttoptr i64 %r369 to ptr
  %r372 = load ptr, ptr %r27
  %r373 = call i8 @bs_str_eq(ptr %r372, ptr @.str_14)
  %r374 = icmp ne i8 %r373, 0
  store i1 %r374, ptr %r371
  br i1 %r374, label %sc_rhs_140, label %sc_end_141
sc_rhs_140:
  %r375 = load ptr, ptr %r17
  %r376 = call i8 @bs_str_eq(ptr %r375, ptr @.str_84)
  %r377 = icmp ne i8 %r376, 0
  store i1 %r377, ptr %r371
  br label %sc_end_141
sc_end_141:
  %r378 = load i1, ptr %r371
  store i64 0, ptr %r379
  br i1 %r378, label %if_t_142, label %if_e_143
if_t_142:
  %r380 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r381 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r381)
  %r382 = getelementptr inbounds i8, ptr %r380, i64 16
  store ptr %r381, ptr %r382
  call void @bs_inc_rc(ptr @.str_82)
  %r383 = getelementptr inbounds i8, ptr %r380, i64 24
  store ptr @.str_82, ptr %r383
  %r384 = load ptr, ptr %r5
  %r385 = icmp ne ptr %r384, %r380
  br i1 %r385, label %arc_d_145, label %arc_s_146
arc_d_145:
  call void @bs_dec_rc(ptr %r384)
  br label %arc_s_146
arc_s_146:
  ret ptr %r380
if_e_143:
  br label %if_x_144
if_x_144:
  %r386 = load i64, ptr %r379
  %r387 = inttoptr i64 %r386 to ptr
  %r389 = load ptr, ptr %r27
  %r390 = call i8 @bs_str_eq(ptr %r389, ptr @.str_85)
  %r391 = icmp ne i8 %r390, 0
  store i1 %r391, ptr %r388
  br i1 %r391, label %sc_rhs_147, label %sc_end_148
sc_rhs_147:
  %r393 = load ptr, ptr %r17
  %r394 = call i8 @bs_str_eq(ptr %r393, ptr @.str_86)
  %r395 = icmp ne i8 %r394, 0
  store i1 %r395, ptr %r392
  br i1 %r395, label %sc_end_150, label %sc_rhs_149
sc_rhs_149:
  %r396 = load ptr, ptr %r17
  %r397 = call i8 @bs_str_eq(ptr %r396, ptr @.str_87)
  %r398 = icmp ne i8 %r397, 0
  store i1 %r398, ptr %r392
  br label %sc_end_150
sc_end_150:
  %r399 = load i1, ptr %r392
  store i1 %r399, ptr %r388
  br label %sc_end_148
sc_end_148:
  %r400 = load i1, ptr %r388
  store i64 0, ptr %r401
  br i1 %r400, label %if_t_151, label %if_e_152
if_t_151:
  %r402 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r403 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r403)
  %r404 = getelementptr inbounds i8, ptr %r402, i64 16
  store ptr %r403, ptr %r404
  call void @bs_inc_rc(ptr @.str_22)
  %r405 = getelementptr inbounds i8, ptr %r402, i64 24
  store ptr @.str_22, ptr %r405
  %r406 = load ptr, ptr %r5
  %r407 = icmp ne ptr %r406, %r402
  br i1 %r407, label %arc_d_154, label %arc_s_155
arc_d_154:
  call void @bs_dec_rc(ptr %r406)
  br label %arc_s_155
arc_s_155:
  ret ptr %r402
if_e_152:
  br label %if_x_153
if_x_153:
  %r408 = load i64, ptr %r401
  %r409 = inttoptr i64 %r408 to ptr
  %r411 = load ptr, ptr %r27
  %r412 = call i8 @bs_str_eq(ptr %r411, ptr @.str_25)
  %r413 = icmp ne i8 %r412, 0
  store i1 %r413, ptr %r410
  br i1 %r413, label %sc_rhs_156, label %sc_end_157
sc_rhs_156:
  %r414 = load ptr, ptr %r17
  %r415 = call i8 @bs_str_eq(ptr %r414, ptr @.str_88)
  %r416 = icmp ne i8 %r415, 0
  store i1 %r416, ptr %r410
  br label %sc_end_157
sc_end_157:
  %r417 = load i1, ptr %r410
  store i64 0, ptr %r418
  br i1 %r417, label %if_t_158, label %if_e_159
if_t_158:
  %r419 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r420 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r420)
  %r421 = getelementptr inbounds i8, ptr %r419, i64 16
  store ptr %r420, ptr %r421
  call void @bs_inc_rc(ptr @.str_24)
  %r422 = getelementptr inbounds i8, ptr %r419, i64 24
  store ptr @.str_24, ptr %r422
  %r423 = load ptr, ptr %r5
  %r424 = icmp ne ptr %r423, %r419
  br i1 %r424, label %arc_d_161, label %arc_s_162
arc_d_161:
  call void @bs_dec_rc(ptr %r423)
  br label %arc_s_162
arc_s_162:
  ret ptr %r419
if_e_159:
  br label %if_x_160
if_x_160:
  %r425 = load i64, ptr %r418
  %r426 = inttoptr i64 %r425 to ptr
  %r428 = load ptr, ptr %r27
  %r429 = call i8 @bs_str_eq(ptr %r428, ptr @.str_25)
  %r430 = icmp ne i8 %r429, 0
  store i1 %r430, ptr %r427
  br i1 %r430, label %sc_rhs_163, label %sc_end_164
sc_rhs_163:
  %r431 = load ptr, ptr %r17
  %r432 = call i8 @bs_str_eq(ptr %r431, ptr @.str_89)
  %r433 = icmp ne i8 %r432, 0
  store i1 %r433, ptr %r427
  br label %sc_end_164
sc_end_164:
  %r434 = load i1, ptr %r427
  store i64 0, ptr %r435
  br i1 %r434, label %if_t_165, label %if_e_166
if_t_165:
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
  br i1 %r441, label %arc_d_168, label %arc_s_169
arc_d_168:
  call void @bs_dec_rc(ptr %r440)
  br label %arc_s_169
arc_s_169:
  ret ptr %r436
if_e_166:
  br label %if_x_167
if_x_167:
  %r442 = load i64, ptr %r435
  %r443 = inttoptr i64 %r442 to ptr
  %r445 = load ptr, ptr %r27
  %r446 = call i8 @bs_str_eq(ptr %r445, ptr @.str_25)
  %r447 = icmp ne i8 %r446, 0
  store i1 %r447, ptr %r444
  br i1 %r447, label %sc_rhs_170, label %sc_end_171
sc_rhs_170:
  %r448 = load ptr, ptr %r17
  %r449 = call i8 @bs_str_eq(ptr %r448, ptr @.str_90)
  %r450 = icmp ne i8 %r449, 0
  store i1 %r450, ptr %r444
  br label %sc_end_171
sc_end_171:
  %r451 = load i1, ptr %r444
  store i64 0, ptr %r452
  br i1 %r451, label %if_t_172, label %if_e_173
if_t_172:
  %r453 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r454 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r454)
  %r455 = getelementptr inbounds i8, ptr %r453, i64 16
  store ptr %r454, ptr %r455
  call void @bs_inc_rc(ptr @.str_65)
  %r456 = getelementptr inbounds i8, ptr %r453, i64 24
  store ptr @.str_65, ptr %r456
  %r457 = load ptr, ptr %r5
  %r458 = icmp ne ptr %r457, %r453
  br i1 %r458, label %arc_d_175, label %arc_s_176
arc_d_175:
  call void @bs_dec_rc(ptr %r457)
  br label %arc_s_176
arc_s_176:
  ret ptr %r453
if_e_173:
  br label %if_x_174
if_x_174:
  %r459 = load i64, ptr %r452
  %r460 = inttoptr i64 %r459 to ptr
  %r462 = load ptr, ptr %r27
  %r463 = call i8 @bs_str_eq(ptr %r462, ptr @.str_25)
  %r464 = icmp ne i8 %r463, 0
  store i1 %r464, ptr %r461
  br i1 %r464, label %sc_rhs_177, label %sc_end_178
sc_rhs_177:
  %r465 = load ptr, ptr %r17
  %r466 = call i8 @bs_str_eq(ptr %r465, ptr @.str_91)
  %r467 = icmp ne i8 %r466, 0
  store i1 %r467, ptr %r461
  br label %sc_end_178
sc_end_178:
  %r468 = load i1, ptr %r461
  store i64 0, ptr %r469
  br i1 %r468, label %if_t_179, label %if_e_180
if_t_179:
  %r470 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r471 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r471)
  %r472 = getelementptr inbounds i8, ptr %r470, i64 16
  store ptr %r471, ptr %r472
  call void @bs_inc_rc(ptr @.str_92)
  %r473 = getelementptr inbounds i8, ptr %r470, i64 24
  store ptr @.str_92, ptr %r473
  %r474 = load ptr, ptr %r5
  %r475 = icmp ne ptr %r474, %r470
  br i1 %r475, label %arc_d_182, label %arc_s_183
arc_d_182:
  call void @bs_dec_rc(ptr %r474)
  br label %arc_s_183
arc_s_183:
  ret ptr %r470
if_e_180:
  br label %if_x_181
if_x_181:
  %r476 = load i64, ptr %r469
  %r477 = inttoptr i64 %r476 to ptr
  %r479 = load ptr, ptr %r27
  %r480 = call i8 @bs_str_eq(ptr %r479, ptr @.str_25)
  %r481 = icmp ne i8 %r480, 0
  store i1 %r481, ptr %r478
  br i1 %r481, label %sc_rhs_184, label %sc_end_185
sc_rhs_184:
  %r482 = load ptr, ptr %r17
  %r483 = call i8 @bs_str_eq(ptr %r482, ptr @.str_93)
  %r484 = icmp ne i8 %r483, 0
  store i1 %r484, ptr %r478
  br label %sc_end_185
sc_end_185:
  %r485 = load i1, ptr %r478
  store i64 0, ptr %r486
  br i1 %r485, label %if_t_186, label %if_e_187
if_t_186:
  %r487 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r488 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r488)
  %r489 = getelementptr inbounds i8, ptr %r487, i64 16
  store ptr %r488, ptr %r489
  call void @bs_inc_rc(ptr @.str_94)
  %r490 = getelementptr inbounds i8, ptr %r487, i64 24
  store ptr @.str_94, ptr %r490
  %r491 = load ptr, ptr %r5
  %r492 = icmp ne ptr %r491, %r487
  br i1 %r492, label %arc_d_189, label %arc_s_190
arc_d_189:
  call void @bs_dec_rc(ptr %r491)
  br label %arc_s_190
arc_s_190:
  ret ptr %r487
if_e_187:
  br label %if_x_188
if_x_188:
  %r493 = load i64, ptr %r486
  %r494 = inttoptr i64 %r493 to ptr
  %r496 = load ptr, ptr %r27
  %r497 = call i8 @bs_str_eq(ptr %r496, ptr @.str_25)
  %r498 = icmp ne i8 %r497, 0
  store i1 %r498, ptr %r495
  br i1 %r498, label %sc_rhs_191, label %sc_end_192
sc_rhs_191:
  %r499 = load ptr, ptr %r17
  %r500 = call i8 @bs_str_eq(ptr %r499, ptr @.str_95)
  %r501 = icmp ne i8 %r500, 0
  store i1 %r501, ptr %r495
  br label %sc_end_192
sc_end_192:
  %r502 = load i1, ptr %r495
  store i64 0, ptr %r503
  br i1 %r502, label %if_t_193, label %if_e_194
if_t_193:
  %r504 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r505 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r505)
  %r506 = getelementptr inbounds i8, ptr %r504, i64 16
  store ptr %r505, ptr %r506
  call void @bs_inc_rc(ptr @.str_96)
  %r507 = getelementptr inbounds i8, ptr %r504, i64 24
  store ptr @.str_96, ptr %r507
  %r508 = load ptr, ptr %r5
  %r509 = icmp ne ptr %r508, %r504
  br i1 %r509, label %arc_d_196, label %arc_s_197
arc_d_196:
  call void @bs_dec_rc(ptr %r508)
  br label %arc_s_197
arc_s_197:
  ret ptr %r504
if_e_194:
  br label %if_x_195
if_x_195:
  %r510 = load i64, ptr %r503
  %r511 = inttoptr i64 %r510 to ptr
  %r513 = load ptr, ptr %r27
  %r514 = call i8 @bs_str_eq(ptr %r513, ptr @.str_28)
  %r515 = icmp ne i8 %r514, 0
  store i1 %r515, ptr %r512
  br i1 %r515, label %sc_rhs_198, label %sc_end_199
sc_rhs_198:
  %r516 = load ptr, ptr %r17
  %r517 = call i8 @bs_str_eq(ptr %r516, ptr @.str_97)
  %r518 = icmp ne i8 %r517, 0
  store i1 %r518, ptr %r512
  br label %sc_end_199
sc_end_199:
  %r519 = load i1, ptr %r512
  store i64 0, ptr %r520
  br i1 %r519, label %if_t_200, label %if_e_201
if_t_200:
  %r521 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r522 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r522)
  %r523 = getelementptr inbounds i8, ptr %r521, i64 16
  store ptr %r522, ptr %r523
  call void @bs_inc_rc(ptr @.str_98)
  %r524 = getelementptr inbounds i8, ptr %r521, i64 24
  store ptr @.str_98, ptr %r524
  %r525 = load ptr, ptr %r5
  %r526 = icmp ne ptr %r525, %r521
  br i1 %r526, label %arc_d_203, label %arc_s_204
arc_d_203:
  call void @bs_dec_rc(ptr %r525)
  br label %arc_s_204
arc_s_204:
  ret ptr %r521
if_e_201:
  br label %if_x_202
if_x_202:
  %r527 = load i64, ptr %r520
  %r528 = inttoptr i64 %r527 to ptr
  %r530 = load ptr, ptr %r27
  %r531 = call i8 @bs_str_eq(ptr %r530, ptr @.str_99)
  %r532 = icmp ne i8 %r531, 0
  store i1 %r532, ptr %r529
  br i1 %r532, label %sc_rhs_205, label %sc_end_206
sc_rhs_205:
  %r533 = load ptr, ptr %r17
  %r534 = call i8 @bs_str_eq(ptr %r533, ptr @.str_97)
  %r535 = icmp ne i8 %r534, 0
  store i1 %r535, ptr %r529
  br label %sc_end_206
sc_end_206:
  %r536 = load i1, ptr %r529
  store i64 0, ptr %r537
  br i1 %r536, label %if_t_207, label %if_e_208
if_t_207:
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
  br i1 %r543, label %arc_d_210, label %arc_s_211
arc_d_210:
  call void @bs_dec_rc(ptr %r542)
  br label %arc_s_211
arc_s_211:
  ret ptr %r538
if_e_208:
  br label %if_x_209
if_x_209:
  %r544 = load i64, ptr %r537
  %r545 = inttoptr i64 %r544 to ptr
  %r547 = load ptr, ptr %r27
  %r548 = call i8 @bs_str_eq(ptr %r547, ptr @.str_100)
  %r549 = icmp ne i8 %r548, 0
  store i1 %r549, ptr %r546
  br i1 %r549, label %sc_rhs_212, label %sc_end_213
sc_rhs_212:
  %r550 = load ptr, ptr %r17
  %r551 = call i8 @bs_str_eq(ptr %r550, ptr @.str_101)
  %r552 = icmp ne i8 %r551, 0
  store i1 %r552, ptr %r546
  br label %sc_end_213
sc_end_213:
  %r553 = load i1, ptr %r546
  store i64 0, ptr %r554
  br i1 %r553, label %if_t_214, label %if_e_215
if_t_214:
  %r555 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r556 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r556)
  %r557 = getelementptr inbounds i8, ptr %r555, i64 16
  store ptr %r556, ptr %r557
  call void @bs_inc_rc(ptr @.str_102)
  %r558 = getelementptr inbounds i8, ptr %r555, i64 24
  store ptr @.str_102, ptr %r558
  %r559 = load ptr, ptr %r5
  %r560 = icmp ne ptr %r559, %r555
  br i1 %r560, label %arc_d_217, label %arc_s_218
arc_d_217:
  call void @bs_dec_rc(ptr %r559)
  br label %arc_s_218
arc_s_218:
  ret ptr %r555
if_e_215:
  br label %if_x_216
if_x_216:
  %r561 = load i64, ptr %r554
  %r562 = inttoptr i64 %r561 to ptr
  %r563 = load ptr, ptr %r27
  %r564 = call i8 @bs_str_eq(ptr %r563, ptr @.str_29)
  %r565 = icmp ne i8 %r564, 0
  store i64 0, ptr %r566
  br i1 %r565, label %if_t_219, label %if_e_220
if_t_219:
  %r567 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r568 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r568)
  %r569 = getelementptr inbounds i8, ptr %r567, i64 16
  store ptr %r568, ptr %r569
  call void @bs_inc_rc(ptr @.str_29)
  %r570 = getelementptr inbounds i8, ptr %r567, i64 24
  store ptr @.str_29, ptr %r570
  %r571 = load ptr, ptr %r5
  %r572 = icmp ne ptr %r571, %r567
  br i1 %r572, label %arc_d_222, label %arc_s_223
arc_d_222:
  call void @bs_dec_rc(ptr %r571)
  br label %arc_s_223
arc_s_223:
  ret ptr %r567
if_e_220:
  br label %if_x_221
if_x_221:
  %r573 = load i64, ptr %r566
  %r574 = inttoptr i64 %r573 to ptr
  %r575 = load ptr, ptr %r27
  %r576 = call i8 @bs_str_eq(ptr %r575, ptr @.str_30)
  %r577 = icmp ne i8 %r576, 0
  store i64 0, ptr %r578
  br i1 %r577, label %if_t_224, label %if_e_225
if_t_224:
  %r579 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r580 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r580)
  %r581 = getelementptr inbounds i8, ptr %r579, i64 16
  store ptr %r580, ptr %r581
  call void @bs_inc_rc(ptr @.str_30)
  %r582 = getelementptr inbounds i8, ptr %r579, i64 24
  store ptr @.str_30, ptr %r582
  %r583 = load ptr, ptr %r5
  %r584 = icmp ne ptr %r583, %r579
  br i1 %r584, label %arc_d_227, label %arc_s_228
arc_d_227:
  call void @bs_dec_rc(ptr %r583)
  br label %arc_s_228
arc_s_228:
  ret ptr %r579
if_e_225:
  br label %if_x_226
if_x_226:
  %r585 = load i64, ptr %r578
  %r586 = inttoptr i64 %r585 to ptr
  %r587 = load ptr, ptr %r27
  %r588 = call i8 @bs_str_eq(ptr %r587, ptr @.str_31)
  %r589 = icmp ne i8 %r588, 0
  store i64 0, ptr %r590
  br i1 %r589, label %if_t_229, label %if_e_230
if_t_229:
  %r591 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r592 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r592)
  %r593 = getelementptr inbounds i8, ptr %r591, i64 16
  store ptr %r592, ptr %r593
  call void @bs_inc_rc(ptr @.str_31)
  %r594 = getelementptr inbounds i8, ptr %r591, i64 24
  store ptr @.str_31, ptr %r594
  %r595 = load ptr, ptr %r5
  %r596 = icmp ne ptr %r595, %r591
  br i1 %r596, label %arc_d_232, label %arc_s_233
arc_d_232:
  call void @bs_dec_rc(ptr %r595)
  br label %arc_s_233
arc_s_233:
  ret ptr %r591
if_e_230:
  br label %if_x_231
if_x_231:
  %r597 = load i64, ptr %r590
  %r598 = inttoptr i64 %r597 to ptr
  %r599 = load ptr, ptr %r27
  %r600 = call i8 @bs_str_eq(ptr %r599, ptr @.str_103)
  %r601 = icmp ne i8 %r600, 0
  store i64 0, ptr %r602
  br i1 %r601, label %if_t_234, label %if_e_235
if_t_234:
  %r603 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r604 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r604)
  %r605 = getelementptr inbounds i8, ptr %r603, i64 16
  store ptr %r604, ptr %r605
  call void @bs_inc_rc(ptr @.str_103)
  %r606 = getelementptr inbounds i8, ptr %r603, i64 24
  store ptr @.str_103, ptr %r606
  %r607 = load ptr, ptr %r5
  %r608 = icmp ne ptr %r607, %r603
  br i1 %r608, label %arc_d_237, label %arc_s_238
arc_d_237:
  call void @bs_dec_rc(ptr %r607)
  br label %arc_s_238
arc_s_238:
  ret ptr %r603
if_e_235:
  br label %if_x_236
if_x_236:
  %r609 = load i64, ptr %r602
  %r610 = inttoptr i64 %r609 to ptr
  %r612 = load ptr, ptr %r27
  %r613 = call i8 @bs_str_eq(ptr %r612, ptr @.str_100)
  %r614 = icmp ne i8 %r613, 0
  store i1 %r614, ptr %r611
  br i1 %r614, label %sc_rhs_239, label %sc_end_240
sc_rhs_239:
  %r615 = load ptr, ptr %r17
  %r616 = call i8 @bs_str_eq(ptr %r615, ptr @.str_104)
  %r617 = icmp ne i8 %r616, 0
  store i1 %r617, ptr %r611
  br label %sc_end_240
sc_end_240:
  %r618 = load i1, ptr %r611
  store i64 0, ptr %r619
  br i1 %r618, label %if_t_241, label %if_e_242
if_t_241:
  %r620 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r621 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r621)
  %r622 = getelementptr inbounds i8, ptr %r620, i64 16
  store ptr %r621, ptr %r622
  call void @bs_inc_rc(ptr @.str_21)
  %r623 = getelementptr inbounds i8, ptr %r620, i64 24
  store ptr @.str_21, ptr %r623
  %r624 = load ptr, ptr %r5
  %r625 = icmp ne ptr %r624, %r620
  br i1 %r625, label %arc_d_244, label %arc_s_245
arc_d_244:
  call void @bs_dec_rc(ptr %r624)
  br label %arc_s_245
arc_s_245:
  ret ptr %r620
if_e_242:
  br label %if_x_243
if_x_243:
  %r626 = load i64, ptr %r619
  %r627 = inttoptr i64 %r626 to ptr
  %r629 = load ptr, ptr %r27
  %r630 = call i8 @bs_str_eq(ptr %r629, ptr @.str_85)
  %r631 = icmp ne i8 %r630, 0
  store i1 %r631, ptr %r628
  br i1 %r631, label %sc_rhs_246, label %sc_end_247
sc_rhs_246:
  %r634 = load ptr, ptr %r17
  %r635 = call i8 @bs_str_eq(ptr %r634, ptr @.str_105)
  %r636 = icmp ne i8 %r635, 0
  store i1 %r636, ptr %r633
  br i1 %r636, label %sc_end_249, label %sc_rhs_248
sc_rhs_248:
  %r637 = load ptr, ptr %r17
  %r638 = call i8 @bs_str_eq(ptr %r637, ptr @.str_106)
  %r639 = icmp ne i8 %r638, 0
  store i1 %r639, ptr %r633
  br label %sc_end_249
sc_end_249:
  %r640 = load i1, ptr %r633
  store i1 %r640, ptr %r632
  br i1 %r640, label %sc_end_251, label %sc_rhs_250
sc_rhs_250:
  %r641 = load ptr, ptr %r17
  %r642 = call i8 @bs_str_eq(ptr %r641, ptr @.str_107)
  %r643 = icmp ne i8 %r642, 0
  store i1 %r643, ptr %r632
  br label %sc_end_251
sc_end_251:
  %r644 = load i1, ptr %r632
  store i1 %r644, ptr %r628
  br label %sc_end_247
sc_end_247:
  %r645 = load i1, ptr %r628
  store i64 0, ptr %r646
  br i1 %r645, label %if_t_252, label %if_e_253
if_t_252:
  %r647 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r648 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r648)
  %r649 = getelementptr inbounds i8, ptr %r647, i64 16
  store ptr %r648, ptr %r649
  call void @bs_inc_rc(ptr @.str_21)
  %r650 = getelementptr inbounds i8, ptr %r647, i64 24
  store ptr @.str_21, ptr %r650
  %r651 = load ptr, ptr %r5
  %r652 = icmp ne ptr %r651, %r647
  br i1 %r652, label %arc_d_255, label %arc_s_256
arc_d_255:
  call void @bs_dec_rc(ptr %r651)
  br label %arc_s_256
arc_s_256:
  ret ptr %r647
if_e_253:
  br label %if_x_254
if_x_254:
  %r653 = load i64, ptr %r646
  %r654 = inttoptr i64 %r653 to ptr
  %r656 = load ptr, ptr %r27
  %r657 = call i8 @bs_str_eq(ptr %r656, ptr @.str_85)
  %r658 = icmp ne i8 %r657, 0
  store i1 %r658, ptr %r655
  br i1 %r658, label %sc_rhs_257, label %sc_end_258
sc_rhs_257:
  %r659 = load ptr, ptr %r17
  %r660 = call i8 @bs_str_eq(ptr %r659, ptr @.str_108)
  %r661 = icmp ne i8 %r660, 0
  store i1 %r661, ptr %r655
  br label %sc_end_258
sc_end_258:
  %r662 = load i1, ptr %r655
  store i64 0, ptr %r663
  br i1 %r662, label %if_t_259, label %if_e_260
if_t_259:
  %r664 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r665 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r665)
  %r666 = getelementptr inbounds i8, ptr %r664, i64 16
  store ptr %r665, ptr %r666
  call void @bs_inc_rc(ptr @.str_5)
  %r667 = getelementptr inbounds i8, ptr %r664, i64 24
  store ptr @.str_5, ptr %r667
  %r668 = load ptr, ptr %r5
  %r669 = icmp ne ptr %r668, %r664
  br i1 %r669, label %arc_d_262, label %arc_s_263
arc_d_262:
  call void @bs_dec_rc(ptr %r668)
  br label %arc_s_263
arc_s_263:
  ret ptr %r664
if_e_260:
  br label %if_x_261
if_x_261:
  %r670 = load i64, ptr %r663
  %r671 = inttoptr i64 %r670 to ptr
  %r673 = load ptr, ptr %r27
  %r674 = call i8 @bs_str_eq(ptr %r673, ptr @.str_14)
  %r675 = icmp ne i8 %r674, 0
  store i1 %r675, ptr %r672
  br i1 %r675, label %sc_rhs_264, label %sc_end_265
sc_rhs_264:
  %r676 = load ptr, ptr %r17
  %r677 = call i8 @bs_str_eq(ptr %r676, ptr @.str_109)
  %r678 = icmp ne i8 %r677, 0
  store i1 %r678, ptr %r672
  br label %sc_end_265
sc_end_265:
  %r679 = load i1, ptr %r672
  store i64 0, ptr %r680
  br i1 %r679, label %if_t_266, label %if_e_267
if_t_266:
  %r681 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r682 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r682)
  %r683 = getelementptr inbounds i8, ptr %r681, i64 16
  store ptr %r682, ptr %r683
  call void @bs_inc_rc(ptr @.str_110)
  %r684 = getelementptr inbounds i8, ptr %r681, i64 24
  store ptr @.str_110, ptr %r684
  %r685 = load ptr, ptr %r5
  %r686 = icmp ne ptr %r685, %r681
  br i1 %r686, label %arc_d_269, label %arc_s_270
arc_d_269:
  call void @bs_dec_rc(ptr %r685)
  br label %arc_s_270
arc_s_270:
  ret ptr %r681
if_e_267:
  br label %if_x_268
if_x_268:
  %r687 = load i64, ptr %r680
  %r688 = inttoptr i64 %r687 to ptr
  %r689 = load ptr, ptr %r27
  %r690 = call i8 @bs_str_eq(ptr %r689, ptr @.str_26)
  %r691 = icmp ne i8 %r690, 0
  store i64 0, ptr %r692
  br i1 %r691, label %if_t_271, label %if_e_272
if_t_271:
  %r693 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r694 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r694)
  %r695 = getelementptr inbounds i8, ptr %r693, i64 16
  store ptr %r694, ptr %r695
  call void @bs_inc_rc(ptr @.str_22)
  %r696 = getelementptr inbounds i8, ptr %r693, i64 24
  store ptr @.str_22, ptr %r696
  %r697 = load ptr, ptr %r5
  %r698 = icmp ne ptr %r697, %r693
  br i1 %r698, label %arc_d_274, label %arc_s_275
arc_d_274:
  call void @bs_dec_rc(ptr %r697)
  br label %arc_s_275
arc_s_275:
  ret ptr %r693
if_e_272:
  br label %if_x_273
if_x_273:
  %r699 = load i64, ptr %r692
  %r700 = inttoptr i64 %r699 to ptr
  %r701 = load ptr, ptr %r27
  %r702 = call ptr @bs_str_concat(ptr %r701, ptr @.str_42)
  %r703 = load ptr, ptr %r17
  %r704 = call ptr @bs_str_concat(ptr %r702, ptr %r703)
  store ptr %r704, ptr %r705
  %r706 = load ptr, ptr %r5
  %r707 = getelementptr inbounds i8, ptr %r706, i64 96
  %r708 = load ptr, ptr %r707
  %r709 = load ptr, ptr %r705
  %r710 = call i8 @bs_map_has(ptr %r708, ptr %r709)
  %r711 = icmp ne i8 %r710, 0
  store i64 0, ptr %r712
  br i1 %r711, label %if_t_276, label %if_e_277
if_t_276:
  %r713 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r714 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r714)
  %r715 = getelementptr inbounds i8, ptr %r713, i64 16
  store ptr %r714, ptr %r715
  %r716 = load ptr, ptr %r5
  %r717 = getelementptr inbounds i8, ptr %r716, i64 96
  %r718 = load ptr, ptr %r717
  %r719 = load ptr, ptr %r705
  %r720 = call ptr @bs_map_get(ptr %r718, ptr %r719)
  %r721 = getelementptr inbounds i8, ptr %r720, i64 16
  %r722 = load i64, ptr %r721
  %r723 = icmp eq i64 %r722, 0
  br i1 %r723, label %coal_fb_279, label %coal_ok_280
coal_fb_279:
  %r725 = load ptr, ptr %r27
  store ptr %r725, ptr %r724
  br label %coal_end_281
coal_ok_280:
  %r726 = getelementptr inbounds i8, ptr %r720, i64 24
  %r727 = load i64, ptr %r726
  %r728 = inttoptr i64 %r727 to ptr
  store ptr %r728, ptr %r724
  br label %coal_end_281
coal_end_281:
  %r729 = load ptr, ptr %r724
  call void @bs_inc_rc(ptr %r729)
  %r730 = getelementptr inbounds i8, ptr %r713, i64 24
  store ptr %r729, ptr %r730
  %r731 = load ptr, ptr %r5
  %r732 = icmp ne ptr %r731, %r713
  br i1 %r732, label %arc_d_282, label %arc_s_283
arc_d_282:
  call void @bs_dec_rc(ptr %r731)
  br label %arc_s_283
arc_s_283:
  ret ptr %r713
if_e_277:
  br label %if_x_278
if_x_278:
  %r733 = load i64, ptr %r712
  %r734 = inttoptr i64 %r733 to ptr
  %r735 = ptrtoint ptr %r734 to i64
  store i64 %r735, ptr %r29
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r736 = load i64, ptr %r29
  %r737 = inttoptr i64 %r736 to ptr
  %r738 = ptrtoint ptr %r737 to i64
  store i64 %r738, ptr %r21
  br label %m_end_7
m_next_9:
  store i64 0, ptr %r739
  br i1 true, label %if_t_284, label %if_e_285
if_t_284:
  store i64 0, ptr %r739
  br label %if_x_286
if_e_285:
  br label %if_x_286
if_x_286:
  %r740 = load i64, ptr %r739
  store i64 %r740, ptr %r21
  br label %m_end_7
m_end_7:
  %r741 = load i64, ptr %r21
  %r742 = inttoptr i64 %r741 to ptr
  %r743 = load ptr, ptr %r5
  %r744 = load ptr, ptr %r13
  %r745 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r743, ptr %r744)
  store ptr %r745, ptr %r746
  %r747 = load ptr, ptr %r746
  %r748 = getelementptr inbounds i8, ptr %r747, i64 16
  %r749 = load ptr, ptr %r748
  call void @bs_inc_rc(ptr %r749)
  store ptr %r749, ptr %r5
  %r750 = load ptr, ptr %r3
  %r751 = getelementptr inbounds i8, ptr %r750, i64 12
  %r752 = load i32, ptr %r751
  %r753 = zext i32 %r752 to i64
  %r754 = getelementptr inbounds i8, ptr %r750, i64 24
  %r755 = load ptr, ptr %r754
  store i64 0, ptr %r756
  br label %f_c_287
f_c_287:
  %r758 = load i64, ptr %r756
  %r759 = icmp slt i64 %r758, %r753
  br i1 %r759, label %f_b_288, label %f_e_290
f_b_288:
  %r760 = getelementptr inbounds i64, ptr %r755, i64 %r758
  %r761 = load i64, ptr %r760
  %r762 = inttoptr i64 %r761 to ptr
  store ptr %r762, ptr %r757
  %r763 = load ptr, ptr %r5
  %r764 = load ptr, ptr %r757
  %r765 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r763, ptr %r764)
  store ptr %r765, ptr %r766
  %r767 = load ptr, ptr %r766
  %r768 = getelementptr inbounds i8, ptr %r767, i64 16
  %r769 = load ptr, ptr %r768
  call void @bs_inc_rc(ptr %r769)
  store ptr %r769, ptr %r5
  %r770 = load ptr, ptr %r766
  call void @bs_dec_rc(ptr %r770)
  br label %f_s_289
f_s_289:
  %r771 = add i64 %r758, 1
  store i64 %r771, ptr %r756
  br label %f_c_287
f_e_290:
  %r776 = load ptr, ptr %r17
  %r777 = call i8 @bs_str_eq(ptr %r776, ptr @.str_111)
  %r778 = icmp ne i8 %r777, 0
  store i1 %r778, ptr %r775
  br i1 %r778, label %sc_end_292, label %sc_rhs_291
sc_rhs_291:
  %r779 = load ptr, ptr %r17
  %r780 = call i8 @bs_str_eq(ptr %r779, ptr @.str_112)
  %r781 = icmp ne i8 %r780, 0
  store i1 %r781, ptr %r775
  br label %sc_end_292
sc_end_292:
  %r782 = load i1, ptr %r775
  store i1 %r782, ptr %r774
  br i1 %r782, label %sc_end_294, label %sc_rhs_293
sc_rhs_293:
  %r783 = load ptr, ptr %r17
  %r784 = call i8 @bs_str_eq(ptr %r783, ptr @.str_113)
  %r785 = icmp ne i8 %r784, 0
  store i1 %r785, ptr %r774
  br label %sc_end_294
sc_end_294:
  %r786 = load i1, ptr %r774
  store i1 %r786, ptr %r773
  br i1 %r786, label %sc_end_296, label %sc_rhs_295
sc_rhs_295:
  %r787 = load ptr, ptr %r17
  %r788 = call i8 @bs_str_eq(ptr %r787, ptr @.str_114)
  %r789 = icmp ne i8 %r788, 0
  store i1 %r789, ptr %r773
  br label %sc_end_296
sc_end_296:
  %r790 = load i1, ptr %r773
  store i1 %r790, ptr %r772
  br i1 %r790, label %sc_end_298, label %sc_rhs_297
sc_rhs_297:
  %r791 = load ptr, ptr %r17
  %r792 = call i8 @bs_str_eq(ptr %r791, ptr @.str_115)
  %r793 = icmp ne i8 %r792, 0
  store i1 %r793, ptr %r772
  br label %sc_end_298
sc_end_298:
  %r794 = load i1, ptr %r772
  store i64 0, ptr %r795
  br i1 %r794, label %if_t_299, label %if_e_300
if_t_299:
  %r796 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r797 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r797)
  %r798 = getelementptr inbounds i8, ptr %r796, i64 16
  store ptr %r797, ptr %r798
  call void @bs_inc_rc(ptr @.str_21)
  %r799 = getelementptr inbounds i8, ptr %r796, i64 24
  store ptr @.str_21, ptr %r799
  %r800 = load ptr, ptr %r746
  %r801 = icmp ne ptr %r800, %r796
  br i1 %r801, label %arc_d_302, label %arc_s_303
arc_d_302:
  call void @bs_dec_rc(ptr %r800)
  br label %arc_s_303
arc_s_303:
  %r802 = load ptr, ptr %r5
  %r803 = icmp ne ptr %r802, %r796
  br i1 %r803, label %arc_d_304, label %arc_s_305
arc_d_304:
  call void @bs_dec_rc(ptr %r802)
  br label %arc_s_305
arc_s_305:
  ret ptr %r796
if_e_300:
  br label %if_x_301
if_x_301:
  %r804 = load i64, ptr %r795
  %r805 = inttoptr i64 %r804 to ptr
  %r807 = load ptr, ptr %r17
  %r808 = call i8 @bs_str_eq(ptr %r807, ptr @.str_69)
  %r809 = icmp ne i8 %r808, 0
  store i1 %r809, ptr %r806
  br i1 %r809, label %sc_rhs_306, label %sc_end_307
sc_rhs_306:
  %r810 = load ptr, ptr %r746
  %r811 = getelementptr inbounds i8, ptr %r810, i64 24
  %r812 = load ptr, ptr %r811
  %r813 = call i8 @bs_str_eq(ptr %r812, ptr @.str_99)
  %r814 = icmp ne i8 %r813, 0
  store i1 %r814, ptr %r806
  br label %sc_end_307
sc_end_307:
  %r815 = load i1, ptr %r806
  store i64 0, ptr %r816
  br i1 %r815, label %if_t_308, label %if_e_309
if_t_308:
  %r817 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r818 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r818)
  %r819 = getelementptr inbounds i8, ptr %r817, i64 16
  store ptr %r818, ptr %r819
  call void @bs_inc_rc(ptr @.str_92)
  %r820 = getelementptr inbounds i8, ptr %r817, i64 24
  store ptr @.str_92, ptr %r820
  %r821 = load ptr, ptr %r746
  %r822 = icmp ne ptr %r821, %r817
  br i1 %r822, label %arc_d_311, label %arc_s_312
arc_d_311:
  call void @bs_dec_rc(ptr %r821)
  br label %arc_s_312
arc_s_312:
  %r823 = load ptr, ptr %r5
  %r824 = icmp ne ptr %r823, %r817
  br i1 %r824, label %arc_d_313, label %arc_s_314
arc_d_313:
  call void @bs_dec_rc(ptr %r823)
  br label %arc_s_314
arc_s_314:
  ret ptr %r817
if_e_309:
  br label %if_x_310
if_x_310:
  %r825 = load i64, ptr %r816
  %r826 = inttoptr i64 %r825 to ptr
  %r828 = load ptr, ptr %r17
  %r829 = call i8 @bs_str_eq(ptr %r828, ptr @.str_116)
  %r830 = icmp ne i8 %r829, 0
  store i1 %r830, ptr %r827
  br i1 %r830, label %sc_rhs_315, label %sc_end_316
sc_rhs_315:
  %r831 = load ptr, ptr %r746
  %r832 = getelementptr inbounds i8, ptr %r831, i64 24
  %r833 = load ptr, ptr %r832
  %r834 = call i8 @bs_str_eq(ptr %r833, ptr @.str_99)
  %r835 = icmp ne i8 %r834, 0
  store i1 %r835, ptr %r827
  br label %sc_end_316
sc_end_316:
  %r836 = load i1, ptr %r827
  store i64 0, ptr %r837
  br i1 %r836, label %if_t_317, label %if_e_318
if_t_317:
  %r838 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r839 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r839)
  %r840 = getelementptr inbounds i8, ptr %r838, i64 16
  store ptr %r839, ptr %r840
  call void @bs_inc_rc(ptr @.str_102)
  %r841 = getelementptr inbounds i8, ptr %r838, i64 24
  store ptr @.str_102, ptr %r841
  %r842 = load ptr, ptr %r746
  %r843 = icmp ne ptr %r842, %r838
  br i1 %r843, label %arc_d_320, label %arc_s_321
arc_d_320:
  call void @bs_dec_rc(ptr %r842)
  br label %arc_s_321
arc_s_321:
  %r844 = load ptr, ptr %r5
  %r845 = icmp ne ptr %r844, %r838
  br i1 %r845, label %arc_d_322, label %arc_s_323
arc_d_322:
  call void @bs_dec_rc(ptr %r844)
  br label %arc_s_323
arc_s_323:
  ret ptr %r838
if_e_318:
  br label %if_x_319
if_x_319:
  %r846 = load i64, ptr %r837
  %r847 = inttoptr i64 %r846 to ptr
  %r849 = load ptr, ptr %r17
  %r850 = call i8 @bs_str_eq(ptr %r849, ptr @.str_69)
  %r851 = icmp ne i8 %r850, 0
  store i1 %r851, ptr %r848
  br i1 %r851, label %sc_rhs_324, label %sc_end_325
sc_rhs_324:
  %r853 = load ptr, ptr %r746
  %r854 = getelementptr inbounds i8, ptr %r853, i64 24
  %r855 = load ptr, ptr %r854
  %r856 = call i8 @bs_str_eq(ptr %r855, ptr @.str_29)
  %r857 = icmp ne i8 %r856, 0
  store i1 %r857, ptr %r852
  br i1 %r857, label %sc_end_327, label %sc_rhs_326
sc_rhs_326:
  %r858 = load ptr, ptr %r746
  %r859 = getelementptr inbounds i8, ptr %r858, i64 24
  %r860 = load ptr, ptr %r859
  %r861 = call i8 @bs_str_eq(ptr %r860, ptr @.str_30)
  %r862 = icmp ne i8 %r861, 0
  store i1 %r862, ptr %r852
  br label %sc_end_327
sc_end_327:
  %r863 = load i1, ptr %r852
  store i1 %r863, ptr %r848
  br label %sc_end_325
sc_end_325:
  %r864 = load i1, ptr %r848
  store i64 0, ptr %r865
  br i1 %r864, label %if_t_328, label %if_e_329
if_t_328:
  %r866 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r867 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r867)
  %r868 = getelementptr inbounds i8, ptr %r866, i64 16
  store ptr %r867, ptr %r868
  call void @bs_inc_rc(ptr @.str_21)
  %r869 = getelementptr inbounds i8, ptr %r866, i64 24
  store ptr @.str_21, ptr %r869
  %r870 = load ptr, ptr %r746
  %r871 = icmp ne ptr %r870, %r866
  br i1 %r871, label %arc_d_331, label %arc_s_332
arc_d_331:
  call void @bs_dec_rc(ptr %r870)
  br label %arc_s_332
arc_s_332:
  %r872 = load ptr, ptr %r5
  %r873 = icmp ne ptr %r872, %r866
  br i1 %r873, label %arc_d_333, label %arc_s_334
arc_d_333:
  call void @bs_dec_rc(ptr %r872)
  br label %arc_s_334
arc_s_334:
  ret ptr %r866
if_e_329:
  br label %if_x_330
if_x_330:
  %r874 = load i64, ptr %r865
  %r875 = inttoptr i64 %r874 to ptr
  %r877 = load ptr, ptr %r17
  %r878 = call i8 @bs_str_eq(ptr %r877, ptr @.str_69)
  %r879 = icmp ne i8 %r878, 0
  store i1 %r879, ptr %r876
  br i1 %r879, label %sc_rhs_335, label %sc_end_336
sc_rhs_335:
  %r880 = load ptr, ptr %r746
  %r881 = getelementptr inbounds i8, ptr %r880, i64 24
  %r882 = load ptr, ptr %r881
  %r883 = call i8 @bs_str_eq(ptr %r882, ptr @.str_31)
  %r884 = icmp ne i8 %r883, 0
  store i1 %r884, ptr %r876
  br label %sc_end_336
sc_end_336:
  %r885 = load i1, ptr %r876
  store i64 0, ptr %r886
  br i1 %r885, label %if_t_337, label %if_e_338
if_t_337:
  %r887 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r888 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r888)
  %r889 = getelementptr inbounds i8, ptr %r887, i64 16
  store ptr %r888, ptr %r889
  call void @bs_inc_rc(ptr @.str_22)
  %r890 = getelementptr inbounds i8, ptr %r887, i64 24
  store ptr @.str_22, ptr %r890
  %r891 = load ptr, ptr %r746
  %r892 = icmp ne ptr %r891, %r887
  br i1 %r892, label %arc_d_340, label %arc_s_341
arc_d_340:
  call void @bs_dec_rc(ptr %r891)
  br label %arc_s_341
arc_s_341:
  %r893 = load ptr, ptr %r5
  %r894 = icmp ne ptr %r893, %r887
  br i1 %r894, label %arc_d_342, label %arc_s_343
arc_d_342:
  call void @bs_dec_rc(ptr %r893)
  br label %arc_s_343
arc_s_343:
  ret ptr %r887
if_e_338:
  br label %if_x_339
if_x_339:
  %r895 = load i64, ptr %r886
  %r896 = inttoptr i64 %r895 to ptr
  %r898 = load ptr, ptr %r17
  %r899 = call i8 @bs_str_eq(ptr %r898, ptr @.str_117)
  %r900 = icmp ne i8 %r899, 0
  store i1 %r900, ptr %r897
  br i1 %r900, label %sc_rhs_344, label %sc_end_345
sc_rhs_344:
  %r903 = load ptr, ptr %r746
  %r904 = getelementptr inbounds i8, ptr %r903, i64 24
  %r905 = load ptr, ptr %r904
  %r906 = call i8 @bs_str_eq(ptr %r905, ptr @.str_29)
  %r907 = icmp ne i8 %r906, 0
  store i1 %r907, ptr %r902
  br i1 %r907, label %sc_end_347, label %sc_rhs_346
sc_rhs_346:
  %r908 = load ptr, ptr %r746
  %r909 = getelementptr inbounds i8, ptr %r908, i64 24
  %r910 = load ptr, ptr %r909
  %r911 = call i8 @bs_str_eq(ptr %r910, ptr @.str_30)
  %r912 = icmp ne i8 %r911, 0
  store i1 %r912, ptr %r902
  br label %sc_end_347
sc_end_347:
  %r913 = load i1, ptr %r902
  store i1 %r913, ptr %r901
  br i1 %r913, label %sc_end_349, label %sc_rhs_348
sc_rhs_348:
  %r914 = load ptr, ptr %r746
  %r915 = getelementptr inbounds i8, ptr %r914, i64 24
  %r916 = load ptr, ptr %r915
  %r917 = call i8 @bs_str_eq(ptr %r916, ptr @.str_31)
  %r918 = icmp ne i8 %r917, 0
  store i1 %r918, ptr %r901
  br label %sc_end_349
sc_end_349:
  %r919 = load i1, ptr %r901
  store i1 %r919, ptr %r897
  br label %sc_end_345
sc_end_345:
  %r920 = load i1, ptr %r897
  store i64 0, ptr %r921
  br i1 %r920, label %if_t_350, label %if_e_351
if_t_350:
  %r922 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r923 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r923)
  %r924 = getelementptr inbounds i8, ptr %r922, i64 16
  store ptr %r923, ptr %r924
  call void @bs_inc_rc(ptr @.str_5)
  %r925 = getelementptr inbounds i8, ptr %r922, i64 24
  store ptr @.str_5, ptr %r925
  %r926 = load ptr, ptr %r746
  %r927 = icmp ne ptr %r926, %r922
  br i1 %r927, label %arc_d_353, label %arc_s_354
arc_d_353:
  call void @bs_dec_rc(ptr %r926)
  br label %arc_s_354
arc_s_354:
  %r928 = load ptr, ptr %r5
  %r929 = icmp ne ptr %r928, %r922
  br i1 %r929, label %arc_d_355, label %arc_s_356
arc_d_355:
  call void @bs_dec_rc(ptr %r928)
  br label %arc_s_356
arc_s_356:
  ret ptr %r922
if_e_351:
  br label %if_x_352
if_x_352:
  %r930 = load i64, ptr %r921
  %r931 = inttoptr i64 %r930 to ptr
  %r933 = load ptr, ptr %r17
  %r934 = call i8 @bs_str_eq(ptr %r933, ptr @.str_118)
  %r935 = icmp ne i8 %r934, 0
  store i1 %r935, ptr %r932
  br i1 %r935, label %sc_end_358, label %sc_rhs_357
sc_rhs_357:
  %r936 = load ptr, ptr %r17
  %r937 = call i8 @bs_str_eq(ptr %r936, ptr @.str_119)
  %r938 = icmp ne i8 %r937, 0
  store i1 %r938, ptr %r932
  br label %sc_end_358
sc_end_358:
  %r939 = load i1, ptr %r932
  store i64 0, ptr %r940
  br i1 %r939, label %if_t_359, label %if_e_360
if_t_359:
  %r941 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r942 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r942)
  %r943 = getelementptr inbounds i8, ptr %r941, i64 16
  store ptr %r942, ptr %r943
  call void @bs_inc_rc(ptr @.str_5)
  %r944 = getelementptr inbounds i8, ptr %r941, i64 24
  store ptr @.str_5, ptr %r944
  %r945 = load ptr, ptr %r746
  %r946 = icmp ne ptr %r945, %r941
  br i1 %r946, label %arc_d_362, label %arc_s_363
arc_d_362:
  call void @bs_dec_rc(ptr %r945)
  br label %arc_s_363
arc_s_363:
  %r947 = load ptr, ptr %r5
  %r948 = icmp ne ptr %r947, %r941
  br i1 %r948, label %arc_d_364, label %arc_s_365
arc_d_364:
  call void @bs_dec_rc(ptr %r947)
  br label %arc_s_365
arc_s_365:
  ret ptr %r941
if_e_360:
  br label %if_x_361
if_x_361:
  %r949 = load i64, ptr %r940
  %r950 = inttoptr i64 %r949 to ptr
  %r953 = load ptr, ptr %r17
  %r954 = call i8 @bs_str_eq(ptr %r953, ptr @.str_120)
  %r955 = icmp ne i8 %r954, 0
  store i1 %r955, ptr %r952
  br i1 %r955, label %sc_end_367, label %sc_rhs_366
sc_rhs_366:
  %r957 = load ptr, ptr %r17
  %r958 = call i8 @bs_str_eq(ptr %r957, ptr @.str_121)
  %r959 = icmp ne i8 %r958, 0
  store i1 %r959, ptr %r956
  br i1 %r959, label %sc_rhs_368, label %sc_end_369
sc_rhs_368:
  %r960 = load ptr, ptr %r746
  %r961 = getelementptr inbounds i8, ptr %r960, i64 24
  %r962 = load ptr, ptr %r961
  %r963 = call i8 @bs_str_eq(ptr %r962, ptr @.str_29)
  %r964 = icmp ne i8 %r963, 0
  store i1 %r964, ptr %r956
  br label %sc_end_369
sc_end_369:
  %r965 = load i1, ptr %r956
  store i1 %r965, ptr %r952
  br label %sc_end_367
sc_end_367:
  %r966 = load i1, ptr %r952
  store i1 %r966, ptr %r951
  br i1 %r966, label %sc_end_371, label %sc_rhs_370
sc_rhs_370:
  %r968 = load ptr, ptr %r17
  %r969 = call i8 @bs_str_eq(ptr %r968, ptr @.str_122)
  %r970 = icmp ne i8 %r969, 0
  store i1 %r970, ptr %r967
  br i1 %r970, label %sc_rhs_372, label %sc_end_373
sc_rhs_372:
  %r971 = load ptr, ptr %r746
  %r972 = getelementptr inbounds i8, ptr %r971, i64 24
  %r973 = load ptr, ptr %r972
  %r974 = call i8 @bs_str_eq(ptr %r973, ptr @.str_29)
  %r975 = icmp ne i8 %r974, 0
  store i1 %r975, ptr %r967
  br label %sc_end_373
sc_end_373:
  %r976 = load i1, ptr %r967
  store i1 %r976, ptr %r951
  br label %sc_end_371
sc_end_371:
  %r977 = load i1, ptr %r951
  store i64 0, ptr %r978
  br i1 %r977, label %if_t_374, label %if_e_375
if_t_374:
  %r979 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r980 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r980)
  %r981 = getelementptr inbounds i8, ptr %r979, i64 16
  store ptr %r980, ptr %r981
  call void @bs_inc_rc(ptr @.str_29)
  %r982 = getelementptr inbounds i8, ptr %r979, i64 24
  store ptr @.str_29, ptr %r982
  %r983 = load ptr, ptr %r746
  %r984 = icmp ne ptr %r983, %r979
  br i1 %r984, label %arc_d_377, label %arc_s_378
arc_d_377:
  call void @bs_dec_rc(ptr %r983)
  br label %arc_s_378
arc_s_378:
  %r985 = load ptr, ptr %r5
  %r986 = icmp ne ptr %r985, %r979
  br i1 %r986, label %arc_d_379, label %arc_s_380
arc_d_379:
  call void @bs_dec_rc(ptr %r985)
  br label %arc_s_380
arc_s_380:
  ret ptr %r979
if_e_375:
  br label %if_x_376
if_x_376:
  %r987 = load i64, ptr %r978
  %r988 = inttoptr i64 %r987 to ptr
  %r990 = load ptr, ptr %r17
  %r991 = call i8 @bs_str_eq(ptr %r990, ptr @.str_123)
  %r992 = icmp ne i8 %r991, 0
  store i1 %r992, ptr %r989
  br i1 %r992, label %sc_rhs_381, label %sc_end_382
sc_rhs_381:
  %r993 = load ptr, ptr %r746
  %r994 = getelementptr inbounds i8, ptr %r993, i64 24
  %r995 = load ptr, ptr %r994
  %r996 = call i8 @bs_str_eq(ptr %r995, ptr @.str_103)
  %r997 = icmp ne i8 %r996, 0
  store i1 %r997, ptr %r989
  br label %sc_end_382
sc_end_382:
  %r998 = load i1, ptr %r989
  store i64 0, ptr %r999
  br i1 %r998, label %if_t_383, label %if_e_384
if_t_383:
  %r1000 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1001 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1001)
  %r1002 = getelementptr inbounds i8, ptr %r1000, i64 16
  store ptr %r1001, ptr %r1002
  call void @bs_inc_rc(ptr @.str_102)
  %r1003 = getelementptr inbounds i8, ptr %r1000, i64 24
  store ptr @.str_102, ptr %r1003
  %r1004 = load ptr, ptr %r746
  %r1005 = icmp ne ptr %r1004, %r1000
  br i1 %r1005, label %arc_d_386, label %arc_s_387
arc_d_386:
  call void @bs_dec_rc(ptr %r1004)
  br label %arc_s_387
arc_s_387:
  %r1006 = load ptr, ptr %r5
  %r1007 = icmp ne ptr %r1006, %r1000
  br i1 %r1007, label %arc_d_388, label %arc_s_389
arc_d_388:
  call void @bs_dec_rc(ptr %r1006)
  br label %arc_s_389
arc_s_389:
  ret ptr %r1000
if_e_384:
  br label %if_x_385
if_x_385:
  %r1008 = load i64, ptr %r999
  %r1009 = inttoptr i64 %r1008 to ptr
  %r1011 = load ptr, ptr %r17
  %r1012 = call i8 @bs_str_eq(ptr %r1011, ptr @.str_124)
  %r1013 = icmp ne i8 %r1012, 0
  store i1 %r1013, ptr %r1010
  br i1 %r1013, label %sc_rhs_390, label %sc_end_391
sc_rhs_390:
  %r1014 = load ptr, ptr %r746
  %r1015 = getelementptr inbounds i8, ptr %r1014, i64 24
  %r1016 = load ptr, ptr %r1015
  %r1017 = call i8 @bs_str_eq(ptr %r1016, ptr @.str_103)
  %r1018 = icmp ne i8 %r1017, 0
  store i1 %r1018, ptr %r1010
  br label %sc_end_391
sc_end_391:
  %r1019 = load i1, ptr %r1010
  store i64 0, ptr %r1020
  br i1 %r1019, label %if_t_392, label %if_e_393
if_t_392:
  %r1021 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1022 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1022)
  %r1023 = getelementptr inbounds i8, ptr %r1021, i64 16
  store ptr %r1022, ptr %r1023
  call void @bs_inc_rc(ptr @.str_5)
  %r1024 = getelementptr inbounds i8, ptr %r1021, i64 24
  store ptr @.str_5, ptr %r1024
  %r1025 = load ptr, ptr %r746
  %r1026 = icmp ne ptr %r1025, %r1021
  br i1 %r1026, label %arc_d_395, label %arc_s_396
arc_d_395:
  call void @bs_dec_rc(ptr %r1025)
  br label %arc_s_396
arc_s_396:
  %r1027 = load ptr, ptr %r5
  %r1028 = icmp ne ptr %r1027, %r1021
  br i1 %r1028, label %arc_d_397, label %arc_s_398
arc_d_397:
  call void @bs_dec_rc(ptr %r1027)
  br label %arc_s_398
arc_s_398:
  ret ptr %r1021
if_e_393:
  br label %if_x_394
if_x_394:
  %r1029 = load i64, ptr %r1020
  %r1030 = inttoptr i64 %r1029 to ptr
  %r1037 = load ptr, ptr %r17
  %r1038 = call i8 @bs_str_eq(ptr %r1037, ptr @.str_125)
  %r1039 = icmp ne i8 %r1038, 0
  store i1 %r1039, ptr %r1036
  br i1 %r1039, label %sc_end_400, label %sc_rhs_399
sc_rhs_399:
  %r1040 = load ptr, ptr %r17
  %r1041 = call i8 @bs_str_eq(ptr %r1040, ptr @.str_126)
  %r1042 = icmp ne i8 %r1041, 0
  store i1 %r1042, ptr %r1036
  br label %sc_end_400
sc_end_400:
  %r1043 = load i1, ptr %r1036
  store i1 %r1043, ptr %r1035
  br i1 %r1043, label %sc_end_402, label %sc_rhs_401
sc_rhs_401:
  %r1044 = load ptr, ptr %r17
  %r1045 = call i8 @bs_str_eq(ptr %r1044, ptr @.str_127)
  %r1046 = icmp ne i8 %r1045, 0
  store i1 %r1046, ptr %r1035
  br label %sc_end_402
sc_end_402:
  %r1047 = load i1, ptr %r1035
  store i1 %r1047, ptr %r1034
  br i1 %r1047, label %sc_end_404, label %sc_rhs_403
sc_rhs_403:
  %r1048 = load ptr, ptr %r17
  %r1049 = call i8 @bs_str_eq(ptr %r1048, ptr @.str_128)
  %r1050 = icmp ne i8 %r1049, 0
  store i1 %r1050, ptr %r1034
  br label %sc_end_404
sc_end_404:
  %r1051 = load i1, ptr %r1034
  store i1 %r1051, ptr %r1033
  br i1 %r1051, label %sc_end_406, label %sc_rhs_405
sc_rhs_405:
  %r1052 = load ptr, ptr %r17
  %r1053 = call i8 @bs_str_eq(ptr %r1052, ptr @.str_121)
  %r1054 = icmp ne i8 %r1053, 0
  store i1 %r1054, ptr %r1033
  br label %sc_end_406
sc_end_406:
  %r1055 = load i1, ptr %r1033
  store i1 %r1055, ptr %r1032
  br i1 %r1055, label %sc_end_408, label %sc_rhs_407
sc_rhs_407:
  %r1056 = load ptr, ptr %r17
  %r1057 = call i8 @bs_str_eq(ptr %r1056, ptr @.str_129)
  %r1058 = icmp ne i8 %r1057, 0
  store i1 %r1058, ptr %r1032
  br label %sc_end_408
sc_end_408:
  %r1059 = load i1, ptr %r1032
  store i1 %r1059, ptr %r1031
  br i1 %r1059, label %sc_end_410, label %sc_rhs_409
sc_rhs_409:
  %r1060 = load ptr, ptr %r17
  %r1061 = call i8 @bs_str_eq(ptr %r1060, ptr @.str_130)
  %r1062 = icmp ne i8 %r1061, 0
  store i1 %r1062, ptr %r1031
  br label %sc_end_410
sc_end_410:
  %r1063 = load i1, ptr %r1031
  store i64 0, ptr %r1064
  br i1 %r1063, label %if_t_411, label %if_e_412
if_t_411:
  %r1065 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1066 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1066)
  %r1067 = getelementptr inbounds i8, ptr %r1065, i64 16
  store ptr %r1066, ptr %r1067
  call void @bs_inc_rc(ptr @.str_24)
  %r1068 = getelementptr inbounds i8, ptr %r1065, i64 24
  store ptr @.str_24, ptr %r1068
  %r1069 = load ptr, ptr %r746
  %r1070 = icmp ne ptr %r1069, %r1065
  br i1 %r1070, label %arc_d_414, label %arc_s_415
arc_d_414:
  call void @bs_dec_rc(ptr %r1069)
  br label %arc_s_415
arc_s_415:
  %r1071 = load ptr, ptr %r5
  %r1072 = icmp ne ptr %r1071, %r1065
  br i1 %r1072, label %arc_d_416, label %arc_s_417
arc_d_416:
  call void @bs_dec_rc(ptr %r1071)
  br label %arc_s_417
arc_s_417:
  ret ptr %r1065
if_e_412:
  br label %if_x_413
if_x_413:
  %r1073 = load i64, ptr %r1064
  %r1074 = inttoptr i64 %r1073 to ptr
  %r1078 = load ptr, ptr %r17
  %r1079 = call i8 @bs_str_eq(ptr %r1078, ptr @.str_131)
  %r1080 = icmp ne i8 %r1079, 0
  store i1 %r1080, ptr %r1077
  br i1 %r1080, label %sc_end_419, label %sc_rhs_418
sc_rhs_418:
  %r1081 = load ptr, ptr %r17
  %r1082 = call i8 @bs_str_eq(ptr %r1081, ptr @.str_132)
  %r1083 = icmp ne i8 %r1082, 0
  store i1 %r1083, ptr %r1077
  br label %sc_end_419
sc_end_419:
  %r1084 = load i1, ptr %r1077
  store i1 %r1084, ptr %r1076
  br i1 %r1084, label %sc_end_421, label %sc_rhs_420
sc_rhs_420:
  %r1085 = load ptr, ptr %r17
  %r1086 = call i8 @bs_str_eq(ptr %r1085, ptr @.str_133)
  %r1087 = icmp ne i8 %r1086, 0
  store i1 %r1087, ptr %r1076
  br label %sc_end_421
sc_end_421:
  %r1088 = load i1, ptr %r1076
  store i1 %r1088, ptr %r1075
  br i1 %r1088, label %sc_end_423, label %sc_rhs_422
sc_rhs_422:
  %r1089 = load ptr, ptr %r17
  %r1090 = call i8 @bs_str_eq(ptr %r1089, ptr @.str_134)
  %r1091 = icmp ne i8 %r1090, 0
  store i1 %r1091, ptr %r1075
  br label %sc_end_423
sc_end_423:
  %r1092 = load i1, ptr %r1075
  store i64 0, ptr %r1093
  br i1 %r1092, label %if_t_424, label %if_e_425
if_t_424:
  %r1094 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1095 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1095)
  %r1096 = getelementptr inbounds i8, ptr %r1094, i64 16
  store ptr %r1095, ptr %r1096
  call void @bs_inc_rc(ptr @.str_23)
  %r1097 = getelementptr inbounds i8, ptr %r1094, i64 24
  store ptr @.str_23, ptr %r1097
  %r1098 = load ptr, ptr %r746
  %r1099 = icmp ne ptr %r1098, %r1094
  br i1 %r1099, label %arc_d_427, label %arc_s_428
arc_d_427:
  call void @bs_dec_rc(ptr %r1098)
  br label %arc_s_428
arc_s_428:
  %r1100 = load ptr, ptr %r5
  %r1101 = icmp ne ptr %r1100, %r1094
  br i1 %r1101, label %arc_d_429, label %arc_s_430
arc_d_429:
  call void @bs_dec_rc(ptr %r1100)
  br label %arc_s_430
arc_s_430:
  ret ptr %r1094
if_e_425:
  br label %if_x_426
if_x_426:
  %r1102 = load i64, ptr %r1093
  %r1103 = inttoptr i64 %r1102 to ptr
  %r1106 = load ptr, ptr %r17
  %r1107 = call i8 @bs_str_eq(ptr %r1106, ptr @.str_135)
  %r1108 = icmp ne i8 %r1107, 0
  store i1 %r1108, ptr %r1105
  br i1 %r1108, label %sc_end_432, label %sc_rhs_431
sc_rhs_431:
  %r1109 = load ptr, ptr %r17
  %r1110 = call i8 @bs_str_eq(ptr %r1109, ptr @.str_136)
  %r1111 = icmp ne i8 %r1110, 0
  store i1 %r1111, ptr %r1105
  br label %sc_end_432
sc_end_432:
  %r1112 = load i1, ptr %r1105
  store i1 %r1112, ptr %r1104
  br i1 %r1112, label %sc_end_434, label %sc_rhs_433
sc_rhs_433:
  %r1113 = load ptr, ptr %r17
  %r1114 = call i8 @bs_str_eq(ptr %r1113, ptr @.str_116)
  %r1115 = icmp ne i8 %r1114, 0
  store i1 %r1115, ptr %r1104
  br label %sc_end_434
sc_end_434:
  %r1116 = load i1, ptr %r1104
  store i64 0, ptr %r1117
  br i1 %r1116, label %if_t_435, label %if_e_436
if_t_435:
  %r1118 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1119 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1119)
  %r1120 = getelementptr inbounds i8, ptr %r1118, i64 16
  store ptr %r1119, ptr %r1120
  call void @bs_inc_rc(ptr @.str_67)
  %r1121 = getelementptr inbounds i8, ptr %r1118, i64 24
  store ptr @.str_67, ptr %r1121
  %r1122 = load ptr, ptr %r746
  %r1123 = icmp ne ptr %r1122, %r1118
  br i1 %r1123, label %arc_d_438, label %arc_s_439
arc_d_438:
  call void @bs_dec_rc(ptr %r1122)
  br label %arc_s_439
arc_s_439:
  %r1124 = load ptr, ptr %r5
  %r1125 = icmp ne ptr %r1124, %r1118
  br i1 %r1125, label %arc_d_440, label %arc_s_441
arc_d_440:
  call void @bs_dec_rc(ptr %r1124)
  br label %arc_s_441
arc_s_441:
  ret ptr %r1118
if_e_436:
  br label %if_x_437
if_x_437:
  %r1126 = load i64, ptr %r1117
  %r1127 = inttoptr i64 %r1126 to ptr
  %r1131 = load ptr, ptr %r17
  %r1132 = call i8 @bs_str_eq(ptr %r1131, ptr @.str_124)
  %r1133 = icmp ne i8 %r1132, 0
  store i1 %r1133, ptr %r1130
  br i1 %r1133, label %sc_end_443, label %sc_rhs_442
sc_rhs_442:
  %r1134 = load ptr, ptr %r17
  %r1135 = call i8 @bs_str_eq(ptr %r1134, ptr @.str_117)
  %r1136 = icmp ne i8 %r1135, 0
  store i1 %r1136, ptr %r1130
  br label %sc_end_443
sc_end_443:
  %r1137 = load i1, ptr %r1130
  store i1 %r1137, ptr %r1129
  br i1 %r1137, label %sc_end_445, label %sc_rhs_444
sc_rhs_444:
  %r1138 = load ptr, ptr %r17
  %r1139 = call i8 @bs_str_eq(ptr %r1138, ptr @.str_137)
  %r1140 = icmp ne i8 %r1139, 0
  store i1 %r1140, ptr %r1129
  br label %sc_end_445
sc_end_445:
  %r1141 = load i1, ptr %r1129
  store i1 %r1141, ptr %r1128
  br i1 %r1141, label %sc_end_447, label %sc_rhs_446
sc_rhs_446:
  %r1142 = load ptr, ptr %r17
  %r1143 = call i8 @bs_str_eq(ptr %r1142, ptr @.str_138)
  %r1144 = icmp ne i8 %r1143, 0
  store i1 %r1144, ptr %r1128
  br label %sc_end_447
sc_end_447:
  %r1145 = load i1, ptr %r1128
  store i64 0, ptr %r1146
  br i1 %r1145, label %if_t_448, label %if_e_449
if_t_448:
  %r1147 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1148 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1148)
  %r1149 = getelementptr inbounds i8, ptr %r1147, i64 16
  store ptr %r1148, ptr %r1149
  %r1150 = load ptr, ptr %r746
  %r1151 = getelementptr inbounds i8, ptr %r1150, i64 24
  %r1152 = load ptr, ptr %r1151
  call void @bs_inc_rc(ptr %r1152)
  %r1153 = getelementptr inbounds i8, ptr %r1147, i64 24
  store ptr %r1152, ptr %r1153
  %r1154 = load ptr, ptr %r746
  %r1155 = icmp ne ptr %r1154, %r1147
  br i1 %r1155, label %arc_d_451, label %arc_s_452
arc_d_451:
  call void @bs_dec_rc(ptr %r1154)
  br label %arc_s_452
arc_s_452:
  %r1156 = load ptr, ptr %r5
  %r1157 = icmp ne ptr %r1156, %r1147
  br i1 %r1157, label %arc_d_453, label %arc_s_454
arc_d_453:
  call void @bs_dec_rc(ptr %r1156)
  br label %arc_s_454
arc_s_454:
  ret ptr %r1147
if_e_449:
  br label %if_x_450
if_x_450:
  %r1158 = load i64, ptr %r1146
  %r1159 = inttoptr i64 %r1158 to ptr
  %r1160 = load ptr, ptr %r17
  %r1161 = call i8 @bs_str_eq(ptr %r1160, ptr @.str_139)
  %r1162 = icmp ne i8 %r1161, 0
  store i64 0, ptr %r1163
  br i1 %r1162, label %if_t_455, label %if_e_456
if_t_455:
  %r1164 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1165 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1165)
  %r1166 = getelementptr inbounds i8, ptr %r1164, i64 16
  store ptr %r1165, ptr %r1166
  call void @bs_inc_rc(ptr @.str_8)
  %r1167 = getelementptr inbounds i8, ptr %r1164, i64 24
  store ptr @.str_8, ptr %r1167
  %r1168 = load ptr, ptr %r746
  %r1169 = icmp ne ptr %r1168, %r1164
  br i1 %r1169, label %arc_d_458, label %arc_s_459
arc_d_458:
  call void @bs_dec_rc(ptr %r1168)
  br label %arc_s_459
arc_s_459:
  %r1170 = load ptr, ptr %r5
  %r1171 = icmp ne ptr %r1170, %r1164
  br i1 %r1171, label %arc_d_460, label %arc_s_461
arc_d_460:
  call void @bs_dec_rc(ptr %r1170)
  br label %arc_s_461
arc_s_461:
  ret ptr %r1164
if_e_456:
  br label %if_x_457
if_x_457:
  %r1172 = load i64, ptr %r1163
  %r1173 = inttoptr i64 %r1172 to ptr
  %r1174 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1175 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1175)
  %r1176 = getelementptr inbounds i8, ptr %r1174, i64 16
  store ptr %r1175, ptr %r1176
  call void @bs_inc_rc(ptr @.str_4)
  %r1177 = getelementptr inbounds i8, ptr %r1174, i64 24
  store ptr @.str_4, ptr %r1177
  %r1178 = load ptr, ptr %r746
  %r1179 = icmp ne ptr %r1178, %r1174
  br i1 %r1179, label %arc_d_462, label %arc_s_463
arc_d_462:
  call void @bs_dec_rc(ptr %r1178)
  br label %arc_s_463
arc_s_463:
  %r1180 = load ptr, ptr %r5
  %r1181 = icmp ne ptr %r1180, %r1174
  br i1 %r1181, label %arc_d_464, label %arc_s_465
arc_d_464:
  call void @bs_dec_rc(ptr %r1180)
  br label %arc_s_465
arc_s_465:
  ret ptr %r1174
if_e_5:
  br label %if_x_6
if_x_6:
  %r1182 = load i64, ptr %r19
  %r1183 = inttoptr i64 %r1182 to ptr
  %r1184 = ptrtoint ptr %r1183 to i64
  store i64 %r1184, ptr %r7
  br label %m_end_1
m_next_3:
  %r1185 = getelementptr inbounds i8, ptr %r6, i64 16
  %r1186 = load i64, ptr %r1185
  %r1187 = icmp eq i64 %r1186, 15
  br i1 %r1187, label %m_arm_466, label %m_next_467
m_arm_466:
  %r1188 = getelementptr inbounds i8, ptr %r6, i64 24
  %r1189 = load i64, ptr %r1188
  %r1191 = inttoptr i64 %r1189 to ptr
  store ptr %r1191, ptr %r1190
  store i64 0, ptr %r1192
  br i1 true, label %if_t_468, label %if_e_469
if_t_468:
  %r1193 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1193, ptr %r1194
  %r1195 = load ptr, ptr %r3
  %r1196 = getelementptr inbounds i8, ptr %r1195, i64 12
  %r1197 = load i32, ptr %r1196
  %r1198 = zext i32 %r1197 to i64
  %r1199 = getelementptr inbounds i8, ptr %r1195, i64 24
  %r1200 = load ptr, ptr %r1199
  store i64 0, ptr %r1201
  br label %f_c_471
f_c_471:
  %r1203 = load i64, ptr %r1201
  %r1204 = icmp slt i64 %r1203, %r1198
  br i1 %r1204, label %f_b_472, label %f_e_474
f_b_472:
  %r1205 = getelementptr inbounds i64, ptr %r1200, i64 %r1203
  %r1206 = load i64, ptr %r1205
  %r1207 = inttoptr i64 %r1206 to ptr
  store ptr %r1207, ptr %r1202
  %r1208 = load ptr, ptr %r5
  %r1209 = load ptr, ptr %r1202
  %r1210 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1208, ptr %r1209)
  store ptr %r1210, ptr %r1211
  %r1212 = load ptr, ptr %r1211
  %r1213 = getelementptr inbounds i8, ptr %r1212, i64 16
  %r1214 = load ptr, ptr %r1213
  call void @bs_inc_rc(ptr %r1214)
  store ptr %r1214, ptr %r5
  %r1215 = load ptr, ptr %r1194
  %r1216 = load ptr, ptr %r1211
  %r1217 = getelementptr inbounds i8, ptr %r1216, i64 24
  %r1218 = load ptr, ptr %r1217
  call void @bs_inc_rc(ptr %r1218)
  %r1219 = ptrtoint ptr %r1218 to i64
  %r1220 = call ptr @bs_list_push(ptr %r1215, i64 %r1219)
  store ptr %r1220, ptr %r1194
  %r1221 = load ptr, ptr %r1211
  call void @bs_dec_rc(ptr %r1221)
  br label %f_s_473
f_s_473:
  %r1222 = add i64 %r1203, 1
  store i64 %r1222, ptr %r1201
  br label %f_c_471
f_e_474:
  %r1225 = load ptr, ptr %r1190
  %r1226 = call i8 @bs_str_eq(ptr %r1225, ptr @.str_32)
  %r1227 = icmp ne i8 %r1226, 0
  store i1 %r1227, ptr %r1224
  br i1 %r1227, label %sc_end_476, label %sc_rhs_475
sc_rhs_475:
  %r1228 = load ptr, ptr %r1190
  %r1229 = call i8 @bs_str_eq(ptr %r1228, ptr @.str_139)
  %r1230 = icmp ne i8 %r1229, 0
  store i1 %r1230, ptr %r1224
  br label %sc_end_476
sc_end_476:
  %r1231 = load i1, ptr %r1224
  store i1 %r1231, ptr %r1223
  br i1 %r1231, label %sc_end_478, label %sc_rhs_477
sc_rhs_477:
  %r1232 = load ptr, ptr %r1190
  %r1233 = call i8 @bs_str_eq(ptr %r1232, ptr @.str_138)
  %r1234 = icmp ne i8 %r1233, 0
  store i1 %r1234, ptr %r1223
  br label %sc_end_478
sc_end_478:
  %r1235 = load i1, ptr %r1223
  store i64 0, ptr %r1236
  br i1 %r1235, label %if_t_479, label %if_e_480
if_t_479:
  %r1237 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1238 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1238)
  %r1239 = getelementptr inbounds i8, ptr %r1237, i64 16
  store ptr %r1238, ptr %r1239
  call void @bs_inc_rc(ptr @.str_4)
  %r1240 = getelementptr inbounds i8, ptr %r1237, i64 24
  store ptr @.str_4, ptr %r1240
  %r1241 = load ptr, ptr %r1194
  %r1242 = icmp ne ptr %r1241, %r1237
  br i1 %r1242, label %arc_d_482, label %arc_s_483
arc_d_482:
  call void @bs_dec_rc(ptr %r1241)
  br label %arc_s_483
arc_s_483:
  %r1243 = load ptr, ptr %r5
  %r1244 = icmp ne ptr %r1243, %r1237
  br i1 %r1244, label %arc_d_484, label %arc_s_485
arc_d_484:
  call void @bs_dec_rc(ptr %r1243)
  br label %arc_s_485
arc_s_485:
  ret ptr %r1237
if_e_480:
  br label %if_x_481
if_x_481:
  %r1245 = load i64, ptr %r1236
  %r1246 = inttoptr i64 %r1245 to ptr
  %r1247 = load ptr, ptr %r5
  %r1248 = getelementptr inbounds i8, ptr %r1247, i64 96
  %r1249 = load ptr, ptr %r1248
  %r1250 = load ptr, ptr %r1190
  %r1251 = call i8 @bs_map_has(ptr %r1249, ptr %r1250)
  %r1252 = icmp ne i8 %r1251, 0
  store i64 0, ptr %r1253
  br i1 %r1252, label %if_t_486, label %if_e_487
if_t_486:
  %r1254 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1255 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1255)
  %r1256 = getelementptr inbounds i8, ptr %r1254, i64 16
  store ptr %r1255, ptr %r1256
  %r1257 = load ptr, ptr %r5
  %r1258 = getelementptr inbounds i8, ptr %r1257, i64 96
  %r1259 = load ptr, ptr %r1258
  %r1260 = load ptr, ptr %r1190
  %r1261 = call ptr @bs_map_get(ptr %r1259, ptr %r1260)
  %r1262 = getelementptr inbounds i8, ptr %r1261, i64 16
  %r1263 = load i64, ptr %r1262
  %r1264 = icmp eq i64 %r1263, 0
  br i1 %r1264, label %coal_fb_489, label %coal_ok_490
coal_fb_489:
  store ptr @.str_4, ptr %r1265
  br label %coal_end_491
coal_ok_490:
  %r1266 = getelementptr inbounds i8, ptr %r1261, i64 24
  %r1267 = load i64, ptr %r1266
  %r1268 = inttoptr i64 %r1267 to ptr
  store ptr %r1268, ptr %r1265
  br label %coal_end_491
coal_end_491:
  %r1269 = load ptr, ptr %r1265
  call void @bs_inc_rc(ptr %r1269)
  %r1270 = getelementptr inbounds i8, ptr %r1254, i64 24
  store ptr %r1269, ptr %r1270
  %r1271 = load ptr, ptr %r1194
  %r1272 = icmp ne ptr %r1271, %r1254
  br i1 %r1272, label %arc_d_492, label %arc_s_493
arc_d_492:
  call void @bs_dec_rc(ptr %r1271)
  br label %arc_s_493
arc_s_493:
  %r1273 = load ptr, ptr %r5
  %r1274 = icmp ne ptr %r1273, %r1254
  br i1 %r1274, label %arc_d_494, label %arc_s_495
arc_d_494:
  call void @bs_dec_rc(ptr %r1273)
  br label %arc_s_495
arc_s_495:
  ret ptr %r1254
if_e_487:
  br label %if_x_488
if_x_488:
  %r1275 = load i64, ptr %r1253
  %r1276 = inttoptr i64 %r1275 to ptr
  %r1277 = load ptr, ptr %r5
  %r1278 = getelementptr inbounds i8, ptr %r1277, i64 72
  %r1279 = load ptr, ptr %r1278
  %r1280 = load ptr, ptr %r1190
  %r1281 = call i8 @bs_map_has(ptr %r1279, ptr %r1280)
  %r1282 = icmp ne i8 %r1281, 0
  store i64 0, ptr %r1283
  br i1 %r1282, label %if_t_496, label %if_e_497
if_t_496:
  %r1284 = load ptr, ptr %r5
  %r1285 = getelementptr inbounds i8, ptr %r1284, i64 72
  %r1286 = load ptr, ptr %r1285
  %r1287 = load ptr, ptr %r1190
  %r1288 = call ptr @bs_map_get(ptr %r1286, ptr %r1287)
  %r1289 = getelementptr inbounds i8, ptr %r1288, i64 16
  %r1290 = load i64, ptr %r1289
  %r1291 = icmp eq i64 %r1290, 0
  br i1 %r1291, label %coal_fb_499, label %coal_ok_500
coal_fb_499:
  %r1293 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1293, ptr %r1292
  br label %coal_end_501
coal_ok_500:
  %r1294 = getelementptr inbounds i8, ptr %r1288, i64 24
  %r1295 = load i64, ptr %r1294
  %r1296 = inttoptr i64 %r1295 to ptr
  store ptr %r1296, ptr %r1292
  br label %coal_end_501
coal_end_501:
  %r1297 = load ptr, ptr %r1292
  store ptr %r1297, ptr %r1298
  call void @bs_inc_rc(ptr %r1297)
  %r1299 = load ptr, ptr %r3
  %r1300 = getelementptr inbounds i8, ptr %r1299, i64 12
  %r1301 = load i32, ptr %r1300
  %r1302 = zext i32 %r1301 to i64
  %r1303 = load ptr, ptr %r1298
  %r1304 = getelementptr inbounds i8, ptr %r1303, i64 12
  %r1305 = load i32, ptr %r1304
  %r1306 = zext i32 %r1305 to i64
  %r1307 = icmp ne i64 %r1302, %r1306
  store i64 0, ptr %r1308
  br i1 %r1307, label %if_t_502, label %if_e_503
if_t_502:
  %r1309 = load ptr, ptr %r1298
  %r1310 = getelementptr inbounds i8, ptr %r1309, i64 12
  %r1311 = load i32, ptr %r1310
  %r1312 = zext i32 %r1311 to i64
  store i64 %r1312, ptr %r1313
  %r1314 = load ptr, ptr %r3
  %r1315 = getelementptr inbounds i8, ptr %r1314, i64 12
  %r1316 = load i32, ptr %r1315
  %r1317 = zext i32 %r1316 to i64
  store i64 %r1317, ptr %r1318
  %r1319 = load ptr, ptr %r5
  %r1320 = load ptr, ptr %r5
  %r1321 = getelementptr inbounds i8, ptr %r1320, i64 16
  %r1322 = load ptr, ptr %r1321
  %r1323 = call ptr @bs_str_concat(ptr @.str_140, ptr %r1322)
  %r1324 = call ptr @bs_str_concat(ptr %r1323, ptr @.str_44)
  %r1325 = load ptr, ptr %r5
  %r1326 = getelementptr inbounds i8, ptr %r1325, i64 24
  %r1327 = load ptr, ptr %r1326
  %r1328 = call ptr @bs_str_concat(ptr %r1324, ptr %r1327)
  %r1329 = call ptr @bs_str_concat(ptr %r1328, ptr @.str_141)
  %r1330 = load ptr, ptr %r1190
  %r1331 = call ptr @bs_str_concat(ptr %r1329, ptr %r1330)
  %r1332 = call ptr @bs_str_concat(ptr %r1331, ptr @.str_142)
  %r1333 = load i64, ptr %r1313
  %r1334 = call ptr @bs_int_to_str(i64 %r1333)
  %r1335 = call ptr @bs_str_concat(ptr %r1332, ptr %r1334)
  %r1336 = call ptr @bs_str_concat(ptr %r1335, ptr @.str_143)
  %r1337 = load i64, ptr %r1318
  %r1338 = call ptr @bs_int_to_str(i64 %r1337)
  %r1339 = call ptr @bs_str_concat(ptr %r1336, ptr %r1338)
  %r1340 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1319, ptr %r1339)
  store ptr %r1340, ptr %r5
  store i64 0, ptr %r1308
  br label %if_x_504
if_e_503:
  store i64 0, ptr %r1341
  br label %w_c_505
w_c_505:
  %r1342 = load i64, ptr %r1341
  %r1343 = load ptr, ptr %r1298
  %r1344 = getelementptr inbounds i8, ptr %r1343, i64 12
  %r1345 = load i32, ptr %r1344
  %r1346 = zext i32 %r1345 to i64
  %r1347 = icmp slt i64 %r1342, %r1346
  br i1 %r1347, label %w_b_506, label %w_e_507
w_b_506:
  %r1348 = load ptr, ptr %r1298
  %r1349 = load i64, ptr %r1341
  %r1350 = getelementptr inbounds i8, ptr %r1348, i64 24
  %r1351 = load ptr, ptr %r1350
  %r1352 = getelementptr inbounds i64, ptr %r1351, i64 %r1349
  %r1353 = load i64, ptr %r1352
  %r1354 = inttoptr i64 %r1353 to ptr
  %r1355 = getelementptr inbounds i8, ptr %r1354, i64 24
  %r1356 = load ptr, ptr %r1355
  %r1357 = load ptr, ptr %r1194
  %r1358 = load i64, ptr %r1341
  %r1359 = getelementptr inbounds i8, ptr %r1357, i64 24
  %r1360 = load ptr, ptr %r1359
  %r1361 = getelementptr inbounds i64, ptr %r1360, i64 %r1358
  %r1362 = load i64, ptr %r1361
  %r1363 = inttoptr i64 %r1362 to ptr
  %r1364 = call i1 @bs_fn_core_check_bs_types_compatible(ptr %r1356, ptr %r1363)
  %r1366 = xor i1 %r1364, true
  store i64 0, ptr %r1367
  br i1 %r1366, label %if_t_508, label %if_e_509
if_t_508:
  %r1368 = load ptr, ptr %r1298
  %r1369 = load i64, ptr %r1341
  %r1370 = getelementptr inbounds i8, ptr %r1368, i64 24
  %r1371 = load ptr, ptr %r1370
  %r1372 = getelementptr inbounds i64, ptr %r1371, i64 %r1369
  %r1373 = load i64, ptr %r1372
  %r1374 = inttoptr i64 %r1373 to ptr
  %r1375 = getelementptr inbounds i8, ptr %r1374, i64 16
  %r1376 = load ptr, ptr %r1375
  store ptr %r1376, ptr %r1377
  call void @bs_inc_rc(ptr %r1376)
  %r1378 = load ptr, ptr %r1298
  %r1379 = load i64, ptr %r1341
  %r1380 = getelementptr inbounds i8, ptr %r1378, i64 24
  %r1381 = load ptr, ptr %r1380
  %r1382 = getelementptr inbounds i64, ptr %r1381, i64 %r1379
  %r1383 = load i64, ptr %r1382
  %r1384 = inttoptr i64 %r1383 to ptr
  %r1385 = getelementptr inbounds i8, ptr %r1384, i64 24
  %r1386 = load ptr, ptr %r1385
  store ptr %r1386, ptr %r1387
  call void @bs_inc_rc(ptr %r1386)
  %r1388 = load ptr, ptr %r1194
  %r1389 = load i64, ptr %r1341
  %r1390 = getelementptr inbounds i8, ptr %r1388, i64 24
  %r1391 = load ptr, ptr %r1390
  %r1392 = getelementptr inbounds i64, ptr %r1391, i64 %r1389
  %r1393 = load i64, ptr %r1392
  %r1394 = inttoptr i64 %r1393 to ptr
  store ptr %r1394, ptr %r1395
  call void @bs_inc_rc(ptr %r1394)
  %r1396 = load ptr, ptr %r5
  %r1397 = load ptr, ptr %r5
  %r1398 = getelementptr inbounds i8, ptr %r1397, i64 16
  %r1399 = load ptr, ptr %r1398
  %r1400 = call ptr @bs_str_concat(ptr @.str_144, ptr %r1399)
  %r1401 = call ptr @bs_str_concat(ptr %r1400, ptr @.str_44)
  %r1402 = load ptr, ptr %r5
  %r1403 = getelementptr inbounds i8, ptr %r1402, i64 24
  %r1404 = load ptr, ptr %r1403
  %r1405 = call ptr @bs_str_concat(ptr %r1401, ptr %r1404)
  %r1406 = call ptr @bs_str_concat(ptr %r1405, ptr @.str_145)
  %r1407 = load ptr, ptr %r1377
  %r1408 = call ptr @bs_str_concat(ptr %r1406, ptr %r1407)
  %r1409 = call ptr @bs_str_concat(ptr %r1408, ptr @.str_146)
  %r1410 = load ptr, ptr %r1190
  %r1411 = call ptr @bs_str_concat(ptr %r1409, ptr %r1410)
  %r1412 = call ptr @bs_str_concat(ptr %r1411, ptr @.str_147)
  %r1413 = load ptr, ptr %r1387
  %r1414 = call ptr @bs_str_concat(ptr %r1412, ptr %r1413)
  %r1415 = call ptr @bs_str_concat(ptr %r1414, ptr @.str_148)
  %r1416 = load ptr, ptr %r1395
  %r1417 = call ptr @bs_str_concat(ptr %r1415, ptr %r1416)
  %r1418 = call ptr @bs_str_concat(ptr %r1417, ptr @.str_47)
  %r1419 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1396, ptr %r1418)
  store ptr %r1419, ptr %r5
  %r1420 = load ptr, ptr %r1395
  call void @bs_dec_rc(ptr %r1420)
  %r1421 = load ptr, ptr %r1387
  call void @bs_dec_rc(ptr %r1421)
  %r1422 = load ptr, ptr %r1377
  call void @bs_dec_rc(ptr %r1422)
  store i64 0, ptr %r1367
  br label %if_x_510
if_e_509:
  br label %if_x_510
if_x_510:
  %r1423 = load i64, ptr %r1367
  %r1424 = load i64, ptr %r1341
  %r1425 = add i64 %r1424, 1
  store i64 %r1425, ptr %r1341
  br label %w_c_505
w_e_507:
  store i64 0, ptr %r1308
  br label %if_x_504
if_x_504:
  %r1426 = load i64, ptr %r1308
  %r1427 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1428 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1428)
  %r1429 = getelementptr inbounds i8, ptr %r1427, i64 16
  store ptr %r1428, ptr %r1429
  %r1430 = load ptr, ptr %r5
  %r1431 = getelementptr inbounds i8, ptr %r1430, i64 80
  %r1432 = load ptr, ptr %r1431
  %r1433 = load ptr, ptr %r1190
  %r1434 = call ptr @bs_map_get(ptr %r1432, ptr %r1433)
  %r1435 = getelementptr inbounds i8, ptr %r1434, i64 16
  %r1436 = load i64, ptr %r1435
  %r1437 = icmp eq i64 %r1436, 0
  br i1 %r1437, label %coal_fb_511, label %coal_ok_512
coal_fb_511:
  store ptr @.str_4, ptr %r1438
  br label %coal_end_513
coal_ok_512:
  %r1439 = getelementptr inbounds i8, ptr %r1434, i64 24
  %r1440 = load i64, ptr %r1439
  %r1441 = inttoptr i64 %r1440 to ptr
  store ptr %r1441, ptr %r1438
  br label %coal_end_513
coal_end_513:
  %r1442 = load ptr, ptr %r1438
  call void @bs_inc_rc(ptr %r1442)
  %r1443 = getelementptr inbounds i8, ptr %r1427, i64 24
  store ptr %r1442, ptr %r1443
  %r1444 = load ptr, ptr %r1298
  %r1445 = icmp ne ptr %r1444, %r1427
  br i1 %r1445, label %arc_d_514, label %arc_s_515
arc_d_514:
  call void @bs_dec_rc(ptr %r1444)
  br label %arc_s_515
arc_s_515:
  %r1446 = load ptr, ptr %r1194
  %r1447 = icmp ne ptr %r1446, %r1427
  br i1 %r1447, label %arc_d_516, label %arc_s_517
arc_d_516:
  call void @bs_dec_rc(ptr %r1446)
  br label %arc_s_517
arc_s_517:
  %r1448 = load ptr, ptr %r5
  %r1449 = icmp ne ptr %r1448, %r1427
  br i1 %r1449, label %arc_d_518, label %arc_s_519
arc_d_518:
  call void @bs_dec_rc(ptr %r1448)
  br label %arc_s_519
arc_s_519:
  ret ptr %r1427
if_e_497:
  br label %if_x_498
if_x_498:
  %r1450 = load i64, ptr %r1283
  %r1451 = inttoptr i64 %r1450 to ptr
  %r1452 = load ptr, ptr %r1190
  %r1453 = load ptr, ptr %r5
  %r1454 = getelementptr inbounds i8, ptr %r1453, i64 80
  %r1455 = load ptr, ptr %r1454
  %r1456 = call ptr @bs_map_keys(ptr %r1455)
  %r1457 = call ptr @bs_fn_core_check_bs_suggest_similar(ptr %r1452, ptr %r1456)
  store ptr %r1457, ptr %r1458
  %r1459 = load ptr, ptr %r5
  %r1460 = load ptr, ptr %r5
  %r1461 = getelementptr inbounds i8, ptr %r1460, i64 16
  %r1462 = load ptr, ptr %r1461
  %r1463 = call ptr @bs_str_concat(ptr @.str_149, ptr %r1462)
  %r1464 = call ptr @bs_str_concat(ptr %r1463, ptr @.str_44)
  %r1465 = load ptr, ptr %r5
  %r1466 = getelementptr inbounds i8, ptr %r1465, i64 24
  %r1467 = load ptr, ptr %r1466
  %r1468 = call ptr @bs_str_concat(ptr %r1464, ptr %r1467)
  %r1469 = call ptr @bs_str_concat(ptr %r1468, ptr @.str_150)
  %r1470 = load ptr, ptr %r1190
  %r1471 = call ptr @bs_str_concat(ptr %r1469, ptr %r1470)
  %r1472 = call ptr @bs_str_concat(ptr %r1471, ptr @.str_47)
  %r1473 = load ptr, ptr %r1458
  %r1474 = call ptr @bs_str_concat(ptr %r1472, ptr %r1473)
  %r1475 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r1459, ptr %r1474)
  store ptr %r1475, ptr %r5
  %r1476 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1477 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1477)
  %r1478 = getelementptr inbounds i8, ptr %r1476, i64 16
  store ptr %r1477, ptr %r1478
  call void @bs_inc_rc(ptr @.str_4)
  %r1479 = getelementptr inbounds i8, ptr %r1476, i64 24
  store ptr @.str_4, ptr %r1479
  %r1480 = load ptr, ptr %r1458
  %r1481 = icmp ne ptr %r1480, %r1476
  br i1 %r1481, label %arc_d_520, label %arc_s_521
arc_d_520:
  call void @bs_dec_rc(ptr %r1480)
  br label %arc_s_521
arc_s_521:
  %r1482 = load ptr, ptr %r1194
  %r1483 = icmp ne ptr %r1482, %r1476
  br i1 %r1483, label %arc_d_522, label %arc_s_523
arc_d_522:
  call void @bs_dec_rc(ptr %r1482)
  br label %arc_s_523
arc_s_523:
  %r1484 = ptrtoint ptr %r1476 to i64
  store i64 %r1484, ptr %r1192
  br label %if_x_470
if_e_469:
  br label %if_x_470
if_x_470:
  %r1485 = load i64, ptr %r1192
  %r1486 = inttoptr i64 %r1485 to ptr
  %r1487 = ptrtoint ptr %r1486 to i64
  store i64 %r1487, ptr %r7
  br label %m_end_1
m_next_467:
  store i64 0, ptr %r1488
  br i1 true, label %if_t_524, label %if_e_525
if_t_524:
  %r1489 = load ptr, ptr %r3
  %r1490 = getelementptr inbounds i8, ptr %r1489, i64 12
  %r1491 = load i32, ptr %r1490
  %r1492 = zext i32 %r1491 to i64
  %r1493 = getelementptr inbounds i8, ptr %r1489, i64 24
  %r1494 = load ptr, ptr %r1493
  store i64 0, ptr %r1495
  br label %f_c_527
f_c_527:
  %r1497 = load i64, ptr %r1495
  %r1498 = icmp slt i64 %r1497, %r1492
  br i1 %r1498, label %f_b_528, label %f_e_530
f_b_528:
  %r1499 = getelementptr inbounds i64, ptr %r1494, i64 %r1497
  %r1500 = load i64, ptr %r1499
  %r1501 = inttoptr i64 %r1500 to ptr
  store ptr %r1501, ptr %r1496
  %r1502 = load ptr, ptr %r5
  %r1503 = load ptr, ptr %r1496
  %r1504 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r1502, ptr %r1503)
  store ptr %r1504, ptr %r1505
  %r1506 = load ptr, ptr %r1505
  %r1507 = getelementptr inbounds i8, ptr %r1506, i64 16
  %r1508 = load ptr, ptr %r1507
  call void @bs_inc_rc(ptr %r1508)
  store ptr %r1508, ptr %r5
  %r1509 = load ptr, ptr %r1505
  call void @bs_dec_rc(ptr %r1509)
  br label %f_s_529
f_s_529:
  %r1510 = add i64 %r1497, 1
  store i64 %r1510, ptr %r1495
  br label %f_c_527
f_e_530:
  %r1511 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r1512 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1512)
  %r1513 = getelementptr inbounds i8, ptr %r1511, i64 16
  store ptr %r1512, ptr %r1513
  call void @bs_inc_rc(ptr @.str_4)
  %r1514 = getelementptr inbounds i8, ptr %r1511, i64 24
  store ptr @.str_4, ptr %r1514
  %r1515 = ptrtoint ptr %r1511 to i64
  store i64 %r1515, ptr %r1488
  br label %if_x_526
if_e_525:
  br label %if_x_526
if_x_526:
  %r1516 = load i64, ptr %r1488
  %r1517 = inttoptr i64 %r1516 to ptr
  %r1518 = ptrtoint ptr %r1517 to i64
  store i64 %r1518, ptr %r7
  br label %m_end_1
m_end_1:
  %r1519 = load i64, ptr %r7
  %r1520 = inttoptr i64 %r1519 to ptr
  call void @bs_inc_rc(ptr %r1520)
  %r1521 = load ptr, ptr %r5
  %r1522 = icmp ne ptr %r1521, %r1520
  br i1 %r1522, label %arc_d_531, label %arc_s_532
arc_d_531:
  call void @bs_dec_rc(ptr %r1521)
  br label %arc_s_532
arc_s_532:
  ret ptr %r1520
}

define ptr @bs_fn_core_check_bs_check_stmt(ptr %arg_ctx, ptr %arg_st) {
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
  %r46 = alloca i64
  %r74 = alloca i64
  %r83 = alloca ptr
  %r95 = alloca i64
  %r123 = alloca ptr
  %r127 = alloca ptr
  %r129 = alloca i64
  %r133 = alloca ptr
  %r137 = alloca i1
  %r153 = alloca i64
  %r188 = alloca ptr
  %r190 = alloca i64
  %r194 = alloca ptr
  %r198 = alloca i1
  %r199 = alloca i1
  %r221 = alloca i64
  %r263 = alloca ptr
  %r267 = alloca ptr
  %r269 = alloca i64
  %r273 = alloca ptr
  %r279 = alloca ptr
  %r299 = alloca ptr
  %r303 = alloca ptr
  %r307 = alloca ptr
  %r309 = alloca i64
  %r313 = alloca ptr
  %r319 = alloca ptr
  %r325 = alloca ptr
  %r330 = alloca ptr
  %r341 = alloca ptr
  %r345 = alloca ptr
  %r394 = alloca ptr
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
  %r37 = icmp eq i8 %r36, 0
  store i1 %r37, ptr %r34
  br i1 %r37, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r38 = load ptr, ptr %r20
  %r39 = load ptr, ptr %r30
  %r40 = getelementptr inbounds i8, ptr %r39, i64 24
  %r41 = load ptr, ptr %r40
  %r42 = call i1 @bs_fn_core_check_bs_types_compatible(ptr %r38, ptr %r41)
  %r44 = xor i1 %r42, true
  store i1 %r44, ptr %r34
  br label %sc_end_8
sc_end_8:
  %r45 = load i1, ptr %r34
  store i64 0, ptr %r46
  br i1 %r45, label %if_t_9, label %if_e_10
if_t_9:
  %r47 = load ptr, ptr %r4
  %r48 = load ptr, ptr %r4
  %r49 = getelementptr inbounds i8, ptr %r48, i64 16
  %r50 = load ptr, ptr %r49
  %r51 = call ptr @bs_str_concat(ptr @.str_151, ptr %r50)
  %r52 = call ptr @bs_str_concat(ptr %r51, ptr @.str_44)
  %r53 = load ptr, ptr %r4
  %r54 = getelementptr inbounds i8, ptr %r53, i64 24
  %r55 = load ptr, ptr %r54
  %r56 = call ptr @bs_str_concat(ptr %r52, ptr %r55)
  %r57 = call ptr @bs_str_concat(ptr %r56, ptr @.str_152)
  %r58 = load ptr, ptr %r16
  %r59 = call ptr @bs_str_concat(ptr %r57, ptr %r58)
  %r60 = call ptr @bs_str_concat(ptr %r59, ptr @.str_153)
  %r61 = load ptr, ptr %r20
  %r62 = call ptr @bs_str_concat(ptr %r60, ptr %r61)
  %r63 = call ptr @bs_str_concat(ptr %r62, ptr @.str_154)
  %r64 = load ptr, ptr %r30
  %r65 = getelementptr inbounds i8, ptr %r64, i64 24
  %r66 = load ptr, ptr %r65
  %r67 = call ptr @bs_str_concat(ptr %r63, ptr %r66)
  %r68 = call ptr @bs_str_concat(ptr %r67, ptr @.str_47)
  %r69 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r47, ptr %r68)
  store ptr %r69, ptr %r4
  store i64 0, ptr %r46
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r70 = load i64, ptr %r46
  %r71 = load ptr, ptr %r20
  %r72 = call i8 @bs_str_eq(ptr %r71, ptr @.str_3)
  %r73 = icmp eq i8 %r72, 0
  store i64 0, ptr %r74
  br i1 %r73, label %if_t_12, label %if_e_13
if_t_12:
  %r75 = load ptr, ptr %r20
  %r76 = ptrtoint ptr %r75 to i64
  store i64 %r76, ptr %r74
  br label %if_x_14
if_e_13:
  %r77 = load ptr, ptr %r30
  %r78 = getelementptr inbounds i8, ptr %r77, i64 24
  %r79 = load ptr, ptr %r78
  %r80 = ptrtoint ptr %r79 to i64
  store i64 %r80, ptr %r74
  br label %if_x_14
if_x_14:
  %r81 = load i64, ptr %r74
  %r82 = inttoptr i64 %r81 to ptr
  store ptr %r82, ptr %r83
  call void @bs_inc_rc(ptr %r82)
  %r84 = load ptr, ptr %r4
  %r85 = call ptr @bs_record_reuse(ptr %r84, i64 13)
  %r86 = load ptr, ptr %r4
  %r87 = getelementptr inbounds i8, ptr %r86, i64 56
  %r88 = load ptr, ptr %r87
  %r89 = load ptr, ptr %r16
  %r90 = load ptr, ptr %r83
  call void @bs_inc_rc(ptr %r90)
  %r91 = ptrtoint ptr %r90 to i64
  %r92 = call ptr @bs_map_set(ptr %r88, ptr %r89, i64 %r91)
  call void @bs_inc_rc(ptr %r92)
  %r93 = getelementptr inbounds i8, ptr %r85, i64 56
  store ptr %r92, ptr %r93
  call void @bs_inc_rc(ptr %r85)
  store ptr %r85, ptr %r4
  %r94 = load i1, ptr %r12
  store i64 0, ptr %r95
  br i1 %r94, label %if_t_15, label %if_e_16
if_t_15:
  %r96 = load ptr, ptr %r4
  %r97 = call ptr @bs_record_reuse(ptr %r96, i64 13)
  %r98 = load ptr, ptr %r4
  %r99 = getelementptr inbounds i8, ptr %r98, i64 64
  %r100 = load ptr, ptr %r99
  %r101 = load ptr, ptr %r16
  call void @bs_inc_rc(ptr @.str_155)
  %r102 = ptrtoint ptr @.str_155 to i64
  %r103 = call ptr @bs_map_set(ptr %r100, ptr %r101, i64 %r102)
  call void @bs_inc_rc(ptr %r103)
  %r104 = getelementptr inbounds i8, ptr %r97, i64 64
  store ptr %r103, ptr %r104
  call void @bs_inc_rc(ptr %r97)
  store ptr %r97, ptr %r4
  store i64 0, ptr %r95
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r105 = load i64, ptr %r95
  %r106 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r107 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r107)
  %r108 = getelementptr inbounds i8, ptr %r106, i64 16
  store ptr %r107, ptr %r108
  call void @bs_inc_rc(ptr @.str_5)
  %r109 = getelementptr inbounds i8, ptr %r106, i64 24
  store ptr @.str_5, ptr %r109
  %r110 = load ptr, ptr %r83
  %r111 = icmp ne ptr %r110, %r106
  br i1 %r111, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r110)
  br label %arc_s_19
arc_s_19:
  %r112 = load ptr, ptr %r30
  %r113 = icmp ne ptr %r112, %r106
  br i1 %r113, label %arc_d_20, label %arc_s_21
arc_d_20:
  call void @bs_dec_rc(ptr %r112)
  br label %arc_s_21
arc_s_21:
  %r114 = ptrtoint ptr %r106 to i64
  store i64 %r114, ptr %r26
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r115 = load i64, ptr %r26
  %r116 = inttoptr i64 %r115 to ptr
  %r117 = ptrtoint ptr %r116 to i64
  store i64 %r117, ptr %r6
  br label %m_end_1
m_next_3:
  %r118 = getelementptr inbounds i8, ptr %r5, i64 16
  %r119 = load i64, ptr %r118
  %r120 = icmp eq i64 %r119, 31
  br i1 %r120, label %m_arm_22, label %m_next_23
m_arm_22:
  %r121 = getelementptr inbounds i8, ptr %r5, i64 24
  %r122 = load i64, ptr %r121
  %r124 = inttoptr i64 %r122 to ptr
  store ptr %r124, ptr %r123
  %r125 = getelementptr inbounds i8, ptr %r5, i64 32
  %r126 = load i64, ptr %r125
  %r128 = inttoptr i64 %r126 to ptr
  store ptr %r128, ptr %r127
  store i64 0, ptr %r129
  br i1 true, label %if_t_24, label %if_e_25
if_t_24:
  %r130 = load ptr, ptr %r4
  %r131 = load ptr, ptr %r127
  %r132 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r130, ptr %r131)
  store ptr %r132, ptr %r133
  %r134 = load ptr, ptr %r133
  %r135 = getelementptr inbounds i8, ptr %r134, i64 16
  %r136 = load ptr, ptr %r135
  call void @bs_inc_rc(ptr %r136)
  store ptr %r136, ptr %r4
  %r138 = load ptr, ptr %r4
  %r139 = getelementptr inbounds i8, ptr %r138, i64 56
  %r140 = load ptr, ptr %r139
  %r141 = load ptr, ptr %r123
  %r142 = call i8 @bs_map_has(ptr %r140, ptr %r141)
  %r143 = icmp ne i8 %r142, 0
  store i1 %r143, ptr %r137
  br i1 %r143, label %sc_rhs_27, label %sc_end_28
sc_rhs_27:
  %r144 = load ptr, ptr %r4
  %r145 = getelementptr inbounds i8, ptr %r144, i64 64
  %r146 = load ptr, ptr %r145
  %r147 = load ptr, ptr %r123
  %r148 = call i8 @bs_map_has(ptr %r146, ptr %r147)
  %r149 = icmp ne i8 %r148, 0
  %r151 = xor i1 %r149, true
  store i1 %r151, ptr %r137
  br label %sc_end_28
sc_end_28:
  %r152 = load i1, ptr %r137
  store i64 0, ptr %r153
  br i1 %r152, label %if_t_29, label %if_e_30
if_t_29:
  %r154 = load ptr, ptr %r4
  %r155 = load ptr, ptr %r4
  %r156 = getelementptr inbounds i8, ptr %r155, i64 16
  %r157 = load ptr, ptr %r156
  %r158 = call ptr @bs_str_concat(ptr @.str_156, ptr %r157)
  %r159 = call ptr @bs_str_concat(ptr %r158, ptr @.str_44)
  %r160 = load ptr, ptr %r4
  %r161 = getelementptr inbounds i8, ptr %r160, i64 24
  %r162 = load ptr, ptr %r161
  %r163 = call ptr @bs_str_concat(ptr %r159, ptr %r162)
  %r164 = call ptr @bs_str_concat(ptr %r163, ptr @.str_157)
  %r165 = load ptr, ptr %r123
  %r166 = call ptr @bs_str_concat(ptr %r164, ptr %r165)
  %r167 = call ptr @bs_str_concat(ptr %r166, ptr @.str_158)
  %r168 = load ptr, ptr %r123
  %r169 = call ptr @bs_str_concat(ptr %r167, ptr %r168)
  %r170 = call ptr @bs_str_concat(ptr %r169, ptr @.str_159)
  %r171 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r154, ptr %r170)
  store ptr %r171, ptr %r4
  store i64 0, ptr %r153
  br label %if_x_31
if_e_30:
  br label %if_x_31
if_x_31:
  %r172 = load i64, ptr %r153
  %r173 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r174 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r174)
  %r175 = getelementptr inbounds i8, ptr %r173, i64 16
  store ptr %r174, ptr %r175
  call void @bs_inc_rc(ptr @.str_5)
  %r176 = getelementptr inbounds i8, ptr %r173, i64 24
  store ptr @.str_5, ptr %r176
  %r177 = load ptr, ptr %r133
  %r178 = icmp ne ptr %r177, %r173
  br i1 %r178, label %arc_d_32, label %arc_s_33
arc_d_32:
  call void @bs_dec_rc(ptr %r177)
  br label %arc_s_33
arc_s_33:
  %r179 = ptrtoint ptr %r173 to i64
  store i64 %r179, ptr %r129
  br label %if_x_26
if_e_25:
  br label %if_x_26
if_x_26:
  %r180 = load i64, ptr %r129
  %r181 = inttoptr i64 %r180 to ptr
  %r182 = ptrtoint ptr %r181 to i64
  store i64 %r182, ptr %r6
  br label %m_end_1
m_next_23:
  %r183 = getelementptr inbounds i8, ptr %r5, i64 16
  %r184 = load i64, ptr %r183
  %r185 = icmp eq i64 %r184, 32
  br i1 %r185, label %m_arm_34, label %m_next_35
m_arm_34:
  %r186 = getelementptr inbounds i8, ptr %r5, i64 24
  %r187 = load i64, ptr %r186
  %r189 = inttoptr i64 %r187 to ptr
  store ptr %r189, ptr %r188
  store i64 0, ptr %r190
  br i1 true, label %if_t_36, label %if_e_37
if_t_36:
  %r191 = load ptr, ptr %r4
  %r192 = load ptr, ptr %r188
  %r193 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r191, ptr %r192)
  store ptr %r193, ptr %r194
  %r195 = load ptr, ptr %r194
  %r196 = getelementptr inbounds i8, ptr %r195, i64 16
  %r197 = load ptr, ptr %r196
  call void @bs_inc_rc(ptr %r197)
  store ptr %r197, ptr %r4
  %r200 = load ptr, ptr %r4
  %r201 = getelementptr inbounds i8, ptr %r200, i64 48
  %r202 = load ptr, ptr %r201
  %r203 = call i8 @bs_str_eq(ptr %r202, ptr @.str_3)
  %r204 = icmp eq i8 %r203, 0
  store i1 %r204, ptr %r199
  br i1 %r204, label %sc_rhs_39, label %sc_end_40
sc_rhs_39:
  %r205 = load ptr, ptr %r4
  %r206 = getelementptr inbounds i8, ptr %r205, i64 48
  %r207 = load ptr, ptr %r206
  %r208 = call i8 @bs_str_eq(ptr %r207, ptr @.str_5)
  %r209 = icmp eq i8 %r208, 0
  store i1 %r209, ptr %r199
  br label %sc_end_40
sc_end_40:
  %r210 = load i1, ptr %r199
  store i1 %r210, ptr %r198
  br i1 %r210, label %sc_rhs_41, label %sc_end_42
sc_rhs_41:
  %r211 = load ptr, ptr %r4
  %r212 = getelementptr inbounds i8, ptr %r211, i64 48
  %r213 = load ptr, ptr %r212
  %r214 = load ptr, ptr %r194
  %r215 = getelementptr inbounds i8, ptr %r214, i64 24
  %r216 = load ptr, ptr %r215
  %r217 = call i1 @bs_fn_core_check_bs_types_compatible(ptr %r213, ptr %r216)
  %r219 = xor i1 %r217, true
  store i1 %r219, ptr %r198
  br label %sc_end_42
sc_end_42:
  %r220 = load i1, ptr %r198
  store i64 0, ptr %r221
  br i1 %r220, label %if_t_43, label %if_e_44
if_t_43:
  %r222 = load ptr, ptr %r4
  %r223 = load ptr, ptr %r4
  %r224 = getelementptr inbounds i8, ptr %r223, i64 16
  %r225 = load ptr, ptr %r224
  %r226 = call ptr @bs_str_concat(ptr @.str_160, ptr %r225)
  %r227 = call ptr @bs_str_concat(ptr %r226, ptr @.str_44)
  %r228 = load ptr, ptr %r4
  %r229 = getelementptr inbounds i8, ptr %r228, i64 24
  %r230 = load ptr, ptr %r229
  %r231 = call ptr @bs_str_concat(ptr %r227, ptr %r230)
  %r232 = call ptr @bs_str_concat(ptr %r231, ptr @.str_161)
  %r233 = load ptr, ptr %r4
  %r234 = getelementptr inbounds i8, ptr %r233, i64 48
  %r235 = load ptr, ptr %r234
  %r236 = call ptr @bs_str_concat(ptr %r232, ptr %r235)
  %r237 = call ptr @bs_str_concat(ptr %r236, ptr @.str_148)
  %r238 = load ptr, ptr %r194
  %r239 = getelementptr inbounds i8, ptr %r238, i64 24
  %r240 = load ptr, ptr %r239
  %r241 = call ptr @bs_str_concat(ptr %r237, ptr %r240)
  %r242 = call ptr @bs_str_concat(ptr %r241, ptr @.str_47)
  %r243 = call ptr @bs_fn_core_check_bs_push_diag(ptr %r222, ptr %r242)
  store ptr %r243, ptr %r4
  store i64 0, ptr %r221
  br label %if_x_45
if_e_44:
  br label %if_x_45
if_x_45:
  %r244 = load i64, ptr %r221
  %r245 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r246 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r246)
  %r247 = getelementptr inbounds i8, ptr %r245, i64 16
  store ptr %r246, ptr %r247
  %r248 = load ptr, ptr %r194
  %r249 = getelementptr inbounds i8, ptr %r248, i64 24
  %r250 = load ptr, ptr %r249
  call void @bs_inc_rc(ptr %r250)
  %r251 = getelementptr inbounds i8, ptr %r245, i64 24
  store ptr %r250, ptr %r251
  %r252 = load ptr, ptr %r194
  %r253 = icmp ne ptr %r252, %r245
  br i1 %r253, label %arc_d_46, label %arc_s_47
arc_d_46:
  call void @bs_dec_rc(ptr %r252)
  br label %arc_s_47
arc_s_47:
  %r254 = ptrtoint ptr %r245 to i64
  store i64 %r254, ptr %r190
  br label %if_x_38
if_e_37:
  br label %if_x_38
if_x_38:
  %r255 = load i64, ptr %r190
  %r256 = inttoptr i64 %r255 to ptr
  %r257 = ptrtoint ptr %r256 to i64
  store i64 %r257, ptr %r6
  br label %m_end_1
m_next_35:
  %r258 = getelementptr inbounds i8, ptr %r5, i64 16
  %r259 = load i64, ptr %r258
  %r260 = icmp eq i64 %r259, 33
  br i1 %r260, label %m_arm_48, label %m_next_49
m_arm_48:
  %r261 = getelementptr inbounds i8, ptr %r5, i64 24
  %r262 = load i64, ptr %r261
  %r264 = inttoptr i64 %r262 to ptr
  store ptr %r264, ptr %r263
  %r265 = getelementptr inbounds i8, ptr %r5, i64 32
  %r266 = load i64, ptr %r265
  %r268 = inttoptr i64 %r266 to ptr
  store ptr %r268, ptr %r267
  store i64 0, ptr %r269
  br i1 true, label %if_t_50, label %if_e_51
if_t_50:
  %r270 = load ptr, ptr %r4
  %r271 = load ptr, ptr %r263
  %r272 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r270, ptr %r271)
  store ptr %r272, ptr %r273
  %r274 = load ptr, ptr %r273
  %r275 = getelementptr inbounds i8, ptr %r274, i64 16
  %r276 = load ptr, ptr %r275
  %r277 = load ptr, ptr %r267
  %r278 = call ptr @bs_fn_core_check_bs_check_block(ptr %r276, ptr %r277)
  store ptr %r278, ptr %r279
  %r280 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r281 = load ptr, ptr %r279
  %r282 = getelementptr inbounds i8, ptr %r281, i64 16
  %r283 = load ptr, ptr %r282
  call void @bs_inc_rc(ptr %r283)
  %r284 = getelementptr inbounds i8, ptr %r280, i64 16
  store ptr %r283, ptr %r284
  call void @bs_inc_rc(ptr @.str_5)
  %r285 = getelementptr inbounds i8, ptr %r280, i64 24
  store ptr @.str_5, ptr %r285
  %r286 = load ptr, ptr %r279
  %r287 = icmp ne ptr %r286, %r280
  br i1 %r287, label %arc_d_53, label %arc_s_54
arc_d_53:
  call void @bs_dec_rc(ptr %r286)
  br label %arc_s_54
arc_s_54:
  %r288 = load ptr, ptr %r273
  %r289 = icmp ne ptr %r288, %r280
  br i1 %r289, label %arc_d_55, label %arc_s_56
arc_d_55:
  call void @bs_dec_rc(ptr %r288)
  br label %arc_s_56
arc_s_56:
  %r290 = ptrtoint ptr %r280 to i64
  store i64 %r290, ptr %r269
  br label %if_x_52
if_e_51:
  br label %if_x_52
if_x_52:
  %r291 = load i64, ptr %r269
  %r292 = inttoptr i64 %r291 to ptr
  %r293 = ptrtoint ptr %r292 to i64
  store i64 %r293, ptr %r6
  br label %m_end_1
m_next_49:
  %r294 = getelementptr inbounds i8, ptr %r5, i64 16
  %r295 = load i64, ptr %r294
  %r296 = icmp eq i64 %r295, 34
  br i1 %r296, label %m_arm_57, label %m_next_58
m_arm_57:
  %r297 = getelementptr inbounds i8, ptr %r5, i64 24
  %r298 = load i64, ptr %r297
  %r300 = inttoptr i64 %r298 to ptr
  store ptr %r300, ptr %r299
  %r301 = getelementptr inbounds i8, ptr %r5, i64 32
  %r302 = load i64, ptr %r301
  %r304 = inttoptr i64 %r302 to ptr
  store ptr %r304, ptr %r303
  %r305 = getelementptr inbounds i8, ptr %r5, i64 40
  %r306 = load i64, ptr %r305
  %r308 = inttoptr i64 %r306 to ptr
  store ptr %r308, ptr %r307
  store i64 0, ptr %r309
  br i1 true, label %if_t_59, label %if_e_60
if_t_59:
  %r310 = load ptr, ptr %r4
  %r311 = load ptr, ptr %r303
  %r312 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r310, ptr %r311)
  store ptr %r312, ptr %r313
  %r314 = load ptr, ptr %r313
  %r315 = getelementptr inbounds i8, ptr %r314, i64 16
  %r316 = load ptr, ptr %r315
  %r317 = getelementptr inbounds i8, ptr %r316, i64 56
  %r318 = load ptr, ptr %r317
  store ptr %r318, ptr %r319
  call void @bs_inc_rc(ptr %r318)
  %r320 = load ptr, ptr %r313
  %r321 = getelementptr inbounds i8, ptr %r320, i64 16
  %r322 = load ptr, ptr %r321
  %r323 = getelementptr inbounds i8, ptr %r322, i64 64
  %r324 = load ptr, ptr %r323
  store ptr %r324, ptr %r325
  call void @bs_inc_rc(ptr %r324)
  %r326 = load ptr, ptr %r313
  %r327 = getelementptr inbounds i8, ptr %r326, i64 24
  %r328 = load ptr, ptr %r327
  %r329 = call ptr @bs_fn_core_check_bs_list_elem_ty(ptr %r328)
  store ptr %r329, ptr %r330
  %r331 = load ptr, ptr %r313
  %r332 = getelementptr inbounds i8, ptr %r331, i64 16
  %r333 = load ptr, ptr %r332
  %r334 = call ptr @bs_record_reuse(ptr %r333, i64 13)
  %r335 = load ptr, ptr %r319
  %r336 = load ptr, ptr %r299
  %r337 = load ptr, ptr %r330
  call void @bs_inc_rc(ptr %r337)
  %r338 = ptrtoint ptr %r337 to i64
  %r339 = call ptr @bs_map_set(ptr %r335, ptr %r336, i64 %r338)
  call void @bs_inc_rc(ptr %r339)
  %r340 = getelementptr inbounds i8, ptr %r334, i64 56
  store ptr %r339, ptr %r340
  store ptr %r334, ptr %r341
  call void @bs_inc_rc(ptr %r334)
  %r342 = load ptr, ptr %r341
  %r343 = load ptr, ptr %r307
  %r344 = call ptr @bs_fn_core_check_bs_check_block(ptr %r342, ptr %r343)
  store ptr %r344, ptr %r345
  %r346 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r347 = load ptr, ptr %r345
  %r348 = getelementptr inbounds i8, ptr %r347, i64 16
  %r349 = load ptr, ptr %r348
  %r350 = call ptr @bs_record_reuse(ptr %r349, i64 13)
  %r351 = load ptr, ptr %r319
  call void @bs_inc_rc(ptr %r351)
  %r352 = getelementptr inbounds i8, ptr %r350, i64 56
  store ptr %r351, ptr %r352
  %r353 = load ptr, ptr %r325
  call void @bs_inc_rc(ptr %r353)
  %r354 = getelementptr inbounds i8, ptr %r350, i64 64
  store ptr %r353, ptr %r354
  call void @bs_inc_rc(ptr %r350)
  %r355 = getelementptr inbounds i8, ptr %r346, i64 16
  store ptr %r350, ptr %r355
  call void @bs_inc_rc(ptr @.str_5)
  %r356 = getelementptr inbounds i8, ptr %r346, i64 24
  store ptr @.str_5, ptr %r356
  %r357 = load ptr, ptr %r345
  %r358 = icmp ne ptr %r357, %r346
  br i1 %r358, label %arc_d_62, label %arc_s_63
arc_d_62:
  call void @bs_dec_rc(ptr %r357)
  br label %arc_s_63
arc_s_63:
  %r359 = load ptr, ptr %r341
  %r360 = icmp ne ptr %r359, %r346
  br i1 %r360, label %arc_d_64, label %arc_s_65
arc_d_64:
  call void @bs_dec_rc(ptr %r359)
  br label %arc_s_65
arc_s_65:
  %r361 = load ptr, ptr %r330
  %r362 = icmp ne ptr %r361, %r346
  br i1 %r362, label %arc_d_66, label %arc_s_67
arc_d_66:
  call void @bs_dec_rc(ptr %r361)
  br label %arc_s_67
arc_s_67:
  %r363 = load ptr, ptr %r325
  %r364 = icmp ne ptr %r363, %r346
  br i1 %r364, label %arc_d_68, label %arc_s_69
arc_d_68:
  call void @bs_dec_rc(ptr %r363)
  br label %arc_s_69
arc_s_69:
  %r365 = load ptr, ptr %r319
  %r366 = icmp ne ptr %r365, %r346
  br i1 %r366, label %arc_d_70, label %arc_s_71
arc_d_70:
  call void @bs_dec_rc(ptr %r365)
  br label %arc_s_71
arc_s_71:
  %r367 = load ptr, ptr %r313
  %r368 = icmp ne ptr %r367, %r346
  br i1 %r368, label %arc_d_72, label %arc_s_73
arc_d_72:
  call void @bs_dec_rc(ptr %r367)
  br label %arc_s_73
arc_s_73:
  %r369 = ptrtoint ptr %r346 to i64
  store i64 %r369, ptr %r309
  br label %if_x_61
if_e_60:
  br label %if_x_61
if_x_61:
  %r370 = load i64, ptr %r309
  %r371 = inttoptr i64 %r370 to ptr
  %r372 = ptrtoint ptr %r371 to i64
  store i64 %r372, ptr %r6
  br label %m_end_1
m_next_58:
  %r373 = getelementptr inbounds i8, ptr %r5, i64 16
  %r374 = load i64, ptr %r373
  %r375 = icmp eq i64 %r374, 35
  br i1 %r375, label %m_arm_74, label %m_next_75
m_arm_74:
  %r376 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r377 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r377)
  %r378 = getelementptr inbounds i8, ptr %r376, i64 16
  store ptr %r377, ptr %r378
  call void @bs_inc_rc(ptr @.str_5)
  %r379 = getelementptr inbounds i8, ptr %r376, i64 24
  store ptr @.str_5, ptr %r379
  %r380 = ptrtoint ptr %r376 to i64
  store i64 %r380, ptr %r6
  br label %m_end_1
m_next_75:
  %r381 = getelementptr inbounds i8, ptr %r5, i64 16
  %r382 = load i64, ptr %r381
  %r383 = icmp eq i64 %r382, 36
  br i1 %r383, label %m_arm_76, label %m_next_77
m_arm_76:
  %r384 = call ptr @bs_alloc(i32 6, i32 2, i64 16)
  %r385 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r385)
  %r386 = getelementptr inbounds i8, ptr %r384, i64 16
  store ptr %r385, ptr %r386
  call void @bs_inc_rc(ptr @.str_5)
  %r387 = getelementptr inbounds i8, ptr %r384, i64 24
  store ptr @.str_5, ptr %r387
  %r388 = ptrtoint ptr %r384 to i64
  store i64 %r388, ptr %r6
  br label %m_end_1
m_next_77:
  %r389 = getelementptr inbounds i8, ptr %r5, i64 16
  %r390 = load i64, ptr %r389
  %r391 = icmp eq i64 %r390, 37
  br i1 %r391, label %m_arm_78, label %m_next_79
m_arm_78:
  %r392 = getelementptr inbounds i8, ptr %r5, i64 24
  %r393 = load i64, ptr %r392
  %r395 = inttoptr i64 %r393 to ptr
  store ptr %r395, ptr %r394
  %r396 = load ptr, ptr %r4
  %r397 = load ptr, ptr %r394
  %r398 = call ptr @bs_fn_core_check_bs_check_expr(ptr %r396, ptr %r397)
  %r399 = ptrtoint ptr %r398 to i64
  store i64 %r399, ptr %r6
  br label %m_end_1
m_next_79:
  br label %m_end_1
m_end_1:
  %r400 = load i64, ptr %r6
  %r401 = inttoptr i64 %r400 to ptr
  call void @bs_inc_rc(ptr %r401)
  %r402 = load ptr, ptr %r4
  %r403 = icmp ne ptr %r402, %r401
  br i1 %r403, label %arc_d_80, label %arc_s_81
arc_d_80:
  call void @bs_dec_rc(ptr %r402)
  br label %arc_s_81
arc_s_81:
  ret ptr %r401
}

define ptr @bs_fn_core_check_bs_check_block(ptr %arg_ctx, ptr %arg_stmts) {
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
  store ptr @.str_5, ptr %r5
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
  call void @bs_inc_rc(ptr @.str_163)
  %r10 = ptrtoint ptr @.str_163 to i64
  %r11 = call ptr @bs_map_set(ptr %r9, ptr @.str_162, i64 %r10)
  call void @bs_inc_rc(ptr @.str_163)
  %r12 = ptrtoint ptr @.str_163 to i64
  %r13 = call ptr @bs_map_set(ptr %r11, ptr @.str_164, i64 %r12)
  call void @bs_inc_rc(ptr @.str_166)
  %r14 = ptrtoint ptr @.str_166 to i64
  %r15 = call ptr @bs_map_set(ptr %r13, ptr @.str_165, i64 %r14)
  call void @bs_inc_rc(ptr @.str_166)
  %r16 = ptrtoint ptr @.str_166 to i64
  %r17 = call ptr @bs_map_set(ptr %r15, ptr @.str_167, i64 %r16)
  call void @bs_inc_rc(ptr @.str_163)
  %r18 = ptrtoint ptr @.str_163 to i64
  %r19 = call ptr @bs_map_set(ptr %r17, ptr @.str_168, i64 %r18)
  call void @bs_inc_rc(ptr @.str_163)
  %r20 = ptrtoint ptr @.str_163 to i64
  %r21 = call ptr @bs_map_set(ptr %r19, ptr @.str_169, i64 %r20)
  call void @bs_inc_rc(ptr @.str_166)
  %r22 = ptrtoint ptr @.str_166 to i64
  %r23 = call ptr @bs_map_set(ptr %r21, ptr @.str_170, i64 %r22)
  call void @bs_inc_rc(ptr @.str_166)
  %r24 = ptrtoint ptr @.str_166 to i64
  %r25 = call ptr @bs_map_set(ptr %r23, ptr @.str_171, i64 %r24)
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
  %r55 = call ptr @bs_str_replace(ptr %r54, ptr @.str_172, ptr @.str_3)
  %r56 = call ptr @bs_str_replace(ptr %r55, ptr @.str_173, ptr @.str_42)
  store ptr %r56, ptr %r57
  %r58 = load ptr, ptr %r6
  %r59 = load ptr, ptr %r57
  call void @bs_inc_rc(ptr @.str_155)
  %r60 = ptrtoint ptr @.str_155 to i64
  %r61 = call ptr @bs_map_set(ptr %r58, ptr %r59, i64 %r60)
  store ptr %r61, ptr %r6
  %r62 = load ptr, ptr %r40
  %r63 = getelementptr inbounds i8, ptr %r62, i64 16
  %r64 = load ptr, ptr %r63
  %r65 = call i8 @bs_str_starts_with(ptr %r64, ptr @.str_174)
  %r66 = icmp ne i8 %r65, 0
  store i64 0, ptr %r67
  br i1 %r66, label %if_t_8, label %if_e_9
if_t_8:
  %r68 = load ptr, ptr %r4
  %r69 = load ptr, ptr %r40
  %r70 = getelementptr inbounds i8, ptr %r69, i64 16
  %r71 = load ptr, ptr %r70
  %r72 = call ptr @bs_str_concat(ptr @.str_175, ptr %r71)
  %r73 = call ptr @bs_str_concat(ptr %r72, ptr @.str_176)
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
  %r102 = call ptr @bs_str_concat(ptr @.str_177, ptr %r101)
  %r103 = call ptr @bs_str_concat(ptr %r102, ptr @.str_178)
  %r104 = load ptr, ptr %r86
  %r105 = call ptr @bs_str_concat(ptr %r103, ptr %r104)
  %r106 = call ptr @bs_str_concat(ptr %r105, ptr @.str_179)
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
  %r133 = getelementptr inbounds i8, ptr %r132, i64 32
  %r134 = load ptr, ptr %r133
  call void @bs_inc_rc(ptr %r134)
  %r135 = ptrtoint ptr %r134 to i64
  %r136 = call ptr @bs_map_set(ptr %r128, ptr %r131, i64 %r135)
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
  %r156 = getelementptr inbounds i8, ptr %r155, i64 32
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
  %r205 = call ptr @bs_map_set(ptr %r199, ptr %r202, i64 %r204)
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
  %r232 = getelementptr inbounds i8, ptr %r231, i64 32
  %r233 = load ptr, ptr %r232
  call void @bs_inc_rc(ptr %r233)
  %r234 = ptrtoint ptr %r233 to i64
  %r235 = call ptr @bs_map_set(ptr %r227, ptr %r230, i64 %r234)
  store ptr %r235, ptr %r30
  %r236 = load ptr, ptr %r32
  %r237 = load ptr, ptr %r217
  %r238 = getelementptr inbounds i8, ptr %r237, i64 24
  %r239 = load ptr, ptr %r238
  %r240 = load ptr, ptr %r217
  %r241 = getelementptr inbounds i8, ptr %r240, i64 40
  %r242 = load ptr, ptr %r241
  call void @bs_inc_rc(ptr %r242)
  %r243 = ptrtoint ptr %r242 to i64
  %r244 = call ptr @bs_map_set(ptr %r236, ptr %r239, i64 %r243)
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
  %r291 = call ptr @bs_str_concat(ptr @.str_180, ptr %r290)
  %r292 = call ptr @bs_str_concat(ptr %r291, ptr @.str_181)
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
  %r327 = getelementptr inbounds i8, ptr %r326, i64 32
  %r328 = load ptr, ptr %r327
  call void @bs_inc_rc(ptr %r328)
  %r329 = ptrtoint ptr %r328 to i64
  %r330 = call ptr @bs_map_set(ptr %r322, ptr %r325, i64 %r329)
  store ptr %r330, ptr %r304
  %r331 = load ptr, ptr %r306
  %r332 = load ptr, ptr %r316
  %r333 = getelementptr inbounds i8, ptr %r332, i64 24
  %r334 = load ptr, ptr %r333
  %r335 = load ptr, ptr %r316
  %r336 = getelementptr inbounds i8, ptr %r335, i64 40
  %r337 = load ptr, ptr %r336
  call void @bs_inc_rc(ptr %r337)
  %r338 = ptrtoint ptr %r337 to i64
  %r339 = call ptr @bs_map_set(ptr %r331, ptr %r334, i64 %r338)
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
  %r359 = getelementptr inbounds i8, ptr %r358, i64 32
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
  %r381 = call ptr @bs_map_set(ptr %r373, ptr %r376, i64 %r380)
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
  %r401 = getelementptr inbounds i8, ptr %r400, i64 40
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
  %r423 = getelementptr inbounds i8, ptr %r422, i64 48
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

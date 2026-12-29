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
declare ptr @bs_fn_core_check_bs_check_modules(ptr, ptr)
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

@.str_1 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"  %r\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c" = load ptr, ptr \00" }, align 8
@.str_3 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"arc_d_\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"arc_s_\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c" = icmp ne ptr %r\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c", \00" }, align 8
@.str_8 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"  br i1 %r\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c", label %\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c":\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"  call void @bs_dec_rc(ptr %r\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c")\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"  br label %\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"ptr\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"ho_c_\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"ho_b_\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"ho_e_\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [35 x i8] } { i64 -1, i32 1, i32 34, [35 x i8] c" = getelementptr inbounds i8, ptr \00" }, align 8
@.str_19 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c", i64 12\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c" = load i32, ptr %r\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c" = zext i32 %r\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" to i64\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c", i64 24\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c" = load ptr, ptr %r\00" }, align 8
@.str_25 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" = alloca i64\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"  store i64 0, ptr %r\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" = alloca ptr\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c" = call ptr @bs_list_alloc(i64 0)\00" }, align 8
@.str_29 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"  store ptr %r\00" }, align 8
@.str_30 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c", ptr %r\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c" = load i64, ptr %r\00" }, align 8
@.str_32 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c" = icmp slt i64 %r\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c", %r\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c" = getelementptr inbounds i64, ptr %r\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c", i64 %r\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"%r\00" }, align 8
@.str_37 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"i64\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" = alloca \00" }, align 8
@.str_39 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"  store \00" }, align 8
@.str_40 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c" \00" }, align 8
@.str_41 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c" = call \00" }, align 8
@.str_42 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c" @\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"(\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"map\00" }, align 8
@.str_45 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c"  call void @bs_inc_rc(ptr \00" }, align 8
@.str_46 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" = call ptr @bs_list_push(ptr %r\00" }, align 8
@.str_47 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c", i64 \00" }, align 8
@.str_48 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"i1\00" }, align 8
@.str_49 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"ho_k_\00" }, align 8
@.str_50 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"ho_s_\00" }, align 8
@.str_51 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"  br i1 \00" }, align 8
@.str_52 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" = add i64 %r\00" }, align 8
@.str_53 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c", 1\00" }, align 8
@.str_54 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"  store i64 %r\00" }, align 8
@.str_55 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"List<\00" }, align 8
@.str_56 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c">\00" }, align 8
@.str_57 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"int\00" }, align 8
@.str_58 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Map<\00" }, align 8
@.str_59 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c",\00" }, align 8
@.str_60 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"str\00" }, align 8
@.str_61 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"Option<\00" }, align 8
@.str_62 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"Result<\00" }, align 8
@.str_63 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"@.str_1\00" }, align 8
@.str_64 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"@.str_\00" }, align 8
@.str_65 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c" = private constant { i64, i32, i32, [\00" }, align 8
@.str_66 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c" x i8] } { i64 -1, i32 1, i32 \00" }, align 8
@.str_67 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c", [\00" }, align 8
@.str_68 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c" x i8] c\22\00" }, align 8
@.str_69 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"\22 }, align 8\00" }, align 8
@.str_70 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"  \00" }, align 8
@.str_71 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c" = zext i1 \00" }, align 8
@.str_72 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c" = icmp ne i64 \00" }, align 8
@.str_73 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c", 0\00" }, align 8
@.str_74 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"bool\00" }, align 8
@.str_75 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"double\00" }, align 8
@.str_76 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c" = sitofp i64 \00" }, align 8
@.str_77 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" to double\00" }, align 8
@.str_78 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"float\00" }, align 8
@.str_79 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c" = fptosi double \00" }, align 8
@.str_80 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" = ptrtoint ptr \00" }, align 8
@.str_81 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" = inttoptr i64 \00" }, align 8
@.str_82 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" to ptr\00" }, align 8
@.str_83 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c" = call ptr @bs_str_concat(ptr \00" }, align 8
@.str_84 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c", ptr \00" }, align 8
@.str_85 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c".\00" }, align 8
@.str_86 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c" = load \00" }, align 8
@.str_87 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c" = call ptr @bs_int_to_str(i64 \00" }, align 8
@.str_88 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c" to i8\00" }, align 8
@.str_89 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c" = call ptr @bs_bool_to_str(i8 %r\00" }, align 8
@.str_90 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c" = call ptr @bs_float_to_str(double \00" }, align 8
@.str_91 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Par\00" }, align 8
@.str_92 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Clock\00" }, align 8
@.str_93 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Json\00" }, align 8
@.str_94 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Math\00" }, align 8
@.str_95 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"Crypto\00" }, align 8
@.str_96 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Simd\00" }, align 8
@.str_97 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Bytes\00" }, align 8
@.str_98 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"IntBuf\00" }, align 8
@.str_99 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"FloatBuf\00" }, align 8
@.str_100 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"ByteBuf\00" }, align 8
@.str_101 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"IntMap\00" }, align 8
@.str_102 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"__interp\00" }, align 8
@.str_103 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"fn __i() -> int { \00" }, align 8
@.str_104 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c" }\00" }, align 8
@.str_105 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c" = call ptr @bs_alloc(i32 7, i32 \00" }, align 8
@.str_106 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c", i64 16\00" }, align 8
@.str_107 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"  store i64 \00" }, align 8
@.str_108 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Cli\00" }, align 8
@.str_109 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"print\00" }, align 8
@.str_110 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"  call void @bs_cli_print(ptr \00" }, align 8
@.str_111 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"0\00" }, align 8
@.str_112 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Unit\00" }, align 8
@.str_113 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"arg\00" }, align 8
@.str_114 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c" = call ptr @bs_cli_arg(i64 \00" }, align 8
@.str_115 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option<str>\00" }, align 8
@.str_116 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"args\00" }, align 8
@.str_117 = private constant { i64, i32, i32, [27 x i8] } { i64 -1, i32 1, i32 26, [27 x i8] c" = call ptr @bs_cli_args()\00" }, align 8
@.str_118 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"List<str>\00" }, align 8
@.str_119 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"read_stdin\00" }, align 8
@.str_120 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" = call ptr @bs_cli_read_stdin()\00" }, align 8
@.str_121 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"now_unix\00" }, align 8
@.str_122 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" = call i64 @bs_clock_now_unix()\00" }, align 8
@.str_123 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"Fs\00" }, align 8
@.str_124 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"exists\00" }, align 8
@.str_125 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"is_dir\00" }, align 8
@.str_126 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_fs_exists\00" }, align 8
@.str_127 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_fs_is_dir\00" }, align 8
@.str_128 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c" = call i8 @\00" }, align 8
@.str_129 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"(ptr \00" }, align 8
@.str_130 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" = icmp ne i8 %r\00" }, align 8
@.str_131 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"read_text\00" }, align 8
@.str_132 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"read_bytes\00" }, align 8
@.str_133 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"list_dir\00" }, align 8
@.str_134 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"mkdir\00" }, align 8
@.str_135 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"remove\00" }, align 8
@.str_136 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"bs_fs_read\00" }, align 8
@.str_137 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"bs_fs_read_bytes\00" }, align 8
@.str_138 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"bs_fs_list_dir\00" }, align 8
@.str_139 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"bs_fs_mkdir\00" }, align 8
@.str_140 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_fs_remove\00" }, align 8
@.str_141 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"Result<str, str>\00" }, align 8
@.str_142 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"Result<Bytes, str>\00" }, align 8
@.str_143 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"Result<List<str>, str>\00" }, align 8
@.str_144 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"Result<Unit, str>\00" }, align 8
@.str_145 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" = call ptr @\00" }, align 8
@.str_146 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"now_ms\00" }, align 8
@.str_147 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c" = call i64 @bs_clock_now_ms()\00" }, align 8
@.str_148 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"write_text\00" }, align 8
@.str_149 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"write_bytes\00" }, align 8
@.str_150 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"append_text\00" }, align 8
@.str_151 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"bs_fs_write\00" }, align 8
@.str_152 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_fs_append\00" }, align 8
@.str_153 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"bs_fs_write_bytes\00" }, align 8
@.str_154 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Net\00" }, align 8
@.str_155 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"listen_addr\00" }, align 8
@.str_156 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c" = call ptr @bs_net_listen_addr(ptr \00" }, align 8
@.str_157 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"Result<int, str>\00" }, align 8
@.str_158 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"listen\00" }, align 8
@.str_159 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"accept\00" }, align 8
@.str_160 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"bs_net_listen\00" }, align 8
@.str_161 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"bs_net_accept\00" }, align 8
@.str_162 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"(i64 \00" }, align 8
@.str_163 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"read\00" }, align 8
@.str_164 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c" = call ptr @bs_net_read(i64 \00" }, align 8
@.str_165 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"write\00" }, align 8
@.str_166 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c" = call ptr @bs_net_write(i64 \00" }, align 8
@.str_167 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"close\00" }, align 8
@.str_168 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"  call void @bs_net_close(i64 \00" }, align 8
@.str_169 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Proc\00" }, align 8
@.str_170 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"exec\00" }, align 8
@.str_171 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c" = call ptr @bs_proc_exec(ptr \00" }, align 8
@.str_172 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Env\00" }, align 8
@.str_173 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"get\00" }, align 8
@.str_174 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c" = call ptr @bs_env_get(ptr \00" }, align 8
@.str_175 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Http\00" }, align 8
@.str_176 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c" = call ptr @bs_http_get(ptr \00" }, align 8
@.str_177 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"post_json\00" }, align 8
@.str_178 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c" = call ptr @bs_http_post_json(ptr \00" }, align 8
@.str_179 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Map\00" }, align 8
@.str_180 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"new\00" }, align 8
@.str_181 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c" = call ptr @bs_map_new()\00" }, align 8
@.str_182 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Map<str, str>\00" }, align 8
@.str_183 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c" = call ptr @bs_intmap_new()\00" }, align 8
@.str_184 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"is_valid\00" }, align 8
@.str_185 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c" = call i8 @bs_json_is_valid(ptr \00" }, align 8
@.str_186 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"escape\00" }, align 8
@.str_187 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" = call ptr @bs_json_escape(ptr \00" }, align 8
@.str_188 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"get_str\00" }, align 8
@.str_189 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"get_int\00" }, align 8
@.str_190 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"get_bool\00" }, align 8
@.str_191 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"get_list\00" }, align 8
@.str_192 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"bs_json_get_str\00" }, align 8
@.str_193 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"bs_json_get_int\00" }, align 8
@.str_194 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"bs_json_get_bool\00" }, align 8
@.str_195 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"bs_json_get_list\00" }, align 8
@.str_196 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option<int>\00" }, align 8
@.str_197 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"Option<bool>\00" }, align 8
@.str_198 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"Option<List<str>>\00" }, align 8
@.str_199 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"sha256\00" }, align 8
@.str_200 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c" = call ptr @bs_sha256(ptr \00" }, align 8
@.str_201 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"hmac_sha256\00" }, align 8
@.str_202 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c" = call ptr @bs_crypto_hmac_sha256(ptr \00" }, align 8
@.str_203 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"random_hex\00" }, align 8
@.str_204 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c" = call ptr @bs_crypto_random_hex(i64 \00" }, align 8
@.str_205 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"alloc\00" }, align 8
@.str_206 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" = trunc i64 \00" }, align 8
@.str_207 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" to i32\00" }, align 8
@.str_208 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c" = call ptr @bs_alloc(i32 2, i32 %r\00" }, align 8
@.str_209 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"from_str\00" }, align 8
@.str_210 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c" = call ptr @bs_bytes_from_str(ptr \00" }, align 8
@.str_211 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c" = mul i64 \00" }, align 8
@.str_212 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c", 8\00" }, align 8
@.str_213 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c" = call ptr @bs_alloc(i32 3, i32 %r\00" }, align 8
@.str_214 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"from\00" }, align 8
@.str_215 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c" = call ptr @bs_intbuf_from_list(ptr \00" }, align 8
@.str_216 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c" = call ptr @bs_alloc(i32 4, i32 %r\00" }, align 8
@.str_217 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c" = call ptr @bs_alloc(i32 4, i32 \00" }, align 8
@.str_218 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c" = getelementptr inbounds i8, ptr %r\00" }, align 8
@.str_219 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"  store double \00" }, align 8
@.str_220 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c" = call ptr @bs_floatbuf_from_list(ptr \00" }, align 8
@.str_221 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c" = call ptr @bs_bytebuf_new()\00" }, align 8
@.str_222 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"num_cpus\00" }, align 8
@.str_223 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c" = call i64 @bs_par_num_cpus()\00" }, align 8
@.str_224 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"map_int\00" }, align 8
@.str_225 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" = call ptr @bs_par_map_int(ptr \00" }, align 8
@.str_226 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c", ptr @\00" }, align 8
@.str_227 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"List<int>\00" }, align 8
@.str_228 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"sqrt\00" }, align 8
@.str_229 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"abs\00" }, align 8
@.str_230 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"ln\00" }, align 8
@.str_231 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"log2\00" }, align 8
@.str_232 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"exp\00" }, align 8
@.str_233 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"llvm.sqrt.f64\00" }, align 8
@.str_234 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"llvm.fabs.f64\00" }, align 8
@.str_235 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"llvm.log.f64\00" }, align 8
@.str_236 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"llvm.log2.f64\00" }, align 8
@.str_237 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"llvm.exp.f64\00" }, align 8
@.str_238 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" = call double @\00" }, align 8
@.str_239 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"(double \00" }, align 8
@.str_240 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"dot_f64\00" }, align 8
@.str_241 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"l2_f64\00" }, align 8
@.str_242 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"bs_simd_dot_f64\00" }, align 8
@.str_243 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"bs_simd_l2_f64\00" }, align 8
@.str_244 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"dot_i64\00" }, align 8
@.str_245 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"sad_u8\00" }, align 8
@.str_246 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"dot_i8\00" }, align 8
@.str_247 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"bs_simd_dot_i64\00" }, align 8
@.str_248 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"bs_simd_dot_i8\00" }, align 8
@.str_249 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"bs_simd_sad_u8\00" }, align 8
@.str_250 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" = call i64 @\00" }, align 8
@.str_251 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"add_i64\00" }, align 8
@.str_252 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c"  call void @bs_simd_add_i64(ptr \00" }, align 8
@.str_253 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"to_int\00" }, align 8
@.str_254 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_float\00" }, align 8
@.str_255 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"len\00" }, align 8
@.str_256 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c" = call i64 @bs_intmap_len(ptr \00" }, align 8
@.str_257 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c" = call i64 @bs_map_len(ptr \00" }, align 8
@.str_258 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c" = call ptr @bs_intmap_get(ptr \00" }, align 8
@.str_259 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"set\00" }, align 8
@.str_260 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c" = call ptr @bs_intmap_set(ptr \00" }, align 8
@.str_261 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"has\00" }, align 8
@.str_262 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c" = call i8 @bs_intmap_has(ptr \00" }, align 8
@.str_263 = private constant { i64, i32, i32, [35 x i8] } { i64 -1, i32 1, i32 34, [35 x i8] c" = call ptr @bs_intmap_remove(ptr \00" }, align 8
@.str_264 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"keys\00" }, align 8
@.str_265 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" = call ptr @bs_intmap_keys(ptr \00" }, align 8
@.str_266 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c", 16\00" }, align 8
@.str_267 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c" = load double, ptr %r\00" }, align 8
@.str_268 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"slice\00" }, align 8
@.str_269 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" = call ptr @bs_bytes_slice(ptr \00" }, align 8
@.str_270 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"append\00" }, align 8
@.str_271 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c" = call ptr @bs_bytes_append(ptr \00" }, align 8
@.str_272 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"read_i32\00" }, align 8
@.str_273 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c" = call i64 @bs_bytes_read_i32(ptr \00" }, align 8
@.str_274 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"write_i32\00" }, align 8
@.str_275 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"  call void @bs_bytes_write_i32(ptr \00" }, align 8
@.str_276 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"push\00" }, align 8
@.str_277 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c"  call void @bs_bytebuf_push(ptr \00" }, align 8
@.str_278 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"push_bytes\00" }, align 8
@.str_279 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c"  call void @bs_bytebuf_push_bytes(ptr \00" }, align 8
@.str_280 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_bytes\00" }, align 8
@.str_281 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c" = call ptr @bs_bytebuf_to_bytes(ptr \00" }, align 8
@.str_282 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"to_list\00" }, align 8
@.str_283 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c" = call ptr @bs_bytebuf_to_list(ptr \00" }, align 8
@.str_284 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c" = add i64 \00" }, align 8
@.str_285 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c" = load i8, ptr %r\00" }, align 8
@.str_286 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" = zext i8 %r\00" }, align 8
@.str_287 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"  store i8 %r\00" }, align 8
@.str_288 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"to_str\00" }, align 8
@.str_289 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c" = call ptr @bs_str_new(ptr %r\00" }, align 8
@.str_290 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"byte_at\00" }, align 8
@.str_291 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"trim\00" }, align 8
@.str_292 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_upper\00" }, align 8
@.str_293 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_lower\00" }, align 8
@.str_294 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"lines\00" }, align 8
@.str_295 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"bs_str_trim\00" }, align 8
@.str_296 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_str_upper\00" }, align 8
@.str_297 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_str_lower\00" }, align 8
@.str_298 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_str_lines\00" }, align 8
@.str_299 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"bs_str_to_int\00" }, align 8
@.str_300 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"bs_map_keys\00" }, align 8
@.str_301 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"contains\00" }, align 8
@.str_302 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"starts_with\00" }, align 8
@.str_303 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"ends_with\00" }, align 8
@.str_304 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"bs_str_contains\00" }, align 8
@.str_305 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"bs_str_starts_with\00" }, align 8
@.str_306 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"bs_str_ends_with\00" }, align 8
@.str_307 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"bs_map_has\00" }, align 8
@.str_308 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"split\00" }, align 8
@.str_309 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"join\00" }, align 8
@.str_310 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_str_split\00" }, align 8
@.str_311 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_list_join\00" }, align 8
@.str_312 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"bs_map_get\00" }, align 8
@.str_313 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c" = call ptr @bs_list_push(ptr \00" }, align 8
@.str_314 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c" = call ptr @bs_map_remove(ptr \00" }, align 8
@.str_315 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"index_of\00" }, align 8
@.str_316 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"last_index_of\00" }, align 8
@.str_317 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"bs_str_index_of\00" }, align 8
@.str_318 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"bs_str_last_index_of\00" }, align 8
@.str_319 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c" = call ptr @bs_map_set(ptr \00" }, align 8
@.str_320 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c" = call ptr @bs_str_slice(ptr \00" }, align 8
@.str_321 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"filter\00" }, align 8
@.str_322 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"replace\00" }, align 8
@.str_323 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" = call ptr @bs_str_replace(ptr \00" }, align 8
@.str_324 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"todo\00" }, align 8
@.str_325 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"not yet implemented\00" }, align 8
@.str_326 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c"  call void @bs_todo(ptr \00" }, align 8
@.str_327 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"_\00" }, align 8
@.str_328 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"m_arm_\00" }, align 8
@.str_329 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"m_next_\00" }, align 8
@.str_330 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\22\00" }, align 8
@.str_331 = private constant { i64, i32, i32, [27 x i8] } { i64 -1, i32 1, i32 26, [27 x i8] c" = call i8 @bs_str_eq(ptr \00" }, align 8
@.str_332 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c" = icmp eq i64 \00" }, align 8
@.str_333 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c" = icmp eq i64 %r\00" }, align 8
@.str_334 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"Ok\00" }, align 8
@.str_335 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Some\00" }, align 8
@.str_336 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Err\00" }, align 8
@.str_337 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"true\00" }, align 8
@.str_338 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"false\00" }, align 8
@.str_339 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"!\00" }, align 8
@.str_340 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" = xor i1 \00" }, align 8
@.str_341 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c", true\00" }, align 8
@.str_342 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c" = fneg double \00" }, align 8
@.str_343 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c" = sub i64 0, \00" }, align 8
@.str_344 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"&&\00" }, align 8
@.str_345 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"||\00" }, align 8
@.str_346 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c" = alloca i1\00" }, align 8
@.str_347 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"  store i1 \00" }, align 8
@.str_348 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"sc_rhs_\00" }, align 8
@.str_349 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"sc_end_\00" }, align 8
@.str_350 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" = load i1, ptr \00" }, align 8
@.str_351 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"+\00" }, align 8
@.str_352 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"==\00" }, align 8
@.str_353 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"!=\00" }, align 8
@.str_354 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"ne\00" }, align 8
@.str_355 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"eq\00" }, align 8
@.str_356 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c" = icmp \00" }, align 8
@.str_357 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c" i8 %r\00" }, align 8
@.str_358 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"<\00" }, align 8
@.str_359 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"<=\00" }, align 8
@.str_360 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c">=\00" }, align 8
@.str_361 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"fadd double\00" }, align 8
@.str_362 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"-\00" }, align 8
@.str_363 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"fsub double\00" }, align 8
@.str_364 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"*\00" }, align 8
@.str_365 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"fmul double\00" }, align 8
@.str_366 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"/\00" }, align 8
@.str_367 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"fdiv double\00" }, align 8
@.str_368 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"fcmp oeq double\00" }, align 8
@.str_369 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"fcmp one double\00" }, align 8
@.str_370 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"fcmp olt double\00" }, align 8
@.str_371 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"fcmp ole double\00" }, align 8
@.str_372 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"fcmp ogt double\00" }, align 8
@.str_373 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"fcmp oge double\00" }, align 8
@.str_374 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"add i64\00" }, align 8
@.str_375 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"sub i64\00" }, align 8
@.str_376 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"mul i64\00" }, align 8
@.str_377 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"sdiv i64\00" }, align 8
@.str_378 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"%\00" }, align 8
@.str_379 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"srem i64\00" }, align 8
@.str_380 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"&\00" }, align 8
@.str_381 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"and i64\00" }, align 8
@.str_382 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"|\00" }, align 8
@.str_383 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"or i64\00" }, align 8
@.str_384 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"^\00" }, align 8
@.str_385 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"xor i64\00" }, align 8
@.str_386 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"<<\00" }, align 8
@.str_387 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"shl i64\00" }, align 8
@.str_388 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c">>\00" }, align 8
@.str_389 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"ashr i64\00" }, align 8
@.str_390 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"icmp eq \00" }, align 8
@.str_391 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"icmp ne \00" }, align 8
@.str_392 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"icmp slt i64\00" }, align 8
@.str_393 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"icmp sle i64\00" }, align 8
@.str_394 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"icmp sgt i64\00" }, align 8
@.str_395 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"icmp sge i64\00" }, align 8
@.str_396 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c" = \00" }, align 8
@.str_397 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c" = call ptr @bs_list_alloc(i64 \00" }, align 8
@.str_398 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c" = getelementptr inbounds i64, ptr \00" }, align 8
@.str_399 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c" = call ptr @bs_alloc(i32 6, i32 \00" }, align 8
@.str_400 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c" = call ptr @bs_record_reuse(ptr \00" }, align 8
@.str_401 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"coal_fb_\00" }, align 8
@.str_402 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"coal_ok_\00" }, align 8
@.str_403 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"coal_end_\00" }, align 8
@.str_404 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"try_err_\00" }, align 8
@.str_405 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"try_ok_\00" }, align 8
@.str_406 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"  ret \00" }, align 8
@.str_407 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"if_t_\00" }, align 8
@.str_408 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"if_e_\00" }, align 8
@.str_409 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"if_x_\00" }, align 8
@.str_410 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"  store i64 0, ptr \00" }, align 8
@.str_411 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c" = load i64, ptr \00" }, align 8
@.str_412 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"m_end_\00" }, align 8
@.str_413 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"w_c_\00" }, align 8
@.str_414 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"w_b_\00" }, align 8
@.str_415 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"w_e_\00" }, align 8
@.str_416 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"..\00" }, align 8
@.str_417 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"fr_c_\00" }, align 8
@.str_418 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"fr_b_\00" }, align 8
@.str_419 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"fr_s_\00" }, align 8
@.str_420 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"fr_e_\00" }, align 8
@.str_421 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"f_c_\00" }, align 8
@.str_422 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"f_b_\00" }, align 8
@.str_423 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"f_s_\00" }, align 8
@.str_424 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"f_e_\00" }, align 8
@.str_425 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"None\00" }, align 8
@.str_426 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option.None\00" }, align 8
@.str_427 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option.Some\00" }, align 8
@.str_428 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"Result.Err\00" }, align 8
@.str_429 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Result.Ok\00" }, align 8
@.str_430 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"Option\00" }, align 8
@.str_431 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"Result\00" }, align 8
@.str_432 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"main\00" }, align 8
@.str_433 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"bs_main\00" }, align 8
@.str_434 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"bs_fn_\00" }, align 8
@.str_435 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"1\00" }, align 8
@.str_436 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"declare \00" }, align 8
@.str_437 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"%arg_\00" }, align 8
@.str_438 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8
@.str_439 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"define \00" }, align 8
@.str_440 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c") {\0Aentry:\0A\00" }, align 8
@.str_441 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"\0A}\00" }, align 8
@.str_442 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"\0A\0A\00" }, align 8

define ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %arg_ctx, ptr %arg_line) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  store ptr %arg_line, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call ptr @bs_record_reuse(ptr %r3, i64 21)
  %r5 = load ptr, ptr %r1
  %r6 = getelementptr inbounds i8, ptr %r5, i64 40
  %r7 = load ptr, ptr %r6
  %r8 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r8)
  %r9 = ptrtoint ptr %r8 to i64
  %r10 = call ptr @bs_list_push(ptr %r7, i64 %r9)
  call void @bs_inc_rc(ptr %r10)
  %r11 = getelementptr inbounds i8, ptr %r4, i64 40
  store ptr %r10, ptr %r11
  ret ptr %r4
}

define i1 @bs_fn_core_llvm_ir_bs_is_borrowed_ast(ptr %arg_e) {
entry:
  %r1 = alloca ptr
  %r3 = alloca i64
  %r9 = alloca ptr
  %r17 = alloca ptr
  %r21 = alloca ptr
  %r29 = alloca ptr
  %r33 = alloca ptr
  %r41 = alloca ptr
  %r45 = alloca ptr
  %r53 = alloca ptr
  %r61 = alloca ptr
  %r65 = alloca ptr
  %r69 = alloca ptr
  %r77 = alloca ptr
  %r81 = alloca ptr
  %r85 = alloca ptr
  %r93 = alloca ptr
  %r97 = alloca ptr
  %r101 = alloca ptr
  store ptr %arg_e, ptr %r1
  %r2 = load ptr, ptr %r1
  store i64 0, ptr %r3
  %r4 = getelementptr inbounds i8, ptr %r2, i64 16
  %r5 = load i64, ptr %r4
  %r6 = icmp eq i64 %r5, 15
  br i1 %r6, label %m_arm_2, label %m_next_3
m_arm_2:
  %r7 = getelementptr inbounds i8, ptr %r2, i64 24
  %r8 = load i64, ptr %r7
  %r10 = inttoptr i64 %r8 to ptr
  store ptr %r10, ptr %r9
  %r11 = zext i1 true to i64
  store i64 %r11, ptr %r3
  br label %m_end_1
m_next_3:
  %r12 = getelementptr inbounds i8, ptr %r2, i64 16
  %r13 = load i64, ptr %r12
  %r14 = icmp eq i64 %r13, 19
  br i1 %r14, label %m_arm_4, label %m_next_5
m_arm_4:
  %r15 = getelementptr inbounds i8, ptr %r2, i64 24
  %r16 = load i64, ptr %r15
  %r18 = inttoptr i64 %r16 to ptr
  store ptr %r18, ptr %r17
  %r19 = getelementptr inbounds i8, ptr %r2, i64 32
  %r20 = load i64, ptr %r19
  %r22 = inttoptr i64 %r20 to ptr
  store ptr %r22, ptr %r21
  %r23 = zext i1 true to i64
  store i64 %r23, ptr %r3
  br label %m_end_1
m_next_5:
  %r24 = getelementptr inbounds i8, ptr %r2, i64 16
  %r25 = load i64, ptr %r24
  %r26 = icmp eq i64 %r25, 20
  br i1 %r26, label %m_arm_6, label %m_next_7
m_arm_6:
  %r27 = getelementptr inbounds i8, ptr %r2, i64 24
  %r28 = load i64, ptr %r27
  %r30 = inttoptr i64 %r28 to ptr
  store ptr %r30, ptr %r29
  %r31 = getelementptr inbounds i8, ptr %r2, i64 32
  %r32 = load i64, ptr %r31
  %r34 = inttoptr i64 %r32 to ptr
  store ptr %r34, ptr %r33
  %r35 = zext i1 true to i64
  store i64 %r35, ptr %r3
  br label %m_end_1
m_next_7:
  %r36 = getelementptr inbounds i8, ptr %r2, i64 16
  %r37 = load i64, ptr %r36
  %r38 = icmp eq i64 %r37, 24
  br i1 %r38, label %m_arm_8, label %m_next_9
m_arm_8:
  %r39 = getelementptr inbounds i8, ptr %r2, i64 24
  %r40 = load i64, ptr %r39
  %r42 = inttoptr i64 %r40 to ptr
  store ptr %r42, ptr %r41
  %r43 = getelementptr inbounds i8, ptr %r2, i64 32
  %r44 = load i64, ptr %r43
  %r46 = inttoptr i64 %r44 to ptr
  store ptr %r46, ptr %r45
  %r47 = zext i1 true to i64
  store i64 %r47, ptr %r3
  br label %m_end_1
m_next_9:
  %r48 = getelementptr inbounds i8, ptr %r2, i64 16
  %r49 = load i64, ptr %r48
  %r50 = icmp eq i64 %r49, 25
  br i1 %r50, label %m_arm_10, label %m_next_11
m_arm_10:
  %r51 = getelementptr inbounds i8, ptr %r2, i64 24
  %r52 = load i64, ptr %r51
  %r54 = inttoptr i64 %r52 to ptr
  store ptr %r54, ptr %r53
  %r55 = zext i1 true to i64
  store i64 %r55, ptr %r3
  br label %m_end_1
m_next_11:
  %r56 = getelementptr inbounds i8, ptr %r2, i64 16
  %r57 = load i64, ptr %r56
  %r58 = icmp eq i64 %r57, 28
  br i1 %r58, label %m_arm_12, label %m_next_13
m_arm_12:
  %r59 = getelementptr inbounds i8, ptr %r2, i64 24
  %r60 = load i64, ptr %r59
  %r62 = inttoptr i64 %r60 to ptr
  store ptr %r62, ptr %r61
  %r63 = getelementptr inbounds i8, ptr %r2, i64 32
  %r64 = load i64, ptr %r63
  %r66 = inttoptr i64 %r64 to ptr
  store ptr %r66, ptr %r65
  %r67 = getelementptr inbounds i8, ptr %r2, i64 40
  %r68 = load i64, ptr %r67
  %r70 = inttoptr i64 %r68 to ptr
  store ptr %r70, ptr %r69
  %r71 = zext i1 true to i64
  store i64 %r71, ptr %r3
  br label %m_end_1
m_next_13:
  %r72 = getelementptr inbounds i8, ptr %r2, i64 16
  %r73 = load i64, ptr %r72
  %r74 = icmp eq i64 %r73, 29
  br i1 %r74, label %m_arm_14, label %m_next_15
m_arm_14:
  %r75 = getelementptr inbounds i8, ptr %r2, i64 24
  %r76 = load i64, ptr %r75
  %r78 = inttoptr i64 %r76 to ptr
  store ptr %r78, ptr %r77
  %r79 = getelementptr inbounds i8, ptr %r2, i64 32
  %r80 = load i64, ptr %r79
  %r82 = inttoptr i64 %r80 to ptr
  store ptr %r82, ptr %r81
  %r83 = getelementptr inbounds i8, ptr %r2, i64 40
  %r84 = load i64, ptr %r83
  %r86 = inttoptr i64 %r84 to ptr
  store ptr %r86, ptr %r85
  %r87 = zext i1 true to i64
  store i64 %r87, ptr %r3
  br label %m_end_1
m_next_15:
  %r88 = getelementptr inbounds i8, ptr %r2, i64 16
  %r89 = load i64, ptr %r88
  %r90 = icmp eq i64 %r89, 23
  br i1 %r90, label %m_arm_16, label %m_next_17
m_arm_16:
  %r91 = getelementptr inbounds i8, ptr %r2, i64 24
  %r92 = load i64, ptr %r91
  %r94 = inttoptr i64 %r92 to ptr
  store ptr %r94, ptr %r93
  %r95 = getelementptr inbounds i8, ptr %r2, i64 32
  %r96 = load i64, ptr %r95
  %r98 = inttoptr i64 %r96 to ptr
  store ptr %r98, ptr %r97
  %r99 = getelementptr inbounds i8, ptr %r2, i64 40
  %r100 = load i64, ptr %r99
  %r102 = inttoptr i64 %r100 to ptr
  store ptr %r102, ptr %r101
  %r103 = zext i1 true to i64
  store i64 %r103, ptr %r3
  br label %m_end_1
m_next_17:
  %r104 = zext i1 false to i64
  store i64 %r104, ptr %r3
  br label %m_end_1
m_end_1:
  %r105 = load i64, ptr %r3
  %r106 = icmp ne i64 %r105, 0
  ret i1 %r106
}

define ptr @bs_fn_core_llvm_ir_bs_emit_drops_from(ptr %arg_ctx, i64 %arg_start_idx, ptr %arg_keep_reg) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca ptr
  %r5 = alloca ptr
  %r12 = alloca i64
  %r15 = alloca i64
  %r28 = alloca ptr
  %r33 = alloca i64
  %r48 = alloca i64
  %r53 = alloca i64
  %r58 = alloca i64
  %r63 = alloca i64
  %r67 = alloca ptr
  %r71 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  store i64 %arg_start_idx, ptr %r2
  store ptr %arg_keep_reg, ptr %r3
  %r4 = load ptr, ptr %r1
  store ptr %r4, ptr %r5
  call void @bs_inc_rc(ptr %r4)
  %r6 = load ptr, ptr %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 120
  %r8 = load ptr, ptr %r7
  %r9 = getelementptr inbounds i8, ptr %r8, i64 12
  %r10 = load i32, ptr %r9
  %r11 = zext i32 %r10 to i64
  store i64 %r11, ptr %r12
  %r13 = load i64, ptr %r12
  %r14 = sub i64 %r13, 1
  store i64 %r14, ptr %r15
  br label %w_c_1
w_c_1:
  %r16 = load i64, ptr %r15
  %r17 = load i64, ptr %r2
  %r18 = icmp sge i64 %r16, %r17
  br i1 %r18, label %w_b_2, label %w_e_3
w_b_2:
  %r19 = load ptr, ptr %r5
  %r20 = getelementptr inbounds i8, ptr %r19, i64 120
  %r21 = load ptr, ptr %r20
  %r22 = load i64, ptr %r15
  %r23 = getelementptr inbounds i8, ptr %r21, i64 24
  %r24 = load ptr, ptr %r23
  %r25 = getelementptr inbounds i64, ptr %r24, i64 %r22
  %r26 = load i64, ptr %r25
  %r27 = inttoptr i64 %r26 to ptr
  store ptr %r27, ptr %r28
  call void @bs_inc_rc(ptr %r27)
  %r29 = load ptr, ptr %r5
  %r30 = getelementptr inbounds i8, ptr %r29, i64 16
  %r31 = load i64, ptr %r30
  %r32 = add i64 %r31, 1
  store i64 %r32, ptr %r33
  %r34 = load ptr, ptr %r5
  %r35 = call ptr @bs_record_reuse(ptr %r34, i64 21)
  %r36 = load i64, ptr %r33
  %r37 = getelementptr inbounds i8, ptr %r35, i64 16
  store i64 %r36, ptr %r37
  %r38 = load i64, ptr %r33
  %r39 = call ptr @bs_int_to_str(i64 %r38)
  %r40 = call ptr @bs_str_concat(ptr @.str_1, ptr %r39)
  %r41 = call ptr @bs_str_concat(ptr %r40, ptr @.str_2)
  %r42 = load ptr, ptr %r28
  %r43 = call ptr @bs_str_concat(ptr %r41, ptr %r42)
  %r44 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r35, ptr %r43)
  store ptr %r44, ptr %r5
  %r45 = load ptr, ptr %r3
  %r46 = call i8 @bs_str_eq(ptr %r45, ptr @.str_3)
  %r47 = icmp eq i8 %r46, 0
  store i64 0, ptr %r48
  br i1 %r47, label %if_t_4, label %if_e_5
if_t_4:
  %r49 = load ptr, ptr %r5
  %r50 = getelementptr inbounds i8, ptr %r49, i64 16
  %r51 = load i64, ptr %r50
  %r52 = add i64 %r51, 1
  store i64 %r52, ptr %r53
  %r54 = load ptr, ptr %r5
  %r55 = getelementptr inbounds i8, ptr %r54, i64 24
  %r56 = load i64, ptr %r55
  %r57 = add i64 %r56, 1
  store i64 %r57, ptr %r58
  %r59 = load ptr, ptr %r5
  %r60 = getelementptr inbounds i8, ptr %r59, i64 24
  %r61 = load i64, ptr %r60
  %r62 = add i64 %r61, 2
  store i64 %r62, ptr %r63
  %r64 = load i64, ptr %r58
  %r65 = call ptr @bs_int_to_str(i64 %r64)
  %r66 = call ptr @bs_str_concat(ptr @.str_4, ptr %r65)
  store ptr %r66, ptr %r67
  %r68 = load i64, ptr %r63
  %r69 = call ptr @bs_int_to_str(i64 %r68)
  %r70 = call ptr @bs_str_concat(ptr @.str_5, ptr %r69)
  store ptr %r70, ptr %r71
  %r72 = load ptr, ptr %r5
  %r73 = call ptr @bs_record_reuse(ptr %r72, i64 21)
  %r74 = load i64, ptr %r53
  %r75 = getelementptr inbounds i8, ptr %r73, i64 16
  store i64 %r74, ptr %r75
  %r76 = load i64, ptr %r63
  %r77 = getelementptr inbounds i8, ptr %r73, i64 24
  store i64 %r76, ptr %r77
  call void @bs_inc_rc(ptr %r73)
  store ptr %r73, ptr %r5
  %r78 = load ptr, ptr %r5
  %r79 = load i64, ptr %r53
  %r80 = call ptr @bs_int_to_str(i64 %r79)
  %r81 = call ptr @bs_str_concat(ptr @.str_1, ptr %r80)
  %r82 = call ptr @bs_str_concat(ptr %r81, ptr @.str_6)
  %r83 = load i64, ptr %r33
  %r84 = call ptr @bs_int_to_str(i64 %r83)
  %r85 = call ptr @bs_str_concat(ptr %r82, ptr %r84)
  %r86 = call ptr @bs_str_concat(ptr %r85, ptr @.str_7)
  %r87 = load ptr, ptr %r3
  %r88 = call ptr @bs_str_concat(ptr %r86, ptr %r87)
  %r89 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r78, ptr %r88)
  store ptr %r89, ptr %r5
  %r90 = load ptr, ptr %r5
  %r91 = load i64, ptr %r53
  %r92 = call ptr @bs_int_to_str(i64 %r91)
  %r93 = call ptr @bs_str_concat(ptr @.str_8, ptr %r92)
  %r94 = call ptr @bs_str_concat(ptr %r93, ptr @.str_9)
  %r95 = load ptr, ptr %r67
  %r96 = call ptr @bs_str_concat(ptr %r94, ptr %r95)
  %r97 = call ptr @bs_str_concat(ptr %r96, ptr @.str_9)
  %r98 = load ptr, ptr %r71
  %r99 = call ptr @bs_str_concat(ptr %r97, ptr %r98)
  %r100 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r90, ptr %r99)
  store ptr %r100, ptr %r5
  %r101 = load ptr, ptr %r5
  %r102 = load ptr, ptr %r67
  %r103 = call ptr @bs_str_concat(ptr %r102, ptr @.str_10)
  %r104 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r101, ptr %r103)
  store ptr %r104, ptr %r5
  %r105 = load ptr, ptr %r5
  %r106 = load i64, ptr %r33
  %r107 = call ptr @bs_int_to_str(i64 %r106)
  %r108 = call ptr @bs_str_concat(ptr @.str_11, ptr %r107)
  %r109 = call ptr @bs_str_concat(ptr %r108, ptr @.str_12)
  %r110 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r105, ptr %r109)
  store ptr %r110, ptr %r5
  %r111 = load ptr, ptr %r5
  %r112 = load ptr, ptr %r71
  %r113 = call ptr @bs_str_concat(ptr @.str_13, ptr %r112)
  %r114 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r111, ptr %r113)
  store ptr %r114, ptr %r5
  %r115 = load ptr, ptr %r5
  %r116 = load ptr, ptr %r71
  %r117 = call ptr @bs_str_concat(ptr %r116, ptr @.str_10)
  %r118 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r115, ptr %r117)
  store ptr %r118, ptr %r5
  store i64 0, ptr %r48
  br label %if_x_6
if_e_5:
  %r119 = load ptr, ptr %r5
  %r120 = load i64, ptr %r33
  %r121 = call ptr @bs_int_to_str(i64 %r120)
  %r122 = call ptr @bs_str_concat(ptr @.str_11, ptr %r121)
  %r123 = call ptr @bs_str_concat(ptr %r122, ptr @.str_12)
  %r124 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r119, ptr %r123)
  store ptr %r124, ptr %r5
  store i64 0, ptr %r48
  br label %if_x_6
if_x_6:
  %r125 = load i64, ptr %r48
  %r126 = load i64, ptr %r15
  %r127 = sub i64 %r126, 1
  store i64 %r127, ptr %r15
  %r128 = load ptr, ptr %r28
  call void @bs_dec_rc(ptr %r128)
  br label %w_c_1
w_e_3:
  %r129 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r129)
  %r130 = load ptr, ptr %r5
  %r131 = icmp ne ptr %r130, %r129
  br i1 %r131, label %arc_d_7, label %arc_s_8
arc_d_7:
  call void @bs_dec_rc(ptr %r130)
  br label %arc_s_8
arc_s_8:
  ret ptr %r129
}

define ptr @bs_fn_core_llvm_ir_bs_truncate_ptrs(ptr %arg_xs, i64 %arg_n) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r4 = alloca ptr
  %r5 = alloca i64
  %r6 = alloca i1
  store ptr %arg_xs, ptr %r1
  store i64 %arg_n, ptr %r2
  %r3 = call ptr @bs_list_alloc(i64 0)
  store ptr %r3, ptr %r4
  store i64 0, ptr %r5
  br label %w_c_1
w_c_1:
  %r7 = load i64, ptr %r5
  %r8 = load i64, ptr %r2
  %r9 = icmp slt i64 %r7, %r8
  store i1 %r9, ptr %r6
  br i1 %r9, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r10 = load i64, ptr %r5
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 12
  %r13 = load i32, ptr %r12
  %r14 = zext i32 %r13 to i64
  %r15 = icmp slt i64 %r10, %r14
  store i1 %r15, ptr %r6
  br label %sc_end_5
sc_end_5:
  %r16 = load i1, ptr %r6
  br i1 %r16, label %w_b_2, label %w_e_3
w_b_2:
  %r17 = load ptr, ptr %r4
  %r18 = load ptr, ptr %r1
  %r19 = load i64, ptr %r5
  %r20 = getelementptr inbounds i8, ptr %r18, i64 24
  %r21 = load ptr, ptr %r20
  %r22 = getelementptr inbounds i64, ptr %r21, i64 %r19
  %r23 = load i64, ptr %r22
  %r24 = inttoptr i64 %r23 to ptr
  call void @bs_inc_rc(ptr %r24)
  %r25 = ptrtoint ptr %r24 to i64
  %r26 = call ptr @bs_list_push(ptr %r17, i64 %r25)
  store ptr %r26, ptr %r4
  %r27 = load i64, ptr %r5
  %r28 = add i64 %r27, 1
  store i64 %r28, ptr %r5
  br label %w_c_1
w_e_3:
  %r29 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r29)
  %r30 = load ptr, ptr %r4
  %r31 = icmp ne ptr %r30, %r29
  br i1 %r31, label %arc_d_6, label %arc_s_7
arc_d_6:
  call void @bs_dec_rc(ptr %r30)
  br label %arc_s_7
arc_s_7:
  ret ptr %r29
}

define ptr @bs_fn_core_llvm_ir_bs_emit_list_ho(ptr %arg_ctx, ptr %arg_target, ptr %arg_op, ptr %arg_cb) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r10 = alloca ptr
  %r21 = alloca ptr
  %r26 = alloca ptr
  %r29 = alloca ptr
  %r36 = alloca i64
  %r43 = alloca i64
  %r50 = alloca i64
  %r57 = alloca i64
  %r64 = alloca i64
  %r71 = alloca i64
  %r78 = alloca i64
  %r85 = alloca i64
  %r92 = alloca i64
  %r99 = alloca i64
  %r106 = alloca i64
  %r110 = alloca ptr
  %r114 = alloca ptr
  %r118 = alloca ptr
  %r221 = alloca i64
  %r226 = alloca i64
  %r272 = alloca i64
  %r277 = alloca i64
  %r282 = alloca i64
  %r315 = alloca ptr
  %r342 = alloca ptr
  %r346 = alloca ptr
  %r350 = alloca ptr
  %r352 = alloca ptr
  %r354 = alloca i64
  %r360 = alloca ptr
  %r364 = alloca ptr
  %r366 = alloca i64
  %r401 = alloca ptr
  %r403 = alloca i64
  %r412 = alloca ptr
  %r417 = alloca ptr
  %r426 = alloca ptr
  %r432 = alloca ptr
  %r435 = alloca ptr
  %r440 = alloca i64
  %r464 = alloca ptr
  %r502 = alloca ptr
  %r516 = alloca i64
  %r525 = alloca i64
  %r542 = alloca ptr
  %r549 = alloca i64
  %r556 = alloca i64
  %r605 = alloca ptr
  %r612 = alloca i64
  %r619 = alloca i64
  %r623 = alloca ptr
  %r627 = alloca ptr
  %r653 = alloca i64
  %r666 = alloca i64
  %r671 = alloca i64
  %r722 = alloca i64
  %r757 = alloca i64
  store ptr %arg_ctx, ptr %r1
  store ptr %arg_target, ptr %r2
  store ptr %arg_op, ptr %r3
  store ptr %arg_cb, ptr %r4
  %r5 = load ptr, ptr %r1
  store ptr %r5, ptr %r6
  call void @bs_inc_rc(ptr %r5)
  %r7 = load ptr, ptr %r6
  %r8 = load ptr, ptr %r2
  %r9 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r7, ptr %r8)
  store ptr %r9, ptr %r10
  %r11 = load ptr, ptr %r10
  %r12 = getelementptr inbounds i8, ptr %r11, i64 16
  %r13 = load ptr, ptr %r12
  %r14 = load ptr, ptr %r10
  %r15 = getelementptr inbounds i8, ptr %r14, i64 24
  %r16 = load ptr, ptr %r15
  %r17 = load ptr, ptr %r10
  %r18 = getelementptr inbounds i8, ptr %r17, i64 32
  %r19 = load ptr, ptr %r18
  %r20 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r13, ptr %r16, ptr %r19, ptr @.str_14)
  store ptr %r20, ptr %r21
  %r22 = load ptr, ptr %r10
  %r23 = getelementptr inbounds i8, ptr %r22, i64 40
  %r24 = load ptr, ptr %r23
  %r25 = call ptr @bs_fn_core_llvm_ir_bs_list_elem_ty(ptr %r24)
  store ptr %r25, ptr %r26
  %r27 = load ptr, ptr %r26
  %r28 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r27)
  store ptr %r28, ptr %r29
  %r30 = load ptr, ptr %r21
  %r31 = getelementptr inbounds i8, ptr %r30, i64 16
  %r32 = load ptr, ptr %r31
  %r33 = getelementptr inbounds i8, ptr %r32, i64 16
  %r34 = load i64, ptr %r33
  %r35 = add i64 %r34, 1
  store i64 %r35, ptr %r36
  %r37 = load ptr, ptr %r21
  %r38 = getelementptr inbounds i8, ptr %r37, i64 16
  %r39 = load ptr, ptr %r38
  %r40 = getelementptr inbounds i8, ptr %r39, i64 16
  %r41 = load i64, ptr %r40
  %r42 = add i64 %r41, 2
  store i64 %r42, ptr %r43
  %r44 = load ptr, ptr %r21
  %r45 = getelementptr inbounds i8, ptr %r44, i64 16
  %r46 = load ptr, ptr %r45
  %r47 = getelementptr inbounds i8, ptr %r46, i64 16
  %r48 = load i64, ptr %r47
  %r49 = add i64 %r48, 3
  store i64 %r49, ptr %r50
  %r51 = load ptr, ptr %r21
  %r52 = getelementptr inbounds i8, ptr %r51, i64 16
  %r53 = load ptr, ptr %r52
  %r54 = getelementptr inbounds i8, ptr %r53, i64 16
  %r55 = load i64, ptr %r54
  %r56 = add i64 %r55, 4
  store i64 %r56, ptr %r57
  %r58 = load ptr, ptr %r21
  %r59 = getelementptr inbounds i8, ptr %r58, i64 16
  %r60 = load ptr, ptr %r59
  %r61 = getelementptr inbounds i8, ptr %r60, i64 16
  %r62 = load i64, ptr %r61
  %r63 = add i64 %r62, 5
  store i64 %r63, ptr %r64
  %r65 = load ptr, ptr %r21
  %r66 = getelementptr inbounds i8, ptr %r65, i64 16
  %r67 = load ptr, ptr %r66
  %r68 = getelementptr inbounds i8, ptr %r67, i64 16
  %r69 = load i64, ptr %r68
  %r70 = add i64 %r69, 6
  store i64 %r70, ptr %r71
  %r72 = load ptr, ptr %r21
  %r73 = getelementptr inbounds i8, ptr %r72, i64 16
  %r74 = load ptr, ptr %r73
  %r75 = getelementptr inbounds i8, ptr %r74, i64 16
  %r76 = load i64, ptr %r75
  %r77 = add i64 %r76, 7
  store i64 %r77, ptr %r78
  %r79 = load ptr, ptr %r21
  %r80 = getelementptr inbounds i8, ptr %r79, i64 16
  %r81 = load ptr, ptr %r80
  %r82 = getelementptr inbounds i8, ptr %r81, i64 16
  %r83 = load i64, ptr %r82
  %r84 = add i64 %r83, 8
  store i64 %r84, ptr %r85
  %r86 = load ptr, ptr %r21
  %r87 = getelementptr inbounds i8, ptr %r86, i64 16
  %r88 = load ptr, ptr %r87
  %r89 = getelementptr inbounds i8, ptr %r88, i64 24
  %r90 = load i64, ptr %r89
  %r91 = add i64 %r90, 1
  store i64 %r91, ptr %r92
  %r93 = load ptr, ptr %r21
  %r94 = getelementptr inbounds i8, ptr %r93, i64 16
  %r95 = load ptr, ptr %r94
  %r96 = getelementptr inbounds i8, ptr %r95, i64 24
  %r97 = load i64, ptr %r96
  %r98 = add i64 %r97, 2
  store i64 %r98, ptr %r99
  %r100 = load ptr, ptr %r21
  %r101 = getelementptr inbounds i8, ptr %r100, i64 16
  %r102 = load ptr, ptr %r101
  %r103 = getelementptr inbounds i8, ptr %r102, i64 24
  %r104 = load i64, ptr %r103
  %r105 = add i64 %r104, 3
  store i64 %r105, ptr %r106
  %r107 = load i64, ptr %r92
  %r108 = call ptr @bs_int_to_str(i64 %r107)
  %r109 = call ptr @bs_str_concat(ptr @.str_15, ptr %r108)
  store ptr %r109, ptr %r110
  %r111 = load i64, ptr %r99
  %r112 = call ptr @bs_int_to_str(i64 %r111)
  %r113 = call ptr @bs_str_concat(ptr @.str_16, ptr %r112)
  store ptr %r113, ptr %r114
  %r115 = load i64, ptr %r106
  %r116 = call ptr @bs_int_to_str(i64 %r115)
  %r117 = call ptr @bs_str_concat(ptr @.str_17, ptr %r116)
  store ptr %r117, ptr %r118
  %r119 = load ptr, ptr %r21
  %r120 = getelementptr inbounds i8, ptr %r119, i64 16
  %r121 = load ptr, ptr %r120
  %r122 = call ptr @bs_record_reuse(ptr %r121, i64 21)
  %r123 = load i64, ptr %r85
  %r124 = getelementptr inbounds i8, ptr %r122, i64 16
  store i64 %r123, ptr %r124
  %r125 = load i64, ptr %r106
  %r126 = getelementptr inbounds i8, ptr %r122, i64 24
  store i64 %r125, ptr %r126
  call void @bs_inc_rc(ptr %r122)
  store ptr %r122, ptr %r6
  %r127 = load ptr, ptr %r6
  %r128 = load i64, ptr %r36
  %r129 = call ptr @bs_int_to_str(i64 %r128)
  %r130 = call ptr @bs_str_concat(ptr @.str_1, ptr %r129)
  %r131 = call ptr @bs_str_concat(ptr %r130, ptr @.str_18)
  %r132 = load ptr, ptr %r21
  %r133 = getelementptr inbounds i8, ptr %r132, i64 24
  %r134 = load ptr, ptr %r133
  %r135 = call ptr @bs_str_concat(ptr %r131, ptr %r134)
  %r136 = call ptr @bs_str_concat(ptr %r135, ptr @.str_19)
  %r137 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r127, ptr %r136)
  store ptr %r137, ptr %r6
  %r138 = load ptr, ptr %r6
  %r139 = load i64, ptr %r43
  %r140 = call ptr @bs_int_to_str(i64 %r139)
  %r141 = call ptr @bs_str_concat(ptr @.str_1, ptr %r140)
  %r142 = call ptr @bs_str_concat(ptr %r141, ptr @.str_20)
  %r143 = load i64, ptr %r36
  %r144 = call ptr @bs_int_to_str(i64 %r143)
  %r145 = call ptr @bs_str_concat(ptr %r142, ptr %r144)
  %r146 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r138, ptr %r145)
  store ptr %r146, ptr %r6
  %r147 = load ptr, ptr %r6
  %r148 = load i64, ptr %r50
  %r149 = call ptr @bs_int_to_str(i64 %r148)
  %r150 = call ptr @bs_str_concat(ptr @.str_1, ptr %r149)
  %r151 = call ptr @bs_str_concat(ptr %r150, ptr @.str_21)
  %r152 = load i64, ptr %r43
  %r153 = call ptr @bs_int_to_str(i64 %r152)
  %r154 = call ptr @bs_str_concat(ptr %r151, ptr %r153)
  %r155 = call ptr @bs_str_concat(ptr %r154, ptr @.str_22)
  %r156 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r147, ptr %r155)
  store ptr %r156, ptr %r6
  %r157 = load ptr, ptr %r6
  %r158 = load i64, ptr %r57
  %r159 = call ptr @bs_int_to_str(i64 %r158)
  %r160 = call ptr @bs_str_concat(ptr @.str_1, ptr %r159)
  %r161 = call ptr @bs_str_concat(ptr %r160, ptr @.str_18)
  %r162 = load ptr, ptr %r21
  %r163 = getelementptr inbounds i8, ptr %r162, i64 24
  %r164 = load ptr, ptr %r163
  %r165 = call ptr @bs_str_concat(ptr %r161, ptr %r164)
  %r166 = call ptr @bs_str_concat(ptr %r165, ptr @.str_23)
  %r167 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r157, ptr %r166)
  store ptr %r167, ptr %r6
  %r168 = load ptr, ptr %r6
  %r169 = load i64, ptr %r64
  %r170 = call ptr @bs_int_to_str(i64 %r169)
  %r171 = call ptr @bs_str_concat(ptr @.str_1, ptr %r170)
  %r172 = call ptr @bs_str_concat(ptr %r171, ptr @.str_24)
  %r173 = load i64, ptr %r57
  %r174 = call ptr @bs_int_to_str(i64 %r173)
  %r175 = call ptr @bs_str_concat(ptr %r172, ptr %r174)
  %r176 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r168, ptr %r175)
  store ptr %r176, ptr %r6
  %r177 = load ptr, ptr %r6
  %r178 = load i64, ptr %r71
  %r179 = call ptr @bs_int_to_str(i64 %r178)
  %r180 = call ptr @bs_str_concat(ptr @.str_1, ptr %r179)
  %r181 = call ptr @bs_str_concat(ptr %r180, ptr @.str_25)
  %r182 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r177, ptr %r181)
  store ptr %r182, ptr %r6
  %r183 = load ptr, ptr %r6
  %r184 = load i64, ptr %r71
  %r185 = call ptr @bs_int_to_str(i64 %r184)
  %r186 = call ptr @bs_str_concat(ptr @.str_26, ptr %r185)
  %r187 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r183, ptr %r186)
  store ptr %r187, ptr %r6
  %r188 = load ptr, ptr %r6
  %r189 = load i64, ptr %r78
  %r190 = call ptr @bs_int_to_str(i64 %r189)
  %r191 = call ptr @bs_str_concat(ptr @.str_1, ptr %r190)
  %r192 = call ptr @bs_str_concat(ptr %r191, ptr @.str_27)
  %r193 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r188, ptr %r192)
  store ptr %r193, ptr %r6
  %r194 = load ptr, ptr %r6
  %r195 = load i64, ptr %r85
  %r196 = call ptr @bs_int_to_str(i64 %r195)
  %r197 = call ptr @bs_str_concat(ptr @.str_1, ptr %r196)
  %r198 = call ptr @bs_str_concat(ptr %r197, ptr @.str_28)
  %r199 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r194, ptr %r198)
  store ptr %r199, ptr %r6
  %r200 = load ptr, ptr %r6
  %r201 = load i64, ptr %r85
  %r202 = call ptr @bs_int_to_str(i64 %r201)
  %r203 = call ptr @bs_str_concat(ptr @.str_29, ptr %r202)
  %r204 = call ptr @bs_str_concat(ptr %r203, ptr @.str_30)
  %r205 = load i64, ptr %r78
  %r206 = call ptr @bs_int_to_str(i64 %r205)
  %r207 = call ptr @bs_str_concat(ptr %r204, ptr %r206)
  %r208 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r200, ptr %r207)
  store ptr %r208, ptr %r6
  %r209 = load ptr, ptr %r6
  %r210 = load ptr, ptr %r110
  %r211 = call ptr @bs_str_concat(ptr @.str_13, ptr %r210)
  %r212 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r209, ptr %r211)
  store ptr %r212, ptr %r6
  %r213 = load ptr, ptr %r6
  %r214 = load ptr, ptr %r110
  %r215 = call ptr @bs_str_concat(ptr %r214, ptr @.str_10)
  %r216 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r213, ptr %r215)
  store ptr %r216, ptr %r6
  %r217 = load ptr, ptr %r6
  %r218 = getelementptr inbounds i8, ptr %r217, i64 16
  %r219 = load i64, ptr %r218
  %r220 = add i64 %r219, 1
  store i64 %r220, ptr %r221
  %r222 = load ptr, ptr %r6
  %r223 = getelementptr inbounds i8, ptr %r222, i64 16
  %r224 = load i64, ptr %r223
  %r225 = add i64 %r224, 2
  store i64 %r225, ptr %r226
  %r227 = load ptr, ptr %r6
  %r228 = call ptr @bs_record_reuse(ptr %r227, i64 21)
  %r229 = load i64, ptr %r226
  %r230 = getelementptr inbounds i8, ptr %r228, i64 16
  store i64 %r229, ptr %r230
  call void @bs_inc_rc(ptr %r228)
  store ptr %r228, ptr %r6
  %r231 = load ptr, ptr %r6
  %r232 = load i64, ptr %r221
  %r233 = call ptr @bs_int_to_str(i64 %r232)
  %r234 = call ptr @bs_str_concat(ptr @.str_1, ptr %r233)
  %r235 = call ptr @bs_str_concat(ptr %r234, ptr @.str_31)
  %r236 = load i64, ptr %r71
  %r237 = call ptr @bs_int_to_str(i64 %r236)
  %r238 = call ptr @bs_str_concat(ptr %r235, ptr %r237)
  %r239 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r231, ptr %r238)
  store ptr %r239, ptr %r6
  %r240 = load ptr, ptr %r6
  %r241 = load i64, ptr %r226
  %r242 = call ptr @bs_int_to_str(i64 %r241)
  %r243 = call ptr @bs_str_concat(ptr @.str_1, ptr %r242)
  %r244 = call ptr @bs_str_concat(ptr %r243, ptr @.str_32)
  %r245 = load i64, ptr %r221
  %r246 = call ptr @bs_int_to_str(i64 %r245)
  %r247 = call ptr @bs_str_concat(ptr %r244, ptr %r246)
  %r248 = call ptr @bs_str_concat(ptr %r247, ptr @.str_33)
  %r249 = load i64, ptr %r50
  %r250 = call ptr @bs_int_to_str(i64 %r249)
  %r251 = call ptr @bs_str_concat(ptr %r248, ptr %r250)
  %r252 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r240, ptr %r251)
  store ptr %r252, ptr %r6
  %r253 = load ptr, ptr %r6
  %r254 = load i64, ptr %r226
  %r255 = call ptr @bs_int_to_str(i64 %r254)
  %r256 = call ptr @bs_str_concat(ptr @.str_8, ptr %r255)
  %r257 = call ptr @bs_str_concat(ptr %r256, ptr @.str_9)
  %r258 = load ptr, ptr %r114
  %r259 = call ptr @bs_str_concat(ptr %r257, ptr %r258)
  %r260 = call ptr @bs_str_concat(ptr %r259, ptr @.str_9)
  %r261 = load ptr, ptr %r118
  %r262 = call ptr @bs_str_concat(ptr %r260, ptr %r261)
  %r263 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r253, ptr %r262)
  store ptr %r263, ptr %r6
  %r264 = load ptr, ptr %r6
  %r265 = load ptr, ptr %r114
  %r266 = call ptr @bs_str_concat(ptr %r265, ptr @.str_10)
  %r267 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r264, ptr %r266)
  store ptr %r267, ptr %r6
  %r268 = load ptr, ptr %r6
  %r269 = getelementptr inbounds i8, ptr %r268, i64 16
  %r270 = load i64, ptr %r269
  %r271 = add i64 %r270, 1
  store i64 %r271, ptr %r272
  %r273 = load ptr, ptr %r6
  %r274 = getelementptr inbounds i8, ptr %r273, i64 16
  %r275 = load i64, ptr %r274
  %r276 = add i64 %r275, 2
  store i64 %r276, ptr %r277
  %r278 = load ptr, ptr %r6
  %r279 = getelementptr inbounds i8, ptr %r278, i64 16
  %r280 = load i64, ptr %r279
  %r281 = add i64 %r280, 3
  store i64 %r281, ptr %r282
  %r283 = load ptr, ptr %r6
  %r284 = call ptr @bs_record_reuse(ptr %r283, i64 21)
  %r285 = load i64, ptr %r282
  %r286 = getelementptr inbounds i8, ptr %r284, i64 16
  store i64 %r285, ptr %r286
  call void @bs_inc_rc(ptr %r284)
  store ptr %r284, ptr %r6
  %r287 = load ptr, ptr %r6
  %r288 = load i64, ptr %r272
  %r289 = call ptr @bs_int_to_str(i64 %r288)
  %r290 = call ptr @bs_str_concat(ptr @.str_1, ptr %r289)
  %r291 = call ptr @bs_str_concat(ptr %r290, ptr @.str_34)
  %r292 = load i64, ptr %r64
  %r293 = call ptr @bs_int_to_str(i64 %r292)
  %r294 = call ptr @bs_str_concat(ptr %r291, ptr %r293)
  %r295 = call ptr @bs_str_concat(ptr %r294, ptr @.str_35)
  %r296 = load i64, ptr %r221
  %r297 = call ptr @bs_int_to_str(i64 %r296)
  %r298 = call ptr @bs_str_concat(ptr %r295, ptr %r297)
  %r299 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r287, ptr %r298)
  store ptr %r299, ptr %r6
  %r300 = load ptr, ptr %r6
  %r301 = load i64, ptr %r277
  %r302 = call ptr @bs_int_to_str(i64 %r301)
  %r303 = call ptr @bs_str_concat(ptr @.str_1, ptr %r302)
  %r304 = call ptr @bs_str_concat(ptr %r303, ptr @.str_31)
  %r305 = load i64, ptr %r272
  %r306 = call ptr @bs_int_to_str(i64 %r305)
  %r307 = call ptr @bs_str_concat(ptr %r304, ptr %r306)
  %r308 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r300, ptr %r307)
  store ptr %r308, ptr %r6
  %r309 = load ptr, ptr %r6
  %r310 = load i64, ptr %r277
  %r311 = call ptr @bs_int_to_str(i64 %r310)
  %r312 = call ptr @bs_str_concat(ptr @.str_36, ptr %r311)
  %r313 = load ptr, ptr %r29
  %r314 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r309, ptr %r312, ptr @.str_37, ptr %r313)
  store ptr %r314, ptr %r315
  %r316 = load ptr, ptr %r315
  %r317 = getelementptr inbounds i8, ptr %r316, i64 16
  %r318 = load ptr, ptr %r317
  %r319 = load i64, ptr %r282
  %r320 = call ptr @bs_int_to_str(i64 %r319)
  %r321 = call ptr @bs_str_concat(ptr @.str_1, ptr %r320)
  %r322 = call ptr @bs_str_concat(ptr %r321, ptr @.str_38)
  %r323 = load ptr, ptr %r29
  %r324 = call ptr @bs_str_concat(ptr %r322, ptr %r323)
  %r325 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r318, ptr %r324)
  store ptr %r325, ptr %r6
  %r326 = load ptr, ptr %r6
  %r327 = load ptr, ptr %r29
  %r328 = call ptr @bs_str_concat(ptr @.str_39, ptr %r327)
  %r329 = call ptr @bs_str_concat(ptr %r328, ptr @.str_40)
  %r330 = load ptr, ptr %r315
  %r331 = getelementptr inbounds i8, ptr %r330, i64 24
  %r332 = load ptr, ptr %r331
  %r333 = call ptr @bs_str_concat(ptr %r329, ptr %r332)
  %r334 = call ptr @bs_str_concat(ptr %r333, ptr @.str_30)
  %r335 = load i64, ptr %r282
  %r336 = call ptr @bs_int_to_str(i64 %r335)
  %r337 = call ptr @bs_str_concat(ptr %r334, ptr %r336)
  %r338 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r326, ptr %r337)
  store ptr %r338, ptr %r6
  %r339 = load ptr, ptr %r6
  %r340 = getelementptr inbounds i8, ptr %r339, i64 64
  %r341 = load ptr, ptr %r340
  store ptr %r341, ptr %r342
  call void @bs_inc_rc(ptr %r341)
  %r343 = load ptr, ptr %r6
  %r344 = getelementptr inbounds i8, ptr %r343, i64 72
  %r345 = load ptr, ptr %r344
  store ptr %r345, ptr %r346
  call void @bs_inc_rc(ptr %r345)
  %r347 = load ptr, ptr %r6
  %r348 = getelementptr inbounds i8, ptr %r347, i64 80
  %r349 = load ptr, ptr %r348
  store ptr %r349, ptr %r350
  call void @bs_inc_rc(ptr %r349)
  %r351 = load ptr, ptr %r26
  store ptr %r351, ptr %r352
  call void @bs_inc_rc(ptr %r351)
  %r353 = load ptr, ptr %r4
  store i64 0, ptr %r354
  %r355 = getelementptr inbounds i8, ptr %r353, i64 16
  %r356 = load i64, ptr %r355
  %r357 = icmp eq i64 %r356, 27
  br i1 %r357, label %m_arm_2, label %m_next_3
m_arm_2:
  %r358 = getelementptr inbounds i8, ptr %r353, i64 24
  %r359 = load i64, ptr %r358
  %r361 = inttoptr i64 %r359 to ptr
  store ptr %r361, ptr %r360
  %r362 = getelementptr inbounds i8, ptr %r353, i64 32
  %r363 = load i64, ptr %r362
  %r365 = inttoptr i64 %r363 to ptr
  store ptr %r365, ptr %r364
  store i64 0, ptr %r366
  br i1 true, label %if_t_4, label %if_e_5
if_t_4:
  %r367 = load ptr, ptr %r6
  %r368 = call ptr @bs_record_reuse(ptr %r367, i64 21)
  %r369 = load ptr, ptr %r342
  %r370 = load ptr, ptr %r360
  %r371 = load i64, ptr %r282
  %r372 = call ptr @bs_int_to_str(i64 %r371)
  %r373 = call ptr @bs_str_concat(ptr @.str_36, ptr %r372)
  call void @bs_inc_rc(ptr %r373)
  %r374 = ptrtoint ptr %r373 to i64
  %r375 = call ptr @bs_map_set(ptr %r369, ptr %r370, i64 %r374)
  call void @bs_inc_rc(ptr %r375)
  %r376 = getelementptr inbounds i8, ptr %r368, i64 64
  store ptr %r375, ptr %r376
  %r377 = load ptr, ptr %r346
  %r378 = load ptr, ptr %r360
  %r379 = load ptr, ptr %r29
  call void @bs_inc_rc(ptr %r379)
  %r380 = ptrtoint ptr %r379 to i64
  %r381 = call ptr @bs_map_set(ptr %r377, ptr %r378, i64 %r380)
  call void @bs_inc_rc(ptr %r381)
  %r382 = getelementptr inbounds i8, ptr %r368, i64 72
  store ptr %r381, ptr %r382
  %r383 = load ptr, ptr %r350
  %r384 = load ptr, ptr %r360
  %r385 = load ptr, ptr %r26
  call void @bs_inc_rc(ptr %r385)
  %r386 = ptrtoint ptr %r385 to i64
  %r387 = call ptr @bs_map_set(ptr %r383, ptr %r384, i64 %r386)
  call void @bs_inc_rc(ptr %r387)
  %r388 = getelementptr inbounds i8, ptr %r368, i64 80
  store ptr %r387, ptr %r388
  call void @bs_inc_rc(ptr %r368)
  store ptr %r368, ptr %r6
  %r389 = load ptr, ptr %r6
  %r390 = load ptr, ptr %r364
  %r391 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r389, ptr %r390)
  %r392 = ptrtoint ptr %r391 to i64
  store i64 %r392, ptr %r366
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r393 = load i64, ptr %r366
  %r394 = inttoptr i64 %r393 to ptr
  %r395 = ptrtoint ptr %r394 to i64
  store i64 %r395, ptr %r354
  br label %m_end_1
m_next_3:
  %r396 = getelementptr inbounds i8, ptr %r353, i64 16
  %r397 = load i64, ptr %r396
  %r398 = icmp eq i64 %r397, 15
  br i1 %r398, label %m_arm_7, label %m_next_8
m_arm_7:
  %r399 = getelementptr inbounds i8, ptr %r353, i64 24
  %r400 = load i64, ptr %r399
  %r402 = inttoptr i64 %r400 to ptr
  store ptr %r402, ptr %r401
  store i64 0, ptr %r403
  br i1 true, label %if_t_9, label %if_e_10
if_t_9:
  %r404 = load ptr, ptr %r6
  %r405 = getelementptr inbounds i8, ptr %r404, i64 160
  %r406 = load ptr, ptr %r405
  %r407 = load ptr, ptr %r401
  %r408 = call ptr @bs_map_get(ptr %r406, ptr %r407)
  %r409 = getelementptr inbounds i8, ptr %r408, i64 16
  %r410 = load i64, ptr %r409
  %r411 = icmp eq i64 %r410, 0
  br i1 %r411, label %coal_fb_12, label %coal_ok_13
coal_fb_12:
  store ptr @.str_3, ptr %r412
  br label %coal_end_14
coal_ok_13:
  %r413 = getelementptr inbounds i8, ptr %r408, i64 24
  %r414 = load i64, ptr %r413
  %r415 = inttoptr i64 %r414 to ptr
  store ptr %r415, ptr %r412
  br label %coal_end_14
coal_end_14:
  %r416 = load ptr, ptr %r412
  store ptr %r416, ptr %r417
  call void @bs_inc_rc(ptr %r416)
  %r418 = load ptr, ptr %r6
  %r419 = getelementptr inbounds i8, ptr %r418, i64 168
  %r420 = load ptr, ptr %r419
  %r421 = load ptr, ptr %r401
  %r422 = call ptr @bs_map_get(ptr %r420, ptr %r421)
  %r423 = getelementptr inbounds i8, ptr %r422, i64 16
  %r424 = load i64, ptr %r423
  %r425 = icmp eq i64 %r424, 0
  br i1 %r425, label %coal_fb_15, label %coal_ok_16
coal_fb_15:
  %r427 = load ptr, ptr %r26
  store ptr %r427, ptr %r426
  br label %coal_end_17
coal_ok_16:
  %r428 = getelementptr inbounds i8, ptr %r422, i64 24
  %r429 = load i64, ptr %r428
  %r430 = inttoptr i64 %r429 to ptr
  store ptr %r430, ptr %r426
  br label %coal_end_17
coal_end_17:
  %r431 = load ptr, ptr %r426
  store ptr %r431, ptr %r432
  call void @bs_inc_rc(ptr %r431)
  %r433 = load ptr, ptr %r432
  %r434 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r433)
  store ptr %r434, ptr %r435
  %r436 = load ptr, ptr %r6
  %r437 = getelementptr inbounds i8, ptr %r436, i64 16
  %r438 = load i64, ptr %r437
  %r439 = add i64 %r438, 1
  store i64 %r439, ptr %r440
  %r441 = load ptr, ptr %r6
  %r442 = call ptr @bs_record_reuse(ptr %r441, i64 21)
  %r443 = load i64, ptr %r440
  %r444 = getelementptr inbounds i8, ptr %r442, i64 16
  store i64 %r443, ptr %r444
  %r445 = load i64, ptr %r440
  %r446 = call ptr @bs_int_to_str(i64 %r445)
  %r447 = call ptr @bs_str_concat(ptr @.str_1, ptr %r446)
  %r448 = call ptr @bs_str_concat(ptr %r447, ptr @.str_41)
  %r449 = load ptr, ptr %r435
  %r450 = call ptr @bs_str_concat(ptr %r448, ptr %r449)
  %r451 = call ptr @bs_str_concat(ptr %r450, ptr @.str_42)
  %r452 = load ptr, ptr %r417
  %r453 = call ptr @bs_str_concat(ptr %r451, ptr %r452)
  %r454 = call ptr @bs_str_concat(ptr %r453, ptr @.str_43)
  %r455 = load ptr, ptr %r29
  %r456 = call ptr @bs_str_concat(ptr %r454, ptr %r455)
  %r457 = call ptr @bs_str_concat(ptr %r456, ptr @.str_40)
  %r458 = load ptr, ptr %r315
  %r459 = getelementptr inbounds i8, ptr %r458, i64 24
  %r460 = load ptr, ptr %r459
  %r461 = call ptr @bs_str_concat(ptr %r457, ptr %r460)
  %r462 = call ptr @bs_str_concat(ptr %r461, ptr @.str_12)
  %r463 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r442, ptr %r462)
  store ptr %r463, ptr %r464
  %r465 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r466 = load ptr, ptr %r464
  call void @bs_inc_rc(ptr %r466)
  %r467 = getelementptr inbounds i8, ptr %r465, i64 16
  store ptr %r466, ptr %r467
  %r468 = load i64, ptr %r440
  %r469 = call ptr @bs_int_to_str(i64 %r468)
  %r470 = call ptr @bs_str_concat(ptr @.str_36, ptr %r469)
  call void @bs_inc_rc(ptr %r470)
  %r471 = getelementptr inbounds i8, ptr %r465, i64 24
  store ptr %r470, ptr %r471
  %r472 = load ptr, ptr %r435
  call void @bs_inc_rc(ptr %r472)
  %r473 = getelementptr inbounds i8, ptr %r465, i64 32
  store ptr %r472, ptr %r473
  %r474 = load ptr, ptr %r432
  call void @bs_inc_rc(ptr %r474)
  %r475 = getelementptr inbounds i8, ptr %r465, i64 40
  store ptr %r474, ptr %r475
  %r476 = load ptr, ptr %r464
  %r477 = icmp ne ptr %r476, %r465
  br i1 %r477, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r476)
  br label %arc_s_19
arc_s_19:
  %r478 = load ptr, ptr %r435
  %r479 = icmp ne ptr %r478, %r465
  br i1 %r479, label %arc_d_20, label %arc_s_21
arc_d_20:
  call void @bs_dec_rc(ptr %r478)
  br label %arc_s_21
arc_s_21:
  %r480 = load ptr, ptr %r432
  %r481 = icmp ne ptr %r480, %r465
  br i1 %r481, label %arc_d_22, label %arc_s_23
arc_d_22:
  call void @bs_dec_rc(ptr %r480)
  br label %arc_s_23
arc_s_23:
  %r482 = load ptr, ptr %r417
  %r483 = icmp ne ptr %r482, %r465
  br i1 %r483, label %arc_d_24, label %arc_s_25
arc_d_24:
  call void @bs_dec_rc(ptr %r482)
  br label %arc_s_25
arc_s_25:
  %r484 = ptrtoint ptr %r465 to i64
  store i64 %r484, ptr %r403
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r485 = load i64, ptr %r403
  %r486 = inttoptr i64 %r485 to ptr
  %r487 = ptrtoint ptr %r486 to i64
  store i64 %r487, ptr %r354
  br label %m_end_1
m_next_8:
  %r488 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r489 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r489)
  %r490 = getelementptr inbounds i8, ptr %r488, i64 16
  store ptr %r489, ptr %r490
  %r491 = load ptr, ptr %r315
  %r492 = getelementptr inbounds i8, ptr %r491, i64 24
  %r493 = load ptr, ptr %r492
  call void @bs_inc_rc(ptr %r493)
  %r494 = getelementptr inbounds i8, ptr %r488, i64 24
  store ptr %r493, ptr %r494
  %r495 = load ptr, ptr %r29
  call void @bs_inc_rc(ptr %r495)
  %r496 = getelementptr inbounds i8, ptr %r488, i64 32
  store ptr %r495, ptr %r496
  %r497 = load ptr, ptr %r26
  call void @bs_inc_rc(ptr %r497)
  %r498 = getelementptr inbounds i8, ptr %r488, i64 40
  store ptr %r497, ptr %r498
  %r499 = ptrtoint ptr %r488 to i64
  store i64 %r499, ptr %r354
  br label %m_end_1
m_end_1:
  %r500 = load i64, ptr %r354
  %r501 = inttoptr i64 %r500 to ptr
  store ptr %r501, ptr %r502
  call void @bs_inc_rc(ptr %r501)
  %r503 = load ptr, ptr %r502
  %r504 = getelementptr inbounds i8, ptr %r503, i64 16
  %r505 = load ptr, ptr %r504
  %r506 = call ptr @bs_record_reuse(ptr %r505, i64 21)
  %r507 = load ptr, ptr %r342
  call void @bs_inc_rc(ptr %r507)
  %r508 = getelementptr inbounds i8, ptr %r506, i64 64
  store ptr %r507, ptr %r508
  %r509 = load ptr, ptr %r346
  call void @bs_inc_rc(ptr %r509)
  %r510 = getelementptr inbounds i8, ptr %r506, i64 72
  store ptr %r509, ptr %r510
  %r511 = load ptr, ptr %r350
  call void @bs_inc_rc(ptr %r511)
  %r512 = getelementptr inbounds i8, ptr %r506, i64 80
  store ptr %r511, ptr %r512
  call void @bs_inc_rc(ptr %r506)
  store ptr %r506, ptr %r6
  %r513 = load ptr, ptr %r3
  %r514 = call i8 @bs_str_eq(ptr %r513, ptr @.str_44)
  %r515 = icmp ne i8 %r514, 0
  store i64 0, ptr %r516
  br i1 %r515, label %if_t_26, label %if_e_27
if_t_26:
  %r517 = load ptr, ptr %r502
  %r518 = getelementptr inbounds i8, ptr %r517, i64 40
  %r519 = load ptr, ptr %r518
  call void @bs_inc_rc(ptr %r519)
  store ptr %r519, ptr %r352
  %r520 = load ptr, ptr %r502
  %r521 = getelementptr inbounds i8, ptr %r520, i64 32
  %r522 = load ptr, ptr %r521
  %r523 = call i8 @bs_str_eq(ptr %r522, ptr @.str_14)
  %r524 = icmp ne i8 %r523, 0
  store i64 0, ptr %r525
  br i1 %r524, label %if_t_29, label %if_e_30
if_t_29:
  %r526 = load ptr, ptr %r6
  %r527 = load ptr, ptr %r502
  %r528 = getelementptr inbounds i8, ptr %r527, i64 24
  %r529 = load ptr, ptr %r528
  %r530 = call ptr @bs_str_concat(ptr @.str_45, ptr %r529)
  %r531 = call ptr @bs_str_concat(ptr %r530, ptr @.str_12)
  %r532 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r526, ptr %r531)
  store ptr %r532, ptr %r6
  store i64 0, ptr %r525
  br label %if_x_31
if_e_30:
  br label %if_x_31
if_x_31:
  %r533 = load i64, ptr %r525
  %r534 = load ptr, ptr %r6
  %r535 = load ptr, ptr %r502
  %r536 = getelementptr inbounds i8, ptr %r535, i64 24
  %r537 = load ptr, ptr %r536
  %r538 = load ptr, ptr %r502
  %r539 = getelementptr inbounds i8, ptr %r538, i64 32
  %r540 = load ptr, ptr %r539
  %r541 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r534, ptr %r537, ptr %r540, ptr @.str_37)
  store ptr %r541, ptr %r542
  %r543 = load ptr, ptr %r542
  %r544 = getelementptr inbounds i8, ptr %r543, i64 16
  %r545 = load ptr, ptr %r544
  %r546 = getelementptr inbounds i8, ptr %r545, i64 16
  %r547 = load i64, ptr %r546
  %r548 = add i64 %r547, 1
  store i64 %r548, ptr %r549
  %r550 = load ptr, ptr %r542
  %r551 = getelementptr inbounds i8, ptr %r550, i64 16
  %r552 = load ptr, ptr %r551
  %r553 = getelementptr inbounds i8, ptr %r552, i64 16
  %r554 = load i64, ptr %r553
  %r555 = add i64 %r554, 2
  store i64 %r555, ptr %r556
  %r557 = load ptr, ptr %r542
  %r558 = getelementptr inbounds i8, ptr %r557, i64 16
  %r559 = load ptr, ptr %r558
  %r560 = call ptr @bs_record_reuse(ptr %r559, i64 21)
  %r561 = load i64, ptr %r556
  %r562 = getelementptr inbounds i8, ptr %r560, i64 16
  store i64 %r561, ptr %r562
  call void @bs_inc_rc(ptr %r560)
  store ptr %r560, ptr %r6
  %r563 = load ptr, ptr %r6
  %r564 = load i64, ptr %r549
  %r565 = call ptr @bs_int_to_str(i64 %r564)
  %r566 = call ptr @bs_str_concat(ptr @.str_1, ptr %r565)
  %r567 = call ptr @bs_str_concat(ptr %r566, ptr @.str_24)
  %r568 = load i64, ptr %r78
  %r569 = call ptr @bs_int_to_str(i64 %r568)
  %r570 = call ptr @bs_str_concat(ptr %r567, ptr %r569)
  %r571 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r563, ptr %r570)
  store ptr %r571, ptr %r6
  %r572 = load ptr, ptr %r6
  %r573 = load i64, ptr %r556
  %r574 = call ptr @bs_int_to_str(i64 %r573)
  %r575 = call ptr @bs_str_concat(ptr @.str_1, ptr %r574)
  %r576 = call ptr @bs_str_concat(ptr %r575, ptr @.str_46)
  %r577 = load i64, ptr %r549
  %r578 = call ptr @bs_int_to_str(i64 %r577)
  %r579 = call ptr @bs_str_concat(ptr %r576, ptr %r578)
  %r580 = call ptr @bs_str_concat(ptr %r579, ptr @.str_47)
  %r581 = load ptr, ptr %r542
  %r582 = getelementptr inbounds i8, ptr %r581, i64 24
  %r583 = load ptr, ptr %r582
  %r584 = call ptr @bs_str_concat(ptr %r580, ptr %r583)
  %r585 = call ptr @bs_str_concat(ptr %r584, ptr @.str_12)
  %r586 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r572, ptr %r585)
  store ptr %r586, ptr %r6
  %r587 = load ptr, ptr %r6
  %r588 = load i64, ptr %r556
  %r589 = call ptr @bs_int_to_str(i64 %r588)
  %r590 = call ptr @bs_str_concat(ptr @.str_29, ptr %r589)
  %r591 = call ptr @bs_str_concat(ptr %r590, ptr @.str_30)
  %r592 = load i64, ptr %r78
  %r593 = call ptr @bs_int_to_str(i64 %r592)
  %r594 = call ptr @bs_str_concat(ptr %r591, ptr %r593)
  %r595 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r587, ptr %r594)
  store ptr %r595, ptr %r6
  %r596 = load ptr, ptr %r542
  call void @bs_dec_rc(ptr %r596)
  store i64 0, ptr %r516
  br label %if_x_28
if_e_27:
  %r597 = load ptr, ptr %r6
  %r598 = load ptr, ptr %r502
  %r599 = getelementptr inbounds i8, ptr %r598, i64 24
  %r600 = load ptr, ptr %r599
  %r601 = load ptr, ptr %r502
  %r602 = getelementptr inbounds i8, ptr %r601, i64 32
  %r603 = load ptr, ptr %r602
  %r604 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r597, ptr %r600, ptr %r603, ptr @.str_48)
  store ptr %r604, ptr %r605
  %r606 = load ptr, ptr %r605
  %r607 = getelementptr inbounds i8, ptr %r606, i64 16
  %r608 = load ptr, ptr %r607
  %r609 = getelementptr inbounds i8, ptr %r608, i64 24
  %r610 = load i64, ptr %r609
  %r611 = add i64 %r610, 1
  store i64 %r611, ptr %r612
  %r613 = load ptr, ptr %r605
  %r614 = getelementptr inbounds i8, ptr %r613, i64 16
  %r615 = load ptr, ptr %r614
  %r616 = getelementptr inbounds i8, ptr %r615, i64 24
  %r617 = load i64, ptr %r616
  %r618 = add i64 %r617, 2
  store i64 %r618, ptr %r619
  %r620 = load i64, ptr %r612
  %r621 = call ptr @bs_int_to_str(i64 %r620)
  %r622 = call ptr @bs_str_concat(ptr @.str_49, ptr %r621)
  store ptr %r622, ptr %r623
  %r624 = load i64, ptr %r619
  %r625 = call ptr @bs_int_to_str(i64 %r624)
  %r626 = call ptr @bs_str_concat(ptr @.str_50, ptr %r625)
  store ptr %r626, ptr %r627
  %r628 = load ptr, ptr %r605
  %r629 = getelementptr inbounds i8, ptr %r628, i64 16
  %r630 = load ptr, ptr %r629
  %r631 = call ptr @bs_record_reuse(ptr %r630, i64 21)
  %r632 = load i64, ptr %r619
  %r633 = getelementptr inbounds i8, ptr %r631, i64 24
  store i64 %r632, ptr %r633
  call void @bs_inc_rc(ptr %r631)
  store ptr %r631, ptr %r6
  %r634 = load ptr, ptr %r6
  %r635 = load ptr, ptr %r605
  %r636 = getelementptr inbounds i8, ptr %r635, i64 24
  %r637 = load ptr, ptr %r636
  %r638 = call ptr @bs_str_concat(ptr @.str_51, ptr %r637)
  %r639 = call ptr @bs_str_concat(ptr %r638, ptr @.str_9)
  %r640 = load ptr, ptr %r623
  %r641 = call ptr @bs_str_concat(ptr %r639, ptr %r640)
  %r642 = call ptr @bs_str_concat(ptr %r641, ptr @.str_9)
  %r643 = load ptr, ptr %r627
  %r644 = call ptr @bs_str_concat(ptr %r642, ptr %r643)
  %r645 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r634, ptr %r644)
  store ptr %r645, ptr %r6
  %r646 = load ptr, ptr %r6
  %r647 = load ptr, ptr %r623
  %r648 = call ptr @bs_str_concat(ptr %r647, ptr @.str_10)
  %r649 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r646, ptr %r648)
  store ptr %r649, ptr %r6
  %r650 = load ptr, ptr %r29
  %r651 = call i8 @bs_str_eq(ptr %r650, ptr @.str_14)
  %r652 = icmp ne i8 %r651, 0
  store i64 0, ptr %r653
  br i1 %r652, label %if_t_32, label %if_e_33
if_t_32:
  %r654 = load ptr, ptr %r6
  %r655 = load ptr, ptr %r315
  %r656 = getelementptr inbounds i8, ptr %r655, i64 24
  %r657 = load ptr, ptr %r656
  %r658 = call ptr @bs_str_concat(ptr @.str_45, ptr %r657)
  %r659 = call ptr @bs_str_concat(ptr %r658, ptr @.str_12)
  %r660 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r654, ptr %r659)
  store ptr %r660, ptr %r6
  store i64 0, ptr %r653
  br label %if_x_34
if_e_33:
  br label %if_x_34
if_x_34:
  %r661 = load i64, ptr %r653
  %r662 = load ptr, ptr %r6
  %r663 = getelementptr inbounds i8, ptr %r662, i64 16
  %r664 = load i64, ptr %r663
  %r665 = add i64 %r664, 1
  store i64 %r665, ptr %r666
  %r667 = load ptr, ptr %r6
  %r668 = getelementptr inbounds i8, ptr %r667, i64 16
  %r669 = load i64, ptr %r668
  %r670 = add i64 %r669, 2
  store i64 %r670, ptr %r671
  %r672 = load ptr, ptr %r6
  %r673 = call ptr @bs_record_reuse(ptr %r672, i64 21)
  %r674 = load i64, ptr %r671
  %r675 = getelementptr inbounds i8, ptr %r673, i64 16
  store i64 %r674, ptr %r675
  call void @bs_inc_rc(ptr %r673)
  store ptr %r673, ptr %r6
  %r676 = load ptr, ptr %r6
  %r677 = load i64, ptr %r666
  %r678 = call ptr @bs_int_to_str(i64 %r677)
  %r679 = call ptr @bs_str_concat(ptr @.str_1, ptr %r678)
  %r680 = call ptr @bs_str_concat(ptr %r679, ptr @.str_24)
  %r681 = load i64, ptr %r78
  %r682 = call ptr @bs_int_to_str(i64 %r681)
  %r683 = call ptr @bs_str_concat(ptr %r680, ptr %r682)
  %r684 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r676, ptr %r683)
  store ptr %r684, ptr %r6
  %r685 = load ptr, ptr %r6
  %r686 = load i64, ptr %r671
  %r687 = call ptr @bs_int_to_str(i64 %r686)
  %r688 = call ptr @bs_str_concat(ptr @.str_1, ptr %r687)
  %r689 = call ptr @bs_str_concat(ptr %r688, ptr @.str_46)
  %r690 = load i64, ptr %r666
  %r691 = call ptr @bs_int_to_str(i64 %r690)
  %r692 = call ptr @bs_str_concat(ptr %r689, ptr %r691)
  %r693 = call ptr @bs_str_concat(ptr %r692, ptr @.str_35)
  %r694 = load i64, ptr %r277
  %r695 = call ptr @bs_int_to_str(i64 %r694)
  %r696 = call ptr @bs_str_concat(ptr %r693, ptr %r695)
  %r697 = call ptr @bs_str_concat(ptr %r696, ptr @.str_12)
  %r698 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r685, ptr %r697)
  store ptr %r698, ptr %r6
  %r699 = load ptr, ptr %r6
  %r700 = load i64, ptr %r671
  %r701 = call ptr @bs_int_to_str(i64 %r700)
  %r702 = call ptr @bs_str_concat(ptr @.str_29, ptr %r701)
  %r703 = call ptr @bs_str_concat(ptr %r702, ptr @.str_30)
  %r704 = load i64, ptr %r78
  %r705 = call ptr @bs_int_to_str(i64 %r704)
  %r706 = call ptr @bs_str_concat(ptr %r703, ptr %r705)
  %r707 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r699, ptr %r706)
  store ptr %r707, ptr %r6
  %r708 = load ptr, ptr %r6
  %r709 = load ptr, ptr %r627
  %r710 = call ptr @bs_str_concat(ptr @.str_13, ptr %r709)
  %r711 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r708, ptr %r710)
  store ptr %r711, ptr %r6
  %r712 = load ptr, ptr %r6
  %r713 = load ptr, ptr %r627
  %r714 = call ptr @bs_str_concat(ptr %r713, ptr @.str_10)
  %r715 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r712, ptr %r714)
  store ptr %r715, ptr %r6
  %r716 = load ptr, ptr %r605
  call void @bs_dec_rc(ptr %r716)
  store i64 0, ptr %r516
  br label %if_x_28
if_x_28:
  %r717 = load i64, ptr %r516
  %r718 = load ptr, ptr %r6
  %r719 = getelementptr inbounds i8, ptr %r718, i64 16
  %r720 = load i64, ptr %r719
  %r721 = add i64 %r720, 1
  store i64 %r721, ptr %r722
  %r723 = load ptr, ptr %r6
  %r724 = call ptr @bs_record_reuse(ptr %r723, i64 21)
  %r725 = load i64, ptr %r722
  %r726 = getelementptr inbounds i8, ptr %r724, i64 16
  store i64 %r725, ptr %r726
  %r727 = load i64, ptr %r722
  %r728 = call ptr @bs_int_to_str(i64 %r727)
  %r729 = call ptr @bs_str_concat(ptr @.str_1, ptr %r728)
  %r730 = call ptr @bs_str_concat(ptr %r729, ptr @.str_52)
  %r731 = load i64, ptr %r221
  %r732 = call ptr @bs_int_to_str(i64 %r731)
  %r733 = call ptr @bs_str_concat(ptr %r730, ptr %r732)
  %r734 = call ptr @bs_str_concat(ptr %r733, ptr @.str_53)
  %r735 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r724, ptr %r734)
  store ptr %r735, ptr %r6
  %r736 = load ptr, ptr %r6
  %r737 = load i64, ptr %r722
  %r738 = call ptr @bs_int_to_str(i64 %r737)
  %r739 = call ptr @bs_str_concat(ptr @.str_54, ptr %r738)
  %r740 = call ptr @bs_str_concat(ptr %r739, ptr @.str_30)
  %r741 = load i64, ptr %r71
  %r742 = call ptr @bs_int_to_str(i64 %r741)
  %r743 = call ptr @bs_str_concat(ptr %r740, ptr %r742)
  %r744 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r736, ptr %r743)
  store ptr %r744, ptr %r6
  %r745 = load ptr, ptr %r6
  %r746 = load ptr, ptr %r110
  %r747 = call ptr @bs_str_concat(ptr @.str_13, ptr %r746)
  %r748 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r745, ptr %r747)
  store ptr %r748, ptr %r6
  %r749 = load ptr, ptr %r6
  %r750 = load ptr, ptr %r118
  %r751 = call ptr @bs_str_concat(ptr %r750, ptr @.str_10)
  %r752 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r749, ptr %r751)
  store ptr %r752, ptr %r6
  %r753 = load ptr, ptr %r6
  %r754 = getelementptr inbounds i8, ptr %r753, i64 16
  %r755 = load i64, ptr %r754
  %r756 = add i64 %r755, 1
  store i64 %r756, ptr %r757
  %r758 = load ptr, ptr %r6
  %r759 = call ptr @bs_record_reuse(ptr %r758, i64 21)
  %r760 = load i64, ptr %r757
  %r761 = getelementptr inbounds i8, ptr %r759, i64 16
  store i64 %r760, ptr %r761
  %r762 = load i64, ptr %r757
  %r763 = call ptr @bs_int_to_str(i64 %r762)
  %r764 = call ptr @bs_str_concat(ptr @.str_1, ptr %r763)
  %r765 = call ptr @bs_str_concat(ptr %r764, ptr @.str_24)
  %r766 = load i64, ptr %r78
  %r767 = call ptr @bs_int_to_str(i64 %r766)
  %r768 = call ptr @bs_str_concat(ptr %r765, ptr %r767)
  %r769 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r759, ptr %r768)
  store ptr %r769, ptr %r6
  %r770 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r771 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r771)
  %r772 = getelementptr inbounds i8, ptr %r770, i64 16
  store ptr %r771, ptr %r772
  %r773 = load i64, ptr %r757
  %r774 = call ptr @bs_int_to_str(i64 %r773)
  %r775 = call ptr @bs_str_concat(ptr @.str_36, ptr %r774)
  call void @bs_inc_rc(ptr %r775)
  %r776 = getelementptr inbounds i8, ptr %r770, i64 24
  store ptr %r775, ptr %r776
  call void @bs_inc_rc(ptr @.str_14)
  %r777 = getelementptr inbounds i8, ptr %r770, i64 32
  store ptr @.str_14, ptr %r777
  %r778 = load ptr, ptr %r352
  %r779 = call ptr @bs_str_concat(ptr @.str_55, ptr %r778)
  %r780 = call ptr @bs_str_concat(ptr %r779, ptr @.str_56)
  call void @bs_inc_rc(ptr %r780)
  %r781 = getelementptr inbounds i8, ptr %r770, i64 40
  store ptr %r780, ptr %r781
  %r782 = load ptr, ptr %r502
  %r783 = icmp ne ptr %r782, %r770
  br i1 %r783, label %arc_d_35, label %arc_s_36
arc_d_35:
  call void @bs_dec_rc(ptr %r782)
  br label %arc_s_36
arc_s_36:
  %r784 = load ptr, ptr %r352
  %r785 = icmp ne ptr %r784, %r770
  br i1 %r785, label %arc_d_37, label %arc_s_38
arc_d_37:
  call void @bs_dec_rc(ptr %r784)
  br label %arc_s_38
arc_s_38:
  %r786 = load ptr, ptr %r350
  %r787 = icmp ne ptr %r786, %r770
  br i1 %r787, label %arc_d_39, label %arc_s_40
arc_d_39:
  call void @bs_dec_rc(ptr %r786)
  br label %arc_s_40
arc_s_40:
  %r788 = load ptr, ptr %r346
  %r789 = icmp ne ptr %r788, %r770
  br i1 %r789, label %arc_d_41, label %arc_s_42
arc_d_41:
  call void @bs_dec_rc(ptr %r788)
  br label %arc_s_42
arc_s_42:
  %r790 = load ptr, ptr %r342
  %r791 = icmp ne ptr %r790, %r770
  br i1 %r791, label %arc_d_43, label %arc_s_44
arc_d_43:
  call void @bs_dec_rc(ptr %r790)
  br label %arc_s_44
arc_s_44:
  %r792 = load ptr, ptr %r315
  %r793 = icmp ne ptr %r792, %r770
  br i1 %r793, label %arc_d_45, label %arc_s_46
arc_d_45:
  call void @bs_dec_rc(ptr %r792)
  br label %arc_s_46
arc_s_46:
  %r794 = load ptr, ptr %r29
  %r795 = icmp ne ptr %r794, %r770
  br i1 %r795, label %arc_d_47, label %arc_s_48
arc_d_47:
  call void @bs_dec_rc(ptr %r794)
  br label %arc_s_48
arc_s_48:
  %r796 = load ptr, ptr %r26
  %r797 = icmp ne ptr %r796, %r770
  br i1 %r797, label %arc_d_49, label %arc_s_50
arc_d_49:
  call void @bs_dec_rc(ptr %r796)
  br label %arc_s_50
arc_s_50:
  %r798 = load ptr, ptr %r21
  %r799 = icmp ne ptr %r798, %r770
  br i1 %r799, label %arc_d_51, label %arc_s_52
arc_d_51:
  call void @bs_dec_rc(ptr %r798)
  br label %arc_s_52
arc_s_52:
  %r800 = load ptr, ptr %r10
  %r801 = icmp ne ptr %r800, %r770
  br i1 %r801, label %arc_d_53, label %arc_s_54
arc_d_53:
  call void @bs_dec_rc(ptr %r800)
  br label %arc_s_54
arc_s_54:
  %r802 = load ptr, ptr %r6
  %r803 = icmp ne ptr %r802, %r770
  br i1 %r803, label %arc_d_55, label %arc_s_56
arc_d_55:
  call void @bs_dec_rc(ptr %r802)
  br label %arc_s_56
arc_s_56:
  ret ptr %r770
}

define ptr @bs_fn_core_llvm_ir_bs_list_elem_ty(ptr %arg_ty) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i1
  %r10 = alloca i64
  store ptr %arg_ty, ptr %r1
  %r3 = load ptr, ptr %r1
  %r4 = call i8 @bs_str_starts_with(ptr %r3, ptr @.str_55)
  %r5 = icmp ne i8 %r4, 0
  store i1 %r5, ptr %r2
  br i1 %r5, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r6 = load ptr, ptr %r1
  %r7 = call i8 @bs_str_ends_with(ptr %r6, ptr @.str_56)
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
  ret ptr @.str_57
}

define ptr @bs_fn_core_llvm_ir_bs_map_val_ty(ptr %arg_ty) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i1
  %r10 = alloca i64
  %r18 = alloca ptr
  %r21 = alloca ptr
  %r27 = alloca i64
  store ptr %arg_ty, ptr %r1
  %r3 = load ptr, ptr %r1
  %r4 = call i8 @bs_str_starts_with(ptr %r3, ptr @.str_58)
  %r5 = icmp ne i8 %r4, 0
  store i1 %r5, ptr %r2
  br i1 %r5, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r6 = load ptr, ptr %r1
  %r7 = call i8 @bs_str_ends_with(ptr %r6, ptr @.str_56)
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
  %r17 = call ptr @bs_str_slice(ptr %r11, i64 4, i64 %r16)
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r18
  %r20 = call ptr @bs_str_split(ptr %r19, ptr @.str_59)
  store ptr %r20, ptr %r21
  %r22 = load ptr, ptr %r21
  %r23 = getelementptr inbounds i8, ptr %r22, i64 12
  %r24 = load i32, ptr %r23
  %r25 = zext i32 %r24 to i64
  %r26 = icmp sge i64 %r25, 2
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_6, label %if_e_7
if_t_6:
  %r28 = load ptr, ptr %r21
  %r29 = getelementptr inbounds i8, ptr %r28, i64 24
  %r30 = load ptr, ptr %r29
  %r31 = getelementptr inbounds i64, ptr %r30, i64 1
  %r32 = load i64, ptr %r31
  %r33 = inttoptr i64 %r32 to ptr
  %r34 = call ptr @bs_str_trim(ptr %r33)
  %r35 = load ptr, ptr %r21
  %r36 = icmp ne ptr %r35, %r34
  br i1 %r36, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r35)
  br label %arc_s_10
arc_s_10:
  %r37 = load ptr, ptr %r18
  %r38 = icmp ne ptr %r37, %r34
  br i1 %r38, label %arc_d_11, label %arc_s_12
arc_d_11:
  call void @bs_dec_rc(ptr %r37)
  br label %arc_s_12
arc_s_12:
  ret ptr %r34
if_e_7:
  br label %if_x_8
if_x_8:
  %r39 = load i64, ptr %r27
  %r40 = inttoptr i64 %r39 to ptr
  call void @bs_inc_rc(ptr %r40)
  %r41 = load ptr, ptr %r21
  %r42 = icmp ne ptr %r41, %r40
  br i1 %r42, label %arc_d_13, label %arc_s_14
arc_d_13:
  call void @bs_dec_rc(ptr %r41)
  br label %arc_s_14
arc_s_14:
  %r43 = load ptr, ptr %r18
  %r44 = icmp ne ptr %r43, %r40
  br i1 %r44, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r43)
  br label %arc_s_16
arc_s_16:
  %r45 = ptrtoint ptr %r40 to i64
  store i64 %r45, ptr %r10
  br label %if_x_5
if_e_4:
  br label %if_x_5
if_x_5:
  %r46 = load i64, ptr %r10
  %r47 = inttoptr i64 %r46 to ptr
  ret ptr @.str_60
}

define ptr @bs_fn_core_llvm_ir_bs_opt_res_inner(ptr %arg_ty) {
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
  %r4 = call i8 @bs_str_starts_with(ptr %r3, ptr @.str_61)
  %r5 = icmp ne i8 %r4, 0
  store i1 %r5, ptr %r2
  br i1 %r5, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r6 = load ptr, ptr %r1
  %r7 = call i8 @bs_str_ends_with(ptr %r6, ptr @.str_56)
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
  %r22 = call i8 @bs_str_starts_with(ptr %r21, ptr @.str_62)
  %r23 = icmp ne i8 %r22, 0
  store i1 %r23, ptr %r20
  br i1 %r23, label %sc_rhs_6, label %sc_end_7
sc_rhs_6:
  %r24 = load ptr, ptr %r1
  %r25 = call i8 @bs_str_ends_with(ptr %r24, ptr @.str_56)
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
  %r38 = call ptr @bs_str_split(ptr %r37, ptr @.str_59)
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
  ret ptr @.str_60
}

define ptr @bs_fn_core_llvm_ir_bs_find_type_def(ptr %arg_types, ptr %arg_name) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r9 = alloca i64
  %r10 = alloca ptr
  %r22 = alloca i64
  store ptr %arg_types, ptr %r1
  store ptr %arg_name, ptr %r2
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
  %r17 = getelementptr inbounds i8, ptr %r16, i64 24
  %r18 = load ptr, ptr %r17
  %r19 = load ptr, ptr %r2
  %r20 = call i8 @bs_str_eq(ptr %r18, ptr %r19)
  %r21 = icmp ne i8 %r20, 0
  store i64 0, ptr %r22
  br i1 %r21, label %if_t_5, label %if_e_6
if_t_5:
  %r23 = load ptr, ptr %r10
  %r24 = getelementptr inbounds i8, ptr %r23, i64 32
  %r25 = load ptr, ptr %r24
  call void @bs_inc_rc(ptr %r25)
  ret ptr %r25
if_e_6:
  br label %if_x_7
if_x_7:
  %r26 = load i64, ptr %r22
  %r27 = inttoptr i64 %r26 to ptr
  br label %f_s_3
f_s_3:
  %r28 = add i64 %r11, 1
  store i64 %r28, ptr %r9
  br label %f_c_1
f_e_4:
  %r29 = call ptr @bs_list_alloc(i64 0)
  ret ptr %r29
}

define i64 @bs_fn_core_llvm_ir_bs_find_field_idx(ptr %arg_fields, ptr %arg_fname) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r10 = alloca i64
  %r11 = alloca ptr
  %r23 = alloca i64
  store ptr %arg_fields, ptr %r1
  store ptr %arg_fname, ptr %r2
  store i64 0, ptr %r3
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
  %r17 = load ptr, ptr %r11
  %r18 = getelementptr inbounds i8, ptr %r17, i64 16
  %r19 = load ptr, ptr %r18
  %r20 = load ptr, ptr %r2
  %r21 = call i8 @bs_str_eq(ptr %r19, ptr %r20)
  %r22 = icmp ne i8 %r21, 0
  store i64 0, ptr %r23
  br i1 %r22, label %if_t_5, label %if_e_6
if_t_5:
  %r24 = load i64, ptr %r3
  ret i64 %r24
if_e_6:
  br label %if_x_7
if_x_7:
  %r25 = load i64, ptr %r23
  %r26 = load i64, ptr %r3
  %r27 = add i64 %r26, 1
  store i64 %r27, ptr %r3
  br label %f_s_3
f_s_3:
  %r28 = add i64 %r12, 1
  store i64 %r28, ptr %r10
  br label %f_c_1
f_e_4:
  ret i64 0
}

define ptr @bs_fn_core_llvm_ir_bs_find_field_ty(ptr %arg_fields, ptr %arg_fname) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r9 = alloca i64
  %r10 = alloca ptr
  %r22 = alloca i64
  store ptr %arg_fields, ptr %r1
  store ptr %arg_fname, ptr %r2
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
  %r17 = getelementptr inbounds i8, ptr %r16, i64 16
  %r18 = load ptr, ptr %r17
  %r19 = load ptr, ptr %r2
  %r20 = call i8 @bs_str_eq(ptr %r18, ptr %r19)
  %r21 = icmp ne i8 %r20, 0
  store i64 0, ptr %r22
  br i1 %r21, label %if_t_5, label %if_e_6
if_t_5:
  %r23 = load ptr, ptr %r10
  %r24 = getelementptr inbounds i8, ptr %r23, i64 24
  %r25 = load ptr, ptr %r24
  call void @bs_inc_rc(ptr %r25)
  ret ptr %r25
if_e_6:
  br label %if_x_7
if_x_7:
  %r26 = load i64, ptr %r22
  %r27 = inttoptr i64 %r26 to ptr
  br label %f_s_3
f_s_3:
  %r28 = add i64 %r11, 1
  store i64 %r28, ptr %r9
  br label %f_c_1
f_e_4:
  ret ptr @.str_57
}

define ptr @bs_fn_core_llvm_ir_bs_find_variant_payload(ptr %arg_enums, ptr %arg_ename, ptr %arg_vname) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r10 = alloca i64
  %r11 = alloca ptr
  %r17 = alloca i1
  %r28 = alloca i64
  %r37 = alloca i64
  %r38 = alloca ptr
  %r50 = alloca i64
  store ptr %arg_enums, ptr %r1
  store ptr %arg_ename, ptr %r2
  store ptr %arg_vname, ptr %r3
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
  %r18 = load ptr, ptr %r2
  %r19 = call i8 @bs_str_eq(ptr %r18, ptr @.str_3)
  %r20 = icmp ne i8 %r19, 0
  store i1 %r20, ptr %r17
  br i1 %r20, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r21 = load ptr, ptr %r11
  %r22 = getelementptr inbounds i8, ptr %r21, i64 24
  %r23 = load ptr, ptr %r22
  %r24 = load ptr, ptr %r2
  %r25 = call i8 @bs_str_eq(ptr %r23, ptr %r24)
  %r26 = icmp ne i8 %r25, 0
  store i1 %r26, ptr %r17
  br label %sc_end_6
sc_end_6:
  %r27 = load i1, ptr %r17
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_7, label %if_e_8
if_t_7:
  %r29 = load ptr, ptr %r11
  %r30 = getelementptr inbounds i8, ptr %r29, i64 32
  %r31 = load ptr, ptr %r30
  %r32 = getelementptr inbounds i8, ptr %r31, i64 12
  %r33 = load i32, ptr %r32
  %r34 = zext i32 %r33 to i64
  %r35 = getelementptr inbounds i8, ptr %r31, i64 24
  %r36 = load ptr, ptr %r35
  store i64 0, ptr %r37
  br label %f_c_10
f_c_10:
  %r39 = load i64, ptr %r37
  %r40 = icmp slt i64 %r39, %r34
  br i1 %r40, label %f_b_11, label %f_e_13
f_b_11:
  %r41 = getelementptr inbounds i64, ptr %r36, i64 %r39
  %r42 = load i64, ptr %r41
  %r43 = inttoptr i64 %r42 to ptr
  store ptr %r43, ptr %r38
  %r44 = load ptr, ptr %r38
  %r45 = getelementptr inbounds i8, ptr %r44, i64 16
  %r46 = load ptr, ptr %r45
  %r47 = load ptr, ptr %r3
  %r48 = call i8 @bs_str_eq(ptr %r46, ptr %r47)
  %r49 = icmp ne i8 %r48, 0
  store i64 0, ptr %r50
  br i1 %r49, label %if_t_14, label %if_e_15
if_t_14:
  %r51 = load ptr, ptr %r38
  %r52 = getelementptr inbounds i8, ptr %r51, i64 24
  %r53 = load ptr, ptr %r52
  call void @bs_inc_rc(ptr %r53)
  ret ptr %r53
if_e_15:
  br label %if_x_16
if_x_16:
  %r54 = load i64, ptr %r50
  %r55 = inttoptr i64 %r54 to ptr
  br label %f_s_12
f_s_12:
  %r56 = add i64 %r39, 1
  store i64 %r56, ptr %r37
  br label %f_c_10
f_e_13:
  store i64 0, ptr %r28
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r57 = load i64, ptr %r28
  br label %f_s_3
f_s_3:
  %r58 = add i64 %r12, 1
  store i64 %r58, ptr %r10
  br label %f_c_1
f_e_4:
  %r59 = call ptr @bs_list_alloc(i64 0)
  ret ptr %r59
}

define ptr @bs_fn_core_llvm_ir_bs_intern_str(ptr %arg_ctx, ptr %arg_s) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r9 = alloca i64
  %r18 = alloca ptr
  %r23 = alloca ptr
  %r39 = alloca i64
  %r43 = alloca ptr
  %r46 = alloca ptr
  %r51 = alloca i64
  %r54 = alloca i64
  %r72 = alloca ptr
  %r92 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  store ptr %arg_s, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 56
  %r5 = load ptr, ptr %r4
  %r6 = load ptr, ptr %r2
  %r7 = call i8 @bs_map_has(ptr %r5, ptr %r6)
  %r8 = icmp ne i8 %r7, 0
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_1, label %if_e_2
if_t_1:
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 56
  %r12 = load ptr, ptr %r11
  %r13 = load ptr, ptr %r2
  %r14 = call ptr @bs_map_get(ptr %r12, ptr %r13)
  %r15 = getelementptr inbounds i8, ptr %r14, i64 16
  %r16 = load i64, ptr %r15
  %r17 = icmp eq i64 %r16, 0
  br i1 %r17, label %coal_fb_4, label %coal_ok_5
coal_fb_4:
  store ptr @.str_63, ptr %r18
  br label %coal_end_6
coal_ok_5:
  %r19 = getelementptr inbounds i8, ptr %r14, i64 24
  %r20 = load i64, ptr %r19
  %r21 = inttoptr i64 %r20 to ptr
  store ptr %r21, ptr %r18
  br label %coal_end_6
coal_end_6:
  %r22 = load ptr, ptr %r18
  store ptr %r22, ptr %r23
  call void @bs_inc_rc(ptr %r22)
  %r24 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r25 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r25)
  %r26 = getelementptr inbounds i8, ptr %r24, i64 16
  store ptr %r25, ptr %r26
  %r27 = load ptr, ptr %r23
  call void @bs_inc_rc(ptr %r27)
  %r28 = getelementptr inbounds i8, ptr %r24, i64 24
  store ptr %r27, ptr %r28
  call void @bs_inc_rc(ptr @.str_14)
  %r29 = getelementptr inbounds i8, ptr %r24, i64 32
  store ptr @.str_14, ptr %r29
  call void @bs_inc_rc(ptr @.str_60)
  %r30 = getelementptr inbounds i8, ptr %r24, i64 40
  store ptr @.str_60, ptr %r30
  %r31 = load ptr, ptr %r23
  %r32 = icmp ne ptr %r31, %r24
  br i1 %r32, label %arc_d_7, label %arc_s_8
arc_d_7:
  call void @bs_dec_rc(ptr %r31)
  br label %arc_s_8
arc_s_8:
  ret ptr %r24
if_e_2:
  br label %if_x_3
if_x_3:
  %r33 = load i64, ptr %r9
  %r34 = inttoptr i64 %r33 to ptr
  %r35 = load ptr, ptr %r1
  %r36 = getelementptr inbounds i8, ptr %r35, i64 32
  %r37 = load i64, ptr %r36
  %r38 = add i64 %r37, 1
  store i64 %r38, ptr %r39
  %r40 = load i64, ptr %r39
  %r41 = call ptr @bs_int_to_str(i64 %r40)
  %r42 = call ptr @bs_str_concat(ptr @.str_64, ptr %r41)
  store ptr %r42, ptr %r43
  %r44 = load ptr, ptr %r2
  %r45 = call ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr %r44)
  store ptr %r45, ptr %r46
  %r47 = load ptr, ptr %r2
  %r48 = getelementptr inbounds i8, ptr %r47, i64 12
  %r49 = load i32, ptr %r48
  %r50 = zext i32 %r49 to i64
  store i64 %r50, ptr %r51
  %r52 = load i64, ptr %r51
  %r53 = add i64 %r52, 1
  store i64 %r53, ptr %r54
  %r55 = load ptr, ptr %r43
  %r56 = call ptr @bs_str_concat(ptr %r55, ptr @.str_65)
  %r57 = load i64, ptr %r54
  %r58 = call ptr @bs_int_to_str(i64 %r57)
  %r59 = call ptr @bs_str_concat(ptr %r56, ptr %r58)
  %r60 = call ptr @bs_str_concat(ptr %r59, ptr @.str_66)
  %r61 = load i64, ptr %r51
  %r62 = call ptr @bs_int_to_str(i64 %r61)
  %r63 = call ptr @bs_str_concat(ptr %r60, ptr %r62)
  %r64 = call ptr @bs_str_concat(ptr %r63, ptr @.str_67)
  %r65 = load i64, ptr %r54
  %r66 = call ptr @bs_int_to_str(i64 %r65)
  %r67 = call ptr @bs_str_concat(ptr %r64, ptr %r66)
  %r68 = call ptr @bs_str_concat(ptr %r67, ptr @.str_68)
  %r69 = load ptr, ptr %r46
  %r70 = call ptr @bs_str_concat(ptr %r68, ptr %r69)
  %r71 = call ptr @bs_str_concat(ptr %r70, ptr @.str_69)
  store ptr %r71, ptr %r72
  %r73 = load ptr, ptr %r1
  %r74 = call ptr @bs_record_reuse(ptr %r73, i64 21)
  %r75 = load i64, ptr %r39
  %r76 = getelementptr inbounds i8, ptr %r74, i64 32
  store i64 %r75, ptr %r76
  %r77 = load ptr, ptr %r1
  %r78 = getelementptr inbounds i8, ptr %r77, i64 48
  %r79 = load ptr, ptr %r78
  %r80 = load ptr, ptr %r72
  call void @bs_inc_rc(ptr %r80)
  %r81 = ptrtoint ptr %r80 to i64
  %r82 = call ptr @bs_list_push(ptr %r79, i64 %r81)
  call void @bs_inc_rc(ptr %r82)
  %r83 = getelementptr inbounds i8, ptr %r74, i64 48
  store ptr %r82, ptr %r83
  %r84 = load ptr, ptr %r1
  %r85 = getelementptr inbounds i8, ptr %r84, i64 56
  %r86 = load ptr, ptr %r85
  %r87 = load ptr, ptr %r2
  %r88 = load ptr, ptr %r43
  call void @bs_inc_rc(ptr %r88)
  %r89 = ptrtoint ptr %r88 to i64
  %r90 = call ptr @bs_map_set(ptr %r86, ptr %r87, i64 %r89)
  call void @bs_inc_rc(ptr %r90)
  %r91 = getelementptr inbounds i8, ptr %r74, i64 56
  store ptr %r90, ptr %r91
  store ptr %r74, ptr %r92
  call void @bs_inc_rc(ptr %r74)
  %r93 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r94 = load ptr, ptr %r92
  call void @bs_inc_rc(ptr %r94)
  %r95 = getelementptr inbounds i8, ptr %r93, i64 16
  store ptr %r94, ptr %r95
  %r96 = load ptr, ptr %r43
  call void @bs_inc_rc(ptr %r96)
  %r97 = getelementptr inbounds i8, ptr %r93, i64 24
  store ptr %r96, ptr %r97
  call void @bs_inc_rc(ptr @.str_14)
  %r98 = getelementptr inbounds i8, ptr %r93, i64 32
  store ptr @.str_14, ptr %r98
  call void @bs_inc_rc(ptr @.str_60)
  %r99 = getelementptr inbounds i8, ptr %r93, i64 40
  store ptr @.str_60, ptr %r99
  %r100 = load ptr, ptr %r92
  %r101 = icmp ne ptr %r100, %r93
  br i1 %r101, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r100)
  br label %arc_s_10
arc_s_10:
  %r102 = load ptr, ptr %r46
  %r103 = icmp ne ptr %r102, %r93
  br i1 %r103, label %arc_d_11, label %arc_s_12
arc_d_11:
  call void @bs_dec_rc(ptr %r102)
  br label %arc_s_12
arc_s_12:
  ret ptr %r93
}

define ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %arg_ctx, ptr %arg_reg, ptr %arg_from_ll, ptr %arg_to_ll) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r9 = alloca i64
  %r24 = alloca i64
  %r28 = alloca ptr
  %r33 = alloca ptr
  %r34 = alloca i1
  %r42 = alloca i64
  %r62 = alloca i1
  %r70 = alloca i64
  %r90 = alloca i1
  %r98 = alloca i64
  %r118 = alloca i1
  %r126 = alloca i64
  %r146 = alloca i1
  %r154 = alloca i64
  %r174 = alloca i1
  %r182 = alloca i64
  store ptr %arg_ctx, ptr %r1
  store ptr %arg_reg, ptr %r2
  store ptr %arg_from_ll, ptr %r3
  store ptr %arg_to_ll, ptr %r4
  %r5 = load ptr, ptr %r3
  %r6 = load ptr, ptr %r4
  %r7 = call i8 @bs_str_eq(ptr %r5, ptr %r6)
  %r8 = icmp ne i8 %r7, 0
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_1, label %if_e_2
if_t_1:
  %r10 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r11 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r11)
  %r12 = getelementptr inbounds i8, ptr %r10, i64 16
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r13)
  %r14 = getelementptr inbounds i8, ptr %r10, i64 24
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r15)
  %r16 = getelementptr inbounds i8, ptr %r10, i64 32
  store ptr %r15, ptr %r16
  call void @bs_inc_rc(ptr @.str_3)
  %r17 = getelementptr inbounds i8, ptr %r10, i64 40
  store ptr @.str_3, ptr %r17
  ret ptr %r10
if_e_2:
  br label %if_x_3
if_x_3:
  %r18 = load i64, ptr %r9
  %r19 = inttoptr i64 %r18 to ptr
  %r20 = load ptr, ptr %r1
  %r21 = getelementptr inbounds i8, ptr %r20, i64 16
  %r22 = load i64, ptr %r21
  %r23 = add i64 %r22, 1
  store i64 %r23, ptr %r24
  %r25 = load i64, ptr %r24
  %r26 = call ptr @bs_int_to_str(i64 %r25)
  %r27 = call ptr @bs_str_concat(ptr @.str_36, ptr %r26)
  store ptr %r27, ptr %r28
  %r29 = load ptr, ptr %r1
  %r30 = call ptr @bs_record_reuse(ptr %r29, i64 21)
  %r31 = load i64, ptr %r24
  %r32 = getelementptr inbounds i8, ptr %r30, i64 16
  store i64 %r31, ptr %r32
  store ptr %r30, ptr %r33
  call void @bs_inc_rc(ptr %r30)
  %r35 = load ptr, ptr %r3
  %r36 = call i8 @bs_str_eq(ptr %r35, ptr @.str_48)
  %r37 = icmp ne i8 %r36, 0
  store i1 %r37, ptr %r34
  br i1 %r37, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r38 = load ptr, ptr %r4
  %r39 = call i8 @bs_str_eq(ptr %r38, ptr @.str_37)
  %r40 = icmp ne i8 %r39, 0
  store i1 %r40, ptr %r34
  br label %sc_end_5
sc_end_5:
  %r41 = load i1, ptr %r34
  store i64 0, ptr %r42
  br i1 %r41, label %if_t_6, label %if_e_7
if_t_6:
  %r43 = load ptr, ptr %r33
  %r44 = load ptr, ptr %r28
  %r45 = call ptr @bs_str_concat(ptr @.str_70, ptr %r44)
  %r46 = call ptr @bs_str_concat(ptr %r45, ptr @.str_71)
  %r47 = load ptr, ptr %r2
  %r48 = call ptr @bs_str_concat(ptr %r46, ptr %r47)
  %r49 = call ptr @bs_str_concat(ptr %r48, ptr @.str_22)
  %r50 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r43, ptr %r49)
  store ptr %r50, ptr %r33
  %r51 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r52 = load ptr, ptr %r33
  call void @bs_inc_rc(ptr %r52)
  %r53 = getelementptr inbounds i8, ptr %r51, i64 16
  store ptr %r52, ptr %r53
  %r54 = load ptr, ptr %r28
  call void @bs_inc_rc(ptr %r54)
  %r55 = getelementptr inbounds i8, ptr %r51, i64 24
  store ptr %r54, ptr %r55
  call void @bs_inc_rc(ptr @.str_37)
  %r56 = getelementptr inbounds i8, ptr %r51, i64 32
  store ptr @.str_37, ptr %r56
  call void @bs_inc_rc(ptr @.str_57)
  %r57 = getelementptr inbounds i8, ptr %r51, i64 40
  store ptr @.str_57, ptr %r57
  %r58 = load ptr, ptr %r33
  %r59 = icmp ne ptr %r58, %r51
  br i1 %r59, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r58)
  br label %arc_s_10
arc_s_10:
  ret ptr %r51
if_e_7:
  br label %if_x_8
if_x_8:
  %r60 = load i64, ptr %r42
  %r61 = inttoptr i64 %r60 to ptr
  %r63 = load ptr, ptr %r3
  %r64 = call i8 @bs_str_eq(ptr %r63, ptr @.str_37)
  %r65 = icmp ne i8 %r64, 0
  store i1 %r65, ptr %r62
  br i1 %r65, label %sc_rhs_11, label %sc_end_12
sc_rhs_11:
  %r66 = load ptr, ptr %r4
  %r67 = call i8 @bs_str_eq(ptr %r66, ptr @.str_48)
  %r68 = icmp ne i8 %r67, 0
  store i1 %r68, ptr %r62
  br label %sc_end_12
sc_end_12:
  %r69 = load i1, ptr %r62
  store i64 0, ptr %r70
  br i1 %r69, label %if_t_13, label %if_e_14
if_t_13:
  %r71 = load ptr, ptr %r33
  %r72 = load ptr, ptr %r28
  %r73 = call ptr @bs_str_concat(ptr @.str_70, ptr %r72)
  %r74 = call ptr @bs_str_concat(ptr %r73, ptr @.str_72)
  %r75 = load ptr, ptr %r2
  %r76 = call ptr @bs_str_concat(ptr %r74, ptr %r75)
  %r77 = call ptr @bs_str_concat(ptr %r76, ptr @.str_73)
  %r78 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r71, ptr %r77)
  store ptr %r78, ptr %r33
  %r79 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r80 = load ptr, ptr %r33
  call void @bs_inc_rc(ptr %r80)
  %r81 = getelementptr inbounds i8, ptr %r79, i64 16
  store ptr %r80, ptr %r81
  %r82 = load ptr, ptr %r28
  call void @bs_inc_rc(ptr %r82)
  %r83 = getelementptr inbounds i8, ptr %r79, i64 24
  store ptr %r82, ptr %r83
  call void @bs_inc_rc(ptr @.str_48)
  %r84 = getelementptr inbounds i8, ptr %r79, i64 32
  store ptr @.str_48, ptr %r84
  call void @bs_inc_rc(ptr @.str_74)
  %r85 = getelementptr inbounds i8, ptr %r79, i64 40
  store ptr @.str_74, ptr %r85
  %r86 = load ptr, ptr %r33
  %r87 = icmp ne ptr %r86, %r79
  br i1 %r87, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r86)
  br label %arc_s_17
arc_s_17:
  ret ptr %r79
if_e_14:
  br label %if_x_15
if_x_15:
  %r88 = load i64, ptr %r70
  %r89 = inttoptr i64 %r88 to ptr
  %r91 = load ptr, ptr %r3
  %r92 = call i8 @bs_str_eq(ptr %r91, ptr @.str_37)
  %r93 = icmp ne i8 %r92, 0
  store i1 %r93, ptr %r90
  br i1 %r93, label %sc_rhs_18, label %sc_end_19
sc_rhs_18:
  %r94 = load ptr, ptr %r4
  %r95 = call i8 @bs_str_eq(ptr %r94, ptr @.str_75)
  %r96 = icmp ne i8 %r95, 0
  store i1 %r96, ptr %r90
  br label %sc_end_19
sc_end_19:
  %r97 = load i1, ptr %r90
  store i64 0, ptr %r98
  br i1 %r97, label %if_t_20, label %if_e_21
if_t_20:
  %r99 = load ptr, ptr %r33
  %r100 = load ptr, ptr %r28
  %r101 = call ptr @bs_str_concat(ptr @.str_70, ptr %r100)
  %r102 = call ptr @bs_str_concat(ptr %r101, ptr @.str_76)
  %r103 = load ptr, ptr %r2
  %r104 = call ptr @bs_str_concat(ptr %r102, ptr %r103)
  %r105 = call ptr @bs_str_concat(ptr %r104, ptr @.str_77)
  %r106 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r99, ptr %r105)
  store ptr %r106, ptr %r33
  %r107 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r108 = load ptr, ptr %r33
  call void @bs_inc_rc(ptr %r108)
  %r109 = getelementptr inbounds i8, ptr %r107, i64 16
  store ptr %r108, ptr %r109
  %r110 = load ptr, ptr %r28
  call void @bs_inc_rc(ptr %r110)
  %r111 = getelementptr inbounds i8, ptr %r107, i64 24
  store ptr %r110, ptr %r111
  call void @bs_inc_rc(ptr @.str_75)
  %r112 = getelementptr inbounds i8, ptr %r107, i64 32
  store ptr @.str_75, ptr %r112
  call void @bs_inc_rc(ptr @.str_78)
  %r113 = getelementptr inbounds i8, ptr %r107, i64 40
  store ptr @.str_78, ptr %r113
  %r114 = load ptr, ptr %r33
  %r115 = icmp ne ptr %r114, %r107
  br i1 %r115, label %arc_d_23, label %arc_s_24
arc_d_23:
  call void @bs_dec_rc(ptr %r114)
  br label %arc_s_24
arc_s_24:
  ret ptr %r107
if_e_21:
  br label %if_x_22
if_x_22:
  %r116 = load i64, ptr %r98
  %r117 = inttoptr i64 %r116 to ptr
  %r119 = load ptr, ptr %r3
  %r120 = call i8 @bs_str_eq(ptr %r119, ptr @.str_75)
  %r121 = icmp ne i8 %r120, 0
  store i1 %r121, ptr %r118
  br i1 %r121, label %sc_rhs_25, label %sc_end_26
sc_rhs_25:
  %r122 = load ptr, ptr %r4
  %r123 = call i8 @bs_str_eq(ptr %r122, ptr @.str_37)
  %r124 = icmp ne i8 %r123, 0
  store i1 %r124, ptr %r118
  br label %sc_end_26
sc_end_26:
  %r125 = load i1, ptr %r118
  store i64 0, ptr %r126
  br i1 %r125, label %if_t_27, label %if_e_28
if_t_27:
  %r127 = load ptr, ptr %r33
  %r128 = load ptr, ptr %r28
  %r129 = call ptr @bs_str_concat(ptr @.str_70, ptr %r128)
  %r130 = call ptr @bs_str_concat(ptr %r129, ptr @.str_79)
  %r131 = load ptr, ptr %r2
  %r132 = call ptr @bs_str_concat(ptr %r130, ptr %r131)
  %r133 = call ptr @bs_str_concat(ptr %r132, ptr @.str_22)
  %r134 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r127, ptr %r133)
  store ptr %r134, ptr %r33
  %r135 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r136 = load ptr, ptr %r33
  call void @bs_inc_rc(ptr %r136)
  %r137 = getelementptr inbounds i8, ptr %r135, i64 16
  store ptr %r136, ptr %r137
  %r138 = load ptr, ptr %r28
  call void @bs_inc_rc(ptr %r138)
  %r139 = getelementptr inbounds i8, ptr %r135, i64 24
  store ptr %r138, ptr %r139
  call void @bs_inc_rc(ptr @.str_37)
  %r140 = getelementptr inbounds i8, ptr %r135, i64 32
  store ptr @.str_37, ptr %r140
  call void @bs_inc_rc(ptr @.str_57)
  %r141 = getelementptr inbounds i8, ptr %r135, i64 40
  store ptr @.str_57, ptr %r141
  %r142 = load ptr, ptr %r33
  %r143 = icmp ne ptr %r142, %r135
  br i1 %r143, label %arc_d_30, label %arc_s_31
arc_d_30:
  call void @bs_dec_rc(ptr %r142)
  br label %arc_s_31
arc_s_31:
  ret ptr %r135
if_e_28:
  br label %if_x_29
if_x_29:
  %r144 = load i64, ptr %r126
  %r145 = inttoptr i64 %r144 to ptr
  %r147 = load ptr, ptr %r3
  %r148 = call i8 @bs_str_eq(ptr %r147, ptr @.str_14)
  %r149 = icmp ne i8 %r148, 0
  store i1 %r149, ptr %r146
  br i1 %r149, label %sc_rhs_32, label %sc_end_33
sc_rhs_32:
  %r150 = load ptr, ptr %r4
  %r151 = call i8 @bs_str_eq(ptr %r150, ptr @.str_37)
  %r152 = icmp ne i8 %r151, 0
  store i1 %r152, ptr %r146
  br label %sc_end_33
sc_end_33:
  %r153 = load i1, ptr %r146
  store i64 0, ptr %r154
  br i1 %r153, label %if_t_34, label %if_e_35
if_t_34:
  %r155 = load ptr, ptr %r33
  %r156 = load ptr, ptr %r28
  %r157 = call ptr @bs_str_concat(ptr @.str_70, ptr %r156)
  %r158 = call ptr @bs_str_concat(ptr %r157, ptr @.str_80)
  %r159 = load ptr, ptr %r2
  %r160 = call ptr @bs_str_concat(ptr %r158, ptr %r159)
  %r161 = call ptr @bs_str_concat(ptr %r160, ptr @.str_22)
  %r162 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r155, ptr %r161)
  store ptr %r162, ptr %r33
  %r163 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r164 = load ptr, ptr %r33
  call void @bs_inc_rc(ptr %r164)
  %r165 = getelementptr inbounds i8, ptr %r163, i64 16
  store ptr %r164, ptr %r165
  %r166 = load ptr, ptr %r28
  call void @bs_inc_rc(ptr %r166)
  %r167 = getelementptr inbounds i8, ptr %r163, i64 24
  store ptr %r166, ptr %r167
  call void @bs_inc_rc(ptr @.str_37)
  %r168 = getelementptr inbounds i8, ptr %r163, i64 32
  store ptr @.str_37, ptr %r168
  call void @bs_inc_rc(ptr @.str_57)
  %r169 = getelementptr inbounds i8, ptr %r163, i64 40
  store ptr @.str_57, ptr %r169
  %r170 = load ptr, ptr %r33
  %r171 = icmp ne ptr %r170, %r163
  br i1 %r171, label %arc_d_37, label %arc_s_38
arc_d_37:
  call void @bs_dec_rc(ptr %r170)
  br label %arc_s_38
arc_s_38:
  ret ptr %r163
if_e_35:
  br label %if_x_36
if_x_36:
  %r172 = load i64, ptr %r154
  %r173 = inttoptr i64 %r172 to ptr
  %r175 = load ptr, ptr %r3
  %r176 = call i8 @bs_str_eq(ptr %r175, ptr @.str_37)
  %r177 = icmp ne i8 %r176, 0
  store i1 %r177, ptr %r174
  br i1 %r177, label %sc_rhs_39, label %sc_end_40
sc_rhs_39:
  %r178 = load ptr, ptr %r4
  %r179 = call i8 @bs_str_eq(ptr %r178, ptr @.str_14)
  %r180 = icmp ne i8 %r179, 0
  store i1 %r180, ptr %r174
  br label %sc_end_40
sc_end_40:
  %r181 = load i1, ptr %r174
  store i64 0, ptr %r182
  br i1 %r181, label %if_t_41, label %if_e_42
if_t_41:
  %r183 = load ptr, ptr %r33
  %r184 = load ptr, ptr %r28
  %r185 = call ptr @bs_str_concat(ptr @.str_70, ptr %r184)
  %r186 = call ptr @bs_str_concat(ptr %r185, ptr @.str_81)
  %r187 = load ptr, ptr %r2
  %r188 = call ptr @bs_str_concat(ptr %r186, ptr %r187)
  %r189 = call ptr @bs_str_concat(ptr %r188, ptr @.str_82)
  %r190 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r183, ptr %r189)
  store ptr %r190, ptr %r33
  %r191 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r192 = load ptr, ptr %r33
  call void @bs_inc_rc(ptr %r192)
  %r193 = getelementptr inbounds i8, ptr %r191, i64 16
  store ptr %r192, ptr %r193
  %r194 = load ptr, ptr %r28
  call void @bs_inc_rc(ptr %r194)
  %r195 = getelementptr inbounds i8, ptr %r191, i64 24
  store ptr %r194, ptr %r195
  call void @bs_inc_rc(ptr @.str_14)
  %r196 = getelementptr inbounds i8, ptr %r191, i64 32
  store ptr @.str_14, ptr %r196
  call void @bs_inc_rc(ptr @.str_3)
  %r197 = getelementptr inbounds i8, ptr %r191, i64 40
  store ptr @.str_3, ptr %r197
  %r198 = load ptr, ptr %r33
  %r199 = icmp ne ptr %r198, %r191
  br i1 %r199, label %arc_d_44, label %arc_s_45
arc_d_44:
  call void @bs_dec_rc(ptr %r198)
  br label %arc_s_45
arc_s_45:
  ret ptr %r191
if_e_42:
  br label %if_x_43
if_x_43:
  %r200 = load i64, ptr %r182
  %r201 = inttoptr i64 %r200 to ptr
  %r202 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r203 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r203)
  %r204 = getelementptr inbounds i8, ptr %r202, i64 16
  store ptr %r203, ptr %r204
  %r205 = load ptr, ptr %r4
  %r206 = call ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr %r205)
  call void @bs_inc_rc(ptr %r206)
  %r207 = getelementptr inbounds i8, ptr %r202, i64 24
  store ptr %r206, ptr %r207
  %r208 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r208)
  %r209 = getelementptr inbounds i8, ptr %r202, i64 32
  store ptr %r208, ptr %r209
  call void @bs_inc_rc(ptr @.str_3)
  %r210 = getelementptr inbounds i8, ptr %r202, i64 40
  store ptr @.str_3, ptr %r210
  %r211 = load ptr, ptr %r33
  %r212 = icmp ne ptr %r211, %r202
  br i1 %r212, label %arc_d_46, label %arc_s_47
arc_d_46:
  call void @bs_dec_rc(ptr %r211)
  br label %arc_s_47
arc_s_47:
  ret ptr %r202
}

define ptr @bs_fn_core_llvm_ir_bs_concat_str_part(ptr %arg_ctx, ptr %arg_acc, ptr %arg_part) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r7 = alloca i64
  %r21 = alloca i64
  %r25 = alloca ptr
  %r40 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  store ptr %arg_acc, ptr %r2
  store ptr %arg_part, ptr %r3
  %r4 = load ptr, ptr %r2
  %r5 = call i8 @bs_str_eq(ptr %r4, ptr @.str_3)
  %r6 = icmp ne i8 %r5, 0
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  %r8 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r9 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r9)
  %r10 = getelementptr inbounds i8, ptr %r8, i64 16
  store ptr %r9, ptr %r10
  %r11 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r11)
  %r12 = getelementptr inbounds i8, ptr %r8, i64 24
  store ptr %r11, ptr %r12
  call void @bs_inc_rc(ptr @.str_14)
  %r13 = getelementptr inbounds i8, ptr %r8, i64 32
  store ptr @.str_14, ptr %r13
  call void @bs_inc_rc(ptr @.str_60)
  %r14 = getelementptr inbounds i8, ptr %r8, i64 40
  store ptr @.str_60, ptr %r14
  ret ptr %r8
if_e_2:
  br label %if_x_3
if_x_3:
  %r15 = load i64, ptr %r7
  %r16 = inttoptr i64 %r15 to ptr
  %r17 = load ptr, ptr %r1
  %r18 = getelementptr inbounds i8, ptr %r17, i64 16
  %r19 = load i64, ptr %r18
  %r20 = add i64 %r19, 1
  store i64 %r20, ptr %r21
  %r22 = load i64, ptr %r21
  %r23 = call ptr @bs_int_to_str(i64 %r22)
  %r24 = call ptr @bs_str_concat(ptr @.str_36, ptr %r23)
  store ptr %r24, ptr %r25
  %r26 = load ptr, ptr %r1
  %r27 = call ptr @bs_record_reuse(ptr %r26, i64 21)
  %r28 = load i64, ptr %r21
  %r29 = getelementptr inbounds i8, ptr %r27, i64 16
  store i64 %r28, ptr %r29
  %r30 = load ptr, ptr %r25
  %r31 = call ptr @bs_str_concat(ptr @.str_70, ptr %r30)
  %r32 = call ptr @bs_str_concat(ptr %r31, ptr @.str_83)
  %r33 = load ptr, ptr %r2
  %r34 = call ptr @bs_str_concat(ptr %r32, ptr %r33)
  %r35 = call ptr @bs_str_concat(ptr %r34, ptr @.str_84)
  %r36 = load ptr, ptr %r3
  %r37 = call ptr @bs_str_concat(ptr %r35, ptr %r36)
  %r38 = call ptr @bs_str_concat(ptr %r37, ptr @.str_12)
  %r39 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r27, ptr %r38)
  store ptr %r39, ptr %r40
  %r41 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r42 = load ptr, ptr %r40
  call void @bs_inc_rc(ptr %r42)
  %r43 = getelementptr inbounds i8, ptr %r41, i64 16
  store ptr %r42, ptr %r43
  %r44 = load ptr, ptr %r25
  call void @bs_inc_rc(ptr %r44)
  %r45 = getelementptr inbounds i8, ptr %r41, i64 24
  store ptr %r44, ptr %r45
  call void @bs_inc_rc(ptr @.str_14)
  %r46 = getelementptr inbounds i8, ptr %r41, i64 32
  store ptr @.str_14, ptr %r46
  call void @bs_inc_rc(ptr @.str_60)
  %r47 = getelementptr inbounds i8, ptr %r41, i64 40
  store ptr @.str_60, ptr %r47
  %r48 = load ptr, ptr %r40
  %r49 = icmp ne ptr %r48, %r41
  br i1 %r49, label %arc_d_4, label %arc_s_5
arc_d_4:
  call void @bs_dec_rc(ptr %r48)
  br label %arc_s_5
arc_s_5:
  ret ptr %r41
}

define ptr @bs_fn_core_llvm_ir_bs_emit_interp_str(ptr %arg_ctx, ptr %arg_raw) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r7 = alloca i64
  %r9 = alloca ptr
  %r10 = alloca ptr
  %r12 = alloca ptr
  %r13 = alloca i64
  %r24 = alloca i64
  %r27 = alloca i64
  %r28 = alloca i1
  %r29 = alloca i1
  %r51 = alloca i1
  %r63 = alloca i64
  %r70 = alloca ptr
  %r73 = alloca ptr
  %r74 = alloca i1
  %r92 = alloca i64
  %r106 = alloca ptr
  %r111 = alloca ptr
  %r112 = alloca i1
  %r113 = alloca i64
  %r125 = alloca ptr
  %r131 = alloca i64
  %r133 = alloca i1
  %r140 = alloca i64
  %r141 = alloca ptr
  %r159 = alloca i64
  %r168 = alloca i64
  %r174 = alloca i64
  %r180 = alloca i64
  %r185 = alloca ptr
  %r194 = alloca ptr
  %r218 = alloca ptr
  %r223 = alloca ptr
  %r237 = alloca ptr
  %r242 = alloca ptr
  %r256 = alloca ptr
  %r261 = alloca ptr
  %r266 = alloca i64
  %r270 = alloca ptr
  %r284 = alloca i64
  %r296 = alloca ptr
  %r306 = alloca i64
  %r316 = alloca ptr
  %r319 = alloca ptr
  %r323 = alloca i64
  %r328 = alloca i64
  %r333 = alloca i64
  %r373 = alloca ptr
  %r377 = alloca i64
  %r382 = alloca i64
  %r400 = alloca i64
  %r405 = alloca i64
  %r410 = alloca i64
  %r439 = alloca i64
  %r444 = alloca i64
  %r466 = alloca ptr
  %r478 = alloca i1
  %r479 = alloca i1
  %r498 = alloca i64
  %r499 = alloca i64
  %r512 = alloca i64
  %r513 = alloca i1
  %r514 = alloca i1
  %r515 = alloca i1
  %r516 = alloca i1
  %r522 = alloca i1
  %r529 = alloca i1
  %r539 = alloca i64
  %r546 = alloca ptr
  %r547 = alloca i1
  %r548 = alloca i1
  %r549 = alloca i1
  %r550 = alloca i1
  %r551 = alloca i1
  %r552 = alloca i1
  %r553 = alloca i1
  %r554 = alloca i1
  %r555 = alloca i1
  %r556 = alloca i1
  %r600 = alloca i1
  %r601 = alloca i1
  %r605 = alloca i1
  %r606 = alloca i1
  %r623 = alloca i64
  %r628 = alloca ptr
  %r629 = alloca i1
  %r652 = alloca i64
  %r668 = alloca i64
  %r674 = alloca ptr
  %r676 = alloca i64
  %r682 = alloca i64
  %r687 = alloca ptr
  %r696 = alloca ptr
  %r710 = alloca ptr
  %r717 = alloca ptr
  %r723 = alloca i64
  %r728 = alloca i64
  %r750 = alloca i64
  %r755 = alloca i64
  %r760 = alloca i64
  %r793 = alloca i64
  %r798 = alloca i64
  %r822 = alloca ptr
  %r832 = alloca i64
  %r854 = alloca i1
  %r864 = alloca i64
  %r869 = alloca ptr
  %r878 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  store ptr %arg_raw, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = getelementptr inbounds i8, ptr %r3, i64 12
  %r5 = load i32, ptr %r4
  %r6 = zext i32 %r5 to i64
  store i64 %r6, ptr %r7
  %r8 = load ptr, ptr %r1
  store ptr %r8, ptr %r9
  call void @bs_inc_rc(ptr %r8)
  store ptr @.str_3, ptr %r10
  %r11 = call ptr @bs_list_alloc(i64 0)
  store ptr %r11, ptr %r12
  store i64 0, ptr %r13
  br label %w_c_1
w_c_1:
  %r14 = load i64, ptr %r13
  %r15 = load i64, ptr %r7
  %r16 = icmp slt i64 %r14, %r15
  br i1 %r16, label %w_b_2, label %w_e_3
w_b_2:
  %r17 = load ptr, ptr %r2
  %r18 = load i64, ptr %r13
  %r19 = add i64 %r18, 16
  %r20 = getelementptr inbounds i8, ptr %r17, i64 %r19
  %r21 = load i8, ptr %r20
  %r22 = zext i8 %r21 to i64
  %r23 = icmp eq i64 %r22, 123
  store i64 0, ptr %r24
  br i1 %r23, label %if_t_4, label %if_e_5
if_t_4:
  %r25 = load i64, ptr %r13
  %r26 = add i64 %r25, 1
  store i64 %r26, ptr %r27
  br label %w_c_7
w_c_7:
  %r30 = load i64, ptr %r27
  %r31 = load i64, ptr %r7
  %r32 = icmp slt i64 %r30, %r31
  store i1 %r32, ptr %r29
  br i1 %r32, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r33 = load ptr, ptr %r2
  %r34 = load i64, ptr %r27
  %r35 = add i64 %r34, 16
  %r36 = getelementptr inbounds i8, ptr %r33, i64 %r35
  %r37 = load i8, ptr %r36
  %r38 = zext i8 %r37 to i64
  %r39 = icmp ne i64 %r38, 125
  store i1 %r39, ptr %r29
  br label %sc_end_11
sc_end_11:
  %r40 = load i1, ptr %r29
  store i1 %r40, ptr %r28
  br i1 %r40, label %sc_rhs_12, label %sc_end_13
sc_rhs_12:
  %r41 = load ptr, ptr %r2
  %r42 = load i64, ptr %r27
  %r43 = add i64 %r42, 16
  %r44 = getelementptr inbounds i8, ptr %r41, i64 %r43
  %r45 = load i8, ptr %r44
  %r46 = zext i8 %r45 to i64
  %r47 = icmp ne i64 %r46, 123
  store i1 %r47, ptr %r28
  br label %sc_end_13
sc_end_13:
  %r48 = load i1, ptr %r28
  br i1 %r48, label %w_b_8, label %w_e_9
w_b_8:
  %r49 = load i64, ptr %r27
  %r50 = add i64 %r49, 1
  store i64 %r50, ptr %r27
  br label %w_c_7
w_e_9:
  %r52 = load i64, ptr %r27
  %r53 = load i64, ptr %r7
  %r54 = icmp slt i64 %r52, %r53
  store i1 %r54, ptr %r51
  br i1 %r54, label %sc_rhs_14, label %sc_end_15
sc_rhs_14:
  %r55 = load ptr, ptr %r2
  %r56 = load i64, ptr %r27
  %r57 = add i64 %r56, 16
  %r58 = getelementptr inbounds i8, ptr %r55, i64 %r57
  %r59 = load i8, ptr %r58
  %r60 = zext i8 %r59 to i64
  %r61 = icmp eq i64 %r60, 125
  store i1 %r61, ptr %r51
  br label %sc_end_15
sc_end_15:
  %r62 = load i1, ptr %r51
  store i64 0, ptr %r63
  br i1 %r62, label %if_t_16, label %if_e_17
if_t_16:
  %r64 = load ptr, ptr %r2
  %r65 = load i64, ptr %r13
  %r66 = add i64 %r65, 1
  %r67 = load i64, ptr %r27
  %r68 = call ptr @bs_str_slice(ptr %r64, i64 %r66, i64 %r67)
  %r69 = call ptr @bs_str_trim(ptr %r68)
  store ptr %r69, ptr %r70
  %r71 = load ptr, ptr %r70
  %r72 = call ptr @bs_str_split(ptr %r71, ptr @.str_85)
  store ptr %r72, ptr %r73
  %r75 = load ptr, ptr %r73
  %r76 = getelementptr inbounds i8, ptr %r75, i64 12
  %r77 = load i32, ptr %r76
  %r78 = zext i32 %r77 to i64
  %r79 = icmp sge i64 %r78, 1
  store i1 %r79, ptr %r74
  br i1 %r79, label %sc_rhs_19, label %sc_end_20
sc_rhs_19:
  %r80 = load ptr, ptr %r9
  %r81 = getelementptr inbounds i8, ptr %r80, i64 64
  %r82 = load ptr, ptr %r81
  %r83 = load ptr, ptr %r73
  %r84 = getelementptr inbounds i8, ptr %r83, i64 24
  %r85 = load ptr, ptr %r84
  %r86 = getelementptr inbounds i64, ptr %r85, i64 0
  %r87 = load i64, ptr %r86
  %r88 = inttoptr i64 %r87 to ptr
  %r89 = call i8 @bs_map_has(ptr %r82, ptr %r88)
  %r90 = icmp ne i8 %r89, 0
  store i1 %r90, ptr %r74
  br label %sc_end_20
sc_end_20:
  %r91 = load i1, ptr %r74
  store i64 0, ptr %r92
  br i1 %r91, label %if_t_21, label %if_e_22
if_t_21:
  %r93 = load ptr, ptr %r9
  %r94 = getelementptr inbounds i8, ptr %r93, i64 80
  %r95 = load ptr, ptr %r94
  %r96 = load ptr, ptr %r73
  %r97 = getelementptr inbounds i8, ptr %r96, i64 24
  %r98 = load ptr, ptr %r97
  %r99 = getelementptr inbounds i64, ptr %r98, i64 0
  %r100 = load i64, ptr %r99
  %r101 = inttoptr i64 %r100 to ptr
  %r102 = call ptr @bs_map_get(ptr %r95, ptr %r101)
  %r103 = getelementptr inbounds i8, ptr %r102, i64 16
  %r104 = load i64, ptr %r103
  %r105 = icmp eq i64 %r104, 0
  br i1 %r105, label %coal_fb_24, label %coal_ok_25
coal_fb_24:
  store ptr @.str_3, ptr %r106
  br label %coal_end_26
coal_ok_25:
  %r107 = getelementptr inbounds i8, ptr %r102, i64 24
  %r108 = load i64, ptr %r107
  %r109 = inttoptr i64 %r108 to ptr
  store ptr %r109, ptr %r106
  br label %coal_end_26
coal_end_26:
  %r110 = load ptr, ptr %r106
  store ptr %r110, ptr %r111
  call void @bs_inc_rc(ptr %r110)
  store i1 true, ptr %r112
  store i64 1, ptr %r113
  br label %w_c_27
w_c_27:
  %r114 = load i64, ptr %r113
  %r115 = load ptr, ptr %r73
  %r116 = getelementptr inbounds i8, ptr %r115, i64 12
  %r117 = load i32, ptr %r116
  %r118 = zext i32 %r117 to i64
  %r119 = icmp slt i64 %r114, %r118
  br i1 %r119, label %w_b_28, label %w_e_29
w_b_28:
  %r120 = load ptr, ptr %r9
  %r121 = getelementptr inbounds i8, ptr %r120, i64 128
  %r122 = load ptr, ptr %r121
  %r123 = load ptr, ptr %r111
  %r124 = call ptr @bs_fn_core_llvm_ir_bs_find_type_def(ptr %r122, ptr %r123)
  store ptr %r124, ptr %r125
  %r126 = load ptr, ptr %r125
  %r127 = getelementptr inbounds i8, ptr %r126, i64 12
  %r128 = load i32, ptr %r127
  %r129 = zext i32 %r128 to i64
  %r130 = icmp eq i64 %r129, 0
  store i64 0, ptr %r131
  br i1 %r130, label %if_t_30, label %if_e_31
if_t_30:
  store i1 false, ptr %r112
  br label %w_e_29
if_e_31:
  br label %if_x_32
if_x_32:
  %r132 = load i64, ptr %r131
  store i1 false, ptr %r133
  %r134 = load ptr, ptr %r125
  %r135 = getelementptr inbounds i8, ptr %r134, i64 12
  %r136 = load i32, ptr %r135
  %r137 = zext i32 %r136 to i64
  %r138 = getelementptr inbounds i8, ptr %r134, i64 24
  %r139 = load ptr, ptr %r138
  store i64 0, ptr %r140
  br label %f_c_33
f_c_33:
  %r142 = load i64, ptr %r140
  %r143 = icmp slt i64 %r142, %r137
  br i1 %r143, label %f_b_34, label %f_e_36
f_b_34:
  %r144 = getelementptr inbounds i64, ptr %r139, i64 %r142
  %r145 = load i64, ptr %r144
  %r146 = inttoptr i64 %r145 to ptr
  store ptr %r146, ptr %r141
  %r147 = load ptr, ptr %r141
  %r148 = getelementptr inbounds i8, ptr %r147, i64 16
  %r149 = load ptr, ptr %r148
  %r150 = load ptr, ptr %r73
  %r151 = load i64, ptr %r113
  %r152 = getelementptr inbounds i8, ptr %r150, i64 24
  %r153 = load ptr, ptr %r152
  %r154 = getelementptr inbounds i64, ptr %r153, i64 %r151
  %r155 = load i64, ptr %r154
  %r156 = inttoptr i64 %r155 to ptr
  %r157 = call i8 @bs_str_eq(ptr %r149, ptr %r156)
  %r158 = icmp ne i8 %r157, 0
  store i64 0, ptr %r159
  br i1 %r158, label %if_t_37, label %if_e_38
if_t_37:
  %r160 = load ptr, ptr %r141
  %r161 = getelementptr inbounds i8, ptr %r160, i64 24
  %r162 = load ptr, ptr %r161
  call void @bs_inc_rc(ptr %r162)
  store ptr %r162, ptr %r111
  store i1 true, ptr %r133
  br label %f_e_36
if_e_38:
  br label %if_x_39
if_x_39:
  %r163 = load i64, ptr %r159
  br label %f_s_35
f_s_35:
  %r164 = add i64 %r142, 1
  store i64 %r164, ptr %r140
  br label %f_c_33
f_e_36:
  %r165 = load i1, ptr %r133
  %r167 = xor i1 %r165, true
  store i64 0, ptr %r168
  br i1 %r167, label %if_t_40, label %if_e_41
if_t_40:
  store i1 false, ptr %r112
  br label %w_e_29
if_e_41:
  br label %if_x_42
if_x_42:
  %r169 = load i64, ptr %r168
  %r170 = load i64, ptr %r113
  %r171 = add i64 %r170, 1
  store i64 %r171, ptr %r113
  %r172 = load ptr, ptr %r125
  call void @bs_dec_rc(ptr %r172)
  br label %w_c_27
w_e_29:
  %r173 = load i1, ptr %r112
  store i64 0, ptr %r174
  br i1 %r173, label %if_t_43, label %if_e_44
if_t_43:
  %r175 = load ptr, ptr %r12
  %r176 = getelementptr inbounds i8, ptr %r175, i64 12
  %r177 = load i32, ptr %r176
  %r178 = zext i32 %r177 to i64
  %r179 = icmp sgt i64 %r178, 0
  store i64 0, ptr %r180
  br i1 %r179, label %if_t_46, label %if_e_47
if_t_46:
  %r181 = load ptr, ptr %r9
  %r182 = load ptr, ptr %r12
  %r183 = call ptr @bs_list_join(ptr %r182, ptr @.str_3)
  %r184 = call ptr @bs_fn_core_llvm_ir_bs_intern_str(ptr %r181, ptr %r183)
  store ptr %r184, ptr %r185
  %r186 = load ptr, ptr %r185
  %r187 = getelementptr inbounds i8, ptr %r186, i64 16
  %r188 = load ptr, ptr %r187
  %r189 = load ptr, ptr %r10
  %r190 = load ptr, ptr %r185
  %r191 = getelementptr inbounds i8, ptr %r190, i64 24
  %r192 = load ptr, ptr %r191
  %r193 = call ptr @bs_fn_core_llvm_ir_bs_concat_str_part(ptr %r188, ptr %r189, ptr %r192)
  store ptr %r193, ptr %r194
  %r195 = load ptr, ptr %r194
  %r196 = getelementptr inbounds i8, ptr %r195, i64 16
  %r197 = load ptr, ptr %r196
  call void @bs_inc_rc(ptr %r197)
  store ptr %r197, ptr %r9
  %r198 = load ptr, ptr %r194
  %r199 = getelementptr inbounds i8, ptr %r198, i64 24
  %r200 = load ptr, ptr %r199
  call void @bs_inc_rc(ptr %r200)
  store ptr %r200, ptr %r10
  %r201 = call ptr @bs_list_alloc(i64 0)
  store ptr %r201, ptr %r12
  %r202 = load ptr, ptr %r194
  call void @bs_dec_rc(ptr %r202)
  %r203 = load ptr, ptr %r185
  call void @bs_dec_rc(ptr %r203)
  store i64 0, ptr %r180
  br label %if_x_48
if_e_47:
  br label %if_x_48
if_x_48:
  %r204 = load i64, ptr %r180
  %r205 = load ptr, ptr %r9
  %r206 = getelementptr inbounds i8, ptr %r205, i64 64
  %r207 = load ptr, ptr %r206
  %r208 = load ptr, ptr %r73
  %r209 = getelementptr inbounds i8, ptr %r208, i64 24
  %r210 = load ptr, ptr %r209
  %r211 = getelementptr inbounds i64, ptr %r210, i64 0
  %r212 = load i64, ptr %r211
  %r213 = inttoptr i64 %r212 to ptr
  %r214 = call ptr @bs_map_get(ptr %r207, ptr %r213)
  %r215 = getelementptr inbounds i8, ptr %r214, i64 16
  %r216 = load i64, ptr %r215
  %r217 = icmp eq i64 %r216, 0
  br i1 %r217, label %coal_fb_49, label %coal_ok_50
coal_fb_49:
  store ptr @.str_3, ptr %r218
  br label %coal_end_51
coal_ok_50:
  %r219 = getelementptr inbounds i8, ptr %r214, i64 24
  %r220 = load i64, ptr %r219
  %r221 = inttoptr i64 %r220 to ptr
  store ptr %r221, ptr %r218
  br label %coal_end_51
coal_end_51:
  %r222 = load ptr, ptr %r218
  store ptr %r222, ptr %r223
  call void @bs_inc_rc(ptr %r222)
  %r224 = load ptr, ptr %r9
  %r225 = getelementptr inbounds i8, ptr %r224, i64 72
  %r226 = load ptr, ptr %r225
  %r227 = load ptr, ptr %r73
  %r228 = getelementptr inbounds i8, ptr %r227, i64 24
  %r229 = load ptr, ptr %r228
  %r230 = getelementptr inbounds i64, ptr %r229, i64 0
  %r231 = load i64, ptr %r230
  %r232 = inttoptr i64 %r231 to ptr
  %r233 = call ptr @bs_map_get(ptr %r226, ptr %r232)
  %r234 = getelementptr inbounds i8, ptr %r233, i64 16
  %r235 = load i64, ptr %r234
  %r236 = icmp eq i64 %r235, 0
  br i1 %r236, label %coal_fb_52, label %coal_ok_53
coal_fb_52:
  store ptr @.str_37, ptr %r237
  br label %coal_end_54
coal_ok_53:
  %r238 = getelementptr inbounds i8, ptr %r233, i64 24
  %r239 = load i64, ptr %r238
  %r240 = inttoptr i64 %r239 to ptr
  store ptr %r240, ptr %r237
  br label %coal_end_54
coal_end_54:
  %r241 = load ptr, ptr %r237
  store ptr %r241, ptr %r242
  call void @bs_inc_rc(ptr %r241)
  %r243 = load ptr, ptr %r9
  %r244 = getelementptr inbounds i8, ptr %r243, i64 80
  %r245 = load ptr, ptr %r244
  %r246 = load ptr, ptr %r73
  %r247 = getelementptr inbounds i8, ptr %r246, i64 24
  %r248 = load ptr, ptr %r247
  %r249 = getelementptr inbounds i64, ptr %r248, i64 0
  %r250 = load i64, ptr %r249
  %r251 = inttoptr i64 %r250 to ptr
  %r252 = call ptr @bs_map_get(ptr %r245, ptr %r251)
  %r253 = getelementptr inbounds i8, ptr %r252, i64 16
  %r254 = load i64, ptr %r253
  %r255 = icmp eq i64 %r254, 0
  br i1 %r255, label %coal_fb_55, label %coal_ok_56
coal_fb_55:
  store ptr @.str_57, ptr %r256
  br label %coal_end_57
coal_ok_56:
  %r257 = getelementptr inbounds i8, ptr %r252, i64 24
  %r258 = load i64, ptr %r257
  %r259 = inttoptr i64 %r258 to ptr
  store ptr %r259, ptr %r256
  br label %coal_end_57
coal_end_57:
  %r260 = load ptr, ptr %r256
  store ptr %r260, ptr %r261
  call void @bs_inc_rc(ptr %r260)
  %r262 = load ptr, ptr %r9
  %r263 = getelementptr inbounds i8, ptr %r262, i64 16
  %r264 = load i64, ptr %r263
  %r265 = add i64 %r264, 1
  store i64 %r265, ptr %r266
  %r267 = load i64, ptr %r266
  %r268 = call ptr @bs_int_to_str(i64 %r267)
  %r269 = call ptr @bs_str_concat(ptr @.str_36, ptr %r268)
  store ptr %r269, ptr %r270
  %r271 = load ptr, ptr %r9
  %r272 = call ptr @bs_record_reuse(ptr %r271, i64 21)
  %r273 = load i64, ptr %r266
  %r274 = getelementptr inbounds i8, ptr %r272, i64 16
  store i64 %r273, ptr %r274
  %r275 = load ptr, ptr %r270
  %r276 = call ptr @bs_str_concat(ptr @.str_70, ptr %r275)
  %r277 = call ptr @bs_str_concat(ptr %r276, ptr @.str_86)
  %r278 = load ptr, ptr %r242
  %r279 = call ptr @bs_str_concat(ptr %r277, ptr %r278)
  %r280 = call ptr @bs_str_concat(ptr %r279, ptr @.str_84)
  %r281 = load ptr, ptr %r223
  %r282 = call ptr @bs_str_concat(ptr %r280, ptr %r281)
  %r283 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r272, ptr %r282)
  store ptr %r283, ptr %r9
  store i64 1, ptr %r284
  br label %w_c_58
w_c_58:
  %r285 = load i64, ptr %r284
  %r286 = load ptr, ptr %r73
  %r287 = getelementptr inbounds i8, ptr %r286, i64 12
  %r288 = load i32, ptr %r287
  %r289 = zext i32 %r288 to i64
  %r290 = icmp slt i64 %r285, %r289
  br i1 %r290, label %w_b_59, label %w_e_60
w_b_59:
  %r291 = load ptr, ptr %r9
  %r292 = getelementptr inbounds i8, ptr %r291, i64 128
  %r293 = load ptr, ptr %r292
  %r294 = load ptr, ptr %r261
  %r295 = call ptr @bs_fn_core_llvm_ir_bs_find_type_def(ptr %r293, ptr %r294)
  store ptr %r295, ptr %r296
  %r297 = load ptr, ptr %r296
  %r298 = load ptr, ptr %r73
  %r299 = load i64, ptr %r284
  %r300 = getelementptr inbounds i8, ptr %r298, i64 24
  %r301 = load ptr, ptr %r300
  %r302 = getelementptr inbounds i64, ptr %r301, i64 %r299
  %r303 = load i64, ptr %r302
  %r304 = inttoptr i64 %r303 to ptr
  %r305 = call i64 @bs_fn_core_llvm_ir_bs_find_field_idx(ptr %r297, ptr %r304)
  store i64 %r305, ptr %r306
  %r307 = load ptr, ptr %r296
  %r308 = load ptr, ptr %r73
  %r309 = load i64, ptr %r284
  %r310 = getelementptr inbounds i8, ptr %r308, i64 24
  %r311 = load ptr, ptr %r310
  %r312 = getelementptr inbounds i64, ptr %r311, i64 %r309
  %r313 = load i64, ptr %r312
  %r314 = inttoptr i64 %r313 to ptr
  %r315 = call ptr @bs_fn_core_llvm_ir_bs_find_field_ty(ptr %r307, ptr %r314)
  store ptr %r315, ptr %r316
  %r317 = load ptr, ptr %r316
  %r318 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r317)
  store ptr %r318, ptr %r319
  %r320 = load i64, ptr %r306
  %r321 = mul i64 %r320, 8
  %r322 = add i64 16, %r321
  store i64 %r322, ptr %r323
  %r324 = load ptr, ptr %r9
  %r325 = getelementptr inbounds i8, ptr %r324, i64 16
  %r326 = load i64, ptr %r325
  %r327 = add i64 %r326, 1
  store i64 %r327, ptr %r328
  %r329 = load ptr, ptr %r9
  %r330 = getelementptr inbounds i8, ptr %r329, i64 16
  %r331 = load i64, ptr %r330
  %r332 = add i64 %r331, 2
  store i64 %r332, ptr %r333
  %r334 = load ptr, ptr %r9
  %r335 = call ptr @bs_record_reuse(ptr %r334, i64 21)
  %r336 = load i64, ptr %r333
  %r337 = getelementptr inbounds i8, ptr %r335, i64 16
  store i64 %r336, ptr %r337
  call void @bs_inc_rc(ptr %r335)
  store ptr %r335, ptr %r9
  %r338 = load ptr, ptr %r9
  %r339 = load i64, ptr %r328
  %r340 = call ptr @bs_int_to_str(i64 %r339)
  %r341 = call ptr @bs_str_concat(ptr @.str_1, ptr %r340)
  %r342 = call ptr @bs_str_concat(ptr %r341, ptr @.str_18)
  %r343 = load ptr, ptr %r270
  %r344 = call ptr @bs_str_concat(ptr %r342, ptr %r343)
  %r345 = call ptr @bs_str_concat(ptr %r344, ptr @.str_47)
  %r346 = load i64, ptr %r323
  %r347 = call ptr @bs_int_to_str(i64 %r346)
  %r348 = call ptr @bs_str_concat(ptr %r345, ptr %r347)
  %r349 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r338, ptr %r348)
  store ptr %r349, ptr %r9
  %r350 = load ptr, ptr %r9
  %r351 = load i64, ptr %r333
  %r352 = call ptr @bs_int_to_str(i64 %r351)
  %r353 = call ptr @bs_str_concat(ptr @.str_1, ptr %r352)
  %r354 = call ptr @bs_str_concat(ptr %r353, ptr @.str_86)
  %r355 = load ptr, ptr %r319
  %r356 = call ptr @bs_str_concat(ptr %r354, ptr %r355)
  %r357 = call ptr @bs_str_concat(ptr %r356, ptr @.str_30)
  %r358 = load i64, ptr %r328
  %r359 = call ptr @bs_int_to_str(i64 %r358)
  %r360 = call ptr @bs_str_concat(ptr %r357, ptr %r359)
  %r361 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r350, ptr %r360)
  store ptr %r361, ptr %r9
  %r362 = load i64, ptr %r333
  %r363 = call ptr @bs_int_to_str(i64 %r362)
  %r364 = call ptr @bs_str_concat(ptr @.str_36, ptr %r363)
  store ptr %r364, ptr %r270
  %r365 = load ptr, ptr %r319
  call void @bs_inc_rc(ptr %r365)
  store ptr %r365, ptr %r242
  %r366 = load ptr, ptr %r316
  call void @bs_inc_rc(ptr %r366)
  store ptr %r366, ptr %r261
  %r367 = load i64, ptr %r284
  %r368 = add i64 %r367, 1
  store i64 %r368, ptr %r284
  %r369 = load ptr, ptr %r319
  call void @bs_dec_rc(ptr %r369)
  %r370 = load ptr, ptr %r316
  call void @bs_dec_rc(ptr %r370)
  %r371 = load ptr, ptr %r296
  call void @bs_dec_rc(ptr %r371)
  br label %w_c_58
w_e_60:
  %r372 = load ptr, ptr %r270
  store ptr %r372, ptr %r373
  call void @bs_inc_rc(ptr %r372)
  %r374 = load ptr, ptr %r242
  %r375 = call i8 @bs_str_eq(ptr %r374, ptr @.str_37)
  %r376 = icmp ne i8 %r375, 0
  store i64 0, ptr %r377
  br i1 %r376, label %if_t_61, label %if_e_62
if_t_61:
  %r378 = load ptr, ptr %r9
  %r379 = getelementptr inbounds i8, ptr %r378, i64 16
  %r380 = load i64, ptr %r379
  %r381 = add i64 %r380, 1
  store i64 %r381, ptr %r382
  %r383 = load i64, ptr %r382
  %r384 = call ptr @bs_int_to_str(i64 %r383)
  %r385 = call ptr @bs_str_concat(ptr @.str_36, ptr %r384)
  store ptr %r385, ptr %r373
  %r386 = load ptr, ptr %r9
  %r387 = call ptr @bs_record_reuse(ptr %r386, i64 21)
  %r388 = load i64, ptr %r382
  %r389 = getelementptr inbounds i8, ptr %r387, i64 16
  store i64 %r388, ptr %r389
  %r390 = load ptr, ptr %r373
  %r391 = call ptr @bs_str_concat(ptr @.str_70, ptr %r390)
  %r392 = call ptr @bs_str_concat(ptr %r391, ptr @.str_87)
  %r393 = load ptr, ptr %r270
  %r394 = call ptr @bs_str_concat(ptr %r392, ptr %r393)
  %r395 = call ptr @bs_str_concat(ptr %r394, ptr @.str_12)
  %r396 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r387, ptr %r395)
  store ptr %r396, ptr %r9
  store i64 0, ptr %r377
  br label %if_x_63
if_e_62:
  %r397 = load ptr, ptr %r242
  %r398 = call i8 @bs_str_eq(ptr %r397, ptr @.str_48)
  %r399 = icmp ne i8 %r398, 0
  store i64 0, ptr %r400
  br i1 %r399, label %if_t_64, label %if_e_65
if_t_64:
  %r401 = load ptr, ptr %r9
  %r402 = getelementptr inbounds i8, ptr %r401, i64 16
  %r403 = load i64, ptr %r402
  %r404 = add i64 %r403, 1
  store i64 %r404, ptr %r405
  %r406 = load ptr, ptr %r9
  %r407 = getelementptr inbounds i8, ptr %r406, i64 16
  %r408 = load i64, ptr %r407
  %r409 = add i64 %r408, 2
  store i64 %r409, ptr %r410
  %r411 = load i64, ptr %r410
  %r412 = call ptr @bs_int_to_str(i64 %r411)
  %r413 = call ptr @bs_str_concat(ptr @.str_36, ptr %r412)
  store ptr %r413, ptr %r373
  %r414 = load ptr, ptr %r9
  %r415 = call ptr @bs_record_reuse(ptr %r414, i64 21)
  %r416 = load i64, ptr %r410
  %r417 = getelementptr inbounds i8, ptr %r415, i64 16
  store i64 %r416, ptr %r417
  call void @bs_inc_rc(ptr %r415)
  store ptr %r415, ptr %r9
  %r418 = load ptr, ptr %r9
  %r419 = load i64, ptr %r405
  %r420 = call ptr @bs_int_to_str(i64 %r419)
  %r421 = call ptr @bs_str_concat(ptr @.str_1, ptr %r420)
  %r422 = call ptr @bs_str_concat(ptr %r421, ptr @.str_71)
  %r423 = load ptr, ptr %r270
  %r424 = call ptr @bs_str_concat(ptr %r422, ptr %r423)
  %r425 = call ptr @bs_str_concat(ptr %r424, ptr @.str_88)
  %r426 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r418, ptr %r425)
  store ptr %r426, ptr %r9
  %r427 = load ptr, ptr %r9
  %r428 = load ptr, ptr %r373
  %r429 = call ptr @bs_str_concat(ptr @.str_70, ptr %r428)
  %r430 = call ptr @bs_str_concat(ptr %r429, ptr @.str_89)
  %r431 = load i64, ptr %r405
  %r432 = call ptr @bs_int_to_str(i64 %r431)
  %r433 = call ptr @bs_str_concat(ptr %r430, ptr %r432)
  %r434 = call ptr @bs_str_concat(ptr %r433, ptr @.str_12)
  %r435 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r427, ptr %r434)
  store ptr %r435, ptr %r9
  store i64 0, ptr %r400
  br label %if_x_66
if_e_65:
  %r436 = load ptr, ptr %r242
  %r437 = call i8 @bs_str_eq(ptr %r436, ptr @.str_75)
  %r438 = icmp ne i8 %r437, 0
  store i64 0, ptr %r439
  br i1 %r438, label %if_t_67, label %if_e_68
if_t_67:
  %r440 = load ptr, ptr %r9
  %r441 = getelementptr inbounds i8, ptr %r440, i64 16
  %r442 = load i64, ptr %r441
  %r443 = add i64 %r442, 1
  store i64 %r443, ptr %r444
  %r445 = load i64, ptr %r444
  %r446 = call ptr @bs_int_to_str(i64 %r445)
  %r447 = call ptr @bs_str_concat(ptr @.str_36, ptr %r446)
  store ptr %r447, ptr %r373
  %r448 = load ptr, ptr %r9
  %r449 = call ptr @bs_record_reuse(ptr %r448, i64 21)
  %r450 = load i64, ptr %r444
  %r451 = getelementptr inbounds i8, ptr %r449, i64 16
  store i64 %r450, ptr %r451
  %r452 = load ptr, ptr %r373
  %r453 = call ptr @bs_str_concat(ptr @.str_70, ptr %r452)
  %r454 = call ptr @bs_str_concat(ptr %r453, ptr @.str_90)
  %r455 = load ptr, ptr %r270
  %r456 = call ptr @bs_str_concat(ptr %r454, ptr %r455)
  %r457 = call ptr @bs_str_concat(ptr %r456, ptr @.str_12)
  %r458 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r449, ptr %r457)
  store ptr %r458, ptr %r9
  store i64 0, ptr %r439
  br label %if_x_69
if_e_68:
  br label %if_x_69
if_x_69:
  %r459 = load i64, ptr %r439
  store i64 %r459, ptr %r400
  br label %if_x_66
if_x_66:
  %r460 = load i64, ptr %r400
  store i64 %r460, ptr %r377
  br label %if_x_63
if_x_63:
  %r461 = load i64, ptr %r377
  %r462 = load ptr, ptr %r9
  %r463 = load ptr, ptr %r10
  %r464 = load ptr, ptr %r373
  %r465 = call ptr @bs_fn_core_llvm_ir_bs_concat_str_part(ptr %r462, ptr %r463, ptr %r464)
  store ptr %r465, ptr %r466
  %r467 = load ptr, ptr %r466
  %r468 = getelementptr inbounds i8, ptr %r467, i64 16
  %r469 = load ptr, ptr %r468
  call void @bs_inc_rc(ptr %r469)
  store ptr %r469, ptr %r9
  %r470 = load ptr, ptr %r466
  %r471 = getelementptr inbounds i8, ptr %r470, i64 24
  %r472 = load ptr, ptr %r471
  call void @bs_inc_rc(ptr %r472)
  store ptr %r472, ptr %r10
  %r473 = load i64, ptr %r27
  %r474 = add i64 %r473, 1
  store i64 %r474, ptr %r13
  br label %w_c_1
if_e_44:
  br label %if_x_45
if_x_45:
  %r475 = load i64, ptr %r174
  %r476 = load ptr, ptr %r111
  call void @bs_dec_rc(ptr %r476)
  store i64 %r475, ptr %r92
  br label %if_x_23
if_e_22:
  br label %if_x_23
if_x_23:
  %r477 = load i64, ptr %r92
  %r480 = load ptr, ptr %r70
  %r481 = getelementptr inbounds i8, ptr %r480, i64 12
  %r482 = load i32, ptr %r481
  %r483 = zext i32 %r482 to i64
  %r484 = icmp sgt i64 %r483, 0
  store i1 %r484, ptr %r479
  br i1 %r484, label %sc_rhs_70, label %sc_end_71
sc_rhs_70:
  %r485 = load ptr, ptr %r70
  %r486 = add i64 0, 16
  %r487 = getelementptr inbounds i8, ptr %r485, i64 %r486
  %r488 = load i8, ptr %r487
  %r489 = zext i8 %r488 to i64
  %r490 = icmp ne i64 %r489, 34
  store i1 %r490, ptr %r479
  br label %sc_end_71
sc_end_71:
  %r491 = load i1, ptr %r479
  store i1 %r491, ptr %r478
  br i1 %r491, label %sc_rhs_72, label %sc_end_73
sc_rhs_72:
  %r492 = load ptr, ptr %r70
  %r493 = call i8 @bs_str_contains(ptr %r492, ptr @.str_10)
  %r494 = icmp ne i8 %r493, 0
  %r496 = xor i1 %r494, true
  store i1 %r496, ptr %r478
  br label %sc_end_73
sc_end_73:
  %r497 = load i1, ptr %r478
  store i64 0, ptr %r498
  br i1 %r497, label %if_t_74, label %if_e_75
if_t_74:
  store i64 0, ptr %r499
  br label %w_c_77
w_c_77:
  %r500 = load i64, ptr %r499
  %r501 = load ptr, ptr %r70
  %r502 = getelementptr inbounds i8, ptr %r501, i64 12
  %r503 = load i32, ptr %r502
  %r504 = zext i32 %r503 to i64
  %r505 = icmp slt i64 %r500, %r504
  br i1 %r505, label %w_b_78, label %w_e_79
w_b_78:
  %r506 = load ptr, ptr %r70
  %r507 = load i64, ptr %r499
  %r508 = add i64 %r507, 16
  %r509 = getelementptr inbounds i8, ptr %r506, i64 %r508
  %r510 = load i8, ptr %r509
  %r511 = zext i8 %r510 to i64
  store i64 %r511, ptr %r512
  %r517 = load i64, ptr %r512
  %r518 = icmp sge i64 %r517, 65
  store i1 %r518, ptr %r516
  br i1 %r518, label %sc_rhs_80, label %sc_end_81
sc_rhs_80:
  %r519 = load i64, ptr %r512
  %r520 = icmp sle i64 %r519, 90
  store i1 %r520, ptr %r516
  br label %sc_end_81
sc_end_81:
  %r521 = load i1, ptr %r516
  store i1 %r521, ptr %r515
  br i1 %r521, label %sc_end_83, label %sc_rhs_82
sc_rhs_82:
  %r523 = load i64, ptr %r512
  %r524 = icmp sge i64 %r523, 97
  store i1 %r524, ptr %r522
  br i1 %r524, label %sc_rhs_84, label %sc_end_85
sc_rhs_84:
  %r525 = load i64, ptr %r512
  %r526 = icmp sle i64 %r525, 122
  store i1 %r526, ptr %r522
  br label %sc_end_85
sc_end_85:
  %r527 = load i1, ptr %r522
  store i1 %r527, ptr %r515
  br label %sc_end_83
sc_end_83:
  %r528 = load i1, ptr %r515
  store i1 %r528, ptr %r514
  br i1 %r528, label %sc_end_87, label %sc_rhs_86
sc_rhs_86:
  %r530 = load i64, ptr %r512
  %r531 = icmp sge i64 %r530, 48
  store i1 %r531, ptr %r529
  br i1 %r531, label %sc_rhs_88, label %sc_end_89
sc_rhs_88:
  %r532 = load i64, ptr %r512
  %r533 = icmp sle i64 %r532, 57
  store i1 %r533, ptr %r529
  br label %sc_end_89
sc_end_89:
  %r534 = load i1, ptr %r529
  store i1 %r534, ptr %r514
  br label %sc_end_87
sc_end_87:
  %r535 = load i1, ptr %r514
  store i1 %r535, ptr %r513
  br i1 %r535, label %sc_end_91, label %sc_rhs_90
sc_rhs_90:
  %r536 = load i64, ptr %r512
  %r537 = icmp eq i64 %r536, 95
  store i1 %r537, ptr %r513
  br label %sc_end_91
sc_end_91:
  %r538 = load i1, ptr %r513
  store i64 0, ptr %r539
  br i1 %r538, label %if_t_92, label %if_e_93
if_t_92:
  %r540 = load i64, ptr %r499
  %r541 = add i64 %r540, 1
  store i64 %r541, ptr %r499
  store i64 0, ptr %r539
  br label %if_x_94
if_e_93:
  br label %w_e_79
if_x_94:
  %r542 = load i64, ptr %r539
  br label %w_c_77
w_e_79:
  %r543 = load ptr, ptr %r70
  %r544 = load i64, ptr %r499
  %r545 = call ptr @bs_str_slice(ptr %r543, i64 0, i64 %r544)
  store ptr %r545, ptr %r546
  %r557 = load ptr, ptr %r546
  %r558 = call i8 @bs_str_eq(ptr %r557, ptr @.str_91)
  %r559 = icmp ne i8 %r558, 0
  store i1 %r559, ptr %r556
  br i1 %r559, label %sc_end_96, label %sc_rhs_95
sc_rhs_95:
  %r560 = load ptr, ptr %r546
  %r561 = call i8 @bs_str_eq(ptr %r560, ptr @.str_92)
  %r562 = icmp ne i8 %r561, 0
  store i1 %r562, ptr %r556
  br label %sc_end_96
sc_end_96:
  %r563 = load i1, ptr %r556
  store i1 %r563, ptr %r555
  br i1 %r563, label %sc_end_98, label %sc_rhs_97
sc_rhs_97:
  %r564 = load ptr, ptr %r546
  %r565 = call i8 @bs_str_eq(ptr %r564, ptr @.str_93)
  %r566 = icmp ne i8 %r565, 0
  store i1 %r566, ptr %r555
  br label %sc_end_98
sc_end_98:
  %r567 = load i1, ptr %r555
  store i1 %r567, ptr %r554
  br i1 %r567, label %sc_end_100, label %sc_rhs_99
sc_rhs_99:
  %r568 = load ptr, ptr %r546
  %r569 = call i8 @bs_str_eq(ptr %r568, ptr @.str_94)
  %r570 = icmp ne i8 %r569, 0
  store i1 %r570, ptr %r554
  br label %sc_end_100
sc_end_100:
  %r571 = load i1, ptr %r554
  store i1 %r571, ptr %r553
  br i1 %r571, label %sc_end_102, label %sc_rhs_101
sc_rhs_101:
  %r572 = load ptr, ptr %r546
  %r573 = call i8 @bs_str_eq(ptr %r572, ptr @.str_95)
  %r574 = icmp ne i8 %r573, 0
  store i1 %r574, ptr %r553
  br label %sc_end_102
sc_end_102:
  %r575 = load i1, ptr %r553
  store i1 %r575, ptr %r552
  br i1 %r575, label %sc_end_104, label %sc_rhs_103
sc_rhs_103:
  %r576 = load ptr, ptr %r546
  %r577 = call i8 @bs_str_eq(ptr %r576, ptr @.str_96)
  %r578 = icmp ne i8 %r577, 0
  store i1 %r578, ptr %r552
  br label %sc_end_104
sc_end_104:
  %r579 = load i1, ptr %r552
  store i1 %r579, ptr %r551
  br i1 %r579, label %sc_end_106, label %sc_rhs_105
sc_rhs_105:
  %r580 = load ptr, ptr %r546
  %r581 = call i8 @bs_str_eq(ptr %r580, ptr @.str_97)
  %r582 = icmp ne i8 %r581, 0
  store i1 %r582, ptr %r551
  br label %sc_end_106
sc_end_106:
  %r583 = load i1, ptr %r551
  store i1 %r583, ptr %r550
  br i1 %r583, label %sc_end_108, label %sc_rhs_107
sc_rhs_107:
  %r584 = load ptr, ptr %r546
  %r585 = call i8 @bs_str_eq(ptr %r584, ptr @.str_98)
  %r586 = icmp ne i8 %r585, 0
  store i1 %r586, ptr %r550
  br label %sc_end_108
sc_end_108:
  %r587 = load i1, ptr %r550
  store i1 %r587, ptr %r549
  br i1 %r587, label %sc_end_110, label %sc_rhs_109
sc_rhs_109:
  %r588 = load ptr, ptr %r546
  %r589 = call i8 @bs_str_eq(ptr %r588, ptr @.str_99)
  %r590 = icmp ne i8 %r589, 0
  store i1 %r590, ptr %r549
  br label %sc_end_110
sc_end_110:
  %r591 = load i1, ptr %r549
  store i1 %r591, ptr %r548
  br i1 %r591, label %sc_end_112, label %sc_rhs_111
sc_rhs_111:
  %r592 = load ptr, ptr %r546
  %r593 = call i8 @bs_str_eq(ptr %r592, ptr @.str_100)
  %r594 = icmp ne i8 %r593, 0
  store i1 %r594, ptr %r548
  br label %sc_end_112
sc_end_112:
  %r595 = load i1, ptr %r548
  store i1 %r595, ptr %r547
  br i1 %r595, label %sc_end_114, label %sc_rhs_113
sc_rhs_113:
  %r596 = load ptr, ptr %r546
  %r597 = call i8 @bs_str_eq(ptr %r596, ptr @.str_101)
  %r598 = icmp ne i8 %r597, 0
  store i1 %r598, ptr %r547
  br label %sc_end_114
sc_end_114:
  %r599 = load i1, ptr %r547
  store i1 %r599, ptr %r600
  %r602 = load ptr, ptr %r546
  %r603 = call i8 @bs_str_eq(ptr %r602, ptr @.str_3)
  %r604 = icmp eq i8 %r603, 0
  store i1 %r604, ptr %r601
  br i1 %r604, label %sc_rhs_115, label %sc_end_116
sc_rhs_115:
  %r607 = load ptr, ptr %r9
  %r608 = getelementptr inbounds i8, ptr %r607, i64 64
  %r609 = load ptr, ptr %r608
  %r610 = load ptr, ptr %r546
  %r611 = call i8 @bs_map_has(ptr %r609, ptr %r610)
  %r612 = icmp ne i8 %r611, 0
  store i1 %r612, ptr %r606
  br i1 %r612, label %sc_end_118, label %sc_rhs_117
sc_rhs_117:
  %r613 = load ptr, ptr %r9
  %r614 = getelementptr inbounds i8, ptr %r613, i64 160
  %r615 = load ptr, ptr %r614
  %r616 = load ptr, ptr %r546
  %r617 = call i8 @bs_map_has(ptr %r615, ptr %r616)
  %r618 = icmp ne i8 %r617, 0
  store i1 %r618, ptr %r606
  br label %sc_end_118
sc_end_118:
  %r619 = load i1, ptr %r606
  store i1 %r619, ptr %r605
  br i1 %r619, label %sc_end_120, label %sc_rhs_119
sc_rhs_119:
  %r620 = load i1, ptr %r600
  store i1 %r620, ptr %r605
  br label %sc_end_120
sc_end_120:
  %r621 = load i1, ptr %r605
  store i1 %r621, ptr %r601
  br label %sc_end_116
sc_end_116:
  %r622 = load i1, ptr %r601
  store i64 0, ptr %r623
  br i1 %r622, label %if_t_121, label %if_e_122
if_t_121:
  %r624 = load ptr, ptr %r70
  %r625 = call ptr @bs_str_concat(ptr @.str_103, ptr %r624)
  %r626 = call ptr @bs_str_concat(ptr %r625, ptr @.str_104)
  %r627 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr @.str_102, ptr %r626)
  store ptr %r627, ptr %r628
  %r630 = load ptr, ptr %r628
  %r631 = getelementptr inbounds i8, ptr %r630, i64 64
  %r632 = load ptr, ptr %r631
  %r633 = getelementptr inbounds i8, ptr %r632, i64 12
  %r634 = load i32, ptr %r633
  %r635 = zext i32 %r634 to i64
  %r636 = icmp sgt i64 %r635, 0
  store i1 %r636, ptr %r629
  br i1 %r636, label %sc_rhs_124, label %sc_end_125
sc_rhs_124:
  %r637 = load ptr, ptr %r628
  %r638 = getelementptr inbounds i8, ptr %r637, i64 64
  %r639 = load ptr, ptr %r638
  %r640 = getelementptr inbounds i8, ptr %r639, i64 24
  %r641 = load ptr, ptr %r640
  %r642 = getelementptr inbounds i64, ptr %r641, i64 0
  %r643 = load i64, ptr %r642
  %r644 = inttoptr i64 %r643 to ptr
  %r645 = getelementptr inbounds i8, ptr %r644, i64 48
  %r646 = load ptr, ptr %r645
  %r647 = getelementptr inbounds i8, ptr %r646, i64 12
  %r648 = load i32, ptr %r647
  %r649 = zext i32 %r648 to i64
  %r650 = icmp sgt i64 %r649, 0
  store i1 %r650, ptr %r629
  br label %sc_end_125
sc_end_125:
  %r651 = load i1, ptr %r629
  store i64 0, ptr %r652
  br i1 %r651, label %if_t_126, label %if_e_127
if_t_126:
  %r653 = load ptr, ptr %r628
  %r654 = getelementptr inbounds i8, ptr %r653, i64 64
  %r655 = load ptr, ptr %r654
  %r656 = getelementptr inbounds i8, ptr %r655, i64 24
  %r657 = load ptr, ptr %r656
  %r658 = getelementptr inbounds i64, ptr %r657, i64 0
  %r659 = load i64, ptr %r658
  %r660 = inttoptr i64 %r659 to ptr
  %r661 = getelementptr inbounds i8, ptr %r660, i64 48
  %r662 = load ptr, ptr %r661
  %r663 = getelementptr inbounds i8, ptr %r662, i64 24
  %r664 = load ptr, ptr %r663
  %r665 = getelementptr inbounds i64, ptr %r664, i64 0
  %r666 = load i64, ptr %r665
  %r667 = inttoptr i64 %r666 to ptr
  store i64 0, ptr %r668
  %r669 = getelementptr inbounds i8, ptr %r667, i64 16
  %r670 = load i64, ptr %r669
  %r671 = icmp eq i64 %r670, 37
  br i1 %r671, label %m_arm_130, label %m_next_131
m_arm_130:
  %r672 = getelementptr inbounds i8, ptr %r667, i64 24
  %r673 = load i64, ptr %r672
  %r675 = inttoptr i64 %r673 to ptr
  store ptr %r675, ptr %r674
  store i64 0, ptr %r676
  br i1 true, label %if_t_132, label %if_e_133
if_t_132:
  %r677 = load ptr, ptr %r12
  %r678 = getelementptr inbounds i8, ptr %r677, i64 12
  %r679 = load i32, ptr %r678
  %r680 = zext i32 %r679 to i64
  %r681 = icmp sgt i64 %r680, 0
  store i64 0, ptr %r682
  br i1 %r681, label %if_t_135, label %if_e_136
if_t_135:
  %r683 = load ptr, ptr %r9
  %r684 = load ptr, ptr %r12
  %r685 = call ptr @bs_list_join(ptr %r684, ptr @.str_3)
  %r686 = call ptr @bs_fn_core_llvm_ir_bs_intern_str(ptr %r683, ptr %r685)
  store ptr %r686, ptr %r687
  %r688 = load ptr, ptr %r687
  %r689 = getelementptr inbounds i8, ptr %r688, i64 16
  %r690 = load ptr, ptr %r689
  %r691 = load ptr, ptr %r10
  %r692 = load ptr, ptr %r687
  %r693 = getelementptr inbounds i8, ptr %r692, i64 24
  %r694 = load ptr, ptr %r693
  %r695 = call ptr @bs_fn_core_llvm_ir_bs_concat_str_part(ptr %r690, ptr %r691, ptr %r694)
  store ptr %r695, ptr %r696
  %r697 = load ptr, ptr %r696
  %r698 = getelementptr inbounds i8, ptr %r697, i64 16
  %r699 = load ptr, ptr %r698
  call void @bs_inc_rc(ptr %r699)
  store ptr %r699, ptr %r9
  %r700 = load ptr, ptr %r696
  %r701 = getelementptr inbounds i8, ptr %r700, i64 24
  %r702 = load ptr, ptr %r701
  call void @bs_inc_rc(ptr %r702)
  store ptr %r702, ptr %r10
  %r703 = call ptr @bs_list_alloc(i64 0)
  store ptr %r703, ptr %r12
  %r704 = load ptr, ptr %r696
  call void @bs_dec_rc(ptr %r704)
  %r705 = load ptr, ptr %r687
  call void @bs_dec_rc(ptr %r705)
  store i64 0, ptr %r682
  br label %if_x_137
if_e_136:
  br label %if_x_137
if_x_137:
  %r706 = load i64, ptr %r682
  %r707 = load ptr, ptr %r9
  %r708 = load ptr, ptr %r674
  %r709 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r707, ptr %r708)
  store ptr %r709, ptr %r710
  %r711 = load ptr, ptr %r710
  %r712 = getelementptr inbounds i8, ptr %r711, i64 16
  %r713 = load ptr, ptr %r712
  call void @bs_inc_rc(ptr %r713)
  store ptr %r713, ptr %r9
  %r714 = load ptr, ptr %r710
  %r715 = getelementptr inbounds i8, ptr %r714, i64 24
  %r716 = load ptr, ptr %r715
  store ptr %r716, ptr %r717
  call void @bs_inc_rc(ptr %r716)
  %r718 = load ptr, ptr %r710
  %r719 = getelementptr inbounds i8, ptr %r718, i64 32
  %r720 = load ptr, ptr %r719
  %r721 = call i8 @bs_str_eq(ptr %r720, ptr @.str_37)
  %r722 = icmp ne i8 %r721, 0
  store i64 0, ptr %r723
  br i1 %r722, label %if_t_138, label %if_e_139
if_t_138:
  %r724 = load ptr, ptr %r9
  %r725 = getelementptr inbounds i8, ptr %r724, i64 16
  %r726 = load i64, ptr %r725
  %r727 = add i64 %r726, 1
  store i64 %r727, ptr %r728
  %r729 = load i64, ptr %r728
  %r730 = call ptr @bs_int_to_str(i64 %r729)
  %r731 = call ptr @bs_str_concat(ptr @.str_36, ptr %r730)
  store ptr %r731, ptr %r717
  %r732 = load ptr, ptr %r9
  %r733 = call ptr @bs_record_reuse(ptr %r732, i64 21)
  %r734 = load i64, ptr %r728
  %r735 = getelementptr inbounds i8, ptr %r733, i64 16
  store i64 %r734, ptr %r735
  %r736 = load ptr, ptr %r717
  %r737 = call ptr @bs_str_concat(ptr @.str_70, ptr %r736)
  %r738 = call ptr @bs_str_concat(ptr %r737, ptr @.str_87)
  %r739 = load ptr, ptr %r710
  %r740 = getelementptr inbounds i8, ptr %r739, i64 24
  %r741 = load ptr, ptr %r740
  %r742 = call ptr @bs_str_concat(ptr %r738, ptr %r741)
  %r743 = call ptr @bs_str_concat(ptr %r742, ptr @.str_12)
  %r744 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r733, ptr %r743)
  store ptr %r744, ptr %r9
  store i64 0, ptr %r723
  br label %if_x_140
if_e_139:
  %r745 = load ptr, ptr %r710
  %r746 = getelementptr inbounds i8, ptr %r745, i64 32
  %r747 = load ptr, ptr %r746
  %r748 = call i8 @bs_str_eq(ptr %r747, ptr @.str_48)
  %r749 = icmp ne i8 %r748, 0
  store i64 0, ptr %r750
  br i1 %r749, label %if_t_141, label %if_e_142
if_t_141:
  %r751 = load ptr, ptr %r9
  %r752 = getelementptr inbounds i8, ptr %r751, i64 16
  %r753 = load i64, ptr %r752
  %r754 = add i64 %r753, 1
  store i64 %r754, ptr %r755
  %r756 = load ptr, ptr %r9
  %r757 = getelementptr inbounds i8, ptr %r756, i64 16
  %r758 = load i64, ptr %r757
  %r759 = add i64 %r758, 2
  store i64 %r759, ptr %r760
  %r761 = load i64, ptr %r760
  %r762 = call ptr @bs_int_to_str(i64 %r761)
  %r763 = call ptr @bs_str_concat(ptr @.str_36, ptr %r762)
  store ptr %r763, ptr %r717
  %r764 = load ptr, ptr %r9
  %r765 = call ptr @bs_record_reuse(ptr %r764, i64 21)
  %r766 = load i64, ptr %r760
  %r767 = getelementptr inbounds i8, ptr %r765, i64 16
  store i64 %r766, ptr %r767
  call void @bs_inc_rc(ptr %r765)
  store ptr %r765, ptr %r9
  %r768 = load ptr, ptr %r9
  %r769 = load i64, ptr %r755
  %r770 = call ptr @bs_int_to_str(i64 %r769)
  %r771 = call ptr @bs_str_concat(ptr @.str_1, ptr %r770)
  %r772 = call ptr @bs_str_concat(ptr %r771, ptr @.str_71)
  %r773 = load ptr, ptr %r710
  %r774 = getelementptr inbounds i8, ptr %r773, i64 24
  %r775 = load ptr, ptr %r774
  %r776 = call ptr @bs_str_concat(ptr %r772, ptr %r775)
  %r777 = call ptr @bs_str_concat(ptr %r776, ptr @.str_88)
  %r778 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r768, ptr %r777)
  store ptr %r778, ptr %r9
  %r779 = load ptr, ptr %r9
  %r780 = load ptr, ptr %r717
  %r781 = call ptr @bs_str_concat(ptr @.str_70, ptr %r780)
  %r782 = call ptr @bs_str_concat(ptr %r781, ptr @.str_89)
  %r783 = load i64, ptr %r755
  %r784 = call ptr @bs_int_to_str(i64 %r783)
  %r785 = call ptr @bs_str_concat(ptr %r782, ptr %r784)
  %r786 = call ptr @bs_str_concat(ptr %r785, ptr @.str_12)
  %r787 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r779, ptr %r786)
  store ptr %r787, ptr %r9
  store i64 0, ptr %r750
  br label %if_x_143
if_e_142:
  %r788 = load ptr, ptr %r710
  %r789 = getelementptr inbounds i8, ptr %r788, i64 32
  %r790 = load ptr, ptr %r789
  %r791 = call i8 @bs_str_eq(ptr %r790, ptr @.str_75)
  %r792 = icmp ne i8 %r791, 0
  store i64 0, ptr %r793
  br i1 %r792, label %if_t_144, label %if_e_145
if_t_144:
  %r794 = load ptr, ptr %r9
  %r795 = getelementptr inbounds i8, ptr %r794, i64 16
  %r796 = load i64, ptr %r795
  %r797 = add i64 %r796, 1
  store i64 %r797, ptr %r798
  %r799 = load i64, ptr %r798
  %r800 = call ptr @bs_int_to_str(i64 %r799)
  %r801 = call ptr @bs_str_concat(ptr @.str_36, ptr %r800)
  store ptr %r801, ptr %r717
  %r802 = load ptr, ptr %r9
  %r803 = call ptr @bs_record_reuse(ptr %r802, i64 21)
  %r804 = load i64, ptr %r798
  %r805 = getelementptr inbounds i8, ptr %r803, i64 16
  store i64 %r804, ptr %r805
  %r806 = load ptr, ptr %r717
  %r807 = call ptr @bs_str_concat(ptr @.str_70, ptr %r806)
  %r808 = call ptr @bs_str_concat(ptr %r807, ptr @.str_90)
  %r809 = load ptr, ptr %r710
  %r810 = getelementptr inbounds i8, ptr %r809, i64 24
  %r811 = load ptr, ptr %r810
  %r812 = call ptr @bs_str_concat(ptr %r808, ptr %r811)
  %r813 = call ptr @bs_str_concat(ptr %r812, ptr @.str_12)
  %r814 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r803, ptr %r813)
  store ptr %r814, ptr %r9
  store i64 0, ptr %r793
  br label %if_x_146
if_e_145:
  br label %if_x_146
if_x_146:
  %r815 = load i64, ptr %r793
  store i64 %r815, ptr %r750
  br label %if_x_143
if_x_143:
  %r816 = load i64, ptr %r750
  store i64 %r816, ptr %r723
  br label %if_x_140
if_x_140:
  %r817 = load i64, ptr %r723
  %r818 = load ptr, ptr %r9
  %r819 = load ptr, ptr %r10
  %r820 = load ptr, ptr %r717
  %r821 = call ptr @bs_fn_core_llvm_ir_bs_concat_str_part(ptr %r818, ptr %r819, ptr %r820)
  store ptr %r821, ptr %r822
  %r823 = load ptr, ptr %r822
  %r824 = getelementptr inbounds i8, ptr %r823, i64 16
  %r825 = load ptr, ptr %r824
  call void @bs_inc_rc(ptr %r825)
  store ptr %r825, ptr %r9
  %r826 = load ptr, ptr %r822
  %r827 = getelementptr inbounds i8, ptr %r826, i64 24
  %r828 = load ptr, ptr %r827
  call void @bs_inc_rc(ptr %r828)
  store ptr %r828, ptr %r10
  %r829 = load i64, ptr %r27
  %r830 = add i64 %r829, 1
  store i64 %r830, ptr %r13
  br label %w_c_1
if_e_133:
  br label %if_x_134
if_x_134:
  %r831 = load i64, ptr %r676
  store i64 %r831, ptr %r668
  br label %m_end_129
m_next_131:
  store i64 0, ptr %r832
  br i1 true, label %if_t_147, label %if_e_148
if_t_147:
  store i64 0, ptr %r832
  br label %if_x_149
if_e_148:
  br label %if_x_149
if_x_149:
  %r833 = load i64, ptr %r832
  store i64 %r833, ptr %r668
  br label %m_end_129
m_end_129:
  %r834 = load i64, ptr %r668
  store i64 %r834, ptr %r652
  br label %if_x_128
if_e_127:
  br label %if_x_128
if_x_128:
  %r835 = load i64, ptr %r652
  %r836 = load ptr, ptr %r628
  call void @bs_dec_rc(ptr %r836)
  store i64 %r835, ptr %r623
  br label %if_x_123
if_e_122:
  br label %if_x_123
if_x_123:
  %r837 = load i64, ptr %r623
  %r838 = load ptr, ptr %r546
  call void @bs_dec_rc(ptr %r838)
  store i64 %r837, ptr %r498
  br label %if_x_76
if_e_75:
  br label %if_x_76
if_x_76:
  %r839 = load i64, ptr %r498
  %r840 = load ptr, ptr %r73
  call void @bs_dec_rc(ptr %r840)
  %r841 = load ptr, ptr %r70
  call void @bs_dec_rc(ptr %r841)
  store i64 %r839, ptr %r63
  br label %if_x_18
if_e_17:
  br label %if_x_18
if_x_18:
  %r842 = load i64, ptr %r63
  store i64 %r842, ptr %r24
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r843 = load i64, ptr %r24
  %r844 = load ptr, ptr %r12
  %r845 = load ptr, ptr %r2
  %r846 = load i64, ptr %r13
  %r847 = load i64, ptr %r13
  %r848 = add i64 %r847, 1
  %r849 = call ptr @bs_str_slice(ptr %r845, i64 %r846, i64 %r848)
  call void @bs_inc_rc(ptr %r849)
  %r850 = ptrtoint ptr %r849 to i64
  %r851 = call ptr @bs_list_push(ptr %r844, i64 %r850)
  store ptr %r851, ptr %r12
  %r852 = load i64, ptr %r13
  %r853 = add i64 %r852, 1
  store i64 %r853, ptr %r13
  br label %w_c_1
w_e_3:
  %r855 = load ptr, ptr %r12
  %r856 = getelementptr inbounds i8, ptr %r855, i64 12
  %r857 = load i32, ptr %r856
  %r858 = zext i32 %r857 to i64
  %r859 = icmp sgt i64 %r858, 0
  store i1 %r859, ptr %r854
  br i1 %r859, label %sc_end_151, label %sc_rhs_150
sc_rhs_150:
  %r860 = load ptr, ptr %r10
  %r861 = call i8 @bs_str_eq(ptr %r860, ptr @.str_3)
  %r862 = icmp ne i8 %r861, 0
  store i1 %r862, ptr %r854
  br label %sc_end_151
sc_end_151:
  %r863 = load i1, ptr %r854
  store i64 0, ptr %r864
  br i1 %r863, label %if_t_152, label %if_e_153
if_t_152:
  %r865 = load ptr, ptr %r9
  %r866 = load ptr, ptr %r12
  %r867 = call ptr @bs_list_join(ptr %r866, ptr @.str_3)
  %r868 = call ptr @bs_fn_core_llvm_ir_bs_intern_str(ptr %r865, ptr %r867)
  store ptr %r868, ptr %r869
  %r870 = load ptr, ptr %r869
  %r871 = getelementptr inbounds i8, ptr %r870, i64 16
  %r872 = load ptr, ptr %r871
  %r873 = load ptr, ptr %r10
  %r874 = load ptr, ptr %r869
  %r875 = getelementptr inbounds i8, ptr %r874, i64 24
  %r876 = load ptr, ptr %r875
  %r877 = call ptr @bs_fn_core_llvm_ir_bs_concat_str_part(ptr %r872, ptr %r873, ptr %r876)
  store ptr %r877, ptr %r878
  %r879 = load ptr, ptr %r878
  %r880 = getelementptr inbounds i8, ptr %r879, i64 16
  %r881 = load ptr, ptr %r880
  call void @bs_inc_rc(ptr %r881)
  store ptr %r881, ptr %r9
  %r882 = load ptr, ptr %r878
  %r883 = getelementptr inbounds i8, ptr %r882, i64 24
  %r884 = load ptr, ptr %r883
  call void @bs_inc_rc(ptr %r884)
  store ptr %r884, ptr %r10
  %r885 = load ptr, ptr %r878
  call void @bs_dec_rc(ptr %r885)
  %r886 = load ptr, ptr %r869
  call void @bs_dec_rc(ptr %r886)
  store i64 0, ptr %r864
  br label %if_x_154
if_e_153:
  br label %if_x_154
if_x_154:
  %r887 = load i64, ptr %r864
  %r888 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r889 = load ptr, ptr %r9
  call void @bs_inc_rc(ptr %r889)
  %r890 = getelementptr inbounds i8, ptr %r888, i64 16
  store ptr %r889, ptr %r890
  %r891 = load ptr, ptr %r10
  call void @bs_inc_rc(ptr %r891)
  %r892 = getelementptr inbounds i8, ptr %r888, i64 24
  store ptr %r891, ptr %r892
  call void @bs_inc_rc(ptr @.str_14)
  %r893 = getelementptr inbounds i8, ptr %r888, i64 32
  store ptr @.str_14, ptr %r893
  call void @bs_inc_rc(ptr @.str_60)
  %r894 = getelementptr inbounds i8, ptr %r888, i64 40
  store ptr @.str_60, ptr %r894
  %r895 = load ptr, ptr %r12
  %r896 = icmp ne ptr %r895, %r888
  br i1 %r896, label %arc_d_155, label %arc_s_156
arc_d_155:
  call void @bs_dec_rc(ptr %r895)
  br label %arc_s_156
arc_s_156:
  %r897 = load ptr, ptr %r9
  %r898 = icmp ne ptr %r897, %r888
  br i1 %r898, label %arc_d_157, label %arc_s_158
arc_d_157:
  call void @bs_dec_rc(ptr %r897)
  br label %arc_s_158
arc_s_158:
  ret ptr %r888
}

define ptr @bs_fn_core_llvm_ir_bs_emit_alloc_enum(ptr %arg_ctx, i64 %arg_tag, ptr %arg_args, ptr %arg_ename) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r9 = alloca i64
  %r12 = alloca i64
  %r16 = alloca i64
  %r19 = alloca i64
  %r21 = alloca ptr
  %r26 = alloca i64
  %r31 = alloca i64
  %r35 = alloca ptr
  %r71 = alloca i64
  %r84 = alloca ptr
  %r93 = alloca i64
  %r110 = alloca ptr
  %r117 = alloca i64
  %r122 = alloca i64
  store ptr %arg_ctx, ptr %r1
  store i64 %arg_tag, ptr %r2
  store ptr %arg_args, ptr %r3
  store ptr %arg_ename, ptr %r4
  %r5 = load ptr, ptr %r3
  %r6 = getelementptr inbounds i8, ptr %r5, i64 12
  %r7 = load i32, ptr %r6
  %r8 = zext i32 %r7 to i64
  store i64 %r8, ptr %r9
  %r10 = load i64, ptr %r9
  %r11 = icmp sgt i64 %r10, 1
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_1, label %if_e_2
if_t_1:
  %r13 = load i64, ptr %r9
  %r14 = add i64 1, %r13
  store i64 %r14, ptr %r12
  br label %if_x_3
if_e_2:
  store i64 2, ptr %r12
  br label %if_x_3
if_x_3:
  %r15 = load i64, ptr %r12
  store i64 %r15, ptr %r16
  %r17 = load i64, ptr %r16
  %r18 = mul i64 %r17, 8
  store i64 %r18, ptr %r19
  %r20 = load ptr, ptr %r1
  store ptr %r20, ptr %r21
  call void @bs_inc_rc(ptr %r20)
  %r22 = load ptr, ptr %r21
  %r23 = getelementptr inbounds i8, ptr %r22, i64 16
  %r24 = load i64, ptr %r23
  %r25 = add i64 %r24, 1
  store i64 %r25, ptr %r26
  %r27 = load ptr, ptr %r21
  %r28 = getelementptr inbounds i8, ptr %r27, i64 16
  %r29 = load i64, ptr %r28
  %r30 = add i64 %r29, 2
  store i64 %r30, ptr %r31
  %r32 = load i64, ptr %r26
  %r33 = call ptr @bs_int_to_str(i64 %r32)
  %r34 = call ptr @bs_str_concat(ptr @.str_36, ptr %r33)
  store ptr %r34, ptr %r35
  %r36 = load ptr, ptr %r21
  %r37 = call ptr @bs_record_reuse(ptr %r36, i64 21)
  %r38 = load i64, ptr %r31
  %r39 = getelementptr inbounds i8, ptr %r37, i64 16
  store i64 %r38, ptr %r39
  call void @bs_inc_rc(ptr %r37)
  store ptr %r37, ptr %r21
  %r40 = load ptr, ptr %r21
  %r41 = load ptr, ptr %r35
  %r42 = call ptr @bs_str_concat(ptr @.str_70, ptr %r41)
  %r43 = call ptr @bs_str_concat(ptr %r42, ptr @.str_105)
  %r44 = load i64, ptr %r2
  %r45 = call ptr @bs_int_to_str(i64 %r44)
  %r46 = call ptr @bs_str_concat(ptr %r43, ptr %r45)
  %r47 = call ptr @bs_str_concat(ptr %r46, ptr @.str_47)
  %r48 = load i64, ptr %r19
  %r49 = call ptr @bs_int_to_str(i64 %r48)
  %r50 = call ptr @bs_str_concat(ptr %r47, ptr %r49)
  %r51 = call ptr @bs_str_concat(ptr %r50, ptr @.str_12)
  %r52 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r40, ptr %r51)
  store ptr %r52, ptr %r21
  %r53 = load ptr, ptr %r21
  %r54 = load i64, ptr %r31
  %r55 = call ptr @bs_int_to_str(i64 %r54)
  %r56 = call ptr @bs_str_concat(ptr @.str_1, ptr %r55)
  %r57 = call ptr @bs_str_concat(ptr %r56, ptr @.str_18)
  %r58 = load ptr, ptr %r35
  %r59 = call ptr @bs_str_concat(ptr %r57, ptr %r58)
  %r60 = call ptr @bs_str_concat(ptr %r59, ptr @.str_106)
  %r61 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r53, ptr %r60)
  store ptr %r61, ptr %r21
  %r62 = load ptr, ptr %r21
  %r63 = load i64, ptr %r2
  %r64 = call ptr @bs_int_to_str(i64 %r63)
  %r65 = call ptr @bs_str_concat(ptr @.str_107, ptr %r64)
  %r66 = call ptr @bs_str_concat(ptr %r65, ptr @.str_30)
  %r67 = load i64, ptr %r31
  %r68 = call ptr @bs_int_to_str(i64 %r67)
  %r69 = call ptr @bs_str_concat(ptr %r66, ptr %r68)
  %r70 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r62, ptr %r69)
  store ptr %r70, ptr %r21
  store i64 0, ptr %r71
  br label %w_c_4
w_c_4:
  %r72 = load i64, ptr %r71
  %r73 = load i64, ptr %r9
  %r74 = icmp slt i64 %r72, %r73
  br i1 %r74, label %w_b_5, label %w_e_6
w_b_5:
  %r75 = load ptr, ptr %r21
  %r76 = load ptr, ptr %r3
  %r77 = load i64, ptr %r71
  %r78 = getelementptr inbounds i8, ptr %r76, i64 24
  %r79 = load ptr, ptr %r78
  %r80 = getelementptr inbounds i64, ptr %r79, i64 %r77
  %r81 = load i64, ptr %r80
  %r82 = inttoptr i64 %r81 to ptr
  %r83 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r75, ptr %r82)
  store ptr %r83, ptr %r84
  %r85 = load ptr, ptr %r84
  %r86 = getelementptr inbounds i8, ptr %r85, i64 16
  %r87 = load ptr, ptr %r86
  call void @bs_inc_rc(ptr %r87)
  store ptr %r87, ptr %r21
  %r88 = load ptr, ptr %r84
  %r89 = getelementptr inbounds i8, ptr %r88, i64 32
  %r90 = load ptr, ptr %r89
  %r91 = call i8 @bs_str_eq(ptr %r90, ptr @.str_14)
  %r92 = icmp ne i8 %r91, 0
  store i64 0, ptr %r93
  br i1 %r92, label %if_t_7, label %if_e_8
if_t_7:
  %r94 = load ptr, ptr %r21
  %r95 = load ptr, ptr %r84
  %r96 = getelementptr inbounds i8, ptr %r95, i64 24
  %r97 = load ptr, ptr %r96
  %r98 = call ptr @bs_str_concat(ptr @.str_45, ptr %r97)
  %r99 = call ptr @bs_str_concat(ptr %r98, ptr @.str_12)
  %r100 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r94, ptr %r99)
  store ptr %r100, ptr %r21
  store i64 0, ptr %r93
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r101 = load i64, ptr %r93
  %r102 = load ptr, ptr %r21
  %r103 = load ptr, ptr %r84
  %r104 = getelementptr inbounds i8, ptr %r103, i64 24
  %r105 = load ptr, ptr %r104
  %r106 = load ptr, ptr %r84
  %r107 = getelementptr inbounds i8, ptr %r106, i64 32
  %r108 = load ptr, ptr %r107
  %r109 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r102, ptr %r105, ptr %r108, ptr @.str_37)
  store ptr %r109, ptr %r110
  %r111 = load ptr, ptr %r110
  %r112 = getelementptr inbounds i8, ptr %r111, i64 16
  %r113 = load ptr, ptr %r112
  call void @bs_inc_rc(ptr %r113)
  store ptr %r113, ptr %r21
  %r114 = load i64, ptr %r71
  %r115 = mul i64 %r114, 8
  %r116 = add i64 24, %r115
  store i64 %r116, ptr %r117
  %r118 = load ptr, ptr %r21
  %r119 = getelementptr inbounds i8, ptr %r118, i64 16
  %r120 = load i64, ptr %r119
  %r121 = add i64 %r120, 1
  store i64 %r121, ptr %r122
  %r123 = load ptr, ptr %r21
  %r124 = call ptr @bs_record_reuse(ptr %r123, i64 21)
  %r125 = load i64, ptr %r122
  %r126 = getelementptr inbounds i8, ptr %r124, i64 16
  store i64 %r125, ptr %r126
  %r127 = load i64, ptr %r122
  %r128 = call ptr @bs_int_to_str(i64 %r127)
  %r129 = call ptr @bs_str_concat(ptr @.str_1, ptr %r128)
  %r130 = call ptr @bs_str_concat(ptr %r129, ptr @.str_18)
  %r131 = load ptr, ptr %r35
  %r132 = call ptr @bs_str_concat(ptr %r130, ptr %r131)
  %r133 = call ptr @bs_str_concat(ptr %r132, ptr @.str_47)
  %r134 = load i64, ptr %r117
  %r135 = call ptr @bs_int_to_str(i64 %r134)
  %r136 = call ptr @bs_str_concat(ptr %r133, ptr %r135)
  %r137 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r124, ptr %r136)
  store ptr %r137, ptr %r21
  %r138 = load ptr, ptr %r21
  %r139 = load ptr, ptr %r110
  %r140 = getelementptr inbounds i8, ptr %r139, i64 24
  %r141 = load ptr, ptr %r140
  %r142 = call ptr @bs_str_concat(ptr @.str_107, ptr %r141)
  %r143 = call ptr @bs_str_concat(ptr %r142, ptr @.str_30)
  %r144 = load i64, ptr %r122
  %r145 = call ptr @bs_int_to_str(i64 %r144)
  %r146 = call ptr @bs_str_concat(ptr %r143, ptr %r145)
  %r147 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r138, ptr %r146)
  store ptr %r147, ptr %r21
  %r148 = load i64, ptr %r71
  %r149 = add i64 %r148, 1
  store i64 %r149, ptr %r71
  %r150 = load ptr, ptr %r110
  call void @bs_dec_rc(ptr %r150)
  %r151 = load ptr, ptr %r84
  call void @bs_dec_rc(ptr %r151)
  br label %w_c_4
w_e_6:
  %r152 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r153 = load ptr, ptr %r21
  call void @bs_inc_rc(ptr %r153)
  %r154 = getelementptr inbounds i8, ptr %r152, i64 16
  store ptr %r153, ptr %r154
  %r155 = load ptr, ptr %r35
  call void @bs_inc_rc(ptr %r155)
  %r156 = getelementptr inbounds i8, ptr %r152, i64 24
  store ptr %r155, ptr %r156
  call void @bs_inc_rc(ptr @.str_14)
  %r157 = getelementptr inbounds i8, ptr %r152, i64 32
  store ptr @.str_14, ptr %r157
  %r158 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r158)
  %r159 = getelementptr inbounds i8, ptr %r152, i64 40
  store ptr %r158, ptr %r159
  %r160 = load ptr, ptr %r21
  %r161 = icmp ne ptr %r160, %r152
  br i1 %r161, label %arc_d_10, label %arc_s_11
arc_d_10:
  call void @bs_dec_rc(ptr %r160)
  br label %arc_s_11
arc_s_11:
  ret ptr %r152
}

define ptr @bs_fn_core_llvm_ir_bs_emit_host_call(ptr %arg_ctx, ptr %arg_cap, ptr %arg_method, ptr %arg_args) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r7 = alloca i1
  %r15 = alloca i64
  %r24 = alloca ptr
  %r35 = alloca ptr
  %r59 = alloca i1
  %r67 = alloca i64
  %r76 = alloca ptr
  %r87 = alloca ptr
  %r94 = alloca i64
  %r128 = alloca i1
  %r136 = alloca i64
  %r141 = alloca i64
  %r164 = alloca i1
  %r172 = alloca i64
  %r177 = alloca i64
  %r200 = alloca i1
  %r208 = alloca i64
  %r213 = alloca i64
  %r236 = alloca i1
  %r240 = alloca i1
  %r249 = alloca i64
  %r258 = alloca ptr
  %r269 = alloca ptr
  %r273 = alloca i64
  %r278 = alloca ptr
  %r285 = alloca i64
  %r292 = alloca i64
  %r342 = alloca i1
  %r346 = alloca i1
  %r347 = alloca i1
  %r348 = alloca i1
  %r349 = alloca i1
  %r370 = alloca i64
  %r379 = alloca ptr
  %r390 = alloca ptr
  %r392 = alloca i64
  %r408 = alloca ptr
  %r410 = alloca i64
  %r423 = alloca ptr
  %r430 = alloca i64
  %r472 = alloca i1
  %r480 = alloca i64
  %r485 = alloca i64
  %r508 = alloca i1
  %r512 = alloca i1
  %r513 = alloca i1
  %r526 = alloca i64
  %r535 = alloca ptr
  %r546 = alloca ptr
  %r557 = alloca ptr
  %r568 = alloca ptr
  %r572 = alloca i64
  %r577 = alloca i64
  %r585 = alloca ptr
  %r592 = alloca i64
  %r640 = alloca i1
  %r648 = alloca i64
  %r657 = alloca ptr
  %r668 = alloca ptr
  %r679 = alloca ptr
  %r690 = alloca ptr
  %r697 = alloca i64
  %r740 = alloca i1
  %r744 = alloca i1
  %r753 = alloca i64
  %r762 = alloca ptr
  %r773 = alloca ptr
  %r777 = alloca i64
  %r782 = alloca ptr
  %r789 = alloca i64
  %r828 = alloca i1
  %r836 = alloca i64
  %r845 = alloca ptr
  %r856 = alloca ptr
  %r867 = alloca ptr
  %r878 = alloca ptr
  %r885 = alloca i64
  %r928 = alloca i1
  %r936 = alloca i64
  %r945 = alloca ptr
  %r956 = alloca ptr
  %r967 = alloca ptr
  %r978 = alloca ptr
  %r985 = alloca i64
  %r1028 = alloca i1
  %r1036 = alloca i64
  %r1045 = alloca ptr
  %r1056 = alloca ptr
  %r1080 = alloca i1
  %r1088 = alloca i64
  %r1097 = alloca ptr
  %r1108 = alloca ptr
  %r1119 = alloca ptr
  %r1130 = alloca ptr
  %r1137 = alloca i64
  %r1180 = alloca i1
  %r1188 = alloca i64
  %r1197 = alloca ptr
  %r1208 = alloca ptr
  %r1215 = alloca i64
  %r1249 = alloca i1
  %r1257 = alloca i64
  %r1266 = alloca ptr
  %r1277 = alloca ptr
  %r1284 = alloca i64
  %r1318 = alloca i1
  %r1326 = alloca i64
  %r1335 = alloca ptr
  %r1346 = alloca ptr
  %r1357 = alloca ptr
  %r1368 = alloca ptr
  %r1375 = alloca i64
  store ptr %arg_ctx, ptr %r1
  store ptr %arg_cap, ptr %r2
  store ptr %arg_method, ptr %r3
  store ptr %arg_args, ptr %r4
  %r5 = load ptr, ptr %r1
  store ptr %r5, ptr %r6
  call void @bs_inc_rc(ptr %r5)
  %r8 = load ptr, ptr %r2
  %r9 = call i8 @bs_str_eq(ptr %r8, ptr @.str_108)
  %r10 = icmp ne i8 %r9, 0
  store i1 %r10, ptr %r7
  br i1 %r10, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r11 = load ptr, ptr %r3
  %r12 = call i8 @bs_str_eq(ptr %r11, ptr @.str_109)
  %r13 = icmp ne i8 %r12, 0
  store i1 %r13, ptr %r7
  br label %sc_end_2
sc_end_2:
  %r14 = load i1, ptr %r7
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_3, label %if_e_4
if_t_3:
  %r16 = load ptr, ptr %r6
  %r17 = load ptr, ptr %r4
  %r18 = getelementptr inbounds i8, ptr %r17, i64 24
  %r19 = load ptr, ptr %r18
  %r20 = getelementptr inbounds i64, ptr %r19, i64 0
  %r21 = load i64, ptr %r20
  %r22 = inttoptr i64 %r21 to ptr
  %r23 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r16, ptr %r22)
  store ptr %r23, ptr %r24
  %r25 = load ptr, ptr %r24
  %r26 = getelementptr inbounds i8, ptr %r25, i64 16
  %r27 = load ptr, ptr %r26
  %r28 = load ptr, ptr %r24
  %r29 = getelementptr inbounds i8, ptr %r28, i64 24
  %r30 = load ptr, ptr %r29
  %r31 = load ptr, ptr %r24
  %r32 = getelementptr inbounds i8, ptr %r31, i64 32
  %r33 = load ptr, ptr %r32
  %r34 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r27, ptr %r30, ptr %r33, ptr @.str_14)
  store ptr %r34, ptr %r35
  %r36 = load ptr, ptr %r35
  %r37 = getelementptr inbounds i8, ptr %r36, i64 16
  %r38 = load ptr, ptr %r37
  %r39 = load ptr, ptr %r35
  %r40 = getelementptr inbounds i8, ptr %r39, i64 24
  %r41 = load ptr, ptr %r40
  %r42 = call ptr @bs_str_concat(ptr @.str_110, ptr %r41)
  %r43 = call ptr @bs_str_concat(ptr %r42, ptr @.str_12)
  %r44 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r38, ptr %r43)
  store ptr %r44, ptr %r6
  %r45 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r46 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r46)
  %r47 = getelementptr inbounds i8, ptr %r45, i64 16
  store ptr %r46, ptr %r47
  call void @bs_inc_rc(ptr @.str_111)
  %r48 = getelementptr inbounds i8, ptr %r45, i64 24
  store ptr @.str_111, ptr %r48
  call void @bs_inc_rc(ptr @.str_37)
  %r49 = getelementptr inbounds i8, ptr %r45, i64 32
  store ptr @.str_37, ptr %r49
  call void @bs_inc_rc(ptr @.str_112)
  %r50 = getelementptr inbounds i8, ptr %r45, i64 40
  store ptr @.str_112, ptr %r50
  %r51 = load ptr, ptr %r35
  %r52 = icmp ne ptr %r51, %r45
  br i1 %r52, label %arc_d_6, label %arc_s_7
arc_d_6:
  call void @bs_dec_rc(ptr %r51)
  br label %arc_s_7
arc_s_7:
  %r53 = load ptr, ptr %r24
  %r54 = icmp ne ptr %r53, %r45
  br i1 %r54, label %arc_d_8, label %arc_s_9
arc_d_8:
  call void @bs_dec_rc(ptr %r53)
  br label %arc_s_9
arc_s_9:
  %r55 = load ptr, ptr %r6
  %r56 = icmp ne ptr %r55, %r45
  br i1 %r56, label %arc_d_10, label %arc_s_11
arc_d_10:
  call void @bs_dec_rc(ptr %r55)
  br label %arc_s_11
arc_s_11:
  ret ptr %r45
if_e_4:
  br label %if_x_5
if_x_5:
  %r57 = load i64, ptr %r15
  %r58 = inttoptr i64 %r57 to ptr
  %r60 = load ptr, ptr %r2
  %r61 = call i8 @bs_str_eq(ptr %r60, ptr @.str_108)
  %r62 = icmp ne i8 %r61, 0
  store i1 %r62, ptr %r59
  br i1 %r62, label %sc_rhs_12, label %sc_end_13
sc_rhs_12:
  %r63 = load ptr, ptr %r3
  %r64 = call i8 @bs_str_eq(ptr %r63, ptr @.str_113)
  %r65 = icmp ne i8 %r64, 0
  store i1 %r65, ptr %r59
  br label %sc_end_13
sc_end_13:
  %r66 = load i1, ptr %r59
  store i64 0, ptr %r67
  br i1 %r66, label %if_t_14, label %if_e_15
if_t_14:
  %r68 = load ptr, ptr %r6
  %r69 = load ptr, ptr %r4
  %r70 = getelementptr inbounds i8, ptr %r69, i64 24
  %r71 = load ptr, ptr %r70
  %r72 = getelementptr inbounds i64, ptr %r71, i64 0
  %r73 = load i64, ptr %r72
  %r74 = inttoptr i64 %r73 to ptr
  %r75 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r68, ptr %r74)
  store ptr %r75, ptr %r76
  %r77 = load ptr, ptr %r76
  %r78 = getelementptr inbounds i8, ptr %r77, i64 16
  %r79 = load ptr, ptr %r78
  %r80 = load ptr, ptr %r76
  %r81 = getelementptr inbounds i8, ptr %r80, i64 24
  %r82 = load ptr, ptr %r81
  %r83 = load ptr, ptr %r76
  %r84 = getelementptr inbounds i8, ptr %r83, i64 32
  %r85 = load ptr, ptr %r84
  %r86 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r79, ptr %r82, ptr %r85, ptr @.str_37)
  store ptr %r86, ptr %r87
  %r88 = load ptr, ptr %r87
  %r89 = getelementptr inbounds i8, ptr %r88, i64 16
  %r90 = load ptr, ptr %r89
  %r91 = getelementptr inbounds i8, ptr %r90, i64 16
  %r92 = load i64, ptr %r91
  %r93 = add i64 %r92, 1
  store i64 %r93, ptr %r94
  %r95 = load ptr, ptr %r87
  %r96 = getelementptr inbounds i8, ptr %r95, i64 16
  %r97 = load ptr, ptr %r96
  %r98 = call ptr @bs_record_reuse(ptr %r97, i64 21)
  %r99 = load i64, ptr %r94
  %r100 = getelementptr inbounds i8, ptr %r98, i64 16
  store i64 %r99, ptr %r100
  %r101 = load i64, ptr %r94
  %r102 = call ptr @bs_int_to_str(i64 %r101)
  %r103 = call ptr @bs_str_concat(ptr @.str_1, ptr %r102)
  %r104 = call ptr @bs_str_concat(ptr %r103, ptr @.str_114)
  %r105 = load ptr, ptr %r87
  %r106 = getelementptr inbounds i8, ptr %r105, i64 24
  %r107 = load ptr, ptr %r106
  %r108 = call ptr @bs_str_concat(ptr %r104, ptr %r107)
  %r109 = call ptr @bs_str_concat(ptr %r108, ptr @.str_12)
  %r110 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r98, ptr %r109)
  store ptr %r110, ptr %r6
  %r111 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r112 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r112)
  %r113 = getelementptr inbounds i8, ptr %r111, i64 16
  store ptr %r112, ptr %r113
  %r114 = load i64, ptr %r94
  %r115 = call ptr @bs_int_to_str(i64 %r114)
  %r116 = call ptr @bs_str_concat(ptr @.str_36, ptr %r115)
  call void @bs_inc_rc(ptr %r116)
  %r117 = getelementptr inbounds i8, ptr %r111, i64 24
  store ptr %r116, ptr %r117
  call void @bs_inc_rc(ptr @.str_14)
  %r118 = getelementptr inbounds i8, ptr %r111, i64 32
  store ptr @.str_14, ptr %r118
  call void @bs_inc_rc(ptr @.str_115)
  %r119 = getelementptr inbounds i8, ptr %r111, i64 40
  store ptr @.str_115, ptr %r119
  %r120 = load ptr, ptr %r87
  %r121 = icmp ne ptr %r120, %r111
  br i1 %r121, label %arc_d_17, label %arc_s_18
arc_d_17:
  call void @bs_dec_rc(ptr %r120)
  br label %arc_s_18
arc_s_18:
  %r122 = load ptr, ptr %r76
  %r123 = icmp ne ptr %r122, %r111
  br i1 %r123, label %arc_d_19, label %arc_s_20
arc_d_19:
  call void @bs_dec_rc(ptr %r122)
  br label %arc_s_20
arc_s_20:
  %r124 = load ptr, ptr %r6
  %r125 = icmp ne ptr %r124, %r111
  br i1 %r125, label %arc_d_21, label %arc_s_22
arc_d_21:
  call void @bs_dec_rc(ptr %r124)
  br label %arc_s_22
arc_s_22:
  ret ptr %r111
if_e_15:
  br label %if_x_16
if_x_16:
  %r126 = load i64, ptr %r67
  %r127 = inttoptr i64 %r126 to ptr
  %r129 = load ptr, ptr %r2
  %r130 = call i8 @bs_str_eq(ptr %r129, ptr @.str_108)
  %r131 = icmp ne i8 %r130, 0
  store i1 %r131, ptr %r128
  br i1 %r131, label %sc_rhs_23, label %sc_end_24
sc_rhs_23:
  %r132 = load ptr, ptr %r3
  %r133 = call i8 @bs_str_eq(ptr %r132, ptr @.str_116)
  %r134 = icmp ne i8 %r133, 0
  store i1 %r134, ptr %r128
  br label %sc_end_24
sc_end_24:
  %r135 = load i1, ptr %r128
  store i64 0, ptr %r136
  br i1 %r135, label %if_t_25, label %if_e_26
if_t_25:
  %r137 = load ptr, ptr %r6
  %r138 = getelementptr inbounds i8, ptr %r137, i64 16
  %r139 = load i64, ptr %r138
  %r140 = add i64 %r139, 1
  store i64 %r140, ptr %r141
  %r142 = load ptr, ptr %r6
  %r143 = call ptr @bs_record_reuse(ptr %r142, i64 21)
  %r144 = load i64, ptr %r141
  %r145 = getelementptr inbounds i8, ptr %r143, i64 16
  store i64 %r144, ptr %r145
  %r146 = load i64, ptr %r141
  %r147 = call ptr @bs_int_to_str(i64 %r146)
  %r148 = call ptr @bs_str_concat(ptr @.str_1, ptr %r147)
  %r149 = call ptr @bs_str_concat(ptr %r148, ptr @.str_117)
  %r150 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r143, ptr %r149)
  store ptr %r150, ptr %r6
  %r151 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r152 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r152)
  %r153 = getelementptr inbounds i8, ptr %r151, i64 16
  store ptr %r152, ptr %r153
  %r154 = load i64, ptr %r141
  %r155 = call ptr @bs_int_to_str(i64 %r154)
  %r156 = call ptr @bs_str_concat(ptr @.str_36, ptr %r155)
  call void @bs_inc_rc(ptr %r156)
  %r157 = getelementptr inbounds i8, ptr %r151, i64 24
  store ptr %r156, ptr %r157
  call void @bs_inc_rc(ptr @.str_14)
  %r158 = getelementptr inbounds i8, ptr %r151, i64 32
  store ptr @.str_14, ptr %r158
  call void @bs_inc_rc(ptr @.str_118)
  %r159 = getelementptr inbounds i8, ptr %r151, i64 40
  store ptr @.str_118, ptr %r159
  %r160 = load ptr, ptr %r6
  %r161 = icmp ne ptr %r160, %r151
  br i1 %r161, label %arc_d_28, label %arc_s_29
arc_d_28:
  call void @bs_dec_rc(ptr %r160)
  br label %arc_s_29
arc_s_29:
  ret ptr %r151
if_e_26:
  br label %if_x_27
if_x_27:
  %r162 = load i64, ptr %r136
  %r163 = inttoptr i64 %r162 to ptr
  %r165 = load ptr, ptr %r2
  %r166 = call i8 @bs_str_eq(ptr %r165, ptr @.str_108)
  %r167 = icmp ne i8 %r166, 0
  store i1 %r167, ptr %r164
  br i1 %r167, label %sc_rhs_30, label %sc_end_31
sc_rhs_30:
  %r168 = load ptr, ptr %r3
  %r169 = call i8 @bs_str_eq(ptr %r168, ptr @.str_119)
  %r170 = icmp ne i8 %r169, 0
  store i1 %r170, ptr %r164
  br label %sc_end_31
sc_end_31:
  %r171 = load i1, ptr %r164
  store i64 0, ptr %r172
  br i1 %r171, label %if_t_32, label %if_e_33
if_t_32:
  %r173 = load ptr, ptr %r6
  %r174 = getelementptr inbounds i8, ptr %r173, i64 16
  %r175 = load i64, ptr %r174
  %r176 = add i64 %r175, 1
  store i64 %r176, ptr %r177
  %r178 = load ptr, ptr %r6
  %r179 = call ptr @bs_record_reuse(ptr %r178, i64 21)
  %r180 = load i64, ptr %r177
  %r181 = getelementptr inbounds i8, ptr %r179, i64 16
  store i64 %r180, ptr %r181
  %r182 = load i64, ptr %r177
  %r183 = call ptr @bs_int_to_str(i64 %r182)
  %r184 = call ptr @bs_str_concat(ptr @.str_1, ptr %r183)
  %r185 = call ptr @bs_str_concat(ptr %r184, ptr @.str_120)
  %r186 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r179, ptr %r185)
  store ptr %r186, ptr %r6
  %r187 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r188 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r188)
  %r189 = getelementptr inbounds i8, ptr %r187, i64 16
  store ptr %r188, ptr %r189
  %r190 = load i64, ptr %r177
  %r191 = call ptr @bs_int_to_str(i64 %r190)
  %r192 = call ptr @bs_str_concat(ptr @.str_36, ptr %r191)
  call void @bs_inc_rc(ptr %r192)
  %r193 = getelementptr inbounds i8, ptr %r187, i64 24
  store ptr %r192, ptr %r193
  call void @bs_inc_rc(ptr @.str_14)
  %r194 = getelementptr inbounds i8, ptr %r187, i64 32
  store ptr @.str_14, ptr %r194
  call void @bs_inc_rc(ptr @.str_60)
  %r195 = getelementptr inbounds i8, ptr %r187, i64 40
  store ptr @.str_60, ptr %r195
  %r196 = load ptr, ptr %r6
  %r197 = icmp ne ptr %r196, %r187
  br i1 %r197, label %arc_d_35, label %arc_s_36
arc_d_35:
  call void @bs_dec_rc(ptr %r196)
  br label %arc_s_36
arc_s_36:
  ret ptr %r187
if_e_33:
  br label %if_x_34
if_x_34:
  %r198 = load i64, ptr %r172
  %r199 = inttoptr i64 %r198 to ptr
  %r201 = load ptr, ptr %r2
  %r202 = call i8 @bs_str_eq(ptr %r201, ptr @.str_92)
  %r203 = icmp ne i8 %r202, 0
  store i1 %r203, ptr %r200
  br i1 %r203, label %sc_rhs_37, label %sc_end_38
sc_rhs_37:
  %r204 = load ptr, ptr %r3
  %r205 = call i8 @bs_str_eq(ptr %r204, ptr @.str_121)
  %r206 = icmp ne i8 %r205, 0
  store i1 %r206, ptr %r200
  br label %sc_end_38
sc_end_38:
  %r207 = load i1, ptr %r200
  store i64 0, ptr %r208
  br i1 %r207, label %if_t_39, label %if_e_40
if_t_39:
  %r209 = load ptr, ptr %r6
  %r210 = getelementptr inbounds i8, ptr %r209, i64 16
  %r211 = load i64, ptr %r210
  %r212 = add i64 %r211, 1
  store i64 %r212, ptr %r213
  %r214 = load ptr, ptr %r6
  %r215 = call ptr @bs_record_reuse(ptr %r214, i64 21)
  %r216 = load i64, ptr %r213
  %r217 = getelementptr inbounds i8, ptr %r215, i64 16
  store i64 %r216, ptr %r217
  %r218 = load i64, ptr %r213
  %r219 = call ptr @bs_int_to_str(i64 %r218)
  %r220 = call ptr @bs_str_concat(ptr @.str_1, ptr %r219)
  %r221 = call ptr @bs_str_concat(ptr %r220, ptr @.str_122)
  %r222 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r215, ptr %r221)
  store ptr %r222, ptr %r6
  %r223 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r224 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r224)
  %r225 = getelementptr inbounds i8, ptr %r223, i64 16
  store ptr %r224, ptr %r225
  %r226 = load i64, ptr %r213
  %r227 = call ptr @bs_int_to_str(i64 %r226)
  %r228 = call ptr @bs_str_concat(ptr @.str_36, ptr %r227)
  call void @bs_inc_rc(ptr %r228)
  %r229 = getelementptr inbounds i8, ptr %r223, i64 24
  store ptr %r228, ptr %r229
  call void @bs_inc_rc(ptr @.str_37)
  %r230 = getelementptr inbounds i8, ptr %r223, i64 32
  store ptr @.str_37, ptr %r230
  call void @bs_inc_rc(ptr @.str_57)
  %r231 = getelementptr inbounds i8, ptr %r223, i64 40
  store ptr @.str_57, ptr %r231
  %r232 = load ptr, ptr %r6
  %r233 = icmp ne ptr %r232, %r223
  br i1 %r233, label %arc_d_42, label %arc_s_43
arc_d_42:
  call void @bs_dec_rc(ptr %r232)
  br label %arc_s_43
arc_s_43:
  ret ptr %r223
if_e_40:
  br label %if_x_41
if_x_41:
  %r234 = load i64, ptr %r208
  %r235 = inttoptr i64 %r234 to ptr
  %r237 = load ptr, ptr %r2
  %r238 = call i8 @bs_str_eq(ptr %r237, ptr @.str_123)
  %r239 = icmp ne i8 %r238, 0
  store i1 %r239, ptr %r236
  br i1 %r239, label %sc_rhs_44, label %sc_end_45
sc_rhs_44:
  %r241 = load ptr, ptr %r3
  %r242 = call i8 @bs_str_eq(ptr %r241, ptr @.str_124)
  %r243 = icmp ne i8 %r242, 0
  store i1 %r243, ptr %r240
  br i1 %r243, label %sc_end_47, label %sc_rhs_46
sc_rhs_46:
  %r244 = load ptr, ptr %r3
  %r245 = call i8 @bs_str_eq(ptr %r244, ptr @.str_125)
  %r246 = icmp ne i8 %r245, 0
  store i1 %r246, ptr %r240
  br label %sc_end_47
sc_end_47:
  %r247 = load i1, ptr %r240
  store i1 %r247, ptr %r236
  br label %sc_end_45
sc_end_45:
  %r248 = load i1, ptr %r236
  store i64 0, ptr %r249
  br i1 %r248, label %if_t_48, label %if_e_49
if_t_48:
  %r250 = load ptr, ptr %r6
  %r251 = load ptr, ptr %r4
  %r252 = getelementptr inbounds i8, ptr %r251, i64 24
  %r253 = load ptr, ptr %r252
  %r254 = getelementptr inbounds i64, ptr %r253, i64 0
  %r255 = load i64, ptr %r254
  %r256 = inttoptr i64 %r255 to ptr
  %r257 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r250, ptr %r256)
  store ptr %r257, ptr %r258
  %r259 = load ptr, ptr %r258
  %r260 = getelementptr inbounds i8, ptr %r259, i64 16
  %r261 = load ptr, ptr %r260
  %r262 = load ptr, ptr %r258
  %r263 = getelementptr inbounds i8, ptr %r262, i64 24
  %r264 = load ptr, ptr %r263
  %r265 = load ptr, ptr %r258
  %r266 = getelementptr inbounds i8, ptr %r265, i64 32
  %r267 = load ptr, ptr %r266
  %r268 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r261, ptr %r264, ptr %r267, ptr @.str_14)
  store ptr %r268, ptr %r269
  %r270 = load ptr, ptr %r3
  %r271 = call i8 @bs_str_eq(ptr %r270, ptr @.str_124)
  %r272 = icmp ne i8 %r271, 0
  store i64 0, ptr %r273
  br i1 %r272, label %if_t_51, label %if_e_52
if_t_51:
  %r274 = ptrtoint ptr @.str_126 to i64
  store i64 %r274, ptr %r273
  br label %if_x_53
if_e_52:
  %r275 = ptrtoint ptr @.str_127 to i64
  store i64 %r275, ptr %r273
  br label %if_x_53
if_x_53:
  %r276 = load i64, ptr %r273
  %r277 = inttoptr i64 %r276 to ptr
  store ptr %r277, ptr %r278
  call void @bs_inc_rc(ptr %r277)
  %r279 = load ptr, ptr %r269
  %r280 = getelementptr inbounds i8, ptr %r279, i64 16
  %r281 = load ptr, ptr %r280
  %r282 = getelementptr inbounds i8, ptr %r281, i64 16
  %r283 = load i64, ptr %r282
  %r284 = add i64 %r283, 1
  store i64 %r284, ptr %r285
  %r286 = load ptr, ptr %r269
  %r287 = getelementptr inbounds i8, ptr %r286, i64 16
  %r288 = load ptr, ptr %r287
  %r289 = getelementptr inbounds i8, ptr %r288, i64 16
  %r290 = load i64, ptr %r289
  %r291 = add i64 %r290, 2
  store i64 %r291, ptr %r292
  %r293 = load ptr, ptr %r269
  %r294 = getelementptr inbounds i8, ptr %r293, i64 16
  %r295 = load ptr, ptr %r294
  %r296 = call ptr @bs_record_reuse(ptr %r295, i64 21)
  %r297 = load i64, ptr %r292
  %r298 = getelementptr inbounds i8, ptr %r296, i64 16
  store i64 %r297, ptr %r298
  call void @bs_inc_rc(ptr %r296)
  store ptr %r296, ptr %r6
  %r299 = load ptr, ptr %r6
  %r300 = load i64, ptr %r285
  %r301 = call ptr @bs_int_to_str(i64 %r300)
  %r302 = call ptr @bs_str_concat(ptr @.str_1, ptr %r301)
  %r303 = call ptr @bs_str_concat(ptr %r302, ptr @.str_128)
  %r304 = load ptr, ptr %r278
  %r305 = call ptr @bs_str_concat(ptr %r303, ptr %r304)
  %r306 = call ptr @bs_str_concat(ptr %r305, ptr @.str_129)
  %r307 = load ptr, ptr %r269
  %r308 = getelementptr inbounds i8, ptr %r307, i64 24
  %r309 = load ptr, ptr %r308
  %r310 = call ptr @bs_str_concat(ptr %r306, ptr %r309)
  %r311 = call ptr @bs_str_concat(ptr %r310, ptr @.str_12)
  %r312 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r299, ptr %r311)
  store ptr %r312, ptr %r6
  %r313 = load ptr, ptr %r6
  %r314 = load i64, ptr %r292
  %r315 = call ptr @bs_int_to_str(i64 %r314)
  %r316 = call ptr @bs_str_concat(ptr @.str_1, ptr %r315)
  %r317 = call ptr @bs_str_concat(ptr %r316, ptr @.str_130)
  %r318 = load i64, ptr %r285
  %r319 = call ptr @bs_int_to_str(i64 %r318)
  %r320 = call ptr @bs_str_concat(ptr %r317, ptr %r319)
  %r321 = call ptr @bs_str_concat(ptr %r320, ptr @.str_73)
  %r322 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r313, ptr %r321)
  store ptr %r322, ptr %r6
  %r323 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r324 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r324)
  %r325 = getelementptr inbounds i8, ptr %r323, i64 16
  store ptr %r324, ptr %r325
  %r326 = load i64, ptr %r292
  %r327 = call ptr @bs_int_to_str(i64 %r326)
  %r328 = call ptr @bs_str_concat(ptr @.str_36, ptr %r327)
  call void @bs_inc_rc(ptr %r328)
  %r329 = getelementptr inbounds i8, ptr %r323, i64 24
  store ptr %r328, ptr %r329
  call void @bs_inc_rc(ptr @.str_48)
  %r330 = getelementptr inbounds i8, ptr %r323, i64 32
  store ptr @.str_48, ptr %r330
  call void @bs_inc_rc(ptr @.str_74)
  %r331 = getelementptr inbounds i8, ptr %r323, i64 40
  store ptr @.str_74, ptr %r331
  %r332 = load ptr, ptr %r278
  %r333 = icmp ne ptr %r332, %r323
  br i1 %r333, label %arc_d_54, label %arc_s_55
arc_d_54:
  call void @bs_dec_rc(ptr %r332)
  br label %arc_s_55
arc_s_55:
  %r334 = load ptr, ptr %r269
  %r335 = icmp ne ptr %r334, %r323
  br i1 %r335, label %arc_d_56, label %arc_s_57
arc_d_56:
  call void @bs_dec_rc(ptr %r334)
  br label %arc_s_57
arc_s_57:
  %r336 = load ptr, ptr %r258
  %r337 = icmp ne ptr %r336, %r323
  br i1 %r337, label %arc_d_58, label %arc_s_59
arc_d_58:
  call void @bs_dec_rc(ptr %r336)
  br label %arc_s_59
arc_s_59:
  %r338 = load ptr, ptr %r6
  %r339 = icmp ne ptr %r338, %r323
  br i1 %r339, label %arc_d_60, label %arc_s_61
arc_d_60:
  call void @bs_dec_rc(ptr %r338)
  br label %arc_s_61
arc_s_61:
  ret ptr %r323
if_e_49:
  br label %if_x_50
if_x_50:
  %r340 = load i64, ptr %r249
  %r341 = inttoptr i64 %r340 to ptr
  %r343 = load ptr, ptr %r2
  %r344 = call i8 @bs_str_eq(ptr %r343, ptr @.str_123)
  %r345 = icmp ne i8 %r344, 0
  store i1 %r345, ptr %r342
  br i1 %r345, label %sc_rhs_62, label %sc_end_63
sc_rhs_62:
  %r350 = load ptr, ptr %r3
  %r351 = call i8 @bs_str_eq(ptr %r350, ptr @.str_131)
  %r352 = icmp ne i8 %r351, 0
  store i1 %r352, ptr %r349
  br i1 %r352, label %sc_end_65, label %sc_rhs_64
sc_rhs_64:
  %r353 = load ptr, ptr %r3
  %r354 = call i8 @bs_str_eq(ptr %r353, ptr @.str_132)
  %r355 = icmp ne i8 %r354, 0
  store i1 %r355, ptr %r349
  br label %sc_end_65
sc_end_65:
  %r356 = load i1, ptr %r349
  store i1 %r356, ptr %r348
  br i1 %r356, label %sc_end_67, label %sc_rhs_66
sc_rhs_66:
  %r357 = load ptr, ptr %r3
  %r358 = call i8 @bs_str_eq(ptr %r357, ptr @.str_133)
  %r359 = icmp ne i8 %r358, 0
  store i1 %r359, ptr %r348
  br label %sc_end_67
sc_end_67:
  %r360 = load i1, ptr %r348
  store i1 %r360, ptr %r347
  br i1 %r360, label %sc_end_69, label %sc_rhs_68
sc_rhs_68:
  %r361 = load ptr, ptr %r3
  %r362 = call i8 @bs_str_eq(ptr %r361, ptr @.str_134)
  %r363 = icmp ne i8 %r362, 0
  store i1 %r363, ptr %r347
  br label %sc_end_69
sc_end_69:
  %r364 = load i1, ptr %r347
  store i1 %r364, ptr %r346
  br i1 %r364, label %sc_end_71, label %sc_rhs_70
sc_rhs_70:
  %r365 = load ptr, ptr %r3
  %r366 = call i8 @bs_str_eq(ptr %r365, ptr @.str_135)
  %r367 = icmp ne i8 %r366, 0
  store i1 %r367, ptr %r346
  br label %sc_end_71
sc_end_71:
  %r368 = load i1, ptr %r346
  store i1 %r368, ptr %r342
  br label %sc_end_63
sc_end_63:
  %r369 = load i1, ptr %r342
  store i64 0, ptr %r370
  br i1 %r369, label %if_t_72, label %if_e_73
if_t_72:
  %r371 = load ptr, ptr %r6
  %r372 = load ptr, ptr %r4
  %r373 = getelementptr inbounds i8, ptr %r372, i64 24
  %r374 = load ptr, ptr %r373
  %r375 = getelementptr inbounds i64, ptr %r374, i64 0
  %r376 = load i64, ptr %r375
  %r377 = inttoptr i64 %r376 to ptr
  %r378 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r371, ptr %r377)
  store ptr %r378, ptr %r379
  %r380 = load ptr, ptr %r379
  %r381 = getelementptr inbounds i8, ptr %r380, i64 16
  %r382 = load ptr, ptr %r381
  %r383 = load ptr, ptr %r379
  %r384 = getelementptr inbounds i8, ptr %r383, i64 24
  %r385 = load ptr, ptr %r384
  %r386 = load ptr, ptr %r379
  %r387 = getelementptr inbounds i8, ptr %r386, i64 32
  %r388 = load ptr, ptr %r387
  %r389 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r382, ptr %r385, ptr %r388, ptr @.str_14)
  store ptr %r389, ptr %r390
  %r391 = load ptr, ptr %r3
  store i64 0, ptr %r392
  %r393 = call i8 @bs_str_eq(ptr %r391, ptr @.str_131)
  %r394 = icmp ne i8 %r393, 0
  br i1 %r394, label %m_arm_76, label %m_next_77
m_arm_76:
  %r395 = ptrtoint ptr @.str_136 to i64
  store i64 %r395, ptr %r392
  br label %m_end_75
m_next_77:
  %r396 = call i8 @bs_str_eq(ptr %r391, ptr @.str_132)
  %r397 = icmp ne i8 %r396, 0
  br i1 %r397, label %m_arm_78, label %m_next_79
m_arm_78:
  %r398 = ptrtoint ptr @.str_137 to i64
  store i64 %r398, ptr %r392
  br label %m_end_75
m_next_79:
  %r399 = call i8 @bs_str_eq(ptr %r391, ptr @.str_133)
  %r400 = icmp ne i8 %r399, 0
  br i1 %r400, label %m_arm_80, label %m_next_81
m_arm_80:
  %r401 = ptrtoint ptr @.str_138 to i64
  store i64 %r401, ptr %r392
  br label %m_end_75
m_next_81:
  %r402 = call i8 @bs_str_eq(ptr %r391, ptr @.str_134)
  %r403 = icmp ne i8 %r402, 0
  br i1 %r403, label %m_arm_82, label %m_next_83
m_arm_82:
  %r404 = ptrtoint ptr @.str_139 to i64
  store i64 %r404, ptr %r392
  br label %m_end_75
m_next_83:
  %r405 = ptrtoint ptr @.str_140 to i64
  store i64 %r405, ptr %r392
  br label %m_end_75
m_end_75:
  %r406 = load i64, ptr %r392
  %r407 = inttoptr i64 %r406 to ptr
  store ptr %r407, ptr %r408
  call void @bs_inc_rc(ptr %r407)
  %r409 = load ptr, ptr %r3
  store i64 0, ptr %r410
  %r411 = call i8 @bs_str_eq(ptr %r409, ptr @.str_131)
  %r412 = icmp ne i8 %r411, 0
  br i1 %r412, label %m_arm_85, label %m_next_86
m_arm_85:
  %r413 = ptrtoint ptr @.str_141 to i64
  store i64 %r413, ptr %r410
  br label %m_end_84
m_next_86:
  %r414 = call i8 @bs_str_eq(ptr %r409, ptr @.str_132)
  %r415 = icmp ne i8 %r414, 0
  br i1 %r415, label %m_arm_87, label %m_next_88
m_arm_87:
  %r416 = ptrtoint ptr @.str_142 to i64
  store i64 %r416, ptr %r410
  br label %m_end_84
m_next_88:
  %r417 = call i8 @bs_str_eq(ptr %r409, ptr @.str_133)
  %r418 = icmp ne i8 %r417, 0
  br i1 %r418, label %m_arm_89, label %m_next_90
m_arm_89:
  %r419 = ptrtoint ptr @.str_143 to i64
  store i64 %r419, ptr %r410
  br label %m_end_84
m_next_90:
  %r420 = ptrtoint ptr @.str_144 to i64
  store i64 %r420, ptr %r410
  br label %m_end_84
m_end_84:
  %r421 = load i64, ptr %r410
  %r422 = inttoptr i64 %r421 to ptr
  store ptr %r422, ptr %r423
  call void @bs_inc_rc(ptr %r422)
  %r424 = load ptr, ptr %r390
  %r425 = getelementptr inbounds i8, ptr %r424, i64 16
  %r426 = load ptr, ptr %r425
  %r427 = getelementptr inbounds i8, ptr %r426, i64 16
  %r428 = load i64, ptr %r427
  %r429 = add i64 %r428, 1
  store i64 %r429, ptr %r430
  %r431 = load ptr, ptr %r390
  %r432 = getelementptr inbounds i8, ptr %r431, i64 16
  %r433 = load ptr, ptr %r432
  %r434 = call ptr @bs_record_reuse(ptr %r433, i64 21)
  %r435 = load i64, ptr %r430
  %r436 = getelementptr inbounds i8, ptr %r434, i64 16
  store i64 %r435, ptr %r436
  %r437 = load i64, ptr %r430
  %r438 = call ptr @bs_int_to_str(i64 %r437)
  %r439 = call ptr @bs_str_concat(ptr @.str_1, ptr %r438)
  %r440 = call ptr @bs_str_concat(ptr %r439, ptr @.str_145)
  %r441 = load ptr, ptr %r408
  %r442 = call ptr @bs_str_concat(ptr %r440, ptr %r441)
  %r443 = call ptr @bs_str_concat(ptr %r442, ptr @.str_129)
  %r444 = load ptr, ptr %r390
  %r445 = getelementptr inbounds i8, ptr %r444, i64 24
  %r446 = load ptr, ptr %r445
  %r447 = call ptr @bs_str_concat(ptr %r443, ptr %r446)
  %r448 = call ptr @bs_str_concat(ptr %r447, ptr @.str_12)
  %r449 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r434, ptr %r448)
  store ptr %r449, ptr %r6
  %r450 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r451 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r451)
  %r452 = getelementptr inbounds i8, ptr %r450, i64 16
  store ptr %r451, ptr %r452
  %r453 = load i64, ptr %r430
  %r454 = call ptr @bs_int_to_str(i64 %r453)
  %r455 = call ptr @bs_str_concat(ptr @.str_36, ptr %r454)
  call void @bs_inc_rc(ptr %r455)
  %r456 = getelementptr inbounds i8, ptr %r450, i64 24
  store ptr %r455, ptr %r456
  call void @bs_inc_rc(ptr @.str_14)
  %r457 = getelementptr inbounds i8, ptr %r450, i64 32
  store ptr @.str_14, ptr %r457
  %r458 = load ptr, ptr %r423
  call void @bs_inc_rc(ptr %r458)
  %r459 = getelementptr inbounds i8, ptr %r450, i64 40
  store ptr %r458, ptr %r459
  %r460 = load ptr, ptr %r423
  %r461 = icmp ne ptr %r460, %r450
  br i1 %r461, label %arc_d_91, label %arc_s_92
arc_d_91:
  call void @bs_dec_rc(ptr %r460)
  br label %arc_s_92
arc_s_92:
  %r462 = load ptr, ptr %r408
  %r463 = icmp ne ptr %r462, %r450
  br i1 %r463, label %arc_d_93, label %arc_s_94
arc_d_93:
  call void @bs_dec_rc(ptr %r462)
  br label %arc_s_94
arc_s_94:
  %r464 = load ptr, ptr %r390
  %r465 = icmp ne ptr %r464, %r450
  br i1 %r465, label %arc_d_95, label %arc_s_96
arc_d_95:
  call void @bs_dec_rc(ptr %r464)
  br label %arc_s_96
arc_s_96:
  %r466 = load ptr, ptr %r379
  %r467 = icmp ne ptr %r466, %r450
  br i1 %r467, label %arc_d_97, label %arc_s_98
arc_d_97:
  call void @bs_dec_rc(ptr %r466)
  br label %arc_s_98
arc_s_98:
  %r468 = load ptr, ptr %r6
  %r469 = icmp ne ptr %r468, %r450
  br i1 %r469, label %arc_d_99, label %arc_s_100
arc_d_99:
  call void @bs_dec_rc(ptr %r468)
  br label %arc_s_100
arc_s_100:
  ret ptr %r450
if_e_73:
  br label %if_x_74
if_x_74:
  %r470 = load i64, ptr %r370
  %r471 = inttoptr i64 %r470 to ptr
  %r473 = load ptr, ptr %r2
  %r474 = call i8 @bs_str_eq(ptr %r473, ptr @.str_92)
  %r475 = icmp ne i8 %r474, 0
  store i1 %r475, ptr %r472
  br i1 %r475, label %sc_rhs_101, label %sc_end_102
sc_rhs_101:
  %r476 = load ptr, ptr %r3
  %r477 = call i8 @bs_str_eq(ptr %r476, ptr @.str_146)
  %r478 = icmp ne i8 %r477, 0
  store i1 %r478, ptr %r472
  br label %sc_end_102
sc_end_102:
  %r479 = load i1, ptr %r472
  store i64 0, ptr %r480
  br i1 %r479, label %if_t_103, label %if_e_104
if_t_103:
  %r481 = load ptr, ptr %r6
  %r482 = getelementptr inbounds i8, ptr %r481, i64 16
  %r483 = load i64, ptr %r482
  %r484 = add i64 %r483, 1
  store i64 %r484, ptr %r485
  %r486 = load ptr, ptr %r6
  %r487 = call ptr @bs_record_reuse(ptr %r486, i64 21)
  %r488 = load i64, ptr %r485
  %r489 = getelementptr inbounds i8, ptr %r487, i64 16
  store i64 %r488, ptr %r489
  %r490 = load i64, ptr %r485
  %r491 = call ptr @bs_int_to_str(i64 %r490)
  %r492 = call ptr @bs_str_concat(ptr @.str_1, ptr %r491)
  %r493 = call ptr @bs_str_concat(ptr %r492, ptr @.str_147)
  %r494 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r487, ptr %r493)
  store ptr %r494, ptr %r6
  %r495 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r496 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r496)
  %r497 = getelementptr inbounds i8, ptr %r495, i64 16
  store ptr %r496, ptr %r497
  %r498 = load i64, ptr %r485
  %r499 = call ptr @bs_int_to_str(i64 %r498)
  %r500 = call ptr @bs_str_concat(ptr @.str_36, ptr %r499)
  call void @bs_inc_rc(ptr %r500)
  %r501 = getelementptr inbounds i8, ptr %r495, i64 24
  store ptr %r500, ptr %r501
  call void @bs_inc_rc(ptr @.str_37)
  %r502 = getelementptr inbounds i8, ptr %r495, i64 32
  store ptr @.str_37, ptr %r502
  call void @bs_inc_rc(ptr @.str_57)
  %r503 = getelementptr inbounds i8, ptr %r495, i64 40
  store ptr @.str_57, ptr %r503
  %r504 = load ptr, ptr %r6
  %r505 = icmp ne ptr %r504, %r495
  br i1 %r505, label %arc_d_106, label %arc_s_107
arc_d_106:
  call void @bs_dec_rc(ptr %r504)
  br label %arc_s_107
arc_s_107:
  ret ptr %r495
if_e_104:
  br label %if_x_105
if_x_105:
  %r506 = load i64, ptr %r480
  %r507 = inttoptr i64 %r506 to ptr
  %r509 = load ptr, ptr %r2
  %r510 = call i8 @bs_str_eq(ptr %r509, ptr @.str_123)
  %r511 = icmp ne i8 %r510, 0
  store i1 %r511, ptr %r508
  br i1 %r511, label %sc_rhs_108, label %sc_end_109
sc_rhs_108:
  %r514 = load ptr, ptr %r3
  %r515 = call i8 @bs_str_eq(ptr %r514, ptr @.str_148)
  %r516 = icmp ne i8 %r515, 0
  store i1 %r516, ptr %r513
  br i1 %r516, label %sc_end_111, label %sc_rhs_110
sc_rhs_110:
  %r517 = load ptr, ptr %r3
  %r518 = call i8 @bs_str_eq(ptr %r517, ptr @.str_149)
  %r519 = icmp ne i8 %r518, 0
  store i1 %r519, ptr %r513
  br label %sc_end_111
sc_end_111:
  %r520 = load i1, ptr %r513
  store i1 %r520, ptr %r512
  br i1 %r520, label %sc_end_113, label %sc_rhs_112
sc_rhs_112:
  %r521 = load ptr, ptr %r3
  %r522 = call i8 @bs_str_eq(ptr %r521, ptr @.str_150)
  %r523 = icmp ne i8 %r522, 0
  store i1 %r523, ptr %r512
  br label %sc_end_113
sc_end_113:
  %r524 = load i1, ptr %r512
  store i1 %r524, ptr %r508
  br label %sc_end_109
sc_end_109:
  %r525 = load i1, ptr %r508
  store i64 0, ptr %r526
  br i1 %r525, label %if_t_114, label %if_e_115
if_t_114:
  %r527 = load ptr, ptr %r6
  %r528 = load ptr, ptr %r4
  %r529 = getelementptr inbounds i8, ptr %r528, i64 24
  %r530 = load ptr, ptr %r529
  %r531 = getelementptr inbounds i64, ptr %r530, i64 0
  %r532 = load i64, ptr %r531
  %r533 = inttoptr i64 %r532 to ptr
  %r534 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r527, ptr %r533)
  store ptr %r534, ptr %r535
  %r536 = load ptr, ptr %r535
  %r537 = getelementptr inbounds i8, ptr %r536, i64 16
  %r538 = load ptr, ptr %r537
  %r539 = load ptr, ptr %r535
  %r540 = getelementptr inbounds i8, ptr %r539, i64 24
  %r541 = load ptr, ptr %r540
  %r542 = load ptr, ptr %r535
  %r543 = getelementptr inbounds i8, ptr %r542, i64 32
  %r544 = load ptr, ptr %r543
  %r545 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r538, ptr %r541, ptr %r544, ptr @.str_14)
  store ptr %r545, ptr %r546
  %r547 = load ptr, ptr %r546
  %r548 = getelementptr inbounds i8, ptr %r547, i64 16
  %r549 = load ptr, ptr %r548
  %r550 = load ptr, ptr %r4
  %r551 = getelementptr inbounds i8, ptr %r550, i64 24
  %r552 = load ptr, ptr %r551
  %r553 = getelementptr inbounds i64, ptr %r552, i64 1
  %r554 = load i64, ptr %r553
  %r555 = inttoptr i64 %r554 to ptr
  %r556 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r549, ptr %r555)
  store ptr %r556, ptr %r557
  %r558 = load ptr, ptr %r557
  %r559 = getelementptr inbounds i8, ptr %r558, i64 16
  %r560 = load ptr, ptr %r559
  %r561 = load ptr, ptr %r557
  %r562 = getelementptr inbounds i8, ptr %r561, i64 24
  %r563 = load ptr, ptr %r562
  %r564 = load ptr, ptr %r557
  %r565 = getelementptr inbounds i8, ptr %r564, i64 32
  %r566 = load ptr, ptr %r565
  %r567 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r560, ptr %r563, ptr %r566, ptr @.str_14)
  store ptr %r567, ptr %r568
  %r569 = load ptr, ptr %r3
  %r570 = call i8 @bs_str_eq(ptr %r569, ptr @.str_148)
  %r571 = icmp ne i8 %r570, 0
  store i64 0, ptr %r572
  br i1 %r571, label %if_t_117, label %if_e_118
if_t_117:
  %r573 = ptrtoint ptr @.str_151 to i64
  store i64 %r573, ptr %r572
  br label %if_x_119
if_e_118:
  %r574 = load ptr, ptr %r3
  %r575 = call i8 @bs_str_eq(ptr %r574, ptr @.str_150)
  %r576 = icmp ne i8 %r575, 0
  store i64 0, ptr %r577
  br i1 %r576, label %if_t_120, label %if_e_121
if_t_120:
  %r578 = ptrtoint ptr @.str_152 to i64
  store i64 %r578, ptr %r577
  br label %if_x_122
if_e_121:
  %r579 = ptrtoint ptr @.str_153 to i64
  store i64 %r579, ptr %r577
  br label %if_x_122
if_x_122:
  %r580 = load i64, ptr %r577
  %r581 = inttoptr i64 %r580 to ptr
  %r582 = ptrtoint ptr %r581 to i64
  store i64 %r582, ptr %r572
  br label %if_x_119
if_x_119:
  %r583 = load i64, ptr %r572
  %r584 = inttoptr i64 %r583 to ptr
  store ptr %r584, ptr %r585
  call void @bs_inc_rc(ptr %r584)
  %r586 = load ptr, ptr %r568
  %r587 = getelementptr inbounds i8, ptr %r586, i64 16
  %r588 = load ptr, ptr %r587
  %r589 = getelementptr inbounds i8, ptr %r588, i64 16
  %r590 = load i64, ptr %r589
  %r591 = add i64 %r590, 1
  store i64 %r591, ptr %r592
  %r593 = load ptr, ptr %r568
  %r594 = getelementptr inbounds i8, ptr %r593, i64 16
  %r595 = load ptr, ptr %r594
  %r596 = call ptr @bs_record_reuse(ptr %r595, i64 21)
  %r597 = load i64, ptr %r592
  %r598 = getelementptr inbounds i8, ptr %r596, i64 16
  store i64 %r597, ptr %r598
  %r599 = load i64, ptr %r592
  %r600 = call ptr @bs_int_to_str(i64 %r599)
  %r601 = call ptr @bs_str_concat(ptr @.str_1, ptr %r600)
  %r602 = call ptr @bs_str_concat(ptr %r601, ptr @.str_145)
  %r603 = load ptr, ptr %r585
  %r604 = call ptr @bs_str_concat(ptr %r602, ptr %r603)
  %r605 = call ptr @bs_str_concat(ptr %r604, ptr @.str_129)
  %r606 = load ptr, ptr %r546
  %r607 = getelementptr inbounds i8, ptr %r606, i64 24
  %r608 = load ptr, ptr %r607
  %r609 = call ptr @bs_str_concat(ptr %r605, ptr %r608)
  %r610 = call ptr @bs_str_concat(ptr %r609, ptr @.str_84)
  %r611 = load ptr, ptr %r568
  %r612 = getelementptr inbounds i8, ptr %r611, i64 24
  %r613 = load ptr, ptr %r612
  %r614 = call ptr @bs_str_concat(ptr %r610, ptr %r613)
  %r615 = call ptr @bs_str_concat(ptr %r614, ptr @.str_12)
  %r616 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r596, ptr %r615)
  store ptr %r616, ptr %r6
  %r617 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r618 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r618)
  %r619 = getelementptr inbounds i8, ptr %r617, i64 16
  store ptr %r618, ptr %r619
  %r620 = load i64, ptr %r592
  %r621 = call ptr @bs_int_to_str(i64 %r620)
  %r622 = call ptr @bs_str_concat(ptr @.str_36, ptr %r621)
  call void @bs_inc_rc(ptr %r622)
  %r623 = getelementptr inbounds i8, ptr %r617, i64 24
  store ptr %r622, ptr %r623
  call void @bs_inc_rc(ptr @.str_14)
  %r624 = getelementptr inbounds i8, ptr %r617, i64 32
  store ptr @.str_14, ptr %r624
  call void @bs_inc_rc(ptr @.str_144)
  %r625 = getelementptr inbounds i8, ptr %r617, i64 40
  store ptr @.str_144, ptr %r625
  %r626 = load ptr, ptr %r585
  %r627 = icmp ne ptr %r626, %r617
  br i1 %r627, label %arc_d_123, label %arc_s_124
arc_d_123:
  call void @bs_dec_rc(ptr %r626)
  br label %arc_s_124
arc_s_124:
  %r628 = load ptr, ptr %r568
  %r629 = icmp ne ptr %r628, %r617
  br i1 %r629, label %arc_d_125, label %arc_s_126
arc_d_125:
  call void @bs_dec_rc(ptr %r628)
  br label %arc_s_126
arc_s_126:
  %r630 = load ptr, ptr %r557
  %r631 = icmp ne ptr %r630, %r617
  br i1 %r631, label %arc_d_127, label %arc_s_128
arc_d_127:
  call void @bs_dec_rc(ptr %r630)
  br label %arc_s_128
arc_s_128:
  %r632 = load ptr, ptr %r546
  %r633 = icmp ne ptr %r632, %r617
  br i1 %r633, label %arc_d_129, label %arc_s_130
arc_d_129:
  call void @bs_dec_rc(ptr %r632)
  br label %arc_s_130
arc_s_130:
  %r634 = load ptr, ptr %r535
  %r635 = icmp ne ptr %r634, %r617
  br i1 %r635, label %arc_d_131, label %arc_s_132
arc_d_131:
  call void @bs_dec_rc(ptr %r634)
  br label %arc_s_132
arc_s_132:
  %r636 = load ptr, ptr %r6
  %r637 = icmp ne ptr %r636, %r617
  br i1 %r637, label %arc_d_133, label %arc_s_134
arc_d_133:
  call void @bs_dec_rc(ptr %r636)
  br label %arc_s_134
arc_s_134:
  ret ptr %r617
if_e_115:
  br label %if_x_116
if_x_116:
  %r638 = load i64, ptr %r526
  %r639 = inttoptr i64 %r638 to ptr
  %r641 = load ptr, ptr %r2
  %r642 = call i8 @bs_str_eq(ptr %r641, ptr @.str_154)
  %r643 = icmp ne i8 %r642, 0
  store i1 %r643, ptr %r640
  br i1 %r643, label %sc_rhs_135, label %sc_end_136
sc_rhs_135:
  %r644 = load ptr, ptr %r3
  %r645 = call i8 @bs_str_eq(ptr %r644, ptr @.str_155)
  %r646 = icmp ne i8 %r645, 0
  store i1 %r646, ptr %r640
  br label %sc_end_136
sc_end_136:
  %r647 = load i1, ptr %r640
  store i64 0, ptr %r648
  br i1 %r647, label %if_t_137, label %if_e_138
if_t_137:
  %r649 = load ptr, ptr %r6
  %r650 = load ptr, ptr %r4
  %r651 = getelementptr inbounds i8, ptr %r650, i64 24
  %r652 = load ptr, ptr %r651
  %r653 = getelementptr inbounds i64, ptr %r652, i64 0
  %r654 = load i64, ptr %r653
  %r655 = inttoptr i64 %r654 to ptr
  %r656 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r649, ptr %r655)
  store ptr %r656, ptr %r657
  %r658 = load ptr, ptr %r657
  %r659 = getelementptr inbounds i8, ptr %r658, i64 16
  %r660 = load ptr, ptr %r659
  %r661 = load ptr, ptr %r657
  %r662 = getelementptr inbounds i8, ptr %r661, i64 24
  %r663 = load ptr, ptr %r662
  %r664 = load ptr, ptr %r657
  %r665 = getelementptr inbounds i8, ptr %r664, i64 32
  %r666 = load ptr, ptr %r665
  %r667 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r660, ptr %r663, ptr %r666, ptr @.str_14)
  store ptr %r667, ptr %r668
  %r669 = load ptr, ptr %r668
  %r670 = getelementptr inbounds i8, ptr %r669, i64 16
  %r671 = load ptr, ptr %r670
  %r672 = load ptr, ptr %r4
  %r673 = getelementptr inbounds i8, ptr %r672, i64 24
  %r674 = load ptr, ptr %r673
  %r675 = getelementptr inbounds i64, ptr %r674, i64 1
  %r676 = load i64, ptr %r675
  %r677 = inttoptr i64 %r676 to ptr
  %r678 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r671, ptr %r677)
  store ptr %r678, ptr %r679
  %r680 = load ptr, ptr %r679
  %r681 = getelementptr inbounds i8, ptr %r680, i64 16
  %r682 = load ptr, ptr %r681
  %r683 = load ptr, ptr %r679
  %r684 = getelementptr inbounds i8, ptr %r683, i64 24
  %r685 = load ptr, ptr %r684
  %r686 = load ptr, ptr %r679
  %r687 = getelementptr inbounds i8, ptr %r686, i64 32
  %r688 = load ptr, ptr %r687
  %r689 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r682, ptr %r685, ptr %r688, ptr @.str_37)
  store ptr %r689, ptr %r690
  %r691 = load ptr, ptr %r690
  %r692 = getelementptr inbounds i8, ptr %r691, i64 16
  %r693 = load ptr, ptr %r692
  %r694 = getelementptr inbounds i8, ptr %r693, i64 16
  %r695 = load i64, ptr %r694
  %r696 = add i64 %r695, 1
  store i64 %r696, ptr %r697
  %r698 = load ptr, ptr %r690
  %r699 = getelementptr inbounds i8, ptr %r698, i64 16
  %r700 = load ptr, ptr %r699
  %r701 = call ptr @bs_record_reuse(ptr %r700, i64 21)
  %r702 = load i64, ptr %r697
  %r703 = getelementptr inbounds i8, ptr %r701, i64 16
  store i64 %r702, ptr %r703
  %r704 = load i64, ptr %r697
  %r705 = call ptr @bs_int_to_str(i64 %r704)
  %r706 = call ptr @bs_str_concat(ptr @.str_1, ptr %r705)
  %r707 = call ptr @bs_str_concat(ptr %r706, ptr @.str_156)
  %r708 = load ptr, ptr %r668
  %r709 = getelementptr inbounds i8, ptr %r708, i64 24
  %r710 = load ptr, ptr %r709
  %r711 = call ptr @bs_str_concat(ptr %r707, ptr %r710)
  %r712 = call ptr @bs_str_concat(ptr %r711, ptr @.str_47)
  %r713 = load ptr, ptr %r690
  %r714 = getelementptr inbounds i8, ptr %r713, i64 24
  %r715 = load ptr, ptr %r714
  %r716 = call ptr @bs_str_concat(ptr %r712, ptr %r715)
  %r717 = call ptr @bs_str_concat(ptr %r716, ptr @.str_12)
  %r718 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r701, ptr %r717)
  store ptr %r718, ptr %r6
  %r719 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r720 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r720)
  %r721 = getelementptr inbounds i8, ptr %r719, i64 16
  store ptr %r720, ptr %r721
  %r722 = load i64, ptr %r697
  %r723 = call ptr @bs_int_to_str(i64 %r722)
  %r724 = call ptr @bs_str_concat(ptr @.str_36, ptr %r723)
  call void @bs_inc_rc(ptr %r724)
  %r725 = getelementptr inbounds i8, ptr %r719, i64 24
  store ptr %r724, ptr %r725
  call void @bs_inc_rc(ptr @.str_14)
  %r726 = getelementptr inbounds i8, ptr %r719, i64 32
  store ptr @.str_14, ptr %r726
  call void @bs_inc_rc(ptr @.str_157)
  %r727 = getelementptr inbounds i8, ptr %r719, i64 40
  store ptr @.str_157, ptr %r727
  %r728 = load ptr, ptr %r690
  %r729 = icmp ne ptr %r728, %r719
  br i1 %r729, label %arc_d_140, label %arc_s_141
arc_d_140:
  call void @bs_dec_rc(ptr %r728)
  br label %arc_s_141
arc_s_141:
  %r730 = load ptr, ptr %r679
  %r731 = icmp ne ptr %r730, %r719
  br i1 %r731, label %arc_d_142, label %arc_s_143
arc_d_142:
  call void @bs_dec_rc(ptr %r730)
  br label %arc_s_143
arc_s_143:
  %r732 = load ptr, ptr %r668
  %r733 = icmp ne ptr %r732, %r719
  br i1 %r733, label %arc_d_144, label %arc_s_145
arc_d_144:
  call void @bs_dec_rc(ptr %r732)
  br label %arc_s_145
arc_s_145:
  %r734 = load ptr, ptr %r657
  %r735 = icmp ne ptr %r734, %r719
  br i1 %r735, label %arc_d_146, label %arc_s_147
arc_d_146:
  call void @bs_dec_rc(ptr %r734)
  br label %arc_s_147
arc_s_147:
  %r736 = load ptr, ptr %r6
  %r737 = icmp ne ptr %r736, %r719
  br i1 %r737, label %arc_d_148, label %arc_s_149
arc_d_148:
  call void @bs_dec_rc(ptr %r736)
  br label %arc_s_149
arc_s_149:
  ret ptr %r719
if_e_138:
  br label %if_x_139
if_x_139:
  %r738 = load i64, ptr %r648
  %r739 = inttoptr i64 %r738 to ptr
  %r741 = load ptr, ptr %r2
  %r742 = call i8 @bs_str_eq(ptr %r741, ptr @.str_154)
  %r743 = icmp ne i8 %r742, 0
  store i1 %r743, ptr %r740
  br i1 %r743, label %sc_rhs_150, label %sc_end_151
sc_rhs_150:
  %r745 = load ptr, ptr %r3
  %r746 = call i8 @bs_str_eq(ptr %r745, ptr @.str_158)
  %r747 = icmp ne i8 %r746, 0
  store i1 %r747, ptr %r744
  br i1 %r747, label %sc_end_153, label %sc_rhs_152
sc_rhs_152:
  %r748 = load ptr, ptr %r3
  %r749 = call i8 @bs_str_eq(ptr %r748, ptr @.str_159)
  %r750 = icmp ne i8 %r749, 0
  store i1 %r750, ptr %r744
  br label %sc_end_153
sc_end_153:
  %r751 = load i1, ptr %r744
  store i1 %r751, ptr %r740
  br label %sc_end_151
sc_end_151:
  %r752 = load i1, ptr %r740
  store i64 0, ptr %r753
  br i1 %r752, label %if_t_154, label %if_e_155
if_t_154:
  %r754 = load ptr, ptr %r6
  %r755 = load ptr, ptr %r4
  %r756 = getelementptr inbounds i8, ptr %r755, i64 24
  %r757 = load ptr, ptr %r756
  %r758 = getelementptr inbounds i64, ptr %r757, i64 0
  %r759 = load i64, ptr %r758
  %r760 = inttoptr i64 %r759 to ptr
  %r761 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r754, ptr %r760)
  store ptr %r761, ptr %r762
  %r763 = load ptr, ptr %r762
  %r764 = getelementptr inbounds i8, ptr %r763, i64 16
  %r765 = load ptr, ptr %r764
  %r766 = load ptr, ptr %r762
  %r767 = getelementptr inbounds i8, ptr %r766, i64 24
  %r768 = load ptr, ptr %r767
  %r769 = load ptr, ptr %r762
  %r770 = getelementptr inbounds i8, ptr %r769, i64 32
  %r771 = load ptr, ptr %r770
  %r772 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r765, ptr %r768, ptr %r771, ptr @.str_37)
  store ptr %r772, ptr %r773
  %r774 = load ptr, ptr %r3
  %r775 = call i8 @bs_str_eq(ptr %r774, ptr @.str_158)
  %r776 = icmp ne i8 %r775, 0
  store i64 0, ptr %r777
  br i1 %r776, label %if_t_157, label %if_e_158
if_t_157:
  %r778 = ptrtoint ptr @.str_160 to i64
  store i64 %r778, ptr %r777
  br label %if_x_159
if_e_158:
  %r779 = ptrtoint ptr @.str_161 to i64
  store i64 %r779, ptr %r777
  br label %if_x_159
if_x_159:
  %r780 = load i64, ptr %r777
  %r781 = inttoptr i64 %r780 to ptr
  store ptr %r781, ptr %r782
  call void @bs_inc_rc(ptr %r781)
  %r783 = load ptr, ptr %r773
  %r784 = getelementptr inbounds i8, ptr %r783, i64 16
  %r785 = load ptr, ptr %r784
  %r786 = getelementptr inbounds i8, ptr %r785, i64 16
  %r787 = load i64, ptr %r786
  %r788 = add i64 %r787, 1
  store i64 %r788, ptr %r789
  %r790 = load ptr, ptr %r773
  %r791 = getelementptr inbounds i8, ptr %r790, i64 16
  %r792 = load ptr, ptr %r791
  %r793 = call ptr @bs_record_reuse(ptr %r792, i64 21)
  %r794 = load i64, ptr %r789
  %r795 = getelementptr inbounds i8, ptr %r793, i64 16
  store i64 %r794, ptr %r795
  %r796 = load i64, ptr %r789
  %r797 = call ptr @bs_int_to_str(i64 %r796)
  %r798 = call ptr @bs_str_concat(ptr @.str_1, ptr %r797)
  %r799 = call ptr @bs_str_concat(ptr %r798, ptr @.str_145)
  %r800 = load ptr, ptr %r782
  %r801 = call ptr @bs_str_concat(ptr %r799, ptr %r800)
  %r802 = call ptr @bs_str_concat(ptr %r801, ptr @.str_162)
  %r803 = load ptr, ptr %r773
  %r804 = getelementptr inbounds i8, ptr %r803, i64 24
  %r805 = load ptr, ptr %r804
  %r806 = call ptr @bs_str_concat(ptr %r802, ptr %r805)
  %r807 = call ptr @bs_str_concat(ptr %r806, ptr @.str_12)
  %r808 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r793, ptr %r807)
  store ptr %r808, ptr %r6
  %r809 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r810 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r810)
  %r811 = getelementptr inbounds i8, ptr %r809, i64 16
  store ptr %r810, ptr %r811
  %r812 = load i64, ptr %r789
  %r813 = call ptr @bs_int_to_str(i64 %r812)
  %r814 = call ptr @bs_str_concat(ptr @.str_36, ptr %r813)
  call void @bs_inc_rc(ptr %r814)
  %r815 = getelementptr inbounds i8, ptr %r809, i64 24
  store ptr %r814, ptr %r815
  call void @bs_inc_rc(ptr @.str_14)
  %r816 = getelementptr inbounds i8, ptr %r809, i64 32
  store ptr @.str_14, ptr %r816
  call void @bs_inc_rc(ptr @.str_157)
  %r817 = getelementptr inbounds i8, ptr %r809, i64 40
  store ptr @.str_157, ptr %r817
  %r818 = load ptr, ptr %r782
  %r819 = icmp ne ptr %r818, %r809
  br i1 %r819, label %arc_d_160, label %arc_s_161
arc_d_160:
  call void @bs_dec_rc(ptr %r818)
  br label %arc_s_161
arc_s_161:
  %r820 = load ptr, ptr %r773
  %r821 = icmp ne ptr %r820, %r809
  br i1 %r821, label %arc_d_162, label %arc_s_163
arc_d_162:
  call void @bs_dec_rc(ptr %r820)
  br label %arc_s_163
arc_s_163:
  %r822 = load ptr, ptr %r762
  %r823 = icmp ne ptr %r822, %r809
  br i1 %r823, label %arc_d_164, label %arc_s_165
arc_d_164:
  call void @bs_dec_rc(ptr %r822)
  br label %arc_s_165
arc_s_165:
  %r824 = load ptr, ptr %r6
  %r825 = icmp ne ptr %r824, %r809
  br i1 %r825, label %arc_d_166, label %arc_s_167
arc_d_166:
  call void @bs_dec_rc(ptr %r824)
  br label %arc_s_167
arc_s_167:
  ret ptr %r809
if_e_155:
  br label %if_x_156
if_x_156:
  %r826 = load i64, ptr %r753
  %r827 = inttoptr i64 %r826 to ptr
  %r829 = load ptr, ptr %r2
  %r830 = call i8 @bs_str_eq(ptr %r829, ptr @.str_154)
  %r831 = icmp ne i8 %r830, 0
  store i1 %r831, ptr %r828
  br i1 %r831, label %sc_rhs_168, label %sc_end_169
sc_rhs_168:
  %r832 = load ptr, ptr %r3
  %r833 = call i8 @bs_str_eq(ptr %r832, ptr @.str_163)
  %r834 = icmp ne i8 %r833, 0
  store i1 %r834, ptr %r828
  br label %sc_end_169
sc_end_169:
  %r835 = load i1, ptr %r828
  store i64 0, ptr %r836
  br i1 %r835, label %if_t_170, label %if_e_171
if_t_170:
  %r837 = load ptr, ptr %r6
  %r838 = load ptr, ptr %r4
  %r839 = getelementptr inbounds i8, ptr %r838, i64 24
  %r840 = load ptr, ptr %r839
  %r841 = getelementptr inbounds i64, ptr %r840, i64 0
  %r842 = load i64, ptr %r841
  %r843 = inttoptr i64 %r842 to ptr
  %r844 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r837, ptr %r843)
  store ptr %r844, ptr %r845
  %r846 = load ptr, ptr %r845
  %r847 = getelementptr inbounds i8, ptr %r846, i64 16
  %r848 = load ptr, ptr %r847
  %r849 = load ptr, ptr %r845
  %r850 = getelementptr inbounds i8, ptr %r849, i64 24
  %r851 = load ptr, ptr %r850
  %r852 = load ptr, ptr %r845
  %r853 = getelementptr inbounds i8, ptr %r852, i64 32
  %r854 = load ptr, ptr %r853
  %r855 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r848, ptr %r851, ptr %r854, ptr @.str_37)
  store ptr %r855, ptr %r856
  %r857 = load ptr, ptr %r856
  %r858 = getelementptr inbounds i8, ptr %r857, i64 16
  %r859 = load ptr, ptr %r858
  %r860 = load ptr, ptr %r4
  %r861 = getelementptr inbounds i8, ptr %r860, i64 24
  %r862 = load ptr, ptr %r861
  %r863 = getelementptr inbounds i64, ptr %r862, i64 1
  %r864 = load i64, ptr %r863
  %r865 = inttoptr i64 %r864 to ptr
  %r866 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r859, ptr %r865)
  store ptr %r866, ptr %r867
  %r868 = load ptr, ptr %r867
  %r869 = getelementptr inbounds i8, ptr %r868, i64 16
  %r870 = load ptr, ptr %r869
  %r871 = load ptr, ptr %r867
  %r872 = getelementptr inbounds i8, ptr %r871, i64 24
  %r873 = load ptr, ptr %r872
  %r874 = load ptr, ptr %r867
  %r875 = getelementptr inbounds i8, ptr %r874, i64 32
  %r876 = load ptr, ptr %r875
  %r877 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r870, ptr %r873, ptr %r876, ptr @.str_37)
  store ptr %r877, ptr %r878
  %r879 = load ptr, ptr %r878
  %r880 = getelementptr inbounds i8, ptr %r879, i64 16
  %r881 = load ptr, ptr %r880
  %r882 = getelementptr inbounds i8, ptr %r881, i64 16
  %r883 = load i64, ptr %r882
  %r884 = add i64 %r883, 1
  store i64 %r884, ptr %r885
  %r886 = load ptr, ptr %r878
  %r887 = getelementptr inbounds i8, ptr %r886, i64 16
  %r888 = load ptr, ptr %r887
  %r889 = call ptr @bs_record_reuse(ptr %r888, i64 21)
  %r890 = load i64, ptr %r885
  %r891 = getelementptr inbounds i8, ptr %r889, i64 16
  store i64 %r890, ptr %r891
  %r892 = load i64, ptr %r885
  %r893 = call ptr @bs_int_to_str(i64 %r892)
  %r894 = call ptr @bs_str_concat(ptr @.str_1, ptr %r893)
  %r895 = call ptr @bs_str_concat(ptr %r894, ptr @.str_164)
  %r896 = load ptr, ptr %r856
  %r897 = getelementptr inbounds i8, ptr %r896, i64 24
  %r898 = load ptr, ptr %r897
  %r899 = call ptr @bs_str_concat(ptr %r895, ptr %r898)
  %r900 = call ptr @bs_str_concat(ptr %r899, ptr @.str_47)
  %r901 = load ptr, ptr %r878
  %r902 = getelementptr inbounds i8, ptr %r901, i64 24
  %r903 = load ptr, ptr %r902
  %r904 = call ptr @bs_str_concat(ptr %r900, ptr %r903)
  %r905 = call ptr @bs_str_concat(ptr %r904, ptr @.str_12)
  %r906 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r889, ptr %r905)
  store ptr %r906, ptr %r6
  %r907 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r908 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r908)
  %r909 = getelementptr inbounds i8, ptr %r907, i64 16
  store ptr %r908, ptr %r909
  %r910 = load i64, ptr %r885
  %r911 = call ptr @bs_int_to_str(i64 %r910)
  %r912 = call ptr @bs_str_concat(ptr @.str_36, ptr %r911)
  call void @bs_inc_rc(ptr %r912)
  %r913 = getelementptr inbounds i8, ptr %r907, i64 24
  store ptr %r912, ptr %r913
  call void @bs_inc_rc(ptr @.str_14)
  %r914 = getelementptr inbounds i8, ptr %r907, i64 32
  store ptr @.str_14, ptr %r914
  call void @bs_inc_rc(ptr @.str_141)
  %r915 = getelementptr inbounds i8, ptr %r907, i64 40
  store ptr @.str_141, ptr %r915
  %r916 = load ptr, ptr %r878
  %r917 = icmp ne ptr %r916, %r907
  br i1 %r917, label %arc_d_173, label %arc_s_174
arc_d_173:
  call void @bs_dec_rc(ptr %r916)
  br label %arc_s_174
arc_s_174:
  %r918 = load ptr, ptr %r867
  %r919 = icmp ne ptr %r918, %r907
  br i1 %r919, label %arc_d_175, label %arc_s_176
arc_d_175:
  call void @bs_dec_rc(ptr %r918)
  br label %arc_s_176
arc_s_176:
  %r920 = load ptr, ptr %r856
  %r921 = icmp ne ptr %r920, %r907
  br i1 %r921, label %arc_d_177, label %arc_s_178
arc_d_177:
  call void @bs_dec_rc(ptr %r920)
  br label %arc_s_178
arc_s_178:
  %r922 = load ptr, ptr %r845
  %r923 = icmp ne ptr %r922, %r907
  br i1 %r923, label %arc_d_179, label %arc_s_180
arc_d_179:
  call void @bs_dec_rc(ptr %r922)
  br label %arc_s_180
arc_s_180:
  %r924 = load ptr, ptr %r6
  %r925 = icmp ne ptr %r924, %r907
  br i1 %r925, label %arc_d_181, label %arc_s_182
arc_d_181:
  call void @bs_dec_rc(ptr %r924)
  br label %arc_s_182
arc_s_182:
  ret ptr %r907
if_e_171:
  br label %if_x_172
if_x_172:
  %r926 = load i64, ptr %r836
  %r927 = inttoptr i64 %r926 to ptr
  %r929 = load ptr, ptr %r2
  %r930 = call i8 @bs_str_eq(ptr %r929, ptr @.str_154)
  %r931 = icmp ne i8 %r930, 0
  store i1 %r931, ptr %r928
  br i1 %r931, label %sc_rhs_183, label %sc_end_184
sc_rhs_183:
  %r932 = load ptr, ptr %r3
  %r933 = call i8 @bs_str_eq(ptr %r932, ptr @.str_165)
  %r934 = icmp ne i8 %r933, 0
  store i1 %r934, ptr %r928
  br label %sc_end_184
sc_end_184:
  %r935 = load i1, ptr %r928
  store i64 0, ptr %r936
  br i1 %r935, label %if_t_185, label %if_e_186
if_t_185:
  %r937 = load ptr, ptr %r6
  %r938 = load ptr, ptr %r4
  %r939 = getelementptr inbounds i8, ptr %r938, i64 24
  %r940 = load ptr, ptr %r939
  %r941 = getelementptr inbounds i64, ptr %r940, i64 0
  %r942 = load i64, ptr %r941
  %r943 = inttoptr i64 %r942 to ptr
  %r944 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r937, ptr %r943)
  store ptr %r944, ptr %r945
  %r946 = load ptr, ptr %r945
  %r947 = getelementptr inbounds i8, ptr %r946, i64 16
  %r948 = load ptr, ptr %r947
  %r949 = load ptr, ptr %r945
  %r950 = getelementptr inbounds i8, ptr %r949, i64 24
  %r951 = load ptr, ptr %r950
  %r952 = load ptr, ptr %r945
  %r953 = getelementptr inbounds i8, ptr %r952, i64 32
  %r954 = load ptr, ptr %r953
  %r955 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r948, ptr %r951, ptr %r954, ptr @.str_37)
  store ptr %r955, ptr %r956
  %r957 = load ptr, ptr %r956
  %r958 = getelementptr inbounds i8, ptr %r957, i64 16
  %r959 = load ptr, ptr %r958
  %r960 = load ptr, ptr %r4
  %r961 = getelementptr inbounds i8, ptr %r960, i64 24
  %r962 = load ptr, ptr %r961
  %r963 = getelementptr inbounds i64, ptr %r962, i64 1
  %r964 = load i64, ptr %r963
  %r965 = inttoptr i64 %r964 to ptr
  %r966 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r959, ptr %r965)
  store ptr %r966, ptr %r967
  %r968 = load ptr, ptr %r967
  %r969 = getelementptr inbounds i8, ptr %r968, i64 16
  %r970 = load ptr, ptr %r969
  %r971 = load ptr, ptr %r967
  %r972 = getelementptr inbounds i8, ptr %r971, i64 24
  %r973 = load ptr, ptr %r972
  %r974 = load ptr, ptr %r967
  %r975 = getelementptr inbounds i8, ptr %r974, i64 32
  %r976 = load ptr, ptr %r975
  %r977 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r970, ptr %r973, ptr %r976, ptr @.str_14)
  store ptr %r977, ptr %r978
  %r979 = load ptr, ptr %r978
  %r980 = getelementptr inbounds i8, ptr %r979, i64 16
  %r981 = load ptr, ptr %r980
  %r982 = getelementptr inbounds i8, ptr %r981, i64 16
  %r983 = load i64, ptr %r982
  %r984 = add i64 %r983, 1
  store i64 %r984, ptr %r985
  %r986 = load ptr, ptr %r978
  %r987 = getelementptr inbounds i8, ptr %r986, i64 16
  %r988 = load ptr, ptr %r987
  %r989 = call ptr @bs_record_reuse(ptr %r988, i64 21)
  %r990 = load i64, ptr %r985
  %r991 = getelementptr inbounds i8, ptr %r989, i64 16
  store i64 %r990, ptr %r991
  %r992 = load i64, ptr %r985
  %r993 = call ptr @bs_int_to_str(i64 %r992)
  %r994 = call ptr @bs_str_concat(ptr @.str_1, ptr %r993)
  %r995 = call ptr @bs_str_concat(ptr %r994, ptr @.str_166)
  %r996 = load ptr, ptr %r956
  %r997 = getelementptr inbounds i8, ptr %r996, i64 24
  %r998 = load ptr, ptr %r997
  %r999 = call ptr @bs_str_concat(ptr %r995, ptr %r998)
  %r1000 = call ptr @bs_str_concat(ptr %r999, ptr @.str_84)
  %r1001 = load ptr, ptr %r978
  %r1002 = getelementptr inbounds i8, ptr %r1001, i64 24
  %r1003 = load ptr, ptr %r1002
  %r1004 = call ptr @bs_str_concat(ptr %r1000, ptr %r1003)
  %r1005 = call ptr @bs_str_concat(ptr %r1004, ptr @.str_12)
  %r1006 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r989, ptr %r1005)
  store ptr %r1006, ptr %r6
  %r1007 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1008 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r1008)
  %r1009 = getelementptr inbounds i8, ptr %r1007, i64 16
  store ptr %r1008, ptr %r1009
  %r1010 = load i64, ptr %r985
  %r1011 = call ptr @bs_int_to_str(i64 %r1010)
  %r1012 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1011)
  call void @bs_inc_rc(ptr %r1012)
  %r1013 = getelementptr inbounds i8, ptr %r1007, i64 24
  store ptr %r1012, ptr %r1013
  call void @bs_inc_rc(ptr @.str_14)
  %r1014 = getelementptr inbounds i8, ptr %r1007, i64 32
  store ptr @.str_14, ptr %r1014
  call void @bs_inc_rc(ptr @.str_144)
  %r1015 = getelementptr inbounds i8, ptr %r1007, i64 40
  store ptr @.str_144, ptr %r1015
  %r1016 = load ptr, ptr %r978
  %r1017 = icmp ne ptr %r1016, %r1007
  br i1 %r1017, label %arc_d_188, label %arc_s_189
arc_d_188:
  call void @bs_dec_rc(ptr %r1016)
  br label %arc_s_189
arc_s_189:
  %r1018 = load ptr, ptr %r967
  %r1019 = icmp ne ptr %r1018, %r1007
  br i1 %r1019, label %arc_d_190, label %arc_s_191
arc_d_190:
  call void @bs_dec_rc(ptr %r1018)
  br label %arc_s_191
arc_s_191:
  %r1020 = load ptr, ptr %r956
  %r1021 = icmp ne ptr %r1020, %r1007
  br i1 %r1021, label %arc_d_192, label %arc_s_193
arc_d_192:
  call void @bs_dec_rc(ptr %r1020)
  br label %arc_s_193
arc_s_193:
  %r1022 = load ptr, ptr %r945
  %r1023 = icmp ne ptr %r1022, %r1007
  br i1 %r1023, label %arc_d_194, label %arc_s_195
arc_d_194:
  call void @bs_dec_rc(ptr %r1022)
  br label %arc_s_195
arc_s_195:
  %r1024 = load ptr, ptr %r6
  %r1025 = icmp ne ptr %r1024, %r1007
  br i1 %r1025, label %arc_d_196, label %arc_s_197
arc_d_196:
  call void @bs_dec_rc(ptr %r1024)
  br label %arc_s_197
arc_s_197:
  ret ptr %r1007
if_e_186:
  br label %if_x_187
if_x_187:
  %r1026 = load i64, ptr %r936
  %r1027 = inttoptr i64 %r1026 to ptr
  %r1029 = load ptr, ptr %r2
  %r1030 = call i8 @bs_str_eq(ptr %r1029, ptr @.str_154)
  %r1031 = icmp ne i8 %r1030, 0
  store i1 %r1031, ptr %r1028
  br i1 %r1031, label %sc_rhs_198, label %sc_end_199
sc_rhs_198:
  %r1032 = load ptr, ptr %r3
  %r1033 = call i8 @bs_str_eq(ptr %r1032, ptr @.str_167)
  %r1034 = icmp ne i8 %r1033, 0
  store i1 %r1034, ptr %r1028
  br label %sc_end_199
sc_end_199:
  %r1035 = load i1, ptr %r1028
  store i64 0, ptr %r1036
  br i1 %r1035, label %if_t_200, label %if_e_201
if_t_200:
  %r1037 = load ptr, ptr %r6
  %r1038 = load ptr, ptr %r4
  %r1039 = getelementptr inbounds i8, ptr %r1038, i64 24
  %r1040 = load ptr, ptr %r1039
  %r1041 = getelementptr inbounds i64, ptr %r1040, i64 0
  %r1042 = load i64, ptr %r1041
  %r1043 = inttoptr i64 %r1042 to ptr
  %r1044 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1037, ptr %r1043)
  store ptr %r1044, ptr %r1045
  %r1046 = load ptr, ptr %r1045
  %r1047 = getelementptr inbounds i8, ptr %r1046, i64 16
  %r1048 = load ptr, ptr %r1047
  %r1049 = load ptr, ptr %r1045
  %r1050 = getelementptr inbounds i8, ptr %r1049, i64 24
  %r1051 = load ptr, ptr %r1050
  %r1052 = load ptr, ptr %r1045
  %r1053 = getelementptr inbounds i8, ptr %r1052, i64 32
  %r1054 = load ptr, ptr %r1053
  %r1055 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1048, ptr %r1051, ptr %r1054, ptr @.str_37)
  store ptr %r1055, ptr %r1056
  %r1057 = load ptr, ptr %r1056
  %r1058 = getelementptr inbounds i8, ptr %r1057, i64 16
  %r1059 = load ptr, ptr %r1058
  %r1060 = load ptr, ptr %r1056
  %r1061 = getelementptr inbounds i8, ptr %r1060, i64 24
  %r1062 = load ptr, ptr %r1061
  %r1063 = call ptr @bs_str_concat(ptr @.str_168, ptr %r1062)
  %r1064 = call ptr @bs_str_concat(ptr %r1063, ptr @.str_12)
  %r1065 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1059, ptr %r1064)
  store ptr %r1065, ptr %r6
  %r1066 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1067 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r1067)
  %r1068 = getelementptr inbounds i8, ptr %r1066, i64 16
  store ptr %r1067, ptr %r1068
  call void @bs_inc_rc(ptr @.str_111)
  %r1069 = getelementptr inbounds i8, ptr %r1066, i64 24
  store ptr @.str_111, ptr %r1069
  call void @bs_inc_rc(ptr @.str_37)
  %r1070 = getelementptr inbounds i8, ptr %r1066, i64 32
  store ptr @.str_37, ptr %r1070
  call void @bs_inc_rc(ptr @.str_112)
  %r1071 = getelementptr inbounds i8, ptr %r1066, i64 40
  store ptr @.str_112, ptr %r1071
  %r1072 = load ptr, ptr %r1056
  %r1073 = icmp ne ptr %r1072, %r1066
  br i1 %r1073, label %arc_d_203, label %arc_s_204
arc_d_203:
  call void @bs_dec_rc(ptr %r1072)
  br label %arc_s_204
arc_s_204:
  %r1074 = load ptr, ptr %r1045
  %r1075 = icmp ne ptr %r1074, %r1066
  br i1 %r1075, label %arc_d_205, label %arc_s_206
arc_d_205:
  call void @bs_dec_rc(ptr %r1074)
  br label %arc_s_206
arc_s_206:
  %r1076 = load ptr, ptr %r6
  %r1077 = icmp ne ptr %r1076, %r1066
  br i1 %r1077, label %arc_d_207, label %arc_s_208
arc_d_207:
  call void @bs_dec_rc(ptr %r1076)
  br label %arc_s_208
arc_s_208:
  ret ptr %r1066
if_e_201:
  br label %if_x_202
if_x_202:
  %r1078 = load i64, ptr %r1036
  %r1079 = inttoptr i64 %r1078 to ptr
  %r1081 = load ptr, ptr %r2
  %r1082 = call i8 @bs_str_eq(ptr %r1081, ptr @.str_169)
  %r1083 = icmp ne i8 %r1082, 0
  store i1 %r1083, ptr %r1080
  br i1 %r1083, label %sc_rhs_209, label %sc_end_210
sc_rhs_209:
  %r1084 = load ptr, ptr %r3
  %r1085 = call i8 @bs_str_eq(ptr %r1084, ptr @.str_170)
  %r1086 = icmp ne i8 %r1085, 0
  store i1 %r1086, ptr %r1080
  br label %sc_end_210
sc_end_210:
  %r1087 = load i1, ptr %r1080
  store i64 0, ptr %r1088
  br i1 %r1087, label %if_t_211, label %if_e_212
if_t_211:
  %r1089 = load ptr, ptr %r6
  %r1090 = load ptr, ptr %r4
  %r1091 = getelementptr inbounds i8, ptr %r1090, i64 24
  %r1092 = load ptr, ptr %r1091
  %r1093 = getelementptr inbounds i64, ptr %r1092, i64 0
  %r1094 = load i64, ptr %r1093
  %r1095 = inttoptr i64 %r1094 to ptr
  %r1096 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1089, ptr %r1095)
  store ptr %r1096, ptr %r1097
  %r1098 = load ptr, ptr %r1097
  %r1099 = getelementptr inbounds i8, ptr %r1098, i64 16
  %r1100 = load ptr, ptr %r1099
  %r1101 = load ptr, ptr %r1097
  %r1102 = getelementptr inbounds i8, ptr %r1101, i64 24
  %r1103 = load ptr, ptr %r1102
  %r1104 = load ptr, ptr %r1097
  %r1105 = getelementptr inbounds i8, ptr %r1104, i64 32
  %r1106 = load ptr, ptr %r1105
  %r1107 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1100, ptr %r1103, ptr %r1106, ptr @.str_14)
  store ptr %r1107, ptr %r1108
  %r1109 = load ptr, ptr %r1108
  %r1110 = getelementptr inbounds i8, ptr %r1109, i64 16
  %r1111 = load ptr, ptr %r1110
  %r1112 = load ptr, ptr %r4
  %r1113 = getelementptr inbounds i8, ptr %r1112, i64 24
  %r1114 = load ptr, ptr %r1113
  %r1115 = getelementptr inbounds i64, ptr %r1114, i64 1
  %r1116 = load i64, ptr %r1115
  %r1117 = inttoptr i64 %r1116 to ptr
  %r1118 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1111, ptr %r1117)
  store ptr %r1118, ptr %r1119
  %r1120 = load ptr, ptr %r1119
  %r1121 = getelementptr inbounds i8, ptr %r1120, i64 16
  %r1122 = load ptr, ptr %r1121
  %r1123 = load ptr, ptr %r1119
  %r1124 = getelementptr inbounds i8, ptr %r1123, i64 24
  %r1125 = load ptr, ptr %r1124
  %r1126 = load ptr, ptr %r1119
  %r1127 = getelementptr inbounds i8, ptr %r1126, i64 32
  %r1128 = load ptr, ptr %r1127
  %r1129 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1122, ptr %r1125, ptr %r1128, ptr @.str_14)
  store ptr %r1129, ptr %r1130
  %r1131 = load ptr, ptr %r1130
  %r1132 = getelementptr inbounds i8, ptr %r1131, i64 16
  %r1133 = load ptr, ptr %r1132
  %r1134 = getelementptr inbounds i8, ptr %r1133, i64 16
  %r1135 = load i64, ptr %r1134
  %r1136 = add i64 %r1135, 1
  store i64 %r1136, ptr %r1137
  %r1138 = load ptr, ptr %r1130
  %r1139 = getelementptr inbounds i8, ptr %r1138, i64 16
  %r1140 = load ptr, ptr %r1139
  %r1141 = call ptr @bs_record_reuse(ptr %r1140, i64 21)
  %r1142 = load i64, ptr %r1137
  %r1143 = getelementptr inbounds i8, ptr %r1141, i64 16
  store i64 %r1142, ptr %r1143
  %r1144 = load i64, ptr %r1137
  %r1145 = call ptr @bs_int_to_str(i64 %r1144)
  %r1146 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1145)
  %r1147 = call ptr @bs_str_concat(ptr %r1146, ptr @.str_171)
  %r1148 = load ptr, ptr %r1108
  %r1149 = getelementptr inbounds i8, ptr %r1148, i64 24
  %r1150 = load ptr, ptr %r1149
  %r1151 = call ptr @bs_str_concat(ptr %r1147, ptr %r1150)
  %r1152 = call ptr @bs_str_concat(ptr %r1151, ptr @.str_84)
  %r1153 = load ptr, ptr %r1130
  %r1154 = getelementptr inbounds i8, ptr %r1153, i64 24
  %r1155 = load ptr, ptr %r1154
  %r1156 = call ptr @bs_str_concat(ptr %r1152, ptr %r1155)
  %r1157 = call ptr @bs_str_concat(ptr %r1156, ptr @.str_12)
  %r1158 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1141, ptr %r1157)
  store ptr %r1158, ptr %r6
  %r1159 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1160 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r1160)
  %r1161 = getelementptr inbounds i8, ptr %r1159, i64 16
  store ptr %r1160, ptr %r1161
  %r1162 = load i64, ptr %r1137
  %r1163 = call ptr @bs_int_to_str(i64 %r1162)
  %r1164 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1163)
  call void @bs_inc_rc(ptr %r1164)
  %r1165 = getelementptr inbounds i8, ptr %r1159, i64 24
  store ptr %r1164, ptr %r1165
  call void @bs_inc_rc(ptr @.str_14)
  %r1166 = getelementptr inbounds i8, ptr %r1159, i64 32
  store ptr @.str_14, ptr %r1166
  call void @bs_inc_rc(ptr @.str_141)
  %r1167 = getelementptr inbounds i8, ptr %r1159, i64 40
  store ptr @.str_141, ptr %r1167
  %r1168 = load ptr, ptr %r1130
  %r1169 = icmp ne ptr %r1168, %r1159
  br i1 %r1169, label %arc_d_214, label %arc_s_215
arc_d_214:
  call void @bs_dec_rc(ptr %r1168)
  br label %arc_s_215
arc_s_215:
  %r1170 = load ptr, ptr %r1119
  %r1171 = icmp ne ptr %r1170, %r1159
  br i1 %r1171, label %arc_d_216, label %arc_s_217
arc_d_216:
  call void @bs_dec_rc(ptr %r1170)
  br label %arc_s_217
arc_s_217:
  %r1172 = load ptr, ptr %r1108
  %r1173 = icmp ne ptr %r1172, %r1159
  br i1 %r1173, label %arc_d_218, label %arc_s_219
arc_d_218:
  call void @bs_dec_rc(ptr %r1172)
  br label %arc_s_219
arc_s_219:
  %r1174 = load ptr, ptr %r1097
  %r1175 = icmp ne ptr %r1174, %r1159
  br i1 %r1175, label %arc_d_220, label %arc_s_221
arc_d_220:
  call void @bs_dec_rc(ptr %r1174)
  br label %arc_s_221
arc_s_221:
  %r1176 = load ptr, ptr %r6
  %r1177 = icmp ne ptr %r1176, %r1159
  br i1 %r1177, label %arc_d_222, label %arc_s_223
arc_d_222:
  call void @bs_dec_rc(ptr %r1176)
  br label %arc_s_223
arc_s_223:
  ret ptr %r1159
if_e_212:
  br label %if_x_213
if_x_213:
  %r1178 = load i64, ptr %r1088
  %r1179 = inttoptr i64 %r1178 to ptr
  %r1181 = load ptr, ptr %r2
  %r1182 = call i8 @bs_str_eq(ptr %r1181, ptr @.str_172)
  %r1183 = icmp ne i8 %r1182, 0
  store i1 %r1183, ptr %r1180
  br i1 %r1183, label %sc_rhs_224, label %sc_end_225
sc_rhs_224:
  %r1184 = load ptr, ptr %r3
  %r1185 = call i8 @bs_str_eq(ptr %r1184, ptr @.str_173)
  %r1186 = icmp ne i8 %r1185, 0
  store i1 %r1186, ptr %r1180
  br label %sc_end_225
sc_end_225:
  %r1187 = load i1, ptr %r1180
  store i64 0, ptr %r1188
  br i1 %r1187, label %if_t_226, label %if_e_227
if_t_226:
  %r1189 = load ptr, ptr %r6
  %r1190 = load ptr, ptr %r4
  %r1191 = getelementptr inbounds i8, ptr %r1190, i64 24
  %r1192 = load ptr, ptr %r1191
  %r1193 = getelementptr inbounds i64, ptr %r1192, i64 0
  %r1194 = load i64, ptr %r1193
  %r1195 = inttoptr i64 %r1194 to ptr
  %r1196 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1189, ptr %r1195)
  store ptr %r1196, ptr %r1197
  %r1198 = load ptr, ptr %r1197
  %r1199 = getelementptr inbounds i8, ptr %r1198, i64 16
  %r1200 = load ptr, ptr %r1199
  %r1201 = load ptr, ptr %r1197
  %r1202 = getelementptr inbounds i8, ptr %r1201, i64 24
  %r1203 = load ptr, ptr %r1202
  %r1204 = load ptr, ptr %r1197
  %r1205 = getelementptr inbounds i8, ptr %r1204, i64 32
  %r1206 = load ptr, ptr %r1205
  %r1207 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1200, ptr %r1203, ptr %r1206, ptr @.str_14)
  store ptr %r1207, ptr %r1208
  %r1209 = load ptr, ptr %r1208
  %r1210 = getelementptr inbounds i8, ptr %r1209, i64 16
  %r1211 = load ptr, ptr %r1210
  %r1212 = getelementptr inbounds i8, ptr %r1211, i64 16
  %r1213 = load i64, ptr %r1212
  %r1214 = add i64 %r1213, 1
  store i64 %r1214, ptr %r1215
  %r1216 = load ptr, ptr %r1208
  %r1217 = getelementptr inbounds i8, ptr %r1216, i64 16
  %r1218 = load ptr, ptr %r1217
  %r1219 = call ptr @bs_record_reuse(ptr %r1218, i64 21)
  %r1220 = load i64, ptr %r1215
  %r1221 = getelementptr inbounds i8, ptr %r1219, i64 16
  store i64 %r1220, ptr %r1221
  %r1222 = load i64, ptr %r1215
  %r1223 = call ptr @bs_int_to_str(i64 %r1222)
  %r1224 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1223)
  %r1225 = call ptr @bs_str_concat(ptr %r1224, ptr @.str_174)
  %r1226 = load ptr, ptr %r1208
  %r1227 = getelementptr inbounds i8, ptr %r1226, i64 24
  %r1228 = load ptr, ptr %r1227
  %r1229 = call ptr @bs_str_concat(ptr %r1225, ptr %r1228)
  %r1230 = call ptr @bs_str_concat(ptr %r1229, ptr @.str_12)
  %r1231 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1219, ptr %r1230)
  store ptr %r1231, ptr %r6
  %r1232 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1233 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r1233)
  %r1234 = getelementptr inbounds i8, ptr %r1232, i64 16
  store ptr %r1233, ptr %r1234
  %r1235 = load i64, ptr %r1215
  %r1236 = call ptr @bs_int_to_str(i64 %r1235)
  %r1237 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1236)
  call void @bs_inc_rc(ptr %r1237)
  %r1238 = getelementptr inbounds i8, ptr %r1232, i64 24
  store ptr %r1237, ptr %r1238
  call void @bs_inc_rc(ptr @.str_14)
  %r1239 = getelementptr inbounds i8, ptr %r1232, i64 32
  store ptr @.str_14, ptr %r1239
  call void @bs_inc_rc(ptr @.str_115)
  %r1240 = getelementptr inbounds i8, ptr %r1232, i64 40
  store ptr @.str_115, ptr %r1240
  %r1241 = load ptr, ptr %r1208
  %r1242 = icmp ne ptr %r1241, %r1232
  br i1 %r1242, label %arc_d_229, label %arc_s_230
arc_d_229:
  call void @bs_dec_rc(ptr %r1241)
  br label %arc_s_230
arc_s_230:
  %r1243 = load ptr, ptr %r1197
  %r1244 = icmp ne ptr %r1243, %r1232
  br i1 %r1244, label %arc_d_231, label %arc_s_232
arc_d_231:
  call void @bs_dec_rc(ptr %r1243)
  br label %arc_s_232
arc_s_232:
  %r1245 = load ptr, ptr %r6
  %r1246 = icmp ne ptr %r1245, %r1232
  br i1 %r1246, label %arc_d_233, label %arc_s_234
arc_d_233:
  call void @bs_dec_rc(ptr %r1245)
  br label %arc_s_234
arc_s_234:
  ret ptr %r1232
if_e_227:
  br label %if_x_228
if_x_228:
  %r1247 = load i64, ptr %r1188
  %r1248 = inttoptr i64 %r1247 to ptr
  %r1250 = load ptr, ptr %r2
  %r1251 = call i8 @bs_str_eq(ptr %r1250, ptr @.str_175)
  %r1252 = icmp ne i8 %r1251, 0
  store i1 %r1252, ptr %r1249
  br i1 %r1252, label %sc_rhs_235, label %sc_end_236
sc_rhs_235:
  %r1253 = load ptr, ptr %r3
  %r1254 = call i8 @bs_str_eq(ptr %r1253, ptr @.str_173)
  %r1255 = icmp ne i8 %r1254, 0
  store i1 %r1255, ptr %r1249
  br label %sc_end_236
sc_end_236:
  %r1256 = load i1, ptr %r1249
  store i64 0, ptr %r1257
  br i1 %r1256, label %if_t_237, label %if_e_238
if_t_237:
  %r1258 = load ptr, ptr %r6
  %r1259 = load ptr, ptr %r4
  %r1260 = getelementptr inbounds i8, ptr %r1259, i64 24
  %r1261 = load ptr, ptr %r1260
  %r1262 = getelementptr inbounds i64, ptr %r1261, i64 0
  %r1263 = load i64, ptr %r1262
  %r1264 = inttoptr i64 %r1263 to ptr
  %r1265 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1258, ptr %r1264)
  store ptr %r1265, ptr %r1266
  %r1267 = load ptr, ptr %r1266
  %r1268 = getelementptr inbounds i8, ptr %r1267, i64 16
  %r1269 = load ptr, ptr %r1268
  %r1270 = load ptr, ptr %r1266
  %r1271 = getelementptr inbounds i8, ptr %r1270, i64 24
  %r1272 = load ptr, ptr %r1271
  %r1273 = load ptr, ptr %r1266
  %r1274 = getelementptr inbounds i8, ptr %r1273, i64 32
  %r1275 = load ptr, ptr %r1274
  %r1276 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1269, ptr %r1272, ptr %r1275, ptr @.str_14)
  store ptr %r1276, ptr %r1277
  %r1278 = load ptr, ptr %r1277
  %r1279 = getelementptr inbounds i8, ptr %r1278, i64 16
  %r1280 = load ptr, ptr %r1279
  %r1281 = getelementptr inbounds i8, ptr %r1280, i64 16
  %r1282 = load i64, ptr %r1281
  %r1283 = add i64 %r1282, 1
  store i64 %r1283, ptr %r1284
  %r1285 = load ptr, ptr %r1277
  %r1286 = getelementptr inbounds i8, ptr %r1285, i64 16
  %r1287 = load ptr, ptr %r1286
  %r1288 = call ptr @bs_record_reuse(ptr %r1287, i64 21)
  %r1289 = load i64, ptr %r1284
  %r1290 = getelementptr inbounds i8, ptr %r1288, i64 16
  store i64 %r1289, ptr %r1290
  %r1291 = load i64, ptr %r1284
  %r1292 = call ptr @bs_int_to_str(i64 %r1291)
  %r1293 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1292)
  %r1294 = call ptr @bs_str_concat(ptr %r1293, ptr @.str_176)
  %r1295 = load ptr, ptr %r1277
  %r1296 = getelementptr inbounds i8, ptr %r1295, i64 24
  %r1297 = load ptr, ptr %r1296
  %r1298 = call ptr @bs_str_concat(ptr %r1294, ptr %r1297)
  %r1299 = call ptr @bs_str_concat(ptr %r1298, ptr @.str_12)
  %r1300 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1288, ptr %r1299)
  store ptr %r1300, ptr %r6
  %r1301 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1302 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r1302)
  %r1303 = getelementptr inbounds i8, ptr %r1301, i64 16
  store ptr %r1302, ptr %r1303
  %r1304 = load i64, ptr %r1284
  %r1305 = call ptr @bs_int_to_str(i64 %r1304)
  %r1306 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1305)
  call void @bs_inc_rc(ptr %r1306)
  %r1307 = getelementptr inbounds i8, ptr %r1301, i64 24
  store ptr %r1306, ptr %r1307
  call void @bs_inc_rc(ptr @.str_14)
  %r1308 = getelementptr inbounds i8, ptr %r1301, i64 32
  store ptr @.str_14, ptr %r1308
  call void @bs_inc_rc(ptr @.str_141)
  %r1309 = getelementptr inbounds i8, ptr %r1301, i64 40
  store ptr @.str_141, ptr %r1309
  %r1310 = load ptr, ptr %r1277
  %r1311 = icmp ne ptr %r1310, %r1301
  br i1 %r1311, label %arc_d_240, label %arc_s_241
arc_d_240:
  call void @bs_dec_rc(ptr %r1310)
  br label %arc_s_241
arc_s_241:
  %r1312 = load ptr, ptr %r1266
  %r1313 = icmp ne ptr %r1312, %r1301
  br i1 %r1313, label %arc_d_242, label %arc_s_243
arc_d_242:
  call void @bs_dec_rc(ptr %r1312)
  br label %arc_s_243
arc_s_243:
  %r1314 = load ptr, ptr %r6
  %r1315 = icmp ne ptr %r1314, %r1301
  br i1 %r1315, label %arc_d_244, label %arc_s_245
arc_d_244:
  call void @bs_dec_rc(ptr %r1314)
  br label %arc_s_245
arc_s_245:
  ret ptr %r1301
if_e_238:
  br label %if_x_239
if_x_239:
  %r1316 = load i64, ptr %r1257
  %r1317 = inttoptr i64 %r1316 to ptr
  %r1319 = load ptr, ptr %r2
  %r1320 = call i8 @bs_str_eq(ptr %r1319, ptr @.str_175)
  %r1321 = icmp ne i8 %r1320, 0
  store i1 %r1321, ptr %r1318
  br i1 %r1321, label %sc_rhs_246, label %sc_end_247
sc_rhs_246:
  %r1322 = load ptr, ptr %r3
  %r1323 = call i8 @bs_str_eq(ptr %r1322, ptr @.str_177)
  %r1324 = icmp ne i8 %r1323, 0
  store i1 %r1324, ptr %r1318
  br label %sc_end_247
sc_end_247:
  %r1325 = load i1, ptr %r1318
  store i64 0, ptr %r1326
  br i1 %r1325, label %if_t_248, label %if_e_249
if_t_248:
  %r1327 = load ptr, ptr %r6
  %r1328 = load ptr, ptr %r4
  %r1329 = getelementptr inbounds i8, ptr %r1328, i64 24
  %r1330 = load ptr, ptr %r1329
  %r1331 = getelementptr inbounds i64, ptr %r1330, i64 0
  %r1332 = load i64, ptr %r1331
  %r1333 = inttoptr i64 %r1332 to ptr
  %r1334 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1327, ptr %r1333)
  store ptr %r1334, ptr %r1335
  %r1336 = load ptr, ptr %r1335
  %r1337 = getelementptr inbounds i8, ptr %r1336, i64 16
  %r1338 = load ptr, ptr %r1337
  %r1339 = load ptr, ptr %r1335
  %r1340 = getelementptr inbounds i8, ptr %r1339, i64 24
  %r1341 = load ptr, ptr %r1340
  %r1342 = load ptr, ptr %r1335
  %r1343 = getelementptr inbounds i8, ptr %r1342, i64 32
  %r1344 = load ptr, ptr %r1343
  %r1345 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1338, ptr %r1341, ptr %r1344, ptr @.str_14)
  store ptr %r1345, ptr %r1346
  %r1347 = load ptr, ptr %r1346
  %r1348 = getelementptr inbounds i8, ptr %r1347, i64 16
  %r1349 = load ptr, ptr %r1348
  %r1350 = load ptr, ptr %r4
  %r1351 = getelementptr inbounds i8, ptr %r1350, i64 24
  %r1352 = load ptr, ptr %r1351
  %r1353 = getelementptr inbounds i64, ptr %r1352, i64 1
  %r1354 = load i64, ptr %r1353
  %r1355 = inttoptr i64 %r1354 to ptr
  %r1356 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1349, ptr %r1355)
  store ptr %r1356, ptr %r1357
  %r1358 = load ptr, ptr %r1357
  %r1359 = getelementptr inbounds i8, ptr %r1358, i64 16
  %r1360 = load ptr, ptr %r1359
  %r1361 = load ptr, ptr %r1357
  %r1362 = getelementptr inbounds i8, ptr %r1361, i64 24
  %r1363 = load ptr, ptr %r1362
  %r1364 = load ptr, ptr %r1357
  %r1365 = getelementptr inbounds i8, ptr %r1364, i64 32
  %r1366 = load ptr, ptr %r1365
  %r1367 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1360, ptr %r1363, ptr %r1366, ptr @.str_14)
  store ptr %r1367, ptr %r1368
  %r1369 = load ptr, ptr %r1368
  %r1370 = getelementptr inbounds i8, ptr %r1369, i64 16
  %r1371 = load ptr, ptr %r1370
  %r1372 = getelementptr inbounds i8, ptr %r1371, i64 16
  %r1373 = load i64, ptr %r1372
  %r1374 = add i64 %r1373, 1
  store i64 %r1374, ptr %r1375
  %r1376 = load ptr, ptr %r1368
  %r1377 = getelementptr inbounds i8, ptr %r1376, i64 16
  %r1378 = load ptr, ptr %r1377
  %r1379 = call ptr @bs_record_reuse(ptr %r1378, i64 21)
  %r1380 = load i64, ptr %r1375
  %r1381 = getelementptr inbounds i8, ptr %r1379, i64 16
  store i64 %r1380, ptr %r1381
  %r1382 = load i64, ptr %r1375
  %r1383 = call ptr @bs_int_to_str(i64 %r1382)
  %r1384 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1383)
  %r1385 = call ptr @bs_str_concat(ptr %r1384, ptr @.str_178)
  %r1386 = load ptr, ptr %r1346
  %r1387 = getelementptr inbounds i8, ptr %r1386, i64 24
  %r1388 = load ptr, ptr %r1387
  %r1389 = call ptr @bs_str_concat(ptr %r1385, ptr %r1388)
  %r1390 = call ptr @bs_str_concat(ptr %r1389, ptr @.str_84)
  %r1391 = load ptr, ptr %r1368
  %r1392 = getelementptr inbounds i8, ptr %r1391, i64 24
  %r1393 = load ptr, ptr %r1392
  %r1394 = call ptr @bs_str_concat(ptr %r1390, ptr %r1393)
  %r1395 = call ptr @bs_str_concat(ptr %r1394, ptr @.str_12)
  %r1396 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1379, ptr %r1395)
  store ptr %r1396, ptr %r6
  %r1397 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1398 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r1398)
  %r1399 = getelementptr inbounds i8, ptr %r1397, i64 16
  store ptr %r1398, ptr %r1399
  %r1400 = load i64, ptr %r1375
  %r1401 = call ptr @bs_int_to_str(i64 %r1400)
  %r1402 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1401)
  call void @bs_inc_rc(ptr %r1402)
  %r1403 = getelementptr inbounds i8, ptr %r1397, i64 24
  store ptr %r1402, ptr %r1403
  call void @bs_inc_rc(ptr @.str_14)
  %r1404 = getelementptr inbounds i8, ptr %r1397, i64 32
  store ptr @.str_14, ptr %r1404
  call void @bs_inc_rc(ptr @.str_141)
  %r1405 = getelementptr inbounds i8, ptr %r1397, i64 40
  store ptr @.str_141, ptr %r1405
  %r1406 = load ptr, ptr %r1368
  %r1407 = icmp ne ptr %r1406, %r1397
  br i1 %r1407, label %arc_d_251, label %arc_s_252
arc_d_251:
  call void @bs_dec_rc(ptr %r1406)
  br label %arc_s_252
arc_s_252:
  %r1408 = load ptr, ptr %r1357
  %r1409 = icmp ne ptr %r1408, %r1397
  br i1 %r1409, label %arc_d_253, label %arc_s_254
arc_d_253:
  call void @bs_dec_rc(ptr %r1408)
  br label %arc_s_254
arc_s_254:
  %r1410 = load ptr, ptr %r1346
  %r1411 = icmp ne ptr %r1410, %r1397
  br i1 %r1411, label %arc_d_255, label %arc_s_256
arc_d_255:
  call void @bs_dec_rc(ptr %r1410)
  br label %arc_s_256
arc_s_256:
  %r1412 = load ptr, ptr %r1335
  %r1413 = icmp ne ptr %r1412, %r1397
  br i1 %r1413, label %arc_d_257, label %arc_s_258
arc_d_257:
  call void @bs_dec_rc(ptr %r1412)
  br label %arc_s_258
arc_s_258:
  %r1414 = load ptr, ptr %r6
  %r1415 = icmp ne ptr %r1414, %r1397
  br i1 %r1415, label %arc_d_259, label %arc_s_260
arc_d_259:
  call void @bs_dec_rc(ptr %r1414)
  br label %arc_s_260
arc_s_260:
  ret ptr %r1397
if_e_249:
  br label %if_x_250
if_x_250:
  %r1416 = load i64, ptr %r1326
  %r1417 = inttoptr i64 %r1416 to ptr
  %r1418 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1419 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r1419)
  %r1420 = getelementptr inbounds i8, ptr %r1418, i64 16
  store ptr %r1419, ptr %r1420
  call void @bs_inc_rc(ptr @.str_111)
  %r1421 = getelementptr inbounds i8, ptr %r1418, i64 24
  store ptr @.str_111, ptr %r1421
  call void @bs_inc_rc(ptr @.str_37)
  %r1422 = getelementptr inbounds i8, ptr %r1418, i64 32
  store ptr @.str_37, ptr %r1422
  call void @bs_inc_rc(ptr @.str_57)
  %r1423 = getelementptr inbounds i8, ptr %r1418, i64 40
  store ptr @.str_57, ptr %r1423
  %r1424 = load ptr, ptr %r6
  %r1425 = icmp ne ptr %r1424, %r1418
  br i1 %r1425, label %arc_d_261, label %arc_s_262
arc_d_261:
  call void @bs_dec_rc(ptr %r1424)
  br label %arc_s_262
arc_s_262:
  ret ptr %r1418
}

define ptr @bs_fn_core_llvm_ir_bs_emit_call(ptr %arg_ctx, ptr %arg_callee, ptr %arg_args) {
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
  %r31 = alloca i1
  %r32 = alloca i1
  %r33 = alloca i1
  %r34 = alloca i1
  %r35 = alloca i1
  %r63 = alloca i64
  %r73 = alloca i1
  %r81 = alloca i64
  %r86 = alloca i64
  %r109 = alloca i1
  %r117 = alloca i64
  %r122 = alloca i64
  %r145 = alloca i1
  %r153 = alloca i64
  %r162 = alloca ptr
  %r173 = alloca ptr
  %r180 = alloca i64
  %r187 = alloca i64
  %r232 = alloca i1
  %r240 = alloca i64
  %r249 = alloca ptr
  %r260 = alloca ptr
  %r267 = alloca i64
  %r301 = alloca i1
  %r305 = alloca i1
  %r306 = alloca i1
  %r307 = alloca i1
  %r324 = alloca i64
  %r333 = alloca ptr
  %r344 = alloca ptr
  %r355 = alloca ptr
  %r366 = alloca ptr
  %r368 = alloca i64
  %r381 = alloca ptr
  %r383 = alloca i64
  %r396 = alloca ptr
  %r403 = alloca i64
  %r454 = alloca i1
  %r462 = alloca i64
  %r471 = alloca ptr
  %r482 = alloca ptr
  %r489 = alloca i64
  %r523 = alloca i1
  %r531 = alloca i64
  %r540 = alloca ptr
  %r551 = alloca ptr
  %r562 = alloca ptr
  %r573 = alloca ptr
  %r580 = alloca i64
  %r623 = alloca i1
  %r631 = alloca i64
  %r640 = alloca ptr
  %r651 = alloca ptr
  %r658 = alloca i64
  %r692 = alloca i1
  %r700 = alloca i64
  %r709 = alloca ptr
  %r720 = alloca ptr
  %r727 = alloca i64
  %r734 = alloca i64
  %r784 = alloca i1
  %r792 = alloca i64
  %r801 = alloca ptr
  %r812 = alloca ptr
  %r819 = alloca i64
  %r853 = alloca i1
  %r861 = alloca i64
  %r870 = alloca ptr
  %r881 = alloca ptr
  %r888 = alloca i64
  %r895 = alloca i64
  %r902 = alloca i64
  %r962 = alloca i1
  %r970 = alloca i64
  %r979 = alloca ptr
  %r990 = alloca ptr
  %r997 = alloca i64
  %r1031 = alloca i1
  %r1039 = alloca i64
  %r1048 = alloca ptr
  %r1059 = alloca ptr
  %r1066 = alloca i64
  %r1073 = alloca i64
  %r1080 = alloca i64
  %r1140 = alloca i1
  %r1148 = alloca i64
  %r1155 = alloca i64
  %r1161 = alloca ptr
  %r1163 = alloca i64
  %r1168 = alloca i64
  %r1173 = alloca i64
  %r1176 = alloca i64
  %r1194 = alloca i64
  %r1207 = alloca ptr
  %r1218 = alloca ptr
  %r1222 = alloca i64
  %r1229 = alloca i64
  %r1277 = alloca i64
  %r1286 = alloca ptr
  %r1297 = alloca ptr
  %r1304 = alloca i64
  %r1344 = alloca i1
  %r1352 = alloca i64
  %r1357 = alloca i64
  %r1380 = alloca i1
  %r1388 = alloca i64
  %r1393 = alloca i64
  %r1416 = alloca i1
  %r1424 = alloca i64
  %r1433 = alloca ptr
  %r1444 = alloca ptr
  %r1451 = alloca i64
  %r1457 = alloca ptr
  %r1467 = alloca ptr
  %r1476 = alloca ptr
  %r1483 = alloca i64
  %r1522 = alloca i1
  %r1526 = alloca i1
  %r1527 = alloca i1
  %r1528 = alloca i1
  %r1529 = alloca i1
  %r1550 = alloca i64
  %r1559 = alloca ptr
  %r1570 = alloca ptr
  %r1572 = alloca i64
  %r1588 = alloca ptr
  %r1595 = alloca i64
  %r1634 = alloca i1
  %r1638 = alloca i1
  %r1647 = alloca i64
  %r1656 = alloca ptr
  %r1667 = alloca ptr
  %r1678 = alloca ptr
  %r1689 = alloca ptr
  %r1700 = alloca ptr
  %r1711 = alloca ptr
  %r1722 = alloca ptr
  %r1733 = alloca ptr
  %r1744 = alloca ptr
  %r1755 = alloca ptr
  %r1759 = alloca i64
  %r1764 = alloca ptr
  %r1771 = alloca i64
  %r1846 = alloca i1
  %r1850 = alloca i1
  %r1851 = alloca i1
  %r1864 = alloca i64
  %r1873 = alloca ptr
  %r1884 = alloca ptr
  %r1895 = alloca ptr
  %r1906 = alloca ptr
  %r1917 = alloca ptr
  %r1928 = alloca ptr
  %r1939 = alloca ptr
  %r1950 = alloca ptr
  %r1961 = alloca ptr
  %r1972 = alloca ptr
  %r1976 = alloca i64
  %r1981 = alloca i64
  %r1989 = alloca ptr
  %r1996 = alloca i64
  %r2071 = alloca i1
  %r2079 = alloca i64
  %r2088 = alloca ptr
  %r2099 = alloca ptr
  %r2110 = alloca ptr
  %r2121 = alloca ptr
  %r2132 = alloca ptr
  %r2143 = alloca ptr
  %r2154 = alloca ptr
  %r2165 = alloca ptr
  %r2220 = alloca ptr
  %r2227 = alloca i64
  %r2236 = alloca i64
  %r2240 = alloca i64
  %r2254 = alloca i64
  %r2261 = alloca ptr
  %r2265 = alloca i1
  %r2275 = alloca i64
  %r2280 = alloca i64
  %r2310 = alloca i1
  %r2320 = alloca i64
  %r2325 = alloca i64
  %r2363 = alloca ptr
  %r2370 = alloca i64
  %r2376 = alloca i64
  %r2381 = alloca i64
  %r2418 = alloca i64
  %r2423 = alloca i64
  %r2459 = alloca i64
  %r2464 = alloca i64
  %r2469 = alloca i64
  %r2521 = alloca i1
  %r2531 = alloca i64
  %r2540 = alloca ptr
  %r2551 = alloca ptr
  %r2558 = alloca i64
  %r2601 = alloca i1
  %r2611 = alloca i64
  %r2620 = alloca ptr
  %r2631 = alloca ptr
  %r2642 = alloca ptr
  %r2653 = alloca ptr
  %r2660 = alloca i64
  %r2712 = alloca i1
  %r2722 = alloca i64
  %r2731 = alloca ptr
  %r2742 = alloca ptr
  %r2749 = alloca i64
  %r2756 = alloca i64
  %r2810 = alloca i1
  %r2820 = alloca i64
  %r2829 = alloca ptr
  %r2840 = alloca ptr
  %r2847 = alloca i64
  %r2890 = alloca i1
  %r2900 = alloca i64
  %r2905 = alloca i64
  %r2937 = alloca i1
  %r2947 = alloca i64
  %r2956 = alloca ptr
  %r2967 = alloca ptr
  %r2974 = alloca i64
  %r2981 = alloca i64
  %r2988 = alloca i64
  %r2995 = alloca i64
  %r3067 = alloca i1
  %r3077 = alloca i64
  %r3086 = alloca ptr
  %r3097 = alloca ptr
  %r3108 = alloca ptr
  %r3119 = alloca ptr
  %r3126 = alloca i64
  %r3133 = alloca i64
  %r3140 = alloca i64
  %r3214 = alloca i1
  %r3224 = alloca i64
  %r3233 = alloca ptr
  %r3244 = alloca ptr
  %r3251 = alloca i64
  %r3258 = alloca i64
  %r3265 = alloca i64
  %r3272 = alloca i64
  %r3344 = alloca i1
  %r3354 = alloca i64
  %r3363 = alloca ptr
  %r3374 = alloca ptr
  %r3385 = alloca ptr
  %r3396 = alloca ptr
  %r3403 = alloca i64
  %r3410 = alloca i64
  %r3417 = alloca i64
  %r3491 = alloca i1
  %r3501 = alloca i64
  %r3510 = alloca ptr
  %r3521 = alloca ptr
  %r3532 = alloca ptr
  %r3543 = alloca ptr
  %r3550 = alloca i64
  %r3602 = alloca i1
  %r3612 = alloca i64
  %r3621 = alloca ptr
  %r3632 = alloca ptr
  %r3639 = alloca i64
  %r3682 = alloca i1
  %r3692 = alloca i64
  %r3701 = alloca ptr
  %r3712 = alloca ptr
  %r3719 = alloca i64
  %r3762 = alloca i1
  %r3772 = alloca i64
  %r3781 = alloca ptr
  %r3792 = alloca ptr
  %r3803 = alloca ptr
  %r3814 = alloca ptr
  %r3856 = alloca i1
  %r3866 = alloca i64
  %r3875 = alloca ptr
  %r3886 = alloca ptr
  %r3919 = alloca i1
  %r3929 = alloca i64
  %r3938 = alloca ptr
  %r3949 = alloca ptr
  %r3982 = alloca i1
  %r3992 = alloca i64
  %r3997 = alloca i64
  %r4029 = alloca i1
  %r4039 = alloca i64
  %r4044 = alloca i64
  %r4076 = alloca i1
  %r4086 = alloca i64
  %r4095 = alloca ptr
  %r4106 = alloca ptr
  %r4113 = alloca i64
  %r4120 = alloca i64
  %r4127 = alloca i64
  %r4134 = alloca i64
  %r4206 = alloca i1
  %r4216 = alloca i64
  %r4225 = alloca ptr
  %r4236 = alloca ptr
  %r4247 = alloca ptr
  %r4258 = alloca ptr
  %r4265 = alloca i64
  %r4272 = alloca i64
  %r4279 = alloca i64
  %r4353 = alloca i1
  %r4363 = alloca i64
  %r4368 = alloca i64
  %r4373 = alloca i64
  %r4378 = alloca i64
  %r4383 = alloca i64
  %r4388 = alloca i64
  %r4468 = alloca i64
  %r4477 = alloca ptr
  %r4488 = alloca ptr
  %r4495 = alloca i64
  %r4502 = alloca i64
  %r4509 = alloca i64
  %r4516 = alloca i64
  %r4588 = alloca i1
  %r4589 = alloca i1
  %r4590 = alloca i1
  %r4591 = alloca i1
  %r4592 = alloca i1
  %r4616 = alloca i64
  %r4618 = alloca i64
  %r4637 = alloca ptr
  %r4639 = alloca i64
  %r4652 = alloca ptr
  %r4657 = alloca i64
  %r4697 = alloca i1
  %r4698 = alloca i1
  %r4699 = alloca i1
  %r4715 = alloca i64
  %r4724 = alloca ptr
  %r4735 = alloca ptr
  %r4737 = alloca i64
  %r4750 = alloca ptr
  %r4757 = alloca i64
  %r4764 = alloca i64
  %r4823 = alloca i1
  %r4824 = alloca i1
  %r4836 = alloca i64
  %r4845 = alloca ptr
  %r4856 = alloca ptr
  %r4858 = alloca i64
  %r4868 = alloca ptr
  %r4872 = alloca i64
  %r4877 = alloca i64
  %r4883 = alloca ptr
  %r4895 = alloca ptr
  %r4902 = alloca i64
  %r4956 = alloca i64
  %r4965 = alloca ptr
  %r4974 = alloca i64
  %r4991 = alloca ptr
  %r4998 = alloca i64
  %r5047 = alloca i64
  %r5056 = alloca ptr
  %r5067 = alloca ptr
  %r5074 = alloca i64
  %r5120 = alloca i1
  %r5128 = alloca i64
  %r5137 = alloca ptr
  %r5148 = alloca ptr
  %r5152 = alloca i64
  %r5157 = alloca ptr
  %r5164 = alloca i64
  %r5215 = alloca i64
  %r5224 = alloca ptr
  %r5235 = alloca ptr
  %r5246 = alloca ptr
  %r5255 = alloca i64
  %r5272 = alloca ptr
  %r5279 = alloca i64
  %r5337 = alloca i64
  %r5346 = alloca ptr
  %r5357 = alloca ptr
  %r5368 = alloca ptr
  %r5379 = alloca ptr
  %r5386 = alloca i64
  %r5438 = alloca i1
  %r5439 = alloca i1
  %r5453 = alloca i64
  %r5475 = alloca i64
  %r5484 = alloca ptr
  %r5495 = alloca ptr
  %r5506 = alloca ptr
  %r5517 = alloca ptr
  %r5524 = alloca i64
  %r5596 = alloca ptr
  %r5598 = alloca i64
  %r5602 = alloca i64
  %r5605 = alloca ptr
  %r5633 = alloca i64
  %r5642 = alloca i64
  %r5646 = alloca i64
  %r5655 = alloca ptr
  %r5660 = alloca ptr
  %r5678 = alloca i64
  %r5687 = alloca ptr
  %r5692 = alloca ptr
  %r5701 = alloca ptr
  %r5706 = alloca ptr
  %r5709 = alloca ptr
  %r5718 = alloca ptr
  %r5724 = alloca ptr
  %r5726 = alloca ptr
  %r5727 = alloca i64
  %r5743 = alloca ptr
  %r5750 = alloca i64
  %r5768 = alloca ptr
  %r5780 = alloca ptr
  %r5802 = alloca i64
  %r5805 = alloca ptr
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
  %r36 = load ptr, ptr %r27
  %r37 = call i8 @bs_str_eq(ptr %r36, ptr @.str_123)
  %r38 = icmp ne i8 %r37, 0
  store i1 %r38, ptr %r35
  br i1 %r38, label %sc_end_14, label %sc_rhs_13
sc_rhs_13:
  %r39 = load ptr, ptr %r27
  %r40 = call i8 @bs_str_eq(ptr %r39, ptr @.str_108)
  %r41 = icmp ne i8 %r40, 0
  store i1 %r41, ptr %r35
  br label %sc_end_14
sc_end_14:
  %r42 = load i1, ptr %r35
  store i1 %r42, ptr %r34
  br i1 %r42, label %sc_end_16, label %sc_rhs_15
sc_rhs_15:
  %r43 = load ptr, ptr %r27
  %r44 = call i8 @bs_str_eq(ptr %r43, ptr @.str_92)
  %r45 = icmp ne i8 %r44, 0
  store i1 %r45, ptr %r34
  br label %sc_end_16
sc_end_16:
  %r46 = load i1, ptr %r34
  store i1 %r46, ptr %r33
  br i1 %r46, label %sc_end_18, label %sc_rhs_17
sc_rhs_17:
  %r47 = load ptr, ptr %r27
  %r48 = call i8 @bs_str_eq(ptr %r47, ptr @.str_172)
  %r49 = icmp ne i8 %r48, 0
  store i1 %r49, ptr %r33
  br label %sc_end_18
sc_end_18:
  %r50 = load i1, ptr %r33
  store i1 %r50, ptr %r32
  br i1 %r50, label %sc_end_20, label %sc_rhs_19
sc_rhs_19:
  %r51 = load ptr, ptr %r27
  %r52 = call i8 @bs_str_eq(ptr %r51, ptr @.str_169)
  %r53 = icmp ne i8 %r52, 0
  store i1 %r53, ptr %r32
  br label %sc_end_20
sc_end_20:
  %r54 = load i1, ptr %r32
  store i1 %r54, ptr %r31
  br i1 %r54, label %sc_end_22, label %sc_rhs_21
sc_rhs_21:
  %r55 = load ptr, ptr %r27
  %r56 = call i8 @bs_str_eq(ptr %r55, ptr @.str_175)
  %r57 = icmp ne i8 %r56, 0
  store i1 %r57, ptr %r31
  br label %sc_end_22
sc_end_22:
  %r58 = load i1, ptr %r31
  store i1 %r58, ptr %r30
  br i1 %r58, label %sc_end_24, label %sc_rhs_23
sc_rhs_23:
  %r59 = load ptr, ptr %r27
  %r60 = call i8 @bs_str_eq(ptr %r59, ptr @.str_154)
  %r61 = icmp ne i8 %r60, 0
  store i1 %r61, ptr %r30
  br label %sc_end_24
sc_end_24:
  %r62 = load i1, ptr %r30
  store i64 0, ptr %r63
  br i1 %r62, label %if_t_25, label %if_e_26
if_t_25:
  %r64 = load ptr, ptr %r5
  %r65 = load ptr, ptr %r27
  %r66 = load ptr, ptr %r17
  %r67 = load ptr, ptr %r3
  %r68 = call ptr @bs_fn_core_llvm_ir_bs_emit_host_call(ptr %r64, ptr %r65, ptr %r66, ptr %r67)
  %r69 = load ptr, ptr %r5
  %r70 = icmp ne ptr %r69, %r68
  br i1 %r70, label %arc_d_28, label %arc_s_29
arc_d_28:
  call void @bs_dec_rc(ptr %r69)
  br label %arc_s_29
arc_s_29:
  ret ptr %r68
if_e_26:
  br label %if_x_27
if_x_27:
  %r71 = load i64, ptr %r63
  %r72 = inttoptr i64 %r71 to ptr
  %r74 = load ptr, ptr %r27
  %r75 = call i8 @bs_str_eq(ptr %r74, ptr @.str_179)
  %r76 = icmp ne i8 %r75, 0
  store i1 %r76, ptr %r73
  br i1 %r76, label %sc_rhs_30, label %sc_end_31
sc_rhs_30:
  %r77 = load ptr, ptr %r17
  %r78 = call i8 @bs_str_eq(ptr %r77, ptr @.str_180)
  %r79 = icmp ne i8 %r78, 0
  store i1 %r79, ptr %r73
  br label %sc_end_31
sc_end_31:
  %r80 = load i1, ptr %r73
  store i64 0, ptr %r81
  br i1 %r80, label %if_t_32, label %if_e_33
if_t_32:
  %r82 = load ptr, ptr %r5
  %r83 = getelementptr inbounds i8, ptr %r82, i64 16
  %r84 = load i64, ptr %r83
  %r85 = add i64 %r84, 1
  store i64 %r85, ptr %r86
  %r87 = load ptr, ptr %r5
  %r88 = call ptr @bs_record_reuse(ptr %r87, i64 21)
  %r89 = load i64, ptr %r86
  %r90 = getelementptr inbounds i8, ptr %r88, i64 16
  store i64 %r89, ptr %r90
  %r91 = load i64, ptr %r86
  %r92 = call ptr @bs_int_to_str(i64 %r91)
  %r93 = call ptr @bs_str_concat(ptr @.str_1, ptr %r92)
  %r94 = call ptr @bs_str_concat(ptr %r93, ptr @.str_181)
  %r95 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r88, ptr %r94)
  store ptr %r95, ptr %r5
  %r96 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r97 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r97)
  %r98 = getelementptr inbounds i8, ptr %r96, i64 16
  store ptr %r97, ptr %r98
  %r99 = load i64, ptr %r86
  %r100 = call ptr @bs_int_to_str(i64 %r99)
  %r101 = call ptr @bs_str_concat(ptr @.str_36, ptr %r100)
  call void @bs_inc_rc(ptr %r101)
  %r102 = getelementptr inbounds i8, ptr %r96, i64 24
  store ptr %r101, ptr %r102
  call void @bs_inc_rc(ptr @.str_14)
  %r103 = getelementptr inbounds i8, ptr %r96, i64 32
  store ptr @.str_14, ptr %r103
  call void @bs_inc_rc(ptr @.str_182)
  %r104 = getelementptr inbounds i8, ptr %r96, i64 40
  store ptr @.str_182, ptr %r104
  %r105 = load ptr, ptr %r5
  %r106 = icmp ne ptr %r105, %r96
  br i1 %r106, label %arc_d_35, label %arc_s_36
arc_d_35:
  call void @bs_dec_rc(ptr %r105)
  br label %arc_s_36
arc_s_36:
  ret ptr %r96
if_e_33:
  br label %if_x_34
if_x_34:
  %r107 = load i64, ptr %r81
  %r108 = inttoptr i64 %r107 to ptr
  %r110 = load ptr, ptr %r27
  %r111 = call i8 @bs_str_eq(ptr %r110, ptr @.str_101)
  %r112 = icmp ne i8 %r111, 0
  store i1 %r112, ptr %r109
  br i1 %r112, label %sc_rhs_37, label %sc_end_38
sc_rhs_37:
  %r113 = load ptr, ptr %r17
  %r114 = call i8 @bs_str_eq(ptr %r113, ptr @.str_180)
  %r115 = icmp ne i8 %r114, 0
  store i1 %r115, ptr %r109
  br label %sc_end_38
sc_end_38:
  %r116 = load i1, ptr %r109
  store i64 0, ptr %r117
  br i1 %r116, label %if_t_39, label %if_e_40
if_t_39:
  %r118 = load ptr, ptr %r5
  %r119 = getelementptr inbounds i8, ptr %r118, i64 16
  %r120 = load i64, ptr %r119
  %r121 = add i64 %r120, 1
  store i64 %r121, ptr %r122
  %r123 = load ptr, ptr %r5
  %r124 = call ptr @bs_record_reuse(ptr %r123, i64 21)
  %r125 = load i64, ptr %r122
  %r126 = getelementptr inbounds i8, ptr %r124, i64 16
  store i64 %r125, ptr %r126
  %r127 = load i64, ptr %r122
  %r128 = call ptr @bs_int_to_str(i64 %r127)
  %r129 = call ptr @bs_str_concat(ptr @.str_1, ptr %r128)
  %r130 = call ptr @bs_str_concat(ptr %r129, ptr @.str_183)
  %r131 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r124, ptr %r130)
  store ptr %r131, ptr %r5
  %r132 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r133 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r133)
  %r134 = getelementptr inbounds i8, ptr %r132, i64 16
  store ptr %r133, ptr %r134
  %r135 = load i64, ptr %r122
  %r136 = call ptr @bs_int_to_str(i64 %r135)
  %r137 = call ptr @bs_str_concat(ptr @.str_36, ptr %r136)
  call void @bs_inc_rc(ptr %r137)
  %r138 = getelementptr inbounds i8, ptr %r132, i64 24
  store ptr %r137, ptr %r138
  call void @bs_inc_rc(ptr @.str_14)
  %r139 = getelementptr inbounds i8, ptr %r132, i64 32
  store ptr @.str_14, ptr %r139
  call void @bs_inc_rc(ptr @.str_101)
  %r140 = getelementptr inbounds i8, ptr %r132, i64 40
  store ptr @.str_101, ptr %r140
  %r141 = load ptr, ptr %r5
  %r142 = icmp ne ptr %r141, %r132
  br i1 %r142, label %arc_d_42, label %arc_s_43
arc_d_42:
  call void @bs_dec_rc(ptr %r141)
  br label %arc_s_43
arc_s_43:
  ret ptr %r132
if_e_40:
  br label %if_x_41
if_x_41:
  %r143 = load i64, ptr %r117
  %r144 = inttoptr i64 %r143 to ptr
  %r146 = load ptr, ptr %r27
  %r147 = call i8 @bs_str_eq(ptr %r146, ptr @.str_93)
  %r148 = icmp ne i8 %r147, 0
  store i1 %r148, ptr %r145
  br i1 %r148, label %sc_rhs_44, label %sc_end_45
sc_rhs_44:
  %r149 = load ptr, ptr %r17
  %r150 = call i8 @bs_str_eq(ptr %r149, ptr @.str_184)
  %r151 = icmp ne i8 %r150, 0
  store i1 %r151, ptr %r145
  br label %sc_end_45
sc_end_45:
  %r152 = load i1, ptr %r145
  store i64 0, ptr %r153
  br i1 %r152, label %if_t_46, label %if_e_47
if_t_46:
  %r154 = load ptr, ptr %r5
  %r155 = load ptr, ptr %r3
  %r156 = getelementptr inbounds i8, ptr %r155, i64 24
  %r157 = load ptr, ptr %r156
  %r158 = getelementptr inbounds i64, ptr %r157, i64 0
  %r159 = load i64, ptr %r158
  %r160 = inttoptr i64 %r159 to ptr
  %r161 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r154, ptr %r160)
  store ptr %r161, ptr %r162
  %r163 = load ptr, ptr %r162
  %r164 = getelementptr inbounds i8, ptr %r163, i64 16
  %r165 = load ptr, ptr %r164
  %r166 = load ptr, ptr %r162
  %r167 = getelementptr inbounds i8, ptr %r166, i64 24
  %r168 = load ptr, ptr %r167
  %r169 = load ptr, ptr %r162
  %r170 = getelementptr inbounds i8, ptr %r169, i64 32
  %r171 = load ptr, ptr %r170
  %r172 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r165, ptr %r168, ptr %r171, ptr @.str_14)
  store ptr %r172, ptr %r173
  %r174 = load ptr, ptr %r173
  %r175 = getelementptr inbounds i8, ptr %r174, i64 16
  %r176 = load ptr, ptr %r175
  %r177 = getelementptr inbounds i8, ptr %r176, i64 16
  %r178 = load i64, ptr %r177
  %r179 = add i64 %r178, 1
  store i64 %r179, ptr %r180
  %r181 = load ptr, ptr %r173
  %r182 = getelementptr inbounds i8, ptr %r181, i64 16
  %r183 = load ptr, ptr %r182
  %r184 = getelementptr inbounds i8, ptr %r183, i64 16
  %r185 = load i64, ptr %r184
  %r186 = add i64 %r185, 2
  store i64 %r186, ptr %r187
  %r188 = load ptr, ptr %r173
  %r189 = getelementptr inbounds i8, ptr %r188, i64 16
  %r190 = load ptr, ptr %r189
  %r191 = call ptr @bs_record_reuse(ptr %r190, i64 21)
  %r192 = load i64, ptr %r187
  %r193 = getelementptr inbounds i8, ptr %r191, i64 16
  store i64 %r192, ptr %r193
  call void @bs_inc_rc(ptr %r191)
  store ptr %r191, ptr %r5
  %r194 = load ptr, ptr %r5
  %r195 = load i64, ptr %r180
  %r196 = call ptr @bs_int_to_str(i64 %r195)
  %r197 = call ptr @bs_str_concat(ptr @.str_1, ptr %r196)
  %r198 = call ptr @bs_str_concat(ptr %r197, ptr @.str_185)
  %r199 = load ptr, ptr %r173
  %r200 = getelementptr inbounds i8, ptr %r199, i64 24
  %r201 = load ptr, ptr %r200
  %r202 = call ptr @bs_str_concat(ptr %r198, ptr %r201)
  %r203 = call ptr @bs_str_concat(ptr %r202, ptr @.str_12)
  %r204 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r194, ptr %r203)
  store ptr %r204, ptr %r5
  %r205 = load ptr, ptr %r5
  %r206 = load i64, ptr %r187
  %r207 = call ptr @bs_int_to_str(i64 %r206)
  %r208 = call ptr @bs_str_concat(ptr @.str_1, ptr %r207)
  %r209 = call ptr @bs_str_concat(ptr %r208, ptr @.str_130)
  %r210 = load i64, ptr %r180
  %r211 = call ptr @bs_int_to_str(i64 %r210)
  %r212 = call ptr @bs_str_concat(ptr %r209, ptr %r211)
  %r213 = call ptr @bs_str_concat(ptr %r212, ptr @.str_73)
  %r214 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r205, ptr %r213)
  store ptr %r214, ptr %r5
  %r215 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r216 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r216)
  %r217 = getelementptr inbounds i8, ptr %r215, i64 16
  store ptr %r216, ptr %r217
  %r218 = load i64, ptr %r187
  %r219 = call ptr @bs_int_to_str(i64 %r218)
  %r220 = call ptr @bs_str_concat(ptr @.str_36, ptr %r219)
  call void @bs_inc_rc(ptr %r220)
  %r221 = getelementptr inbounds i8, ptr %r215, i64 24
  store ptr %r220, ptr %r221
  call void @bs_inc_rc(ptr @.str_48)
  %r222 = getelementptr inbounds i8, ptr %r215, i64 32
  store ptr @.str_48, ptr %r222
  call void @bs_inc_rc(ptr @.str_74)
  %r223 = getelementptr inbounds i8, ptr %r215, i64 40
  store ptr @.str_74, ptr %r223
  %r224 = load ptr, ptr %r173
  %r225 = icmp ne ptr %r224, %r215
  br i1 %r225, label %arc_d_49, label %arc_s_50
arc_d_49:
  call void @bs_dec_rc(ptr %r224)
  br label %arc_s_50
arc_s_50:
  %r226 = load ptr, ptr %r162
  %r227 = icmp ne ptr %r226, %r215
  br i1 %r227, label %arc_d_51, label %arc_s_52
arc_d_51:
  call void @bs_dec_rc(ptr %r226)
  br label %arc_s_52
arc_s_52:
  %r228 = load ptr, ptr %r5
  %r229 = icmp ne ptr %r228, %r215
  br i1 %r229, label %arc_d_53, label %arc_s_54
arc_d_53:
  call void @bs_dec_rc(ptr %r228)
  br label %arc_s_54
arc_s_54:
  ret ptr %r215
if_e_47:
  br label %if_x_48
if_x_48:
  %r230 = load i64, ptr %r153
  %r231 = inttoptr i64 %r230 to ptr
  %r233 = load ptr, ptr %r27
  %r234 = call i8 @bs_str_eq(ptr %r233, ptr @.str_93)
  %r235 = icmp ne i8 %r234, 0
  store i1 %r235, ptr %r232
  br i1 %r235, label %sc_rhs_55, label %sc_end_56
sc_rhs_55:
  %r236 = load ptr, ptr %r17
  %r237 = call i8 @bs_str_eq(ptr %r236, ptr @.str_186)
  %r238 = icmp ne i8 %r237, 0
  store i1 %r238, ptr %r232
  br label %sc_end_56
sc_end_56:
  %r239 = load i1, ptr %r232
  store i64 0, ptr %r240
  br i1 %r239, label %if_t_57, label %if_e_58
if_t_57:
  %r241 = load ptr, ptr %r5
  %r242 = load ptr, ptr %r3
  %r243 = getelementptr inbounds i8, ptr %r242, i64 24
  %r244 = load ptr, ptr %r243
  %r245 = getelementptr inbounds i64, ptr %r244, i64 0
  %r246 = load i64, ptr %r245
  %r247 = inttoptr i64 %r246 to ptr
  %r248 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r241, ptr %r247)
  store ptr %r248, ptr %r249
  %r250 = load ptr, ptr %r249
  %r251 = getelementptr inbounds i8, ptr %r250, i64 16
  %r252 = load ptr, ptr %r251
  %r253 = load ptr, ptr %r249
  %r254 = getelementptr inbounds i8, ptr %r253, i64 24
  %r255 = load ptr, ptr %r254
  %r256 = load ptr, ptr %r249
  %r257 = getelementptr inbounds i8, ptr %r256, i64 32
  %r258 = load ptr, ptr %r257
  %r259 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r252, ptr %r255, ptr %r258, ptr @.str_14)
  store ptr %r259, ptr %r260
  %r261 = load ptr, ptr %r260
  %r262 = getelementptr inbounds i8, ptr %r261, i64 16
  %r263 = load ptr, ptr %r262
  %r264 = getelementptr inbounds i8, ptr %r263, i64 16
  %r265 = load i64, ptr %r264
  %r266 = add i64 %r265, 1
  store i64 %r266, ptr %r267
  %r268 = load ptr, ptr %r260
  %r269 = getelementptr inbounds i8, ptr %r268, i64 16
  %r270 = load ptr, ptr %r269
  %r271 = call ptr @bs_record_reuse(ptr %r270, i64 21)
  %r272 = load i64, ptr %r267
  %r273 = getelementptr inbounds i8, ptr %r271, i64 16
  store i64 %r272, ptr %r273
  %r274 = load i64, ptr %r267
  %r275 = call ptr @bs_int_to_str(i64 %r274)
  %r276 = call ptr @bs_str_concat(ptr @.str_1, ptr %r275)
  %r277 = call ptr @bs_str_concat(ptr %r276, ptr @.str_187)
  %r278 = load ptr, ptr %r260
  %r279 = getelementptr inbounds i8, ptr %r278, i64 24
  %r280 = load ptr, ptr %r279
  %r281 = call ptr @bs_str_concat(ptr %r277, ptr %r280)
  %r282 = call ptr @bs_str_concat(ptr %r281, ptr @.str_12)
  %r283 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r271, ptr %r282)
  store ptr %r283, ptr %r5
  %r284 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r285 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r285)
  %r286 = getelementptr inbounds i8, ptr %r284, i64 16
  store ptr %r285, ptr %r286
  %r287 = load i64, ptr %r267
  %r288 = call ptr @bs_int_to_str(i64 %r287)
  %r289 = call ptr @bs_str_concat(ptr @.str_36, ptr %r288)
  call void @bs_inc_rc(ptr %r289)
  %r290 = getelementptr inbounds i8, ptr %r284, i64 24
  store ptr %r289, ptr %r290
  call void @bs_inc_rc(ptr @.str_14)
  %r291 = getelementptr inbounds i8, ptr %r284, i64 32
  store ptr @.str_14, ptr %r291
  call void @bs_inc_rc(ptr @.str_60)
  %r292 = getelementptr inbounds i8, ptr %r284, i64 40
  store ptr @.str_60, ptr %r292
  %r293 = load ptr, ptr %r260
  %r294 = icmp ne ptr %r293, %r284
  br i1 %r294, label %arc_d_60, label %arc_s_61
arc_d_60:
  call void @bs_dec_rc(ptr %r293)
  br label %arc_s_61
arc_s_61:
  %r295 = load ptr, ptr %r249
  %r296 = icmp ne ptr %r295, %r284
  br i1 %r296, label %arc_d_62, label %arc_s_63
arc_d_62:
  call void @bs_dec_rc(ptr %r295)
  br label %arc_s_63
arc_s_63:
  %r297 = load ptr, ptr %r5
  %r298 = icmp ne ptr %r297, %r284
  br i1 %r298, label %arc_d_64, label %arc_s_65
arc_d_64:
  call void @bs_dec_rc(ptr %r297)
  br label %arc_s_65
arc_s_65:
  ret ptr %r284
if_e_58:
  br label %if_x_59
if_x_59:
  %r299 = load i64, ptr %r240
  %r300 = inttoptr i64 %r299 to ptr
  %r302 = load ptr, ptr %r27
  %r303 = call i8 @bs_str_eq(ptr %r302, ptr @.str_93)
  %r304 = icmp ne i8 %r303, 0
  store i1 %r304, ptr %r301
  br i1 %r304, label %sc_rhs_66, label %sc_end_67
sc_rhs_66:
  %r308 = load ptr, ptr %r17
  %r309 = call i8 @bs_str_eq(ptr %r308, ptr @.str_188)
  %r310 = icmp ne i8 %r309, 0
  store i1 %r310, ptr %r307
  br i1 %r310, label %sc_end_69, label %sc_rhs_68
sc_rhs_68:
  %r311 = load ptr, ptr %r17
  %r312 = call i8 @bs_str_eq(ptr %r311, ptr @.str_189)
  %r313 = icmp ne i8 %r312, 0
  store i1 %r313, ptr %r307
  br label %sc_end_69
sc_end_69:
  %r314 = load i1, ptr %r307
  store i1 %r314, ptr %r306
  br i1 %r314, label %sc_end_71, label %sc_rhs_70
sc_rhs_70:
  %r315 = load ptr, ptr %r17
  %r316 = call i8 @bs_str_eq(ptr %r315, ptr @.str_190)
  %r317 = icmp ne i8 %r316, 0
  store i1 %r317, ptr %r306
  br label %sc_end_71
sc_end_71:
  %r318 = load i1, ptr %r306
  store i1 %r318, ptr %r305
  br i1 %r318, label %sc_end_73, label %sc_rhs_72
sc_rhs_72:
  %r319 = load ptr, ptr %r17
  %r320 = call i8 @bs_str_eq(ptr %r319, ptr @.str_191)
  %r321 = icmp ne i8 %r320, 0
  store i1 %r321, ptr %r305
  br label %sc_end_73
sc_end_73:
  %r322 = load i1, ptr %r305
  store i1 %r322, ptr %r301
  br label %sc_end_67
sc_end_67:
  %r323 = load i1, ptr %r301
  store i64 0, ptr %r324
  br i1 %r323, label %if_t_74, label %if_e_75
if_t_74:
  %r325 = load ptr, ptr %r5
  %r326 = load ptr, ptr %r3
  %r327 = getelementptr inbounds i8, ptr %r326, i64 24
  %r328 = load ptr, ptr %r327
  %r329 = getelementptr inbounds i64, ptr %r328, i64 0
  %r330 = load i64, ptr %r329
  %r331 = inttoptr i64 %r330 to ptr
  %r332 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r325, ptr %r331)
  store ptr %r332, ptr %r333
  %r334 = load ptr, ptr %r333
  %r335 = getelementptr inbounds i8, ptr %r334, i64 16
  %r336 = load ptr, ptr %r335
  %r337 = load ptr, ptr %r333
  %r338 = getelementptr inbounds i8, ptr %r337, i64 24
  %r339 = load ptr, ptr %r338
  %r340 = load ptr, ptr %r333
  %r341 = getelementptr inbounds i8, ptr %r340, i64 32
  %r342 = load ptr, ptr %r341
  %r343 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r336, ptr %r339, ptr %r342, ptr @.str_14)
  store ptr %r343, ptr %r344
  %r345 = load ptr, ptr %r344
  %r346 = getelementptr inbounds i8, ptr %r345, i64 16
  %r347 = load ptr, ptr %r346
  %r348 = load ptr, ptr %r3
  %r349 = getelementptr inbounds i8, ptr %r348, i64 24
  %r350 = load ptr, ptr %r349
  %r351 = getelementptr inbounds i64, ptr %r350, i64 1
  %r352 = load i64, ptr %r351
  %r353 = inttoptr i64 %r352 to ptr
  %r354 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r347, ptr %r353)
  store ptr %r354, ptr %r355
  %r356 = load ptr, ptr %r355
  %r357 = getelementptr inbounds i8, ptr %r356, i64 16
  %r358 = load ptr, ptr %r357
  %r359 = load ptr, ptr %r355
  %r360 = getelementptr inbounds i8, ptr %r359, i64 24
  %r361 = load ptr, ptr %r360
  %r362 = load ptr, ptr %r355
  %r363 = getelementptr inbounds i8, ptr %r362, i64 32
  %r364 = load ptr, ptr %r363
  %r365 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r358, ptr %r361, ptr %r364, ptr @.str_14)
  store ptr %r365, ptr %r366
  %r367 = load ptr, ptr %r17
  store i64 0, ptr %r368
  %r369 = call i8 @bs_str_eq(ptr %r367, ptr @.str_188)
  %r370 = icmp ne i8 %r369, 0
  br i1 %r370, label %m_arm_78, label %m_next_79
m_arm_78:
  %r371 = ptrtoint ptr @.str_192 to i64
  store i64 %r371, ptr %r368
  br label %m_end_77
m_next_79:
  %r372 = call i8 @bs_str_eq(ptr %r367, ptr @.str_189)
  %r373 = icmp ne i8 %r372, 0
  br i1 %r373, label %m_arm_80, label %m_next_81
m_arm_80:
  %r374 = ptrtoint ptr @.str_193 to i64
  store i64 %r374, ptr %r368
  br label %m_end_77
m_next_81:
  %r375 = call i8 @bs_str_eq(ptr %r367, ptr @.str_190)
  %r376 = icmp ne i8 %r375, 0
  br i1 %r376, label %m_arm_82, label %m_next_83
m_arm_82:
  %r377 = ptrtoint ptr @.str_194 to i64
  store i64 %r377, ptr %r368
  br label %m_end_77
m_next_83:
  %r378 = ptrtoint ptr @.str_195 to i64
  store i64 %r378, ptr %r368
  br label %m_end_77
m_end_77:
  %r379 = load i64, ptr %r368
  %r380 = inttoptr i64 %r379 to ptr
  store ptr %r380, ptr %r381
  call void @bs_inc_rc(ptr %r380)
  %r382 = load ptr, ptr %r17
  store i64 0, ptr %r383
  %r384 = call i8 @bs_str_eq(ptr %r382, ptr @.str_188)
  %r385 = icmp ne i8 %r384, 0
  br i1 %r385, label %m_arm_85, label %m_next_86
m_arm_85:
  %r386 = ptrtoint ptr @.str_115 to i64
  store i64 %r386, ptr %r383
  br label %m_end_84
m_next_86:
  %r387 = call i8 @bs_str_eq(ptr %r382, ptr @.str_189)
  %r388 = icmp ne i8 %r387, 0
  br i1 %r388, label %m_arm_87, label %m_next_88
m_arm_87:
  %r389 = ptrtoint ptr @.str_196 to i64
  store i64 %r389, ptr %r383
  br label %m_end_84
m_next_88:
  %r390 = call i8 @bs_str_eq(ptr %r382, ptr @.str_190)
  %r391 = icmp ne i8 %r390, 0
  br i1 %r391, label %m_arm_89, label %m_next_90
m_arm_89:
  %r392 = ptrtoint ptr @.str_197 to i64
  store i64 %r392, ptr %r383
  br label %m_end_84
m_next_90:
  %r393 = ptrtoint ptr @.str_198 to i64
  store i64 %r393, ptr %r383
  br label %m_end_84
m_end_84:
  %r394 = load i64, ptr %r383
  %r395 = inttoptr i64 %r394 to ptr
  store ptr %r395, ptr %r396
  call void @bs_inc_rc(ptr %r395)
  %r397 = load ptr, ptr %r366
  %r398 = getelementptr inbounds i8, ptr %r397, i64 16
  %r399 = load ptr, ptr %r398
  %r400 = getelementptr inbounds i8, ptr %r399, i64 16
  %r401 = load i64, ptr %r400
  %r402 = add i64 %r401, 1
  store i64 %r402, ptr %r403
  %r404 = load ptr, ptr %r366
  %r405 = getelementptr inbounds i8, ptr %r404, i64 16
  %r406 = load ptr, ptr %r405
  %r407 = call ptr @bs_record_reuse(ptr %r406, i64 21)
  %r408 = load i64, ptr %r403
  %r409 = getelementptr inbounds i8, ptr %r407, i64 16
  store i64 %r408, ptr %r409
  %r410 = load i64, ptr %r403
  %r411 = call ptr @bs_int_to_str(i64 %r410)
  %r412 = call ptr @bs_str_concat(ptr @.str_1, ptr %r411)
  %r413 = call ptr @bs_str_concat(ptr %r412, ptr @.str_145)
  %r414 = load ptr, ptr %r381
  %r415 = call ptr @bs_str_concat(ptr %r413, ptr %r414)
  %r416 = call ptr @bs_str_concat(ptr %r415, ptr @.str_129)
  %r417 = load ptr, ptr %r344
  %r418 = getelementptr inbounds i8, ptr %r417, i64 24
  %r419 = load ptr, ptr %r418
  %r420 = call ptr @bs_str_concat(ptr %r416, ptr %r419)
  %r421 = call ptr @bs_str_concat(ptr %r420, ptr @.str_84)
  %r422 = load ptr, ptr %r366
  %r423 = getelementptr inbounds i8, ptr %r422, i64 24
  %r424 = load ptr, ptr %r423
  %r425 = call ptr @bs_str_concat(ptr %r421, ptr %r424)
  %r426 = call ptr @bs_str_concat(ptr %r425, ptr @.str_12)
  %r427 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r407, ptr %r426)
  store ptr %r427, ptr %r5
  %r428 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r429 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r429)
  %r430 = getelementptr inbounds i8, ptr %r428, i64 16
  store ptr %r429, ptr %r430
  %r431 = load i64, ptr %r403
  %r432 = call ptr @bs_int_to_str(i64 %r431)
  %r433 = call ptr @bs_str_concat(ptr @.str_36, ptr %r432)
  call void @bs_inc_rc(ptr %r433)
  %r434 = getelementptr inbounds i8, ptr %r428, i64 24
  store ptr %r433, ptr %r434
  call void @bs_inc_rc(ptr @.str_14)
  %r435 = getelementptr inbounds i8, ptr %r428, i64 32
  store ptr @.str_14, ptr %r435
  %r436 = load ptr, ptr %r396
  call void @bs_inc_rc(ptr %r436)
  %r437 = getelementptr inbounds i8, ptr %r428, i64 40
  store ptr %r436, ptr %r437
  %r438 = load ptr, ptr %r396
  %r439 = icmp ne ptr %r438, %r428
  br i1 %r439, label %arc_d_91, label %arc_s_92
arc_d_91:
  call void @bs_dec_rc(ptr %r438)
  br label %arc_s_92
arc_s_92:
  %r440 = load ptr, ptr %r381
  %r441 = icmp ne ptr %r440, %r428
  br i1 %r441, label %arc_d_93, label %arc_s_94
arc_d_93:
  call void @bs_dec_rc(ptr %r440)
  br label %arc_s_94
arc_s_94:
  %r442 = load ptr, ptr %r366
  %r443 = icmp ne ptr %r442, %r428
  br i1 %r443, label %arc_d_95, label %arc_s_96
arc_d_95:
  call void @bs_dec_rc(ptr %r442)
  br label %arc_s_96
arc_s_96:
  %r444 = load ptr, ptr %r355
  %r445 = icmp ne ptr %r444, %r428
  br i1 %r445, label %arc_d_97, label %arc_s_98
arc_d_97:
  call void @bs_dec_rc(ptr %r444)
  br label %arc_s_98
arc_s_98:
  %r446 = load ptr, ptr %r344
  %r447 = icmp ne ptr %r446, %r428
  br i1 %r447, label %arc_d_99, label %arc_s_100
arc_d_99:
  call void @bs_dec_rc(ptr %r446)
  br label %arc_s_100
arc_s_100:
  %r448 = load ptr, ptr %r333
  %r449 = icmp ne ptr %r448, %r428
  br i1 %r449, label %arc_d_101, label %arc_s_102
arc_d_101:
  call void @bs_dec_rc(ptr %r448)
  br label %arc_s_102
arc_s_102:
  %r450 = load ptr, ptr %r5
  %r451 = icmp ne ptr %r450, %r428
  br i1 %r451, label %arc_d_103, label %arc_s_104
arc_d_103:
  call void @bs_dec_rc(ptr %r450)
  br label %arc_s_104
arc_s_104:
  ret ptr %r428
if_e_75:
  br label %if_x_76
if_x_76:
  %r452 = load i64, ptr %r324
  %r453 = inttoptr i64 %r452 to ptr
  %r455 = load ptr, ptr %r27
  %r456 = call i8 @bs_str_eq(ptr %r455, ptr @.str_95)
  %r457 = icmp ne i8 %r456, 0
  store i1 %r457, ptr %r454
  br i1 %r457, label %sc_rhs_105, label %sc_end_106
sc_rhs_105:
  %r458 = load ptr, ptr %r17
  %r459 = call i8 @bs_str_eq(ptr %r458, ptr @.str_199)
  %r460 = icmp ne i8 %r459, 0
  store i1 %r460, ptr %r454
  br label %sc_end_106
sc_end_106:
  %r461 = load i1, ptr %r454
  store i64 0, ptr %r462
  br i1 %r461, label %if_t_107, label %if_e_108
if_t_107:
  %r463 = load ptr, ptr %r5
  %r464 = load ptr, ptr %r3
  %r465 = getelementptr inbounds i8, ptr %r464, i64 24
  %r466 = load ptr, ptr %r465
  %r467 = getelementptr inbounds i64, ptr %r466, i64 0
  %r468 = load i64, ptr %r467
  %r469 = inttoptr i64 %r468 to ptr
  %r470 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r463, ptr %r469)
  store ptr %r470, ptr %r471
  %r472 = load ptr, ptr %r471
  %r473 = getelementptr inbounds i8, ptr %r472, i64 16
  %r474 = load ptr, ptr %r473
  %r475 = load ptr, ptr %r471
  %r476 = getelementptr inbounds i8, ptr %r475, i64 24
  %r477 = load ptr, ptr %r476
  %r478 = load ptr, ptr %r471
  %r479 = getelementptr inbounds i8, ptr %r478, i64 32
  %r480 = load ptr, ptr %r479
  %r481 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r474, ptr %r477, ptr %r480, ptr @.str_14)
  store ptr %r481, ptr %r482
  %r483 = load ptr, ptr %r482
  %r484 = getelementptr inbounds i8, ptr %r483, i64 16
  %r485 = load ptr, ptr %r484
  %r486 = getelementptr inbounds i8, ptr %r485, i64 16
  %r487 = load i64, ptr %r486
  %r488 = add i64 %r487, 1
  store i64 %r488, ptr %r489
  %r490 = load ptr, ptr %r482
  %r491 = getelementptr inbounds i8, ptr %r490, i64 16
  %r492 = load ptr, ptr %r491
  %r493 = call ptr @bs_record_reuse(ptr %r492, i64 21)
  %r494 = load i64, ptr %r489
  %r495 = getelementptr inbounds i8, ptr %r493, i64 16
  store i64 %r494, ptr %r495
  %r496 = load i64, ptr %r489
  %r497 = call ptr @bs_int_to_str(i64 %r496)
  %r498 = call ptr @bs_str_concat(ptr @.str_1, ptr %r497)
  %r499 = call ptr @bs_str_concat(ptr %r498, ptr @.str_200)
  %r500 = load ptr, ptr %r482
  %r501 = getelementptr inbounds i8, ptr %r500, i64 24
  %r502 = load ptr, ptr %r501
  %r503 = call ptr @bs_str_concat(ptr %r499, ptr %r502)
  %r504 = call ptr @bs_str_concat(ptr %r503, ptr @.str_12)
  %r505 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r493, ptr %r504)
  store ptr %r505, ptr %r5
  %r506 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r507 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r507)
  %r508 = getelementptr inbounds i8, ptr %r506, i64 16
  store ptr %r507, ptr %r508
  %r509 = load i64, ptr %r489
  %r510 = call ptr @bs_int_to_str(i64 %r509)
  %r511 = call ptr @bs_str_concat(ptr @.str_36, ptr %r510)
  call void @bs_inc_rc(ptr %r511)
  %r512 = getelementptr inbounds i8, ptr %r506, i64 24
  store ptr %r511, ptr %r512
  call void @bs_inc_rc(ptr @.str_14)
  %r513 = getelementptr inbounds i8, ptr %r506, i64 32
  store ptr @.str_14, ptr %r513
  call void @bs_inc_rc(ptr @.str_60)
  %r514 = getelementptr inbounds i8, ptr %r506, i64 40
  store ptr @.str_60, ptr %r514
  %r515 = load ptr, ptr %r482
  %r516 = icmp ne ptr %r515, %r506
  br i1 %r516, label %arc_d_110, label %arc_s_111
arc_d_110:
  call void @bs_dec_rc(ptr %r515)
  br label %arc_s_111
arc_s_111:
  %r517 = load ptr, ptr %r471
  %r518 = icmp ne ptr %r517, %r506
  br i1 %r518, label %arc_d_112, label %arc_s_113
arc_d_112:
  call void @bs_dec_rc(ptr %r517)
  br label %arc_s_113
arc_s_113:
  %r519 = load ptr, ptr %r5
  %r520 = icmp ne ptr %r519, %r506
  br i1 %r520, label %arc_d_114, label %arc_s_115
arc_d_114:
  call void @bs_dec_rc(ptr %r519)
  br label %arc_s_115
arc_s_115:
  ret ptr %r506
if_e_108:
  br label %if_x_109
if_x_109:
  %r521 = load i64, ptr %r462
  %r522 = inttoptr i64 %r521 to ptr
  %r524 = load ptr, ptr %r27
  %r525 = call i8 @bs_str_eq(ptr %r524, ptr @.str_95)
  %r526 = icmp ne i8 %r525, 0
  store i1 %r526, ptr %r523
  br i1 %r526, label %sc_rhs_116, label %sc_end_117
sc_rhs_116:
  %r527 = load ptr, ptr %r17
  %r528 = call i8 @bs_str_eq(ptr %r527, ptr @.str_201)
  %r529 = icmp ne i8 %r528, 0
  store i1 %r529, ptr %r523
  br label %sc_end_117
sc_end_117:
  %r530 = load i1, ptr %r523
  store i64 0, ptr %r531
  br i1 %r530, label %if_t_118, label %if_e_119
if_t_118:
  %r532 = load ptr, ptr %r5
  %r533 = load ptr, ptr %r3
  %r534 = getelementptr inbounds i8, ptr %r533, i64 24
  %r535 = load ptr, ptr %r534
  %r536 = getelementptr inbounds i64, ptr %r535, i64 0
  %r537 = load i64, ptr %r536
  %r538 = inttoptr i64 %r537 to ptr
  %r539 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r532, ptr %r538)
  store ptr %r539, ptr %r540
  %r541 = load ptr, ptr %r540
  %r542 = getelementptr inbounds i8, ptr %r541, i64 16
  %r543 = load ptr, ptr %r542
  %r544 = load ptr, ptr %r540
  %r545 = getelementptr inbounds i8, ptr %r544, i64 24
  %r546 = load ptr, ptr %r545
  %r547 = load ptr, ptr %r540
  %r548 = getelementptr inbounds i8, ptr %r547, i64 32
  %r549 = load ptr, ptr %r548
  %r550 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r543, ptr %r546, ptr %r549, ptr @.str_14)
  store ptr %r550, ptr %r551
  %r552 = load ptr, ptr %r551
  %r553 = getelementptr inbounds i8, ptr %r552, i64 16
  %r554 = load ptr, ptr %r553
  %r555 = load ptr, ptr %r3
  %r556 = getelementptr inbounds i8, ptr %r555, i64 24
  %r557 = load ptr, ptr %r556
  %r558 = getelementptr inbounds i64, ptr %r557, i64 1
  %r559 = load i64, ptr %r558
  %r560 = inttoptr i64 %r559 to ptr
  %r561 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r554, ptr %r560)
  store ptr %r561, ptr %r562
  %r563 = load ptr, ptr %r562
  %r564 = getelementptr inbounds i8, ptr %r563, i64 16
  %r565 = load ptr, ptr %r564
  %r566 = load ptr, ptr %r562
  %r567 = getelementptr inbounds i8, ptr %r566, i64 24
  %r568 = load ptr, ptr %r567
  %r569 = load ptr, ptr %r562
  %r570 = getelementptr inbounds i8, ptr %r569, i64 32
  %r571 = load ptr, ptr %r570
  %r572 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r565, ptr %r568, ptr %r571, ptr @.str_14)
  store ptr %r572, ptr %r573
  %r574 = load ptr, ptr %r573
  %r575 = getelementptr inbounds i8, ptr %r574, i64 16
  %r576 = load ptr, ptr %r575
  %r577 = getelementptr inbounds i8, ptr %r576, i64 16
  %r578 = load i64, ptr %r577
  %r579 = add i64 %r578, 1
  store i64 %r579, ptr %r580
  %r581 = load ptr, ptr %r573
  %r582 = getelementptr inbounds i8, ptr %r581, i64 16
  %r583 = load ptr, ptr %r582
  %r584 = call ptr @bs_record_reuse(ptr %r583, i64 21)
  %r585 = load i64, ptr %r580
  %r586 = getelementptr inbounds i8, ptr %r584, i64 16
  store i64 %r585, ptr %r586
  %r587 = load i64, ptr %r580
  %r588 = call ptr @bs_int_to_str(i64 %r587)
  %r589 = call ptr @bs_str_concat(ptr @.str_1, ptr %r588)
  %r590 = call ptr @bs_str_concat(ptr %r589, ptr @.str_202)
  %r591 = load ptr, ptr %r551
  %r592 = getelementptr inbounds i8, ptr %r591, i64 24
  %r593 = load ptr, ptr %r592
  %r594 = call ptr @bs_str_concat(ptr %r590, ptr %r593)
  %r595 = call ptr @bs_str_concat(ptr %r594, ptr @.str_84)
  %r596 = load ptr, ptr %r573
  %r597 = getelementptr inbounds i8, ptr %r596, i64 24
  %r598 = load ptr, ptr %r597
  %r599 = call ptr @bs_str_concat(ptr %r595, ptr %r598)
  %r600 = call ptr @bs_str_concat(ptr %r599, ptr @.str_12)
  %r601 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r584, ptr %r600)
  store ptr %r601, ptr %r5
  %r602 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r603 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r603)
  %r604 = getelementptr inbounds i8, ptr %r602, i64 16
  store ptr %r603, ptr %r604
  %r605 = load i64, ptr %r580
  %r606 = call ptr @bs_int_to_str(i64 %r605)
  %r607 = call ptr @bs_str_concat(ptr @.str_36, ptr %r606)
  call void @bs_inc_rc(ptr %r607)
  %r608 = getelementptr inbounds i8, ptr %r602, i64 24
  store ptr %r607, ptr %r608
  call void @bs_inc_rc(ptr @.str_14)
  %r609 = getelementptr inbounds i8, ptr %r602, i64 32
  store ptr @.str_14, ptr %r609
  call void @bs_inc_rc(ptr @.str_60)
  %r610 = getelementptr inbounds i8, ptr %r602, i64 40
  store ptr @.str_60, ptr %r610
  %r611 = load ptr, ptr %r573
  %r612 = icmp ne ptr %r611, %r602
  br i1 %r612, label %arc_d_121, label %arc_s_122
arc_d_121:
  call void @bs_dec_rc(ptr %r611)
  br label %arc_s_122
arc_s_122:
  %r613 = load ptr, ptr %r562
  %r614 = icmp ne ptr %r613, %r602
  br i1 %r614, label %arc_d_123, label %arc_s_124
arc_d_123:
  call void @bs_dec_rc(ptr %r613)
  br label %arc_s_124
arc_s_124:
  %r615 = load ptr, ptr %r551
  %r616 = icmp ne ptr %r615, %r602
  br i1 %r616, label %arc_d_125, label %arc_s_126
arc_d_125:
  call void @bs_dec_rc(ptr %r615)
  br label %arc_s_126
arc_s_126:
  %r617 = load ptr, ptr %r540
  %r618 = icmp ne ptr %r617, %r602
  br i1 %r618, label %arc_d_127, label %arc_s_128
arc_d_127:
  call void @bs_dec_rc(ptr %r617)
  br label %arc_s_128
arc_s_128:
  %r619 = load ptr, ptr %r5
  %r620 = icmp ne ptr %r619, %r602
  br i1 %r620, label %arc_d_129, label %arc_s_130
arc_d_129:
  call void @bs_dec_rc(ptr %r619)
  br label %arc_s_130
arc_s_130:
  ret ptr %r602
if_e_119:
  br label %if_x_120
if_x_120:
  %r621 = load i64, ptr %r531
  %r622 = inttoptr i64 %r621 to ptr
  %r624 = load ptr, ptr %r27
  %r625 = call i8 @bs_str_eq(ptr %r624, ptr @.str_95)
  %r626 = icmp ne i8 %r625, 0
  store i1 %r626, ptr %r623
  br i1 %r626, label %sc_rhs_131, label %sc_end_132
sc_rhs_131:
  %r627 = load ptr, ptr %r17
  %r628 = call i8 @bs_str_eq(ptr %r627, ptr @.str_203)
  %r629 = icmp ne i8 %r628, 0
  store i1 %r629, ptr %r623
  br label %sc_end_132
sc_end_132:
  %r630 = load i1, ptr %r623
  store i64 0, ptr %r631
  br i1 %r630, label %if_t_133, label %if_e_134
if_t_133:
  %r632 = load ptr, ptr %r5
  %r633 = load ptr, ptr %r3
  %r634 = getelementptr inbounds i8, ptr %r633, i64 24
  %r635 = load ptr, ptr %r634
  %r636 = getelementptr inbounds i64, ptr %r635, i64 0
  %r637 = load i64, ptr %r636
  %r638 = inttoptr i64 %r637 to ptr
  %r639 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r632, ptr %r638)
  store ptr %r639, ptr %r640
  %r641 = load ptr, ptr %r640
  %r642 = getelementptr inbounds i8, ptr %r641, i64 16
  %r643 = load ptr, ptr %r642
  %r644 = load ptr, ptr %r640
  %r645 = getelementptr inbounds i8, ptr %r644, i64 24
  %r646 = load ptr, ptr %r645
  %r647 = load ptr, ptr %r640
  %r648 = getelementptr inbounds i8, ptr %r647, i64 32
  %r649 = load ptr, ptr %r648
  %r650 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r643, ptr %r646, ptr %r649, ptr @.str_37)
  store ptr %r650, ptr %r651
  %r652 = load ptr, ptr %r651
  %r653 = getelementptr inbounds i8, ptr %r652, i64 16
  %r654 = load ptr, ptr %r653
  %r655 = getelementptr inbounds i8, ptr %r654, i64 16
  %r656 = load i64, ptr %r655
  %r657 = add i64 %r656, 1
  store i64 %r657, ptr %r658
  %r659 = load ptr, ptr %r651
  %r660 = getelementptr inbounds i8, ptr %r659, i64 16
  %r661 = load ptr, ptr %r660
  %r662 = call ptr @bs_record_reuse(ptr %r661, i64 21)
  %r663 = load i64, ptr %r658
  %r664 = getelementptr inbounds i8, ptr %r662, i64 16
  store i64 %r663, ptr %r664
  %r665 = load i64, ptr %r658
  %r666 = call ptr @bs_int_to_str(i64 %r665)
  %r667 = call ptr @bs_str_concat(ptr @.str_1, ptr %r666)
  %r668 = call ptr @bs_str_concat(ptr %r667, ptr @.str_204)
  %r669 = load ptr, ptr %r651
  %r670 = getelementptr inbounds i8, ptr %r669, i64 24
  %r671 = load ptr, ptr %r670
  %r672 = call ptr @bs_str_concat(ptr %r668, ptr %r671)
  %r673 = call ptr @bs_str_concat(ptr %r672, ptr @.str_12)
  %r674 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r662, ptr %r673)
  store ptr %r674, ptr %r5
  %r675 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r676 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r676)
  %r677 = getelementptr inbounds i8, ptr %r675, i64 16
  store ptr %r676, ptr %r677
  %r678 = load i64, ptr %r658
  %r679 = call ptr @bs_int_to_str(i64 %r678)
  %r680 = call ptr @bs_str_concat(ptr @.str_36, ptr %r679)
  call void @bs_inc_rc(ptr %r680)
  %r681 = getelementptr inbounds i8, ptr %r675, i64 24
  store ptr %r680, ptr %r681
  call void @bs_inc_rc(ptr @.str_14)
  %r682 = getelementptr inbounds i8, ptr %r675, i64 32
  store ptr @.str_14, ptr %r682
  call void @bs_inc_rc(ptr @.str_60)
  %r683 = getelementptr inbounds i8, ptr %r675, i64 40
  store ptr @.str_60, ptr %r683
  %r684 = load ptr, ptr %r651
  %r685 = icmp ne ptr %r684, %r675
  br i1 %r685, label %arc_d_136, label %arc_s_137
arc_d_136:
  call void @bs_dec_rc(ptr %r684)
  br label %arc_s_137
arc_s_137:
  %r686 = load ptr, ptr %r640
  %r687 = icmp ne ptr %r686, %r675
  br i1 %r687, label %arc_d_138, label %arc_s_139
arc_d_138:
  call void @bs_dec_rc(ptr %r686)
  br label %arc_s_139
arc_s_139:
  %r688 = load ptr, ptr %r5
  %r689 = icmp ne ptr %r688, %r675
  br i1 %r689, label %arc_d_140, label %arc_s_141
arc_d_140:
  call void @bs_dec_rc(ptr %r688)
  br label %arc_s_141
arc_s_141:
  ret ptr %r675
if_e_134:
  br label %if_x_135
if_x_135:
  %r690 = load i64, ptr %r631
  %r691 = inttoptr i64 %r690 to ptr
  %r693 = load ptr, ptr %r27
  %r694 = call i8 @bs_str_eq(ptr %r693, ptr @.str_97)
  %r695 = icmp ne i8 %r694, 0
  store i1 %r695, ptr %r692
  br i1 %r695, label %sc_rhs_142, label %sc_end_143
sc_rhs_142:
  %r696 = load ptr, ptr %r17
  %r697 = call i8 @bs_str_eq(ptr %r696, ptr @.str_205)
  %r698 = icmp ne i8 %r697, 0
  store i1 %r698, ptr %r692
  br label %sc_end_143
sc_end_143:
  %r699 = load i1, ptr %r692
  store i64 0, ptr %r700
  br i1 %r699, label %if_t_144, label %if_e_145
if_t_144:
  %r701 = load ptr, ptr %r5
  %r702 = load ptr, ptr %r3
  %r703 = getelementptr inbounds i8, ptr %r702, i64 24
  %r704 = load ptr, ptr %r703
  %r705 = getelementptr inbounds i64, ptr %r704, i64 0
  %r706 = load i64, ptr %r705
  %r707 = inttoptr i64 %r706 to ptr
  %r708 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r701, ptr %r707)
  store ptr %r708, ptr %r709
  %r710 = load ptr, ptr %r709
  %r711 = getelementptr inbounds i8, ptr %r710, i64 16
  %r712 = load ptr, ptr %r711
  %r713 = load ptr, ptr %r709
  %r714 = getelementptr inbounds i8, ptr %r713, i64 24
  %r715 = load ptr, ptr %r714
  %r716 = load ptr, ptr %r709
  %r717 = getelementptr inbounds i8, ptr %r716, i64 32
  %r718 = load ptr, ptr %r717
  %r719 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r712, ptr %r715, ptr %r718, ptr @.str_37)
  store ptr %r719, ptr %r720
  %r721 = load ptr, ptr %r720
  %r722 = getelementptr inbounds i8, ptr %r721, i64 16
  %r723 = load ptr, ptr %r722
  %r724 = getelementptr inbounds i8, ptr %r723, i64 16
  %r725 = load i64, ptr %r724
  %r726 = add i64 %r725, 1
  store i64 %r726, ptr %r727
  %r728 = load ptr, ptr %r720
  %r729 = getelementptr inbounds i8, ptr %r728, i64 16
  %r730 = load ptr, ptr %r729
  %r731 = getelementptr inbounds i8, ptr %r730, i64 16
  %r732 = load i64, ptr %r731
  %r733 = add i64 %r732, 2
  store i64 %r733, ptr %r734
  %r735 = load ptr, ptr %r720
  %r736 = getelementptr inbounds i8, ptr %r735, i64 16
  %r737 = load ptr, ptr %r736
  %r738 = call ptr @bs_record_reuse(ptr %r737, i64 21)
  %r739 = load i64, ptr %r734
  %r740 = getelementptr inbounds i8, ptr %r738, i64 16
  store i64 %r739, ptr %r740
  call void @bs_inc_rc(ptr %r738)
  store ptr %r738, ptr %r5
  %r741 = load ptr, ptr %r5
  %r742 = load i64, ptr %r727
  %r743 = call ptr @bs_int_to_str(i64 %r742)
  %r744 = call ptr @bs_str_concat(ptr @.str_1, ptr %r743)
  %r745 = call ptr @bs_str_concat(ptr %r744, ptr @.str_206)
  %r746 = load ptr, ptr %r720
  %r747 = getelementptr inbounds i8, ptr %r746, i64 24
  %r748 = load ptr, ptr %r747
  %r749 = call ptr @bs_str_concat(ptr %r745, ptr %r748)
  %r750 = call ptr @bs_str_concat(ptr %r749, ptr @.str_207)
  %r751 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r741, ptr %r750)
  store ptr %r751, ptr %r5
  %r752 = load ptr, ptr %r5
  %r753 = load i64, ptr %r734
  %r754 = call ptr @bs_int_to_str(i64 %r753)
  %r755 = call ptr @bs_str_concat(ptr @.str_1, ptr %r754)
  %r756 = call ptr @bs_str_concat(ptr %r755, ptr @.str_208)
  %r757 = load i64, ptr %r727
  %r758 = call ptr @bs_int_to_str(i64 %r757)
  %r759 = call ptr @bs_str_concat(ptr %r756, ptr %r758)
  %r760 = call ptr @bs_str_concat(ptr %r759, ptr @.str_47)
  %r761 = load ptr, ptr %r720
  %r762 = getelementptr inbounds i8, ptr %r761, i64 24
  %r763 = load ptr, ptr %r762
  %r764 = call ptr @bs_str_concat(ptr %r760, ptr %r763)
  %r765 = call ptr @bs_str_concat(ptr %r764, ptr @.str_12)
  %r766 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r752, ptr %r765)
  store ptr %r766, ptr %r5
  %r767 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r768 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r768)
  %r769 = getelementptr inbounds i8, ptr %r767, i64 16
  store ptr %r768, ptr %r769
  %r770 = load i64, ptr %r734
  %r771 = call ptr @bs_int_to_str(i64 %r770)
  %r772 = call ptr @bs_str_concat(ptr @.str_36, ptr %r771)
  call void @bs_inc_rc(ptr %r772)
  %r773 = getelementptr inbounds i8, ptr %r767, i64 24
  store ptr %r772, ptr %r773
  call void @bs_inc_rc(ptr @.str_14)
  %r774 = getelementptr inbounds i8, ptr %r767, i64 32
  store ptr @.str_14, ptr %r774
  call void @bs_inc_rc(ptr @.str_97)
  %r775 = getelementptr inbounds i8, ptr %r767, i64 40
  store ptr @.str_97, ptr %r775
  %r776 = load ptr, ptr %r720
  %r777 = icmp ne ptr %r776, %r767
  br i1 %r777, label %arc_d_147, label %arc_s_148
arc_d_147:
  call void @bs_dec_rc(ptr %r776)
  br label %arc_s_148
arc_s_148:
  %r778 = load ptr, ptr %r709
  %r779 = icmp ne ptr %r778, %r767
  br i1 %r779, label %arc_d_149, label %arc_s_150
arc_d_149:
  call void @bs_dec_rc(ptr %r778)
  br label %arc_s_150
arc_s_150:
  %r780 = load ptr, ptr %r5
  %r781 = icmp ne ptr %r780, %r767
  br i1 %r781, label %arc_d_151, label %arc_s_152
arc_d_151:
  call void @bs_dec_rc(ptr %r780)
  br label %arc_s_152
arc_s_152:
  ret ptr %r767
if_e_145:
  br label %if_x_146
if_x_146:
  %r782 = load i64, ptr %r700
  %r783 = inttoptr i64 %r782 to ptr
  %r785 = load ptr, ptr %r27
  %r786 = call i8 @bs_str_eq(ptr %r785, ptr @.str_97)
  %r787 = icmp ne i8 %r786, 0
  store i1 %r787, ptr %r784
  br i1 %r787, label %sc_rhs_153, label %sc_end_154
sc_rhs_153:
  %r788 = load ptr, ptr %r17
  %r789 = call i8 @bs_str_eq(ptr %r788, ptr @.str_209)
  %r790 = icmp ne i8 %r789, 0
  store i1 %r790, ptr %r784
  br label %sc_end_154
sc_end_154:
  %r791 = load i1, ptr %r784
  store i64 0, ptr %r792
  br i1 %r791, label %if_t_155, label %if_e_156
if_t_155:
  %r793 = load ptr, ptr %r5
  %r794 = load ptr, ptr %r3
  %r795 = getelementptr inbounds i8, ptr %r794, i64 24
  %r796 = load ptr, ptr %r795
  %r797 = getelementptr inbounds i64, ptr %r796, i64 0
  %r798 = load i64, ptr %r797
  %r799 = inttoptr i64 %r798 to ptr
  %r800 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r793, ptr %r799)
  store ptr %r800, ptr %r801
  %r802 = load ptr, ptr %r801
  %r803 = getelementptr inbounds i8, ptr %r802, i64 16
  %r804 = load ptr, ptr %r803
  %r805 = load ptr, ptr %r801
  %r806 = getelementptr inbounds i8, ptr %r805, i64 24
  %r807 = load ptr, ptr %r806
  %r808 = load ptr, ptr %r801
  %r809 = getelementptr inbounds i8, ptr %r808, i64 32
  %r810 = load ptr, ptr %r809
  %r811 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r804, ptr %r807, ptr %r810, ptr @.str_14)
  store ptr %r811, ptr %r812
  %r813 = load ptr, ptr %r812
  %r814 = getelementptr inbounds i8, ptr %r813, i64 16
  %r815 = load ptr, ptr %r814
  %r816 = getelementptr inbounds i8, ptr %r815, i64 16
  %r817 = load i64, ptr %r816
  %r818 = add i64 %r817, 1
  store i64 %r818, ptr %r819
  %r820 = load ptr, ptr %r812
  %r821 = getelementptr inbounds i8, ptr %r820, i64 16
  %r822 = load ptr, ptr %r821
  %r823 = call ptr @bs_record_reuse(ptr %r822, i64 21)
  %r824 = load i64, ptr %r819
  %r825 = getelementptr inbounds i8, ptr %r823, i64 16
  store i64 %r824, ptr %r825
  %r826 = load i64, ptr %r819
  %r827 = call ptr @bs_int_to_str(i64 %r826)
  %r828 = call ptr @bs_str_concat(ptr @.str_1, ptr %r827)
  %r829 = call ptr @bs_str_concat(ptr %r828, ptr @.str_210)
  %r830 = load ptr, ptr %r812
  %r831 = getelementptr inbounds i8, ptr %r830, i64 24
  %r832 = load ptr, ptr %r831
  %r833 = call ptr @bs_str_concat(ptr %r829, ptr %r832)
  %r834 = call ptr @bs_str_concat(ptr %r833, ptr @.str_12)
  %r835 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r823, ptr %r834)
  store ptr %r835, ptr %r5
  %r836 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r837 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r837)
  %r838 = getelementptr inbounds i8, ptr %r836, i64 16
  store ptr %r837, ptr %r838
  %r839 = load i64, ptr %r819
  %r840 = call ptr @bs_int_to_str(i64 %r839)
  %r841 = call ptr @bs_str_concat(ptr @.str_36, ptr %r840)
  call void @bs_inc_rc(ptr %r841)
  %r842 = getelementptr inbounds i8, ptr %r836, i64 24
  store ptr %r841, ptr %r842
  call void @bs_inc_rc(ptr @.str_14)
  %r843 = getelementptr inbounds i8, ptr %r836, i64 32
  store ptr @.str_14, ptr %r843
  call void @bs_inc_rc(ptr @.str_97)
  %r844 = getelementptr inbounds i8, ptr %r836, i64 40
  store ptr @.str_97, ptr %r844
  %r845 = load ptr, ptr %r812
  %r846 = icmp ne ptr %r845, %r836
  br i1 %r846, label %arc_d_158, label %arc_s_159
arc_d_158:
  call void @bs_dec_rc(ptr %r845)
  br label %arc_s_159
arc_s_159:
  %r847 = load ptr, ptr %r801
  %r848 = icmp ne ptr %r847, %r836
  br i1 %r848, label %arc_d_160, label %arc_s_161
arc_d_160:
  call void @bs_dec_rc(ptr %r847)
  br label %arc_s_161
arc_s_161:
  %r849 = load ptr, ptr %r5
  %r850 = icmp ne ptr %r849, %r836
  br i1 %r850, label %arc_d_162, label %arc_s_163
arc_d_162:
  call void @bs_dec_rc(ptr %r849)
  br label %arc_s_163
arc_s_163:
  ret ptr %r836
if_e_156:
  br label %if_x_157
if_x_157:
  %r851 = load i64, ptr %r792
  %r852 = inttoptr i64 %r851 to ptr
  %r854 = load ptr, ptr %r27
  %r855 = call i8 @bs_str_eq(ptr %r854, ptr @.str_98)
  %r856 = icmp ne i8 %r855, 0
  store i1 %r856, ptr %r853
  br i1 %r856, label %sc_rhs_164, label %sc_end_165
sc_rhs_164:
  %r857 = load ptr, ptr %r17
  %r858 = call i8 @bs_str_eq(ptr %r857, ptr @.str_205)
  %r859 = icmp ne i8 %r858, 0
  store i1 %r859, ptr %r853
  br label %sc_end_165
sc_end_165:
  %r860 = load i1, ptr %r853
  store i64 0, ptr %r861
  br i1 %r860, label %if_t_166, label %if_e_167
if_t_166:
  %r862 = load ptr, ptr %r5
  %r863 = load ptr, ptr %r3
  %r864 = getelementptr inbounds i8, ptr %r863, i64 24
  %r865 = load ptr, ptr %r864
  %r866 = getelementptr inbounds i64, ptr %r865, i64 0
  %r867 = load i64, ptr %r866
  %r868 = inttoptr i64 %r867 to ptr
  %r869 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r862, ptr %r868)
  store ptr %r869, ptr %r870
  %r871 = load ptr, ptr %r870
  %r872 = getelementptr inbounds i8, ptr %r871, i64 16
  %r873 = load ptr, ptr %r872
  %r874 = load ptr, ptr %r870
  %r875 = getelementptr inbounds i8, ptr %r874, i64 24
  %r876 = load ptr, ptr %r875
  %r877 = load ptr, ptr %r870
  %r878 = getelementptr inbounds i8, ptr %r877, i64 32
  %r879 = load ptr, ptr %r878
  %r880 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r873, ptr %r876, ptr %r879, ptr @.str_37)
  store ptr %r880, ptr %r881
  %r882 = load ptr, ptr %r881
  %r883 = getelementptr inbounds i8, ptr %r882, i64 16
  %r884 = load ptr, ptr %r883
  %r885 = getelementptr inbounds i8, ptr %r884, i64 16
  %r886 = load i64, ptr %r885
  %r887 = add i64 %r886, 1
  store i64 %r887, ptr %r888
  %r889 = load ptr, ptr %r881
  %r890 = getelementptr inbounds i8, ptr %r889, i64 16
  %r891 = load ptr, ptr %r890
  %r892 = getelementptr inbounds i8, ptr %r891, i64 16
  %r893 = load i64, ptr %r892
  %r894 = add i64 %r893, 2
  store i64 %r894, ptr %r895
  %r896 = load ptr, ptr %r881
  %r897 = getelementptr inbounds i8, ptr %r896, i64 16
  %r898 = load ptr, ptr %r897
  %r899 = getelementptr inbounds i8, ptr %r898, i64 16
  %r900 = load i64, ptr %r899
  %r901 = add i64 %r900, 3
  store i64 %r901, ptr %r902
  %r903 = load ptr, ptr %r881
  %r904 = getelementptr inbounds i8, ptr %r903, i64 16
  %r905 = load ptr, ptr %r904
  %r906 = call ptr @bs_record_reuse(ptr %r905, i64 21)
  %r907 = load i64, ptr %r902
  %r908 = getelementptr inbounds i8, ptr %r906, i64 16
  store i64 %r907, ptr %r908
  call void @bs_inc_rc(ptr %r906)
  store ptr %r906, ptr %r5
  %r909 = load ptr, ptr %r5
  %r910 = load i64, ptr %r888
  %r911 = call ptr @bs_int_to_str(i64 %r910)
  %r912 = call ptr @bs_str_concat(ptr @.str_1, ptr %r911)
  %r913 = call ptr @bs_str_concat(ptr %r912, ptr @.str_206)
  %r914 = load ptr, ptr %r881
  %r915 = getelementptr inbounds i8, ptr %r914, i64 24
  %r916 = load ptr, ptr %r915
  %r917 = call ptr @bs_str_concat(ptr %r913, ptr %r916)
  %r918 = call ptr @bs_str_concat(ptr %r917, ptr @.str_207)
  %r919 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r909, ptr %r918)
  store ptr %r919, ptr %r5
  %r920 = load ptr, ptr %r5
  %r921 = load i64, ptr %r895
  %r922 = call ptr @bs_int_to_str(i64 %r921)
  %r923 = call ptr @bs_str_concat(ptr @.str_1, ptr %r922)
  %r924 = call ptr @bs_str_concat(ptr %r923, ptr @.str_211)
  %r925 = load ptr, ptr %r881
  %r926 = getelementptr inbounds i8, ptr %r925, i64 24
  %r927 = load ptr, ptr %r926
  %r928 = call ptr @bs_str_concat(ptr %r924, ptr %r927)
  %r929 = call ptr @bs_str_concat(ptr %r928, ptr @.str_212)
  %r930 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r920, ptr %r929)
  store ptr %r930, ptr %r5
  %r931 = load ptr, ptr %r5
  %r932 = load i64, ptr %r902
  %r933 = call ptr @bs_int_to_str(i64 %r932)
  %r934 = call ptr @bs_str_concat(ptr @.str_1, ptr %r933)
  %r935 = call ptr @bs_str_concat(ptr %r934, ptr @.str_213)
  %r936 = load i64, ptr %r888
  %r937 = call ptr @bs_int_to_str(i64 %r936)
  %r938 = call ptr @bs_str_concat(ptr %r935, ptr %r937)
  %r939 = call ptr @bs_str_concat(ptr %r938, ptr @.str_35)
  %r940 = load i64, ptr %r895
  %r941 = call ptr @bs_int_to_str(i64 %r940)
  %r942 = call ptr @bs_str_concat(ptr %r939, ptr %r941)
  %r943 = call ptr @bs_str_concat(ptr %r942, ptr @.str_12)
  %r944 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r931, ptr %r943)
  store ptr %r944, ptr %r5
  %r945 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r946 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r946)
  %r947 = getelementptr inbounds i8, ptr %r945, i64 16
  store ptr %r946, ptr %r947
  %r948 = load i64, ptr %r902
  %r949 = call ptr @bs_int_to_str(i64 %r948)
  %r950 = call ptr @bs_str_concat(ptr @.str_36, ptr %r949)
  call void @bs_inc_rc(ptr %r950)
  %r951 = getelementptr inbounds i8, ptr %r945, i64 24
  store ptr %r950, ptr %r951
  call void @bs_inc_rc(ptr @.str_14)
  %r952 = getelementptr inbounds i8, ptr %r945, i64 32
  store ptr @.str_14, ptr %r952
  call void @bs_inc_rc(ptr @.str_98)
  %r953 = getelementptr inbounds i8, ptr %r945, i64 40
  store ptr @.str_98, ptr %r953
  %r954 = load ptr, ptr %r881
  %r955 = icmp ne ptr %r954, %r945
  br i1 %r955, label %arc_d_169, label %arc_s_170
arc_d_169:
  call void @bs_dec_rc(ptr %r954)
  br label %arc_s_170
arc_s_170:
  %r956 = load ptr, ptr %r870
  %r957 = icmp ne ptr %r956, %r945
  br i1 %r957, label %arc_d_171, label %arc_s_172
arc_d_171:
  call void @bs_dec_rc(ptr %r956)
  br label %arc_s_172
arc_s_172:
  %r958 = load ptr, ptr %r5
  %r959 = icmp ne ptr %r958, %r945
  br i1 %r959, label %arc_d_173, label %arc_s_174
arc_d_173:
  call void @bs_dec_rc(ptr %r958)
  br label %arc_s_174
arc_s_174:
  ret ptr %r945
if_e_167:
  br label %if_x_168
if_x_168:
  %r960 = load i64, ptr %r861
  %r961 = inttoptr i64 %r960 to ptr
  %r963 = load ptr, ptr %r27
  %r964 = call i8 @bs_str_eq(ptr %r963, ptr @.str_98)
  %r965 = icmp ne i8 %r964, 0
  store i1 %r965, ptr %r962
  br i1 %r965, label %sc_rhs_175, label %sc_end_176
sc_rhs_175:
  %r966 = load ptr, ptr %r17
  %r967 = call i8 @bs_str_eq(ptr %r966, ptr @.str_214)
  %r968 = icmp ne i8 %r967, 0
  store i1 %r968, ptr %r962
  br label %sc_end_176
sc_end_176:
  %r969 = load i1, ptr %r962
  store i64 0, ptr %r970
  br i1 %r969, label %if_t_177, label %if_e_178
if_t_177:
  %r971 = load ptr, ptr %r5
  %r972 = load ptr, ptr %r3
  %r973 = getelementptr inbounds i8, ptr %r972, i64 24
  %r974 = load ptr, ptr %r973
  %r975 = getelementptr inbounds i64, ptr %r974, i64 0
  %r976 = load i64, ptr %r975
  %r977 = inttoptr i64 %r976 to ptr
  %r978 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r971, ptr %r977)
  store ptr %r978, ptr %r979
  %r980 = load ptr, ptr %r979
  %r981 = getelementptr inbounds i8, ptr %r980, i64 16
  %r982 = load ptr, ptr %r981
  %r983 = load ptr, ptr %r979
  %r984 = getelementptr inbounds i8, ptr %r983, i64 24
  %r985 = load ptr, ptr %r984
  %r986 = load ptr, ptr %r979
  %r987 = getelementptr inbounds i8, ptr %r986, i64 32
  %r988 = load ptr, ptr %r987
  %r989 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r982, ptr %r985, ptr %r988, ptr @.str_14)
  store ptr %r989, ptr %r990
  %r991 = load ptr, ptr %r990
  %r992 = getelementptr inbounds i8, ptr %r991, i64 16
  %r993 = load ptr, ptr %r992
  %r994 = getelementptr inbounds i8, ptr %r993, i64 16
  %r995 = load i64, ptr %r994
  %r996 = add i64 %r995, 1
  store i64 %r996, ptr %r997
  %r998 = load ptr, ptr %r990
  %r999 = getelementptr inbounds i8, ptr %r998, i64 16
  %r1000 = load ptr, ptr %r999
  %r1001 = call ptr @bs_record_reuse(ptr %r1000, i64 21)
  %r1002 = load i64, ptr %r997
  %r1003 = getelementptr inbounds i8, ptr %r1001, i64 16
  store i64 %r1002, ptr %r1003
  %r1004 = load i64, ptr %r997
  %r1005 = call ptr @bs_int_to_str(i64 %r1004)
  %r1006 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1005)
  %r1007 = call ptr @bs_str_concat(ptr %r1006, ptr @.str_215)
  %r1008 = load ptr, ptr %r990
  %r1009 = getelementptr inbounds i8, ptr %r1008, i64 24
  %r1010 = load ptr, ptr %r1009
  %r1011 = call ptr @bs_str_concat(ptr %r1007, ptr %r1010)
  %r1012 = call ptr @bs_str_concat(ptr %r1011, ptr @.str_12)
  %r1013 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1001, ptr %r1012)
  store ptr %r1013, ptr %r5
  %r1014 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1015 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1015)
  %r1016 = getelementptr inbounds i8, ptr %r1014, i64 16
  store ptr %r1015, ptr %r1016
  %r1017 = load i64, ptr %r997
  %r1018 = call ptr @bs_int_to_str(i64 %r1017)
  %r1019 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1018)
  call void @bs_inc_rc(ptr %r1019)
  %r1020 = getelementptr inbounds i8, ptr %r1014, i64 24
  store ptr %r1019, ptr %r1020
  call void @bs_inc_rc(ptr @.str_14)
  %r1021 = getelementptr inbounds i8, ptr %r1014, i64 32
  store ptr @.str_14, ptr %r1021
  call void @bs_inc_rc(ptr @.str_98)
  %r1022 = getelementptr inbounds i8, ptr %r1014, i64 40
  store ptr @.str_98, ptr %r1022
  %r1023 = load ptr, ptr %r990
  %r1024 = icmp ne ptr %r1023, %r1014
  br i1 %r1024, label %arc_d_180, label %arc_s_181
arc_d_180:
  call void @bs_dec_rc(ptr %r1023)
  br label %arc_s_181
arc_s_181:
  %r1025 = load ptr, ptr %r979
  %r1026 = icmp ne ptr %r1025, %r1014
  br i1 %r1026, label %arc_d_182, label %arc_s_183
arc_d_182:
  call void @bs_dec_rc(ptr %r1025)
  br label %arc_s_183
arc_s_183:
  %r1027 = load ptr, ptr %r5
  %r1028 = icmp ne ptr %r1027, %r1014
  br i1 %r1028, label %arc_d_184, label %arc_s_185
arc_d_184:
  call void @bs_dec_rc(ptr %r1027)
  br label %arc_s_185
arc_s_185:
  ret ptr %r1014
if_e_178:
  br label %if_x_179
if_x_179:
  %r1029 = load i64, ptr %r970
  %r1030 = inttoptr i64 %r1029 to ptr
  %r1032 = load ptr, ptr %r27
  %r1033 = call i8 @bs_str_eq(ptr %r1032, ptr @.str_99)
  %r1034 = icmp ne i8 %r1033, 0
  store i1 %r1034, ptr %r1031
  br i1 %r1034, label %sc_rhs_186, label %sc_end_187
sc_rhs_186:
  %r1035 = load ptr, ptr %r17
  %r1036 = call i8 @bs_str_eq(ptr %r1035, ptr @.str_205)
  %r1037 = icmp ne i8 %r1036, 0
  store i1 %r1037, ptr %r1031
  br label %sc_end_187
sc_end_187:
  %r1038 = load i1, ptr %r1031
  store i64 0, ptr %r1039
  br i1 %r1038, label %if_t_188, label %if_e_189
if_t_188:
  %r1040 = load ptr, ptr %r5
  %r1041 = load ptr, ptr %r3
  %r1042 = getelementptr inbounds i8, ptr %r1041, i64 24
  %r1043 = load ptr, ptr %r1042
  %r1044 = getelementptr inbounds i64, ptr %r1043, i64 0
  %r1045 = load i64, ptr %r1044
  %r1046 = inttoptr i64 %r1045 to ptr
  %r1047 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1040, ptr %r1046)
  store ptr %r1047, ptr %r1048
  %r1049 = load ptr, ptr %r1048
  %r1050 = getelementptr inbounds i8, ptr %r1049, i64 16
  %r1051 = load ptr, ptr %r1050
  %r1052 = load ptr, ptr %r1048
  %r1053 = getelementptr inbounds i8, ptr %r1052, i64 24
  %r1054 = load ptr, ptr %r1053
  %r1055 = load ptr, ptr %r1048
  %r1056 = getelementptr inbounds i8, ptr %r1055, i64 32
  %r1057 = load ptr, ptr %r1056
  %r1058 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1051, ptr %r1054, ptr %r1057, ptr @.str_37)
  store ptr %r1058, ptr %r1059
  %r1060 = load ptr, ptr %r1059
  %r1061 = getelementptr inbounds i8, ptr %r1060, i64 16
  %r1062 = load ptr, ptr %r1061
  %r1063 = getelementptr inbounds i8, ptr %r1062, i64 16
  %r1064 = load i64, ptr %r1063
  %r1065 = add i64 %r1064, 1
  store i64 %r1065, ptr %r1066
  %r1067 = load ptr, ptr %r1059
  %r1068 = getelementptr inbounds i8, ptr %r1067, i64 16
  %r1069 = load ptr, ptr %r1068
  %r1070 = getelementptr inbounds i8, ptr %r1069, i64 16
  %r1071 = load i64, ptr %r1070
  %r1072 = add i64 %r1071, 2
  store i64 %r1072, ptr %r1073
  %r1074 = load ptr, ptr %r1059
  %r1075 = getelementptr inbounds i8, ptr %r1074, i64 16
  %r1076 = load ptr, ptr %r1075
  %r1077 = getelementptr inbounds i8, ptr %r1076, i64 16
  %r1078 = load i64, ptr %r1077
  %r1079 = add i64 %r1078, 3
  store i64 %r1079, ptr %r1080
  %r1081 = load ptr, ptr %r1059
  %r1082 = getelementptr inbounds i8, ptr %r1081, i64 16
  %r1083 = load ptr, ptr %r1082
  %r1084 = call ptr @bs_record_reuse(ptr %r1083, i64 21)
  %r1085 = load i64, ptr %r1080
  %r1086 = getelementptr inbounds i8, ptr %r1084, i64 16
  store i64 %r1085, ptr %r1086
  call void @bs_inc_rc(ptr %r1084)
  store ptr %r1084, ptr %r5
  %r1087 = load ptr, ptr %r5
  %r1088 = load i64, ptr %r1066
  %r1089 = call ptr @bs_int_to_str(i64 %r1088)
  %r1090 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1089)
  %r1091 = call ptr @bs_str_concat(ptr %r1090, ptr @.str_206)
  %r1092 = load ptr, ptr %r1059
  %r1093 = getelementptr inbounds i8, ptr %r1092, i64 24
  %r1094 = load ptr, ptr %r1093
  %r1095 = call ptr @bs_str_concat(ptr %r1091, ptr %r1094)
  %r1096 = call ptr @bs_str_concat(ptr %r1095, ptr @.str_207)
  %r1097 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1087, ptr %r1096)
  store ptr %r1097, ptr %r5
  %r1098 = load ptr, ptr %r5
  %r1099 = load i64, ptr %r1073
  %r1100 = call ptr @bs_int_to_str(i64 %r1099)
  %r1101 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1100)
  %r1102 = call ptr @bs_str_concat(ptr %r1101, ptr @.str_211)
  %r1103 = load ptr, ptr %r1059
  %r1104 = getelementptr inbounds i8, ptr %r1103, i64 24
  %r1105 = load ptr, ptr %r1104
  %r1106 = call ptr @bs_str_concat(ptr %r1102, ptr %r1105)
  %r1107 = call ptr @bs_str_concat(ptr %r1106, ptr @.str_212)
  %r1108 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1098, ptr %r1107)
  store ptr %r1108, ptr %r5
  %r1109 = load ptr, ptr %r5
  %r1110 = load i64, ptr %r1080
  %r1111 = call ptr @bs_int_to_str(i64 %r1110)
  %r1112 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1111)
  %r1113 = call ptr @bs_str_concat(ptr %r1112, ptr @.str_216)
  %r1114 = load i64, ptr %r1066
  %r1115 = call ptr @bs_int_to_str(i64 %r1114)
  %r1116 = call ptr @bs_str_concat(ptr %r1113, ptr %r1115)
  %r1117 = call ptr @bs_str_concat(ptr %r1116, ptr @.str_35)
  %r1118 = load i64, ptr %r1073
  %r1119 = call ptr @bs_int_to_str(i64 %r1118)
  %r1120 = call ptr @bs_str_concat(ptr %r1117, ptr %r1119)
  %r1121 = call ptr @bs_str_concat(ptr %r1120, ptr @.str_12)
  %r1122 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1109, ptr %r1121)
  store ptr %r1122, ptr %r5
  %r1123 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1124 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1124)
  %r1125 = getelementptr inbounds i8, ptr %r1123, i64 16
  store ptr %r1124, ptr %r1125
  %r1126 = load i64, ptr %r1080
  %r1127 = call ptr @bs_int_to_str(i64 %r1126)
  %r1128 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1127)
  call void @bs_inc_rc(ptr %r1128)
  %r1129 = getelementptr inbounds i8, ptr %r1123, i64 24
  store ptr %r1128, ptr %r1129
  call void @bs_inc_rc(ptr @.str_14)
  %r1130 = getelementptr inbounds i8, ptr %r1123, i64 32
  store ptr @.str_14, ptr %r1130
  call void @bs_inc_rc(ptr @.str_99)
  %r1131 = getelementptr inbounds i8, ptr %r1123, i64 40
  store ptr @.str_99, ptr %r1131
  %r1132 = load ptr, ptr %r1059
  %r1133 = icmp ne ptr %r1132, %r1123
  br i1 %r1133, label %arc_d_191, label %arc_s_192
arc_d_191:
  call void @bs_dec_rc(ptr %r1132)
  br label %arc_s_192
arc_s_192:
  %r1134 = load ptr, ptr %r1048
  %r1135 = icmp ne ptr %r1134, %r1123
  br i1 %r1135, label %arc_d_193, label %arc_s_194
arc_d_193:
  call void @bs_dec_rc(ptr %r1134)
  br label %arc_s_194
arc_s_194:
  %r1136 = load ptr, ptr %r5
  %r1137 = icmp ne ptr %r1136, %r1123
  br i1 %r1137, label %arc_d_195, label %arc_s_196
arc_d_195:
  call void @bs_dec_rc(ptr %r1136)
  br label %arc_s_196
arc_s_196:
  ret ptr %r1123
if_e_189:
  br label %if_x_190
if_x_190:
  %r1138 = load i64, ptr %r1039
  %r1139 = inttoptr i64 %r1138 to ptr
  %r1141 = load ptr, ptr %r27
  %r1142 = call i8 @bs_str_eq(ptr %r1141, ptr @.str_99)
  %r1143 = icmp ne i8 %r1142, 0
  store i1 %r1143, ptr %r1140
  br i1 %r1143, label %sc_rhs_197, label %sc_end_198
sc_rhs_197:
  %r1144 = load ptr, ptr %r17
  %r1145 = call i8 @bs_str_eq(ptr %r1144, ptr @.str_214)
  %r1146 = icmp ne i8 %r1145, 0
  store i1 %r1146, ptr %r1140
  br label %sc_end_198
sc_end_198:
  %r1147 = load i1, ptr %r1140
  store i64 0, ptr %r1148
  br i1 %r1147, label %if_t_199, label %if_e_200
if_t_199:
  %r1149 = load ptr, ptr %r3
  %r1150 = getelementptr inbounds i8, ptr %r1149, i64 24
  %r1151 = load ptr, ptr %r1150
  %r1152 = getelementptr inbounds i64, ptr %r1151, i64 0
  %r1153 = load i64, ptr %r1152
  %r1154 = inttoptr i64 %r1153 to ptr
  store i64 0, ptr %r1155
  %r1156 = getelementptr inbounds i8, ptr %r1154, i64 16
  %r1157 = load i64, ptr %r1156
  %r1158 = icmp eq i64 %r1157, 21
  br i1 %r1158, label %m_arm_203, label %m_next_204
m_arm_203:
  %r1159 = getelementptr inbounds i8, ptr %r1154, i64 24
  %r1160 = load i64, ptr %r1159
  %r1162 = inttoptr i64 %r1160 to ptr
  store ptr %r1162, ptr %r1161
  store i64 0, ptr %r1163
  br i1 true, label %if_t_205, label %if_e_206
if_t_205:
  %r1164 = load ptr, ptr %r1161
  %r1165 = getelementptr inbounds i8, ptr %r1164, i64 12
  %r1166 = load i32, ptr %r1165
  %r1167 = zext i32 %r1166 to i64
  store i64 %r1167, ptr %r1168
  %r1169 = load ptr, ptr %r5
  %r1170 = getelementptr inbounds i8, ptr %r1169, i64 16
  %r1171 = load i64, ptr %r1170
  %r1172 = add i64 %r1171, 1
  store i64 %r1172, ptr %r1173
  %r1174 = load i64, ptr %r1168
  %r1175 = mul i64 %r1174, 8
  store i64 %r1175, ptr %r1176
  %r1177 = load ptr, ptr %r5
  %r1178 = call ptr @bs_record_reuse(ptr %r1177, i64 21)
  %r1179 = load i64, ptr %r1173
  %r1180 = getelementptr inbounds i8, ptr %r1178, i64 16
  store i64 %r1179, ptr %r1180
  %r1181 = load i64, ptr %r1173
  %r1182 = call ptr @bs_int_to_str(i64 %r1181)
  %r1183 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1182)
  %r1184 = call ptr @bs_str_concat(ptr %r1183, ptr @.str_217)
  %r1185 = load i64, ptr %r1168
  %r1186 = call ptr @bs_int_to_str(i64 %r1185)
  %r1187 = call ptr @bs_str_concat(ptr %r1184, ptr %r1186)
  %r1188 = call ptr @bs_str_concat(ptr %r1187, ptr @.str_47)
  %r1189 = load i64, ptr %r1176
  %r1190 = call ptr @bs_int_to_str(i64 %r1189)
  %r1191 = call ptr @bs_str_concat(ptr %r1188, ptr %r1190)
  %r1192 = call ptr @bs_str_concat(ptr %r1191, ptr @.str_12)
  %r1193 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1178, ptr %r1192)
  store ptr %r1193, ptr %r5
  store i64 0, ptr %r1194
  br label %w_c_208
w_c_208:
  %r1195 = load i64, ptr %r1194
  %r1196 = load i64, ptr %r1168
  %r1197 = icmp slt i64 %r1195, %r1196
  br i1 %r1197, label %w_b_209, label %w_e_210
w_b_209:
  %r1198 = load ptr, ptr %r5
  %r1199 = load ptr, ptr %r1161
  %r1200 = load i64, ptr %r1194
  %r1201 = getelementptr inbounds i8, ptr %r1199, i64 24
  %r1202 = load ptr, ptr %r1201
  %r1203 = getelementptr inbounds i64, ptr %r1202, i64 %r1200
  %r1204 = load i64, ptr %r1203
  %r1205 = inttoptr i64 %r1204 to ptr
  %r1206 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1198, ptr %r1205)
  store ptr %r1206, ptr %r1207
  %r1208 = load ptr, ptr %r1207
  %r1209 = getelementptr inbounds i8, ptr %r1208, i64 16
  %r1210 = load ptr, ptr %r1209
  %r1211 = load ptr, ptr %r1207
  %r1212 = getelementptr inbounds i8, ptr %r1211, i64 24
  %r1213 = load ptr, ptr %r1212
  %r1214 = load ptr, ptr %r1207
  %r1215 = getelementptr inbounds i8, ptr %r1214, i64 32
  %r1216 = load ptr, ptr %r1215
  %r1217 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1210, ptr %r1213, ptr %r1216, ptr @.str_75)
  store ptr %r1217, ptr %r1218
  %r1219 = load i64, ptr %r1194
  %r1220 = mul i64 %r1219, 8
  %r1221 = add i64 16, %r1220
  store i64 %r1221, ptr %r1222
  %r1223 = load ptr, ptr %r1218
  %r1224 = getelementptr inbounds i8, ptr %r1223, i64 16
  %r1225 = load ptr, ptr %r1224
  %r1226 = getelementptr inbounds i8, ptr %r1225, i64 16
  %r1227 = load i64, ptr %r1226
  %r1228 = add i64 %r1227, 1
  store i64 %r1228, ptr %r1229
  %r1230 = load ptr, ptr %r1218
  %r1231 = getelementptr inbounds i8, ptr %r1230, i64 16
  %r1232 = load ptr, ptr %r1231
  %r1233 = call ptr @bs_record_reuse(ptr %r1232, i64 21)
  %r1234 = load i64, ptr %r1229
  %r1235 = getelementptr inbounds i8, ptr %r1233, i64 16
  store i64 %r1234, ptr %r1235
  call void @bs_inc_rc(ptr %r1233)
  store ptr %r1233, ptr %r5
  %r1236 = load ptr, ptr %r5
  %r1237 = load i64, ptr %r1229
  %r1238 = call ptr @bs_int_to_str(i64 %r1237)
  %r1239 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1238)
  %r1240 = call ptr @bs_str_concat(ptr %r1239, ptr @.str_218)
  %r1241 = load i64, ptr %r1173
  %r1242 = call ptr @bs_int_to_str(i64 %r1241)
  %r1243 = call ptr @bs_str_concat(ptr %r1240, ptr %r1242)
  %r1244 = call ptr @bs_str_concat(ptr %r1243, ptr @.str_47)
  %r1245 = load i64, ptr %r1222
  %r1246 = call ptr @bs_int_to_str(i64 %r1245)
  %r1247 = call ptr @bs_str_concat(ptr %r1244, ptr %r1246)
  %r1248 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1236, ptr %r1247)
  store ptr %r1248, ptr %r5
  %r1249 = load ptr, ptr %r5
  %r1250 = load ptr, ptr %r1218
  %r1251 = getelementptr inbounds i8, ptr %r1250, i64 24
  %r1252 = load ptr, ptr %r1251
  %r1253 = call ptr @bs_str_concat(ptr @.str_219, ptr %r1252)
  %r1254 = call ptr @bs_str_concat(ptr %r1253, ptr @.str_30)
  %r1255 = load i64, ptr %r1229
  %r1256 = call ptr @bs_int_to_str(i64 %r1255)
  %r1257 = call ptr @bs_str_concat(ptr %r1254, ptr %r1256)
  %r1258 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1249, ptr %r1257)
  store ptr %r1258, ptr %r5
  %r1259 = load i64, ptr %r1194
  %r1260 = add i64 %r1259, 1
  store i64 %r1260, ptr %r1194
  %r1261 = load ptr, ptr %r1218
  call void @bs_dec_rc(ptr %r1261)
  %r1262 = load ptr, ptr %r1207
  call void @bs_dec_rc(ptr %r1262)
  br label %w_c_208
w_e_210:
  %r1263 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1264 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1264)
  %r1265 = getelementptr inbounds i8, ptr %r1263, i64 16
  store ptr %r1264, ptr %r1265
  %r1266 = load i64, ptr %r1173
  %r1267 = call ptr @bs_int_to_str(i64 %r1266)
  %r1268 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1267)
  call void @bs_inc_rc(ptr %r1268)
  %r1269 = getelementptr inbounds i8, ptr %r1263, i64 24
  store ptr %r1268, ptr %r1269
  call void @bs_inc_rc(ptr @.str_14)
  %r1270 = getelementptr inbounds i8, ptr %r1263, i64 32
  store ptr @.str_14, ptr %r1270
  call void @bs_inc_rc(ptr @.str_99)
  %r1271 = getelementptr inbounds i8, ptr %r1263, i64 40
  store ptr @.str_99, ptr %r1271
  %r1272 = load ptr, ptr %r5
  %r1273 = icmp ne ptr %r1272, %r1263
  br i1 %r1273, label %arc_d_211, label %arc_s_212
arc_d_211:
  call void @bs_dec_rc(ptr %r1272)
  br label %arc_s_212
arc_s_212:
  ret ptr %r1263
if_e_206:
  br label %if_x_207
if_x_207:
  %r1274 = load i64, ptr %r1163
  %r1275 = inttoptr i64 %r1274 to ptr
  %r1276 = ptrtoint ptr %r1275 to i64
  store i64 %r1276, ptr %r1155
  br label %m_end_202
m_next_204:
  store i64 0, ptr %r1277
  br i1 true, label %if_t_213, label %if_e_214
if_t_213:
  %r1278 = load ptr, ptr %r5
  %r1279 = load ptr, ptr %r3
  %r1280 = getelementptr inbounds i8, ptr %r1279, i64 24
  %r1281 = load ptr, ptr %r1280
  %r1282 = getelementptr inbounds i64, ptr %r1281, i64 0
  %r1283 = load i64, ptr %r1282
  %r1284 = inttoptr i64 %r1283 to ptr
  %r1285 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1278, ptr %r1284)
  store ptr %r1285, ptr %r1286
  %r1287 = load ptr, ptr %r1286
  %r1288 = getelementptr inbounds i8, ptr %r1287, i64 16
  %r1289 = load ptr, ptr %r1288
  %r1290 = load ptr, ptr %r1286
  %r1291 = getelementptr inbounds i8, ptr %r1290, i64 24
  %r1292 = load ptr, ptr %r1291
  %r1293 = load ptr, ptr %r1286
  %r1294 = getelementptr inbounds i8, ptr %r1293, i64 32
  %r1295 = load ptr, ptr %r1294
  %r1296 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1289, ptr %r1292, ptr %r1295, ptr @.str_14)
  store ptr %r1296, ptr %r1297
  %r1298 = load ptr, ptr %r1297
  %r1299 = getelementptr inbounds i8, ptr %r1298, i64 16
  %r1300 = load ptr, ptr %r1299
  %r1301 = getelementptr inbounds i8, ptr %r1300, i64 16
  %r1302 = load i64, ptr %r1301
  %r1303 = add i64 %r1302, 1
  store i64 %r1303, ptr %r1304
  %r1305 = load ptr, ptr %r1297
  %r1306 = getelementptr inbounds i8, ptr %r1305, i64 16
  %r1307 = load ptr, ptr %r1306
  %r1308 = call ptr @bs_record_reuse(ptr %r1307, i64 21)
  %r1309 = load i64, ptr %r1304
  %r1310 = getelementptr inbounds i8, ptr %r1308, i64 16
  store i64 %r1309, ptr %r1310
  %r1311 = load i64, ptr %r1304
  %r1312 = call ptr @bs_int_to_str(i64 %r1311)
  %r1313 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1312)
  %r1314 = call ptr @bs_str_concat(ptr %r1313, ptr @.str_220)
  %r1315 = load ptr, ptr %r1297
  %r1316 = getelementptr inbounds i8, ptr %r1315, i64 24
  %r1317 = load ptr, ptr %r1316
  %r1318 = call ptr @bs_str_concat(ptr %r1314, ptr %r1317)
  %r1319 = call ptr @bs_str_concat(ptr %r1318, ptr @.str_12)
  %r1320 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1308, ptr %r1319)
  store ptr %r1320, ptr %r5
  %r1321 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1322 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1322)
  %r1323 = getelementptr inbounds i8, ptr %r1321, i64 16
  store ptr %r1322, ptr %r1323
  %r1324 = load i64, ptr %r1304
  %r1325 = call ptr @bs_int_to_str(i64 %r1324)
  %r1326 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1325)
  call void @bs_inc_rc(ptr %r1326)
  %r1327 = getelementptr inbounds i8, ptr %r1321, i64 24
  store ptr %r1326, ptr %r1327
  call void @bs_inc_rc(ptr @.str_14)
  %r1328 = getelementptr inbounds i8, ptr %r1321, i64 32
  store ptr @.str_14, ptr %r1328
  call void @bs_inc_rc(ptr @.str_99)
  %r1329 = getelementptr inbounds i8, ptr %r1321, i64 40
  store ptr @.str_99, ptr %r1329
  %r1330 = load ptr, ptr %r1297
  %r1331 = icmp ne ptr %r1330, %r1321
  br i1 %r1331, label %arc_d_216, label %arc_s_217
arc_d_216:
  call void @bs_dec_rc(ptr %r1330)
  br label %arc_s_217
arc_s_217:
  %r1332 = load ptr, ptr %r1286
  %r1333 = icmp ne ptr %r1332, %r1321
  br i1 %r1333, label %arc_d_218, label %arc_s_219
arc_d_218:
  call void @bs_dec_rc(ptr %r1332)
  br label %arc_s_219
arc_s_219:
  %r1334 = load ptr, ptr %r5
  %r1335 = icmp ne ptr %r1334, %r1321
  br i1 %r1335, label %arc_d_220, label %arc_s_221
arc_d_220:
  call void @bs_dec_rc(ptr %r1334)
  br label %arc_s_221
arc_s_221:
  ret ptr %r1321
if_e_214:
  br label %if_x_215
if_x_215:
  %r1336 = load i64, ptr %r1277
  %r1337 = inttoptr i64 %r1336 to ptr
  %r1338 = ptrtoint ptr %r1337 to i64
  store i64 %r1338, ptr %r1155
  br label %m_end_202
m_end_202:
  %r1339 = load i64, ptr %r1155
  %r1340 = inttoptr i64 %r1339 to ptr
  %r1341 = ptrtoint ptr %r1340 to i64
  store i64 %r1341, ptr %r1148
  br label %if_x_201
if_e_200:
  br label %if_x_201
if_x_201:
  %r1342 = load i64, ptr %r1148
  %r1343 = inttoptr i64 %r1342 to ptr
  %r1345 = load ptr, ptr %r27
  %r1346 = call i8 @bs_str_eq(ptr %r1345, ptr @.str_100)
  %r1347 = icmp ne i8 %r1346, 0
  store i1 %r1347, ptr %r1344
  br i1 %r1347, label %sc_rhs_222, label %sc_end_223
sc_rhs_222:
  %r1348 = load ptr, ptr %r17
  %r1349 = call i8 @bs_str_eq(ptr %r1348, ptr @.str_180)
  %r1350 = icmp ne i8 %r1349, 0
  store i1 %r1350, ptr %r1344
  br label %sc_end_223
sc_end_223:
  %r1351 = load i1, ptr %r1344
  store i64 0, ptr %r1352
  br i1 %r1351, label %if_t_224, label %if_e_225
if_t_224:
  %r1353 = load ptr, ptr %r5
  %r1354 = getelementptr inbounds i8, ptr %r1353, i64 16
  %r1355 = load i64, ptr %r1354
  %r1356 = add i64 %r1355, 1
  store i64 %r1356, ptr %r1357
  %r1358 = load ptr, ptr %r5
  %r1359 = call ptr @bs_record_reuse(ptr %r1358, i64 21)
  %r1360 = load i64, ptr %r1357
  %r1361 = getelementptr inbounds i8, ptr %r1359, i64 16
  store i64 %r1360, ptr %r1361
  %r1362 = load i64, ptr %r1357
  %r1363 = call ptr @bs_int_to_str(i64 %r1362)
  %r1364 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1363)
  %r1365 = call ptr @bs_str_concat(ptr %r1364, ptr @.str_221)
  %r1366 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1359, ptr %r1365)
  store ptr %r1366, ptr %r5
  %r1367 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1368 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1368)
  %r1369 = getelementptr inbounds i8, ptr %r1367, i64 16
  store ptr %r1368, ptr %r1369
  %r1370 = load i64, ptr %r1357
  %r1371 = call ptr @bs_int_to_str(i64 %r1370)
  %r1372 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1371)
  call void @bs_inc_rc(ptr %r1372)
  %r1373 = getelementptr inbounds i8, ptr %r1367, i64 24
  store ptr %r1372, ptr %r1373
  call void @bs_inc_rc(ptr @.str_14)
  %r1374 = getelementptr inbounds i8, ptr %r1367, i64 32
  store ptr @.str_14, ptr %r1374
  call void @bs_inc_rc(ptr @.str_100)
  %r1375 = getelementptr inbounds i8, ptr %r1367, i64 40
  store ptr @.str_100, ptr %r1375
  %r1376 = load ptr, ptr %r5
  %r1377 = icmp ne ptr %r1376, %r1367
  br i1 %r1377, label %arc_d_227, label %arc_s_228
arc_d_227:
  call void @bs_dec_rc(ptr %r1376)
  br label %arc_s_228
arc_s_228:
  ret ptr %r1367
if_e_225:
  br label %if_x_226
if_x_226:
  %r1378 = load i64, ptr %r1352
  %r1379 = inttoptr i64 %r1378 to ptr
  %r1381 = load ptr, ptr %r27
  %r1382 = call i8 @bs_str_eq(ptr %r1381, ptr @.str_91)
  %r1383 = icmp ne i8 %r1382, 0
  store i1 %r1383, ptr %r1380
  br i1 %r1383, label %sc_rhs_229, label %sc_end_230
sc_rhs_229:
  %r1384 = load ptr, ptr %r17
  %r1385 = call i8 @bs_str_eq(ptr %r1384, ptr @.str_222)
  %r1386 = icmp ne i8 %r1385, 0
  store i1 %r1386, ptr %r1380
  br label %sc_end_230
sc_end_230:
  %r1387 = load i1, ptr %r1380
  store i64 0, ptr %r1388
  br i1 %r1387, label %if_t_231, label %if_e_232
if_t_231:
  %r1389 = load ptr, ptr %r5
  %r1390 = getelementptr inbounds i8, ptr %r1389, i64 16
  %r1391 = load i64, ptr %r1390
  %r1392 = add i64 %r1391, 1
  store i64 %r1392, ptr %r1393
  %r1394 = load ptr, ptr %r5
  %r1395 = call ptr @bs_record_reuse(ptr %r1394, i64 21)
  %r1396 = load i64, ptr %r1393
  %r1397 = getelementptr inbounds i8, ptr %r1395, i64 16
  store i64 %r1396, ptr %r1397
  %r1398 = load i64, ptr %r1393
  %r1399 = call ptr @bs_int_to_str(i64 %r1398)
  %r1400 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1399)
  %r1401 = call ptr @bs_str_concat(ptr %r1400, ptr @.str_223)
  %r1402 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1395, ptr %r1401)
  store ptr %r1402, ptr %r5
  %r1403 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1404 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1404)
  %r1405 = getelementptr inbounds i8, ptr %r1403, i64 16
  store ptr %r1404, ptr %r1405
  %r1406 = load i64, ptr %r1393
  %r1407 = call ptr @bs_int_to_str(i64 %r1406)
  %r1408 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1407)
  call void @bs_inc_rc(ptr %r1408)
  %r1409 = getelementptr inbounds i8, ptr %r1403, i64 24
  store ptr %r1408, ptr %r1409
  call void @bs_inc_rc(ptr @.str_37)
  %r1410 = getelementptr inbounds i8, ptr %r1403, i64 32
  store ptr @.str_37, ptr %r1410
  call void @bs_inc_rc(ptr @.str_57)
  %r1411 = getelementptr inbounds i8, ptr %r1403, i64 40
  store ptr @.str_57, ptr %r1411
  %r1412 = load ptr, ptr %r5
  %r1413 = icmp ne ptr %r1412, %r1403
  br i1 %r1413, label %arc_d_234, label %arc_s_235
arc_d_234:
  call void @bs_dec_rc(ptr %r1412)
  br label %arc_s_235
arc_s_235:
  ret ptr %r1403
if_e_232:
  br label %if_x_233
if_x_233:
  %r1414 = load i64, ptr %r1388
  %r1415 = inttoptr i64 %r1414 to ptr
  %r1417 = load ptr, ptr %r27
  %r1418 = call i8 @bs_str_eq(ptr %r1417, ptr @.str_91)
  %r1419 = icmp ne i8 %r1418, 0
  store i1 %r1419, ptr %r1416
  br i1 %r1419, label %sc_rhs_236, label %sc_end_237
sc_rhs_236:
  %r1420 = load ptr, ptr %r17
  %r1421 = call i8 @bs_str_eq(ptr %r1420, ptr @.str_224)
  %r1422 = icmp ne i8 %r1421, 0
  store i1 %r1422, ptr %r1416
  br label %sc_end_237
sc_end_237:
  %r1423 = load i1, ptr %r1416
  store i64 0, ptr %r1424
  br i1 %r1423, label %if_t_238, label %if_e_239
if_t_238:
  %r1425 = load ptr, ptr %r5
  %r1426 = load ptr, ptr %r3
  %r1427 = getelementptr inbounds i8, ptr %r1426, i64 24
  %r1428 = load ptr, ptr %r1427
  %r1429 = getelementptr inbounds i64, ptr %r1428, i64 0
  %r1430 = load i64, ptr %r1429
  %r1431 = inttoptr i64 %r1430 to ptr
  %r1432 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1425, ptr %r1431)
  store ptr %r1432, ptr %r1433
  %r1434 = load ptr, ptr %r1433
  %r1435 = getelementptr inbounds i8, ptr %r1434, i64 16
  %r1436 = load ptr, ptr %r1435
  %r1437 = load ptr, ptr %r1433
  %r1438 = getelementptr inbounds i8, ptr %r1437, i64 24
  %r1439 = load ptr, ptr %r1438
  %r1440 = load ptr, ptr %r1433
  %r1441 = getelementptr inbounds i8, ptr %r1440, i64 32
  %r1442 = load ptr, ptr %r1441
  %r1443 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1436, ptr %r1439, ptr %r1442, ptr @.str_14)
  store ptr %r1443, ptr %r1444
  %r1445 = load ptr, ptr %r3
  %r1446 = getelementptr inbounds i8, ptr %r1445, i64 24
  %r1447 = load ptr, ptr %r1446
  %r1448 = getelementptr inbounds i64, ptr %r1447, i64 1
  %r1449 = load i64, ptr %r1448
  %r1450 = inttoptr i64 %r1449 to ptr
  store i64 0, ptr %r1451
  %r1452 = getelementptr inbounds i8, ptr %r1450, i64 16
  %r1453 = load i64, ptr %r1452
  %r1454 = icmp eq i64 %r1453, 15
  br i1 %r1454, label %m_arm_242, label %m_next_243
m_arm_242:
  %r1455 = getelementptr inbounds i8, ptr %r1450, i64 24
  %r1456 = load i64, ptr %r1455
  %r1458 = inttoptr i64 %r1456 to ptr
  store ptr %r1458, ptr %r1457
  %r1459 = load ptr, ptr %r5
  %r1460 = getelementptr inbounds i8, ptr %r1459, i64 160
  %r1461 = load ptr, ptr %r1460
  %r1462 = load ptr, ptr %r1457
  %r1463 = call ptr @bs_map_get(ptr %r1461, ptr %r1462)
  %r1464 = getelementptr inbounds i8, ptr %r1463, i64 16
  %r1465 = load i64, ptr %r1464
  %r1466 = icmp eq i64 %r1465, 0
  br i1 %r1466, label %coal_fb_244, label %coal_ok_245
coal_fb_244:
  store ptr @.str_3, ptr %r1467
  br label %coal_end_246
coal_ok_245:
  %r1468 = getelementptr inbounds i8, ptr %r1463, i64 24
  %r1469 = load i64, ptr %r1468
  %r1470 = inttoptr i64 %r1469 to ptr
  store ptr %r1470, ptr %r1467
  br label %coal_end_246
coal_end_246:
  %r1471 = load ptr, ptr %r1467
  %r1472 = ptrtoint ptr %r1471 to i64
  store i64 %r1472, ptr %r1451
  br label %m_end_241
m_next_243:
  %r1473 = ptrtoint ptr @.str_3 to i64
  store i64 %r1473, ptr %r1451
  br label %m_end_241
m_end_241:
  %r1474 = load i64, ptr %r1451
  %r1475 = inttoptr i64 %r1474 to ptr
  store ptr %r1475, ptr %r1476
  call void @bs_inc_rc(ptr %r1475)
  %r1477 = load ptr, ptr %r1444
  %r1478 = getelementptr inbounds i8, ptr %r1477, i64 16
  %r1479 = load ptr, ptr %r1478
  %r1480 = getelementptr inbounds i8, ptr %r1479, i64 16
  %r1481 = load i64, ptr %r1480
  %r1482 = add i64 %r1481, 1
  store i64 %r1482, ptr %r1483
  %r1484 = load ptr, ptr %r1444
  %r1485 = getelementptr inbounds i8, ptr %r1484, i64 16
  %r1486 = load ptr, ptr %r1485
  %r1487 = call ptr @bs_record_reuse(ptr %r1486, i64 21)
  %r1488 = load i64, ptr %r1483
  %r1489 = getelementptr inbounds i8, ptr %r1487, i64 16
  store i64 %r1488, ptr %r1489
  %r1490 = load i64, ptr %r1483
  %r1491 = call ptr @bs_int_to_str(i64 %r1490)
  %r1492 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1491)
  %r1493 = call ptr @bs_str_concat(ptr %r1492, ptr @.str_225)
  %r1494 = load ptr, ptr %r1444
  %r1495 = getelementptr inbounds i8, ptr %r1494, i64 24
  %r1496 = load ptr, ptr %r1495
  %r1497 = call ptr @bs_str_concat(ptr %r1493, ptr %r1496)
  %r1498 = call ptr @bs_str_concat(ptr %r1497, ptr @.str_226)
  %r1499 = load ptr, ptr %r1476
  %r1500 = call ptr @bs_str_concat(ptr %r1498, ptr %r1499)
  %r1501 = call ptr @bs_str_concat(ptr %r1500, ptr @.str_12)
  %r1502 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1487, ptr %r1501)
  store ptr %r1502, ptr %r5
  %r1503 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1504 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1504)
  %r1505 = getelementptr inbounds i8, ptr %r1503, i64 16
  store ptr %r1504, ptr %r1505
  %r1506 = load i64, ptr %r1483
  %r1507 = call ptr @bs_int_to_str(i64 %r1506)
  %r1508 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1507)
  call void @bs_inc_rc(ptr %r1508)
  %r1509 = getelementptr inbounds i8, ptr %r1503, i64 24
  store ptr %r1508, ptr %r1509
  call void @bs_inc_rc(ptr @.str_14)
  %r1510 = getelementptr inbounds i8, ptr %r1503, i64 32
  store ptr @.str_14, ptr %r1510
  call void @bs_inc_rc(ptr @.str_227)
  %r1511 = getelementptr inbounds i8, ptr %r1503, i64 40
  store ptr @.str_227, ptr %r1511
  %r1512 = load ptr, ptr %r1476
  %r1513 = icmp ne ptr %r1512, %r1503
  br i1 %r1513, label %arc_d_247, label %arc_s_248
arc_d_247:
  call void @bs_dec_rc(ptr %r1512)
  br label %arc_s_248
arc_s_248:
  %r1514 = load ptr, ptr %r1444
  %r1515 = icmp ne ptr %r1514, %r1503
  br i1 %r1515, label %arc_d_249, label %arc_s_250
arc_d_249:
  call void @bs_dec_rc(ptr %r1514)
  br label %arc_s_250
arc_s_250:
  %r1516 = load ptr, ptr %r1433
  %r1517 = icmp ne ptr %r1516, %r1503
  br i1 %r1517, label %arc_d_251, label %arc_s_252
arc_d_251:
  call void @bs_dec_rc(ptr %r1516)
  br label %arc_s_252
arc_s_252:
  %r1518 = load ptr, ptr %r5
  %r1519 = icmp ne ptr %r1518, %r1503
  br i1 %r1519, label %arc_d_253, label %arc_s_254
arc_d_253:
  call void @bs_dec_rc(ptr %r1518)
  br label %arc_s_254
arc_s_254:
  ret ptr %r1503
if_e_239:
  br label %if_x_240
if_x_240:
  %r1520 = load i64, ptr %r1424
  %r1521 = inttoptr i64 %r1520 to ptr
  %r1523 = load ptr, ptr %r27
  %r1524 = call i8 @bs_str_eq(ptr %r1523, ptr @.str_94)
  %r1525 = icmp ne i8 %r1524, 0
  store i1 %r1525, ptr %r1522
  br i1 %r1525, label %sc_rhs_255, label %sc_end_256
sc_rhs_255:
  %r1530 = load ptr, ptr %r17
  %r1531 = call i8 @bs_str_eq(ptr %r1530, ptr @.str_228)
  %r1532 = icmp ne i8 %r1531, 0
  store i1 %r1532, ptr %r1529
  br i1 %r1532, label %sc_end_258, label %sc_rhs_257
sc_rhs_257:
  %r1533 = load ptr, ptr %r17
  %r1534 = call i8 @bs_str_eq(ptr %r1533, ptr @.str_229)
  %r1535 = icmp ne i8 %r1534, 0
  store i1 %r1535, ptr %r1529
  br label %sc_end_258
sc_end_258:
  %r1536 = load i1, ptr %r1529
  store i1 %r1536, ptr %r1528
  br i1 %r1536, label %sc_end_260, label %sc_rhs_259
sc_rhs_259:
  %r1537 = load ptr, ptr %r17
  %r1538 = call i8 @bs_str_eq(ptr %r1537, ptr @.str_230)
  %r1539 = icmp ne i8 %r1538, 0
  store i1 %r1539, ptr %r1528
  br label %sc_end_260
sc_end_260:
  %r1540 = load i1, ptr %r1528
  store i1 %r1540, ptr %r1527
  br i1 %r1540, label %sc_end_262, label %sc_rhs_261
sc_rhs_261:
  %r1541 = load ptr, ptr %r17
  %r1542 = call i8 @bs_str_eq(ptr %r1541, ptr @.str_231)
  %r1543 = icmp ne i8 %r1542, 0
  store i1 %r1543, ptr %r1527
  br label %sc_end_262
sc_end_262:
  %r1544 = load i1, ptr %r1527
  store i1 %r1544, ptr %r1526
  br i1 %r1544, label %sc_end_264, label %sc_rhs_263
sc_rhs_263:
  %r1545 = load ptr, ptr %r17
  %r1546 = call i8 @bs_str_eq(ptr %r1545, ptr @.str_232)
  %r1547 = icmp ne i8 %r1546, 0
  store i1 %r1547, ptr %r1526
  br label %sc_end_264
sc_end_264:
  %r1548 = load i1, ptr %r1526
  store i1 %r1548, ptr %r1522
  br label %sc_end_256
sc_end_256:
  %r1549 = load i1, ptr %r1522
  store i64 0, ptr %r1550
  br i1 %r1549, label %if_t_265, label %if_e_266
if_t_265:
  %r1551 = load ptr, ptr %r5
  %r1552 = load ptr, ptr %r3
  %r1553 = getelementptr inbounds i8, ptr %r1552, i64 24
  %r1554 = load ptr, ptr %r1553
  %r1555 = getelementptr inbounds i64, ptr %r1554, i64 0
  %r1556 = load i64, ptr %r1555
  %r1557 = inttoptr i64 %r1556 to ptr
  %r1558 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1551, ptr %r1557)
  store ptr %r1558, ptr %r1559
  %r1560 = load ptr, ptr %r1559
  %r1561 = getelementptr inbounds i8, ptr %r1560, i64 16
  %r1562 = load ptr, ptr %r1561
  %r1563 = load ptr, ptr %r1559
  %r1564 = getelementptr inbounds i8, ptr %r1563, i64 24
  %r1565 = load ptr, ptr %r1564
  %r1566 = load ptr, ptr %r1559
  %r1567 = getelementptr inbounds i8, ptr %r1566, i64 32
  %r1568 = load ptr, ptr %r1567
  %r1569 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1562, ptr %r1565, ptr %r1568, ptr @.str_75)
  store ptr %r1569, ptr %r1570
  %r1571 = load ptr, ptr %r17
  store i64 0, ptr %r1572
  %r1573 = call i8 @bs_str_eq(ptr %r1571, ptr @.str_228)
  %r1574 = icmp ne i8 %r1573, 0
  br i1 %r1574, label %m_arm_269, label %m_next_270
m_arm_269:
  %r1575 = ptrtoint ptr @.str_233 to i64
  store i64 %r1575, ptr %r1572
  br label %m_end_268
m_next_270:
  %r1576 = call i8 @bs_str_eq(ptr %r1571, ptr @.str_229)
  %r1577 = icmp ne i8 %r1576, 0
  br i1 %r1577, label %m_arm_271, label %m_next_272
m_arm_271:
  %r1578 = ptrtoint ptr @.str_234 to i64
  store i64 %r1578, ptr %r1572
  br label %m_end_268
m_next_272:
  %r1579 = call i8 @bs_str_eq(ptr %r1571, ptr @.str_230)
  %r1580 = icmp ne i8 %r1579, 0
  br i1 %r1580, label %m_arm_273, label %m_next_274
m_arm_273:
  %r1581 = ptrtoint ptr @.str_235 to i64
  store i64 %r1581, ptr %r1572
  br label %m_end_268
m_next_274:
  %r1582 = call i8 @bs_str_eq(ptr %r1571, ptr @.str_231)
  %r1583 = icmp ne i8 %r1582, 0
  br i1 %r1583, label %m_arm_275, label %m_next_276
m_arm_275:
  %r1584 = ptrtoint ptr @.str_236 to i64
  store i64 %r1584, ptr %r1572
  br label %m_end_268
m_next_276:
  %r1585 = ptrtoint ptr @.str_237 to i64
  store i64 %r1585, ptr %r1572
  br label %m_end_268
m_end_268:
  %r1586 = load i64, ptr %r1572
  %r1587 = inttoptr i64 %r1586 to ptr
  store ptr %r1587, ptr %r1588
  call void @bs_inc_rc(ptr %r1587)
  %r1589 = load ptr, ptr %r1570
  %r1590 = getelementptr inbounds i8, ptr %r1589, i64 16
  %r1591 = load ptr, ptr %r1590
  %r1592 = getelementptr inbounds i8, ptr %r1591, i64 16
  %r1593 = load i64, ptr %r1592
  %r1594 = add i64 %r1593, 1
  store i64 %r1594, ptr %r1595
  %r1596 = load ptr, ptr %r1570
  %r1597 = getelementptr inbounds i8, ptr %r1596, i64 16
  %r1598 = load ptr, ptr %r1597
  %r1599 = call ptr @bs_record_reuse(ptr %r1598, i64 21)
  %r1600 = load i64, ptr %r1595
  %r1601 = getelementptr inbounds i8, ptr %r1599, i64 16
  store i64 %r1600, ptr %r1601
  %r1602 = load i64, ptr %r1595
  %r1603 = call ptr @bs_int_to_str(i64 %r1602)
  %r1604 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1603)
  %r1605 = call ptr @bs_str_concat(ptr %r1604, ptr @.str_238)
  %r1606 = load ptr, ptr %r1588
  %r1607 = call ptr @bs_str_concat(ptr %r1605, ptr %r1606)
  %r1608 = call ptr @bs_str_concat(ptr %r1607, ptr @.str_239)
  %r1609 = load ptr, ptr %r1570
  %r1610 = getelementptr inbounds i8, ptr %r1609, i64 24
  %r1611 = load ptr, ptr %r1610
  %r1612 = call ptr @bs_str_concat(ptr %r1608, ptr %r1611)
  %r1613 = call ptr @bs_str_concat(ptr %r1612, ptr @.str_12)
  %r1614 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1599, ptr %r1613)
  store ptr %r1614, ptr %r5
  %r1615 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1616 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1616)
  %r1617 = getelementptr inbounds i8, ptr %r1615, i64 16
  store ptr %r1616, ptr %r1617
  %r1618 = load i64, ptr %r1595
  %r1619 = call ptr @bs_int_to_str(i64 %r1618)
  %r1620 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1619)
  call void @bs_inc_rc(ptr %r1620)
  %r1621 = getelementptr inbounds i8, ptr %r1615, i64 24
  store ptr %r1620, ptr %r1621
  call void @bs_inc_rc(ptr @.str_75)
  %r1622 = getelementptr inbounds i8, ptr %r1615, i64 32
  store ptr @.str_75, ptr %r1622
  call void @bs_inc_rc(ptr @.str_78)
  %r1623 = getelementptr inbounds i8, ptr %r1615, i64 40
  store ptr @.str_78, ptr %r1623
  %r1624 = load ptr, ptr %r1588
  %r1625 = icmp ne ptr %r1624, %r1615
  br i1 %r1625, label %arc_d_277, label %arc_s_278
arc_d_277:
  call void @bs_dec_rc(ptr %r1624)
  br label %arc_s_278
arc_s_278:
  %r1626 = load ptr, ptr %r1570
  %r1627 = icmp ne ptr %r1626, %r1615
  br i1 %r1627, label %arc_d_279, label %arc_s_280
arc_d_279:
  call void @bs_dec_rc(ptr %r1626)
  br label %arc_s_280
arc_s_280:
  %r1628 = load ptr, ptr %r1559
  %r1629 = icmp ne ptr %r1628, %r1615
  br i1 %r1629, label %arc_d_281, label %arc_s_282
arc_d_281:
  call void @bs_dec_rc(ptr %r1628)
  br label %arc_s_282
arc_s_282:
  %r1630 = load ptr, ptr %r5
  %r1631 = icmp ne ptr %r1630, %r1615
  br i1 %r1631, label %arc_d_283, label %arc_s_284
arc_d_283:
  call void @bs_dec_rc(ptr %r1630)
  br label %arc_s_284
arc_s_284:
  ret ptr %r1615
if_e_266:
  br label %if_x_267
if_x_267:
  %r1632 = load i64, ptr %r1550
  %r1633 = inttoptr i64 %r1632 to ptr
  %r1635 = load ptr, ptr %r27
  %r1636 = call i8 @bs_str_eq(ptr %r1635, ptr @.str_96)
  %r1637 = icmp ne i8 %r1636, 0
  store i1 %r1637, ptr %r1634
  br i1 %r1637, label %sc_rhs_285, label %sc_end_286
sc_rhs_285:
  %r1639 = load ptr, ptr %r17
  %r1640 = call i8 @bs_str_eq(ptr %r1639, ptr @.str_240)
  %r1641 = icmp ne i8 %r1640, 0
  store i1 %r1641, ptr %r1638
  br i1 %r1641, label %sc_end_288, label %sc_rhs_287
sc_rhs_287:
  %r1642 = load ptr, ptr %r17
  %r1643 = call i8 @bs_str_eq(ptr %r1642, ptr @.str_241)
  %r1644 = icmp ne i8 %r1643, 0
  store i1 %r1644, ptr %r1638
  br label %sc_end_288
sc_end_288:
  %r1645 = load i1, ptr %r1638
  store i1 %r1645, ptr %r1634
  br label %sc_end_286
sc_end_286:
  %r1646 = load i1, ptr %r1634
  store i64 0, ptr %r1647
  br i1 %r1646, label %if_t_289, label %if_e_290
if_t_289:
  %r1648 = load ptr, ptr %r5
  %r1649 = load ptr, ptr %r3
  %r1650 = getelementptr inbounds i8, ptr %r1649, i64 24
  %r1651 = load ptr, ptr %r1650
  %r1652 = getelementptr inbounds i64, ptr %r1651, i64 0
  %r1653 = load i64, ptr %r1652
  %r1654 = inttoptr i64 %r1653 to ptr
  %r1655 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1648, ptr %r1654)
  store ptr %r1655, ptr %r1656
  %r1657 = load ptr, ptr %r1656
  %r1658 = getelementptr inbounds i8, ptr %r1657, i64 16
  %r1659 = load ptr, ptr %r1658
  %r1660 = load ptr, ptr %r1656
  %r1661 = getelementptr inbounds i8, ptr %r1660, i64 24
  %r1662 = load ptr, ptr %r1661
  %r1663 = load ptr, ptr %r1656
  %r1664 = getelementptr inbounds i8, ptr %r1663, i64 32
  %r1665 = load ptr, ptr %r1664
  %r1666 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1659, ptr %r1662, ptr %r1665, ptr @.str_14)
  store ptr %r1666, ptr %r1667
  %r1668 = load ptr, ptr %r1667
  %r1669 = getelementptr inbounds i8, ptr %r1668, i64 16
  %r1670 = load ptr, ptr %r1669
  %r1671 = load ptr, ptr %r3
  %r1672 = getelementptr inbounds i8, ptr %r1671, i64 24
  %r1673 = load ptr, ptr %r1672
  %r1674 = getelementptr inbounds i64, ptr %r1673, i64 1
  %r1675 = load i64, ptr %r1674
  %r1676 = inttoptr i64 %r1675 to ptr
  %r1677 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1670, ptr %r1676)
  store ptr %r1677, ptr %r1678
  %r1679 = load ptr, ptr %r1678
  %r1680 = getelementptr inbounds i8, ptr %r1679, i64 16
  %r1681 = load ptr, ptr %r1680
  %r1682 = load ptr, ptr %r1678
  %r1683 = getelementptr inbounds i8, ptr %r1682, i64 24
  %r1684 = load ptr, ptr %r1683
  %r1685 = load ptr, ptr %r1678
  %r1686 = getelementptr inbounds i8, ptr %r1685, i64 32
  %r1687 = load ptr, ptr %r1686
  %r1688 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1681, ptr %r1684, ptr %r1687, ptr @.str_14)
  store ptr %r1688, ptr %r1689
  %r1690 = load ptr, ptr %r1689
  %r1691 = getelementptr inbounds i8, ptr %r1690, i64 16
  %r1692 = load ptr, ptr %r1691
  %r1693 = load ptr, ptr %r3
  %r1694 = getelementptr inbounds i8, ptr %r1693, i64 24
  %r1695 = load ptr, ptr %r1694
  %r1696 = getelementptr inbounds i64, ptr %r1695, i64 2
  %r1697 = load i64, ptr %r1696
  %r1698 = inttoptr i64 %r1697 to ptr
  %r1699 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1692, ptr %r1698)
  store ptr %r1699, ptr %r1700
  %r1701 = load ptr, ptr %r1700
  %r1702 = getelementptr inbounds i8, ptr %r1701, i64 16
  %r1703 = load ptr, ptr %r1702
  %r1704 = load ptr, ptr %r1700
  %r1705 = getelementptr inbounds i8, ptr %r1704, i64 24
  %r1706 = load ptr, ptr %r1705
  %r1707 = load ptr, ptr %r1700
  %r1708 = getelementptr inbounds i8, ptr %r1707, i64 32
  %r1709 = load ptr, ptr %r1708
  %r1710 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1703, ptr %r1706, ptr %r1709, ptr @.str_37)
  store ptr %r1710, ptr %r1711
  %r1712 = load ptr, ptr %r1711
  %r1713 = getelementptr inbounds i8, ptr %r1712, i64 16
  %r1714 = load ptr, ptr %r1713
  %r1715 = load ptr, ptr %r3
  %r1716 = getelementptr inbounds i8, ptr %r1715, i64 24
  %r1717 = load ptr, ptr %r1716
  %r1718 = getelementptr inbounds i64, ptr %r1717, i64 3
  %r1719 = load i64, ptr %r1718
  %r1720 = inttoptr i64 %r1719 to ptr
  %r1721 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1714, ptr %r1720)
  store ptr %r1721, ptr %r1722
  %r1723 = load ptr, ptr %r1722
  %r1724 = getelementptr inbounds i8, ptr %r1723, i64 16
  %r1725 = load ptr, ptr %r1724
  %r1726 = load ptr, ptr %r1722
  %r1727 = getelementptr inbounds i8, ptr %r1726, i64 24
  %r1728 = load ptr, ptr %r1727
  %r1729 = load ptr, ptr %r1722
  %r1730 = getelementptr inbounds i8, ptr %r1729, i64 32
  %r1731 = load ptr, ptr %r1730
  %r1732 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1725, ptr %r1728, ptr %r1731, ptr @.str_37)
  store ptr %r1732, ptr %r1733
  %r1734 = load ptr, ptr %r1733
  %r1735 = getelementptr inbounds i8, ptr %r1734, i64 16
  %r1736 = load ptr, ptr %r1735
  %r1737 = load ptr, ptr %r3
  %r1738 = getelementptr inbounds i8, ptr %r1737, i64 24
  %r1739 = load ptr, ptr %r1738
  %r1740 = getelementptr inbounds i64, ptr %r1739, i64 4
  %r1741 = load i64, ptr %r1740
  %r1742 = inttoptr i64 %r1741 to ptr
  %r1743 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1736, ptr %r1742)
  store ptr %r1743, ptr %r1744
  %r1745 = load ptr, ptr %r1744
  %r1746 = getelementptr inbounds i8, ptr %r1745, i64 16
  %r1747 = load ptr, ptr %r1746
  %r1748 = load ptr, ptr %r1744
  %r1749 = getelementptr inbounds i8, ptr %r1748, i64 24
  %r1750 = load ptr, ptr %r1749
  %r1751 = load ptr, ptr %r1744
  %r1752 = getelementptr inbounds i8, ptr %r1751, i64 32
  %r1753 = load ptr, ptr %r1752
  %r1754 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1747, ptr %r1750, ptr %r1753, ptr @.str_37)
  store ptr %r1754, ptr %r1755
  %r1756 = load ptr, ptr %r17
  %r1757 = call i8 @bs_str_eq(ptr %r1756, ptr @.str_240)
  %r1758 = icmp ne i8 %r1757, 0
  store i64 0, ptr %r1759
  br i1 %r1758, label %if_t_292, label %if_e_293
if_t_292:
  %r1760 = ptrtoint ptr @.str_242 to i64
  store i64 %r1760, ptr %r1759
  br label %if_x_294
if_e_293:
  %r1761 = ptrtoint ptr @.str_243 to i64
  store i64 %r1761, ptr %r1759
  br label %if_x_294
if_x_294:
  %r1762 = load i64, ptr %r1759
  %r1763 = inttoptr i64 %r1762 to ptr
  store ptr %r1763, ptr %r1764
  call void @bs_inc_rc(ptr %r1763)
  %r1765 = load ptr, ptr %r1755
  %r1766 = getelementptr inbounds i8, ptr %r1765, i64 16
  %r1767 = load ptr, ptr %r1766
  %r1768 = getelementptr inbounds i8, ptr %r1767, i64 16
  %r1769 = load i64, ptr %r1768
  %r1770 = add i64 %r1769, 1
  store i64 %r1770, ptr %r1771
  %r1772 = load ptr, ptr %r1755
  %r1773 = getelementptr inbounds i8, ptr %r1772, i64 16
  %r1774 = load ptr, ptr %r1773
  %r1775 = call ptr @bs_record_reuse(ptr %r1774, i64 21)
  %r1776 = load i64, ptr %r1771
  %r1777 = getelementptr inbounds i8, ptr %r1775, i64 16
  store i64 %r1776, ptr %r1777
  %r1778 = load i64, ptr %r1771
  %r1779 = call ptr @bs_int_to_str(i64 %r1778)
  %r1780 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1779)
  %r1781 = call ptr @bs_str_concat(ptr %r1780, ptr @.str_238)
  %r1782 = load ptr, ptr %r1764
  %r1783 = call ptr @bs_str_concat(ptr %r1781, ptr %r1782)
  %r1784 = call ptr @bs_str_concat(ptr %r1783, ptr @.str_129)
  %r1785 = load ptr, ptr %r1667
  %r1786 = getelementptr inbounds i8, ptr %r1785, i64 24
  %r1787 = load ptr, ptr %r1786
  %r1788 = call ptr @bs_str_concat(ptr %r1784, ptr %r1787)
  %r1789 = call ptr @bs_str_concat(ptr %r1788, ptr @.str_84)
  %r1790 = load ptr, ptr %r1689
  %r1791 = getelementptr inbounds i8, ptr %r1790, i64 24
  %r1792 = load ptr, ptr %r1791
  %r1793 = call ptr @bs_str_concat(ptr %r1789, ptr %r1792)
  %r1794 = call ptr @bs_str_concat(ptr %r1793, ptr @.str_47)
  %r1795 = load ptr, ptr %r1711
  %r1796 = getelementptr inbounds i8, ptr %r1795, i64 24
  %r1797 = load ptr, ptr %r1796
  %r1798 = call ptr @bs_str_concat(ptr %r1794, ptr %r1797)
  %r1799 = call ptr @bs_str_concat(ptr %r1798, ptr @.str_47)
  %r1800 = load ptr, ptr %r1733
  %r1801 = getelementptr inbounds i8, ptr %r1800, i64 24
  %r1802 = load ptr, ptr %r1801
  %r1803 = call ptr @bs_str_concat(ptr %r1799, ptr %r1802)
  %r1804 = call ptr @bs_str_concat(ptr %r1803, ptr @.str_47)
  %r1805 = load ptr, ptr %r1755
  %r1806 = getelementptr inbounds i8, ptr %r1805, i64 24
  %r1807 = load ptr, ptr %r1806
  %r1808 = call ptr @bs_str_concat(ptr %r1804, ptr %r1807)
  %r1809 = call ptr @bs_str_concat(ptr %r1808, ptr @.str_12)
  %r1810 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1775, ptr %r1809)
  store ptr %r1810, ptr %r5
  %r1811 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1812 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1812)
  %r1813 = getelementptr inbounds i8, ptr %r1811, i64 16
  store ptr %r1812, ptr %r1813
  %r1814 = load i64, ptr %r1771
  %r1815 = call ptr @bs_int_to_str(i64 %r1814)
  %r1816 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1815)
  call void @bs_inc_rc(ptr %r1816)
  %r1817 = getelementptr inbounds i8, ptr %r1811, i64 24
  store ptr %r1816, ptr %r1817
  call void @bs_inc_rc(ptr @.str_75)
  %r1818 = getelementptr inbounds i8, ptr %r1811, i64 32
  store ptr @.str_75, ptr %r1818
  call void @bs_inc_rc(ptr @.str_78)
  %r1819 = getelementptr inbounds i8, ptr %r1811, i64 40
  store ptr @.str_78, ptr %r1819
  %r1820 = load ptr, ptr %r1764
  %r1821 = icmp ne ptr %r1820, %r1811
  br i1 %r1821, label %arc_d_295, label %arc_s_296
arc_d_295:
  call void @bs_dec_rc(ptr %r1820)
  br label %arc_s_296
arc_s_296:
  %r1822 = load ptr, ptr %r1755
  %r1823 = icmp ne ptr %r1822, %r1811
  br i1 %r1823, label %arc_d_297, label %arc_s_298
arc_d_297:
  call void @bs_dec_rc(ptr %r1822)
  br label %arc_s_298
arc_s_298:
  %r1824 = load ptr, ptr %r1744
  %r1825 = icmp ne ptr %r1824, %r1811
  br i1 %r1825, label %arc_d_299, label %arc_s_300
arc_d_299:
  call void @bs_dec_rc(ptr %r1824)
  br label %arc_s_300
arc_s_300:
  %r1826 = load ptr, ptr %r1733
  %r1827 = icmp ne ptr %r1826, %r1811
  br i1 %r1827, label %arc_d_301, label %arc_s_302
arc_d_301:
  call void @bs_dec_rc(ptr %r1826)
  br label %arc_s_302
arc_s_302:
  %r1828 = load ptr, ptr %r1722
  %r1829 = icmp ne ptr %r1828, %r1811
  br i1 %r1829, label %arc_d_303, label %arc_s_304
arc_d_303:
  call void @bs_dec_rc(ptr %r1828)
  br label %arc_s_304
arc_s_304:
  %r1830 = load ptr, ptr %r1711
  %r1831 = icmp ne ptr %r1830, %r1811
  br i1 %r1831, label %arc_d_305, label %arc_s_306
arc_d_305:
  call void @bs_dec_rc(ptr %r1830)
  br label %arc_s_306
arc_s_306:
  %r1832 = load ptr, ptr %r1700
  %r1833 = icmp ne ptr %r1832, %r1811
  br i1 %r1833, label %arc_d_307, label %arc_s_308
arc_d_307:
  call void @bs_dec_rc(ptr %r1832)
  br label %arc_s_308
arc_s_308:
  %r1834 = load ptr, ptr %r1689
  %r1835 = icmp ne ptr %r1834, %r1811
  br i1 %r1835, label %arc_d_309, label %arc_s_310
arc_d_309:
  call void @bs_dec_rc(ptr %r1834)
  br label %arc_s_310
arc_s_310:
  %r1836 = load ptr, ptr %r1678
  %r1837 = icmp ne ptr %r1836, %r1811
  br i1 %r1837, label %arc_d_311, label %arc_s_312
arc_d_311:
  call void @bs_dec_rc(ptr %r1836)
  br label %arc_s_312
arc_s_312:
  %r1838 = load ptr, ptr %r1667
  %r1839 = icmp ne ptr %r1838, %r1811
  br i1 %r1839, label %arc_d_313, label %arc_s_314
arc_d_313:
  call void @bs_dec_rc(ptr %r1838)
  br label %arc_s_314
arc_s_314:
  %r1840 = load ptr, ptr %r1656
  %r1841 = icmp ne ptr %r1840, %r1811
  br i1 %r1841, label %arc_d_315, label %arc_s_316
arc_d_315:
  call void @bs_dec_rc(ptr %r1840)
  br label %arc_s_316
arc_s_316:
  %r1842 = load ptr, ptr %r5
  %r1843 = icmp ne ptr %r1842, %r1811
  br i1 %r1843, label %arc_d_317, label %arc_s_318
arc_d_317:
  call void @bs_dec_rc(ptr %r1842)
  br label %arc_s_318
arc_s_318:
  ret ptr %r1811
if_e_290:
  br label %if_x_291
if_x_291:
  %r1844 = load i64, ptr %r1647
  %r1845 = inttoptr i64 %r1844 to ptr
  %r1847 = load ptr, ptr %r27
  %r1848 = call i8 @bs_str_eq(ptr %r1847, ptr @.str_96)
  %r1849 = icmp ne i8 %r1848, 0
  store i1 %r1849, ptr %r1846
  br i1 %r1849, label %sc_rhs_319, label %sc_end_320
sc_rhs_319:
  %r1852 = load ptr, ptr %r17
  %r1853 = call i8 @bs_str_eq(ptr %r1852, ptr @.str_244)
  %r1854 = icmp ne i8 %r1853, 0
  store i1 %r1854, ptr %r1851
  br i1 %r1854, label %sc_end_322, label %sc_rhs_321
sc_rhs_321:
  %r1855 = load ptr, ptr %r17
  %r1856 = call i8 @bs_str_eq(ptr %r1855, ptr @.str_245)
  %r1857 = icmp ne i8 %r1856, 0
  store i1 %r1857, ptr %r1851
  br label %sc_end_322
sc_end_322:
  %r1858 = load i1, ptr %r1851
  store i1 %r1858, ptr %r1850
  br i1 %r1858, label %sc_end_324, label %sc_rhs_323
sc_rhs_323:
  %r1859 = load ptr, ptr %r17
  %r1860 = call i8 @bs_str_eq(ptr %r1859, ptr @.str_246)
  %r1861 = icmp ne i8 %r1860, 0
  store i1 %r1861, ptr %r1850
  br label %sc_end_324
sc_end_324:
  %r1862 = load i1, ptr %r1850
  store i1 %r1862, ptr %r1846
  br label %sc_end_320
sc_end_320:
  %r1863 = load i1, ptr %r1846
  store i64 0, ptr %r1864
  br i1 %r1863, label %if_t_325, label %if_e_326
if_t_325:
  %r1865 = load ptr, ptr %r5
  %r1866 = load ptr, ptr %r3
  %r1867 = getelementptr inbounds i8, ptr %r1866, i64 24
  %r1868 = load ptr, ptr %r1867
  %r1869 = getelementptr inbounds i64, ptr %r1868, i64 0
  %r1870 = load i64, ptr %r1869
  %r1871 = inttoptr i64 %r1870 to ptr
  %r1872 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1865, ptr %r1871)
  store ptr %r1872, ptr %r1873
  %r1874 = load ptr, ptr %r1873
  %r1875 = getelementptr inbounds i8, ptr %r1874, i64 16
  %r1876 = load ptr, ptr %r1875
  %r1877 = load ptr, ptr %r1873
  %r1878 = getelementptr inbounds i8, ptr %r1877, i64 24
  %r1879 = load ptr, ptr %r1878
  %r1880 = load ptr, ptr %r1873
  %r1881 = getelementptr inbounds i8, ptr %r1880, i64 32
  %r1882 = load ptr, ptr %r1881
  %r1883 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1876, ptr %r1879, ptr %r1882, ptr @.str_14)
  store ptr %r1883, ptr %r1884
  %r1885 = load ptr, ptr %r1884
  %r1886 = getelementptr inbounds i8, ptr %r1885, i64 16
  %r1887 = load ptr, ptr %r1886
  %r1888 = load ptr, ptr %r3
  %r1889 = getelementptr inbounds i8, ptr %r1888, i64 24
  %r1890 = load ptr, ptr %r1889
  %r1891 = getelementptr inbounds i64, ptr %r1890, i64 1
  %r1892 = load i64, ptr %r1891
  %r1893 = inttoptr i64 %r1892 to ptr
  %r1894 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1887, ptr %r1893)
  store ptr %r1894, ptr %r1895
  %r1896 = load ptr, ptr %r1895
  %r1897 = getelementptr inbounds i8, ptr %r1896, i64 16
  %r1898 = load ptr, ptr %r1897
  %r1899 = load ptr, ptr %r1895
  %r1900 = getelementptr inbounds i8, ptr %r1899, i64 24
  %r1901 = load ptr, ptr %r1900
  %r1902 = load ptr, ptr %r1895
  %r1903 = getelementptr inbounds i8, ptr %r1902, i64 32
  %r1904 = load ptr, ptr %r1903
  %r1905 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1898, ptr %r1901, ptr %r1904, ptr @.str_14)
  store ptr %r1905, ptr %r1906
  %r1907 = load ptr, ptr %r1906
  %r1908 = getelementptr inbounds i8, ptr %r1907, i64 16
  %r1909 = load ptr, ptr %r1908
  %r1910 = load ptr, ptr %r3
  %r1911 = getelementptr inbounds i8, ptr %r1910, i64 24
  %r1912 = load ptr, ptr %r1911
  %r1913 = getelementptr inbounds i64, ptr %r1912, i64 2
  %r1914 = load i64, ptr %r1913
  %r1915 = inttoptr i64 %r1914 to ptr
  %r1916 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1909, ptr %r1915)
  store ptr %r1916, ptr %r1917
  %r1918 = load ptr, ptr %r1917
  %r1919 = getelementptr inbounds i8, ptr %r1918, i64 16
  %r1920 = load ptr, ptr %r1919
  %r1921 = load ptr, ptr %r1917
  %r1922 = getelementptr inbounds i8, ptr %r1921, i64 24
  %r1923 = load ptr, ptr %r1922
  %r1924 = load ptr, ptr %r1917
  %r1925 = getelementptr inbounds i8, ptr %r1924, i64 32
  %r1926 = load ptr, ptr %r1925
  %r1927 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1920, ptr %r1923, ptr %r1926, ptr @.str_37)
  store ptr %r1927, ptr %r1928
  %r1929 = load ptr, ptr %r1928
  %r1930 = getelementptr inbounds i8, ptr %r1929, i64 16
  %r1931 = load ptr, ptr %r1930
  %r1932 = load ptr, ptr %r3
  %r1933 = getelementptr inbounds i8, ptr %r1932, i64 24
  %r1934 = load ptr, ptr %r1933
  %r1935 = getelementptr inbounds i64, ptr %r1934, i64 3
  %r1936 = load i64, ptr %r1935
  %r1937 = inttoptr i64 %r1936 to ptr
  %r1938 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1931, ptr %r1937)
  store ptr %r1938, ptr %r1939
  %r1940 = load ptr, ptr %r1939
  %r1941 = getelementptr inbounds i8, ptr %r1940, i64 16
  %r1942 = load ptr, ptr %r1941
  %r1943 = load ptr, ptr %r1939
  %r1944 = getelementptr inbounds i8, ptr %r1943, i64 24
  %r1945 = load ptr, ptr %r1944
  %r1946 = load ptr, ptr %r1939
  %r1947 = getelementptr inbounds i8, ptr %r1946, i64 32
  %r1948 = load ptr, ptr %r1947
  %r1949 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1942, ptr %r1945, ptr %r1948, ptr @.str_37)
  store ptr %r1949, ptr %r1950
  %r1951 = load ptr, ptr %r1950
  %r1952 = getelementptr inbounds i8, ptr %r1951, i64 16
  %r1953 = load ptr, ptr %r1952
  %r1954 = load ptr, ptr %r3
  %r1955 = getelementptr inbounds i8, ptr %r1954, i64 24
  %r1956 = load ptr, ptr %r1955
  %r1957 = getelementptr inbounds i64, ptr %r1956, i64 4
  %r1958 = load i64, ptr %r1957
  %r1959 = inttoptr i64 %r1958 to ptr
  %r1960 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1953, ptr %r1959)
  store ptr %r1960, ptr %r1961
  %r1962 = load ptr, ptr %r1961
  %r1963 = getelementptr inbounds i8, ptr %r1962, i64 16
  %r1964 = load ptr, ptr %r1963
  %r1965 = load ptr, ptr %r1961
  %r1966 = getelementptr inbounds i8, ptr %r1965, i64 24
  %r1967 = load ptr, ptr %r1966
  %r1968 = load ptr, ptr %r1961
  %r1969 = getelementptr inbounds i8, ptr %r1968, i64 32
  %r1970 = load ptr, ptr %r1969
  %r1971 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1964, ptr %r1967, ptr %r1970, ptr @.str_37)
  store ptr %r1971, ptr %r1972
  %r1973 = load ptr, ptr %r17
  %r1974 = call i8 @bs_str_eq(ptr %r1973, ptr @.str_244)
  %r1975 = icmp ne i8 %r1974, 0
  store i64 0, ptr %r1976
  br i1 %r1975, label %if_t_328, label %if_e_329
if_t_328:
  %r1977 = ptrtoint ptr @.str_247 to i64
  store i64 %r1977, ptr %r1976
  br label %if_x_330
if_e_329:
  %r1978 = load ptr, ptr %r17
  %r1979 = call i8 @bs_str_eq(ptr %r1978, ptr @.str_246)
  %r1980 = icmp ne i8 %r1979, 0
  store i64 0, ptr %r1981
  br i1 %r1980, label %if_t_331, label %if_e_332
if_t_331:
  %r1982 = ptrtoint ptr @.str_248 to i64
  store i64 %r1982, ptr %r1981
  br label %if_x_333
if_e_332:
  %r1983 = ptrtoint ptr @.str_249 to i64
  store i64 %r1983, ptr %r1981
  br label %if_x_333
if_x_333:
  %r1984 = load i64, ptr %r1981
  %r1985 = inttoptr i64 %r1984 to ptr
  %r1986 = ptrtoint ptr %r1985 to i64
  store i64 %r1986, ptr %r1976
  br label %if_x_330
if_x_330:
  %r1987 = load i64, ptr %r1976
  %r1988 = inttoptr i64 %r1987 to ptr
  store ptr %r1988, ptr %r1989
  call void @bs_inc_rc(ptr %r1988)
  %r1990 = load ptr, ptr %r1972
  %r1991 = getelementptr inbounds i8, ptr %r1990, i64 16
  %r1992 = load ptr, ptr %r1991
  %r1993 = getelementptr inbounds i8, ptr %r1992, i64 16
  %r1994 = load i64, ptr %r1993
  %r1995 = add i64 %r1994, 1
  store i64 %r1995, ptr %r1996
  %r1997 = load ptr, ptr %r1972
  %r1998 = getelementptr inbounds i8, ptr %r1997, i64 16
  %r1999 = load ptr, ptr %r1998
  %r2000 = call ptr @bs_record_reuse(ptr %r1999, i64 21)
  %r2001 = load i64, ptr %r1996
  %r2002 = getelementptr inbounds i8, ptr %r2000, i64 16
  store i64 %r2001, ptr %r2002
  %r2003 = load i64, ptr %r1996
  %r2004 = call ptr @bs_int_to_str(i64 %r2003)
  %r2005 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2004)
  %r2006 = call ptr @bs_str_concat(ptr %r2005, ptr @.str_250)
  %r2007 = load ptr, ptr %r1989
  %r2008 = call ptr @bs_str_concat(ptr %r2006, ptr %r2007)
  %r2009 = call ptr @bs_str_concat(ptr %r2008, ptr @.str_129)
  %r2010 = load ptr, ptr %r1884
  %r2011 = getelementptr inbounds i8, ptr %r2010, i64 24
  %r2012 = load ptr, ptr %r2011
  %r2013 = call ptr @bs_str_concat(ptr %r2009, ptr %r2012)
  %r2014 = call ptr @bs_str_concat(ptr %r2013, ptr @.str_84)
  %r2015 = load ptr, ptr %r1906
  %r2016 = getelementptr inbounds i8, ptr %r2015, i64 24
  %r2017 = load ptr, ptr %r2016
  %r2018 = call ptr @bs_str_concat(ptr %r2014, ptr %r2017)
  %r2019 = call ptr @bs_str_concat(ptr %r2018, ptr @.str_47)
  %r2020 = load ptr, ptr %r1928
  %r2021 = getelementptr inbounds i8, ptr %r2020, i64 24
  %r2022 = load ptr, ptr %r2021
  %r2023 = call ptr @bs_str_concat(ptr %r2019, ptr %r2022)
  %r2024 = call ptr @bs_str_concat(ptr %r2023, ptr @.str_47)
  %r2025 = load ptr, ptr %r1950
  %r2026 = getelementptr inbounds i8, ptr %r2025, i64 24
  %r2027 = load ptr, ptr %r2026
  %r2028 = call ptr @bs_str_concat(ptr %r2024, ptr %r2027)
  %r2029 = call ptr @bs_str_concat(ptr %r2028, ptr @.str_47)
  %r2030 = load ptr, ptr %r1972
  %r2031 = getelementptr inbounds i8, ptr %r2030, i64 24
  %r2032 = load ptr, ptr %r2031
  %r2033 = call ptr @bs_str_concat(ptr %r2029, ptr %r2032)
  %r2034 = call ptr @bs_str_concat(ptr %r2033, ptr @.str_12)
  %r2035 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2000, ptr %r2034)
  store ptr %r2035, ptr %r5
  %r2036 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2037 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2037)
  %r2038 = getelementptr inbounds i8, ptr %r2036, i64 16
  store ptr %r2037, ptr %r2038
  %r2039 = load i64, ptr %r1996
  %r2040 = call ptr @bs_int_to_str(i64 %r2039)
  %r2041 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2040)
  call void @bs_inc_rc(ptr %r2041)
  %r2042 = getelementptr inbounds i8, ptr %r2036, i64 24
  store ptr %r2041, ptr %r2042
  call void @bs_inc_rc(ptr @.str_37)
  %r2043 = getelementptr inbounds i8, ptr %r2036, i64 32
  store ptr @.str_37, ptr %r2043
  call void @bs_inc_rc(ptr @.str_57)
  %r2044 = getelementptr inbounds i8, ptr %r2036, i64 40
  store ptr @.str_57, ptr %r2044
  %r2045 = load ptr, ptr %r1989
  %r2046 = icmp ne ptr %r2045, %r2036
  br i1 %r2046, label %arc_d_334, label %arc_s_335
arc_d_334:
  call void @bs_dec_rc(ptr %r2045)
  br label %arc_s_335
arc_s_335:
  %r2047 = load ptr, ptr %r1972
  %r2048 = icmp ne ptr %r2047, %r2036
  br i1 %r2048, label %arc_d_336, label %arc_s_337
arc_d_336:
  call void @bs_dec_rc(ptr %r2047)
  br label %arc_s_337
arc_s_337:
  %r2049 = load ptr, ptr %r1961
  %r2050 = icmp ne ptr %r2049, %r2036
  br i1 %r2050, label %arc_d_338, label %arc_s_339
arc_d_338:
  call void @bs_dec_rc(ptr %r2049)
  br label %arc_s_339
arc_s_339:
  %r2051 = load ptr, ptr %r1950
  %r2052 = icmp ne ptr %r2051, %r2036
  br i1 %r2052, label %arc_d_340, label %arc_s_341
arc_d_340:
  call void @bs_dec_rc(ptr %r2051)
  br label %arc_s_341
arc_s_341:
  %r2053 = load ptr, ptr %r1939
  %r2054 = icmp ne ptr %r2053, %r2036
  br i1 %r2054, label %arc_d_342, label %arc_s_343
arc_d_342:
  call void @bs_dec_rc(ptr %r2053)
  br label %arc_s_343
arc_s_343:
  %r2055 = load ptr, ptr %r1928
  %r2056 = icmp ne ptr %r2055, %r2036
  br i1 %r2056, label %arc_d_344, label %arc_s_345
arc_d_344:
  call void @bs_dec_rc(ptr %r2055)
  br label %arc_s_345
arc_s_345:
  %r2057 = load ptr, ptr %r1917
  %r2058 = icmp ne ptr %r2057, %r2036
  br i1 %r2058, label %arc_d_346, label %arc_s_347
arc_d_346:
  call void @bs_dec_rc(ptr %r2057)
  br label %arc_s_347
arc_s_347:
  %r2059 = load ptr, ptr %r1906
  %r2060 = icmp ne ptr %r2059, %r2036
  br i1 %r2060, label %arc_d_348, label %arc_s_349
arc_d_348:
  call void @bs_dec_rc(ptr %r2059)
  br label %arc_s_349
arc_s_349:
  %r2061 = load ptr, ptr %r1895
  %r2062 = icmp ne ptr %r2061, %r2036
  br i1 %r2062, label %arc_d_350, label %arc_s_351
arc_d_350:
  call void @bs_dec_rc(ptr %r2061)
  br label %arc_s_351
arc_s_351:
  %r2063 = load ptr, ptr %r1884
  %r2064 = icmp ne ptr %r2063, %r2036
  br i1 %r2064, label %arc_d_352, label %arc_s_353
arc_d_352:
  call void @bs_dec_rc(ptr %r2063)
  br label %arc_s_353
arc_s_353:
  %r2065 = load ptr, ptr %r1873
  %r2066 = icmp ne ptr %r2065, %r2036
  br i1 %r2066, label %arc_d_354, label %arc_s_355
arc_d_354:
  call void @bs_dec_rc(ptr %r2065)
  br label %arc_s_355
arc_s_355:
  %r2067 = load ptr, ptr %r5
  %r2068 = icmp ne ptr %r2067, %r2036
  br i1 %r2068, label %arc_d_356, label %arc_s_357
arc_d_356:
  call void @bs_dec_rc(ptr %r2067)
  br label %arc_s_357
arc_s_357:
  ret ptr %r2036
if_e_326:
  br label %if_x_327
if_x_327:
  %r2069 = load i64, ptr %r1864
  %r2070 = inttoptr i64 %r2069 to ptr
  %r2072 = load ptr, ptr %r27
  %r2073 = call i8 @bs_str_eq(ptr %r2072, ptr @.str_96)
  %r2074 = icmp ne i8 %r2073, 0
  store i1 %r2074, ptr %r2071
  br i1 %r2074, label %sc_rhs_358, label %sc_end_359
sc_rhs_358:
  %r2075 = load ptr, ptr %r17
  %r2076 = call i8 @bs_str_eq(ptr %r2075, ptr @.str_251)
  %r2077 = icmp ne i8 %r2076, 0
  store i1 %r2077, ptr %r2071
  br label %sc_end_359
sc_end_359:
  %r2078 = load i1, ptr %r2071
  store i64 0, ptr %r2079
  br i1 %r2078, label %if_t_360, label %if_e_361
if_t_360:
  %r2080 = load ptr, ptr %r5
  %r2081 = load ptr, ptr %r3
  %r2082 = getelementptr inbounds i8, ptr %r2081, i64 24
  %r2083 = load ptr, ptr %r2082
  %r2084 = getelementptr inbounds i64, ptr %r2083, i64 0
  %r2085 = load i64, ptr %r2084
  %r2086 = inttoptr i64 %r2085 to ptr
  %r2087 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2080, ptr %r2086)
  store ptr %r2087, ptr %r2088
  %r2089 = load ptr, ptr %r2088
  %r2090 = getelementptr inbounds i8, ptr %r2089, i64 16
  %r2091 = load ptr, ptr %r2090
  %r2092 = load ptr, ptr %r2088
  %r2093 = getelementptr inbounds i8, ptr %r2092, i64 24
  %r2094 = load ptr, ptr %r2093
  %r2095 = load ptr, ptr %r2088
  %r2096 = getelementptr inbounds i8, ptr %r2095, i64 32
  %r2097 = load ptr, ptr %r2096
  %r2098 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2091, ptr %r2094, ptr %r2097, ptr @.str_14)
  store ptr %r2098, ptr %r2099
  %r2100 = load ptr, ptr %r2099
  %r2101 = getelementptr inbounds i8, ptr %r2100, i64 16
  %r2102 = load ptr, ptr %r2101
  %r2103 = load ptr, ptr %r3
  %r2104 = getelementptr inbounds i8, ptr %r2103, i64 24
  %r2105 = load ptr, ptr %r2104
  %r2106 = getelementptr inbounds i64, ptr %r2105, i64 1
  %r2107 = load i64, ptr %r2106
  %r2108 = inttoptr i64 %r2107 to ptr
  %r2109 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2102, ptr %r2108)
  store ptr %r2109, ptr %r2110
  %r2111 = load ptr, ptr %r2110
  %r2112 = getelementptr inbounds i8, ptr %r2111, i64 16
  %r2113 = load ptr, ptr %r2112
  %r2114 = load ptr, ptr %r2110
  %r2115 = getelementptr inbounds i8, ptr %r2114, i64 24
  %r2116 = load ptr, ptr %r2115
  %r2117 = load ptr, ptr %r2110
  %r2118 = getelementptr inbounds i8, ptr %r2117, i64 32
  %r2119 = load ptr, ptr %r2118
  %r2120 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2113, ptr %r2116, ptr %r2119, ptr @.str_14)
  store ptr %r2120, ptr %r2121
  %r2122 = load ptr, ptr %r2121
  %r2123 = getelementptr inbounds i8, ptr %r2122, i64 16
  %r2124 = load ptr, ptr %r2123
  %r2125 = load ptr, ptr %r3
  %r2126 = getelementptr inbounds i8, ptr %r2125, i64 24
  %r2127 = load ptr, ptr %r2126
  %r2128 = getelementptr inbounds i64, ptr %r2127, i64 2
  %r2129 = load i64, ptr %r2128
  %r2130 = inttoptr i64 %r2129 to ptr
  %r2131 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2124, ptr %r2130)
  store ptr %r2131, ptr %r2132
  %r2133 = load ptr, ptr %r2132
  %r2134 = getelementptr inbounds i8, ptr %r2133, i64 16
  %r2135 = load ptr, ptr %r2134
  %r2136 = load ptr, ptr %r2132
  %r2137 = getelementptr inbounds i8, ptr %r2136, i64 24
  %r2138 = load ptr, ptr %r2137
  %r2139 = load ptr, ptr %r2132
  %r2140 = getelementptr inbounds i8, ptr %r2139, i64 32
  %r2141 = load ptr, ptr %r2140
  %r2142 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2135, ptr %r2138, ptr %r2141, ptr @.str_14)
  store ptr %r2142, ptr %r2143
  %r2144 = load ptr, ptr %r2143
  %r2145 = getelementptr inbounds i8, ptr %r2144, i64 16
  %r2146 = load ptr, ptr %r2145
  %r2147 = load ptr, ptr %r3
  %r2148 = getelementptr inbounds i8, ptr %r2147, i64 24
  %r2149 = load ptr, ptr %r2148
  %r2150 = getelementptr inbounds i64, ptr %r2149, i64 3
  %r2151 = load i64, ptr %r2150
  %r2152 = inttoptr i64 %r2151 to ptr
  %r2153 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2146, ptr %r2152)
  store ptr %r2153, ptr %r2154
  %r2155 = load ptr, ptr %r2154
  %r2156 = getelementptr inbounds i8, ptr %r2155, i64 16
  %r2157 = load ptr, ptr %r2156
  %r2158 = load ptr, ptr %r2154
  %r2159 = getelementptr inbounds i8, ptr %r2158, i64 24
  %r2160 = load ptr, ptr %r2159
  %r2161 = load ptr, ptr %r2154
  %r2162 = getelementptr inbounds i8, ptr %r2161, i64 32
  %r2163 = load ptr, ptr %r2162
  %r2164 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2157, ptr %r2160, ptr %r2163, ptr @.str_37)
  store ptr %r2164, ptr %r2165
  %r2166 = load ptr, ptr %r2165
  %r2167 = getelementptr inbounds i8, ptr %r2166, i64 16
  %r2168 = load ptr, ptr %r2167
  %r2169 = load ptr, ptr %r2099
  %r2170 = getelementptr inbounds i8, ptr %r2169, i64 24
  %r2171 = load ptr, ptr %r2170
  %r2172 = call ptr @bs_str_concat(ptr @.str_252, ptr %r2171)
  %r2173 = call ptr @bs_str_concat(ptr %r2172, ptr @.str_84)
  %r2174 = load ptr, ptr %r2121
  %r2175 = getelementptr inbounds i8, ptr %r2174, i64 24
  %r2176 = load ptr, ptr %r2175
  %r2177 = call ptr @bs_str_concat(ptr %r2173, ptr %r2176)
  %r2178 = call ptr @bs_str_concat(ptr %r2177, ptr @.str_84)
  %r2179 = load ptr, ptr %r2143
  %r2180 = getelementptr inbounds i8, ptr %r2179, i64 24
  %r2181 = load ptr, ptr %r2180
  %r2182 = call ptr @bs_str_concat(ptr %r2178, ptr %r2181)
  %r2183 = call ptr @bs_str_concat(ptr %r2182, ptr @.str_47)
  %r2184 = load ptr, ptr %r2165
  %r2185 = getelementptr inbounds i8, ptr %r2184, i64 24
  %r2186 = load ptr, ptr %r2185
  %r2187 = call ptr @bs_str_concat(ptr %r2183, ptr %r2186)
  %r2188 = call ptr @bs_str_concat(ptr %r2187, ptr @.str_12)
  %r2189 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2168, ptr %r2188)
  store ptr %r2189, ptr %r5
  %r2190 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2191 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2191)
  %r2192 = getelementptr inbounds i8, ptr %r2190, i64 16
  store ptr %r2191, ptr %r2192
  call void @bs_inc_rc(ptr @.str_111)
  %r2193 = getelementptr inbounds i8, ptr %r2190, i64 24
  store ptr @.str_111, ptr %r2193
  call void @bs_inc_rc(ptr @.str_37)
  %r2194 = getelementptr inbounds i8, ptr %r2190, i64 32
  store ptr @.str_37, ptr %r2194
  call void @bs_inc_rc(ptr @.str_112)
  %r2195 = getelementptr inbounds i8, ptr %r2190, i64 40
  store ptr @.str_112, ptr %r2195
  %r2196 = load ptr, ptr %r2165
  %r2197 = icmp ne ptr %r2196, %r2190
  br i1 %r2197, label %arc_d_363, label %arc_s_364
arc_d_363:
  call void @bs_dec_rc(ptr %r2196)
  br label %arc_s_364
arc_s_364:
  %r2198 = load ptr, ptr %r2154
  %r2199 = icmp ne ptr %r2198, %r2190
  br i1 %r2199, label %arc_d_365, label %arc_s_366
arc_d_365:
  call void @bs_dec_rc(ptr %r2198)
  br label %arc_s_366
arc_s_366:
  %r2200 = load ptr, ptr %r2143
  %r2201 = icmp ne ptr %r2200, %r2190
  br i1 %r2201, label %arc_d_367, label %arc_s_368
arc_d_367:
  call void @bs_dec_rc(ptr %r2200)
  br label %arc_s_368
arc_s_368:
  %r2202 = load ptr, ptr %r2132
  %r2203 = icmp ne ptr %r2202, %r2190
  br i1 %r2203, label %arc_d_369, label %arc_s_370
arc_d_369:
  call void @bs_dec_rc(ptr %r2202)
  br label %arc_s_370
arc_s_370:
  %r2204 = load ptr, ptr %r2121
  %r2205 = icmp ne ptr %r2204, %r2190
  br i1 %r2205, label %arc_d_371, label %arc_s_372
arc_d_371:
  call void @bs_dec_rc(ptr %r2204)
  br label %arc_s_372
arc_s_372:
  %r2206 = load ptr, ptr %r2110
  %r2207 = icmp ne ptr %r2206, %r2190
  br i1 %r2207, label %arc_d_373, label %arc_s_374
arc_d_373:
  call void @bs_dec_rc(ptr %r2206)
  br label %arc_s_374
arc_s_374:
  %r2208 = load ptr, ptr %r2099
  %r2209 = icmp ne ptr %r2208, %r2190
  br i1 %r2209, label %arc_d_375, label %arc_s_376
arc_d_375:
  call void @bs_dec_rc(ptr %r2208)
  br label %arc_s_376
arc_s_376:
  %r2210 = load ptr, ptr %r2088
  %r2211 = icmp ne ptr %r2210, %r2190
  br i1 %r2211, label %arc_d_377, label %arc_s_378
arc_d_377:
  call void @bs_dec_rc(ptr %r2210)
  br label %arc_s_378
arc_s_378:
  %r2212 = load ptr, ptr %r5
  %r2213 = icmp ne ptr %r2212, %r2190
  br i1 %r2213, label %arc_d_379, label %arc_s_380
arc_d_379:
  call void @bs_dec_rc(ptr %r2212)
  br label %arc_s_380
arc_s_380:
  ret ptr %r2190
if_e_361:
  br label %if_x_362
if_x_362:
  %r2214 = load i64, ptr %r2079
  %r2215 = inttoptr i64 %r2214 to ptr
  %r2216 = load ptr, ptr %r27
  %r2217 = call ptr @bs_str_concat(ptr %r2216, ptr @.str_85)
  %r2218 = load ptr, ptr %r17
  %r2219 = call ptr @bs_str_concat(ptr %r2217, ptr %r2218)
  store ptr %r2219, ptr %r2220
  %r2221 = load ptr, ptr %r5
  %r2222 = getelementptr inbounds i8, ptr %r2221, i64 144
  %r2223 = load ptr, ptr %r2222
  %r2224 = load ptr, ptr %r2220
  %r2225 = call i8 @bs_map_has(ptr %r2223, ptr %r2224)
  %r2226 = icmp ne i8 %r2225, 0
  store i64 0, ptr %r2227
  br i1 %r2226, label %if_t_381, label %if_e_382
if_t_381:
  %r2228 = load ptr, ptr %r5
  %r2229 = getelementptr inbounds i8, ptr %r2228, i64 144
  %r2230 = load ptr, ptr %r2229
  %r2231 = load ptr, ptr %r2220
  %r2232 = call ptr @bs_map_get(ptr %r2230, ptr %r2231)
  %r2233 = getelementptr inbounds i8, ptr %r2232, i64 16
  %r2234 = load i64, ptr %r2233
  %r2235 = icmp eq i64 %r2234, 0
  br i1 %r2235, label %coal_fb_384, label %coal_ok_385
coal_fb_384:
  store i64 0, ptr %r2236
  br label %coal_end_386
coal_ok_385:
  %r2237 = getelementptr inbounds i8, ptr %r2232, i64 24
  %r2238 = load i64, ptr %r2237
  store i64 %r2238, ptr %r2236
  br label %coal_end_386
coal_end_386:
  %r2239 = load i64, ptr %r2236
  store i64 %r2239, ptr %r2240
  %r2241 = load ptr, ptr %r5
  %r2242 = load i64, ptr %r2240
  %r2243 = load ptr, ptr %r3
  %r2244 = load ptr, ptr %r27
  %r2245 = call ptr @bs_fn_core_llvm_ir_bs_emit_alloc_enum(ptr %r2241, i64 %r2242, ptr %r2243, ptr %r2244)
  %r2246 = load ptr, ptr %r5
  %r2247 = icmp ne ptr %r2246, %r2245
  br i1 %r2247, label %arc_d_387, label %arc_s_388
arc_d_387:
  call void @bs_dec_rc(ptr %r2246)
  br label %arc_s_388
arc_s_388:
  ret ptr %r2245
if_e_382:
  br label %if_x_383
if_x_383:
  %r2248 = load i64, ptr %r2227
  %r2249 = inttoptr i64 %r2248 to ptr
  %r2250 = ptrtoint ptr %r2249 to i64
  store i64 %r2250, ptr %r29
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r2251 = load i64, ptr %r29
  %r2252 = inttoptr i64 %r2251 to ptr
  %r2253 = ptrtoint ptr %r2252 to i64
  store i64 %r2253, ptr %r21
  br label %m_end_7
m_next_9:
  store i64 0, ptr %r2254
  br i1 true, label %if_t_389, label %if_e_390
if_t_389:
  store i64 0, ptr %r2254
  br label %if_x_391
if_e_390:
  br label %if_x_391
if_x_391:
  %r2255 = load i64, ptr %r2254
  store i64 %r2255, ptr %r21
  br label %m_end_7
m_end_7:
  %r2256 = load i64, ptr %r21
  %r2257 = inttoptr i64 %r2256 to ptr
  %r2258 = load ptr, ptr %r5
  %r2259 = load ptr, ptr %r13
  %r2260 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2258, ptr %r2259)
  store ptr %r2260, ptr %r2261
  %r2262 = load ptr, ptr %r2261
  %r2263 = getelementptr inbounds i8, ptr %r2262, i64 16
  %r2264 = load ptr, ptr %r2263
  call void @bs_inc_rc(ptr %r2264)
  store ptr %r2264, ptr %r5
  %r2266 = load ptr, ptr %r17
  %r2267 = call i8 @bs_str_eq(ptr %r2266, ptr @.str_253)
  %r2268 = icmp ne i8 %r2267, 0
  store i1 %r2268, ptr %r2265
  br i1 %r2268, label %sc_rhs_392, label %sc_end_393
sc_rhs_392:
  %r2269 = load ptr, ptr %r2261
  %r2270 = getelementptr inbounds i8, ptr %r2269, i64 32
  %r2271 = load ptr, ptr %r2270
  %r2272 = call i8 @bs_str_eq(ptr %r2271, ptr @.str_75)
  %r2273 = icmp ne i8 %r2272, 0
  store i1 %r2273, ptr %r2265
  br label %sc_end_393
sc_end_393:
  %r2274 = load i1, ptr %r2265
  store i64 0, ptr %r2275
  br i1 %r2274, label %if_t_394, label %if_e_395
if_t_394:
  %r2276 = load ptr, ptr %r5
  %r2277 = getelementptr inbounds i8, ptr %r2276, i64 16
  %r2278 = load i64, ptr %r2277
  %r2279 = add i64 %r2278, 1
  store i64 %r2279, ptr %r2280
  %r2281 = load ptr, ptr %r5
  %r2282 = call ptr @bs_record_reuse(ptr %r2281, i64 21)
  %r2283 = load i64, ptr %r2280
  %r2284 = getelementptr inbounds i8, ptr %r2282, i64 16
  store i64 %r2283, ptr %r2284
  %r2285 = load i64, ptr %r2280
  %r2286 = call ptr @bs_int_to_str(i64 %r2285)
  %r2287 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2286)
  %r2288 = call ptr @bs_str_concat(ptr %r2287, ptr @.str_79)
  %r2289 = load ptr, ptr %r2261
  %r2290 = getelementptr inbounds i8, ptr %r2289, i64 24
  %r2291 = load ptr, ptr %r2290
  %r2292 = call ptr @bs_str_concat(ptr %r2288, ptr %r2291)
  %r2293 = call ptr @bs_str_concat(ptr %r2292, ptr @.str_22)
  %r2294 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2282, ptr %r2293)
  store ptr %r2294, ptr %r5
  %r2295 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2296 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2296)
  %r2297 = getelementptr inbounds i8, ptr %r2295, i64 16
  store ptr %r2296, ptr %r2297
  %r2298 = load i64, ptr %r2280
  %r2299 = call ptr @bs_int_to_str(i64 %r2298)
  %r2300 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2299)
  call void @bs_inc_rc(ptr %r2300)
  %r2301 = getelementptr inbounds i8, ptr %r2295, i64 24
  store ptr %r2300, ptr %r2301
  call void @bs_inc_rc(ptr @.str_37)
  %r2302 = getelementptr inbounds i8, ptr %r2295, i64 32
  store ptr @.str_37, ptr %r2302
  call void @bs_inc_rc(ptr @.str_57)
  %r2303 = getelementptr inbounds i8, ptr %r2295, i64 40
  store ptr @.str_57, ptr %r2303
  %r2304 = load ptr, ptr %r2261
  %r2305 = icmp ne ptr %r2304, %r2295
  br i1 %r2305, label %arc_d_397, label %arc_s_398
arc_d_397:
  call void @bs_dec_rc(ptr %r2304)
  br label %arc_s_398
arc_s_398:
  %r2306 = load ptr, ptr %r5
  %r2307 = icmp ne ptr %r2306, %r2295
  br i1 %r2307, label %arc_d_399, label %arc_s_400
arc_d_399:
  call void @bs_dec_rc(ptr %r2306)
  br label %arc_s_400
arc_s_400:
  ret ptr %r2295
if_e_395:
  br label %if_x_396
if_x_396:
  %r2308 = load i64, ptr %r2275
  %r2309 = inttoptr i64 %r2308 to ptr
  %r2311 = load ptr, ptr %r17
  %r2312 = call i8 @bs_str_eq(ptr %r2311, ptr @.str_254)
  %r2313 = icmp ne i8 %r2312, 0
  store i1 %r2313, ptr %r2310
  br i1 %r2313, label %sc_rhs_401, label %sc_end_402
sc_rhs_401:
  %r2314 = load ptr, ptr %r2261
  %r2315 = getelementptr inbounds i8, ptr %r2314, i64 32
  %r2316 = load ptr, ptr %r2315
  %r2317 = call i8 @bs_str_eq(ptr %r2316, ptr @.str_37)
  %r2318 = icmp ne i8 %r2317, 0
  store i1 %r2318, ptr %r2310
  br label %sc_end_402
sc_end_402:
  %r2319 = load i1, ptr %r2310
  store i64 0, ptr %r2320
  br i1 %r2319, label %if_t_403, label %if_e_404
if_t_403:
  %r2321 = load ptr, ptr %r5
  %r2322 = getelementptr inbounds i8, ptr %r2321, i64 16
  %r2323 = load i64, ptr %r2322
  %r2324 = add i64 %r2323, 1
  store i64 %r2324, ptr %r2325
  %r2326 = load ptr, ptr %r5
  %r2327 = call ptr @bs_record_reuse(ptr %r2326, i64 21)
  %r2328 = load i64, ptr %r2325
  %r2329 = getelementptr inbounds i8, ptr %r2327, i64 16
  store i64 %r2328, ptr %r2329
  %r2330 = load i64, ptr %r2325
  %r2331 = call ptr @bs_int_to_str(i64 %r2330)
  %r2332 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2331)
  %r2333 = call ptr @bs_str_concat(ptr %r2332, ptr @.str_76)
  %r2334 = load ptr, ptr %r2261
  %r2335 = getelementptr inbounds i8, ptr %r2334, i64 24
  %r2336 = load ptr, ptr %r2335
  %r2337 = call ptr @bs_str_concat(ptr %r2333, ptr %r2336)
  %r2338 = call ptr @bs_str_concat(ptr %r2337, ptr @.str_77)
  %r2339 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2327, ptr %r2338)
  store ptr %r2339, ptr %r5
  %r2340 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2341 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2341)
  %r2342 = getelementptr inbounds i8, ptr %r2340, i64 16
  store ptr %r2341, ptr %r2342
  %r2343 = load i64, ptr %r2325
  %r2344 = call ptr @bs_int_to_str(i64 %r2343)
  %r2345 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2344)
  call void @bs_inc_rc(ptr %r2345)
  %r2346 = getelementptr inbounds i8, ptr %r2340, i64 24
  store ptr %r2345, ptr %r2346
  call void @bs_inc_rc(ptr @.str_75)
  %r2347 = getelementptr inbounds i8, ptr %r2340, i64 32
  store ptr @.str_75, ptr %r2347
  call void @bs_inc_rc(ptr @.str_78)
  %r2348 = getelementptr inbounds i8, ptr %r2340, i64 40
  store ptr @.str_78, ptr %r2348
  %r2349 = load ptr, ptr %r2261
  %r2350 = icmp ne ptr %r2349, %r2340
  br i1 %r2350, label %arc_d_406, label %arc_s_407
arc_d_406:
  call void @bs_dec_rc(ptr %r2349)
  br label %arc_s_407
arc_s_407:
  %r2351 = load ptr, ptr %r5
  %r2352 = icmp ne ptr %r2351, %r2340
  br i1 %r2352, label %arc_d_408, label %arc_s_409
arc_d_408:
  call void @bs_dec_rc(ptr %r2351)
  br label %arc_s_409
arc_s_409:
  ret ptr %r2340
if_e_404:
  br label %if_x_405
if_x_405:
  %r2353 = load i64, ptr %r2320
  %r2354 = inttoptr i64 %r2353 to ptr
  %r2355 = load ptr, ptr %r5
  %r2356 = load ptr, ptr %r2261
  %r2357 = getelementptr inbounds i8, ptr %r2356, i64 24
  %r2358 = load ptr, ptr %r2357
  %r2359 = load ptr, ptr %r2261
  %r2360 = getelementptr inbounds i8, ptr %r2359, i64 32
  %r2361 = load ptr, ptr %r2360
  %r2362 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2355, ptr %r2358, ptr %r2361, ptr @.str_14)
  store ptr %r2362, ptr %r2363
  %r2364 = load ptr, ptr %r2363
  %r2365 = getelementptr inbounds i8, ptr %r2364, i64 16
  %r2366 = load ptr, ptr %r2365
  call void @bs_inc_rc(ptr %r2366)
  store ptr %r2366, ptr %r5
  %r2367 = load ptr, ptr %r17
  %r2368 = call i8 @bs_str_eq(ptr %r2367, ptr @.str_255)
  %r2369 = icmp ne i8 %r2368, 0
  store i64 0, ptr %r2370
  br i1 %r2369, label %if_t_410, label %if_e_411
if_t_410:
  %r2371 = load ptr, ptr %r2261
  %r2372 = getelementptr inbounds i8, ptr %r2371, i64 40
  %r2373 = load ptr, ptr %r2372
  %r2374 = call i8 @bs_str_eq(ptr %r2373, ptr @.str_101)
  %r2375 = icmp ne i8 %r2374, 0
  store i64 0, ptr %r2376
  br i1 %r2375, label %if_t_413, label %if_e_414
if_t_413:
  %r2377 = load ptr, ptr %r5
  %r2378 = getelementptr inbounds i8, ptr %r2377, i64 16
  %r2379 = load i64, ptr %r2378
  %r2380 = add i64 %r2379, 1
  store i64 %r2380, ptr %r2381
  %r2382 = load ptr, ptr %r5
  %r2383 = call ptr @bs_record_reuse(ptr %r2382, i64 21)
  %r2384 = load i64, ptr %r2381
  %r2385 = getelementptr inbounds i8, ptr %r2383, i64 16
  store i64 %r2384, ptr %r2385
  %r2386 = load i64, ptr %r2381
  %r2387 = call ptr @bs_int_to_str(i64 %r2386)
  %r2388 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2387)
  %r2389 = call ptr @bs_str_concat(ptr %r2388, ptr @.str_256)
  %r2390 = load ptr, ptr %r2363
  %r2391 = getelementptr inbounds i8, ptr %r2390, i64 24
  %r2392 = load ptr, ptr %r2391
  %r2393 = call ptr @bs_str_concat(ptr %r2389, ptr %r2392)
  %r2394 = call ptr @bs_str_concat(ptr %r2393, ptr @.str_12)
  %r2395 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2383, ptr %r2394)
  store ptr %r2395, ptr %r5
  %r2396 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2397 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2397)
  %r2398 = getelementptr inbounds i8, ptr %r2396, i64 16
  store ptr %r2397, ptr %r2398
  %r2399 = load i64, ptr %r2381
  %r2400 = call ptr @bs_int_to_str(i64 %r2399)
  %r2401 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2400)
  call void @bs_inc_rc(ptr %r2401)
  %r2402 = getelementptr inbounds i8, ptr %r2396, i64 24
  store ptr %r2401, ptr %r2402
  call void @bs_inc_rc(ptr @.str_37)
  %r2403 = getelementptr inbounds i8, ptr %r2396, i64 32
  store ptr @.str_37, ptr %r2403
  call void @bs_inc_rc(ptr @.str_57)
  %r2404 = getelementptr inbounds i8, ptr %r2396, i64 40
  store ptr @.str_57, ptr %r2404
  %r2405 = load ptr, ptr %r2363
  %r2406 = icmp ne ptr %r2405, %r2396
  br i1 %r2406, label %arc_d_416, label %arc_s_417
arc_d_416:
  call void @bs_dec_rc(ptr %r2405)
  br label %arc_s_417
arc_s_417:
  %r2407 = load ptr, ptr %r2261
  %r2408 = icmp ne ptr %r2407, %r2396
  br i1 %r2408, label %arc_d_418, label %arc_s_419
arc_d_418:
  call void @bs_dec_rc(ptr %r2407)
  br label %arc_s_419
arc_s_419:
  %r2409 = load ptr, ptr %r5
  %r2410 = icmp ne ptr %r2409, %r2396
  br i1 %r2410, label %arc_d_420, label %arc_s_421
arc_d_420:
  call void @bs_dec_rc(ptr %r2409)
  br label %arc_s_421
arc_s_421:
  ret ptr %r2396
if_e_414:
  br label %if_x_415
if_x_415:
  %r2411 = load i64, ptr %r2376
  %r2412 = inttoptr i64 %r2411 to ptr
  %r2413 = load ptr, ptr %r2261
  %r2414 = getelementptr inbounds i8, ptr %r2413, i64 40
  %r2415 = load ptr, ptr %r2414
  %r2416 = call i8 @bs_str_starts_with(ptr %r2415, ptr @.str_58)
  %r2417 = icmp ne i8 %r2416, 0
  store i64 0, ptr %r2418
  br i1 %r2417, label %if_t_422, label %if_e_423
if_t_422:
  %r2419 = load ptr, ptr %r5
  %r2420 = getelementptr inbounds i8, ptr %r2419, i64 16
  %r2421 = load i64, ptr %r2420
  %r2422 = add i64 %r2421, 1
  store i64 %r2422, ptr %r2423
  %r2424 = load ptr, ptr %r5
  %r2425 = call ptr @bs_record_reuse(ptr %r2424, i64 21)
  %r2426 = load i64, ptr %r2423
  %r2427 = getelementptr inbounds i8, ptr %r2425, i64 16
  store i64 %r2426, ptr %r2427
  %r2428 = load i64, ptr %r2423
  %r2429 = call ptr @bs_int_to_str(i64 %r2428)
  %r2430 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2429)
  %r2431 = call ptr @bs_str_concat(ptr %r2430, ptr @.str_257)
  %r2432 = load ptr, ptr %r2363
  %r2433 = getelementptr inbounds i8, ptr %r2432, i64 24
  %r2434 = load ptr, ptr %r2433
  %r2435 = call ptr @bs_str_concat(ptr %r2431, ptr %r2434)
  %r2436 = call ptr @bs_str_concat(ptr %r2435, ptr @.str_12)
  %r2437 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2425, ptr %r2436)
  store ptr %r2437, ptr %r5
  %r2438 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2439 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2439)
  %r2440 = getelementptr inbounds i8, ptr %r2438, i64 16
  store ptr %r2439, ptr %r2440
  %r2441 = load i64, ptr %r2423
  %r2442 = call ptr @bs_int_to_str(i64 %r2441)
  %r2443 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2442)
  call void @bs_inc_rc(ptr %r2443)
  %r2444 = getelementptr inbounds i8, ptr %r2438, i64 24
  store ptr %r2443, ptr %r2444
  call void @bs_inc_rc(ptr @.str_37)
  %r2445 = getelementptr inbounds i8, ptr %r2438, i64 32
  store ptr @.str_37, ptr %r2445
  call void @bs_inc_rc(ptr @.str_57)
  %r2446 = getelementptr inbounds i8, ptr %r2438, i64 40
  store ptr @.str_57, ptr %r2446
  %r2447 = load ptr, ptr %r2363
  %r2448 = icmp ne ptr %r2447, %r2438
  br i1 %r2448, label %arc_d_425, label %arc_s_426
arc_d_425:
  call void @bs_dec_rc(ptr %r2447)
  br label %arc_s_426
arc_s_426:
  %r2449 = load ptr, ptr %r2261
  %r2450 = icmp ne ptr %r2449, %r2438
  br i1 %r2450, label %arc_d_427, label %arc_s_428
arc_d_427:
  call void @bs_dec_rc(ptr %r2449)
  br label %arc_s_428
arc_s_428:
  %r2451 = load ptr, ptr %r5
  %r2452 = icmp ne ptr %r2451, %r2438
  br i1 %r2452, label %arc_d_429, label %arc_s_430
arc_d_429:
  call void @bs_dec_rc(ptr %r2451)
  br label %arc_s_430
arc_s_430:
  ret ptr %r2438
if_e_423:
  br label %if_x_424
if_x_424:
  %r2453 = load i64, ptr %r2418
  %r2454 = inttoptr i64 %r2453 to ptr
  %r2455 = load ptr, ptr %r5
  %r2456 = getelementptr inbounds i8, ptr %r2455, i64 16
  %r2457 = load i64, ptr %r2456
  %r2458 = add i64 %r2457, 1
  store i64 %r2458, ptr %r2459
  %r2460 = load ptr, ptr %r5
  %r2461 = getelementptr inbounds i8, ptr %r2460, i64 16
  %r2462 = load i64, ptr %r2461
  %r2463 = add i64 %r2462, 2
  store i64 %r2463, ptr %r2464
  %r2465 = load ptr, ptr %r5
  %r2466 = getelementptr inbounds i8, ptr %r2465, i64 16
  %r2467 = load i64, ptr %r2466
  %r2468 = add i64 %r2467, 3
  store i64 %r2468, ptr %r2469
  %r2470 = load ptr, ptr %r5
  %r2471 = call ptr @bs_record_reuse(ptr %r2470, i64 21)
  %r2472 = load i64, ptr %r2469
  %r2473 = getelementptr inbounds i8, ptr %r2471, i64 16
  store i64 %r2472, ptr %r2473
  call void @bs_inc_rc(ptr %r2471)
  store ptr %r2471, ptr %r5
  %r2474 = load ptr, ptr %r5
  %r2475 = load i64, ptr %r2459
  %r2476 = call ptr @bs_int_to_str(i64 %r2475)
  %r2477 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2476)
  %r2478 = call ptr @bs_str_concat(ptr %r2477, ptr @.str_18)
  %r2479 = load ptr, ptr %r2363
  %r2480 = getelementptr inbounds i8, ptr %r2479, i64 24
  %r2481 = load ptr, ptr %r2480
  %r2482 = call ptr @bs_str_concat(ptr %r2478, ptr %r2481)
  %r2483 = call ptr @bs_str_concat(ptr %r2482, ptr @.str_19)
  %r2484 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2474, ptr %r2483)
  store ptr %r2484, ptr %r5
  %r2485 = load ptr, ptr %r5
  %r2486 = load i64, ptr %r2464
  %r2487 = call ptr @bs_int_to_str(i64 %r2486)
  %r2488 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2487)
  %r2489 = call ptr @bs_str_concat(ptr %r2488, ptr @.str_20)
  %r2490 = load i64, ptr %r2459
  %r2491 = call ptr @bs_int_to_str(i64 %r2490)
  %r2492 = call ptr @bs_str_concat(ptr %r2489, ptr %r2491)
  %r2493 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2485, ptr %r2492)
  store ptr %r2493, ptr %r5
  %r2494 = load ptr, ptr %r5
  %r2495 = load i64, ptr %r2469
  %r2496 = call ptr @bs_int_to_str(i64 %r2495)
  %r2497 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2496)
  %r2498 = call ptr @bs_str_concat(ptr %r2497, ptr @.str_21)
  %r2499 = load i64, ptr %r2464
  %r2500 = call ptr @bs_int_to_str(i64 %r2499)
  %r2501 = call ptr @bs_str_concat(ptr %r2498, ptr %r2500)
  %r2502 = call ptr @bs_str_concat(ptr %r2501, ptr @.str_22)
  %r2503 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2494, ptr %r2502)
  store ptr %r2503, ptr %r5
  %r2504 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2505 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2505)
  %r2506 = getelementptr inbounds i8, ptr %r2504, i64 16
  store ptr %r2505, ptr %r2506
  %r2507 = load i64, ptr %r2469
  %r2508 = call ptr @bs_int_to_str(i64 %r2507)
  %r2509 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2508)
  call void @bs_inc_rc(ptr %r2509)
  %r2510 = getelementptr inbounds i8, ptr %r2504, i64 24
  store ptr %r2509, ptr %r2510
  call void @bs_inc_rc(ptr @.str_37)
  %r2511 = getelementptr inbounds i8, ptr %r2504, i64 32
  store ptr @.str_37, ptr %r2511
  call void @bs_inc_rc(ptr @.str_57)
  %r2512 = getelementptr inbounds i8, ptr %r2504, i64 40
  store ptr @.str_57, ptr %r2512
  %r2513 = load ptr, ptr %r2363
  %r2514 = icmp ne ptr %r2513, %r2504
  br i1 %r2514, label %arc_d_431, label %arc_s_432
arc_d_431:
  call void @bs_dec_rc(ptr %r2513)
  br label %arc_s_432
arc_s_432:
  %r2515 = load ptr, ptr %r2261
  %r2516 = icmp ne ptr %r2515, %r2504
  br i1 %r2516, label %arc_d_433, label %arc_s_434
arc_d_433:
  call void @bs_dec_rc(ptr %r2515)
  br label %arc_s_434
arc_s_434:
  %r2517 = load ptr, ptr %r5
  %r2518 = icmp ne ptr %r2517, %r2504
  br i1 %r2518, label %arc_d_435, label %arc_s_436
arc_d_435:
  call void @bs_dec_rc(ptr %r2517)
  br label %arc_s_436
arc_s_436:
  ret ptr %r2504
if_e_411:
  br label %if_x_412
if_x_412:
  %r2519 = load i64, ptr %r2370
  %r2520 = inttoptr i64 %r2519 to ptr
  %r2522 = load ptr, ptr %r17
  %r2523 = call i8 @bs_str_eq(ptr %r2522, ptr @.str_173)
  %r2524 = icmp ne i8 %r2523, 0
  store i1 %r2524, ptr %r2521
  br i1 %r2524, label %sc_rhs_437, label %sc_end_438
sc_rhs_437:
  %r2525 = load ptr, ptr %r2261
  %r2526 = getelementptr inbounds i8, ptr %r2525, i64 40
  %r2527 = load ptr, ptr %r2526
  %r2528 = call i8 @bs_str_eq(ptr %r2527, ptr @.str_101)
  %r2529 = icmp ne i8 %r2528, 0
  store i1 %r2529, ptr %r2521
  br label %sc_end_438
sc_end_438:
  %r2530 = load i1, ptr %r2521
  store i64 0, ptr %r2531
  br i1 %r2530, label %if_t_439, label %if_e_440
if_t_439:
  %r2532 = load ptr, ptr %r5
  %r2533 = load ptr, ptr %r3
  %r2534 = getelementptr inbounds i8, ptr %r2533, i64 24
  %r2535 = load ptr, ptr %r2534
  %r2536 = getelementptr inbounds i64, ptr %r2535, i64 0
  %r2537 = load i64, ptr %r2536
  %r2538 = inttoptr i64 %r2537 to ptr
  %r2539 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2532, ptr %r2538)
  store ptr %r2539, ptr %r2540
  %r2541 = load ptr, ptr %r2540
  %r2542 = getelementptr inbounds i8, ptr %r2541, i64 16
  %r2543 = load ptr, ptr %r2542
  %r2544 = load ptr, ptr %r2540
  %r2545 = getelementptr inbounds i8, ptr %r2544, i64 24
  %r2546 = load ptr, ptr %r2545
  %r2547 = load ptr, ptr %r2540
  %r2548 = getelementptr inbounds i8, ptr %r2547, i64 32
  %r2549 = load ptr, ptr %r2548
  %r2550 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2543, ptr %r2546, ptr %r2549, ptr @.str_37)
  store ptr %r2550, ptr %r2551
  %r2552 = load ptr, ptr %r2551
  %r2553 = getelementptr inbounds i8, ptr %r2552, i64 16
  %r2554 = load ptr, ptr %r2553
  %r2555 = getelementptr inbounds i8, ptr %r2554, i64 16
  %r2556 = load i64, ptr %r2555
  %r2557 = add i64 %r2556, 1
  store i64 %r2557, ptr %r2558
  %r2559 = load ptr, ptr %r2551
  %r2560 = getelementptr inbounds i8, ptr %r2559, i64 16
  %r2561 = load ptr, ptr %r2560
  %r2562 = call ptr @bs_record_reuse(ptr %r2561, i64 21)
  %r2563 = load i64, ptr %r2558
  %r2564 = getelementptr inbounds i8, ptr %r2562, i64 16
  store i64 %r2563, ptr %r2564
  %r2565 = load i64, ptr %r2558
  %r2566 = call ptr @bs_int_to_str(i64 %r2565)
  %r2567 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2566)
  %r2568 = call ptr @bs_str_concat(ptr %r2567, ptr @.str_258)
  %r2569 = load ptr, ptr %r2363
  %r2570 = getelementptr inbounds i8, ptr %r2569, i64 24
  %r2571 = load ptr, ptr %r2570
  %r2572 = call ptr @bs_str_concat(ptr %r2568, ptr %r2571)
  %r2573 = call ptr @bs_str_concat(ptr %r2572, ptr @.str_47)
  %r2574 = load ptr, ptr %r2551
  %r2575 = getelementptr inbounds i8, ptr %r2574, i64 24
  %r2576 = load ptr, ptr %r2575
  %r2577 = call ptr @bs_str_concat(ptr %r2573, ptr %r2576)
  %r2578 = call ptr @bs_str_concat(ptr %r2577, ptr @.str_12)
  %r2579 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2562, ptr %r2578)
  store ptr %r2579, ptr %r5
  %r2580 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2581 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2581)
  %r2582 = getelementptr inbounds i8, ptr %r2580, i64 16
  store ptr %r2581, ptr %r2582
  %r2583 = load i64, ptr %r2558
  %r2584 = call ptr @bs_int_to_str(i64 %r2583)
  %r2585 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2584)
  call void @bs_inc_rc(ptr %r2585)
  %r2586 = getelementptr inbounds i8, ptr %r2580, i64 24
  store ptr %r2585, ptr %r2586
  call void @bs_inc_rc(ptr @.str_14)
  %r2587 = getelementptr inbounds i8, ptr %r2580, i64 32
  store ptr @.str_14, ptr %r2587
  call void @bs_inc_rc(ptr @.str_196)
  %r2588 = getelementptr inbounds i8, ptr %r2580, i64 40
  store ptr @.str_196, ptr %r2588
  %r2589 = load ptr, ptr %r2551
  %r2590 = icmp ne ptr %r2589, %r2580
  br i1 %r2590, label %arc_d_442, label %arc_s_443
arc_d_442:
  call void @bs_dec_rc(ptr %r2589)
  br label %arc_s_443
arc_s_443:
  %r2591 = load ptr, ptr %r2540
  %r2592 = icmp ne ptr %r2591, %r2580
  br i1 %r2592, label %arc_d_444, label %arc_s_445
arc_d_444:
  call void @bs_dec_rc(ptr %r2591)
  br label %arc_s_445
arc_s_445:
  %r2593 = load ptr, ptr %r2363
  %r2594 = icmp ne ptr %r2593, %r2580
  br i1 %r2594, label %arc_d_446, label %arc_s_447
arc_d_446:
  call void @bs_dec_rc(ptr %r2593)
  br label %arc_s_447
arc_s_447:
  %r2595 = load ptr, ptr %r2261
  %r2596 = icmp ne ptr %r2595, %r2580
  br i1 %r2596, label %arc_d_448, label %arc_s_449
arc_d_448:
  call void @bs_dec_rc(ptr %r2595)
  br label %arc_s_449
arc_s_449:
  %r2597 = load ptr, ptr %r5
  %r2598 = icmp ne ptr %r2597, %r2580
  br i1 %r2598, label %arc_d_450, label %arc_s_451
arc_d_450:
  call void @bs_dec_rc(ptr %r2597)
  br label %arc_s_451
arc_s_451:
  ret ptr %r2580
if_e_440:
  br label %if_x_441
if_x_441:
  %r2599 = load i64, ptr %r2531
  %r2600 = inttoptr i64 %r2599 to ptr
  %r2602 = load ptr, ptr %r17
  %r2603 = call i8 @bs_str_eq(ptr %r2602, ptr @.str_259)
  %r2604 = icmp ne i8 %r2603, 0
  store i1 %r2604, ptr %r2601
  br i1 %r2604, label %sc_rhs_452, label %sc_end_453
sc_rhs_452:
  %r2605 = load ptr, ptr %r2261
  %r2606 = getelementptr inbounds i8, ptr %r2605, i64 40
  %r2607 = load ptr, ptr %r2606
  %r2608 = call i8 @bs_str_eq(ptr %r2607, ptr @.str_101)
  %r2609 = icmp ne i8 %r2608, 0
  store i1 %r2609, ptr %r2601
  br label %sc_end_453
sc_end_453:
  %r2610 = load i1, ptr %r2601
  store i64 0, ptr %r2611
  br i1 %r2610, label %if_t_454, label %if_e_455
if_t_454:
  %r2612 = load ptr, ptr %r5
  %r2613 = load ptr, ptr %r3
  %r2614 = getelementptr inbounds i8, ptr %r2613, i64 24
  %r2615 = load ptr, ptr %r2614
  %r2616 = getelementptr inbounds i64, ptr %r2615, i64 0
  %r2617 = load i64, ptr %r2616
  %r2618 = inttoptr i64 %r2617 to ptr
  %r2619 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2612, ptr %r2618)
  store ptr %r2619, ptr %r2620
  %r2621 = load ptr, ptr %r2620
  %r2622 = getelementptr inbounds i8, ptr %r2621, i64 16
  %r2623 = load ptr, ptr %r2622
  %r2624 = load ptr, ptr %r2620
  %r2625 = getelementptr inbounds i8, ptr %r2624, i64 24
  %r2626 = load ptr, ptr %r2625
  %r2627 = load ptr, ptr %r2620
  %r2628 = getelementptr inbounds i8, ptr %r2627, i64 32
  %r2629 = load ptr, ptr %r2628
  %r2630 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2623, ptr %r2626, ptr %r2629, ptr @.str_37)
  store ptr %r2630, ptr %r2631
  %r2632 = load ptr, ptr %r2631
  %r2633 = getelementptr inbounds i8, ptr %r2632, i64 16
  %r2634 = load ptr, ptr %r2633
  %r2635 = load ptr, ptr %r3
  %r2636 = getelementptr inbounds i8, ptr %r2635, i64 24
  %r2637 = load ptr, ptr %r2636
  %r2638 = getelementptr inbounds i64, ptr %r2637, i64 1
  %r2639 = load i64, ptr %r2638
  %r2640 = inttoptr i64 %r2639 to ptr
  %r2641 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2634, ptr %r2640)
  store ptr %r2641, ptr %r2642
  %r2643 = load ptr, ptr %r2642
  %r2644 = getelementptr inbounds i8, ptr %r2643, i64 16
  %r2645 = load ptr, ptr %r2644
  %r2646 = load ptr, ptr %r2642
  %r2647 = getelementptr inbounds i8, ptr %r2646, i64 24
  %r2648 = load ptr, ptr %r2647
  %r2649 = load ptr, ptr %r2642
  %r2650 = getelementptr inbounds i8, ptr %r2649, i64 32
  %r2651 = load ptr, ptr %r2650
  %r2652 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2645, ptr %r2648, ptr %r2651, ptr @.str_37)
  store ptr %r2652, ptr %r2653
  %r2654 = load ptr, ptr %r2653
  %r2655 = getelementptr inbounds i8, ptr %r2654, i64 16
  %r2656 = load ptr, ptr %r2655
  %r2657 = getelementptr inbounds i8, ptr %r2656, i64 16
  %r2658 = load i64, ptr %r2657
  %r2659 = add i64 %r2658, 1
  store i64 %r2659, ptr %r2660
  %r2661 = load ptr, ptr %r2653
  %r2662 = getelementptr inbounds i8, ptr %r2661, i64 16
  %r2663 = load ptr, ptr %r2662
  %r2664 = call ptr @bs_record_reuse(ptr %r2663, i64 21)
  %r2665 = load i64, ptr %r2660
  %r2666 = getelementptr inbounds i8, ptr %r2664, i64 16
  store i64 %r2665, ptr %r2666
  %r2667 = load i64, ptr %r2660
  %r2668 = call ptr @bs_int_to_str(i64 %r2667)
  %r2669 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2668)
  %r2670 = call ptr @bs_str_concat(ptr %r2669, ptr @.str_260)
  %r2671 = load ptr, ptr %r2363
  %r2672 = getelementptr inbounds i8, ptr %r2671, i64 24
  %r2673 = load ptr, ptr %r2672
  %r2674 = call ptr @bs_str_concat(ptr %r2670, ptr %r2673)
  %r2675 = call ptr @bs_str_concat(ptr %r2674, ptr @.str_47)
  %r2676 = load ptr, ptr %r2631
  %r2677 = getelementptr inbounds i8, ptr %r2676, i64 24
  %r2678 = load ptr, ptr %r2677
  %r2679 = call ptr @bs_str_concat(ptr %r2675, ptr %r2678)
  %r2680 = call ptr @bs_str_concat(ptr %r2679, ptr @.str_47)
  %r2681 = load ptr, ptr %r2653
  %r2682 = getelementptr inbounds i8, ptr %r2681, i64 24
  %r2683 = load ptr, ptr %r2682
  %r2684 = call ptr @bs_str_concat(ptr %r2680, ptr %r2683)
  %r2685 = call ptr @bs_str_concat(ptr %r2684, ptr @.str_12)
  %r2686 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2664, ptr %r2685)
  store ptr %r2686, ptr %r5
  %r2687 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2688 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2688)
  %r2689 = getelementptr inbounds i8, ptr %r2687, i64 16
  store ptr %r2688, ptr %r2689
  %r2690 = load i64, ptr %r2660
  %r2691 = call ptr @bs_int_to_str(i64 %r2690)
  %r2692 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2691)
  call void @bs_inc_rc(ptr %r2692)
  %r2693 = getelementptr inbounds i8, ptr %r2687, i64 24
  store ptr %r2692, ptr %r2693
  call void @bs_inc_rc(ptr @.str_14)
  %r2694 = getelementptr inbounds i8, ptr %r2687, i64 32
  store ptr @.str_14, ptr %r2694
  call void @bs_inc_rc(ptr @.str_101)
  %r2695 = getelementptr inbounds i8, ptr %r2687, i64 40
  store ptr @.str_101, ptr %r2695
  %r2696 = load ptr, ptr %r2653
  %r2697 = icmp ne ptr %r2696, %r2687
  br i1 %r2697, label %arc_d_457, label %arc_s_458
arc_d_457:
  call void @bs_dec_rc(ptr %r2696)
  br label %arc_s_458
arc_s_458:
  %r2698 = load ptr, ptr %r2642
  %r2699 = icmp ne ptr %r2698, %r2687
  br i1 %r2699, label %arc_d_459, label %arc_s_460
arc_d_459:
  call void @bs_dec_rc(ptr %r2698)
  br label %arc_s_460
arc_s_460:
  %r2700 = load ptr, ptr %r2631
  %r2701 = icmp ne ptr %r2700, %r2687
  br i1 %r2701, label %arc_d_461, label %arc_s_462
arc_d_461:
  call void @bs_dec_rc(ptr %r2700)
  br label %arc_s_462
arc_s_462:
  %r2702 = load ptr, ptr %r2620
  %r2703 = icmp ne ptr %r2702, %r2687
  br i1 %r2703, label %arc_d_463, label %arc_s_464
arc_d_463:
  call void @bs_dec_rc(ptr %r2702)
  br label %arc_s_464
arc_s_464:
  %r2704 = load ptr, ptr %r2363
  %r2705 = icmp ne ptr %r2704, %r2687
  br i1 %r2705, label %arc_d_465, label %arc_s_466
arc_d_465:
  call void @bs_dec_rc(ptr %r2704)
  br label %arc_s_466
arc_s_466:
  %r2706 = load ptr, ptr %r2261
  %r2707 = icmp ne ptr %r2706, %r2687
  br i1 %r2707, label %arc_d_467, label %arc_s_468
arc_d_467:
  call void @bs_dec_rc(ptr %r2706)
  br label %arc_s_468
arc_s_468:
  %r2708 = load ptr, ptr %r5
  %r2709 = icmp ne ptr %r2708, %r2687
  br i1 %r2709, label %arc_d_469, label %arc_s_470
arc_d_469:
  call void @bs_dec_rc(ptr %r2708)
  br label %arc_s_470
arc_s_470:
  ret ptr %r2687
if_e_455:
  br label %if_x_456
if_x_456:
  %r2710 = load i64, ptr %r2611
  %r2711 = inttoptr i64 %r2710 to ptr
  %r2713 = load ptr, ptr %r17
  %r2714 = call i8 @bs_str_eq(ptr %r2713, ptr @.str_261)
  %r2715 = icmp ne i8 %r2714, 0
  store i1 %r2715, ptr %r2712
  br i1 %r2715, label %sc_rhs_471, label %sc_end_472
sc_rhs_471:
  %r2716 = load ptr, ptr %r2261
  %r2717 = getelementptr inbounds i8, ptr %r2716, i64 40
  %r2718 = load ptr, ptr %r2717
  %r2719 = call i8 @bs_str_eq(ptr %r2718, ptr @.str_101)
  %r2720 = icmp ne i8 %r2719, 0
  store i1 %r2720, ptr %r2712
  br label %sc_end_472
sc_end_472:
  %r2721 = load i1, ptr %r2712
  store i64 0, ptr %r2722
  br i1 %r2721, label %if_t_473, label %if_e_474
if_t_473:
  %r2723 = load ptr, ptr %r5
  %r2724 = load ptr, ptr %r3
  %r2725 = getelementptr inbounds i8, ptr %r2724, i64 24
  %r2726 = load ptr, ptr %r2725
  %r2727 = getelementptr inbounds i64, ptr %r2726, i64 0
  %r2728 = load i64, ptr %r2727
  %r2729 = inttoptr i64 %r2728 to ptr
  %r2730 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2723, ptr %r2729)
  store ptr %r2730, ptr %r2731
  %r2732 = load ptr, ptr %r2731
  %r2733 = getelementptr inbounds i8, ptr %r2732, i64 16
  %r2734 = load ptr, ptr %r2733
  %r2735 = load ptr, ptr %r2731
  %r2736 = getelementptr inbounds i8, ptr %r2735, i64 24
  %r2737 = load ptr, ptr %r2736
  %r2738 = load ptr, ptr %r2731
  %r2739 = getelementptr inbounds i8, ptr %r2738, i64 32
  %r2740 = load ptr, ptr %r2739
  %r2741 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2734, ptr %r2737, ptr %r2740, ptr @.str_37)
  store ptr %r2741, ptr %r2742
  %r2743 = load ptr, ptr %r2742
  %r2744 = getelementptr inbounds i8, ptr %r2743, i64 16
  %r2745 = load ptr, ptr %r2744
  %r2746 = getelementptr inbounds i8, ptr %r2745, i64 16
  %r2747 = load i64, ptr %r2746
  %r2748 = add i64 %r2747, 1
  store i64 %r2748, ptr %r2749
  %r2750 = load ptr, ptr %r2742
  %r2751 = getelementptr inbounds i8, ptr %r2750, i64 16
  %r2752 = load ptr, ptr %r2751
  %r2753 = getelementptr inbounds i8, ptr %r2752, i64 16
  %r2754 = load i64, ptr %r2753
  %r2755 = add i64 %r2754, 2
  store i64 %r2755, ptr %r2756
  %r2757 = load ptr, ptr %r2742
  %r2758 = getelementptr inbounds i8, ptr %r2757, i64 16
  %r2759 = load ptr, ptr %r2758
  %r2760 = call ptr @bs_record_reuse(ptr %r2759, i64 21)
  %r2761 = load i64, ptr %r2756
  %r2762 = getelementptr inbounds i8, ptr %r2760, i64 16
  store i64 %r2761, ptr %r2762
  call void @bs_inc_rc(ptr %r2760)
  store ptr %r2760, ptr %r5
  %r2763 = load ptr, ptr %r5
  %r2764 = load i64, ptr %r2749
  %r2765 = call ptr @bs_int_to_str(i64 %r2764)
  %r2766 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2765)
  %r2767 = call ptr @bs_str_concat(ptr %r2766, ptr @.str_262)
  %r2768 = load ptr, ptr %r2363
  %r2769 = getelementptr inbounds i8, ptr %r2768, i64 24
  %r2770 = load ptr, ptr %r2769
  %r2771 = call ptr @bs_str_concat(ptr %r2767, ptr %r2770)
  %r2772 = call ptr @bs_str_concat(ptr %r2771, ptr @.str_47)
  %r2773 = load ptr, ptr %r2742
  %r2774 = getelementptr inbounds i8, ptr %r2773, i64 24
  %r2775 = load ptr, ptr %r2774
  %r2776 = call ptr @bs_str_concat(ptr %r2772, ptr %r2775)
  %r2777 = call ptr @bs_str_concat(ptr %r2776, ptr @.str_12)
  %r2778 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2763, ptr %r2777)
  store ptr %r2778, ptr %r5
  %r2779 = load ptr, ptr %r5
  %r2780 = load i64, ptr %r2756
  %r2781 = call ptr @bs_int_to_str(i64 %r2780)
  %r2782 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2781)
  %r2783 = call ptr @bs_str_concat(ptr %r2782, ptr @.str_130)
  %r2784 = load i64, ptr %r2749
  %r2785 = call ptr @bs_int_to_str(i64 %r2784)
  %r2786 = call ptr @bs_str_concat(ptr %r2783, ptr %r2785)
  %r2787 = call ptr @bs_str_concat(ptr %r2786, ptr @.str_73)
  %r2788 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2779, ptr %r2787)
  store ptr %r2788, ptr %r5
  %r2789 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2790 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2790)
  %r2791 = getelementptr inbounds i8, ptr %r2789, i64 16
  store ptr %r2790, ptr %r2791
  %r2792 = load i64, ptr %r2756
  %r2793 = call ptr @bs_int_to_str(i64 %r2792)
  %r2794 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2793)
  call void @bs_inc_rc(ptr %r2794)
  %r2795 = getelementptr inbounds i8, ptr %r2789, i64 24
  store ptr %r2794, ptr %r2795
  call void @bs_inc_rc(ptr @.str_48)
  %r2796 = getelementptr inbounds i8, ptr %r2789, i64 32
  store ptr @.str_48, ptr %r2796
  call void @bs_inc_rc(ptr @.str_74)
  %r2797 = getelementptr inbounds i8, ptr %r2789, i64 40
  store ptr @.str_74, ptr %r2797
  %r2798 = load ptr, ptr %r2742
  %r2799 = icmp ne ptr %r2798, %r2789
  br i1 %r2799, label %arc_d_476, label %arc_s_477
arc_d_476:
  call void @bs_dec_rc(ptr %r2798)
  br label %arc_s_477
arc_s_477:
  %r2800 = load ptr, ptr %r2731
  %r2801 = icmp ne ptr %r2800, %r2789
  br i1 %r2801, label %arc_d_478, label %arc_s_479
arc_d_478:
  call void @bs_dec_rc(ptr %r2800)
  br label %arc_s_479
arc_s_479:
  %r2802 = load ptr, ptr %r2363
  %r2803 = icmp ne ptr %r2802, %r2789
  br i1 %r2803, label %arc_d_480, label %arc_s_481
arc_d_480:
  call void @bs_dec_rc(ptr %r2802)
  br label %arc_s_481
arc_s_481:
  %r2804 = load ptr, ptr %r2261
  %r2805 = icmp ne ptr %r2804, %r2789
  br i1 %r2805, label %arc_d_482, label %arc_s_483
arc_d_482:
  call void @bs_dec_rc(ptr %r2804)
  br label %arc_s_483
arc_s_483:
  %r2806 = load ptr, ptr %r5
  %r2807 = icmp ne ptr %r2806, %r2789
  br i1 %r2807, label %arc_d_484, label %arc_s_485
arc_d_484:
  call void @bs_dec_rc(ptr %r2806)
  br label %arc_s_485
arc_s_485:
  ret ptr %r2789
if_e_474:
  br label %if_x_475
if_x_475:
  %r2808 = load i64, ptr %r2722
  %r2809 = inttoptr i64 %r2808 to ptr
  %r2811 = load ptr, ptr %r17
  %r2812 = call i8 @bs_str_eq(ptr %r2811, ptr @.str_135)
  %r2813 = icmp ne i8 %r2812, 0
  store i1 %r2813, ptr %r2810
  br i1 %r2813, label %sc_rhs_486, label %sc_end_487
sc_rhs_486:
  %r2814 = load ptr, ptr %r2261
  %r2815 = getelementptr inbounds i8, ptr %r2814, i64 40
  %r2816 = load ptr, ptr %r2815
  %r2817 = call i8 @bs_str_eq(ptr %r2816, ptr @.str_101)
  %r2818 = icmp ne i8 %r2817, 0
  store i1 %r2818, ptr %r2810
  br label %sc_end_487
sc_end_487:
  %r2819 = load i1, ptr %r2810
  store i64 0, ptr %r2820
  br i1 %r2819, label %if_t_488, label %if_e_489
if_t_488:
  %r2821 = load ptr, ptr %r5
  %r2822 = load ptr, ptr %r3
  %r2823 = getelementptr inbounds i8, ptr %r2822, i64 24
  %r2824 = load ptr, ptr %r2823
  %r2825 = getelementptr inbounds i64, ptr %r2824, i64 0
  %r2826 = load i64, ptr %r2825
  %r2827 = inttoptr i64 %r2826 to ptr
  %r2828 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2821, ptr %r2827)
  store ptr %r2828, ptr %r2829
  %r2830 = load ptr, ptr %r2829
  %r2831 = getelementptr inbounds i8, ptr %r2830, i64 16
  %r2832 = load ptr, ptr %r2831
  %r2833 = load ptr, ptr %r2829
  %r2834 = getelementptr inbounds i8, ptr %r2833, i64 24
  %r2835 = load ptr, ptr %r2834
  %r2836 = load ptr, ptr %r2829
  %r2837 = getelementptr inbounds i8, ptr %r2836, i64 32
  %r2838 = load ptr, ptr %r2837
  %r2839 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2832, ptr %r2835, ptr %r2838, ptr @.str_37)
  store ptr %r2839, ptr %r2840
  %r2841 = load ptr, ptr %r2840
  %r2842 = getelementptr inbounds i8, ptr %r2841, i64 16
  %r2843 = load ptr, ptr %r2842
  %r2844 = getelementptr inbounds i8, ptr %r2843, i64 16
  %r2845 = load i64, ptr %r2844
  %r2846 = add i64 %r2845, 1
  store i64 %r2846, ptr %r2847
  %r2848 = load ptr, ptr %r2840
  %r2849 = getelementptr inbounds i8, ptr %r2848, i64 16
  %r2850 = load ptr, ptr %r2849
  %r2851 = call ptr @bs_record_reuse(ptr %r2850, i64 21)
  %r2852 = load i64, ptr %r2847
  %r2853 = getelementptr inbounds i8, ptr %r2851, i64 16
  store i64 %r2852, ptr %r2853
  %r2854 = load i64, ptr %r2847
  %r2855 = call ptr @bs_int_to_str(i64 %r2854)
  %r2856 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2855)
  %r2857 = call ptr @bs_str_concat(ptr %r2856, ptr @.str_263)
  %r2858 = load ptr, ptr %r2363
  %r2859 = getelementptr inbounds i8, ptr %r2858, i64 24
  %r2860 = load ptr, ptr %r2859
  %r2861 = call ptr @bs_str_concat(ptr %r2857, ptr %r2860)
  %r2862 = call ptr @bs_str_concat(ptr %r2861, ptr @.str_47)
  %r2863 = load ptr, ptr %r2840
  %r2864 = getelementptr inbounds i8, ptr %r2863, i64 24
  %r2865 = load ptr, ptr %r2864
  %r2866 = call ptr @bs_str_concat(ptr %r2862, ptr %r2865)
  %r2867 = call ptr @bs_str_concat(ptr %r2866, ptr @.str_12)
  %r2868 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2851, ptr %r2867)
  store ptr %r2868, ptr %r5
  %r2869 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2870 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2870)
  %r2871 = getelementptr inbounds i8, ptr %r2869, i64 16
  store ptr %r2870, ptr %r2871
  %r2872 = load i64, ptr %r2847
  %r2873 = call ptr @bs_int_to_str(i64 %r2872)
  %r2874 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2873)
  call void @bs_inc_rc(ptr %r2874)
  %r2875 = getelementptr inbounds i8, ptr %r2869, i64 24
  store ptr %r2874, ptr %r2875
  call void @bs_inc_rc(ptr @.str_14)
  %r2876 = getelementptr inbounds i8, ptr %r2869, i64 32
  store ptr @.str_14, ptr %r2876
  call void @bs_inc_rc(ptr @.str_101)
  %r2877 = getelementptr inbounds i8, ptr %r2869, i64 40
  store ptr @.str_101, ptr %r2877
  %r2878 = load ptr, ptr %r2840
  %r2879 = icmp ne ptr %r2878, %r2869
  br i1 %r2879, label %arc_d_491, label %arc_s_492
arc_d_491:
  call void @bs_dec_rc(ptr %r2878)
  br label %arc_s_492
arc_s_492:
  %r2880 = load ptr, ptr %r2829
  %r2881 = icmp ne ptr %r2880, %r2869
  br i1 %r2881, label %arc_d_493, label %arc_s_494
arc_d_493:
  call void @bs_dec_rc(ptr %r2880)
  br label %arc_s_494
arc_s_494:
  %r2882 = load ptr, ptr %r2363
  %r2883 = icmp ne ptr %r2882, %r2869
  br i1 %r2883, label %arc_d_495, label %arc_s_496
arc_d_495:
  call void @bs_dec_rc(ptr %r2882)
  br label %arc_s_496
arc_s_496:
  %r2884 = load ptr, ptr %r2261
  %r2885 = icmp ne ptr %r2884, %r2869
  br i1 %r2885, label %arc_d_497, label %arc_s_498
arc_d_497:
  call void @bs_dec_rc(ptr %r2884)
  br label %arc_s_498
arc_s_498:
  %r2886 = load ptr, ptr %r5
  %r2887 = icmp ne ptr %r2886, %r2869
  br i1 %r2887, label %arc_d_499, label %arc_s_500
arc_d_499:
  call void @bs_dec_rc(ptr %r2886)
  br label %arc_s_500
arc_s_500:
  ret ptr %r2869
if_e_489:
  br label %if_x_490
if_x_490:
  %r2888 = load i64, ptr %r2820
  %r2889 = inttoptr i64 %r2888 to ptr
  %r2891 = load ptr, ptr %r17
  %r2892 = call i8 @bs_str_eq(ptr %r2891, ptr @.str_264)
  %r2893 = icmp ne i8 %r2892, 0
  store i1 %r2893, ptr %r2890
  br i1 %r2893, label %sc_rhs_501, label %sc_end_502
sc_rhs_501:
  %r2894 = load ptr, ptr %r2261
  %r2895 = getelementptr inbounds i8, ptr %r2894, i64 40
  %r2896 = load ptr, ptr %r2895
  %r2897 = call i8 @bs_str_eq(ptr %r2896, ptr @.str_101)
  %r2898 = icmp ne i8 %r2897, 0
  store i1 %r2898, ptr %r2890
  br label %sc_end_502
sc_end_502:
  %r2899 = load i1, ptr %r2890
  store i64 0, ptr %r2900
  br i1 %r2899, label %if_t_503, label %if_e_504
if_t_503:
  %r2901 = load ptr, ptr %r5
  %r2902 = getelementptr inbounds i8, ptr %r2901, i64 16
  %r2903 = load i64, ptr %r2902
  %r2904 = add i64 %r2903, 1
  store i64 %r2904, ptr %r2905
  %r2906 = load ptr, ptr %r5
  %r2907 = call ptr @bs_record_reuse(ptr %r2906, i64 21)
  %r2908 = load i64, ptr %r2905
  %r2909 = getelementptr inbounds i8, ptr %r2907, i64 16
  store i64 %r2908, ptr %r2909
  %r2910 = load i64, ptr %r2905
  %r2911 = call ptr @bs_int_to_str(i64 %r2910)
  %r2912 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2911)
  %r2913 = call ptr @bs_str_concat(ptr %r2912, ptr @.str_265)
  %r2914 = load ptr, ptr %r2363
  %r2915 = getelementptr inbounds i8, ptr %r2914, i64 24
  %r2916 = load ptr, ptr %r2915
  %r2917 = call ptr @bs_str_concat(ptr %r2913, ptr %r2916)
  %r2918 = call ptr @bs_str_concat(ptr %r2917, ptr @.str_12)
  %r2919 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2907, ptr %r2918)
  store ptr %r2919, ptr %r5
  %r2920 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2921 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r2921)
  %r2922 = getelementptr inbounds i8, ptr %r2920, i64 16
  store ptr %r2921, ptr %r2922
  %r2923 = load i64, ptr %r2905
  %r2924 = call ptr @bs_int_to_str(i64 %r2923)
  %r2925 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2924)
  call void @bs_inc_rc(ptr %r2925)
  %r2926 = getelementptr inbounds i8, ptr %r2920, i64 24
  store ptr %r2925, ptr %r2926
  call void @bs_inc_rc(ptr @.str_14)
  %r2927 = getelementptr inbounds i8, ptr %r2920, i64 32
  store ptr @.str_14, ptr %r2927
  call void @bs_inc_rc(ptr @.str_227)
  %r2928 = getelementptr inbounds i8, ptr %r2920, i64 40
  store ptr @.str_227, ptr %r2928
  %r2929 = load ptr, ptr %r2363
  %r2930 = icmp ne ptr %r2929, %r2920
  br i1 %r2930, label %arc_d_506, label %arc_s_507
arc_d_506:
  call void @bs_dec_rc(ptr %r2929)
  br label %arc_s_507
arc_s_507:
  %r2931 = load ptr, ptr %r2261
  %r2932 = icmp ne ptr %r2931, %r2920
  br i1 %r2932, label %arc_d_508, label %arc_s_509
arc_d_508:
  call void @bs_dec_rc(ptr %r2931)
  br label %arc_s_509
arc_s_509:
  %r2933 = load ptr, ptr %r5
  %r2934 = icmp ne ptr %r2933, %r2920
  br i1 %r2934, label %arc_d_510, label %arc_s_511
arc_d_510:
  call void @bs_dec_rc(ptr %r2933)
  br label %arc_s_511
arc_s_511:
  ret ptr %r2920
if_e_504:
  br label %if_x_505
if_x_505:
  %r2935 = load i64, ptr %r2900
  %r2936 = inttoptr i64 %r2935 to ptr
  %r2938 = load ptr, ptr %r17
  %r2939 = call i8 @bs_str_eq(ptr %r2938, ptr @.str_173)
  %r2940 = icmp ne i8 %r2939, 0
  store i1 %r2940, ptr %r2937
  br i1 %r2940, label %sc_rhs_512, label %sc_end_513
sc_rhs_512:
  %r2941 = load ptr, ptr %r2261
  %r2942 = getelementptr inbounds i8, ptr %r2941, i64 40
  %r2943 = load ptr, ptr %r2942
  %r2944 = call i8 @bs_str_eq(ptr %r2943, ptr @.str_98)
  %r2945 = icmp ne i8 %r2944, 0
  store i1 %r2945, ptr %r2937
  br label %sc_end_513
sc_end_513:
  %r2946 = load i1, ptr %r2937
  store i64 0, ptr %r2947
  br i1 %r2946, label %if_t_514, label %if_e_515
if_t_514:
  %r2948 = load ptr, ptr %r5
  %r2949 = load ptr, ptr %r3
  %r2950 = getelementptr inbounds i8, ptr %r2949, i64 24
  %r2951 = load ptr, ptr %r2950
  %r2952 = getelementptr inbounds i64, ptr %r2951, i64 0
  %r2953 = load i64, ptr %r2952
  %r2954 = inttoptr i64 %r2953 to ptr
  %r2955 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2948, ptr %r2954)
  store ptr %r2955, ptr %r2956
  %r2957 = load ptr, ptr %r2956
  %r2958 = getelementptr inbounds i8, ptr %r2957, i64 16
  %r2959 = load ptr, ptr %r2958
  %r2960 = load ptr, ptr %r2956
  %r2961 = getelementptr inbounds i8, ptr %r2960, i64 24
  %r2962 = load ptr, ptr %r2961
  %r2963 = load ptr, ptr %r2956
  %r2964 = getelementptr inbounds i8, ptr %r2963, i64 32
  %r2965 = load ptr, ptr %r2964
  %r2966 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2959, ptr %r2962, ptr %r2965, ptr @.str_37)
  store ptr %r2966, ptr %r2967
  %r2968 = load ptr, ptr %r2967
  %r2969 = getelementptr inbounds i8, ptr %r2968, i64 16
  %r2970 = load ptr, ptr %r2969
  %r2971 = getelementptr inbounds i8, ptr %r2970, i64 16
  %r2972 = load i64, ptr %r2971
  %r2973 = add i64 %r2972, 1
  store i64 %r2973, ptr %r2974
  %r2975 = load ptr, ptr %r2967
  %r2976 = getelementptr inbounds i8, ptr %r2975, i64 16
  %r2977 = load ptr, ptr %r2976
  %r2978 = getelementptr inbounds i8, ptr %r2977, i64 16
  %r2979 = load i64, ptr %r2978
  %r2980 = add i64 %r2979, 2
  store i64 %r2980, ptr %r2981
  %r2982 = load ptr, ptr %r2967
  %r2983 = getelementptr inbounds i8, ptr %r2982, i64 16
  %r2984 = load ptr, ptr %r2983
  %r2985 = getelementptr inbounds i8, ptr %r2984, i64 16
  %r2986 = load i64, ptr %r2985
  %r2987 = add i64 %r2986, 3
  store i64 %r2987, ptr %r2988
  %r2989 = load ptr, ptr %r2967
  %r2990 = getelementptr inbounds i8, ptr %r2989, i64 16
  %r2991 = load ptr, ptr %r2990
  %r2992 = getelementptr inbounds i8, ptr %r2991, i64 16
  %r2993 = load i64, ptr %r2992
  %r2994 = add i64 %r2993, 4
  store i64 %r2994, ptr %r2995
  %r2996 = load ptr, ptr %r2967
  %r2997 = getelementptr inbounds i8, ptr %r2996, i64 16
  %r2998 = load ptr, ptr %r2997
  %r2999 = call ptr @bs_record_reuse(ptr %r2998, i64 21)
  %r3000 = load i64, ptr %r2995
  %r3001 = getelementptr inbounds i8, ptr %r2999, i64 16
  store i64 %r3000, ptr %r3001
  call void @bs_inc_rc(ptr %r2999)
  store ptr %r2999, ptr %r5
  %r3002 = load ptr, ptr %r5
  %r3003 = load i64, ptr %r2974
  %r3004 = call ptr @bs_int_to_str(i64 %r3003)
  %r3005 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3004)
  %r3006 = call ptr @bs_str_concat(ptr %r3005, ptr @.str_211)
  %r3007 = load ptr, ptr %r2967
  %r3008 = getelementptr inbounds i8, ptr %r3007, i64 24
  %r3009 = load ptr, ptr %r3008
  %r3010 = call ptr @bs_str_concat(ptr %r3006, ptr %r3009)
  %r3011 = call ptr @bs_str_concat(ptr %r3010, ptr @.str_212)
  %r3012 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3002, ptr %r3011)
  store ptr %r3012, ptr %r5
  %r3013 = load ptr, ptr %r5
  %r3014 = load i64, ptr %r2981
  %r3015 = call ptr @bs_int_to_str(i64 %r3014)
  %r3016 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3015)
  %r3017 = call ptr @bs_str_concat(ptr %r3016, ptr @.str_52)
  %r3018 = load i64, ptr %r2974
  %r3019 = call ptr @bs_int_to_str(i64 %r3018)
  %r3020 = call ptr @bs_str_concat(ptr %r3017, ptr %r3019)
  %r3021 = call ptr @bs_str_concat(ptr %r3020, ptr @.str_266)
  %r3022 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3013, ptr %r3021)
  store ptr %r3022, ptr %r5
  %r3023 = load ptr, ptr %r5
  %r3024 = load i64, ptr %r2988
  %r3025 = call ptr @bs_int_to_str(i64 %r3024)
  %r3026 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3025)
  %r3027 = call ptr @bs_str_concat(ptr %r3026, ptr @.str_18)
  %r3028 = load ptr, ptr %r2363
  %r3029 = getelementptr inbounds i8, ptr %r3028, i64 24
  %r3030 = load ptr, ptr %r3029
  %r3031 = call ptr @bs_str_concat(ptr %r3027, ptr %r3030)
  %r3032 = call ptr @bs_str_concat(ptr %r3031, ptr @.str_35)
  %r3033 = load i64, ptr %r2981
  %r3034 = call ptr @bs_int_to_str(i64 %r3033)
  %r3035 = call ptr @bs_str_concat(ptr %r3032, ptr %r3034)
  %r3036 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3023, ptr %r3035)
  store ptr %r3036, ptr %r5
  %r3037 = load ptr, ptr %r5
  %r3038 = load i64, ptr %r2995
  %r3039 = call ptr @bs_int_to_str(i64 %r3038)
  %r3040 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3039)
  %r3041 = call ptr @bs_str_concat(ptr %r3040, ptr @.str_31)
  %r3042 = load i64, ptr %r2988
  %r3043 = call ptr @bs_int_to_str(i64 %r3042)
  %r3044 = call ptr @bs_str_concat(ptr %r3041, ptr %r3043)
  %r3045 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3037, ptr %r3044)
  store ptr %r3045, ptr %r5
  %r3046 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r3047 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r3047)
  %r3048 = getelementptr inbounds i8, ptr %r3046, i64 16
  store ptr %r3047, ptr %r3048
  %r3049 = load i64, ptr %r2995
  %r3050 = call ptr @bs_int_to_str(i64 %r3049)
  %r3051 = call ptr @bs_str_concat(ptr @.str_36, ptr %r3050)
  call void @bs_inc_rc(ptr %r3051)
  %r3052 = getelementptr inbounds i8, ptr %r3046, i64 24
  store ptr %r3051, ptr %r3052
  call void @bs_inc_rc(ptr @.str_37)
  %r3053 = getelementptr inbounds i8, ptr %r3046, i64 32
  store ptr @.str_37, ptr %r3053
  call void @bs_inc_rc(ptr @.str_57)
  %r3054 = getelementptr inbounds i8, ptr %r3046, i64 40
  store ptr @.str_57, ptr %r3054
  %r3055 = load ptr, ptr %r2967
  %r3056 = icmp ne ptr %r3055, %r3046
  br i1 %r3056, label %arc_d_517, label %arc_s_518
arc_d_517:
  call void @bs_dec_rc(ptr %r3055)
  br label %arc_s_518
arc_s_518:
  %r3057 = load ptr, ptr %r2956
  %r3058 = icmp ne ptr %r3057, %r3046
  br i1 %r3058, label %arc_d_519, label %arc_s_520
arc_d_519:
  call void @bs_dec_rc(ptr %r3057)
  br label %arc_s_520
arc_s_520:
  %r3059 = load ptr, ptr %r2363
  %r3060 = icmp ne ptr %r3059, %r3046
  br i1 %r3060, label %arc_d_521, label %arc_s_522
arc_d_521:
  call void @bs_dec_rc(ptr %r3059)
  br label %arc_s_522
arc_s_522:
  %r3061 = load ptr, ptr %r2261
  %r3062 = icmp ne ptr %r3061, %r3046
  br i1 %r3062, label %arc_d_523, label %arc_s_524
arc_d_523:
  call void @bs_dec_rc(ptr %r3061)
  br label %arc_s_524
arc_s_524:
  %r3063 = load ptr, ptr %r5
  %r3064 = icmp ne ptr %r3063, %r3046
  br i1 %r3064, label %arc_d_525, label %arc_s_526
arc_d_525:
  call void @bs_dec_rc(ptr %r3063)
  br label %arc_s_526
arc_s_526:
  ret ptr %r3046
if_e_515:
  br label %if_x_516
if_x_516:
  %r3065 = load i64, ptr %r2947
  %r3066 = inttoptr i64 %r3065 to ptr
  %r3068 = load ptr, ptr %r17
  %r3069 = call i8 @bs_str_eq(ptr %r3068, ptr @.str_259)
  %r3070 = icmp ne i8 %r3069, 0
  store i1 %r3070, ptr %r3067
  br i1 %r3070, label %sc_rhs_527, label %sc_end_528
sc_rhs_527:
  %r3071 = load ptr, ptr %r2261
  %r3072 = getelementptr inbounds i8, ptr %r3071, i64 40
  %r3073 = load ptr, ptr %r3072
  %r3074 = call i8 @bs_str_eq(ptr %r3073, ptr @.str_98)
  %r3075 = icmp ne i8 %r3074, 0
  store i1 %r3075, ptr %r3067
  br label %sc_end_528
sc_end_528:
  %r3076 = load i1, ptr %r3067
  store i64 0, ptr %r3077
  br i1 %r3076, label %if_t_529, label %if_e_530
if_t_529:
  %r3078 = load ptr, ptr %r5
  %r3079 = load ptr, ptr %r3
  %r3080 = getelementptr inbounds i8, ptr %r3079, i64 24
  %r3081 = load ptr, ptr %r3080
  %r3082 = getelementptr inbounds i64, ptr %r3081, i64 0
  %r3083 = load i64, ptr %r3082
  %r3084 = inttoptr i64 %r3083 to ptr
  %r3085 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r3078, ptr %r3084)
  store ptr %r3085, ptr %r3086
  %r3087 = load ptr, ptr %r3086
  %r3088 = getelementptr inbounds i8, ptr %r3087, i64 16
  %r3089 = load ptr, ptr %r3088
  %r3090 = load ptr, ptr %r3086
  %r3091 = getelementptr inbounds i8, ptr %r3090, i64 24
  %r3092 = load ptr, ptr %r3091
  %r3093 = load ptr, ptr %r3086
  %r3094 = getelementptr inbounds i8, ptr %r3093, i64 32
  %r3095 = load ptr, ptr %r3094
  %r3096 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r3089, ptr %r3092, ptr %r3095, ptr @.str_37)
  store ptr %r3096, ptr %r3097
  %r3098 = load ptr, ptr %r3097
  %r3099 = getelementptr inbounds i8, ptr %r3098, i64 16
  %r3100 = load ptr, ptr %r3099
  %r3101 = load ptr, ptr %r3
  %r3102 = getelementptr inbounds i8, ptr %r3101, i64 24
  %r3103 = load ptr, ptr %r3102
  %r3104 = getelementptr inbounds i64, ptr %r3103, i64 1
  %r3105 = load i64, ptr %r3104
  %r3106 = inttoptr i64 %r3105 to ptr
  %r3107 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r3100, ptr %r3106)
  store ptr %r3107, ptr %r3108
  %r3109 = load ptr, ptr %r3108
  %r3110 = getelementptr inbounds i8, ptr %r3109, i64 16
  %r3111 = load ptr, ptr %r3110
  %r3112 = load ptr, ptr %r3108
  %r3113 = getelementptr inbounds i8, ptr %r3112, i64 24
  %r3114 = load ptr, ptr %r3113
  %r3115 = load ptr, ptr %r3108
  %r3116 = getelementptr inbounds i8, ptr %r3115, i64 32
  %r3117 = load ptr, ptr %r3116
  %r3118 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r3111, ptr %r3114, ptr %r3117, ptr @.str_37)
  store ptr %r3118, ptr %r3119
  %r3120 = load ptr, ptr %r3119
  %r3121 = getelementptr inbounds i8, ptr %r3120, i64 16
  %r3122 = load ptr, ptr %r3121
  %r3123 = getelementptr inbounds i8, ptr %r3122, i64 16
  %r3124 = load i64, ptr %r3123
  %r3125 = add i64 %r3124, 1
  store i64 %r3125, ptr %r3126
  %r3127 = load ptr, ptr %r3119
  %r3128 = getelementptr inbounds i8, ptr %r3127, i64 16
  %r3129 = load ptr, ptr %r3128
  %r3130 = getelementptr inbounds i8, ptr %r3129, i64 16
  %r3131 = load i64, ptr %r3130
  %r3132 = add i64 %r3131, 2
  store i64 %r3132, ptr %r3133
  %r3134 = load ptr, ptr %r3119
  %r3135 = getelementptr inbounds i8, ptr %r3134, i64 16
  %r3136 = load ptr, ptr %r3135
  %r3137 = getelementptr inbounds i8, ptr %r3136, i64 16
  %r3138 = load i64, ptr %r3137
  %r3139 = add i64 %r3138, 3
  store i64 %r3139, ptr %r3140
  %r3141 = load ptr, ptr %r3119
  %r3142 = getelementptr inbounds i8, ptr %r3141, i64 16
  %r3143 = load ptr, ptr %r3142
  %r3144 = call ptr @bs_record_reuse(ptr %r3143, i64 21)
  %r3145 = load i64, ptr %r3140
  %r3146 = getelementptr inbounds i8, ptr %r3144, i64 16
  store i64 %r3145, ptr %r3146
  call void @bs_inc_rc(ptr %r3144)
  store ptr %r3144, ptr %r5
  %r3147 = load ptr, ptr %r5
  %r3148 = load i64, ptr %r3126
  %r3149 = call ptr @bs_int_to_str(i64 %r3148)
  %r3150 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3149)
  %r3151 = call ptr @bs_str_concat(ptr %r3150, ptr @.str_211)
  %r3152 = load ptr, ptr %r3097
  %r3153 = getelementptr inbounds i8, ptr %r3152, i64 24
  %r3154 = load ptr, ptr %r3153
  %r3155 = call ptr @bs_str_concat(ptr %r3151, ptr %r3154)
  %r3156 = call ptr @bs_str_concat(ptr %r3155, ptr @.str_212)
  %r3157 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3147, ptr %r3156)
  store ptr %r3157, ptr %r5
  %r3158 = load ptr, ptr %r5
  %r3159 = load i64, ptr %r3133
  %r3160 = call ptr @bs_int_to_str(i64 %r3159)
  %r3161 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3160)
  %r3162 = call ptr @bs_str_concat(ptr %r3161, ptr @.str_52)
  %r3163 = load i64, ptr %r3126
  %r3164 = call ptr @bs_int_to_str(i64 %r3163)
  %r3165 = call ptr @bs_str_concat(ptr %r3162, ptr %r3164)
  %r3166 = call ptr @bs_str_concat(ptr %r3165, ptr @.str_266)
  %r3167 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3158, ptr %r3166)
  store ptr %r3167, ptr %r5
  %r3168 = load ptr, ptr %r5
  %r3169 = load i64, ptr %r3140
  %r3170 = call ptr @bs_int_to_str(i64 %r3169)
  %r3171 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3170)
  %r3172 = call ptr @bs_str_concat(ptr %r3171, ptr @.str_18)
  %r3173 = load ptr, ptr %r2363
  %r3174 = getelementptr inbounds i8, ptr %r3173, i64 24
  %r3175 = load ptr, ptr %r3174
  %r3176 = call ptr @bs_str_concat(ptr %r3172, ptr %r3175)
  %r3177 = call ptr @bs_str_concat(ptr %r3176, ptr @.str_35)
  %r3178 = load i64, ptr %r3133
  %r3179 = call ptr @bs_int_to_str(i64 %r3178)
  %r3180 = call ptr @bs_str_concat(ptr %r3177, ptr %r3179)
  %r3181 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3168, ptr %r3180)
  store ptr %r3181, ptr %r5
  %r3182 = load ptr, ptr %r5
  %r3183 = load ptr, ptr %r3119
  %r3184 = getelementptr inbounds i8, ptr %r3183, i64 24
  %r3185 = load ptr, ptr %r3184
  %r3186 = call ptr @bs_str_concat(ptr @.str_107, ptr %r3185)
  %r3187 = call ptr @bs_str_concat(ptr %r3186, ptr @.str_30)
  %r3188 = load i64, ptr %r3140
  %r3189 = call ptr @bs_int_to_str(i64 %r3188)
  %r3190 = call ptr @bs_str_concat(ptr %r3187, ptr %r3189)
  %r3191 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3182, ptr %r3190)
  store ptr %r3191, ptr %r5
  %r3192 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r3193 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r3193)
  %r3194 = getelementptr inbounds i8, ptr %r3192, i64 16
  store ptr %r3193, ptr %r3194
  call void @bs_inc_rc(ptr @.str_111)
  %r3195 = getelementptr inbounds i8, ptr %r3192, i64 24
  store ptr @.str_111, ptr %r3195
  call void @bs_inc_rc(ptr @.str_37)
  %r3196 = getelementptr inbounds i8, ptr %r3192, i64 32
  store ptr @.str_37, ptr %r3196
  call void @bs_inc_rc(ptr @.str_112)
  %r3197 = getelementptr inbounds i8, ptr %r3192, i64 40
  store ptr @.str_112, ptr %r3197
  %r3198 = load ptr, ptr %r3119
  %r3199 = icmp ne ptr %r3198, %r3192
  br i1 %r3199, label %arc_d_532, label %arc_s_533
arc_d_532:
  call void @bs_dec_rc(ptr %r3198)
  br label %arc_s_533
arc_s_533:
  %r3200 = load ptr, ptr %r3108
  %r3201 = icmp ne ptr %r3200, %r3192
  br i1 %r3201, label %arc_d_534, label %arc_s_535
arc_d_534:
  call void @bs_dec_rc(ptr %r3200)
  br label %arc_s_535
arc_s_535:
  %r3202 = load ptr, ptr %r3097
  %r3203 = icmp ne ptr %r3202, %r3192
  br i1 %r3203, label %arc_d_536, label %arc_s_537
arc_d_536:
  call void @bs_dec_rc(ptr %r3202)
  br label %arc_s_537
arc_s_537:
  %r3204 = load ptr, ptr %r3086
  %r3205 = icmp ne ptr %r3204, %r3192
  br i1 %r3205, label %arc_d_538, label %arc_s_539
arc_d_538:
  call void @bs_dec_rc(ptr %r3204)
  br label %arc_s_539
arc_s_539:
  %r3206 = load ptr, ptr %r2363
  %r3207 = icmp ne ptr %r3206, %r3192
  br i1 %r3207, label %arc_d_540, label %arc_s_541
arc_d_540:
  call void @bs_dec_rc(ptr %r3206)
  br label %arc_s_541
arc_s_541:
  %r3208 = load ptr, ptr %r2261
  %r3209 = icmp ne ptr %r3208, %r3192
  br i1 %r3209, label %arc_d_542, label %arc_s_543
arc_d_542:
  call void @bs_dec_rc(ptr %r3208)
  br label %arc_s_543
arc_s_543:
  %r3210 = load ptr, ptr %r5
  %r3211 = icmp ne ptr %r3210, %r3192
  br i1 %r3211, label %arc_d_544, label %arc_s_545
arc_d_544:
  call void @bs_dec_rc(ptr %r3210)
  br label %arc_s_545
arc_s_545:
  ret ptr %r3192
if_e_530:
  br label %if_x_531
if_x_531:
  %r3212 = load i64, ptr %r3077
  %r3213 = inttoptr i64 %r3212 to ptr
  %r3215 = load ptr, ptr %r17
  %r3216 = call i8 @bs_str_eq(ptr %r3215, ptr @.str_173)
  %r3217 = icmp ne i8 %r3216, 0
  store i1 %r3217, ptr %r3214
  br i1 %r3217, label %sc_rhs_546, label %sc_end_547
sc_rhs_546:
  %r3218 = load ptr, ptr %r2261
  %r3219 = getelementptr inbounds i8, ptr %r3218, i64 40
  %r3220 = load ptr, ptr %r3219
  %r3221 = call i8 @bs_str_eq(ptr %r3220, ptr @.str_99)
  %r3222 = icmp ne i8 %r3221, 0
  store i1 %r3222, ptr %r3214
  br label %sc_end_547
sc_end_547:
  %r3223 = load i1, ptr %r3214
  store i64 0, ptr %r3224
  br i1 %r3223, label %if_t_548, label %if_e_549
if_t_548:
  %r3225 = load ptr, ptr %r5
  %r3226 = load ptr, ptr %r3
  %r3227 = getelementptr inbounds i8, ptr %r3226, i64 24
  %r3228 = load ptr, ptr %r3227
  %r3229 = getelementptr inbounds i64, ptr %r3228, i64 0
  %r3230 = load i64, ptr %r3229
  %r3231 = inttoptr i64 %r3230 to ptr
  %r3232 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r3225, ptr %r3231)
  store ptr %r3232, ptr %r3233
  %r3234 = load ptr, ptr %r3233
  %r3235 = getelementptr inbounds i8, ptr %r3234, i64 16
  %r3236 = load ptr, ptr %r3235
  %r3237 = load ptr, ptr %r3233
  %r3238 = getelementptr inbounds i8, ptr %r3237, i64 24
  %r3239 = load ptr, ptr %r3238
  %r3240 = load ptr, ptr %r3233
  %r3241 = getelementptr inbounds i8, ptr %r3240, i64 32
  %r3242 = load ptr, ptr %r3241
  %r3243 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r3236, ptr %r3239, ptr %r3242, ptr @.str_37)
  store ptr %r3243, ptr %r3244
  %r3245 = load ptr, ptr %r3244
  %r3246 = getelementptr inbounds i8, ptr %r3245, i64 16
  %r3247 = load ptr, ptr %r3246
  %r3248 = getelementptr inbounds i8, ptr %r3247, i64 16
  %r3249 = load i64, ptr %r3248
  %r3250 = add i64 %r3249, 1
  store i64 %r3250, ptr %r3251
  %r3252 = load ptr, ptr %r3244
  %r3253 = getelementptr inbounds i8, ptr %r3252, i64 16
  %r3254 = load ptr, ptr %r3253
  %r3255 = getelementptr inbounds i8, ptr %r3254, i64 16
  %r3256 = load i64, ptr %r3255
  %r3257 = add i64 %r3256, 2
  store i64 %r3257, ptr %r3258
  %r3259 = load ptr, ptr %r3244
  %r3260 = getelementptr inbounds i8, ptr %r3259, i64 16
  %r3261 = load ptr, ptr %r3260
  %r3262 = getelementptr inbounds i8, ptr %r3261, i64 16
  %r3263 = load i64, ptr %r3262
  %r3264 = add i64 %r3263, 3
  store i64 %r3264, ptr %r3265
  %r3266 = load ptr, ptr %r3244
  %r3267 = getelementptr inbounds i8, ptr %r3266, i64 16
  %r3268 = load ptr, ptr %r3267
  %r3269 = getelementptr inbounds i8, ptr %r3268, i64 16
  %r3270 = load i64, ptr %r3269
  %r3271 = add i64 %r3270, 4
  store i64 %r3271, ptr %r3272
  %r3273 = load ptr, ptr %r3244
  %r3274 = getelementptr inbounds i8, ptr %r3273, i64 16
  %r3275 = load ptr, ptr %r3274
  %r3276 = call ptr @bs_record_reuse(ptr %r3275, i64 21)
  %r3277 = load i64, ptr %r3272
  %r3278 = getelementptr inbounds i8, ptr %r3276, i64 16
  store i64 %r3277, ptr %r3278
  call void @bs_inc_rc(ptr %r3276)
  store ptr %r3276, ptr %r5
  %r3279 = load ptr, ptr %r5
  %r3280 = load i64, ptr %r3251
  %r3281 = call ptr @bs_int_to_str(i64 %r3280)
  %r3282 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3281)
  %r3283 = call ptr @bs_str_concat(ptr %r3282, ptr @.str_211)
  %r3284 = load ptr, ptr %r3244
  %r3285 = getelementptr inbounds i8, ptr %r3284, i64 24
  %r3286 = load ptr, ptr %r3285
  %r3287 = call ptr @bs_str_concat(ptr %r3283, ptr %r3286)
  %r3288 = call ptr @bs_str_concat(ptr %r3287, ptr @.str_212)
  %r3289 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3279, ptr %r3288)
  store ptr %r3289, ptr %r5
  %r3290 = load ptr, ptr %r5
  %r3291 = load i64, ptr %r3258
  %r3292 = call ptr @bs_int_to_str(i64 %r3291)
  %r3293 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3292)
  %r3294 = call ptr @bs_str_concat(ptr %r3293, ptr @.str_52)
  %r3295 = load i64, ptr %r3251
  %r3296 = call ptr @bs_int_to_str(i64 %r3295)
  %r3297 = call ptr @bs_str_concat(ptr %r3294, ptr %r3296)
  %r3298 = call ptr @bs_str_concat(ptr %r3297, ptr @.str_266)
  %r3299 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3290, ptr %r3298)
  store ptr %r3299, ptr %r5
  %r3300 = load ptr, ptr %r5
  %r3301 = load i64, ptr %r3265
  %r3302 = call ptr @bs_int_to_str(i64 %r3301)
  %r3303 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3302)
  %r3304 = call ptr @bs_str_concat(ptr %r3303, ptr @.str_18)
  %r3305 = load ptr, ptr %r2363
  %r3306 = getelementptr inbounds i8, ptr %r3305, i64 24
  %r3307 = load ptr, ptr %r3306
  %r3308 = call ptr @bs_str_concat(ptr %r3304, ptr %r3307)
  %r3309 = call ptr @bs_str_concat(ptr %r3308, ptr @.str_35)
  %r3310 = load i64, ptr %r3258
  %r3311 = call ptr @bs_int_to_str(i64 %r3310)
  %r3312 = call ptr @bs_str_concat(ptr %r3309, ptr %r3311)
  %r3313 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3300, ptr %r3312)
  store ptr %r3313, ptr %r5
  %r3314 = load ptr, ptr %r5
  %r3315 = load i64, ptr %r3272
  %r3316 = call ptr @bs_int_to_str(i64 %r3315)
  %r3317 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3316)
  %r3318 = call ptr @bs_str_concat(ptr %r3317, ptr @.str_267)
  %r3319 = load i64, ptr %r3265
  %r3320 = call ptr @bs_int_to_str(i64 %r3319)
  %r3321 = call ptr @bs_str_concat(ptr %r3318, ptr %r3320)
  %r3322 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3314, ptr %r3321)
  store ptr %r3322, ptr %r5
  %r3323 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r3324 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r3324)
  %r3325 = getelementptr inbounds i8, ptr %r3323, i64 16
  store ptr %r3324, ptr %r3325
  %r3326 = load i64, ptr %r3272
  %r3327 = call ptr @bs_int_to_str(i64 %r3326)
  %r3328 = call ptr @bs_str_concat(ptr @.str_36, ptr %r3327)
  call void @bs_inc_rc(ptr %r3328)
  %r3329 = getelementptr inbounds i8, ptr %r3323, i64 24
  store ptr %r3328, ptr %r3329
  call void @bs_inc_rc(ptr @.str_75)
  %r3330 = getelementptr inbounds i8, ptr %r3323, i64 32
  store ptr @.str_75, ptr %r3330
  call void @bs_inc_rc(ptr @.str_78)
  %r3331 = getelementptr inbounds i8, ptr %r3323, i64 40
  store ptr @.str_78, ptr %r3331
  %r3332 = load ptr, ptr %r3244
  %r3333 = icmp ne ptr %r3332, %r3323
  br i1 %r3333, label %arc_d_551, label %arc_s_552
arc_d_551:
  call void @bs_dec_rc(ptr %r3332)
  br label %arc_s_552
arc_s_552:
  %r3334 = load ptr, ptr %r3233
  %r3335 = icmp ne ptr %r3334, %r3323
  br i1 %r3335, label %arc_d_553, label %arc_s_554
arc_d_553:
  call void @bs_dec_rc(ptr %r3334)
  br label %arc_s_554
arc_s_554:
  %r3336 = load ptr, ptr %r2363
  %r3337 = icmp ne ptr %r3336, %r3323
  br i1 %r3337, label %arc_d_555, label %arc_s_556
arc_d_555:
  call void @bs_dec_rc(ptr %r3336)
  br label %arc_s_556
arc_s_556:
  %r3338 = load ptr, ptr %r2261
  %r3339 = icmp ne ptr %r3338, %r3323
  br i1 %r3339, label %arc_d_557, label %arc_s_558
arc_d_557:
  call void @bs_dec_rc(ptr %r3338)
  br label %arc_s_558
arc_s_558:
  %r3340 = load ptr, ptr %r5
  %r3341 = icmp ne ptr %r3340, %r3323
  br i1 %r3341, label %arc_d_559, label %arc_s_560
arc_d_559:
  call void @bs_dec_rc(ptr %r3340)
  br label %arc_s_560
arc_s_560:
  ret ptr %r3323
if_e_549:
  br label %if_x_550
if_x_550:
  %r3342 = load i64, ptr %r3224
  %r3343 = inttoptr i64 %r3342 to ptr
  %r3345 = load ptr, ptr %r17
  %r3346 = call i8 @bs_str_eq(ptr %r3345, ptr @.str_259)
  %r3347 = icmp ne i8 %r3346, 0
  store i1 %r3347, ptr %r3344
  br i1 %r3347, label %sc_rhs_561, label %sc_end_562
sc_rhs_561:
  %r3348 = load ptr, ptr %r2261
  %r3349 = getelementptr inbounds i8, ptr %r3348, i64 40
  %r3350 = load ptr, ptr %r3349
  %r3351 = call i8 @bs_str_eq(ptr %r3350, ptr @.str_99)
  %r3352 = icmp ne i8 %r3351, 0
  store i1 %r3352, ptr %r3344
  br label %sc_end_562
sc_end_562:
  %r3353 = load i1, ptr %r3344
  store i64 0, ptr %r3354
  br i1 %r3353, label %if_t_563, label %if_e_564
if_t_563:
  %r3355 = load ptr, ptr %r5
  %r3356 = load ptr, ptr %r3
  %r3357 = getelementptr inbounds i8, ptr %r3356, i64 24
  %r3358 = load ptr, ptr %r3357
  %r3359 = getelementptr inbounds i64, ptr %r3358, i64 0
  %r3360 = load i64, ptr %r3359
  %r3361 = inttoptr i64 %r3360 to ptr
  %r3362 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r3355, ptr %r3361)
  store ptr %r3362, ptr %r3363
  %r3364 = load ptr, ptr %r3363
  %r3365 = getelementptr inbounds i8, ptr %r3364, i64 16
  %r3366 = load ptr, ptr %r3365
  %r3367 = load ptr, ptr %r3363
  %r3368 = getelementptr inbounds i8, ptr %r3367, i64 24
  %r3369 = load ptr, ptr %r3368
  %r3370 = load ptr, ptr %r3363
  %r3371 = getelementptr inbounds i8, ptr %r3370, i64 32
  %r3372 = load ptr, ptr %r3371
  %r3373 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r3366, ptr %r3369, ptr %r3372, ptr @.str_37)
  store ptr %r3373, ptr %r3374
  %r3375 = load ptr, ptr %r3374
  %r3376 = getelementptr inbounds i8, ptr %r3375, i64 16
  %r3377 = load ptr, ptr %r3376
  %r3378 = load ptr, ptr %r3
  %r3379 = getelementptr inbounds i8, ptr %r3378, i64 24
  %r3380 = load ptr, ptr %r3379
  %r3381 = getelementptr inbounds i64, ptr %r3380, i64 1
  %r3382 = load i64, ptr %r3381
  %r3383 = inttoptr i64 %r3382 to ptr
  %r3384 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r3377, ptr %r3383)
  store ptr %r3384, ptr %r3385
  %r3386 = load ptr, ptr %r3385
  %r3387 = getelementptr inbounds i8, ptr %r3386, i64 16
  %r3388 = load ptr, ptr %r3387
  %r3389 = load ptr, ptr %r3385
  %r3390 = getelementptr inbounds i8, ptr %r3389, i64 24
  %r3391 = load ptr, ptr %r3390
  %r3392 = load ptr, ptr %r3385
  %r3393 = getelementptr inbounds i8, ptr %r3392, i64 32
  %r3394 = load ptr, ptr %r3393
  %r3395 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r3388, ptr %r3391, ptr %r3394, ptr @.str_75)
  store ptr %r3395, ptr %r3396
  %r3397 = load ptr, ptr %r3396
  %r3398 = getelementptr inbounds i8, ptr %r3397, i64 16
  %r3399 = load ptr, ptr %r3398
  %r3400 = getelementptr inbounds i8, ptr %r3399, i64 16
  %r3401 = load i64, ptr %r3400
  %r3402 = add i64 %r3401, 1
  store i64 %r3402, ptr %r3403
  %r3404 = load ptr, ptr %r3396
  %r3405 = getelementptr inbounds i8, ptr %r3404, i64 16
  %r3406 = load ptr, ptr %r3405
  %r3407 = getelementptr inbounds i8, ptr %r3406, i64 16
  %r3408 = load i64, ptr %r3407
  %r3409 = add i64 %r3408, 2
  store i64 %r3409, ptr %r3410
  %r3411 = load ptr, ptr %r3396
  %r3412 = getelementptr inbounds i8, ptr %r3411, i64 16
  %r3413 = load ptr, ptr %r3412
  %r3414 = getelementptr inbounds i8, ptr %r3413, i64 16
  %r3415 = load i64, ptr %r3414
  %r3416 = add i64 %r3415, 3
  store i64 %r3416, ptr %r3417
  %r3418 = load ptr, ptr %r3396
  %r3419 = getelementptr inbounds i8, ptr %r3418, i64 16
  %r3420 = load ptr, ptr %r3419
  %r3421 = call ptr @bs_record_reuse(ptr %r3420, i64 21)
  %r3422 = load i64, ptr %r3417
  %r3423 = getelementptr inbounds i8, ptr %r3421, i64 16
  store i64 %r3422, ptr %r3423
  call void @bs_inc_rc(ptr %r3421)
  store ptr %r3421, ptr %r5
  %r3424 = load ptr, ptr %r5
  %r3425 = load i64, ptr %r3403
  %r3426 = call ptr @bs_int_to_str(i64 %r3425)
  %r3427 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3426)
  %r3428 = call ptr @bs_str_concat(ptr %r3427, ptr @.str_211)
  %r3429 = load ptr, ptr %r3374
  %r3430 = getelementptr inbounds i8, ptr %r3429, i64 24
  %r3431 = load ptr, ptr %r3430
  %r3432 = call ptr @bs_str_concat(ptr %r3428, ptr %r3431)
  %r3433 = call ptr @bs_str_concat(ptr %r3432, ptr @.str_212)
  %r3434 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3424, ptr %r3433)
  store ptr %r3434, ptr %r5
  %r3435 = load ptr, ptr %r5
  %r3436 = load i64, ptr %r3410
  %r3437 = call ptr @bs_int_to_str(i64 %r3436)
  %r3438 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3437)
  %r3439 = call ptr @bs_str_concat(ptr %r3438, ptr @.str_52)
  %r3440 = load i64, ptr %r3403
  %r3441 = call ptr @bs_int_to_str(i64 %r3440)
  %r3442 = call ptr @bs_str_concat(ptr %r3439, ptr %r3441)
  %r3443 = call ptr @bs_str_concat(ptr %r3442, ptr @.str_266)
  %r3444 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3435, ptr %r3443)
  store ptr %r3444, ptr %r5
  %r3445 = load ptr, ptr %r5
  %r3446 = load i64, ptr %r3417
  %r3447 = call ptr @bs_int_to_str(i64 %r3446)
  %r3448 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3447)
  %r3449 = call ptr @bs_str_concat(ptr %r3448, ptr @.str_18)
  %r3450 = load ptr, ptr %r2363
  %r3451 = getelementptr inbounds i8, ptr %r3450, i64 24
  %r3452 = load ptr, ptr %r3451
  %r3453 = call ptr @bs_str_concat(ptr %r3449, ptr %r3452)
  %r3454 = call ptr @bs_str_concat(ptr %r3453, ptr @.str_35)
  %r3455 = load i64, ptr %r3410
  %r3456 = call ptr @bs_int_to_str(i64 %r3455)
  %r3457 = call ptr @bs_str_concat(ptr %r3454, ptr %r3456)
  %r3458 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3445, ptr %r3457)
  store ptr %r3458, ptr %r5
  %r3459 = load ptr, ptr %r5
  %r3460 = load ptr, ptr %r3396
  %r3461 = getelementptr inbounds i8, ptr %r3460, i64 24
  %r3462 = load ptr, ptr %r3461
  %r3463 = call ptr @bs_str_concat(ptr @.str_219, ptr %r3462)
  %r3464 = call ptr @bs_str_concat(ptr %r3463, ptr @.str_30)
  %r3465 = load i64, ptr %r3417
  %r3466 = call ptr @bs_int_to_str(i64 %r3465)
  %r3467 = call ptr @bs_str_concat(ptr %r3464, ptr %r3466)
  %r3468 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3459, ptr %r3467)
  store ptr %r3468, ptr %r5
  %r3469 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r3470 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r3470)
  %r3471 = getelementptr inbounds i8, ptr %r3469, i64 16
  store ptr %r3470, ptr %r3471
  call void @bs_inc_rc(ptr @.str_111)
  %r3472 = getelementptr inbounds i8, ptr %r3469, i64 24
  store ptr @.str_111, ptr %r3472
  call void @bs_inc_rc(ptr @.str_37)
  %r3473 = getelementptr inbounds i8, ptr %r3469, i64 32
  store ptr @.str_37, ptr %r3473
  call void @bs_inc_rc(ptr @.str_112)
  %r3474 = getelementptr inbounds i8, ptr %r3469, i64 40
  store ptr @.str_112, ptr %r3474
  %r3475 = load ptr, ptr %r3396
  %r3476 = icmp ne ptr %r3475, %r3469
  br i1 %r3476, label %arc_d_566, label %arc_s_567
arc_d_566:
  call void @bs_dec_rc(ptr %r3475)
  br label %arc_s_567
arc_s_567:
  %r3477 = load ptr, ptr %r3385
  %r3478 = icmp ne ptr %r3477, %r3469
  br i1 %r3478, label %arc_d_568, label %arc_s_569
arc_d_568:
  call void @bs_dec_rc(ptr %r3477)
  br label %arc_s_569
arc_s_569:
  %r3479 = load ptr, ptr %r3374
  %r3480 = icmp ne ptr %r3479, %r3469
  br i1 %r3480, label %arc_d_570, label %arc_s_571
arc_d_570:
  call void @bs_dec_rc(ptr %r3479)
  br label %arc_s_571
arc_s_571:
  %r3481 = load ptr, ptr %r3363
  %r3482 = icmp ne ptr %r3481, %r3469
  br i1 %r3482, label %arc_d_572, label %arc_s_573
arc_d_572:
  call void @bs_dec_rc(ptr %r3481)
  br label %arc_s_573
arc_s_573:
  %r3483 = load ptr, ptr %r2363
  %r3484 = icmp ne ptr %r3483, %r3469
  br i1 %r3484, label %arc_d_574, label %arc_s_575
arc_d_574:
  call void @bs_dec_rc(ptr %r3483)
  br label %arc_s_575
arc_s_575:
  %r3485 = load ptr, ptr %r2261
  %r3486 = icmp ne ptr %r3485, %r3469
  br i1 %r3486, label %arc_d_576, label %arc_s_577
arc_d_576:
  call void @bs_dec_rc(ptr %r3485)
  br label %arc_s_577
arc_s_577:
  %r3487 = load ptr, ptr %r5
  %r3488 = icmp ne ptr %r3487, %r3469
  br i1 %r3488, label %arc_d_578, label %arc_s_579
arc_d_578:
  call void @bs_dec_rc(ptr %r3487)
  br label %arc_s_579
arc_s_579:
  ret ptr %r3469
if_e_564:
  br label %if_x_565
if_x_565:
  %r3489 = load i64, ptr %r3354
  %r3490 = inttoptr i64 %r3489 to ptr
  %r3492 = load ptr, ptr %r17
  %r3493 = call i8 @bs_str_eq(ptr %r3492, ptr @.str_268)
  %r3494 = icmp ne i8 %r3493, 0
  store i1 %r3494, ptr %r3491
  br i1 %r3494, label %sc_rhs_580, label %sc_end_581
sc_rhs_580:
  %r3495 = load ptr, ptr %r2261
  %r3496 = getelementptr inbounds i8, ptr %r3495, i64 40
  %r3497 = load ptr, ptr %r3496
  %r3498 = call i8 @bs_str_eq(ptr %r3497, ptr @.str_97)
  %r3499 = icmp ne i8 %r3498, 0
  store i1 %r3499, ptr %r3491
  br label %sc_end_581
sc_end_581:
  %r3500 = load i1, ptr %r3491
  store i64 0, ptr %r3501
  br i1 %r3500, label %if_t_582, label %if_e_583
if_t_582:
  %r3502 = load ptr, ptr %r5
  %r3503 = load ptr, ptr %r3
  %r3504 = getelementptr inbounds i8, ptr %r3503, i64 24
  %r3505 = load ptr, ptr %r3504
  %r3506 = getelementptr inbounds i64, ptr %r3505, i64 0
  %r3507 = load i64, ptr %r3506
  %r3508 = inttoptr i64 %r3507 to ptr
  %r3509 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r3502, ptr %r3508)
  store ptr %r3509, ptr %r3510
  %r3511 = load ptr, ptr %r3510
  %r3512 = getelementptr inbounds i8, ptr %r3511, i64 16
  %r3513 = load ptr, ptr %r3512
  %r3514 = load ptr, ptr %r3510
  %r3515 = getelementptr inbounds i8, ptr %r3514, i64 24
  %r3516 = load ptr, ptr %r3515
  %r3517 = load ptr, ptr %r3510
  %r3518 = getelementptr inbounds i8, ptr %r3517, i64 32
  %r3519 = load ptr, ptr %r3518
  %r3520 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r3513, ptr %r3516, ptr %r3519, ptr @.str_37)
  store ptr %r3520, ptr %r3521
  %r3522 = load ptr, ptr %r3521
  %r3523 = getelementptr inbounds i8, ptr %r3522, i64 16
  %r3524 = load ptr, ptr %r3523
  %r3525 = load ptr, ptr %r3
  %r3526 = getelementptr inbounds i8, ptr %r3525, i64 24
  %r3527 = load ptr, ptr %r3526
  %r3528 = getelementptr inbounds i64, ptr %r3527, i64 1
  %r3529 = load i64, ptr %r3528
  %r3530 = inttoptr i64 %r3529 to ptr
  %r3531 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r3524, ptr %r3530)
  store ptr %r3531, ptr %r3532
  %r3533 = load ptr, ptr %r3532
  %r3534 = getelementptr inbounds i8, ptr %r3533, i64 16
  %r3535 = load ptr, ptr %r3534
  %r3536 = load ptr, ptr %r3532
  %r3537 = getelementptr inbounds i8, ptr %r3536, i64 24
  %r3538 = load ptr, ptr %r3537
  %r3539 = load ptr, ptr %r3532
  %r3540 = getelementptr inbounds i8, ptr %r3539, i64 32
  %r3541 = load ptr, ptr %r3540
  %r3542 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r3535, ptr %r3538, ptr %r3541, ptr @.str_37)
  store ptr %r3542, ptr %r3543
  %r3544 = load ptr, ptr %r3543
  %r3545 = getelementptr inbounds i8, ptr %r3544, i64 16
  %r3546 = load ptr, ptr %r3545
  %r3547 = getelementptr inbounds i8, ptr %r3546, i64 16
  %r3548 = load i64, ptr %r3547
  %r3549 = add i64 %r3548, 1
  store i64 %r3549, ptr %r3550
  %r3551 = load ptr, ptr %r3543
  %r3552 = getelementptr inbounds i8, ptr %r3551, i64 16
  %r3553 = load ptr, ptr %r3552
  %r3554 = call ptr @bs_record_reuse(ptr %r3553, i64 21)
  %r3555 = load i64, ptr %r3550
  %r3556 = getelementptr inbounds i8, ptr %r3554, i64 16
  store i64 %r3555, ptr %r3556
  %r3557 = load i64, ptr %r3550
  %r3558 = call ptr @bs_int_to_str(i64 %r3557)
  %r3559 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3558)
  %r3560 = call ptr @bs_str_concat(ptr %r3559, ptr @.str_269)
  %r3561 = load ptr, ptr %r2363
  %r3562 = getelementptr inbounds i8, ptr %r3561, i64 24
  %r3563 = load ptr, ptr %r3562
  %r3564 = call ptr @bs_str_concat(ptr %r3560, ptr %r3563)
  %r3565 = call ptr @bs_str_concat(ptr %r3564, ptr @.str_47)
  %r3566 = load ptr, ptr %r3521
  %r3567 = getelementptr inbounds i8, ptr %r3566, i64 24
  %r3568 = load ptr, ptr %r3567
  %r3569 = call ptr @bs_str_concat(ptr %r3565, ptr %r3568)
  %r3570 = call ptr @bs_str_concat(ptr %r3569, ptr @.str_47)
  %r3571 = load ptr, ptr %r3543
  %r3572 = getelementptr inbounds i8, ptr %r3571, i64 24
  %r3573 = load ptr, ptr %r3572
  %r3574 = call ptr @bs_str_concat(ptr %r3570, ptr %r3573)
  %r3575 = call ptr @bs_str_concat(ptr %r3574, ptr @.str_12)
  %r3576 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3554, ptr %r3575)
  store ptr %r3576, ptr %r5
  %r3577 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r3578 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r3578)
  %r3579 = getelementptr inbounds i8, ptr %r3577, i64 16
  store ptr %r3578, ptr %r3579
  %r3580 = load i64, ptr %r3550
  %r3581 = call ptr @bs_int_to_str(i64 %r3580)
  %r3582 = call ptr @bs_str_concat(ptr @.str_36, ptr %r3581)
  call void @bs_inc_rc(ptr %r3582)
  %r3583 = getelementptr inbounds i8, ptr %r3577, i64 24
  store ptr %r3582, ptr %r3583
  call void @bs_inc_rc(ptr @.str_14)
  %r3584 = getelementptr inbounds i8, ptr %r3577, i64 32
  store ptr @.str_14, ptr %r3584
  call void @bs_inc_rc(ptr @.str_97)
  %r3585 = getelementptr inbounds i8, ptr %r3577, i64 40
  store ptr @.str_97, ptr %r3585
  %r3586 = load ptr, ptr %r3543
  %r3587 = icmp ne ptr %r3586, %r3577
  br i1 %r3587, label %arc_d_585, label %arc_s_586
arc_d_585:
  call void @bs_dec_rc(ptr %r3586)
  br label %arc_s_586
arc_s_586:
  %r3588 = load ptr, ptr %r3532
  %r3589 = icmp ne ptr %r3588, %r3577
  br i1 %r3589, label %arc_d_587, label %arc_s_588
arc_d_587:
  call void @bs_dec_rc(ptr %r3588)
  br label %arc_s_588
arc_s_588:
  %r3590 = load ptr, ptr %r3521
  %r3591 = icmp ne ptr %r3590, %r3577
  br i1 %r3591, label %arc_d_589, label %arc_s_590
arc_d_589:
  call void @bs_dec_rc(ptr %r3590)
  br label %arc_s_590
arc_s_590:
  %r3592 = load ptr, ptr %r3510
  %r3593 = icmp ne ptr %r3592, %r3577
  br i1 %r3593, label %arc_d_591, label %arc_s_592
arc_d_591:
  call void @bs_dec_rc(ptr %r3592)
  br label %arc_s_592
arc_s_592:
  %r3594 = load ptr, ptr %r2363
  %r3595 = icmp ne ptr %r3594, %r3577
  br i1 %r3595, label %arc_d_593, label %arc_s_594
arc_d_593:
  call void @bs_dec_rc(ptr %r3594)
  br label %arc_s_594
arc_s_594:
  %r3596 = load ptr, ptr %r2261
  %r3597 = icmp ne ptr %r3596, %r3577
  br i1 %r3597, label %arc_d_595, label %arc_s_596
arc_d_595:
  call void @bs_dec_rc(ptr %r3596)
  br label %arc_s_596
arc_s_596:
  %r3598 = load ptr, ptr %r5
  %r3599 = icmp ne ptr %r3598, %r3577
  br i1 %r3599, label %arc_d_597, label %arc_s_598
arc_d_597:
  call void @bs_dec_rc(ptr %r3598)
  br label %arc_s_598
arc_s_598:
  ret ptr %r3577
if_e_583:
  br label %if_x_584
if_x_584:
  %r3600 = load i64, ptr %r3501
  %r3601 = inttoptr i64 %r3600 to ptr
  %r3603 = load ptr, ptr %r17
  %r3604 = call i8 @bs_str_eq(ptr %r3603, ptr @.str_270)
  %r3605 = icmp ne i8 %r3604, 0
  store i1 %r3605, ptr %r3602
  br i1 %r3605, label %sc_rhs_599, label %sc_end_600
sc_rhs_599:
  %r3606 = load ptr, ptr %r2261
  %r3607 = getelementptr inbounds i8, ptr %r3606, i64 40
  %r3608 = load ptr, ptr %r3607
  %r3609 = call i8 @bs_str_eq(ptr %r3608, ptr @.str_97)
  %r3610 = icmp ne i8 %r3609, 0
  store i1 %r3610, ptr %r3602
  br label %sc_end_600
sc_end_600:
  %r3611 = load i1, ptr %r3602
  store i64 0, ptr %r3612
  br i1 %r3611, label %if_t_601, label %if_e_602
if_t_601:
  %r3613 = load ptr, ptr %r5
  %r3614 = load ptr, ptr %r3
  %r3615 = getelementptr inbounds i8, ptr %r3614, i64 24
  %r3616 = load ptr, ptr %r3615
  %r3617 = getelementptr inbounds i64, ptr %r3616, i64 0
  %r3618 = load i64, ptr %r3617
  %r3619 = inttoptr i64 %r3618 to ptr
  %r3620 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r3613, ptr %r3619)
  store ptr %r3620, ptr %r3621
  %r3622 = load ptr, ptr %r3621
  %r3623 = getelementptr inbounds i8, ptr %r3622, i64 16
  %r3624 = load ptr, ptr %r3623
  %r3625 = load ptr, ptr %r3621
  %r3626 = getelementptr inbounds i8, ptr %r3625, i64 24
  %r3627 = load ptr, ptr %r3626
  %r3628 = load ptr, ptr %r3621
  %r3629 = getelementptr inbounds i8, ptr %r3628, i64 32
  %r3630 = load ptr, ptr %r3629
  %r3631 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r3624, ptr %r3627, ptr %r3630, ptr @.str_14)
  store ptr %r3631, ptr %r3632
  %r3633 = load ptr, ptr %r3632
  %r3634 = getelementptr inbounds i8, ptr %r3633, i64 16
  %r3635 = load ptr, ptr %r3634
  %r3636 = getelementptr inbounds i8, ptr %r3635, i64 16
  %r3637 = load i64, ptr %r3636
  %r3638 = add i64 %r3637, 1
  store i64 %r3638, ptr %r3639
  %r3640 = load ptr, ptr %r3632
  %r3641 = getelementptr inbounds i8, ptr %r3640, i64 16
  %r3642 = load ptr, ptr %r3641
  %r3643 = call ptr @bs_record_reuse(ptr %r3642, i64 21)
  %r3644 = load i64, ptr %r3639
  %r3645 = getelementptr inbounds i8, ptr %r3643, i64 16
  store i64 %r3644, ptr %r3645
  %r3646 = load i64, ptr %r3639
  %r3647 = call ptr @bs_int_to_str(i64 %r3646)
  %r3648 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3647)
  %r3649 = call ptr @bs_str_concat(ptr %r3648, ptr @.str_271)
  %r3650 = load ptr, ptr %r2363
  %r3651 = getelementptr inbounds i8, ptr %r3650, i64 24
  %r3652 = load ptr, ptr %r3651
  %r3653 = call ptr @bs_str_concat(ptr %r3649, ptr %r3652)
  %r3654 = call ptr @bs_str_concat(ptr %r3653, ptr @.str_84)
  %r3655 = load ptr, ptr %r3632
  %r3656 = getelementptr inbounds i8, ptr %r3655, i64 24
  %r3657 = load ptr, ptr %r3656
  %r3658 = call ptr @bs_str_concat(ptr %r3654, ptr %r3657)
  %r3659 = call ptr @bs_str_concat(ptr %r3658, ptr @.str_12)
  %r3660 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3643, ptr %r3659)
  store ptr %r3660, ptr %r5
  %r3661 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r3662 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r3662)
  %r3663 = getelementptr inbounds i8, ptr %r3661, i64 16
  store ptr %r3662, ptr %r3663
  %r3664 = load i64, ptr %r3639
  %r3665 = call ptr @bs_int_to_str(i64 %r3664)
  %r3666 = call ptr @bs_str_concat(ptr @.str_36, ptr %r3665)
  call void @bs_inc_rc(ptr %r3666)
  %r3667 = getelementptr inbounds i8, ptr %r3661, i64 24
  store ptr %r3666, ptr %r3667
  call void @bs_inc_rc(ptr @.str_14)
  %r3668 = getelementptr inbounds i8, ptr %r3661, i64 32
  store ptr @.str_14, ptr %r3668
  call void @bs_inc_rc(ptr @.str_97)
  %r3669 = getelementptr inbounds i8, ptr %r3661, i64 40
  store ptr @.str_97, ptr %r3669
  %r3670 = load ptr, ptr %r3632
  %r3671 = icmp ne ptr %r3670, %r3661
  br i1 %r3671, label %arc_d_604, label %arc_s_605
arc_d_604:
  call void @bs_dec_rc(ptr %r3670)
  br label %arc_s_605
arc_s_605:
  %r3672 = load ptr, ptr %r3621
  %r3673 = icmp ne ptr %r3672, %r3661
  br i1 %r3673, label %arc_d_606, label %arc_s_607
arc_d_606:
  call void @bs_dec_rc(ptr %r3672)
  br label %arc_s_607
arc_s_607:
  %r3674 = load ptr, ptr %r2363
  %r3675 = icmp ne ptr %r3674, %r3661
  br i1 %r3675, label %arc_d_608, label %arc_s_609
arc_d_608:
  call void @bs_dec_rc(ptr %r3674)
  br label %arc_s_609
arc_s_609:
  %r3676 = load ptr, ptr %r2261
  %r3677 = icmp ne ptr %r3676, %r3661
  br i1 %r3677, label %arc_d_610, label %arc_s_611
arc_d_610:
  call void @bs_dec_rc(ptr %r3676)
  br label %arc_s_611
arc_s_611:
  %r3678 = load ptr, ptr %r5
  %r3679 = icmp ne ptr %r3678, %r3661
  br i1 %r3679, label %arc_d_612, label %arc_s_613
arc_d_612:
  call void @bs_dec_rc(ptr %r3678)
  br label %arc_s_613
arc_s_613:
  ret ptr %r3661
if_e_602:
  br label %if_x_603
if_x_603:
  %r3680 = load i64, ptr %r3612
  %r3681 = inttoptr i64 %r3680 to ptr
  %r3683 = load ptr, ptr %r17
  %r3684 = call i8 @bs_str_eq(ptr %r3683, ptr @.str_272)
  %r3685 = icmp ne i8 %r3684, 0
  store i1 %r3685, ptr %r3682
  br i1 %r3685, label %sc_rhs_614, label %sc_end_615
sc_rhs_614:
  %r3686 = load ptr, ptr %r2261
  %r3687 = getelementptr inbounds i8, ptr %r3686, i64 40
  %r3688 = load ptr, ptr %r3687
  %r3689 = call i8 @bs_str_eq(ptr %r3688, ptr @.str_97)
  %r3690 = icmp ne i8 %r3689, 0
  store i1 %r3690, ptr %r3682
  br label %sc_end_615
sc_end_615:
  %r3691 = load i1, ptr %r3682
  store i64 0, ptr %r3692
  br i1 %r3691, label %if_t_616, label %if_e_617
if_t_616:
  %r3693 = load ptr, ptr %r5
  %r3694 = load ptr, ptr %r3
  %r3695 = getelementptr inbounds i8, ptr %r3694, i64 24
  %r3696 = load ptr, ptr %r3695
  %r3697 = getelementptr inbounds i64, ptr %r3696, i64 0
  %r3698 = load i64, ptr %r3697
  %r3699 = inttoptr i64 %r3698 to ptr
  %r3700 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r3693, ptr %r3699)
  store ptr %r3700, ptr %r3701
  %r3702 = load ptr, ptr %r3701
  %r3703 = getelementptr inbounds i8, ptr %r3702, i64 16
  %r3704 = load ptr, ptr %r3703
  %r3705 = load ptr, ptr %r3701
  %r3706 = getelementptr inbounds i8, ptr %r3705, i64 24
  %r3707 = load ptr, ptr %r3706
  %r3708 = load ptr, ptr %r3701
  %r3709 = getelementptr inbounds i8, ptr %r3708, i64 32
  %r3710 = load ptr, ptr %r3709
  %r3711 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r3704, ptr %r3707, ptr %r3710, ptr @.str_37)
  store ptr %r3711, ptr %r3712
  %r3713 = load ptr, ptr %r3712
  %r3714 = getelementptr inbounds i8, ptr %r3713, i64 16
  %r3715 = load ptr, ptr %r3714
  %r3716 = getelementptr inbounds i8, ptr %r3715, i64 16
  %r3717 = load i64, ptr %r3716
  %r3718 = add i64 %r3717, 1
  store i64 %r3718, ptr %r3719
  %r3720 = load ptr, ptr %r3712
  %r3721 = getelementptr inbounds i8, ptr %r3720, i64 16
  %r3722 = load ptr, ptr %r3721
  %r3723 = call ptr @bs_record_reuse(ptr %r3722, i64 21)
  %r3724 = load i64, ptr %r3719
  %r3725 = getelementptr inbounds i8, ptr %r3723, i64 16
  store i64 %r3724, ptr %r3725
  %r3726 = load i64, ptr %r3719
  %r3727 = call ptr @bs_int_to_str(i64 %r3726)
  %r3728 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3727)
  %r3729 = call ptr @bs_str_concat(ptr %r3728, ptr @.str_273)
  %r3730 = load ptr, ptr %r2363
  %r3731 = getelementptr inbounds i8, ptr %r3730, i64 24
  %r3732 = load ptr, ptr %r3731
  %r3733 = call ptr @bs_str_concat(ptr %r3729, ptr %r3732)
  %r3734 = call ptr @bs_str_concat(ptr %r3733, ptr @.str_47)
  %r3735 = load ptr, ptr %r3712
  %r3736 = getelementptr inbounds i8, ptr %r3735, i64 24
  %r3737 = load ptr, ptr %r3736
  %r3738 = call ptr @bs_str_concat(ptr %r3734, ptr %r3737)
  %r3739 = call ptr @bs_str_concat(ptr %r3738, ptr @.str_12)
  %r3740 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3723, ptr %r3739)
  store ptr %r3740, ptr %r5
  %r3741 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r3742 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r3742)
  %r3743 = getelementptr inbounds i8, ptr %r3741, i64 16
  store ptr %r3742, ptr %r3743
  %r3744 = load i64, ptr %r3719
  %r3745 = call ptr @bs_int_to_str(i64 %r3744)
  %r3746 = call ptr @bs_str_concat(ptr @.str_36, ptr %r3745)
  call void @bs_inc_rc(ptr %r3746)
  %r3747 = getelementptr inbounds i8, ptr %r3741, i64 24
  store ptr %r3746, ptr %r3747
  call void @bs_inc_rc(ptr @.str_37)
  %r3748 = getelementptr inbounds i8, ptr %r3741, i64 32
  store ptr @.str_37, ptr %r3748
  call void @bs_inc_rc(ptr @.str_57)
  %r3749 = getelementptr inbounds i8, ptr %r3741, i64 40
  store ptr @.str_57, ptr %r3749
  %r3750 = load ptr, ptr %r3712
  %r3751 = icmp ne ptr %r3750, %r3741
  br i1 %r3751, label %arc_d_619, label %arc_s_620
arc_d_619:
  call void @bs_dec_rc(ptr %r3750)
  br label %arc_s_620
arc_s_620:
  %r3752 = load ptr, ptr %r3701
  %r3753 = icmp ne ptr %r3752, %r3741
  br i1 %r3753, label %arc_d_621, label %arc_s_622
arc_d_621:
  call void @bs_dec_rc(ptr %r3752)
  br label %arc_s_622
arc_s_622:
  %r3754 = load ptr, ptr %r2363
  %r3755 = icmp ne ptr %r3754, %r3741
  br i1 %r3755, label %arc_d_623, label %arc_s_624
arc_d_623:
  call void @bs_dec_rc(ptr %r3754)
  br label %arc_s_624
arc_s_624:
  %r3756 = load ptr, ptr %r2261
  %r3757 = icmp ne ptr %r3756, %r3741
  br i1 %r3757, label %arc_d_625, label %arc_s_626
arc_d_625:
  call void @bs_dec_rc(ptr %r3756)
  br label %arc_s_626
arc_s_626:
  %r3758 = load ptr, ptr %r5
  %r3759 = icmp ne ptr %r3758, %r3741
  br i1 %r3759, label %arc_d_627, label %arc_s_628
arc_d_627:
  call void @bs_dec_rc(ptr %r3758)
  br label %arc_s_628
arc_s_628:
  ret ptr %r3741
if_e_617:
  br label %if_x_618
if_x_618:
  %r3760 = load i64, ptr %r3692
  %r3761 = inttoptr i64 %r3760 to ptr
  %r3763 = load ptr, ptr %r17
  %r3764 = call i8 @bs_str_eq(ptr %r3763, ptr @.str_274)
  %r3765 = icmp ne i8 %r3764, 0
  store i1 %r3765, ptr %r3762
  br i1 %r3765, label %sc_rhs_629, label %sc_end_630
sc_rhs_629:
  %r3766 = load ptr, ptr %r2261
  %r3767 = getelementptr inbounds i8, ptr %r3766, i64 40
  %r3768 = load ptr, ptr %r3767
  %r3769 = call i8 @bs_str_eq(ptr %r3768, ptr @.str_97)
  %r3770 = icmp ne i8 %r3769, 0
  store i1 %r3770, ptr %r3762
  br label %sc_end_630
sc_end_630:
  %r3771 = load i1, ptr %r3762
  store i64 0, ptr %r3772
  br i1 %r3771, label %if_t_631, label %if_e_632
if_t_631:
  %r3773 = load ptr, ptr %r5
  %r3774 = load ptr, ptr %r3
  %r3775 = getelementptr inbounds i8, ptr %r3774, i64 24
  %r3776 = load ptr, ptr %r3775
  %r3777 = getelementptr inbounds i64, ptr %r3776, i64 0
  %r3778 = load i64, ptr %r3777
  %r3779 = inttoptr i64 %r3778 to ptr
  %r3780 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r3773, ptr %r3779)
  store ptr %r3780, ptr %r3781
  %r3782 = load ptr, ptr %r3781
  %r3783 = getelementptr inbounds i8, ptr %r3782, i64 16
  %r3784 = load ptr, ptr %r3783
  %r3785 = load ptr, ptr %r3781
  %r3786 = getelementptr inbounds i8, ptr %r3785, i64 24
  %r3787 = load ptr, ptr %r3786
  %r3788 = load ptr, ptr %r3781
  %r3789 = getelementptr inbounds i8, ptr %r3788, i64 32
  %r3790 = load ptr, ptr %r3789
  %r3791 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r3784, ptr %r3787, ptr %r3790, ptr @.str_37)
  store ptr %r3791, ptr %r3792
  %r3793 = load ptr, ptr %r3792
  %r3794 = getelementptr inbounds i8, ptr %r3793, i64 16
  %r3795 = load ptr, ptr %r3794
  %r3796 = load ptr, ptr %r3
  %r3797 = getelementptr inbounds i8, ptr %r3796, i64 24
  %r3798 = load ptr, ptr %r3797
  %r3799 = getelementptr inbounds i64, ptr %r3798, i64 1
  %r3800 = load i64, ptr %r3799
  %r3801 = inttoptr i64 %r3800 to ptr
  %r3802 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r3795, ptr %r3801)
  store ptr %r3802, ptr %r3803
  %r3804 = load ptr, ptr %r3803
  %r3805 = getelementptr inbounds i8, ptr %r3804, i64 16
  %r3806 = load ptr, ptr %r3805
  %r3807 = load ptr, ptr %r3803
  %r3808 = getelementptr inbounds i8, ptr %r3807, i64 24
  %r3809 = load ptr, ptr %r3808
  %r3810 = load ptr, ptr %r3803
  %r3811 = getelementptr inbounds i8, ptr %r3810, i64 32
  %r3812 = load ptr, ptr %r3811
  %r3813 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r3806, ptr %r3809, ptr %r3812, ptr @.str_37)
  store ptr %r3813, ptr %r3814
  %r3815 = load ptr, ptr %r3814
  %r3816 = getelementptr inbounds i8, ptr %r3815, i64 16
  %r3817 = load ptr, ptr %r3816
  %r3818 = load ptr, ptr %r2363
  %r3819 = getelementptr inbounds i8, ptr %r3818, i64 24
  %r3820 = load ptr, ptr %r3819
  %r3821 = call ptr @bs_str_concat(ptr @.str_275, ptr %r3820)
  %r3822 = call ptr @bs_str_concat(ptr %r3821, ptr @.str_47)
  %r3823 = load ptr, ptr %r3792
  %r3824 = getelementptr inbounds i8, ptr %r3823, i64 24
  %r3825 = load ptr, ptr %r3824
  %r3826 = call ptr @bs_str_concat(ptr %r3822, ptr %r3825)
  %r3827 = call ptr @bs_str_concat(ptr %r3826, ptr @.str_47)
  %r3828 = load ptr, ptr %r3814
  %r3829 = getelementptr inbounds i8, ptr %r3828, i64 24
  %r3830 = load ptr, ptr %r3829
  %r3831 = call ptr @bs_str_concat(ptr %r3827, ptr %r3830)
  %r3832 = call ptr @bs_str_concat(ptr %r3831, ptr @.str_12)
  %r3833 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3817, ptr %r3832)
  store ptr %r3833, ptr %r5
  %r3834 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r3835 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r3835)
  %r3836 = getelementptr inbounds i8, ptr %r3834, i64 16
  store ptr %r3835, ptr %r3836
  call void @bs_inc_rc(ptr @.str_111)
  %r3837 = getelementptr inbounds i8, ptr %r3834, i64 24
  store ptr @.str_111, ptr %r3837
  call void @bs_inc_rc(ptr @.str_37)
  %r3838 = getelementptr inbounds i8, ptr %r3834, i64 32
  store ptr @.str_37, ptr %r3838
  call void @bs_inc_rc(ptr @.str_112)
  %r3839 = getelementptr inbounds i8, ptr %r3834, i64 40
  store ptr @.str_112, ptr %r3839
  %r3840 = load ptr, ptr %r3814
  %r3841 = icmp ne ptr %r3840, %r3834
  br i1 %r3841, label %arc_d_634, label %arc_s_635
arc_d_634:
  call void @bs_dec_rc(ptr %r3840)
  br label %arc_s_635
arc_s_635:
  %r3842 = load ptr, ptr %r3803
  %r3843 = icmp ne ptr %r3842, %r3834
  br i1 %r3843, label %arc_d_636, label %arc_s_637
arc_d_636:
  call void @bs_dec_rc(ptr %r3842)
  br label %arc_s_637
arc_s_637:
  %r3844 = load ptr, ptr %r3792
  %r3845 = icmp ne ptr %r3844, %r3834
  br i1 %r3845, label %arc_d_638, label %arc_s_639
arc_d_638:
  call void @bs_dec_rc(ptr %r3844)
  br label %arc_s_639
arc_s_639:
  %r3846 = load ptr, ptr %r3781
  %r3847 = icmp ne ptr %r3846, %r3834
  br i1 %r3847, label %arc_d_640, label %arc_s_641
arc_d_640:
  call void @bs_dec_rc(ptr %r3846)
  br label %arc_s_641
arc_s_641:
  %r3848 = load ptr, ptr %r2363
  %r3849 = icmp ne ptr %r3848, %r3834
  br i1 %r3849, label %arc_d_642, label %arc_s_643
arc_d_642:
  call void @bs_dec_rc(ptr %r3848)
  br label %arc_s_643
arc_s_643:
  %r3850 = load ptr, ptr %r2261
  %r3851 = icmp ne ptr %r3850, %r3834
  br i1 %r3851, label %arc_d_644, label %arc_s_645
arc_d_644:
  call void @bs_dec_rc(ptr %r3850)
  br label %arc_s_645
arc_s_645:
  %r3852 = load ptr, ptr %r5
  %r3853 = icmp ne ptr %r3852, %r3834
  br i1 %r3853, label %arc_d_646, label %arc_s_647
arc_d_646:
  call void @bs_dec_rc(ptr %r3852)
  br label %arc_s_647
arc_s_647:
  ret ptr %r3834
if_e_632:
  br label %if_x_633
if_x_633:
  %r3854 = load i64, ptr %r3772
  %r3855 = inttoptr i64 %r3854 to ptr
  %r3857 = load ptr, ptr %r17
  %r3858 = call i8 @bs_str_eq(ptr %r3857, ptr @.str_276)
  %r3859 = icmp ne i8 %r3858, 0
  store i1 %r3859, ptr %r3856
  br i1 %r3859, label %sc_rhs_648, label %sc_end_649
sc_rhs_648:
  %r3860 = load ptr, ptr %r2261
  %r3861 = getelementptr inbounds i8, ptr %r3860, i64 40
  %r3862 = load ptr, ptr %r3861
  %r3863 = call i8 @bs_str_eq(ptr %r3862, ptr @.str_100)
  %r3864 = icmp ne i8 %r3863, 0
  store i1 %r3864, ptr %r3856
  br label %sc_end_649
sc_end_649:
  %r3865 = load i1, ptr %r3856
  store i64 0, ptr %r3866
  br i1 %r3865, label %if_t_650, label %if_e_651
if_t_650:
  %r3867 = load ptr, ptr %r5
  %r3868 = load ptr, ptr %r3
  %r3869 = getelementptr inbounds i8, ptr %r3868, i64 24
  %r3870 = load ptr, ptr %r3869
  %r3871 = getelementptr inbounds i64, ptr %r3870, i64 0
  %r3872 = load i64, ptr %r3871
  %r3873 = inttoptr i64 %r3872 to ptr
  %r3874 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r3867, ptr %r3873)
  store ptr %r3874, ptr %r3875
  %r3876 = load ptr, ptr %r3875
  %r3877 = getelementptr inbounds i8, ptr %r3876, i64 16
  %r3878 = load ptr, ptr %r3877
  %r3879 = load ptr, ptr %r3875
  %r3880 = getelementptr inbounds i8, ptr %r3879, i64 24
  %r3881 = load ptr, ptr %r3880
  %r3882 = load ptr, ptr %r3875
  %r3883 = getelementptr inbounds i8, ptr %r3882, i64 32
  %r3884 = load ptr, ptr %r3883
  %r3885 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r3878, ptr %r3881, ptr %r3884, ptr @.str_37)
  store ptr %r3885, ptr %r3886
  %r3887 = load ptr, ptr %r3886
  %r3888 = getelementptr inbounds i8, ptr %r3887, i64 16
  %r3889 = load ptr, ptr %r3888
  %r3890 = load ptr, ptr %r2363
  %r3891 = getelementptr inbounds i8, ptr %r3890, i64 24
  %r3892 = load ptr, ptr %r3891
  %r3893 = call ptr @bs_str_concat(ptr @.str_277, ptr %r3892)
  %r3894 = call ptr @bs_str_concat(ptr %r3893, ptr @.str_47)
  %r3895 = load ptr, ptr %r3886
  %r3896 = getelementptr inbounds i8, ptr %r3895, i64 24
  %r3897 = load ptr, ptr %r3896
  %r3898 = call ptr @bs_str_concat(ptr %r3894, ptr %r3897)
  %r3899 = call ptr @bs_str_concat(ptr %r3898, ptr @.str_12)
  %r3900 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3889, ptr %r3899)
  store ptr %r3900, ptr %r5
  %r3901 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r3902 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r3902)
  %r3903 = getelementptr inbounds i8, ptr %r3901, i64 16
  store ptr %r3902, ptr %r3903
  call void @bs_inc_rc(ptr @.str_111)
  %r3904 = getelementptr inbounds i8, ptr %r3901, i64 24
  store ptr @.str_111, ptr %r3904
  call void @bs_inc_rc(ptr @.str_37)
  %r3905 = getelementptr inbounds i8, ptr %r3901, i64 32
  store ptr @.str_37, ptr %r3905
  call void @bs_inc_rc(ptr @.str_112)
  %r3906 = getelementptr inbounds i8, ptr %r3901, i64 40
  store ptr @.str_112, ptr %r3906
  %r3907 = load ptr, ptr %r3886
  %r3908 = icmp ne ptr %r3907, %r3901
  br i1 %r3908, label %arc_d_653, label %arc_s_654
arc_d_653:
  call void @bs_dec_rc(ptr %r3907)
  br label %arc_s_654
arc_s_654:
  %r3909 = load ptr, ptr %r3875
  %r3910 = icmp ne ptr %r3909, %r3901
  br i1 %r3910, label %arc_d_655, label %arc_s_656
arc_d_655:
  call void @bs_dec_rc(ptr %r3909)
  br label %arc_s_656
arc_s_656:
  %r3911 = load ptr, ptr %r2363
  %r3912 = icmp ne ptr %r3911, %r3901
  br i1 %r3912, label %arc_d_657, label %arc_s_658
arc_d_657:
  call void @bs_dec_rc(ptr %r3911)
  br label %arc_s_658
arc_s_658:
  %r3913 = load ptr, ptr %r2261
  %r3914 = icmp ne ptr %r3913, %r3901
  br i1 %r3914, label %arc_d_659, label %arc_s_660
arc_d_659:
  call void @bs_dec_rc(ptr %r3913)
  br label %arc_s_660
arc_s_660:
  %r3915 = load ptr, ptr %r5
  %r3916 = icmp ne ptr %r3915, %r3901
  br i1 %r3916, label %arc_d_661, label %arc_s_662
arc_d_661:
  call void @bs_dec_rc(ptr %r3915)
  br label %arc_s_662
arc_s_662:
  ret ptr %r3901
if_e_651:
  br label %if_x_652
if_x_652:
  %r3917 = load i64, ptr %r3866
  %r3918 = inttoptr i64 %r3917 to ptr
  %r3920 = load ptr, ptr %r17
  %r3921 = call i8 @bs_str_eq(ptr %r3920, ptr @.str_278)
  %r3922 = icmp ne i8 %r3921, 0
  store i1 %r3922, ptr %r3919
  br i1 %r3922, label %sc_rhs_663, label %sc_end_664
sc_rhs_663:
  %r3923 = load ptr, ptr %r2261
  %r3924 = getelementptr inbounds i8, ptr %r3923, i64 40
  %r3925 = load ptr, ptr %r3924
  %r3926 = call i8 @bs_str_eq(ptr %r3925, ptr @.str_100)
  %r3927 = icmp ne i8 %r3926, 0
  store i1 %r3927, ptr %r3919
  br label %sc_end_664
sc_end_664:
  %r3928 = load i1, ptr %r3919
  store i64 0, ptr %r3929
  br i1 %r3928, label %if_t_665, label %if_e_666
if_t_665:
  %r3930 = load ptr, ptr %r5
  %r3931 = load ptr, ptr %r3
  %r3932 = getelementptr inbounds i8, ptr %r3931, i64 24
  %r3933 = load ptr, ptr %r3932
  %r3934 = getelementptr inbounds i64, ptr %r3933, i64 0
  %r3935 = load i64, ptr %r3934
  %r3936 = inttoptr i64 %r3935 to ptr
  %r3937 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r3930, ptr %r3936)
  store ptr %r3937, ptr %r3938
  %r3939 = load ptr, ptr %r3938
  %r3940 = getelementptr inbounds i8, ptr %r3939, i64 16
  %r3941 = load ptr, ptr %r3940
  %r3942 = load ptr, ptr %r3938
  %r3943 = getelementptr inbounds i8, ptr %r3942, i64 24
  %r3944 = load ptr, ptr %r3943
  %r3945 = load ptr, ptr %r3938
  %r3946 = getelementptr inbounds i8, ptr %r3945, i64 32
  %r3947 = load ptr, ptr %r3946
  %r3948 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r3941, ptr %r3944, ptr %r3947, ptr @.str_14)
  store ptr %r3948, ptr %r3949
  %r3950 = load ptr, ptr %r3949
  %r3951 = getelementptr inbounds i8, ptr %r3950, i64 16
  %r3952 = load ptr, ptr %r3951
  %r3953 = load ptr, ptr %r2363
  %r3954 = getelementptr inbounds i8, ptr %r3953, i64 24
  %r3955 = load ptr, ptr %r3954
  %r3956 = call ptr @bs_str_concat(ptr @.str_279, ptr %r3955)
  %r3957 = call ptr @bs_str_concat(ptr %r3956, ptr @.str_84)
  %r3958 = load ptr, ptr %r3949
  %r3959 = getelementptr inbounds i8, ptr %r3958, i64 24
  %r3960 = load ptr, ptr %r3959
  %r3961 = call ptr @bs_str_concat(ptr %r3957, ptr %r3960)
  %r3962 = call ptr @bs_str_concat(ptr %r3961, ptr @.str_12)
  %r3963 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3952, ptr %r3962)
  store ptr %r3963, ptr %r5
  %r3964 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r3965 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r3965)
  %r3966 = getelementptr inbounds i8, ptr %r3964, i64 16
  store ptr %r3965, ptr %r3966
  call void @bs_inc_rc(ptr @.str_111)
  %r3967 = getelementptr inbounds i8, ptr %r3964, i64 24
  store ptr @.str_111, ptr %r3967
  call void @bs_inc_rc(ptr @.str_37)
  %r3968 = getelementptr inbounds i8, ptr %r3964, i64 32
  store ptr @.str_37, ptr %r3968
  call void @bs_inc_rc(ptr @.str_112)
  %r3969 = getelementptr inbounds i8, ptr %r3964, i64 40
  store ptr @.str_112, ptr %r3969
  %r3970 = load ptr, ptr %r3949
  %r3971 = icmp ne ptr %r3970, %r3964
  br i1 %r3971, label %arc_d_668, label %arc_s_669
arc_d_668:
  call void @bs_dec_rc(ptr %r3970)
  br label %arc_s_669
arc_s_669:
  %r3972 = load ptr, ptr %r3938
  %r3973 = icmp ne ptr %r3972, %r3964
  br i1 %r3973, label %arc_d_670, label %arc_s_671
arc_d_670:
  call void @bs_dec_rc(ptr %r3972)
  br label %arc_s_671
arc_s_671:
  %r3974 = load ptr, ptr %r2363
  %r3975 = icmp ne ptr %r3974, %r3964
  br i1 %r3975, label %arc_d_672, label %arc_s_673
arc_d_672:
  call void @bs_dec_rc(ptr %r3974)
  br label %arc_s_673
arc_s_673:
  %r3976 = load ptr, ptr %r2261
  %r3977 = icmp ne ptr %r3976, %r3964
  br i1 %r3977, label %arc_d_674, label %arc_s_675
arc_d_674:
  call void @bs_dec_rc(ptr %r3976)
  br label %arc_s_675
arc_s_675:
  %r3978 = load ptr, ptr %r5
  %r3979 = icmp ne ptr %r3978, %r3964
  br i1 %r3979, label %arc_d_676, label %arc_s_677
arc_d_676:
  call void @bs_dec_rc(ptr %r3978)
  br label %arc_s_677
arc_s_677:
  ret ptr %r3964
if_e_666:
  br label %if_x_667
if_x_667:
  %r3980 = load i64, ptr %r3929
  %r3981 = inttoptr i64 %r3980 to ptr
  %r3983 = load ptr, ptr %r17
  %r3984 = call i8 @bs_str_eq(ptr %r3983, ptr @.str_280)
  %r3985 = icmp ne i8 %r3984, 0
  store i1 %r3985, ptr %r3982
  br i1 %r3985, label %sc_rhs_678, label %sc_end_679
sc_rhs_678:
  %r3986 = load ptr, ptr %r2261
  %r3987 = getelementptr inbounds i8, ptr %r3986, i64 40
  %r3988 = load ptr, ptr %r3987
  %r3989 = call i8 @bs_str_eq(ptr %r3988, ptr @.str_100)
  %r3990 = icmp ne i8 %r3989, 0
  store i1 %r3990, ptr %r3982
  br label %sc_end_679
sc_end_679:
  %r3991 = load i1, ptr %r3982
  store i64 0, ptr %r3992
  br i1 %r3991, label %if_t_680, label %if_e_681
if_t_680:
  %r3993 = load ptr, ptr %r5
  %r3994 = getelementptr inbounds i8, ptr %r3993, i64 16
  %r3995 = load i64, ptr %r3994
  %r3996 = add i64 %r3995, 1
  store i64 %r3996, ptr %r3997
  %r3998 = load ptr, ptr %r5
  %r3999 = call ptr @bs_record_reuse(ptr %r3998, i64 21)
  %r4000 = load i64, ptr %r3997
  %r4001 = getelementptr inbounds i8, ptr %r3999, i64 16
  store i64 %r4000, ptr %r4001
  %r4002 = load i64, ptr %r3997
  %r4003 = call ptr @bs_int_to_str(i64 %r4002)
  %r4004 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4003)
  %r4005 = call ptr @bs_str_concat(ptr %r4004, ptr @.str_281)
  %r4006 = load ptr, ptr %r2363
  %r4007 = getelementptr inbounds i8, ptr %r4006, i64 24
  %r4008 = load ptr, ptr %r4007
  %r4009 = call ptr @bs_str_concat(ptr %r4005, ptr %r4008)
  %r4010 = call ptr @bs_str_concat(ptr %r4009, ptr @.str_12)
  %r4011 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3999, ptr %r4010)
  store ptr %r4011, ptr %r5
  %r4012 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r4013 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r4013)
  %r4014 = getelementptr inbounds i8, ptr %r4012, i64 16
  store ptr %r4013, ptr %r4014
  %r4015 = load i64, ptr %r3997
  %r4016 = call ptr @bs_int_to_str(i64 %r4015)
  %r4017 = call ptr @bs_str_concat(ptr @.str_36, ptr %r4016)
  call void @bs_inc_rc(ptr %r4017)
  %r4018 = getelementptr inbounds i8, ptr %r4012, i64 24
  store ptr %r4017, ptr %r4018
  call void @bs_inc_rc(ptr @.str_14)
  %r4019 = getelementptr inbounds i8, ptr %r4012, i64 32
  store ptr @.str_14, ptr %r4019
  call void @bs_inc_rc(ptr @.str_97)
  %r4020 = getelementptr inbounds i8, ptr %r4012, i64 40
  store ptr @.str_97, ptr %r4020
  %r4021 = load ptr, ptr %r2363
  %r4022 = icmp ne ptr %r4021, %r4012
  br i1 %r4022, label %arc_d_683, label %arc_s_684
arc_d_683:
  call void @bs_dec_rc(ptr %r4021)
  br label %arc_s_684
arc_s_684:
  %r4023 = load ptr, ptr %r2261
  %r4024 = icmp ne ptr %r4023, %r4012
  br i1 %r4024, label %arc_d_685, label %arc_s_686
arc_d_685:
  call void @bs_dec_rc(ptr %r4023)
  br label %arc_s_686
arc_s_686:
  %r4025 = load ptr, ptr %r5
  %r4026 = icmp ne ptr %r4025, %r4012
  br i1 %r4026, label %arc_d_687, label %arc_s_688
arc_d_687:
  call void @bs_dec_rc(ptr %r4025)
  br label %arc_s_688
arc_s_688:
  ret ptr %r4012
if_e_681:
  br label %if_x_682
if_x_682:
  %r4027 = load i64, ptr %r3992
  %r4028 = inttoptr i64 %r4027 to ptr
  %r4030 = load ptr, ptr %r17
  %r4031 = call i8 @bs_str_eq(ptr %r4030, ptr @.str_282)
  %r4032 = icmp ne i8 %r4031, 0
  store i1 %r4032, ptr %r4029
  br i1 %r4032, label %sc_rhs_689, label %sc_end_690
sc_rhs_689:
  %r4033 = load ptr, ptr %r2261
  %r4034 = getelementptr inbounds i8, ptr %r4033, i64 40
  %r4035 = load ptr, ptr %r4034
  %r4036 = call i8 @bs_str_eq(ptr %r4035, ptr @.str_100)
  %r4037 = icmp ne i8 %r4036, 0
  store i1 %r4037, ptr %r4029
  br label %sc_end_690
sc_end_690:
  %r4038 = load i1, ptr %r4029
  store i64 0, ptr %r4039
  br i1 %r4038, label %if_t_691, label %if_e_692
if_t_691:
  %r4040 = load ptr, ptr %r5
  %r4041 = getelementptr inbounds i8, ptr %r4040, i64 16
  %r4042 = load i64, ptr %r4041
  %r4043 = add i64 %r4042, 1
  store i64 %r4043, ptr %r4044
  %r4045 = load ptr, ptr %r5
  %r4046 = call ptr @bs_record_reuse(ptr %r4045, i64 21)
  %r4047 = load i64, ptr %r4044
  %r4048 = getelementptr inbounds i8, ptr %r4046, i64 16
  store i64 %r4047, ptr %r4048
  %r4049 = load i64, ptr %r4044
  %r4050 = call ptr @bs_int_to_str(i64 %r4049)
  %r4051 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4050)
  %r4052 = call ptr @bs_str_concat(ptr %r4051, ptr @.str_283)
  %r4053 = load ptr, ptr %r2363
  %r4054 = getelementptr inbounds i8, ptr %r4053, i64 24
  %r4055 = load ptr, ptr %r4054
  %r4056 = call ptr @bs_str_concat(ptr %r4052, ptr %r4055)
  %r4057 = call ptr @bs_str_concat(ptr %r4056, ptr @.str_12)
  %r4058 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4046, ptr %r4057)
  store ptr %r4058, ptr %r5
  %r4059 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r4060 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r4060)
  %r4061 = getelementptr inbounds i8, ptr %r4059, i64 16
  store ptr %r4060, ptr %r4061
  %r4062 = load i64, ptr %r4044
  %r4063 = call ptr @bs_int_to_str(i64 %r4062)
  %r4064 = call ptr @bs_str_concat(ptr @.str_36, ptr %r4063)
  call void @bs_inc_rc(ptr %r4064)
  %r4065 = getelementptr inbounds i8, ptr %r4059, i64 24
  store ptr %r4064, ptr %r4065
  call void @bs_inc_rc(ptr @.str_14)
  %r4066 = getelementptr inbounds i8, ptr %r4059, i64 32
  store ptr @.str_14, ptr %r4066
  call void @bs_inc_rc(ptr @.str_227)
  %r4067 = getelementptr inbounds i8, ptr %r4059, i64 40
  store ptr @.str_227, ptr %r4067
  %r4068 = load ptr, ptr %r2363
  %r4069 = icmp ne ptr %r4068, %r4059
  br i1 %r4069, label %arc_d_694, label %arc_s_695
arc_d_694:
  call void @bs_dec_rc(ptr %r4068)
  br label %arc_s_695
arc_s_695:
  %r4070 = load ptr, ptr %r2261
  %r4071 = icmp ne ptr %r4070, %r4059
  br i1 %r4071, label %arc_d_696, label %arc_s_697
arc_d_696:
  call void @bs_dec_rc(ptr %r4070)
  br label %arc_s_697
arc_s_697:
  %r4072 = load ptr, ptr %r5
  %r4073 = icmp ne ptr %r4072, %r4059
  br i1 %r4073, label %arc_d_698, label %arc_s_699
arc_d_698:
  call void @bs_dec_rc(ptr %r4072)
  br label %arc_s_699
arc_s_699:
  ret ptr %r4059
if_e_692:
  br label %if_x_693
if_x_693:
  %r4074 = load i64, ptr %r4039
  %r4075 = inttoptr i64 %r4074 to ptr
  %r4077 = load ptr, ptr %r17
  %r4078 = call i8 @bs_str_eq(ptr %r4077, ptr @.str_173)
  %r4079 = icmp ne i8 %r4078, 0
  store i1 %r4079, ptr %r4076
  br i1 %r4079, label %sc_rhs_700, label %sc_end_701
sc_rhs_700:
  %r4080 = load ptr, ptr %r2261
  %r4081 = getelementptr inbounds i8, ptr %r4080, i64 40
  %r4082 = load ptr, ptr %r4081
  %r4083 = call i8 @bs_str_eq(ptr %r4082, ptr @.str_97)
  %r4084 = icmp ne i8 %r4083, 0
  store i1 %r4084, ptr %r4076
  br label %sc_end_701
sc_end_701:
  %r4085 = load i1, ptr %r4076
  store i64 0, ptr %r4086
  br i1 %r4085, label %if_t_702, label %if_e_703
if_t_702:
  %r4087 = load ptr, ptr %r5
  %r4088 = load ptr, ptr %r3
  %r4089 = getelementptr inbounds i8, ptr %r4088, i64 24
  %r4090 = load ptr, ptr %r4089
  %r4091 = getelementptr inbounds i64, ptr %r4090, i64 0
  %r4092 = load i64, ptr %r4091
  %r4093 = inttoptr i64 %r4092 to ptr
  %r4094 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r4087, ptr %r4093)
  store ptr %r4094, ptr %r4095
  %r4096 = load ptr, ptr %r4095
  %r4097 = getelementptr inbounds i8, ptr %r4096, i64 16
  %r4098 = load ptr, ptr %r4097
  %r4099 = load ptr, ptr %r4095
  %r4100 = getelementptr inbounds i8, ptr %r4099, i64 24
  %r4101 = load ptr, ptr %r4100
  %r4102 = load ptr, ptr %r4095
  %r4103 = getelementptr inbounds i8, ptr %r4102, i64 32
  %r4104 = load ptr, ptr %r4103
  %r4105 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r4098, ptr %r4101, ptr %r4104, ptr @.str_37)
  store ptr %r4105, ptr %r4106
  %r4107 = load ptr, ptr %r4106
  %r4108 = getelementptr inbounds i8, ptr %r4107, i64 16
  %r4109 = load ptr, ptr %r4108
  %r4110 = getelementptr inbounds i8, ptr %r4109, i64 16
  %r4111 = load i64, ptr %r4110
  %r4112 = add i64 %r4111, 1
  store i64 %r4112, ptr %r4113
  %r4114 = load ptr, ptr %r4106
  %r4115 = getelementptr inbounds i8, ptr %r4114, i64 16
  %r4116 = load ptr, ptr %r4115
  %r4117 = getelementptr inbounds i8, ptr %r4116, i64 16
  %r4118 = load i64, ptr %r4117
  %r4119 = add i64 %r4118, 2
  store i64 %r4119, ptr %r4120
  %r4121 = load ptr, ptr %r4106
  %r4122 = getelementptr inbounds i8, ptr %r4121, i64 16
  %r4123 = load ptr, ptr %r4122
  %r4124 = getelementptr inbounds i8, ptr %r4123, i64 16
  %r4125 = load i64, ptr %r4124
  %r4126 = add i64 %r4125, 3
  store i64 %r4126, ptr %r4127
  %r4128 = load ptr, ptr %r4106
  %r4129 = getelementptr inbounds i8, ptr %r4128, i64 16
  %r4130 = load ptr, ptr %r4129
  %r4131 = getelementptr inbounds i8, ptr %r4130, i64 16
  %r4132 = load i64, ptr %r4131
  %r4133 = add i64 %r4132, 4
  store i64 %r4133, ptr %r4134
  %r4135 = load ptr, ptr %r4106
  %r4136 = getelementptr inbounds i8, ptr %r4135, i64 16
  %r4137 = load ptr, ptr %r4136
  %r4138 = call ptr @bs_record_reuse(ptr %r4137, i64 21)
  %r4139 = load i64, ptr %r4134
  %r4140 = getelementptr inbounds i8, ptr %r4138, i64 16
  store i64 %r4139, ptr %r4140
  call void @bs_inc_rc(ptr %r4138)
  store ptr %r4138, ptr %r5
  %r4141 = load ptr, ptr %r5
  %r4142 = load i64, ptr %r4113
  %r4143 = call ptr @bs_int_to_str(i64 %r4142)
  %r4144 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4143)
  %r4145 = call ptr @bs_str_concat(ptr %r4144, ptr @.str_284)
  %r4146 = load ptr, ptr %r4106
  %r4147 = getelementptr inbounds i8, ptr %r4146, i64 24
  %r4148 = load ptr, ptr %r4147
  %r4149 = call ptr @bs_str_concat(ptr %r4145, ptr %r4148)
  %r4150 = call ptr @bs_str_concat(ptr %r4149, ptr @.str_266)
  %r4151 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4141, ptr %r4150)
  store ptr %r4151, ptr %r5
  %r4152 = load ptr, ptr %r5
  %r4153 = load i64, ptr %r4120
  %r4154 = call ptr @bs_int_to_str(i64 %r4153)
  %r4155 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4154)
  %r4156 = call ptr @bs_str_concat(ptr %r4155, ptr @.str_18)
  %r4157 = load ptr, ptr %r2363
  %r4158 = getelementptr inbounds i8, ptr %r4157, i64 24
  %r4159 = load ptr, ptr %r4158
  %r4160 = call ptr @bs_str_concat(ptr %r4156, ptr %r4159)
  %r4161 = call ptr @bs_str_concat(ptr %r4160, ptr @.str_35)
  %r4162 = load i64, ptr %r4113
  %r4163 = call ptr @bs_int_to_str(i64 %r4162)
  %r4164 = call ptr @bs_str_concat(ptr %r4161, ptr %r4163)
  %r4165 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4152, ptr %r4164)
  store ptr %r4165, ptr %r5
  %r4166 = load ptr, ptr %r5
  %r4167 = load i64, ptr %r4127
  %r4168 = call ptr @bs_int_to_str(i64 %r4167)
  %r4169 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4168)
  %r4170 = call ptr @bs_str_concat(ptr %r4169, ptr @.str_285)
  %r4171 = load i64, ptr %r4120
  %r4172 = call ptr @bs_int_to_str(i64 %r4171)
  %r4173 = call ptr @bs_str_concat(ptr %r4170, ptr %r4172)
  %r4174 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4166, ptr %r4173)
  store ptr %r4174, ptr %r5
  %r4175 = load ptr, ptr %r5
  %r4176 = load i64, ptr %r4134
  %r4177 = call ptr @bs_int_to_str(i64 %r4176)
  %r4178 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4177)
  %r4179 = call ptr @bs_str_concat(ptr %r4178, ptr @.str_286)
  %r4180 = load i64, ptr %r4127
  %r4181 = call ptr @bs_int_to_str(i64 %r4180)
  %r4182 = call ptr @bs_str_concat(ptr %r4179, ptr %r4181)
  %r4183 = call ptr @bs_str_concat(ptr %r4182, ptr @.str_22)
  %r4184 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4175, ptr %r4183)
  store ptr %r4184, ptr %r5
  %r4185 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r4186 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r4186)
  %r4187 = getelementptr inbounds i8, ptr %r4185, i64 16
  store ptr %r4186, ptr %r4187
  %r4188 = load i64, ptr %r4134
  %r4189 = call ptr @bs_int_to_str(i64 %r4188)
  %r4190 = call ptr @bs_str_concat(ptr @.str_36, ptr %r4189)
  call void @bs_inc_rc(ptr %r4190)
  %r4191 = getelementptr inbounds i8, ptr %r4185, i64 24
  store ptr %r4190, ptr %r4191
  call void @bs_inc_rc(ptr @.str_37)
  %r4192 = getelementptr inbounds i8, ptr %r4185, i64 32
  store ptr @.str_37, ptr %r4192
  call void @bs_inc_rc(ptr @.str_57)
  %r4193 = getelementptr inbounds i8, ptr %r4185, i64 40
  store ptr @.str_57, ptr %r4193
  %r4194 = load ptr, ptr %r4106
  %r4195 = icmp ne ptr %r4194, %r4185
  br i1 %r4195, label %arc_d_705, label %arc_s_706
arc_d_705:
  call void @bs_dec_rc(ptr %r4194)
  br label %arc_s_706
arc_s_706:
  %r4196 = load ptr, ptr %r4095
  %r4197 = icmp ne ptr %r4196, %r4185
  br i1 %r4197, label %arc_d_707, label %arc_s_708
arc_d_707:
  call void @bs_dec_rc(ptr %r4196)
  br label %arc_s_708
arc_s_708:
  %r4198 = load ptr, ptr %r2363
  %r4199 = icmp ne ptr %r4198, %r4185
  br i1 %r4199, label %arc_d_709, label %arc_s_710
arc_d_709:
  call void @bs_dec_rc(ptr %r4198)
  br label %arc_s_710
arc_s_710:
  %r4200 = load ptr, ptr %r2261
  %r4201 = icmp ne ptr %r4200, %r4185
  br i1 %r4201, label %arc_d_711, label %arc_s_712
arc_d_711:
  call void @bs_dec_rc(ptr %r4200)
  br label %arc_s_712
arc_s_712:
  %r4202 = load ptr, ptr %r5
  %r4203 = icmp ne ptr %r4202, %r4185
  br i1 %r4203, label %arc_d_713, label %arc_s_714
arc_d_713:
  call void @bs_dec_rc(ptr %r4202)
  br label %arc_s_714
arc_s_714:
  ret ptr %r4185
if_e_703:
  br label %if_x_704
if_x_704:
  %r4204 = load i64, ptr %r4086
  %r4205 = inttoptr i64 %r4204 to ptr
  %r4207 = load ptr, ptr %r17
  %r4208 = call i8 @bs_str_eq(ptr %r4207, ptr @.str_259)
  %r4209 = icmp ne i8 %r4208, 0
  store i1 %r4209, ptr %r4206
  br i1 %r4209, label %sc_rhs_715, label %sc_end_716
sc_rhs_715:
  %r4210 = load ptr, ptr %r2261
  %r4211 = getelementptr inbounds i8, ptr %r4210, i64 40
  %r4212 = load ptr, ptr %r4211
  %r4213 = call i8 @bs_str_eq(ptr %r4212, ptr @.str_97)
  %r4214 = icmp ne i8 %r4213, 0
  store i1 %r4214, ptr %r4206
  br label %sc_end_716
sc_end_716:
  %r4215 = load i1, ptr %r4206
  store i64 0, ptr %r4216
  br i1 %r4215, label %if_t_717, label %if_e_718
if_t_717:
  %r4217 = load ptr, ptr %r5
  %r4218 = load ptr, ptr %r3
  %r4219 = getelementptr inbounds i8, ptr %r4218, i64 24
  %r4220 = load ptr, ptr %r4219
  %r4221 = getelementptr inbounds i64, ptr %r4220, i64 0
  %r4222 = load i64, ptr %r4221
  %r4223 = inttoptr i64 %r4222 to ptr
  %r4224 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r4217, ptr %r4223)
  store ptr %r4224, ptr %r4225
  %r4226 = load ptr, ptr %r4225
  %r4227 = getelementptr inbounds i8, ptr %r4226, i64 16
  %r4228 = load ptr, ptr %r4227
  %r4229 = load ptr, ptr %r4225
  %r4230 = getelementptr inbounds i8, ptr %r4229, i64 24
  %r4231 = load ptr, ptr %r4230
  %r4232 = load ptr, ptr %r4225
  %r4233 = getelementptr inbounds i8, ptr %r4232, i64 32
  %r4234 = load ptr, ptr %r4233
  %r4235 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r4228, ptr %r4231, ptr %r4234, ptr @.str_37)
  store ptr %r4235, ptr %r4236
  %r4237 = load ptr, ptr %r4236
  %r4238 = getelementptr inbounds i8, ptr %r4237, i64 16
  %r4239 = load ptr, ptr %r4238
  %r4240 = load ptr, ptr %r3
  %r4241 = getelementptr inbounds i8, ptr %r4240, i64 24
  %r4242 = load ptr, ptr %r4241
  %r4243 = getelementptr inbounds i64, ptr %r4242, i64 1
  %r4244 = load i64, ptr %r4243
  %r4245 = inttoptr i64 %r4244 to ptr
  %r4246 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r4239, ptr %r4245)
  store ptr %r4246, ptr %r4247
  %r4248 = load ptr, ptr %r4247
  %r4249 = getelementptr inbounds i8, ptr %r4248, i64 16
  %r4250 = load ptr, ptr %r4249
  %r4251 = load ptr, ptr %r4247
  %r4252 = getelementptr inbounds i8, ptr %r4251, i64 24
  %r4253 = load ptr, ptr %r4252
  %r4254 = load ptr, ptr %r4247
  %r4255 = getelementptr inbounds i8, ptr %r4254, i64 32
  %r4256 = load ptr, ptr %r4255
  %r4257 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r4250, ptr %r4253, ptr %r4256, ptr @.str_37)
  store ptr %r4257, ptr %r4258
  %r4259 = load ptr, ptr %r4258
  %r4260 = getelementptr inbounds i8, ptr %r4259, i64 16
  %r4261 = load ptr, ptr %r4260
  %r4262 = getelementptr inbounds i8, ptr %r4261, i64 16
  %r4263 = load i64, ptr %r4262
  %r4264 = add i64 %r4263, 1
  store i64 %r4264, ptr %r4265
  %r4266 = load ptr, ptr %r4258
  %r4267 = getelementptr inbounds i8, ptr %r4266, i64 16
  %r4268 = load ptr, ptr %r4267
  %r4269 = getelementptr inbounds i8, ptr %r4268, i64 16
  %r4270 = load i64, ptr %r4269
  %r4271 = add i64 %r4270, 2
  store i64 %r4271, ptr %r4272
  %r4273 = load ptr, ptr %r4258
  %r4274 = getelementptr inbounds i8, ptr %r4273, i64 16
  %r4275 = load ptr, ptr %r4274
  %r4276 = getelementptr inbounds i8, ptr %r4275, i64 16
  %r4277 = load i64, ptr %r4276
  %r4278 = add i64 %r4277, 3
  store i64 %r4278, ptr %r4279
  %r4280 = load ptr, ptr %r4258
  %r4281 = getelementptr inbounds i8, ptr %r4280, i64 16
  %r4282 = load ptr, ptr %r4281
  %r4283 = call ptr @bs_record_reuse(ptr %r4282, i64 21)
  %r4284 = load i64, ptr %r4279
  %r4285 = getelementptr inbounds i8, ptr %r4283, i64 16
  store i64 %r4284, ptr %r4285
  call void @bs_inc_rc(ptr %r4283)
  store ptr %r4283, ptr %r5
  %r4286 = load ptr, ptr %r5
  %r4287 = load i64, ptr %r4265
  %r4288 = call ptr @bs_int_to_str(i64 %r4287)
  %r4289 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4288)
  %r4290 = call ptr @bs_str_concat(ptr %r4289, ptr @.str_284)
  %r4291 = load ptr, ptr %r4236
  %r4292 = getelementptr inbounds i8, ptr %r4291, i64 24
  %r4293 = load ptr, ptr %r4292
  %r4294 = call ptr @bs_str_concat(ptr %r4290, ptr %r4293)
  %r4295 = call ptr @bs_str_concat(ptr %r4294, ptr @.str_266)
  %r4296 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4286, ptr %r4295)
  store ptr %r4296, ptr %r5
  %r4297 = load ptr, ptr %r5
  %r4298 = load i64, ptr %r4272
  %r4299 = call ptr @bs_int_to_str(i64 %r4298)
  %r4300 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4299)
  %r4301 = call ptr @bs_str_concat(ptr %r4300, ptr @.str_18)
  %r4302 = load ptr, ptr %r2363
  %r4303 = getelementptr inbounds i8, ptr %r4302, i64 24
  %r4304 = load ptr, ptr %r4303
  %r4305 = call ptr @bs_str_concat(ptr %r4301, ptr %r4304)
  %r4306 = call ptr @bs_str_concat(ptr %r4305, ptr @.str_35)
  %r4307 = load i64, ptr %r4265
  %r4308 = call ptr @bs_int_to_str(i64 %r4307)
  %r4309 = call ptr @bs_str_concat(ptr %r4306, ptr %r4308)
  %r4310 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4297, ptr %r4309)
  store ptr %r4310, ptr %r5
  %r4311 = load ptr, ptr %r5
  %r4312 = load i64, ptr %r4279
  %r4313 = call ptr @bs_int_to_str(i64 %r4312)
  %r4314 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4313)
  %r4315 = call ptr @bs_str_concat(ptr %r4314, ptr @.str_206)
  %r4316 = load ptr, ptr %r4258
  %r4317 = getelementptr inbounds i8, ptr %r4316, i64 24
  %r4318 = load ptr, ptr %r4317
  %r4319 = call ptr @bs_str_concat(ptr %r4315, ptr %r4318)
  %r4320 = call ptr @bs_str_concat(ptr %r4319, ptr @.str_88)
  %r4321 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4311, ptr %r4320)
  store ptr %r4321, ptr %r5
  %r4322 = load ptr, ptr %r5
  %r4323 = load i64, ptr %r4279
  %r4324 = call ptr @bs_int_to_str(i64 %r4323)
  %r4325 = call ptr @bs_str_concat(ptr @.str_287, ptr %r4324)
  %r4326 = call ptr @bs_str_concat(ptr %r4325, ptr @.str_30)
  %r4327 = load i64, ptr %r4272
  %r4328 = call ptr @bs_int_to_str(i64 %r4327)
  %r4329 = call ptr @bs_str_concat(ptr %r4326, ptr %r4328)
  %r4330 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4322, ptr %r4329)
  store ptr %r4330, ptr %r5
  %r4331 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r4332 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r4332)
  %r4333 = getelementptr inbounds i8, ptr %r4331, i64 16
  store ptr %r4332, ptr %r4333
  call void @bs_inc_rc(ptr @.str_111)
  %r4334 = getelementptr inbounds i8, ptr %r4331, i64 24
  store ptr @.str_111, ptr %r4334
  call void @bs_inc_rc(ptr @.str_37)
  %r4335 = getelementptr inbounds i8, ptr %r4331, i64 32
  store ptr @.str_37, ptr %r4335
  call void @bs_inc_rc(ptr @.str_112)
  %r4336 = getelementptr inbounds i8, ptr %r4331, i64 40
  store ptr @.str_112, ptr %r4336
  %r4337 = load ptr, ptr %r4258
  %r4338 = icmp ne ptr %r4337, %r4331
  br i1 %r4338, label %arc_d_720, label %arc_s_721
arc_d_720:
  call void @bs_dec_rc(ptr %r4337)
  br label %arc_s_721
arc_s_721:
  %r4339 = load ptr, ptr %r4247
  %r4340 = icmp ne ptr %r4339, %r4331
  br i1 %r4340, label %arc_d_722, label %arc_s_723
arc_d_722:
  call void @bs_dec_rc(ptr %r4339)
  br label %arc_s_723
arc_s_723:
  %r4341 = load ptr, ptr %r4236
  %r4342 = icmp ne ptr %r4341, %r4331
  br i1 %r4342, label %arc_d_724, label %arc_s_725
arc_d_724:
  call void @bs_dec_rc(ptr %r4341)
  br label %arc_s_725
arc_s_725:
  %r4343 = load ptr, ptr %r4225
  %r4344 = icmp ne ptr %r4343, %r4331
  br i1 %r4344, label %arc_d_726, label %arc_s_727
arc_d_726:
  call void @bs_dec_rc(ptr %r4343)
  br label %arc_s_727
arc_s_727:
  %r4345 = load ptr, ptr %r2363
  %r4346 = icmp ne ptr %r4345, %r4331
  br i1 %r4346, label %arc_d_728, label %arc_s_729
arc_d_728:
  call void @bs_dec_rc(ptr %r4345)
  br label %arc_s_729
arc_s_729:
  %r4347 = load ptr, ptr %r2261
  %r4348 = icmp ne ptr %r4347, %r4331
  br i1 %r4348, label %arc_d_730, label %arc_s_731
arc_d_730:
  call void @bs_dec_rc(ptr %r4347)
  br label %arc_s_731
arc_s_731:
  %r4349 = load ptr, ptr %r5
  %r4350 = icmp ne ptr %r4349, %r4331
  br i1 %r4350, label %arc_d_732, label %arc_s_733
arc_d_732:
  call void @bs_dec_rc(ptr %r4349)
  br label %arc_s_733
arc_s_733:
  ret ptr %r4331
if_e_718:
  br label %if_x_719
if_x_719:
  %r4351 = load i64, ptr %r4216
  %r4352 = inttoptr i64 %r4351 to ptr
  %r4354 = load ptr, ptr %r17
  %r4355 = call i8 @bs_str_eq(ptr %r4354, ptr @.str_288)
  %r4356 = icmp ne i8 %r4355, 0
  store i1 %r4356, ptr %r4353
  br i1 %r4356, label %sc_rhs_734, label %sc_end_735
sc_rhs_734:
  %r4357 = load ptr, ptr %r2261
  %r4358 = getelementptr inbounds i8, ptr %r4357, i64 40
  %r4359 = load ptr, ptr %r4358
  %r4360 = call i8 @bs_str_eq(ptr %r4359, ptr @.str_97)
  %r4361 = icmp ne i8 %r4360, 0
  store i1 %r4361, ptr %r4353
  br label %sc_end_735
sc_end_735:
  %r4362 = load i1, ptr %r4353
  store i64 0, ptr %r4363
  br i1 %r4362, label %if_t_736, label %if_e_737
if_t_736:
  %r4364 = load ptr, ptr %r5
  %r4365 = getelementptr inbounds i8, ptr %r4364, i64 16
  %r4366 = load i64, ptr %r4365
  %r4367 = add i64 %r4366, 1
  store i64 %r4367, ptr %r4368
  %r4369 = load ptr, ptr %r5
  %r4370 = getelementptr inbounds i8, ptr %r4369, i64 16
  %r4371 = load i64, ptr %r4370
  %r4372 = add i64 %r4371, 2
  store i64 %r4372, ptr %r4373
  %r4374 = load ptr, ptr %r5
  %r4375 = getelementptr inbounds i8, ptr %r4374, i64 16
  %r4376 = load i64, ptr %r4375
  %r4377 = add i64 %r4376, 3
  store i64 %r4377, ptr %r4378
  %r4379 = load ptr, ptr %r5
  %r4380 = getelementptr inbounds i8, ptr %r4379, i64 16
  %r4381 = load i64, ptr %r4380
  %r4382 = add i64 %r4381, 4
  store i64 %r4382, ptr %r4383
  %r4384 = load ptr, ptr %r5
  %r4385 = getelementptr inbounds i8, ptr %r4384, i64 16
  %r4386 = load i64, ptr %r4385
  %r4387 = add i64 %r4386, 5
  store i64 %r4387, ptr %r4388
  %r4389 = load ptr, ptr %r5
  %r4390 = call ptr @bs_record_reuse(ptr %r4389, i64 21)
  %r4391 = load i64, ptr %r4388
  %r4392 = getelementptr inbounds i8, ptr %r4390, i64 16
  store i64 %r4391, ptr %r4392
  call void @bs_inc_rc(ptr %r4390)
  store ptr %r4390, ptr %r5
  %r4393 = load ptr, ptr %r5
  %r4394 = load i64, ptr %r4368
  %r4395 = call ptr @bs_int_to_str(i64 %r4394)
  %r4396 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4395)
  %r4397 = call ptr @bs_str_concat(ptr %r4396, ptr @.str_18)
  %r4398 = load ptr, ptr %r2363
  %r4399 = getelementptr inbounds i8, ptr %r4398, i64 24
  %r4400 = load ptr, ptr %r4399
  %r4401 = call ptr @bs_str_concat(ptr %r4397, ptr %r4400)
  %r4402 = call ptr @bs_str_concat(ptr %r4401, ptr @.str_19)
  %r4403 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4393, ptr %r4402)
  store ptr %r4403, ptr %r5
  %r4404 = load ptr, ptr %r5
  %r4405 = load i64, ptr %r4373
  %r4406 = call ptr @bs_int_to_str(i64 %r4405)
  %r4407 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4406)
  %r4408 = call ptr @bs_str_concat(ptr %r4407, ptr @.str_20)
  %r4409 = load i64, ptr %r4368
  %r4410 = call ptr @bs_int_to_str(i64 %r4409)
  %r4411 = call ptr @bs_str_concat(ptr %r4408, ptr %r4410)
  %r4412 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4404, ptr %r4411)
  store ptr %r4412, ptr %r5
  %r4413 = load ptr, ptr %r5
  %r4414 = load i64, ptr %r4378
  %r4415 = call ptr @bs_int_to_str(i64 %r4414)
  %r4416 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4415)
  %r4417 = call ptr @bs_str_concat(ptr %r4416, ptr @.str_21)
  %r4418 = load i64, ptr %r4373
  %r4419 = call ptr @bs_int_to_str(i64 %r4418)
  %r4420 = call ptr @bs_str_concat(ptr %r4417, ptr %r4419)
  %r4421 = call ptr @bs_str_concat(ptr %r4420, ptr @.str_22)
  %r4422 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4413, ptr %r4421)
  store ptr %r4422, ptr %r5
  %r4423 = load ptr, ptr %r5
  %r4424 = load i64, ptr %r4383
  %r4425 = call ptr @bs_int_to_str(i64 %r4424)
  %r4426 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4425)
  %r4427 = call ptr @bs_str_concat(ptr %r4426, ptr @.str_18)
  %r4428 = load ptr, ptr %r2363
  %r4429 = getelementptr inbounds i8, ptr %r4428, i64 24
  %r4430 = load ptr, ptr %r4429
  %r4431 = call ptr @bs_str_concat(ptr %r4427, ptr %r4430)
  %r4432 = call ptr @bs_str_concat(ptr %r4431, ptr @.str_106)
  %r4433 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4423, ptr %r4432)
  store ptr %r4433, ptr %r5
  %r4434 = load ptr, ptr %r5
  %r4435 = load i64, ptr %r4388
  %r4436 = call ptr @bs_int_to_str(i64 %r4435)
  %r4437 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4436)
  %r4438 = call ptr @bs_str_concat(ptr %r4437, ptr @.str_289)
  %r4439 = load i64, ptr %r4383
  %r4440 = call ptr @bs_int_to_str(i64 %r4439)
  %r4441 = call ptr @bs_str_concat(ptr %r4438, ptr %r4440)
  %r4442 = call ptr @bs_str_concat(ptr %r4441, ptr @.str_35)
  %r4443 = load i64, ptr %r4378
  %r4444 = call ptr @bs_int_to_str(i64 %r4443)
  %r4445 = call ptr @bs_str_concat(ptr %r4442, ptr %r4444)
  %r4446 = call ptr @bs_str_concat(ptr %r4445, ptr @.str_12)
  %r4447 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4434, ptr %r4446)
  store ptr %r4447, ptr %r5
  %r4448 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r4449 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r4449)
  %r4450 = getelementptr inbounds i8, ptr %r4448, i64 16
  store ptr %r4449, ptr %r4450
  %r4451 = load i64, ptr %r4388
  %r4452 = call ptr @bs_int_to_str(i64 %r4451)
  %r4453 = call ptr @bs_str_concat(ptr @.str_36, ptr %r4452)
  call void @bs_inc_rc(ptr %r4453)
  %r4454 = getelementptr inbounds i8, ptr %r4448, i64 24
  store ptr %r4453, ptr %r4454
  call void @bs_inc_rc(ptr @.str_14)
  %r4455 = getelementptr inbounds i8, ptr %r4448, i64 32
  store ptr @.str_14, ptr %r4455
  call void @bs_inc_rc(ptr @.str_60)
  %r4456 = getelementptr inbounds i8, ptr %r4448, i64 40
  store ptr @.str_60, ptr %r4456
  %r4457 = load ptr, ptr %r2363
  %r4458 = icmp ne ptr %r4457, %r4448
  br i1 %r4458, label %arc_d_739, label %arc_s_740
arc_d_739:
  call void @bs_dec_rc(ptr %r4457)
  br label %arc_s_740
arc_s_740:
  %r4459 = load ptr, ptr %r2261
  %r4460 = icmp ne ptr %r4459, %r4448
  br i1 %r4460, label %arc_d_741, label %arc_s_742
arc_d_741:
  call void @bs_dec_rc(ptr %r4459)
  br label %arc_s_742
arc_s_742:
  %r4461 = load ptr, ptr %r5
  %r4462 = icmp ne ptr %r4461, %r4448
  br i1 %r4462, label %arc_d_743, label %arc_s_744
arc_d_743:
  call void @bs_dec_rc(ptr %r4461)
  br label %arc_s_744
arc_s_744:
  ret ptr %r4448
if_e_737:
  br label %if_x_738
if_x_738:
  %r4463 = load i64, ptr %r4363
  %r4464 = inttoptr i64 %r4463 to ptr
  %r4465 = load ptr, ptr %r17
  %r4466 = call i8 @bs_str_eq(ptr %r4465, ptr @.str_290)
  %r4467 = icmp ne i8 %r4466, 0
  store i64 0, ptr %r4468
  br i1 %r4467, label %if_t_745, label %if_e_746
if_t_745:
  %r4469 = load ptr, ptr %r5
  %r4470 = load ptr, ptr %r3
  %r4471 = getelementptr inbounds i8, ptr %r4470, i64 24
  %r4472 = load ptr, ptr %r4471
  %r4473 = getelementptr inbounds i64, ptr %r4472, i64 0
  %r4474 = load i64, ptr %r4473
  %r4475 = inttoptr i64 %r4474 to ptr
  %r4476 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r4469, ptr %r4475)
  store ptr %r4476, ptr %r4477
  %r4478 = load ptr, ptr %r4477
  %r4479 = getelementptr inbounds i8, ptr %r4478, i64 16
  %r4480 = load ptr, ptr %r4479
  %r4481 = load ptr, ptr %r4477
  %r4482 = getelementptr inbounds i8, ptr %r4481, i64 24
  %r4483 = load ptr, ptr %r4482
  %r4484 = load ptr, ptr %r4477
  %r4485 = getelementptr inbounds i8, ptr %r4484, i64 32
  %r4486 = load ptr, ptr %r4485
  %r4487 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r4480, ptr %r4483, ptr %r4486, ptr @.str_37)
  store ptr %r4487, ptr %r4488
  %r4489 = load ptr, ptr %r4488
  %r4490 = getelementptr inbounds i8, ptr %r4489, i64 16
  %r4491 = load ptr, ptr %r4490
  %r4492 = getelementptr inbounds i8, ptr %r4491, i64 16
  %r4493 = load i64, ptr %r4492
  %r4494 = add i64 %r4493, 1
  store i64 %r4494, ptr %r4495
  %r4496 = load ptr, ptr %r4488
  %r4497 = getelementptr inbounds i8, ptr %r4496, i64 16
  %r4498 = load ptr, ptr %r4497
  %r4499 = getelementptr inbounds i8, ptr %r4498, i64 16
  %r4500 = load i64, ptr %r4499
  %r4501 = add i64 %r4500, 2
  store i64 %r4501, ptr %r4502
  %r4503 = load ptr, ptr %r4488
  %r4504 = getelementptr inbounds i8, ptr %r4503, i64 16
  %r4505 = load ptr, ptr %r4504
  %r4506 = getelementptr inbounds i8, ptr %r4505, i64 16
  %r4507 = load i64, ptr %r4506
  %r4508 = add i64 %r4507, 3
  store i64 %r4508, ptr %r4509
  %r4510 = load ptr, ptr %r4488
  %r4511 = getelementptr inbounds i8, ptr %r4510, i64 16
  %r4512 = load ptr, ptr %r4511
  %r4513 = getelementptr inbounds i8, ptr %r4512, i64 16
  %r4514 = load i64, ptr %r4513
  %r4515 = add i64 %r4514, 4
  store i64 %r4515, ptr %r4516
  %r4517 = load ptr, ptr %r4488
  %r4518 = getelementptr inbounds i8, ptr %r4517, i64 16
  %r4519 = load ptr, ptr %r4518
  %r4520 = call ptr @bs_record_reuse(ptr %r4519, i64 21)
  %r4521 = load i64, ptr %r4516
  %r4522 = getelementptr inbounds i8, ptr %r4520, i64 16
  store i64 %r4521, ptr %r4522
  call void @bs_inc_rc(ptr %r4520)
  store ptr %r4520, ptr %r5
  %r4523 = load ptr, ptr %r5
  %r4524 = load i64, ptr %r4495
  %r4525 = call ptr @bs_int_to_str(i64 %r4524)
  %r4526 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4525)
  %r4527 = call ptr @bs_str_concat(ptr %r4526, ptr @.str_284)
  %r4528 = load ptr, ptr %r4488
  %r4529 = getelementptr inbounds i8, ptr %r4528, i64 24
  %r4530 = load ptr, ptr %r4529
  %r4531 = call ptr @bs_str_concat(ptr %r4527, ptr %r4530)
  %r4532 = call ptr @bs_str_concat(ptr %r4531, ptr @.str_266)
  %r4533 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4523, ptr %r4532)
  store ptr %r4533, ptr %r5
  %r4534 = load ptr, ptr %r5
  %r4535 = load i64, ptr %r4502
  %r4536 = call ptr @bs_int_to_str(i64 %r4535)
  %r4537 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4536)
  %r4538 = call ptr @bs_str_concat(ptr %r4537, ptr @.str_18)
  %r4539 = load ptr, ptr %r2363
  %r4540 = getelementptr inbounds i8, ptr %r4539, i64 24
  %r4541 = load ptr, ptr %r4540
  %r4542 = call ptr @bs_str_concat(ptr %r4538, ptr %r4541)
  %r4543 = call ptr @bs_str_concat(ptr %r4542, ptr @.str_35)
  %r4544 = load i64, ptr %r4495
  %r4545 = call ptr @bs_int_to_str(i64 %r4544)
  %r4546 = call ptr @bs_str_concat(ptr %r4543, ptr %r4545)
  %r4547 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4534, ptr %r4546)
  store ptr %r4547, ptr %r5
  %r4548 = load ptr, ptr %r5
  %r4549 = load i64, ptr %r4509
  %r4550 = call ptr @bs_int_to_str(i64 %r4549)
  %r4551 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4550)
  %r4552 = call ptr @bs_str_concat(ptr %r4551, ptr @.str_285)
  %r4553 = load i64, ptr %r4502
  %r4554 = call ptr @bs_int_to_str(i64 %r4553)
  %r4555 = call ptr @bs_str_concat(ptr %r4552, ptr %r4554)
  %r4556 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4548, ptr %r4555)
  store ptr %r4556, ptr %r5
  %r4557 = load ptr, ptr %r5
  %r4558 = load i64, ptr %r4516
  %r4559 = call ptr @bs_int_to_str(i64 %r4558)
  %r4560 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4559)
  %r4561 = call ptr @bs_str_concat(ptr %r4560, ptr @.str_286)
  %r4562 = load i64, ptr %r4509
  %r4563 = call ptr @bs_int_to_str(i64 %r4562)
  %r4564 = call ptr @bs_str_concat(ptr %r4561, ptr %r4563)
  %r4565 = call ptr @bs_str_concat(ptr %r4564, ptr @.str_22)
  %r4566 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4557, ptr %r4565)
  store ptr %r4566, ptr %r5
  %r4567 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r4568 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r4568)
  %r4569 = getelementptr inbounds i8, ptr %r4567, i64 16
  store ptr %r4568, ptr %r4569
  %r4570 = load i64, ptr %r4516
  %r4571 = call ptr @bs_int_to_str(i64 %r4570)
  %r4572 = call ptr @bs_str_concat(ptr @.str_36, ptr %r4571)
  call void @bs_inc_rc(ptr %r4572)
  %r4573 = getelementptr inbounds i8, ptr %r4567, i64 24
  store ptr %r4572, ptr %r4573
  call void @bs_inc_rc(ptr @.str_37)
  %r4574 = getelementptr inbounds i8, ptr %r4567, i64 32
  store ptr @.str_37, ptr %r4574
  call void @bs_inc_rc(ptr @.str_57)
  %r4575 = getelementptr inbounds i8, ptr %r4567, i64 40
  store ptr @.str_57, ptr %r4575
  %r4576 = load ptr, ptr %r4488
  %r4577 = icmp ne ptr %r4576, %r4567
  br i1 %r4577, label %arc_d_748, label %arc_s_749
arc_d_748:
  call void @bs_dec_rc(ptr %r4576)
  br label %arc_s_749
arc_s_749:
  %r4578 = load ptr, ptr %r4477
  %r4579 = icmp ne ptr %r4578, %r4567
  br i1 %r4579, label %arc_d_750, label %arc_s_751
arc_d_750:
  call void @bs_dec_rc(ptr %r4578)
  br label %arc_s_751
arc_s_751:
  %r4580 = load ptr, ptr %r2363
  %r4581 = icmp ne ptr %r4580, %r4567
  br i1 %r4581, label %arc_d_752, label %arc_s_753
arc_d_752:
  call void @bs_dec_rc(ptr %r4580)
  br label %arc_s_753
arc_s_753:
  %r4582 = load ptr, ptr %r2261
  %r4583 = icmp ne ptr %r4582, %r4567
  br i1 %r4583, label %arc_d_754, label %arc_s_755
arc_d_754:
  call void @bs_dec_rc(ptr %r4582)
  br label %arc_s_755
arc_s_755:
  %r4584 = load ptr, ptr %r5
  %r4585 = icmp ne ptr %r4584, %r4567
  br i1 %r4585, label %arc_d_756, label %arc_s_757
arc_d_756:
  call void @bs_dec_rc(ptr %r4584)
  br label %arc_s_757
arc_s_757:
  ret ptr %r4567
if_e_746:
  br label %if_x_747
if_x_747:
  %r4586 = load i64, ptr %r4468
  %r4587 = inttoptr i64 %r4586 to ptr
  %r4593 = load ptr, ptr %r17
  %r4594 = call i8 @bs_str_eq(ptr %r4593, ptr @.str_291)
  %r4595 = icmp ne i8 %r4594, 0
  store i1 %r4595, ptr %r4592
  br i1 %r4595, label %sc_end_759, label %sc_rhs_758
sc_rhs_758:
  %r4596 = load ptr, ptr %r17
  %r4597 = call i8 @bs_str_eq(ptr %r4596, ptr @.str_292)
  %r4598 = icmp ne i8 %r4597, 0
  store i1 %r4598, ptr %r4592
  br label %sc_end_759
sc_end_759:
  %r4599 = load i1, ptr %r4592
  store i1 %r4599, ptr %r4591
  br i1 %r4599, label %sc_end_761, label %sc_rhs_760
sc_rhs_760:
  %r4600 = load ptr, ptr %r17
  %r4601 = call i8 @bs_str_eq(ptr %r4600, ptr @.str_293)
  %r4602 = icmp ne i8 %r4601, 0
  store i1 %r4602, ptr %r4591
  br label %sc_end_761
sc_end_761:
  %r4603 = load i1, ptr %r4591
  store i1 %r4603, ptr %r4590
  br i1 %r4603, label %sc_end_763, label %sc_rhs_762
sc_rhs_762:
  %r4604 = load ptr, ptr %r17
  %r4605 = call i8 @bs_str_eq(ptr %r4604, ptr @.str_294)
  %r4606 = icmp ne i8 %r4605, 0
  store i1 %r4606, ptr %r4590
  br label %sc_end_763
sc_end_763:
  %r4607 = load i1, ptr %r4590
  store i1 %r4607, ptr %r4589
  br i1 %r4607, label %sc_end_765, label %sc_rhs_764
sc_rhs_764:
  %r4608 = load ptr, ptr %r17
  %r4609 = call i8 @bs_str_eq(ptr %r4608, ptr @.str_253)
  %r4610 = icmp ne i8 %r4609, 0
  store i1 %r4610, ptr %r4589
  br label %sc_end_765
sc_end_765:
  %r4611 = load i1, ptr %r4589
  store i1 %r4611, ptr %r4588
  br i1 %r4611, label %sc_end_767, label %sc_rhs_766
sc_rhs_766:
  %r4612 = load ptr, ptr %r17
  %r4613 = call i8 @bs_str_eq(ptr %r4612, ptr @.str_264)
  %r4614 = icmp ne i8 %r4613, 0
  store i1 %r4614, ptr %r4588
  br label %sc_end_767
sc_end_767:
  %r4615 = load i1, ptr %r4588
  store i64 0, ptr %r4616
  br i1 %r4615, label %if_t_768, label %if_e_769
if_t_768:
  %r4617 = load ptr, ptr %r17
  store i64 0, ptr %r4618
  %r4619 = call i8 @bs_str_eq(ptr %r4617, ptr @.str_291)
  %r4620 = icmp ne i8 %r4619, 0
  br i1 %r4620, label %m_arm_772, label %m_next_773
m_arm_772:
  %r4621 = ptrtoint ptr @.str_295 to i64
  store i64 %r4621, ptr %r4618
  br label %m_end_771
m_next_773:
  %r4622 = call i8 @bs_str_eq(ptr %r4617, ptr @.str_292)
  %r4623 = icmp ne i8 %r4622, 0
  br i1 %r4623, label %m_arm_774, label %m_next_775
m_arm_774:
  %r4624 = ptrtoint ptr @.str_296 to i64
  store i64 %r4624, ptr %r4618
  br label %m_end_771
m_next_775:
  %r4625 = call i8 @bs_str_eq(ptr %r4617, ptr @.str_293)
  %r4626 = icmp ne i8 %r4625, 0
  br i1 %r4626, label %m_arm_776, label %m_next_777
m_arm_776:
  %r4627 = ptrtoint ptr @.str_297 to i64
  store i64 %r4627, ptr %r4618
  br label %m_end_771
m_next_777:
  %r4628 = call i8 @bs_str_eq(ptr %r4617, ptr @.str_294)
  %r4629 = icmp ne i8 %r4628, 0
  br i1 %r4629, label %m_arm_778, label %m_next_779
m_arm_778:
  %r4630 = ptrtoint ptr @.str_298 to i64
  store i64 %r4630, ptr %r4618
  br label %m_end_771
m_next_779:
  %r4631 = call i8 @bs_str_eq(ptr %r4617, ptr @.str_253)
  %r4632 = icmp ne i8 %r4631, 0
  br i1 %r4632, label %m_arm_780, label %m_next_781
m_arm_780:
  %r4633 = ptrtoint ptr @.str_299 to i64
  store i64 %r4633, ptr %r4618
  br label %m_end_771
m_next_781:
  %r4634 = ptrtoint ptr @.str_300 to i64
  store i64 %r4634, ptr %r4618
  br label %m_end_771
m_end_771:
  %r4635 = load i64, ptr %r4618
  %r4636 = inttoptr i64 %r4635 to ptr
  store ptr %r4636, ptr %r4637
  call void @bs_inc_rc(ptr %r4636)
  %r4638 = load ptr, ptr %r17
  store i64 0, ptr %r4639
  %r4640 = call i8 @bs_str_eq(ptr %r4638, ptr @.str_294)
  %r4641 = icmp ne i8 %r4640, 0
  br i1 %r4641, label %m_arm_783, label %m_next_784
m_arm_783:
  %r4642 = ptrtoint ptr @.str_118 to i64
  store i64 %r4642, ptr %r4639
  br label %m_end_782
m_next_784:
  %r4643 = call i8 @bs_str_eq(ptr %r4638, ptr @.str_264)
  %r4644 = icmp ne i8 %r4643, 0
  br i1 %r4644, label %m_arm_785, label %m_next_786
m_arm_785:
  %r4645 = ptrtoint ptr @.str_118 to i64
  store i64 %r4645, ptr %r4639
  br label %m_end_782
m_next_786:
  %r4646 = call i8 @bs_str_eq(ptr %r4638, ptr @.str_253)
  %r4647 = icmp ne i8 %r4646, 0
  br i1 %r4647, label %m_arm_787, label %m_next_788
m_arm_787:
  %r4648 = ptrtoint ptr @.str_196 to i64
  store i64 %r4648, ptr %r4639
  br label %m_end_782
m_next_788:
  %r4649 = ptrtoint ptr @.str_60 to i64
  store i64 %r4649, ptr %r4639
  br label %m_end_782
m_end_782:
  %r4650 = load i64, ptr %r4639
  %r4651 = inttoptr i64 %r4650 to ptr
  store ptr %r4651, ptr %r4652
  call void @bs_inc_rc(ptr %r4651)
  %r4653 = load ptr, ptr %r5
  %r4654 = getelementptr inbounds i8, ptr %r4653, i64 16
  %r4655 = load i64, ptr %r4654
  %r4656 = add i64 %r4655, 1
  store i64 %r4656, ptr %r4657
  %r4658 = load ptr, ptr %r5
  %r4659 = call ptr @bs_record_reuse(ptr %r4658, i64 21)
  %r4660 = load i64, ptr %r4657
  %r4661 = getelementptr inbounds i8, ptr %r4659, i64 16
  store i64 %r4660, ptr %r4661
  %r4662 = load i64, ptr %r4657
  %r4663 = call ptr @bs_int_to_str(i64 %r4662)
  %r4664 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4663)
  %r4665 = call ptr @bs_str_concat(ptr %r4664, ptr @.str_145)
  %r4666 = load ptr, ptr %r4637
  %r4667 = call ptr @bs_str_concat(ptr %r4665, ptr %r4666)
  %r4668 = call ptr @bs_str_concat(ptr %r4667, ptr @.str_129)
  %r4669 = load ptr, ptr %r2363
  %r4670 = getelementptr inbounds i8, ptr %r4669, i64 24
  %r4671 = load ptr, ptr %r4670
  %r4672 = call ptr @bs_str_concat(ptr %r4668, ptr %r4671)
  %r4673 = call ptr @bs_str_concat(ptr %r4672, ptr @.str_12)
  %r4674 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4659, ptr %r4673)
  store ptr %r4674, ptr %r5
  %r4675 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r4676 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r4676)
  %r4677 = getelementptr inbounds i8, ptr %r4675, i64 16
  store ptr %r4676, ptr %r4677
  %r4678 = load i64, ptr %r4657
  %r4679 = call ptr @bs_int_to_str(i64 %r4678)
  %r4680 = call ptr @bs_str_concat(ptr @.str_36, ptr %r4679)
  call void @bs_inc_rc(ptr %r4680)
  %r4681 = getelementptr inbounds i8, ptr %r4675, i64 24
  store ptr %r4680, ptr %r4681
  call void @bs_inc_rc(ptr @.str_14)
  %r4682 = getelementptr inbounds i8, ptr %r4675, i64 32
  store ptr @.str_14, ptr %r4682
  %r4683 = load ptr, ptr %r4652
  call void @bs_inc_rc(ptr %r4683)
  %r4684 = getelementptr inbounds i8, ptr %r4675, i64 40
  store ptr %r4683, ptr %r4684
  %r4685 = load ptr, ptr %r4652
  %r4686 = icmp ne ptr %r4685, %r4675
  br i1 %r4686, label %arc_d_789, label %arc_s_790
arc_d_789:
  call void @bs_dec_rc(ptr %r4685)
  br label %arc_s_790
arc_s_790:
  %r4687 = load ptr, ptr %r4637
  %r4688 = icmp ne ptr %r4687, %r4675
  br i1 %r4688, label %arc_d_791, label %arc_s_792
arc_d_791:
  call void @bs_dec_rc(ptr %r4687)
  br label %arc_s_792
arc_s_792:
  %r4689 = load ptr, ptr %r2363
  %r4690 = icmp ne ptr %r4689, %r4675
  br i1 %r4690, label %arc_d_793, label %arc_s_794
arc_d_793:
  call void @bs_dec_rc(ptr %r4689)
  br label %arc_s_794
arc_s_794:
  %r4691 = load ptr, ptr %r2261
  %r4692 = icmp ne ptr %r4691, %r4675
  br i1 %r4692, label %arc_d_795, label %arc_s_796
arc_d_795:
  call void @bs_dec_rc(ptr %r4691)
  br label %arc_s_796
arc_s_796:
  %r4693 = load ptr, ptr %r5
  %r4694 = icmp ne ptr %r4693, %r4675
  br i1 %r4694, label %arc_d_797, label %arc_s_798
arc_d_797:
  call void @bs_dec_rc(ptr %r4693)
  br label %arc_s_798
arc_s_798:
  ret ptr %r4675
if_e_769:
  br label %if_x_770
if_x_770:
  %r4695 = load i64, ptr %r4616
  %r4696 = inttoptr i64 %r4695 to ptr
  %r4700 = load ptr, ptr %r17
  %r4701 = call i8 @bs_str_eq(ptr %r4700, ptr @.str_301)
  %r4702 = icmp ne i8 %r4701, 0
  store i1 %r4702, ptr %r4699
  br i1 %r4702, label %sc_end_800, label %sc_rhs_799
sc_rhs_799:
  %r4703 = load ptr, ptr %r17
  %r4704 = call i8 @bs_str_eq(ptr %r4703, ptr @.str_302)
  %r4705 = icmp ne i8 %r4704, 0
  store i1 %r4705, ptr %r4699
  br label %sc_end_800
sc_end_800:
  %r4706 = load i1, ptr %r4699
  store i1 %r4706, ptr %r4698
  br i1 %r4706, label %sc_end_802, label %sc_rhs_801
sc_rhs_801:
  %r4707 = load ptr, ptr %r17
  %r4708 = call i8 @bs_str_eq(ptr %r4707, ptr @.str_303)
  %r4709 = icmp ne i8 %r4708, 0
  store i1 %r4709, ptr %r4698
  br label %sc_end_802
sc_end_802:
  %r4710 = load i1, ptr %r4698
  store i1 %r4710, ptr %r4697
  br i1 %r4710, label %sc_end_804, label %sc_rhs_803
sc_rhs_803:
  %r4711 = load ptr, ptr %r17
  %r4712 = call i8 @bs_str_eq(ptr %r4711, ptr @.str_261)
  %r4713 = icmp ne i8 %r4712, 0
  store i1 %r4713, ptr %r4697
  br label %sc_end_804
sc_end_804:
  %r4714 = load i1, ptr %r4697
  store i64 0, ptr %r4715
  br i1 %r4714, label %if_t_805, label %if_e_806
if_t_805:
  %r4716 = load ptr, ptr %r5
  %r4717 = load ptr, ptr %r3
  %r4718 = getelementptr inbounds i8, ptr %r4717, i64 24
  %r4719 = load ptr, ptr %r4718
  %r4720 = getelementptr inbounds i64, ptr %r4719, i64 0
  %r4721 = load i64, ptr %r4720
  %r4722 = inttoptr i64 %r4721 to ptr
  %r4723 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r4716, ptr %r4722)
  store ptr %r4723, ptr %r4724
  %r4725 = load ptr, ptr %r4724
  %r4726 = getelementptr inbounds i8, ptr %r4725, i64 16
  %r4727 = load ptr, ptr %r4726
  %r4728 = load ptr, ptr %r4724
  %r4729 = getelementptr inbounds i8, ptr %r4728, i64 24
  %r4730 = load ptr, ptr %r4729
  %r4731 = load ptr, ptr %r4724
  %r4732 = getelementptr inbounds i8, ptr %r4731, i64 32
  %r4733 = load ptr, ptr %r4732
  %r4734 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r4727, ptr %r4730, ptr %r4733, ptr @.str_14)
  store ptr %r4734, ptr %r4735
  %r4736 = load ptr, ptr %r17
  store i64 0, ptr %r4737
  %r4738 = call i8 @bs_str_eq(ptr %r4736, ptr @.str_301)
  %r4739 = icmp ne i8 %r4738, 0
  br i1 %r4739, label %m_arm_809, label %m_next_810
m_arm_809:
  %r4740 = ptrtoint ptr @.str_304 to i64
  store i64 %r4740, ptr %r4737
  br label %m_end_808
m_next_810:
  %r4741 = call i8 @bs_str_eq(ptr %r4736, ptr @.str_302)
  %r4742 = icmp ne i8 %r4741, 0
  br i1 %r4742, label %m_arm_811, label %m_next_812
m_arm_811:
  %r4743 = ptrtoint ptr @.str_305 to i64
  store i64 %r4743, ptr %r4737
  br label %m_end_808
m_next_812:
  %r4744 = call i8 @bs_str_eq(ptr %r4736, ptr @.str_303)
  %r4745 = icmp ne i8 %r4744, 0
  br i1 %r4745, label %m_arm_813, label %m_next_814
m_arm_813:
  %r4746 = ptrtoint ptr @.str_306 to i64
  store i64 %r4746, ptr %r4737
  br label %m_end_808
m_next_814:
  %r4747 = ptrtoint ptr @.str_307 to i64
  store i64 %r4747, ptr %r4737
  br label %m_end_808
m_end_808:
  %r4748 = load i64, ptr %r4737
  %r4749 = inttoptr i64 %r4748 to ptr
  store ptr %r4749, ptr %r4750
  call void @bs_inc_rc(ptr %r4749)
  %r4751 = load ptr, ptr %r4735
  %r4752 = getelementptr inbounds i8, ptr %r4751, i64 16
  %r4753 = load ptr, ptr %r4752
  %r4754 = getelementptr inbounds i8, ptr %r4753, i64 16
  %r4755 = load i64, ptr %r4754
  %r4756 = add i64 %r4755, 1
  store i64 %r4756, ptr %r4757
  %r4758 = load ptr, ptr %r4735
  %r4759 = getelementptr inbounds i8, ptr %r4758, i64 16
  %r4760 = load ptr, ptr %r4759
  %r4761 = getelementptr inbounds i8, ptr %r4760, i64 16
  %r4762 = load i64, ptr %r4761
  %r4763 = add i64 %r4762, 2
  store i64 %r4763, ptr %r4764
  %r4765 = load ptr, ptr %r4735
  %r4766 = getelementptr inbounds i8, ptr %r4765, i64 16
  %r4767 = load ptr, ptr %r4766
  %r4768 = call ptr @bs_record_reuse(ptr %r4767, i64 21)
  %r4769 = load i64, ptr %r4764
  %r4770 = getelementptr inbounds i8, ptr %r4768, i64 16
  store i64 %r4769, ptr %r4770
  call void @bs_inc_rc(ptr %r4768)
  store ptr %r4768, ptr %r5
  %r4771 = load ptr, ptr %r5
  %r4772 = load i64, ptr %r4757
  %r4773 = call ptr @bs_int_to_str(i64 %r4772)
  %r4774 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4773)
  %r4775 = call ptr @bs_str_concat(ptr %r4774, ptr @.str_128)
  %r4776 = load ptr, ptr %r4750
  %r4777 = call ptr @bs_str_concat(ptr %r4775, ptr %r4776)
  %r4778 = call ptr @bs_str_concat(ptr %r4777, ptr @.str_129)
  %r4779 = load ptr, ptr %r2363
  %r4780 = getelementptr inbounds i8, ptr %r4779, i64 24
  %r4781 = load ptr, ptr %r4780
  %r4782 = call ptr @bs_str_concat(ptr %r4778, ptr %r4781)
  %r4783 = call ptr @bs_str_concat(ptr %r4782, ptr @.str_84)
  %r4784 = load ptr, ptr %r4735
  %r4785 = getelementptr inbounds i8, ptr %r4784, i64 24
  %r4786 = load ptr, ptr %r4785
  %r4787 = call ptr @bs_str_concat(ptr %r4783, ptr %r4786)
  %r4788 = call ptr @bs_str_concat(ptr %r4787, ptr @.str_12)
  %r4789 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4771, ptr %r4788)
  store ptr %r4789, ptr %r5
  %r4790 = load ptr, ptr %r5
  %r4791 = load i64, ptr %r4764
  %r4792 = call ptr @bs_int_to_str(i64 %r4791)
  %r4793 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4792)
  %r4794 = call ptr @bs_str_concat(ptr %r4793, ptr @.str_130)
  %r4795 = load i64, ptr %r4757
  %r4796 = call ptr @bs_int_to_str(i64 %r4795)
  %r4797 = call ptr @bs_str_concat(ptr %r4794, ptr %r4796)
  %r4798 = call ptr @bs_str_concat(ptr %r4797, ptr @.str_73)
  %r4799 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4790, ptr %r4798)
  store ptr %r4799, ptr %r5
  %r4800 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r4801 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r4801)
  %r4802 = getelementptr inbounds i8, ptr %r4800, i64 16
  store ptr %r4801, ptr %r4802
  %r4803 = load i64, ptr %r4764
  %r4804 = call ptr @bs_int_to_str(i64 %r4803)
  %r4805 = call ptr @bs_str_concat(ptr @.str_36, ptr %r4804)
  call void @bs_inc_rc(ptr %r4805)
  %r4806 = getelementptr inbounds i8, ptr %r4800, i64 24
  store ptr %r4805, ptr %r4806
  call void @bs_inc_rc(ptr @.str_48)
  %r4807 = getelementptr inbounds i8, ptr %r4800, i64 32
  store ptr @.str_48, ptr %r4807
  call void @bs_inc_rc(ptr @.str_74)
  %r4808 = getelementptr inbounds i8, ptr %r4800, i64 40
  store ptr @.str_74, ptr %r4808
  %r4809 = load ptr, ptr %r4750
  %r4810 = icmp ne ptr %r4809, %r4800
  br i1 %r4810, label %arc_d_815, label %arc_s_816
arc_d_815:
  call void @bs_dec_rc(ptr %r4809)
  br label %arc_s_816
arc_s_816:
  %r4811 = load ptr, ptr %r4735
  %r4812 = icmp ne ptr %r4811, %r4800
  br i1 %r4812, label %arc_d_817, label %arc_s_818
arc_d_817:
  call void @bs_dec_rc(ptr %r4811)
  br label %arc_s_818
arc_s_818:
  %r4813 = load ptr, ptr %r4724
  %r4814 = icmp ne ptr %r4813, %r4800
  br i1 %r4814, label %arc_d_819, label %arc_s_820
arc_d_819:
  call void @bs_dec_rc(ptr %r4813)
  br label %arc_s_820
arc_s_820:
  %r4815 = load ptr, ptr %r2363
  %r4816 = icmp ne ptr %r4815, %r4800
  br i1 %r4816, label %arc_d_821, label %arc_s_822
arc_d_821:
  call void @bs_dec_rc(ptr %r4815)
  br label %arc_s_822
arc_s_822:
  %r4817 = load ptr, ptr %r2261
  %r4818 = icmp ne ptr %r4817, %r4800
  br i1 %r4818, label %arc_d_823, label %arc_s_824
arc_d_823:
  call void @bs_dec_rc(ptr %r4817)
  br label %arc_s_824
arc_s_824:
  %r4819 = load ptr, ptr %r5
  %r4820 = icmp ne ptr %r4819, %r4800
  br i1 %r4820, label %arc_d_825, label %arc_s_826
arc_d_825:
  call void @bs_dec_rc(ptr %r4819)
  br label %arc_s_826
arc_s_826:
  ret ptr %r4800
if_e_806:
  br label %if_x_807
if_x_807:
  %r4821 = load i64, ptr %r4715
  %r4822 = inttoptr i64 %r4821 to ptr
  %r4825 = load ptr, ptr %r17
  %r4826 = call i8 @bs_str_eq(ptr %r4825, ptr @.str_308)
  %r4827 = icmp ne i8 %r4826, 0
  store i1 %r4827, ptr %r4824
  br i1 %r4827, label %sc_end_828, label %sc_rhs_827
sc_rhs_827:
  %r4828 = load ptr, ptr %r17
  %r4829 = call i8 @bs_str_eq(ptr %r4828, ptr @.str_309)
  %r4830 = icmp ne i8 %r4829, 0
  store i1 %r4830, ptr %r4824
  br label %sc_end_828
sc_end_828:
  %r4831 = load i1, ptr %r4824
  store i1 %r4831, ptr %r4823
  br i1 %r4831, label %sc_end_830, label %sc_rhs_829
sc_rhs_829:
  %r4832 = load ptr, ptr %r17
  %r4833 = call i8 @bs_str_eq(ptr %r4832, ptr @.str_173)
  %r4834 = icmp ne i8 %r4833, 0
  store i1 %r4834, ptr %r4823
  br label %sc_end_830
sc_end_830:
  %r4835 = load i1, ptr %r4823
  store i64 0, ptr %r4836
  br i1 %r4835, label %if_t_831, label %if_e_832
if_t_831:
  %r4837 = load ptr, ptr %r5
  %r4838 = load ptr, ptr %r3
  %r4839 = getelementptr inbounds i8, ptr %r4838, i64 24
  %r4840 = load ptr, ptr %r4839
  %r4841 = getelementptr inbounds i64, ptr %r4840, i64 0
  %r4842 = load i64, ptr %r4841
  %r4843 = inttoptr i64 %r4842 to ptr
  %r4844 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r4837, ptr %r4843)
  store ptr %r4844, ptr %r4845
  %r4846 = load ptr, ptr %r4845
  %r4847 = getelementptr inbounds i8, ptr %r4846, i64 16
  %r4848 = load ptr, ptr %r4847
  %r4849 = load ptr, ptr %r4845
  %r4850 = getelementptr inbounds i8, ptr %r4849, i64 24
  %r4851 = load ptr, ptr %r4850
  %r4852 = load ptr, ptr %r4845
  %r4853 = getelementptr inbounds i8, ptr %r4852, i64 32
  %r4854 = load ptr, ptr %r4853
  %r4855 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r4848, ptr %r4851, ptr %r4854, ptr @.str_14)
  store ptr %r4855, ptr %r4856
  %r4857 = load ptr, ptr %r17
  store i64 0, ptr %r4858
  %r4859 = call i8 @bs_str_eq(ptr %r4857, ptr @.str_308)
  %r4860 = icmp ne i8 %r4859, 0
  br i1 %r4860, label %m_arm_835, label %m_next_836
m_arm_835:
  %r4861 = ptrtoint ptr @.str_310 to i64
  store i64 %r4861, ptr %r4858
  br label %m_end_834
m_next_836:
  %r4862 = call i8 @bs_str_eq(ptr %r4857, ptr @.str_309)
  %r4863 = icmp ne i8 %r4862, 0
  br i1 %r4863, label %m_arm_837, label %m_next_838
m_arm_837:
  %r4864 = ptrtoint ptr @.str_311 to i64
  store i64 %r4864, ptr %r4858
  br label %m_end_834
m_next_838:
  %r4865 = ptrtoint ptr @.str_312 to i64
  store i64 %r4865, ptr %r4858
  br label %m_end_834
m_end_834:
  %r4866 = load i64, ptr %r4858
  %r4867 = inttoptr i64 %r4866 to ptr
  store ptr %r4867, ptr %r4868
  call void @bs_inc_rc(ptr %r4867)
  %r4869 = load ptr, ptr %r17
  %r4870 = call i8 @bs_str_eq(ptr %r4869, ptr @.str_308)
  %r4871 = icmp ne i8 %r4870, 0
  store i64 0, ptr %r4872
  br i1 %r4871, label %if_t_839, label %if_e_840
if_t_839:
  %r4873 = ptrtoint ptr @.str_118 to i64
  store i64 %r4873, ptr %r4872
  br label %if_x_841
if_e_840:
  %r4874 = load ptr, ptr %r17
  %r4875 = call i8 @bs_str_eq(ptr %r4874, ptr @.str_309)
  %r4876 = icmp ne i8 %r4875, 0
  store i64 0, ptr %r4877
  br i1 %r4876, label %if_t_842, label %if_e_843
if_t_842:
  %r4878 = ptrtoint ptr @.str_60 to i64
  store i64 %r4878, ptr %r4877
  br label %if_x_844
if_e_843:
  %r4879 = load ptr, ptr %r2261
  %r4880 = getelementptr inbounds i8, ptr %r4879, i64 40
  %r4881 = load ptr, ptr %r4880
  %r4882 = call ptr @bs_fn_core_llvm_ir_bs_map_val_ty(ptr %r4881)
  store ptr %r4882, ptr %r4883
  %r4884 = load ptr, ptr %r4883
  %r4885 = call ptr @bs_str_concat(ptr @.str_61, ptr %r4884)
  %r4886 = call ptr @bs_str_concat(ptr %r4885, ptr @.str_56)
  %r4887 = load ptr, ptr %r4883
  %r4888 = icmp ne ptr %r4887, %r4886
  br i1 %r4888, label %arc_d_845, label %arc_s_846
arc_d_845:
  call void @bs_dec_rc(ptr %r4887)
  br label %arc_s_846
arc_s_846:
  %r4889 = ptrtoint ptr %r4886 to i64
  store i64 %r4889, ptr %r4877
  br label %if_x_844
if_x_844:
  %r4890 = load i64, ptr %r4877
  %r4891 = inttoptr i64 %r4890 to ptr
  %r4892 = ptrtoint ptr %r4891 to i64
  store i64 %r4892, ptr %r4872
  br label %if_x_841
if_x_841:
  %r4893 = load i64, ptr %r4872
  %r4894 = inttoptr i64 %r4893 to ptr
  store ptr %r4894, ptr %r4895
  call void @bs_inc_rc(ptr %r4894)
  %r4896 = load ptr, ptr %r4856
  %r4897 = getelementptr inbounds i8, ptr %r4896, i64 16
  %r4898 = load ptr, ptr %r4897
  %r4899 = getelementptr inbounds i8, ptr %r4898, i64 16
  %r4900 = load i64, ptr %r4899
  %r4901 = add i64 %r4900, 1
  store i64 %r4901, ptr %r4902
  %r4903 = load ptr, ptr %r4856
  %r4904 = getelementptr inbounds i8, ptr %r4903, i64 16
  %r4905 = load ptr, ptr %r4904
  %r4906 = call ptr @bs_record_reuse(ptr %r4905, i64 21)
  %r4907 = load i64, ptr %r4902
  %r4908 = getelementptr inbounds i8, ptr %r4906, i64 16
  store i64 %r4907, ptr %r4908
  %r4909 = load i64, ptr %r4902
  %r4910 = call ptr @bs_int_to_str(i64 %r4909)
  %r4911 = call ptr @bs_str_concat(ptr @.str_1, ptr %r4910)
  %r4912 = call ptr @bs_str_concat(ptr %r4911, ptr @.str_145)
  %r4913 = load ptr, ptr %r4868
  %r4914 = call ptr @bs_str_concat(ptr %r4912, ptr %r4913)
  %r4915 = call ptr @bs_str_concat(ptr %r4914, ptr @.str_129)
  %r4916 = load ptr, ptr %r2363
  %r4917 = getelementptr inbounds i8, ptr %r4916, i64 24
  %r4918 = load ptr, ptr %r4917
  %r4919 = call ptr @bs_str_concat(ptr %r4915, ptr %r4918)
  %r4920 = call ptr @bs_str_concat(ptr %r4919, ptr @.str_84)
  %r4921 = load ptr, ptr %r4856
  %r4922 = getelementptr inbounds i8, ptr %r4921, i64 24
  %r4923 = load ptr, ptr %r4922
  %r4924 = call ptr @bs_str_concat(ptr %r4920, ptr %r4923)
  %r4925 = call ptr @bs_str_concat(ptr %r4924, ptr @.str_12)
  %r4926 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4906, ptr %r4925)
  store ptr %r4926, ptr %r5
  %r4927 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r4928 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r4928)
  %r4929 = getelementptr inbounds i8, ptr %r4927, i64 16
  store ptr %r4928, ptr %r4929
  %r4930 = load i64, ptr %r4902
  %r4931 = call ptr @bs_int_to_str(i64 %r4930)
  %r4932 = call ptr @bs_str_concat(ptr @.str_36, ptr %r4931)
  call void @bs_inc_rc(ptr %r4932)
  %r4933 = getelementptr inbounds i8, ptr %r4927, i64 24
  store ptr %r4932, ptr %r4933
  call void @bs_inc_rc(ptr @.str_14)
  %r4934 = getelementptr inbounds i8, ptr %r4927, i64 32
  store ptr @.str_14, ptr %r4934
  %r4935 = load ptr, ptr %r4895
  call void @bs_inc_rc(ptr %r4935)
  %r4936 = getelementptr inbounds i8, ptr %r4927, i64 40
  store ptr %r4935, ptr %r4936
  %r4937 = load ptr, ptr %r4895
  %r4938 = icmp ne ptr %r4937, %r4927
  br i1 %r4938, label %arc_d_847, label %arc_s_848
arc_d_847:
  call void @bs_dec_rc(ptr %r4937)
  br label %arc_s_848
arc_s_848:
  %r4939 = load ptr, ptr %r4868
  %r4940 = icmp ne ptr %r4939, %r4927
  br i1 %r4940, label %arc_d_849, label %arc_s_850
arc_d_849:
  call void @bs_dec_rc(ptr %r4939)
  br label %arc_s_850
arc_s_850:
  %r4941 = load ptr, ptr %r4856
  %r4942 = icmp ne ptr %r4941, %r4927
  br i1 %r4942, label %arc_d_851, label %arc_s_852
arc_d_851:
  call void @bs_dec_rc(ptr %r4941)
  br label %arc_s_852
arc_s_852:
  %r4943 = load ptr, ptr %r4845
  %r4944 = icmp ne ptr %r4943, %r4927
  br i1 %r4944, label %arc_d_853, label %arc_s_854
arc_d_853:
  call void @bs_dec_rc(ptr %r4943)
  br label %arc_s_854
arc_s_854:
  %r4945 = load ptr, ptr %r2363
  %r4946 = icmp ne ptr %r4945, %r4927
  br i1 %r4946, label %arc_d_855, label %arc_s_856
arc_d_855:
  call void @bs_dec_rc(ptr %r4945)
  br label %arc_s_856
arc_s_856:
  %r4947 = load ptr, ptr %r2261
  %r4948 = icmp ne ptr %r4947, %r4927
  br i1 %r4948, label %arc_d_857, label %arc_s_858
arc_d_857:
  call void @bs_dec_rc(ptr %r4947)
  br label %arc_s_858
arc_s_858:
  %r4949 = load ptr, ptr %r5
  %r4950 = icmp ne ptr %r4949, %r4927
  br i1 %r4950, label %arc_d_859, label %arc_s_860
arc_d_859:
  call void @bs_dec_rc(ptr %r4949)
  br label %arc_s_860
arc_s_860:
  ret ptr %r4927
if_e_832:
  br label %if_x_833
if_x_833:
  %r4951 = load i64, ptr %r4836
  %r4952 = inttoptr i64 %r4951 to ptr
  %r4953 = load ptr, ptr %r17
  %r4954 = call i8 @bs_str_eq(ptr %r4953, ptr @.str_276)
  %r4955 = icmp ne i8 %r4954, 0
  store i64 0, ptr %r4956
  br i1 %r4955, label %if_t_861, label %if_e_862
if_t_861:
  %r4957 = load ptr, ptr %r5
  %r4958 = load ptr, ptr %r3
  %r4959 = getelementptr inbounds i8, ptr %r4958, i64 24
  %r4960 = load ptr, ptr %r4959
  %r4961 = getelementptr inbounds i64, ptr %r4960, i64 0
  %r4962 = load i64, ptr %r4961
  %r4963 = inttoptr i64 %r4962 to ptr
  %r4964 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r4957, ptr %r4963)
  store ptr %r4964, ptr %r4965
  %r4966 = load ptr, ptr %r4965
  %r4967 = getelementptr inbounds i8, ptr %r4966, i64 16
  %r4968 = load ptr, ptr %r4967
  call void @bs_inc_rc(ptr %r4968)
  store ptr %r4968, ptr %r5
  %r4969 = load ptr, ptr %r4965
  %r4970 = getelementptr inbounds i8, ptr %r4969, i64 32
  %r4971 = load ptr, ptr %r4970
  %r4972 = call i8 @bs_str_eq(ptr %r4971, ptr @.str_14)
  %r4973 = icmp ne i8 %r4972, 0
  store i64 0, ptr %r4974
  br i1 %r4973, label %if_t_864, label %if_e_865
if_t_864:
  %r4975 = load ptr, ptr %r5
  %r4976 = load ptr, ptr %r4965
  %r4977 = getelementptr inbounds i8, ptr %r4976, i64 24
  %r4978 = load ptr, ptr %r4977
  %r4979 = call ptr @bs_str_concat(ptr @.str_45, ptr %r4978)
  %r4980 = call ptr @bs_str_concat(ptr %r4979, ptr @.str_12)
  %r4981 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r4975, ptr %r4980)
  store ptr %r4981, ptr %r5
  store i64 0, ptr %r4974
  br label %if_x_866
if_e_865:
  br label %if_x_866
if_x_866:
  %r4982 = load i64, ptr %r4974
  %r4983 = load ptr, ptr %r5
  %r4984 = load ptr, ptr %r4965
  %r4985 = getelementptr inbounds i8, ptr %r4984, i64 24
  %r4986 = load ptr, ptr %r4985
  %r4987 = load ptr, ptr %r4965
  %r4988 = getelementptr inbounds i8, ptr %r4987, i64 32
  %r4989 = load ptr, ptr %r4988
  %r4990 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r4983, ptr %r4986, ptr %r4989, ptr @.str_37)
  store ptr %r4990, ptr %r4991
  %r4992 = load ptr, ptr %r4991
  %r4993 = getelementptr inbounds i8, ptr %r4992, i64 16
  %r4994 = load ptr, ptr %r4993
  %r4995 = getelementptr inbounds i8, ptr %r4994, i64 16
  %r4996 = load i64, ptr %r4995
  %r4997 = add i64 %r4996, 1
  store i64 %r4997, ptr %r4998
  %r4999 = load ptr, ptr %r4991
  %r5000 = getelementptr inbounds i8, ptr %r4999, i64 16
  %r5001 = load ptr, ptr %r5000
  %r5002 = call ptr @bs_record_reuse(ptr %r5001, i64 21)
  %r5003 = load i64, ptr %r4998
  %r5004 = getelementptr inbounds i8, ptr %r5002, i64 16
  store i64 %r5003, ptr %r5004
  %r5005 = load i64, ptr %r4998
  %r5006 = call ptr @bs_int_to_str(i64 %r5005)
  %r5007 = call ptr @bs_str_concat(ptr @.str_1, ptr %r5006)
  %r5008 = call ptr @bs_str_concat(ptr %r5007, ptr @.str_313)
  %r5009 = load ptr, ptr %r2363
  %r5010 = getelementptr inbounds i8, ptr %r5009, i64 24
  %r5011 = load ptr, ptr %r5010
  %r5012 = call ptr @bs_str_concat(ptr %r5008, ptr %r5011)
  %r5013 = call ptr @bs_str_concat(ptr %r5012, ptr @.str_47)
  %r5014 = load ptr, ptr %r4991
  %r5015 = getelementptr inbounds i8, ptr %r5014, i64 24
  %r5016 = load ptr, ptr %r5015
  %r5017 = call ptr @bs_str_concat(ptr %r5013, ptr %r5016)
  %r5018 = call ptr @bs_str_concat(ptr %r5017, ptr @.str_12)
  %r5019 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r5002, ptr %r5018)
  store ptr %r5019, ptr %r5
  %r5020 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r5021 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r5021)
  %r5022 = getelementptr inbounds i8, ptr %r5020, i64 16
  store ptr %r5021, ptr %r5022
  %r5023 = load i64, ptr %r4998
  %r5024 = call ptr @bs_int_to_str(i64 %r5023)
  %r5025 = call ptr @bs_str_concat(ptr @.str_36, ptr %r5024)
  call void @bs_inc_rc(ptr %r5025)
  %r5026 = getelementptr inbounds i8, ptr %r5020, i64 24
  store ptr %r5025, ptr %r5026
  call void @bs_inc_rc(ptr @.str_14)
  %r5027 = getelementptr inbounds i8, ptr %r5020, i64 32
  store ptr @.str_14, ptr %r5027
  %r5028 = load ptr, ptr %r2261
  %r5029 = getelementptr inbounds i8, ptr %r5028, i64 40
  %r5030 = load ptr, ptr %r5029
  call void @bs_inc_rc(ptr %r5030)
  %r5031 = getelementptr inbounds i8, ptr %r5020, i64 40
  store ptr %r5030, ptr %r5031
  %r5032 = load ptr, ptr %r4991
  %r5033 = icmp ne ptr %r5032, %r5020
  br i1 %r5033, label %arc_d_867, label %arc_s_868
arc_d_867:
  call void @bs_dec_rc(ptr %r5032)
  br label %arc_s_868
arc_s_868:
  %r5034 = load ptr, ptr %r4965
  %r5035 = icmp ne ptr %r5034, %r5020
  br i1 %r5035, label %arc_d_869, label %arc_s_870
arc_d_869:
  call void @bs_dec_rc(ptr %r5034)
  br label %arc_s_870
arc_s_870:
  %r5036 = load ptr, ptr %r2363
  %r5037 = icmp ne ptr %r5036, %r5020
  br i1 %r5037, label %arc_d_871, label %arc_s_872
arc_d_871:
  call void @bs_dec_rc(ptr %r5036)
  br label %arc_s_872
arc_s_872:
  %r5038 = load ptr, ptr %r2261
  %r5039 = icmp ne ptr %r5038, %r5020
  br i1 %r5039, label %arc_d_873, label %arc_s_874
arc_d_873:
  call void @bs_dec_rc(ptr %r5038)
  br label %arc_s_874
arc_s_874:
  %r5040 = load ptr, ptr %r5
  %r5041 = icmp ne ptr %r5040, %r5020
  br i1 %r5041, label %arc_d_875, label %arc_s_876
arc_d_875:
  call void @bs_dec_rc(ptr %r5040)
  br label %arc_s_876
arc_s_876:
  ret ptr %r5020
if_e_862:
  br label %if_x_863
if_x_863:
  %r5042 = load i64, ptr %r4956
  %r5043 = inttoptr i64 %r5042 to ptr
  %r5044 = load ptr, ptr %r17
  %r5045 = call i8 @bs_str_eq(ptr %r5044, ptr @.str_135)
  %r5046 = icmp ne i8 %r5045, 0
  store i64 0, ptr %r5047
  br i1 %r5046, label %if_t_877, label %if_e_878
if_t_877:
  %r5048 = load ptr, ptr %r5
  %r5049 = load ptr, ptr %r3
  %r5050 = getelementptr inbounds i8, ptr %r5049, i64 24
  %r5051 = load ptr, ptr %r5050
  %r5052 = getelementptr inbounds i64, ptr %r5051, i64 0
  %r5053 = load i64, ptr %r5052
  %r5054 = inttoptr i64 %r5053 to ptr
  %r5055 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r5048, ptr %r5054)
  store ptr %r5055, ptr %r5056
  %r5057 = load ptr, ptr %r5056
  %r5058 = getelementptr inbounds i8, ptr %r5057, i64 16
  %r5059 = load ptr, ptr %r5058
  %r5060 = load ptr, ptr %r5056
  %r5061 = getelementptr inbounds i8, ptr %r5060, i64 24
  %r5062 = load ptr, ptr %r5061
  %r5063 = load ptr, ptr %r5056
  %r5064 = getelementptr inbounds i8, ptr %r5063, i64 32
  %r5065 = load ptr, ptr %r5064
  %r5066 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r5059, ptr %r5062, ptr %r5065, ptr @.str_14)
  store ptr %r5066, ptr %r5067
  %r5068 = load ptr, ptr %r5067
  %r5069 = getelementptr inbounds i8, ptr %r5068, i64 16
  %r5070 = load ptr, ptr %r5069
  %r5071 = getelementptr inbounds i8, ptr %r5070, i64 16
  %r5072 = load i64, ptr %r5071
  %r5073 = add i64 %r5072, 1
  store i64 %r5073, ptr %r5074
  %r5075 = load ptr, ptr %r5067
  %r5076 = getelementptr inbounds i8, ptr %r5075, i64 16
  %r5077 = load ptr, ptr %r5076
  %r5078 = call ptr @bs_record_reuse(ptr %r5077, i64 21)
  %r5079 = load i64, ptr %r5074
  %r5080 = getelementptr inbounds i8, ptr %r5078, i64 16
  store i64 %r5079, ptr %r5080
  %r5081 = load i64, ptr %r5074
  %r5082 = call ptr @bs_int_to_str(i64 %r5081)
  %r5083 = call ptr @bs_str_concat(ptr @.str_1, ptr %r5082)
  %r5084 = call ptr @bs_str_concat(ptr %r5083, ptr @.str_314)
  %r5085 = load ptr, ptr %r2363
  %r5086 = getelementptr inbounds i8, ptr %r5085, i64 24
  %r5087 = load ptr, ptr %r5086
  %r5088 = call ptr @bs_str_concat(ptr %r5084, ptr %r5087)
  %r5089 = call ptr @bs_str_concat(ptr %r5088, ptr @.str_84)
  %r5090 = load ptr, ptr %r5067
  %r5091 = getelementptr inbounds i8, ptr %r5090, i64 24
  %r5092 = load ptr, ptr %r5091
  %r5093 = call ptr @bs_str_concat(ptr %r5089, ptr %r5092)
  %r5094 = call ptr @bs_str_concat(ptr %r5093, ptr @.str_12)
  %r5095 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r5078, ptr %r5094)
  store ptr %r5095, ptr %r5
  %r5096 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r5097 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r5097)
  %r5098 = getelementptr inbounds i8, ptr %r5096, i64 16
  store ptr %r5097, ptr %r5098
  %r5099 = load i64, ptr %r5074
  %r5100 = call ptr @bs_int_to_str(i64 %r5099)
  %r5101 = call ptr @bs_str_concat(ptr @.str_36, ptr %r5100)
  call void @bs_inc_rc(ptr %r5101)
  %r5102 = getelementptr inbounds i8, ptr %r5096, i64 24
  store ptr %r5101, ptr %r5102
  call void @bs_inc_rc(ptr @.str_14)
  %r5103 = getelementptr inbounds i8, ptr %r5096, i64 32
  store ptr @.str_14, ptr %r5103
  %r5104 = load ptr, ptr %r2261
  %r5105 = getelementptr inbounds i8, ptr %r5104, i64 40
  %r5106 = load ptr, ptr %r5105
  call void @bs_inc_rc(ptr %r5106)
  %r5107 = getelementptr inbounds i8, ptr %r5096, i64 40
  store ptr %r5106, ptr %r5107
  %r5108 = load ptr, ptr %r5067
  %r5109 = icmp ne ptr %r5108, %r5096
  br i1 %r5109, label %arc_d_880, label %arc_s_881
arc_d_880:
  call void @bs_dec_rc(ptr %r5108)
  br label %arc_s_881
arc_s_881:
  %r5110 = load ptr, ptr %r5056
  %r5111 = icmp ne ptr %r5110, %r5096
  br i1 %r5111, label %arc_d_882, label %arc_s_883
arc_d_882:
  call void @bs_dec_rc(ptr %r5110)
  br label %arc_s_883
arc_s_883:
  %r5112 = load ptr, ptr %r2363
  %r5113 = icmp ne ptr %r5112, %r5096
  br i1 %r5113, label %arc_d_884, label %arc_s_885
arc_d_884:
  call void @bs_dec_rc(ptr %r5112)
  br label %arc_s_885
arc_s_885:
  %r5114 = load ptr, ptr %r2261
  %r5115 = icmp ne ptr %r5114, %r5096
  br i1 %r5115, label %arc_d_886, label %arc_s_887
arc_d_886:
  call void @bs_dec_rc(ptr %r5114)
  br label %arc_s_887
arc_s_887:
  %r5116 = load ptr, ptr %r5
  %r5117 = icmp ne ptr %r5116, %r5096
  br i1 %r5117, label %arc_d_888, label %arc_s_889
arc_d_888:
  call void @bs_dec_rc(ptr %r5116)
  br label %arc_s_889
arc_s_889:
  ret ptr %r5096
if_e_878:
  br label %if_x_879
if_x_879:
  %r5118 = load i64, ptr %r5047
  %r5119 = inttoptr i64 %r5118 to ptr
  %r5121 = load ptr, ptr %r17
  %r5122 = call i8 @bs_str_eq(ptr %r5121, ptr @.str_315)
  %r5123 = icmp ne i8 %r5122, 0
  store i1 %r5123, ptr %r5120
  br i1 %r5123, label %sc_end_891, label %sc_rhs_890
sc_rhs_890:
  %r5124 = load ptr, ptr %r17
  %r5125 = call i8 @bs_str_eq(ptr %r5124, ptr @.str_316)
  %r5126 = icmp ne i8 %r5125, 0
  store i1 %r5126, ptr %r5120
  br label %sc_end_891
sc_end_891:
  %r5127 = load i1, ptr %r5120
  store i64 0, ptr %r5128
  br i1 %r5127, label %if_t_892, label %if_e_893
if_t_892:
  %r5129 = load ptr, ptr %r5
  %r5130 = load ptr, ptr %r3
  %r5131 = getelementptr inbounds i8, ptr %r5130, i64 24
  %r5132 = load ptr, ptr %r5131
  %r5133 = getelementptr inbounds i64, ptr %r5132, i64 0
  %r5134 = load i64, ptr %r5133
  %r5135 = inttoptr i64 %r5134 to ptr
  %r5136 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r5129, ptr %r5135)
  store ptr %r5136, ptr %r5137
  %r5138 = load ptr, ptr %r5137
  %r5139 = getelementptr inbounds i8, ptr %r5138, i64 16
  %r5140 = load ptr, ptr %r5139
  %r5141 = load ptr, ptr %r5137
  %r5142 = getelementptr inbounds i8, ptr %r5141, i64 24
  %r5143 = load ptr, ptr %r5142
  %r5144 = load ptr, ptr %r5137
  %r5145 = getelementptr inbounds i8, ptr %r5144, i64 32
  %r5146 = load ptr, ptr %r5145
  %r5147 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r5140, ptr %r5143, ptr %r5146, ptr @.str_14)
  store ptr %r5147, ptr %r5148
  %r5149 = load ptr, ptr %r17
  %r5150 = call i8 @bs_str_eq(ptr %r5149, ptr @.str_315)
  %r5151 = icmp ne i8 %r5150, 0
  store i64 0, ptr %r5152
  br i1 %r5151, label %if_t_895, label %if_e_896
if_t_895:
  %r5153 = ptrtoint ptr @.str_317 to i64
  store i64 %r5153, ptr %r5152
  br label %if_x_897
if_e_896:
  %r5154 = ptrtoint ptr @.str_318 to i64
  store i64 %r5154, ptr %r5152
  br label %if_x_897
if_x_897:
  %r5155 = load i64, ptr %r5152
  %r5156 = inttoptr i64 %r5155 to ptr
  store ptr %r5156, ptr %r5157
  call void @bs_inc_rc(ptr %r5156)
  %r5158 = load ptr, ptr %r5148
  %r5159 = getelementptr inbounds i8, ptr %r5158, i64 16
  %r5160 = load ptr, ptr %r5159
  %r5161 = getelementptr inbounds i8, ptr %r5160, i64 16
  %r5162 = load i64, ptr %r5161
  %r5163 = add i64 %r5162, 1
  store i64 %r5163, ptr %r5164
  %r5165 = load ptr, ptr %r5148
  %r5166 = getelementptr inbounds i8, ptr %r5165, i64 16
  %r5167 = load ptr, ptr %r5166
  %r5168 = call ptr @bs_record_reuse(ptr %r5167, i64 21)
  %r5169 = load i64, ptr %r5164
  %r5170 = getelementptr inbounds i8, ptr %r5168, i64 16
  store i64 %r5169, ptr %r5170
  %r5171 = load i64, ptr %r5164
  %r5172 = call ptr @bs_int_to_str(i64 %r5171)
  %r5173 = call ptr @bs_str_concat(ptr @.str_1, ptr %r5172)
  %r5174 = call ptr @bs_str_concat(ptr %r5173, ptr @.str_250)
  %r5175 = load ptr, ptr %r5157
  %r5176 = call ptr @bs_str_concat(ptr %r5174, ptr %r5175)
  %r5177 = call ptr @bs_str_concat(ptr %r5176, ptr @.str_129)
  %r5178 = load ptr, ptr %r2363
  %r5179 = getelementptr inbounds i8, ptr %r5178, i64 24
  %r5180 = load ptr, ptr %r5179
  %r5181 = call ptr @bs_str_concat(ptr %r5177, ptr %r5180)
  %r5182 = call ptr @bs_str_concat(ptr %r5181, ptr @.str_84)
  %r5183 = load ptr, ptr %r5148
  %r5184 = getelementptr inbounds i8, ptr %r5183, i64 24
  %r5185 = load ptr, ptr %r5184
  %r5186 = call ptr @bs_str_concat(ptr %r5182, ptr %r5185)
  %r5187 = call ptr @bs_str_concat(ptr %r5186, ptr @.str_12)
  %r5188 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r5168, ptr %r5187)
  store ptr %r5188, ptr %r5
  %r5189 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r5190 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r5190)
  %r5191 = getelementptr inbounds i8, ptr %r5189, i64 16
  store ptr %r5190, ptr %r5191
  %r5192 = load i64, ptr %r5164
  %r5193 = call ptr @bs_int_to_str(i64 %r5192)
  %r5194 = call ptr @bs_str_concat(ptr @.str_36, ptr %r5193)
  call void @bs_inc_rc(ptr %r5194)
  %r5195 = getelementptr inbounds i8, ptr %r5189, i64 24
  store ptr %r5194, ptr %r5195
  call void @bs_inc_rc(ptr @.str_37)
  %r5196 = getelementptr inbounds i8, ptr %r5189, i64 32
  store ptr @.str_37, ptr %r5196
  call void @bs_inc_rc(ptr @.str_57)
  %r5197 = getelementptr inbounds i8, ptr %r5189, i64 40
  store ptr @.str_57, ptr %r5197
  %r5198 = load ptr, ptr %r5157
  %r5199 = icmp ne ptr %r5198, %r5189
  br i1 %r5199, label %arc_d_898, label %arc_s_899
arc_d_898:
  call void @bs_dec_rc(ptr %r5198)
  br label %arc_s_899
arc_s_899:
  %r5200 = load ptr, ptr %r5148
  %r5201 = icmp ne ptr %r5200, %r5189
  br i1 %r5201, label %arc_d_900, label %arc_s_901
arc_d_900:
  call void @bs_dec_rc(ptr %r5200)
  br label %arc_s_901
arc_s_901:
  %r5202 = load ptr, ptr %r5137
  %r5203 = icmp ne ptr %r5202, %r5189
  br i1 %r5203, label %arc_d_902, label %arc_s_903
arc_d_902:
  call void @bs_dec_rc(ptr %r5202)
  br label %arc_s_903
arc_s_903:
  %r5204 = load ptr, ptr %r2363
  %r5205 = icmp ne ptr %r5204, %r5189
  br i1 %r5205, label %arc_d_904, label %arc_s_905
arc_d_904:
  call void @bs_dec_rc(ptr %r5204)
  br label %arc_s_905
arc_s_905:
  %r5206 = load ptr, ptr %r2261
  %r5207 = icmp ne ptr %r5206, %r5189
  br i1 %r5207, label %arc_d_906, label %arc_s_907
arc_d_906:
  call void @bs_dec_rc(ptr %r5206)
  br label %arc_s_907
arc_s_907:
  %r5208 = load ptr, ptr %r5
  %r5209 = icmp ne ptr %r5208, %r5189
  br i1 %r5209, label %arc_d_908, label %arc_s_909
arc_d_908:
  call void @bs_dec_rc(ptr %r5208)
  br label %arc_s_909
arc_s_909:
  ret ptr %r5189
if_e_893:
  br label %if_x_894
if_x_894:
  %r5210 = load i64, ptr %r5128
  %r5211 = inttoptr i64 %r5210 to ptr
  %r5212 = load ptr, ptr %r17
  %r5213 = call i8 @bs_str_eq(ptr %r5212, ptr @.str_259)
  %r5214 = icmp ne i8 %r5213, 0
  store i64 0, ptr %r5215
  br i1 %r5214, label %if_t_910, label %if_e_911
if_t_910:
  %r5216 = load ptr, ptr %r5
  %r5217 = load ptr, ptr %r3
  %r5218 = getelementptr inbounds i8, ptr %r5217, i64 24
  %r5219 = load ptr, ptr %r5218
  %r5220 = getelementptr inbounds i64, ptr %r5219, i64 0
  %r5221 = load i64, ptr %r5220
  %r5222 = inttoptr i64 %r5221 to ptr
  %r5223 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r5216, ptr %r5222)
  store ptr %r5223, ptr %r5224
  %r5225 = load ptr, ptr %r5224
  %r5226 = getelementptr inbounds i8, ptr %r5225, i64 16
  %r5227 = load ptr, ptr %r5226
  %r5228 = load ptr, ptr %r5224
  %r5229 = getelementptr inbounds i8, ptr %r5228, i64 24
  %r5230 = load ptr, ptr %r5229
  %r5231 = load ptr, ptr %r5224
  %r5232 = getelementptr inbounds i8, ptr %r5231, i64 32
  %r5233 = load ptr, ptr %r5232
  %r5234 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r5227, ptr %r5230, ptr %r5233, ptr @.str_14)
  store ptr %r5234, ptr %r5235
  %r5236 = load ptr, ptr %r5235
  %r5237 = getelementptr inbounds i8, ptr %r5236, i64 16
  %r5238 = load ptr, ptr %r5237
  %r5239 = load ptr, ptr %r3
  %r5240 = getelementptr inbounds i8, ptr %r5239, i64 24
  %r5241 = load ptr, ptr %r5240
  %r5242 = getelementptr inbounds i64, ptr %r5241, i64 1
  %r5243 = load i64, ptr %r5242
  %r5244 = inttoptr i64 %r5243 to ptr
  %r5245 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r5238, ptr %r5244)
  store ptr %r5245, ptr %r5246
  %r5247 = load ptr, ptr %r5246
  %r5248 = getelementptr inbounds i8, ptr %r5247, i64 16
  %r5249 = load ptr, ptr %r5248
  call void @bs_inc_rc(ptr %r5249)
  store ptr %r5249, ptr %r5
  %r5250 = load ptr, ptr %r5246
  %r5251 = getelementptr inbounds i8, ptr %r5250, i64 32
  %r5252 = load ptr, ptr %r5251
  %r5253 = call i8 @bs_str_eq(ptr %r5252, ptr @.str_14)
  %r5254 = icmp ne i8 %r5253, 0
  store i64 0, ptr %r5255
  br i1 %r5254, label %if_t_913, label %if_e_914
if_t_913:
  %r5256 = load ptr, ptr %r5
  %r5257 = load ptr, ptr %r5246
  %r5258 = getelementptr inbounds i8, ptr %r5257, i64 24
  %r5259 = load ptr, ptr %r5258
  %r5260 = call ptr @bs_str_concat(ptr @.str_45, ptr %r5259)
  %r5261 = call ptr @bs_str_concat(ptr %r5260, ptr @.str_12)
  %r5262 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r5256, ptr %r5261)
  store ptr %r5262, ptr %r5
  store i64 0, ptr %r5255
  br label %if_x_915
if_e_914:
  br label %if_x_915
if_x_915:
  %r5263 = load i64, ptr %r5255
  %r5264 = load ptr, ptr %r5
  %r5265 = load ptr, ptr %r5246
  %r5266 = getelementptr inbounds i8, ptr %r5265, i64 24
  %r5267 = load ptr, ptr %r5266
  %r5268 = load ptr, ptr %r5246
  %r5269 = getelementptr inbounds i8, ptr %r5268, i64 32
  %r5270 = load ptr, ptr %r5269
  %r5271 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r5264, ptr %r5267, ptr %r5270, ptr @.str_37)
  store ptr %r5271, ptr %r5272
  %r5273 = load ptr, ptr %r5272
  %r5274 = getelementptr inbounds i8, ptr %r5273, i64 16
  %r5275 = load ptr, ptr %r5274
  %r5276 = getelementptr inbounds i8, ptr %r5275, i64 16
  %r5277 = load i64, ptr %r5276
  %r5278 = add i64 %r5277, 1
  store i64 %r5278, ptr %r5279
  %r5280 = load ptr, ptr %r5272
  %r5281 = getelementptr inbounds i8, ptr %r5280, i64 16
  %r5282 = load ptr, ptr %r5281
  %r5283 = call ptr @bs_record_reuse(ptr %r5282, i64 21)
  %r5284 = load i64, ptr %r5279
  %r5285 = getelementptr inbounds i8, ptr %r5283, i64 16
  store i64 %r5284, ptr %r5285
  %r5286 = load i64, ptr %r5279
  %r5287 = call ptr @bs_int_to_str(i64 %r5286)
  %r5288 = call ptr @bs_str_concat(ptr @.str_1, ptr %r5287)
  %r5289 = call ptr @bs_str_concat(ptr %r5288, ptr @.str_319)
  %r5290 = load ptr, ptr %r2363
  %r5291 = getelementptr inbounds i8, ptr %r5290, i64 24
  %r5292 = load ptr, ptr %r5291
  %r5293 = call ptr @bs_str_concat(ptr %r5289, ptr %r5292)
  %r5294 = call ptr @bs_str_concat(ptr %r5293, ptr @.str_84)
  %r5295 = load ptr, ptr %r5235
  %r5296 = getelementptr inbounds i8, ptr %r5295, i64 24
  %r5297 = load ptr, ptr %r5296
  %r5298 = call ptr @bs_str_concat(ptr %r5294, ptr %r5297)
  %r5299 = call ptr @bs_str_concat(ptr %r5298, ptr @.str_47)
  %r5300 = load ptr, ptr %r5272
  %r5301 = getelementptr inbounds i8, ptr %r5300, i64 24
  %r5302 = load ptr, ptr %r5301
  %r5303 = call ptr @bs_str_concat(ptr %r5299, ptr %r5302)
  %r5304 = call ptr @bs_str_concat(ptr %r5303, ptr @.str_12)
  %r5305 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r5283, ptr %r5304)
  store ptr %r5305, ptr %r5
  %r5306 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r5307 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r5307)
  %r5308 = getelementptr inbounds i8, ptr %r5306, i64 16
  store ptr %r5307, ptr %r5308
  %r5309 = load i64, ptr %r5279
  %r5310 = call ptr @bs_int_to_str(i64 %r5309)
  %r5311 = call ptr @bs_str_concat(ptr @.str_36, ptr %r5310)
  call void @bs_inc_rc(ptr %r5311)
  %r5312 = getelementptr inbounds i8, ptr %r5306, i64 24
  store ptr %r5311, ptr %r5312
  call void @bs_inc_rc(ptr @.str_14)
  %r5313 = getelementptr inbounds i8, ptr %r5306, i64 32
  store ptr @.str_14, ptr %r5313
  %r5314 = load ptr, ptr %r2261
  %r5315 = getelementptr inbounds i8, ptr %r5314, i64 40
  %r5316 = load ptr, ptr %r5315
  call void @bs_inc_rc(ptr %r5316)
  %r5317 = getelementptr inbounds i8, ptr %r5306, i64 40
  store ptr %r5316, ptr %r5317
  %r5318 = load ptr, ptr %r5272
  %r5319 = icmp ne ptr %r5318, %r5306
  br i1 %r5319, label %arc_d_916, label %arc_s_917
arc_d_916:
  call void @bs_dec_rc(ptr %r5318)
  br label %arc_s_917
arc_s_917:
  %r5320 = load ptr, ptr %r5246
  %r5321 = icmp ne ptr %r5320, %r5306
  br i1 %r5321, label %arc_d_918, label %arc_s_919
arc_d_918:
  call void @bs_dec_rc(ptr %r5320)
  br label %arc_s_919
arc_s_919:
  %r5322 = load ptr, ptr %r5235
  %r5323 = icmp ne ptr %r5322, %r5306
  br i1 %r5323, label %arc_d_920, label %arc_s_921
arc_d_920:
  call void @bs_dec_rc(ptr %r5322)
  br label %arc_s_921
arc_s_921:
  %r5324 = load ptr, ptr %r5224
  %r5325 = icmp ne ptr %r5324, %r5306
  br i1 %r5325, label %arc_d_922, label %arc_s_923
arc_d_922:
  call void @bs_dec_rc(ptr %r5324)
  br label %arc_s_923
arc_s_923:
  %r5326 = load ptr, ptr %r2363
  %r5327 = icmp ne ptr %r5326, %r5306
  br i1 %r5327, label %arc_d_924, label %arc_s_925
arc_d_924:
  call void @bs_dec_rc(ptr %r5326)
  br label %arc_s_925
arc_s_925:
  %r5328 = load ptr, ptr %r2261
  %r5329 = icmp ne ptr %r5328, %r5306
  br i1 %r5329, label %arc_d_926, label %arc_s_927
arc_d_926:
  call void @bs_dec_rc(ptr %r5328)
  br label %arc_s_927
arc_s_927:
  %r5330 = load ptr, ptr %r5
  %r5331 = icmp ne ptr %r5330, %r5306
  br i1 %r5331, label %arc_d_928, label %arc_s_929
arc_d_928:
  call void @bs_dec_rc(ptr %r5330)
  br label %arc_s_929
arc_s_929:
  ret ptr %r5306
if_e_911:
  br label %if_x_912
if_x_912:
  %r5332 = load i64, ptr %r5215
  %r5333 = inttoptr i64 %r5332 to ptr
  %r5334 = load ptr, ptr %r17
  %r5335 = call i8 @bs_str_eq(ptr %r5334, ptr @.str_268)
  %r5336 = icmp ne i8 %r5335, 0
  store i64 0, ptr %r5337
  br i1 %r5336, label %if_t_930, label %if_e_931
if_t_930:
  %r5338 = load ptr, ptr %r5
  %r5339 = load ptr, ptr %r3
  %r5340 = getelementptr inbounds i8, ptr %r5339, i64 24
  %r5341 = load ptr, ptr %r5340
  %r5342 = getelementptr inbounds i64, ptr %r5341, i64 0
  %r5343 = load i64, ptr %r5342
  %r5344 = inttoptr i64 %r5343 to ptr
  %r5345 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r5338, ptr %r5344)
  store ptr %r5345, ptr %r5346
  %r5347 = load ptr, ptr %r5346
  %r5348 = getelementptr inbounds i8, ptr %r5347, i64 16
  %r5349 = load ptr, ptr %r5348
  %r5350 = load ptr, ptr %r5346
  %r5351 = getelementptr inbounds i8, ptr %r5350, i64 24
  %r5352 = load ptr, ptr %r5351
  %r5353 = load ptr, ptr %r5346
  %r5354 = getelementptr inbounds i8, ptr %r5353, i64 32
  %r5355 = load ptr, ptr %r5354
  %r5356 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r5349, ptr %r5352, ptr %r5355, ptr @.str_37)
  store ptr %r5356, ptr %r5357
  %r5358 = load ptr, ptr %r5357
  %r5359 = getelementptr inbounds i8, ptr %r5358, i64 16
  %r5360 = load ptr, ptr %r5359
  %r5361 = load ptr, ptr %r3
  %r5362 = getelementptr inbounds i8, ptr %r5361, i64 24
  %r5363 = load ptr, ptr %r5362
  %r5364 = getelementptr inbounds i64, ptr %r5363, i64 1
  %r5365 = load i64, ptr %r5364
  %r5366 = inttoptr i64 %r5365 to ptr
  %r5367 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r5360, ptr %r5366)
  store ptr %r5367, ptr %r5368
  %r5369 = load ptr, ptr %r5368
  %r5370 = getelementptr inbounds i8, ptr %r5369, i64 16
  %r5371 = load ptr, ptr %r5370
  %r5372 = load ptr, ptr %r5368
  %r5373 = getelementptr inbounds i8, ptr %r5372, i64 24
  %r5374 = load ptr, ptr %r5373
  %r5375 = load ptr, ptr %r5368
  %r5376 = getelementptr inbounds i8, ptr %r5375, i64 32
  %r5377 = load ptr, ptr %r5376
  %r5378 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r5371, ptr %r5374, ptr %r5377, ptr @.str_37)
  store ptr %r5378, ptr %r5379
  %r5380 = load ptr, ptr %r5379
  %r5381 = getelementptr inbounds i8, ptr %r5380, i64 16
  %r5382 = load ptr, ptr %r5381
  %r5383 = getelementptr inbounds i8, ptr %r5382, i64 16
  %r5384 = load i64, ptr %r5383
  %r5385 = add i64 %r5384, 1
  store i64 %r5385, ptr %r5386
  %r5387 = load ptr, ptr %r5379
  %r5388 = getelementptr inbounds i8, ptr %r5387, i64 16
  %r5389 = load ptr, ptr %r5388
  %r5390 = call ptr @bs_record_reuse(ptr %r5389, i64 21)
  %r5391 = load i64, ptr %r5386
  %r5392 = getelementptr inbounds i8, ptr %r5390, i64 16
  store i64 %r5391, ptr %r5392
  %r5393 = load i64, ptr %r5386
  %r5394 = call ptr @bs_int_to_str(i64 %r5393)
  %r5395 = call ptr @bs_str_concat(ptr @.str_1, ptr %r5394)
  %r5396 = call ptr @bs_str_concat(ptr %r5395, ptr @.str_320)
  %r5397 = load ptr, ptr %r2363
  %r5398 = getelementptr inbounds i8, ptr %r5397, i64 24
  %r5399 = load ptr, ptr %r5398
  %r5400 = call ptr @bs_str_concat(ptr %r5396, ptr %r5399)
  %r5401 = call ptr @bs_str_concat(ptr %r5400, ptr @.str_47)
  %r5402 = load ptr, ptr %r5357
  %r5403 = getelementptr inbounds i8, ptr %r5402, i64 24
  %r5404 = load ptr, ptr %r5403
  %r5405 = call ptr @bs_str_concat(ptr %r5401, ptr %r5404)
  %r5406 = call ptr @bs_str_concat(ptr %r5405, ptr @.str_47)
  %r5407 = load ptr, ptr %r5379
  %r5408 = getelementptr inbounds i8, ptr %r5407, i64 24
  %r5409 = load ptr, ptr %r5408
  %r5410 = call ptr @bs_str_concat(ptr %r5406, ptr %r5409)
  %r5411 = call ptr @bs_str_concat(ptr %r5410, ptr @.str_12)
  %r5412 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r5390, ptr %r5411)
  store ptr %r5412, ptr %r5
  %r5413 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r5414 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r5414)
  %r5415 = getelementptr inbounds i8, ptr %r5413, i64 16
  store ptr %r5414, ptr %r5415
  %r5416 = load i64, ptr %r5386
  %r5417 = call ptr @bs_int_to_str(i64 %r5416)
  %r5418 = call ptr @bs_str_concat(ptr @.str_36, ptr %r5417)
  call void @bs_inc_rc(ptr %r5418)
  %r5419 = getelementptr inbounds i8, ptr %r5413, i64 24
  store ptr %r5418, ptr %r5419
  call void @bs_inc_rc(ptr @.str_14)
  %r5420 = getelementptr inbounds i8, ptr %r5413, i64 32
  store ptr @.str_14, ptr %r5420
  call void @bs_inc_rc(ptr @.str_60)
  %r5421 = getelementptr inbounds i8, ptr %r5413, i64 40
  store ptr @.str_60, ptr %r5421
  %r5422 = load ptr, ptr %r5379
  %r5423 = icmp ne ptr %r5422, %r5413
  br i1 %r5423, label %arc_d_933, label %arc_s_934
arc_d_933:
  call void @bs_dec_rc(ptr %r5422)
  br label %arc_s_934
arc_s_934:
  %r5424 = load ptr, ptr %r5368
  %r5425 = icmp ne ptr %r5424, %r5413
  br i1 %r5425, label %arc_d_935, label %arc_s_936
arc_d_935:
  call void @bs_dec_rc(ptr %r5424)
  br label %arc_s_936
arc_s_936:
  %r5426 = load ptr, ptr %r5357
  %r5427 = icmp ne ptr %r5426, %r5413
  br i1 %r5427, label %arc_d_937, label %arc_s_938
arc_d_937:
  call void @bs_dec_rc(ptr %r5426)
  br label %arc_s_938
arc_s_938:
  %r5428 = load ptr, ptr %r5346
  %r5429 = icmp ne ptr %r5428, %r5413
  br i1 %r5429, label %arc_d_939, label %arc_s_940
arc_d_939:
  call void @bs_dec_rc(ptr %r5428)
  br label %arc_s_940
arc_s_940:
  %r5430 = load ptr, ptr %r2363
  %r5431 = icmp ne ptr %r5430, %r5413
  br i1 %r5431, label %arc_d_941, label %arc_s_942
arc_d_941:
  call void @bs_dec_rc(ptr %r5430)
  br label %arc_s_942
arc_s_942:
  %r5432 = load ptr, ptr %r2261
  %r5433 = icmp ne ptr %r5432, %r5413
  br i1 %r5433, label %arc_d_943, label %arc_s_944
arc_d_943:
  call void @bs_dec_rc(ptr %r5432)
  br label %arc_s_944
arc_s_944:
  %r5434 = load ptr, ptr %r5
  %r5435 = icmp ne ptr %r5434, %r5413
  br i1 %r5435, label %arc_d_945, label %arc_s_946
arc_d_945:
  call void @bs_dec_rc(ptr %r5434)
  br label %arc_s_946
arc_s_946:
  ret ptr %r5413
if_e_931:
  br label %if_x_932
if_x_932:
  %r5436 = load i64, ptr %r5337
  %r5437 = inttoptr i64 %r5436 to ptr
  %r5440 = load ptr, ptr %r17
  %r5441 = call i8 @bs_str_eq(ptr %r5440, ptr @.str_44)
  %r5442 = icmp ne i8 %r5441, 0
  store i1 %r5442, ptr %r5439
  br i1 %r5442, label %sc_end_948, label %sc_rhs_947
sc_rhs_947:
  %r5443 = load ptr, ptr %r17
  %r5444 = call i8 @bs_str_eq(ptr %r5443, ptr @.str_321)
  %r5445 = icmp ne i8 %r5444, 0
  store i1 %r5445, ptr %r5439
  br label %sc_end_948
sc_end_948:
  %r5446 = load i1, ptr %r5439
  store i1 %r5446, ptr %r5438
  br i1 %r5446, label %sc_rhs_949, label %sc_end_950
sc_rhs_949:
  %r5447 = load ptr, ptr %r3
  %r5448 = getelementptr inbounds i8, ptr %r5447, i64 12
  %r5449 = load i32, ptr %r5448
  %r5450 = zext i32 %r5449 to i64
  %r5451 = icmp sge i64 %r5450, 1
  store i1 %r5451, ptr %r5438
  br label %sc_end_950
sc_end_950:
  %r5452 = load i1, ptr %r5438
  store i64 0, ptr %r5453
  br i1 %r5452, label %if_t_951, label %if_e_952
if_t_951:
  %r5454 = load ptr, ptr %r5
  %r5455 = load ptr, ptr %r13
  %r5456 = load ptr, ptr %r17
  %r5457 = load ptr, ptr %r3
  %r5458 = getelementptr inbounds i8, ptr %r5457, i64 24
  %r5459 = load ptr, ptr %r5458
  %r5460 = getelementptr inbounds i64, ptr %r5459, i64 0
  %r5461 = load i64, ptr %r5460
  %r5462 = inttoptr i64 %r5461 to ptr
  %r5463 = call ptr @bs_fn_core_llvm_ir_bs_emit_list_ho(ptr %r5454, ptr %r5455, ptr %r5456, ptr %r5462)
  %r5464 = load ptr, ptr %r2363
  %r5465 = icmp ne ptr %r5464, %r5463
  br i1 %r5465, label %arc_d_954, label %arc_s_955
arc_d_954:
  call void @bs_dec_rc(ptr %r5464)
  br label %arc_s_955
arc_s_955:
  %r5466 = load ptr, ptr %r2261
  %r5467 = icmp ne ptr %r5466, %r5463
  br i1 %r5467, label %arc_d_956, label %arc_s_957
arc_d_956:
  call void @bs_dec_rc(ptr %r5466)
  br label %arc_s_957
arc_s_957:
  %r5468 = load ptr, ptr %r5
  %r5469 = icmp ne ptr %r5468, %r5463
  br i1 %r5469, label %arc_d_958, label %arc_s_959
arc_d_958:
  call void @bs_dec_rc(ptr %r5468)
  br label %arc_s_959
arc_s_959:
  ret ptr %r5463
if_e_952:
  br label %if_x_953
if_x_953:
  %r5470 = load i64, ptr %r5453
  %r5471 = inttoptr i64 %r5470 to ptr
  %r5472 = load ptr, ptr %r17
  %r5473 = call i8 @bs_str_eq(ptr %r5472, ptr @.str_322)
  %r5474 = icmp ne i8 %r5473, 0
  store i64 0, ptr %r5475
  br i1 %r5474, label %if_t_960, label %if_e_961
if_t_960:
  %r5476 = load ptr, ptr %r5
  %r5477 = load ptr, ptr %r3
  %r5478 = getelementptr inbounds i8, ptr %r5477, i64 24
  %r5479 = load ptr, ptr %r5478
  %r5480 = getelementptr inbounds i64, ptr %r5479, i64 0
  %r5481 = load i64, ptr %r5480
  %r5482 = inttoptr i64 %r5481 to ptr
  %r5483 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r5476, ptr %r5482)
  store ptr %r5483, ptr %r5484
  %r5485 = load ptr, ptr %r5484
  %r5486 = getelementptr inbounds i8, ptr %r5485, i64 16
  %r5487 = load ptr, ptr %r5486
  %r5488 = load ptr, ptr %r5484
  %r5489 = getelementptr inbounds i8, ptr %r5488, i64 24
  %r5490 = load ptr, ptr %r5489
  %r5491 = load ptr, ptr %r5484
  %r5492 = getelementptr inbounds i8, ptr %r5491, i64 32
  %r5493 = load ptr, ptr %r5492
  %r5494 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r5487, ptr %r5490, ptr %r5493, ptr @.str_14)
  store ptr %r5494, ptr %r5495
  %r5496 = load ptr, ptr %r5495
  %r5497 = getelementptr inbounds i8, ptr %r5496, i64 16
  %r5498 = load ptr, ptr %r5497
  %r5499 = load ptr, ptr %r3
  %r5500 = getelementptr inbounds i8, ptr %r5499, i64 24
  %r5501 = load ptr, ptr %r5500
  %r5502 = getelementptr inbounds i64, ptr %r5501, i64 1
  %r5503 = load i64, ptr %r5502
  %r5504 = inttoptr i64 %r5503 to ptr
  %r5505 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r5498, ptr %r5504)
  store ptr %r5505, ptr %r5506
  %r5507 = load ptr, ptr %r5506
  %r5508 = getelementptr inbounds i8, ptr %r5507, i64 16
  %r5509 = load ptr, ptr %r5508
  %r5510 = load ptr, ptr %r5506
  %r5511 = getelementptr inbounds i8, ptr %r5510, i64 24
  %r5512 = load ptr, ptr %r5511
  %r5513 = load ptr, ptr %r5506
  %r5514 = getelementptr inbounds i8, ptr %r5513, i64 32
  %r5515 = load ptr, ptr %r5514
  %r5516 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r5509, ptr %r5512, ptr %r5515, ptr @.str_14)
  store ptr %r5516, ptr %r5517
  %r5518 = load ptr, ptr %r5517
  %r5519 = getelementptr inbounds i8, ptr %r5518, i64 16
  %r5520 = load ptr, ptr %r5519
  %r5521 = getelementptr inbounds i8, ptr %r5520, i64 16
  %r5522 = load i64, ptr %r5521
  %r5523 = add i64 %r5522, 1
  store i64 %r5523, ptr %r5524
  %r5525 = load ptr, ptr %r5517
  %r5526 = getelementptr inbounds i8, ptr %r5525, i64 16
  %r5527 = load ptr, ptr %r5526
  %r5528 = call ptr @bs_record_reuse(ptr %r5527, i64 21)
  %r5529 = load i64, ptr %r5524
  %r5530 = getelementptr inbounds i8, ptr %r5528, i64 16
  store i64 %r5529, ptr %r5530
  %r5531 = load i64, ptr %r5524
  %r5532 = call ptr @bs_int_to_str(i64 %r5531)
  %r5533 = call ptr @bs_str_concat(ptr @.str_1, ptr %r5532)
  %r5534 = call ptr @bs_str_concat(ptr %r5533, ptr @.str_323)
  %r5535 = load ptr, ptr %r2363
  %r5536 = getelementptr inbounds i8, ptr %r5535, i64 24
  %r5537 = load ptr, ptr %r5536
  %r5538 = call ptr @bs_str_concat(ptr %r5534, ptr %r5537)
  %r5539 = call ptr @bs_str_concat(ptr %r5538, ptr @.str_84)
  %r5540 = load ptr, ptr %r5495
  %r5541 = getelementptr inbounds i8, ptr %r5540, i64 24
  %r5542 = load ptr, ptr %r5541
  %r5543 = call ptr @bs_str_concat(ptr %r5539, ptr %r5542)
  %r5544 = call ptr @bs_str_concat(ptr %r5543, ptr @.str_84)
  %r5545 = load ptr, ptr %r5517
  %r5546 = getelementptr inbounds i8, ptr %r5545, i64 24
  %r5547 = load ptr, ptr %r5546
  %r5548 = call ptr @bs_str_concat(ptr %r5544, ptr %r5547)
  %r5549 = call ptr @bs_str_concat(ptr %r5548, ptr @.str_12)
  %r5550 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r5528, ptr %r5549)
  store ptr %r5550, ptr %r5
  %r5551 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r5552 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r5552)
  %r5553 = getelementptr inbounds i8, ptr %r5551, i64 16
  store ptr %r5552, ptr %r5553
  %r5554 = load i64, ptr %r5524
  %r5555 = call ptr @bs_int_to_str(i64 %r5554)
  %r5556 = call ptr @bs_str_concat(ptr @.str_36, ptr %r5555)
  call void @bs_inc_rc(ptr %r5556)
  %r5557 = getelementptr inbounds i8, ptr %r5551, i64 24
  store ptr %r5556, ptr %r5557
  call void @bs_inc_rc(ptr @.str_14)
  %r5558 = getelementptr inbounds i8, ptr %r5551, i64 32
  store ptr @.str_14, ptr %r5558
  call void @bs_inc_rc(ptr @.str_60)
  %r5559 = getelementptr inbounds i8, ptr %r5551, i64 40
  store ptr @.str_60, ptr %r5559
  %r5560 = load ptr, ptr %r5517
  %r5561 = icmp ne ptr %r5560, %r5551
  br i1 %r5561, label %arc_d_963, label %arc_s_964
arc_d_963:
  call void @bs_dec_rc(ptr %r5560)
  br label %arc_s_964
arc_s_964:
  %r5562 = load ptr, ptr %r5506
  %r5563 = icmp ne ptr %r5562, %r5551
  br i1 %r5563, label %arc_d_965, label %arc_s_966
arc_d_965:
  call void @bs_dec_rc(ptr %r5562)
  br label %arc_s_966
arc_s_966:
  %r5564 = load ptr, ptr %r5495
  %r5565 = icmp ne ptr %r5564, %r5551
  br i1 %r5565, label %arc_d_967, label %arc_s_968
arc_d_967:
  call void @bs_dec_rc(ptr %r5564)
  br label %arc_s_968
arc_s_968:
  %r5566 = load ptr, ptr %r5484
  %r5567 = icmp ne ptr %r5566, %r5551
  br i1 %r5567, label %arc_d_969, label %arc_s_970
arc_d_969:
  call void @bs_dec_rc(ptr %r5566)
  br label %arc_s_970
arc_s_970:
  %r5568 = load ptr, ptr %r2363
  %r5569 = icmp ne ptr %r5568, %r5551
  br i1 %r5569, label %arc_d_971, label %arc_s_972
arc_d_971:
  call void @bs_dec_rc(ptr %r5568)
  br label %arc_s_972
arc_s_972:
  %r5570 = load ptr, ptr %r2261
  %r5571 = icmp ne ptr %r5570, %r5551
  br i1 %r5571, label %arc_d_973, label %arc_s_974
arc_d_973:
  call void @bs_dec_rc(ptr %r5570)
  br label %arc_s_974
arc_s_974:
  %r5572 = load ptr, ptr %r5
  %r5573 = icmp ne ptr %r5572, %r5551
  br i1 %r5573, label %arc_d_975, label %arc_s_976
arc_d_975:
  call void @bs_dec_rc(ptr %r5572)
  br label %arc_s_976
arc_s_976:
  ret ptr %r5551
if_e_961:
  br label %if_x_962
if_x_962:
  %r5574 = load i64, ptr %r5475
  %r5575 = inttoptr i64 %r5574 to ptr
  %r5576 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r5577 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r5577)
  %r5578 = getelementptr inbounds i8, ptr %r5576, i64 16
  store ptr %r5577, ptr %r5578
  call void @bs_inc_rc(ptr @.str_111)
  %r5579 = getelementptr inbounds i8, ptr %r5576, i64 24
  store ptr @.str_111, ptr %r5579
  call void @bs_inc_rc(ptr @.str_37)
  %r5580 = getelementptr inbounds i8, ptr %r5576, i64 32
  store ptr @.str_37, ptr %r5580
  call void @bs_inc_rc(ptr @.str_57)
  %r5581 = getelementptr inbounds i8, ptr %r5576, i64 40
  store ptr @.str_57, ptr %r5581
  %r5582 = load ptr, ptr %r2363
  %r5583 = icmp ne ptr %r5582, %r5576
  br i1 %r5583, label %arc_d_977, label %arc_s_978
arc_d_977:
  call void @bs_dec_rc(ptr %r5582)
  br label %arc_s_978
arc_s_978:
  %r5584 = load ptr, ptr %r2261
  %r5585 = icmp ne ptr %r5584, %r5576
  br i1 %r5585, label %arc_d_979, label %arc_s_980
arc_d_979:
  call void @bs_dec_rc(ptr %r5584)
  br label %arc_s_980
arc_s_980:
  %r5586 = load ptr, ptr %r5
  %r5587 = icmp ne ptr %r5586, %r5576
  br i1 %r5587, label %arc_d_981, label %arc_s_982
arc_d_981:
  call void @bs_dec_rc(ptr %r5586)
  br label %arc_s_982
arc_s_982:
  ret ptr %r5576
if_e_5:
  br label %if_x_6
if_x_6:
  %r5588 = load i64, ptr %r19
  %r5589 = inttoptr i64 %r5588 to ptr
  %r5590 = ptrtoint ptr %r5589 to i64
  store i64 %r5590, ptr %r7
  br label %m_end_1
m_next_3:
  %r5591 = getelementptr inbounds i8, ptr %r6, i64 16
  %r5592 = load i64, ptr %r5591
  %r5593 = icmp eq i64 %r5592, 15
  br i1 %r5593, label %m_arm_983, label %m_next_984
m_arm_983:
  %r5594 = getelementptr inbounds i8, ptr %r6, i64 24
  %r5595 = load i64, ptr %r5594
  %r5597 = inttoptr i64 %r5595 to ptr
  store ptr %r5597, ptr %r5596
  store i64 0, ptr %r5598
  br i1 true, label %if_t_985, label %if_e_986
if_t_985:
  %r5599 = load ptr, ptr %r5596
  %r5600 = call i8 @bs_str_eq(ptr %r5599, ptr @.str_324)
  %r5601 = icmp ne i8 %r5600, 0
  store i64 0, ptr %r5602
  br i1 %r5601, label %if_t_988, label %if_e_989
if_t_988:
  %r5603 = load ptr, ptr %r5
  %r5604 = call ptr @bs_fn_core_llvm_ir_bs_intern_str(ptr %r5603, ptr @.str_325)
  store ptr %r5604, ptr %r5605
  %r5606 = load ptr, ptr %r5605
  %r5607 = getelementptr inbounds i8, ptr %r5606, i64 16
  %r5608 = load ptr, ptr %r5607
  %r5609 = load ptr, ptr %r5605
  %r5610 = getelementptr inbounds i8, ptr %r5609, i64 24
  %r5611 = load ptr, ptr %r5610
  %r5612 = call ptr @bs_str_concat(ptr @.str_326, ptr %r5611)
  %r5613 = call ptr @bs_str_concat(ptr %r5612, ptr @.str_12)
  %r5614 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r5608, ptr %r5613)
  store ptr %r5614, ptr %r5
  %r5615 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r5616 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r5616)
  %r5617 = getelementptr inbounds i8, ptr %r5615, i64 16
  store ptr %r5616, ptr %r5617
  call void @bs_inc_rc(ptr @.str_111)
  %r5618 = getelementptr inbounds i8, ptr %r5615, i64 24
  store ptr @.str_111, ptr %r5618
  call void @bs_inc_rc(ptr @.str_37)
  %r5619 = getelementptr inbounds i8, ptr %r5615, i64 32
  store ptr @.str_37, ptr %r5619
  call void @bs_inc_rc(ptr @.str_112)
  %r5620 = getelementptr inbounds i8, ptr %r5615, i64 40
  store ptr @.str_112, ptr %r5620
  %r5621 = load ptr, ptr %r5605
  %r5622 = icmp ne ptr %r5621, %r5615
  br i1 %r5622, label %arc_d_991, label %arc_s_992
arc_d_991:
  call void @bs_dec_rc(ptr %r5621)
  br label %arc_s_992
arc_s_992:
  %r5623 = load ptr, ptr %r5
  %r5624 = icmp ne ptr %r5623, %r5615
  br i1 %r5624, label %arc_d_993, label %arc_s_994
arc_d_993:
  call void @bs_dec_rc(ptr %r5623)
  br label %arc_s_994
arc_s_994:
  ret ptr %r5615
if_e_989:
  br label %if_x_990
if_x_990:
  %r5625 = load i64, ptr %r5602
  %r5626 = inttoptr i64 %r5625 to ptr
  %r5627 = load ptr, ptr %r5
  %r5628 = getelementptr inbounds i8, ptr %r5627, i64 144
  %r5629 = load ptr, ptr %r5628
  %r5630 = load ptr, ptr %r5596
  %r5631 = call i8 @bs_map_has(ptr %r5629, ptr %r5630)
  %r5632 = icmp ne i8 %r5631, 0
  store i64 0, ptr %r5633
  br i1 %r5632, label %if_t_995, label %if_e_996
if_t_995:
  %r5634 = load ptr, ptr %r5
  %r5635 = getelementptr inbounds i8, ptr %r5634, i64 144
  %r5636 = load ptr, ptr %r5635
  %r5637 = load ptr, ptr %r5596
  %r5638 = call ptr @bs_map_get(ptr %r5636, ptr %r5637)
  %r5639 = getelementptr inbounds i8, ptr %r5638, i64 16
  %r5640 = load i64, ptr %r5639
  %r5641 = icmp eq i64 %r5640, 0
  br i1 %r5641, label %coal_fb_998, label %coal_ok_999
coal_fb_998:
  store i64 0, ptr %r5642
  br label %coal_end_1000
coal_ok_999:
  %r5643 = getelementptr inbounds i8, ptr %r5638, i64 24
  %r5644 = load i64, ptr %r5643
  store i64 %r5644, ptr %r5642
  br label %coal_end_1000
coal_end_1000:
  %r5645 = load i64, ptr %r5642
  store i64 %r5645, ptr %r5646
  %r5647 = load ptr, ptr %r5
  %r5648 = getelementptr inbounds i8, ptr %r5647, i64 152
  %r5649 = load ptr, ptr %r5648
  %r5650 = load ptr, ptr %r5596
  %r5651 = call ptr @bs_map_get(ptr %r5649, ptr %r5650)
  %r5652 = getelementptr inbounds i8, ptr %r5651, i64 16
  %r5653 = load i64, ptr %r5652
  %r5654 = icmp eq i64 %r5653, 0
  br i1 %r5654, label %coal_fb_1001, label %coal_ok_1002
coal_fb_1001:
  store ptr @.str_3, ptr %r5655
  br label %coal_end_1003
coal_ok_1002:
  %r5656 = getelementptr inbounds i8, ptr %r5651, i64 24
  %r5657 = load i64, ptr %r5656
  %r5658 = inttoptr i64 %r5657 to ptr
  store ptr %r5658, ptr %r5655
  br label %coal_end_1003
coal_end_1003:
  %r5659 = load ptr, ptr %r5655
  store ptr %r5659, ptr %r5660
  call void @bs_inc_rc(ptr %r5659)
  %r5661 = load ptr, ptr %r5
  %r5662 = load i64, ptr %r5646
  %r5663 = load ptr, ptr %r3
  %r5664 = load ptr, ptr %r5660
  %r5665 = call ptr @bs_fn_core_llvm_ir_bs_emit_alloc_enum(ptr %r5661, i64 %r5662, ptr %r5663, ptr %r5664)
  %r5666 = load ptr, ptr %r5660
  %r5667 = icmp ne ptr %r5666, %r5665
  br i1 %r5667, label %arc_d_1004, label %arc_s_1005
arc_d_1004:
  call void @bs_dec_rc(ptr %r5666)
  br label %arc_s_1005
arc_s_1005:
  %r5668 = load ptr, ptr %r5
  %r5669 = icmp ne ptr %r5668, %r5665
  br i1 %r5669, label %arc_d_1006, label %arc_s_1007
arc_d_1006:
  call void @bs_dec_rc(ptr %r5668)
  br label %arc_s_1007
arc_s_1007:
  ret ptr %r5665
if_e_996:
  br label %if_x_997
if_x_997:
  %r5670 = load i64, ptr %r5633
  %r5671 = inttoptr i64 %r5670 to ptr
  %r5672 = load ptr, ptr %r5
  %r5673 = getelementptr inbounds i8, ptr %r5672, i64 160
  %r5674 = load ptr, ptr %r5673
  %r5675 = load ptr, ptr %r5596
  %r5676 = call i8 @bs_map_has(ptr %r5674, ptr %r5675)
  %r5677 = icmp ne i8 %r5676, 0
  store i64 0, ptr %r5678
  br i1 %r5677, label %if_t_1008, label %if_e_1009
if_t_1008:
  %r5679 = load ptr, ptr %r5
  %r5680 = getelementptr inbounds i8, ptr %r5679, i64 160
  %r5681 = load ptr, ptr %r5680
  %r5682 = load ptr, ptr %r5596
  %r5683 = call ptr @bs_map_get(ptr %r5681, ptr %r5682)
  %r5684 = getelementptr inbounds i8, ptr %r5683, i64 16
  %r5685 = load i64, ptr %r5684
  %r5686 = icmp eq i64 %r5685, 0
  br i1 %r5686, label %coal_fb_1011, label %coal_ok_1012
coal_fb_1011:
  store ptr @.str_3, ptr %r5687
  br label %coal_end_1013
coal_ok_1012:
  %r5688 = getelementptr inbounds i8, ptr %r5683, i64 24
  %r5689 = load i64, ptr %r5688
  %r5690 = inttoptr i64 %r5689 to ptr
  store ptr %r5690, ptr %r5687
  br label %coal_end_1013
coal_end_1013:
  %r5691 = load ptr, ptr %r5687
  store ptr %r5691, ptr %r5692
  call void @bs_inc_rc(ptr %r5691)
  %r5693 = load ptr, ptr %r5
  %r5694 = getelementptr inbounds i8, ptr %r5693, i64 168
  %r5695 = load ptr, ptr %r5694
  %r5696 = load ptr, ptr %r5596
  %r5697 = call ptr @bs_map_get(ptr %r5695, ptr %r5696)
  %r5698 = getelementptr inbounds i8, ptr %r5697, i64 16
  %r5699 = load i64, ptr %r5698
  %r5700 = icmp eq i64 %r5699, 0
  br i1 %r5700, label %coal_fb_1014, label %coal_ok_1015
coal_fb_1014:
  store ptr @.str_57, ptr %r5701
  br label %coal_end_1016
coal_ok_1015:
  %r5702 = getelementptr inbounds i8, ptr %r5697, i64 24
  %r5703 = load i64, ptr %r5702
  %r5704 = inttoptr i64 %r5703 to ptr
  store ptr %r5704, ptr %r5701
  br label %coal_end_1016
coal_end_1016:
  %r5705 = load ptr, ptr %r5701
  store ptr %r5705, ptr %r5706
  call void @bs_inc_rc(ptr %r5705)
  %r5707 = load ptr, ptr %r5706
  %r5708 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r5707)
  store ptr %r5708, ptr %r5709
  %r5710 = load ptr, ptr %r5
  %r5711 = getelementptr inbounds i8, ptr %r5710, i64 176
  %r5712 = load ptr, ptr %r5711
  %r5713 = load ptr, ptr %r5596
  %r5714 = call ptr @bs_map_get(ptr %r5712, ptr %r5713)
  %r5715 = getelementptr inbounds i8, ptr %r5714, i64 16
  %r5716 = load i64, ptr %r5715
  %r5717 = icmp eq i64 %r5716, 0
  br i1 %r5717, label %coal_fb_1017, label %coal_ok_1018
coal_fb_1017:
  %r5719 = call ptr @bs_list_alloc(i64 0)
  store ptr %r5719, ptr %r5718
  br label %coal_end_1019
coal_ok_1018:
  %r5720 = getelementptr inbounds i8, ptr %r5714, i64 24
  %r5721 = load i64, ptr %r5720
  %r5722 = inttoptr i64 %r5721 to ptr
  store ptr %r5722, ptr %r5718
  br label %coal_end_1019
coal_end_1019:
  %r5723 = load ptr, ptr %r5718
  store ptr %r5723, ptr %r5724
  call void @bs_inc_rc(ptr %r5723)
  %r5725 = call ptr @bs_list_alloc(i64 0)
  store ptr %r5725, ptr %r5726
  store i64 0, ptr %r5727
  br label %w_c_1020
w_c_1020:
  %r5728 = load i64, ptr %r5727
  %r5729 = load ptr, ptr %r3
  %r5730 = getelementptr inbounds i8, ptr %r5729, i64 12
  %r5731 = load i32, ptr %r5730
  %r5732 = zext i32 %r5731 to i64
  %r5733 = icmp slt i64 %r5728, %r5732
  br i1 %r5733, label %w_b_1021, label %w_e_1022
w_b_1021:
  %r5734 = load ptr, ptr %r5
  %r5735 = load ptr, ptr %r3
  %r5736 = load i64, ptr %r5727
  %r5737 = getelementptr inbounds i8, ptr %r5735, i64 24
  %r5738 = load ptr, ptr %r5737
  %r5739 = getelementptr inbounds i64, ptr %r5738, i64 %r5736
  %r5740 = load i64, ptr %r5739
  %r5741 = inttoptr i64 %r5740 to ptr
  %r5742 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r5734, ptr %r5741)
  store ptr %r5742, ptr %r5743
  %r5744 = load i64, ptr %r5727
  %r5745 = load ptr, ptr %r5724
  %r5746 = getelementptr inbounds i8, ptr %r5745, i64 12
  %r5747 = load i32, ptr %r5746
  %r5748 = zext i32 %r5747 to i64
  %r5749 = icmp slt i64 %r5744, %r5748
  store i64 0, ptr %r5750
  br i1 %r5749, label %if_t_1023, label %if_e_1024
if_t_1023:
  %r5751 = load ptr, ptr %r5724
  %r5752 = load i64, ptr %r5727
  %r5753 = getelementptr inbounds i8, ptr %r5751, i64 24
  %r5754 = load ptr, ptr %r5753
  %r5755 = getelementptr inbounds i64, ptr %r5754, i64 %r5752
  %r5756 = load i64, ptr %r5755
  %r5757 = inttoptr i64 %r5756 to ptr
  %r5758 = getelementptr inbounds i8, ptr %r5757, i64 24
  %r5759 = load ptr, ptr %r5758
  %r5760 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r5759)
  %r5761 = ptrtoint ptr %r5760 to i64
  store i64 %r5761, ptr %r5750
  br label %if_x_1025
if_e_1024:
  %r5762 = load ptr, ptr %r5743
  %r5763 = getelementptr inbounds i8, ptr %r5762, i64 32
  %r5764 = load ptr, ptr %r5763
  %r5765 = ptrtoint ptr %r5764 to i64
  store i64 %r5765, ptr %r5750
  br label %if_x_1025
if_x_1025:
  %r5766 = load i64, ptr %r5750
  %r5767 = inttoptr i64 %r5766 to ptr
  store ptr %r5767, ptr %r5768
  call void @bs_inc_rc(ptr %r5767)
  %r5769 = load ptr, ptr %r5743
  %r5770 = getelementptr inbounds i8, ptr %r5769, i64 16
  %r5771 = load ptr, ptr %r5770
  %r5772 = load ptr, ptr %r5743
  %r5773 = getelementptr inbounds i8, ptr %r5772, i64 24
  %r5774 = load ptr, ptr %r5773
  %r5775 = load ptr, ptr %r5743
  %r5776 = getelementptr inbounds i8, ptr %r5775, i64 32
  %r5777 = load ptr, ptr %r5776
  %r5778 = load ptr, ptr %r5768
  %r5779 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r5771, ptr %r5774, ptr %r5777, ptr %r5778)
  store ptr %r5779, ptr %r5780
  %r5781 = load ptr, ptr %r5780
  %r5782 = getelementptr inbounds i8, ptr %r5781, i64 16
  %r5783 = load ptr, ptr %r5782
  call void @bs_inc_rc(ptr %r5783)
  store ptr %r5783, ptr %r5
  %r5784 = load ptr, ptr %r5726
  %r5785 = load ptr, ptr %r5768
  %r5786 = call ptr @bs_str_concat(ptr %r5785, ptr @.str_40)
  %r5787 = load ptr, ptr %r5780
  %r5788 = getelementptr inbounds i8, ptr %r5787, i64 24
  %r5789 = load ptr, ptr %r5788
  %r5790 = call ptr @bs_str_concat(ptr %r5786, ptr %r5789)
  call void @bs_inc_rc(ptr %r5790)
  %r5791 = ptrtoint ptr %r5790 to i64
  %r5792 = call ptr @bs_list_push(ptr %r5784, i64 %r5791)
  store ptr %r5792, ptr %r5726
  %r5793 = load i64, ptr %r5727
  %r5794 = add i64 %r5793, 1
  store i64 %r5794, ptr %r5727
  %r5795 = load ptr, ptr %r5780
  call void @bs_dec_rc(ptr %r5795)
  %r5796 = load ptr, ptr %r5768
  call void @bs_dec_rc(ptr %r5796)
  %r5797 = load ptr, ptr %r5743
  call void @bs_dec_rc(ptr %r5797)
  br label %w_c_1020
w_e_1022:
  %r5798 = load ptr, ptr %r5
  %r5799 = getelementptr inbounds i8, ptr %r5798, i64 16
  %r5800 = load i64, ptr %r5799
  %r5801 = add i64 %r5800, 1
  store i64 %r5801, ptr %r5802
  %r5803 = load ptr, ptr %r5726
  %r5804 = call ptr @bs_list_join(ptr %r5803, ptr @.str_7)
  store ptr %r5804, ptr %r5805
  %r5806 = load ptr, ptr %r5
  %r5807 = call ptr @bs_record_reuse(ptr %r5806, i64 21)
  %r5808 = load i64, ptr %r5802
  %r5809 = getelementptr inbounds i8, ptr %r5807, i64 16
  store i64 %r5808, ptr %r5809
  %r5810 = load i64, ptr %r5802
  %r5811 = call ptr @bs_int_to_str(i64 %r5810)
  %r5812 = call ptr @bs_str_concat(ptr @.str_1, ptr %r5811)
  %r5813 = call ptr @bs_str_concat(ptr %r5812, ptr @.str_41)
  %r5814 = load ptr, ptr %r5709
  %r5815 = call ptr @bs_str_concat(ptr %r5813, ptr %r5814)
  %r5816 = call ptr @bs_str_concat(ptr %r5815, ptr @.str_42)
  %r5817 = load ptr, ptr %r5692
  %r5818 = call ptr @bs_str_concat(ptr %r5816, ptr %r5817)
  %r5819 = call ptr @bs_str_concat(ptr %r5818, ptr @.str_43)
  %r5820 = load ptr, ptr %r5805
  %r5821 = call ptr @bs_str_concat(ptr %r5819, ptr %r5820)
  %r5822 = call ptr @bs_str_concat(ptr %r5821, ptr @.str_12)
  %r5823 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r5807, ptr %r5822)
  store ptr %r5823, ptr %r5
  %r5824 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r5825 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r5825)
  %r5826 = getelementptr inbounds i8, ptr %r5824, i64 16
  store ptr %r5825, ptr %r5826
  %r5827 = load i64, ptr %r5802
  %r5828 = call ptr @bs_int_to_str(i64 %r5827)
  %r5829 = call ptr @bs_str_concat(ptr @.str_36, ptr %r5828)
  call void @bs_inc_rc(ptr %r5829)
  %r5830 = getelementptr inbounds i8, ptr %r5824, i64 24
  store ptr %r5829, ptr %r5830
  %r5831 = load ptr, ptr %r5709
  call void @bs_inc_rc(ptr %r5831)
  %r5832 = getelementptr inbounds i8, ptr %r5824, i64 32
  store ptr %r5831, ptr %r5832
  %r5833 = load ptr, ptr %r5706
  call void @bs_inc_rc(ptr %r5833)
  %r5834 = getelementptr inbounds i8, ptr %r5824, i64 40
  store ptr %r5833, ptr %r5834
  %r5835 = load ptr, ptr %r5805
  %r5836 = icmp ne ptr %r5835, %r5824
  br i1 %r5836, label %arc_d_1026, label %arc_s_1027
arc_d_1026:
  call void @bs_dec_rc(ptr %r5835)
  br label %arc_s_1027
arc_s_1027:
  %r5837 = load ptr, ptr %r5726
  %r5838 = icmp ne ptr %r5837, %r5824
  br i1 %r5838, label %arc_d_1028, label %arc_s_1029
arc_d_1028:
  call void @bs_dec_rc(ptr %r5837)
  br label %arc_s_1029
arc_s_1029:
  %r5839 = load ptr, ptr %r5724
  %r5840 = icmp ne ptr %r5839, %r5824
  br i1 %r5840, label %arc_d_1030, label %arc_s_1031
arc_d_1030:
  call void @bs_dec_rc(ptr %r5839)
  br label %arc_s_1031
arc_s_1031:
  %r5841 = load ptr, ptr %r5709
  %r5842 = icmp ne ptr %r5841, %r5824
  br i1 %r5842, label %arc_d_1032, label %arc_s_1033
arc_d_1032:
  call void @bs_dec_rc(ptr %r5841)
  br label %arc_s_1033
arc_s_1033:
  %r5843 = load ptr, ptr %r5706
  %r5844 = icmp ne ptr %r5843, %r5824
  br i1 %r5844, label %arc_d_1034, label %arc_s_1035
arc_d_1034:
  call void @bs_dec_rc(ptr %r5843)
  br label %arc_s_1035
arc_s_1035:
  %r5845 = load ptr, ptr %r5692
  %r5846 = icmp ne ptr %r5845, %r5824
  br i1 %r5846, label %arc_d_1036, label %arc_s_1037
arc_d_1036:
  call void @bs_dec_rc(ptr %r5845)
  br label %arc_s_1037
arc_s_1037:
  %r5847 = load ptr, ptr %r5
  %r5848 = icmp ne ptr %r5847, %r5824
  br i1 %r5848, label %arc_d_1038, label %arc_s_1039
arc_d_1038:
  call void @bs_dec_rc(ptr %r5847)
  br label %arc_s_1039
arc_s_1039:
  ret ptr %r5824
if_e_1009:
  br label %if_x_1010
if_x_1010:
  %r5849 = load i64, ptr %r5678
  %r5850 = inttoptr i64 %r5849 to ptr
  %r5851 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r5852 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r5852)
  %r5853 = getelementptr inbounds i8, ptr %r5851, i64 16
  store ptr %r5852, ptr %r5853
  call void @bs_inc_rc(ptr @.str_111)
  %r5854 = getelementptr inbounds i8, ptr %r5851, i64 24
  store ptr @.str_111, ptr %r5854
  call void @bs_inc_rc(ptr @.str_37)
  %r5855 = getelementptr inbounds i8, ptr %r5851, i64 32
  store ptr @.str_37, ptr %r5855
  call void @bs_inc_rc(ptr @.str_57)
  %r5856 = getelementptr inbounds i8, ptr %r5851, i64 40
  store ptr @.str_57, ptr %r5856
  %r5857 = load ptr, ptr %r5
  %r5858 = icmp ne ptr %r5857, %r5851
  br i1 %r5858, label %arc_d_1040, label %arc_s_1041
arc_d_1040:
  call void @bs_dec_rc(ptr %r5857)
  br label %arc_s_1041
arc_s_1041:
  ret ptr %r5851
if_e_986:
  br label %if_x_987
if_x_987:
  %r5859 = load i64, ptr %r5598
  %r5860 = inttoptr i64 %r5859 to ptr
  %r5861 = ptrtoint ptr %r5860 to i64
  store i64 %r5861, ptr %r7
  br label %m_end_1
m_next_984:
  %r5862 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r5863 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r5863)
  %r5864 = getelementptr inbounds i8, ptr %r5862, i64 16
  store ptr %r5863, ptr %r5864
  call void @bs_inc_rc(ptr @.str_111)
  %r5865 = getelementptr inbounds i8, ptr %r5862, i64 24
  store ptr @.str_111, ptr %r5865
  call void @bs_inc_rc(ptr @.str_37)
  %r5866 = getelementptr inbounds i8, ptr %r5862, i64 32
  store ptr @.str_37, ptr %r5866
  call void @bs_inc_rc(ptr @.str_57)
  %r5867 = getelementptr inbounds i8, ptr %r5862, i64 40
  store ptr @.str_57, ptr %r5867
  %r5868 = ptrtoint ptr %r5862 to i64
  store i64 %r5868, ptr %r7
  br label %m_end_1
m_end_1:
  %r5869 = load i64, ptr %r7
  %r5870 = inttoptr i64 %r5869 to ptr
  call void @bs_inc_rc(ptr %r5870)
  %r5871 = load ptr, ptr %r5
  %r5872 = icmp ne ptr %r5871, %r5870
  br i1 %r5872, label %arc_d_1042, label %arc_s_1043
arc_d_1042:
  call void @bs_dec_rc(ptr %r5871)
  br label %arc_s_1043
arc_s_1043:
  ret ptr %r5870
}

define ptr @bs_fn_core_llvm_ir_bs_emit_match_arms(ptr %arg_ctx, ptr %arg_sv, ptr %arg_sll, ptr %arg_sty, ptr %arg_pats, ptr %arg_arms, i64 %arg_idx, ptr %arg_res_slot, ptr %arg_l_end) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r5 = alloca ptr
  %r6 = alloca ptr
  %r7 = alloca i64
  %r8 = alloca ptr
  %r9 = alloca ptr
  %r16 = alloca i64
  %r21 = alloca ptr
  %r39 = alloca ptr
  %r47 = alloca ptr
  %r49 = alloca ptr
  %r53 = alloca i64
  %r57 = alloca ptr
  %r68 = alloca ptr
  %r77 = alloca i64
  %r120 = alloca i64
  %r125 = alloca i64
  %r129 = alloca ptr
  %r133 = alloca ptr
  %r139 = alloca ptr
  %r141 = alloca ptr
  %r142 = alloca i1
  %r150 = alloca i64
  %r158 = alloca ptr
  %r162 = alloca ptr
  %r169 = alloca i64
  %r176 = alloca i64
  %r220 = alloca i1
  %r221 = alloca i1
  %r241 = alloca i64
  %r246 = alloca i64
  %r273 = alloca ptr
  %r274 = alloca ptr
  %r277 = alloca ptr
  %r283 = alloca i64
  %r306 = alloca i64
  %r310 = alloca i64
  %r315 = alloca i64
  %r320 = alloca i64
  %r325 = alloca i64
  %r375 = alloca i64
  %r378 = alloca ptr
  %r381 = alloca ptr
  %r387 = alloca i64
  %r399 = alloca ptr
  %r405 = alloca i64
  %r417 = alloca ptr
  %r424 = alloca ptr
  %r425 = alloca i64
  %r432 = alloca i64
  %r433 = alloca ptr
  %r450 = alloca i64
  %r459 = alloca i1
  %r467 = alloca i64
  %r474 = alloca i64
  %r485 = alloca ptr
  %r514 = alloca ptr
  %r518 = alloca ptr
  %r522 = alloca ptr
  %r523 = alloca i64
  %r537 = alloca ptr
  %r545 = alloca ptr
  %r548 = alloca ptr
  %r552 = alloca i64
  %r557 = alloca i64
  %r562 = alloca i64
  %r567 = alloca i64
  %r599 = alloca ptr
  %r660 = alloca ptr
  %r666 = alloca i1
  %r677 = alloca ptr
  %r686 = alloca i64
  %r725 = alloca ptr
  %r726 = alloca i1
  %r727 = alloca i1
  %r743 = alloca i64
  %r754 = alloca ptr
  %r755 = alloca i1
  %r756 = alloca i1
  %r772 = alloca i64
  %r783 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  store ptr %arg_sv, ptr %r2
  store ptr %arg_sll, ptr %r3
  store ptr %arg_sty, ptr %r4
  store ptr %arg_pats, ptr %r5
  store ptr %arg_arms, ptr %r6
  store i64 %arg_idx, ptr %r7
  store ptr %arg_res_slot, ptr %r8
  store ptr %arg_l_end, ptr %r9
  %r10 = load i64, ptr %r7
  %r11 = load ptr, ptr %r5
  %r12 = getelementptr inbounds i8, ptr %r11, i64 12
  %r13 = load i32, ptr %r12
  %r14 = zext i32 %r13 to i64
  %r15 = icmp sge i64 %r10, %r14
  store i64 0, ptr %r16
  br i1 %r15, label %if_t_1, label %if_e_2
if_t_1:
  %r17 = load ptr, ptr %r1
  %r18 = load ptr, ptr %r9
  %r19 = call ptr @bs_str_concat(ptr @.str_13, ptr %r18)
  %r20 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r17, ptr %r19)
  store ptr %r20, ptr %r21
  %r22 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r23 = load ptr, ptr %r21
  call void @bs_inc_rc(ptr %r23)
  %r24 = getelementptr inbounds i8, ptr %r22, i64 16
  store ptr %r23, ptr %r24
  call void @bs_inc_rc(ptr @.str_3)
  %r25 = getelementptr inbounds i8, ptr %r22, i64 24
  store ptr @.str_3, ptr %r25
  call void @bs_inc_rc(ptr @.str_37)
  %r26 = getelementptr inbounds i8, ptr %r22, i64 32
  store ptr @.str_37, ptr %r26
  call void @bs_inc_rc(ptr @.str_112)
  %r27 = getelementptr inbounds i8, ptr %r22, i64 40
  store ptr @.str_112, ptr %r27
  %r28 = load ptr, ptr %r21
  %r29 = icmp ne ptr %r28, %r22
  br i1 %r29, label %arc_d_4, label %arc_s_5
arc_d_4:
  call void @bs_dec_rc(ptr %r28)
  br label %arc_s_5
arc_s_5:
  ret ptr %r22
if_e_2:
  br label %if_x_3
if_x_3:
  %r30 = load i64, ptr %r16
  %r31 = inttoptr i64 %r30 to ptr
  %r32 = load ptr, ptr %r5
  %r33 = load i64, ptr %r7
  %r34 = getelementptr inbounds i8, ptr %r32, i64 24
  %r35 = load ptr, ptr %r34
  %r36 = getelementptr inbounds i64, ptr %r35, i64 %r33
  %r37 = load i64, ptr %r36
  %r38 = inttoptr i64 %r37 to ptr
  store ptr %r38, ptr %r39
  call void @bs_inc_rc(ptr %r38)
  %r40 = load ptr, ptr %r6
  %r41 = load i64, ptr %r7
  %r42 = getelementptr inbounds i8, ptr %r40, i64 24
  %r43 = load ptr, ptr %r42
  %r44 = getelementptr inbounds i64, ptr %r43, i64 %r41
  %r45 = load i64, ptr %r44
  %r46 = inttoptr i64 %r45 to ptr
  store ptr %r46, ptr %r47
  call void @bs_inc_rc(ptr %r46)
  %r48 = load ptr, ptr %r1
  store ptr %r48, ptr %r49
  call void @bs_inc_rc(ptr %r48)
  %r50 = load ptr, ptr %r39
  %r51 = call i8 @bs_str_eq(ptr %r50, ptr @.str_327)
  %r52 = icmp ne i8 %r51, 0
  store i64 0, ptr %r53
  br i1 %r52, label %if_t_6, label %if_e_7
if_t_6:
  %r54 = load ptr, ptr %r49
  %r55 = load ptr, ptr %r47
  %r56 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r54, ptr %r55)
  store ptr %r56, ptr %r57
  %r58 = load ptr, ptr %r57
  %r59 = getelementptr inbounds i8, ptr %r58, i64 16
  %r60 = load ptr, ptr %r59
  %r61 = load ptr, ptr %r57
  %r62 = getelementptr inbounds i8, ptr %r61, i64 24
  %r63 = load ptr, ptr %r62
  %r64 = load ptr, ptr %r57
  %r65 = getelementptr inbounds i8, ptr %r64, i64 32
  %r66 = load ptr, ptr %r65
  %r67 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r60, ptr %r63, ptr %r66, ptr @.str_37)
  store ptr %r67, ptr %r68
  %r69 = load ptr, ptr %r68
  %r70 = getelementptr inbounds i8, ptr %r69, i64 16
  %r71 = load ptr, ptr %r70
  call void @bs_inc_rc(ptr %r71)
  store ptr %r71, ptr %r49
  %r72 = load ptr, ptr %r49
  %r73 = getelementptr inbounds i8, ptr %r72, i64 96
  %r74 = load i1, ptr %r73
  %r76 = xor i1 %r74, true
  store i64 0, ptr %r77
  br i1 %r76, label %if_t_9, label %if_e_10
if_t_9:
  %r78 = load ptr, ptr %r49
  %r79 = load ptr, ptr %r68
  %r80 = getelementptr inbounds i8, ptr %r79, i64 24
  %r81 = load ptr, ptr %r80
  %r82 = call ptr @bs_str_concat(ptr @.str_107, ptr %r81)
  %r83 = call ptr @bs_str_concat(ptr %r82, ptr @.str_84)
  %r84 = load ptr, ptr %r8
  %r85 = call ptr @bs_str_concat(ptr %r83, ptr %r84)
  %r86 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r78, ptr %r85)
  store ptr %r86, ptr %r49
  %r87 = load ptr, ptr %r49
  %r88 = load ptr, ptr %r9
  %r89 = call ptr @bs_str_concat(ptr @.str_13, ptr %r88)
  %r90 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r87, ptr %r89)
  store ptr %r90, ptr %r49
  store i64 0, ptr %r77
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r91 = load i64, ptr %r77
  %r92 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r93 = load ptr, ptr %r49
  call void @bs_inc_rc(ptr %r93)
  %r94 = getelementptr inbounds i8, ptr %r92, i64 16
  store ptr %r93, ptr %r94
  call void @bs_inc_rc(ptr @.str_3)
  %r95 = getelementptr inbounds i8, ptr %r92, i64 24
  store ptr @.str_3, ptr %r95
  %r96 = load ptr, ptr %r57
  %r97 = getelementptr inbounds i8, ptr %r96, i64 32
  %r98 = load ptr, ptr %r97
  call void @bs_inc_rc(ptr %r98)
  %r99 = getelementptr inbounds i8, ptr %r92, i64 32
  store ptr %r98, ptr %r99
  %r100 = load ptr, ptr %r57
  %r101 = getelementptr inbounds i8, ptr %r100, i64 40
  %r102 = load ptr, ptr %r101
  call void @bs_inc_rc(ptr %r102)
  %r103 = getelementptr inbounds i8, ptr %r92, i64 40
  store ptr %r102, ptr %r103
  %r104 = load ptr, ptr %r68
  %r105 = icmp ne ptr %r104, %r92
  br i1 %r105, label %arc_d_12, label %arc_s_13
arc_d_12:
  call void @bs_dec_rc(ptr %r104)
  br label %arc_s_13
arc_s_13:
  %r106 = load ptr, ptr %r57
  %r107 = icmp ne ptr %r106, %r92
  br i1 %r107, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r106)
  br label %arc_s_15
arc_s_15:
  %r108 = load ptr, ptr %r49
  %r109 = icmp ne ptr %r108, %r92
  br i1 %r109, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r108)
  br label %arc_s_17
arc_s_17:
  %r110 = load ptr, ptr %r47
  %r111 = icmp ne ptr %r110, %r92
  br i1 %r111, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r110)
  br label %arc_s_19
arc_s_19:
  %r112 = load ptr, ptr %r39
  %r113 = icmp ne ptr %r112, %r92
  br i1 %r113, label %arc_d_20, label %arc_s_21
arc_d_20:
  call void @bs_dec_rc(ptr %r112)
  br label %arc_s_21
arc_s_21:
  ret ptr %r92
if_e_7:
  br label %if_x_8
if_x_8:
  %r114 = load i64, ptr %r53
  %r115 = inttoptr i64 %r114 to ptr
  %r116 = load ptr, ptr %r49
  %r117 = getelementptr inbounds i8, ptr %r116, i64 24
  %r118 = load i64, ptr %r117
  %r119 = add i64 %r118, 1
  store i64 %r119, ptr %r120
  %r121 = load ptr, ptr %r49
  %r122 = getelementptr inbounds i8, ptr %r121, i64 24
  %r123 = load i64, ptr %r122
  %r124 = add i64 %r123, 2
  store i64 %r124, ptr %r125
  %r126 = load i64, ptr %r120
  %r127 = call ptr @bs_int_to_str(i64 %r126)
  %r128 = call ptr @bs_str_concat(ptr @.str_328, ptr %r127)
  store ptr %r128, ptr %r129
  %r130 = load i64, ptr %r125
  %r131 = call ptr @bs_int_to_str(i64 %r130)
  %r132 = call ptr @bs_str_concat(ptr @.str_329, ptr %r131)
  store ptr %r132, ptr %r133
  %r134 = load ptr, ptr %r49
  %r135 = call ptr @bs_record_reuse(ptr %r134, i64 21)
  %r136 = load i64, ptr %r125
  %r137 = getelementptr inbounds i8, ptr %r135, i64 24
  store i64 %r136, ptr %r137
  call void @bs_inc_rc(ptr %r135)
  store ptr %r135, ptr %r49
  %r138 = call ptr @bs_list_alloc(i64 0)
  store ptr %r138, ptr %r139
  %r140 = call ptr @bs_list_alloc(i64 0)
  store ptr %r140, ptr %r141
  %r143 = load ptr, ptr %r39
  %r144 = call i8 @bs_str_starts_with(ptr %r143, ptr @.str_330)
  %r145 = icmp ne i8 %r144, 0
  store i1 %r145, ptr %r142
  br i1 %r145, label %sc_rhs_22, label %sc_end_23
sc_rhs_22:
  %r146 = load ptr, ptr %r39
  %r147 = call i8 @bs_str_ends_with(ptr %r146, ptr @.str_330)
  %r148 = icmp ne i8 %r147, 0
  store i1 %r148, ptr %r142
  br label %sc_end_23
sc_end_23:
  %r149 = load i1, ptr %r142
  store i64 0, ptr %r150
  br i1 %r149, label %if_t_24, label %if_e_25
if_t_24:
  %r151 = load ptr, ptr %r39
  %r152 = load ptr, ptr %r39
  %r153 = getelementptr inbounds i8, ptr %r152, i64 12
  %r154 = load i32, ptr %r153
  %r155 = zext i32 %r154 to i64
  %r156 = sub i64 %r155, 1
  %r157 = call ptr @bs_str_slice(ptr %r151, i64 1, i64 %r156)
  store ptr %r157, ptr %r158
  %r159 = load ptr, ptr %r49
  %r160 = load ptr, ptr %r158
  %r161 = call ptr @bs_fn_core_llvm_ir_bs_intern_str(ptr %r159, ptr %r160)
  store ptr %r161, ptr %r162
  %r163 = load ptr, ptr %r162
  %r164 = getelementptr inbounds i8, ptr %r163, i64 16
  %r165 = load ptr, ptr %r164
  %r166 = getelementptr inbounds i8, ptr %r165, i64 16
  %r167 = load i64, ptr %r166
  %r168 = add i64 %r167, 1
  store i64 %r168, ptr %r169
  %r170 = load ptr, ptr %r162
  %r171 = getelementptr inbounds i8, ptr %r170, i64 16
  %r172 = load ptr, ptr %r171
  %r173 = getelementptr inbounds i8, ptr %r172, i64 16
  %r174 = load i64, ptr %r173
  %r175 = add i64 %r174, 2
  store i64 %r175, ptr %r176
  %r177 = load ptr, ptr %r162
  %r178 = getelementptr inbounds i8, ptr %r177, i64 16
  %r179 = load ptr, ptr %r178
  %r180 = call ptr @bs_record_reuse(ptr %r179, i64 21)
  %r181 = load i64, ptr %r176
  %r182 = getelementptr inbounds i8, ptr %r180, i64 16
  store i64 %r181, ptr %r182
  call void @bs_inc_rc(ptr %r180)
  store ptr %r180, ptr %r49
  %r183 = load ptr, ptr %r49
  %r184 = load i64, ptr %r169
  %r185 = call ptr @bs_int_to_str(i64 %r184)
  %r186 = call ptr @bs_str_concat(ptr @.str_1, ptr %r185)
  %r187 = call ptr @bs_str_concat(ptr %r186, ptr @.str_331)
  %r188 = load ptr, ptr %r2
  %r189 = call ptr @bs_str_concat(ptr %r187, ptr %r188)
  %r190 = call ptr @bs_str_concat(ptr %r189, ptr @.str_84)
  %r191 = load ptr, ptr %r162
  %r192 = getelementptr inbounds i8, ptr %r191, i64 24
  %r193 = load ptr, ptr %r192
  %r194 = call ptr @bs_str_concat(ptr %r190, ptr %r193)
  %r195 = call ptr @bs_str_concat(ptr %r194, ptr @.str_12)
  %r196 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r183, ptr %r195)
  store ptr %r196, ptr %r49
  %r197 = load ptr, ptr %r49
  %r198 = load i64, ptr %r176
  %r199 = call ptr @bs_int_to_str(i64 %r198)
  %r200 = call ptr @bs_str_concat(ptr @.str_1, ptr %r199)
  %r201 = call ptr @bs_str_concat(ptr %r200, ptr @.str_130)
  %r202 = load i64, ptr %r169
  %r203 = call ptr @bs_int_to_str(i64 %r202)
  %r204 = call ptr @bs_str_concat(ptr %r201, ptr %r203)
  %r205 = call ptr @bs_str_concat(ptr %r204, ptr @.str_73)
  %r206 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r197, ptr %r205)
  store ptr %r206, ptr %r49
  %r207 = load ptr, ptr %r49
  %r208 = load i64, ptr %r176
  %r209 = call ptr @bs_int_to_str(i64 %r208)
  %r210 = call ptr @bs_str_concat(ptr @.str_8, ptr %r209)
  %r211 = call ptr @bs_str_concat(ptr %r210, ptr @.str_9)
  %r212 = load ptr, ptr %r129
  %r213 = call ptr @bs_str_concat(ptr %r211, ptr %r212)
  %r214 = call ptr @bs_str_concat(ptr %r213, ptr @.str_9)
  %r215 = load ptr, ptr %r133
  %r216 = call ptr @bs_str_concat(ptr %r214, ptr %r215)
  %r217 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r207, ptr %r216)
  store ptr %r217, ptr %r49
  %r218 = load ptr, ptr %r162
  call void @bs_dec_rc(ptr %r218)
  %r219 = load ptr, ptr %r158
  call void @bs_dec_rc(ptr %r219)
  store i64 0, ptr %r150
  br label %if_x_26
if_e_25:
  %r222 = load ptr, ptr %r39
  %r223 = getelementptr inbounds i8, ptr %r222, i64 12
  %r224 = load i32, ptr %r223
  %r225 = zext i32 %r224 to i64
  %r226 = icmp sgt i64 %r225, 0
  store i1 %r226, ptr %r221
  br i1 %r226, label %sc_rhs_27, label %sc_end_28
sc_rhs_27:
  %r227 = load ptr, ptr %r39
  %r228 = add i64 0, 16
  %r229 = getelementptr inbounds i8, ptr %r227, i64 %r228
  %r230 = load i8, ptr %r229
  %r231 = zext i8 %r230 to i64
  %r232 = icmp sge i64 %r231, 48
  store i1 %r232, ptr %r221
  br label %sc_end_28
sc_end_28:
  %r233 = load i1, ptr %r221
  store i1 %r233, ptr %r220
  br i1 %r233, label %sc_rhs_29, label %sc_end_30
sc_rhs_29:
  %r234 = load ptr, ptr %r39
  %r235 = add i64 0, 16
  %r236 = getelementptr inbounds i8, ptr %r234, i64 %r235
  %r237 = load i8, ptr %r236
  %r238 = zext i8 %r237 to i64
  %r239 = icmp sle i64 %r238, 57
  store i1 %r239, ptr %r220
  br label %sc_end_30
sc_end_30:
  %r240 = load i1, ptr %r220
  store i64 0, ptr %r241
  br i1 %r240, label %if_t_31, label %if_e_32
if_t_31:
  %r242 = load ptr, ptr %r49
  %r243 = getelementptr inbounds i8, ptr %r242, i64 16
  %r244 = load i64, ptr %r243
  %r245 = add i64 %r244, 1
  store i64 %r245, ptr %r246
  %r247 = load ptr, ptr %r49
  %r248 = call ptr @bs_record_reuse(ptr %r247, i64 21)
  %r249 = load i64, ptr %r246
  %r250 = getelementptr inbounds i8, ptr %r248, i64 16
  store i64 %r249, ptr %r250
  %r251 = load i64, ptr %r246
  %r252 = call ptr @bs_int_to_str(i64 %r251)
  %r253 = call ptr @bs_str_concat(ptr @.str_1, ptr %r252)
  %r254 = call ptr @bs_str_concat(ptr %r253, ptr @.str_332)
  %r255 = load ptr, ptr %r2
  %r256 = call ptr @bs_str_concat(ptr %r254, ptr %r255)
  %r257 = call ptr @bs_str_concat(ptr %r256, ptr @.str_7)
  %r258 = load ptr, ptr %r39
  %r259 = call ptr @bs_str_concat(ptr %r257, ptr %r258)
  %r260 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r248, ptr %r259)
  store ptr %r260, ptr %r49
  %r261 = load ptr, ptr %r49
  %r262 = load i64, ptr %r246
  %r263 = call ptr @bs_int_to_str(i64 %r262)
  %r264 = call ptr @bs_str_concat(ptr @.str_8, ptr %r263)
  %r265 = call ptr @bs_str_concat(ptr %r264, ptr @.str_9)
  %r266 = load ptr, ptr %r129
  %r267 = call ptr @bs_str_concat(ptr %r265, ptr %r266)
  %r268 = call ptr @bs_str_concat(ptr %r267, ptr @.str_9)
  %r269 = load ptr, ptr %r133
  %r270 = call ptr @bs_str_concat(ptr %r268, ptr %r269)
  %r271 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r261, ptr %r270)
  store ptr %r271, ptr %r49
  store i64 0, ptr %r241
  br label %if_x_33
if_e_32:
  %r272 = load ptr, ptr %r39
  store ptr %r272, ptr %r273
  call void @bs_inc_rc(ptr %r272)
  store ptr @.str_3, ptr %r274
  %r275 = load ptr, ptr %r39
  %r276 = call ptr @bs_str_split(ptr %r275, ptr @.str_43)
  store ptr %r276, ptr %r277
  %r278 = load ptr, ptr %r277
  %r279 = getelementptr inbounds i8, ptr %r278, i64 12
  %r280 = load i32, ptr %r279
  %r281 = zext i32 %r280 to i64
  %r282 = icmp sge i64 %r281, 2
  store i64 0, ptr %r283
  br i1 %r282, label %if_t_34, label %if_e_35
if_t_34:
  %r284 = load ptr, ptr %r277
  %r285 = getelementptr inbounds i8, ptr %r284, i64 24
  %r286 = load ptr, ptr %r285
  %r287 = getelementptr inbounds i64, ptr %r286, i64 0
  %r288 = load i64, ptr %r287
  %r289 = inttoptr i64 %r288 to ptr
  call void @bs_inc_rc(ptr %r289)
  store ptr %r289, ptr %r273
  %r290 = load ptr, ptr %r277
  %r291 = getelementptr inbounds i8, ptr %r290, i64 24
  %r292 = load ptr, ptr %r291
  %r293 = getelementptr inbounds i64, ptr %r292, i64 1
  %r294 = load i64, ptr %r293
  %r295 = inttoptr i64 %r294 to ptr
  %r296 = call ptr @bs_str_replace(ptr %r295, ptr @.str_12, ptr @.str_3)
  store ptr %r296, ptr %r274
  store i64 0, ptr %r283
  br label %if_x_36
if_e_35:
  br label %if_x_36
if_x_36:
  %r297 = load i64, ptr %r283
  %r298 = load ptr, ptr %r49
  %r299 = getelementptr inbounds i8, ptr %r298, i64 144
  %r300 = load ptr, ptr %r299
  %r301 = load ptr, ptr %r273
  %r302 = call ptr @bs_map_get(ptr %r300, ptr %r301)
  %r303 = getelementptr inbounds i8, ptr %r302, i64 16
  %r304 = load i64, ptr %r303
  %r305 = icmp eq i64 %r304, 0
  br i1 %r305, label %coal_fb_37, label %coal_ok_38
coal_fb_37:
  store i64 0, ptr %r306
  br label %coal_end_39
coal_ok_38:
  %r307 = getelementptr inbounds i8, ptr %r302, i64 24
  %r308 = load i64, ptr %r307
  store i64 %r308, ptr %r306
  br label %coal_end_39
coal_end_39:
  %r309 = load i64, ptr %r306
  store i64 %r309, ptr %r310
  %r311 = load ptr, ptr %r49
  %r312 = getelementptr inbounds i8, ptr %r311, i64 16
  %r313 = load i64, ptr %r312
  %r314 = add i64 %r313, 1
  store i64 %r314, ptr %r315
  %r316 = load ptr, ptr %r49
  %r317 = getelementptr inbounds i8, ptr %r316, i64 16
  %r318 = load i64, ptr %r317
  %r319 = add i64 %r318, 2
  store i64 %r319, ptr %r320
  %r321 = load ptr, ptr %r49
  %r322 = getelementptr inbounds i8, ptr %r321, i64 16
  %r323 = load i64, ptr %r322
  %r324 = add i64 %r323, 3
  store i64 %r324, ptr %r325
  %r326 = load ptr, ptr %r49
  %r327 = call ptr @bs_record_reuse(ptr %r326, i64 21)
  %r328 = load i64, ptr %r325
  %r329 = getelementptr inbounds i8, ptr %r327, i64 16
  store i64 %r328, ptr %r329
  call void @bs_inc_rc(ptr %r327)
  store ptr %r327, ptr %r49
  %r330 = load ptr, ptr %r49
  %r331 = load i64, ptr %r315
  %r332 = call ptr @bs_int_to_str(i64 %r331)
  %r333 = call ptr @bs_str_concat(ptr @.str_1, ptr %r332)
  %r334 = call ptr @bs_str_concat(ptr %r333, ptr @.str_18)
  %r335 = load ptr, ptr %r2
  %r336 = call ptr @bs_str_concat(ptr %r334, ptr %r335)
  %r337 = call ptr @bs_str_concat(ptr %r336, ptr @.str_106)
  %r338 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r330, ptr %r337)
  store ptr %r338, ptr %r49
  %r339 = load ptr, ptr %r49
  %r340 = load i64, ptr %r320
  %r341 = call ptr @bs_int_to_str(i64 %r340)
  %r342 = call ptr @bs_str_concat(ptr @.str_1, ptr %r341)
  %r343 = call ptr @bs_str_concat(ptr %r342, ptr @.str_31)
  %r344 = load i64, ptr %r315
  %r345 = call ptr @bs_int_to_str(i64 %r344)
  %r346 = call ptr @bs_str_concat(ptr %r343, ptr %r345)
  %r347 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r339, ptr %r346)
  store ptr %r347, ptr %r49
  %r348 = load ptr, ptr %r49
  %r349 = load i64, ptr %r325
  %r350 = call ptr @bs_int_to_str(i64 %r349)
  %r351 = call ptr @bs_str_concat(ptr @.str_1, ptr %r350)
  %r352 = call ptr @bs_str_concat(ptr %r351, ptr @.str_333)
  %r353 = load i64, ptr %r320
  %r354 = call ptr @bs_int_to_str(i64 %r353)
  %r355 = call ptr @bs_str_concat(ptr %r352, ptr %r354)
  %r356 = call ptr @bs_str_concat(ptr %r355, ptr @.str_7)
  %r357 = load i64, ptr %r310
  %r358 = call ptr @bs_int_to_str(i64 %r357)
  %r359 = call ptr @bs_str_concat(ptr %r356, ptr %r358)
  %r360 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r348, ptr %r359)
  store ptr %r360, ptr %r49
  %r361 = load ptr, ptr %r49
  %r362 = load i64, ptr %r325
  %r363 = call ptr @bs_int_to_str(i64 %r362)
  %r364 = call ptr @bs_str_concat(ptr @.str_8, ptr %r363)
  %r365 = call ptr @bs_str_concat(ptr %r364, ptr @.str_9)
  %r366 = load ptr, ptr %r129
  %r367 = call ptr @bs_str_concat(ptr %r365, ptr %r366)
  %r368 = call ptr @bs_str_concat(ptr %r367, ptr @.str_9)
  %r369 = load ptr, ptr %r133
  %r370 = call ptr @bs_str_concat(ptr %r368, ptr %r369)
  %r371 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r361, ptr %r370)
  store ptr %r371, ptr %r49
  %r372 = load ptr, ptr %r274
  %r373 = call i8 @bs_str_eq(ptr %r372, ptr @.str_3)
  %r374 = icmp eq i8 %r373, 0
  store i64 0, ptr %r375
  br i1 %r374, label %if_t_40, label %if_e_41
if_t_40:
  %r376 = load ptr, ptr %r274
  %r377 = call ptr @bs_str_split(ptr %r376, ptr @.str_59)
  store ptr %r377, ptr %r378
  %r379 = load ptr, ptr %r273
  %r380 = call ptr @bs_str_split(ptr %r379, ptr @.str_85)
  store ptr %r380, ptr %r381
  %r382 = load ptr, ptr %r381
  %r383 = getelementptr inbounds i8, ptr %r382, i64 12
  %r384 = load i32, ptr %r383
  %r385 = zext i32 %r384 to i64
  %r386 = icmp sge i64 %r385, 2
  store i64 0, ptr %r387
  br i1 %r386, label %if_t_43, label %if_e_44
if_t_43:
  %r388 = load ptr, ptr %r381
  %r389 = getelementptr inbounds i8, ptr %r388, i64 24
  %r390 = load ptr, ptr %r389
  %r391 = getelementptr inbounds i64, ptr %r390, i64 0
  %r392 = load i64, ptr %r391
  %r393 = inttoptr i64 %r392 to ptr
  %r394 = ptrtoint ptr %r393 to i64
  store i64 %r394, ptr %r387
  br label %if_x_45
if_e_44:
  %r395 = load ptr, ptr %r4
  %r396 = ptrtoint ptr %r395 to i64
  store i64 %r396, ptr %r387
  br label %if_x_45
if_x_45:
  %r397 = load i64, ptr %r387
  %r398 = inttoptr i64 %r397 to ptr
  store ptr %r398, ptr %r399
  call void @bs_inc_rc(ptr %r398)
  %r400 = load ptr, ptr %r381
  %r401 = getelementptr inbounds i8, ptr %r400, i64 12
  %r402 = load i32, ptr %r401
  %r403 = zext i32 %r402 to i64
  %r404 = icmp sge i64 %r403, 2
  store i64 0, ptr %r405
  br i1 %r404, label %if_t_46, label %if_e_47
if_t_46:
  %r406 = load ptr, ptr %r381
  %r407 = getelementptr inbounds i8, ptr %r406, i64 24
  %r408 = load ptr, ptr %r407
  %r409 = getelementptr inbounds i64, ptr %r408, i64 1
  %r410 = load i64, ptr %r409
  %r411 = inttoptr i64 %r410 to ptr
  %r412 = ptrtoint ptr %r411 to i64
  store i64 %r412, ptr %r405
  br label %if_x_48
if_e_47:
  %r413 = load ptr, ptr %r273
  %r414 = ptrtoint ptr %r413 to i64
  store i64 %r414, ptr %r405
  br label %if_x_48
if_x_48:
  %r415 = load i64, ptr %r405
  %r416 = inttoptr i64 %r415 to ptr
  store ptr %r416, ptr %r417
  call void @bs_inc_rc(ptr %r416)
  %r418 = load ptr, ptr %r49
  %r419 = getelementptr inbounds i8, ptr %r418, i64 136
  %r420 = load ptr, ptr %r419
  %r421 = load ptr, ptr %r399
  %r422 = load ptr, ptr %r417
  %r423 = call ptr @bs_fn_core_llvm_ir_bs_find_variant_payload(ptr %r420, ptr %r421, ptr %r422)
  store ptr %r423, ptr %r424
  store i64 0, ptr %r425
  %r426 = load ptr, ptr %r378
  %r427 = getelementptr inbounds i8, ptr %r426, i64 12
  %r428 = load i32, ptr %r427
  %r429 = zext i32 %r428 to i64
  %r430 = getelementptr inbounds i8, ptr %r426, i64 24
  %r431 = load ptr, ptr %r430
  store i64 0, ptr %r432
  br label %f_c_49
f_c_49:
  %r434 = load i64, ptr %r432
  %r435 = icmp slt i64 %r434, %r429
  br i1 %r435, label %f_b_50, label %f_e_52
f_b_50:
  %r436 = getelementptr inbounds i64, ptr %r431, i64 %r434
  %r437 = load i64, ptr %r436
  %r438 = inttoptr i64 %r437 to ptr
  store ptr %r438, ptr %r433
  %r439 = load ptr, ptr %r139
  %r440 = load ptr, ptr %r433
  %r441 = call ptr @bs_str_trim(ptr %r440)
  call void @bs_inc_rc(ptr %r441)
  %r442 = ptrtoint ptr %r441 to i64
  %r443 = call ptr @bs_list_push(ptr %r439, i64 %r442)
  store ptr %r443, ptr %r139
  %r444 = load i64, ptr %r425
  %r445 = load ptr, ptr %r424
  %r446 = getelementptr inbounds i8, ptr %r445, i64 12
  %r447 = load i32, ptr %r446
  %r448 = zext i32 %r447 to i64
  %r449 = icmp slt i64 %r444, %r448
  store i64 0, ptr %r450
  br i1 %r449, label %if_t_53, label %if_e_54
if_t_53:
  %r451 = load ptr, ptr %r424
  %r452 = load i64, ptr %r425
  %r453 = getelementptr inbounds i8, ptr %r451, i64 24
  %r454 = load ptr, ptr %r453
  %r455 = getelementptr inbounds i64, ptr %r454, i64 %r452
  %r456 = load i64, ptr %r455
  %r457 = inttoptr i64 %r456 to ptr
  %r458 = ptrtoint ptr %r457 to i64
  store i64 %r458, ptr %r450
  br label %if_x_55
if_e_54:
  %r460 = load ptr, ptr %r417
  %r461 = call i8 @bs_str_eq(ptr %r460, ptr @.str_334)
  %r462 = icmp ne i8 %r461, 0
  store i1 %r462, ptr %r459
  br i1 %r462, label %sc_end_57, label %sc_rhs_56
sc_rhs_56:
  %r463 = load ptr, ptr %r417
  %r464 = call i8 @bs_str_eq(ptr %r463, ptr @.str_335)
  %r465 = icmp ne i8 %r464, 0
  store i1 %r465, ptr %r459
  br label %sc_end_57
sc_end_57:
  %r466 = load i1, ptr %r459
  store i64 0, ptr %r467
  br i1 %r466, label %if_t_58, label %if_e_59
if_t_58:
  %r468 = load ptr, ptr %r4
  %r469 = call ptr @bs_fn_core_llvm_ir_bs_opt_res_inner(ptr %r468)
  %r470 = ptrtoint ptr %r469 to i64
  store i64 %r470, ptr %r467
  br label %if_x_60
if_e_59:
  %r471 = load ptr, ptr %r417
  %r472 = call i8 @bs_str_eq(ptr %r471, ptr @.str_336)
  %r473 = icmp ne i8 %r472, 0
  store i64 0, ptr %r474
  br i1 %r473, label %if_t_61, label %if_e_62
if_t_61:
  %r475 = ptrtoint ptr @.str_60 to i64
  store i64 %r475, ptr %r474
  br label %if_x_63
if_e_62:
  %r476 = ptrtoint ptr @.str_57 to i64
  store i64 %r476, ptr %r474
  br label %if_x_63
if_x_63:
  %r477 = load i64, ptr %r474
  %r478 = inttoptr i64 %r477 to ptr
  %r479 = ptrtoint ptr %r478 to i64
  store i64 %r479, ptr %r467
  br label %if_x_60
if_x_60:
  %r480 = load i64, ptr %r467
  %r481 = inttoptr i64 %r480 to ptr
  %r482 = ptrtoint ptr %r481 to i64
  store i64 %r482, ptr %r450
  br label %if_x_55
if_x_55:
  %r483 = load i64, ptr %r450
  %r484 = inttoptr i64 %r483 to ptr
  store ptr %r484, ptr %r485
  call void @bs_inc_rc(ptr %r484)
  %r486 = load ptr, ptr %r141
  %r487 = load ptr, ptr %r485
  call void @bs_inc_rc(ptr %r487)
  %r488 = ptrtoint ptr %r487 to i64
  %r489 = call ptr @bs_list_push(ptr %r486, i64 %r488)
  store ptr %r489, ptr %r141
  %r490 = load i64, ptr %r425
  %r491 = add i64 %r490, 1
  store i64 %r491, ptr %r425
  %r492 = load ptr, ptr %r485
  call void @bs_dec_rc(ptr %r492)
  br label %f_s_51
f_s_51:
  %r493 = add i64 %r434, 1
  store i64 %r493, ptr %r432
  br label %f_c_49
f_e_52:
  %r494 = load ptr, ptr %r424
  call void @bs_dec_rc(ptr %r494)
  %r495 = load ptr, ptr %r417
  call void @bs_dec_rc(ptr %r495)
  %r496 = load ptr, ptr %r399
  call void @bs_dec_rc(ptr %r496)
  %r497 = load ptr, ptr %r381
  call void @bs_dec_rc(ptr %r497)
  %r498 = load ptr, ptr %r378
  call void @bs_dec_rc(ptr %r498)
  store i64 0, ptr %r375
  br label %if_x_42
if_e_41:
  br label %if_x_42
if_x_42:
  %r499 = load i64, ptr %r375
  %r500 = load ptr, ptr %r277
  call void @bs_dec_rc(ptr %r500)
  %r501 = load ptr, ptr %r273
  call void @bs_dec_rc(ptr %r501)
  store i64 %r499, ptr %r241
  br label %if_x_33
if_x_33:
  %r502 = load i64, ptr %r241
  store i64 %r502, ptr %r150
  br label %if_x_26
if_x_26:
  %r503 = load i64, ptr %r150
  %r504 = load ptr, ptr %r49
  %r505 = load ptr, ptr %r129
  %r506 = call ptr @bs_str_concat(ptr %r505, ptr @.str_10)
  %r507 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r504, ptr %r506)
  store ptr %r507, ptr %r49
  %r508 = load ptr, ptr %r49
  %r509 = call ptr @bs_record_reuse(ptr %r508, i64 21)
  %r510 = getelementptr inbounds i8, ptr %r509, i64 96
  store i1 false, ptr %r510
  call void @bs_inc_rc(ptr %r509)
  store ptr %r509, ptr %r49
  %r511 = load ptr, ptr %r49
  %r512 = getelementptr inbounds i8, ptr %r511, i64 64
  %r513 = load ptr, ptr %r512
  store ptr %r513, ptr %r514
  call void @bs_inc_rc(ptr %r513)
  %r515 = load ptr, ptr %r49
  %r516 = getelementptr inbounds i8, ptr %r515, i64 72
  %r517 = load ptr, ptr %r516
  store ptr %r517, ptr %r518
  call void @bs_inc_rc(ptr %r517)
  %r519 = load ptr, ptr %r49
  %r520 = getelementptr inbounds i8, ptr %r519, i64 80
  %r521 = load ptr, ptr %r520
  store ptr %r521, ptr %r522
  call void @bs_inc_rc(ptr %r521)
  store i64 0, ptr %r523
  br label %w_c_64
w_c_64:
  %r524 = load i64, ptr %r523
  %r525 = load ptr, ptr %r139
  %r526 = getelementptr inbounds i8, ptr %r525, i64 12
  %r527 = load i32, ptr %r526
  %r528 = zext i32 %r527 to i64
  %r529 = icmp slt i64 %r524, %r528
  br i1 %r529, label %w_b_65, label %w_e_66
w_b_65:
  %r530 = load ptr, ptr %r139
  %r531 = load i64, ptr %r523
  %r532 = getelementptr inbounds i8, ptr %r530, i64 24
  %r533 = load ptr, ptr %r532
  %r534 = getelementptr inbounds i64, ptr %r533, i64 %r531
  %r535 = load i64, ptr %r534
  %r536 = inttoptr i64 %r535 to ptr
  store ptr %r536, ptr %r537
  call void @bs_inc_rc(ptr %r536)
  %r538 = load ptr, ptr %r141
  %r539 = load i64, ptr %r523
  %r540 = getelementptr inbounds i8, ptr %r538, i64 24
  %r541 = load ptr, ptr %r540
  %r542 = getelementptr inbounds i64, ptr %r541, i64 %r539
  %r543 = load i64, ptr %r542
  %r544 = inttoptr i64 %r543 to ptr
  store ptr %r544, ptr %r545
  call void @bs_inc_rc(ptr %r544)
  %r546 = load ptr, ptr %r545
  %r547 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r546)
  store ptr %r547, ptr %r548
  %r549 = load i64, ptr %r523
  %r550 = mul i64 %r549, 8
  %r551 = add i64 24, %r550
  store i64 %r551, ptr %r552
  %r553 = load ptr, ptr %r49
  %r554 = getelementptr inbounds i8, ptr %r553, i64 16
  %r555 = load i64, ptr %r554
  %r556 = add i64 %r555, 1
  store i64 %r556, ptr %r557
  %r558 = load ptr, ptr %r49
  %r559 = getelementptr inbounds i8, ptr %r558, i64 16
  %r560 = load i64, ptr %r559
  %r561 = add i64 %r560, 2
  store i64 %r561, ptr %r562
  %r563 = load ptr, ptr %r49
  %r564 = getelementptr inbounds i8, ptr %r563, i64 16
  %r565 = load i64, ptr %r564
  %r566 = add i64 %r565, 3
  store i64 %r566, ptr %r567
  %r568 = load ptr, ptr %r49
  %r569 = call ptr @bs_record_reuse(ptr %r568, i64 21)
  %r570 = load i64, ptr %r567
  %r571 = getelementptr inbounds i8, ptr %r569, i64 16
  store i64 %r570, ptr %r571
  call void @bs_inc_rc(ptr %r569)
  store ptr %r569, ptr %r49
  %r572 = load ptr, ptr %r49
  %r573 = load i64, ptr %r557
  %r574 = call ptr @bs_int_to_str(i64 %r573)
  %r575 = call ptr @bs_str_concat(ptr @.str_1, ptr %r574)
  %r576 = call ptr @bs_str_concat(ptr %r575, ptr @.str_18)
  %r577 = load ptr, ptr %r2
  %r578 = call ptr @bs_str_concat(ptr %r576, ptr %r577)
  %r579 = call ptr @bs_str_concat(ptr %r578, ptr @.str_47)
  %r580 = load i64, ptr %r552
  %r581 = call ptr @bs_int_to_str(i64 %r580)
  %r582 = call ptr @bs_str_concat(ptr %r579, ptr %r581)
  %r583 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r572, ptr %r582)
  store ptr %r583, ptr %r49
  %r584 = load ptr, ptr %r49
  %r585 = load i64, ptr %r562
  %r586 = call ptr @bs_int_to_str(i64 %r585)
  %r587 = call ptr @bs_str_concat(ptr @.str_1, ptr %r586)
  %r588 = call ptr @bs_str_concat(ptr %r587, ptr @.str_31)
  %r589 = load i64, ptr %r557
  %r590 = call ptr @bs_int_to_str(i64 %r589)
  %r591 = call ptr @bs_str_concat(ptr %r588, ptr %r590)
  %r592 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r584, ptr %r591)
  store ptr %r592, ptr %r49
  %r593 = load ptr, ptr %r49
  %r594 = load i64, ptr %r562
  %r595 = call ptr @bs_int_to_str(i64 %r594)
  %r596 = call ptr @bs_str_concat(ptr @.str_36, ptr %r595)
  %r597 = load ptr, ptr %r548
  %r598 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r593, ptr %r596, ptr @.str_37, ptr %r597)
  store ptr %r598, ptr %r599
  %r600 = load ptr, ptr %r599
  %r601 = getelementptr inbounds i8, ptr %r600, i64 16
  %r602 = load ptr, ptr %r601
  %r603 = load i64, ptr %r567
  %r604 = call ptr @bs_int_to_str(i64 %r603)
  %r605 = call ptr @bs_str_concat(ptr @.str_1, ptr %r604)
  %r606 = call ptr @bs_str_concat(ptr %r605, ptr @.str_38)
  %r607 = load ptr, ptr %r548
  %r608 = call ptr @bs_str_concat(ptr %r606, ptr %r607)
  %r609 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r602, ptr %r608)
  store ptr %r609, ptr %r49
  %r610 = load ptr, ptr %r49
  %r611 = load ptr, ptr %r548
  %r612 = call ptr @bs_str_concat(ptr @.str_39, ptr %r611)
  %r613 = call ptr @bs_str_concat(ptr %r612, ptr @.str_40)
  %r614 = load ptr, ptr %r599
  %r615 = getelementptr inbounds i8, ptr %r614, i64 24
  %r616 = load ptr, ptr %r615
  %r617 = call ptr @bs_str_concat(ptr %r613, ptr %r616)
  %r618 = call ptr @bs_str_concat(ptr %r617, ptr @.str_30)
  %r619 = load i64, ptr %r567
  %r620 = call ptr @bs_int_to_str(i64 %r619)
  %r621 = call ptr @bs_str_concat(ptr %r618, ptr %r620)
  %r622 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r610, ptr %r621)
  store ptr %r622, ptr %r49
  %r623 = load ptr, ptr %r49
  %r624 = call ptr @bs_record_reuse(ptr %r623, i64 21)
  %r625 = load ptr, ptr %r49
  %r626 = getelementptr inbounds i8, ptr %r625, i64 64
  %r627 = load ptr, ptr %r626
  %r628 = load ptr, ptr %r537
  %r629 = load i64, ptr %r567
  %r630 = call ptr @bs_int_to_str(i64 %r629)
  %r631 = call ptr @bs_str_concat(ptr @.str_36, ptr %r630)
  call void @bs_inc_rc(ptr %r631)
  %r632 = ptrtoint ptr %r631 to i64
  %r633 = call ptr @bs_map_set(ptr %r627, ptr %r628, i64 %r632)
  call void @bs_inc_rc(ptr %r633)
  %r634 = getelementptr inbounds i8, ptr %r624, i64 64
  store ptr %r633, ptr %r634
  %r635 = load ptr, ptr %r49
  %r636 = getelementptr inbounds i8, ptr %r635, i64 72
  %r637 = load ptr, ptr %r636
  %r638 = load ptr, ptr %r537
  %r639 = load ptr, ptr %r548
  call void @bs_inc_rc(ptr %r639)
  %r640 = ptrtoint ptr %r639 to i64
  %r641 = call ptr @bs_map_set(ptr %r637, ptr %r638, i64 %r640)
  call void @bs_inc_rc(ptr %r641)
  %r642 = getelementptr inbounds i8, ptr %r624, i64 72
  store ptr %r641, ptr %r642
  %r643 = load ptr, ptr %r49
  %r644 = getelementptr inbounds i8, ptr %r643, i64 80
  %r645 = load ptr, ptr %r644
  %r646 = load ptr, ptr %r537
  %r647 = load ptr, ptr %r545
  call void @bs_inc_rc(ptr %r647)
  %r648 = ptrtoint ptr %r647 to i64
  %r649 = call ptr @bs_map_set(ptr %r645, ptr %r646, i64 %r648)
  call void @bs_inc_rc(ptr %r649)
  %r650 = getelementptr inbounds i8, ptr %r624, i64 80
  store ptr %r649, ptr %r650
  call void @bs_inc_rc(ptr %r624)
  store ptr %r624, ptr %r49
  %r651 = load i64, ptr %r523
  %r652 = add i64 %r651, 1
  store i64 %r652, ptr %r523
  %r653 = load ptr, ptr %r599
  call void @bs_dec_rc(ptr %r653)
  %r654 = load ptr, ptr %r548
  call void @bs_dec_rc(ptr %r654)
  %r655 = load ptr, ptr %r545
  call void @bs_dec_rc(ptr %r655)
  %r656 = load ptr, ptr %r537
  call void @bs_dec_rc(ptr %r656)
  br label %w_c_64
w_e_66:
  %r657 = load ptr, ptr %r49
  %r658 = load ptr, ptr %r47
  %r659 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r657, ptr %r658)
  store ptr %r659, ptr %r660
  %r661 = load ptr, ptr %r660
  %r662 = getelementptr inbounds i8, ptr %r661, i64 16
  %r663 = load ptr, ptr %r662
  %r664 = getelementptr inbounds i8, ptr %r663, i64 96
  %r665 = load i1, ptr %r664
  store i1 %r665, ptr %r666
  %r667 = load ptr, ptr %r660
  %r668 = getelementptr inbounds i8, ptr %r667, i64 16
  %r669 = load ptr, ptr %r668
  %r670 = load ptr, ptr %r660
  %r671 = getelementptr inbounds i8, ptr %r670, i64 24
  %r672 = load ptr, ptr %r671
  %r673 = load ptr, ptr %r660
  %r674 = getelementptr inbounds i8, ptr %r673, i64 32
  %r675 = load ptr, ptr %r674
  %r676 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r669, ptr %r672, ptr %r675, ptr @.str_37)
  store ptr %r676, ptr %r677
  %r678 = load ptr, ptr %r677
  %r679 = getelementptr inbounds i8, ptr %r678, i64 16
  %r680 = load ptr, ptr %r679
  call void @bs_inc_rc(ptr %r680)
  store ptr %r680, ptr %r49
  %r681 = load ptr, ptr %r49
  %r682 = getelementptr inbounds i8, ptr %r681, i64 96
  %r683 = load i1, ptr %r682
  %r685 = xor i1 %r683, true
  store i64 0, ptr %r686
  br i1 %r685, label %if_t_67, label %if_e_68
if_t_67:
  %r687 = load ptr, ptr %r49
  %r688 = load ptr, ptr %r677
  %r689 = getelementptr inbounds i8, ptr %r688, i64 24
  %r690 = load ptr, ptr %r689
  %r691 = call ptr @bs_str_concat(ptr @.str_107, ptr %r690)
  %r692 = call ptr @bs_str_concat(ptr %r691, ptr @.str_84)
  %r693 = load ptr, ptr %r8
  %r694 = call ptr @bs_str_concat(ptr %r692, ptr %r693)
  %r695 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r687, ptr %r694)
  store ptr %r695, ptr %r49
  %r696 = load ptr, ptr %r49
  %r697 = load ptr, ptr %r9
  %r698 = call ptr @bs_str_concat(ptr @.str_13, ptr %r697)
  %r699 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r696, ptr %r698)
  store ptr %r699, ptr %r49
  store i64 0, ptr %r686
  br label %if_x_69
if_e_68:
  br label %if_x_69
if_x_69:
  %r700 = load i64, ptr %r686
  %r701 = load ptr, ptr %r49
  %r702 = call ptr @bs_record_reuse(ptr %r701, i64 21)
  %r703 = load ptr, ptr %r514
  call void @bs_inc_rc(ptr %r703)
  %r704 = getelementptr inbounds i8, ptr %r702, i64 64
  store ptr %r703, ptr %r704
  %r705 = load ptr, ptr %r518
  call void @bs_inc_rc(ptr %r705)
  %r706 = getelementptr inbounds i8, ptr %r702, i64 72
  store ptr %r705, ptr %r706
  %r707 = load ptr, ptr %r522
  call void @bs_inc_rc(ptr %r707)
  %r708 = getelementptr inbounds i8, ptr %r702, i64 80
  store ptr %r707, ptr %r708
  %r709 = getelementptr inbounds i8, ptr %r702, i64 96
  store i1 false, ptr %r709
  call void @bs_inc_rc(ptr %r702)
  store ptr %r702, ptr %r49
  %r710 = load ptr, ptr %r49
  %r711 = load ptr, ptr %r133
  %r712 = call ptr @bs_str_concat(ptr %r711, ptr @.str_10)
  %r713 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r710, ptr %r712)
  store ptr %r713, ptr %r49
  %r714 = load ptr, ptr %r49
  %r715 = load ptr, ptr %r2
  %r716 = load ptr, ptr %r3
  %r717 = load ptr, ptr %r4
  %r718 = load ptr, ptr %r5
  %r719 = load ptr, ptr %r6
  %r720 = load i64, ptr %r7
  %r721 = add i64 %r720, 1
  %r722 = load ptr, ptr %r8
  %r723 = load ptr, ptr %r9
  %r724 = call ptr @bs_fn_core_llvm_ir_bs_emit_match_arms(ptr %r714, ptr %r715, ptr %r716, ptr %r717, ptr %r718, ptr %r719, i64 %r721, ptr %r722, ptr %r723)
  store ptr %r724, ptr %r725
  %r728 = load i1, ptr %r666
  %r730 = xor i1 %r728, true
  store i1 %r730, ptr %r727
  br i1 %r730, label %sc_rhs_70, label %sc_end_71
sc_rhs_70:
  %r731 = load ptr, ptr %r660
  %r732 = getelementptr inbounds i8, ptr %r731, i64 40
  %r733 = load ptr, ptr %r732
  %r734 = call i8 @bs_str_eq(ptr %r733, ptr @.str_3)
  %r735 = icmp eq i8 %r734, 0
  store i1 %r735, ptr %r727
  br label %sc_end_71
sc_end_71:
  %r736 = load i1, ptr %r727
  store i1 %r736, ptr %r726
  br i1 %r736, label %sc_rhs_72, label %sc_end_73
sc_rhs_72:
  %r737 = load ptr, ptr %r660
  %r738 = getelementptr inbounds i8, ptr %r737, i64 40
  %r739 = load ptr, ptr %r738
  %r740 = call i8 @bs_str_eq(ptr %r739, ptr @.str_112)
  %r741 = icmp eq i8 %r740, 0
  store i1 %r741, ptr %r726
  br label %sc_end_73
sc_end_73:
  %r742 = load i1, ptr %r726
  store i64 0, ptr %r743
  br i1 %r742, label %if_t_74, label %if_e_75
if_t_74:
  %r744 = load ptr, ptr %r660
  %r745 = getelementptr inbounds i8, ptr %r744, i64 32
  %r746 = load ptr, ptr %r745
  %r747 = ptrtoint ptr %r746 to i64
  store i64 %r747, ptr %r743
  br label %if_x_76
if_e_75:
  %r748 = load ptr, ptr %r725
  %r749 = getelementptr inbounds i8, ptr %r748, i64 32
  %r750 = load ptr, ptr %r749
  %r751 = ptrtoint ptr %r750 to i64
  store i64 %r751, ptr %r743
  br label %if_x_76
if_x_76:
  %r752 = load i64, ptr %r743
  %r753 = inttoptr i64 %r752 to ptr
  store ptr %r753, ptr %r754
  call void @bs_inc_rc(ptr %r753)
  %r757 = load i1, ptr %r666
  %r759 = xor i1 %r757, true
  store i1 %r759, ptr %r756
  br i1 %r759, label %sc_rhs_77, label %sc_end_78
sc_rhs_77:
  %r760 = load ptr, ptr %r660
  %r761 = getelementptr inbounds i8, ptr %r760, i64 40
  %r762 = load ptr, ptr %r761
  %r763 = call i8 @bs_str_eq(ptr %r762, ptr @.str_3)
  %r764 = icmp eq i8 %r763, 0
  store i1 %r764, ptr %r756
  br label %sc_end_78
sc_end_78:
  %r765 = load i1, ptr %r756
  store i1 %r765, ptr %r755
  br i1 %r765, label %sc_rhs_79, label %sc_end_80
sc_rhs_79:
  %r766 = load ptr, ptr %r660
  %r767 = getelementptr inbounds i8, ptr %r766, i64 40
  %r768 = load ptr, ptr %r767
  %r769 = call i8 @bs_str_eq(ptr %r768, ptr @.str_112)
  %r770 = icmp eq i8 %r769, 0
  store i1 %r770, ptr %r755
  br label %sc_end_80
sc_end_80:
  %r771 = load i1, ptr %r755
  store i64 0, ptr %r772
  br i1 %r771, label %if_t_81, label %if_e_82
if_t_81:
  %r773 = load ptr, ptr %r660
  %r774 = getelementptr inbounds i8, ptr %r773, i64 40
  %r775 = load ptr, ptr %r774
  %r776 = ptrtoint ptr %r775 to i64
  store i64 %r776, ptr %r772
  br label %if_x_83
if_e_82:
  %r777 = load ptr, ptr %r725
  %r778 = getelementptr inbounds i8, ptr %r777, i64 40
  %r779 = load ptr, ptr %r778
  %r780 = ptrtoint ptr %r779 to i64
  store i64 %r780, ptr %r772
  br label %if_x_83
if_x_83:
  %r781 = load i64, ptr %r772
  %r782 = inttoptr i64 %r781 to ptr
  store ptr %r782, ptr %r783
  call void @bs_inc_rc(ptr %r782)
  %r784 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r785 = load ptr, ptr %r725
  %r786 = getelementptr inbounds i8, ptr %r785, i64 16
  %r787 = load ptr, ptr %r786
  call void @bs_inc_rc(ptr %r787)
  %r788 = getelementptr inbounds i8, ptr %r784, i64 16
  store ptr %r787, ptr %r788
  call void @bs_inc_rc(ptr @.str_3)
  %r789 = getelementptr inbounds i8, ptr %r784, i64 24
  store ptr @.str_3, ptr %r789
  %r790 = load ptr, ptr %r754
  call void @bs_inc_rc(ptr %r790)
  %r791 = getelementptr inbounds i8, ptr %r784, i64 32
  store ptr %r790, ptr %r791
  %r792 = load ptr, ptr %r783
  call void @bs_inc_rc(ptr %r792)
  %r793 = getelementptr inbounds i8, ptr %r784, i64 40
  store ptr %r792, ptr %r793
  %r794 = load ptr, ptr %r783
  %r795 = icmp ne ptr %r794, %r784
  br i1 %r795, label %arc_d_84, label %arc_s_85
arc_d_84:
  call void @bs_dec_rc(ptr %r794)
  br label %arc_s_85
arc_s_85:
  %r796 = load ptr, ptr %r754
  %r797 = icmp ne ptr %r796, %r784
  br i1 %r797, label %arc_d_86, label %arc_s_87
arc_d_86:
  call void @bs_dec_rc(ptr %r796)
  br label %arc_s_87
arc_s_87:
  %r798 = load ptr, ptr %r725
  %r799 = icmp ne ptr %r798, %r784
  br i1 %r799, label %arc_d_88, label %arc_s_89
arc_d_88:
  call void @bs_dec_rc(ptr %r798)
  br label %arc_s_89
arc_s_89:
  %r800 = load ptr, ptr %r677
  %r801 = icmp ne ptr %r800, %r784
  br i1 %r801, label %arc_d_90, label %arc_s_91
arc_d_90:
  call void @bs_dec_rc(ptr %r800)
  br label %arc_s_91
arc_s_91:
  %r802 = load ptr, ptr %r660
  %r803 = icmp ne ptr %r802, %r784
  br i1 %r803, label %arc_d_92, label %arc_s_93
arc_d_92:
  call void @bs_dec_rc(ptr %r802)
  br label %arc_s_93
arc_s_93:
  %r804 = load ptr, ptr %r522
  %r805 = icmp ne ptr %r804, %r784
  br i1 %r805, label %arc_d_94, label %arc_s_95
arc_d_94:
  call void @bs_dec_rc(ptr %r804)
  br label %arc_s_95
arc_s_95:
  %r806 = load ptr, ptr %r518
  %r807 = icmp ne ptr %r806, %r784
  br i1 %r807, label %arc_d_96, label %arc_s_97
arc_d_96:
  call void @bs_dec_rc(ptr %r806)
  br label %arc_s_97
arc_s_97:
  %r808 = load ptr, ptr %r514
  %r809 = icmp ne ptr %r808, %r784
  br i1 %r809, label %arc_d_98, label %arc_s_99
arc_d_98:
  call void @bs_dec_rc(ptr %r808)
  br label %arc_s_99
arc_s_99:
  %r810 = load ptr, ptr %r141
  %r811 = icmp ne ptr %r810, %r784
  br i1 %r811, label %arc_d_100, label %arc_s_101
arc_d_100:
  call void @bs_dec_rc(ptr %r810)
  br label %arc_s_101
arc_s_101:
  %r812 = load ptr, ptr %r139
  %r813 = icmp ne ptr %r812, %r784
  br i1 %r813, label %arc_d_102, label %arc_s_103
arc_d_102:
  call void @bs_dec_rc(ptr %r812)
  br label %arc_s_103
arc_s_103:
  %r814 = load ptr, ptr %r49
  %r815 = icmp ne ptr %r814, %r784
  br i1 %r815, label %arc_d_104, label %arc_s_105
arc_d_104:
  call void @bs_dec_rc(ptr %r814)
  br label %arc_s_105
arc_s_105:
  %r816 = load ptr, ptr %r47
  %r817 = icmp ne ptr %r816, %r784
  br i1 %r817, label %arc_d_106, label %arc_s_107
arc_d_106:
  call void @bs_dec_rc(ptr %r816)
  br label %arc_s_107
arc_s_107:
  %r818 = load ptr, ptr %r39
  %r819 = icmp ne ptr %r818, %r784
  br i1 %r819, label %arc_d_108, label %arc_s_109
arc_d_108:
  call void @bs_dec_rc(ptr %r818)
  br label %arc_s_109
arc_s_109:
  ret ptr %r784
}

define ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %arg_ctx, ptr %arg_e) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca i64
  %r12 = alloca i64
  %r27 = alloca ptr
  %r42 = alloca i1
  %r44 = alloca i64
  %r46 = alloca i64
  %r51 = alloca ptr
  %r80 = alloca ptr
  %r91 = alloca ptr
  %r93 = alloca i64
  %r100 = alloca i64
  %r109 = alloca ptr
  %r114 = alloca ptr
  %r123 = alloca ptr
  %r128 = alloca ptr
  %r137 = alloca ptr
  %r142 = alloca ptr
  %r147 = alloca i64
  %r189 = alloca i64
  %r198 = alloca i64
  %r202 = alloca i64
  %r211 = alloca ptr
  %r216 = alloca ptr
  %r243 = alloca ptr
  %r247 = alloca ptr
  %r249 = alloca i64
  %r253 = alloca ptr
  %r260 = alloca i64
  %r270 = alloca i64
  %r279 = alloca ptr
  %r286 = alloca i64
  %r325 = alloca i64
  %r381 = alloca ptr
  %r385 = alloca ptr
  %r389 = alloca ptr
  %r391 = alloca i64
  %r392 = alloca i1
  %r400 = alloca i64
  %r405 = alloca i64
  %r409 = alloca ptr
  %r421 = alloca ptr
  %r432 = alloca ptr
  %r448 = alloca i64
  %r453 = alloca i64
  %r457 = alloca ptr
  %r461 = alloca ptr
  %r469 = alloca i64
  %r502 = alloca ptr
  %r513 = alloca ptr
  %r537 = alloca i64
  %r573 = alloca ptr
  %r579 = alloca ptr
  %r583 = alloca i1
  %r587 = alloca i1
  %r600 = alloca i64
  %r609 = alloca ptr
  %r620 = alloca ptr
  %r627 = alloca i64
  %r670 = alloca i1
  %r671 = alloca i1
  %r679 = alloca i1
  %r692 = alloca i64
  %r701 = alloca ptr
  %r712 = alloca ptr
  %r719 = alloca i64
  %r726 = alloca i64
  %r730 = alloca i64
  %r735 = alloca ptr
  %r805 = alloca ptr
  %r812 = alloca i64
  %r819 = alloca i1
  %r820 = alloca i1
  %r821 = alloca i1
  %r822 = alloca i1
  %r823 = alloca i1
  %r847 = alloca i1
  %r853 = alloca i64
  %r855 = alloca i64
  %r888 = alloca i64
  %r948 = alloca ptr
  %r968 = alloca i64
  %r976 = alloca ptr
  %r978 = alloca i64
  %r986 = alloca ptr
  %r1019 = alloca ptr
  %r1023 = alloca ptr
  %r1025 = alloca i64
  %r1027 = alloca i64
  %r1033 = alloca ptr
  %r1035 = alloca i64
  %r1040 = alloca ptr
  %r1047 = alloca i64
  %r1056 = alloca i64
  %r1060 = alloca i64
  %r1074 = alloca i64
  %r1081 = alloca ptr
  %r1092 = alloca ptr
  %r1102 = alloca ptr
  %r1106 = alloca i64
  %r1110 = alloca ptr
  %r1113 = alloca ptr
  %r1117 = alloca i64
  %r1124 = alloca i64
  %r1131 = alloca i64
  %r1194 = alloca ptr
  %r1196 = alloca i64
  %r1201 = alloca i64
  %r1206 = alloca i64
  %r1210 = alloca ptr
  %r1223 = alloca ptr
  %r1226 = alloca i64
  %r1231 = alloca i64
  %r1236 = alloca i64
  %r1240 = alloca ptr
  %r1262 = alloca i64
  %r1275 = alloca ptr
  %r1281 = alloca i64
  %r1291 = alloca i64
  %r1308 = alloca ptr
  %r1315 = alloca i64
  %r1367 = alloca ptr
  %r1371 = alloca ptr
  %r1373 = alloca i64
  %r1377 = alloca ptr
  %r1388 = alloca ptr
  %r1394 = alloca ptr
  %r1405 = alloca ptr
  %r1410 = alloca ptr
  %r1413 = alloca ptr
  %r1420 = alloca i64
  %r1427 = alloca i64
  %r1434 = alloca i64
  %r1441 = alloca i64
  %r1497 = alloca ptr
  %r1534 = alloca ptr
  %r1538 = alloca ptr
  %r1542 = alloca ptr
  %r1544 = alloca i64
  %r1550 = alloca ptr
  %r1555 = alloca i64
  %r1558 = alloca i64
  %r1562 = alloca i64
  %r1567 = alloca i64
  %r1571 = alloca ptr
  %r1588 = alloca i64
  %r1602 = alloca ptr
  %r1606 = alloca i64
  %r1610 = alloca ptr
  %r1613 = alloca ptr
  %r1623 = alloca ptr
  %r1635 = alloca ptr
  %r1642 = alloca i64
  %r1654 = alloca i64
  %r1659 = alloca i64
  %r1714 = alloca ptr
  %r1718 = alloca ptr
  %r1722 = alloca ptr
  %r1724 = alloca i64
  %r1728 = alloca ptr
  %r1739 = alloca ptr
  %r1749 = alloca ptr
  %r1754 = alloca i64
  %r1761 = alloca i64
  %r1765 = alloca ptr
  %r1785 = alloca i64
  %r1799 = alloca ptr
  %r1803 = alloca i64
  %r1807 = alloca ptr
  %r1810 = alloca ptr
  %r1820 = alloca ptr
  %r1832 = alloca ptr
  %r1839 = alloca i64
  %r1851 = alloca i64
  %r1856 = alloca i64
  %r1917 = alloca ptr
  %r1921 = alloca ptr
  %r1923 = alloca i64
  %r1927 = alloca ptr
  %r1938 = alloca ptr
  %r1943 = alloca ptr
  %r1946 = alloca ptr
  %r1953 = alloca i64
  %r1960 = alloca i64
  %r1967 = alloca i64
  %r1974 = alloca i64
  %r1978 = alloca ptr
  %r1985 = alloca i64
  %r1992 = alloca i64
  %r1999 = alloca i64
  %r2003 = alloca ptr
  %r2007 = alloca ptr
  %r2011 = alloca ptr
  %r2075 = alloca ptr
  %r2087 = alloca ptr
  %r2114 = alloca i64
  %r2119 = alloca i64
  %r2150 = alloca ptr
  %r2177 = alloca i64
  %r2226 = alloca ptr
  %r2228 = alloca i64
  %r2232 = alloca ptr
  %r2243 = alloca ptr
  %r2248 = alloca ptr
  %r2251 = alloca ptr
  %r2258 = alloca i64
  %r2265 = alloca i64
  %r2272 = alloca i64
  %r2279 = alloca i64
  %r2286 = alloca i64
  %r2290 = alloca ptr
  %r2294 = alloca ptr
  %r2368 = alloca ptr
  %r2390 = alloca i64
  %r2395 = alloca i64
  %r2426 = alloca ptr
  %r2461 = alloca ptr
  %r2465 = alloca ptr
  %r2467 = alloca i64
  %r2469 = alloca i64
  %r2475 = alloca ptr
  %r2492 = alloca ptr
  %r2496 = alloca ptr
  %r2498 = alloca i64
  %r2500 = alloca i64
  %r2506 = alloca ptr
  %r2508 = alloca i64
  %r2509 = alloca i1
  %r2510 = alloca i1
  %r2524 = alloca i64
  %r2543 = alloca i64
  %r2553 = alloca ptr
  %r2560 = alloca i64
  %r2561 = alloca ptr
  %r2597 = alloca ptr
  %r2601 = alloca ptr
  %r2615 = alloca ptr
  %r2619 = alloca ptr
  %r2631 = alloca ptr
  %r2635 = alloca ptr
  %r2639 = alloca ptr
  %r2641 = alloca i64
  %r2645 = alloca ptr
  %r2656 = alloca ptr
  %r2663 = alloca i64
  %r2670 = alloca i64
  %r2677 = alloca i64
  %r2681 = alloca ptr
  %r2685 = alloca ptr
  %r2689 = alloca ptr
  %r2696 = alloca i64
  %r2700 = alloca ptr
  %r2740 = alloca ptr
  %r2747 = alloca ptr
  %r2751 = alloca ptr
  %r2757 = alloca i64
  %r2766 = alloca ptr
  %r2796 = alloca i64
  %r2800 = alloca ptr
  %r2804 = alloca i1
  %r2812 = alloca i64
  %r2825 = alloca i64
  %r2834 = alloca ptr
  %r2869 = alloca i64
  %r2887 = alloca ptr
  %r2922 = alloca ptr
  %r2926 = alloca ptr
  %r2930 = alloca ptr
  %r2932 = alloca i64
  %r2936 = alloca ptr
  %r2943 = alloca i64
  %r2947 = alloca ptr
  %r2954 = alloca i64
  %r2958 = alloca ptr
  %r2991 = alloca ptr
  %r3005 = alloca i64
  %r3025 = alloca ptr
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
  %r13 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r14 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r14)
  %r15 = getelementptr inbounds i8, ptr %r13, i64 16
  store ptr %r14, ptr %r15
  %r16 = load i64, ptr %r12
  %r17 = call ptr @bs_int_to_str(i64 %r16)
  call void @bs_inc_rc(ptr %r17)
  %r18 = getelementptr inbounds i8, ptr %r13, i64 24
  store ptr %r17, ptr %r18
  call void @bs_inc_rc(ptr @.str_37)
  %r19 = getelementptr inbounds i8, ptr %r13, i64 32
  store ptr @.str_37, ptr %r19
  call void @bs_inc_rc(ptr @.str_57)
  %r20 = getelementptr inbounds i8, ptr %r13, i64 40
  store ptr @.str_57, ptr %r20
  %r21 = ptrtoint ptr %r13 to i64
  store i64 %r21, ptr %r6
  br label %m_end_1
m_next_3:
  %r22 = getelementptr inbounds i8, ptr %r5, i64 16
  %r23 = load i64, ptr %r22
  %r24 = icmp eq i64 %r23, 11
  br i1 %r24, label %m_arm_4, label %m_next_5
m_arm_4:
  %r25 = getelementptr inbounds i8, ptr %r5, i64 24
  %r26 = load i64, ptr %r25
  %r28 = inttoptr i64 %r26 to ptr
  store ptr %r28, ptr %r27
  %r29 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r30 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r30)
  %r31 = getelementptr inbounds i8, ptr %r29, i64 16
  store ptr %r30, ptr %r31
  %r32 = load ptr, ptr %r27
  call void @bs_inc_rc(ptr %r32)
  %r33 = getelementptr inbounds i8, ptr %r29, i64 24
  store ptr %r32, ptr %r33
  call void @bs_inc_rc(ptr @.str_75)
  %r34 = getelementptr inbounds i8, ptr %r29, i64 32
  store ptr @.str_75, ptr %r34
  call void @bs_inc_rc(ptr @.str_78)
  %r35 = getelementptr inbounds i8, ptr %r29, i64 40
  store ptr @.str_78, ptr %r35
  %r36 = ptrtoint ptr %r29 to i64
  store i64 %r36, ptr %r6
  br label %m_end_1
m_next_5:
  %r37 = getelementptr inbounds i8, ptr %r5, i64 16
  %r38 = load i64, ptr %r37
  %r39 = icmp eq i64 %r38, 12
  br i1 %r39, label %m_arm_6, label %m_next_7
m_arm_6:
  %r40 = getelementptr inbounds i8, ptr %r5, i64 24
  %r41 = load i64, ptr %r40
  %r43 = icmp ne i64 %r41, 0
  store i1 %r43, ptr %r42
  store i64 0, ptr %r44
  br i1 true, label %if_t_8, label %if_e_9
if_t_8:
  %r45 = load i1, ptr %r42
  store i64 0, ptr %r46
  br i1 %r45, label %if_t_11, label %if_e_12
if_t_11:
  %r47 = ptrtoint ptr @.str_337 to i64
  store i64 %r47, ptr %r46
  br label %if_x_13
if_e_12:
  %r48 = ptrtoint ptr @.str_338 to i64
  store i64 %r48, ptr %r46
  br label %if_x_13
if_x_13:
  %r49 = load i64, ptr %r46
  %r50 = inttoptr i64 %r49 to ptr
  store ptr %r50, ptr %r51
  call void @bs_inc_rc(ptr %r50)
  %r52 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r53 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r53)
  %r54 = getelementptr inbounds i8, ptr %r52, i64 16
  store ptr %r53, ptr %r54
  %r55 = load ptr, ptr %r51
  call void @bs_inc_rc(ptr %r55)
  %r56 = getelementptr inbounds i8, ptr %r52, i64 24
  store ptr %r55, ptr %r56
  call void @bs_inc_rc(ptr @.str_48)
  %r57 = getelementptr inbounds i8, ptr %r52, i64 32
  store ptr @.str_48, ptr %r57
  call void @bs_inc_rc(ptr @.str_74)
  %r58 = getelementptr inbounds i8, ptr %r52, i64 40
  store ptr @.str_74, ptr %r58
  %r59 = load ptr, ptr %r51
  %r60 = icmp ne ptr %r59, %r52
  br i1 %r60, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r59)
  br label %arc_s_15
arc_s_15:
  %r61 = ptrtoint ptr %r52 to i64
  store i64 %r61, ptr %r44
  br label %if_x_10
if_e_9:
  br label %if_x_10
if_x_10:
  %r62 = load i64, ptr %r44
  %r63 = inttoptr i64 %r62 to ptr
  %r64 = ptrtoint ptr %r63 to i64
  store i64 %r64, ptr %r6
  br label %m_end_1
m_next_7:
  %r65 = getelementptr inbounds i8, ptr %r5, i64 16
  %r66 = load i64, ptr %r65
  %r67 = icmp eq i64 %r66, 14
  br i1 %r67, label %m_arm_16, label %m_next_17
m_arm_16:
  %r68 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r69 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r69)
  %r70 = getelementptr inbounds i8, ptr %r68, i64 16
  store ptr %r69, ptr %r70
  call void @bs_inc_rc(ptr @.str_111)
  %r71 = getelementptr inbounds i8, ptr %r68, i64 24
  store ptr @.str_111, ptr %r71
  call void @bs_inc_rc(ptr @.str_37)
  %r72 = getelementptr inbounds i8, ptr %r68, i64 32
  store ptr @.str_37, ptr %r72
  call void @bs_inc_rc(ptr @.str_112)
  %r73 = getelementptr inbounds i8, ptr %r68, i64 40
  store ptr @.str_112, ptr %r73
  %r74 = ptrtoint ptr %r68 to i64
  store i64 %r74, ptr %r6
  br label %m_end_1
m_next_17:
  %r75 = getelementptr inbounds i8, ptr %r5, i64 16
  %r76 = load i64, ptr %r75
  %r77 = icmp eq i64 %r76, 13
  br i1 %r77, label %m_arm_18, label %m_next_19
m_arm_18:
  %r78 = getelementptr inbounds i8, ptr %r5, i64 24
  %r79 = load i64, ptr %r78
  %r81 = inttoptr i64 %r79 to ptr
  store ptr %r81, ptr %r80
  %r82 = load ptr, ptr %r4
  %r83 = load ptr, ptr %r80
  %r84 = call ptr @bs_fn_core_llvm_ir_bs_emit_interp_str(ptr %r82, ptr %r83)
  %r85 = ptrtoint ptr %r84 to i64
  store i64 %r85, ptr %r6
  br label %m_end_1
m_next_19:
  %r86 = getelementptr inbounds i8, ptr %r5, i64 16
  %r87 = load i64, ptr %r86
  %r88 = icmp eq i64 %r87, 15
  br i1 %r88, label %m_arm_20, label %m_next_21
m_arm_20:
  %r89 = getelementptr inbounds i8, ptr %r5, i64 24
  %r90 = load i64, ptr %r89
  %r92 = inttoptr i64 %r90 to ptr
  store ptr %r92, ptr %r91
  store i64 0, ptr %r93
  br i1 true, label %if_t_22, label %if_e_23
if_t_22:
  %r94 = load ptr, ptr %r4
  %r95 = getelementptr inbounds i8, ptr %r94, i64 64
  %r96 = load ptr, ptr %r95
  %r97 = load ptr, ptr %r91
  %r98 = call i8 @bs_map_has(ptr %r96, ptr %r97)
  %r99 = icmp ne i8 %r98, 0
  store i64 0, ptr %r100
  br i1 %r99, label %if_t_25, label %if_e_26
if_t_25:
  %r101 = load ptr, ptr %r4
  %r102 = getelementptr inbounds i8, ptr %r101, i64 64
  %r103 = load ptr, ptr %r102
  %r104 = load ptr, ptr %r91
  %r105 = call ptr @bs_map_get(ptr %r103, ptr %r104)
  %r106 = getelementptr inbounds i8, ptr %r105, i64 16
  %r107 = load i64, ptr %r106
  %r108 = icmp eq i64 %r107, 0
  br i1 %r108, label %coal_fb_28, label %coal_ok_29
coal_fb_28:
  store ptr @.str_3, ptr %r109
  br label %coal_end_30
coal_ok_29:
  %r110 = getelementptr inbounds i8, ptr %r105, i64 24
  %r111 = load i64, ptr %r110
  %r112 = inttoptr i64 %r111 to ptr
  store ptr %r112, ptr %r109
  br label %coal_end_30
coal_end_30:
  %r113 = load ptr, ptr %r109
  store ptr %r113, ptr %r114
  call void @bs_inc_rc(ptr %r113)
  %r115 = load ptr, ptr %r4
  %r116 = getelementptr inbounds i8, ptr %r115, i64 72
  %r117 = load ptr, ptr %r116
  %r118 = load ptr, ptr %r91
  %r119 = call ptr @bs_map_get(ptr %r117, ptr %r118)
  %r120 = getelementptr inbounds i8, ptr %r119, i64 16
  %r121 = load i64, ptr %r120
  %r122 = icmp eq i64 %r121, 0
  br i1 %r122, label %coal_fb_31, label %coal_ok_32
coal_fb_31:
  store ptr @.str_37, ptr %r123
  br label %coal_end_33
coal_ok_32:
  %r124 = getelementptr inbounds i8, ptr %r119, i64 24
  %r125 = load i64, ptr %r124
  %r126 = inttoptr i64 %r125 to ptr
  store ptr %r126, ptr %r123
  br label %coal_end_33
coal_end_33:
  %r127 = load ptr, ptr %r123
  store ptr %r127, ptr %r128
  call void @bs_inc_rc(ptr %r127)
  %r129 = load ptr, ptr %r4
  %r130 = getelementptr inbounds i8, ptr %r129, i64 80
  %r131 = load ptr, ptr %r130
  %r132 = load ptr, ptr %r91
  %r133 = call ptr @bs_map_get(ptr %r131, ptr %r132)
  %r134 = getelementptr inbounds i8, ptr %r133, i64 16
  %r135 = load i64, ptr %r134
  %r136 = icmp eq i64 %r135, 0
  br i1 %r136, label %coal_fb_34, label %coal_ok_35
coal_fb_34:
  store ptr @.str_57, ptr %r137
  br label %coal_end_36
coal_ok_35:
  %r138 = getelementptr inbounds i8, ptr %r133, i64 24
  %r139 = load i64, ptr %r138
  %r140 = inttoptr i64 %r139 to ptr
  store ptr %r140, ptr %r137
  br label %coal_end_36
coal_end_36:
  %r141 = load ptr, ptr %r137
  store ptr %r141, ptr %r142
  call void @bs_inc_rc(ptr %r141)
  %r143 = load ptr, ptr %r4
  %r144 = getelementptr inbounds i8, ptr %r143, i64 16
  %r145 = load i64, ptr %r144
  %r146 = add i64 %r145, 1
  store i64 %r146, ptr %r147
  %r148 = load ptr, ptr %r4
  %r149 = call ptr @bs_record_reuse(ptr %r148, i64 21)
  %r150 = load i64, ptr %r147
  %r151 = getelementptr inbounds i8, ptr %r149, i64 16
  store i64 %r150, ptr %r151
  %r152 = load i64, ptr %r147
  %r153 = call ptr @bs_int_to_str(i64 %r152)
  %r154 = call ptr @bs_str_concat(ptr @.str_1, ptr %r153)
  %r155 = call ptr @bs_str_concat(ptr %r154, ptr @.str_86)
  %r156 = load ptr, ptr %r128
  %r157 = call ptr @bs_str_concat(ptr %r155, ptr %r156)
  %r158 = call ptr @bs_str_concat(ptr %r157, ptr @.str_84)
  %r159 = load ptr, ptr %r114
  %r160 = call ptr @bs_str_concat(ptr %r158, ptr %r159)
  %r161 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r149, ptr %r160)
  store ptr %r161, ptr %r4
  %r162 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r163 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r163)
  %r164 = getelementptr inbounds i8, ptr %r162, i64 16
  store ptr %r163, ptr %r164
  %r165 = load i64, ptr %r147
  %r166 = call ptr @bs_int_to_str(i64 %r165)
  %r167 = call ptr @bs_str_concat(ptr @.str_36, ptr %r166)
  call void @bs_inc_rc(ptr %r167)
  %r168 = getelementptr inbounds i8, ptr %r162, i64 24
  store ptr %r167, ptr %r168
  %r169 = load ptr, ptr %r128
  call void @bs_inc_rc(ptr %r169)
  %r170 = getelementptr inbounds i8, ptr %r162, i64 32
  store ptr %r169, ptr %r170
  %r171 = load ptr, ptr %r142
  call void @bs_inc_rc(ptr %r171)
  %r172 = getelementptr inbounds i8, ptr %r162, i64 40
  store ptr %r171, ptr %r172
  %r173 = load ptr, ptr %r142
  %r174 = icmp ne ptr %r173, %r162
  br i1 %r174, label %arc_d_37, label %arc_s_38
arc_d_37:
  call void @bs_dec_rc(ptr %r173)
  br label %arc_s_38
arc_s_38:
  %r175 = load ptr, ptr %r128
  %r176 = icmp ne ptr %r175, %r162
  br i1 %r176, label %arc_d_39, label %arc_s_40
arc_d_39:
  call void @bs_dec_rc(ptr %r175)
  br label %arc_s_40
arc_s_40:
  %r177 = load ptr, ptr %r114
  %r178 = icmp ne ptr %r177, %r162
  br i1 %r178, label %arc_d_41, label %arc_s_42
arc_d_41:
  call void @bs_dec_rc(ptr %r177)
  br label %arc_s_42
arc_s_42:
  %r179 = load ptr, ptr %r4
  %r180 = icmp ne ptr %r179, %r162
  br i1 %r180, label %arc_d_43, label %arc_s_44
arc_d_43:
  call void @bs_dec_rc(ptr %r179)
  br label %arc_s_44
arc_s_44:
  ret ptr %r162
if_e_26:
  br label %if_x_27
if_x_27:
  %r181 = load i64, ptr %r100
  %r182 = inttoptr i64 %r181 to ptr
  %r183 = load ptr, ptr %r4
  %r184 = getelementptr inbounds i8, ptr %r183, i64 144
  %r185 = load ptr, ptr %r184
  %r186 = load ptr, ptr %r91
  %r187 = call i8 @bs_map_has(ptr %r185, ptr %r186)
  %r188 = icmp ne i8 %r187, 0
  store i64 0, ptr %r189
  br i1 %r188, label %if_t_45, label %if_e_46
if_t_45:
  %r190 = load ptr, ptr %r4
  %r191 = getelementptr inbounds i8, ptr %r190, i64 144
  %r192 = load ptr, ptr %r191
  %r193 = load ptr, ptr %r91
  %r194 = call ptr @bs_map_get(ptr %r192, ptr %r193)
  %r195 = getelementptr inbounds i8, ptr %r194, i64 16
  %r196 = load i64, ptr %r195
  %r197 = icmp eq i64 %r196, 0
  br i1 %r197, label %coal_fb_48, label %coal_ok_49
coal_fb_48:
  store i64 0, ptr %r198
  br label %coal_end_50
coal_ok_49:
  %r199 = getelementptr inbounds i8, ptr %r194, i64 24
  %r200 = load i64, ptr %r199
  store i64 %r200, ptr %r198
  br label %coal_end_50
coal_end_50:
  %r201 = load i64, ptr %r198
  store i64 %r201, ptr %r202
  %r203 = load ptr, ptr %r4
  %r204 = getelementptr inbounds i8, ptr %r203, i64 152
  %r205 = load ptr, ptr %r204
  %r206 = load ptr, ptr %r91
  %r207 = call ptr @bs_map_get(ptr %r205, ptr %r206)
  %r208 = getelementptr inbounds i8, ptr %r207, i64 16
  %r209 = load i64, ptr %r208
  %r210 = icmp eq i64 %r209, 0
  br i1 %r210, label %coal_fb_51, label %coal_ok_52
coal_fb_51:
  store ptr @.str_3, ptr %r211
  br label %coal_end_53
coal_ok_52:
  %r212 = getelementptr inbounds i8, ptr %r207, i64 24
  %r213 = load i64, ptr %r212
  %r214 = inttoptr i64 %r213 to ptr
  store ptr %r214, ptr %r211
  br label %coal_end_53
coal_end_53:
  %r215 = load ptr, ptr %r211
  store ptr %r215, ptr %r216
  call void @bs_inc_rc(ptr %r215)
  %r217 = load ptr, ptr %r4
  %r218 = load i64, ptr %r202
  %r219 = call ptr @bs_list_alloc(i64 0)
  %r220 = load ptr, ptr %r216
  %r221 = call ptr @bs_fn_core_llvm_ir_bs_emit_alloc_enum(ptr %r217, i64 %r218, ptr %r219, ptr %r220)
  %r222 = load ptr, ptr %r216
  %r223 = icmp ne ptr %r222, %r221
  br i1 %r223, label %arc_d_54, label %arc_s_55
arc_d_54:
  call void @bs_dec_rc(ptr %r222)
  br label %arc_s_55
arc_s_55:
  %r224 = load ptr, ptr %r4
  %r225 = icmp ne ptr %r224, %r221
  br i1 %r225, label %arc_d_56, label %arc_s_57
arc_d_56:
  call void @bs_dec_rc(ptr %r224)
  br label %arc_s_57
arc_s_57:
  ret ptr %r221
if_e_46:
  br label %if_x_47
if_x_47:
  %r226 = load i64, ptr %r189
  %r227 = inttoptr i64 %r226 to ptr
  %r228 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r229 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r229)
  %r230 = getelementptr inbounds i8, ptr %r228, i64 16
  store ptr %r229, ptr %r230
  call void @bs_inc_rc(ptr @.str_111)
  %r231 = getelementptr inbounds i8, ptr %r228, i64 24
  store ptr @.str_111, ptr %r231
  call void @bs_inc_rc(ptr @.str_37)
  %r232 = getelementptr inbounds i8, ptr %r228, i64 32
  store ptr @.str_37, ptr %r232
  call void @bs_inc_rc(ptr @.str_57)
  %r233 = getelementptr inbounds i8, ptr %r228, i64 40
  store ptr @.str_57, ptr %r233
  %r234 = ptrtoint ptr %r228 to i64
  store i64 %r234, ptr %r93
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r235 = load i64, ptr %r93
  %r236 = inttoptr i64 %r235 to ptr
  %r237 = ptrtoint ptr %r236 to i64
  store i64 %r237, ptr %r6
  br label %m_end_1
m_next_21:
  %r238 = getelementptr inbounds i8, ptr %r5, i64 16
  %r239 = load i64, ptr %r238
  %r240 = icmp eq i64 %r239, 16
  br i1 %r240, label %m_arm_58, label %m_next_59
m_arm_58:
  %r241 = getelementptr inbounds i8, ptr %r5, i64 24
  %r242 = load i64, ptr %r241
  %r244 = inttoptr i64 %r242 to ptr
  store ptr %r244, ptr %r243
  %r245 = getelementptr inbounds i8, ptr %r5, i64 32
  %r246 = load i64, ptr %r245
  %r248 = inttoptr i64 %r246 to ptr
  store ptr %r248, ptr %r247
  store i64 0, ptr %r249
  br i1 true, label %if_t_60, label %if_e_61
if_t_60:
  %r250 = load ptr, ptr %r4
  %r251 = load ptr, ptr %r247
  %r252 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r250, ptr %r251)
  store ptr %r252, ptr %r253
  %r254 = load ptr, ptr %r253
  %r255 = getelementptr inbounds i8, ptr %r254, i64 16
  %r256 = load ptr, ptr %r255
  %r257 = getelementptr inbounds i8, ptr %r256, i64 16
  %r258 = load i64, ptr %r257
  %r259 = add i64 %r258, 1
  store i64 %r259, ptr %r260
  %r261 = load ptr, ptr %r253
  %r262 = getelementptr inbounds i8, ptr %r261, i64 16
  %r263 = load ptr, ptr %r262
  %r264 = call ptr @bs_record_reuse(ptr %r263, i64 21)
  %r265 = load i64, ptr %r260
  %r266 = getelementptr inbounds i8, ptr %r264, i64 16
  store i64 %r265, ptr %r266
  call void @bs_inc_rc(ptr %r264)
  store ptr %r264, ptr %r4
  %r267 = load ptr, ptr %r243
  %r268 = call i8 @bs_str_eq(ptr %r267, ptr @.str_339)
  %r269 = icmp ne i8 %r268, 0
  store i64 0, ptr %r270
  br i1 %r269, label %if_t_63, label %if_e_64
if_t_63:
  %r271 = load ptr, ptr %r4
  %r272 = load ptr, ptr %r253
  %r273 = getelementptr inbounds i8, ptr %r272, i64 24
  %r274 = load ptr, ptr %r273
  %r275 = load ptr, ptr %r253
  %r276 = getelementptr inbounds i8, ptr %r275, i64 32
  %r277 = load ptr, ptr %r276
  %r278 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r271, ptr %r274, ptr %r277, ptr @.str_48)
  store ptr %r278, ptr %r279
  %r280 = load ptr, ptr %r279
  %r281 = getelementptr inbounds i8, ptr %r280, i64 16
  %r282 = load ptr, ptr %r281
  %r283 = getelementptr inbounds i8, ptr %r282, i64 16
  %r284 = load i64, ptr %r283
  %r285 = add i64 %r284, 1
  store i64 %r285, ptr %r286
  %r287 = load ptr, ptr %r279
  %r288 = getelementptr inbounds i8, ptr %r287, i64 16
  %r289 = load ptr, ptr %r288
  %r290 = call ptr @bs_record_reuse(ptr %r289, i64 21)
  %r291 = load i64, ptr %r286
  %r292 = getelementptr inbounds i8, ptr %r290, i64 16
  store i64 %r291, ptr %r292
  %r293 = load i64, ptr %r286
  %r294 = call ptr @bs_int_to_str(i64 %r293)
  %r295 = call ptr @bs_str_concat(ptr @.str_1, ptr %r294)
  %r296 = call ptr @bs_str_concat(ptr %r295, ptr @.str_340)
  %r297 = load ptr, ptr %r279
  %r298 = getelementptr inbounds i8, ptr %r297, i64 24
  %r299 = load ptr, ptr %r298
  %r300 = call ptr @bs_str_concat(ptr %r296, ptr %r299)
  %r301 = call ptr @bs_str_concat(ptr %r300, ptr @.str_341)
  %r302 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r290, ptr %r301)
  store ptr %r302, ptr %r4
  %r303 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r304 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r304)
  %r305 = getelementptr inbounds i8, ptr %r303, i64 16
  store ptr %r304, ptr %r305
  %r306 = load i64, ptr %r286
  %r307 = call ptr @bs_int_to_str(i64 %r306)
  %r308 = call ptr @bs_str_concat(ptr @.str_36, ptr %r307)
  call void @bs_inc_rc(ptr %r308)
  %r309 = getelementptr inbounds i8, ptr %r303, i64 24
  store ptr %r308, ptr %r309
  call void @bs_inc_rc(ptr @.str_48)
  %r310 = getelementptr inbounds i8, ptr %r303, i64 32
  store ptr @.str_48, ptr %r310
  call void @bs_inc_rc(ptr @.str_74)
  %r311 = getelementptr inbounds i8, ptr %r303, i64 40
  store ptr @.str_74, ptr %r311
  %r312 = load ptr, ptr %r279
  %r313 = icmp ne ptr %r312, %r303
  br i1 %r313, label %arc_d_66, label %arc_s_67
arc_d_66:
  call void @bs_dec_rc(ptr %r312)
  br label %arc_s_67
arc_s_67:
  %r314 = load ptr, ptr %r253
  %r315 = icmp ne ptr %r314, %r303
  br i1 %r315, label %arc_d_68, label %arc_s_69
arc_d_68:
  call void @bs_dec_rc(ptr %r314)
  br label %arc_s_69
arc_s_69:
  %r316 = load ptr, ptr %r4
  %r317 = icmp ne ptr %r316, %r303
  br i1 %r317, label %arc_d_70, label %arc_s_71
arc_d_70:
  call void @bs_dec_rc(ptr %r316)
  br label %arc_s_71
arc_s_71:
  ret ptr %r303
if_e_64:
  br label %if_x_65
if_x_65:
  %r318 = load i64, ptr %r270
  %r319 = inttoptr i64 %r318 to ptr
  %r320 = load ptr, ptr %r253
  %r321 = getelementptr inbounds i8, ptr %r320, i64 32
  %r322 = load ptr, ptr %r321
  %r323 = call i8 @bs_str_eq(ptr %r322, ptr @.str_75)
  %r324 = icmp ne i8 %r323, 0
  store i64 0, ptr %r325
  br i1 %r324, label %if_t_72, label %if_e_73
if_t_72:
  %r326 = load ptr, ptr %r4
  %r327 = load i64, ptr %r260
  %r328 = call ptr @bs_int_to_str(i64 %r327)
  %r329 = call ptr @bs_str_concat(ptr @.str_1, ptr %r328)
  %r330 = call ptr @bs_str_concat(ptr %r329, ptr @.str_342)
  %r331 = load ptr, ptr %r253
  %r332 = getelementptr inbounds i8, ptr %r331, i64 24
  %r333 = load ptr, ptr %r332
  %r334 = call ptr @bs_str_concat(ptr %r330, ptr %r333)
  %r335 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r326, ptr %r334)
  store ptr %r335, ptr %r4
  %r336 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r337 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r337)
  %r338 = getelementptr inbounds i8, ptr %r336, i64 16
  store ptr %r337, ptr %r338
  %r339 = load i64, ptr %r260
  %r340 = call ptr @bs_int_to_str(i64 %r339)
  %r341 = call ptr @bs_str_concat(ptr @.str_36, ptr %r340)
  call void @bs_inc_rc(ptr %r341)
  %r342 = getelementptr inbounds i8, ptr %r336, i64 24
  store ptr %r341, ptr %r342
  call void @bs_inc_rc(ptr @.str_75)
  %r343 = getelementptr inbounds i8, ptr %r336, i64 32
  store ptr @.str_75, ptr %r343
  call void @bs_inc_rc(ptr @.str_78)
  %r344 = getelementptr inbounds i8, ptr %r336, i64 40
  store ptr @.str_78, ptr %r344
  %r345 = load ptr, ptr %r253
  %r346 = icmp ne ptr %r345, %r336
  br i1 %r346, label %arc_d_75, label %arc_s_76
arc_d_75:
  call void @bs_dec_rc(ptr %r345)
  br label %arc_s_76
arc_s_76:
  %r347 = load ptr, ptr %r4
  %r348 = icmp ne ptr %r347, %r336
  br i1 %r348, label %arc_d_77, label %arc_s_78
arc_d_77:
  call void @bs_dec_rc(ptr %r347)
  br label %arc_s_78
arc_s_78:
  ret ptr %r336
if_e_73:
  br label %if_x_74
if_x_74:
  %r349 = load i64, ptr %r325
  %r350 = inttoptr i64 %r349 to ptr
  %r351 = load ptr, ptr %r4
  %r352 = load i64, ptr %r260
  %r353 = call ptr @bs_int_to_str(i64 %r352)
  %r354 = call ptr @bs_str_concat(ptr @.str_1, ptr %r353)
  %r355 = call ptr @bs_str_concat(ptr %r354, ptr @.str_343)
  %r356 = load ptr, ptr %r253
  %r357 = getelementptr inbounds i8, ptr %r356, i64 24
  %r358 = load ptr, ptr %r357
  %r359 = call ptr @bs_str_concat(ptr %r355, ptr %r358)
  %r360 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r351, ptr %r359)
  store ptr %r360, ptr %r4
  %r361 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r362 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r362)
  %r363 = getelementptr inbounds i8, ptr %r361, i64 16
  store ptr %r362, ptr %r363
  %r364 = load i64, ptr %r260
  %r365 = call ptr @bs_int_to_str(i64 %r364)
  %r366 = call ptr @bs_str_concat(ptr @.str_36, ptr %r365)
  call void @bs_inc_rc(ptr %r366)
  %r367 = getelementptr inbounds i8, ptr %r361, i64 24
  store ptr %r366, ptr %r367
  call void @bs_inc_rc(ptr @.str_37)
  %r368 = getelementptr inbounds i8, ptr %r361, i64 32
  store ptr @.str_37, ptr %r368
  call void @bs_inc_rc(ptr @.str_57)
  %r369 = getelementptr inbounds i8, ptr %r361, i64 40
  store ptr @.str_57, ptr %r369
  %r370 = load ptr, ptr %r253
  %r371 = icmp ne ptr %r370, %r361
  br i1 %r371, label %arc_d_79, label %arc_s_80
arc_d_79:
  call void @bs_dec_rc(ptr %r370)
  br label %arc_s_80
arc_s_80:
  %r372 = ptrtoint ptr %r361 to i64
  store i64 %r372, ptr %r249
  br label %if_x_62
if_e_61:
  br label %if_x_62
if_x_62:
  %r373 = load i64, ptr %r249
  %r374 = inttoptr i64 %r373 to ptr
  %r375 = ptrtoint ptr %r374 to i64
  store i64 %r375, ptr %r6
  br label %m_end_1
m_next_59:
  %r376 = getelementptr inbounds i8, ptr %r5, i64 16
  %r377 = load i64, ptr %r376
  %r378 = icmp eq i64 %r377, 17
  br i1 %r378, label %m_arm_81, label %m_next_82
m_arm_81:
  %r379 = getelementptr inbounds i8, ptr %r5, i64 24
  %r380 = load i64, ptr %r379
  %r382 = inttoptr i64 %r380 to ptr
  store ptr %r382, ptr %r381
  %r383 = getelementptr inbounds i8, ptr %r5, i64 32
  %r384 = load i64, ptr %r383
  %r386 = inttoptr i64 %r384 to ptr
  store ptr %r386, ptr %r385
  %r387 = getelementptr inbounds i8, ptr %r5, i64 40
  %r388 = load i64, ptr %r387
  %r390 = inttoptr i64 %r388 to ptr
  store ptr %r390, ptr %r389
  store i64 0, ptr %r391
  br i1 true, label %if_t_83, label %if_e_84
if_t_83:
  %r393 = load ptr, ptr %r381
  %r394 = call i8 @bs_str_eq(ptr %r393, ptr @.str_344)
  %r395 = icmp ne i8 %r394, 0
  store i1 %r395, ptr %r392
  br i1 %r395, label %sc_end_87, label %sc_rhs_86
sc_rhs_86:
  %r396 = load ptr, ptr %r381
  %r397 = call i8 @bs_str_eq(ptr %r396, ptr @.str_345)
  %r398 = icmp ne i8 %r397, 0
  store i1 %r398, ptr %r392
  br label %sc_end_87
sc_end_87:
  %r399 = load i1, ptr %r392
  store i64 0, ptr %r400
  br i1 %r399, label %if_t_88, label %if_e_89
if_t_88:
  %r401 = load ptr, ptr %r4
  %r402 = getelementptr inbounds i8, ptr %r401, i64 16
  %r403 = load i64, ptr %r402
  %r404 = add i64 %r403, 1
  store i64 %r404, ptr %r405
  %r406 = load i64, ptr %r405
  %r407 = call ptr @bs_int_to_str(i64 %r406)
  %r408 = call ptr @bs_str_concat(ptr @.str_36, ptr %r407)
  store ptr %r408, ptr %r409
  %r410 = load ptr, ptr %r4
  %r411 = call ptr @bs_record_reuse(ptr %r410, i64 21)
  %r412 = load i64, ptr %r405
  %r413 = getelementptr inbounds i8, ptr %r411, i64 16
  store i64 %r412, ptr %r413
  %r414 = load ptr, ptr %r409
  %r415 = call ptr @bs_str_concat(ptr @.str_70, ptr %r414)
  %r416 = call ptr @bs_str_concat(ptr %r415, ptr @.str_346)
  %r417 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r411, ptr %r416)
  store ptr %r417, ptr %r4
  %r418 = load ptr, ptr %r4
  %r419 = load ptr, ptr %r385
  %r420 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r418, ptr %r419)
  store ptr %r420, ptr %r421
  %r422 = load ptr, ptr %r421
  %r423 = getelementptr inbounds i8, ptr %r422, i64 16
  %r424 = load ptr, ptr %r423
  %r425 = load ptr, ptr %r421
  %r426 = getelementptr inbounds i8, ptr %r425, i64 24
  %r427 = load ptr, ptr %r426
  %r428 = load ptr, ptr %r421
  %r429 = getelementptr inbounds i8, ptr %r428, i64 32
  %r430 = load ptr, ptr %r429
  %r431 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r424, ptr %r427, ptr %r430, ptr @.str_48)
  store ptr %r431, ptr %r432
  %r433 = load ptr, ptr %r432
  %r434 = getelementptr inbounds i8, ptr %r433, i64 16
  %r435 = load ptr, ptr %r434
  %r436 = load ptr, ptr %r432
  %r437 = getelementptr inbounds i8, ptr %r436, i64 24
  %r438 = load ptr, ptr %r437
  %r439 = call ptr @bs_str_concat(ptr @.str_347, ptr %r438)
  %r440 = call ptr @bs_str_concat(ptr %r439, ptr @.str_84)
  %r441 = load ptr, ptr %r409
  %r442 = call ptr @bs_str_concat(ptr %r440, ptr %r441)
  %r443 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r435, ptr %r442)
  store ptr %r443, ptr %r4
  %r444 = load ptr, ptr %r4
  %r445 = getelementptr inbounds i8, ptr %r444, i64 24
  %r446 = load i64, ptr %r445
  %r447 = add i64 %r446, 1
  store i64 %r447, ptr %r448
  %r449 = load ptr, ptr %r4
  %r450 = getelementptr inbounds i8, ptr %r449, i64 24
  %r451 = load i64, ptr %r450
  %r452 = add i64 %r451, 2
  store i64 %r452, ptr %r453
  %r454 = load i64, ptr %r448
  %r455 = call ptr @bs_int_to_str(i64 %r454)
  %r456 = call ptr @bs_str_concat(ptr @.str_348, ptr %r455)
  store ptr %r456, ptr %r457
  %r458 = load i64, ptr %r453
  %r459 = call ptr @bs_int_to_str(i64 %r458)
  %r460 = call ptr @bs_str_concat(ptr @.str_349, ptr %r459)
  store ptr %r460, ptr %r461
  %r462 = load ptr, ptr %r4
  %r463 = call ptr @bs_record_reuse(ptr %r462, i64 21)
  %r464 = load i64, ptr %r453
  %r465 = getelementptr inbounds i8, ptr %r463, i64 24
  store i64 %r464, ptr %r465
  call void @bs_inc_rc(ptr %r463)
  store ptr %r463, ptr %r4
  %r466 = load ptr, ptr %r381
  %r467 = call i8 @bs_str_eq(ptr %r466, ptr @.str_344)
  %r468 = icmp ne i8 %r467, 0
  store i64 0, ptr %r469
  br i1 %r468, label %if_t_91, label %if_e_92
if_t_91:
  %r470 = load ptr, ptr %r4
  %r471 = load ptr, ptr %r432
  %r472 = getelementptr inbounds i8, ptr %r471, i64 24
  %r473 = load ptr, ptr %r472
  %r474 = call ptr @bs_str_concat(ptr @.str_51, ptr %r473)
  %r475 = call ptr @bs_str_concat(ptr %r474, ptr @.str_9)
  %r476 = load ptr, ptr %r457
  %r477 = call ptr @bs_str_concat(ptr %r475, ptr %r476)
  %r478 = call ptr @bs_str_concat(ptr %r477, ptr @.str_9)
  %r479 = load ptr, ptr %r461
  %r480 = call ptr @bs_str_concat(ptr %r478, ptr %r479)
  %r481 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r470, ptr %r480)
  store ptr %r481, ptr %r4
  store i64 0, ptr %r469
  br label %if_x_93
if_e_92:
  %r482 = load ptr, ptr %r4
  %r483 = load ptr, ptr %r432
  %r484 = getelementptr inbounds i8, ptr %r483, i64 24
  %r485 = load ptr, ptr %r484
  %r486 = call ptr @bs_str_concat(ptr @.str_51, ptr %r485)
  %r487 = call ptr @bs_str_concat(ptr %r486, ptr @.str_9)
  %r488 = load ptr, ptr %r461
  %r489 = call ptr @bs_str_concat(ptr %r487, ptr %r488)
  %r490 = call ptr @bs_str_concat(ptr %r489, ptr @.str_9)
  %r491 = load ptr, ptr %r457
  %r492 = call ptr @bs_str_concat(ptr %r490, ptr %r491)
  %r493 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r482, ptr %r492)
  store ptr %r493, ptr %r4
  store i64 0, ptr %r469
  br label %if_x_93
if_x_93:
  %r494 = load i64, ptr %r469
  %r495 = load ptr, ptr %r4
  %r496 = load ptr, ptr %r457
  %r497 = call ptr @bs_str_concat(ptr %r496, ptr @.str_10)
  %r498 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r495, ptr %r497)
  store ptr %r498, ptr %r4
  %r499 = load ptr, ptr %r4
  %r500 = load ptr, ptr %r389
  %r501 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r499, ptr %r500)
  store ptr %r501, ptr %r502
  %r503 = load ptr, ptr %r502
  %r504 = getelementptr inbounds i8, ptr %r503, i64 16
  %r505 = load ptr, ptr %r504
  %r506 = load ptr, ptr %r502
  %r507 = getelementptr inbounds i8, ptr %r506, i64 24
  %r508 = load ptr, ptr %r507
  %r509 = load ptr, ptr %r502
  %r510 = getelementptr inbounds i8, ptr %r509, i64 32
  %r511 = load ptr, ptr %r510
  %r512 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r505, ptr %r508, ptr %r511, ptr @.str_48)
  store ptr %r512, ptr %r513
  %r514 = load ptr, ptr %r513
  %r515 = getelementptr inbounds i8, ptr %r514, i64 16
  %r516 = load ptr, ptr %r515
  %r517 = load ptr, ptr %r513
  %r518 = getelementptr inbounds i8, ptr %r517, i64 24
  %r519 = load ptr, ptr %r518
  %r520 = call ptr @bs_str_concat(ptr @.str_347, ptr %r519)
  %r521 = call ptr @bs_str_concat(ptr %r520, ptr @.str_84)
  %r522 = load ptr, ptr %r409
  %r523 = call ptr @bs_str_concat(ptr %r521, ptr %r522)
  %r524 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r516, ptr %r523)
  store ptr %r524, ptr %r4
  %r525 = load ptr, ptr %r4
  %r526 = load ptr, ptr %r461
  %r527 = call ptr @bs_str_concat(ptr @.str_13, ptr %r526)
  %r528 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r525, ptr %r527)
  store ptr %r528, ptr %r4
  %r529 = load ptr, ptr %r4
  %r530 = load ptr, ptr %r461
  %r531 = call ptr @bs_str_concat(ptr %r530, ptr @.str_10)
  %r532 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r529, ptr %r531)
  store ptr %r532, ptr %r4
  %r533 = load ptr, ptr %r4
  %r534 = getelementptr inbounds i8, ptr %r533, i64 16
  %r535 = load i64, ptr %r534
  %r536 = add i64 %r535, 1
  store i64 %r536, ptr %r537
  %r538 = load ptr, ptr %r4
  %r539 = call ptr @bs_record_reuse(ptr %r538, i64 21)
  %r540 = load i64, ptr %r537
  %r541 = getelementptr inbounds i8, ptr %r539, i64 16
  store i64 %r540, ptr %r541
  %r542 = load i64, ptr %r537
  %r543 = call ptr @bs_int_to_str(i64 %r542)
  %r544 = call ptr @bs_str_concat(ptr @.str_1, ptr %r543)
  %r545 = call ptr @bs_str_concat(ptr %r544, ptr @.str_350)
  %r546 = load ptr, ptr %r409
  %r547 = call ptr @bs_str_concat(ptr %r545, ptr %r546)
  %r548 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r539, ptr %r547)
  store ptr %r548, ptr %r4
  %r549 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r550 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r550)
  %r551 = getelementptr inbounds i8, ptr %r549, i64 16
  store ptr %r550, ptr %r551
  %r552 = load i64, ptr %r537
  %r553 = call ptr @bs_int_to_str(i64 %r552)
  %r554 = call ptr @bs_str_concat(ptr @.str_36, ptr %r553)
  call void @bs_inc_rc(ptr %r554)
  %r555 = getelementptr inbounds i8, ptr %r549, i64 24
  store ptr %r554, ptr %r555
  call void @bs_inc_rc(ptr @.str_48)
  %r556 = getelementptr inbounds i8, ptr %r549, i64 32
  store ptr @.str_48, ptr %r556
  call void @bs_inc_rc(ptr @.str_74)
  %r557 = getelementptr inbounds i8, ptr %r549, i64 40
  store ptr @.str_74, ptr %r557
  %r558 = load ptr, ptr %r513
  %r559 = icmp ne ptr %r558, %r549
  br i1 %r559, label %arc_d_94, label %arc_s_95
arc_d_94:
  call void @bs_dec_rc(ptr %r558)
  br label %arc_s_95
arc_s_95:
  %r560 = load ptr, ptr %r502
  %r561 = icmp ne ptr %r560, %r549
  br i1 %r561, label %arc_d_96, label %arc_s_97
arc_d_96:
  call void @bs_dec_rc(ptr %r560)
  br label %arc_s_97
arc_s_97:
  %r562 = load ptr, ptr %r432
  %r563 = icmp ne ptr %r562, %r549
  br i1 %r563, label %arc_d_98, label %arc_s_99
arc_d_98:
  call void @bs_dec_rc(ptr %r562)
  br label %arc_s_99
arc_s_99:
  %r564 = load ptr, ptr %r421
  %r565 = icmp ne ptr %r564, %r549
  br i1 %r565, label %arc_d_100, label %arc_s_101
arc_d_100:
  call void @bs_dec_rc(ptr %r564)
  br label %arc_s_101
arc_s_101:
  %r566 = load ptr, ptr %r4
  %r567 = icmp ne ptr %r566, %r549
  br i1 %r567, label %arc_d_102, label %arc_s_103
arc_d_102:
  call void @bs_dec_rc(ptr %r566)
  br label %arc_s_103
arc_s_103:
  ret ptr %r549
if_e_89:
  br label %if_x_90
if_x_90:
  %r568 = load i64, ptr %r400
  %r569 = inttoptr i64 %r568 to ptr
  %r570 = load ptr, ptr %r4
  %r571 = load ptr, ptr %r385
  %r572 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r570, ptr %r571)
  store ptr %r572, ptr %r573
  %r574 = load ptr, ptr %r573
  %r575 = getelementptr inbounds i8, ptr %r574, i64 16
  %r576 = load ptr, ptr %r575
  %r577 = load ptr, ptr %r389
  %r578 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r576, ptr %r577)
  store ptr %r578, ptr %r579
  %r580 = load ptr, ptr %r579
  %r581 = getelementptr inbounds i8, ptr %r580, i64 16
  %r582 = load ptr, ptr %r581
  call void @bs_inc_rc(ptr %r582)
  store ptr %r582, ptr %r4
  %r584 = load ptr, ptr %r381
  %r585 = call i8 @bs_str_eq(ptr %r584, ptr @.str_351)
  %r586 = icmp ne i8 %r585, 0
  store i1 %r586, ptr %r583
  br i1 %r586, label %sc_rhs_104, label %sc_end_105
sc_rhs_104:
  %r588 = load ptr, ptr %r573
  %r589 = getelementptr inbounds i8, ptr %r588, i64 40
  %r590 = load ptr, ptr %r589
  %r591 = call i8 @bs_str_eq(ptr %r590, ptr @.str_60)
  %r592 = icmp ne i8 %r591, 0
  store i1 %r592, ptr %r587
  br i1 %r592, label %sc_end_107, label %sc_rhs_106
sc_rhs_106:
  %r593 = load ptr, ptr %r579
  %r594 = getelementptr inbounds i8, ptr %r593, i64 40
  %r595 = load ptr, ptr %r594
  %r596 = call i8 @bs_str_eq(ptr %r595, ptr @.str_60)
  %r597 = icmp ne i8 %r596, 0
  store i1 %r597, ptr %r587
  br label %sc_end_107
sc_end_107:
  %r598 = load i1, ptr %r587
  store i1 %r598, ptr %r583
  br label %sc_end_105
sc_end_105:
  %r599 = load i1, ptr %r583
  store i64 0, ptr %r600
  br i1 %r599, label %if_t_108, label %if_e_109
if_t_108:
  %r601 = load ptr, ptr %r4
  %r602 = load ptr, ptr %r573
  %r603 = getelementptr inbounds i8, ptr %r602, i64 24
  %r604 = load ptr, ptr %r603
  %r605 = load ptr, ptr %r573
  %r606 = getelementptr inbounds i8, ptr %r605, i64 32
  %r607 = load ptr, ptr %r606
  %r608 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r601, ptr %r604, ptr %r607, ptr @.str_14)
  store ptr %r608, ptr %r609
  %r610 = load ptr, ptr %r609
  %r611 = getelementptr inbounds i8, ptr %r610, i64 16
  %r612 = load ptr, ptr %r611
  %r613 = load ptr, ptr %r579
  %r614 = getelementptr inbounds i8, ptr %r613, i64 24
  %r615 = load ptr, ptr %r614
  %r616 = load ptr, ptr %r579
  %r617 = getelementptr inbounds i8, ptr %r616, i64 32
  %r618 = load ptr, ptr %r617
  %r619 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r612, ptr %r615, ptr %r618, ptr @.str_14)
  store ptr %r619, ptr %r620
  %r621 = load ptr, ptr %r620
  %r622 = getelementptr inbounds i8, ptr %r621, i64 16
  %r623 = load ptr, ptr %r622
  %r624 = getelementptr inbounds i8, ptr %r623, i64 16
  %r625 = load i64, ptr %r624
  %r626 = add i64 %r625, 1
  store i64 %r626, ptr %r627
  %r628 = load ptr, ptr %r620
  %r629 = getelementptr inbounds i8, ptr %r628, i64 16
  %r630 = load ptr, ptr %r629
  %r631 = call ptr @bs_record_reuse(ptr %r630, i64 21)
  %r632 = load i64, ptr %r627
  %r633 = getelementptr inbounds i8, ptr %r631, i64 16
  store i64 %r632, ptr %r633
  %r634 = load i64, ptr %r627
  %r635 = call ptr @bs_int_to_str(i64 %r634)
  %r636 = call ptr @bs_str_concat(ptr @.str_1, ptr %r635)
  %r637 = call ptr @bs_str_concat(ptr %r636, ptr @.str_83)
  %r638 = load ptr, ptr %r609
  %r639 = getelementptr inbounds i8, ptr %r638, i64 24
  %r640 = load ptr, ptr %r639
  %r641 = call ptr @bs_str_concat(ptr %r637, ptr %r640)
  %r642 = call ptr @bs_str_concat(ptr %r641, ptr @.str_84)
  %r643 = load ptr, ptr %r620
  %r644 = getelementptr inbounds i8, ptr %r643, i64 24
  %r645 = load ptr, ptr %r644
  %r646 = call ptr @bs_str_concat(ptr %r642, ptr %r645)
  %r647 = call ptr @bs_str_concat(ptr %r646, ptr @.str_12)
  %r648 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r631, ptr %r647)
  store ptr %r648, ptr %r4
  %r649 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r650 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r650)
  %r651 = getelementptr inbounds i8, ptr %r649, i64 16
  store ptr %r650, ptr %r651
  %r652 = load i64, ptr %r627
  %r653 = call ptr @bs_int_to_str(i64 %r652)
  %r654 = call ptr @bs_str_concat(ptr @.str_36, ptr %r653)
  call void @bs_inc_rc(ptr %r654)
  %r655 = getelementptr inbounds i8, ptr %r649, i64 24
  store ptr %r654, ptr %r655
  call void @bs_inc_rc(ptr @.str_14)
  %r656 = getelementptr inbounds i8, ptr %r649, i64 32
  store ptr @.str_14, ptr %r656
  call void @bs_inc_rc(ptr @.str_60)
  %r657 = getelementptr inbounds i8, ptr %r649, i64 40
  store ptr @.str_60, ptr %r657
  %r658 = load ptr, ptr %r620
  %r659 = icmp ne ptr %r658, %r649
  br i1 %r659, label %arc_d_111, label %arc_s_112
arc_d_111:
  call void @bs_dec_rc(ptr %r658)
  br label %arc_s_112
arc_s_112:
  %r660 = load ptr, ptr %r609
  %r661 = icmp ne ptr %r660, %r649
  br i1 %r661, label %arc_d_113, label %arc_s_114
arc_d_113:
  call void @bs_dec_rc(ptr %r660)
  br label %arc_s_114
arc_s_114:
  %r662 = load ptr, ptr %r579
  %r663 = icmp ne ptr %r662, %r649
  br i1 %r663, label %arc_d_115, label %arc_s_116
arc_d_115:
  call void @bs_dec_rc(ptr %r662)
  br label %arc_s_116
arc_s_116:
  %r664 = load ptr, ptr %r573
  %r665 = icmp ne ptr %r664, %r649
  br i1 %r665, label %arc_d_117, label %arc_s_118
arc_d_117:
  call void @bs_dec_rc(ptr %r664)
  br label %arc_s_118
arc_s_118:
  %r666 = load ptr, ptr %r4
  %r667 = icmp ne ptr %r666, %r649
  br i1 %r667, label %arc_d_119, label %arc_s_120
arc_d_119:
  call void @bs_dec_rc(ptr %r666)
  br label %arc_s_120
arc_s_120:
  ret ptr %r649
if_e_109:
  br label %if_x_110
if_x_110:
  %r668 = load i64, ptr %r600
  %r669 = inttoptr i64 %r668 to ptr
  %r672 = load ptr, ptr %r381
  %r673 = call i8 @bs_str_eq(ptr %r672, ptr @.str_352)
  %r674 = icmp ne i8 %r673, 0
  store i1 %r674, ptr %r671
  br i1 %r674, label %sc_end_122, label %sc_rhs_121
sc_rhs_121:
  %r675 = load ptr, ptr %r381
  %r676 = call i8 @bs_str_eq(ptr %r675, ptr @.str_353)
  %r677 = icmp ne i8 %r676, 0
  store i1 %r677, ptr %r671
  br label %sc_end_122
sc_end_122:
  %r678 = load i1, ptr %r671
  store i1 %r678, ptr %r670
  br i1 %r678, label %sc_rhs_123, label %sc_end_124
sc_rhs_123:
  %r680 = load ptr, ptr %r573
  %r681 = getelementptr inbounds i8, ptr %r680, i64 40
  %r682 = load ptr, ptr %r681
  %r683 = call i8 @bs_str_eq(ptr %r682, ptr @.str_60)
  %r684 = icmp ne i8 %r683, 0
  store i1 %r684, ptr %r679
  br i1 %r684, label %sc_end_126, label %sc_rhs_125
sc_rhs_125:
  %r685 = load ptr, ptr %r579
  %r686 = getelementptr inbounds i8, ptr %r685, i64 40
  %r687 = load ptr, ptr %r686
  %r688 = call i8 @bs_str_eq(ptr %r687, ptr @.str_60)
  %r689 = icmp ne i8 %r688, 0
  store i1 %r689, ptr %r679
  br label %sc_end_126
sc_end_126:
  %r690 = load i1, ptr %r679
  store i1 %r690, ptr %r670
  br label %sc_end_124
sc_end_124:
  %r691 = load i1, ptr %r670
  store i64 0, ptr %r692
  br i1 %r691, label %if_t_127, label %if_e_128
if_t_127:
  %r693 = load ptr, ptr %r4
  %r694 = load ptr, ptr %r573
  %r695 = getelementptr inbounds i8, ptr %r694, i64 24
  %r696 = load ptr, ptr %r695
  %r697 = load ptr, ptr %r573
  %r698 = getelementptr inbounds i8, ptr %r697, i64 32
  %r699 = load ptr, ptr %r698
  %r700 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r693, ptr %r696, ptr %r699, ptr @.str_14)
  store ptr %r700, ptr %r701
  %r702 = load ptr, ptr %r701
  %r703 = getelementptr inbounds i8, ptr %r702, i64 16
  %r704 = load ptr, ptr %r703
  %r705 = load ptr, ptr %r579
  %r706 = getelementptr inbounds i8, ptr %r705, i64 24
  %r707 = load ptr, ptr %r706
  %r708 = load ptr, ptr %r579
  %r709 = getelementptr inbounds i8, ptr %r708, i64 32
  %r710 = load ptr, ptr %r709
  %r711 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r704, ptr %r707, ptr %r710, ptr @.str_14)
  store ptr %r711, ptr %r712
  %r713 = load ptr, ptr %r712
  %r714 = getelementptr inbounds i8, ptr %r713, i64 16
  %r715 = load ptr, ptr %r714
  %r716 = getelementptr inbounds i8, ptr %r715, i64 16
  %r717 = load i64, ptr %r716
  %r718 = add i64 %r717, 1
  store i64 %r718, ptr %r719
  %r720 = load ptr, ptr %r712
  %r721 = getelementptr inbounds i8, ptr %r720, i64 16
  %r722 = load ptr, ptr %r721
  %r723 = getelementptr inbounds i8, ptr %r722, i64 16
  %r724 = load i64, ptr %r723
  %r725 = add i64 %r724, 2
  store i64 %r725, ptr %r726
  %r727 = load ptr, ptr %r381
  %r728 = call i8 @bs_str_eq(ptr %r727, ptr @.str_352)
  %r729 = icmp ne i8 %r728, 0
  store i64 0, ptr %r730
  br i1 %r729, label %if_t_130, label %if_e_131
if_t_130:
  %r731 = ptrtoint ptr @.str_354 to i64
  store i64 %r731, ptr %r730
  br label %if_x_132
if_e_131:
  %r732 = ptrtoint ptr @.str_355 to i64
  store i64 %r732, ptr %r730
  br label %if_x_132
if_x_132:
  %r733 = load i64, ptr %r730
  %r734 = inttoptr i64 %r733 to ptr
  store ptr %r734, ptr %r735
  call void @bs_inc_rc(ptr %r734)
  %r736 = load ptr, ptr %r712
  %r737 = getelementptr inbounds i8, ptr %r736, i64 16
  %r738 = load ptr, ptr %r737
  %r739 = call ptr @bs_record_reuse(ptr %r738, i64 21)
  %r740 = load i64, ptr %r726
  %r741 = getelementptr inbounds i8, ptr %r739, i64 16
  store i64 %r740, ptr %r741
  call void @bs_inc_rc(ptr %r739)
  store ptr %r739, ptr %r4
  %r742 = load ptr, ptr %r4
  %r743 = load i64, ptr %r719
  %r744 = call ptr @bs_int_to_str(i64 %r743)
  %r745 = call ptr @bs_str_concat(ptr @.str_1, ptr %r744)
  %r746 = call ptr @bs_str_concat(ptr %r745, ptr @.str_331)
  %r747 = load ptr, ptr %r701
  %r748 = getelementptr inbounds i8, ptr %r747, i64 24
  %r749 = load ptr, ptr %r748
  %r750 = call ptr @bs_str_concat(ptr %r746, ptr %r749)
  %r751 = call ptr @bs_str_concat(ptr %r750, ptr @.str_84)
  %r752 = load ptr, ptr %r712
  %r753 = getelementptr inbounds i8, ptr %r752, i64 24
  %r754 = load ptr, ptr %r753
  %r755 = call ptr @bs_str_concat(ptr %r751, ptr %r754)
  %r756 = call ptr @bs_str_concat(ptr %r755, ptr @.str_12)
  %r757 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r742, ptr %r756)
  store ptr %r757, ptr %r4
  %r758 = load ptr, ptr %r4
  %r759 = load i64, ptr %r726
  %r760 = call ptr @bs_int_to_str(i64 %r759)
  %r761 = call ptr @bs_str_concat(ptr @.str_1, ptr %r760)
  %r762 = call ptr @bs_str_concat(ptr %r761, ptr @.str_356)
  %r763 = load ptr, ptr %r735
  %r764 = call ptr @bs_str_concat(ptr %r762, ptr %r763)
  %r765 = call ptr @bs_str_concat(ptr %r764, ptr @.str_357)
  %r766 = load i64, ptr %r719
  %r767 = call ptr @bs_int_to_str(i64 %r766)
  %r768 = call ptr @bs_str_concat(ptr %r765, ptr %r767)
  %r769 = call ptr @bs_str_concat(ptr %r768, ptr @.str_73)
  %r770 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r758, ptr %r769)
  store ptr %r770, ptr %r4
  %r771 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r772 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r772)
  %r773 = getelementptr inbounds i8, ptr %r771, i64 16
  store ptr %r772, ptr %r773
  %r774 = load i64, ptr %r726
  %r775 = call ptr @bs_int_to_str(i64 %r774)
  %r776 = call ptr @bs_str_concat(ptr @.str_36, ptr %r775)
  call void @bs_inc_rc(ptr %r776)
  %r777 = getelementptr inbounds i8, ptr %r771, i64 24
  store ptr %r776, ptr %r777
  call void @bs_inc_rc(ptr @.str_48)
  %r778 = getelementptr inbounds i8, ptr %r771, i64 32
  store ptr @.str_48, ptr %r778
  call void @bs_inc_rc(ptr @.str_74)
  %r779 = getelementptr inbounds i8, ptr %r771, i64 40
  store ptr @.str_74, ptr %r779
  %r780 = load ptr, ptr %r735
  %r781 = icmp ne ptr %r780, %r771
  br i1 %r781, label %arc_d_133, label %arc_s_134
arc_d_133:
  call void @bs_dec_rc(ptr %r780)
  br label %arc_s_134
arc_s_134:
  %r782 = load ptr, ptr %r712
  %r783 = icmp ne ptr %r782, %r771
  br i1 %r783, label %arc_d_135, label %arc_s_136
arc_d_135:
  call void @bs_dec_rc(ptr %r782)
  br label %arc_s_136
arc_s_136:
  %r784 = load ptr, ptr %r701
  %r785 = icmp ne ptr %r784, %r771
  br i1 %r785, label %arc_d_137, label %arc_s_138
arc_d_137:
  call void @bs_dec_rc(ptr %r784)
  br label %arc_s_138
arc_s_138:
  %r786 = load ptr, ptr %r579
  %r787 = icmp ne ptr %r786, %r771
  br i1 %r787, label %arc_d_139, label %arc_s_140
arc_d_139:
  call void @bs_dec_rc(ptr %r786)
  br label %arc_s_140
arc_s_140:
  %r788 = load ptr, ptr %r573
  %r789 = icmp ne ptr %r788, %r771
  br i1 %r789, label %arc_d_141, label %arc_s_142
arc_d_141:
  call void @bs_dec_rc(ptr %r788)
  br label %arc_s_142
arc_s_142:
  %r790 = load ptr, ptr %r4
  %r791 = icmp ne ptr %r790, %r771
  br i1 %r791, label %arc_d_143, label %arc_s_144
arc_d_143:
  call void @bs_dec_rc(ptr %r790)
  br label %arc_s_144
arc_s_144:
  ret ptr %r771
if_e_128:
  br label %if_x_129
if_x_129:
  %r792 = load i64, ptr %r692
  %r793 = inttoptr i64 %r792 to ptr
  %r794 = load ptr, ptr %r4
  %r795 = load ptr, ptr %r579
  %r796 = getelementptr inbounds i8, ptr %r795, i64 24
  %r797 = load ptr, ptr %r796
  %r798 = load ptr, ptr %r579
  %r799 = getelementptr inbounds i8, ptr %r798, i64 32
  %r800 = load ptr, ptr %r799
  %r801 = load ptr, ptr %r573
  %r802 = getelementptr inbounds i8, ptr %r801, i64 32
  %r803 = load ptr, ptr %r802
  %r804 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r794, ptr %r797, ptr %r800, ptr %r803)
  store ptr %r804, ptr %r805
  %r806 = load ptr, ptr %r805
  %r807 = getelementptr inbounds i8, ptr %r806, i64 16
  %r808 = load ptr, ptr %r807
  %r809 = getelementptr inbounds i8, ptr %r808, i64 16
  %r810 = load i64, ptr %r809
  %r811 = add i64 %r810, 1
  store i64 %r811, ptr %r812
  %r813 = load ptr, ptr %r805
  %r814 = getelementptr inbounds i8, ptr %r813, i64 16
  %r815 = load ptr, ptr %r814
  %r816 = call ptr @bs_record_reuse(ptr %r815, i64 21)
  %r817 = load i64, ptr %r812
  %r818 = getelementptr inbounds i8, ptr %r816, i64 16
  store i64 %r817, ptr %r818
  call void @bs_inc_rc(ptr %r816)
  store ptr %r816, ptr %r4
  %r824 = load ptr, ptr %r381
  %r825 = call i8 @bs_str_eq(ptr %r824, ptr @.str_352)
  %r826 = icmp ne i8 %r825, 0
  store i1 %r826, ptr %r823
  br i1 %r826, label %sc_end_146, label %sc_rhs_145
sc_rhs_145:
  %r827 = load ptr, ptr %r381
  %r828 = call i8 @bs_str_eq(ptr %r827, ptr @.str_353)
  %r829 = icmp ne i8 %r828, 0
  store i1 %r829, ptr %r823
  br label %sc_end_146
sc_end_146:
  %r830 = load i1, ptr %r823
  store i1 %r830, ptr %r822
  br i1 %r830, label %sc_end_148, label %sc_rhs_147
sc_rhs_147:
  %r831 = load ptr, ptr %r381
  %r832 = call i8 @bs_str_eq(ptr %r831, ptr @.str_358)
  %r833 = icmp ne i8 %r832, 0
  store i1 %r833, ptr %r822
  br label %sc_end_148
sc_end_148:
  %r834 = load i1, ptr %r822
  store i1 %r834, ptr %r821
  br i1 %r834, label %sc_end_150, label %sc_rhs_149
sc_rhs_149:
  %r835 = load ptr, ptr %r381
  %r836 = call i8 @bs_str_eq(ptr %r835, ptr @.str_359)
  %r837 = icmp ne i8 %r836, 0
  store i1 %r837, ptr %r821
  br label %sc_end_150
sc_end_150:
  %r838 = load i1, ptr %r821
  store i1 %r838, ptr %r820
  br i1 %r838, label %sc_end_152, label %sc_rhs_151
sc_rhs_151:
  %r839 = load ptr, ptr %r381
  %r840 = call i8 @bs_str_eq(ptr %r839, ptr @.str_56)
  %r841 = icmp ne i8 %r840, 0
  store i1 %r841, ptr %r820
  br label %sc_end_152
sc_end_152:
  %r842 = load i1, ptr %r820
  store i1 %r842, ptr %r819
  br i1 %r842, label %sc_end_154, label %sc_rhs_153
sc_rhs_153:
  %r843 = load ptr, ptr %r381
  %r844 = call i8 @bs_str_eq(ptr %r843, ptr @.str_360)
  %r845 = icmp ne i8 %r844, 0
  store i1 %r845, ptr %r819
  br label %sc_end_154
sc_end_154:
  %r846 = load i1, ptr %r819
  store i1 %r846, ptr %r847
  %r848 = load ptr, ptr %r573
  %r849 = getelementptr inbounds i8, ptr %r848, i64 32
  %r850 = load ptr, ptr %r849
  %r851 = call i8 @bs_str_eq(ptr %r850, ptr @.str_75)
  %r852 = icmp ne i8 %r851, 0
  store i64 0, ptr %r853
  br i1 %r852, label %if_t_155, label %if_e_156
if_t_155:
  %r854 = load ptr, ptr %r381
  store i64 0, ptr %r855
  %r856 = call i8 @bs_str_eq(ptr %r854, ptr @.str_351)
  %r857 = icmp ne i8 %r856, 0
  br i1 %r857, label %m_arm_159, label %m_next_160
m_arm_159:
  %r858 = ptrtoint ptr @.str_361 to i64
  store i64 %r858, ptr %r855
  br label %m_end_158
m_next_160:
  %r859 = call i8 @bs_str_eq(ptr %r854, ptr @.str_362)
  %r860 = icmp ne i8 %r859, 0
  br i1 %r860, label %m_arm_161, label %m_next_162
m_arm_161:
  %r861 = ptrtoint ptr @.str_363 to i64
  store i64 %r861, ptr %r855
  br label %m_end_158
m_next_162:
  %r862 = call i8 @bs_str_eq(ptr %r854, ptr @.str_364)
  %r863 = icmp ne i8 %r862, 0
  br i1 %r863, label %m_arm_163, label %m_next_164
m_arm_163:
  %r864 = ptrtoint ptr @.str_365 to i64
  store i64 %r864, ptr %r855
  br label %m_end_158
m_next_164:
  %r865 = call i8 @bs_str_eq(ptr %r854, ptr @.str_366)
  %r866 = icmp ne i8 %r865, 0
  br i1 %r866, label %m_arm_165, label %m_next_166
m_arm_165:
  %r867 = ptrtoint ptr @.str_367 to i64
  store i64 %r867, ptr %r855
  br label %m_end_158
m_next_166:
  %r868 = call i8 @bs_str_eq(ptr %r854, ptr @.str_352)
  %r869 = icmp ne i8 %r868, 0
  br i1 %r869, label %m_arm_167, label %m_next_168
m_arm_167:
  %r870 = ptrtoint ptr @.str_368 to i64
  store i64 %r870, ptr %r855
  br label %m_end_158
m_next_168:
  %r871 = call i8 @bs_str_eq(ptr %r854, ptr @.str_353)
  %r872 = icmp ne i8 %r871, 0
  br i1 %r872, label %m_arm_169, label %m_next_170
m_arm_169:
  %r873 = ptrtoint ptr @.str_369 to i64
  store i64 %r873, ptr %r855
  br label %m_end_158
m_next_170:
  %r874 = call i8 @bs_str_eq(ptr %r854, ptr @.str_358)
  %r875 = icmp ne i8 %r874, 0
  br i1 %r875, label %m_arm_171, label %m_next_172
m_arm_171:
  %r876 = ptrtoint ptr @.str_370 to i64
  store i64 %r876, ptr %r855
  br label %m_end_158
m_next_172:
  %r877 = call i8 @bs_str_eq(ptr %r854, ptr @.str_359)
  %r878 = icmp ne i8 %r877, 0
  br i1 %r878, label %m_arm_173, label %m_next_174
m_arm_173:
  %r879 = ptrtoint ptr @.str_371 to i64
  store i64 %r879, ptr %r855
  br label %m_end_158
m_next_174:
  %r880 = call i8 @bs_str_eq(ptr %r854, ptr @.str_56)
  %r881 = icmp ne i8 %r880, 0
  br i1 %r881, label %m_arm_175, label %m_next_176
m_arm_175:
  %r882 = ptrtoint ptr @.str_372 to i64
  store i64 %r882, ptr %r855
  br label %m_end_158
m_next_176:
  %r883 = ptrtoint ptr @.str_373 to i64
  store i64 %r883, ptr %r855
  br label %m_end_158
m_end_158:
  %r884 = load i64, ptr %r855
  %r885 = inttoptr i64 %r884 to ptr
  %r886 = ptrtoint ptr %r885 to i64
  store i64 %r886, ptr %r853
  br label %if_x_157
if_e_156:
  %r887 = load ptr, ptr %r381
  store i64 0, ptr %r888
  %r889 = call i8 @bs_str_eq(ptr %r887, ptr @.str_351)
  %r890 = icmp ne i8 %r889, 0
  br i1 %r890, label %m_arm_178, label %m_next_179
m_arm_178:
  %r891 = ptrtoint ptr @.str_374 to i64
  store i64 %r891, ptr %r888
  br label %m_end_177
m_next_179:
  %r892 = call i8 @bs_str_eq(ptr %r887, ptr @.str_362)
  %r893 = icmp ne i8 %r892, 0
  br i1 %r893, label %m_arm_180, label %m_next_181
m_arm_180:
  %r894 = ptrtoint ptr @.str_375 to i64
  store i64 %r894, ptr %r888
  br label %m_end_177
m_next_181:
  %r895 = call i8 @bs_str_eq(ptr %r887, ptr @.str_364)
  %r896 = icmp ne i8 %r895, 0
  br i1 %r896, label %m_arm_182, label %m_next_183
m_arm_182:
  %r897 = ptrtoint ptr @.str_376 to i64
  store i64 %r897, ptr %r888
  br label %m_end_177
m_next_183:
  %r898 = call i8 @bs_str_eq(ptr %r887, ptr @.str_366)
  %r899 = icmp ne i8 %r898, 0
  br i1 %r899, label %m_arm_184, label %m_next_185
m_arm_184:
  %r900 = ptrtoint ptr @.str_377 to i64
  store i64 %r900, ptr %r888
  br label %m_end_177
m_next_185:
  %r901 = call i8 @bs_str_eq(ptr %r887, ptr @.str_378)
  %r902 = icmp ne i8 %r901, 0
  br i1 %r902, label %m_arm_186, label %m_next_187
m_arm_186:
  %r903 = ptrtoint ptr @.str_379 to i64
  store i64 %r903, ptr %r888
  br label %m_end_177
m_next_187:
  %r904 = call i8 @bs_str_eq(ptr %r887, ptr @.str_380)
  %r905 = icmp ne i8 %r904, 0
  br i1 %r905, label %m_arm_188, label %m_next_189
m_arm_188:
  %r906 = ptrtoint ptr @.str_381 to i64
  store i64 %r906, ptr %r888
  br label %m_end_177
m_next_189:
  %r907 = call i8 @bs_str_eq(ptr %r887, ptr @.str_382)
  %r908 = icmp ne i8 %r907, 0
  br i1 %r908, label %m_arm_190, label %m_next_191
m_arm_190:
  %r909 = ptrtoint ptr @.str_383 to i64
  store i64 %r909, ptr %r888
  br label %m_end_177
m_next_191:
  %r910 = call i8 @bs_str_eq(ptr %r887, ptr @.str_384)
  %r911 = icmp ne i8 %r910, 0
  br i1 %r911, label %m_arm_192, label %m_next_193
m_arm_192:
  %r912 = ptrtoint ptr @.str_385 to i64
  store i64 %r912, ptr %r888
  br label %m_end_177
m_next_193:
  %r913 = call i8 @bs_str_eq(ptr %r887, ptr @.str_386)
  %r914 = icmp ne i8 %r913, 0
  br i1 %r914, label %m_arm_194, label %m_next_195
m_arm_194:
  %r915 = ptrtoint ptr @.str_387 to i64
  store i64 %r915, ptr %r888
  br label %m_end_177
m_next_195:
  %r916 = call i8 @bs_str_eq(ptr %r887, ptr @.str_388)
  %r917 = icmp ne i8 %r916, 0
  br i1 %r917, label %m_arm_196, label %m_next_197
m_arm_196:
  %r918 = ptrtoint ptr @.str_389 to i64
  store i64 %r918, ptr %r888
  br label %m_end_177
m_next_197:
  %r919 = call i8 @bs_str_eq(ptr %r887, ptr @.str_352)
  %r920 = icmp ne i8 %r919, 0
  br i1 %r920, label %m_arm_198, label %m_next_199
m_arm_198:
  %r921 = load ptr, ptr %r573
  %r922 = getelementptr inbounds i8, ptr %r921, i64 32
  %r923 = load ptr, ptr %r922
  %r924 = call ptr @bs_str_concat(ptr @.str_390, ptr %r923)
  %r925 = ptrtoint ptr %r924 to i64
  store i64 %r925, ptr %r888
  br label %m_end_177
m_next_199:
  %r926 = call i8 @bs_str_eq(ptr %r887, ptr @.str_353)
  %r927 = icmp ne i8 %r926, 0
  br i1 %r927, label %m_arm_200, label %m_next_201
m_arm_200:
  %r928 = load ptr, ptr %r573
  %r929 = getelementptr inbounds i8, ptr %r928, i64 32
  %r930 = load ptr, ptr %r929
  %r931 = call ptr @bs_str_concat(ptr @.str_391, ptr %r930)
  %r932 = ptrtoint ptr %r931 to i64
  store i64 %r932, ptr %r888
  br label %m_end_177
m_next_201:
  %r933 = call i8 @bs_str_eq(ptr %r887, ptr @.str_358)
  %r934 = icmp ne i8 %r933, 0
  br i1 %r934, label %m_arm_202, label %m_next_203
m_arm_202:
  %r935 = ptrtoint ptr @.str_392 to i64
  store i64 %r935, ptr %r888
  br label %m_end_177
m_next_203:
  %r936 = call i8 @bs_str_eq(ptr %r887, ptr @.str_359)
  %r937 = icmp ne i8 %r936, 0
  br i1 %r937, label %m_arm_204, label %m_next_205
m_arm_204:
  %r938 = ptrtoint ptr @.str_393 to i64
  store i64 %r938, ptr %r888
  br label %m_end_177
m_next_205:
  %r939 = call i8 @bs_str_eq(ptr %r887, ptr @.str_56)
  %r940 = icmp ne i8 %r939, 0
  br i1 %r940, label %m_arm_206, label %m_next_207
m_arm_206:
  %r941 = ptrtoint ptr @.str_394 to i64
  store i64 %r941, ptr %r888
  br label %m_end_177
m_next_207:
  %r942 = ptrtoint ptr @.str_395 to i64
  store i64 %r942, ptr %r888
  br label %m_end_177
m_end_177:
  %r943 = load i64, ptr %r888
  %r944 = inttoptr i64 %r943 to ptr
  %r945 = ptrtoint ptr %r944 to i64
  store i64 %r945, ptr %r853
  br label %if_x_157
if_x_157:
  %r946 = load i64, ptr %r853
  %r947 = inttoptr i64 %r946 to ptr
  store ptr %r947, ptr %r948
  call void @bs_inc_rc(ptr %r947)
  %r949 = load ptr, ptr %r4
  %r950 = load i64, ptr %r812
  %r951 = call ptr @bs_int_to_str(i64 %r950)
  %r952 = call ptr @bs_str_concat(ptr @.str_1, ptr %r951)
  %r953 = call ptr @bs_str_concat(ptr %r952, ptr @.str_396)
  %r954 = load ptr, ptr %r948
  %r955 = call ptr @bs_str_concat(ptr %r953, ptr %r954)
  %r956 = call ptr @bs_str_concat(ptr %r955, ptr @.str_40)
  %r957 = load ptr, ptr %r573
  %r958 = getelementptr inbounds i8, ptr %r957, i64 24
  %r959 = load ptr, ptr %r958
  %r960 = call ptr @bs_str_concat(ptr %r956, ptr %r959)
  %r961 = call ptr @bs_str_concat(ptr %r960, ptr @.str_7)
  %r962 = load ptr, ptr %r805
  %r963 = getelementptr inbounds i8, ptr %r962, i64 24
  %r964 = load ptr, ptr %r963
  %r965 = call ptr @bs_str_concat(ptr %r961, ptr %r964)
  %r966 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r949, ptr %r965)
  store ptr %r966, ptr %r4
  %r967 = load i1, ptr %r847
  store i64 0, ptr %r968
  br i1 %r967, label %if_t_208, label %if_e_209
if_t_208:
  %r969 = ptrtoint ptr @.str_48 to i64
  store i64 %r969, ptr %r968
  br label %if_x_210
if_e_209:
  %r970 = load ptr, ptr %r573
  %r971 = getelementptr inbounds i8, ptr %r970, i64 32
  %r972 = load ptr, ptr %r971
  %r973 = ptrtoint ptr %r972 to i64
  store i64 %r973, ptr %r968
  br label %if_x_210
if_x_210:
  %r974 = load i64, ptr %r968
  %r975 = inttoptr i64 %r974 to ptr
  store ptr %r975, ptr %r976
  call void @bs_inc_rc(ptr %r975)
  %r977 = load i1, ptr %r847
  store i64 0, ptr %r978
  br i1 %r977, label %if_t_211, label %if_e_212
if_t_211:
  %r979 = ptrtoint ptr @.str_74 to i64
  store i64 %r979, ptr %r978
  br label %if_x_213
if_e_212:
  %r980 = load ptr, ptr %r573
  %r981 = getelementptr inbounds i8, ptr %r980, i64 40
  %r982 = load ptr, ptr %r981
  %r983 = ptrtoint ptr %r982 to i64
  store i64 %r983, ptr %r978
  br label %if_x_213
if_x_213:
  %r984 = load i64, ptr %r978
  %r985 = inttoptr i64 %r984 to ptr
  store ptr %r985, ptr %r986
  call void @bs_inc_rc(ptr %r985)
  %r987 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r988 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r988)
  %r989 = getelementptr inbounds i8, ptr %r987, i64 16
  store ptr %r988, ptr %r989
  %r990 = load i64, ptr %r812
  %r991 = call ptr @bs_int_to_str(i64 %r990)
  %r992 = call ptr @bs_str_concat(ptr @.str_36, ptr %r991)
  call void @bs_inc_rc(ptr %r992)
  %r993 = getelementptr inbounds i8, ptr %r987, i64 24
  store ptr %r992, ptr %r993
  %r994 = load ptr, ptr %r976
  call void @bs_inc_rc(ptr %r994)
  %r995 = getelementptr inbounds i8, ptr %r987, i64 32
  store ptr %r994, ptr %r995
  %r996 = load ptr, ptr %r986
  call void @bs_inc_rc(ptr %r996)
  %r997 = getelementptr inbounds i8, ptr %r987, i64 40
  store ptr %r996, ptr %r997
  %r998 = load ptr, ptr %r986
  %r999 = icmp ne ptr %r998, %r987
  br i1 %r999, label %arc_d_214, label %arc_s_215
arc_d_214:
  call void @bs_dec_rc(ptr %r998)
  br label %arc_s_215
arc_s_215:
  %r1000 = load ptr, ptr %r976
  %r1001 = icmp ne ptr %r1000, %r987
  br i1 %r1001, label %arc_d_216, label %arc_s_217
arc_d_216:
  call void @bs_dec_rc(ptr %r1000)
  br label %arc_s_217
arc_s_217:
  %r1002 = load ptr, ptr %r948
  %r1003 = icmp ne ptr %r1002, %r987
  br i1 %r1003, label %arc_d_218, label %arc_s_219
arc_d_218:
  call void @bs_dec_rc(ptr %r1002)
  br label %arc_s_219
arc_s_219:
  %r1004 = load ptr, ptr %r805
  %r1005 = icmp ne ptr %r1004, %r987
  br i1 %r1005, label %arc_d_220, label %arc_s_221
arc_d_220:
  call void @bs_dec_rc(ptr %r1004)
  br label %arc_s_221
arc_s_221:
  %r1006 = load ptr, ptr %r579
  %r1007 = icmp ne ptr %r1006, %r987
  br i1 %r1007, label %arc_d_222, label %arc_s_223
arc_d_222:
  call void @bs_dec_rc(ptr %r1006)
  br label %arc_s_223
arc_s_223:
  %r1008 = load ptr, ptr %r573
  %r1009 = icmp ne ptr %r1008, %r987
  br i1 %r1009, label %arc_d_224, label %arc_s_225
arc_d_224:
  call void @bs_dec_rc(ptr %r1008)
  br label %arc_s_225
arc_s_225:
  %r1010 = ptrtoint ptr %r987 to i64
  store i64 %r1010, ptr %r391
  br label %if_x_85
if_e_84:
  br label %if_x_85
if_x_85:
  %r1011 = load i64, ptr %r391
  %r1012 = inttoptr i64 %r1011 to ptr
  %r1013 = ptrtoint ptr %r1012 to i64
  store i64 %r1013, ptr %r6
  br label %m_end_1
m_next_82:
  %r1014 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1015 = load i64, ptr %r1014
  %r1016 = icmp eq i64 %r1015, 19
  br i1 %r1016, label %m_arm_226, label %m_next_227
m_arm_226:
  %r1017 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1018 = load i64, ptr %r1017
  %r1020 = inttoptr i64 %r1018 to ptr
  store ptr %r1020, ptr %r1019
  %r1021 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1022 = load i64, ptr %r1021
  %r1024 = inttoptr i64 %r1022 to ptr
  store ptr %r1024, ptr %r1023
  store i64 0, ptr %r1025
  br i1 true, label %if_t_228, label %if_e_229
if_t_228:
  %r1026 = load ptr, ptr %r1019
  store i64 0, ptr %r1027
  %r1028 = getelementptr inbounds i8, ptr %r1026, i64 16
  %r1029 = load i64, ptr %r1028
  %r1030 = icmp eq i64 %r1029, 15
  br i1 %r1030, label %m_arm_232, label %m_next_233
m_arm_232:
  %r1031 = getelementptr inbounds i8, ptr %r1026, i64 24
  %r1032 = load i64, ptr %r1031
  %r1034 = inttoptr i64 %r1032 to ptr
  store ptr %r1034, ptr %r1033
  store i64 0, ptr %r1035
  br i1 true, label %if_t_234, label %if_e_235
if_t_234:
  %r1036 = load ptr, ptr %r1033
  %r1037 = call ptr @bs_str_concat(ptr %r1036, ptr @.str_85)
  %r1038 = load ptr, ptr %r1023
  %r1039 = call ptr @bs_str_concat(ptr %r1037, ptr %r1038)
  store ptr %r1039, ptr %r1040
  %r1041 = load ptr, ptr %r4
  %r1042 = getelementptr inbounds i8, ptr %r1041, i64 144
  %r1043 = load ptr, ptr %r1042
  %r1044 = load ptr, ptr %r1040
  %r1045 = call i8 @bs_map_has(ptr %r1043, ptr %r1044)
  %r1046 = icmp ne i8 %r1045, 0
  store i64 0, ptr %r1047
  br i1 %r1046, label %if_t_237, label %if_e_238
if_t_237:
  %r1048 = load ptr, ptr %r4
  %r1049 = getelementptr inbounds i8, ptr %r1048, i64 144
  %r1050 = load ptr, ptr %r1049
  %r1051 = load ptr, ptr %r1040
  %r1052 = call ptr @bs_map_get(ptr %r1050, ptr %r1051)
  %r1053 = getelementptr inbounds i8, ptr %r1052, i64 16
  %r1054 = load i64, ptr %r1053
  %r1055 = icmp eq i64 %r1054, 0
  br i1 %r1055, label %coal_fb_240, label %coal_ok_241
coal_fb_240:
  store i64 0, ptr %r1056
  br label %coal_end_242
coal_ok_241:
  %r1057 = getelementptr inbounds i8, ptr %r1052, i64 24
  %r1058 = load i64, ptr %r1057
  store i64 %r1058, ptr %r1056
  br label %coal_end_242
coal_end_242:
  %r1059 = load i64, ptr %r1056
  store i64 %r1059, ptr %r1060
  %r1061 = load ptr, ptr %r4
  %r1062 = load i64, ptr %r1060
  %r1063 = call ptr @bs_list_alloc(i64 0)
  %r1064 = load ptr, ptr %r1033
  %r1065 = call ptr @bs_fn_core_llvm_ir_bs_emit_alloc_enum(ptr %r1061, i64 %r1062, ptr %r1063, ptr %r1064)
  %r1066 = load ptr, ptr %r4
  %r1067 = icmp ne ptr %r1066, %r1065
  br i1 %r1067, label %arc_d_243, label %arc_s_244
arc_d_243:
  call void @bs_dec_rc(ptr %r1066)
  br label %arc_s_244
arc_s_244:
  ret ptr %r1065
if_e_238:
  br label %if_x_239
if_x_239:
  %r1068 = load i64, ptr %r1047
  %r1069 = inttoptr i64 %r1068 to ptr
  %r1070 = ptrtoint ptr %r1069 to i64
  store i64 %r1070, ptr %r1035
  br label %if_x_236
if_e_235:
  br label %if_x_236
if_x_236:
  %r1071 = load i64, ptr %r1035
  %r1072 = inttoptr i64 %r1071 to ptr
  %r1073 = ptrtoint ptr %r1072 to i64
  store i64 %r1073, ptr %r1027
  br label %m_end_231
m_next_233:
  store i64 0, ptr %r1074
  br i1 true, label %if_t_245, label %if_e_246
if_t_245:
  store i64 0, ptr %r1074
  br label %if_x_247
if_e_246:
  br label %if_x_247
if_x_247:
  %r1075 = load i64, ptr %r1074
  store i64 %r1075, ptr %r1027
  br label %m_end_231
m_end_231:
  %r1076 = load i64, ptr %r1027
  %r1077 = inttoptr i64 %r1076 to ptr
  %r1078 = load ptr, ptr %r4
  %r1079 = load ptr, ptr %r1019
  %r1080 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1078, ptr %r1079)
  store ptr %r1080, ptr %r1081
  %r1082 = load ptr, ptr %r1081
  %r1083 = getelementptr inbounds i8, ptr %r1082, i64 16
  %r1084 = load ptr, ptr %r1083
  %r1085 = load ptr, ptr %r1081
  %r1086 = getelementptr inbounds i8, ptr %r1085, i64 24
  %r1087 = load ptr, ptr %r1086
  %r1088 = load ptr, ptr %r1081
  %r1089 = getelementptr inbounds i8, ptr %r1088, i64 32
  %r1090 = load ptr, ptr %r1089
  %r1091 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1084, ptr %r1087, ptr %r1090, ptr @.str_14)
  store ptr %r1091, ptr %r1092
  %r1093 = load ptr, ptr %r1092
  %r1094 = getelementptr inbounds i8, ptr %r1093, i64 16
  %r1095 = load ptr, ptr %r1094
  %r1096 = getelementptr inbounds i8, ptr %r1095, i64 128
  %r1097 = load ptr, ptr %r1096
  %r1098 = load ptr, ptr %r1081
  %r1099 = getelementptr inbounds i8, ptr %r1098, i64 40
  %r1100 = load ptr, ptr %r1099
  %r1101 = call ptr @bs_fn_core_llvm_ir_bs_find_type_def(ptr %r1097, ptr %r1100)
  store ptr %r1101, ptr %r1102
  %r1103 = load ptr, ptr %r1102
  %r1104 = load ptr, ptr %r1023
  %r1105 = call i64 @bs_fn_core_llvm_ir_bs_find_field_idx(ptr %r1103, ptr %r1104)
  store i64 %r1105, ptr %r1106
  %r1107 = load ptr, ptr %r1102
  %r1108 = load ptr, ptr %r1023
  %r1109 = call ptr @bs_fn_core_llvm_ir_bs_find_field_ty(ptr %r1107, ptr %r1108)
  store ptr %r1109, ptr %r1110
  %r1111 = load ptr, ptr %r1110
  %r1112 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r1111)
  store ptr %r1112, ptr %r1113
  %r1114 = load i64, ptr %r1106
  %r1115 = mul i64 %r1114, 8
  %r1116 = add i64 16, %r1115
  store i64 %r1116, ptr %r1117
  %r1118 = load ptr, ptr %r1092
  %r1119 = getelementptr inbounds i8, ptr %r1118, i64 16
  %r1120 = load ptr, ptr %r1119
  %r1121 = getelementptr inbounds i8, ptr %r1120, i64 16
  %r1122 = load i64, ptr %r1121
  %r1123 = add i64 %r1122, 1
  store i64 %r1123, ptr %r1124
  %r1125 = load ptr, ptr %r1092
  %r1126 = getelementptr inbounds i8, ptr %r1125, i64 16
  %r1127 = load ptr, ptr %r1126
  %r1128 = getelementptr inbounds i8, ptr %r1127, i64 16
  %r1129 = load i64, ptr %r1128
  %r1130 = add i64 %r1129, 2
  store i64 %r1130, ptr %r1131
  %r1132 = load ptr, ptr %r1092
  %r1133 = getelementptr inbounds i8, ptr %r1132, i64 16
  %r1134 = load ptr, ptr %r1133
  %r1135 = call ptr @bs_record_reuse(ptr %r1134, i64 21)
  %r1136 = load i64, ptr %r1131
  %r1137 = getelementptr inbounds i8, ptr %r1135, i64 16
  store i64 %r1136, ptr %r1137
  call void @bs_inc_rc(ptr %r1135)
  store ptr %r1135, ptr %r4
  %r1138 = load ptr, ptr %r4
  %r1139 = load i64, ptr %r1124
  %r1140 = call ptr @bs_int_to_str(i64 %r1139)
  %r1141 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1140)
  %r1142 = call ptr @bs_str_concat(ptr %r1141, ptr @.str_18)
  %r1143 = load ptr, ptr %r1092
  %r1144 = getelementptr inbounds i8, ptr %r1143, i64 24
  %r1145 = load ptr, ptr %r1144
  %r1146 = call ptr @bs_str_concat(ptr %r1142, ptr %r1145)
  %r1147 = call ptr @bs_str_concat(ptr %r1146, ptr @.str_47)
  %r1148 = load i64, ptr %r1117
  %r1149 = call ptr @bs_int_to_str(i64 %r1148)
  %r1150 = call ptr @bs_str_concat(ptr %r1147, ptr %r1149)
  %r1151 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1138, ptr %r1150)
  store ptr %r1151, ptr %r4
  %r1152 = load ptr, ptr %r4
  %r1153 = load i64, ptr %r1131
  %r1154 = call ptr @bs_int_to_str(i64 %r1153)
  %r1155 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1154)
  %r1156 = call ptr @bs_str_concat(ptr %r1155, ptr @.str_86)
  %r1157 = load ptr, ptr %r1113
  %r1158 = call ptr @bs_str_concat(ptr %r1156, ptr %r1157)
  %r1159 = call ptr @bs_str_concat(ptr %r1158, ptr @.str_30)
  %r1160 = load i64, ptr %r1124
  %r1161 = call ptr @bs_int_to_str(i64 %r1160)
  %r1162 = call ptr @bs_str_concat(ptr %r1159, ptr %r1161)
  %r1163 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1152, ptr %r1162)
  store ptr %r1163, ptr %r4
  %r1164 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1165 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1165)
  %r1166 = getelementptr inbounds i8, ptr %r1164, i64 16
  store ptr %r1165, ptr %r1166
  %r1167 = load i64, ptr %r1131
  %r1168 = call ptr @bs_int_to_str(i64 %r1167)
  %r1169 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1168)
  call void @bs_inc_rc(ptr %r1169)
  %r1170 = getelementptr inbounds i8, ptr %r1164, i64 24
  store ptr %r1169, ptr %r1170
  %r1171 = load ptr, ptr %r1113
  call void @bs_inc_rc(ptr %r1171)
  %r1172 = getelementptr inbounds i8, ptr %r1164, i64 32
  store ptr %r1171, ptr %r1172
  %r1173 = load ptr, ptr %r1110
  call void @bs_inc_rc(ptr %r1173)
  %r1174 = getelementptr inbounds i8, ptr %r1164, i64 40
  store ptr %r1173, ptr %r1174
  %r1175 = load ptr, ptr %r1113
  %r1176 = icmp ne ptr %r1175, %r1164
  br i1 %r1176, label %arc_d_248, label %arc_s_249
arc_d_248:
  call void @bs_dec_rc(ptr %r1175)
  br label %arc_s_249
arc_s_249:
  %r1177 = load ptr, ptr %r1110
  %r1178 = icmp ne ptr %r1177, %r1164
  br i1 %r1178, label %arc_d_250, label %arc_s_251
arc_d_250:
  call void @bs_dec_rc(ptr %r1177)
  br label %arc_s_251
arc_s_251:
  %r1179 = load ptr, ptr %r1102
  %r1180 = icmp ne ptr %r1179, %r1164
  br i1 %r1180, label %arc_d_252, label %arc_s_253
arc_d_252:
  call void @bs_dec_rc(ptr %r1179)
  br label %arc_s_253
arc_s_253:
  %r1181 = load ptr, ptr %r1092
  %r1182 = icmp ne ptr %r1181, %r1164
  br i1 %r1182, label %arc_d_254, label %arc_s_255
arc_d_254:
  call void @bs_dec_rc(ptr %r1181)
  br label %arc_s_255
arc_s_255:
  %r1183 = load ptr, ptr %r1081
  %r1184 = icmp ne ptr %r1183, %r1164
  br i1 %r1184, label %arc_d_256, label %arc_s_257
arc_d_256:
  call void @bs_dec_rc(ptr %r1183)
  br label %arc_s_257
arc_s_257:
  %r1185 = ptrtoint ptr %r1164 to i64
  store i64 %r1185, ptr %r1025
  br label %if_x_230
if_e_229:
  br label %if_x_230
if_x_230:
  %r1186 = load i64, ptr %r1025
  %r1187 = inttoptr i64 %r1186 to ptr
  %r1188 = ptrtoint ptr %r1187 to i64
  store i64 %r1188, ptr %r6
  br label %m_end_1
m_next_227:
  %r1189 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1190 = load i64, ptr %r1189
  %r1191 = icmp eq i64 %r1190, 21
  br i1 %r1191, label %m_arm_258, label %m_next_259
m_arm_258:
  %r1192 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1193 = load i64, ptr %r1192
  %r1195 = inttoptr i64 %r1193 to ptr
  store ptr %r1195, ptr %r1194
  store i64 0, ptr %r1196
  br i1 true, label %if_t_260, label %if_e_261
if_t_260:
  %r1197 = load ptr, ptr %r1194
  %r1198 = getelementptr inbounds i8, ptr %r1197, i64 12
  %r1199 = load i32, ptr %r1198
  %r1200 = zext i32 %r1199 to i64
  store i64 %r1200, ptr %r1201
  %r1202 = load ptr, ptr %r4
  %r1203 = getelementptr inbounds i8, ptr %r1202, i64 16
  %r1204 = load i64, ptr %r1203
  %r1205 = add i64 %r1204, 1
  store i64 %r1205, ptr %r1206
  %r1207 = load i64, ptr %r1206
  %r1208 = call ptr @bs_int_to_str(i64 %r1207)
  %r1209 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1208)
  store ptr %r1209, ptr %r1210
  %r1211 = load ptr, ptr %r4
  %r1212 = call ptr @bs_record_reuse(ptr %r1211, i64 21)
  %r1213 = load i64, ptr %r1206
  %r1214 = getelementptr inbounds i8, ptr %r1212, i64 16
  store i64 %r1213, ptr %r1214
  %r1215 = load ptr, ptr %r1210
  %r1216 = call ptr @bs_str_concat(ptr @.str_70, ptr %r1215)
  %r1217 = call ptr @bs_str_concat(ptr %r1216, ptr @.str_397)
  %r1218 = load i64, ptr %r1201
  %r1219 = call ptr @bs_int_to_str(i64 %r1218)
  %r1220 = call ptr @bs_str_concat(ptr %r1217, ptr %r1219)
  %r1221 = call ptr @bs_str_concat(ptr %r1220, ptr @.str_12)
  %r1222 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1212, ptr %r1221)
  store ptr %r1222, ptr %r4
  store ptr @.str_57, ptr %r1223
  %r1224 = load i64, ptr %r1201
  %r1225 = icmp sgt i64 %r1224, 0
  store i64 0, ptr %r1226
  br i1 %r1225, label %if_t_263, label %if_e_264
if_t_263:
  %r1227 = load ptr, ptr %r4
  %r1228 = getelementptr inbounds i8, ptr %r1227, i64 16
  %r1229 = load i64, ptr %r1228
  %r1230 = add i64 %r1229, 1
  store i64 %r1230, ptr %r1231
  %r1232 = load ptr, ptr %r4
  %r1233 = getelementptr inbounds i8, ptr %r1232, i64 16
  %r1234 = load i64, ptr %r1233
  %r1235 = add i64 %r1234, 2
  store i64 %r1235, ptr %r1236
  %r1237 = load i64, ptr %r1236
  %r1238 = call ptr @bs_int_to_str(i64 %r1237)
  %r1239 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1238)
  store ptr %r1239, ptr %r1240
  %r1241 = load ptr, ptr %r4
  %r1242 = call ptr @bs_record_reuse(ptr %r1241, i64 21)
  %r1243 = load i64, ptr %r1236
  %r1244 = getelementptr inbounds i8, ptr %r1242, i64 16
  store i64 %r1243, ptr %r1244
  call void @bs_inc_rc(ptr %r1242)
  store ptr %r1242, ptr %r4
  %r1245 = load ptr, ptr %r4
  %r1246 = load i64, ptr %r1231
  %r1247 = call ptr @bs_int_to_str(i64 %r1246)
  %r1248 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1247)
  %r1249 = call ptr @bs_str_concat(ptr %r1248, ptr @.str_18)
  %r1250 = load ptr, ptr %r1210
  %r1251 = call ptr @bs_str_concat(ptr %r1249, ptr %r1250)
  %r1252 = call ptr @bs_str_concat(ptr %r1251, ptr @.str_23)
  %r1253 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1245, ptr %r1252)
  store ptr %r1253, ptr %r4
  %r1254 = load ptr, ptr %r4
  %r1255 = load ptr, ptr %r1240
  %r1256 = call ptr @bs_str_concat(ptr @.str_70, ptr %r1255)
  %r1257 = call ptr @bs_str_concat(ptr %r1256, ptr @.str_24)
  %r1258 = load i64, ptr %r1231
  %r1259 = call ptr @bs_int_to_str(i64 %r1258)
  %r1260 = call ptr @bs_str_concat(ptr %r1257, ptr %r1259)
  %r1261 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1254, ptr %r1260)
  store ptr %r1261, ptr %r4
  store i64 0, ptr %r1262
  br label %w_c_266
w_c_266:
  %r1263 = load i64, ptr %r1262
  %r1264 = load i64, ptr %r1201
  %r1265 = icmp slt i64 %r1263, %r1264
  br i1 %r1265, label %w_b_267, label %w_e_268
w_b_267:
  %r1266 = load ptr, ptr %r4
  %r1267 = load ptr, ptr %r1194
  %r1268 = load i64, ptr %r1262
  %r1269 = getelementptr inbounds i8, ptr %r1267, i64 24
  %r1270 = load ptr, ptr %r1269
  %r1271 = getelementptr inbounds i64, ptr %r1270, i64 %r1268
  %r1272 = load i64, ptr %r1271
  %r1273 = inttoptr i64 %r1272 to ptr
  %r1274 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1266, ptr %r1273)
  store ptr %r1274, ptr %r1275
  %r1276 = load ptr, ptr %r1275
  %r1277 = getelementptr inbounds i8, ptr %r1276, i64 16
  %r1278 = load ptr, ptr %r1277
  call void @bs_inc_rc(ptr %r1278)
  store ptr %r1278, ptr %r4
  %r1279 = load i64, ptr %r1262
  %r1280 = icmp eq i64 %r1279, 0
  store i64 0, ptr %r1281
  br i1 %r1280, label %if_t_269, label %if_e_270
if_t_269:
  %r1282 = load ptr, ptr %r1275
  %r1283 = getelementptr inbounds i8, ptr %r1282, i64 40
  %r1284 = load ptr, ptr %r1283
  call void @bs_inc_rc(ptr %r1284)
  store ptr %r1284, ptr %r1223
  store i64 0, ptr %r1281
  br label %if_x_271
if_e_270:
  br label %if_x_271
if_x_271:
  %r1285 = load i64, ptr %r1281
  %r1286 = load ptr, ptr %r1275
  %r1287 = getelementptr inbounds i8, ptr %r1286, i64 32
  %r1288 = load ptr, ptr %r1287
  %r1289 = call i8 @bs_str_eq(ptr %r1288, ptr @.str_14)
  %r1290 = icmp ne i8 %r1289, 0
  store i64 0, ptr %r1291
  br i1 %r1290, label %if_t_272, label %if_e_273
if_t_272:
  %r1292 = load ptr, ptr %r4
  %r1293 = load ptr, ptr %r1275
  %r1294 = getelementptr inbounds i8, ptr %r1293, i64 24
  %r1295 = load ptr, ptr %r1294
  %r1296 = call ptr @bs_str_concat(ptr @.str_45, ptr %r1295)
  %r1297 = call ptr @bs_str_concat(ptr %r1296, ptr @.str_12)
  %r1298 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1292, ptr %r1297)
  store ptr %r1298, ptr %r4
  store i64 0, ptr %r1291
  br label %if_x_274
if_e_273:
  br label %if_x_274
if_x_274:
  %r1299 = load i64, ptr %r1291
  %r1300 = load ptr, ptr %r4
  %r1301 = load ptr, ptr %r1275
  %r1302 = getelementptr inbounds i8, ptr %r1301, i64 24
  %r1303 = load ptr, ptr %r1302
  %r1304 = load ptr, ptr %r1275
  %r1305 = getelementptr inbounds i8, ptr %r1304, i64 32
  %r1306 = load ptr, ptr %r1305
  %r1307 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1300, ptr %r1303, ptr %r1306, ptr @.str_37)
  store ptr %r1307, ptr %r1308
  %r1309 = load ptr, ptr %r1308
  %r1310 = getelementptr inbounds i8, ptr %r1309, i64 16
  %r1311 = load ptr, ptr %r1310
  %r1312 = getelementptr inbounds i8, ptr %r1311, i64 16
  %r1313 = load i64, ptr %r1312
  %r1314 = add i64 %r1313, 1
  store i64 %r1314, ptr %r1315
  %r1316 = load ptr, ptr %r1308
  %r1317 = getelementptr inbounds i8, ptr %r1316, i64 16
  %r1318 = load ptr, ptr %r1317
  %r1319 = call ptr @bs_record_reuse(ptr %r1318, i64 21)
  %r1320 = load i64, ptr %r1315
  %r1321 = getelementptr inbounds i8, ptr %r1319, i64 16
  store i64 %r1320, ptr %r1321
  %r1322 = load i64, ptr %r1315
  %r1323 = call ptr @bs_int_to_str(i64 %r1322)
  %r1324 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1323)
  %r1325 = call ptr @bs_str_concat(ptr %r1324, ptr @.str_398)
  %r1326 = load ptr, ptr %r1240
  %r1327 = call ptr @bs_str_concat(ptr %r1325, ptr %r1326)
  %r1328 = call ptr @bs_str_concat(ptr %r1327, ptr @.str_47)
  %r1329 = load i64, ptr %r1262
  %r1330 = call ptr @bs_int_to_str(i64 %r1329)
  %r1331 = call ptr @bs_str_concat(ptr %r1328, ptr %r1330)
  %r1332 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1319, ptr %r1331)
  store ptr %r1332, ptr %r4
  %r1333 = load ptr, ptr %r4
  %r1334 = load ptr, ptr %r1308
  %r1335 = getelementptr inbounds i8, ptr %r1334, i64 24
  %r1336 = load ptr, ptr %r1335
  %r1337 = call ptr @bs_str_concat(ptr @.str_107, ptr %r1336)
  %r1338 = call ptr @bs_str_concat(ptr %r1337, ptr @.str_30)
  %r1339 = load i64, ptr %r1315
  %r1340 = call ptr @bs_int_to_str(i64 %r1339)
  %r1341 = call ptr @bs_str_concat(ptr %r1338, ptr %r1340)
  %r1342 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1333, ptr %r1341)
  store ptr %r1342, ptr %r4
  %r1343 = load i64, ptr %r1262
  %r1344 = add i64 %r1343, 1
  store i64 %r1344, ptr %r1262
  %r1345 = load ptr, ptr %r1308
  call void @bs_dec_rc(ptr %r1345)
  %r1346 = load ptr, ptr %r1275
  call void @bs_dec_rc(ptr %r1346)
  br label %w_c_266
w_e_268:
  store i64 0, ptr %r1226
  br label %if_x_265
if_e_264:
  br label %if_x_265
if_x_265:
  %r1347 = load i64, ptr %r1226
  %r1348 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1349 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1349)
  %r1350 = getelementptr inbounds i8, ptr %r1348, i64 16
  store ptr %r1349, ptr %r1350
  %r1351 = load ptr, ptr %r1210
  call void @bs_inc_rc(ptr %r1351)
  %r1352 = getelementptr inbounds i8, ptr %r1348, i64 24
  store ptr %r1351, ptr %r1352
  call void @bs_inc_rc(ptr @.str_14)
  %r1353 = getelementptr inbounds i8, ptr %r1348, i64 32
  store ptr @.str_14, ptr %r1353
  %r1354 = load ptr, ptr %r1223
  %r1355 = call ptr @bs_str_concat(ptr @.str_55, ptr %r1354)
  %r1356 = call ptr @bs_str_concat(ptr %r1355, ptr @.str_56)
  call void @bs_inc_rc(ptr %r1356)
  %r1357 = getelementptr inbounds i8, ptr %r1348, i64 40
  store ptr %r1356, ptr %r1357
  %r1358 = ptrtoint ptr %r1348 to i64
  store i64 %r1358, ptr %r1196
  br label %if_x_262
if_e_261:
  br label %if_x_262
if_x_262:
  %r1359 = load i64, ptr %r1196
  %r1360 = inttoptr i64 %r1359 to ptr
  %r1361 = ptrtoint ptr %r1360 to i64
  store i64 %r1361, ptr %r6
  br label %m_end_1
m_next_259:
  %r1362 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1363 = load i64, ptr %r1362
  %r1364 = icmp eq i64 %r1363, 20
  br i1 %r1364, label %m_arm_275, label %m_next_276
m_arm_275:
  %r1365 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1366 = load i64, ptr %r1365
  %r1368 = inttoptr i64 %r1366 to ptr
  store ptr %r1368, ptr %r1367
  %r1369 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1370 = load i64, ptr %r1369
  %r1372 = inttoptr i64 %r1370 to ptr
  store ptr %r1372, ptr %r1371
  store i64 0, ptr %r1373
  br i1 true, label %if_t_277, label %if_e_278
if_t_277:
  %r1374 = load ptr, ptr %r4
  %r1375 = load ptr, ptr %r1367
  %r1376 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1374, ptr %r1375)
  store ptr %r1376, ptr %r1377
  %r1378 = load ptr, ptr %r1377
  %r1379 = getelementptr inbounds i8, ptr %r1378, i64 16
  %r1380 = load ptr, ptr %r1379
  %r1381 = load ptr, ptr %r1377
  %r1382 = getelementptr inbounds i8, ptr %r1381, i64 24
  %r1383 = load ptr, ptr %r1382
  %r1384 = load ptr, ptr %r1377
  %r1385 = getelementptr inbounds i8, ptr %r1384, i64 32
  %r1386 = load ptr, ptr %r1385
  %r1387 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1380, ptr %r1383, ptr %r1386, ptr @.str_14)
  store ptr %r1387, ptr %r1388
  %r1389 = load ptr, ptr %r1388
  %r1390 = getelementptr inbounds i8, ptr %r1389, i64 16
  %r1391 = load ptr, ptr %r1390
  %r1392 = load ptr, ptr %r1371
  %r1393 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1391, ptr %r1392)
  store ptr %r1393, ptr %r1394
  %r1395 = load ptr, ptr %r1394
  %r1396 = getelementptr inbounds i8, ptr %r1395, i64 16
  %r1397 = load ptr, ptr %r1396
  %r1398 = load ptr, ptr %r1394
  %r1399 = getelementptr inbounds i8, ptr %r1398, i64 24
  %r1400 = load ptr, ptr %r1399
  %r1401 = load ptr, ptr %r1394
  %r1402 = getelementptr inbounds i8, ptr %r1401, i64 32
  %r1403 = load ptr, ptr %r1402
  %r1404 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1397, ptr %r1400, ptr %r1403, ptr @.str_37)
  store ptr %r1404, ptr %r1405
  %r1406 = load ptr, ptr %r1377
  %r1407 = getelementptr inbounds i8, ptr %r1406, i64 40
  %r1408 = load ptr, ptr %r1407
  %r1409 = call ptr @bs_fn_core_llvm_ir_bs_list_elem_ty(ptr %r1408)
  store ptr %r1409, ptr %r1410
  %r1411 = load ptr, ptr %r1410
  %r1412 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r1411)
  store ptr %r1412, ptr %r1413
  %r1414 = load ptr, ptr %r1405
  %r1415 = getelementptr inbounds i8, ptr %r1414, i64 16
  %r1416 = load ptr, ptr %r1415
  %r1417 = getelementptr inbounds i8, ptr %r1416, i64 16
  %r1418 = load i64, ptr %r1417
  %r1419 = add i64 %r1418, 1
  store i64 %r1419, ptr %r1420
  %r1421 = load ptr, ptr %r1405
  %r1422 = getelementptr inbounds i8, ptr %r1421, i64 16
  %r1423 = load ptr, ptr %r1422
  %r1424 = getelementptr inbounds i8, ptr %r1423, i64 16
  %r1425 = load i64, ptr %r1424
  %r1426 = add i64 %r1425, 2
  store i64 %r1426, ptr %r1427
  %r1428 = load ptr, ptr %r1405
  %r1429 = getelementptr inbounds i8, ptr %r1428, i64 16
  %r1430 = load ptr, ptr %r1429
  %r1431 = getelementptr inbounds i8, ptr %r1430, i64 16
  %r1432 = load i64, ptr %r1431
  %r1433 = add i64 %r1432, 3
  store i64 %r1433, ptr %r1434
  %r1435 = load ptr, ptr %r1405
  %r1436 = getelementptr inbounds i8, ptr %r1435, i64 16
  %r1437 = load ptr, ptr %r1436
  %r1438 = getelementptr inbounds i8, ptr %r1437, i64 16
  %r1439 = load i64, ptr %r1438
  %r1440 = add i64 %r1439, 4
  store i64 %r1440, ptr %r1441
  %r1442 = load ptr, ptr %r1405
  %r1443 = getelementptr inbounds i8, ptr %r1442, i64 16
  %r1444 = load ptr, ptr %r1443
  %r1445 = call ptr @bs_record_reuse(ptr %r1444, i64 21)
  %r1446 = load i64, ptr %r1441
  %r1447 = getelementptr inbounds i8, ptr %r1445, i64 16
  store i64 %r1446, ptr %r1447
  call void @bs_inc_rc(ptr %r1445)
  store ptr %r1445, ptr %r4
  %r1448 = load ptr, ptr %r4
  %r1449 = load i64, ptr %r1420
  %r1450 = call ptr @bs_int_to_str(i64 %r1449)
  %r1451 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1450)
  %r1452 = call ptr @bs_str_concat(ptr %r1451, ptr @.str_18)
  %r1453 = load ptr, ptr %r1388
  %r1454 = getelementptr inbounds i8, ptr %r1453, i64 24
  %r1455 = load ptr, ptr %r1454
  %r1456 = call ptr @bs_str_concat(ptr %r1452, ptr %r1455)
  %r1457 = call ptr @bs_str_concat(ptr %r1456, ptr @.str_23)
  %r1458 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1448, ptr %r1457)
  store ptr %r1458, ptr %r4
  %r1459 = load ptr, ptr %r4
  %r1460 = load i64, ptr %r1427
  %r1461 = call ptr @bs_int_to_str(i64 %r1460)
  %r1462 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1461)
  %r1463 = call ptr @bs_str_concat(ptr %r1462, ptr @.str_24)
  %r1464 = load i64, ptr %r1420
  %r1465 = call ptr @bs_int_to_str(i64 %r1464)
  %r1466 = call ptr @bs_str_concat(ptr %r1463, ptr %r1465)
  %r1467 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1459, ptr %r1466)
  store ptr %r1467, ptr %r4
  %r1468 = load ptr, ptr %r4
  %r1469 = load i64, ptr %r1434
  %r1470 = call ptr @bs_int_to_str(i64 %r1469)
  %r1471 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1470)
  %r1472 = call ptr @bs_str_concat(ptr %r1471, ptr @.str_34)
  %r1473 = load i64, ptr %r1427
  %r1474 = call ptr @bs_int_to_str(i64 %r1473)
  %r1475 = call ptr @bs_str_concat(ptr %r1472, ptr %r1474)
  %r1476 = call ptr @bs_str_concat(ptr %r1475, ptr @.str_47)
  %r1477 = load ptr, ptr %r1405
  %r1478 = getelementptr inbounds i8, ptr %r1477, i64 24
  %r1479 = load ptr, ptr %r1478
  %r1480 = call ptr @bs_str_concat(ptr %r1476, ptr %r1479)
  %r1481 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1468, ptr %r1480)
  store ptr %r1481, ptr %r4
  %r1482 = load ptr, ptr %r4
  %r1483 = load i64, ptr %r1441
  %r1484 = call ptr @bs_int_to_str(i64 %r1483)
  %r1485 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1484)
  %r1486 = call ptr @bs_str_concat(ptr %r1485, ptr @.str_31)
  %r1487 = load i64, ptr %r1434
  %r1488 = call ptr @bs_int_to_str(i64 %r1487)
  %r1489 = call ptr @bs_str_concat(ptr %r1486, ptr %r1488)
  %r1490 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1482, ptr %r1489)
  store ptr %r1490, ptr %r4
  %r1491 = load ptr, ptr %r4
  %r1492 = load i64, ptr %r1441
  %r1493 = call ptr @bs_int_to_str(i64 %r1492)
  %r1494 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1493)
  %r1495 = load ptr, ptr %r1413
  %r1496 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1491, ptr %r1494, ptr @.str_37, ptr %r1495)
  store ptr %r1496, ptr %r1497
  %r1498 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1499 = load ptr, ptr %r1497
  %r1500 = getelementptr inbounds i8, ptr %r1499, i64 16
  %r1501 = load ptr, ptr %r1500
  call void @bs_inc_rc(ptr %r1501)
  %r1502 = getelementptr inbounds i8, ptr %r1498, i64 16
  store ptr %r1501, ptr %r1502
  %r1503 = load ptr, ptr %r1497
  %r1504 = getelementptr inbounds i8, ptr %r1503, i64 24
  %r1505 = load ptr, ptr %r1504
  call void @bs_inc_rc(ptr %r1505)
  %r1506 = getelementptr inbounds i8, ptr %r1498, i64 24
  store ptr %r1505, ptr %r1506
  %r1507 = load ptr, ptr %r1413
  call void @bs_inc_rc(ptr %r1507)
  %r1508 = getelementptr inbounds i8, ptr %r1498, i64 32
  store ptr %r1507, ptr %r1508
  %r1509 = load ptr, ptr %r1410
  call void @bs_inc_rc(ptr %r1509)
  %r1510 = getelementptr inbounds i8, ptr %r1498, i64 40
  store ptr %r1509, ptr %r1510
  %r1511 = load ptr, ptr %r1497
  %r1512 = icmp ne ptr %r1511, %r1498
  br i1 %r1512, label %arc_d_280, label %arc_s_281
arc_d_280:
  call void @bs_dec_rc(ptr %r1511)
  br label %arc_s_281
arc_s_281:
  %r1513 = load ptr, ptr %r1413
  %r1514 = icmp ne ptr %r1513, %r1498
  br i1 %r1514, label %arc_d_282, label %arc_s_283
arc_d_282:
  call void @bs_dec_rc(ptr %r1513)
  br label %arc_s_283
arc_s_283:
  %r1515 = load ptr, ptr %r1410
  %r1516 = icmp ne ptr %r1515, %r1498
  br i1 %r1516, label %arc_d_284, label %arc_s_285
arc_d_284:
  call void @bs_dec_rc(ptr %r1515)
  br label %arc_s_285
arc_s_285:
  %r1517 = load ptr, ptr %r1405
  %r1518 = icmp ne ptr %r1517, %r1498
  br i1 %r1518, label %arc_d_286, label %arc_s_287
arc_d_286:
  call void @bs_dec_rc(ptr %r1517)
  br label %arc_s_287
arc_s_287:
  %r1519 = load ptr, ptr %r1394
  %r1520 = icmp ne ptr %r1519, %r1498
  br i1 %r1520, label %arc_d_288, label %arc_s_289
arc_d_288:
  call void @bs_dec_rc(ptr %r1519)
  br label %arc_s_289
arc_s_289:
  %r1521 = load ptr, ptr %r1388
  %r1522 = icmp ne ptr %r1521, %r1498
  br i1 %r1522, label %arc_d_290, label %arc_s_291
arc_d_290:
  call void @bs_dec_rc(ptr %r1521)
  br label %arc_s_291
arc_s_291:
  %r1523 = load ptr, ptr %r1377
  %r1524 = icmp ne ptr %r1523, %r1498
  br i1 %r1524, label %arc_d_292, label %arc_s_293
arc_d_292:
  call void @bs_dec_rc(ptr %r1523)
  br label %arc_s_293
arc_s_293:
  %r1525 = ptrtoint ptr %r1498 to i64
  store i64 %r1525, ptr %r1373
  br label %if_x_279
if_e_278:
  br label %if_x_279
if_x_279:
  %r1526 = load i64, ptr %r1373
  %r1527 = inttoptr i64 %r1526 to ptr
  %r1528 = ptrtoint ptr %r1527 to i64
  store i64 %r1528, ptr %r6
  br label %m_end_1
m_next_276:
  %r1529 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1530 = load i64, ptr %r1529
  %r1531 = icmp eq i64 %r1530, 22
  br i1 %r1531, label %m_arm_294, label %m_next_295
m_arm_294:
  %r1532 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1533 = load i64, ptr %r1532
  %r1535 = inttoptr i64 %r1533 to ptr
  store ptr %r1535, ptr %r1534
  %r1536 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1537 = load i64, ptr %r1536
  %r1539 = inttoptr i64 %r1537 to ptr
  store ptr %r1539, ptr %r1538
  %r1540 = getelementptr inbounds i8, ptr %r5, i64 40
  %r1541 = load i64, ptr %r1540
  %r1543 = inttoptr i64 %r1541 to ptr
  store ptr %r1543, ptr %r1542
  store i64 0, ptr %r1544
  br i1 true, label %if_t_296, label %if_e_297
if_t_296:
  %r1545 = load ptr, ptr %r4
  %r1546 = getelementptr inbounds i8, ptr %r1545, i64 128
  %r1547 = load ptr, ptr %r1546
  %r1548 = load ptr, ptr %r1534
  %r1549 = call ptr @bs_fn_core_llvm_ir_bs_find_type_def(ptr %r1547, ptr %r1548)
  store ptr %r1549, ptr %r1550
  %r1551 = load ptr, ptr %r1550
  %r1552 = getelementptr inbounds i8, ptr %r1551, i64 12
  %r1553 = load i32, ptr %r1552
  %r1554 = zext i32 %r1553 to i64
  store i64 %r1554, ptr %r1555
  %r1556 = load i64, ptr %r1555
  %r1557 = icmp sgt i64 %r1556, 0
  store i64 0, ptr %r1558
  br i1 %r1557, label %if_t_299, label %if_e_300
if_t_299:
  %r1559 = load i64, ptr %r1555
  %r1560 = mul i64 %r1559, 8
  store i64 %r1560, ptr %r1558
  br label %if_x_301
if_e_300:
  store i64 8, ptr %r1558
  br label %if_x_301
if_x_301:
  %r1561 = load i64, ptr %r1558
  store i64 %r1561, ptr %r1562
  %r1563 = load ptr, ptr %r4
  %r1564 = getelementptr inbounds i8, ptr %r1563, i64 16
  %r1565 = load i64, ptr %r1564
  %r1566 = add i64 %r1565, 1
  store i64 %r1566, ptr %r1567
  %r1568 = load i64, ptr %r1567
  %r1569 = call ptr @bs_int_to_str(i64 %r1568)
  %r1570 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1569)
  store ptr %r1570, ptr %r1571
  %r1572 = load ptr, ptr %r4
  %r1573 = call ptr @bs_record_reuse(ptr %r1572, i64 21)
  %r1574 = load i64, ptr %r1567
  %r1575 = getelementptr inbounds i8, ptr %r1573, i64 16
  store i64 %r1574, ptr %r1575
  %r1576 = load ptr, ptr %r1571
  %r1577 = call ptr @bs_str_concat(ptr @.str_70, ptr %r1576)
  %r1578 = call ptr @bs_str_concat(ptr %r1577, ptr @.str_399)
  %r1579 = load i64, ptr %r1555
  %r1580 = call ptr @bs_int_to_str(i64 %r1579)
  %r1581 = call ptr @bs_str_concat(ptr %r1578, ptr %r1580)
  %r1582 = call ptr @bs_str_concat(ptr %r1581, ptr @.str_47)
  %r1583 = load i64, ptr %r1562
  %r1584 = call ptr @bs_int_to_str(i64 %r1583)
  %r1585 = call ptr @bs_str_concat(ptr %r1582, ptr %r1584)
  %r1586 = call ptr @bs_str_concat(ptr %r1585, ptr @.str_12)
  %r1587 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1573, ptr %r1586)
  store ptr %r1587, ptr %r4
  store i64 0, ptr %r1588
  br label %w_c_302
w_c_302:
  %r1589 = load i64, ptr %r1588
  %r1590 = load ptr, ptr %r1538
  %r1591 = getelementptr inbounds i8, ptr %r1590, i64 12
  %r1592 = load i32, ptr %r1591
  %r1593 = zext i32 %r1592 to i64
  %r1594 = icmp slt i64 %r1589, %r1593
  br i1 %r1594, label %w_b_303, label %w_e_304
w_b_303:
  %r1595 = load ptr, ptr %r1538
  %r1596 = load i64, ptr %r1588
  %r1597 = getelementptr inbounds i8, ptr %r1595, i64 24
  %r1598 = load ptr, ptr %r1597
  %r1599 = getelementptr inbounds i64, ptr %r1598, i64 %r1596
  %r1600 = load i64, ptr %r1599
  %r1601 = inttoptr i64 %r1600 to ptr
  store ptr %r1601, ptr %r1602
  call void @bs_inc_rc(ptr %r1601)
  %r1603 = load ptr, ptr %r1550
  %r1604 = load ptr, ptr %r1602
  %r1605 = call i64 @bs_fn_core_llvm_ir_bs_find_field_idx(ptr %r1603, ptr %r1604)
  store i64 %r1605, ptr %r1606
  %r1607 = load ptr, ptr %r1550
  %r1608 = load ptr, ptr %r1602
  %r1609 = call ptr @bs_fn_core_llvm_ir_bs_find_field_ty(ptr %r1607, ptr %r1608)
  store ptr %r1609, ptr %r1610
  %r1611 = load ptr, ptr %r1610
  %r1612 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r1611)
  store ptr %r1612, ptr %r1613
  %r1614 = load ptr, ptr %r4
  %r1615 = load ptr, ptr %r1542
  %r1616 = load i64, ptr %r1588
  %r1617 = getelementptr inbounds i8, ptr %r1615, i64 24
  %r1618 = load ptr, ptr %r1617
  %r1619 = getelementptr inbounds i64, ptr %r1618, i64 %r1616
  %r1620 = load i64, ptr %r1619
  %r1621 = inttoptr i64 %r1620 to ptr
  %r1622 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1614, ptr %r1621)
  store ptr %r1622, ptr %r1623
  %r1624 = load ptr, ptr %r1623
  %r1625 = getelementptr inbounds i8, ptr %r1624, i64 16
  %r1626 = load ptr, ptr %r1625
  %r1627 = load ptr, ptr %r1623
  %r1628 = getelementptr inbounds i8, ptr %r1627, i64 24
  %r1629 = load ptr, ptr %r1628
  %r1630 = load ptr, ptr %r1623
  %r1631 = getelementptr inbounds i8, ptr %r1630, i64 32
  %r1632 = load ptr, ptr %r1631
  %r1633 = load ptr, ptr %r1613
  %r1634 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1626, ptr %r1629, ptr %r1632, ptr %r1633)
  store ptr %r1634, ptr %r1635
  %r1636 = load ptr, ptr %r1635
  %r1637 = getelementptr inbounds i8, ptr %r1636, i64 16
  %r1638 = load ptr, ptr %r1637
  call void @bs_inc_rc(ptr %r1638)
  store ptr %r1638, ptr %r4
  %r1639 = load ptr, ptr %r1613
  %r1640 = call i8 @bs_str_eq(ptr %r1639, ptr @.str_14)
  %r1641 = icmp ne i8 %r1640, 0
  store i64 0, ptr %r1642
  br i1 %r1641, label %if_t_305, label %if_e_306
if_t_305:
  %r1643 = load ptr, ptr %r4
  %r1644 = load ptr, ptr %r1635
  %r1645 = getelementptr inbounds i8, ptr %r1644, i64 24
  %r1646 = load ptr, ptr %r1645
  %r1647 = call ptr @bs_str_concat(ptr @.str_45, ptr %r1646)
  %r1648 = call ptr @bs_str_concat(ptr %r1647, ptr @.str_12)
  %r1649 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1643, ptr %r1648)
  store ptr %r1649, ptr %r4
  store i64 0, ptr %r1642
  br label %if_x_307
if_e_306:
  br label %if_x_307
if_x_307:
  %r1650 = load i64, ptr %r1642
  %r1651 = load i64, ptr %r1606
  %r1652 = mul i64 %r1651, 8
  %r1653 = add i64 16, %r1652
  store i64 %r1653, ptr %r1654
  %r1655 = load ptr, ptr %r4
  %r1656 = getelementptr inbounds i8, ptr %r1655, i64 16
  %r1657 = load i64, ptr %r1656
  %r1658 = add i64 %r1657, 1
  store i64 %r1658, ptr %r1659
  %r1660 = load ptr, ptr %r4
  %r1661 = call ptr @bs_record_reuse(ptr %r1660, i64 21)
  %r1662 = load i64, ptr %r1659
  %r1663 = getelementptr inbounds i8, ptr %r1661, i64 16
  store i64 %r1662, ptr %r1663
  %r1664 = load i64, ptr %r1659
  %r1665 = call ptr @bs_int_to_str(i64 %r1664)
  %r1666 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1665)
  %r1667 = call ptr @bs_str_concat(ptr %r1666, ptr @.str_18)
  %r1668 = load ptr, ptr %r1571
  %r1669 = call ptr @bs_str_concat(ptr %r1667, ptr %r1668)
  %r1670 = call ptr @bs_str_concat(ptr %r1669, ptr @.str_47)
  %r1671 = load i64, ptr %r1654
  %r1672 = call ptr @bs_int_to_str(i64 %r1671)
  %r1673 = call ptr @bs_str_concat(ptr %r1670, ptr %r1672)
  %r1674 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1661, ptr %r1673)
  store ptr %r1674, ptr %r4
  %r1675 = load ptr, ptr %r4
  %r1676 = load ptr, ptr %r1613
  %r1677 = call ptr @bs_str_concat(ptr @.str_39, ptr %r1676)
  %r1678 = call ptr @bs_str_concat(ptr %r1677, ptr @.str_40)
  %r1679 = load ptr, ptr %r1635
  %r1680 = getelementptr inbounds i8, ptr %r1679, i64 24
  %r1681 = load ptr, ptr %r1680
  %r1682 = call ptr @bs_str_concat(ptr %r1678, ptr %r1681)
  %r1683 = call ptr @bs_str_concat(ptr %r1682, ptr @.str_30)
  %r1684 = load i64, ptr %r1659
  %r1685 = call ptr @bs_int_to_str(i64 %r1684)
  %r1686 = call ptr @bs_str_concat(ptr %r1683, ptr %r1685)
  %r1687 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1675, ptr %r1686)
  store ptr %r1687, ptr %r4
  %r1688 = load i64, ptr %r1588
  %r1689 = add i64 %r1688, 1
  store i64 %r1689, ptr %r1588
  %r1690 = load ptr, ptr %r1635
  call void @bs_dec_rc(ptr %r1690)
  %r1691 = load ptr, ptr %r1623
  call void @bs_dec_rc(ptr %r1691)
  %r1692 = load ptr, ptr %r1613
  call void @bs_dec_rc(ptr %r1692)
  %r1693 = load ptr, ptr %r1610
  call void @bs_dec_rc(ptr %r1693)
  %r1694 = load ptr, ptr %r1602
  call void @bs_dec_rc(ptr %r1694)
  br label %w_c_302
w_e_304:
  %r1695 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1696 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1696)
  %r1697 = getelementptr inbounds i8, ptr %r1695, i64 16
  store ptr %r1696, ptr %r1697
  %r1698 = load ptr, ptr %r1571
  call void @bs_inc_rc(ptr %r1698)
  %r1699 = getelementptr inbounds i8, ptr %r1695, i64 24
  store ptr %r1698, ptr %r1699
  call void @bs_inc_rc(ptr @.str_14)
  %r1700 = getelementptr inbounds i8, ptr %r1695, i64 32
  store ptr @.str_14, ptr %r1700
  %r1701 = load ptr, ptr %r1534
  call void @bs_inc_rc(ptr %r1701)
  %r1702 = getelementptr inbounds i8, ptr %r1695, i64 40
  store ptr %r1701, ptr %r1702
  %r1703 = load ptr, ptr %r1550
  %r1704 = icmp ne ptr %r1703, %r1695
  br i1 %r1704, label %arc_d_308, label %arc_s_309
arc_d_308:
  call void @bs_dec_rc(ptr %r1703)
  br label %arc_s_309
arc_s_309:
  %r1705 = ptrtoint ptr %r1695 to i64
  store i64 %r1705, ptr %r1544
  br label %if_x_298
if_e_297:
  br label %if_x_298
if_x_298:
  %r1706 = load i64, ptr %r1544
  %r1707 = inttoptr i64 %r1706 to ptr
  %r1708 = ptrtoint ptr %r1707 to i64
  store i64 %r1708, ptr %r6
  br label %m_end_1
m_next_295:
  %r1709 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1710 = load i64, ptr %r1709
  %r1711 = icmp eq i64 %r1710, 23
  br i1 %r1711, label %m_arm_310, label %m_next_311
m_arm_310:
  %r1712 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1713 = load i64, ptr %r1712
  %r1715 = inttoptr i64 %r1713 to ptr
  store ptr %r1715, ptr %r1714
  %r1716 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1717 = load i64, ptr %r1716
  %r1719 = inttoptr i64 %r1717 to ptr
  store ptr %r1719, ptr %r1718
  %r1720 = getelementptr inbounds i8, ptr %r5, i64 40
  %r1721 = load i64, ptr %r1720
  %r1723 = inttoptr i64 %r1721 to ptr
  store ptr %r1723, ptr %r1722
  store i64 0, ptr %r1724
  br i1 true, label %if_t_312, label %if_e_313
if_t_312:
  %r1725 = load ptr, ptr %r4
  %r1726 = load ptr, ptr %r1714
  %r1727 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1725, ptr %r1726)
  store ptr %r1727, ptr %r1728
  %r1729 = load ptr, ptr %r1728
  %r1730 = getelementptr inbounds i8, ptr %r1729, i64 16
  %r1731 = load ptr, ptr %r1730
  %r1732 = load ptr, ptr %r1728
  %r1733 = getelementptr inbounds i8, ptr %r1732, i64 24
  %r1734 = load ptr, ptr %r1733
  %r1735 = load ptr, ptr %r1728
  %r1736 = getelementptr inbounds i8, ptr %r1735, i64 32
  %r1737 = load ptr, ptr %r1736
  %r1738 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1731, ptr %r1734, ptr %r1737, ptr @.str_14)
  store ptr %r1738, ptr %r1739
  %r1740 = load ptr, ptr %r1739
  %r1741 = getelementptr inbounds i8, ptr %r1740, i64 16
  %r1742 = load ptr, ptr %r1741
  %r1743 = getelementptr inbounds i8, ptr %r1742, i64 128
  %r1744 = load ptr, ptr %r1743
  %r1745 = load ptr, ptr %r1728
  %r1746 = getelementptr inbounds i8, ptr %r1745, i64 40
  %r1747 = load ptr, ptr %r1746
  %r1748 = call ptr @bs_fn_core_llvm_ir_bs_find_type_def(ptr %r1744, ptr %r1747)
  store ptr %r1748, ptr %r1749
  %r1750 = load ptr, ptr %r1749
  %r1751 = getelementptr inbounds i8, ptr %r1750, i64 12
  %r1752 = load i32, ptr %r1751
  %r1753 = zext i32 %r1752 to i64
  store i64 %r1753, ptr %r1754
  %r1755 = load ptr, ptr %r1739
  %r1756 = getelementptr inbounds i8, ptr %r1755, i64 16
  %r1757 = load ptr, ptr %r1756
  %r1758 = getelementptr inbounds i8, ptr %r1757, i64 16
  %r1759 = load i64, ptr %r1758
  %r1760 = add i64 %r1759, 1
  store i64 %r1760, ptr %r1761
  %r1762 = load i64, ptr %r1761
  %r1763 = call ptr @bs_int_to_str(i64 %r1762)
  %r1764 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1763)
  store ptr %r1764, ptr %r1765
  %r1766 = load ptr, ptr %r1739
  %r1767 = getelementptr inbounds i8, ptr %r1766, i64 16
  %r1768 = load ptr, ptr %r1767
  %r1769 = call ptr @bs_record_reuse(ptr %r1768, i64 21)
  %r1770 = load i64, ptr %r1761
  %r1771 = getelementptr inbounds i8, ptr %r1769, i64 16
  store i64 %r1770, ptr %r1771
  %r1772 = load ptr, ptr %r1765
  %r1773 = call ptr @bs_str_concat(ptr @.str_70, ptr %r1772)
  %r1774 = call ptr @bs_str_concat(ptr %r1773, ptr @.str_400)
  %r1775 = load ptr, ptr %r1739
  %r1776 = getelementptr inbounds i8, ptr %r1775, i64 24
  %r1777 = load ptr, ptr %r1776
  %r1778 = call ptr @bs_str_concat(ptr %r1774, ptr %r1777)
  %r1779 = call ptr @bs_str_concat(ptr %r1778, ptr @.str_47)
  %r1780 = load i64, ptr %r1754
  %r1781 = call ptr @bs_int_to_str(i64 %r1780)
  %r1782 = call ptr @bs_str_concat(ptr %r1779, ptr %r1781)
  %r1783 = call ptr @bs_str_concat(ptr %r1782, ptr @.str_12)
  %r1784 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1769, ptr %r1783)
  store ptr %r1784, ptr %r4
  store i64 0, ptr %r1785
  br label %w_c_315
w_c_315:
  %r1786 = load i64, ptr %r1785
  %r1787 = load ptr, ptr %r1718
  %r1788 = getelementptr inbounds i8, ptr %r1787, i64 12
  %r1789 = load i32, ptr %r1788
  %r1790 = zext i32 %r1789 to i64
  %r1791 = icmp slt i64 %r1786, %r1790
  br i1 %r1791, label %w_b_316, label %w_e_317
w_b_316:
  %r1792 = load ptr, ptr %r1718
  %r1793 = load i64, ptr %r1785
  %r1794 = getelementptr inbounds i8, ptr %r1792, i64 24
  %r1795 = load ptr, ptr %r1794
  %r1796 = getelementptr inbounds i64, ptr %r1795, i64 %r1793
  %r1797 = load i64, ptr %r1796
  %r1798 = inttoptr i64 %r1797 to ptr
  store ptr %r1798, ptr %r1799
  call void @bs_inc_rc(ptr %r1798)
  %r1800 = load ptr, ptr %r1749
  %r1801 = load ptr, ptr %r1799
  %r1802 = call i64 @bs_fn_core_llvm_ir_bs_find_field_idx(ptr %r1800, ptr %r1801)
  store i64 %r1802, ptr %r1803
  %r1804 = load ptr, ptr %r1749
  %r1805 = load ptr, ptr %r1799
  %r1806 = call ptr @bs_fn_core_llvm_ir_bs_find_field_ty(ptr %r1804, ptr %r1805)
  store ptr %r1806, ptr %r1807
  %r1808 = load ptr, ptr %r1807
  %r1809 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r1808)
  store ptr %r1809, ptr %r1810
  %r1811 = load ptr, ptr %r4
  %r1812 = load ptr, ptr %r1722
  %r1813 = load i64, ptr %r1785
  %r1814 = getelementptr inbounds i8, ptr %r1812, i64 24
  %r1815 = load ptr, ptr %r1814
  %r1816 = getelementptr inbounds i64, ptr %r1815, i64 %r1813
  %r1817 = load i64, ptr %r1816
  %r1818 = inttoptr i64 %r1817 to ptr
  %r1819 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1811, ptr %r1818)
  store ptr %r1819, ptr %r1820
  %r1821 = load ptr, ptr %r1820
  %r1822 = getelementptr inbounds i8, ptr %r1821, i64 16
  %r1823 = load ptr, ptr %r1822
  %r1824 = load ptr, ptr %r1820
  %r1825 = getelementptr inbounds i8, ptr %r1824, i64 24
  %r1826 = load ptr, ptr %r1825
  %r1827 = load ptr, ptr %r1820
  %r1828 = getelementptr inbounds i8, ptr %r1827, i64 32
  %r1829 = load ptr, ptr %r1828
  %r1830 = load ptr, ptr %r1810
  %r1831 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1823, ptr %r1826, ptr %r1829, ptr %r1830)
  store ptr %r1831, ptr %r1832
  %r1833 = load ptr, ptr %r1832
  %r1834 = getelementptr inbounds i8, ptr %r1833, i64 16
  %r1835 = load ptr, ptr %r1834
  call void @bs_inc_rc(ptr %r1835)
  store ptr %r1835, ptr %r4
  %r1836 = load ptr, ptr %r1810
  %r1837 = call i8 @bs_str_eq(ptr %r1836, ptr @.str_14)
  %r1838 = icmp ne i8 %r1837, 0
  store i64 0, ptr %r1839
  br i1 %r1838, label %if_t_318, label %if_e_319
if_t_318:
  %r1840 = load ptr, ptr %r4
  %r1841 = load ptr, ptr %r1832
  %r1842 = getelementptr inbounds i8, ptr %r1841, i64 24
  %r1843 = load ptr, ptr %r1842
  %r1844 = call ptr @bs_str_concat(ptr @.str_45, ptr %r1843)
  %r1845 = call ptr @bs_str_concat(ptr %r1844, ptr @.str_12)
  %r1846 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1840, ptr %r1845)
  store ptr %r1846, ptr %r4
  store i64 0, ptr %r1839
  br label %if_x_320
if_e_319:
  br label %if_x_320
if_x_320:
  %r1847 = load i64, ptr %r1839
  %r1848 = load i64, ptr %r1803
  %r1849 = mul i64 %r1848, 8
  %r1850 = add i64 16, %r1849
  store i64 %r1850, ptr %r1851
  %r1852 = load ptr, ptr %r4
  %r1853 = getelementptr inbounds i8, ptr %r1852, i64 16
  %r1854 = load i64, ptr %r1853
  %r1855 = add i64 %r1854, 1
  store i64 %r1855, ptr %r1856
  %r1857 = load ptr, ptr %r4
  %r1858 = call ptr @bs_record_reuse(ptr %r1857, i64 21)
  %r1859 = load i64, ptr %r1856
  %r1860 = getelementptr inbounds i8, ptr %r1858, i64 16
  store i64 %r1859, ptr %r1860
  %r1861 = load i64, ptr %r1856
  %r1862 = call ptr @bs_int_to_str(i64 %r1861)
  %r1863 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1862)
  %r1864 = call ptr @bs_str_concat(ptr %r1863, ptr @.str_18)
  %r1865 = load ptr, ptr %r1765
  %r1866 = call ptr @bs_str_concat(ptr %r1864, ptr %r1865)
  %r1867 = call ptr @bs_str_concat(ptr %r1866, ptr @.str_47)
  %r1868 = load i64, ptr %r1851
  %r1869 = call ptr @bs_int_to_str(i64 %r1868)
  %r1870 = call ptr @bs_str_concat(ptr %r1867, ptr %r1869)
  %r1871 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1858, ptr %r1870)
  store ptr %r1871, ptr %r4
  %r1872 = load ptr, ptr %r4
  %r1873 = load ptr, ptr %r1810
  %r1874 = call ptr @bs_str_concat(ptr @.str_39, ptr %r1873)
  %r1875 = call ptr @bs_str_concat(ptr %r1874, ptr @.str_40)
  %r1876 = load ptr, ptr %r1832
  %r1877 = getelementptr inbounds i8, ptr %r1876, i64 24
  %r1878 = load ptr, ptr %r1877
  %r1879 = call ptr @bs_str_concat(ptr %r1875, ptr %r1878)
  %r1880 = call ptr @bs_str_concat(ptr %r1879, ptr @.str_30)
  %r1881 = load i64, ptr %r1856
  %r1882 = call ptr @bs_int_to_str(i64 %r1881)
  %r1883 = call ptr @bs_str_concat(ptr %r1880, ptr %r1882)
  %r1884 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1872, ptr %r1883)
  store ptr %r1884, ptr %r4
  %r1885 = load i64, ptr %r1785
  %r1886 = add i64 %r1885, 1
  store i64 %r1886, ptr %r1785
  %r1887 = load ptr, ptr %r1832
  call void @bs_dec_rc(ptr %r1887)
  %r1888 = load ptr, ptr %r1820
  call void @bs_dec_rc(ptr %r1888)
  %r1889 = load ptr, ptr %r1810
  call void @bs_dec_rc(ptr %r1889)
  %r1890 = load ptr, ptr %r1807
  call void @bs_dec_rc(ptr %r1890)
  %r1891 = load ptr, ptr %r1799
  call void @bs_dec_rc(ptr %r1891)
  br label %w_c_315
w_e_317:
  %r1892 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1893 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1893)
  %r1894 = getelementptr inbounds i8, ptr %r1892, i64 16
  store ptr %r1893, ptr %r1894
  %r1895 = load ptr, ptr %r1765
  call void @bs_inc_rc(ptr %r1895)
  %r1896 = getelementptr inbounds i8, ptr %r1892, i64 24
  store ptr %r1895, ptr %r1896
  call void @bs_inc_rc(ptr @.str_14)
  %r1897 = getelementptr inbounds i8, ptr %r1892, i64 32
  store ptr @.str_14, ptr %r1897
  %r1898 = load ptr, ptr %r1728
  %r1899 = getelementptr inbounds i8, ptr %r1898, i64 40
  %r1900 = load ptr, ptr %r1899
  call void @bs_inc_rc(ptr %r1900)
  %r1901 = getelementptr inbounds i8, ptr %r1892, i64 40
  store ptr %r1900, ptr %r1901
  %r1902 = load ptr, ptr %r1749
  %r1903 = icmp ne ptr %r1902, %r1892
  br i1 %r1903, label %arc_d_321, label %arc_s_322
arc_d_321:
  call void @bs_dec_rc(ptr %r1902)
  br label %arc_s_322
arc_s_322:
  %r1904 = load ptr, ptr %r1739
  %r1905 = icmp ne ptr %r1904, %r1892
  br i1 %r1905, label %arc_d_323, label %arc_s_324
arc_d_323:
  call void @bs_dec_rc(ptr %r1904)
  br label %arc_s_324
arc_s_324:
  %r1906 = load ptr, ptr %r1728
  %r1907 = icmp ne ptr %r1906, %r1892
  br i1 %r1907, label %arc_d_325, label %arc_s_326
arc_d_325:
  call void @bs_dec_rc(ptr %r1906)
  br label %arc_s_326
arc_s_326:
  %r1908 = ptrtoint ptr %r1892 to i64
  store i64 %r1908, ptr %r1724
  br label %if_x_314
if_e_313:
  br label %if_x_314
if_x_314:
  %r1909 = load i64, ptr %r1724
  %r1910 = inttoptr i64 %r1909 to ptr
  %r1911 = ptrtoint ptr %r1910 to i64
  store i64 %r1911, ptr %r6
  br label %m_end_1
m_next_311:
  %r1912 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1913 = load i64, ptr %r1912
  %r1914 = icmp eq i64 %r1913, 24
  br i1 %r1914, label %m_arm_327, label %m_next_328
m_arm_327:
  %r1915 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1916 = load i64, ptr %r1915
  %r1918 = inttoptr i64 %r1916 to ptr
  store ptr %r1918, ptr %r1917
  %r1919 = getelementptr inbounds i8, ptr %r5, i64 32
  %r1920 = load i64, ptr %r1919
  %r1922 = inttoptr i64 %r1920 to ptr
  store ptr %r1922, ptr %r1921
  store i64 0, ptr %r1923
  br i1 true, label %if_t_329, label %if_e_330
if_t_329:
  %r1924 = load ptr, ptr %r4
  %r1925 = load ptr, ptr %r1917
  %r1926 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1924, ptr %r1925)
  store ptr %r1926, ptr %r1927
  %r1928 = load ptr, ptr %r1927
  %r1929 = getelementptr inbounds i8, ptr %r1928, i64 16
  %r1930 = load ptr, ptr %r1929
  %r1931 = load ptr, ptr %r1927
  %r1932 = getelementptr inbounds i8, ptr %r1931, i64 24
  %r1933 = load ptr, ptr %r1932
  %r1934 = load ptr, ptr %r1927
  %r1935 = getelementptr inbounds i8, ptr %r1934, i64 32
  %r1936 = load ptr, ptr %r1935
  %r1937 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1930, ptr %r1933, ptr %r1936, ptr @.str_14)
  store ptr %r1937, ptr %r1938
  %r1939 = load ptr, ptr %r1927
  %r1940 = getelementptr inbounds i8, ptr %r1939, i64 40
  %r1941 = load ptr, ptr %r1940
  %r1942 = call ptr @bs_fn_core_llvm_ir_bs_opt_res_inner(ptr %r1941)
  store ptr %r1942, ptr %r1943
  %r1944 = load ptr, ptr %r1943
  %r1945 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r1944)
  store ptr %r1945, ptr %r1946
  %r1947 = load ptr, ptr %r1938
  %r1948 = getelementptr inbounds i8, ptr %r1947, i64 16
  %r1949 = load ptr, ptr %r1948
  %r1950 = getelementptr inbounds i8, ptr %r1949, i64 16
  %r1951 = load i64, ptr %r1950
  %r1952 = add i64 %r1951, 1
  store i64 %r1952, ptr %r1953
  %r1954 = load ptr, ptr %r1938
  %r1955 = getelementptr inbounds i8, ptr %r1954, i64 16
  %r1956 = load ptr, ptr %r1955
  %r1957 = getelementptr inbounds i8, ptr %r1956, i64 16
  %r1958 = load i64, ptr %r1957
  %r1959 = add i64 %r1958, 2
  store i64 %r1959, ptr %r1960
  %r1961 = load ptr, ptr %r1938
  %r1962 = getelementptr inbounds i8, ptr %r1961, i64 16
  %r1963 = load ptr, ptr %r1962
  %r1964 = getelementptr inbounds i8, ptr %r1963, i64 16
  %r1965 = load i64, ptr %r1964
  %r1966 = add i64 %r1965, 3
  store i64 %r1966, ptr %r1967
  %r1968 = load ptr, ptr %r1938
  %r1969 = getelementptr inbounds i8, ptr %r1968, i64 16
  %r1970 = load ptr, ptr %r1969
  %r1971 = getelementptr inbounds i8, ptr %r1970, i64 16
  %r1972 = load i64, ptr %r1971
  %r1973 = add i64 %r1972, 4
  store i64 %r1973, ptr %r1974
  %r1975 = load i64, ptr %r1974
  %r1976 = call ptr @bs_int_to_str(i64 %r1975)
  %r1977 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1976)
  store ptr %r1977, ptr %r1978
  %r1979 = load ptr, ptr %r1938
  %r1980 = getelementptr inbounds i8, ptr %r1979, i64 16
  %r1981 = load ptr, ptr %r1980
  %r1982 = getelementptr inbounds i8, ptr %r1981, i64 24
  %r1983 = load i64, ptr %r1982
  %r1984 = add i64 %r1983, 1
  store i64 %r1984, ptr %r1985
  %r1986 = load ptr, ptr %r1938
  %r1987 = getelementptr inbounds i8, ptr %r1986, i64 16
  %r1988 = load ptr, ptr %r1987
  %r1989 = getelementptr inbounds i8, ptr %r1988, i64 24
  %r1990 = load i64, ptr %r1989
  %r1991 = add i64 %r1990, 2
  store i64 %r1991, ptr %r1992
  %r1993 = load ptr, ptr %r1938
  %r1994 = getelementptr inbounds i8, ptr %r1993, i64 16
  %r1995 = load ptr, ptr %r1994
  %r1996 = getelementptr inbounds i8, ptr %r1995, i64 24
  %r1997 = load i64, ptr %r1996
  %r1998 = add i64 %r1997, 3
  store i64 %r1998, ptr %r1999
  %r2000 = load i64, ptr %r1985
  %r2001 = call ptr @bs_int_to_str(i64 %r2000)
  %r2002 = call ptr @bs_str_concat(ptr @.str_401, ptr %r2001)
  store ptr %r2002, ptr %r2003
  %r2004 = load i64, ptr %r1992
  %r2005 = call ptr @bs_int_to_str(i64 %r2004)
  %r2006 = call ptr @bs_str_concat(ptr @.str_402, ptr %r2005)
  store ptr %r2006, ptr %r2007
  %r2008 = load i64, ptr %r1999
  %r2009 = call ptr @bs_int_to_str(i64 %r2008)
  %r2010 = call ptr @bs_str_concat(ptr @.str_403, ptr %r2009)
  store ptr %r2010, ptr %r2011
  %r2012 = load ptr, ptr %r1938
  %r2013 = getelementptr inbounds i8, ptr %r2012, i64 16
  %r2014 = load ptr, ptr %r2013
  %r2015 = call ptr @bs_record_reuse(ptr %r2014, i64 21)
  %r2016 = load i64, ptr %r1974
  %r2017 = getelementptr inbounds i8, ptr %r2015, i64 16
  store i64 %r2016, ptr %r2017
  %r2018 = load i64, ptr %r1999
  %r2019 = getelementptr inbounds i8, ptr %r2015, i64 24
  store i64 %r2018, ptr %r2019
  call void @bs_inc_rc(ptr %r2015)
  store ptr %r2015, ptr %r4
  %r2020 = load ptr, ptr %r4
  %r2021 = load ptr, ptr %r1978
  %r2022 = call ptr @bs_str_concat(ptr @.str_70, ptr %r2021)
  %r2023 = call ptr @bs_str_concat(ptr %r2022, ptr @.str_38)
  %r2024 = load ptr, ptr %r1946
  %r2025 = call ptr @bs_str_concat(ptr %r2023, ptr %r2024)
  %r2026 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2020, ptr %r2025)
  store ptr %r2026, ptr %r4
  %r2027 = load ptr, ptr %r4
  %r2028 = load i64, ptr %r1953
  %r2029 = call ptr @bs_int_to_str(i64 %r2028)
  %r2030 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2029)
  %r2031 = call ptr @bs_str_concat(ptr %r2030, ptr @.str_18)
  %r2032 = load ptr, ptr %r1938
  %r2033 = getelementptr inbounds i8, ptr %r2032, i64 24
  %r2034 = load ptr, ptr %r2033
  %r2035 = call ptr @bs_str_concat(ptr %r2031, ptr %r2034)
  %r2036 = call ptr @bs_str_concat(ptr %r2035, ptr @.str_106)
  %r2037 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2027, ptr %r2036)
  store ptr %r2037, ptr %r4
  %r2038 = load ptr, ptr %r4
  %r2039 = load i64, ptr %r1960
  %r2040 = call ptr @bs_int_to_str(i64 %r2039)
  %r2041 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2040)
  %r2042 = call ptr @bs_str_concat(ptr %r2041, ptr @.str_31)
  %r2043 = load i64, ptr %r1953
  %r2044 = call ptr @bs_int_to_str(i64 %r2043)
  %r2045 = call ptr @bs_str_concat(ptr %r2042, ptr %r2044)
  %r2046 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2038, ptr %r2045)
  store ptr %r2046, ptr %r4
  %r2047 = load ptr, ptr %r4
  %r2048 = load i64, ptr %r1967
  %r2049 = call ptr @bs_int_to_str(i64 %r2048)
  %r2050 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2049)
  %r2051 = call ptr @bs_str_concat(ptr %r2050, ptr @.str_333)
  %r2052 = load i64, ptr %r1960
  %r2053 = call ptr @bs_int_to_str(i64 %r2052)
  %r2054 = call ptr @bs_str_concat(ptr %r2051, ptr %r2053)
  %r2055 = call ptr @bs_str_concat(ptr %r2054, ptr @.str_73)
  %r2056 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2047, ptr %r2055)
  store ptr %r2056, ptr %r4
  %r2057 = load ptr, ptr %r4
  %r2058 = load i64, ptr %r1967
  %r2059 = call ptr @bs_int_to_str(i64 %r2058)
  %r2060 = call ptr @bs_str_concat(ptr @.str_8, ptr %r2059)
  %r2061 = call ptr @bs_str_concat(ptr %r2060, ptr @.str_9)
  %r2062 = load ptr, ptr %r2003
  %r2063 = call ptr @bs_str_concat(ptr %r2061, ptr %r2062)
  %r2064 = call ptr @bs_str_concat(ptr %r2063, ptr @.str_9)
  %r2065 = load ptr, ptr %r2007
  %r2066 = call ptr @bs_str_concat(ptr %r2064, ptr %r2065)
  %r2067 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2057, ptr %r2066)
  store ptr %r2067, ptr %r4
  %r2068 = load ptr, ptr %r4
  %r2069 = load ptr, ptr %r2003
  %r2070 = call ptr @bs_str_concat(ptr %r2069, ptr @.str_10)
  %r2071 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2068, ptr %r2070)
  store ptr %r2071, ptr %r4
  %r2072 = load ptr, ptr %r4
  %r2073 = load ptr, ptr %r1921
  %r2074 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2072, ptr %r2073)
  store ptr %r2074, ptr %r2075
  %r2076 = load ptr, ptr %r2075
  %r2077 = getelementptr inbounds i8, ptr %r2076, i64 16
  %r2078 = load ptr, ptr %r2077
  %r2079 = load ptr, ptr %r2075
  %r2080 = getelementptr inbounds i8, ptr %r2079, i64 24
  %r2081 = load ptr, ptr %r2080
  %r2082 = load ptr, ptr %r2075
  %r2083 = getelementptr inbounds i8, ptr %r2082, i64 32
  %r2084 = load ptr, ptr %r2083
  %r2085 = load ptr, ptr %r1946
  %r2086 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2078, ptr %r2081, ptr %r2084, ptr %r2085)
  store ptr %r2086, ptr %r2087
  %r2088 = load ptr, ptr %r2087
  %r2089 = getelementptr inbounds i8, ptr %r2088, i64 16
  %r2090 = load ptr, ptr %r2089
  %r2091 = load ptr, ptr %r1946
  %r2092 = call ptr @bs_str_concat(ptr @.str_39, ptr %r2091)
  %r2093 = call ptr @bs_str_concat(ptr %r2092, ptr @.str_40)
  %r2094 = load ptr, ptr %r2087
  %r2095 = getelementptr inbounds i8, ptr %r2094, i64 24
  %r2096 = load ptr, ptr %r2095
  %r2097 = call ptr @bs_str_concat(ptr %r2093, ptr %r2096)
  %r2098 = call ptr @bs_str_concat(ptr %r2097, ptr @.str_84)
  %r2099 = load ptr, ptr %r1978
  %r2100 = call ptr @bs_str_concat(ptr %r2098, ptr %r2099)
  %r2101 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2090, ptr %r2100)
  store ptr %r2101, ptr %r4
  %r2102 = load ptr, ptr %r4
  %r2103 = load ptr, ptr %r2011
  %r2104 = call ptr @bs_str_concat(ptr @.str_13, ptr %r2103)
  %r2105 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2102, ptr %r2104)
  store ptr %r2105, ptr %r4
  %r2106 = load ptr, ptr %r4
  %r2107 = load ptr, ptr %r2007
  %r2108 = call ptr @bs_str_concat(ptr %r2107, ptr @.str_10)
  %r2109 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2106, ptr %r2108)
  store ptr %r2109, ptr %r4
  %r2110 = load ptr, ptr %r4
  %r2111 = getelementptr inbounds i8, ptr %r2110, i64 16
  %r2112 = load i64, ptr %r2111
  %r2113 = add i64 %r2112, 1
  store i64 %r2113, ptr %r2114
  %r2115 = load ptr, ptr %r4
  %r2116 = getelementptr inbounds i8, ptr %r2115, i64 16
  %r2117 = load i64, ptr %r2116
  %r2118 = add i64 %r2117, 2
  store i64 %r2118, ptr %r2119
  %r2120 = load ptr, ptr %r4
  %r2121 = call ptr @bs_record_reuse(ptr %r2120, i64 21)
  %r2122 = load i64, ptr %r2119
  %r2123 = getelementptr inbounds i8, ptr %r2121, i64 16
  store i64 %r2122, ptr %r2123
  call void @bs_inc_rc(ptr %r2121)
  store ptr %r2121, ptr %r4
  %r2124 = load ptr, ptr %r4
  %r2125 = load i64, ptr %r2114
  %r2126 = call ptr @bs_int_to_str(i64 %r2125)
  %r2127 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2126)
  %r2128 = call ptr @bs_str_concat(ptr %r2127, ptr @.str_18)
  %r2129 = load ptr, ptr %r1938
  %r2130 = getelementptr inbounds i8, ptr %r2129, i64 24
  %r2131 = load ptr, ptr %r2130
  %r2132 = call ptr @bs_str_concat(ptr %r2128, ptr %r2131)
  %r2133 = call ptr @bs_str_concat(ptr %r2132, ptr @.str_23)
  %r2134 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2124, ptr %r2133)
  store ptr %r2134, ptr %r4
  %r2135 = load ptr, ptr %r4
  %r2136 = load i64, ptr %r2119
  %r2137 = call ptr @bs_int_to_str(i64 %r2136)
  %r2138 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2137)
  %r2139 = call ptr @bs_str_concat(ptr %r2138, ptr @.str_31)
  %r2140 = load i64, ptr %r2114
  %r2141 = call ptr @bs_int_to_str(i64 %r2140)
  %r2142 = call ptr @bs_str_concat(ptr %r2139, ptr %r2141)
  %r2143 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2135, ptr %r2142)
  store ptr %r2143, ptr %r4
  %r2144 = load ptr, ptr %r4
  %r2145 = load i64, ptr %r2119
  %r2146 = call ptr @bs_int_to_str(i64 %r2145)
  %r2147 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2146)
  %r2148 = load ptr, ptr %r1946
  %r2149 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2144, ptr %r2147, ptr @.str_37, ptr %r2148)
  store ptr %r2149, ptr %r2150
  %r2151 = load ptr, ptr %r2150
  %r2152 = getelementptr inbounds i8, ptr %r2151, i64 16
  %r2153 = load ptr, ptr %r2152
  %r2154 = load ptr, ptr %r1946
  %r2155 = call ptr @bs_str_concat(ptr @.str_39, ptr %r2154)
  %r2156 = call ptr @bs_str_concat(ptr %r2155, ptr @.str_40)
  %r2157 = load ptr, ptr %r2150
  %r2158 = getelementptr inbounds i8, ptr %r2157, i64 24
  %r2159 = load ptr, ptr %r2158
  %r2160 = call ptr @bs_str_concat(ptr %r2156, ptr %r2159)
  %r2161 = call ptr @bs_str_concat(ptr %r2160, ptr @.str_84)
  %r2162 = load ptr, ptr %r1978
  %r2163 = call ptr @bs_str_concat(ptr %r2161, ptr %r2162)
  %r2164 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2153, ptr %r2163)
  store ptr %r2164, ptr %r4
  %r2165 = load ptr, ptr %r4
  %r2166 = load ptr, ptr %r2011
  %r2167 = call ptr @bs_str_concat(ptr @.str_13, ptr %r2166)
  %r2168 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2165, ptr %r2167)
  store ptr %r2168, ptr %r4
  %r2169 = load ptr, ptr %r4
  %r2170 = load ptr, ptr %r2011
  %r2171 = call ptr @bs_str_concat(ptr %r2170, ptr @.str_10)
  %r2172 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2169, ptr %r2171)
  store ptr %r2172, ptr %r4
  %r2173 = load ptr, ptr %r4
  %r2174 = getelementptr inbounds i8, ptr %r2173, i64 16
  %r2175 = load i64, ptr %r2174
  %r2176 = add i64 %r2175, 1
  store i64 %r2176, ptr %r2177
  %r2178 = load ptr, ptr %r4
  %r2179 = call ptr @bs_record_reuse(ptr %r2178, i64 21)
  %r2180 = load i64, ptr %r2177
  %r2181 = getelementptr inbounds i8, ptr %r2179, i64 16
  store i64 %r2180, ptr %r2181
  %r2182 = load i64, ptr %r2177
  %r2183 = call ptr @bs_int_to_str(i64 %r2182)
  %r2184 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2183)
  %r2185 = call ptr @bs_str_concat(ptr %r2184, ptr @.str_86)
  %r2186 = load ptr, ptr %r1946
  %r2187 = call ptr @bs_str_concat(ptr %r2185, ptr %r2186)
  %r2188 = call ptr @bs_str_concat(ptr %r2187, ptr @.str_84)
  %r2189 = load ptr, ptr %r1978
  %r2190 = call ptr @bs_str_concat(ptr %r2188, ptr %r2189)
  %r2191 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2179, ptr %r2190)
  store ptr %r2191, ptr %r4
  %r2192 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2193 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r2193)
  %r2194 = getelementptr inbounds i8, ptr %r2192, i64 16
  store ptr %r2193, ptr %r2194
  %r2195 = load i64, ptr %r2177
  %r2196 = call ptr @bs_int_to_str(i64 %r2195)
  %r2197 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2196)
  call void @bs_inc_rc(ptr %r2197)
  %r2198 = getelementptr inbounds i8, ptr %r2192, i64 24
  store ptr %r2197, ptr %r2198
  %r2199 = load ptr, ptr %r1946
  call void @bs_inc_rc(ptr %r2199)
  %r2200 = getelementptr inbounds i8, ptr %r2192, i64 32
  store ptr %r2199, ptr %r2200
  %r2201 = load ptr, ptr %r1943
  call void @bs_inc_rc(ptr %r2201)
  %r2202 = getelementptr inbounds i8, ptr %r2192, i64 40
  store ptr %r2201, ptr %r2202
  %r2203 = load ptr, ptr %r2150
  %r2204 = icmp ne ptr %r2203, %r2192
  br i1 %r2204, label %arc_d_332, label %arc_s_333
arc_d_332:
  call void @bs_dec_rc(ptr %r2203)
  br label %arc_s_333
arc_s_333:
  %r2205 = load ptr, ptr %r2087
  %r2206 = icmp ne ptr %r2205, %r2192
  br i1 %r2206, label %arc_d_334, label %arc_s_335
arc_d_334:
  call void @bs_dec_rc(ptr %r2205)
  br label %arc_s_335
arc_s_335:
  %r2207 = load ptr, ptr %r2075
  %r2208 = icmp ne ptr %r2207, %r2192
  br i1 %r2208, label %arc_d_336, label %arc_s_337
arc_d_336:
  call void @bs_dec_rc(ptr %r2207)
  br label %arc_s_337
arc_s_337:
  %r2209 = load ptr, ptr %r1946
  %r2210 = icmp ne ptr %r2209, %r2192
  br i1 %r2210, label %arc_d_338, label %arc_s_339
arc_d_338:
  call void @bs_dec_rc(ptr %r2209)
  br label %arc_s_339
arc_s_339:
  %r2211 = load ptr, ptr %r1943
  %r2212 = icmp ne ptr %r2211, %r2192
  br i1 %r2212, label %arc_d_340, label %arc_s_341
arc_d_340:
  call void @bs_dec_rc(ptr %r2211)
  br label %arc_s_341
arc_s_341:
  %r2213 = load ptr, ptr %r1938
  %r2214 = icmp ne ptr %r2213, %r2192
  br i1 %r2214, label %arc_d_342, label %arc_s_343
arc_d_342:
  call void @bs_dec_rc(ptr %r2213)
  br label %arc_s_343
arc_s_343:
  %r2215 = load ptr, ptr %r1927
  %r2216 = icmp ne ptr %r2215, %r2192
  br i1 %r2216, label %arc_d_344, label %arc_s_345
arc_d_344:
  call void @bs_dec_rc(ptr %r2215)
  br label %arc_s_345
arc_s_345:
  %r2217 = ptrtoint ptr %r2192 to i64
  store i64 %r2217, ptr %r1923
  br label %if_x_331
if_e_330:
  br label %if_x_331
if_x_331:
  %r2218 = load i64, ptr %r1923
  %r2219 = inttoptr i64 %r2218 to ptr
  %r2220 = ptrtoint ptr %r2219 to i64
  store i64 %r2220, ptr %r6
  br label %m_end_1
m_next_328:
  %r2221 = getelementptr inbounds i8, ptr %r5, i64 16
  %r2222 = load i64, ptr %r2221
  %r2223 = icmp eq i64 %r2222, 25
  br i1 %r2223, label %m_arm_346, label %m_next_347
m_arm_346:
  %r2224 = getelementptr inbounds i8, ptr %r5, i64 24
  %r2225 = load i64, ptr %r2224
  %r2227 = inttoptr i64 %r2225 to ptr
  store ptr %r2227, ptr %r2226
  store i64 0, ptr %r2228
  br i1 true, label %if_t_348, label %if_e_349
if_t_348:
  %r2229 = load ptr, ptr %r4
  %r2230 = load ptr, ptr %r2226
  %r2231 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2229, ptr %r2230)
  store ptr %r2231, ptr %r2232
  %r2233 = load ptr, ptr %r2232
  %r2234 = getelementptr inbounds i8, ptr %r2233, i64 16
  %r2235 = load ptr, ptr %r2234
  %r2236 = load ptr, ptr %r2232
  %r2237 = getelementptr inbounds i8, ptr %r2236, i64 24
  %r2238 = load ptr, ptr %r2237
  %r2239 = load ptr, ptr %r2232
  %r2240 = getelementptr inbounds i8, ptr %r2239, i64 32
  %r2241 = load ptr, ptr %r2240
  %r2242 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2235, ptr %r2238, ptr %r2241, ptr @.str_14)
  store ptr %r2242, ptr %r2243
  %r2244 = load ptr, ptr %r2232
  %r2245 = getelementptr inbounds i8, ptr %r2244, i64 40
  %r2246 = load ptr, ptr %r2245
  %r2247 = call ptr @bs_fn_core_llvm_ir_bs_opt_res_inner(ptr %r2246)
  store ptr %r2247, ptr %r2248
  %r2249 = load ptr, ptr %r2248
  %r2250 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r2249)
  store ptr %r2250, ptr %r2251
  %r2252 = load ptr, ptr %r2243
  %r2253 = getelementptr inbounds i8, ptr %r2252, i64 16
  %r2254 = load ptr, ptr %r2253
  %r2255 = getelementptr inbounds i8, ptr %r2254, i64 16
  %r2256 = load i64, ptr %r2255
  %r2257 = add i64 %r2256, 1
  store i64 %r2257, ptr %r2258
  %r2259 = load ptr, ptr %r2243
  %r2260 = getelementptr inbounds i8, ptr %r2259, i64 16
  %r2261 = load ptr, ptr %r2260
  %r2262 = getelementptr inbounds i8, ptr %r2261, i64 16
  %r2263 = load i64, ptr %r2262
  %r2264 = add i64 %r2263, 2
  store i64 %r2264, ptr %r2265
  %r2266 = load ptr, ptr %r2243
  %r2267 = getelementptr inbounds i8, ptr %r2266, i64 16
  %r2268 = load ptr, ptr %r2267
  %r2269 = getelementptr inbounds i8, ptr %r2268, i64 16
  %r2270 = load i64, ptr %r2269
  %r2271 = add i64 %r2270, 3
  store i64 %r2271, ptr %r2272
  %r2273 = load ptr, ptr %r2243
  %r2274 = getelementptr inbounds i8, ptr %r2273, i64 16
  %r2275 = load ptr, ptr %r2274
  %r2276 = getelementptr inbounds i8, ptr %r2275, i64 24
  %r2277 = load i64, ptr %r2276
  %r2278 = add i64 %r2277, 1
  store i64 %r2278, ptr %r2279
  %r2280 = load ptr, ptr %r2243
  %r2281 = getelementptr inbounds i8, ptr %r2280, i64 16
  %r2282 = load ptr, ptr %r2281
  %r2283 = getelementptr inbounds i8, ptr %r2282, i64 24
  %r2284 = load i64, ptr %r2283
  %r2285 = add i64 %r2284, 2
  store i64 %r2285, ptr %r2286
  %r2287 = load i64, ptr %r2279
  %r2288 = call ptr @bs_int_to_str(i64 %r2287)
  %r2289 = call ptr @bs_str_concat(ptr @.str_404, ptr %r2288)
  store ptr %r2289, ptr %r2290
  %r2291 = load i64, ptr %r2286
  %r2292 = call ptr @bs_int_to_str(i64 %r2291)
  %r2293 = call ptr @bs_str_concat(ptr @.str_405, ptr %r2292)
  store ptr %r2293, ptr %r2294
  %r2295 = load ptr, ptr %r2243
  %r2296 = getelementptr inbounds i8, ptr %r2295, i64 16
  %r2297 = load ptr, ptr %r2296
  %r2298 = call ptr @bs_record_reuse(ptr %r2297, i64 21)
  %r2299 = load i64, ptr %r2272
  %r2300 = getelementptr inbounds i8, ptr %r2298, i64 16
  store i64 %r2299, ptr %r2300
  %r2301 = load i64, ptr %r2286
  %r2302 = getelementptr inbounds i8, ptr %r2298, i64 24
  store i64 %r2301, ptr %r2302
  call void @bs_inc_rc(ptr %r2298)
  store ptr %r2298, ptr %r4
  %r2303 = load ptr, ptr %r4
  %r2304 = load i64, ptr %r2258
  %r2305 = call ptr @bs_int_to_str(i64 %r2304)
  %r2306 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2305)
  %r2307 = call ptr @bs_str_concat(ptr %r2306, ptr @.str_18)
  %r2308 = load ptr, ptr %r2243
  %r2309 = getelementptr inbounds i8, ptr %r2308, i64 24
  %r2310 = load ptr, ptr %r2309
  %r2311 = call ptr @bs_str_concat(ptr %r2307, ptr %r2310)
  %r2312 = call ptr @bs_str_concat(ptr %r2311, ptr @.str_106)
  %r2313 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2303, ptr %r2312)
  store ptr %r2313, ptr %r4
  %r2314 = load ptr, ptr %r4
  %r2315 = load i64, ptr %r2265
  %r2316 = call ptr @bs_int_to_str(i64 %r2315)
  %r2317 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2316)
  %r2318 = call ptr @bs_str_concat(ptr %r2317, ptr @.str_31)
  %r2319 = load i64, ptr %r2258
  %r2320 = call ptr @bs_int_to_str(i64 %r2319)
  %r2321 = call ptr @bs_str_concat(ptr %r2318, ptr %r2320)
  %r2322 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2314, ptr %r2321)
  store ptr %r2322, ptr %r4
  %r2323 = load ptr, ptr %r4
  %r2324 = load i64, ptr %r2272
  %r2325 = call ptr @bs_int_to_str(i64 %r2324)
  %r2326 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2325)
  %r2327 = call ptr @bs_str_concat(ptr %r2326, ptr @.str_333)
  %r2328 = load i64, ptr %r2265
  %r2329 = call ptr @bs_int_to_str(i64 %r2328)
  %r2330 = call ptr @bs_str_concat(ptr %r2327, ptr %r2329)
  %r2331 = call ptr @bs_str_concat(ptr %r2330, ptr @.str_73)
  %r2332 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2323, ptr %r2331)
  store ptr %r2332, ptr %r4
  %r2333 = load ptr, ptr %r4
  %r2334 = load i64, ptr %r2272
  %r2335 = call ptr @bs_int_to_str(i64 %r2334)
  %r2336 = call ptr @bs_str_concat(ptr @.str_8, ptr %r2335)
  %r2337 = call ptr @bs_str_concat(ptr %r2336, ptr @.str_9)
  %r2338 = load ptr, ptr %r2290
  %r2339 = call ptr @bs_str_concat(ptr %r2337, ptr %r2338)
  %r2340 = call ptr @bs_str_concat(ptr %r2339, ptr @.str_9)
  %r2341 = load ptr, ptr %r2294
  %r2342 = call ptr @bs_str_concat(ptr %r2340, ptr %r2341)
  %r2343 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2333, ptr %r2342)
  store ptr %r2343, ptr %r4
  %r2344 = load ptr, ptr %r4
  %r2345 = load ptr, ptr %r2290
  %r2346 = call ptr @bs_str_concat(ptr %r2345, ptr @.str_10)
  %r2347 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2344, ptr %r2346)
  store ptr %r2347, ptr %r4
  %r2348 = load ptr, ptr %r4
  %r2349 = load ptr, ptr %r2243
  %r2350 = getelementptr inbounds i8, ptr %r2349, i64 24
  %r2351 = load ptr, ptr %r2350
  %r2352 = call ptr @bs_str_concat(ptr @.str_45, ptr %r2351)
  %r2353 = call ptr @bs_str_concat(ptr %r2352, ptr @.str_12)
  %r2354 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2348, ptr %r2353)
  store ptr %r2354, ptr %r4
  %r2355 = load ptr, ptr %r4
  %r2356 = load ptr, ptr %r2243
  %r2357 = getelementptr inbounds i8, ptr %r2356, i64 24
  %r2358 = load ptr, ptr %r2357
  %r2359 = call ptr @bs_fn_core_llvm_ir_bs_emit_drops_from(ptr %r2355, i64 0, ptr %r2358)
  store ptr %r2359, ptr %r4
  %r2360 = load ptr, ptr %r4
  %r2361 = load ptr, ptr %r2243
  %r2362 = getelementptr inbounds i8, ptr %r2361, i64 24
  %r2363 = load ptr, ptr %r2362
  %r2364 = load ptr, ptr %r4
  %r2365 = getelementptr inbounds i8, ptr %r2364, i64 88
  %r2366 = load ptr, ptr %r2365
  %r2367 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2360, ptr %r2363, ptr @.str_14, ptr %r2366)
  store ptr %r2367, ptr %r2368
  %r2369 = load ptr, ptr %r2368
  %r2370 = getelementptr inbounds i8, ptr %r2369, i64 16
  %r2371 = load ptr, ptr %r2370
  %r2372 = load ptr, ptr %r4
  %r2373 = getelementptr inbounds i8, ptr %r2372, i64 88
  %r2374 = load ptr, ptr %r2373
  %r2375 = call ptr @bs_str_concat(ptr @.str_406, ptr %r2374)
  %r2376 = call ptr @bs_str_concat(ptr %r2375, ptr @.str_40)
  %r2377 = load ptr, ptr %r2368
  %r2378 = getelementptr inbounds i8, ptr %r2377, i64 24
  %r2379 = load ptr, ptr %r2378
  %r2380 = call ptr @bs_str_concat(ptr %r2376, ptr %r2379)
  %r2381 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2371, ptr %r2380)
  store ptr %r2381, ptr %r4
  %r2382 = load ptr, ptr %r4
  %r2383 = load ptr, ptr %r2294
  %r2384 = call ptr @bs_str_concat(ptr %r2383, ptr @.str_10)
  %r2385 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2382, ptr %r2384)
  store ptr %r2385, ptr %r4
  %r2386 = load ptr, ptr %r4
  %r2387 = getelementptr inbounds i8, ptr %r2386, i64 16
  %r2388 = load i64, ptr %r2387
  %r2389 = add i64 %r2388, 1
  store i64 %r2389, ptr %r2390
  %r2391 = load ptr, ptr %r4
  %r2392 = getelementptr inbounds i8, ptr %r2391, i64 16
  %r2393 = load i64, ptr %r2392
  %r2394 = add i64 %r2393, 2
  store i64 %r2394, ptr %r2395
  %r2396 = load ptr, ptr %r4
  %r2397 = call ptr @bs_record_reuse(ptr %r2396, i64 21)
  %r2398 = load i64, ptr %r2395
  %r2399 = getelementptr inbounds i8, ptr %r2397, i64 16
  store i64 %r2398, ptr %r2399
  call void @bs_inc_rc(ptr %r2397)
  store ptr %r2397, ptr %r4
  %r2400 = load ptr, ptr %r4
  %r2401 = load i64, ptr %r2390
  %r2402 = call ptr @bs_int_to_str(i64 %r2401)
  %r2403 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2402)
  %r2404 = call ptr @bs_str_concat(ptr %r2403, ptr @.str_18)
  %r2405 = load ptr, ptr %r2243
  %r2406 = getelementptr inbounds i8, ptr %r2405, i64 24
  %r2407 = load ptr, ptr %r2406
  %r2408 = call ptr @bs_str_concat(ptr %r2404, ptr %r2407)
  %r2409 = call ptr @bs_str_concat(ptr %r2408, ptr @.str_23)
  %r2410 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2400, ptr %r2409)
  store ptr %r2410, ptr %r4
  %r2411 = load ptr, ptr %r4
  %r2412 = load i64, ptr %r2395
  %r2413 = call ptr @bs_int_to_str(i64 %r2412)
  %r2414 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2413)
  %r2415 = call ptr @bs_str_concat(ptr %r2414, ptr @.str_31)
  %r2416 = load i64, ptr %r2390
  %r2417 = call ptr @bs_int_to_str(i64 %r2416)
  %r2418 = call ptr @bs_str_concat(ptr %r2415, ptr %r2417)
  %r2419 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2411, ptr %r2418)
  store ptr %r2419, ptr %r4
  %r2420 = load ptr, ptr %r4
  %r2421 = load i64, ptr %r2395
  %r2422 = call ptr @bs_int_to_str(i64 %r2421)
  %r2423 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2422)
  %r2424 = load ptr, ptr %r2251
  %r2425 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2420, ptr %r2423, ptr @.str_37, ptr %r2424)
  store ptr %r2425, ptr %r2426
  %r2427 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2428 = load ptr, ptr %r2426
  %r2429 = getelementptr inbounds i8, ptr %r2428, i64 16
  %r2430 = load ptr, ptr %r2429
  call void @bs_inc_rc(ptr %r2430)
  %r2431 = getelementptr inbounds i8, ptr %r2427, i64 16
  store ptr %r2430, ptr %r2431
  %r2432 = load ptr, ptr %r2426
  %r2433 = getelementptr inbounds i8, ptr %r2432, i64 24
  %r2434 = load ptr, ptr %r2433
  call void @bs_inc_rc(ptr %r2434)
  %r2435 = getelementptr inbounds i8, ptr %r2427, i64 24
  store ptr %r2434, ptr %r2435
  %r2436 = load ptr, ptr %r2251
  call void @bs_inc_rc(ptr %r2436)
  %r2437 = getelementptr inbounds i8, ptr %r2427, i64 32
  store ptr %r2436, ptr %r2437
  %r2438 = load ptr, ptr %r2248
  call void @bs_inc_rc(ptr %r2438)
  %r2439 = getelementptr inbounds i8, ptr %r2427, i64 40
  store ptr %r2438, ptr %r2439
  %r2440 = load ptr, ptr %r2426
  %r2441 = icmp ne ptr %r2440, %r2427
  br i1 %r2441, label %arc_d_351, label %arc_s_352
arc_d_351:
  call void @bs_dec_rc(ptr %r2440)
  br label %arc_s_352
arc_s_352:
  %r2442 = load ptr, ptr %r2368
  %r2443 = icmp ne ptr %r2442, %r2427
  br i1 %r2443, label %arc_d_353, label %arc_s_354
arc_d_353:
  call void @bs_dec_rc(ptr %r2442)
  br label %arc_s_354
arc_s_354:
  %r2444 = load ptr, ptr %r2251
  %r2445 = icmp ne ptr %r2444, %r2427
  br i1 %r2445, label %arc_d_355, label %arc_s_356
arc_d_355:
  call void @bs_dec_rc(ptr %r2444)
  br label %arc_s_356
arc_s_356:
  %r2446 = load ptr, ptr %r2248
  %r2447 = icmp ne ptr %r2446, %r2427
  br i1 %r2447, label %arc_d_357, label %arc_s_358
arc_d_357:
  call void @bs_dec_rc(ptr %r2446)
  br label %arc_s_358
arc_s_358:
  %r2448 = load ptr, ptr %r2243
  %r2449 = icmp ne ptr %r2448, %r2427
  br i1 %r2449, label %arc_d_359, label %arc_s_360
arc_d_359:
  call void @bs_dec_rc(ptr %r2448)
  br label %arc_s_360
arc_s_360:
  %r2450 = load ptr, ptr %r2232
  %r2451 = icmp ne ptr %r2450, %r2427
  br i1 %r2451, label %arc_d_361, label %arc_s_362
arc_d_361:
  call void @bs_dec_rc(ptr %r2450)
  br label %arc_s_362
arc_s_362:
  %r2452 = ptrtoint ptr %r2427 to i64
  store i64 %r2452, ptr %r2228
  br label %if_x_350
if_e_349:
  br label %if_x_350
if_x_350:
  %r2453 = load i64, ptr %r2228
  %r2454 = inttoptr i64 %r2453 to ptr
  %r2455 = ptrtoint ptr %r2454 to i64
  store i64 %r2455, ptr %r6
  br label %m_end_1
m_next_347:
  %r2456 = getelementptr inbounds i8, ptr %r5, i64 16
  %r2457 = load i64, ptr %r2456
  %r2458 = icmp eq i64 %r2457, 26
  br i1 %r2458, label %m_arm_363, label %m_next_364
m_arm_363:
  %r2459 = getelementptr inbounds i8, ptr %r5, i64 24
  %r2460 = load i64, ptr %r2459
  %r2462 = inttoptr i64 %r2460 to ptr
  store ptr %r2462, ptr %r2461
  %r2463 = getelementptr inbounds i8, ptr %r5, i64 32
  %r2464 = load i64, ptr %r2463
  %r2466 = inttoptr i64 %r2464 to ptr
  store ptr %r2466, ptr %r2465
  store i64 0, ptr %r2467
  br i1 true, label %if_t_365, label %if_e_366
if_t_365:
  %r2468 = load ptr, ptr %r2465
  store i64 0, ptr %r2469
  %r2470 = getelementptr inbounds i8, ptr %r2468, i64 16
  %r2471 = load i64, ptr %r2470
  %r2472 = icmp eq i64 %r2471, 15
  br i1 %r2472, label %m_arm_369, label %m_next_370
m_arm_369:
  %r2473 = getelementptr inbounds i8, ptr %r2468, i64 24
  %r2474 = load i64, ptr %r2473
  %r2476 = inttoptr i64 %r2474 to ptr
  store ptr %r2476, ptr %r2475
  %r2477 = load ptr, ptr %r4
  %r2478 = load ptr, ptr %r2465
  %r2479 = call ptr @bs_list_alloc(i64 1)
  %r2480 = getelementptr inbounds i8, ptr %r2479, i64 24
  %r2481 = load ptr, ptr %r2480
  %r2482 = load ptr, ptr %r2461
  call void @bs_inc_rc(ptr %r2482)
  %r2483 = ptrtoint ptr %r2482 to i64
  %r2484 = getelementptr inbounds i64, ptr %r2481, i64 0
  store i64 %r2483, ptr %r2484
  %r2485 = call ptr @bs_fn_core_llvm_ir_bs_emit_call(ptr %r2477, ptr %r2478, ptr %r2479)
  %r2486 = ptrtoint ptr %r2485 to i64
  store i64 %r2486, ptr %r2469
  br label %m_end_368
m_next_370:
  %r2487 = getelementptr inbounds i8, ptr %r2468, i64 16
  %r2488 = load i64, ptr %r2487
  %r2489 = icmp eq i64 %r2488, 18
  br i1 %r2489, label %m_arm_371, label %m_next_372
m_arm_371:
  %r2490 = getelementptr inbounds i8, ptr %r2468, i64 24
  %r2491 = load i64, ptr %r2490
  %r2493 = inttoptr i64 %r2491 to ptr
  store ptr %r2493, ptr %r2492
  %r2494 = getelementptr inbounds i8, ptr %r2468, i64 32
  %r2495 = load i64, ptr %r2494
  %r2497 = inttoptr i64 %r2495 to ptr
  store ptr %r2497, ptr %r2496
  store i64 0, ptr %r2498
  br i1 true, label %if_t_373, label %if_e_374
if_t_373:
  %r2499 = load ptr, ptr %r2492
  store i64 0, ptr %r2500
  %r2501 = getelementptr inbounds i8, ptr %r2499, i64 16
  %r2502 = load i64, ptr %r2501
  %r2503 = icmp eq i64 %r2502, 15
  br i1 %r2503, label %m_arm_377, label %m_next_378
m_arm_377:
  %r2504 = getelementptr inbounds i8, ptr %r2499, i64 24
  %r2505 = load i64, ptr %r2504
  %r2507 = inttoptr i64 %r2505 to ptr
  store ptr %r2507, ptr %r2506
  store i64 0, ptr %r2508
  br i1 true, label %if_t_379, label %if_e_380
if_t_379:
  %r2511 = load ptr, ptr %r2506
  %r2512 = call i8 @bs_str_eq(ptr %r2511, ptr @.str_44)
  %r2513 = icmp ne i8 %r2512, 0
  store i1 %r2513, ptr %r2510
  br i1 %r2513, label %sc_end_383, label %sc_rhs_382
sc_rhs_382:
  %r2514 = load ptr, ptr %r2506
  %r2515 = call i8 @bs_str_eq(ptr %r2514, ptr @.str_321)
  %r2516 = icmp ne i8 %r2515, 0
  store i1 %r2516, ptr %r2510
  br label %sc_end_383
sc_end_383:
  %r2517 = load i1, ptr %r2510
  store i1 %r2517, ptr %r2509
  br i1 %r2517, label %sc_rhs_384, label %sc_end_385
sc_rhs_384:
  %r2518 = load ptr, ptr %r2496
  %r2519 = getelementptr inbounds i8, ptr %r2518, i64 12
  %r2520 = load i32, ptr %r2519
  %r2521 = zext i32 %r2520 to i64
  %r2522 = icmp sge i64 %r2521, 1
  store i1 %r2522, ptr %r2509
  br label %sc_end_385
sc_end_385:
  %r2523 = load i1, ptr %r2509
  store i64 0, ptr %r2524
  br i1 %r2523, label %if_t_386, label %if_e_387
if_t_386:
  %r2525 = load ptr, ptr %r4
  %r2526 = load ptr, ptr %r2461
  %r2527 = load ptr, ptr %r2506
  %r2528 = load ptr, ptr %r2496
  %r2529 = getelementptr inbounds i8, ptr %r2528, i64 24
  %r2530 = load ptr, ptr %r2529
  %r2531 = getelementptr inbounds i64, ptr %r2530, i64 0
  %r2532 = load i64, ptr %r2531
  %r2533 = inttoptr i64 %r2532 to ptr
  %r2534 = call ptr @bs_fn_core_llvm_ir_bs_emit_list_ho(ptr %r2525, ptr %r2526, ptr %r2527, ptr %r2533)
  %r2535 = load ptr, ptr %r4
  %r2536 = icmp ne ptr %r2535, %r2534
  br i1 %r2536, label %arc_d_389, label %arc_s_390
arc_d_389:
  call void @bs_dec_rc(ptr %r2535)
  br label %arc_s_390
arc_s_390:
  ret ptr %r2534
if_e_387:
  br label %if_x_388
if_x_388:
  %r2537 = load i64, ptr %r2524
  %r2538 = inttoptr i64 %r2537 to ptr
  %r2539 = ptrtoint ptr %r2538 to i64
  store i64 %r2539, ptr %r2508
  br label %if_x_381
if_e_380:
  br label %if_x_381
if_x_381:
  %r2540 = load i64, ptr %r2508
  %r2541 = inttoptr i64 %r2540 to ptr
  %r2542 = ptrtoint ptr %r2541 to i64
  store i64 %r2542, ptr %r2500
  br label %m_end_376
m_next_378:
  store i64 0, ptr %r2543
  br i1 true, label %if_t_391, label %if_e_392
if_t_391:
  store i64 0, ptr %r2543
  br label %if_x_393
if_e_392:
  br label %if_x_393
if_x_393:
  %r2544 = load i64, ptr %r2543
  store i64 %r2544, ptr %r2500
  br label %m_end_376
m_end_376:
  %r2545 = load i64, ptr %r2500
  %r2546 = inttoptr i64 %r2545 to ptr
  %r2547 = call ptr @bs_list_alloc(i64 1)
  %r2548 = getelementptr inbounds i8, ptr %r2547, i64 24
  %r2549 = load ptr, ptr %r2548
  %r2550 = load ptr, ptr %r2461
  call void @bs_inc_rc(ptr %r2550)
  %r2551 = ptrtoint ptr %r2550 to i64
  %r2552 = getelementptr inbounds i64, ptr %r2549, i64 0
  store i64 %r2551, ptr %r2552
  store ptr %r2547, ptr %r2553
  %r2554 = load ptr, ptr %r2496
  %r2555 = getelementptr inbounds i8, ptr %r2554, i64 12
  %r2556 = load i32, ptr %r2555
  %r2557 = zext i32 %r2556 to i64
  %r2558 = getelementptr inbounds i8, ptr %r2554, i64 24
  %r2559 = load ptr, ptr %r2558
  store i64 0, ptr %r2560
  br label %f_c_394
f_c_394:
  %r2562 = load i64, ptr %r2560
  %r2563 = icmp slt i64 %r2562, %r2557
  br i1 %r2563, label %f_b_395, label %f_e_397
f_b_395:
  %r2564 = getelementptr inbounds i64, ptr %r2559, i64 %r2562
  %r2565 = load i64, ptr %r2564
  %r2566 = inttoptr i64 %r2565 to ptr
  store ptr %r2566, ptr %r2561
  %r2567 = load ptr, ptr %r2553
  %r2568 = load ptr, ptr %r2561
  call void @bs_inc_rc(ptr %r2568)
  %r2569 = ptrtoint ptr %r2568 to i64
  %r2570 = call ptr @bs_list_push(ptr %r2567, i64 %r2569)
  store ptr %r2570, ptr %r2553
  br label %f_s_396
f_s_396:
  %r2571 = add i64 %r2562, 1
  store i64 %r2571, ptr %r2560
  br label %f_c_394
f_e_397:
  %r2572 = load ptr, ptr %r4
  %r2573 = load ptr, ptr %r2492
  %r2574 = load ptr, ptr %r2553
  %r2575 = call ptr @bs_fn_core_llvm_ir_bs_emit_call(ptr %r2572, ptr %r2573, ptr %r2574)
  %r2576 = load ptr, ptr %r2553
  %r2577 = icmp ne ptr %r2576, %r2575
  br i1 %r2577, label %arc_d_398, label %arc_s_399
arc_d_398:
  call void @bs_dec_rc(ptr %r2576)
  br label %arc_s_399
arc_s_399:
  %r2578 = ptrtoint ptr %r2575 to i64
  store i64 %r2578, ptr %r2498
  br label %if_x_375
if_e_374:
  br label %if_x_375
if_x_375:
  %r2579 = load i64, ptr %r2498
  %r2580 = inttoptr i64 %r2579 to ptr
  %r2581 = ptrtoint ptr %r2580 to i64
  store i64 %r2581, ptr %r2469
  br label %m_end_368
m_next_372:
  %r2582 = load ptr, ptr %r4
  %r2583 = load ptr, ptr %r2461
  %r2584 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2582, ptr %r2583)
  %r2585 = ptrtoint ptr %r2584 to i64
  store i64 %r2585, ptr %r2469
  br label %m_end_368
m_end_368:
  %r2586 = load i64, ptr %r2469
  %r2587 = inttoptr i64 %r2586 to ptr
  %r2588 = ptrtoint ptr %r2587 to i64
  store i64 %r2588, ptr %r2467
  br label %if_x_367
if_e_366:
  br label %if_x_367
if_x_367:
  %r2589 = load i64, ptr %r2467
  %r2590 = inttoptr i64 %r2589 to ptr
  %r2591 = ptrtoint ptr %r2590 to i64
  store i64 %r2591, ptr %r6
  br label %m_end_1
m_next_364:
  %r2592 = getelementptr inbounds i8, ptr %r5, i64 16
  %r2593 = load i64, ptr %r2592
  %r2594 = icmp eq i64 %r2593, 27
  br i1 %r2594, label %m_arm_400, label %m_next_401
m_arm_400:
  %r2595 = getelementptr inbounds i8, ptr %r5, i64 24
  %r2596 = load i64, ptr %r2595
  %r2598 = inttoptr i64 %r2596 to ptr
  store ptr %r2598, ptr %r2597
  %r2599 = getelementptr inbounds i8, ptr %r5, i64 32
  %r2600 = load i64, ptr %r2599
  %r2602 = inttoptr i64 %r2600 to ptr
  store ptr %r2602, ptr %r2601
  %r2603 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2604 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r2604)
  %r2605 = getelementptr inbounds i8, ptr %r2603, i64 16
  store ptr %r2604, ptr %r2605
  call void @bs_inc_rc(ptr @.str_111)
  %r2606 = getelementptr inbounds i8, ptr %r2603, i64 24
  store ptr @.str_111, ptr %r2606
  call void @bs_inc_rc(ptr @.str_37)
  %r2607 = getelementptr inbounds i8, ptr %r2603, i64 32
  store ptr @.str_37, ptr %r2607
  call void @bs_inc_rc(ptr @.str_112)
  %r2608 = getelementptr inbounds i8, ptr %r2603, i64 40
  store ptr @.str_112, ptr %r2608
  %r2609 = ptrtoint ptr %r2603 to i64
  store i64 %r2609, ptr %r6
  br label %m_end_1
m_next_401:
  %r2610 = getelementptr inbounds i8, ptr %r5, i64 16
  %r2611 = load i64, ptr %r2610
  %r2612 = icmp eq i64 %r2611, 18
  br i1 %r2612, label %m_arm_402, label %m_next_403
m_arm_402:
  %r2613 = getelementptr inbounds i8, ptr %r5, i64 24
  %r2614 = load i64, ptr %r2613
  %r2616 = inttoptr i64 %r2614 to ptr
  store ptr %r2616, ptr %r2615
  %r2617 = getelementptr inbounds i8, ptr %r5, i64 32
  %r2618 = load i64, ptr %r2617
  %r2620 = inttoptr i64 %r2618 to ptr
  store ptr %r2620, ptr %r2619
  %r2621 = load ptr, ptr %r4
  %r2622 = load ptr, ptr %r2615
  %r2623 = load ptr, ptr %r2619
  %r2624 = call ptr @bs_fn_core_llvm_ir_bs_emit_call(ptr %r2621, ptr %r2622, ptr %r2623)
  %r2625 = ptrtoint ptr %r2624 to i64
  store i64 %r2625, ptr %r6
  br label %m_end_1
m_next_403:
  %r2626 = getelementptr inbounds i8, ptr %r5, i64 16
  %r2627 = load i64, ptr %r2626
  %r2628 = icmp eq i64 %r2627, 28
  br i1 %r2628, label %m_arm_404, label %m_next_405
m_arm_404:
  %r2629 = getelementptr inbounds i8, ptr %r5, i64 24
  %r2630 = load i64, ptr %r2629
  %r2632 = inttoptr i64 %r2630 to ptr
  store ptr %r2632, ptr %r2631
  %r2633 = getelementptr inbounds i8, ptr %r5, i64 32
  %r2634 = load i64, ptr %r2633
  %r2636 = inttoptr i64 %r2634 to ptr
  store ptr %r2636, ptr %r2635
  %r2637 = getelementptr inbounds i8, ptr %r5, i64 40
  %r2638 = load i64, ptr %r2637
  %r2640 = inttoptr i64 %r2638 to ptr
  store ptr %r2640, ptr %r2639
  store i64 0, ptr %r2641
  br i1 true, label %if_t_406, label %if_e_407
if_t_406:
  %r2642 = load ptr, ptr %r4
  %r2643 = load ptr, ptr %r2631
  %r2644 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2642, ptr %r2643)
  store ptr %r2644, ptr %r2645
  %r2646 = load ptr, ptr %r2645
  %r2647 = getelementptr inbounds i8, ptr %r2646, i64 16
  %r2648 = load ptr, ptr %r2647
  %r2649 = load ptr, ptr %r2645
  %r2650 = getelementptr inbounds i8, ptr %r2649, i64 24
  %r2651 = load ptr, ptr %r2650
  %r2652 = load ptr, ptr %r2645
  %r2653 = getelementptr inbounds i8, ptr %r2652, i64 32
  %r2654 = load ptr, ptr %r2653
  %r2655 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2648, ptr %r2651, ptr %r2654, ptr @.str_48)
  store ptr %r2655, ptr %r2656
  %r2657 = load ptr, ptr %r2656
  %r2658 = getelementptr inbounds i8, ptr %r2657, i64 16
  %r2659 = load ptr, ptr %r2658
  %r2660 = getelementptr inbounds i8, ptr %r2659, i64 24
  %r2661 = load i64, ptr %r2660
  %r2662 = add i64 %r2661, 1
  store i64 %r2662, ptr %r2663
  %r2664 = load ptr, ptr %r2656
  %r2665 = getelementptr inbounds i8, ptr %r2664, i64 16
  %r2666 = load ptr, ptr %r2665
  %r2667 = getelementptr inbounds i8, ptr %r2666, i64 24
  %r2668 = load i64, ptr %r2667
  %r2669 = add i64 %r2668, 2
  store i64 %r2669, ptr %r2670
  %r2671 = load ptr, ptr %r2656
  %r2672 = getelementptr inbounds i8, ptr %r2671, i64 16
  %r2673 = load ptr, ptr %r2672
  %r2674 = getelementptr inbounds i8, ptr %r2673, i64 24
  %r2675 = load i64, ptr %r2674
  %r2676 = add i64 %r2675, 3
  store i64 %r2676, ptr %r2677
  %r2678 = load i64, ptr %r2663
  %r2679 = call ptr @bs_int_to_str(i64 %r2678)
  %r2680 = call ptr @bs_str_concat(ptr @.str_407, ptr %r2679)
  store ptr %r2680, ptr %r2681
  %r2682 = load i64, ptr %r2670
  %r2683 = call ptr @bs_int_to_str(i64 %r2682)
  %r2684 = call ptr @bs_str_concat(ptr @.str_408, ptr %r2683)
  store ptr %r2684, ptr %r2685
  %r2686 = load i64, ptr %r2677
  %r2687 = call ptr @bs_int_to_str(i64 %r2686)
  %r2688 = call ptr @bs_str_concat(ptr @.str_409, ptr %r2687)
  store ptr %r2688, ptr %r2689
  %r2690 = load ptr, ptr %r2656
  %r2691 = getelementptr inbounds i8, ptr %r2690, i64 16
  %r2692 = load ptr, ptr %r2691
  %r2693 = getelementptr inbounds i8, ptr %r2692, i64 16
  %r2694 = load i64, ptr %r2693
  %r2695 = add i64 %r2694, 1
  store i64 %r2695, ptr %r2696
  %r2697 = load i64, ptr %r2696
  %r2698 = call ptr @bs_int_to_str(i64 %r2697)
  %r2699 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2698)
  store ptr %r2699, ptr %r2700
  %r2701 = load ptr, ptr %r2656
  %r2702 = getelementptr inbounds i8, ptr %r2701, i64 16
  %r2703 = load ptr, ptr %r2702
  %r2704 = call ptr @bs_record_reuse(ptr %r2703, i64 21)
  %r2705 = load i64, ptr %r2696
  %r2706 = getelementptr inbounds i8, ptr %r2704, i64 16
  store i64 %r2705, ptr %r2706
  %r2707 = load i64, ptr %r2677
  %r2708 = getelementptr inbounds i8, ptr %r2704, i64 24
  store i64 %r2707, ptr %r2708
  call void @bs_inc_rc(ptr %r2704)
  store ptr %r2704, ptr %r4
  %r2709 = load ptr, ptr %r4
  %r2710 = load ptr, ptr %r2700
  %r2711 = call ptr @bs_str_concat(ptr @.str_70, ptr %r2710)
  %r2712 = call ptr @bs_str_concat(ptr %r2711, ptr @.str_25)
  %r2713 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2709, ptr %r2712)
  store ptr %r2713, ptr %r4
  %r2714 = load ptr, ptr %r4
  %r2715 = load ptr, ptr %r2700
  %r2716 = call ptr @bs_str_concat(ptr @.str_410, ptr %r2715)
  %r2717 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2714, ptr %r2716)
  store ptr %r2717, ptr %r4
  %r2718 = load ptr, ptr %r4
  %r2719 = load ptr, ptr %r2656
  %r2720 = getelementptr inbounds i8, ptr %r2719, i64 24
  %r2721 = load ptr, ptr %r2720
  %r2722 = call ptr @bs_str_concat(ptr @.str_51, ptr %r2721)
  %r2723 = call ptr @bs_str_concat(ptr %r2722, ptr @.str_9)
  %r2724 = load ptr, ptr %r2681
  %r2725 = call ptr @bs_str_concat(ptr %r2723, ptr %r2724)
  %r2726 = call ptr @bs_str_concat(ptr %r2725, ptr @.str_9)
  %r2727 = load ptr, ptr %r2685
  %r2728 = call ptr @bs_str_concat(ptr %r2726, ptr %r2727)
  %r2729 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2718, ptr %r2728)
  store ptr %r2729, ptr %r4
  %r2730 = load ptr, ptr %r4
  %r2731 = load ptr, ptr %r2681
  %r2732 = call ptr @bs_str_concat(ptr %r2731, ptr @.str_10)
  %r2733 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2730, ptr %r2732)
  store ptr %r2733, ptr %r4
  %r2734 = load ptr, ptr %r4
  %r2735 = call ptr @bs_record_reuse(ptr %r2734, i64 21)
  %r2736 = getelementptr inbounds i8, ptr %r2735, i64 96
  store i1 false, ptr %r2736
  call void @bs_inc_rc(ptr %r2735)
  store ptr %r2735, ptr %r4
  %r2737 = load ptr, ptr %r4
  %r2738 = load ptr, ptr %r2635
  %r2739 = call ptr @bs_fn_core_llvm_ir_bs_emit_block(ptr %r2737, ptr %r2738)
  store ptr %r2739, ptr %r2740
  %r2741 = load ptr, ptr %r2740
  %r2742 = getelementptr inbounds i8, ptr %r2741, i64 16
  %r2743 = load ptr, ptr %r2742
  call void @bs_inc_rc(ptr %r2743)
  store ptr %r2743, ptr %r4
  %r2744 = load ptr, ptr %r2740
  %r2745 = getelementptr inbounds i8, ptr %r2744, i64 32
  %r2746 = load ptr, ptr %r2745
  store ptr %r2746, ptr %r2747
  call void @bs_inc_rc(ptr %r2746)
  %r2748 = load ptr, ptr %r2740
  %r2749 = getelementptr inbounds i8, ptr %r2748, i64 40
  %r2750 = load ptr, ptr %r2749
  store ptr %r2750, ptr %r2751
  call void @bs_inc_rc(ptr %r2750)
  %r2752 = load ptr, ptr %r4
  %r2753 = getelementptr inbounds i8, ptr %r2752, i64 96
  %r2754 = load i1, ptr %r2753
  %r2756 = xor i1 %r2754, true
  store i64 0, ptr %r2757
  br i1 %r2756, label %if_t_409, label %if_e_410
if_t_409:
  %r2758 = load ptr, ptr %r4
  %r2759 = load ptr, ptr %r2740
  %r2760 = getelementptr inbounds i8, ptr %r2759, i64 24
  %r2761 = load ptr, ptr %r2760
  %r2762 = load ptr, ptr %r2740
  %r2763 = getelementptr inbounds i8, ptr %r2762, i64 32
  %r2764 = load ptr, ptr %r2763
  %r2765 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2758, ptr %r2761, ptr %r2764, ptr @.str_37)
  store ptr %r2765, ptr %r2766
  %r2767 = load ptr, ptr %r2766
  %r2768 = getelementptr inbounds i8, ptr %r2767, i64 16
  %r2769 = load ptr, ptr %r2768
  %r2770 = load ptr, ptr %r2766
  %r2771 = getelementptr inbounds i8, ptr %r2770, i64 24
  %r2772 = load ptr, ptr %r2771
  %r2773 = call ptr @bs_str_concat(ptr @.str_107, ptr %r2772)
  %r2774 = call ptr @bs_str_concat(ptr %r2773, ptr @.str_84)
  %r2775 = load ptr, ptr %r2700
  %r2776 = call ptr @bs_str_concat(ptr %r2774, ptr %r2775)
  %r2777 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2769, ptr %r2776)
  store ptr %r2777, ptr %r4
  %r2778 = load ptr, ptr %r4
  %r2779 = load ptr, ptr %r2689
  %r2780 = call ptr @bs_str_concat(ptr @.str_13, ptr %r2779)
  %r2781 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2778, ptr %r2780)
  store ptr %r2781, ptr %r4
  %r2782 = load ptr, ptr %r2766
  call void @bs_dec_rc(ptr %r2782)
  store i64 0, ptr %r2757
  br label %if_x_411
if_e_410:
  br label %if_x_411
if_x_411:
  %r2783 = load i64, ptr %r2757
  %r2784 = load ptr, ptr %r4
  %r2785 = load ptr, ptr %r2685
  %r2786 = call ptr @bs_str_concat(ptr %r2785, ptr @.str_10)
  %r2787 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2784, ptr %r2786)
  store ptr %r2787, ptr %r4
  %r2788 = load ptr, ptr %r4
  %r2789 = call ptr @bs_record_reuse(ptr %r2788, i64 21)
  %r2790 = getelementptr inbounds i8, ptr %r2789, i64 96
  store i1 false, ptr %r2790
  call void @bs_inc_rc(ptr %r2789)
  store ptr %r2789, ptr %r4
  %r2791 = load ptr, ptr %r2639
  %r2792 = getelementptr inbounds i8, ptr %r2791, i64 12
  %r2793 = load i32, ptr %r2792
  %r2794 = zext i32 %r2793 to i64
  %r2795 = icmp sgt i64 %r2794, 0
  store i64 0, ptr %r2796
  br i1 %r2795, label %if_t_412, label %if_e_413
if_t_412:
  %r2797 = load ptr, ptr %r4
  %r2798 = load ptr, ptr %r2639
  %r2799 = call ptr @bs_fn_core_llvm_ir_bs_emit_block(ptr %r2797, ptr %r2798)
  store ptr %r2799, ptr %r2800
  %r2801 = load ptr, ptr %r2800
  %r2802 = getelementptr inbounds i8, ptr %r2801, i64 16
  %r2803 = load ptr, ptr %r2802
  call void @bs_inc_rc(ptr %r2803)
  store ptr %r2803, ptr %r4
  %r2805 = load ptr, ptr %r2751
  %r2806 = call i8 @bs_str_eq(ptr %r2805, ptr @.str_3)
  %r2807 = icmp ne i8 %r2806, 0
  store i1 %r2807, ptr %r2804
  br i1 %r2807, label %sc_end_416, label %sc_rhs_415
sc_rhs_415:
  %r2808 = load ptr, ptr %r2751
  %r2809 = call i8 @bs_str_eq(ptr %r2808, ptr @.str_112)
  %r2810 = icmp ne i8 %r2809, 0
  store i1 %r2810, ptr %r2804
  br label %sc_end_416
sc_end_416:
  %r2811 = load i1, ptr %r2804
  store i64 0, ptr %r2812
  br i1 %r2811, label %if_t_417, label %if_e_418
if_t_417:
  %r2813 = load ptr, ptr %r2800
  %r2814 = getelementptr inbounds i8, ptr %r2813, i64 32
  %r2815 = load ptr, ptr %r2814
  call void @bs_inc_rc(ptr %r2815)
  store ptr %r2815, ptr %r2747
  %r2816 = load ptr, ptr %r2800
  %r2817 = getelementptr inbounds i8, ptr %r2816, i64 40
  %r2818 = load ptr, ptr %r2817
  call void @bs_inc_rc(ptr %r2818)
  store ptr %r2818, ptr %r2751
  store i64 0, ptr %r2812
  br label %if_x_419
if_e_418:
  br label %if_x_419
if_x_419:
  %r2819 = load i64, ptr %r2812
  %r2820 = load ptr, ptr %r4
  %r2821 = getelementptr inbounds i8, ptr %r2820, i64 96
  %r2822 = load i1, ptr %r2821
  %r2824 = xor i1 %r2822, true
  store i64 0, ptr %r2825
  br i1 %r2824, label %if_t_420, label %if_e_421
if_t_420:
  %r2826 = load ptr, ptr %r4
  %r2827 = load ptr, ptr %r2800
  %r2828 = getelementptr inbounds i8, ptr %r2827, i64 24
  %r2829 = load ptr, ptr %r2828
  %r2830 = load ptr, ptr %r2800
  %r2831 = getelementptr inbounds i8, ptr %r2830, i64 32
  %r2832 = load ptr, ptr %r2831
  %r2833 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2826, ptr %r2829, ptr %r2832, ptr @.str_37)
  store ptr %r2833, ptr %r2834
  %r2835 = load ptr, ptr %r2834
  %r2836 = getelementptr inbounds i8, ptr %r2835, i64 16
  %r2837 = load ptr, ptr %r2836
  %r2838 = load ptr, ptr %r2834
  %r2839 = getelementptr inbounds i8, ptr %r2838, i64 24
  %r2840 = load ptr, ptr %r2839
  %r2841 = call ptr @bs_str_concat(ptr @.str_107, ptr %r2840)
  %r2842 = call ptr @bs_str_concat(ptr %r2841, ptr @.str_84)
  %r2843 = load ptr, ptr %r2700
  %r2844 = call ptr @bs_str_concat(ptr %r2842, ptr %r2843)
  %r2845 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2837, ptr %r2844)
  store ptr %r2845, ptr %r4
  %r2846 = load ptr, ptr %r4
  %r2847 = load ptr, ptr %r2689
  %r2848 = call ptr @bs_str_concat(ptr @.str_13, ptr %r2847)
  %r2849 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2846, ptr %r2848)
  store ptr %r2849, ptr %r4
  %r2850 = load ptr, ptr %r2834
  call void @bs_dec_rc(ptr %r2850)
  store i64 0, ptr %r2825
  br label %if_x_422
if_e_421:
  br label %if_x_422
if_x_422:
  %r2851 = load i64, ptr %r2825
  %r2852 = load ptr, ptr %r2800
  call void @bs_dec_rc(ptr %r2852)
  store i64 %r2851, ptr %r2796
  br label %if_x_414
if_e_413:
  %r2853 = load ptr, ptr %r4
  %r2854 = load ptr, ptr %r2689
  %r2855 = call ptr @bs_str_concat(ptr @.str_13, ptr %r2854)
  %r2856 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2853, ptr %r2855)
  store ptr %r2856, ptr %r4
  store i64 0, ptr %r2796
  br label %if_x_414
if_x_414:
  %r2857 = load i64, ptr %r2796
  %r2858 = load ptr, ptr %r4
  %r2859 = load ptr, ptr %r2689
  %r2860 = call ptr @bs_str_concat(ptr %r2859, ptr @.str_10)
  %r2861 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2858, ptr %r2860)
  store ptr %r2861, ptr %r4
  %r2862 = load ptr, ptr %r4
  %r2863 = call ptr @bs_record_reuse(ptr %r2862, i64 21)
  %r2864 = getelementptr inbounds i8, ptr %r2863, i64 96
  store i1 false, ptr %r2864
  call void @bs_inc_rc(ptr %r2863)
  store ptr %r2863, ptr %r4
  %r2865 = load ptr, ptr %r4
  %r2866 = getelementptr inbounds i8, ptr %r2865, i64 16
  %r2867 = load i64, ptr %r2866
  %r2868 = add i64 %r2867, 1
  store i64 %r2868, ptr %r2869
  %r2870 = load ptr, ptr %r4
  %r2871 = call ptr @bs_record_reuse(ptr %r2870, i64 21)
  %r2872 = load i64, ptr %r2869
  %r2873 = getelementptr inbounds i8, ptr %r2871, i64 16
  store i64 %r2872, ptr %r2873
  %r2874 = load i64, ptr %r2869
  %r2875 = call ptr @bs_int_to_str(i64 %r2874)
  %r2876 = call ptr @bs_str_concat(ptr @.str_1, ptr %r2875)
  %r2877 = call ptr @bs_str_concat(ptr %r2876, ptr @.str_411)
  %r2878 = load ptr, ptr %r2700
  %r2879 = call ptr @bs_str_concat(ptr %r2877, ptr %r2878)
  %r2880 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2871, ptr %r2879)
  store ptr %r2880, ptr %r4
  %r2881 = load ptr, ptr %r4
  %r2882 = load i64, ptr %r2869
  %r2883 = call ptr @bs_int_to_str(i64 %r2882)
  %r2884 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2883)
  %r2885 = load ptr, ptr %r2747
  %r2886 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2881, ptr %r2884, ptr @.str_37, ptr %r2885)
  store ptr %r2886, ptr %r2887
  %r2888 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2889 = load ptr, ptr %r2887
  %r2890 = getelementptr inbounds i8, ptr %r2889, i64 16
  %r2891 = load ptr, ptr %r2890
  call void @bs_inc_rc(ptr %r2891)
  %r2892 = getelementptr inbounds i8, ptr %r2888, i64 16
  store ptr %r2891, ptr %r2892
  %r2893 = load ptr, ptr %r2887
  %r2894 = getelementptr inbounds i8, ptr %r2893, i64 24
  %r2895 = load ptr, ptr %r2894
  call void @bs_inc_rc(ptr %r2895)
  %r2896 = getelementptr inbounds i8, ptr %r2888, i64 24
  store ptr %r2895, ptr %r2896
  %r2897 = load ptr, ptr %r2747
  call void @bs_inc_rc(ptr %r2897)
  %r2898 = getelementptr inbounds i8, ptr %r2888, i64 32
  store ptr %r2897, ptr %r2898
  %r2899 = load ptr, ptr %r2751
  call void @bs_inc_rc(ptr %r2899)
  %r2900 = getelementptr inbounds i8, ptr %r2888, i64 40
  store ptr %r2899, ptr %r2900
  %r2901 = load ptr, ptr %r2887
  %r2902 = icmp ne ptr %r2901, %r2888
  br i1 %r2902, label %arc_d_423, label %arc_s_424
arc_d_423:
  call void @bs_dec_rc(ptr %r2901)
  br label %arc_s_424
arc_s_424:
  %r2903 = load ptr, ptr %r2751
  %r2904 = icmp ne ptr %r2903, %r2888
  br i1 %r2904, label %arc_d_425, label %arc_s_426
arc_d_425:
  call void @bs_dec_rc(ptr %r2903)
  br label %arc_s_426
arc_s_426:
  %r2905 = load ptr, ptr %r2747
  %r2906 = icmp ne ptr %r2905, %r2888
  br i1 %r2906, label %arc_d_427, label %arc_s_428
arc_d_427:
  call void @bs_dec_rc(ptr %r2905)
  br label %arc_s_428
arc_s_428:
  %r2907 = load ptr, ptr %r2740
  %r2908 = icmp ne ptr %r2907, %r2888
  br i1 %r2908, label %arc_d_429, label %arc_s_430
arc_d_429:
  call void @bs_dec_rc(ptr %r2907)
  br label %arc_s_430
arc_s_430:
  %r2909 = load ptr, ptr %r2656
  %r2910 = icmp ne ptr %r2909, %r2888
  br i1 %r2910, label %arc_d_431, label %arc_s_432
arc_d_431:
  call void @bs_dec_rc(ptr %r2909)
  br label %arc_s_432
arc_s_432:
  %r2911 = load ptr, ptr %r2645
  %r2912 = icmp ne ptr %r2911, %r2888
  br i1 %r2912, label %arc_d_433, label %arc_s_434
arc_d_433:
  call void @bs_dec_rc(ptr %r2911)
  br label %arc_s_434
arc_s_434:
  %r2913 = ptrtoint ptr %r2888 to i64
  store i64 %r2913, ptr %r2641
  br label %if_x_408
if_e_407:
  br label %if_x_408
if_x_408:
  %r2914 = load i64, ptr %r2641
  %r2915 = inttoptr i64 %r2914 to ptr
  %r2916 = ptrtoint ptr %r2915 to i64
  store i64 %r2916, ptr %r6
  br label %m_end_1
m_next_405:
  %r2917 = getelementptr inbounds i8, ptr %r5, i64 16
  %r2918 = load i64, ptr %r2917
  %r2919 = icmp eq i64 %r2918, 29
  br i1 %r2919, label %m_arm_435, label %m_next_436
m_arm_435:
  %r2920 = getelementptr inbounds i8, ptr %r5, i64 24
  %r2921 = load i64, ptr %r2920
  %r2923 = inttoptr i64 %r2921 to ptr
  store ptr %r2923, ptr %r2922
  %r2924 = getelementptr inbounds i8, ptr %r5, i64 32
  %r2925 = load i64, ptr %r2924
  %r2927 = inttoptr i64 %r2925 to ptr
  store ptr %r2927, ptr %r2926
  %r2928 = getelementptr inbounds i8, ptr %r5, i64 40
  %r2929 = load i64, ptr %r2928
  %r2931 = inttoptr i64 %r2929 to ptr
  store ptr %r2931, ptr %r2930
  store i64 0, ptr %r2932
  br i1 true, label %if_t_437, label %if_e_438
if_t_437:
  %r2933 = load ptr, ptr %r4
  %r2934 = load ptr, ptr %r2922
  %r2935 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2933, ptr %r2934)
  store ptr %r2935, ptr %r2936
  %r2937 = load ptr, ptr %r2936
  %r2938 = getelementptr inbounds i8, ptr %r2937, i64 16
  %r2939 = load ptr, ptr %r2938
  %r2940 = getelementptr inbounds i8, ptr %r2939, i64 16
  %r2941 = load i64, ptr %r2940
  %r2942 = add i64 %r2941, 1
  store i64 %r2942, ptr %r2943
  %r2944 = load i64, ptr %r2943
  %r2945 = call ptr @bs_int_to_str(i64 %r2944)
  %r2946 = call ptr @bs_str_concat(ptr @.str_36, ptr %r2945)
  store ptr %r2946, ptr %r2947
  %r2948 = load ptr, ptr %r2936
  %r2949 = getelementptr inbounds i8, ptr %r2948, i64 16
  %r2950 = load ptr, ptr %r2949
  %r2951 = getelementptr inbounds i8, ptr %r2950, i64 24
  %r2952 = load i64, ptr %r2951
  %r2953 = add i64 %r2952, 1
  store i64 %r2953, ptr %r2954
  %r2955 = load i64, ptr %r2954
  %r2956 = call ptr @bs_int_to_str(i64 %r2955)
  %r2957 = call ptr @bs_str_concat(ptr @.str_412, ptr %r2956)
  store ptr %r2957, ptr %r2958
  %r2959 = load ptr, ptr %r2936
  %r2960 = getelementptr inbounds i8, ptr %r2959, i64 16
  %r2961 = load ptr, ptr %r2960
  %r2962 = call ptr @bs_record_reuse(ptr %r2961, i64 21)
  %r2963 = load i64, ptr %r2943
  %r2964 = getelementptr inbounds i8, ptr %r2962, i64 16
  store i64 %r2963, ptr %r2964
  %r2965 = load i64, ptr %r2954
  %r2966 = getelementptr inbounds i8, ptr %r2962, i64 24
  store i64 %r2965, ptr %r2966
  call void @bs_inc_rc(ptr %r2962)
  store ptr %r2962, ptr %r4
  %r2967 = load ptr, ptr %r4
  %r2968 = load ptr, ptr %r2947
  %r2969 = call ptr @bs_str_concat(ptr @.str_70, ptr %r2968)
  %r2970 = call ptr @bs_str_concat(ptr %r2969, ptr @.str_25)
  %r2971 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2967, ptr %r2970)
  store ptr %r2971, ptr %r4
  %r2972 = load ptr, ptr %r4
  %r2973 = load ptr, ptr %r2947
  %r2974 = call ptr @bs_str_concat(ptr @.str_410, ptr %r2973)
  %r2975 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2972, ptr %r2974)
  store ptr %r2975, ptr %r4
  %r2976 = load ptr, ptr %r4
  %r2977 = load ptr, ptr %r2936
  %r2978 = getelementptr inbounds i8, ptr %r2977, i64 24
  %r2979 = load ptr, ptr %r2978
  %r2980 = load ptr, ptr %r2936
  %r2981 = getelementptr inbounds i8, ptr %r2980, i64 32
  %r2982 = load ptr, ptr %r2981
  %r2983 = load ptr, ptr %r2936
  %r2984 = getelementptr inbounds i8, ptr %r2983, i64 40
  %r2985 = load ptr, ptr %r2984
  %r2986 = load ptr, ptr %r2926
  %r2987 = load ptr, ptr %r2930
  %r2988 = load ptr, ptr %r2947
  %r2989 = load ptr, ptr %r2958
  %r2990 = call ptr @bs_fn_core_llvm_ir_bs_emit_match_arms(ptr %r2976, ptr %r2979, ptr %r2982, ptr %r2985, ptr %r2986, ptr %r2987, i64 0, ptr %r2988, ptr %r2989)
  store ptr %r2990, ptr %r2991
  %r2992 = load ptr, ptr %r2991
  %r2993 = getelementptr inbounds i8, ptr %r2992, i64 16
  %r2994 = load ptr, ptr %r2993
  %r2995 = load ptr, ptr %r2958
  %r2996 = call ptr @bs_str_concat(ptr %r2995, ptr @.str_10)
  %r2997 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2994, ptr %r2996)
  store ptr %r2997, ptr %r4
  %r2998 = load ptr, ptr %r4
  %r2999 = call ptr @bs_record_reuse(ptr %r2998, i64 21)
  %r3000 = getelementptr inbounds i8, ptr %r2999, i64 96
  store i1 false, ptr %r3000
  call void @bs_inc_rc(ptr %r2999)
  store ptr %r2999, ptr %r4
  %r3001 = load ptr, ptr %r4
  %r3002 = getelementptr inbounds i8, ptr %r3001, i64 16
  %r3003 = load i64, ptr %r3002
  %r3004 = add i64 %r3003, 1
  store i64 %r3004, ptr %r3005
  %r3006 = load ptr, ptr %r4
  %r3007 = call ptr @bs_record_reuse(ptr %r3006, i64 21)
  %r3008 = load i64, ptr %r3005
  %r3009 = getelementptr inbounds i8, ptr %r3007, i64 16
  store i64 %r3008, ptr %r3009
  %r3010 = load i64, ptr %r3005
  %r3011 = call ptr @bs_int_to_str(i64 %r3010)
  %r3012 = call ptr @bs_str_concat(ptr @.str_1, ptr %r3011)
  %r3013 = call ptr @bs_str_concat(ptr %r3012, ptr @.str_411)
  %r3014 = load ptr, ptr %r2947
  %r3015 = call ptr @bs_str_concat(ptr %r3013, ptr %r3014)
  %r3016 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r3007, ptr %r3015)
  store ptr %r3016, ptr %r4
  %r3017 = load ptr, ptr %r4
  %r3018 = load i64, ptr %r3005
  %r3019 = call ptr @bs_int_to_str(i64 %r3018)
  %r3020 = call ptr @bs_str_concat(ptr @.str_36, ptr %r3019)
  %r3021 = load ptr, ptr %r2991
  %r3022 = getelementptr inbounds i8, ptr %r3021, i64 32
  %r3023 = load ptr, ptr %r3022
  %r3024 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r3017, ptr %r3020, ptr @.str_37, ptr %r3023)
  store ptr %r3024, ptr %r3025
  %r3026 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r3027 = load ptr, ptr %r3025
  %r3028 = getelementptr inbounds i8, ptr %r3027, i64 16
  %r3029 = load ptr, ptr %r3028
  call void @bs_inc_rc(ptr %r3029)
  %r3030 = getelementptr inbounds i8, ptr %r3026, i64 16
  store ptr %r3029, ptr %r3030
  %r3031 = load ptr, ptr %r3025
  %r3032 = getelementptr inbounds i8, ptr %r3031, i64 24
  %r3033 = load ptr, ptr %r3032
  call void @bs_inc_rc(ptr %r3033)
  %r3034 = getelementptr inbounds i8, ptr %r3026, i64 24
  store ptr %r3033, ptr %r3034
  %r3035 = load ptr, ptr %r2991
  %r3036 = getelementptr inbounds i8, ptr %r3035, i64 32
  %r3037 = load ptr, ptr %r3036
  call void @bs_inc_rc(ptr %r3037)
  %r3038 = getelementptr inbounds i8, ptr %r3026, i64 32
  store ptr %r3037, ptr %r3038
  %r3039 = load ptr, ptr %r2991
  %r3040 = getelementptr inbounds i8, ptr %r3039, i64 40
  %r3041 = load ptr, ptr %r3040
  call void @bs_inc_rc(ptr %r3041)
  %r3042 = getelementptr inbounds i8, ptr %r3026, i64 40
  store ptr %r3041, ptr %r3042
  %r3043 = load ptr, ptr %r3025
  %r3044 = icmp ne ptr %r3043, %r3026
  br i1 %r3044, label %arc_d_440, label %arc_s_441
arc_d_440:
  call void @bs_dec_rc(ptr %r3043)
  br label %arc_s_441
arc_s_441:
  %r3045 = load ptr, ptr %r2991
  %r3046 = icmp ne ptr %r3045, %r3026
  br i1 %r3046, label %arc_d_442, label %arc_s_443
arc_d_442:
  call void @bs_dec_rc(ptr %r3045)
  br label %arc_s_443
arc_s_443:
  %r3047 = load ptr, ptr %r2936
  %r3048 = icmp ne ptr %r3047, %r3026
  br i1 %r3048, label %arc_d_444, label %arc_s_445
arc_d_444:
  call void @bs_dec_rc(ptr %r3047)
  br label %arc_s_445
arc_s_445:
  %r3049 = ptrtoint ptr %r3026 to i64
  store i64 %r3049, ptr %r2932
  br label %if_x_439
if_e_438:
  br label %if_x_439
if_x_439:
  %r3050 = load i64, ptr %r2932
  %r3051 = inttoptr i64 %r3050 to ptr
  %r3052 = ptrtoint ptr %r3051 to i64
  store i64 %r3052, ptr %r6
  br label %m_end_1
m_next_436:
  br label %m_end_1
m_end_1:
  %r3053 = load i64, ptr %r6
  %r3054 = inttoptr i64 %r3053 to ptr
  call void @bs_inc_rc(ptr %r3054)
  %r3055 = load ptr, ptr %r4
  %r3056 = icmp ne ptr %r3055, %r3054
  br i1 %r3056, label %arc_d_446, label %arc_s_447
arc_d_446:
  call void @bs_dec_rc(ptr %r3055)
  br label %arc_s_447
arc_s_447:
  ret ptr %r3054
}

define ptr @bs_fn_core_llvm_ir_bs_emit_stmt(ptr %arg_ctx, ptr %arg_st) {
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
  %r34 = alloca i64
  %r43 = alloca ptr
  %r47 = alloca i64
  %r57 = alloca ptr
  %r69 = alloca ptr
  %r76 = alloca i64
  %r80 = alloca ptr
  %r108 = alloca i64
  %r111 = alloca i64
  %r121 = alloca i64
  %r127 = alloca ptr
  %r133 = alloca i1
  %r137 = alloca i64
  %r198 = alloca ptr
  %r202 = alloca ptr
  %r204 = alloca i64
  %r208 = alloca ptr
  %r219 = alloca ptr
  %r224 = alloca ptr
  %r235 = alloca ptr
  %r243 = alloca ptr
  %r255 = alloca ptr
  %r259 = alloca i1
  %r266 = alloca i64
  %r310 = alloca ptr
  %r312 = alloca i64
  %r316 = alloca ptr
  %r332 = alloca ptr
  %r336 = alloca i1
  %r345 = alloca i64
  %r359 = alloca i64
  %r367 = alloca ptr
  %r413 = alloca i64
  %r420 = alloca i64
  %r423 = alloca i64
  %r434 = alloca ptr
  %r457 = alloca i64
  %r464 = alloca i64
  %r467 = alloca i64
  %r478 = alloca ptr
  %r503 = alloca ptr
  %r507 = alloca ptr
  %r509 = alloca i64
  %r514 = alloca i64
  %r519 = alloca i64
  %r524 = alloca i64
  %r528 = alloca ptr
  %r532 = alloca ptr
  %r536 = alloca ptr
  %r552 = alloca ptr
  %r563 = alloca ptr
  %r585 = alloca ptr
  %r589 = alloca ptr
  %r606 = alloca ptr
  %r620 = alloca i64
  %r657 = alloca ptr
  %r661 = alloca ptr
  %r665 = alloca ptr
  %r667 = alloca i64
  %r669 = alloca i64
  %r675 = alloca ptr
  %r679 = alloca ptr
  %r683 = alloca ptr
  %r685 = alloca i64
  %r689 = alloca i64
  %r693 = alloca ptr
  %r704 = alloca ptr
  %r710 = alloca ptr
  %r721 = alloca ptr
  %r728 = alloca i64
  %r735 = alloca i64
  %r742 = alloca i64
  %r749 = alloca i64
  %r756 = alloca i64
  %r760 = alloca ptr
  %r764 = alloca ptr
  %r768 = alloca ptr
  %r772 = alloca ptr
  %r800 = alloca ptr
  %r804 = alloca ptr
  %r808 = alloca ptr
  %r847 = alloca i64
  %r852 = alloca i64
  %r898 = alloca ptr
  %r902 = alloca ptr
  %r919 = alloca ptr
  %r933 = alloca i64
  %r949 = alloca i64
  %r954 = alloca i64
  %r1037 = alloca i64
  %r1044 = alloca ptr
  %r1055 = alloca ptr
  %r1060 = alloca ptr
  %r1063 = alloca ptr
  %r1070 = alloca i64
  %r1077 = alloca i64
  %r1084 = alloca i64
  %r1091 = alloca i64
  %r1098 = alloca i64
  %r1105 = alloca i64
  %r1112 = alloca i64
  %r1119 = alloca i64
  %r1126 = alloca i64
  %r1133 = alloca i64
  %r1140 = alloca i64
  %r1144 = alloca ptr
  %r1148 = alloca ptr
  %r1152 = alloca ptr
  %r1156 = alloca ptr
  %r1237 = alloca ptr
  %r1241 = alloca ptr
  %r1245 = alloca ptr
  %r1286 = alloca i64
  %r1291 = alloca i64
  %r1337 = alloca i64
  %r1342 = alloca i64
  %r1375 = alloca ptr
  %r1394 = alloca ptr
  %r1398 = alloca ptr
  %r1415 = alloca ptr
  %r1429 = alloca i64
  %r1445 = alloca i64
  %r1521 = alloca ptr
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
  %r29 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r27, ptr %r28)
  store ptr %r29, ptr %r30
  %r31 = load ptr, ptr %r20
  %r32 = call i8 @bs_str_eq(ptr %r31, ptr @.str_3)
  %r33 = icmp eq i8 %r32, 0
  store i64 0, ptr %r34
  br i1 %r33, label %if_t_7, label %if_e_8
if_t_7:
  %r35 = load ptr, ptr %r20
  %r36 = ptrtoint ptr %r35 to i64
  store i64 %r36, ptr %r34
  br label %if_x_9
if_e_8:
  %r37 = load ptr, ptr %r30
  %r38 = getelementptr inbounds i8, ptr %r37, i64 40
  %r39 = load ptr, ptr %r38
  %r40 = ptrtoint ptr %r39 to i64
  store i64 %r40, ptr %r34
  br label %if_x_9
if_x_9:
  %r41 = load i64, ptr %r34
  %r42 = inttoptr i64 %r41 to ptr
  store ptr %r42, ptr %r43
  call void @bs_inc_rc(ptr %r42)
  %r44 = load ptr, ptr %r20
  %r45 = call i8 @bs_str_eq(ptr %r44, ptr @.str_3)
  %r46 = icmp eq i8 %r45, 0
  store i64 0, ptr %r47
  br i1 %r46, label %if_t_10, label %if_e_11
if_t_10:
  %r48 = load ptr, ptr %r20
  %r49 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r48)
  %r50 = ptrtoint ptr %r49 to i64
  store i64 %r50, ptr %r47
  br label %if_x_12
if_e_11:
  %r51 = load ptr, ptr %r30
  %r52 = getelementptr inbounds i8, ptr %r51, i64 32
  %r53 = load ptr, ptr %r52
  %r54 = ptrtoint ptr %r53 to i64
  store i64 %r54, ptr %r47
  br label %if_x_12
if_x_12:
  %r55 = load i64, ptr %r47
  %r56 = inttoptr i64 %r55 to ptr
  store ptr %r56, ptr %r57
  call void @bs_inc_rc(ptr %r56)
  %r58 = load ptr, ptr %r30
  %r59 = getelementptr inbounds i8, ptr %r58, i64 16
  %r60 = load ptr, ptr %r59
  %r61 = load ptr, ptr %r30
  %r62 = getelementptr inbounds i8, ptr %r61, i64 24
  %r63 = load ptr, ptr %r62
  %r64 = load ptr, ptr %r30
  %r65 = getelementptr inbounds i8, ptr %r64, i64 32
  %r66 = load ptr, ptr %r65
  %r67 = load ptr, ptr %r57
  %r68 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r60, ptr %r63, ptr %r66, ptr %r67)
  store ptr %r68, ptr %r69
  %r70 = load ptr, ptr %r69
  %r71 = getelementptr inbounds i8, ptr %r70, i64 16
  %r72 = load ptr, ptr %r71
  %r73 = getelementptr inbounds i8, ptr %r72, i64 16
  %r74 = load i64, ptr %r73
  %r75 = add i64 %r74, 1
  store i64 %r75, ptr %r76
  %r77 = load i64, ptr %r76
  %r78 = call ptr @bs_int_to_str(i64 %r77)
  %r79 = call ptr @bs_str_concat(ptr @.str_36, ptr %r78)
  store ptr %r79, ptr %r80
  %r81 = load ptr, ptr %r69
  %r82 = getelementptr inbounds i8, ptr %r81, i64 16
  %r83 = load ptr, ptr %r82
  %r84 = call ptr @bs_record_reuse(ptr %r83, i64 21)
  %r85 = load i64, ptr %r76
  %r86 = getelementptr inbounds i8, ptr %r84, i64 16
  store i64 %r85, ptr %r86
  %r87 = load ptr, ptr %r80
  %r88 = call ptr @bs_str_concat(ptr @.str_70, ptr %r87)
  %r89 = call ptr @bs_str_concat(ptr %r88, ptr @.str_38)
  %r90 = load ptr, ptr %r57
  %r91 = call ptr @bs_str_concat(ptr %r89, ptr %r90)
  %r92 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r84, ptr %r91)
  store ptr %r92, ptr %r4
  %r93 = load ptr, ptr %r4
  %r94 = load ptr, ptr %r57
  %r95 = call ptr @bs_str_concat(ptr @.str_39, ptr %r94)
  %r96 = call ptr @bs_str_concat(ptr %r95, ptr @.str_40)
  %r97 = load ptr, ptr %r69
  %r98 = getelementptr inbounds i8, ptr %r97, i64 24
  %r99 = load ptr, ptr %r98
  %r100 = call ptr @bs_str_concat(ptr %r96, ptr %r99)
  %r101 = call ptr @bs_str_concat(ptr %r100, ptr @.str_84)
  %r102 = load ptr, ptr %r80
  %r103 = call ptr @bs_str_concat(ptr %r101, ptr %r102)
  %r104 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r93, ptr %r103)
  store ptr %r104, ptr %r4
  %r105 = load ptr, ptr %r57
  %r106 = call i8 @bs_str_eq(ptr %r105, ptr @.str_14)
  %r107 = icmp ne i8 %r106, 0
  store i64 0, ptr %r108
  br i1 %r107, label %if_t_13, label %if_e_14
if_t_13:
  %r109 = load ptr, ptr %r24
  %r110 = call i1 @bs_fn_core_llvm_ir_bs_is_borrowed_ast(ptr %r109)
  store i64 0, ptr %r111
  br i1 %r110, label %if_t_16, label %if_e_17
if_t_16:
  %r112 = load ptr, ptr %r4
  %r113 = load ptr, ptr %r69
  %r114 = getelementptr inbounds i8, ptr %r113, i64 24
  %r115 = load ptr, ptr %r114
  %r116 = call ptr @bs_str_concat(ptr @.str_45, ptr %r115)
  %r117 = call ptr @bs_str_concat(ptr %r116, ptr @.str_12)
  %r118 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r112, ptr %r117)
  store ptr %r118, ptr %r4
  store i64 0, ptr %r111
  br label %if_x_18
if_e_17:
  br label %if_x_18
if_x_18:
  %r119 = load i64, ptr %r111
  %r120 = load ptr, ptr %r24
  store i64 0, ptr %r121
  %r122 = getelementptr inbounds i8, ptr %r120, i64 16
  %r123 = load i64, ptr %r122
  %r124 = icmp eq i64 %r123, 13
  br i1 %r124, label %m_arm_20, label %m_next_21
m_arm_20:
  %r125 = getelementptr inbounds i8, ptr %r120, i64 24
  %r126 = load i64, ptr %r125
  %r128 = inttoptr i64 %r126 to ptr
  store ptr %r128, ptr %r127
  %r129 = zext i1 true to i64
  store i64 %r129, ptr %r121
  br label %m_end_19
m_next_21:
  %r130 = zext i1 false to i64
  store i64 %r130, ptr %r121
  br label %m_end_19
m_end_19:
  %r131 = load i64, ptr %r121
  %r132 = icmp ne i64 %r131, 0
  store i1 %r132, ptr %r133
  %r134 = load i1, ptr %r133
  %r136 = xor i1 %r134, true
  store i64 0, ptr %r137
  br i1 %r136, label %if_t_22, label %if_e_23
if_t_22:
  %r138 = load ptr, ptr %r4
  %r139 = call ptr @bs_record_reuse(ptr %r138, i64 21)
  %r140 = load ptr, ptr %r4
  %r141 = getelementptr inbounds i8, ptr %r140, i64 120
  %r142 = load ptr, ptr %r141
  %r143 = load ptr, ptr %r80
  call void @bs_inc_rc(ptr %r143)
  %r144 = ptrtoint ptr %r143 to i64
  %r145 = call ptr @bs_list_push(ptr %r142, i64 %r144)
  call void @bs_inc_rc(ptr %r145)
  %r146 = getelementptr inbounds i8, ptr %r139, i64 120
  store ptr %r145, ptr %r146
  call void @bs_inc_rc(ptr %r139)
  store ptr %r139, ptr %r4
  store i64 0, ptr %r137
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r147 = load i64, ptr %r137
  store i64 %r147, ptr %r108
  br label %if_x_15
if_e_14:
  br label %if_x_15
if_x_15:
  %r148 = load i64, ptr %r108
  %r149 = load ptr, ptr %r4
  %r150 = call ptr @bs_record_reuse(ptr %r149, i64 21)
  %r151 = load ptr, ptr %r4
  %r152 = getelementptr inbounds i8, ptr %r151, i64 64
  %r153 = load ptr, ptr %r152
  %r154 = load ptr, ptr %r16
  %r155 = load ptr, ptr %r80
  call void @bs_inc_rc(ptr %r155)
  %r156 = ptrtoint ptr %r155 to i64
  %r157 = call ptr @bs_map_set(ptr %r153, ptr %r154, i64 %r156)
  call void @bs_inc_rc(ptr %r157)
  %r158 = getelementptr inbounds i8, ptr %r150, i64 64
  store ptr %r157, ptr %r158
  %r159 = load ptr, ptr %r4
  %r160 = getelementptr inbounds i8, ptr %r159, i64 72
  %r161 = load ptr, ptr %r160
  %r162 = load ptr, ptr %r16
  %r163 = load ptr, ptr %r57
  call void @bs_inc_rc(ptr %r163)
  %r164 = ptrtoint ptr %r163 to i64
  %r165 = call ptr @bs_map_set(ptr %r161, ptr %r162, i64 %r164)
  call void @bs_inc_rc(ptr %r165)
  %r166 = getelementptr inbounds i8, ptr %r150, i64 72
  store ptr %r165, ptr %r166
  %r167 = load ptr, ptr %r4
  %r168 = getelementptr inbounds i8, ptr %r167, i64 80
  %r169 = load ptr, ptr %r168
  %r170 = load ptr, ptr %r16
  %r171 = load ptr, ptr %r43
  call void @bs_inc_rc(ptr %r171)
  %r172 = ptrtoint ptr %r171 to i64
  %r173 = call ptr @bs_map_set(ptr %r169, ptr %r170, i64 %r172)
  call void @bs_inc_rc(ptr %r173)
  %r174 = getelementptr inbounds i8, ptr %r150, i64 80
  store ptr %r173, ptr %r174
  call void @bs_inc_rc(ptr %r150)
  store ptr %r150, ptr %r4
  %r175 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r176 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r176)
  %r177 = getelementptr inbounds i8, ptr %r175, i64 16
  store ptr %r176, ptr %r177
  call void @bs_inc_rc(ptr @.str_111)
  %r178 = getelementptr inbounds i8, ptr %r175, i64 24
  store ptr @.str_111, ptr %r178
  call void @bs_inc_rc(ptr @.str_37)
  %r179 = getelementptr inbounds i8, ptr %r175, i64 32
  store ptr @.str_37, ptr %r179
  call void @bs_inc_rc(ptr @.str_112)
  %r180 = getelementptr inbounds i8, ptr %r175, i64 40
  store ptr @.str_112, ptr %r180
  %r181 = load ptr, ptr %r69
  %r182 = icmp ne ptr %r181, %r175
  br i1 %r182, label %arc_d_25, label %arc_s_26
arc_d_25:
  call void @bs_dec_rc(ptr %r181)
  br label %arc_s_26
arc_s_26:
  %r183 = load ptr, ptr %r57
  %r184 = icmp ne ptr %r183, %r175
  br i1 %r184, label %arc_d_27, label %arc_s_28
arc_d_27:
  call void @bs_dec_rc(ptr %r183)
  br label %arc_s_28
arc_s_28:
  %r185 = load ptr, ptr %r43
  %r186 = icmp ne ptr %r185, %r175
  br i1 %r186, label %arc_d_29, label %arc_s_30
arc_d_29:
  call void @bs_dec_rc(ptr %r185)
  br label %arc_s_30
arc_s_30:
  %r187 = load ptr, ptr %r30
  %r188 = icmp ne ptr %r187, %r175
  br i1 %r188, label %arc_d_31, label %arc_s_32
arc_d_31:
  call void @bs_dec_rc(ptr %r187)
  br label %arc_s_32
arc_s_32:
  %r189 = ptrtoint ptr %r175 to i64
  store i64 %r189, ptr %r26
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r190 = load i64, ptr %r26
  %r191 = inttoptr i64 %r190 to ptr
  %r192 = ptrtoint ptr %r191 to i64
  store i64 %r192, ptr %r6
  br label %m_end_1
m_next_3:
  %r193 = getelementptr inbounds i8, ptr %r5, i64 16
  %r194 = load i64, ptr %r193
  %r195 = icmp eq i64 %r194, 31
  br i1 %r195, label %m_arm_33, label %m_next_34
m_arm_33:
  %r196 = getelementptr inbounds i8, ptr %r5, i64 24
  %r197 = load i64, ptr %r196
  %r199 = inttoptr i64 %r197 to ptr
  store ptr %r199, ptr %r198
  %r200 = getelementptr inbounds i8, ptr %r5, i64 32
  %r201 = load i64, ptr %r200
  %r203 = inttoptr i64 %r201 to ptr
  store ptr %r203, ptr %r202
  store i64 0, ptr %r204
  br i1 true, label %if_t_35, label %if_e_36
if_t_35:
  %r205 = load ptr, ptr %r4
  %r206 = load ptr, ptr %r202
  %r207 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r205, ptr %r206)
  store ptr %r207, ptr %r208
  %r209 = load ptr, ptr %r208
  %r210 = getelementptr inbounds i8, ptr %r209, i64 16
  %r211 = load ptr, ptr %r210
  %r212 = getelementptr inbounds i8, ptr %r211, i64 64
  %r213 = load ptr, ptr %r212
  %r214 = load ptr, ptr %r198
  %r215 = call ptr @bs_map_get(ptr %r213, ptr %r214)
  %r216 = getelementptr inbounds i8, ptr %r215, i64 16
  %r217 = load i64, ptr %r216
  %r218 = icmp eq i64 %r217, 0
  br i1 %r218, label %coal_fb_38, label %coal_ok_39
coal_fb_38:
  store ptr @.str_3, ptr %r219
  br label %coal_end_40
coal_ok_39:
  %r220 = getelementptr inbounds i8, ptr %r215, i64 24
  %r221 = load i64, ptr %r220
  %r222 = inttoptr i64 %r221 to ptr
  store ptr %r222, ptr %r219
  br label %coal_end_40
coal_end_40:
  %r223 = load ptr, ptr %r219
  store ptr %r223, ptr %r224
  call void @bs_inc_rc(ptr %r223)
  %r225 = load ptr, ptr %r208
  %r226 = getelementptr inbounds i8, ptr %r225, i64 16
  %r227 = load ptr, ptr %r226
  %r228 = getelementptr inbounds i8, ptr %r227, i64 72
  %r229 = load ptr, ptr %r228
  %r230 = load ptr, ptr %r198
  %r231 = call ptr @bs_map_get(ptr %r229, ptr %r230)
  %r232 = getelementptr inbounds i8, ptr %r231, i64 16
  %r233 = load i64, ptr %r232
  %r234 = icmp eq i64 %r233, 0
  br i1 %r234, label %coal_fb_41, label %coal_ok_42
coal_fb_41:
  %r236 = load ptr, ptr %r208
  %r237 = getelementptr inbounds i8, ptr %r236, i64 32
  %r238 = load ptr, ptr %r237
  store ptr %r238, ptr %r235
  br label %coal_end_43
coal_ok_42:
  %r239 = getelementptr inbounds i8, ptr %r231, i64 24
  %r240 = load i64, ptr %r239
  %r241 = inttoptr i64 %r240 to ptr
  store ptr %r241, ptr %r235
  br label %coal_end_43
coal_end_43:
  %r242 = load ptr, ptr %r235
  store ptr %r242, ptr %r243
  call void @bs_inc_rc(ptr %r242)
  %r244 = load ptr, ptr %r208
  %r245 = getelementptr inbounds i8, ptr %r244, i64 16
  %r246 = load ptr, ptr %r245
  %r247 = load ptr, ptr %r208
  %r248 = getelementptr inbounds i8, ptr %r247, i64 24
  %r249 = load ptr, ptr %r248
  %r250 = load ptr, ptr %r208
  %r251 = getelementptr inbounds i8, ptr %r250, i64 32
  %r252 = load ptr, ptr %r251
  %r253 = load ptr, ptr %r243
  %r254 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r246, ptr %r249, ptr %r252, ptr %r253)
  store ptr %r254, ptr %r255
  %r256 = load ptr, ptr %r255
  %r257 = getelementptr inbounds i8, ptr %r256, i64 16
  %r258 = load ptr, ptr %r257
  call void @bs_inc_rc(ptr %r258)
  store ptr %r258, ptr %r4
  %r260 = load ptr, ptr %r243
  %r261 = call i8 @bs_str_eq(ptr %r260, ptr @.str_14)
  %r262 = icmp ne i8 %r261, 0
  store i1 %r262, ptr %r259
  br i1 %r262, label %sc_rhs_44, label %sc_end_45
sc_rhs_44:
  %r263 = load ptr, ptr %r202
  %r264 = call i1 @bs_fn_core_llvm_ir_bs_is_borrowed_ast(ptr %r263)
  store i1 %r264, ptr %r259
  br label %sc_end_45
sc_end_45:
  %r265 = load i1, ptr %r259
  store i64 0, ptr %r266
  br i1 %r265, label %if_t_46, label %if_e_47
if_t_46:
  %r267 = load ptr, ptr %r4
  %r268 = load ptr, ptr %r255
  %r269 = getelementptr inbounds i8, ptr %r268, i64 24
  %r270 = load ptr, ptr %r269
  %r271 = call ptr @bs_str_concat(ptr @.str_45, ptr %r270)
  %r272 = call ptr @bs_str_concat(ptr %r271, ptr @.str_12)
  %r273 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r267, ptr %r272)
  store ptr %r273, ptr %r4
  store i64 0, ptr %r266
  br label %if_x_48
if_e_47:
  br label %if_x_48
if_x_48:
  %r274 = load i64, ptr %r266
  %r275 = load ptr, ptr %r4
  %r276 = load ptr, ptr %r243
  %r277 = call ptr @bs_str_concat(ptr @.str_39, ptr %r276)
  %r278 = call ptr @bs_str_concat(ptr %r277, ptr @.str_40)
  %r279 = load ptr, ptr %r255
  %r280 = getelementptr inbounds i8, ptr %r279, i64 24
  %r281 = load ptr, ptr %r280
  %r282 = call ptr @bs_str_concat(ptr %r278, ptr %r281)
  %r283 = call ptr @bs_str_concat(ptr %r282, ptr @.str_84)
  %r284 = load ptr, ptr %r224
  %r285 = call ptr @bs_str_concat(ptr %r283, ptr %r284)
  %r286 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r275, ptr %r285)
  store ptr %r286, ptr %r4
  %r287 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r288 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r288)
  %r289 = getelementptr inbounds i8, ptr %r287, i64 16
  store ptr %r288, ptr %r289
  call void @bs_inc_rc(ptr @.str_111)
  %r290 = getelementptr inbounds i8, ptr %r287, i64 24
  store ptr @.str_111, ptr %r290
  call void @bs_inc_rc(ptr @.str_37)
  %r291 = getelementptr inbounds i8, ptr %r287, i64 32
  store ptr @.str_37, ptr %r291
  call void @bs_inc_rc(ptr @.str_112)
  %r292 = getelementptr inbounds i8, ptr %r287, i64 40
  store ptr @.str_112, ptr %r292
  %r293 = load ptr, ptr %r255
  %r294 = icmp ne ptr %r293, %r287
  br i1 %r294, label %arc_d_49, label %arc_s_50
arc_d_49:
  call void @bs_dec_rc(ptr %r293)
  br label %arc_s_50
arc_s_50:
  %r295 = load ptr, ptr %r243
  %r296 = icmp ne ptr %r295, %r287
  br i1 %r296, label %arc_d_51, label %arc_s_52
arc_d_51:
  call void @bs_dec_rc(ptr %r295)
  br label %arc_s_52
arc_s_52:
  %r297 = load ptr, ptr %r224
  %r298 = icmp ne ptr %r297, %r287
  br i1 %r298, label %arc_d_53, label %arc_s_54
arc_d_53:
  call void @bs_dec_rc(ptr %r297)
  br label %arc_s_54
arc_s_54:
  %r299 = load ptr, ptr %r208
  %r300 = icmp ne ptr %r299, %r287
  br i1 %r300, label %arc_d_55, label %arc_s_56
arc_d_55:
  call void @bs_dec_rc(ptr %r299)
  br label %arc_s_56
arc_s_56:
  %r301 = ptrtoint ptr %r287 to i64
  store i64 %r301, ptr %r204
  br label %if_x_37
if_e_36:
  br label %if_x_37
if_x_37:
  %r302 = load i64, ptr %r204
  %r303 = inttoptr i64 %r302 to ptr
  %r304 = ptrtoint ptr %r303 to i64
  store i64 %r304, ptr %r6
  br label %m_end_1
m_next_34:
  %r305 = getelementptr inbounds i8, ptr %r5, i64 16
  %r306 = load i64, ptr %r305
  %r307 = icmp eq i64 %r306, 32
  br i1 %r307, label %m_arm_57, label %m_next_58
m_arm_57:
  %r308 = getelementptr inbounds i8, ptr %r5, i64 24
  %r309 = load i64, ptr %r308
  %r311 = inttoptr i64 %r309 to ptr
  store ptr %r311, ptr %r310
  store i64 0, ptr %r312
  br i1 true, label %if_t_59, label %if_e_60
if_t_59:
  %r313 = load ptr, ptr %r4
  %r314 = load ptr, ptr %r310
  %r315 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r313, ptr %r314)
  store ptr %r315, ptr %r316
  %r317 = load ptr, ptr %r316
  %r318 = getelementptr inbounds i8, ptr %r317, i64 16
  %r319 = load ptr, ptr %r318
  %r320 = load ptr, ptr %r316
  %r321 = getelementptr inbounds i8, ptr %r320, i64 24
  %r322 = load ptr, ptr %r321
  %r323 = load ptr, ptr %r316
  %r324 = getelementptr inbounds i8, ptr %r323, i64 32
  %r325 = load ptr, ptr %r324
  %r326 = load ptr, ptr %r316
  %r327 = getelementptr inbounds i8, ptr %r326, i64 16
  %r328 = load ptr, ptr %r327
  %r329 = getelementptr inbounds i8, ptr %r328, i64 88
  %r330 = load ptr, ptr %r329
  %r331 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r319, ptr %r322, ptr %r325, ptr %r330)
  store ptr %r331, ptr %r332
  %r333 = load ptr, ptr %r332
  %r334 = getelementptr inbounds i8, ptr %r333, i64 16
  %r335 = load ptr, ptr %r334
  call void @bs_inc_rc(ptr %r335)
  store ptr %r335, ptr %r4
  %r337 = load ptr, ptr %r4
  %r338 = getelementptr inbounds i8, ptr %r337, i64 88
  %r339 = load ptr, ptr %r338
  %r340 = call i8 @bs_str_eq(ptr %r339, ptr @.str_14)
  %r341 = icmp ne i8 %r340, 0
  store i1 %r341, ptr %r336
  br i1 %r341, label %sc_rhs_62, label %sc_end_63
sc_rhs_62:
  %r342 = load ptr, ptr %r310
  %r343 = call i1 @bs_fn_core_llvm_ir_bs_is_borrowed_ast(ptr %r342)
  store i1 %r343, ptr %r336
  br label %sc_end_63
sc_end_63:
  %r344 = load i1, ptr %r336
  store i64 0, ptr %r345
  br i1 %r344, label %if_t_64, label %if_e_65
if_t_64:
  %r346 = load ptr, ptr %r4
  %r347 = load ptr, ptr %r332
  %r348 = getelementptr inbounds i8, ptr %r347, i64 24
  %r349 = load ptr, ptr %r348
  %r350 = call ptr @bs_str_concat(ptr @.str_45, ptr %r349)
  %r351 = call ptr @bs_str_concat(ptr %r350, ptr @.str_12)
  %r352 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r346, ptr %r351)
  store ptr %r352, ptr %r4
  store i64 0, ptr %r345
  br label %if_x_66
if_e_65:
  br label %if_x_66
if_x_66:
  %r353 = load i64, ptr %r345
  %r354 = load ptr, ptr %r4
  %r355 = getelementptr inbounds i8, ptr %r354, i64 88
  %r356 = load ptr, ptr %r355
  %r357 = call i8 @bs_str_eq(ptr %r356, ptr @.str_14)
  %r358 = icmp ne i8 %r357, 0
  store i64 0, ptr %r359
  br i1 %r358, label %if_t_67, label %if_e_68
if_t_67:
  %r360 = load ptr, ptr %r332
  %r361 = getelementptr inbounds i8, ptr %r360, i64 24
  %r362 = load ptr, ptr %r361
  %r363 = ptrtoint ptr %r362 to i64
  store i64 %r363, ptr %r359
  br label %if_x_69
if_e_68:
  %r364 = ptrtoint ptr @.str_3 to i64
  store i64 %r364, ptr %r359
  br label %if_x_69
if_x_69:
  %r365 = load i64, ptr %r359
  %r366 = inttoptr i64 %r365 to ptr
  store ptr %r366, ptr %r367
  call void @bs_inc_rc(ptr %r366)
  %r368 = load ptr, ptr %r4
  %r369 = load ptr, ptr %r367
  %r370 = call ptr @bs_fn_core_llvm_ir_bs_emit_drops_from(ptr %r368, i64 0, ptr %r369)
  store ptr %r370, ptr %r4
  %r371 = load ptr, ptr %r4
  %r372 = load ptr, ptr %r4
  %r373 = getelementptr inbounds i8, ptr %r372, i64 88
  %r374 = load ptr, ptr %r373
  %r375 = call ptr @bs_str_concat(ptr @.str_406, ptr %r374)
  %r376 = call ptr @bs_str_concat(ptr %r375, ptr @.str_40)
  %r377 = load ptr, ptr %r332
  %r378 = getelementptr inbounds i8, ptr %r377, i64 24
  %r379 = load ptr, ptr %r378
  %r380 = call ptr @bs_str_concat(ptr %r376, ptr %r379)
  %r381 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r371, ptr %r380)
  store ptr %r381, ptr %r4
  %r382 = load ptr, ptr %r4
  %r383 = call ptr @bs_record_reuse(ptr %r382, i64 21)
  %r384 = getelementptr inbounds i8, ptr %r383, i64 96
  store i1 true, ptr %r384
  call void @bs_inc_rc(ptr %r383)
  store ptr %r383, ptr %r4
  %r385 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r386 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r386)
  %r387 = getelementptr inbounds i8, ptr %r385, i64 16
  store ptr %r386, ptr %r387
  %r388 = load ptr, ptr %r332
  %r389 = getelementptr inbounds i8, ptr %r388, i64 24
  %r390 = load ptr, ptr %r389
  call void @bs_inc_rc(ptr %r390)
  %r391 = getelementptr inbounds i8, ptr %r385, i64 24
  store ptr %r390, ptr %r391
  %r392 = load ptr, ptr %r4
  %r393 = getelementptr inbounds i8, ptr %r392, i64 88
  %r394 = load ptr, ptr %r393
  call void @bs_inc_rc(ptr %r394)
  %r395 = getelementptr inbounds i8, ptr %r385, i64 32
  store ptr %r394, ptr %r395
  %r396 = load ptr, ptr %r316
  %r397 = getelementptr inbounds i8, ptr %r396, i64 40
  %r398 = load ptr, ptr %r397
  call void @bs_inc_rc(ptr %r398)
  %r399 = getelementptr inbounds i8, ptr %r385, i64 40
  store ptr %r398, ptr %r399
  %r400 = load ptr, ptr %r367
  %r401 = icmp ne ptr %r400, %r385
  br i1 %r401, label %arc_d_70, label %arc_s_71
arc_d_70:
  call void @bs_dec_rc(ptr %r400)
  br label %arc_s_71
arc_s_71:
  %r402 = load ptr, ptr %r332
  %r403 = icmp ne ptr %r402, %r385
  br i1 %r403, label %arc_d_72, label %arc_s_73
arc_d_72:
  call void @bs_dec_rc(ptr %r402)
  br label %arc_s_73
arc_s_73:
  %r404 = load ptr, ptr %r316
  %r405 = icmp ne ptr %r404, %r385
  br i1 %r405, label %arc_d_74, label %arc_s_75
arc_d_74:
  call void @bs_dec_rc(ptr %r404)
  br label %arc_s_75
arc_s_75:
  %r406 = ptrtoint ptr %r385 to i64
  store i64 %r406, ptr %r312
  br label %if_x_61
if_e_60:
  br label %if_x_61
if_x_61:
  %r407 = load i64, ptr %r312
  %r408 = inttoptr i64 %r407 to ptr
  %r409 = ptrtoint ptr %r408 to i64
  store i64 %r409, ptr %r6
  br label %m_end_1
m_next_58:
  %r410 = getelementptr inbounds i8, ptr %r5, i64 16
  %r411 = load i64, ptr %r410
  %r412 = icmp eq i64 %r411, 35
  br i1 %r412, label %m_arm_76, label %m_next_77
m_arm_76:
  store i64 0, ptr %r413
  br i1 true, label %if_t_78, label %if_e_79
if_t_78:
  %r414 = load ptr, ptr %r4
  %r415 = getelementptr inbounds i8, ptr %r414, i64 112
  %r416 = load ptr, ptr %r415
  %r417 = getelementptr inbounds i8, ptr %r416, i64 12
  %r418 = load i32, ptr %r417
  %r419 = zext i32 %r418 to i64
  store i64 %r419, ptr %r420
  %r421 = load i64, ptr %r420
  %r422 = icmp sgt i64 %r421, 0
  store i64 0, ptr %r423
  br i1 %r422, label %if_t_81, label %if_e_82
if_t_81:
  %r424 = load ptr, ptr %r4
  %r425 = getelementptr inbounds i8, ptr %r424, i64 112
  %r426 = load ptr, ptr %r425
  %r427 = load i64, ptr %r420
  %r428 = sub i64 %r427, 1
  %r429 = getelementptr inbounds i8, ptr %r426, i64 24
  %r430 = load ptr, ptr %r429
  %r431 = getelementptr inbounds i64, ptr %r430, i64 %r428
  %r432 = load i64, ptr %r431
  %r433 = inttoptr i64 %r432 to ptr
  store ptr %r433, ptr %r434
  call void @bs_inc_rc(ptr %r433)
  %r435 = load ptr, ptr %r4
  %r436 = load ptr, ptr %r434
  %r437 = call ptr @bs_str_concat(ptr @.str_13, ptr %r436)
  %r438 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r435, ptr %r437)
  store ptr %r438, ptr %r4
  %r439 = load ptr, ptr %r4
  %r440 = call ptr @bs_record_reuse(ptr %r439, i64 21)
  %r441 = getelementptr inbounds i8, ptr %r440, i64 96
  store i1 true, ptr %r441
  call void @bs_inc_rc(ptr %r440)
  store ptr %r440, ptr %r4
  %r442 = load ptr, ptr %r434
  call void @bs_dec_rc(ptr %r442)
  store i64 0, ptr %r423
  br label %if_x_83
if_e_82:
  br label %if_x_83
if_x_83:
  %r443 = load i64, ptr %r423
  %r444 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r445 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r445)
  %r446 = getelementptr inbounds i8, ptr %r444, i64 16
  store ptr %r445, ptr %r446
  call void @bs_inc_rc(ptr @.str_111)
  %r447 = getelementptr inbounds i8, ptr %r444, i64 24
  store ptr @.str_111, ptr %r447
  call void @bs_inc_rc(ptr @.str_37)
  %r448 = getelementptr inbounds i8, ptr %r444, i64 32
  store ptr @.str_37, ptr %r448
  call void @bs_inc_rc(ptr @.str_112)
  %r449 = getelementptr inbounds i8, ptr %r444, i64 40
  store ptr @.str_112, ptr %r449
  %r450 = ptrtoint ptr %r444 to i64
  store i64 %r450, ptr %r413
  br label %if_x_80
if_e_79:
  br label %if_x_80
if_x_80:
  %r451 = load i64, ptr %r413
  %r452 = inttoptr i64 %r451 to ptr
  %r453 = ptrtoint ptr %r452 to i64
  store i64 %r453, ptr %r6
  br label %m_end_1
m_next_77:
  %r454 = getelementptr inbounds i8, ptr %r5, i64 16
  %r455 = load i64, ptr %r454
  %r456 = icmp eq i64 %r455, 36
  br i1 %r456, label %m_arm_84, label %m_next_85
m_arm_84:
  store i64 0, ptr %r457
  br i1 true, label %if_t_86, label %if_e_87
if_t_86:
  %r458 = load ptr, ptr %r4
  %r459 = getelementptr inbounds i8, ptr %r458, i64 104
  %r460 = load ptr, ptr %r459
  %r461 = getelementptr inbounds i8, ptr %r460, i64 12
  %r462 = load i32, ptr %r461
  %r463 = zext i32 %r462 to i64
  store i64 %r463, ptr %r464
  %r465 = load i64, ptr %r464
  %r466 = icmp sgt i64 %r465, 0
  store i64 0, ptr %r467
  br i1 %r466, label %if_t_89, label %if_e_90
if_t_89:
  %r468 = load ptr, ptr %r4
  %r469 = getelementptr inbounds i8, ptr %r468, i64 104
  %r470 = load ptr, ptr %r469
  %r471 = load i64, ptr %r464
  %r472 = sub i64 %r471, 1
  %r473 = getelementptr inbounds i8, ptr %r470, i64 24
  %r474 = load ptr, ptr %r473
  %r475 = getelementptr inbounds i64, ptr %r474, i64 %r472
  %r476 = load i64, ptr %r475
  %r477 = inttoptr i64 %r476 to ptr
  store ptr %r477, ptr %r478
  call void @bs_inc_rc(ptr %r477)
  %r479 = load ptr, ptr %r4
  %r480 = load ptr, ptr %r478
  %r481 = call ptr @bs_str_concat(ptr @.str_13, ptr %r480)
  %r482 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r479, ptr %r481)
  store ptr %r482, ptr %r4
  %r483 = load ptr, ptr %r4
  %r484 = call ptr @bs_record_reuse(ptr %r483, i64 21)
  %r485 = getelementptr inbounds i8, ptr %r484, i64 96
  store i1 true, ptr %r485
  call void @bs_inc_rc(ptr %r484)
  store ptr %r484, ptr %r4
  %r486 = load ptr, ptr %r478
  call void @bs_dec_rc(ptr %r486)
  store i64 0, ptr %r467
  br label %if_x_91
if_e_90:
  br label %if_x_91
if_x_91:
  %r487 = load i64, ptr %r467
  %r488 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r489 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r489)
  %r490 = getelementptr inbounds i8, ptr %r488, i64 16
  store ptr %r489, ptr %r490
  call void @bs_inc_rc(ptr @.str_111)
  %r491 = getelementptr inbounds i8, ptr %r488, i64 24
  store ptr @.str_111, ptr %r491
  call void @bs_inc_rc(ptr @.str_37)
  %r492 = getelementptr inbounds i8, ptr %r488, i64 32
  store ptr @.str_37, ptr %r492
  call void @bs_inc_rc(ptr @.str_112)
  %r493 = getelementptr inbounds i8, ptr %r488, i64 40
  store ptr @.str_112, ptr %r493
  %r494 = ptrtoint ptr %r488 to i64
  store i64 %r494, ptr %r457
  br label %if_x_88
if_e_87:
  br label %if_x_88
if_x_88:
  %r495 = load i64, ptr %r457
  %r496 = inttoptr i64 %r495 to ptr
  %r497 = ptrtoint ptr %r496 to i64
  store i64 %r497, ptr %r6
  br label %m_end_1
m_next_85:
  %r498 = getelementptr inbounds i8, ptr %r5, i64 16
  %r499 = load i64, ptr %r498
  %r500 = icmp eq i64 %r499, 33
  br i1 %r500, label %m_arm_92, label %m_next_93
m_arm_92:
  %r501 = getelementptr inbounds i8, ptr %r5, i64 24
  %r502 = load i64, ptr %r501
  %r504 = inttoptr i64 %r502 to ptr
  store ptr %r504, ptr %r503
  %r505 = getelementptr inbounds i8, ptr %r5, i64 32
  %r506 = load i64, ptr %r505
  %r508 = inttoptr i64 %r506 to ptr
  store ptr %r508, ptr %r507
  store i64 0, ptr %r509
  br i1 true, label %if_t_94, label %if_e_95
if_t_94:
  %r510 = load ptr, ptr %r4
  %r511 = getelementptr inbounds i8, ptr %r510, i64 24
  %r512 = load i64, ptr %r511
  %r513 = add i64 %r512, 1
  store i64 %r513, ptr %r514
  %r515 = load ptr, ptr %r4
  %r516 = getelementptr inbounds i8, ptr %r515, i64 24
  %r517 = load i64, ptr %r516
  %r518 = add i64 %r517, 2
  store i64 %r518, ptr %r519
  %r520 = load ptr, ptr %r4
  %r521 = getelementptr inbounds i8, ptr %r520, i64 24
  %r522 = load i64, ptr %r521
  %r523 = add i64 %r522, 3
  store i64 %r523, ptr %r524
  %r525 = load i64, ptr %r514
  %r526 = call ptr @bs_int_to_str(i64 %r525)
  %r527 = call ptr @bs_str_concat(ptr @.str_413, ptr %r526)
  store ptr %r527, ptr %r528
  %r529 = load i64, ptr %r519
  %r530 = call ptr @bs_int_to_str(i64 %r529)
  %r531 = call ptr @bs_str_concat(ptr @.str_414, ptr %r530)
  store ptr %r531, ptr %r532
  %r533 = load i64, ptr %r524
  %r534 = call ptr @bs_int_to_str(i64 %r533)
  %r535 = call ptr @bs_str_concat(ptr @.str_415, ptr %r534)
  store ptr %r535, ptr %r536
  %r537 = load ptr, ptr %r4
  %r538 = call ptr @bs_record_reuse(ptr %r537, i64 21)
  %r539 = load i64, ptr %r524
  %r540 = getelementptr inbounds i8, ptr %r538, i64 24
  store i64 %r539, ptr %r540
  call void @bs_inc_rc(ptr %r538)
  store ptr %r538, ptr %r4
  %r541 = load ptr, ptr %r4
  %r542 = load ptr, ptr %r528
  %r543 = call ptr @bs_str_concat(ptr @.str_13, ptr %r542)
  %r544 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r541, ptr %r543)
  store ptr %r544, ptr %r4
  %r545 = load ptr, ptr %r4
  %r546 = load ptr, ptr %r528
  %r547 = call ptr @bs_str_concat(ptr %r546, ptr @.str_10)
  %r548 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r545, ptr %r547)
  store ptr %r548, ptr %r4
  %r549 = load ptr, ptr %r4
  %r550 = load ptr, ptr %r503
  %r551 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r549, ptr %r550)
  store ptr %r551, ptr %r552
  %r553 = load ptr, ptr %r552
  %r554 = getelementptr inbounds i8, ptr %r553, i64 16
  %r555 = load ptr, ptr %r554
  %r556 = load ptr, ptr %r552
  %r557 = getelementptr inbounds i8, ptr %r556, i64 24
  %r558 = load ptr, ptr %r557
  %r559 = load ptr, ptr %r552
  %r560 = getelementptr inbounds i8, ptr %r559, i64 32
  %r561 = load ptr, ptr %r560
  %r562 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r555, ptr %r558, ptr %r561, ptr @.str_48)
  store ptr %r562, ptr %r563
  %r564 = load ptr, ptr %r563
  %r565 = getelementptr inbounds i8, ptr %r564, i64 16
  %r566 = load ptr, ptr %r565
  %r567 = load ptr, ptr %r563
  %r568 = getelementptr inbounds i8, ptr %r567, i64 24
  %r569 = load ptr, ptr %r568
  %r570 = call ptr @bs_str_concat(ptr @.str_51, ptr %r569)
  %r571 = call ptr @bs_str_concat(ptr %r570, ptr @.str_9)
  %r572 = load ptr, ptr %r532
  %r573 = call ptr @bs_str_concat(ptr %r571, ptr %r572)
  %r574 = call ptr @bs_str_concat(ptr %r573, ptr @.str_9)
  %r575 = load ptr, ptr %r536
  %r576 = call ptr @bs_str_concat(ptr %r574, ptr %r575)
  %r577 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r566, ptr %r576)
  store ptr %r577, ptr %r4
  %r578 = load ptr, ptr %r4
  %r579 = load ptr, ptr %r532
  %r580 = call ptr @bs_str_concat(ptr %r579, ptr @.str_10)
  %r581 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r578, ptr %r580)
  store ptr %r581, ptr %r4
  %r582 = load ptr, ptr %r4
  %r583 = getelementptr inbounds i8, ptr %r582, i64 104
  %r584 = load ptr, ptr %r583
  store ptr %r584, ptr %r585
  call void @bs_inc_rc(ptr %r584)
  %r586 = load ptr, ptr %r4
  %r587 = getelementptr inbounds i8, ptr %r586, i64 112
  %r588 = load ptr, ptr %r587
  store ptr %r588, ptr %r589
  call void @bs_inc_rc(ptr %r588)
  %r590 = load ptr, ptr %r4
  %r591 = call ptr @bs_record_reuse(ptr %r590, i64 21)
  %r592 = load ptr, ptr %r585
  %r593 = load ptr, ptr %r528
  call void @bs_inc_rc(ptr %r593)
  %r594 = ptrtoint ptr %r593 to i64
  %r595 = call ptr @bs_list_push(ptr %r592, i64 %r594)
  call void @bs_inc_rc(ptr %r595)
  %r596 = getelementptr inbounds i8, ptr %r591, i64 104
  store ptr %r595, ptr %r596
  %r597 = load ptr, ptr %r589
  %r598 = load ptr, ptr %r536
  call void @bs_inc_rc(ptr %r598)
  %r599 = ptrtoint ptr %r598 to i64
  %r600 = call ptr @bs_list_push(ptr %r597, i64 %r599)
  call void @bs_inc_rc(ptr %r600)
  %r601 = getelementptr inbounds i8, ptr %r591, i64 112
  store ptr %r600, ptr %r601
  %r602 = getelementptr inbounds i8, ptr %r591, i64 96
  store i1 false, ptr %r602
  call void @bs_inc_rc(ptr %r591)
  store ptr %r591, ptr %r4
  %r603 = load ptr, ptr %r4
  %r604 = load ptr, ptr %r507
  %r605 = call ptr @bs_fn_core_llvm_ir_bs_emit_block(ptr %r603, ptr %r604)
  store ptr %r605, ptr %r606
  %r607 = load ptr, ptr %r606
  %r608 = getelementptr inbounds i8, ptr %r607, i64 16
  %r609 = load ptr, ptr %r608
  %r610 = call ptr @bs_record_reuse(ptr %r609, i64 21)
  %r611 = load ptr, ptr %r585
  call void @bs_inc_rc(ptr %r611)
  %r612 = getelementptr inbounds i8, ptr %r610, i64 104
  store ptr %r611, ptr %r612
  %r613 = load ptr, ptr %r589
  call void @bs_inc_rc(ptr %r613)
  %r614 = getelementptr inbounds i8, ptr %r610, i64 112
  store ptr %r613, ptr %r614
  call void @bs_inc_rc(ptr %r610)
  store ptr %r610, ptr %r4
  %r615 = load ptr, ptr %r4
  %r616 = getelementptr inbounds i8, ptr %r615, i64 96
  %r617 = load i1, ptr %r616
  %r619 = xor i1 %r617, true
  store i64 0, ptr %r620
  br i1 %r619, label %if_t_97, label %if_e_98
if_t_97:
  %r621 = load ptr, ptr %r4
  %r622 = load ptr, ptr %r528
  %r623 = call ptr @bs_str_concat(ptr @.str_13, ptr %r622)
  %r624 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r621, ptr %r623)
  store ptr %r624, ptr %r4
  store i64 0, ptr %r620
  br label %if_x_99
if_e_98:
  br label %if_x_99
if_x_99:
  %r625 = load i64, ptr %r620
  %r626 = load ptr, ptr %r4
  %r627 = call ptr @bs_record_reuse(ptr %r626, i64 21)
  %r628 = getelementptr inbounds i8, ptr %r627, i64 96
  store i1 false, ptr %r628
  %r629 = load ptr, ptr %r536
  %r630 = call ptr @bs_str_concat(ptr %r629, ptr @.str_10)
  %r631 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r627, ptr %r630)
  store ptr %r631, ptr %r4
  %r632 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r633 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r633)
  %r634 = getelementptr inbounds i8, ptr %r632, i64 16
  store ptr %r633, ptr %r634
  call void @bs_inc_rc(ptr @.str_111)
  %r635 = getelementptr inbounds i8, ptr %r632, i64 24
  store ptr @.str_111, ptr %r635
  call void @bs_inc_rc(ptr @.str_37)
  %r636 = getelementptr inbounds i8, ptr %r632, i64 32
  store ptr @.str_37, ptr %r636
  call void @bs_inc_rc(ptr @.str_112)
  %r637 = getelementptr inbounds i8, ptr %r632, i64 40
  store ptr @.str_112, ptr %r637
  %r638 = load ptr, ptr %r606
  %r639 = icmp ne ptr %r638, %r632
  br i1 %r639, label %arc_d_100, label %arc_s_101
arc_d_100:
  call void @bs_dec_rc(ptr %r638)
  br label %arc_s_101
arc_s_101:
  %r640 = load ptr, ptr %r589
  %r641 = icmp ne ptr %r640, %r632
  br i1 %r641, label %arc_d_102, label %arc_s_103
arc_d_102:
  call void @bs_dec_rc(ptr %r640)
  br label %arc_s_103
arc_s_103:
  %r642 = load ptr, ptr %r585
  %r643 = icmp ne ptr %r642, %r632
  br i1 %r643, label %arc_d_104, label %arc_s_105
arc_d_104:
  call void @bs_dec_rc(ptr %r642)
  br label %arc_s_105
arc_s_105:
  %r644 = load ptr, ptr %r563
  %r645 = icmp ne ptr %r644, %r632
  br i1 %r645, label %arc_d_106, label %arc_s_107
arc_d_106:
  call void @bs_dec_rc(ptr %r644)
  br label %arc_s_107
arc_s_107:
  %r646 = load ptr, ptr %r552
  %r647 = icmp ne ptr %r646, %r632
  br i1 %r647, label %arc_d_108, label %arc_s_109
arc_d_108:
  call void @bs_dec_rc(ptr %r646)
  br label %arc_s_109
arc_s_109:
  %r648 = ptrtoint ptr %r632 to i64
  store i64 %r648, ptr %r509
  br label %if_x_96
if_e_95:
  br label %if_x_96
if_x_96:
  %r649 = load i64, ptr %r509
  %r650 = inttoptr i64 %r649 to ptr
  %r651 = ptrtoint ptr %r650 to i64
  store i64 %r651, ptr %r6
  br label %m_end_1
m_next_93:
  %r652 = getelementptr inbounds i8, ptr %r5, i64 16
  %r653 = load i64, ptr %r652
  %r654 = icmp eq i64 %r653, 34
  br i1 %r654, label %m_arm_110, label %m_next_111
m_arm_110:
  %r655 = getelementptr inbounds i8, ptr %r5, i64 24
  %r656 = load i64, ptr %r655
  %r658 = inttoptr i64 %r656 to ptr
  store ptr %r658, ptr %r657
  %r659 = getelementptr inbounds i8, ptr %r5, i64 32
  %r660 = load i64, ptr %r659
  %r662 = inttoptr i64 %r660 to ptr
  store ptr %r662, ptr %r661
  %r663 = getelementptr inbounds i8, ptr %r5, i64 40
  %r664 = load i64, ptr %r663
  %r666 = inttoptr i64 %r664 to ptr
  store ptr %r666, ptr %r665
  store i64 0, ptr %r667
  br i1 true, label %if_t_112, label %if_e_113
if_t_112:
  %r668 = load ptr, ptr %r661
  store i64 0, ptr %r669
  %r670 = getelementptr inbounds i8, ptr %r668, i64 16
  %r671 = load i64, ptr %r670
  %r672 = icmp eq i64 %r671, 17
  br i1 %r672, label %m_arm_116, label %m_next_117
m_arm_116:
  %r673 = getelementptr inbounds i8, ptr %r668, i64 24
  %r674 = load i64, ptr %r673
  %r676 = inttoptr i64 %r674 to ptr
  store ptr %r676, ptr %r675
  %r677 = getelementptr inbounds i8, ptr %r668, i64 32
  %r678 = load i64, ptr %r677
  %r680 = inttoptr i64 %r678 to ptr
  store ptr %r680, ptr %r679
  %r681 = getelementptr inbounds i8, ptr %r668, i64 40
  %r682 = load i64, ptr %r681
  %r684 = inttoptr i64 %r682 to ptr
  store ptr %r684, ptr %r683
  store i64 0, ptr %r685
  br i1 true, label %if_t_118, label %if_e_119
if_t_118:
  %r686 = load ptr, ptr %r675
  %r687 = call i8 @bs_str_eq(ptr %r686, ptr @.str_416)
  %r688 = icmp ne i8 %r687, 0
  store i64 0, ptr %r689
  br i1 %r688, label %if_t_121, label %if_e_122
if_t_121:
  %r690 = load ptr, ptr %r4
  %r691 = load ptr, ptr %r679
  %r692 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r690, ptr %r691)
  store ptr %r692, ptr %r693
  %r694 = load ptr, ptr %r693
  %r695 = getelementptr inbounds i8, ptr %r694, i64 16
  %r696 = load ptr, ptr %r695
  %r697 = load ptr, ptr %r693
  %r698 = getelementptr inbounds i8, ptr %r697, i64 24
  %r699 = load ptr, ptr %r698
  %r700 = load ptr, ptr %r693
  %r701 = getelementptr inbounds i8, ptr %r700, i64 32
  %r702 = load ptr, ptr %r701
  %r703 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r696, ptr %r699, ptr %r702, ptr @.str_37)
  store ptr %r703, ptr %r704
  %r705 = load ptr, ptr %r704
  %r706 = getelementptr inbounds i8, ptr %r705, i64 16
  %r707 = load ptr, ptr %r706
  %r708 = load ptr, ptr %r683
  %r709 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r707, ptr %r708)
  store ptr %r709, ptr %r710
  %r711 = load ptr, ptr %r710
  %r712 = getelementptr inbounds i8, ptr %r711, i64 16
  %r713 = load ptr, ptr %r712
  %r714 = load ptr, ptr %r710
  %r715 = getelementptr inbounds i8, ptr %r714, i64 24
  %r716 = load ptr, ptr %r715
  %r717 = load ptr, ptr %r710
  %r718 = getelementptr inbounds i8, ptr %r717, i64 32
  %r719 = load ptr, ptr %r718
  %r720 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r713, ptr %r716, ptr %r719, ptr @.str_37)
  store ptr %r720, ptr %r721
  %r722 = load ptr, ptr %r721
  %r723 = getelementptr inbounds i8, ptr %r722, i64 16
  %r724 = load ptr, ptr %r723
  %r725 = getelementptr inbounds i8, ptr %r724, i64 16
  %r726 = load i64, ptr %r725
  %r727 = add i64 %r726, 1
  store i64 %r727, ptr %r728
  %r729 = load ptr, ptr %r721
  %r730 = getelementptr inbounds i8, ptr %r729, i64 16
  %r731 = load ptr, ptr %r730
  %r732 = getelementptr inbounds i8, ptr %r731, i64 24
  %r733 = load i64, ptr %r732
  %r734 = add i64 %r733, 1
  store i64 %r734, ptr %r735
  %r736 = load ptr, ptr %r721
  %r737 = getelementptr inbounds i8, ptr %r736, i64 16
  %r738 = load ptr, ptr %r737
  %r739 = getelementptr inbounds i8, ptr %r738, i64 24
  %r740 = load i64, ptr %r739
  %r741 = add i64 %r740, 2
  store i64 %r741, ptr %r742
  %r743 = load ptr, ptr %r721
  %r744 = getelementptr inbounds i8, ptr %r743, i64 16
  %r745 = load ptr, ptr %r744
  %r746 = getelementptr inbounds i8, ptr %r745, i64 24
  %r747 = load i64, ptr %r746
  %r748 = add i64 %r747, 3
  store i64 %r748, ptr %r749
  %r750 = load ptr, ptr %r721
  %r751 = getelementptr inbounds i8, ptr %r750, i64 16
  %r752 = load ptr, ptr %r751
  %r753 = getelementptr inbounds i8, ptr %r752, i64 24
  %r754 = load i64, ptr %r753
  %r755 = add i64 %r754, 4
  store i64 %r755, ptr %r756
  %r757 = load i64, ptr %r735
  %r758 = call ptr @bs_int_to_str(i64 %r757)
  %r759 = call ptr @bs_str_concat(ptr @.str_417, ptr %r758)
  store ptr %r759, ptr %r760
  %r761 = load i64, ptr %r742
  %r762 = call ptr @bs_int_to_str(i64 %r761)
  %r763 = call ptr @bs_str_concat(ptr @.str_418, ptr %r762)
  store ptr %r763, ptr %r764
  %r765 = load i64, ptr %r749
  %r766 = call ptr @bs_int_to_str(i64 %r765)
  %r767 = call ptr @bs_str_concat(ptr @.str_419, ptr %r766)
  store ptr %r767, ptr %r768
  %r769 = load i64, ptr %r756
  %r770 = call ptr @bs_int_to_str(i64 %r769)
  %r771 = call ptr @bs_str_concat(ptr @.str_420, ptr %r770)
  store ptr %r771, ptr %r772
  %r773 = load ptr, ptr %r721
  %r774 = getelementptr inbounds i8, ptr %r773, i64 16
  %r775 = load ptr, ptr %r774
  %r776 = call ptr @bs_record_reuse(ptr %r775, i64 21)
  %r777 = load i64, ptr %r728
  %r778 = getelementptr inbounds i8, ptr %r776, i64 16
  store i64 %r777, ptr %r778
  %r779 = load i64, ptr %r756
  %r780 = getelementptr inbounds i8, ptr %r776, i64 24
  store i64 %r779, ptr %r780
  call void @bs_inc_rc(ptr %r776)
  store ptr %r776, ptr %r4
  %r781 = load ptr, ptr %r4
  %r782 = load i64, ptr %r728
  %r783 = call ptr @bs_int_to_str(i64 %r782)
  %r784 = call ptr @bs_str_concat(ptr @.str_1, ptr %r783)
  %r785 = call ptr @bs_str_concat(ptr %r784, ptr @.str_25)
  %r786 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r781, ptr %r785)
  store ptr %r786, ptr %r4
  %r787 = load ptr, ptr %r4
  %r788 = load ptr, ptr %r704
  %r789 = getelementptr inbounds i8, ptr %r788, i64 24
  %r790 = load ptr, ptr %r789
  %r791 = call ptr @bs_str_concat(ptr @.str_107, ptr %r790)
  %r792 = call ptr @bs_str_concat(ptr %r791, ptr @.str_30)
  %r793 = load i64, ptr %r728
  %r794 = call ptr @bs_int_to_str(i64 %r793)
  %r795 = call ptr @bs_str_concat(ptr %r792, ptr %r794)
  %r796 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r787, ptr %r795)
  store ptr %r796, ptr %r4
  %r797 = load ptr, ptr %r4
  %r798 = getelementptr inbounds i8, ptr %r797, i64 64
  %r799 = load ptr, ptr %r798
  store ptr %r799, ptr %r800
  call void @bs_inc_rc(ptr %r799)
  %r801 = load ptr, ptr %r4
  %r802 = getelementptr inbounds i8, ptr %r801, i64 72
  %r803 = load ptr, ptr %r802
  store ptr %r803, ptr %r804
  call void @bs_inc_rc(ptr %r803)
  %r805 = load ptr, ptr %r4
  %r806 = getelementptr inbounds i8, ptr %r805, i64 80
  %r807 = load ptr, ptr %r806
  store ptr %r807, ptr %r808
  call void @bs_inc_rc(ptr %r807)
  %r809 = load ptr, ptr %r4
  %r810 = call ptr @bs_record_reuse(ptr %r809, i64 21)
  %r811 = load ptr, ptr %r4
  %r812 = getelementptr inbounds i8, ptr %r811, i64 64
  %r813 = load ptr, ptr %r812
  %r814 = load ptr, ptr %r657
  %r815 = load i64, ptr %r728
  %r816 = call ptr @bs_int_to_str(i64 %r815)
  %r817 = call ptr @bs_str_concat(ptr @.str_36, ptr %r816)
  call void @bs_inc_rc(ptr %r817)
  %r818 = ptrtoint ptr %r817 to i64
  %r819 = call ptr @bs_map_set(ptr %r813, ptr %r814, i64 %r818)
  call void @bs_inc_rc(ptr %r819)
  %r820 = getelementptr inbounds i8, ptr %r810, i64 64
  store ptr %r819, ptr %r820
  %r821 = load ptr, ptr %r4
  %r822 = getelementptr inbounds i8, ptr %r821, i64 72
  %r823 = load ptr, ptr %r822
  %r824 = load ptr, ptr %r657
  call void @bs_inc_rc(ptr @.str_37)
  %r825 = ptrtoint ptr @.str_37 to i64
  %r826 = call ptr @bs_map_set(ptr %r823, ptr %r824, i64 %r825)
  call void @bs_inc_rc(ptr %r826)
  %r827 = getelementptr inbounds i8, ptr %r810, i64 72
  store ptr %r826, ptr %r827
  %r828 = load ptr, ptr %r4
  %r829 = getelementptr inbounds i8, ptr %r828, i64 80
  %r830 = load ptr, ptr %r829
  %r831 = load ptr, ptr %r657
  call void @bs_inc_rc(ptr @.str_57)
  %r832 = ptrtoint ptr @.str_57 to i64
  %r833 = call ptr @bs_map_set(ptr %r830, ptr %r831, i64 %r832)
  call void @bs_inc_rc(ptr %r833)
  %r834 = getelementptr inbounds i8, ptr %r810, i64 80
  store ptr %r833, ptr %r834
  call void @bs_inc_rc(ptr %r810)
  store ptr %r810, ptr %r4
  %r835 = load ptr, ptr %r4
  %r836 = load ptr, ptr %r760
  %r837 = call ptr @bs_str_concat(ptr @.str_13, ptr %r836)
  %r838 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r835, ptr %r837)
  store ptr %r838, ptr %r4
  %r839 = load ptr, ptr %r4
  %r840 = load ptr, ptr %r760
  %r841 = call ptr @bs_str_concat(ptr %r840, ptr @.str_10)
  %r842 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r839, ptr %r841)
  store ptr %r842, ptr %r4
  %r843 = load ptr, ptr %r4
  %r844 = getelementptr inbounds i8, ptr %r843, i64 16
  %r845 = load i64, ptr %r844
  %r846 = add i64 %r845, 1
  store i64 %r846, ptr %r847
  %r848 = load ptr, ptr %r4
  %r849 = getelementptr inbounds i8, ptr %r848, i64 16
  %r850 = load i64, ptr %r849
  %r851 = add i64 %r850, 2
  store i64 %r851, ptr %r852
  %r853 = load ptr, ptr %r4
  %r854 = call ptr @bs_record_reuse(ptr %r853, i64 21)
  %r855 = load i64, ptr %r852
  %r856 = getelementptr inbounds i8, ptr %r854, i64 16
  store i64 %r855, ptr %r856
  call void @bs_inc_rc(ptr %r854)
  store ptr %r854, ptr %r4
  %r857 = load ptr, ptr %r4
  %r858 = load i64, ptr %r847
  %r859 = call ptr @bs_int_to_str(i64 %r858)
  %r860 = call ptr @bs_str_concat(ptr @.str_1, ptr %r859)
  %r861 = call ptr @bs_str_concat(ptr %r860, ptr @.str_31)
  %r862 = load i64, ptr %r728
  %r863 = call ptr @bs_int_to_str(i64 %r862)
  %r864 = call ptr @bs_str_concat(ptr %r861, ptr %r863)
  %r865 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r857, ptr %r864)
  store ptr %r865, ptr %r4
  %r866 = load ptr, ptr %r4
  %r867 = load i64, ptr %r852
  %r868 = call ptr @bs_int_to_str(i64 %r867)
  %r869 = call ptr @bs_str_concat(ptr @.str_1, ptr %r868)
  %r870 = call ptr @bs_str_concat(ptr %r869, ptr @.str_32)
  %r871 = load i64, ptr %r847
  %r872 = call ptr @bs_int_to_str(i64 %r871)
  %r873 = call ptr @bs_str_concat(ptr %r870, ptr %r872)
  %r874 = call ptr @bs_str_concat(ptr %r873, ptr @.str_7)
  %r875 = load ptr, ptr %r721
  %r876 = getelementptr inbounds i8, ptr %r875, i64 24
  %r877 = load ptr, ptr %r876
  %r878 = call ptr @bs_str_concat(ptr %r874, ptr %r877)
  %r879 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r866, ptr %r878)
  store ptr %r879, ptr %r4
  %r880 = load ptr, ptr %r4
  %r881 = load i64, ptr %r852
  %r882 = call ptr @bs_int_to_str(i64 %r881)
  %r883 = call ptr @bs_str_concat(ptr @.str_8, ptr %r882)
  %r884 = call ptr @bs_str_concat(ptr %r883, ptr @.str_9)
  %r885 = load ptr, ptr %r764
  %r886 = call ptr @bs_str_concat(ptr %r884, ptr %r885)
  %r887 = call ptr @bs_str_concat(ptr %r886, ptr @.str_9)
  %r888 = load ptr, ptr %r772
  %r889 = call ptr @bs_str_concat(ptr %r887, ptr %r888)
  %r890 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r880, ptr %r889)
  store ptr %r890, ptr %r4
  %r891 = load ptr, ptr %r4
  %r892 = load ptr, ptr %r764
  %r893 = call ptr @bs_str_concat(ptr %r892, ptr @.str_10)
  %r894 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r891, ptr %r893)
  store ptr %r894, ptr %r4
  %r895 = load ptr, ptr %r4
  %r896 = getelementptr inbounds i8, ptr %r895, i64 104
  %r897 = load ptr, ptr %r896
  store ptr %r897, ptr %r898
  call void @bs_inc_rc(ptr %r897)
  %r899 = load ptr, ptr %r4
  %r900 = getelementptr inbounds i8, ptr %r899, i64 112
  %r901 = load ptr, ptr %r900
  store ptr %r901, ptr %r902
  call void @bs_inc_rc(ptr %r901)
  %r903 = load ptr, ptr %r4
  %r904 = call ptr @bs_record_reuse(ptr %r903, i64 21)
  %r905 = load ptr, ptr %r898
  %r906 = load ptr, ptr %r768
  call void @bs_inc_rc(ptr %r906)
  %r907 = ptrtoint ptr %r906 to i64
  %r908 = call ptr @bs_list_push(ptr %r905, i64 %r907)
  call void @bs_inc_rc(ptr %r908)
  %r909 = getelementptr inbounds i8, ptr %r904, i64 104
  store ptr %r908, ptr %r909
  %r910 = load ptr, ptr %r902
  %r911 = load ptr, ptr %r772
  call void @bs_inc_rc(ptr %r911)
  %r912 = ptrtoint ptr %r911 to i64
  %r913 = call ptr @bs_list_push(ptr %r910, i64 %r912)
  call void @bs_inc_rc(ptr %r913)
  %r914 = getelementptr inbounds i8, ptr %r904, i64 112
  store ptr %r913, ptr %r914
  %r915 = getelementptr inbounds i8, ptr %r904, i64 96
  store i1 false, ptr %r915
  call void @bs_inc_rc(ptr %r904)
  store ptr %r904, ptr %r4
  %r916 = load ptr, ptr %r4
  %r917 = load ptr, ptr %r665
  %r918 = call ptr @bs_fn_core_llvm_ir_bs_emit_block(ptr %r916, ptr %r917)
  store ptr %r918, ptr %r919
  %r920 = load ptr, ptr %r919
  %r921 = getelementptr inbounds i8, ptr %r920, i64 16
  %r922 = load ptr, ptr %r921
  %r923 = call ptr @bs_record_reuse(ptr %r922, i64 21)
  %r924 = load ptr, ptr %r898
  call void @bs_inc_rc(ptr %r924)
  %r925 = getelementptr inbounds i8, ptr %r923, i64 104
  store ptr %r924, ptr %r925
  %r926 = load ptr, ptr %r902
  call void @bs_inc_rc(ptr %r926)
  %r927 = getelementptr inbounds i8, ptr %r923, i64 112
  store ptr %r926, ptr %r927
  call void @bs_inc_rc(ptr %r923)
  store ptr %r923, ptr %r4
  %r928 = load ptr, ptr %r4
  %r929 = getelementptr inbounds i8, ptr %r928, i64 96
  %r930 = load i1, ptr %r929
  %r932 = xor i1 %r930, true
  store i64 0, ptr %r933
  br i1 %r932, label %if_t_124, label %if_e_125
if_t_124:
  %r934 = load ptr, ptr %r4
  %r935 = load ptr, ptr %r768
  %r936 = call ptr @bs_str_concat(ptr @.str_13, ptr %r935)
  %r937 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r934, ptr %r936)
  store ptr %r937, ptr %r4
  store i64 0, ptr %r933
  br label %if_x_126
if_e_125:
  br label %if_x_126
if_x_126:
  %r938 = load i64, ptr %r933
  %r939 = load ptr, ptr %r4
  %r940 = call ptr @bs_record_reuse(ptr %r939, i64 21)
  %r941 = getelementptr inbounds i8, ptr %r940, i64 96
  store i1 false, ptr %r941
  %r942 = load ptr, ptr %r768
  %r943 = call ptr @bs_str_concat(ptr %r942, ptr @.str_10)
  %r944 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r940, ptr %r943)
  store ptr %r944, ptr %r4
  %r945 = load ptr, ptr %r4
  %r946 = getelementptr inbounds i8, ptr %r945, i64 16
  %r947 = load i64, ptr %r946
  %r948 = add i64 %r947, 1
  store i64 %r948, ptr %r949
  %r950 = load ptr, ptr %r4
  %r951 = getelementptr inbounds i8, ptr %r950, i64 16
  %r952 = load i64, ptr %r951
  %r953 = add i64 %r952, 2
  store i64 %r953, ptr %r954
  %r955 = load ptr, ptr %r4
  %r956 = call ptr @bs_record_reuse(ptr %r955, i64 21)
  %r957 = load i64, ptr %r954
  %r958 = getelementptr inbounds i8, ptr %r956, i64 16
  store i64 %r957, ptr %r958
  call void @bs_inc_rc(ptr %r956)
  store ptr %r956, ptr %r4
  %r959 = load ptr, ptr %r4
  %r960 = load i64, ptr %r949
  %r961 = call ptr @bs_int_to_str(i64 %r960)
  %r962 = call ptr @bs_str_concat(ptr @.str_1, ptr %r961)
  %r963 = call ptr @bs_str_concat(ptr %r962, ptr @.str_31)
  %r964 = load i64, ptr %r728
  %r965 = call ptr @bs_int_to_str(i64 %r964)
  %r966 = call ptr @bs_str_concat(ptr %r963, ptr %r965)
  %r967 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r959, ptr %r966)
  store ptr %r967, ptr %r4
  %r968 = load ptr, ptr %r4
  %r969 = load i64, ptr %r954
  %r970 = call ptr @bs_int_to_str(i64 %r969)
  %r971 = call ptr @bs_str_concat(ptr @.str_1, ptr %r970)
  %r972 = call ptr @bs_str_concat(ptr %r971, ptr @.str_52)
  %r973 = load i64, ptr %r949
  %r974 = call ptr @bs_int_to_str(i64 %r973)
  %r975 = call ptr @bs_str_concat(ptr %r972, ptr %r974)
  %r976 = call ptr @bs_str_concat(ptr %r975, ptr @.str_53)
  %r977 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r968, ptr %r976)
  store ptr %r977, ptr %r4
  %r978 = load ptr, ptr %r4
  %r979 = load i64, ptr %r954
  %r980 = call ptr @bs_int_to_str(i64 %r979)
  %r981 = call ptr @bs_str_concat(ptr @.str_54, ptr %r980)
  %r982 = call ptr @bs_str_concat(ptr %r981, ptr @.str_30)
  %r983 = load i64, ptr %r728
  %r984 = call ptr @bs_int_to_str(i64 %r983)
  %r985 = call ptr @bs_str_concat(ptr %r982, ptr %r984)
  %r986 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r978, ptr %r985)
  store ptr %r986, ptr %r4
  %r987 = load ptr, ptr %r4
  %r988 = load ptr, ptr %r760
  %r989 = call ptr @bs_str_concat(ptr @.str_13, ptr %r988)
  %r990 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r987, ptr %r989)
  store ptr %r990, ptr %r4
  %r991 = load ptr, ptr %r4
  %r992 = load ptr, ptr %r772
  %r993 = call ptr @bs_str_concat(ptr %r992, ptr @.str_10)
  %r994 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r991, ptr %r993)
  store ptr %r994, ptr %r4
  %r995 = load ptr, ptr %r4
  %r996 = call ptr @bs_record_reuse(ptr %r995, i64 21)
  %r997 = load ptr, ptr %r800
  call void @bs_inc_rc(ptr %r997)
  %r998 = getelementptr inbounds i8, ptr %r996, i64 64
  store ptr %r997, ptr %r998
  %r999 = load ptr, ptr %r804
  call void @bs_inc_rc(ptr %r999)
  %r1000 = getelementptr inbounds i8, ptr %r996, i64 72
  store ptr %r999, ptr %r1000
  %r1001 = load ptr, ptr %r808
  call void @bs_inc_rc(ptr %r1001)
  %r1002 = getelementptr inbounds i8, ptr %r996, i64 80
  store ptr %r1001, ptr %r1002
  call void @bs_inc_rc(ptr %r996)
  store ptr %r996, ptr %r4
  %r1003 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1004 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1004)
  %r1005 = getelementptr inbounds i8, ptr %r1003, i64 16
  store ptr %r1004, ptr %r1005
  call void @bs_inc_rc(ptr @.str_111)
  %r1006 = getelementptr inbounds i8, ptr %r1003, i64 24
  store ptr @.str_111, ptr %r1006
  call void @bs_inc_rc(ptr @.str_37)
  %r1007 = getelementptr inbounds i8, ptr %r1003, i64 32
  store ptr @.str_37, ptr %r1007
  call void @bs_inc_rc(ptr @.str_112)
  %r1008 = getelementptr inbounds i8, ptr %r1003, i64 40
  store ptr @.str_112, ptr %r1008
  %r1009 = load ptr, ptr %r919
  %r1010 = icmp ne ptr %r1009, %r1003
  br i1 %r1010, label %arc_d_127, label %arc_s_128
arc_d_127:
  call void @bs_dec_rc(ptr %r1009)
  br label %arc_s_128
arc_s_128:
  %r1011 = load ptr, ptr %r902
  %r1012 = icmp ne ptr %r1011, %r1003
  br i1 %r1012, label %arc_d_129, label %arc_s_130
arc_d_129:
  call void @bs_dec_rc(ptr %r1011)
  br label %arc_s_130
arc_s_130:
  %r1013 = load ptr, ptr %r898
  %r1014 = icmp ne ptr %r1013, %r1003
  br i1 %r1014, label %arc_d_131, label %arc_s_132
arc_d_131:
  call void @bs_dec_rc(ptr %r1013)
  br label %arc_s_132
arc_s_132:
  %r1015 = load ptr, ptr %r808
  %r1016 = icmp ne ptr %r1015, %r1003
  br i1 %r1016, label %arc_d_133, label %arc_s_134
arc_d_133:
  call void @bs_dec_rc(ptr %r1015)
  br label %arc_s_134
arc_s_134:
  %r1017 = load ptr, ptr %r804
  %r1018 = icmp ne ptr %r1017, %r1003
  br i1 %r1018, label %arc_d_135, label %arc_s_136
arc_d_135:
  call void @bs_dec_rc(ptr %r1017)
  br label %arc_s_136
arc_s_136:
  %r1019 = load ptr, ptr %r800
  %r1020 = icmp ne ptr %r1019, %r1003
  br i1 %r1020, label %arc_d_137, label %arc_s_138
arc_d_137:
  call void @bs_dec_rc(ptr %r1019)
  br label %arc_s_138
arc_s_138:
  %r1021 = load ptr, ptr %r721
  %r1022 = icmp ne ptr %r1021, %r1003
  br i1 %r1022, label %arc_d_139, label %arc_s_140
arc_d_139:
  call void @bs_dec_rc(ptr %r1021)
  br label %arc_s_140
arc_s_140:
  %r1023 = load ptr, ptr %r710
  %r1024 = icmp ne ptr %r1023, %r1003
  br i1 %r1024, label %arc_d_141, label %arc_s_142
arc_d_141:
  call void @bs_dec_rc(ptr %r1023)
  br label %arc_s_142
arc_s_142:
  %r1025 = load ptr, ptr %r704
  %r1026 = icmp ne ptr %r1025, %r1003
  br i1 %r1026, label %arc_d_143, label %arc_s_144
arc_d_143:
  call void @bs_dec_rc(ptr %r1025)
  br label %arc_s_144
arc_s_144:
  %r1027 = load ptr, ptr %r693
  %r1028 = icmp ne ptr %r1027, %r1003
  br i1 %r1028, label %arc_d_145, label %arc_s_146
arc_d_145:
  call void @bs_dec_rc(ptr %r1027)
  br label %arc_s_146
arc_s_146:
  %r1029 = load ptr, ptr %r4
  %r1030 = icmp ne ptr %r1029, %r1003
  br i1 %r1030, label %arc_d_147, label %arc_s_148
arc_d_147:
  call void @bs_dec_rc(ptr %r1029)
  br label %arc_s_148
arc_s_148:
  ret ptr %r1003
if_e_122:
  br label %if_x_123
if_x_123:
  %r1031 = load i64, ptr %r689
  %r1032 = inttoptr i64 %r1031 to ptr
  %r1033 = ptrtoint ptr %r1032 to i64
  store i64 %r1033, ptr %r685
  br label %if_x_120
if_e_119:
  br label %if_x_120
if_x_120:
  %r1034 = load i64, ptr %r685
  %r1035 = inttoptr i64 %r1034 to ptr
  %r1036 = ptrtoint ptr %r1035 to i64
  store i64 %r1036, ptr %r669
  br label %m_end_115
m_next_117:
  store i64 0, ptr %r1037
  br i1 true, label %if_t_149, label %if_e_150
if_t_149:
  store i64 0, ptr %r1037
  br label %if_x_151
if_e_150:
  br label %if_x_151
if_x_151:
  %r1038 = load i64, ptr %r1037
  store i64 %r1038, ptr %r669
  br label %m_end_115
m_end_115:
  %r1039 = load i64, ptr %r669
  %r1040 = inttoptr i64 %r1039 to ptr
  %r1041 = load ptr, ptr %r4
  %r1042 = load ptr, ptr %r661
  %r1043 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1041, ptr %r1042)
  store ptr %r1043, ptr %r1044
  %r1045 = load ptr, ptr %r1044
  %r1046 = getelementptr inbounds i8, ptr %r1045, i64 16
  %r1047 = load ptr, ptr %r1046
  %r1048 = load ptr, ptr %r1044
  %r1049 = getelementptr inbounds i8, ptr %r1048, i64 24
  %r1050 = load ptr, ptr %r1049
  %r1051 = load ptr, ptr %r1044
  %r1052 = getelementptr inbounds i8, ptr %r1051, i64 32
  %r1053 = load ptr, ptr %r1052
  %r1054 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1047, ptr %r1050, ptr %r1053, ptr @.str_14)
  store ptr %r1054, ptr %r1055
  %r1056 = load ptr, ptr %r1044
  %r1057 = getelementptr inbounds i8, ptr %r1056, i64 40
  %r1058 = load ptr, ptr %r1057
  %r1059 = call ptr @bs_fn_core_llvm_ir_bs_list_elem_ty(ptr %r1058)
  store ptr %r1059, ptr %r1060
  %r1061 = load ptr, ptr %r1060
  %r1062 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r1061)
  store ptr %r1062, ptr %r1063
  %r1064 = load ptr, ptr %r1055
  %r1065 = getelementptr inbounds i8, ptr %r1064, i64 16
  %r1066 = load ptr, ptr %r1065
  %r1067 = getelementptr inbounds i8, ptr %r1066, i64 16
  %r1068 = load i64, ptr %r1067
  %r1069 = add i64 %r1068, 1
  store i64 %r1069, ptr %r1070
  %r1071 = load ptr, ptr %r1055
  %r1072 = getelementptr inbounds i8, ptr %r1071, i64 16
  %r1073 = load ptr, ptr %r1072
  %r1074 = getelementptr inbounds i8, ptr %r1073, i64 16
  %r1075 = load i64, ptr %r1074
  %r1076 = add i64 %r1075, 2
  store i64 %r1076, ptr %r1077
  %r1078 = load ptr, ptr %r1055
  %r1079 = getelementptr inbounds i8, ptr %r1078, i64 16
  %r1080 = load ptr, ptr %r1079
  %r1081 = getelementptr inbounds i8, ptr %r1080, i64 16
  %r1082 = load i64, ptr %r1081
  %r1083 = add i64 %r1082, 3
  store i64 %r1083, ptr %r1084
  %r1085 = load ptr, ptr %r1055
  %r1086 = getelementptr inbounds i8, ptr %r1085, i64 16
  %r1087 = load ptr, ptr %r1086
  %r1088 = getelementptr inbounds i8, ptr %r1087, i64 16
  %r1089 = load i64, ptr %r1088
  %r1090 = add i64 %r1089, 4
  store i64 %r1090, ptr %r1091
  %r1092 = load ptr, ptr %r1055
  %r1093 = getelementptr inbounds i8, ptr %r1092, i64 16
  %r1094 = load ptr, ptr %r1093
  %r1095 = getelementptr inbounds i8, ptr %r1094, i64 16
  %r1096 = load i64, ptr %r1095
  %r1097 = add i64 %r1096, 5
  store i64 %r1097, ptr %r1098
  %r1099 = load ptr, ptr %r1055
  %r1100 = getelementptr inbounds i8, ptr %r1099, i64 16
  %r1101 = load ptr, ptr %r1100
  %r1102 = getelementptr inbounds i8, ptr %r1101, i64 16
  %r1103 = load i64, ptr %r1102
  %r1104 = add i64 %r1103, 6
  store i64 %r1104, ptr %r1105
  %r1106 = load ptr, ptr %r1055
  %r1107 = getelementptr inbounds i8, ptr %r1106, i64 16
  %r1108 = load ptr, ptr %r1107
  %r1109 = getelementptr inbounds i8, ptr %r1108, i64 16
  %r1110 = load i64, ptr %r1109
  %r1111 = add i64 %r1110, 7
  store i64 %r1111, ptr %r1112
  %r1113 = load ptr, ptr %r1055
  %r1114 = getelementptr inbounds i8, ptr %r1113, i64 16
  %r1115 = load ptr, ptr %r1114
  %r1116 = getelementptr inbounds i8, ptr %r1115, i64 24
  %r1117 = load i64, ptr %r1116
  %r1118 = add i64 %r1117, 1
  store i64 %r1118, ptr %r1119
  %r1120 = load ptr, ptr %r1055
  %r1121 = getelementptr inbounds i8, ptr %r1120, i64 16
  %r1122 = load ptr, ptr %r1121
  %r1123 = getelementptr inbounds i8, ptr %r1122, i64 24
  %r1124 = load i64, ptr %r1123
  %r1125 = add i64 %r1124, 2
  store i64 %r1125, ptr %r1126
  %r1127 = load ptr, ptr %r1055
  %r1128 = getelementptr inbounds i8, ptr %r1127, i64 16
  %r1129 = load ptr, ptr %r1128
  %r1130 = getelementptr inbounds i8, ptr %r1129, i64 24
  %r1131 = load i64, ptr %r1130
  %r1132 = add i64 %r1131, 3
  store i64 %r1132, ptr %r1133
  %r1134 = load ptr, ptr %r1055
  %r1135 = getelementptr inbounds i8, ptr %r1134, i64 16
  %r1136 = load ptr, ptr %r1135
  %r1137 = getelementptr inbounds i8, ptr %r1136, i64 24
  %r1138 = load i64, ptr %r1137
  %r1139 = add i64 %r1138, 4
  store i64 %r1139, ptr %r1140
  %r1141 = load i64, ptr %r1119
  %r1142 = call ptr @bs_int_to_str(i64 %r1141)
  %r1143 = call ptr @bs_str_concat(ptr @.str_421, ptr %r1142)
  store ptr %r1143, ptr %r1144
  %r1145 = load i64, ptr %r1126
  %r1146 = call ptr @bs_int_to_str(i64 %r1145)
  %r1147 = call ptr @bs_str_concat(ptr @.str_422, ptr %r1146)
  store ptr %r1147, ptr %r1148
  %r1149 = load i64, ptr %r1133
  %r1150 = call ptr @bs_int_to_str(i64 %r1149)
  %r1151 = call ptr @bs_str_concat(ptr @.str_423, ptr %r1150)
  store ptr %r1151, ptr %r1152
  %r1153 = load i64, ptr %r1140
  %r1154 = call ptr @bs_int_to_str(i64 %r1153)
  %r1155 = call ptr @bs_str_concat(ptr @.str_424, ptr %r1154)
  store ptr %r1155, ptr %r1156
  %r1157 = load ptr, ptr %r1055
  %r1158 = getelementptr inbounds i8, ptr %r1157, i64 16
  %r1159 = load ptr, ptr %r1158
  %r1160 = call ptr @bs_record_reuse(ptr %r1159, i64 21)
  %r1161 = load i64, ptr %r1112
  %r1162 = getelementptr inbounds i8, ptr %r1160, i64 16
  store i64 %r1161, ptr %r1162
  %r1163 = load i64, ptr %r1140
  %r1164 = getelementptr inbounds i8, ptr %r1160, i64 24
  store i64 %r1163, ptr %r1164
  call void @bs_inc_rc(ptr %r1160)
  store ptr %r1160, ptr %r4
  %r1165 = load ptr, ptr %r4
  %r1166 = load i64, ptr %r1070
  %r1167 = call ptr @bs_int_to_str(i64 %r1166)
  %r1168 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1167)
  %r1169 = call ptr @bs_str_concat(ptr %r1168, ptr @.str_18)
  %r1170 = load ptr, ptr %r1055
  %r1171 = getelementptr inbounds i8, ptr %r1170, i64 24
  %r1172 = load ptr, ptr %r1171
  %r1173 = call ptr @bs_str_concat(ptr %r1169, ptr %r1172)
  %r1174 = call ptr @bs_str_concat(ptr %r1173, ptr @.str_19)
  %r1175 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1165, ptr %r1174)
  store ptr %r1175, ptr %r4
  %r1176 = load ptr, ptr %r4
  %r1177 = load i64, ptr %r1077
  %r1178 = call ptr @bs_int_to_str(i64 %r1177)
  %r1179 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1178)
  %r1180 = call ptr @bs_str_concat(ptr %r1179, ptr @.str_20)
  %r1181 = load i64, ptr %r1070
  %r1182 = call ptr @bs_int_to_str(i64 %r1181)
  %r1183 = call ptr @bs_str_concat(ptr %r1180, ptr %r1182)
  %r1184 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1176, ptr %r1183)
  store ptr %r1184, ptr %r4
  %r1185 = load ptr, ptr %r4
  %r1186 = load i64, ptr %r1084
  %r1187 = call ptr @bs_int_to_str(i64 %r1186)
  %r1188 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1187)
  %r1189 = call ptr @bs_str_concat(ptr %r1188, ptr @.str_21)
  %r1190 = load i64, ptr %r1077
  %r1191 = call ptr @bs_int_to_str(i64 %r1190)
  %r1192 = call ptr @bs_str_concat(ptr %r1189, ptr %r1191)
  %r1193 = call ptr @bs_str_concat(ptr %r1192, ptr @.str_22)
  %r1194 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1185, ptr %r1193)
  store ptr %r1194, ptr %r4
  %r1195 = load ptr, ptr %r4
  %r1196 = load i64, ptr %r1091
  %r1197 = call ptr @bs_int_to_str(i64 %r1196)
  %r1198 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1197)
  %r1199 = call ptr @bs_str_concat(ptr %r1198, ptr @.str_18)
  %r1200 = load ptr, ptr %r1055
  %r1201 = getelementptr inbounds i8, ptr %r1200, i64 24
  %r1202 = load ptr, ptr %r1201
  %r1203 = call ptr @bs_str_concat(ptr %r1199, ptr %r1202)
  %r1204 = call ptr @bs_str_concat(ptr %r1203, ptr @.str_23)
  %r1205 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1195, ptr %r1204)
  store ptr %r1205, ptr %r4
  %r1206 = load ptr, ptr %r4
  %r1207 = load i64, ptr %r1098
  %r1208 = call ptr @bs_int_to_str(i64 %r1207)
  %r1209 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1208)
  %r1210 = call ptr @bs_str_concat(ptr %r1209, ptr @.str_24)
  %r1211 = load i64, ptr %r1091
  %r1212 = call ptr @bs_int_to_str(i64 %r1211)
  %r1213 = call ptr @bs_str_concat(ptr %r1210, ptr %r1212)
  %r1214 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1206, ptr %r1213)
  store ptr %r1214, ptr %r4
  %r1215 = load ptr, ptr %r4
  %r1216 = load i64, ptr %r1105
  %r1217 = call ptr @bs_int_to_str(i64 %r1216)
  %r1218 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1217)
  %r1219 = call ptr @bs_str_concat(ptr %r1218, ptr @.str_25)
  %r1220 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1215, ptr %r1219)
  store ptr %r1220, ptr %r4
  %r1221 = load ptr, ptr %r4
  %r1222 = load i64, ptr %r1105
  %r1223 = call ptr @bs_int_to_str(i64 %r1222)
  %r1224 = call ptr @bs_str_concat(ptr @.str_26, ptr %r1223)
  %r1225 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1221, ptr %r1224)
  store ptr %r1225, ptr %r4
  %r1226 = load ptr, ptr %r4
  %r1227 = load i64, ptr %r1112
  %r1228 = call ptr @bs_int_to_str(i64 %r1227)
  %r1229 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1228)
  %r1230 = call ptr @bs_str_concat(ptr %r1229, ptr @.str_38)
  %r1231 = load ptr, ptr %r1063
  %r1232 = call ptr @bs_str_concat(ptr %r1230, ptr %r1231)
  %r1233 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1226, ptr %r1232)
  store ptr %r1233, ptr %r4
  %r1234 = load ptr, ptr %r4
  %r1235 = getelementptr inbounds i8, ptr %r1234, i64 64
  %r1236 = load ptr, ptr %r1235
  store ptr %r1236, ptr %r1237
  call void @bs_inc_rc(ptr %r1236)
  %r1238 = load ptr, ptr %r4
  %r1239 = getelementptr inbounds i8, ptr %r1238, i64 72
  %r1240 = load ptr, ptr %r1239
  store ptr %r1240, ptr %r1241
  call void @bs_inc_rc(ptr %r1240)
  %r1242 = load ptr, ptr %r4
  %r1243 = getelementptr inbounds i8, ptr %r1242, i64 80
  %r1244 = load ptr, ptr %r1243
  store ptr %r1244, ptr %r1245
  call void @bs_inc_rc(ptr %r1244)
  %r1246 = load ptr, ptr %r4
  %r1247 = call ptr @bs_record_reuse(ptr %r1246, i64 21)
  %r1248 = load ptr, ptr %r4
  %r1249 = getelementptr inbounds i8, ptr %r1248, i64 64
  %r1250 = load ptr, ptr %r1249
  %r1251 = load ptr, ptr %r657
  %r1252 = load i64, ptr %r1112
  %r1253 = call ptr @bs_int_to_str(i64 %r1252)
  %r1254 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1253)
  call void @bs_inc_rc(ptr %r1254)
  %r1255 = ptrtoint ptr %r1254 to i64
  %r1256 = call ptr @bs_map_set(ptr %r1250, ptr %r1251, i64 %r1255)
  call void @bs_inc_rc(ptr %r1256)
  %r1257 = getelementptr inbounds i8, ptr %r1247, i64 64
  store ptr %r1256, ptr %r1257
  %r1258 = load ptr, ptr %r4
  %r1259 = getelementptr inbounds i8, ptr %r1258, i64 72
  %r1260 = load ptr, ptr %r1259
  %r1261 = load ptr, ptr %r657
  %r1262 = load ptr, ptr %r1063
  call void @bs_inc_rc(ptr %r1262)
  %r1263 = ptrtoint ptr %r1262 to i64
  %r1264 = call ptr @bs_map_set(ptr %r1260, ptr %r1261, i64 %r1263)
  call void @bs_inc_rc(ptr %r1264)
  %r1265 = getelementptr inbounds i8, ptr %r1247, i64 72
  store ptr %r1264, ptr %r1265
  %r1266 = load ptr, ptr %r4
  %r1267 = getelementptr inbounds i8, ptr %r1266, i64 80
  %r1268 = load ptr, ptr %r1267
  %r1269 = load ptr, ptr %r657
  %r1270 = load ptr, ptr %r1060
  call void @bs_inc_rc(ptr %r1270)
  %r1271 = ptrtoint ptr %r1270 to i64
  %r1272 = call ptr @bs_map_set(ptr %r1268, ptr %r1269, i64 %r1271)
  call void @bs_inc_rc(ptr %r1272)
  %r1273 = getelementptr inbounds i8, ptr %r1247, i64 80
  store ptr %r1272, ptr %r1273
  call void @bs_inc_rc(ptr %r1247)
  store ptr %r1247, ptr %r4
  %r1274 = load ptr, ptr %r4
  %r1275 = load ptr, ptr %r1144
  %r1276 = call ptr @bs_str_concat(ptr @.str_13, ptr %r1275)
  %r1277 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1274, ptr %r1276)
  store ptr %r1277, ptr %r4
  %r1278 = load ptr, ptr %r4
  %r1279 = load ptr, ptr %r1144
  %r1280 = call ptr @bs_str_concat(ptr %r1279, ptr @.str_10)
  %r1281 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1278, ptr %r1280)
  store ptr %r1281, ptr %r4
  %r1282 = load ptr, ptr %r4
  %r1283 = getelementptr inbounds i8, ptr %r1282, i64 16
  %r1284 = load i64, ptr %r1283
  %r1285 = add i64 %r1284, 1
  store i64 %r1285, ptr %r1286
  %r1287 = load ptr, ptr %r4
  %r1288 = getelementptr inbounds i8, ptr %r1287, i64 16
  %r1289 = load i64, ptr %r1288
  %r1290 = add i64 %r1289, 2
  store i64 %r1290, ptr %r1291
  %r1292 = load ptr, ptr %r4
  %r1293 = call ptr @bs_record_reuse(ptr %r1292, i64 21)
  %r1294 = load i64, ptr %r1291
  %r1295 = getelementptr inbounds i8, ptr %r1293, i64 16
  store i64 %r1294, ptr %r1295
  call void @bs_inc_rc(ptr %r1293)
  store ptr %r1293, ptr %r4
  %r1296 = load ptr, ptr %r4
  %r1297 = load i64, ptr %r1286
  %r1298 = call ptr @bs_int_to_str(i64 %r1297)
  %r1299 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1298)
  %r1300 = call ptr @bs_str_concat(ptr %r1299, ptr @.str_31)
  %r1301 = load i64, ptr %r1105
  %r1302 = call ptr @bs_int_to_str(i64 %r1301)
  %r1303 = call ptr @bs_str_concat(ptr %r1300, ptr %r1302)
  %r1304 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1296, ptr %r1303)
  store ptr %r1304, ptr %r4
  %r1305 = load ptr, ptr %r4
  %r1306 = load i64, ptr %r1291
  %r1307 = call ptr @bs_int_to_str(i64 %r1306)
  %r1308 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1307)
  %r1309 = call ptr @bs_str_concat(ptr %r1308, ptr @.str_32)
  %r1310 = load i64, ptr %r1286
  %r1311 = call ptr @bs_int_to_str(i64 %r1310)
  %r1312 = call ptr @bs_str_concat(ptr %r1309, ptr %r1311)
  %r1313 = call ptr @bs_str_concat(ptr %r1312, ptr @.str_33)
  %r1314 = load i64, ptr %r1084
  %r1315 = call ptr @bs_int_to_str(i64 %r1314)
  %r1316 = call ptr @bs_str_concat(ptr %r1313, ptr %r1315)
  %r1317 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1305, ptr %r1316)
  store ptr %r1317, ptr %r4
  %r1318 = load ptr, ptr %r4
  %r1319 = load i64, ptr %r1291
  %r1320 = call ptr @bs_int_to_str(i64 %r1319)
  %r1321 = call ptr @bs_str_concat(ptr @.str_8, ptr %r1320)
  %r1322 = call ptr @bs_str_concat(ptr %r1321, ptr @.str_9)
  %r1323 = load ptr, ptr %r1148
  %r1324 = call ptr @bs_str_concat(ptr %r1322, ptr %r1323)
  %r1325 = call ptr @bs_str_concat(ptr %r1324, ptr @.str_9)
  %r1326 = load ptr, ptr %r1156
  %r1327 = call ptr @bs_str_concat(ptr %r1325, ptr %r1326)
  %r1328 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1318, ptr %r1327)
  store ptr %r1328, ptr %r4
  %r1329 = load ptr, ptr %r4
  %r1330 = load ptr, ptr %r1148
  %r1331 = call ptr @bs_str_concat(ptr %r1330, ptr @.str_10)
  %r1332 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1329, ptr %r1331)
  store ptr %r1332, ptr %r4
  %r1333 = load ptr, ptr %r4
  %r1334 = getelementptr inbounds i8, ptr %r1333, i64 16
  %r1335 = load i64, ptr %r1334
  %r1336 = add i64 %r1335, 1
  store i64 %r1336, ptr %r1337
  %r1338 = load ptr, ptr %r4
  %r1339 = getelementptr inbounds i8, ptr %r1338, i64 16
  %r1340 = load i64, ptr %r1339
  %r1341 = add i64 %r1340, 2
  store i64 %r1341, ptr %r1342
  %r1343 = load ptr, ptr %r4
  %r1344 = call ptr @bs_record_reuse(ptr %r1343, i64 21)
  %r1345 = load i64, ptr %r1342
  %r1346 = getelementptr inbounds i8, ptr %r1344, i64 16
  store i64 %r1345, ptr %r1346
  call void @bs_inc_rc(ptr %r1344)
  store ptr %r1344, ptr %r4
  %r1347 = load ptr, ptr %r4
  %r1348 = load i64, ptr %r1337
  %r1349 = call ptr @bs_int_to_str(i64 %r1348)
  %r1350 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1349)
  %r1351 = call ptr @bs_str_concat(ptr %r1350, ptr @.str_34)
  %r1352 = load i64, ptr %r1098
  %r1353 = call ptr @bs_int_to_str(i64 %r1352)
  %r1354 = call ptr @bs_str_concat(ptr %r1351, ptr %r1353)
  %r1355 = call ptr @bs_str_concat(ptr %r1354, ptr @.str_35)
  %r1356 = load i64, ptr %r1286
  %r1357 = call ptr @bs_int_to_str(i64 %r1356)
  %r1358 = call ptr @bs_str_concat(ptr %r1355, ptr %r1357)
  %r1359 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1347, ptr %r1358)
  store ptr %r1359, ptr %r4
  %r1360 = load ptr, ptr %r4
  %r1361 = load i64, ptr %r1342
  %r1362 = call ptr @bs_int_to_str(i64 %r1361)
  %r1363 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1362)
  %r1364 = call ptr @bs_str_concat(ptr %r1363, ptr @.str_31)
  %r1365 = load i64, ptr %r1337
  %r1366 = call ptr @bs_int_to_str(i64 %r1365)
  %r1367 = call ptr @bs_str_concat(ptr %r1364, ptr %r1366)
  %r1368 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1360, ptr %r1367)
  store ptr %r1368, ptr %r4
  %r1369 = load ptr, ptr %r4
  %r1370 = load i64, ptr %r1342
  %r1371 = call ptr @bs_int_to_str(i64 %r1370)
  %r1372 = call ptr @bs_str_concat(ptr @.str_36, ptr %r1371)
  %r1373 = load ptr, ptr %r1063
  %r1374 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1369, ptr %r1372, ptr @.str_37, ptr %r1373)
  store ptr %r1374, ptr %r1375
  %r1376 = load ptr, ptr %r1375
  %r1377 = getelementptr inbounds i8, ptr %r1376, i64 16
  %r1378 = load ptr, ptr %r1377
  %r1379 = load ptr, ptr %r1063
  %r1380 = call ptr @bs_str_concat(ptr @.str_39, ptr %r1379)
  %r1381 = call ptr @bs_str_concat(ptr %r1380, ptr @.str_40)
  %r1382 = load ptr, ptr %r1375
  %r1383 = getelementptr inbounds i8, ptr %r1382, i64 24
  %r1384 = load ptr, ptr %r1383
  %r1385 = call ptr @bs_str_concat(ptr %r1381, ptr %r1384)
  %r1386 = call ptr @bs_str_concat(ptr %r1385, ptr @.str_30)
  %r1387 = load i64, ptr %r1112
  %r1388 = call ptr @bs_int_to_str(i64 %r1387)
  %r1389 = call ptr @bs_str_concat(ptr %r1386, ptr %r1388)
  %r1390 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1378, ptr %r1389)
  store ptr %r1390, ptr %r4
  %r1391 = load ptr, ptr %r4
  %r1392 = getelementptr inbounds i8, ptr %r1391, i64 104
  %r1393 = load ptr, ptr %r1392
  store ptr %r1393, ptr %r1394
  call void @bs_inc_rc(ptr %r1393)
  %r1395 = load ptr, ptr %r4
  %r1396 = getelementptr inbounds i8, ptr %r1395, i64 112
  %r1397 = load ptr, ptr %r1396
  store ptr %r1397, ptr %r1398
  call void @bs_inc_rc(ptr %r1397)
  %r1399 = load ptr, ptr %r4
  %r1400 = call ptr @bs_record_reuse(ptr %r1399, i64 21)
  %r1401 = load ptr, ptr %r1394
  %r1402 = load ptr, ptr %r1152
  call void @bs_inc_rc(ptr %r1402)
  %r1403 = ptrtoint ptr %r1402 to i64
  %r1404 = call ptr @bs_list_push(ptr %r1401, i64 %r1403)
  call void @bs_inc_rc(ptr %r1404)
  %r1405 = getelementptr inbounds i8, ptr %r1400, i64 104
  store ptr %r1404, ptr %r1405
  %r1406 = load ptr, ptr %r1398
  %r1407 = load ptr, ptr %r1156
  call void @bs_inc_rc(ptr %r1407)
  %r1408 = ptrtoint ptr %r1407 to i64
  %r1409 = call ptr @bs_list_push(ptr %r1406, i64 %r1408)
  call void @bs_inc_rc(ptr %r1409)
  %r1410 = getelementptr inbounds i8, ptr %r1400, i64 112
  store ptr %r1409, ptr %r1410
  %r1411 = getelementptr inbounds i8, ptr %r1400, i64 96
  store i1 false, ptr %r1411
  call void @bs_inc_rc(ptr %r1400)
  store ptr %r1400, ptr %r4
  %r1412 = load ptr, ptr %r4
  %r1413 = load ptr, ptr %r665
  %r1414 = call ptr @bs_fn_core_llvm_ir_bs_emit_block(ptr %r1412, ptr %r1413)
  store ptr %r1414, ptr %r1415
  %r1416 = load ptr, ptr %r1415
  %r1417 = getelementptr inbounds i8, ptr %r1416, i64 16
  %r1418 = load ptr, ptr %r1417
  %r1419 = call ptr @bs_record_reuse(ptr %r1418, i64 21)
  %r1420 = load ptr, ptr %r1394
  call void @bs_inc_rc(ptr %r1420)
  %r1421 = getelementptr inbounds i8, ptr %r1419, i64 104
  store ptr %r1420, ptr %r1421
  %r1422 = load ptr, ptr %r1398
  call void @bs_inc_rc(ptr %r1422)
  %r1423 = getelementptr inbounds i8, ptr %r1419, i64 112
  store ptr %r1422, ptr %r1423
  call void @bs_inc_rc(ptr %r1419)
  store ptr %r1419, ptr %r4
  %r1424 = load ptr, ptr %r4
  %r1425 = getelementptr inbounds i8, ptr %r1424, i64 96
  %r1426 = load i1, ptr %r1425
  %r1428 = xor i1 %r1426, true
  store i64 0, ptr %r1429
  br i1 %r1428, label %if_t_152, label %if_e_153
if_t_152:
  %r1430 = load ptr, ptr %r4
  %r1431 = load ptr, ptr %r1152
  %r1432 = call ptr @bs_str_concat(ptr @.str_13, ptr %r1431)
  %r1433 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1430, ptr %r1432)
  store ptr %r1433, ptr %r4
  store i64 0, ptr %r1429
  br label %if_x_154
if_e_153:
  br label %if_x_154
if_x_154:
  %r1434 = load i64, ptr %r1429
  %r1435 = load ptr, ptr %r4
  %r1436 = call ptr @bs_record_reuse(ptr %r1435, i64 21)
  %r1437 = getelementptr inbounds i8, ptr %r1436, i64 96
  store i1 false, ptr %r1437
  %r1438 = load ptr, ptr %r1152
  %r1439 = call ptr @bs_str_concat(ptr %r1438, ptr @.str_10)
  %r1440 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1436, ptr %r1439)
  store ptr %r1440, ptr %r4
  %r1441 = load ptr, ptr %r4
  %r1442 = getelementptr inbounds i8, ptr %r1441, i64 16
  %r1443 = load i64, ptr %r1442
  %r1444 = add i64 %r1443, 1
  store i64 %r1444, ptr %r1445
  %r1446 = load ptr, ptr %r4
  %r1447 = call ptr @bs_record_reuse(ptr %r1446, i64 21)
  %r1448 = load i64, ptr %r1445
  %r1449 = getelementptr inbounds i8, ptr %r1447, i64 16
  store i64 %r1448, ptr %r1449
  %r1450 = load i64, ptr %r1445
  %r1451 = call ptr @bs_int_to_str(i64 %r1450)
  %r1452 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1451)
  %r1453 = call ptr @bs_str_concat(ptr %r1452, ptr @.str_52)
  %r1454 = load i64, ptr %r1286
  %r1455 = call ptr @bs_int_to_str(i64 %r1454)
  %r1456 = call ptr @bs_str_concat(ptr %r1453, ptr %r1455)
  %r1457 = call ptr @bs_str_concat(ptr %r1456, ptr @.str_53)
  %r1458 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1447, ptr %r1457)
  store ptr %r1458, ptr %r4
  %r1459 = load ptr, ptr %r4
  %r1460 = load i64, ptr %r1445
  %r1461 = call ptr @bs_int_to_str(i64 %r1460)
  %r1462 = call ptr @bs_str_concat(ptr @.str_54, ptr %r1461)
  %r1463 = call ptr @bs_str_concat(ptr %r1462, ptr @.str_30)
  %r1464 = load i64, ptr %r1105
  %r1465 = call ptr @bs_int_to_str(i64 %r1464)
  %r1466 = call ptr @bs_str_concat(ptr %r1463, ptr %r1465)
  %r1467 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1459, ptr %r1466)
  store ptr %r1467, ptr %r4
  %r1468 = load ptr, ptr %r4
  %r1469 = load ptr, ptr %r1144
  %r1470 = call ptr @bs_str_concat(ptr @.str_13, ptr %r1469)
  %r1471 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1468, ptr %r1470)
  store ptr %r1471, ptr %r4
  %r1472 = load ptr, ptr %r4
  %r1473 = load ptr, ptr %r1156
  %r1474 = call ptr @bs_str_concat(ptr %r1473, ptr @.str_10)
  %r1475 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1472, ptr %r1474)
  store ptr %r1475, ptr %r4
  %r1476 = load ptr, ptr %r4
  %r1477 = call ptr @bs_record_reuse(ptr %r1476, i64 21)
  %r1478 = load ptr, ptr %r1237
  call void @bs_inc_rc(ptr %r1478)
  %r1479 = getelementptr inbounds i8, ptr %r1477, i64 64
  store ptr %r1478, ptr %r1479
  %r1480 = load ptr, ptr %r1241
  call void @bs_inc_rc(ptr %r1480)
  %r1481 = getelementptr inbounds i8, ptr %r1477, i64 72
  store ptr %r1480, ptr %r1481
  %r1482 = load ptr, ptr %r1245
  call void @bs_inc_rc(ptr %r1482)
  %r1483 = getelementptr inbounds i8, ptr %r1477, i64 80
  store ptr %r1482, ptr %r1483
  call void @bs_inc_rc(ptr %r1477)
  store ptr %r1477, ptr %r4
  %r1484 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1485 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1485)
  %r1486 = getelementptr inbounds i8, ptr %r1484, i64 16
  store ptr %r1485, ptr %r1486
  call void @bs_inc_rc(ptr @.str_111)
  %r1487 = getelementptr inbounds i8, ptr %r1484, i64 24
  store ptr @.str_111, ptr %r1487
  call void @bs_inc_rc(ptr @.str_37)
  %r1488 = getelementptr inbounds i8, ptr %r1484, i64 32
  store ptr @.str_37, ptr %r1488
  call void @bs_inc_rc(ptr @.str_112)
  %r1489 = getelementptr inbounds i8, ptr %r1484, i64 40
  store ptr @.str_112, ptr %r1489
  %r1490 = load ptr, ptr %r1415
  %r1491 = icmp ne ptr %r1490, %r1484
  br i1 %r1491, label %arc_d_155, label %arc_s_156
arc_d_155:
  call void @bs_dec_rc(ptr %r1490)
  br label %arc_s_156
arc_s_156:
  %r1492 = load ptr, ptr %r1398
  %r1493 = icmp ne ptr %r1492, %r1484
  br i1 %r1493, label %arc_d_157, label %arc_s_158
arc_d_157:
  call void @bs_dec_rc(ptr %r1492)
  br label %arc_s_158
arc_s_158:
  %r1494 = load ptr, ptr %r1394
  %r1495 = icmp ne ptr %r1494, %r1484
  br i1 %r1495, label %arc_d_159, label %arc_s_160
arc_d_159:
  call void @bs_dec_rc(ptr %r1494)
  br label %arc_s_160
arc_s_160:
  %r1496 = load ptr, ptr %r1375
  %r1497 = icmp ne ptr %r1496, %r1484
  br i1 %r1497, label %arc_d_161, label %arc_s_162
arc_d_161:
  call void @bs_dec_rc(ptr %r1496)
  br label %arc_s_162
arc_s_162:
  %r1498 = load ptr, ptr %r1245
  %r1499 = icmp ne ptr %r1498, %r1484
  br i1 %r1499, label %arc_d_163, label %arc_s_164
arc_d_163:
  call void @bs_dec_rc(ptr %r1498)
  br label %arc_s_164
arc_s_164:
  %r1500 = load ptr, ptr %r1241
  %r1501 = icmp ne ptr %r1500, %r1484
  br i1 %r1501, label %arc_d_165, label %arc_s_166
arc_d_165:
  call void @bs_dec_rc(ptr %r1500)
  br label %arc_s_166
arc_s_166:
  %r1502 = load ptr, ptr %r1237
  %r1503 = icmp ne ptr %r1502, %r1484
  br i1 %r1503, label %arc_d_167, label %arc_s_168
arc_d_167:
  call void @bs_dec_rc(ptr %r1502)
  br label %arc_s_168
arc_s_168:
  %r1504 = load ptr, ptr %r1063
  %r1505 = icmp ne ptr %r1504, %r1484
  br i1 %r1505, label %arc_d_169, label %arc_s_170
arc_d_169:
  call void @bs_dec_rc(ptr %r1504)
  br label %arc_s_170
arc_s_170:
  %r1506 = load ptr, ptr %r1060
  %r1507 = icmp ne ptr %r1506, %r1484
  br i1 %r1507, label %arc_d_171, label %arc_s_172
arc_d_171:
  call void @bs_dec_rc(ptr %r1506)
  br label %arc_s_172
arc_s_172:
  %r1508 = load ptr, ptr %r1055
  %r1509 = icmp ne ptr %r1508, %r1484
  br i1 %r1509, label %arc_d_173, label %arc_s_174
arc_d_173:
  call void @bs_dec_rc(ptr %r1508)
  br label %arc_s_174
arc_s_174:
  %r1510 = load ptr, ptr %r1044
  %r1511 = icmp ne ptr %r1510, %r1484
  br i1 %r1511, label %arc_d_175, label %arc_s_176
arc_d_175:
  call void @bs_dec_rc(ptr %r1510)
  br label %arc_s_176
arc_s_176:
  %r1512 = ptrtoint ptr %r1484 to i64
  store i64 %r1512, ptr %r667
  br label %if_x_114
if_e_113:
  br label %if_x_114
if_x_114:
  %r1513 = load i64, ptr %r667
  %r1514 = inttoptr i64 %r1513 to ptr
  %r1515 = ptrtoint ptr %r1514 to i64
  store i64 %r1515, ptr %r6
  br label %m_end_1
m_next_111:
  %r1516 = getelementptr inbounds i8, ptr %r5, i64 16
  %r1517 = load i64, ptr %r1516
  %r1518 = icmp eq i64 %r1517, 37
  br i1 %r1518, label %m_arm_177, label %m_next_178
m_arm_177:
  %r1519 = getelementptr inbounds i8, ptr %r5, i64 24
  %r1520 = load i64, ptr %r1519
  %r1522 = inttoptr i64 %r1520 to ptr
  store ptr %r1522, ptr %r1521
  %r1523 = load ptr, ptr %r4
  %r1524 = load ptr, ptr %r1521
  %r1525 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1523, ptr %r1524)
  %r1526 = ptrtoint ptr %r1525 to i64
  store i64 %r1526, ptr %r6
  br label %m_end_1
m_next_178:
  br label %m_end_1
m_end_1:
  %r1527 = load i64, ptr %r6
  %r1528 = inttoptr i64 %r1527 to ptr
  call void @bs_inc_rc(ptr %r1528)
  %r1529 = load ptr, ptr %r4
  %r1530 = icmp ne ptr %r1529, %r1528
  br i1 %r1530, label %arc_d_179, label %arc_s_180
arc_d_179:
  call void @bs_dec_rc(ptr %r1529)
  br label %arc_s_180
arc_s_180:
  ret ptr %r1528
}

define ptr @bs_fn_core_llvm_ir_bs_emit_block(ptr %arg_ctx, ptr %arg_stmts) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r9 = alloca i64
  %r11 = alloca ptr
  %r12 = alloca ptr
  %r13 = alloca ptr
  %r14 = alloca ptr
  %r15 = alloca i1
  %r22 = alloca i64
  %r23 = alloca ptr
  %r32 = alloca i64
  %r37 = alloca ptr
  %r51 = alloca i64
  %r57 = alloca ptr
  %r67 = alloca i1
  %r82 = alloca i64
  %r83 = alloca i1
  %r89 = alloca i64
  %r99 = alloca i64
  %r105 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  store ptr %arg_stmts, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 120
  %r5 = load ptr, ptr %r4
  %r6 = getelementptr inbounds i8, ptr %r5, i64 12
  %r7 = load i32, ptr %r6
  %r8 = zext i32 %r7 to i64
  store i64 %r8, ptr %r9
  %r10 = load ptr, ptr %r1
  store ptr %r10, ptr %r11
  call void @bs_inc_rc(ptr %r10)
  store ptr @.str_111, ptr %r12
  store ptr @.str_37, ptr %r13
  store ptr @.str_112, ptr %r14
  store i1 false, ptr %r15
  %r16 = load ptr, ptr %r2
  %r17 = getelementptr inbounds i8, ptr %r16, i64 12
  %r18 = load i32, ptr %r17
  %r19 = zext i32 %r18 to i64
  %r20 = getelementptr inbounds i8, ptr %r16, i64 24
  %r21 = load ptr, ptr %r20
  store i64 0, ptr %r22
  br label %f_c_1
f_c_1:
  %r24 = load i64, ptr %r22
  %r25 = icmp slt i64 %r24, %r19
  br i1 %r25, label %f_b_2, label %f_e_4
f_b_2:
  %r26 = getelementptr inbounds i64, ptr %r21, i64 %r24
  %r27 = load i64, ptr %r26
  %r28 = inttoptr i64 %r27 to ptr
  store ptr %r28, ptr %r23
  %r29 = load ptr, ptr %r11
  %r30 = getelementptr inbounds i8, ptr %r29, i64 96
  %r31 = load i1, ptr %r30
  store i64 0, ptr %r32
  br i1 %r31, label %if_t_5, label %if_e_6
if_t_5:
  br label %f_e_4
if_e_6:
  br label %if_x_7
if_x_7:
  %r33 = load i64, ptr %r32
  %r34 = load ptr, ptr %r11
  %r35 = load ptr, ptr %r23
  %r36 = call ptr @bs_fn_core_llvm_ir_bs_emit_stmt(ptr %r34, ptr %r35)
  store ptr %r36, ptr %r37
  %r38 = load ptr, ptr %r37
  %r39 = getelementptr inbounds i8, ptr %r38, i64 16
  %r40 = load ptr, ptr %r39
  call void @bs_inc_rc(ptr %r40)
  store ptr %r40, ptr %r11
  %r41 = load ptr, ptr %r37
  %r42 = getelementptr inbounds i8, ptr %r41, i64 24
  %r43 = load ptr, ptr %r42
  call void @bs_inc_rc(ptr %r43)
  store ptr %r43, ptr %r12
  %r44 = load ptr, ptr %r37
  %r45 = getelementptr inbounds i8, ptr %r44, i64 32
  %r46 = load ptr, ptr %r45
  call void @bs_inc_rc(ptr %r46)
  store ptr %r46, ptr %r13
  %r47 = load ptr, ptr %r37
  %r48 = getelementptr inbounds i8, ptr %r47, i64 40
  %r49 = load ptr, ptr %r48
  call void @bs_inc_rc(ptr %r49)
  store ptr %r49, ptr %r14
  %r50 = load ptr, ptr %r23
  store i64 0, ptr %r51
  %r52 = getelementptr inbounds i8, ptr %r50, i64 16
  %r53 = load i64, ptr %r52
  %r54 = icmp eq i64 %r53, 37
  br i1 %r54, label %m_arm_9, label %m_next_10
m_arm_9:
  %r55 = getelementptr inbounds i8, ptr %r50, i64 24
  %r56 = load i64, ptr %r55
  %r58 = inttoptr i64 %r56 to ptr
  store ptr %r58, ptr %r57
  %r59 = load ptr, ptr %r57
  %r60 = call i1 @bs_fn_core_llvm_ir_bs_is_borrowed_ast(ptr %r59)
  %r61 = zext i1 %r60 to i64
  store i64 %r61, ptr %r51
  br label %m_end_8
m_next_10:
  %r62 = zext i1 false to i64
  store i64 %r62, ptr %r51
  br label %m_end_8
m_end_8:
  %r63 = load i64, ptr %r51
  %r64 = icmp ne i64 %r63, 0
  store i1 %r64, ptr %r15
  %r65 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r65)
  br label %f_s_3
f_s_3:
  %r66 = add i64 %r24, 1
  store i64 %r66, ptr %r22
  br label %f_c_1
f_e_4:
  %r68 = load ptr, ptr %r11
  %r69 = getelementptr inbounds i8, ptr %r68, i64 96
  %r70 = load i1, ptr %r69
  %r72 = xor i1 %r70, true
  store i1 %r72, ptr %r67
  br i1 %r72, label %sc_rhs_11, label %sc_end_12
sc_rhs_11:
  %r73 = load ptr, ptr %r11
  %r74 = getelementptr inbounds i8, ptr %r73, i64 120
  %r75 = load ptr, ptr %r74
  %r76 = getelementptr inbounds i8, ptr %r75, i64 12
  %r77 = load i32, ptr %r76
  %r78 = zext i32 %r77 to i64
  %r79 = load i64, ptr %r9
  %r80 = icmp sgt i64 %r78, %r79
  store i1 %r80, ptr %r67
  br label %sc_end_12
sc_end_12:
  %r81 = load i1, ptr %r67
  store i64 0, ptr %r82
  br i1 %r81, label %if_t_13, label %if_e_14
if_t_13:
  %r84 = load ptr, ptr %r13
  %r85 = call i8 @bs_str_eq(ptr %r84, ptr @.str_14)
  %r86 = icmp ne i8 %r85, 0
  store i1 %r86, ptr %r83
  br i1 %r86, label %sc_rhs_16, label %sc_end_17
sc_rhs_16:
  %r87 = load i1, ptr %r15
  store i1 %r87, ptr %r83
  br label %sc_end_17
sc_end_17:
  %r88 = load i1, ptr %r83
  store i64 0, ptr %r89
  br i1 %r88, label %if_t_18, label %if_e_19
if_t_18:
  %r90 = load ptr, ptr %r11
  %r91 = load ptr, ptr %r12
  %r92 = call ptr @bs_str_concat(ptr @.str_45, ptr %r91)
  %r93 = call ptr @bs_str_concat(ptr %r92, ptr @.str_12)
  %r94 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r90, ptr %r93)
  store ptr %r94, ptr %r11
  store i64 0, ptr %r89
  br label %if_x_20
if_e_19:
  br label %if_x_20
if_x_20:
  %r95 = load i64, ptr %r89
  %r96 = load ptr, ptr %r13
  %r97 = call i8 @bs_str_eq(ptr %r96, ptr @.str_14)
  %r98 = icmp ne i8 %r97, 0
  store i64 0, ptr %r99
  br i1 %r98, label %if_t_21, label %if_e_22
if_t_21:
  %r100 = load ptr, ptr %r12
  %r101 = ptrtoint ptr %r100 to i64
  store i64 %r101, ptr %r99
  br label %if_x_23
if_e_22:
  %r102 = ptrtoint ptr @.str_3 to i64
  store i64 %r102, ptr %r99
  br label %if_x_23
if_x_23:
  %r103 = load i64, ptr %r99
  %r104 = inttoptr i64 %r103 to ptr
  store ptr %r104, ptr %r105
  call void @bs_inc_rc(ptr %r104)
  %r106 = load ptr, ptr %r11
  %r107 = load i64, ptr %r9
  %r108 = load ptr, ptr %r105
  %r109 = call ptr @bs_fn_core_llvm_ir_bs_emit_drops_from(ptr %r106, i64 %r107, ptr %r108)
  store ptr %r109, ptr %r11
  %r110 = load ptr, ptr %r11
  %r111 = call ptr @bs_record_reuse(ptr %r110, i64 21)
  %r112 = load ptr, ptr %r11
  %r113 = getelementptr inbounds i8, ptr %r112, i64 120
  %r114 = load ptr, ptr %r113
  %r115 = load i64, ptr %r9
  %r116 = call ptr @bs_fn_core_llvm_ir_bs_truncate_ptrs(ptr %r114, i64 %r115)
  call void @bs_inc_rc(ptr %r116)
  %r117 = getelementptr inbounds i8, ptr %r111, i64 120
  store ptr %r116, ptr %r117
  call void @bs_inc_rc(ptr %r111)
  store ptr %r111, ptr %r11
  %r118 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r118)
  store i64 0, ptr %r82
  br label %if_x_15
if_e_14:
  %r119 = load ptr, ptr %r11
  %r120 = call ptr @bs_record_reuse(ptr %r119, i64 21)
  %r121 = load ptr, ptr %r11
  %r122 = getelementptr inbounds i8, ptr %r121, i64 120
  %r123 = load ptr, ptr %r122
  %r124 = load i64, ptr %r9
  %r125 = call ptr @bs_fn_core_llvm_ir_bs_truncate_ptrs(ptr %r123, i64 %r124)
  call void @bs_inc_rc(ptr %r125)
  %r126 = getelementptr inbounds i8, ptr %r120, i64 120
  store ptr %r125, ptr %r126
  call void @bs_inc_rc(ptr %r120)
  store ptr %r120, ptr %r11
  store i64 0, ptr %r82
  br label %if_x_15
if_x_15:
  %r127 = load i64, ptr %r82
  %r128 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r129 = load ptr, ptr %r11
  call void @bs_inc_rc(ptr %r129)
  %r130 = getelementptr inbounds i8, ptr %r128, i64 16
  store ptr %r129, ptr %r130
  %r131 = load ptr, ptr %r12
  call void @bs_inc_rc(ptr %r131)
  %r132 = getelementptr inbounds i8, ptr %r128, i64 24
  store ptr %r131, ptr %r132
  %r133 = load ptr, ptr %r13
  call void @bs_inc_rc(ptr %r133)
  %r134 = getelementptr inbounds i8, ptr %r128, i64 32
  store ptr %r133, ptr %r134
  %r135 = load ptr, ptr %r14
  call void @bs_inc_rc(ptr %r135)
  %r136 = getelementptr inbounds i8, ptr %r128, i64 40
  store ptr %r135, ptr %r136
  %r137 = load ptr, ptr %r11
  %r138 = icmp ne ptr %r137, %r128
  br i1 %r138, label %arc_d_24, label %arc_s_25
arc_d_24:
  call void @bs_dec_rc(ptr %r137)
  br label %arc_s_25
arc_s_25:
  ret ptr %r128
}

define ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr %arg_m, ptr %arg_entry_rel, ptr %arg_all_mods) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r5 = alloca ptr
  %r7 = alloca ptr
  %r17 = alloca ptr
  %r35 = alloca ptr
  %r37 = alloca ptr
  %r39 = alloca ptr
  %r41 = alloca ptr
  %r42 = alloca i64
  %r49 = alloca i64
  %r50 = alloca ptr
  %r60 = alloca ptr
  %r69 = alloca i64
  %r70 = alloca ptr
  %r89 = alloca i64
  %r90 = alloca ptr
  %r108 = alloca i64
  %r109 = alloca ptr
  %r123 = alloca ptr
  %r160 = alloca i64
  %r161 = alloca ptr
  %r167 = alloca i1
  %r180 = alloca i64
  %r181 = alloca i1
  %r194 = alloca i64
  %r206 = alloca ptr
  %r241 = alloca ptr
  %r243 = alloca ptr
  %r252 = alloca i64
  %r253 = alloca ptr
  %r259 = alloca i1
  %r272 = alloca i64
  %r284 = alloca ptr
  %r319 = alloca ptr
  %r331 = alloca i64
  %r332 = alloca ptr
  %r344 = alloca i64
  %r351 = alloca ptr
  %r356 = alloca ptr
  %r363 = alloca ptr
  %r369 = alloca ptr
  %r376 = alloca ptr
  %r382 = alloca ptr
  %r384 = alloca ptr
  %r391 = alloca i64
  %r392 = alloca ptr
  %r408 = alloca ptr
  %r429 = alloca ptr
  %r431 = alloca ptr
  %r432 = alloca i64
  %r434 = alloca ptr
  %r443 = alloca i64
  %r444 = alloca ptr
  %r458 = alloca ptr
  %r463 = alloca ptr
  %r468 = alloca ptr
  %r509 = alloca ptr
  %r511 = alloca ptr
  %r520 = alloca i64
  %r521 = alloca ptr
  %r531 = alloca ptr
  %r536 = alloca ptr
  %r548 = alloca i64
  %r552 = alloca ptr
  %r614 = alloca ptr
  %r623 = alloca i64
  %r633 = alloca ptr
  %r658 = alloca ptr
  %r660 = alloca ptr
  %r662 = alloca ptr
  %r671 = alloca i64
  %r672 = alloca ptr
  %r681 = alloca i64
  %r693 = alloca ptr
  %r700 = alloca i64
  %r701 = alloca ptr
  %r718 = alloca i64
  %r719 = alloca ptr
  %r732 = alloca ptr
  %r761 = alloca ptr
  %r764 = alloca ptr
  %r767 = alloca ptr
  store ptr %arg_m, ptr %r1
  store ptr %arg_entry_rel, ptr %r2
  store ptr %arg_all_mods, ptr %r3
  %r4 = call ptr @bs_list_alloc(i64 0)
  store ptr %r4, ptr %r5
  %r6 = call ptr @bs_list_alloc(i64 0)
  store ptr %r6, ptr %r7
  %r8 = call ptr @bs_map_new()
  %r9 = call ptr @bs_map_set(ptr %r8, ptr @.str_425, i64 0)
  %r10 = call ptr @bs_map_set(ptr %r9, ptr @.str_335, i64 1)
  %r11 = call ptr @bs_map_set(ptr %r10, ptr @.str_336, i64 0)
  %r12 = call ptr @bs_map_set(ptr %r11, ptr @.str_334, i64 1)
  %r13 = call ptr @bs_map_set(ptr %r12, ptr @.str_426, i64 0)
  %r14 = call ptr @bs_map_set(ptr %r13, ptr @.str_427, i64 1)
  %r15 = call ptr @bs_map_set(ptr %r14, ptr @.str_428, i64 0)
  %r16 = call ptr @bs_map_set(ptr %r15, ptr @.str_429, i64 1)
  store ptr %r16, ptr %r17
  %r18 = call ptr @bs_map_new()
  call void @bs_inc_rc(ptr @.str_430)
  %r19 = ptrtoint ptr @.str_430 to i64
  %r20 = call ptr @bs_map_set(ptr %r18, ptr @.str_425, i64 %r19)
  call void @bs_inc_rc(ptr @.str_430)
  %r21 = ptrtoint ptr @.str_430 to i64
  %r22 = call ptr @bs_map_set(ptr %r20, ptr @.str_335, i64 %r21)
  call void @bs_inc_rc(ptr @.str_431)
  %r23 = ptrtoint ptr @.str_431 to i64
  %r24 = call ptr @bs_map_set(ptr %r22, ptr @.str_336, i64 %r23)
  call void @bs_inc_rc(ptr @.str_431)
  %r25 = ptrtoint ptr @.str_431 to i64
  %r26 = call ptr @bs_map_set(ptr %r24, ptr @.str_334, i64 %r25)
  call void @bs_inc_rc(ptr @.str_430)
  %r27 = ptrtoint ptr @.str_430 to i64
  %r28 = call ptr @bs_map_set(ptr %r26, ptr @.str_426, i64 %r27)
  call void @bs_inc_rc(ptr @.str_430)
  %r29 = ptrtoint ptr @.str_430 to i64
  %r30 = call ptr @bs_map_set(ptr %r28, ptr @.str_427, i64 %r29)
  call void @bs_inc_rc(ptr @.str_431)
  %r31 = ptrtoint ptr @.str_431 to i64
  %r32 = call ptr @bs_map_set(ptr %r30, ptr @.str_428, i64 %r31)
  call void @bs_inc_rc(ptr @.str_431)
  %r33 = ptrtoint ptr @.str_431 to i64
  %r34 = call ptr @bs_map_set(ptr %r32, ptr @.str_429, i64 %r33)
  store ptr %r34, ptr %r35
  %r36 = call ptr @bs_map_new()
  store ptr %r36, ptr %r37
  %r38 = call ptr @bs_map_new()
  store ptr %r38, ptr %r39
  %r40 = call ptr @bs_map_new()
  store ptr %r40, ptr %r41
  store i64 10, ptr %r42
  %r43 = load ptr, ptr %r3
  %r44 = getelementptr inbounds i8, ptr %r43, i64 12
  %r45 = load i32, ptr %r44
  %r46 = zext i32 %r45 to i64
  %r47 = getelementptr inbounds i8, ptr %r43, i64 24
  %r48 = load ptr, ptr %r47
  store i64 0, ptr %r49
  br label %f_c_1
f_c_1:
  %r51 = load i64, ptr %r49
  %r52 = icmp slt i64 %r51, %r46
  br i1 %r52, label %f_b_2, label %f_e_4
f_b_2:
  %r53 = getelementptr inbounds i64, ptr %r48, i64 %r51
  %r54 = load i64, ptr %r53
  %r55 = inttoptr i64 %r54 to ptr
  store ptr %r55, ptr %r50
  %r56 = load ptr, ptr %r50
  %r57 = getelementptr inbounds i8, ptr %r56, i64 16
  %r58 = load ptr, ptr %r57
  %r59 = call ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr %r58)
  store ptr %r59, ptr %r60
  %r61 = load ptr, ptr %r50
  %r62 = getelementptr inbounds i8, ptr %r61, i64 48
  %r63 = load ptr, ptr %r62
  %r64 = getelementptr inbounds i8, ptr %r63, i64 12
  %r65 = load i32, ptr %r64
  %r66 = zext i32 %r65 to i64
  %r67 = getelementptr inbounds i8, ptr %r63, i64 24
  %r68 = load ptr, ptr %r67
  store i64 0, ptr %r69
  br label %f_c_5
f_c_5:
  %r71 = load i64, ptr %r69
  %r72 = icmp slt i64 %r71, %r66
  br i1 %r72, label %f_b_6, label %f_e_8
f_b_6:
  %r73 = getelementptr inbounds i64, ptr %r68, i64 %r71
  %r74 = load i64, ptr %r73
  %r75 = inttoptr i64 %r74 to ptr
  store ptr %r75, ptr %r70
  %r76 = load ptr, ptr %r5
  %r77 = load ptr, ptr %r70
  call void @bs_inc_rc(ptr %r77)
  %r78 = ptrtoint ptr %r77 to i64
  %r79 = call ptr @bs_list_push(ptr %r76, i64 %r78)
  store ptr %r79, ptr %r5
  br label %f_s_7
f_s_7:
  %r80 = add i64 %r71, 1
  store i64 %r80, ptr %r69
  br label %f_c_5
f_e_8:
  %r81 = load ptr, ptr %r50
  %r82 = getelementptr inbounds i8, ptr %r81, i64 56
  %r83 = load ptr, ptr %r82
  %r84 = getelementptr inbounds i8, ptr %r83, i64 12
  %r85 = load i32, ptr %r84
  %r86 = zext i32 %r85 to i64
  %r87 = getelementptr inbounds i8, ptr %r83, i64 24
  %r88 = load ptr, ptr %r87
  store i64 0, ptr %r89
  br label %f_c_9
f_c_9:
  %r91 = load i64, ptr %r89
  %r92 = icmp slt i64 %r91, %r86
  br i1 %r92, label %f_b_10, label %f_e_12
f_b_10:
  %r93 = getelementptr inbounds i64, ptr %r88, i64 %r91
  %r94 = load i64, ptr %r93
  %r95 = inttoptr i64 %r94 to ptr
  store ptr %r95, ptr %r90
  %r96 = load ptr, ptr %r7
  %r97 = load ptr, ptr %r90
  call void @bs_inc_rc(ptr %r97)
  %r98 = ptrtoint ptr %r97 to i64
  %r99 = call ptr @bs_list_push(ptr %r96, i64 %r98)
  store ptr %r99, ptr %r7
  %r100 = load ptr, ptr %r90
  %r101 = getelementptr inbounds i8, ptr %r100, i64 32
  %r102 = load ptr, ptr %r101
  %r103 = getelementptr inbounds i8, ptr %r102, i64 12
  %r104 = load i32, ptr %r103
  %r105 = zext i32 %r104 to i64
  %r106 = getelementptr inbounds i8, ptr %r102, i64 24
  %r107 = load ptr, ptr %r106
  store i64 0, ptr %r108
  br label %f_c_13
f_c_13:
  %r110 = load i64, ptr %r108
  %r111 = icmp slt i64 %r110, %r105
  br i1 %r111, label %f_b_14, label %f_e_16
f_b_14:
  %r112 = getelementptr inbounds i64, ptr %r107, i64 %r110
  %r113 = load i64, ptr %r112
  %r114 = inttoptr i64 %r113 to ptr
  store ptr %r114, ptr %r109
  %r115 = load ptr, ptr %r90
  %r116 = getelementptr inbounds i8, ptr %r115, i64 24
  %r117 = load ptr, ptr %r116
  %r118 = call ptr @bs_str_concat(ptr %r117, ptr @.str_85)
  %r119 = load ptr, ptr %r109
  %r120 = getelementptr inbounds i8, ptr %r119, i64 16
  %r121 = load ptr, ptr %r120
  %r122 = call ptr @bs_str_concat(ptr %r118, ptr %r121)
  store ptr %r122, ptr %r123
  %r124 = load ptr, ptr %r17
  %r125 = load ptr, ptr %r123
  %r126 = load i64, ptr %r42
  %r127 = call ptr @bs_map_set(ptr %r124, ptr %r125, i64 %r126)
  %r128 = load ptr, ptr %r109
  %r129 = getelementptr inbounds i8, ptr %r128, i64 16
  %r130 = load ptr, ptr %r129
  %r131 = load i64, ptr %r42
  %r132 = call ptr @bs_map_set(ptr %r127, ptr %r130, i64 %r131)
  store ptr %r132, ptr %r17
  %r133 = load ptr, ptr %r35
  %r134 = load ptr, ptr %r123
  %r135 = load ptr, ptr %r90
  %r136 = getelementptr inbounds i8, ptr %r135, i64 24
  %r137 = load ptr, ptr %r136
  call void @bs_inc_rc(ptr %r137)
  %r138 = ptrtoint ptr %r137 to i64
  %r139 = call ptr @bs_map_set(ptr %r133, ptr %r134, i64 %r138)
  %r140 = load ptr, ptr %r109
  %r141 = getelementptr inbounds i8, ptr %r140, i64 16
  %r142 = load ptr, ptr %r141
  %r143 = load ptr, ptr %r90
  %r144 = getelementptr inbounds i8, ptr %r143, i64 24
  %r145 = load ptr, ptr %r144
  call void @bs_inc_rc(ptr %r145)
  %r146 = ptrtoint ptr %r145 to i64
  %r147 = call ptr @bs_map_set(ptr %r139, ptr %r142, i64 %r146)
  store ptr %r147, ptr %r35
  %r148 = load i64, ptr %r42
  %r149 = add i64 %r148, 1
  store i64 %r149, ptr %r42
  br label %f_s_15
f_s_15:
  %r150 = add i64 %r110, 1
  store i64 %r150, ptr %r108
  br label %f_c_13
f_e_16:
  br label %f_s_11
f_s_11:
  %r151 = add i64 %r91, 1
  store i64 %r151, ptr %r89
  br label %f_c_9
f_e_12:
  %r152 = load ptr, ptr %r50
  %r153 = getelementptr inbounds i8, ptr %r152, i64 64
  %r154 = load ptr, ptr %r153
  %r155 = getelementptr inbounds i8, ptr %r154, i64 12
  %r156 = load i32, ptr %r155
  %r157 = zext i32 %r156 to i64
  %r158 = getelementptr inbounds i8, ptr %r154, i64 24
  %r159 = load ptr, ptr %r158
  store i64 0, ptr %r160
  br label %f_c_17
f_c_17:
  %r162 = load i64, ptr %r160
  %r163 = icmp slt i64 %r162, %r157
  br i1 %r163, label %f_b_18, label %f_e_20
f_b_18:
  %r164 = getelementptr inbounds i64, ptr %r159, i64 %r162
  %r165 = load i64, ptr %r164
  %r166 = inttoptr i64 %r165 to ptr
  store ptr %r166, ptr %r161
  %r168 = load ptr, ptr %r161
  %r169 = getelementptr inbounds i8, ptr %r168, i64 16
  %r170 = load i1, ptr %r169
  store i1 %r170, ptr %r167
  br i1 %r170, label %sc_end_22, label %sc_rhs_21
sc_rhs_21:
  %r171 = load ptr, ptr %r50
  %r172 = getelementptr inbounds i8, ptr %r171, i64 16
  %r173 = load ptr, ptr %r172
  %r174 = load ptr, ptr %r1
  %r175 = getelementptr inbounds i8, ptr %r174, i64 16
  %r176 = load ptr, ptr %r175
  %r177 = call i8 @bs_str_eq(ptr %r173, ptr %r176)
  %r178 = icmp ne i8 %r177, 0
  store i1 %r178, ptr %r167
  br label %sc_end_22
sc_end_22:
  %r179 = load i1, ptr %r167
  store i64 0, ptr %r180
  br i1 %r179, label %if_t_23, label %if_e_24
if_t_23:
  %r182 = load ptr, ptr %r50
  %r183 = getelementptr inbounds i8, ptr %r182, i64 16
  %r184 = load ptr, ptr %r183
  %r185 = load ptr, ptr %r2
  %r186 = call i8 @bs_str_eq(ptr %r184, ptr %r185)
  %r187 = icmp ne i8 %r186, 0
  store i1 %r187, ptr %r181
  br i1 %r187, label %sc_rhs_26, label %sc_end_27
sc_rhs_26:
  %r188 = load ptr, ptr %r161
  %r189 = getelementptr inbounds i8, ptr %r188, i64 24
  %r190 = load ptr, ptr %r189
  %r191 = call i8 @bs_str_eq(ptr %r190, ptr @.str_432)
  %r192 = icmp ne i8 %r191, 0
  store i1 %r192, ptr %r181
  br label %sc_end_27
sc_end_27:
  %r193 = load i1, ptr %r181
  store i64 0, ptr %r194
  br i1 %r193, label %if_t_28, label %if_e_29
if_t_28:
  %r195 = ptrtoint ptr @.str_433 to i64
  store i64 %r195, ptr %r194
  br label %if_x_30
if_e_29:
  %r196 = load ptr, ptr %r60
  %r197 = call ptr @bs_str_concat(ptr @.str_434, ptr %r196)
  %r198 = call ptr @bs_str_concat(ptr %r197, ptr @.str_327)
  %r199 = load ptr, ptr %r161
  %r200 = getelementptr inbounds i8, ptr %r199, i64 24
  %r201 = load ptr, ptr %r200
  %r202 = call ptr @bs_str_concat(ptr %r198, ptr %r201)
  %r203 = ptrtoint ptr %r202 to i64
  store i64 %r203, ptr %r194
  br label %if_x_30
if_x_30:
  %r204 = load i64, ptr %r194
  %r205 = inttoptr i64 %r204 to ptr
  store ptr %r205, ptr %r206
  call void @bs_inc_rc(ptr %r205)
  %r207 = load ptr, ptr %r37
  %r208 = load ptr, ptr %r161
  %r209 = getelementptr inbounds i8, ptr %r208, i64 24
  %r210 = load ptr, ptr %r209
  %r211 = load ptr, ptr %r206
  call void @bs_inc_rc(ptr %r211)
  %r212 = ptrtoint ptr %r211 to i64
  %r213 = call ptr @bs_map_set(ptr %r207, ptr %r210, i64 %r212)
  store ptr %r213, ptr %r37
  %r214 = load ptr, ptr %r39
  %r215 = load ptr, ptr %r161
  %r216 = getelementptr inbounds i8, ptr %r215, i64 24
  %r217 = load ptr, ptr %r216
  %r218 = load ptr, ptr %r161
  %r219 = getelementptr inbounds i8, ptr %r218, i64 40
  %r220 = load ptr, ptr %r219
  call void @bs_inc_rc(ptr %r220)
  %r221 = ptrtoint ptr %r220 to i64
  %r222 = call ptr @bs_map_set(ptr %r214, ptr %r217, i64 %r221)
  store ptr %r222, ptr %r39
  %r223 = load ptr, ptr %r41
  %r224 = load ptr, ptr %r161
  %r225 = getelementptr inbounds i8, ptr %r224, i64 24
  %r226 = load ptr, ptr %r225
  %r227 = load ptr, ptr %r161
  %r228 = getelementptr inbounds i8, ptr %r227, i64 32
  %r229 = load ptr, ptr %r228
  call void @bs_inc_rc(ptr %r229)
  %r230 = ptrtoint ptr %r229 to i64
  %r231 = call ptr @bs_map_set(ptr %r223, ptr %r226, i64 %r230)
  store ptr %r231, ptr %r41
  %r232 = load ptr, ptr %r206
  call void @bs_dec_rc(ptr %r232)
  store i64 0, ptr %r180
  br label %if_x_25
if_e_24:
  br label %if_x_25
if_x_25:
  %r233 = load i64, ptr %r180
  br label %f_s_19
f_s_19:
  %r234 = add i64 %r162, 1
  store i64 %r234, ptr %r160
  br label %f_c_17
f_e_20:
  %r235 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r235)
  br label %f_s_3
f_s_3:
  %r236 = add i64 %r51, 1
  store i64 %r236, ptr %r49
  br label %f_c_1
f_e_4:
  %r237 = load ptr, ptr %r1
  %r238 = getelementptr inbounds i8, ptr %r237, i64 16
  %r239 = load ptr, ptr %r238
  %r240 = call ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr %r239)
  store ptr %r240, ptr %r241
  %r242 = call ptr @bs_map_new()
  store ptr %r242, ptr %r243
  %r244 = load ptr, ptr %r1
  %r245 = getelementptr inbounds i8, ptr %r244, i64 64
  %r246 = load ptr, ptr %r245
  %r247 = getelementptr inbounds i8, ptr %r246, i64 12
  %r248 = load i32, ptr %r247
  %r249 = zext i32 %r248 to i64
  %r250 = getelementptr inbounds i8, ptr %r246, i64 24
  %r251 = load ptr, ptr %r250
  store i64 0, ptr %r252
  br label %f_c_31
f_c_31:
  %r254 = load i64, ptr %r252
  %r255 = icmp slt i64 %r254, %r249
  br i1 %r255, label %f_b_32, label %f_e_34
f_b_32:
  %r256 = getelementptr inbounds i64, ptr %r251, i64 %r254
  %r257 = load i64, ptr %r256
  %r258 = inttoptr i64 %r257 to ptr
  store ptr %r258, ptr %r253
  %r260 = load ptr, ptr %r1
  %r261 = getelementptr inbounds i8, ptr %r260, i64 16
  %r262 = load ptr, ptr %r261
  %r263 = load ptr, ptr %r2
  %r264 = call i8 @bs_str_eq(ptr %r262, ptr %r263)
  %r265 = icmp ne i8 %r264, 0
  store i1 %r265, ptr %r259
  br i1 %r265, label %sc_rhs_35, label %sc_end_36
sc_rhs_35:
  %r266 = load ptr, ptr %r253
  %r267 = getelementptr inbounds i8, ptr %r266, i64 24
  %r268 = load ptr, ptr %r267
  %r269 = call i8 @bs_str_eq(ptr %r268, ptr @.str_432)
  %r270 = icmp ne i8 %r269, 0
  store i1 %r270, ptr %r259
  br label %sc_end_36
sc_end_36:
  %r271 = load i1, ptr %r259
  store i64 0, ptr %r272
  br i1 %r271, label %if_t_37, label %if_e_38
if_t_37:
  %r273 = ptrtoint ptr @.str_433 to i64
  store i64 %r273, ptr %r272
  br label %if_x_39
if_e_38:
  %r274 = load ptr, ptr %r241
  %r275 = call ptr @bs_str_concat(ptr @.str_434, ptr %r274)
  %r276 = call ptr @bs_str_concat(ptr %r275, ptr @.str_327)
  %r277 = load ptr, ptr %r253
  %r278 = getelementptr inbounds i8, ptr %r277, i64 24
  %r279 = load ptr, ptr %r278
  %r280 = call ptr @bs_str_concat(ptr %r276, ptr %r279)
  %r281 = ptrtoint ptr %r280 to i64
  store i64 %r281, ptr %r272
  br label %if_x_39
if_x_39:
  %r282 = load i64, ptr %r272
  %r283 = inttoptr i64 %r282 to ptr
  store ptr %r283, ptr %r284
  call void @bs_inc_rc(ptr %r283)
  %r285 = load ptr, ptr %r243
  %r286 = load ptr, ptr %r253
  %r287 = getelementptr inbounds i8, ptr %r286, i64 24
  %r288 = load ptr, ptr %r287
  call void @bs_inc_rc(ptr @.str_435)
  %r289 = ptrtoint ptr @.str_435 to i64
  %r290 = call ptr @bs_map_set(ptr %r285, ptr %r288, i64 %r289)
  store ptr %r290, ptr %r243
  %r291 = load ptr, ptr %r37
  %r292 = load ptr, ptr %r253
  %r293 = getelementptr inbounds i8, ptr %r292, i64 24
  %r294 = load ptr, ptr %r293
  %r295 = load ptr, ptr %r284
  call void @bs_inc_rc(ptr %r295)
  %r296 = ptrtoint ptr %r295 to i64
  %r297 = call ptr @bs_map_set(ptr %r291, ptr %r294, i64 %r296)
  store ptr %r297, ptr %r37
  %r298 = load ptr, ptr %r39
  %r299 = load ptr, ptr %r253
  %r300 = getelementptr inbounds i8, ptr %r299, i64 24
  %r301 = load ptr, ptr %r300
  %r302 = load ptr, ptr %r253
  %r303 = getelementptr inbounds i8, ptr %r302, i64 40
  %r304 = load ptr, ptr %r303
  call void @bs_inc_rc(ptr %r304)
  %r305 = ptrtoint ptr %r304 to i64
  %r306 = call ptr @bs_map_set(ptr %r298, ptr %r301, i64 %r305)
  store ptr %r306, ptr %r39
  %r307 = load ptr, ptr %r41
  %r308 = load ptr, ptr %r253
  %r309 = getelementptr inbounds i8, ptr %r308, i64 24
  %r310 = load ptr, ptr %r309
  %r311 = load ptr, ptr %r253
  %r312 = getelementptr inbounds i8, ptr %r311, i64 32
  %r313 = load ptr, ptr %r312
  call void @bs_inc_rc(ptr %r313)
  %r314 = ptrtoint ptr %r313 to i64
  %r315 = call ptr @bs_map_set(ptr %r307, ptr %r310, i64 %r314)
  store ptr %r315, ptr %r41
  %r316 = load ptr, ptr %r284
  call void @bs_dec_rc(ptr %r316)
  br label %f_s_33
f_s_33:
  %r317 = add i64 %r254, 1
  store i64 %r317, ptr %r252
  br label %f_c_31
f_e_34:
  %r318 = call ptr @bs_list_alloc(i64 0)
  store ptr %r318, ptr %r319
  %r320 = load ptr, ptr %r319
  %r321 = call ptr @bs_fn_core_llvm_policy_bs_emit_runtime_decls()
  call void @bs_inc_rc(ptr %r321)
  %r322 = ptrtoint ptr %r321 to i64
  %r323 = call ptr @bs_list_push(ptr %r320, i64 %r322)
  store ptr %r323, ptr %r319
  %r324 = load ptr, ptr %r37
  %r325 = call ptr @bs_map_keys(ptr %r324)
  %r326 = getelementptr inbounds i8, ptr %r325, i64 12
  %r327 = load i32, ptr %r326
  %r328 = zext i32 %r327 to i64
  %r329 = getelementptr inbounds i8, ptr %r325, i64 24
  %r330 = load ptr, ptr %r329
  store i64 0, ptr %r331
  br label %f_c_40
f_c_40:
  %r333 = load i64, ptr %r331
  %r334 = icmp slt i64 %r333, %r328
  br i1 %r334, label %f_b_41, label %f_e_43
f_b_41:
  %r335 = getelementptr inbounds i64, ptr %r330, i64 %r333
  %r336 = load i64, ptr %r335
  %r337 = inttoptr i64 %r336 to ptr
  store ptr %r337, ptr %r332
  %r338 = load ptr, ptr %r243
  %r339 = load ptr, ptr %r332
  %r340 = call i8 @bs_map_has(ptr %r338, ptr %r339)
  %r341 = icmp ne i8 %r340, 0
  %r343 = xor i1 %r341, true
  store i64 0, ptr %r344
  br i1 %r343, label %if_t_44, label %if_e_45
if_t_44:
  %r345 = load ptr, ptr %r37
  %r346 = load ptr, ptr %r332
  %r347 = call ptr @bs_map_get(ptr %r345, ptr %r346)
  %r348 = getelementptr inbounds i8, ptr %r347, i64 16
  %r349 = load i64, ptr %r348
  %r350 = icmp eq i64 %r349, 0
  br i1 %r350, label %coal_fb_47, label %coal_ok_48
coal_fb_47:
  store ptr @.str_3, ptr %r351
  br label %coal_end_49
coal_ok_48:
  %r352 = getelementptr inbounds i8, ptr %r347, i64 24
  %r353 = load i64, ptr %r352
  %r354 = inttoptr i64 %r353 to ptr
  store ptr %r354, ptr %r351
  br label %coal_end_49
coal_end_49:
  %r355 = load ptr, ptr %r351
  store ptr %r355, ptr %r356
  call void @bs_inc_rc(ptr %r355)
  %r357 = load ptr, ptr %r39
  %r358 = load ptr, ptr %r332
  %r359 = call ptr @bs_map_get(ptr %r357, ptr %r358)
  %r360 = getelementptr inbounds i8, ptr %r359, i64 16
  %r361 = load i64, ptr %r360
  %r362 = icmp eq i64 %r361, 0
  br i1 %r362, label %coal_fb_50, label %coal_ok_51
coal_fb_50:
  store ptr @.str_57, ptr %r363
  br label %coal_end_52
coal_ok_51:
  %r364 = getelementptr inbounds i8, ptr %r359, i64 24
  %r365 = load i64, ptr %r364
  %r366 = inttoptr i64 %r365 to ptr
  store ptr %r366, ptr %r363
  br label %coal_end_52
coal_end_52:
  %r367 = load ptr, ptr %r363
  %r368 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r367)
  store ptr %r368, ptr %r369
  %r370 = load ptr, ptr %r41
  %r371 = load ptr, ptr %r332
  %r372 = call ptr @bs_map_get(ptr %r370, ptr %r371)
  %r373 = getelementptr inbounds i8, ptr %r372, i64 16
  %r374 = load i64, ptr %r373
  %r375 = icmp eq i64 %r374, 0
  br i1 %r375, label %coal_fb_53, label %coal_ok_54
coal_fb_53:
  %r377 = call ptr @bs_list_alloc(i64 0)
  store ptr %r377, ptr %r376
  br label %coal_end_55
coal_ok_54:
  %r378 = getelementptr inbounds i8, ptr %r372, i64 24
  %r379 = load i64, ptr %r378
  %r380 = inttoptr i64 %r379 to ptr
  store ptr %r380, ptr %r376
  br label %coal_end_55
coal_end_55:
  %r381 = load ptr, ptr %r376
  store ptr %r381, ptr %r382
  call void @bs_inc_rc(ptr %r381)
  %r383 = call ptr @bs_list_alloc(i64 0)
  store ptr %r383, ptr %r384
  %r385 = load ptr, ptr %r382
  %r386 = getelementptr inbounds i8, ptr %r385, i64 12
  %r387 = load i32, ptr %r386
  %r388 = zext i32 %r387 to i64
  %r389 = getelementptr inbounds i8, ptr %r385, i64 24
  %r390 = load ptr, ptr %r389
  store i64 0, ptr %r391
  br label %f_c_56
f_c_56:
  %r393 = load i64, ptr %r391
  %r394 = icmp slt i64 %r393, %r388
  br i1 %r394, label %f_b_57, label %f_e_59
f_b_57:
  %r395 = getelementptr inbounds i64, ptr %r390, i64 %r393
  %r396 = load i64, ptr %r395
  %r397 = inttoptr i64 %r396 to ptr
  store ptr %r397, ptr %r392
  %r398 = load ptr, ptr %r384
  %r399 = load ptr, ptr %r392
  %r400 = getelementptr inbounds i8, ptr %r399, i64 24
  %r401 = load ptr, ptr %r400
  %r402 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r401)
  call void @bs_inc_rc(ptr %r402)
  %r403 = ptrtoint ptr %r402 to i64
  %r404 = call ptr @bs_list_push(ptr %r398, i64 %r403)
  store ptr %r404, ptr %r384
  br label %f_s_58
f_s_58:
  %r405 = add i64 %r393, 1
  store i64 %r405, ptr %r391
  br label %f_c_56
f_e_59:
  %r406 = load ptr, ptr %r384
  %r407 = call ptr @bs_list_join(ptr %r406, ptr @.str_7)
  store ptr %r407, ptr %r408
  %r409 = load ptr, ptr %r319
  %r410 = load ptr, ptr %r369
  %r411 = call ptr @bs_str_concat(ptr @.str_436, ptr %r410)
  %r412 = call ptr @bs_str_concat(ptr %r411, ptr @.str_42)
  %r413 = load ptr, ptr %r356
  %r414 = call ptr @bs_str_concat(ptr %r412, ptr %r413)
  %r415 = call ptr @bs_str_concat(ptr %r414, ptr @.str_43)
  %r416 = load ptr, ptr %r408
  %r417 = call ptr @bs_str_concat(ptr %r415, ptr %r416)
  %r418 = call ptr @bs_str_concat(ptr %r417, ptr @.str_12)
  call void @bs_inc_rc(ptr %r418)
  %r419 = ptrtoint ptr %r418 to i64
  %r420 = call ptr @bs_list_push(ptr %r409, i64 %r419)
  store ptr %r420, ptr %r319
  %r421 = load ptr, ptr %r408
  call void @bs_dec_rc(ptr %r421)
  %r422 = load ptr, ptr %r384
  call void @bs_dec_rc(ptr %r422)
  %r423 = load ptr, ptr %r382
  call void @bs_dec_rc(ptr %r423)
  %r424 = load ptr, ptr %r369
  call void @bs_dec_rc(ptr %r424)
  %r425 = load ptr, ptr %r356
  call void @bs_dec_rc(ptr %r425)
  store i64 0, ptr %r344
  br label %if_x_46
if_e_45:
  br label %if_x_46
if_x_46:
  %r426 = load i64, ptr %r344
  br label %f_s_42
f_s_42:
  %r427 = add i64 %r333, 1
  store i64 %r427, ptr %r331
  br label %f_c_40
f_e_43:
  %r428 = call ptr @bs_list_alloc(i64 0)
  store ptr %r428, ptr %r429
  %r430 = call ptr @bs_map_new()
  store ptr %r430, ptr %r431
  store i64 0, ptr %r432
  %r433 = call ptr @bs_list_alloc(i64 0)
  store ptr %r433, ptr %r434
  %r435 = load ptr, ptr %r1
  %r436 = getelementptr inbounds i8, ptr %r435, i64 64
  %r437 = load ptr, ptr %r436
  %r438 = getelementptr inbounds i8, ptr %r437, i64 12
  %r439 = load i32, ptr %r438
  %r440 = zext i32 %r439 to i64
  %r441 = getelementptr inbounds i8, ptr %r437, i64 24
  %r442 = load ptr, ptr %r441
  store i64 0, ptr %r443
  br label %f_c_60
f_c_60:
  %r445 = load i64, ptr %r443
  %r446 = icmp slt i64 %r445, %r440
  br i1 %r446, label %f_b_61, label %f_e_63
f_b_61:
  %r447 = getelementptr inbounds i64, ptr %r442, i64 %r445
  %r448 = load i64, ptr %r447
  %r449 = inttoptr i64 %r448 to ptr
  store ptr %r449, ptr %r444
  %r450 = load ptr, ptr %r37
  %r451 = load ptr, ptr %r444
  %r452 = getelementptr inbounds i8, ptr %r451, i64 24
  %r453 = load ptr, ptr %r452
  %r454 = call ptr @bs_map_get(ptr %r450, ptr %r453)
  %r455 = getelementptr inbounds i8, ptr %r454, i64 16
  %r456 = load i64, ptr %r455
  %r457 = icmp eq i64 %r456, 0
  br i1 %r457, label %coal_fb_64, label %coal_ok_65
coal_fb_64:
  store ptr @.str_433, ptr %r458
  br label %coal_end_66
coal_ok_65:
  %r459 = getelementptr inbounds i8, ptr %r454, i64 24
  %r460 = load i64, ptr %r459
  %r461 = inttoptr i64 %r460 to ptr
  store ptr %r461, ptr %r458
  br label %coal_end_66
coal_end_66:
  %r462 = load ptr, ptr %r458
  store ptr %r462, ptr %r463
  call void @bs_inc_rc(ptr %r462)
  %r464 = load ptr, ptr %r444
  %r465 = getelementptr inbounds i8, ptr %r464, i64 40
  %r466 = load ptr, ptr %r465
  %r467 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r466)
  store ptr %r467, ptr %r468
  %r469 = call ptr @bs_alloc(i32 6, i32 21, i64 168)
  %r470 = getelementptr inbounds i8, ptr %r469, i64 16
  store i64 0, ptr %r470
  %r471 = getelementptr inbounds i8, ptr %r469, i64 24
  store i64 0, ptr %r471
  %r472 = load i64, ptr %r432
  %r473 = getelementptr inbounds i8, ptr %r469, i64 32
  store i64 %r472, ptr %r473
  %r474 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r474)
  %r475 = getelementptr inbounds i8, ptr %r469, i64 40
  store ptr %r474, ptr %r475
  %r476 = load ptr, ptr %r429
  call void @bs_inc_rc(ptr %r476)
  %r477 = getelementptr inbounds i8, ptr %r469, i64 48
  store ptr %r476, ptr %r477
  %r478 = load ptr, ptr %r431
  call void @bs_inc_rc(ptr %r478)
  %r479 = getelementptr inbounds i8, ptr %r469, i64 56
  store ptr %r478, ptr %r479
  %r480 = call ptr @bs_map_new()
  call void @bs_inc_rc(ptr %r480)
  %r481 = getelementptr inbounds i8, ptr %r469, i64 64
  store ptr %r480, ptr %r481
  %r482 = call ptr @bs_map_new()
  call void @bs_inc_rc(ptr %r482)
  %r483 = getelementptr inbounds i8, ptr %r469, i64 72
  store ptr %r482, ptr %r483
  %r484 = call ptr @bs_map_new()
  call void @bs_inc_rc(ptr %r484)
  %r485 = getelementptr inbounds i8, ptr %r469, i64 80
  store ptr %r484, ptr %r485
  %r486 = load ptr, ptr %r468
  call void @bs_inc_rc(ptr %r486)
  %r487 = getelementptr inbounds i8, ptr %r469, i64 88
  store ptr %r486, ptr %r487
  %r488 = getelementptr inbounds i8, ptr %r469, i64 96
  store i1 false, ptr %r488
  %r489 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r489)
  %r490 = getelementptr inbounds i8, ptr %r469, i64 104
  store ptr %r489, ptr %r490
  %r491 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r491)
  %r492 = getelementptr inbounds i8, ptr %r469, i64 112
  store ptr %r491, ptr %r492
  %r493 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r493)
  %r494 = getelementptr inbounds i8, ptr %r469, i64 120
  store ptr %r493, ptr %r494
  %r495 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r495)
  %r496 = getelementptr inbounds i8, ptr %r469, i64 128
  store ptr %r495, ptr %r496
  %r497 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr %r497)
  %r498 = getelementptr inbounds i8, ptr %r469, i64 136
  store ptr %r497, ptr %r498
  %r499 = load ptr, ptr %r17
  call void @bs_inc_rc(ptr %r499)
  %r500 = getelementptr inbounds i8, ptr %r469, i64 144
  store ptr %r499, ptr %r500
  %r501 = load ptr, ptr %r35
  call void @bs_inc_rc(ptr %r501)
  %r502 = getelementptr inbounds i8, ptr %r469, i64 152
  store ptr %r501, ptr %r502
  %r503 = load ptr, ptr %r37
  call void @bs_inc_rc(ptr %r503)
  %r504 = getelementptr inbounds i8, ptr %r469, i64 160
  store ptr %r503, ptr %r504
  %r505 = load ptr, ptr %r39
  call void @bs_inc_rc(ptr %r505)
  %r506 = getelementptr inbounds i8, ptr %r469, i64 168
  store ptr %r505, ptr %r506
  %r507 = load ptr, ptr %r41
  call void @bs_inc_rc(ptr %r507)
  %r508 = getelementptr inbounds i8, ptr %r469, i64 176
  store ptr %r507, ptr %r508
  store ptr %r469, ptr %r509
  %r510 = call ptr @bs_list_alloc(i64 0)
  store ptr %r510, ptr %r511
  %r512 = load ptr, ptr %r444
  %r513 = getelementptr inbounds i8, ptr %r512, i64 32
  %r514 = load ptr, ptr %r513
  %r515 = getelementptr inbounds i8, ptr %r514, i64 12
  %r516 = load i32, ptr %r515
  %r517 = zext i32 %r516 to i64
  %r518 = getelementptr inbounds i8, ptr %r514, i64 24
  %r519 = load ptr, ptr %r518
  store i64 0, ptr %r520
  br label %f_c_67
f_c_67:
  %r522 = load i64, ptr %r520
  %r523 = icmp slt i64 %r522, %r517
  br i1 %r523, label %f_b_68, label %f_e_70
f_b_68:
  %r524 = getelementptr inbounds i64, ptr %r519, i64 %r522
  %r525 = load i64, ptr %r524
  %r526 = inttoptr i64 %r525 to ptr
  store ptr %r526, ptr %r521
  %r527 = load ptr, ptr %r521
  %r528 = getelementptr inbounds i8, ptr %r527, i64 24
  %r529 = load ptr, ptr %r528
  %r530 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r529)
  store ptr %r530, ptr %r531
  %r532 = load ptr, ptr %r521
  %r533 = getelementptr inbounds i8, ptr %r532, i64 16
  %r534 = load ptr, ptr %r533
  %r535 = call ptr @bs_str_concat(ptr @.str_437, ptr %r534)
  store ptr %r535, ptr %r536
  %r537 = load ptr, ptr %r511
  %r538 = load ptr, ptr %r531
  %r539 = call ptr @bs_str_concat(ptr %r538, ptr @.str_40)
  %r540 = load ptr, ptr %r536
  %r541 = call ptr @bs_str_concat(ptr %r539, ptr %r540)
  call void @bs_inc_rc(ptr %r541)
  %r542 = ptrtoint ptr %r541 to i64
  %r543 = call ptr @bs_list_push(ptr %r537, i64 %r542)
  store ptr %r543, ptr %r511
  %r544 = load ptr, ptr %r509
  %r545 = getelementptr inbounds i8, ptr %r544, i64 16
  %r546 = load i64, ptr %r545
  %r547 = add i64 %r546, 1
  store i64 %r547, ptr %r548
  %r549 = load i64, ptr %r548
  %r550 = call ptr @bs_int_to_str(i64 %r549)
  %r551 = call ptr @bs_str_concat(ptr @.str_36, ptr %r550)
  store ptr %r551, ptr %r552
  %r553 = load ptr, ptr %r509
  %r554 = call ptr @bs_record_reuse(ptr %r553, i64 21)
  %r555 = load i64, ptr %r548
  %r556 = getelementptr inbounds i8, ptr %r554, i64 16
  store i64 %r555, ptr %r556
  %r557 = load ptr, ptr %r552
  %r558 = call ptr @bs_str_concat(ptr @.str_70, ptr %r557)
  %r559 = call ptr @bs_str_concat(ptr %r558, ptr @.str_38)
  %r560 = load ptr, ptr %r531
  %r561 = call ptr @bs_str_concat(ptr %r559, ptr %r560)
  %r562 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r554, ptr %r561)
  store ptr %r562, ptr %r509
  %r563 = load ptr, ptr %r509
  %r564 = load ptr, ptr %r531
  %r565 = call ptr @bs_str_concat(ptr @.str_39, ptr %r564)
  %r566 = call ptr @bs_str_concat(ptr %r565, ptr @.str_40)
  %r567 = load ptr, ptr %r536
  %r568 = call ptr @bs_str_concat(ptr %r566, ptr %r567)
  %r569 = call ptr @bs_str_concat(ptr %r568, ptr @.str_84)
  %r570 = load ptr, ptr %r552
  %r571 = call ptr @bs_str_concat(ptr %r569, ptr %r570)
  %r572 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r563, ptr %r571)
  store ptr %r572, ptr %r509
  %r573 = load ptr, ptr %r509
  %r574 = call ptr @bs_record_reuse(ptr %r573, i64 21)
  %r575 = load ptr, ptr %r509
  %r576 = getelementptr inbounds i8, ptr %r575, i64 64
  %r577 = load ptr, ptr %r576
  %r578 = load ptr, ptr %r521
  %r579 = getelementptr inbounds i8, ptr %r578, i64 16
  %r580 = load ptr, ptr %r579
  %r581 = load ptr, ptr %r552
  call void @bs_inc_rc(ptr %r581)
  %r582 = ptrtoint ptr %r581 to i64
  %r583 = call ptr @bs_map_set(ptr %r577, ptr %r580, i64 %r582)
  call void @bs_inc_rc(ptr %r583)
  %r584 = getelementptr inbounds i8, ptr %r574, i64 64
  store ptr %r583, ptr %r584
  %r585 = load ptr, ptr %r509
  %r586 = getelementptr inbounds i8, ptr %r585, i64 72
  %r587 = load ptr, ptr %r586
  %r588 = load ptr, ptr %r521
  %r589 = getelementptr inbounds i8, ptr %r588, i64 16
  %r590 = load ptr, ptr %r589
  %r591 = load ptr, ptr %r531
  call void @bs_inc_rc(ptr %r591)
  %r592 = ptrtoint ptr %r591 to i64
  %r593 = call ptr @bs_map_set(ptr %r587, ptr %r590, i64 %r592)
  call void @bs_inc_rc(ptr %r593)
  %r594 = getelementptr inbounds i8, ptr %r574, i64 72
  store ptr %r593, ptr %r594
  %r595 = load ptr, ptr %r509
  %r596 = getelementptr inbounds i8, ptr %r595, i64 80
  %r597 = load ptr, ptr %r596
  %r598 = load ptr, ptr %r521
  %r599 = getelementptr inbounds i8, ptr %r598, i64 16
  %r600 = load ptr, ptr %r599
  %r601 = load ptr, ptr %r521
  %r602 = getelementptr inbounds i8, ptr %r601, i64 24
  %r603 = load ptr, ptr %r602
  call void @bs_inc_rc(ptr %r603)
  %r604 = ptrtoint ptr %r603 to i64
  %r605 = call ptr @bs_map_set(ptr %r597, ptr %r600, i64 %r604)
  call void @bs_inc_rc(ptr %r605)
  %r606 = getelementptr inbounds i8, ptr %r574, i64 80
  store ptr %r605, ptr %r606
  call void @bs_inc_rc(ptr %r574)
  store ptr %r574, ptr %r509
  %r607 = load ptr, ptr %r531
  call void @bs_dec_rc(ptr %r607)
  br label %f_s_69
f_s_69:
  %r608 = add i64 %r522, 1
  store i64 %r608, ptr %r520
  br label %f_c_67
f_e_70:
  %r609 = load ptr, ptr %r509
  %r610 = load ptr, ptr %r444
  %r611 = getelementptr inbounds i8, ptr %r610, i64 48
  %r612 = load ptr, ptr %r611
  %r613 = call ptr @bs_fn_core_llvm_ir_bs_emit_block(ptr %r609, ptr %r612)
  store ptr %r613, ptr %r614
  %r615 = load ptr, ptr %r614
  %r616 = getelementptr inbounds i8, ptr %r615, i64 16
  %r617 = load ptr, ptr %r616
  call void @bs_inc_rc(ptr %r617)
  store ptr %r617, ptr %r509
  %r618 = load ptr, ptr %r509
  %r619 = getelementptr inbounds i8, ptr %r618, i64 96
  %r620 = load i1, ptr %r619
  %r622 = xor i1 %r620, true
  store i64 0, ptr %r623
  br i1 %r622, label %if_t_71, label %if_e_72
if_t_71:
  %r624 = load ptr, ptr %r509
  %r625 = load ptr, ptr %r614
  %r626 = getelementptr inbounds i8, ptr %r625, i64 24
  %r627 = load ptr, ptr %r626
  %r628 = load ptr, ptr %r614
  %r629 = getelementptr inbounds i8, ptr %r628, i64 32
  %r630 = load ptr, ptr %r629
  %r631 = load ptr, ptr %r468
  %r632 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r624, ptr %r627, ptr %r630, ptr %r631)
  store ptr %r632, ptr %r633
  %r634 = load ptr, ptr %r633
  %r635 = getelementptr inbounds i8, ptr %r634, i64 16
  %r636 = load ptr, ptr %r635
  %r637 = load ptr, ptr %r468
  %r638 = call ptr @bs_str_concat(ptr @.str_406, ptr %r637)
  %r639 = call ptr @bs_str_concat(ptr %r638, ptr @.str_40)
  %r640 = load ptr, ptr %r633
  %r641 = getelementptr inbounds i8, ptr %r640, i64 24
  %r642 = load ptr, ptr %r641
  %r643 = call ptr @bs_str_concat(ptr %r639, ptr %r642)
  %r644 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r636, ptr %r643)
  store ptr %r644, ptr %r509
  %r645 = load ptr, ptr %r633
  call void @bs_dec_rc(ptr %r645)
  store i64 0, ptr %r623
  br label %if_x_73
if_e_72:
  br label %if_x_73
if_x_73:
  %r646 = load i64, ptr %r623
  %r647 = load ptr, ptr %r509
  %r648 = getelementptr inbounds i8, ptr %r647, i64 48
  %r649 = load ptr, ptr %r648
  call void @bs_inc_rc(ptr %r649)
  store ptr %r649, ptr %r429
  %r650 = load ptr, ptr %r509
  %r651 = getelementptr inbounds i8, ptr %r650, i64 56
  %r652 = load ptr, ptr %r651
  call void @bs_inc_rc(ptr %r652)
  store ptr %r652, ptr %r431
  %r653 = load ptr, ptr %r509
  %r654 = getelementptr inbounds i8, ptr %r653, i64 32
  %r655 = load i64, ptr %r654
  store i64 %r655, ptr %r432
  %r656 = load ptr, ptr %r511
  %r657 = call ptr @bs_list_join(ptr %r656, ptr @.str_7)
  store ptr %r657, ptr %r658
  %r659 = call ptr @bs_list_alloc(i64 0)
  store ptr %r659, ptr %r660
  %r661 = call ptr @bs_list_alloc(i64 0)
  store ptr %r661, ptr %r662
  %r663 = load ptr, ptr %r509
  %r664 = getelementptr inbounds i8, ptr %r663, i64 40
  %r665 = load ptr, ptr %r664
  %r666 = getelementptr inbounds i8, ptr %r665, i64 12
  %r667 = load i32, ptr %r666
  %r668 = zext i32 %r667 to i64
  %r669 = getelementptr inbounds i8, ptr %r665, i64 24
  %r670 = load ptr, ptr %r669
  store i64 0, ptr %r671
  br label %f_c_74
f_c_74:
  %r673 = load i64, ptr %r671
  %r674 = icmp slt i64 %r673, %r668
  br i1 %r674, label %f_b_75, label %f_e_77
f_b_75:
  %r675 = getelementptr inbounds i64, ptr %r670, i64 %r673
  %r676 = load i64, ptr %r675
  %r677 = inttoptr i64 %r676 to ptr
  store ptr %r677, ptr %r672
  %r678 = load ptr, ptr %r672
  %r679 = call i8 @bs_str_contains(ptr %r678, ptr @.str_38)
  %r680 = icmp ne i8 %r679, 0
  store i64 0, ptr %r681
  br i1 %r680, label %if_t_78, label %if_e_79
if_t_78:
  %r682 = load ptr, ptr %r660
  %r683 = load ptr, ptr %r672
  call void @bs_inc_rc(ptr %r683)
  %r684 = ptrtoint ptr %r683 to i64
  %r685 = call ptr @bs_list_push(ptr %r682, i64 %r684)
  store ptr %r685, ptr %r660
  store i64 0, ptr %r681
  br label %if_x_80
if_e_79:
  %r686 = load ptr, ptr %r662
  %r687 = load ptr, ptr %r672
  call void @bs_inc_rc(ptr %r687)
  %r688 = ptrtoint ptr %r687 to i64
  %r689 = call ptr @bs_list_push(ptr %r686, i64 %r688)
  store ptr %r689, ptr %r662
  store i64 0, ptr %r681
  br label %if_x_80
if_x_80:
  %r690 = load i64, ptr %r681
  br label %f_s_76
f_s_76:
  %r691 = add i64 %r673, 1
  store i64 %r691, ptr %r671
  br label %f_c_74
f_e_77:
  %r692 = call ptr @bs_list_alloc(i64 0)
  store ptr %r692, ptr %r693
  %r694 = load ptr, ptr %r660
  %r695 = getelementptr inbounds i8, ptr %r694, i64 12
  %r696 = load i32, ptr %r695
  %r697 = zext i32 %r696 to i64
  %r698 = getelementptr inbounds i8, ptr %r694, i64 24
  %r699 = load ptr, ptr %r698
  store i64 0, ptr %r700
  br label %f_c_81
f_c_81:
  %r702 = load i64, ptr %r700
  %r703 = icmp slt i64 %r702, %r697
  br i1 %r703, label %f_b_82, label %f_e_84
f_b_82:
  %r704 = getelementptr inbounds i64, ptr %r699, i64 %r702
  %r705 = load i64, ptr %r704
  %r706 = inttoptr i64 %r705 to ptr
  store ptr %r706, ptr %r701
  %r707 = load ptr, ptr %r693
  %r708 = load ptr, ptr %r701
  call void @bs_inc_rc(ptr %r708)
  %r709 = ptrtoint ptr %r708 to i64
  %r710 = call ptr @bs_list_push(ptr %r707, i64 %r709)
  store ptr %r710, ptr %r693
  br label %f_s_83
f_s_83:
  %r711 = add i64 %r702, 1
  store i64 %r711, ptr %r700
  br label %f_c_81
f_e_84:
  %r712 = load ptr, ptr %r662
  %r713 = getelementptr inbounds i8, ptr %r712, i64 12
  %r714 = load i32, ptr %r713
  %r715 = zext i32 %r714 to i64
  %r716 = getelementptr inbounds i8, ptr %r712, i64 24
  %r717 = load ptr, ptr %r716
  store i64 0, ptr %r718
  br label %f_c_85
f_c_85:
  %r720 = load i64, ptr %r718
  %r721 = icmp slt i64 %r720, %r715
  br i1 %r721, label %f_b_86, label %f_e_88
f_b_86:
  %r722 = getelementptr inbounds i64, ptr %r717, i64 %r720
  %r723 = load i64, ptr %r722
  %r724 = inttoptr i64 %r723 to ptr
  store ptr %r724, ptr %r719
  %r725 = load ptr, ptr %r693
  %r726 = load ptr, ptr %r719
  call void @bs_inc_rc(ptr %r726)
  %r727 = ptrtoint ptr %r726 to i64
  %r728 = call ptr @bs_list_push(ptr %r725, i64 %r727)
  store ptr %r728, ptr %r693
  br label %f_s_87
f_s_87:
  %r729 = add i64 %r720, 1
  store i64 %r729, ptr %r718
  br label %f_c_85
f_e_88:
  %r730 = load ptr, ptr %r693
  %r731 = call ptr @bs_list_join(ptr %r730, ptr @.str_438)
  store ptr %r731, ptr %r732
  %r733 = load ptr, ptr %r434
  %r734 = load ptr, ptr %r468
  %r735 = call ptr @bs_str_concat(ptr @.str_439, ptr %r734)
  %r736 = call ptr @bs_str_concat(ptr %r735, ptr @.str_42)
  %r737 = load ptr, ptr %r463
  %r738 = call ptr @bs_str_concat(ptr %r736, ptr %r737)
  %r739 = call ptr @bs_str_concat(ptr %r738, ptr @.str_43)
  %r740 = load ptr, ptr %r658
  %r741 = call ptr @bs_str_concat(ptr %r739, ptr %r740)
  %r742 = call ptr @bs_str_concat(ptr %r741, ptr @.str_440)
  %r743 = load ptr, ptr %r732
  %r744 = call ptr @bs_str_concat(ptr %r742, ptr %r743)
  %r745 = call ptr @bs_str_concat(ptr %r744, ptr @.str_441)
  call void @bs_inc_rc(ptr %r745)
  %r746 = ptrtoint ptr %r745 to i64
  %r747 = call ptr @bs_list_push(ptr %r733, i64 %r746)
  store ptr %r747, ptr %r434
  %r748 = load ptr, ptr %r732
  call void @bs_dec_rc(ptr %r748)
  %r749 = load ptr, ptr %r693
  call void @bs_dec_rc(ptr %r749)
  %r750 = load ptr, ptr %r662
  call void @bs_dec_rc(ptr %r750)
  %r751 = load ptr, ptr %r660
  call void @bs_dec_rc(ptr %r751)
  %r752 = load ptr, ptr %r658
  call void @bs_dec_rc(ptr %r752)
  %r753 = load ptr, ptr %r614
  call void @bs_dec_rc(ptr %r753)
  %r754 = load ptr, ptr %r511
  call void @bs_dec_rc(ptr %r754)
  %r755 = load ptr, ptr %r509
  call void @bs_dec_rc(ptr %r755)
  %r756 = load ptr, ptr %r468
  call void @bs_dec_rc(ptr %r756)
  %r757 = load ptr, ptr %r463
  call void @bs_dec_rc(ptr %r757)
  br label %f_s_62
f_s_62:
  %r758 = add i64 %r445, 1
  store i64 %r758, ptr %r443
  br label %f_c_60
f_e_63:
  %r759 = load ptr, ptr %r319
  %r760 = call ptr @bs_list_join(ptr %r759, ptr @.str_438)
  store ptr %r760, ptr %r761
  %r762 = load ptr, ptr %r429
  %r763 = call ptr @bs_list_join(ptr %r762, ptr @.str_438)
  store ptr %r763, ptr %r764
  %r765 = load ptr, ptr %r434
  %r766 = call ptr @bs_list_join(ptr %r765, ptr @.str_442)
  store ptr %r766, ptr %r767
  %r768 = load ptr, ptr %r761
  %r769 = call ptr @bs_str_concat(ptr %r768, ptr @.str_442)
  %r770 = load ptr, ptr %r764
  %r771 = call ptr @bs_str_concat(ptr %r769, ptr %r770)
  %r772 = call ptr @bs_str_concat(ptr %r771, ptr @.str_442)
  %r773 = load ptr, ptr %r767
  %r774 = call ptr @bs_str_concat(ptr %r772, ptr %r773)
  %r775 = call ptr @bs_str_concat(ptr %r774, ptr @.str_438)
  %r776 = load ptr, ptr %r767
  %r777 = icmp ne ptr %r776, %r775
  br i1 %r777, label %arc_d_89, label %arc_s_90
arc_d_89:
  call void @bs_dec_rc(ptr %r776)
  br label %arc_s_90
arc_s_90:
  %r778 = load ptr, ptr %r764
  %r779 = icmp ne ptr %r778, %r775
  br i1 %r779, label %arc_d_91, label %arc_s_92
arc_d_91:
  call void @bs_dec_rc(ptr %r778)
  br label %arc_s_92
arc_s_92:
  %r780 = load ptr, ptr %r761
  %r781 = icmp ne ptr %r780, %r775
  br i1 %r781, label %arc_d_93, label %arc_s_94
arc_d_93:
  call void @bs_dec_rc(ptr %r780)
  br label %arc_s_94
arc_s_94:
  %r782 = load ptr, ptr %r434
  %r783 = icmp ne ptr %r782, %r775
  br i1 %r783, label %arc_d_95, label %arc_s_96
arc_d_95:
  call void @bs_dec_rc(ptr %r782)
  br label %arc_s_96
arc_s_96:
  %r784 = load ptr, ptr %r431
  %r785 = icmp ne ptr %r784, %r775
  br i1 %r785, label %arc_d_97, label %arc_s_98
arc_d_97:
  call void @bs_dec_rc(ptr %r784)
  br label %arc_s_98
arc_s_98:
  %r786 = load ptr, ptr %r429
  %r787 = icmp ne ptr %r786, %r775
  br i1 %r787, label %arc_d_99, label %arc_s_100
arc_d_99:
  call void @bs_dec_rc(ptr %r786)
  br label %arc_s_100
arc_s_100:
  %r788 = load ptr, ptr %r319
  %r789 = icmp ne ptr %r788, %r775
  br i1 %r789, label %arc_d_101, label %arc_s_102
arc_d_101:
  call void @bs_dec_rc(ptr %r788)
  br label %arc_s_102
arc_s_102:
  %r790 = load ptr, ptr %r243
  %r791 = icmp ne ptr %r790, %r775
  br i1 %r791, label %arc_d_103, label %arc_s_104
arc_d_103:
  call void @bs_dec_rc(ptr %r790)
  br label %arc_s_104
arc_s_104:
  %r792 = load ptr, ptr %r241
  %r793 = icmp ne ptr %r792, %r775
  br i1 %r793, label %arc_d_105, label %arc_s_106
arc_d_105:
  call void @bs_dec_rc(ptr %r792)
  br label %arc_s_106
arc_s_106:
  %r794 = load ptr, ptr %r41
  %r795 = icmp ne ptr %r794, %r775
  br i1 %r795, label %arc_d_107, label %arc_s_108
arc_d_107:
  call void @bs_dec_rc(ptr %r794)
  br label %arc_s_108
arc_s_108:
  %r796 = load ptr, ptr %r39
  %r797 = icmp ne ptr %r796, %r775
  br i1 %r797, label %arc_d_109, label %arc_s_110
arc_d_109:
  call void @bs_dec_rc(ptr %r796)
  br label %arc_s_110
arc_s_110:
  %r798 = load ptr, ptr %r37
  %r799 = icmp ne ptr %r798, %r775
  br i1 %r799, label %arc_d_111, label %arc_s_112
arc_d_111:
  call void @bs_dec_rc(ptr %r798)
  br label %arc_s_112
arc_s_112:
  %r800 = load ptr, ptr %r35
  %r801 = icmp ne ptr %r800, %r775
  br i1 %r801, label %arc_d_113, label %arc_s_114
arc_d_113:
  call void @bs_dec_rc(ptr %r800)
  br label %arc_s_114
arc_s_114:
  %r802 = load ptr, ptr %r17
  %r803 = icmp ne ptr %r802, %r775
  br i1 %r803, label %arc_d_115, label %arc_s_116
arc_d_115:
  call void @bs_dec_rc(ptr %r802)
  br label %arc_s_116
arc_s_116:
  %r804 = load ptr, ptr %r7
  %r805 = icmp ne ptr %r804, %r775
  br i1 %r805, label %arc_d_117, label %arc_s_118
arc_d_117:
  call void @bs_dec_rc(ptr %r804)
  br label %arc_s_118
arc_s_118:
  %r806 = load ptr, ptr %r5
  %r807 = icmp ne ptr %r806, %r775
  br i1 %r807, label %arc_d_119, label %arc_s_120
arc_d_119:
  call void @bs_dec_rc(ptr %r806)
  br label %arc_s_120
arc_s_120:
  ret ptr %r775
}

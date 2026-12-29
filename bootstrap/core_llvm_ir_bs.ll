; Brainstorm v2 LLVM IR
declare ptr @bs_alloc(i32, i32, i64)
declare void @bs_inc_rc(ptr)
declare void @bs_dec_rc(ptr)
declare ptr @bs_record_reuse(ptr, i64)
declare ptr @bs_enum_new(i64, i64)
declare ptr @bs_list_alloc(i64)
declare ptr @bs_list_push(ptr, i64)
declare ptr @bs_list_join(ptr, ptr)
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
declare ptr @bs_str_split(ptr, ptr)
declare ptr @bs_str_lines(ptr)
declare ptr @bs_str_to_int(ptr)
declare ptr @bs_int_to_str(i64)
declare ptr @bs_bool_to_str(i8)
declare ptr @bs_float_to_str(double)
declare ptr @bs_bytes_from_str(ptr)
declare ptr @bs_map_new()
declare ptr @bs_map_set(ptr, ptr, i64)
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
declare ptr @bs_fs_read(ptr)
declare ptr @bs_fs_write(ptr, ptr)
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
declare void @bs_todo(ptr)
declare double @llvm.sqrt.f64(double)
declare double @llvm.fabs.f64(double)
declare double @llvm.log.f64(double)
declare double @llvm.log2.f64(double)
declare double @llvm.exp.f64(double)
declare ptr @bs_fn_core_editor_bs_auto_imports_for(ptr, ptr, ptr)
declare ptr @bs_fn_core_check_bs_check_modules(ptr, ptr)
declare i64 @bs_fn_core_editor_bs_count_callers(ptr, ptr)
declare i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr)
declare i64 @bs_fn_core_lexer_bs_count_tokens(ptr)
declare ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_policy_ll(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_runtime_decls()
declare ptr @bs_fn_core_test_gen_bs_extract_examples(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_extract_symbol_source(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_format_bs_source(ptr)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr, ptr, i1)
declare ptr @bs_fn_core_editor_bs_impact_symbol_report(ptr, ptr)
declare i1 @bs_fn_core_editor_bs_is_ident_byte(i64)
declare ptr @bs_fn_boundaries_main_bs_join_path(ptr, ptr)
declare ptr @bs_fn_core_tokens_bs_keyword_kind(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr)
declare i64 @bs_main()
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_materialize_map_file(ptr)
declare ptr @bs_fn_core_editor_bs_mod_path_from_rel(ptr)
declare ptr @bs_fn_core_editor_bs_parse_apply_ops(ptr)
declare ptr @bs_fn_core_manifest_bs_parse_manifest(ptr)
declare ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr)
declare ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr, ptr)
declare ptr @bs_fn_core_parser_bs_parse_module_summary(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_rename_in_source(ptr, ptr, ptr)
declare ptr @bs_fn_core_graph_bs_render_module_map(ptr)
declare ptr @bs_fn_core_graph_bs_render_project_map(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_core_bs()
declare ptr @bs_fn_core_editor_bs_scaffold_main_bs()
declare ptr @bs_fn_core_editor_bs_scaffold_toml(ptr)
declare ptr @bs_fn_core_editor_bs_show_symbol_report(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_put(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_rm(ptr, ptr)
declare i1 @bs_fn_core_editor_bs_src_contains_ident(ptr, ptr)
declare ptr @bs_fn_core_lexer_bs_tokenize(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr)

@.str_1 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"List<\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c">\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"int\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Map<\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c",\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"str\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"Option<\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"Result<\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"@.str_1\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"ptr\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"@.str_\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c" = private constant { i64, i32, i32, [\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c" x i8] } { i64 -1, i32 1, i32 \00" }, align 8
@.str_15 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c", [\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c" x i8] c\22\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"\22 }, align 8\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"%r\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"i1\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"i64\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"  \00" }, align 8
@.str_22 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c" = zext i1 \00" }, align 8
@.str_23 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" to i64\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c" = icmp ne i64 \00" }, align 8
@.str_25 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c", 0\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"bool\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"double\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c" = sitofp i64 \00" }, align 8
@.str_29 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" to double\00" }, align 8
@.str_30 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"float\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c" = fptosi double \00" }, align 8
@.str_32 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" = ptrtoint ptr \00" }, align 8
@.str_33 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" = inttoptr i64 \00" }, align 8
@.str_34 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" to ptr\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c" = call ptr @bs_str_concat(ptr \00" }, align 8
@.str_36 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c", ptr \00" }, align 8
@.str_37 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c")\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c".\00" }, align 8
@.str_39 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c" = load \00" }, align 8
@.str_40 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"  %r\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [35 x i8] } { i64 -1, i32 1, i32 34, [35 x i8] c" = getelementptr inbounds i8, ptr \00" }, align 8
@.str_42 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c", i64 \00" }, align 8
@.str_43 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c", ptr %r\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c" = call ptr @bs_int_to_str(i64 \00" }, align 8
@.str_45 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c" to i8\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c" = call ptr @bs_bool_to_str(i8 %r\00" }, align 8
@.str_47 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c" = call ptr @bs_float_to_str(double \00" }, align 8
@.str_48 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c" = call ptr @bs_alloc(i32 7, i32 \00" }, align 8
@.str_49 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c", i64 16\00" }, align 8
@.str_50 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"  store i64 \00" }, align 8
@.str_51 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c"  call void @bs_inc_rc(ptr \00" }, align 8
@.str_52 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Cli\00" }, align 8
@.str_53 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"print\00" }, align 8
@.str_54 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"  call void @bs_cli_print(ptr \00" }, align 8
@.str_55 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"0\00" }, align 8
@.str_56 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Unit\00" }, align 8
@.str_57 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"arg\00" }, align 8
@.str_58 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c" = call ptr @bs_cli_arg(i64 \00" }, align 8
@.str_59 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option<str>\00" }, align 8
@.str_60 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"args\00" }, align 8
@.str_61 = private constant { i64, i32, i32, [27 x i8] } { i64 -1, i32 1, i32 26, [27 x i8] c" = call ptr @bs_cli_args()\00" }, align 8
@.str_62 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"List<str>\00" }, align 8
@.str_63 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"read_stdin\00" }, align 8
@.str_64 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" = call ptr @bs_cli_read_stdin()\00" }, align 8
@.str_65 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"Clock\00" }, align 8
@.str_66 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"now_unix\00" }, align 8
@.str_67 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" = call i64 @bs_clock_now_unix()\00" }, align 8
@.str_68 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"Fs\00" }, align 8
@.str_69 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"exists\00" }, align 8
@.str_70 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"is_dir\00" }, align 8
@.str_71 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_fs_exists\00" }, align 8
@.str_72 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_fs_is_dir\00" }, align 8
@.str_73 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c" = call i8 @\00" }, align 8
@.str_74 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"(ptr \00" }, align 8
@.str_75 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" = icmp ne i8 %r\00" }, align 8
@.str_76 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"read_text\00" }, align 8
@.str_77 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"read_bytes\00" }, align 8
@.str_78 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"list_dir\00" }, align 8
@.str_79 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"mkdir\00" }, align 8
@.str_80 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"remove\00" }, align 8
@.str_81 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"bs_fs_read\00" }, align 8
@.str_82 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"bs_fs_read_bytes\00" }, align 8
@.str_83 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"bs_fs_list_dir\00" }, align 8
@.str_84 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"bs_fs_mkdir\00" }, align 8
@.str_85 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_fs_remove\00" }, align 8
@.str_86 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"Result<str, str>\00" }, align 8
@.str_87 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"Result<Bytes, str>\00" }, align 8
@.str_88 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"Result<List<str>, str>\00" }, align 8
@.str_89 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"Result<Unit, str>\00" }, align 8
@.str_90 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" = call ptr @\00" }, align 8
@.str_91 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"write_text\00" }, align 8
@.str_92 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"write_bytes\00" }, align 8
@.str_93 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"bs_fs_write\00" }, align 8
@.str_94 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"bs_fs_write_bytes\00" }, align 8
@.str_95 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Proc\00" }, align 8
@.str_96 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"exec\00" }, align 8
@.str_97 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c" = call ptr @bs_proc_exec(ptr \00" }, align 8
@.str_98 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Env\00" }, align 8
@.str_99 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"get\00" }, align 8
@.str_100 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c" = call ptr @bs_env_get(ptr \00" }, align 8
@.str_101 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Http\00" }, align 8
@.str_102 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c" = call ptr @bs_http_get(ptr \00" }, align 8
@.str_103 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"post_json\00" }, align 8
@.str_104 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c" = call ptr @bs_http_post_json(ptr \00" }, align 8
@.str_105 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Map\00" }, align 8
@.str_106 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"new\00" }, align 8
@.str_107 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c" = call ptr @bs_map_new()\00" }, align 8
@.str_108 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Map<str, str>\00" }, align 8
@.str_109 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"Crypto\00" }, align 8
@.str_110 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"sha256\00" }, align 8
@.str_111 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c" = call ptr @bs_sha256(ptr \00" }, align 8
@.str_112 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"len\00" }, align 8
@.str_113 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c" = call i64 @bs_map_len(ptr \00" }, align 8
@.str_114 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c", i64 12\00" }, align 8
@.str_115 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c" = load i32, ptr %r\00" }, align 8
@.str_116 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c" = zext i32 %r\00" }, align 8
@.str_117 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"byte_at\00" }, align 8
@.str_118 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c" = add i64 \00" }, align 8
@.str_119 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c", 16\00" }, align 8
@.str_120 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c", i64 %r\00" }, align 8
@.str_121 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c" = load i8, ptr %r\00" }, align 8
@.str_122 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" = zext i8 %r\00" }, align 8
@.str_123 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"trim\00" }, align 8
@.str_124 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_upper\00" }, align 8
@.str_125 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"to_lower\00" }, align 8
@.str_126 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"lines\00" }, align 8
@.str_127 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"to_int\00" }, align 8
@.str_128 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"keys\00" }, align 8
@.str_129 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"bs_str_trim\00" }, align 8
@.str_130 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_str_upper\00" }, align 8
@.str_131 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_str_lower\00" }, align 8
@.str_132 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_str_lines\00" }, align 8
@.str_133 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"bs_str_to_int\00" }, align 8
@.str_134 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"bs_map_keys\00" }, align 8
@.str_135 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"Option<int>\00" }, align 8
@.str_136 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"contains\00" }, align 8
@.str_137 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"starts_with\00" }, align 8
@.str_138 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"ends_with\00" }, align 8
@.str_139 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"has\00" }, align 8
@.str_140 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"bs_str_contains\00" }, align 8
@.str_141 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"bs_str_starts_with\00" }, align 8
@.str_142 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"bs_str_ends_with\00" }, align 8
@.str_143 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"bs_map_has\00" }, align 8
@.str_144 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"split\00" }, align 8
@.str_145 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"join\00" }, align 8
@.str_146 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_str_split\00" }, align 8
@.str_147 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"bs_list_join\00" }, align 8
@.str_148 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"bs_map_get\00" }, align 8
@.str_149 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"push\00" }, align 8
@.str_150 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c" = call ptr @bs_list_push(ptr \00" }, align 8
@.str_151 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"set\00" }, align 8
@.str_152 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c" = call ptr @bs_map_set(ptr \00" }, align 8
@.str_153 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"slice\00" }, align 8
@.str_154 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c" = call ptr @bs_str_slice(ptr \00" }, align 8
@.str_155 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"replace\00" }, align 8
@.str_156 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" = call ptr @bs_str_replace(ptr \00" }, align 8
@.str_157 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"todo\00" }, align 8
@.str_158 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"not yet implemented\00" }, align 8
@.str_159 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c"  call void @bs_todo(ptr \00" }, align 8
@.str_160 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c" \00" }, align 8
@.str_161 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c", \00" }, align 8
@.str_162 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c" = call \00" }, align 8
@.str_163 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c" @\00" }, align 8
@.str_164 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"(\00" }, align 8
@.str_165 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"  br label %\00" }, align 8
@.str_166 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"_\00" }, align 8
@.str_167 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"m_arm_\00" }, align 8
@.str_168 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"m_next_\00" }, align 8
@.str_169 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\22\00" }, align 8
@.str_170 = private constant { i64, i32, i32, [27 x i8] } { i64 -1, i32 1, i32 26, [27 x i8] c" = call i8 @bs_str_eq(ptr \00" }, align 8
@.str_171 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"  br i1 %r\00" }, align 8
@.str_172 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c", label %\00" }, align 8
@.str_173 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c" = icmp eq i64 \00" }, align 8
@.str_174 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c" = load i64, ptr %r\00" }, align 8
@.str_175 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c" = icmp eq i64 %r\00" }, align 8
@.str_176 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c":\00" }, align 8
@.str_177 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" = alloca \00" }, align 8
@.str_178 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"  store \00" }, align 8
@.str_179 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"true\00" }, align 8
@.str_180 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"false\00" }, align 8
@.str_181 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"!\00" }, align 8
@.str_182 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" = xor i1 \00" }, align 8
@.str_183 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c", true\00" }, align 8
@.str_184 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c" = fneg double \00" }, align 8
@.str_185 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c" = sub i64 0, \00" }, align 8
@.str_186 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"&&\00" }, align 8
@.str_187 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"||\00" }, align 8
@.str_188 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c" = alloca i1\00" }, align 8
@.str_189 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"  store i1 \00" }, align 8
@.str_190 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"sc_rhs_\00" }, align 8
@.str_191 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"sc_end_\00" }, align 8
@.str_192 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"  br i1 \00" }, align 8
@.str_193 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" = load i1, ptr \00" }, align 8
@.str_194 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"+\00" }, align 8
@.str_195 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"==\00" }, align 8
@.str_196 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"!=\00" }, align 8
@.str_197 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"ne\00" }, align 8
@.str_198 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"eq\00" }, align 8
@.str_199 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c" = icmp \00" }, align 8
@.str_200 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c" i8 %r\00" }, align 8
@.str_201 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"<\00" }, align 8
@.str_202 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"<=\00" }, align 8
@.str_203 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c">=\00" }, align 8
@.str_204 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"fadd double\00" }, align 8
@.str_205 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"-\00" }, align 8
@.str_206 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"fsub double\00" }, align 8
@.str_207 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"*\00" }, align 8
@.str_208 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"fmul double\00" }, align 8
@.str_209 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"/\00" }, align 8
@.str_210 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"fdiv double\00" }, align 8
@.str_211 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"fcmp oeq double\00" }, align 8
@.str_212 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"fcmp one double\00" }, align 8
@.str_213 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"fcmp olt double\00" }, align 8
@.str_214 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"fcmp ole double\00" }, align 8
@.str_215 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"fcmp ogt double\00" }, align 8
@.str_216 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"fcmp oge double\00" }, align 8
@.str_217 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"add i64\00" }, align 8
@.str_218 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"sub i64\00" }, align 8
@.str_219 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"mul i64\00" }, align 8
@.str_220 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"sdiv i64\00" }, align 8
@.str_221 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"%\00" }, align 8
@.str_222 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"srem i64\00" }, align 8
@.str_223 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"&\00" }, align 8
@.str_224 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"and i64\00" }, align 8
@.str_225 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"|\00" }, align 8
@.str_226 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"or i64\00" }, align 8
@.str_227 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"^\00" }, align 8
@.str_228 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"xor i64\00" }, align 8
@.str_229 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"<<\00" }, align 8
@.str_230 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"shl i64\00" }, align 8
@.str_231 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c">>\00" }, align 8
@.str_232 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"ashr i64\00" }, align 8
@.str_233 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"icmp eq \00" }, align 8
@.str_234 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"icmp ne \00" }, align 8
@.str_235 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"icmp slt i64\00" }, align 8
@.str_236 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"icmp sle i64\00" }, align 8
@.str_237 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"icmp sgt i64\00" }, align 8
@.str_238 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"icmp sge i64\00" }, align 8
@.str_239 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c" = \00" }, align 8
@.str_240 = private constant { i64, i32, i32, [32 x i8] } { i64 -1, i32 1, i32 31, [32 x i8] c" = call ptr @bs_list_alloc(i64 \00" }, align 8
@.str_241 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c", i64 24\00" }, align 8
@.str_242 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c" = load ptr, ptr %r\00" }, align 8
@.str_243 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c" = getelementptr inbounds i64, ptr \00" }, align 8
@.str_244 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c" = getelementptr inbounds i64, ptr %r\00" }, align 8
@.str_245 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c" = call ptr @bs_alloc(i32 6, i32 \00" }, align 8
@.str_246 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c" = call ptr @bs_record_reuse(ptr \00" }, align 8
@.str_247 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"coal_fb_\00" }, align 8
@.str_248 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"coal_ok_\00" }, align 8
@.str_249 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"coal_end_\00" }, align 8
@.str_250 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"if_t_\00" }, align 8
@.str_251 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"if_e_\00" }, align 8
@.str_252 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"if_x_\00" }, align 8
@.str_253 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" = alloca i64\00" }, align 8
@.str_254 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"  store i64 0, ptr \00" }, align 8
@.str_255 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c" = load i64, ptr \00" }, align 8
@.str_256 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"m_end_\00" }, align 8
@.str_257 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"  ret \00" }, align 8
@.str_258 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"w_c_\00" }, align 8
@.str_259 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"w_b_\00" }, align 8
@.str_260 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"w_e_\00" }, align 8
@.str_261 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"f_c_\00" }, align 8
@.str_262 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"f_b_\00" }, align 8
@.str_263 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"f_s_\00" }, align 8
@.str_264 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"f_e_\00" }, align 8
@.str_265 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"  store i64 0, ptr %r\00" }, align 8
@.str_266 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c" = icmp slt i64 %r\00" }, align 8
@.str_267 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c", %r\00" }, align 8
@.str_268 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c" = add i64 %r\00" }, align 8
@.str_269 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c", 1\00" }, align 8
@.str_270 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"  store i64 %r\00" }, align 8
@.str_271 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"None\00" }, align 8
@.str_272 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"Some\00" }, align 8
@.str_273 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"Err\00" }, align 8
@.str_274 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"Ok\00" }, align 8
@.str_275 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"Option\00" }, align 8
@.str_276 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"Result\00" }, align 8
@.str_277 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"main\00" }, align 8
@.str_278 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"bs_main\00" }, align 8
@.str_279 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"bs_fn_\00" }, align 8
@.str_280 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"1\00" }, align 8
@.str_281 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"declare \00" }, align 8
@.str_282 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"%arg_\00" }, align 8
@.str_283 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8
@.str_284 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"define \00" }, align 8
@.str_285 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c") {\0Aentry:\0A\00" }, align 8
@.str_286 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"\0A}\00" }, align 8
@.str_287 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"\0A\0A\00" }, align 8


define ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %arg_ctx, ptr %arg_line) {
entry:
  %r1 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_line, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r3
  %r5 = icmp eq i64 %r4, 1
  br i1 %r5, label %reuse_fast_1, label %reuse_slow_2
reuse_fast_1:
  br label %reuse_done_3
reuse_slow_2:
  %r6 = call ptr @bs_record_reuse(ptr %r3, i64 20)
  br label %reuse_done_3
reuse_done_3:
  %r7 = phi ptr [ %r3, %reuse_fast_1 ], [ %r6, %reuse_slow_2 ]
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr i8, ptr %r8, i64 40
  %r10 = load ptr, ptr %r9
  %r11 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r11)
  %r12 = ptrtoint ptr %r11 to i64
  %r13 = call ptr @bs_list_push(ptr %r10, i64 %r12)
  call void @bs_inc_rc(ptr %r13)
  %r14 = getelementptr i8, ptr %r7, i64 40
  store ptr %r13, ptr %r14
  ret ptr %r7
}

define ptr @bs_fn_core_llvm_ir_bs_list_elem_ty(ptr %arg_ty) {
entry:
  %r1 = alloca ptr
  store ptr %arg_ty, ptr %r1
  %r2 = alloca i1
  %r3 = load ptr, ptr %r1
  %r4 = call i8 @bs_str_starts_with(ptr %r3, ptr @.str_1)
  %r5 = icmp ne i8 %r4, 0
  store i1 %r5, ptr %r2
  br i1 %r5, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r6 = load ptr, ptr %r1
  %r7 = call i8 @bs_str_ends_with(ptr %r6, ptr @.str_2)
  %r8 = icmp ne i8 %r7, 0
  store i1 %r8, ptr %r2
  br label %sc_end_2
sc_end_2:
  %r9 = load i1, ptr %r2
  %r10 = alloca i64
  br i1 %r9, label %if_then_3, label %if_else_4
if_then_3:
  %r11 = load ptr, ptr %r1
  %r12 = load ptr, ptr %r1
  %r13 = getelementptr i8, ptr %r12, i64 12
  %r14 = load i32, ptr %r13
  %r15 = zext i32 %r14 to i64
  %r16 = sub i64 %r15, 1
  %r17 = call ptr @bs_str_slice(ptr %r11, i64 5, i64 %r16)
  ret ptr %r17
if_else_4:
  store i64 0, ptr %r10
  br label %if_end_5
if_end_5:
  %r18 = load i64, ptr %r10
  ret ptr @.str_3
}

define ptr @bs_fn_core_llvm_ir_bs_map_val_ty(ptr %arg_ty) {
entry:
  %r1 = alloca ptr
  store ptr %arg_ty, ptr %r1
  %r2 = alloca i1
  %r3 = load ptr, ptr %r1
  %r4 = call i8 @bs_str_starts_with(ptr %r3, ptr @.str_4)
  %r5 = icmp ne i8 %r4, 0
  store i1 %r5, ptr %r2
  br i1 %r5, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r6 = load ptr, ptr %r1
  %r7 = call i8 @bs_str_ends_with(ptr %r6, ptr @.str_2)
  %r8 = icmp ne i8 %r7, 0
  store i1 %r8, ptr %r2
  br label %sc_end_2
sc_end_2:
  %r9 = load i1, ptr %r2
  %r10 = alloca i64
  br i1 %r9, label %if_then_3, label %if_else_4
if_then_3:
  %r11 = load ptr, ptr %r1
  %r12 = load ptr, ptr %r1
  %r13 = getelementptr i8, ptr %r12, i64 12
  %r14 = load i32, ptr %r13
  %r15 = zext i32 %r14 to i64
  %r16 = sub i64 %r15, 1
  %r17 = call ptr @bs_str_slice(ptr %r11, i64 4, i64 %r16)
  %r18 = alloca ptr
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r18
  %r20 = call ptr @bs_str_split(ptr %r19, ptr @.str_5)
  %r21 = alloca ptr
  store ptr %r20, ptr %r21
  %r22 = load ptr, ptr %r21
  %r23 = getelementptr i8, ptr %r22, i64 12
  %r24 = load i32, ptr %r23
  %r25 = zext i32 %r24 to i64
  %r26 = icmp sge i64 %r25, 2
  %r27 = alloca i64
  br i1 %r26, label %if_then_6, label %if_else_7
if_then_6:
  %r28 = load ptr, ptr %r21
  %r29 = getelementptr inbounds i8, ptr %r28, i64 24
  %r30 = load ptr, ptr %r29
  %r31 = getelementptr inbounds i64, ptr %r30, i64 1
  %r32 = load i64, ptr %r31
  %r33 = inttoptr i64 %r32 to ptr
  %r34 = call ptr @bs_str_trim(ptr %r33)
  %r35 = load ptr, ptr %r21
  %r36 = icmp ne ptr %r35, %r34
  br i1 %r36, label %drop_9, label %skip_drop_10
drop_9:
  call void @bs_dec_rc(ptr %r35)
  br label %skip_drop_10
skip_drop_10:
  %r37 = load ptr, ptr %r18
  %r38 = icmp ne ptr %r37, %r34
  br i1 %r38, label %drop_11, label %skip_drop_12
drop_11:
  call void @bs_dec_rc(ptr %r37)
  br label %skip_drop_12
skip_drop_12:
  ret ptr %r34
if_else_7:
  store i64 0, ptr %r27
  br label %if_end_8
if_end_8:
  %r39 = load i64, ptr %r27
  %r40 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r40)
  %r41 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r41)
  store i64 %r39, ptr %r10
  br label %if_end_5
if_else_4:
  store i64 0, ptr %r10
  br label %if_end_5
if_end_5:
  %r42 = load i64, ptr %r10
  ret ptr @.str_6
}

define ptr @bs_fn_core_llvm_ir_bs_opt_res_inner(ptr %arg_ty) {
entry:
  %r1 = alloca ptr
  store ptr %arg_ty, ptr %r1
  %r2 = alloca i1
  %r3 = load ptr, ptr %r1
  %r4 = call i8 @bs_str_starts_with(ptr %r3, ptr @.str_7)
  %r5 = icmp ne i8 %r4, 0
  store i1 %r5, ptr %r2
  br i1 %r5, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r6 = load ptr, ptr %r1
  %r7 = call i8 @bs_str_ends_with(ptr %r6, ptr @.str_2)
  %r8 = icmp ne i8 %r7, 0
  store i1 %r8, ptr %r2
  br label %sc_end_2
sc_end_2:
  %r9 = load i1, ptr %r2
  %r10 = alloca i64
  br i1 %r9, label %if_then_3, label %if_else_4
if_then_3:
  %r11 = load ptr, ptr %r1
  %r12 = load ptr, ptr %r1
  %r13 = getelementptr i8, ptr %r12, i64 12
  %r14 = load i32, ptr %r13
  %r15 = zext i32 %r14 to i64
  %r16 = sub i64 %r15, 1
  %r17 = call ptr @bs_str_slice(ptr %r11, i64 7, i64 %r16)
  ret ptr %r17
if_else_4:
  store i64 0, ptr %r10
  br label %if_end_5
if_end_5:
  %r18 = load i64, ptr %r10
  %r19 = alloca i1
  %r20 = load ptr, ptr %r1
  %r21 = call i8 @bs_str_starts_with(ptr %r20, ptr @.str_8)
  %r22 = icmp ne i8 %r21, 0
  store i1 %r22, ptr %r19
  br i1 %r22, label %sc_rhs_6, label %sc_end_7
sc_rhs_6:
  %r23 = load ptr, ptr %r1
  %r24 = call i8 @bs_str_ends_with(ptr %r23, ptr @.str_2)
  %r25 = icmp ne i8 %r24, 0
  store i1 %r25, ptr %r19
  br label %sc_end_7
sc_end_7:
  %r26 = load i1, ptr %r19
  %r27 = alloca i64
  br i1 %r26, label %if_then_8, label %if_else_9
if_then_8:
  %r28 = load ptr, ptr %r1
  %r29 = load ptr, ptr %r1
  %r30 = getelementptr i8, ptr %r29, i64 12
  %r31 = load i32, ptr %r30
  %r32 = zext i32 %r31 to i64
  %r33 = sub i64 %r32, 1
  %r34 = call ptr @bs_str_slice(ptr %r28, i64 7, i64 %r33)
  %r35 = alloca ptr
  store ptr %r34, ptr %r35
  %r36 = load ptr, ptr %r35
  %r37 = call ptr @bs_str_split(ptr %r36, ptr @.str_5)
  %r38 = alloca ptr
  store ptr %r37, ptr %r38
  %r39 = load ptr, ptr %r38
  %r40 = getelementptr i8, ptr %r39, i64 12
  %r41 = load i32, ptr %r40
  %r42 = zext i32 %r41 to i64
  %r43 = icmp sge i64 %r42, 1
  %r44 = alloca i64
  br i1 %r43, label %if_then_11, label %if_else_12
if_then_11:
  %r45 = load ptr, ptr %r38
  %r46 = getelementptr inbounds i8, ptr %r45, i64 24
  %r47 = load ptr, ptr %r46
  %r48 = getelementptr inbounds i64, ptr %r47, i64 0
  %r49 = load i64, ptr %r48
  %r50 = inttoptr i64 %r49 to ptr
  %r51 = call ptr @bs_str_trim(ptr %r50)
  %r52 = load ptr, ptr %r38
  %r53 = icmp ne ptr %r52, %r51
  br i1 %r53, label %drop_14, label %skip_drop_15
drop_14:
  call void @bs_dec_rc(ptr %r52)
  br label %skip_drop_15
skip_drop_15:
  %r54 = load ptr, ptr %r35
  %r55 = icmp ne ptr %r54, %r51
  br i1 %r55, label %drop_16, label %skip_drop_17
drop_16:
  call void @bs_dec_rc(ptr %r54)
  br label %skip_drop_17
skip_drop_17:
  ret ptr %r51
if_else_12:
  store i64 0, ptr %r44
  br label %if_end_13
if_end_13:
  %r56 = load i64, ptr %r44
  %r57 = load ptr, ptr %r38
  call void @bs_dec_rc(ptr %r57)
  %r58 = load ptr, ptr %r35
  call void @bs_dec_rc(ptr %r58)
  store i64 %r56, ptr %r27
  br label %if_end_10
if_else_9:
  store i64 0, ptr %r27
  br label %if_end_10
if_end_10:
  %r59 = load i64, ptr %r27
  ret ptr @.str_6
}

define ptr @bs_fn_core_llvm_ir_bs_find_type_def(ptr %arg_types, ptr %arg_name) {
entry:
  %r1 = alloca ptr
  store ptr %arg_types, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_name, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 12
  %r5 = load i32, ptr %r4
  %r6 = zext i32 %r5 to i64
  %r7 = getelementptr inbounds i8, ptr %r3, i64 24
  %r8 = load ptr, ptr %r7
  %r9 = alloca i64
  store i64 0, ptr %r9
  %r10 = alloca ptr
  br label %for_cond_1
for_cond_1:
  %r11 = load i64, ptr %r9
  %r12 = icmp slt i64 %r11, %r6
  br i1 %r12, label %for_body_2, label %for_end_4
for_body_2:
  %r13 = getelementptr inbounds i64, ptr %r8, i64 %r11
  %r14 = load i64, ptr %r13
  %r15 = inttoptr i64 %r14 to ptr
  store ptr %r15, ptr %r10
  %r16 = load ptr, ptr %r10
  %r17 = getelementptr i8, ptr %r16, i64 24
  %r18 = load ptr, ptr %r17
  %r19 = load ptr, ptr %r2
  %r20 = call i8 @bs_str_eq(ptr %r18, ptr %r19)
  %r21 = icmp ne i8 %r20, 0
  %r22 = alloca i64
  br i1 %r21, label %if_then_5, label %if_else_6
if_then_5:
  %r23 = load ptr, ptr %r10
  %r24 = getelementptr i8, ptr %r23, i64 32
  %r25 = load ptr, ptr %r24
  call void @bs_inc_rc(ptr %r25)
  ret ptr %r25
if_else_6:
  store i64 0, ptr %r22
  br label %if_end_7
if_end_7:
  %r26 = load i64, ptr %r22
  br label %for_step_3
for_step_3:
  %r27 = add i64 %r11, 1
  store i64 %r27, ptr %r9
  br label %for_cond_1
for_end_4:
  %r28 = call ptr @bs_list_alloc(i64 0)
  ret ptr %r28
}

define i64 @bs_fn_core_llvm_ir_bs_find_field_idx(ptr %arg_fields, ptr %arg_fname) {
entry:
  %r1 = alloca ptr
  store ptr %arg_fields, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_fname, ptr %r2
  %r3 = alloca i64
  store i64 0, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds i8, ptr %r4, i64 12
  %r6 = load i32, ptr %r5
  %r7 = zext i32 %r6 to i64
  %r8 = getelementptr inbounds i8, ptr %r4, i64 24
  %r9 = load ptr, ptr %r8
  %r10 = alloca i64
  store i64 0, ptr %r10
  %r11 = alloca ptr
  br label %for_cond_1
for_cond_1:
  %r12 = load i64, ptr %r10
  %r13 = icmp slt i64 %r12, %r7
  br i1 %r13, label %for_body_2, label %for_end_4
for_body_2:
  %r14 = getelementptr inbounds i64, ptr %r9, i64 %r12
  %r15 = load i64, ptr %r14
  %r16 = inttoptr i64 %r15 to ptr
  store ptr %r16, ptr %r11
  %r17 = load ptr, ptr %r11
  %r18 = getelementptr i8, ptr %r17, i64 16
  %r19 = load ptr, ptr %r18
  %r20 = load ptr, ptr %r2
  %r21 = call i8 @bs_str_eq(ptr %r19, ptr %r20)
  %r22 = icmp ne i8 %r21, 0
  %r23 = alloca i64
  br i1 %r22, label %if_then_5, label %if_else_6
if_then_5:
  %r24 = load i64, ptr %r3
  ret i64 %r24
if_else_6:
  store i64 0, ptr %r23
  br label %if_end_7
if_end_7:
  %r25 = load i64, ptr %r23
  %r26 = load i64, ptr %r3
  %r27 = add i64 %r26, 1
  store i64 %r27, ptr %r3
  br label %for_step_3
for_step_3:
  %r28 = add i64 %r12, 1
  store i64 %r28, ptr %r10
  br label %for_cond_1
for_end_4:
  ret i64 0
}

define ptr @bs_fn_core_llvm_ir_bs_find_field_ty(ptr %arg_fields, ptr %arg_fname) {
entry:
  %r1 = alloca ptr
  store ptr %arg_fields, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_fname, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 12
  %r5 = load i32, ptr %r4
  %r6 = zext i32 %r5 to i64
  %r7 = getelementptr inbounds i8, ptr %r3, i64 24
  %r8 = load ptr, ptr %r7
  %r9 = alloca i64
  store i64 0, ptr %r9
  %r10 = alloca ptr
  br label %for_cond_1
for_cond_1:
  %r11 = load i64, ptr %r9
  %r12 = icmp slt i64 %r11, %r6
  br i1 %r12, label %for_body_2, label %for_end_4
for_body_2:
  %r13 = getelementptr inbounds i64, ptr %r8, i64 %r11
  %r14 = load i64, ptr %r13
  %r15 = inttoptr i64 %r14 to ptr
  store ptr %r15, ptr %r10
  %r16 = load ptr, ptr %r10
  %r17 = getelementptr i8, ptr %r16, i64 16
  %r18 = load ptr, ptr %r17
  %r19 = load ptr, ptr %r2
  %r20 = call i8 @bs_str_eq(ptr %r18, ptr %r19)
  %r21 = icmp ne i8 %r20, 0
  %r22 = alloca i64
  br i1 %r21, label %if_then_5, label %if_else_6
if_then_5:
  %r23 = load ptr, ptr %r10
  %r24 = getelementptr i8, ptr %r23, i64 24
  %r25 = load ptr, ptr %r24
  call void @bs_inc_rc(ptr %r25)
  ret ptr %r25
if_else_6:
  store i64 0, ptr %r22
  br label %if_end_7
if_end_7:
  %r26 = load i64, ptr %r22
  br label %for_step_3
for_step_3:
  %r27 = add i64 %r11, 1
  store i64 %r27, ptr %r9
  br label %for_cond_1
for_end_4:
  ret ptr @.str_3
}

define ptr @bs_fn_core_llvm_ir_bs_find_variant_payload(ptr %arg_enums, ptr %arg_ename, ptr %arg_vname) {
entry:
  %r1 = alloca ptr
  store ptr %arg_enums, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_ename, ptr %r2
  %r3 = alloca ptr
  store ptr %arg_vname, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds i8, ptr %r4, i64 12
  %r6 = load i32, ptr %r5
  %r7 = zext i32 %r6 to i64
  %r8 = getelementptr inbounds i8, ptr %r4, i64 24
  %r9 = load ptr, ptr %r8
  %r10 = alloca i64
  store i64 0, ptr %r10
  %r11 = alloca ptr
  br label %for_cond_1
for_cond_1:
  %r12 = load i64, ptr %r10
  %r13 = icmp slt i64 %r12, %r7
  br i1 %r13, label %for_body_2, label %for_end_4
for_body_2:
  %r14 = getelementptr inbounds i64, ptr %r9, i64 %r12
  %r15 = load i64, ptr %r14
  %r16 = inttoptr i64 %r15 to ptr
  store ptr %r16, ptr %r11
  %r17 = alloca i1
  %r18 = load ptr, ptr %r2
  %r19 = call i8 @bs_str_eq(ptr %r18, ptr @.str_9)
  %r20 = icmp ne i8 %r19, 0
  store i1 %r20, ptr %r17
  br i1 %r20, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r21 = load ptr, ptr %r11
  %r22 = getelementptr i8, ptr %r21, i64 24
  %r23 = load ptr, ptr %r22
  %r24 = load ptr, ptr %r2
  %r25 = call i8 @bs_str_eq(ptr %r23, ptr %r24)
  %r26 = icmp ne i8 %r25, 0
  store i1 %r26, ptr %r17
  br label %sc_end_6
sc_end_6:
  %r27 = load i1, ptr %r17
  %r28 = alloca i64
  br i1 %r27, label %if_then_7, label %if_else_8
if_then_7:
  %r29 = load ptr, ptr %r11
  %r30 = getelementptr i8, ptr %r29, i64 32
  %r31 = load ptr, ptr %r30
  %r32 = getelementptr inbounds i8, ptr %r31, i64 12
  %r33 = load i32, ptr %r32
  %r34 = zext i32 %r33 to i64
  %r35 = getelementptr inbounds i8, ptr %r31, i64 24
  %r36 = load ptr, ptr %r35
  %r37 = alloca i64
  store i64 0, ptr %r37
  %r38 = alloca ptr
  br label %for_cond_10
for_cond_10:
  %r39 = load i64, ptr %r37
  %r40 = icmp slt i64 %r39, %r34
  br i1 %r40, label %for_body_11, label %for_end_13
for_body_11:
  %r41 = getelementptr inbounds i64, ptr %r36, i64 %r39
  %r42 = load i64, ptr %r41
  %r43 = inttoptr i64 %r42 to ptr
  store ptr %r43, ptr %r38
  %r44 = load ptr, ptr %r38
  %r45 = getelementptr i8, ptr %r44, i64 16
  %r46 = load ptr, ptr %r45
  %r47 = load ptr, ptr %r3
  %r48 = call i8 @bs_str_eq(ptr %r46, ptr %r47)
  %r49 = icmp ne i8 %r48, 0
  %r50 = alloca i64
  br i1 %r49, label %if_then_14, label %if_else_15
if_then_14:
  %r51 = load ptr, ptr %r38
  %r52 = getelementptr i8, ptr %r51, i64 24
  %r53 = load ptr, ptr %r52
  call void @bs_inc_rc(ptr %r53)
  ret ptr %r53
if_else_15:
  store i64 0, ptr %r50
  br label %if_end_16
if_end_16:
  %r54 = load i64, ptr %r50
  br label %for_step_12
for_step_12:
  %r55 = add i64 %r39, 1
  store i64 %r55, ptr %r37
  br label %for_cond_10
for_end_13:
  store i64 0, ptr %r28
  br label %if_end_9
if_else_8:
  store i64 0, ptr %r28
  br label %if_end_9
if_end_9:
  %r56 = load i64, ptr %r28
  br label %for_step_3
for_step_3:
  %r57 = add i64 %r12, 1
  store i64 %r57, ptr %r10
  br label %for_cond_1
for_end_4:
  %r58 = call ptr @bs_list_alloc(i64 0)
  ret ptr %r58
}

define ptr @bs_fn_core_llvm_ir_bs_intern_str(ptr %arg_ctx, ptr %arg_s) {
entry:
  %r1 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_s, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr i8, ptr %r3, i64 56
  %r5 = load ptr, ptr %r4
  %r6 = load ptr, ptr %r2
  %r7 = call i8 @bs_map_has(ptr %r5, ptr %r6)
  %r8 = icmp ne i8 %r7, 0
  %r9 = alloca i64
  br i1 %r8, label %if_then_1, label %if_else_2
if_then_1:
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr i8, ptr %r10, i64 56
  %r12 = load ptr, ptr %r11
  %r13 = load ptr, ptr %r2
  %r14 = call ptr @bs_map_get(ptr %r12, ptr %r13)
  %r18 = alloca ptr
  %r15 = getelementptr i8, ptr %r14, i64 16
  %r16 = load i64, ptr %r15
  %r17 = icmp eq i64 %r16, 0
  br i1 %r17, label %coal_fb_4, label %coal_ok_5
coal_fb_4:
  store ptr @.str_10, ptr %r18
  br label %coal_end_6
coal_ok_5:
  %r19 = getelementptr i8, ptr %r14, i64 24
  %r20 = load i64, ptr %r19
  %r21 = inttoptr i64 %r20 to ptr
  store ptr %r21, ptr %r18
  br label %coal_end_6
coal_end_6:
  %r22 = load ptr, ptr %r18
  %r23 = alloca ptr
  store ptr %r22, ptr %r23
  call void @bs_inc_rc(ptr %r22)
  %r24 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r25 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r25)
  %r26 = getelementptr i8, ptr %r24, i64 16
  store ptr %r25, ptr %r26
  %r27 = load ptr, ptr %r23
  call void @bs_inc_rc(ptr %r27)
  %r28 = getelementptr i8, ptr %r24, i64 24
  store ptr %r27, ptr %r28
  call void @bs_inc_rc(ptr @.str_11)
  %r29 = getelementptr i8, ptr %r24, i64 32
  store ptr @.str_11, ptr %r29
  call void @bs_inc_rc(ptr @.str_6)
  %r30 = getelementptr i8, ptr %r24, i64 40
  store ptr @.str_6, ptr %r30
  %r31 = load ptr, ptr %r23
  %r32 = icmp ne ptr %r31, %r24
  br i1 %r32, label %drop_7, label %skip_drop_8
drop_7:
  call void @bs_dec_rc(ptr %r31)
  br label %skip_drop_8
skip_drop_8:
  ret ptr %r24
if_else_2:
  store i64 0, ptr %r9
  br label %if_end_3
if_end_3:
  %r33 = load i64, ptr %r9
  %r34 = load ptr, ptr %r1
  %r35 = getelementptr i8, ptr %r34, i64 32
  %r36 = load i64, ptr %r35
  %r37 = add i64 %r36, 1
  %r38 = alloca i64
  store i64 %r37, ptr %r38
  %r39 = load i64, ptr %r38
  %r40 = call ptr @bs_int_to_str(i64 %r39)
  %r41 = call ptr @bs_str_concat(ptr @.str_12, ptr %r40)
  %r42 = alloca ptr
  store ptr %r41, ptr %r42
  %r43 = load ptr, ptr %r2
  %r44 = call ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr %r43)
  %r45 = alloca ptr
  store ptr %r44, ptr %r45
  %r46 = load ptr, ptr %r2
  %r47 = getelementptr i8, ptr %r46, i64 12
  %r48 = load i32, ptr %r47
  %r49 = zext i32 %r48 to i64
  %r50 = alloca i64
  store i64 %r49, ptr %r50
  %r51 = load i64, ptr %r50
  %r52 = add i64 %r51, 1
  %r53 = alloca i64
  store i64 %r52, ptr %r53
  %r54 = load ptr, ptr %r42
  %r55 = call ptr @bs_str_concat(ptr %r54, ptr @.str_13)
  %r56 = load i64, ptr %r53
  %r57 = call ptr @bs_int_to_str(i64 %r56)
  %r58 = call ptr @bs_str_concat(ptr %r55, ptr %r57)
  %r59 = call ptr @bs_str_concat(ptr %r58, ptr @.str_14)
  %r60 = load i64, ptr %r50
  %r61 = call ptr @bs_int_to_str(i64 %r60)
  %r62 = call ptr @bs_str_concat(ptr %r59, ptr %r61)
  %r63 = call ptr @bs_str_concat(ptr %r62, ptr @.str_15)
  %r64 = load i64, ptr %r53
  %r65 = call ptr @bs_int_to_str(i64 %r64)
  %r66 = call ptr @bs_str_concat(ptr %r63, ptr %r65)
  %r67 = call ptr @bs_str_concat(ptr %r66, ptr @.str_16)
  %r68 = load ptr, ptr %r45
  %r69 = call ptr @bs_str_concat(ptr %r67, ptr %r68)
  %r70 = call ptr @bs_str_concat(ptr %r69, ptr @.str_17)
  %r71 = alloca ptr
  store ptr %r70, ptr %r71
  %r72 = load ptr, ptr %r1
  %r73 = load i64, ptr %r72
  %r74 = icmp eq i64 %r73, 1
  br i1 %r74, label %reuse_fast_9, label %reuse_slow_10
reuse_fast_9:
  br label %reuse_done_11
reuse_slow_10:
  %r75 = call ptr @bs_record_reuse(ptr %r72, i64 20)
  br label %reuse_done_11
reuse_done_11:
  %r76 = phi ptr [ %r72, %reuse_fast_9 ], [ %r75, %reuse_slow_10 ]
  %r77 = load i64, ptr %r38
  %r78 = getelementptr i8, ptr %r76, i64 32
  store i64 %r77, ptr %r78
  %r79 = load ptr, ptr %r1
  %r80 = getelementptr i8, ptr %r79, i64 48
  %r81 = load ptr, ptr %r80
  %r82 = load ptr, ptr %r71
  call void @bs_inc_rc(ptr %r82)
  %r83 = ptrtoint ptr %r82 to i64
  %r84 = call ptr @bs_list_push(ptr %r81, i64 %r83)
  call void @bs_inc_rc(ptr %r84)
  %r85 = getelementptr i8, ptr %r76, i64 48
  store ptr %r84, ptr %r85
  %r86 = load ptr, ptr %r1
  %r87 = getelementptr i8, ptr %r86, i64 56
  %r88 = load ptr, ptr %r87
  %r89 = load ptr, ptr %r2
  %r90 = load ptr, ptr %r42
  call void @bs_inc_rc(ptr %r90)
  %r91 = ptrtoint ptr %r90 to i64
  %r92 = call ptr @bs_map_set(ptr %r88, ptr %r89, i64 %r91)
  call void @bs_inc_rc(ptr %r92)
  %r93 = getelementptr i8, ptr %r76, i64 56
  store ptr %r92, ptr %r93
  %r94 = alloca ptr
  store ptr %r76, ptr %r94
  call void @bs_inc_rc(ptr %r76)
  %r95 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r96 = load ptr, ptr %r94
  call void @bs_inc_rc(ptr %r96)
  %r97 = getelementptr i8, ptr %r95, i64 16
  store ptr %r96, ptr %r97
  %r98 = load ptr, ptr %r42
  call void @bs_inc_rc(ptr %r98)
  %r99 = getelementptr i8, ptr %r95, i64 24
  store ptr %r98, ptr %r99
  call void @bs_inc_rc(ptr @.str_11)
  %r100 = getelementptr i8, ptr %r95, i64 32
  store ptr @.str_11, ptr %r100
  call void @bs_inc_rc(ptr @.str_6)
  %r101 = getelementptr i8, ptr %r95, i64 40
  store ptr @.str_6, ptr %r101
  %r102 = load ptr, ptr %r94
  %r103 = icmp ne ptr %r102, %r95
  br i1 %r103, label %drop_12, label %skip_drop_13
drop_12:
  call void @bs_dec_rc(ptr %r102)
  br label %skip_drop_13
skip_drop_13:
  %r104 = load ptr, ptr %r45
  %r105 = icmp ne ptr %r104, %r95
  br i1 %r105, label %drop_14, label %skip_drop_15
drop_14:
  call void @bs_dec_rc(ptr %r104)
  br label %skip_drop_15
skip_drop_15:
  ret ptr %r95
}

define ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %arg_ctx, ptr %arg_reg, ptr %arg_from_ll, ptr %arg_to_ll) {
entry:
  %r1 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_reg, ptr %r2
  %r3 = alloca ptr
  store ptr %arg_from_ll, ptr %r3
  %r4 = alloca ptr
  store ptr %arg_to_ll, ptr %r4
  %r5 = load ptr, ptr %r3
  %r6 = load ptr, ptr %r4
  %r7 = call i8 @bs_str_eq(ptr %r5, ptr %r6)
  %r8 = icmp ne i8 %r7, 0
  %r9 = alloca i64
  br i1 %r8, label %if_then_1, label %if_else_2
if_then_1:
  %r10 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r11 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r11)
  %r12 = getelementptr i8, ptr %r10, i64 16
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r13)
  %r14 = getelementptr i8, ptr %r10, i64 24
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r15)
  %r16 = getelementptr i8, ptr %r10, i64 32
  store ptr %r15, ptr %r16
  call void @bs_inc_rc(ptr @.str_9)
  %r17 = getelementptr i8, ptr %r10, i64 40
  store ptr @.str_9, ptr %r17
  ret ptr %r10
if_else_2:
  store i64 0, ptr %r9
  br label %if_end_3
if_end_3:
  %r18 = load i64, ptr %r9
  %r19 = load ptr, ptr %r1
  %r20 = getelementptr i8, ptr %r19, i64 16
  %r21 = load i64, ptr %r20
  %r22 = add i64 %r21, 1
  %r23 = alloca i64
  store i64 %r22, ptr %r23
  %r24 = load i64, ptr %r23
  %r25 = call ptr @bs_int_to_str(i64 %r24)
  %r26 = call ptr @bs_str_concat(ptr @.str_18, ptr %r25)
  %r27 = alloca ptr
  store ptr %r26, ptr %r27
  %r28 = load ptr, ptr %r1
  %r29 = load i64, ptr %r28
  %r30 = icmp eq i64 %r29, 1
  br i1 %r30, label %reuse_fast_4, label %reuse_slow_5
reuse_fast_4:
  br label %reuse_done_6
reuse_slow_5:
  %r31 = call ptr @bs_record_reuse(ptr %r28, i64 20)
  br label %reuse_done_6
reuse_done_6:
  %r32 = phi ptr [ %r28, %reuse_fast_4 ], [ %r31, %reuse_slow_5 ]
  %r33 = load i64, ptr %r23
  %r34 = getelementptr i8, ptr %r32, i64 16
  store i64 %r33, ptr %r34
  %r35 = alloca ptr
  store ptr %r32, ptr %r35
  call void @bs_inc_rc(ptr %r32)
  %r36 = alloca i1
  %r37 = load ptr, ptr %r3
  %r38 = call i8 @bs_str_eq(ptr %r37, ptr @.str_19)
  %r39 = icmp ne i8 %r38, 0
  store i1 %r39, ptr %r36
  br i1 %r39, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r40 = load ptr, ptr %r4
  %r41 = call i8 @bs_str_eq(ptr %r40, ptr @.str_20)
  %r42 = icmp ne i8 %r41, 0
  store i1 %r42, ptr %r36
  br label %sc_end_8
sc_end_8:
  %r43 = load i1, ptr %r36
  %r44 = alloca i64
  br i1 %r43, label %if_then_9, label %if_else_10
if_then_9:
  %r45 = load ptr, ptr %r35
  %r46 = load ptr, ptr %r27
  %r47 = call ptr @bs_str_concat(ptr @.str_21, ptr %r46)
  %r48 = call ptr @bs_str_concat(ptr %r47, ptr @.str_22)
  %r49 = load ptr, ptr %r2
  %r50 = call ptr @bs_str_concat(ptr %r48, ptr %r49)
  %r51 = call ptr @bs_str_concat(ptr %r50, ptr @.str_23)
  %r52 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r45, ptr %r51)
  store ptr %r52, ptr %r35
  %r53 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r54 = load ptr, ptr %r35
  call void @bs_inc_rc(ptr %r54)
  %r55 = getelementptr i8, ptr %r53, i64 16
  store ptr %r54, ptr %r55
  %r56 = load ptr, ptr %r27
  call void @bs_inc_rc(ptr %r56)
  %r57 = getelementptr i8, ptr %r53, i64 24
  store ptr %r56, ptr %r57
  call void @bs_inc_rc(ptr @.str_20)
  %r58 = getelementptr i8, ptr %r53, i64 32
  store ptr @.str_20, ptr %r58
  call void @bs_inc_rc(ptr @.str_3)
  %r59 = getelementptr i8, ptr %r53, i64 40
  store ptr @.str_3, ptr %r59
  %r60 = load ptr, ptr %r35
  %r61 = icmp ne ptr %r60, %r53
  br i1 %r61, label %drop_12, label %skip_drop_13
drop_12:
  call void @bs_dec_rc(ptr %r60)
  br label %skip_drop_13
skip_drop_13:
  ret ptr %r53
if_else_10:
  store i64 0, ptr %r44
  br label %if_end_11
if_end_11:
  %r62 = load i64, ptr %r44
  %r63 = alloca i1
  %r64 = load ptr, ptr %r3
  %r65 = call i8 @bs_str_eq(ptr %r64, ptr @.str_20)
  %r66 = icmp ne i8 %r65, 0
  store i1 %r66, ptr %r63
  br i1 %r66, label %sc_rhs_14, label %sc_end_15
sc_rhs_14:
  %r67 = load ptr, ptr %r4
  %r68 = call i8 @bs_str_eq(ptr %r67, ptr @.str_19)
  %r69 = icmp ne i8 %r68, 0
  store i1 %r69, ptr %r63
  br label %sc_end_15
sc_end_15:
  %r70 = load i1, ptr %r63
  %r71 = alloca i64
  br i1 %r70, label %if_then_16, label %if_else_17
if_then_16:
  %r72 = load ptr, ptr %r35
  %r73 = load ptr, ptr %r27
  %r74 = call ptr @bs_str_concat(ptr @.str_21, ptr %r73)
  %r75 = call ptr @bs_str_concat(ptr %r74, ptr @.str_24)
  %r76 = load ptr, ptr %r2
  %r77 = call ptr @bs_str_concat(ptr %r75, ptr %r76)
  %r78 = call ptr @bs_str_concat(ptr %r77, ptr @.str_25)
  %r79 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r72, ptr %r78)
  store ptr %r79, ptr %r35
  %r80 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r81 = load ptr, ptr %r35
  call void @bs_inc_rc(ptr %r81)
  %r82 = getelementptr i8, ptr %r80, i64 16
  store ptr %r81, ptr %r82
  %r83 = load ptr, ptr %r27
  call void @bs_inc_rc(ptr %r83)
  %r84 = getelementptr i8, ptr %r80, i64 24
  store ptr %r83, ptr %r84
  call void @bs_inc_rc(ptr @.str_19)
  %r85 = getelementptr i8, ptr %r80, i64 32
  store ptr @.str_19, ptr %r85
  call void @bs_inc_rc(ptr @.str_26)
  %r86 = getelementptr i8, ptr %r80, i64 40
  store ptr @.str_26, ptr %r86
  %r87 = load ptr, ptr %r35
  %r88 = icmp ne ptr %r87, %r80
  br i1 %r88, label %drop_19, label %skip_drop_20
drop_19:
  call void @bs_dec_rc(ptr %r87)
  br label %skip_drop_20
skip_drop_20:
  ret ptr %r80
if_else_17:
  store i64 0, ptr %r71
  br label %if_end_18
if_end_18:
  %r89 = load i64, ptr %r71
  %r90 = alloca i1
  %r91 = load ptr, ptr %r3
  %r92 = call i8 @bs_str_eq(ptr %r91, ptr @.str_20)
  %r93 = icmp ne i8 %r92, 0
  store i1 %r93, ptr %r90
  br i1 %r93, label %sc_rhs_21, label %sc_end_22
sc_rhs_21:
  %r94 = load ptr, ptr %r4
  %r95 = call i8 @bs_str_eq(ptr %r94, ptr @.str_27)
  %r96 = icmp ne i8 %r95, 0
  store i1 %r96, ptr %r90
  br label %sc_end_22
sc_end_22:
  %r97 = load i1, ptr %r90
  %r98 = alloca i64
  br i1 %r97, label %if_then_23, label %if_else_24
if_then_23:
  %r99 = load ptr, ptr %r35
  %r100 = load ptr, ptr %r27
  %r101 = call ptr @bs_str_concat(ptr @.str_21, ptr %r100)
  %r102 = call ptr @bs_str_concat(ptr %r101, ptr @.str_28)
  %r103 = load ptr, ptr %r2
  %r104 = call ptr @bs_str_concat(ptr %r102, ptr %r103)
  %r105 = call ptr @bs_str_concat(ptr %r104, ptr @.str_29)
  %r106 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r99, ptr %r105)
  store ptr %r106, ptr %r35
  %r107 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r108 = load ptr, ptr %r35
  call void @bs_inc_rc(ptr %r108)
  %r109 = getelementptr i8, ptr %r107, i64 16
  store ptr %r108, ptr %r109
  %r110 = load ptr, ptr %r27
  call void @bs_inc_rc(ptr %r110)
  %r111 = getelementptr i8, ptr %r107, i64 24
  store ptr %r110, ptr %r111
  call void @bs_inc_rc(ptr @.str_27)
  %r112 = getelementptr i8, ptr %r107, i64 32
  store ptr @.str_27, ptr %r112
  call void @bs_inc_rc(ptr @.str_30)
  %r113 = getelementptr i8, ptr %r107, i64 40
  store ptr @.str_30, ptr %r113
  %r114 = load ptr, ptr %r35
  %r115 = icmp ne ptr %r114, %r107
  br i1 %r115, label %drop_26, label %skip_drop_27
drop_26:
  call void @bs_dec_rc(ptr %r114)
  br label %skip_drop_27
skip_drop_27:
  ret ptr %r107
if_else_24:
  store i64 0, ptr %r98
  br label %if_end_25
if_end_25:
  %r116 = load i64, ptr %r98
  %r117 = alloca i1
  %r118 = load ptr, ptr %r3
  %r119 = call i8 @bs_str_eq(ptr %r118, ptr @.str_27)
  %r120 = icmp ne i8 %r119, 0
  store i1 %r120, ptr %r117
  br i1 %r120, label %sc_rhs_28, label %sc_end_29
sc_rhs_28:
  %r121 = load ptr, ptr %r4
  %r122 = call i8 @bs_str_eq(ptr %r121, ptr @.str_20)
  %r123 = icmp ne i8 %r122, 0
  store i1 %r123, ptr %r117
  br label %sc_end_29
sc_end_29:
  %r124 = load i1, ptr %r117
  %r125 = alloca i64
  br i1 %r124, label %if_then_30, label %if_else_31
if_then_30:
  %r126 = load ptr, ptr %r35
  %r127 = load ptr, ptr %r27
  %r128 = call ptr @bs_str_concat(ptr @.str_21, ptr %r127)
  %r129 = call ptr @bs_str_concat(ptr %r128, ptr @.str_31)
  %r130 = load ptr, ptr %r2
  %r131 = call ptr @bs_str_concat(ptr %r129, ptr %r130)
  %r132 = call ptr @bs_str_concat(ptr %r131, ptr @.str_23)
  %r133 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r126, ptr %r132)
  store ptr %r133, ptr %r35
  %r134 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r135 = load ptr, ptr %r35
  call void @bs_inc_rc(ptr %r135)
  %r136 = getelementptr i8, ptr %r134, i64 16
  store ptr %r135, ptr %r136
  %r137 = load ptr, ptr %r27
  call void @bs_inc_rc(ptr %r137)
  %r138 = getelementptr i8, ptr %r134, i64 24
  store ptr %r137, ptr %r138
  call void @bs_inc_rc(ptr @.str_20)
  %r139 = getelementptr i8, ptr %r134, i64 32
  store ptr @.str_20, ptr %r139
  call void @bs_inc_rc(ptr @.str_3)
  %r140 = getelementptr i8, ptr %r134, i64 40
  store ptr @.str_3, ptr %r140
  %r141 = load ptr, ptr %r35
  %r142 = icmp ne ptr %r141, %r134
  br i1 %r142, label %drop_33, label %skip_drop_34
drop_33:
  call void @bs_dec_rc(ptr %r141)
  br label %skip_drop_34
skip_drop_34:
  ret ptr %r134
if_else_31:
  store i64 0, ptr %r125
  br label %if_end_32
if_end_32:
  %r143 = load i64, ptr %r125
  %r144 = alloca i1
  %r145 = load ptr, ptr %r3
  %r146 = call i8 @bs_str_eq(ptr %r145, ptr @.str_11)
  %r147 = icmp ne i8 %r146, 0
  store i1 %r147, ptr %r144
  br i1 %r147, label %sc_rhs_35, label %sc_end_36
sc_rhs_35:
  %r148 = load ptr, ptr %r4
  %r149 = call i8 @bs_str_eq(ptr %r148, ptr @.str_20)
  %r150 = icmp ne i8 %r149, 0
  store i1 %r150, ptr %r144
  br label %sc_end_36
sc_end_36:
  %r151 = load i1, ptr %r144
  %r152 = alloca i64
  br i1 %r151, label %if_then_37, label %if_else_38
if_then_37:
  %r153 = load ptr, ptr %r35
  %r154 = load ptr, ptr %r27
  %r155 = call ptr @bs_str_concat(ptr @.str_21, ptr %r154)
  %r156 = call ptr @bs_str_concat(ptr %r155, ptr @.str_32)
  %r157 = load ptr, ptr %r2
  %r158 = call ptr @bs_str_concat(ptr %r156, ptr %r157)
  %r159 = call ptr @bs_str_concat(ptr %r158, ptr @.str_23)
  %r160 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r153, ptr %r159)
  store ptr %r160, ptr %r35
  %r161 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r162 = load ptr, ptr %r35
  call void @bs_inc_rc(ptr %r162)
  %r163 = getelementptr i8, ptr %r161, i64 16
  store ptr %r162, ptr %r163
  %r164 = load ptr, ptr %r27
  call void @bs_inc_rc(ptr %r164)
  %r165 = getelementptr i8, ptr %r161, i64 24
  store ptr %r164, ptr %r165
  call void @bs_inc_rc(ptr @.str_20)
  %r166 = getelementptr i8, ptr %r161, i64 32
  store ptr @.str_20, ptr %r166
  call void @bs_inc_rc(ptr @.str_3)
  %r167 = getelementptr i8, ptr %r161, i64 40
  store ptr @.str_3, ptr %r167
  %r168 = load ptr, ptr %r35
  %r169 = icmp ne ptr %r168, %r161
  br i1 %r169, label %drop_40, label %skip_drop_41
drop_40:
  call void @bs_dec_rc(ptr %r168)
  br label %skip_drop_41
skip_drop_41:
  ret ptr %r161
if_else_38:
  store i64 0, ptr %r152
  br label %if_end_39
if_end_39:
  %r170 = load i64, ptr %r152
  %r171 = alloca i1
  %r172 = load ptr, ptr %r3
  %r173 = call i8 @bs_str_eq(ptr %r172, ptr @.str_20)
  %r174 = icmp ne i8 %r173, 0
  store i1 %r174, ptr %r171
  br i1 %r174, label %sc_rhs_42, label %sc_end_43
sc_rhs_42:
  %r175 = load ptr, ptr %r4
  %r176 = call i8 @bs_str_eq(ptr %r175, ptr @.str_11)
  %r177 = icmp ne i8 %r176, 0
  store i1 %r177, ptr %r171
  br label %sc_end_43
sc_end_43:
  %r178 = load i1, ptr %r171
  %r179 = alloca i64
  br i1 %r178, label %if_then_44, label %if_else_45
if_then_44:
  %r180 = load ptr, ptr %r35
  %r181 = load ptr, ptr %r27
  %r182 = call ptr @bs_str_concat(ptr @.str_21, ptr %r181)
  %r183 = call ptr @bs_str_concat(ptr %r182, ptr @.str_33)
  %r184 = load ptr, ptr %r2
  %r185 = call ptr @bs_str_concat(ptr %r183, ptr %r184)
  %r186 = call ptr @bs_str_concat(ptr %r185, ptr @.str_34)
  %r187 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r180, ptr %r186)
  store ptr %r187, ptr %r35
  %r188 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r189 = load ptr, ptr %r35
  call void @bs_inc_rc(ptr %r189)
  %r190 = getelementptr i8, ptr %r188, i64 16
  store ptr %r189, ptr %r190
  %r191 = load ptr, ptr %r27
  call void @bs_inc_rc(ptr %r191)
  %r192 = getelementptr i8, ptr %r188, i64 24
  store ptr %r191, ptr %r192
  call void @bs_inc_rc(ptr @.str_11)
  %r193 = getelementptr i8, ptr %r188, i64 32
  store ptr @.str_11, ptr %r193
  call void @bs_inc_rc(ptr @.str_9)
  %r194 = getelementptr i8, ptr %r188, i64 40
  store ptr @.str_9, ptr %r194
  %r195 = load ptr, ptr %r35
  %r196 = icmp ne ptr %r195, %r188
  br i1 %r196, label %drop_47, label %skip_drop_48
drop_47:
  call void @bs_dec_rc(ptr %r195)
  br label %skip_drop_48
skip_drop_48:
  ret ptr %r188
if_else_45:
  store i64 0, ptr %r179
  br label %if_end_46
if_end_46:
  %r197 = load i64, ptr %r179
  %r198 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r199 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r199)
  %r200 = getelementptr i8, ptr %r198, i64 16
  store ptr %r199, ptr %r200
  %r201 = load ptr, ptr %r4
  %r202 = call ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr %r201)
  call void @bs_inc_rc(ptr %r202)
  %r203 = getelementptr i8, ptr %r198, i64 24
  store ptr %r202, ptr %r203
  %r204 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r204)
  %r205 = getelementptr i8, ptr %r198, i64 32
  store ptr %r204, ptr %r205
  call void @bs_inc_rc(ptr @.str_9)
  %r206 = getelementptr i8, ptr %r198, i64 40
  store ptr @.str_9, ptr %r206
  %r207 = load ptr, ptr %r35
  %r208 = icmp ne ptr %r207, %r198
  br i1 %r208, label %drop_49, label %skip_drop_50
drop_49:
  call void @bs_dec_rc(ptr %r207)
  br label %skip_drop_50
skip_drop_50:
  ret ptr %r198
}

define ptr @bs_fn_core_llvm_ir_bs_concat_str_part(ptr %arg_ctx, ptr %arg_acc, ptr %arg_part) {
entry:
  %r1 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_acc, ptr %r2
  %r3 = alloca ptr
  store ptr %arg_part, ptr %r3
  %r4 = load ptr, ptr %r2
  %r5 = call i8 @bs_str_eq(ptr %r4, ptr @.str_9)
  %r6 = icmp ne i8 %r5, 0
  %r7 = alloca i64
  br i1 %r6, label %if_then_1, label %if_else_2
if_then_1:
  %r8 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r9 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r9)
  %r10 = getelementptr i8, ptr %r8, i64 16
  store ptr %r9, ptr %r10
  %r11 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r11)
  %r12 = getelementptr i8, ptr %r8, i64 24
  store ptr %r11, ptr %r12
  call void @bs_inc_rc(ptr @.str_11)
  %r13 = getelementptr i8, ptr %r8, i64 32
  store ptr @.str_11, ptr %r13
  call void @bs_inc_rc(ptr @.str_6)
  %r14 = getelementptr i8, ptr %r8, i64 40
  store ptr @.str_6, ptr %r14
  ret ptr %r8
if_else_2:
  store i64 0, ptr %r7
  br label %if_end_3
if_end_3:
  %r15 = load i64, ptr %r7
  %r16 = load ptr, ptr %r1
  %r17 = getelementptr i8, ptr %r16, i64 16
  %r18 = load i64, ptr %r17
  %r19 = add i64 %r18, 1
  %r20 = alloca i64
  store i64 %r19, ptr %r20
  %r21 = load i64, ptr %r20
  %r22 = call ptr @bs_int_to_str(i64 %r21)
  %r23 = call ptr @bs_str_concat(ptr @.str_18, ptr %r22)
  %r24 = alloca ptr
  store ptr %r23, ptr %r24
  %r25 = load ptr, ptr %r1
  %r26 = load i64, ptr %r25
  %r27 = icmp eq i64 %r26, 1
  br i1 %r27, label %reuse_fast_4, label %reuse_slow_5
reuse_fast_4:
  br label %reuse_done_6
reuse_slow_5:
  %r28 = call ptr @bs_record_reuse(ptr %r25, i64 20)
  br label %reuse_done_6
reuse_done_6:
  %r29 = phi ptr [ %r25, %reuse_fast_4 ], [ %r28, %reuse_slow_5 ]
  %r30 = load i64, ptr %r20
  %r31 = getelementptr i8, ptr %r29, i64 16
  store i64 %r30, ptr %r31
  %r32 = load ptr, ptr %r24
  %r33 = call ptr @bs_str_concat(ptr @.str_21, ptr %r32)
  %r34 = call ptr @bs_str_concat(ptr %r33, ptr @.str_35)
  %r35 = load ptr, ptr %r2
  %r36 = call ptr @bs_str_concat(ptr %r34, ptr %r35)
  %r37 = call ptr @bs_str_concat(ptr %r36, ptr @.str_36)
  %r38 = load ptr, ptr %r3
  %r39 = call ptr @bs_str_concat(ptr %r37, ptr %r38)
  %r40 = call ptr @bs_str_concat(ptr %r39, ptr @.str_37)
  %r41 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r29, ptr %r40)
  %r42 = alloca ptr
  store ptr %r41, ptr %r42
  %r43 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r44 = load ptr, ptr %r42
  call void @bs_inc_rc(ptr %r44)
  %r45 = getelementptr i8, ptr %r43, i64 16
  store ptr %r44, ptr %r45
  %r46 = load ptr, ptr %r24
  call void @bs_inc_rc(ptr %r46)
  %r47 = getelementptr i8, ptr %r43, i64 24
  store ptr %r46, ptr %r47
  call void @bs_inc_rc(ptr @.str_11)
  %r48 = getelementptr i8, ptr %r43, i64 32
  store ptr @.str_11, ptr %r48
  call void @bs_inc_rc(ptr @.str_6)
  %r49 = getelementptr i8, ptr %r43, i64 40
  store ptr @.str_6, ptr %r49
  %r50 = load ptr, ptr %r42
  %r51 = icmp ne ptr %r50, %r43
  br i1 %r51, label %drop_7, label %skip_drop_8
drop_7:
  call void @bs_dec_rc(ptr %r50)
  br label %skip_drop_8
skip_drop_8:
  ret ptr %r43
}

define ptr @bs_fn_core_llvm_ir_bs_emit_interp_str(ptr %arg_ctx, ptr %arg_raw) {
entry:
  %r1 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_raw, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = getelementptr i8, ptr %r3, i64 12
  %r5 = load i32, ptr %r4
  %r6 = zext i32 %r5 to i64
  %r7 = alloca i64
  store i64 %r6, ptr %r7
  %r8 = load ptr, ptr %r1
  %r9 = alloca ptr
  store ptr %r8, ptr %r9
  call void @bs_inc_rc(ptr %r8)
  %r10 = alloca ptr
  store ptr @.str_9, ptr %r10
  %r11 = call ptr @bs_list_alloc(i64 0)
  %r12 = alloca ptr
  store ptr %r11, ptr %r12
  %r13 = alloca i64
  store i64 0, ptr %r13
  br label %while_cond_1
while_cond_1:
  %r14 = load i64, ptr %r13
  %r15 = load i64, ptr %r7
  %r16 = icmp slt i64 %r14, %r15
  br i1 %r16, label %while_body_2, label %while_end_3
while_body_2:
  %r17 = load ptr, ptr %r2
  %r18 = load i64, ptr %r13
  %r19 = add i64 %r18, 16
  %r20 = getelementptr inbounds i8, ptr %r17, i64 %r19
  %r21 = load i8, ptr %r20
  %r22 = zext i8 %r21 to i64
  %r23 = icmp eq i64 %r22, 123
  %r24 = alloca i64
  br i1 %r23, label %if_then_4, label %if_else_5
if_then_4:
  %r25 = load i64, ptr %r13
  %r26 = add i64 %r25, 1
  %r27 = alloca i64
  store i64 %r26, ptr %r27
  br label %while_cond_7
while_cond_7:
  %r28 = alloca i1
  %r29 = alloca i1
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
  br i1 %r48, label %while_body_8, label %while_end_9
while_body_8:
  %r49 = load i64, ptr %r27
  %r50 = add i64 %r49, 1
  store i64 %r50, ptr %r27
  br label %while_cond_7
while_end_9:
  %r51 = alloca i1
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
  %r63 = alloca i64
  br i1 %r62, label %if_then_16, label %if_else_17
if_then_16:
  %r64 = load ptr, ptr %r2
  %r65 = load i64, ptr %r13
  %r66 = add i64 %r65, 1
  %r67 = load i64, ptr %r27
  %r68 = call ptr @bs_str_slice(ptr %r64, i64 %r66, i64 %r67)
  %r69 = call ptr @bs_str_trim(ptr %r68)
  %r70 = alloca ptr
  store ptr %r69, ptr %r70
  %r71 = load ptr, ptr %r70
  %r72 = call ptr @bs_str_split(ptr %r71, ptr @.str_38)
  %r73 = alloca ptr
  store ptr %r72, ptr %r73
  %r74 = alloca i1
  %r75 = load ptr, ptr %r73
  %r76 = getelementptr i8, ptr %r75, i64 12
  %r77 = load i32, ptr %r76
  %r78 = zext i32 %r77 to i64
  %r79 = icmp sge i64 %r78, 1
  store i1 %r79, ptr %r74
  br i1 %r79, label %sc_rhs_19, label %sc_end_20
sc_rhs_19:
  %r80 = load ptr, ptr %r9
  %r81 = getelementptr i8, ptr %r80, i64 64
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
  %r92 = alloca i64
  br i1 %r91, label %if_then_21, label %if_else_22
if_then_21:
  %r93 = load ptr, ptr %r9
  %r94 = getelementptr i8, ptr %r93, i64 80
  %r95 = load ptr, ptr %r94
  %r96 = load ptr, ptr %r73
  %r97 = getelementptr inbounds i8, ptr %r96, i64 24
  %r98 = load ptr, ptr %r97
  %r99 = getelementptr inbounds i64, ptr %r98, i64 0
  %r100 = load i64, ptr %r99
  %r101 = inttoptr i64 %r100 to ptr
  %r102 = call ptr @bs_map_get(ptr %r95, ptr %r101)
  %r106 = alloca ptr
  %r103 = getelementptr i8, ptr %r102, i64 16
  %r104 = load i64, ptr %r103
  %r105 = icmp eq i64 %r104, 0
  br i1 %r105, label %coal_fb_24, label %coal_ok_25
coal_fb_24:
  store ptr @.str_9, ptr %r106
  br label %coal_end_26
coal_ok_25:
  %r107 = getelementptr i8, ptr %r102, i64 24
  %r108 = load i64, ptr %r107
  %r109 = inttoptr i64 %r108 to ptr
  store ptr %r109, ptr %r106
  br label %coal_end_26
coal_end_26:
  %r110 = load ptr, ptr %r106
  %r111 = alloca ptr
  store ptr %r110, ptr %r111
  call void @bs_inc_rc(ptr %r110)
  %r112 = alloca i1
  store i1 true, ptr %r112
  %r113 = alloca i64
  store i64 1, ptr %r113
  br label %while_cond_27
while_cond_27:
  %r114 = load i64, ptr %r113
  %r115 = load ptr, ptr %r73
  %r116 = getelementptr i8, ptr %r115, i64 12
  %r117 = load i32, ptr %r116
  %r118 = zext i32 %r117 to i64
  %r119 = icmp slt i64 %r114, %r118
  br i1 %r119, label %while_body_28, label %while_end_29
while_body_28:
  %r120 = load ptr, ptr %r9
  %r121 = getelementptr i8, ptr %r120, i64 120
  %r122 = load ptr, ptr %r121
  %r123 = load ptr, ptr %r111
  %r124 = call ptr @bs_fn_core_llvm_ir_bs_find_type_def(ptr %r122, ptr %r123)
  %r125 = alloca ptr
  store ptr %r124, ptr %r125
  %r126 = load ptr, ptr %r125
  %r127 = getelementptr i8, ptr %r126, i64 12
  %r128 = load i32, ptr %r127
  %r129 = zext i32 %r128 to i64
  %r130 = icmp eq i64 %r129, 0
  %r131 = alloca i64
  br i1 %r130, label %if_then_30, label %if_else_31
if_then_30:
  store i1 false, ptr %r112
  br label %while_end_29
if_else_31:
  store i64 0, ptr %r131
  br label %if_end_32
if_end_32:
  %r132 = load i64, ptr %r131
  %r133 = alloca i1
  store i1 false, ptr %r133
  %r134 = load ptr, ptr %r125
  %r135 = getelementptr inbounds i8, ptr %r134, i64 12
  %r136 = load i32, ptr %r135
  %r137 = zext i32 %r136 to i64
  %r138 = getelementptr inbounds i8, ptr %r134, i64 24
  %r139 = load ptr, ptr %r138
  %r140 = alloca i64
  store i64 0, ptr %r140
  %r141 = alloca ptr
  br label %for_cond_33
for_cond_33:
  %r142 = load i64, ptr %r140
  %r143 = icmp slt i64 %r142, %r137
  br i1 %r143, label %for_body_34, label %for_end_36
for_body_34:
  %r144 = getelementptr inbounds i64, ptr %r139, i64 %r142
  %r145 = load i64, ptr %r144
  %r146 = inttoptr i64 %r145 to ptr
  store ptr %r146, ptr %r141
  %r147 = load ptr, ptr %r141
  %r148 = getelementptr i8, ptr %r147, i64 16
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
  %r159 = alloca i64
  br i1 %r158, label %if_then_37, label %if_else_38
if_then_37:
  %r160 = load ptr, ptr %r141
  %r161 = getelementptr i8, ptr %r160, i64 24
  %r162 = load ptr, ptr %r161
  call void @bs_inc_rc(ptr %r162)
  store ptr %r162, ptr %r111
  store i1 true, ptr %r133
  br label %for_end_36
if_else_38:
  store i64 0, ptr %r159
  br label %if_end_39
if_end_39:
  %r163 = load i64, ptr %r159
  br label %for_step_35
for_step_35:
  %r164 = add i64 %r142, 1
  store i64 %r164, ptr %r140
  br label %for_cond_33
for_end_36:
  %r165 = load i1, ptr %r133
  %r166 = xor i1 %r165, true
  %r167 = alloca i64
  br i1 %r166, label %if_then_40, label %if_else_41
if_then_40:
  store i1 false, ptr %r112
  br label %while_end_29
if_else_41:
  store i64 0, ptr %r167
  br label %if_end_42
if_end_42:
  %r168 = load i64, ptr %r167
  %r169 = load i64, ptr %r113
  %r170 = add i64 %r169, 1
  store i64 %r170, ptr %r113
  %r171 = load ptr, ptr %r125
  call void @bs_dec_rc(ptr %r171)
  br label %while_cond_27
while_end_29:
  %r172 = load i1, ptr %r112
  %r173 = alloca i64
  br i1 %r172, label %if_then_43, label %if_else_44
if_then_43:
  %r174 = load ptr, ptr %r12
  %r175 = getelementptr i8, ptr %r174, i64 12
  %r176 = load i32, ptr %r175
  %r177 = zext i32 %r176 to i64
  %r178 = icmp sgt i64 %r177, 0
  %r179 = alloca i64
  br i1 %r178, label %if_then_46, label %if_else_47
if_then_46:
  %r180 = load ptr, ptr %r9
  %r181 = load ptr, ptr %r12
  %r182 = call ptr @bs_list_join(ptr %r181, ptr @.str_9)
  %r183 = call ptr @bs_fn_core_llvm_ir_bs_intern_str(ptr %r180, ptr %r182)
  %r184 = alloca ptr
  store ptr %r183, ptr %r184
  %r185 = load ptr, ptr %r184
  %r186 = getelementptr i8, ptr %r185, i64 16
  %r187 = load ptr, ptr %r186
  %r188 = load ptr, ptr %r10
  %r189 = load ptr, ptr %r184
  %r190 = getelementptr i8, ptr %r189, i64 24
  %r191 = load ptr, ptr %r190
  %r192 = call ptr @bs_fn_core_llvm_ir_bs_concat_str_part(ptr %r187, ptr %r188, ptr %r191)
  %r193 = alloca ptr
  store ptr %r192, ptr %r193
  %r194 = load ptr, ptr %r193
  %r195 = getelementptr i8, ptr %r194, i64 16
  %r196 = load ptr, ptr %r195
  call void @bs_inc_rc(ptr %r196)
  store ptr %r196, ptr %r9
  %r197 = load ptr, ptr %r193
  %r198 = getelementptr i8, ptr %r197, i64 24
  %r199 = load ptr, ptr %r198
  call void @bs_inc_rc(ptr %r199)
  store ptr %r199, ptr %r10
  %r200 = call ptr @bs_list_alloc(i64 0)
  store ptr %r200, ptr %r12
  %r201 = load ptr, ptr %r193
  call void @bs_dec_rc(ptr %r201)
  %r202 = load ptr, ptr %r184
  call void @bs_dec_rc(ptr %r202)
  store i64 0, ptr %r179
  br label %if_end_48
if_else_47:
  store i64 0, ptr %r179
  br label %if_end_48
if_end_48:
  %r203 = load i64, ptr %r179
  %r204 = load ptr, ptr %r9
  %r205 = getelementptr i8, ptr %r204, i64 64
  %r206 = load ptr, ptr %r205
  %r207 = load ptr, ptr %r73
  %r208 = getelementptr inbounds i8, ptr %r207, i64 24
  %r209 = load ptr, ptr %r208
  %r210 = getelementptr inbounds i64, ptr %r209, i64 0
  %r211 = load i64, ptr %r210
  %r212 = inttoptr i64 %r211 to ptr
  %r213 = call ptr @bs_map_get(ptr %r206, ptr %r212)
  %r217 = alloca ptr
  %r214 = getelementptr i8, ptr %r213, i64 16
  %r215 = load i64, ptr %r214
  %r216 = icmp eq i64 %r215, 0
  br i1 %r216, label %coal_fb_49, label %coal_ok_50
coal_fb_49:
  store ptr @.str_9, ptr %r217
  br label %coal_end_51
coal_ok_50:
  %r218 = getelementptr i8, ptr %r213, i64 24
  %r219 = load i64, ptr %r218
  %r220 = inttoptr i64 %r219 to ptr
  store ptr %r220, ptr %r217
  br label %coal_end_51
coal_end_51:
  %r221 = load ptr, ptr %r217
  %r222 = alloca ptr
  store ptr %r221, ptr %r222
  call void @bs_inc_rc(ptr %r221)
  %r223 = load ptr, ptr %r9
  %r224 = getelementptr i8, ptr %r223, i64 72
  %r225 = load ptr, ptr %r224
  %r226 = load ptr, ptr %r73
  %r227 = getelementptr inbounds i8, ptr %r226, i64 24
  %r228 = load ptr, ptr %r227
  %r229 = getelementptr inbounds i64, ptr %r228, i64 0
  %r230 = load i64, ptr %r229
  %r231 = inttoptr i64 %r230 to ptr
  %r232 = call ptr @bs_map_get(ptr %r225, ptr %r231)
  %r236 = alloca ptr
  %r233 = getelementptr i8, ptr %r232, i64 16
  %r234 = load i64, ptr %r233
  %r235 = icmp eq i64 %r234, 0
  br i1 %r235, label %coal_fb_52, label %coal_ok_53
coal_fb_52:
  store ptr @.str_20, ptr %r236
  br label %coal_end_54
coal_ok_53:
  %r237 = getelementptr i8, ptr %r232, i64 24
  %r238 = load i64, ptr %r237
  %r239 = inttoptr i64 %r238 to ptr
  store ptr %r239, ptr %r236
  br label %coal_end_54
coal_end_54:
  %r240 = load ptr, ptr %r236
  %r241 = alloca ptr
  store ptr %r240, ptr %r241
  call void @bs_inc_rc(ptr %r240)
  %r242 = load ptr, ptr %r9
  %r243 = getelementptr i8, ptr %r242, i64 80
  %r244 = load ptr, ptr %r243
  %r245 = load ptr, ptr %r73
  %r246 = getelementptr inbounds i8, ptr %r245, i64 24
  %r247 = load ptr, ptr %r246
  %r248 = getelementptr inbounds i64, ptr %r247, i64 0
  %r249 = load i64, ptr %r248
  %r250 = inttoptr i64 %r249 to ptr
  %r251 = call ptr @bs_map_get(ptr %r244, ptr %r250)
  %r255 = alloca ptr
  %r252 = getelementptr i8, ptr %r251, i64 16
  %r253 = load i64, ptr %r252
  %r254 = icmp eq i64 %r253, 0
  br i1 %r254, label %coal_fb_55, label %coal_ok_56
coal_fb_55:
  store ptr @.str_3, ptr %r255
  br label %coal_end_57
coal_ok_56:
  %r256 = getelementptr i8, ptr %r251, i64 24
  %r257 = load i64, ptr %r256
  %r258 = inttoptr i64 %r257 to ptr
  store ptr %r258, ptr %r255
  br label %coal_end_57
coal_end_57:
  %r259 = load ptr, ptr %r255
  %r260 = alloca ptr
  store ptr %r259, ptr %r260
  call void @bs_inc_rc(ptr %r259)
  %r261 = load ptr, ptr %r9
  %r262 = getelementptr i8, ptr %r261, i64 16
  %r263 = load i64, ptr %r262
  %r264 = add i64 %r263, 1
  %r265 = alloca i64
  store i64 %r264, ptr %r265
  %r266 = load i64, ptr %r265
  %r267 = call ptr @bs_int_to_str(i64 %r266)
  %r268 = call ptr @bs_str_concat(ptr @.str_18, ptr %r267)
  %r269 = alloca ptr
  store ptr %r268, ptr %r269
  %r270 = load ptr, ptr %r9
  %r271 = load i64, ptr %r270
  %r272 = icmp eq i64 %r271, 1
  br i1 %r272, label %reuse_fast_58, label %reuse_slow_59
reuse_fast_58:
  br label %reuse_done_60
reuse_slow_59:
  %r273 = call ptr @bs_record_reuse(ptr %r270, i64 20)
  br label %reuse_done_60
reuse_done_60:
  %r274 = phi ptr [ %r270, %reuse_fast_58 ], [ %r273, %reuse_slow_59 ]
  %r275 = load i64, ptr %r265
  %r276 = getelementptr i8, ptr %r274, i64 16
  store i64 %r275, ptr %r276
  %r277 = load ptr, ptr %r269
  %r278 = call ptr @bs_str_concat(ptr @.str_21, ptr %r277)
  %r279 = call ptr @bs_str_concat(ptr %r278, ptr @.str_39)
  %r280 = load ptr, ptr %r241
  %r281 = call ptr @bs_str_concat(ptr %r279, ptr %r280)
  %r282 = call ptr @bs_str_concat(ptr %r281, ptr @.str_36)
  %r283 = load ptr, ptr %r222
  %r284 = call ptr @bs_str_concat(ptr %r282, ptr %r283)
  %r285 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r274, ptr %r284)
  store ptr %r285, ptr %r9
  %r286 = alloca i64
  store i64 1, ptr %r286
  br label %while_cond_61
while_cond_61:
  %r287 = load i64, ptr %r286
  %r288 = load ptr, ptr %r73
  %r289 = getelementptr i8, ptr %r288, i64 12
  %r290 = load i32, ptr %r289
  %r291 = zext i32 %r290 to i64
  %r292 = icmp slt i64 %r287, %r291
  br i1 %r292, label %while_body_62, label %while_end_63
while_body_62:
  %r293 = load ptr, ptr %r9
  %r294 = getelementptr i8, ptr %r293, i64 120
  %r295 = load ptr, ptr %r294
  %r296 = load ptr, ptr %r260
  %r297 = call ptr @bs_fn_core_llvm_ir_bs_find_type_def(ptr %r295, ptr %r296)
  %r298 = alloca ptr
  store ptr %r297, ptr %r298
  %r299 = load ptr, ptr %r298
  %r300 = load ptr, ptr %r73
  %r301 = load i64, ptr %r286
  %r302 = getelementptr inbounds i8, ptr %r300, i64 24
  %r303 = load ptr, ptr %r302
  %r304 = getelementptr inbounds i64, ptr %r303, i64 %r301
  %r305 = load i64, ptr %r304
  %r306 = inttoptr i64 %r305 to ptr
  %r307 = call i64 @bs_fn_core_llvm_ir_bs_find_field_idx(ptr %r299, ptr %r306)
  %r308 = alloca i64
  store i64 %r307, ptr %r308
  %r309 = load ptr, ptr %r298
  %r310 = load ptr, ptr %r73
  %r311 = load i64, ptr %r286
  %r312 = getelementptr inbounds i8, ptr %r310, i64 24
  %r313 = load ptr, ptr %r312
  %r314 = getelementptr inbounds i64, ptr %r313, i64 %r311
  %r315 = load i64, ptr %r314
  %r316 = inttoptr i64 %r315 to ptr
  %r317 = call ptr @bs_fn_core_llvm_ir_bs_find_field_ty(ptr %r309, ptr %r316)
  %r318 = alloca ptr
  store ptr %r317, ptr %r318
  %r319 = load ptr, ptr %r318
  %r320 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r319)
  %r321 = alloca ptr
  store ptr %r320, ptr %r321
  %r322 = load i64, ptr %r308
  %r323 = mul i64 %r322, 8
  %r324 = add i64 16, %r323
  %r325 = alloca i64
  store i64 %r324, ptr %r325
  %r326 = load ptr, ptr %r9
  %r327 = getelementptr i8, ptr %r326, i64 16
  %r328 = load i64, ptr %r327
  %r329 = add i64 %r328, 1
  %r330 = alloca i64
  store i64 %r329, ptr %r330
  %r331 = load ptr, ptr %r9
  %r332 = getelementptr i8, ptr %r331, i64 16
  %r333 = load i64, ptr %r332
  %r334 = add i64 %r333, 2
  %r335 = alloca i64
  store i64 %r334, ptr %r335
  %r336 = load ptr, ptr %r9
  %r337 = load i64, ptr %r336
  %r338 = icmp eq i64 %r337, 1
  br i1 %r338, label %reuse_fast_64, label %reuse_slow_65
reuse_fast_64:
  br label %reuse_done_66
reuse_slow_65:
  %r339 = call ptr @bs_record_reuse(ptr %r336, i64 20)
  br label %reuse_done_66
reuse_done_66:
  %r340 = phi ptr [ %r336, %reuse_fast_64 ], [ %r339, %reuse_slow_65 ]
  %r341 = load i64, ptr %r335
  %r342 = getelementptr i8, ptr %r340, i64 16
  store i64 %r341, ptr %r342
  store ptr %r340, ptr %r9
  %r343 = load ptr, ptr %r9
  %r344 = load i64, ptr %r330
  %r345 = call ptr @bs_int_to_str(i64 %r344)
  %r346 = call ptr @bs_str_concat(ptr @.str_40, ptr %r345)
  %r347 = call ptr @bs_str_concat(ptr %r346, ptr @.str_41)
  %r348 = load ptr, ptr %r269
  %r349 = call ptr @bs_str_concat(ptr %r347, ptr %r348)
  %r350 = call ptr @bs_str_concat(ptr %r349, ptr @.str_42)
  %r351 = load i64, ptr %r325
  %r352 = call ptr @bs_int_to_str(i64 %r351)
  %r353 = call ptr @bs_str_concat(ptr %r350, ptr %r352)
  %r354 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r343, ptr %r353)
  store ptr %r354, ptr %r9
  %r355 = load ptr, ptr %r9
  %r356 = load i64, ptr %r335
  %r357 = call ptr @bs_int_to_str(i64 %r356)
  %r358 = call ptr @bs_str_concat(ptr @.str_40, ptr %r357)
  %r359 = call ptr @bs_str_concat(ptr %r358, ptr @.str_39)
  %r360 = load ptr, ptr %r321
  %r361 = call ptr @bs_str_concat(ptr %r359, ptr %r360)
  %r362 = call ptr @bs_str_concat(ptr %r361, ptr @.str_43)
  %r363 = load i64, ptr %r330
  %r364 = call ptr @bs_int_to_str(i64 %r363)
  %r365 = call ptr @bs_str_concat(ptr %r362, ptr %r364)
  %r366 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r355, ptr %r365)
  store ptr %r366, ptr %r9
  %r367 = load i64, ptr %r335
  %r368 = call ptr @bs_int_to_str(i64 %r367)
  %r369 = call ptr @bs_str_concat(ptr @.str_18, ptr %r368)
  store ptr %r369, ptr %r269
  %r370 = load ptr, ptr %r321
  call void @bs_inc_rc(ptr %r370)
  store ptr %r370, ptr %r241
  %r371 = load ptr, ptr %r318
  call void @bs_inc_rc(ptr %r371)
  store ptr %r371, ptr %r260
  %r372 = load i64, ptr %r286
  %r373 = add i64 %r372, 1
  store i64 %r373, ptr %r286
  %r374 = load ptr, ptr %r321
  call void @bs_dec_rc(ptr %r374)
  %r375 = load ptr, ptr %r318
  call void @bs_dec_rc(ptr %r375)
  %r376 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r376)
  br label %while_cond_61
while_end_63:
  %r377 = load ptr, ptr %r269
  %r378 = alloca ptr
  store ptr %r377, ptr %r378
  call void @bs_inc_rc(ptr %r377)
  %r379 = load ptr, ptr %r241
  %r380 = call i8 @bs_str_eq(ptr %r379, ptr @.str_20)
  %r381 = icmp ne i8 %r380, 0
  %r382 = alloca i64
  br i1 %r381, label %if_then_67, label %if_else_68
if_then_67:
  %r383 = load ptr, ptr %r9
  %r384 = getelementptr i8, ptr %r383, i64 16
  %r385 = load i64, ptr %r384
  %r386 = add i64 %r385, 1
  %r387 = alloca i64
  store i64 %r386, ptr %r387
  %r388 = load i64, ptr %r387
  %r389 = call ptr @bs_int_to_str(i64 %r388)
  %r390 = call ptr @bs_str_concat(ptr @.str_18, ptr %r389)
  store ptr %r390, ptr %r378
  %r391 = load ptr, ptr %r9
  %r392 = load i64, ptr %r391
  %r393 = icmp eq i64 %r392, 1
  br i1 %r393, label %reuse_fast_70, label %reuse_slow_71
reuse_fast_70:
  br label %reuse_done_72
reuse_slow_71:
  %r394 = call ptr @bs_record_reuse(ptr %r391, i64 20)
  br label %reuse_done_72
reuse_done_72:
  %r395 = phi ptr [ %r391, %reuse_fast_70 ], [ %r394, %reuse_slow_71 ]
  %r396 = load i64, ptr %r387
  %r397 = getelementptr i8, ptr %r395, i64 16
  store i64 %r396, ptr %r397
  %r398 = load ptr, ptr %r378
  %r399 = call ptr @bs_str_concat(ptr @.str_21, ptr %r398)
  %r400 = call ptr @bs_str_concat(ptr %r399, ptr @.str_44)
  %r401 = load ptr, ptr %r269
  %r402 = call ptr @bs_str_concat(ptr %r400, ptr %r401)
  %r403 = call ptr @bs_str_concat(ptr %r402, ptr @.str_37)
  %r404 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r395, ptr %r403)
  store ptr %r404, ptr %r9
  store i64 0, ptr %r382
  br label %if_end_69
if_else_68:
  %r405 = load ptr, ptr %r241
  %r406 = call i8 @bs_str_eq(ptr %r405, ptr @.str_19)
  %r407 = icmp ne i8 %r406, 0
  %r408 = alloca i64
  br i1 %r407, label %if_then_73, label %if_else_74
if_then_73:
  %r409 = load ptr, ptr %r9
  %r410 = getelementptr i8, ptr %r409, i64 16
  %r411 = load i64, ptr %r410
  %r412 = add i64 %r411, 1
  %r413 = alloca i64
  store i64 %r412, ptr %r413
  %r414 = load ptr, ptr %r9
  %r415 = getelementptr i8, ptr %r414, i64 16
  %r416 = load i64, ptr %r415
  %r417 = add i64 %r416, 2
  %r418 = alloca i64
  store i64 %r417, ptr %r418
  %r419 = load i64, ptr %r418
  %r420 = call ptr @bs_int_to_str(i64 %r419)
  %r421 = call ptr @bs_str_concat(ptr @.str_18, ptr %r420)
  store ptr %r421, ptr %r378
  %r422 = load ptr, ptr %r9
  %r423 = load i64, ptr %r422
  %r424 = icmp eq i64 %r423, 1
  br i1 %r424, label %reuse_fast_76, label %reuse_slow_77
reuse_fast_76:
  br label %reuse_done_78
reuse_slow_77:
  %r425 = call ptr @bs_record_reuse(ptr %r422, i64 20)
  br label %reuse_done_78
reuse_done_78:
  %r426 = phi ptr [ %r422, %reuse_fast_76 ], [ %r425, %reuse_slow_77 ]
  %r427 = load i64, ptr %r418
  %r428 = getelementptr i8, ptr %r426, i64 16
  store i64 %r427, ptr %r428
  store ptr %r426, ptr %r9
  %r429 = load ptr, ptr %r9
  %r430 = load i64, ptr %r413
  %r431 = call ptr @bs_int_to_str(i64 %r430)
  %r432 = call ptr @bs_str_concat(ptr @.str_40, ptr %r431)
  %r433 = call ptr @bs_str_concat(ptr %r432, ptr @.str_22)
  %r434 = load ptr, ptr %r269
  %r435 = call ptr @bs_str_concat(ptr %r433, ptr %r434)
  %r436 = call ptr @bs_str_concat(ptr %r435, ptr @.str_45)
  %r437 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r429, ptr %r436)
  store ptr %r437, ptr %r9
  %r438 = load ptr, ptr %r9
  %r439 = load ptr, ptr %r378
  %r440 = call ptr @bs_str_concat(ptr @.str_21, ptr %r439)
  %r441 = call ptr @bs_str_concat(ptr %r440, ptr @.str_46)
  %r442 = load i64, ptr %r413
  %r443 = call ptr @bs_int_to_str(i64 %r442)
  %r444 = call ptr @bs_str_concat(ptr %r441, ptr %r443)
  %r445 = call ptr @bs_str_concat(ptr %r444, ptr @.str_37)
  %r446 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r438, ptr %r445)
  store ptr %r446, ptr %r9
  store i64 0, ptr %r408
  br label %if_end_75
if_else_74:
  %r447 = load ptr, ptr %r241
  %r448 = call i8 @bs_str_eq(ptr %r447, ptr @.str_27)
  %r449 = icmp ne i8 %r448, 0
  %r450 = alloca i64
  br i1 %r449, label %if_then_79, label %if_else_80
if_then_79:
  %r451 = load ptr, ptr %r9
  %r452 = getelementptr i8, ptr %r451, i64 16
  %r453 = load i64, ptr %r452
  %r454 = add i64 %r453, 1
  %r455 = alloca i64
  store i64 %r454, ptr %r455
  %r456 = load i64, ptr %r455
  %r457 = call ptr @bs_int_to_str(i64 %r456)
  %r458 = call ptr @bs_str_concat(ptr @.str_18, ptr %r457)
  store ptr %r458, ptr %r378
  %r459 = load ptr, ptr %r9
  %r460 = load i64, ptr %r459
  %r461 = icmp eq i64 %r460, 1
  br i1 %r461, label %reuse_fast_82, label %reuse_slow_83
reuse_fast_82:
  br label %reuse_done_84
reuse_slow_83:
  %r462 = call ptr @bs_record_reuse(ptr %r459, i64 20)
  br label %reuse_done_84
reuse_done_84:
  %r463 = phi ptr [ %r459, %reuse_fast_82 ], [ %r462, %reuse_slow_83 ]
  %r464 = load i64, ptr %r455
  %r465 = getelementptr i8, ptr %r463, i64 16
  store i64 %r464, ptr %r465
  %r466 = load ptr, ptr %r378
  %r467 = call ptr @bs_str_concat(ptr @.str_21, ptr %r466)
  %r468 = call ptr @bs_str_concat(ptr %r467, ptr @.str_47)
  %r469 = load ptr, ptr %r269
  %r470 = call ptr @bs_str_concat(ptr %r468, ptr %r469)
  %r471 = call ptr @bs_str_concat(ptr %r470, ptr @.str_37)
  %r472 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r463, ptr %r471)
  store ptr %r472, ptr %r9
  store i64 0, ptr %r450
  br label %if_end_81
if_else_80:
  store i64 0, ptr %r450
  br label %if_end_81
if_end_81:
  %r473 = load i64, ptr %r450
  store i64 %r473, ptr %r408
  br label %if_end_75
if_end_75:
  %r474 = load i64, ptr %r408
  store i64 %r474, ptr %r382
  br label %if_end_69
if_end_69:
  %r475 = load i64, ptr %r382
  %r476 = load ptr, ptr %r9
  %r477 = load ptr, ptr %r10
  %r478 = load ptr, ptr %r378
  %r479 = call ptr @bs_fn_core_llvm_ir_bs_concat_str_part(ptr %r476, ptr %r477, ptr %r478)
  %r480 = alloca ptr
  store ptr %r479, ptr %r480
  %r481 = load ptr, ptr %r480
  %r482 = getelementptr i8, ptr %r481, i64 16
  %r483 = load ptr, ptr %r482
  call void @bs_inc_rc(ptr %r483)
  store ptr %r483, ptr %r9
  %r484 = load ptr, ptr %r480
  %r485 = getelementptr i8, ptr %r484, i64 24
  %r486 = load ptr, ptr %r485
  call void @bs_inc_rc(ptr %r486)
  store ptr %r486, ptr %r10
  %r487 = load i64, ptr %r27
  %r488 = add i64 %r487, 1
  store i64 %r488, ptr %r13
  br label %while_cond_1
if_else_44:
  store i64 0, ptr %r173
  br label %if_end_45
if_end_45:
  %r489 = load i64, ptr %r173
  %r490 = load ptr, ptr %r111
  call void @bs_dec_rc(ptr %r490)
  store i64 %r489, ptr %r92
  br label %if_end_23
if_else_22:
  store i64 0, ptr %r92
  br label %if_end_23
if_end_23:
  %r491 = load i64, ptr %r92
  %r492 = load ptr, ptr %r73
  call void @bs_dec_rc(ptr %r492)
  %r493 = load ptr, ptr %r70
  call void @bs_dec_rc(ptr %r493)
  store i64 %r491, ptr %r63
  br label %if_end_18
if_else_17:
  store i64 0, ptr %r63
  br label %if_end_18
if_end_18:
  %r494 = load i64, ptr %r63
  store i64 %r494, ptr %r24
  br label %if_end_6
if_else_5:
  store i64 0, ptr %r24
  br label %if_end_6
if_end_6:
  %r495 = load i64, ptr %r24
  %r496 = load ptr, ptr %r12
  %r497 = load ptr, ptr %r2
  %r498 = load i64, ptr %r13
  %r499 = load i64, ptr %r13
  %r500 = add i64 %r499, 1
  %r501 = call ptr @bs_str_slice(ptr %r497, i64 %r498, i64 %r500)
  call void @bs_inc_rc(ptr %r501)
  %r502 = ptrtoint ptr %r501 to i64
  %r503 = call ptr @bs_list_push(ptr %r496, i64 %r502)
  store ptr %r503, ptr %r12
  %r504 = load i64, ptr %r13
  %r505 = add i64 %r504, 1
  store i64 %r505, ptr %r13
  br label %while_cond_1
while_end_3:
  %r506 = alloca i1
  %r507 = load ptr, ptr %r12
  %r508 = getelementptr i8, ptr %r507, i64 12
  %r509 = load i32, ptr %r508
  %r510 = zext i32 %r509 to i64
  %r511 = icmp sgt i64 %r510, 0
  store i1 %r511, ptr %r506
  br i1 %r511, label %sc_end_86, label %sc_rhs_85
sc_rhs_85:
  %r512 = load ptr, ptr %r10
  %r513 = call i8 @bs_str_eq(ptr %r512, ptr @.str_9)
  %r514 = icmp ne i8 %r513, 0
  store i1 %r514, ptr %r506
  br label %sc_end_86
sc_end_86:
  %r515 = load i1, ptr %r506
  %r516 = alloca i64
  br i1 %r515, label %if_then_87, label %if_else_88
if_then_87:
  %r517 = load ptr, ptr %r9
  %r518 = load ptr, ptr %r12
  %r519 = call ptr @bs_list_join(ptr %r518, ptr @.str_9)
  %r520 = call ptr @bs_fn_core_llvm_ir_bs_intern_str(ptr %r517, ptr %r519)
  %r521 = alloca ptr
  store ptr %r520, ptr %r521
  %r522 = load ptr, ptr %r521
  %r523 = getelementptr i8, ptr %r522, i64 16
  %r524 = load ptr, ptr %r523
  %r525 = load ptr, ptr %r10
  %r526 = load ptr, ptr %r521
  %r527 = getelementptr i8, ptr %r526, i64 24
  %r528 = load ptr, ptr %r527
  %r529 = call ptr @bs_fn_core_llvm_ir_bs_concat_str_part(ptr %r524, ptr %r525, ptr %r528)
  %r530 = alloca ptr
  store ptr %r529, ptr %r530
  %r531 = load ptr, ptr %r530
  %r532 = getelementptr i8, ptr %r531, i64 16
  %r533 = load ptr, ptr %r532
  call void @bs_inc_rc(ptr %r533)
  store ptr %r533, ptr %r9
  %r534 = load ptr, ptr %r530
  %r535 = getelementptr i8, ptr %r534, i64 24
  %r536 = load ptr, ptr %r535
  call void @bs_inc_rc(ptr %r536)
  store ptr %r536, ptr %r10
  %r537 = load ptr, ptr %r530
  call void @bs_dec_rc(ptr %r537)
  %r538 = load ptr, ptr %r521
  call void @bs_dec_rc(ptr %r538)
  store i64 0, ptr %r516
  br label %if_end_89
if_else_88:
  store i64 0, ptr %r516
  br label %if_end_89
if_end_89:
  %r539 = load i64, ptr %r516
  %r540 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r541 = load ptr, ptr %r9
  call void @bs_inc_rc(ptr %r541)
  %r542 = getelementptr i8, ptr %r540, i64 16
  store ptr %r541, ptr %r542
  %r543 = load ptr, ptr %r10
  call void @bs_inc_rc(ptr %r543)
  %r544 = getelementptr i8, ptr %r540, i64 24
  store ptr %r543, ptr %r544
  call void @bs_inc_rc(ptr @.str_11)
  %r545 = getelementptr i8, ptr %r540, i64 32
  store ptr @.str_11, ptr %r545
  call void @bs_inc_rc(ptr @.str_6)
  %r546 = getelementptr i8, ptr %r540, i64 40
  store ptr @.str_6, ptr %r546
  %r547 = load ptr, ptr %r12
  %r548 = icmp ne ptr %r547, %r540
  br i1 %r548, label %drop_90, label %skip_drop_91
drop_90:
  call void @bs_dec_rc(ptr %r547)
  br label %skip_drop_91
skip_drop_91:
  %r549 = load ptr, ptr %r9
  %r550 = icmp ne ptr %r549, %r540
  br i1 %r550, label %drop_92, label %skip_drop_93
drop_92:
  call void @bs_dec_rc(ptr %r549)
  br label %skip_drop_93
skip_drop_93:
  ret ptr %r540
}

define ptr @bs_fn_core_llvm_ir_bs_emit_alloc_enum(ptr %arg_ctx, i64 %arg_tag, ptr %arg_args, ptr %arg_ename) {
entry:
  %r1 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  %r2 = alloca i64
  store i64 %arg_tag, ptr %r2
  %r3 = alloca ptr
  store ptr %arg_args, ptr %r3
  %r4 = alloca ptr
  store ptr %arg_ename, ptr %r4
  %r5 = load ptr, ptr %r3
  %r6 = getelementptr i8, ptr %r5, i64 12
  %r7 = load i32, ptr %r6
  %r8 = zext i32 %r7 to i64
  %r9 = alloca i64
  store i64 %r8, ptr %r9
  %r10 = load i64, ptr %r9
  %r11 = icmp sgt i64 %r10, 1
  %r12 = alloca i64
  br i1 %r11, label %if_then_1, label %if_else_2
if_then_1:
  %r13 = load i64, ptr %r9
  %r14 = add i64 1, %r13
  store i64 %r14, ptr %r12
  br label %if_end_3
if_else_2:
  store i64 2, ptr %r12
  br label %if_end_3
if_end_3:
  %r15 = load i64, ptr %r12
  %r16 = alloca i64
  store i64 %r15, ptr %r16
  %r17 = load i64, ptr %r16
  %r18 = mul i64 %r17, 8
  %r19 = alloca i64
  store i64 %r18, ptr %r19
  %r20 = load ptr, ptr %r1
  %r21 = alloca ptr
  store ptr %r20, ptr %r21
  call void @bs_inc_rc(ptr %r20)
  %r22 = load ptr, ptr %r21
  %r23 = getelementptr i8, ptr %r22, i64 16
  %r24 = load i64, ptr %r23
  %r25 = add i64 %r24, 1
  %r26 = alloca i64
  store i64 %r25, ptr %r26
  %r27 = load ptr, ptr %r21
  %r28 = getelementptr i8, ptr %r27, i64 16
  %r29 = load i64, ptr %r28
  %r30 = add i64 %r29, 2
  %r31 = alloca i64
  store i64 %r30, ptr %r31
  %r32 = load i64, ptr %r26
  %r33 = call ptr @bs_int_to_str(i64 %r32)
  %r34 = call ptr @bs_str_concat(ptr @.str_18, ptr %r33)
  %r35 = alloca ptr
  store ptr %r34, ptr %r35
  %r36 = load ptr, ptr %r21
  %r37 = load i64, ptr %r36
  %r38 = icmp eq i64 %r37, 1
  br i1 %r38, label %reuse_fast_4, label %reuse_slow_5
reuse_fast_4:
  br label %reuse_done_6
reuse_slow_5:
  %r39 = call ptr @bs_record_reuse(ptr %r36, i64 20)
  br label %reuse_done_6
reuse_done_6:
  %r40 = phi ptr [ %r36, %reuse_fast_4 ], [ %r39, %reuse_slow_5 ]
  %r41 = load i64, ptr %r31
  %r42 = getelementptr i8, ptr %r40, i64 16
  store i64 %r41, ptr %r42
  store ptr %r40, ptr %r21
  %r43 = load ptr, ptr %r21
  %r44 = load ptr, ptr %r35
  %r45 = call ptr @bs_str_concat(ptr @.str_21, ptr %r44)
  %r46 = call ptr @bs_str_concat(ptr %r45, ptr @.str_48)
  %r47 = load i64, ptr %r2
  %r48 = call ptr @bs_int_to_str(i64 %r47)
  %r49 = call ptr @bs_str_concat(ptr %r46, ptr %r48)
  %r50 = call ptr @bs_str_concat(ptr %r49, ptr @.str_42)
  %r51 = load i64, ptr %r19
  %r52 = call ptr @bs_int_to_str(i64 %r51)
  %r53 = call ptr @bs_str_concat(ptr %r50, ptr %r52)
  %r54 = call ptr @bs_str_concat(ptr %r53, ptr @.str_37)
  %r55 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r43, ptr %r54)
  store ptr %r55, ptr %r21
  %r56 = load ptr, ptr %r21
  %r57 = load i64, ptr %r31
  %r58 = call ptr @bs_int_to_str(i64 %r57)
  %r59 = call ptr @bs_str_concat(ptr @.str_40, ptr %r58)
  %r60 = call ptr @bs_str_concat(ptr %r59, ptr @.str_41)
  %r61 = load ptr, ptr %r35
  %r62 = call ptr @bs_str_concat(ptr %r60, ptr %r61)
  %r63 = call ptr @bs_str_concat(ptr %r62, ptr @.str_49)
  %r64 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r56, ptr %r63)
  store ptr %r64, ptr %r21
  %r65 = load ptr, ptr %r21
  %r66 = load i64, ptr %r2
  %r67 = call ptr @bs_int_to_str(i64 %r66)
  %r68 = call ptr @bs_str_concat(ptr @.str_50, ptr %r67)
  %r69 = call ptr @bs_str_concat(ptr %r68, ptr @.str_43)
  %r70 = load i64, ptr %r31
  %r71 = call ptr @bs_int_to_str(i64 %r70)
  %r72 = call ptr @bs_str_concat(ptr %r69, ptr %r71)
  %r73 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r65, ptr %r72)
  store ptr %r73, ptr %r21
  %r74 = alloca i64
  store i64 0, ptr %r74
  br label %while_cond_7
while_cond_7:
  %r75 = load i64, ptr %r74
  %r76 = load i64, ptr %r9
  %r77 = icmp slt i64 %r75, %r76
  br i1 %r77, label %while_body_8, label %while_end_9
while_body_8:
  %r78 = load ptr, ptr %r21
  %r79 = load ptr, ptr %r3
  %r80 = load i64, ptr %r74
  %r81 = getelementptr inbounds i8, ptr %r79, i64 24
  %r82 = load ptr, ptr %r81
  %r83 = getelementptr inbounds i64, ptr %r82, i64 %r80
  %r84 = load i64, ptr %r83
  %r85 = inttoptr i64 %r84 to ptr
  %r86 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r78, ptr %r85)
  %r87 = alloca ptr
  store ptr %r86, ptr %r87
  %r88 = load ptr, ptr %r87
  %r89 = getelementptr i8, ptr %r88, i64 16
  %r90 = load ptr, ptr %r89
  call void @bs_inc_rc(ptr %r90)
  store ptr %r90, ptr %r21
  %r91 = load ptr, ptr %r87
  %r92 = getelementptr i8, ptr %r91, i64 32
  %r93 = load ptr, ptr %r92
  %r94 = call i8 @bs_str_eq(ptr %r93, ptr @.str_11)
  %r95 = icmp ne i8 %r94, 0
  %r96 = alloca i64
  br i1 %r95, label %if_then_10, label %if_else_11
if_then_10:
  %r97 = load ptr, ptr %r21
  %r98 = load ptr, ptr %r87
  %r99 = getelementptr inbounds i8, ptr %r98, i64 24
  %r100 = load ptr, ptr %r99
  %r101 = call ptr @bs_str_concat(ptr @.str_51, ptr %r100)
  %r102 = call ptr @bs_str_concat(ptr %r101, ptr @.str_37)
  %r103 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r97, ptr %r102)
  store ptr %r103, ptr %r21
  store i64 0, ptr %r96
  br label %if_end_12
if_else_11:
  store i64 0, ptr %r96
  br label %if_end_12
if_end_12:
  %r104 = load i64, ptr %r96
  %r105 = load ptr, ptr %r21
  %r106 = load ptr, ptr %r87
  %r107 = getelementptr i8, ptr %r106, i64 24
  %r108 = load ptr, ptr %r107
  %r109 = load ptr, ptr %r87
  %r110 = getelementptr i8, ptr %r109, i64 32
  %r111 = load ptr, ptr %r110
  %r112 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r105, ptr %r108, ptr %r111, ptr @.str_20)
  %r113 = alloca ptr
  store ptr %r112, ptr %r113
  %r114 = load ptr, ptr %r113
  %r115 = getelementptr i8, ptr %r114, i64 16
  %r116 = load ptr, ptr %r115
  call void @bs_inc_rc(ptr %r116)
  store ptr %r116, ptr %r21
  %r117 = load i64, ptr %r74
  %r118 = mul i64 %r117, 8
  %r119 = add i64 24, %r118
  %r120 = alloca i64
  store i64 %r119, ptr %r120
  %r121 = load ptr, ptr %r21
  %r122 = getelementptr i8, ptr %r121, i64 16
  %r123 = load i64, ptr %r122
  %r124 = add i64 %r123, 1
  %r125 = alloca i64
  store i64 %r124, ptr %r125
  %r126 = load ptr, ptr %r21
  %r127 = load i64, ptr %r126
  %r128 = icmp eq i64 %r127, 1
  br i1 %r128, label %reuse_fast_13, label %reuse_slow_14
reuse_fast_13:
  br label %reuse_done_15
reuse_slow_14:
  %r129 = call ptr @bs_record_reuse(ptr %r126, i64 20)
  br label %reuse_done_15
reuse_done_15:
  %r130 = phi ptr [ %r126, %reuse_fast_13 ], [ %r129, %reuse_slow_14 ]
  %r131 = load i64, ptr %r125
  %r132 = getelementptr i8, ptr %r130, i64 16
  store i64 %r131, ptr %r132
  %r133 = load i64, ptr %r125
  %r134 = call ptr @bs_int_to_str(i64 %r133)
  %r135 = call ptr @bs_str_concat(ptr @.str_40, ptr %r134)
  %r136 = call ptr @bs_str_concat(ptr %r135, ptr @.str_41)
  %r137 = load ptr, ptr %r35
  %r138 = call ptr @bs_str_concat(ptr %r136, ptr %r137)
  %r139 = call ptr @bs_str_concat(ptr %r138, ptr @.str_42)
  %r140 = load i64, ptr %r120
  %r141 = call ptr @bs_int_to_str(i64 %r140)
  %r142 = call ptr @bs_str_concat(ptr %r139, ptr %r141)
  %r143 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r130, ptr %r142)
  store ptr %r143, ptr %r21
  %r144 = load ptr, ptr %r21
  %r145 = load ptr, ptr %r113
  %r146 = getelementptr inbounds i8, ptr %r145, i64 24
  %r147 = load ptr, ptr %r146
  %r148 = call ptr @bs_str_concat(ptr @.str_50, ptr %r147)
  %r149 = call ptr @bs_str_concat(ptr %r148, ptr @.str_43)
  %r150 = load i64, ptr %r125
  %r151 = call ptr @bs_int_to_str(i64 %r150)
  %r152 = call ptr @bs_str_concat(ptr %r149, ptr %r151)
  %r153 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r144, ptr %r152)
  store ptr %r153, ptr %r21
  %r154 = load i64, ptr %r74
  %r155 = add i64 %r154, 1
  store i64 %r155, ptr %r74
  %r156 = load ptr, ptr %r113
  call void @bs_dec_rc(ptr %r156)
  %r157 = load ptr, ptr %r87
  call void @bs_dec_rc(ptr %r157)
  br label %while_cond_7
while_end_9:
  %r158 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r159 = load ptr, ptr %r21
  call void @bs_inc_rc(ptr %r159)
  %r160 = getelementptr i8, ptr %r158, i64 16
  store ptr %r159, ptr %r160
  %r161 = load ptr, ptr %r35
  call void @bs_inc_rc(ptr %r161)
  %r162 = getelementptr i8, ptr %r158, i64 24
  store ptr %r161, ptr %r162
  call void @bs_inc_rc(ptr @.str_11)
  %r163 = getelementptr i8, ptr %r158, i64 32
  store ptr @.str_11, ptr %r163
  %r164 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r164)
  %r165 = getelementptr i8, ptr %r158, i64 40
  store ptr %r164, ptr %r165
  %r166 = load ptr, ptr %r21
  %r167 = icmp ne ptr %r166, %r158
  br i1 %r167, label %drop_16, label %skip_drop_17
drop_16:
  call void @bs_dec_rc(ptr %r166)
  br label %skip_drop_17
skip_drop_17:
  ret ptr %r158
}

define ptr @bs_fn_core_llvm_ir_bs_emit_host_call(ptr %arg_ctx, ptr %arg_cap, ptr %arg_method, ptr %arg_args) {
entry:
  %r1 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_cap, ptr %r2
  %r3 = alloca ptr
  store ptr %arg_method, ptr %r3
  %r4 = alloca ptr
  store ptr %arg_args, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = alloca ptr
  store ptr %r5, ptr %r6
  call void @bs_inc_rc(ptr %r5)
  %r7 = alloca i1
  %r8 = load ptr, ptr %r2
  %r9 = call i8 @bs_str_eq(ptr %r8, ptr @.str_52)
  %r10 = icmp ne i8 %r9, 0
  store i1 %r10, ptr %r7
  br i1 %r10, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r11 = load ptr, ptr %r3
  %r12 = call i8 @bs_str_eq(ptr %r11, ptr @.str_53)
  %r13 = icmp ne i8 %r12, 0
  store i1 %r13, ptr %r7
  br label %sc_end_2
sc_end_2:
  %r14 = load i1, ptr %r7
  %r15 = alloca i64
  br i1 %r14, label %if_then_3, label %if_else_4
if_then_3:
  %r16 = load ptr, ptr %r6
  %r17 = load ptr, ptr %r4
  %r18 = getelementptr inbounds i8, ptr %r17, i64 24
  %r19 = load ptr, ptr %r18
  %r20 = getelementptr inbounds i64, ptr %r19, i64 0
  %r21 = load i64, ptr %r20
  %r22 = inttoptr i64 %r21 to ptr
  %r23 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r16, ptr %r22)
  %r24 = alloca ptr
  store ptr %r23, ptr %r24
  %r25 = load ptr, ptr %r24
  %r26 = getelementptr i8, ptr %r25, i64 16
  %r27 = load ptr, ptr %r26
  %r28 = load ptr, ptr %r24
  %r29 = getelementptr i8, ptr %r28, i64 24
  %r30 = load ptr, ptr %r29
  %r31 = load ptr, ptr %r24
  %r32 = getelementptr i8, ptr %r31, i64 32
  %r33 = load ptr, ptr %r32
  %r34 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r27, ptr %r30, ptr %r33, ptr @.str_11)
  %r35 = alloca ptr
  store ptr %r34, ptr %r35
  %r36 = load ptr, ptr %r35
  %r37 = getelementptr i8, ptr %r36, i64 16
  %r38 = load ptr, ptr %r37
  %r39 = load ptr, ptr %r35
  %r40 = getelementptr inbounds i8, ptr %r39, i64 24
  %r41 = load ptr, ptr %r40
  %r42 = call ptr @bs_str_concat(ptr @.str_54, ptr %r41)
  %r43 = call ptr @bs_str_concat(ptr %r42, ptr @.str_37)
  %r44 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r38, ptr %r43)
  store ptr %r44, ptr %r6
  %r45 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r46 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r46)
  %r47 = getelementptr i8, ptr %r45, i64 16
  store ptr %r46, ptr %r47
  call void @bs_inc_rc(ptr @.str_55)
  %r48 = getelementptr i8, ptr %r45, i64 24
  store ptr @.str_55, ptr %r48
  call void @bs_inc_rc(ptr @.str_20)
  %r49 = getelementptr i8, ptr %r45, i64 32
  store ptr @.str_20, ptr %r49
  call void @bs_inc_rc(ptr @.str_56)
  %r50 = getelementptr i8, ptr %r45, i64 40
  store ptr @.str_56, ptr %r50
  %r51 = load ptr, ptr %r35
  %r52 = icmp ne ptr %r51, %r45
  br i1 %r52, label %drop_6, label %skip_drop_7
drop_6:
  call void @bs_dec_rc(ptr %r51)
  br label %skip_drop_7
skip_drop_7:
  %r53 = load ptr, ptr %r24
  %r54 = icmp ne ptr %r53, %r45
  br i1 %r54, label %drop_8, label %skip_drop_9
drop_8:
  call void @bs_dec_rc(ptr %r53)
  br label %skip_drop_9
skip_drop_9:
  %r55 = load ptr, ptr %r6
  %r56 = icmp ne ptr %r55, %r45
  br i1 %r56, label %drop_10, label %skip_drop_11
drop_10:
  call void @bs_dec_rc(ptr %r55)
  br label %skip_drop_11
skip_drop_11:
  ret ptr %r45
if_else_4:
  store i64 0, ptr %r15
  br label %if_end_5
if_end_5:
  %r57 = load i64, ptr %r15
  %r58 = alloca i1
  %r59 = load ptr, ptr %r2
  %r60 = call i8 @bs_str_eq(ptr %r59, ptr @.str_52)
  %r61 = icmp ne i8 %r60, 0
  store i1 %r61, ptr %r58
  br i1 %r61, label %sc_rhs_12, label %sc_end_13
sc_rhs_12:
  %r62 = load ptr, ptr %r3
  %r63 = call i8 @bs_str_eq(ptr %r62, ptr @.str_57)
  %r64 = icmp ne i8 %r63, 0
  store i1 %r64, ptr %r58
  br label %sc_end_13
sc_end_13:
  %r65 = load i1, ptr %r58
  %r66 = alloca i64
  br i1 %r65, label %if_then_14, label %if_else_15
if_then_14:
  %r67 = load ptr, ptr %r6
  %r68 = load ptr, ptr %r4
  %r69 = getelementptr inbounds i8, ptr %r68, i64 24
  %r70 = load ptr, ptr %r69
  %r71 = getelementptr inbounds i64, ptr %r70, i64 0
  %r72 = load i64, ptr %r71
  %r73 = inttoptr i64 %r72 to ptr
  %r74 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r67, ptr %r73)
  %r75 = alloca ptr
  store ptr %r74, ptr %r75
  %r76 = load ptr, ptr %r75
  %r77 = getelementptr i8, ptr %r76, i64 16
  %r78 = load ptr, ptr %r77
  %r79 = load ptr, ptr %r75
  %r80 = getelementptr i8, ptr %r79, i64 24
  %r81 = load ptr, ptr %r80
  %r82 = load ptr, ptr %r75
  %r83 = getelementptr i8, ptr %r82, i64 32
  %r84 = load ptr, ptr %r83
  %r85 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r78, ptr %r81, ptr %r84, ptr @.str_20)
  %r86 = alloca ptr
  store ptr %r85, ptr %r86
  %r87 = load ptr, ptr %r86
  %r88 = getelementptr i8, ptr %r87, i64 16
  %r89 = load ptr, ptr %r88
  %r90 = getelementptr i8, ptr %r89, i64 16
  %r91 = load i64, ptr %r90
  %r92 = add i64 %r91, 1
  %r93 = alloca i64
  store i64 %r92, ptr %r93
  %r94 = load ptr, ptr %r86
  %r95 = getelementptr i8, ptr %r94, i64 16
  %r96 = load ptr, ptr %r95
  %r97 = load i64, ptr %r96
  %r98 = icmp eq i64 %r97, 1
  br i1 %r98, label %reuse_fast_17, label %reuse_slow_18
reuse_fast_17:
  br label %reuse_done_19
reuse_slow_18:
  %r99 = call ptr @bs_record_reuse(ptr %r96, i64 20)
  br label %reuse_done_19
reuse_done_19:
  %r100 = phi ptr [ %r96, %reuse_fast_17 ], [ %r99, %reuse_slow_18 ]
  %r101 = load i64, ptr %r93
  %r102 = getelementptr i8, ptr %r100, i64 16
  store i64 %r101, ptr %r102
  %r103 = load i64, ptr %r93
  %r104 = call ptr @bs_int_to_str(i64 %r103)
  %r105 = call ptr @bs_str_concat(ptr @.str_40, ptr %r104)
  %r106 = call ptr @bs_str_concat(ptr %r105, ptr @.str_58)
  %r107 = load ptr, ptr %r86
  %r108 = getelementptr inbounds i8, ptr %r107, i64 24
  %r109 = load ptr, ptr %r108
  %r110 = call ptr @bs_str_concat(ptr %r106, ptr %r109)
  %r111 = call ptr @bs_str_concat(ptr %r110, ptr @.str_37)
  %r112 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r100, ptr %r111)
  store ptr %r112, ptr %r6
  %r113 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r114 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r114)
  %r115 = getelementptr i8, ptr %r113, i64 16
  store ptr %r114, ptr %r115
  %r116 = load i64, ptr %r93
  %r117 = call ptr @bs_int_to_str(i64 %r116)
  %r118 = call ptr @bs_str_concat(ptr @.str_18, ptr %r117)
  call void @bs_inc_rc(ptr %r118)
  %r119 = getelementptr i8, ptr %r113, i64 24
  store ptr %r118, ptr %r119
  call void @bs_inc_rc(ptr @.str_11)
  %r120 = getelementptr i8, ptr %r113, i64 32
  store ptr @.str_11, ptr %r120
  call void @bs_inc_rc(ptr @.str_59)
  %r121 = getelementptr i8, ptr %r113, i64 40
  store ptr @.str_59, ptr %r121
  %r122 = load ptr, ptr %r86
  %r123 = icmp ne ptr %r122, %r113
  br i1 %r123, label %drop_20, label %skip_drop_21
drop_20:
  call void @bs_dec_rc(ptr %r122)
  br label %skip_drop_21
skip_drop_21:
  %r124 = load ptr, ptr %r75
  %r125 = icmp ne ptr %r124, %r113
  br i1 %r125, label %drop_22, label %skip_drop_23
drop_22:
  call void @bs_dec_rc(ptr %r124)
  br label %skip_drop_23
skip_drop_23:
  %r126 = load ptr, ptr %r6
  %r127 = icmp ne ptr %r126, %r113
  br i1 %r127, label %drop_24, label %skip_drop_25
drop_24:
  call void @bs_dec_rc(ptr %r126)
  br label %skip_drop_25
skip_drop_25:
  ret ptr %r113
if_else_15:
  store i64 0, ptr %r66
  br label %if_end_16
if_end_16:
  %r128 = load i64, ptr %r66
  %r129 = alloca i1
  %r130 = load ptr, ptr %r2
  %r131 = call i8 @bs_str_eq(ptr %r130, ptr @.str_52)
  %r132 = icmp ne i8 %r131, 0
  store i1 %r132, ptr %r129
  br i1 %r132, label %sc_rhs_26, label %sc_end_27
sc_rhs_26:
  %r133 = load ptr, ptr %r3
  %r134 = call i8 @bs_str_eq(ptr %r133, ptr @.str_60)
  %r135 = icmp ne i8 %r134, 0
  store i1 %r135, ptr %r129
  br label %sc_end_27
sc_end_27:
  %r136 = load i1, ptr %r129
  %r137 = alloca i64
  br i1 %r136, label %if_then_28, label %if_else_29
if_then_28:
  %r138 = load ptr, ptr %r6
  %r139 = getelementptr i8, ptr %r138, i64 16
  %r140 = load i64, ptr %r139
  %r141 = add i64 %r140, 1
  %r142 = alloca i64
  store i64 %r141, ptr %r142
  %r143 = load ptr, ptr %r6
  %r144 = load i64, ptr %r143
  %r145 = icmp eq i64 %r144, 1
  br i1 %r145, label %reuse_fast_31, label %reuse_slow_32
reuse_fast_31:
  br label %reuse_done_33
reuse_slow_32:
  %r146 = call ptr @bs_record_reuse(ptr %r143, i64 20)
  br label %reuse_done_33
reuse_done_33:
  %r147 = phi ptr [ %r143, %reuse_fast_31 ], [ %r146, %reuse_slow_32 ]
  %r148 = load i64, ptr %r142
  %r149 = getelementptr i8, ptr %r147, i64 16
  store i64 %r148, ptr %r149
  %r150 = load i64, ptr %r142
  %r151 = call ptr @bs_int_to_str(i64 %r150)
  %r152 = call ptr @bs_str_concat(ptr @.str_40, ptr %r151)
  %r153 = call ptr @bs_str_concat(ptr %r152, ptr @.str_61)
  %r154 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r147, ptr %r153)
  store ptr %r154, ptr %r6
  %r155 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r156 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r156)
  %r157 = getelementptr i8, ptr %r155, i64 16
  store ptr %r156, ptr %r157
  %r158 = load i64, ptr %r142
  %r159 = call ptr @bs_int_to_str(i64 %r158)
  %r160 = call ptr @bs_str_concat(ptr @.str_18, ptr %r159)
  call void @bs_inc_rc(ptr %r160)
  %r161 = getelementptr i8, ptr %r155, i64 24
  store ptr %r160, ptr %r161
  call void @bs_inc_rc(ptr @.str_11)
  %r162 = getelementptr i8, ptr %r155, i64 32
  store ptr @.str_11, ptr %r162
  call void @bs_inc_rc(ptr @.str_62)
  %r163 = getelementptr i8, ptr %r155, i64 40
  store ptr @.str_62, ptr %r163
  %r164 = load ptr, ptr %r6
  %r165 = icmp ne ptr %r164, %r155
  br i1 %r165, label %drop_34, label %skip_drop_35
drop_34:
  call void @bs_dec_rc(ptr %r164)
  br label %skip_drop_35
skip_drop_35:
  ret ptr %r155
if_else_29:
  store i64 0, ptr %r137
  br label %if_end_30
if_end_30:
  %r166 = load i64, ptr %r137
  %r167 = alloca i1
  %r168 = load ptr, ptr %r2
  %r169 = call i8 @bs_str_eq(ptr %r168, ptr @.str_52)
  %r170 = icmp ne i8 %r169, 0
  store i1 %r170, ptr %r167
  br i1 %r170, label %sc_rhs_36, label %sc_end_37
sc_rhs_36:
  %r171 = load ptr, ptr %r3
  %r172 = call i8 @bs_str_eq(ptr %r171, ptr @.str_63)
  %r173 = icmp ne i8 %r172, 0
  store i1 %r173, ptr %r167
  br label %sc_end_37
sc_end_37:
  %r174 = load i1, ptr %r167
  %r175 = alloca i64
  br i1 %r174, label %if_then_38, label %if_else_39
if_then_38:
  %r176 = load ptr, ptr %r6
  %r177 = getelementptr i8, ptr %r176, i64 16
  %r178 = load i64, ptr %r177
  %r179 = add i64 %r178, 1
  %r180 = alloca i64
  store i64 %r179, ptr %r180
  %r181 = load ptr, ptr %r6
  %r182 = load i64, ptr %r181
  %r183 = icmp eq i64 %r182, 1
  br i1 %r183, label %reuse_fast_41, label %reuse_slow_42
reuse_fast_41:
  br label %reuse_done_43
reuse_slow_42:
  %r184 = call ptr @bs_record_reuse(ptr %r181, i64 20)
  br label %reuse_done_43
reuse_done_43:
  %r185 = phi ptr [ %r181, %reuse_fast_41 ], [ %r184, %reuse_slow_42 ]
  %r186 = load i64, ptr %r180
  %r187 = getelementptr i8, ptr %r185, i64 16
  store i64 %r186, ptr %r187
  %r188 = load i64, ptr %r180
  %r189 = call ptr @bs_int_to_str(i64 %r188)
  %r190 = call ptr @bs_str_concat(ptr @.str_40, ptr %r189)
  %r191 = call ptr @bs_str_concat(ptr %r190, ptr @.str_64)
  %r192 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r185, ptr %r191)
  store ptr %r192, ptr %r6
  %r193 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r194 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r194)
  %r195 = getelementptr i8, ptr %r193, i64 16
  store ptr %r194, ptr %r195
  %r196 = load i64, ptr %r180
  %r197 = call ptr @bs_int_to_str(i64 %r196)
  %r198 = call ptr @bs_str_concat(ptr @.str_18, ptr %r197)
  call void @bs_inc_rc(ptr %r198)
  %r199 = getelementptr i8, ptr %r193, i64 24
  store ptr %r198, ptr %r199
  call void @bs_inc_rc(ptr @.str_11)
  %r200 = getelementptr i8, ptr %r193, i64 32
  store ptr @.str_11, ptr %r200
  call void @bs_inc_rc(ptr @.str_6)
  %r201 = getelementptr i8, ptr %r193, i64 40
  store ptr @.str_6, ptr %r201
  %r202 = load ptr, ptr %r6
  %r203 = icmp ne ptr %r202, %r193
  br i1 %r203, label %drop_44, label %skip_drop_45
drop_44:
  call void @bs_dec_rc(ptr %r202)
  br label %skip_drop_45
skip_drop_45:
  ret ptr %r193
if_else_39:
  store i64 0, ptr %r175
  br label %if_end_40
if_end_40:
  %r204 = load i64, ptr %r175
  %r205 = alloca i1
  %r206 = load ptr, ptr %r2
  %r207 = call i8 @bs_str_eq(ptr %r206, ptr @.str_65)
  %r208 = icmp ne i8 %r207, 0
  store i1 %r208, ptr %r205
  br i1 %r208, label %sc_rhs_46, label %sc_end_47
sc_rhs_46:
  %r209 = load ptr, ptr %r3
  %r210 = call i8 @bs_str_eq(ptr %r209, ptr @.str_66)
  %r211 = icmp ne i8 %r210, 0
  store i1 %r211, ptr %r205
  br label %sc_end_47
sc_end_47:
  %r212 = load i1, ptr %r205
  %r213 = alloca i64
  br i1 %r212, label %if_then_48, label %if_else_49
if_then_48:
  %r214 = load ptr, ptr %r6
  %r215 = getelementptr i8, ptr %r214, i64 16
  %r216 = load i64, ptr %r215
  %r217 = add i64 %r216, 1
  %r218 = alloca i64
  store i64 %r217, ptr %r218
  %r219 = load ptr, ptr %r6
  %r220 = load i64, ptr %r219
  %r221 = icmp eq i64 %r220, 1
  br i1 %r221, label %reuse_fast_51, label %reuse_slow_52
reuse_fast_51:
  br label %reuse_done_53
reuse_slow_52:
  %r222 = call ptr @bs_record_reuse(ptr %r219, i64 20)
  br label %reuse_done_53
reuse_done_53:
  %r223 = phi ptr [ %r219, %reuse_fast_51 ], [ %r222, %reuse_slow_52 ]
  %r224 = load i64, ptr %r218
  %r225 = getelementptr i8, ptr %r223, i64 16
  store i64 %r224, ptr %r225
  %r226 = load i64, ptr %r218
  %r227 = call ptr @bs_int_to_str(i64 %r226)
  %r228 = call ptr @bs_str_concat(ptr @.str_40, ptr %r227)
  %r229 = call ptr @bs_str_concat(ptr %r228, ptr @.str_67)
  %r230 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r223, ptr %r229)
  store ptr %r230, ptr %r6
  %r231 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r232 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r232)
  %r233 = getelementptr i8, ptr %r231, i64 16
  store ptr %r232, ptr %r233
  %r234 = load i64, ptr %r218
  %r235 = call ptr @bs_int_to_str(i64 %r234)
  %r236 = call ptr @bs_str_concat(ptr @.str_18, ptr %r235)
  call void @bs_inc_rc(ptr %r236)
  %r237 = getelementptr i8, ptr %r231, i64 24
  store ptr %r236, ptr %r237
  call void @bs_inc_rc(ptr @.str_20)
  %r238 = getelementptr i8, ptr %r231, i64 32
  store ptr @.str_20, ptr %r238
  call void @bs_inc_rc(ptr @.str_3)
  %r239 = getelementptr i8, ptr %r231, i64 40
  store ptr @.str_3, ptr %r239
  %r240 = load ptr, ptr %r6
  %r241 = icmp ne ptr %r240, %r231
  br i1 %r241, label %drop_54, label %skip_drop_55
drop_54:
  call void @bs_dec_rc(ptr %r240)
  br label %skip_drop_55
skip_drop_55:
  ret ptr %r231
if_else_49:
  store i64 0, ptr %r213
  br label %if_end_50
if_end_50:
  %r242 = load i64, ptr %r213
  %r243 = alloca i1
  %r244 = load ptr, ptr %r2
  %r245 = call i8 @bs_str_eq(ptr %r244, ptr @.str_68)
  %r246 = icmp ne i8 %r245, 0
  store i1 %r246, ptr %r243
  br i1 %r246, label %sc_rhs_56, label %sc_end_57
sc_rhs_56:
  %r247 = alloca i1
  %r248 = load ptr, ptr %r3
  %r249 = call i8 @bs_str_eq(ptr %r248, ptr @.str_69)
  %r250 = icmp ne i8 %r249, 0
  store i1 %r250, ptr %r247
  br i1 %r250, label %sc_end_59, label %sc_rhs_58
sc_rhs_58:
  %r251 = load ptr, ptr %r3
  %r252 = call i8 @bs_str_eq(ptr %r251, ptr @.str_70)
  %r253 = icmp ne i8 %r252, 0
  store i1 %r253, ptr %r247
  br label %sc_end_59
sc_end_59:
  %r254 = load i1, ptr %r247
  store i1 %r254, ptr %r243
  br label %sc_end_57
sc_end_57:
  %r255 = load i1, ptr %r243
  %r256 = alloca i64
  br i1 %r255, label %if_then_60, label %if_else_61
if_then_60:
  %r257 = load ptr, ptr %r6
  %r258 = load ptr, ptr %r4
  %r259 = getelementptr inbounds i8, ptr %r258, i64 24
  %r260 = load ptr, ptr %r259
  %r261 = getelementptr inbounds i64, ptr %r260, i64 0
  %r262 = load i64, ptr %r261
  %r263 = inttoptr i64 %r262 to ptr
  %r264 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r257, ptr %r263)
  %r265 = alloca ptr
  store ptr %r264, ptr %r265
  %r266 = load ptr, ptr %r265
  %r267 = getelementptr i8, ptr %r266, i64 16
  %r268 = load ptr, ptr %r267
  %r269 = load ptr, ptr %r265
  %r270 = getelementptr i8, ptr %r269, i64 24
  %r271 = load ptr, ptr %r270
  %r272 = load ptr, ptr %r265
  %r273 = getelementptr i8, ptr %r272, i64 32
  %r274 = load ptr, ptr %r273
  %r275 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r268, ptr %r271, ptr %r274, ptr @.str_11)
  %r276 = alloca ptr
  store ptr %r275, ptr %r276
  %r277 = load ptr, ptr %r3
  %r278 = call i8 @bs_str_eq(ptr %r277, ptr @.str_69)
  %r279 = icmp ne i8 %r278, 0
  %r280 = alloca ptr
  br i1 %r279, label %if_then_63, label %if_else_64
if_then_63:
  store ptr @.str_71, ptr %r280
  br label %if_end_65
if_else_64:
  store ptr @.str_72, ptr %r280
  br label %if_end_65
if_end_65:
  %r281 = load ptr, ptr %r280
  %r282 = alloca ptr
  store ptr %r281, ptr %r282
  call void @bs_inc_rc(ptr %r281)
  %r283 = load ptr, ptr %r276
  %r284 = getelementptr i8, ptr %r283, i64 16
  %r285 = load ptr, ptr %r284
  %r286 = getelementptr i8, ptr %r285, i64 16
  %r287 = load i64, ptr %r286
  %r288 = add i64 %r287, 1
  %r289 = alloca i64
  store i64 %r288, ptr %r289
  %r290 = load ptr, ptr %r276
  %r291 = getelementptr i8, ptr %r290, i64 16
  %r292 = load ptr, ptr %r291
  %r293 = getelementptr i8, ptr %r292, i64 16
  %r294 = load i64, ptr %r293
  %r295 = add i64 %r294, 2
  %r296 = alloca i64
  store i64 %r295, ptr %r296
  %r297 = load ptr, ptr %r276
  %r298 = getelementptr i8, ptr %r297, i64 16
  %r299 = load ptr, ptr %r298
  %r300 = load i64, ptr %r299
  %r301 = icmp eq i64 %r300, 1
  br i1 %r301, label %reuse_fast_66, label %reuse_slow_67
reuse_fast_66:
  br label %reuse_done_68
reuse_slow_67:
  %r302 = call ptr @bs_record_reuse(ptr %r299, i64 20)
  br label %reuse_done_68
reuse_done_68:
  %r303 = phi ptr [ %r299, %reuse_fast_66 ], [ %r302, %reuse_slow_67 ]
  %r304 = load i64, ptr %r296
  %r305 = getelementptr i8, ptr %r303, i64 16
  store i64 %r304, ptr %r305
  store ptr %r303, ptr %r6
  %r306 = load ptr, ptr %r6
  %r307 = load i64, ptr %r289
  %r308 = call ptr @bs_int_to_str(i64 %r307)
  %r309 = call ptr @bs_str_concat(ptr @.str_40, ptr %r308)
  %r310 = call ptr @bs_str_concat(ptr %r309, ptr @.str_73)
  %r311 = load ptr, ptr %r282
  %r312 = call ptr @bs_str_concat(ptr %r310, ptr %r311)
  %r313 = call ptr @bs_str_concat(ptr %r312, ptr @.str_74)
  %r314 = load ptr, ptr %r276
  %r315 = getelementptr inbounds i8, ptr %r314, i64 24
  %r316 = load ptr, ptr %r315
  %r317 = call ptr @bs_str_concat(ptr %r313, ptr %r316)
  %r318 = call ptr @bs_str_concat(ptr %r317, ptr @.str_37)
  %r319 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r306, ptr %r318)
  store ptr %r319, ptr %r6
  %r320 = load ptr, ptr %r6
  %r321 = load i64, ptr %r296
  %r322 = call ptr @bs_int_to_str(i64 %r321)
  %r323 = call ptr @bs_str_concat(ptr @.str_40, ptr %r322)
  %r324 = call ptr @bs_str_concat(ptr %r323, ptr @.str_75)
  %r325 = load i64, ptr %r289
  %r326 = call ptr @bs_int_to_str(i64 %r325)
  %r327 = call ptr @bs_str_concat(ptr %r324, ptr %r326)
  %r328 = call ptr @bs_str_concat(ptr %r327, ptr @.str_25)
  %r329 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r320, ptr %r328)
  store ptr %r329, ptr %r6
  %r330 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r331 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r331)
  %r332 = getelementptr i8, ptr %r330, i64 16
  store ptr %r331, ptr %r332
  %r333 = load i64, ptr %r296
  %r334 = call ptr @bs_int_to_str(i64 %r333)
  %r335 = call ptr @bs_str_concat(ptr @.str_18, ptr %r334)
  call void @bs_inc_rc(ptr %r335)
  %r336 = getelementptr i8, ptr %r330, i64 24
  store ptr %r335, ptr %r336
  call void @bs_inc_rc(ptr @.str_19)
  %r337 = getelementptr i8, ptr %r330, i64 32
  store ptr @.str_19, ptr %r337
  call void @bs_inc_rc(ptr @.str_26)
  %r338 = getelementptr i8, ptr %r330, i64 40
  store ptr @.str_26, ptr %r338
  %r339 = load ptr, ptr %r282
  %r340 = icmp ne ptr %r339, %r330
  br i1 %r340, label %drop_69, label %skip_drop_70
drop_69:
  call void @bs_dec_rc(ptr %r339)
  br label %skip_drop_70
skip_drop_70:
  %r341 = load ptr, ptr %r276
  %r342 = icmp ne ptr %r341, %r330
  br i1 %r342, label %drop_71, label %skip_drop_72
drop_71:
  call void @bs_dec_rc(ptr %r341)
  br label %skip_drop_72
skip_drop_72:
  %r343 = load ptr, ptr %r265
  %r344 = icmp ne ptr %r343, %r330
  br i1 %r344, label %drop_73, label %skip_drop_74
drop_73:
  call void @bs_dec_rc(ptr %r343)
  br label %skip_drop_74
skip_drop_74:
  %r345 = load ptr, ptr %r6
  %r346 = icmp ne ptr %r345, %r330
  br i1 %r346, label %drop_75, label %skip_drop_76
drop_75:
  call void @bs_dec_rc(ptr %r345)
  br label %skip_drop_76
skip_drop_76:
  ret ptr %r330
if_else_61:
  store i64 0, ptr %r256
  br label %if_end_62
if_end_62:
  %r347 = load i64, ptr %r256
  %r348 = alloca i1
  %r349 = load ptr, ptr %r2
  %r350 = call i8 @bs_str_eq(ptr %r349, ptr @.str_68)
  %r351 = icmp ne i8 %r350, 0
  store i1 %r351, ptr %r348
  br i1 %r351, label %sc_rhs_77, label %sc_end_78
sc_rhs_77:
  %r352 = alloca i1
  %r353 = alloca i1
  %r354 = alloca i1
  %r355 = alloca i1
  %r356 = load ptr, ptr %r3
  %r357 = call i8 @bs_str_eq(ptr %r356, ptr @.str_76)
  %r358 = icmp ne i8 %r357, 0
  store i1 %r358, ptr %r355
  br i1 %r358, label %sc_end_80, label %sc_rhs_79
sc_rhs_79:
  %r359 = load ptr, ptr %r3
  %r360 = call i8 @bs_str_eq(ptr %r359, ptr @.str_77)
  %r361 = icmp ne i8 %r360, 0
  store i1 %r361, ptr %r355
  br label %sc_end_80
sc_end_80:
  %r362 = load i1, ptr %r355
  store i1 %r362, ptr %r354
  br i1 %r362, label %sc_end_82, label %sc_rhs_81
sc_rhs_81:
  %r363 = load ptr, ptr %r3
  %r364 = call i8 @bs_str_eq(ptr %r363, ptr @.str_78)
  %r365 = icmp ne i8 %r364, 0
  store i1 %r365, ptr %r354
  br label %sc_end_82
sc_end_82:
  %r366 = load i1, ptr %r354
  store i1 %r366, ptr %r353
  br i1 %r366, label %sc_end_84, label %sc_rhs_83
sc_rhs_83:
  %r367 = load ptr, ptr %r3
  %r368 = call i8 @bs_str_eq(ptr %r367, ptr @.str_79)
  %r369 = icmp ne i8 %r368, 0
  store i1 %r369, ptr %r353
  br label %sc_end_84
sc_end_84:
  %r370 = load i1, ptr %r353
  store i1 %r370, ptr %r352
  br i1 %r370, label %sc_end_86, label %sc_rhs_85
sc_rhs_85:
  %r371 = load ptr, ptr %r3
  %r372 = call i8 @bs_str_eq(ptr %r371, ptr @.str_80)
  %r373 = icmp ne i8 %r372, 0
  store i1 %r373, ptr %r352
  br label %sc_end_86
sc_end_86:
  %r374 = load i1, ptr %r352
  store i1 %r374, ptr %r348
  br label %sc_end_78
sc_end_78:
  %r375 = load i1, ptr %r348
  %r376 = alloca i64
  br i1 %r375, label %if_then_87, label %if_else_88
if_then_87:
  %r377 = load ptr, ptr %r6
  %r378 = load ptr, ptr %r4
  %r379 = getelementptr inbounds i8, ptr %r378, i64 24
  %r380 = load ptr, ptr %r379
  %r381 = getelementptr inbounds i64, ptr %r380, i64 0
  %r382 = load i64, ptr %r381
  %r383 = inttoptr i64 %r382 to ptr
  %r384 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r377, ptr %r383)
  %r385 = alloca ptr
  store ptr %r384, ptr %r385
  %r386 = load ptr, ptr %r385
  %r387 = getelementptr i8, ptr %r386, i64 16
  %r388 = load ptr, ptr %r387
  %r389 = load ptr, ptr %r385
  %r390 = getelementptr i8, ptr %r389, i64 24
  %r391 = load ptr, ptr %r390
  %r392 = load ptr, ptr %r385
  %r393 = getelementptr i8, ptr %r392, i64 32
  %r394 = load ptr, ptr %r393
  %r395 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r388, ptr %r391, ptr %r394, ptr @.str_11)
  %r396 = alloca ptr
  store ptr %r395, ptr %r396
  %r397 = load ptr, ptr %r3
  %r398 = alloca ptr
  %r399 = call i8 @bs_str_eq(ptr %r397, ptr @.str_76)
  %r400 = icmp ne i8 %r399, 0
  br i1 %r400, label %m_hit_91, label %m_next_92
m_hit_91:
  store ptr @.str_81, ptr %r398
  br label %match_end_90
m_next_92:
  %r401 = call i8 @bs_str_eq(ptr %r397, ptr @.str_77)
  %r402 = icmp ne i8 %r401, 0
  br i1 %r402, label %m_hit_93, label %m_next_94
m_hit_93:
  store ptr @.str_82, ptr %r398
  br label %match_end_90
m_next_94:
  %r403 = call i8 @bs_str_eq(ptr %r397, ptr @.str_78)
  %r404 = icmp ne i8 %r403, 0
  br i1 %r404, label %m_hit_95, label %m_next_96
m_hit_95:
  store ptr @.str_83, ptr %r398
  br label %match_end_90
m_next_96:
  %r405 = call i8 @bs_str_eq(ptr %r397, ptr @.str_79)
  %r406 = icmp ne i8 %r405, 0
  br i1 %r406, label %m_hit_97, label %m_next_98
m_hit_97:
  store ptr @.str_84, ptr %r398
  br label %match_end_90
m_next_98:
  store ptr @.str_85, ptr %r398
  br label %match_end_90
match_end_90:
  %r407 = load ptr, ptr %r398
  %r408 = alloca ptr
  store ptr %r407, ptr %r408
  call void @bs_inc_rc(ptr %r407)
  %r409 = load ptr, ptr %r3
  %r410 = alloca ptr
  %r411 = call i8 @bs_str_eq(ptr %r409, ptr @.str_76)
  %r412 = icmp ne i8 %r411, 0
  br i1 %r412, label %m_hit_100, label %m_next_101
m_hit_100:
  store ptr @.str_86, ptr %r410
  br label %match_end_99
m_next_101:
  %r413 = call i8 @bs_str_eq(ptr %r409, ptr @.str_77)
  %r414 = icmp ne i8 %r413, 0
  br i1 %r414, label %m_hit_102, label %m_next_103
m_hit_102:
  store ptr @.str_87, ptr %r410
  br label %match_end_99
m_next_103:
  %r415 = call i8 @bs_str_eq(ptr %r409, ptr @.str_78)
  %r416 = icmp ne i8 %r415, 0
  br i1 %r416, label %m_hit_104, label %m_next_105
m_hit_104:
  store ptr @.str_88, ptr %r410
  br label %match_end_99
m_next_105:
  store ptr @.str_89, ptr %r410
  br label %match_end_99
match_end_99:
  %r417 = load ptr, ptr %r410
  %r418 = alloca ptr
  store ptr %r417, ptr %r418
  call void @bs_inc_rc(ptr %r417)
  %r419 = load ptr, ptr %r396
  %r420 = getelementptr i8, ptr %r419, i64 16
  %r421 = load ptr, ptr %r420
  %r422 = getelementptr i8, ptr %r421, i64 16
  %r423 = load i64, ptr %r422
  %r424 = add i64 %r423, 1
  %r425 = alloca i64
  store i64 %r424, ptr %r425
  %r426 = load ptr, ptr %r396
  %r427 = getelementptr i8, ptr %r426, i64 16
  %r428 = load ptr, ptr %r427
  %r429 = load i64, ptr %r428
  %r430 = icmp eq i64 %r429, 1
  br i1 %r430, label %reuse_fast_106, label %reuse_slow_107
reuse_fast_106:
  br label %reuse_done_108
reuse_slow_107:
  %r431 = call ptr @bs_record_reuse(ptr %r428, i64 20)
  br label %reuse_done_108
reuse_done_108:
  %r432 = phi ptr [ %r428, %reuse_fast_106 ], [ %r431, %reuse_slow_107 ]
  %r433 = load i64, ptr %r425
  %r434 = getelementptr i8, ptr %r432, i64 16
  store i64 %r433, ptr %r434
  %r435 = load i64, ptr %r425
  %r436 = call ptr @bs_int_to_str(i64 %r435)
  %r437 = call ptr @bs_str_concat(ptr @.str_40, ptr %r436)
  %r438 = call ptr @bs_str_concat(ptr %r437, ptr @.str_90)
  %r439 = load ptr, ptr %r408
  %r440 = call ptr @bs_str_concat(ptr %r438, ptr %r439)
  %r441 = call ptr @bs_str_concat(ptr %r440, ptr @.str_74)
  %r442 = load ptr, ptr %r396
  %r443 = getelementptr inbounds i8, ptr %r442, i64 24
  %r444 = load ptr, ptr %r443
  %r445 = call ptr @bs_str_concat(ptr %r441, ptr %r444)
  %r446 = call ptr @bs_str_concat(ptr %r445, ptr @.str_37)
  %r447 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r432, ptr %r446)
  store ptr %r447, ptr %r6
  %r448 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r449 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r449)
  %r450 = getelementptr i8, ptr %r448, i64 16
  store ptr %r449, ptr %r450
  %r451 = load i64, ptr %r425
  %r452 = call ptr @bs_int_to_str(i64 %r451)
  %r453 = call ptr @bs_str_concat(ptr @.str_18, ptr %r452)
  call void @bs_inc_rc(ptr %r453)
  %r454 = getelementptr i8, ptr %r448, i64 24
  store ptr %r453, ptr %r454
  call void @bs_inc_rc(ptr @.str_11)
  %r455 = getelementptr i8, ptr %r448, i64 32
  store ptr @.str_11, ptr %r455
  %r456 = load ptr, ptr %r418
  call void @bs_inc_rc(ptr %r456)
  %r457 = getelementptr i8, ptr %r448, i64 40
  store ptr %r456, ptr %r457
  %r458 = load ptr, ptr %r418
  %r459 = icmp ne ptr %r458, %r448
  br i1 %r459, label %drop_109, label %skip_drop_110
drop_109:
  call void @bs_dec_rc(ptr %r458)
  br label %skip_drop_110
skip_drop_110:
  %r460 = load ptr, ptr %r408
  %r461 = icmp ne ptr %r460, %r448
  br i1 %r461, label %drop_111, label %skip_drop_112
drop_111:
  call void @bs_dec_rc(ptr %r460)
  br label %skip_drop_112
skip_drop_112:
  %r462 = load ptr, ptr %r396
  %r463 = icmp ne ptr %r462, %r448
  br i1 %r463, label %drop_113, label %skip_drop_114
drop_113:
  call void @bs_dec_rc(ptr %r462)
  br label %skip_drop_114
skip_drop_114:
  %r464 = load ptr, ptr %r385
  %r465 = icmp ne ptr %r464, %r448
  br i1 %r465, label %drop_115, label %skip_drop_116
drop_115:
  call void @bs_dec_rc(ptr %r464)
  br label %skip_drop_116
skip_drop_116:
  %r466 = load ptr, ptr %r6
  %r467 = icmp ne ptr %r466, %r448
  br i1 %r467, label %drop_117, label %skip_drop_118
drop_117:
  call void @bs_dec_rc(ptr %r466)
  br label %skip_drop_118
skip_drop_118:
  ret ptr %r448
if_else_88:
  store i64 0, ptr %r376
  br label %if_end_89
if_end_89:
  %r468 = load i64, ptr %r376
  %r469 = alloca i1
  %r470 = load ptr, ptr %r2
  %r471 = call i8 @bs_str_eq(ptr %r470, ptr @.str_68)
  %r472 = icmp ne i8 %r471, 0
  store i1 %r472, ptr %r469
  br i1 %r472, label %sc_rhs_119, label %sc_end_120
sc_rhs_119:
  %r473 = alloca i1
  %r474 = load ptr, ptr %r3
  %r475 = call i8 @bs_str_eq(ptr %r474, ptr @.str_91)
  %r476 = icmp ne i8 %r475, 0
  store i1 %r476, ptr %r473
  br i1 %r476, label %sc_end_122, label %sc_rhs_121
sc_rhs_121:
  %r477 = load ptr, ptr %r3
  %r478 = call i8 @bs_str_eq(ptr %r477, ptr @.str_92)
  %r479 = icmp ne i8 %r478, 0
  store i1 %r479, ptr %r473
  br label %sc_end_122
sc_end_122:
  %r480 = load i1, ptr %r473
  store i1 %r480, ptr %r469
  br label %sc_end_120
sc_end_120:
  %r481 = load i1, ptr %r469
  %r482 = alloca i64
  br i1 %r481, label %if_then_123, label %if_else_124
if_then_123:
  %r483 = load ptr, ptr %r6
  %r484 = load ptr, ptr %r4
  %r485 = getelementptr inbounds i8, ptr %r484, i64 24
  %r486 = load ptr, ptr %r485
  %r487 = getelementptr inbounds i64, ptr %r486, i64 0
  %r488 = load i64, ptr %r487
  %r489 = inttoptr i64 %r488 to ptr
  %r490 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r483, ptr %r489)
  %r491 = alloca ptr
  store ptr %r490, ptr %r491
  %r492 = load ptr, ptr %r491
  %r493 = getelementptr i8, ptr %r492, i64 16
  %r494 = load ptr, ptr %r493
  %r495 = load ptr, ptr %r491
  %r496 = getelementptr i8, ptr %r495, i64 24
  %r497 = load ptr, ptr %r496
  %r498 = load ptr, ptr %r491
  %r499 = getelementptr i8, ptr %r498, i64 32
  %r500 = load ptr, ptr %r499
  %r501 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r494, ptr %r497, ptr %r500, ptr @.str_11)
  %r502 = alloca ptr
  store ptr %r501, ptr %r502
  %r503 = load ptr, ptr %r502
  %r504 = getelementptr i8, ptr %r503, i64 16
  %r505 = load ptr, ptr %r504
  %r506 = load ptr, ptr %r4
  %r507 = getelementptr inbounds i8, ptr %r506, i64 24
  %r508 = load ptr, ptr %r507
  %r509 = getelementptr inbounds i64, ptr %r508, i64 1
  %r510 = load i64, ptr %r509
  %r511 = inttoptr i64 %r510 to ptr
  %r512 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r505, ptr %r511)
  %r513 = alloca ptr
  store ptr %r512, ptr %r513
  %r514 = load ptr, ptr %r513
  %r515 = getelementptr i8, ptr %r514, i64 16
  %r516 = load ptr, ptr %r515
  %r517 = load ptr, ptr %r513
  %r518 = getelementptr i8, ptr %r517, i64 24
  %r519 = load ptr, ptr %r518
  %r520 = load ptr, ptr %r513
  %r521 = getelementptr i8, ptr %r520, i64 32
  %r522 = load ptr, ptr %r521
  %r523 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r516, ptr %r519, ptr %r522, ptr @.str_11)
  %r524 = alloca ptr
  store ptr %r523, ptr %r524
  %r525 = load ptr, ptr %r3
  %r526 = call i8 @bs_str_eq(ptr %r525, ptr @.str_91)
  %r527 = icmp ne i8 %r526, 0
  %r528 = alloca ptr
  br i1 %r527, label %if_then_126, label %if_else_127
if_then_126:
  store ptr @.str_93, ptr %r528
  br label %if_end_128
if_else_127:
  store ptr @.str_94, ptr %r528
  br label %if_end_128
if_end_128:
  %r529 = load ptr, ptr %r528
  %r530 = alloca ptr
  store ptr %r529, ptr %r530
  call void @bs_inc_rc(ptr %r529)
  %r531 = load ptr, ptr %r524
  %r532 = getelementptr i8, ptr %r531, i64 16
  %r533 = load ptr, ptr %r532
  %r534 = getelementptr i8, ptr %r533, i64 16
  %r535 = load i64, ptr %r534
  %r536 = add i64 %r535, 1
  %r537 = alloca i64
  store i64 %r536, ptr %r537
  %r538 = load ptr, ptr %r524
  %r539 = getelementptr i8, ptr %r538, i64 16
  %r540 = load ptr, ptr %r539
  %r541 = load i64, ptr %r540
  %r542 = icmp eq i64 %r541, 1
  br i1 %r542, label %reuse_fast_129, label %reuse_slow_130
reuse_fast_129:
  br label %reuse_done_131
reuse_slow_130:
  %r543 = call ptr @bs_record_reuse(ptr %r540, i64 20)
  br label %reuse_done_131
reuse_done_131:
  %r544 = phi ptr [ %r540, %reuse_fast_129 ], [ %r543, %reuse_slow_130 ]
  %r545 = load i64, ptr %r537
  %r546 = getelementptr i8, ptr %r544, i64 16
  store i64 %r545, ptr %r546
  %r547 = load i64, ptr %r537
  %r548 = call ptr @bs_int_to_str(i64 %r547)
  %r549 = call ptr @bs_str_concat(ptr @.str_40, ptr %r548)
  %r550 = call ptr @bs_str_concat(ptr %r549, ptr @.str_90)
  %r551 = load ptr, ptr %r530
  %r552 = call ptr @bs_str_concat(ptr %r550, ptr %r551)
  %r553 = call ptr @bs_str_concat(ptr %r552, ptr @.str_74)
  %r554 = load ptr, ptr %r502
  %r555 = getelementptr inbounds i8, ptr %r554, i64 24
  %r556 = load ptr, ptr %r555
  %r557 = call ptr @bs_str_concat(ptr %r553, ptr %r556)
  %r558 = call ptr @bs_str_concat(ptr %r557, ptr @.str_36)
  %r559 = load ptr, ptr %r524
  %r560 = getelementptr inbounds i8, ptr %r559, i64 24
  %r561 = load ptr, ptr %r560
  %r562 = call ptr @bs_str_concat(ptr %r558, ptr %r561)
  %r563 = call ptr @bs_str_concat(ptr %r562, ptr @.str_37)
  %r564 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r544, ptr %r563)
  store ptr %r564, ptr %r6
  %r565 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r566 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r566)
  %r567 = getelementptr i8, ptr %r565, i64 16
  store ptr %r566, ptr %r567
  %r568 = load i64, ptr %r537
  %r569 = call ptr @bs_int_to_str(i64 %r568)
  %r570 = call ptr @bs_str_concat(ptr @.str_18, ptr %r569)
  call void @bs_inc_rc(ptr %r570)
  %r571 = getelementptr i8, ptr %r565, i64 24
  store ptr %r570, ptr %r571
  call void @bs_inc_rc(ptr @.str_11)
  %r572 = getelementptr i8, ptr %r565, i64 32
  store ptr @.str_11, ptr %r572
  call void @bs_inc_rc(ptr @.str_89)
  %r573 = getelementptr i8, ptr %r565, i64 40
  store ptr @.str_89, ptr %r573
  %r574 = load ptr, ptr %r530
  %r575 = icmp ne ptr %r574, %r565
  br i1 %r575, label %drop_132, label %skip_drop_133
drop_132:
  call void @bs_dec_rc(ptr %r574)
  br label %skip_drop_133
skip_drop_133:
  %r576 = load ptr, ptr %r524
  %r577 = icmp ne ptr %r576, %r565
  br i1 %r577, label %drop_134, label %skip_drop_135
drop_134:
  call void @bs_dec_rc(ptr %r576)
  br label %skip_drop_135
skip_drop_135:
  %r578 = load ptr, ptr %r513
  %r579 = icmp ne ptr %r578, %r565
  br i1 %r579, label %drop_136, label %skip_drop_137
drop_136:
  call void @bs_dec_rc(ptr %r578)
  br label %skip_drop_137
skip_drop_137:
  %r580 = load ptr, ptr %r502
  %r581 = icmp ne ptr %r580, %r565
  br i1 %r581, label %drop_138, label %skip_drop_139
drop_138:
  call void @bs_dec_rc(ptr %r580)
  br label %skip_drop_139
skip_drop_139:
  %r582 = load ptr, ptr %r491
  %r583 = icmp ne ptr %r582, %r565
  br i1 %r583, label %drop_140, label %skip_drop_141
drop_140:
  call void @bs_dec_rc(ptr %r582)
  br label %skip_drop_141
skip_drop_141:
  %r584 = load ptr, ptr %r6
  %r585 = icmp ne ptr %r584, %r565
  br i1 %r585, label %drop_142, label %skip_drop_143
drop_142:
  call void @bs_dec_rc(ptr %r584)
  br label %skip_drop_143
skip_drop_143:
  ret ptr %r565
if_else_124:
  store i64 0, ptr %r482
  br label %if_end_125
if_end_125:
  %r586 = load i64, ptr %r482
  %r587 = alloca i1
  %r588 = load ptr, ptr %r2
  %r589 = call i8 @bs_str_eq(ptr %r588, ptr @.str_95)
  %r590 = icmp ne i8 %r589, 0
  store i1 %r590, ptr %r587
  br i1 %r590, label %sc_rhs_144, label %sc_end_145
sc_rhs_144:
  %r591 = load ptr, ptr %r3
  %r592 = call i8 @bs_str_eq(ptr %r591, ptr @.str_96)
  %r593 = icmp ne i8 %r592, 0
  store i1 %r593, ptr %r587
  br label %sc_end_145
sc_end_145:
  %r594 = load i1, ptr %r587
  %r595 = alloca i64
  br i1 %r594, label %if_then_146, label %if_else_147
if_then_146:
  %r596 = load ptr, ptr %r6
  %r597 = load ptr, ptr %r4
  %r598 = getelementptr inbounds i8, ptr %r597, i64 24
  %r599 = load ptr, ptr %r598
  %r600 = getelementptr inbounds i64, ptr %r599, i64 0
  %r601 = load i64, ptr %r600
  %r602 = inttoptr i64 %r601 to ptr
  %r603 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r596, ptr %r602)
  %r604 = alloca ptr
  store ptr %r603, ptr %r604
  %r605 = load ptr, ptr %r604
  %r606 = getelementptr i8, ptr %r605, i64 16
  %r607 = load ptr, ptr %r606
  %r608 = load ptr, ptr %r604
  %r609 = getelementptr i8, ptr %r608, i64 24
  %r610 = load ptr, ptr %r609
  %r611 = load ptr, ptr %r604
  %r612 = getelementptr i8, ptr %r611, i64 32
  %r613 = load ptr, ptr %r612
  %r614 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r607, ptr %r610, ptr %r613, ptr @.str_11)
  %r615 = alloca ptr
  store ptr %r614, ptr %r615
  %r616 = load ptr, ptr %r615
  %r617 = getelementptr i8, ptr %r616, i64 16
  %r618 = load ptr, ptr %r617
  %r619 = load ptr, ptr %r4
  %r620 = getelementptr inbounds i8, ptr %r619, i64 24
  %r621 = load ptr, ptr %r620
  %r622 = getelementptr inbounds i64, ptr %r621, i64 1
  %r623 = load i64, ptr %r622
  %r624 = inttoptr i64 %r623 to ptr
  %r625 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r618, ptr %r624)
  %r626 = alloca ptr
  store ptr %r625, ptr %r626
  %r627 = load ptr, ptr %r626
  %r628 = getelementptr i8, ptr %r627, i64 16
  %r629 = load ptr, ptr %r628
  %r630 = load ptr, ptr %r626
  %r631 = getelementptr i8, ptr %r630, i64 24
  %r632 = load ptr, ptr %r631
  %r633 = load ptr, ptr %r626
  %r634 = getelementptr i8, ptr %r633, i64 32
  %r635 = load ptr, ptr %r634
  %r636 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r629, ptr %r632, ptr %r635, ptr @.str_11)
  %r637 = alloca ptr
  store ptr %r636, ptr %r637
  %r638 = load ptr, ptr %r637
  %r639 = getelementptr i8, ptr %r638, i64 16
  %r640 = load ptr, ptr %r639
  %r641 = getelementptr i8, ptr %r640, i64 16
  %r642 = load i64, ptr %r641
  %r643 = add i64 %r642, 1
  %r644 = alloca i64
  store i64 %r643, ptr %r644
  %r645 = load ptr, ptr %r637
  %r646 = getelementptr i8, ptr %r645, i64 16
  %r647 = load ptr, ptr %r646
  %r648 = load i64, ptr %r647
  %r649 = icmp eq i64 %r648, 1
  br i1 %r649, label %reuse_fast_149, label %reuse_slow_150
reuse_fast_149:
  br label %reuse_done_151
reuse_slow_150:
  %r650 = call ptr @bs_record_reuse(ptr %r647, i64 20)
  br label %reuse_done_151
reuse_done_151:
  %r651 = phi ptr [ %r647, %reuse_fast_149 ], [ %r650, %reuse_slow_150 ]
  %r652 = load i64, ptr %r644
  %r653 = getelementptr i8, ptr %r651, i64 16
  store i64 %r652, ptr %r653
  %r654 = load i64, ptr %r644
  %r655 = call ptr @bs_int_to_str(i64 %r654)
  %r656 = call ptr @bs_str_concat(ptr @.str_40, ptr %r655)
  %r657 = call ptr @bs_str_concat(ptr %r656, ptr @.str_97)
  %r658 = load ptr, ptr %r615
  %r659 = getelementptr inbounds i8, ptr %r658, i64 24
  %r660 = load ptr, ptr %r659
  %r661 = call ptr @bs_str_concat(ptr %r657, ptr %r660)
  %r662 = call ptr @bs_str_concat(ptr %r661, ptr @.str_36)
  %r663 = load ptr, ptr %r637
  %r664 = getelementptr inbounds i8, ptr %r663, i64 24
  %r665 = load ptr, ptr %r664
  %r666 = call ptr @bs_str_concat(ptr %r662, ptr %r665)
  %r667 = call ptr @bs_str_concat(ptr %r666, ptr @.str_37)
  %r668 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r651, ptr %r667)
  store ptr %r668, ptr %r6
  %r669 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r670 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r670)
  %r671 = getelementptr i8, ptr %r669, i64 16
  store ptr %r670, ptr %r671
  %r672 = load i64, ptr %r644
  %r673 = call ptr @bs_int_to_str(i64 %r672)
  %r674 = call ptr @bs_str_concat(ptr @.str_18, ptr %r673)
  call void @bs_inc_rc(ptr %r674)
  %r675 = getelementptr i8, ptr %r669, i64 24
  store ptr %r674, ptr %r675
  call void @bs_inc_rc(ptr @.str_11)
  %r676 = getelementptr i8, ptr %r669, i64 32
  store ptr @.str_11, ptr %r676
  call void @bs_inc_rc(ptr @.str_86)
  %r677 = getelementptr i8, ptr %r669, i64 40
  store ptr @.str_86, ptr %r677
  %r678 = load ptr, ptr %r637
  %r679 = icmp ne ptr %r678, %r669
  br i1 %r679, label %drop_152, label %skip_drop_153
drop_152:
  call void @bs_dec_rc(ptr %r678)
  br label %skip_drop_153
skip_drop_153:
  %r680 = load ptr, ptr %r626
  %r681 = icmp ne ptr %r680, %r669
  br i1 %r681, label %drop_154, label %skip_drop_155
drop_154:
  call void @bs_dec_rc(ptr %r680)
  br label %skip_drop_155
skip_drop_155:
  %r682 = load ptr, ptr %r615
  %r683 = icmp ne ptr %r682, %r669
  br i1 %r683, label %drop_156, label %skip_drop_157
drop_156:
  call void @bs_dec_rc(ptr %r682)
  br label %skip_drop_157
skip_drop_157:
  %r684 = load ptr, ptr %r604
  %r685 = icmp ne ptr %r684, %r669
  br i1 %r685, label %drop_158, label %skip_drop_159
drop_158:
  call void @bs_dec_rc(ptr %r684)
  br label %skip_drop_159
skip_drop_159:
  %r686 = load ptr, ptr %r6
  %r687 = icmp ne ptr %r686, %r669
  br i1 %r687, label %drop_160, label %skip_drop_161
drop_160:
  call void @bs_dec_rc(ptr %r686)
  br label %skip_drop_161
skip_drop_161:
  ret ptr %r669
if_else_147:
  store i64 0, ptr %r595
  br label %if_end_148
if_end_148:
  %r688 = load i64, ptr %r595
  %r689 = alloca i1
  %r690 = load ptr, ptr %r2
  %r691 = call i8 @bs_str_eq(ptr %r690, ptr @.str_98)
  %r692 = icmp ne i8 %r691, 0
  store i1 %r692, ptr %r689
  br i1 %r692, label %sc_rhs_162, label %sc_end_163
sc_rhs_162:
  %r693 = load ptr, ptr %r3
  %r694 = call i8 @bs_str_eq(ptr %r693, ptr @.str_99)
  %r695 = icmp ne i8 %r694, 0
  store i1 %r695, ptr %r689
  br label %sc_end_163
sc_end_163:
  %r696 = load i1, ptr %r689
  %r697 = alloca i64
  br i1 %r696, label %if_then_164, label %if_else_165
if_then_164:
  %r698 = load ptr, ptr %r6
  %r699 = load ptr, ptr %r4
  %r700 = getelementptr inbounds i8, ptr %r699, i64 24
  %r701 = load ptr, ptr %r700
  %r702 = getelementptr inbounds i64, ptr %r701, i64 0
  %r703 = load i64, ptr %r702
  %r704 = inttoptr i64 %r703 to ptr
  %r705 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r698, ptr %r704)
  %r706 = alloca ptr
  store ptr %r705, ptr %r706
  %r707 = load ptr, ptr %r706
  %r708 = getelementptr i8, ptr %r707, i64 16
  %r709 = load ptr, ptr %r708
  %r710 = load ptr, ptr %r706
  %r711 = getelementptr i8, ptr %r710, i64 24
  %r712 = load ptr, ptr %r711
  %r713 = load ptr, ptr %r706
  %r714 = getelementptr i8, ptr %r713, i64 32
  %r715 = load ptr, ptr %r714
  %r716 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r709, ptr %r712, ptr %r715, ptr @.str_11)
  %r717 = alloca ptr
  store ptr %r716, ptr %r717
  %r718 = load ptr, ptr %r717
  %r719 = getelementptr i8, ptr %r718, i64 16
  %r720 = load ptr, ptr %r719
  %r721 = getelementptr i8, ptr %r720, i64 16
  %r722 = load i64, ptr %r721
  %r723 = add i64 %r722, 1
  %r724 = alloca i64
  store i64 %r723, ptr %r724
  %r725 = load ptr, ptr %r717
  %r726 = getelementptr i8, ptr %r725, i64 16
  %r727 = load ptr, ptr %r726
  %r728 = load i64, ptr %r727
  %r729 = icmp eq i64 %r728, 1
  br i1 %r729, label %reuse_fast_167, label %reuse_slow_168
reuse_fast_167:
  br label %reuse_done_169
reuse_slow_168:
  %r730 = call ptr @bs_record_reuse(ptr %r727, i64 20)
  br label %reuse_done_169
reuse_done_169:
  %r731 = phi ptr [ %r727, %reuse_fast_167 ], [ %r730, %reuse_slow_168 ]
  %r732 = load i64, ptr %r724
  %r733 = getelementptr i8, ptr %r731, i64 16
  store i64 %r732, ptr %r733
  %r734 = load i64, ptr %r724
  %r735 = call ptr @bs_int_to_str(i64 %r734)
  %r736 = call ptr @bs_str_concat(ptr @.str_40, ptr %r735)
  %r737 = call ptr @bs_str_concat(ptr %r736, ptr @.str_100)
  %r738 = load ptr, ptr %r717
  %r739 = getelementptr inbounds i8, ptr %r738, i64 24
  %r740 = load ptr, ptr %r739
  %r741 = call ptr @bs_str_concat(ptr %r737, ptr %r740)
  %r742 = call ptr @bs_str_concat(ptr %r741, ptr @.str_37)
  %r743 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r731, ptr %r742)
  store ptr %r743, ptr %r6
  %r744 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r745 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r745)
  %r746 = getelementptr i8, ptr %r744, i64 16
  store ptr %r745, ptr %r746
  %r747 = load i64, ptr %r724
  %r748 = call ptr @bs_int_to_str(i64 %r747)
  %r749 = call ptr @bs_str_concat(ptr @.str_18, ptr %r748)
  call void @bs_inc_rc(ptr %r749)
  %r750 = getelementptr i8, ptr %r744, i64 24
  store ptr %r749, ptr %r750
  call void @bs_inc_rc(ptr @.str_11)
  %r751 = getelementptr i8, ptr %r744, i64 32
  store ptr @.str_11, ptr %r751
  call void @bs_inc_rc(ptr @.str_59)
  %r752 = getelementptr i8, ptr %r744, i64 40
  store ptr @.str_59, ptr %r752
  %r753 = load ptr, ptr %r717
  %r754 = icmp ne ptr %r753, %r744
  br i1 %r754, label %drop_170, label %skip_drop_171
drop_170:
  call void @bs_dec_rc(ptr %r753)
  br label %skip_drop_171
skip_drop_171:
  %r755 = load ptr, ptr %r706
  %r756 = icmp ne ptr %r755, %r744
  br i1 %r756, label %drop_172, label %skip_drop_173
drop_172:
  call void @bs_dec_rc(ptr %r755)
  br label %skip_drop_173
skip_drop_173:
  %r757 = load ptr, ptr %r6
  %r758 = icmp ne ptr %r757, %r744
  br i1 %r758, label %drop_174, label %skip_drop_175
drop_174:
  call void @bs_dec_rc(ptr %r757)
  br label %skip_drop_175
skip_drop_175:
  ret ptr %r744
if_else_165:
  store i64 0, ptr %r697
  br label %if_end_166
if_end_166:
  %r759 = load i64, ptr %r697
  %r760 = alloca i1
  %r761 = load ptr, ptr %r2
  %r762 = call i8 @bs_str_eq(ptr %r761, ptr @.str_101)
  %r763 = icmp ne i8 %r762, 0
  store i1 %r763, ptr %r760
  br i1 %r763, label %sc_rhs_176, label %sc_end_177
sc_rhs_176:
  %r764 = load ptr, ptr %r3
  %r765 = call i8 @bs_str_eq(ptr %r764, ptr @.str_99)
  %r766 = icmp ne i8 %r765, 0
  store i1 %r766, ptr %r760
  br label %sc_end_177
sc_end_177:
  %r767 = load i1, ptr %r760
  %r768 = alloca i64
  br i1 %r767, label %if_then_178, label %if_else_179
if_then_178:
  %r769 = load ptr, ptr %r6
  %r770 = load ptr, ptr %r4
  %r771 = getelementptr inbounds i8, ptr %r770, i64 24
  %r772 = load ptr, ptr %r771
  %r773 = getelementptr inbounds i64, ptr %r772, i64 0
  %r774 = load i64, ptr %r773
  %r775 = inttoptr i64 %r774 to ptr
  %r776 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r769, ptr %r775)
  %r777 = alloca ptr
  store ptr %r776, ptr %r777
  %r778 = load ptr, ptr %r777
  %r779 = getelementptr i8, ptr %r778, i64 16
  %r780 = load ptr, ptr %r779
  %r781 = load ptr, ptr %r777
  %r782 = getelementptr i8, ptr %r781, i64 24
  %r783 = load ptr, ptr %r782
  %r784 = load ptr, ptr %r777
  %r785 = getelementptr i8, ptr %r784, i64 32
  %r786 = load ptr, ptr %r785
  %r787 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r780, ptr %r783, ptr %r786, ptr @.str_11)
  %r788 = alloca ptr
  store ptr %r787, ptr %r788
  %r789 = load ptr, ptr %r788
  %r790 = getelementptr i8, ptr %r789, i64 16
  %r791 = load ptr, ptr %r790
  %r792 = getelementptr i8, ptr %r791, i64 16
  %r793 = load i64, ptr %r792
  %r794 = add i64 %r793, 1
  %r795 = alloca i64
  store i64 %r794, ptr %r795
  %r796 = load ptr, ptr %r788
  %r797 = getelementptr i8, ptr %r796, i64 16
  %r798 = load ptr, ptr %r797
  %r799 = load i64, ptr %r798
  %r800 = icmp eq i64 %r799, 1
  br i1 %r800, label %reuse_fast_181, label %reuse_slow_182
reuse_fast_181:
  br label %reuse_done_183
reuse_slow_182:
  %r801 = call ptr @bs_record_reuse(ptr %r798, i64 20)
  br label %reuse_done_183
reuse_done_183:
  %r802 = phi ptr [ %r798, %reuse_fast_181 ], [ %r801, %reuse_slow_182 ]
  %r803 = load i64, ptr %r795
  %r804 = getelementptr i8, ptr %r802, i64 16
  store i64 %r803, ptr %r804
  %r805 = load i64, ptr %r795
  %r806 = call ptr @bs_int_to_str(i64 %r805)
  %r807 = call ptr @bs_str_concat(ptr @.str_40, ptr %r806)
  %r808 = call ptr @bs_str_concat(ptr %r807, ptr @.str_102)
  %r809 = load ptr, ptr %r788
  %r810 = getelementptr inbounds i8, ptr %r809, i64 24
  %r811 = load ptr, ptr %r810
  %r812 = call ptr @bs_str_concat(ptr %r808, ptr %r811)
  %r813 = call ptr @bs_str_concat(ptr %r812, ptr @.str_37)
  %r814 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r802, ptr %r813)
  store ptr %r814, ptr %r6
  %r815 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r816 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r816)
  %r817 = getelementptr i8, ptr %r815, i64 16
  store ptr %r816, ptr %r817
  %r818 = load i64, ptr %r795
  %r819 = call ptr @bs_int_to_str(i64 %r818)
  %r820 = call ptr @bs_str_concat(ptr @.str_18, ptr %r819)
  call void @bs_inc_rc(ptr %r820)
  %r821 = getelementptr i8, ptr %r815, i64 24
  store ptr %r820, ptr %r821
  call void @bs_inc_rc(ptr @.str_11)
  %r822 = getelementptr i8, ptr %r815, i64 32
  store ptr @.str_11, ptr %r822
  call void @bs_inc_rc(ptr @.str_86)
  %r823 = getelementptr i8, ptr %r815, i64 40
  store ptr @.str_86, ptr %r823
  %r824 = load ptr, ptr %r788
  %r825 = icmp ne ptr %r824, %r815
  br i1 %r825, label %drop_184, label %skip_drop_185
drop_184:
  call void @bs_dec_rc(ptr %r824)
  br label %skip_drop_185
skip_drop_185:
  %r826 = load ptr, ptr %r777
  %r827 = icmp ne ptr %r826, %r815
  br i1 %r827, label %drop_186, label %skip_drop_187
drop_186:
  call void @bs_dec_rc(ptr %r826)
  br label %skip_drop_187
skip_drop_187:
  %r828 = load ptr, ptr %r6
  %r829 = icmp ne ptr %r828, %r815
  br i1 %r829, label %drop_188, label %skip_drop_189
drop_188:
  call void @bs_dec_rc(ptr %r828)
  br label %skip_drop_189
skip_drop_189:
  ret ptr %r815
if_else_179:
  store i64 0, ptr %r768
  br label %if_end_180
if_end_180:
  %r830 = load i64, ptr %r768
  %r831 = alloca i1
  %r832 = load ptr, ptr %r2
  %r833 = call i8 @bs_str_eq(ptr %r832, ptr @.str_101)
  %r834 = icmp ne i8 %r833, 0
  store i1 %r834, ptr %r831
  br i1 %r834, label %sc_rhs_190, label %sc_end_191
sc_rhs_190:
  %r835 = load ptr, ptr %r3
  %r836 = call i8 @bs_str_eq(ptr %r835, ptr @.str_103)
  %r837 = icmp ne i8 %r836, 0
  store i1 %r837, ptr %r831
  br label %sc_end_191
sc_end_191:
  %r838 = load i1, ptr %r831
  %r839 = alloca i64
  br i1 %r838, label %if_then_192, label %if_else_193
if_then_192:
  %r840 = load ptr, ptr %r6
  %r841 = load ptr, ptr %r4
  %r842 = getelementptr inbounds i8, ptr %r841, i64 24
  %r843 = load ptr, ptr %r842
  %r844 = getelementptr inbounds i64, ptr %r843, i64 0
  %r845 = load i64, ptr %r844
  %r846 = inttoptr i64 %r845 to ptr
  %r847 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r840, ptr %r846)
  %r848 = alloca ptr
  store ptr %r847, ptr %r848
  %r849 = load ptr, ptr %r848
  %r850 = getelementptr i8, ptr %r849, i64 16
  %r851 = load ptr, ptr %r850
  %r852 = load ptr, ptr %r848
  %r853 = getelementptr i8, ptr %r852, i64 24
  %r854 = load ptr, ptr %r853
  %r855 = load ptr, ptr %r848
  %r856 = getelementptr i8, ptr %r855, i64 32
  %r857 = load ptr, ptr %r856
  %r858 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r851, ptr %r854, ptr %r857, ptr @.str_11)
  %r859 = alloca ptr
  store ptr %r858, ptr %r859
  %r860 = load ptr, ptr %r859
  %r861 = getelementptr i8, ptr %r860, i64 16
  %r862 = load ptr, ptr %r861
  %r863 = load ptr, ptr %r4
  %r864 = getelementptr inbounds i8, ptr %r863, i64 24
  %r865 = load ptr, ptr %r864
  %r866 = getelementptr inbounds i64, ptr %r865, i64 1
  %r867 = load i64, ptr %r866
  %r868 = inttoptr i64 %r867 to ptr
  %r869 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r862, ptr %r868)
  %r870 = alloca ptr
  store ptr %r869, ptr %r870
  %r871 = load ptr, ptr %r870
  %r872 = getelementptr i8, ptr %r871, i64 16
  %r873 = load ptr, ptr %r872
  %r874 = load ptr, ptr %r870
  %r875 = getelementptr i8, ptr %r874, i64 24
  %r876 = load ptr, ptr %r875
  %r877 = load ptr, ptr %r870
  %r878 = getelementptr i8, ptr %r877, i64 32
  %r879 = load ptr, ptr %r878
  %r880 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r873, ptr %r876, ptr %r879, ptr @.str_11)
  %r881 = alloca ptr
  store ptr %r880, ptr %r881
  %r882 = load ptr, ptr %r881
  %r883 = getelementptr i8, ptr %r882, i64 16
  %r884 = load ptr, ptr %r883
  %r885 = getelementptr i8, ptr %r884, i64 16
  %r886 = load i64, ptr %r885
  %r887 = add i64 %r886, 1
  %r888 = alloca i64
  store i64 %r887, ptr %r888
  %r889 = load ptr, ptr %r881
  %r890 = getelementptr i8, ptr %r889, i64 16
  %r891 = load ptr, ptr %r890
  %r892 = load i64, ptr %r891
  %r893 = icmp eq i64 %r892, 1
  br i1 %r893, label %reuse_fast_195, label %reuse_slow_196
reuse_fast_195:
  br label %reuse_done_197
reuse_slow_196:
  %r894 = call ptr @bs_record_reuse(ptr %r891, i64 20)
  br label %reuse_done_197
reuse_done_197:
  %r895 = phi ptr [ %r891, %reuse_fast_195 ], [ %r894, %reuse_slow_196 ]
  %r896 = load i64, ptr %r888
  %r897 = getelementptr i8, ptr %r895, i64 16
  store i64 %r896, ptr %r897
  %r898 = load i64, ptr %r888
  %r899 = call ptr @bs_int_to_str(i64 %r898)
  %r900 = call ptr @bs_str_concat(ptr @.str_40, ptr %r899)
  %r901 = call ptr @bs_str_concat(ptr %r900, ptr @.str_104)
  %r902 = load ptr, ptr %r859
  %r903 = getelementptr inbounds i8, ptr %r902, i64 24
  %r904 = load ptr, ptr %r903
  %r905 = call ptr @bs_str_concat(ptr %r901, ptr %r904)
  %r906 = call ptr @bs_str_concat(ptr %r905, ptr @.str_36)
  %r907 = load ptr, ptr %r881
  %r908 = getelementptr inbounds i8, ptr %r907, i64 24
  %r909 = load ptr, ptr %r908
  %r910 = call ptr @bs_str_concat(ptr %r906, ptr %r909)
  %r911 = call ptr @bs_str_concat(ptr %r910, ptr @.str_37)
  %r912 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r895, ptr %r911)
  store ptr %r912, ptr %r6
  %r913 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r914 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r914)
  %r915 = getelementptr i8, ptr %r913, i64 16
  store ptr %r914, ptr %r915
  %r916 = load i64, ptr %r888
  %r917 = call ptr @bs_int_to_str(i64 %r916)
  %r918 = call ptr @bs_str_concat(ptr @.str_18, ptr %r917)
  call void @bs_inc_rc(ptr %r918)
  %r919 = getelementptr i8, ptr %r913, i64 24
  store ptr %r918, ptr %r919
  call void @bs_inc_rc(ptr @.str_11)
  %r920 = getelementptr i8, ptr %r913, i64 32
  store ptr @.str_11, ptr %r920
  call void @bs_inc_rc(ptr @.str_86)
  %r921 = getelementptr i8, ptr %r913, i64 40
  store ptr @.str_86, ptr %r921
  %r922 = load ptr, ptr %r881
  %r923 = icmp ne ptr %r922, %r913
  br i1 %r923, label %drop_198, label %skip_drop_199
drop_198:
  call void @bs_dec_rc(ptr %r922)
  br label %skip_drop_199
skip_drop_199:
  %r924 = load ptr, ptr %r870
  %r925 = icmp ne ptr %r924, %r913
  br i1 %r925, label %drop_200, label %skip_drop_201
drop_200:
  call void @bs_dec_rc(ptr %r924)
  br label %skip_drop_201
skip_drop_201:
  %r926 = load ptr, ptr %r859
  %r927 = icmp ne ptr %r926, %r913
  br i1 %r927, label %drop_202, label %skip_drop_203
drop_202:
  call void @bs_dec_rc(ptr %r926)
  br label %skip_drop_203
skip_drop_203:
  %r928 = load ptr, ptr %r848
  %r929 = icmp ne ptr %r928, %r913
  br i1 %r929, label %drop_204, label %skip_drop_205
drop_204:
  call void @bs_dec_rc(ptr %r928)
  br label %skip_drop_205
skip_drop_205:
  %r930 = load ptr, ptr %r6
  %r931 = icmp ne ptr %r930, %r913
  br i1 %r931, label %drop_206, label %skip_drop_207
drop_206:
  call void @bs_dec_rc(ptr %r930)
  br label %skip_drop_207
skip_drop_207:
  ret ptr %r913
if_else_193:
  store i64 0, ptr %r839
  br label %if_end_194
if_end_194:
  %r932 = load i64, ptr %r839
  %r933 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r934 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r934)
  %r935 = getelementptr i8, ptr %r933, i64 16
  store ptr %r934, ptr %r935
  call void @bs_inc_rc(ptr @.str_55)
  %r936 = getelementptr i8, ptr %r933, i64 24
  store ptr @.str_55, ptr %r936
  call void @bs_inc_rc(ptr @.str_20)
  %r937 = getelementptr i8, ptr %r933, i64 32
  store ptr @.str_20, ptr %r937
  call void @bs_inc_rc(ptr @.str_3)
  %r938 = getelementptr i8, ptr %r933, i64 40
  store ptr @.str_3, ptr %r938
  %r939 = load ptr, ptr %r6
  %r940 = icmp ne ptr %r939, %r933
  br i1 %r940, label %drop_208, label %skip_drop_209
drop_208:
  call void @bs_dec_rc(ptr %r939)
  br label %skip_drop_209
skip_drop_209:
  ret ptr %r933
}

define ptr @bs_fn_core_llvm_ir_bs_emit_call(ptr %arg_ctx, ptr %arg_callee, ptr %arg_args) {
entry:
  %r1 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_callee, ptr %r2
  %r3 = alloca ptr
  store ptr %arg_args, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = alloca ptr
  store ptr %r4, ptr %r5
  call void @bs_inc_rc(ptr %r4)
  %r6 = load ptr, ptr %r2
  %r7 = alloca i64
  %r8 = getelementptr i8, ptr %r6, i64 16
  %r9 = load i64, ptr %r8
  %r10 = icmp eq i64 %r9, 19
  br i1 %r10, label %m_hit_2, label %m_next_3
m_hit_2:
  %r11 = getelementptr i8, ptr %r6, i64 24
  %r12 = load i64, ptr %r11
  %r14 = inttoptr i64 %r12 to ptr
  %r13 = alloca ptr
  store ptr %r14, ptr %r13
  %r15 = getelementptr i8, ptr %r6, i64 32
  %r16 = load i64, ptr %r15
  %r18 = inttoptr i64 %r16 to ptr
  %r17 = alloca ptr
  store ptr %r18, ptr %r17
  %r19 = load ptr, ptr %r13
  %r20 = alloca i64
  %r21 = getelementptr i8, ptr %r19, i64 16
  %r22 = load i64, ptr %r21
  %r23 = icmp eq i64 %r22, 15
  br i1 %r23, label %m_hit_5, label %m_next_6
m_hit_5:
  %r24 = getelementptr i8, ptr %r19, i64 24
  %r25 = load i64, ptr %r24
  %r27 = inttoptr i64 %r25 to ptr
  %r26 = alloca ptr
  store ptr %r27, ptr %r26
  %r28 = alloca i1
  %r29 = alloca i1
  %r30 = alloca i1
  %r31 = alloca i1
  %r32 = alloca i1
  %r33 = load ptr, ptr %r26
  %r34 = call i8 @bs_str_eq(ptr %r33, ptr @.str_68)
  %r35 = icmp ne i8 %r34, 0
  store i1 %r35, ptr %r32
  br i1 %r35, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r36 = load ptr, ptr %r26
  %r37 = call i8 @bs_str_eq(ptr %r36, ptr @.str_52)
  %r38 = icmp ne i8 %r37, 0
  store i1 %r38, ptr %r32
  br label %sc_end_8
sc_end_8:
  %r39 = load i1, ptr %r32
  store i1 %r39, ptr %r31
  br i1 %r39, label %sc_end_10, label %sc_rhs_9
sc_rhs_9:
  %r40 = load ptr, ptr %r26
  %r41 = call i8 @bs_str_eq(ptr %r40, ptr @.str_65)
  %r42 = icmp ne i8 %r41, 0
  store i1 %r42, ptr %r31
  br label %sc_end_10
sc_end_10:
  %r43 = load i1, ptr %r31
  store i1 %r43, ptr %r30
  br i1 %r43, label %sc_end_12, label %sc_rhs_11
sc_rhs_11:
  %r44 = load ptr, ptr %r26
  %r45 = call i8 @bs_str_eq(ptr %r44, ptr @.str_98)
  %r46 = icmp ne i8 %r45, 0
  store i1 %r46, ptr %r30
  br label %sc_end_12
sc_end_12:
  %r47 = load i1, ptr %r30
  store i1 %r47, ptr %r29
  br i1 %r47, label %sc_end_14, label %sc_rhs_13
sc_rhs_13:
  %r48 = load ptr, ptr %r26
  %r49 = call i8 @bs_str_eq(ptr %r48, ptr @.str_95)
  %r50 = icmp ne i8 %r49, 0
  store i1 %r50, ptr %r29
  br label %sc_end_14
sc_end_14:
  %r51 = load i1, ptr %r29
  store i1 %r51, ptr %r28
  br i1 %r51, label %sc_end_16, label %sc_rhs_15
sc_rhs_15:
  %r52 = load ptr, ptr %r26
  %r53 = call i8 @bs_str_eq(ptr %r52, ptr @.str_101)
  %r54 = icmp ne i8 %r53, 0
  store i1 %r54, ptr %r28
  br label %sc_end_16
sc_end_16:
  %r55 = load i1, ptr %r28
  %r56 = alloca i64
  br i1 %r55, label %if_then_17, label %if_else_18
if_then_17:
  %r57 = load ptr, ptr %r5
  %r58 = load ptr, ptr %r26
  %r59 = load ptr, ptr %r17
  %r60 = load ptr, ptr %r3
  %r61 = call ptr @bs_fn_core_llvm_ir_bs_emit_host_call(ptr %r57, ptr %r58, ptr %r59, ptr %r60)
  %r62 = load ptr, ptr %r5
  %r63 = icmp ne ptr %r62, %r61
  br i1 %r63, label %drop_20, label %skip_drop_21
drop_20:
  call void @bs_dec_rc(ptr %r62)
  br label %skip_drop_21
skip_drop_21:
  ret ptr %r61
if_else_18:
  store i64 0, ptr %r56
  br label %if_end_19
if_end_19:
  %r64 = load i64, ptr %r56
  %r65 = alloca i1
  %r66 = load ptr, ptr %r26
  %r67 = call i8 @bs_str_eq(ptr %r66, ptr @.str_105)
  %r68 = icmp ne i8 %r67, 0
  store i1 %r68, ptr %r65
  br i1 %r68, label %sc_rhs_22, label %sc_end_23
sc_rhs_22:
  %r69 = load ptr, ptr %r17
  %r70 = call i8 @bs_str_eq(ptr %r69, ptr @.str_106)
  %r71 = icmp ne i8 %r70, 0
  store i1 %r71, ptr %r65
  br label %sc_end_23
sc_end_23:
  %r72 = load i1, ptr %r65
  %r73 = alloca i64
  br i1 %r72, label %if_then_24, label %if_else_25
if_then_24:
  %r74 = load ptr, ptr %r5
  %r75 = getelementptr i8, ptr %r74, i64 16
  %r76 = load i64, ptr %r75
  %r77 = add i64 %r76, 1
  %r78 = alloca i64
  store i64 %r77, ptr %r78
  %r79 = load ptr, ptr %r5
  %r80 = load i64, ptr %r79
  %r81 = icmp eq i64 %r80, 1
  br i1 %r81, label %reuse_fast_27, label %reuse_slow_28
reuse_fast_27:
  br label %reuse_done_29
reuse_slow_28:
  %r82 = call ptr @bs_record_reuse(ptr %r79, i64 20)
  br label %reuse_done_29
reuse_done_29:
  %r83 = phi ptr [ %r79, %reuse_fast_27 ], [ %r82, %reuse_slow_28 ]
  %r84 = load i64, ptr %r78
  %r85 = getelementptr i8, ptr %r83, i64 16
  store i64 %r84, ptr %r85
  %r86 = load i64, ptr %r78
  %r87 = call ptr @bs_int_to_str(i64 %r86)
  %r88 = call ptr @bs_str_concat(ptr @.str_40, ptr %r87)
  %r89 = call ptr @bs_str_concat(ptr %r88, ptr @.str_107)
  %r90 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r83, ptr %r89)
  store ptr %r90, ptr %r5
  %r91 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r92 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r92)
  %r93 = getelementptr i8, ptr %r91, i64 16
  store ptr %r92, ptr %r93
  %r94 = load i64, ptr %r78
  %r95 = call ptr @bs_int_to_str(i64 %r94)
  %r96 = call ptr @bs_str_concat(ptr @.str_18, ptr %r95)
  call void @bs_inc_rc(ptr %r96)
  %r97 = getelementptr i8, ptr %r91, i64 24
  store ptr %r96, ptr %r97
  call void @bs_inc_rc(ptr @.str_11)
  %r98 = getelementptr i8, ptr %r91, i64 32
  store ptr @.str_11, ptr %r98
  call void @bs_inc_rc(ptr @.str_108)
  %r99 = getelementptr i8, ptr %r91, i64 40
  store ptr @.str_108, ptr %r99
  %r100 = load ptr, ptr %r5
  %r101 = icmp ne ptr %r100, %r91
  br i1 %r101, label %drop_30, label %skip_drop_31
drop_30:
  call void @bs_dec_rc(ptr %r100)
  br label %skip_drop_31
skip_drop_31:
  ret ptr %r91
if_else_25:
  store i64 0, ptr %r73
  br label %if_end_26
if_end_26:
  %r102 = load i64, ptr %r73
  %r103 = alloca i1
  %r104 = load ptr, ptr %r26
  %r105 = call i8 @bs_str_eq(ptr %r104, ptr @.str_109)
  %r106 = icmp ne i8 %r105, 0
  store i1 %r106, ptr %r103
  br i1 %r106, label %sc_rhs_32, label %sc_end_33
sc_rhs_32:
  %r107 = load ptr, ptr %r17
  %r108 = call i8 @bs_str_eq(ptr %r107, ptr @.str_110)
  %r109 = icmp ne i8 %r108, 0
  store i1 %r109, ptr %r103
  br label %sc_end_33
sc_end_33:
  %r110 = load i1, ptr %r103
  %r111 = alloca i64
  br i1 %r110, label %if_then_34, label %if_else_35
if_then_34:
  %r112 = load ptr, ptr %r5
  %r113 = load ptr, ptr %r3
  %r114 = getelementptr inbounds i8, ptr %r113, i64 24
  %r115 = load ptr, ptr %r114
  %r116 = getelementptr inbounds i64, ptr %r115, i64 0
  %r117 = load i64, ptr %r116
  %r118 = inttoptr i64 %r117 to ptr
  %r119 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r112, ptr %r118)
  %r120 = alloca ptr
  store ptr %r119, ptr %r120
  %r121 = load ptr, ptr %r120
  %r122 = getelementptr i8, ptr %r121, i64 16
  %r123 = load ptr, ptr %r122
  %r124 = load ptr, ptr %r120
  %r125 = getelementptr i8, ptr %r124, i64 24
  %r126 = load ptr, ptr %r125
  %r127 = load ptr, ptr %r120
  %r128 = getelementptr i8, ptr %r127, i64 32
  %r129 = load ptr, ptr %r128
  %r130 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r123, ptr %r126, ptr %r129, ptr @.str_11)
  %r131 = alloca ptr
  store ptr %r130, ptr %r131
  %r132 = load ptr, ptr %r131
  %r133 = getelementptr i8, ptr %r132, i64 16
  %r134 = load ptr, ptr %r133
  %r135 = getelementptr i8, ptr %r134, i64 16
  %r136 = load i64, ptr %r135
  %r137 = add i64 %r136, 1
  %r138 = alloca i64
  store i64 %r137, ptr %r138
  %r139 = load ptr, ptr %r131
  %r140 = getelementptr i8, ptr %r139, i64 16
  %r141 = load ptr, ptr %r140
  %r142 = load i64, ptr %r141
  %r143 = icmp eq i64 %r142, 1
  br i1 %r143, label %reuse_fast_37, label %reuse_slow_38
reuse_fast_37:
  br label %reuse_done_39
reuse_slow_38:
  %r144 = call ptr @bs_record_reuse(ptr %r141, i64 20)
  br label %reuse_done_39
reuse_done_39:
  %r145 = phi ptr [ %r141, %reuse_fast_37 ], [ %r144, %reuse_slow_38 ]
  %r146 = load i64, ptr %r138
  %r147 = getelementptr i8, ptr %r145, i64 16
  store i64 %r146, ptr %r147
  %r148 = load i64, ptr %r138
  %r149 = call ptr @bs_int_to_str(i64 %r148)
  %r150 = call ptr @bs_str_concat(ptr @.str_40, ptr %r149)
  %r151 = call ptr @bs_str_concat(ptr %r150, ptr @.str_111)
  %r152 = load ptr, ptr %r131
  %r153 = getelementptr inbounds i8, ptr %r152, i64 24
  %r154 = load ptr, ptr %r153
  %r155 = call ptr @bs_str_concat(ptr %r151, ptr %r154)
  %r156 = call ptr @bs_str_concat(ptr %r155, ptr @.str_37)
  %r157 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r145, ptr %r156)
  store ptr %r157, ptr %r5
  %r158 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r159 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r159)
  %r160 = getelementptr i8, ptr %r158, i64 16
  store ptr %r159, ptr %r160
  %r161 = load i64, ptr %r138
  %r162 = call ptr @bs_int_to_str(i64 %r161)
  %r163 = call ptr @bs_str_concat(ptr @.str_18, ptr %r162)
  call void @bs_inc_rc(ptr %r163)
  %r164 = getelementptr i8, ptr %r158, i64 24
  store ptr %r163, ptr %r164
  call void @bs_inc_rc(ptr @.str_11)
  %r165 = getelementptr i8, ptr %r158, i64 32
  store ptr @.str_11, ptr %r165
  call void @bs_inc_rc(ptr @.str_6)
  %r166 = getelementptr i8, ptr %r158, i64 40
  store ptr @.str_6, ptr %r166
  %r167 = load ptr, ptr %r131
  %r168 = icmp ne ptr %r167, %r158
  br i1 %r168, label %drop_40, label %skip_drop_41
drop_40:
  call void @bs_dec_rc(ptr %r167)
  br label %skip_drop_41
skip_drop_41:
  %r169 = load ptr, ptr %r120
  %r170 = icmp ne ptr %r169, %r158
  br i1 %r170, label %drop_42, label %skip_drop_43
drop_42:
  call void @bs_dec_rc(ptr %r169)
  br label %skip_drop_43
skip_drop_43:
  %r171 = load ptr, ptr %r5
  %r172 = icmp ne ptr %r171, %r158
  br i1 %r172, label %drop_44, label %skip_drop_45
drop_44:
  call void @bs_dec_rc(ptr %r171)
  br label %skip_drop_45
skip_drop_45:
  ret ptr %r158
if_else_35:
  store i64 0, ptr %r111
  br label %if_end_36
if_end_36:
  %r173 = load i64, ptr %r111
  %r174 = load ptr, ptr %r26
  %r175 = call ptr @bs_str_concat(ptr %r174, ptr @.str_38)
  %r176 = load ptr, ptr %r17
  %r177 = call ptr @bs_str_concat(ptr %r175, ptr %r176)
  %r178 = alloca ptr
  store ptr %r177, ptr %r178
  %r179 = load ptr, ptr %r5
  %r180 = getelementptr i8, ptr %r179, i64 136
  %r181 = load ptr, ptr %r180
  %r182 = load ptr, ptr %r178
  %r183 = call i8 @bs_map_has(ptr %r181, ptr %r182)
  %r184 = icmp ne i8 %r183, 0
  %r185 = alloca i64
  br i1 %r184, label %if_then_46, label %if_else_47
if_then_46:
  %r186 = load ptr, ptr %r5
  %r187 = getelementptr i8, ptr %r186, i64 136
  %r188 = load ptr, ptr %r187
  %r189 = load ptr, ptr %r178
  %r190 = call ptr @bs_map_get(ptr %r188, ptr %r189)
  %r194 = alloca i64
  %r191 = getelementptr i8, ptr %r190, i64 16
  %r192 = load i64, ptr %r191
  %r193 = icmp eq i64 %r192, 0
  br i1 %r193, label %coal_fb_49, label %coal_ok_50
coal_fb_49:
  store i64 0, ptr %r194
  br label %coal_end_51
coal_ok_50:
  %r195 = getelementptr i8, ptr %r190, i64 24
  %r196 = load i64, ptr %r195
  store i64 %r196, ptr %r194
  br label %coal_end_51
coal_end_51:
  %r197 = load i64, ptr %r194
  %r198 = alloca i64
  store i64 %r197, ptr %r198
  %r199 = load ptr, ptr %r5
  %r200 = load i64, ptr %r198
  %r201 = load ptr, ptr %r3
  %r202 = load ptr, ptr %r26
  %r203 = call ptr @bs_fn_core_llvm_ir_bs_emit_alloc_enum(ptr %r199, i64 %r200, ptr %r201, ptr %r202)
  %r204 = load ptr, ptr %r5
  %r205 = icmp ne ptr %r204, %r203
  br i1 %r205, label %drop_52, label %skip_drop_53
drop_52:
  call void @bs_dec_rc(ptr %r204)
  br label %skip_drop_53
skip_drop_53:
  ret ptr %r203
if_else_47:
  store i64 0, ptr %r185
  br label %if_end_48
if_end_48:
  %r206 = load i64, ptr %r185
  store i64 %r206, ptr %r20
  br label %match_end_4
m_next_6:
  store i64 0, ptr %r20
  br label %match_end_4
match_end_4:
  %r207 = load i64, ptr %r20
  %r208 = load ptr, ptr %r5
  %r209 = load ptr, ptr %r13
  %r210 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r208, ptr %r209)
  %r211 = alloca ptr
  store ptr %r210, ptr %r211
  %r212 = load ptr, ptr %r211
  %r213 = getelementptr i8, ptr %r212, i64 16
  %r214 = load ptr, ptr %r213
  call void @bs_inc_rc(ptr %r214)
  store ptr %r214, ptr %r5
  %r215 = load ptr, ptr %r5
  %r216 = load ptr, ptr %r211
  %r217 = getelementptr i8, ptr %r216, i64 24
  %r218 = load ptr, ptr %r217
  %r219 = load ptr, ptr %r211
  %r220 = getelementptr i8, ptr %r219, i64 32
  %r221 = load ptr, ptr %r220
  %r222 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r215, ptr %r218, ptr %r221, ptr @.str_11)
  %r223 = alloca ptr
  store ptr %r222, ptr %r223
  %r224 = load ptr, ptr %r223
  %r225 = getelementptr i8, ptr %r224, i64 16
  %r226 = load ptr, ptr %r225
  call void @bs_inc_rc(ptr %r226)
  store ptr %r226, ptr %r5
  %r227 = load ptr, ptr %r17
  %r228 = call i8 @bs_str_eq(ptr %r227, ptr @.str_112)
  %r229 = icmp ne i8 %r228, 0
  %r230 = alloca i64
  br i1 %r229, label %if_then_54, label %if_else_55
if_then_54:
  %r231 = load ptr, ptr %r211
  %r232 = getelementptr i8, ptr %r231, i64 40
  %r233 = load ptr, ptr %r232
  %r234 = call i8 @bs_str_starts_with(ptr %r233, ptr @.str_4)
  %r235 = icmp ne i8 %r234, 0
  %r236 = alloca i64
  br i1 %r235, label %if_then_57, label %if_else_58
if_then_57:
  %r237 = load ptr, ptr %r5
  %r238 = getelementptr i8, ptr %r237, i64 16
  %r239 = load i64, ptr %r238
  %r240 = add i64 %r239, 1
  %r241 = alloca i64
  store i64 %r240, ptr %r241
  %r242 = load ptr, ptr %r5
  %r243 = load i64, ptr %r242
  %r244 = icmp eq i64 %r243, 1
  br i1 %r244, label %reuse_fast_60, label %reuse_slow_61
reuse_fast_60:
  br label %reuse_done_62
reuse_slow_61:
  %r245 = call ptr @bs_record_reuse(ptr %r242, i64 20)
  br label %reuse_done_62
reuse_done_62:
  %r246 = phi ptr [ %r242, %reuse_fast_60 ], [ %r245, %reuse_slow_61 ]
  %r247 = load i64, ptr %r241
  %r248 = getelementptr i8, ptr %r246, i64 16
  store i64 %r247, ptr %r248
  %r249 = load i64, ptr %r241
  %r250 = call ptr @bs_int_to_str(i64 %r249)
  %r251 = call ptr @bs_str_concat(ptr @.str_40, ptr %r250)
  %r252 = call ptr @bs_str_concat(ptr %r251, ptr @.str_113)
  %r253 = load ptr, ptr %r223
  %r254 = getelementptr inbounds i8, ptr %r253, i64 24
  %r255 = load ptr, ptr %r254
  %r256 = call ptr @bs_str_concat(ptr %r252, ptr %r255)
  %r257 = call ptr @bs_str_concat(ptr %r256, ptr @.str_37)
  %r258 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r246, ptr %r257)
  store ptr %r258, ptr %r5
  %r259 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r260 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r260)
  %r261 = getelementptr i8, ptr %r259, i64 16
  store ptr %r260, ptr %r261
  %r262 = load i64, ptr %r241
  %r263 = call ptr @bs_int_to_str(i64 %r262)
  %r264 = call ptr @bs_str_concat(ptr @.str_18, ptr %r263)
  call void @bs_inc_rc(ptr %r264)
  %r265 = getelementptr i8, ptr %r259, i64 24
  store ptr %r264, ptr %r265
  call void @bs_inc_rc(ptr @.str_20)
  %r266 = getelementptr i8, ptr %r259, i64 32
  store ptr @.str_20, ptr %r266
  call void @bs_inc_rc(ptr @.str_3)
  %r267 = getelementptr i8, ptr %r259, i64 40
  store ptr @.str_3, ptr %r267
  %r268 = load ptr, ptr %r223
  %r269 = icmp ne ptr %r268, %r259
  br i1 %r269, label %drop_63, label %skip_drop_64
drop_63:
  call void @bs_dec_rc(ptr %r268)
  br label %skip_drop_64
skip_drop_64:
  %r270 = load ptr, ptr %r211
  %r271 = icmp ne ptr %r270, %r259
  br i1 %r271, label %drop_65, label %skip_drop_66
drop_65:
  call void @bs_dec_rc(ptr %r270)
  br label %skip_drop_66
skip_drop_66:
  %r272 = load ptr, ptr %r5
  %r273 = icmp ne ptr %r272, %r259
  br i1 %r273, label %drop_67, label %skip_drop_68
drop_67:
  call void @bs_dec_rc(ptr %r272)
  br label %skip_drop_68
skip_drop_68:
  ret ptr %r259
if_else_58:
  store i64 0, ptr %r236
  br label %if_end_59
if_end_59:
  %r274 = load i64, ptr %r236
  %r275 = load ptr, ptr %r5
  %r276 = getelementptr i8, ptr %r275, i64 16
  %r277 = load i64, ptr %r276
  %r278 = add i64 %r277, 1
  %r279 = alloca i64
  store i64 %r278, ptr %r279
  %r280 = load ptr, ptr %r5
  %r281 = getelementptr i8, ptr %r280, i64 16
  %r282 = load i64, ptr %r281
  %r283 = add i64 %r282, 2
  %r284 = alloca i64
  store i64 %r283, ptr %r284
  %r285 = load ptr, ptr %r5
  %r286 = getelementptr i8, ptr %r285, i64 16
  %r287 = load i64, ptr %r286
  %r288 = add i64 %r287, 3
  %r289 = alloca i64
  store i64 %r288, ptr %r289
  %r290 = load ptr, ptr %r5
  %r291 = load i64, ptr %r290
  %r292 = icmp eq i64 %r291, 1
  br i1 %r292, label %reuse_fast_69, label %reuse_slow_70
reuse_fast_69:
  br label %reuse_done_71
reuse_slow_70:
  %r293 = call ptr @bs_record_reuse(ptr %r290, i64 20)
  br label %reuse_done_71
reuse_done_71:
  %r294 = phi ptr [ %r290, %reuse_fast_69 ], [ %r293, %reuse_slow_70 ]
  %r295 = load i64, ptr %r289
  %r296 = getelementptr i8, ptr %r294, i64 16
  store i64 %r295, ptr %r296
  store ptr %r294, ptr %r5
  %r297 = load ptr, ptr %r5
  %r298 = load i64, ptr %r279
  %r299 = call ptr @bs_int_to_str(i64 %r298)
  %r300 = call ptr @bs_str_concat(ptr @.str_40, ptr %r299)
  %r301 = call ptr @bs_str_concat(ptr %r300, ptr @.str_41)
  %r302 = load ptr, ptr %r223
  %r303 = getelementptr inbounds i8, ptr %r302, i64 24
  %r304 = load ptr, ptr %r303
  %r305 = call ptr @bs_str_concat(ptr %r301, ptr %r304)
  %r306 = call ptr @bs_str_concat(ptr %r305, ptr @.str_114)
  %r307 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r297, ptr %r306)
  store ptr %r307, ptr %r5
  %r308 = load ptr, ptr %r5
  %r309 = load i64, ptr %r284
  %r310 = call ptr @bs_int_to_str(i64 %r309)
  %r311 = call ptr @bs_str_concat(ptr @.str_40, ptr %r310)
  %r312 = call ptr @bs_str_concat(ptr %r311, ptr @.str_115)
  %r313 = load i64, ptr %r279
  %r314 = call ptr @bs_int_to_str(i64 %r313)
  %r315 = call ptr @bs_str_concat(ptr %r312, ptr %r314)
  %r316 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r308, ptr %r315)
  store ptr %r316, ptr %r5
  %r317 = load ptr, ptr %r5
  %r318 = load i64, ptr %r289
  %r319 = call ptr @bs_int_to_str(i64 %r318)
  %r320 = call ptr @bs_str_concat(ptr @.str_40, ptr %r319)
  %r321 = call ptr @bs_str_concat(ptr %r320, ptr @.str_116)
  %r322 = load i64, ptr %r284
  %r323 = call ptr @bs_int_to_str(i64 %r322)
  %r324 = call ptr @bs_str_concat(ptr %r321, ptr %r323)
  %r325 = call ptr @bs_str_concat(ptr %r324, ptr @.str_23)
  %r326 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r317, ptr %r325)
  store ptr %r326, ptr %r5
  %r327 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r328 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r328)
  %r329 = getelementptr i8, ptr %r327, i64 16
  store ptr %r328, ptr %r329
  %r330 = load i64, ptr %r289
  %r331 = call ptr @bs_int_to_str(i64 %r330)
  %r332 = call ptr @bs_str_concat(ptr @.str_18, ptr %r331)
  call void @bs_inc_rc(ptr %r332)
  %r333 = getelementptr i8, ptr %r327, i64 24
  store ptr %r332, ptr %r333
  call void @bs_inc_rc(ptr @.str_20)
  %r334 = getelementptr i8, ptr %r327, i64 32
  store ptr @.str_20, ptr %r334
  call void @bs_inc_rc(ptr @.str_3)
  %r335 = getelementptr i8, ptr %r327, i64 40
  store ptr @.str_3, ptr %r335
  %r336 = load ptr, ptr %r223
  %r337 = icmp ne ptr %r336, %r327
  br i1 %r337, label %drop_72, label %skip_drop_73
drop_72:
  call void @bs_dec_rc(ptr %r336)
  br label %skip_drop_73
skip_drop_73:
  %r338 = load ptr, ptr %r211
  %r339 = icmp ne ptr %r338, %r327
  br i1 %r339, label %drop_74, label %skip_drop_75
drop_74:
  call void @bs_dec_rc(ptr %r338)
  br label %skip_drop_75
skip_drop_75:
  %r340 = load ptr, ptr %r5
  %r341 = icmp ne ptr %r340, %r327
  br i1 %r341, label %drop_76, label %skip_drop_77
drop_76:
  call void @bs_dec_rc(ptr %r340)
  br label %skip_drop_77
skip_drop_77:
  ret ptr %r327
if_else_55:
  store i64 0, ptr %r230
  br label %if_end_56
if_end_56:
  %r342 = load i64, ptr %r230
  %r343 = load ptr, ptr %r17
  %r344 = call i8 @bs_str_eq(ptr %r343, ptr @.str_117)
  %r345 = icmp ne i8 %r344, 0
  %r346 = alloca i64
  br i1 %r345, label %if_then_78, label %if_else_79
if_then_78:
  %r347 = load ptr, ptr %r5
  %r348 = load ptr, ptr %r3
  %r349 = getelementptr inbounds i8, ptr %r348, i64 24
  %r350 = load ptr, ptr %r349
  %r351 = getelementptr inbounds i64, ptr %r350, i64 0
  %r352 = load i64, ptr %r351
  %r353 = inttoptr i64 %r352 to ptr
  %r354 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r347, ptr %r353)
  %r355 = alloca ptr
  store ptr %r354, ptr %r355
  %r356 = load ptr, ptr %r355
  %r357 = getelementptr i8, ptr %r356, i64 16
  %r358 = load ptr, ptr %r357
  %r359 = load ptr, ptr %r355
  %r360 = getelementptr i8, ptr %r359, i64 24
  %r361 = load ptr, ptr %r360
  %r362 = load ptr, ptr %r355
  %r363 = getelementptr i8, ptr %r362, i64 32
  %r364 = load ptr, ptr %r363
  %r365 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r358, ptr %r361, ptr %r364, ptr @.str_20)
  %r366 = alloca ptr
  store ptr %r365, ptr %r366
  %r367 = load ptr, ptr %r366
  %r368 = getelementptr i8, ptr %r367, i64 16
  %r369 = load ptr, ptr %r368
  %r370 = getelementptr i8, ptr %r369, i64 16
  %r371 = load i64, ptr %r370
  %r372 = add i64 %r371, 1
  %r373 = alloca i64
  store i64 %r372, ptr %r373
  %r374 = load ptr, ptr %r366
  %r375 = getelementptr i8, ptr %r374, i64 16
  %r376 = load ptr, ptr %r375
  %r377 = getelementptr i8, ptr %r376, i64 16
  %r378 = load i64, ptr %r377
  %r379 = add i64 %r378, 2
  %r380 = alloca i64
  store i64 %r379, ptr %r380
  %r381 = load ptr, ptr %r366
  %r382 = getelementptr i8, ptr %r381, i64 16
  %r383 = load ptr, ptr %r382
  %r384 = getelementptr i8, ptr %r383, i64 16
  %r385 = load i64, ptr %r384
  %r386 = add i64 %r385, 3
  %r387 = alloca i64
  store i64 %r386, ptr %r387
  %r388 = load ptr, ptr %r366
  %r389 = getelementptr i8, ptr %r388, i64 16
  %r390 = load ptr, ptr %r389
  %r391 = getelementptr i8, ptr %r390, i64 16
  %r392 = load i64, ptr %r391
  %r393 = add i64 %r392, 4
  %r394 = alloca i64
  store i64 %r393, ptr %r394
  %r395 = load ptr, ptr %r366
  %r396 = getelementptr i8, ptr %r395, i64 16
  %r397 = load ptr, ptr %r396
  %r398 = load i64, ptr %r397
  %r399 = icmp eq i64 %r398, 1
  br i1 %r399, label %reuse_fast_81, label %reuse_slow_82
reuse_fast_81:
  br label %reuse_done_83
reuse_slow_82:
  %r400 = call ptr @bs_record_reuse(ptr %r397, i64 20)
  br label %reuse_done_83
reuse_done_83:
  %r401 = phi ptr [ %r397, %reuse_fast_81 ], [ %r400, %reuse_slow_82 ]
  %r402 = load i64, ptr %r394
  %r403 = getelementptr i8, ptr %r401, i64 16
  store i64 %r402, ptr %r403
  store ptr %r401, ptr %r5
  %r404 = load ptr, ptr %r5
  %r405 = load i64, ptr %r373
  %r406 = call ptr @bs_int_to_str(i64 %r405)
  %r407 = call ptr @bs_str_concat(ptr @.str_40, ptr %r406)
  %r408 = call ptr @bs_str_concat(ptr %r407, ptr @.str_118)
  %r409 = load ptr, ptr %r366
  %r410 = getelementptr inbounds i8, ptr %r409, i64 24
  %r411 = load ptr, ptr %r410
  %r412 = call ptr @bs_str_concat(ptr %r408, ptr %r411)
  %r413 = call ptr @bs_str_concat(ptr %r412, ptr @.str_119)
  %r414 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r404, ptr %r413)
  store ptr %r414, ptr %r5
  %r415 = load ptr, ptr %r5
  %r416 = load i64, ptr %r380
  %r417 = call ptr @bs_int_to_str(i64 %r416)
  %r418 = call ptr @bs_str_concat(ptr @.str_40, ptr %r417)
  %r419 = call ptr @bs_str_concat(ptr %r418, ptr @.str_41)
  %r420 = load ptr, ptr %r223
  %r421 = getelementptr inbounds i8, ptr %r420, i64 24
  %r422 = load ptr, ptr %r421
  %r423 = call ptr @bs_str_concat(ptr %r419, ptr %r422)
  %r424 = call ptr @bs_str_concat(ptr %r423, ptr @.str_120)
  %r425 = load i64, ptr %r373
  %r426 = call ptr @bs_int_to_str(i64 %r425)
  %r427 = call ptr @bs_str_concat(ptr %r424, ptr %r426)
  %r428 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r415, ptr %r427)
  store ptr %r428, ptr %r5
  %r429 = load ptr, ptr %r5
  %r430 = load i64, ptr %r387
  %r431 = call ptr @bs_int_to_str(i64 %r430)
  %r432 = call ptr @bs_str_concat(ptr @.str_40, ptr %r431)
  %r433 = call ptr @bs_str_concat(ptr %r432, ptr @.str_121)
  %r434 = load i64, ptr %r380
  %r435 = call ptr @bs_int_to_str(i64 %r434)
  %r436 = call ptr @bs_str_concat(ptr %r433, ptr %r435)
  %r437 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r429, ptr %r436)
  store ptr %r437, ptr %r5
  %r438 = load ptr, ptr %r5
  %r439 = load i64, ptr %r394
  %r440 = call ptr @bs_int_to_str(i64 %r439)
  %r441 = call ptr @bs_str_concat(ptr @.str_40, ptr %r440)
  %r442 = call ptr @bs_str_concat(ptr %r441, ptr @.str_122)
  %r443 = load i64, ptr %r387
  %r444 = call ptr @bs_int_to_str(i64 %r443)
  %r445 = call ptr @bs_str_concat(ptr %r442, ptr %r444)
  %r446 = call ptr @bs_str_concat(ptr %r445, ptr @.str_23)
  %r447 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r438, ptr %r446)
  store ptr %r447, ptr %r5
  %r448 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r449 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r449)
  %r450 = getelementptr i8, ptr %r448, i64 16
  store ptr %r449, ptr %r450
  %r451 = load i64, ptr %r394
  %r452 = call ptr @bs_int_to_str(i64 %r451)
  %r453 = call ptr @bs_str_concat(ptr @.str_18, ptr %r452)
  call void @bs_inc_rc(ptr %r453)
  %r454 = getelementptr i8, ptr %r448, i64 24
  store ptr %r453, ptr %r454
  call void @bs_inc_rc(ptr @.str_20)
  %r455 = getelementptr i8, ptr %r448, i64 32
  store ptr @.str_20, ptr %r455
  call void @bs_inc_rc(ptr @.str_3)
  %r456 = getelementptr i8, ptr %r448, i64 40
  store ptr @.str_3, ptr %r456
  %r457 = load ptr, ptr %r366
  %r458 = icmp ne ptr %r457, %r448
  br i1 %r458, label %drop_84, label %skip_drop_85
drop_84:
  call void @bs_dec_rc(ptr %r457)
  br label %skip_drop_85
skip_drop_85:
  %r459 = load ptr, ptr %r355
  %r460 = icmp ne ptr %r459, %r448
  br i1 %r460, label %drop_86, label %skip_drop_87
drop_86:
  call void @bs_dec_rc(ptr %r459)
  br label %skip_drop_87
skip_drop_87:
  %r461 = load ptr, ptr %r223
  %r462 = icmp ne ptr %r461, %r448
  br i1 %r462, label %drop_88, label %skip_drop_89
drop_88:
  call void @bs_dec_rc(ptr %r461)
  br label %skip_drop_89
skip_drop_89:
  %r463 = load ptr, ptr %r211
  %r464 = icmp ne ptr %r463, %r448
  br i1 %r464, label %drop_90, label %skip_drop_91
drop_90:
  call void @bs_dec_rc(ptr %r463)
  br label %skip_drop_91
skip_drop_91:
  %r465 = load ptr, ptr %r5
  %r466 = icmp ne ptr %r465, %r448
  br i1 %r466, label %drop_92, label %skip_drop_93
drop_92:
  call void @bs_dec_rc(ptr %r465)
  br label %skip_drop_93
skip_drop_93:
  ret ptr %r448
if_else_79:
  store i64 0, ptr %r346
  br label %if_end_80
if_end_80:
  %r467 = load i64, ptr %r346
  %r468 = alloca i1
  %r469 = alloca i1
  %r470 = alloca i1
  %r471 = alloca i1
  %r472 = alloca i1
  %r473 = load ptr, ptr %r17
  %r474 = call i8 @bs_str_eq(ptr %r473, ptr @.str_123)
  %r475 = icmp ne i8 %r474, 0
  store i1 %r475, ptr %r472
  br i1 %r475, label %sc_end_95, label %sc_rhs_94
sc_rhs_94:
  %r476 = load ptr, ptr %r17
  %r477 = call i8 @bs_str_eq(ptr %r476, ptr @.str_124)
  %r478 = icmp ne i8 %r477, 0
  store i1 %r478, ptr %r472
  br label %sc_end_95
sc_end_95:
  %r479 = load i1, ptr %r472
  store i1 %r479, ptr %r471
  br i1 %r479, label %sc_end_97, label %sc_rhs_96
sc_rhs_96:
  %r480 = load ptr, ptr %r17
  %r481 = call i8 @bs_str_eq(ptr %r480, ptr @.str_125)
  %r482 = icmp ne i8 %r481, 0
  store i1 %r482, ptr %r471
  br label %sc_end_97
sc_end_97:
  %r483 = load i1, ptr %r471
  store i1 %r483, ptr %r470
  br i1 %r483, label %sc_end_99, label %sc_rhs_98
sc_rhs_98:
  %r484 = load ptr, ptr %r17
  %r485 = call i8 @bs_str_eq(ptr %r484, ptr @.str_126)
  %r486 = icmp ne i8 %r485, 0
  store i1 %r486, ptr %r470
  br label %sc_end_99
sc_end_99:
  %r487 = load i1, ptr %r470
  store i1 %r487, ptr %r469
  br i1 %r487, label %sc_end_101, label %sc_rhs_100
sc_rhs_100:
  %r488 = load ptr, ptr %r17
  %r489 = call i8 @bs_str_eq(ptr %r488, ptr @.str_127)
  %r490 = icmp ne i8 %r489, 0
  store i1 %r490, ptr %r469
  br label %sc_end_101
sc_end_101:
  %r491 = load i1, ptr %r469
  store i1 %r491, ptr %r468
  br i1 %r491, label %sc_end_103, label %sc_rhs_102
sc_rhs_102:
  %r492 = load ptr, ptr %r17
  %r493 = call i8 @bs_str_eq(ptr %r492, ptr @.str_128)
  %r494 = icmp ne i8 %r493, 0
  store i1 %r494, ptr %r468
  br label %sc_end_103
sc_end_103:
  %r495 = load i1, ptr %r468
  %r496 = alloca i64
  br i1 %r495, label %if_then_104, label %if_else_105
if_then_104:
  %r497 = load ptr, ptr %r17
  %r498 = alloca ptr
  %r499 = call i8 @bs_str_eq(ptr %r497, ptr @.str_123)
  %r500 = icmp ne i8 %r499, 0
  br i1 %r500, label %m_hit_108, label %m_next_109
m_hit_108:
  store ptr @.str_129, ptr %r498
  br label %match_end_107
m_next_109:
  %r501 = call i8 @bs_str_eq(ptr %r497, ptr @.str_124)
  %r502 = icmp ne i8 %r501, 0
  br i1 %r502, label %m_hit_110, label %m_next_111
m_hit_110:
  store ptr @.str_130, ptr %r498
  br label %match_end_107
m_next_111:
  %r503 = call i8 @bs_str_eq(ptr %r497, ptr @.str_125)
  %r504 = icmp ne i8 %r503, 0
  br i1 %r504, label %m_hit_112, label %m_next_113
m_hit_112:
  store ptr @.str_131, ptr %r498
  br label %match_end_107
m_next_113:
  %r505 = call i8 @bs_str_eq(ptr %r497, ptr @.str_126)
  %r506 = icmp ne i8 %r505, 0
  br i1 %r506, label %m_hit_114, label %m_next_115
m_hit_114:
  store ptr @.str_132, ptr %r498
  br label %match_end_107
m_next_115:
  %r507 = call i8 @bs_str_eq(ptr %r497, ptr @.str_127)
  %r508 = icmp ne i8 %r507, 0
  br i1 %r508, label %m_hit_116, label %m_next_117
m_hit_116:
  store ptr @.str_133, ptr %r498
  br label %match_end_107
m_next_117:
  store ptr @.str_134, ptr %r498
  br label %match_end_107
match_end_107:
  %r509 = load ptr, ptr %r498
  %r510 = alloca ptr
  store ptr %r509, ptr %r510
  call void @bs_inc_rc(ptr %r509)
  %r511 = load ptr, ptr %r17
  %r512 = alloca ptr
  %r513 = call i8 @bs_str_eq(ptr %r511, ptr @.str_126)
  %r514 = icmp ne i8 %r513, 0
  br i1 %r514, label %m_hit_119, label %m_next_120
m_hit_119:
  store ptr @.str_62, ptr %r512
  br label %match_end_118
m_next_120:
  %r515 = call i8 @bs_str_eq(ptr %r511, ptr @.str_128)
  %r516 = icmp ne i8 %r515, 0
  br i1 %r516, label %m_hit_121, label %m_next_122
m_hit_121:
  store ptr @.str_62, ptr %r512
  br label %match_end_118
m_next_122:
  %r517 = call i8 @bs_str_eq(ptr %r511, ptr @.str_127)
  %r518 = icmp ne i8 %r517, 0
  br i1 %r518, label %m_hit_123, label %m_next_124
m_hit_123:
  store ptr @.str_135, ptr %r512
  br label %match_end_118
m_next_124:
  store ptr @.str_6, ptr %r512
  br label %match_end_118
match_end_118:
  %r519 = load ptr, ptr %r512
  %r520 = alloca ptr
  store ptr %r519, ptr %r520
  call void @bs_inc_rc(ptr %r519)
  %r521 = load ptr, ptr %r5
  %r522 = getelementptr i8, ptr %r521, i64 16
  %r523 = load i64, ptr %r522
  %r524 = add i64 %r523, 1
  %r525 = alloca i64
  store i64 %r524, ptr %r525
  %r526 = load ptr, ptr %r5
  %r527 = load i64, ptr %r526
  %r528 = icmp eq i64 %r527, 1
  br i1 %r528, label %reuse_fast_125, label %reuse_slow_126
reuse_fast_125:
  br label %reuse_done_127
reuse_slow_126:
  %r529 = call ptr @bs_record_reuse(ptr %r526, i64 20)
  br label %reuse_done_127
reuse_done_127:
  %r530 = phi ptr [ %r526, %reuse_fast_125 ], [ %r529, %reuse_slow_126 ]
  %r531 = load i64, ptr %r525
  %r532 = getelementptr i8, ptr %r530, i64 16
  store i64 %r531, ptr %r532
  %r533 = load i64, ptr %r525
  %r534 = call ptr @bs_int_to_str(i64 %r533)
  %r535 = call ptr @bs_str_concat(ptr @.str_40, ptr %r534)
  %r536 = call ptr @bs_str_concat(ptr %r535, ptr @.str_90)
  %r537 = load ptr, ptr %r510
  %r538 = call ptr @bs_str_concat(ptr %r536, ptr %r537)
  %r539 = call ptr @bs_str_concat(ptr %r538, ptr @.str_74)
  %r540 = load ptr, ptr %r223
  %r541 = getelementptr inbounds i8, ptr %r540, i64 24
  %r542 = load ptr, ptr %r541
  %r543 = call ptr @bs_str_concat(ptr %r539, ptr %r542)
  %r544 = call ptr @bs_str_concat(ptr %r543, ptr @.str_37)
  %r545 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r530, ptr %r544)
  store ptr %r545, ptr %r5
  %r546 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r547 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r547)
  %r548 = getelementptr i8, ptr %r546, i64 16
  store ptr %r547, ptr %r548
  %r549 = load i64, ptr %r525
  %r550 = call ptr @bs_int_to_str(i64 %r549)
  %r551 = call ptr @bs_str_concat(ptr @.str_18, ptr %r550)
  call void @bs_inc_rc(ptr %r551)
  %r552 = getelementptr i8, ptr %r546, i64 24
  store ptr %r551, ptr %r552
  call void @bs_inc_rc(ptr @.str_11)
  %r553 = getelementptr i8, ptr %r546, i64 32
  store ptr @.str_11, ptr %r553
  %r554 = load ptr, ptr %r520
  call void @bs_inc_rc(ptr %r554)
  %r555 = getelementptr i8, ptr %r546, i64 40
  store ptr %r554, ptr %r555
  %r556 = load ptr, ptr %r520
  %r557 = icmp ne ptr %r556, %r546
  br i1 %r557, label %drop_128, label %skip_drop_129
drop_128:
  call void @bs_dec_rc(ptr %r556)
  br label %skip_drop_129
skip_drop_129:
  %r558 = load ptr, ptr %r510
  %r559 = icmp ne ptr %r558, %r546
  br i1 %r559, label %drop_130, label %skip_drop_131
drop_130:
  call void @bs_dec_rc(ptr %r558)
  br label %skip_drop_131
skip_drop_131:
  %r560 = load ptr, ptr %r223
  %r561 = icmp ne ptr %r560, %r546
  br i1 %r561, label %drop_132, label %skip_drop_133
drop_132:
  call void @bs_dec_rc(ptr %r560)
  br label %skip_drop_133
skip_drop_133:
  %r562 = load ptr, ptr %r211
  %r563 = icmp ne ptr %r562, %r546
  br i1 %r563, label %drop_134, label %skip_drop_135
drop_134:
  call void @bs_dec_rc(ptr %r562)
  br label %skip_drop_135
skip_drop_135:
  %r564 = load ptr, ptr %r5
  %r565 = icmp ne ptr %r564, %r546
  br i1 %r565, label %drop_136, label %skip_drop_137
drop_136:
  call void @bs_dec_rc(ptr %r564)
  br label %skip_drop_137
skip_drop_137:
  ret ptr %r546
if_else_105:
  store i64 0, ptr %r496
  br label %if_end_106
if_end_106:
  %r566 = load i64, ptr %r496
  %r567 = alloca i1
  %r568 = alloca i1
  %r569 = alloca i1
  %r570 = load ptr, ptr %r17
  %r571 = call i8 @bs_str_eq(ptr %r570, ptr @.str_136)
  %r572 = icmp ne i8 %r571, 0
  store i1 %r572, ptr %r569
  br i1 %r572, label %sc_end_139, label %sc_rhs_138
sc_rhs_138:
  %r573 = load ptr, ptr %r17
  %r574 = call i8 @bs_str_eq(ptr %r573, ptr @.str_137)
  %r575 = icmp ne i8 %r574, 0
  store i1 %r575, ptr %r569
  br label %sc_end_139
sc_end_139:
  %r576 = load i1, ptr %r569
  store i1 %r576, ptr %r568
  br i1 %r576, label %sc_end_141, label %sc_rhs_140
sc_rhs_140:
  %r577 = load ptr, ptr %r17
  %r578 = call i8 @bs_str_eq(ptr %r577, ptr @.str_138)
  %r579 = icmp ne i8 %r578, 0
  store i1 %r579, ptr %r568
  br label %sc_end_141
sc_end_141:
  %r580 = load i1, ptr %r568
  store i1 %r580, ptr %r567
  br i1 %r580, label %sc_end_143, label %sc_rhs_142
sc_rhs_142:
  %r581 = load ptr, ptr %r17
  %r582 = call i8 @bs_str_eq(ptr %r581, ptr @.str_139)
  %r583 = icmp ne i8 %r582, 0
  store i1 %r583, ptr %r567
  br label %sc_end_143
sc_end_143:
  %r584 = load i1, ptr %r567
  %r585 = alloca i64
  br i1 %r584, label %if_then_144, label %if_else_145
if_then_144:
  %r586 = load ptr, ptr %r5
  %r587 = load ptr, ptr %r3
  %r588 = getelementptr inbounds i8, ptr %r587, i64 24
  %r589 = load ptr, ptr %r588
  %r590 = getelementptr inbounds i64, ptr %r589, i64 0
  %r591 = load i64, ptr %r590
  %r592 = inttoptr i64 %r591 to ptr
  %r593 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r586, ptr %r592)
  %r594 = alloca ptr
  store ptr %r593, ptr %r594
  %r595 = load ptr, ptr %r594
  %r596 = getelementptr i8, ptr %r595, i64 16
  %r597 = load ptr, ptr %r596
  %r598 = load ptr, ptr %r594
  %r599 = getelementptr i8, ptr %r598, i64 24
  %r600 = load ptr, ptr %r599
  %r601 = load ptr, ptr %r594
  %r602 = getelementptr i8, ptr %r601, i64 32
  %r603 = load ptr, ptr %r602
  %r604 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r597, ptr %r600, ptr %r603, ptr @.str_11)
  %r605 = alloca ptr
  store ptr %r604, ptr %r605
  %r606 = load ptr, ptr %r17
  %r607 = alloca ptr
  %r608 = call i8 @bs_str_eq(ptr %r606, ptr @.str_136)
  %r609 = icmp ne i8 %r608, 0
  br i1 %r609, label %m_hit_148, label %m_next_149
m_hit_148:
  store ptr @.str_140, ptr %r607
  br label %match_end_147
m_next_149:
  %r610 = call i8 @bs_str_eq(ptr %r606, ptr @.str_137)
  %r611 = icmp ne i8 %r610, 0
  br i1 %r611, label %m_hit_150, label %m_next_151
m_hit_150:
  store ptr @.str_141, ptr %r607
  br label %match_end_147
m_next_151:
  %r612 = call i8 @bs_str_eq(ptr %r606, ptr @.str_138)
  %r613 = icmp ne i8 %r612, 0
  br i1 %r613, label %m_hit_152, label %m_next_153
m_hit_152:
  store ptr @.str_142, ptr %r607
  br label %match_end_147
m_next_153:
  store ptr @.str_143, ptr %r607
  br label %match_end_147
match_end_147:
  %r614 = load ptr, ptr %r607
  %r615 = alloca ptr
  store ptr %r614, ptr %r615
  call void @bs_inc_rc(ptr %r614)
  %r616 = load ptr, ptr %r605
  %r617 = getelementptr i8, ptr %r616, i64 16
  %r618 = load ptr, ptr %r617
  %r619 = getelementptr i8, ptr %r618, i64 16
  %r620 = load i64, ptr %r619
  %r621 = add i64 %r620, 1
  %r622 = alloca i64
  store i64 %r621, ptr %r622
  %r623 = load ptr, ptr %r605
  %r624 = getelementptr i8, ptr %r623, i64 16
  %r625 = load ptr, ptr %r624
  %r626 = getelementptr i8, ptr %r625, i64 16
  %r627 = load i64, ptr %r626
  %r628 = add i64 %r627, 2
  %r629 = alloca i64
  store i64 %r628, ptr %r629
  %r630 = load ptr, ptr %r605
  %r631 = getelementptr i8, ptr %r630, i64 16
  %r632 = load ptr, ptr %r631
  %r633 = load i64, ptr %r632
  %r634 = icmp eq i64 %r633, 1
  br i1 %r634, label %reuse_fast_154, label %reuse_slow_155
reuse_fast_154:
  br label %reuse_done_156
reuse_slow_155:
  %r635 = call ptr @bs_record_reuse(ptr %r632, i64 20)
  br label %reuse_done_156
reuse_done_156:
  %r636 = phi ptr [ %r632, %reuse_fast_154 ], [ %r635, %reuse_slow_155 ]
  %r637 = load i64, ptr %r629
  %r638 = getelementptr i8, ptr %r636, i64 16
  store i64 %r637, ptr %r638
  store ptr %r636, ptr %r5
  %r639 = load ptr, ptr %r5
  %r640 = load i64, ptr %r622
  %r641 = call ptr @bs_int_to_str(i64 %r640)
  %r642 = call ptr @bs_str_concat(ptr @.str_40, ptr %r641)
  %r643 = call ptr @bs_str_concat(ptr %r642, ptr @.str_73)
  %r644 = load ptr, ptr %r615
  %r645 = call ptr @bs_str_concat(ptr %r643, ptr %r644)
  %r646 = call ptr @bs_str_concat(ptr %r645, ptr @.str_74)
  %r647 = load ptr, ptr %r223
  %r648 = getelementptr inbounds i8, ptr %r647, i64 24
  %r649 = load ptr, ptr %r648
  %r650 = call ptr @bs_str_concat(ptr %r646, ptr %r649)
  %r651 = call ptr @bs_str_concat(ptr %r650, ptr @.str_36)
  %r652 = load ptr, ptr %r605
  %r653 = getelementptr inbounds i8, ptr %r652, i64 24
  %r654 = load ptr, ptr %r653
  %r655 = call ptr @bs_str_concat(ptr %r651, ptr %r654)
  %r656 = call ptr @bs_str_concat(ptr %r655, ptr @.str_37)
  %r657 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r639, ptr %r656)
  store ptr %r657, ptr %r5
  %r658 = load ptr, ptr %r5
  %r659 = load i64, ptr %r629
  %r660 = call ptr @bs_int_to_str(i64 %r659)
  %r661 = call ptr @bs_str_concat(ptr @.str_40, ptr %r660)
  %r662 = call ptr @bs_str_concat(ptr %r661, ptr @.str_75)
  %r663 = load i64, ptr %r622
  %r664 = call ptr @bs_int_to_str(i64 %r663)
  %r665 = call ptr @bs_str_concat(ptr %r662, ptr %r664)
  %r666 = call ptr @bs_str_concat(ptr %r665, ptr @.str_25)
  %r667 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r658, ptr %r666)
  store ptr %r667, ptr %r5
  %r668 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r669 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r669)
  %r670 = getelementptr i8, ptr %r668, i64 16
  store ptr %r669, ptr %r670
  %r671 = load i64, ptr %r629
  %r672 = call ptr @bs_int_to_str(i64 %r671)
  %r673 = call ptr @bs_str_concat(ptr @.str_18, ptr %r672)
  call void @bs_inc_rc(ptr %r673)
  %r674 = getelementptr i8, ptr %r668, i64 24
  store ptr %r673, ptr %r674
  call void @bs_inc_rc(ptr @.str_19)
  %r675 = getelementptr i8, ptr %r668, i64 32
  store ptr @.str_19, ptr %r675
  call void @bs_inc_rc(ptr @.str_26)
  %r676 = getelementptr i8, ptr %r668, i64 40
  store ptr @.str_26, ptr %r676
  %r677 = load ptr, ptr %r615
  %r678 = icmp ne ptr %r677, %r668
  br i1 %r678, label %drop_157, label %skip_drop_158
drop_157:
  call void @bs_dec_rc(ptr %r677)
  br label %skip_drop_158
skip_drop_158:
  %r679 = load ptr, ptr %r605
  %r680 = icmp ne ptr %r679, %r668
  br i1 %r680, label %drop_159, label %skip_drop_160
drop_159:
  call void @bs_dec_rc(ptr %r679)
  br label %skip_drop_160
skip_drop_160:
  %r681 = load ptr, ptr %r594
  %r682 = icmp ne ptr %r681, %r668
  br i1 %r682, label %drop_161, label %skip_drop_162
drop_161:
  call void @bs_dec_rc(ptr %r681)
  br label %skip_drop_162
skip_drop_162:
  %r683 = load ptr, ptr %r223
  %r684 = icmp ne ptr %r683, %r668
  br i1 %r684, label %drop_163, label %skip_drop_164
drop_163:
  call void @bs_dec_rc(ptr %r683)
  br label %skip_drop_164
skip_drop_164:
  %r685 = load ptr, ptr %r211
  %r686 = icmp ne ptr %r685, %r668
  br i1 %r686, label %drop_165, label %skip_drop_166
drop_165:
  call void @bs_dec_rc(ptr %r685)
  br label %skip_drop_166
skip_drop_166:
  %r687 = load ptr, ptr %r5
  %r688 = icmp ne ptr %r687, %r668
  br i1 %r688, label %drop_167, label %skip_drop_168
drop_167:
  call void @bs_dec_rc(ptr %r687)
  br label %skip_drop_168
skip_drop_168:
  ret ptr %r668
if_else_145:
  store i64 0, ptr %r585
  br label %if_end_146
if_end_146:
  %r689 = load i64, ptr %r585
  %r690 = alloca i1
  %r691 = alloca i1
  %r692 = load ptr, ptr %r17
  %r693 = call i8 @bs_str_eq(ptr %r692, ptr @.str_144)
  %r694 = icmp ne i8 %r693, 0
  store i1 %r694, ptr %r691
  br i1 %r694, label %sc_end_170, label %sc_rhs_169
sc_rhs_169:
  %r695 = load ptr, ptr %r17
  %r696 = call i8 @bs_str_eq(ptr %r695, ptr @.str_145)
  %r697 = icmp ne i8 %r696, 0
  store i1 %r697, ptr %r691
  br label %sc_end_170
sc_end_170:
  %r698 = load i1, ptr %r691
  store i1 %r698, ptr %r690
  br i1 %r698, label %sc_end_172, label %sc_rhs_171
sc_rhs_171:
  %r699 = load ptr, ptr %r17
  %r700 = call i8 @bs_str_eq(ptr %r699, ptr @.str_99)
  %r701 = icmp ne i8 %r700, 0
  store i1 %r701, ptr %r690
  br label %sc_end_172
sc_end_172:
  %r702 = load i1, ptr %r690
  %r703 = alloca i64
  br i1 %r702, label %if_then_173, label %if_else_174
if_then_173:
  %r704 = load ptr, ptr %r5
  %r705 = load ptr, ptr %r3
  %r706 = getelementptr inbounds i8, ptr %r705, i64 24
  %r707 = load ptr, ptr %r706
  %r708 = getelementptr inbounds i64, ptr %r707, i64 0
  %r709 = load i64, ptr %r708
  %r710 = inttoptr i64 %r709 to ptr
  %r711 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r704, ptr %r710)
  %r712 = alloca ptr
  store ptr %r711, ptr %r712
  %r713 = load ptr, ptr %r712
  %r714 = getelementptr i8, ptr %r713, i64 16
  %r715 = load ptr, ptr %r714
  %r716 = load ptr, ptr %r712
  %r717 = getelementptr i8, ptr %r716, i64 24
  %r718 = load ptr, ptr %r717
  %r719 = load ptr, ptr %r712
  %r720 = getelementptr i8, ptr %r719, i64 32
  %r721 = load ptr, ptr %r720
  %r722 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r715, ptr %r718, ptr %r721, ptr @.str_11)
  %r723 = alloca ptr
  store ptr %r722, ptr %r723
  %r724 = load ptr, ptr %r17
  %r725 = alloca ptr
  %r726 = call i8 @bs_str_eq(ptr %r724, ptr @.str_144)
  %r727 = icmp ne i8 %r726, 0
  br i1 %r727, label %m_hit_177, label %m_next_178
m_hit_177:
  store ptr @.str_146, ptr %r725
  br label %match_end_176
m_next_178:
  %r728 = call i8 @bs_str_eq(ptr %r724, ptr @.str_145)
  %r729 = icmp ne i8 %r728, 0
  br i1 %r729, label %m_hit_179, label %m_next_180
m_hit_179:
  store ptr @.str_147, ptr %r725
  br label %match_end_176
m_next_180:
  store ptr @.str_148, ptr %r725
  br label %match_end_176
match_end_176:
  %r730 = load ptr, ptr %r725
  %r731 = alloca ptr
  store ptr %r730, ptr %r731
  call void @bs_inc_rc(ptr %r730)
  %r732 = load ptr, ptr %r17
  %r733 = call i8 @bs_str_eq(ptr %r732, ptr @.str_144)
  %r734 = icmp ne i8 %r733, 0
  %r735 = alloca ptr
  br i1 %r734, label %if_then_181, label %if_else_182
if_then_181:
  store ptr @.str_62, ptr %r735
  br label %if_end_183
if_else_182:
  %r736 = load ptr, ptr %r17
  %r737 = call i8 @bs_str_eq(ptr %r736, ptr @.str_145)
  %r738 = icmp ne i8 %r737, 0
  %r739 = alloca ptr
  br i1 %r738, label %if_then_184, label %if_else_185
if_then_184:
  store ptr @.str_6, ptr %r739
  br label %if_end_186
if_else_185:
  %r740 = load ptr, ptr %r211
  %r741 = getelementptr i8, ptr %r740, i64 40
  %r742 = load ptr, ptr %r741
  %r743 = call ptr @bs_fn_core_llvm_ir_bs_map_val_ty(ptr %r742)
  %r744 = alloca ptr
  store ptr %r743, ptr %r744
  %r745 = load ptr, ptr %r744
  %r746 = call ptr @bs_str_concat(ptr @.str_7, ptr %r745)
  %r747 = call ptr @bs_str_concat(ptr %r746, ptr @.str_2)
  %r748 = load ptr, ptr %r744
  %r749 = icmp ne ptr %r748, %r747
  br i1 %r749, label %drop_187, label %skip_drop_188
drop_187:
  call void @bs_dec_rc(ptr %r748)
  br label %skip_drop_188
skip_drop_188:
  store ptr %r747, ptr %r739
  br label %if_end_186
if_end_186:
  %r750 = load ptr, ptr %r739
  store ptr %r750, ptr %r735
  br label %if_end_183
if_end_183:
  %r751 = load ptr, ptr %r735
  %r752 = alloca ptr
  store ptr %r751, ptr %r752
  call void @bs_inc_rc(ptr %r751)
  %r753 = load ptr, ptr %r723
  %r754 = getelementptr i8, ptr %r753, i64 16
  %r755 = load ptr, ptr %r754
  %r756 = getelementptr i8, ptr %r755, i64 16
  %r757 = load i64, ptr %r756
  %r758 = add i64 %r757, 1
  %r759 = alloca i64
  store i64 %r758, ptr %r759
  %r760 = load ptr, ptr %r723
  %r761 = getelementptr i8, ptr %r760, i64 16
  %r762 = load ptr, ptr %r761
  %r763 = load i64, ptr %r762
  %r764 = icmp eq i64 %r763, 1
  br i1 %r764, label %reuse_fast_189, label %reuse_slow_190
reuse_fast_189:
  br label %reuse_done_191
reuse_slow_190:
  %r765 = call ptr @bs_record_reuse(ptr %r762, i64 20)
  br label %reuse_done_191
reuse_done_191:
  %r766 = phi ptr [ %r762, %reuse_fast_189 ], [ %r765, %reuse_slow_190 ]
  %r767 = load i64, ptr %r759
  %r768 = getelementptr i8, ptr %r766, i64 16
  store i64 %r767, ptr %r768
  %r769 = load i64, ptr %r759
  %r770 = call ptr @bs_int_to_str(i64 %r769)
  %r771 = call ptr @bs_str_concat(ptr @.str_40, ptr %r770)
  %r772 = call ptr @bs_str_concat(ptr %r771, ptr @.str_90)
  %r773 = load ptr, ptr %r731
  %r774 = call ptr @bs_str_concat(ptr %r772, ptr %r773)
  %r775 = call ptr @bs_str_concat(ptr %r774, ptr @.str_74)
  %r776 = load ptr, ptr %r223
  %r777 = getelementptr inbounds i8, ptr %r776, i64 24
  %r778 = load ptr, ptr %r777
  %r779 = call ptr @bs_str_concat(ptr %r775, ptr %r778)
  %r780 = call ptr @bs_str_concat(ptr %r779, ptr @.str_36)
  %r781 = load ptr, ptr %r723
  %r782 = getelementptr inbounds i8, ptr %r781, i64 24
  %r783 = load ptr, ptr %r782
  %r784 = call ptr @bs_str_concat(ptr %r780, ptr %r783)
  %r785 = call ptr @bs_str_concat(ptr %r784, ptr @.str_37)
  %r786 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r766, ptr %r785)
  store ptr %r786, ptr %r5
  %r787 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r788 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r788)
  %r789 = getelementptr i8, ptr %r787, i64 16
  store ptr %r788, ptr %r789
  %r790 = load i64, ptr %r759
  %r791 = call ptr @bs_int_to_str(i64 %r790)
  %r792 = call ptr @bs_str_concat(ptr @.str_18, ptr %r791)
  call void @bs_inc_rc(ptr %r792)
  %r793 = getelementptr i8, ptr %r787, i64 24
  store ptr %r792, ptr %r793
  call void @bs_inc_rc(ptr @.str_11)
  %r794 = getelementptr i8, ptr %r787, i64 32
  store ptr @.str_11, ptr %r794
  %r795 = load ptr, ptr %r752
  call void @bs_inc_rc(ptr %r795)
  %r796 = getelementptr i8, ptr %r787, i64 40
  store ptr %r795, ptr %r796
  %r797 = load ptr, ptr %r752
  %r798 = icmp ne ptr %r797, %r787
  br i1 %r798, label %drop_192, label %skip_drop_193
drop_192:
  call void @bs_dec_rc(ptr %r797)
  br label %skip_drop_193
skip_drop_193:
  %r799 = load ptr, ptr %r731
  %r800 = icmp ne ptr %r799, %r787
  br i1 %r800, label %drop_194, label %skip_drop_195
drop_194:
  call void @bs_dec_rc(ptr %r799)
  br label %skip_drop_195
skip_drop_195:
  %r801 = load ptr, ptr %r723
  %r802 = icmp ne ptr %r801, %r787
  br i1 %r802, label %drop_196, label %skip_drop_197
drop_196:
  call void @bs_dec_rc(ptr %r801)
  br label %skip_drop_197
skip_drop_197:
  %r803 = load ptr, ptr %r712
  %r804 = icmp ne ptr %r803, %r787
  br i1 %r804, label %drop_198, label %skip_drop_199
drop_198:
  call void @bs_dec_rc(ptr %r803)
  br label %skip_drop_199
skip_drop_199:
  %r805 = load ptr, ptr %r223
  %r806 = icmp ne ptr %r805, %r787
  br i1 %r806, label %drop_200, label %skip_drop_201
drop_200:
  call void @bs_dec_rc(ptr %r805)
  br label %skip_drop_201
skip_drop_201:
  %r807 = load ptr, ptr %r211
  %r808 = icmp ne ptr %r807, %r787
  br i1 %r808, label %drop_202, label %skip_drop_203
drop_202:
  call void @bs_dec_rc(ptr %r807)
  br label %skip_drop_203
skip_drop_203:
  %r809 = load ptr, ptr %r5
  %r810 = icmp ne ptr %r809, %r787
  br i1 %r810, label %drop_204, label %skip_drop_205
drop_204:
  call void @bs_dec_rc(ptr %r809)
  br label %skip_drop_205
skip_drop_205:
  ret ptr %r787
if_else_174:
  store i64 0, ptr %r703
  br label %if_end_175
if_end_175:
  %r811 = load i64, ptr %r703
  %r812 = load ptr, ptr %r17
  %r813 = call i8 @bs_str_eq(ptr %r812, ptr @.str_149)
  %r814 = icmp ne i8 %r813, 0
  %r815 = alloca i64
  br i1 %r814, label %if_then_206, label %if_else_207
if_then_206:
  %r816 = load ptr, ptr %r5
  %r817 = load ptr, ptr %r3
  %r818 = getelementptr inbounds i8, ptr %r817, i64 24
  %r819 = load ptr, ptr %r818
  %r820 = getelementptr inbounds i64, ptr %r819, i64 0
  %r821 = load i64, ptr %r820
  %r822 = inttoptr i64 %r821 to ptr
  %r823 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r816, ptr %r822)
  %r824 = alloca ptr
  store ptr %r823, ptr %r824
  %r825 = load ptr, ptr %r824
  %r826 = getelementptr i8, ptr %r825, i64 16
  %r827 = load ptr, ptr %r826
  call void @bs_inc_rc(ptr %r827)
  store ptr %r827, ptr %r5
  %r828 = load ptr, ptr %r824
  %r829 = getelementptr i8, ptr %r828, i64 32
  %r830 = load ptr, ptr %r829
  %r831 = call i8 @bs_str_eq(ptr %r830, ptr @.str_11)
  %r832 = icmp ne i8 %r831, 0
  %r833 = alloca i64
  br i1 %r832, label %if_then_209, label %if_else_210
if_then_209:
  %r834 = load ptr, ptr %r5
  %r835 = load ptr, ptr %r824
  %r836 = getelementptr inbounds i8, ptr %r835, i64 24
  %r837 = load ptr, ptr %r836
  %r838 = call ptr @bs_str_concat(ptr @.str_51, ptr %r837)
  %r839 = call ptr @bs_str_concat(ptr %r838, ptr @.str_37)
  %r840 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r834, ptr %r839)
  store ptr %r840, ptr %r5
  store i64 0, ptr %r833
  br label %if_end_211
if_else_210:
  store i64 0, ptr %r833
  br label %if_end_211
if_end_211:
  %r841 = load i64, ptr %r833
  %r842 = load ptr, ptr %r5
  %r843 = load ptr, ptr %r824
  %r844 = getelementptr i8, ptr %r843, i64 24
  %r845 = load ptr, ptr %r844
  %r846 = load ptr, ptr %r824
  %r847 = getelementptr i8, ptr %r846, i64 32
  %r848 = load ptr, ptr %r847
  %r849 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r842, ptr %r845, ptr %r848, ptr @.str_20)
  %r850 = alloca ptr
  store ptr %r849, ptr %r850
  %r851 = load ptr, ptr %r850
  %r852 = getelementptr i8, ptr %r851, i64 16
  %r853 = load ptr, ptr %r852
  %r854 = getelementptr i8, ptr %r853, i64 16
  %r855 = load i64, ptr %r854
  %r856 = add i64 %r855, 1
  %r857 = alloca i64
  store i64 %r856, ptr %r857
  %r858 = load ptr, ptr %r850
  %r859 = getelementptr i8, ptr %r858, i64 16
  %r860 = load ptr, ptr %r859
  %r861 = load i64, ptr %r860
  %r862 = icmp eq i64 %r861, 1
  br i1 %r862, label %reuse_fast_212, label %reuse_slow_213
reuse_fast_212:
  br label %reuse_done_214
reuse_slow_213:
  %r863 = call ptr @bs_record_reuse(ptr %r860, i64 20)
  br label %reuse_done_214
reuse_done_214:
  %r864 = phi ptr [ %r860, %reuse_fast_212 ], [ %r863, %reuse_slow_213 ]
  %r865 = load i64, ptr %r857
  %r866 = getelementptr i8, ptr %r864, i64 16
  store i64 %r865, ptr %r866
  %r867 = load i64, ptr %r857
  %r868 = call ptr @bs_int_to_str(i64 %r867)
  %r869 = call ptr @bs_str_concat(ptr @.str_40, ptr %r868)
  %r870 = call ptr @bs_str_concat(ptr %r869, ptr @.str_150)
  %r871 = load ptr, ptr %r223
  %r872 = getelementptr inbounds i8, ptr %r871, i64 24
  %r873 = load ptr, ptr %r872
  %r874 = call ptr @bs_str_concat(ptr %r870, ptr %r873)
  %r875 = call ptr @bs_str_concat(ptr %r874, ptr @.str_42)
  %r876 = load ptr, ptr %r850
  %r877 = getelementptr inbounds i8, ptr %r876, i64 24
  %r878 = load ptr, ptr %r877
  %r879 = call ptr @bs_str_concat(ptr %r875, ptr %r878)
  %r880 = call ptr @bs_str_concat(ptr %r879, ptr @.str_37)
  %r881 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r864, ptr %r880)
  store ptr %r881, ptr %r5
  %r882 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r883 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r883)
  %r884 = getelementptr i8, ptr %r882, i64 16
  store ptr %r883, ptr %r884
  %r885 = load i64, ptr %r857
  %r886 = call ptr @bs_int_to_str(i64 %r885)
  %r887 = call ptr @bs_str_concat(ptr @.str_18, ptr %r886)
  call void @bs_inc_rc(ptr %r887)
  %r888 = getelementptr i8, ptr %r882, i64 24
  store ptr %r887, ptr %r888
  call void @bs_inc_rc(ptr @.str_11)
  %r889 = getelementptr i8, ptr %r882, i64 32
  store ptr @.str_11, ptr %r889
  %r890 = load ptr, ptr %r211
  %r891 = getelementptr i8, ptr %r890, i64 40
  %r892 = load ptr, ptr %r891
  call void @bs_inc_rc(ptr %r892)
  %r893 = getelementptr i8, ptr %r882, i64 40
  store ptr %r892, ptr %r893
  %r894 = load ptr, ptr %r850
  %r895 = icmp ne ptr %r894, %r882
  br i1 %r895, label %drop_215, label %skip_drop_216
drop_215:
  call void @bs_dec_rc(ptr %r894)
  br label %skip_drop_216
skip_drop_216:
  %r896 = load ptr, ptr %r824
  %r897 = icmp ne ptr %r896, %r882
  br i1 %r897, label %drop_217, label %skip_drop_218
drop_217:
  call void @bs_dec_rc(ptr %r896)
  br label %skip_drop_218
skip_drop_218:
  %r898 = load ptr, ptr %r223
  %r899 = icmp ne ptr %r898, %r882
  br i1 %r899, label %drop_219, label %skip_drop_220
drop_219:
  call void @bs_dec_rc(ptr %r898)
  br label %skip_drop_220
skip_drop_220:
  %r900 = load ptr, ptr %r211
  %r901 = icmp ne ptr %r900, %r882
  br i1 %r901, label %drop_221, label %skip_drop_222
drop_221:
  call void @bs_dec_rc(ptr %r900)
  br label %skip_drop_222
skip_drop_222:
  %r902 = load ptr, ptr %r5
  %r903 = icmp ne ptr %r902, %r882
  br i1 %r903, label %drop_223, label %skip_drop_224
drop_223:
  call void @bs_dec_rc(ptr %r902)
  br label %skip_drop_224
skip_drop_224:
  ret ptr %r882
if_else_207:
  store i64 0, ptr %r815
  br label %if_end_208
if_end_208:
  %r904 = load i64, ptr %r815
  %r905 = load ptr, ptr %r17
  %r906 = call i8 @bs_str_eq(ptr %r905, ptr @.str_151)
  %r907 = icmp ne i8 %r906, 0
  %r908 = alloca i64
  br i1 %r907, label %if_then_225, label %if_else_226
if_then_225:
  %r909 = load ptr, ptr %r5
  %r910 = load ptr, ptr %r3
  %r911 = getelementptr inbounds i8, ptr %r910, i64 24
  %r912 = load ptr, ptr %r911
  %r913 = getelementptr inbounds i64, ptr %r912, i64 0
  %r914 = load i64, ptr %r913
  %r915 = inttoptr i64 %r914 to ptr
  %r916 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r909, ptr %r915)
  %r917 = alloca ptr
  store ptr %r916, ptr %r917
  %r918 = load ptr, ptr %r917
  %r919 = getelementptr i8, ptr %r918, i64 16
  %r920 = load ptr, ptr %r919
  %r921 = load ptr, ptr %r917
  %r922 = getelementptr i8, ptr %r921, i64 24
  %r923 = load ptr, ptr %r922
  %r924 = load ptr, ptr %r917
  %r925 = getelementptr i8, ptr %r924, i64 32
  %r926 = load ptr, ptr %r925
  %r927 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r920, ptr %r923, ptr %r926, ptr @.str_11)
  %r928 = alloca ptr
  store ptr %r927, ptr %r928
  %r929 = load ptr, ptr %r928
  %r930 = getelementptr i8, ptr %r929, i64 16
  %r931 = load ptr, ptr %r930
  %r932 = load ptr, ptr %r3
  %r933 = getelementptr inbounds i8, ptr %r932, i64 24
  %r934 = load ptr, ptr %r933
  %r935 = getelementptr inbounds i64, ptr %r934, i64 1
  %r936 = load i64, ptr %r935
  %r937 = inttoptr i64 %r936 to ptr
  %r938 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r931, ptr %r937)
  %r939 = alloca ptr
  store ptr %r938, ptr %r939
  %r940 = load ptr, ptr %r939
  %r941 = getelementptr i8, ptr %r940, i64 16
  %r942 = load ptr, ptr %r941
  call void @bs_inc_rc(ptr %r942)
  store ptr %r942, ptr %r5
  %r943 = load ptr, ptr %r939
  %r944 = getelementptr i8, ptr %r943, i64 32
  %r945 = load ptr, ptr %r944
  %r946 = call i8 @bs_str_eq(ptr %r945, ptr @.str_11)
  %r947 = icmp ne i8 %r946, 0
  %r948 = alloca i64
  br i1 %r947, label %if_then_228, label %if_else_229
if_then_228:
  %r949 = load ptr, ptr %r5
  %r950 = load ptr, ptr %r939
  %r951 = getelementptr inbounds i8, ptr %r950, i64 24
  %r952 = load ptr, ptr %r951
  %r953 = call ptr @bs_str_concat(ptr @.str_51, ptr %r952)
  %r954 = call ptr @bs_str_concat(ptr %r953, ptr @.str_37)
  %r955 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r949, ptr %r954)
  store ptr %r955, ptr %r5
  store i64 0, ptr %r948
  br label %if_end_230
if_else_229:
  store i64 0, ptr %r948
  br label %if_end_230
if_end_230:
  %r956 = load i64, ptr %r948
  %r957 = load ptr, ptr %r5
  %r958 = load ptr, ptr %r939
  %r959 = getelementptr i8, ptr %r958, i64 24
  %r960 = load ptr, ptr %r959
  %r961 = load ptr, ptr %r939
  %r962 = getelementptr i8, ptr %r961, i64 32
  %r963 = load ptr, ptr %r962
  %r964 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r957, ptr %r960, ptr %r963, ptr @.str_20)
  %r965 = alloca ptr
  store ptr %r964, ptr %r965
  %r966 = load ptr, ptr %r965
  %r967 = getelementptr i8, ptr %r966, i64 16
  %r968 = load ptr, ptr %r967
  %r969 = getelementptr i8, ptr %r968, i64 16
  %r970 = load i64, ptr %r969
  %r971 = add i64 %r970, 1
  %r972 = alloca i64
  store i64 %r971, ptr %r972
  %r973 = load ptr, ptr %r965
  %r974 = getelementptr i8, ptr %r973, i64 16
  %r975 = load ptr, ptr %r974
  %r976 = load i64, ptr %r975
  %r977 = icmp eq i64 %r976, 1
  br i1 %r977, label %reuse_fast_231, label %reuse_slow_232
reuse_fast_231:
  br label %reuse_done_233
reuse_slow_232:
  %r978 = call ptr @bs_record_reuse(ptr %r975, i64 20)
  br label %reuse_done_233
reuse_done_233:
  %r979 = phi ptr [ %r975, %reuse_fast_231 ], [ %r978, %reuse_slow_232 ]
  %r980 = load i64, ptr %r972
  %r981 = getelementptr i8, ptr %r979, i64 16
  store i64 %r980, ptr %r981
  %r982 = load i64, ptr %r972
  %r983 = call ptr @bs_int_to_str(i64 %r982)
  %r984 = call ptr @bs_str_concat(ptr @.str_40, ptr %r983)
  %r985 = call ptr @bs_str_concat(ptr %r984, ptr @.str_152)
  %r986 = load ptr, ptr %r223
  %r987 = getelementptr inbounds i8, ptr %r986, i64 24
  %r988 = load ptr, ptr %r987
  %r989 = call ptr @bs_str_concat(ptr %r985, ptr %r988)
  %r990 = call ptr @bs_str_concat(ptr %r989, ptr @.str_36)
  %r991 = load ptr, ptr %r928
  %r992 = getelementptr inbounds i8, ptr %r991, i64 24
  %r993 = load ptr, ptr %r992
  %r994 = call ptr @bs_str_concat(ptr %r990, ptr %r993)
  %r995 = call ptr @bs_str_concat(ptr %r994, ptr @.str_42)
  %r996 = load ptr, ptr %r965
  %r997 = getelementptr inbounds i8, ptr %r996, i64 24
  %r998 = load ptr, ptr %r997
  %r999 = call ptr @bs_str_concat(ptr %r995, ptr %r998)
  %r1000 = call ptr @bs_str_concat(ptr %r999, ptr @.str_37)
  %r1001 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r979, ptr %r1000)
  store ptr %r1001, ptr %r5
  %r1002 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1003 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1003)
  %r1004 = getelementptr i8, ptr %r1002, i64 16
  store ptr %r1003, ptr %r1004
  %r1005 = load i64, ptr %r972
  %r1006 = call ptr @bs_int_to_str(i64 %r1005)
  %r1007 = call ptr @bs_str_concat(ptr @.str_18, ptr %r1006)
  call void @bs_inc_rc(ptr %r1007)
  %r1008 = getelementptr i8, ptr %r1002, i64 24
  store ptr %r1007, ptr %r1008
  call void @bs_inc_rc(ptr @.str_11)
  %r1009 = getelementptr i8, ptr %r1002, i64 32
  store ptr @.str_11, ptr %r1009
  %r1010 = load ptr, ptr %r211
  %r1011 = getelementptr i8, ptr %r1010, i64 40
  %r1012 = load ptr, ptr %r1011
  call void @bs_inc_rc(ptr %r1012)
  %r1013 = getelementptr i8, ptr %r1002, i64 40
  store ptr %r1012, ptr %r1013
  %r1014 = load ptr, ptr %r965
  %r1015 = icmp ne ptr %r1014, %r1002
  br i1 %r1015, label %drop_234, label %skip_drop_235
drop_234:
  call void @bs_dec_rc(ptr %r1014)
  br label %skip_drop_235
skip_drop_235:
  %r1016 = load ptr, ptr %r939
  %r1017 = icmp ne ptr %r1016, %r1002
  br i1 %r1017, label %drop_236, label %skip_drop_237
drop_236:
  call void @bs_dec_rc(ptr %r1016)
  br label %skip_drop_237
skip_drop_237:
  %r1018 = load ptr, ptr %r928
  %r1019 = icmp ne ptr %r1018, %r1002
  br i1 %r1019, label %drop_238, label %skip_drop_239
drop_238:
  call void @bs_dec_rc(ptr %r1018)
  br label %skip_drop_239
skip_drop_239:
  %r1020 = load ptr, ptr %r917
  %r1021 = icmp ne ptr %r1020, %r1002
  br i1 %r1021, label %drop_240, label %skip_drop_241
drop_240:
  call void @bs_dec_rc(ptr %r1020)
  br label %skip_drop_241
skip_drop_241:
  %r1022 = load ptr, ptr %r223
  %r1023 = icmp ne ptr %r1022, %r1002
  br i1 %r1023, label %drop_242, label %skip_drop_243
drop_242:
  call void @bs_dec_rc(ptr %r1022)
  br label %skip_drop_243
skip_drop_243:
  %r1024 = load ptr, ptr %r211
  %r1025 = icmp ne ptr %r1024, %r1002
  br i1 %r1025, label %drop_244, label %skip_drop_245
drop_244:
  call void @bs_dec_rc(ptr %r1024)
  br label %skip_drop_245
skip_drop_245:
  %r1026 = load ptr, ptr %r5
  %r1027 = icmp ne ptr %r1026, %r1002
  br i1 %r1027, label %drop_246, label %skip_drop_247
drop_246:
  call void @bs_dec_rc(ptr %r1026)
  br label %skip_drop_247
skip_drop_247:
  ret ptr %r1002
if_else_226:
  store i64 0, ptr %r908
  br label %if_end_227
if_end_227:
  %r1028 = load i64, ptr %r908
  %r1029 = load ptr, ptr %r17
  %r1030 = call i8 @bs_str_eq(ptr %r1029, ptr @.str_153)
  %r1031 = icmp ne i8 %r1030, 0
  %r1032 = alloca i64
  br i1 %r1031, label %if_then_248, label %if_else_249
if_then_248:
  %r1033 = load ptr, ptr %r5
  %r1034 = load ptr, ptr %r3
  %r1035 = getelementptr inbounds i8, ptr %r1034, i64 24
  %r1036 = load ptr, ptr %r1035
  %r1037 = getelementptr inbounds i64, ptr %r1036, i64 0
  %r1038 = load i64, ptr %r1037
  %r1039 = inttoptr i64 %r1038 to ptr
  %r1040 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1033, ptr %r1039)
  %r1041 = alloca ptr
  store ptr %r1040, ptr %r1041
  %r1042 = load ptr, ptr %r1041
  %r1043 = getelementptr i8, ptr %r1042, i64 16
  %r1044 = load ptr, ptr %r1043
  %r1045 = load ptr, ptr %r1041
  %r1046 = getelementptr i8, ptr %r1045, i64 24
  %r1047 = load ptr, ptr %r1046
  %r1048 = load ptr, ptr %r1041
  %r1049 = getelementptr i8, ptr %r1048, i64 32
  %r1050 = load ptr, ptr %r1049
  %r1051 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1044, ptr %r1047, ptr %r1050, ptr @.str_20)
  %r1052 = alloca ptr
  store ptr %r1051, ptr %r1052
  %r1053 = load ptr, ptr %r1052
  %r1054 = getelementptr i8, ptr %r1053, i64 16
  %r1055 = load ptr, ptr %r1054
  %r1056 = load ptr, ptr %r3
  %r1057 = getelementptr inbounds i8, ptr %r1056, i64 24
  %r1058 = load ptr, ptr %r1057
  %r1059 = getelementptr inbounds i64, ptr %r1058, i64 1
  %r1060 = load i64, ptr %r1059
  %r1061 = inttoptr i64 %r1060 to ptr
  %r1062 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1055, ptr %r1061)
  %r1063 = alloca ptr
  store ptr %r1062, ptr %r1063
  %r1064 = load ptr, ptr %r1063
  %r1065 = getelementptr i8, ptr %r1064, i64 16
  %r1066 = load ptr, ptr %r1065
  %r1067 = load ptr, ptr %r1063
  %r1068 = getelementptr i8, ptr %r1067, i64 24
  %r1069 = load ptr, ptr %r1068
  %r1070 = load ptr, ptr %r1063
  %r1071 = getelementptr i8, ptr %r1070, i64 32
  %r1072 = load ptr, ptr %r1071
  %r1073 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1066, ptr %r1069, ptr %r1072, ptr @.str_20)
  %r1074 = alloca ptr
  store ptr %r1073, ptr %r1074
  %r1075 = load ptr, ptr %r1074
  %r1076 = getelementptr i8, ptr %r1075, i64 16
  %r1077 = load ptr, ptr %r1076
  %r1078 = getelementptr i8, ptr %r1077, i64 16
  %r1079 = load i64, ptr %r1078
  %r1080 = add i64 %r1079, 1
  %r1081 = alloca i64
  store i64 %r1080, ptr %r1081
  %r1082 = load ptr, ptr %r1074
  %r1083 = getelementptr i8, ptr %r1082, i64 16
  %r1084 = load ptr, ptr %r1083
  %r1085 = load i64, ptr %r1084
  %r1086 = icmp eq i64 %r1085, 1
  br i1 %r1086, label %reuse_fast_251, label %reuse_slow_252
reuse_fast_251:
  br label %reuse_done_253
reuse_slow_252:
  %r1087 = call ptr @bs_record_reuse(ptr %r1084, i64 20)
  br label %reuse_done_253
reuse_done_253:
  %r1088 = phi ptr [ %r1084, %reuse_fast_251 ], [ %r1087, %reuse_slow_252 ]
  %r1089 = load i64, ptr %r1081
  %r1090 = getelementptr i8, ptr %r1088, i64 16
  store i64 %r1089, ptr %r1090
  %r1091 = load i64, ptr %r1081
  %r1092 = call ptr @bs_int_to_str(i64 %r1091)
  %r1093 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1092)
  %r1094 = call ptr @bs_str_concat(ptr %r1093, ptr @.str_154)
  %r1095 = load ptr, ptr %r223
  %r1096 = getelementptr inbounds i8, ptr %r1095, i64 24
  %r1097 = load ptr, ptr %r1096
  %r1098 = call ptr @bs_str_concat(ptr %r1094, ptr %r1097)
  %r1099 = call ptr @bs_str_concat(ptr %r1098, ptr @.str_42)
  %r1100 = load ptr, ptr %r1052
  %r1101 = getelementptr inbounds i8, ptr %r1100, i64 24
  %r1102 = load ptr, ptr %r1101
  %r1103 = call ptr @bs_str_concat(ptr %r1099, ptr %r1102)
  %r1104 = call ptr @bs_str_concat(ptr %r1103, ptr @.str_42)
  %r1105 = load ptr, ptr %r1074
  %r1106 = getelementptr inbounds i8, ptr %r1105, i64 24
  %r1107 = load ptr, ptr %r1106
  %r1108 = call ptr @bs_str_concat(ptr %r1104, ptr %r1107)
  %r1109 = call ptr @bs_str_concat(ptr %r1108, ptr @.str_37)
  %r1110 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1088, ptr %r1109)
  store ptr %r1110, ptr %r5
  %r1111 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1112 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1112)
  %r1113 = getelementptr i8, ptr %r1111, i64 16
  store ptr %r1112, ptr %r1113
  %r1114 = load i64, ptr %r1081
  %r1115 = call ptr @bs_int_to_str(i64 %r1114)
  %r1116 = call ptr @bs_str_concat(ptr @.str_18, ptr %r1115)
  call void @bs_inc_rc(ptr %r1116)
  %r1117 = getelementptr i8, ptr %r1111, i64 24
  store ptr %r1116, ptr %r1117
  call void @bs_inc_rc(ptr @.str_11)
  %r1118 = getelementptr i8, ptr %r1111, i64 32
  store ptr @.str_11, ptr %r1118
  call void @bs_inc_rc(ptr @.str_6)
  %r1119 = getelementptr i8, ptr %r1111, i64 40
  store ptr @.str_6, ptr %r1119
  %r1120 = load ptr, ptr %r1074
  %r1121 = icmp ne ptr %r1120, %r1111
  br i1 %r1121, label %drop_254, label %skip_drop_255
drop_254:
  call void @bs_dec_rc(ptr %r1120)
  br label %skip_drop_255
skip_drop_255:
  %r1122 = load ptr, ptr %r1063
  %r1123 = icmp ne ptr %r1122, %r1111
  br i1 %r1123, label %drop_256, label %skip_drop_257
drop_256:
  call void @bs_dec_rc(ptr %r1122)
  br label %skip_drop_257
skip_drop_257:
  %r1124 = load ptr, ptr %r1052
  %r1125 = icmp ne ptr %r1124, %r1111
  br i1 %r1125, label %drop_258, label %skip_drop_259
drop_258:
  call void @bs_dec_rc(ptr %r1124)
  br label %skip_drop_259
skip_drop_259:
  %r1126 = load ptr, ptr %r1041
  %r1127 = icmp ne ptr %r1126, %r1111
  br i1 %r1127, label %drop_260, label %skip_drop_261
drop_260:
  call void @bs_dec_rc(ptr %r1126)
  br label %skip_drop_261
skip_drop_261:
  %r1128 = load ptr, ptr %r223
  %r1129 = icmp ne ptr %r1128, %r1111
  br i1 %r1129, label %drop_262, label %skip_drop_263
drop_262:
  call void @bs_dec_rc(ptr %r1128)
  br label %skip_drop_263
skip_drop_263:
  %r1130 = load ptr, ptr %r211
  %r1131 = icmp ne ptr %r1130, %r1111
  br i1 %r1131, label %drop_264, label %skip_drop_265
drop_264:
  call void @bs_dec_rc(ptr %r1130)
  br label %skip_drop_265
skip_drop_265:
  %r1132 = load ptr, ptr %r5
  %r1133 = icmp ne ptr %r1132, %r1111
  br i1 %r1133, label %drop_266, label %skip_drop_267
drop_266:
  call void @bs_dec_rc(ptr %r1132)
  br label %skip_drop_267
skip_drop_267:
  ret ptr %r1111
if_else_249:
  store i64 0, ptr %r1032
  br label %if_end_250
if_end_250:
  %r1134 = load i64, ptr %r1032
  %r1135 = load ptr, ptr %r17
  %r1136 = call i8 @bs_str_eq(ptr %r1135, ptr @.str_155)
  %r1137 = icmp ne i8 %r1136, 0
  %r1138 = alloca i64
  br i1 %r1137, label %if_then_268, label %if_else_269
if_then_268:
  %r1139 = load ptr, ptr %r5
  %r1140 = load ptr, ptr %r3
  %r1141 = getelementptr inbounds i8, ptr %r1140, i64 24
  %r1142 = load ptr, ptr %r1141
  %r1143 = getelementptr inbounds i64, ptr %r1142, i64 0
  %r1144 = load i64, ptr %r1143
  %r1145 = inttoptr i64 %r1144 to ptr
  %r1146 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1139, ptr %r1145)
  %r1147 = alloca ptr
  store ptr %r1146, ptr %r1147
  %r1148 = load ptr, ptr %r1147
  %r1149 = getelementptr i8, ptr %r1148, i64 16
  %r1150 = load ptr, ptr %r1149
  %r1151 = load ptr, ptr %r1147
  %r1152 = getelementptr i8, ptr %r1151, i64 24
  %r1153 = load ptr, ptr %r1152
  %r1154 = load ptr, ptr %r1147
  %r1155 = getelementptr i8, ptr %r1154, i64 32
  %r1156 = load ptr, ptr %r1155
  %r1157 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1150, ptr %r1153, ptr %r1156, ptr @.str_11)
  %r1158 = alloca ptr
  store ptr %r1157, ptr %r1158
  %r1159 = load ptr, ptr %r1158
  %r1160 = getelementptr i8, ptr %r1159, i64 16
  %r1161 = load ptr, ptr %r1160
  %r1162 = load ptr, ptr %r3
  %r1163 = getelementptr inbounds i8, ptr %r1162, i64 24
  %r1164 = load ptr, ptr %r1163
  %r1165 = getelementptr inbounds i64, ptr %r1164, i64 1
  %r1166 = load i64, ptr %r1165
  %r1167 = inttoptr i64 %r1166 to ptr
  %r1168 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1161, ptr %r1167)
  %r1169 = alloca ptr
  store ptr %r1168, ptr %r1169
  %r1170 = load ptr, ptr %r1169
  %r1171 = getelementptr i8, ptr %r1170, i64 16
  %r1172 = load ptr, ptr %r1171
  %r1173 = load ptr, ptr %r1169
  %r1174 = getelementptr i8, ptr %r1173, i64 24
  %r1175 = load ptr, ptr %r1174
  %r1176 = load ptr, ptr %r1169
  %r1177 = getelementptr i8, ptr %r1176, i64 32
  %r1178 = load ptr, ptr %r1177
  %r1179 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1172, ptr %r1175, ptr %r1178, ptr @.str_11)
  %r1180 = alloca ptr
  store ptr %r1179, ptr %r1180
  %r1181 = load ptr, ptr %r1180
  %r1182 = getelementptr i8, ptr %r1181, i64 16
  %r1183 = load ptr, ptr %r1182
  %r1184 = getelementptr i8, ptr %r1183, i64 16
  %r1185 = load i64, ptr %r1184
  %r1186 = add i64 %r1185, 1
  %r1187 = alloca i64
  store i64 %r1186, ptr %r1187
  %r1188 = load ptr, ptr %r1180
  %r1189 = getelementptr i8, ptr %r1188, i64 16
  %r1190 = load ptr, ptr %r1189
  %r1191 = load i64, ptr %r1190
  %r1192 = icmp eq i64 %r1191, 1
  br i1 %r1192, label %reuse_fast_271, label %reuse_slow_272
reuse_fast_271:
  br label %reuse_done_273
reuse_slow_272:
  %r1193 = call ptr @bs_record_reuse(ptr %r1190, i64 20)
  br label %reuse_done_273
reuse_done_273:
  %r1194 = phi ptr [ %r1190, %reuse_fast_271 ], [ %r1193, %reuse_slow_272 ]
  %r1195 = load i64, ptr %r1187
  %r1196 = getelementptr i8, ptr %r1194, i64 16
  store i64 %r1195, ptr %r1196
  %r1197 = load i64, ptr %r1187
  %r1198 = call ptr @bs_int_to_str(i64 %r1197)
  %r1199 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1198)
  %r1200 = call ptr @bs_str_concat(ptr %r1199, ptr @.str_156)
  %r1201 = load ptr, ptr %r223
  %r1202 = getelementptr inbounds i8, ptr %r1201, i64 24
  %r1203 = load ptr, ptr %r1202
  %r1204 = call ptr @bs_str_concat(ptr %r1200, ptr %r1203)
  %r1205 = call ptr @bs_str_concat(ptr %r1204, ptr @.str_36)
  %r1206 = load ptr, ptr %r1158
  %r1207 = getelementptr inbounds i8, ptr %r1206, i64 24
  %r1208 = load ptr, ptr %r1207
  %r1209 = call ptr @bs_str_concat(ptr %r1205, ptr %r1208)
  %r1210 = call ptr @bs_str_concat(ptr %r1209, ptr @.str_36)
  %r1211 = load ptr, ptr %r1180
  %r1212 = getelementptr inbounds i8, ptr %r1211, i64 24
  %r1213 = load ptr, ptr %r1212
  %r1214 = call ptr @bs_str_concat(ptr %r1210, ptr %r1213)
  %r1215 = call ptr @bs_str_concat(ptr %r1214, ptr @.str_37)
  %r1216 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1194, ptr %r1215)
  store ptr %r1216, ptr %r5
  %r1217 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1218 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1218)
  %r1219 = getelementptr i8, ptr %r1217, i64 16
  store ptr %r1218, ptr %r1219
  %r1220 = load i64, ptr %r1187
  %r1221 = call ptr @bs_int_to_str(i64 %r1220)
  %r1222 = call ptr @bs_str_concat(ptr @.str_18, ptr %r1221)
  call void @bs_inc_rc(ptr %r1222)
  %r1223 = getelementptr i8, ptr %r1217, i64 24
  store ptr %r1222, ptr %r1223
  call void @bs_inc_rc(ptr @.str_11)
  %r1224 = getelementptr i8, ptr %r1217, i64 32
  store ptr @.str_11, ptr %r1224
  call void @bs_inc_rc(ptr @.str_6)
  %r1225 = getelementptr i8, ptr %r1217, i64 40
  store ptr @.str_6, ptr %r1225
  %r1226 = load ptr, ptr %r1180
  %r1227 = icmp ne ptr %r1226, %r1217
  br i1 %r1227, label %drop_274, label %skip_drop_275
drop_274:
  call void @bs_dec_rc(ptr %r1226)
  br label %skip_drop_275
skip_drop_275:
  %r1228 = load ptr, ptr %r1169
  %r1229 = icmp ne ptr %r1228, %r1217
  br i1 %r1229, label %drop_276, label %skip_drop_277
drop_276:
  call void @bs_dec_rc(ptr %r1228)
  br label %skip_drop_277
skip_drop_277:
  %r1230 = load ptr, ptr %r1158
  %r1231 = icmp ne ptr %r1230, %r1217
  br i1 %r1231, label %drop_278, label %skip_drop_279
drop_278:
  call void @bs_dec_rc(ptr %r1230)
  br label %skip_drop_279
skip_drop_279:
  %r1232 = load ptr, ptr %r1147
  %r1233 = icmp ne ptr %r1232, %r1217
  br i1 %r1233, label %drop_280, label %skip_drop_281
drop_280:
  call void @bs_dec_rc(ptr %r1232)
  br label %skip_drop_281
skip_drop_281:
  %r1234 = load ptr, ptr %r223
  %r1235 = icmp ne ptr %r1234, %r1217
  br i1 %r1235, label %drop_282, label %skip_drop_283
drop_282:
  call void @bs_dec_rc(ptr %r1234)
  br label %skip_drop_283
skip_drop_283:
  %r1236 = load ptr, ptr %r211
  %r1237 = icmp ne ptr %r1236, %r1217
  br i1 %r1237, label %drop_284, label %skip_drop_285
drop_284:
  call void @bs_dec_rc(ptr %r1236)
  br label %skip_drop_285
skip_drop_285:
  %r1238 = load ptr, ptr %r5
  %r1239 = icmp ne ptr %r1238, %r1217
  br i1 %r1239, label %drop_286, label %skip_drop_287
drop_286:
  call void @bs_dec_rc(ptr %r1238)
  br label %skip_drop_287
skip_drop_287:
  ret ptr %r1217
if_else_269:
  store i64 0, ptr %r1138
  br label %if_end_270
if_end_270:
  %r1240 = load i64, ptr %r1138
  %r1241 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1242 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1242)
  %r1243 = getelementptr i8, ptr %r1241, i64 16
  store ptr %r1242, ptr %r1243
  call void @bs_inc_rc(ptr @.str_55)
  %r1244 = getelementptr i8, ptr %r1241, i64 24
  store ptr @.str_55, ptr %r1244
  call void @bs_inc_rc(ptr @.str_20)
  %r1245 = getelementptr i8, ptr %r1241, i64 32
  store ptr @.str_20, ptr %r1245
  call void @bs_inc_rc(ptr @.str_3)
  %r1246 = getelementptr i8, ptr %r1241, i64 40
  store ptr @.str_3, ptr %r1246
  %r1247 = load ptr, ptr %r223
  %r1248 = icmp ne ptr %r1247, %r1241
  br i1 %r1248, label %drop_288, label %skip_drop_289
drop_288:
  call void @bs_dec_rc(ptr %r1247)
  br label %skip_drop_289
skip_drop_289:
  %r1249 = load ptr, ptr %r211
  %r1250 = icmp ne ptr %r1249, %r1241
  br i1 %r1250, label %drop_290, label %skip_drop_291
drop_290:
  call void @bs_dec_rc(ptr %r1249)
  br label %skip_drop_291
skip_drop_291:
  %r1251 = load ptr, ptr %r5
  %r1252 = icmp ne ptr %r1251, %r1241
  br i1 %r1252, label %drop_292, label %skip_drop_293
drop_292:
  call void @bs_dec_rc(ptr %r1251)
  br label %skip_drop_293
skip_drop_293:
  ret ptr %r1241
m_next_3:
  %r1253 = getelementptr i8, ptr %r6, i64 16
  %r1254 = load i64, ptr %r1253
  %r1255 = icmp eq i64 %r1254, 15
  br i1 %r1255, label %m_hit_294, label %m_next_295
m_hit_294:
  %r1256 = getelementptr i8, ptr %r6, i64 24
  %r1257 = load i64, ptr %r1256
  %r1259 = inttoptr i64 %r1257 to ptr
  %r1258 = alloca ptr
  store ptr %r1259, ptr %r1258
  %r1260 = load ptr, ptr %r1258
  %r1261 = call i8 @bs_str_eq(ptr %r1260, ptr @.str_157)
  %r1262 = icmp ne i8 %r1261, 0
  %r1263 = alloca i64
  br i1 %r1262, label %if_then_296, label %if_else_297
if_then_296:
  %r1264 = load ptr, ptr %r5
  %r1265 = call ptr @bs_fn_core_llvm_ir_bs_intern_str(ptr %r1264, ptr @.str_158)
  %r1266 = alloca ptr
  store ptr %r1265, ptr %r1266
  %r1267 = load ptr, ptr %r1266
  %r1268 = getelementptr i8, ptr %r1267, i64 16
  %r1269 = load ptr, ptr %r1268
  %r1270 = load ptr, ptr %r1266
  %r1271 = getelementptr inbounds i8, ptr %r1270, i64 24
  %r1272 = load ptr, ptr %r1271
  %r1273 = call ptr @bs_str_concat(ptr @.str_159, ptr %r1272)
  %r1274 = call ptr @bs_str_concat(ptr %r1273, ptr @.str_37)
  %r1275 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1269, ptr %r1274)
  store ptr %r1275, ptr %r5
  %r1276 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1277 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1277)
  %r1278 = getelementptr i8, ptr %r1276, i64 16
  store ptr %r1277, ptr %r1278
  call void @bs_inc_rc(ptr @.str_55)
  %r1279 = getelementptr i8, ptr %r1276, i64 24
  store ptr @.str_55, ptr %r1279
  call void @bs_inc_rc(ptr @.str_20)
  %r1280 = getelementptr i8, ptr %r1276, i64 32
  store ptr @.str_20, ptr %r1280
  call void @bs_inc_rc(ptr @.str_56)
  %r1281 = getelementptr i8, ptr %r1276, i64 40
  store ptr @.str_56, ptr %r1281
  %r1282 = load ptr, ptr %r1266
  %r1283 = icmp ne ptr %r1282, %r1276
  br i1 %r1283, label %drop_299, label %skip_drop_300
drop_299:
  call void @bs_dec_rc(ptr %r1282)
  br label %skip_drop_300
skip_drop_300:
  %r1284 = load ptr, ptr %r5
  %r1285 = icmp ne ptr %r1284, %r1276
  br i1 %r1285, label %drop_301, label %skip_drop_302
drop_301:
  call void @bs_dec_rc(ptr %r1284)
  br label %skip_drop_302
skip_drop_302:
  ret ptr %r1276
if_else_297:
  store i64 0, ptr %r1263
  br label %if_end_298
if_end_298:
  %r1286 = load i64, ptr %r1263
  %r1287 = load ptr, ptr %r5
  %r1288 = getelementptr i8, ptr %r1287, i64 136
  %r1289 = load ptr, ptr %r1288
  %r1290 = load ptr, ptr %r1258
  %r1291 = call i8 @bs_map_has(ptr %r1289, ptr %r1290)
  %r1292 = icmp ne i8 %r1291, 0
  %r1293 = alloca i64
  br i1 %r1292, label %if_then_303, label %if_else_304
if_then_303:
  %r1294 = load ptr, ptr %r5
  %r1295 = getelementptr i8, ptr %r1294, i64 136
  %r1296 = load ptr, ptr %r1295
  %r1297 = load ptr, ptr %r1258
  %r1298 = call ptr @bs_map_get(ptr %r1296, ptr %r1297)
  %r1302 = alloca i64
  %r1299 = getelementptr i8, ptr %r1298, i64 16
  %r1300 = load i64, ptr %r1299
  %r1301 = icmp eq i64 %r1300, 0
  br i1 %r1301, label %coal_fb_306, label %coal_ok_307
coal_fb_306:
  store i64 0, ptr %r1302
  br label %coal_end_308
coal_ok_307:
  %r1303 = getelementptr i8, ptr %r1298, i64 24
  %r1304 = load i64, ptr %r1303
  store i64 %r1304, ptr %r1302
  br label %coal_end_308
coal_end_308:
  %r1305 = load i64, ptr %r1302
  %r1306 = alloca i64
  store i64 %r1305, ptr %r1306
  %r1307 = load ptr, ptr %r5
  %r1308 = getelementptr i8, ptr %r1307, i64 144
  %r1309 = load ptr, ptr %r1308
  %r1310 = load ptr, ptr %r1258
  %r1311 = call ptr @bs_map_get(ptr %r1309, ptr %r1310)
  %r1315 = alloca ptr
  %r1312 = getelementptr i8, ptr %r1311, i64 16
  %r1313 = load i64, ptr %r1312
  %r1314 = icmp eq i64 %r1313, 0
  br i1 %r1314, label %coal_fb_309, label %coal_ok_310
coal_fb_309:
  store ptr @.str_9, ptr %r1315
  br label %coal_end_311
coal_ok_310:
  %r1316 = getelementptr i8, ptr %r1311, i64 24
  %r1317 = load i64, ptr %r1316
  %r1318 = inttoptr i64 %r1317 to ptr
  store ptr %r1318, ptr %r1315
  br label %coal_end_311
coal_end_311:
  %r1319 = load ptr, ptr %r1315
  %r1320 = alloca ptr
  store ptr %r1319, ptr %r1320
  call void @bs_inc_rc(ptr %r1319)
  %r1321 = load ptr, ptr %r5
  %r1322 = load i64, ptr %r1306
  %r1323 = load ptr, ptr %r3
  %r1324 = load ptr, ptr %r1320
  %r1325 = call ptr @bs_fn_core_llvm_ir_bs_emit_alloc_enum(ptr %r1321, i64 %r1322, ptr %r1323, ptr %r1324)
  %r1326 = load ptr, ptr %r1320
  %r1327 = icmp ne ptr %r1326, %r1325
  br i1 %r1327, label %drop_312, label %skip_drop_313
drop_312:
  call void @bs_dec_rc(ptr %r1326)
  br label %skip_drop_313
skip_drop_313:
  %r1328 = load ptr, ptr %r5
  %r1329 = icmp ne ptr %r1328, %r1325
  br i1 %r1329, label %drop_314, label %skip_drop_315
drop_314:
  call void @bs_dec_rc(ptr %r1328)
  br label %skip_drop_315
skip_drop_315:
  ret ptr %r1325
if_else_304:
  store i64 0, ptr %r1293
  br label %if_end_305
if_end_305:
  %r1330 = load i64, ptr %r1293
  %r1331 = load ptr, ptr %r5
  %r1332 = getelementptr i8, ptr %r1331, i64 152
  %r1333 = load ptr, ptr %r1332
  %r1334 = load ptr, ptr %r1258
  %r1335 = call i8 @bs_map_has(ptr %r1333, ptr %r1334)
  %r1336 = icmp ne i8 %r1335, 0
  %r1337 = alloca i64
  br i1 %r1336, label %if_then_316, label %if_else_317
if_then_316:
  %r1338 = load ptr, ptr %r5
  %r1339 = getelementptr i8, ptr %r1338, i64 152
  %r1340 = load ptr, ptr %r1339
  %r1341 = load ptr, ptr %r1258
  %r1342 = call ptr @bs_map_get(ptr %r1340, ptr %r1341)
  %r1346 = alloca ptr
  %r1343 = getelementptr i8, ptr %r1342, i64 16
  %r1344 = load i64, ptr %r1343
  %r1345 = icmp eq i64 %r1344, 0
  br i1 %r1345, label %coal_fb_319, label %coal_ok_320
coal_fb_319:
  store ptr @.str_9, ptr %r1346
  br label %coal_end_321
coal_ok_320:
  %r1347 = getelementptr i8, ptr %r1342, i64 24
  %r1348 = load i64, ptr %r1347
  %r1349 = inttoptr i64 %r1348 to ptr
  store ptr %r1349, ptr %r1346
  br label %coal_end_321
coal_end_321:
  %r1350 = load ptr, ptr %r1346
  %r1351 = alloca ptr
  store ptr %r1350, ptr %r1351
  call void @bs_inc_rc(ptr %r1350)
  %r1352 = load ptr, ptr %r5
  %r1353 = getelementptr i8, ptr %r1352, i64 160
  %r1354 = load ptr, ptr %r1353
  %r1355 = load ptr, ptr %r1258
  %r1356 = call ptr @bs_map_get(ptr %r1354, ptr %r1355)
  %r1360 = alloca ptr
  %r1357 = getelementptr i8, ptr %r1356, i64 16
  %r1358 = load i64, ptr %r1357
  %r1359 = icmp eq i64 %r1358, 0
  br i1 %r1359, label %coal_fb_322, label %coal_ok_323
coal_fb_322:
  store ptr @.str_3, ptr %r1360
  br label %coal_end_324
coal_ok_323:
  %r1361 = getelementptr i8, ptr %r1356, i64 24
  %r1362 = load i64, ptr %r1361
  %r1363 = inttoptr i64 %r1362 to ptr
  store ptr %r1363, ptr %r1360
  br label %coal_end_324
coal_end_324:
  %r1364 = load ptr, ptr %r1360
  %r1365 = alloca ptr
  store ptr %r1364, ptr %r1365
  call void @bs_inc_rc(ptr %r1364)
  %r1366 = load ptr, ptr %r1365
  %r1367 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r1366)
  %r1368 = alloca ptr
  store ptr %r1367, ptr %r1368
  %r1369 = load ptr, ptr %r5
  %r1370 = getelementptr i8, ptr %r1369, i64 168
  %r1371 = load ptr, ptr %r1370
  %r1372 = load ptr, ptr %r1258
  %r1373 = call ptr @bs_map_get(ptr %r1371, ptr %r1372)
  %r1377 = alloca ptr
  %r1374 = getelementptr i8, ptr %r1373, i64 16
  %r1375 = load i64, ptr %r1374
  %r1376 = icmp eq i64 %r1375, 0
  br i1 %r1376, label %coal_fb_325, label %coal_ok_326
coal_fb_325:
  %r1378 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1378, ptr %r1377
  br label %coal_end_327
coal_ok_326:
  %r1379 = getelementptr i8, ptr %r1373, i64 24
  %r1380 = load i64, ptr %r1379
  %r1381 = inttoptr i64 %r1380 to ptr
  store ptr %r1381, ptr %r1377
  br label %coal_end_327
coal_end_327:
  %r1382 = load ptr, ptr %r1377
  %r1383 = alloca ptr
  store ptr %r1382, ptr %r1383
  call void @bs_inc_rc(ptr %r1382)
  %r1384 = call ptr @bs_list_alloc(i64 0)
  %r1385 = alloca ptr
  store ptr %r1384, ptr %r1385
  %r1386 = alloca i64
  store i64 0, ptr %r1386
  br label %while_cond_328
while_cond_328:
  %r1387 = load i64, ptr %r1386
  %r1388 = load ptr, ptr %r3
  %r1389 = getelementptr i8, ptr %r1388, i64 12
  %r1390 = load i32, ptr %r1389
  %r1391 = zext i32 %r1390 to i64
  %r1392 = icmp slt i64 %r1387, %r1391
  br i1 %r1392, label %while_body_329, label %while_end_330
while_body_329:
  %r1393 = load ptr, ptr %r5
  %r1394 = load ptr, ptr %r3
  %r1395 = load i64, ptr %r1386
  %r1396 = getelementptr inbounds i8, ptr %r1394, i64 24
  %r1397 = load ptr, ptr %r1396
  %r1398 = getelementptr inbounds i64, ptr %r1397, i64 %r1395
  %r1399 = load i64, ptr %r1398
  %r1400 = inttoptr i64 %r1399 to ptr
  %r1401 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1393, ptr %r1400)
  %r1402 = alloca ptr
  store ptr %r1401, ptr %r1402
  %r1403 = load i64, ptr %r1386
  %r1404 = load ptr, ptr %r1383
  %r1405 = getelementptr i8, ptr %r1404, i64 12
  %r1406 = load i32, ptr %r1405
  %r1407 = zext i32 %r1406 to i64
  %r1408 = icmp slt i64 %r1403, %r1407
  %r1409 = alloca ptr
  br i1 %r1408, label %if_then_331, label %if_else_332
if_then_331:
  %r1410 = load ptr, ptr %r1383
  %r1411 = load i64, ptr %r1386
  %r1412 = getelementptr inbounds i8, ptr %r1410, i64 24
  %r1413 = load ptr, ptr %r1412
  %r1414 = getelementptr inbounds i64, ptr %r1413, i64 %r1411
  %r1415 = load i64, ptr %r1414
  %r1416 = inttoptr i64 %r1415 to ptr
  %r1417 = getelementptr i8, ptr %r1416, i64 24
  %r1418 = load ptr, ptr %r1417
  %r1419 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r1418)
  store ptr %r1419, ptr %r1409
  br label %if_end_333
if_else_332:
  %r1420 = load ptr, ptr %r1402
  %r1421 = getelementptr i8, ptr %r1420, i64 32
  %r1422 = load ptr, ptr %r1421
  store ptr %r1422, ptr %r1409
  br label %if_end_333
if_end_333:
  %r1423 = load ptr, ptr %r1409
  %r1424 = alloca ptr
  store ptr %r1423, ptr %r1424
  call void @bs_inc_rc(ptr %r1423)
  %r1425 = load ptr, ptr %r1402
  %r1426 = getelementptr i8, ptr %r1425, i64 16
  %r1427 = load ptr, ptr %r1426
  %r1428 = load ptr, ptr %r1402
  %r1429 = getelementptr i8, ptr %r1428, i64 24
  %r1430 = load ptr, ptr %r1429
  %r1431 = load ptr, ptr %r1402
  %r1432 = getelementptr i8, ptr %r1431, i64 32
  %r1433 = load ptr, ptr %r1432
  %r1434 = load ptr, ptr %r1424
  %r1435 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1427, ptr %r1430, ptr %r1433, ptr %r1434)
  %r1436 = alloca ptr
  store ptr %r1435, ptr %r1436
  %r1437 = load ptr, ptr %r1436
  %r1438 = getelementptr i8, ptr %r1437, i64 16
  %r1439 = load ptr, ptr %r1438
  call void @bs_inc_rc(ptr %r1439)
  store ptr %r1439, ptr %r5
  %r1440 = load ptr, ptr %r1385
  %r1441 = load ptr, ptr %r1424
  %r1442 = call ptr @bs_str_concat(ptr %r1441, ptr @.str_160)
  %r1443 = load ptr, ptr %r1436
  %r1444 = getelementptr inbounds i8, ptr %r1443, i64 24
  %r1445 = load ptr, ptr %r1444
  %r1446 = call ptr @bs_str_concat(ptr %r1442, ptr %r1445)
  call void @bs_inc_rc(ptr %r1446)
  %r1447 = ptrtoint ptr %r1446 to i64
  %r1448 = call ptr @bs_list_push(ptr %r1440, i64 %r1447)
  store ptr %r1448, ptr %r1385
  %r1449 = load i64, ptr %r1386
  %r1450 = add i64 %r1449, 1
  store i64 %r1450, ptr %r1386
  %r1451 = load ptr, ptr %r1436
  call void @bs_dec_rc(ptr %r1451)
  %r1452 = load ptr, ptr %r1424
  call void @bs_dec_rc(ptr %r1452)
  %r1453 = load ptr, ptr %r1402
  call void @bs_dec_rc(ptr %r1453)
  br label %while_cond_328
while_end_330:
  %r1454 = load ptr, ptr %r5
  %r1455 = getelementptr i8, ptr %r1454, i64 16
  %r1456 = load i64, ptr %r1455
  %r1457 = add i64 %r1456, 1
  %r1458 = alloca i64
  store i64 %r1457, ptr %r1458
  %r1459 = load ptr, ptr %r1385
  %r1460 = call ptr @bs_list_join(ptr %r1459, ptr @.str_161)
  %r1461 = alloca ptr
  store ptr %r1460, ptr %r1461
  %r1462 = load ptr, ptr %r5
  %r1463 = load i64, ptr %r1462
  %r1464 = icmp eq i64 %r1463, 1
  br i1 %r1464, label %reuse_fast_334, label %reuse_slow_335
reuse_fast_334:
  br label %reuse_done_336
reuse_slow_335:
  %r1465 = call ptr @bs_record_reuse(ptr %r1462, i64 20)
  br label %reuse_done_336
reuse_done_336:
  %r1466 = phi ptr [ %r1462, %reuse_fast_334 ], [ %r1465, %reuse_slow_335 ]
  %r1467 = load i64, ptr %r1458
  %r1468 = getelementptr i8, ptr %r1466, i64 16
  store i64 %r1467, ptr %r1468
  %r1469 = load i64, ptr %r1458
  %r1470 = call ptr @bs_int_to_str(i64 %r1469)
  %r1471 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1470)
  %r1472 = call ptr @bs_str_concat(ptr %r1471, ptr @.str_162)
  %r1473 = load ptr, ptr %r1368
  %r1474 = call ptr @bs_str_concat(ptr %r1472, ptr %r1473)
  %r1475 = call ptr @bs_str_concat(ptr %r1474, ptr @.str_163)
  %r1476 = load ptr, ptr %r1351
  %r1477 = call ptr @bs_str_concat(ptr %r1475, ptr %r1476)
  %r1478 = call ptr @bs_str_concat(ptr %r1477, ptr @.str_164)
  %r1479 = load ptr, ptr %r1461
  %r1480 = call ptr @bs_str_concat(ptr %r1478, ptr %r1479)
  %r1481 = call ptr @bs_str_concat(ptr %r1480, ptr @.str_37)
  %r1482 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1466, ptr %r1481)
  store ptr %r1482, ptr %r5
  %r1483 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1484 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1484)
  %r1485 = getelementptr i8, ptr %r1483, i64 16
  store ptr %r1484, ptr %r1485
  %r1486 = load i64, ptr %r1458
  %r1487 = call ptr @bs_int_to_str(i64 %r1486)
  %r1488 = call ptr @bs_str_concat(ptr @.str_18, ptr %r1487)
  call void @bs_inc_rc(ptr %r1488)
  %r1489 = getelementptr i8, ptr %r1483, i64 24
  store ptr %r1488, ptr %r1489
  %r1490 = load ptr, ptr %r1368
  call void @bs_inc_rc(ptr %r1490)
  %r1491 = getelementptr i8, ptr %r1483, i64 32
  store ptr %r1490, ptr %r1491
  %r1492 = load ptr, ptr %r1365
  call void @bs_inc_rc(ptr %r1492)
  %r1493 = getelementptr i8, ptr %r1483, i64 40
  store ptr %r1492, ptr %r1493
  %r1494 = load ptr, ptr %r1461
  %r1495 = icmp ne ptr %r1494, %r1483
  br i1 %r1495, label %drop_337, label %skip_drop_338
drop_337:
  call void @bs_dec_rc(ptr %r1494)
  br label %skip_drop_338
skip_drop_338:
  %r1496 = load ptr, ptr %r1385
  %r1497 = icmp ne ptr %r1496, %r1483
  br i1 %r1497, label %drop_339, label %skip_drop_340
drop_339:
  call void @bs_dec_rc(ptr %r1496)
  br label %skip_drop_340
skip_drop_340:
  %r1498 = load ptr, ptr %r1383
  %r1499 = icmp ne ptr %r1498, %r1483
  br i1 %r1499, label %drop_341, label %skip_drop_342
drop_341:
  call void @bs_dec_rc(ptr %r1498)
  br label %skip_drop_342
skip_drop_342:
  %r1500 = load ptr, ptr %r1368
  %r1501 = icmp ne ptr %r1500, %r1483
  br i1 %r1501, label %drop_343, label %skip_drop_344
drop_343:
  call void @bs_dec_rc(ptr %r1500)
  br label %skip_drop_344
skip_drop_344:
  %r1502 = load ptr, ptr %r1365
  %r1503 = icmp ne ptr %r1502, %r1483
  br i1 %r1503, label %drop_345, label %skip_drop_346
drop_345:
  call void @bs_dec_rc(ptr %r1502)
  br label %skip_drop_346
skip_drop_346:
  %r1504 = load ptr, ptr %r1351
  %r1505 = icmp ne ptr %r1504, %r1483
  br i1 %r1505, label %drop_347, label %skip_drop_348
drop_347:
  call void @bs_dec_rc(ptr %r1504)
  br label %skip_drop_348
skip_drop_348:
  %r1506 = load ptr, ptr %r5
  %r1507 = icmp ne ptr %r1506, %r1483
  br i1 %r1507, label %drop_349, label %skip_drop_350
drop_349:
  call void @bs_dec_rc(ptr %r1506)
  br label %skip_drop_350
skip_drop_350:
  ret ptr %r1483
if_else_317:
  store i64 0, ptr %r1337
  br label %if_end_318
if_end_318:
  %r1508 = load i64, ptr %r1337
  %r1509 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1510 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1510)
  %r1511 = getelementptr i8, ptr %r1509, i64 16
  store ptr %r1510, ptr %r1511
  call void @bs_inc_rc(ptr @.str_55)
  %r1512 = getelementptr i8, ptr %r1509, i64 24
  store ptr @.str_55, ptr %r1512
  call void @bs_inc_rc(ptr @.str_20)
  %r1513 = getelementptr i8, ptr %r1509, i64 32
  store ptr @.str_20, ptr %r1513
  call void @bs_inc_rc(ptr @.str_3)
  %r1514 = getelementptr i8, ptr %r1509, i64 40
  store ptr @.str_3, ptr %r1514
  %r1515 = load ptr, ptr %r5
  %r1516 = icmp ne ptr %r1515, %r1509
  br i1 %r1516, label %drop_351, label %skip_drop_352
drop_351:
  call void @bs_dec_rc(ptr %r1515)
  br label %skip_drop_352
skip_drop_352:
  ret ptr %r1509
m_next_295:
  %r1517 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1518 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r1518)
  %r1519 = getelementptr i8, ptr %r1517, i64 16
  store ptr %r1518, ptr %r1519
  call void @bs_inc_rc(ptr @.str_55)
  %r1520 = getelementptr i8, ptr %r1517, i64 24
  store ptr @.str_55, ptr %r1520
  call void @bs_inc_rc(ptr @.str_20)
  %r1521 = getelementptr i8, ptr %r1517, i64 32
  store ptr @.str_20, ptr %r1521
  call void @bs_inc_rc(ptr @.str_3)
  %r1522 = getelementptr i8, ptr %r1517, i64 40
  store ptr @.str_3, ptr %r1522
  %r1523 = ptrtoint ptr %r1517 to i64
  store i64 %r1523, ptr %r7
  br label %match_end_1
match_end_1:
  %r1524 = load i64, ptr %r7
  %r1525 = load ptr, ptr %r5
  call void @bs_dec_rc(ptr %r1525)
  %r1526 = inttoptr i64 %r1524 to ptr
  ret ptr %r1526
}

define ptr @bs_fn_core_llvm_ir_bs_emit_match_arms(ptr %arg_ctx, ptr %arg_sv, ptr %arg_sll, ptr %arg_sty, ptr %arg_pats, ptr %arg_arms, i64 %arg_idx, ptr %arg_res_slot, ptr %arg_l_end) {
entry:
  %r1 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_sv, ptr %r2
  %r3 = alloca ptr
  store ptr %arg_sll, ptr %r3
  %r4 = alloca ptr
  store ptr %arg_sty, ptr %r4
  %r5 = alloca ptr
  store ptr %arg_pats, ptr %r5
  %r6 = alloca ptr
  store ptr %arg_arms, ptr %r6
  %r7 = alloca i64
  store i64 %arg_idx, ptr %r7
  %r8 = alloca ptr
  store ptr %arg_res_slot, ptr %r8
  %r9 = alloca ptr
  store ptr %arg_l_end, ptr %r9
  %r10 = load i64, ptr %r7
  %r11 = load ptr, ptr %r5
  %r12 = getelementptr i8, ptr %r11, i64 12
  %r13 = load i32, ptr %r12
  %r14 = zext i32 %r13 to i64
  %r15 = icmp sge i64 %r10, %r14
  %r16 = alloca i64
  br i1 %r15, label %if_then_1, label %if_else_2
if_then_1:
  %r17 = load ptr, ptr %r1
  %r18 = load ptr, ptr %r9
  %r19 = call ptr @bs_str_concat(ptr @.str_165, ptr %r18)
  %r20 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r17, ptr %r19)
  %r21 = alloca ptr
  store ptr %r20, ptr %r21
  %r22 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r23 = load ptr, ptr %r21
  call void @bs_inc_rc(ptr %r23)
  %r24 = getelementptr i8, ptr %r22, i64 16
  store ptr %r23, ptr %r24
  call void @bs_inc_rc(ptr @.str_9)
  %r25 = getelementptr i8, ptr %r22, i64 24
  store ptr @.str_9, ptr %r25
  call void @bs_inc_rc(ptr @.str_20)
  %r26 = getelementptr i8, ptr %r22, i64 32
  store ptr @.str_20, ptr %r26
  call void @bs_inc_rc(ptr @.str_56)
  %r27 = getelementptr i8, ptr %r22, i64 40
  store ptr @.str_56, ptr %r27
  %r28 = load ptr, ptr %r21
  %r29 = icmp ne ptr %r28, %r22
  br i1 %r29, label %drop_4, label %skip_drop_5
drop_4:
  call void @bs_dec_rc(ptr %r28)
  br label %skip_drop_5
skip_drop_5:
  ret ptr %r22
if_else_2:
  store i64 0, ptr %r16
  br label %if_end_3
if_end_3:
  %r30 = load i64, ptr %r16
  %r31 = load ptr, ptr %r5
  %r32 = load i64, ptr %r7
  %r33 = getelementptr inbounds i8, ptr %r31, i64 24
  %r34 = load ptr, ptr %r33
  %r35 = getelementptr inbounds i64, ptr %r34, i64 %r32
  %r36 = load i64, ptr %r35
  %r37 = inttoptr i64 %r36 to ptr
  %r38 = alloca ptr
  store ptr %r37, ptr %r38
  call void @bs_inc_rc(ptr %r37)
  %r39 = load ptr, ptr %r6
  %r40 = load i64, ptr %r7
  %r41 = getelementptr inbounds i8, ptr %r39, i64 24
  %r42 = load ptr, ptr %r41
  %r43 = getelementptr inbounds i64, ptr %r42, i64 %r40
  %r44 = load i64, ptr %r43
  %r45 = inttoptr i64 %r44 to ptr
  %r46 = alloca ptr
  store ptr %r45, ptr %r46
  call void @bs_inc_rc(ptr %r45)
  %r47 = load ptr, ptr %r1
  %r48 = alloca ptr
  store ptr %r47, ptr %r48
  call void @bs_inc_rc(ptr %r47)
  %r49 = load ptr, ptr %r38
  %r50 = call i8 @bs_str_eq(ptr %r49, ptr @.str_166)
  %r51 = icmp ne i8 %r50, 0
  %r52 = alloca i64
  br i1 %r51, label %if_then_6, label %if_else_7
if_then_6:
  %r53 = load ptr, ptr %r48
  %r54 = load ptr, ptr %r46
  %r55 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r53, ptr %r54)
  %r56 = alloca ptr
  store ptr %r55, ptr %r56
  %r57 = load ptr, ptr %r56
  %r58 = getelementptr i8, ptr %r57, i64 16
  %r59 = load ptr, ptr %r58
  %r60 = load ptr, ptr %r56
  %r61 = getelementptr i8, ptr %r60, i64 24
  %r62 = load ptr, ptr %r61
  %r63 = load ptr, ptr %r56
  %r64 = getelementptr i8, ptr %r63, i64 32
  %r65 = load ptr, ptr %r64
  %r66 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r59, ptr %r62, ptr %r65, ptr @.str_20)
  %r67 = alloca ptr
  store ptr %r66, ptr %r67
  %r68 = load ptr, ptr %r67
  %r69 = getelementptr i8, ptr %r68, i64 16
  %r70 = load ptr, ptr %r69
  call void @bs_inc_rc(ptr %r70)
  store ptr %r70, ptr %r48
  %r71 = load ptr, ptr %r48
  %r72 = getelementptr i8, ptr %r71, i64 96
  %r73 = load i1, ptr %r72
  %r74 = xor i1 %r73, true
  %r75 = alloca i64
  br i1 %r74, label %if_then_9, label %if_else_10
if_then_9:
  %r76 = load ptr, ptr %r48
  %r77 = load ptr, ptr %r67
  %r78 = getelementptr inbounds i8, ptr %r77, i64 24
  %r79 = load ptr, ptr %r78
  %r80 = call ptr @bs_str_concat(ptr @.str_50, ptr %r79)
  %r81 = call ptr @bs_str_concat(ptr %r80, ptr @.str_36)
  %r82 = load ptr, ptr %r8
  %r83 = call ptr @bs_str_concat(ptr %r81, ptr %r82)
  %r84 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r76, ptr %r83)
  store ptr %r84, ptr %r48
  %r85 = load ptr, ptr %r48
  %r86 = load ptr, ptr %r9
  %r87 = call ptr @bs_str_concat(ptr @.str_165, ptr %r86)
  %r88 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r85, ptr %r87)
  store ptr %r88, ptr %r48
  store i64 0, ptr %r75
  br label %if_end_11
if_else_10:
  store i64 0, ptr %r75
  br label %if_end_11
if_end_11:
  %r89 = load i64, ptr %r75
  %r90 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r91 = load ptr, ptr %r48
  call void @bs_inc_rc(ptr %r91)
  %r92 = getelementptr i8, ptr %r90, i64 16
  store ptr %r91, ptr %r92
  call void @bs_inc_rc(ptr @.str_9)
  %r93 = getelementptr i8, ptr %r90, i64 24
  store ptr @.str_9, ptr %r93
  %r94 = load ptr, ptr %r56
  %r95 = getelementptr i8, ptr %r94, i64 32
  %r96 = load ptr, ptr %r95
  call void @bs_inc_rc(ptr %r96)
  %r97 = getelementptr i8, ptr %r90, i64 32
  store ptr %r96, ptr %r97
  %r98 = load ptr, ptr %r56
  %r99 = getelementptr i8, ptr %r98, i64 40
  %r100 = load ptr, ptr %r99
  call void @bs_inc_rc(ptr %r100)
  %r101 = getelementptr i8, ptr %r90, i64 40
  store ptr %r100, ptr %r101
  %r102 = load ptr, ptr %r67
  %r103 = icmp ne ptr %r102, %r90
  br i1 %r103, label %drop_12, label %skip_drop_13
drop_12:
  call void @bs_dec_rc(ptr %r102)
  br label %skip_drop_13
skip_drop_13:
  %r104 = load ptr, ptr %r56
  %r105 = icmp ne ptr %r104, %r90
  br i1 %r105, label %drop_14, label %skip_drop_15
drop_14:
  call void @bs_dec_rc(ptr %r104)
  br label %skip_drop_15
skip_drop_15:
  %r106 = load ptr, ptr %r48
  %r107 = icmp ne ptr %r106, %r90
  br i1 %r107, label %drop_16, label %skip_drop_17
drop_16:
  call void @bs_dec_rc(ptr %r106)
  br label %skip_drop_17
skip_drop_17:
  %r108 = load ptr, ptr %r46
  %r109 = icmp ne ptr %r108, %r90
  br i1 %r109, label %drop_18, label %skip_drop_19
drop_18:
  call void @bs_dec_rc(ptr %r108)
  br label %skip_drop_19
skip_drop_19:
  %r110 = load ptr, ptr %r38
  %r111 = icmp ne ptr %r110, %r90
  br i1 %r111, label %drop_20, label %skip_drop_21
drop_20:
  call void @bs_dec_rc(ptr %r110)
  br label %skip_drop_21
skip_drop_21:
  ret ptr %r90
if_else_7:
  store i64 0, ptr %r52
  br label %if_end_8
if_end_8:
  %r112 = load i64, ptr %r52
  %r113 = load ptr, ptr %r48
  %r114 = getelementptr i8, ptr %r113, i64 24
  %r115 = load i64, ptr %r114
  %r116 = add i64 %r115, 1
  %r117 = alloca i64
  store i64 %r116, ptr %r117
  %r118 = load ptr, ptr %r48
  %r119 = getelementptr i8, ptr %r118, i64 24
  %r120 = load i64, ptr %r119
  %r121 = add i64 %r120, 2
  %r122 = alloca i64
  store i64 %r121, ptr %r122
  %r123 = load i64, ptr %r117
  %r124 = call ptr @bs_int_to_str(i64 %r123)
  %r125 = call ptr @bs_str_concat(ptr @.str_167, ptr %r124)
  %r126 = alloca ptr
  store ptr %r125, ptr %r126
  %r127 = load i64, ptr %r122
  %r128 = call ptr @bs_int_to_str(i64 %r127)
  %r129 = call ptr @bs_str_concat(ptr @.str_168, ptr %r128)
  %r130 = alloca ptr
  store ptr %r129, ptr %r130
  %r131 = load ptr, ptr %r48
  %r132 = load i64, ptr %r131
  %r133 = icmp eq i64 %r132, 1
  br i1 %r133, label %reuse_fast_22, label %reuse_slow_23
reuse_fast_22:
  br label %reuse_done_24
reuse_slow_23:
  %r134 = call ptr @bs_record_reuse(ptr %r131, i64 20)
  br label %reuse_done_24
reuse_done_24:
  %r135 = phi ptr [ %r131, %reuse_fast_22 ], [ %r134, %reuse_slow_23 ]
  %r136 = load i64, ptr %r122
  %r137 = getelementptr i8, ptr %r135, i64 24
  store i64 %r136, ptr %r137
  store ptr %r135, ptr %r48
  %r138 = call ptr @bs_list_alloc(i64 0)
  %r139 = alloca ptr
  store ptr %r138, ptr %r139
  %r140 = call ptr @bs_list_alloc(i64 0)
  %r141 = alloca ptr
  store ptr %r140, ptr %r141
  %r142 = alloca i1
  %r143 = load ptr, ptr %r38
  %r144 = call i8 @bs_str_starts_with(ptr %r143, ptr @.str_169)
  %r145 = icmp ne i8 %r144, 0
  store i1 %r145, ptr %r142
  br i1 %r145, label %sc_rhs_25, label %sc_end_26
sc_rhs_25:
  %r146 = load ptr, ptr %r38
  %r147 = call i8 @bs_str_ends_with(ptr %r146, ptr @.str_169)
  %r148 = icmp ne i8 %r147, 0
  store i1 %r148, ptr %r142
  br label %sc_end_26
sc_end_26:
  %r149 = load i1, ptr %r142
  %r150 = alloca i64
  br i1 %r149, label %if_then_27, label %if_else_28
if_then_27:
  %r151 = load ptr, ptr %r38
  %r152 = load ptr, ptr %r38
  %r153 = getelementptr i8, ptr %r152, i64 12
  %r154 = load i32, ptr %r153
  %r155 = zext i32 %r154 to i64
  %r156 = sub i64 %r155, 1
  %r157 = call ptr @bs_str_slice(ptr %r151, i64 1, i64 %r156)
  %r158 = alloca ptr
  store ptr %r157, ptr %r158
  %r159 = load ptr, ptr %r48
  %r160 = load ptr, ptr %r158
  %r161 = call ptr @bs_fn_core_llvm_ir_bs_intern_str(ptr %r159, ptr %r160)
  %r162 = alloca ptr
  store ptr %r161, ptr %r162
  %r163 = load ptr, ptr %r162
  %r164 = getelementptr i8, ptr %r163, i64 16
  %r165 = load ptr, ptr %r164
  %r166 = getelementptr i8, ptr %r165, i64 16
  %r167 = load i64, ptr %r166
  %r168 = add i64 %r167, 1
  %r169 = alloca i64
  store i64 %r168, ptr %r169
  %r170 = load ptr, ptr %r162
  %r171 = getelementptr i8, ptr %r170, i64 16
  %r172 = load ptr, ptr %r171
  %r173 = getelementptr i8, ptr %r172, i64 16
  %r174 = load i64, ptr %r173
  %r175 = add i64 %r174, 2
  %r176 = alloca i64
  store i64 %r175, ptr %r176
  %r177 = load ptr, ptr %r162
  %r178 = getelementptr i8, ptr %r177, i64 16
  %r179 = load ptr, ptr %r178
  %r180 = load i64, ptr %r179
  %r181 = icmp eq i64 %r180, 1
  br i1 %r181, label %reuse_fast_30, label %reuse_slow_31
reuse_fast_30:
  br label %reuse_done_32
reuse_slow_31:
  %r182 = call ptr @bs_record_reuse(ptr %r179, i64 20)
  br label %reuse_done_32
reuse_done_32:
  %r183 = phi ptr [ %r179, %reuse_fast_30 ], [ %r182, %reuse_slow_31 ]
  %r184 = load i64, ptr %r176
  %r185 = getelementptr i8, ptr %r183, i64 16
  store i64 %r184, ptr %r185
  store ptr %r183, ptr %r48
  %r186 = load ptr, ptr %r48
  %r187 = load i64, ptr %r169
  %r188 = call ptr @bs_int_to_str(i64 %r187)
  %r189 = call ptr @bs_str_concat(ptr @.str_40, ptr %r188)
  %r190 = call ptr @bs_str_concat(ptr %r189, ptr @.str_170)
  %r191 = load ptr, ptr %r2
  %r192 = call ptr @bs_str_concat(ptr %r190, ptr %r191)
  %r193 = call ptr @bs_str_concat(ptr %r192, ptr @.str_36)
  %r194 = load ptr, ptr %r162
  %r195 = getelementptr inbounds i8, ptr %r194, i64 24
  %r196 = load ptr, ptr %r195
  %r197 = call ptr @bs_str_concat(ptr %r193, ptr %r196)
  %r198 = call ptr @bs_str_concat(ptr %r197, ptr @.str_37)
  %r199 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r186, ptr %r198)
  store ptr %r199, ptr %r48
  %r200 = load ptr, ptr %r48
  %r201 = load i64, ptr %r176
  %r202 = call ptr @bs_int_to_str(i64 %r201)
  %r203 = call ptr @bs_str_concat(ptr @.str_40, ptr %r202)
  %r204 = call ptr @bs_str_concat(ptr %r203, ptr @.str_75)
  %r205 = load i64, ptr %r169
  %r206 = call ptr @bs_int_to_str(i64 %r205)
  %r207 = call ptr @bs_str_concat(ptr %r204, ptr %r206)
  %r208 = call ptr @bs_str_concat(ptr %r207, ptr @.str_25)
  %r209 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r200, ptr %r208)
  store ptr %r209, ptr %r48
  %r210 = load ptr, ptr %r48
  %r211 = load i64, ptr %r176
  %r212 = call ptr @bs_int_to_str(i64 %r211)
  %r213 = call ptr @bs_str_concat(ptr @.str_171, ptr %r212)
  %r214 = call ptr @bs_str_concat(ptr %r213, ptr @.str_172)
  %r215 = load ptr, ptr %r126
  %r216 = call ptr @bs_str_concat(ptr %r214, ptr %r215)
  %r217 = call ptr @bs_str_concat(ptr %r216, ptr @.str_172)
  %r218 = load ptr, ptr %r130
  %r219 = call ptr @bs_str_concat(ptr %r217, ptr %r218)
  %r220 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r210, ptr %r219)
  store ptr %r220, ptr %r48
  %r221 = load ptr, ptr %r162
  call void @bs_dec_rc(ptr %r221)
  %r222 = load ptr, ptr %r158
  call void @bs_dec_rc(ptr %r222)
  store i64 0, ptr %r150
  br label %if_end_29
if_else_28:
  %r223 = alloca i1
  %r224 = alloca i1
  %r225 = load ptr, ptr %r38
  %r226 = getelementptr i8, ptr %r225, i64 12
  %r227 = load i32, ptr %r226
  %r228 = zext i32 %r227 to i64
  %r229 = icmp sgt i64 %r228, 0
  store i1 %r229, ptr %r224
  br i1 %r229, label %sc_rhs_33, label %sc_end_34
sc_rhs_33:
  %r230 = load ptr, ptr %r38
  %r231 = add i64 0, 16
  %r232 = getelementptr inbounds i8, ptr %r230, i64 %r231
  %r233 = load i8, ptr %r232
  %r234 = zext i8 %r233 to i64
  %r235 = icmp sge i64 %r234, 48
  store i1 %r235, ptr %r224
  br label %sc_end_34
sc_end_34:
  %r236 = load i1, ptr %r224
  store i1 %r236, ptr %r223
  br i1 %r236, label %sc_rhs_35, label %sc_end_36
sc_rhs_35:
  %r237 = load ptr, ptr %r38
  %r238 = add i64 0, 16
  %r239 = getelementptr inbounds i8, ptr %r237, i64 %r238
  %r240 = load i8, ptr %r239
  %r241 = zext i8 %r240 to i64
  %r242 = icmp sle i64 %r241, 57
  store i1 %r242, ptr %r223
  br label %sc_end_36
sc_end_36:
  %r243 = load i1, ptr %r223
  %r244 = alloca i64
  br i1 %r243, label %if_then_37, label %if_else_38
if_then_37:
  %r245 = load ptr, ptr %r48
  %r246 = getelementptr i8, ptr %r245, i64 16
  %r247 = load i64, ptr %r246
  %r248 = add i64 %r247, 1
  %r249 = alloca i64
  store i64 %r248, ptr %r249
  %r250 = load ptr, ptr %r48
  %r251 = load i64, ptr %r250
  %r252 = icmp eq i64 %r251, 1
  br i1 %r252, label %reuse_fast_40, label %reuse_slow_41
reuse_fast_40:
  br label %reuse_done_42
reuse_slow_41:
  %r253 = call ptr @bs_record_reuse(ptr %r250, i64 20)
  br label %reuse_done_42
reuse_done_42:
  %r254 = phi ptr [ %r250, %reuse_fast_40 ], [ %r253, %reuse_slow_41 ]
  %r255 = load i64, ptr %r249
  %r256 = getelementptr i8, ptr %r254, i64 16
  store i64 %r255, ptr %r256
  %r257 = load i64, ptr %r249
  %r258 = call ptr @bs_int_to_str(i64 %r257)
  %r259 = call ptr @bs_str_concat(ptr @.str_40, ptr %r258)
  %r260 = call ptr @bs_str_concat(ptr %r259, ptr @.str_173)
  %r261 = load ptr, ptr %r2
  %r262 = call ptr @bs_str_concat(ptr %r260, ptr %r261)
  %r263 = call ptr @bs_str_concat(ptr %r262, ptr @.str_161)
  %r264 = load ptr, ptr %r38
  %r265 = call ptr @bs_str_concat(ptr %r263, ptr %r264)
  %r266 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r254, ptr %r265)
  store ptr %r266, ptr %r48
  %r267 = load ptr, ptr %r48
  %r268 = load i64, ptr %r249
  %r269 = call ptr @bs_int_to_str(i64 %r268)
  %r270 = call ptr @bs_str_concat(ptr @.str_171, ptr %r269)
  %r271 = call ptr @bs_str_concat(ptr %r270, ptr @.str_172)
  %r272 = load ptr, ptr %r126
  %r273 = call ptr @bs_str_concat(ptr %r271, ptr %r272)
  %r274 = call ptr @bs_str_concat(ptr %r273, ptr @.str_172)
  %r275 = load ptr, ptr %r130
  %r276 = call ptr @bs_str_concat(ptr %r274, ptr %r275)
  %r277 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r267, ptr %r276)
  store ptr %r277, ptr %r48
  store i64 0, ptr %r244
  br label %if_end_39
if_else_38:
  %r278 = load ptr, ptr %r38
  %r279 = alloca ptr
  store ptr %r278, ptr %r279
  call void @bs_inc_rc(ptr %r278)
  %r280 = alloca ptr
  store ptr @.str_9, ptr %r280
  %r281 = load ptr, ptr %r38
  %r282 = call ptr @bs_str_split(ptr %r281, ptr @.str_164)
  %r283 = alloca ptr
  store ptr %r282, ptr %r283
  %r284 = load ptr, ptr %r283
  %r285 = getelementptr i8, ptr %r284, i64 12
  %r286 = load i32, ptr %r285
  %r287 = zext i32 %r286 to i64
  %r288 = icmp sge i64 %r287, 2
  %r289 = alloca i64
  br i1 %r288, label %if_then_43, label %if_else_44
if_then_43:
  %r290 = load ptr, ptr %r283
  %r291 = getelementptr inbounds i8, ptr %r290, i64 24
  %r292 = load ptr, ptr %r291
  %r293 = getelementptr inbounds i64, ptr %r292, i64 0
  %r294 = load i64, ptr %r293
  %r295 = inttoptr i64 %r294 to ptr
  call void @bs_inc_rc(ptr %r295)
  store ptr %r295, ptr %r279
  %r296 = load ptr, ptr %r283
  %r297 = getelementptr inbounds i8, ptr %r296, i64 24
  %r298 = load ptr, ptr %r297
  %r299 = getelementptr inbounds i64, ptr %r298, i64 1
  %r300 = load i64, ptr %r299
  %r301 = inttoptr i64 %r300 to ptr
  %r302 = call ptr @bs_str_replace(ptr %r301, ptr @.str_37, ptr @.str_9)
  store ptr %r302, ptr %r280
  store i64 0, ptr %r289
  br label %if_end_45
if_else_44:
  store i64 0, ptr %r289
  br label %if_end_45
if_end_45:
  %r303 = load i64, ptr %r289
  %r304 = load ptr, ptr %r48
  %r305 = getelementptr i8, ptr %r304, i64 136
  %r306 = load ptr, ptr %r305
  %r307 = load ptr, ptr %r279
  %r308 = call ptr @bs_map_get(ptr %r306, ptr %r307)
  %r312 = alloca i64
  %r309 = getelementptr i8, ptr %r308, i64 16
  %r310 = load i64, ptr %r309
  %r311 = icmp eq i64 %r310, 0
  br i1 %r311, label %coal_fb_46, label %coal_ok_47
coal_fb_46:
  store i64 0, ptr %r312
  br label %coal_end_48
coal_ok_47:
  %r313 = getelementptr i8, ptr %r308, i64 24
  %r314 = load i64, ptr %r313
  store i64 %r314, ptr %r312
  br label %coal_end_48
coal_end_48:
  %r315 = load i64, ptr %r312
  %r316 = alloca i64
  store i64 %r315, ptr %r316
  %r317 = load ptr, ptr %r48
  %r318 = getelementptr i8, ptr %r317, i64 16
  %r319 = load i64, ptr %r318
  %r320 = add i64 %r319, 1
  %r321 = alloca i64
  store i64 %r320, ptr %r321
  %r322 = load ptr, ptr %r48
  %r323 = getelementptr i8, ptr %r322, i64 16
  %r324 = load i64, ptr %r323
  %r325 = add i64 %r324, 2
  %r326 = alloca i64
  store i64 %r325, ptr %r326
  %r327 = load ptr, ptr %r48
  %r328 = getelementptr i8, ptr %r327, i64 16
  %r329 = load i64, ptr %r328
  %r330 = add i64 %r329, 3
  %r331 = alloca i64
  store i64 %r330, ptr %r331
  %r332 = load ptr, ptr %r48
  %r333 = load i64, ptr %r332
  %r334 = icmp eq i64 %r333, 1
  br i1 %r334, label %reuse_fast_49, label %reuse_slow_50
reuse_fast_49:
  br label %reuse_done_51
reuse_slow_50:
  %r335 = call ptr @bs_record_reuse(ptr %r332, i64 20)
  br label %reuse_done_51
reuse_done_51:
  %r336 = phi ptr [ %r332, %reuse_fast_49 ], [ %r335, %reuse_slow_50 ]
  %r337 = load i64, ptr %r331
  %r338 = getelementptr i8, ptr %r336, i64 16
  store i64 %r337, ptr %r338
  store ptr %r336, ptr %r48
  %r339 = load ptr, ptr %r48
  %r340 = load i64, ptr %r321
  %r341 = call ptr @bs_int_to_str(i64 %r340)
  %r342 = call ptr @bs_str_concat(ptr @.str_40, ptr %r341)
  %r343 = call ptr @bs_str_concat(ptr %r342, ptr @.str_41)
  %r344 = load ptr, ptr %r2
  %r345 = call ptr @bs_str_concat(ptr %r343, ptr %r344)
  %r346 = call ptr @bs_str_concat(ptr %r345, ptr @.str_49)
  %r347 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r339, ptr %r346)
  store ptr %r347, ptr %r48
  %r348 = load ptr, ptr %r48
  %r349 = load i64, ptr %r326
  %r350 = call ptr @bs_int_to_str(i64 %r349)
  %r351 = call ptr @bs_str_concat(ptr @.str_40, ptr %r350)
  %r352 = call ptr @bs_str_concat(ptr %r351, ptr @.str_174)
  %r353 = load i64, ptr %r321
  %r354 = call ptr @bs_int_to_str(i64 %r353)
  %r355 = call ptr @bs_str_concat(ptr %r352, ptr %r354)
  %r356 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r348, ptr %r355)
  store ptr %r356, ptr %r48
  %r357 = load ptr, ptr %r48
  %r358 = load i64, ptr %r331
  %r359 = call ptr @bs_int_to_str(i64 %r358)
  %r360 = call ptr @bs_str_concat(ptr @.str_40, ptr %r359)
  %r361 = call ptr @bs_str_concat(ptr %r360, ptr @.str_175)
  %r362 = load i64, ptr %r326
  %r363 = call ptr @bs_int_to_str(i64 %r362)
  %r364 = call ptr @bs_str_concat(ptr %r361, ptr %r363)
  %r365 = call ptr @bs_str_concat(ptr %r364, ptr @.str_161)
  %r366 = load i64, ptr %r316
  %r367 = call ptr @bs_int_to_str(i64 %r366)
  %r368 = call ptr @bs_str_concat(ptr %r365, ptr %r367)
  %r369 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r357, ptr %r368)
  store ptr %r369, ptr %r48
  %r370 = load ptr, ptr %r48
  %r371 = load i64, ptr %r331
  %r372 = call ptr @bs_int_to_str(i64 %r371)
  %r373 = call ptr @bs_str_concat(ptr @.str_171, ptr %r372)
  %r374 = call ptr @bs_str_concat(ptr %r373, ptr @.str_172)
  %r375 = load ptr, ptr %r126
  %r376 = call ptr @bs_str_concat(ptr %r374, ptr %r375)
  %r377 = call ptr @bs_str_concat(ptr %r376, ptr @.str_172)
  %r378 = load ptr, ptr %r130
  %r379 = call ptr @bs_str_concat(ptr %r377, ptr %r378)
  %r380 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r370, ptr %r379)
  store ptr %r380, ptr %r48
  %r381 = load ptr, ptr %r280
  %r382 = call i8 @bs_str_eq(ptr %r381, ptr @.str_9)
  %r383 = icmp eq i8 %r382, 0
  %r384 = alloca i64
  br i1 %r383, label %if_then_52, label %if_else_53
if_then_52:
  %r385 = load ptr, ptr %r280
  %r386 = call ptr @bs_str_split(ptr %r385, ptr @.str_5)
  %r387 = alloca ptr
  store ptr %r386, ptr %r387
  %r388 = load ptr, ptr %r279
  %r389 = call ptr @bs_str_split(ptr %r388, ptr @.str_38)
  %r390 = alloca ptr
  store ptr %r389, ptr %r390
  %r391 = load ptr, ptr %r390
  %r392 = getelementptr i8, ptr %r391, i64 12
  %r393 = load i32, ptr %r392
  %r394 = zext i32 %r393 to i64
  %r395 = icmp sge i64 %r394, 2
  %r396 = alloca ptr
  br i1 %r395, label %if_then_55, label %if_else_56
if_then_55:
  %r397 = load ptr, ptr %r390
  %r398 = getelementptr inbounds i8, ptr %r397, i64 24
  %r399 = load ptr, ptr %r398
  %r400 = getelementptr inbounds i64, ptr %r399, i64 0
  %r401 = load i64, ptr %r400
  %r402 = inttoptr i64 %r401 to ptr
  store ptr %r402, ptr %r396
  br label %if_end_57
if_else_56:
  %r403 = load ptr, ptr %r4
  store ptr %r403, ptr %r396
  br label %if_end_57
if_end_57:
  %r404 = load ptr, ptr %r396
  %r405 = alloca ptr
  store ptr %r404, ptr %r405
  call void @bs_inc_rc(ptr %r404)
  %r406 = load ptr, ptr %r390
  %r407 = getelementptr i8, ptr %r406, i64 12
  %r408 = load i32, ptr %r407
  %r409 = zext i32 %r408 to i64
  %r410 = icmp sge i64 %r409, 2
  %r411 = alloca ptr
  br i1 %r410, label %if_then_58, label %if_else_59
if_then_58:
  %r412 = load ptr, ptr %r390
  %r413 = getelementptr inbounds i8, ptr %r412, i64 24
  %r414 = load ptr, ptr %r413
  %r415 = getelementptr inbounds i64, ptr %r414, i64 1
  %r416 = load i64, ptr %r415
  %r417 = inttoptr i64 %r416 to ptr
  store ptr %r417, ptr %r411
  br label %if_end_60
if_else_59:
  %r418 = load ptr, ptr %r279
  store ptr %r418, ptr %r411
  br label %if_end_60
if_end_60:
  %r419 = load ptr, ptr %r411
  %r420 = alloca ptr
  store ptr %r419, ptr %r420
  call void @bs_inc_rc(ptr %r419)
  %r421 = load ptr, ptr %r48
  %r422 = getelementptr i8, ptr %r421, i64 128
  %r423 = load ptr, ptr %r422
  %r424 = load ptr, ptr %r405
  %r425 = load ptr, ptr %r420
  %r426 = call ptr @bs_fn_core_llvm_ir_bs_find_variant_payload(ptr %r423, ptr %r424, ptr %r425)
  %r427 = alloca ptr
  store ptr %r426, ptr %r427
  %r428 = alloca i64
  store i64 0, ptr %r428
  %r429 = load ptr, ptr %r387
  %r430 = getelementptr inbounds i8, ptr %r429, i64 12
  %r431 = load i32, ptr %r430
  %r432 = zext i32 %r431 to i64
  %r433 = getelementptr inbounds i8, ptr %r429, i64 24
  %r434 = load ptr, ptr %r433
  %r435 = alloca i64
  store i64 0, ptr %r435
  %r436 = alloca ptr
  br label %for_cond_61
for_cond_61:
  %r437 = load i64, ptr %r435
  %r438 = icmp slt i64 %r437, %r432
  br i1 %r438, label %for_body_62, label %for_end_64
for_body_62:
  %r439 = getelementptr inbounds i64, ptr %r434, i64 %r437
  %r440 = load i64, ptr %r439
  %r441 = inttoptr i64 %r440 to ptr
  store ptr %r441, ptr %r436
  %r442 = load ptr, ptr %r139
  %r443 = load ptr, ptr %r436
  %r444 = call ptr @bs_str_trim(ptr %r443)
  call void @bs_inc_rc(ptr %r444)
  %r445 = ptrtoint ptr %r444 to i64
  %r446 = call ptr @bs_list_push(ptr %r442, i64 %r445)
  store ptr %r446, ptr %r139
  %r447 = load i64, ptr %r428
  %r448 = load ptr, ptr %r427
  %r449 = getelementptr i8, ptr %r448, i64 12
  %r450 = load i32, ptr %r449
  %r451 = zext i32 %r450 to i64
  %r452 = icmp slt i64 %r447, %r451
  %r453 = alloca ptr
  br i1 %r452, label %if_then_65, label %if_else_66
if_then_65:
  %r454 = load ptr, ptr %r427
  %r455 = load i64, ptr %r428
  %r456 = getelementptr inbounds i8, ptr %r454, i64 24
  %r457 = load ptr, ptr %r456
  %r458 = getelementptr inbounds i64, ptr %r457, i64 %r455
  %r459 = load i64, ptr %r458
  %r460 = inttoptr i64 %r459 to ptr
  store ptr %r460, ptr %r453
  br label %if_end_67
if_else_66:
  store ptr @.str_3, ptr %r453
  br label %if_end_67
if_end_67:
  %r461 = load ptr, ptr %r453
  %r462 = alloca ptr
  store ptr %r461, ptr %r462
  call void @bs_inc_rc(ptr %r461)
  %r463 = load ptr, ptr %r141
  %r464 = load ptr, ptr %r462
  call void @bs_inc_rc(ptr %r464)
  %r465 = ptrtoint ptr %r464 to i64
  %r466 = call ptr @bs_list_push(ptr %r463, i64 %r465)
  store ptr %r466, ptr %r141
  %r467 = load i64, ptr %r428
  %r468 = add i64 %r467, 1
  store i64 %r468, ptr %r428
  %r469 = load ptr, ptr %r462
  call void @bs_dec_rc(ptr %r469)
  br label %for_step_63
for_step_63:
  %r470 = add i64 %r437, 1
  store i64 %r470, ptr %r435
  br label %for_cond_61
for_end_64:
  %r471 = load ptr, ptr %r427
  call void @bs_dec_rc(ptr %r471)
  %r472 = load ptr, ptr %r420
  call void @bs_dec_rc(ptr %r472)
  %r473 = load ptr, ptr %r405
  call void @bs_dec_rc(ptr %r473)
  %r474 = load ptr, ptr %r390
  call void @bs_dec_rc(ptr %r474)
  %r475 = load ptr, ptr %r387
  call void @bs_dec_rc(ptr %r475)
  store i64 0, ptr %r384
  br label %if_end_54
if_else_53:
  store i64 0, ptr %r384
  br label %if_end_54
if_end_54:
  %r476 = load i64, ptr %r384
  %r477 = load ptr, ptr %r283
  call void @bs_dec_rc(ptr %r477)
  %r478 = load ptr, ptr %r279
  call void @bs_dec_rc(ptr %r478)
  store i64 %r476, ptr %r244
  br label %if_end_39
if_end_39:
  %r479 = load i64, ptr %r244
  store i64 %r479, ptr %r150
  br label %if_end_29
if_end_29:
  %r480 = load i64, ptr %r150
  %r481 = load ptr, ptr %r48
  %r482 = load ptr, ptr %r126
  %r483 = call ptr @bs_str_concat(ptr %r482, ptr @.str_176)
  %r484 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r481, ptr %r483)
  store ptr %r484, ptr %r48
  %r485 = load ptr, ptr %r48
  %r486 = load i64, ptr %r485
  %r487 = icmp eq i64 %r486, 1
  br i1 %r487, label %reuse_fast_68, label %reuse_slow_69
reuse_fast_68:
  br label %reuse_done_70
reuse_slow_69:
  %r488 = call ptr @bs_record_reuse(ptr %r485, i64 20)
  br label %reuse_done_70
reuse_done_70:
  %r489 = phi ptr [ %r485, %reuse_fast_68 ], [ %r488, %reuse_slow_69 ]
  %r490 = getelementptr i8, ptr %r489, i64 96
  store i1 false, ptr %r490
  store ptr %r489, ptr %r48
  %r491 = load ptr, ptr %r48
  %r492 = getelementptr i8, ptr %r491, i64 64
  %r493 = load ptr, ptr %r492
  %r494 = alloca ptr
  store ptr %r493, ptr %r494
  call void @bs_inc_rc(ptr %r493)
  %r495 = load ptr, ptr %r48
  %r496 = getelementptr i8, ptr %r495, i64 72
  %r497 = load ptr, ptr %r496
  %r498 = alloca ptr
  store ptr %r497, ptr %r498
  call void @bs_inc_rc(ptr %r497)
  %r499 = load ptr, ptr %r48
  %r500 = getelementptr i8, ptr %r499, i64 80
  %r501 = load ptr, ptr %r500
  %r502 = alloca ptr
  store ptr %r501, ptr %r502
  call void @bs_inc_rc(ptr %r501)
  %r503 = alloca i64
  store i64 0, ptr %r503
  br label %while_cond_71
while_cond_71:
  %r504 = load i64, ptr %r503
  %r505 = load ptr, ptr %r139
  %r506 = getelementptr i8, ptr %r505, i64 12
  %r507 = load i32, ptr %r506
  %r508 = zext i32 %r507 to i64
  %r509 = icmp slt i64 %r504, %r508
  br i1 %r509, label %while_body_72, label %while_end_73
while_body_72:
  %r510 = load ptr, ptr %r139
  %r511 = load i64, ptr %r503
  %r512 = getelementptr inbounds i8, ptr %r510, i64 24
  %r513 = load ptr, ptr %r512
  %r514 = getelementptr inbounds i64, ptr %r513, i64 %r511
  %r515 = load i64, ptr %r514
  %r516 = inttoptr i64 %r515 to ptr
  %r517 = alloca ptr
  store ptr %r516, ptr %r517
  call void @bs_inc_rc(ptr %r516)
  %r518 = load ptr, ptr %r141
  %r519 = load i64, ptr %r503
  %r520 = getelementptr inbounds i8, ptr %r518, i64 24
  %r521 = load ptr, ptr %r520
  %r522 = getelementptr inbounds i64, ptr %r521, i64 %r519
  %r523 = load i64, ptr %r522
  %r524 = inttoptr i64 %r523 to ptr
  %r525 = alloca ptr
  store ptr %r524, ptr %r525
  call void @bs_inc_rc(ptr %r524)
  %r526 = load ptr, ptr %r525
  %r527 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r526)
  %r528 = alloca ptr
  store ptr %r527, ptr %r528
  %r529 = load i64, ptr %r503
  %r530 = mul i64 %r529, 8
  %r531 = add i64 24, %r530
  %r532 = alloca i64
  store i64 %r531, ptr %r532
  %r533 = load ptr, ptr %r48
  %r534 = getelementptr i8, ptr %r533, i64 16
  %r535 = load i64, ptr %r534
  %r536 = add i64 %r535, 1
  %r537 = alloca i64
  store i64 %r536, ptr %r537
  %r538 = load ptr, ptr %r48
  %r539 = getelementptr i8, ptr %r538, i64 16
  %r540 = load i64, ptr %r539
  %r541 = add i64 %r540, 2
  %r542 = alloca i64
  store i64 %r541, ptr %r542
  %r543 = load ptr, ptr %r48
  %r544 = getelementptr i8, ptr %r543, i64 16
  %r545 = load i64, ptr %r544
  %r546 = add i64 %r545, 3
  %r547 = alloca i64
  store i64 %r546, ptr %r547
  %r548 = load ptr, ptr %r48
  %r549 = load i64, ptr %r548
  %r550 = icmp eq i64 %r549, 1
  br i1 %r550, label %reuse_fast_74, label %reuse_slow_75
reuse_fast_74:
  br label %reuse_done_76
reuse_slow_75:
  %r551 = call ptr @bs_record_reuse(ptr %r548, i64 20)
  br label %reuse_done_76
reuse_done_76:
  %r552 = phi ptr [ %r548, %reuse_fast_74 ], [ %r551, %reuse_slow_75 ]
  %r553 = load i64, ptr %r547
  %r554 = getelementptr i8, ptr %r552, i64 16
  store i64 %r553, ptr %r554
  store ptr %r552, ptr %r48
  %r555 = load ptr, ptr %r48
  %r556 = load i64, ptr %r537
  %r557 = call ptr @bs_int_to_str(i64 %r556)
  %r558 = call ptr @bs_str_concat(ptr @.str_40, ptr %r557)
  %r559 = call ptr @bs_str_concat(ptr %r558, ptr @.str_41)
  %r560 = load ptr, ptr %r2
  %r561 = call ptr @bs_str_concat(ptr %r559, ptr %r560)
  %r562 = call ptr @bs_str_concat(ptr %r561, ptr @.str_42)
  %r563 = load i64, ptr %r532
  %r564 = call ptr @bs_int_to_str(i64 %r563)
  %r565 = call ptr @bs_str_concat(ptr %r562, ptr %r564)
  %r566 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r555, ptr %r565)
  store ptr %r566, ptr %r48
  %r567 = load ptr, ptr %r48
  %r568 = load i64, ptr %r542
  %r569 = call ptr @bs_int_to_str(i64 %r568)
  %r570 = call ptr @bs_str_concat(ptr @.str_40, ptr %r569)
  %r571 = call ptr @bs_str_concat(ptr %r570, ptr @.str_174)
  %r572 = load i64, ptr %r537
  %r573 = call ptr @bs_int_to_str(i64 %r572)
  %r574 = call ptr @bs_str_concat(ptr %r571, ptr %r573)
  %r575 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r567, ptr %r574)
  store ptr %r575, ptr %r48
  %r576 = load ptr, ptr %r48
  %r577 = load i64, ptr %r542
  %r578 = call ptr @bs_int_to_str(i64 %r577)
  %r579 = call ptr @bs_str_concat(ptr @.str_18, ptr %r578)
  %r580 = load ptr, ptr %r528
  %r581 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r576, ptr %r579, ptr @.str_20, ptr %r580)
  %r582 = alloca ptr
  store ptr %r581, ptr %r582
  %r583 = load ptr, ptr %r582
  %r584 = getelementptr i8, ptr %r583, i64 16
  %r585 = load ptr, ptr %r584
  %r586 = load i64, ptr %r547
  %r587 = call ptr @bs_int_to_str(i64 %r586)
  %r588 = call ptr @bs_str_concat(ptr @.str_40, ptr %r587)
  %r589 = call ptr @bs_str_concat(ptr %r588, ptr @.str_177)
  %r590 = load ptr, ptr %r528
  %r591 = call ptr @bs_str_concat(ptr %r589, ptr %r590)
  %r592 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r585, ptr %r591)
  store ptr %r592, ptr %r48
  %r593 = load ptr, ptr %r48
  %r594 = load ptr, ptr %r528
  %r595 = call ptr @bs_str_concat(ptr @.str_178, ptr %r594)
  %r596 = call ptr @bs_str_concat(ptr %r595, ptr @.str_160)
  %r597 = load ptr, ptr %r582
  %r598 = getelementptr inbounds i8, ptr %r597, i64 24
  %r599 = load ptr, ptr %r598
  %r600 = call ptr @bs_str_concat(ptr %r596, ptr %r599)
  %r601 = call ptr @bs_str_concat(ptr %r600, ptr @.str_43)
  %r602 = load i64, ptr %r547
  %r603 = call ptr @bs_int_to_str(i64 %r602)
  %r604 = call ptr @bs_str_concat(ptr %r601, ptr %r603)
  %r605 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r593, ptr %r604)
  store ptr %r605, ptr %r48
  %r606 = load ptr, ptr %r48
  %r607 = load i64, ptr %r606
  %r608 = icmp eq i64 %r607, 1
  br i1 %r608, label %reuse_fast_77, label %reuse_slow_78
reuse_fast_77:
  br label %reuse_done_79
reuse_slow_78:
  %r609 = call ptr @bs_record_reuse(ptr %r606, i64 20)
  br label %reuse_done_79
reuse_done_79:
  %r610 = phi ptr [ %r606, %reuse_fast_77 ], [ %r609, %reuse_slow_78 ]
  %r611 = load ptr, ptr %r48
  %r612 = getelementptr i8, ptr %r611, i64 64
  %r613 = load ptr, ptr %r612
  %r614 = load ptr, ptr %r517
  %r615 = load i64, ptr %r547
  %r616 = call ptr @bs_int_to_str(i64 %r615)
  %r617 = call ptr @bs_str_concat(ptr @.str_18, ptr %r616)
  call void @bs_inc_rc(ptr %r617)
  %r618 = ptrtoint ptr %r617 to i64
  %r619 = call ptr @bs_map_set(ptr %r613, ptr %r614, i64 %r618)
  call void @bs_inc_rc(ptr %r619)
  %r620 = getelementptr i8, ptr %r610, i64 64
  store ptr %r619, ptr %r620
  %r621 = load ptr, ptr %r48
  %r622 = getelementptr i8, ptr %r621, i64 72
  %r623 = load ptr, ptr %r622
  %r624 = load ptr, ptr %r517
  %r625 = load ptr, ptr %r528
  call void @bs_inc_rc(ptr %r625)
  %r626 = ptrtoint ptr %r625 to i64
  %r627 = call ptr @bs_map_set(ptr %r623, ptr %r624, i64 %r626)
  call void @bs_inc_rc(ptr %r627)
  %r628 = getelementptr i8, ptr %r610, i64 72
  store ptr %r627, ptr %r628
  %r629 = load ptr, ptr %r48
  %r630 = getelementptr i8, ptr %r629, i64 80
  %r631 = load ptr, ptr %r630
  %r632 = load ptr, ptr %r517
  %r633 = load ptr, ptr %r525
  call void @bs_inc_rc(ptr %r633)
  %r634 = ptrtoint ptr %r633 to i64
  %r635 = call ptr @bs_map_set(ptr %r631, ptr %r632, i64 %r634)
  call void @bs_inc_rc(ptr %r635)
  %r636 = getelementptr i8, ptr %r610, i64 80
  store ptr %r635, ptr %r636
  store ptr %r610, ptr %r48
  %r637 = load i64, ptr %r503
  %r638 = add i64 %r637, 1
  store i64 %r638, ptr %r503
  %r639 = load ptr, ptr %r582
  call void @bs_dec_rc(ptr %r639)
  %r640 = load ptr, ptr %r528
  call void @bs_dec_rc(ptr %r640)
  %r641 = load ptr, ptr %r525
  call void @bs_dec_rc(ptr %r641)
  %r642 = load ptr, ptr %r517
  call void @bs_dec_rc(ptr %r642)
  br label %while_cond_71
while_end_73:
  %r643 = load ptr, ptr %r48
  %r644 = load ptr, ptr %r46
  %r645 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r643, ptr %r644)
  %r646 = alloca ptr
  store ptr %r645, ptr %r646
  %r647 = load ptr, ptr %r646
  %r648 = getelementptr i8, ptr %r647, i64 16
  %r649 = load ptr, ptr %r648
  %r650 = load ptr, ptr %r646
  %r651 = getelementptr i8, ptr %r650, i64 24
  %r652 = load ptr, ptr %r651
  %r653 = load ptr, ptr %r646
  %r654 = getelementptr i8, ptr %r653, i64 32
  %r655 = load ptr, ptr %r654
  %r656 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r649, ptr %r652, ptr %r655, ptr @.str_20)
  %r657 = alloca ptr
  store ptr %r656, ptr %r657
  %r658 = load ptr, ptr %r657
  %r659 = getelementptr i8, ptr %r658, i64 16
  %r660 = load ptr, ptr %r659
  call void @bs_inc_rc(ptr %r660)
  store ptr %r660, ptr %r48
  %r661 = load ptr, ptr %r48
  %r662 = getelementptr i8, ptr %r661, i64 96
  %r663 = load i1, ptr %r662
  %r664 = xor i1 %r663, true
  %r665 = alloca i64
  br i1 %r664, label %if_then_80, label %if_else_81
if_then_80:
  %r666 = load ptr, ptr %r48
  %r667 = load ptr, ptr %r657
  %r668 = getelementptr inbounds i8, ptr %r667, i64 24
  %r669 = load ptr, ptr %r668
  %r670 = call ptr @bs_str_concat(ptr @.str_50, ptr %r669)
  %r671 = call ptr @bs_str_concat(ptr %r670, ptr @.str_36)
  %r672 = load ptr, ptr %r8
  %r673 = call ptr @bs_str_concat(ptr %r671, ptr %r672)
  %r674 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r666, ptr %r673)
  store ptr %r674, ptr %r48
  %r675 = load ptr, ptr %r48
  %r676 = load ptr, ptr %r9
  %r677 = call ptr @bs_str_concat(ptr @.str_165, ptr %r676)
  %r678 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r675, ptr %r677)
  store ptr %r678, ptr %r48
  store i64 0, ptr %r665
  br label %if_end_82
if_else_81:
  store i64 0, ptr %r665
  br label %if_end_82
if_end_82:
  %r679 = load i64, ptr %r665
  %r680 = load ptr, ptr %r48
  %r681 = load i64, ptr %r680
  %r682 = icmp eq i64 %r681, 1
  br i1 %r682, label %reuse_fast_83, label %reuse_slow_84
reuse_fast_83:
  br label %reuse_done_85
reuse_slow_84:
  %r683 = call ptr @bs_record_reuse(ptr %r680, i64 20)
  br label %reuse_done_85
reuse_done_85:
  %r684 = phi ptr [ %r680, %reuse_fast_83 ], [ %r683, %reuse_slow_84 ]
  %r685 = load ptr, ptr %r494
  call void @bs_inc_rc(ptr %r685)
  %r686 = getelementptr i8, ptr %r684, i64 64
  store ptr %r685, ptr %r686
  %r687 = load ptr, ptr %r498
  call void @bs_inc_rc(ptr %r687)
  %r688 = getelementptr i8, ptr %r684, i64 72
  store ptr %r687, ptr %r688
  %r689 = load ptr, ptr %r502
  call void @bs_inc_rc(ptr %r689)
  %r690 = getelementptr i8, ptr %r684, i64 80
  store ptr %r689, ptr %r690
  %r691 = getelementptr i8, ptr %r684, i64 96
  store i1 false, ptr %r691
  store ptr %r684, ptr %r48
  %r692 = load ptr, ptr %r48
  %r693 = load ptr, ptr %r130
  %r694 = call ptr @bs_str_concat(ptr %r693, ptr @.str_176)
  %r695 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r692, ptr %r694)
  store ptr %r695, ptr %r48
  %r696 = load ptr, ptr %r48
  %r697 = load ptr, ptr %r2
  %r698 = load ptr, ptr %r3
  %r699 = load ptr, ptr %r4
  %r700 = load ptr, ptr %r5
  %r701 = load ptr, ptr %r6
  %r702 = load i64, ptr %r7
  %r703 = add i64 %r702, 1
  %r704 = load ptr, ptr %r8
  %r705 = load ptr, ptr %r9
  %r706 = call ptr @bs_fn_core_llvm_ir_bs_emit_match_arms(ptr %r696, ptr %r697, ptr %r698, ptr %r699, ptr %r700, ptr %r701, i64 %r703, ptr %r704, ptr %r705)
  %r707 = alloca ptr
  store ptr %r706, ptr %r707
  %r708 = alloca i1
  %r709 = load ptr, ptr %r646
  %r710 = getelementptr i8, ptr %r709, i64 40
  %r711 = load ptr, ptr %r710
  %r712 = call i8 @bs_str_eq(ptr %r711, ptr @.str_9)
  %r713 = icmp eq i8 %r712, 0
  store i1 %r713, ptr %r708
  br i1 %r713, label %sc_rhs_86, label %sc_end_87
sc_rhs_86:
  %r714 = load ptr, ptr %r646
  %r715 = getelementptr i8, ptr %r714, i64 40
  %r716 = load ptr, ptr %r715
  %r717 = call i8 @bs_str_eq(ptr %r716, ptr @.str_56)
  %r718 = icmp eq i8 %r717, 0
  store i1 %r718, ptr %r708
  br label %sc_end_87
sc_end_87:
  %r719 = load i1, ptr %r708
  %r720 = alloca ptr
  br i1 %r719, label %if_then_88, label %if_else_89
if_then_88:
  %r721 = load ptr, ptr %r646
  %r722 = getelementptr i8, ptr %r721, i64 32
  %r723 = load ptr, ptr %r722
  store ptr %r723, ptr %r720
  br label %if_end_90
if_else_89:
  %r724 = load ptr, ptr %r707
  %r725 = getelementptr i8, ptr %r724, i64 32
  %r726 = load ptr, ptr %r725
  store ptr %r726, ptr %r720
  br label %if_end_90
if_end_90:
  %r727 = load ptr, ptr %r720
  %r728 = alloca ptr
  store ptr %r727, ptr %r728
  call void @bs_inc_rc(ptr %r727)
  %r729 = alloca i1
  %r730 = load ptr, ptr %r646
  %r731 = getelementptr i8, ptr %r730, i64 40
  %r732 = load ptr, ptr %r731
  %r733 = call i8 @bs_str_eq(ptr %r732, ptr @.str_9)
  %r734 = icmp eq i8 %r733, 0
  store i1 %r734, ptr %r729
  br i1 %r734, label %sc_rhs_91, label %sc_end_92
sc_rhs_91:
  %r735 = load ptr, ptr %r646
  %r736 = getelementptr i8, ptr %r735, i64 40
  %r737 = load ptr, ptr %r736
  %r738 = call i8 @bs_str_eq(ptr %r737, ptr @.str_56)
  %r739 = icmp eq i8 %r738, 0
  store i1 %r739, ptr %r729
  br label %sc_end_92
sc_end_92:
  %r740 = load i1, ptr %r729
  %r741 = alloca ptr
  br i1 %r740, label %if_then_93, label %if_else_94
if_then_93:
  %r742 = load ptr, ptr %r646
  %r743 = getelementptr i8, ptr %r742, i64 40
  %r744 = load ptr, ptr %r743
  store ptr %r744, ptr %r741
  br label %if_end_95
if_else_94:
  %r745 = load ptr, ptr %r707
  %r746 = getelementptr i8, ptr %r745, i64 40
  %r747 = load ptr, ptr %r746
  store ptr %r747, ptr %r741
  br label %if_end_95
if_end_95:
  %r748 = load ptr, ptr %r741
  %r749 = alloca ptr
  store ptr %r748, ptr %r749
  call void @bs_inc_rc(ptr %r748)
  %r750 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r751 = load ptr, ptr %r707
  %r752 = getelementptr i8, ptr %r751, i64 16
  %r753 = load ptr, ptr %r752
  call void @bs_inc_rc(ptr %r753)
  %r754 = getelementptr i8, ptr %r750, i64 16
  store ptr %r753, ptr %r754
  call void @bs_inc_rc(ptr @.str_9)
  %r755 = getelementptr i8, ptr %r750, i64 24
  store ptr @.str_9, ptr %r755
  %r756 = load ptr, ptr %r728
  call void @bs_inc_rc(ptr %r756)
  %r757 = getelementptr i8, ptr %r750, i64 32
  store ptr %r756, ptr %r757
  %r758 = load ptr, ptr %r749
  call void @bs_inc_rc(ptr %r758)
  %r759 = getelementptr i8, ptr %r750, i64 40
  store ptr %r758, ptr %r759
  %r760 = load ptr, ptr %r749
  %r761 = icmp ne ptr %r760, %r750
  br i1 %r761, label %drop_96, label %skip_drop_97
drop_96:
  call void @bs_dec_rc(ptr %r760)
  br label %skip_drop_97
skip_drop_97:
  %r762 = load ptr, ptr %r728
  %r763 = icmp ne ptr %r762, %r750
  br i1 %r763, label %drop_98, label %skip_drop_99
drop_98:
  call void @bs_dec_rc(ptr %r762)
  br label %skip_drop_99
skip_drop_99:
  %r764 = load ptr, ptr %r707
  %r765 = icmp ne ptr %r764, %r750
  br i1 %r765, label %drop_100, label %skip_drop_101
drop_100:
  call void @bs_dec_rc(ptr %r764)
  br label %skip_drop_101
skip_drop_101:
  %r766 = load ptr, ptr %r657
  %r767 = icmp ne ptr %r766, %r750
  br i1 %r767, label %drop_102, label %skip_drop_103
drop_102:
  call void @bs_dec_rc(ptr %r766)
  br label %skip_drop_103
skip_drop_103:
  %r768 = load ptr, ptr %r646
  %r769 = icmp ne ptr %r768, %r750
  br i1 %r769, label %drop_104, label %skip_drop_105
drop_104:
  call void @bs_dec_rc(ptr %r768)
  br label %skip_drop_105
skip_drop_105:
  %r770 = load ptr, ptr %r502
  %r771 = icmp ne ptr %r770, %r750
  br i1 %r771, label %drop_106, label %skip_drop_107
drop_106:
  call void @bs_dec_rc(ptr %r770)
  br label %skip_drop_107
skip_drop_107:
  %r772 = load ptr, ptr %r498
  %r773 = icmp ne ptr %r772, %r750
  br i1 %r773, label %drop_108, label %skip_drop_109
drop_108:
  call void @bs_dec_rc(ptr %r772)
  br label %skip_drop_109
skip_drop_109:
  %r774 = load ptr, ptr %r494
  %r775 = icmp ne ptr %r774, %r750
  br i1 %r775, label %drop_110, label %skip_drop_111
drop_110:
  call void @bs_dec_rc(ptr %r774)
  br label %skip_drop_111
skip_drop_111:
  %r776 = load ptr, ptr %r141
  %r777 = icmp ne ptr %r776, %r750
  br i1 %r777, label %drop_112, label %skip_drop_113
drop_112:
  call void @bs_dec_rc(ptr %r776)
  br label %skip_drop_113
skip_drop_113:
  %r778 = load ptr, ptr %r139
  %r779 = icmp ne ptr %r778, %r750
  br i1 %r779, label %drop_114, label %skip_drop_115
drop_114:
  call void @bs_dec_rc(ptr %r778)
  br label %skip_drop_115
skip_drop_115:
  %r780 = load ptr, ptr %r48
  %r781 = icmp ne ptr %r780, %r750
  br i1 %r781, label %drop_116, label %skip_drop_117
drop_116:
  call void @bs_dec_rc(ptr %r780)
  br label %skip_drop_117
skip_drop_117:
  %r782 = load ptr, ptr %r46
  %r783 = icmp ne ptr %r782, %r750
  br i1 %r783, label %drop_118, label %skip_drop_119
drop_118:
  call void @bs_dec_rc(ptr %r782)
  br label %skip_drop_119
skip_drop_119:
  %r784 = load ptr, ptr %r38
  %r785 = icmp ne ptr %r784, %r750
  br i1 %r785, label %drop_120, label %skip_drop_121
drop_120:
  call void @bs_dec_rc(ptr %r784)
  br label %skip_drop_121
skip_drop_121:
  ret ptr %r750
}

define ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %arg_ctx, ptr %arg_e) {
entry:
  %r1 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_e, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = alloca ptr
  store ptr %r3, ptr %r4
  call void @bs_inc_rc(ptr %r3)
  %r5 = load ptr, ptr %r2
  %r6 = alloca ptr
  %r7 = getelementptr i8, ptr %r5, i64 16
  %r8 = load i64, ptr %r7
  %r9 = icmp eq i64 %r8, 10
  br i1 %r9, label %m_hit_2, label %m_next_3
m_hit_2:
  %r10 = getelementptr i8, ptr %r5, i64 24
  %r11 = load i64, ptr %r10
  %r12 = alloca i64
  store i64 %r11, ptr %r12
  %r13 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r14 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r14)
  %r15 = getelementptr i8, ptr %r13, i64 16
  store ptr %r14, ptr %r15
  %r16 = load i64, ptr %r12
  %r17 = call ptr @bs_int_to_str(i64 %r16)
  call void @bs_inc_rc(ptr %r17)
  %r18 = getelementptr i8, ptr %r13, i64 24
  store ptr %r17, ptr %r18
  call void @bs_inc_rc(ptr @.str_20)
  %r19 = getelementptr i8, ptr %r13, i64 32
  store ptr @.str_20, ptr %r19
  call void @bs_inc_rc(ptr @.str_3)
  %r20 = getelementptr i8, ptr %r13, i64 40
  store ptr @.str_3, ptr %r20
  store ptr %r13, ptr %r6
  br label %match_end_1
m_next_3:
  %r21 = getelementptr i8, ptr %r5, i64 16
  %r22 = load i64, ptr %r21
  %r23 = icmp eq i64 %r22, 11
  br i1 %r23, label %m_hit_4, label %m_next_5
m_hit_4:
  %r24 = getelementptr i8, ptr %r5, i64 24
  %r25 = load i64, ptr %r24
  %r27 = inttoptr i64 %r25 to ptr
  %r26 = alloca ptr
  store ptr %r27, ptr %r26
  %r28 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r29 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r29)
  %r30 = getelementptr i8, ptr %r28, i64 16
  store ptr %r29, ptr %r30
  %r31 = load ptr, ptr %r26
  call void @bs_inc_rc(ptr %r31)
  %r32 = getelementptr i8, ptr %r28, i64 24
  store ptr %r31, ptr %r32
  call void @bs_inc_rc(ptr @.str_27)
  %r33 = getelementptr i8, ptr %r28, i64 32
  store ptr @.str_27, ptr %r33
  call void @bs_inc_rc(ptr @.str_30)
  %r34 = getelementptr i8, ptr %r28, i64 40
  store ptr @.str_30, ptr %r34
  store ptr %r28, ptr %r6
  br label %match_end_1
m_next_5:
  %r35 = getelementptr i8, ptr %r5, i64 16
  %r36 = load i64, ptr %r35
  %r37 = icmp eq i64 %r36, 12
  br i1 %r37, label %m_hit_6, label %m_next_7
m_hit_6:
  %r38 = getelementptr i8, ptr %r5, i64 24
  %r39 = load i64, ptr %r38
  %r41 = icmp ne i64 %r39, 0
  %r40 = alloca i1
  store i1 %r41, ptr %r40
  %r42 = load i1, ptr %r40
  %r43 = alloca ptr
  br i1 %r42, label %if_then_8, label %if_else_9
if_then_8:
  store ptr @.str_179, ptr %r43
  br label %if_end_10
if_else_9:
  store ptr @.str_180, ptr %r43
  br label %if_end_10
if_end_10:
  %r44 = load ptr, ptr %r43
  %r45 = alloca ptr
  store ptr %r44, ptr %r45
  call void @bs_inc_rc(ptr %r44)
  %r46 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r47 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r47)
  %r48 = getelementptr i8, ptr %r46, i64 16
  store ptr %r47, ptr %r48
  %r49 = load ptr, ptr %r45
  call void @bs_inc_rc(ptr %r49)
  %r50 = getelementptr i8, ptr %r46, i64 24
  store ptr %r49, ptr %r50
  call void @bs_inc_rc(ptr @.str_19)
  %r51 = getelementptr i8, ptr %r46, i64 32
  store ptr @.str_19, ptr %r51
  call void @bs_inc_rc(ptr @.str_26)
  %r52 = getelementptr i8, ptr %r46, i64 40
  store ptr @.str_26, ptr %r52
  %r53 = load ptr, ptr %r45
  %r54 = icmp ne ptr %r53, %r46
  br i1 %r54, label %drop_11, label %skip_drop_12
drop_11:
  call void @bs_dec_rc(ptr %r53)
  br label %skip_drop_12
skip_drop_12:
  store ptr %r46, ptr %r6
  br label %match_end_1
m_next_7:
  %r55 = getelementptr i8, ptr %r5, i64 16
  %r56 = load i64, ptr %r55
  %r57 = icmp eq i64 %r56, 14
  br i1 %r57, label %m_hit_13, label %m_next_14
m_hit_13:
  %r58 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r59 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r59)
  %r60 = getelementptr i8, ptr %r58, i64 16
  store ptr %r59, ptr %r60
  call void @bs_inc_rc(ptr @.str_55)
  %r61 = getelementptr i8, ptr %r58, i64 24
  store ptr @.str_55, ptr %r61
  call void @bs_inc_rc(ptr @.str_20)
  %r62 = getelementptr i8, ptr %r58, i64 32
  store ptr @.str_20, ptr %r62
  call void @bs_inc_rc(ptr @.str_56)
  %r63 = getelementptr i8, ptr %r58, i64 40
  store ptr @.str_56, ptr %r63
  store ptr %r58, ptr %r6
  br label %match_end_1
m_next_14:
  %r64 = getelementptr i8, ptr %r5, i64 16
  %r65 = load i64, ptr %r64
  %r66 = icmp eq i64 %r65, 13
  br i1 %r66, label %m_hit_15, label %m_next_16
m_hit_15:
  %r67 = getelementptr i8, ptr %r5, i64 24
  %r68 = load i64, ptr %r67
  %r70 = inttoptr i64 %r68 to ptr
  %r69 = alloca ptr
  store ptr %r70, ptr %r69
  %r71 = load ptr, ptr %r4
  %r72 = load ptr, ptr %r69
  %r73 = call ptr @bs_fn_core_llvm_ir_bs_emit_interp_str(ptr %r71, ptr %r72)
  store ptr %r73, ptr %r6
  br label %match_end_1
m_next_16:
  %r74 = getelementptr i8, ptr %r5, i64 16
  %r75 = load i64, ptr %r74
  %r76 = icmp eq i64 %r75, 15
  br i1 %r76, label %m_hit_17, label %m_next_18
m_hit_17:
  %r77 = getelementptr i8, ptr %r5, i64 24
  %r78 = load i64, ptr %r77
  %r80 = inttoptr i64 %r78 to ptr
  %r79 = alloca ptr
  store ptr %r80, ptr %r79
  %r81 = load ptr, ptr %r4
  %r82 = getelementptr i8, ptr %r81, i64 64
  %r83 = load ptr, ptr %r82
  %r84 = load ptr, ptr %r79
  %r85 = call i8 @bs_map_has(ptr %r83, ptr %r84)
  %r86 = icmp ne i8 %r85, 0
  %r87 = alloca i64
  br i1 %r86, label %if_then_19, label %if_else_20
if_then_19:
  %r88 = load ptr, ptr %r4
  %r89 = getelementptr i8, ptr %r88, i64 64
  %r90 = load ptr, ptr %r89
  %r91 = load ptr, ptr %r79
  %r92 = call ptr @bs_map_get(ptr %r90, ptr %r91)
  %r96 = alloca ptr
  %r93 = getelementptr i8, ptr %r92, i64 16
  %r94 = load i64, ptr %r93
  %r95 = icmp eq i64 %r94, 0
  br i1 %r95, label %coal_fb_22, label %coal_ok_23
coal_fb_22:
  store ptr @.str_9, ptr %r96
  br label %coal_end_24
coal_ok_23:
  %r97 = getelementptr i8, ptr %r92, i64 24
  %r98 = load i64, ptr %r97
  %r99 = inttoptr i64 %r98 to ptr
  store ptr %r99, ptr %r96
  br label %coal_end_24
coal_end_24:
  %r100 = load ptr, ptr %r96
  %r101 = alloca ptr
  store ptr %r100, ptr %r101
  call void @bs_inc_rc(ptr %r100)
  %r102 = load ptr, ptr %r4
  %r103 = getelementptr i8, ptr %r102, i64 72
  %r104 = load ptr, ptr %r103
  %r105 = load ptr, ptr %r79
  %r106 = call ptr @bs_map_get(ptr %r104, ptr %r105)
  %r110 = alloca ptr
  %r107 = getelementptr i8, ptr %r106, i64 16
  %r108 = load i64, ptr %r107
  %r109 = icmp eq i64 %r108, 0
  br i1 %r109, label %coal_fb_25, label %coal_ok_26
coal_fb_25:
  store ptr @.str_20, ptr %r110
  br label %coal_end_27
coal_ok_26:
  %r111 = getelementptr i8, ptr %r106, i64 24
  %r112 = load i64, ptr %r111
  %r113 = inttoptr i64 %r112 to ptr
  store ptr %r113, ptr %r110
  br label %coal_end_27
coal_end_27:
  %r114 = load ptr, ptr %r110
  %r115 = alloca ptr
  store ptr %r114, ptr %r115
  call void @bs_inc_rc(ptr %r114)
  %r116 = load ptr, ptr %r4
  %r117 = getelementptr i8, ptr %r116, i64 80
  %r118 = load ptr, ptr %r117
  %r119 = load ptr, ptr %r79
  %r120 = call ptr @bs_map_get(ptr %r118, ptr %r119)
  %r124 = alloca ptr
  %r121 = getelementptr i8, ptr %r120, i64 16
  %r122 = load i64, ptr %r121
  %r123 = icmp eq i64 %r122, 0
  br i1 %r123, label %coal_fb_28, label %coal_ok_29
coal_fb_28:
  store ptr @.str_3, ptr %r124
  br label %coal_end_30
coal_ok_29:
  %r125 = getelementptr i8, ptr %r120, i64 24
  %r126 = load i64, ptr %r125
  %r127 = inttoptr i64 %r126 to ptr
  store ptr %r127, ptr %r124
  br label %coal_end_30
coal_end_30:
  %r128 = load ptr, ptr %r124
  %r129 = alloca ptr
  store ptr %r128, ptr %r129
  call void @bs_inc_rc(ptr %r128)
  %r130 = load ptr, ptr %r4
  %r131 = getelementptr i8, ptr %r130, i64 16
  %r132 = load i64, ptr %r131
  %r133 = add i64 %r132, 1
  %r134 = alloca i64
  store i64 %r133, ptr %r134
  %r135 = load ptr, ptr %r4
  %r136 = load i64, ptr %r135
  %r137 = icmp eq i64 %r136, 1
  br i1 %r137, label %reuse_fast_31, label %reuse_slow_32
reuse_fast_31:
  br label %reuse_done_33
reuse_slow_32:
  %r138 = call ptr @bs_record_reuse(ptr %r135, i64 20)
  br label %reuse_done_33
reuse_done_33:
  %r139 = phi ptr [ %r135, %reuse_fast_31 ], [ %r138, %reuse_slow_32 ]
  %r140 = load i64, ptr %r134
  %r141 = getelementptr i8, ptr %r139, i64 16
  store i64 %r140, ptr %r141
  %r142 = load i64, ptr %r134
  %r143 = call ptr @bs_int_to_str(i64 %r142)
  %r144 = call ptr @bs_str_concat(ptr @.str_40, ptr %r143)
  %r145 = call ptr @bs_str_concat(ptr %r144, ptr @.str_39)
  %r146 = load ptr, ptr %r115
  %r147 = call ptr @bs_str_concat(ptr %r145, ptr %r146)
  %r148 = call ptr @bs_str_concat(ptr %r147, ptr @.str_36)
  %r149 = load ptr, ptr %r101
  %r150 = call ptr @bs_str_concat(ptr %r148, ptr %r149)
  %r151 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r139, ptr %r150)
  store ptr %r151, ptr %r4
  %r152 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r153 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r153)
  %r154 = getelementptr i8, ptr %r152, i64 16
  store ptr %r153, ptr %r154
  %r155 = load i64, ptr %r134
  %r156 = call ptr @bs_int_to_str(i64 %r155)
  %r157 = call ptr @bs_str_concat(ptr @.str_18, ptr %r156)
  call void @bs_inc_rc(ptr %r157)
  %r158 = getelementptr i8, ptr %r152, i64 24
  store ptr %r157, ptr %r158
  %r159 = load ptr, ptr %r115
  call void @bs_inc_rc(ptr %r159)
  %r160 = getelementptr i8, ptr %r152, i64 32
  store ptr %r159, ptr %r160
  %r161 = load ptr, ptr %r129
  call void @bs_inc_rc(ptr %r161)
  %r162 = getelementptr i8, ptr %r152, i64 40
  store ptr %r161, ptr %r162
  %r163 = load ptr, ptr %r129
  %r164 = icmp ne ptr %r163, %r152
  br i1 %r164, label %drop_34, label %skip_drop_35
drop_34:
  call void @bs_dec_rc(ptr %r163)
  br label %skip_drop_35
skip_drop_35:
  %r165 = load ptr, ptr %r115
  %r166 = icmp ne ptr %r165, %r152
  br i1 %r166, label %drop_36, label %skip_drop_37
drop_36:
  call void @bs_dec_rc(ptr %r165)
  br label %skip_drop_37
skip_drop_37:
  %r167 = load ptr, ptr %r101
  %r168 = icmp ne ptr %r167, %r152
  br i1 %r168, label %drop_38, label %skip_drop_39
drop_38:
  call void @bs_dec_rc(ptr %r167)
  br label %skip_drop_39
skip_drop_39:
  %r169 = load ptr, ptr %r4
  %r170 = icmp ne ptr %r169, %r152
  br i1 %r170, label %drop_40, label %skip_drop_41
drop_40:
  call void @bs_dec_rc(ptr %r169)
  br label %skip_drop_41
skip_drop_41:
  ret ptr %r152
if_else_20:
  store i64 0, ptr %r87
  br label %if_end_21
if_end_21:
  %r171 = load i64, ptr %r87
  %r172 = load ptr, ptr %r4
  %r173 = getelementptr i8, ptr %r172, i64 136
  %r174 = load ptr, ptr %r173
  %r175 = load ptr, ptr %r79
  %r176 = call i8 @bs_map_has(ptr %r174, ptr %r175)
  %r177 = icmp ne i8 %r176, 0
  %r178 = alloca i64
  br i1 %r177, label %if_then_42, label %if_else_43
if_then_42:
  %r179 = load ptr, ptr %r4
  %r180 = getelementptr i8, ptr %r179, i64 136
  %r181 = load ptr, ptr %r180
  %r182 = load ptr, ptr %r79
  %r183 = call ptr @bs_map_get(ptr %r181, ptr %r182)
  %r187 = alloca i64
  %r184 = getelementptr i8, ptr %r183, i64 16
  %r185 = load i64, ptr %r184
  %r186 = icmp eq i64 %r185, 0
  br i1 %r186, label %coal_fb_45, label %coal_ok_46
coal_fb_45:
  store i64 0, ptr %r187
  br label %coal_end_47
coal_ok_46:
  %r188 = getelementptr i8, ptr %r183, i64 24
  %r189 = load i64, ptr %r188
  store i64 %r189, ptr %r187
  br label %coal_end_47
coal_end_47:
  %r190 = load i64, ptr %r187
  %r191 = alloca i64
  store i64 %r190, ptr %r191
  %r192 = load ptr, ptr %r4
  %r193 = getelementptr i8, ptr %r192, i64 144
  %r194 = load ptr, ptr %r193
  %r195 = load ptr, ptr %r79
  %r196 = call ptr @bs_map_get(ptr %r194, ptr %r195)
  %r200 = alloca ptr
  %r197 = getelementptr i8, ptr %r196, i64 16
  %r198 = load i64, ptr %r197
  %r199 = icmp eq i64 %r198, 0
  br i1 %r199, label %coal_fb_48, label %coal_ok_49
coal_fb_48:
  store ptr @.str_9, ptr %r200
  br label %coal_end_50
coal_ok_49:
  %r201 = getelementptr i8, ptr %r196, i64 24
  %r202 = load i64, ptr %r201
  %r203 = inttoptr i64 %r202 to ptr
  store ptr %r203, ptr %r200
  br label %coal_end_50
coal_end_50:
  %r204 = load ptr, ptr %r200
  %r205 = alloca ptr
  store ptr %r204, ptr %r205
  call void @bs_inc_rc(ptr %r204)
  %r206 = load ptr, ptr %r4
  %r207 = load i64, ptr %r191
  %r208 = call ptr @bs_list_alloc(i64 0)
  %r209 = load ptr, ptr %r205
  %r210 = call ptr @bs_fn_core_llvm_ir_bs_emit_alloc_enum(ptr %r206, i64 %r207, ptr %r208, ptr %r209)
  %r211 = load ptr, ptr %r205
  %r212 = icmp ne ptr %r211, %r210
  br i1 %r212, label %drop_51, label %skip_drop_52
drop_51:
  call void @bs_dec_rc(ptr %r211)
  br label %skip_drop_52
skip_drop_52:
  %r213 = load ptr, ptr %r4
  %r214 = icmp ne ptr %r213, %r210
  br i1 %r214, label %drop_53, label %skip_drop_54
drop_53:
  call void @bs_dec_rc(ptr %r213)
  br label %skip_drop_54
skip_drop_54:
  ret ptr %r210
if_else_43:
  store i64 0, ptr %r178
  br label %if_end_44
if_end_44:
  %r215 = load i64, ptr %r178
  %r216 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r217 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r217)
  %r218 = getelementptr i8, ptr %r216, i64 16
  store ptr %r217, ptr %r218
  call void @bs_inc_rc(ptr @.str_55)
  %r219 = getelementptr i8, ptr %r216, i64 24
  store ptr @.str_55, ptr %r219
  call void @bs_inc_rc(ptr @.str_20)
  %r220 = getelementptr i8, ptr %r216, i64 32
  store ptr @.str_20, ptr %r220
  call void @bs_inc_rc(ptr @.str_3)
  %r221 = getelementptr i8, ptr %r216, i64 40
  store ptr @.str_3, ptr %r221
  store ptr %r216, ptr %r6
  br label %match_end_1
m_next_18:
  %r222 = getelementptr i8, ptr %r5, i64 16
  %r223 = load i64, ptr %r222
  %r224 = icmp eq i64 %r223, 16
  br i1 %r224, label %m_hit_55, label %m_next_56
m_hit_55:
  %r225 = getelementptr i8, ptr %r5, i64 24
  %r226 = load i64, ptr %r225
  %r228 = inttoptr i64 %r226 to ptr
  %r227 = alloca ptr
  store ptr %r228, ptr %r227
  %r229 = getelementptr i8, ptr %r5, i64 32
  %r230 = load i64, ptr %r229
  %r232 = inttoptr i64 %r230 to ptr
  %r231 = alloca ptr
  store ptr %r232, ptr %r231
  %r233 = load ptr, ptr %r4
  %r234 = load ptr, ptr %r231
  %r235 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r233, ptr %r234)
  %r236 = alloca ptr
  store ptr %r235, ptr %r236
  %r237 = load ptr, ptr %r236
  %r238 = getelementptr i8, ptr %r237, i64 16
  %r239 = load ptr, ptr %r238
  %r240 = getelementptr i8, ptr %r239, i64 16
  %r241 = load i64, ptr %r240
  %r242 = add i64 %r241, 1
  %r243 = alloca i64
  store i64 %r242, ptr %r243
  %r244 = load ptr, ptr %r236
  %r245 = getelementptr i8, ptr %r244, i64 16
  %r246 = load ptr, ptr %r245
  %r247 = load i64, ptr %r246
  %r248 = icmp eq i64 %r247, 1
  br i1 %r248, label %reuse_fast_57, label %reuse_slow_58
reuse_fast_57:
  br label %reuse_done_59
reuse_slow_58:
  %r249 = call ptr @bs_record_reuse(ptr %r246, i64 20)
  br label %reuse_done_59
reuse_done_59:
  %r250 = phi ptr [ %r246, %reuse_fast_57 ], [ %r249, %reuse_slow_58 ]
  %r251 = load i64, ptr %r243
  %r252 = getelementptr i8, ptr %r250, i64 16
  store i64 %r251, ptr %r252
  store ptr %r250, ptr %r4
  %r253 = load ptr, ptr %r227
  %r254 = call i8 @bs_str_eq(ptr %r253, ptr @.str_181)
  %r255 = icmp ne i8 %r254, 0
  %r256 = alloca i64
  br i1 %r255, label %if_then_60, label %if_else_61
if_then_60:
  %r257 = load ptr, ptr %r4
  %r258 = load ptr, ptr %r236
  %r259 = getelementptr i8, ptr %r258, i64 24
  %r260 = load ptr, ptr %r259
  %r261 = load ptr, ptr %r236
  %r262 = getelementptr i8, ptr %r261, i64 32
  %r263 = load ptr, ptr %r262
  %r264 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r257, ptr %r260, ptr %r263, ptr @.str_19)
  %r265 = alloca ptr
  store ptr %r264, ptr %r265
  %r266 = load ptr, ptr %r265
  %r267 = getelementptr i8, ptr %r266, i64 16
  %r268 = load ptr, ptr %r267
  %r269 = getelementptr i8, ptr %r268, i64 16
  %r270 = load i64, ptr %r269
  %r271 = add i64 %r270, 1
  %r272 = alloca i64
  store i64 %r271, ptr %r272
  %r273 = load ptr, ptr %r265
  %r274 = getelementptr i8, ptr %r273, i64 16
  %r275 = load ptr, ptr %r274
  %r276 = load i64, ptr %r275
  %r277 = icmp eq i64 %r276, 1
  br i1 %r277, label %reuse_fast_63, label %reuse_slow_64
reuse_fast_63:
  br label %reuse_done_65
reuse_slow_64:
  %r278 = call ptr @bs_record_reuse(ptr %r275, i64 20)
  br label %reuse_done_65
reuse_done_65:
  %r279 = phi ptr [ %r275, %reuse_fast_63 ], [ %r278, %reuse_slow_64 ]
  %r280 = load i64, ptr %r272
  %r281 = getelementptr i8, ptr %r279, i64 16
  store i64 %r280, ptr %r281
  %r282 = load i64, ptr %r272
  %r283 = call ptr @bs_int_to_str(i64 %r282)
  %r284 = call ptr @bs_str_concat(ptr @.str_40, ptr %r283)
  %r285 = call ptr @bs_str_concat(ptr %r284, ptr @.str_182)
  %r286 = load ptr, ptr %r265
  %r287 = getelementptr inbounds i8, ptr %r286, i64 24
  %r288 = load ptr, ptr %r287
  %r289 = call ptr @bs_str_concat(ptr %r285, ptr %r288)
  %r290 = call ptr @bs_str_concat(ptr %r289, ptr @.str_183)
  %r291 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r279, ptr %r290)
  store ptr %r291, ptr %r4
  %r292 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r293 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r293)
  %r294 = getelementptr i8, ptr %r292, i64 16
  store ptr %r293, ptr %r294
  %r295 = load i64, ptr %r272
  %r296 = call ptr @bs_int_to_str(i64 %r295)
  %r297 = call ptr @bs_str_concat(ptr @.str_18, ptr %r296)
  call void @bs_inc_rc(ptr %r297)
  %r298 = getelementptr i8, ptr %r292, i64 24
  store ptr %r297, ptr %r298
  call void @bs_inc_rc(ptr @.str_19)
  %r299 = getelementptr i8, ptr %r292, i64 32
  store ptr @.str_19, ptr %r299
  call void @bs_inc_rc(ptr @.str_26)
  %r300 = getelementptr i8, ptr %r292, i64 40
  store ptr @.str_26, ptr %r300
  %r301 = load ptr, ptr %r265
  %r302 = icmp ne ptr %r301, %r292
  br i1 %r302, label %drop_66, label %skip_drop_67
drop_66:
  call void @bs_dec_rc(ptr %r301)
  br label %skip_drop_67
skip_drop_67:
  %r303 = load ptr, ptr %r236
  %r304 = icmp ne ptr %r303, %r292
  br i1 %r304, label %drop_68, label %skip_drop_69
drop_68:
  call void @bs_dec_rc(ptr %r303)
  br label %skip_drop_69
skip_drop_69:
  %r305 = load ptr, ptr %r4
  %r306 = icmp ne ptr %r305, %r292
  br i1 %r306, label %drop_70, label %skip_drop_71
drop_70:
  call void @bs_dec_rc(ptr %r305)
  br label %skip_drop_71
skip_drop_71:
  ret ptr %r292
if_else_61:
  store i64 0, ptr %r256
  br label %if_end_62
if_end_62:
  %r307 = load i64, ptr %r256
  %r308 = load ptr, ptr %r236
  %r309 = getelementptr i8, ptr %r308, i64 32
  %r310 = load ptr, ptr %r309
  %r311 = call i8 @bs_str_eq(ptr %r310, ptr @.str_27)
  %r312 = icmp ne i8 %r311, 0
  %r313 = alloca i64
  br i1 %r312, label %if_then_72, label %if_else_73
if_then_72:
  %r314 = load ptr, ptr %r4
  %r315 = load i64, ptr %r243
  %r316 = call ptr @bs_int_to_str(i64 %r315)
  %r317 = call ptr @bs_str_concat(ptr @.str_40, ptr %r316)
  %r318 = call ptr @bs_str_concat(ptr %r317, ptr @.str_184)
  %r319 = load ptr, ptr %r236
  %r320 = getelementptr inbounds i8, ptr %r319, i64 24
  %r321 = load ptr, ptr %r320
  %r322 = call ptr @bs_str_concat(ptr %r318, ptr %r321)
  %r323 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r314, ptr %r322)
  store ptr %r323, ptr %r4
  %r324 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r325 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r325)
  %r326 = getelementptr i8, ptr %r324, i64 16
  store ptr %r325, ptr %r326
  %r327 = load i64, ptr %r243
  %r328 = call ptr @bs_int_to_str(i64 %r327)
  %r329 = call ptr @bs_str_concat(ptr @.str_18, ptr %r328)
  call void @bs_inc_rc(ptr %r329)
  %r330 = getelementptr i8, ptr %r324, i64 24
  store ptr %r329, ptr %r330
  call void @bs_inc_rc(ptr @.str_27)
  %r331 = getelementptr i8, ptr %r324, i64 32
  store ptr @.str_27, ptr %r331
  call void @bs_inc_rc(ptr @.str_30)
  %r332 = getelementptr i8, ptr %r324, i64 40
  store ptr @.str_30, ptr %r332
  %r333 = load ptr, ptr %r236
  %r334 = icmp ne ptr %r333, %r324
  br i1 %r334, label %drop_75, label %skip_drop_76
drop_75:
  call void @bs_dec_rc(ptr %r333)
  br label %skip_drop_76
skip_drop_76:
  %r335 = load ptr, ptr %r4
  %r336 = icmp ne ptr %r335, %r324
  br i1 %r336, label %drop_77, label %skip_drop_78
drop_77:
  call void @bs_dec_rc(ptr %r335)
  br label %skip_drop_78
skip_drop_78:
  ret ptr %r324
if_else_73:
  store i64 0, ptr %r313
  br label %if_end_74
if_end_74:
  %r337 = load i64, ptr %r313
  %r338 = load ptr, ptr %r4
  %r339 = load i64, ptr %r243
  %r340 = call ptr @bs_int_to_str(i64 %r339)
  %r341 = call ptr @bs_str_concat(ptr @.str_40, ptr %r340)
  %r342 = call ptr @bs_str_concat(ptr %r341, ptr @.str_185)
  %r343 = load ptr, ptr %r236
  %r344 = getelementptr inbounds i8, ptr %r343, i64 24
  %r345 = load ptr, ptr %r344
  %r346 = call ptr @bs_str_concat(ptr %r342, ptr %r345)
  %r347 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r338, ptr %r346)
  store ptr %r347, ptr %r4
  %r348 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r349 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r349)
  %r350 = getelementptr i8, ptr %r348, i64 16
  store ptr %r349, ptr %r350
  %r351 = load i64, ptr %r243
  %r352 = call ptr @bs_int_to_str(i64 %r351)
  %r353 = call ptr @bs_str_concat(ptr @.str_18, ptr %r352)
  call void @bs_inc_rc(ptr %r353)
  %r354 = getelementptr i8, ptr %r348, i64 24
  store ptr %r353, ptr %r354
  call void @bs_inc_rc(ptr @.str_20)
  %r355 = getelementptr i8, ptr %r348, i64 32
  store ptr @.str_20, ptr %r355
  call void @bs_inc_rc(ptr @.str_3)
  %r356 = getelementptr i8, ptr %r348, i64 40
  store ptr @.str_3, ptr %r356
  %r357 = load ptr, ptr %r236
  %r358 = icmp ne ptr %r357, %r348
  br i1 %r358, label %drop_79, label %skip_drop_80
drop_79:
  call void @bs_dec_rc(ptr %r357)
  br label %skip_drop_80
skip_drop_80:
  store ptr %r348, ptr %r6
  br label %match_end_1
m_next_56:
  %r359 = getelementptr i8, ptr %r5, i64 16
  %r360 = load i64, ptr %r359
  %r361 = icmp eq i64 %r360, 17
  br i1 %r361, label %m_hit_81, label %m_next_82
m_hit_81:
  %r362 = getelementptr i8, ptr %r5, i64 24
  %r363 = load i64, ptr %r362
  %r365 = inttoptr i64 %r363 to ptr
  %r364 = alloca ptr
  store ptr %r365, ptr %r364
  %r366 = getelementptr i8, ptr %r5, i64 32
  %r367 = load i64, ptr %r366
  %r369 = inttoptr i64 %r367 to ptr
  %r368 = alloca ptr
  store ptr %r369, ptr %r368
  %r370 = getelementptr i8, ptr %r5, i64 40
  %r371 = load i64, ptr %r370
  %r373 = inttoptr i64 %r371 to ptr
  %r372 = alloca ptr
  store ptr %r373, ptr %r372
  %r374 = alloca i1
  %r375 = load ptr, ptr %r364
  %r376 = call i8 @bs_str_eq(ptr %r375, ptr @.str_186)
  %r377 = icmp ne i8 %r376, 0
  store i1 %r377, ptr %r374
  br i1 %r377, label %sc_end_84, label %sc_rhs_83
sc_rhs_83:
  %r378 = load ptr, ptr %r364
  %r379 = call i8 @bs_str_eq(ptr %r378, ptr @.str_187)
  %r380 = icmp ne i8 %r379, 0
  store i1 %r380, ptr %r374
  br label %sc_end_84
sc_end_84:
  %r381 = load i1, ptr %r374
  %r382 = alloca i64
  br i1 %r381, label %if_then_85, label %if_else_86
if_then_85:
  %r383 = load ptr, ptr %r4
  %r384 = getelementptr i8, ptr %r383, i64 16
  %r385 = load i64, ptr %r384
  %r386 = add i64 %r385, 1
  %r387 = alloca i64
  store i64 %r386, ptr %r387
  %r388 = load i64, ptr %r387
  %r389 = call ptr @bs_int_to_str(i64 %r388)
  %r390 = call ptr @bs_str_concat(ptr @.str_18, ptr %r389)
  %r391 = alloca ptr
  store ptr %r390, ptr %r391
  %r392 = load ptr, ptr %r4
  %r393 = load i64, ptr %r392
  %r394 = icmp eq i64 %r393, 1
  br i1 %r394, label %reuse_fast_88, label %reuse_slow_89
reuse_fast_88:
  br label %reuse_done_90
reuse_slow_89:
  %r395 = call ptr @bs_record_reuse(ptr %r392, i64 20)
  br label %reuse_done_90
reuse_done_90:
  %r396 = phi ptr [ %r392, %reuse_fast_88 ], [ %r395, %reuse_slow_89 ]
  %r397 = load i64, ptr %r387
  %r398 = getelementptr i8, ptr %r396, i64 16
  store i64 %r397, ptr %r398
  %r399 = load ptr, ptr %r391
  %r400 = call ptr @bs_str_concat(ptr @.str_21, ptr %r399)
  %r401 = call ptr @bs_str_concat(ptr %r400, ptr @.str_188)
  %r402 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r396, ptr %r401)
  store ptr %r402, ptr %r4
  %r403 = load ptr, ptr %r4
  %r404 = load ptr, ptr %r368
  %r405 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r403, ptr %r404)
  %r406 = alloca ptr
  store ptr %r405, ptr %r406
  %r407 = load ptr, ptr %r406
  %r408 = getelementptr i8, ptr %r407, i64 16
  %r409 = load ptr, ptr %r408
  %r410 = load ptr, ptr %r406
  %r411 = getelementptr i8, ptr %r410, i64 24
  %r412 = load ptr, ptr %r411
  %r413 = load ptr, ptr %r406
  %r414 = getelementptr i8, ptr %r413, i64 32
  %r415 = load ptr, ptr %r414
  %r416 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r409, ptr %r412, ptr %r415, ptr @.str_19)
  %r417 = alloca ptr
  store ptr %r416, ptr %r417
  %r418 = load ptr, ptr %r417
  %r419 = getelementptr i8, ptr %r418, i64 16
  %r420 = load ptr, ptr %r419
  %r421 = load ptr, ptr %r417
  %r422 = getelementptr inbounds i8, ptr %r421, i64 24
  %r423 = load ptr, ptr %r422
  %r424 = call ptr @bs_str_concat(ptr @.str_189, ptr %r423)
  %r425 = call ptr @bs_str_concat(ptr %r424, ptr @.str_36)
  %r426 = load ptr, ptr %r391
  %r427 = call ptr @bs_str_concat(ptr %r425, ptr %r426)
  %r428 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r420, ptr %r427)
  store ptr %r428, ptr %r4
  %r429 = load ptr, ptr %r4
  %r430 = getelementptr i8, ptr %r429, i64 24
  %r431 = load i64, ptr %r430
  %r432 = add i64 %r431, 1
  %r433 = alloca i64
  store i64 %r432, ptr %r433
  %r434 = load ptr, ptr %r4
  %r435 = getelementptr i8, ptr %r434, i64 24
  %r436 = load i64, ptr %r435
  %r437 = add i64 %r436, 2
  %r438 = alloca i64
  store i64 %r437, ptr %r438
  %r439 = load i64, ptr %r433
  %r440 = call ptr @bs_int_to_str(i64 %r439)
  %r441 = call ptr @bs_str_concat(ptr @.str_190, ptr %r440)
  %r442 = alloca ptr
  store ptr %r441, ptr %r442
  %r443 = load i64, ptr %r438
  %r444 = call ptr @bs_int_to_str(i64 %r443)
  %r445 = call ptr @bs_str_concat(ptr @.str_191, ptr %r444)
  %r446 = alloca ptr
  store ptr %r445, ptr %r446
  %r447 = load ptr, ptr %r4
  %r448 = load i64, ptr %r447
  %r449 = icmp eq i64 %r448, 1
  br i1 %r449, label %reuse_fast_91, label %reuse_slow_92
reuse_fast_91:
  br label %reuse_done_93
reuse_slow_92:
  %r450 = call ptr @bs_record_reuse(ptr %r447, i64 20)
  br label %reuse_done_93
reuse_done_93:
  %r451 = phi ptr [ %r447, %reuse_fast_91 ], [ %r450, %reuse_slow_92 ]
  %r452 = load i64, ptr %r438
  %r453 = getelementptr i8, ptr %r451, i64 24
  store i64 %r452, ptr %r453
  store ptr %r451, ptr %r4
  %r454 = load ptr, ptr %r364
  %r455 = call i8 @bs_str_eq(ptr %r454, ptr @.str_186)
  %r456 = icmp ne i8 %r455, 0
  %r457 = alloca i64
  br i1 %r456, label %if_then_94, label %if_else_95
if_then_94:
  %r458 = load ptr, ptr %r4
  %r459 = load ptr, ptr %r417
  %r460 = getelementptr inbounds i8, ptr %r459, i64 24
  %r461 = load ptr, ptr %r460
  %r462 = call ptr @bs_str_concat(ptr @.str_192, ptr %r461)
  %r463 = call ptr @bs_str_concat(ptr %r462, ptr @.str_172)
  %r464 = load ptr, ptr %r442
  %r465 = call ptr @bs_str_concat(ptr %r463, ptr %r464)
  %r466 = call ptr @bs_str_concat(ptr %r465, ptr @.str_172)
  %r467 = load ptr, ptr %r446
  %r468 = call ptr @bs_str_concat(ptr %r466, ptr %r467)
  %r469 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r458, ptr %r468)
  store ptr %r469, ptr %r4
  store i64 0, ptr %r457
  br label %if_end_96
if_else_95:
  %r470 = load ptr, ptr %r4
  %r471 = load ptr, ptr %r417
  %r472 = getelementptr inbounds i8, ptr %r471, i64 24
  %r473 = load ptr, ptr %r472
  %r474 = call ptr @bs_str_concat(ptr @.str_192, ptr %r473)
  %r475 = call ptr @bs_str_concat(ptr %r474, ptr @.str_172)
  %r476 = load ptr, ptr %r446
  %r477 = call ptr @bs_str_concat(ptr %r475, ptr %r476)
  %r478 = call ptr @bs_str_concat(ptr %r477, ptr @.str_172)
  %r479 = load ptr, ptr %r442
  %r480 = call ptr @bs_str_concat(ptr %r478, ptr %r479)
  %r481 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r470, ptr %r480)
  store ptr %r481, ptr %r4
  store i64 0, ptr %r457
  br label %if_end_96
if_end_96:
  %r482 = load i64, ptr %r457
  %r483 = load ptr, ptr %r4
  %r484 = load ptr, ptr %r442
  %r485 = call ptr @bs_str_concat(ptr %r484, ptr @.str_176)
  %r486 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r483, ptr %r485)
  store ptr %r486, ptr %r4
  %r487 = load ptr, ptr %r4
  %r488 = load ptr, ptr %r372
  %r489 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r487, ptr %r488)
  %r490 = alloca ptr
  store ptr %r489, ptr %r490
  %r491 = load ptr, ptr %r490
  %r492 = getelementptr i8, ptr %r491, i64 16
  %r493 = load ptr, ptr %r492
  %r494 = load ptr, ptr %r490
  %r495 = getelementptr i8, ptr %r494, i64 24
  %r496 = load ptr, ptr %r495
  %r497 = load ptr, ptr %r490
  %r498 = getelementptr i8, ptr %r497, i64 32
  %r499 = load ptr, ptr %r498
  %r500 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r493, ptr %r496, ptr %r499, ptr @.str_19)
  %r501 = alloca ptr
  store ptr %r500, ptr %r501
  %r502 = load ptr, ptr %r501
  %r503 = getelementptr i8, ptr %r502, i64 16
  %r504 = load ptr, ptr %r503
  %r505 = load ptr, ptr %r501
  %r506 = getelementptr inbounds i8, ptr %r505, i64 24
  %r507 = load ptr, ptr %r506
  %r508 = call ptr @bs_str_concat(ptr @.str_189, ptr %r507)
  %r509 = call ptr @bs_str_concat(ptr %r508, ptr @.str_36)
  %r510 = load ptr, ptr %r391
  %r511 = call ptr @bs_str_concat(ptr %r509, ptr %r510)
  %r512 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r504, ptr %r511)
  store ptr %r512, ptr %r4
  %r513 = load ptr, ptr %r4
  %r514 = load ptr, ptr %r446
  %r515 = call ptr @bs_str_concat(ptr @.str_165, ptr %r514)
  %r516 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r513, ptr %r515)
  store ptr %r516, ptr %r4
  %r517 = load ptr, ptr %r4
  %r518 = load ptr, ptr %r446
  %r519 = call ptr @bs_str_concat(ptr %r518, ptr @.str_176)
  %r520 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r517, ptr %r519)
  store ptr %r520, ptr %r4
  %r521 = load ptr, ptr %r4
  %r522 = getelementptr i8, ptr %r521, i64 16
  %r523 = load i64, ptr %r522
  %r524 = add i64 %r523, 1
  %r525 = alloca i64
  store i64 %r524, ptr %r525
  %r526 = load ptr, ptr %r4
  %r527 = load i64, ptr %r526
  %r528 = icmp eq i64 %r527, 1
  br i1 %r528, label %reuse_fast_97, label %reuse_slow_98
reuse_fast_97:
  br label %reuse_done_99
reuse_slow_98:
  %r529 = call ptr @bs_record_reuse(ptr %r526, i64 20)
  br label %reuse_done_99
reuse_done_99:
  %r530 = phi ptr [ %r526, %reuse_fast_97 ], [ %r529, %reuse_slow_98 ]
  %r531 = load i64, ptr %r525
  %r532 = getelementptr i8, ptr %r530, i64 16
  store i64 %r531, ptr %r532
  %r533 = load i64, ptr %r525
  %r534 = call ptr @bs_int_to_str(i64 %r533)
  %r535 = call ptr @bs_str_concat(ptr @.str_40, ptr %r534)
  %r536 = call ptr @bs_str_concat(ptr %r535, ptr @.str_193)
  %r537 = load ptr, ptr %r391
  %r538 = call ptr @bs_str_concat(ptr %r536, ptr %r537)
  %r539 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r530, ptr %r538)
  store ptr %r539, ptr %r4
  %r540 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r541 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r541)
  %r542 = getelementptr i8, ptr %r540, i64 16
  store ptr %r541, ptr %r542
  %r543 = load i64, ptr %r525
  %r544 = call ptr @bs_int_to_str(i64 %r543)
  %r545 = call ptr @bs_str_concat(ptr @.str_18, ptr %r544)
  call void @bs_inc_rc(ptr %r545)
  %r546 = getelementptr i8, ptr %r540, i64 24
  store ptr %r545, ptr %r546
  call void @bs_inc_rc(ptr @.str_19)
  %r547 = getelementptr i8, ptr %r540, i64 32
  store ptr @.str_19, ptr %r547
  call void @bs_inc_rc(ptr @.str_26)
  %r548 = getelementptr i8, ptr %r540, i64 40
  store ptr @.str_26, ptr %r548
  %r549 = load ptr, ptr %r501
  %r550 = icmp ne ptr %r549, %r540
  br i1 %r550, label %drop_100, label %skip_drop_101
drop_100:
  call void @bs_dec_rc(ptr %r549)
  br label %skip_drop_101
skip_drop_101:
  %r551 = load ptr, ptr %r490
  %r552 = icmp ne ptr %r551, %r540
  br i1 %r552, label %drop_102, label %skip_drop_103
drop_102:
  call void @bs_dec_rc(ptr %r551)
  br label %skip_drop_103
skip_drop_103:
  %r553 = load ptr, ptr %r417
  %r554 = icmp ne ptr %r553, %r540
  br i1 %r554, label %drop_104, label %skip_drop_105
drop_104:
  call void @bs_dec_rc(ptr %r553)
  br label %skip_drop_105
skip_drop_105:
  %r555 = load ptr, ptr %r406
  %r556 = icmp ne ptr %r555, %r540
  br i1 %r556, label %drop_106, label %skip_drop_107
drop_106:
  call void @bs_dec_rc(ptr %r555)
  br label %skip_drop_107
skip_drop_107:
  %r557 = load ptr, ptr %r4
  %r558 = icmp ne ptr %r557, %r540
  br i1 %r558, label %drop_108, label %skip_drop_109
drop_108:
  call void @bs_dec_rc(ptr %r557)
  br label %skip_drop_109
skip_drop_109:
  ret ptr %r540
if_else_86:
  store i64 0, ptr %r382
  br label %if_end_87
if_end_87:
  %r559 = load i64, ptr %r382
  %r560 = load ptr, ptr %r4
  %r561 = load ptr, ptr %r368
  %r562 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r560, ptr %r561)
  %r563 = alloca ptr
  store ptr %r562, ptr %r563
  %r564 = load ptr, ptr %r563
  %r565 = getelementptr i8, ptr %r564, i64 16
  %r566 = load ptr, ptr %r565
  %r567 = load ptr, ptr %r372
  %r568 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r566, ptr %r567)
  %r569 = alloca ptr
  store ptr %r568, ptr %r569
  %r570 = load ptr, ptr %r569
  %r571 = getelementptr i8, ptr %r570, i64 16
  %r572 = load ptr, ptr %r571
  call void @bs_inc_rc(ptr %r572)
  store ptr %r572, ptr %r4
  %r573 = alloca i1
  %r574 = load ptr, ptr %r364
  %r575 = call i8 @bs_str_eq(ptr %r574, ptr @.str_194)
  %r576 = icmp ne i8 %r575, 0
  store i1 %r576, ptr %r573
  br i1 %r576, label %sc_rhs_110, label %sc_end_111
sc_rhs_110:
  %r577 = alloca i1
  %r578 = load ptr, ptr %r563
  %r579 = getelementptr i8, ptr %r578, i64 40
  %r580 = load ptr, ptr %r579
  %r581 = call i8 @bs_str_eq(ptr %r580, ptr @.str_6)
  %r582 = icmp ne i8 %r581, 0
  store i1 %r582, ptr %r577
  br i1 %r582, label %sc_end_113, label %sc_rhs_112
sc_rhs_112:
  %r583 = load ptr, ptr %r569
  %r584 = getelementptr i8, ptr %r583, i64 40
  %r585 = load ptr, ptr %r584
  %r586 = call i8 @bs_str_eq(ptr %r585, ptr @.str_6)
  %r587 = icmp ne i8 %r586, 0
  store i1 %r587, ptr %r577
  br label %sc_end_113
sc_end_113:
  %r588 = load i1, ptr %r577
  store i1 %r588, ptr %r573
  br label %sc_end_111
sc_end_111:
  %r589 = load i1, ptr %r573
  %r590 = alloca i64
  br i1 %r589, label %if_then_114, label %if_else_115
if_then_114:
  %r591 = load ptr, ptr %r4
  %r592 = load ptr, ptr %r563
  %r593 = getelementptr i8, ptr %r592, i64 24
  %r594 = load ptr, ptr %r593
  %r595 = load ptr, ptr %r563
  %r596 = getelementptr i8, ptr %r595, i64 32
  %r597 = load ptr, ptr %r596
  %r598 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r591, ptr %r594, ptr %r597, ptr @.str_11)
  %r599 = alloca ptr
  store ptr %r598, ptr %r599
  %r600 = load ptr, ptr %r599
  %r601 = getelementptr i8, ptr %r600, i64 16
  %r602 = load ptr, ptr %r601
  %r603 = load ptr, ptr %r569
  %r604 = getelementptr i8, ptr %r603, i64 24
  %r605 = load ptr, ptr %r604
  %r606 = load ptr, ptr %r569
  %r607 = getelementptr i8, ptr %r606, i64 32
  %r608 = load ptr, ptr %r607
  %r609 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r602, ptr %r605, ptr %r608, ptr @.str_11)
  %r610 = alloca ptr
  store ptr %r609, ptr %r610
  %r611 = load ptr, ptr %r610
  %r612 = getelementptr i8, ptr %r611, i64 16
  %r613 = load ptr, ptr %r612
  %r614 = getelementptr i8, ptr %r613, i64 16
  %r615 = load i64, ptr %r614
  %r616 = add i64 %r615, 1
  %r617 = alloca i64
  store i64 %r616, ptr %r617
  %r618 = load ptr, ptr %r610
  %r619 = getelementptr i8, ptr %r618, i64 16
  %r620 = load ptr, ptr %r619
  %r621 = load i64, ptr %r620
  %r622 = icmp eq i64 %r621, 1
  br i1 %r622, label %reuse_fast_117, label %reuse_slow_118
reuse_fast_117:
  br label %reuse_done_119
reuse_slow_118:
  %r623 = call ptr @bs_record_reuse(ptr %r620, i64 20)
  br label %reuse_done_119
reuse_done_119:
  %r624 = phi ptr [ %r620, %reuse_fast_117 ], [ %r623, %reuse_slow_118 ]
  %r625 = load i64, ptr %r617
  %r626 = getelementptr i8, ptr %r624, i64 16
  store i64 %r625, ptr %r626
  %r627 = load i64, ptr %r617
  %r628 = call ptr @bs_int_to_str(i64 %r627)
  %r629 = call ptr @bs_str_concat(ptr @.str_40, ptr %r628)
  %r630 = call ptr @bs_str_concat(ptr %r629, ptr @.str_35)
  %r631 = load ptr, ptr %r599
  %r632 = getelementptr inbounds i8, ptr %r631, i64 24
  %r633 = load ptr, ptr %r632
  %r634 = call ptr @bs_str_concat(ptr %r630, ptr %r633)
  %r635 = call ptr @bs_str_concat(ptr %r634, ptr @.str_36)
  %r636 = load ptr, ptr %r610
  %r637 = getelementptr inbounds i8, ptr %r636, i64 24
  %r638 = load ptr, ptr %r637
  %r639 = call ptr @bs_str_concat(ptr %r635, ptr %r638)
  %r640 = call ptr @bs_str_concat(ptr %r639, ptr @.str_37)
  %r641 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r624, ptr %r640)
  store ptr %r641, ptr %r4
  %r642 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r643 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r643)
  %r644 = getelementptr i8, ptr %r642, i64 16
  store ptr %r643, ptr %r644
  %r645 = load i64, ptr %r617
  %r646 = call ptr @bs_int_to_str(i64 %r645)
  %r647 = call ptr @bs_str_concat(ptr @.str_18, ptr %r646)
  call void @bs_inc_rc(ptr %r647)
  %r648 = getelementptr i8, ptr %r642, i64 24
  store ptr %r647, ptr %r648
  call void @bs_inc_rc(ptr @.str_11)
  %r649 = getelementptr i8, ptr %r642, i64 32
  store ptr @.str_11, ptr %r649
  call void @bs_inc_rc(ptr @.str_6)
  %r650 = getelementptr i8, ptr %r642, i64 40
  store ptr @.str_6, ptr %r650
  %r651 = load ptr, ptr %r610
  %r652 = icmp ne ptr %r651, %r642
  br i1 %r652, label %drop_120, label %skip_drop_121
drop_120:
  call void @bs_dec_rc(ptr %r651)
  br label %skip_drop_121
skip_drop_121:
  %r653 = load ptr, ptr %r599
  %r654 = icmp ne ptr %r653, %r642
  br i1 %r654, label %drop_122, label %skip_drop_123
drop_122:
  call void @bs_dec_rc(ptr %r653)
  br label %skip_drop_123
skip_drop_123:
  %r655 = load ptr, ptr %r569
  %r656 = icmp ne ptr %r655, %r642
  br i1 %r656, label %drop_124, label %skip_drop_125
drop_124:
  call void @bs_dec_rc(ptr %r655)
  br label %skip_drop_125
skip_drop_125:
  %r657 = load ptr, ptr %r563
  %r658 = icmp ne ptr %r657, %r642
  br i1 %r658, label %drop_126, label %skip_drop_127
drop_126:
  call void @bs_dec_rc(ptr %r657)
  br label %skip_drop_127
skip_drop_127:
  %r659 = load ptr, ptr %r4
  %r660 = icmp ne ptr %r659, %r642
  br i1 %r660, label %drop_128, label %skip_drop_129
drop_128:
  call void @bs_dec_rc(ptr %r659)
  br label %skip_drop_129
skip_drop_129:
  ret ptr %r642
if_else_115:
  store i64 0, ptr %r590
  br label %if_end_116
if_end_116:
  %r661 = load i64, ptr %r590
  %r662 = alloca i1
  %r663 = alloca i1
  %r664 = load ptr, ptr %r364
  %r665 = call i8 @bs_str_eq(ptr %r664, ptr @.str_195)
  %r666 = icmp ne i8 %r665, 0
  store i1 %r666, ptr %r663
  br i1 %r666, label %sc_end_131, label %sc_rhs_130
sc_rhs_130:
  %r667 = load ptr, ptr %r364
  %r668 = call i8 @bs_str_eq(ptr %r667, ptr @.str_196)
  %r669 = icmp ne i8 %r668, 0
  store i1 %r669, ptr %r663
  br label %sc_end_131
sc_end_131:
  %r670 = load i1, ptr %r663
  store i1 %r670, ptr %r662
  br i1 %r670, label %sc_rhs_132, label %sc_end_133
sc_rhs_132:
  %r671 = alloca i1
  %r672 = load ptr, ptr %r563
  %r673 = getelementptr i8, ptr %r672, i64 40
  %r674 = load ptr, ptr %r673
  %r675 = call i8 @bs_str_eq(ptr %r674, ptr @.str_6)
  %r676 = icmp ne i8 %r675, 0
  store i1 %r676, ptr %r671
  br i1 %r676, label %sc_end_135, label %sc_rhs_134
sc_rhs_134:
  %r677 = load ptr, ptr %r569
  %r678 = getelementptr i8, ptr %r677, i64 40
  %r679 = load ptr, ptr %r678
  %r680 = call i8 @bs_str_eq(ptr %r679, ptr @.str_6)
  %r681 = icmp ne i8 %r680, 0
  store i1 %r681, ptr %r671
  br label %sc_end_135
sc_end_135:
  %r682 = load i1, ptr %r671
  store i1 %r682, ptr %r662
  br label %sc_end_133
sc_end_133:
  %r683 = load i1, ptr %r662
  %r684 = alloca i64
  br i1 %r683, label %if_then_136, label %if_else_137
if_then_136:
  %r685 = load ptr, ptr %r4
  %r686 = load ptr, ptr %r563
  %r687 = getelementptr i8, ptr %r686, i64 24
  %r688 = load ptr, ptr %r687
  %r689 = load ptr, ptr %r563
  %r690 = getelementptr i8, ptr %r689, i64 32
  %r691 = load ptr, ptr %r690
  %r692 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r685, ptr %r688, ptr %r691, ptr @.str_11)
  %r693 = alloca ptr
  store ptr %r692, ptr %r693
  %r694 = load ptr, ptr %r693
  %r695 = getelementptr i8, ptr %r694, i64 16
  %r696 = load ptr, ptr %r695
  %r697 = load ptr, ptr %r569
  %r698 = getelementptr i8, ptr %r697, i64 24
  %r699 = load ptr, ptr %r698
  %r700 = load ptr, ptr %r569
  %r701 = getelementptr i8, ptr %r700, i64 32
  %r702 = load ptr, ptr %r701
  %r703 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r696, ptr %r699, ptr %r702, ptr @.str_11)
  %r704 = alloca ptr
  store ptr %r703, ptr %r704
  %r705 = load ptr, ptr %r704
  %r706 = getelementptr i8, ptr %r705, i64 16
  %r707 = load ptr, ptr %r706
  %r708 = getelementptr i8, ptr %r707, i64 16
  %r709 = load i64, ptr %r708
  %r710 = add i64 %r709, 1
  %r711 = alloca i64
  store i64 %r710, ptr %r711
  %r712 = load ptr, ptr %r704
  %r713 = getelementptr i8, ptr %r712, i64 16
  %r714 = load ptr, ptr %r713
  %r715 = getelementptr i8, ptr %r714, i64 16
  %r716 = load i64, ptr %r715
  %r717 = add i64 %r716, 2
  %r718 = alloca i64
  store i64 %r717, ptr %r718
  %r719 = load ptr, ptr %r364
  %r720 = call i8 @bs_str_eq(ptr %r719, ptr @.str_195)
  %r721 = icmp ne i8 %r720, 0
  %r722 = alloca ptr
  br i1 %r721, label %if_then_139, label %if_else_140
if_then_139:
  store ptr @.str_197, ptr %r722
  br label %if_end_141
if_else_140:
  store ptr @.str_198, ptr %r722
  br label %if_end_141
if_end_141:
  %r723 = load ptr, ptr %r722
  %r724 = alloca ptr
  store ptr %r723, ptr %r724
  call void @bs_inc_rc(ptr %r723)
  %r725 = load ptr, ptr %r704
  %r726 = getelementptr i8, ptr %r725, i64 16
  %r727 = load ptr, ptr %r726
  %r728 = load i64, ptr %r727
  %r729 = icmp eq i64 %r728, 1
  br i1 %r729, label %reuse_fast_142, label %reuse_slow_143
reuse_fast_142:
  br label %reuse_done_144
reuse_slow_143:
  %r730 = call ptr @bs_record_reuse(ptr %r727, i64 20)
  br label %reuse_done_144
reuse_done_144:
  %r731 = phi ptr [ %r727, %reuse_fast_142 ], [ %r730, %reuse_slow_143 ]
  %r732 = load i64, ptr %r718
  %r733 = getelementptr i8, ptr %r731, i64 16
  store i64 %r732, ptr %r733
  store ptr %r731, ptr %r4
  %r734 = load ptr, ptr %r4
  %r735 = load i64, ptr %r711
  %r736 = call ptr @bs_int_to_str(i64 %r735)
  %r737 = call ptr @bs_str_concat(ptr @.str_40, ptr %r736)
  %r738 = call ptr @bs_str_concat(ptr %r737, ptr @.str_170)
  %r739 = load ptr, ptr %r693
  %r740 = getelementptr inbounds i8, ptr %r739, i64 24
  %r741 = load ptr, ptr %r740
  %r742 = call ptr @bs_str_concat(ptr %r738, ptr %r741)
  %r743 = call ptr @bs_str_concat(ptr %r742, ptr @.str_36)
  %r744 = load ptr, ptr %r704
  %r745 = getelementptr inbounds i8, ptr %r744, i64 24
  %r746 = load ptr, ptr %r745
  %r747 = call ptr @bs_str_concat(ptr %r743, ptr %r746)
  %r748 = call ptr @bs_str_concat(ptr %r747, ptr @.str_37)
  %r749 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r734, ptr %r748)
  store ptr %r749, ptr %r4
  %r750 = load ptr, ptr %r4
  %r751 = load i64, ptr %r718
  %r752 = call ptr @bs_int_to_str(i64 %r751)
  %r753 = call ptr @bs_str_concat(ptr @.str_40, ptr %r752)
  %r754 = call ptr @bs_str_concat(ptr %r753, ptr @.str_199)
  %r755 = load ptr, ptr %r724
  %r756 = call ptr @bs_str_concat(ptr %r754, ptr %r755)
  %r757 = call ptr @bs_str_concat(ptr %r756, ptr @.str_200)
  %r758 = load i64, ptr %r711
  %r759 = call ptr @bs_int_to_str(i64 %r758)
  %r760 = call ptr @bs_str_concat(ptr %r757, ptr %r759)
  %r761 = call ptr @bs_str_concat(ptr %r760, ptr @.str_25)
  %r762 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r750, ptr %r761)
  store ptr %r762, ptr %r4
  %r763 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r764 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r764)
  %r765 = getelementptr i8, ptr %r763, i64 16
  store ptr %r764, ptr %r765
  %r766 = load i64, ptr %r718
  %r767 = call ptr @bs_int_to_str(i64 %r766)
  %r768 = call ptr @bs_str_concat(ptr @.str_18, ptr %r767)
  call void @bs_inc_rc(ptr %r768)
  %r769 = getelementptr i8, ptr %r763, i64 24
  store ptr %r768, ptr %r769
  call void @bs_inc_rc(ptr @.str_19)
  %r770 = getelementptr i8, ptr %r763, i64 32
  store ptr @.str_19, ptr %r770
  call void @bs_inc_rc(ptr @.str_26)
  %r771 = getelementptr i8, ptr %r763, i64 40
  store ptr @.str_26, ptr %r771
  %r772 = load ptr, ptr %r724
  %r773 = icmp ne ptr %r772, %r763
  br i1 %r773, label %drop_145, label %skip_drop_146
drop_145:
  call void @bs_dec_rc(ptr %r772)
  br label %skip_drop_146
skip_drop_146:
  %r774 = load ptr, ptr %r704
  %r775 = icmp ne ptr %r774, %r763
  br i1 %r775, label %drop_147, label %skip_drop_148
drop_147:
  call void @bs_dec_rc(ptr %r774)
  br label %skip_drop_148
skip_drop_148:
  %r776 = load ptr, ptr %r693
  %r777 = icmp ne ptr %r776, %r763
  br i1 %r777, label %drop_149, label %skip_drop_150
drop_149:
  call void @bs_dec_rc(ptr %r776)
  br label %skip_drop_150
skip_drop_150:
  %r778 = load ptr, ptr %r569
  %r779 = icmp ne ptr %r778, %r763
  br i1 %r779, label %drop_151, label %skip_drop_152
drop_151:
  call void @bs_dec_rc(ptr %r778)
  br label %skip_drop_152
skip_drop_152:
  %r780 = load ptr, ptr %r563
  %r781 = icmp ne ptr %r780, %r763
  br i1 %r781, label %drop_153, label %skip_drop_154
drop_153:
  call void @bs_dec_rc(ptr %r780)
  br label %skip_drop_154
skip_drop_154:
  %r782 = load ptr, ptr %r4
  %r783 = icmp ne ptr %r782, %r763
  br i1 %r783, label %drop_155, label %skip_drop_156
drop_155:
  call void @bs_dec_rc(ptr %r782)
  br label %skip_drop_156
skip_drop_156:
  ret ptr %r763
if_else_137:
  store i64 0, ptr %r684
  br label %if_end_138
if_end_138:
  %r784 = load i64, ptr %r684
  %r785 = load ptr, ptr %r4
  %r786 = load ptr, ptr %r569
  %r787 = getelementptr i8, ptr %r786, i64 24
  %r788 = load ptr, ptr %r787
  %r789 = load ptr, ptr %r569
  %r790 = getelementptr i8, ptr %r789, i64 32
  %r791 = load ptr, ptr %r790
  %r792 = load ptr, ptr %r563
  %r793 = getelementptr i8, ptr %r792, i64 32
  %r794 = load ptr, ptr %r793
  %r795 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r785, ptr %r788, ptr %r791, ptr %r794)
  %r796 = alloca ptr
  store ptr %r795, ptr %r796
  %r797 = load ptr, ptr %r796
  %r798 = getelementptr i8, ptr %r797, i64 16
  %r799 = load ptr, ptr %r798
  %r800 = getelementptr i8, ptr %r799, i64 16
  %r801 = load i64, ptr %r800
  %r802 = add i64 %r801, 1
  %r803 = alloca i64
  store i64 %r802, ptr %r803
  %r804 = load ptr, ptr %r796
  %r805 = getelementptr i8, ptr %r804, i64 16
  %r806 = load ptr, ptr %r805
  %r807 = load i64, ptr %r806
  %r808 = icmp eq i64 %r807, 1
  br i1 %r808, label %reuse_fast_157, label %reuse_slow_158
reuse_fast_157:
  br label %reuse_done_159
reuse_slow_158:
  %r809 = call ptr @bs_record_reuse(ptr %r806, i64 20)
  br label %reuse_done_159
reuse_done_159:
  %r810 = phi ptr [ %r806, %reuse_fast_157 ], [ %r809, %reuse_slow_158 ]
  %r811 = load i64, ptr %r803
  %r812 = getelementptr i8, ptr %r810, i64 16
  store i64 %r811, ptr %r812
  store ptr %r810, ptr %r4
  %r813 = alloca i1
  %r814 = alloca i1
  %r815 = alloca i1
  %r816 = alloca i1
  %r817 = alloca i1
  %r818 = load ptr, ptr %r364
  %r819 = call i8 @bs_str_eq(ptr %r818, ptr @.str_195)
  %r820 = icmp ne i8 %r819, 0
  store i1 %r820, ptr %r817
  br i1 %r820, label %sc_end_161, label %sc_rhs_160
sc_rhs_160:
  %r821 = load ptr, ptr %r364
  %r822 = call i8 @bs_str_eq(ptr %r821, ptr @.str_196)
  %r823 = icmp ne i8 %r822, 0
  store i1 %r823, ptr %r817
  br label %sc_end_161
sc_end_161:
  %r824 = load i1, ptr %r817
  store i1 %r824, ptr %r816
  br i1 %r824, label %sc_end_163, label %sc_rhs_162
sc_rhs_162:
  %r825 = load ptr, ptr %r364
  %r826 = call i8 @bs_str_eq(ptr %r825, ptr @.str_201)
  %r827 = icmp ne i8 %r826, 0
  store i1 %r827, ptr %r816
  br label %sc_end_163
sc_end_163:
  %r828 = load i1, ptr %r816
  store i1 %r828, ptr %r815
  br i1 %r828, label %sc_end_165, label %sc_rhs_164
sc_rhs_164:
  %r829 = load ptr, ptr %r364
  %r830 = call i8 @bs_str_eq(ptr %r829, ptr @.str_202)
  %r831 = icmp ne i8 %r830, 0
  store i1 %r831, ptr %r815
  br label %sc_end_165
sc_end_165:
  %r832 = load i1, ptr %r815
  store i1 %r832, ptr %r814
  br i1 %r832, label %sc_end_167, label %sc_rhs_166
sc_rhs_166:
  %r833 = load ptr, ptr %r364
  %r834 = call i8 @bs_str_eq(ptr %r833, ptr @.str_2)
  %r835 = icmp ne i8 %r834, 0
  store i1 %r835, ptr %r814
  br label %sc_end_167
sc_end_167:
  %r836 = load i1, ptr %r814
  store i1 %r836, ptr %r813
  br i1 %r836, label %sc_end_169, label %sc_rhs_168
sc_rhs_168:
  %r837 = load ptr, ptr %r364
  %r838 = call i8 @bs_str_eq(ptr %r837, ptr @.str_203)
  %r839 = icmp ne i8 %r838, 0
  store i1 %r839, ptr %r813
  br label %sc_end_169
sc_end_169:
  %r840 = load i1, ptr %r813
  %r841 = alloca i1
  store i1 %r840, ptr %r841
  %r842 = load ptr, ptr %r563
  %r843 = getelementptr i8, ptr %r842, i64 32
  %r844 = load ptr, ptr %r843
  %r845 = call i8 @bs_str_eq(ptr %r844, ptr @.str_27)
  %r846 = icmp ne i8 %r845, 0
  %r847 = alloca ptr
  br i1 %r846, label %if_then_170, label %if_else_171
if_then_170:
  %r848 = load ptr, ptr %r364
  %r849 = alloca ptr
  %r850 = call i8 @bs_str_eq(ptr %r848, ptr @.str_194)
  %r851 = icmp ne i8 %r850, 0
  br i1 %r851, label %m_hit_174, label %m_next_175
m_hit_174:
  store ptr @.str_204, ptr %r849
  br label %match_end_173
m_next_175:
  %r852 = call i8 @bs_str_eq(ptr %r848, ptr @.str_205)
  %r853 = icmp ne i8 %r852, 0
  br i1 %r853, label %m_hit_176, label %m_next_177
m_hit_176:
  store ptr @.str_206, ptr %r849
  br label %match_end_173
m_next_177:
  %r854 = call i8 @bs_str_eq(ptr %r848, ptr @.str_207)
  %r855 = icmp ne i8 %r854, 0
  br i1 %r855, label %m_hit_178, label %m_next_179
m_hit_178:
  store ptr @.str_208, ptr %r849
  br label %match_end_173
m_next_179:
  %r856 = call i8 @bs_str_eq(ptr %r848, ptr @.str_209)
  %r857 = icmp ne i8 %r856, 0
  br i1 %r857, label %m_hit_180, label %m_next_181
m_hit_180:
  store ptr @.str_210, ptr %r849
  br label %match_end_173
m_next_181:
  %r858 = call i8 @bs_str_eq(ptr %r848, ptr @.str_195)
  %r859 = icmp ne i8 %r858, 0
  br i1 %r859, label %m_hit_182, label %m_next_183
m_hit_182:
  store ptr @.str_211, ptr %r849
  br label %match_end_173
m_next_183:
  %r860 = call i8 @bs_str_eq(ptr %r848, ptr @.str_196)
  %r861 = icmp ne i8 %r860, 0
  br i1 %r861, label %m_hit_184, label %m_next_185
m_hit_184:
  store ptr @.str_212, ptr %r849
  br label %match_end_173
m_next_185:
  %r862 = call i8 @bs_str_eq(ptr %r848, ptr @.str_201)
  %r863 = icmp ne i8 %r862, 0
  br i1 %r863, label %m_hit_186, label %m_next_187
m_hit_186:
  store ptr @.str_213, ptr %r849
  br label %match_end_173
m_next_187:
  %r864 = call i8 @bs_str_eq(ptr %r848, ptr @.str_202)
  %r865 = icmp ne i8 %r864, 0
  br i1 %r865, label %m_hit_188, label %m_next_189
m_hit_188:
  store ptr @.str_214, ptr %r849
  br label %match_end_173
m_next_189:
  %r866 = call i8 @bs_str_eq(ptr %r848, ptr @.str_2)
  %r867 = icmp ne i8 %r866, 0
  br i1 %r867, label %m_hit_190, label %m_next_191
m_hit_190:
  store ptr @.str_215, ptr %r849
  br label %match_end_173
m_next_191:
  store ptr @.str_216, ptr %r849
  br label %match_end_173
match_end_173:
  %r868 = load ptr, ptr %r849
  store ptr %r868, ptr %r847
  br label %if_end_172
if_else_171:
  %r869 = load ptr, ptr %r364
  %r870 = alloca ptr
  %r871 = call i8 @bs_str_eq(ptr %r869, ptr @.str_194)
  %r872 = icmp ne i8 %r871, 0
  br i1 %r872, label %m_hit_193, label %m_next_194
m_hit_193:
  store ptr @.str_217, ptr %r870
  br label %match_end_192
m_next_194:
  %r873 = call i8 @bs_str_eq(ptr %r869, ptr @.str_205)
  %r874 = icmp ne i8 %r873, 0
  br i1 %r874, label %m_hit_195, label %m_next_196
m_hit_195:
  store ptr @.str_218, ptr %r870
  br label %match_end_192
m_next_196:
  %r875 = call i8 @bs_str_eq(ptr %r869, ptr @.str_207)
  %r876 = icmp ne i8 %r875, 0
  br i1 %r876, label %m_hit_197, label %m_next_198
m_hit_197:
  store ptr @.str_219, ptr %r870
  br label %match_end_192
m_next_198:
  %r877 = call i8 @bs_str_eq(ptr %r869, ptr @.str_209)
  %r878 = icmp ne i8 %r877, 0
  br i1 %r878, label %m_hit_199, label %m_next_200
m_hit_199:
  store ptr @.str_220, ptr %r870
  br label %match_end_192
m_next_200:
  %r879 = call i8 @bs_str_eq(ptr %r869, ptr @.str_221)
  %r880 = icmp ne i8 %r879, 0
  br i1 %r880, label %m_hit_201, label %m_next_202
m_hit_201:
  store ptr @.str_222, ptr %r870
  br label %match_end_192
m_next_202:
  %r881 = call i8 @bs_str_eq(ptr %r869, ptr @.str_223)
  %r882 = icmp ne i8 %r881, 0
  br i1 %r882, label %m_hit_203, label %m_next_204
m_hit_203:
  store ptr @.str_224, ptr %r870
  br label %match_end_192
m_next_204:
  %r883 = call i8 @bs_str_eq(ptr %r869, ptr @.str_225)
  %r884 = icmp ne i8 %r883, 0
  br i1 %r884, label %m_hit_205, label %m_next_206
m_hit_205:
  store ptr @.str_226, ptr %r870
  br label %match_end_192
m_next_206:
  %r885 = call i8 @bs_str_eq(ptr %r869, ptr @.str_227)
  %r886 = icmp ne i8 %r885, 0
  br i1 %r886, label %m_hit_207, label %m_next_208
m_hit_207:
  store ptr @.str_228, ptr %r870
  br label %match_end_192
m_next_208:
  %r887 = call i8 @bs_str_eq(ptr %r869, ptr @.str_229)
  %r888 = icmp ne i8 %r887, 0
  br i1 %r888, label %m_hit_209, label %m_next_210
m_hit_209:
  store ptr @.str_230, ptr %r870
  br label %match_end_192
m_next_210:
  %r889 = call i8 @bs_str_eq(ptr %r869, ptr @.str_231)
  %r890 = icmp ne i8 %r889, 0
  br i1 %r890, label %m_hit_211, label %m_next_212
m_hit_211:
  store ptr @.str_232, ptr %r870
  br label %match_end_192
m_next_212:
  %r891 = call i8 @bs_str_eq(ptr %r869, ptr @.str_195)
  %r892 = icmp ne i8 %r891, 0
  br i1 %r892, label %m_hit_213, label %m_next_214
m_hit_213:
  %r893 = load ptr, ptr %r563
  %r894 = getelementptr inbounds i8, ptr %r893, i64 32
  %r895 = load ptr, ptr %r894
  %r896 = call ptr @bs_str_concat(ptr @.str_233, ptr %r895)
  store ptr %r896, ptr %r870
  br label %match_end_192
m_next_214:
  %r897 = call i8 @bs_str_eq(ptr %r869, ptr @.str_196)
  %r898 = icmp ne i8 %r897, 0
  br i1 %r898, label %m_hit_215, label %m_next_216
m_hit_215:
  %r899 = load ptr, ptr %r563
  %r900 = getelementptr inbounds i8, ptr %r899, i64 32
  %r901 = load ptr, ptr %r900
  %r902 = call ptr @bs_str_concat(ptr @.str_234, ptr %r901)
  store ptr %r902, ptr %r870
  br label %match_end_192
m_next_216:
  %r903 = call i8 @bs_str_eq(ptr %r869, ptr @.str_201)
  %r904 = icmp ne i8 %r903, 0
  br i1 %r904, label %m_hit_217, label %m_next_218
m_hit_217:
  store ptr @.str_235, ptr %r870
  br label %match_end_192
m_next_218:
  %r905 = call i8 @bs_str_eq(ptr %r869, ptr @.str_202)
  %r906 = icmp ne i8 %r905, 0
  br i1 %r906, label %m_hit_219, label %m_next_220
m_hit_219:
  store ptr @.str_236, ptr %r870
  br label %match_end_192
m_next_220:
  %r907 = call i8 @bs_str_eq(ptr %r869, ptr @.str_2)
  %r908 = icmp ne i8 %r907, 0
  br i1 %r908, label %m_hit_221, label %m_next_222
m_hit_221:
  store ptr @.str_237, ptr %r870
  br label %match_end_192
m_next_222:
  store ptr @.str_238, ptr %r870
  br label %match_end_192
match_end_192:
  %r909 = load ptr, ptr %r870
  store ptr %r909, ptr %r847
  br label %if_end_172
if_end_172:
  %r910 = load ptr, ptr %r847
  %r911 = alloca ptr
  store ptr %r910, ptr %r911
  call void @bs_inc_rc(ptr %r910)
  %r912 = load ptr, ptr %r4
  %r913 = load i64, ptr %r803
  %r914 = call ptr @bs_int_to_str(i64 %r913)
  %r915 = call ptr @bs_str_concat(ptr @.str_40, ptr %r914)
  %r916 = call ptr @bs_str_concat(ptr %r915, ptr @.str_239)
  %r917 = load ptr, ptr %r911
  %r918 = call ptr @bs_str_concat(ptr %r916, ptr %r917)
  %r919 = call ptr @bs_str_concat(ptr %r918, ptr @.str_160)
  %r920 = load ptr, ptr %r563
  %r921 = getelementptr inbounds i8, ptr %r920, i64 24
  %r922 = load ptr, ptr %r921
  %r923 = call ptr @bs_str_concat(ptr %r919, ptr %r922)
  %r924 = call ptr @bs_str_concat(ptr %r923, ptr @.str_161)
  %r925 = load ptr, ptr %r796
  %r926 = getelementptr inbounds i8, ptr %r925, i64 24
  %r927 = load ptr, ptr %r926
  %r928 = call ptr @bs_str_concat(ptr %r924, ptr %r927)
  %r929 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r912, ptr %r928)
  store ptr %r929, ptr %r4
  %r930 = load i1, ptr %r841
  %r931 = alloca ptr
  br i1 %r930, label %if_then_223, label %if_else_224
if_then_223:
  store ptr @.str_19, ptr %r931
  br label %if_end_225
if_else_224:
  %r932 = load ptr, ptr %r563
  %r933 = getelementptr i8, ptr %r932, i64 32
  %r934 = load ptr, ptr %r933
  store ptr %r934, ptr %r931
  br label %if_end_225
if_end_225:
  %r935 = load ptr, ptr %r931
  %r936 = alloca ptr
  store ptr %r935, ptr %r936
  call void @bs_inc_rc(ptr %r935)
  %r937 = load i1, ptr %r841
  %r938 = alloca ptr
  br i1 %r937, label %if_then_226, label %if_else_227
if_then_226:
  store ptr @.str_26, ptr %r938
  br label %if_end_228
if_else_227:
  %r939 = load ptr, ptr %r563
  %r940 = getelementptr i8, ptr %r939, i64 40
  %r941 = load ptr, ptr %r940
  store ptr %r941, ptr %r938
  br label %if_end_228
if_end_228:
  %r942 = load ptr, ptr %r938
  %r943 = alloca ptr
  store ptr %r942, ptr %r943
  call void @bs_inc_rc(ptr %r942)
  %r944 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r945 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r945)
  %r946 = getelementptr i8, ptr %r944, i64 16
  store ptr %r945, ptr %r946
  %r947 = load i64, ptr %r803
  %r948 = call ptr @bs_int_to_str(i64 %r947)
  %r949 = call ptr @bs_str_concat(ptr @.str_18, ptr %r948)
  call void @bs_inc_rc(ptr %r949)
  %r950 = getelementptr i8, ptr %r944, i64 24
  store ptr %r949, ptr %r950
  %r951 = load ptr, ptr %r936
  call void @bs_inc_rc(ptr %r951)
  %r952 = getelementptr i8, ptr %r944, i64 32
  store ptr %r951, ptr %r952
  %r953 = load ptr, ptr %r943
  call void @bs_inc_rc(ptr %r953)
  %r954 = getelementptr i8, ptr %r944, i64 40
  store ptr %r953, ptr %r954
  %r955 = load ptr, ptr %r943
  %r956 = icmp ne ptr %r955, %r944
  br i1 %r956, label %drop_229, label %skip_drop_230
drop_229:
  call void @bs_dec_rc(ptr %r955)
  br label %skip_drop_230
skip_drop_230:
  %r957 = load ptr, ptr %r936
  %r958 = icmp ne ptr %r957, %r944
  br i1 %r958, label %drop_231, label %skip_drop_232
drop_231:
  call void @bs_dec_rc(ptr %r957)
  br label %skip_drop_232
skip_drop_232:
  %r959 = load ptr, ptr %r911
  %r960 = icmp ne ptr %r959, %r944
  br i1 %r960, label %drop_233, label %skip_drop_234
drop_233:
  call void @bs_dec_rc(ptr %r959)
  br label %skip_drop_234
skip_drop_234:
  %r961 = load ptr, ptr %r796
  %r962 = icmp ne ptr %r961, %r944
  br i1 %r962, label %drop_235, label %skip_drop_236
drop_235:
  call void @bs_dec_rc(ptr %r961)
  br label %skip_drop_236
skip_drop_236:
  %r963 = load ptr, ptr %r569
  %r964 = icmp ne ptr %r963, %r944
  br i1 %r964, label %drop_237, label %skip_drop_238
drop_237:
  call void @bs_dec_rc(ptr %r963)
  br label %skip_drop_238
skip_drop_238:
  %r965 = load ptr, ptr %r563
  %r966 = icmp ne ptr %r965, %r944
  br i1 %r966, label %drop_239, label %skip_drop_240
drop_239:
  call void @bs_dec_rc(ptr %r965)
  br label %skip_drop_240
skip_drop_240:
  store ptr %r944, ptr %r6
  br label %match_end_1
m_next_82:
  %r967 = getelementptr i8, ptr %r5, i64 16
  %r968 = load i64, ptr %r967
  %r969 = icmp eq i64 %r968, 19
  br i1 %r969, label %m_hit_241, label %m_next_242
m_hit_241:
  %r970 = getelementptr i8, ptr %r5, i64 24
  %r971 = load i64, ptr %r970
  %r973 = inttoptr i64 %r971 to ptr
  %r972 = alloca ptr
  store ptr %r973, ptr %r972
  %r974 = getelementptr i8, ptr %r5, i64 32
  %r975 = load i64, ptr %r974
  %r977 = inttoptr i64 %r975 to ptr
  %r976 = alloca ptr
  store ptr %r977, ptr %r976
  %r978 = load ptr, ptr %r972
  %r979 = alloca i64
  %r980 = getelementptr i8, ptr %r978, i64 16
  %r981 = load i64, ptr %r980
  %r982 = icmp eq i64 %r981, 15
  br i1 %r982, label %m_hit_244, label %m_next_245
m_hit_244:
  %r983 = getelementptr i8, ptr %r978, i64 24
  %r984 = load i64, ptr %r983
  %r986 = inttoptr i64 %r984 to ptr
  %r985 = alloca ptr
  store ptr %r986, ptr %r985
  %r987 = load ptr, ptr %r985
  %r988 = call ptr @bs_str_concat(ptr %r987, ptr @.str_38)
  %r989 = load ptr, ptr %r976
  %r990 = call ptr @bs_str_concat(ptr %r988, ptr %r989)
  %r991 = alloca ptr
  store ptr %r990, ptr %r991
  %r992 = load ptr, ptr %r4
  %r993 = getelementptr i8, ptr %r992, i64 136
  %r994 = load ptr, ptr %r993
  %r995 = load ptr, ptr %r991
  %r996 = call i8 @bs_map_has(ptr %r994, ptr %r995)
  %r997 = icmp ne i8 %r996, 0
  %r998 = alloca i64
  br i1 %r997, label %if_then_246, label %if_else_247
if_then_246:
  %r999 = load ptr, ptr %r4
  %r1000 = getelementptr i8, ptr %r999, i64 136
  %r1001 = load ptr, ptr %r1000
  %r1002 = load ptr, ptr %r991
  %r1003 = call ptr @bs_map_get(ptr %r1001, ptr %r1002)
  %r1007 = alloca i64
  %r1004 = getelementptr i8, ptr %r1003, i64 16
  %r1005 = load i64, ptr %r1004
  %r1006 = icmp eq i64 %r1005, 0
  br i1 %r1006, label %coal_fb_249, label %coal_ok_250
coal_fb_249:
  store i64 0, ptr %r1007
  br label %coal_end_251
coal_ok_250:
  %r1008 = getelementptr i8, ptr %r1003, i64 24
  %r1009 = load i64, ptr %r1008
  store i64 %r1009, ptr %r1007
  br label %coal_end_251
coal_end_251:
  %r1010 = load i64, ptr %r1007
  %r1011 = alloca i64
  store i64 %r1010, ptr %r1011
  %r1012 = load ptr, ptr %r4
  %r1013 = load i64, ptr %r1011
  %r1014 = call ptr @bs_list_alloc(i64 0)
  %r1015 = load ptr, ptr %r985
  %r1016 = call ptr @bs_fn_core_llvm_ir_bs_emit_alloc_enum(ptr %r1012, i64 %r1013, ptr %r1014, ptr %r1015)
  %r1017 = load ptr, ptr %r4
  %r1018 = icmp ne ptr %r1017, %r1016
  br i1 %r1018, label %drop_252, label %skip_drop_253
drop_252:
  call void @bs_dec_rc(ptr %r1017)
  br label %skip_drop_253
skip_drop_253:
  ret ptr %r1016
if_else_247:
  store i64 0, ptr %r998
  br label %if_end_248
if_end_248:
  %r1019 = load i64, ptr %r998
  store i64 %r1019, ptr %r979
  br label %match_end_243
m_next_245:
  store i64 0, ptr %r979
  br label %match_end_243
match_end_243:
  %r1020 = load i64, ptr %r979
  %r1021 = load ptr, ptr %r4
  %r1022 = load ptr, ptr %r972
  %r1023 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1021, ptr %r1022)
  %r1024 = alloca ptr
  store ptr %r1023, ptr %r1024
  %r1025 = load ptr, ptr %r1024
  %r1026 = getelementptr i8, ptr %r1025, i64 16
  %r1027 = load ptr, ptr %r1026
  %r1028 = load ptr, ptr %r1024
  %r1029 = getelementptr i8, ptr %r1028, i64 24
  %r1030 = load ptr, ptr %r1029
  %r1031 = load ptr, ptr %r1024
  %r1032 = getelementptr i8, ptr %r1031, i64 32
  %r1033 = load ptr, ptr %r1032
  %r1034 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1027, ptr %r1030, ptr %r1033, ptr @.str_11)
  %r1035 = alloca ptr
  store ptr %r1034, ptr %r1035
  %r1036 = load ptr, ptr %r1035
  %r1037 = getelementptr i8, ptr %r1036, i64 16
  %r1038 = load ptr, ptr %r1037
  %r1039 = getelementptr i8, ptr %r1038, i64 120
  %r1040 = load ptr, ptr %r1039
  %r1041 = load ptr, ptr %r1024
  %r1042 = getelementptr i8, ptr %r1041, i64 40
  %r1043 = load ptr, ptr %r1042
  %r1044 = call ptr @bs_fn_core_llvm_ir_bs_find_type_def(ptr %r1040, ptr %r1043)
  %r1045 = alloca ptr
  store ptr %r1044, ptr %r1045
  %r1046 = load ptr, ptr %r1045
  %r1047 = load ptr, ptr %r976
  %r1048 = call i64 @bs_fn_core_llvm_ir_bs_find_field_idx(ptr %r1046, ptr %r1047)
  %r1049 = alloca i64
  store i64 %r1048, ptr %r1049
  %r1050 = load ptr, ptr %r1045
  %r1051 = load ptr, ptr %r976
  %r1052 = call ptr @bs_fn_core_llvm_ir_bs_find_field_ty(ptr %r1050, ptr %r1051)
  %r1053 = alloca ptr
  store ptr %r1052, ptr %r1053
  %r1054 = load ptr, ptr %r1053
  %r1055 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r1054)
  %r1056 = alloca ptr
  store ptr %r1055, ptr %r1056
  %r1057 = load i64, ptr %r1049
  %r1058 = mul i64 %r1057, 8
  %r1059 = add i64 16, %r1058
  %r1060 = alloca i64
  store i64 %r1059, ptr %r1060
  %r1061 = load ptr, ptr %r1035
  %r1062 = getelementptr i8, ptr %r1061, i64 16
  %r1063 = load ptr, ptr %r1062
  %r1064 = getelementptr i8, ptr %r1063, i64 16
  %r1065 = load i64, ptr %r1064
  %r1066 = add i64 %r1065, 1
  %r1067 = alloca i64
  store i64 %r1066, ptr %r1067
  %r1068 = load ptr, ptr %r1035
  %r1069 = getelementptr i8, ptr %r1068, i64 16
  %r1070 = load ptr, ptr %r1069
  %r1071 = getelementptr i8, ptr %r1070, i64 16
  %r1072 = load i64, ptr %r1071
  %r1073 = add i64 %r1072, 2
  %r1074 = alloca i64
  store i64 %r1073, ptr %r1074
  %r1075 = load ptr, ptr %r1035
  %r1076 = getelementptr i8, ptr %r1075, i64 16
  %r1077 = load ptr, ptr %r1076
  %r1078 = load i64, ptr %r1077
  %r1079 = icmp eq i64 %r1078, 1
  br i1 %r1079, label %reuse_fast_254, label %reuse_slow_255
reuse_fast_254:
  br label %reuse_done_256
reuse_slow_255:
  %r1080 = call ptr @bs_record_reuse(ptr %r1077, i64 20)
  br label %reuse_done_256
reuse_done_256:
  %r1081 = phi ptr [ %r1077, %reuse_fast_254 ], [ %r1080, %reuse_slow_255 ]
  %r1082 = load i64, ptr %r1074
  %r1083 = getelementptr i8, ptr %r1081, i64 16
  store i64 %r1082, ptr %r1083
  store ptr %r1081, ptr %r4
  %r1084 = load ptr, ptr %r4
  %r1085 = load i64, ptr %r1067
  %r1086 = call ptr @bs_int_to_str(i64 %r1085)
  %r1087 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1086)
  %r1088 = call ptr @bs_str_concat(ptr %r1087, ptr @.str_41)
  %r1089 = load ptr, ptr %r1035
  %r1090 = getelementptr inbounds i8, ptr %r1089, i64 24
  %r1091 = load ptr, ptr %r1090
  %r1092 = call ptr @bs_str_concat(ptr %r1088, ptr %r1091)
  %r1093 = call ptr @bs_str_concat(ptr %r1092, ptr @.str_42)
  %r1094 = load i64, ptr %r1060
  %r1095 = call ptr @bs_int_to_str(i64 %r1094)
  %r1096 = call ptr @bs_str_concat(ptr %r1093, ptr %r1095)
  %r1097 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1084, ptr %r1096)
  store ptr %r1097, ptr %r4
  %r1098 = load ptr, ptr %r4
  %r1099 = load i64, ptr %r1074
  %r1100 = call ptr @bs_int_to_str(i64 %r1099)
  %r1101 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1100)
  %r1102 = call ptr @bs_str_concat(ptr %r1101, ptr @.str_39)
  %r1103 = load ptr, ptr %r1056
  %r1104 = call ptr @bs_str_concat(ptr %r1102, ptr %r1103)
  %r1105 = call ptr @bs_str_concat(ptr %r1104, ptr @.str_43)
  %r1106 = load i64, ptr %r1067
  %r1107 = call ptr @bs_int_to_str(i64 %r1106)
  %r1108 = call ptr @bs_str_concat(ptr %r1105, ptr %r1107)
  %r1109 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1098, ptr %r1108)
  store ptr %r1109, ptr %r4
  %r1110 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1111 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1111)
  %r1112 = getelementptr i8, ptr %r1110, i64 16
  store ptr %r1111, ptr %r1112
  %r1113 = load i64, ptr %r1074
  %r1114 = call ptr @bs_int_to_str(i64 %r1113)
  %r1115 = call ptr @bs_str_concat(ptr @.str_18, ptr %r1114)
  call void @bs_inc_rc(ptr %r1115)
  %r1116 = getelementptr i8, ptr %r1110, i64 24
  store ptr %r1115, ptr %r1116
  %r1117 = load ptr, ptr %r1056
  call void @bs_inc_rc(ptr %r1117)
  %r1118 = getelementptr i8, ptr %r1110, i64 32
  store ptr %r1117, ptr %r1118
  %r1119 = load ptr, ptr %r1053
  call void @bs_inc_rc(ptr %r1119)
  %r1120 = getelementptr i8, ptr %r1110, i64 40
  store ptr %r1119, ptr %r1120
  %r1121 = load ptr, ptr %r1056
  %r1122 = icmp ne ptr %r1121, %r1110
  br i1 %r1122, label %drop_257, label %skip_drop_258
drop_257:
  call void @bs_dec_rc(ptr %r1121)
  br label %skip_drop_258
skip_drop_258:
  %r1123 = load ptr, ptr %r1053
  %r1124 = icmp ne ptr %r1123, %r1110
  br i1 %r1124, label %drop_259, label %skip_drop_260
drop_259:
  call void @bs_dec_rc(ptr %r1123)
  br label %skip_drop_260
skip_drop_260:
  %r1125 = load ptr, ptr %r1045
  %r1126 = icmp ne ptr %r1125, %r1110
  br i1 %r1126, label %drop_261, label %skip_drop_262
drop_261:
  call void @bs_dec_rc(ptr %r1125)
  br label %skip_drop_262
skip_drop_262:
  %r1127 = load ptr, ptr %r1035
  %r1128 = icmp ne ptr %r1127, %r1110
  br i1 %r1128, label %drop_263, label %skip_drop_264
drop_263:
  call void @bs_dec_rc(ptr %r1127)
  br label %skip_drop_264
skip_drop_264:
  %r1129 = load ptr, ptr %r1024
  %r1130 = icmp ne ptr %r1129, %r1110
  br i1 %r1130, label %drop_265, label %skip_drop_266
drop_265:
  call void @bs_dec_rc(ptr %r1129)
  br label %skip_drop_266
skip_drop_266:
  store ptr %r1110, ptr %r6
  br label %match_end_1
m_next_242:
  %r1131 = getelementptr i8, ptr %r5, i64 16
  %r1132 = load i64, ptr %r1131
  %r1133 = icmp eq i64 %r1132, 21
  br i1 %r1133, label %m_hit_267, label %m_next_268
m_hit_267:
  %r1134 = getelementptr i8, ptr %r5, i64 24
  %r1135 = load i64, ptr %r1134
  %r1137 = inttoptr i64 %r1135 to ptr
  %r1136 = alloca ptr
  store ptr %r1137, ptr %r1136
  %r1138 = load ptr, ptr %r1136
  %r1139 = getelementptr i8, ptr %r1138, i64 12
  %r1140 = load i32, ptr %r1139
  %r1141 = zext i32 %r1140 to i64
  %r1142 = alloca i64
  store i64 %r1141, ptr %r1142
  %r1143 = load ptr, ptr %r4
  %r1144 = getelementptr i8, ptr %r1143, i64 16
  %r1145 = load i64, ptr %r1144
  %r1146 = add i64 %r1145, 1
  %r1147 = alloca i64
  store i64 %r1146, ptr %r1147
  %r1148 = load i64, ptr %r1147
  %r1149 = call ptr @bs_int_to_str(i64 %r1148)
  %r1150 = call ptr @bs_str_concat(ptr @.str_18, ptr %r1149)
  %r1151 = alloca ptr
  store ptr %r1150, ptr %r1151
  %r1152 = load ptr, ptr %r4
  %r1153 = load i64, ptr %r1152
  %r1154 = icmp eq i64 %r1153, 1
  br i1 %r1154, label %reuse_fast_269, label %reuse_slow_270
reuse_fast_269:
  br label %reuse_done_271
reuse_slow_270:
  %r1155 = call ptr @bs_record_reuse(ptr %r1152, i64 20)
  br label %reuse_done_271
reuse_done_271:
  %r1156 = phi ptr [ %r1152, %reuse_fast_269 ], [ %r1155, %reuse_slow_270 ]
  %r1157 = load i64, ptr %r1147
  %r1158 = getelementptr i8, ptr %r1156, i64 16
  store i64 %r1157, ptr %r1158
  %r1159 = load ptr, ptr %r1151
  %r1160 = call ptr @bs_str_concat(ptr @.str_21, ptr %r1159)
  %r1161 = call ptr @bs_str_concat(ptr %r1160, ptr @.str_240)
  %r1162 = load i64, ptr %r1142
  %r1163 = call ptr @bs_int_to_str(i64 %r1162)
  %r1164 = call ptr @bs_str_concat(ptr %r1161, ptr %r1163)
  %r1165 = call ptr @bs_str_concat(ptr %r1164, ptr @.str_37)
  %r1166 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1156, ptr %r1165)
  store ptr %r1166, ptr %r4
  %r1167 = alloca ptr
  store ptr @.str_3, ptr %r1167
  %r1168 = load i64, ptr %r1142
  %r1169 = icmp sgt i64 %r1168, 0
  %r1170 = alloca i64
  br i1 %r1169, label %if_then_272, label %if_else_273
if_then_272:
  %r1171 = load ptr, ptr %r4
  %r1172 = getelementptr i8, ptr %r1171, i64 16
  %r1173 = load i64, ptr %r1172
  %r1174 = add i64 %r1173, 1
  %r1175 = alloca i64
  store i64 %r1174, ptr %r1175
  %r1176 = load ptr, ptr %r4
  %r1177 = getelementptr i8, ptr %r1176, i64 16
  %r1178 = load i64, ptr %r1177
  %r1179 = add i64 %r1178, 2
  %r1180 = alloca i64
  store i64 %r1179, ptr %r1180
  %r1181 = load i64, ptr %r1180
  %r1182 = call ptr @bs_int_to_str(i64 %r1181)
  %r1183 = call ptr @bs_str_concat(ptr @.str_18, ptr %r1182)
  %r1184 = alloca ptr
  store ptr %r1183, ptr %r1184
  %r1185 = load ptr, ptr %r4
  %r1186 = load i64, ptr %r1185
  %r1187 = icmp eq i64 %r1186, 1
  br i1 %r1187, label %reuse_fast_275, label %reuse_slow_276
reuse_fast_275:
  br label %reuse_done_277
reuse_slow_276:
  %r1188 = call ptr @bs_record_reuse(ptr %r1185, i64 20)
  br label %reuse_done_277
reuse_done_277:
  %r1189 = phi ptr [ %r1185, %reuse_fast_275 ], [ %r1188, %reuse_slow_276 ]
  %r1190 = load i64, ptr %r1180
  %r1191 = getelementptr i8, ptr %r1189, i64 16
  store i64 %r1190, ptr %r1191
  store ptr %r1189, ptr %r4
  %r1192 = load ptr, ptr %r4
  %r1193 = load i64, ptr %r1175
  %r1194 = call ptr @bs_int_to_str(i64 %r1193)
  %r1195 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1194)
  %r1196 = call ptr @bs_str_concat(ptr %r1195, ptr @.str_41)
  %r1197 = load ptr, ptr %r1151
  %r1198 = call ptr @bs_str_concat(ptr %r1196, ptr %r1197)
  %r1199 = call ptr @bs_str_concat(ptr %r1198, ptr @.str_241)
  %r1200 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1192, ptr %r1199)
  store ptr %r1200, ptr %r4
  %r1201 = load ptr, ptr %r4
  %r1202 = load ptr, ptr %r1184
  %r1203 = call ptr @bs_str_concat(ptr @.str_21, ptr %r1202)
  %r1204 = call ptr @bs_str_concat(ptr %r1203, ptr @.str_242)
  %r1205 = load i64, ptr %r1175
  %r1206 = call ptr @bs_int_to_str(i64 %r1205)
  %r1207 = call ptr @bs_str_concat(ptr %r1204, ptr %r1206)
  %r1208 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1201, ptr %r1207)
  store ptr %r1208, ptr %r4
  %r1209 = alloca i64
  store i64 0, ptr %r1209
  br label %while_cond_278
while_cond_278:
  %r1210 = load i64, ptr %r1209
  %r1211 = load i64, ptr %r1142
  %r1212 = icmp slt i64 %r1210, %r1211
  br i1 %r1212, label %while_body_279, label %while_end_280
while_body_279:
  %r1213 = load ptr, ptr %r4
  %r1214 = load ptr, ptr %r1136
  %r1215 = load i64, ptr %r1209
  %r1216 = getelementptr inbounds i8, ptr %r1214, i64 24
  %r1217 = load ptr, ptr %r1216
  %r1218 = getelementptr inbounds i64, ptr %r1217, i64 %r1215
  %r1219 = load i64, ptr %r1218
  %r1220 = inttoptr i64 %r1219 to ptr
  %r1221 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1213, ptr %r1220)
  %r1222 = alloca ptr
  store ptr %r1221, ptr %r1222
  %r1223 = load ptr, ptr %r1222
  %r1224 = getelementptr i8, ptr %r1223, i64 16
  %r1225 = load ptr, ptr %r1224
  call void @bs_inc_rc(ptr %r1225)
  store ptr %r1225, ptr %r4
  %r1226 = load i64, ptr %r1209
  %r1227 = icmp eq i64 %r1226, 0
  %r1228 = alloca i64
  br i1 %r1227, label %if_then_281, label %if_else_282
if_then_281:
  %r1229 = load ptr, ptr %r1222
  %r1230 = getelementptr i8, ptr %r1229, i64 40
  %r1231 = load ptr, ptr %r1230
  call void @bs_inc_rc(ptr %r1231)
  store ptr %r1231, ptr %r1167
  store i64 0, ptr %r1228
  br label %if_end_283
if_else_282:
  store i64 0, ptr %r1228
  br label %if_end_283
if_end_283:
  %r1232 = load i64, ptr %r1228
  %r1233 = load ptr, ptr %r1222
  %r1234 = getelementptr i8, ptr %r1233, i64 32
  %r1235 = load ptr, ptr %r1234
  %r1236 = call i8 @bs_str_eq(ptr %r1235, ptr @.str_11)
  %r1237 = icmp ne i8 %r1236, 0
  %r1238 = alloca i64
  br i1 %r1237, label %if_then_284, label %if_else_285
if_then_284:
  %r1239 = load ptr, ptr %r4
  %r1240 = load ptr, ptr %r1222
  %r1241 = getelementptr inbounds i8, ptr %r1240, i64 24
  %r1242 = load ptr, ptr %r1241
  %r1243 = call ptr @bs_str_concat(ptr @.str_51, ptr %r1242)
  %r1244 = call ptr @bs_str_concat(ptr %r1243, ptr @.str_37)
  %r1245 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1239, ptr %r1244)
  store ptr %r1245, ptr %r4
  store i64 0, ptr %r1238
  br label %if_end_286
if_else_285:
  store i64 0, ptr %r1238
  br label %if_end_286
if_end_286:
  %r1246 = load i64, ptr %r1238
  %r1247 = load ptr, ptr %r4
  %r1248 = load ptr, ptr %r1222
  %r1249 = getelementptr i8, ptr %r1248, i64 24
  %r1250 = load ptr, ptr %r1249
  %r1251 = load ptr, ptr %r1222
  %r1252 = getelementptr i8, ptr %r1251, i64 32
  %r1253 = load ptr, ptr %r1252
  %r1254 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1247, ptr %r1250, ptr %r1253, ptr @.str_20)
  %r1255 = alloca ptr
  store ptr %r1254, ptr %r1255
  %r1256 = load ptr, ptr %r1255
  %r1257 = getelementptr i8, ptr %r1256, i64 16
  %r1258 = load ptr, ptr %r1257
  %r1259 = getelementptr i8, ptr %r1258, i64 16
  %r1260 = load i64, ptr %r1259
  %r1261 = add i64 %r1260, 1
  %r1262 = alloca i64
  store i64 %r1261, ptr %r1262
  %r1263 = load ptr, ptr %r1255
  %r1264 = getelementptr i8, ptr %r1263, i64 16
  %r1265 = load ptr, ptr %r1264
  %r1266 = load i64, ptr %r1265
  %r1267 = icmp eq i64 %r1266, 1
  br i1 %r1267, label %reuse_fast_287, label %reuse_slow_288
reuse_fast_287:
  br label %reuse_done_289
reuse_slow_288:
  %r1268 = call ptr @bs_record_reuse(ptr %r1265, i64 20)
  br label %reuse_done_289
reuse_done_289:
  %r1269 = phi ptr [ %r1265, %reuse_fast_287 ], [ %r1268, %reuse_slow_288 ]
  %r1270 = load i64, ptr %r1262
  %r1271 = getelementptr i8, ptr %r1269, i64 16
  store i64 %r1270, ptr %r1271
  %r1272 = load i64, ptr %r1262
  %r1273 = call ptr @bs_int_to_str(i64 %r1272)
  %r1274 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1273)
  %r1275 = call ptr @bs_str_concat(ptr %r1274, ptr @.str_243)
  %r1276 = load ptr, ptr %r1184
  %r1277 = call ptr @bs_str_concat(ptr %r1275, ptr %r1276)
  %r1278 = call ptr @bs_str_concat(ptr %r1277, ptr @.str_42)
  %r1279 = load i64, ptr %r1209
  %r1280 = call ptr @bs_int_to_str(i64 %r1279)
  %r1281 = call ptr @bs_str_concat(ptr %r1278, ptr %r1280)
  %r1282 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1269, ptr %r1281)
  store ptr %r1282, ptr %r4
  %r1283 = load ptr, ptr %r4
  %r1284 = load ptr, ptr %r1255
  %r1285 = getelementptr inbounds i8, ptr %r1284, i64 24
  %r1286 = load ptr, ptr %r1285
  %r1287 = call ptr @bs_str_concat(ptr @.str_50, ptr %r1286)
  %r1288 = call ptr @bs_str_concat(ptr %r1287, ptr @.str_43)
  %r1289 = load i64, ptr %r1262
  %r1290 = call ptr @bs_int_to_str(i64 %r1289)
  %r1291 = call ptr @bs_str_concat(ptr %r1288, ptr %r1290)
  %r1292 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1283, ptr %r1291)
  store ptr %r1292, ptr %r4
  %r1293 = load i64, ptr %r1209
  %r1294 = add i64 %r1293, 1
  store i64 %r1294, ptr %r1209
  %r1295 = load ptr, ptr %r1255
  call void @bs_dec_rc(ptr %r1295)
  %r1296 = load ptr, ptr %r1222
  call void @bs_dec_rc(ptr %r1296)
  br label %while_cond_278
while_end_280:
  store i64 0, ptr %r1170
  br label %if_end_274
if_else_273:
  store i64 0, ptr %r1170
  br label %if_end_274
if_end_274:
  %r1297 = load i64, ptr %r1170
  %r1298 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1299 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1299)
  %r1300 = getelementptr i8, ptr %r1298, i64 16
  store ptr %r1299, ptr %r1300
  %r1301 = load ptr, ptr %r1151
  call void @bs_inc_rc(ptr %r1301)
  %r1302 = getelementptr i8, ptr %r1298, i64 24
  store ptr %r1301, ptr %r1302
  call void @bs_inc_rc(ptr @.str_11)
  %r1303 = getelementptr i8, ptr %r1298, i64 32
  store ptr @.str_11, ptr %r1303
  %r1304 = load ptr, ptr %r1167
  %r1305 = call ptr @bs_str_concat(ptr @.str_1, ptr %r1304)
  %r1306 = call ptr @bs_str_concat(ptr %r1305, ptr @.str_2)
  call void @bs_inc_rc(ptr %r1306)
  %r1307 = getelementptr i8, ptr %r1298, i64 40
  store ptr %r1306, ptr %r1307
  store ptr %r1298, ptr %r6
  br label %match_end_1
m_next_268:
  %r1308 = getelementptr i8, ptr %r5, i64 16
  %r1309 = load i64, ptr %r1308
  %r1310 = icmp eq i64 %r1309, 20
  br i1 %r1310, label %m_hit_290, label %m_next_291
m_hit_290:
  %r1311 = getelementptr i8, ptr %r5, i64 24
  %r1312 = load i64, ptr %r1311
  %r1314 = inttoptr i64 %r1312 to ptr
  %r1313 = alloca ptr
  store ptr %r1314, ptr %r1313
  %r1315 = getelementptr i8, ptr %r5, i64 32
  %r1316 = load i64, ptr %r1315
  %r1318 = inttoptr i64 %r1316 to ptr
  %r1317 = alloca ptr
  store ptr %r1318, ptr %r1317
  %r1319 = load ptr, ptr %r4
  %r1320 = load ptr, ptr %r1313
  %r1321 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1319, ptr %r1320)
  %r1322 = alloca ptr
  store ptr %r1321, ptr %r1322
  %r1323 = load ptr, ptr %r1322
  %r1324 = getelementptr i8, ptr %r1323, i64 16
  %r1325 = load ptr, ptr %r1324
  %r1326 = load ptr, ptr %r1322
  %r1327 = getelementptr i8, ptr %r1326, i64 24
  %r1328 = load ptr, ptr %r1327
  %r1329 = load ptr, ptr %r1322
  %r1330 = getelementptr i8, ptr %r1329, i64 32
  %r1331 = load ptr, ptr %r1330
  %r1332 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1325, ptr %r1328, ptr %r1331, ptr @.str_11)
  %r1333 = alloca ptr
  store ptr %r1332, ptr %r1333
  %r1334 = load ptr, ptr %r1333
  %r1335 = getelementptr i8, ptr %r1334, i64 16
  %r1336 = load ptr, ptr %r1335
  %r1337 = load ptr, ptr %r1317
  %r1338 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1336, ptr %r1337)
  %r1339 = alloca ptr
  store ptr %r1338, ptr %r1339
  %r1340 = load ptr, ptr %r1339
  %r1341 = getelementptr i8, ptr %r1340, i64 16
  %r1342 = load ptr, ptr %r1341
  %r1343 = load ptr, ptr %r1339
  %r1344 = getelementptr i8, ptr %r1343, i64 24
  %r1345 = load ptr, ptr %r1344
  %r1346 = load ptr, ptr %r1339
  %r1347 = getelementptr i8, ptr %r1346, i64 32
  %r1348 = load ptr, ptr %r1347
  %r1349 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1342, ptr %r1345, ptr %r1348, ptr @.str_20)
  %r1350 = alloca ptr
  store ptr %r1349, ptr %r1350
  %r1351 = load ptr, ptr %r1322
  %r1352 = getelementptr i8, ptr %r1351, i64 40
  %r1353 = load ptr, ptr %r1352
  %r1354 = call ptr @bs_fn_core_llvm_ir_bs_list_elem_ty(ptr %r1353)
  %r1355 = alloca ptr
  store ptr %r1354, ptr %r1355
  %r1356 = load ptr, ptr %r1355
  %r1357 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r1356)
  %r1358 = alloca ptr
  store ptr %r1357, ptr %r1358
  %r1359 = load ptr, ptr %r1350
  %r1360 = getelementptr i8, ptr %r1359, i64 16
  %r1361 = load ptr, ptr %r1360
  %r1362 = getelementptr i8, ptr %r1361, i64 16
  %r1363 = load i64, ptr %r1362
  %r1364 = add i64 %r1363, 1
  %r1365 = alloca i64
  store i64 %r1364, ptr %r1365
  %r1366 = load ptr, ptr %r1350
  %r1367 = getelementptr i8, ptr %r1366, i64 16
  %r1368 = load ptr, ptr %r1367
  %r1369 = getelementptr i8, ptr %r1368, i64 16
  %r1370 = load i64, ptr %r1369
  %r1371 = add i64 %r1370, 2
  %r1372 = alloca i64
  store i64 %r1371, ptr %r1372
  %r1373 = load ptr, ptr %r1350
  %r1374 = getelementptr i8, ptr %r1373, i64 16
  %r1375 = load ptr, ptr %r1374
  %r1376 = getelementptr i8, ptr %r1375, i64 16
  %r1377 = load i64, ptr %r1376
  %r1378 = add i64 %r1377, 3
  %r1379 = alloca i64
  store i64 %r1378, ptr %r1379
  %r1380 = load ptr, ptr %r1350
  %r1381 = getelementptr i8, ptr %r1380, i64 16
  %r1382 = load ptr, ptr %r1381
  %r1383 = getelementptr i8, ptr %r1382, i64 16
  %r1384 = load i64, ptr %r1383
  %r1385 = add i64 %r1384, 4
  %r1386 = alloca i64
  store i64 %r1385, ptr %r1386
  %r1387 = load ptr, ptr %r1350
  %r1388 = getelementptr i8, ptr %r1387, i64 16
  %r1389 = load ptr, ptr %r1388
  %r1390 = load i64, ptr %r1389
  %r1391 = icmp eq i64 %r1390, 1
  br i1 %r1391, label %reuse_fast_292, label %reuse_slow_293
reuse_fast_292:
  br label %reuse_done_294
reuse_slow_293:
  %r1392 = call ptr @bs_record_reuse(ptr %r1389, i64 20)
  br label %reuse_done_294
reuse_done_294:
  %r1393 = phi ptr [ %r1389, %reuse_fast_292 ], [ %r1392, %reuse_slow_293 ]
  %r1394 = load i64, ptr %r1386
  %r1395 = getelementptr i8, ptr %r1393, i64 16
  store i64 %r1394, ptr %r1395
  store ptr %r1393, ptr %r4
  %r1396 = load ptr, ptr %r4
  %r1397 = load i64, ptr %r1365
  %r1398 = call ptr @bs_int_to_str(i64 %r1397)
  %r1399 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1398)
  %r1400 = call ptr @bs_str_concat(ptr %r1399, ptr @.str_41)
  %r1401 = load ptr, ptr %r1333
  %r1402 = getelementptr inbounds i8, ptr %r1401, i64 24
  %r1403 = load ptr, ptr %r1402
  %r1404 = call ptr @bs_str_concat(ptr %r1400, ptr %r1403)
  %r1405 = call ptr @bs_str_concat(ptr %r1404, ptr @.str_241)
  %r1406 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1396, ptr %r1405)
  store ptr %r1406, ptr %r4
  %r1407 = load ptr, ptr %r4
  %r1408 = load i64, ptr %r1372
  %r1409 = call ptr @bs_int_to_str(i64 %r1408)
  %r1410 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1409)
  %r1411 = call ptr @bs_str_concat(ptr %r1410, ptr @.str_242)
  %r1412 = load i64, ptr %r1365
  %r1413 = call ptr @bs_int_to_str(i64 %r1412)
  %r1414 = call ptr @bs_str_concat(ptr %r1411, ptr %r1413)
  %r1415 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1407, ptr %r1414)
  store ptr %r1415, ptr %r4
  %r1416 = load ptr, ptr %r4
  %r1417 = load i64, ptr %r1379
  %r1418 = call ptr @bs_int_to_str(i64 %r1417)
  %r1419 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1418)
  %r1420 = call ptr @bs_str_concat(ptr %r1419, ptr @.str_244)
  %r1421 = load i64, ptr %r1372
  %r1422 = call ptr @bs_int_to_str(i64 %r1421)
  %r1423 = call ptr @bs_str_concat(ptr %r1420, ptr %r1422)
  %r1424 = call ptr @bs_str_concat(ptr %r1423, ptr @.str_42)
  %r1425 = load ptr, ptr %r1350
  %r1426 = getelementptr inbounds i8, ptr %r1425, i64 24
  %r1427 = load ptr, ptr %r1426
  %r1428 = call ptr @bs_str_concat(ptr %r1424, ptr %r1427)
  %r1429 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1416, ptr %r1428)
  store ptr %r1429, ptr %r4
  %r1430 = load ptr, ptr %r4
  %r1431 = load i64, ptr %r1386
  %r1432 = call ptr @bs_int_to_str(i64 %r1431)
  %r1433 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1432)
  %r1434 = call ptr @bs_str_concat(ptr %r1433, ptr @.str_174)
  %r1435 = load i64, ptr %r1379
  %r1436 = call ptr @bs_int_to_str(i64 %r1435)
  %r1437 = call ptr @bs_str_concat(ptr %r1434, ptr %r1436)
  %r1438 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1430, ptr %r1437)
  store ptr %r1438, ptr %r4
  %r1439 = load ptr, ptr %r4
  %r1440 = load i64, ptr %r1386
  %r1441 = call ptr @bs_int_to_str(i64 %r1440)
  %r1442 = call ptr @bs_str_concat(ptr @.str_18, ptr %r1441)
  %r1443 = load ptr, ptr %r1358
  %r1444 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1439, ptr %r1442, ptr @.str_20, ptr %r1443)
  %r1445 = alloca ptr
  store ptr %r1444, ptr %r1445
  %r1446 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1447 = load ptr, ptr %r1445
  %r1448 = getelementptr i8, ptr %r1447, i64 16
  %r1449 = load ptr, ptr %r1448
  call void @bs_inc_rc(ptr %r1449)
  %r1450 = getelementptr i8, ptr %r1446, i64 16
  store ptr %r1449, ptr %r1450
  %r1451 = load ptr, ptr %r1445
  %r1452 = getelementptr i8, ptr %r1451, i64 24
  %r1453 = load ptr, ptr %r1452
  call void @bs_inc_rc(ptr %r1453)
  %r1454 = getelementptr i8, ptr %r1446, i64 24
  store ptr %r1453, ptr %r1454
  %r1455 = load ptr, ptr %r1358
  call void @bs_inc_rc(ptr %r1455)
  %r1456 = getelementptr i8, ptr %r1446, i64 32
  store ptr %r1455, ptr %r1456
  %r1457 = load ptr, ptr %r1355
  call void @bs_inc_rc(ptr %r1457)
  %r1458 = getelementptr i8, ptr %r1446, i64 40
  store ptr %r1457, ptr %r1458
  %r1459 = load ptr, ptr %r1445
  %r1460 = icmp ne ptr %r1459, %r1446
  br i1 %r1460, label %drop_295, label %skip_drop_296
drop_295:
  call void @bs_dec_rc(ptr %r1459)
  br label %skip_drop_296
skip_drop_296:
  %r1461 = load ptr, ptr %r1358
  %r1462 = icmp ne ptr %r1461, %r1446
  br i1 %r1462, label %drop_297, label %skip_drop_298
drop_297:
  call void @bs_dec_rc(ptr %r1461)
  br label %skip_drop_298
skip_drop_298:
  %r1463 = load ptr, ptr %r1355
  %r1464 = icmp ne ptr %r1463, %r1446
  br i1 %r1464, label %drop_299, label %skip_drop_300
drop_299:
  call void @bs_dec_rc(ptr %r1463)
  br label %skip_drop_300
skip_drop_300:
  %r1465 = load ptr, ptr %r1350
  %r1466 = icmp ne ptr %r1465, %r1446
  br i1 %r1466, label %drop_301, label %skip_drop_302
drop_301:
  call void @bs_dec_rc(ptr %r1465)
  br label %skip_drop_302
skip_drop_302:
  %r1467 = load ptr, ptr %r1339
  %r1468 = icmp ne ptr %r1467, %r1446
  br i1 %r1468, label %drop_303, label %skip_drop_304
drop_303:
  call void @bs_dec_rc(ptr %r1467)
  br label %skip_drop_304
skip_drop_304:
  %r1469 = load ptr, ptr %r1333
  %r1470 = icmp ne ptr %r1469, %r1446
  br i1 %r1470, label %drop_305, label %skip_drop_306
drop_305:
  call void @bs_dec_rc(ptr %r1469)
  br label %skip_drop_306
skip_drop_306:
  %r1471 = load ptr, ptr %r1322
  %r1472 = icmp ne ptr %r1471, %r1446
  br i1 %r1472, label %drop_307, label %skip_drop_308
drop_307:
  call void @bs_dec_rc(ptr %r1471)
  br label %skip_drop_308
skip_drop_308:
  store ptr %r1446, ptr %r6
  br label %match_end_1
m_next_291:
  %r1473 = getelementptr i8, ptr %r5, i64 16
  %r1474 = load i64, ptr %r1473
  %r1475 = icmp eq i64 %r1474, 22
  br i1 %r1475, label %m_hit_309, label %m_next_310
m_hit_309:
  %r1476 = getelementptr i8, ptr %r5, i64 24
  %r1477 = load i64, ptr %r1476
  %r1479 = inttoptr i64 %r1477 to ptr
  %r1478 = alloca ptr
  store ptr %r1479, ptr %r1478
  %r1480 = getelementptr i8, ptr %r5, i64 32
  %r1481 = load i64, ptr %r1480
  %r1483 = inttoptr i64 %r1481 to ptr
  %r1482 = alloca ptr
  store ptr %r1483, ptr %r1482
  %r1484 = getelementptr i8, ptr %r5, i64 40
  %r1485 = load i64, ptr %r1484
  %r1487 = inttoptr i64 %r1485 to ptr
  %r1486 = alloca ptr
  store ptr %r1487, ptr %r1486
  %r1488 = load ptr, ptr %r4
  %r1489 = getelementptr i8, ptr %r1488, i64 120
  %r1490 = load ptr, ptr %r1489
  %r1491 = load ptr, ptr %r1478
  %r1492 = call ptr @bs_fn_core_llvm_ir_bs_find_type_def(ptr %r1490, ptr %r1491)
  %r1493 = alloca ptr
  store ptr %r1492, ptr %r1493
  %r1494 = load ptr, ptr %r1493
  %r1495 = getelementptr i8, ptr %r1494, i64 12
  %r1496 = load i32, ptr %r1495
  %r1497 = zext i32 %r1496 to i64
  %r1498 = alloca i64
  store i64 %r1497, ptr %r1498
  %r1499 = load i64, ptr %r1498
  %r1500 = icmp sgt i64 %r1499, 0
  %r1501 = alloca i64
  br i1 %r1500, label %if_then_311, label %if_else_312
if_then_311:
  %r1502 = load i64, ptr %r1498
  %r1503 = mul i64 %r1502, 8
  store i64 %r1503, ptr %r1501
  br label %if_end_313
if_else_312:
  store i64 8, ptr %r1501
  br label %if_end_313
if_end_313:
  %r1504 = load i64, ptr %r1501
  %r1505 = alloca i64
  store i64 %r1504, ptr %r1505
  %r1506 = load ptr, ptr %r4
  %r1507 = getelementptr i8, ptr %r1506, i64 16
  %r1508 = load i64, ptr %r1507
  %r1509 = add i64 %r1508, 1
  %r1510 = alloca i64
  store i64 %r1509, ptr %r1510
  %r1511 = load i64, ptr %r1510
  %r1512 = call ptr @bs_int_to_str(i64 %r1511)
  %r1513 = call ptr @bs_str_concat(ptr @.str_18, ptr %r1512)
  %r1514 = alloca ptr
  store ptr %r1513, ptr %r1514
  %r1515 = load ptr, ptr %r4
  %r1516 = load i64, ptr %r1515
  %r1517 = icmp eq i64 %r1516, 1
  br i1 %r1517, label %reuse_fast_314, label %reuse_slow_315
reuse_fast_314:
  br label %reuse_done_316
reuse_slow_315:
  %r1518 = call ptr @bs_record_reuse(ptr %r1515, i64 20)
  br label %reuse_done_316
reuse_done_316:
  %r1519 = phi ptr [ %r1515, %reuse_fast_314 ], [ %r1518, %reuse_slow_315 ]
  %r1520 = load i64, ptr %r1510
  %r1521 = getelementptr i8, ptr %r1519, i64 16
  store i64 %r1520, ptr %r1521
  %r1522 = load ptr, ptr %r1514
  %r1523 = call ptr @bs_str_concat(ptr @.str_21, ptr %r1522)
  %r1524 = call ptr @bs_str_concat(ptr %r1523, ptr @.str_245)
  %r1525 = load i64, ptr %r1498
  %r1526 = call ptr @bs_int_to_str(i64 %r1525)
  %r1527 = call ptr @bs_str_concat(ptr %r1524, ptr %r1526)
  %r1528 = call ptr @bs_str_concat(ptr %r1527, ptr @.str_42)
  %r1529 = load i64, ptr %r1505
  %r1530 = call ptr @bs_int_to_str(i64 %r1529)
  %r1531 = call ptr @bs_str_concat(ptr %r1528, ptr %r1530)
  %r1532 = call ptr @bs_str_concat(ptr %r1531, ptr @.str_37)
  %r1533 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1519, ptr %r1532)
  store ptr %r1533, ptr %r4
  %r1534 = alloca i64
  store i64 0, ptr %r1534
  br label %while_cond_317
while_cond_317:
  %r1535 = load i64, ptr %r1534
  %r1536 = load ptr, ptr %r1482
  %r1537 = getelementptr i8, ptr %r1536, i64 12
  %r1538 = load i32, ptr %r1537
  %r1539 = zext i32 %r1538 to i64
  %r1540 = icmp slt i64 %r1535, %r1539
  br i1 %r1540, label %while_body_318, label %while_end_319
while_body_318:
  %r1541 = load ptr, ptr %r1482
  %r1542 = load i64, ptr %r1534
  %r1543 = getelementptr inbounds i8, ptr %r1541, i64 24
  %r1544 = load ptr, ptr %r1543
  %r1545 = getelementptr inbounds i64, ptr %r1544, i64 %r1542
  %r1546 = load i64, ptr %r1545
  %r1547 = inttoptr i64 %r1546 to ptr
  %r1548 = alloca ptr
  store ptr %r1547, ptr %r1548
  call void @bs_inc_rc(ptr %r1547)
  %r1549 = load ptr, ptr %r1493
  %r1550 = load ptr, ptr %r1548
  %r1551 = call i64 @bs_fn_core_llvm_ir_bs_find_field_idx(ptr %r1549, ptr %r1550)
  %r1552 = alloca i64
  store i64 %r1551, ptr %r1552
  %r1553 = load ptr, ptr %r1493
  %r1554 = load ptr, ptr %r1548
  %r1555 = call ptr @bs_fn_core_llvm_ir_bs_find_field_ty(ptr %r1553, ptr %r1554)
  %r1556 = alloca ptr
  store ptr %r1555, ptr %r1556
  %r1557 = load ptr, ptr %r1556
  %r1558 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r1557)
  %r1559 = alloca ptr
  store ptr %r1558, ptr %r1559
  %r1560 = load ptr, ptr %r4
  %r1561 = load ptr, ptr %r1486
  %r1562 = load i64, ptr %r1534
  %r1563 = getelementptr inbounds i8, ptr %r1561, i64 24
  %r1564 = load ptr, ptr %r1563
  %r1565 = getelementptr inbounds i64, ptr %r1564, i64 %r1562
  %r1566 = load i64, ptr %r1565
  %r1567 = inttoptr i64 %r1566 to ptr
  %r1568 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1560, ptr %r1567)
  %r1569 = alloca ptr
  store ptr %r1568, ptr %r1569
  %r1570 = load ptr, ptr %r1569
  %r1571 = getelementptr i8, ptr %r1570, i64 16
  %r1572 = load ptr, ptr %r1571
  %r1573 = load ptr, ptr %r1569
  %r1574 = getelementptr i8, ptr %r1573, i64 24
  %r1575 = load ptr, ptr %r1574
  %r1576 = load ptr, ptr %r1569
  %r1577 = getelementptr i8, ptr %r1576, i64 32
  %r1578 = load ptr, ptr %r1577
  %r1579 = load ptr, ptr %r1559
  %r1580 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1572, ptr %r1575, ptr %r1578, ptr %r1579)
  %r1581 = alloca ptr
  store ptr %r1580, ptr %r1581
  %r1582 = load ptr, ptr %r1581
  %r1583 = getelementptr i8, ptr %r1582, i64 16
  %r1584 = load ptr, ptr %r1583
  call void @bs_inc_rc(ptr %r1584)
  store ptr %r1584, ptr %r4
  %r1585 = load ptr, ptr %r1559
  %r1586 = call i8 @bs_str_eq(ptr %r1585, ptr @.str_11)
  %r1587 = icmp ne i8 %r1586, 0
  %r1588 = alloca i64
  br i1 %r1587, label %if_then_320, label %if_else_321
if_then_320:
  %r1589 = load ptr, ptr %r4
  %r1590 = load ptr, ptr %r1581
  %r1591 = getelementptr inbounds i8, ptr %r1590, i64 24
  %r1592 = load ptr, ptr %r1591
  %r1593 = call ptr @bs_str_concat(ptr @.str_51, ptr %r1592)
  %r1594 = call ptr @bs_str_concat(ptr %r1593, ptr @.str_37)
  %r1595 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1589, ptr %r1594)
  store ptr %r1595, ptr %r4
  store i64 0, ptr %r1588
  br label %if_end_322
if_else_321:
  store i64 0, ptr %r1588
  br label %if_end_322
if_end_322:
  %r1596 = load i64, ptr %r1588
  %r1597 = load i64, ptr %r1552
  %r1598 = mul i64 %r1597, 8
  %r1599 = add i64 16, %r1598
  %r1600 = alloca i64
  store i64 %r1599, ptr %r1600
  %r1601 = load ptr, ptr %r4
  %r1602 = getelementptr i8, ptr %r1601, i64 16
  %r1603 = load i64, ptr %r1602
  %r1604 = add i64 %r1603, 1
  %r1605 = alloca i64
  store i64 %r1604, ptr %r1605
  %r1606 = load ptr, ptr %r4
  %r1607 = load i64, ptr %r1606
  %r1608 = icmp eq i64 %r1607, 1
  br i1 %r1608, label %reuse_fast_323, label %reuse_slow_324
reuse_fast_323:
  br label %reuse_done_325
reuse_slow_324:
  %r1609 = call ptr @bs_record_reuse(ptr %r1606, i64 20)
  br label %reuse_done_325
reuse_done_325:
  %r1610 = phi ptr [ %r1606, %reuse_fast_323 ], [ %r1609, %reuse_slow_324 ]
  %r1611 = load i64, ptr %r1605
  %r1612 = getelementptr i8, ptr %r1610, i64 16
  store i64 %r1611, ptr %r1612
  %r1613 = load i64, ptr %r1605
  %r1614 = call ptr @bs_int_to_str(i64 %r1613)
  %r1615 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1614)
  %r1616 = call ptr @bs_str_concat(ptr %r1615, ptr @.str_41)
  %r1617 = load ptr, ptr %r1514
  %r1618 = call ptr @bs_str_concat(ptr %r1616, ptr %r1617)
  %r1619 = call ptr @bs_str_concat(ptr %r1618, ptr @.str_42)
  %r1620 = load i64, ptr %r1600
  %r1621 = call ptr @bs_int_to_str(i64 %r1620)
  %r1622 = call ptr @bs_str_concat(ptr %r1619, ptr %r1621)
  %r1623 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1610, ptr %r1622)
  store ptr %r1623, ptr %r4
  %r1624 = load ptr, ptr %r4
  %r1625 = load ptr, ptr %r1559
  %r1626 = call ptr @bs_str_concat(ptr @.str_178, ptr %r1625)
  %r1627 = call ptr @bs_str_concat(ptr %r1626, ptr @.str_160)
  %r1628 = load ptr, ptr %r1581
  %r1629 = getelementptr inbounds i8, ptr %r1628, i64 24
  %r1630 = load ptr, ptr %r1629
  %r1631 = call ptr @bs_str_concat(ptr %r1627, ptr %r1630)
  %r1632 = call ptr @bs_str_concat(ptr %r1631, ptr @.str_43)
  %r1633 = load i64, ptr %r1605
  %r1634 = call ptr @bs_int_to_str(i64 %r1633)
  %r1635 = call ptr @bs_str_concat(ptr %r1632, ptr %r1634)
  %r1636 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1624, ptr %r1635)
  store ptr %r1636, ptr %r4
  %r1637 = load i64, ptr %r1534
  %r1638 = add i64 %r1637, 1
  store i64 %r1638, ptr %r1534
  %r1639 = load ptr, ptr %r1581
  call void @bs_dec_rc(ptr %r1639)
  %r1640 = load ptr, ptr %r1569
  call void @bs_dec_rc(ptr %r1640)
  %r1641 = load ptr, ptr %r1559
  call void @bs_dec_rc(ptr %r1641)
  %r1642 = load ptr, ptr %r1556
  call void @bs_dec_rc(ptr %r1642)
  %r1643 = load ptr, ptr %r1548
  call void @bs_dec_rc(ptr %r1643)
  br label %while_cond_317
while_end_319:
  %r1644 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1645 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1645)
  %r1646 = getelementptr i8, ptr %r1644, i64 16
  store ptr %r1645, ptr %r1646
  %r1647 = load ptr, ptr %r1514
  call void @bs_inc_rc(ptr %r1647)
  %r1648 = getelementptr i8, ptr %r1644, i64 24
  store ptr %r1647, ptr %r1648
  call void @bs_inc_rc(ptr @.str_11)
  %r1649 = getelementptr i8, ptr %r1644, i64 32
  store ptr @.str_11, ptr %r1649
  %r1650 = load ptr, ptr %r1478
  call void @bs_inc_rc(ptr %r1650)
  %r1651 = getelementptr i8, ptr %r1644, i64 40
  store ptr %r1650, ptr %r1651
  %r1652 = load ptr, ptr %r1493
  %r1653 = icmp ne ptr %r1652, %r1644
  br i1 %r1653, label %drop_326, label %skip_drop_327
drop_326:
  call void @bs_dec_rc(ptr %r1652)
  br label %skip_drop_327
skip_drop_327:
  store ptr %r1644, ptr %r6
  br label %match_end_1
m_next_310:
  %r1654 = getelementptr i8, ptr %r5, i64 16
  %r1655 = load i64, ptr %r1654
  %r1656 = icmp eq i64 %r1655, 23
  br i1 %r1656, label %m_hit_328, label %m_next_329
m_hit_328:
  %r1657 = getelementptr i8, ptr %r5, i64 24
  %r1658 = load i64, ptr %r1657
  %r1660 = inttoptr i64 %r1658 to ptr
  %r1659 = alloca ptr
  store ptr %r1660, ptr %r1659
  %r1661 = getelementptr i8, ptr %r5, i64 32
  %r1662 = load i64, ptr %r1661
  %r1664 = inttoptr i64 %r1662 to ptr
  %r1663 = alloca ptr
  store ptr %r1664, ptr %r1663
  %r1665 = getelementptr i8, ptr %r5, i64 40
  %r1666 = load i64, ptr %r1665
  %r1668 = inttoptr i64 %r1666 to ptr
  %r1667 = alloca ptr
  store ptr %r1668, ptr %r1667
  %r1669 = load ptr, ptr %r4
  %r1670 = load ptr, ptr %r1659
  %r1671 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1669, ptr %r1670)
  %r1672 = alloca ptr
  store ptr %r1671, ptr %r1672
  %r1673 = load ptr, ptr %r1672
  %r1674 = getelementptr i8, ptr %r1673, i64 16
  %r1675 = load ptr, ptr %r1674
  %r1676 = load ptr, ptr %r1672
  %r1677 = getelementptr i8, ptr %r1676, i64 24
  %r1678 = load ptr, ptr %r1677
  %r1679 = load ptr, ptr %r1672
  %r1680 = getelementptr i8, ptr %r1679, i64 32
  %r1681 = load ptr, ptr %r1680
  %r1682 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1675, ptr %r1678, ptr %r1681, ptr @.str_11)
  %r1683 = alloca ptr
  store ptr %r1682, ptr %r1683
  %r1684 = load ptr, ptr %r1683
  %r1685 = getelementptr i8, ptr %r1684, i64 16
  %r1686 = load ptr, ptr %r1685
  %r1687 = getelementptr i8, ptr %r1686, i64 120
  %r1688 = load ptr, ptr %r1687
  %r1689 = load ptr, ptr %r1672
  %r1690 = getelementptr i8, ptr %r1689, i64 40
  %r1691 = load ptr, ptr %r1690
  %r1692 = call ptr @bs_fn_core_llvm_ir_bs_find_type_def(ptr %r1688, ptr %r1691)
  %r1693 = alloca ptr
  store ptr %r1692, ptr %r1693
  %r1694 = load ptr, ptr %r1693
  %r1695 = getelementptr i8, ptr %r1694, i64 12
  %r1696 = load i32, ptr %r1695
  %r1697 = zext i32 %r1696 to i64
  %r1698 = alloca i64
  store i64 %r1697, ptr %r1698
  %r1699 = load ptr, ptr %r1683
  %r1700 = getelementptr i8, ptr %r1699, i64 16
  %r1701 = load ptr, ptr %r1700
  %r1702 = getelementptr i8, ptr %r1701, i64 16
  %r1703 = load i64, ptr %r1702
  %r1704 = add i64 %r1703, 1
  %r1705 = alloca i64
  store i64 %r1704, ptr %r1705
  %r1706 = load i64, ptr %r1705
  %r1707 = call ptr @bs_int_to_str(i64 %r1706)
  %r1708 = call ptr @bs_str_concat(ptr @.str_18, ptr %r1707)
  %r1709 = alloca ptr
  store ptr %r1708, ptr %r1709
  %r1710 = load ptr, ptr %r1683
  %r1711 = getelementptr i8, ptr %r1710, i64 16
  %r1712 = load ptr, ptr %r1711
  %r1713 = load i64, ptr %r1712
  %r1714 = icmp eq i64 %r1713, 1
  br i1 %r1714, label %reuse_fast_330, label %reuse_slow_331
reuse_fast_330:
  br label %reuse_done_332
reuse_slow_331:
  %r1715 = call ptr @bs_record_reuse(ptr %r1712, i64 20)
  br label %reuse_done_332
reuse_done_332:
  %r1716 = phi ptr [ %r1712, %reuse_fast_330 ], [ %r1715, %reuse_slow_331 ]
  %r1717 = load i64, ptr %r1705
  %r1718 = getelementptr i8, ptr %r1716, i64 16
  store i64 %r1717, ptr %r1718
  %r1719 = load ptr, ptr %r1709
  %r1720 = call ptr @bs_str_concat(ptr @.str_21, ptr %r1719)
  %r1721 = call ptr @bs_str_concat(ptr %r1720, ptr @.str_246)
  %r1722 = load ptr, ptr %r1683
  %r1723 = getelementptr inbounds i8, ptr %r1722, i64 24
  %r1724 = load ptr, ptr %r1723
  %r1725 = call ptr @bs_str_concat(ptr %r1721, ptr %r1724)
  %r1726 = call ptr @bs_str_concat(ptr %r1725, ptr @.str_42)
  %r1727 = load i64, ptr %r1698
  %r1728 = call ptr @bs_int_to_str(i64 %r1727)
  %r1729 = call ptr @bs_str_concat(ptr %r1726, ptr %r1728)
  %r1730 = call ptr @bs_str_concat(ptr %r1729, ptr @.str_37)
  %r1731 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1716, ptr %r1730)
  store ptr %r1731, ptr %r4
  %r1732 = alloca i64
  store i64 0, ptr %r1732
  br label %while_cond_333
while_cond_333:
  %r1733 = load i64, ptr %r1732
  %r1734 = load ptr, ptr %r1663
  %r1735 = getelementptr i8, ptr %r1734, i64 12
  %r1736 = load i32, ptr %r1735
  %r1737 = zext i32 %r1736 to i64
  %r1738 = icmp slt i64 %r1733, %r1737
  br i1 %r1738, label %while_body_334, label %while_end_335
while_body_334:
  %r1739 = load ptr, ptr %r1663
  %r1740 = load i64, ptr %r1732
  %r1741 = getelementptr inbounds i8, ptr %r1739, i64 24
  %r1742 = load ptr, ptr %r1741
  %r1743 = getelementptr inbounds i64, ptr %r1742, i64 %r1740
  %r1744 = load i64, ptr %r1743
  %r1745 = inttoptr i64 %r1744 to ptr
  %r1746 = alloca ptr
  store ptr %r1745, ptr %r1746
  call void @bs_inc_rc(ptr %r1745)
  %r1747 = load ptr, ptr %r1693
  %r1748 = load ptr, ptr %r1746
  %r1749 = call i64 @bs_fn_core_llvm_ir_bs_find_field_idx(ptr %r1747, ptr %r1748)
  %r1750 = alloca i64
  store i64 %r1749, ptr %r1750
  %r1751 = load ptr, ptr %r1693
  %r1752 = load ptr, ptr %r1746
  %r1753 = call ptr @bs_fn_core_llvm_ir_bs_find_field_ty(ptr %r1751, ptr %r1752)
  %r1754 = alloca ptr
  store ptr %r1753, ptr %r1754
  %r1755 = load ptr, ptr %r1754
  %r1756 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r1755)
  %r1757 = alloca ptr
  store ptr %r1756, ptr %r1757
  %r1758 = load ptr, ptr %r4
  %r1759 = load ptr, ptr %r1667
  %r1760 = load i64, ptr %r1732
  %r1761 = getelementptr inbounds i8, ptr %r1759, i64 24
  %r1762 = load ptr, ptr %r1761
  %r1763 = getelementptr inbounds i64, ptr %r1762, i64 %r1760
  %r1764 = load i64, ptr %r1763
  %r1765 = inttoptr i64 %r1764 to ptr
  %r1766 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1758, ptr %r1765)
  %r1767 = alloca ptr
  store ptr %r1766, ptr %r1767
  %r1768 = load ptr, ptr %r1767
  %r1769 = getelementptr i8, ptr %r1768, i64 16
  %r1770 = load ptr, ptr %r1769
  %r1771 = load ptr, ptr %r1767
  %r1772 = getelementptr i8, ptr %r1771, i64 24
  %r1773 = load ptr, ptr %r1772
  %r1774 = load ptr, ptr %r1767
  %r1775 = getelementptr i8, ptr %r1774, i64 32
  %r1776 = load ptr, ptr %r1775
  %r1777 = load ptr, ptr %r1757
  %r1778 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1770, ptr %r1773, ptr %r1776, ptr %r1777)
  %r1779 = alloca ptr
  store ptr %r1778, ptr %r1779
  %r1780 = load ptr, ptr %r1779
  %r1781 = getelementptr i8, ptr %r1780, i64 16
  %r1782 = load ptr, ptr %r1781
  call void @bs_inc_rc(ptr %r1782)
  store ptr %r1782, ptr %r4
  %r1783 = load ptr, ptr %r1757
  %r1784 = call i8 @bs_str_eq(ptr %r1783, ptr @.str_11)
  %r1785 = icmp ne i8 %r1784, 0
  %r1786 = alloca i64
  br i1 %r1785, label %if_then_336, label %if_else_337
if_then_336:
  %r1787 = load ptr, ptr %r4
  %r1788 = load ptr, ptr %r1779
  %r1789 = getelementptr inbounds i8, ptr %r1788, i64 24
  %r1790 = load ptr, ptr %r1789
  %r1791 = call ptr @bs_str_concat(ptr @.str_51, ptr %r1790)
  %r1792 = call ptr @bs_str_concat(ptr %r1791, ptr @.str_37)
  %r1793 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1787, ptr %r1792)
  store ptr %r1793, ptr %r4
  store i64 0, ptr %r1786
  br label %if_end_338
if_else_337:
  store i64 0, ptr %r1786
  br label %if_end_338
if_end_338:
  %r1794 = load i64, ptr %r1786
  %r1795 = load i64, ptr %r1750
  %r1796 = mul i64 %r1795, 8
  %r1797 = add i64 16, %r1796
  %r1798 = alloca i64
  store i64 %r1797, ptr %r1798
  %r1799 = load ptr, ptr %r4
  %r1800 = getelementptr i8, ptr %r1799, i64 16
  %r1801 = load i64, ptr %r1800
  %r1802 = add i64 %r1801, 1
  %r1803 = alloca i64
  store i64 %r1802, ptr %r1803
  %r1804 = load ptr, ptr %r4
  %r1805 = load i64, ptr %r1804
  %r1806 = icmp eq i64 %r1805, 1
  br i1 %r1806, label %reuse_fast_339, label %reuse_slow_340
reuse_fast_339:
  br label %reuse_done_341
reuse_slow_340:
  %r1807 = call ptr @bs_record_reuse(ptr %r1804, i64 20)
  br label %reuse_done_341
reuse_done_341:
  %r1808 = phi ptr [ %r1804, %reuse_fast_339 ], [ %r1807, %reuse_slow_340 ]
  %r1809 = load i64, ptr %r1803
  %r1810 = getelementptr i8, ptr %r1808, i64 16
  store i64 %r1809, ptr %r1810
  %r1811 = load i64, ptr %r1803
  %r1812 = call ptr @bs_int_to_str(i64 %r1811)
  %r1813 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1812)
  %r1814 = call ptr @bs_str_concat(ptr %r1813, ptr @.str_41)
  %r1815 = load ptr, ptr %r1709
  %r1816 = call ptr @bs_str_concat(ptr %r1814, ptr %r1815)
  %r1817 = call ptr @bs_str_concat(ptr %r1816, ptr @.str_42)
  %r1818 = load i64, ptr %r1798
  %r1819 = call ptr @bs_int_to_str(i64 %r1818)
  %r1820 = call ptr @bs_str_concat(ptr %r1817, ptr %r1819)
  %r1821 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1808, ptr %r1820)
  store ptr %r1821, ptr %r4
  %r1822 = load ptr, ptr %r4
  %r1823 = load ptr, ptr %r1757
  %r1824 = call ptr @bs_str_concat(ptr @.str_178, ptr %r1823)
  %r1825 = call ptr @bs_str_concat(ptr %r1824, ptr @.str_160)
  %r1826 = load ptr, ptr %r1779
  %r1827 = getelementptr inbounds i8, ptr %r1826, i64 24
  %r1828 = load ptr, ptr %r1827
  %r1829 = call ptr @bs_str_concat(ptr %r1825, ptr %r1828)
  %r1830 = call ptr @bs_str_concat(ptr %r1829, ptr @.str_43)
  %r1831 = load i64, ptr %r1803
  %r1832 = call ptr @bs_int_to_str(i64 %r1831)
  %r1833 = call ptr @bs_str_concat(ptr %r1830, ptr %r1832)
  %r1834 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1822, ptr %r1833)
  store ptr %r1834, ptr %r4
  %r1835 = load i64, ptr %r1732
  %r1836 = add i64 %r1835, 1
  store i64 %r1836, ptr %r1732
  %r1837 = load ptr, ptr %r1779
  call void @bs_dec_rc(ptr %r1837)
  %r1838 = load ptr, ptr %r1767
  call void @bs_dec_rc(ptr %r1838)
  %r1839 = load ptr, ptr %r1757
  call void @bs_dec_rc(ptr %r1839)
  %r1840 = load ptr, ptr %r1754
  call void @bs_dec_rc(ptr %r1840)
  %r1841 = load ptr, ptr %r1746
  call void @bs_dec_rc(ptr %r1841)
  br label %while_cond_333
while_end_335:
  %r1842 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1843 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1843)
  %r1844 = getelementptr i8, ptr %r1842, i64 16
  store ptr %r1843, ptr %r1844
  %r1845 = load ptr, ptr %r1709
  call void @bs_inc_rc(ptr %r1845)
  %r1846 = getelementptr i8, ptr %r1842, i64 24
  store ptr %r1845, ptr %r1846
  call void @bs_inc_rc(ptr @.str_11)
  %r1847 = getelementptr i8, ptr %r1842, i64 32
  store ptr @.str_11, ptr %r1847
  %r1848 = load ptr, ptr %r1672
  %r1849 = getelementptr i8, ptr %r1848, i64 40
  %r1850 = load ptr, ptr %r1849
  call void @bs_inc_rc(ptr %r1850)
  %r1851 = getelementptr i8, ptr %r1842, i64 40
  store ptr %r1850, ptr %r1851
  %r1852 = load ptr, ptr %r1693
  %r1853 = icmp ne ptr %r1852, %r1842
  br i1 %r1853, label %drop_342, label %skip_drop_343
drop_342:
  call void @bs_dec_rc(ptr %r1852)
  br label %skip_drop_343
skip_drop_343:
  %r1854 = load ptr, ptr %r1683
  %r1855 = icmp ne ptr %r1854, %r1842
  br i1 %r1855, label %drop_344, label %skip_drop_345
drop_344:
  call void @bs_dec_rc(ptr %r1854)
  br label %skip_drop_345
skip_drop_345:
  %r1856 = load ptr, ptr %r1672
  %r1857 = icmp ne ptr %r1856, %r1842
  br i1 %r1857, label %drop_346, label %skip_drop_347
drop_346:
  call void @bs_dec_rc(ptr %r1856)
  br label %skip_drop_347
skip_drop_347:
  store ptr %r1842, ptr %r6
  br label %match_end_1
m_next_329:
  %r1858 = getelementptr i8, ptr %r5, i64 16
  %r1859 = load i64, ptr %r1858
  %r1860 = icmp eq i64 %r1859, 24
  br i1 %r1860, label %m_hit_348, label %m_next_349
m_hit_348:
  %r1861 = getelementptr i8, ptr %r5, i64 24
  %r1862 = load i64, ptr %r1861
  %r1864 = inttoptr i64 %r1862 to ptr
  %r1863 = alloca ptr
  store ptr %r1864, ptr %r1863
  %r1865 = getelementptr i8, ptr %r5, i64 32
  %r1866 = load i64, ptr %r1865
  %r1868 = inttoptr i64 %r1866 to ptr
  %r1867 = alloca ptr
  store ptr %r1868, ptr %r1867
  %r1869 = load ptr, ptr %r4
  %r1870 = load ptr, ptr %r1863
  %r1871 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1869, ptr %r1870)
  %r1872 = alloca ptr
  store ptr %r1871, ptr %r1872
  %r1873 = load ptr, ptr %r1872
  %r1874 = getelementptr i8, ptr %r1873, i64 16
  %r1875 = load ptr, ptr %r1874
  %r1876 = load ptr, ptr %r1872
  %r1877 = getelementptr i8, ptr %r1876, i64 24
  %r1878 = load ptr, ptr %r1877
  %r1879 = load ptr, ptr %r1872
  %r1880 = getelementptr i8, ptr %r1879, i64 32
  %r1881 = load ptr, ptr %r1880
  %r1882 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r1875, ptr %r1878, ptr %r1881, ptr @.str_11)
  %r1883 = alloca ptr
  store ptr %r1882, ptr %r1883
  %r1884 = load ptr, ptr %r1872
  %r1885 = getelementptr i8, ptr %r1884, i64 40
  %r1886 = load ptr, ptr %r1885
  %r1887 = call ptr @bs_fn_core_llvm_ir_bs_opt_res_inner(ptr %r1886)
  %r1888 = alloca ptr
  store ptr %r1887, ptr %r1888
  %r1889 = load ptr, ptr %r1888
  %r1890 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r1889)
  %r1891 = alloca ptr
  store ptr %r1890, ptr %r1891
  %r1892 = load ptr, ptr %r1883
  %r1893 = getelementptr i8, ptr %r1892, i64 16
  %r1894 = load ptr, ptr %r1893
  %r1895 = getelementptr i8, ptr %r1894, i64 16
  %r1896 = load i64, ptr %r1895
  %r1897 = add i64 %r1896, 1
  %r1898 = alloca i64
  store i64 %r1897, ptr %r1898
  %r1899 = load ptr, ptr %r1883
  %r1900 = getelementptr i8, ptr %r1899, i64 16
  %r1901 = load ptr, ptr %r1900
  %r1902 = getelementptr i8, ptr %r1901, i64 16
  %r1903 = load i64, ptr %r1902
  %r1904 = add i64 %r1903, 2
  %r1905 = alloca i64
  store i64 %r1904, ptr %r1905
  %r1906 = load ptr, ptr %r1883
  %r1907 = getelementptr i8, ptr %r1906, i64 16
  %r1908 = load ptr, ptr %r1907
  %r1909 = getelementptr i8, ptr %r1908, i64 16
  %r1910 = load i64, ptr %r1909
  %r1911 = add i64 %r1910, 3
  %r1912 = alloca i64
  store i64 %r1911, ptr %r1912
  %r1913 = load ptr, ptr %r1883
  %r1914 = getelementptr i8, ptr %r1913, i64 16
  %r1915 = load ptr, ptr %r1914
  %r1916 = getelementptr i8, ptr %r1915, i64 16
  %r1917 = load i64, ptr %r1916
  %r1918 = add i64 %r1917, 4
  %r1919 = alloca i64
  store i64 %r1918, ptr %r1919
  %r1920 = load i64, ptr %r1919
  %r1921 = call ptr @bs_int_to_str(i64 %r1920)
  %r1922 = call ptr @bs_str_concat(ptr @.str_18, ptr %r1921)
  %r1923 = alloca ptr
  store ptr %r1922, ptr %r1923
  %r1924 = load ptr, ptr %r1883
  %r1925 = getelementptr i8, ptr %r1924, i64 16
  %r1926 = load ptr, ptr %r1925
  %r1927 = getelementptr i8, ptr %r1926, i64 24
  %r1928 = load i64, ptr %r1927
  %r1929 = add i64 %r1928, 1
  %r1930 = alloca i64
  store i64 %r1929, ptr %r1930
  %r1931 = load ptr, ptr %r1883
  %r1932 = getelementptr i8, ptr %r1931, i64 16
  %r1933 = load ptr, ptr %r1932
  %r1934 = getelementptr i8, ptr %r1933, i64 24
  %r1935 = load i64, ptr %r1934
  %r1936 = add i64 %r1935, 2
  %r1937 = alloca i64
  store i64 %r1936, ptr %r1937
  %r1938 = load ptr, ptr %r1883
  %r1939 = getelementptr i8, ptr %r1938, i64 16
  %r1940 = load ptr, ptr %r1939
  %r1941 = getelementptr i8, ptr %r1940, i64 24
  %r1942 = load i64, ptr %r1941
  %r1943 = add i64 %r1942, 3
  %r1944 = alloca i64
  store i64 %r1943, ptr %r1944
  %r1945 = load i64, ptr %r1930
  %r1946 = call ptr @bs_int_to_str(i64 %r1945)
  %r1947 = call ptr @bs_str_concat(ptr @.str_247, ptr %r1946)
  %r1948 = alloca ptr
  store ptr %r1947, ptr %r1948
  %r1949 = load i64, ptr %r1937
  %r1950 = call ptr @bs_int_to_str(i64 %r1949)
  %r1951 = call ptr @bs_str_concat(ptr @.str_248, ptr %r1950)
  %r1952 = alloca ptr
  store ptr %r1951, ptr %r1952
  %r1953 = load i64, ptr %r1944
  %r1954 = call ptr @bs_int_to_str(i64 %r1953)
  %r1955 = call ptr @bs_str_concat(ptr @.str_249, ptr %r1954)
  %r1956 = alloca ptr
  store ptr %r1955, ptr %r1956
  %r1957 = load ptr, ptr %r1883
  %r1958 = getelementptr i8, ptr %r1957, i64 16
  %r1959 = load ptr, ptr %r1958
  %r1960 = load i64, ptr %r1959
  %r1961 = icmp eq i64 %r1960, 1
  br i1 %r1961, label %reuse_fast_350, label %reuse_slow_351
reuse_fast_350:
  br label %reuse_done_352
reuse_slow_351:
  %r1962 = call ptr @bs_record_reuse(ptr %r1959, i64 20)
  br label %reuse_done_352
reuse_done_352:
  %r1963 = phi ptr [ %r1959, %reuse_fast_350 ], [ %r1962, %reuse_slow_351 ]
  %r1964 = load i64, ptr %r1919
  %r1965 = getelementptr i8, ptr %r1963, i64 16
  store i64 %r1964, ptr %r1965
  %r1966 = load i64, ptr %r1944
  %r1967 = getelementptr i8, ptr %r1963, i64 24
  store i64 %r1966, ptr %r1967
  store ptr %r1963, ptr %r4
  %r1968 = load ptr, ptr %r4
  %r1969 = load ptr, ptr %r1923
  %r1970 = call ptr @bs_str_concat(ptr @.str_21, ptr %r1969)
  %r1971 = call ptr @bs_str_concat(ptr %r1970, ptr @.str_177)
  %r1972 = load ptr, ptr %r1891
  %r1973 = call ptr @bs_str_concat(ptr %r1971, ptr %r1972)
  %r1974 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1968, ptr %r1973)
  store ptr %r1974, ptr %r4
  %r1975 = load ptr, ptr %r4
  %r1976 = load i64, ptr %r1898
  %r1977 = call ptr @bs_int_to_str(i64 %r1976)
  %r1978 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1977)
  %r1979 = call ptr @bs_str_concat(ptr %r1978, ptr @.str_41)
  %r1980 = load ptr, ptr %r1883
  %r1981 = getelementptr inbounds i8, ptr %r1980, i64 24
  %r1982 = load ptr, ptr %r1981
  %r1983 = call ptr @bs_str_concat(ptr %r1979, ptr %r1982)
  %r1984 = call ptr @bs_str_concat(ptr %r1983, ptr @.str_49)
  %r1985 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1975, ptr %r1984)
  store ptr %r1985, ptr %r4
  %r1986 = load ptr, ptr %r4
  %r1987 = load i64, ptr %r1905
  %r1988 = call ptr @bs_int_to_str(i64 %r1987)
  %r1989 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1988)
  %r1990 = call ptr @bs_str_concat(ptr %r1989, ptr @.str_174)
  %r1991 = load i64, ptr %r1898
  %r1992 = call ptr @bs_int_to_str(i64 %r1991)
  %r1993 = call ptr @bs_str_concat(ptr %r1990, ptr %r1992)
  %r1994 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1986, ptr %r1993)
  store ptr %r1994, ptr %r4
  %r1995 = load ptr, ptr %r4
  %r1996 = load i64, ptr %r1912
  %r1997 = call ptr @bs_int_to_str(i64 %r1996)
  %r1998 = call ptr @bs_str_concat(ptr @.str_40, ptr %r1997)
  %r1999 = call ptr @bs_str_concat(ptr %r1998, ptr @.str_175)
  %r2000 = load i64, ptr %r1905
  %r2001 = call ptr @bs_int_to_str(i64 %r2000)
  %r2002 = call ptr @bs_str_concat(ptr %r1999, ptr %r2001)
  %r2003 = call ptr @bs_str_concat(ptr %r2002, ptr @.str_25)
  %r2004 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1995, ptr %r2003)
  store ptr %r2004, ptr %r4
  %r2005 = load ptr, ptr %r4
  %r2006 = load i64, ptr %r1912
  %r2007 = call ptr @bs_int_to_str(i64 %r2006)
  %r2008 = call ptr @bs_str_concat(ptr @.str_171, ptr %r2007)
  %r2009 = call ptr @bs_str_concat(ptr %r2008, ptr @.str_172)
  %r2010 = load ptr, ptr %r1948
  %r2011 = call ptr @bs_str_concat(ptr %r2009, ptr %r2010)
  %r2012 = call ptr @bs_str_concat(ptr %r2011, ptr @.str_172)
  %r2013 = load ptr, ptr %r1952
  %r2014 = call ptr @bs_str_concat(ptr %r2012, ptr %r2013)
  %r2015 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2005, ptr %r2014)
  store ptr %r2015, ptr %r4
  %r2016 = load ptr, ptr %r4
  %r2017 = load ptr, ptr %r1948
  %r2018 = call ptr @bs_str_concat(ptr %r2017, ptr @.str_176)
  %r2019 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2016, ptr %r2018)
  store ptr %r2019, ptr %r4
  %r2020 = load ptr, ptr %r4
  %r2021 = load ptr, ptr %r1867
  %r2022 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2020, ptr %r2021)
  %r2023 = alloca ptr
  store ptr %r2022, ptr %r2023
  %r2024 = load ptr, ptr %r2023
  %r2025 = getelementptr i8, ptr %r2024, i64 16
  %r2026 = load ptr, ptr %r2025
  %r2027 = load ptr, ptr %r2023
  %r2028 = getelementptr i8, ptr %r2027, i64 24
  %r2029 = load ptr, ptr %r2028
  %r2030 = load ptr, ptr %r2023
  %r2031 = getelementptr i8, ptr %r2030, i64 32
  %r2032 = load ptr, ptr %r2031
  %r2033 = load ptr, ptr %r1891
  %r2034 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2026, ptr %r2029, ptr %r2032, ptr %r2033)
  %r2035 = alloca ptr
  store ptr %r2034, ptr %r2035
  %r2036 = load ptr, ptr %r2035
  %r2037 = getelementptr i8, ptr %r2036, i64 16
  %r2038 = load ptr, ptr %r2037
  %r2039 = load ptr, ptr %r1891
  %r2040 = call ptr @bs_str_concat(ptr @.str_178, ptr %r2039)
  %r2041 = call ptr @bs_str_concat(ptr %r2040, ptr @.str_160)
  %r2042 = load ptr, ptr %r2035
  %r2043 = getelementptr inbounds i8, ptr %r2042, i64 24
  %r2044 = load ptr, ptr %r2043
  %r2045 = call ptr @bs_str_concat(ptr %r2041, ptr %r2044)
  %r2046 = call ptr @bs_str_concat(ptr %r2045, ptr @.str_36)
  %r2047 = load ptr, ptr %r1923
  %r2048 = call ptr @bs_str_concat(ptr %r2046, ptr %r2047)
  %r2049 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2038, ptr %r2048)
  store ptr %r2049, ptr %r4
  %r2050 = load ptr, ptr %r4
  %r2051 = load ptr, ptr %r1956
  %r2052 = call ptr @bs_str_concat(ptr @.str_165, ptr %r2051)
  %r2053 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2050, ptr %r2052)
  store ptr %r2053, ptr %r4
  %r2054 = load ptr, ptr %r4
  %r2055 = load ptr, ptr %r1952
  %r2056 = call ptr @bs_str_concat(ptr %r2055, ptr @.str_176)
  %r2057 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2054, ptr %r2056)
  store ptr %r2057, ptr %r4
  %r2058 = load ptr, ptr %r4
  %r2059 = getelementptr i8, ptr %r2058, i64 16
  %r2060 = load i64, ptr %r2059
  %r2061 = add i64 %r2060, 1
  %r2062 = alloca i64
  store i64 %r2061, ptr %r2062
  %r2063 = load ptr, ptr %r4
  %r2064 = getelementptr i8, ptr %r2063, i64 16
  %r2065 = load i64, ptr %r2064
  %r2066 = add i64 %r2065, 2
  %r2067 = alloca i64
  store i64 %r2066, ptr %r2067
  %r2068 = load ptr, ptr %r4
  %r2069 = load i64, ptr %r2068
  %r2070 = icmp eq i64 %r2069, 1
  br i1 %r2070, label %reuse_fast_353, label %reuse_slow_354
reuse_fast_353:
  br label %reuse_done_355
reuse_slow_354:
  %r2071 = call ptr @bs_record_reuse(ptr %r2068, i64 20)
  br label %reuse_done_355
reuse_done_355:
  %r2072 = phi ptr [ %r2068, %reuse_fast_353 ], [ %r2071, %reuse_slow_354 ]
  %r2073 = load i64, ptr %r2067
  %r2074 = getelementptr i8, ptr %r2072, i64 16
  store i64 %r2073, ptr %r2074
  store ptr %r2072, ptr %r4
  %r2075 = load ptr, ptr %r4
  %r2076 = load i64, ptr %r2062
  %r2077 = call ptr @bs_int_to_str(i64 %r2076)
  %r2078 = call ptr @bs_str_concat(ptr @.str_40, ptr %r2077)
  %r2079 = call ptr @bs_str_concat(ptr %r2078, ptr @.str_41)
  %r2080 = load ptr, ptr %r1883
  %r2081 = getelementptr inbounds i8, ptr %r2080, i64 24
  %r2082 = load ptr, ptr %r2081
  %r2083 = call ptr @bs_str_concat(ptr %r2079, ptr %r2082)
  %r2084 = call ptr @bs_str_concat(ptr %r2083, ptr @.str_241)
  %r2085 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2075, ptr %r2084)
  store ptr %r2085, ptr %r4
  %r2086 = load ptr, ptr %r4
  %r2087 = load i64, ptr %r2067
  %r2088 = call ptr @bs_int_to_str(i64 %r2087)
  %r2089 = call ptr @bs_str_concat(ptr @.str_40, ptr %r2088)
  %r2090 = call ptr @bs_str_concat(ptr %r2089, ptr @.str_174)
  %r2091 = load i64, ptr %r2062
  %r2092 = call ptr @bs_int_to_str(i64 %r2091)
  %r2093 = call ptr @bs_str_concat(ptr %r2090, ptr %r2092)
  %r2094 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2086, ptr %r2093)
  store ptr %r2094, ptr %r4
  %r2095 = load ptr, ptr %r4
  %r2096 = load i64, ptr %r2067
  %r2097 = call ptr @bs_int_to_str(i64 %r2096)
  %r2098 = call ptr @bs_str_concat(ptr @.str_18, ptr %r2097)
  %r2099 = load ptr, ptr %r1891
  %r2100 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2095, ptr %r2098, ptr @.str_20, ptr %r2099)
  %r2101 = alloca ptr
  store ptr %r2100, ptr %r2101
  %r2102 = load ptr, ptr %r2101
  %r2103 = getelementptr i8, ptr %r2102, i64 16
  %r2104 = load ptr, ptr %r2103
  %r2105 = load ptr, ptr %r1891
  %r2106 = call ptr @bs_str_concat(ptr @.str_178, ptr %r2105)
  %r2107 = call ptr @bs_str_concat(ptr %r2106, ptr @.str_160)
  %r2108 = load ptr, ptr %r2101
  %r2109 = getelementptr inbounds i8, ptr %r2108, i64 24
  %r2110 = load ptr, ptr %r2109
  %r2111 = call ptr @bs_str_concat(ptr %r2107, ptr %r2110)
  %r2112 = call ptr @bs_str_concat(ptr %r2111, ptr @.str_36)
  %r2113 = load ptr, ptr %r1923
  %r2114 = call ptr @bs_str_concat(ptr %r2112, ptr %r2113)
  %r2115 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2104, ptr %r2114)
  store ptr %r2115, ptr %r4
  %r2116 = load ptr, ptr %r4
  %r2117 = load ptr, ptr %r1956
  %r2118 = call ptr @bs_str_concat(ptr @.str_165, ptr %r2117)
  %r2119 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2116, ptr %r2118)
  store ptr %r2119, ptr %r4
  %r2120 = load ptr, ptr %r4
  %r2121 = load ptr, ptr %r1956
  %r2122 = call ptr @bs_str_concat(ptr %r2121, ptr @.str_176)
  %r2123 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2120, ptr %r2122)
  store ptr %r2123, ptr %r4
  %r2124 = load ptr, ptr %r4
  %r2125 = getelementptr i8, ptr %r2124, i64 16
  %r2126 = load i64, ptr %r2125
  %r2127 = add i64 %r2126, 1
  %r2128 = alloca i64
  store i64 %r2127, ptr %r2128
  %r2129 = load ptr, ptr %r4
  %r2130 = load i64, ptr %r2129
  %r2131 = icmp eq i64 %r2130, 1
  br i1 %r2131, label %reuse_fast_356, label %reuse_slow_357
reuse_fast_356:
  br label %reuse_done_358
reuse_slow_357:
  %r2132 = call ptr @bs_record_reuse(ptr %r2129, i64 20)
  br label %reuse_done_358
reuse_done_358:
  %r2133 = phi ptr [ %r2129, %reuse_fast_356 ], [ %r2132, %reuse_slow_357 ]
  %r2134 = load i64, ptr %r2128
  %r2135 = getelementptr i8, ptr %r2133, i64 16
  store i64 %r2134, ptr %r2135
  %r2136 = load i64, ptr %r2128
  %r2137 = call ptr @bs_int_to_str(i64 %r2136)
  %r2138 = call ptr @bs_str_concat(ptr @.str_40, ptr %r2137)
  %r2139 = call ptr @bs_str_concat(ptr %r2138, ptr @.str_39)
  %r2140 = load ptr, ptr %r1891
  %r2141 = call ptr @bs_str_concat(ptr %r2139, ptr %r2140)
  %r2142 = call ptr @bs_str_concat(ptr %r2141, ptr @.str_36)
  %r2143 = load ptr, ptr %r1923
  %r2144 = call ptr @bs_str_concat(ptr %r2142, ptr %r2143)
  %r2145 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2133, ptr %r2144)
  store ptr %r2145, ptr %r4
  %r2146 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2147 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r2147)
  %r2148 = getelementptr i8, ptr %r2146, i64 16
  store ptr %r2147, ptr %r2148
  %r2149 = load i64, ptr %r2128
  %r2150 = call ptr @bs_int_to_str(i64 %r2149)
  %r2151 = call ptr @bs_str_concat(ptr @.str_18, ptr %r2150)
  call void @bs_inc_rc(ptr %r2151)
  %r2152 = getelementptr i8, ptr %r2146, i64 24
  store ptr %r2151, ptr %r2152
  %r2153 = load ptr, ptr %r1891
  call void @bs_inc_rc(ptr %r2153)
  %r2154 = getelementptr i8, ptr %r2146, i64 32
  store ptr %r2153, ptr %r2154
  %r2155 = load ptr, ptr %r1888
  call void @bs_inc_rc(ptr %r2155)
  %r2156 = getelementptr i8, ptr %r2146, i64 40
  store ptr %r2155, ptr %r2156
  %r2157 = load ptr, ptr %r2101
  %r2158 = icmp ne ptr %r2157, %r2146
  br i1 %r2158, label %drop_359, label %skip_drop_360
drop_359:
  call void @bs_dec_rc(ptr %r2157)
  br label %skip_drop_360
skip_drop_360:
  %r2159 = load ptr, ptr %r2035
  %r2160 = icmp ne ptr %r2159, %r2146
  br i1 %r2160, label %drop_361, label %skip_drop_362
drop_361:
  call void @bs_dec_rc(ptr %r2159)
  br label %skip_drop_362
skip_drop_362:
  %r2161 = load ptr, ptr %r2023
  %r2162 = icmp ne ptr %r2161, %r2146
  br i1 %r2162, label %drop_363, label %skip_drop_364
drop_363:
  call void @bs_dec_rc(ptr %r2161)
  br label %skip_drop_364
skip_drop_364:
  %r2163 = load ptr, ptr %r1891
  %r2164 = icmp ne ptr %r2163, %r2146
  br i1 %r2164, label %drop_365, label %skip_drop_366
drop_365:
  call void @bs_dec_rc(ptr %r2163)
  br label %skip_drop_366
skip_drop_366:
  %r2165 = load ptr, ptr %r1888
  %r2166 = icmp ne ptr %r2165, %r2146
  br i1 %r2166, label %drop_367, label %skip_drop_368
drop_367:
  call void @bs_dec_rc(ptr %r2165)
  br label %skip_drop_368
skip_drop_368:
  %r2167 = load ptr, ptr %r1883
  %r2168 = icmp ne ptr %r2167, %r2146
  br i1 %r2168, label %drop_369, label %skip_drop_370
drop_369:
  call void @bs_dec_rc(ptr %r2167)
  br label %skip_drop_370
skip_drop_370:
  %r2169 = load ptr, ptr %r1872
  %r2170 = icmp ne ptr %r2169, %r2146
  br i1 %r2170, label %drop_371, label %skip_drop_372
drop_371:
  call void @bs_dec_rc(ptr %r2169)
  br label %skip_drop_372
skip_drop_372:
  store ptr %r2146, ptr %r6
  br label %match_end_1
m_next_349:
  %r2171 = getelementptr i8, ptr %r5, i64 16
  %r2172 = load i64, ptr %r2171
  %r2173 = icmp eq i64 %r2172, 18
  br i1 %r2173, label %m_hit_373, label %m_next_374
m_hit_373:
  %r2174 = getelementptr i8, ptr %r5, i64 24
  %r2175 = load i64, ptr %r2174
  %r2177 = inttoptr i64 %r2175 to ptr
  %r2176 = alloca ptr
  store ptr %r2177, ptr %r2176
  %r2178 = getelementptr i8, ptr %r5, i64 32
  %r2179 = load i64, ptr %r2178
  %r2181 = inttoptr i64 %r2179 to ptr
  %r2180 = alloca ptr
  store ptr %r2181, ptr %r2180
  %r2182 = load ptr, ptr %r4
  %r2183 = load ptr, ptr %r2176
  %r2184 = load ptr, ptr %r2180
  %r2185 = call ptr @bs_fn_core_llvm_ir_bs_emit_call(ptr %r2182, ptr %r2183, ptr %r2184)
  store ptr %r2185, ptr %r6
  br label %match_end_1
m_next_374:
  %r2186 = getelementptr i8, ptr %r5, i64 16
  %r2187 = load i64, ptr %r2186
  %r2188 = icmp eq i64 %r2187, 25
  br i1 %r2188, label %m_hit_375, label %m_next_376
m_hit_375:
  %r2189 = getelementptr i8, ptr %r5, i64 24
  %r2190 = load i64, ptr %r2189
  %r2192 = inttoptr i64 %r2190 to ptr
  %r2191 = alloca ptr
  store ptr %r2192, ptr %r2191
  %r2193 = getelementptr i8, ptr %r5, i64 32
  %r2194 = load i64, ptr %r2193
  %r2196 = inttoptr i64 %r2194 to ptr
  %r2195 = alloca ptr
  store ptr %r2196, ptr %r2195
  %r2197 = getelementptr i8, ptr %r5, i64 40
  %r2198 = load i64, ptr %r2197
  %r2200 = inttoptr i64 %r2198 to ptr
  %r2199 = alloca ptr
  store ptr %r2200, ptr %r2199
  %r2201 = load ptr, ptr %r4
  %r2202 = load ptr, ptr %r2191
  %r2203 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2201, ptr %r2202)
  %r2204 = alloca ptr
  store ptr %r2203, ptr %r2204
  %r2205 = load ptr, ptr %r2204
  %r2206 = getelementptr i8, ptr %r2205, i64 16
  %r2207 = load ptr, ptr %r2206
  %r2208 = load ptr, ptr %r2204
  %r2209 = getelementptr i8, ptr %r2208, i64 24
  %r2210 = load ptr, ptr %r2209
  %r2211 = load ptr, ptr %r2204
  %r2212 = getelementptr i8, ptr %r2211, i64 32
  %r2213 = load ptr, ptr %r2212
  %r2214 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2207, ptr %r2210, ptr %r2213, ptr @.str_19)
  %r2215 = alloca ptr
  store ptr %r2214, ptr %r2215
  %r2216 = load ptr, ptr %r2215
  %r2217 = getelementptr i8, ptr %r2216, i64 16
  %r2218 = load ptr, ptr %r2217
  %r2219 = getelementptr i8, ptr %r2218, i64 24
  %r2220 = load i64, ptr %r2219
  %r2221 = add i64 %r2220, 1
  %r2222 = alloca i64
  store i64 %r2221, ptr %r2222
  %r2223 = load ptr, ptr %r2215
  %r2224 = getelementptr i8, ptr %r2223, i64 16
  %r2225 = load ptr, ptr %r2224
  %r2226 = getelementptr i8, ptr %r2225, i64 24
  %r2227 = load i64, ptr %r2226
  %r2228 = add i64 %r2227, 2
  %r2229 = alloca i64
  store i64 %r2228, ptr %r2229
  %r2230 = load ptr, ptr %r2215
  %r2231 = getelementptr i8, ptr %r2230, i64 16
  %r2232 = load ptr, ptr %r2231
  %r2233 = getelementptr i8, ptr %r2232, i64 24
  %r2234 = load i64, ptr %r2233
  %r2235 = add i64 %r2234, 3
  %r2236 = alloca i64
  store i64 %r2235, ptr %r2236
  %r2237 = load i64, ptr %r2222
  %r2238 = call ptr @bs_int_to_str(i64 %r2237)
  %r2239 = call ptr @bs_str_concat(ptr @.str_250, ptr %r2238)
  %r2240 = alloca ptr
  store ptr %r2239, ptr %r2240
  %r2241 = load i64, ptr %r2229
  %r2242 = call ptr @bs_int_to_str(i64 %r2241)
  %r2243 = call ptr @bs_str_concat(ptr @.str_251, ptr %r2242)
  %r2244 = alloca ptr
  store ptr %r2243, ptr %r2244
  %r2245 = load i64, ptr %r2236
  %r2246 = call ptr @bs_int_to_str(i64 %r2245)
  %r2247 = call ptr @bs_str_concat(ptr @.str_252, ptr %r2246)
  %r2248 = alloca ptr
  store ptr %r2247, ptr %r2248
  %r2249 = load ptr, ptr %r2215
  %r2250 = getelementptr i8, ptr %r2249, i64 16
  %r2251 = load ptr, ptr %r2250
  %r2252 = getelementptr i8, ptr %r2251, i64 16
  %r2253 = load i64, ptr %r2252
  %r2254 = add i64 %r2253, 1
  %r2255 = alloca i64
  store i64 %r2254, ptr %r2255
  %r2256 = load i64, ptr %r2255
  %r2257 = call ptr @bs_int_to_str(i64 %r2256)
  %r2258 = call ptr @bs_str_concat(ptr @.str_18, ptr %r2257)
  %r2259 = alloca ptr
  store ptr %r2258, ptr %r2259
  %r2260 = load ptr, ptr %r2215
  %r2261 = getelementptr i8, ptr %r2260, i64 16
  %r2262 = load ptr, ptr %r2261
  %r2263 = load i64, ptr %r2262
  %r2264 = icmp eq i64 %r2263, 1
  br i1 %r2264, label %reuse_fast_377, label %reuse_slow_378
reuse_fast_377:
  br label %reuse_done_379
reuse_slow_378:
  %r2265 = call ptr @bs_record_reuse(ptr %r2262, i64 20)
  br label %reuse_done_379
reuse_done_379:
  %r2266 = phi ptr [ %r2262, %reuse_fast_377 ], [ %r2265, %reuse_slow_378 ]
  %r2267 = load i64, ptr %r2255
  %r2268 = getelementptr i8, ptr %r2266, i64 16
  store i64 %r2267, ptr %r2268
  %r2269 = load i64, ptr %r2236
  %r2270 = getelementptr i8, ptr %r2266, i64 24
  store i64 %r2269, ptr %r2270
  store ptr %r2266, ptr %r4
  %r2271 = load ptr, ptr %r4
  %r2272 = load ptr, ptr %r2259
  %r2273 = call ptr @bs_str_concat(ptr @.str_21, ptr %r2272)
  %r2274 = call ptr @bs_str_concat(ptr %r2273, ptr @.str_253)
  %r2275 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2271, ptr %r2274)
  store ptr %r2275, ptr %r4
  %r2276 = load ptr, ptr %r4
  %r2277 = load ptr, ptr %r2259
  %r2278 = call ptr @bs_str_concat(ptr @.str_254, ptr %r2277)
  %r2279 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2276, ptr %r2278)
  store ptr %r2279, ptr %r4
  %r2280 = load ptr, ptr %r4
  %r2281 = load ptr, ptr %r2215
  %r2282 = getelementptr inbounds i8, ptr %r2281, i64 24
  %r2283 = load ptr, ptr %r2282
  %r2284 = call ptr @bs_str_concat(ptr @.str_192, ptr %r2283)
  %r2285 = call ptr @bs_str_concat(ptr %r2284, ptr @.str_172)
  %r2286 = load ptr, ptr %r2240
  %r2287 = call ptr @bs_str_concat(ptr %r2285, ptr %r2286)
  %r2288 = call ptr @bs_str_concat(ptr %r2287, ptr @.str_172)
  %r2289 = load ptr, ptr %r2244
  %r2290 = call ptr @bs_str_concat(ptr %r2288, ptr %r2289)
  %r2291 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2280, ptr %r2290)
  store ptr %r2291, ptr %r4
  %r2292 = load ptr, ptr %r4
  %r2293 = load ptr, ptr %r2240
  %r2294 = call ptr @bs_str_concat(ptr %r2293, ptr @.str_176)
  %r2295 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2292, ptr %r2294)
  store ptr %r2295, ptr %r4
  %r2296 = load ptr, ptr %r4
  %r2297 = load i64, ptr %r2296
  %r2298 = icmp eq i64 %r2297, 1
  br i1 %r2298, label %reuse_fast_380, label %reuse_slow_381
reuse_fast_380:
  br label %reuse_done_382
reuse_slow_381:
  %r2299 = call ptr @bs_record_reuse(ptr %r2296, i64 20)
  br label %reuse_done_382
reuse_done_382:
  %r2300 = phi ptr [ %r2296, %reuse_fast_380 ], [ %r2299, %reuse_slow_381 ]
  %r2301 = getelementptr i8, ptr %r2300, i64 96
  store i1 false, ptr %r2301
  store ptr %r2300, ptr %r4
  %r2302 = load ptr, ptr %r4
  %r2303 = load ptr, ptr %r2195
  %r2304 = call ptr @bs_fn_core_llvm_ir_bs_emit_block(ptr %r2302, ptr %r2303)
  %r2305 = alloca ptr
  store ptr %r2304, ptr %r2305
  %r2306 = load ptr, ptr %r2305
  %r2307 = getelementptr i8, ptr %r2306, i64 16
  %r2308 = load ptr, ptr %r2307
  call void @bs_inc_rc(ptr %r2308)
  store ptr %r2308, ptr %r4
  %r2309 = load ptr, ptr %r2305
  %r2310 = getelementptr i8, ptr %r2309, i64 32
  %r2311 = load ptr, ptr %r2310
  %r2312 = alloca ptr
  store ptr %r2311, ptr %r2312
  call void @bs_inc_rc(ptr %r2311)
  %r2313 = load ptr, ptr %r2305
  %r2314 = getelementptr i8, ptr %r2313, i64 40
  %r2315 = load ptr, ptr %r2314
  %r2316 = alloca ptr
  store ptr %r2315, ptr %r2316
  call void @bs_inc_rc(ptr %r2315)
  %r2317 = load ptr, ptr %r4
  %r2318 = getelementptr i8, ptr %r2317, i64 96
  %r2319 = load i1, ptr %r2318
  %r2320 = xor i1 %r2319, true
  %r2321 = alloca i64
  br i1 %r2320, label %if_then_383, label %if_else_384
if_then_383:
  %r2322 = load ptr, ptr %r4
  %r2323 = load ptr, ptr %r2305
  %r2324 = getelementptr i8, ptr %r2323, i64 24
  %r2325 = load ptr, ptr %r2324
  %r2326 = load ptr, ptr %r2305
  %r2327 = getelementptr i8, ptr %r2326, i64 32
  %r2328 = load ptr, ptr %r2327
  %r2329 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2322, ptr %r2325, ptr %r2328, ptr @.str_20)
  %r2330 = alloca ptr
  store ptr %r2329, ptr %r2330
  %r2331 = load ptr, ptr %r2330
  %r2332 = getelementptr i8, ptr %r2331, i64 16
  %r2333 = load ptr, ptr %r2332
  %r2334 = load ptr, ptr %r2330
  %r2335 = getelementptr inbounds i8, ptr %r2334, i64 24
  %r2336 = load ptr, ptr %r2335
  %r2337 = call ptr @bs_str_concat(ptr @.str_50, ptr %r2336)
  %r2338 = call ptr @bs_str_concat(ptr %r2337, ptr @.str_36)
  %r2339 = load ptr, ptr %r2259
  %r2340 = call ptr @bs_str_concat(ptr %r2338, ptr %r2339)
  %r2341 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2333, ptr %r2340)
  store ptr %r2341, ptr %r4
  %r2342 = load ptr, ptr %r4
  %r2343 = load ptr, ptr %r2248
  %r2344 = call ptr @bs_str_concat(ptr @.str_165, ptr %r2343)
  %r2345 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2342, ptr %r2344)
  store ptr %r2345, ptr %r4
  %r2346 = load ptr, ptr %r2330
  call void @bs_dec_rc(ptr %r2346)
  store i64 0, ptr %r2321
  br label %if_end_385
if_else_384:
  store i64 0, ptr %r2321
  br label %if_end_385
if_end_385:
  %r2347 = load i64, ptr %r2321
  %r2348 = load ptr, ptr %r4
  %r2349 = load ptr, ptr %r2244
  %r2350 = call ptr @bs_str_concat(ptr %r2349, ptr @.str_176)
  %r2351 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2348, ptr %r2350)
  store ptr %r2351, ptr %r4
  %r2352 = load ptr, ptr %r4
  %r2353 = load i64, ptr %r2352
  %r2354 = icmp eq i64 %r2353, 1
  br i1 %r2354, label %reuse_fast_386, label %reuse_slow_387
reuse_fast_386:
  br label %reuse_done_388
reuse_slow_387:
  %r2355 = call ptr @bs_record_reuse(ptr %r2352, i64 20)
  br label %reuse_done_388
reuse_done_388:
  %r2356 = phi ptr [ %r2352, %reuse_fast_386 ], [ %r2355, %reuse_slow_387 ]
  %r2357 = getelementptr i8, ptr %r2356, i64 96
  store i1 false, ptr %r2357
  store ptr %r2356, ptr %r4
  %r2358 = load ptr, ptr %r2199
  %r2359 = getelementptr i8, ptr %r2358, i64 12
  %r2360 = load i32, ptr %r2359
  %r2361 = zext i32 %r2360 to i64
  %r2362 = icmp sgt i64 %r2361, 0
  %r2363 = alloca i64
  br i1 %r2362, label %if_then_389, label %if_else_390
if_then_389:
  %r2364 = load ptr, ptr %r4
  %r2365 = load ptr, ptr %r2199
  %r2366 = call ptr @bs_fn_core_llvm_ir_bs_emit_block(ptr %r2364, ptr %r2365)
  %r2367 = alloca ptr
  store ptr %r2366, ptr %r2367
  %r2368 = load ptr, ptr %r2367
  %r2369 = getelementptr i8, ptr %r2368, i64 16
  %r2370 = load ptr, ptr %r2369
  call void @bs_inc_rc(ptr %r2370)
  store ptr %r2370, ptr %r4
  %r2371 = alloca i1
  %r2372 = load ptr, ptr %r2316
  %r2373 = call i8 @bs_str_eq(ptr %r2372, ptr @.str_9)
  %r2374 = icmp ne i8 %r2373, 0
  store i1 %r2374, ptr %r2371
  br i1 %r2374, label %sc_end_393, label %sc_rhs_392
sc_rhs_392:
  %r2375 = load ptr, ptr %r2316
  %r2376 = call i8 @bs_str_eq(ptr %r2375, ptr @.str_56)
  %r2377 = icmp ne i8 %r2376, 0
  store i1 %r2377, ptr %r2371
  br label %sc_end_393
sc_end_393:
  %r2378 = load i1, ptr %r2371
  %r2379 = alloca i64
  br i1 %r2378, label %if_then_394, label %if_else_395
if_then_394:
  %r2380 = load ptr, ptr %r2367
  %r2381 = getelementptr i8, ptr %r2380, i64 32
  %r2382 = load ptr, ptr %r2381
  call void @bs_inc_rc(ptr %r2382)
  store ptr %r2382, ptr %r2312
  %r2383 = load ptr, ptr %r2367
  %r2384 = getelementptr i8, ptr %r2383, i64 40
  %r2385 = load ptr, ptr %r2384
  call void @bs_inc_rc(ptr %r2385)
  store ptr %r2385, ptr %r2316
  store i64 0, ptr %r2379
  br label %if_end_396
if_else_395:
  store i64 0, ptr %r2379
  br label %if_end_396
if_end_396:
  %r2386 = load i64, ptr %r2379
  %r2387 = load ptr, ptr %r4
  %r2388 = getelementptr i8, ptr %r2387, i64 96
  %r2389 = load i1, ptr %r2388
  %r2390 = xor i1 %r2389, true
  %r2391 = alloca i64
  br i1 %r2390, label %if_then_397, label %if_else_398
if_then_397:
  %r2392 = load ptr, ptr %r4
  %r2393 = load ptr, ptr %r2367
  %r2394 = getelementptr i8, ptr %r2393, i64 24
  %r2395 = load ptr, ptr %r2394
  %r2396 = load ptr, ptr %r2367
  %r2397 = getelementptr i8, ptr %r2396, i64 32
  %r2398 = load ptr, ptr %r2397
  %r2399 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2392, ptr %r2395, ptr %r2398, ptr @.str_20)
  %r2400 = alloca ptr
  store ptr %r2399, ptr %r2400
  %r2401 = load ptr, ptr %r2400
  %r2402 = getelementptr i8, ptr %r2401, i64 16
  %r2403 = load ptr, ptr %r2402
  %r2404 = load ptr, ptr %r2400
  %r2405 = getelementptr inbounds i8, ptr %r2404, i64 24
  %r2406 = load ptr, ptr %r2405
  %r2407 = call ptr @bs_str_concat(ptr @.str_50, ptr %r2406)
  %r2408 = call ptr @bs_str_concat(ptr %r2407, ptr @.str_36)
  %r2409 = load ptr, ptr %r2259
  %r2410 = call ptr @bs_str_concat(ptr %r2408, ptr %r2409)
  %r2411 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2403, ptr %r2410)
  store ptr %r2411, ptr %r4
  %r2412 = load ptr, ptr %r4
  %r2413 = load ptr, ptr %r2248
  %r2414 = call ptr @bs_str_concat(ptr @.str_165, ptr %r2413)
  %r2415 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2412, ptr %r2414)
  store ptr %r2415, ptr %r4
  %r2416 = load ptr, ptr %r2400
  call void @bs_dec_rc(ptr %r2416)
  store i64 0, ptr %r2391
  br label %if_end_399
if_else_398:
  store i64 0, ptr %r2391
  br label %if_end_399
if_end_399:
  %r2417 = load i64, ptr %r2391
  %r2418 = load ptr, ptr %r2367
  call void @bs_dec_rc(ptr %r2418)
  store i64 %r2417, ptr %r2363
  br label %if_end_391
if_else_390:
  %r2419 = load ptr, ptr %r4
  %r2420 = load ptr, ptr %r2248
  %r2421 = call ptr @bs_str_concat(ptr @.str_165, ptr %r2420)
  %r2422 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2419, ptr %r2421)
  store ptr %r2422, ptr %r4
  store i64 0, ptr %r2363
  br label %if_end_391
if_end_391:
  %r2423 = load i64, ptr %r2363
  %r2424 = load ptr, ptr %r4
  %r2425 = load ptr, ptr %r2248
  %r2426 = call ptr @bs_str_concat(ptr %r2425, ptr @.str_176)
  %r2427 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2424, ptr %r2426)
  store ptr %r2427, ptr %r4
  %r2428 = load ptr, ptr %r4
  %r2429 = load i64, ptr %r2428
  %r2430 = icmp eq i64 %r2429, 1
  br i1 %r2430, label %reuse_fast_400, label %reuse_slow_401
reuse_fast_400:
  br label %reuse_done_402
reuse_slow_401:
  %r2431 = call ptr @bs_record_reuse(ptr %r2428, i64 20)
  br label %reuse_done_402
reuse_done_402:
  %r2432 = phi ptr [ %r2428, %reuse_fast_400 ], [ %r2431, %reuse_slow_401 ]
  %r2433 = getelementptr i8, ptr %r2432, i64 96
  store i1 false, ptr %r2433
  store ptr %r2432, ptr %r4
  %r2434 = load ptr, ptr %r4
  %r2435 = getelementptr i8, ptr %r2434, i64 16
  %r2436 = load i64, ptr %r2435
  %r2437 = add i64 %r2436, 1
  %r2438 = alloca i64
  store i64 %r2437, ptr %r2438
  %r2439 = load ptr, ptr %r4
  %r2440 = load i64, ptr %r2439
  %r2441 = icmp eq i64 %r2440, 1
  br i1 %r2441, label %reuse_fast_403, label %reuse_slow_404
reuse_fast_403:
  br label %reuse_done_405
reuse_slow_404:
  %r2442 = call ptr @bs_record_reuse(ptr %r2439, i64 20)
  br label %reuse_done_405
reuse_done_405:
  %r2443 = phi ptr [ %r2439, %reuse_fast_403 ], [ %r2442, %reuse_slow_404 ]
  %r2444 = load i64, ptr %r2438
  %r2445 = getelementptr i8, ptr %r2443, i64 16
  store i64 %r2444, ptr %r2445
  %r2446 = load i64, ptr %r2438
  %r2447 = call ptr @bs_int_to_str(i64 %r2446)
  %r2448 = call ptr @bs_str_concat(ptr @.str_40, ptr %r2447)
  %r2449 = call ptr @bs_str_concat(ptr %r2448, ptr @.str_255)
  %r2450 = load ptr, ptr %r2259
  %r2451 = call ptr @bs_str_concat(ptr %r2449, ptr %r2450)
  %r2452 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2443, ptr %r2451)
  store ptr %r2452, ptr %r4
  %r2453 = load ptr, ptr %r4
  %r2454 = load i64, ptr %r2438
  %r2455 = call ptr @bs_int_to_str(i64 %r2454)
  %r2456 = call ptr @bs_str_concat(ptr @.str_18, ptr %r2455)
  %r2457 = load ptr, ptr %r2312
  %r2458 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2453, ptr %r2456, ptr @.str_20, ptr %r2457)
  %r2459 = alloca ptr
  store ptr %r2458, ptr %r2459
  %r2460 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2461 = load ptr, ptr %r2459
  %r2462 = getelementptr i8, ptr %r2461, i64 16
  %r2463 = load ptr, ptr %r2462
  call void @bs_inc_rc(ptr %r2463)
  %r2464 = getelementptr i8, ptr %r2460, i64 16
  store ptr %r2463, ptr %r2464
  %r2465 = load ptr, ptr %r2459
  %r2466 = getelementptr i8, ptr %r2465, i64 24
  %r2467 = load ptr, ptr %r2466
  call void @bs_inc_rc(ptr %r2467)
  %r2468 = getelementptr i8, ptr %r2460, i64 24
  store ptr %r2467, ptr %r2468
  %r2469 = load ptr, ptr %r2312
  call void @bs_inc_rc(ptr %r2469)
  %r2470 = getelementptr i8, ptr %r2460, i64 32
  store ptr %r2469, ptr %r2470
  %r2471 = load ptr, ptr %r2316
  call void @bs_inc_rc(ptr %r2471)
  %r2472 = getelementptr i8, ptr %r2460, i64 40
  store ptr %r2471, ptr %r2472
  %r2473 = load ptr, ptr %r2459
  %r2474 = icmp ne ptr %r2473, %r2460
  br i1 %r2474, label %drop_406, label %skip_drop_407
drop_406:
  call void @bs_dec_rc(ptr %r2473)
  br label %skip_drop_407
skip_drop_407:
  %r2475 = load ptr, ptr %r2316
  %r2476 = icmp ne ptr %r2475, %r2460
  br i1 %r2476, label %drop_408, label %skip_drop_409
drop_408:
  call void @bs_dec_rc(ptr %r2475)
  br label %skip_drop_409
skip_drop_409:
  %r2477 = load ptr, ptr %r2312
  %r2478 = icmp ne ptr %r2477, %r2460
  br i1 %r2478, label %drop_410, label %skip_drop_411
drop_410:
  call void @bs_dec_rc(ptr %r2477)
  br label %skip_drop_411
skip_drop_411:
  %r2479 = load ptr, ptr %r2305
  %r2480 = icmp ne ptr %r2479, %r2460
  br i1 %r2480, label %drop_412, label %skip_drop_413
drop_412:
  call void @bs_dec_rc(ptr %r2479)
  br label %skip_drop_413
skip_drop_413:
  %r2481 = load ptr, ptr %r2215
  %r2482 = icmp ne ptr %r2481, %r2460
  br i1 %r2482, label %drop_414, label %skip_drop_415
drop_414:
  call void @bs_dec_rc(ptr %r2481)
  br label %skip_drop_415
skip_drop_415:
  %r2483 = load ptr, ptr %r2204
  %r2484 = icmp ne ptr %r2483, %r2460
  br i1 %r2484, label %drop_416, label %skip_drop_417
drop_416:
  call void @bs_dec_rc(ptr %r2483)
  br label %skip_drop_417
skip_drop_417:
  store ptr %r2460, ptr %r6
  br label %match_end_1
m_next_376:
  %r2485 = getelementptr i8, ptr %r5, i64 16
  %r2486 = load i64, ptr %r2485
  %r2487 = icmp eq i64 %r2486, 26
  br i1 %r2487, label %m_hit_418, label %m_next_419
m_hit_418:
  %r2488 = getelementptr i8, ptr %r5, i64 24
  %r2489 = load i64, ptr %r2488
  %r2491 = inttoptr i64 %r2489 to ptr
  %r2490 = alloca ptr
  store ptr %r2491, ptr %r2490
  %r2492 = getelementptr i8, ptr %r5, i64 32
  %r2493 = load i64, ptr %r2492
  %r2495 = inttoptr i64 %r2493 to ptr
  %r2494 = alloca ptr
  store ptr %r2495, ptr %r2494
  %r2496 = getelementptr i8, ptr %r5, i64 40
  %r2497 = load i64, ptr %r2496
  %r2499 = inttoptr i64 %r2497 to ptr
  %r2498 = alloca ptr
  store ptr %r2499, ptr %r2498
  %r2500 = load ptr, ptr %r4
  %r2501 = load ptr, ptr %r2490
  %r2502 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r2500, ptr %r2501)
  %r2503 = alloca ptr
  store ptr %r2502, ptr %r2503
  %r2504 = load ptr, ptr %r2503
  %r2505 = getelementptr i8, ptr %r2504, i64 16
  %r2506 = load ptr, ptr %r2505
  %r2507 = getelementptr i8, ptr %r2506, i64 16
  %r2508 = load i64, ptr %r2507
  %r2509 = add i64 %r2508, 1
  %r2510 = alloca i64
  store i64 %r2509, ptr %r2510
  %r2511 = load i64, ptr %r2510
  %r2512 = call ptr @bs_int_to_str(i64 %r2511)
  %r2513 = call ptr @bs_str_concat(ptr @.str_18, ptr %r2512)
  %r2514 = alloca ptr
  store ptr %r2513, ptr %r2514
  %r2515 = load ptr, ptr %r2503
  %r2516 = getelementptr i8, ptr %r2515, i64 16
  %r2517 = load ptr, ptr %r2516
  %r2518 = getelementptr i8, ptr %r2517, i64 24
  %r2519 = load i64, ptr %r2518
  %r2520 = add i64 %r2519, 1
  %r2521 = alloca i64
  store i64 %r2520, ptr %r2521
  %r2522 = load i64, ptr %r2521
  %r2523 = call ptr @bs_int_to_str(i64 %r2522)
  %r2524 = call ptr @bs_str_concat(ptr @.str_256, ptr %r2523)
  %r2525 = alloca ptr
  store ptr %r2524, ptr %r2525
  %r2526 = load ptr, ptr %r2503
  %r2527 = getelementptr i8, ptr %r2526, i64 16
  %r2528 = load ptr, ptr %r2527
  %r2529 = load i64, ptr %r2528
  %r2530 = icmp eq i64 %r2529, 1
  br i1 %r2530, label %reuse_fast_420, label %reuse_slow_421
reuse_fast_420:
  br label %reuse_done_422
reuse_slow_421:
  %r2531 = call ptr @bs_record_reuse(ptr %r2528, i64 20)
  br label %reuse_done_422
reuse_done_422:
  %r2532 = phi ptr [ %r2528, %reuse_fast_420 ], [ %r2531, %reuse_slow_421 ]
  %r2533 = load i64, ptr %r2510
  %r2534 = getelementptr i8, ptr %r2532, i64 16
  store i64 %r2533, ptr %r2534
  %r2535 = load i64, ptr %r2521
  %r2536 = getelementptr i8, ptr %r2532, i64 24
  store i64 %r2535, ptr %r2536
  store ptr %r2532, ptr %r4
  %r2537 = load ptr, ptr %r4
  %r2538 = load ptr, ptr %r2514
  %r2539 = call ptr @bs_str_concat(ptr @.str_21, ptr %r2538)
  %r2540 = call ptr @bs_str_concat(ptr %r2539, ptr @.str_253)
  %r2541 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2537, ptr %r2540)
  store ptr %r2541, ptr %r4
  %r2542 = load ptr, ptr %r4
  %r2543 = load ptr, ptr %r2514
  %r2544 = call ptr @bs_str_concat(ptr @.str_254, ptr %r2543)
  %r2545 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2542, ptr %r2544)
  store ptr %r2545, ptr %r4
  %r2546 = load ptr, ptr %r4
  %r2547 = load ptr, ptr %r2503
  %r2548 = getelementptr i8, ptr %r2547, i64 24
  %r2549 = load ptr, ptr %r2548
  %r2550 = load ptr, ptr %r2503
  %r2551 = getelementptr i8, ptr %r2550, i64 32
  %r2552 = load ptr, ptr %r2551
  %r2553 = load ptr, ptr %r2503
  %r2554 = getelementptr i8, ptr %r2553, i64 40
  %r2555 = load ptr, ptr %r2554
  %r2556 = load ptr, ptr %r2494
  %r2557 = load ptr, ptr %r2498
  %r2558 = load ptr, ptr %r2514
  %r2559 = load ptr, ptr %r2525
  %r2560 = call ptr @bs_fn_core_llvm_ir_bs_emit_match_arms(ptr %r2546, ptr %r2549, ptr %r2552, ptr %r2555, ptr %r2556, ptr %r2557, i64 0, ptr %r2558, ptr %r2559)
  %r2561 = alloca ptr
  store ptr %r2560, ptr %r2561
  %r2562 = load ptr, ptr %r2561
  %r2563 = getelementptr i8, ptr %r2562, i64 16
  %r2564 = load ptr, ptr %r2563
  %r2565 = load ptr, ptr %r2525
  %r2566 = call ptr @bs_str_concat(ptr %r2565, ptr @.str_176)
  %r2567 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2564, ptr %r2566)
  store ptr %r2567, ptr %r4
  %r2568 = load ptr, ptr %r4
  %r2569 = load i64, ptr %r2568
  %r2570 = icmp eq i64 %r2569, 1
  br i1 %r2570, label %reuse_fast_423, label %reuse_slow_424
reuse_fast_423:
  br label %reuse_done_425
reuse_slow_424:
  %r2571 = call ptr @bs_record_reuse(ptr %r2568, i64 20)
  br label %reuse_done_425
reuse_done_425:
  %r2572 = phi ptr [ %r2568, %reuse_fast_423 ], [ %r2571, %reuse_slow_424 ]
  %r2573 = getelementptr i8, ptr %r2572, i64 96
  store i1 false, ptr %r2573
  store ptr %r2572, ptr %r4
  %r2574 = load ptr, ptr %r4
  %r2575 = getelementptr i8, ptr %r2574, i64 16
  %r2576 = load i64, ptr %r2575
  %r2577 = add i64 %r2576, 1
  %r2578 = alloca i64
  store i64 %r2577, ptr %r2578
  %r2579 = load ptr, ptr %r4
  %r2580 = load i64, ptr %r2579
  %r2581 = icmp eq i64 %r2580, 1
  br i1 %r2581, label %reuse_fast_426, label %reuse_slow_427
reuse_fast_426:
  br label %reuse_done_428
reuse_slow_427:
  %r2582 = call ptr @bs_record_reuse(ptr %r2579, i64 20)
  br label %reuse_done_428
reuse_done_428:
  %r2583 = phi ptr [ %r2579, %reuse_fast_426 ], [ %r2582, %reuse_slow_427 ]
  %r2584 = load i64, ptr %r2578
  %r2585 = getelementptr i8, ptr %r2583, i64 16
  store i64 %r2584, ptr %r2585
  %r2586 = load i64, ptr %r2578
  %r2587 = call ptr @bs_int_to_str(i64 %r2586)
  %r2588 = call ptr @bs_str_concat(ptr @.str_40, ptr %r2587)
  %r2589 = call ptr @bs_str_concat(ptr %r2588, ptr @.str_255)
  %r2590 = load ptr, ptr %r2514
  %r2591 = call ptr @bs_str_concat(ptr %r2589, ptr %r2590)
  %r2592 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r2583, ptr %r2591)
  store ptr %r2592, ptr %r4
  %r2593 = load ptr, ptr %r4
  %r2594 = load i64, ptr %r2578
  %r2595 = call ptr @bs_int_to_str(i64 %r2594)
  %r2596 = call ptr @bs_str_concat(ptr @.str_18, ptr %r2595)
  %r2597 = load ptr, ptr %r2561
  %r2598 = getelementptr i8, ptr %r2597, i64 32
  %r2599 = load ptr, ptr %r2598
  %r2600 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r2593, ptr %r2596, ptr @.str_20, ptr %r2599)
  %r2601 = alloca ptr
  store ptr %r2600, ptr %r2601
  %r2602 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r2603 = load ptr, ptr %r2601
  %r2604 = getelementptr i8, ptr %r2603, i64 16
  %r2605 = load ptr, ptr %r2604
  call void @bs_inc_rc(ptr %r2605)
  %r2606 = getelementptr i8, ptr %r2602, i64 16
  store ptr %r2605, ptr %r2606
  %r2607 = load ptr, ptr %r2601
  %r2608 = getelementptr i8, ptr %r2607, i64 24
  %r2609 = load ptr, ptr %r2608
  call void @bs_inc_rc(ptr %r2609)
  %r2610 = getelementptr i8, ptr %r2602, i64 24
  store ptr %r2609, ptr %r2610
  %r2611 = load ptr, ptr %r2561
  %r2612 = getelementptr i8, ptr %r2611, i64 32
  %r2613 = load ptr, ptr %r2612
  call void @bs_inc_rc(ptr %r2613)
  %r2614 = getelementptr i8, ptr %r2602, i64 32
  store ptr %r2613, ptr %r2614
  %r2615 = load ptr, ptr %r2561
  %r2616 = getelementptr i8, ptr %r2615, i64 40
  %r2617 = load ptr, ptr %r2616
  call void @bs_inc_rc(ptr %r2617)
  %r2618 = getelementptr i8, ptr %r2602, i64 40
  store ptr %r2617, ptr %r2618
  %r2619 = load ptr, ptr %r2601
  %r2620 = icmp ne ptr %r2619, %r2602
  br i1 %r2620, label %drop_429, label %skip_drop_430
drop_429:
  call void @bs_dec_rc(ptr %r2619)
  br label %skip_drop_430
skip_drop_430:
  %r2621 = load ptr, ptr %r2561
  %r2622 = icmp ne ptr %r2621, %r2602
  br i1 %r2622, label %drop_431, label %skip_drop_432
drop_431:
  call void @bs_dec_rc(ptr %r2621)
  br label %skip_drop_432
skip_drop_432:
  %r2623 = load ptr, ptr %r2503
  %r2624 = icmp ne ptr %r2623, %r2602
  br i1 %r2624, label %drop_433, label %skip_drop_434
drop_433:
  call void @bs_dec_rc(ptr %r2623)
  br label %skip_drop_434
skip_drop_434:
  store ptr %r2602, ptr %r6
  br label %match_end_1
m_next_419:
  store ptr null, ptr %r6
  br label %match_end_1
match_end_1:
  %r2625 = load ptr, ptr %r6
  %r2626 = load ptr, ptr %r4
  %r2627 = icmp ne ptr %r2626, %r2625
  br i1 %r2627, label %drop_435, label %skip_drop_436
drop_435:
  call void @bs_dec_rc(ptr %r2626)
  br label %skip_drop_436
skip_drop_436:
  ret ptr %r2625
}

define ptr @bs_fn_core_llvm_ir_bs_emit_stmt(ptr %arg_ctx, ptr %arg_st) {
entry:
  %r1 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_st, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = alloca ptr
  store ptr %r3, ptr %r4
  call void @bs_inc_rc(ptr %r3)
  %r5 = load ptr, ptr %r2
  %r6 = alloca ptr
  %r7 = getelementptr i8, ptr %r5, i64 16
  %r8 = load i64, ptr %r7
  %r9 = icmp eq i64 %r8, 27
  br i1 %r9, label %m_hit_2, label %m_next_3
m_hit_2:
  %r10 = getelementptr i8, ptr %r5, i64 24
  %r11 = load i64, ptr %r10
  %r13 = icmp ne i64 %r11, 0
  %r12 = alloca i1
  store i1 %r13, ptr %r12
  %r14 = getelementptr i8, ptr %r5, i64 32
  %r15 = load i64, ptr %r14
  %r17 = inttoptr i64 %r15 to ptr
  %r16 = alloca ptr
  store ptr %r17, ptr %r16
  %r18 = getelementptr i8, ptr %r5, i64 40
  %r19 = load i64, ptr %r18
  %r21 = inttoptr i64 %r19 to ptr
  %r20 = alloca ptr
  store ptr %r21, ptr %r20
  %r22 = getelementptr i8, ptr %r5, i64 48
  %r23 = load i64, ptr %r22
  %r25 = inttoptr i64 %r23 to ptr
  %r24 = alloca ptr
  store ptr %r25, ptr %r24
  %r26 = load ptr, ptr %r4
  %r27 = load ptr, ptr %r24
  %r28 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r26, ptr %r27)
  %r29 = alloca ptr
  store ptr %r28, ptr %r29
  %r30 = load ptr, ptr %r20
  %r31 = call i8 @bs_str_eq(ptr %r30, ptr @.str_9)
  %r32 = icmp eq i8 %r31, 0
  %r33 = alloca ptr
  br i1 %r32, label %if_then_4, label %if_else_5
if_then_4:
  %r34 = load ptr, ptr %r20
  store ptr %r34, ptr %r33
  br label %if_end_6
if_else_5:
  %r35 = load ptr, ptr %r29
  %r36 = getelementptr i8, ptr %r35, i64 40
  %r37 = load ptr, ptr %r36
  store ptr %r37, ptr %r33
  br label %if_end_6
if_end_6:
  %r38 = load ptr, ptr %r33
  %r39 = alloca ptr
  store ptr %r38, ptr %r39
  call void @bs_inc_rc(ptr %r38)
  %r40 = load ptr, ptr %r20
  %r41 = call i8 @bs_str_eq(ptr %r40, ptr @.str_9)
  %r42 = icmp eq i8 %r41, 0
  %r43 = alloca ptr
  br i1 %r42, label %if_then_7, label %if_else_8
if_then_7:
  %r44 = load ptr, ptr %r20
  %r45 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r44)
  store ptr %r45, ptr %r43
  br label %if_end_9
if_else_8:
  %r46 = load ptr, ptr %r29
  %r47 = getelementptr i8, ptr %r46, i64 32
  %r48 = load ptr, ptr %r47
  store ptr %r48, ptr %r43
  br label %if_end_9
if_end_9:
  %r49 = load ptr, ptr %r43
  %r50 = alloca ptr
  store ptr %r49, ptr %r50
  call void @bs_inc_rc(ptr %r49)
  %r51 = load ptr, ptr %r29
  %r52 = getelementptr i8, ptr %r51, i64 16
  %r53 = load ptr, ptr %r52
  %r54 = load ptr, ptr %r29
  %r55 = getelementptr i8, ptr %r54, i64 24
  %r56 = load ptr, ptr %r55
  %r57 = load ptr, ptr %r29
  %r58 = getelementptr i8, ptr %r57, i64 32
  %r59 = load ptr, ptr %r58
  %r60 = load ptr, ptr %r50
  %r61 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r53, ptr %r56, ptr %r59, ptr %r60)
  %r62 = alloca ptr
  store ptr %r61, ptr %r62
  %r63 = load ptr, ptr %r62
  %r64 = getelementptr i8, ptr %r63, i64 16
  %r65 = load ptr, ptr %r64
  %r66 = getelementptr i8, ptr %r65, i64 16
  %r67 = load i64, ptr %r66
  %r68 = add i64 %r67, 1
  %r69 = alloca i64
  store i64 %r68, ptr %r69
  %r70 = load i64, ptr %r69
  %r71 = call ptr @bs_int_to_str(i64 %r70)
  %r72 = call ptr @bs_str_concat(ptr @.str_18, ptr %r71)
  %r73 = alloca ptr
  store ptr %r72, ptr %r73
  %r74 = load ptr, ptr %r62
  %r75 = getelementptr i8, ptr %r74, i64 16
  %r76 = load ptr, ptr %r75
  %r77 = load i64, ptr %r76
  %r78 = icmp eq i64 %r77, 1
  br i1 %r78, label %reuse_fast_10, label %reuse_slow_11
reuse_fast_10:
  br label %reuse_done_12
reuse_slow_11:
  %r79 = call ptr @bs_record_reuse(ptr %r76, i64 20)
  br label %reuse_done_12
reuse_done_12:
  %r80 = phi ptr [ %r76, %reuse_fast_10 ], [ %r79, %reuse_slow_11 ]
  %r81 = load i64, ptr %r69
  %r82 = getelementptr i8, ptr %r80, i64 16
  store i64 %r81, ptr %r82
  %r83 = load ptr, ptr %r73
  %r84 = call ptr @bs_str_concat(ptr @.str_21, ptr %r83)
  %r85 = call ptr @bs_str_concat(ptr %r84, ptr @.str_177)
  %r86 = load ptr, ptr %r50
  %r87 = call ptr @bs_str_concat(ptr %r85, ptr %r86)
  %r88 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r80, ptr %r87)
  store ptr %r88, ptr %r4
  %r89 = load ptr, ptr %r4
  %r90 = load ptr, ptr %r50
  %r91 = call ptr @bs_str_concat(ptr @.str_178, ptr %r90)
  %r92 = call ptr @bs_str_concat(ptr %r91, ptr @.str_160)
  %r93 = load ptr, ptr %r62
  %r94 = getelementptr inbounds i8, ptr %r93, i64 24
  %r95 = load ptr, ptr %r94
  %r96 = call ptr @bs_str_concat(ptr %r92, ptr %r95)
  %r97 = call ptr @bs_str_concat(ptr %r96, ptr @.str_36)
  %r98 = load ptr, ptr %r73
  %r99 = call ptr @bs_str_concat(ptr %r97, ptr %r98)
  %r100 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r89, ptr %r99)
  store ptr %r100, ptr %r4
  %r101 = load ptr, ptr %r4
  %r102 = load i64, ptr %r101
  %r103 = icmp eq i64 %r102, 1
  br i1 %r103, label %reuse_fast_13, label %reuse_slow_14
reuse_fast_13:
  br label %reuse_done_15
reuse_slow_14:
  %r104 = call ptr @bs_record_reuse(ptr %r101, i64 20)
  br label %reuse_done_15
reuse_done_15:
  %r105 = phi ptr [ %r101, %reuse_fast_13 ], [ %r104, %reuse_slow_14 ]
  %r106 = load ptr, ptr %r4
  %r107 = getelementptr i8, ptr %r106, i64 64
  %r108 = load ptr, ptr %r107
  %r109 = load ptr, ptr %r16
  %r110 = load ptr, ptr %r73
  call void @bs_inc_rc(ptr %r110)
  %r111 = ptrtoint ptr %r110 to i64
  %r112 = call ptr @bs_map_set(ptr %r108, ptr %r109, i64 %r111)
  call void @bs_inc_rc(ptr %r112)
  %r113 = getelementptr i8, ptr %r105, i64 64
  store ptr %r112, ptr %r113
  %r114 = load ptr, ptr %r4
  %r115 = getelementptr i8, ptr %r114, i64 72
  %r116 = load ptr, ptr %r115
  %r117 = load ptr, ptr %r16
  %r118 = load ptr, ptr %r50
  call void @bs_inc_rc(ptr %r118)
  %r119 = ptrtoint ptr %r118 to i64
  %r120 = call ptr @bs_map_set(ptr %r116, ptr %r117, i64 %r119)
  call void @bs_inc_rc(ptr %r120)
  %r121 = getelementptr i8, ptr %r105, i64 72
  store ptr %r120, ptr %r121
  %r122 = load ptr, ptr %r4
  %r123 = getelementptr i8, ptr %r122, i64 80
  %r124 = load ptr, ptr %r123
  %r125 = load ptr, ptr %r16
  %r126 = load ptr, ptr %r39
  call void @bs_inc_rc(ptr %r126)
  %r127 = ptrtoint ptr %r126 to i64
  %r128 = call ptr @bs_map_set(ptr %r124, ptr %r125, i64 %r127)
  call void @bs_inc_rc(ptr %r128)
  %r129 = getelementptr i8, ptr %r105, i64 80
  store ptr %r128, ptr %r129
  store ptr %r105, ptr %r4
  %r130 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r131 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r131)
  %r132 = getelementptr i8, ptr %r130, i64 16
  store ptr %r131, ptr %r132
  call void @bs_inc_rc(ptr @.str_55)
  %r133 = getelementptr i8, ptr %r130, i64 24
  store ptr @.str_55, ptr %r133
  call void @bs_inc_rc(ptr @.str_20)
  %r134 = getelementptr i8, ptr %r130, i64 32
  store ptr @.str_20, ptr %r134
  call void @bs_inc_rc(ptr @.str_56)
  %r135 = getelementptr i8, ptr %r130, i64 40
  store ptr @.str_56, ptr %r135
  %r136 = load ptr, ptr %r62
  %r137 = icmp ne ptr %r136, %r130
  br i1 %r137, label %drop_16, label %skip_drop_17
drop_16:
  call void @bs_dec_rc(ptr %r136)
  br label %skip_drop_17
skip_drop_17:
  %r138 = load ptr, ptr %r50
  %r139 = icmp ne ptr %r138, %r130
  br i1 %r139, label %drop_18, label %skip_drop_19
drop_18:
  call void @bs_dec_rc(ptr %r138)
  br label %skip_drop_19
skip_drop_19:
  %r140 = load ptr, ptr %r39
  %r141 = icmp ne ptr %r140, %r130
  br i1 %r141, label %drop_20, label %skip_drop_21
drop_20:
  call void @bs_dec_rc(ptr %r140)
  br label %skip_drop_21
skip_drop_21:
  %r142 = load ptr, ptr %r29
  %r143 = icmp ne ptr %r142, %r130
  br i1 %r143, label %drop_22, label %skip_drop_23
drop_22:
  call void @bs_dec_rc(ptr %r142)
  br label %skip_drop_23
skip_drop_23:
  store ptr %r130, ptr %r6
  br label %match_end_1
m_next_3:
  %r144 = getelementptr i8, ptr %r5, i64 16
  %r145 = load i64, ptr %r144
  %r146 = icmp eq i64 %r145, 28
  br i1 %r146, label %m_hit_24, label %m_next_25
m_hit_24:
  %r147 = getelementptr i8, ptr %r5, i64 24
  %r148 = load i64, ptr %r147
  %r150 = inttoptr i64 %r148 to ptr
  %r149 = alloca ptr
  store ptr %r150, ptr %r149
  %r151 = getelementptr i8, ptr %r5, i64 32
  %r152 = load i64, ptr %r151
  %r154 = inttoptr i64 %r152 to ptr
  %r153 = alloca ptr
  store ptr %r154, ptr %r153
  %r155 = load ptr, ptr %r4
  %r156 = load ptr, ptr %r153
  %r157 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r155, ptr %r156)
  %r158 = alloca ptr
  store ptr %r157, ptr %r158
  %r159 = load ptr, ptr %r158
  %r160 = getelementptr i8, ptr %r159, i64 16
  %r161 = load ptr, ptr %r160
  %r162 = getelementptr i8, ptr %r161, i64 64
  %r163 = load ptr, ptr %r162
  %r164 = load ptr, ptr %r149
  %r165 = call ptr @bs_map_get(ptr %r163, ptr %r164)
  %r169 = alloca ptr
  %r166 = getelementptr i8, ptr %r165, i64 16
  %r167 = load i64, ptr %r166
  %r168 = icmp eq i64 %r167, 0
  br i1 %r168, label %coal_fb_26, label %coal_ok_27
coal_fb_26:
  store ptr @.str_9, ptr %r169
  br label %coal_end_28
coal_ok_27:
  %r170 = getelementptr i8, ptr %r165, i64 24
  %r171 = load i64, ptr %r170
  %r172 = inttoptr i64 %r171 to ptr
  store ptr %r172, ptr %r169
  br label %coal_end_28
coal_end_28:
  %r173 = load ptr, ptr %r169
  %r174 = alloca ptr
  store ptr %r173, ptr %r174
  call void @bs_inc_rc(ptr %r173)
  %r175 = load ptr, ptr %r158
  %r176 = getelementptr i8, ptr %r175, i64 16
  %r177 = load ptr, ptr %r176
  %r178 = getelementptr i8, ptr %r177, i64 72
  %r179 = load ptr, ptr %r178
  %r180 = load ptr, ptr %r149
  %r181 = call ptr @bs_map_get(ptr %r179, ptr %r180)
  %r185 = alloca ptr
  %r182 = getelementptr i8, ptr %r181, i64 16
  %r183 = load i64, ptr %r182
  %r184 = icmp eq i64 %r183, 0
  br i1 %r184, label %coal_fb_29, label %coal_ok_30
coal_fb_29:
  %r186 = load ptr, ptr %r158
  %r187 = getelementptr i8, ptr %r186, i64 32
  %r188 = load ptr, ptr %r187
  store ptr %r188, ptr %r185
  br label %coal_end_31
coal_ok_30:
  %r189 = getelementptr i8, ptr %r181, i64 24
  %r190 = load i64, ptr %r189
  %r191 = inttoptr i64 %r190 to ptr
  store ptr %r191, ptr %r185
  br label %coal_end_31
coal_end_31:
  %r192 = load ptr, ptr %r185
  %r193 = alloca ptr
  store ptr %r192, ptr %r193
  call void @bs_inc_rc(ptr %r192)
  %r194 = load ptr, ptr %r158
  %r195 = getelementptr i8, ptr %r194, i64 16
  %r196 = load ptr, ptr %r195
  %r197 = load ptr, ptr %r158
  %r198 = getelementptr i8, ptr %r197, i64 24
  %r199 = load ptr, ptr %r198
  %r200 = load ptr, ptr %r158
  %r201 = getelementptr i8, ptr %r200, i64 32
  %r202 = load ptr, ptr %r201
  %r203 = load ptr, ptr %r193
  %r204 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r196, ptr %r199, ptr %r202, ptr %r203)
  %r205 = alloca ptr
  store ptr %r204, ptr %r205
  %r206 = load ptr, ptr %r205
  %r207 = getelementptr i8, ptr %r206, i64 16
  %r208 = load ptr, ptr %r207
  %r209 = load ptr, ptr %r193
  %r210 = call ptr @bs_str_concat(ptr @.str_178, ptr %r209)
  %r211 = call ptr @bs_str_concat(ptr %r210, ptr @.str_160)
  %r212 = load ptr, ptr %r205
  %r213 = getelementptr inbounds i8, ptr %r212, i64 24
  %r214 = load ptr, ptr %r213
  %r215 = call ptr @bs_str_concat(ptr %r211, ptr %r214)
  %r216 = call ptr @bs_str_concat(ptr %r215, ptr @.str_36)
  %r217 = load ptr, ptr %r174
  %r218 = call ptr @bs_str_concat(ptr %r216, ptr %r217)
  %r219 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r208, ptr %r218)
  store ptr %r219, ptr %r4
  %r220 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r221 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r221)
  %r222 = getelementptr i8, ptr %r220, i64 16
  store ptr %r221, ptr %r222
  call void @bs_inc_rc(ptr @.str_55)
  %r223 = getelementptr i8, ptr %r220, i64 24
  store ptr @.str_55, ptr %r223
  call void @bs_inc_rc(ptr @.str_20)
  %r224 = getelementptr i8, ptr %r220, i64 32
  store ptr @.str_20, ptr %r224
  call void @bs_inc_rc(ptr @.str_56)
  %r225 = getelementptr i8, ptr %r220, i64 40
  store ptr @.str_56, ptr %r225
  %r226 = load ptr, ptr %r205
  %r227 = icmp ne ptr %r226, %r220
  br i1 %r227, label %drop_32, label %skip_drop_33
drop_32:
  call void @bs_dec_rc(ptr %r226)
  br label %skip_drop_33
skip_drop_33:
  %r228 = load ptr, ptr %r193
  %r229 = icmp ne ptr %r228, %r220
  br i1 %r229, label %drop_34, label %skip_drop_35
drop_34:
  call void @bs_dec_rc(ptr %r228)
  br label %skip_drop_35
skip_drop_35:
  %r230 = load ptr, ptr %r174
  %r231 = icmp ne ptr %r230, %r220
  br i1 %r231, label %drop_36, label %skip_drop_37
drop_36:
  call void @bs_dec_rc(ptr %r230)
  br label %skip_drop_37
skip_drop_37:
  %r232 = load ptr, ptr %r158
  %r233 = icmp ne ptr %r232, %r220
  br i1 %r233, label %drop_38, label %skip_drop_39
drop_38:
  call void @bs_dec_rc(ptr %r232)
  br label %skip_drop_39
skip_drop_39:
  store ptr %r220, ptr %r6
  br label %match_end_1
m_next_25:
  %r234 = getelementptr i8, ptr %r5, i64 16
  %r235 = load i64, ptr %r234
  %r236 = icmp eq i64 %r235, 29
  br i1 %r236, label %m_hit_40, label %m_next_41
m_hit_40:
  %r237 = getelementptr i8, ptr %r5, i64 24
  %r238 = load i64, ptr %r237
  %r240 = inttoptr i64 %r238 to ptr
  %r239 = alloca ptr
  store ptr %r240, ptr %r239
  %r241 = load ptr, ptr %r4
  %r242 = load ptr, ptr %r239
  %r243 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r241, ptr %r242)
  %r244 = alloca ptr
  store ptr %r243, ptr %r244
  %r245 = load ptr, ptr %r244
  %r246 = getelementptr i8, ptr %r245, i64 16
  %r247 = load ptr, ptr %r246
  %r248 = load ptr, ptr %r244
  %r249 = getelementptr i8, ptr %r248, i64 24
  %r250 = load ptr, ptr %r249
  %r251 = load ptr, ptr %r244
  %r252 = getelementptr i8, ptr %r251, i64 32
  %r253 = load ptr, ptr %r252
  %r254 = load ptr, ptr %r244
  %r255 = getelementptr i8, ptr %r254, i64 16
  %r256 = load ptr, ptr %r255
  %r257 = getelementptr i8, ptr %r256, i64 88
  %r258 = load ptr, ptr %r257
  %r259 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r247, ptr %r250, ptr %r253, ptr %r258)
  %r260 = alloca ptr
  store ptr %r259, ptr %r260
  %r261 = load ptr, ptr %r260
  %r262 = getelementptr i8, ptr %r261, i64 16
  %r263 = load ptr, ptr %r262
  %r264 = load ptr, ptr %r260
  %r265 = getelementptr inbounds i8, ptr %r264, i64 16
  %r266 = load ptr, ptr %r265
  %r267 = getelementptr inbounds i8, ptr %r266, i64 88
  %r268 = load ptr, ptr %r267
  %r269 = call ptr @bs_str_concat(ptr @.str_257, ptr %r268)
  %r270 = call ptr @bs_str_concat(ptr %r269, ptr @.str_160)
  %r271 = load ptr, ptr %r260
  %r272 = getelementptr inbounds i8, ptr %r271, i64 24
  %r273 = load ptr, ptr %r272
  %r274 = call ptr @bs_str_concat(ptr %r270, ptr %r273)
  %r275 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r263, ptr %r274)
  store ptr %r275, ptr %r4
  %r276 = load ptr, ptr %r4
  %r277 = load i64, ptr %r276
  %r278 = icmp eq i64 %r277, 1
  br i1 %r278, label %reuse_fast_42, label %reuse_slow_43
reuse_fast_42:
  br label %reuse_done_44
reuse_slow_43:
  %r279 = call ptr @bs_record_reuse(ptr %r276, i64 20)
  br label %reuse_done_44
reuse_done_44:
  %r280 = phi ptr [ %r276, %reuse_fast_42 ], [ %r279, %reuse_slow_43 ]
  %r281 = getelementptr i8, ptr %r280, i64 96
  store i1 true, ptr %r281
  store ptr %r280, ptr %r4
  %r282 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r283 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r283)
  %r284 = getelementptr i8, ptr %r282, i64 16
  store ptr %r283, ptr %r284
  %r285 = load ptr, ptr %r260
  %r286 = getelementptr i8, ptr %r285, i64 24
  %r287 = load ptr, ptr %r286
  call void @bs_inc_rc(ptr %r287)
  %r288 = getelementptr i8, ptr %r282, i64 24
  store ptr %r287, ptr %r288
  %r289 = load ptr, ptr %r4
  %r290 = getelementptr i8, ptr %r289, i64 88
  %r291 = load ptr, ptr %r290
  call void @bs_inc_rc(ptr %r291)
  %r292 = getelementptr i8, ptr %r282, i64 32
  store ptr %r291, ptr %r292
  %r293 = load ptr, ptr %r244
  %r294 = getelementptr i8, ptr %r293, i64 40
  %r295 = load ptr, ptr %r294
  call void @bs_inc_rc(ptr %r295)
  %r296 = getelementptr i8, ptr %r282, i64 40
  store ptr %r295, ptr %r296
  %r297 = load ptr, ptr %r260
  %r298 = icmp ne ptr %r297, %r282
  br i1 %r298, label %drop_45, label %skip_drop_46
drop_45:
  call void @bs_dec_rc(ptr %r297)
  br label %skip_drop_46
skip_drop_46:
  %r299 = load ptr, ptr %r244
  %r300 = icmp ne ptr %r299, %r282
  br i1 %r300, label %drop_47, label %skip_drop_48
drop_47:
  call void @bs_dec_rc(ptr %r299)
  br label %skip_drop_48
skip_drop_48:
  store ptr %r282, ptr %r6
  br label %match_end_1
m_next_41:
  %r301 = getelementptr i8, ptr %r5, i64 16
  %r302 = load i64, ptr %r301
  %r303 = icmp eq i64 %r302, 32
  br i1 %r303, label %m_hit_49, label %m_next_50
m_hit_49:
  %r304 = load ptr, ptr %r4
  %r305 = getelementptr i8, ptr %r304, i64 112
  %r306 = load ptr, ptr %r305
  %r307 = getelementptr i8, ptr %r306, i64 12
  %r308 = load i32, ptr %r307
  %r309 = zext i32 %r308 to i64
  %r310 = alloca i64
  store i64 %r309, ptr %r310
  %r311 = load i64, ptr %r310
  %r312 = icmp sgt i64 %r311, 0
  %r313 = alloca i64
  br i1 %r312, label %if_then_51, label %if_else_52
if_then_51:
  %r314 = load ptr, ptr %r4
  %r315 = getelementptr i8, ptr %r314, i64 112
  %r316 = load ptr, ptr %r315
  %r317 = load i64, ptr %r310
  %r318 = sub i64 %r317, 1
  %r319 = getelementptr inbounds i8, ptr %r316, i64 24
  %r320 = load ptr, ptr %r319
  %r321 = getelementptr inbounds i64, ptr %r320, i64 %r318
  %r322 = load i64, ptr %r321
  %r323 = inttoptr i64 %r322 to ptr
  %r324 = alloca ptr
  store ptr %r323, ptr %r324
  call void @bs_inc_rc(ptr %r323)
  %r325 = load ptr, ptr %r4
  %r326 = load ptr, ptr %r324
  %r327 = call ptr @bs_str_concat(ptr @.str_165, ptr %r326)
  %r328 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r325, ptr %r327)
  store ptr %r328, ptr %r4
  %r329 = load ptr, ptr %r4
  %r330 = load i64, ptr %r329
  %r331 = icmp eq i64 %r330, 1
  br i1 %r331, label %reuse_fast_54, label %reuse_slow_55
reuse_fast_54:
  br label %reuse_done_56
reuse_slow_55:
  %r332 = call ptr @bs_record_reuse(ptr %r329, i64 20)
  br label %reuse_done_56
reuse_done_56:
  %r333 = phi ptr [ %r329, %reuse_fast_54 ], [ %r332, %reuse_slow_55 ]
  %r334 = getelementptr i8, ptr %r333, i64 96
  store i1 true, ptr %r334
  store ptr %r333, ptr %r4
  %r335 = load ptr, ptr %r324
  call void @bs_dec_rc(ptr %r335)
  store i64 0, ptr %r313
  br label %if_end_53
if_else_52:
  store i64 0, ptr %r313
  br label %if_end_53
if_end_53:
  %r336 = load i64, ptr %r313
  %r337 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r338 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r338)
  %r339 = getelementptr i8, ptr %r337, i64 16
  store ptr %r338, ptr %r339
  call void @bs_inc_rc(ptr @.str_55)
  %r340 = getelementptr i8, ptr %r337, i64 24
  store ptr @.str_55, ptr %r340
  call void @bs_inc_rc(ptr @.str_20)
  %r341 = getelementptr i8, ptr %r337, i64 32
  store ptr @.str_20, ptr %r341
  call void @bs_inc_rc(ptr @.str_56)
  %r342 = getelementptr i8, ptr %r337, i64 40
  store ptr @.str_56, ptr %r342
  store ptr %r337, ptr %r6
  br label %match_end_1
m_next_50:
  %r343 = getelementptr i8, ptr %r5, i64 16
  %r344 = load i64, ptr %r343
  %r345 = icmp eq i64 %r344, 33
  br i1 %r345, label %m_hit_57, label %m_next_58
m_hit_57:
  %r346 = load ptr, ptr %r4
  %r347 = getelementptr i8, ptr %r346, i64 104
  %r348 = load ptr, ptr %r347
  %r349 = getelementptr i8, ptr %r348, i64 12
  %r350 = load i32, ptr %r349
  %r351 = zext i32 %r350 to i64
  %r352 = alloca i64
  store i64 %r351, ptr %r352
  %r353 = load i64, ptr %r352
  %r354 = icmp sgt i64 %r353, 0
  %r355 = alloca i64
  br i1 %r354, label %if_then_59, label %if_else_60
if_then_59:
  %r356 = load ptr, ptr %r4
  %r357 = getelementptr i8, ptr %r356, i64 104
  %r358 = load ptr, ptr %r357
  %r359 = load i64, ptr %r352
  %r360 = sub i64 %r359, 1
  %r361 = getelementptr inbounds i8, ptr %r358, i64 24
  %r362 = load ptr, ptr %r361
  %r363 = getelementptr inbounds i64, ptr %r362, i64 %r360
  %r364 = load i64, ptr %r363
  %r365 = inttoptr i64 %r364 to ptr
  %r366 = alloca ptr
  store ptr %r365, ptr %r366
  call void @bs_inc_rc(ptr %r365)
  %r367 = load ptr, ptr %r4
  %r368 = load ptr, ptr %r366
  %r369 = call ptr @bs_str_concat(ptr @.str_165, ptr %r368)
  %r370 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r367, ptr %r369)
  store ptr %r370, ptr %r4
  %r371 = load ptr, ptr %r4
  %r372 = load i64, ptr %r371
  %r373 = icmp eq i64 %r372, 1
  br i1 %r373, label %reuse_fast_62, label %reuse_slow_63
reuse_fast_62:
  br label %reuse_done_64
reuse_slow_63:
  %r374 = call ptr @bs_record_reuse(ptr %r371, i64 20)
  br label %reuse_done_64
reuse_done_64:
  %r375 = phi ptr [ %r371, %reuse_fast_62 ], [ %r374, %reuse_slow_63 ]
  %r376 = getelementptr i8, ptr %r375, i64 96
  store i1 true, ptr %r376
  store ptr %r375, ptr %r4
  %r377 = load ptr, ptr %r366
  call void @bs_dec_rc(ptr %r377)
  store i64 0, ptr %r355
  br label %if_end_61
if_else_60:
  store i64 0, ptr %r355
  br label %if_end_61
if_end_61:
  %r378 = load i64, ptr %r355
  %r379 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r380 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r380)
  %r381 = getelementptr i8, ptr %r379, i64 16
  store ptr %r380, ptr %r381
  call void @bs_inc_rc(ptr @.str_55)
  %r382 = getelementptr i8, ptr %r379, i64 24
  store ptr @.str_55, ptr %r382
  call void @bs_inc_rc(ptr @.str_20)
  %r383 = getelementptr i8, ptr %r379, i64 32
  store ptr @.str_20, ptr %r383
  call void @bs_inc_rc(ptr @.str_56)
  %r384 = getelementptr i8, ptr %r379, i64 40
  store ptr @.str_56, ptr %r384
  store ptr %r379, ptr %r6
  br label %match_end_1
m_next_58:
  %r385 = getelementptr i8, ptr %r5, i64 16
  %r386 = load i64, ptr %r385
  %r387 = icmp eq i64 %r386, 30
  br i1 %r387, label %m_hit_65, label %m_next_66
m_hit_65:
  %r388 = getelementptr i8, ptr %r5, i64 24
  %r389 = load i64, ptr %r388
  %r391 = inttoptr i64 %r389 to ptr
  %r390 = alloca ptr
  store ptr %r391, ptr %r390
  %r392 = getelementptr i8, ptr %r5, i64 32
  %r393 = load i64, ptr %r392
  %r395 = inttoptr i64 %r393 to ptr
  %r394 = alloca ptr
  store ptr %r395, ptr %r394
  %r396 = load ptr, ptr %r4
  %r397 = getelementptr i8, ptr %r396, i64 24
  %r398 = load i64, ptr %r397
  %r399 = add i64 %r398, 1
  %r400 = alloca i64
  store i64 %r399, ptr %r400
  %r401 = load ptr, ptr %r4
  %r402 = getelementptr i8, ptr %r401, i64 24
  %r403 = load i64, ptr %r402
  %r404 = add i64 %r403, 2
  %r405 = alloca i64
  store i64 %r404, ptr %r405
  %r406 = load ptr, ptr %r4
  %r407 = getelementptr i8, ptr %r406, i64 24
  %r408 = load i64, ptr %r407
  %r409 = add i64 %r408, 3
  %r410 = alloca i64
  store i64 %r409, ptr %r410
  %r411 = load i64, ptr %r400
  %r412 = call ptr @bs_int_to_str(i64 %r411)
  %r413 = call ptr @bs_str_concat(ptr @.str_258, ptr %r412)
  %r414 = alloca ptr
  store ptr %r413, ptr %r414
  %r415 = load i64, ptr %r405
  %r416 = call ptr @bs_int_to_str(i64 %r415)
  %r417 = call ptr @bs_str_concat(ptr @.str_259, ptr %r416)
  %r418 = alloca ptr
  store ptr %r417, ptr %r418
  %r419 = load i64, ptr %r410
  %r420 = call ptr @bs_int_to_str(i64 %r419)
  %r421 = call ptr @bs_str_concat(ptr @.str_260, ptr %r420)
  %r422 = alloca ptr
  store ptr %r421, ptr %r422
  %r423 = load ptr, ptr %r4
  %r424 = load i64, ptr %r423
  %r425 = icmp eq i64 %r424, 1
  br i1 %r425, label %reuse_fast_67, label %reuse_slow_68
reuse_fast_67:
  br label %reuse_done_69
reuse_slow_68:
  %r426 = call ptr @bs_record_reuse(ptr %r423, i64 20)
  br label %reuse_done_69
reuse_done_69:
  %r427 = phi ptr [ %r423, %reuse_fast_67 ], [ %r426, %reuse_slow_68 ]
  %r428 = load i64, ptr %r410
  %r429 = getelementptr i8, ptr %r427, i64 24
  store i64 %r428, ptr %r429
  store ptr %r427, ptr %r4
  %r430 = load ptr, ptr %r4
  %r431 = load ptr, ptr %r414
  %r432 = call ptr @bs_str_concat(ptr @.str_165, ptr %r431)
  %r433 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r430, ptr %r432)
  store ptr %r433, ptr %r4
  %r434 = load ptr, ptr %r4
  %r435 = load ptr, ptr %r414
  %r436 = call ptr @bs_str_concat(ptr %r435, ptr @.str_176)
  %r437 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r434, ptr %r436)
  store ptr %r437, ptr %r4
  %r438 = load ptr, ptr %r4
  %r439 = load ptr, ptr %r390
  %r440 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r438, ptr %r439)
  %r441 = alloca ptr
  store ptr %r440, ptr %r441
  %r442 = load ptr, ptr %r441
  %r443 = getelementptr i8, ptr %r442, i64 16
  %r444 = load ptr, ptr %r443
  %r445 = load ptr, ptr %r441
  %r446 = getelementptr i8, ptr %r445, i64 24
  %r447 = load ptr, ptr %r446
  %r448 = load ptr, ptr %r441
  %r449 = getelementptr i8, ptr %r448, i64 32
  %r450 = load ptr, ptr %r449
  %r451 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r444, ptr %r447, ptr %r450, ptr @.str_19)
  %r452 = alloca ptr
  store ptr %r451, ptr %r452
  %r453 = load ptr, ptr %r452
  %r454 = getelementptr i8, ptr %r453, i64 16
  %r455 = load ptr, ptr %r454
  %r456 = load ptr, ptr %r452
  %r457 = getelementptr inbounds i8, ptr %r456, i64 24
  %r458 = load ptr, ptr %r457
  %r459 = call ptr @bs_str_concat(ptr @.str_192, ptr %r458)
  %r460 = call ptr @bs_str_concat(ptr %r459, ptr @.str_172)
  %r461 = load ptr, ptr %r418
  %r462 = call ptr @bs_str_concat(ptr %r460, ptr %r461)
  %r463 = call ptr @bs_str_concat(ptr %r462, ptr @.str_172)
  %r464 = load ptr, ptr %r422
  %r465 = call ptr @bs_str_concat(ptr %r463, ptr %r464)
  %r466 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r455, ptr %r465)
  store ptr %r466, ptr %r4
  %r467 = load ptr, ptr %r4
  %r468 = load ptr, ptr %r418
  %r469 = call ptr @bs_str_concat(ptr %r468, ptr @.str_176)
  %r470 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r467, ptr %r469)
  store ptr %r470, ptr %r4
  %r471 = load ptr, ptr %r4
  %r472 = getelementptr i8, ptr %r471, i64 104
  %r473 = load ptr, ptr %r472
  %r474 = alloca ptr
  store ptr %r473, ptr %r474
  call void @bs_inc_rc(ptr %r473)
  %r475 = load ptr, ptr %r4
  %r476 = getelementptr i8, ptr %r475, i64 112
  %r477 = load ptr, ptr %r476
  %r478 = alloca ptr
  store ptr %r477, ptr %r478
  call void @bs_inc_rc(ptr %r477)
  %r479 = load ptr, ptr %r4
  %r480 = load i64, ptr %r479
  %r481 = icmp eq i64 %r480, 1
  br i1 %r481, label %reuse_fast_70, label %reuse_slow_71
reuse_fast_70:
  br label %reuse_done_72
reuse_slow_71:
  %r482 = call ptr @bs_record_reuse(ptr %r479, i64 20)
  br label %reuse_done_72
reuse_done_72:
  %r483 = phi ptr [ %r479, %reuse_fast_70 ], [ %r482, %reuse_slow_71 ]
  %r484 = getelementptr i8, ptr %r483, i64 96
  store i1 false, ptr %r484
  %r485 = load ptr, ptr %r474
  %r486 = load ptr, ptr %r414
  call void @bs_inc_rc(ptr %r486)
  %r487 = ptrtoint ptr %r486 to i64
  %r488 = call ptr @bs_list_push(ptr %r485, i64 %r487)
  call void @bs_inc_rc(ptr %r488)
  %r489 = getelementptr i8, ptr %r483, i64 104
  store ptr %r488, ptr %r489
  %r490 = load ptr, ptr %r478
  %r491 = load ptr, ptr %r422
  call void @bs_inc_rc(ptr %r491)
  %r492 = ptrtoint ptr %r491 to i64
  %r493 = call ptr @bs_list_push(ptr %r490, i64 %r492)
  call void @bs_inc_rc(ptr %r493)
  %r494 = getelementptr i8, ptr %r483, i64 112
  store ptr %r493, ptr %r494
  store ptr %r483, ptr %r4
  %r495 = load ptr, ptr %r4
  %r496 = load ptr, ptr %r394
  %r497 = call ptr @bs_fn_core_llvm_ir_bs_emit_block(ptr %r495, ptr %r496)
  %r498 = alloca ptr
  store ptr %r497, ptr %r498
  %r499 = load ptr, ptr %r498
  %r500 = getelementptr i8, ptr %r499, i64 16
  %r501 = load ptr, ptr %r500
  %r502 = load i64, ptr %r501
  %r503 = icmp eq i64 %r502, 1
  br i1 %r503, label %reuse_fast_73, label %reuse_slow_74
reuse_fast_73:
  br label %reuse_done_75
reuse_slow_74:
  %r504 = call ptr @bs_record_reuse(ptr %r501, i64 20)
  br label %reuse_done_75
reuse_done_75:
  %r505 = phi ptr [ %r501, %reuse_fast_73 ], [ %r504, %reuse_slow_74 ]
  %r506 = load ptr, ptr %r474
  call void @bs_inc_rc(ptr %r506)
  %r507 = getelementptr i8, ptr %r505, i64 104
  store ptr %r506, ptr %r507
  %r508 = load ptr, ptr %r478
  call void @bs_inc_rc(ptr %r508)
  %r509 = getelementptr i8, ptr %r505, i64 112
  store ptr %r508, ptr %r509
  store ptr %r505, ptr %r4
  %r510 = load ptr, ptr %r4
  %r511 = getelementptr i8, ptr %r510, i64 96
  %r512 = load i1, ptr %r511
  %r513 = xor i1 %r512, true
  %r514 = alloca i64
  br i1 %r513, label %if_then_76, label %if_else_77
if_then_76:
  %r515 = load ptr, ptr %r4
  %r516 = load ptr, ptr %r414
  %r517 = call ptr @bs_str_concat(ptr @.str_165, ptr %r516)
  %r518 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r515, ptr %r517)
  store ptr %r518, ptr %r4
  store i64 0, ptr %r514
  br label %if_end_78
if_else_77:
  store i64 0, ptr %r514
  br label %if_end_78
if_end_78:
  %r519 = load i64, ptr %r514
  %r520 = load ptr, ptr %r4
  %r521 = load i64, ptr %r520
  %r522 = icmp eq i64 %r521, 1
  br i1 %r522, label %reuse_fast_79, label %reuse_slow_80
reuse_fast_79:
  br label %reuse_done_81
reuse_slow_80:
  %r523 = call ptr @bs_record_reuse(ptr %r520, i64 20)
  br label %reuse_done_81
reuse_done_81:
  %r524 = phi ptr [ %r520, %reuse_fast_79 ], [ %r523, %reuse_slow_80 ]
  %r525 = getelementptr i8, ptr %r524, i64 96
  store i1 false, ptr %r525
  %r526 = load ptr, ptr %r422
  %r527 = call ptr @bs_str_concat(ptr %r526, ptr @.str_176)
  %r528 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r524, ptr %r527)
  store ptr %r528, ptr %r4
  %r529 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r530 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r530)
  %r531 = getelementptr i8, ptr %r529, i64 16
  store ptr %r530, ptr %r531
  call void @bs_inc_rc(ptr @.str_55)
  %r532 = getelementptr i8, ptr %r529, i64 24
  store ptr @.str_55, ptr %r532
  call void @bs_inc_rc(ptr @.str_20)
  %r533 = getelementptr i8, ptr %r529, i64 32
  store ptr @.str_20, ptr %r533
  call void @bs_inc_rc(ptr @.str_56)
  %r534 = getelementptr i8, ptr %r529, i64 40
  store ptr @.str_56, ptr %r534
  %r535 = load ptr, ptr %r498
  %r536 = icmp ne ptr %r535, %r529
  br i1 %r536, label %drop_82, label %skip_drop_83
drop_82:
  call void @bs_dec_rc(ptr %r535)
  br label %skip_drop_83
skip_drop_83:
  %r537 = load ptr, ptr %r478
  %r538 = icmp ne ptr %r537, %r529
  br i1 %r538, label %drop_84, label %skip_drop_85
drop_84:
  call void @bs_dec_rc(ptr %r537)
  br label %skip_drop_85
skip_drop_85:
  %r539 = load ptr, ptr %r474
  %r540 = icmp ne ptr %r539, %r529
  br i1 %r540, label %drop_86, label %skip_drop_87
drop_86:
  call void @bs_dec_rc(ptr %r539)
  br label %skip_drop_87
skip_drop_87:
  %r541 = load ptr, ptr %r452
  %r542 = icmp ne ptr %r541, %r529
  br i1 %r542, label %drop_88, label %skip_drop_89
drop_88:
  call void @bs_dec_rc(ptr %r541)
  br label %skip_drop_89
skip_drop_89:
  %r543 = load ptr, ptr %r441
  %r544 = icmp ne ptr %r543, %r529
  br i1 %r544, label %drop_90, label %skip_drop_91
drop_90:
  call void @bs_dec_rc(ptr %r543)
  br label %skip_drop_91
skip_drop_91:
  store ptr %r529, ptr %r6
  br label %match_end_1
m_next_66:
  %r545 = getelementptr i8, ptr %r5, i64 16
  %r546 = load i64, ptr %r545
  %r547 = icmp eq i64 %r546, 31
  br i1 %r547, label %m_hit_92, label %m_next_93
m_hit_92:
  %r548 = getelementptr i8, ptr %r5, i64 24
  %r549 = load i64, ptr %r548
  %r551 = inttoptr i64 %r549 to ptr
  %r550 = alloca ptr
  store ptr %r551, ptr %r550
  %r552 = getelementptr i8, ptr %r5, i64 32
  %r553 = load i64, ptr %r552
  %r555 = inttoptr i64 %r553 to ptr
  %r554 = alloca ptr
  store ptr %r555, ptr %r554
  %r556 = getelementptr i8, ptr %r5, i64 40
  %r557 = load i64, ptr %r556
  %r559 = inttoptr i64 %r557 to ptr
  %r558 = alloca ptr
  store ptr %r559, ptr %r558
  %r560 = load ptr, ptr %r4
  %r561 = load ptr, ptr %r554
  %r562 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r560, ptr %r561)
  %r563 = alloca ptr
  store ptr %r562, ptr %r563
  %r564 = load ptr, ptr %r563
  %r565 = getelementptr i8, ptr %r564, i64 16
  %r566 = load ptr, ptr %r565
  %r567 = load ptr, ptr %r563
  %r568 = getelementptr i8, ptr %r567, i64 24
  %r569 = load ptr, ptr %r568
  %r570 = load ptr, ptr %r563
  %r571 = getelementptr i8, ptr %r570, i64 32
  %r572 = load ptr, ptr %r571
  %r573 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r566, ptr %r569, ptr %r572, ptr @.str_11)
  %r574 = alloca ptr
  store ptr %r573, ptr %r574
  %r575 = load ptr, ptr %r563
  %r576 = getelementptr i8, ptr %r575, i64 40
  %r577 = load ptr, ptr %r576
  %r578 = call ptr @bs_fn_core_llvm_ir_bs_list_elem_ty(ptr %r577)
  %r579 = alloca ptr
  store ptr %r578, ptr %r579
  %r580 = load ptr, ptr %r579
  %r581 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r580)
  %r582 = alloca ptr
  store ptr %r581, ptr %r582
  %r583 = load ptr, ptr %r574
  %r584 = getelementptr i8, ptr %r583, i64 16
  %r585 = load ptr, ptr %r584
  %r586 = getelementptr i8, ptr %r585, i64 16
  %r587 = load i64, ptr %r586
  %r588 = add i64 %r587, 1
  %r589 = alloca i64
  store i64 %r588, ptr %r589
  %r590 = load ptr, ptr %r574
  %r591 = getelementptr i8, ptr %r590, i64 16
  %r592 = load ptr, ptr %r591
  %r593 = getelementptr i8, ptr %r592, i64 16
  %r594 = load i64, ptr %r593
  %r595 = add i64 %r594, 2
  %r596 = alloca i64
  store i64 %r595, ptr %r596
  %r597 = load ptr, ptr %r574
  %r598 = getelementptr i8, ptr %r597, i64 16
  %r599 = load ptr, ptr %r598
  %r600 = getelementptr i8, ptr %r599, i64 16
  %r601 = load i64, ptr %r600
  %r602 = add i64 %r601, 3
  %r603 = alloca i64
  store i64 %r602, ptr %r603
  %r604 = load ptr, ptr %r574
  %r605 = getelementptr i8, ptr %r604, i64 16
  %r606 = load ptr, ptr %r605
  %r607 = getelementptr i8, ptr %r606, i64 16
  %r608 = load i64, ptr %r607
  %r609 = add i64 %r608, 4
  %r610 = alloca i64
  store i64 %r609, ptr %r610
  %r611 = load ptr, ptr %r574
  %r612 = getelementptr i8, ptr %r611, i64 16
  %r613 = load ptr, ptr %r612
  %r614 = getelementptr i8, ptr %r613, i64 16
  %r615 = load i64, ptr %r614
  %r616 = add i64 %r615, 5
  %r617 = alloca i64
  store i64 %r616, ptr %r617
  %r618 = load ptr, ptr %r574
  %r619 = getelementptr i8, ptr %r618, i64 16
  %r620 = load ptr, ptr %r619
  %r621 = getelementptr i8, ptr %r620, i64 16
  %r622 = load i64, ptr %r621
  %r623 = add i64 %r622, 6
  %r624 = alloca i64
  store i64 %r623, ptr %r624
  %r625 = load ptr, ptr %r574
  %r626 = getelementptr i8, ptr %r625, i64 16
  %r627 = load ptr, ptr %r626
  %r628 = getelementptr i8, ptr %r627, i64 16
  %r629 = load i64, ptr %r628
  %r630 = add i64 %r629, 7
  %r631 = alloca i64
  store i64 %r630, ptr %r631
  %r632 = load ptr, ptr %r574
  %r633 = getelementptr i8, ptr %r632, i64 16
  %r634 = load ptr, ptr %r633
  %r635 = getelementptr i8, ptr %r634, i64 24
  %r636 = load i64, ptr %r635
  %r637 = add i64 %r636, 1
  %r638 = alloca i64
  store i64 %r637, ptr %r638
  %r639 = load ptr, ptr %r574
  %r640 = getelementptr i8, ptr %r639, i64 16
  %r641 = load ptr, ptr %r640
  %r642 = getelementptr i8, ptr %r641, i64 24
  %r643 = load i64, ptr %r642
  %r644 = add i64 %r643, 2
  %r645 = alloca i64
  store i64 %r644, ptr %r645
  %r646 = load ptr, ptr %r574
  %r647 = getelementptr i8, ptr %r646, i64 16
  %r648 = load ptr, ptr %r647
  %r649 = getelementptr i8, ptr %r648, i64 24
  %r650 = load i64, ptr %r649
  %r651 = add i64 %r650, 3
  %r652 = alloca i64
  store i64 %r651, ptr %r652
  %r653 = load ptr, ptr %r574
  %r654 = getelementptr i8, ptr %r653, i64 16
  %r655 = load ptr, ptr %r654
  %r656 = getelementptr i8, ptr %r655, i64 24
  %r657 = load i64, ptr %r656
  %r658 = add i64 %r657, 4
  %r659 = alloca i64
  store i64 %r658, ptr %r659
  %r660 = load i64, ptr %r638
  %r661 = call ptr @bs_int_to_str(i64 %r660)
  %r662 = call ptr @bs_str_concat(ptr @.str_261, ptr %r661)
  %r663 = alloca ptr
  store ptr %r662, ptr %r663
  %r664 = load i64, ptr %r645
  %r665 = call ptr @bs_int_to_str(i64 %r664)
  %r666 = call ptr @bs_str_concat(ptr @.str_262, ptr %r665)
  %r667 = alloca ptr
  store ptr %r666, ptr %r667
  %r668 = load i64, ptr %r652
  %r669 = call ptr @bs_int_to_str(i64 %r668)
  %r670 = call ptr @bs_str_concat(ptr @.str_263, ptr %r669)
  %r671 = alloca ptr
  store ptr %r670, ptr %r671
  %r672 = load i64, ptr %r659
  %r673 = call ptr @bs_int_to_str(i64 %r672)
  %r674 = call ptr @bs_str_concat(ptr @.str_264, ptr %r673)
  %r675 = alloca ptr
  store ptr %r674, ptr %r675
  %r676 = load ptr, ptr %r574
  %r677 = getelementptr i8, ptr %r676, i64 16
  %r678 = load ptr, ptr %r677
  %r679 = load i64, ptr %r678
  %r680 = icmp eq i64 %r679, 1
  br i1 %r680, label %reuse_fast_94, label %reuse_slow_95
reuse_fast_94:
  br label %reuse_done_96
reuse_slow_95:
  %r681 = call ptr @bs_record_reuse(ptr %r678, i64 20)
  br label %reuse_done_96
reuse_done_96:
  %r682 = phi ptr [ %r678, %reuse_fast_94 ], [ %r681, %reuse_slow_95 ]
  %r683 = load i64, ptr %r631
  %r684 = getelementptr i8, ptr %r682, i64 16
  store i64 %r683, ptr %r684
  %r685 = load i64, ptr %r659
  %r686 = getelementptr i8, ptr %r682, i64 24
  store i64 %r685, ptr %r686
  store ptr %r682, ptr %r4
  %r687 = load ptr, ptr %r4
  %r688 = load i64, ptr %r589
  %r689 = call ptr @bs_int_to_str(i64 %r688)
  %r690 = call ptr @bs_str_concat(ptr @.str_40, ptr %r689)
  %r691 = call ptr @bs_str_concat(ptr %r690, ptr @.str_41)
  %r692 = load ptr, ptr %r574
  %r693 = getelementptr inbounds i8, ptr %r692, i64 24
  %r694 = load ptr, ptr %r693
  %r695 = call ptr @bs_str_concat(ptr %r691, ptr %r694)
  %r696 = call ptr @bs_str_concat(ptr %r695, ptr @.str_114)
  %r697 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r687, ptr %r696)
  store ptr %r697, ptr %r4
  %r698 = load ptr, ptr %r4
  %r699 = load i64, ptr %r596
  %r700 = call ptr @bs_int_to_str(i64 %r699)
  %r701 = call ptr @bs_str_concat(ptr @.str_40, ptr %r700)
  %r702 = call ptr @bs_str_concat(ptr %r701, ptr @.str_115)
  %r703 = load i64, ptr %r589
  %r704 = call ptr @bs_int_to_str(i64 %r703)
  %r705 = call ptr @bs_str_concat(ptr %r702, ptr %r704)
  %r706 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r698, ptr %r705)
  store ptr %r706, ptr %r4
  %r707 = load ptr, ptr %r4
  %r708 = load i64, ptr %r603
  %r709 = call ptr @bs_int_to_str(i64 %r708)
  %r710 = call ptr @bs_str_concat(ptr @.str_40, ptr %r709)
  %r711 = call ptr @bs_str_concat(ptr %r710, ptr @.str_116)
  %r712 = load i64, ptr %r596
  %r713 = call ptr @bs_int_to_str(i64 %r712)
  %r714 = call ptr @bs_str_concat(ptr %r711, ptr %r713)
  %r715 = call ptr @bs_str_concat(ptr %r714, ptr @.str_23)
  %r716 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r707, ptr %r715)
  store ptr %r716, ptr %r4
  %r717 = load ptr, ptr %r4
  %r718 = load i64, ptr %r610
  %r719 = call ptr @bs_int_to_str(i64 %r718)
  %r720 = call ptr @bs_str_concat(ptr @.str_40, ptr %r719)
  %r721 = call ptr @bs_str_concat(ptr %r720, ptr @.str_41)
  %r722 = load ptr, ptr %r574
  %r723 = getelementptr inbounds i8, ptr %r722, i64 24
  %r724 = load ptr, ptr %r723
  %r725 = call ptr @bs_str_concat(ptr %r721, ptr %r724)
  %r726 = call ptr @bs_str_concat(ptr %r725, ptr @.str_241)
  %r727 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r717, ptr %r726)
  store ptr %r727, ptr %r4
  %r728 = load ptr, ptr %r4
  %r729 = load i64, ptr %r617
  %r730 = call ptr @bs_int_to_str(i64 %r729)
  %r731 = call ptr @bs_str_concat(ptr @.str_40, ptr %r730)
  %r732 = call ptr @bs_str_concat(ptr %r731, ptr @.str_242)
  %r733 = load i64, ptr %r610
  %r734 = call ptr @bs_int_to_str(i64 %r733)
  %r735 = call ptr @bs_str_concat(ptr %r732, ptr %r734)
  %r736 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r728, ptr %r735)
  store ptr %r736, ptr %r4
  %r737 = load ptr, ptr %r4
  %r738 = load i64, ptr %r624
  %r739 = call ptr @bs_int_to_str(i64 %r738)
  %r740 = call ptr @bs_str_concat(ptr @.str_40, ptr %r739)
  %r741 = call ptr @bs_str_concat(ptr %r740, ptr @.str_253)
  %r742 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r737, ptr %r741)
  store ptr %r742, ptr %r4
  %r743 = load ptr, ptr %r4
  %r744 = load i64, ptr %r624
  %r745 = call ptr @bs_int_to_str(i64 %r744)
  %r746 = call ptr @bs_str_concat(ptr @.str_265, ptr %r745)
  %r747 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r743, ptr %r746)
  store ptr %r747, ptr %r4
  %r748 = load ptr, ptr %r4
  %r749 = load i64, ptr %r631
  %r750 = call ptr @bs_int_to_str(i64 %r749)
  %r751 = call ptr @bs_str_concat(ptr @.str_40, ptr %r750)
  %r752 = call ptr @bs_str_concat(ptr %r751, ptr @.str_177)
  %r753 = load ptr, ptr %r582
  %r754 = call ptr @bs_str_concat(ptr %r752, ptr %r753)
  %r755 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r748, ptr %r754)
  store ptr %r755, ptr %r4
  %r756 = load ptr, ptr %r4
  %r757 = getelementptr i8, ptr %r756, i64 64
  %r758 = load ptr, ptr %r757
  %r759 = alloca ptr
  store ptr %r758, ptr %r759
  call void @bs_inc_rc(ptr %r758)
  %r760 = load ptr, ptr %r4
  %r761 = getelementptr i8, ptr %r760, i64 72
  %r762 = load ptr, ptr %r761
  %r763 = alloca ptr
  store ptr %r762, ptr %r763
  call void @bs_inc_rc(ptr %r762)
  %r764 = load ptr, ptr %r4
  %r765 = getelementptr i8, ptr %r764, i64 80
  %r766 = load ptr, ptr %r765
  %r767 = alloca ptr
  store ptr %r766, ptr %r767
  call void @bs_inc_rc(ptr %r766)
  %r768 = load ptr, ptr %r4
  %r769 = load i64, ptr %r768
  %r770 = icmp eq i64 %r769, 1
  br i1 %r770, label %reuse_fast_97, label %reuse_slow_98
reuse_fast_97:
  br label %reuse_done_99
reuse_slow_98:
  %r771 = call ptr @bs_record_reuse(ptr %r768, i64 20)
  br label %reuse_done_99
reuse_done_99:
  %r772 = phi ptr [ %r768, %reuse_fast_97 ], [ %r771, %reuse_slow_98 ]
  %r773 = load ptr, ptr %r4
  %r774 = getelementptr i8, ptr %r773, i64 64
  %r775 = load ptr, ptr %r774
  %r776 = load ptr, ptr %r550
  %r777 = load i64, ptr %r631
  %r778 = call ptr @bs_int_to_str(i64 %r777)
  %r779 = call ptr @bs_str_concat(ptr @.str_18, ptr %r778)
  call void @bs_inc_rc(ptr %r779)
  %r780 = ptrtoint ptr %r779 to i64
  %r781 = call ptr @bs_map_set(ptr %r775, ptr %r776, i64 %r780)
  call void @bs_inc_rc(ptr %r781)
  %r782 = getelementptr i8, ptr %r772, i64 64
  store ptr %r781, ptr %r782
  %r783 = load ptr, ptr %r4
  %r784 = getelementptr i8, ptr %r783, i64 72
  %r785 = load ptr, ptr %r784
  %r786 = load ptr, ptr %r550
  %r787 = load ptr, ptr %r582
  call void @bs_inc_rc(ptr %r787)
  %r788 = ptrtoint ptr %r787 to i64
  %r789 = call ptr @bs_map_set(ptr %r785, ptr %r786, i64 %r788)
  call void @bs_inc_rc(ptr %r789)
  %r790 = getelementptr i8, ptr %r772, i64 72
  store ptr %r789, ptr %r790
  %r791 = load ptr, ptr %r4
  %r792 = getelementptr i8, ptr %r791, i64 80
  %r793 = load ptr, ptr %r792
  %r794 = load ptr, ptr %r550
  %r795 = load ptr, ptr %r579
  call void @bs_inc_rc(ptr %r795)
  %r796 = ptrtoint ptr %r795 to i64
  %r797 = call ptr @bs_map_set(ptr %r793, ptr %r794, i64 %r796)
  call void @bs_inc_rc(ptr %r797)
  %r798 = getelementptr i8, ptr %r772, i64 80
  store ptr %r797, ptr %r798
  store ptr %r772, ptr %r4
  %r799 = load ptr, ptr %r4
  %r800 = load ptr, ptr %r663
  %r801 = call ptr @bs_str_concat(ptr @.str_165, ptr %r800)
  %r802 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r799, ptr %r801)
  store ptr %r802, ptr %r4
  %r803 = load ptr, ptr %r4
  %r804 = load ptr, ptr %r663
  %r805 = call ptr @bs_str_concat(ptr %r804, ptr @.str_176)
  %r806 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r803, ptr %r805)
  store ptr %r806, ptr %r4
  %r807 = load ptr, ptr %r4
  %r808 = getelementptr i8, ptr %r807, i64 16
  %r809 = load i64, ptr %r808
  %r810 = add i64 %r809, 1
  %r811 = alloca i64
  store i64 %r810, ptr %r811
  %r812 = load ptr, ptr %r4
  %r813 = getelementptr i8, ptr %r812, i64 16
  %r814 = load i64, ptr %r813
  %r815 = add i64 %r814, 2
  %r816 = alloca i64
  store i64 %r815, ptr %r816
  %r817 = load ptr, ptr %r4
  %r818 = load i64, ptr %r817
  %r819 = icmp eq i64 %r818, 1
  br i1 %r819, label %reuse_fast_100, label %reuse_slow_101
reuse_fast_100:
  br label %reuse_done_102
reuse_slow_101:
  %r820 = call ptr @bs_record_reuse(ptr %r817, i64 20)
  br label %reuse_done_102
reuse_done_102:
  %r821 = phi ptr [ %r817, %reuse_fast_100 ], [ %r820, %reuse_slow_101 ]
  %r822 = load i64, ptr %r816
  %r823 = getelementptr i8, ptr %r821, i64 16
  store i64 %r822, ptr %r823
  store ptr %r821, ptr %r4
  %r824 = load ptr, ptr %r4
  %r825 = load i64, ptr %r811
  %r826 = call ptr @bs_int_to_str(i64 %r825)
  %r827 = call ptr @bs_str_concat(ptr @.str_40, ptr %r826)
  %r828 = call ptr @bs_str_concat(ptr %r827, ptr @.str_174)
  %r829 = load i64, ptr %r624
  %r830 = call ptr @bs_int_to_str(i64 %r829)
  %r831 = call ptr @bs_str_concat(ptr %r828, ptr %r830)
  %r832 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r824, ptr %r831)
  store ptr %r832, ptr %r4
  %r833 = load ptr, ptr %r4
  %r834 = load i64, ptr %r816
  %r835 = call ptr @bs_int_to_str(i64 %r834)
  %r836 = call ptr @bs_str_concat(ptr @.str_40, ptr %r835)
  %r837 = call ptr @bs_str_concat(ptr %r836, ptr @.str_266)
  %r838 = load i64, ptr %r811
  %r839 = call ptr @bs_int_to_str(i64 %r838)
  %r840 = call ptr @bs_str_concat(ptr %r837, ptr %r839)
  %r841 = call ptr @bs_str_concat(ptr %r840, ptr @.str_267)
  %r842 = load i64, ptr %r603
  %r843 = call ptr @bs_int_to_str(i64 %r842)
  %r844 = call ptr @bs_str_concat(ptr %r841, ptr %r843)
  %r845 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r833, ptr %r844)
  store ptr %r845, ptr %r4
  %r846 = load ptr, ptr %r4
  %r847 = load i64, ptr %r816
  %r848 = call ptr @bs_int_to_str(i64 %r847)
  %r849 = call ptr @bs_str_concat(ptr @.str_171, ptr %r848)
  %r850 = call ptr @bs_str_concat(ptr %r849, ptr @.str_172)
  %r851 = load ptr, ptr %r667
  %r852 = call ptr @bs_str_concat(ptr %r850, ptr %r851)
  %r853 = call ptr @bs_str_concat(ptr %r852, ptr @.str_172)
  %r854 = load ptr, ptr %r675
  %r855 = call ptr @bs_str_concat(ptr %r853, ptr %r854)
  %r856 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r846, ptr %r855)
  store ptr %r856, ptr %r4
  %r857 = load ptr, ptr %r4
  %r858 = load ptr, ptr %r667
  %r859 = call ptr @bs_str_concat(ptr %r858, ptr @.str_176)
  %r860 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r857, ptr %r859)
  store ptr %r860, ptr %r4
  %r861 = load ptr, ptr %r4
  %r862 = getelementptr i8, ptr %r861, i64 16
  %r863 = load i64, ptr %r862
  %r864 = add i64 %r863, 1
  %r865 = alloca i64
  store i64 %r864, ptr %r865
  %r866 = load ptr, ptr %r4
  %r867 = getelementptr i8, ptr %r866, i64 16
  %r868 = load i64, ptr %r867
  %r869 = add i64 %r868, 2
  %r870 = alloca i64
  store i64 %r869, ptr %r870
  %r871 = load ptr, ptr %r4
  %r872 = load i64, ptr %r871
  %r873 = icmp eq i64 %r872, 1
  br i1 %r873, label %reuse_fast_103, label %reuse_slow_104
reuse_fast_103:
  br label %reuse_done_105
reuse_slow_104:
  %r874 = call ptr @bs_record_reuse(ptr %r871, i64 20)
  br label %reuse_done_105
reuse_done_105:
  %r875 = phi ptr [ %r871, %reuse_fast_103 ], [ %r874, %reuse_slow_104 ]
  %r876 = load i64, ptr %r870
  %r877 = getelementptr i8, ptr %r875, i64 16
  store i64 %r876, ptr %r877
  store ptr %r875, ptr %r4
  %r878 = load ptr, ptr %r4
  %r879 = load i64, ptr %r865
  %r880 = call ptr @bs_int_to_str(i64 %r879)
  %r881 = call ptr @bs_str_concat(ptr @.str_40, ptr %r880)
  %r882 = call ptr @bs_str_concat(ptr %r881, ptr @.str_244)
  %r883 = load i64, ptr %r617
  %r884 = call ptr @bs_int_to_str(i64 %r883)
  %r885 = call ptr @bs_str_concat(ptr %r882, ptr %r884)
  %r886 = call ptr @bs_str_concat(ptr %r885, ptr @.str_120)
  %r887 = load i64, ptr %r811
  %r888 = call ptr @bs_int_to_str(i64 %r887)
  %r889 = call ptr @bs_str_concat(ptr %r886, ptr %r888)
  %r890 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r878, ptr %r889)
  store ptr %r890, ptr %r4
  %r891 = load ptr, ptr %r4
  %r892 = load i64, ptr %r870
  %r893 = call ptr @bs_int_to_str(i64 %r892)
  %r894 = call ptr @bs_str_concat(ptr @.str_40, ptr %r893)
  %r895 = call ptr @bs_str_concat(ptr %r894, ptr @.str_174)
  %r896 = load i64, ptr %r865
  %r897 = call ptr @bs_int_to_str(i64 %r896)
  %r898 = call ptr @bs_str_concat(ptr %r895, ptr %r897)
  %r899 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r891, ptr %r898)
  store ptr %r899, ptr %r4
  %r900 = load ptr, ptr %r4
  %r901 = load i64, ptr %r870
  %r902 = call ptr @bs_int_to_str(i64 %r901)
  %r903 = call ptr @bs_str_concat(ptr @.str_18, ptr %r902)
  %r904 = load ptr, ptr %r582
  %r905 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r900, ptr %r903, ptr @.str_20, ptr %r904)
  %r906 = alloca ptr
  store ptr %r905, ptr %r906
  %r907 = load ptr, ptr %r906
  %r908 = getelementptr i8, ptr %r907, i64 16
  %r909 = load ptr, ptr %r908
  %r910 = load ptr, ptr %r582
  %r911 = call ptr @bs_str_concat(ptr @.str_178, ptr %r910)
  %r912 = call ptr @bs_str_concat(ptr %r911, ptr @.str_160)
  %r913 = load ptr, ptr %r906
  %r914 = getelementptr inbounds i8, ptr %r913, i64 24
  %r915 = load ptr, ptr %r914
  %r916 = call ptr @bs_str_concat(ptr %r912, ptr %r915)
  %r917 = call ptr @bs_str_concat(ptr %r916, ptr @.str_43)
  %r918 = load i64, ptr %r631
  %r919 = call ptr @bs_int_to_str(i64 %r918)
  %r920 = call ptr @bs_str_concat(ptr %r917, ptr %r919)
  %r921 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r909, ptr %r920)
  store ptr %r921, ptr %r4
  %r922 = load ptr, ptr %r4
  %r923 = getelementptr i8, ptr %r922, i64 104
  %r924 = load ptr, ptr %r923
  %r925 = alloca ptr
  store ptr %r924, ptr %r925
  call void @bs_inc_rc(ptr %r924)
  %r926 = load ptr, ptr %r4
  %r927 = getelementptr i8, ptr %r926, i64 112
  %r928 = load ptr, ptr %r927
  %r929 = alloca ptr
  store ptr %r928, ptr %r929
  call void @bs_inc_rc(ptr %r928)
  %r930 = load ptr, ptr %r4
  %r931 = load i64, ptr %r930
  %r932 = icmp eq i64 %r931, 1
  br i1 %r932, label %reuse_fast_106, label %reuse_slow_107
reuse_fast_106:
  br label %reuse_done_108
reuse_slow_107:
  %r933 = call ptr @bs_record_reuse(ptr %r930, i64 20)
  br label %reuse_done_108
reuse_done_108:
  %r934 = phi ptr [ %r930, %reuse_fast_106 ], [ %r933, %reuse_slow_107 ]
  %r935 = getelementptr i8, ptr %r934, i64 96
  store i1 false, ptr %r935
  %r936 = load ptr, ptr %r925
  %r937 = load ptr, ptr %r671
  call void @bs_inc_rc(ptr %r937)
  %r938 = ptrtoint ptr %r937 to i64
  %r939 = call ptr @bs_list_push(ptr %r936, i64 %r938)
  call void @bs_inc_rc(ptr %r939)
  %r940 = getelementptr i8, ptr %r934, i64 104
  store ptr %r939, ptr %r940
  %r941 = load ptr, ptr %r929
  %r942 = load ptr, ptr %r675
  call void @bs_inc_rc(ptr %r942)
  %r943 = ptrtoint ptr %r942 to i64
  %r944 = call ptr @bs_list_push(ptr %r941, i64 %r943)
  call void @bs_inc_rc(ptr %r944)
  %r945 = getelementptr i8, ptr %r934, i64 112
  store ptr %r944, ptr %r945
  store ptr %r934, ptr %r4
  %r946 = load ptr, ptr %r4
  %r947 = load ptr, ptr %r558
  %r948 = call ptr @bs_fn_core_llvm_ir_bs_emit_block(ptr %r946, ptr %r947)
  %r949 = alloca ptr
  store ptr %r948, ptr %r949
  %r950 = load ptr, ptr %r949
  %r951 = getelementptr i8, ptr %r950, i64 16
  %r952 = load ptr, ptr %r951
  %r953 = load i64, ptr %r952
  %r954 = icmp eq i64 %r953, 1
  br i1 %r954, label %reuse_fast_109, label %reuse_slow_110
reuse_fast_109:
  br label %reuse_done_111
reuse_slow_110:
  %r955 = call ptr @bs_record_reuse(ptr %r952, i64 20)
  br label %reuse_done_111
reuse_done_111:
  %r956 = phi ptr [ %r952, %reuse_fast_109 ], [ %r955, %reuse_slow_110 ]
  %r957 = load ptr, ptr %r925
  call void @bs_inc_rc(ptr %r957)
  %r958 = getelementptr i8, ptr %r956, i64 104
  store ptr %r957, ptr %r958
  %r959 = load ptr, ptr %r929
  call void @bs_inc_rc(ptr %r959)
  %r960 = getelementptr i8, ptr %r956, i64 112
  store ptr %r959, ptr %r960
  store ptr %r956, ptr %r4
  %r961 = load ptr, ptr %r4
  %r962 = getelementptr i8, ptr %r961, i64 96
  %r963 = load i1, ptr %r962
  %r964 = xor i1 %r963, true
  %r965 = alloca i64
  br i1 %r964, label %if_then_112, label %if_else_113
if_then_112:
  %r966 = load ptr, ptr %r4
  %r967 = load ptr, ptr %r671
  %r968 = call ptr @bs_str_concat(ptr @.str_165, ptr %r967)
  %r969 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r966, ptr %r968)
  store ptr %r969, ptr %r4
  store i64 0, ptr %r965
  br label %if_end_114
if_else_113:
  store i64 0, ptr %r965
  br label %if_end_114
if_end_114:
  %r970 = load i64, ptr %r965
  %r971 = load ptr, ptr %r4
  %r972 = load i64, ptr %r971
  %r973 = icmp eq i64 %r972, 1
  br i1 %r973, label %reuse_fast_115, label %reuse_slow_116
reuse_fast_115:
  br label %reuse_done_117
reuse_slow_116:
  %r974 = call ptr @bs_record_reuse(ptr %r971, i64 20)
  br label %reuse_done_117
reuse_done_117:
  %r975 = phi ptr [ %r971, %reuse_fast_115 ], [ %r974, %reuse_slow_116 ]
  %r976 = getelementptr i8, ptr %r975, i64 96
  store i1 false, ptr %r976
  %r977 = load ptr, ptr %r671
  %r978 = call ptr @bs_str_concat(ptr %r977, ptr @.str_176)
  %r979 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r975, ptr %r978)
  store ptr %r979, ptr %r4
  %r980 = load ptr, ptr %r4
  %r981 = getelementptr i8, ptr %r980, i64 16
  %r982 = load i64, ptr %r981
  %r983 = add i64 %r982, 1
  %r984 = alloca i64
  store i64 %r983, ptr %r984
  %r985 = load ptr, ptr %r4
  %r986 = load i64, ptr %r985
  %r987 = icmp eq i64 %r986, 1
  br i1 %r987, label %reuse_fast_118, label %reuse_slow_119
reuse_fast_118:
  br label %reuse_done_120
reuse_slow_119:
  %r988 = call ptr @bs_record_reuse(ptr %r985, i64 20)
  br label %reuse_done_120
reuse_done_120:
  %r989 = phi ptr [ %r985, %reuse_fast_118 ], [ %r988, %reuse_slow_119 ]
  %r990 = load i64, ptr %r984
  %r991 = getelementptr i8, ptr %r989, i64 16
  store i64 %r990, ptr %r991
  %r992 = load i64, ptr %r984
  %r993 = call ptr @bs_int_to_str(i64 %r992)
  %r994 = call ptr @bs_str_concat(ptr @.str_40, ptr %r993)
  %r995 = call ptr @bs_str_concat(ptr %r994, ptr @.str_268)
  %r996 = load i64, ptr %r811
  %r997 = call ptr @bs_int_to_str(i64 %r996)
  %r998 = call ptr @bs_str_concat(ptr %r995, ptr %r997)
  %r999 = call ptr @bs_str_concat(ptr %r998, ptr @.str_269)
  %r1000 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r989, ptr %r999)
  store ptr %r1000, ptr %r4
  %r1001 = load ptr, ptr %r4
  %r1002 = load i64, ptr %r984
  %r1003 = call ptr @bs_int_to_str(i64 %r1002)
  %r1004 = call ptr @bs_str_concat(ptr @.str_270, ptr %r1003)
  %r1005 = call ptr @bs_str_concat(ptr %r1004, ptr @.str_43)
  %r1006 = load i64, ptr %r624
  %r1007 = call ptr @bs_int_to_str(i64 %r1006)
  %r1008 = call ptr @bs_str_concat(ptr %r1005, ptr %r1007)
  %r1009 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1001, ptr %r1008)
  store ptr %r1009, ptr %r4
  %r1010 = load ptr, ptr %r4
  %r1011 = load ptr, ptr %r663
  %r1012 = call ptr @bs_str_concat(ptr @.str_165, ptr %r1011)
  %r1013 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1010, ptr %r1012)
  store ptr %r1013, ptr %r4
  %r1014 = load ptr, ptr %r4
  %r1015 = load ptr, ptr %r675
  %r1016 = call ptr @bs_str_concat(ptr %r1015, ptr @.str_176)
  %r1017 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r1014, ptr %r1016)
  store ptr %r1017, ptr %r4
  %r1018 = load ptr, ptr %r4
  %r1019 = load i64, ptr %r1018
  %r1020 = icmp eq i64 %r1019, 1
  br i1 %r1020, label %reuse_fast_121, label %reuse_slow_122
reuse_fast_121:
  br label %reuse_done_123
reuse_slow_122:
  %r1021 = call ptr @bs_record_reuse(ptr %r1018, i64 20)
  br label %reuse_done_123
reuse_done_123:
  %r1022 = phi ptr [ %r1018, %reuse_fast_121 ], [ %r1021, %reuse_slow_122 ]
  %r1023 = load ptr, ptr %r759
  call void @bs_inc_rc(ptr %r1023)
  %r1024 = getelementptr i8, ptr %r1022, i64 64
  store ptr %r1023, ptr %r1024
  %r1025 = load ptr, ptr %r763
  call void @bs_inc_rc(ptr %r1025)
  %r1026 = getelementptr i8, ptr %r1022, i64 72
  store ptr %r1025, ptr %r1026
  %r1027 = load ptr, ptr %r767
  call void @bs_inc_rc(ptr %r1027)
  %r1028 = getelementptr i8, ptr %r1022, i64 80
  store ptr %r1027, ptr %r1028
  store ptr %r1022, ptr %r4
  %r1029 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r1030 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r1030)
  %r1031 = getelementptr i8, ptr %r1029, i64 16
  store ptr %r1030, ptr %r1031
  call void @bs_inc_rc(ptr @.str_55)
  %r1032 = getelementptr i8, ptr %r1029, i64 24
  store ptr @.str_55, ptr %r1032
  call void @bs_inc_rc(ptr @.str_20)
  %r1033 = getelementptr i8, ptr %r1029, i64 32
  store ptr @.str_20, ptr %r1033
  call void @bs_inc_rc(ptr @.str_56)
  %r1034 = getelementptr i8, ptr %r1029, i64 40
  store ptr @.str_56, ptr %r1034
  %r1035 = load ptr, ptr %r949
  %r1036 = icmp ne ptr %r1035, %r1029
  br i1 %r1036, label %drop_124, label %skip_drop_125
drop_124:
  call void @bs_dec_rc(ptr %r1035)
  br label %skip_drop_125
skip_drop_125:
  %r1037 = load ptr, ptr %r929
  %r1038 = icmp ne ptr %r1037, %r1029
  br i1 %r1038, label %drop_126, label %skip_drop_127
drop_126:
  call void @bs_dec_rc(ptr %r1037)
  br label %skip_drop_127
skip_drop_127:
  %r1039 = load ptr, ptr %r925
  %r1040 = icmp ne ptr %r1039, %r1029
  br i1 %r1040, label %drop_128, label %skip_drop_129
drop_128:
  call void @bs_dec_rc(ptr %r1039)
  br label %skip_drop_129
skip_drop_129:
  %r1041 = load ptr, ptr %r906
  %r1042 = icmp ne ptr %r1041, %r1029
  br i1 %r1042, label %drop_130, label %skip_drop_131
drop_130:
  call void @bs_dec_rc(ptr %r1041)
  br label %skip_drop_131
skip_drop_131:
  %r1043 = load ptr, ptr %r767
  %r1044 = icmp ne ptr %r1043, %r1029
  br i1 %r1044, label %drop_132, label %skip_drop_133
drop_132:
  call void @bs_dec_rc(ptr %r1043)
  br label %skip_drop_133
skip_drop_133:
  %r1045 = load ptr, ptr %r763
  %r1046 = icmp ne ptr %r1045, %r1029
  br i1 %r1046, label %drop_134, label %skip_drop_135
drop_134:
  call void @bs_dec_rc(ptr %r1045)
  br label %skip_drop_135
skip_drop_135:
  %r1047 = load ptr, ptr %r759
  %r1048 = icmp ne ptr %r1047, %r1029
  br i1 %r1048, label %drop_136, label %skip_drop_137
drop_136:
  call void @bs_dec_rc(ptr %r1047)
  br label %skip_drop_137
skip_drop_137:
  %r1049 = load ptr, ptr %r582
  %r1050 = icmp ne ptr %r1049, %r1029
  br i1 %r1050, label %drop_138, label %skip_drop_139
drop_138:
  call void @bs_dec_rc(ptr %r1049)
  br label %skip_drop_139
skip_drop_139:
  %r1051 = load ptr, ptr %r579
  %r1052 = icmp ne ptr %r1051, %r1029
  br i1 %r1052, label %drop_140, label %skip_drop_141
drop_140:
  call void @bs_dec_rc(ptr %r1051)
  br label %skip_drop_141
skip_drop_141:
  %r1053 = load ptr, ptr %r574
  %r1054 = icmp ne ptr %r1053, %r1029
  br i1 %r1054, label %drop_142, label %skip_drop_143
drop_142:
  call void @bs_dec_rc(ptr %r1053)
  br label %skip_drop_143
skip_drop_143:
  %r1055 = load ptr, ptr %r563
  %r1056 = icmp ne ptr %r1055, %r1029
  br i1 %r1056, label %drop_144, label %skip_drop_145
drop_144:
  call void @bs_dec_rc(ptr %r1055)
  br label %skip_drop_145
skip_drop_145:
  store ptr %r1029, ptr %r6
  br label %match_end_1
m_next_93:
  %r1057 = getelementptr i8, ptr %r5, i64 16
  %r1058 = load i64, ptr %r1057
  %r1059 = icmp eq i64 %r1058, 34
  br i1 %r1059, label %m_hit_146, label %m_next_147
m_hit_146:
  %r1060 = getelementptr i8, ptr %r5, i64 24
  %r1061 = load i64, ptr %r1060
  %r1063 = inttoptr i64 %r1061 to ptr
  %r1062 = alloca ptr
  store ptr %r1063, ptr %r1062
  %r1064 = load ptr, ptr %r4
  %r1065 = load ptr, ptr %r1062
  %r1066 = call ptr @bs_fn_core_llvm_ir_bs_emit_expr(ptr %r1064, ptr %r1065)
  store ptr %r1066, ptr %r6
  br label %match_end_1
m_next_147:
  store ptr null, ptr %r6
  br label %match_end_1
match_end_1:
  %r1067 = load ptr, ptr %r6
  %r1068 = load ptr, ptr %r4
  %r1069 = icmp ne ptr %r1068, %r1067
  br i1 %r1069, label %drop_148, label %skip_drop_149
drop_148:
  call void @bs_dec_rc(ptr %r1068)
  br label %skip_drop_149
skip_drop_149:
  ret ptr %r1067
}

define ptr @bs_fn_core_llvm_ir_bs_emit_block(ptr %arg_ctx, ptr %arg_stmts) {
entry:
  %r1 = alloca ptr
  store ptr %arg_ctx, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_stmts, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = alloca ptr
  store ptr %r3, ptr %r4
  call void @bs_inc_rc(ptr %r3)
  %r5 = alloca ptr
  store ptr @.str_55, ptr %r5
  %r6 = alloca ptr
  store ptr @.str_20, ptr %r6
  %r7 = alloca ptr
  store ptr @.str_56, ptr %r7
  %r8 = load ptr, ptr %r2
  %r9 = getelementptr inbounds i8, ptr %r8, i64 12
  %r10 = load i32, ptr %r9
  %r11 = zext i32 %r10 to i64
  %r12 = getelementptr inbounds i8, ptr %r8, i64 24
  %r13 = load ptr, ptr %r12
  %r14 = alloca i64
  store i64 0, ptr %r14
  %r15 = alloca ptr
  br label %for_cond_1
for_cond_1:
  %r16 = load i64, ptr %r14
  %r17 = icmp slt i64 %r16, %r11
  br i1 %r17, label %for_body_2, label %for_end_4
for_body_2:
  %r18 = getelementptr inbounds i64, ptr %r13, i64 %r16
  %r19 = load i64, ptr %r18
  %r20 = inttoptr i64 %r19 to ptr
  store ptr %r20, ptr %r15
  %r21 = load ptr, ptr %r4
  %r22 = getelementptr i8, ptr %r21, i64 96
  %r23 = load i1, ptr %r22
  %r24 = alloca i64
  br i1 %r23, label %if_then_5, label %if_else_6
if_then_5:
  br label %for_end_4
if_else_6:
  store i64 0, ptr %r24
  br label %if_end_7
if_end_7:
  %r25 = load i64, ptr %r24
  %r26 = load ptr, ptr %r4
  %r27 = load ptr, ptr %r15
  %r28 = call ptr @bs_fn_core_llvm_ir_bs_emit_stmt(ptr %r26, ptr %r27)
  %r29 = alloca ptr
  store ptr %r28, ptr %r29
  %r30 = load ptr, ptr %r29
  %r31 = getelementptr i8, ptr %r30, i64 16
  %r32 = load ptr, ptr %r31
  call void @bs_inc_rc(ptr %r32)
  store ptr %r32, ptr %r4
  %r33 = load ptr, ptr %r29
  %r34 = getelementptr i8, ptr %r33, i64 24
  %r35 = load ptr, ptr %r34
  call void @bs_inc_rc(ptr %r35)
  store ptr %r35, ptr %r5
  %r36 = load ptr, ptr %r29
  %r37 = getelementptr i8, ptr %r36, i64 32
  %r38 = load ptr, ptr %r37
  call void @bs_inc_rc(ptr %r38)
  store ptr %r38, ptr %r6
  %r39 = load ptr, ptr %r29
  %r40 = getelementptr i8, ptr %r39, i64 40
  %r41 = load ptr, ptr %r40
  call void @bs_inc_rc(ptr %r41)
  store ptr %r41, ptr %r7
  %r42 = load ptr, ptr %r29
  call void @bs_dec_rc(ptr %r42)
  br label %for_step_3
for_step_3:
  %r43 = add i64 %r16, 1
  store i64 %r43, ptr %r14
  br label %for_cond_1
for_end_4:
  %r44 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r45 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r45)
  %r46 = getelementptr i8, ptr %r44, i64 16
  store ptr %r45, ptr %r46
  %r47 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r47)
  %r48 = getelementptr i8, ptr %r44, i64 24
  store ptr %r47, ptr %r48
  %r49 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r49)
  %r50 = getelementptr i8, ptr %r44, i64 32
  store ptr %r49, ptr %r50
  %r51 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr %r51)
  %r52 = getelementptr i8, ptr %r44, i64 40
  store ptr %r51, ptr %r52
  %r53 = load ptr, ptr %r4
  %r54 = icmp ne ptr %r53, %r44
  br i1 %r54, label %drop_8, label %skip_drop_9
drop_8:
  call void @bs_dec_rc(ptr %r53)
  br label %skip_drop_9
skip_drop_9:
  ret ptr %r44
}

define ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr %arg_m, ptr %arg_entry_rel, ptr %arg_all_mods) {
entry:
  %r1 = alloca ptr
  store ptr %arg_m, ptr %r1
  %r2 = alloca ptr
  store ptr %arg_entry_rel, ptr %r2
  %r3 = alloca ptr
  store ptr %arg_all_mods, ptr %r3
  %r4 = call ptr @bs_list_alloc(i64 0)
  %r5 = alloca ptr
  store ptr %r4, ptr %r5
  %r6 = call ptr @bs_list_alloc(i64 0)
  %r7 = alloca ptr
  store ptr %r6, ptr %r7
  %r8 = call ptr @bs_map_new()
  %r9 = call ptr @bs_map_set(ptr %r8, ptr @.str_271, i64 0)
  %r10 = call ptr @bs_map_set(ptr %r9, ptr @.str_272, i64 1)
  %r11 = call ptr @bs_map_set(ptr %r10, ptr @.str_273, i64 0)
  %r12 = call ptr @bs_map_set(ptr %r11, ptr @.str_274, i64 1)
  %r13 = alloca ptr
  store ptr %r12, ptr %r13
  %r14 = call ptr @bs_map_new()
  call void @bs_inc_rc(ptr @.str_275)
  %r15 = ptrtoint ptr @.str_275 to i64
  %r16 = call ptr @bs_map_set(ptr %r14, ptr @.str_271, i64 %r15)
  call void @bs_inc_rc(ptr @.str_275)
  %r17 = ptrtoint ptr @.str_275 to i64
  %r18 = call ptr @bs_map_set(ptr %r16, ptr @.str_272, i64 %r17)
  call void @bs_inc_rc(ptr @.str_276)
  %r19 = ptrtoint ptr @.str_276 to i64
  %r20 = call ptr @bs_map_set(ptr %r18, ptr @.str_273, i64 %r19)
  call void @bs_inc_rc(ptr @.str_276)
  %r21 = ptrtoint ptr @.str_276 to i64
  %r22 = call ptr @bs_map_set(ptr %r20, ptr @.str_274, i64 %r21)
  %r23 = alloca ptr
  store ptr %r22, ptr %r23
  %r24 = call ptr @bs_map_new()
  %r25 = alloca ptr
  store ptr %r24, ptr %r25
  %r26 = call ptr @bs_map_new()
  %r27 = alloca ptr
  store ptr %r26, ptr %r27
  %r28 = call ptr @bs_map_new()
  %r29 = alloca ptr
  store ptr %r28, ptr %r29
  %r30 = alloca i64
  store i64 10, ptr %r30
  %r31 = load ptr, ptr %r3
  %r32 = getelementptr inbounds i8, ptr %r31, i64 12
  %r33 = load i32, ptr %r32
  %r34 = zext i32 %r33 to i64
  %r35 = getelementptr inbounds i8, ptr %r31, i64 24
  %r36 = load ptr, ptr %r35
  %r37 = alloca i64
  store i64 0, ptr %r37
  %r38 = alloca ptr
  br label %for_cond_1
for_cond_1:
  %r39 = load i64, ptr %r37
  %r40 = icmp slt i64 %r39, %r34
  br i1 %r40, label %for_body_2, label %for_end_4
for_body_2:
  %r41 = getelementptr inbounds i64, ptr %r36, i64 %r39
  %r42 = load i64, ptr %r41
  %r43 = inttoptr i64 %r42 to ptr
  store ptr %r43, ptr %r38
  %r44 = load ptr, ptr %r38
  %r45 = getelementptr i8, ptr %r44, i64 16
  %r46 = load ptr, ptr %r45
  %r47 = call ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr %r46)
  %r48 = alloca ptr
  store ptr %r47, ptr %r48
  %r49 = load ptr, ptr %r38
  %r50 = getelementptr i8, ptr %r49, i64 48
  %r51 = load ptr, ptr %r50
  %r52 = getelementptr inbounds i8, ptr %r51, i64 12
  %r53 = load i32, ptr %r52
  %r54 = zext i32 %r53 to i64
  %r55 = getelementptr inbounds i8, ptr %r51, i64 24
  %r56 = load ptr, ptr %r55
  %r57 = alloca i64
  store i64 0, ptr %r57
  %r58 = alloca ptr
  br label %for_cond_5
for_cond_5:
  %r59 = load i64, ptr %r57
  %r60 = icmp slt i64 %r59, %r54
  br i1 %r60, label %for_body_6, label %for_end_8
for_body_6:
  %r61 = getelementptr inbounds i64, ptr %r56, i64 %r59
  %r62 = load i64, ptr %r61
  %r63 = inttoptr i64 %r62 to ptr
  store ptr %r63, ptr %r58
  %r64 = load ptr, ptr %r5
  %r65 = load ptr, ptr %r58
  call void @bs_inc_rc(ptr %r65)
  %r66 = ptrtoint ptr %r65 to i64
  %r67 = call ptr @bs_list_push(ptr %r64, i64 %r66)
  store ptr %r67, ptr %r5
  br label %for_step_7
for_step_7:
  %r68 = add i64 %r59, 1
  store i64 %r68, ptr %r57
  br label %for_cond_5
for_end_8:
  %r69 = load ptr, ptr %r38
  %r70 = getelementptr i8, ptr %r69, i64 56
  %r71 = load ptr, ptr %r70
  %r72 = getelementptr inbounds i8, ptr %r71, i64 12
  %r73 = load i32, ptr %r72
  %r74 = zext i32 %r73 to i64
  %r75 = getelementptr inbounds i8, ptr %r71, i64 24
  %r76 = load ptr, ptr %r75
  %r77 = alloca i64
  store i64 0, ptr %r77
  %r78 = alloca ptr
  br label %for_cond_9
for_cond_9:
  %r79 = load i64, ptr %r77
  %r80 = icmp slt i64 %r79, %r74
  br i1 %r80, label %for_body_10, label %for_end_12
for_body_10:
  %r81 = getelementptr inbounds i64, ptr %r76, i64 %r79
  %r82 = load i64, ptr %r81
  %r83 = inttoptr i64 %r82 to ptr
  store ptr %r83, ptr %r78
  %r84 = load ptr, ptr %r7
  %r85 = load ptr, ptr %r78
  call void @bs_inc_rc(ptr %r85)
  %r86 = ptrtoint ptr %r85 to i64
  %r87 = call ptr @bs_list_push(ptr %r84, i64 %r86)
  store ptr %r87, ptr %r7
  %r88 = load ptr, ptr %r78
  %r89 = getelementptr i8, ptr %r88, i64 32
  %r90 = load ptr, ptr %r89
  %r91 = getelementptr inbounds i8, ptr %r90, i64 12
  %r92 = load i32, ptr %r91
  %r93 = zext i32 %r92 to i64
  %r94 = getelementptr inbounds i8, ptr %r90, i64 24
  %r95 = load ptr, ptr %r94
  %r96 = alloca i64
  store i64 0, ptr %r96
  %r97 = alloca ptr
  br label %for_cond_13
for_cond_13:
  %r98 = load i64, ptr %r96
  %r99 = icmp slt i64 %r98, %r93
  br i1 %r99, label %for_body_14, label %for_end_16
for_body_14:
  %r100 = getelementptr inbounds i64, ptr %r95, i64 %r98
  %r101 = load i64, ptr %r100
  %r102 = inttoptr i64 %r101 to ptr
  store ptr %r102, ptr %r97
  %r103 = load ptr, ptr %r78
  %r104 = getelementptr inbounds i8, ptr %r103, i64 24
  %r105 = load ptr, ptr %r104
  %r106 = call ptr @bs_str_concat(ptr %r105, ptr @.str_38)
  %r107 = load ptr, ptr %r97
  %r108 = getelementptr inbounds i8, ptr %r107, i64 16
  %r109 = load ptr, ptr %r108
  %r110 = call ptr @bs_str_concat(ptr %r106, ptr %r109)
  %r111 = alloca ptr
  store ptr %r110, ptr %r111
  %r112 = load ptr, ptr %r13
  %r113 = load ptr, ptr %r111
  %r114 = load i64, ptr %r30
  %r115 = call ptr @bs_map_set(ptr %r112, ptr %r113, i64 %r114)
  %r116 = load ptr, ptr %r97
  %r117 = getelementptr i8, ptr %r116, i64 16
  %r118 = load ptr, ptr %r117
  %r119 = load i64, ptr %r30
  %r120 = call ptr @bs_map_set(ptr %r115, ptr %r118, i64 %r119)
  store ptr %r120, ptr %r13
  %r121 = load ptr, ptr %r23
  %r122 = load ptr, ptr %r111
  %r123 = load ptr, ptr %r78
  %r124 = getelementptr i8, ptr %r123, i64 24
  %r125 = load ptr, ptr %r124
  call void @bs_inc_rc(ptr %r125)
  %r126 = ptrtoint ptr %r125 to i64
  %r127 = call ptr @bs_map_set(ptr %r121, ptr %r122, i64 %r126)
  %r128 = load ptr, ptr %r97
  %r129 = getelementptr i8, ptr %r128, i64 16
  %r130 = load ptr, ptr %r129
  %r131 = load ptr, ptr %r78
  %r132 = getelementptr i8, ptr %r131, i64 24
  %r133 = load ptr, ptr %r132
  call void @bs_inc_rc(ptr %r133)
  %r134 = ptrtoint ptr %r133 to i64
  %r135 = call ptr @bs_map_set(ptr %r127, ptr %r130, i64 %r134)
  store ptr %r135, ptr %r23
  %r136 = load i64, ptr %r30
  %r137 = add i64 %r136, 1
  store i64 %r137, ptr %r30
  br label %for_step_15
for_step_15:
  %r138 = add i64 %r98, 1
  store i64 %r138, ptr %r96
  br label %for_cond_13
for_end_16:
  br label %for_step_11
for_step_11:
  %r139 = add i64 %r79, 1
  store i64 %r139, ptr %r77
  br label %for_cond_9
for_end_12:
  %r140 = load ptr, ptr %r38
  %r141 = getelementptr i8, ptr %r140, i64 64
  %r142 = load ptr, ptr %r141
  %r143 = getelementptr inbounds i8, ptr %r142, i64 12
  %r144 = load i32, ptr %r143
  %r145 = zext i32 %r144 to i64
  %r146 = getelementptr inbounds i8, ptr %r142, i64 24
  %r147 = load ptr, ptr %r146
  %r148 = alloca i64
  store i64 0, ptr %r148
  %r149 = alloca ptr
  br label %for_cond_17
for_cond_17:
  %r150 = load i64, ptr %r148
  %r151 = icmp slt i64 %r150, %r145
  br i1 %r151, label %for_body_18, label %for_end_20
for_body_18:
  %r152 = getelementptr inbounds i64, ptr %r147, i64 %r150
  %r153 = load i64, ptr %r152
  %r154 = inttoptr i64 %r153 to ptr
  store ptr %r154, ptr %r149
  %r155 = alloca i1
  %r156 = load ptr, ptr %r149
  %r157 = getelementptr i8, ptr %r156, i64 16
  %r158 = load i1, ptr %r157
  store i1 %r158, ptr %r155
  br i1 %r158, label %sc_end_22, label %sc_rhs_21
sc_rhs_21:
  %r159 = load ptr, ptr %r38
  %r160 = getelementptr i8, ptr %r159, i64 16
  %r161 = load ptr, ptr %r160
  %r162 = load ptr, ptr %r1
  %r163 = getelementptr i8, ptr %r162, i64 16
  %r164 = load ptr, ptr %r163
  %r165 = call i8 @bs_str_eq(ptr %r161, ptr %r164)
  %r166 = icmp ne i8 %r165, 0
  store i1 %r166, ptr %r155
  br label %sc_end_22
sc_end_22:
  %r167 = load i1, ptr %r155
  %r168 = alloca i64
  br i1 %r167, label %if_then_23, label %if_else_24
if_then_23:
  %r169 = alloca i1
  %r170 = load ptr, ptr %r38
  %r171 = getelementptr i8, ptr %r170, i64 16
  %r172 = load ptr, ptr %r171
  %r173 = load ptr, ptr %r2
  %r174 = call i8 @bs_str_eq(ptr %r172, ptr %r173)
  %r175 = icmp ne i8 %r174, 0
  store i1 %r175, ptr %r169
  br i1 %r175, label %sc_rhs_26, label %sc_end_27
sc_rhs_26:
  %r176 = load ptr, ptr %r149
  %r177 = getelementptr i8, ptr %r176, i64 24
  %r178 = load ptr, ptr %r177
  %r179 = call i8 @bs_str_eq(ptr %r178, ptr @.str_277)
  %r180 = icmp ne i8 %r179, 0
  store i1 %r180, ptr %r169
  br label %sc_end_27
sc_end_27:
  %r181 = load i1, ptr %r169
  %r182 = alloca ptr
  br i1 %r181, label %if_then_28, label %if_else_29
if_then_28:
  store ptr @.str_278, ptr %r182
  br label %if_end_30
if_else_29:
  %r183 = load ptr, ptr %r48
  %r184 = call ptr @bs_str_concat(ptr @.str_279, ptr %r183)
  %r185 = call ptr @bs_str_concat(ptr %r184, ptr @.str_166)
  %r186 = load ptr, ptr %r149
  %r187 = getelementptr inbounds i8, ptr %r186, i64 24
  %r188 = load ptr, ptr %r187
  %r189 = call ptr @bs_str_concat(ptr %r185, ptr %r188)
  store ptr %r189, ptr %r182
  br label %if_end_30
if_end_30:
  %r190 = load ptr, ptr %r182
  %r191 = alloca ptr
  store ptr %r190, ptr %r191
  call void @bs_inc_rc(ptr %r190)
  %r192 = load ptr, ptr %r25
  %r193 = load ptr, ptr %r149
  %r194 = getelementptr i8, ptr %r193, i64 24
  %r195 = load ptr, ptr %r194
  %r196 = load ptr, ptr %r191
  call void @bs_inc_rc(ptr %r196)
  %r197 = ptrtoint ptr %r196 to i64
  %r198 = call ptr @bs_map_set(ptr %r192, ptr %r195, i64 %r197)
  store ptr %r198, ptr %r25
  %r199 = load ptr, ptr %r27
  %r200 = load ptr, ptr %r149
  %r201 = getelementptr i8, ptr %r200, i64 24
  %r202 = load ptr, ptr %r201
  %r203 = load ptr, ptr %r149
  %r204 = getelementptr i8, ptr %r203, i64 40
  %r205 = load ptr, ptr %r204
  call void @bs_inc_rc(ptr %r205)
  %r206 = ptrtoint ptr %r205 to i64
  %r207 = call ptr @bs_map_set(ptr %r199, ptr %r202, i64 %r206)
  store ptr %r207, ptr %r27
  %r208 = load ptr, ptr %r29
  %r209 = load ptr, ptr %r149
  %r210 = getelementptr i8, ptr %r209, i64 24
  %r211 = load ptr, ptr %r210
  %r212 = load ptr, ptr %r149
  %r213 = getelementptr i8, ptr %r212, i64 32
  %r214 = load ptr, ptr %r213
  call void @bs_inc_rc(ptr %r214)
  %r215 = ptrtoint ptr %r214 to i64
  %r216 = call ptr @bs_map_set(ptr %r208, ptr %r211, i64 %r215)
  store ptr %r216, ptr %r29
  %r217 = load ptr, ptr %r191
  call void @bs_dec_rc(ptr %r217)
  store i64 0, ptr %r168
  br label %if_end_25
if_else_24:
  store i64 0, ptr %r168
  br label %if_end_25
if_end_25:
  %r218 = load i64, ptr %r168
  br label %for_step_19
for_step_19:
  %r219 = add i64 %r150, 1
  store i64 %r219, ptr %r148
  br label %for_cond_17
for_end_20:
  %r220 = load ptr, ptr %r48
  call void @bs_dec_rc(ptr %r220)
  br label %for_step_3
for_step_3:
  %r221 = add i64 %r39, 1
  store i64 %r221, ptr %r37
  br label %for_cond_1
for_end_4:
  %r222 = load ptr, ptr %r1
  %r223 = getelementptr i8, ptr %r222, i64 16
  %r224 = load ptr, ptr %r223
  %r225 = call ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr %r224)
  %r226 = alloca ptr
  store ptr %r225, ptr %r226
  %r227 = call ptr @bs_map_new()
  %r228 = alloca ptr
  store ptr %r227, ptr %r228
  %r229 = load ptr, ptr %r1
  %r230 = getelementptr i8, ptr %r229, i64 64
  %r231 = load ptr, ptr %r230
  %r232 = getelementptr inbounds i8, ptr %r231, i64 12
  %r233 = load i32, ptr %r232
  %r234 = zext i32 %r233 to i64
  %r235 = getelementptr inbounds i8, ptr %r231, i64 24
  %r236 = load ptr, ptr %r235
  %r237 = alloca i64
  store i64 0, ptr %r237
  %r238 = alloca ptr
  br label %for_cond_31
for_cond_31:
  %r239 = load i64, ptr %r237
  %r240 = icmp slt i64 %r239, %r234
  br i1 %r240, label %for_body_32, label %for_end_34
for_body_32:
  %r241 = getelementptr inbounds i64, ptr %r236, i64 %r239
  %r242 = load i64, ptr %r241
  %r243 = inttoptr i64 %r242 to ptr
  store ptr %r243, ptr %r238
  %r244 = alloca i1
  %r245 = load ptr, ptr %r1
  %r246 = getelementptr i8, ptr %r245, i64 16
  %r247 = load ptr, ptr %r246
  %r248 = load ptr, ptr %r2
  %r249 = call i8 @bs_str_eq(ptr %r247, ptr %r248)
  %r250 = icmp ne i8 %r249, 0
  store i1 %r250, ptr %r244
  br i1 %r250, label %sc_rhs_35, label %sc_end_36
sc_rhs_35:
  %r251 = load ptr, ptr %r238
  %r252 = getelementptr i8, ptr %r251, i64 24
  %r253 = load ptr, ptr %r252
  %r254 = call i8 @bs_str_eq(ptr %r253, ptr @.str_277)
  %r255 = icmp ne i8 %r254, 0
  store i1 %r255, ptr %r244
  br label %sc_end_36
sc_end_36:
  %r256 = load i1, ptr %r244
  %r257 = alloca ptr
  br i1 %r256, label %if_then_37, label %if_else_38
if_then_37:
  store ptr @.str_278, ptr %r257
  br label %if_end_39
if_else_38:
  %r258 = load ptr, ptr %r226
  %r259 = call ptr @bs_str_concat(ptr @.str_279, ptr %r258)
  %r260 = call ptr @bs_str_concat(ptr %r259, ptr @.str_166)
  %r261 = load ptr, ptr %r238
  %r262 = getelementptr inbounds i8, ptr %r261, i64 24
  %r263 = load ptr, ptr %r262
  %r264 = call ptr @bs_str_concat(ptr %r260, ptr %r263)
  store ptr %r264, ptr %r257
  br label %if_end_39
if_end_39:
  %r265 = load ptr, ptr %r257
  %r266 = alloca ptr
  store ptr %r265, ptr %r266
  call void @bs_inc_rc(ptr %r265)
  %r267 = load ptr, ptr %r228
  %r268 = load ptr, ptr %r238
  %r269 = getelementptr i8, ptr %r268, i64 24
  %r270 = load ptr, ptr %r269
  call void @bs_inc_rc(ptr @.str_280)
  %r271 = ptrtoint ptr @.str_280 to i64
  %r272 = call ptr @bs_map_set(ptr %r267, ptr %r270, i64 %r271)
  store ptr %r272, ptr %r228
  %r273 = load ptr, ptr %r25
  %r274 = load ptr, ptr %r238
  %r275 = getelementptr i8, ptr %r274, i64 24
  %r276 = load ptr, ptr %r275
  %r277 = load ptr, ptr %r266
  call void @bs_inc_rc(ptr %r277)
  %r278 = ptrtoint ptr %r277 to i64
  %r279 = call ptr @bs_map_set(ptr %r273, ptr %r276, i64 %r278)
  store ptr %r279, ptr %r25
  %r280 = load ptr, ptr %r27
  %r281 = load ptr, ptr %r238
  %r282 = getelementptr i8, ptr %r281, i64 24
  %r283 = load ptr, ptr %r282
  %r284 = load ptr, ptr %r238
  %r285 = getelementptr i8, ptr %r284, i64 40
  %r286 = load ptr, ptr %r285
  call void @bs_inc_rc(ptr %r286)
  %r287 = ptrtoint ptr %r286 to i64
  %r288 = call ptr @bs_map_set(ptr %r280, ptr %r283, i64 %r287)
  store ptr %r288, ptr %r27
  %r289 = load ptr, ptr %r29
  %r290 = load ptr, ptr %r238
  %r291 = getelementptr i8, ptr %r290, i64 24
  %r292 = load ptr, ptr %r291
  %r293 = load ptr, ptr %r238
  %r294 = getelementptr i8, ptr %r293, i64 32
  %r295 = load ptr, ptr %r294
  call void @bs_inc_rc(ptr %r295)
  %r296 = ptrtoint ptr %r295 to i64
  %r297 = call ptr @bs_map_set(ptr %r289, ptr %r292, i64 %r296)
  store ptr %r297, ptr %r29
  %r298 = load ptr, ptr %r266
  call void @bs_dec_rc(ptr %r298)
  br label %for_step_33
for_step_33:
  %r299 = add i64 %r239, 1
  store i64 %r299, ptr %r237
  br label %for_cond_31
for_end_34:
  %r300 = call ptr @bs_list_alloc(i64 0)
  %r301 = alloca ptr
  store ptr %r300, ptr %r301
  %r302 = load ptr, ptr %r301
  %r303 = call ptr @bs_fn_core_llvm_policy_bs_emit_runtime_decls()
  call void @bs_inc_rc(ptr %r303)
  %r304 = ptrtoint ptr %r303 to i64
  %r305 = call ptr @bs_list_push(ptr %r302, i64 %r304)
  store ptr %r305, ptr %r301
  %r306 = load ptr, ptr %r25
  %r307 = call ptr @bs_map_keys(ptr %r306)
  %r308 = getelementptr inbounds i8, ptr %r307, i64 12
  %r309 = load i32, ptr %r308
  %r310 = zext i32 %r309 to i64
  %r311 = getelementptr inbounds i8, ptr %r307, i64 24
  %r312 = load ptr, ptr %r311
  %r313 = alloca i64
  store i64 0, ptr %r313
  %r314 = alloca ptr
  br label %for_cond_40
for_cond_40:
  %r315 = load i64, ptr %r313
  %r316 = icmp slt i64 %r315, %r310
  br i1 %r316, label %for_body_41, label %for_end_43
for_body_41:
  %r317 = getelementptr inbounds i64, ptr %r312, i64 %r315
  %r318 = load i64, ptr %r317
  %r319 = inttoptr i64 %r318 to ptr
  store ptr %r319, ptr %r314
  %r320 = load ptr, ptr %r228
  %r321 = load ptr, ptr %r314
  %r322 = call i8 @bs_map_has(ptr %r320, ptr %r321)
  %r323 = icmp ne i8 %r322, 0
  %r324 = xor i1 %r323, true
  %r325 = alloca i64
  br i1 %r324, label %if_then_44, label %if_else_45
if_then_44:
  %r326 = load ptr, ptr %r25
  %r327 = load ptr, ptr %r314
  %r328 = call ptr @bs_map_get(ptr %r326, ptr %r327)
  %r332 = alloca ptr
  %r329 = getelementptr i8, ptr %r328, i64 16
  %r330 = load i64, ptr %r329
  %r331 = icmp eq i64 %r330, 0
  br i1 %r331, label %coal_fb_47, label %coal_ok_48
coal_fb_47:
  store ptr @.str_9, ptr %r332
  br label %coal_end_49
coal_ok_48:
  %r333 = getelementptr i8, ptr %r328, i64 24
  %r334 = load i64, ptr %r333
  %r335 = inttoptr i64 %r334 to ptr
  store ptr %r335, ptr %r332
  br label %coal_end_49
coal_end_49:
  %r336 = load ptr, ptr %r332
  %r337 = alloca ptr
  store ptr %r336, ptr %r337
  call void @bs_inc_rc(ptr %r336)
  %r338 = load ptr, ptr %r27
  %r339 = load ptr, ptr %r314
  %r340 = call ptr @bs_map_get(ptr %r338, ptr %r339)
  %r344 = alloca ptr
  %r341 = getelementptr i8, ptr %r340, i64 16
  %r342 = load i64, ptr %r341
  %r343 = icmp eq i64 %r342, 0
  br i1 %r343, label %coal_fb_50, label %coal_ok_51
coal_fb_50:
  store ptr @.str_3, ptr %r344
  br label %coal_end_52
coal_ok_51:
  %r345 = getelementptr i8, ptr %r340, i64 24
  %r346 = load i64, ptr %r345
  %r347 = inttoptr i64 %r346 to ptr
  store ptr %r347, ptr %r344
  br label %coal_end_52
coal_end_52:
  %r348 = load ptr, ptr %r344
  %r349 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r348)
  %r350 = alloca ptr
  store ptr %r349, ptr %r350
  %r351 = load ptr, ptr %r29
  %r352 = load ptr, ptr %r314
  %r353 = call ptr @bs_map_get(ptr %r351, ptr %r352)
  %r357 = alloca ptr
  %r354 = getelementptr i8, ptr %r353, i64 16
  %r355 = load i64, ptr %r354
  %r356 = icmp eq i64 %r355, 0
  br i1 %r356, label %coal_fb_53, label %coal_ok_54
coal_fb_53:
  %r358 = call ptr @bs_list_alloc(i64 0)
  store ptr %r358, ptr %r357
  br label %coal_end_55
coal_ok_54:
  %r359 = getelementptr i8, ptr %r353, i64 24
  %r360 = load i64, ptr %r359
  %r361 = inttoptr i64 %r360 to ptr
  store ptr %r361, ptr %r357
  br label %coal_end_55
coal_end_55:
  %r362 = load ptr, ptr %r357
  %r363 = alloca ptr
  store ptr %r362, ptr %r363
  call void @bs_inc_rc(ptr %r362)
  %r364 = call ptr @bs_list_alloc(i64 0)
  %r365 = alloca ptr
  store ptr %r364, ptr %r365
  %r366 = load ptr, ptr %r363
  %r367 = getelementptr inbounds i8, ptr %r366, i64 12
  %r368 = load i32, ptr %r367
  %r369 = zext i32 %r368 to i64
  %r370 = getelementptr inbounds i8, ptr %r366, i64 24
  %r371 = load ptr, ptr %r370
  %r372 = alloca i64
  store i64 0, ptr %r372
  %r373 = alloca ptr
  br label %for_cond_56
for_cond_56:
  %r374 = load i64, ptr %r372
  %r375 = icmp slt i64 %r374, %r369
  br i1 %r375, label %for_body_57, label %for_end_59
for_body_57:
  %r376 = getelementptr inbounds i64, ptr %r371, i64 %r374
  %r377 = load i64, ptr %r376
  %r378 = inttoptr i64 %r377 to ptr
  store ptr %r378, ptr %r373
  %r379 = load ptr, ptr %r365
  %r380 = load ptr, ptr %r373
  %r381 = getelementptr i8, ptr %r380, i64 24
  %r382 = load ptr, ptr %r381
  %r383 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r382)
  call void @bs_inc_rc(ptr %r383)
  %r384 = ptrtoint ptr %r383 to i64
  %r385 = call ptr @bs_list_push(ptr %r379, i64 %r384)
  store ptr %r385, ptr %r365
  br label %for_step_58
for_step_58:
  %r386 = add i64 %r374, 1
  store i64 %r386, ptr %r372
  br label %for_cond_56
for_end_59:
  %r387 = load ptr, ptr %r365
  %r388 = call ptr @bs_list_join(ptr %r387, ptr @.str_161)
  %r389 = alloca ptr
  store ptr %r388, ptr %r389
  %r390 = load ptr, ptr %r301
  %r391 = load ptr, ptr %r350
  %r392 = call ptr @bs_str_concat(ptr @.str_281, ptr %r391)
  %r393 = call ptr @bs_str_concat(ptr %r392, ptr @.str_163)
  %r394 = load ptr, ptr %r337
  %r395 = call ptr @bs_str_concat(ptr %r393, ptr %r394)
  %r396 = call ptr @bs_str_concat(ptr %r395, ptr @.str_164)
  %r397 = load ptr, ptr %r389
  %r398 = call ptr @bs_str_concat(ptr %r396, ptr %r397)
  %r399 = call ptr @bs_str_concat(ptr %r398, ptr @.str_37)
  call void @bs_inc_rc(ptr %r399)
  %r400 = ptrtoint ptr %r399 to i64
  %r401 = call ptr @bs_list_push(ptr %r390, i64 %r400)
  store ptr %r401, ptr %r301
  %r402 = load ptr, ptr %r389
  call void @bs_dec_rc(ptr %r402)
  %r403 = load ptr, ptr %r365
  call void @bs_dec_rc(ptr %r403)
  %r404 = load ptr, ptr %r363
  call void @bs_dec_rc(ptr %r404)
  %r405 = load ptr, ptr %r350
  call void @bs_dec_rc(ptr %r405)
  %r406 = load ptr, ptr %r337
  call void @bs_dec_rc(ptr %r406)
  store i64 0, ptr %r325
  br label %if_end_46
if_else_45:
  store i64 0, ptr %r325
  br label %if_end_46
if_end_46:
  %r407 = load i64, ptr %r325
  br label %for_step_42
for_step_42:
  %r408 = add i64 %r315, 1
  store i64 %r408, ptr %r313
  br label %for_cond_40
for_end_43:
  %r409 = call ptr @bs_list_alloc(i64 0)
  %r410 = alloca ptr
  store ptr %r409, ptr %r410
  %r411 = call ptr @bs_map_new()
  %r412 = alloca ptr
  store ptr %r411, ptr %r412
  %r413 = alloca i64
  store i64 0, ptr %r413
  %r414 = call ptr @bs_list_alloc(i64 0)
  %r415 = alloca ptr
  store ptr %r414, ptr %r415
  %r416 = load ptr, ptr %r1
  %r417 = getelementptr i8, ptr %r416, i64 64
  %r418 = load ptr, ptr %r417
  %r419 = getelementptr inbounds i8, ptr %r418, i64 12
  %r420 = load i32, ptr %r419
  %r421 = zext i32 %r420 to i64
  %r422 = getelementptr inbounds i8, ptr %r418, i64 24
  %r423 = load ptr, ptr %r422
  %r424 = alloca i64
  store i64 0, ptr %r424
  %r425 = alloca ptr
  br label %for_cond_60
for_cond_60:
  %r426 = load i64, ptr %r424
  %r427 = icmp slt i64 %r426, %r421
  br i1 %r427, label %for_body_61, label %for_end_63
for_body_61:
  %r428 = getelementptr inbounds i64, ptr %r423, i64 %r426
  %r429 = load i64, ptr %r428
  %r430 = inttoptr i64 %r429 to ptr
  store ptr %r430, ptr %r425
  %r431 = load ptr, ptr %r25
  %r432 = load ptr, ptr %r425
  %r433 = getelementptr i8, ptr %r432, i64 24
  %r434 = load ptr, ptr %r433
  %r435 = call ptr @bs_map_get(ptr %r431, ptr %r434)
  %r439 = alloca ptr
  %r436 = getelementptr i8, ptr %r435, i64 16
  %r437 = load i64, ptr %r436
  %r438 = icmp eq i64 %r437, 0
  br i1 %r438, label %coal_fb_64, label %coal_ok_65
coal_fb_64:
  store ptr @.str_278, ptr %r439
  br label %coal_end_66
coal_ok_65:
  %r440 = getelementptr i8, ptr %r435, i64 24
  %r441 = load i64, ptr %r440
  %r442 = inttoptr i64 %r441 to ptr
  store ptr %r442, ptr %r439
  br label %coal_end_66
coal_end_66:
  %r443 = load ptr, ptr %r439
  %r444 = alloca ptr
  store ptr %r443, ptr %r444
  call void @bs_inc_rc(ptr %r443)
  %r445 = load ptr, ptr %r425
  %r446 = getelementptr i8, ptr %r445, i64 40
  %r447 = load ptr, ptr %r446
  %r448 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r447)
  %r449 = alloca ptr
  store ptr %r448, ptr %r449
  %r450 = call ptr @bs_alloc(i32 6, i32 20, i64 160)
  %r451 = getelementptr i8, ptr %r450, i64 16
  store i64 0, ptr %r451
  %r452 = getelementptr i8, ptr %r450, i64 24
  store i64 0, ptr %r452
  %r453 = load i64, ptr %r413
  %r454 = getelementptr i8, ptr %r450, i64 32
  store i64 %r453, ptr %r454
  %r455 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r455)
  %r456 = getelementptr i8, ptr %r450, i64 40
  store ptr %r455, ptr %r456
  %r457 = load ptr, ptr %r410
  call void @bs_inc_rc(ptr %r457)
  %r458 = getelementptr i8, ptr %r450, i64 48
  store ptr %r457, ptr %r458
  %r459 = load ptr, ptr %r412
  call void @bs_inc_rc(ptr %r459)
  %r460 = getelementptr i8, ptr %r450, i64 56
  store ptr %r459, ptr %r460
  %r461 = call ptr @bs_map_new()
  call void @bs_inc_rc(ptr %r461)
  %r462 = getelementptr i8, ptr %r450, i64 64
  store ptr %r461, ptr %r462
  %r463 = call ptr @bs_map_new()
  call void @bs_inc_rc(ptr %r463)
  %r464 = getelementptr i8, ptr %r450, i64 72
  store ptr %r463, ptr %r464
  %r465 = call ptr @bs_map_new()
  call void @bs_inc_rc(ptr %r465)
  %r466 = getelementptr i8, ptr %r450, i64 80
  store ptr %r465, ptr %r466
  %r467 = load ptr, ptr %r449
  call void @bs_inc_rc(ptr %r467)
  %r468 = getelementptr i8, ptr %r450, i64 88
  store ptr %r467, ptr %r468
  %r469 = getelementptr i8, ptr %r450, i64 96
  store i1 false, ptr %r469
  %r470 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r470)
  %r471 = getelementptr i8, ptr %r450, i64 104
  store ptr %r470, ptr %r471
  %r472 = call ptr @bs_list_alloc(i64 0)
  call void @bs_inc_rc(ptr %r472)
  %r473 = getelementptr i8, ptr %r450, i64 112
  store ptr %r472, ptr %r473
  %r474 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r474)
  %r475 = getelementptr i8, ptr %r450, i64 120
  store ptr %r474, ptr %r475
  %r476 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr %r476)
  %r477 = getelementptr i8, ptr %r450, i64 128
  store ptr %r476, ptr %r477
  %r478 = load ptr, ptr %r13
  call void @bs_inc_rc(ptr %r478)
  %r479 = getelementptr i8, ptr %r450, i64 136
  store ptr %r478, ptr %r479
  %r480 = load ptr, ptr %r23
  call void @bs_inc_rc(ptr %r480)
  %r481 = getelementptr i8, ptr %r450, i64 144
  store ptr %r480, ptr %r481
  %r482 = load ptr, ptr %r25
  call void @bs_inc_rc(ptr %r482)
  %r483 = getelementptr i8, ptr %r450, i64 152
  store ptr %r482, ptr %r483
  %r484 = load ptr, ptr %r27
  call void @bs_inc_rc(ptr %r484)
  %r485 = getelementptr i8, ptr %r450, i64 160
  store ptr %r484, ptr %r485
  %r486 = load ptr, ptr %r29
  call void @bs_inc_rc(ptr %r486)
  %r487 = getelementptr i8, ptr %r450, i64 168
  store ptr %r486, ptr %r487
  %r488 = alloca ptr
  store ptr %r450, ptr %r488
  %r489 = call ptr @bs_list_alloc(i64 0)
  %r490 = alloca ptr
  store ptr %r489, ptr %r490
  %r491 = load ptr, ptr %r425
  %r492 = getelementptr i8, ptr %r491, i64 32
  %r493 = load ptr, ptr %r492
  %r494 = getelementptr inbounds i8, ptr %r493, i64 12
  %r495 = load i32, ptr %r494
  %r496 = zext i32 %r495 to i64
  %r497 = getelementptr inbounds i8, ptr %r493, i64 24
  %r498 = load ptr, ptr %r497
  %r499 = alloca i64
  store i64 0, ptr %r499
  %r500 = alloca ptr
  br label %for_cond_67
for_cond_67:
  %r501 = load i64, ptr %r499
  %r502 = icmp slt i64 %r501, %r496
  br i1 %r502, label %for_body_68, label %for_end_70
for_body_68:
  %r503 = getelementptr inbounds i64, ptr %r498, i64 %r501
  %r504 = load i64, ptr %r503
  %r505 = inttoptr i64 %r504 to ptr
  store ptr %r505, ptr %r500
  %r506 = load ptr, ptr %r500
  %r507 = getelementptr i8, ptr %r506, i64 24
  %r508 = load ptr, ptr %r507
  %r509 = call ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr %r508)
  %r510 = alloca ptr
  store ptr %r509, ptr %r510
  %r511 = load ptr, ptr %r500
  %r512 = getelementptr inbounds i8, ptr %r511, i64 16
  %r513 = load ptr, ptr %r512
  %r514 = call ptr @bs_str_concat(ptr @.str_282, ptr %r513)
  %r515 = alloca ptr
  store ptr %r514, ptr %r515
  %r516 = load ptr, ptr %r490
  %r517 = load ptr, ptr %r510
  %r518 = call ptr @bs_str_concat(ptr %r517, ptr @.str_160)
  %r519 = load ptr, ptr %r515
  %r520 = call ptr @bs_str_concat(ptr %r518, ptr %r519)
  call void @bs_inc_rc(ptr %r520)
  %r521 = ptrtoint ptr %r520 to i64
  %r522 = call ptr @bs_list_push(ptr %r516, i64 %r521)
  store ptr %r522, ptr %r490
  %r523 = load ptr, ptr %r488
  %r524 = getelementptr i8, ptr %r523, i64 16
  %r525 = load i64, ptr %r524
  %r526 = add i64 %r525, 1
  %r527 = alloca i64
  store i64 %r526, ptr %r527
  %r528 = load i64, ptr %r527
  %r529 = call ptr @bs_int_to_str(i64 %r528)
  %r530 = call ptr @bs_str_concat(ptr @.str_18, ptr %r529)
  %r531 = alloca ptr
  store ptr %r530, ptr %r531
  %r532 = load ptr, ptr %r488
  %r533 = load i64, ptr %r532
  %r534 = icmp eq i64 %r533, 1
  br i1 %r534, label %reuse_fast_71, label %reuse_slow_72
reuse_fast_71:
  br label %reuse_done_73
reuse_slow_72:
  %r535 = call ptr @bs_record_reuse(ptr %r532, i64 20)
  br label %reuse_done_73
reuse_done_73:
  %r536 = phi ptr [ %r532, %reuse_fast_71 ], [ %r535, %reuse_slow_72 ]
  %r537 = load i64, ptr %r527
  %r538 = getelementptr i8, ptr %r536, i64 16
  store i64 %r537, ptr %r538
  %r539 = load ptr, ptr %r531
  %r540 = call ptr @bs_str_concat(ptr @.str_21, ptr %r539)
  %r541 = call ptr @bs_str_concat(ptr %r540, ptr @.str_177)
  %r542 = load ptr, ptr %r510
  %r543 = call ptr @bs_str_concat(ptr %r541, ptr %r542)
  %r544 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r536, ptr %r543)
  store ptr %r544, ptr %r488
  %r545 = load ptr, ptr %r488
  %r546 = load ptr, ptr %r510
  %r547 = call ptr @bs_str_concat(ptr @.str_178, ptr %r546)
  %r548 = call ptr @bs_str_concat(ptr %r547, ptr @.str_160)
  %r549 = load ptr, ptr %r515
  %r550 = call ptr @bs_str_concat(ptr %r548, ptr %r549)
  %r551 = call ptr @bs_str_concat(ptr %r550, ptr @.str_36)
  %r552 = load ptr, ptr %r531
  %r553 = call ptr @bs_str_concat(ptr %r551, ptr %r552)
  %r554 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r545, ptr %r553)
  store ptr %r554, ptr %r488
  %r555 = load ptr, ptr %r488
  %r556 = load i64, ptr %r555
  %r557 = icmp eq i64 %r556, 1
  br i1 %r557, label %reuse_fast_74, label %reuse_slow_75
reuse_fast_74:
  br label %reuse_done_76
reuse_slow_75:
  %r558 = call ptr @bs_record_reuse(ptr %r555, i64 20)
  br label %reuse_done_76
reuse_done_76:
  %r559 = phi ptr [ %r555, %reuse_fast_74 ], [ %r558, %reuse_slow_75 ]
  %r560 = load ptr, ptr %r488
  %r561 = getelementptr i8, ptr %r560, i64 64
  %r562 = load ptr, ptr %r561
  %r563 = load ptr, ptr %r500
  %r564 = getelementptr i8, ptr %r563, i64 16
  %r565 = load ptr, ptr %r564
  %r566 = load ptr, ptr %r531
  call void @bs_inc_rc(ptr %r566)
  %r567 = ptrtoint ptr %r566 to i64
  %r568 = call ptr @bs_map_set(ptr %r562, ptr %r565, i64 %r567)
  call void @bs_inc_rc(ptr %r568)
  %r569 = getelementptr i8, ptr %r559, i64 64
  store ptr %r568, ptr %r569
  %r570 = load ptr, ptr %r488
  %r571 = getelementptr i8, ptr %r570, i64 72
  %r572 = load ptr, ptr %r571
  %r573 = load ptr, ptr %r500
  %r574 = getelementptr i8, ptr %r573, i64 16
  %r575 = load ptr, ptr %r574
  %r576 = load ptr, ptr %r510
  call void @bs_inc_rc(ptr %r576)
  %r577 = ptrtoint ptr %r576 to i64
  %r578 = call ptr @bs_map_set(ptr %r572, ptr %r575, i64 %r577)
  call void @bs_inc_rc(ptr %r578)
  %r579 = getelementptr i8, ptr %r559, i64 72
  store ptr %r578, ptr %r579
  %r580 = load ptr, ptr %r488
  %r581 = getelementptr i8, ptr %r580, i64 80
  %r582 = load ptr, ptr %r581
  %r583 = load ptr, ptr %r500
  %r584 = getelementptr i8, ptr %r583, i64 16
  %r585 = load ptr, ptr %r584
  %r586 = load ptr, ptr %r500
  %r587 = getelementptr i8, ptr %r586, i64 24
  %r588 = load ptr, ptr %r587
  call void @bs_inc_rc(ptr %r588)
  %r589 = ptrtoint ptr %r588 to i64
  %r590 = call ptr @bs_map_set(ptr %r582, ptr %r585, i64 %r589)
  call void @bs_inc_rc(ptr %r590)
  %r591 = getelementptr i8, ptr %r559, i64 80
  store ptr %r590, ptr %r591
  store ptr %r559, ptr %r488
  %r592 = load ptr, ptr %r510
  call void @bs_dec_rc(ptr %r592)
  br label %for_step_69
for_step_69:
  %r593 = add i64 %r501, 1
  store i64 %r593, ptr %r499
  br label %for_cond_67
for_end_70:
  %r594 = load ptr, ptr %r488
  %r595 = load ptr, ptr %r425
  %r596 = getelementptr i8, ptr %r595, i64 48
  %r597 = load ptr, ptr %r596
  %r598 = call ptr @bs_fn_core_llvm_ir_bs_emit_block(ptr %r594, ptr %r597)
  %r599 = alloca ptr
  store ptr %r598, ptr %r599
  %r600 = load ptr, ptr %r599
  %r601 = getelementptr i8, ptr %r600, i64 16
  %r602 = load ptr, ptr %r601
  call void @bs_inc_rc(ptr %r602)
  store ptr %r602, ptr %r488
  %r603 = load ptr, ptr %r488
  %r604 = getelementptr i8, ptr %r603, i64 96
  %r605 = load i1, ptr %r604
  %r606 = xor i1 %r605, true
  %r607 = alloca i64
  br i1 %r606, label %if_then_77, label %if_else_78
if_then_77:
  %r608 = load ptr, ptr %r488
  %r609 = load ptr, ptr %r599
  %r610 = getelementptr i8, ptr %r609, i64 24
  %r611 = load ptr, ptr %r610
  %r612 = load ptr, ptr %r599
  %r613 = getelementptr i8, ptr %r612, i64 32
  %r614 = load ptr, ptr %r613
  %r615 = load ptr, ptr %r449
  %r616 = call ptr @bs_fn_core_llvm_ir_bs_coerce(ptr %r608, ptr %r611, ptr %r614, ptr %r615)
  %r617 = alloca ptr
  store ptr %r616, ptr %r617
  %r618 = load ptr, ptr %r617
  %r619 = getelementptr i8, ptr %r618, i64 16
  %r620 = load ptr, ptr %r619
  %r621 = load ptr, ptr %r449
  %r622 = call ptr @bs_str_concat(ptr @.str_257, ptr %r621)
  %r623 = call ptr @bs_str_concat(ptr %r622, ptr @.str_160)
  %r624 = load ptr, ptr %r617
  %r625 = getelementptr inbounds i8, ptr %r624, i64 24
  %r626 = load ptr, ptr %r625
  %r627 = call ptr @bs_str_concat(ptr %r623, ptr %r626)
  %r628 = call ptr @bs_fn_core_llvm_ir_bs_push_line(ptr %r620, ptr %r627)
  store ptr %r628, ptr %r488
  %r629 = load ptr, ptr %r617
  call void @bs_dec_rc(ptr %r629)
  store i64 0, ptr %r607
  br label %if_end_79
if_else_78:
  store i64 0, ptr %r607
  br label %if_end_79
if_end_79:
  %r630 = load i64, ptr %r607
  %r631 = load ptr, ptr %r488
  %r632 = getelementptr i8, ptr %r631, i64 48
  %r633 = load ptr, ptr %r632
  call void @bs_inc_rc(ptr %r633)
  store ptr %r633, ptr %r410
  %r634 = load ptr, ptr %r488
  %r635 = getelementptr i8, ptr %r634, i64 56
  %r636 = load ptr, ptr %r635
  call void @bs_inc_rc(ptr %r636)
  store ptr %r636, ptr %r412
  %r637 = load ptr, ptr %r488
  %r638 = getelementptr i8, ptr %r637, i64 32
  %r639 = load i64, ptr %r638
  store i64 %r639, ptr %r413
  %r640 = load ptr, ptr %r490
  %r641 = call ptr @bs_list_join(ptr %r640, ptr @.str_161)
  %r642 = alloca ptr
  store ptr %r641, ptr %r642
  %r643 = load ptr, ptr %r488
  %r644 = getelementptr i8, ptr %r643, i64 40
  %r645 = load ptr, ptr %r644
  %r646 = call ptr @bs_list_join(ptr %r645, ptr @.str_283)
  %r647 = alloca ptr
  store ptr %r646, ptr %r647
  %r648 = load ptr, ptr %r415
  %r649 = load ptr, ptr %r449
  %r650 = call ptr @bs_str_concat(ptr @.str_284, ptr %r649)
  %r651 = call ptr @bs_str_concat(ptr %r650, ptr @.str_163)
  %r652 = load ptr, ptr %r444
  %r653 = call ptr @bs_str_concat(ptr %r651, ptr %r652)
  %r654 = call ptr @bs_str_concat(ptr %r653, ptr @.str_164)
  %r655 = load ptr, ptr %r642
  %r656 = call ptr @bs_str_concat(ptr %r654, ptr %r655)
  %r657 = call ptr @bs_str_concat(ptr %r656, ptr @.str_285)
  %r658 = load ptr, ptr %r647
  %r659 = call ptr @bs_str_concat(ptr %r657, ptr %r658)
  %r660 = call ptr @bs_str_concat(ptr %r659, ptr @.str_286)
  call void @bs_inc_rc(ptr %r660)
  %r661 = ptrtoint ptr %r660 to i64
  %r662 = call ptr @bs_list_push(ptr %r648, i64 %r661)
  store ptr %r662, ptr %r415
  %r663 = load ptr, ptr %r647
  call void @bs_dec_rc(ptr %r663)
  %r664 = load ptr, ptr %r642
  call void @bs_dec_rc(ptr %r664)
  %r665 = load ptr, ptr %r599
  call void @bs_dec_rc(ptr %r665)
  %r666 = load ptr, ptr %r490
  call void @bs_dec_rc(ptr %r666)
  %r667 = load ptr, ptr %r488
  call void @bs_dec_rc(ptr %r667)
  %r668 = load ptr, ptr %r449
  call void @bs_dec_rc(ptr %r668)
  %r669 = load ptr, ptr %r444
  call void @bs_dec_rc(ptr %r669)
  br label %for_step_62
for_step_62:
  %r670 = add i64 %r426, 1
  store i64 %r670, ptr %r424
  br label %for_cond_60
for_end_63:
  %r671 = load ptr, ptr %r301
  %r672 = call ptr @bs_list_join(ptr %r671, ptr @.str_283)
  %r673 = alloca ptr
  store ptr %r672, ptr %r673
  %r674 = load ptr, ptr %r410
  %r675 = call ptr @bs_list_join(ptr %r674, ptr @.str_283)
  %r676 = alloca ptr
  store ptr %r675, ptr %r676
  %r677 = load ptr, ptr %r415
  %r678 = call ptr @bs_list_join(ptr %r677, ptr @.str_287)
  %r679 = alloca ptr
  store ptr %r678, ptr %r679
  %r680 = load ptr, ptr %r673
  %r681 = call ptr @bs_str_concat(ptr %r680, ptr @.str_287)
  %r682 = load ptr, ptr %r676
  %r683 = call ptr @bs_str_concat(ptr %r681, ptr %r682)
  %r684 = call ptr @bs_str_concat(ptr %r683, ptr @.str_287)
  %r685 = load ptr, ptr %r679
  %r686 = call ptr @bs_str_concat(ptr %r684, ptr %r685)
  %r687 = call ptr @bs_str_concat(ptr %r686, ptr @.str_283)
  %r688 = load ptr, ptr %r679
  %r689 = icmp ne ptr %r688, %r687
  br i1 %r689, label %drop_80, label %skip_drop_81
drop_80:
  call void @bs_dec_rc(ptr %r688)
  br label %skip_drop_81
skip_drop_81:
  %r690 = load ptr, ptr %r676
  %r691 = icmp ne ptr %r690, %r687
  br i1 %r691, label %drop_82, label %skip_drop_83
drop_82:
  call void @bs_dec_rc(ptr %r690)
  br label %skip_drop_83
skip_drop_83:
  %r692 = load ptr, ptr %r673
  %r693 = icmp ne ptr %r692, %r687
  br i1 %r693, label %drop_84, label %skip_drop_85
drop_84:
  call void @bs_dec_rc(ptr %r692)
  br label %skip_drop_85
skip_drop_85:
  %r694 = load ptr, ptr %r415
  %r695 = icmp ne ptr %r694, %r687
  br i1 %r695, label %drop_86, label %skip_drop_87
drop_86:
  call void @bs_dec_rc(ptr %r694)
  br label %skip_drop_87
skip_drop_87:
  %r696 = load ptr, ptr %r412
  %r697 = icmp ne ptr %r696, %r687
  br i1 %r697, label %drop_88, label %skip_drop_89
drop_88:
  call void @bs_dec_rc(ptr %r696)
  br label %skip_drop_89
skip_drop_89:
  %r698 = load ptr, ptr %r410
  %r699 = icmp ne ptr %r698, %r687
  br i1 %r699, label %drop_90, label %skip_drop_91
drop_90:
  call void @bs_dec_rc(ptr %r698)
  br label %skip_drop_91
skip_drop_91:
  %r700 = load ptr, ptr %r301
  %r701 = icmp ne ptr %r700, %r687
  br i1 %r701, label %drop_92, label %skip_drop_93
drop_92:
  call void @bs_dec_rc(ptr %r700)
  br label %skip_drop_93
skip_drop_93:
  %r702 = load ptr, ptr %r228
  %r703 = icmp ne ptr %r702, %r687
  br i1 %r703, label %drop_94, label %skip_drop_95
drop_94:
  call void @bs_dec_rc(ptr %r702)
  br label %skip_drop_95
skip_drop_95:
  %r704 = load ptr, ptr %r226
  %r705 = icmp ne ptr %r704, %r687
  br i1 %r705, label %drop_96, label %skip_drop_97
drop_96:
  call void @bs_dec_rc(ptr %r704)
  br label %skip_drop_97
skip_drop_97:
  %r706 = load ptr, ptr %r29
  %r707 = icmp ne ptr %r706, %r687
  br i1 %r707, label %drop_98, label %skip_drop_99
drop_98:
  call void @bs_dec_rc(ptr %r706)
  br label %skip_drop_99
skip_drop_99:
  %r708 = load ptr, ptr %r27
  %r709 = icmp ne ptr %r708, %r687
  br i1 %r709, label %drop_100, label %skip_drop_101
drop_100:
  call void @bs_dec_rc(ptr %r708)
  br label %skip_drop_101
skip_drop_101:
  %r710 = load ptr, ptr %r25
  %r711 = icmp ne ptr %r710, %r687
  br i1 %r711, label %drop_102, label %skip_drop_103
drop_102:
  call void @bs_dec_rc(ptr %r710)
  br label %skip_drop_103
skip_drop_103:
  %r712 = load ptr, ptr %r23
  %r713 = icmp ne ptr %r712, %r687
  br i1 %r713, label %drop_104, label %skip_drop_105
drop_104:
  call void @bs_dec_rc(ptr %r712)
  br label %skip_drop_105
skip_drop_105:
  %r714 = load ptr, ptr %r13
  %r715 = icmp ne ptr %r714, %r687
  br i1 %r715, label %drop_106, label %skip_drop_107
drop_106:
  call void @bs_dec_rc(ptr %r714)
  br label %skip_drop_107
skip_drop_107:
  %r716 = load ptr, ptr %r7
  %r717 = icmp ne ptr %r716, %r687
  br i1 %r717, label %drop_108, label %skip_drop_109
drop_108:
  call void @bs_dec_rc(ptr %r716)
  br label %skip_drop_109
skip_drop_109:
  %r718 = load ptr, ptr %r5
  %r719 = icmp ne ptr %r718, %r687
  br i1 %r719, label %drop_110, label %skip_drop_111
drop_110:
  call void @bs_dec_rc(ptr %r718)
  br label %skip_drop_111
skip_drop_111:
  ret ptr %r687
}

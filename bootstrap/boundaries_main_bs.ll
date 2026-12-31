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
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_extract_examples(ptr, ptr)
declare ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr, ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr)
declare ptr @bs_fn_core_test_gen_bs_extract_verifies(ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_policy_ll(ptr)
declare ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr)
declare ptr @bs_fn_core_editor_bs_format_bs_source(ptr)
declare ptr @bs_fn_core_parser_bs_parse_module_summary(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_compress(ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_core_bs()
declare ptr @bs_fn_core_graph_bs_render_module_map(ptr)
declare ptr @bs_fn_core_editor_bs_splice_rm(ptr, ptr)
declare ptr @bs_fn_core_lexer_bs_tokenize(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_ll_zero(ptr)
declare i1 @bs_fn_core_editor_bs_src_contains_ident(ptr, ptr)
declare ptr @bs_fn_core_tokens_bs_keyword_kind(ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_toml(ptr)
declare ptr @bs_fn_core_check_bs_check_modules(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_decompress(ptr)
declare ptr @bs_fn_core_editor_bs_materialize_map_file(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_runtime_decls()
declare ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr)
declare ptr @bs_fn_core_editor_bs_rename_in_source(ptr, ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr)
declare ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr)
declare ptr @bs_fn_core_editor_bs_auto_imports_for(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_main_bs()
declare ptr @bs_fn_core_graph_bs_render_project_map(ptr)
declare ptr @bs_fn_core_manifest_bs_parse_manifest(ptr)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr, ptr, i1)
declare ptr @bs_fn_core_editor_bs_impact_symbol_report(ptr, ptr)
declare ptr @bs_fn_core_test_gen_bs_generate_test_harness_ex(ptr, ptr, ptr, ptr, i1)
declare ptr @bs_fn_core_editor_bs_parse_apply_ops(ptr)
declare i64 @bs_fn_core_editor_bs_count_callers(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_mod_path_from_rel(ptr)
declare ptr @bs_fn_core_bsc_index_bs_search_index_bsc(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_extract_symbol_source(ptr, ptr)
declare ptr @bs_fn_core_editor_bs_show_symbol_report(ptr, ptr, ptr)
declare ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr, ptr)
declare i64 @bs_fn_core_full_parser_bs_count_parsed_fns(ptr)
declare ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_put(ptr, ptr, ptr)
declare i64 @bs_fn_core_lexer_bs_count_tokens(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_llvm_escape_bytes(ptr)

@.str_1 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\5C\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"/\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"./\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c".\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c".brainstorm\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"dist\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"target\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"runtime\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"stdlib\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"vscode-brainstorm\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c".git\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".bs\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"C:\5CProgram Files\5CLLVM\5Cbin\5Cclang.exe\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"clang\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [39 x i8] } { i64 -1, i32 1, i32 38, [39 x i8] c"C:\5CProgram Files\5CLLVM\5Cbin\5Clld-link.exe\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"lld-link\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"runtime/bs_rt.c\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"BS_RUNTIME_DIR\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"bs_rt.c\00" }, align 8
@.str_21 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"USERPROFILE\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c".brainstorm/runtime/bs_rt.c\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"HOME\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [18 x i8] } { i64 -1, i32 1, i32 17, [18 x i8] c"./runtime/bs_rt.c\00" }, align 8
@.str_25 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"runtime/bs\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"bs\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c".brainstorm/runtime/bs\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"./runtime/bs\00" }, align 8
@.str_29 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"BS_STDLIB_DIR\00" }, align 8
@.str_30 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c".brainstorm/stdlib\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c".brainstorm/pkg\00" }, align 8
@.str_32 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"..\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"core\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c":\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"#\00" }, align 8
@.str_37 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"=\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"sha256=\00" }, align 8
@.str_39 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"path:\00" }, align 8
@.str_40 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"url:\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"url_\00" }, align 8
@.str_42 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"_download.bspkg\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"http://\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"https://\00" }, align 8
@.str_45 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"curl\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"-fsSL\00" }, align 8
@.str_47 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-o\00" }, align 8
@.str_48 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c"[SECURITY] failed to fetch .bspkg for `\00" }, align 8
@.str_49 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"` from `\00" }, align 8
@.str_50 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"`\00" }, align 8
@.str_51 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"brainstorm.toml\00" }, align 8
@.str_52 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"core/\00" }, align 8
@.str_53 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c"[SECURITY] SHA-256 mismatch for `\00" }, align 8
@.str_54 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"`: expected \00" }, align 8
@.str_55 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c", got \00" }, align 8
@.str_56 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"git:\00" }, align 8
@.str_57 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"_\00" }, align 8
@.str_58 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"HEAD\00" }, align 8
@.str_59 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"git\00" }, align 8
@.str_60 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-C\00" }, align 8
@.str_61 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"fetch\00" }, align 8
@.str_62 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"--depth\00" }, align 8
@.str_63 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"1\00" }, align 8
@.str_64 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"origin\00" }, align 8
@.str_65 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"reset\00" }, align 8
@.str_66 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--hard\00" }, align 8
@.str_67 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"FETCH_HEAD\00" }, align 8
@.str_68 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"clone\00" }, align 8
@.str_69 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--branch\00" }, align 8
@.str_70 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"[dependencies]\00" }, align 8
@.str_71 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"bsc\00" }, align 8
@.str_72 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"db\00" }, align 8
@.str_73 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"web\00" }, align 8
@.str_74 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"vec\00" }, align 8
@.str_75 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"regex\00" }, align 8
@.str_76 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"crypto\00" }, align 8
@.str_77 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"cli\00" }, align 8
@.str_78 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"yaml\00" }, align 8
@.str_79 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"redis\00" }, align 8
@.str_80 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"pg\00" }, align 8
@.str_81 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"media\00" }, align 8
@.str_82 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"tui\00" }, align 8
@.str_83 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"csv\00" }, align 8
@.str_84 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"toml\00" }, align 8
@.str_85 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"time\00" }, align 8
@.str_86 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"log\00" }, align 8
@.str_87 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"tls\00" }, align 8
@.str_88 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"use std.\00" }, align 8
@.str_89 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"/core\00" }, align 8
@.str_90 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"std/\00" }, align 8
@.str_91 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"brainstorm.lock\00" }, align 8
@.str_92 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"[SECURITY] dependency `\00" }, align 8
@.str_93 = private constant { i64, i32, i32, [46 x i8] } { i64 -1, i32 1, i32 45, [46 x i8] c"` hash mismatch vs brainstorm.lock (expected \00" }, align 8
@.str_94 = private constant { i64, i32, i32, [50 x i8] } { i64 -1, i32 1, i32 49, [50 x i8] c"). Run `brainstorm deps --update` if intentional.\00" }, align 8
@.str_95 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-c\00" }, align 8
@.str_96 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"-Wno-override-module\00" }, align 8
@.str_97 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"T:\00" }, align 8
@.str_98 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"E:\00" }, align 8
@.str_99 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"F:\00" }, align 8
@.str_100 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"|\00" }, align 8
@.str_101 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"_win.bs\00" }, align 8
@.str_102 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"_unix.bs\00" }, align 8
@.str_103 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"O3\00" }, align 8
@.str_104 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"O0\00" }, align 8
@.str_105 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"lib\00" }, align 8
@.str_106 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"bin\00" }, align 8
@.str_107 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"rtbs:\00" }, align 8
@.str_108 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"error: brainstorm.toml not found in \00" }, align 8
@.str_109 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c".brainstorm/\00" }, align 8
@.str_110 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"/build.fp\00" }, align 8
@.str_111 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-O3\00" }, align 8
@.str_112 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-O0\00" }, align 8
@.str_113 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"{\22ok\22:true,\22out\22:\22\00" }, align 8
@.str_114 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"\22,\22compiled\22:0,\22cached\22:true}\00" }, align 8
@.str_115 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Built native \00" }, align 8
@.str_116 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c" (0 compiled, cached, \00" }, align 8
@.str_117 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c")\00" }, align 8
@.str_118 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"ERROR: \00" }, align 8
@.str_119 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c".brainstorm/self_obj\00" }, align 8
@.str_120 = private constant { i64, i32, i32, [43 x i8] } { i64 -1, i32 1, i32 42, [43 x i8] c"error: runtime bs_rt.c not found (checked \00" }, align 8
@.str_121 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"net\00" }, align 8
@.str_122 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"nonet\00" }, align 8
@.str_123 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"/.brainstorm/cache\00" }, align 8
@.str_124 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"/bs_rt_\00" }, align 8
@.str_125 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c".o\00" }, align 8
@.str_126 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"--bs-batch\00" }, align 8
@.str_127 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"-DBS_BUILD_LIB\00" }, align 8
@.str_128 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"-DBS_ENABLE_NET\00" }, align 8
@.str_129 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"/bs_policy_\00" }, align 8
@.str_130 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"/bs_policy.ll\00" }, align 8
@.str_131 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--bs-next\00" }, align 8
@.str_132 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"/bs_rt_bs_\00" }, align 8
@.str_133 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"runtime/bs/\00" }, align 8
@.str_134 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".ll\00" }, align 8
@.str_135 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"clang batch failed: \00" }, align 8
@.str_136 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"/link.hash\00" }, align 8
@.str_137 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c"\22,\22compiled\22:0,\22cached\22:\00" }, align 8
@.str_138 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"}\00" }, align 8
@.str_139 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c" (0 compiled, \00" }, align 8
@.str_140 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c" cached, \00" }, align 8
@.str_141 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"-fuse-ld=lld\00" }, align 8
@.str_142 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"/usr/bin/ld.lld\00" }, align 8
@.str_143 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"-shared\00" }, align 8
@.str_144 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"-lwinhttp\00" }, align 8
@.str_145 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"-lws2_32\00" }, align 8
@.str_146 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-lm\00" }, align 8
@.str_147 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"-lpthread\00" }, align 8
@.str_148 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"#pragma once\00" }, align 8
@.str_149 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"#include <stdint.h>\00" }, align 8
@.str_150 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"#include <stdbool.h>\00" }, align 8
@.str_151 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"main\00" }, align 8
@.str_152 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"int\00" }, align 8
@.str_153 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"int64_t\00" }, align 8
@.str_154 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"float\00" }, align 8
@.str_155 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"double\00" }, align 8
@.str_156 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"bool\00" }, align 8
@.str_157 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"void*\00" }, align 8
@.str_158 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c" \00" }, align 8
@.str_159 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c", \00" }, align 8
@.str_160 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" bs_fn_\00" }, align 8
@.str_161 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"(\00" }, align 8
@.str_162 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c");\00" }, align 8
@.str_163 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c".dll\00" }, align 8
@.str_164 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c".h\00" }, align 8
@.str_165 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".so\00" }, align 8
@.str_166 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c".dylib\00" }, align 8
@.str_167 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"\22,\22compiled\22:\00" }, align 8
@.str_168 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c",\22cached\22:\00" }, align 8
@.str_169 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c" (\00" }, align 8
@.str_170 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c" compiled, \00" }, align 8
@.str_171 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"link failed: \00" }, align 8
@.str_172 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"ERROR: E0209 \00" }, align 8
@.str_173 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"::\00" }, align 8
@.str_174 = private constant { i64, i32, i32, [62 x i8] } { i64 -1, i32 1, i32 61, [62 x i8] c": example block targets private function \E2\80\94 mark it `pub fn`\00" }, align 8
@.str_175 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"ERROR: E0210 \00" }, align 8
@.str_176 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c": example references private helper `\00" }, align 8
@.str_177 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"` \E2\80\94 mark it `pub fn` or inline it\00" }, align 8
@.str_178 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"::verify(\00" }, align 8
@.str_179 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"): references private helper `\00" }, align 8
@.str_180 = private constant { i64, i32, i32, [45 x i8] } { i64 -1, i32 1, i32 44, [45 x i8] c"{\22ok\22:true,\22passed\22:0,\22failed\22:0,\22cached\22:0}\00" }, align 8
@.str_181 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c"Tests: 0 passed, 0 failed\00" }, align 8
@.str_182 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c".brainstorm/bs_test_runner.exe\00" }, align 8
@.str_183 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"test_ir\00" }, align 8
@.str_184 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"_bs_test_runner.bs\00" }, align 8
@.str_185 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"/boundaries\00" }, align 8
@.str_186 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"/brainstorm.toml\00" }, align 8
@.str_187 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"/core/hello.bs\00" }, align 8
@.str_188 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"/boundaries/main.bs\00" }, align 8
@.str_189 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"Initialized brainstorm project `\00" }, align 8
@.str_190 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"file\00" }, align 8
@.str_191 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"put\00" }, align 8
@.str_192 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"rename\00" }, align 8
@.str_193 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"rm\00" }, align 8
@.str_194 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"{\22ok\22:false,\22applied\22:\00" }, align 8
@.str_195 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c",\22errors\22:\00" }, align 8
@.str_196 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"dist/\00" }, align 8
@.str_197 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c".exe\00" }, align 8
@.str_198 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"ir\00" }, align 8
@.str_199 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22applied\22:\00" }, align 8
@.str_200 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c",\22run\22:\22\00" }, align 8
@.str_201 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"\22}\00" }, align 8
@.str_202 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"run failed: \00" }, align 8
@.str_203 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"Applied \00" }, align 8
@.str_204 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c" op(s) OK\00" }, align 8
@.str_205 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"brainstorm \00" }, align 8
@.str_206 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c" (self-hosted native LLVM compiler)\00" }, align 8
@.str_207 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"USAGE:\00" }, align 8
@.str_208 = private constant { i64, i32, i32, [51 x i8] } { i64 -1, i32 1, i32 50, [51 x i8] c"  brainstorm [--project <dir>] <command> [options]\00" }, align 8
@.str_209 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"PROJECT & GRAPH:\00" }, align 8
@.str_210 = private constant { i64, i32, i32, [59 x i8] } { i64 -1, i32 1, i32 58, [59 x i8] c"  init <dir>             Scaffold a new Brainstorm project\00" }, align 8
@.str_211 = private constant { i64, i32, i32, [68 x i8] } { i64 -1, i32 1, i32 67, [68 x i8] c"  brief                  Compact map + [todo] + failing test traces\00" }, align 8
@.str_212 = private constant { i64, i32, i32, [68 x i8] } { i64 -1, i32 1, i32 67, [68 x i8] c"  map [--apply]          Print dependency map or apply a map sketch\00" }, align 8
@.str_213 = private constant { i64, i32, i32, [60 x i8] } { i64 -1, i32 1, i32 59, [60 x i8] c"  show <sym>             Show symbol definition and callers\00" }, align 8
@.str_214 = private constant { i64, i32, i32, [64 x i8] } { i64 -1, i32 1, i32 63, [64 x i8] c"  impact <sym>           Show transitive dependents of a symbol\00" }, align 8
@.str_215 = private constant { i64, i32, i32, [63 x i8] } { i64 -1, i32 1, i32 62, [63 x i8] c"  search <query>         Zero-decode search across the project\00" }, align 8
@.str_216 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"EDITING & PACKAGING:\00" }, align 8
@.str_217 = private constant { i64, i32, i32, [81 x i8] } { i64 -1, i32 1, i32 80, [81 x i8] c"  apply [flags]          Atomic batch edit (file/put/rename/rm) + check/test/run\00" }, align 8
@.str_218 = private constant { i64, i32, i32, [70 x i8] } { i64 -1, i32 1, i32 69, [70 x i8] c"  put <file::sym>        Replace or append a single symbol from stdin\00" }, align 8
@.str_219 = private constant { i64, i32, i32, [66 x i8] } { i64 -1, i32 1, i32 65, [66 x i8] c"  rename <old> <new>     Rename a symbol across the project graph\00" }, align 8
@.str_220 = private constant { i64, i32, i32, [41 x i8] } { i64 -1, i32 1, i32 40, [41 x i8] c"  rm <sym>               Remove a symbol\00" }, align 8
@.str_221 = private constant { i64, i32, i32, [53 x i8] } { i64 -1, i32 1, i32 52, [53 x i8] c"  fmt                    Format all .bs source files\00" }, align 8
@.str_222 = private constant { i64, i32, i32, [71 x i8] } { i64 -1, i32 1, i32 70, [71 x i8] c"  pack [out.bspkg]       Pack project into a compressed .bspkg archive\00" }, align 8
@.str_223 = private constant { i64, i32, i32, [49 x i8] } { i64 -1, i32 1, i32 48, [49 x i8] c"  unpack <pkg> [dir]     Unpack a .bspkg archive\00" }, align 8
@.str_224 = private constant { i64, i32, i32, [74 x i8] } { i64 -1, i32 1, i32 73, [74 x i8] c"  embed <file> <out.bs>  Embed a static asset as a pure .bs byte constant\00" }, align 8
@.str_225 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"BUILD, TEST & RUN:\00" }, align 8
@.str_226 = private constant { i64, i32, i32, [60 x i8] } { i64 -1, i32 1, i32 59, [60 x i8] c"  check [--json]         Type, purity, and capability check\00" }, align 8
@.str_227 = private constant { i64, i32, i32, [54 x i8] } { i64 -1, i32 1, i32 53, [54 x i8] c"  test [--strict]        Run co-located example tests\00" }, align 8
@.str_228 = private constant { i64, i32, i32, [71 x i8] } { i64 -1, i32 1, i32 70, [71 x i8] c"  build [--release|--lib] Compile native binary (-O3) or C-ABI library\00" }, align 8
@.str_229 = private constant { i64, i32, i32, [54 x i8] } { i64 -1, i32 1, i32 53, [54 x i8] c"  run [--release|--dry-run] Build and execute project\00" }, align 8
@.str_230 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"MAINTENANCE:\00" }, align 8
@.str_231 = private constant { i64, i32, i32, [86 x i8] } { i64 -1, i32 1, i32 85, [86 x i8] c"  deps [--frozen|--update] Resolve/verify transitive [dependencies] & brainstorm.lock\00" }, align 8
@.str_232 = private constant { i64, i32, i32, [83 x i8] } { i64 -1, i32 1, i32 82, [83 x i8] c"  upgrade                Upgrade brainstorm, runtime, and stdlib to latest release\00" }, align 8
@.str_233 = private constant { i64, i32, i32, [51 x i8] } { i64 -1, i32 1, i32 50, [51 x i8] c"  -V, --version          Print version information\00" }, align 8
@.str_234 = private constant { i64, i32, i32, [49 x i8] } { i64 -1, i32 1, i32 48, [49 x i8] c"  -h, --help             Print this help message\00" }, align 8
@.str_235 = private constant { i64, i32, i32, [46 x i8] } { i64 -1, i32 1, i32 45, [46 x i8] c"No [dependencies] declared in brainstorm.toml\00" }, align 8
@.str_236 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"error: failed to resolve dependencies\00" }, align 8
@.str_237 = private constant { i64, i32, i32, [53 x i8] } { i64 -1, i32 1, i32 52, [53 x i8] c"error: --frozen requires an existing brainstorm.lock\00" }, align 8
@.str_238 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"error: dependency `\00" }, align 8
@.str_239 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"` missing from brainstorm.lock\00" }, align 8
@.str_240 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c"` SHA-256 mismatch (lock=\00" }, align 8
@.str_241 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c", actual=\00" }, align 8
@.str_242 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Verified \00" }, align 8
@.str_243 = private constant { i64, i32, i32, [48 x i8] } { i64 -1, i32 1, i32 47, [48 x i8] c" frozen dependencies against brainstorm.lock OK\00" }, align 8
@.str_244 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"# Auto-generated by brainstorm deps\00" }, align 8
@.str_245 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"local\00" }, align 8
@.str_246 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"rev-parse\00" }, align 8
@.str_247 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"bspkg\00" }, align 8
@.str_248 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c" = \22\00" }, align 8
@.str_249 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"\22 | rev=\00" }, align 8
@.str_250 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" | sha256=\00" }, align 8
@.str_251 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"  \00" }, align 8
@.str_252 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c" -> \00" }, align 8
@.str_253 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c", sha256=\00" }, align 8
@.str_254 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"...)\00" }, align 8
@.str_255 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Resolved \00" }, align 8
@.str_256 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" dependencies -> brainstorm.lock\00" }, align 8
@.str_257 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"Upgrading brainstorm \00" }, align 8
@.str_258 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" to the latest GitHub release...\00" }, align 8
@.str_259 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"powershell\00" }, align 8
@.str_260 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"-NoProfile\00" }, align 8
@.str_261 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"-ExecutionPolicy\00" }, align 8
@.str_262 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"Bypass\00" }, align 8
@.str_263 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"-Command\00" }, align 8
@.str_264 = private constant { i64, i32, i32, [89 x i8] } { i64 -1, i32 1, i32 88, [89 x i8] c"irm https://raw.githubusercontent.com/James-Danforth/brainstorm/master/install.ps1 | iex\00" }, align 8
@.str_265 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"sh\00" }, align 8
@.str_266 = private constant { i64, i32, i32, [94 x i8] } { i64 -1, i32 1, i32 93, [94 x i8] c"curl -fsSL https://raw.githubusercontent.com/James-Danforth/brainstorm/master/install.sh | sh\00" }, align 8
@.str_267 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"error: upgrade failed: \00" }, align 8
@.str_268 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"--\00" }, align 8
@.str_269 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--project\00" }, align 8
@.str_270 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"--out\00" }, align 8
@.str_271 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--file\00" }, align 8
@.str_272 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--code\00" }, align 8
@.str_273 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--json\00" }, align 8
@.str_274 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--release\00" }, align 8
@.str_275 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"--lib\00" }, align 8
@.str_276 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"--apply\00" }, align 8
@.str_277 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--strict\00" }, align 8
@.str_278 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"--run\00" }, align 8
@.str_279 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"--check\00" }, align 8
@.str_280 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--dry-run\00" }, align 8
@.str_281 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--frozen\00" }, align 8
@.str_282 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--update\00" }, align 8
@.str_283 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"--no-cache\00" }, align 8
@.str_284 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--verbose\00" }, align 8
@.str_285 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--version\00" }, align 8
@.str_286 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-V\00" }, align 8
@.str_287 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-v\00" }, align 8
@.str_288 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c" (self-hosted)\00" }, align 8
@.str_289 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--help\00" }, align 8
@.str_290 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-h\00" }, align 8
@.str_291 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"map\00" }, align 8
@.str_292 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"help\00" }, align 8
@.str_293 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"deps\00" }, align 8
@.str_294 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"upgrade\00" }, align 8
@.str_295 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"init\00" }, align 8
@.str_296 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"my-app\00" }, align 8
@.str_297 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"info\00" }, align 8
@.str_298 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"pkg=\00" }, align 8
@.str_299 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" entry=\00" }, align 8
@.str_300 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" cli=\00" }, align 8
@.str_301 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"lex\00" }, align 8
@.str_302 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"boundaries/main.bs\00" }, align 8
@.str_303 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c": \00" }, align 8
@.str_304 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" tokens\00" }, align 8
@.str_305 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22created\22:\00" }, align 8
@.str_306 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Applied map: \00" }, align 8
@.str_307 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" file(s) created\00" }, align 8
@.str_308 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"{\22ok\22:true,\22map\22:\22\00" }, align 8
@.str_309 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"brief\00" }, align 8
@.str_310 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"\22,\22diagnostics\22:\00" }, align 8
@.str_311 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"=== MAP ===\00" }, align 8
@.str_312 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"=== DIAGNOSTICS ===\00" }, align 8
@.str_313 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"show\00" }, align 8
@.str_314 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"{\22ok\22:true,\22show\22:\22\00" }, align 8
@.str_315 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"impact\00" }, align 8
@.str_316 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22impact\22:\22\00" }, align 8
@.str_317 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"=== put \00" }, align 8
@.str_318 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" ===\0A\00" }, align 8
@.str_319 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"=== rename \00" }, align 8
@.str_320 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"error: cannot remove `\00" }, align 8
@.str_321 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"` \E2\80\94 \00" }, align 8
@.str_322 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c" caller(s) still reference it\00" }, align 8
@.str_323 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"=== rm \00" }, align 8
@.str_324 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"apply\00" }, align 8
@.str_325 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"fmt\00" }, align 8
@.str_326 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c" file(s) need formatting\00" }, align 8
@.str_327 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"Formatted \00" }, align 8
@.str_328 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c" file(s)\00" }, align 8
@.str_329 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"check\00" }, align 8
@.str_330 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:false,\22errors\22:\00" }, align 8
@.str_331 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22checked\22:\00" }, align 8
@.str_332 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c",\22diagnostics\22:[]}\00" }, align 8
@.str_333 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"CHECK OK: \00" }, align 8
@.str_334 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c" modules (0 errors)\00" }, align 8
@.str_335 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"search\00" }, align 8
@.str_336 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c".brainstorm/index.bsc\00" }, align 8
@.str_337 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"{\22ok\22:true,\22hits\22:\00" }, align 8
@.str_338 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c",\22index_bytes\22:\00" }, align 8
@.str_339 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c",\22bytes_decompressed\22:0,\22results\22:\22\00" }, align 8
@.str_340 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"SEARCH \22\00" }, align 8
@.str_341 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"\22: \00" }, align 8
@.str_342 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c" hit(s) (0B source decompressed, index=\00" }, align 8
@.str_343 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"B)\00" }, align 8
@.str_344 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"pack\00" }, align 8
@.str_345 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c".bspkg\00" }, align 8
@.str_346 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"Packed \00" }, align 8
@.str_347 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" files -> \00" }, align 8
@.str_348 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"B -> \00" }, align 8
@.str_349 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"B, \00" }, align 8
@.str_350 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"%)\00" }, align 8
@.str_351 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"unpack\00" }, align 8
@.str_352 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Unpacked \00" }, align 8
@.str_353 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c" files from \00" }, align 8
@.str_354 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"embed\00" }, align 8
@.str_355 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"core/embedded_asset.bs\00" }, align 8
@.str_356 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"asset\00" }, align 8
@.str_357 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"error: could not read asset `\00" }, align 8
@.str_358 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Embedded \00" }, align 8
@.str_359 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"B) -> \00" }, align 8
@.str_360 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" (fn \00" }, align 8
@.str_361 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"_bytes() -> Bytes)\00" }, align 8
@.str_362 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"test\00" }, align 8
@.str_363 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"build\00" }, align 8
@.str_364 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"self_ir\00" }, align 8
@.str_365 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"run\00" }, align 8
@.str_366 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c"error: unknown command `\00" }, align 8
@.str_367 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c"`. Run `brainstorm --help`.\00" }, align 8

define ptr @bs_fn_boundaries_main_bs_join_path(ptr %arg_root, ptr %arg_rel) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  %r8 = alloca ptr
  %r12 = alloca i64
  %r20 = alloca i1
  %r28 = alloca i64
  %r40 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_rel, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call ptr @bs_str_replace(ptr %r3, ptr @.str_1, ptr @.str_2)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = call ptr @bs_str_replace(ptr %r6, ptr @.str_1, ptr @.str_2)
  store ptr %r7, ptr %r8
  %r9 = load ptr, ptr %r8
  %r10 = call i8 @bs_str_starts_with(ptr %r9, ptr @.str_3)
  %r11 = icmp ne i8 %r10, 0
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_1, label %if_e_2
if_t_1:
  %r13 = load ptr, ptr %r8
  %r14 = load ptr, ptr %r8
  %r15 = getelementptr inbounds i8, ptr %r14, i64 12
  %r16 = load i32, ptr %r15
  %r17 = zext i32 %r16 to i64
  %r18 = call ptr @bs_str_slice(ptr %r13, i64 2, i64 %r17)
  store ptr %r18, ptr %r8
  store i64 0, ptr %r12
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r19 = load i64, ptr %r12
  %r21 = load ptr, ptr %r5
  %r22 = call i8 @bs_str_eq(ptr %r21, ptr @.str_4)
  %r23 = icmp ne i8 %r22, 0
  store i1 %r23, ptr %r20
  br i1 %r23, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r24 = load ptr, ptr %r5
  %r25 = call i8 @bs_str_eq(ptr %r24, ptr @.str_5)
  %r26 = icmp ne i8 %r25, 0
  store i1 %r26, ptr %r20
  br label %sc_end_5
sc_end_5:
  %r27 = load i1, ptr %r20
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_6, label %if_e_7
if_t_6:
  %r29 = load ptr, ptr %r8
  %r30 = call ptr @bs_str_concat(ptr @.str_3, ptr %r29)
  %r31 = load ptr, ptr %r8
  %r32 = icmp ne ptr %r31, %r30
  br i1 %r32, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r31)
  br label %arc_s_10
arc_s_10:
  %r33 = load ptr, ptr %r5
  %r34 = icmp ne ptr %r33, %r30
  br i1 %r34, label %arc_d_11, label %arc_s_12
arc_d_11:
  call void @bs_dec_rc(ptr %r33)
  br label %arc_s_12
arc_s_12:
  ret ptr %r30
if_e_7:
  br label %if_x_8
if_x_8:
  %r35 = load i64, ptr %r28
  %r36 = inttoptr i64 %r35 to ptr
  %r37 = load ptr, ptr %r5
  %r38 = call i8 @bs_str_ends_with(ptr %r37, ptr @.str_2)
  %r39 = icmp ne i8 %r38, 0
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_13, label %if_e_14
if_t_13:
  %r41 = load ptr, ptr %r5
  %r42 = load ptr, ptr %r8
  %r43 = call ptr @bs_str_concat(ptr %r41, ptr %r42)
  %r44 = load ptr, ptr %r8
  %r45 = icmp ne ptr %r44, %r43
  br i1 %r45, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r44)
  br label %arc_s_17
arc_s_17:
  %r46 = load ptr, ptr %r5
  %r47 = icmp ne ptr %r46, %r43
  br i1 %r47, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r46)
  br label %arc_s_19
arc_s_19:
  ret ptr %r43
if_e_14:
  br label %if_x_15
if_x_15:
  %r48 = load i64, ptr %r40
  %r49 = inttoptr i64 %r48 to ptr
  %r50 = load ptr, ptr %r5
  %r51 = call ptr @bs_str_concat(ptr %r50, ptr @.str_2)
  %r52 = load ptr, ptr %r8
  %r53 = call ptr @bs_str_concat(ptr %r51, ptr %r52)
  %r54 = load ptr, ptr %r8
  %r55 = icmp ne ptr %r54, %r53
  br i1 %r55, label %arc_d_20, label %arc_s_21
arc_d_20:
  call void @bs_dec_rc(ptr %r54)
  br label %arc_s_21
arc_s_21:
  %r56 = load ptr, ptr %r5
  %r57 = icmp ne ptr %r56, %r53
  br i1 %r57, label %arc_d_22, label %arc_s_23
arc_d_22:
  call void @bs_dec_rc(ptr %r56)
  br label %arc_s_23
arc_s_23:
  ret ptr %r53
}

define ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %arg_root, ptr %arg_subdir) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca i64
  %r12 = alloca i64
  %r25 = alloca ptr
  %r31 = alloca ptr
  %r37 = alloca ptr
  %r44 = alloca i64
  %r45 = alloca ptr
  %r51 = alloca i1
  %r52 = alloca i1
  %r53 = alloca i1
  %r54 = alloca i1
  %r55 = alloca i1
  %r56 = alloca i1
  %r84 = alloca i64
  %r89 = alloca i64
  %r99 = alloca ptr
  %r103 = alloca ptr
  %r107 = alloca i64
  %r111 = alloca ptr
  %r118 = alloca i64
  %r119 = alloca ptr
  %r134 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_subdir, ptr %r2
  %r3 = call ptr @bs_list_alloc(i64 0)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r2
  %r6 = call i8 @bs_str_eq(ptr %r5, ptr @.str_4)
  %r7 = icmp ne i8 %r6, 0
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  %r9 = load ptr, ptr %r1
  %r10 = call i8 @bs_str_eq(ptr %r9, ptr @.str_4)
  %r11 = icmp ne i8 %r10, 0
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_4, label %if_e_5
if_t_4:
  %r13 = ptrtoint ptr @.str_5 to i64
  store i64 %r13, ptr %r12
  br label %if_x_6
if_e_5:
  %r14 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r14)
  %r15 = ptrtoint ptr %r14 to i64
  store i64 %r15, ptr %r12
  br label %if_x_6
if_x_6:
  %r16 = load i64, ptr %r12
  %r17 = inttoptr i64 %r16 to ptr
  call void @bs_inc_rc(ptr %r17)
  %r18 = ptrtoint ptr %r17 to i64
  store i64 %r18, ptr %r8
  br label %if_x_3
if_e_2:
  %r19 = load ptr, ptr %r1
  %r20 = load ptr, ptr %r2
  %r21 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r19, ptr %r20)
  %r22 = ptrtoint ptr %r21 to i64
  store i64 %r22, ptr %r8
  br label %if_x_3
if_x_3:
  %r23 = load i64, ptr %r8
  %r24 = inttoptr i64 %r23 to ptr
  store ptr %r24, ptr %r25
  call void @bs_inc_rc(ptr %r24)
  %r26 = load ptr, ptr %r25
  %r27 = call ptr @bs_fs_list_dir(ptr %r26)
  %r28 = getelementptr inbounds i8, ptr %r27, i64 16
  %r29 = load i64, ptr %r28
  %r30 = icmp eq i64 %r29, 0
  br i1 %r30, label %coal_fb_7, label %coal_ok_8
coal_fb_7:
  %r32 = call ptr @bs_list_alloc(i64 0)
  store ptr %r32, ptr %r31
  br label %coal_end_9
coal_ok_8:
  %r33 = getelementptr inbounds i8, ptr %r27, i64 24
  %r34 = load i64, ptr %r33
  %r35 = inttoptr i64 %r34 to ptr
  store ptr %r35, ptr %r31
  br label %coal_end_9
coal_end_9:
  %r36 = load ptr, ptr %r31
  store ptr %r36, ptr %r37
  call void @bs_inc_rc(ptr %r36)
  %r38 = load ptr, ptr %r37
  %r39 = getelementptr inbounds i8, ptr %r38, i64 12
  %r40 = load i32, ptr %r39
  %r41 = zext i32 %r40 to i64
  %r42 = getelementptr inbounds i8, ptr %r38, i64 24
  %r43 = load ptr, ptr %r42
  store i64 0, ptr %r44
  br label %f_c_10
f_c_10:
  %r46 = load i64, ptr %r44
  %r47 = icmp slt i64 %r46, %r41
  br i1 %r47, label %f_b_11, label %f_e_13
f_b_11:
  %r48 = getelementptr inbounds i64, ptr %r43, i64 %r46
  %r49 = load i64, ptr %r48
  %r50 = inttoptr i64 %r49 to ptr
  store ptr %r50, ptr %r45
  %r57 = load ptr, ptr %r45
  %r58 = call i8 @bs_str_eq(ptr %r57, ptr @.str_6)
  %r59 = icmp ne i8 %r58, 0
  store i1 %r59, ptr %r56
  br i1 %r59, label %sc_end_15, label %sc_rhs_14
sc_rhs_14:
  %r60 = load ptr, ptr %r45
  %r61 = call i8 @bs_str_eq(ptr %r60, ptr @.str_7)
  %r62 = icmp ne i8 %r61, 0
  store i1 %r62, ptr %r56
  br label %sc_end_15
sc_end_15:
  %r63 = load i1, ptr %r56
  store i1 %r63, ptr %r55
  br i1 %r63, label %sc_end_17, label %sc_rhs_16
sc_rhs_16:
  %r64 = load ptr, ptr %r45
  %r65 = call i8 @bs_str_eq(ptr %r64, ptr @.str_8)
  %r66 = icmp ne i8 %r65, 0
  store i1 %r66, ptr %r55
  br label %sc_end_17
sc_end_17:
  %r67 = load i1, ptr %r55
  store i1 %r67, ptr %r54
  br i1 %r67, label %sc_end_19, label %sc_rhs_18
sc_rhs_18:
  %r68 = load ptr, ptr %r45
  %r69 = call i8 @bs_str_eq(ptr %r68, ptr @.str_9)
  %r70 = icmp ne i8 %r69, 0
  store i1 %r70, ptr %r54
  br label %sc_end_19
sc_end_19:
  %r71 = load i1, ptr %r54
  store i1 %r71, ptr %r53
  br i1 %r71, label %sc_end_21, label %sc_rhs_20
sc_rhs_20:
  %r72 = load ptr, ptr %r45
  %r73 = call i8 @bs_str_eq(ptr %r72, ptr @.str_10)
  %r74 = icmp ne i8 %r73, 0
  store i1 %r74, ptr %r53
  br label %sc_end_21
sc_end_21:
  %r75 = load i1, ptr %r53
  store i1 %r75, ptr %r52
  br i1 %r75, label %sc_end_23, label %sc_rhs_22
sc_rhs_22:
  %r76 = load ptr, ptr %r45
  %r77 = call i8 @bs_str_eq(ptr %r76, ptr @.str_11)
  %r78 = icmp ne i8 %r77, 0
  store i1 %r78, ptr %r52
  br label %sc_end_23
sc_end_23:
  %r79 = load i1, ptr %r52
  store i1 %r79, ptr %r51
  br i1 %r79, label %sc_end_25, label %sc_rhs_24
sc_rhs_24:
  %r80 = load ptr, ptr %r45
  %r81 = call i8 @bs_str_eq(ptr %r80, ptr @.str_12)
  %r82 = icmp ne i8 %r81, 0
  store i1 %r82, ptr %r51
  br label %sc_end_25
sc_end_25:
  %r83 = load i1, ptr %r51
  store i64 0, ptr %r84
  br i1 %r83, label %if_t_26, label %if_e_27
if_t_26:
  br label %f_s_12
if_e_27:
  br label %if_x_28
if_x_28:
  %r85 = load i64, ptr %r84
  %r86 = load ptr, ptr %r2
  %r87 = call i8 @bs_str_eq(ptr %r86, ptr @.str_4)
  %r88 = icmp ne i8 %r87, 0
  store i64 0, ptr %r89
  br i1 %r88, label %if_t_29, label %if_e_30
if_t_29:
  %r90 = load ptr, ptr %r45
  call void @bs_inc_rc(ptr %r90)
  %r91 = ptrtoint ptr %r90 to i64
  store i64 %r91, ptr %r89
  br label %if_x_31
if_e_30:
  %r92 = load ptr, ptr %r2
  %r93 = call ptr @bs_str_concat(ptr %r92, ptr @.str_2)
  %r94 = load ptr, ptr %r45
  %r95 = call ptr @bs_str_concat(ptr %r93, ptr %r94)
  %r96 = ptrtoint ptr %r95 to i64
  store i64 %r96, ptr %r89
  br label %if_x_31
if_x_31:
  %r97 = load i64, ptr %r89
  %r98 = inttoptr i64 %r97 to ptr
  store ptr %r98, ptr %r99
  call void @bs_inc_rc(ptr %r98)
  %r100 = load ptr, ptr %r1
  %r101 = load ptr, ptr %r99
  %r102 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r100, ptr %r101)
  store ptr %r102, ptr %r103
  %r104 = load ptr, ptr %r103
  %r105 = call i8 @bs_fs_is_dir(ptr %r104)
  %r106 = icmp ne i8 %r105, 0
  store i64 0, ptr %r107
  br i1 %r106, label %if_t_32, label %if_e_33
if_t_32:
  %r108 = load ptr, ptr %r1
  %r109 = load ptr, ptr %r99
  %r110 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r108, ptr %r109)
  store ptr %r110, ptr %r111
  %r112 = load ptr, ptr %r111
  %r113 = getelementptr inbounds i8, ptr %r112, i64 12
  %r114 = load i32, ptr %r113
  %r115 = zext i32 %r114 to i64
  %r116 = getelementptr inbounds i8, ptr %r112, i64 24
  %r117 = load ptr, ptr %r116
  store i64 0, ptr %r118
  br label %f_c_35
f_c_35:
  %r120 = load i64, ptr %r118
  %r121 = icmp slt i64 %r120, %r115
  br i1 %r121, label %f_b_36, label %f_e_38
f_b_36:
  %r122 = getelementptr inbounds i64, ptr %r117, i64 %r120
  %r123 = load i64, ptr %r122
  %r124 = inttoptr i64 %r123 to ptr
  store ptr %r124, ptr %r119
  %r125 = load ptr, ptr %r4
  %r126 = load ptr, ptr %r119
  call void @bs_inc_rc(ptr %r126)
  %r127 = ptrtoint ptr %r126 to i64
  %r128 = call ptr @bs_list_push(ptr %r125, i64 %r127)
  store ptr %r128, ptr %r4
  br label %f_s_37
f_s_37:
  %r129 = add i64 %r120, 1
  store i64 %r129, ptr %r118
  br label %f_c_35
f_e_38:
  %r130 = load ptr, ptr %r111
  call void @bs_dec_rc(ptr %r130)
  store i64 0, ptr %r107
  br label %if_x_34
if_e_33:
  %r131 = load ptr, ptr %r45
  %r132 = call i8 @bs_str_ends_with(ptr %r131, ptr @.str_13)
  %r133 = icmp ne i8 %r132, 0
  store i64 0, ptr %r134
  br i1 %r133, label %if_t_39, label %if_e_40
if_t_39:
  %r135 = load ptr, ptr %r4
  %r136 = load ptr, ptr %r99
  call void @bs_inc_rc(ptr %r136)
  %r137 = ptrtoint ptr %r136 to i64
  %r138 = call ptr @bs_list_push(ptr %r135, i64 %r137)
  store ptr %r138, ptr %r4
  store i64 0, ptr %r134
  br label %if_x_41
if_e_40:
  br label %if_x_41
if_x_41:
  %r139 = load i64, ptr %r134
  store i64 %r139, ptr %r107
  br label %if_x_34
if_x_34:
  %r140 = load i64, ptr %r107
  %r141 = load ptr, ptr %r103
  call void @bs_dec_rc(ptr %r141)
  %r142 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r142)
  br label %f_s_12
f_s_12:
  %r143 = add i64 %r46, 1
  store i64 %r143, ptr %r44
  br label %f_c_10
f_e_13:
  %r144 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r144)
  %r145 = load ptr, ptr %r37
  %r146 = icmp ne ptr %r145, %r144
  br i1 %r146, label %arc_d_42, label %arc_s_43
arc_d_42:
  call void @bs_dec_rc(ptr %r145)
  br label %arc_s_43
arc_s_43:
  %r147 = load ptr, ptr %r25
  %r148 = icmp ne ptr %r147, %r144
  br i1 %r148, label %arc_d_44, label %arc_s_45
arc_d_44:
  call void @bs_dec_rc(ptr %r147)
  br label %arc_s_45
arc_s_45:
  %r149 = load ptr, ptr %r4
  %r150 = icmp ne ptr %r149, %r144
  br i1 %r150, label %arc_d_46, label %arc_s_47
arc_d_46:
  call void @bs_dec_rc(ptr %r149)
  br label %arc_s_47
arc_s_47:
  ret ptr %r144
}

define internal ptr @bs_fn_boundaries_main_bs_find_clang_cmd() {
entry:
  %r1 = alloca ptr
  %r5 = alloca i64
  store ptr @.str_14, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i8 @bs_fs_exists(ptr %r2)
  %r4 = icmp ne i8 %r3, 0
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  %r6 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r6)
  ret ptr %r6
if_e_2:
  br label %if_x_3
if_x_3:
  %r7 = load i64, ptr %r5
  %r8 = inttoptr i64 %r7 to ptr
  ret ptr @.str_15
}

define internal ptr @bs_fn_boundaries_main_bs_find_lld_cmd() {
entry:
  %r1 = alloca ptr
  %r5 = alloca i64
  store ptr @.str_16, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i8 @bs_fs_exists(ptr %r2)
  %r4 = icmp ne i8 %r3, 0
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  %r6 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r6)
  ret ptr %r6
if_e_2:
  br label %if_x_3
if_x_3:
  %r7 = load i64, ptr %r5
  %r8 = inttoptr i64 %r7 to ptr
  ret ptr @.str_17
}

define internal ptr @bs_fn_boundaries_main_bs_find_rt_c(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca i64
  %r18 = alloca ptr
  %r23 = alloca ptr
  %r28 = alloca i64
  %r31 = alloca ptr
  %r35 = alloca i64
  %r54 = alloca ptr
  %r59 = alloca ptr
  %r64 = alloca i64
  %r67 = alloca ptr
  %r71 = alloca i64
  %r92 = alloca ptr
  %r97 = alloca ptr
  %r102 = alloca i64
  %r105 = alloca ptr
  %r109 = alloca i64
  store ptr %arg_root, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2, ptr @.str_18)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = call i8 @bs_fs_exists(ptr %r5)
  %r7 = icmp ne i8 %r6, 0
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  %r9 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r9)
  %r10 = load ptr, ptr %r4
  %r11 = icmp ne ptr %r10, %r9
  br i1 %r11, label %arc_d_4, label %arc_s_5
arc_d_4:
  call void @bs_dec_rc(ptr %r10)
  br label %arc_s_5
arc_s_5:
  ret ptr %r9
if_e_2:
  br label %if_x_3
if_x_3:
  %r12 = load i64, ptr %r8
  %r13 = inttoptr i64 %r12 to ptr
  %r14 = call ptr @bs_env_get(ptr @.str_19)
  %r15 = getelementptr inbounds i8, ptr %r14, i64 16
  %r16 = load i64, ptr %r15
  %r17 = icmp eq i64 %r16, 0
  br i1 %r17, label %coal_fb_6, label %coal_ok_7
coal_fb_6:
  store ptr @.str_4, ptr %r18
  br label %coal_end_8
coal_ok_7:
  %r19 = getelementptr inbounds i8, ptr %r14, i64 24
  %r20 = load i64, ptr %r19
  %r21 = inttoptr i64 %r20 to ptr
  store ptr %r21, ptr %r18
  br label %coal_end_8
coal_end_8:
  %r22 = load ptr, ptr %r18
  store ptr %r22, ptr %r23
  call void @bs_inc_rc(ptr %r22)
  %r24 = load ptr, ptr %r23
  %r25 = call i8 @bs_str_eq(ptr %r24, ptr @.str_4)
  %r26 = icmp ne i8 %r25, 0
  %r27 = xor i1 %r26, true
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_9, label %if_e_10
if_t_9:
  %r29 = load ptr, ptr %r23
  %r30 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r29, ptr @.str_20)
  store ptr %r30, ptr %r31
  %r32 = load ptr, ptr %r31
  %r33 = call i8 @bs_fs_exists(ptr %r32)
  %r34 = icmp ne i8 %r33, 0
  store i64 0, ptr %r35
  br i1 %r34, label %if_t_12, label %if_e_13
if_t_12:
  %r36 = load ptr, ptr %r31
  call void @bs_inc_rc(ptr %r36)
  %r37 = load ptr, ptr %r31
  %r38 = icmp ne ptr %r37, %r36
  br i1 %r38, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r37)
  br label %arc_s_16
arc_s_16:
  %r39 = load ptr, ptr %r23
  %r40 = icmp ne ptr %r39, %r36
  br i1 %r40, label %arc_d_17, label %arc_s_18
arc_d_17:
  call void @bs_dec_rc(ptr %r39)
  br label %arc_s_18
arc_s_18:
  %r41 = load ptr, ptr %r4
  %r42 = icmp ne ptr %r41, %r36
  br i1 %r42, label %arc_d_19, label %arc_s_20
arc_d_19:
  call void @bs_dec_rc(ptr %r41)
  br label %arc_s_20
arc_s_20:
  ret ptr %r36
if_e_13:
  br label %if_x_14
if_x_14:
  %r43 = load i64, ptr %r35
  %r44 = inttoptr i64 %r43 to ptr
  call void @bs_inc_rc(ptr %r44)
  %r45 = load ptr, ptr %r31
  %r46 = icmp ne ptr %r45, %r44
  br i1 %r46, label %arc_d_21, label %arc_s_22
arc_d_21:
  call void @bs_dec_rc(ptr %r45)
  br label %arc_s_22
arc_s_22:
  %r47 = ptrtoint ptr %r44 to i64
  store i64 %r47, ptr %r28
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r48 = load i64, ptr %r28
  %r49 = inttoptr i64 %r48 to ptr
  %r50 = call ptr @bs_env_get(ptr @.str_21)
  %r51 = getelementptr inbounds i8, ptr %r50, i64 16
  %r52 = load i64, ptr %r51
  %r53 = icmp eq i64 %r52, 0
  br i1 %r53, label %coal_fb_23, label %coal_ok_24
coal_fb_23:
  store ptr @.str_4, ptr %r54
  br label %coal_end_25
coal_ok_24:
  %r55 = getelementptr inbounds i8, ptr %r50, i64 24
  %r56 = load i64, ptr %r55
  %r57 = inttoptr i64 %r56 to ptr
  store ptr %r57, ptr %r54
  br label %coal_end_25
coal_end_25:
  %r58 = load ptr, ptr %r54
  store ptr %r58, ptr %r59
  call void @bs_inc_rc(ptr %r58)
  %r60 = load ptr, ptr %r59
  %r61 = call i8 @bs_str_eq(ptr %r60, ptr @.str_4)
  %r62 = icmp ne i8 %r61, 0
  %r63 = xor i1 %r62, true
  store i64 0, ptr %r64
  br i1 %r63, label %if_t_26, label %if_e_27
if_t_26:
  %r65 = load ptr, ptr %r59
  %r66 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r65, ptr @.str_22)
  store ptr %r66, ptr %r67
  %r68 = load ptr, ptr %r67
  %r69 = call i8 @bs_fs_exists(ptr %r68)
  %r70 = icmp ne i8 %r69, 0
  store i64 0, ptr %r71
  br i1 %r70, label %if_t_29, label %if_e_30
if_t_29:
  %r72 = load ptr, ptr %r67
  call void @bs_inc_rc(ptr %r72)
  %r73 = load ptr, ptr %r67
  %r74 = icmp ne ptr %r73, %r72
  br i1 %r74, label %arc_d_32, label %arc_s_33
arc_d_32:
  call void @bs_dec_rc(ptr %r73)
  br label %arc_s_33
arc_s_33:
  %r75 = load ptr, ptr %r59
  %r76 = icmp ne ptr %r75, %r72
  br i1 %r76, label %arc_d_34, label %arc_s_35
arc_d_34:
  call void @bs_dec_rc(ptr %r75)
  br label %arc_s_35
arc_s_35:
  %r77 = load ptr, ptr %r23
  %r78 = icmp ne ptr %r77, %r72
  br i1 %r78, label %arc_d_36, label %arc_s_37
arc_d_36:
  call void @bs_dec_rc(ptr %r77)
  br label %arc_s_37
arc_s_37:
  %r79 = load ptr, ptr %r4
  %r80 = icmp ne ptr %r79, %r72
  br i1 %r80, label %arc_d_38, label %arc_s_39
arc_d_38:
  call void @bs_dec_rc(ptr %r79)
  br label %arc_s_39
arc_s_39:
  ret ptr %r72
if_e_30:
  br label %if_x_31
if_x_31:
  %r81 = load i64, ptr %r71
  %r82 = inttoptr i64 %r81 to ptr
  call void @bs_inc_rc(ptr %r82)
  %r83 = load ptr, ptr %r67
  %r84 = icmp ne ptr %r83, %r82
  br i1 %r84, label %arc_d_40, label %arc_s_41
arc_d_40:
  call void @bs_dec_rc(ptr %r83)
  br label %arc_s_41
arc_s_41:
  %r85 = ptrtoint ptr %r82 to i64
  store i64 %r85, ptr %r64
  br label %if_x_28
if_e_27:
  br label %if_x_28
if_x_28:
  %r86 = load i64, ptr %r64
  %r87 = inttoptr i64 %r86 to ptr
  %r88 = call ptr @bs_env_get(ptr @.str_23)
  %r89 = getelementptr inbounds i8, ptr %r88, i64 16
  %r90 = load i64, ptr %r89
  %r91 = icmp eq i64 %r90, 0
  br i1 %r91, label %coal_fb_42, label %coal_ok_43
coal_fb_42:
  store ptr @.str_4, ptr %r92
  br label %coal_end_44
coal_ok_43:
  %r93 = getelementptr inbounds i8, ptr %r88, i64 24
  %r94 = load i64, ptr %r93
  %r95 = inttoptr i64 %r94 to ptr
  store ptr %r95, ptr %r92
  br label %coal_end_44
coal_end_44:
  %r96 = load ptr, ptr %r92
  store ptr %r96, ptr %r97
  call void @bs_inc_rc(ptr %r96)
  %r98 = load ptr, ptr %r97
  %r99 = call i8 @bs_str_eq(ptr %r98, ptr @.str_4)
  %r100 = icmp ne i8 %r99, 0
  %r101 = xor i1 %r100, true
  store i64 0, ptr %r102
  br i1 %r101, label %if_t_45, label %if_e_46
if_t_45:
  %r103 = load ptr, ptr %r97
  %r104 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r103, ptr @.str_22)
  store ptr %r104, ptr %r105
  %r106 = load ptr, ptr %r105
  %r107 = call i8 @bs_fs_exists(ptr %r106)
  %r108 = icmp ne i8 %r107, 0
  store i64 0, ptr %r109
  br i1 %r108, label %if_t_48, label %if_e_49
if_t_48:
  %r110 = load ptr, ptr %r105
  call void @bs_inc_rc(ptr %r110)
  %r111 = load ptr, ptr %r105
  %r112 = icmp ne ptr %r111, %r110
  br i1 %r112, label %arc_d_51, label %arc_s_52
arc_d_51:
  call void @bs_dec_rc(ptr %r111)
  br label %arc_s_52
arc_s_52:
  %r113 = load ptr, ptr %r97
  %r114 = icmp ne ptr %r113, %r110
  br i1 %r114, label %arc_d_53, label %arc_s_54
arc_d_53:
  call void @bs_dec_rc(ptr %r113)
  br label %arc_s_54
arc_s_54:
  %r115 = load ptr, ptr %r59
  %r116 = icmp ne ptr %r115, %r110
  br i1 %r116, label %arc_d_55, label %arc_s_56
arc_d_55:
  call void @bs_dec_rc(ptr %r115)
  br label %arc_s_56
arc_s_56:
  %r117 = load ptr, ptr %r23
  %r118 = icmp ne ptr %r117, %r110
  br i1 %r118, label %arc_d_57, label %arc_s_58
arc_d_57:
  call void @bs_dec_rc(ptr %r117)
  br label %arc_s_58
arc_s_58:
  %r119 = load ptr, ptr %r4
  %r120 = icmp ne ptr %r119, %r110
  br i1 %r120, label %arc_d_59, label %arc_s_60
arc_d_59:
  call void @bs_dec_rc(ptr %r119)
  br label %arc_s_60
arc_s_60:
  ret ptr %r110
if_e_49:
  br label %if_x_50
if_x_50:
  %r121 = load i64, ptr %r109
  %r122 = inttoptr i64 %r121 to ptr
  call void @bs_inc_rc(ptr %r122)
  %r123 = load ptr, ptr %r105
  %r124 = icmp ne ptr %r123, %r122
  br i1 %r124, label %arc_d_61, label %arc_s_62
arc_d_61:
  call void @bs_dec_rc(ptr %r123)
  br label %arc_s_62
arc_s_62:
  %r125 = ptrtoint ptr %r122 to i64
  store i64 %r125, ptr %r102
  br label %if_x_47
if_e_46:
  br label %if_x_47
if_x_47:
  %r126 = load i64, ptr %r102
  %r127 = inttoptr i64 %r126 to ptr
  %r128 = load ptr, ptr %r97
  %r129 = icmp ne ptr %r128, @.str_24
  br i1 %r129, label %arc_d_63, label %arc_s_64
arc_d_63:
  call void @bs_dec_rc(ptr %r128)
  br label %arc_s_64
arc_s_64:
  %r130 = load ptr, ptr %r59
  %r131 = icmp ne ptr %r130, @.str_24
  br i1 %r131, label %arc_d_65, label %arc_s_66
arc_d_65:
  call void @bs_dec_rc(ptr %r130)
  br label %arc_s_66
arc_s_66:
  %r132 = load ptr, ptr %r23
  %r133 = icmp ne ptr %r132, @.str_24
  br i1 %r133, label %arc_d_67, label %arc_s_68
arc_d_67:
  call void @bs_dec_rc(ptr %r132)
  br label %arc_s_68
arc_s_68:
  %r134 = load ptr, ptr %r4
  %r135 = icmp ne ptr %r134, @.str_24
  br i1 %r135, label %arc_d_69, label %arc_s_70
arc_d_69:
  call void @bs_dec_rc(ptr %r134)
  br label %arc_s_70
arc_s_70:
  ret ptr @.str_24
}

define internal ptr @bs_fn_boundaries_main_bs_find_rt_bs_dir(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca i64
  %r18 = alloca ptr
  %r23 = alloca ptr
  %r28 = alloca i64
  %r31 = alloca ptr
  %r35 = alloca i64
  %r54 = alloca ptr
  %r59 = alloca ptr
  %r64 = alloca i64
  %r67 = alloca ptr
  %r71 = alloca i64
  %r92 = alloca ptr
  %r97 = alloca ptr
  %r102 = alloca i64
  %r105 = alloca ptr
  %r109 = alloca i64
  %r130 = alloca i64
  store ptr %arg_root, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2, ptr @.str_25)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = call i8 @bs_fs_is_dir(ptr %r5)
  %r7 = icmp ne i8 %r6, 0
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  %r9 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r9)
  %r10 = load ptr, ptr %r4
  %r11 = icmp ne ptr %r10, %r9
  br i1 %r11, label %arc_d_4, label %arc_s_5
arc_d_4:
  call void @bs_dec_rc(ptr %r10)
  br label %arc_s_5
arc_s_5:
  ret ptr %r9
if_e_2:
  br label %if_x_3
if_x_3:
  %r12 = load i64, ptr %r8
  %r13 = inttoptr i64 %r12 to ptr
  %r14 = call ptr @bs_env_get(ptr @.str_19)
  %r15 = getelementptr inbounds i8, ptr %r14, i64 16
  %r16 = load i64, ptr %r15
  %r17 = icmp eq i64 %r16, 0
  br i1 %r17, label %coal_fb_6, label %coal_ok_7
coal_fb_6:
  store ptr @.str_4, ptr %r18
  br label %coal_end_8
coal_ok_7:
  %r19 = getelementptr inbounds i8, ptr %r14, i64 24
  %r20 = load i64, ptr %r19
  %r21 = inttoptr i64 %r20 to ptr
  store ptr %r21, ptr %r18
  br label %coal_end_8
coal_end_8:
  %r22 = load ptr, ptr %r18
  store ptr %r22, ptr %r23
  call void @bs_inc_rc(ptr %r22)
  %r24 = load ptr, ptr %r23
  %r25 = call i8 @bs_str_eq(ptr %r24, ptr @.str_4)
  %r26 = icmp ne i8 %r25, 0
  %r27 = xor i1 %r26, true
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_9, label %if_e_10
if_t_9:
  %r29 = load ptr, ptr %r23
  %r30 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r29, ptr @.str_26)
  store ptr %r30, ptr %r31
  %r32 = load ptr, ptr %r31
  %r33 = call i8 @bs_fs_is_dir(ptr %r32)
  %r34 = icmp ne i8 %r33, 0
  store i64 0, ptr %r35
  br i1 %r34, label %if_t_12, label %if_e_13
if_t_12:
  %r36 = load ptr, ptr %r31
  call void @bs_inc_rc(ptr %r36)
  %r37 = load ptr, ptr %r31
  %r38 = icmp ne ptr %r37, %r36
  br i1 %r38, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r37)
  br label %arc_s_16
arc_s_16:
  %r39 = load ptr, ptr %r23
  %r40 = icmp ne ptr %r39, %r36
  br i1 %r40, label %arc_d_17, label %arc_s_18
arc_d_17:
  call void @bs_dec_rc(ptr %r39)
  br label %arc_s_18
arc_s_18:
  %r41 = load ptr, ptr %r4
  %r42 = icmp ne ptr %r41, %r36
  br i1 %r42, label %arc_d_19, label %arc_s_20
arc_d_19:
  call void @bs_dec_rc(ptr %r41)
  br label %arc_s_20
arc_s_20:
  ret ptr %r36
if_e_13:
  br label %if_x_14
if_x_14:
  %r43 = load i64, ptr %r35
  %r44 = inttoptr i64 %r43 to ptr
  call void @bs_inc_rc(ptr %r44)
  %r45 = load ptr, ptr %r31
  %r46 = icmp ne ptr %r45, %r44
  br i1 %r46, label %arc_d_21, label %arc_s_22
arc_d_21:
  call void @bs_dec_rc(ptr %r45)
  br label %arc_s_22
arc_s_22:
  %r47 = ptrtoint ptr %r44 to i64
  store i64 %r47, ptr %r28
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r48 = load i64, ptr %r28
  %r49 = inttoptr i64 %r48 to ptr
  %r50 = call ptr @bs_env_get(ptr @.str_21)
  %r51 = getelementptr inbounds i8, ptr %r50, i64 16
  %r52 = load i64, ptr %r51
  %r53 = icmp eq i64 %r52, 0
  br i1 %r53, label %coal_fb_23, label %coal_ok_24
coal_fb_23:
  store ptr @.str_4, ptr %r54
  br label %coal_end_25
coal_ok_24:
  %r55 = getelementptr inbounds i8, ptr %r50, i64 24
  %r56 = load i64, ptr %r55
  %r57 = inttoptr i64 %r56 to ptr
  store ptr %r57, ptr %r54
  br label %coal_end_25
coal_end_25:
  %r58 = load ptr, ptr %r54
  store ptr %r58, ptr %r59
  call void @bs_inc_rc(ptr %r58)
  %r60 = load ptr, ptr %r59
  %r61 = call i8 @bs_str_eq(ptr %r60, ptr @.str_4)
  %r62 = icmp ne i8 %r61, 0
  %r63 = xor i1 %r62, true
  store i64 0, ptr %r64
  br i1 %r63, label %if_t_26, label %if_e_27
if_t_26:
  %r65 = load ptr, ptr %r59
  %r66 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r65, ptr @.str_27)
  store ptr %r66, ptr %r67
  %r68 = load ptr, ptr %r67
  %r69 = call i8 @bs_fs_is_dir(ptr %r68)
  %r70 = icmp ne i8 %r69, 0
  store i64 0, ptr %r71
  br i1 %r70, label %if_t_29, label %if_e_30
if_t_29:
  %r72 = load ptr, ptr %r67
  call void @bs_inc_rc(ptr %r72)
  %r73 = load ptr, ptr %r67
  %r74 = icmp ne ptr %r73, %r72
  br i1 %r74, label %arc_d_32, label %arc_s_33
arc_d_32:
  call void @bs_dec_rc(ptr %r73)
  br label %arc_s_33
arc_s_33:
  %r75 = load ptr, ptr %r59
  %r76 = icmp ne ptr %r75, %r72
  br i1 %r76, label %arc_d_34, label %arc_s_35
arc_d_34:
  call void @bs_dec_rc(ptr %r75)
  br label %arc_s_35
arc_s_35:
  %r77 = load ptr, ptr %r23
  %r78 = icmp ne ptr %r77, %r72
  br i1 %r78, label %arc_d_36, label %arc_s_37
arc_d_36:
  call void @bs_dec_rc(ptr %r77)
  br label %arc_s_37
arc_s_37:
  %r79 = load ptr, ptr %r4
  %r80 = icmp ne ptr %r79, %r72
  br i1 %r80, label %arc_d_38, label %arc_s_39
arc_d_38:
  call void @bs_dec_rc(ptr %r79)
  br label %arc_s_39
arc_s_39:
  ret ptr %r72
if_e_30:
  br label %if_x_31
if_x_31:
  %r81 = load i64, ptr %r71
  %r82 = inttoptr i64 %r81 to ptr
  call void @bs_inc_rc(ptr %r82)
  %r83 = load ptr, ptr %r67
  %r84 = icmp ne ptr %r83, %r82
  br i1 %r84, label %arc_d_40, label %arc_s_41
arc_d_40:
  call void @bs_dec_rc(ptr %r83)
  br label %arc_s_41
arc_s_41:
  %r85 = ptrtoint ptr %r82 to i64
  store i64 %r85, ptr %r64
  br label %if_x_28
if_e_27:
  br label %if_x_28
if_x_28:
  %r86 = load i64, ptr %r64
  %r87 = inttoptr i64 %r86 to ptr
  %r88 = call ptr @bs_env_get(ptr @.str_23)
  %r89 = getelementptr inbounds i8, ptr %r88, i64 16
  %r90 = load i64, ptr %r89
  %r91 = icmp eq i64 %r90, 0
  br i1 %r91, label %coal_fb_42, label %coal_ok_43
coal_fb_42:
  store ptr @.str_4, ptr %r92
  br label %coal_end_44
coal_ok_43:
  %r93 = getelementptr inbounds i8, ptr %r88, i64 24
  %r94 = load i64, ptr %r93
  %r95 = inttoptr i64 %r94 to ptr
  store ptr %r95, ptr %r92
  br label %coal_end_44
coal_end_44:
  %r96 = load ptr, ptr %r92
  store ptr %r96, ptr %r97
  call void @bs_inc_rc(ptr %r96)
  %r98 = load ptr, ptr %r97
  %r99 = call i8 @bs_str_eq(ptr %r98, ptr @.str_4)
  %r100 = icmp ne i8 %r99, 0
  %r101 = xor i1 %r100, true
  store i64 0, ptr %r102
  br i1 %r101, label %if_t_45, label %if_e_46
if_t_45:
  %r103 = load ptr, ptr %r97
  %r104 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r103, ptr @.str_27)
  store ptr %r104, ptr %r105
  %r106 = load ptr, ptr %r105
  %r107 = call i8 @bs_fs_is_dir(ptr %r106)
  %r108 = icmp ne i8 %r107, 0
  store i64 0, ptr %r109
  br i1 %r108, label %if_t_48, label %if_e_49
if_t_48:
  %r110 = load ptr, ptr %r105
  call void @bs_inc_rc(ptr %r110)
  %r111 = load ptr, ptr %r105
  %r112 = icmp ne ptr %r111, %r110
  br i1 %r112, label %arc_d_51, label %arc_s_52
arc_d_51:
  call void @bs_dec_rc(ptr %r111)
  br label %arc_s_52
arc_s_52:
  %r113 = load ptr, ptr %r97
  %r114 = icmp ne ptr %r113, %r110
  br i1 %r114, label %arc_d_53, label %arc_s_54
arc_d_53:
  call void @bs_dec_rc(ptr %r113)
  br label %arc_s_54
arc_s_54:
  %r115 = load ptr, ptr %r59
  %r116 = icmp ne ptr %r115, %r110
  br i1 %r116, label %arc_d_55, label %arc_s_56
arc_d_55:
  call void @bs_dec_rc(ptr %r115)
  br label %arc_s_56
arc_s_56:
  %r117 = load ptr, ptr %r23
  %r118 = icmp ne ptr %r117, %r110
  br i1 %r118, label %arc_d_57, label %arc_s_58
arc_d_57:
  call void @bs_dec_rc(ptr %r117)
  br label %arc_s_58
arc_s_58:
  %r119 = load ptr, ptr %r4
  %r120 = icmp ne ptr %r119, %r110
  br i1 %r120, label %arc_d_59, label %arc_s_60
arc_d_59:
  call void @bs_dec_rc(ptr %r119)
  br label %arc_s_60
arc_s_60:
  ret ptr %r110
if_e_49:
  br label %if_x_50
if_x_50:
  %r121 = load i64, ptr %r109
  %r122 = inttoptr i64 %r121 to ptr
  call void @bs_inc_rc(ptr %r122)
  %r123 = load ptr, ptr %r105
  %r124 = icmp ne ptr %r123, %r122
  br i1 %r124, label %arc_d_61, label %arc_s_62
arc_d_61:
  call void @bs_dec_rc(ptr %r123)
  br label %arc_s_62
arc_s_62:
  %r125 = ptrtoint ptr %r122 to i64
  store i64 %r125, ptr %r102
  br label %if_x_47
if_e_46:
  br label %if_x_47
if_x_47:
  %r126 = load i64, ptr %r102
  %r127 = inttoptr i64 %r126 to ptr
  %r128 = call i8 @bs_fs_is_dir(ptr @.str_28)
  %r129 = icmp ne i8 %r128, 0
  store i64 0, ptr %r130
  br i1 %r129, label %if_t_63, label %if_e_64
if_t_63:
  %r131 = load ptr, ptr %r97
  %r132 = icmp ne ptr %r131, @.str_28
  br i1 %r132, label %arc_d_66, label %arc_s_67
arc_d_66:
  call void @bs_dec_rc(ptr %r131)
  br label %arc_s_67
arc_s_67:
  %r133 = load ptr, ptr %r59
  %r134 = icmp ne ptr %r133, @.str_28
  br i1 %r134, label %arc_d_68, label %arc_s_69
arc_d_68:
  call void @bs_dec_rc(ptr %r133)
  br label %arc_s_69
arc_s_69:
  %r135 = load ptr, ptr %r23
  %r136 = icmp ne ptr %r135, @.str_28
  br i1 %r136, label %arc_d_70, label %arc_s_71
arc_d_70:
  call void @bs_dec_rc(ptr %r135)
  br label %arc_s_71
arc_s_71:
  %r137 = load ptr, ptr %r4
  %r138 = icmp ne ptr %r137, @.str_28
  br i1 %r138, label %arc_d_72, label %arc_s_73
arc_d_72:
  call void @bs_dec_rc(ptr %r137)
  br label %arc_s_73
arc_s_73:
  ret ptr @.str_28
if_e_64:
  br label %if_x_65
if_x_65:
  %r139 = load i64, ptr %r130
  %r140 = inttoptr i64 %r139 to ptr
  %r141 = load ptr, ptr %r97
  %r142 = icmp ne ptr %r141, @.str_4
  br i1 %r142, label %arc_d_74, label %arc_s_75
arc_d_74:
  call void @bs_dec_rc(ptr %r141)
  br label %arc_s_75
arc_s_75:
  %r143 = load ptr, ptr %r59
  %r144 = icmp ne ptr %r143, @.str_4
  br i1 %r144, label %arc_d_76, label %arc_s_77
arc_d_76:
  call void @bs_dec_rc(ptr %r143)
  br label %arc_s_77
arc_s_77:
  %r145 = load ptr, ptr %r23
  %r146 = icmp ne ptr %r145, @.str_4
  br i1 %r146, label %arc_d_78, label %arc_s_79
arc_d_78:
  call void @bs_dec_rc(ptr %r145)
  br label %arc_s_79
arc_s_79:
  %r147 = load ptr, ptr %r4
  %r148 = icmp ne ptr %r147, @.str_4
  br i1 %r148, label %arc_d_80, label %arc_s_81
arc_d_80:
  call void @bs_dec_rc(ptr %r147)
  br label %arc_s_81
arc_s_81:
  ret ptr @.str_4
}

define internal ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r13 = alloca i64
  %r14 = alloca ptr
  %r27 = alloca ptr
  %r32 = alloca ptr
  store ptr %arg_root, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r2, ptr @.str_4)
  store ptr %r3, ptr %r4
  %r5 = call ptr @bs_list_alloc(i64 0)
  store ptr %r5, ptr %r6
  %r7 = load ptr, ptr %r4
  %r8 = getelementptr inbounds i8, ptr %r7, i64 12
  %r9 = load i32, ptr %r8
  %r10 = zext i32 %r9 to i64
  %r11 = getelementptr inbounds i8, ptr %r7, i64 24
  %r12 = load ptr, ptr %r11
  store i64 0, ptr %r13
  br label %f_c_1
f_c_1:
  %r15 = load i64, ptr %r13
  %r16 = icmp slt i64 %r15, %r10
  br i1 %r16, label %f_b_2, label %f_e_4
f_b_2:
  %r17 = getelementptr inbounds i64, ptr %r12, i64 %r15
  %r18 = load i64, ptr %r17
  %r19 = inttoptr i64 %r18 to ptr
  store ptr %r19, ptr %r14
  %r20 = load ptr, ptr %r1
  %r21 = load ptr, ptr %r14
  %r22 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r20, ptr %r21)
  %r23 = call ptr @bs_fs_read(ptr %r22)
  %r24 = getelementptr inbounds i8, ptr %r23, i64 16
  %r25 = load i64, ptr %r24
  %r26 = icmp eq i64 %r25, 0
  br i1 %r26, label %coal_fb_5, label %coal_ok_6
coal_fb_5:
  store ptr @.str_4, ptr %r27
  br label %coal_end_7
coal_ok_6:
  %r28 = getelementptr inbounds i8, ptr %r23, i64 24
  %r29 = load i64, ptr %r28
  %r30 = inttoptr i64 %r29 to ptr
  store ptr %r30, ptr %r27
  br label %coal_end_7
coal_end_7:
  %r31 = load ptr, ptr %r27
  store ptr %r31, ptr %r32
  call void @bs_inc_rc(ptr %r31)
  %r33 = load ptr, ptr %r6
  %r34 = load ptr, ptr %r14
  %r35 = load ptr, ptr %r32
  %r36 = call ptr @bs_fn_core_parser_bs_parse_module_summary(ptr %r34, ptr %r35)
  call void @bs_inc_rc(ptr %r36)
  %r37 = ptrtoint ptr %r36 to i64
  %r38 = call ptr @bs_list_push(ptr %r33, i64 %r37)
  store ptr %r38, ptr %r6
  %r39 = load ptr, ptr %r32
  call void @bs_dec_rc(ptr %r39)
  br label %f_s_3
f_s_3:
  %r40 = add i64 %r15, 1
  store i64 %r40, ptr %r13
  br label %f_c_1
f_e_4:
  %r41 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r41)
  %r42 = load ptr, ptr %r6
  %r43 = icmp ne ptr %r42, %r41
  br i1 %r43, label %arc_d_8, label %arc_s_9
arc_d_8:
  call void @bs_dec_rc(ptr %r42)
  br label %arc_s_9
arc_s_9:
  %r44 = load ptr, ptr %r4
  %r45 = icmp ne ptr %r44, %r41
  br i1 %r45, label %arc_d_10, label %arc_s_11
arc_d_10:
  call void @bs_dec_rc(ptr %r44)
  br label %arc_s_11
arc_s_11:
  ret ptr %r41
}

define internal ptr @bs_fn_boundaries_main_bs_find_stdlib_dir(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca i64
  %r18 = alloca ptr
  %r23 = alloca ptr
  %r24 = alloca i1
  %r33 = alloca i64
  %r45 = alloca ptr
  %r50 = alloca ptr
  %r55 = alloca i64
  %r58 = alloca ptr
  %r62 = alloca i64
  %r83 = alloca ptr
  %r88 = alloca ptr
  %r93 = alloca i64
  %r96 = alloca ptr
  %r100 = alloca i64
  store ptr %arg_root, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2, ptr @.str_10)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = call i8 @bs_fs_is_dir(ptr %r5)
  %r7 = icmp ne i8 %r6, 0
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  %r9 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r9)
  %r10 = load ptr, ptr %r4
  %r11 = icmp ne ptr %r10, %r9
  br i1 %r11, label %arc_d_4, label %arc_s_5
arc_d_4:
  call void @bs_dec_rc(ptr %r10)
  br label %arc_s_5
arc_s_5:
  ret ptr %r9
if_e_2:
  br label %if_x_3
if_x_3:
  %r12 = load i64, ptr %r8
  %r13 = inttoptr i64 %r12 to ptr
  %r14 = call ptr @bs_env_get(ptr @.str_29)
  %r15 = getelementptr inbounds i8, ptr %r14, i64 16
  %r16 = load i64, ptr %r15
  %r17 = icmp eq i64 %r16, 0
  br i1 %r17, label %coal_fb_6, label %coal_ok_7
coal_fb_6:
  store ptr @.str_4, ptr %r18
  br label %coal_end_8
coal_ok_7:
  %r19 = getelementptr inbounds i8, ptr %r14, i64 24
  %r20 = load i64, ptr %r19
  %r21 = inttoptr i64 %r20 to ptr
  store ptr %r21, ptr %r18
  br label %coal_end_8
coal_end_8:
  %r22 = load ptr, ptr %r18
  store ptr %r22, ptr %r23
  call void @bs_inc_rc(ptr %r22)
  %r25 = load ptr, ptr %r23
  %r26 = call i8 @bs_str_eq(ptr %r25, ptr @.str_4)
  %r27 = icmp ne i8 %r26, 0
  %r28 = xor i1 %r27, true
  store i1 %r28, ptr %r24
  br i1 %r28, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r29 = load ptr, ptr %r23
  %r30 = call i8 @bs_fs_is_dir(ptr %r29)
  %r31 = icmp ne i8 %r30, 0
  store i1 %r31, ptr %r24
  br label %sc_end_10
sc_end_10:
  %r32 = load i1, ptr %r24
  store i64 0, ptr %r33
  br i1 %r32, label %if_t_11, label %if_e_12
if_t_11:
  %r34 = load ptr, ptr %r23
  call void @bs_inc_rc(ptr %r34)
  %r35 = load ptr, ptr %r23
  %r36 = icmp ne ptr %r35, %r34
  br i1 %r36, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r35)
  br label %arc_s_15
arc_s_15:
  %r37 = load ptr, ptr %r4
  %r38 = icmp ne ptr %r37, %r34
  br i1 %r38, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r37)
  br label %arc_s_17
arc_s_17:
  ret ptr %r34
if_e_12:
  br label %if_x_13
if_x_13:
  %r39 = load i64, ptr %r33
  %r40 = inttoptr i64 %r39 to ptr
  %r41 = call ptr @bs_env_get(ptr @.str_21)
  %r42 = getelementptr inbounds i8, ptr %r41, i64 16
  %r43 = load i64, ptr %r42
  %r44 = icmp eq i64 %r43, 0
  br i1 %r44, label %coal_fb_18, label %coal_ok_19
coal_fb_18:
  store ptr @.str_4, ptr %r45
  br label %coal_end_20
coal_ok_19:
  %r46 = getelementptr inbounds i8, ptr %r41, i64 24
  %r47 = load i64, ptr %r46
  %r48 = inttoptr i64 %r47 to ptr
  store ptr %r48, ptr %r45
  br label %coal_end_20
coal_end_20:
  %r49 = load ptr, ptr %r45
  store ptr %r49, ptr %r50
  call void @bs_inc_rc(ptr %r49)
  %r51 = load ptr, ptr %r50
  %r52 = call i8 @bs_str_eq(ptr %r51, ptr @.str_4)
  %r53 = icmp ne i8 %r52, 0
  %r54 = xor i1 %r53, true
  store i64 0, ptr %r55
  br i1 %r54, label %if_t_21, label %if_e_22
if_t_21:
  %r56 = load ptr, ptr %r50
  %r57 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r56, ptr @.str_30)
  store ptr %r57, ptr %r58
  %r59 = load ptr, ptr %r58
  %r60 = call i8 @bs_fs_is_dir(ptr %r59)
  %r61 = icmp ne i8 %r60, 0
  store i64 0, ptr %r62
  br i1 %r61, label %if_t_24, label %if_e_25
if_t_24:
  %r63 = load ptr, ptr %r58
  call void @bs_inc_rc(ptr %r63)
  %r64 = load ptr, ptr %r58
  %r65 = icmp ne ptr %r64, %r63
  br i1 %r65, label %arc_d_27, label %arc_s_28
arc_d_27:
  call void @bs_dec_rc(ptr %r64)
  br label %arc_s_28
arc_s_28:
  %r66 = load ptr, ptr %r50
  %r67 = icmp ne ptr %r66, %r63
  br i1 %r67, label %arc_d_29, label %arc_s_30
arc_d_29:
  call void @bs_dec_rc(ptr %r66)
  br label %arc_s_30
arc_s_30:
  %r68 = load ptr, ptr %r23
  %r69 = icmp ne ptr %r68, %r63
  br i1 %r69, label %arc_d_31, label %arc_s_32
arc_d_31:
  call void @bs_dec_rc(ptr %r68)
  br label %arc_s_32
arc_s_32:
  %r70 = load ptr, ptr %r4
  %r71 = icmp ne ptr %r70, %r63
  br i1 %r71, label %arc_d_33, label %arc_s_34
arc_d_33:
  call void @bs_dec_rc(ptr %r70)
  br label %arc_s_34
arc_s_34:
  ret ptr %r63
if_e_25:
  br label %if_x_26
if_x_26:
  %r72 = load i64, ptr %r62
  %r73 = inttoptr i64 %r72 to ptr
  call void @bs_inc_rc(ptr %r73)
  %r74 = load ptr, ptr %r58
  %r75 = icmp ne ptr %r74, %r73
  br i1 %r75, label %arc_d_35, label %arc_s_36
arc_d_35:
  call void @bs_dec_rc(ptr %r74)
  br label %arc_s_36
arc_s_36:
  %r76 = ptrtoint ptr %r73 to i64
  store i64 %r76, ptr %r55
  br label %if_x_23
if_e_22:
  br label %if_x_23
if_x_23:
  %r77 = load i64, ptr %r55
  %r78 = inttoptr i64 %r77 to ptr
  %r79 = call ptr @bs_env_get(ptr @.str_23)
  %r80 = getelementptr inbounds i8, ptr %r79, i64 16
  %r81 = load i64, ptr %r80
  %r82 = icmp eq i64 %r81, 0
  br i1 %r82, label %coal_fb_37, label %coal_ok_38
coal_fb_37:
  store ptr @.str_4, ptr %r83
  br label %coal_end_39
coal_ok_38:
  %r84 = getelementptr inbounds i8, ptr %r79, i64 24
  %r85 = load i64, ptr %r84
  %r86 = inttoptr i64 %r85 to ptr
  store ptr %r86, ptr %r83
  br label %coal_end_39
coal_end_39:
  %r87 = load ptr, ptr %r83
  store ptr %r87, ptr %r88
  call void @bs_inc_rc(ptr %r87)
  %r89 = load ptr, ptr %r88
  %r90 = call i8 @bs_str_eq(ptr %r89, ptr @.str_4)
  %r91 = icmp ne i8 %r90, 0
  %r92 = xor i1 %r91, true
  store i64 0, ptr %r93
  br i1 %r92, label %if_t_40, label %if_e_41
if_t_40:
  %r94 = load ptr, ptr %r88
  %r95 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r94, ptr @.str_30)
  store ptr %r95, ptr %r96
  %r97 = load ptr, ptr %r96
  %r98 = call i8 @bs_fs_is_dir(ptr %r97)
  %r99 = icmp ne i8 %r98, 0
  store i64 0, ptr %r100
  br i1 %r99, label %if_t_43, label %if_e_44
if_t_43:
  %r101 = load ptr, ptr %r96
  call void @bs_inc_rc(ptr %r101)
  %r102 = load ptr, ptr %r96
  %r103 = icmp ne ptr %r102, %r101
  br i1 %r103, label %arc_d_46, label %arc_s_47
arc_d_46:
  call void @bs_dec_rc(ptr %r102)
  br label %arc_s_47
arc_s_47:
  %r104 = load ptr, ptr %r88
  %r105 = icmp ne ptr %r104, %r101
  br i1 %r105, label %arc_d_48, label %arc_s_49
arc_d_48:
  call void @bs_dec_rc(ptr %r104)
  br label %arc_s_49
arc_s_49:
  %r106 = load ptr, ptr %r50
  %r107 = icmp ne ptr %r106, %r101
  br i1 %r107, label %arc_d_50, label %arc_s_51
arc_d_50:
  call void @bs_dec_rc(ptr %r106)
  br label %arc_s_51
arc_s_51:
  %r108 = load ptr, ptr %r23
  %r109 = icmp ne ptr %r108, %r101
  br i1 %r109, label %arc_d_52, label %arc_s_53
arc_d_52:
  call void @bs_dec_rc(ptr %r108)
  br label %arc_s_53
arc_s_53:
  %r110 = load ptr, ptr %r4
  %r111 = icmp ne ptr %r110, %r101
  br i1 %r111, label %arc_d_54, label %arc_s_55
arc_d_54:
  call void @bs_dec_rc(ptr %r110)
  br label %arc_s_55
arc_s_55:
  ret ptr %r101
if_e_44:
  br label %if_x_45
if_x_45:
  %r112 = load i64, ptr %r100
  %r113 = inttoptr i64 %r112 to ptr
  call void @bs_inc_rc(ptr %r113)
  %r114 = load ptr, ptr %r96
  %r115 = icmp ne ptr %r114, %r113
  br i1 %r115, label %arc_d_56, label %arc_s_57
arc_d_56:
  call void @bs_dec_rc(ptr %r114)
  br label %arc_s_57
arc_s_57:
  %r116 = ptrtoint ptr %r113 to i64
  store i64 %r116, ptr %r93
  br label %if_x_42
if_e_41:
  br label %if_x_42
if_x_42:
  %r117 = load i64, ptr %r93
  %r118 = inttoptr i64 %r117 to ptr
  %r119 = load ptr, ptr %r88
  %r120 = icmp ne ptr %r119, @.str_4
  br i1 %r120, label %arc_d_58, label %arc_s_59
arc_d_58:
  call void @bs_dec_rc(ptr %r119)
  br label %arc_s_59
arc_s_59:
  %r121 = load ptr, ptr %r50
  %r122 = icmp ne ptr %r121, @.str_4
  br i1 %r122, label %arc_d_60, label %arc_s_61
arc_d_60:
  call void @bs_dec_rc(ptr %r121)
  br label %arc_s_61
arc_s_61:
  %r123 = load ptr, ptr %r23
  %r124 = icmp ne ptr %r123, @.str_4
  br i1 %r124, label %arc_d_62, label %arc_s_63
arc_d_62:
  call void @bs_dec_rc(ptr %r123)
  br label %arc_s_63
arc_s_63:
  %r125 = load ptr, ptr %r4
  %r126 = icmp ne ptr %r125, @.str_4
  br i1 %r126, label %arc_d_64, label %arc_s_65
arc_d_64:
  call void @bs_dec_rc(ptr %r125)
  br label %arc_s_65
arc_s_65:
  ret ptr @.str_4
}

define internal ptr @bs_fn_boundaries_main_bs_find_pkg_cache_dir() {
entry:
  %r5 = alloca ptr
  %r10 = alloca ptr
  %r15 = alloca i64
  %r18 = alloca ptr
  %r22 = alloca ptr
  %r25 = alloca ptr
  %r41 = alloca ptr
  %r46 = alloca ptr
  %r51 = alloca i64
  %r54 = alloca ptr
  %r58 = alloca ptr
  %r61 = alloca ptr
  %r1 = call ptr @bs_env_get(ptr @.str_21)
  %r2 = getelementptr inbounds i8, ptr %r1, i64 16
  %r3 = load i64, ptr %r2
  %r4 = icmp eq i64 %r3, 0
  br i1 %r4, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r5
  br label %coal_end_3
coal_ok_2:
  %r6 = getelementptr inbounds i8, ptr %r1, i64 24
  %r7 = load i64, ptr %r6
  %r8 = inttoptr i64 %r7 to ptr
  store ptr %r8, ptr %r5
  br label %coal_end_3
coal_end_3:
  %r9 = load ptr, ptr %r5
  store ptr %r9, ptr %r10
  call void @bs_inc_rc(ptr %r9)
  %r11 = load ptr, ptr %r10
  %r12 = call i8 @bs_str_eq(ptr %r11, ptr @.str_4)
  %r13 = icmp ne i8 %r12, 0
  %r14 = xor i1 %r13, true
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_4, label %if_e_5
if_t_4:
  %r16 = load ptr, ptr %r10
  %r17 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r16, ptr @.str_31)
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r10
  %r20 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r19, ptr @.str_6)
  %r21 = call ptr @bs_fs_mkdir(ptr %r20)
  store ptr %r21, ptr %r22
  %r23 = load ptr, ptr %r18
  %r24 = call ptr @bs_fs_mkdir(ptr %r23)
  store ptr %r24, ptr %r25
  %r26 = load ptr, ptr %r18
  call void @bs_inc_rc(ptr %r26)
  %r27 = load ptr, ptr %r25
  %r28 = icmp ne ptr %r27, %r26
  br i1 %r28, label %arc_d_7, label %arc_s_8
arc_d_7:
  call void @bs_dec_rc(ptr %r27)
  br label %arc_s_8
arc_s_8:
  %r29 = load ptr, ptr %r22
  %r30 = icmp ne ptr %r29, %r26
  br i1 %r30, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r29)
  br label %arc_s_10
arc_s_10:
  %r31 = load ptr, ptr %r18
  %r32 = icmp ne ptr %r31, %r26
  br i1 %r32, label %arc_d_11, label %arc_s_12
arc_d_11:
  call void @bs_dec_rc(ptr %r31)
  br label %arc_s_12
arc_s_12:
  %r33 = load ptr, ptr %r10
  %r34 = icmp ne ptr %r33, %r26
  br i1 %r34, label %arc_d_13, label %arc_s_14
arc_d_13:
  call void @bs_dec_rc(ptr %r33)
  br label %arc_s_14
arc_s_14:
  ret ptr %r26
if_e_5:
  br label %if_x_6
if_x_6:
  %r35 = load i64, ptr %r15
  %r36 = inttoptr i64 %r35 to ptr
  %r37 = call ptr @bs_env_get(ptr @.str_23)
  %r38 = getelementptr inbounds i8, ptr %r37, i64 16
  %r39 = load i64, ptr %r38
  %r40 = icmp eq i64 %r39, 0
  br i1 %r40, label %coal_fb_15, label %coal_ok_16
coal_fb_15:
  store ptr @.str_4, ptr %r41
  br label %coal_end_17
coal_ok_16:
  %r42 = getelementptr inbounds i8, ptr %r37, i64 24
  %r43 = load i64, ptr %r42
  %r44 = inttoptr i64 %r43 to ptr
  store ptr %r44, ptr %r41
  br label %coal_end_17
coal_end_17:
  %r45 = load ptr, ptr %r41
  store ptr %r45, ptr %r46
  call void @bs_inc_rc(ptr %r45)
  %r47 = load ptr, ptr %r46
  %r48 = call i8 @bs_str_eq(ptr %r47, ptr @.str_4)
  %r49 = icmp ne i8 %r48, 0
  %r50 = xor i1 %r49, true
  store i64 0, ptr %r51
  br i1 %r50, label %if_t_18, label %if_e_19
if_t_18:
  %r52 = load ptr, ptr %r46
  %r53 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r52, ptr @.str_31)
  store ptr %r53, ptr %r54
  %r55 = load ptr, ptr %r46
  %r56 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r55, ptr @.str_6)
  %r57 = call ptr @bs_fs_mkdir(ptr %r56)
  store ptr %r57, ptr %r58
  %r59 = load ptr, ptr %r54
  %r60 = call ptr @bs_fs_mkdir(ptr %r59)
  store ptr %r60, ptr %r61
  %r62 = load ptr, ptr %r54
  call void @bs_inc_rc(ptr %r62)
  %r63 = load ptr, ptr %r61
  %r64 = icmp ne ptr %r63, %r62
  br i1 %r64, label %arc_d_21, label %arc_s_22
arc_d_21:
  call void @bs_dec_rc(ptr %r63)
  br label %arc_s_22
arc_s_22:
  %r65 = load ptr, ptr %r58
  %r66 = icmp ne ptr %r65, %r62
  br i1 %r66, label %arc_d_23, label %arc_s_24
arc_d_23:
  call void @bs_dec_rc(ptr %r65)
  br label %arc_s_24
arc_s_24:
  %r67 = load ptr, ptr %r54
  %r68 = icmp ne ptr %r67, %r62
  br i1 %r68, label %arc_d_25, label %arc_s_26
arc_d_25:
  call void @bs_dec_rc(ptr %r67)
  br label %arc_s_26
arc_s_26:
  %r69 = load ptr, ptr %r46
  %r70 = icmp ne ptr %r69, %r62
  br i1 %r70, label %arc_d_27, label %arc_s_28
arc_d_27:
  call void @bs_dec_rc(ptr %r69)
  br label %arc_s_28
arc_s_28:
  %r71 = load ptr, ptr %r10
  %r72 = icmp ne ptr %r71, %r62
  br i1 %r72, label %arc_d_29, label %arc_s_30
arc_d_29:
  call void @bs_dec_rc(ptr %r71)
  br label %arc_s_30
arc_s_30:
  ret ptr %r62
if_e_19:
  br label %if_x_20
if_x_20:
  %r73 = load i64, ptr %r51
  %r74 = inttoptr i64 %r73 to ptr
  %r75 = load ptr, ptr %r46
  %r76 = icmp ne ptr %r75, @.str_31
  br i1 %r76, label %arc_d_31, label %arc_s_32
arc_d_31:
  call void @bs_dec_rc(ptr %r75)
  br label %arc_s_32
arc_s_32:
  %r77 = load ptr, ptr %r10
  %r78 = icmp ne ptr %r77, @.str_31
  br i1 %r78, label %arc_d_33, label %arc_s_34
arc_d_33:
  call void @bs_dec_rc(ptr %r77)
  br label %arc_s_34
arc_s_34:
  ret ptr @.str_31
}

define internal ptr @bs_fn_boundaries_main_bs_normalize_path(ptr %arg_p) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r7 = alloca ptr
  %r9 = alloca ptr
  %r16 = alloca i64
  %r17 = alloca ptr
  %r23 = alloca i1
  %r31 = alloca i64
  %r32 = alloca i1
  %r42 = alloca i64
  %r48 = alloca i1
  %r58 = alloca i64
  %r60 = alloca ptr
  %r61 = alloca i64
  store ptr %arg_p, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_str_replace(ptr %r2, ptr @.str_1, ptr @.str_2)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = call ptr @bs_str_split(ptr %r5, ptr @.str_2)
  store ptr %r6, ptr %r7
  %r8 = call ptr @bs_list_alloc(i64 0)
  store ptr %r8, ptr %r9
  %r10 = load ptr, ptr %r7
  %r11 = getelementptr inbounds i8, ptr %r10, i64 12
  %r12 = load i32, ptr %r11
  %r13 = zext i32 %r12 to i64
  %r14 = getelementptr inbounds i8, ptr %r10, i64 24
  %r15 = load ptr, ptr %r14
  store i64 0, ptr %r16
  br label %f_c_1
f_c_1:
  %r18 = load i64, ptr %r16
  %r19 = icmp slt i64 %r18, %r13
  br i1 %r19, label %f_b_2, label %f_e_4
f_b_2:
  %r20 = getelementptr inbounds i64, ptr %r15, i64 %r18
  %r21 = load i64, ptr %r20
  %r22 = inttoptr i64 %r21 to ptr
  store ptr %r22, ptr %r17
  %r24 = load ptr, ptr %r17
  %r25 = call i8 @bs_str_eq(ptr %r24, ptr @.str_4)
  %r26 = icmp ne i8 %r25, 0
  store i1 %r26, ptr %r23
  br i1 %r26, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r27 = load ptr, ptr %r17
  %r28 = call i8 @bs_str_eq(ptr %r27, ptr @.str_5)
  %r29 = icmp ne i8 %r28, 0
  store i1 %r29, ptr %r23
  br label %sc_end_6
sc_end_6:
  %r30 = load i1, ptr %r23
  store i64 0, ptr %r31
  br i1 %r30, label %if_t_7, label %if_e_8
if_t_7:
  %r33 = load ptr, ptr %r9
  %r34 = getelementptr inbounds i8, ptr %r33, i64 12
  %r35 = load i32, ptr %r34
  %r36 = zext i32 %r35 to i64
  %r37 = icmp eq i64 %r36, 0
  store i1 %r37, ptr %r32
  br i1 %r37, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r38 = load ptr, ptr %r4
  %r39 = call i8 @bs_str_starts_with(ptr %r38, ptr @.str_2)
  %r40 = icmp ne i8 %r39, 0
  store i1 %r40, ptr %r32
  br label %sc_end_11
sc_end_11:
  %r41 = load i1, ptr %r32
  store i64 0, ptr %r42
  br i1 %r41, label %if_t_12, label %if_e_13
if_t_12:
  %r43 = load ptr, ptr %r9
  call void @bs_inc_rc(ptr @.str_4)
  %r44 = ptrtoint ptr @.str_4 to i64
  %r45 = call ptr @bs_list_push(ptr %r43, i64 %r44)
  store ptr %r45, ptr %r9
  store i64 0, ptr %r42
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r46 = load i64, ptr %r42
  br label %f_s_3
if_e_8:
  br label %if_x_9
if_x_9:
  %r47 = load i64, ptr %r31
  %r49 = load ptr, ptr %r17
  %r50 = call i8 @bs_str_eq(ptr %r49, ptr @.str_32)
  %r51 = icmp ne i8 %r50, 0
  store i1 %r51, ptr %r48
  br i1 %r51, label %sc_rhs_15, label %sc_end_16
sc_rhs_15:
  %r52 = load ptr, ptr %r9
  %r53 = getelementptr inbounds i8, ptr %r52, i64 12
  %r54 = load i32, ptr %r53
  %r55 = zext i32 %r54 to i64
  %r56 = icmp sgt i64 %r55, 0
  store i1 %r56, ptr %r48
  br label %sc_end_16
sc_end_16:
  %r57 = load i1, ptr %r48
  store i64 0, ptr %r58
  br i1 %r57, label %if_t_17, label %if_e_18
if_t_17:
  %r59 = call ptr @bs_list_alloc(i64 0)
  store ptr %r59, ptr %r60
  store i64 0, ptr %r61
  br label %w_c_20
w_c_20:
  %r62 = load i64, ptr %r61
  %r63 = load ptr, ptr %r9
  %r64 = getelementptr inbounds i8, ptr %r63, i64 12
  %r65 = load i32, ptr %r64
  %r66 = zext i32 %r65 to i64
  %r67 = sub i64 %r66, 1
  %r68 = icmp slt i64 %r62, %r67
  br i1 %r68, label %w_b_21, label %w_e_22
w_b_21:
  %r69 = load ptr, ptr %r60
  %r70 = load ptr, ptr %r9
  %r71 = load i64, ptr %r61
  %r72 = getelementptr inbounds i8, ptr %r70, i64 24
  %r73 = load ptr, ptr %r72
  %r74 = getelementptr inbounds i64, ptr %r73, i64 %r71
  %r75 = load i64, ptr %r74
  %r76 = inttoptr i64 %r75 to ptr
  call void @bs_inc_rc(ptr %r76)
  %r77 = ptrtoint ptr %r76 to i64
  %r78 = call ptr @bs_list_push(ptr %r69, i64 %r77)
  store ptr %r78, ptr %r60
  %r79 = load i64, ptr %r61
  %r80 = add i64 %r79, 1
  store i64 %r80, ptr %r61
  br label %w_c_20
w_e_22:
  %r81 = load ptr, ptr %r60
  call void @bs_inc_rc(ptr %r81)
  store ptr %r81, ptr %r9
  br label %f_s_3
if_e_18:
  br label %if_x_19
if_x_19:
  %r82 = load i64, ptr %r58
  %r83 = load ptr, ptr %r9
  %r84 = load ptr, ptr %r17
  call void @bs_inc_rc(ptr %r84)
  %r85 = ptrtoint ptr %r84 to i64
  %r86 = call ptr @bs_list_push(ptr %r83, i64 %r85)
  store ptr %r86, ptr %r9
  br label %f_s_3
f_s_3:
  %r87 = add i64 %r18, 1
  store i64 %r87, ptr %r16
  br label %f_c_1
f_e_4:
  %r88 = load ptr, ptr %r9
  %r89 = call ptr @bs_list_join(ptr %r88, ptr @.str_2)
  %r90 = load ptr, ptr %r9
  %r91 = icmp ne ptr %r90, %r89
  br i1 %r91, label %arc_d_23, label %arc_s_24
arc_d_23:
  call void @bs_dec_rc(ptr %r90)
  br label %arc_s_24
arc_s_24:
  %r92 = load ptr, ptr %r7
  %r93 = icmp ne ptr %r92, %r89
  br i1 %r93, label %arc_d_25, label %arc_s_26
arc_d_25:
  call void @bs_dec_rc(ptr %r92)
  br label %arc_s_26
arc_s_26:
  %r94 = load ptr, ptr %r4
  %r95 = icmp ne ptr %r94, %r89
  br i1 %r95, label %arc_d_27, label %arc_s_28
arc_d_27:
  call void @bs_dec_rc(ptr %r94)
  br label %arc_s_28
arc_s_28:
  ret ptr %r89
}

define internal i1 @bs_fn_boundaries_main_bs_str_lt(ptr %arg_a, ptr %arg_b) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r12 = alloca i64
  %r22 = alloca i64
  %r23 = alloca i64
  %r33 = alloca i64
  %r40 = alloca i64
  %r44 = alloca i64
  store ptr %arg_a, ptr %r1
  store ptr %arg_b, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 12
  %r5 = load i32, ptr %r4
  %r6 = zext i32 %r5 to i64
  %r7 = load ptr, ptr %r2
  %r8 = getelementptr inbounds i8, ptr %r7, i64 12
  %r9 = load i32, ptr %r8
  %r10 = zext i32 %r9 to i64
  %r11 = icmp slt i64 %r6, %r10
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_1, label %if_e_2
if_t_1:
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 12
  %r15 = load i32, ptr %r14
  %r16 = zext i32 %r15 to i64
  store i64 %r16, ptr %r12
  br label %if_x_3
if_e_2:
  %r17 = load ptr, ptr %r2
  %r18 = getelementptr inbounds i8, ptr %r17, i64 12
  %r19 = load i32, ptr %r18
  %r20 = zext i32 %r19 to i64
  store i64 %r20, ptr %r12
  br label %if_x_3
if_x_3:
  %r21 = load i64, ptr %r12
  store i64 %r21, ptr %r22
  store i64 0, ptr %r23
  br label %w_c_4
w_c_4:
  %r24 = load i64, ptr %r23
  %r25 = load i64, ptr %r22
  %r26 = icmp slt i64 %r24, %r25
  br i1 %r26, label %w_b_5, label %w_e_6
w_b_5:
  %r27 = load ptr, ptr %r1
  %r28 = load i64, ptr %r23
  %r29 = add i64 %r28, 16
  %r30 = getelementptr inbounds i8, ptr %r27, i64 %r29
  %r31 = load i8, ptr %r30
  %r32 = zext i8 %r31 to i64
  store i64 %r32, ptr %r33
  %r34 = load ptr, ptr %r2
  %r35 = load i64, ptr %r23
  %r36 = add i64 %r35, 16
  %r37 = getelementptr inbounds i8, ptr %r34, i64 %r36
  %r38 = load i8, ptr %r37
  %r39 = zext i8 %r38 to i64
  store i64 %r39, ptr %r40
  %r41 = load i64, ptr %r33
  %r42 = load i64, ptr %r40
  %r43 = icmp ne i64 %r41, %r42
  store i64 0, ptr %r44
  br i1 %r43, label %if_t_7, label %if_e_8
if_t_7:
  %r45 = load i64, ptr %r33
  %r46 = load i64, ptr %r40
  %r47 = icmp slt i64 %r45, %r46
  ret i1 %r47
if_e_8:
  br label %if_x_9
if_x_9:
  %r48 = load i64, ptr %r44
  %r49 = icmp ne i64 %r48, 0
  %r50 = load i64, ptr %r23
  %r51 = add i64 %r50, 1
  store i64 %r51, ptr %r23
  br label %w_c_4
w_e_6:
  %r52 = load ptr, ptr %r1
  %r53 = getelementptr inbounds i8, ptr %r52, i64 12
  %r54 = load i32, ptr %r53
  %r55 = zext i32 %r54 to i64
  %r56 = load ptr, ptr %r2
  %r57 = getelementptr inbounds i8, ptr %r56, i64 12
  %r58 = load i32, ptr %r57
  %r59 = zext i32 %r58 to i64
  %r60 = icmp slt i64 %r55, %r59
  ret i1 %r60
}

define internal ptr @bs_fn_boundaries_main_bs_merge_sorted_strs(ptr %arg_a, ptr %arg_b) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca ptr
  %r5 = alloca i64
  %r6 = alloca i64
  %r7 = alloca i1
  %r36 = alloca i64
  store ptr %arg_a, ptr %r1
  store ptr %arg_b, ptr %r2
  %r3 = call ptr @bs_list_alloc(i64 0)
  store ptr %r3, ptr %r4
  store i64 0, ptr %r5
  store i64 0, ptr %r6
  br label %w_c_1
w_c_1:
  %r8 = load i64, ptr %r5
  %r9 = load ptr, ptr %r1
  %r10 = getelementptr inbounds i8, ptr %r9, i64 12
  %r11 = load i32, ptr %r10
  %r12 = zext i32 %r11 to i64
  %r13 = icmp slt i64 %r8, %r12
  store i1 %r13, ptr %r7
  br i1 %r13, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r14 = load i64, ptr %r6
  %r15 = load ptr, ptr %r2
  %r16 = getelementptr inbounds i8, ptr %r15, i64 12
  %r17 = load i32, ptr %r16
  %r18 = zext i32 %r17 to i64
  %r19 = icmp slt i64 %r14, %r18
  store i1 %r19, ptr %r7
  br label %sc_end_5
sc_end_5:
  %r20 = load i1, ptr %r7
  br i1 %r20, label %w_b_2, label %w_e_3
w_b_2:
  %r21 = load ptr, ptr %r1
  %r22 = load i64, ptr %r5
  %r23 = getelementptr inbounds i8, ptr %r21, i64 24
  %r24 = load ptr, ptr %r23
  %r25 = getelementptr inbounds i64, ptr %r24, i64 %r22
  %r26 = load i64, ptr %r25
  %r27 = inttoptr i64 %r26 to ptr
  %r28 = load ptr, ptr %r2
  %r29 = load i64, ptr %r6
  %r30 = getelementptr inbounds i8, ptr %r28, i64 24
  %r31 = load ptr, ptr %r30
  %r32 = getelementptr inbounds i64, ptr %r31, i64 %r29
  %r33 = load i64, ptr %r32
  %r34 = inttoptr i64 %r33 to ptr
  %r35 = call i1 @bs_fn_boundaries_main_bs_str_lt(ptr %r27, ptr %r34)
  store i64 0, ptr %r36
  br i1 %r35, label %if_t_6, label %if_e_7
if_t_6:
  %r37 = load ptr, ptr %r4
  %r38 = load ptr, ptr %r1
  %r39 = load i64, ptr %r5
  %r40 = getelementptr inbounds i8, ptr %r38, i64 24
  %r41 = load ptr, ptr %r40
  %r42 = getelementptr inbounds i64, ptr %r41, i64 %r39
  %r43 = load i64, ptr %r42
  %r44 = inttoptr i64 %r43 to ptr
  call void @bs_inc_rc(ptr %r44)
  %r45 = ptrtoint ptr %r44 to i64
  %r46 = call ptr @bs_list_push(ptr %r37, i64 %r45)
  store ptr %r46, ptr %r4
  %r47 = load i64, ptr %r5
  %r48 = add i64 %r47, 1
  store i64 %r48, ptr %r5
  store i64 0, ptr %r36
  br label %if_x_8
if_e_7:
  %r49 = load ptr, ptr %r4
  %r50 = load ptr, ptr %r2
  %r51 = load i64, ptr %r6
  %r52 = getelementptr inbounds i8, ptr %r50, i64 24
  %r53 = load ptr, ptr %r52
  %r54 = getelementptr inbounds i64, ptr %r53, i64 %r51
  %r55 = load i64, ptr %r54
  %r56 = inttoptr i64 %r55 to ptr
  call void @bs_inc_rc(ptr %r56)
  %r57 = ptrtoint ptr %r56 to i64
  %r58 = call ptr @bs_list_push(ptr %r49, i64 %r57)
  store ptr %r58, ptr %r4
  %r59 = load i64, ptr %r6
  %r60 = add i64 %r59, 1
  store i64 %r60, ptr %r6
  store i64 0, ptr %r36
  br label %if_x_8
if_x_8:
  %r61 = load i64, ptr %r36
  br label %w_c_1
w_e_3:
  br label %w_c_9
w_c_9:
  %r62 = load i64, ptr %r5
  %r63 = load ptr, ptr %r1
  %r64 = getelementptr inbounds i8, ptr %r63, i64 12
  %r65 = load i32, ptr %r64
  %r66 = zext i32 %r65 to i64
  %r67 = icmp slt i64 %r62, %r66
  br i1 %r67, label %w_b_10, label %w_e_11
w_b_10:
  %r68 = load ptr, ptr %r4
  %r69 = load ptr, ptr %r1
  %r70 = load i64, ptr %r5
  %r71 = getelementptr inbounds i8, ptr %r69, i64 24
  %r72 = load ptr, ptr %r71
  %r73 = getelementptr inbounds i64, ptr %r72, i64 %r70
  %r74 = load i64, ptr %r73
  %r75 = inttoptr i64 %r74 to ptr
  call void @bs_inc_rc(ptr %r75)
  %r76 = ptrtoint ptr %r75 to i64
  %r77 = call ptr @bs_list_push(ptr %r68, i64 %r76)
  store ptr %r77, ptr %r4
  %r78 = load i64, ptr %r5
  %r79 = add i64 %r78, 1
  store i64 %r79, ptr %r5
  br label %w_c_9
w_e_11:
  br label %w_c_12
w_c_12:
  %r80 = load i64, ptr %r6
  %r81 = load ptr, ptr %r2
  %r82 = getelementptr inbounds i8, ptr %r81, i64 12
  %r83 = load i32, ptr %r82
  %r84 = zext i32 %r83 to i64
  %r85 = icmp slt i64 %r80, %r84
  br i1 %r85, label %w_b_13, label %w_e_14
w_b_13:
  %r86 = load ptr, ptr %r4
  %r87 = load ptr, ptr %r2
  %r88 = load i64, ptr %r6
  %r89 = getelementptr inbounds i8, ptr %r87, i64 24
  %r90 = load ptr, ptr %r89
  %r91 = getelementptr inbounds i64, ptr %r90, i64 %r88
  %r92 = load i64, ptr %r91
  %r93 = inttoptr i64 %r92 to ptr
  call void @bs_inc_rc(ptr %r93)
  %r94 = ptrtoint ptr %r93 to i64
  %r95 = call ptr @bs_list_push(ptr %r86, i64 %r94)
  store ptr %r95, ptr %r4
  %r96 = load i64, ptr %r6
  %r97 = add i64 %r96, 1
  store i64 %r97, ptr %r6
  br label %w_c_12
w_e_14:
  %r98 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r98)
  %r99 = load ptr, ptr %r4
  %r100 = icmp ne ptr %r99, %r98
  br i1 %r100, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r99)
  br label %arc_s_16
arc_s_16:
  ret ptr %r98
}

define internal ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %arg_xs) {
entry:
  %r1 = alloca ptr
  %r6 = alloca i64
  %r9 = alloca i64
  %r15 = alloca i64
  %r17 = alloca ptr
  %r19 = alloca ptr
  %r20 = alloca i64
  store ptr %arg_xs, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds i8, ptr %r2, i64 12
  %r4 = load i32, ptr %r3
  %r5 = zext i32 %r4 to i64
  store i64 %r5, ptr %r6
  %r7 = load i64, ptr %r6
  %r8 = icmp sle i64 %r7, 1
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_1, label %if_e_2
if_t_1:
  %r10 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r10)
  ret ptr %r10
if_e_2:
  br label %if_x_3
if_x_3:
  %r11 = load i64, ptr %r9
  %r12 = inttoptr i64 %r11 to ptr
  %r13 = load i64, ptr %r6
  %r14 = sdiv i64 %r13, 2
  store i64 %r14, ptr %r15
  %r16 = call ptr @bs_list_alloc(i64 0)
  store ptr %r16, ptr %r17
  %r18 = call ptr @bs_list_alloc(i64 0)
  store ptr %r18, ptr %r19
  store i64 0, ptr %r20
  br label %w_c_4
w_c_4:
  %r21 = load i64, ptr %r20
  %r22 = load i64, ptr %r15
  %r23 = icmp slt i64 %r21, %r22
  br i1 %r23, label %w_b_5, label %w_e_6
w_b_5:
  %r24 = load ptr, ptr %r17
  %r25 = load ptr, ptr %r1
  %r26 = load i64, ptr %r20
  %r27 = getelementptr inbounds i8, ptr %r25, i64 24
  %r28 = load ptr, ptr %r27
  %r29 = getelementptr inbounds i64, ptr %r28, i64 %r26
  %r30 = load i64, ptr %r29
  %r31 = inttoptr i64 %r30 to ptr
  call void @bs_inc_rc(ptr %r31)
  %r32 = ptrtoint ptr %r31 to i64
  %r33 = call ptr @bs_list_push(ptr %r24, i64 %r32)
  store ptr %r33, ptr %r17
  %r34 = load i64, ptr %r20
  %r35 = add i64 %r34, 1
  store i64 %r35, ptr %r20
  br label %w_c_4
w_e_6:
  br label %w_c_7
w_c_7:
  %r36 = load i64, ptr %r20
  %r37 = load i64, ptr %r6
  %r38 = icmp slt i64 %r36, %r37
  br i1 %r38, label %w_b_8, label %w_e_9
w_b_8:
  %r39 = load ptr, ptr %r19
  %r40 = load ptr, ptr %r1
  %r41 = load i64, ptr %r20
  %r42 = getelementptr inbounds i8, ptr %r40, i64 24
  %r43 = load ptr, ptr %r42
  %r44 = getelementptr inbounds i64, ptr %r43, i64 %r41
  %r45 = load i64, ptr %r44
  %r46 = inttoptr i64 %r45 to ptr
  call void @bs_inc_rc(ptr %r46)
  %r47 = ptrtoint ptr %r46 to i64
  %r48 = call ptr @bs_list_push(ptr %r39, i64 %r47)
  store ptr %r48, ptr %r19
  %r49 = load i64, ptr %r20
  %r50 = add i64 %r49, 1
  store i64 %r50, ptr %r20
  br label %w_c_7
w_e_9:
  %r51 = load ptr, ptr %r17
  %r52 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r51)
  %r53 = load ptr, ptr %r19
  %r54 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r53)
  %r55 = call ptr @bs_fn_boundaries_main_bs_merge_sorted_strs(ptr %r52, ptr %r54)
  %r56 = load ptr, ptr %r19
  %r57 = icmp ne ptr %r56, %r55
  br i1 %r57, label %arc_d_10, label %arc_s_11
arc_d_10:
  call void @bs_dec_rc(ptr %r56)
  br label %arc_s_11
arc_s_11:
  %r58 = load ptr, ptr %r17
  %r59 = icmp ne ptr %r58, %r55
  br i1 %r59, label %arc_d_12, label %arc_s_13
arc_d_12:
  call void @bs_dec_rc(ptr %r58)
  br label %arc_s_13
arc_s_13:
  ret ptr %r55
}

define internal ptr @bs_fn_boundaries_main_bs_hash_dep_core(ptr %arg_dep_dir) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r10 = alloca ptr
  %r16 = alloca ptr
  %r19 = alloca ptr
  %r21 = alloca ptr
  %r28 = alloca i64
  %r29 = alloca ptr
  %r38 = alloca i64
  %r46 = alloca ptr
  %r51 = alloca ptr
  store ptr %arg_dep_dir, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2, ptr @.str_33)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = call ptr @bs_fs_list_dir(ptr %r5)
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  %r8 = load i64, ptr %r7
  %r9 = icmp eq i64 %r8, 0
  br i1 %r9, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  %r11 = call ptr @bs_list_alloc(i64 0)
  store ptr %r11, ptr %r10
  br label %coal_end_3
coal_ok_2:
  %r12 = getelementptr inbounds i8, ptr %r6, i64 24
  %r13 = load i64, ptr %r12
  %r14 = inttoptr i64 %r13 to ptr
  store ptr %r14, ptr %r10
  br label %coal_end_3
coal_end_3:
  %r15 = load ptr, ptr %r10
  store ptr %r15, ptr %r16
  call void @bs_inc_rc(ptr %r15)
  %r17 = load ptr, ptr %r16
  %r18 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r17)
  store ptr %r18, ptr %r19
  %r20 = call ptr @bs_list_alloc(i64 0)
  store ptr %r20, ptr %r21
  %r22 = load ptr, ptr %r19
  %r23 = getelementptr inbounds i8, ptr %r22, i64 12
  %r24 = load i32, ptr %r23
  %r25 = zext i32 %r24 to i64
  %r26 = getelementptr inbounds i8, ptr %r22, i64 24
  %r27 = load ptr, ptr %r26
  store i64 0, ptr %r28
  br label %f_c_4
f_c_4:
  %r30 = load i64, ptr %r28
  %r31 = icmp slt i64 %r30, %r25
  br i1 %r31, label %f_b_5, label %f_e_7
f_b_5:
  %r32 = getelementptr inbounds i64, ptr %r27, i64 %r30
  %r33 = load i64, ptr %r32
  %r34 = inttoptr i64 %r33 to ptr
  store ptr %r34, ptr %r29
  %r35 = load ptr, ptr %r29
  %r36 = call i8 @bs_str_ends_with(ptr %r35, ptr @.str_13)
  %r37 = icmp ne i8 %r36, 0
  store i64 0, ptr %r38
  br i1 %r37, label %if_t_8, label %if_e_9
if_t_8:
  %r39 = load ptr, ptr %r4
  %r40 = load ptr, ptr %r29
  %r41 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r39, ptr %r40)
  %r42 = call ptr @bs_fs_read(ptr %r41)
  %r43 = getelementptr inbounds i8, ptr %r42, i64 16
  %r44 = load i64, ptr %r43
  %r45 = icmp eq i64 %r44, 0
  br i1 %r45, label %coal_fb_11, label %coal_ok_12
coal_fb_11:
  store ptr @.str_4, ptr %r46
  br label %coal_end_13
coal_ok_12:
  %r47 = getelementptr inbounds i8, ptr %r42, i64 24
  %r48 = load i64, ptr %r47
  %r49 = inttoptr i64 %r48 to ptr
  store ptr %r49, ptr %r46
  br label %coal_end_13
coal_end_13:
  %r50 = load ptr, ptr %r46
  store ptr %r50, ptr %r51
  call void @bs_inc_rc(ptr %r50)
  %r52 = load ptr, ptr %r21
  %r53 = load ptr, ptr %r29
  %r54 = call ptr @bs_str_concat(ptr %r53, ptr @.str_34)
  %r55 = load ptr, ptr %r51
  %r56 = call ptr @bs_sha256(ptr %r55)
  %r57 = call ptr @bs_str_concat(ptr %r54, ptr %r56)
  call void @bs_inc_rc(ptr %r57)
  %r58 = ptrtoint ptr %r57 to i64
  %r59 = call ptr @bs_list_push(ptr %r52, i64 %r58)
  store ptr %r59, ptr %r21
  %r60 = load ptr, ptr %r51
  call void @bs_dec_rc(ptr %r60)
  store i64 0, ptr %r38
  br label %if_x_10
if_e_9:
  br label %if_x_10
if_x_10:
  %r61 = load i64, ptr %r38
  br label %f_s_6
f_s_6:
  %r62 = add i64 %r30, 1
  store i64 %r62, ptr %r28
  br label %f_c_4
f_e_7:
  %r63 = load ptr, ptr %r21
  %r64 = call ptr @bs_list_join(ptr %r63, ptr @.str_35)
  %r65 = call ptr @bs_sha256(ptr %r64)
  %r66 = load ptr, ptr %r21
  %r67 = icmp ne ptr %r66, %r65
  br i1 %r67, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r66)
  br label %arc_s_15
arc_s_15:
  %r68 = load ptr, ptr %r19
  %r69 = icmp ne ptr %r68, %r65
  br i1 %r69, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r68)
  br label %arc_s_17
arc_s_17:
  %r70 = load ptr, ptr %r16
  %r71 = icmp ne ptr %r70, %r65
  br i1 %r71, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r70)
  br label %arc_s_19
arc_s_19:
  %r72 = load ptr, ptr %r4
  %r73 = icmp ne ptr %r72, %r65
  br i1 %r73, label %arc_d_20, label %arc_s_21
arc_d_20:
  call void @bs_dec_rc(ptr %r72)
  br label %arc_s_21
arc_s_21:
  ret ptr %r65
}

define internal ptr @bs_fn_boundaries_main_bs_parse_lockfile(ptr %arg_lock_text) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r11 = alloca i64
  %r12 = alloca ptr
  %r20 = alloca ptr
  %r21 = alloca i1
  %r29 = alloca i64
  %r33 = alloca i64
  %r36 = alloca i64
  %r37 = alloca i1
  %r44 = alloca i64
  %r49 = alloca ptr
  %r59 = alloca ptr
  store ptr %arg_lock_text, ptr %r1
  %r2 = call ptr @bs_map_new()
  store ptr %r2, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = call ptr @bs_str_lines(ptr %r4)
  %r6 = getelementptr inbounds i8, ptr %r5, i64 12
  %r7 = load i32, ptr %r6
  %r8 = zext i32 %r7 to i64
  %r9 = getelementptr inbounds i8, ptr %r5, i64 24
  %r10 = load ptr, ptr %r9
  store i64 0, ptr %r11
  br label %f_c_1
f_c_1:
  %r13 = load i64, ptr %r11
  %r14 = icmp slt i64 %r13, %r8
  br i1 %r14, label %f_b_2, label %f_e_4
f_b_2:
  %r15 = getelementptr inbounds i64, ptr %r10, i64 %r13
  %r16 = load i64, ptr %r15
  %r17 = inttoptr i64 %r16 to ptr
  store ptr %r17, ptr %r12
  %r18 = load ptr, ptr %r12
  %r19 = call ptr @bs_str_trim(ptr %r18)
  store ptr %r19, ptr %r20
  %r22 = load ptr, ptr %r20
  %r23 = call i8 @bs_str_eq(ptr %r22, ptr @.str_4)
  %r24 = icmp ne i8 %r23, 0
  store i1 %r24, ptr %r21
  br i1 %r24, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r25 = load ptr, ptr %r20
  %r26 = call i8 @bs_str_starts_with(ptr %r25, ptr @.str_36)
  %r27 = icmp ne i8 %r26, 0
  store i1 %r27, ptr %r21
  br label %sc_end_6
sc_end_6:
  %r28 = load i1, ptr %r21
  store i64 0, ptr %r29
  br i1 %r28, label %if_t_7, label %if_e_8
if_t_7:
  br label %f_s_3
if_e_8:
  br label %if_x_9
if_x_9:
  %r30 = load i64, ptr %r29
  %r31 = load ptr, ptr %r20
  %r32 = call i64 @bs_str_index_of(ptr %r31, ptr @.str_37)
  store i64 %r32, ptr %r33
  %r34 = load ptr, ptr %r20
  %r35 = call i64 @bs_str_index_of(ptr %r34, ptr @.str_38)
  store i64 %r35, ptr %r36
  %r38 = load i64, ptr %r33
  %r39 = icmp sgt i64 %r38, 0
  store i1 %r39, ptr %r37
  br i1 %r39, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r40 = load i64, ptr %r36
  %r41 = load i64, ptr %r33
  %r42 = icmp sgt i64 %r40, %r41
  store i1 %r42, ptr %r37
  br label %sc_end_11
sc_end_11:
  %r43 = load i1, ptr %r37
  store i64 0, ptr %r44
  br i1 %r43, label %if_t_12, label %if_e_13
if_t_12:
  %r45 = load ptr, ptr %r20
  %r46 = load i64, ptr %r33
  %r47 = call ptr @bs_str_slice(ptr %r45, i64 0, i64 %r46)
  %r48 = call ptr @bs_str_trim(ptr %r47)
  store ptr %r48, ptr %r49
  %r50 = load ptr, ptr %r20
  %r51 = load i64, ptr %r36
  %r52 = add i64 %r51, 7
  %r53 = load ptr, ptr %r20
  %r54 = getelementptr inbounds i8, ptr %r53, i64 12
  %r55 = load i32, ptr %r54
  %r56 = zext i32 %r55 to i64
  %r57 = call ptr @bs_str_slice(ptr %r50, i64 %r52, i64 %r56)
  %r58 = call ptr @bs_str_trim(ptr %r57)
  store ptr %r58, ptr %r59
  %r60 = load ptr, ptr %r3
  %r61 = load ptr, ptr %r49
  %r62 = load ptr, ptr %r59
  call void @bs_inc_rc(ptr %r62)
  %r63 = ptrtoint ptr %r62 to i64
  %r64 = call ptr @bs_map_set_mut(ptr %r60, ptr %r61, i64 %r63)
  store ptr %r64, ptr %r3
  %r65 = load ptr, ptr %r59
  call void @bs_dec_rc(ptr %r65)
  %r66 = load ptr, ptr %r49
  call void @bs_dec_rc(ptr %r66)
  store i64 0, ptr %r44
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r67 = load i64, ptr %r44
  %r68 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r68)
  br label %f_s_3
f_s_3:
  %r69 = add i64 %r13, 1
  store i64 %r69, ptr %r11
  br label %f_c_1
f_e_4:
  %r70 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r70)
  %r71 = load ptr, ptr %r3
  %r72 = icmp ne ptr %r71, %r70
  br i1 %r72, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r71)
  br label %arc_s_16
arc_s_16:
  ret ptr %r70
}

define internal ptr @bs_fn_boundaries_main_bs_resolve_dep_dir(ptr %arg_root, ptr %arg_dep_name, ptr %arg_spec, i1 %arg_force_update) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca i1
  %r8 = alloca i64
  %r16 = alloca ptr
  %r17 = alloca i1
  %r25 = alloca i64
  %r43 = alloca i64
  %r50 = alloca ptr
  %r53 = alloca i64
  %r56 = alloca i64
  %r65 = alloca ptr
  %r68 = alloca i64
  %r82 = alloca ptr
  %r86 = alloca ptr
  %r88 = alloca ptr
  %r92 = alloca ptr
  %r95 = alloca ptr
  %r100 = alloca ptr
  %r101 = alloca i1
  %r107 = alloca i64
  %r110 = alloca ptr
  %r113 = alloca i1
  %r122 = alloca i64
  %r144 = alloca ptr
  %r147 = alloca ptr
  %r150 = alloca ptr
  %r151 = alloca i1
  %r159 = alloca i64
  %r174 = alloca ptr
  %r180 = alloca ptr
  %r188 = alloca i1
  %r196 = alloca i64
  %r207 = alloca ptr
  %r213 = alloca ptr
  %r227 = alloca i64
  %r260 = alloca ptr
  %r264 = alloca ptr
  %r272 = alloca i64
  %r273 = alloca ptr
  %r279 = alloca i1
  %r283 = alloca i1
  %r292 = alloca i64
  %r302 = alloca ptr
  %r308 = alloca ptr
  %r316 = alloca i64
  %r319 = alloca ptr
  %r325 = alloca i64
  %r401 = alloca i64
  %r408 = alloca ptr
  %r411 = alloca i64
  %r414 = alloca i64
  %r423 = alloca ptr
  %r426 = alloca i64
  %r439 = alloca ptr
  %r444 = alloca i64
  %r452 = alloca ptr
  %r454 = alloca ptr
  %r458 = alloca ptr
  %r461 = alloca ptr
  %r465 = alloca ptr
  %r466 = alloca i1
  %r472 = alloca i64
  %r490 = alloca ptr
  %r506 = alloca ptr
  %r533 = alloca i64
  %r562 = alloca ptr
  %r567 = alloca i64
  %r584 = alloca ptr
  %r588 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_dep_name, ptr %r2
  store ptr %arg_spec, ptr %r3
  store i1 %arg_force_update, ptr %r4
  %r5 = load ptr, ptr %r3
  %r6 = call i8 @bs_str_starts_with(ptr %r5, ptr @.str_39)
  %r7 = icmp ne i8 %r6, 0
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  %r9 = load ptr, ptr %r3
  %r10 = load ptr, ptr %r3
  %r11 = getelementptr inbounds i8, ptr %r10, i64 12
  %r12 = load i32, ptr %r11
  %r13 = zext i32 %r12 to i64
  %r14 = call ptr @bs_str_slice(ptr %r9, i64 5, i64 %r13)
  %r15 = call ptr @bs_str_trim(ptr %r14)
  store ptr %r15, ptr %r16
  %r18 = load ptr, ptr %r16
  %r19 = call i8 @bs_str_starts_with(ptr %r18, ptr @.str_2)
  %r20 = icmp ne i8 %r19, 0
  store i1 %r20, ptr %r17
  br i1 %r20, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r21 = load ptr, ptr %r16
  %r22 = call i8 @bs_str_contains(ptr %r21, ptr @.str_34)
  %r23 = icmp ne i8 %r22, 0
  store i1 %r23, ptr %r17
  br label %sc_end_5
sc_end_5:
  %r24 = load i1, ptr %r17
  store i64 0, ptr %r25
  br i1 %r24, label %if_t_6, label %if_e_7
if_t_6:
  %r26 = load ptr, ptr %r16
  %r27 = call ptr @bs_fn_boundaries_main_bs_normalize_path(ptr %r26)
  %r28 = load ptr, ptr %r16
  %r29 = icmp ne ptr %r28, %r27
  br i1 %r29, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r28)
  br label %arc_s_10
arc_s_10:
  ret ptr %r27
if_e_7:
  br label %if_x_8
if_x_8:
  %r30 = load i64, ptr %r25
  %r31 = inttoptr i64 %r30 to ptr
  %r32 = load ptr, ptr %r1
  %r33 = load ptr, ptr %r16
  %r34 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r32, ptr %r33)
  %r35 = call ptr @bs_fn_boundaries_main_bs_normalize_path(ptr %r34)
  %r36 = load ptr, ptr %r16
  %r37 = icmp ne ptr %r36, %r35
  br i1 %r37, label %arc_d_11, label %arc_s_12
arc_d_11:
  call void @bs_dec_rc(ptr %r36)
  br label %arc_s_12
arc_s_12:
  ret ptr %r35
if_e_2:
  br label %if_x_3
if_x_3:
  %r38 = load i64, ptr %r8
  %r39 = inttoptr i64 %r38 to ptr
  %r40 = load ptr, ptr %r3
  %r41 = call i8 @bs_str_starts_with(ptr %r40, ptr @.str_40)
  %r42 = icmp ne i8 %r41, 0
  store i64 0, ptr %r43
  br i1 %r42, label %if_t_13, label %if_e_14
if_t_13:
  %r44 = load ptr, ptr %r3
  %r45 = load ptr, ptr %r3
  %r46 = getelementptr inbounds i8, ptr %r45, i64 12
  %r47 = load i32, ptr %r46
  %r48 = zext i32 %r47 to i64
  %r49 = call ptr @bs_str_slice(ptr %r44, i64 4, i64 %r48)
  store ptr %r49, ptr %r50
  %r51 = load ptr, ptr %r50
  %r52 = call i64 @bs_str_index_of(ptr %r51, ptr @.str_36)
  store i64 %r52, ptr %r53
  %r54 = load i64, ptr %r53
  %r55 = icmp sge i64 %r54, 0
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_16, label %if_e_17
if_t_16:
  %r57 = load ptr, ptr %r50
  %r58 = load i64, ptr %r53
  %r59 = call ptr @bs_str_slice(ptr %r57, i64 0, i64 %r58)
  %r60 = ptrtoint ptr %r59 to i64
  store i64 %r60, ptr %r56
  br label %if_x_18
if_e_17:
  %r61 = load ptr, ptr %r50
  call void @bs_inc_rc(ptr %r61)
  %r62 = ptrtoint ptr %r61 to i64
  store i64 %r62, ptr %r56
  br label %if_x_18
if_x_18:
  %r63 = load i64, ptr %r56
  %r64 = inttoptr i64 %r63 to ptr
  store ptr %r64, ptr %r65
  call void @bs_inc_rc(ptr %r64)
  %r66 = load i64, ptr %r53
  %r67 = icmp sge i64 %r66, 0
  store i64 0, ptr %r68
  br i1 %r67, label %if_t_19, label %if_e_20
if_t_19:
  %r69 = load ptr, ptr %r50
  %r70 = load i64, ptr %r53
  %r71 = add i64 %r70, 1
  %r72 = load ptr, ptr %r50
  %r73 = getelementptr inbounds i8, ptr %r72, i64 12
  %r74 = load i32, ptr %r73
  %r75 = zext i32 %r74 to i64
  %r76 = call ptr @bs_str_slice(ptr %r69, i64 %r71, i64 %r75)
  %r77 = call ptr @bs_str_trim(ptr %r76)
  %r78 = ptrtoint ptr %r77 to i64
  store i64 %r78, ptr %r68
  br label %if_x_21
if_e_20:
  %r79 = ptrtoint ptr @.str_4 to i64
  store i64 %r79, ptr %r68
  br label %if_x_21
if_x_21:
  %r80 = load i64, ptr %r68
  %r81 = inttoptr i64 %r80 to ptr
  store ptr %r81, ptr %r82
  call void @bs_inc_rc(ptr %r81)
  %r83 = load ptr, ptr %r65
  %r84 = call ptr @bs_sha256(ptr %r83)
  %r85 = call ptr @bs_str_slice(ptr %r84, i64 0, i64 12)
  store ptr %r85, ptr %r86
  %r87 = call ptr @bs_fn_boundaries_main_bs_find_pkg_cache_dir()
  store ptr %r87, ptr %r88
  %r89 = load ptr, ptr %r88
  %r90 = load ptr, ptr %r2
  %r91 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r89, ptr %r90)
  store ptr %r91, ptr %r92
  %r93 = load ptr, ptr %r92
  %r94 = call ptr @bs_fs_mkdir(ptr %r93)
  store ptr %r94, ptr %r95
  %r96 = load ptr, ptr %r92
  %r97 = load ptr, ptr %r86
  %r98 = call ptr @bs_str_concat(ptr @.str_41, ptr %r97)
  %r99 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r96, ptr %r98)
  store ptr %r99, ptr %r100
  %r102 = load i1, ptr %r4
  store i1 %r102, ptr %r101
  br i1 %r102, label %sc_rhs_22, label %sc_end_23
sc_rhs_22:
  %r103 = load ptr, ptr %r100
  %r104 = call i8 @bs_fs_is_dir(ptr %r103)
  %r105 = icmp ne i8 %r104, 0
  store i1 %r105, ptr %r101
  br label %sc_end_23
sc_end_23:
  %r106 = load i1, ptr %r101
  store i64 0, ptr %r107
  br i1 %r106, label %if_t_24, label %if_e_25
if_t_24:
  %r108 = load ptr, ptr %r100
  %r109 = call ptr @bs_fs_remove(ptr %r108)
  store ptr %r109, ptr %r110
  %r111 = load ptr, ptr %r110
  call void @bs_dec_rc(ptr %r111)
  store i64 0, ptr %r107
  br label %if_x_26
if_e_25:
  br label %if_x_26
if_x_26:
  %r112 = load i64, ptr %r107
  %r114 = load ptr, ptr %r100
  %r115 = call i8 @bs_fs_is_dir(ptr %r114)
  %r116 = icmp ne i8 %r115, 0
  store i1 %r116, ptr %r113
  br i1 %r116, label %sc_rhs_27, label %sc_end_28
sc_rhs_27:
  %r117 = load ptr, ptr %r100
  %r118 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r117, ptr @.str_33)
  %r119 = call i8 @bs_fs_is_dir(ptr %r118)
  %r120 = icmp ne i8 %r119, 0
  store i1 %r120, ptr %r113
  br label %sc_end_28
sc_end_28:
  %r121 = load i1, ptr %r113
  store i64 0, ptr %r122
  br i1 %r121, label %if_t_29, label %if_e_30
if_t_29:
  %r123 = load ptr, ptr %r100
  call void @bs_inc_rc(ptr %r123)
  %r124 = load ptr, ptr %r100
  %r125 = icmp ne ptr %r124, %r123
  br i1 %r125, label %arc_d_32, label %arc_s_33
arc_d_32:
  call void @bs_dec_rc(ptr %r124)
  br label %arc_s_33
arc_s_33:
  %r126 = load ptr, ptr %r95
  %r127 = icmp ne ptr %r126, %r123
  br i1 %r127, label %arc_d_34, label %arc_s_35
arc_d_34:
  call void @bs_dec_rc(ptr %r126)
  br label %arc_s_35
arc_s_35:
  %r128 = load ptr, ptr %r92
  %r129 = icmp ne ptr %r128, %r123
  br i1 %r129, label %arc_d_36, label %arc_s_37
arc_d_36:
  call void @bs_dec_rc(ptr %r128)
  br label %arc_s_37
arc_s_37:
  %r130 = load ptr, ptr %r88
  %r131 = icmp ne ptr %r130, %r123
  br i1 %r131, label %arc_d_38, label %arc_s_39
arc_d_38:
  call void @bs_dec_rc(ptr %r130)
  br label %arc_s_39
arc_s_39:
  %r132 = load ptr, ptr %r86
  %r133 = icmp ne ptr %r132, %r123
  br i1 %r133, label %arc_d_40, label %arc_s_41
arc_d_40:
  call void @bs_dec_rc(ptr %r132)
  br label %arc_s_41
arc_s_41:
  %r134 = load ptr, ptr %r82
  %r135 = icmp ne ptr %r134, %r123
  br i1 %r135, label %arc_d_42, label %arc_s_43
arc_d_42:
  call void @bs_dec_rc(ptr %r134)
  br label %arc_s_43
arc_s_43:
  %r136 = load ptr, ptr %r65
  %r137 = icmp ne ptr %r136, %r123
  br i1 %r137, label %arc_d_44, label %arc_s_45
arc_d_44:
  call void @bs_dec_rc(ptr %r136)
  br label %arc_s_45
arc_s_45:
  %r138 = load ptr, ptr %r50
  %r139 = icmp ne ptr %r138, %r123
  br i1 %r139, label %arc_d_46, label %arc_s_47
arc_d_46:
  call void @bs_dec_rc(ptr %r138)
  br label %arc_s_47
arc_s_47:
  ret ptr %r123
if_e_30:
  br label %if_x_31
if_x_31:
  %r140 = load i64, ptr %r122
  %r141 = inttoptr i64 %r140 to ptr
  %r142 = load ptr, ptr %r100
  %r143 = call ptr @bs_fs_mkdir(ptr %r142)
  store ptr %r143, ptr %r144
  %r145 = load ptr, ptr %r100
  %r146 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r145, ptr @.str_42)
  store ptr %r146, ptr %r147
  %r148 = trunc i64 0 to i32
  %r149 = call ptr @bs_alloc(i32 2, i32 %r148, i64 0)
  store ptr %r149, ptr %r150
  %r152 = load ptr, ptr %r65
  %r153 = call i8 @bs_str_starts_with(ptr %r152, ptr @.str_43)
  %r154 = icmp ne i8 %r153, 0
  store i1 %r154, ptr %r151
  br i1 %r154, label %sc_end_49, label %sc_rhs_48
sc_rhs_48:
  %r155 = load ptr, ptr %r65
  %r156 = call i8 @bs_str_starts_with(ptr %r155, ptr @.str_44)
  %r157 = icmp ne i8 %r156, 0
  store i1 %r157, ptr %r151
  br label %sc_end_49
sc_end_49:
  %r158 = load i1, ptr %r151
  store i64 0, ptr %r159
  br i1 %r158, label %if_t_50, label %if_e_51
if_t_50:
  %r160 = call ptr @bs_list_alloc(i64 4)
  %r161 = getelementptr inbounds i8, ptr %r160, i64 24
  %r162 = load ptr, ptr %r161
  call void @bs_inc_rc(ptr @.str_46)
  %r163 = ptrtoint ptr @.str_46 to i64
  %r164 = getelementptr inbounds i64, ptr %r162, i64 0
  store i64 %r163, ptr %r164
  %r165 = load ptr, ptr %r65
  call void @bs_inc_rc(ptr %r165)
  %r166 = ptrtoint ptr %r165 to i64
  %r167 = getelementptr inbounds i64, ptr %r162, i64 1
  store i64 %r166, ptr %r167
  call void @bs_inc_rc(ptr @.str_47)
  %r168 = ptrtoint ptr @.str_47 to i64
  %r169 = getelementptr inbounds i64, ptr %r162, i64 2
  store i64 %r168, ptr %r169
  %r170 = load ptr, ptr %r147
  call void @bs_inc_rc(ptr %r170)
  %r171 = ptrtoint ptr %r170 to i64
  %r172 = getelementptr inbounds i64, ptr %r162, i64 3
  store i64 %r171, ptr %r172
  %r173 = call ptr @bs_proc_exec(ptr @.str_45, ptr %r160)
  store ptr %r173, ptr %r174
  %r175 = load ptr, ptr %r147
  %r176 = call ptr @bs_fs_read_bytes(ptr %r175)
  %r177 = getelementptr inbounds i8, ptr %r176, i64 16
  %r178 = load i64, ptr %r177
  %r179 = icmp eq i64 %r178, 0
  br i1 %r179, label %coal_fb_53, label %coal_ok_54
coal_fb_53:
  %r181 = trunc i64 0 to i32
  %r182 = call ptr @bs_alloc(i32 2, i32 %r181, i64 0)
  store ptr %r182, ptr %r180
  br label %coal_end_55
coal_ok_54:
  %r183 = getelementptr inbounds i8, ptr %r176, i64 24
  %r184 = load i64, ptr %r183
  %r185 = inttoptr i64 %r184 to ptr
  store ptr %r185, ptr %r180
  br label %coal_end_55
coal_end_55:
  %r186 = load ptr, ptr %r180
  call void @bs_inc_rc(ptr %r186)
  store ptr %r186, ptr %r150
  %r187 = load ptr, ptr %r174
  call void @bs_dec_rc(ptr %r187)
  store i64 0, ptr %r159
  br label %if_x_52
if_e_51:
  %r189 = load ptr, ptr %r65
  %r190 = call i8 @bs_str_starts_with(ptr %r189, ptr @.str_2)
  %r191 = icmp ne i8 %r190, 0
  store i1 %r191, ptr %r188
  br i1 %r191, label %sc_end_57, label %sc_rhs_56
sc_rhs_56:
  %r192 = load ptr, ptr %r65
  %r193 = call i8 @bs_str_contains(ptr %r192, ptr @.str_34)
  %r194 = icmp ne i8 %r193, 0
  store i1 %r194, ptr %r188
  br label %sc_end_57
sc_end_57:
  %r195 = load i1, ptr %r188
  store i64 0, ptr %r196
  br i1 %r195, label %if_t_58, label %if_e_59
if_t_58:
  %r197 = load ptr, ptr %r65
  %r198 = call ptr @bs_fn_boundaries_main_bs_normalize_path(ptr %r197)
  %r199 = ptrtoint ptr %r198 to i64
  store i64 %r199, ptr %r196
  br label %if_x_60
if_e_59:
  %r200 = load ptr, ptr %r1
  %r201 = load ptr, ptr %r65
  %r202 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r200, ptr %r201)
  %r203 = call ptr @bs_fn_boundaries_main_bs_normalize_path(ptr %r202)
  %r204 = ptrtoint ptr %r203 to i64
  store i64 %r204, ptr %r196
  br label %if_x_60
if_x_60:
  %r205 = load i64, ptr %r196
  %r206 = inttoptr i64 %r205 to ptr
  store ptr %r206, ptr %r207
  call void @bs_inc_rc(ptr %r206)
  %r208 = load ptr, ptr %r207
  %r209 = call ptr @bs_fs_read_bytes(ptr %r208)
  %r210 = getelementptr inbounds i8, ptr %r209, i64 16
  %r211 = load i64, ptr %r210
  %r212 = icmp eq i64 %r211, 0
  br i1 %r212, label %coal_fb_61, label %coal_ok_62
coal_fb_61:
  %r214 = trunc i64 0 to i32
  %r215 = call ptr @bs_alloc(i32 2, i32 %r214, i64 0)
  store ptr %r215, ptr %r213
  br label %coal_end_63
coal_ok_62:
  %r216 = getelementptr inbounds i8, ptr %r209, i64 24
  %r217 = load i64, ptr %r216
  %r218 = inttoptr i64 %r217 to ptr
  store ptr %r218, ptr %r213
  br label %coal_end_63
coal_end_63:
  %r219 = load ptr, ptr %r213
  call void @bs_inc_rc(ptr %r219)
  store ptr %r219, ptr %r150
  %r220 = load ptr, ptr %r207
  call void @bs_dec_rc(ptr %r220)
  store i64 0, ptr %r159
  br label %if_x_52
if_x_52:
  %r221 = load i64, ptr %r159
  %r222 = load ptr, ptr %r150
  %r223 = getelementptr inbounds i8, ptr %r222, i64 12
  %r224 = load i32, ptr %r223
  %r225 = zext i32 %r224 to i64
  %r226 = icmp eq i64 %r225, 0
  store i64 0, ptr %r227
  br i1 %r226, label %if_t_64, label %if_e_65
if_t_64:
  %r228 = load ptr, ptr %r2
  %r229 = call ptr @bs_str_concat(ptr @.str_48, ptr %r228)
  %r230 = call ptr @bs_str_concat(ptr %r229, ptr @.str_49)
  %r231 = load ptr, ptr %r65
  %r232 = call ptr @bs_str_concat(ptr %r230, ptr %r231)
  %r233 = call ptr @bs_str_concat(ptr %r232, ptr @.str_50)
  call void @bs_cli_print(ptr %r233)
  %r234 = load ptr, ptr %r150
  %r235 = icmp ne ptr %r234, @.str_4
  br i1 %r235, label %arc_d_67, label %arc_s_68
arc_d_67:
  call void @bs_dec_rc(ptr %r234)
  br label %arc_s_68
arc_s_68:
  %r236 = load ptr, ptr %r147
  %r237 = icmp ne ptr %r236, @.str_4
  br i1 %r237, label %arc_d_69, label %arc_s_70
arc_d_69:
  call void @bs_dec_rc(ptr %r236)
  br label %arc_s_70
arc_s_70:
  %r238 = load ptr, ptr %r144
  %r239 = icmp ne ptr %r238, @.str_4
  br i1 %r239, label %arc_d_71, label %arc_s_72
arc_d_71:
  call void @bs_dec_rc(ptr %r238)
  br label %arc_s_72
arc_s_72:
  %r240 = load ptr, ptr %r100
  %r241 = icmp ne ptr %r240, @.str_4
  br i1 %r241, label %arc_d_73, label %arc_s_74
arc_d_73:
  call void @bs_dec_rc(ptr %r240)
  br label %arc_s_74
arc_s_74:
  %r242 = load ptr, ptr %r95
  %r243 = icmp ne ptr %r242, @.str_4
  br i1 %r243, label %arc_d_75, label %arc_s_76
arc_d_75:
  call void @bs_dec_rc(ptr %r242)
  br label %arc_s_76
arc_s_76:
  %r244 = load ptr, ptr %r92
  %r245 = icmp ne ptr %r244, @.str_4
  br i1 %r245, label %arc_d_77, label %arc_s_78
arc_d_77:
  call void @bs_dec_rc(ptr %r244)
  br label %arc_s_78
arc_s_78:
  %r246 = load ptr, ptr %r88
  %r247 = icmp ne ptr %r246, @.str_4
  br i1 %r247, label %arc_d_79, label %arc_s_80
arc_d_79:
  call void @bs_dec_rc(ptr %r246)
  br label %arc_s_80
arc_s_80:
  %r248 = load ptr, ptr %r86
  %r249 = icmp ne ptr %r248, @.str_4
  br i1 %r249, label %arc_d_81, label %arc_s_82
arc_d_81:
  call void @bs_dec_rc(ptr %r248)
  br label %arc_s_82
arc_s_82:
  %r250 = load ptr, ptr %r82
  %r251 = icmp ne ptr %r250, @.str_4
  br i1 %r251, label %arc_d_83, label %arc_s_84
arc_d_83:
  call void @bs_dec_rc(ptr %r250)
  br label %arc_s_84
arc_s_84:
  %r252 = load ptr, ptr %r65
  %r253 = icmp ne ptr %r252, @.str_4
  br i1 %r253, label %arc_d_85, label %arc_s_86
arc_d_85:
  call void @bs_dec_rc(ptr %r252)
  br label %arc_s_86
arc_s_86:
  %r254 = load ptr, ptr %r50
  %r255 = icmp ne ptr %r254, @.str_4
  br i1 %r255, label %arc_d_87, label %arc_s_88
arc_d_87:
  call void @bs_dec_rc(ptr %r254)
  br label %arc_s_88
arc_s_88:
  ret ptr @.str_4
if_e_65:
  br label %if_x_66
if_x_66:
  %r256 = load i64, ptr %r227
  %r257 = inttoptr i64 %r256 to ptr
  %r258 = load ptr, ptr %r150
  %r259 = call ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr %r258)
  store ptr %r259, ptr %r260
  %r261 = load ptr, ptr %r100
  %r262 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r261, ptr @.str_33)
  %r263 = call ptr @bs_fs_mkdir(ptr %r262)
  store ptr %r263, ptr %r264
  %r265 = load ptr, ptr %r260
  %r266 = call ptr @bs_map_keys(ptr %r265)
  %r267 = getelementptr inbounds i8, ptr %r266, i64 12
  %r268 = load i32, ptr %r267
  %r269 = zext i32 %r268 to i64
  %r270 = getelementptr inbounds i8, ptr %r266, i64 24
  %r271 = load ptr, ptr %r270
  store i64 0, ptr %r272
  br label %f_c_89
f_c_89:
  %r274 = load i64, ptr %r272
  %r275 = icmp slt i64 %r274, %r269
  br i1 %r275, label %f_b_90, label %f_e_92
f_b_90:
  %r276 = getelementptr inbounds i64, ptr %r271, i64 %r274
  %r277 = load i64, ptr %r276
  %r278 = inttoptr i64 %r277 to ptr
  store ptr %r278, ptr %r273
  %r280 = load ptr, ptr %r273
  %r281 = call i8 @bs_str_eq(ptr %r280, ptr @.str_51)
  %r282 = icmp ne i8 %r281, 0
  store i1 %r282, ptr %r279
  br i1 %r282, label %sc_end_94, label %sc_rhs_93
sc_rhs_93:
  %r284 = load ptr, ptr %r273
  %r285 = call i8 @bs_str_starts_with(ptr %r284, ptr @.str_52)
  %r286 = icmp ne i8 %r285, 0
  store i1 %r286, ptr %r283
  br i1 %r286, label %sc_rhs_95, label %sc_end_96
sc_rhs_95:
  %r287 = load ptr, ptr %r273
  %r288 = call i8 @bs_str_ends_with(ptr %r287, ptr @.str_13)
  %r289 = icmp ne i8 %r288, 0
  store i1 %r289, ptr %r283
  br label %sc_end_96
sc_end_96:
  %r290 = load i1, ptr %r283
  store i1 %r290, ptr %r279
  br label %sc_end_94
sc_end_94:
  %r291 = load i1, ptr %r279
  store i64 0, ptr %r292
  br i1 %r291, label %if_t_97, label %if_e_98
if_t_97:
  %r293 = load ptr, ptr %r100
  %r294 = load ptr, ptr %r273
  %r295 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r293, ptr %r294)
  %r296 = load ptr, ptr %r260
  %r297 = load ptr, ptr %r273
  %r298 = call ptr @bs_map_get(ptr %r296, ptr %r297)
  %r299 = getelementptr inbounds i8, ptr %r298, i64 16
  %r300 = load i64, ptr %r299
  %r301 = icmp eq i64 %r300, 0
  br i1 %r301, label %coal_fb_100, label %coal_ok_101
coal_fb_100:
  store ptr @.str_4, ptr %r302
  br label %coal_end_102
coal_ok_101:
  %r303 = getelementptr inbounds i8, ptr %r298, i64 24
  %r304 = load i64, ptr %r303
  %r305 = inttoptr i64 %r304 to ptr
  store ptr %r305, ptr %r302
  br label %coal_end_102
coal_end_102:
  %r306 = load ptr, ptr %r302
  %r307 = call ptr @bs_fs_write(ptr %r295, ptr %r306)
  store ptr %r307, ptr %r308
  %r309 = load ptr, ptr %r308
  call void @bs_dec_rc(ptr %r309)
  store i64 0, ptr %r292
  br label %if_x_99
if_e_98:
  br label %if_x_99
if_x_99:
  %r310 = load i64, ptr %r292
  br label %f_s_91
f_s_91:
  %r311 = add i64 %r274, 1
  store i64 %r311, ptr %r272
  br label %f_c_89
f_e_92:
  %r312 = load ptr, ptr %r82
  %r313 = call i8 @bs_str_eq(ptr %r312, ptr @.str_4)
  %r314 = icmp ne i8 %r313, 0
  %r315 = xor i1 %r314, true
  store i64 0, ptr %r316
  br i1 %r315, label %if_t_103, label %if_e_104
if_t_103:
  %r317 = load ptr, ptr %r100
  %r318 = call ptr @bs_fn_boundaries_main_bs_hash_dep_core(ptr %r317)
  store ptr %r318, ptr %r319
  %r320 = load ptr, ptr %r319
  %r321 = load ptr, ptr %r82
  %r322 = call i8 @bs_str_eq(ptr %r320, ptr %r321)
  %r323 = icmp ne i8 %r322, 0
  %r324 = xor i1 %r323, true
  store i64 0, ptr %r325
  br i1 %r324, label %if_t_106, label %if_e_107
if_t_106:
  %r326 = load ptr, ptr %r2
  %r327 = call ptr @bs_str_concat(ptr @.str_53, ptr %r326)
  %r328 = call ptr @bs_str_concat(ptr %r327, ptr @.str_54)
  %r329 = load ptr, ptr %r82
  %r330 = call ptr @bs_str_concat(ptr %r328, ptr %r329)
  %r331 = call ptr @bs_str_concat(ptr %r330, ptr @.str_55)
  %r332 = load ptr, ptr %r319
  %r333 = call ptr @bs_str_concat(ptr %r331, ptr %r332)
  call void @bs_cli_print(ptr %r333)
  %r334 = load ptr, ptr %r319
  %r335 = icmp ne ptr %r334, @.str_4
  br i1 %r335, label %arc_d_109, label %arc_s_110
arc_d_109:
  call void @bs_dec_rc(ptr %r334)
  br label %arc_s_110
arc_s_110:
  %r336 = load ptr, ptr %r264
  %r337 = icmp ne ptr %r336, @.str_4
  br i1 %r337, label %arc_d_111, label %arc_s_112
arc_d_111:
  call void @bs_dec_rc(ptr %r336)
  br label %arc_s_112
arc_s_112:
  %r338 = load ptr, ptr %r260
  %r339 = icmp ne ptr %r338, @.str_4
  br i1 %r339, label %arc_d_113, label %arc_s_114
arc_d_113:
  call void @bs_dec_rc(ptr %r338)
  br label %arc_s_114
arc_s_114:
  %r340 = load ptr, ptr %r150
  %r341 = icmp ne ptr %r340, @.str_4
  br i1 %r341, label %arc_d_115, label %arc_s_116
arc_d_115:
  call void @bs_dec_rc(ptr %r340)
  br label %arc_s_116
arc_s_116:
  %r342 = load ptr, ptr %r147
  %r343 = icmp ne ptr %r342, @.str_4
  br i1 %r343, label %arc_d_117, label %arc_s_118
arc_d_117:
  call void @bs_dec_rc(ptr %r342)
  br label %arc_s_118
arc_s_118:
  %r344 = load ptr, ptr %r144
  %r345 = icmp ne ptr %r344, @.str_4
  br i1 %r345, label %arc_d_119, label %arc_s_120
arc_d_119:
  call void @bs_dec_rc(ptr %r344)
  br label %arc_s_120
arc_s_120:
  %r346 = load ptr, ptr %r100
  %r347 = icmp ne ptr %r346, @.str_4
  br i1 %r347, label %arc_d_121, label %arc_s_122
arc_d_121:
  call void @bs_dec_rc(ptr %r346)
  br label %arc_s_122
arc_s_122:
  %r348 = load ptr, ptr %r95
  %r349 = icmp ne ptr %r348, @.str_4
  br i1 %r349, label %arc_d_123, label %arc_s_124
arc_d_123:
  call void @bs_dec_rc(ptr %r348)
  br label %arc_s_124
arc_s_124:
  %r350 = load ptr, ptr %r92
  %r351 = icmp ne ptr %r350, @.str_4
  br i1 %r351, label %arc_d_125, label %arc_s_126
arc_d_125:
  call void @bs_dec_rc(ptr %r350)
  br label %arc_s_126
arc_s_126:
  %r352 = load ptr, ptr %r88
  %r353 = icmp ne ptr %r352, @.str_4
  br i1 %r353, label %arc_d_127, label %arc_s_128
arc_d_127:
  call void @bs_dec_rc(ptr %r352)
  br label %arc_s_128
arc_s_128:
  %r354 = load ptr, ptr %r86
  %r355 = icmp ne ptr %r354, @.str_4
  br i1 %r355, label %arc_d_129, label %arc_s_130
arc_d_129:
  call void @bs_dec_rc(ptr %r354)
  br label %arc_s_130
arc_s_130:
  %r356 = load ptr, ptr %r82
  %r357 = icmp ne ptr %r356, @.str_4
  br i1 %r357, label %arc_d_131, label %arc_s_132
arc_d_131:
  call void @bs_dec_rc(ptr %r356)
  br label %arc_s_132
arc_s_132:
  %r358 = load ptr, ptr %r65
  %r359 = icmp ne ptr %r358, @.str_4
  br i1 %r359, label %arc_d_133, label %arc_s_134
arc_d_133:
  call void @bs_dec_rc(ptr %r358)
  br label %arc_s_134
arc_s_134:
  %r360 = load ptr, ptr %r50
  %r361 = icmp ne ptr %r360, @.str_4
  br i1 %r361, label %arc_d_135, label %arc_s_136
arc_d_135:
  call void @bs_dec_rc(ptr %r360)
  br label %arc_s_136
arc_s_136:
  ret ptr @.str_4
if_e_107:
  br label %if_x_108
if_x_108:
  %r362 = load i64, ptr %r325
  %r363 = inttoptr i64 %r362 to ptr
  call void @bs_inc_rc(ptr %r363)
  %r364 = load ptr, ptr %r319
  %r365 = icmp ne ptr %r364, %r363
  br i1 %r365, label %arc_d_137, label %arc_s_138
arc_d_137:
  call void @bs_dec_rc(ptr %r364)
  br label %arc_s_138
arc_s_138:
  %r366 = ptrtoint ptr %r363 to i64
  store i64 %r366, ptr %r316
  br label %if_x_105
if_e_104:
  br label %if_x_105
if_x_105:
  %r367 = load i64, ptr %r316
  %r368 = inttoptr i64 %r367 to ptr
  %r369 = load ptr, ptr %r100
  call void @bs_inc_rc(ptr %r369)
  %r370 = load ptr, ptr %r264
  %r371 = icmp ne ptr %r370, %r369
  br i1 %r371, label %arc_d_139, label %arc_s_140
arc_d_139:
  call void @bs_dec_rc(ptr %r370)
  br label %arc_s_140
arc_s_140:
  %r372 = load ptr, ptr %r260
  %r373 = icmp ne ptr %r372, %r369
  br i1 %r373, label %arc_d_141, label %arc_s_142
arc_d_141:
  call void @bs_dec_rc(ptr %r372)
  br label %arc_s_142
arc_s_142:
  %r374 = load ptr, ptr %r150
  %r375 = icmp ne ptr %r374, %r369
  br i1 %r375, label %arc_d_143, label %arc_s_144
arc_d_143:
  call void @bs_dec_rc(ptr %r374)
  br label %arc_s_144
arc_s_144:
  %r376 = load ptr, ptr %r147
  %r377 = icmp ne ptr %r376, %r369
  br i1 %r377, label %arc_d_145, label %arc_s_146
arc_d_145:
  call void @bs_dec_rc(ptr %r376)
  br label %arc_s_146
arc_s_146:
  %r378 = load ptr, ptr %r144
  %r379 = icmp ne ptr %r378, %r369
  br i1 %r379, label %arc_d_147, label %arc_s_148
arc_d_147:
  call void @bs_dec_rc(ptr %r378)
  br label %arc_s_148
arc_s_148:
  %r380 = load ptr, ptr %r100
  %r381 = icmp ne ptr %r380, %r369
  br i1 %r381, label %arc_d_149, label %arc_s_150
arc_d_149:
  call void @bs_dec_rc(ptr %r380)
  br label %arc_s_150
arc_s_150:
  %r382 = load ptr, ptr %r95
  %r383 = icmp ne ptr %r382, %r369
  br i1 %r383, label %arc_d_151, label %arc_s_152
arc_d_151:
  call void @bs_dec_rc(ptr %r382)
  br label %arc_s_152
arc_s_152:
  %r384 = load ptr, ptr %r92
  %r385 = icmp ne ptr %r384, %r369
  br i1 %r385, label %arc_d_153, label %arc_s_154
arc_d_153:
  call void @bs_dec_rc(ptr %r384)
  br label %arc_s_154
arc_s_154:
  %r386 = load ptr, ptr %r88
  %r387 = icmp ne ptr %r386, %r369
  br i1 %r387, label %arc_d_155, label %arc_s_156
arc_d_155:
  call void @bs_dec_rc(ptr %r386)
  br label %arc_s_156
arc_s_156:
  %r388 = load ptr, ptr %r86
  %r389 = icmp ne ptr %r388, %r369
  br i1 %r389, label %arc_d_157, label %arc_s_158
arc_d_157:
  call void @bs_dec_rc(ptr %r388)
  br label %arc_s_158
arc_s_158:
  %r390 = load ptr, ptr %r82
  %r391 = icmp ne ptr %r390, %r369
  br i1 %r391, label %arc_d_159, label %arc_s_160
arc_d_159:
  call void @bs_dec_rc(ptr %r390)
  br label %arc_s_160
arc_s_160:
  %r392 = load ptr, ptr %r65
  %r393 = icmp ne ptr %r392, %r369
  br i1 %r393, label %arc_d_161, label %arc_s_162
arc_d_161:
  call void @bs_dec_rc(ptr %r392)
  br label %arc_s_162
arc_s_162:
  %r394 = load ptr, ptr %r50
  %r395 = icmp ne ptr %r394, %r369
  br i1 %r395, label %arc_d_163, label %arc_s_164
arc_d_163:
  call void @bs_dec_rc(ptr %r394)
  br label %arc_s_164
arc_s_164:
  ret ptr %r369
if_e_14:
  br label %if_x_15
if_x_15:
  %r396 = load i64, ptr %r43
  %r397 = inttoptr i64 %r396 to ptr
  %r398 = load ptr, ptr %r3
  %r399 = call i8 @bs_str_starts_with(ptr %r398, ptr @.str_56)
  %r400 = icmp ne i8 %r399, 0
  store i64 0, ptr %r401
  br i1 %r400, label %if_t_165, label %if_e_166
if_t_165:
  %r402 = load ptr, ptr %r3
  %r403 = load ptr, ptr %r3
  %r404 = getelementptr inbounds i8, ptr %r403, i64 12
  %r405 = load i32, ptr %r404
  %r406 = zext i32 %r405 to i64
  %r407 = call ptr @bs_str_slice(ptr %r402, i64 4, i64 %r406)
  store ptr %r407, ptr %r408
  %r409 = load ptr, ptr %r408
  %r410 = call i64 @bs_str_index_of(ptr %r409, ptr @.str_36)
  store i64 %r410, ptr %r411
  %r412 = load i64, ptr %r411
  %r413 = icmp sge i64 %r412, 0
  store i64 0, ptr %r414
  br i1 %r413, label %if_t_168, label %if_e_169
if_t_168:
  %r415 = load ptr, ptr %r408
  %r416 = load i64, ptr %r411
  %r417 = call ptr @bs_str_slice(ptr %r415, i64 0, i64 %r416)
  %r418 = ptrtoint ptr %r417 to i64
  store i64 %r418, ptr %r414
  br label %if_x_170
if_e_169:
  %r419 = load ptr, ptr %r408
  call void @bs_inc_rc(ptr %r419)
  %r420 = ptrtoint ptr %r419 to i64
  store i64 %r420, ptr %r414
  br label %if_x_170
if_x_170:
  %r421 = load i64, ptr %r414
  %r422 = inttoptr i64 %r421 to ptr
  store ptr %r422, ptr %r423
  call void @bs_inc_rc(ptr %r422)
  %r424 = load i64, ptr %r411
  %r425 = icmp sge i64 %r424, 0
  store i64 0, ptr %r426
  br i1 %r425, label %if_t_171, label %if_e_172
if_t_171:
  %r427 = load ptr, ptr %r408
  %r428 = load i64, ptr %r411
  %r429 = add i64 %r428, 1
  %r430 = load ptr, ptr %r408
  %r431 = getelementptr inbounds i8, ptr %r430, i64 12
  %r432 = load i32, ptr %r431
  %r433 = zext i32 %r432 to i64
  %r434 = call ptr @bs_str_slice(ptr %r427, i64 %r429, i64 %r433)
  %r435 = ptrtoint ptr %r434 to i64
  store i64 %r435, ptr %r426
  br label %if_x_173
if_e_172:
  %r436 = ptrtoint ptr @.str_4 to i64
  store i64 %r436, ptr %r426
  br label %if_x_173
if_x_173:
  %r437 = load i64, ptr %r426
  %r438 = inttoptr i64 %r437 to ptr
  store ptr %r438, ptr %r439
  call void @bs_inc_rc(ptr %r438)
  %r440 = load ptr, ptr %r439
  %r441 = call i8 @bs_str_eq(ptr %r440, ptr @.str_4)
  %r442 = icmp ne i8 %r441, 0
  %r443 = xor i1 %r442, true
  store i64 0, ptr %r444
  br i1 %r443, label %if_t_174, label %if_e_175
if_t_174:
  %r445 = load ptr, ptr %r439
  %r446 = call ptr @bs_str_replace(ptr %r445, ptr @.str_2, ptr @.str_57)
  %r447 = call ptr @bs_str_replace(ptr %r446, ptr @.str_1, ptr @.str_57)
  %r448 = ptrtoint ptr %r447 to i64
  store i64 %r448, ptr %r444
  br label %if_x_176
if_e_175:
  %r449 = ptrtoint ptr @.str_58 to i64
  store i64 %r449, ptr %r444
  br label %if_x_176
if_x_176:
  %r450 = load i64, ptr %r444
  %r451 = inttoptr i64 %r450 to ptr
  store ptr %r451, ptr %r452
  call void @bs_inc_rc(ptr %r451)
  %r453 = call ptr @bs_fn_boundaries_main_bs_find_pkg_cache_dir()
  store ptr %r453, ptr %r454
  %r455 = load ptr, ptr %r454
  %r456 = load ptr, ptr %r2
  %r457 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r455, ptr %r456)
  store ptr %r457, ptr %r458
  %r459 = load ptr, ptr %r458
  %r460 = call ptr @bs_fs_mkdir(ptr %r459)
  store ptr %r460, ptr %r461
  %r462 = load ptr, ptr %r458
  %r463 = load ptr, ptr %r452
  %r464 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r462, ptr %r463)
  store ptr %r464, ptr %r465
  %r467 = load i1, ptr %r4
  store i1 %r467, ptr %r466
  br i1 %r467, label %sc_rhs_177, label %sc_end_178
sc_rhs_177:
  %r468 = load ptr, ptr %r465
  %r469 = call i8 @bs_fs_is_dir(ptr %r468)
  %r470 = icmp ne i8 %r469, 0
  store i1 %r470, ptr %r466
  br label %sc_end_178
sc_end_178:
  %r471 = load i1, ptr %r466
  store i64 0, ptr %r472
  br i1 %r471, label %if_t_179, label %if_e_180
if_t_179:
  %r473 = call ptr @bs_list_alloc(i64 6)
  %r474 = getelementptr inbounds i8, ptr %r473, i64 24
  %r475 = load ptr, ptr %r474
  call void @bs_inc_rc(ptr @.str_60)
  %r476 = ptrtoint ptr @.str_60 to i64
  %r477 = getelementptr inbounds i64, ptr %r475, i64 0
  store i64 %r476, ptr %r477
  %r478 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r478)
  %r479 = ptrtoint ptr %r478 to i64
  %r480 = getelementptr inbounds i64, ptr %r475, i64 1
  store i64 %r479, ptr %r480
  call void @bs_inc_rc(ptr @.str_61)
  %r481 = ptrtoint ptr @.str_61 to i64
  %r482 = getelementptr inbounds i64, ptr %r475, i64 2
  store i64 %r481, ptr %r482
  call void @bs_inc_rc(ptr @.str_62)
  %r483 = ptrtoint ptr @.str_62 to i64
  %r484 = getelementptr inbounds i64, ptr %r475, i64 3
  store i64 %r483, ptr %r484
  call void @bs_inc_rc(ptr @.str_63)
  %r485 = ptrtoint ptr @.str_63 to i64
  %r486 = getelementptr inbounds i64, ptr %r475, i64 4
  store i64 %r485, ptr %r486
  call void @bs_inc_rc(ptr @.str_64)
  %r487 = ptrtoint ptr @.str_64 to i64
  %r488 = getelementptr inbounds i64, ptr %r475, i64 5
  store i64 %r487, ptr %r488
  %r489 = call ptr @bs_proc_exec(ptr @.str_59, ptr %r473)
  store ptr %r489, ptr %r490
  %r491 = call ptr @bs_list_alloc(i64 5)
  %r492 = getelementptr inbounds i8, ptr %r491, i64 24
  %r493 = load ptr, ptr %r492
  call void @bs_inc_rc(ptr @.str_60)
  %r494 = ptrtoint ptr @.str_60 to i64
  %r495 = getelementptr inbounds i64, ptr %r493, i64 0
  store i64 %r494, ptr %r495
  %r496 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r496)
  %r497 = ptrtoint ptr %r496 to i64
  %r498 = getelementptr inbounds i64, ptr %r493, i64 1
  store i64 %r497, ptr %r498
  call void @bs_inc_rc(ptr @.str_65)
  %r499 = ptrtoint ptr @.str_65 to i64
  %r500 = getelementptr inbounds i64, ptr %r493, i64 2
  store i64 %r499, ptr %r500
  call void @bs_inc_rc(ptr @.str_66)
  %r501 = ptrtoint ptr @.str_66 to i64
  %r502 = getelementptr inbounds i64, ptr %r493, i64 3
  store i64 %r501, ptr %r502
  call void @bs_inc_rc(ptr @.str_67)
  %r503 = ptrtoint ptr @.str_67 to i64
  %r504 = getelementptr inbounds i64, ptr %r493, i64 4
  store i64 %r503, ptr %r504
  %r505 = call ptr @bs_proc_exec(ptr @.str_59, ptr %r491)
  store ptr %r505, ptr %r506
  %r507 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r507)
  %r508 = load ptr, ptr %r506
  %r509 = icmp ne ptr %r508, %r507
  br i1 %r509, label %arc_d_182, label %arc_s_183
arc_d_182:
  call void @bs_dec_rc(ptr %r508)
  br label %arc_s_183
arc_s_183:
  %r510 = load ptr, ptr %r490
  %r511 = icmp ne ptr %r510, %r507
  br i1 %r511, label %arc_d_184, label %arc_s_185
arc_d_184:
  call void @bs_dec_rc(ptr %r510)
  br label %arc_s_185
arc_s_185:
  %r512 = load ptr, ptr %r465
  %r513 = icmp ne ptr %r512, %r507
  br i1 %r513, label %arc_d_186, label %arc_s_187
arc_d_186:
  call void @bs_dec_rc(ptr %r512)
  br label %arc_s_187
arc_s_187:
  %r514 = load ptr, ptr %r461
  %r515 = icmp ne ptr %r514, %r507
  br i1 %r515, label %arc_d_188, label %arc_s_189
arc_d_188:
  call void @bs_dec_rc(ptr %r514)
  br label %arc_s_189
arc_s_189:
  %r516 = load ptr, ptr %r458
  %r517 = icmp ne ptr %r516, %r507
  br i1 %r517, label %arc_d_190, label %arc_s_191
arc_d_190:
  call void @bs_dec_rc(ptr %r516)
  br label %arc_s_191
arc_s_191:
  %r518 = load ptr, ptr %r454
  %r519 = icmp ne ptr %r518, %r507
  br i1 %r519, label %arc_d_192, label %arc_s_193
arc_d_192:
  call void @bs_dec_rc(ptr %r518)
  br label %arc_s_193
arc_s_193:
  %r520 = load ptr, ptr %r452
  %r521 = icmp ne ptr %r520, %r507
  br i1 %r521, label %arc_d_194, label %arc_s_195
arc_d_194:
  call void @bs_dec_rc(ptr %r520)
  br label %arc_s_195
arc_s_195:
  %r522 = load ptr, ptr %r439
  %r523 = icmp ne ptr %r522, %r507
  br i1 %r523, label %arc_d_196, label %arc_s_197
arc_d_196:
  call void @bs_dec_rc(ptr %r522)
  br label %arc_s_197
arc_s_197:
  %r524 = load ptr, ptr %r423
  %r525 = icmp ne ptr %r524, %r507
  br i1 %r525, label %arc_d_198, label %arc_s_199
arc_d_198:
  call void @bs_dec_rc(ptr %r524)
  br label %arc_s_199
arc_s_199:
  %r526 = load ptr, ptr %r408
  %r527 = icmp ne ptr %r526, %r507
  br i1 %r527, label %arc_d_200, label %arc_s_201
arc_d_200:
  call void @bs_dec_rc(ptr %r526)
  br label %arc_s_201
arc_s_201:
  ret ptr %r507
if_e_180:
  br label %if_x_181
if_x_181:
  %r528 = load i64, ptr %r472
  %r529 = inttoptr i64 %r528 to ptr
  %r530 = load ptr, ptr %r465
  %r531 = call i8 @bs_fs_is_dir(ptr %r530)
  %r532 = icmp ne i8 %r531, 0
  store i64 0, ptr %r533
  br i1 %r532, label %if_t_202, label %if_e_203
if_t_202:
  %r534 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r534)
  %r535 = load ptr, ptr %r465
  %r536 = icmp ne ptr %r535, %r534
  br i1 %r536, label %arc_d_205, label %arc_s_206
arc_d_205:
  call void @bs_dec_rc(ptr %r535)
  br label %arc_s_206
arc_s_206:
  %r537 = load ptr, ptr %r461
  %r538 = icmp ne ptr %r537, %r534
  br i1 %r538, label %arc_d_207, label %arc_s_208
arc_d_207:
  call void @bs_dec_rc(ptr %r537)
  br label %arc_s_208
arc_s_208:
  %r539 = load ptr, ptr %r458
  %r540 = icmp ne ptr %r539, %r534
  br i1 %r540, label %arc_d_209, label %arc_s_210
arc_d_209:
  call void @bs_dec_rc(ptr %r539)
  br label %arc_s_210
arc_s_210:
  %r541 = load ptr, ptr %r454
  %r542 = icmp ne ptr %r541, %r534
  br i1 %r542, label %arc_d_211, label %arc_s_212
arc_d_211:
  call void @bs_dec_rc(ptr %r541)
  br label %arc_s_212
arc_s_212:
  %r543 = load ptr, ptr %r452
  %r544 = icmp ne ptr %r543, %r534
  br i1 %r544, label %arc_d_213, label %arc_s_214
arc_d_213:
  call void @bs_dec_rc(ptr %r543)
  br label %arc_s_214
arc_s_214:
  %r545 = load ptr, ptr %r439
  %r546 = icmp ne ptr %r545, %r534
  br i1 %r546, label %arc_d_215, label %arc_s_216
arc_d_215:
  call void @bs_dec_rc(ptr %r545)
  br label %arc_s_216
arc_s_216:
  %r547 = load ptr, ptr %r423
  %r548 = icmp ne ptr %r547, %r534
  br i1 %r548, label %arc_d_217, label %arc_s_218
arc_d_217:
  call void @bs_dec_rc(ptr %r547)
  br label %arc_s_218
arc_s_218:
  %r549 = load ptr, ptr %r408
  %r550 = icmp ne ptr %r549, %r534
  br i1 %r550, label %arc_d_219, label %arc_s_220
arc_d_219:
  call void @bs_dec_rc(ptr %r549)
  br label %arc_s_220
arc_s_220:
  ret ptr %r534
if_e_203:
  br label %if_x_204
if_x_204:
  %r551 = load i64, ptr %r533
  %r552 = inttoptr i64 %r551 to ptr
  %r553 = call ptr @bs_list_alloc(i64 3)
  %r554 = getelementptr inbounds i8, ptr %r553, i64 24
  %r555 = load ptr, ptr %r554
  call void @bs_inc_rc(ptr @.str_68)
  %r556 = ptrtoint ptr @.str_68 to i64
  %r557 = getelementptr inbounds i64, ptr %r555, i64 0
  store i64 %r556, ptr %r557
  call void @bs_inc_rc(ptr @.str_62)
  %r558 = ptrtoint ptr @.str_62 to i64
  %r559 = getelementptr inbounds i64, ptr %r555, i64 1
  store i64 %r558, ptr %r559
  call void @bs_inc_rc(ptr @.str_63)
  %r560 = ptrtoint ptr @.str_63 to i64
  %r561 = getelementptr inbounds i64, ptr %r555, i64 2
  store i64 %r560, ptr %r561
  store ptr %r553, ptr %r562
  %r563 = load ptr, ptr %r439
  %r564 = call i8 @bs_str_eq(ptr %r563, ptr @.str_4)
  %r565 = icmp ne i8 %r564, 0
  %r566 = xor i1 %r565, true
  store i64 0, ptr %r567
  br i1 %r566, label %if_t_221, label %if_e_222
if_t_221:
  %r568 = load ptr, ptr %r562
  call void @bs_inc_rc(ptr @.str_69)
  %r569 = ptrtoint ptr @.str_69 to i64
  %r570 = call ptr @bs_list_push(ptr %r568, i64 %r569)
  %r571 = load ptr, ptr %r439
  call void @bs_inc_rc(ptr %r571)
  %r572 = ptrtoint ptr %r571 to i64
  %r573 = call ptr @bs_list_push(ptr %r570, i64 %r572)
  store ptr %r573, ptr %r562
  store i64 0, ptr %r567
  br label %if_x_223
if_e_222:
  br label %if_x_223
if_x_223:
  %r574 = load i64, ptr %r567
  %r575 = load ptr, ptr %r562
  %r576 = load ptr, ptr %r423
  call void @bs_inc_rc(ptr %r576)
  %r577 = ptrtoint ptr %r576 to i64
  %r578 = call ptr @bs_list_push(ptr %r575, i64 %r577)
  %r579 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r579)
  %r580 = ptrtoint ptr %r579 to i64
  %r581 = call ptr @bs_list_push(ptr %r578, i64 %r580)
  store ptr %r581, ptr %r562
  %r582 = load ptr, ptr %r562
  %r583 = call ptr @bs_proc_exec(ptr @.str_59, ptr %r582)
  store ptr %r583, ptr %r584
  %r585 = load ptr, ptr %r465
  %r586 = call i8 @bs_fs_is_dir(ptr %r585)
  %r587 = icmp ne i8 %r586, 0
  store i64 0, ptr %r588
  br i1 %r587, label %if_t_224, label %if_e_225
if_t_224:
  %r589 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r589)
  %r590 = load ptr, ptr %r584
  %r591 = icmp ne ptr %r590, %r589
  br i1 %r591, label %arc_d_227, label %arc_s_228
arc_d_227:
  call void @bs_dec_rc(ptr %r590)
  br label %arc_s_228
arc_s_228:
  %r592 = load ptr, ptr %r562
  %r593 = icmp ne ptr %r592, %r589
  br i1 %r593, label %arc_d_229, label %arc_s_230
arc_d_229:
  call void @bs_dec_rc(ptr %r592)
  br label %arc_s_230
arc_s_230:
  %r594 = load ptr, ptr %r465
  %r595 = icmp ne ptr %r594, %r589
  br i1 %r595, label %arc_d_231, label %arc_s_232
arc_d_231:
  call void @bs_dec_rc(ptr %r594)
  br label %arc_s_232
arc_s_232:
  %r596 = load ptr, ptr %r461
  %r597 = icmp ne ptr %r596, %r589
  br i1 %r597, label %arc_d_233, label %arc_s_234
arc_d_233:
  call void @bs_dec_rc(ptr %r596)
  br label %arc_s_234
arc_s_234:
  %r598 = load ptr, ptr %r458
  %r599 = icmp ne ptr %r598, %r589
  br i1 %r599, label %arc_d_235, label %arc_s_236
arc_d_235:
  call void @bs_dec_rc(ptr %r598)
  br label %arc_s_236
arc_s_236:
  %r600 = load ptr, ptr %r454
  %r601 = icmp ne ptr %r600, %r589
  br i1 %r601, label %arc_d_237, label %arc_s_238
arc_d_237:
  call void @bs_dec_rc(ptr %r600)
  br label %arc_s_238
arc_s_238:
  %r602 = load ptr, ptr %r452
  %r603 = icmp ne ptr %r602, %r589
  br i1 %r603, label %arc_d_239, label %arc_s_240
arc_d_239:
  call void @bs_dec_rc(ptr %r602)
  br label %arc_s_240
arc_s_240:
  %r604 = load ptr, ptr %r439
  %r605 = icmp ne ptr %r604, %r589
  br i1 %r605, label %arc_d_241, label %arc_s_242
arc_d_241:
  call void @bs_dec_rc(ptr %r604)
  br label %arc_s_242
arc_s_242:
  %r606 = load ptr, ptr %r423
  %r607 = icmp ne ptr %r606, %r589
  br i1 %r607, label %arc_d_243, label %arc_s_244
arc_d_243:
  call void @bs_dec_rc(ptr %r606)
  br label %arc_s_244
arc_s_244:
  %r608 = load ptr, ptr %r408
  %r609 = icmp ne ptr %r608, %r589
  br i1 %r609, label %arc_d_245, label %arc_s_246
arc_d_245:
  call void @bs_dec_rc(ptr %r608)
  br label %arc_s_246
arc_s_246:
  ret ptr %r589
if_e_225:
  br label %if_x_226
if_x_226:
  %r610 = load i64, ptr %r588
  %r611 = inttoptr i64 %r610 to ptr
  call void @bs_inc_rc(ptr %r611)
  %r612 = load ptr, ptr %r584
  %r613 = icmp ne ptr %r612, %r611
  br i1 %r613, label %arc_d_247, label %arc_s_248
arc_d_247:
  call void @bs_dec_rc(ptr %r612)
  br label %arc_s_248
arc_s_248:
  %r614 = load ptr, ptr %r562
  %r615 = icmp ne ptr %r614, %r611
  br i1 %r615, label %arc_d_249, label %arc_s_250
arc_d_249:
  call void @bs_dec_rc(ptr %r614)
  br label %arc_s_250
arc_s_250:
  %r616 = load ptr, ptr %r465
  %r617 = icmp ne ptr %r616, %r611
  br i1 %r617, label %arc_d_251, label %arc_s_252
arc_d_251:
  call void @bs_dec_rc(ptr %r616)
  br label %arc_s_252
arc_s_252:
  %r618 = load ptr, ptr %r461
  %r619 = icmp ne ptr %r618, %r611
  br i1 %r619, label %arc_d_253, label %arc_s_254
arc_d_253:
  call void @bs_dec_rc(ptr %r618)
  br label %arc_s_254
arc_s_254:
  %r620 = load ptr, ptr %r458
  %r621 = icmp ne ptr %r620, %r611
  br i1 %r621, label %arc_d_255, label %arc_s_256
arc_d_255:
  call void @bs_dec_rc(ptr %r620)
  br label %arc_s_256
arc_s_256:
  %r622 = load ptr, ptr %r454
  %r623 = icmp ne ptr %r622, %r611
  br i1 %r623, label %arc_d_257, label %arc_s_258
arc_d_257:
  call void @bs_dec_rc(ptr %r622)
  br label %arc_s_258
arc_s_258:
  %r624 = load ptr, ptr %r452
  %r625 = icmp ne ptr %r624, %r611
  br i1 %r625, label %arc_d_259, label %arc_s_260
arc_d_259:
  call void @bs_dec_rc(ptr %r624)
  br label %arc_s_260
arc_s_260:
  %r626 = load ptr, ptr %r439
  %r627 = icmp ne ptr %r626, %r611
  br i1 %r627, label %arc_d_261, label %arc_s_262
arc_d_261:
  call void @bs_dec_rc(ptr %r626)
  br label %arc_s_262
arc_s_262:
  %r628 = load ptr, ptr %r423
  %r629 = icmp ne ptr %r628, %r611
  br i1 %r629, label %arc_d_263, label %arc_s_264
arc_d_263:
  call void @bs_dec_rc(ptr %r628)
  br label %arc_s_264
arc_s_264:
  %r630 = load ptr, ptr %r408
  %r631 = icmp ne ptr %r630, %r611
  br i1 %r631, label %arc_d_265, label %arc_s_266
arc_d_265:
  call void @bs_dec_rc(ptr %r630)
  br label %arc_s_266
arc_s_266:
  %r632 = ptrtoint ptr %r611 to i64
  store i64 %r632, ptr %r401
  br label %if_x_167
if_e_166:
  br label %if_x_167
if_x_167:
  %r633 = load i64, ptr %r401
  %r634 = inttoptr i64 %r633 to ptr
  ret ptr @.str_4
}

define internal ptr @bs_fn_boundaries_main_bs_collect_deps_rec(ptr %arg_cur_root, i1 %arg_force_update, ptr %arg_visited, ptr %arg_acc) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i1
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r11 = alloca ptr
  %r16 = alloca ptr
  %r22 = alloca i64
  %r30 = alloca ptr
  %r32 = alloca ptr
  %r34 = alloca ptr
  %r45 = alloca i64
  %r46 = alloca ptr
  %r56 = alloca i64
  %r66 = alloca ptr
  %r71 = alloca ptr
  %r77 = alloca ptr
  %r81 = alloca i64
  %r85 = alloca ptr
  store ptr %arg_cur_root, ptr %r1
  store i1 %arg_force_update, ptr %r2
  store ptr %arg_visited, ptr %r3
  store ptr %arg_acc, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r5, ptr @.str_51)
  %r7 = call ptr @bs_fs_read(ptr %r6)
  %r8 = getelementptr inbounds i8, ptr %r7, i64 16
  %r9 = load i64, ptr %r8
  %r10 = icmp eq i64 %r9, 0
  br i1 %r10, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r11
  br label %coal_end_3
coal_ok_2:
  %r12 = getelementptr inbounds i8, ptr %r7, i64 24
  %r13 = load i64, ptr %r12
  %r14 = inttoptr i64 %r13 to ptr
  store ptr %r14, ptr %r11
  br label %coal_end_3
coal_end_3:
  %r15 = load ptr, ptr %r11
  store ptr %r15, ptr %r16
  call void @bs_inc_rc(ptr %r15)
  %r17 = load ptr, ptr %r16
  %r18 = call i8 @bs_str_contains(ptr %r17, ptr @.str_70)
  %r19 = icmp ne i8 %r18, 0
  %r21 = xor i1 %r19, true
  store i64 0, ptr %r22
  br i1 %r21, label %if_t_4, label %if_e_5
if_t_4:
  %r23 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r23)
  %r24 = load ptr, ptr %r16
  %r25 = icmp ne ptr %r24, %r23
  br i1 %r25, label %arc_d_7, label %arc_s_8
arc_d_7:
  call void @bs_dec_rc(ptr %r24)
  br label %arc_s_8
arc_s_8:
  ret ptr %r23
if_e_5:
  br label %if_x_6
if_x_6:
  %r26 = load i64, ptr %r22
  %r27 = inttoptr i64 %r26 to ptr
  %r28 = load ptr, ptr %r16
  %r29 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r28)
  store ptr %r29, ptr %r30
  %r31 = load ptr, ptr %r3
  store ptr %r31, ptr %r32
  call void @bs_inc_rc(ptr %r31)
  %r33 = load ptr, ptr %r4
  store ptr %r33, ptr %r34
  call void @bs_inc_rc(ptr %r33)
  %r35 = load ptr, ptr %r30
  %r36 = getelementptr inbounds i8, ptr %r35, i64 112
  %r37 = load ptr, ptr %r36
  %r38 = call ptr @bs_map_keys(ptr %r37)
  %r39 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r38)
  %r40 = getelementptr inbounds i8, ptr %r39, i64 12
  %r41 = load i32, ptr %r40
  %r42 = zext i32 %r41 to i64
  %r43 = getelementptr inbounds i8, ptr %r39, i64 24
  %r44 = load ptr, ptr %r43
  store i64 0, ptr %r45
  br label %f_c_9
f_c_9:
  %r47 = load i64, ptr %r45
  %r48 = icmp slt i64 %r47, %r42
  br i1 %r48, label %f_b_10, label %f_e_12
f_b_10:
  %r49 = getelementptr inbounds i64, ptr %r44, i64 %r47
  %r50 = load i64, ptr %r49
  %r51 = inttoptr i64 %r50 to ptr
  store ptr %r51, ptr %r46
  %r52 = load ptr, ptr %r32
  %r53 = load ptr, ptr %r46
  %r54 = call i8 @bs_map_has(ptr %r52, ptr %r53)
  %r55 = icmp ne i8 %r54, 0
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_13, label %if_e_14
if_t_13:
  br label %f_s_11
if_e_14:
  br label %if_x_15
if_x_15:
  %r57 = load i64, ptr %r56
  %r58 = load ptr, ptr %r30
  %r59 = getelementptr inbounds i8, ptr %r58, i64 112
  %r60 = load ptr, ptr %r59
  %r61 = load ptr, ptr %r46
  %r62 = call ptr @bs_map_get(ptr %r60, ptr %r61)
  %r63 = getelementptr inbounds i8, ptr %r62, i64 16
  %r64 = load i64, ptr %r63
  %r65 = icmp eq i64 %r64, 0
  br i1 %r65, label %coal_fb_16, label %coal_ok_17
coal_fb_16:
  store ptr @.str_4, ptr %r66
  br label %coal_end_18
coal_ok_17:
  %r67 = getelementptr inbounds i8, ptr %r62, i64 24
  %r68 = load i64, ptr %r67
  %r69 = inttoptr i64 %r68 to ptr
  store ptr %r69, ptr %r66
  br label %coal_end_18
coal_end_18:
  %r70 = load ptr, ptr %r66
  store ptr %r70, ptr %r71
  call void @bs_inc_rc(ptr %r70)
  %r72 = load ptr, ptr %r1
  %r73 = load ptr, ptr %r46
  %r74 = load ptr, ptr %r71
  %r75 = load i1, ptr %r2
  %r76 = call ptr @bs_fn_boundaries_main_bs_resolve_dep_dir(ptr %r72, ptr %r73, ptr %r74, i1 %r75)
  store ptr %r76, ptr %r77
  %r78 = load ptr, ptr %r77
  %r79 = call i8 @bs_str_eq(ptr %r78, ptr @.str_4)
  %r80 = icmp ne i8 %r79, 0
  store i64 0, ptr %r81
  br i1 %r80, label %if_t_19, label %if_e_20
if_t_19:
  br label %f_s_11
if_e_20:
  br label %if_x_21
if_x_21:
  %r82 = load i64, ptr %r81
  %r83 = load ptr, ptr %r77
  %r84 = call ptr @bs_fn_boundaries_main_bs_hash_dep_core(ptr %r83)
  store ptr %r84, ptr %r85
  %r86 = load ptr, ptr %r32
  %r87 = load ptr, ptr %r46
  %r88 = load ptr, ptr %r77
  call void @bs_inc_rc(ptr %r88)
  %r89 = ptrtoint ptr %r88 to i64
  %r90 = call ptr @bs_map_set_mut(ptr %r86, ptr %r87, i64 %r89)
  store ptr %r90, ptr %r32
  %r91 = load ptr, ptr %r34
  %r92 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r93 = load ptr, ptr %r46
  call void @bs_inc_rc(ptr %r93)
  %r94 = getelementptr inbounds i8, ptr %r92, i64 16
  store ptr %r93, ptr %r94
  %r95 = load ptr, ptr %r71
  call void @bs_inc_rc(ptr %r95)
  %r96 = getelementptr inbounds i8, ptr %r92, i64 24
  store ptr %r95, ptr %r96
  %r97 = load ptr, ptr %r77
  call void @bs_inc_rc(ptr %r97)
  %r98 = getelementptr inbounds i8, ptr %r92, i64 32
  store ptr %r97, ptr %r98
  %r99 = load ptr, ptr %r85
  call void @bs_inc_rc(ptr %r99)
  %r100 = getelementptr inbounds i8, ptr %r92, i64 40
  store ptr %r99, ptr %r100
  call void @bs_inc_rc(ptr %r92)
  %r101 = ptrtoint ptr %r92 to i64
  %r102 = call ptr @bs_list_push(ptr %r91, i64 %r101)
  store ptr %r102, ptr %r34
  %r103 = load ptr, ptr %r77
  %r104 = load i1, ptr %r2
  %r105 = load ptr, ptr %r32
  %r106 = load ptr, ptr %r34
  %r107 = call ptr @bs_fn_boundaries_main_bs_collect_deps_rec(ptr %r103, i1 %r104, ptr %r105, ptr %r106)
  store ptr %r107, ptr %r34
  %r108 = load ptr, ptr %r85
  call void @bs_dec_rc(ptr %r108)
  %r109 = load ptr, ptr %r77
  call void @bs_dec_rc(ptr %r109)
  %r110 = load ptr, ptr %r71
  call void @bs_dec_rc(ptr %r110)
  br label %f_s_11
f_s_11:
  %r111 = add i64 %r47, 1
  store i64 %r111, ptr %r45
  br label %f_c_9
f_e_12:
  %r112 = load ptr, ptr %r34
  call void @bs_inc_rc(ptr %r112)
  %r113 = load ptr, ptr %r34
  %r114 = icmp ne ptr %r113, %r112
  br i1 %r114, label %arc_d_22, label %arc_s_23
arc_d_22:
  call void @bs_dec_rc(ptr %r113)
  br label %arc_s_23
arc_s_23:
  %r115 = load ptr, ptr %r32
  %r116 = icmp ne ptr %r115, %r112
  br i1 %r116, label %arc_d_24, label %arc_s_25
arc_d_24:
  call void @bs_dec_rc(ptr %r115)
  br label %arc_s_25
arc_s_25:
  %r117 = load ptr, ptr %r30
  %r118 = icmp ne ptr %r117, %r112
  br i1 %r118, label %arc_d_26, label %arc_s_27
arc_d_26:
  call void @bs_dec_rc(ptr %r117)
  br label %arc_s_27
arc_s_27:
  %r119 = load ptr, ptr %r16
  %r120 = icmp ne ptr %r119, %r112
  br i1 %r120, label %arc_d_28, label %arc_s_29
arc_d_28:
  call void @bs_dec_rc(ptr %r119)
  br label %arc_s_29
arc_s_29:
  ret ptr %r112
}

define internal ptr @bs_fn_boundaries_main_bs_load_asts(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r8 = alloca ptr
  %r46 = alloca ptr
  %r53 = alloca i64
  %r54 = alloca ptr
  %r67 = alloca ptr
  %r72 = alloca ptr
  %r79 = alloca i64
  %r80 = alloca ptr
  %r92 = alloca i64
  %r93 = alloca i1
  %r100 = alloca i64
  %r101 = alloca ptr
  %r111 = alloca i64
  %r117 = alloca i64
  %r138 = alloca i64
  %r141 = alloca ptr
  %r146 = alloca i64
  %r153 = alloca i64
  %r154 = alloca ptr
  %r164 = alloca ptr
  %r170 = alloca ptr
  %r176 = alloca ptr
  %r183 = alloca i64
  %r184 = alloca ptr
  %r193 = alloca i64
  %r201 = alloca ptr
  %r206 = alloca ptr
  %r232 = alloca ptr
  %r237 = alloca ptr
  %r241 = alloca i64
  %r248 = alloca ptr
  %r253 = alloca ptr
  %r258 = alloca i64
  %r266 = alloca ptr
  %r271 = alloca ptr
  %r278 = alloca i64
  %r279 = alloca ptr
  %r291 = alloca i64
  %r300 = alloca ptr
  %r305 = alloca ptr
  %r306 = alloca i1
  %r319 = alloca i64
  %r340 = alloca ptr
  %r346 = alloca ptr
  %r352 = alloca ptr
  %r359 = alloca i64
  %r360 = alloca ptr
  %r369 = alloca i64
  %r377 = alloca ptr
  %r382 = alloca ptr
  store ptr %arg_root, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r2, ptr @.str_4)
  store ptr %r3, ptr %r4
  %r5 = call ptr @bs_list_alloc(i64 0)
  store ptr %r5, ptr %r6
  %r7 = call ptr @bs_list_alloc(i64 0)
  store ptr %r7, ptr %r8
  %r9 = call ptr @bs_list_alloc(i64 17)
  %r10 = getelementptr inbounds i8, ptr %r9, i64 24
  %r11 = load ptr, ptr %r10
  call void @bs_inc_rc(ptr @.str_71)
  %r12 = ptrtoint ptr @.str_71 to i64
  %r13 = getelementptr inbounds i64, ptr %r11, i64 0
  store i64 %r12, ptr %r13
  call void @bs_inc_rc(ptr @.str_72)
  %r14 = ptrtoint ptr @.str_72 to i64
  %r15 = getelementptr inbounds i64, ptr %r11, i64 1
  store i64 %r14, ptr %r15
  call void @bs_inc_rc(ptr @.str_73)
  %r16 = ptrtoint ptr @.str_73 to i64
  %r17 = getelementptr inbounds i64, ptr %r11, i64 2
  store i64 %r16, ptr %r17
  call void @bs_inc_rc(ptr @.str_74)
  %r18 = ptrtoint ptr @.str_74 to i64
  %r19 = getelementptr inbounds i64, ptr %r11, i64 3
  store i64 %r18, ptr %r19
  call void @bs_inc_rc(ptr @.str_75)
  %r20 = ptrtoint ptr @.str_75 to i64
  %r21 = getelementptr inbounds i64, ptr %r11, i64 4
  store i64 %r20, ptr %r21
  call void @bs_inc_rc(ptr @.str_76)
  %r22 = ptrtoint ptr @.str_76 to i64
  %r23 = getelementptr inbounds i64, ptr %r11, i64 5
  store i64 %r22, ptr %r23
  call void @bs_inc_rc(ptr @.str_77)
  %r24 = ptrtoint ptr @.str_77 to i64
  %r25 = getelementptr inbounds i64, ptr %r11, i64 6
  store i64 %r24, ptr %r25
  call void @bs_inc_rc(ptr @.str_78)
  %r26 = ptrtoint ptr @.str_78 to i64
  %r27 = getelementptr inbounds i64, ptr %r11, i64 7
  store i64 %r26, ptr %r27
  call void @bs_inc_rc(ptr @.str_79)
  %r28 = ptrtoint ptr @.str_79 to i64
  %r29 = getelementptr inbounds i64, ptr %r11, i64 8
  store i64 %r28, ptr %r29
  call void @bs_inc_rc(ptr @.str_80)
  %r30 = ptrtoint ptr @.str_80 to i64
  %r31 = getelementptr inbounds i64, ptr %r11, i64 9
  store i64 %r30, ptr %r31
  call void @bs_inc_rc(ptr @.str_81)
  %r32 = ptrtoint ptr @.str_81 to i64
  %r33 = getelementptr inbounds i64, ptr %r11, i64 10
  store i64 %r32, ptr %r33
  call void @bs_inc_rc(ptr @.str_82)
  %r34 = ptrtoint ptr @.str_82 to i64
  %r35 = getelementptr inbounds i64, ptr %r11, i64 11
  store i64 %r34, ptr %r35
  call void @bs_inc_rc(ptr @.str_83)
  %r36 = ptrtoint ptr @.str_83 to i64
  %r37 = getelementptr inbounds i64, ptr %r11, i64 12
  store i64 %r36, ptr %r37
  call void @bs_inc_rc(ptr @.str_84)
  %r38 = ptrtoint ptr @.str_84 to i64
  %r39 = getelementptr inbounds i64, ptr %r11, i64 13
  store i64 %r38, ptr %r39
  call void @bs_inc_rc(ptr @.str_85)
  %r40 = ptrtoint ptr @.str_85 to i64
  %r41 = getelementptr inbounds i64, ptr %r11, i64 14
  store i64 %r40, ptr %r41
  call void @bs_inc_rc(ptr @.str_86)
  %r42 = ptrtoint ptr @.str_86 to i64
  %r43 = getelementptr inbounds i64, ptr %r11, i64 15
  store i64 %r42, ptr %r43
  call void @bs_inc_rc(ptr @.str_87)
  %r44 = ptrtoint ptr @.str_87 to i64
  %r45 = getelementptr inbounds i64, ptr %r11, i64 16
  store i64 %r44, ptr %r45
  store ptr %r9, ptr %r46
  %r47 = load ptr, ptr %r4
  %r48 = getelementptr inbounds i8, ptr %r47, i64 12
  %r49 = load i32, ptr %r48
  %r50 = zext i32 %r49 to i64
  %r51 = getelementptr inbounds i8, ptr %r47, i64 24
  %r52 = load ptr, ptr %r51
  store i64 0, ptr %r53
  br label %f_c_1
f_c_1:
  %r55 = load i64, ptr %r53
  %r56 = icmp slt i64 %r55, %r50
  br i1 %r56, label %f_b_2, label %f_e_4
f_b_2:
  %r57 = getelementptr inbounds i64, ptr %r52, i64 %r55
  %r58 = load i64, ptr %r57
  %r59 = inttoptr i64 %r58 to ptr
  store ptr %r59, ptr %r54
  %r60 = load ptr, ptr %r1
  %r61 = load ptr, ptr %r54
  %r62 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r60, ptr %r61)
  %r63 = call ptr @bs_fs_read(ptr %r62)
  %r64 = getelementptr inbounds i8, ptr %r63, i64 16
  %r65 = load i64, ptr %r64
  %r66 = icmp eq i64 %r65, 0
  br i1 %r66, label %coal_fb_5, label %coal_ok_6
coal_fb_5:
  store ptr @.str_4, ptr %r67
  br label %coal_end_7
coal_ok_6:
  %r68 = getelementptr inbounds i8, ptr %r63, i64 24
  %r69 = load i64, ptr %r68
  %r70 = inttoptr i64 %r69 to ptr
  store ptr %r70, ptr %r67
  br label %coal_end_7
coal_end_7:
  %r71 = load ptr, ptr %r67
  store ptr %r71, ptr %r72
  call void @bs_inc_rc(ptr %r71)
  %r73 = load ptr, ptr %r46
  %r74 = getelementptr inbounds i8, ptr %r73, i64 12
  %r75 = load i32, ptr %r74
  %r76 = zext i32 %r75 to i64
  %r77 = getelementptr inbounds i8, ptr %r73, i64 24
  %r78 = load ptr, ptr %r77
  store i64 0, ptr %r79
  br label %f_c_8
f_c_8:
  %r81 = load i64, ptr %r79
  %r82 = icmp slt i64 %r81, %r76
  br i1 %r82, label %f_b_9, label %f_e_11
f_b_9:
  %r83 = getelementptr inbounds i64, ptr %r78, i64 %r81
  %r84 = load i64, ptr %r83
  %r85 = inttoptr i64 %r84 to ptr
  store ptr %r85, ptr %r80
  %r86 = load ptr, ptr %r72
  %r87 = load ptr, ptr %r80
  %r88 = call ptr @bs_str_concat(ptr @.str_88, ptr %r87)
  %r89 = call ptr @bs_str_concat(ptr %r88, ptr @.str_5)
  %r90 = call i8 @bs_str_contains(ptr %r86, ptr %r89)
  %r91 = icmp ne i8 %r90, 0
  store i64 0, ptr %r92
  br i1 %r91, label %if_t_12, label %if_e_13
if_t_12:
  store i1 false, ptr %r93
  %r94 = load ptr, ptr %r8
  %r95 = getelementptr inbounds i8, ptr %r94, i64 12
  %r96 = load i32, ptr %r95
  %r97 = zext i32 %r96 to i64
  %r98 = getelementptr inbounds i8, ptr %r94, i64 24
  %r99 = load ptr, ptr %r98
  store i64 0, ptr %r100
  br label %f_c_15
f_c_15:
  %r102 = load i64, ptr %r100
  %r103 = icmp slt i64 %r102, %r97
  br i1 %r103, label %f_b_16, label %f_e_18
f_b_16:
  %r104 = getelementptr inbounds i64, ptr %r99, i64 %r102
  %r105 = load i64, ptr %r104
  %r106 = inttoptr i64 %r105 to ptr
  store ptr %r106, ptr %r101
  %r107 = load ptr, ptr %r101
  %r108 = load ptr, ptr %r80
  %r109 = call i8 @bs_str_eq(ptr %r107, ptr %r108)
  %r110 = icmp ne i8 %r109, 0
  store i64 0, ptr %r111
  br i1 %r110, label %if_t_19, label %if_e_20
if_t_19:
  store i1 true, ptr %r93
  store i64 0, ptr %r111
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r112 = load i64, ptr %r111
  br label %f_s_17
f_s_17:
  %r113 = add i64 %r102, 1
  store i64 %r113, ptr %r100
  br label %f_c_15
f_e_18:
  %r114 = load i1, ptr %r93
  %r116 = xor i1 %r114, true
  store i64 0, ptr %r117
  br i1 %r116, label %if_t_22, label %if_e_23
if_t_22:
  %r118 = load ptr, ptr %r8
  %r119 = load ptr, ptr %r80
  call void @bs_inc_rc(ptr %r119)
  %r120 = ptrtoint ptr %r119 to i64
  %r121 = call ptr @bs_list_push(ptr %r118, i64 %r120)
  store ptr %r121, ptr %r8
  store i64 0, ptr %r117
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r122 = load i64, ptr %r117
  store i64 %r122, ptr %r92
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r123 = load i64, ptr %r92
  br label %f_s_10
f_s_10:
  %r124 = add i64 %r81, 1
  store i64 %r124, ptr %r79
  br label %f_c_8
f_e_11:
  %r125 = load ptr, ptr %r6
  %r126 = load ptr, ptr %r54
  %r127 = load ptr, ptr %r72
  %r128 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r126, ptr %r127)
  call void @bs_inc_rc(ptr %r128)
  %r129 = ptrtoint ptr %r128 to i64
  %r130 = call ptr @bs_list_push(ptr %r125, i64 %r129)
  store ptr %r130, ptr %r6
  %r131 = load ptr, ptr %r72
  call void @bs_dec_rc(ptr %r131)
  br label %f_s_3
f_s_3:
  %r132 = add i64 %r55, 1
  store i64 %r132, ptr %r53
  br label %f_c_1
f_e_4:
  %r133 = load ptr, ptr %r8
  %r134 = getelementptr inbounds i8, ptr %r133, i64 12
  %r135 = load i32, ptr %r134
  %r136 = zext i32 %r135 to i64
  %r137 = icmp sgt i64 %r136, 0
  store i64 0, ptr %r138
  br i1 %r137, label %if_t_25, label %if_e_26
if_t_25:
  %r139 = load ptr, ptr %r1
  %r140 = call ptr @bs_fn_boundaries_main_bs_find_stdlib_dir(ptr %r139)
  store ptr %r140, ptr %r141
  %r142 = load ptr, ptr %r141
  %r143 = call i8 @bs_str_eq(ptr %r142, ptr @.str_4)
  %r144 = icmp ne i8 %r143, 0
  %r145 = xor i1 %r144, true
  store i64 0, ptr %r146
  br i1 %r145, label %if_t_28, label %if_e_29
if_t_28:
  %r147 = load ptr, ptr %r8
  %r148 = getelementptr inbounds i8, ptr %r147, i64 12
  %r149 = load i32, ptr %r148
  %r150 = zext i32 %r149 to i64
  %r151 = getelementptr inbounds i8, ptr %r147, i64 24
  %r152 = load ptr, ptr %r151
  store i64 0, ptr %r153
  br label %f_c_31
f_c_31:
  %r155 = load i64, ptr %r153
  %r156 = icmp slt i64 %r155, %r150
  br i1 %r156, label %f_b_32, label %f_e_34
f_b_32:
  %r157 = getelementptr inbounds i64, ptr %r152, i64 %r155
  %r158 = load i64, ptr %r157
  %r159 = inttoptr i64 %r158 to ptr
  store ptr %r159, ptr %r154
  %r160 = load ptr, ptr %r141
  %r161 = load ptr, ptr %r154
  %r162 = call ptr @bs_str_concat(ptr %r161, ptr @.str_89)
  %r163 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r160, ptr %r162)
  store ptr %r163, ptr %r164
  %r165 = load ptr, ptr %r164
  %r166 = call ptr @bs_fs_list_dir(ptr %r165)
  %r167 = getelementptr inbounds i8, ptr %r166, i64 16
  %r168 = load i64, ptr %r167
  %r169 = icmp eq i64 %r168, 0
  br i1 %r169, label %coal_fb_35, label %coal_ok_36
coal_fb_35:
  %r171 = call ptr @bs_list_alloc(i64 0)
  store ptr %r171, ptr %r170
  br label %coal_end_37
coal_ok_36:
  %r172 = getelementptr inbounds i8, ptr %r166, i64 24
  %r173 = load i64, ptr %r172
  %r174 = inttoptr i64 %r173 to ptr
  store ptr %r174, ptr %r170
  br label %coal_end_37
coal_end_37:
  %r175 = load ptr, ptr %r170
  store ptr %r175, ptr %r176
  call void @bs_inc_rc(ptr %r175)
  %r177 = load ptr, ptr %r176
  %r178 = getelementptr inbounds i8, ptr %r177, i64 12
  %r179 = load i32, ptr %r178
  %r180 = zext i32 %r179 to i64
  %r181 = getelementptr inbounds i8, ptr %r177, i64 24
  %r182 = load ptr, ptr %r181
  store i64 0, ptr %r183
  br label %f_c_38
f_c_38:
  %r185 = load i64, ptr %r183
  %r186 = icmp slt i64 %r185, %r180
  br i1 %r186, label %f_b_39, label %f_e_41
f_b_39:
  %r187 = getelementptr inbounds i64, ptr %r182, i64 %r185
  %r188 = load i64, ptr %r187
  %r189 = inttoptr i64 %r188 to ptr
  store ptr %r189, ptr %r184
  %r190 = load ptr, ptr %r184
  %r191 = call i8 @bs_str_ends_with(ptr %r190, ptr @.str_13)
  %r192 = icmp ne i8 %r191, 0
  store i64 0, ptr %r193
  br i1 %r192, label %if_t_42, label %if_e_43
if_t_42:
  %r194 = load ptr, ptr %r164
  %r195 = load ptr, ptr %r184
  %r196 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r194, ptr %r195)
  %r197 = call ptr @bs_fs_read(ptr %r196)
  %r198 = getelementptr inbounds i8, ptr %r197, i64 16
  %r199 = load i64, ptr %r198
  %r200 = icmp eq i64 %r199, 0
  br i1 %r200, label %coal_fb_45, label %coal_ok_46
coal_fb_45:
  store ptr @.str_4, ptr %r201
  br label %coal_end_47
coal_ok_46:
  %r202 = getelementptr inbounds i8, ptr %r197, i64 24
  %r203 = load i64, ptr %r202
  %r204 = inttoptr i64 %r203 to ptr
  store ptr %r204, ptr %r201
  br label %coal_end_47
coal_end_47:
  %r205 = load ptr, ptr %r201
  store ptr %r205, ptr %r206
  call void @bs_inc_rc(ptr %r205)
  %r207 = load ptr, ptr %r6
  %r208 = load ptr, ptr %r154
  %r209 = call ptr @bs_str_concat(ptr @.str_90, ptr %r208)
  %r210 = call ptr @bs_str_concat(ptr %r209, ptr @.str_2)
  %r211 = load ptr, ptr %r184
  %r212 = call ptr @bs_str_concat(ptr %r210, ptr %r211)
  %r213 = load ptr, ptr %r206
  %r214 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r212, ptr %r213)
  call void @bs_inc_rc(ptr %r214)
  %r215 = ptrtoint ptr %r214 to i64
  %r216 = call ptr @bs_list_push(ptr %r207, i64 %r215)
  store ptr %r216, ptr %r6
  %r217 = load ptr, ptr %r206
  call void @bs_dec_rc(ptr %r217)
  store i64 0, ptr %r193
  br label %if_x_44
if_e_43:
  br label %if_x_44
if_x_44:
  %r218 = load i64, ptr %r193
  br label %f_s_40
f_s_40:
  %r219 = add i64 %r185, 1
  store i64 %r219, ptr %r183
  br label %f_c_38
f_e_41:
  %r220 = load ptr, ptr %r176
  call void @bs_dec_rc(ptr %r220)
  %r221 = load ptr, ptr %r164
  call void @bs_dec_rc(ptr %r221)
  br label %f_s_33
f_s_33:
  %r222 = add i64 %r155, 1
  store i64 %r222, ptr %r153
  br label %f_c_31
f_e_34:
  store i64 0, ptr %r146
  br label %if_x_30
if_e_29:
  br label %if_x_30
if_x_30:
  %r223 = load i64, ptr %r146
  %r224 = load ptr, ptr %r141
  call void @bs_dec_rc(ptr %r224)
  store i64 %r223, ptr %r138
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r225 = load i64, ptr %r138
  %r226 = load ptr, ptr %r1
  %r227 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r226, ptr @.str_51)
  %r228 = call ptr @bs_fs_read(ptr %r227)
  %r229 = getelementptr inbounds i8, ptr %r228, i64 16
  %r230 = load i64, ptr %r229
  %r231 = icmp eq i64 %r230, 0
  br i1 %r231, label %coal_fb_48, label %coal_ok_49
coal_fb_48:
  store ptr @.str_4, ptr %r232
  br label %coal_end_50
coal_ok_49:
  %r233 = getelementptr inbounds i8, ptr %r228, i64 24
  %r234 = load i64, ptr %r233
  %r235 = inttoptr i64 %r234 to ptr
  store ptr %r235, ptr %r232
  br label %coal_end_50
coal_end_50:
  %r236 = load ptr, ptr %r232
  store ptr %r236, ptr %r237
  call void @bs_inc_rc(ptr %r236)
  %r238 = load ptr, ptr %r237
  %r239 = call i8 @bs_str_contains(ptr %r238, ptr @.str_70)
  %r240 = icmp ne i8 %r239, 0
  store i64 0, ptr %r241
  br i1 %r240, label %if_t_51, label %if_e_52
if_t_51:
  %r242 = load ptr, ptr %r1
  %r243 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r242, ptr @.str_91)
  %r244 = call ptr @bs_fs_read(ptr %r243)
  %r245 = getelementptr inbounds i8, ptr %r244, i64 16
  %r246 = load i64, ptr %r245
  %r247 = icmp eq i64 %r246, 0
  br i1 %r247, label %coal_fb_54, label %coal_ok_55
coal_fb_54:
  store ptr @.str_4, ptr %r248
  br label %coal_end_56
coal_ok_55:
  %r249 = getelementptr inbounds i8, ptr %r244, i64 24
  %r250 = load i64, ptr %r249
  %r251 = inttoptr i64 %r250 to ptr
  store ptr %r251, ptr %r248
  br label %coal_end_56
coal_end_56:
  %r252 = load ptr, ptr %r248
  store ptr %r252, ptr %r253
  call void @bs_inc_rc(ptr %r252)
  %r254 = load ptr, ptr %r253
  %r255 = call i8 @bs_str_eq(ptr %r254, ptr @.str_4)
  %r256 = icmp ne i8 %r255, 0
  %r257 = xor i1 %r256, true
  store i64 0, ptr %r258
  br i1 %r257, label %if_t_57, label %if_e_58
if_t_57:
  %r259 = load ptr, ptr %r253
  %r260 = call ptr @bs_fn_boundaries_main_bs_parse_lockfile(ptr %r259)
  %r261 = ptrtoint ptr %r260 to i64
  store i64 %r261, ptr %r258
  br label %if_x_59
if_e_58:
  %r262 = call ptr @bs_map_new()
  %r263 = ptrtoint ptr %r262 to i64
  store i64 %r263, ptr %r258
  br label %if_x_59
if_x_59:
  %r264 = load i64, ptr %r258
  %r265 = inttoptr i64 %r264 to ptr
  store ptr %r265, ptr %r266
  call void @bs_inc_rc(ptr %r265)
  %r267 = load ptr, ptr %r1
  %r268 = call ptr @bs_map_new()
  %r269 = call ptr @bs_list_alloc(i64 0)
  %r270 = call ptr @bs_fn_boundaries_main_bs_collect_deps_rec(ptr %r267, i1 false, ptr %r268, ptr %r269)
  store ptr %r270, ptr %r271
  %r272 = load ptr, ptr %r271
  %r273 = getelementptr inbounds i8, ptr %r272, i64 12
  %r274 = load i32, ptr %r273
  %r275 = zext i32 %r274 to i64
  %r276 = getelementptr inbounds i8, ptr %r272, i64 24
  %r277 = load ptr, ptr %r276
  store i64 0, ptr %r278
  br label %f_c_60
f_c_60:
  %r280 = load i64, ptr %r278
  %r281 = icmp slt i64 %r280, %r275
  br i1 %r281, label %f_b_61, label %f_e_63
f_b_61:
  %r282 = getelementptr inbounds i64, ptr %r277, i64 %r280
  %r283 = load i64, ptr %r282
  %r284 = inttoptr i64 %r283 to ptr
  store ptr %r284, ptr %r279
  %r285 = load ptr, ptr %r266
  %r286 = load ptr, ptr %r279
  %r287 = getelementptr inbounds i8, ptr %r286, i64 16
  %r288 = load ptr, ptr %r287
  %r289 = call i8 @bs_map_has(ptr %r285, ptr %r288)
  %r290 = icmp ne i8 %r289, 0
  store i64 0, ptr %r291
  br i1 %r290, label %if_t_64, label %if_e_65
if_t_64:
  %r292 = load ptr, ptr %r266
  %r293 = load ptr, ptr %r279
  %r294 = getelementptr inbounds i8, ptr %r293, i64 16
  %r295 = load ptr, ptr %r294
  %r296 = call ptr @bs_map_get(ptr %r292, ptr %r295)
  %r297 = getelementptr inbounds i8, ptr %r296, i64 16
  %r298 = load i64, ptr %r297
  %r299 = icmp eq i64 %r298, 0
  br i1 %r299, label %coal_fb_67, label %coal_ok_68
coal_fb_67:
  store ptr @.str_4, ptr %r300
  br label %coal_end_69
coal_ok_68:
  %r301 = getelementptr inbounds i8, ptr %r296, i64 24
  %r302 = load i64, ptr %r301
  %r303 = inttoptr i64 %r302 to ptr
  store ptr %r303, ptr %r300
  br label %coal_end_69
coal_end_69:
  %r304 = load ptr, ptr %r300
  store ptr %r304, ptr %r305
  call void @bs_inc_rc(ptr %r304)
  %r307 = load ptr, ptr %r305
  %r308 = call i8 @bs_str_eq(ptr %r307, ptr @.str_4)
  %r309 = icmp ne i8 %r308, 0
  %r310 = xor i1 %r309, true
  store i1 %r310, ptr %r306
  br i1 %r310, label %sc_rhs_70, label %sc_end_71
sc_rhs_70:
  %r311 = load ptr, ptr %r279
  %r312 = getelementptr inbounds i8, ptr %r311, i64 40
  %r313 = load ptr, ptr %r312
  %r314 = load ptr, ptr %r305
  %r315 = call i8 @bs_str_eq(ptr %r313, ptr %r314)
  %r316 = icmp ne i8 %r315, 0
  %r317 = xor i1 %r316, true
  store i1 %r317, ptr %r306
  br label %sc_end_71
sc_end_71:
  %r318 = load i1, ptr %r306
  store i64 0, ptr %r319
  br i1 %r318, label %if_t_72, label %if_e_73
if_t_72:
  %r320 = load ptr, ptr %r279
  %r321 = getelementptr inbounds i8, ptr %r320, i64 16
  %r322 = load ptr, ptr %r321
  %r323 = call ptr @bs_str_concat(ptr @.str_92, ptr %r322)
  %r324 = call ptr @bs_str_concat(ptr %r323, ptr @.str_93)
  %r325 = load ptr, ptr %r305
  %r326 = call ptr @bs_str_concat(ptr %r324, ptr %r325)
  %r327 = call ptr @bs_str_concat(ptr %r326, ptr @.str_55)
  %r328 = load ptr, ptr %r279
  %r329 = getelementptr inbounds i8, ptr %r328, i64 40
  %r330 = load ptr, ptr %r329
  %r331 = call ptr @bs_str_concat(ptr %r327, ptr %r330)
  %r332 = call ptr @bs_str_concat(ptr %r331, ptr @.str_94)
  call void @bs_cli_print(ptr %r332)
  br label %f_s_62
if_e_73:
  br label %if_x_74
if_x_74:
  %r333 = load i64, ptr %r319
  %r334 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r334)
  store i64 %r333, ptr %r291
  br label %if_x_66
if_e_65:
  br label %if_x_66
if_x_66:
  %r335 = load i64, ptr %r291
  %r336 = load ptr, ptr %r279
  %r337 = getelementptr inbounds i8, ptr %r336, i64 32
  %r338 = load ptr, ptr %r337
  %r339 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r338, ptr @.str_33)
  store ptr %r339, ptr %r340
  %r341 = load ptr, ptr %r340
  %r342 = call ptr @bs_fs_list_dir(ptr %r341)
  %r343 = getelementptr inbounds i8, ptr %r342, i64 16
  %r344 = load i64, ptr %r343
  %r345 = icmp eq i64 %r344, 0
  br i1 %r345, label %coal_fb_75, label %coal_ok_76
coal_fb_75:
  %r347 = call ptr @bs_list_alloc(i64 0)
  store ptr %r347, ptr %r346
  br label %coal_end_77
coal_ok_76:
  %r348 = getelementptr inbounds i8, ptr %r342, i64 24
  %r349 = load i64, ptr %r348
  %r350 = inttoptr i64 %r349 to ptr
  store ptr %r350, ptr %r346
  br label %coal_end_77
coal_end_77:
  %r351 = load ptr, ptr %r346
  store ptr %r351, ptr %r352
  call void @bs_inc_rc(ptr %r351)
  %r353 = load ptr, ptr %r352
  %r354 = getelementptr inbounds i8, ptr %r353, i64 12
  %r355 = load i32, ptr %r354
  %r356 = zext i32 %r355 to i64
  %r357 = getelementptr inbounds i8, ptr %r353, i64 24
  %r358 = load ptr, ptr %r357
  store i64 0, ptr %r359
  br label %f_c_78
f_c_78:
  %r361 = load i64, ptr %r359
  %r362 = icmp slt i64 %r361, %r356
  br i1 %r362, label %f_b_79, label %f_e_81
f_b_79:
  %r363 = getelementptr inbounds i64, ptr %r358, i64 %r361
  %r364 = load i64, ptr %r363
  %r365 = inttoptr i64 %r364 to ptr
  store ptr %r365, ptr %r360
  %r366 = load ptr, ptr %r360
  %r367 = call i8 @bs_str_ends_with(ptr %r366, ptr @.str_13)
  %r368 = icmp ne i8 %r367, 0
  store i64 0, ptr %r369
  br i1 %r368, label %if_t_82, label %if_e_83
if_t_82:
  %r370 = load ptr, ptr %r340
  %r371 = load ptr, ptr %r360
  %r372 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r370, ptr %r371)
  %r373 = call ptr @bs_fs_read(ptr %r372)
  %r374 = getelementptr inbounds i8, ptr %r373, i64 16
  %r375 = load i64, ptr %r374
  %r376 = icmp eq i64 %r375, 0
  br i1 %r376, label %coal_fb_85, label %coal_ok_86
coal_fb_85:
  store ptr @.str_4, ptr %r377
  br label %coal_end_87
coal_ok_86:
  %r378 = getelementptr inbounds i8, ptr %r373, i64 24
  %r379 = load i64, ptr %r378
  %r380 = inttoptr i64 %r379 to ptr
  store ptr %r380, ptr %r377
  br label %coal_end_87
coal_end_87:
  %r381 = load ptr, ptr %r377
  store ptr %r381, ptr %r382
  call void @bs_inc_rc(ptr %r381)
  %r383 = load ptr, ptr %r6
  %r384 = load ptr, ptr %r279
  %r385 = getelementptr inbounds i8, ptr %r384, i64 16
  %r386 = load ptr, ptr %r385
  %r387 = call ptr @bs_str_concat(ptr %r386, ptr @.str_2)
  %r388 = load ptr, ptr %r360
  %r389 = call ptr @bs_str_concat(ptr %r387, ptr %r388)
  %r390 = load ptr, ptr %r382
  %r391 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r389, ptr %r390)
  call void @bs_inc_rc(ptr %r391)
  %r392 = ptrtoint ptr %r391 to i64
  %r393 = call ptr @bs_list_push(ptr %r383, i64 %r392)
  store ptr %r393, ptr %r6
  %r394 = load ptr, ptr %r382
  call void @bs_dec_rc(ptr %r394)
  store i64 0, ptr %r369
  br label %if_x_84
if_e_83:
  br label %if_x_84
if_x_84:
  %r395 = load i64, ptr %r369
  br label %f_s_80
f_s_80:
  %r396 = add i64 %r361, 1
  store i64 %r396, ptr %r359
  br label %f_c_78
f_e_81:
  %r397 = load ptr, ptr %r352
  call void @bs_dec_rc(ptr %r397)
  %r398 = load ptr, ptr %r340
  call void @bs_dec_rc(ptr %r398)
  br label %f_s_62
f_s_62:
  %r399 = add i64 %r280, 1
  store i64 %r399, ptr %r278
  br label %f_c_60
f_e_63:
  %r400 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r400)
  %r401 = load ptr, ptr %r266
  call void @bs_dec_rc(ptr %r401)
  %r402 = load ptr, ptr %r253
  call void @bs_dec_rc(ptr %r402)
  store i64 0, ptr %r241
  br label %if_x_53
if_e_52:
  br label %if_x_53
if_x_53:
  %r403 = load i64, ptr %r241
  %r404 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r404)
  %r405 = load ptr, ptr %r237
  %r406 = icmp ne ptr %r405, %r404
  br i1 %r406, label %arc_d_88, label %arc_s_89
arc_d_88:
  call void @bs_dec_rc(ptr %r405)
  br label %arc_s_89
arc_s_89:
  %r407 = load ptr, ptr %r46
  %r408 = icmp ne ptr %r407, %r404
  br i1 %r408, label %arc_d_90, label %arc_s_91
arc_d_90:
  call void @bs_dec_rc(ptr %r407)
  br label %arc_s_91
arc_s_91:
  %r409 = load ptr, ptr %r8
  %r410 = icmp ne ptr %r409, %r404
  br i1 %r410, label %arc_d_92, label %arc_s_93
arc_d_92:
  call void @bs_dec_rc(ptr %r409)
  br label %arc_s_93
arc_s_93:
  %r411 = load ptr, ptr %r6
  %r412 = icmp ne ptr %r411, %r404
  br i1 %r412, label %arc_d_94, label %arc_s_95
arc_d_94:
  call void @bs_dec_rc(ptr %r411)
  br label %arc_s_95
arc_s_95:
  %r413 = load ptr, ptr %r4
  %r414 = icmp ne ptr %r413, %r404
  br i1 %r414, label %arc_d_96, label %arc_s_97
arc_d_96:
  call void @bs_dec_rc(ptr %r413)
  br label %arc_s_97
arc_s_97:
  ret ptr %r404
}

define internal ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r13 = alloca i64
  %r14 = alloca ptr
  %r27 = alloca ptr
  %r32 = alloca ptr
  store ptr %arg_root, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r2, ptr @.str_4)
  store ptr %r3, ptr %r4
  %r5 = call ptr @bs_map_new()
  store ptr %r5, ptr %r6
  %r7 = load ptr, ptr %r4
  %r8 = getelementptr inbounds i8, ptr %r7, i64 12
  %r9 = load i32, ptr %r8
  %r10 = zext i32 %r9 to i64
  %r11 = getelementptr inbounds i8, ptr %r7, i64 24
  %r12 = load ptr, ptr %r11
  store i64 0, ptr %r13
  br label %f_c_1
f_c_1:
  %r15 = load i64, ptr %r13
  %r16 = icmp slt i64 %r15, %r10
  br i1 %r16, label %f_b_2, label %f_e_4
f_b_2:
  %r17 = getelementptr inbounds i64, ptr %r12, i64 %r15
  %r18 = load i64, ptr %r17
  %r19 = inttoptr i64 %r18 to ptr
  store ptr %r19, ptr %r14
  %r20 = load ptr, ptr %r1
  %r21 = load ptr, ptr %r14
  %r22 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r20, ptr %r21)
  %r23 = call ptr @bs_fs_read(ptr %r22)
  %r24 = getelementptr inbounds i8, ptr %r23, i64 16
  %r25 = load i64, ptr %r24
  %r26 = icmp eq i64 %r25, 0
  br i1 %r26, label %coal_fb_5, label %coal_ok_6
coal_fb_5:
  store ptr @.str_4, ptr %r27
  br label %coal_end_7
coal_ok_6:
  %r28 = getelementptr inbounds i8, ptr %r23, i64 24
  %r29 = load i64, ptr %r28
  %r30 = inttoptr i64 %r29 to ptr
  store ptr %r30, ptr %r27
  br label %coal_end_7
coal_end_7:
  %r31 = load ptr, ptr %r27
  store ptr %r31, ptr %r32
  call void @bs_inc_rc(ptr %r31)
  %r33 = load ptr, ptr %r6
  %r34 = load ptr, ptr %r14
  %r35 = load ptr, ptr %r32
  call void @bs_inc_rc(ptr %r35)
  %r36 = ptrtoint ptr %r35 to i64
  %r37 = call ptr @bs_map_set_mut(ptr %r33, ptr %r34, i64 %r36)
  store ptr %r37, ptr %r6
  %r38 = load ptr, ptr %r32
  call void @bs_dec_rc(ptr %r38)
  br label %f_s_3
f_s_3:
  %r39 = add i64 %r15, 1
  store i64 %r39, ptr %r13
  br label %f_c_1
f_e_4:
  %r40 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r40)
  %r41 = load ptr, ptr %r6
  %r42 = icmp ne ptr %r41, %r40
  br i1 %r42, label %arc_d_8, label %arc_s_9
arc_d_8:
  call void @bs_dec_rc(ptr %r41)
  br label %arc_s_9
arc_s_9:
  %r43 = load ptr, ptr %r4
  %r44 = icmp ne ptr %r43, %r40
  br i1 %r44, label %arc_d_10, label %arc_s_11
arc_d_10:
  call void @bs_dec_rc(ptr %r43)
  br label %arc_s_11
arc_s_11:
  ret ptr %r40
}

define internal ptr @bs_fn_boundaries_main_bs_run_clang_obj(ptr %arg_clang, ptr %arg_src_path, ptr %arg_obj_path, ptr %arg_opt_flag, ptr %arg_extra_def) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r5 = alloca ptr
  %r16 = alloca ptr
  %r21 = alloca i64
  %r41 = alloca i64
  %r47 = alloca ptr
  %r55 = alloca ptr
  store ptr %arg_clang, ptr %r1
  store ptr %arg_src_path, ptr %r2
  store ptr %arg_obj_path, ptr %r3
  store ptr %arg_opt_flag, ptr %r4
  store ptr %arg_extra_def, ptr %r5
  %r6 = call ptr @bs_list_alloc(i64 3)
  %r7 = getelementptr inbounds i8, ptr %r6, i64 24
  %r8 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_95)
  %r9 = ptrtoint ptr @.str_95 to i64
  %r10 = getelementptr inbounds i64, ptr %r8, i64 0
  store i64 %r9, ptr %r10
  %r11 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r11)
  %r12 = ptrtoint ptr %r11 to i64
  %r13 = getelementptr inbounds i64, ptr %r8, i64 1
  store i64 %r12, ptr %r13
  call void @bs_inc_rc(ptr @.str_96)
  %r14 = ptrtoint ptr @.str_96 to i64
  %r15 = getelementptr inbounds i64, ptr %r8, i64 2
  store i64 %r14, ptr %r15
  store ptr %r6, ptr %r16
  %r17 = load ptr, ptr %r5
  %r18 = call i8 @bs_str_eq(ptr %r17, ptr @.str_4)
  %r19 = icmp ne i8 %r18, 0
  %r20 = xor i1 %r19, true
  store i64 0, ptr %r21
  br i1 %r20, label %if_t_1, label %if_e_2
if_t_1:
  %r22 = load ptr, ptr %r16
  %r23 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r23)
  %r24 = ptrtoint ptr %r23 to i64
  %r25 = call ptr @bs_list_push(ptr %r22, i64 %r24)
  store ptr %r25, ptr %r16
  store i64 0, ptr %r21
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r26 = load i64, ptr %r21
  %r27 = load ptr, ptr %r16
  %r28 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r28)
  %r29 = ptrtoint ptr %r28 to i64
  %r30 = call ptr @bs_list_push(ptr %r27, i64 %r29)
  store ptr %r30, ptr %r16
  %r31 = load ptr, ptr %r16
  call void @bs_inc_rc(ptr @.str_47)
  %r32 = ptrtoint ptr @.str_47 to i64
  %r33 = call ptr @bs_list_push(ptr %r31, i64 %r32)
  store ptr %r33, ptr %r16
  %r34 = load ptr, ptr %r16
  %r35 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r35)
  %r36 = ptrtoint ptr %r35 to i64
  %r37 = call ptr @bs_list_push(ptr %r34, i64 %r36)
  store ptr %r37, ptr %r16
  %r38 = load ptr, ptr %r1
  %r39 = load ptr, ptr %r16
  %r40 = call ptr @bs_proc_exec(ptr %r38, ptr %r39)
  store i64 0, ptr %r41
  %r42 = getelementptr inbounds i8, ptr %r40, i64 16
  %r43 = load i64, ptr %r42
  %r44 = icmp eq i64 %r43, 1
  br i1 %r44, label %m_arm_5, label %m_next_6
m_arm_5:
  %r45 = getelementptr inbounds i8, ptr %r40, i64 24
  %r46 = load i64, ptr %r45
  %r48 = inttoptr i64 %r46 to ptr
  store ptr %r48, ptr %r47
  %r49 = ptrtoint ptr @.str_4 to i64
  store i64 %r49, ptr %r41
  br label %m_end_4
m_next_6:
  %r50 = getelementptr inbounds i8, ptr %r40, i64 16
  %r51 = load i64, ptr %r50
  %r52 = icmp eq i64 %r51, 0
  br i1 %r52, label %m_arm_7, label %m_next_8
m_arm_7:
  %r53 = getelementptr inbounds i8, ptr %r40, i64 24
  %r54 = load i64, ptr %r53
  %r56 = inttoptr i64 %r54 to ptr
  store ptr %r56, ptr %r55
  %r57 = load ptr, ptr %r55
  %r58 = ptrtoint ptr %r57 to i64
  store i64 %r58, ptr %r41
  br label %m_end_4
m_next_8:
  br label %m_end_4
m_end_4:
  %r59 = load i64, ptr %r41
  %r60 = inttoptr i64 %r59 to ptr
  call void @bs_inc_rc(ptr %r60)
  %r61 = load ptr, ptr %r16
  %r62 = icmp ne ptr %r61, %r60
  br i1 %r62, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r61)
  br label %arc_s_10
arc_s_10:
  ret ptr %r60
}

define internal ptr @bs_fn_boundaries_main_bs_compute_iface_hash(ptr %arg_mods, ptr %arg_entry_rel) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r9 = alloca ptr
  %r16 = alloca i64
  %r17 = alloca ptr
  %r37 = alloca i64
  %r38 = alloca ptr
  %r50 = alloca i64
  %r70 = alloca i64
  %r71 = alloca ptr
  %r98 = alloca i64
  %r99 = alloca ptr
  %r111 = alloca i64
  %r131 = alloca i64
  %r132 = alloca ptr
  %r144 = alloca i64
  %r165 = alloca i64
  %r166 = alloca ptr
  %r175 = alloca i64
  %r182 = alloca i64
  store ptr %arg_mods, ptr %r1
  store ptr %arg_entry_rel, ptr %r2
  %r3 = call ptr @bs_list_alloc(i64 1)
  %r4 = getelementptr inbounds i8, ptr %r3, i64 24
  %r5 = load ptr, ptr %r4
  %r6 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r6)
  %r7 = ptrtoint ptr %r6 to i64
  %r8 = getelementptr inbounds i64, ptr %r5, i64 0
  store i64 %r7, ptr %r8
  store ptr %r3, ptr %r9
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 12
  %r12 = load i32, ptr %r11
  %r13 = zext i32 %r12 to i64
  %r14 = getelementptr inbounds i8, ptr %r10, i64 24
  %r15 = load ptr, ptr %r14
  store i64 0, ptr %r16
  br label %f_c_1
f_c_1:
  %r18 = load i64, ptr %r16
  %r19 = icmp slt i64 %r18, %r13
  br i1 %r19, label %f_b_2, label %f_e_4
f_b_2:
  %r20 = getelementptr inbounds i64, ptr %r15, i64 %r18
  %r21 = load i64, ptr %r20
  %r22 = inttoptr i64 %r21 to ptr
  store ptr %r22, ptr %r17
  %r23 = load ptr, ptr %r9
  %r24 = load ptr, ptr %r17
  %r25 = getelementptr inbounds i8, ptr %r24, i64 16
  %r26 = load ptr, ptr %r25
  call void @bs_inc_rc(ptr %r26)
  %r27 = ptrtoint ptr %r26 to i64
  %r28 = call ptr @bs_list_push(ptr %r23, i64 %r27)
  store ptr %r28, ptr %r9
  %r29 = load ptr, ptr %r17
  %r30 = getelementptr inbounds i8, ptr %r29, i64 48
  %r31 = load ptr, ptr %r30
  %r32 = getelementptr inbounds i8, ptr %r31, i64 12
  %r33 = load i32, ptr %r32
  %r34 = zext i32 %r33 to i64
  %r35 = getelementptr inbounds i8, ptr %r31, i64 24
  %r36 = load ptr, ptr %r35
  store i64 0, ptr %r37
  br label %f_c_5
f_c_5:
  %r39 = load i64, ptr %r37
  %r40 = icmp slt i64 %r39, %r34
  br i1 %r40, label %f_b_6, label %f_e_8
f_b_6:
  %r41 = getelementptr inbounds i64, ptr %r36, i64 %r39
  %r42 = load i64, ptr %r41
  %r43 = inttoptr i64 %r42 to ptr
  store ptr %r43, ptr %r38
  %r44 = load ptr, ptr %r38
  %r45 = getelementptr inbounds i8, ptr %r44, i64 40
  %r46 = load ptr, ptr %r45
  %r47 = getelementptr inbounds i8, ptr %r46, i64 12
  %r48 = load i32, ptr %r47
  %r49 = zext i32 %r48 to i64
  store i64 %r49, ptr %r50
  %r51 = load ptr, ptr %r9
  %r52 = load ptr, ptr %r38
  %r53 = getelementptr inbounds i8, ptr %r52, i64 24
  %r54 = load ptr, ptr %r53
  %r55 = call ptr @bs_str_concat(ptr @.str_97, ptr %r54)
  %r56 = call ptr @bs_str_concat(ptr %r55, ptr @.str_34)
  %r57 = load i64, ptr %r50
  %r58 = call ptr @bs_int_to_str(i64 %r57)
  %r59 = call ptr @bs_str_concat(ptr %r56, ptr %r58)
  call void @bs_inc_rc(ptr %r59)
  %r60 = ptrtoint ptr %r59 to i64
  %r61 = call ptr @bs_list_push(ptr %r51, i64 %r60)
  store ptr %r61, ptr %r9
  %r62 = load ptr, ptr %r38
  %r63 = getelementptr inbounds i8, ptr %r62, i64 40
  %r64 = load ptr, ptr %r63
  %r65 = getelementptr inbounds i8, ptr %r64, i64 12
  %r66 = load i32, ptr %r65
  %r67 = zext i32 %r66 to i64
  %r68 = getelementptr inbounds i8, ptr %r64, i64 24
  %r69 = load ptr, ptr %r68
  store i64 0, ptr %r70
  br label %f_c_9
f_c_9:
  %r72 = load i64, ptr %r70
  %r73 = icmp slt i64 %r72, %r67
  br i1 %r73, label %f_b_10, label %f_e_12
f_b_10:
  %r74 = getelementptr inbounds i64, ptr %r69, i64 %r72
  %r75 = load i64, ptr %r74
  %r76 = inttoptr i64 %r75 to ptr
  store ptr %r76, ptr %r71
  %r77 = load ptr, ptr %r9
  %r78 = load ptr, ptr %r71
  %r79 = getelementptr inbounds i8, ptr %r78, i64 16
  %r80 = load ptr, ptr %r79
  %r81 = call ptr @bs_str_concat(ptr %r80, ptr @.str_34)
  %r82 = load ptr, ptr %r71
  %r83 = getelementptr inbounds i8, ptr %r82, i64 24
  %r84 = load ptr, ptr %r83
  %r85 = call ptr @bs_str_concat(ptr %r81, ptr %r84)
  call void @bs_inc_rc(ptr %r85)
  %r86 = ptrtoint ptr %r85 to i64
  %r87 = call ptr @bs_list_push(ptr %r77, i64 %r86)
  store ptr %r87, ptr %r9
  br label %f_s_11
f_s_11:
  %r88 = add i64 %r72, 1
  store i64 %r88, ptr %r70
  br label %f_c_9
f_e_12:
  br label %f_s_7
f_s_7:
  %r89 = add i64 %r39, 1
  store i64 %r89, ptr %r37
  br label %f_c_5
f_e_8:
  %r90 = load ptr, ptr %r17
  %r91 = getelementptr inbounds i8, ptr %r90, i64 56
  %r92 = load ptr, ptr %r91
  %r93 = getelementptr inbounds i8, ptr %r92, i64 12
  %r94 = load i32, ptr %r93
  %r95 = zext i32 %r94 to i64
  %r96 = getelementptr inbounds i8, ptr %r92, i64 24
  %r97 = load ptr, ptr %r96
  store i64 0, ptr %r98
  br label %f_c_13
f_c_13:
  %r100 = load i64, ptr %r98
  %r101 = icmp slt i64 %r100, %r95
  br i1 %r101, label %f_b_14, label %f_e_16
f_b_14:
  %r102 = getelementptr inbounds i64, ptr %r97, i64 %r100
  %r103 = load i64, ptr %r102
  %r104 = inttoptr i64 %r103 to ptr
  store ptr %r104, ptr %r99
  %r105 = load ptr, ptr %r99
  %r106 = getelementptr inbounds i8, ptr %r105, i64 40
  %r107 = load ptr, ptr %r106
  %r108 = getelementptr inbounds i8, ptr %r107, i64 12
  %r109 = load i32, ptr %r108
  %r110 = zext i32 %r109 to i64
  store i64 %r110, ptr %r111
  %r112 = load ptr, ptr %r9
  %r113 = load ptr, ptr %r99
  %r114 = getelementptr inbounds i8, ptr %r113, i64 24
  %r115 = load ptr, ptr %r114
  %r116 = call ptr @bs_str_concat(ptr @.str_98, ptr %r115)
  %r117 = call ptr @bs_str_concat(ptr %r116, ptr @.str_34)
  %r118 = load i64, ptr %r111
  %r119 = call ptr @bs_int_to_str(i64 %r118)
  %r120 = call ptr @bs_str_concat(ptr %r117, ptr %r119)
  call void @bs_inc_rc(ptr %r120)
  %r121 = ptrtoint ptr %r120 to i64
  %r122 = call ptr @bs_list_push(ptr %r112, i64 %r121)
  store ptr %r122, ptr %r9
  %r123 = load ptr, ptr %r99
  %r124 = getelementptr inbounds i8, ptr %r123, i64 40
  %r125 = load ptr, ptr %r124
  %r126 = getelementptr inbounds i8, ptr %r125, i64 12
  %r127 = load i32, ptr %r126
  %r128 = zext i32 %r127 to i64
  %r129 = getelementptr inbounds i8, ptr %r125, i64 24
  %r130 = load ptr, ptr %r129
  store i64 0, ptr %r131
  br label %f_c_17
f_c_17:
  %r133 = load i64, ptr %r131
  %r134 = icmp slt i64 %r133, %r128
  br i1 %r134, label %f_b_18, label %f_e_20
f_b_18:
  %r135 = getelementptr inbounds i64, ptr %r130, i64 %r133
  %r136 = load i64, ptr %r135
  %r137 = inttoptr i64 %r136 to ptr
  store ptr %r137, ptr %r132
  %r138 = load ptr, ptr %r132
  %r139 = getelementptr inbounds i8, ptr %r138, i64 24
  %r140 = load ptr, ptr %r139
  %r141 = getelementptr inbounds i8, ptr %r140, i64 12
  %r142 = load i32, ptr %r141
  %r143 = zext i32 %r142 to i64
  store i64 %r143, ptr %r144
  %r145 = load ptr, ptr %r9
  %r146 = load ptr, ptr %r132
  %r147 = getelementptr inbounds i8, ptr %r146, i64 16
  %r148 = load ptr, ptr %r147
  %r149 = call ptr @bs_str_concat(ptr %r148, ptr @.str_34)
  %r150 = load i64, ptr %r144
  %r151 = call ptr @bs_int_to_str(i64 %r150)
  %r152 = call ptr @bs_str_concat(ptr %r149, ptr %r151)
  call void @bs_inc_rc(ptr %r152)
  %r153 = ptrtoint ptr %r152 to i64
  %r154 = call ptr @bs_list_push(ptr %r145, i64 %r153)
  store ptr %r154, ptr %r9
  br label %f_s_19
f_s_19:
  %r155 = add i64 %r133, 1
  store i64 %r155, ptr %r131
  br label %f_c_17
f_e_20:
  br label %f_s_15
f_s_15:
  %r156 = add i64 %r100, 1
  store i64 %r156, ptr %r98
  br label %f_c_13
f_e_16:
  %r157 = load ptr, ptr %r17
  %r158 = getelementptr inbounds i8, ptr %r157, i64 64
  %r159 = load ptr, ptr %r158
  %r160 = getelementptr inbounds i8, ptr %r159, i64 12
  %r161 = load i32, ptr %r160
  %r162 = zext i32 %r161 to i64
  %r163 = getelementptr inbounds i8, ptr %r159, i64 24
  %r164 = load ptr, ptr %r163
  store i64 0, ptr %r165
  br label %f_c_21
f_c_21:
  %r167 = load i64, ptr %r165
  %r168 = icmp slt i64 %r167, %r162
  br i1 %r168, label %f_b_22, label %f_e_24
f_b_22:
  %r169 = getelementptr inbounds i64, ptr %r164, i64 %r167
  %r170 = load i64, ptr %r169
  %r171 = inttoptr i64 %r170 to ptr
  store ptr %r171, ptr %r166
  %r172 = load ptr, ptr %r166
  %r173 = getelementptr inbounds i8, ptr %r172, i64 16
  %r174 = load i1, ptr %r173
  store i64 0, ptr %r175
  br i1 %r174, label %if_t_25, label %if_e_26
if_t_25:
  %r176 = load ptr, ptr %r166
  %r177 = getelementptr inbounds i8, ptr %r176, i64 48
  %r178 = load ptr, ptr %r177
  %r179 = getelementptr inbounds i8, ptr %r178, i64 12
  %r180 = load i32, ptr %r179
  %r181 = zext i32 %r180 to i64
  store i64 %r181, ptr %r182
  %r183 = load ptr, ptr %r9
  %r184 = load ptr, ptr %r166
  %r185 = getelementptr inbounds i8, ptr %r184, i64 32
  %r186 = load ptr, ptr %r185
  %r187 = call ptr @bs_str_concat(ptr @.str_99, ptr %r186)
  %r188 = call ptr @bs_str_concat(ptr %r187, ptr @.str_34)
  %r189 = load i64, ptr %r182
  %r190 = call ptr @bs_int_to_str(i64 %r189)
  %r191 = call ptr @bs_str_concat(ptr %r188, ptr %r190)
  %r192 = call ptr @bs_str_concat(ptr %r191, ptr @.str_34)
  %r193 = load ptr, ptr %r166
  %r194 = getelementptr inbounds i8, ptr %r193, i64 56
  %r195 = load ptr, ptr %r194
  %r196 = call ptr @bs_str_concat(ptr %r192, ptr %r195)
  call void @bs_inc_rc(ptr %r196)
  %r197 = ptrtoint ptr %r196 to i64
  %r198 = call ptr @bs_list_push(ptr %r183, i64 %r197)
  store ptr %r198, ptr %r9
  store i64 0, ptr %r175
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r199 = load i64, ptr %r175
  br label %f_s_23
f_s_23:
  %r200 = add i64 %r167, 1
  store i64 %r200, ptr %r165
  br label %f_c_21
f_e_24:
  br label %f_s_3
f_s_3:
  %r201 = add i64 %r18, 1
  store i64 %r201, ptr %r16
  br label %f_c_1
f_e_4:
  %r202 = load ptr, ptr %r9
  %r203 = call ptr @bs_list_join(ptr %r202, ptr @.str_100)
  %r204 = call ptr @bs_sha256(ptr %r203)
  %r205 = call ptr @bs_str_slice(ptr %r204, i64 0, i64 12)
  %r206 = load ptr, ptr %r9
  %r207 = icmp ne ptr %r206, %r205
  br i1 %r207, label %arc_d_28, label %arc_s_29
arc_d_28:
  call void @bs_dec_rc(ptr %r206)
  br label %arc_s_29
arc_s_29:
  ret ptr %r205
}

define internal i1 @bs_fn_boundaries_main_bs_rt_bs_matches_os(ptr %arg_rf, i1 %arg_is_win) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i1
  %r8 = alloca i64
  %r14 = alloca i64
  %r21 = alloca i64
  store ptr %arg_rf, ptr %r1
  store i1 %arg_is_win, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call i8 @bs_str_ends_with(ptr %r3, ptr @.str_13)
  %r5 = icmp ne i8 %r4, 0
  %r7 = xor i1 %r5, true
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  ret i1 false
if_e_2:
  br label %if_x_3
if_x_3:
  %r9 = load i64, ptr %r8
  %r10 = icmp ne i64 %r9, 0
  %r11 = load ptr, ptr %r1
  %r12 = call i8 @bs_str_ends_with(ptr %r11, ptr @.str_101)
  %r13 = icmp ne i8 %r12, 0
  store i64 0, ptr %r14
  br i1 %r13, label %if_t_4, label %if_e_5
if_t_4:
  %r15 = load i1, ptr %r2
  ret i1 %r15
if_e_5:
  br label %if_x_6
if_x_6:
  %r16 = load i64, ptr %r14
  %r17 = icmp ne i64 %r16, 0
  %r18 = load ptr, ptr %r1
  %r19 = call i8 @bs_str_ends_with(ptr %r18, ptr @.str_102)
  %r20 = icmp ne i8 %r19, 0
  store i64 0, ptr %r21
  br i1 %r20, label %if_t_7, label %if_e_8
if_t_7:
  %r22 = load i1, ptr %r2
  %r24 = xor i1 %r22, true
  ret i1 %r24
if_e_8:
  br label %if_x_9
if_x_9:
  %r25 = load i64, ptr %r21
  %r26 = icmp ne i64 %r25, 0
  ret i1 true
}

define internal ptr @bs_fn_boundaries_main_bs_compute_build_fp(ptr %arg_root, ptr %arg_raw_toml, ptr %arg_out_bin, i1 %arg_release, i1 %arg_is_lib) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca i1
  %r5 = alloca i1
  %r9 = alloca ptr
  %r17 = alloca i64
  %r25 = alloca i64
  %r37 = alloca ptr
  %r44 = alloca ptr
  %r49 = alloca ptr
  %r54 = alloca i64
  %r64 = alloca ptr
  %r70 = alloca ptr
  %r75 = alloca ptr
  %r84 = alloca ptr
  %r89 = alloca i64
  %r94 = alloca ptr
  %r102 = alloca i1
  %r108 = alloca ptr
  %r115 = alloca ptr
  %r122 = alloca i64
  %r123 = alloca ptr
  %r132 = alloca i64
  %r140 = alloca ptr
  %r145 = alloca ptr
  %r167 = alloca i64
  %r168 = alloca ptr
  %r181 = alloca ptr
  %r186 = alloca ptr
  %r190 = alloca ptr
  store ptr %arg_root, ptr %r1
  store ptr %arg_raw_toml, ptr %r2
  store ptr %arg_out_bin, ptr %r3
  store i1 %arg_release, ptr %r4
  store i1 %arg_is_lib, ptr %r5
  %r6 = load ptr, ptr %r1
  %r7 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r6, ptr @.str_4)
  %r8 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r7)
  store ptr %r8, ptr %r9
  %r10 = call ptr @bs_list_alloc(i64 4)
  %r11 = getelementptr inbounds i8, ptr %r10, i64 24
  %r12 = load ptr, ptr %r11
  %r13 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r13)
  %r14 = ptrtoint ptr %r13 to i64
  %r15 = getelementptr inbounds i64, ptr %r12, i64 0
  store i64 %r14, ptr %r15
  %r16 = load i1, ptr %r4
  store i64 0, ptr %r17
  br i1 %r16, label %if_t_1, label %if_e_2
if_t_1:
  %r18 = ptrtoint ptr @.str_103 to i64
  store i64 %r18, ptr %r17
  br label %if_x_3
if_e_2:
  %r19 = ptrtoint ptr @.str_104 to i64
  store i64 %r19, ptr %r17
  br label %if_x_3
if_x_3:
  %r20 = load i64, ptr %r17
  %r21 = inttoptr i64 %r20 to ptr
  call void @bs_inc_rc(ptr %r21)
  %r22 = ptrtoint ptr %r21 to i64
  %r23 = getelementptr inbounds i64, ptr %r12, i64 1
  store i64 %r22, ptr %r23
  %r24 = load i1, ptr %r5
  store i64 0, ptr %r25
  br i1 %r24, label %if_t_4, label %if_e_5
if_t_4:
  %r26 = ptrtoint ptr @.str_105 to i64
  store i64 %r26, ptr %r25
  br label %if_x_6
if_e_5:
  %r27 = ptrtoint ptr @.str_106 to i64
  store i64 %r27, ptr %r25
  br label %if_x_6
if_x_6:
  %r28 = load i64, ptr %r25
  %r29 = inttoptr i64 %r28 to ptr
  call void @bs_inc_rc(ptr %r29)
  %r30 = ptrtoint ptr %r29 to i64
  %r31 = getelementptr inbounds i64, ptr %r12, i64 2
  store i64 %r30, ptr %r31
  %r32 = load ptr, ptr %r2
  %r33 = call ptr @bs_sha256(ptr %r32)
  %r34 = call ptr @bs_str_slice(ptr %r33, i64 0, i64 16)
  call void @bs_inc_rc(ptr %r34)
  %r35 = ptrtoint ptr %r34 to i64
  %r36 = getelementptr inbounds i64, ptr %r12, i64 3
  store i64 %r35, ptr %r36
  store ptr %r10, ptr %r37
  %r38 = load ptr, ptr %r1
  %r39 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r38, ptr @.str_91)
  %r40 = call ptr @bs_fs_read(ptr %r39)
  %r41 = getelementptr inbounds i8, ptr %r40, i64 16
  %r42 = load i64, ptr %r41
  %r43 = icmp eq i64 %r42, 0
  br i1 %r43, label %coal_fb_7, label %coal_ok_8
coal_fb_7:
  store ptr @.str_4, ptr %r44
  br label %coal_end_9
coal_ok_8:
  %r45 = getelementptr inbounds i8, ptr %r40, i64 24
  %r46 = load i64, ptr %r45
  %r47 = inttoptr i64 %r46 to ptr
  store ptr %r47, ptr %r44
  br label %coal_end_9
coal_end_9:
  %r48 = load ptr, ptr %r44
  store ptr %r48, ptr %r49
  call void @bs_inc_rc(ptr %r48)
  %r50 = load ptr, ptr %r49
  %r51 = call i8 @bs_str_eq(ptr %r50, ptr @.str_4)
  %r52 = icmp ne i8 %r51, 0
  %r53 = xor i1 %r52, true
  store i64 0, ptr %r54
  br i1 %r53, label %if_t_10, label %if_e_11
if_t_10:
  %r55 = load ptr, ptr %r37
  %r56 = load ptr, ptr %r49
  %r57 = call ptr @bs_sha256(ptr %r56)
  %r58 = call ptr @bs_str_slice(ptr %r57, i64 0, i64 16)
  call void @bs_inc_rc(ptr %r58)
  %r59 = ptrtoint ptr %r58 to i64
  %r60 = call ptr @bs_list_push(ptr %r55, i64 %r59)
  store ptr %r60, ptr %r37
  store i64 0, ptr %r54
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r61 = load i64, ptr %r54
  %r62 = load ptr, ptr %r1
  %r63 = call ptr @bs_fn_boundaries_main_bs_find_rt_c(ptr %r62)
  store ptr %r63, ptr %r64
  %r65 = load ptr, ptr %r64
  %r66 = call ptr @bs_fs_read(ptr %r65)
  %r67 = getelementptr inbounds i8, ptr %r66, i64 16
  %r68 = load i64, ptr %r67
  %r69 = icmp eq i64 %r68, 0
  br i1 %r69, label %coal_fb_13, label %coal_ok_14
coal_fb_13:
  store ptr @.str_4, ptr %r70
  br label %coal_end_15
coal_ok_14:
  %r71 = getelementptr inbounds i8, ptr %r66, i64 24
  %r72 = load i64, ptr %r71
  %r73 = inttoptr i64 %r72 to ptr
  store ptr %r73, ptr %r70
  br label %coal_end_15
coal_end_15:
  %r74 = load ptr, ptr %r70
  store ptr %r74, ptr %r75
  call void @bs_inc_rc(ptr %r74)
  %r76 = load ptr, ptr %r37
  %r77 = load ptr, ptr %r75
  %r78 = call ptr @bs_sha256(ptr %r77)
  %r79 = call ptr @bs_str_slice(ptr %r78, i64 0, i64 16)
  call void @bs_inc_rc(ptr %r79)
  %r80 = ptrtoint ptr %r79 to i64
  %r81 = call ptr @bs_list_push(ptr %r76, i64 %r80)
  store ptr %r81, ptr %r37
  %r82 = load ptr, ptr %r1
  %r83 = call ptr @bs_fn_boundaries_main_bs_find_rt_bs_dir(ptr %r82)
  store ptr %r83, ptr %r84
  %r85 = load ptr, ptr %r84
  %r86 = call i8 @bs_str_eq(ptr %r85, ptr @.str_4)
  %r87 = icmp ne i8 %r86, 0
  %r88 = xor i1 %r87, true
  store i64 0, ptr %r89
  br i1 %r88, label %if_t_16, label %if_e_17
if_t_16:
  %r90 = call ptr @bs_env_get(ptr @.str_21)
  %r91 = getelementptr inbounds i8, ptr %r90, i64 16
  %r92 = load i64, ptr %r91
  %r93 = icmp eq i64 %r92, 0
  br i1 %r93, label %coal_fb_19, label %coal_ok_20
coal_fb_19:
  store ptr @.str_4, ptr %r94
  br label %coal_end_21
coal_ok_20:
  %r95 = getelementptr inbounds i8, ptr %r90, i64 24
  %r96 = load i64, ptr %r95
  %r97 = inttoptr i64 %r96 to ptr
  store ptr %r97, ptr %r94
  br label %coal_end_21
coal_end_21:
  %r98 = load ptr, ptr %r94
  %r99 = call i8 @bs_str_eq(ptr %r98, ptr @.str_4)
  %r100 = icmp ne i8 %r99, 0
  %r101 = xor i1 %r100, true
  store i1 %r101, ptr %r102
  %r103 = load ptr, ptr %r84
  %r104 = call ptr @bs_fs_list_dir(ptr %r103)
  %r105 = getelementptr inbounds i8, ptr %r104, i64 16
  %r106 = load i64, ptr %r105
  %r107 = icmp eq i64 %r106, 0
  br i1 %r107, label %coal_fb_22, label %coal_ok_23
coal_fb_22:
  %r109 = call ptr @bs_list_alloc(i64 0)
  store ptr %r109, ptr %r108
  br label %coal_end_24
coal_ok_23:
  %r110 = getelementptr inbounds i8, ptr %r104, i64 24
  %r111 = load i64, ptr %r110
  %r112 = inttoptr i64 %r111 to ptr
  store ptr %r112, ptr %r108
  br label %coal_end_24
coal_end_24:
  %r113 = load ptr, ptr %r108
  %r114 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r113)
  store ptr %r114, ptr %r115
  %r116 = load ptr, ptr %r115
  %r117 = getelementptr inbounds i8, ptr %r116, i64 12
  %r118 = load i32, ptr %r117
  %r119 = zext i32 %r118 to i64
  %r120 = getelementptr inbounds i8, ptr %r116, i64 24
  %r121 = load ptr, ptr %r120
  store i64 0, ptr %r122
  br label %f_c_25
f_c_25:
  %r124 = load i64, ptr %r122
  %r125 = icmp slt i64 %r124, %r119
  br i1 %r125, label %f_b_26, label %f_e_28
f_b_26:
  %r126 = getelementptr inbounds i64, ptr %r121, i64 %r124
  %r127 = load i64, ptr %r126
  %r128 = inttoptr i64 %r127 to ptr
  store ptr %r128, ptr %r123
  %r129 = load ptr, ptr %r123
  %r130 = load i1, ptr %r102
  %r131 = call i1 @bs_fn_boundaries_main_bs_rt_bs_matches_os(ptr %r129, i1 %r130)
  store i64 0, ptr %r132
  br i1 %r131, label %if_t_29, label %if_e_30
if_t_29:
  %r133 = load ptr, ptr %r84
  %r134 = load ptr, ptr %r123
  %r135 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r133, ptr %r134)
  %r136 = call ptr @bs_fs_read(ptr %r135)
  %r137 = getelementptr inbounds i8, ptr %r136, i64 16
  %r138 = load i64, ptr %r137
  %r139 = icmp eq i64 %r138, 0
  br i1 %r139, label %coal_fb_32, label %coal_ok_33
coal_fb_32:
  store ptr @.str_4, ptr %r140
  br label %coal_end_34
coal_ok_33:
  %r141 = getelementptr inbounds i8, ptr %r136, i64 24
  %r142 = load i64, ptr %r141
  %r143 = inttoptr i64 %r142 to ptr
  store ptr %r143, ptr %r140
  br label %coal_end_34
coal_end_34:
  %r144 = load ptr, ptr %r140
  store ptr %r144, ptr %r145
  call void @bs_inc_rc(ptr %r144)
  %r146 = load ptr, ptr %r37
  %r147 = load ptr, ptr %r123
  %r148 = call ptr @bs_str_concat(ptr @.str_107, ptr %r147)
  %r149 = call ptr @bs_str_concat(ptr %r148, ptr @.str_34)
  %r150 = load ptr, ptr %r145
  %r151 = call ptr @bs_sha256(ptr %r150)
  %r152 = call ptr @bs_str_slice(ptr %r151, i64 0, i64 16)
  %r153 = call ptr @bs_str_concat(ptr %r149, ptr %r152)
  call void @bs_inc_rc(ptr %r153)
  %r154 = ptrtoint ptr %r153 to i64
  %r155 = call ptr @bs_list_push(ptr %r146, i64 %r154)
  store ptr %r155, ptr %r37
  %r156 = load ptr, ptr %r145
  call void @bs_dec_rc(ptr %r156)
  store i64 0, ptr %r132
  br label %if_x_31
if_e_30:
  br label %if_x_31
if_x_31:
  %r157 = load i64, ptr %r132
  br label %f_s_27
f_s_27:
  %r158 = add i64 %r124, 1
  store i64 %r158, ptr %r122
  br label %f_c_25
f_e_28:
  %r159 = load ptr, ptr %r115
  call void @bs_dec_rc(ptr %r159)
  store i64 0, ptr %r89
  br label %if_x_18
if_e_17:
  br label %if_x_18
if_x_18:
  %r160 = load i64, ptr %r89
  %r161 = load ptr, ptr %r9
  %r162 = getelementptr inbounds i8, ptr %r161, i64 12
  %r163 = load i32, ptr %r162
  %r164 = zext i32 %r163 to i64
  %r165 = getelementptr inbounds i8, ptr %r161, i64 24
  %r166 = load ptr, ptr %r165
  store i64 0, ptr %r167
  br label %f_c_35
f_c_35:
  %r169 = load i64, ptr %r167
  %r170 = icmp slt i64 %r169, %r164
  br i1 %r170, label %f_b_36, label %f_e_38
f_b_36:
  %r171 = getelementptr inbounds i64, ptr %r166, i64 %r169
  %r172 = load i64, ptr %r171
  %r173 = inttoptr i64 %r172 to ptr
  store ptr %r173, ptr %r168
  %r174 = load ptr, ptr %r1
  %r175 = load ptr, ptr %r168
  %r176 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r174, ptr %r175)
  %r177 = call ptr @bs_fs_read(ptr %r176)
  %r178 = getelementptr inbounds i8, ptr %r177, i64 16
  %r179 = load i64, ptr %r178
  %r180 = icmp eq i64 %r179, 0
  br i1 %r180, label %coal_fb_39, label %coal_ok_40
coal_fb_39:
  store ptr @.str_4, ptr %r181
  br label %coal_end_41
coal_ok_40:
  %r182 = getelementptr inbounds i8, ptr %r177, i64 24
  %r183 = load i64, ptr %r182
  %r184 = inttoptr i64 %r183 to ptr
  store ptr %r184, ptr %r181
  br label %coal_end_41
coal_end_41:
  %r185 = load ptr, ptr %r181
  store ptr %r185, ptr %r186
  call void @bs_inc_rc(ptr %r185)
  %r187 = load ptr, ptr %r186
  %r188 = call ptr @bs_sha256(ptr %r187)
  %r189 = call ptr @bs_str_slice(ptr %r188, i64 0, i64 16)
  store ptr %r189, ptr %r190
  %r191 = load ptr, ptr %r37
  %r192 = load ptr, ptr %r168
  %r193 = call ptr @bs_str_concat(ptr %r192, ptr @.str_34)
  %r194 = load ptr, ptr %r190
  %r195 = call ptr @bs_str_concat(ptr %r193, ptr %r194)
  call void @bs_inc_rc(ptr %r195)
  %r196 = ptrtoint ptr %r195 to i64
  %r197 = call ptr @bs_list_push(ptr %r191, i64 %r196)
  store ptr %r197, ptr %r37
  %r198 = load ptr, ptr %r190
  call void @bs_dec_rc(ptr %r198)
  %r199 = load ptr, ptr %r186
  call void @bs_dec_rc(ptr %r199)
  br label %f_s_37
f_s_37:
  %r200 = add i64 %r169, 1
  store i64 %r200, ptr %r167
  br label %f_c_35
f_e_38:
  %r201 = load ptr, ptr %r37
  %r202 = call ptr @bs_list_join(ptr %r201, ptr @.str_100)
  %r203 = call ptr @bs_sha256(ptr %r202)
  %r204 = call ptr @bs_str_slice(ptr %r203, i64 0, i64 24)
  %r205 = load ptr, ptr %r84
  %r206 = icmp ne ptr %r205, %r204
  br i1 %r206, label %arc_d_42, label %arc_s_43
arc_d_42:
  call void @bs_dec_rc(ptr %r205)
  br label %arc_s_43
arc_s_43:
  %r207 = load ptr, ptr %r75
  %r208 = icmp ne ptr %r207, %r204
  br i1 %r208, label %arc_d_44, label %arc_s_45
arc_d_44:
  call void @bs_dec_rc(ptr %r207)
  br label %arc_s_45
arc_s_45:
  %r209 = load ptr, ptr %r64
  %r210 = icmp ne ptr %r209, %r204
  br i1 %r210, label %arc_d_46, label %arc_s_47
arc_d_46:
  call void @bs_dec_rc(ptr %r209)
  br label %arc_s_47
arc_s_47:
  %r211 = load ptr, ptr %r49
  %r212 = icmp ne ptr %r211, %r204
  br i1 %r212, label %arc_d_48, label %arc_s_49
arc_d_48:
  call void @bs_dec_rc(ptr %r211)
  br label %arc_s_49
arc_s_49:
  %r213 = load ptr, ptr %r37
  %r214 = icmp ne ptr %r213, %r204
  br i1 %r214, label %arc_d_50, label %arc_s_51
arc_d_50:
  call void @bs_dec_rc(ptr %r213)
  br label %arc_s_51
arc_s_51:
  %r215 = load ptr, ptr %r9
  %r216 = icmp ne ptr %r215, %r204
  br i1 %r216, label %arc_d_52, label %arc_s_53
arc_d_52:
  call void @bs_dec_rc(ptr %r215)
  br label %arc_s_53
arc_s_53:
  ret ptr %r204
}

define internal i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %arg_root, ptr %arg_out_bin, ptr %arg_ir_subdir, i1 %arg_release, i1 %arg_is_lib, i1 %arg_as_json, ptr %arg_extra_entry_path, ptr %arg_extra_entry_src) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca i1
  %r5 = alloca i1
  %r6 = alloca i1
  %r7 = alloca ptr
  %r8 = alloca ptr
  %r11 = alloca ptr
  %r17 = alloca ptr
  %r22 = alloca ptr
  %r26 = alloca i64
  %r37 = alloca ptr
  %r38 = alloca ptr
  %r39 = alloca i1
  %r40 = alloca i1
  %r54 = alloca i64
  %r66 = alloca ptr
  %r74 = alloca i64
  %r76 = alloca i64
  %r81 = alloca ptr
  %r83 = alloca i64
  %r102 = alloca ptr
  %r105 = alloca ptr
  %r117 = alloca i64
  %r118 = alloca i1
  %r119 = alloca i1
  %r132 = alloca i64
  %r136 = alloca i64
  %r147 = alloca ptr
  store ptr %arg_root, ptr %r1
  store ptr %arg_out_bin, ptr %r2
  store ptr %arg_ir_subdir, ptr %r3
  store i1 %arg_release, ptr %r4
  store i1 %arg_is_lib, ptr %r5
  store i1 %arg_as_json, ptr %r6
  store ptr %arg_extra_entry_path, ptr %r7
  store ptr %arg_extra_entry_src, ptr %r8
  %r9 = load ptr, ptr %r1
  %r10 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r9, ptr @.str_51)
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r11
  %r13 = call ptr @bs_fs_read(ptr %r12)
  %r14 = getelementptr inbounds i8, ptr %r13, i64 16
  %r15 = load i64, ptr %r14
  %r16 = icmp eq i64 %r15, 0
  br i1 %r16, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r17
  br label %coal_end_3
coal_ok_2:
  %r18 = getelementptr inbounds i8, ptr %r13, i64 24
  %r19 = load i64, ptr %r18
  %r20 = inttoptr i64 %r19 to ptr
  store ptr %r20, ptr %r17
  br label %coal_end_3
coal_end_3:
  %r21 = load ptr, ptr %r17
  store ptr %r21, ptr %r22
  call void @bs_inc_rc(ptr %r21)
  %r23 = load ptr, ptr %r22
  %r24 = call i8 @bs_str_eq(ptr %r23, ptr @.str_4)
  %r25 = icmp ne i8 %r24, 0
  store i64 0, ptr %r26
  br i1 %r25, label %if_t_4, label %if_e_5
if_t_4:
  %r27 = load ptr, ptr %r1
  %r28 = call ptr @bs_str_concat(ptr @.str_108, ptr %r27)
  call void @bs_cli_print(ptr %r28)
  %r29 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r29)
  %r30 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r30)
  ret i64 1
if_e_5:
  br label %if_x_6
if_x_6:
  %r31 = load i64, ptr %r26
  %r32 = load ptr, ptr %r1
  %r33 = load ptr, ptr %r3
  %r34 = call ptr @bs_str_concat(ptr @.str_109, ptr %r33)
  %r35 = call ptr @bs_str_concat(ptr %r34, ptr @.str_110)
  %r36 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r32, ptr %r35)
  store ptr %r36, ptr %r37
  store ptr @.str_4, ptr %r38
  %r41 = load ptr, ptr %r7
  %r42 = call i8 @bs_str_eq(ptr %r41, ptr @.str_4)
  %r43 = icmp ne i8 %r42, 0
  store i1 %r43, ptr %r40
  br i1 %r43, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r44 = load ptr, ptr %r22
  %r45 = call i8 @bs_str_contains(ptr %r44, ptr @.str_70)
  %r46 = icmp ne i8 %r45, 0
  %r48 = xor i1 %r46, true
  store i1 %r48, ptr %r40
  br label %sc_end_8
sc_end_8:
  %r49 = load i1, ptr %r40
  store i1 %r49, ptr %r39
  br i1 %r49, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r50 = load ptr, ptr %r2
  %r51 = call i8 @bs_fs_exists(ptr %r50)
  %r52 = icmp ne i8 %r51, 0
  store i1 %r52, ptr %r39
  br label %sc_end_10
sc_end_10:
  %r53 = load i1, ptr %r39
  store i64 0, ptr %r54
  br i1 %r53, label %if_t_11, label %if_e_12
if_t_11:
  %r55 = load ptr, ptr %r1
  %r56 = load ptr, ptr %r22
  %r57 = load ptr, ptr %r2
  %r58 = load i1, ptr %r4
  %r59 = load i1, ptr %r5
  %r60 = call ptr @bs_fn_boundaries_main_bs_compute_build_fp(ptr %r55, ptr %r56, ptr %r57, i1 %r58, i1 %r59)
  store ptr %r60, ptr %r38
  %r61 = load ptr, ptr %r37
  %r62 = call ptr @bs_fs_read(ptr %r61)
  %r63 = getelementptr inbounds i8, ptr %r62, i64 16
  %r64 = load i64, ptr %r63
  %r65 = icmp eq i64 %r64, 0
  br i1 %r65, label %coal_fb_14, label %coal_ok_15
coal_fb_14:
  store ptr @.str_4, ptr %r66
  br label %coal_end_16
coal_ok_15:
  %r67 = getelementptr inbounds i8, ptr %r62, i64 24
  %r68 = load i64, ptr %r67
  %r69 = inttoptr i64 %r68 to ptr
  store ptr %r69, ptr %r66
  br label %coal_end_16
coal_end_16:
  %r70 = load ptr, ptr %r66
  %r71 = load ptr, ptr %r38
  %r72 = call i8 @bs_str_eq(ptr %r70, ptr %r71)
  %r73 = icmp ne i8 %r72, 0
  store i64 0, ptr %r74
  br i1 %r73, label %if_t_17, label %if_e_18
if_t_17:
  %r75 = load i1, ptr %r4
  store i64 0, ptr %r76
  br i1 %r75, label %if_t_20, label %if_e_21
if_t_20:
  %r77 = ptrtoint ptr @.str_111 to i64
  store i64 %r77, ptr %r76
  br label %if_x_22
if_e_21:
  %r78 = ptrtoint ptr @.str_112 to i64
  store i64 %r78, ptr %r76
  br label %if_x_22
if_x_22:
  %r79 = load i64, ptr %r76
  %r80 = inttoptr i64 %r79 to ptr
  store ptr %r80, ptr %r81
  call void @bs_inc_rc(ptr %r80)
  %r82 = load i1, ptr %r6
  store i64 0, ptr %r83
  br i1 %r82, label %if_t_23, label %if_e_24
if_t_23:
  %r84 = load ptr, ptr %r2
  %r85 = call ptr @bs_str_concat(ptr @.str_113, ptr %r84)
  %r86 = call ptr @bs_str_concat(ptr %r85, ptr @.str_114)
  call void @bs_cli_print(ptr %r86)
  store i64 0, ptr %r83
  br label %if_x_25
if_e_24:
  %r87 = load ptr, ptr %r2
  %r88 = call ptr @bs_str_concat(ptr @.str_115, ptr %r87)
  %r89 = call ptr @bs_str_concat(ptr %r88, ptr @.str_116)
  %r90 = load ptr, ptr %r81
  %r91 = call ptr @bs_str_concat(ptr %r89, ptr %r90)
  %r92 = call ptr @bs_str_concat(ptr %r91, ptr @.str_117)
  call void @bs_cli_print(ptr %r92)
  store i64 0, ptr %r83
  br label %if_x_25
if_x_25:
  %r93 = load i64, ptr %r83
  %r94 = load ptr, ptr %r81
  call void @bs_dec_rc(ptr %r94)
  %r95 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r95)
  %r96 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r96)
  %r97 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r97)
  ret i64 0
if_e_18:
  br label %if_x_19
if_x_19:
  %r98 = load i64, ptr %r74
  store i64 %r98, ptr %r54
  br label %if_x_13
if_e_12:
  br label %if_x_13
if_x_13:
  %r99 = load i64, ptr %r54
  %r100 = load ptr, ptr %r22
  %r101 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r100)
  store ptr %r101, ptr %r102
  %r103 = load ptr, ptr %r1
  %r104 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r103)
  store ptr %r104, ptr %r105
  %r106 = load ptr, ptr %r1
  %r107 = load ptr, ptr %r102
  %r108 = load ptr, ptr %r105
  %r109 = load ptr, ptr %r2
  %r110 = load ptr, ptr %r3
  %r111 = load i1, ptr %r4
  %r112 = load i1, ptr %r5
  %r113 = load i1, ptr %r6
  %r114 = load ptr, ptr %r7
  %r115 = load ptr, ptr %r8
  %r116 = call i64 @bs_fn_boundaries_main_bs_build_project_with_mods(ptr %r106, ptr %r107, ptr %r108, ptr %r109, ptr %r110, i1 %r111, i1 %r112, i1 %r113, ptr %r114, ptr %r115)
  store i64 %r116, ptr %r117
  %r120 = load i64, ptr %r117
  %r121 = icmp eq i64 %r120, 0
  store i1 %r121, ptr %r119
  br i1 %r121, label %sc_rhs_26, label %sc_end_27
sc_rhs_26:
  %r122 = load ptr, ptr %r7
  %r123 = call i8 @bs_str_eq(ptr %r122, ptr @.str_4)
  %r124 = icmp ne i8 %r123, 0
  store i1 %r124, ptr %r119
  br label %sc_end_27
sc_end_27:
  %r125 = load i1, ptr %r119
  store i1 %r125, ptr %r118
  br i1 %r125, label %sc_rhs_28, label %sc_end_29
sc_rhs_28:
  %r126 = load ptr, ptr %r22
  %r127 = call i8 @bs_str_contains(ptr %r126, ptr @.str_70)
  %r128 = icmp ne i8 %r127, 0
  %r130 = xor i1 %r128, true
  store i1 %r130, ptr %r118
  br label %sc_end_29
sc_end_29:
  %r131 = load i1, ptr %r118
  store i64 0, ptr %r132
  br i1 %r131, label %if_t_30, label %if_e_31
if_t_30:
  %r133 = load ptr, ptr %r38
  %r134 = call i8 @bs_str_eq(ptr %r133, ptr @.str_4)
  %r135 = icmp ne i8 %r134, 0
  store i64 0, ptr %r136
  br i1 %r135, label %if_t_33, label %if_e_34
if_t_33:
  %r137 = load ptr, ptr %r1
  %r138 = load ptr, ptr %r22
  %r139 = load ptr, ptr %r2
  %r140 = load i1, ptr %r4
  %r141 = load i1, ptr %r5
  %r142 = call ptr @bs_fn_boundaries_main_bs_compute_build_fp(ptr %r137, ptr %r138, ptr %r139, i1 %r140, i1 %r141)
  store ptr %r142, ptr %r38
  store i64 0, ptr %r136
  br label %if_x_35
if_e_34:
  br label %if_x_35
if_x_35:
  %r143 = load i64, ptr %r136
  %r144 = load ptr, ptr %r37
  %r145 = load ptr, ptr %r38
  %r146 = call ptr @bs_fs_write(ptr %r144, ptr %r145)
  store ptr %r146, ptr %r147
  %r148 = load ptr, ptr %r147
  call void @bs_dec_rc(ptr %r148)
  store i64 0, ptr %r132
  br label %if_x_32
if_e_31:
  br label %if_x_32
if_x_32:
  %r149 = load i64, ptr %r132
  %r150 = load i64, ptr %r117
  %r151 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r151)
  %r152 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r152)
  %r153 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r153)
  %r154 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r154)
  %r155 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r155)
  ret i64 %r150
}

define internal i64 @bs_fn_boundaries_main_bs_build_project_with_mods(ptr %arg_root, ptr %arg_manifest, ptr %arg_base_mods, ptr %arg_out_bin, ptr %arg_ir_subdir, i1 %arg_release, i1 %arg_is_lib, i1 %arg_as_json, ptr %arg_extra_entry_path, ptr %arg_extra_entry_src) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r5 = alloca ptr
  %r6 = alloca i1
  %r7 = alloca i1
  %r8 = alloca i1
  %r9 = alloca ptr
  %r10 = alloca ptr
  %r12 = alloca ptr
  %r19 = alloca i64
  %r20 = alloca ptr
  %r35 = alloca i64
  %r50 = alloca ptr
  %r54 = alloca ptr
  %r55 = alloca i1
  %r65 = alloca i64
  %r72 = alloca i64
  %r73 = alloca ptr
  %r90 = alloca ptr
  %r93 = alloca ptr
  %r96 = alloca ptr
  %r99 = alloca ptr
  %r102 = alloca ptr
  %r105 = alloca ptr
  %r107 = alloca ptr
  %r109 = alloca i64
  %r114 = alloca ptr
  %r117 = alloca ptr
  %r123 = alloca ptr
  %r128 = alloca ptr
  %r132 = alloca i64
  %r151 = alloca i64
  %r156 = alloca ptr
  %r160 = alloca i64
  %r165 = alloca ptr
  %r178 = alloca ptr
  %r183 = alloca ptr
  %r188 = alloca ptr
  %r197 = alloca ptr
  %r202 = alloca i64
  %r205 = alloca ptr
  %r208 = alloca ptr
  %r212 = alloca i64
  %r226 = alloca ptr
  %r232 = alloca ptr
  %r238 = alloca ptr
  %r239 = alloca i64
  %r245 = alloca i64
  %r247 = alloca i64
  %r252 = alloca i64
  %r260 = alloca ptr
  %r275 = alloca i64
  %r298 = alloca ptr
  %r305 = alloca ptr
  %r311 = alloca ptr
  %r317 = alloca i64
  %r320 = alloca ptr
  %r324 = alloca ptr
  %r327 = alloca i64
  %r360 = alloca ptr
  %r370 = alloca ptr
  %r373 = alloca ptr
  %r378 = alloca i64
  %r383 = alloca ptr
  %r391 = alloca i1
  %r397 = alloca ptr
  %r404 = alloca ptr
  %r411 = alloca i64
  %r412 = alloca ptr
  %r421 = alloca i64
  %r429 = alloca ptr
  %r434 = alloca ptr
  %r439 = alloca i64
  %r447 = alloca ptr
  %r454 = alloca ptr
  %r463 = alloca ptr
  %r469 = alloca i64
  %r474 = alloca ptr
  %r483 = alloca ptr
  %r489 = alloca ptr
  %r493 = alloca ptr
  %r496 = alloca i64
  %r540 = alloca i64
  %r541 = alloca i64
  %r548 = alloca i64
  %r549 = alloca ptr
  %r562 = alloca i64
  %r568 = alloca ptr
  %r580 = alloca ptr
  %r589 = alloca ptr
  %r593 = alloca i64
  %r600 = alloca ptr
  %r606 = alloca ptr
  %r610 = alloca ptr
  %r613 = alloca i64
  %r655 = alloca i64
  %r659 = alloca i64
  %r665 = alloca ptr
  %r667 = alloca i64
  %r674 = alloca ptr
  %r676 = alloca i64
  %r708 = alloca ptr
  %r721 = alloca ptr
  %r724 = alloca ptr
  %r725 = alloca i1
  %r726 = alloca i1
  %r738 = alloca ptr
  %r747 = alloca i64
  %r751 = alloca i64
  %r753 = alloca i64
  %r804 = alloca ptr
  %r812 = alloca i1
  %r814 = alloca ptr
  %r815 = alloca i1
  %r820 = alloca i64
  %r824 = alloca i1
  %r831 = alloca i64
  %r838 = alloca i64
  %r849 = alloca i64
  %r850 = alloca ptr
  %r869 = alloca i64
  %r877 = alloca i64
  %r885 = alloca i64
  %r900 = alloca i64
  %r906 = alloca ptr
  %r908 = alloca i64
  %r912 = alloca ptr
  %r914 = alloca i64
  %r926 = alloca ptr
  %r933 = alloca i64
  %r934 = alloca ptr
  %r944 = alloca ptr
  %r953 = alloca i64
  %r954 = alloca ptr
  %r960 = alloca i1
  %r971 = alloca i64
  %r977 = alloca i64
  %r984 = alloca i64
  %r991 = alloca i64
  %r1002 = alloca ptr
  %r1004 = alloca ptr
  %r1013 = alloca i64
  %r1014 = alloca ptr
  %r1025 = alloca i64
  %r1032 = alloca i64
  %r1039 = alloca i64
  %r1050 = alloca ptr
  %r1064 = alloca ptr
  %r1092 = alloca ptr
  %r1098 = alloca ptr
  %r1106 = alloca i64
  %r1108 = alloca i64
  %r1170 = alloca ptr
  %r1172 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_manifest, ptr %r2
  store ptr %arg_base_mods, ptr %r3
  store ptr %arg_out_bin, ptr %r4
  store ptr %arg_ir_subdir, ptr %r5
  store i1 %arg_release, ptr %r6
  store i1 %arg_is_lib, ptr %r7
  store i1 %arg_as_json, ptr %r8
  store ptr %arg_extra_entry_path, ptr %r9
  store ptr %arg_extra_entry_src, ptr %r10
  %r11 = call ptr @bs_list_alloc(i64 0)
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r3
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
  %r26 = load ptr, ptr %r12
  %r27 = load ptr, ptr %r20
  call void @bs_inc_rc(ptr %r27)
  %r28 = ptrtoint ptr %r27 to i64
  %r29 = call ptr @bs_list_push(ptr %r26, i64 %r28)
  store ptr %r29, ptr %r12
  br label %f_s_3
f_s_3:
  %r30 = add i64 %r21, 1
  store i64 %r30, ptr %r19
  br label %f_c_1
f_e_4:
  %r31 = load ptr, ptr %r9
  %r32 = call i8 @bs_str_eq(ptr %r31, ptr @.str_4)
  %r33 = icmp ne i8 %r32, 0
  %r34 = xor i1 %r33, true
  store i64 0, ptr %r35
  br i1 %r34, label %if_t_5, label %if_e_6
if_t_5:
  %r36 = load ptr, ptr %r12
  %r37 = load ptr, ptr %r9
  %r38 = load ptr, ptr %r10
  %r39 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r37, ptr %r38)
  call void @bs_inc_rc(ptr %r39)
  %r40 = ptrtoint ptr %r39 to i64
  %r41 = call ptr @bs_list_push(ptr %r36, i64 %r40)
  store ptr %r41, ptr %r12
  %r42 = load ptr, ptr %r9
  call void @bs_inc_rc(ptr %r42)
  %r43 = ptrtoint ptr %r42 to i64
  store i64 %r43, ptr %r35
  br label %if_x_7
if_e_6:
  %r44 = load ptr, ptr %r2
  %r45 = getelementptr inbounds i8, ptr %r44, i64 32
  %r46 = load ptr, ptr %r45
  call void @bs_inc_rc(ptr %r46)
  %r47 = ptrtoint ptr %r46 to i64
  store i64 %r47, ptr %r35
  br label %if_x_7
if_x_7:
  %r48 = load i64, ptr %r35
  %r49 = inttoptr i64 %r48 to ptr
  store ptr %r49, ptr %r50
  call void @bs_inc_rc(ptr %r49)
  %r51 = load ptr, ptr %r2
  %r52 = load ptr, ptr %r12
  %r53 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r51, ptr %r52)
  store ptr %r53, ptr %r54
  %r56 = load ptr, ptr %r9
  %r57 = call i8 @bs_str_eq(ptr %r56, ptr @.str_4)
  %r58 = icmp ne i8 %r57, 0
  store i1 %r58, ptr %r55
  br i1 %r58, label %sc_rhs_8, label %sc_end_9
sc_rhs_8:
  %r59 = load ptr, ptr %r54
  %r60 = getelementptr inbounds i8, ptr %r59, i64 12
  %r61 = load i32, ptr %r60
  %r62 = zext i32 %r61 to i64
  %r63 = icmp sgt i64 %r62, 0
  store i1 %r63, ptr %r55
  br label %sc_end_9
sc_end_9:
  %r64 = load i1, ptr %r55
  store i64 0, ptr %r65
  br i1 %r64, label %if_t_10, label %if_e_11
if_t_10:
  %r66 = load ptr, ptr %r54
  %r67 = getelementptr inbounds i8, ptr %r66, i64 12
  %r68 = load i32, ptr %r67
  %r69 = zext i32 %r68 to i64
  %r70 = getelementptr inbounds i8, ptr %r66, i64 24
  %r71 = load ptr, ptr %r70
  store i64 0, ptr %r72
  br label %f_c_13
f_c_13:
  %r74 = load i64, ptr %r72
  %r75 = icmp slt i64 %r74, %r69
  br i1 %r75, label %f_b_14, label %f_e_16
f_b_14:
  %r76 = getelementptr inbounds i64, ptr %r71, i64 %r74
  %r77 = load i64, ptr %r76
  %r78 = inttoptr i64 %r77 to ptr
  store ptr %r78, ptr %r73
  %r79 = load ptr, ptr %r73
  %r80 = call ptr @bs_str_concat(ptr @.str_118, ptr %r79)
  call void @bs_cli_print(ptr %r80)
  br label %f_s_15
f_s_15:
  %r81 = add i64 %r74, 1
  store i64 %r81, ptr %r72
  br label %f_c_13
f_e_16:
  %r82 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r82)
  %r83 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r83)
  %r84 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r84)
  ret i64 1
if_e_11:
  br label %if_x_12
if_x_12:
  %r85 = load i64, ptr %r65
  %r86 = load ptr, ptr %r1
  %r87 = load ptr, ptr %r5
  %r88 = call ptr @bs_str_concat(ptr @.str_109, ptr %r87)
  %r89 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r86, ptr %r88)
  store ptr %r89, ptr %r90
  %r91 = load ptr, ptr %r1
  %r92 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r91, ptr @.str_119)
  store ptr %r92, ptr %r93
  %r94 = load ptr, ptr %r1
  %r95 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r94, ptr @.str_7)
  store ptr %r95, ptr %r96
  %r97 = load ptr, ptr %r90
  %r98 = call ptr @bs_fs_mkdir(ptr %r97)
  store ptr %r98, ptr %r99
  %r100 = load ptr, ptr %r93
  %r101 = call ptr @bs_fs_mkdir(ptr %r100)
  store ptr %r101, ptr %r102
  %r103 = load ptr, ptr %r96
  %r104 = call ptr @bs_fs_mkdir(ptr %r103)
  store ptr %r104, ptr %r105
  %r106 = call ptr @bs_fn_boundaries_main_bs_find_clang_cmd()
  store ptr %r106, ptr %r107
  %r108 = load i1, ptr %r6
  store i64 0, ptr %r109
  br i1 %r108, label %if_t_17, label %if_e_18
if_t_17:
  %r110 = ptrtoint ptr @.str_111 to i64
  store i64 %r110, ptr %r109
  br label %if_x_19
if_e_18:
  %r111 = ptrtoint ptr @.str_112 to i64
  store i64 %r111, ptr %r109
  br label %if_x_19
if_x_19:
  %r112 = load i64, ptr %r109
  %r113 = inttoptr i64 %r112 to ptr
  store ptr %r113, ptr %r114
  call void @bs_inc_rc(ptr %r113)
  %r115 = load ptr, ptr %r1
  %r116 = call ptr @bs_fn_boundaries_main_bs_find_rt_c(ptr %r115)
  store ptr %r116, ptr %r117
  %r118 = load ptr, ptr %r117
  %r119 = call ptr @bs_fs_read(ptr %r118)
  %r120 = getelementptr inbounds i8, ptr %r119, i64 16
  %r121 = load i64, ptr %r120
  %r122 = icmp eq i64 %r121, 0
  br i1 %r122, label %coal_fb_20, label %coal_ok_21
coal_fb_20:
  store ptr @.str_4, ptr %r123
  br label %coal_end_22
coal_ok_21:
  %r124 = getelementptr inbounds i8, ptr %r119, i64 24
  %r125 = load i64, ptr %r124
  %r126 = inttoptr i64 %r125 to ptr
  store ptr %r126, ptr %r123
  br label %coal_end_22
coal_end_22:
  %r127 = load ptr, ptr %r123
  store ptr %r127, ptr %r128
  call void @bs_inc_rc(ptr %r127)
  %r129 = load ptr, ptr %r128
  %r130 = call i8 @bs_str_eq(ptr %r129, ptr @.str_4)
  %r131 = icmp ne i8 %r130, 0
  store i64 0, ptr %r132
  br i1 %r131, label %if_t_23, label %if_e_24
if_t_23:
  %r133 = load ptr, ptr %r117
  %r134 = call ptr @bs_str_concat(ptr @.str_120, ptr %r133)
  %r135 = call ptr @bs_str_concat(ptr %r134, ptr @.str_117)
  call void @bs_cli_print(ptr %r135)
  %r136 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r136)
  %r137 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r137)
  %r138 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r138)
  %r139 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r139)
  %r140 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r140)
  %r141 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r141)
  %r142 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r142)
  %r143 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r143)
  %r144 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r144)
  %r145 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r145)
  %r146 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r146)
  %r147 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r147)
  %r148 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r148)
  ret i64 1
if_e_24:
  br label %if_x_25
if_x_25:
  %r149 = load i64, ptr %r132
  %r150 = load i1, ptr %r7
  store i64 0, ptr %r151
  br i1 %r150, label %if_t_26, label %if_e_27
if_t_26:
  %r152 = ptrtoint ptr @.str_105 to i64
  store i64 %r152, ptr %r151
  br label %if_x_28
if_e_27:
  %r153 = ptrtoint ptr @.str_106 to i64
  store i64 %r153, ptr %r151
  br label %if_x_28
if_x_28:
  %r154 = load i64, ptr %r151
  %r155 = inttoptr i64 %r154 to ptr
  store ptr %r155, ptr %r156
  call void @bs_inc_rc(ptr %r155)
  %r157 = load ptr, ptr %r2
  %r158 = getelementptr inbounds i8, ptr %r157, i64 56
  %r159 = load i1, ptr %r158
  store i64 0, ptr %r160
  br i1 %r159, label %if_t_29, label %if_e_30
if_t_29:
  %r161 = ptrtoint ptr @.str_121 to i64
  store i64 %r161, ptr %r160
  br label %if_x_31
if_e_30:
  %r162 = ptrtoint ptr @.str_122 to i64
  store i64 %r162, ptr %r160
  br label %if_x_31
if_x_31:
  %r163 = load i64, ptr %r160
  %r164 = inttoptr i64 %r163 to ptr
  store ptr %r164, ptr %r165
  call void @bs_inc_rc(ptr %r164)
  %r166 = load ptr, ptr %r156
  %r167 = call ptr @bs_str_concat(ptr %r166, ptr @.str_34)
  %r168 = load ptr, ptr %r165
  %r169 = call ptr @bs_str_concat(ptr %r167, ptr %r168)
  %r170 = call ptr @bs_str_concat(ptr %r169, ptr @.str_34)
  %r171 = load ptr, ptr %r114
  %r172 = call ptr @bs_str_concat(ptr %r170, ptr %r171)
  %r173 = call ptr @bs_str_concat(ptr %r172, ptr @.str_34)
  %r174 = load ptr, ptr %r128
  %r175 = call ptr @bs_str_concat(ptr %r173, ptr %r174)
  %r176 = call ptr @bs_sha256(ptr %r175)
  %r177 = call ptr @bs_str_slice(ptr %r176, i64 0, i64 12)
  store ptr %r177, ptr %r178
  %r179 = call ptr @bs_env_get(ptr @.str_21)
  %r180 = getelementptr inbounds i8, ptr %r179, i64 16
  %r181 = load i64, ptr %r180
  %r182 = icmp eq i64 %r181, 0
  br i1 %r182, label %coal_fb_32, label %coal_ok_33
coal_fb_32:
  %r184 = call ptr @bs_env_get(ptr @.str_23)
  %r185 = getelementptr inbounds i8, ptr %r184, i64 16
  %r186 = load i64, ptr %r185
  %r187 = icmp eq i64 %r186, 0
  br i1 %r187, label %coal_fb_35, label %coal_ok_36
coal_fb_35:
  store ptr @.str_4, ptr %r188
  br label %coal_end_37
coal_ok_36:
  %r189 = getelementptr inbounds i8, ptr %r184, i64 24
  %r190 = load i64, ptr %r189
  %r191 = inttoptr i64 %r190 to ptr
  store ptr %r191, ptr %r188
  br label %coal_end_37
coal_end_37:
  %r192 = load ptr, ptr %r188
  store ptr %r192, ptr %r183
  br label %coal_end_34
coal_ok_33:
  %r193 = getelementptr inbounds i8, ptr %r179, i64 24
  %r194 = load i64, ptr %r193
  %r195 = inttoptr i64 %r194 to ptr
  store ptr %r195, ptr %r183
  br label %coal_end_34
coal_end_34:
  %r196 = load ptr, ptr %r183
  store ptr %r196, ptr %r197
  call void @bs_inc_rc(ptr %r196)
  %r198 = load ptr, ptr %r197
  %r199 = call i8 @bs_str_eq(ptr %r198, ptr @.str_4)
  %r200 = icmp ne i8 %r199, 0
  %r201 = xor i1 %r200, true
  store i64 0, ptr %r202
  br i1 %r201, label %if_t_38, label %if_e_39
if_t_38:
  %r203 = load ptr, ptr %r197
  %r204 = call ptr @bs_str_concat(ptr %r203, ptr @.str_123)
  store ptr %r204, ptr %r205
  %r206 = load ptr, ptr %r205
  %r207 = call ptr @bs_fs_mkdir(ptr %r206)
  store ptr %r207, ptr %r208
  %r209 = load ptr, ptr %r205
  %r210 = call i8 @bs_fs_is_dir(ptr %r209)
  %r211 = icmp ne i8 %r210, 0
  store i64 0, ptr %r212
  br i1 %r211, label %if_t_41, label %if_e_42
if_t_41:
  %r213 = load ptr, ptr %r205
  call void @bs_inc_rc(ptr %r213)
  %r214 = ptrtoint ptr %r213 to i64
  store i64 %r214, ptr %r212
  br label %if_x_43
if_e_42:
  %r215 = load ptr, ptr %r93
  call void @bs_inc_rc(ptr %r215)
  %r216 = ptrtoint ptr %r215 to i64
  store i64 %r216, ptr %r212
  br label %if_x_43
if_x_43:
  %r217 = load i64, ptr %r212
  %r218 = inttoptr i64 %r217 to ptr
  call void @bs_inc_rc(ptr %r218)
  %r219 = load ptr, ptr %r208
  %r220 = icmp ne ptr %r219, %r218
  br i1 %r220, label %arc_d_44, label %arc_s_45
arc_d_44:
  call void @bs_dec_rc(ptr %r219)
  br label %arc_s_45
arc_s_45:
  %r221 = ptrtoint ptr %r218 to i64
  store i64 %r221, ptr %r202
  br label %if_x_40
if_e_39:
  %r222 = load ptr, ptr %r93
  call void @bs_inc_rc(ptr %r222)
  %r223 = ptrtoint ptr %r222 to i64
  store i64 %r223, ptr %r202
  br label %if_x_40
if_x_40:
  %r224 = load i64, ptr %r202
  %r225 = inttoptr i64 %r224 to ptr
  store ptr %r225, ptr %r226
  call void @bs_inc_rc(ptr %r225)
  %r227 = load ptr, ptr %r226
  %r228 = call ptr @bs_str_concat(ptr %r227, ptr @.str_124)
  %r229 = load ptr, ptr %r178
  %r230 = call ptr @bs_str_concat(ptr %r228, ptr %r229)
  %r231 = call ptr @bs_str_concat(ptr %r230, ptr @.str_125)
  store ptr %r231, ptr %r232
  %r233 = call ptr @bs_list_alloc(i64 1)
  %r234 = getelementptr inbounds i8, ptr %r233, i64 24
  %r235 = load ptr, ptr %r234
  call void @bs_inc_rc(ptr @.str_126)
  %r236 = ptrtoint ptr @.str_126 to i64
  %r237 = getelementptr inbounds i64, ptr %r235, i64 0
  store i64 %r236, ptr %r237
  store ptr %r233, ptr %r238
  store i64 0, ptr %r239
  %r240 = load ptr, ptr %r232
  %r241 = call i8 @bs_fs_exists(ptr %r240)
  %r242 = icmp ne i8 %r241, 0
  %r244 = xor i1 %r242, true
  store i64 0, ptr %r245
  br i1 %r244, label %if_t_46, label %if_e_47
if_t_46:
  %r246 = load i1, ptr %r7
  store i64 0, ptr %r247
  br i1 %r246, label %if_t_49, label %if_e_50
if_t_49:
  %r248 = ptrtoint ptr @.str_127 to i64
  store i64 %r248, ptr %r247
  br label %if_x_51
if_e_50:
  %r249 = load ptr, ptr %r2
  %r250 = getelementptr inbounds i8, ptr %r249, i64 56
  %r251 = load i1, ptr %r250
  store i64 0, ptr %r252
  br i1 %r251, label %if_t_52, label %if_e_53
if_t_52:
  %r253 = ptrtoint ptr @.str_128 to i64
  store i64 %r253, ptr %r252
  br label %if_x_54
if_e_53:
  %r254 = ptrtoint ptr @.str_4 to i64
  store i64 %r254, ptr %r252
  br label %if_x_54
if_x_54:
  %r255 = load i64, ptr %r252
  %r256 = inttoptr i64 %r255 to ptr
  call void @bs_inc_rc(ptr %r256)
  %r257 = ptrtoint ptr %r256 to i64
  store i64 %r257, ptr %r247
  br label %if_x_51
if_x_51:
  %r258 = load i64, ptr %r247
  %r259 = inttoptr i64 %r258 to ptr
  store ptr %r259, ptr %r260
  call void @bs_inc_rc(ptr %r259)
  %r261 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_95)
  %r262 = ptrtoint ptr @.str_95 to i64
  %r263 = call ptr @bs_list_push(ptr %r261, i64 %r262)
  store ptr %r263, ptr %r238
  %r264 = load ptr, ptr %r238
  %r265 = load ptr, ptr %r114
  call void @bs_inc_rc(ptr %r265)
  %r266 = ptrtoint ptr %r265 to i64
  %r267 = call ptr @bs_list_push(ptr %r264, i64 %r266)
  store ptr %r267, ptr %r238
  %r268 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_96)
  %r269 = ptrtoint ptr @.str_96 to i64
  %r270 = call ptr @bs_list_push(ptr %r268, i64 %r269)
  store ptr %r270, ptr %r238
  %r271 = load ptr, ptr %r260
  %r272 = call i8 @bs_str_eq(ptr %r271, ptr @.str_4)
  %r273 = icmp ne i8 %r272, 0
  %r274 = xor i1 %r273, true
  store i64 0, ptr %r275
  br i1 %r274, label %if_t_55, label %if_e_56
if_t_55:
  %r276 = load ptr, ptr %r238
  %r277 = load ptr, ptr %r260
  call void @bs_inc_rc(ptr %r277)
  %r278 = ptrtoint ptr %r277 to i64
  %r279 = call ptr @bs_list_push(ptr %r276, i64 %r278)
  store ptr %r279, ptr %r238
  store i64 0, ptr %r275
  br label %if_x_57
if_e_56:
  br label %if_x_57
if_x_57:
  %r280 = load i64, ptr %r275
  %r281 = load ptr, ptr %r238
  %r282 = load ptr, ptr %r117
  call void @bs_inc_rc(ptr %r282)
  %r283 = ptrtoint ptr %r282 to i64
  %r284 = call ptr @bs_list_push(ptr %r281, i64 %r283)
  store ptr %r284, ptr %r238
  %r285 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_47)
  %r286 = ptrtoint ptr @.str_47 to i64
  %r287 = call ptr @bs_list_push(ptr %r285, i64 %r286)
  store ptr %r287, ptr %r238
  %r288 = load ptr, ptr %r238
  %r289 = load ptr, ptr %r232
  call void @bs_inc_rc(ptr %r289)
  %r290 = ptrtoint ptr %r289 to i64
  %r291 = call ptr @bs_list_push(ptr %r288, i64 %r290)
  store ptr %r291, ptr %r238
  %r292 = load i64, ptr %r239
  %r293 = add i64 %r292, 1
  store i64 %r293, ptr %r239
  %r294 = load ptr, ptr %r260
  call void @bs_dec_rc(ptr %r294)
  store i64 0, ptr %r245
  br label %if_x_48
if_e_47:
  br label %if_x_48
if_x_48:
  %r295 = load i64, ptr %r245
  %r296 = load ptr, ptr %r2
  %r297 = call ptr @bs_fn_core_llvm_policy_bs_emit_policy_ll(ptr %r296)
  store ptr %r297, ptr %r298
  %r299 = load ptr, ptr %r114
  %r300 = call ptr @bs_str_concat(ptr %r299, ptr @.str_34)
  %r301 = load ptr, ptr %r298
  %r302 = call ptr @bs_str_concat(ptr %r300, ptr %r301)
  %r303 = call ptr @bs_sha256(ptr %r302)
  %r304 = call ptr @bs_str_slice(ptr %r303, i64 0, i64 12)
  store ptr %r304, ptr %r305
  %r306 = load ptr, ptr %r93
  %r307 = call ptr @bs_str_concat(ptr %r306, ptr @.str_129)
  %r308 = load ptr, ptr %r305
  %r309 = call ptr @bs_str_concat(ptr %r307, ptr %r308)
  %r310 = call ptr @bs_str_concat(ptr %r309, ptr @.str_125)
  store ptr %r310, ptr %r311
  %r312 = load ptr, ptr %r311
  %r313 = call i8 @bs_fs_exists(ptr %r312)
  %r314 = icmp ne i8 %r313, 0
  %r316 = xor i1 %r314, true
  store i64 0, ptr %r317
  br i1 %r316, label %if_t_58, label %if_e_59
if_t_58:
  %r318 = load ptr, ptr %r90
  %r319 = call ptr @bs_str_concat(ptr %r318, ptr @.str_130)
  store ptr %r319, ptr %r320
  %r321 = load ptr, ptr %r320
  %r322 = load ptr, ptr %r298
  %r323 = call ptr @bs_fs_write(ptr %r321, ptr %r322)
  store ptr %r323, ptr %r324
  %r325 = load i64, ptr %r239
  %r326 = icmp sgt i64 %r325, 0
  store i64 0, ptr %r327
  br i1 %r326, label %if_t_61, label %if_e_62
if_t_61:
  %r328 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_131)
  %r329 = ptrtoint ptr @.str_131 to i64
  %r330 = call ptr @bs_list_push(ptr %r328, i64 %r329)
  store ptr %r330, ptr %r238
  store i64 0, ptr %r327
  br label %if_x_63
if_e_62:
  br label %if_x_63
if_x_63:
  %r331 = load i64, ptr %r327
  %r332 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_95)
  %r333 = ptrtoint ptr @.str_95 to i64
  %r334 = call ptr @bs_list_push(ptr %r332, i64 %r333)
  store ptr %r334, ptr %r238
  %r335 = load ptr, ptr %r238
  %r336 = load ptr, ptr %r114
  call void @bs_inc_rc(ptr %r336)
  %r337 = ptrtoint ptr %r336 to i64
  %r338 = call ptr @bs_list_push(ptr %r335, i64 %r337)
  store ptr %r338, ptr %r238
  %r339 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_96)
  %r340 = ptrtoint ptr @.str_96 to i64
  %r341 = call ptr @bs_list_push(ptr %r339, i64 %r340)
  store ptr %r341, ptr %r238
  %r342 = load ptr, ptr %r238
  %r343 = load ptr, ptr %r320
  call void @bs_inc_rc(ptr %r343)
  %r344 = ptrtoint ptr %r343 to i64
  %r345 = call ptr @bs_list_push(ptr %r342, i64 %r344)
  store ptr %r345, ptr %r238
  %r346 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_47)
  %r347 = ptrtoint ptr @.str_47 to i64
  %r348 = call ptr @bs_list_push(ptr %r346, i64 %r347)
  store ptr %r348, ptr %r238
  %r349 = load ptr, ptr %r238
  %r350 = load ptr, ptr %r311
  call void @bs_inc_rc(ptr %r350)
  %r351 = ptrtoint ptr %r350 to i64
  %r352 = call ptr @bs_list_push(ptr %r349, i64 %r351)
  store ptr %r352, ptr %r238
  %r353 = load i64, ptr %r239
  %r354 = add i64 %r353, 1
  store i64 %r354, ptr %r239
  %r355 = load ptr, ptr %r324
  call void @bs_dec_rc(ptr %r355)
  store i64 0, ptr %r317
  br label %if_x_60
if_e_59:
  br label %if_x_60
if_x_60:
  %r356 = load i64, ptr %r317
  %r357 = load ptr, ptr %r12
  %r358 = load ptr, ptr %r50
  %r359 = call ptr @bs_fn_boundaries_main_bs_compute_iface_hash(ptr %r357, ptr %r358)
  store ptr %r359, ptr %r360
  %r361 = call ptr @bs_list_alloc(i64 2)
  %r362 = getelementptr inbounds i8, ptr %r361, i64 24
  %r363 = load ptr, ptr %r362
  %r364 = load ptr, ptr %r232
  call void @bs_inc_rc(ptr %r364)
  %r365 = ptrtoint ptr %r364 to i64
  %r366 = getelementptr inbounds i64, ptr %r363, i64 0
  store i64 %r365, ptr %r366
  %r367 = load ptr, ptr %r311
  call void @bs_inc_rc(ptr %r367)
  %r368 = ptrtoint ptr %r367 to i64
  %r369 = getelementptr inbounds i64, ptr %r363, i64 1
  store i64 %r368, ptr %r369
  store ptr %r361, ptr %r370
  %r371 = load ptr, ptr %r1
  %r372 = call ptr @bs_fn_boundaries_main_bs_find_rt_bs_dir(ptr %r371)
  store ptr %r372, ptr %r373
  %r374 = load ptr, ptr %r373
  %r375 = call i8 @bs_str_eq(ptr %r374, ptr @.str_4)
  %r376 = icmp ne i8 %r375, 0
  %r377 = xor i1 %r376, true
  store i64 0, ptr %r378
  br i1 %r377, label %if_t_64, label %if_e_65
if_t_64:
  %r379 = call ptr @bs_env_get(ptr @.str_21)
  %r380 = getelementptr inbounds i8, ptr %r379, i64 16
  %r381 = load i64, ptr %r380
  %r382 = icmp eq i64 %r381, 0
  br i1 %r382, label %coal_fb_67, label %coal_ok_68
coal_fb_67:
  store ptr @.str_4, ptr %r383
  br label %coal_end_69
coal_ok_68:
  %r384 = getelementptr inbounds i8, ptr %r379, i64 24
  %r385 = load i64, ptr %r384
  %r386 = inttoptr i64 %r385 to ptr
  store ptr %r386, ptr %r383
  br label %coal_end_69
coal_end_69:
  %r387 = load ptr, ptr %r383
  %r388 = call i8 @bs_str_eq(ptr %r387, ptr @.str_4)
  %r389 = icmp ne i8 %r388, 0
  %r390 = xor i1 %r389, true
  store i1 %r390, ptr %r391
  %r392 = load ptr, ptr %r373
  %r393 = call ptr @bs_fs_list_dir(ptr %r392)
  %r394 = getelementptr inbounds i8, ptr %r393, i64 16
  %r395 = load i64, ptr %r394
  %r396 = icmp eq i64 %r395, 0
  br i1 %r396, label %coal_fb_70, label %coal_ok_71
coal_fb_70:
  %r398 = call ptr @bs_list_alloc(i64 0)
  store ptr %r398, ptr %r397
  br label %coal_end_72
coal_ok_71:
  %r399 = getelementptr inbounds i8, ptr %r393, i64 24
  %r400 = load i64, ptr %r399
  %r401 = inttoptr i64 %r400 to ptr
  store ptr %r401, ptr %r397
  br label %coal_end_72
coal_end_72:
  %r402 = load ptr, ptr %r397
  %r403 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r402)
  store ptr %r403, ptr %r404
  %r405 = load ptr, ptr %r404
  %r406 = getelementptr inbounds i8, ptr %r405, i64 12
  %r407 = load i32, ptr %r406
  %r408 = zext i32 %r407 to i64
  %r409 = getelementptr inbounds i8, ptr %r405, i64 24
  %r410 = load ptr, ptr %r409
  store i64 0, ptr %r411
  br label %f_c_73
f_c_73:
  %r413 = load i64, ptr %r411
  %r414 = icmp slt i64 %r413, %r408
  br i1 %r414, label %f_b_74, label %f_e_76
f_b_74:
  %r415 = getelementptr inbounds i64, ptr %r410, i64 %r413
  %r416 = load i64, ptr %r415
  %r417 = inttoptr i64 %r416 to ptr
  store ptr %r417, ptr %r412
  %r418 = load ptr, ptr %r412
  %r419 = load i1, ptr %r391
  %r420 = call i1 @bs_fn_boundaries_main_bs_rt_bs_matches_os(ptr %r418, i1 %r419)
  store i64 0, ptr %r421
  br i1 %r420, label %if_t_77, label %if_e_78
if_t_77:
  %r422 = load ptr, ptr %r373
  %r423 = load ptr, ptr %r412
  %r424 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r422, ptr %r423)
  %r425 = call ptr @bs_fs_read(ptr %r424)
  %r426 = getelementptr inbounds i8, ptr %r425, i64 16
  %r427 = load i64, ptr %r426
  %r428 = icmp eq i64 %r427, 0
  br i1 %r428, label %coal_fb_80, label %coal_ok_81
coal_fb_80:
  store ptr @.str_4, ptr %r429
  br label %coal_end_82
coal_ok_81:
  %r430 = getelementptr inbounds i8, ptr %r425, i64 24
  %r431 = load i64, ptr %r430
  %r432 = inttoptr i64 %r431 to ptr
  store ptr %r432, ptr %r429
  br label %coal_end_82
coal_end_82:
  %r433 = load ptr, ptr %r429
  store ptr %r433, ptr %r434
  call void @bs_inc_rc(ptr %r433)
  %r435 = load ptr, ptr %r434
  %r436 = call i8 @bs_str_eq(ptr %r435, ptr @.str_4)
  %r437 = icmp ne i8 %r436, 0
  %r438 = xor i1 %r437, true
  store i64 0, ptr %r439
  br i1 %r438, label %if_t_83, label %if_e_84
if_t_83:
  %r440 = load ptr, ptr %r412
  %r441 = load ptr, ptr %r412
  %r442 = getelementptr inbounds i8, ptr %r441, i64 12
  %r443 = load i32, ptr %r442
  %r444 = zext i32 %r443 to i64
  %r445 = sub i64 %r444, 3
  %r446 = call ptr @bs_str_slice(ptr %r440, i64 0, i64 %r445)
  store ptr %r446, ptr %r447
  %r448 = load ptr, ptr %r114
  %r449 = call ptr @bs_str_concat(ptr %r448, ptr @.str_34)
  %r450 = load ptr, ptr %r434
  %r451 = call ptr @bs_str_concat(ptr %r449, ptr %r450)
  %r452 = call ptr @bs_sha256(ptr %r451)
  %r453 = call ptr @bs_str_slice(ptr %r452, i64 0, i64 12)
  store ptr %r453, ptr %r454
  %r455 = load ptr, ptr %r226
  %r456 = call ptr @bs_str_concat(ptr %r455, ptr @.str_132)
  %r457 = load ptr, ptr %r447
  %r458 = call ptr @bs_str_concat(ptr %r456, ptr %r457)
  %r459 = call ptr @bs_str_concat(ptr %r458, ptr @.str_57)
  %r460 = load ptr, ptr %r454
  %r461 = call ptr @bs_str_concat(ptr %r459, ptr %r460)
  %r462 = call ptr @bs_str_concat(ptr %r461, ptr @.str_125)
  store ptr %r462, ptr %r463
  %r464 = load ptr, ptr %r463
  %r465 = call i8 @bs_fs_exists(ptr %r464)
  %r466 = icmp ne i8 %r465, 0
  %r468 = xor i1 %r466, true
  store i64 0, ptr %r469
  br i1 %r468, label %if_t_86, label %if_e_87
if_t_86:
  %r470 = load ptr, ptr %r412
  %r471 = call ptr @bs_str_concat(ptr @.str_133, ptr %r470)
  %r472 = load ptr, ptr %r434
  %r473 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r471, ptr %r472)
  store ptr %r473, ptr %r474
  %r475 = load ptr, ptr %r474
  %r476 = call ptr @bs_list_alloc(i64 1)
  %r477 = getelementptr inbounds i8, ptr %r476, i64 24
  %r478 = load ptr, ptr %r477
  %r479 = load ptr, ptr %r474
  call void @bs_inc_rc(ptr %r479)
  %r480 = ptrtoint ptr %r479 to i64
  %r481 = getelementptr inbounds i64, ptr %r478, i64 0
  store i64 %r480, ptr %r481
  %r482 = call ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr %r475, ptr @.str_4, ptr %r476)
  store ptr %r482, ptr %r483
  %r484 = load ptr, ptr %r90
  %r485 = call ptr @bs_str_concat(ptr %r484, ptr @.str_132)
  %r486 = load ptr, ptr %r447
  %r487 = call ptr @bs_str_concat(ptr %r485, ptr %r486)
  %r488 = call ptr @bs_str_concat(ptr %r487, ptr @.str_134)
  store ptr %r488, ptr %r489
  %r490 = load ptr, ptr %r489
  %r491 = load ptr, ptr %r483
  %r492 = call ptr @bs_fs_write(ptr %r490, ptr %r491)
  store ptr %r492, ptr %r493
  %r494 = load i64, ptr %r239
  %r495 = icmp sgt i64 %r494, 0
  store i64 0, ptr %r496
  br i1 %r495, label %if_t_89, label %if_e_90
if_t_89:
  %r497 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_131)
  %r498 = ptrtoint ptr @.str_131 to i64
  %r499 = call ptr @bs_list_push(ptr %r497, i64 %r498)
  store ptr %r499, ptr %r238
  store i64 0, ptr %r496
  br label %if_x_91
if_e_90:
  br label %if_x_91
if_x_91:
  %r500 = load i64, ptr %r496
  %r501 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_95)
  %r502 = ptrtoint ptr @.str_95 to i64
  %r503 = call ptr @bs_list_push(ptr %r501, i64 %r502)
  store ptr %r503, ptr %r238
  %r504 = load ptr, ptr %r238
  %r505 = load ptr, ptr %r114
  call void @bs_inc_rc(ptr %r505)
  %r506 = ptrtoint ptr %r505 to i64
  %r507 = call ptr @bs_list_push(ptr %r504, i64 %r506)
  store ptr %r507, ptr %r238
  %r508 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_96)
  %r509 = ptrtoint ptr @.str_96 to i64
  %r510 = call ptr @bs_list_push(ptr %r508, i64 %r509)
  store ptr %r510, ptr %r238
  %r511 = load ptr, ptr %r238
  %r512 = load ptr, ptr %r489
  call void @bs_inc_rc(ptr %r512)
  %r513 = ptrtoint ptr %r512 to i64
  %r514 = call ptr @bs_list_push(ptr %r511, i64 %r513)
  store ptr %r514, ptr %r238
  %r515 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_47)
  %r516 = ptrtoint ptr @.str_47 to i64
  %r517 = call ptr @bs_list_push(ptr %r515, i64 %r516)
  store ptr %r517, ptr %r238
  %r518 = load ptr, ptr %r238
  %r519 = load ptr, ptr %r463
  call void @bs_inc_rc(ptr %r519)
  %r520 = ptrtoint ptr %r519 to i64
  %r521 = call ptr @bs_list_push(ptr %r518, i64 %r520)
  store ptr %r521, ptr %r238
  %r522 = load i64, ptr %r239
  %r523 = add i64 %r522, 1
  store i64 %r523, ptr %r239
  %r524 = load ptr, ptr %r493
  call void @bs_dec_rc(ptr %r524)
  %r525 = load ptr, ptr %r483
  call void @bs_dec_rc(ptr %r525)
  %r526 = load ptr, ptr %r474
  call void @bs_dec_rc(ptr %r526)
  store i64 0, ptr %r469
  br label %if_x_88
if_e_87:
  br label %if_x_88
if_x_88:
  %r527 = load i64, ptr %r469
  %r528 = load ptr, ptr %r370
  %r529 = load ptr, ptr %r463
  call void @bs_inc_rc(ptr %r529)
  %r530 = ptrtoint ptr %r529 to i64
  %r531 = call ptr @bs_list_push(ptr %r528, i64 %r530)
  store ptr %r531, ptr %r370
  %r532 = load ptr, ptr %r454
  call void @bs_dec_rc(ptr %r532)
  %r533 = load ptr, ptr %r447
  call void @bs_dec_rc(ptr %r533)
  store i64 0, ptr %r439
  br label %if_x_85
if_e_84:
  br label %if_x_85
if_x_85:
  %r534 = load i64, ptr %r439
  %r535 = load ptr, ptr %r434
  call void @bs_dec_rc(ptr %r535)
  store i64 %r534, ptr %r421
  br label %if_x_79
if_e_78:
  br label %if_x_79
if_x_79:
  %r536 = load i64, ptr %r421
  br label %f_s_75
f_s_75:
  %r537 = add i64 %r413, 1
  store i64 %r537, ptr %r411
  br label %f_c_73
f_e_76:
  %r538 = load ptr, ptr %r404
  call void @bs_dec_rc(ptr %r538)
  store i64 0, ptr %r378
  br label %if_x_66
if_e_65:
  br label %if_x_66
if_x_66:
  %r539 = load i64, ptr %r378
  store i64 0, ptr %r540
  store i64 0, ptr %r541
  %r542 = load ptr, ptr %r12
  %r543 = getelementptr inbounds i8, ptr %r542, i64 12
  %r544 = load i32, ptr %r543
  %r545 = zext i32 %r544 to i64
  %r546 = getelementptr inbounds i8, ptr %r542, i64 24
  %r547 = load ptr, ptr %r546
  store i64 0, ptr %r548
  br label %f_c_92
f_c_92:
  %r550 = load i64, ptr %r548
  %r551 = icmp slt i64 %r550, %r545
  br i1 %r551, label %f_b_93, label %f_e_95
f_b_93:
  %r552 = getelementptr inbounds i64, ptr %r547, i64 %r550
  %r553 = load i64, ptr %r552
  %r554 = inttoptr i64 %r553 to ptr
  store ptr %r554, ptr %r549
  %r555 = load ptr, ptr %r549
  %r556 = getelementptr inbounds i8, ptr %r555, i64 64
  %r557 = load ptr, ptr %r556
  %r558 = getelementptr inbounds i8, ptr %r557, i64 12
  %r559 = load i32, ptr %r558
  %r560 = zext i32 %r559 to i64
  %r561 = icmp eq i64 %r560, 0
  store i64 0, ptr %r562
  br i1 %r561, label %if_t_96, label %if_e_97
if_t_96:
  br label %f_s_94
if_e_97:
  br label %if_x_98
if_x_98:
  %r563 = load i64, ptr %r562
  %r564 = load ptr, ptr %r549
  %r565 = getelementptr inbounds i8, ptr %r564, i64 16
  %r566 = load ptr, ptr %r565
  %r567 = call ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr %r566)
  store ptr %r567, ptr %r568
  %r569 = load ptr, ptr %r114
  %r570 = call ptr @bs_str_concat(ptr %r569, ptr @.str_34)
  %r571 = load ptr, ptr %r549
  %r572 = getelementptr inbounds i8, ptr %r571, i64 80
  %r573 = load ptr, ptr %r572
  %r574 = call ptr @bs_str_concat(ptr %r570, ptr %r573)
  %r575 = call ptr @bs_str_concat(ptr %r574, ptr @.str_34)
  %r576 = load ptr, ptr %r360
  %r577 = call ptr @bs_str_concat(ptr %r575, ptr %r576)
  %r578 = call ptr @bs_sha256(ptr %r577)
  %r579 = call ptr @bs_str_slice(ptr %r578, i64 0, i64 12)
  store ptr %r579, ptr %r580
  %r581 = load ptr, ptr %r93
  %r582 = call ptr @bs_str_concat(ptr %r581, ptr @.str_2)
  %r583 = load ptr, ptr %r568
  %r584 = call ptr @bs_str_concat(ptr %r582, ptr %r583)
  %r585 = call ptr @bs_str_concat(ptr %r584, ptr @.str_57)
  %r586 = load ptr, ptr %r580
  %r587 = call ptr @bs_str_concat(ptr %r585, ptr %r586)
  %r588 = call ptr @bs_str_concat(ptr %r587, ptr @.str_125)
  store ptr %r588, ptr %r589
  %r590 = load ptr, ptr %r589
  %r591 = call i8 @bs_fs_exists(ptr %r590)
  %r592 = icmp ne i8 %r591, 0
  store i64 0, ptr %r593
  br i1 %r592, label %if_t_99, label %if_e_100
if_t_99:
  %r594 = load i64, ptr %r541
  %r595 = add i64 %r594, 1
  store i64 %r595, ptr %r541
  store i64 0, ptr %r593
  br label %if_x_101
if_e_100:
  %r596 = load ptr, ptr %r549
  %r597 = load ptr, ptr %r50
  %r598 = load ptr, ptr %r12
  %r599 = call ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr %r596, ptr %r597, ptr %r598)
  store ptr %r599, ptr %r600
  %r601 = load ptr, ptr %r90
  %r602 = call ptr @bs_str_concat(ptr %r601, ptr @.str_2)
  %r603 = load ptr, ptr %r568
  %r604 = call ptr @bs_str_concat(ptr %r602, ptr %r603)
  %r605 = call ptr @bs_str_concat(ptr %r604, ptr @.str_134)
  store ptr %r605, ptr %r606
  %r607 = load ptr, ptr %r606
  %r608 = load ptr, ptr %r600
  %r609 = call ptr @bs_fs_write(ptr %r607, ptr %r608)
  store ptr %r609, ptr %r610
  %r611 = load i64, ptr %r239
  %r612 = icmp sgt i64 %r611, 0
  store i64 0, ptr %r613
  br i1 %r612, label %if_t_102, label %if_e_103
if_t_102:
  %r614 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_131)
  %r615 = ptrtoint ptr @.str_131 to i64
  %r616 = call ptr @bs_list_push(ptr %r614, i64 %r615)
  store ptr %r616, ptr %r238
  store i64 0, ptr %r613
  br label %if_x_104
if_e_103:
  br label %if_x_104
if_x_104:
  %r617 = load i64, ptr %r613
  %r618 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_95)
  %r619 = ptrtoint ptr @.str_95 to i64
  %r620 = call ptr @bs_list_push(ptr %r618, i64 %r619)
  store ptr %r620, ptr %r238
  %r621 = load ptr, ptr %r238
  %r622 = load ptr, ptr %r114
  call void @bs_inc_rc(ptr %r622)
  %r623 = ptrtoint ptr %r622 to i64
  %r624 = call ptr @bs_list_push(ptr %r621, i64 %r623)
  store ptr %r624, ptr %r238
  %r625 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_96)
  %r626 = ptrtoint ptr @.str_96 to i64
  %r627 = call ptr @bs_list_push(ptr %r625, i64 %r626)
  store ptr %r627, ptr %r238
  %r628 = load ptr, ptr %r238
  %r629 = load ptr, ptr %r606
  call void @bs_inc_rc(ptr %r629)
  %r630 = ptrtoint ptr %r629 to i64
  %r631 = call ptr @bs_list_push(ptr %r628, i64 %r630)
  store ptr %r631, ptr %r238
  %r632 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_47)
  %r633 = ptrtoint ptr @.str_47 to i64
  %r634 = call ptr @bs_list_push(ptr %r632, i64 %r633)
  store ptr %r634, ptr %r238
  %r635 = load ptr, ptr %r238
  %r636 = load ptr, ptr %r589
  call void @bs_inc_rc(ptr %r636)
  %r637 = ptrtoint ptr %r636 to i64
  %r638 = call ptr @bs_list_push(ptr %r635, i64 %r637)
  store ptr %r638, ptr %r238
  %r639 = load i64, ptr %r239
  %r640 = add i64 %r639, 1
  store i64 %r640, ptr %r239
  %r641 = load i64, ptr %r540
  %r642 = add i64 %r641, 1
  store i64 %r642, ptr %r540
  %r643 = load ptr, ptr %r610
  call void @bs_dec_rc(ptr %r643)
  %r644 = load ptr, ptr %r600
  call void @bs_dec_rc(ptr %r644)
  store i64 0, ptr %r593
  br label %if_x_101
if_x_101:
  %r645 = load i64, ptr %r593
  %r646 = load ptr, ptr %r370
  %r647 = load ptr, ptr %r589
  call void @bs_inc_rc(ptr %r647)
  %r648 = ptrtoint ptr %r647 to i64
  %r649 = call ptr @bs_list_push(ptr %r646, i64 %r648)
  store ptr %r649, ptr %r370
  %r650 = load ptr, ptr %r580
  call void @bs_dec_rc(ptr %r650)
  %r651 = load ptr, ptr %r568
  call void @bs_dec_rc(ptr %r651)
  br label %f_s_94
f_s_94:
  %r652 = add i64 %r550, 1
  store i64 %r652, ptr %r548
  br label %f_c_92
f_e_95:
  %r653 = load i64, ptr %r239
  %r654 = icmp sgt i64 %r653, 0
  store i64 0, ptr %r655
  br i1 %r654, label %if_t_105, label %if_e_106
if_t_105:
  %r656 = load ptr, ptr %r107
  %r657 = load ptr, ptr %r238
  %r658 = call ptr @bs_proc_exec(ptr %r656, ptr %r657)
  store i64 0, ptr %r659
  %r660 = getelementptr inbounds i8, ptr %r658, i64 16
  %r661 = load i64, ptr %r660
  %r662 = icmp eq i64 %r661, 1
  br i1 %r662, label %m_arm_109, label %m_next_110
m_arm_109:
  %r663 = getelementptr inbounds i8, ptr %r658, i64 24
  %r664 = load i64, ptr %r663
  %r666 = inttoptr i64 %r664 to ptr
  store ptr %r666, ptr %r665
  store i64 0, ptr %r667
  br i1 true, label %if_t_111, label %if_e_112
if_t_111:
  store i64 0, ptr %r667
  br label %if_x_113
if_e_112:
  br label %if_x_113
if_x_113:
  %r668 = load i64, ptr %r667
  store i64 %r668, ptr %r659
  br label %m_end_108
m_next_110:
  %r669 = getelementptr inbounds i8, ptr %r658, i64 16
  %r670 = load i64, ptr %r669
  %r671 = icmp eq i64 %r670, 0
  br i1 %r671, label %m_arm_114, label %m_next_115
m_arm_114:
  %r672 = getelementptr inbounds i8, ptr %r658, i64 24
  %r673 = load i64, ptr %r672
  %r675 = inttoptr i64 %r673 to ptr
  store ptr %r675, ptr %r674
  store i64 0, ptr %r676
  br i1 true, label %if_t_116, label %if_e_117
if_t_116:
  %r677 = load ptr, ptr %r674
  %r678 = call ptr @bs_str_concat(ptr @.str_135, ptr %r677)
  call void @bs_cli_print(ptr %r678)
  %r679 = load ptr, ptr %r373
  call void @bs_dec_rc(ptr %r679)
  %r680 = load ptr, ptr %r370
  call void @bs_dec_rc(ptr %r680)
  %r681 = load ptr, ptr %r360
  call void @bs_dec_rc(ptr %r681)
  %r682 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r682)
  %r683 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r683)
  %r684 = load ptr, ptr %r238
  call void @bs_dec_rc(ptr %r684)
  %r685 = load ptr, ptr %r226
  call void @bs_dec_rc(ptr %r685)
  %r686 = load ptr, ptr %r197
  call void @bs_dec_rc(ptr %r686)
  %r687 = load ptr, ptr %r178
  call void @bs_dec_rc(ptr %r687)
  %r688 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r688)
  %r689 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r689)
  %r690 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r690)
  %r691 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r691)
  %r692 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r692)
  %r693 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r693)
  %r694 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r694)
  %r695 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r695)
  %r696 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r696)
  %r697 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r697)
  %r698 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r698)
  %r699 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r699)
  %r700 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r700)
  %r701 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r701)
  %r702 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r702)
  ret i64 1
if_e_117:
  br label %if_x_118
if_x_118:
  %r703 = load i64, ptr %r676
  store i64 %r703, ptr %r659
  br label %m_end_108
m_next_115:
  br label %m_end_108
m_end_108:
  %r704 = load i64, ptr %r659
  store i64 %r704, ptr %r655
  br label %if_x_107
if_e_106:
  br label %if_x_107
if_x_107:
  %r705 = load i64, ptr %r655
  %r706 = load ptr, ptr %r370
  %r707 = call ptr @bs_list_join(ptr %r706, ptr @.str_100)
  store ptr %r707, ptr %r708
  %r709 = load ptr, ptr %r4
  %r710 = call ptr @bs_str_concat(ptr %r709, ptr @.str_34)
  %r711 = load ptr, ptr %r156
  %r712 = call ptr @bs_str_concat(ptr %r710, ptr %r711)
  %r713 = call ptr @bs_str_concat(ptr %r712, ptr @.str_34)
  %r714 = load ptr, ptr %r114
  %r715 = call ptr @bs_str_concat(ptr %r713, ptr %r714)
  %r716 = call ptr @bs_str_concat(ptr %r715, ptr @.str_34)
  %r717 = load ptr, ptr %r708
  %r718 = call ptr @bs_str_concat(ptr %r716, ptr %r717)
  %r719 = call ptr @bs_sha256(ptr %r718)
  %r720 = call ptr @bs_str_slice(ptr %r719, i64 0, i64 16)
  store ptr %r720, ptr %r721
  %r722 = load ptr, ptr %r90
  %r723 = call ptr @bs_str_concat(ptr %r722, ptr @.str_136)
  store ptr %r723, ptr %r724
  %r727 = load i64, ptr %r540
  %r728 = icmp eq i64 %r727, 0
  store i1 %r728, ptr %r726
  br i1 %r728, label %sc_rhs_119, label %sc_end_120
sc_rhs_119:
  %r729 = load ptr, ptr %r4
  %r730 = call i8 @bs_fs_exists(ptr %r729)
  %r731 = icmp ne i8 %r730, 0
  store i1 %r731, ptr %r726
  br label %sc_end_120
sc_end_120:
  %r732 = load i1, ptr %r726
  store i1 %r732, ptr %r725
  br i1 %r732, label %sc_rhs_121, label %sc_end_122
sc_rhs_121:
  %r733 = load ptr, ptr %r724
  %r734 = call ptr @bs_fs_read(ptr %r733)
  %r735 = getelementptr inbounds i8, ptr %r734, i64 16
  %r736 = load i64, ptr %r735
  %r737 = icmp eq i64 %r736, 0
  br i1 %r737, label %coal_fb_123, label %coal_ok_124
coal_fb_123:
  store ptr @.str_4, ptr %r738
  br label %coal_end_125
coal_ok_124:
  %r739 = getelementptr inbounds i8, ptr %r734, i64 24
  %r740 = load i64, ptr %r739
  %r741 = inttoptr i64 %r740 to ptr
  store ptr %r741, ptr %r738
  br label %coal_end_125
coal_end_125:
  %r742 = load ptr, ptr %r738
  %r743 = load ptr, ptr %r721
  %r744 = call i8 @bs_str_eq(ptr %r742, ptr %r743)
  %r745 = icmp ne i8 %r744, 0
  store i1 %r745, ptr %r725
  br label %sc_end_122
sc_end_122:
  %r746 = load i1, ptr %r725
  store i64 0, ptr %r747
  br i1 %r746, label %if_t_126, label %if_e_127
if_t_126:
  %r748 = load ptr, ptr %r9
  %r749 = call i8 @bs_str_eq(ptr %r748, ptr @.str_4)
  %r750 = icmp ne i8 %r749, 0
  store i64 0, ptr %r751
  br i1 %r750, label %if_t_129, label %if_e_130
if_t_129:
  %r752 = load i1, ptr %r8
  store i64 0, ptr %r753
  br i1 %r752, label %if_t_132, label %if_e_133
if_t_132:
  %r754 = load ptr, ptr %r4
  %r755 = call ptr @bs_str_concat(ptr @.str_113, ptr %r754)
  %r756 = call ptr @bs_str_concat(ptr %r755, ptr @.str_137)
  %r757 = load i64, ptr %r541
  %r758 = call ptr @bs_int_to_str(i64 %r757)
  %r759 = call ptr @bs_str_concat(ptr %r756, ptr %r758)
  %r760 = call ptr @bs_str_concat(ptr %r759, ptr @.str_138)
  call void @bs_cli_print(ptr %r760)
  store i64 0, ptr %r753
  br label %if_x_134
if_e_133:
  %r761 = load ptr, ptr %r4
  %r762 = call ptr @bs_str_concat(ptr @.str_115, ptr %r761)
  %r763 = call ptr @bs_str_concat(ptr %r762, ptr @.str_139)
  %r764 = load i64, ptr %r541
  %r765 = call ptr @bs_int_to_str(i64 %r764)
  %r766 = call ptr @bs_str_concat(ptr %r763, ptr %r765)
  %r767 = call ptr @bs_str_concat(ptr %r766, ptr @.str_140)
  %r768 = load ptr, ptr %r114
  %r769 = call ptr @bs_str_concat(ptr %r767, ptr %r768)
  %r770 = call ptr @bs_str_concat(ptr %r769, ptr @.str_117)
  call void @bs_cli_print(ptr %r770)
  store i64 0, ptr %r753
  br label %if_x_134
if_x_134:
  %r771 = load i64, ptr %r753
  store i64 %r771, ptr %r751
  br label %if_x_131
if_e_130:
  br label %if_x_131
if_x_131:
  %r772 = load i64, ptr %r751
  %r773 = load ptr, ptr %r721
  call void @bs_dec_rc(ptr %r773)
  %r774 = load ptr, ptr %r708
  call void @bs_dec_rc(ptr %r774)
  %r775 = load ptr, ptr %r373
  call void @bs_dec_rc(ptr %r775)
  %r776 = load ptr, ptr %r370
  call void @bs_dec_rc(ptr %r776)
  %r777 = load ptr, ptr %r360
  call void @bs_dec_rc(ptr %r777)
  %r778 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r778)
  %r779 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r779)
  %r780 = load ptr, ptr %r238
  call void @bs_dec_rc(ptr %r780)
  %r781 = load ptr, ptr %r226
  call void @bs_dec_rc(ptr %r781)
  %r782 = load ptr, ptr %r197
  call void @bs_dec_rc(ptr %r782)
  %r783 = load ptr, ptr %r178
  call void @bs_dec_rc(ptr %r783)
  %r784 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r784)
  %r785 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r785)
  %r786 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r786)
  %r787 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r787)
  %r788 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r788)
  %r789 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r789)
  %r790 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r790)
  %r791 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r791)
  %r792 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r792)
  %r793 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r793)
  %r794 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r794)
  %r795 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r795)
  %r796 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r796)
  %r797 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r797)
  %r798 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r798)
  ret i64 0
if_e_127:
  br label %if_x_128
if_x_128:
  %r799 = load i64, ptr %r747
  %r800 = call ptr @bs_env_get(ptr @.str_21)
  %r801 = getelementptr inbounds i8, ptr %r800, i64 16
  %r802 = load i64, ptr %r801
  %r803 = icmp eq i64 %r802, 0
  br i1 %r803, label %coal_fb_135, label %coal_ok_136
coal_fb_135:
  store ptr @.str_4, ptr %r804
  br label %coal_end_137
coal_ok_136:
  %r805 = getelementptr inbounds i8, ptr %r800, i64 24
  %r806 = load i64, ptr %r805
  %r807 = inttoptr i64 %r806 to ptr
  store ptr %r807, ptr %r804
  br label %coal_end_137
coal_end_137:
  %r808 = load ptr, ptr %r804
  %r809 = call i8 @bs_str_eq(ptr %r808, ptr @.str_4)
  %r810 = icmp ne i8 %r809, 0
  %r811 = xor i1 %r810, true
  store i1 %r811, ptr %r812
  %r813 = call ptr @bs_list_alloc(i64 0)
  store ptr %r813, ptr %r814
  %r816 = load i1, ptr %r812
  store i1 %r816, ptr %r815
  br i1 %r816, label %sc_rhs_138, label %sc_end_139
sc_rhs_138:
  %r817 = call i8 @bs_fs_exists(ptr @.str_16)
  %r818 = icmp ne i8 %r817, 0
  store i1 %r818, ptr %r815
  br label %sc_end_139
sc_end_139:
  %r819 = load i1, ptr %r815
  store i64 0, ptr %r820
  br i1 %r819, label %if_t_140, label %if_e_141
if_t_140:
  %r821 = load ptr, ptr %r814
  call void @bs_inc_rc(ptr @.str_141)
  %r822 = ptrtoint ptr @.str_141 to i64
  %r823 = call ptr @bs_list_push(ptr %r821, i64 %r822)
  store ptr %r823, ptr %r814
  store i64 0, ptr %r820
  br label %if_x_142
if_e_141:
  %r825 = load i1, ptr %r812
  %r827 = xor i1 %r825, true
  store i1 %r827, ptr %r824
  br i1 %r827, label %sc_rhs_143, label %sc_end_144
sc_rhs_143:
  %r828 = call i8 @bs_fs_exists(ptr @.str_142)
  %r829 = icmp ne i8 %r828, 0
  store i1 %r829, ptr %r824
  br label %sc_end_144
sc_end_144:
  %r830 = load i1, ptr %r824
  store i64 0, ptr %r831
  br i1 %r830, label %if_t_145, label %if_e_146
if_t_145:
  %r832 = load ptr, ptr %r814
  call void @bs_inc_rc(ptr @.str_141)
  %r833 = ptrtoint ptr @.str_141 to i64
  %r834 = call ptr @bs_list_push(ptr %r832, i64 %r833)
  store ptr %r834, ptr %r814
  store i64 0, ptr %r831
  br label %if_x_147
if_e_146:
  br label %if_x_147
if_x_147:
  %r835 = load i64, ptr %r831
  store i64 %r835, ptr %r820
  br label %if_x_142
if_x_142:
  %r836 = load i64, ptr %r820
  %r837 = load i1, ptr %r7
  store i64 0, ptr %r838
  br i1 %r837, label %if_t_148, label %if_e_149
if_t_148:
  %r839 = load ptr, ptr %r814
  call void @bs_inc_rc(ptr @.str_143)
  %r840 = ptrtoint ptr @.str_143 to i64
  %r841 = call ptr @bs_list_push(ptr %r839, i64 %r840)
  store ptr %r841, ptr %r814
  store i64 0, ptr %r838
  br label %if_x_150
if_e_149:
  br label %if_x_150
if_x_150:
  %r842 = load i64, ptr %r838
  %r843 = load ptr, ptr %r370
  %r844 = getelementptr inbounds i8, ptr %r843, i64 12
  %r845 = load i32, ptr %r844
  %r846 = zext i32 %r845 to i64
  %r847 = getelementptr inbounds i8, ptr %r843, i64 24
  %r848 = load ptr, ptr %r847
  store i64 0, ptr %r849
  br label %f_c_151
f_c_151:
  %r851 = load i64, ptr %r849
  %r852 = icmp slt i64 %r851, %r846
  br i1 %r852, label %f_b_152, label %f_e_154
f_b_152:
  %r853 = getelementptr inbounds i64, ptr %r848, i64 %r851
  %r854 = load i64, ptr %r853
  %r855 = inttoptr i64 %r854 to ptr
  store ptr %r855, ptr %r850
  %r856 = load ptr, ptr %r814
  %r857 = load ptr, ptr %r850
  call void @bs_inc_rc(ptr %r857)
  %r858 = ptrtoint ptr %r857 to i64
  %r859 = call ptr @bs_list_push(ptr %r856, i64 %r858)
  store ptr %r859, ptr %r814
  br label %f_s_153
f_s_153:
  %r860 = add i64 %r851, 1
  store i64 %r860, ptr %r849
  br label %f_c_151
f_e_154:
  %r861 = load ptr, ptr %r814
  call void @bs_inc_rc(ptr @.str_47)
  %r862 = ptrtoint ptr @.str_47 to i64
  %r863 = call ptr @bs_list_push(ptr %r861, i64 %r862)
  store ptr %r863, ptr %r814
  %r864 = load ptr, ptr %r814
  %r865 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r865)
  %r866 = ptrtoint ptr %r865 to i64
  %r867 = call ptr @bs_list_push(ptr %r864, i64 %r866)
  store ptr %r867, ptr %r814
  %r868 = load i1, ptr %r812
  store i64 0, ptr %r869
  br i1 %r868, label %if_t_155, label %if_e_156
if_t_155:
  %r870 = load ptr, ptr %r2
  %r871 = getelementptr inbounds i8, ptr %r870, i64 96
  %r872 = load ptr, ptr %r871
  %r873 = getelementptr inbounds i8, ptr %r872, i64 12
  %r874 = load i32, ptr %r873
  %r875 = zext i32 %r874 to i64
  %r876 = icmp sgt i64 %r875, 0
  store i64 0, ptr %r877
  br i1 %r876, label %if_t_158, label %if_e_159
if_t_158:
  %r878 = load ptr, ptr %r814
  call void @bs_inc_rc(ptr @.str_144)
  %r879 = ptrtoint ptr @.str_144 to i64
  %r880 = call ptr @bs_list_push(ptr %r878, i64 %r879)
  store ptr %r880, ptr %r814
  store i64 0, ptr %r877
  br label %if_x_160
if_e_159:
  br label %if_x_160
if_x_160:
  %r881 = load i64, ptr %r877
  %r882 = load ptr, ptr %r2
  %r883 = getelementptr inbounds i8, ptr %r882, i64 56
  %r884 = load i1, ptr %r883
  store i64 0, ptr %r885
  br i1 %r884, label %if_t_161, label %if_e_162
if_t_161:
  %r886 = load ptr, ptr %r814
  call void @bs_inc_rc(ptr @.str_145)
  %r887 = ptrtoint ptr @.str_145 to i64
  %r888 = call ptr @bs_list_push(ptr %r886, i64 %r887)
  store ptr %r888, ptr %r814
  store i64 0, ptr %r885
  br label %if_x_163
if_e_162:
  br label %if_x_163
if_x_163:
  %r889 = load i64, ptr %r885
  store i64 %r889, ptr %r869
  br label %if_x_157
if_e_156:
  %r890 = load ptr, ptr %r814
  call void @bs_inc_rc(ptr @.str_146)
  %r891 = ptrtoint ptr @.str_146 to i64
  %r892 = call ptr @bs_list_push(ptr %r890, i64 %r891)
  store ptr %r892, ptr %r814
  %r893 = load ptr, ptr %r814
  call void @bs_inc_rc(ptr @.str_147)
  %r894 = ptrtoint ptr @.str_147 to i64
  %r895 = call ptr @bs_list_push(ptr %r893, i64 %r894)
  store ptr %r895, ptr %r814
  store i64 0, ptr %r869
  br label %if_x_157
if_x_157:
  %r896 = load i64, ptr %r869
  %r897 = load ptr, ptr %r107
  %r898 = load ptr, ptr %r814
  %r899 = call ptr @bs_proc_exec(ptr %r897, ptr %r898)
  store i64 0, ptr %r900
  %r901 = getelementptr inbounds i8, ptr %r899, i64 16
  %r902 = load i64, ptr %r901
  %r903 = icmp eq i64 %r902, 1
  br i1 %r903, label %m_arm_165, label %m_next_166
m_arm_165:
  %r904 = getelementptr inbounds i8, ptr %r899, i64 24
  %r905 = load i64, ptr %r904
  %r907 = inttoptr i64 %r905 to ptr
  store ptr %r907, ptr %r906
  store i64 0, ptr %r908
  br i1 true, label %if_t_167, label %if_e_168
if_t_167:
  %r909 = load ptr, ptr %r724
  %r910 = load ptr, ptr %r721
  %r911 = call ptr @bs_fs_write(ptr %r909, ptr %r910)
  store ptr %r911, ptr %r912
  %r913 = load i1, ptr %r7
  store i64 0, ptr %r914
  br i1 %r913, label %if_t_170, label %if_e_171
if_t_170:
  %r915 = call ptr @bs_list_alloc(i64 4)
  %r916 = getelementptr inbounds i8, ptr %r915, i64 24
  %r917 = load ptr, ptr %r916
  call void @bs_inc_rc(ptr @.str_148)
  %r918 = ptrtoint ptr @.str_148 to i64
  %r919 = getelementptr inbounds i64, ptr %r917, i64 0
  store i64 %r918, ptr %r919
  call void @bs_inc_rc(ptr @.str_149)
  %r920 = ptrtoint ptr @.str_149 to i64
  %r921 = getelementptr inbounds i64, ptr %r917, i64 1
  store i64 %r920, ptr %r921
  call void @bs_inc_rc(ptr @.str_150)
  %r922 = ptrtoint ptr @.str_150 to i64
  %r923 = getelementptr inbounds i64, ptr %r917, i64 2
  store i64 %r922, ptr %r923
  call void @bs_inc_rc(ptr @.str_4)
  %r924 = ptrtoint ptr @.str_4 to i64
  %r925 = getelementptr inbounds i64, ptr %r917, i64 3
  store i64 %r924, ptr %r925
  store ptr %r915, ptr %r926
  %r927 = load ptr, ptr %r12
  %r928 = getelementptr inbounds i8, ptr %r927, i64 12
  %r929 = load i32, ptr %r928
  %r930 = zext i32 %r929 to i64
  %r931 = getelementptr inbounds i8, ptr %r927, i64 24
  %r932 = load ptr, ptr %r931
  store i64 0, ptr %r933
  br label %f_c_173
f_c_173:
  %r935 = load i64, ptr %r933
  %r936 = icmp slt i64 %r935, %r930
  br i1 %r936, label %f_b_174, label %f_e_176
f_b_174:
  %r937 = getelementptr inbounds i64, ptr %r932, i64 %r935
  %r938 = load i64, ptr %r937
  %r939 = inttoptr i64 %r938 to ptr
  store ptr %r939, ptr %r934
  %r940 = load ptr, ptr %r934
  %r941 = getelementptr inbounds i8, ptr %r940, i64 16
  %r942 = load ptr, ptr %r941
  %r943 = call ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr %r942)
  store ptr %r943, ptr %r944
  %r945 = load ptr, ptr %r934
  %r946 = getelementptr inbounds i8, ptr %r945, i64 64
  %r947 = load ptr, ptr %r946
  %r948 = getelementptr inbounds i8, ptr %r947, i64 12
  %r949 = load i32, ptr %r948
  %r950 = zext i32 %r949 to i64
  %r951 = getelementptr inbounds i8, ptr %r947, i64 24
  %r952 = load ptr, ptr %r951
  store i64 0, ptr %r953
  br label %f_c_177
f_c_177:
  %r955 = load i64, ptr %r953
  %r956 = icmp slt i64 %r955, %r950
  br i1 %r956, label %f_b_178, label %f_e_180
f_b_178:
  %r957 = getelementptr inbounds i64, ptr %r952, i64 %r955
  %r958 = load i64, ptr %r957
  %r959 = inttoptr i64 %r958 to ptr
  store ptr %r959, ptr %r954
  %r961 = load ptr, ptr %r954
  %r962 = getelementptr inbounds i8, ptr %r961, i64 16
  %r963 = load i1, ptr %r962
  store i1 %r963, ptr %r960
  br i1 %r963, label %sc_rhs_181, label %sc_end_182
sc_rhs_181:
  %r964 = load ptr, ptr %r954
  %r965 = getelementptr inbounds i8, ptr %r964, i64 32
  %r966 = load ptr, ptr %r965
  %r967 = call i8 @bs_str_eq(ptr %r966, ptr @.str_151)
  %r968 = icmp ne i8 %r967, 0
  %r969 = xor i1 %r968, true
  store i1 %r969, ptr %r960
  br label %sc_end_182
sc_end_182:
  %r970 = load i1, ptr %r960
  store i64 0, ptr %r971
  br i1 %r970, label %if_t_183, label %if_e_184
if_t_183:
  %r972 = load ptr, ptr %r954
  %r973 = getelementptr inbounds i8, ptr %r972, i64 56
  %r974 = load ptr, ptr %r973
  %r975 = call i8 @bs_str_eq(ptr %r974, ptr @.str_152)
  %r976 = icmp ne i8 %r975, 0
  store i64 0, ptr %r977
  br i1 %r976, label %if_t_186, label %if_e_187
if_t_186:
  %r978 = ptrtoint ptr @.str_153 to i64
  store i64 %r978, ptr %r977
  br label %if_x_188
if_e_187:
  %r979 = load ptr, ptr %r954
  %r980 = getelementptr inbounds i8, ptr %r979, i64 56
  %r981 = load ptr, ptr %r980
  %r982 = call i8 @bs_str_eq(ptr %r981, ptr @.str_154)
  %r983 = icmp ne i8 %r982, 0
  store i64 0, ptr %r984
  br i1 %r983, label %if_t_189, label %if_e_190
if_t_189:
  %r985 = ptrtoint ptr @.str_155 to i64
  store i64 %r985, ptr %r984
  br label %if_x_191
if_e_190:
  %r986 = load ptr, ptr %r954
  %r987 = getelementptr inbounds i8, ptr %r986, i64 56
  %r988 = load ptr, ptr %r987
  %r989 = call i8 @bs_str_eq(ptr %r988, ptr @.str_156)
  %r990 = icmp ne i8 %r989, 0
  store i64 0, ptr %r991
  br i1 %r990, label %if_t_192, label %if_e_193
if_t_192:
  %r992 = ptrtoint ptr @.str_156 to i64
  store i64 %r992, ptr %r991
  br label %if_x_194
if_e_193:
  %r993 = ptrtoint ptr @.str_157 to i64
  store i64 %r993, ptr %r991
  br label %if_x_194
if_x_194:
  %r994 = load i64, ptr %r991
  %r995 = inttoptr i64 %r994 to ptr
  call void @bs_inc_rc(ptr %r995)
  %r996 = ptrtoint ptr %r995 to i64
  store i64 %r996, ptr %r984
  br label %if_x_191
if_x_191:
  %r997 = load i64, ptr %r984
  %r998 = inttoptr i64 %r997 to ptr
  call void @bs_inc_rc(ptr %r998)
  %r999 = ptrtoint ptr %r998 to i64
  store i64 %r999, ptr %r977
  br label %if_x_188
if_x_188:
  %r1000 = load i64, ptr %r977
  %r1001 = inttoptr i64 %r1000 to ptr
  store ptr %r1001, ptr %r1002
  call void @bs_inc_rc(ptr %r1001)
  %r1003 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1003, ptr %r1004
  %r1005 = load ptr, ptr %r954
  %r1006 = getelementptr inbounds i8, ptr %r1005, i64 48
  %r1007 = load ptr, ptr %r1006
  %r1008 = getelementptr inbounds i8, ptr %r1007, i64 12
  %r1009 = load i32, ptr %r1008
  %r1010 = zext i32 %r1009 to i64
  %r1011 = getelementptr inbounds i8, ptr %r1007, i64 24
  %r1012 = load ptr, ptr %r1011
  store i64 0, ptr %r1013
  br label %f_c_195
f_c_195:
  %r1015 = load i64, ptr %r1013
  %r1016 = icmp slt i64 %r1015, %r1010
  br i1 %r1016, label %f_b_196, label %f_e_198
f_b_196:
  %r1017 = getelementptr inbounds i64, ptr %r1012, i64 %r1015
  %r1018 = load i64, ptr %r1017
  %r1019 = inttoptr i64 %r1018 to ptr
  store ptr %r1019, ptr %r1014
  %r1020 = load ptr, ptr %r1014
  %r1021 = getelementptr inbounds i8, ptr %r1020, i64 24
  %r1022 = load ptr, ptr %r1021
  %r1023 = call i8 @bs_str_eq(ptr %r1022, ptr @.str_152)
  %r1024 = icmp ne i8 %r1023, 0
  store i64 0, ptr %r1025
  br i1 %r1024, label %if_t_199, label %if_e_200
if_t_199:
  %r1026 = ptrtoint ptr @.str_153 to i64
  store i64 %r1026, ptr %r1025
  br label %if_x_201
if_e_200:
  %r1027 = load ptr, ptr %r1014
  %r1028 = getelementptr inbounds i8, ptr %r1027, i64 24
  %r1029 = load ptr, ptr %r1028
  %r1030 = call i8 @bs_str_eq(ptr %r1029, ptr @.str_154)
  %r1031 = icmp ne i8 %r1030, 0
  store i64 0, ptr %r1032
  br i1 %r1031, label %if_t_202, label %if_e_203
if_t_202:
  %r1033 = ptrtoint ptr @.str_155 to i64
  store i64 %r1033, ptr %r1032
  br label %if_x_204
if_e_203:
  %r1034 = load ptr, ptr %r1014
  %r1035 = getelementptr inbounds i8, ptr %r1034, i64 24
  %r1036 = load ptr, ptr %r1035
  %r1037 = call i8 @bs_str_eq(ptr %r1036, ptr @.str_156)
  %r1038 = icmp ne i8 %r1037, 0
  store i64 0, ptr %r1039
  br i1 %r1038, label %if_t_205, label %if_e_206
if_t_205:
  %r1040 = ptrtoint ptr @.str_156 to i64
  store i64 %r1040, ptr %r1039
  br label %if_x_207
if_e_206:
  %r1041 = ptrtoint ptr @.str_157 to i64
  store i64 %r1041, ptr %r1039
  br label %if_x_207
if_x_207:
  %r1042 = load i64, ptr %r1039
  %r1043 = inttoptr i64 %r1042 to ptr
  call void @bs_inc_rc(ptr %r1043)
  %r1044 = ptrtoint ptr %r1043 to i64
  store i64 %r1044, ptr %r1032
  br label %if_x_204
if_x_204:
  %r1045 = load i64, ptr %r1032
  %r1046 = inttoptr i64 %r1045 to ptr
  call void @bs_inc_rc(ptr %r1046)
  %r1047 = ptrtoint ptr %r1046 to i64
  store i64 %r1047, ptr %r1025
  br label %if_x_201
if_x_201:
  %r1048 = load i64, ptr %r1025
  %r1049 = inttoptr i64 %r1048 to ptr
  store ptr %r1049, ptr %r1050
  call void @bs_inc_rc(ptr %r1049)
  %r1051 = load ptr, ptr %r1004
  %r1052 = load ptr, ptr %r1050
  %r1053 = call ptr @bs_str_concat(ptr %r1052, ptr @.str_158)
  %r1054 = load ptr, ptr %r1014
  %r1055 = getelementptr inbounds i8, ptr %r1054, i64 16
  %r1056 = load ptr, ptr %r1055
  %r1057 = call ptr @bs_str_concat(ptr %r1053, ptr %r1056)
  call void @bs_inc_rc(ptr %r1057)
  %r1058 = ptrtoint ptr %r1057 to i64
  %r1059 = call ptr @bs_list_push(ptr %r1051, i64 %r1058)
  store ptr %r1059, ptr %r1004
  %r1060 = load ptr, ptr %r1050
  call void @bs_dec_rc(ptr %r1060)
  br label %f_s_197
f_s_197:
  %r1061 = add i64 %r1015, 1
  store i64 %r1061, ptr %r1013
  br label %f_c_195
f_e_198:
  %r1062 = load ptr, ptr %r1004
  %r1063 = call ptr @bs_list_join(ptr %r1062, ptr @.str_159)
  store ptr %r1063, ptr %r1064
  %r1065 = load ptr, ptr %r926
  %r1066 = load ptr, ptr %r1002
  %r1067 = call ptr @bs_str_concat(ptr %r1066, ptr @.str_160)
  %r1068 = load ptr, ptr %r944
  %r1069 = call ptr @bs_str_concat(ptr %r1067, ptr %r1068)
  %r1070 = call ptr @bs_str_concat(ptr %r1069, ptr @.str_57)
  %r1071 = load ptr, ptr %r954
  %r1072 = getelementptr inbounds i8, ptr %r1071, i64 32
  %r1073 = load ptr, ptr %r1072
  %r1074 = call ptr @bs_str_concat(ptr %r1070, ptr %r1073)
  %r1075 = call ptr @bs_str_concat(ptr %r1074, ptr @.str_161)
  %r1076 = load ptr, ptr %r1064
  %r1077 = call ptr @bs_str_concat(ptr %r1075, ptr %r1076)
  %r1078 = call ptr @bs_str_concat(ptr %r1077, ptr @.str_162)
  call void @bs_inc_rc(ptr %r1078)
  %r1079 = ptrtoint ptr %r1078 to i64
  %r1080 = call ptr @bs_list_push(ptr %r1065, i64 %r1079)
  store ptr %r1080, ptr %r926
  %r1081 = load ptr, ptr %r1064
  call void @bs_dec_rc(ptr %r1081)
  %r1082 = load ptr, ptr %r1004
  call void @bs_dec_rc(ptr %r1082)
  %r1083 = load ptr, ptr %r1002
  call void @bs_dec_rc(ptr %r1083)
  store i64 0, ptr %r971
  br label %if_x_185
if_e_184:
  br label %if_x_185
if_x_185:
  %r1084 = load i64, ptr %r971
  br label %f_s_179
f_s_179:
  %r1085 = add i64 %r955, 1
  store i64 %r1085, ptr %r953
  br label %f_c_177
f_e_180:
  %r1086 = load ptr, ptr %r944
  call void @bs_dec_rc(ptr %r1086)
  br label %f_s_175
f_s_175:
  %r1087 = add i64 %r935, 1
  store i64 %r1087, ptr %r933
  br label %f_c_173
f_e_176:
  %r1088 = load ptr, ptr %r4
  %r1089 = call ptr @bs_str_replace(ptr %r1088, ptr @.str_163, ptr @.str_164)
  %r1090 = call ptr @bs_str_replace(ptr %r1089, ptr @.str_165, ptr @.str_164)
  %r1091 = call ptr @bs_str_replace(ptr %r1090, ptr @.str_166, ptr @.str_164)
  store ptr %r1091, ptr %r1092
  %r1093 = load ptr, ptr %r1092
  %r1094 = load ptr, ptr %r926
  %r1095 = call ptr @bs_list_join(ptr %r1094, ptr @.str_35)
  %r1096 = call ptr @bs_str_concat(ptr %r1095, ptr @.str_35)
  %r1097 = call ptr @bs_fs_write(ptr %r1093, ptr %r1096)
  store ptr %r1097, ptr %r1098
  %r1099 = load ptr, ptr %r1098
  call void @bs_dec_rc(ptr %r1099)
  %r1100 = load ptr, ptr %r1092
  call void @bs_dec_rc(ptr %r1100)
  %r1101 = load ptr, ptr %r926
  call void @bs_dec_rc(ptr %r1101)
  store i64 0, ptr %r914
  br label %if_x_172
if_e_171:
  br label %if_x_172
if_x_172:
  %r1102 = load i64, ptr %r914
  %r1103 = load ptr, ptr %r9
  %r1104 = call i8 @bs_str_eq(ptr %r1103, ptr @.str_4)
  %r1105 = icmp ne i8 %r1104, 0
  store i64 0, ptr %r1106
  br i1 %r1105, label %if_t_208, label %if_e_209
if_t_208:
  %r1107 = load i1, ptr %r8
  store i64 0, ptr %r1108
  br i1 %r1107, label %if_t_211, label %if_e_212
if_t_211:
  %r1109 = load ptr, ptr %r4
  %r1110 = call ptr @bs_str_concat(ptr @.str_113, ptr %r1109)
  %r1111 = call ptr @bs_str_concat(ptr %r1110, ptr @.str_167)
  %r1112 = load i64, ptr %r540
  %r1113 = call ptr @bs_int_to_str(i64 %r1112)
  %r1114 = call ptr @bs_str_concat(ptr %r1111, ptr %r1113)
  %r1115 = call ptr @bs_str_concat(ptr %r1114, ptr @.str_168)
  %r1116 = load i64, ptr %r541
  %r1117 = call ptr @bs_int_to_str(i64 %r1116)
  %r1118 = call ptr @bs_str_concat(ptr %r1115, ptr %r1117)
  %r1119 = call ptr @bs_str_concat(ptr %r1118, ptr @.str_138)
  call void @bs_cli_print(ptr %r1119)
  store i64 0, ptr %r1108
  br label %if_x_213
if_e_212:
  %r1120 = load ptr, ptr %r4
  %r1121 = call ptr @bs_str_concat(ptr @.str_115, ptr %r1120)
  %r1122 = call ptr @bs_str_concat(ptr %r1121, ptr @.str_169)
  %r1123 = load i64, ptr %r540
  %r1124 = call ptr @bs_int_to_str(i64 %r1123)
  %r1125 = call ptr @bs_str_concat(ptr %r1122, ptr %r1124)
  %r1126 = call ptr @bs_str_concat(ptr %r1125, ptr @.str_170)
  %r1127 = load i64, ptr %r541
  %r1128 = call ptr @bs_int_to_str(i64 %r1127)
  %r1129 = call ptr @bs_str_concat(ptr %r1126, ptr %r1128)
  %r1130 = call ptr @bs_str_concat(ptr %r1129, ptr @.str_140)
  %r1131 = load ptr, ptr %r114
  %r1132 = call ptr @bs_str_concat(ptr %r1130, ptr %r1131)
  %r1133 = call ptr @bs_str_concat(ptr %r1132, ptr @.str_117)
  call void @bs_cli_print(ptr %r1133)
  store i64 0, ptr %r1108
  br label %if_x_213
if_x_213:
  %r1134 = load i64, ptr %r1108
  store i64 %r1134, ptr %r1106
  br label %if_x_210
if_e_209:
  br label %if_x_210
if_x_210:
  %r1135 = load i64, ptr %r1106
  %r1136 = load ptr, ptr %r912
  call void @bs_dec_rc(ptr %r1136)
  %r1137 = load ptr, ptr %r814
  call void @bs_dec_rc(ptr %r1137)
  %r1138 = load ptr, ptr %r721
  call void @bs_dec_rc(ptr %r1138)
  %r1139 = load ptr, ptr %r708
  call void @bs_dec_rc(ptr %r1139)
  %r1140 = load ptr, ptr %r373
  call void @bs_dec_rc(ptr %r1140)
  %r1141 = load ptr, ptr %r370
  call void @bs_dec_rc(ptr %r1141)
  %r1142 = load ptr, ptr %r360
  call void @bs_dec_rc(ptr %r1142)
  %r1143 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r1143)
  %r1144 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r1144)
  %r1145 = load ptr, ptr %r238
  call void @bs_dec_rc(ptr %r1145)
  %r1146 = load ptr, ptr %r226
  call void @bs_dec_rc(ptr %r1146)
  %r1147 = load ptr, ptr %r197
  call void @bs_dec_rc(ptr %r1147)
  %r1148 = load ptr, ptr %r178
  call void @bs_dec_rc(ptr %r1148)
  %r1149 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r1149)
  %r1150 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r1150)
  %r1151 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r1151)
  %r1152 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r1152)
  %r1153 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r1153)
  %r1154 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r1154)
  %r1155 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r1155)
  %r1156 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r1156)
  %r1157 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r1157)
  %r1158 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r1158)
  %r1159 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r1159)
  %r1160 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r1160)
  %r1161 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r1161)
  %r1162 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r1162)
  %r1163 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r1163)
  ret i64 0
if_e_168:
  br label %if_x_169
if_x_169:
  %r1164 = load i64, ptr %r908
  store i64 %r1164, ptr %r900
  br label %m_end_164
m_next_166:
  %r1165 = getelementptr inbounds i8, ptr %r899, i64 16
  %r1166 = load i64, ptr %r1165
  %r1167 = icmp eq i64 %r1166, 0
  br i1 %r1167, label %m_arm_214, label %m_next_215
m_arm_214:
  %r1168 = getelementptr inbounds i8, ptr %r899, i64 24
  %r1169 = load i64, ptr %r1168
  %r1171 = inttoptr i64 %r1169 to ptr
  store ptr %r1171, ptr %r1170
  store i64 0, ptr %r1172
  br i1 true, label %if_t_216, label %if_e_217
if_t_216:
  %r1173 = load ptr, ptr %r1170
  %r1174 = call ptr @bs_str_concat(ptr @.str_171, ptr %r1173)
  call void @bs_cli_print(ptr %r1174)
  %r1175 = load ptr, ptr %r814
  call void @bs_dec_rc(ptr %r1175)
  %r1176 = load ptr, ptr %r721
  call void @bs_dec_rc(ptr %r1176)
  %r1177 = load ptr, ptr %r708
  call void @bs_dec_rc(ptr %r1177)
  %r1178 = load ptr, ptr %r373
  call void @bs_dec_rc(ptr %r1178)
  %r1179 = load ptr, ptr %r370
  call void @bs_dec_rc(ptr %r1179)
  %r1180 = load ptr, ptr %r360
  call void @bs_dec_rc(ptr %r1180)
  %r1181 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r1181)
  %r1182 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r1182)
  %r1183 = load ptr, ptr %r238
  call void @bs_dec_rc(ptr %r1183)
  %r1184 = load ptr, ptr %r226
  call void @bs_dec_rc(ptr %r1184)
  %r1185 = load ptr, ptr %r197
  call void @bs_dec_rc(ptr %r1185)
  %r1186 = load ptr, ptr %r178
  call void @bs_dec_rc(ptr %r1186)
  %r1187 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r1187)
  %r1188 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r1188)
  %r1189 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r1189)
  %r1190 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r1190)
  %r1191 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r1191)
  %r1192 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r1192)
  %r1193 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r1193)
  %r1194 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r1194)
  %r1195 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r1195)
  %r1196 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r1196)
  %r1197 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r1197)
  %r1198 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r1198)
  %r1199 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r1199)
  %r1200 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r1200)
  %r1201 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r1201)
  ret i64 1
if_e_217:
  br label %if_x_218
if_x_218:
  %r1202 = load i64, ptr %r1172
  store i64 %r1202, ptr %r900
  br label %m_end_164
m_next_215:
  br label %m_end_164
m_end_164:
  %r1203 = load i64, ptr %r900
  %r1204 = load ptr, ptr %r814
  call void @bs_dec_rc(ptr %r1204)
  %r1205 = load ptr, ptr %r721
  call void @bs_dec_rc(ptr %r1205)
  %r1206 = load ptr, ptr %r708
  call void @bs_dec_rc(ptr %r1206)
  %r1207 = load ptr, ptr %r373
  call void @bs_dec_rc(ptr %r1207)
  %r1208 = load ptr, ptr %r370
  call void @bs_dec_rc(ptr %r1208)
  %r1209 = load ptr, ptr %r360
  call void @bs_dec_rc(ptr %r1209)
  %r1210 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r1210)
  %r1211 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r1211)
  %r1212 = load ptr, ptr %r238
  call void @bs_dec_rc(ptr %r1212)
  %r1213 = load ptr, ptr %r226
  call void @bs_dec_rc(ptr %r1213)
  %r1214 = load ptr, ptr %r197
  call void @bs_dec_rc(ptr %r1214)
  %r1215 = load ptr, ptr %r178
  call void @bs_dec_rc(ptr %r1215)
  %r1216 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r1216)
  %r1217 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r1217)
  %r1218 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r1218)
  %r1219 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r1219)
  %r1220 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r1220)
  %r1221 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r1221)
  %r1222 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r1222)
  %r1223 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r1223)
  %r1224 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r1224)
  %r1225 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r1225)
  %r1226 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r1226)
  %r1227 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r1227)
  %r1228 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r1228)
  %r1229 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r1229)
  %r1230 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r1230)
  ret i64 %r1203
}

define internal i1 @bs_fn_boundaries_main_bs_is_ident_byte(i64 %arg_b) {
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
  %r7 = icmp sge i64 %r6, 48
  store i1 %r7, ptr %r5
  br i1 %r7, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r8 = load i64, ptr %r1
  %r9 = icmp sle i64 %r8, 57
  store i1 %r9, ptr %r5
  br label %sc_end_2
sc_end_2:
  %r10 = load i1, ptr %r5
  store i1 %r10, ptr %r4
  br i1 %r10, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r12 = load i64, ptr %r1
  %r13 = icmp sge i64 %r12, 65
  store i1 %r13, ptr %r11
  br i1 %r13, label %sc_rhs_5, label %sc_end_6
sc_rhs_5:
  %r14 = load i64, ptr %r1
  %r15 = icmp sle i64 %r14, 90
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
  %r20 = icmp sge i64 %r19, 97
  store i1 %r20, ptr %r18
  br i1 %r20, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r21 = load i64, ptr %r1
  %r22 = icmp sle i64 %r21, 122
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

define internal i1 @bs_fn_boundaries_main_bs_expr_calls_ident(ptr %arg_src, ptr %arg_name) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  %r10 = alloca i64
  %r15 = alloca i64
  %r16 = alloca i1
  %r23 = alloca i64
  %r26 = alloca i64
  %r36 = alloca ptr
  %r40 = alloca i64
  %r43 = alloca i64
  %r50 = alloca i64
  %r53 = alloca i64
  %r62 = alloca i64
  %r63 = alloca i1
  %r74 = alloca i1
  %r76 = alloca i64
  store ptr %arg_src, ptr %r1
  store ptr %arg_name, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = call ptr @bs_str_concat(ptr %r3, ptr @.str_161)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 12
  %r8 = load i32, ptr %r7
  %r9 = zext i32 %r8 to i64
  store i64 %r9, ptr %r10
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 12
  %r13 = load i32, ptr %r12
  %r14 = zext i32 %r13 to i64
  store i64 %r14, ptr %r15
  %r17 = load i64, ptr %r10
  %r18 = icmp eq i64 %r17, 0
  store i1 %r18, ptr %r16
  br i1 %r18, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r19 = load i64, ptr %r15
  %r20 = load i64, ptr %r10
  %r21 = icmp slt i64 %r19, %r20
  store i1 %r21, ptr %r16
  br label %sc_end_2
sc_end_2:
  %r22 = load i1, ptr %r16
  store i64 0, ptr %r23
  br i1 %r22, label %if_t_3, label %if_e_4
if_t_3:
  ret i1 false
if_e_4:
  br label %if_x_5
if_x_5:
  %r24 = load i64, ptr %r23
  %r25 = icmp ne i64 %r24, 0
  store i64 0, ptr %r26
  br label %w_c_6
w_c_6:
  %r27 = load i64, ptr %r26
  %r28 = load i64, ptr %r15
  %r29 = load i64, ptr %r10
  %r30 = sub i64 %r28, %r29
  %r31 = icmp sle i64 %r27, %r30
  br i1 %r31, label %w_b_7, label %w_e_8
w_b_7:
  %r32 = load ptr, ptr %r1
  %r33 = load i64, ptr %r26
  %r34 = load i64, ptr %r15
  %r35 = call ptr @bs_str_slice(ptr %r32, i64 %r33, i64 %r34)
  store ptr %r35, ptr %r36
  %r37 = load ptr, ptr %r36
  %r38 = load ptr, ptr %r5
  %r39 = call i64 @bs_str_index_of(ptr %r37, ptr %r38)
  store i64 %r39, ptr %r40
  %r41 = load i64, ptr %r40
  %r42 = icmp slt i64 %r41, 0
  store i64 0, ptr %r43
  br i1 %r42, label %if_t_9, label %if_e_10
if_t_9:
  %r44 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r44)
  ret i1 false
if_e_10:
  br label %if_x_11
if_x_11:
  %r45 = load i64, ptr %r43
  %r46 = icmp ne i64 %r45, 0
  %r47 = load i64, ptr %r26
  %r48 = load i64, ptr %r40
  %r49 = add i64 %r47, %r48
  store i64 %r49, ptr %r50
  %r51 = load i64, ptr %r50
  %r52 = icmp eq i64 %r51, 0
  store i64 0, ptr %r53
  br i1 %r52, label %if_t_12, label %if_e_13
if_t_12:
  %r54 = zext i1 true to i64
  store i64 %r54, ptr %r53
  br label %if_x_14
if_e_13:
  %r55 = load ptr, ptr %r1
  %r56 = load i64, ptr %r50
  %r57 = sub i64 %r56, 1
  %r58 = add i64 %r57, 16
  %r59 = getelementptr inbounds i8, ptr %r55, i64 %r58
  %r60 = load i8, ptr %r59
  %r61 = zext i8 %r60 to i64
  store i64 %r61, ptr %r62
  %r64 = load i64, ptr %r62
  %r65 = call i1 @bs_fn_boundaries_main_bs_is_ident_byte(i64 %r64)
  %r67 = xor i1 %r65, true
  store i1 %r67, ptr %r63
  br i1 %r67, label %sc_rhs_15, label %sc_end_16
sc_rhs_15:
  %r68 = load i64, ptr %r62
  %r69 = icmp ne i64 %r68, 46
  store i1 %r69, ptr %r63
  br label %sc_end_16
sc_end_16:
  %r70 = load i1, ptr %r63
  %r71 = zext i1 %r70 to i64
  store i64 %r71, ptr %r53
  br label %if_x_14
if_x_14:
  %r72 = load i64, ptr %r53
  %r73 = icmp ne i64 %r72, 0
  store i1 %r73, ptr %r74
  %r75 = load i1, ptr %r74
  store i64 0, ptr %r76
  br i1 %r75, label %if_t_17, label %if_e_18
if_t_17:
  %r77 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r77)
  ret i1 true
if_e_18:
  br label %if_x_19
if_x_19:
  %r78 = load i64, ptr %r76
  %r79 = icmp ne i64 %r78, 0
  %r80 = load i64, ptr %r50
  %r81 = add i64 %r80, 1
  store i64 %r81, ptr %r26
  %r82 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r82)
  br label %w_c_6
w_e_8:
  ret i1 false
}

define internal i64 @bs_fn_boundaries_main_bs_run_native_tests(ptr %arg_root, ptr %arg_filter_sym, i1 %arg_as_json) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r6 = alloca ptr
  %r8 = alloca ptr
  %r10 = alloca ptr
  %r12 = alloca ptr
  %r14 = alloca ptr
  %r21 = alloca i64
  %r22 = alloca ptr
  %r35 = alloca ptr
  %r40 = alloca ptr
  %r44 = alloca ptr
  %r48 = alloca ptr
  %r49 = alloca i1
  %r61 = alloca i64
  %r65 = alloca ptr
  %r67 = alloca ptr
  %r69 = alloca ptr
  %r71 = alloca ptr
  %r80 = alloca i64
  %r81 = alloca ptr
  %r90 = alloca i64
  %r119 = alloca i64
  %r120 = alloca ptr
  %r129 = alloca i64
  %r146 = alloca i64
  %r147 = alloca ptr
  %r156 = alloca i64
  %r176 = alloca i64
  %r177 = alloca ptr
  %r191 = alloca i64
  %r210 = alloca i64
  %r211 = alloca ptr
  %r217 = alloca i1
  %r229 = alloca i64
  %r257 = alloca i64
  %r258 = alloca ptr
  %r272 = alloca i64
  %r273 = alloca ptr
  %r285 = alloca i64
  %r286 = alloca ptr
  %r295 = alloca i64
  %r332 = alloca i64
  %r339 = alloca i64
  %r340 = alloca ptr
  %r354 = alloca i1
  %r366 = alloca i64
  %r368 = alloca i64
  %r382 = alloca ptr
  %r385 = alloca ptr
  %r390 = alloca i64
  %r393 = alloca i64
  %r406 = alloca i64
  %r412 = alloca ptr
  %r414 = alloca i64
  %r417 = alloca ptr
  %r422 = alloca i64
  %r439 = alloca ptr
  %r441 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_filter_sym, ptr %r2
  store i1 %arg_as_json, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r4, ptr @.str_4)
  store ptr %r5, ptr %r6
  %r7 = call ptr @bs_list_alloc(i64 0)
  store ptr %r7, ptr %r8
  %r9 = call ptr @bs_list_alloc(i64 0)
  store ptr %r9, ptr %r10
  %r11 = call ptr @bs_map_new()
  store ptr %r11, ptr %r12
  %r13 = call ptr @bs_list_alloc(i64 0)
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r6
  %r16 = getelementptr inbounds i8, ptr %r15, i64 12
  %r17 = load i32, ptr %r16
  %r18 = zext i32 %r17 to i64
  %r19 = getelementptr inbounds i8, ptr %r15, i64 24
  %r20 = load ptr, ptr %r19
  store i64 0, ptr %r21
  br label %f_c_1
f_c_1:
  %r23 = load i64, ptr %r21
  %r24 = icmp slt i64 %r23, %r18
  br i1 %r24, label %f_b_2, label %f_e_4
f_b_2:
  %r25 = getelementptr inbounds i64, ptr %r20, i64 %r23
  %r26 = load i64, ptr %r25
  %r27 = inttoptr i64 %r26 to ptr
  store ptr %r27, ptr %r22
  %r28 = load ptr, ptr %r1
  %r29 = load ptr, ptr %r22
  %r30 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r28, ptr %r29)
  %r31 = call ptr @bs_fs_read(ptr %r30)
  %r32 = getelementptr inbounds i8, ptr %r31, i64 16
  %r33 = load i64, ptr %r32
  %r34 = icmp eq i64 %r33, 0
  br i1 %r34, label %coal_fb_5, label %coal_ok_6
coal_fb_5:
  store ptr @.str_4, ptr %r35
  br label %coal_end_7
coal_ok_6:
  %r36 = getelementptr inbounds i8, ptr %r31, i64 24
  %r37 = load i64, ptr %r36
  %r38 = inttoptr i64 %r37 to ptr
  store ptr %r38, ptr %r35
  br label %coal_end_7
coal_end_7:
  %r39 = load ptr, ptr %r35
  store ptr %r39, ptr %r40
  call void @bs_inc_rc(ptr %r39)
  %r41 = load ptr, ptr %r22
  %r42 = load ptr, ptr %r40
  %r43 = call ptr @bs_fn_core_test_gen_bs_extract_examples(ptr %r41, ptr %r42)
  store ptr %r43, ptr %r44
  %r45 = load ptr, ptr %r22
  %r46 = load ptr, ptr %r40
  %r47 = call ptr @bs_fn_core_test_gen_bs_extract_verifies(ptr %r45, ptr %r46)
  store ptr %r47, ptr %r48
  %r50 = load ptr, ptr %r44
  %r51 = getelementptr inbounds i8, ptr %r50, i64 12
  %r52 = load i32, ptr %r51
  %r53 = zext i32 %r52 to i64
  %r54 = icmp sgt i64 %r53, 0
  store i1 %r54, ptr %r49
  br i1 %r54, label %sc_end_9, label %sc_rhs_8
sc_rhs_8:
  %r55 = load ptr, ptr %r48
  %r56 = getelementptr inbounds i8, ptr %r55, i64 12
  %r57 = load i32, ptr %r56
  %r58 = zext i32 %r57 to i64
  %r59 = icmp sgt i64 %r58, 0
  store i1 %r59, ptr %r49
  br label %sc_end_9
sc_end_9:
  %r60 = load i1, ptr %r49
  store i64 0, ptr %r61
  br i1 %r60, label %if_t_10, label %if_e_11
if_t_10:
  %r62 = load ptr, ptr %r22
  %r63 = load ptr, ptr %r40
  %r64 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r62, ptr %r63)
  store ptr %r64, ptr %r65
  %r66 = call ptr @bs_map_new()
  store ptr %r66, ptr %r67
  %r68 = call ptr @bs_list_alloc(i64 0)
  store ptr %r68, ptr %r69
  %r70 = call ptr @bs_list_alloc(i64 0)
  store ptr %r70, ptr %r71
  %r72 = load ptr, ptr %r65
  %r73 = getelementptr inbounds i8, ptr %r72, i64 64
  %r74 = load ptr, ptr %r73
  %r75 = getelementptr inbounds i8, ptr %r74, i64 12
  %r76 = load i32, ptr %r75
  %r77 = zext i32 %r76 to i64
  %r78 = getelementptr inbounds i8, ptr %r74, i64 24
  %r79 = load ptr, ptr %r78
  store i64 0, ptr %r80
  br label %f_c_13
f_c_13:
  %r82 = load i64, ptr %r80
  %r83 = icmp slt i64 %r82, %r77
  br i1 %r83, label %f_b_14, label %f_e_16
f_b_14:
  %r84 = getelementptr inbounds i64, ptr %r79, i64 %r82
  %r85 = load i64, ptr %r84
  %r86 = inttoptr i64 %r85 to ptr
  store ptr %r86, ptr %r81
  %r87 = load ptr, ptr %r81
  %r88 = getelementptr inbounds i8, ptr %r87, i64 16
  %r89 = load i1, ptr %r88
  store i64 0, ptr %r90
  br i1 %r89, label %if_t_17, label %if_e_18
if_t_17:
  %r91 = load ptr, ptr %r67
  %r92 = load ptr, ptr %r81
  %r93 = getelementptr inbounds i8, ptr %r92, i64 32
  %r94 = load ptr, ptr %r93
  call void @bs_inc_rc(ptr @.str_63)
  %r95 = ptrtoint ptr @.str_63 to i64
  %r96 = call ptr @bs_map_set_mut(ptr %r91, ptr %r94, i64 %r95)
  store ptr %r96, ptr %r67
  %r97 = load ptr, ptr %r71
  %r98 = load ptr, ptr %r81
  %r99 = getelementptr inbounds i8, ptr %r98, i64 32
  %r100 = load ptr, ptr %r99
  call void @bs_inc_rc(ptr %r100)
  %r101 = ptrtoint ptr %r100 to i64
  %r102 = call ptr @bs_list_push(ptr %r97, i64 %r101)
  store ptr %r102, ptr %r71
  store i64 0, ptr %r90
  br label %if_x_19
if_e_18:
  %r103 = load ptr, ptr %r69
  %r104 = load ptr, ptr %r81
  %r105 = getelementptr inbounds i8, ptr %r104, i64 32
  %r106 = load ptr, ptr %r105
  call void @bs_inc_rc(ptr %r106)
  %r107 = ptrtoint ptr %r106 to i64
  %r108 = call ptr @bs_list_push(ptr %r103, i64 %r107)
  store ptr %r108, ptr %r69
  store i64 0, ptr %r90
  br label %if_x_19
if_x_19:
  %r109 = load i64, ptr %r90
  br label %f_s_15
f_s_15:
  %r110 = add i64 %r82, 1
  store i64 %r110, ptr %r80
  br label %f_c_13
f_e_16:
  %r111 = load ptr, ptr %r65
  %r112 = getelementptr inbounds i8, ptr %r111, i64 48
  %r113 = load ptr, ptr %r112
  %r114 = getelementptr inbounds i8, ptr %r113, i64 12
  %r115 = load i32, ptr %r114
  %r116 = zext i32 %r115 to i64
  %r117 = getelementptr inbounds i8, ptr %r113, i64 24
  %r118 = load ptr, ptr %r117
  store i64 0, ptr %r119
  br label %f_c_20
f_c_20:
  %r121 = load i64, ptr %r119
  %r122 = icmp slt i64 %r121, %r116
  br i1 %r122, label %f_b_21, label %f_e_23
f_b_21:
  %r123 = getelementptr inbounds i64, ptr %r118, i64 %r121
  %r124 = load i64, ptr %r123
  %r125 = inttoptr i64 %r124 to ptr
  store ptr %r125, ptr %r120
  %r126 = load ptr, ptr %r120
  %r127 = getelementptr inbounds i8, ptr %r126, i64 16
  %r128 = load i1, ptr %r127
  store i64 0, ptr %r129
  br i1 %r128, label %if_t_24, label %if_e_25
if_t_24:
  %r130 = load ptr, ptr %r71
  %r131 = load ptr, ptr %r120
  %r132 = getelementptr inbounds i8, ptr %r131, i64 24
  %r133 = load ptr, ptr %r132
  call void @bs_inc_rc(ptr %r133)
  %r134 = ptrtoint ptr %r133 to i64
  %r135 = call ptr @bs_list_push(ptr %r130, i64 %r134)
  store ptr %r135, ptr %r71
  store i64 0, ptr %r129
  br label %if_x_26
if_e_25:
  br label %if_x_26
if_x_26:
  %r136 = load i64, ptr %r129
  br label %f_s_22
f_s_22:
  %r137 = add i64 %r121, 1
  store i64 %r137, ptr %r119
  br label %f_c_20
f_e_23:
  %r138 = load ptr, ptr %r65
  %r139 = getelementptr inbounds i8, ptr %r138, i64 56
  %r140 = load ptr, ptr %r139
  %r141 = getelementptr inbounds i8, ptr %r140, i64 12
  %r142 = load i32, ptr %r141
  %r143 = zext i32 %r142 to i64
  %r144 = getelementptr inbounds i8, ptr %r140, i64 24
  %r145 = load ptr, ptr %r144
  store i64 0, ptr %r146
  br label %f_c_27
f_c_27:
  %r148 = load i64, ptr %r146
  %r149 = icmp slt i64 %r148, %r143
  br i1 %r149, label %f_b_28, label %f_e_30
f_b_28:
  %r150 = getelementptr inbounds i64, ptr %r145, i64 %r148
  %r151 = load i64, ptr %r150
  %r152 = inttoptr i64 %r151 to ptr
  store ptr %r152, ptr %r147
  %r153 = load ptr, ptr %r147
  %r154 = getelementptr inbounds i8, ptr %r153, i64 16
  %r155 = load i1, ptr %r154
  store i64 0, ptr %r156
  br i1 %r155, label %if_t_31, label %if_e_32
if_t_31:
  %r157 = load ptr, ptr %r71
  %r158 = load ptr, ptr %r147
  %r159 = getelementptr inbounds i8, ptr %r158, i64 24
  %r160 = load ptr, ptr %r159
  call void @bs_inc_rc(ptr %r160)
  %r161 = ptrtoint ptr %r160 to i64
  %r162 = call ptr @bs_list_push(ptr %r157, i64 %r161)
  store ptr %r162, ptr %r71
  store i64 0, ptr %r156
  br label %if_x_33
if_e_32:
  br label %if_x_33
if_x_33:
  %r163 = load i64, ptr %r156
  br label %f_s_29
f_s_29:
  %r164 = add i64 %r148, 1
  store i64 %r164, ptr %r146
  br label %f_c_27
f_e_30:
  %r165 = load ptr, ptr %r12
  %r166 = load ptr, ptr %r22
  %r167 = load ptr, ptr %r71
  call void @bs_inc_rc(ptr %r167)
  %r168 = ptrtoint ptr %r167 to i64
  %r169 = call ptr @bs_map_set_mut(ptr %r165, ptr %r166, i64 %r168)
  store ptr %r169, ptr %r12
  %r170 = load ptr, ptr %r44
  %r171 = getelementptr inbounds i8, ptr %r170, i64 12
  %r172 = load i32, ptr %r171
  %r173 = zext i32 %r172 to i64
  %r174 = getelementptr inbounds i8, ptr %r170, i64 24
  %r175 = load ptr, ptr %r174
  store i64 0, ptr %r176
  br label %f_c_34
f_c_34:
  %r178 = load i64, ptr %r176
  %r179 = icmp slt i64 %r178, %r173
  br i1 %r179, label %f_b_35, label %f_e_37
f_b_35:
  %r180 = getelementptr inbounds i64, ptr %r175, i64 %r178
  %r181 = load i64, ptr %r180
  %r182 = inttoptr i64 %r181 to ptr
  store ptr %r182, ptr %r177
  %r183 = load ptr, ptr %r67
  %r184 = load ptr, ptr %r177
  %r185 = getelementptr inbounds i8, ptr %r184, i64 24
  %r186 = load ptr, ptr %r185
  %r187 = call i8 @bs_map_has(ptr %r183, ptr %r186)
  %r188 = icmp ne i8 %r187, 0
  %r190 = xor i1 %r188, true
  store i64 0, ptr %r191
  br i1 %r190, label %if_t_38, label %if_e_39
if_t_38:
  %r192 = load ptr, ptr %r14
  %r193 = load ptr, ptr %r22
  %r194 = call ptr @bs_str_concat(ptr @.str_172, ptr %r193)
  %r195 = call ptr @bs_str_concat(ptr %r194, ptr @.str_173)
  %r196 = load ptr, ptr %r177
  %r197 = getelementptr inbounds i8, ptr %r196, i64 24
  %r198 = load ptr, ptr %r197
  %r199 = call ptr @bs_str_concat(ptr %r195, ptr %r198)
  %r200 = call ptr @bs_str_concat(ptr %r199, ptr @.str_174)
  call void @bs_inc_rc(ptr %r200)
  %r201 = ptrtoint ptr %r200 to i64
  %r202 = call ptr @bs_list_push(ptr %r192, i64 %r201)
  store ptr %r202, ptr %r14
  store i64 0, ptr %r191
  br label %if_x_40
if_e_39:
  br label %if_x_40
if_x_40:
  %r203 = load i64, ptr %r191
  %r204 = load ptr, ptr %r69
  %r205 = getelementptr inbounds i8, ptr %r204, i64 12
  %r206 = load i32, ptr %r205
  %r207 = zext i32 %r206 to i64
  %r208 = getelementptr inbounds i8, ptr %r204, i64 24
  %r209 = load ptr, ptr %r208
  store i64 0, ptr %r210
  br label %f_c_41
f_c_41:
  %r212 = load i64, ptr %r210
  %r213 = icmp slt i64 %r212, %r207
  br i1 %r213, label %f_b_42, label %f_e_44
f_b_42:
  %r214 = getelementptr inbounds i64, ptr %r209, i64 %r212
  %r215 = load i64, ptr %r214
  %r216 = inttoptr i64 %r215 to ptr
  store ptr %r216, ptr %r211
  %r218 = load ptr, ptr %r177
  %r219 = getelementptr inbounds i8, ptr %r218, i64 32
  %r220 = load ptr, ptr %r219
  %r221 = load ptr, ptr %r211
  %r222 = call i1 @bs_fn_boundaries_main_bs_expr_calls_ident(ptr %r220, ptr %r221)
  store i1 %r222, ptr %r217
  br i1 %r222, label %sc_end_46, label %sc_rhs_45
sc_rhs_45:
  %r223 = load ptr, ptr %r177
  %r224 = getelementptr inbounds i8, ptr %r223, i64 40
  %r225 = load ptr, ptr %r224
  %r226 = load ptr, ptr %r211
  %r227 = call i1 @bs_fn_boundaries_main_bs_expr_calls_ident(ptr %r225, ptr %r226)
  store i1 %r227, ptr %r217
  br label %sc_end_46
sc_end_46:
  %r228 = load i1, ptr %r217
  store i64 0, ptr %r229
  br i1 %r228, label %if_t_47, label %if_e_48
if_t_47:
  %r230 = load ptr, ptr %r14
  %r231 = load ptr, ptr %r22
  %r232 = call ptr @bs_str_concat(ptr @.str_175, ptr %r231)
  %r233 = call ptr @bs_str_concat(ptr %r232, ptr @.str_173)
  %r234 = load ptr, ptr %r177
  %r235 = getelementptr inbounds i8, ptr %r234, i64 24
  %r236 = load ptr, ptr %r235
  %r237 = call ptr @bs_str_concat(ptr %r233, ptr %r236)
  %r238 = call ptr @bs_str_concat(ptr %r237, ptr @.str_176)
  %r239 = load ptr, ptr %r211
  %r240 = call ptr @bs_str_concat(ptr %r238, ptr %r239)
  %r241 = call ptr @bs_str_concat(ptr %r240, ptr @.str_177)
  call void @bs_inc_rc(ptr %r241)
  %r242 = ptrtoint ptr %r241 to i64
  %r243 = call ptr @bs_list_push(ptr %r230, i64 %r242)
  store ptr %r243, ptr %r14
  store i64 0, ptr %r229
  br label %if_x_49
if_e_48:
  br label %if_x_49
if_x_49:
  %r244 = load i64, ptr %r229
  br label %f_s_43
f_s_43:
  %r245 = add i64 %r212, 1
  store i64 %r245, ptr %r210
  br label %f_c_41
f_e_44:
  %r246 = load ptr, ptr %r8
  %r247 = load ptr, ptr %r177
  call void @bs_inc_rc(ptr %r247)
  %r248 = ptrtoint ptr %r247 to i64
  %r249 = call ptr @bs_list_push(ptr %r246, i64 %r248)
  store ptr %r249, ptr %r8
  br label %f_s_36
f_s_36:
  %r250 = add i64 %r178, 1
  store i64 %r250, ptr %r176
  br label %f_c_34
f_e_37:
  %r251 = load ptr, ptr %r48
  %r252 = getelementptr inbounds i8, ptr %r251, i64 12
  %r253 = load i32, ptr %r252
  %r254 = zext i32 %r253 to i64
  %r255 = getelementptr inbounds i8, ptr %r251, i64 24
  %r256 = load ptr, ptr %r255
  store i64 0, ptr %r257
  br label %f_c_50
f_c_50:
  %r259 = load i64, ptr %r257
  %r260 = icmp slt i64 %r259, %r254
  br i1 %r260, label %f_b_51, label %f_e_53
f_b_51:
  %r261 = getelementptr inbounds i64, ptr %r256, i64 %r259
  %r262 = load i64, ptr %r261
  %r263 = inttoptr i64 %r262 to ptr
  store ptr %r263, ptr %r258
  %r264 = load ptr, ptr %r258
  %r265 = getelementptr inbounds i8, ptr %r264, i64 32
  %r266 = load ptr, ptr %r265
  %r267 = getelementptr inbounds i8, ptr %r266, i64 12
  %r268 = load i32, ptr %r267
  %r269 = zext i32 %r268 to i64
  %r270 = getelementptr inbounds i8, ptr %r266, i64 24
  %r271 = load ptr, ptr %r270
  store i64 0, ptr %r272
  br label %f_c_54
f_c_54:
  %r274 = load i64, ptr %r272
  %r275 = icmp slt i64 %r274, %r269
  br i1 %r275, label %f_b_55, label %f_e_57
f_b_55:
  %r276 = getelementptr inbounds i64, ptr %r271, i64 %r274
  %r277 = load i64, ptr %r276
  %r278 = inttoptr i64 %r277 to ptr
  store ptr %r278, ptr %r273
  %r279 = load ptr, ptr %r69
  %r280 = getelementptr inbounds i8, ptr %r279, i64 12
  %r281 = load i32, ptr %r280
  %r282 = zext i32 %r281 to i64
  %r283 = getelementptr inbounds i8, ptr %r279, i64 24
  %r284 = load ptr, ptr %r283
  store i64 0, ptr %r285
  br label %f_c_58
f_c_58:
  %r287 = load i64, ptr %r285
  %r288 = icmp slt i64 %r287, %r282
  br i1 %r288, label %f_b_59, label %f_e_61
f_b_59:
  %r289 = getelementptr inbounds i64, ptr %r284, i64 %r287
  %r290 = load i64, ptr %r289
  %r291 = inttoptr i64 %r290 to ptr
  store ptr %r291, ptr %r286
  %r292 = load ptr, ptr %r273
  %r293 = load ptr, ptr %r286
  %r294 = call i1 @bs_fn_boundaries_main_bs_expr_calls_ident(ptr %r292, ptr %r293)
  store i64 0, ptr %r295
  br i1 %r294, label %if_t_62, label %if_e_63
if_t_62:
  %r296 = load ptr, ptr %r14
  %r297 = load ptr, ptr %r22
  %r298 = call ptr @bs_str_concat(ptr @.str_175, ptr %r297)
  %r299 = call ptr @bs_str_concat(ptr %r298, ptr @.str_178)
  %r300 = load ptr, ptr %r258
  %r301 = getelementptr inbounds i8, ptr %r300, i64 24
  %r302 = load ptr, ptr %r301
  %r303 = call ptr @bs_str_concat(ptr %r299, ptr %r302)
  %r304 = call ptr @bs_str_concat(ptr %r303, ptr @.str_179)
  %r305 = load ptr, ptr %r286
  %r306 = call ptr @bs_str_concat(ptr %r304, ptr %r305)
  %r307 = call ptr @bs_str_concat(ptr %r306, ptr @.str_177)
  call void @bs_inc_rc(ptr %r307)
  %r308 = ptrtoint ptr %r307 to i64
  %r309 = call ptr @bs_list_push(ptr %r296, i64 %r308)
  store ptr %r309, ptr %r14
  store i64 0, ptr %r295
  br label %if_x_64
if_e_63:
  br label %if_x_64
if_x_64:
  %r310 = load i64, ptr %r295
  br label %f_s_60
f_s_60:
  %r311 = add i64 %r287, 1
  store i64 %r311, ptr %r285
  br label %f_c_58
f_e_61:
  br label %f_s_56
f_s_56:
  %r312 = add i64 %r274, 1
  store i64 %r312, ptr %r272
  br label %f_c_54
f_e_57:
  %r313 = load ptr, ptr %r10
  %r314 = load ptr, ptr %r258
  call void @bs_inc_rc(ptr %r314)
  %r315 = ptrtoint ptr %r314 to i64
  %r316 = call ptr @bs_list_push(ptr %r313, i64 %r315)
  store ptr %r316, ptr %r10
  br label %f_s_52
f_s_52:
  %r317 = add i64 %r259, 1
  store i64 %r317, ptr %r257
  br label %f_c_50
f_e_53:
  %r318 = load ptr, ptr %r71
  call void @bs_dec_rc(ptr %r318)
  %r319 = load ptr, ptr %r69
  call void @bs_dec_rc(ptr %r319)
  %r320 = load ptr, ptr %r67
  call void @bs_dec_rc(ptr %r320)
  %r321 = load ptr, ptr %r65
  call void @bs_dec_rc(ptr %r321)
  store i64 0, ptr %r61
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r322 = load i64, ptr %r61
  %r323 = load ptr, ptr %r48
  call void @bs_dec_rc(ptr %r323)
  %r324 = load ptr, ptr %r44
  call void @bs_dec_rc(ptr %r324)
  %r325 = load ptr, ptr %r40
  call void @bs_dec_rc(ptr %r325)
  br label %f_s_3
f_s_3:
  %r326 = add i64 %r23, 1
  store i64 %r326, ptr %r21
  br label %f_c_1
f_e_4:
  %r327 = load ptr, ptr %r14
  %r328 = getelementptr inbounds i8, ptr %r327, i64 12
  %r329 = load i32, ptr %r328
  %r330 = zext i32 %r329 to i64
  %r331 = icmp sgt i64 %r330, 0
  store i64 0, ptr %r332
  br i1 %r331, label %if_t_65, label %if_e_66
if_t_65:
  %r333 = load ptr, ptr %r14
  %r334 = getelementptr inbounds i8, ptr %r333, i64 12
  %r335 = load i32, ptr %r334
  %r336 = zext i32 %r335 to i64
  %r337 = getelementptr inbounds i8, ptr %r333, i64 24
  %r338 = load ptr, ptr %r337
  store i64 0, ptr %r339
  br label %f_c_68
f_c_68:
  %r341 = load i64, ptr %r339
  %r342 = icmp slt i64 %r341, %r336
  br i1 %r342, label %f_b_69, label %f_e_71
f_b_69:
  %r343 = getelementptr inbounds i64, ptr %r338, i64 %r341
  %r344 = load i64, ptr %r343
  %r345 = inttoptr i64 %r344 to ptr
  store ptr %r345, ptr %r340
  %r346 = load ptr, ptr %r340
  call void @bs_cli_print(ptr %r346)
  br label %f_s_70
f_s_70:
  %r347 = add i64 %r341, 1
  store i64 %r347, ptr %r339
  br label %f_c_68
f_e_71:
  %r348 = load ptr, ptr %r14
  call void @bs_dec_rc(ptr %r348)
  %r349 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r349)
  %r350 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r350)
  %r351 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r351)
  %r352 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r352)
  ret i64 1
if_e_66:
  br label %if_x_67
if_x_67:
  %r353 = load i64, ptr %r332
  %r355 = load ptr, ptr %r8
  %r356 = getelementptr inbounds i8, ptr %r355, i64 12
  %r357 = load i32, ptr %r356
  %r358 = zext i32 %r357 to i64
  %r359 = icmp eq i64 %r358, 0
  store i1 %r359, ptr %r354
  br i1 %r359, label %sc_rhs_72, label %sc_end_73
sc_rhs_72:
  %r360 = load ptr, ptr %r10
  %r361 = getelementptr inbounds i8, ptr %r360, i64 12
  %r362 = load i32, ptr %r361
  %r363 = zext i32 %r362 to i64
  %r364 = icmp eq i64 %r363, 0
  store i1 %r364, ptr %r354
  br label %sc_end_73
sc_end_73:
  %r365 = load i1, ptr %r354
  store i64 0, ptr %r366
  br i1 %r365, label %if_t_74, label %if_e_75
if_t_74:
  %r367 = load i1, ptr %r3
  store i64 0, ptr %r368
  br i1 %r367, label %if_t_77, label %if_e_78
if_t_77:
  call void @bs_cli_print(ptr @.str_180)
  store i64 0, ptr %r368
  br label %if_x_79
if_e_78:
  call void @bs_cli_print(ptr @.str_181)
  store i64 0, ptr %r368
  br label %if_x_79
if_x_79:
  %r369 = load i64, ptr %r368
  %r370 = load ptr, ptr %r14
  call void @bs_dec_rc(ptr %r370)
  %r371 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r371)
  %r372 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r372)
  %r373 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r373)
  %r374 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r374)
  ret i64 0
if_e_75:
  br label %if_x_76
if_x_76:
  %r375 = load i64, ptr %r366
  %r376 = load ptr, ptr %r8
  %r377 = load ptr, ptr %r10
  %r378 = load ptr, ptr %r12
  %r379 = load ptr, ptr %r2
  %r380 = load i1, ptr %r3
  %r381 = call ptr @bs_fn_core_test_gen_bs_generate_test_harness_ex(ptr %r376, ptr %r377, ptr %r378, ptr %r379, i1 %r380)
  store ptr %r381, ptr %r382
  %r383 = load ptr, ptr %r1
  %r384 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r383, ptr @.str_182)
  store ptr %r384, ptr %r385
  %r386 = load ptr, ptr %r1
  %r387 = load ptr, ptr %r385
  %r388 = load ptr, ptr %r382
  %r389 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r386, ptr %r387, ptr @.str_183, i1 false, i1 false, i1 false, ptr @.str_184, ptr %r388)
  store i64 %r389, ptr %r390
  %r391 = load i64, ptr %r390
  %r392 = icmp ne i64 %r391, 0
  store i64 0, ptr %r393
  br i1 %r392, label %if_t_80, label %if_e_81
if_t_80:
  %r394 = load i64, ptr %r390
  %r395 = load ptr, ptr %r385
  call void @bs_dec_rc(ptr %r395)
  %r396 = load ptr, ptr %r382
  call void @bs_dec_rc(ptr %r396)
  %r397 = load ptr, ptr %r14
  call void @bs_dec_rc(ptr %r397)
  %r398 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r398)
  %r399 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r399)
  %r400 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r400)
  %r401 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r401)
  ret i64 %r394
if_e_81:
  br label %if_x_82
if_x_82:
  %r402 = load i64, ptr %r393
  %r403 = load ptr, ptr %r385
  %r404 = call ptr @bs_list_alloc(i64 0)
  %r405 = call ptr @bs_proc_exec(ptr %r403, ptr %r404)
  store i64 0, ptr %r406
  %r407 = getelementptr inbounds i8, ptr %r405, i64 16
  %r408 = load i64, ptr %r407
  %r409 = icmp eq i64 %r408, 1
  br i1 %r409, label %m_arm_84, label %m_next_85
m_arm_84:
  %r410 = getelementptr inbounds i8, ptr %r405, i64 24
  %r411 = load i64, ptr %r410
  %r413 = inttoptr i64 %r411 to ptr
  store ptr %r413, ptr %r412
  store i64 0, ptr %r414
  br i1 true, label %if_t_86, label %if_e_87
if_t_86:
  %r415 = load ptr, ptr %r412
  %r416 = call ptr @bs_str_trim(ptr %r415)
  store ptr %r416, ptr %r417
  %r418 = load ptr, ptr %r417
  %r419 = call i8 @bs_str_eq(ptr %r418, ptr @.str_4)
  %r420 = icmp ne i8 %r419, 0
  %r421 = xor i1 %r420, true
  store i64 0, ptr %r422
  br i1 %r421, label %if_t_89, label %if_e_90
if_t_89:
  %r423 = load ptr, ptr %r417
  call void @bs_cli_print(ptr %r423)
  store i64 0, ptr %r422
  br label %if_x_91
if_e_90:
  br label %if_x_91
if_x_91:
  %r424 = load i64, ptr %r422
  %r425 = load ptr, ptr %r417
  call void @bs_dec_rc(ptr %r425)
  %r426 = load ptr, ptr %r385
  call void @bs_dec_rc(ptr %r426)
  %r427 = load ptr, ptr %r382
  call void @bs_dec_rc(ptr %r427)
  %r428 = load ptr, ptr %r14
  call void @bs_dec_rc(ptr %r428)
  %r429 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r429)
  %r430 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r430)
  %r431 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r431)
  %r432 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r432)
  ret i64 0
if_e_87:
  br label %if_x_88
if_x_88:
  %r433 = load i64, ptr %r414
  store i64 %r433, ptr %r406
  br label %m_end_83
m_next_85:
  %r434 = getelementptr inbounds i8, ptr %r405, i64 16
  %r435 = load i64, ptr %r434
  %r436 = icmp eq i64 %r435, 0
  br i1 %r436, label %m_arm_92, label %m_next_93
m_arm_92:
  %r437 = getelementptr inbounds i8, ptr %r405, i64 24
  %r438 = load i64, ptr %r437
  %r440 = inttoptr i64 %r438 to ptr
  store ptr %r440, ptr %r439
  store i64 0, ptr %r441
  br i1 true, label %if_t_94, label %if_e_95
if_t_94:
  %r442 = load ptr, ptr %r439
  call void @bs_cli_print(ptr %r442)
  %r443 = load ptr, ptr %r385
  call void @bs_dec_rc(ptr %r443)
  %r444 = load ptr, ptr %r382
  call void @bs_dec_rc(ptr %r444)
  %r445 = load ptr, ptr %r14
  call void @bs_dec_rc(ptr %r445)
  %r446 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r446)
  %r447 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r447)
  %r448 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r448)
  %r449 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r449)
  ret i64 1
if_e_95:
  br label %if_x_96
if_x_96:
  %r450 = load i64, ptr %r441
  store i64 %r450, ptr %r406
  br label %m_end_83
m_next_93:
  br label %m_end_83
m_end_83:
  %r451 = load i64, ptr %r406
  %r452 = load ptr, ptr %r385
  call void @bs_dec_rc(ptr %r452)
  %r453 = load ptr, ptr %r382
  call void @bs_dec_rc(ptr %r453)
  %r454 = load ptr, ptr %r14
  call void @bs_dec_rc(ptr %r454)
  %r455 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r455)
  %r456 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r456)
  %r457 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r457)
  %r458 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r458)
  ret i64 %r451
}

define internal i64 @bs_fn_boundaries_main_bs_cmd_init(ptr %arg_name) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca ptr
  %r12 = alloca ptr
  %r18 = alloca ptr
  %r23 = alloca ptr
  %r28 = alloca ptr
  store ptr %arg_name, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fs_mkdir(ptr %r2)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = call ptr @bs_str_concat(ptr %r5, ptr @.str_89)
  %r7 = call ptr @bs_fs_mkdir(ptr %r6)
  store ptr %r7, ptr %r8
  %r9 = load ptr, ptr %r1
  %r10 = call ptr @bs_str_concat(ptr %r9, ptr @.str_185)
  %r11 = call ptr @bs_fs_mkdir(ptr %r10)
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r1
  %r14 = call ptr @bs_str_concat(ptr %r13, ptr @.str_186)
  %r15 = load ptr, ptr %r1
  %r16 = call ptr @bs_fn_core_editor_bs_scaffold_toml(ptr %r15)
  %r17 = call ptr @bs_fs_write(ptr %r14, ptr %r16)
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r1
  %r20 = call ptr @bs_str_concat(ptr %r19, ptr @.str_187)
  %r21 = call ptr @bs_fn_core_editor_bs_scaffold_core_bs()
  %r22 = call ptr @bs_fs_write(ptr %r20, ptr %r21)
  store ptr %r22, ptr %r23
  %r24 = load ptr, ptr %r1
  %r25 = call ptr @bs_str_concat(ptr %r24, ptr @.str_188)
  %r26 = call ptr @bs_fn_core_editor_bs_scaffold_main_bs()
  %r27 = call ptr @bs_fs_write(ptr %r25, ptr %r26)
  store ptr %r27, ptr %r28
  %r29 = load ptr, ptr %r1
  %r30 = call ptr @bs_str_concat(ptr @.str_189, ptr %r29)
  %r31 = call ptr @bs_str_concat(ptr %r30, ptr @.str_50)
  call void @bs_cli_print(ptr %r31)
  %r32 = load ptr, ptr %r28
  call void @bs_dec_rc(ptr %r32)
  %r33 = load ptr, ptr %r23
  call void @bs_dec_rc(ptr %r33)
  %r34 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r34)
  %r35 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r35)
  %r36 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r36)
  %r37 = load ptr, ptr %r4
  call void @bs_dec_rc(ptr %r37)
  ret i64 0
}

define internal i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %arg_root, ptr %arg_raw, i1 %arg_strict, i1 %arg_do_run, i1 %arg_as_json) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r4 = alloca i1
  %r5 = alloca i1
  %r8 = alloca ptr
  %r9 = alloca i64
  %r12 = alloca ptr
  %r19 = alloca i64
  %r20 = alloca ptr
  %r31 = alloca i64
  %r37 = alloca ptr
  %r48 = alloca ptr
  %r52 = alloca ptr
  %r65 = alloca i64
  %r70 = alloca ptr
  %r76 = alloca i64
  %r84 = alloca ptr
  %r92 = alloca ptr
  %r96 = alloca ptr
  %r102 = alloca ptr
  %r107 = alloca ptr
  %r117 = alloca ptr
  %r121 = alloca ptr
  %r139 = alloca i64
  %r144 = alloca ptr
  %r150 = alloca i64
  %r165 = alloca ptr
  %r169 = alloca ptr
  %r172 = alloca ptr
  %r179 = alloca i64
  %r180 = alloca ptr
  %r189 = alloca ptr
  %r195 = alloca ptr
  %r200 = alloca ptr
  %r205 = alloca ptr
  %r211 = alloca i64
  %r215 = alloca ptr
  %r235 = alloca i64
  %r240 = alloca ptr
  %r246 = alloca i64
  %r254 = alloca ptr
  %r262 = alloca ptr
  %r266 = alloca ptr
  %r272 = alloca ptr
  %r277 = alloca ptr
  %r283 = alloca ptr
  %r306 = alloca ptr
  %r311 = alloca ptr
  %r314 = alloca ptr
  %r317 = alloca ptr
  %r321 = alloca ptr
  %r327 = alloca i64
  %r329 = alloca i64
  %r347 = alloca i64
  %r348 = alloca ptr
  %r368 = alloca i64
  %r371 = alloca i64
  %r381 = alloca i64
  %r389 = alloca ptr
  %r395 = alloca i64
  %r398 = alloca i64
  %r411 = alloca i64
  %r417 = alloca ptr
  %r419 = alloca i64
  %r421 = alloca i64
  %r424 = alloca ptr
  %r449 = alloca ptr
  %r451 = alloca i64
  %r466 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_raw, ptr %r2
  store i1 %arg_strict, ptr %r3
  store i1 %arg_do_run, ptr %r4
  store i1 %arg_as_json, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = call ptr @bs_fn_core_editor_bs_parse_apply_ops(ptr %r6)
  store ptr %r7, ptr %r8
  store i64 0, ptr %r9
  %r10 = load ptr, ptr %r1
  %r11 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r10)
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r8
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
  %r26 = load ptr, ptr %r20
  %r27 = getelementptr inbounds i8, ptr %r26, i64 16
  %r28 = load ptr, ptr %r27
  %r29 = call i8 @bs_str_eq(ptr %r28, ptr @.str_190)
  %r30 = icmp ne i8 %r29, 0
  store i64 0, ptr %r31
  br i1 %r30, label %if_t_5, label %if_e_6
if_t_5:
  %r32 = load ptr, ptr %r1
  %r33 = load ptr, ptr %r20
  %r34 = getelementptr inbounds i8, ptr %r33, i64 24
  %r35 = load ptr, ptr %r34
  %r36 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r32, ptr %r35)
  store ptr %r36, ptr %r37
  %r38 = load ptr, ptr %r20
  %r39 = getelementptr inbounds i8, ptr %r38, i64 24
  %r40 = load ptr, ptr %r39
  %r41 = load ptr, ptr %r20
  %r42 = getelementptr inbounds i8, ptr %r41, i64 40
  %r43 = load ptr, ptr %r42
  %r44 = call ptr @bs_str_trim(ptr %r43)
  %r45 = call ptr @bs_str_concat(ptr %r44, ptr @.str_35)
  %r46 = load ptr, ptr %r12
  %r47 = call ptr @bs_fn_core_editor_bs_auto_imports_for(ptr %r40, ptr %r45, ptr %r46)
  store ptr %r47, ptr %r48
  %r49 = load ptr, ptr %r37
  %r50 = load ptr, ptr %r48
  %r51 = call ptr @bs_fs_write(ptr %r49, ptr %r50)
  store ptr %r51, ptr %r52
  %r53 = load i64, ptr %r9
  %r54 = add i64 %r53, 1
  store i64 %r54, ptr %r9
  %r55 = load ptr, ptr %r1
  %r56 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r55)
  store ptr %r56, ptr %r12
  %r57 = load ptr, ptr %r52
  call void @bs_dec_rc(ptr %r57)
  %r58 = load ptr, ptr %r48
  call void @bs_dec_rc(ptr %r58)
  %r59 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r59)
  store i64 0, ptr %r31
  br label %if_x_7
if_e_6:
  %r60 = load ptr, ptr %r20
  %r61 = getelementptr inbounds i8, ptr %r60, i64 16
  %r62 = load ptr, ptr %r61
  %r63 = call i8 @bs_str_eq(ptr %r62, ptr @.str_191)
  %r64 = icmp ne i8 %r63, 0
  store i64 0, ptr %r65
  br i1 %r64, label %if_t_8, label %if_e_9
if_t_8:
  %r66 = load ptr, ptr %r20
  %r67 = getelementptr inbounds i8, ptr %r66, i64 24
  %r68 = load ptr, ptr %r67
  %r69 = call ptr @bs_str_split(ptr %r68, ptr @.str_173)
  store ptr %r69, ptr %r70
  %r71 = load ptr, ptr %r70
  %r72 = getelementptr inbounds i8, ptr %r71, i64 12
  %r73 = load i32, ptr %r72
  %r74 = zext i32 %r73 to i64
  %r75 = icmp sge i64 %r74, 2
  store i64 0, ptr %r76
  br i1 %r75, label %if_t_11, label %if_e_12
if_t_11:
  %r77 = load ptr, ptr %r70
  %r78 = getelementptr inbounds i8, ptr %r77, i64 24
  %r79 = load ptr, ptr %r78
  %r80 = getelementptr inbounds i64, ptr %r79, i64 0
  %r81 = load i64, ptr %r80
  %r82 = inttoptr i64 %r81 to ptr
  %r83 = call ptr @bs_str_trim(ptr %r82)
  store ptr %r83, ptr %r84
  %r85 = load ptr, ptr %r70
  %r86 = getelementptr inbounds i8, ptr %r85, i64 24
  %r87 = load ptr, ptr %r86
  %r88 = getelementptr inbounds i64, ptr %r87, i64 1
  %r89 = load i64, ptr %r88
  %r90 = inttoptr i64 %r89 to ptr
  %r91 = call ptr @bs_str_trim(ptr %r90)
  store ptr %r91, ptr %r92
  %r93 = load ptr, ptr %r1
  %r94 = load ptr, ptr %r84
  %r95 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r93, ptr %r94)
  store ptr %r95, ptr %r96
  %r97 = load ptr, ptr %r96
  %r98 = call ptr @bs_fs_read(ptr %r97)
  %r99 = getelementptr inbounds i8, ptr %r98, i64 16
  %r100 = load i64, ptr %r99
  %r101 = icmp eq i64 %r100, 0
  br i1 %r101, label %coal_fb_14, label %coal_ok_15
coal_fb_14:
  store ptr @.str_4, ptr %r102
  br label %coal_end_16
coal_ok_15:
  %r103 = getelementptr inbounds i8, ptr %r98, i64 24
  %r104 = load i64, ptr %r103
  %r105 = inttoptr i64 %r104 to ptr
  store ptr %r105, ptr %r102
  br label %coal_end_16
coal_end_16:
  %r106 = load ptr, ptr %r102
  store ptr %r106, ptr %r107
  call void @bs_inc_rc(ptr %r106)
  %r108 = load ptr, ptr %r84
  %r109 = load ptr, ptr %r107
  %r110 = load ptr, ptr %r92
  %r111 = load ptr, ptr %r20
  %r112 = getelementptr inbounds i8, ptr %r111, i64 40
  %r113 = load ptr, ptr %r112
  %r114 = call ptr @bs_fn_core_editor_bs_splice_put(ptr %r109, ptr %r110, ptr %r113)
  %r115 = load ptr, ptr %r12
  %r116 = call ptr @bs_fn_core_editor_bs_auto_imports_for(ptr %r108, ptr %r114, ptr %r115)
  store ptr %r116, ptr %r117
  %r118 = load ptr, ptr %r96
  %r119 = load ptr, ptr %r117
  %r120 = call ptr @bs_fs_write(ptr %r118, ptr %r119)
  store ptr %r120, ptr %r121
  %r122 = load i64, ptr %r9
  %r123 = add i64 %r122, 1
  store i64 %r123, ptr %r9
  %r124 = load ptr, ptr %r1
  %r125 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r124)
  store ptr %r125, ptr %r12
  %r126 = load ptr, ptr %r121
  call void @bs_dec_rc(ptr %r126)
  %r127 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r127)
  %r128 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r128)
  %r129 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r129)
  %r130 = load ptr, ptr %r92
  call void @bs_dec_rc(ptr %r130)
  %r131 = load ptr, ptr %r84
  call void @bs_dec_rc(ptr %r131)
  store i64 0, ptr %r76
  br label %if_x_13
if_e_12:
  br label %if_x_13
if_x_13:
  %r132 = load i64, ptr %r76
  %r133 = load ptr, ptr %r70
  call void @bs_dec_rc(ptr %r133)
  store i64 %r132, ptr %r65
  br label %if_x_10
if_e_9:
  %r134 = load ptr, ptr %r20
  %r135 = getelementptr inbounds i8, ptr %r134, i64 16
  %r136 = load ptr, ptr %r135
  %r137 = call i8 @bs_str_eq(ptr %r136, ptr @.str_192)
  %r138 = icmp ne i8 %r137, 0
  store i64 0, ptr %r139
  br i1 %r138, label %if_t_17, label %if_e_18
if_t_17:
  %r140 = load ptr, ptr %r20
  %r141 = getelementptr inbounds i8, ptr %r140, i64 24
  %r142 = load ptr, ptr %r141
  %r143 = call ptr @bs_str_split(ptr %r142, ptr @.str_173)
  store ptr %r143, ptr %r144
  %r145 = load ptr, ptr %r144
  %r146 = getelementptr inbounds i8, ptr %r145, i64 12
  %r147 = load i32, ptr %r146
  %r148 = zext i32 %r147 to i64
  %r149 = icmp sge i64 %r148, 2
  store i64 0, ptr %r150
  br i1 %r149, label %if_t_20, label %if_e_21
if_t_20:
  %r151 = load ptr, ptr %r144
  %r152 = getelementptr inbounds i8, ptr %r151, i64 24
  %r153 = load ptr, ptr %r152
  %r154 = getelementptr inbounds i64, ptr %r153, i64 1
  %r155 = load i64, ptr %r154
  %r156 = inttoptr i64 %r155 to ptr
  %r157 = call ptr @bs_str_trim(ptr %r156)
  %r158 = ptrtoint ptr %r157 to i64
  store i64 %r158, ptr %r150
  br label %if_x_22
if_e_21:
  %r159 = load ptr, ptr %r20
  %r160 = getelementptr inbounds i8, ptr %r159, i64 24
  %r161 = load ptr, ptr %r160
  call void @bs_inc_rc(ptr %r161)
  %r162 = ptrtoint ptr %r161 to i64
  store i64 %r162, ptr %r150
  br label %if_x_22
if_x_22:
  %r163 = load i64, ptr %r150
  %r164 = inttoptr i64 %r163 to ptr
  store ptr %r164, ptr %r165
  call void @bs_inc_rc(ptr %r164)
  %r166 = load ptr, ptr %r20
  %r167 = getelementptr inbounds i8, ptr %r166, i64 32
  %r168 = load ptr, ptr %r167
  store ptr %r168, ptr %r169
  call void @bs_inc_rc(ptr %r168)
  %r170 = load ptr, ptr %r1
  %r171 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r170, ptr @.str_4)
  store ptr %r171, ptr %r172
  %r173 = load ptr, ptr %r172
  %r174 = getelementptr inbounds i8, ptr %r173, i64 12
  %r175 = load i32, ptr %r174
  %r176 = zext i32 %r175 to i64
  %r177 = getelementptr inbounds i8, ptr %r173, i64 24
  %r178 = load ptr, ptr %r177
  store i64 0, ptr %r179
  br label %f_c_23
f_c_23:
  %r181 = load i64, ptr %r179
  %r182 = icmp slt i64 %r181, %r176
  br i1 %r182, label %f_b_24, label %f_e_26
f_b_24:
  %r183 = getelementptr inbounds i64, ptr %r178, i64 %r181
  %r184 = load i64, ptr %r183
  %r185 = inttoptr i64 %r184 to ptr
  store ptr %r185, ptr %r180
  %r186 = load ptr, ptr %r1
  %r187 = load ptr, ptr %r180
  %r188 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r186, ptr %r187)
  store ptr %r188, ptr %r189
  %r190 = load ptr, ptr %r189
  %r191 = call ptr @bs_fs_read(ptr %r190)
  %r192 = getelementptr inbounds i8, ptr %r191, i64 16
  %r193 = load i64, ptr %r192
  %r194 = icmp eq i64 %r193, 0
  br i1 %r194, label %coal_fb_27, label %coal_ok_28
coal_fb_27:
  store ptr @.str_4, ptr %r195
  br label %coal_end_29
coal_ok_28:
  %r196 = getelementptr inbounds i8, ptr %r191, i64 24
  %r197 = load i64, ptr %r196
  %r198 = inttoptr i64 %r197 to ptr
  store ptr %r198, ptr %r195
  br label %coal_end_29
coal_end_29:
  %r199 = load ptr, ptr %r195
  store ptr %r199, ptr %r200
  call void @bs_inc_rc(ptr %r199)
  %r201 = load ptr, ptr %r200
  %r202 = load ptr, ptr %r165
  %r203 = load ptr, ptr %r169
  %r204 = call ptr @bs_fn_core_editor_bs_rename_in_source(ptr %r201, ptr %r202, ptr %r203)
  store ptr %r204, ptr %r205
  %r206 = load ptr, ptr %r205
  %r207 = load ptr, ptr %r200
  %r208 = call i8 @bs_str_eq(ptr %r206, ptr %r207)
  %r209 = icmp ne i8 %r208, 0
  %r210 = xor i1 %r209, true
  store i64 0, ptr %r211
  br i1 %r210, label %if_t_30, label %if_e_31
if_t_30:
  %r212 = load ptr, ptr %r189
  %r213 = load ptr, ptr %r205
  %r214 = call ptr @bs_fs_write(ptr %r212, ptr %r213)
  store ptr %r214, ptr %r215
  %r216 = load ptr, ptr %r215
  call void @bs_dec_rc(ptr %r216)
  store i64 0, ptr %r211
  br label %if_x_32
if_e_31:
  br label %if_x_32
if_x_32:
  %r217 = load i64, ptr %r211
  %r218 = load ptr, ptr %r205
  call void @bs_dec_rc(ptr %r218)
  %r219 = load ptr, ptr %r200
  call void @bs_dec_rc(ptr %r219)
  %r220 = load ptr, ptr %r189
  call void @bs_dec_rc(ptr %r220)
  br label %f_s_25
f_s_25:
  %r221 = add i64 %r181, 1
  store i64 %r221, ptr %r179
  br label %f_c_23
f_e_26:
  %r222 = load i64, ptr %r9
  %r223 = add i64 %r222, 1
  store i64 %r223, ptr %r9
  %r224 = load ptr, ptr %r1
  %r225 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r224)
  store ptr %r225, ptr %r12
  %r226 = load ptr, ptr %r172
  call void @bs_dec_rc(ptr %r226)
  %r227 = load ptr, ptr %r169
  call void @bs_dec_rc(ptr %r227)
  %r228 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r228)
  %r229 = load ptr, ptr %r144
  call void @bs_dec_rc(ptr %r229)
  store i64 0, ptr %r139
  br label %if_x_19
if_e_18:
  %r230 = load ptr, ptr %r20
  %r231 = getelementptr inbounds i8, ptr %r230, i64 16
  %r232 = load ptr, ptr %r231
  %r233 = call i8 @bs_str_eq(ptr %r232, ptr @.str_193)
  %r234 = icmp ne i8 %r233, 0
  store i64 0, ptr %r235
  br i1 %r234, label %if_t_33, label %if_e_34
if_t_33:
  %r236 = load ptr, ptr %r20
  %r237 = getelementptr inbounds i8, ptr %r236, i64 24
  %r238 = load ptr, ptr %r237
  %r239 = call ptr @bs_str_split(ptr %r238, ptr @.str_173)
  store ptr %r239, ptr %r240
  %r241 = load ptr, ptr %r240
  %r242 = getelementptr inbounds i8, ptr %r241, i64 12
  %r243 = load i32, ptr %r242
  %r244 = zext i32 %r243 to i64
  %r245 = icmp sge i64 %r244, 2
  store i64 0, ptr %r246
  br i1 %r245, label %if_t_36, label %if_e_37
if_t_36:
  %r247 = load ptr, ptr %r240
  %r248 = getelementptr inbounds i8, ptr %r247, i64 24
  %r249 = load ptr, ptr %r248
  %r250 = getelementptr inbounds i64, ptr %r249, i64 0
  %r251 = load i64, ptr %r250
  %r252 = inttoptr i64 %r251 to ptr
  %r253 = call ptr @bs_str_trim(ptr %r252)
  store ptr %r253, ptr %r254
  %r255 = load ptr, ptr %r240
  %r256 = getelementptr inbounds i8, ptr %r255, i64 24
  %r257 = load ptr, ptr %r256
  %r258 = getelementptr inbounds i64, ptr %r257, i64 1
  %r259 = load i64, ptr %r258
  %r260 = inttoptr i64 %r259 to ptr
  %r261 = call ptr @bs_str_trim(ptr %r260)
  store ptr %r261, ptr %r262
  %r263 = load ptr, ptr %r1
  %r264 = load ptr, ptr %r254
  %r265 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r263, ptr %r264)
  store ptr %r265, ptr %r266
  %r267 = load ptr, ptr %r266
  %r268 = call ptr @bs_fs_read(ptr %r267)
  %r269 = getelementptr inbounds i8, ptr %r268, i64 16
  %r270 = load i64, ptr %r269
  %r271 = icmp eq i64 %r270, 0
  br i1 %r271, label %coal_fb_39, label %coal_ok_40
coal_fb_39:
  store ptr @.str_4, ptr %r272
  br label %coal_end_41
coal_ok_40:
  %r273 = getelementptr inbounds i8, ptr %r268, i64 24
  %r274 = load i64, ptr %r273
  %r275 = inttoptr i64 %r274 to ptr
  store ptr %r275, ptr %r272
  br label %coal_end_41
coal_end_41:
  %r276 = load ptr, ptr %r272
  store ptr %r276, ptr %r277
  call void @bs_inc_rc(ptr %r276)
  %r278 = load ptr, ptr %r266
  %r279 = load ptr, ptr %r277
  %r280 = load ptr, ptr %r262
  %r281 = call ptr @bs_fn_core_editor_bs_splice_rm(ptr %r279, ptr %r280)
  %r282 = call ptr @bs_fs_write(ptr %r278, ptr %r281)
  store ptr %r282, ptr %r283
  %r284 = load i64, ptr %r9
  %r285 = add i64 %r284, 1
  store i64 %r285, ptr %r9
  %r286 = load ptr, ptr %r1
  %r287 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r286)
  store ptr %r287, ptr %r12
  %r288 = load ptr, ptr %r283
  call void @bs_dec_rc(ptr %r288)
  %r289 = load ptr, ptr %r277
  call void @bs_dec_rc(ptr %r289)
  %r290 = load ptr, ptr %r266
  call void @bs_dec_rc(ptr %r290)
  %r291 = load ptr, ptr %r262
  call void @bs_dec_rc(ptr %r291)
  %r292 = load ptr, ptr %r254
  call void @bs_dec_rc(ptr %r292)
  store i64 0, ptr %r246
  br label %if_x_38
if_e_37:
  br label %if_x_38
if_x_38:
  %r293 = load i64, ptr %r246
  %r294 = load ptr, ptr %r240
  call void @bs_dec_rc(ptr %r294)
  store i64 %r293, ptr %r235
  br label %if_x_35
if_e_34:
  br label %if_x_35
if_x_35:
  %r295 = load i64, ptr %r235
  store i64 %r295, ptr %r139
  br label %if_x_19
if_x_19:
  %r296 = load i64, ptr %r139
  store i64 %r296, ptr %r65
  br label %if_x_10
if_x_10:
  %r297 = load i64, ptr %r65
  store i64 %r297, ptr %r31
  br label %if_x_7
if_x_7:
  %r298 = load i64, ptr %r31
  br label %f_s_3
f_s_3:
  %r299 = add i64 %r21, 1
  store i64 %r299, ptr %r19
  br label %f_c_1
f_e_4:
  %r300 = load ptr, ptr %r1
  %r301 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r300, ptr @.str_51)
  %r302 = call ptr @bs_fs_read(ptr %r301)
  %r303 = getelementptr inbounds i8, ptr %r302, i64 16
  %r304 = load i64, ptr %r303
  %r305 = icmp eq i64 %r304, 0
  br i1 %r305, label %coal_fb_42, label %coal_ok_43
coal_fb_42:
  store ptr @.str_4, ptr %r306
  br label %coal_end_44
coal_ok_43:
  %r307 = getelementptr inbounds i8, ptr %r302, i64 24
  %r308 = load i64, ptr %r307
  %r309 = inttoptr i64 %r308 to ptr
  store ptr %r309, ptr %r306
  br label %coal_end_44
coal_end_44:
  %r310 = load ptr, ptr %r306
  store ptr %r310, ptr %r311
  call void @bs_inc_rc(ptr %r310)
  %r312 = load ptr, ptr %r311
  %r313 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r312)
  store ptr %r313, ptr %r314
  %r315 = load ptr, ptr %r1
  %r316 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r315)
  store ptr %r316, ptr %r317
  %r318 = load ptr, ptr %r314
  %r319 = load ptr, ptr %r317
  %r320 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r318, ptr %r319)
  store ptr %r320, ptr %r321
  %r322 = load ptr, ptr %r321
  %r323 = getelementptr inbounds i8, ptr %r322, i64 12
  %r324 = load i32, ptr %r323
  %r325 = zext i32 %r324 to i64
  %r326 = icmp sgt i64 %r325, 0
  store i64 0, ptr %r327
  br i1 %r326, label %if_t_45, label %if_e_46
if_t_45:
  %r328 = load i1, ptr %r5
  store i64 0, ptr %r329
  br i1 %r328, label %if_t_48, label %if_e_49
if_t_48:
  %r330 = load i64, ptr %r9
  %r331 = call ptr @bs_int_to_str(i64 %r330)
  %r332 = call ptr @bs_str_concat(ptr @.str_194, ptr %r331)
  %r333 = call ptr @bs_str_concat(ptr %r332, ptr @.str_195)
  %r334 = load ptr, ptr %r321
  %r335 = getelementptr inbounds i8, ptr %r334, i64 12
  %r336 = load i32, ptr %r335
  %r337 = zext i32 %r336 to i64
  %r338 = call ptr @bs_int_to_str(i64 %r337)
  %r339 = call ptr @bs_str_concat(ptr %r333, ptr %r338)
  %r340 = call ptr @bs_str_concat(ptr %r339, ptr @.str_138)
  call void @bs_cli_print(ptr %r340)
  store i64 0, ptr %r329
  br label %if_x_50
if_e_49:
  %r341 = load ptr, ptr %r321
  %r342 = getelementptr inbounds i8, ptr %r341, i64 12
  %r343 = load i32, ptr %r342
  %r344 = zext i32 %r343 to i64
  %r345 = getelementptr inbounds i8, ptr %r341, i64 24
  %r346 = load ptr, ptr %r345
  store i64 0, ptr %r347
  br label %f_c_51
f_c_51:
  %r349 = load i64, ptr %r347
  %r350 = icmp slt i64 %r349, %r344
  br i1 %r350, label %f_b_52, label %f_e_54
f_b_52:
  %r351 = getelementptr inbounds i64, ptr %r346, i64 %r349
  %r352 = load i64, ptr %r351
  %r353 = inttoptr i64 %r352 to ptr
  store ptr %r353, ptr %r348
  %r354 = load ptr, ptr %r348
  %r355 = call ptr @bs_str_concat(ptr @.str_118, ptr %r354)
  call void @bs_cli_print(ptr %r355)
  br label %f_s_53
f_s_53:
  %r356 = add i64 %r349, 1
  store i64 %r356, ptr %r347
  br label %f_c_51
f_e_54:
  store i64 0, ptr %r329
  br label %if_x_50
if_x_50:
  %r357 = load i64, ptr %r329
  %r358 = load ptr, ptr %r321
  call void @bs_dec_rc(ptr %r358)
  %r359 = load ptr, ptr %r317
  call void @bs_dec_rc(ptr %r359)
  %r360 = load ptr, ptr %r314
  call void @bs_dec_rc(ptr %r360)
  %r361 = load ptr, ptr %r311
  call void @bs_dec_rc(ptr %r361)
  %r362 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r362)
  %r363 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r363)
  ret i64 1
if_e_46:
  br label %if_x_47
if_x_47:
  %r364 = load i64, ptr %r327
  %r365 = load ptr, ptr %r1
  %r366 = load i1, ptr %r5
  %r367 = call i64 @bs_fn_boundaries_main_bs_run_native_tests(ptr %r365, ptr @.str_4, i1 %r366)
  store i64 %r367, ptr %r368
  %r369 = load i64, ptr %r368
  %r370 = icmp ne i64 %r369, 0
  store i64 0, ptr %r371
  br i1 %r370, label %if_t_55, label %if_e_56
if_t_55:
  %r372 = load i64, ptr %r368
  %r373 = load ptr, ptr %r321
  call void @bs_dec_rc(ptr %r373)
  %r374 = load ptr, ptr %r317
  call void @bs_dec_rc(ptr %r374)
  %r375 = load ptr, ptr %r314
  call void @bs_dec_rc(ptr %r375)
  %r376 = load ptr, ptr %r311
  call void @bs_dec_rc(ptr %r376)
  %r377 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r377)
  %r378 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r378)
  ret i64 %r372
if_e_56:
  br label %if_x_57
if_x_57:
  %r379 = load i64, ptr %r371
  %r380 = load i1, ptr %r4
  store i64 0, ptr %r381
  br i1 %r380, label %if_t_58, label %if_e_59
if_t_58:
  %r382 = load ptr, ptr %r1
  %r383 = load ptr, ptr %r314
  %r384 = getelementptr inbounds i8, ptr %r383, i64 16
  %r385 = load ptr, ptr %r384
  %r386 = call ptr @bs_str_concat(ptr @.str_196, ptr %r385)
  %r387 = call ptr @bs_str_concat(ptr %r386, ptr @.str_197)
  %r388 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r382, ptr %r387)
  store ptr %r388, ptr %r389
  %r390 = load ptr, ptr %r1
  %r391 = load ptr, ptr %r314
  %r392 = load ptr, ptr %r317
  %r393 = load ptr, ptr %r389
  %r394 = call i64 @bs_fn_boundaries_main_bs_build_project_with_mods(ptr %r390, ptr %r391, ptr %r392, ptr %r393, ptr @.str_198, i1 false, i1 false, i1 false, ptr @.str_4, ptr @.str_4)
  store i64 %r394, ptr %r395
  %r396 = load i64, ptr %r395
  %r397 = icmp ne i64 %r396, 0
  store i64 0, ptr %r398
  br i1 %r397, label %if_t_61, label %if_e_62
if_t_61:
  %r399 = load i64, ptr %r395
  %r400 = load ptr, ptr %r389
  call void @bs_dec_rc(ptr %r400)
  %r401 = load ptr, ptr %r321
  call void @bs_dec_rc(ptr %r401)
  %r402 = load ptr, ptr %r317
  call void @bs_dec_rc(ptr %r402)
  %r403 = load ptr, ptr %r314
  call void @bs_dec_rc(ptr %r403)
  %r404 = load ptr, ptr %r311
  call void @bs_dec_rc(ptr %r404)
  %r405 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r405)
  %r406 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r406)
  ret i64 %r399
if_e_62:
  br label %if_x_63
if_x_63:
  %r407 = load i64, ptr %r398
  %r408 = load ptr, ptr %r389
  %r409 = call ptr @bs_list_alloc(i64 0)
  %r410 = call ptr @bs_proc_exec(ptr %r408, ptr %r409)
  store i64 0, ptr %r411
  %r412 = getelementptr inbounds i8, ptr %r410, i64 16
  %r413 = load i64, ptr %r412
  %r414 = icmp eq i64 %r413, 1
  br i1 %r414, label %m_arm_65, label %m_next_66
m_arm_65:
  %r415 = getelementptr inbounds i8, ptr %r410, i64 24
  %r416 = load i64, ptr %r415
  %r418 = inttoptr i64 %r416 to ptr
  store ptr %r418, ptr %r417
  store i64 0, ptr %r419
  br i1 true, label %if_t_67, label %if_e_68
if_t_67:
  %r420 = load i1, ptr %r5
  store i64 0, ptr %r421
  br i1 %r420, label %if_t_70, label %if_e_71
if_t_70:
  %r422 = load ptr, ptr %r417
  %r423 = call ptr @bs_json_escape(ptr %r422)
  store ptr %r423, ptr %r424
  %r425 = load i64, ptr %r9
  %r426 = call ptr @bs_int_to_str(i64 %r425)
  %r427 = call ptr @bs_str_concat(ptr @.str_199, ptr %r426)
  %r428 = call ptr @bs_str_concat(ptr %r427, ptr @.str_200)
  %r429 = load ptr, ptr %r424
  %r430 = call ptr @bs_str_concat(ptr %r428, ptr %r429)
  %r431 = call ptr @bs_str_concat(ptr %r430, ptr @.str_201)
  call void @bs_cli_print(ptr %r431)
  %r432 = load ptr, ptr %r424
  call void @bs_dec_rc(ptr %r432)
  store i64 0, ptr %r421
  br label %if_x_72
if_e_71:
  %r433 = load ptr, ptr %r417
  %r434 = call ptr @bs_str_trim(ptr %r433)
  call void @bs_cli_print(ptr %r434)
  store i64 0, ptr %r421
  br label %if_x_72
if_x_72:
  %r435 = load i64, ptr %r421
  %r436 = load ptr, ptr %r389
  call void @bs_dec_rc(ptr %r436)
  %r437 = load ptr, ptr %r321
  call void @bs_dec_rc(ptr %r437)
  %r438 = load ptr, ptr %r317
  call void @bs_dec_rc(ptr %r438)
  %r439 = load ptr, ptr %r314
  call void @bs_dec_rc(ptr %r439)
  %r440 = load ptr, ptr %r311
  call void @bs_dec_rc(ptr %r440)
  %r441 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r441)
  %r442 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r442)
  ret i64 0
if_e_68:
  br label %if_x_69
if_x_69:
  %r443 = load i64, ptr %r419
  store i64 %r443, ptr %r411
  br label %m_end_64
m_next_66:
  %r444 = getelementptr inbounds i8, ptr %r410, i64 16
  %r445 = load i64, ptr %r444
  %r446 = icmp eq i64 %r445, 0
  br i1 %r446, label %m_arm_73, label %m_next_74
m_arm_73:
  %r447 = getelementptr inbounds i8, ptr %r410, i64 24
  %r448 = load i64, ptr %r447
  %r450 = inttoptr i64 %r448 to ptr
  store ptr %r450, ptr %r449
  store i64 0, ptr %r451
  br i1 true, label %if_t_75, label %if_e_76
if_t_75:
  %r452 = load ptr, ptr %r449
  %r453 = call ptr @bs_str_concat(ptr @.str_202, ptr %r452)
  call void @bs_cli_print(ptr %r453)
  %r454 = load ptr, ptr %r389
  call void @bs_dec_rc(ptr %r454)
  %r455 = load ptr, ptr %r321
  call void @bs_dec_rc(ptr %r455)
  %r456 = load ptr, ptr %r317
  call void @bs_dec_rc(ptr %r456)
  %r457 = load ptr, ptr %r314
  call void @bs_dec_rc(ptr %r457)
  %r458 = load ptr, ptr %r311
  call void @bs_dec_rc(ptr %r458)
  %r459 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r459)
  %r460 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r460)
  ret i64 1
if_e_76:
  br label %if_x_77
if_x_77:
  %r461 = load i64, ptr %r451
  store i64 %r461, ptr %r411
  br label %m_end_64
m_next_74:
  br label %m_end_64
m_end_64:
  %r462 = load i64, ptr %r411
  %r463 = load ptr, ptr %r389
  call void @bs_dec_rc(ptr %r463)
  store i64 %r462, ptr %r381
  br label %if_x_60
if_e_59:
  br label %if_x_60
if_x_60:
  %r464 = load i64, ptr %r381
  %r465 = load i1, ptr %r5
  store i64 0, ptr %r466
  br i1 %r465, label %if_t_78, label %if_e_79
if_t_78:
  %r467 = load i64, ptr %r9
  %r468 = call ptr @bs_int_to_str(i64 %r467)
  %r469 = call ptr @bs_str_concat(ptr @.str_199, ptr %r468)
  %r470 = call ptr @bs_str_concat(ptr %r469, ptr @.str_138)
  call void @bs_cli_print(ptr %r470)
  store i64 0, ptr %r466
  br label %if_x_80
if_e_79:
  %r471 = load i64, ptr %r9
  %r472 = call ptr @bs_int_to_str(i64 %r471)
  %r473 = call ptr @bs_str_concat(ptr @.str_203, ptr %r472)
  %r474 = call ptr @bs_str_concat(ptr %r473, ptr @.str_204)
  call void @bs_cli_print(ptr %r474)
  store i64 0, ptr %r466
  br label %if_x_80
if_x_80:
  %r475 = load i64, ptr %r466
  %r476 = load ptr, ptr %r321
  call void @bs_dec_rc(ptr %r476)
  %r477 = load ptr, ptr %r317
  call void @bs_dec_rc(ptr %r477)
  %r478 = load ptr, ptr %r314
  call void @bs_dec_rc(ptr %r478)
  %r479 = load ptr, ptr %r311
  call void @bs_dec_rc(ptr %r479)
  %r480 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r480)
  %r481 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r481)
  ret i64 0
}

define internal i64 @bs_fn_boundaries_main_bs_print_help() {
entry:
  %r2 = alloca ptr
  %r1 = call ptr @bs_pkg_version()
  store ptr %r1, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = call ptr @bs_str_concat(ptr @.str_205, ptr %r3)
  %r5 = call ptr @bs_str_concat(ptr %r4, ptr @.str_206)
  call void @bs_cli_print(ptr %r5)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_207)
  call void @bs_cli_print(ptr @.str_208)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_209)
  call void @bs_cli_print(ptr @.str_210)
  call void @bs_cli_print(ptr @.str_211)
  call void @bs_cli_print(ptr @.str_212)
  call void @bs_cli_print(ptr @.str_213)
  call void @bs_cli_print(ptr @.str_214)
  call void @bs_cli_print(ptr @.str_215)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_216)
  call void @bs_cli_print(ptr @.str_217)
  call void @bs_cli_print(ptr @.str_218)
  call void @bs_cli_print(ptr @.str_219)
  call void @bs_cli_print(ptr @.str_220)
  call void @bs_cli_print(ptr @.str_221)
  call void @bs_cli_print(ptr @.str_222)
  call void @bs_cli_print(ptr @.str_223)
  call void @bs_cli_print(ptr @.str_224)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_225)
  call void @bs_cli_print(ptr @.str_226)
  call void @bs_cli_print(ptr @.str_227)
  call void @bs_cli_print(ptr @.str_228)
  call void @bs_cli_print(ptr @.str_229)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_230)
  call void @bs_cli_print(ptr @.str_231)
  call void @bs_cli_print(ptr @.str_232)
  call void @bs_cli_print(ptr @.str_233)
  call void @bs_cli_print(ptr @.str_234)
  %r6 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r6)
  ret i64 0
}

define internal i64 @bs_fn_boundaries_main_bs_cmd_deps(ptr %arg_root, i1 %arg_frozen, i1 %arg_do_update) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i1
  %r3 = alloca i1
  %r10 = alloca ptr
  %r15 = alloca ptr
  %r18 = alloca ptr
  %r27 = alloca i64
  %r36 = alloca ptr
  %r42 = alloca i64
  %r48 = alloca i64
  %r55 = alloca ptr
  %r60 = alloca ptr
  %r64 = alloca i64
  %r72 = alloca ptr
  %r73 = alloca i64
  %r80 = alloca i64
  %r81 = alloca ptr
  %r95 = alloca i64
  %r111 = alloca ptr
  %r116 = alloca ptr
  %r124 = alloca i64
  %r146 = alloca i64
  %r171 = alloca ptr
  %r178 = alloca i64
  %r179 = alloca ptr
  %r185 = alloca ptr
  %r191 = alloca i64
  %r207 = alloca i64
  %r213 = alloca ptr
  %r215 = alloca i64
  %r224 = alloca ptr
  %r226 = alloca i64
  %r234 = alloca i64
  %r260 = alloca ptr
  %r285 = alloca ptr
  store ptr %arg_root, ptr %r1
  store i1 %arg_frozen, ptr %r2
  store i1 %arg_do_update, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r4, ptr @.str_51)
  %r6 = call ptr @bs_fs_read(ptr %r5)
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  %r8 = load i64, ptr %r7
  %r9 = icmp eq i64 %r8, 0
  br i1 %r9, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r10
  br label %coal_end_3
coal_ok_2:
  %r11 = getelementptr inbounds i8, ptr %r6, i64 24
  %r12 = load i64, ptr %r11
  %r13 = inttoptr i64 %r12 to ptr
  store ptr %r13, ptr %r10
  br label %coal_end_3
coal_end_3:
  %r14 = load ptr, ptr %r10
  store ptr %r14, ptr %r15
  call void @bs_inc_rc(ptr %r14)
  %r16 = load ptr, ptr %r15
  %r17 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r16)
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r18
  %r20 = getelementptr inbounds i8, ptr %r19, i64 112
  %r21 = load ptr, ptr %r20
  %r22 = call ptr @bs_map_keys(ptr %r21)
  %r23 = getelementptr inbounds i8, ptr %r22, i64 12
  %r24 = load i32, ptr %r23
  %r25 = zext i32 %r24 to i64
  %r26 = icmp eq i64 %r25, 0
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_4, label %if_e_5
if_t_4:
  call void @bs_cli_print(ptr @.str_235)
  %r28 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r28)
  %r29 = load ptr, ptr %r15
  call void @bs_dec_rc(ptr %r29)
  ret i64 0
if_e_5:
  br label %if_x_6
if_x_6:
  %r30 = load i64, ptr %r27
  %r31 = load ptr, ptr %r1
  %r32 = load i1, ptr %r3
  %r33 = call ptr @bs_map_new()
  %r34 = call ptr @bs_list_alloc(i64 0)
  %r35 = call ptr @bs_fn_boundaries_main_bs_collect_deps_rec(ptr %r31, i1 %r32, ptr %r33, ptr %r34)
  store ptr %r35, ptr %r36
  %r37 = load ptr, ptr %r36
  %r38 = getelementptr inbounds i8, ptr %r37, i64 12
  %r39 = load i32, ptr %r38
  %r40 = zext i32 %r39 to i64
  %r41 = icmp eq i64 %r40, 0
  store i64 0, ptr %r42
  br i1 %r41, label %if_t_7, label %if_e_8
if_t_7:
  call void @bs_cli_print(ptr @.str_236)
  %r43 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r43)
  %r44 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r44)
  %r45 = load ptr, ptr %r15
  call void @bs_dec_rc(ptr %r45)
  ret i64 1
if_e_8:
  br label %if_x_9
if_x_9:
  %r46 = load i64, ptr %r42
  %r47 = load i1, ptr %r2
  store i64 0, ptr %r48
  br i1 %r47, label %if_t_10, label %if_e_11
if_t_10:
  %r49 = load ptr, ptr %r1
  %r50 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r49, ptr @.str_91)
  %r51 = call ptr @bs_fs_read(ptr %r50)
  %r52 = getelementptr inbounds i8, ptr %r51, i64 16
  %r53 = load i64, ptr %r52
  %r54 = icmp eq i64 %r53, 0
  br i1 %r54, label %coal_fb_13, label %coal_ok_14
coal_fb_13:
  store ptr @.str_4, ptr %r55
  br label %coal_end_15
coal_ok_14:
  %r56 = getelementptr inbounds i8, ptr %r51, i64 24
  %r57 = load i64, ptr %r56
  %r58 = inttoptr i64 %r57 to ptr
  store ptr %r58, ptr %r55
  br label %coal_end_15
coal_end_15:
  %r59 = load ptr, ptr %r55
  store ptr %r59, ptr %r60
  call void @bs_inc_rc(ptr %r59)
  %r61 = load ptr, ptr %r60
  %r62 = call i8 @bs_str_eq(ptr %r61, ptr @.str_4)
  %r63 = icmp ne i8 %r62, 0
  store i64 0, ptr %r64
  br i1 %r63, label %if_t_16, label %if_e_17
if_t_16:
  call void @bs_cli_print(ptr @.str_237)
  %r65 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r65)
  %r66 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r66)
  %r67 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r67)
  %r68 = load ptr, ptr %r15
  call void @bs_dec_rc(ptr %r68)
  ret i64 1
if_e_17:
  br label %if_x_18
if_x_18:
  %r69 = load i64, ptr %r64
  %r70 = load ptr, ptr %r60
  %r71 = call ptr @bs_fn_boundaries_main_bs_parse_lockfile(ptr %r70)
  store ptr %r71, ptr %r72
  store i64 0, ptr %r73
  %r74 = load ptr, ptr %r36
  %r75 = getelementptr inbounds i8, ptr %r74, i64 12
  %r76 = load i32, ptr %r75
  %r77 = zext i32 %r76 to i64
  %r78 = getelementptr inbounds i8, ptr %r74, i64 24
  %r79 = load ptr, ptr %r78
  store i64 0, ptr %r80
  br label %f_c_19
f_c_19:
  %r82 = load i64, ptr %r80
  %r83 = icmp slt i64 %r82, %r77
  br i1 %r83, label %f_b_20, label %f_e_22
f_b_20:
  %r84 = getelementptr inbounds i64, ptr %r79, i64 %r82
  %r85 = load i64, ptr %r84
  %r86 = inttoptr i64 %r85 to ptr
  store ptr %r86, ptr %r81
  %r87 = load ptr, ptr %r72
  %r88 = load ptr, ptr %r81
  %r89 = getelementptr inbounds i8, ptr %r88, i64 16
  %r90 = load ptr, ptr %r89
  %r91 = call i8 @bs_map_has(ptr %r87, ptr %r90)
  %r92 = icmp ne i8 %r91, 0
  %r94 = xor i1 %r92, true
  store i64 0, ptr %r95
  br i1 %r94, label %if_t_23, label %if_e_24
if_t_23:
  %r96 = load ptr, ptr %r81
  %r97 = getelementptr inbounds i8, ptr %r96, i64 16
  %r98 = load ptr, ptr %r97
  %r99 = call ptr @bs_str_concat(ptr @.str_238, ptr %r98)
  %r100 = call ptr @bs_str_concat(ptr %r99, ptr @.str_239)
  call void @bs_cli_print(ptr %r100)
  %r101 = load i64, ptr %r73
  %r102 = add i64 %r101, 1
  store i64 %r102, ptr %r73
  store i64 0, ptr %r95
  br label %if_x_25
if_e_24:
  %r103 = load ptr, ptr %r72
  %r104 = load ptr, ptr %r81
  %r105 = getelementptr inbounds i8, ptr %r104, i64 16
  %r106 = load ptr, ptr %r105
  %r107 = call ptr @bs_map_get(ptr %r103, ptr %r106)
  %r108 = getelementptr inbounds i8, ptr %r107, i64 16
  %r109 = load i64, ptr %r108
  %r110 = icmp eq i64 %r109, 0
  br i1 %r110, label %coal_fb_26, label %coal_ok_27
coal_fb_26:
  store ptr @.str_4, ptr %r111
  br label %coal_end_28
coal_ok_27:
  %r112 = getelementptr inbounds i8, ptr %r107, i64 24
  %r113 = load i64, ptr %r112
  %r114 = inttoptr i64 %r113 to ptr
  store ptr %r114, ptr %r111
  br label %coal_end_28
coal_end_28:
  %r115 = load ptr, ptr %r111
  store ptr %r115, ptr %r116
  call void @bs_inc_rc(ptr %r115)
  %r117 = load ptr, ptr %r116
  %r118 = load ptr, ptr %r81
  %r119 = getelementptr inbounds i8, ptr %r118, i64 40
  %r120 = load ptr, ptr %r119
  %r121 = call i8 @bs_str_eq(ptr %r117, ptr %r120)
  %r122 = icmp ne i8 %r121, 0
  %r123 = xor i1 %r122, true
  store i64 0, ptr %r124
  br i1 %r123, label %if_t_29, label %if_e_30
if_t_29:
  %r125 = load ptr, ptr %r81
  %r126 = getelementptr inbounds i8, ptr %r125, i64 16
  %r127 = load ptr, ptr %r126
  %r128 = call ptr @bs_str_concat(ptr @.str_238, ptr %r127)
  %r129 = call ptr @bs_str_concat(ptr %r128, ptr @.str_240)
  %r130 = load ptr, ptr %r116
  %r131 = call ptr @bs_str_concat(ptr %r129, ptr %r130)
  %r132 = call ptr @bs_str_concat(ptr %r131, ptr @.str_241)
  %r133 = load ptr, ptr %r81
  %r134 = getelementptr inbounds i8, ptr %r133, i64 40
  %r135 = load ptr, ptr %r134
  %r136 = call ptr @bs_str_concat(ptr %r132, ptr %r135)
  %r137 = call ptr @bs_str_concat(ptr %r136, ptr @.str_117)
  call void @bs_cli_print(ptr %r137)
  %r138 = load i64, ptr %r73
  %r139 = add i64 %r138, 1
  store i64 %r139, ptr %r73
  store i64 0, ptr %r124
  br label %if_x_31
if_e_30:
  br label %if_x_31
if_x_31:
  %r140 = load i64, ptr %r124
  %r141 = load ptr, ptr %r116
  call void @bs_dec_rc(ptr %r141)
  store i64 %r140, ptr %r95
  br label %if_x_25
if_x_25:
  %r142 = load i64, ptr %r95
  br label %f_s_21
f_s_21:
  %r143 = add i64 %r82, 1
  store i64 %r143, ptr %r80
  br label %f_c_19
f_e_22:
  %r144 = load i64, ptr %r73
  %r145 = icmp sgt i64 %r144, 0
  store i64 0, ptr %r146
  br i1 %r145, label %if_t_32, label %if_e_33
if_t_32:
  %r147 = load ptr, ptr %r72
  call void @bs_dec_rc(ptr %r147)
  %r148 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r148)
  %r149 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r149)
  %r150 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r150)
  %r151 = load ptr, ptr %r15
  call void @bs_dec_rc(ptr %r151)
  ret i64 1
if_e_33:
  br label %if_x_34
if_x_34:
  %r152 = load i64, ptr %r146
  %r153 = load ptr, ptr %r36
  %r154 = getelementptr inbounds i8, ptr %r153, i64 12
  %r155 = load i32, ptr %r154
  %r156 = zext i32 %r155 to i64
  %r157 = call ptr @bs_int_to_str(i64 %r156)
  %r158 = call ptr @bs_str_concat(ptr @.str_242, ptr %r157)
  %r159 = call ptr @bs_str_concat(ptr %r158, ptr @.str_243)
  call void @bs_cli_print(ptr %r159)
  %r160 = load ptr, ptr %r72
  call void @bs_dec_rc(ptr %r160)
  %r161 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r161)
  %r162 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r162)
  %r163 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r163)
  %r164 = load ptr, ptr %r15
  call void @bs_dec_rc(ptr %r164)
  ret i64 0
if_e_11:
  br label %if_x_12
if_x_12:
  %r165 = load i64, ptr %r48
  %r166 = call ptr @bs_list_alloc(i64 1)
  %r167 = getelementptr inbounds i8, ptr %r166, i64 24
  %r168 = load ptr, ptr %r167
  call void @bs_inc_rc(ptr @.str_244)
  %r169 = ptrtoint ptr @.str_244 to i64
  %r170 = getelementptr inbounds i64, ptr %r168, i64 0
  store i64 %r169, ptr %r170
  store ptr %r166, ptr %r171
  %r172 = load ptr, ptr %r36
  %r173 = getelementptr inbounds i8, ptr %r172, i64 12
  %r174 = load i32, ptr %r173
  %r175 = zext i32 %r174 to i64
  %r176 = getelementptr inbounds i8, ptr %r172, i64 24
  %r177 = load ptr, ptr %r176
  store i64 0, ptr %r178
  br label %f_c_35
f_c_35:
  %r180 = load i64, ptr %r178
  %r181 = icmp slt i64 %r180, %r175
  br i1 %r181, label %f_b_36, label %f_e_38
f_b_36:
  %r182 = getelementptr inbounds i64, ptr %r177, i64 %r180
  %r183 = load i64, ptr %r182
  %r184 = inttoptr i64 %r183 to ptr
  store ptr %r184, ptr %r179
  store ptr @.str_245, ptr %r185
  %r186 = load ptr, ptr %r179
  %r187 = getelementptr inbounds i8, ptr %r186, i64 24
  %r188 = load ptr, ptr %r187
  %r189 = call i8 @bs_str_starts_with(ptr %r188, ptr @.str_56)
  %r190 = icmp ne i8 %r189, 0
  store i64 0, ptr %r191
  br i1 %r190, label %if_t_39, label %if_e_40
if_t_39:
  %r192 = call ptr @bs_list_alloc(i64 4)
  %r193 = getelementptr inbounds i8, ptr %r192, i64 24
  %r194 = load ptr, ptr %r193
  call void @bs_inc_rc(ptr @.str_60)
  %r195 = ptrtoint ptr @.str_60 to i64
  %r196 = getelementptr inbounds i64, ptr %r194, i64 0
  store i64 %r195, ptr %r196
  %r197 = load ptr, ptr %r179
  %r198 = getelementptr inbounds i8, ptr %r197, i64 32
  %r199 = load ptr, ptr %r198
  call void @bs_inc_rc(ptr %r199)
  %r200 = ptrtoint ptr %r199 to i64
  %r201 = getelementptr inbounds i64, ptr %r194, i64 1
  store i64 %r200, ptr %r201
  call void @bs_inc_rc(ptr @.str_246)
  %r202 = ptrtoint ptr @.str_246 to i64
  %r203 = getelementptr inbounds i64, ptr %r194, i64 2
  store i64 %r202, ptr %r203
  call void @bs_inc_rc(ptr @.str_58)
  %r204 = ptrtoint ptr @.str_58 to i64
  %r205 = getelementptr inbounds i64, ptr %r194, i64 3
  store i64 %r204, ptr %r205
  %r206 = call ptr @bs_proc_exec(ptr @.str_59, ptr %r192)
  store i64 0, ptr %r207
  %r208 = getelementptr inbounds i8, ptr %r206, i64 16
  %r209 = load i64, ptr %r208
  %r210 = icmp eq i64 %r209, 1
  br i1 %r210, label %m_arm_43, label %m_next_44
m_arm_43:
  %r211 = getelementptr inbounds i8, ptr %r206, i64 24
  %r212 = load i64, ptr %r211
  %r214 = inttoptr i64 %r212 to ptr
  store ptr %r214, ptr %r213
  store i64 0, ptr %r215
  br i1 true, label %if_t_45, label %if_e_46
if_t_45:
  %r216 = load ptr, ptr %r213
  %r217 = call ptr @bs_str_trim(ptr %r216)
  store ptr %r217, ptr %r185
  store i64 0, ptr %r215
  br label %if_x_47
if_e_46:
  br label %if_x_47
if_x_47:
  %r218 = load i64, ptr %r215
  store i64 %r218, ptr %r207
  br label %m_end_42
m_next_44:
  %r219 = getelementptr inbounds i8, ptr %r206, i64 16
  %r220 = load i64, ptr %r219
  %r221 = icmp eq i64 %r220, 0
  br i1 %r221, label %m_arm_48, label %m_next_49
m_arm_48:
  %r222 = getelementptr inbounds i8, ptr %r206, i64 24
  %r223 = load i64, ptr %r222
  %r225 = inttoptr i64 %r223 to ptr
  store ptr %r225, ptr %r224
  store i64 0, ptr %r226
  br i1 true, label %if_t_50, label %if_e_51
if_t_50:
  store i64 0, ptr %r226
  br label %if_x_52
if_e_51:
  br label %if_x_52
if_x_52:
  %r227 = load i64, ptr %r226
  store i64 %r227, ptr %r207
  br label %m_end_42
m_next_49:
  br label %m_end_42
m_end_42:
  %r228 = load i64, ptr %r207
  store i64 %r228, ptr %r191
  br label %if_x_41
if_e_40:
  %r229 = load ptr, ptr %r179
  %r230 = getelementptr inbounds i8, ptr %r229, i64 24
  %r231 = load ptr, ptr %r230
  %r232 = call i8 @bs_str_starts_with(ptr %r231, ptr @.str_40)
  %r233 = icmp ne i8 %r232, 0
  store i64 0, ptr %r234
  br i1 %r233, label %if_t_53, label %if_e_54
if_t_53:
  store ptr @.str_247, ptr %r185
  store i64 0, ptr %r234
  br label %if_x_55
if_e_54:
  br label %if_x_55
if_x_55:
  %r235 = load i64, ptr %r234
  store i64 %r235, ptr %r191
  br label %if_x_41
if_x_41:
  %r236 = load i64, ptr %r191
  %r237 = load ptr, ptr %r171
  %r238 = load ptr, ptr %r179
  %r239 = getelementptr inbounds i8, ptr %r238, i64 16
  %r240 = load ptr, ptr %r239
  %r241 = call ptr @bs_str_concat(ptr %r240, ptr @.str_248)
  %r242 = load ptr, ptr %r179
  %r243 = getelementptr inbounds i8, ptr %r242, i64 24
  %r244 = load ptr, ptr %r243
  %r245 = call ptr @bs_str_concat(ptr %r241, ptr %r244)
  %r246 = call ptr @bs_str_concat(ptr %r245, ptr @.str_249)
  %r247 = load ptr, ptr %r185
  %r248 = call ptr @bs_str_concat(ptr %r246, ptr %r247)
  %r249 = call ptr @bs_str_concat(ptr %r248, ptr @.str_250)
  %r250 = load ptr, ptr %r179
  %r251 = getelementptr inbounds i8, ptr %r250, i64 40
  %r252 = load ptr, ptr %r251
  %r253 = call ptr @bs_str_concat(ptr %r249, ptr %r252)
  call void @bs_inc_rc(ptr %r253)
  %r254 = ptrtoint ptr %r253 to i64
  %r255 = call ptr @bs_list_push(ptr %r237, i64 %r254)
  store ptr %r255, ptr %r171
  %r256 = load ptr, ptr %r179
  %r257 = getelementptr inbounds i8, ptr %r256, i64 40
  %r258 = load ptr, ptr %r257
  %r259 = call ptr @bs_str_slice(ptr %r258, i64 0, i64 12)
  store ptr %r259, ptr %r260
  %r261 = load ptr, ptr %r179
  %r262 = getelementptr inbounds i8, ptr %r261, i64 16
  %r263 = load ptr, ptr %r262
  %r264 = call ptr @bs_str_concat(ptr @.str_251, ptr %r263)
  %r265 = call ptr @bs_str_concat(ptr %r264, ptr @.str_252)
  %r266 = load ptr, ptr %r179
  %r267 = getelementptr inbounds i8, ptr %r266, i64 32
  %r268 = load ptr, ptr %r267
  %r269 = call ptr @bs_str_concat(ptr %r265, ptr %r268)
  %r270 = call ptr @bs_str_concat(ptr %r269, ptr @.str_169)
  %r271 = load ptr, ptr %r185
  %r272 = call ptr @bs_str_concat(ptr %r270, ptr %r271)
  %r273 = call ptr @bs_str_concat(ptr %r272, ptr @.str_253)
  %r274 = load ptr, ptr %r260
  %r275 = call ptr @bs_str_concat(ptr %r273, ptr %r274)
  %r276 = call ptr @bs_str_concat(ptr %r275, ptr @.str_254)
  call void @bs_cli_print(ptr %r276)
  %r277 = load ptr, ptr %r260
  call void @bs_dec_rc(ptr %r277)
  br label %f_s_37
f_s_37:
  %r278 = add i64 %r180, 1
  store i64 %r278, ptr %r178
  br label %f_c_35
f_e_38:
  %r279 = load ptr, ptr %r1
  %r280 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r279, ptr @.str_91)
  %r281 = load ptr, ptr %r171
  %r282 = call ptr @bs_list_join(ptr %r281, ptr @.str_35)
  %r283 = call ptr @bs_str_concat(ptr %r282, ptr @.str_35)
  %r284 = call ptr @bs_fs_write(ptr %r280, ptr %r283)
  store ptr %r284, ptr %r285
  %r286 = load ptr, ptr %r36
  %r287 = getelementptr inbounds i8, ptr %r286, i64 12
  %r288 = load i32, ptr %r287
  %r289 = zext i32 %r288 to i64
  %r290 = call ptr @bs_int_to_str(i64 %r289)
  %r291 = call ptr @bs_str_concat(ptr @.str_255, ptr %r290)
  %r292 = call ptr @bs_str_concat(ptr %r291, ptr @.str_256)
  call void @bs_cli_print(ptr %r292)
  %r293 = load ptr, ptr %r285
  call void @bs_dec_rc(ptr %r293)
  %r294 = load ptr, ptr %r171
  call void @bs_dec_rc(ptr %r294)
  %r295 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r295)
  %r296 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r296)
  %r297 = load ptr, ptr %r15
  call void @bs_dec_rc(ptr %r297)
  ret i64 0
}

define internal i64 @bs_fn_boundaries_main_bs_cmd_upgrade() {
entry:
  %r2 = alloca i64
  %r8 = alloca ptr
  %r21 = alloca i1
  %r23 = alloca ptr
  %r28 = alloca i64
  %r55 = alloca ptr
  %r57 = alloca i64
  %r63 = alloca ptr
  %r65 = alloca i64
  %r70 = alloca i64
  %r79 = alloca ptr
  %r81 = alloca i64
  %r1 = call ptr @bs_env_get(ptr @.str_21)
  store i64 0, ptr %r2
  %r3 = getelementptr inbounds i8, ptr %r1, i64 16
  %r4 = load i64, ptr %r3
  %r5 = icmp eq i64 %r4, 1
  br i1 %r5, label %m_arm_2, label %m_next_3
m_arm_2:
  %r6 = getelementptr inbounds i8, ptr %r1, i64 24
  %r7 = load i64, ptr %r6
  %r9 = inttoptr i64 %r7 to ptr
  store ptr %r9, ptr %r8
  %r10 = load ptr, ptr %r8
  %r11 = call i8 @bs_str_eq(ptr %r10, ptr @.str_4)
  %r12 = icmp ne i8 %r11, 0
  %r13 = xor i1 %r12, true
  %r14 = zext i1 %r13 to i64
  store i64 %r14, ptr %r2
  br label %m_end_1
m_next_3:
  %r15 = getelementptr inbounds i8, ptr %r1, i64 16
  %r16 = load i64, ptr %r15
  %r17 = icmp eq i64 %r16, 0
  br i1 %r17, label %m_arm_4, label %m_next_5
m_arm_4:
  %r18 = zext i1 false to i64
  store i64 %r18, ptr %r2
  br label %m_end_1
m_next_5:
  br label %m_end_1
m_end_1:
  %r19 = load i64, ptr %r2
  %r20 = icmp ne i64 %r19, 0
  store i1 %r20, ptr %r21
  %r22 = call ptr @bs_pkg_version()
  store ptr %r22, ptr %r23
  %r24 = load ptr, ptr %r23
  %r25 = call ptr @bs_str_concat(ptr @.str_257, ptr %r24)
  %r26 = call ptr @bs_str_concat(ptr %r25, ptr @.str_258)
  call void @bs_cli_print(ptr %r26)
  %r27 = load i1, ptr %r21
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_6, label %if_e_7
if_t_6:
  %r29 = call ptr @bs_list_alloc(i64 5)
  %r30 = getelementptr inbounds i8, ptr %r29, i64 24
  %r31 = load ptr, ptr %r30
  call void @bs_inc_rc(ptr @.str_260)
  %r32 = ptrtoint ptr @.str_260 to i64
  %r33 = getelementptr inbounds i64, ptr %r31, i64 0
  store i64 %r32, ptr %r33
  call void @bs_inc_rc(ptr @.str_261)
  %r34 = ptrtoint ptr @.str_261 to i64
  %r35 = getelementptr inbounds i64, ptr %r31, i64 1
  store i64 %r34, ptr %r35
  call void @bs_inc_rc(ptr @.str_262)
  %r36 = ptrtoint ptr @.str_262 to i64
  %r37 = getelementptr inbounds i64, ptr %r31, i64 2
  store i64 %r36, ptr %r37
  call void @bs_inc_rc(ptr @.str_263)
  %r38 = ptrtoint ptr @.str_263 to i64
  %r39 = getelementptr inbounds i64, ptr %r31, i64 3
  store i64 %r38, ptr %r39
  call void @bs_inc_rc(ptr @.str_264)
  %r40 = ptrtoint ptr @.str_264 to i64
  %r41 = getelementptr inbounds i64, ptr %r31, i64 4
  store i64 %r40, ptr %r41
  %r42 = call ptr @bs_proc_exec(ptr @.str_259, ptr %r29)
  %r43 = ptrtoint ptr %r42 to i64
  store i64 %r43, ptr %r28
  br label %if_x_8
if_e_7:
  %r44 = call ptr @bs_list_alloc(i64 2)
  %r45 = getelementptr inbounds i8, ptr %r44, i64 24
  %r46 = load ptr, ptr %r45
  call void @bs_inc_rc(ptr @.str_95)
  %r47 = ptrtoint ptr @.str_95 to i64
  %r48 = getelementptr inbounds i64, ptr %r46, i64 0
  store i64 %r47, ptr %r48
  call void @bs_inc_rc(ptr @.str_266)
  %r49 = ptrtoint ptr @.str_266 to i64
  %r50 = getelementptr inbounds i64, ptr %r46, i64 1
  store i64 %r49, ptr %r50
  %r51 = call ptr @bs_proc_exec(ptr @.str_265, ptr %r44)
  %r52 = ptrtoint ptr %r51 to i64
  store i64 %r52, ptr %r28
  br label %if_x_8
if_x_8:
  %r53 = load i64, ptr %r28
  %r54 = inttoptr i64 %r53 to ptr
  store ptr %r54, ptr %r55
  call void @bs_inc_rc(ptr %r54)
  %r56 = load ptr, ptr %r55
  store i64 0, ptr %r57
  %r58 = getelementptr inbounds i8, ptr %r56, i64 16
  %r59 = load i64, ptr %r58
  %r60 = icmp eq i64 %r59, 1
  br i1 %r60, label %m_arm_10, label %m_next_11
m_arm_10:
  %r61 = getelementptr inbounds i8, ptr %r56, i64 24
  %r62 = load i64, ptr %r61
  %r64 = inttoptr i64 %r62 to ptr
  store ptr %r64, ptr %r63
  store i64 0, ptr %r65
  br i1 true, label %if_t_12, label %if_e_13
if_t_12:
  %r66 = load ptr, ptr %r63
  %r67 = call i8 @bs_str_eq(ptr %r66, ptr @.str_4)
  %r68 = icmp ne i8 %r67, 0
  %r69 = xor i1 %r68, true
  store i64 0, ptr %r70
  br i1 %r69, label %if_t_15, label %if_e_16
if_t_15:
  %r71 = load ptr, ptr %r63
  call void @bs_cli_print(ptr %r71)
  store i64 0, ptr %r70
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r72 = load i64, ptr %r70
  store i64 0, ptr %r65
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r73 = load i64, ptr %r65
  store i64 %r73, ptr %r57
  br label %m_end_9
m_next_11:
  %r74 = getelementptr inbounds i8, ptr %r56, i64 16
  %r75 = load i64, ptr %r74
  %r76 = icmp eq i64 %r75, 0
  br i1 %r76, label %m_arm_18, label %m_next_19
m_arm_18:
  %r77 = getelementptr inbounds i8, ptr %r56, i64 24
  %r78 = load i64, ptr %r77
  %r80 = inttoptr i64 %r78 to ptr
  store ptr %r80, ptr %r79
  store i64 0, ptr %r81
  br i1 true, label %if_t_20, label %if_e_21
if_t_20:
  %r82 = load ptr, ptr %r79
  %r83 = call ptr @bs_str_concat(ptr @.str_267, ptr %r82)
  call void @bs_cli_print(ptr %r83)
  store i64 1, ptr %r81
  br label %if_x_22
if_e_21:
  br label %if_x_22
if_x_22:
  %r84 = load i64, ptr %r81
  store i64 %r84, ptr %r57
  br label %m_end_9
m_next_19:
  br label %m_end_9
m_end_9:
  %r85 = load i64, ptr %r57
  %r86 = load ptr, ptr %r55
  call void @bs_dec_rc(ptr %r86)
  %r87 = load ptr, ptr %r23
  call void @bs_dec_rc(ptr %r87)
  ret i64 %r85
}

define i64 @bs_main() {
entry:
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca i1
  %r5 = alloca i1
  %r6 = alloca i1
  %r7 = alloca i1
  %r8 = alloca i1
  %r9 = alloca i1
  %r10 = alloca i1
  %r11 = alloca i1
  %r12 = alloca i1
  %r13 = alloca i1
  %r14 = alloca ptr
  %r15 = alloca ptr
  %r16 = alloca ptr
  %r18 = alloca ptr
  %r20 = alloca ptr
  %r21 = alloca i1
  %r22 = alloca i64
  %r36 = alloca ptr
  %r38 = alloca i64
  %r49 = alloca i64
  %r53 = alloca i1
  %r65 = alloca i64
  %r77 = alloca i1
  %r78 = alloca i1
  %r94 = alloca i64
  %r106 = alloca i1
  %r118 = alloca i64
  %r130 = alloca i1
  %r142 = alloca i64
  %r157 = alloca i64
  %r164 = alloca i64
  %r171 = alloca i64
  %r178 = alloca i64
  %r185 = alloca i64
  %r192 = alloca i64
  %r199 = alloca i64
  %r206 = alloca i64
  %r213 = alloca i64
  %r220 = alloca i64
  %r224 = alloca i1
  %r232 = alloca i64
  %r236 = alloca i1
  %r237 = alloca i1
  %r249 = alloca i64
  %r251 = alloca ptr
  %r261 = alloca i1
  %r269 = alloca i64
  %r288 = alloca i64
  %r299 = alloca ptr
  %r303 = alloca i64
  %r313 = alloca i64
  %r326 = alloca i64
  %r336 = alloca i64
  %r342 = alloca i64
  %r353 = alloca ptr
  %r365 = alloca i64
  %r372 = alloca ptr
  %r377 = alloca ptr
  %r380 = alloca ptr
  %r407 = alloca i64
  %r413 = alloca i64
  %r424 = alloca ptr
  %r432 = alloca ptr
  %r437 = alloca ptr
  %r440 = alloca ptr
  %r445 = alloca i64
  %r463 = alloca i64
  %r465 = alloca i64
  %r470 = alloca i64
  %r476 = alloca ptr
  %r486 = alloca ptr
  %r489 = alloca ptr
  %r490 = alloca i64
  %r497 = alloca i64
  %r498 = alloca ptr
  %r509 = alloca ptr
  %r515 = alloca i64
  %r520 = alloca ptr
  %r528 = alloca i64
  %r547 = alloca ptr
  %r550 = alloca ptr
  %r552 = alloca i64
  %r555 = alloca ptr
  %r572 = alloca i64
  %r575 = alloca ptr
  %r578 = alloca ptr
  %r585 = alloca ptr
  %r590 = alloca ptr
  %r593 = alloca ptr
  %r596 = alloca ptr
  %r600 = alloca ptr
  %r602 = alloca i64
  %r605 = alloca ptr
  %r623 = alloca i64
  %r630 = alloca i64
  %r631 = alloca ptr
  %r656 = alloca i64
  %r662 = alloca i64
  %r673 = alloca ptr
  %r676 = alloca ptr
  %r679 = alloca ptr
  %r684 = alloca ptr
  %r686 = alloca i64
  %r689 = alloca ptr
  %r708 = alloca i64
  %r714 = alloca i64
  %r725 = alloca ptr
  %r728 = alloca ptr
  %r732 = alloca ptr
  %r734 = alloca i64
  %r737 = alloca ptr
  %r755 = alloca i64
  %r761 = alloca i64
  %r772 = alloca ptr
  %r777 = alloca i64
  %r784 = alloca i64
  %r790 = alloca ptr
  %r803 = alloca ptr
  %r810 = alloca ptr
  %r826 = alloca i64
  %r832 = alloca i64
  %r843 = alloca ptr
  %r849 = alloca i64
  %r860 = alloca ptr
  %r867 = alloca ptr
  %r883 = alloca i64
  %r889 = alloca i64
  %r900 = alloca ptr
  %r903 = alloca ptr
  %r909 = alloca i64
  %r922 = alloca ptr
  %r925 = alloca ptr
  %r929 = alloca i64
  %r932 = alloca i64
  %r952 = alloca ptr
  %r970 = alloca i64
  %r975 = alloca i64
  %r981 = alloca ptr
  %r991 = alloca ptr
  %r1007 = alloca i64
  %r1010 = alloca ptr
  %r1011 = alloca i64
  %r1018 = alloca i64
  %r1019 = alloca ptr
  %r1028 = alloca ptr
  %r1034 = alloca ptr
  %r1039 = alloca ptr
  %r1042 = alloca ptr
  %r1048 = alloca i64
  %r1054 = alloca i64
  %r1058 = alloca ptr
  %r1066 = alloca i1
  %r1071 = alloca i64
  %r1094 = alloca i64
  %r1101 = alloca ptr
  %r1106 = alloca ptr
  %r1109 = alloca ptr
  %r1112 = alloca ptr
  %r1116 = alloca ptr
  %r1122 = alloca i64
  %r1124 = alloca i64
  %r1138 = alloca i64
  %r1139 = alloca ptr
  %r1162 = alloca i64
  %r1164 = alloca i64
  %r1186 = alloca i64
  %r1192 = alloca i64
  %r1203 = alloca ptr
  %r1206 = alloca ptr
  %r1212 = alloca ptr
  %r1219 = alloca ptr
  %r1225 = alloca i64
  %r1228 = alloca ptr
  %r1234 = alloca ptr
  %r1238 = alloca ptr
  %r1246 = alloca ptr
  %r1251 = alloca i64
  %r1256 = alloca i64
  %r1258 = alloca i64
  %r1262 = alloca ptr
  %r1292 = alloca i64
  %r1293 = alloca ptr
  %r1315 = alloca i64
  %r1322 = alloca ptr
  %r1327 = alloca ptr
  %r1330 = alloca ptr
  %r1336 = alloca i64
  %r1354 = alloca ptr
  %r1357 = alloca ptr
  %r1362 = alloca i64
  %r1368 = alloca i64
  %r1376 = alloca i64
  %r1377 = alloca ptr
  %r1389 = alloca ptr
  %r1394 = alloca ptr
  %r1405 = alloca ptr
  %r1409 = alloca ptr
  %r1413 = alloca ptr
  %r1418 = alloca i64
  %r1421 = alloca i64
  %r1424 = alloca i64
  %r1430 = alloca i64
  %r1465 = alloca i64
  %r1471 = alloca i64
  %r1482 = alloca ptr
  %r1488 = alloca i64
  %r1500 = alloca ptr
  %r1506 = alloca ptr
  %r1513 = alloca ptr
  %r1516 = alloca ptr
  %r1519 = alloca ptr
  %r1526 = alloca i64
  %r1527 = alloca ptr
  %r1539 = alloca ptr
  %r1544 = alloca ptr
  %r1550 = alloca ptr
  %r1558 = alloca i64
  %r1581 = alloca i64
  %r1587 = alloca i64
  %r1598 = alloca ptr
  %r1604 = alloca i64
  %r1617 = alloca ptr
  %r1623 = alloca i64
  %r1634 = alloca ptr
  %r1640 = alloca ptr
  %r1647 = alloca ptr
  %r1653 = alloca i64
  %r1670 = alloca ptr
  %r1674 = alloca ptr
  %r1679 = alloca i64
  %r1707 = alloca i64
  %r1713 = alloca i64
  %r1724 = alloca ptr
  %r1738 = alloca i64
  %r1745 = alloca ptr
  %r1750 = alloca ptr
  %r1753 = alloca ptr
  %r1755 = alloca i64
  %r1760 = alloca ptr
  %r1765 = alloca i64
  %r1773 = alloca i64
  %r1795 = alloca ptr
  %r1801 = alloca i64
  %r1812 = alloca ptr
  %r1833 = alloca i64
  %r1840 = alloca ptr
  %r1845 = alloca ptr
  %r1848 = alloca ptr
  %r1856 = alloca ptr
  %r1861 = alloca i64
  %r1864 = alloca i64
  %r1877 = alloca i64
  %r1883 = alloca ptr
  %r1885 = alloca i64
  %r1888 = alloca ptr
  %r1893 = alloca i64
  %r1910 = alloca ptr
  %r1912 = alloca i64
  %r1 = call ptr @bs_cli_args()
  store ptr %r1, ptr %r2
  store ptr @.str_5, ptr %r3
  store i1 false, ptr %r4
  store i1 false, ptr %r5
  store i1 false, ptr %r6
  store i1 false, ptr %r7
  store i1 false, ptr %r8
  store i1 false, ptr %r9
  store i1 false, ptr %r10
  store i1 false, ptr %r11
  store i1 false, ptr %r12
  store i1 false, ptr %r13
  store ptr @.str_4, ptr %r14
  store ptr @.str_4, ptr %r15
  store ptr @.str_4, ptr %r16
  %r17 = call ptr @bs_list_alloc(i64 0)
  store ptr %r17, ptr %r18
  %r19 = call ptr @bs_list_alloc(i64 0)
  store ptr %r19, ptr %r20
  store i1 false, ptr %r21
  store i64 0, ptr %r22
  br label %w_c_1
w_c_1:
  %r23 = load i64, ptr %r22
  %r24 = load ptr, ptr %r2
  %r25 = getelementptr inbounds i8, ptr %r24, i64 12
  %r26 = load i32, ptr %r25
  %r27 = zext i32 %r26 to i64
  %r28 = icmp slt i64 %r23, %r27
  br i1 %r28, label %w_b_2, label %w_e_3
w_b_2:
  %r29 = load ptr, ptr %r2
  %r30 = load i64, ptr %r22
  %r31 = getelementptr inbounds i8, ptr %r29, i64 24
  %r32 = load ptr, ptr %r31
  %r33 = getelementptr inbounds i64, ptr %r32, i64 %r30
  %r34 = load i64, ptr %r33
  %r35 = inttoptr i64 %r34 to ptr
  store ptr %r35, ptr %r36
  call void @bs_inc_rc(ptr %r35)
  %r37 = load i1, ptr %r21
  store i64 0, ptr %r38
  br i1 %r37, label %if_t_4, label %if_e_5
if_t_4:
  %r39 = load ptr, ptr %r20
  %r40 = load ptr, ptr %r36
  call void @bs_inc_rc(ptr %r40)
  %r41 = ptrtoint ptr %r40 to i64
  %r42 = call ptr @bs_list_push(ptr %r39, i64 %r41)
  store ptr %r42, ptr %r20
  %r43 = load i64, ptr %r22
  %r44 = add i64 %r43, 1
  store i64 %r44, ptr %r22
  br label %w_c_1
if_e_5:
  br label %if_x_6
if_x_6:
  %r45 = load i64, ptr %r38
  %r46 = load ptr, ptr %r36
  %r47 = call i8 @bs_str_eq(ptr %r46, ptr @.str_268)
  %r48 = icmp ne i8 %r47, 0
  store i64 0, ptr %r49
  br i1 %r48, label %if_t_7, label %if_e_8
if_t_7:
  store i1 true, ptr %r21
  %r50 = load i64, ptr %r22
  %r51 = add i64 %r50, 1
  store i64 %r51, ptr %r22
  br label %w_c_1
if_e_8:
  br label %if_x_9
if_x_9:
  %r52 = load i64, ptr %r49
  %r54 = load ptr, ptr %r36
  %r55 = call i8 @bs_str_eq(ptr %r54, ptr @.str_269)
  %r56 = icmp ne i8 %r55, 0
  store i1 %r56, ptr %r53
  br i1 %r56, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r57 = load i64, ptr %r22
  %r58 = add i64 %r57, 1
  %r59 = load ptr, ptr %r2
  %r60 = getelementptr inbounds i8, ptr %r59, i64 12
  %r61 = load i32, ptr %r60
  %r62 = zext i32 %r61 to i64
  %r63 = icmp slt i64 %r58, %r62
  store i1 %r63, ptr %r53
  br label %sc_end_11
sc_end_11:
  %r64 = load i1, ptr %r53
  store i64 0, ptr %r65
  br i1 %r64, label %if_t_12, label %if_e_13
if_t_12:
  %r66 = load ptr, ptr %r2
  %r67 = load i64, ptr %r22
  %r68 = add i64 %r67, 1
  %r69 = getelementptr inbounds i8, ptr %r66, i64 24
  %r70 = load ptr, ptr %r69
  %r71 = getelementptr inbounds i64, ptr %r70, i64 %r68
  %r72 = load i64, ptr %r71
  %r73 = inttoptr i64 %r72 to ptr
  call void @bs_inc_rc(ptr %r73)
  store ptr %r73, ptr %r3
  %r74 = load i64, ptr %r22
  %r75 = add i64 %r74, 2
  store i64 %r75, ptr %r22
  br label %w_c_1
if_e_13:
  br label %if_x_14
if_x_14:
  %r76 = load i64, ptr %r65
  %r79 = load ptr, ptr %r36
  %r80 = call i8 @bs_str_eq(ptr %r79, ptr @.str_47)
  %r81 = icmp ne i8 %r80, 0
  store i1 %r81, ptr %r78
  br i1 %r81, label %sc_end_16, label %sc_rhs_15
sc_rhs_15:
  %r82 = load ptr, ptr %r36
  %r83 = call i8 @bs_str_eq(ptr %r82, ptr @.str_270)
  %r84 = icmp ne i8 %r83, 0
  store i1 %r84, ptr %r78
  br label %sc_end_16
sc_end_16:
  %r85 = load i1, ptr %r78
  store i1 %r85, ptr %r77
  br i1 %r85, label %sc_rhs_17, label %sc_end_18
sc_rhs_17:
  %r86 = load i64, ptr %r22
  %r87 = add i64 %r86, 1
  %r88 = load ptr, ptr %r2
  %r89 = getelementptr inbounds i8, ptr %r88, i64 12
  %r90 = load i32, ptr %r89
  %r91 = zext i32 %r90 to i64
  %r92 = icmp slt i64 %r87, %r91
  store i1 %r92, ptr %r77
  br label %sc_end_18
sc_end_18:
  %r93 = load i1, ptr %r77
  store i64 0, ptr %r94
  br i1 %r93, label %if_t_19, label %if_e_20
if_t_19:
  %r95 = load ptr, ptr %r2
  %r96 = load i64, ptr %r22
  %r97 = add i64 %r96, 1
  %r98 = getelementptr inbounds i8, ptr %r95, i64 24
  %r99 = load ptr, ptr %r98
  %r100 = getelementptr inbounds i64, ptr %r99, i64 %r97
  %r101 = load i64, ptr %r100
  %r102 = inttoptr i64 %r101 to ptr
  call void @bs_inc_rc(ptr %r102)
  store ptr %r102, ptr %r14
  %r103 = load i64, ptr %r22
  %r104 = add i64 %r103, 2
  store i64 %r104, ptr %r22
  br label %w_c_1
if_e_20:
  br label %if_x_21
if_x_21:
  %r105 = load i64, ptr %r94
  %r107 = load ptr, ptr %r36
  %r108 = call i8 @bs_str_eq(ptr %r107, ptr @.str_271)
  %r109 = icmp ne i8 %r108, 0
  store i1 %r109, ptr %r106
  br i1 %r109, label %sc_rhs_22, label %sc_end_23
sc_rhs_22:
  %r110 = load i64, ptr %r22
  %r111 = add i64 %r110, 1
  %r112 = load ptr, ptr %r2
  %r113 = getelementptr inbounds i8, ptr %r112, i64 12
  %r114 = load i32, ptr %r113
  %r115 = zext i32 %r114 to i64
  %r116 = icmp slt i64 %r111, %r115
  store i1 %r116, ptr %r106
  br label %sc_end_23
sc_end_23:
  %r117 = load i1, ptr %r106
  store i64 0, ptr %r118
  br i1 %r117, label %if_t_24, label %if_e_25
if_t_24:
  %r119 = load ptr, ptr %r2
  %r120 = load i64, ptr %r22
  %r121 = add i64 %r120, 1
  %r122 = getelementptr inbounds i8, ptr %r119, i64 24
  %r123 = load ptr, ptr %r122
  %r124 = getelementptr inbounds i64, ptr %r123, i64 %r121
  %r125 = load i64, ptr %r124
  %r126 = inttoptr i64 %r125 to ptr
  call void @bs_inc_rc(ptr %r126)
  store ptr %r126, ptr %r15
  %r127 = load i64, ptr %r22
  %r128 = add i64 %r127, 2
  store i64 %r128, ptr %r22
  br label %w_c_1
if_e_25:
  br label %if_x_26
if_x_26:
  %r129 = load i64, ptr %r118
  %r131 = load ptr, ptr %r36
  %r132 = call i8 @bs_str_eq(ptr %r131, ptr @.str_272)
  %r133 = icmp ne i8 %r132, 0
  store i1 %r133, ptr %r130
  br i1 %r133, label %sc_rhs_27, label %sc_end_28
sc_rhs_27:
  %r134 = load i64, ptr %r22
  %r135 = add i64 %r134, 1
  %r136 = load ptr, ptr %r2
  %r137 = getelementptr inbounds i8, ptr %r136, i64 12
  %r138 = load i32, ptr %r137
  %r139 = zext i32 %r138 to i64
  %r140 = icmp slt i64 %r135, %r139
  store i1 %r140, ptr %r130
  br label %sc_end_28
sc_end_28:
  %r141 = load i1, ptr %r130
  store i64 0, ptr %r142
  br i1 %r141, label %if_t_29, label %if_e_30
if_t_29:
  %r143 = load ptr, ptr %r2
  %r144 = load i64, ptr %r22
  %r145 = add i64 %r144, 1
  %r146 = getelementptr inbounds i8, ptr %r143, i64 24
  %r147 = load ptr, ptr %r146
  %r148 = getelementptr inbounds i64, ptr %r147, i64 %r145
  %r149 = load i64, ptr %r148
  %r150 = inttoptr i64 %r149 to ptr
  call void @bs_inc_rc(ptr %r150)
  store ptr %r150, ptr %r16
  %r151 = load i64, ptr %r22
  %r152 = add i64 %r151, 2
  store i64 %r152, ptr %r22
  br label %w_c_1
if_e_30:
  br label %if_x_31
if_x_31:
  %r153 = load i64, ptr %r142
  %r154 = load ptr, ptr %r36
  %r155 = call i8 @bs_str_eq(ptr %r154, ptr @.str_273)
  %r156 = icmp ne i8 %r155, 0
  store i64 0, ptr %r157
  br i1 %r156, label %if_t_32, label %if_e_33
if_t_32:
  store i1 true, ptr %r4
  %r158 = load i64, ptr %r22
  %r159 = add i64 %r158, 1
  store i64 %r159, ptr %r22
  br label %w_c_1
if_e_33:
  br label %if_x_34
if_x_34:
  %r160 = load i64, ptr %r157
  %r161 = load ptr, ptr %r36
  %r162 = call i8 @bs_str_eq(ptr %r161, ptr @.str_274)
  %r163 = icmp ne i8 %r162, 0
  store i64 0, ptr %r164
  br i1 %r163, label %if_t_35, label %if_e_36
if_t_35:
  store i1 true, ptr %r5
  %r165 = load i64, ptr %r22
  %r166 = add i64 %r165, 1
  store i64 %r166, ptr %r22
  br label %w_c_1
if_e_36:
  br label %if_x_37
if_x_37:
  %r167 = load i64, ptr %r164
  %r168 = load ptr, ptr %r36
  %r169 = call i8 @bs_str_eq(ptr %r168, ptr @.str_275)
  %r170 = icmp ne i8 %r169, 0
  store i64 0, ptr %r171
  br i1 %r170, label %if_t_38, label %if_e_39
if_t_38:
  store i1 true, ptr %r6
  %r172 = load i64, ptr %r22
  %r173 = add i64 %r172, 1
  store i64 %r173, ptr %r22
  br label %w_c_1
if_e_39:
  br label %if_x_40
if_x_40:
  %r174 = load i64, ptr %r171
  %r175 = load ptr, ptr %r36
  %r176 = call i8 @bs_str_eq(ptr %r175, ptr @.str_276)
  %r177 = icmp ne i8 %r176, 0
  store i64 0, ptr %r178
  br i1 %r177, label %if_t_41, label %if_e_42
if_t_41:
  store i1 true, ptr %r7
  %r179 = load i64, ptr %r22
  %r180 = add i64 %r179, 1
  store i64 %r180, ptr %r22
  br label %w_c_1
if_e_42:
  br label %if_x_43
if_x_43:
  %r181 = load i64, ptr %r178
  %r182 = load ptr, ptr %r36
  %r183 = call i8 @bs_str_eq(ptr %r182, ptr @.str_277)
  %r184 = icmp ne i8 %r183, 0
  store i64 0, ptr %r185
  br i1 %r184, label %if_t_44, label %if_e_45
if_t_44:
  store i1 true, ptr %r8
  %r186 = load i64, ptr %r22
  %r187 = add i64 %r186, 1
  store i64 %r187, ptr %r22
  br label %w_c_1
if_e_45:
  br label %if_x_46
if_x_46:
  %r188 = load i64, ptr %r185
  %r189 = load ptr, ptr %r36
  %r190 = call i8 @bs_str_eq(ptr %r189, ptr @.str_278)
  %r191 = icmp ne i8 %r190, 0
  store i64 0, ptr %r192
  br i1 %r191, label %if_t_47, label %if_e_48
if_t_47:
  store i1 true, ptr %r9
  %r193 = load i64, ptr %r22
  %r194 = add i64 %r193, 1
  store i64 %r194, ptr %r22
  br label %w_c_1
if_e_48:
  br label %if_x_49
if_x_49:
  %r195 = load i64, ptr %r192
  %r196 = load ptr, ptr %r36
  %r197 = call i8 @bs_str_eq(ptr %r196, ptr @.str_279)
  %r198 = icmp ne i8 %r197, 0
  store i64 0, ptr %r199
  br i1 %r198, label %if_t_50, label %if_e_51
if_t_50:
  store i1 true, ptr %r10
  %r200 = load i64, ptr %r22
  %r201 = add i64 %r200, 1
  store i64 %r201, ptr %r22
  br label %w_c_1
if_e_51:
  br label %if_x_52
if_x_52:
  %r202 = load i64, ptr %r199
  %r203 = load ptr, ptr %r36
  %r204 = call i8 @bs_str_eq(ptr %r203, ptr @.str_280)
  %r205 = icmp ne i8 %r204, 0
  store i64 0, ptr %r206
  br i1 %r205, label %if_t_53, label %if_e_54
if_t_53:
  store i1 true, ptr %r11
  %r207 = load i64, ptr %r22
  %r208 = add i64 %r207, 1
  store i64 %r208, ptr %r22
  br label %w_c_1
if_e_54:
  br label %if_x_55
if_x_55:
  %r209 = load i64, ptr %r206
  %r210 = load ptr, ptr %r36
  %r211 = call i8 @bs_str_eq(ptr %r210, ptr @.str_281)
  %r212 = icmp ne i8 %r211, 0
  store i64 0, ptr %r213
  br i1 %r212, label %if_t_56, label %if_e_57
if_t_56:
  store i1 true, ptr %r12
  %r214 = load i64, ptr %r22
  %r215 = add i64 %r214, 1
  store i64 %r215, ptr %r22
  br label %w_c_1
if_e_57:
  br label %if_x_58
if_x_58:
  %r216 = load i64, ptr %r213
  %r217 = load ptr, ptr %r36
  %r218 = call i8 @bs_str_eq(ptr %r217, ptr @.str_282)
  %r219 = icmp ne i8 %r218, 0
  store i64 0, ptr %r220
  br i1 %r219, label %if_t_59, label %if_e_60
if_t_59:
  store i1 true, ptr %r13
  %r221 = load i64, ptr %r22
  %r222 = add i64 %r221, 1
  store i64 %r222, ptr %r22
  br label %w_c_1
if_e_60:
  br label %if_x_61
if_x_61:
  %r223 = load i64, ptr %r220
  %r225 = load ptr, ptr %r36
  %r226 = call i8 @bs_str_eq(ptr %r225, ptr @.str_283)
  %r227 = icmp ne i8 %r226, 0
  store i1 %r227, ptr %r224
  br i1 %r227, label %sc_end_63, label %sc_rhs_62
sc_rhs_62:
  %r228 = load ptr, ptr %r36
  %r229 = call i8 @bs_str_eq(ptr %r228, ptr @.str_284)
  %r230 = icmp ne i8 %r229, 0
  store i1 %r230, ptr %r224
  br label %sc_end_63
sc_end_63:
  %r231 = load i1, ptr %r224
  store i64 0, ptr %r232
  br i1 %r231, label %if_t_64, label %if_e_65
if_t_64:
  %r233 = load i64, ptr %r22
  %r234 = add i64 %r233, 1
  store i64 %r234, ptr %r22
  br label %w_c_1
if_e_65:
  br label %if_x_66
if_x_66:
  %r235 = load i64, ptr %r232
  %r238 = load ptr, ptr %r36
  %r239 = call i8 @bs_str_eq(ptr %r238, ptr @.str_285)
  %r240 = icmp ne i8 %r239, 0
  store i1 %r240, ptr %r237
  br i1 %r240, label %sc_end_68, label %sc_rhs_67
sc_rhs_67:
  %r241 = load ptr, ptr %r36
  %r242 = call i8 @bs_str_eq(ptr %r241, ptr @.str_286)
  %r243 = icmp ne i8 %r242, 0
  store i1 %r243, ptr %r237
  br label %sc_end_68
sc_end_68:
  %r244 = load i1, ptr %r237
  store i1 %r244, ptr %r236
  br i1 %r244, label %sc_end_70, label %sc_rhs_69
sc_rhs_69:
  %r245 = load ptr, ptr %r36
  %r246 = call i8 @bs_str_eq(ptr %r245, ptr @.str_287)
  %r247 = icmp ne i8 %r246, 0
  store i1 %r247, ptr %r236
  br label %sc_end_70
sc_end_70:
  %r248 = load i1, ptr %r236
  store i64 0, ptr %r249
  br i1 %r248, label %if_t_71, label %if_e_72
if_t_71:
  %r250 = call ptr @bs_pkg_version()
  store ptr %r250, ptr %r251
  %r252 = load ptr, ptr %r251
  %r253 = call ptr @bs_str_concat(ptr @.str_205, ptr %r252)
  %r254 = call ptr @bs_str_concat(ptr %r253, ptr @.str_288)
  call void @bs_cli_print(ptr %r254)
  %r255 = load ptr, ptr %r251
  call void @bs_dec_rc(ptr %r255)
  %r256 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r256)
  %r257 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r257)
  %r258 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r258)
  %r259 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r259)
  ret i64 0
if_e_72:
  br label %if_x_73
if_x_73:
  %r260 = load i64, ptr %r249
  %r262 = load ptr, ptr %r36
  %r263 = call i8 @bs_str_eq(ptr %r262, ptr @.str_289)
  %r264 = icmp ne i8 %r263, 0
  store i1 %r264, ptr %r261
  br i1 %r264, label %sc_end_75, label %sc_rhs_74
sc_rhs_74:
  %r265 = load ptr, ptr %r36
  %r266 = call i8 @bs_str_eq(ptr %r265, ptr @.str_290)
  %r267 = icmp ne i8 %r266, 0
  store i1 %r267, ptr %r261
  br label %sc_end_75
sc_end_75:
  %r268 = load i1, ptr %r261
  store i64 0, ptr %r269
  br i1 %r268, label %if_t_76, label %if_e_77
if_t_76:
  %r270 = call i64 @bs_fn_boundaries_main_bs_print_help()
  %r271 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r271)
  %r272 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r272)
  %r273 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r273)
  %r274 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r274)
  ret i64 0
if_e_77:
  br label %if_x_78
if_x_78:
  %r275 = load i64, ptr %r269
  %r276 = load ptr, ptr %r18
  %r277 = load ptr, ptr %r36
  call void @bs_inc_rc(ptr %r277)
  %r278 = ptrtoint ptr %r277 to i64
  %r279 = call ptr @bs_list_push(ptr %r276, i64 %r278)
  store ptr %r279, ptr %r18
  %r280 = load i64, ptr %r22
  %r281 = add i64 %r280, 1
  store i64 %r281, ptr %r22
  %r282 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r282)
  br label %w_c_1
w_e_3:
  %r283 = load ptr, ptr %r18
  %r284 = getelementptr inbounds i8, ptr %r283, i64 12
  %r285 = load i32, ptr %r284
  %r286 = zext i32 %r285 to i64
  %r287 = icmp sgt i64 %r286, 0
  store i64 0, ptr %r288
  br i1 %r287, label %if_t_79, label %if_e_80
if_t_79:
  %r289 = load ptr, ptr %r18
  %r290 = getelementptr inbounds i8, ptr %r289, i64 24
  %r291 = load ptr, ptr %r290
  %r292 = getelementptr inbounds i64, ptr %r291, i64 0
  %r293 = load i64, ptr %r292
  %r294 = inttoptr i64 %r293 to ptr
  call void @bs_inc_rc(ptr %r294)
  %r295 = ptrtoint ptr %r294 to i64
  store i64 %r295, ptr %r288
  br label %if_x_81
if_e_80:
  %r296 = ptrtoint ptr @.str_291 to i64
  store i64 %r296, ptr %r288
  br label %if_x_81
if_x_81:
  %r297 = load i64, ptr %r288
  %r298 = inttoptr i64 %r297 to ptr
  store ptr %r298, ptr %r299
  call void @bs_inc_rc(ptr %r298)
  %r300 = load ptr, ptr %r299
  %r301 = call i8 @bs_str_eq(ptr %r300, ptr @.str_292)
  %r302 = icmp ne i8 %r301, 0
  store i64 0, ptr %r303
  br i1 %r302, label %if_t_82, label %if_e_83
if_t_82:
  %r304 = call i64 @bs_fn_boundaries_main_bs_print_help()
  %r305 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r305)
  %r306 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r306)
  %r307 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r307)
  %r308 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r308)
  ret i64 0
if_e_83:
  br label %if_x_84
if_x_84:
  %r309 = load i64, ptr %r303
  %r310 = load ptr, ptr %r299
  %r311 = call i8 @bs_str_eq(ptr %r310, ptr @.str_293)
  %r312 = icmp ne i8 %r311, 0
  store i64 0, ptr %r313
  br i1 %r312, label %if_t_85, label %if_e_86
if_t_85:
  %r314 = load ptr, ptr %r3
  %r315 = load i1, ptr %r12
  %r316 = load i1, ptr %r13
  %r317 = call i64 @bs_fn_boundaries_main_bs_cmd_deps(ptr %r314, i1 %r315, i1 %r316)
  %r318 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r318)
  %r319 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r319)
  %r320 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r320)
  %r321 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r321)
  ret i64 %r317
if_e_86:
  br label %if_x_87
if_x_87:
  %r322 = load i64, ptr %r313
  %r323 = load ptr, ptr %r299
  %r324 = call i8 @bs_str_eq(ptr %r323, ptr @.str_294)
  %r325 = icmp ne i8 %r324, 0
  store i64 0, ptr %r326
  br i1 %r325, label %if_t_88, label %if_e_89
if_t_88:
  %r327 = call i64 @bs_fn_boundaries_main_bs_cmd_upgrade()
  %r328 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r328)
  %r329 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r329)
  %r330 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r330)
  %r331 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r331)
  ret i64 %r327
if_e_89:
  br label %if_x_90
if_x_90:
  %r332 = load i64, ptr %r326
  %r333 = load ptr, ptr %r299
  %r334 = call i8 @bs_str_eq(ptr %r333, ptr @.str_295)
  %r335 = icmp ne i8 %r334, 0
  store i64 0, ptr %r336
  br i1 %r335, label %if_t_91, label %if_e_92
if_t_91:
  %r337 = load ptr, ptr %r18
  %r338 = getelementptr inbounds i8, ptr %r337, i64 12
  %r339 = load i32, ptr %r338
  %r340 = zext i32 %r339 to i64
  %r341 = icmp sgt i64 %r340, 1
  store i64 0, ptr %r342
  br i1 %r341, label %if_t_94, label %if_e_95
if_t_94:
  %r343 = load ptr, ptr %r18
  %r344 = getelementptr inbounds i8, ptr %r343, i64 24
  %r345 = load ptr, ptr %r344
  %r346 = getelementptr inbounds i64, ptr %r345, i64 1
  %r347 = load i64, ptr %r346
  %r348 = inttoptr i64 %r347 to ptr
  call void @bs_inc_rc(ptr %r348)
  %r349 = ptrtoint ptr %r348 to i64
  store i64 %r349, ptr %r342
  br label %if_x_96
if_e_95:
  %r350 = ptrtoint ptr @.str_296 to i64
  store i64 %r350, ptr %r342
  br label %if_x_96
if_x_96:
  %r351 = load i64, ptr %r342
  %r352 = inttoptr i64 %r351 to ptr
  store ptr %r352, ptr %r353
  call void @bs_inc_rc(ptr %r352)
  %r354 = load ptr, ptr %r353
  %r355 = call i64 @bs_fn_boundaries_main_bs_cmd_init(ptr %r354)
  %r356 = load ptr, ptr %r353
  call void @bs_dec_rc(ptr %r356)
  %r357 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r357)
  %r358 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r358)
  %r359 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r359)
  %r360 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r360)
  ret i64 %r355
if_e_92:
  br label %if_x_93
if_x_93:
  %r361 = load i64, ptr %r336
  %r362 = load ptr, ptr %r299
  %r363 = call i8 @bs_str_eq(ptr %r362, ptr @.str_297)
  %r364 = icmp ne i8 %r363, 0
  store i64 0, ptr %r365
  br i1 %r364, label %if_t_97, label %if_e_98
if_t_97:
  %r366 = load ptr, ptr %r3
  %r367 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r366, ptr @.str_51)
  %r368 = call ptr @bs_fs_read(ptr %r367)
  %r369 = getelementptr inbounds i8, ptr %r368, i64 16
  %r370 = load i64, ptr %r369
  %r371 = icmp eq i64 %r370, 0
  br i1 %r371, label %coal_fb_100, label %coal_ok_101
coal_fb_100:
  store ptr @.str_4, ptr %r372
  br label %coal_end_102
coal_ok_101:
  %r373 = getelementptr inbounds i8, ptr %r368, i64 24
  %r374 = load i64, ptr %r373
  %r375 = inttoptr i64 %r374 to ptr
  store ptr %r375, ptr %r372
  br label %coal_end_102
coal_end_102:
  %r376 = load ptr, ptr %r372
  store ptr %r376, ptr %r377
  call void @bs_inc_rc(ptr %r376)
  %r378 = load ptr, ptr %r377
  %r379 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r378)
  store ptr %r379, ptr %r380
  %r381 = load ptr, ptr %r380
  %r382 = getelementptr inbounds i8, ptr %r381, i64 16
  %r383 = load ptr, ptr %r382
  %r384 = call ptr @bs_str_concat(ptr @.str_298, ptr %r383)
  %r385 = call ptr @bs_str_concat(ptr %r384, ptr @.str_299)
  %r386 = load ptr, ptr %r380
  %r387 = getelementptr inbounds i8, ptr %r386, i64 32
  %r388 = load ptr, ptr %r387
  %r389 = call ptr @bs_str_concat(ptr %r385, ptr %r388)
  %r390 = call ptr @bs_str_concat(ptr %r389, ptr @.str_300)
  %r391 = load ptr, ptr %r380
  %r392 = getelementptr inbounds i8, ptr %r391, i64 40
  %r393 = load i1, ptr %r392
  %r394 = zext i1 %r393 to i8
  %r395 = call ptr @bs_bool_to_str(i8 %r394)
  %r396 = call ptr @bs_str_concat(ptr %r390, ptr %r395)
  call void @bs_cli_print(ptr %r396)
  %r397 = load ptr, ptr %r380
  call void @bs_dec_rc(ptr %r397)
  %r398 = load ptr, ptr %r377
  call void @bs_dec_rc(ptr %r398)
  %r399 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r399)
  %r400 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r400)
  %r401 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r401)
  %r402 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r402)
  ret i64 0
if_e_98:
  br label %if_x_99
if_x_99:
  %r403 = load i64, ptr %r365
  %r404 = load ptr, ptr %r299
  %r405 = call i8 @bs_str_eq(ptr %r404, ptr @.str_301)
  %r406 = icmp ne i8 %r405, 0
  store i64 0, ptr %r407
  br i1 %r406, label %if_t_103, label %if_e_104
if_t_103:
  %r408 = load ptr, ptr %r18
  %r409 = getelementptr inbounds i8, ptr %r408, i64 12
  %r410 = load i32, ptr %r409
  %r411 = zext i32 %r410 to i64
  %r412 = icmp sgt i64 %r411, 1
  store i64 0, ptr %r413
  br i1 %r412, label %if_t_106, label %if_e_107
if_t_106:
  %r414 = load ptr, ptr %r18
  %r415 = getelementptr inbounds i8, ptr %r414, i64 24
  %r416 = load ptr, ptr %r415
  %r417 = getelementptr inbounds i64, ptr %r416, i64 1
  %r418 = load i64, ptr %r417
  %r419 = inttoptr i64 %r418 to ptr
  call void @bs_inc_rc(ptr %r419)
  %r420 = ptrtoint ptr %r419 to i64
  store i64 %r420, ptr %r413
  br label %if_x_108
if_e_107:
  %r421 = ptrtoint ptr @.str_302 to i64
  store i64 %r421, ptr %r413
  br label %if_x_108
if_x_108:
  %r422 = load i64, ptr %r413
  %r423 = inttoptr i64 %r422 to ptr
  store ptr %r423, ptr %r424
  call void @bs_inc_rc(ptr %r423)
  %r425 = load ptr, ptr %r3
  %r426 = load ptr, ptr %r424
  %r427 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r425, ptr %r426)
  %r428 = call ptr @bs_fs_read(ptr %r427)
  %r429 = getelementptr inbounds i8, ptr %r428, i64 16
  %r430 = load i64, ptr %r429
  %r431 = icmp eq i64 %r430, 0
  br i1 %r431, label %coal_fb_109, label %coal_ok_110
coal_fb_109:
  store ptr @.str_4, ptr %r432
  br label %coal_end_111
coal_ok_110:
  %r433 = getelementptr inbounds i8, ptr %r428, i64 24
  %r434 = load i64, ptr %r433
  %r435 = inttoptr i64 %r434 to ptr
  store ptr %r435, ptr %r432
  br label %coal_end_111
coal_end_111:
  %r436 = load ptr, ptr %r432
  store ptr %r436, ptr %r437
  call void @bs_inc_rc(ptr %r436)
  %r438 = load ptr, ptr %r437
  %r439 = call ptr @bs_fn_core_lexer_bs_tokenize(ptr %r438)
  store ptr %r439, ptr %r440
  %r441 = load ptr, ptr %r440
  %r442 = getelementptr inbounds i8, ptr %r441, i64 12
  %r443 = load i32, ptr %r442
  %r444 = zext i32 %r443 to i64
  store i64 %r444, ptr %r445
  %r446 = load ptr, ptr %r424
  %r447 = call ptr @bs_str_concat(ptr %r446, ptr @.str_303)
  %r448 = load i64, ptr %r445
  %r449 = call ptr @bs_int_to_str(i64 %r448)
  %r450 = call ptr @bs_str_concat(ptr %r447, ptr %r449)
  %r451 = call ptr @bs_str_concat(ptr %r450, ptr @.str_304)
  call void @bs_cli_print(ptr %r451)
  %r452 = load ptr, ptr %r440
  call void @bs_dec_rc(ptr %r452)
  %r453 = load ptr, ptr %r437
  call void @bs_dec_rc(ptr %r453)
  %r454 = load ptr, ptr %r424
  call void @bs_dec_rc(ptr %r454)
  %r455 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r455)
  %r456 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r456)
  %r457 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r457)
  %r458 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r458)
  ret i64 0
if_e_104:
  br label %if_x_105
if_x_105:
  %r459 = load i64, ptr %r407
  %r460 = load ptr, ptr %r299
  %r461 = call i8 @bs_str_eq(ptr %r460, ptr @.str_291)
  %r462 = icmp ne i8 %r461, 0
  store i64 0, ptr %r463
  br i1 %r462, label %if_t_112, label %if_e_113
if_t_112:
  %r464 = load i1, ptr %r7
  store i64 0, ptr %r465
  br i1 %r464, label %if_t_115, label %if_e_116
if_t_115:
  %r466 = load ptr, ptr %r15
  %r467 = call i8 @bs_str_eq(ptr %r466, ptr @.str_4)
  %r468 = icmp ne i8 %r467, 0
  %r469 = xor i1 %r468, true
  store i64 0, ptr %r470
  br i1 %r469, label %if_t_118, label %if_e_119
if_t_118:
  %r471 = load ptr, ptr %r15
  %r472 = call ptr @bs_fs_read(ptr %r471)
  %r473 = getelementptr inbounds i8, ptr %r472, i64 16
  %r474 = load i64, ptr %r473
  %r475 = icmp eq i64 %r474, 0
  br i1 %r475, label %coal_fb_121, label %coal_ok_122
coal_fb_121:
  store ptr @.str_4, ptr %r476
  br label %coal_end_123
coal_ok_122:
  %r477 = getelementptr inbounds i8, ptr %r472, i64 24
  %r478 = load i64, ptr %r477
  %r479 = inttoptr i64 %r478 to ptr
  store ptr %r479, ptr %r476
  br label %coal_end_123
coal_end_123:
  %r480 = load ptr, ptr %r476
  call void @bs_inc_rc(ptr %r480)
  %r481 = ptrtoint ptr %r480 to i64
  store i64 %r481, ptr %r470
  br label %if_x_120
if_e_119:
  %r482 = call ptr @bs_cli_read_stdin()
  %r483 = ptrtoint ptr %r482 to i64
  store i64 %r483, ptr %r470
  br label %if_x_120
if_x_120:
  %r484 = load i64, ptr %r470
  %r485 = inttoptr i64 %r484 to ptr
  store ptr %r485, ptr %r486
  call void @bs_inc_rc(ptr %r485)
  %r487 = load ptr, ptr %r486
  %r488 = call ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr %r487)
  store ptr %r488, ptr %r489
  store i64 0, ptr %r490
  %r491 = load ptr, ptr %r489
  %r492 = getelementptr inbounds i8, ptr %r491, i64 12
  %r493 = load i32, ptr %r492
  %r494 = zext i32 %r493 to i64
  %r495 = getelementptr inbounds i8, ptr %r491, i64 24
  %r496 = load ptr, ptr %r495
  store i64 0, ptr %r497
  br label %f_c_124
f_c_124:
  %r499 = load i64, ptr %r497
  %r500 = icmp slt i64 %r499, %r494
  br i1 %r500, label %f_b_125, label %f_e_127
f_b_125:
  %r501 = getelementptr inbounds i64, ptr %r496, i64 %r499
  %r502 = load i64, ptr %r501
  %r503 = inttoptr i64 %r502 to ptr
  store ptr %r503, ptr %r498
  %r504 = load ptr, ptr %r3
  %r505 = load ptr, ptr %r498
  %r506 = getelementptr inbounds i8, ptr %r505, i64 16
  %r507 = load ptr, ptr %r506
  %r508 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r504, ptr %r507)
  store ptr %r508, ptr %r509
  %r510 = load ptr, ptr %r509
  %r511 = call i8 @bs_fs_exists(ptr %r510)
  %r512 = icmp ne i8 %r511, 0
  %r514 = xor i1 %r512, true
  store i64 0, ptr %r515
  br i1 %r514, label %if_t_128, label %if_e_129
if_t_128:
  %r516 = load ptr, ptr %r509
  %r517 = load ptr, ptr %r498
  %r518 = call ptr @bs_fn_core_editor_bs_materialize_map_file(ptr %r517)
  %r519 = call ptr @bs_fs_write(ptr %r516, ptr %r518)
  store ptr %r519, ptr %r520
  %r521 = load i64, ptr %r490
  %r522 = add i64 %r521, 1
  store i64 %r522, ptr %r490
  %r523 = load ptr, ptr %r520
  call void @bs_dec_rc(ptr %r523)
  store i64 0, ptr %r515
  br label %if_x_130
if_e_129:
  br label %if_x_130
if_x_130:
  %r524 = load i64, ptr %r515
  %r525 = load ptr, ptr %r509
  call void @bs_dec_rc(ptr %r525)
  br label %f_s_126
f_s_126:
  %r526 = add i64 %r499, 1
  store i64 %r526, ptr %r497
  br label %f_c_124
f_e_127:
  %r527 = load i1, ptr %r4
  store i64 0, ptr %r528
  br i1 %r527, label %if_t_131, label %if_e_132
if_t_131:
  %r529 = load i64, ptr %r490
  %r530 = call ptr @bs_int_to_str(i64 %r529)
  %r531 = call ptr @bs_str_concat(ptr @.str_305, ptr %r530)
  %r532 = call ptr @bs_str_concat(ptr %r531, ptr @.str_138)
  call void @bs_cli_print(ptr %r532)
  store i64 0, ptr %r528
  br label %if_x_133
if_e_132:
  %r533 = load i64, ptr %r490
  %r534 = call ptr @bs_int_to_str(i64 %r533)
  %r535 = call ptr @bs_str_concat(ptr @.str_306, ptr %r534)
  %r536 = call ptr @bs_str_concat(ptr %r535, ptr @.str_307)
  call void @bs_cli_print(ptr %r536)
  store i64 0, ptr %r528
  br label %if_x_133
if_x_133:
  %r537 = load i64, ptr %r528
  %r538 = load ptr, ptr %r489
  call void @bs_dec_rc(ptr %r538)
  %r539 = load ptr, ptr %r486
  call void @bs_dec_rc(ptr %r539)
  %r540 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r540)
  %r541 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r541)
  %r542 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r542)
  %r543 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r543)
  ret i64 0
if_e_116:
  br label %if_x_117
if_x_117:
  %r544 = load i64, ptr %r465
  %r545 = load ptr, ptr %r3
  %r546 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r545)
  store ptr %r546, ptr %r547
  %r548 = load ptr, ptr %r547
  %r549 = call ptr @bs_fn_core_graph_bs_render_project_map(ptr %r548)
  store ptr %r549, ptr %r550
  %r551 = load i1, ptr %r4
  store i64 0, ptr %r552
  br i1 %r551, label %if_t_134, label %if_e_135
if_t_134:
  %r553 = load ptr, ptr %r550
  %r554 = call ptr @bs_json_escape(ptr %r553)
  store ptr %r554, ptr %r555
  %r556 = load ptr, ptr %r555
  %r557 = call ptr @bs_str_concat(ptr @.str_308, ptr %r556)
  %r558 = call ptr @bs_str_concat(ptr %r557, ptr @.str_201)
  call void @bs_cli_print(ptr %r558)
  %r559 = load ptr, ptr %r555
  call void @bs_dec_rc(ptr %r559)
  store i64 0, ptr %r552
  br label %if_x_136
if_e_135:
  %r560 = load ptr, ptr %r550
  call void @bs_cli_print(ptr %r560)
  store i64 0, ptr %r552
  br label %if_x_136
if_x_136:
  %r561 = load i64, ptr %r552
  %r562 = load ptr, ptr %r550
  call void @bs_dec_rc(ptr %r562)
  %r563 = load ptr, ptr %r547
  call void @bs_dec_rc(ptr %r563)
  %r564 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r564)
  %r565 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r565)
  %r566 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r566)
  %r567 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r567)
  ret i64 0
if_e_113:
  br label %if_x_114
if_x_114:
  %r568 = load i64, ptr %r463
  %r569 = load ptr, ptr %r299
  %r570 = call i8 @bs_str_eq(ptr %r569, ptr @.str_309)
  %r571 = icmp ne i8 %r570, 0
  store i64 0, ptr %r572
  br i1 %r571, label %if_t_137, label %if_e_138
if_t_137:
  %r573 = load ptr, ptr %r3
  %r574 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r573)
  store ptr %r574, ptr %r575
  %r576 = load ptr, ptr %r575
  %r577 = call ptr @bs_fn_core_graph_bs_render_project_map(ptr %r576)
  store ptr %r577, ptr %r578
  %r579 = load ptr, ptr %r3
  %r580 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r579, ptr @.str_51)
  %r581 = call ptr @bs_fs_read(ptr %r580)
  %r582 = getelementptr inbounds i8, ptr %r581, i64 16
  %r583 = load i64, ptr %r582
  %r584 = icmp eq i64 %r583, 0
  br i1 %r584, label %coal_fb_140, label %coal_ok_141
coal_fb_140:
  store ptr @.str_4, ptr %r585
  br label %coal_end_142
coal_ok_141:
  %r586 = getelementptr inbounds i8, ptr %r581, i64 24
  %r587 = load i64, ptr %r586
  %r588 = inttoptr i64 %r587 to ptr
  store ptr %r588, ptr %r585
  br label %coal_end_142
coal_end_142:
  %r589 = load ptr, ptr %r585
  store ptr %r589, ptr %r590
  call void @bs_inc_rc(ptr %r589)
  %r591 = load ptr, ptr %r590
  %r592 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r591)
  store ptr %r592, ptr %r593
  %r594 = load ptr, ptr %r3
  %r595 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r594)
  store ptr %r595, ptr %r596
  %r597 = load ptr, ptr %r593
  %r598 = load ptr, ptr %r596
  %r599 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r597, ptr %r598)
  store ptr %r599, ptr %r600
  %r601 = load i1, ptr %r4
  store i64 0, ptr %r602
  br i1 %r601, label %if_t_143, label %if_e_144
if_t_143:
  %r603 = load ptr, ptr %r578
  %r604 = call ptr @bs_json_escape(ptr %r603)
  store ptr %r604, ptr %r605
  %r606 = load ptr, ptr %r605
  %r607 = call ptr @bs_str_concat(ptr @.str_308, ptr %r606)
  %r608 = call ptr @bs_str_concat(ptr %r607, ptr @.str_310)
  %r609 = load ptr, ptr %r600
  %r610 = getelementptr inbounds i8, ptr %r609, i64 12
  %r611 = load i32, ptr %r610
  %r612 = zext i32 %r611 to i64
  %r613 = call ptr @bs_int_to_str(i64 %r612)
  %r614 = call ptr @bs_str_concat(ptr %r608, ptr %r613)
  %r615 = call ptr @bs_str_concat(ptr %r614, ptr @.str_138)
  call void @bs_cli_print(ptr %r615)
  %r616 = load ptr, ptr %r605
  call void @bs_dec_rc(ptr %r616)
  store i64 0, ptr %r602
  br label %if_x_145
if_e_144:
  call void @bs_cli_print(ptr @.str_311)
  %r617 = load ptr, ptr %r578
  call void @bs_cli_print(ptr %r617)
  %r618 = load ptr, ptr %r600
  %r619 = getelementptr inbounds i8, ptr %r618, i64 12
  %r620 = load i32, ptr %r619
  %r621 = zext i32 %r620 to i64
  %r622 = icmp sgt i64 %r621, 0
  store i64 0, ptr %r623
  br i1 %r622, label %if_t_146, label %if_e_147
if_t_146:
  call void @bs_cli_print(ptr @.str_312)
  %r624 = load ptr, ptr %r600
  %r625 = getelementptr inbounds i8, ptr %r624, i64 12
  %r626 = load i32, ptr %r625
  %r627 = zext i32 %r626 to i64
  %r628 = getelementptr inbounds i8, ptr %r624, i64 24
  %r629 = load ptr, ptr %r628
  store i64 0, ptr %r630
  br label %f_c_149
f_c_149:
  %r632 = load i64, ptr %r630
  %r633 = icmp slt i64 %r632, %r627
  br i1 %r633, label %f_b_150, label %f_e_152
f_b_150:
  %r634 = getelementptr inbounds i64, ptr %r629, i64 %r632
  %r635 = load i64, ptr %r634
  %r636 = inttoptr i64 %r635 to ptr
  store ptr %r636, ptr %r631
  %r637 = load ptr, ptr %r631
  %r638 = call ptr @bs_str_concat(ptr @.str_118, ptr %r637)
  call void @bs_cli_print(ptr %r638)
  br label %f_s_151
f_s_151:
  %r639 = add i64 %r632, 1
  store i64 %r639, ptr %r630
  br label %f_c_149
f_e_152:
  store i64 0, ptr %r623
  br label %if_x_148
if_e_147:
  br label %if_x_148
if_x_148:
  %r640 = load i64, ptr %r623
  store i64 %r640, ptr %r602
  br label %if_x_145
if_x_145:
  %r641 = load i64, ptr %r602
  %r642 = load ptr, ptr %r600
  call void @bs_dec_rc(ptr %r642)
  %r643 = load ptr, ptr %r596
  call void @bs_dec_rc(ptr %r643)
  %r644 = load ptr, ptr %r593
  call void @bs_dec_rc(ptr %r644)
  %r645 = load ptr, ptr %r590
  call void @bs_dec_rc(ptr %r645)
  %r646 = load ptr, ptr %r578
  call void @bs_dec_rc(ptr %r646)
  %r647 = load ptr, ptr %r575
  call void @bs_dec_rc(ptr %r647)
  %r648 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r648)
  %r649 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r649)
  %r650 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r650)
  %r651 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r651)
  ret i64 0
if_e_138:
  br label %if_x_139
if_x_139:
  %r652 = load i64, ptr %r572
  %r653 = load ptr, ptr %r299
  %r654 = call i8 @bs_str_eq(ptr %r653, ptr @.str_313)
  %r655 = icmp ne i8 %r654, 0
  store i64 0, ptr %r656
  br i1 %r655, label %if_t_153, label %if_e_154
if_t_153:
  %r657 = load ptr, ptr %r18
  %r658 = getelementptr inbounds i8, ptr %r657, i64 12
  %r659 = load i32, ptr %r658
  %r660 = zext i32 %r659 to i64
  %r661 = icmp sgt i64 %r660, 1
  store i64 0, ptr %r662
  br i1 %r661, label %if_t_156, label %if_e_157
if_t_156:
  %r663 = load ptr, ptr %r18
  %r664 = getelementptr inbounds i8, ptr %r663, i64 24
  %r665 = load ptr, ptr %r664
  %r666 = getelementptr inbounds i64, ptr %r665, i64 1
  %r667 = load i64, ptr %r666
  %r668 = inttoptr i64 %r667 to ptr
  call void @bs_inc_rc(ptr %r668)
  %r669 = ptrtoint ptr %r668 to i64
  store i64 %r669, ptr %r662
  br label %if_x_158
if_e_157:
  %r670 = ptrtoint ptr @.str_4 to i64
  store i64 %r670, ptr %r662
  br label %if_x_158
if_x_158:
  %r671 = load i64, ptr %r662
  %r672 = inttoptr i64 %r671 to ptr
  store ptr %r672, ptr %r673
  call void @bs_inc_rc(ptr %r672)
  %r674 = load ptr, ptr %r3
  %r675 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r674)
  store ptr %r675, ptr %r676
  %r677 = load ptr, ptr %r3
  %r678 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r677)
  store ptr %r678, ptr %r679
  %r680 = load ptr, ptr %r676
  %r681 = load ptr, ptr %r679
  %r682 = load ptr, ptr %r673
  %r683 = call ptr @bs_fn_core_editor_bs_show_symbol_report(ptr %r680, ptr %r681, ptr %r682)
  store ptr %r683, ptr %r684
  %r685 = load i1, ptr %r4
  store i64 0, ptr %r686
  br i1 %r685, label %if_t_159, label %if_e_160
if_t_159:
  %r687 = load ptr, ptr %r684
  %r688 = call ptr @bs_json_escape(ptr %r687)
  store ptr %r688, ptr %r689
  %r690 = load ptr, ptr %r689
  %r691 = call ptr @bs_str_concat(ptr @.str_314, ptr %r690)
  %r692 = call ptr @bs_str_concat(ptr %r691, ptr @.str_201)
  call void @bs_cli_print(ptr %r692)
  %r693 = load ptr, ptr %r689
  call void @bs_dec_rc(ptr %r693)
  store i64 0, ptr %r686
  br label %if_x_161
if_e_160:
  %r694 = load ptr, ptr %r684
  call void @bs_cli_print(ptr %r694)
  store i64 0, ptr %r686
  br label %if_x_161
if_x_161:
  %r695 = load i64, ptr %r686
  %r696 = load ptr, ptr %r684
  call void @bs_dec_rc(ptr %r696)
  %r697 = load ptr, ptr %r679
  call void @bs_dec_rc(ptr %r697)
  %r698 = load ptr, ptr %r676
  call void @bs_dec_rc(ptr %r698)
  %r699 = load ptr, ptr %r673
  call void @bs_dec_rc(ptr %r699)
  %r700 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r700)
  %r701 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r701)
  %r702 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r702)
  %r703 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r703)
  ret i64 0
if_e_154:
  br label %if_x_155
if_x_155:
  %r704 = load i64, ptr %r656
  %r705 = load ptr, ptr %r299
  %r706 = call i8 @bs_str_eq(ptr %r705, ptr @.str_315)
  %r707 = icmp ne i8 %r706, 0
  store i64 0, ptr %r708
  br i1 %r707, label %if_t_162, label %if_e_163
if_t_162:
  %r709 = load ptr, ptr %r18
  %r710 = getelementptr inbounds i8, ptr %r709, i64 12
  %r711 = load i32, ptr %r710
  %r712 = zext i32 %r711 to i64
  %r713 = icmp sgt i64 %r712, 1
  store i64 0, ptr %r714
  br i1 %r713, label %if_t_165, label %if_e_166
if_t_165:
  %r715 = load ptr, ptr %r18
  %r716 = getelementptr inbounds i8, ptr %r715, i64 24
  %r717 = load ptr, ptr %r716
  %r718 = getelementptr inbounds i64, ptr %r717, i64 1
  %r719 = load i64, ptr %r718
  %r720 = inttoptr i64 %r719 to ptr
  call void @bs_inc_rc(ptr %r720)
  %r721 = ptrtoint ptr %r720 to i64
  store i64 %r721, ptr %r714
  br label %if_x_167
if_e_166:
  %r722 = ptrtoint ptr @.str_4 to i64
  store i64 %r722, ptr %r714
  br label %if_x_167
if_x_167:
  %r723 = load i64, ptr %r714
  %r724 = inttoptr i64 %r723 to ptr
  store ptr %r724, ptr %r725
  call void @bs_inc_rc(ptr %r724)
  %r726 = load ptr, ptr %r3
  %r727 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r726)
  store ptr %r727, ptr %r728
  %r729 = load ptr, ptr %r728
  %r730 = load ptr, ptr %r725
  %r731 = call ptr @bs_fn_core_editor_bs_impact_symbol_report(ptr %r729, ptr %r730)
  store ptr %r731, ptr %r732
  %r733 = load i1, ptr %r4
  store i64 0, ptr %r734
  br i1 %r733, label %if_t_168, label %if_e_169
if_t_168:
  %r735 = load ptr, ptr %r732
  %r736 = call ptr @bs_json_escape(ptr %r735)
  store ptr %r736, ptr %r737
  %r738 = load ptr, ptr %r737
  %r739 = call ptr @bs_str_concat(ptr @.str_316, ptr %r738)
  %r740 = call ptr @bs_str_concat(ptr %r739, ptr @.str_201)
  call void @bs_cli_print(ptr %r740)
  %r741 = load ptr, ptr %r737
  call void @bs_dec_rc(ptr %r741)
  store i64 0, ptr %r734
  br label %if_x_170
if_e_169:
  %r742 = load ptr, ptr %r732
  call void @bs_cli_print(ptr %r742)
  store i64 0, ptr %r734
  br label %if_x_170
if_x_170:
  %r743 = load i64, ptr %r734
  %r744 = load ptr, ptr %r732
  call void @bs_dec_rc(ptr %r744)
  %r745 = load ptr, ptr %r728
  call void @bs_dec_rc(ptr %r745)
  %r746 = load ptr, ptr %r725
  call void @bs_dec_rc(ptr %r746)
  %r747 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r747)
  %r748 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r748)
  %r749 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r749)
  %r750 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r750)
  ret i64 0
if_e_163:
  br label %if_x_164
if_x_164:
  %r751 = load i64, ptr %r708
  %r752 = load ptr, ptr %r299
  %r753 = call i8 @bs_str_eq(ptr %r752, ptr @.str_191)
  %r754 = icmp ne i8 %r753, 0
  store i64 0, ptr %r755
  br i1 %r754, label %if_t_171, label %if_e_172
if_t_171:
  %r756 = load ptr, ptr %r18
  %r757 = getelementptr inbounds i8, ptr %r756, i64 12
  %r758 = load i32, ptr %r757
  %r759 = zext i32 %r758 to i64
  %r760 = icmp sgt i64 %r759, 1
  store i64 0, ptr %r761
  br i1 %r760, label %if_t_174, label %if_e_175
if_t_174:
  %r762 = load ptr, ptr %r18
  %r763 = getelementptr inbounds i8, ptr %r762, i64 24
  %r764 = load ptr, ptr %r763
  %r765 = getelementptr inbounds i64, ptr %r764, i64 1
  %r766 = load i64, ptr %r765
  %r767 = inttoptr i64 %r766 to ptr
  call void @bs_inc_rc(ptr %r767)
  %r768 = ptrtoint ptr %r767 to i64
  store i64 %r768, ptr %r761
  br label %if_x_176
if_e_175:
  %r769 = ptrtoint ptr @.str_4 to i64
  store i64 %r769, ptr %r761
  br label %if_x_176
if_x_176:
  %r770 = load i64, ptr %r761
  %r771 = inttoptr i64 %r770 to ptr
  store ptr %r771, ptr %r772
  call void @bs_inc_rc(ptr %r771)
  %r773 = load ptr, ptr %r16
  %r774 = call i8 @bs_str_eq(ptr %r773, ptr @.str_4)
  %r775 = icmp ne i8 %r774, 0
  %r776 = xor i1 %r775, true
  store i64 0, ptr %r777
  br i1 %r776, label %if_t_177, label %if_e_178
if_t_177:
  %r778 = load ptr, ptr %r16
  call void @bs_inc_rc(ptr %r778)
  %r779 = ptrtoint ptr %r778 to i64
  store i64 %r779, ptr %r777
  br label %if_x_179
if_e_178:
  %r780 = load ptr, ptr %r15
  %r781 = call i8 @bs_str_eq(ptr %r780, ptr @.str_4)
  %r782 = icmp ne i8 %r781, 0
  %r783 = xor i1 %r782, true
  store i64 0, ptr %r784
  br i1 %r783, label %if_t_180, label %if_e_181
if_t_180:
  %r785 = load ptr, ptr %r15
  %r786 = call ptr @bs_fs_read(ptr %r785)
  %r787 = getelementptr inbounds i8, ptr %r786, i64 16
  %r788 = load i64, ptr %r787
  %r789 = icmp eq i64 %r788, 0
  br i1 %r789, label %coal_fb_183, label %coal_ok_184
coal_fb_183:
  store ptr @.str_4, ptr %r790
  br label %coal_end_185
coal_ok_184:
  %r791 = getelementptr inbounds i8, ptr %r786, i64 24
  %r792 = load i64, ptr %r791
  %r793 = inttoptr i64 %r792 to ptr
  store ptr %r793, ptr %r790
  br label %coal_end_185
coal_end_185:
  %r794 = load ptr, ptr %r790
  call void @bs_inc_rc(ptr %r794)
  %r795 = ptrtoint ptr %r794 to i64
  store i64 %r795, ptr %r784
  br label %if_x_182
if_e_181:
  %r796 = call ptr @bs_cli_read_stdin()
  %r797 = ptrtoint ptr %r796 to i64
  store i64 %r797, ptr %r784
  br label %if_x_182
if_x_182:
  %r798 = load i64, ptr %r784
  %r799 = inttoptr i64 %r798 to ptr
  call void @bs_inc_rc(ptr %r799)
  %r800 = ptrtoint ptr %r799 to i64
  store i64 %r800, ptr %r777
  br label %if_x_179
if_x_179:
  %r801 = load i64, ptr %r777
  %r802 = inttoptr i64 %r801 to ptr
  store ptr %r802, ptr %r803
  call void @bs_inc_rc(ptr %r802)
  %r804 = load ptr, ptr %r772
  %r805 = call ptr @bs_str_concat(ptr @.str_317, ptr %r804)
  %r806 = call ptr @bs_str_concat(ptr %r805, ptr @.str_318)
  %r807 = load ptr, ptr %r803
  %r808 = call ptr @bs_str_concat(ptr %r806, ptr %r807)
  %r809 = call ptr @bs_str_concat(ptr %r808, ptr @.str_35)
  store ptr %r809, ptr %r810
  %r811 = load ptr, ptr %r3
  %r812 = load ptr, ptr %r810
  %r813 = load i1, ptr %r8
  %r814 = load i1, ptr %r4
  %r815 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r811, ptr %r812, i1 %r813, i1 false, i1 %r814)
  %r816 = load ptr, ptr %r803
  call void @bs_dec_rc(ptr %r816)
  %r817 = load ptr, ptr %r772
  call void @bs_dec_rc(ptr %r817)
  %r818 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r818)
  %r819 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r819)
  %r820 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r820)
  %r821 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r821)
  ret i64 %r815
if_e_172:
  br label %if_x_173
if_x_173:
  %r822 = load i64, ptr %r755
  %r823 = load ptr, ptr %r299
  %r824 = call i8 @bs_str_eq(ptr %r823, ptr @.str_192)
  %r825 = icmp ne i8 %r824, 0
  store i64 0, ptr %r826
  br i1 %r825, label %if_t_186, label %if_e_187
if_t_186:
  %r827 = load ptr, ptr %r18
  %r828 = getelementptr inbounds i8, ptr %r827, i64 12
  %r829 = load i32, ptr %r828
  %r830 = zext i32 %r829 to i64
  %r831 = icmp sgt i64 %r830, 1
  store i64 0, ptr %r832
  br i1 %r831, label %if_t_189, label %if_e_190
if_t_189:
  %r833 = load ptr, ptr %r18
  %r834 = getelementptr inbounds i8, ptr %r833, i64 24
  %r835 = load ptr, ptr %r834
  %r836 = getelementptr inbounds i64, ptr %r835, i64 1
  %r837 = load i64, ptr %r836
  %r838 = inttoptr i64 %r837 to ptr
  call void @bs_inc_rc(ptr %r838)
  %r839 = ptrtoint ptr %r838 to i64
  store i64 %r839, ptr %r832
  br label %if_x_191
if_e_190:
  %r840 = ptrtoint ptr @.str_4 to i64
  store i64 %r840, ptr %r832
  br label %if_x_191
if_x_191:
  %r841 = load i64, ptr %r832
  %r842 = inttoptr i64 %r841 to ptr
  store ptr %r842, ptr %r843
  call void @bs_inc_rc(ptr %r842)
  %r844 = load ptr, ptr %r18
  %r845 = getelementptr inbounds i8, ptr %r844, i64 12
  %r846 = load i32, ptr %r845
  %r847 = zext i32 %r846 to i64
  %r848 = icmp sgt i64 %r847, 2
  store i64 0, ptr %r849
  br i1 %r848, label %if_t_192, label %if_e_193
if_t_192:
  %r850 = load ptr, ptr %r18
  %r851 = getelementptr inbounds i8, ptr %r850, i64 24
  %r852 = load ptr, ptr %r851
  %r853 = getelementptr inbounds i64, ptr %r852, i64 2
  %r854 = load i64, ptr %r853
  %r855 = inttoptr i64 %r854 to ptr
  call void @bs_inc_rc(ptr %r855)
  %r856 = ptrtoint ptr %r855 to i64
  store i64 %r856, ptr %r849
  br label %if_x_194
if_e_193:
  %r857 = ptrtoint ptr @.str_4 to i64
  store i64 %r857, ptr %r849
  br label %if_x_194
if_x_194:
  %r858 = load i64, ptr %r849
  %r859 = inttoptr i64 %r858 to ptr
  store ptr %r859, ptr %r860
  call void @bs_inc_rc(ptr %r859)
  %r861 = load ptr, ptr %r843
  %r862 = call ptr @bs_str_concat(ptr @.str_319, ptr %r861)
  %r863 = call ptr @bs_str_concat(ptr %r862, ptr @.str_158)
  %r864 = load ptr, ptr %r860
  %r865 = call ptr @bs_str_concat(ptr %r863, ptr %r864)
  %r866 = call ptr @bs_str_concat(ptr %r865, ptr @.str_318)
  store ptr %r866, ptr %r867
  %r868 = load ptr, ptr %r3
  %r869 = load ptr, ptr %r867
  %r870 = load i1, ptr %r8
  %r871 = load i1, ptr %r4
  %r872 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r868, ptr %r869, i1 %r870, i1 false, i1 %r871)
  %r873 = load ptr, ptr %r860
  call void @bs_dec_rc(ptr %r873)
  %r874 = load ptr, ptr %r843
  call void @bs_dec_rc(ptr %r874)
  %r875 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r875)
  %r876 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r876)
  %r877 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r877)
  %r878 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r878)
  ret i64 %r872
if_e_187:
  br label %if_x_188
if_x_188:
  %r879 = load i64, ptr %r826
  %r880 = load ptr, ptr %r299
  %r881 = call i8 @bs_str_eq(ptr %r880, ptr @.str_193)
  %r882 = icmp ne i8 %r881, 0
  store i64 0, ptr %r883
  br i1 %r882, label %if_t_195, label %if_e_196
if_t_195:
  %r884 = load ptr, ptr %r18
  %r885 = getelementptr inbounds i8, ptr %r884, i64 12
  %r886 = load i32, ptr %r885
  %r887 = zext i32 %r886 to i64
  %r888 = icmp sgt i64 %r887, 1
  store i64 0, ptr %r889
  br i1 %r888, label %if_t_198, label %if_e_199
if_t_198:
  %r890 = load ptr, ptr %r18
  %r891 = getelementptr inbounds i8, ptr %r890, i64 24
  %r892 = load ptr, ptr %r891
  %r893 = getelementptr inbounds i64, ptr %r892, i64 1
  %r894 = load i64, ptr %r893
  %r895 = inttoptr i64 %r894 to ptr
  call void @bs_inc_rc(ptr %r895)
  %r896 = ptrtoint ptr %r895 to i64
  store i64 %r896, ptr %r889
  br label %if_x_200
if_e_199:
  %r897 = ptrtoint ptr @.str_4 to i64
  store i64 %r897, ptr %r889
  br label %if_x_200
if_x_200:
  %r898 = load i64, ptr %r889
  %r899 = inttoptr i64 %r898 to ptr
  store ptr %r899, ptr %r900
  call void @bs_inc_rc(ptr %r899)
  %r901 = load ptr, ptr %r900
  %r902 = call ptr @bs_str_split(ptr %r901, ptr @.str_173)
  store ptr %r902, ptr %r903
  %r904 = load ptr, ptr %r903
  %r905 = getelementptr inbounds i8, ptr %r904, i64 12
  %r906 = load i32, ptr %r905
  %r907 = zext i32 %r906 to i64
  %r908 = icmp sge i64 %r907, 2
  store i64 0, ptr %r909
  br i1 %r908, label %if_t_201, label %if_e_202
if_t_201:
  %r910 = load ptr, ptr %r903
  %r911 = getelementptr inbounds i8, ptr %r910, i64 24
  %r912 = load ptr, ptr %r911
  %r913 = getelementptr inbounds i64, ptr %r912, i64 1
  %r914 = load i64, ptr %r913
  %r915 = inttoptr i64 %r914 to ptr
  %r916 = call ptr @bs_str_trim(ptr %r915)
  %r917 = ptrtoint ptr %r916 to i64
  store i64 %r917, ptr %r909
  br label %if_x_203
if_e_202:
  %r918 = load ptr, ptr %r900
  call void @bs_inc_rc(ptr %r918)
  %r919 = ptrtoint ptr %r918 to i64
  store i64 %r919, ptr %r909
  br label %if_x_203
if_x_203:
  %r920 = load i64, ptr %r909
  %r921 = inttoptr i64 %r920 to ptr
  store ptr %r921, ptr %r922
  call void @bs_inc_rc(ptr %r921)
  %r923 = load ptr, ptr %r3
  %r924 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r923)
  store ptr %r924, ptr %r925
  %r926 = load ptr, ptr %r925
  %r927 = load ptr, ptr %r922
  %r928 = call i64 @bs_fn_core_editor_bs_count_callers(ptr %r926, ptr %r927)
  store i64 %r928, ptr %r929
  %r930 = load i64, ptr %r929
  %r931 = icmp sgt i64 %r930, 0
  store i64 0, ptr %r932
  br i1 %r931, label %if_t_204, label %if_e_205
if_t_204:
  %r933 = load ptr, ptr %r900
  %r934 = call ptr @bs_str_concat(ptr @.str_320, ptr %r933)
  %r935 = call ptr @bs_str_concat(ptr %r934, ptr @.str_321)
  %r936 = load i64, ptr %r929
  %r937 = call ptr @bs_int_to_str(i64 %r936)
  %r938 = call ptr @bs_str_concat(ptr %r935, ptr %r937)
  %r939 = call ptr @bs_str_concat(ptr %r938, ptr @.str_322)
  call void @bs_cli_print(ptr %r939)
  %r940 = load ptr, ptr %r925
  call void @bs_dec_rc(ptr %r940)
  %r941 = load ptr, ptr %r922
  call void @bs_dec_rc(ptr %r941)
  %r942 = load ptr, ptr %r903
  call void @bs_dec_rc(ptr %r942)
  %r943 = load ptr, ptr %r900
  call void @bs_dec_rc(ptr %r943)
  %r944 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r944)
  %r945 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r945)
  %r946 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r946)
  %r947 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r947)
  ret i64 1
if_e_205:
  br label %if_x_206
if_x_206:
  %r948 = load i64, ptr %r932
  %r949 = load ptr, ptr %r900
  %r950 = call ptr @bs_str_concat(ptr @.str_323, ptr %r949)
  %r951 = call ptr @bs_str_concat(ptr %r950, ptr @.str_318)
  store ptr %r951, ptr %r952
  %r953 = load ptr, ptr %r3
  %r954 = load ptr, ptr %r952
  %r955 = load i1, ptr %r8
  %r956 = load i1, ptr %r4
  %r957 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r953, ptr %r954, i1 %r955, i1 false, i1 %r956)
  %r958 = load ptr, ptr %r925
  call void @bs_dec_rc(ptr %r958)
  %r959 = load ptr, ptr %r922
  call void @bs_dec_rc(ptr %r959)
  %r960 = load ptr, ptr %r903
  call void @bs_dec_rc(ptr %r960)
  %r961 = load ptr, ptr %r900
  call void @bs_dec_rc(ptr %r961)
  %r962 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r962)
  %r963 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r963)
  %r964 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r964)
  %r965 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r965)
  ret i64 %r957
if_e_196:
  br label %if_x_197
if_x_197:
  %r966 = load i64, ptr %r883
  %r967 = load ptr, ptr %r299
  %r968 = call i8 @bs_str_eq(ptr %r967, ptr @.str_324)
  %r969 = icmp ne i8 %r968, 0
  store i64 0, ptr %r970
  br i1 %r969, label %if_t_207, label %if_e_208
if_t_207:
  %r971 = load ptr, ptr %r15
  %r972 = call i8 @bs_str_eq(ptr %r971, ptr @.str_4)
  %r973 = icmp ne i8 %r972, 0
  %r974 = xor i1 %r973, true
  store i64 0, ptr %r975
  br i1 %r974, label %if_t_210, label %if_e_211
if_t_210:
  %r976 = load ptr, ptr %r15
  %r977 = call ptr @bs_fs_read(ptr %r976)
  %r978 = getelementptr inbounds i8, ptr %r977, i64 16
  %r979 = load i64, ptr %r978
  %r980 = icmp eq i64 %r979, 0
  br i1 %r980, label %coal_fb_213, label %coal_ok_214
coal_fb_213:
  store ptr @.str_4, ptr %r981
  br label %coal_end_215
coal_ok_214:
  %r982 = getelementptr inbounds i8, ptr %r977, i64 24
  %r983 = load i64, ptr %r982
  %r984 = inttoptr i64 %r983 to ptr
  store ptr %r984, ptr %r981
  br label %coal_end_215
coal_end_215:
  %r985 = load ptr, ptr %r981
  call void @bs_inc_rc(ptr %r985)
  %r986 = ptrtoint ptr %r985 to i64
  store i64 %r986, ptr %r975
  br label %if_x_212
if_e_211:
  %r987 = call ptr @bs_cli_read_stdin()
  %r988 = ptrtoint ptr %r987 to i64
  store i64 %r988, ptr %r975
  br label %if_x_212
if_x_212:
  %r989 = load i64, ptr %r975
  %r990 = inttoptr i64 %r989 to ptr
  store ptr %r990, ptr %r991
  call void @bs_inc_rc(ptr %r990)
  %r992 = load ptr, ptr %r3
  %r993 = load ptr, ptr %r991
  %r994 = load i1, ptr %r8
  %r995 = load i1, ptr %r9
  %r996 = load i1, ptr %r4
  %r997 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r992, ptr %r993, i1 %r994, i1 %r995, i1 %r996)
  %r998 = load ptr, ptr %r991
  call void @bs_dec_rc(ptr %r998)
  %r999 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r999)
  %r1000 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1000)
  %r1001 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1001)
  %r1002 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1002)
  ret i64 %r997
if_e_208:
  br label %if_x_209
if_x_209:
  %r1003 = load i64, ptr %r970
  %r1004 = load ptr, ptr %r299
  %r1005 = call i8 @bs_str_eq(ptr %r1004, ptr @.str_325)
  %r1006 = icmp ne i8 %r1005, 0
  store i64 0, ptr %r1007
  br i1 %r1006, label %if_t_216, label %if_e_217
if_t_216:
  %r1008 = load ptr, ptr %r3
  %r1009 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r1008, ptr @.str_4)
  store ptr %r1009, ptr %r1010
  store i64 0, ptr %r1011
  %r1012 = load ptr, ptr %r1010
  %r1013 = getelementptr inbounds i8, ptr %r1012, i64 12
  %r1014 = load i32, ptr %r1013
  %r1015 = zext i32 %r1014 to i64
  %r1016 = getelementptr inbounds i8, ptr %r1012, i64 24
  %r1017 = load ptr, ptr %r1016
  store i64 0, ptr %r1018
  br label %f_c_219
f_c_219:
  %r1020 = load i64, ptr %r1018
  %r1021 = icmp slt i64 %r1020, %r1015
  br i1 %r1021, label %f_b_220, label %f_e_222
f_b_220:
  %r1022 = getelementptr inbounds i64, ptr %r1017, i64 %r1020
  %r1023 = load i64, ptr %r1022
  %r1024 = inttoptr i64 %r1023 to ptr
  store ptr %r1024, ptr %r1019
  %r1025 = load ptr, ptr %r3
  %r1026 = load ptr, ptr %r1019
  %r1027 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1025, ptr %r1026)
  store ptr %r1027, ptr %r1028
  %r1029 = load ptr, ptr %r1028
  %r1030 = call ptr @bs_fs_read(ptr %r1029)
  %r1031 = getelementptr inbounds i8, ptr %r1030, i64 16
  %r1032 = load i64, ptr %r1031
  %r1033 = icmp eq i64 %r1032, 0
  br i1 %r1033, label %coal_fb_223, label %coal_ok_224
coal_fb_223:
  store ptr @.str_4, ptr %r1034
  br label %coal_end_225
coal_ok_224:
  %r1035 = getelementptr inbounds i8, ptr %r1030, i64 24
  %r1036 = load i64, ptr %r1035
  %r1037 = inttoptr i64 %r1036 to ptr
  store ptr %r1037, ptr %r1034
  br label %coal_end_225
coal_end_225:
  %r1038 = load ptr, ptr %r1034
  store ptr %r1038, ptr %r1039
  call void @bs_inc_rc(ptr %r1038)
  %r1040 = load ptr, ptr %r1039
  %r1041 = call ptr @bs_fn_core_editor_bs_format_bs_source(ptr %r1040)
  store ptr %r1041, ptr %r1042
  %r1043 = load ptr, ptr %r1042
  %r1044 = load ptr, ptr %r1039
  %r1045 = call i8 @bs_str_eq(ptr %r1043, ptr %r1044)
  %r1046 = icmp ne i8 %r1045, 0
  %r1047 = xor i1 %r1046, true
  store i64 0, ptr %r1048
  br i1 %r1047, label %if_t_226, label %if_e_227
if_t_226:
  %r1049 = load i64, ptr %r1011
  %r1050 = add i64 %r1049, 1
  store i64 %r1050, ptr %r1011
  %r1051 = load i1, ptr %r10
  %r1053 = xor i1 %r1051, true
  store i64 0, ptr %r1054
  br i1 %r1053, label %if_t_229, label %if_e_230
if_t_229:
  %r1055 = load ptr, ptr %r1028
  %r1056 = load ptr, ptr %r1042
  %r1057 = call ptr @bs_fs_write(ptr %r1055, ptr %r1056)
  store ptr %r1057, ptr %r1058
  %r1059 = load ptr, ptr %r1058
  call void @bs_dec_rc(ptr %r1059)
  store i64 0, ptr %r1054
  br label %if_x_231
if_e_230:
  br label %if_x_231
if_x_231:
  %r1060 = load i64, ptr %r1054
  store i64 %r1060, ptr %r1048
  br label %if_x_228
if_e_227:
  br label %if_x_228
if_x_228:
  %r1061 = load i64, ptr %r1048
  %r1062 = load ptr, ptr %r1042
  call void @bs_dec_rc(ptr %r1062)
  %r1063 = load ptr, ptr %r1039
  call void @bs_dec_rc(ptr %r1063)
  %r1064 = load ptr, ptr %r1028
  call void @bs_dec_rc(ptr %r1064)
  br label %f_s_221
f_s_221:
  %r1065 = add i64 %r1020, 1
  store i64 %r1065, ptr %r1018
  br label %f_c_219
f_e_222:
  %r1067 = load i1, ptr %r10
  store i1 %r1067, ptr %r1066
  br i1 %r1067, label %sc_rhs_232, label %sc_end_233
sc_rhs_232:
  %r1068 = load i64, ptr %r1011
  %r1069 = icmp sgt i64 %r1068, 0
  store i1 %r1069, ptr %r1066
  br label %sc_end_233
sc_end_233:
  %r1070 = load i1, ptr %r1066
  store i64 0, ptr %r1071
  br i1 %r1070, label %if_t_234, label %if_e_235
if_t_234:
  %r1072 = load i64, ptr %r1011
  %r1073 = call ptr @bs_int_to_str(i64 %r1072)
  %r1074 = call ptr @bs_str_concat(ptr %r1073, ptr @.str_326)
  call void @bs_cli_print(ptr %r1074)
  %r1075 = load ptr, ptr %r1010
  call void @bs_dec_rc(ptr %r1075)
  %r1076 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r1076)
  %r1077 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1077)
  %r1078 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1078)
  %r1079 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1079)
  ret i64 1
if_e_235:
  br label %if_x_236
if_x_236:
  %r1080 = load i64, ptr %r1071
  %r1081 = load i64, ptr %r1011
  %r1082 = call ptr @bs_int_to_str(i64 %r1081)
  %r1083 = call ptr @bs_str_concat(ptr @.str_327, ptr %r1082)
  %r1084 = call ptr @bs_str_concat(ptr %r1083, ptr @.str_328)
  call void @bs_cli_print(ptr %r1084)
  %r1085 = load ptr, ptr %r1010
  call void @bs_dec_rc(ptr %r1085)
  %r1086 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r1086)
  %r1087 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1087)
  %r1088 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1088)
  %r1089 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1089)
  ret i64 0
if_e_217:
  br label %if_x_218
if_x_218:
  %r1090 = load i64, ptr %r1007
  %r1091 = load ptr, ptr %r299
  %r1092 = call i8 @bs_str_eq(ptr %r1091, ptr @.str_329)
  %r1093 = icmp ne i8 %r1092, 0
  store i64 0, ptr %r1094
  br i1 %r1093, label %if_t_237, label %if_e_238
if_t_237:
  %r1095 = load ptr, ptr %r3
  %r1096 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1095, ptr @.str_51)
  %r1097 = call ptr @bs_fs_read(ptr %r1096)
  %r1098 = getelementptr inbounds i8, ptr %r1097, i64 16
  %r1099 = load i64, ptr %r1098
  %r1100 = icmp eq i64 %r1099, 0
  br i1 %r1100, label %coal_fb_240, label %coal_ok_241
coal_fb_240:
  store ptr @.str_4, ptr %r1101
  br label %coal_end_242
coal_ok_241:
  %r1102 = getelementptr inbounds i8, ptr %r1097, i64 24
  %r1103 = load i64, ptr %r1102
  %r1104 = inttoptr i64 %r1103 to ptr
  store ptr %r1104, ptr %r1101
  br label %coal_end_242
coal_end_242:
  %r1105 = load ptr, ptr %r1101
  store ptr %r1105, ptr %r1106
  call void @bs_inc_rc(ptr %r1105)
  %r1107 = load ptr, ptr %r1106
  %r1108 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1107)
  store ptr %r1108, ptr %r1109
  %r1110 = load ptr, ptr %r3
  %r1111 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r1110)
  store ptr %r1111, ptr %r1112
  %r1113 = load ptr, ptr %r1109
  %r1114 = load ptr, ptr %r1112
  %r1115 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r1113, ptr %r1114)
  store ptr %r1115, ptr %r1116
  %r1117 = load ptr, ptr %r1116
  %r1118 = getelementptr inbounds i8, ptr %r1117, i64 12
  %r1119 = load i32, ptr %r1118
  %r1120 = zext i32 %r1119 to i64
  %r1121 = icmp sgt i64 %r1120, 0
  store i64 0, ptr %r1122
  br i1 %r1121, label %if_t_243, label %if_e_244
if_t_243:
  %r1123 = load i1, ptr %r4
  store i64 0, ptr %r1124
  br i1 %r1123, label %if_t_246, label %if_e_247
if_t_246:
  %r1125 = load ptr, ptr %r1116
  %r1126 = getelementptr inbounds i8, ptr %r1125, i64 12
  %r1127 = load i32, ptr %r1126
  %r1128 = zext i32 %r1127 to i64
  %r1129 = call ptr @bs_int_to_str(i64 %r1128)
  %r1130 = call ptr @bs_str_concat(ptr @.str_330, ptr %r1129)
  %r1131 = call ptr @bs_str_concat(ptr %r1130, ptr @.str_138)
  call void @bs_cli_print(ptr %r1131)
  store i64 0, ptr %r1124
  br label %if_x_248
if_e_247:
  %r1132 = load ptr, ptr %r1116
  %r1133 = getelementptr inbounds i8, ptr %r1132, i64 12
  %r1134 = load i32, ptr %r1133
  %r1135 = zext i32 %r1134 to i64
  %r1136 = getelementptr inbounds i8, ptr %r1132, i64 24
  %r1137 = load ptr, ptr %r1136
  store i64 0, ptr %r1138
  br label %f_c_249
f_c_249:
  %r1140 = load i64, ptr %r1138
  %r1141 = icmp slt i64 %r1140, %r1135
  br i1 %r1141, label %f_b_250, label %f_e_252
f_b_250:
  %r1142 = getelementptr inbounds i64, ptr %r1137, i64 %r1140
  %r1143 = load i64, ptr %r1142
  %r1144 = inttoptr i64 %r1143 to ptr
  store ptr %r1144, ptr %r1139
  %r1145 = load ptr, ptr %r1139
  %r1146 = call ptr @bs_str_concat(ptr @.str_118, ptr %r1145)
  call void @bs_cli_print(ptr %r1146)
  br label %f_s_251
f_s_251:
  %r1147 = add i64 %r1140, 1
  store i64 %r1147, ptr %r1138
  br label %f_c_249
f_e_252:
  store i64 0, ptr %r1124
  br label %if_x_248
if_x_248:
  %r1148 = load i64, ptr %r1124
  %r1149 = load ptr, ptr %r1116
  call void @bs_dec_rc(ptr %r1149)
  %r1150 = load ptr, ptr %r1112
  call void @bs_dec_rc(ptr %r1150)
  %r1151 = load ptr, ptr %r1109
  call void @bs_dec_rc(ptr %r1151)
  %r1152 = load ptr, ptr %r1106
  call void @bs_dec_rc(ptr %r1152)
  %r1153 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r1153)
  %r1154 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1154)
  %r1155 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1155)
  %r1156 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1156)
  ret i64 1
if_e_244:
  br label %if_x_245
if_x_245:
  %r1157 = load i64, ptr %r1122
  %r1158 = load ptr, ptr %r1112
  %r1159 = getelementptr inbounds i8, ptr %r1158, i64 12
  %r1160 = load i32, ptr %r1159
  %r1161 = zext i32 %r1160 to i64
  store i64 %r1161, ptr %r1162
  %r1163 = load i1, ptr %r4
  store i64 0, ptr %r1164
  br i1 %r1163, label %if_t_253, label %if_e_254
if_t_253:
  %r1165 = load i64, ptr %r1162
  %r1166 = call ptr @bs_int_to_str(i64 %r1165)
  %r1167 = call ptr @bs_str_concat(ptr @.str_331, ptr %r1166)
  %r1168 = call ptr @bs_str_concat(ptr %r1167, ptr @.str_332)
  call void @bs_cli_print(ptr %r1168)
  store i64 0, ptr %r1164
  br label %if_x_255
if_e_254:
  %r1169 = load i64, ptr %r1162
  %r1170 = call ptr @bs_int_to_str(i64 %r1169)
  %r1171 = call ptr @bs_str_concat(ptr @.str_333, ptr %r1170)
  %r1172 = call ptr @bs_str_concat(ptr %r1171, ptr @.str_334)
  call void @bs_cli_print(ptr %r1172)
  store i64 0, ptr %r1164
  br label %if_x_255
if_x_255:
  %r1173 = load i64, ptr %r1164
  %r1174 = load ptr, ptr %r1116
  call void @bs_dec_rc(ptr %r1174)
  %r1175 = load ptr, ptr %r1112
  call void @bs_dec_rc(ptr %r1175)
  %r1176 = load ptr, ptr %r1109
  call void @bs_dec_rc(ptr %r1176)
  %r1177 = load ptr, ptr %r1106
  call void @bs_dec_rc(ptr %r1177)
  %r1178 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r1178)
  %r1179 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1179)
  %r1180 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1180)
  %r1181 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1181)
  ret i64 0
if_e_238:
  br label %if_x_239
if_x_239:
  %r1182 = load i64, ptr %r1094
  %r1183 = load ptr, ptr %r299
  %r1184 = call i8 @bs_str_eq(ptr %r1183, ptr @.str_335)
  %r1185 = icmp ne i8 %r1184, 0
  store i64 0, ptr %r1186
  br i1 %r1185, label %if_t_256, label %if_e_257
if_t_256:
  %r1187 = load ptr, ptr %r18
  %r1188 = getelementptr inbounds i8, ptr %r1187, i64 12
  %r1189 = load i32, ptr %r1188
  %r1190 = zext i32 %r1189 to i64
  %r1191 = icmp sgt i64 %r1190, 1
  store i64 0, ptr %r1192
  br i1 %r1191, label %if_t_259, label %if_e_260
if_t_259:
  %r1193 = load ptr, ptr %r18
  %r1194 = getelementptr inbounds i8, ptr %r1193, i64 24
  %r1195 = load ptr, ptr %r1194
  %r1196 = getelementptr inbounds i64, ptr %r1195, i64 1
  %r1197 = load i64, ptr %r1196
  %r1198 = inttoptr i64 %r1197 to ptr
  call void @bs_inc_rc(ptr %r1198)
  %r1199 = ptrtoint ptr %r1198 to i64
  store i64 %r1199, ptr %r1192
  br label %if_x_261
if_e_260:
  %r1200 = ptrtoint ptr @.str_4 to i64
  store i64 %r1200, ptr %r1192
  br label %if_x_261
if_x_261:
  %r1201 = load i64, ptr %r1192
  %r1202 = inttoptr i64 %r1201 to ptr
  store ptr %r1202, ptr %r1203
  call void @bs_inc_rc(ptr %r1202)
  %r1204 = load ptr, ptr %r3
  %r1205 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1204, ptr @.str_336)
  store ptr %r1205, ptr %r1206
  %r1207 = load ptr, ptr %r1206
  %r1208 = call ptr @bs_fs_read_bytes(ptr %r1207)
  %r1209 = getelementptr inbounds i8, ptr %r1208, i64 16
  %r1210 = load i64, ptr %r1209
  %r1211 = icmp eq i64 %r1210, 0
  br i1 %r1211, label %coal_fb_262, label %coal_ok_263
coal_fb_262:
  %r1213 = trunc i64 0 to i32
  %r1214 = call ptr @bs_alloc(i32 2, i32 %r1213, i64 0)
  store ptr %r1214, ptr %r1212
  br label %coal_end_264
coal_ok_263:
  %r1215 = getelementptr inbounds i8, ptr %r1208, i64 24
  %r1216 = load i64, ptr %r1215
  %r1217 = inttoptr i64 %r1216 to ptr
  store ptr %r1217, ptr %r1212
  br label %coal_end_264
coal_end_264:
  %r1218 = load ptr, ptr %r1212
  store ptr %r1218, ptr %r1219
  call void @bs_inc_rc(ptr %r1218)
  %r1220 = load ptr, ptr %r1219
  %r1221 = getelementptr inbounds i8, ptr %r1220, i64 12
  %r1222 = load i32, ptr %r1221
  %r1223 = zext i32 %r1222 to i64
  %r1224 = icmp slt i64 %r1223, 4
  store i64 0, ptr %r1225
  br i1 %r1224, label %if_t_265, label %if_e_266
if_t_265:
  %r1226 = load ptr, ptr %r3
  %r1227 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r1226)
  store ptr %r1227, ptr %r1228
  %r1229 = load ptr, ptr %r1228
  %r1230 = call ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr %r1229)
  store ptr %r1230, ptr %r1219
  %r1231 = load ptr, ptr %r3
  %r1232 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1231, ptr @.str_6)
  %r1233 = call ptr @bs_fs_mkdir(ptr %r1232)
  store ptr %r1233, ptr %r1234
  %r1235 = load ptr, ptr %r1206
  %r1236 = load ptr, ptr %r1219
  %r1237 = call ptr @bs_fs_write_bytes(ptr %r1235, ptr %r1236)
  store ptr %r1237, ptr %r1238
  %r1239 = load ptr, ptr %r1238
  call void @bs_dec_rc(ptr %r1239)
  %r1240 = load ptr, ptr %r1234
  call void @bs_dec_rc(ptr %r1240)
  %r1241 = load ptr, ptr %r1228
  call void @bs_dec_rc(ptr %r1241)
  store i64 0, ptr %r1225
  br label %if_x_267
if_e_266:
  br label %if_x_267
if_x_267:
  %r1242 = load i64, ptr %r1225
  %r1243 = load ptr, ptr %r1219
  %r1244 = load ptr, ptr %r1203
  %r1245 = call ptr @bs_fn_core_bsc_index_bs_search_index_bsc(ptr %r1243, ptr %r1244)
  store ptr %r1245, ptr %r1246
  %r1247 = load ptr, ptr %r1246
  %r1248 = getelementptr inbounds i8, ptr %r1247, i64 12
  %r1249 = load i32, ptr %r1248
  %r1250 = zext i32 %r1249 to i64
  store i64 %r1250, ptr %r1251
  %r1252 = load ptr, ptr %r1219
  %r1253 = getelementptr inbounds i8, ptr %r1252, i64 12
  %r1254 = load i32, ptr %r1253
  %r1255 = zext i32 %r1254 to i64
  store i64 %r1255, ptr %r1256
  %r1257 = load i1, ptr %r4
  store i64 0, ptr %r1258
  br i1 %r1257, label %if_t_268, label %if_e_269
if_t_268:
  %r1259 = load ptr, ptr %r1246
  %r1260 = call ptr @bs_list_join(ptr %r1259, ptr @.str_35)
  %r1261 = call ptr @bs_json_escape(ptr %r1260)
  store ptr %r1261, ptr %r1262
  %r1263 = load i64, ptr %r1251
  %r1264 = call ptr @bs_int_to_str(i64 %r1263)
  %r1265 = call ptr @bs_str_concat(ptr @.str_337, ptr %r1264)
  %r1266 = call ptr @bs_str_concat(ptr %r1265, ptr @.str_338)
  %r1267 = load i64, ptr %r1256
  %r1268 = call ptr @bs_int_to_str(i64 %r1267)
  %r1269 = call ptr @bs_str_concat(ptr %r1266, ptr %r1268)
  %r1270 = call ptr @bs_str_concat(ptr %r1269, ptr @.str_339)
  %r1271 = load ptr, ptr %r1262
  %r1272 = call ptr @bs_str_concat(ptr %r1270, ptr %r1271)
  %r1273 = call ptr @bs_str_concat(ptr %r1272, ptr @.str_201)
  call void @bs_cli_print(ptr %r1273)
  %r1274 = load ptr, ptr %r1262
  call void @bs_dec_rc(ptr %r1274)
  store i64 0, ptr %r1258
  br label %if_x_270
if_e_269:
  %r1275 = load ptr, ptr %r1203
  %r1276 = call ptr @bs_str_concat(ptr @.str_340, ptr %r1275)
  %r1277 = call ptr @bs_str_concat(ptr %r1276, ptr @.str_341)
  %r1278 = load i64, ptr %r1251
  %r1279 = call ptr @bs_int_to_str(i64 %r1278)
  %r1280 = call ptr @bs_str_concat(ptr %r1277, ptr %r1279)
  %r1281 = call ptr @bs_str_concat(ptr %r1280, ptr @.str_342)
  %r1282 = load i64, ptr %r1256
  %r1283 = call ptr @bs_int_to_str(i64 %r1282)
  %r1284 = call ptr @bs_str_concat(ptr %r1281, ptr %r1283)
  %r1285 = call ptr @bs_str_concat(ptr %r1284, ptr @.str_343)
  call void @bs_cli_print(ptr %r1285)
  %r1286 = load ptr, ptr %r1246
  %r1287 = getelementptr inbounds i8, ptr %r1286, i64 12
  %r1288 = load i32, ptr %r1287
  %r1289 = zext i32 %r1288 to i64
  %r1290 = getelementptr inbounds i8, ptr %r1286, i64 24
  %r1291 = load ptr, ptr %r1290
  store i64 0, ptr %r1292
  br label %f_c_271
f_c_271:
  %r1294 = load i64, ptr %r1292
  %r1295 = icmp slt i64 %r1294, %r1289
  br i1 %r1295, label %f_b_272, label %f_e_274
f_b_272:
  %r1296 = getelementptr inbounds i64, ptr %r1291, i64 %r1294
  %r1297 = load i64, ptr %r1296
  %r1298 = inttoptr i64 %r1297 to ptr
  store ptr %r1298, ptr %r1293
  %r1299 = load ptr, ptr %r1293
  %r1300 = call ptr @bs_str_concat(ptr @.str_251, ptr %r1299)
  call void @bs_cli_print(ptr %r1300)
  br label %f_s_273
f_s_273:
  %r1301 = add i64 %r1294, 1
  store i64 %r1301, ptr %r1292
  br label %f_c_271
f_e_274:
  store i64 0, ptr %r1258
  br label %if_x_270
if_x_270:
  %r1302 = load i64, ptr %r1258
  %r1303 = load ptr, ptr %r1246
  call void @bs_dec_rc(ptr %r1303)
  %r1304 = load ptr, ptr %r1219
  call void @bs_dec_rc(ptr %r1304)
  %r1305 = load ptr, ptr %r1206
  call void @bs_dec_rc(ptr %r1305)
  %r1306 = load ptr, ptr %r1203
  call void @bs_dec_rc(ptr %r1306)
  %r1307 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r1307)
  %r1308 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1308)
  %r1309 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1309)
  %r1310 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1310)
  ret i64 0
if_e_257:
  br label %if_x_258
if_x_258:
  %r1311 = load i64, ptr %r1186
  %r1312 = load ptr, ptr %r299
  %r1313 = call i8 @bs_str_eq(ptr %r1312, ptr @.str_344)
  %r1314 = icmp ne i8 %r1313, 0
  store i64 0, ptr %r1315
  br i1 %r1314, label %if_t_275, label %if_e_276
if_t_275:
  %r1316 = load ptr, ptr %r3
  %r1317 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1316, ptr @.str_51)
  %r1318 = call ptr @bs_fs_read(ptr %r1317)
  %r1319 = getelementptr inbounds i8, ptr %r1318, i64 16
  %r1320 = load i64, ptr %r1319
  %r1321 = icmp eq i64 %r1320, 0
  br i1 %r1321, label %coal_fb_278, label %coal_ok_279
coal_fb_278:
  store ptr @.str_4, ptr %r1322
  br label %coal_end_280
coal_ok_279:
  %r1323 = getelementptr inbounds i8, ptr %r1318, i64 24
  %r1324 = load i64, ptr %r1323
  %r1325 = inttoptr i64 %r1324 to ptr
  store ptr %r1325, ptr %r1322
  br label %coal_end_280
coal_end_280:
  %r1326 = load ptr, ptr %r1322
  store ptr %r1326, ptr %r1327
  call void @bs_inc_rc(ptr %r1326)
  %r1328 = load ptr, ptr %r1327
  %r1329 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1328)
  store ptr %r1329, ptr %r1330
  %r1331 = load ptr, ptr %r18
  %r1332 = getelementptr inbounds i8, ptr %r1331, i64 12
  %r1333 = load i32, ptr %r1332
  %r1334 = zext i32 %r1333 to i64
  %r1335 = icmp sgt i64 %r1334, 1
  store i64 0, ptr %r1336
  br i1 %r1335, label %if_t_281, label %if_e_282
if_t_281:
  %r1337 = load ptr, ptr %r18
  %r1338 = getelementptr inbounds i8, ptr %r1337, i64 24
  %r1339 = load ptr, ptr %r1338
  %r1340 = getelementptr inbounds i64, ptr %r1339, i64 1
  %r1341 = load i64, ptr %r1340
  %r1342 = inttoptr i64 %r1341 to ptr
  call void @bs_inc_rc(ptr %r1342)
  %r1343 = ptrtoint ptr %r1342 to i64
  store i64 %r1343, ptr %r1336
  br label %if_x_283
if_e_282:
  %r1344 = load ptr, ptr %r3
  %r1345 = load ptr, ptr %r1330
  %r1346 = getelementptr inbounds i8, ptr %r1345, i64 16
  %r1347 = load ptr, ptr %r1346
  %r1348 = call ptr @bs_str_concat(ptr @.str_196, ptr %r1347)
  %r1349 = call ptr @bs_str_concat(ptr %r1348, ptr @.str_345)
  %r1350 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1344, ptr %r1349)
  %r1351 = ptrtoint ptr %r1350 to i64
  store i64 %r1351, ptr %r1336
  br label %if_x_283
if_x_283:
  %r1352 = load i64, ptr %r1336
  %r1353 = inttoptr i64 %r1352 to ptr
  store ptr %r1353, ptr %r1354
  call void @bs_inc_rc(ptr %r1353)
  %r1355 = load ptr, ptr %r3
  %r1356 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r1355)
  store ptr %r1356, ptr %r1357
  %r1358 = load ptr, ptr %r1327
  %r1359 = call i8 @bs_str_eq(ptr %r1358, ptr @.str_4)
  %r1360 = icmp ne i8 %r1359, 0
  %r1361 = xor i1 %r1360, true
  store i64 0, ptr %r1362
  br i1 %r1361, label %if_t_284, label %if_e_285
if_t_284:
  %r1363 = load ptr, ptr %r1357
  %r1364 = load ptr, ptr %r1327
  call void @bs_inc_rc(ptr %r1364)
  %r1365 = ptrtoint ptr %r1364 to i64
  %r1366 = call ptr @bs_map_set_mut(ptr %r1363, ptr @.str_51, i64 %r1365)
  store ptr %r1366, ptr %r1357
  store i64 0, ptr %r1362
  br label %if_x_286
if_e_285:
  br label %if_x_286
if_x_286:
  %r1367 = load i64, ptr %r1362
  store i64 0, ptr %r1368
  %r1369 = load ptr, ptr %r1357
  %r1370 = call ptr @bs_map_keys(ptr %r1369)
  %r1371 = getelementptr inbounds i8, ptr %r1370, i64 12
  %r1372 = load i32, ptr %r1371
  %r1373 = zext i32 %r1372 to i64
  %r1374 = getelementptr inbounds i8, ptr %r1370, i64 24
  %r1375 = load ptr, ptr %r1374
  store i64 0, ptr %r1376
  br label %f_c_287
f_c_287:
  %r1378 = load i64, ptr %r1376
  %r1379 = icmp slt i64 %r1378, %r1373
  br i1 %r1379, label %f_b_288, label %f_e_290
f_b_288:
  %r1380 = getelementptr inbounds i64, ptr %r1375, i64 %r1378
  %r1381 = load i64, ptr %r1380
  %r1382 = inttoptr i64 %r1381 to ptr
  store ptr %r1382, ptr %r1377
  %r1383 = load ptr, ptr %r1357
  %r1384 = load ptr, ptr %r1377
  %r1385 = call ptr @bs_map_get(ptr %r1383, ptr %r1384)
  %r1386 = getelementptr inbounds i8, ptr %r1385, i64 16
  %r1387 = load i64, ptr %r1386
  %r1388 = icmp eq i64 %r1387, 0
  br i1 %r1388, label %coal_fb_291, label %coal_ok_292
coal_fb_291:
  store ptr @.str_4, ptr %r1389
  br label %coal_end_293
coal_ok_292:
  %r1390 = getelementptr inbounds i8, ptr %r1385, i64 24
  %r1391 = load i64, ptr %r1390
  %r1392 = inttoptr i64 %r1391 to ptr
  store ptr %r1392, ptr %r1389
  br label %coal_end_293
coal_end_293:
  %r1393 = load ptr, ptr %r1389
  store ptr %r1393, ptr %r1394
  call void @bs_inc_rc(ptr %r1393)
  %r1395 = load i64, ptr %r1368
  %r1396 = load ptr, ptr %r1394
  %r1397 = getelementptr inbounds i8, ptr %r1396, i64 12
  %r1398 = load i32, ptr %r1397
  %r1399 = zext i32 %r1398 to i64
  %r1400 = add i64 %r1395, %r1399
  store i64 %r1400, ptr %r1368
  %r1401 = load ptr, ptr %r1394
  call void @bs_dec_rc(ptr %r1401)
  br label %f_s_289
f_s_289:
  %r1402 = add i64 %r1378, 1
  store i64 %r1402, ptr %r1376
  br label %f_c_287
f_e_290:
  %r1403 = load ptr, ptr %r1357
  %r1404 = call ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr %r1403)
  store ptr %r1404, ptr %r1405
  %r1406 = load ptr, ptr %r3
  %r1407 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1406, ptr @.str_7)
  %r1408 = call ptr @bs_fs_mkdir(ptr %r1407)
  store ptr %r1408, ptr %r1409
  %r1410 = load ptr, ptr %r1354
  %r1411 = load ptr, ptr %r1405
  %r1412 = call ptr @bs_fs_write_bytes(ptr %r1410, ptr %r1411)
  store ptr %r1412, ptr %r1413
  %r1414 = load ptr, ptr %r1405
  %r1415 = getelementptr inbounds i8, ptr %r1414, i64 12
  %r1416 = load i32, ptr %r1415
  %r1417 = zext i32 %r1416 to i64
  store i64 %r1417, ptr %r1418
  %r1419 = load ptr, ptr %r1357
  %r1420 = call i64 @bs_map_len(ptr %r1419)
  store i64 %r1420, ptr %r1421
  %r1422 = load i64, ptr %r1368
  %r1423 = icmp sgt i64 %r1422, 0
  store i64 0, ptr %r1424
  br i1 %r1423, label %if_t_294, label %if_e_295
if_t_294:
  %r1425 = load i64, ptr %r1418
  %r1426 = mul i64 %r1425, 100
  %r1427 = load i64, ptr %r1368
  %r1428 = sdiv i64 %r1426, %r1427
  store i64 %r1428, ptr %r1424
  br label %if_x_296
if_e_295:
  store i64 100, ptr %r1424
  br label %if_x_296
if_x_296:
  %r1429 = load i64, ptr %r1424
  store i64 %r1429, ptr %r1430
  %r1431 = load i64, ptr %r1421
  %r1432 = call ptr @bs_int_to_str(i64 %r1431)
  %r1433 = call ptr @bs_str_concat(ptr @.str_346, ptr %r1432)
  %r1434 = call ptr @bs_str_concat(ptr %r1433, ptr @.str_347)
  %r1435 = load ptr, ptr %r1354
  %r1436 = call ptr @bs_str_concat(ptr %r1434, ptr %r1435)
  %r1437 = call ptr @bs_str_concat(ptr %r1436, ptr @.str_169)
  %r1438 = load i64, ptr %r1368
  %r1439 = call ptr @bs_int_to_str(i64 %r1438)
  %r1440 = call ptr @bs_str_concat(ptr %r1437, ptr %r1439)
  %r1441 = call ptr @bs_str_concat(ptr %r1440, ptr @.str_348)
  %r1442 = load i64, ptr %r1418
  %r1443 = call ptr @bs_int_to_str(i64 %r1442)
  %r1444 = call ptr @bs_str_concat(ptr %r1441, ptr %r1443)
  %r1445 = call ptr @bs_str_concat(ptr %r1444, ptr @.str_349)
  %r1446 = load i64, ptr %r1430
  %r1447 = call ptr @bs_int_to_str(i64 %r1446)
  %r1448 = call ptr @bs_str_concat(ptr %r1445, ptr %r1447)
  %r1449 = call ptr @bs_str_concat(ptr %r1448, ptr @.str_350)
  call void @bs_cli_print(ptr %r1449)
  %r1450 = load ptr, ptr %r1413
  call void @bs_dec_rc(ptr %r1450)
  %r1451 = load ptr, ptr %r1409
  call void @bs_dec_rc(ptr %r1451)
  %r1452 = load ptr, ptr %r1405
  call void @bs_dec_rc(ptr %r1452)
  %r1453 = load ptr, ptr %r1357
  call void @bs_dec_rc(ptr %r1453)
  %r1454 = load ptr, ptr %r1354
  call void @bs_dec_rc(ptr %r1454)
  %r1455 = load ptr, ptr %r1330
  call void @bs_dec_rc(ptr %r1455)
  %r1456 = load ptr, ptr %r1327
  call void @bs_dec_rc(ptr %r1456)
  %r1457 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r1457)
  %r1458 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1458)
  %r1459 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1459)
  %r1460 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1460)
  ret i64 0
if_e_276:
  br label %if_x_277
if_x_277:
  %r1461 = load i64, ptr %r1315
  %r1462 = load ptr, ptr %r299
  %r1463 = call i8 @bs_str_eq(ptr %r1462, ptr @.str_351)
  %r1464 = icmp ne i8 %r1463, 0
  store i64 0, ptr %r1465
  br i1 %r1464, label %if_t_297, label %if_e_298
if_t_297:
  %r1466 = load ptr, ptr %r18
  %r1467 = getelementptr inbounds i8, ptr %r1466, i64 12
  %r1468 = load i32, ptr %r1467
  %r1469 = zext i32 %r1468 to i64
  %r1470 = icmp sgt i64 %r1469, 1
  store i64 0, ptr %r1471
  br i1 %r1470, label %if_t_300, label %if_e_301
if_t_300:
  %r1472 = load ptr, ptr %r18
  %r1473 = getelementptr inbounds i8, ptr %r1472, i64 24
  %r1474 = load ptr, ptr %r1473
  %r1475 = getelementptr inbounds i64, ptr %r1474, i64 1
  %r1476 = load i64, ptr %r1475
  %r1477 = inttoptr i64 %r1476 to ptr
  call void @bs_inc_rc(ptr %r1477)
  %r1478 = ptrtoint ptr %r1477 to i64
  store i64 %r1478, ptr %r1471
  br label %if_x_302
if_e_301:
  %r1479 = ptrtoint ptr @.str_4 to i64
  store i64 %r1479, ptr %r1471
  br label %if_x_302
if_x_302:
  %r1480 = load i64, ptr %r1471
  %r1481 = inttoptr i64 %r1480 to ptr
  store ptr %r1481, ptr %r1482
  call void @bs_inc_rc(ptr %r1481)
  %r1483 = load ptr, ptr %r18
  %r1484 = getelementptr inbounds i8, ptr %r1483, i64 12
  %r1485 = load i32, ptr %r1484
  %r1486 = zext i32 %r1485 to i64
  %r1487 = icmp sgt i64 %r1486, 2
  store i64 0, ptr %r1488
  br i1 %r1487, label %if_t_303, label %if_e_304
if_t_303:
  %r1489 = load ptr, ptr %r18
  %r1490 = getelementptr inbounds i8, ptr %r1489, i64 24
  %r1491 = load ptr, ptr %r1490
  %r1492 = getelementptr inbounds i64, ptr %r1491, i64 2
  %r1493 = load i64, ptr %r1492
  %r1494 = inttoptr i64 %r1493 to ptr
  call void @bs_inc_rc(ptr %r1494)
  %r1495 = ptrtoint ptr %r1494 to i64
  store i64 %r1495, ptr %r1488
  br label %if_x_305
if_e_304:
  %r1496 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r1496)
  %r1497 = ptrtoint ptr %r1496 to i64
  store i64 %r1497, ptr %r1488
  br label %if_x_305
if_x_305:
  %r1498 = load i64, ptr %r1488
  %r1499 = inttoptr i64 %r1498 to ptr
  store ptr %r1499, ptr %r1500
  call void @bs_inc_rc(ptr %r1499)
  %r1501 = load ptr, ptr %r1482
  %r1502 = call ptr @bs_fs_read_bytes(ptr %r1501)
  %r1503 = getelementptr inbounds i8, ptr %r1502, i64 16
  %r1504 = load i64, ptr %r1503
  %r1505 = icmp eq i64 %r1504, 0
  br i1 %r1505, label %coal_fb_306, label %coal_ok_307
coal_fb_306:
  %r1507 = trunc i64 0 to i32
  %r1508 = call ptr @bs_alloc(i32 2, i32 %r1507, i64 0)
  store ptr %r1508, ptr %r1506
  br label %coal_end_308
coal_ok_307:
  %r1509 = getelementptr inbounds i8, ptr %r1502, i64 24
  %r1510 = load i64, ptr %r1509
  %r1511 = inttoptr i64 %r1510 to ptr
  store ptr %r1511, ptr %r1506
  br label %coal_end_308
coal_end_308:
  %r1512 = load ptr, ptr %r1506
  store ptr %r1512, ptr %r1513
  call void @bs_inc_rc(ptr %r1512)
  %r1514 = load ptr, ptr %r1513
  %r1515 = call ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr %r1514)
  store ptr %r1515, ptr %r1516
  %r1517 = load ptr, ptr %r1516
  %r1518 = call ptr @bs_map_keys(ptr %r1517)
  store ptr %r1518, ptr %r1519
  %r1520 = load ptr, ptr %r1519
  %r1521 = getelementptr inbounds i8, ptr %r1520, i64 12
  %r1522 = load i32, ptr %r1521
  %r1523 = zext i32 %r1522 to i64
  %r1524 = getelementptr inbounds i8, ptr %r1520, i64 24
  %r1525 = load ptr, ptr %r1524
  store i64 0, ptr %r1526
  br label %f_c_309
f_c_309:
  %r1528 = load i64, ptr %r1526
  %r1529 = icmp slt i64 %r1528, %r1523
  br i1 %r1529, label %f_b_310, label %f_e_312
f_b_310:
  %r1530 = getelementptr inbounds i64, ptr %r1525, i64 %r1528
  %r1531 = load i64, ptr %r1530
  %r1532 = inttoptr i64 %r1531 to ptr
  store ptr %r1532, ptr %r1527
  %r1533 = load ptr, ptr %r1516
  %r1534 = load ptr, ptr %r1527
  %r1535 = call ptr @bs_map_get(ptr %r1533, ptr %r1534)
  %r1536 = getelementptr inbounds i8, ptr %r1535, i64 16
  %r1537 = load i64, ptr %r1536
  %r1538 = icmp eq i64 %r1537, 0
  br i1 %r1538, label %coal_fb_313, label %coal_ok_314
coal_fb_313:
  store ptr @.str_4, ptr %r1539
  br label %coal_end_315
coal_ok_314:
  %r1540 = getelementptr inbounds i8, ptr %r1535, i64 24
  %r1541 = load i64, ptr %r1540
  %r1542 = inttoptr i64 %r1541 to ptr
  store ptr %r1542, ptr %r1539
  br label %coal_end_315
coal_end_315:
  %r1543 = load ptr, ptr %r1539
  store ptr %r1543, ptr %r1544
  call void @bs_inc_rc(ptr %r1543)
  %r1545 = load ptr, ptr %r1500
  %r1546 = load ptr, ptr %r1527
  %r1547 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1545, ptr %r1546)
  %r1548 = load ptr, ptr %r1544
  %r1549 = call ptr @bs_fs_write(ptr %r1547, ptr %r1548)
  store ptr %r1549, ptr %r1550
  %r1551 = load ptr, ptr %r1550
  call void @bs_dec_rc(ptr %r1551)
  %r1552 = load ptr, ptr %r1544
  call void @bs_dec_rc(ptr %r1552)
  br label %f_s_311
f_s_311:
  %r1553 = add i64 %r1528, 1
  store i64 %r1553, ptr %r1526
  br label %f_c_309
f_e_312:
  %r1554 = load ptr, ptr %r1519
  %r1555 = getelementptr inbounds i8, ptr %r1554, i64 12
  %r1556 = load i32, ptr %r1555
  %r1557 = zext i32 %r1556 to i64
  store i64 %r1557, ptr %r1558
  %r1559 = load i64, ptr %r1558
  %r1560 = call ptr @bs_int_to_str(i64 %r1559)
  %r1561 = call ptr @bs_str_concat(ptr @.str_352, ptr %r1560)
  %r1562 = call ptr @bs_str_concat(ptr %r1561, ptr @.str_353)
  %r1563 = load ptr, ptr %r1482
  %r1564 = call ptr @bs_str_concat(ptr %r1562, ptr %r1563)
  %r1565 = call ptr @bs_str_concat(ptr %r1564, ptr @.str_252)
  %r1566 = load ptr, ptr %r1500
  %r1567 = call ptr @bs_str_concat(ptr %r1565, ptr %r1566)
  call void @bs_cli_print(ptr %r1567)
  %r1568 = load ptr, ptr %r1519
  call void @bs_dec_rc(ptr %r1568)
  %r1569 = load ptr, ptr %r1516
  call void @bs_dec_rc(ptr %r1569)
  %r1570 = load ptr, ptr %r1513
  call void @bs_dec_rc(ptr %r1570)
  %r1571 = load ptr, ptr %r1500
  call void @bs_dec_rc(ptr %r1571)
  %r1572 = load ptr, ptr %r1482
  call void @bs_dec_rc(ptr %r1572)
  %r1573 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r1573)
  %r1574 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1574)
  %r1575 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1575)
  %r1576 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1576)
  ret i64 0
if_e_298:
  br label %if_x_299
if_x_299:
  %r1577 = load i64, ptr %r1465
  %r1578 = load ptr, ptr %r299
  %r1579 = call i8 @bs_str_eq(ptr %r1578, ptr @.str_354)
  %r1580 = icmp ne i8 %r1579, 0
  store i64 0, ptr %r1581
  br i1 %r1580, label %if_t_316, label %if_e_317
if_t_316:
  %r1582 = load ptr, ptr %r18
  %r1583 = getelementptr inbounds i8, ptr %r1582, i64 12
  %r1584 = load i32, ptr %r1583
  %r1585 = zext i32 %r1584 to i64
  %r1586 = icmp sgt i64 %r1585, 1
  store i64 0, ptr %r1587
  br i1 %r1586, label %if_t_319, label %if_e_320
if_t_319:
  %r1588 = load ptr, ptr %r18
  %r1589 = getelementptr inbounds i8, ptr %r1588, i64 24
  %r1590 = load ptr, ptr %r1589
  %r1591 = getelementptr inbounds i64, ptr %r1590, i64 1
  %r1592 = load i64, ptr %r1591
  %r1593 = inttoptr i64 %r1592 to ptr
  call void @bs_inc_rc(ptr %r1593)
  %r1594 = ptrtoint ptr %r1593 to i64
  store i64 %r1594, ptr %r1587
  br label %if_x_321
if_e_320:
  %r1595 = ptrtoint ptr @.str_4 to i64
  store i64 %r1595, ptr %r1587
  br label %if_x_321
if_x_321:
  %r1596 = load i64, ptr %r1587
  %r1597 = inttoptr i64 %r1596 to ptr
  store ptr %r1597, ptr %r1598
  call void @bs_inc_rc(ptr %r1597)
  %r1599 = load ptr, ptr %r18
  %r1600 = getelementptr inbounds i8, ptr %r1599, i64 12
  %r1601 = load i32, ptr %r1600
  %r1602 = zext i32 %r1601 to i64
  %r1603 = icmp sgt i64 %r1602, 2
  store i64 0, ptr %r1604
  br i1 %r1603, label %if_t_322, label %if_e_323
if_t_322:
  %r1605 = load ptr, ptr %r18
  %r1606 = getelementptr inbounds i8, ptr %r1605, i64 24
  %r1607 = load ptr, ptr %r1606
  %r1608 = getelementptr inbounds i64, ptr %r1607, i64 2
  %r1609 = load i64, ptr %r1608
  %r1610 = inttoptr i64 %r1609 to ptr
  call void @bs_inc_rc(ptr %r1610)
  %r1611 = ptrtoint ptr %r1610 to i64
  store i64 %r1611, ptr %r1604
  br label %if_x_324
if_e_323:
  %r1612 = load ptr, ptr %r3
  %r1613 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1612, ptr @.str_355)
  %r1614 = ptrtoint ptr %r1613 to i64
  store i64 %r1614, ptr %r1604
  br label %if_x_324
if_x_324:
  %r1615 = load i64, ptr %r1604
  %r1616 = inttoptr i64 %r1615 to ptr
  store ptr %r1616, ptr %r1617
  call void @bs_inc_rc(ptr %r1616)
  %r1618 = load ptr, ptr %r18
  %r1619 = getelementptr inbounds i8, ptr %r1618, i64 12
  %r1620 = load i32, ptr %r1619
  %r1621 = zext i32 %r1620 to i64
  %r1622 = icmp sgt i64 %r1621, 3
  store i64 0, ptr %r1623
  br i1 %r1622, label %if_t_325, label %if_e_326
if_t_325:
  %r1624 = load ptr, ptr %r18
  %r1625 = getelementptr inbounds i8, ptr %r1624, i64 24
  %r1626 = load ptr, ptr %r1625
  %r1627 = getelementptr inbounds i64, ptr %r1626, i64 3
  %r1628 = load i64, ptr %r1627
  %r1629 = inttoptr i64 %r1628 to ptr
  call void @bs_inc_rc(ptr %r1629)
  %r1630 = ptrtoint ptr %r1629 to i64
  store i64 %r1630, ptr %r1623
  br label %if_x_327
if_e_326:
  %r1631 = ptrtoint ptr @.str_356 to i64
  store i64 %r1631, ptr %r1623
  br label %if_x_327
if_x_327:
  %r1632 = load i64, ptr %r1623
  %r1633 = inttoptr i64 %r1632 to ptr
  store ptr %r1633, ptr %r1634
  call void @bs_inc_rc(ptr %r1633)
  %r1635 = load ptr, ptr %r1598
  %r1636 = call ptr @bs_fs_read_bytes(ptr %r1635)
  %r1637 = getelementptr inbounds i8, ptr %r1636, i64 16
  %r1638 = load i64, ptr %r1637
  %r1639 = icmp eq i64 %r1638, 0
  br i1 %r1639, label %coal_fb_328, label %coal_ok_329
coal_fb_328:
  %r1641 = trunc i64 0 to i32
  %r1642 = call ptr @bs_alloc(i32 2, i32 %r1641, i64 0)
  store ptr %r1642, ptr %r1640
  br label %coal_end_330
coal_ok_329:
  %r1643 = getelementptr inbounds i8, ptr %r1636, i64 24
  %r1644 = load i64, ptr %r1643
  %r1645 = inttoptr i64 %r1644 to ptr
  store ptr %r1645, ptr %r1640
  br label %coal_end_330
coal_end_330:
  %r1646 = load ptr, ptr %r1640
  store ptr %r1646, ptr %r1647
  call void @bs_inc_rc(ptr %r1646)
  %r1648 = load ptr, ptr %r1647
  %r1649 = getelementptr inbounds i8, ptr %r1648, i64 12
  %r1650 = load i32, ptr %r1649
  %r1651 = zext i32 %r1650 to i64
  %r1652 = icmp eq i64 %r1651, 0
  store i64 0, ptr %r1653
  br i1 %r1652, label %if_t_331, label %if_e_332
if_t_331:
  %r1654 = load ptr, ptr %r1598
  %r1655 = call ptr @bs_str_concat(ptr @.str_357, ptr %r1654)
  %r1656 = call ptr @bs_str_concat(ptr %r1655, ptr @.str_50)
  call void @bs_cli_print(ptr %r1656)
  %r1657 = load ptr, ptr %r1647
  call void @bs_dec_rc(ptr %r1657)
  %r1658 = load ptr, ptr %r1634
  call void @bs_dec_rc(ptr %r1658)
  %r1659 = load ptr, ptr %r1617
  call void @bs_dec_rc(ptr %r1659)
  %r1660 = load ptr, ptr %r1598
  call void @bs_dec_rc(ptr %r1660)
  %r1661 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r1661)
  %r1662 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1662)
  %r1663 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1663)
  %r1664 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1664)
  ret i64 1
if_e_332:
  br label %if_x_333
if_x_333:
  %r1665 = load i64, ptr %r1653
  %r1666 = load ptr, ptr %r1634
  %r1667 = load ptr, ptr %r1598
  %r1668 = load ptr, ptr %r1647
  %r1669 = call ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr %r1666, ptr %r1667, ptr %r1668)
  store ptr %r1669, ptr %r1670
  %r1671 = load ptr, ptr %r1617
  %r1672 = load ptr, ptr %r1670
  %r1673 = call ptr @bs_fs_write(ptr %r1671, ptr %r1672)
  store ptr %r1673, ptr %r1674
  %r1675 = load ptr, ptr %r1647
  %r1676 = getelementptr inbounds i8, ptr %r1675, i64 12
  %r1677 = load i32, ptr %r1676
  %r1678 = zext i32 %r1677 to i64
  store i64 %r1678, ptr %r1679
  %r1680 = load ptr, ptr %r1598
  %r1681 = call ptr @bs_str_concat(ptr @.str_358, ptr %r1680)
  %r1682 = call ptr @bs_str_concat(ptr %r1681, ptr @.str_169)
  %r1683 = load i64, ptr %r1679
  %r1684 = call ptr @bs_int_to_str(i64 %r1683)
  %r1685 = call ptr @bs_str_concat(ptr %r1682, ptr %r1684)
  %r1686 = call ptr @bs_str_concat(ptr %r1685, ptr @.str_359)
  %r1687 = load ptr, ptr %r1617
  %r1688 = call ptr @bs_str_concat(ptr %r1686, ptr %r1687)
  %r1689 = call ptr @bs_str_concat(ptr %r1688, ptr @.str_360)
  %r1690 = load ptr, ptr %r1634
  %r1691 = call ptr @bs_str_concat(ptr %r1689, ptr %r1690)
  %r1692 = call ptr @bs_str_concat(ptr %r1691, ptr @.str_361)
  call void @bs_cli_print(ptr %r1692)
  %r1693 = load ptr, ptr %r1674
  call void @bs_dec_rc(ptr %r1693)
  %r1694 = load ptr, ptr %r1670
  call void @bs_dec_rc(ptr %r1694)
  %r1695 = load ptr, ptr %r1647
  call void @bs_dec_rc(ptr %r1695)
  %r1696 = load ptr, ptr %r1634
  call void @bs_dec_rc(ptr %r1696)
  %r1697 = load ptr, ptr %r1617
  call void @bs_dec_rc(ptr %r1697)
  %r1698 = load ptr, ptr %r1598
  call void @bs_dec_rc(ptr %r1698)
  %r1699 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r1699)
  %r1700 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1700)
  %r1701 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1701)
  %r1702 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1702)
  ret i64 0
if_e_317:
  br label %if_x_318
if_x_318:
  %r1703 = load i64, ptr %r1581
  %r1704 = load ptr, ptr %r299
  %r1705 = call i8 @bs_str_eq(ptr %r1704, ptr @.str_362)
  %r1706 = icmp ne i8 %r1705, 0
  store i64 0, ptr %r1707
  br i1 %r1706, label %if_t_334, label %if_e_335
if_t_334:
  %r1708 = load ptr, ptr %r18
  %r1709 = getelementptr inbounds i8, ptr %r1708, i64 12
  %r1710 = load i32, ptr %r1709
  %r1711 = zext i32 %r1710 to i64
  %r1712 = icmp sgt i64 %r1711, 1
  store i64 0, ptr %r1713
  br i1 %r1712, label %if_t_337, label %if_e_338
if_t_337:
  %r1714 = load ptr, ptr %r18
  %r1715 = getelementptr inbounds i8, ptr %r1714, i64 24
  %r1716 = load ptr, ptr %r1715
  %r1717 = getelementptr inbounds i64, ptr %r1716, i64 1
  %r1718 = load i64, ptr %r1717
  %r1719 = inttoptr i64 %r1718 to ptr
  call void @bs_inc_rc(ptr %r1719)
  %r1720 = ptrtoint ptr %r1719 to i64
  store i64 %r1720, ptr %r1713
  br label %if_x_339
if_e_338:
  %r1721 = ptrtoint ptr @.str_4 to i64
  store i64 %r1721, ptr %r1713
  br label %if_x_339
if_x_339:
  %r1722 = load i64, ptr %r1713
  %r1723 = inttoptr i64 %r1722 to ptr
  store ptr %r1723, ptr %r1724
  call void @bs_inc_rc(ptr %r1723)
  %r1725 = load ptr, ptr %r3
  %r1726 = load ptr, ptr %r1724
  %r1727 = load i1, ptr %r4
  %r1728 = call i64 @bs_fn_boundaries_main_bs_run_native_tests(ptr %r1725, ptr %r1726, i1 %r1727)
  %r1729 = load ptr, ptr %r1724
  call void @bs_dec_rc(ptr %r1729)
  %r1730 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r1730)
  %r1731 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1731)
  %r1732 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1732)
  %r1733 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1733)
  ret i64 %r1728
if_e_335:
  br label %if_x_336
if_x_336:
  %r1734 = load i64, ptr %r1707
  %r1735 = load ptr, ptr %r299
  %r1736 = call i8 @bs_str_eq(ptr %r1735, ptr @.str_363)
  %r1737 = icmp ne i8 %r1736, 0
  store i64 0, ptr %r1738
  br i1 %r1737, label %if_t_340, label %if_e_341
if_t_340:
  %r1739 = load ptr, ptr %r3
  %r1740 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1739, ptr @.str_51)
  %r1741 = call ptr @bs_fs_read(ptr %r1740)
  %r1742 = getelementptr inbounds i8, ptr %r1741, i64 16
  %r1743 = load i64, ptr %r1742
  %r1744 = icmp eq i64 %r1743, 0
  br i1 %r1744, label %coal_fb_343, label %coal_ok_344
coal_fb_343:
  store ptr @.str_4, ptr %r1745
  br label %coal_end_345
coal_ok_344:
  %r1746 = getelementptr inbounds i8, ptr %r1741, i64 24
  %r1747 = load i64, ptr %r1746
  %r1748 = inttoptr i64 %r1747 to ptr
  store ptr %r1748, ptr %r1745
  br label %coal_end_345
coal_end_345:
  %r1749 = load ptr, ptr %r1745
  store ptr %r1749, ptr %r1750
  call void @bs_inc_rc(ptr %r1749)
  %r1751 = load ptr, ptr %r1750
  %r1752 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1751)
  store ptr %r1752, ptr %r1753
  %r1754 = load i1, ptr %r6
  store i64 0, ptr %r1755
  br i1 %r1754, label %if_t_346, label %if_e_347
if_t_346:
  %r1756 = ptrtoint ptr @.str_163 to i64
  store i64 %r1756, ptr %r1755
  br label %if_x_348
if_e_347:
  %r1757 = ptrtoint ptr @.str_197 to i64
  store i64 %r1757, ptr %r1755
  br label %if_x_348
if_x_348:
  %r1758 = load i64, ptr %r1755
  %r1759 = inttoptr i64 %r1758 to ptr
  store ptr %r1759, ptr %r1760
  call void @bs_inc_rc(ptr %r1759)
  %r1761 = load ptr, ptr %r14
  %r1762 = call i8 @bs_str_eq(ptr %r1761, ptr @.str_4)
  %r1763 = icmp ne i8 %r1762, 0
  %r1764 = xor i1 %r1763, true
  store i64 0, ptr %r1765
  br i1 %r1764, label %if_t_349, label %if_e_350
if_t_349:
  %r1766 = load ptr, ptr %r14
  call void @bs_inc_rc(ptr %r1766)
  %r1767 = ptrtoint ptr %r1766 to i64
  store i64 %r1767, ptr %r1765
  br label %if_x_351
if_e_350:
  %r1768 = load ptr, ptr %r18
  %r1769 = getelementptr inbounds i8, ptr %r1768, i64 12
  %r1770 = load i32, ptr %r1769
  %r1771 = zext i32 %r1770 to i64
  %r1772 = icmp sgt i64 %r1771, 1
  store i64 0, ptr %r1773
  br i1 %r1772, label %if_t_352, label %if_e_353
if_t_352:
  %r1774 = load ptr, ptr %r18
  %r1775 = getelementptr inbounds i8, ptr %r1774, i64 24
  %r1776 = load ptr, ptr %r1775
  %r1777 = getelementptr inbounds i64, ptr %r1776, i64 1
  %r1778 = load i64, ptr %r1777
  %r1779 = inttoptr i64 %r1778 to ptr
  call void @bs_inc_rc(ptr %r1779)
  %r1780 = ptrtoint ptr %r1779 to i64
  store i64 %r1780, ptr %r1773
  br label %if_x_354
if_e_353:
  %r1781 = load ptr, ptr %r3
  %r1782 = load ptr, ptr %r1753
  %r1783 = getelementptr inbounds i8, ptr %r1782, i64 16
  %r1784 = load ptr, ptr %r1783
  %r1785 = call ptr @bs_str_concat(ptr @.str_196, ptr %r1784)
  %r1786 = load ptr, ptr %r1760
  %r1787 = call ptr @bs_str_concat(ptr %r1785, ptr %r1786)
  %r1788 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1781, ptr %r1787)
  %r1789 = ptrtoint ptr %r1788 to i64
  store i64 %r1789, ptr %r1773
  br label %if_x_354
if_x_354:
  %r1790 = load i64, ptr %r1773
  %r1791 = inttoptr i64 %r1790 to ptr
  call void @bs_inc_rc(ptr %r1791)
  %r1792 = ptrtoint ptr %r1791 to i64
  store i64 %r1792, ptr %r1765
  br label %if_x_351
if_x_351:
  %r1793 = load i64, ptr %r1765
  %r1794 = inttoptr i64 %r1793 to ptr
  store ptr %r1794, ptr %r1795
  call void @bs_inc_rc(ptr %r1794)
  %r1796 = load ptr, ptr %r18
  %r1797 = getelementptr inbounds i8, ptr %r1796, i64 12
  %r1798 = load i32, ptr %r1797
  %r1799 = zext i32 %r1798 to i64
  %r1800 = icmp sgt i64 %r1799, 2
  store i64 0, ptr %r1801
  br i1 %r1800, label %if_t_355, label %if_e_356
if_t_355:
  %r1802 = load ptr, ptr %r18
  %r1803 = getelementptr inbounds i8, ptr %r1802, i64 24
  %r1804 = load ptr, ptr %r1803
  %r1805 = getelementptr inbounds i64, ptr %r1804, i64 2
  %r1806 = load i64, ptr %r1805
  %r1807 = inttoptr i64 %r1806 to ptr
  call void @bs_inc_rc(ptr %r1807)
  %r1808 = ptrtoint ptr %r1807 to i64
  store i64 %r1808, ptr %r1801
  br label %if_x_357
if_e_356:
  %r1809 = ptrtoint ptr @.str_364 to i64
  store i64 %r1809, ptr %r1801
  br label %if_x_357
if_x_357:
  %r1810 = load i64, ptr %r1801
  %r1811 = inttoptr i64 %r1810 to ptr
  store ptr %r1811, ptr %r1812
  call void @bs_inc_rc(ptr %r1811)
  %r1813 = load ptr, ptr %r3
  %r1814 = load ptr, ptr %r1795
  %r1815 = load ptr, ptr %r1812
  %r1816 = load i1, ptr %r5
  %r1817 = load i1, ptr %r6
  %r1818 = load i1, ptr %r4
  %r1819 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r1813, ptr %r1814, ptr %r1815, i1 %r1816, i1 %r1817, i1 %r1818, ptr @.str_4, ptr @.str_4)
  %r1820 = load ptr, ptr %r1812
  call void @bs_dec_rc(ptr %r1820)
  %r1821 = load ptr, ptr %r1795
  call void @bs_dec_rc(ptr %r1821)
  %r1822 = load ptr, ptr %r1760
  call void @bs_dec_rc(ptr %r1822)
  %r1823 = load ptr, ptr %r1753
  call void @bs_dec_rc(ptr %r1823)
  %r1824 = load ptr, ptr %r1750
  call void @bs_dec_rc(ptr %r1824)
  %r1825 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r1825)
  %r1826 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1826)
  %r1827 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1827)
  %r1828 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1828)
  ret i64 %r1819
if_e_341:
  br label %if_x_342
if_x_342:
  %r1829 = load i64, ptr %r1738
  %r1830 = load ptr, ptr %r299
  %r1831 = call i8 @bs_str_eq(ptr %r1830, ptr @.str_365)
  %r1832 = icmp ne i8 %r1831, 0
  store i64 0, ptr %r1833
  br i1 %r1832, label %if_t_358, label %if_e_359
if_t_358:
  %r1834 = load ptr, ptr %r3
  %r1835 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1834, ptr @.str_51)
  %r1836 = call ptr @bs_fs_read(ptr %r1835)
  %r1837 = getelementptr inbounds i8, ptr %r1836, i64 16
  %r1838 = load i64, ptr %r1837
  %r1839 = icmp eq i64 %r1838, 0
  br i1 %r1839, label %coal_fb_361, label %coal_ok_362
coal_fb_361:
  store ptr @.str_4, ptr %r1840
  br label %coal_end_363
coal_ok_362:
  %r1841 = getelementptr inbounds i8, ptr %r1836, i64 24
  %r1842 = load i64, ptr %r1841
  %r1843 = inttoptr i64 %r1842 to ptr
  store ptr %r1843, ptr %r1840
  br label %coal_end_363
coal_end_363:
  %r1844 = load ptr, ptr %r1840
  store ptr %r1844, ptr %r1845
  call void @bs_inc_rc(ptr %r1844)
  %r1846 = load ptr, ptr %r1845
  %r1847 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1846)
  store ptr %r1847, ptr %r1848
  %r1849 = load ptr, ptr %r3
  %r1850 = load ptr, ptr %r1848
  %r1851 = getelementptr inbounds i8, ptr %r1850, i64 16
  %r1852 = load ptr, ptr %r1851
  %r1853 = call ptr @bs_str_concat(ptr @.str_196, ptr %r1852)
  %r1854 = call ptr @bs_str_concat(ptr %r1853, ptr @.str_197)
  %r1855 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1849, ptr %r1854)
  store ptr %r1855, ptr %r1856
  %r1857 = load ptr, ptr %r3
  %r1858 = load ptr, ptr %r1856
  %r1859 = load i1, ptr %r5
  %r1860 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r1857, ptr %r1858, ptr @.str_364, i1 %r1859, i1 false, i1 false, ptr @.str_4, ptr @.str_4)
  store i64 %r1860, ptr %r1861
  %r1862 = load i64, ptr %r1861
  %r1863 = icmp ne i64 %r1862, 0
  store i64 0, ptr %r1864
  br i1 %r1863, label %if_t_364, label %if_e_365
if_t_364:
  %r1865 = load i64, ptr %r1861
  %r1866 = load ptr, ptr %r1856
  call void @bs_dec_rc(ptr %r1866)
  %r1867 = load ptr, ptr %r1848
  call void @bs_dec_rc(ptr %r1867)
  %r1868 = load ptr, ptr %r1845
  call void @bs_dec_rc(ptr %r1868)
  %r1869 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r1869)
  %r1870 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1870)
  %r1871 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1871)
  %r1872 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1872)
  ret i64 %r1865
if_e_365:
  br label %if_x_366
if_x_366:
  %r1873 = load i64, ptr %r1864
  %r1874 = load ptr, ptr %r1856
  %r1875 = load ptr, ptr %r20
  %r1876 = call ptr @bs_proc_exec(ptr %r1874, ptr %r1875)
  store i64 0, ptr %r1877
  %r1878 = getelementptr inbounds i8, ptr %r1876, i64 16
  %r1879 = load i64, ptr %r1878
  %r1880 = icmp eq i64 %r1879, 1
  br i1 %r1880, label %m_arm_368, label %m_next_369
m_arm_368:
  %r1881 = getelementptr inbounds i8, ptr %r1876, i64 24
  %r1882 = load i64, ptr %r1881
  %r1884 = inttoptr i64 %r1882 to ptr
  store ptr %r1884, ptr %r1883
  store i64 0, ptr %r1885
  br i1 true, label %if_t_370, label %if_e_371
if_t_370:
  %r1886 = load ptr, ptr %r1883
  %r1887 = call ptr @bs_str_trim(ptr %r1886)
  store ptr %r1887, ptr %r1888
  %r1889 = load ptr, ptr %r1888
  %r1890 = call i8 @bs_str_eq(ptr %r1889, ptr @.str_4)
  %r1891 = icmp ne i8 %r1890, 0
  %r1892 = xor i1 %r1891, true
  store i64 0, ptr %r1893
  br i1 %r1892, label %if_t_373, label %if_e_374
if_t_373:
  %r1894 = load ptr, ptr %r1888
  call void @bs_cli_print(ptr %r1894)
  store i64 0, ptr %r1893
  br label %if_x_375
if_e_374:
  br label %if_x_375
if_x_375:
  %r1895 = load i64, ptr %r1893
  %r1896 = load ptr, ptr %r1888
  call void @bs_dec_rc(ptr %r1896)
  %r1897 = load ptr, ptr %r1856
  call void @bs_dec_rc(ptr %r1897)
  %r1898 = load ptr, ptr %r1848
  call void @bs_dec_rc(ptr %r1898)
  %r1899 = load ptr, ptr %r1845
  call void @bs_dec_rc(ptr %r1899)
  %r1900 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r1900)
  %r1901 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1901)
  %r1902 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1902)
  %r1903 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1903)
  ret i64 0
if_e_371:
  br label %if_x_372
if_x_372:
  %r1904 = load i64, ptr %r1885
  store i64 %r1904, ptr %r1877
  br label %m_end_367
m_next_369:
  %r1905 = getelementptr inbounds i8, ptr %r1876, i64 16
  %r1906 = load i64, ptr %r1905
  %r1907 = icmp eq i64 %r1906, 0
  br i1 %r1907, label %m_arm_376, label %m_next_377
m_arm_376:
  %r1908 = getelementptr inbounds i8, ptr %r1876, i64 24
  %r1909 = load i64, ptr %r1908
  %r1911 = inttoptr i64 %r1909 to ptr
  store ptr %r1911, ptr %r1910
  store i64 0, ptr %r1912
  br i1 true, label %if_t_378, label %if_e_379
if_t_378:
  %r1913 = load ptr, ptr %r1910
  call void @bs_cli_print(ptr %r1913)
  %r1914 = load ptr, ptr %r1856
  call void @bs_dec_rc(ptr %r1914)
  %r1915 = load ptr, ptr %r1848
  call void @bs_dec_rc(ptr %r1915)
  %r1916 = load ptr, ptr %r1845
  call void @bs_dec_rc(ptr %r1916)
  %r1917 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r1917)
  %r1918 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1918)
  %r1919 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1919)
  %r1920 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1920)
  ret i64 1
if_e_379:
  br label %if_x_380
if_x_380:
  %r1921 = load i64, ptr %r1912
  store i64 %r1921, ptr %r1877
  br label %m_end_367
m_next_377:
  br label %m_end_367
m_end_367:
  %r1922 = load i64, ptr %r1877
  %r1923 = load ptr, ptr %r1856
  call void @bs_dec_rc(ptr %r1923)
  %r1924 = load ptr, ptr %r1848
  call void @bs_dec_rc(ptr %r1924)
  %r1925 = load ptr, ptr %r1845
  call void @bs_dec_rc(ptr %r1925)
  store i64 %r1922, ptr %r1833
  br label %if_x_360
if_e_359:
  br label %if_x_360
if_x_360:
  %r1926 = load i64, ptr %r1833
  %r1927 = load ptr, ptr %r299
  %r1928 = call ptr @bs_str_concat(ptr @.str_366, ptr %r1927)
  %r1929 = call ptr @bs_str_concat(ptr %r1928, ptr @.str_367)
  call void @bs_cli_print(ptr %r1929)
  %r1930 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r1930)
  %r1931 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1931)
  %r1932 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1932)
  %r1933 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1933)
  ret i64 1
}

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
declare i1 @bs_fn_core_editor_bs_is_ident_byte(i64)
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
declare i64 @bs_fn_core_lexer_bs_count_tokens(ptr)
declare i1 @bs_fn_core_manifest_bs_manifest_allows(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_splice_put(ptr, ptr, ptr)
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
@.str_25 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"BS_STDLIB_DIR\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c".brainstorm/stdlib\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c".brainstorm/pkg\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"..\00" }, align 8
@.str_29 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"core\00" }, align 8
@.str_30 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c":\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8
@.str_32 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"#\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"=\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"sha256=\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"path:\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"url:\00" }, align 8
@.str_37 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"url_\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"_download.bspkg\00" }, align 8
@.str_39 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"http://\00" }, align 8
@.str_40 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"https://\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"curl\00" }, align 8
@.str_42 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"-fsSL\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-o\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c"[SECURITY] failed to fetch .bspkg for `\00" }, align 8
@.str_45 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"` from `\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"`\00" }, align 8
@.str_47 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"brainstorm.toml\00" }, align 8
@.str_48 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"core/\00" }, align 8
@.str_49 = private constant { i64, i32, i32, [34 x i8] } { i64 -1, i32 1, i32 33, [34 x i8] c"[SECURITY] SHA-256 mismatch for `\00" }, align 8
@.str_50 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"`: expected \00" }, align 8
@.str_51 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c", got \00" }, align 8
@.str_52 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"git:\00" }, align 8
@.str_53 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"_\00" }, align 8
@.str_54 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"HEAD\00" }, align 8
@.str_55 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"git\00" }, align 8
@.str_56 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-C\00" }, align 8
@.str_57 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"fetch\00" }, align 8
@.str_58 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"--depth\00" }, align 8
@.str_59 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"1\00" }, align 8
@.str_60 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"origin\00" }, align 8
@.str_61 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"reset\00" }, align 8
@.str_62 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--hard\00" }, align 8
@.str_63 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"FETCH_HEAD\00" }, align 8
@.str_64 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"clone\00" }, align 8
@.str_65 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--branch\00" }, align 8
@.str_66 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"[dependencies]\00" }, align 8
@.str_67 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"bsc\00" }, align 8
@.str_68 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"db\00" }, align 8
@.str_69 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"web\00" }, align 8
@.str_70 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"vec\00" }, align 8
@.str_71 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"regex\00" }, align 8
@.str_72 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"crypto\00" }, align 8
@.str_73 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"cli\00" }, align 8
@.str_74 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"yaml\00" }, align 8
@.str_75 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"redis\00" }, align 8
@.str_76 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"pg\00" }, align 8
@.str_77 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"media\00" }, align 8
@.str_78 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"tui\00" }, align 8
@.str_79 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"csv\00" }, align 8
@.str_80 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"toml\00" }, align 8
@.str_81 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"time\00" }, align 8
@.str_82 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"log\00" }, align 8
@.str_83 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"tls\00" }, align 8
@.str_84 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"use std.\00" }, align 8
@.str_85 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"/core\00" }, align 8
@.str_86 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"std/\00" }, align 8
@.str_87 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"brainstorm.lock\00" }, align 8
@.str_88 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"[SECURITY] dependency `\00" }, align 8
@.str_89 = private constant { i64, i32, i32, [46 x i8] } { i64 -1, i32 1, i32 45, [46 x i8] c"` hash mismatch vs brainstorm.lock (expected \00" }, align 8
@.str_90 = private constant { i64, i32, i32, [50 x i8] } { i64 -1, i32 1, i32 49, [50 x i8] c"). Run `brainstorm deps --update` if intentional.\00" }, align 8
@.str_91 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-c\00" }, align 8
@.str_92 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"-Wno-override-module\00" }, align 8
@.str_93 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"T:\00" }, align 8
@.str_94 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"E:\00" }, align 8
@.str_95 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"F:\00" }, align 8
@.str_96 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"|\00" }, align 8
@.str_97 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"O3\00" }, align 8
@.str_98 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"O0\00" }, align 8
@.str_99 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"lib\00" }, align 8
@.str_100 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"bin\00" }, align 8
@.str_101 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"error: brainstorm.toml not found in \00" }, align 8
@.str_102 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c".brainstorm/\00" }, align 8
@.str_103 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"/build.fp\00" }, align 8
@.str_104 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-O3\00" }, align 8
@.str_105 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-O0\00" }, align 8
@.str_106 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"{\22ok\22:true,\22out\22:\22\00" }, align 8
@.str_107 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"\22,\22compiled\22:0,\22cached\22:true}\00" }, align 8
@.str_108 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Built native \00" }, align 8
@.str_109 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c" (0 compiled, cached, \00" }, align 8
@.str_110 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c")\00" }, align 8
@.str_111 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"ERROR: \00" }, align 8
@.str_112 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c".brainstorm/self_obj\00" }, align 8
@.str_113 = private constant { i64, i32, i32, [43 x i8] } { i64 -1, i32 1, i32 42, [43 x i8] c"error: runtime bs_rt.c not found (checked \00" }, align 8
@.str_114 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"net\00" }, align 8
@.str_115 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"nonet\00" }, align 8
@.str_116 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"/.brainstorm/cache\00" }, align 8
@.str_117 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"/bs_rt_\00" }, align 8
@.str_118 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c".o\00" }, align 8
@.str_119 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"--bs-batch\00" }, align 8
@.str_120 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"-DBS_BUILD_LIB\00" }, align 8
@.str_121 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"-DBS_ENABLE_NET\00" }, align 8
@.str_122 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"/bs_policy_\00" }, align 8
@.str_123 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"/bs_policy.ll\00" }, align 8
@.str_124 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--bs-next\00" }, align 8
@.str_125 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".ll\00" }, align 8
@.str_126 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"clang batch failed: \00" }, align 8
@.str_127 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"/link.hash\00" }, align 8
@.str_128 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c"\22,\22compiled\22:0,\22cached\22:\00" }, align 8
@.str_129 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"}\00" }, align 8
@.str_130 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c" (0 compiled, \00" }, align 8
@.str_131 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c" cached, \00" }, align 8
@.str_132 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"-fuse-ld=lld\00" }, align 8
@.str_133 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"/usr/bin/ld.lld\00" }, align 8
@.str_134 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"-shared\00" }, align 8
@.str_135 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"-lwinhttp\00" }, align 8
@.str_136 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"-lws2_32\00" }, align 8
@.str_137 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-lm\00" }, align 8
@.str_138 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"-lpthread\00" }, align 8
@.str_139 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"#pragma once\00" }, align 8
@.str_140 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"#include <stdint.h>\00" }, align 8
@.str_141 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"#include <stdbool.h>\00" }, align 8
@.str_142 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"main\00" }, align 8
@.str_143 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"int\00" }, align 8
@.str_144 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"int64_t\00" }, align 8
@.str_145 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"float\00" }, align 8
@.str_146 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"double\00" }, align 8
@.str_147 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"bool\00" }, align 8
@.str_148 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"void*\00" }, align 8
@.str_149 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c" \00" }, align 8
@.str_150 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c", \00" }, align 8
@.str_151 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" bs_fn_\00" }, align 8
@.str_152 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"(\00" }, align 8
@.str_153 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c");\00" }, align 8
@.str_154 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c".dll\00" }, align 8
@.str_155 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c".h\00" }, align 8
@.str_156 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".so\00" }, align 8
@.str_157 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c".dylib\00" }, align 8
@.str_158 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"\22,\22compiled\22:\00" }, align 8
@.str_159 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c",\22cached\22:\00" }, align 8
@.str_160 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c" (\00" }, align 8
@.str_161 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c" compiled, \00" }, align 8
@.str_162 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"link failed: \00" }, align 8
@.str_163 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"ERROR: E0209 \00" }, align 8
@.str_164 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"::\00" }, align 8
@.str_165 = private constant { i64, i32, i32, [62 x i8] } { i64 -1, i32 1, i32 61, [62 x i8] c": example block targets private function \E2\80\94 mark it `pub fn`\00" }, align 8
@.str_166 = private constant { i64, i32, i32, [45 x i8] } { i64 -1, i32 1, i32 44, [45 x i8] c"{\22ok\22:true,\22passed\22:0,\22failed\22:0,\22cached\22:0}\00" }, align 8
@.str_167 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c"Tests: 0 passed, 0 failed\00" }, align 8
@.str_168 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c".brainstorm/bs_test_runner.exe\00" }, align 8
@.str_169 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"test_ir\00" }, align 8
@.str_170 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"_bs_test_runner.bs\00" }, align 8
@.str_171 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"/boundaries\00" }, align 8
@.str_172 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"/brainstorm.toml\00" }, align 8
@.str_173 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"/core/hello.bs\00" }, align 8
@.str_174 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"/boundaries/main.bs\00" }, align 8
@.str_175 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"Initialized brainstorm project `\00" }, align 8
@.str_176 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"file\00" }, align 8
@.str_177 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"put\00" }, align 8
@.str_178 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"rename\00" }, align 8
@.str_179 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"rm\00" }, align 8
@.str_180 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"{\22ok\22:false,\22applied\22:\00" }, align 8
@.str_181 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c",\22errors\22:\00" }, align 8
@.str_182 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"dist/\00" }, align 8
@.str_183 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c".exe\00" }, align 8
@.str_184 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"ir\00" }, align 8
@.str_185 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22applied\22:\00" }, align 8
@.str_186 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c",\22run\22:\22\00" }, align 8
@.str_187 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"\22}\00" }, align 8
@.str_188 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"run failed: \00" }, align 8
@.str_189 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"Applied \00" }, align 8
@.str_190 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c" op(s) OK\00" }, align 8
@.str_191 = private constant { i64, i32, i32, [52 x i8] } { i64 -1, i32 1, i32 51, [52 x i8] c"brainstorm 0.1.5 (self-hosted native LLVM compiler)\00" }, align 8
@.str_192 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"USAGE:\00" }, align 8
@.str_193 = private constant { i64, i32, i32, [51 x i8] } { i64 -1, i32 1, i32 50, [51 x i8] c"  brainstorm [--project <dir>] <command> [options]\00" }, align 8
@.str_194 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"PROJECT & GRAPH:\00" }, align 8
@.str_195 = private constant { i64, i32, i32, [59 x i8] } { i64 -1, i32 1, i32 58, [59 x i8] c"  init <dir>             Scaffold a new Brainstorm project\00" }, align 8
@.str_196 = private constant { i64, i32, i32, [68 x i8] } { i64 -1, i32 1, i32 67, [68 x i8] c"  brief                  Compact map + [todo] + failing test traces\00" }, align 8
@.str_197 = private constant { i64, i32, i32, [68 x i8] } { i64 -1, i32 1, i32 67, [68 x i8] c"  map [--apply]          Print dependency map or apply a map sketch\00" }, align 8
@.str_198 = private constant { i64, i32, i32, [60 x i8] } { i64 -1, i32 1, i32 59, [60 x i8] c"  show <sym>             Show symbol definition and callers\00" }, align 8
@.str_199 = private constant { i64, i32, i32, [64 x i8] } { i64 -1, i32 1, i32 63, [64 x i8] c"  impact <sym>           Show transitive dependents of a symbol\00" }, align 8
@.str_200 = private constant { i64, i32, i32, [63 x i8] } { i64 -1, i32 1, i32 62, [63 x i8] c"  search <query>         Zero-decode search across the project\00" }, align 8
@.str_201 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"EDITING & PACKAGING:\00" }, align 8
@.str_202 = private constant { i64, i32, i32, [81 x i8] } { i64 -1, i32 1, i32 80, [81 x i8] c"  apply [flags]          Atomic batch edit (file/put/rename/rm) + check/test/run\00" }, align 8
@.str_203 = private constant { i64, i32, i32, [70 x i8] } { i64 -1, i32 1, i32 69, [70 x i8] c"  put <file::sym>        Replace or append a single symbol from stdin\00" }, align 8
@.str_204 = private constant { i64, i32, i32, [66 x i8] } { i64 -1, i32 1, i32 65, [66 x i8] c"  rename <old> <new>     Rename a symbol across the project graph\00" }, align 8
@.str_205 = private constant { i64, i32, i32, [41 x i8] } { i64 -1, i32 1, i32 40, [41 x i8] c"  rm <sym>               Remove a symbol\00" }, align 8
@.str_206 = private constant { i64, i32, i32, [53 x i8] } { i64 -1, i32 1, i32 52, [53 x i8] c"  fmt                    Format all .bs source files\00" }, align 8
@.str_207 = private constant { i64, i32, i32, [71 x i8] } { i64 -1, i32 1, i32 70, [71 x i8] c"  pack [out.bspkg]       Pack project into a compressed .bspkg archive\00" }, align 8
@.str_208 = private constant { i64, i32, i32, [49 x i8] } { i64 -1, i32 1, i32 48, [49 x i8] c"  unpack <pkg> [dir]     Unpack a .bspkg archive\00" }, align 8
@.str_209 = private constant { i64, i32, i32, [74 x i8] } { i64 -1, i32 1, i32 73, [74 x i8] c"  embed <file> <out.bs>  Embed a static asset as a pure .bs byte constant\00" }, align 8
@.str_210 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"BUILD, TEST & RUN:\00" }, align 8
@.str_211 = private constant { i64, i32, i32, [60 x i8] } { i64 -1, i32 1, i32 59, [60 x i8] c"  check [--json]         Type, purity, and capability check\00" }, align 8
@.str_212 = private constant { i64, i32, i32, [54 x i8] } { i64 -1, i32 1, i32 53, [54 x i8] c"  test [--strict]        Run co-located example tests\00" }, align 8
@.str_213 = private constant { i64, i32, i32, [71 x i8] } { i64 -1, i32 1, i32 70, [71 x i8] c"  build [--release|--lib] Compile native binary (-O3) or C-ABI library\00" }, align 8
@.str_214 = private constant { i64, i32, i32, [54 x i8] } { i64 -1, i32 1, i32 53, [54 x i8] c"  run [--release|--dry-run] Build and execute project\00" }, align 8
@.str_215 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"MAINTENANCE:\00" }, align 8
@.str_216 = private constant { i64, i32, i32, [86 x i8] } { i64 -1, i32 1, i32 85, [86 x i8] c"  deps [--frozen|--update] Resolve/verify transitive [dependencies] & brainstorm.lock\00" }, align 8
@.str_217 = private constant { i64, i32, i32, [83 x i8] } { i64 -1, i32 1, i32 82, [83 x i8] c"  upgrade                Upgrade brainstorm, runtime, and stdlib to latest release\00" }, align 8
@.str_218 = private constant { i64, i32, i32, [51 x i8] } { i64 -1, i32 1, i32 50, [51 x i8] c"  -V, --version          Print version information\00" }, align 8
@.str_219 = private constant { i64, i32, i32, [49 x i8] } { i64 -1, i32 1, i32 48, [49 x i8] c"  -h, --help             Print this help message\00" }, align 8
@.str_220 = private constant { i64, i32, i32, [46 x i8] } { i64 -1, i32 1, i32 45, [46 x i8] c"No [dependencies] declared in brainstorm.toml\00" }, align 8
@.str_221 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"error: failed to resolve dependencies\00" }, align 8
@.str_222 = private constant { i64, i32, i32, [53 x i8] } { i64 -1, i32 1, i32 52, [53 x i8] c"error: --frozen requires an existing brainstorm.lock\00" }, align 8
@.str_223 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"error: dependency `\00" }, align 8
@.str_224 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"` missing from brainstorm.lock\00" }, align 8
@.str_225 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c"` SHA-256 mismatch (lock=\00" }, align 8
@.str_226 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c", actual=\00" }, align 8
@.str_227 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Verified \00" }, align 8
@.str_228 = private constant { i64, i32, i32, [48 x i8] } { i64 -1, i32 1, i32 47, [48 x i8] c" frozen dependencies against brainstorm.lock OK\00" }, align 8
@.str_229 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"# Auto-generated by brainstorm deps\00" }, align 8
@.str_230 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"local\00" }, align 8
@.str_231 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"rev-parse\00" }, align 8
@.str_232 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"bspkg\00" }, align 8
@.str_233 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c" = \22\00" }, align 8
@.str_234 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"\22 | rev=\00" }, align 8
@.str_235 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" | sha256=\00" }, align 8
@.str_236 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"  \00" }, align 8
@.str_237 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c" -> \00" }, align 8
@.str_238 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c", sha256=\00" }, align 8
@.str_239 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"...)\00" }, align 8
@.str_240 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Resolved \00" }, align 8
@.str_241 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" dependencies -> brainstorm.lock\00" }, align 8
@.str_242 = private constant { i64, i32, i32, [53 x i8] } { i64 -1, i32 1, i32 52, [53 x i8] c"Upgrading brainstorm to the latest GitHub release...\00" }, align 8
@.str_243 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"powershell\00" }, align 8
@.str_244 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"-NoProfile\00" }, align 8
@.str_245 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"-ExecutionPolicy\00" }, align 8
@.str_246 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"Bypass\00" }, align 8
@.str_247 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"-Command\00" }, align 8
@.str_248 = private constant { i64, i32, i32, [89 x i8] } { i64 -1, i32 1, i32 88, [89 x i8] c"irm https://raw.githubusercontent.com/James-Danforth/brainstorm/master/install.ps1 | iex\00" }, align 8
@.str_249 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"sh\00" }, align 8
@.str_250 = private constant { i64, i32, i32, [94 x i8] } { i64 -1, i32 1, i32 93, [94 x i8] c"curl -fsSL https://raw.githubusercontent.com/James-Danforth/brainstorm/master/install.sh | sh\00" }, align 8
@.str_251 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"error: upgrade failed: \00" }, align 8
@.str_252 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"--\00" }, align 8
@.str_253 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--project\00" }, align 8
@.str_254 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"--out\00" }, align 8
@.str_255 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--file\00" }, align 8
@.str_256 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--code\00" }, align 8
@.str_257 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--json\00" }, align 8
@.str_258 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--release\00" }, align 8
@.str_259 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"--lib\00" }, align 8
@.str_260 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"--apply\00" }, align 8
@.str_261 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--strict\00" }, align 8
@.str_262 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"--run\00" }, align 8
@.str_263 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"--check\00" }, align 8
@.str_264 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--dry-run\00" }, align 8
@.str_265 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--frozen\00" }, align 8
@.str_266 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--update\00" }, align 8
@.str_267 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"--no-cache\00" }, align 8
@.str_268 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--verbose\00" }, align 8
@.str_269 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--version\00" }, align 8
@.str_270 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-V\00" }, align 8
@.str_271 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-v\00" }, align 8
@.str_272 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"brainstorm 0.1.5 (self-hosted)\00" }, align 8
@.str_273 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--help\00" }, align 8
@.str_274 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-h\00" }, align 8
@.str_275 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"map\00" }, align 8
@.str_276 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"help\00" }, align 8
@.str_277 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"deps\00" }, align 8
@.str_278 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"upgrade\00" }, align 8
@.str_279 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"init\00" }, align 8
@.str_280 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"my-app\00" }, align 8
@.str_281 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"info\00" }, align 8
@.str_282 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"pkg=\00" }, align 8
@.str_283 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" entry=\00" }, align 8
@.str_284 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" cli=\00" }, align 8
@.str_285 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"lex\00" }, align 8
@.str_286 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"boundaries/main.bs\00" }, align 8
@.str_287 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c": \00" }, align 8
@.str_288 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" tokens\00" }, align 8
@.str_289 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22created\22:\00" }, align 8
@.str_290 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Applied map: \00" }, align 8
@.str_291 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" file(s) created\00" }, align 8
@.str_292 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"{\22ok\22:true,\22map\22:\22\00" }, align 8
@.str_293 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"brief\00" }, align 8
@.str_294 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"\22,\22diagnostics\22:\00" }, align 8
@.str_295 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"=== MAP ===\00" }, align 8
@.str_296 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"=== DIAGNOSTICS ===\00" }, align 8
@.str_297 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"show\00" }, align 8
@.str_298 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"{\22ok\22:true,\22show\22:\22\00" }, align 8
@.str_299 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"impact\00" }, align 8
@.str_300 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22impact\22:\22\00" }, align 8
@.str_301 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"=== put \00" }, align 8
@.str_302 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" ===\0A\00" }, align 8
@.str_303 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"=== rename \00" }, align 8
@.str_304 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"error: cannot remove `\00" }, align 8
@.str_305 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"` \E2\80\94 \00" }, align 8
@.str_306 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c" caller(s) still reference it\00" }, align 8
@.str_307 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"=== rm \00" }, align 8
@.str_308 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"apply\00" }, align 8
@.str_309 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"fmt\00" }, align 8
@.str_310 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c" file(s) need formatting\00" }, align 8
@.str_311 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"Formatted \00" }, align 8
@.str_312 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c" file(s)\00" }, align 8
@.str_313 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"check\00" }, align 8
@.str_314 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:false,\22errors\22:\00" }, align 8
@.str_315 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22checked\22:\00" }, align 8
@.str_316 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c",\22diagnostics\22:[]}\00" }, align 8
@.str_317 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"CHECK OK: \00" }, align 8
@.str_318 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c" modules (0 errors)\00" }, align 8
@.str_319 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"search\00" }, align 8
@.str_320 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c".brainstorm/index.bsc\00" }, align 8
@.str_321 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"{\22ok\22:true,\22hits\22:\00" }, align 8
@.str_322 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c",\22index_bytes\22:\00" }, align 8
@.str_323 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c",\22bytes_decompressed\22:0,\22results\22:\22\00" }, align 8
@.str_324 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"SEARCH \22\00" }, align 8
@.str_325 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"\22: \00" }, align 8
@.str_326 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c" hit(s) (0B source decompressed, index=\00" }, align 8
@.str_327 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"B)\00" }, align 8
@.str_328 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"pack\00" }, align 8
@.str_329 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c".bspkg\00" }, align 8
@.str_330 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"Packed \00" }, align 8
@.str_331 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" files -> \00" }, align 8
@.str_332 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"B -> \00" }, align 8
@.str_333 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"B, \00" }, align 8
@.str_334 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"%)\00" }, align 8
@.str_335 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"unpack\00" }, align 8
@.str_336 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Unpacked \00" }, align 8
@.str_337 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c" files from \00" }, align 8
@.str_338 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"embed\00" }, align 8
@.str_339 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"core/embedded_asset.bs\00" }, align 8
@.str_340 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"asset\00" }, align 8
@.str_341 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"error: could not read asset `\00" }, align 8
@.str_342 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Embedded \00" }, align 8
@.str_343 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"B) -> \00" }, align 8
@.str_344 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" (fn \00" }, align 8
@.str_345 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"_bytes() -> Bytes)\00" }, align 8
@.str_346 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"test\00" }, align 8
@.str_347 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"build\00" }, align 8
@.str_348 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"self_ir\00" }, align 8
@.str_349 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"run\00" }, align 8
@.str_350 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c"error: unknown command `\00" }, align 8
@.str_351 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c"`. Run `brainstorm --help`.\00" }, align 8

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
  %r14 = call ptr @bs_env_get(ptr @.str_25)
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
  %r57 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r56, ptr @.str_26)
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
  %r95 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r94, ptr @.str_26)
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
  %r17 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r16, ptr @.str_27)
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
  %r53 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r52, ptr @.str_27)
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
  %r76 = icmp ne ptr %r75, @.str_27
  br i1 %r76, label %arc_d_31, label %arc_s_32
arc_d_31:
  call void @bs_dec_rc(ptr %r75)
  br label %arc_s_32
arc_s_32:
  %r77 = load ptr, ptr %r10
  %r78 = icmp ne ptr %r77, @.str_27
  br i1 %r78, label %arc_d_33, label %arc_s_34
arc_d_33:
  call void @bs_dec_rc(ptr %r77)
  br label %arc_s_34
arc_s_34:
  ret ptr @.str_27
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
  %r50 = call i8 @bs_str_eq(ptr %r49, ptr @.str_28)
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
  %r3 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2, ptr @.str_29)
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
  %r54 = call ptr @bs_str_concat(ptr %r53, ptr @.str_30)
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
  %r64 = call ptr @bs_list_join(ptr %r63, ptr @.str_31)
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
  %r26 = call i8 @bs_str_starts_with(ptr %r25, ptr @.str_32)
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
  %r32 = call i64 @bs_str_index_of(ptr %r31, ptr @.str_33)
  store i64 %r32, ptr %r33
  %r34 = load ptr, ptr %r20
  %r35 = call i64 @bs_str_index_of(ptr %r34, ptr @.str_34)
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
  %r6 = call i8 @bs_str_starts_with(ptr %r5, ptr @.str_35)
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
  %r22 = call i8 @bs_str_contains(ptr %r21, ptr @.str_30)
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
  %r41 = call i8 @bs_str_starts_with(ptr %r40, ptr @.str_36)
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
  %r52 = call i64 @bs_str_index_of(ptr %r51, ptr @.str_32)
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
  %r98 = call ptr @bs_str_concat(ptr @.str_37, ptr %r97)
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
  %r118 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r117, ptr @.str_29)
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
  %r146 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r145, ptr @.str_38)
  store ptr %r146, ptr %r147
  %r148 = trunc i64 0 to i32
  %r149 = call ptr @bs_alloc(i32 2, i32 %r148, i64 0)
  store ptr %r149, ptr %r150
  %r152 = load ptr, ptr %r65
  %r153 = call i8 @bs_str_starts_with(ptr %r152, ptr @.str_39)
  %r154 = icmp ne i8 %r153, 0
  store i1 %r154, ptr %r151
  br i1 %r154, label %sc_end_49, label %sc_rhs_48
sc_rhs_48:
  %r155 = load ptr, ptr %r65
  %r156 = call i8 @bs_str_starts_with(ptr %r155, ptr @.str_40)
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
  call void @bs_inc_rc(ptr @.str_42)
  %r163 = ptrtoint ptr @.str_42 to i64
  %r164 = getelementptr inbounds i64, ptr %r162, i64 0
  store i64 %r163, ptr %r164
  %r165 = load ptr, ptr %r65
  call void @bs_inc_rc(ptr %r165)
  %r166 = ptrtoint ptr %r165 to i64
  %r167 = getelementptr inbounds i64, ptr %r162, i64 1
  store i64 %r166, ptr %r167
  call void @bs_inc_rc(ptr @.str_43)
  %r168 = ptrtoint ptr @.str_43 to i64
  %r169 = getelementptr inbounds i64, ptr %r162, i64 2
  store i64 %r168, ptr %r169
  %r170 = load ptr, ptr %r147
  call void @bs_inc_rc(ptr %r170)
  %r171 = ptrtoint ptr %r170 to i64
  %r172 = getelementptr inbounds i64, ptr %r162, i64 3
  store i64 %r171, ptr %r172
  %r173 = call ptr @bs_proc_exec(ptr @.str_41, ptr %r160)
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
  %r193 = call i8 @bs_str_contains(ptr %r192, ptr @.str_30)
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
  %r229 = call ptr @bs_str_concat(ptr @.str_44, ptr %r228)
  %r230 = call ptr @bs_str_concat(ptr %r229, ptr @.str_45)
  %r231 = load ptr, ptr %r65
  %r232 = call ptr @bs_str_concat(ptr %r230, ptr %r231)
  %r233 = call ptr @bs_str_concat(ptr %r232, ptr @.str_46)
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
  %r262 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r261, ptr @.str_29)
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
  %r281 = call i8 @bs_str_eq(ptr %r280, ptr @.str_47)
  %r282 = icmp ne i8 %r281, 0
  store i1 %r282, ptr %r279
  br i1 %r282, label %sc_end_94, label %sc_rhs_93
sc_rhs_93:
  %r284 = load ptr, ptr %r273
  %r285 = call i8 @bs_str_starts_with(ptr %r284, ptr @.str_48)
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
  %r327 = call ptr @bs_str_concat(ptr @.str_49, ptr %r326)
  %r328 = call ptr @bs_str_concat(ptr %r327, ptr @.str_50)
  %r329 = load ptr, ptr %r82
  %r330 = call ptr @bs_str_concat(ptr %r328, ptr %r329)
  %r331 = call ptr @bs_str_concat(ptr %r330, ptr @.str_51)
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
  %r399 = call i8 @bs_str_starts_with(ptr %r398, ptr @.str_52)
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
  %r410 = call i64 @bs_str_index_of(ptr %r409, ptr @.str_32)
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
  %r446 = call ptr @bs_str_replace(ptr %r445, ptr @.str_2, ptr @.str_53)
  %r447 = call ptr @bs_str_replace(ptr %r446, ptr @.str_1, ptr @.str_53)
  %r448 = ptrtoint ptr %r447 to i64
  store i64 %r448, ptr %r444
  br label %if_x_176
if_e_175:
  %r449 = ptrtoint ptr @.str_54 to i64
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
  call void @bs_inc_rc(ptr @.str_56)
  %r476 = ptrtoint ptr @.str_56 to i64
  %r477 = getelementptr inbounds i64, ptr %r475, i64 0
  store i64 %r476, ptr %r477
  %r478 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r478)
  %r479 = ptrtoint ptr %r478 to i64
  %r480 = getelementptr inbounds i64, ptr %r475, i64 1
  store i64 %r479, ptr %r480
  call void @bs_inc_rc(ptr @.str_57)
  %r481 = ptrtoint ptr @.str_57 to i64
  %r482 = getelementptr inbounds i64, ptr %r475, i64 2
  store i64 %r481, ptr %r482
  call void @bs_inc_rc(ptr @.str_58)
  %r483 = ptrtoint ptr @.str_58 to i64
  %r484 = getelementptr inbounds i64, ptr %r475, i64 3
  store i64 %r483, ptr %r484
  call void @bs_inc_rc(ptr @.str_59)
  %r485 = ptrtoint ptr @.str_59 to i64
  %r486 = getelementptr inbounds i64, ptr %r475, i64 4
  store i64 %r485, ptr %r486
  call void @bs_inc_rc(ptr @.str_60)
  %r487 = ptrtoint ptr @.str_60 to i64
  %r488 = getelementptr inbounds i64, ptr %r475, i64 5
  store i64 %r487, ptr %r488
  %r489 = call ptr @bs_proc_exec(ptr @.str_55, ptr %r473)
  store ptr %r489, ptr %r490
  %r491 = call ptr @bs_list_alloc(i64 5)
  %r492 = getelementptr inbounds i8, ptr %r491, i64 24
  %r493 = load ptr, ptr %r492
  call void @bs_inc_rc(ptr @.str_56)
  %r494 = ptrtoint ptr @.str_56 to i64
  %r495 = getelementptr inbounds i64, ptr %r493, i64 0
  store i64 %r494, ptr %r495
  %r496 = load ptr, ptr %r465
  call void @bs_inc_rc(ptr %r496)
  %r497 = ptrtoint ptr %r496 to i64
  %r498 = getelementptr inbounds i64, ptr %r493, i64 1
  store i64 %r497, ptr %r498
  call void @bs_inc_rc(ptr @.str_61)
  %r499 = ptrtoint ptr @.str_61 to i64
  %r500 = getelementptr inbounds i64, ptr %r493, i64 2
  store i64 %r499, ptr %r500
  call void @bs_inc_rc(ptr @.str_62)
  %r501 = ptrtoint ptr @.str_62 to i64
  %r502 = getelementptr inbounds i64, ptr %r493, i64 3
  store i64 %r501, ptr %r502
  call void @bs_inc_rc(ptr @.str_63)
  %r503 = ptrtoint ptr @.str_63 to i64
  %r504 = getelementptr inbounds i64, ptr %r493, i64 4
  store i64 %r503, ptr %r504
  %r505 = call ptr @bs_proc_exec(ptr @.str_55, ptr %r491)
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
  call void @bs_inc_rc(ptr @.str_64)
  %r556 = ptrtoint ptr @.str_64 to i64
  %r557 = getelementptr inbounds i64, ptr %r555, i64 0
  store i64 %r556, ptr %r557
  call void @bs_inc_rc(ptr @.str_58)
  %r558 = ptrtoint ptr @.str_58 to i64
  %r559 = getelementptr inbounds i64, ptr %r555, i64 1
  store i64 %r558, ptr %r559
  call void @bs_inc_rc(ptr @.str_59)
  %r560 = ptrtoint ptr @.str_59 to i64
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
  call void @bs_inc_rc(ptr @.str_65)
  %r569 = ptrtoint ptr @.str_65 to i64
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
  %r583 = call ptr @bs_proc_exec(ptr @.str_55, ptr %r582)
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
  %r6 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r5, ptr @.str_47)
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
  %r18 = call i8 @bs_str_contains(ptr %r17, ptr @.str_66)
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
  %r36 = getelementptr inbounds i8, ptr %r35, i64 96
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
  %r59 = getelementptr inbounds i8, ptr %r58, i64 96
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
  call void @bs_inc_rc(ptr @.str_67)
  %r12 = ptrtoint ptr @.str_67 to i64
  %r13 = getelementptr inbounds i64, ptr %r11, i64 0
  store i64 %r12, ptr %r13
  call void @bs_inc_rc(ptr @.str_68)
  %r14 = ptrtoint ptr @.str_68 to i64
  %r15 = getelementptr inbounds i64, ptr %r11, i64 1
  store i64 %r14, ptr %r15
  call void @bs_inc_rc(ptr @.str_69)
  %r16 = ptrtoint ptr @.str_69 to i64
  %r17 = getelementptr inbounds i64, ptr %r11, i64 2
  store i64 %r16, ptr %r17
  call void @bs_inc_rc(ptr @.str_70)
  %r18 = ptrtoint ptr @.str_70 to i64
  %r19 = getelementptr inbounds i64, ptr %r11, i64 3
  store i64 %r18, ptr %r19
  call void @bs_inc_rc(ptr @.str_71)
  %r20 = ptrtoint ptr @.str_71 to i64
  %r21 = getelementptr inbounds i64, ptr %r11, i64 4
  store i64 %r20, ptr %r21
  call void @bs_inc_rc(ptr @.str_72)
  %r22 = ptrtoint ptr @.str_72 to i64
  %r23 = getelementptr inbounds i64, ptr %r11, i64 5
  store i64 %r22, ptr %r23
  call void @bs_inc_rc(ptr @.str_73)
  %r24 = ptrtoint ptr @.str_73 to i64
  %r25 = getelementptr inbounds i64, ptr %r11, i64 6
  store i64 %r24, ptr %r25
  call void @bs_inc_rc(ptr @.str_74)
  %r26 = ptrtoint ptr @.str_74 to i64
  %r27 = getelementptr inbounds i64, ptr %r11, i64 7
  store i64 %r26, ptr %r27
  call void @bs_inc_rc(ptr @.str_75)
  %r28 = ptrtoint ptr @.str_75 to i64
  %r29 = getelementptr inbounds i64, ptr %r11, i64 8
  store i64 %r28, ptr %r29
  call void @bs_inc_rc(ptr @.str_76)
  %r30 = ptrtoint ptr @.str_76 to i64
  %r31 = getelementptr inbounds i64, ptr %r11, i64 9
  store i64 %r30, ptr %r31
  call void @bs_inc_rc(ptr @.str_77)
  %r32 = ptrtoint ptr @.str_77 to i64
  %r33 = getelementptr inbounds i64, ptr %r11, i64 10
  store i64 %r32, ptr %r33
  call void @bs_inc_rc(ptr @.str_78)
  %r34 = ptrtoint ptr @.str_78 to i64
  %r35 = getelementptr inbounds i64, ptr %r11, i64 11
  store i64 %r34, ptr %r35
  call void @bs_inc_rc(ptr @.str_79)
  %r36 = ptrtoint ptr @.str_79 to i64
  %r37 = getelementptr inbounds i64, ptr %r11, i64 12
  store i64 %r36, ptr %r37
  call void @bs_inc_rc(ptr @.str_80)
  %r38 = ptrtoint ptr @.str_80 to i64
  %r39 = getelementptr inbounds i64, ptr %r11, i64 13
  store i64 %r38, ptr %r39
  call void @bs_inc_rc(ptr @.str_81)
  %r40 = ptrtoint ptr @.str_81 to i64
  %r41 = getelementptr inbounds i64, ptr %r11, i64 14
  store i64 %r40, ptr %r41
  call void @bs_inc_rc(ptr @.str_82)
  %r42 = ptrtoint ptr @.str_82 to i64
  %r43 = getelementptr inbounds i64, ptr %r11, i64 15
  store i64 %r42, ptr %r43
  call void @bs_inc_rc(ptr @.str_83)
  %r44 = ptrtoint ptr @.str_83 to i64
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
  %r88 = call ptr @bs_str_concat(ptr @.str_84, ptr %r87)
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
  %r162 = call ptr @bs_str_concat(ptr %r161, ptr @.str_85)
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
  %r209 = call ptr @bs_str_concat(ptr @.str_86, ptr %r208)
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
  %r227 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r226, ptr @.str_47)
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
  %r239 = call i8 @bs_str_contains(ptr %r238, ptr @.str_66)
  %r240 = icmp ne i8 %r239, 0
  store i64 0, ptr %r241
  br i1 %r240, label %if_t_51, label %if_e_52
if_t_51:
  %r242 = load ptr, ptr %r1
  %r243 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r242, ptr @.str_87)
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
  %r323 = call ptr @bs_str_concat(ptr @.str_88, ptr %r322)
  %r324 = call ptr @bs_str_concat(ptr %r323, ptr @.str_89)
  %r325 = load ptr, ptr %r305
  %r326 = call ptr @bs_str_concat(ptr %r324, ptr %r325)
  %r327 = call ptr @bs_str_concat(ptr %r326, ptr @.str_51)
  %r328 = load ptr, ptr %r279
  %r329 = getelementptr inbounds i8, ptr %r328, i64 40
  %r330 = load ptr, ptr %r329
  %r331 = call ptr @bs_str_concat(ptr %r327, ptr %r330)
  %r332 = call ptr @bs_str_concat(ptr %r331, ptr @.str_90)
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
  %r339 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r338, ptr @.str_29)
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
  call void @bs_inc_rc(ptr @.str_91)
  %r9 = ptrtoint ptr @.str_91 to i64
  %r10 = getelementptr inbounds i64, ptr %r8, i64 0
  store i64 %r9, ptr %r10
  %r11 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r11)
  %r12 = ptrtoint ptr %r11 to i64
  %r13 = getelementptr inbounds i64, ptr %r8, i64 1
  store i64 %r12, ptr %r13
  call void @bs_inc_rc(ptr @.str_92)
  %r14 = ptrtoint ptr @.str_92 to i64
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
  call void @bs_inc_rc(ptr @.str_43)
  %r32 = ptrtoint ptr @.str_43 to i64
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
  %r55 = call ptr @bs_str_concat(ptr @.str_93, ptr %r54)
  %r56 = call ptr @bs_str_concat(ptr %r55, ptr @.str_30)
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
  %r81 = call ptr @bs_str_concat(ptr %r80, ptr @.str_30)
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
  %r116 = call ptr @bs_str_concat(ptr @.str_94, ptr %r115)
  %r117 = call ptr @bs_str_concat(ptr %r116, ptr @.str_30)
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
  %r149 = call ptr @bs_str_concat(ptr %r148, ptr @.str_30)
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
  %r177 = getelementptr inbounds i8, ptr %r176, i64 40
  %r178 = load ptr, ptr %r177
  %r179 = getelementptr inbounds i8, ptr %r178, i64 12
  %r180 = load i32, ptr %r179
  %r181 = zext i32 %r180 to i64
  store i64 %r181, ptr %r182
  %r183 = load ptr, ptr %r9
  %r184 = load ptr, ptr %r166
  %r185 = getelementptr inbounds i8, ptr %r184, i64 24
  %r186 = load ptr, ptr %r185
  %r187 = call ptr @bs_str_concat(ptr @.str_95, ptr %r186)
  %r188 = call ptr @bs_str_concat(ptr %r187, ptr @.str_30)
  %r189 = load i64, ptr %r182
  %r190 = call ptr @bs_int_to_str(i64 %r189)
  %r191 = call ptr @bs_str_concat(ptr %r188, ptr %r190)
  %r192 = call ptr @bs_str_concat(ptr %r191, ptr @.str_30)
  %r193 = load ptr, ptr %r166
  %r194 = getelementptr inbounds i8, ptr %r193, i64 48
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
  %r203 = call ptr @bs_list_join(ptr %r202, ptr @.str_96)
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
  %r88 = alloca i64
  %r89 = alloca ptr
  %r102 = alloca ptr
  %r107 = alloca ptr
  %r111 = alloca ptr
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
  %r18 = ptrtoint ptr @.str_97 to i64
  store i64 %r18, ptr %r17
  br label %if_x_3
if_e_2:
  %r19 = ptrtoint ptr @.str_98 to i64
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
  %r26 = ptrtoint ptr @.str_99 to i64
  store i64 %r26, ptr %r25
  br label %if_x_6
if_e_5:
  %r27 = ptrtoint ptr @.str_100 to i64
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
  %r39 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r38, ptr @.str_87)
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
  %r82 = load ptr, ptr %r9
  %r83 = getelementptr inbounds i8, ptr %r82, i64 12
  %r84 = load i32, ptr %r83
  %r85 = zext i32 %r84 to i64
  %r86 = getelementptr inbounds i8, ptr %r82, i64 24
  %r87 = load ptr, ptr %r86
  store i64 0, ptr %r88
  br label %f_c_16
f_c_16:
  %r90 = load i64, ptr %r88
  %r91 = icmp slt i64 %r90, %r85
  br i1 %r91, label %f_b_17, label %f_e_19
f_b_17:
  %r92 = getelementptr inbounds i64, ptr %r87, i64 %r90
  %r93 = load i64, ptr %r92
  %r94 = inttoptr i64 %r93 to ptr
  store ptr %r94, ptr %r89
  %r95 = load ptr, ptr %r1
  %r96 = load ptr, ptr %r89
  %r97 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r95, ptr %r96)
  %r98 = call ptr @bs_fs_read(ptr %r97)
  %r99 = getelementptr inbounds i8, ptr %r98, i64 16
  %r100 = load i64, ptr %r99
  %r101 = icmp eq i64 %r100, 0
  br i1 %r101, label %coal_fb_20, label %coal_ok_21
coal_fb_20:
  store ptr @.str_4, ptr %r102
  br label %coal_end_22
coal_ok_21:
  %r103 = getelementptr inbounds i8, ptr %r98, i64 24
  %r104 = load i64, ptr %r103
  %r105 = inttoptr i64 %r104 to ptr
  store ptr %r105, ptr %r102
  br label %coal_end_22
coal_end_22:
  %r106 = load ptr, ptr %r102
  store ptr %r106, ptr %r107
  call void @bs_inc_rc(ptr %r106)
  %r108 = load ptr, ptr %r107
  %r109 = call ptr @bs_sha256(ptr %r108)
  %r110 = call ptr @bs_str_slice(ptr %r109, i64 0, i64 16)
  store ptr %r110, ptr %r111
  %r112 = load ptr, ptr %r37
  %r113 = load ptr, ptr %r89
  %r114 = call ptr @bs_str_concat(ptr %r113, ptr @.str_30)
  %r115 = load ptr, ptr %r111
  %r116 = call ptr @bs_str_concat(ptr %r114, ptr %r115)
  call void @bs_inc_rc(ptr %r116)
  %r117 = ptrtoint ptr %r116 to i64
  %r118 = call ptr @bs_list_push(ptr %r112, i64 %r117)
  store ptr %r118, ptr %r37
  %r119 = load ptr, ptr %r111
  call void @bs_dec_rc(ptr %r119)
  %r120 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r120)
  br label %f_s_18
f_s_18:
  %r121 = add i64 %r90, 1
  store i64 %r121, ptr %r88
  br label %f_c_16
f_e_19:
  %r122 = load ptr, ptr %r37
  %r123 = call ptr @bs_list_join(ptr %r122, ptr @.str_96)
  %r124 = call ptr @bs_sha256(ptr %r123)
  %r125 = call ptr @bs_str_slice(ptr %r124, i64 0, i64 24)
  %r126 = load ptr, ptr %r75
  %r127 = icmp ne ptr %r126, %r125
  br i1 %r127, label %arc_d_23, label %arc_s_24
arc_d_23:
  call void @bs_dec_rc(ptr %r126)
  br label %arc_s_24
arc_s_24:
  %r128 = load ptr, ptr %r64
  %r129 = icmp ne ptr %r128, %r125
  br i1 %r129, label %arc_d_25, label %arc_s_26
arc_d_25:
  call void @bs_dec_rc(ptr %r128)
  br label %arc_s_26
arc_s_26:
  %r130 = load ptr, ptr %r49
  %r131 = icmp ne ptr %r130, %r125
  br i1 %r131, label %arc_d_27, label %arc_s_28
arc_d_27:
  call void @bs_dec_rc(ptr %r130)
  br label %arc_s_28
arc_s_28:
  %r132 = load ptr, ptr %r37
  %r133 = icmp ne ptr %r132, %r125
  br i1 %r133, label %arc_d_29, label %arc_s_30
arc_d_29:
  call void @bs_dec_rc(ptr %r132)
  br label %arc_s_30
arc_s_30:
  %r134 = load ptr, ptr %r9
  %r135 = icmp ne ptr %r134, %r125
  br i1 %r135, label %arc_d_31, label %arc_s_32
arc_d_31:
  call void @bs_dec_rc(ptr %r134)
  br label %arc_s_32
arc_s_32:
  ret ptr %r125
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
  %r10 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r9, ptr @.str_47)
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
  %r28 = call ptr @bs_str_concat(ptr @.str_101, ptr %r27)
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
  %r34 = call ptr @bs_str_concat(ptr @.str_102, ptr %r33)
  %r35 = call ptr @bs_str_concat(ptr %r34, ptr @.str_103)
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
  %r45 = call i8 @bs_str_contains(ptr %r44, ptr @.str_66)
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
  %r77 = ptrtoint ptr @.str_104 to i64
  store i64 %r77, ptr %r76
  br label %if_x_22
if_e_21:
  %r78 = ptrtoint ptr @.str_105 to i64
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
  %r85 = call ptr @bs_str_concat(ptr @.str_106, ptr %r84)
  %r86 = call ptr @bs_str_concat(ptr %r85, ptr @.str_107)
  call void @bs_cli_print(ptr %r86)
  store i64 0, ptr %r83
  br label %if_x_25
if_e_24:
  %r87 = load ptr, ptr %r2
  %r88 = call ptr @bs_str_concat(ptr @.str_108, ptr %r87)
  %r89 = call ptr @bs_str_concat(ptr %r88, ptr @.str_109)
  %r90 = load ptr, ptr %r81
  %r91 = call ptr @bs_str_concat(ptr %r89, ptr %r90)
  %r92 = call ptr @bs_str_concat(ptr %r91, ptr @.str_110)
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
  %r127 = call i8 @bs_str_contains(ptr %r126, ptr @.str_66)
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
  %r371 = alloca i64
  %r372 = alloca i64
  %r379 = alloca i64
  %r380 = alloca ptr
  %r393 = alloca i64
  %r399 = alloca ptr
  %r411 = alloca ptr
  %r420 = alloca ptr
  %r424 = alloca i64
  %r431 = alloca ptr
  %r437 = alloca ptr
  %r441 = alloca ptr
  %r444 = alloca i64
  %r486 = alloca i64
  %r490 = alloca i64
  %r496 = alloca ptr
  %r498 = alloca i64
  %r505 = alloca ptr
  %r507 = alloca i64
  %r538 = alloca ptr
  %r551 = alloca ptr
  %r554 = alloca ptr
  %r555 = alloca i1
  %r556 = alloca i1
  %r568 = alloca ptr
  %r577 = alloca i64
  %r581 = alloca i64
  %r583 = alloca i64
  %r633 = alloca ptr
  %r641 = alloca i1
  %r643 = alloca ptr
  %r644 = alloca i1
  %r649 = alloca i64
  %r653 = alloca i1
  %r660 = alloca i64
  %r667 = alloca i64
  %r678 = alloca i64
  %r679 = alloca ptr
  %r698 = alloca i64
  %r706 = alloca i64
  %r714 = alloca i64
  %r729 = alloca i64
  %r735 = alloca ptr
  %r737 = alloca i64
  %r741 = alloca ptr
  %r743 = alloca i64
  %r755 = alloca ptr
  %r762 = alloca i64
  %r763 = alloca ptr
  %r773 = alloca ptr
  %r782 = alloca i64
  %r783 = alloca ptr
  %r789 = alloca i1
  %r800 = alloca i64
  %r806 = alloca i64
  %r813 = alloca i64
  %r820 = alloca i64
  %r831 = alloca ptr
  %r833 = alloca ptr
  %r842 = alloca i64
  %r843 = alloca ptr
  %r854 = alloca i64
  %r861 = alloca i64
  %r868 = alloca i64
  %r879 = alloca ptr
  %r893 = alloca ptr
  %r921 = alloca ptr
  %r927 = alloca ptr
  %r935 = alloca i64
  %r937 = alloca i64
  %r998 = alloca ptr
  %r1000 = alloca i64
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
  %r45 = getelementptr inbounds i8, ptr %r44, i64 24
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
  %r80 = call ptr @bs_str_concat(ptr @.str_111, ptr %r79)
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
  %r88 = call ptr @bs_str_concat(ptr @.str_102, ptr %r87)
  %r89 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r86, ptr %r88)
  store ptr %r89, ptr %r90
  %r91 = load ptr, ptr %r1
  %r92 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r91, ptr @.str_112)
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
  %r110 = ptrtoint ptr @.str_104 to i64
  store i64 %r110, ptr %r109
  br label %if_x_19
if_e_18:
  %r111 = ptrtoint ptr @.str_105 to i64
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
  %r134 = call ptr @bs_str_concat(ptr @.str_113, ptr %r133)
  %r135 = call ptr @bs_str_concat(ptr %r134, ptr @.str_110)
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
  %r152 = ptrtoint ptr @.str_99 to i64
  store i64 %r152, ptr %r151
  br label %if_x_28
if_e_27:
  %r153 = ptrtoint ptr @.str_100 to i64
  store i64 %r153, ptr %r151
  br label %if_x_28
if_x_28:
  %r154 = load i64, ptr %r151
  %r155 = inttoptr i64 %r154 to ptr
  store ptr %r155, ptr %r156
  call void @bs_inc_rc(ptr %r155)
  %r157 = load ptr, ptr %r2
  %r158 = getelementptr inbounds i8, ptr %r157, i64 48
  %r159 = load i1, ptr %r158
  store i64 0, ptr %r160
  br i1 %r159, label %if_t_29, label %if_e_30
if_t_29:
  %r161 = ptrtoint ptr @.str_114 to i64
  store i64 %r161, ptr %r160
  br label %if_x_31
if_e_30:
  %r162 = ptrtoint ptr @.str_115 to i64
  store i64 %r162, ptr %r160
  br label %if_x_31
if_x_31:
  %r163 = load i64, ptr %r160
  %r164 = inttoptr i64 %r163 to ptr
  store ptr %r164, ptr %r165
  call void @bs_inc_rc(ptr %r164)
  %r166 = load ptr, ptr %r156
  %r167 = call ptr @bs_str_concat(ptr %r166, ptr @.str_30)
  %r168 = load ptr, ptr %r165
  %r169 = call ptr @bs_str_concat(ptr %r167, ptr %r168)
  %r170 = call ptr @bs_str_concat(ptr %r169, ptr @.str_30)
  %r171 = load ptr, ptr %r114
  %r172 = call ptr @bs_str_concat(ptr %r170, ptr %r171)
  %r173 = call ptr @bs_str_concat(ptr %r172, ptr @.str_30)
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
  %r204 = call ptr @bs_str_concat(ptr %r203, ptr @.str_116)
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
  %r228 = call ptr @bs_str_concat(ptr %r227, ptr @.str_117)
  %r229 = load ptr, ptr %r178
  %r230 = call ptr @bs_str_concat(ptr %r228, ptr %r229)
  %r231 = call ptr @bs_str_concat(ptr %r230, ptr @.str_118)
  store ptr %r231, ptr %r232
  %r233 = call ptr @bs_list_alloc(i64 1)
  %r234 = getelementptr inbounds i8, ptr %r233, i64 24
  %r235 = load ptr, ptr %r234
  call void @bs_inc_rc(ptr @.str_119)
  %r236 = ptrtoint ptr @.str_119 to i64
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
  %r248 = ptrtoint ptr @.str_120 to i64
  store i64 %r248, ptr %r247
  br label %if_x_51
if_e_50:
  %r249 = load ptr, ptr %r2
  %r250 = getelementptr inbounds i8, ptr %r249, i64 48
  %r251 = load i1, ptr %r250
  store i64 0, ptr %r252
  br i1 %r251, label %if_t_52, label %if_e_53
if_t_52:
  %r253 = ptrtoint ptr @.str_121 to i64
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
  call void @bs_inc_rc(ptr @.str_91)
  %r262 = ptrtoint ptr @.str_91 to i64
  %r263 = call ptr @bs_list_push(ptr %r261, i64 %r262)
  store ptr %r263, ptr %r238
  %r264 = load ptr, ptr %r238
  %r265 = load ptr, ptr %r114
  call void @bs_inc_rc(ptr %r265)
  %r266 = ptrtoint ptr %r265 to i64
  %r267 = call ptr @bs_list_push(ptr %r264, i64 %r266)
  store ptr %r267, ptr %r238
  %r268 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_92)
  %r269 = ptrtoint ptr @.str_92 to i64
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
  call void @bs_inc_rc(ptr @.str_43)
  %r286 = ptrtoint ptr @.str_43 to i64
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
  %r300 = call ptr @bs_str_concat(ptr %r299, ptr @.str_30)
  %r301 = load ptr, ptr %r298
  %r302 = call ptr @bs_str_concat(ptr %r300, ptr %r301)
  %r303 = call ptr @bs_sha256(ptr %r302)
  %r304 = call ptr @bs_str_slice(ptr %r303, i64 0, i64 12)
  store ptr %r304, ptr %r305
  %r306 = load ptr, ptr %r93
  %r307 = call ptr @bs_str_concat(ptr %r306, ptr @.str_122)
  %r308 = load ptr, ptr %r305
  %r309 = call ptr @bs_str_concat(ptr %r307, ptr %r308)
  %r310 = call ptr @bs_str_concat(ptr %r309, ptr @.str_118)
  store ptr %r310, ptr %r311
  %r312 = load ptr, ptr %r311
  %r313 = call i8 @bs_fs_exists(ptr %r312)
  %r314 = icmp ne i8 %r313, 0
  %r316 = xor i1 %r314, true
  store i64 0, ptr %r317
  br i1 %r316, label %if_t_58, label %if_e_59
if_t_58:
  %r318 = load ptr, ptr %r90
  %r319 = call ptr @bs_str_concat(ptr %r318, ptr @.str_123)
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
  call void @bs_inc_rc(ptr @.str_124)
  %r329 = ptrtoint ptr @.str_124 to i64
  %r330 = call ptr @bs_list_push(ptr %r328, i64 %r329)
  store ptr %r330, ptr %r238
  store i64 0, ptr %r327
  br label %if_x_63
if_e_62:
  br label %if_x_63
if_x_63:
  %r331 = load i64, ptr %r327
  %r332 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_91)
  %r333 = ptrtoint ptr @.str_91 to i64
  %r334 = call ptr @bs_list_push(ptr %r332, i64 %r333)
  store ptr %r334, ptr %r238
  %r335 = load ptr, ptr %r238
  %r336 = load ptr, ptr %r114
  call void @bs_inc_rc(ptr %r336)
  %r337 = ptrtoint ptr %r336 to i64
  %r338 = call ptr @bs_list_push(ptr %r335, i64 %r337)
  store ptr %r338, ptr %r238
  %r339 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_92)
  %r340 = ptrtoint ptr @.str_92 to i64
  %r341 = call ptr @bs_list_push(ptr %r339, i64 %r340)
  store ptr %r341, ptr %r238
  %r342 = load ptr, ptr %r238
  %r343 = load ptr, ptr %r320
  call void @bs_inc_rc(ptr %r343)
  %r344 = ptrtoint ptr %r343 to i64
  %r345 = call ptr @bs_list_push(ptr %r342, i64 %r344)
  store ptr %r345, ptr %r238
  %r346 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_43)
  %r347 = ptrtoint ptr @.str_43 to i64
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
  store i64 0, ptr %r371
  store i64 0, ptr %r372
  %r373 = load ptr, ptr %r12
  %r374 = getelementptr inbounds i8, ptr %r373, i64 12
  %r375 = load i32, ptr %r374
  %r376 = zext i32 %r375 to i64
  %r377 = getelementptr inbounds i8, ptr %r373, i64 24
  %r378 = load ptr, ptr %r377
  store i64 0, ptr %r379
  br label %f_c_64
f_c_64:
  %r381 = load i64, ptr %r379
  %r382 = icmp slt i64 %r381, %r376
  br i1 %r382, label %f_b_65, label %f_e_67
f_b_65:
  %r383 = getelementptr inbounds i64, ptr %r378, i64 %r381
  %r384 = load i64, ptr %r383
  %r385 = inttoptr i64 %r384 to ptr
  store ptr %r385, ptr %r380
  %r386 = load ptr, ptr %r380
  %r387 = getelementptr inbounds i8, ptr %r386, i64 64
  %r388 = load ptr, ptr %r387
  %r389 = getelementptr inbounds i8, ptr %r388, i64 12
  %r390 = load i32, ptr %r389
  %r391 = zext i32 %r390 to i64
  %r392 = icmp eq i64 %r391, 0
  store i64 0, ptr %r393
  br i1 %r392, label %if_t_68, label %if_e_69
if_t_68:
  br label %f_s_66
if_e_69:
  br label %if_x_70
if_x_70:
  %r394 = load i64, ptr %r393
  %r395 = load ptr, ptr %r380
  %r396 = getelementptr inbounds i8, ptr %r395, i64 16
  %r397 = load ptr, ptr %r396
  %r398 = call ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr %r397)
  store ptr %r398, ptr %r399
  %r400 = load ptr, ptr %r114
  %r401 = call ptr @bs_str_concat(ptr %r400, ptr @.str_30)
  %r402 = load ptr, ptr %r380
  %r403 = getelementptr inbounds i8, ptr %r402, i64 72
  %r404 = load ptr, ptr %r403
  %r405 = call ptr @bs_str_concat(ptr %r401, ptr %r404)
  %r406 = call ptr @bs_str_concat(ptr %r405, ptr @.str_30)
  %r407 = load ptr, ptr %r360
  %r408 = call ptr @bs_str_concat(ptr %r406, ptr %r407)
  %r409 = call ptr @bs_sha256(ptr %r408)
  %r410 = call ptr @bs_str_slice(ptr %r409, i64 0, i64 12)
  store ptr %r410, ptr %r411
  %r412 = load ptr, ptr %r93
  %r413 = call ptr @bs_str_concat(ptr %r412, ptr @.str_2)
  %r414 = load ptr, ptr %r399
  %r415 = call ptr @bs_str_concat(ptr %r413, ptr %r414)
  %r416 = call ptr @bs_str_concat(ptr %r415, ptr @.str_53)
  %r417 = load ptr, ptr %r411
  %r418 = call ptr @bs_str_concat(ptr %r416, ptr %r417)
  %r419 = call ptr @bs_str_concat(ptr %r418, ptr @.str_118)
  store ptr %r419, ptr %r420
  %r421 = load ptr, ptr %r420
  %r422 = call i8 @bs_fs_exists(ptr %r421)
  %r423 = icmp ne i8 %r422, 0
  store i64 0, ptr %r424
  br i1 %r423, label %if_t_71, label %if_e_72
if_t_71:
  %r425 = load i64, ptr %r372
  %r426 = add i64 %r425, 1
  store i64 %r426, ptr %r372
  store i64 0, ptr %r424
  br label %if_x_73
if_e_72:
  %r427 = load ptr, ptr %r380
  %r428 = load ptr, ptr %r50
  %r429 = load ptr, ptr %r12
  %r430 = call ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr %r427, ptr %r428, ptr %r429)
  store ptr %r430, ptr %r431
  %r432 = load ptr, ptr %r90
  %r433 = call ptr @bs_str_concat(ptr %r432, ptr @.str_2)
  %r434 = load ptr, ptr %r399
  %r435 = call ptr @bs_str_concat(ptr %r433, ptr %r434)
  %r436 = call ptr @bs_str_concat(ptr %r435, ptr @.str_125)
  store ptr %r436, ptr %r437
  %r438 = load ptr, ptr %r437
  %r439 = load ptr, ptr %r431
  %r440 = call ptr @bs_fs_write(ptr %r438, ptr %r439)
  store ptr %r440, ptr %r441
  %r442 = load i64, ptr %r239
  %r443 = icmp sgt i64 %r442, 0
  store i64 0, ptr %r444
  br i1 %r443, label %if_t_74, label %if_e_75
if_t_74:
  %r445 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_124)
  %r446 = ptrtoint ptr @.str_124 to i64
  %r447 = call ptr @bs_list_push(ptr %r445, i64 %r446)
  store ptr %r447, ptr %r238
  store i64 0, ptr %r444
  br label %if_x_76
if_e_75:
  br label %if_x_76
if_x_76:
  %r448 = load i64, ptr %r444
  %r449 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_91)
  %r450 = ptrtoint ptr @.str_91 to i64
  %r451 = call ptr @bs_list_push(ptr %r449, i64 %r450)
  store ptr %r451, ptr %r238
  %r452 = load ptr, ptr %r238
  %r453 = load ptr, ptr %r114
  call void @bs_inc_rc(ptr %r453)
  %r454 = ptrtoint ptr %r453 to i64
  %r455 = call ptr @bs_list_push(ptr %r452, i64 %r454)
  store ptr %r455, ptr %r238
  %r456 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_92)
  %r457 = ptrtoint ptr @.str_92 to i64
  %r458 = call ptr @bs_list_push(ptr %r456, i64 %r457)
  store ptr %r458, ptr %r238
  %r459 = load ptr, ptr %r238
  %r460 = load ptr, ptr %r437
  call void @bs_inc_rc(ptr %r460)
  %r461 = ptrtoint ptr %r460 to i64
  %r462 = call ptr @bs_list_push(ptr %r459, i64 %r461)
  store ptr %r462, ptr %r238
  %r463 = load ptr, ptr %r238
  call void @bs_inc_rc(ptr @.str_43)
  %r464 = ptrtoint ptr @.str_43 to i64
  %r465 = call ptr @bs_list_push(ptr %r463, i64 %r464)
  store ptr %r465, ptr %r238
  %r466 = load ptr, ptr %r238
  %r467 = load ptr, ptr %r420
  call void @bs_inc_rc(ptr %r467)
  %r468 = ptrtoint ptr %r467 to i64
  %r469 = call ptr @bs_list_push(ptr %r466, i64 %r468)
  store ptr %r469, ptr %r238
  %r470 = load i64, ptr %r239
  %r471 = add i64 %r470, 1
  store i64 %r471, ptr %r239
  %r472 = load i64, ptr %r371
  %r473 = add i64 %r472, 1
  store i64 %r473, ptr %r371
  %r474 = load ptr, ptr %r441
  call void @bs_dec_rc(ptr %r474)
  %r475 = load ptr, ptr %r431
  call void @bs_dec_rc(ptr %r475)
  store i64 0, ptr %r424
  br label %if_x_73
if_x_73:
  %r476 = load i64, ptr %r424
  %r477 = load ptr, ptr %r370
  %r478 = load ptr, ptr %r420
  call void @bs_inc_rc(ptr %r478)
  %r479 = ptrtoint ptr %r478 to i64
  %r480 = call ptr @bs_list_push(ptr %r477, i64 %r479)
  store ptr %r480, ptr %r370
  %r481 = load ptr, ptr %r411
  call void @bs_dec_rc(ptr %r481)
  %r482 = load ptr, ptr %r399
  call void @bs_dec_rc(ptr %r482)
  br label %f_s_66
f_s_66:
  %r483 = add i64 %r381, 1
  store i64 %r483, ptr %r379
  br label %f_c_64
f_e_67:
  %r484 = load i64, ptr %r239
  %r485 = icmp sgt i64 %r484, 0
  store i64 0, ptr %r486
  br i1 %r485, label %if_t_77, label %if_e_78
if_t_77:
  %r487 = load ptr, ptr %r107
  %r488 = load ptr, ptr %r238
  %r489 = call ptr @bs_proc_exec(ptr %r487, ptr %r488)
  store i64 0, ptr %r490
  %r491 = getelementptr inbounds i8, ptr %r489, i64 16
  %r492 = load i64, ptr %r491
  %r493 = icmp eq i64 %r492, 1
  br i1 %r493, label %m_arm_81, label %m_next_82
m_arm_81:
  %r494 = getelementptr inbounds i8, ptr %r489, i64 24
  %r495 = load i64, ptr %r494
  %r497 = inttoptr i64 %r495 to ptr
  store ptr %r497, ptr %r496
  store i64 0, ptr %r498
  br i1 true, label %if_t_83, label %if_e_84
if_t_83:
  store i64 0, ptr %r498
  br label %if_x_85
if_e_84:
  br label %if_x_85
if_x_85:
  %r499 = load i64, ptr %r498
  store i64 %r499, ptr %r490
  br label %m_end_80
m_next_82:
  %r500 = getelementptr inbounds i8, ptr %r489, i64 16
  %r501 = load i64, ptr %r500
  %r502 = icmp eq i64 %r501, 0
  br i1 %r502, label %m_arm_86, label %m_next_87
m_arm_86:
  %r503 = getelementptr inbounds i8, ptr %r489, i64 24
  %r504 = load i64, ptr %r503
  %r506 = inttoptr i64 %r504 to ptr
  store ptr %r506, ptr %r505
  store i64 0, ptr %r507
  br i1 true, label %if_t_88, label %if_e_89
if_t_88:
  %r508 = load ptr, ptr %r505
  %r509 = call ptr @bs_str_concat(ptr @.str_126, ptr %r508)
  call void @bs_cli_print(ptr %r509)
  %r510 = load ptr, ptr %r370
  call void @bs_dec_rc(ptr %r510)
  %r511 = load ptr, ptr %r360
  call void @bs_dec_rc(ptr %r511)
  %r512 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r512)
  %r513 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r513)
  %r514 = load ptr, ptr %r238
  call void @bs_dec_rc(ptr %r514)
  %r515 = load ptr, ptr %r226
  call void @bs_dec_rc(ptr %r515)
  %r516 = load ptr, ptr %r197
  call void @bs_dec_rc(ptr %r516)
  %r517 = load ptr, ptr %r178
  call void @bs_dec_rc(ptr %r517)
  %r518 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r518)
  %r519 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r519)
  %r520 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r520)
  %r521 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r521)
  %r522 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r522)
  %r523 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r523)
  %r524 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r524)
  %r525 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r525)
  %r526 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r526)
  %r527 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r527)
  %r528 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r528)
  %r529 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r529)
  %r530 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r530)
  %r531 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r531)
  %r532 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r532)
  ret i64 1
if_e_89:
  br label %if_x_90
if_x_90:
  %r533 = load i64, ptr %r507
  store i64 %r533, ptr %r490
  br label %m_end_80
m_next_87:
  br label %m_end_80
m_end_80:
  %r534 = load i64, ptr %r490
  store i64 %r534, ptr %r486
  br label %if_x_79
if_e_78:
  br label %if_x_79
if_x_79:
  %r535 = load i64, ptr %r486
  %r536 = load ptr, ptr %r370
  %r537 = call ptr @bs_list_join(ptr %r536, ptr @.str_96)
  store ptr %r537, ptr %r538
  %r539 = load ptr, ptr %r4
  %r540 = call ptr @bs_str_concat(ptr %r539, ptr @.str_30)
  %r541 = load ptr, ptr %r156
  %r542 = call ptr @bs_str_concat(ptr %r540, ptr %r541)
  %r543 = call ptr @bs_str_concat(ptr %r542, ptr @.str_30)
  %r544 = load ptr, ptr %r114
  %r545 = call ptr @bs_str_concat(ptr %r543, ptr %r544)
  %r546 = call ptr @bs_str_concat(ptr %r545, ptr @.str_30)
  %r547 = load ptr, ptr %r538
  %r548 = call ptr @bs_str_concat(ptr %r546, ptr %r547)
  %r549 = call ptr @bs_sha256(ptr %r548)
  %r550 = call ptr @bs_str_slice(ptr %r549, i64 0, i64 16)
  store ptr %r550, ptr %r551
  %r552 = load ptr, ptr %r90
  %r553 = call ptr @bs_str_concat(ptr %r552, ptr @.str_127)
  store ptr %r553, ptr %r554
  %r557 = load i64, ptr %r371
  %r558 = icmp eq i64 %r557, 0
  store i1 %r558, ptr %r556
  br i1 %r558, label %sc_rhs_91, label %sc_end_92
sc_rhs_91:
  %r559 = load ptr, ptr %r4
  %r560 = call i8 @bs_fs_exists(ptr %r559)
  %r561 = icmp ne i8 %r560, 0
  store i1 %r561, ptr %r556
  br label %sc_end_92
sc_end_92:
  %r562 = load i1, ptr %r556
  store i1 %r562, ptr %r555
  br i1 %r562, label %sc_rhs_93, label %sc_end_94
sc_rhs_93:
  %r563 = load ptr, ptr %r554
  %r564 = call ptr @bs_fs_read(ptr %r563)
  %r565 = getelementptr inbounds i8, ptr %r564, i64 16
  %r566 = load i64, ptr %r565
  %r567 = icmp eq i64 %r566, 0
  br i1 %r567, label %coal_fb_95, label %coal_ok_96
coal_fb_95:
  store ptr @.str_4, ptr %r568
  br label %coal_end_97
coal_ok_96:
  %r569 = getelementptr inbounds i8, ptr %r564, i64 24
  %r570 = load i64, ptr %r569
  %r571 = inttoptr i64 %r570 to ptr
  store ptr %r571, ptr %r568
  br label %coal_end_97
coal_end_97:
  %r572 = load ptr, ptr %r568
  %r573 = load ptr, ptr %r551
  %r574 = call i8 @bs_str_eq(ptr %r572, ptr %r573)
  %r575 = icmp ne i8 %r574, 0
  store i1 %r575, ptr %r555
  br label %sc_end_94
sc_end_94:
  %r576 = load i1, ptr %r555
  store i64 0, ptr %r577
  br i1 %r576, label %if_t_98, label %if_e_99
if_t_98:
  %r578 = load ptr, ptr %r9
  %r579 = call i8 @bs_str_eq(ptr %r578, ptr @.str_4)
  %r580 = icmp ne i8 %r579, 0
  store i64 0, ptr %r581
  br i1 %r580, label %if_t_101, label %if_e_102
if_t_101:
  %r582 = load i1, ptr %r8
  store i64 0, ptr %r583
  br i1 %r582, label %if_t_104, label %if_e_105
if_t_104:
  %r584 = load ptr, ptr %r4
  %r585 = call ptr @bs_str_concat(ptr @.str_106, ptr %r584)
  %r586 = call ptr @bs_str_concat(ptr %r585, ptr @.str_128)
  %r587 = load i64, ptr %r372
  %r588 = call ptr @bs_int_to_str(i64 %r587)
  %r589 = call ptr @bs_str_concat(ptr %r586, ptr %r588)
  %r590 = call ptr @bs_str_concat(ptr %r589, ptr @.str_129)
  call void @bs_cli_print(ptr %r590)
  store i64 0, ptr %r583
  br label %if_x_106
if_e_105:
  %r591 = load ptr, ptr %r4
  %r592 = call ptr @bs_str_concat(ptr @.str_108, ptr %r591)
  %r593 = call ptr @bs_str_concat(ptr %r592, ptr @.str_130)
  %r594 = load i64, ptr %r372
  %r595 = call ptr @bs_int_to_str(i64 %r594)
  %r596 = call ptr @bs_str_concat(ptr %r593, ptr %r595)
  %r597 = call ptr @bs_str_concat(ptr %r596, ptr @.str_131)
  %r598 = load ptr, ptr %r114
  %r599 = call ptr @bs_str_concat(ptr %r597, ptr %r598)
  %r600 = call ptr @bs_str_concat(ptr %r599, ptr @.str_110)
  call void @bs_cli_print(ptr %r600)
  store i64 0, ptr %r583
  br label %if_x_106
if_x_106:
  %r601 = load i64, ptr %r583
  store i64 %r601, ptr %r581
  br label %if_x_103
if_e_102:
  br label %if_x_103
if_x_103:
  %r602 = load i64, ptr %r581
  %r603 = load ptr, ptr %r551
  call void @bs_dec_rc(ptr %r603)
  %r604 = load ptr, ptr %r538
  call void @bs_dec_rc(ptr %r604)
  %r605 = load ptr, ptr %r370
  call void @bs_dec_rc(ptr %r605)
  %r606 = load ptr, ptr %r360
  call void @bs_dec_rc(ptr %r606)
  %r607 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r607)
  %r608 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r608)
  %r609 = load ptr, ptr %r238
  call void @bs_dec_rc(ptr %r609)
  %r610 = load ptr, ptr %r226
  call void @bs_dec_rc(ptr %r610)
  %r611 = load ptr, ptr %r197
  call void @bs_dec_rc(ptr %r611)
  %r612 = load ptr, ptr %r178
  call void @bs_dec_rc(ptr %r612)
  %r613 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r613)
  %r614 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r614)
  %r615 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r615)
  %r616 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r616)
  %r617 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r617)
  %r618 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r618)
  %r619 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r619)
  %r620 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r620)
  %r621 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r621)
  %r622 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r622)
  %r623 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r623)
  %r624 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r624)
  %r625 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r625)
  %r626 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r626)
  %r627 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r627)
  ret i64 0
if_e_99:
  br label %if_x_100
if_x_100:
  %r628 = load i64, ptr %r577
  %r629 = call ptr @bs_env_get(ptr @.str_21)
  %r630 = getelementptr inbounds i8, ptr %r629, i64 16
  %r631 = load i64, ptr %r630
  %r632 = icmp eq i64 %r631, 0
  br i1 %r632, label %coal_fb_107, label %coal_ok_108
coal_fb_107:
  store ptr @.str_4, ptr %r633
  br label %coal_end_109
coal_ok_108:
  %r634 = getelementptr inbounds i8, ptr %r629, i64 24
  %r635 = load i64, ptr %r634
  %r636 = inttoptr i64 %r635 to ptr
  store ptr %r636, ptr %r633
  br label %coal_end_109
coal_end_109:
  %r637 = load ptr, ptr %r633
  %r638 = call i8 @bs_str_eq(ptr %r637, ptr @.str_4)
  %r639 = icmp ne i8 %r638, 0
  %r640 = xor i1 %r639, true
  store i1 %r640, ptr %r641
  %r642 = call ptr @bs_list_alloc(i64 0)
  store ptr %r642, ptr %r643
  %r645 = load i1, ptr %r641
  store i1 %r645, ptr %r644
  br i1 %r645, label %sc_rhs_110, label %sc_end_111
sc_rhs_110:
  %r646 = call i8 @bs_fs_exists(ptr @.str_16)
  %r647 = icmp ne i8 %r646, 0
  store i1 %r647, ptr %r644
  br label %sc_end_111
sc_end_111:
  %r648 = load i1, ptr %r644
  store i64 0, ptr %r649
  br i1 %r648, label %if_t_112, label %if_e_113
if_t_112:
  %r650 = load ptr, ptr %r643
  call void @bs_inc_rc(ptr @.str_132)
  %r651 = ptrtoint ptr @.str_132 to i64
  %r652 = call ptr @bs_list_push(ptr %r650, i64 %r651)
  store ptr %r652, ptr %r643
  store i64 0, ptr %r649
  br label %if_x_114
if_e_113:
  %r654 = load i1, ptr %r641
  %r656 = xor i1 %r654, true
  store i1 %r656, ptr %r653
  br i1 %r656, label %sc_rhs_115, label %sc_end_116
sc_rhs_115:
  %r657 = call i8 @bs_fs_exists(ptr @.str_133)
  %r658 = icmp ne i8 %r657, 0
  store i1 %r658, ptr %r653
  br label %sc_end_116
sc_end_116:
  %r659 = load i1, ptr %r653
  store i64 0, ptr %r660
  br i1 %r659, label %if_t_117, label %if_e_118
if_t_117:
  %r661 = load ptr, ptr %r643
  call void @bs_inc_rc(ptr @.str_132)
  %r662 = ptrtoint ptr @.str_132 to i64
  %r663 = call ptr @bs_list_push(ptr %r661, i64 %r662)
  store ptr %r663, ptr %r643
  store i64 0, ptr %r660
  br label %if_x_119
if_e_118:
  br label %if_x_119
if_x_119:
  %r664 = load i64, ptr %r660
  store i64 %r664, ptr %r649
  br label %if_x_114
if_x_114:
  %r665 = load i64, ptr %r649
  %r666 = load i1, ptr %r7
  store i64 0, ptr %r667
  br i1 %r666, label %if_t_120, label %if_e_121
if_t_120:
  %r668 = load ptr, ptr %r643
  call void @bs_inc_rc(ptr @.str_134)
  %r669 = ptrtoint ptr @.str_134 to i64
  %r670 = call ptr @bs_list_push(ptr %r668, i64 %r669)
  store ptr %r670, ptr %r643
  store i64 0, ptr %r667
  br label %if_x_122
if_e_121:
  br label %if_x_122
if_x_122:
  %r671 = load i64, ptr %r667
  %r672 = load ptr, ptr %r370
  %r673 = getelementptr inbounds i8, ptr %r672, i64 12
  %r674 = load i32, ptr %r673
  %r675 = zext i32 %r674 to i64
  %r676 = getelementptr inbounds i8, ptr %r672, i64 24
  %r677 = load ptr, ptr %r676
  store i64 0, ptr %r678
  br label %f_c_123
f_c_123:
  %r680 = load i64, ptr %r678
  %r681 = icmp slt i64 %r680, %r675
  br i1 %r681, label %f_b_124, label %f_e_126
f_b_124:
  %r682 = getelementptr inbounds i64, ptr %r677, i64 %r680
  %r683 = load i64, ptr %r682
  %r684 = inttoptr i64 %r683 to ptr
  store ptr %r684, ptr %r679
  %r685 = load ptr, ptr %r643
  %r686 = load ptr, ptr %r679
  call void @bs_inc_rc(ptr %r686)
  %r687 = ptrtoint ptr %r686 to i64
  %r688 = call ptr @bs_list_push(ptr %r685, i64 %r687)
  store ptr %r688, ptr %r643
  br label %f_s_125
f_s_125:
  %r689 = add i64 %r680, 1
  store i64 %r689, ptr %r678
  br label %f_c_123
f_e_126:
  %r690 = load ptr, ptr %r643
  call void @bs_inc_rc(ptr @.str_43)
  %r691 = ptrtoint ptr @.str_43 to i64
  %r692 = call ptr @bs_list_push(ptr %r690, i64 %r691)
  store ptr %r692, ptr %r643
  %r693 = load ptr, ptr %r643
  %r694 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r694)
  %r695 = ptrtoint ptr %r694 to i64
  %r696 = call ptr @bs_list_push(ptr %r693, i64 %r695)
  store ptr %r696, ptr %r643
  %r697 = load i1, ptr %r641
  store i64 0, ptr %r698
  br i1 %r697, label %if_t_127, label %if_e_128
if_t_127:
  %r699 = load ptr, ptr %r2
  %r700 = getelementptr inbounds i8, ptr %r699, i64 80
  %r701 = load ptr, ptr %r700
  %r702 = getelementptr inbounds i8, ptr %r701, i64 12
  %r703 = load i32, ptr %r702
  %r704 = zext i32 %r703 to i64
  %r705 = icmp sgt i64 %r704, 0
  store i64 0, ptr %r706
  br i1 %r705, label %if_t_130, label %if_e_131
if_t_130:
  %r707 = load ptr, ptr %r643
  call void @bs_inc_rc(ptr @.str_135)
  %r708 = ptrtoint ptr @.str_135 to i64
  %r709 = call ptr @bs_list_push(ptr %r707, i64 %r708)
  store ptr %r709, ptr %r643
  store i64 0, ptr %r706
  br label %if_x_132
if_e_131:
  br label %if_x_132
if_x_132:
  %r710 = load i64, ptr %r706
  %r711 = load ptr, ptr %r2
  %r712 = getelementptr inbounds i8, ptr %r711, i64 48
  %r713 = load i1, ptr %r712
  store i64 0, ptr %r714
  br i1 %r713, label %if_t_133, label %if_e_134
if_t_133:
  %r715 = load ptr, ptr %r643
  call void @bs_inc_rc(ptr @.str_136)
  %r716 = ptrtoint ptr @.str_136 to i64
  %r717 = call ptr @bs_list_push(ptr %r715, i64 %r716)
  store ptr %r717, ptr %r643
  store i64 0, ptr %r714
  br label %if_x_135
if_e_134:
  br label %if_x_135
if_x_135:
  %r718 = load i64, ptr %r714
  store i64 %r718, ptr %r698
  br label %if_x_129
if_e_128:
  %r719 = load ptr, ptr %r643
  call void @bs_inc_rc(ptr @.str_137)
  %r720 = ptrtoint ptr @.str_137 to i64
  %r721 = call ptr @bs_list_push(ptr %r719, i64 %r720)
  store ptr %r721, ptr %r643
  %r722 = load ptr, ptr %r643
  call void @bs_inc_rc(ptr @.str_138)
  %r723 = ptrtoint ptr @.str_138 to i64
  %r724 = call ptr @bs_list_push(ptr %r722, i64 %r723)
  store ptr %r724, ptr %r643
  store i64 0, ptr %r698
  br label %if_x_129
if_x_129:
  %r725 = load i64, ptr %r698
  %r726 = load ptr, ptr %r107
  %r727 = load ptr, ptr %r643
  %r728 = call ptr @bs_proc_exec(ptr %r726, ptr %r727)
  store i64 0, ptr %r729
  %r730 = getelementptr inbounds i8, ptr %r728, i64 16
  %r731 = load i64, ptr %r730
  %r732 = icmp eq i64 %r731, 1
  br i1 %r732, label %m_arm_137, label %m_next_138
m_arm_137:
  %r733 = getelementptr inbounds i8, ptr %r728, i64 24
  %r734 = load i64, ptr %r733
  %r736 = inttoptr i64 %r734 to ptr
  store ptr %r736, ptr %r735
  store i64 0, ptr %r737
  br i1 true, label %if_t_139, label %if_e_140
if_t_139:
  %r738 = load ptr, ptr %r554
  %r739 = load ptr, ptr %r551
  %r740 = call ptr @bs_fs_write(ptr %r738, ptr %r739)
  store ptr %r740, ptr %r741
  %r742 = load i1, ptr %r7
  store i64 0, ptr %r743
  br i1 %r742, label %if_t_142, label %if_e_143
if_t_142:
  %r744 = call ptr @bs_list_alloc(i64 4)
  %r745 = getelementptr inbounds i8, ptr %r744, i64 24
  %r746 = load ptr, ptr %r745
  call void @bs_inc_rc(ptr @.str_139)
  %r747 = ptrtoint ptr @.str_139 to i64
  %r748 = getelementptr inbounds i64, ptr %r746, i64 0
  store i64 %r747, ptr %r748
  call void @bs_inc_rc(ptr @.str_140)
  %r749 = ptrtoint ptr @.str_140 to i64
  %r750 = getelementptr inbounds i64, ptr %r746, i64 1
  store i64 %r749, ptr %r750
  call void @bs_inc_rc(ptr @.str_141)
  %r751 = ptrtoint ptr @.str_141 to i64
  %r752 = getelementptr inbounds i64, ptr %r746, i64 2
  store i64 %r751, ptr %r752
  call void @bs_inc_rc(ptr @.str_4)
  %r753 = ptrtoint ptr @.str_4 to i64
  %r754 = getelementptr inbounds i64, ptr %r746, i64 3
  store i64 %r753, ptr %r754
  store ptr %r744, ptr %r755
  %r756 = load ptr, ptr %r12
  %r757 = getelementptr inbounds i8, ptr %r756, i64 12
  %r758 = load i32, ptr %r757
  %r759 = zext i32 %r758 to i64
  %r760 = getelementptr inbounds i8, ptr %r756, i64 24
  %r761 = load ptr, ptr %r760
  store i64 0, ptr %r762
  br label %f_c_145
f_c_145:
  %r764 = load i64, ptr %r762
  %r765 = icmp slt i64 %r764, %r759
  br i1 %r765, label %f_b_146, label %f_e_148
f_b_146:
  %r766 = getelementptr inbounds i64, ptr %r761, i64 %r764
  %r767 = load i64, ptr %r766
  %r768 = inttoptr i64 %r767 to ptr
  store ptr %r768, ptr %r763
  %r769 = load ptr, ptr %r763
  %r770 = getelementptr inbounds i8, ptr %r769, i64 16
  %r771 = load ptr, ptr %r770
  %r772 = call ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr %r771)
  store ptr %r772, ptr %r773
  %r774 = load ptr, ptr %r763
  %r775 = getelementptr inbounds i8, ptr %r774, i64 64
  %r776 = load ptr, ptr %r775
  %r777 = getelementptr inbounds i8, ptr %r776, i64 12
  %r778 = load i32, ptr %r777
  %r779 = zext i32 %r778 to i64
  %r780 = getelementptr inbounds i8, ptr %r776, i64 24
  %r781 = load ptr, ptr %r780
  store i64 0, ptr %r782
  br label %f_c_149
f_c_149:
  %r784 = load i64, ptr %r782
  %r785 = icmp slt i64 %r784, %r779
  br i1 %r785, label %f_b_150, label %f_e_152
f_b_150:
  %r786 = getelementptr inbounds i64, ptr %r781, i64 %r784
  %r787 = load i64, ptr %r786
  %r788 = inttoptr i64 %r787 to ptr
  store ptr %r788, ptr %r783
  %r790 = load ptr, ptr %r783
  %r791 = getelementptr inbounds i8, ptr %r790, i64 16
  %r792 = load i1, ptr %r791
  store i1 %r792, ptr %r789
  br i1 %r792, label %sc_rhs_153, label %sc_end_154
sc_rhs_153:
  %r793 = load ptr, ptr %r783
  %r794 = getelementptr inbounds i8, ptr %r793, i64 24
  %r795 = load ptr, ptr %r794
  %r796 = call i8 @bs_str_eq(ptr %r795, ptr @.str_142)
  %r797 = icmp ne i8 %r796, 0
  %r798 = xor i1 %r797, true
  store i1 %r798, ptr %r789
  br label %sc_end_154
sc_end_154:
  %r799 = load i1, ptr %r789
  store i64 0, ptr %r800
  br i1 %r799, label %if_t_155, label %if_e_156
if_t_155:
  %r801 = load ptr, ptr %r783
  %r802 = getelementptr inbounds i8, ptr %r801, i64 48
  %r803 = load ptr, ptr %r802
  %r804 = call i8 @bs_str_eq(ptr %r803, ptr @.str_143)
  %r805 = icmp ne i8 %r804, 0
  store i64 0, ptr %r806
  br i1 %r805, label %if_t_158, label %if_e_159
if_t_158:
  %r807 = ptrtoint ptr @.str_144 to i64
  store i64 %r807, ptr %r806
  br label %if_x_160
if_e_159:
  %r808 = load ptr, ptr %r783
  %r809 = getelementptr inbounds i8, ptr %r808, i64 48
  %r810 = load ptr, ptr %r809
  %r811 = call i8 @bs_str_eq(ptr %r810, ptr @.str_145)
  %r812 = icmp ne i8 %r811, 0
  store i64 0, ptr %r813
  br i1 %r812, label %if_t_161, label %if_e_162
if_t_161:
  %r814 = ptrtoint ptr @.str_146 to i64
  store i64 %r814, ptr %r813
  br label %if_x_163
if_e_162:
  %r815 = load ptr, ptr %r783
  %r816 = getelementptr inbounds i8, ptr %r815, i64 48
  %r817 = load ptr, ptr %r816
  %r818 = call i8 @bs_str_eq(ptr %r817, ptr @.str_147)
  %r819 = icmp ne i8 %r818, 0
  store i64 0, ptr %r820
  br i1 %r819, label %if_t_164, label %if_e_165
if_t_164:
  %r821 = ptrtoint ptr @.str_147 to i64
  store i64 %r821, ptr %r820
  br label %if_x_166
if_e_165:
  %r822 = ptrtoint ptr @.str_148 to i64
  store i64 %r822, ptr %r820
  br label %if_x_166
if_x_166:
  %r823 = load i64, ptr %r820
  %r824 = inttoptr i64 %r823 to ptr
  call void @bs_inc_rc(ptr %r824)
  %r825 = ptrtoint ptr %r824 to i64
  store i64 %r825, ptr %r813
  br label %if_x_163
if_x_163:
  %r826 = load i64, ptr %r813
  %r827 = inttoptr i64 %r826 to ptr
  call void @bs_inc_rc(ptr %r827)
  %r828 = ptrtoint ptr %r827 to i64
  store i64 %r828, ptr %r806
  br label %if_x_160
if_x_160:
  %r829 = load i64, ptr %r806
  %r830 = inttoptr i64 %r829 to ptr
  store ptr %r830, ptr %r831
  call void @bs_inc_rc(ptr %r830)
  %r832 = call ptr @bs_list_alloc(i64 0)
  store ptr %r832, ptr %r833
  %r834 = load ptr, ptr %r783
  %r835 = getelementptr inbounds i8, ptr %r834, i64 40
  %r836 = load ptr, ptr %r835
  %r837 = getelementptr inbounds i8, ptr %r836, i64 12
  %r838 = load i32, ptr %r837
  %r839 = zext i32 %r838 to i64
  %r840 = getelementptr inbounds i8, ptr %r836, i64 24
  %r841 = load ptr, ptr %r840
  store i64 0, ptr %r842
  br label %f_c_167
f_c_167:
  %r844 = load i64, ptr %r842
  %r845 = icmp slt i64 %r844, %r839
  br i1 %r845, label %f_b_168, label %f_e_170
f_b_168:
  %r846 = getelementptr inbounds i64, ptr %r841, i64 %r844
  %r847 = load i64, ptr %r846
  %r848 = inttoptr i64 %r847 to ptr
  store ptr %r848, ptr %r843
  %r849 = load ptr, ptr %r843
  %r850 = getelementptr inbounds i8, ptr %r849, i64 24
  %r851 = load ptr, ptr %r850
  %r852 = call i8 @bs_str_eq(ptr %r851, ptr @.str_143)
  %r853 = icmp ne i8 %r852, 0
  store i64 0, ptr %r854
  br i1 %r853, label %if_t_171, label %if_e_172
if_t_171:
  %r855 = ptrtoint ptr @.str_144 to i64
  store i64 %r855, ptr %r854
  br label %if_x_173
if_e_172:
  %r856 = load ptr, ptr %r843
  %r857 = getelementptr inbounds i8, ptr %r856, i64 24
  %r858 = load ptr, ptr %r857
  %r859 = call i8 @bs_str_eq(ptr %r858, ptr @.str_145)
  %r860 = icmp ne i8 %r859, 0
  store i64 0, ptr %r861
  br i1 %r860, label %if_t_174, label %if_e_175
if_t_174:
  %r862 = ptrtoint ptr @.str_146 to i64
  store i64 %r862, ptr %r861
  br label %if_x_176
if_e_175:
  %r863 = load ptr, ptr %r843
  %r864 = getelementptr inbounds i8, ptr %r863, i64 24
  %r865 = load ptr, ptr %r864
  %r866 = call i8 @bs_str_eq(ptr %r865, ptr @.str_147)
  %r867 = icmp ne i8 %r866, 0
  store i64 0, ptr %r868
  br i1 %r867, label %if_t_177, label %if_e_178
if_t_177:
  %r869 = ptrtoint ptr @.str_147 to i64
  store i64 %r869, ptr %r868
  br label %if_x_179
if_e_178:
  %r870 = ptrtoint ptr @.str_148 to i64
  store i64 %r870, ptr %r868
  br label %if_x_179
if_x_179:
  %r871 = load i64, ptr %r868
  %r872 = inttoptr i64 %r871 to ptr
  call void @bs_inc_rc(ptr %r872)
  %r873 = ptrtoint ptr %r872 to i64
  store i64 %r873, ptr %r861
  br label %if_x_176
if_x_176:
  %r874 = load i64, ptr %r861
  %r875 = inttoptr i64 %r874 to ptr
  call void @bs_inc_rc(ptr %r875)
  %r876 = ptrtoint ptr %r875 to i64
  store i64 %r876, ptr %r854
  br label %if_x_173
if_x_173:
  %r877 = load i64, ptr %r854
  %r878 = inttoptr i64 %r877 to ptr
  store ptr %r878, ptr %r879
  call void @bs_inc_rc(ptr %r878)
  %r880 = load ptr, ptr %r833
  %r881 = load ptr, ptr %r879
  %r882 = call ptr @bs_str_concat(ptr %r881, ptr @.str_149)
  %r883 = load ptr, ptr %r843
  %r884 = getelementptr inbounds i8, ptr %r883, i64 16
  %r885 = load ptr, ptr %r884
  %r886 = call ptr @bs_str_concat(ptr %r882, ptr %r885)
  call void @bs_inc_rc(ptr %r886)
  %r887 = ptrtoint ptr %r886 to i64
  %r888 = call ptr @bs_list_push(ptr %r880, i64 %r887)
  store ptr %r888, ptr %r833
  %r889 = load ptr, ptr %r879
  call void @bs_dec_rc(ptr %r889)
  br label %f_s_169
f_s_169:
  %r890 = add i64 %r844, 1
  store i64 %r890, ptr %r842
  br label %f_c_167
f_e_170:
  %r891 = load ptr, ptr %r833
  %r892 = call ptr @bs_list_join(ptr %r891, ptr @.str_150)
  store ptr %r892, ptr %r893
  %r894 = load ptr, ptr %r755
  %r895 = load ptr, ptr %r831
  %r896 = call ptr @bs_str_concat(ptr %r895, ptr @.str_151)
  %r897 = load ptr, ptr %r773
  %r898 = call ptr @bs_str_concat(ptr %r896, ptr %r897)
  %r899 = call ptr @bs_str_concat(ptr %r898, ptr @.str_53)
  %r900 = load ptr, ptr %r783
  %r901 = getelementptr inbounds i8, ptr %r900, i64 24
  %r902 = load ptr, ptr %r901
  %r903 = call ptr @bs_str_concat(ptr %r899, ptr %r902)
  %r904 = call ptr @bs_str_concat(ptr %r903, ptr @.str_152)
  %r905 = load ptr, ptr %r893
  %r906 = call ptr @bs_str_concat(ptr %r904, ptr %r905)
  %r907 = call ptr @bs_str_concat(ptr %r906, ptr @.str_153)
  call void @bs_inc_rc(ptr %r907)
  %r908 = ptrtoint ptr %r907 to i64
  %r909 = call ptr @bs_list_push(ptr %r894, i64 %r908)
  store ptr %r909, ptr %r755
  %r910 = load ptr, ptr %r893
  call void @bs_dec_rc(ptr %r910)
  %r911 = load ptr, ptr %r833
  call void @bs_dec_rc(ptr %r911)
  %r912 = load ptr, ptr %r831
  call void @bs_dec_rc(ptr %r912)
  store i64 0, ptr %r800
  br label %if_x_157
if_e_156:
  br label %if_x_157
if_x_157:
  %r913 = load i64, ptr %r800
  br label %f_s_151
f_s_151:
  %r914 = add i64 %r784, 1
  store i64 %r914, ptr %r782
  br label %f_c_149
f_e_152:
  %r915 = load ptr, ptr %r773
  call void @bs_dec_rc(ptr %r915)
  br label %f_s_147
f_s_147:
  %r916 = add i64 %r764, 1
  store i64 %r916, ptr %r762
  br label %f_c_145
f_e_148:
  %r917 = load ptr, ptr %r4
  %r918 = call ptr @bs_str_replace(ptr %r917, ptr @.str_154, ptr @.str_155)
  %r919 = call ptr @bs_str_replace(ptr %r918, ptr @.str_156, ptr @.str_155)
  %r920 = call ptr @bs_str_replace(ptr %r919, ptr @.str_157, ptr @.str_155)
  store ptr %r920, ptr %r921
  %r922 = load ptr, ptr %r921
  %r923 = load ptr, ptr %r755
  %r924 = call ptr @bs_list_join(ptr %r923, ptr @.str_31)
  %r925 = call ptr @bs_str_concat(ptr %r924, ptr @.str_31)
  %r926 = call ptr @bs_fs_write(ptr %r922, ptr %r925)
  store ptr %r926, ptr %r927
  %r928 = load ptr, ptr %r927
  call void @bs_dec_rc(ptr %r928)
  %r929 = load ptr, ptr %r921
  call void @bs_dec_rc(ptr %r929)
  %r930 = load ptr, ptr %r755
  call void @bs_dec_rc(ptr %r930)
  store i64 0, ptr %r743
  br label %if_x_144
if_e_143:
  br label %if_x_144
if_x_144:
  %r931 = load i64, ptr %r743
  %r932 = load ptr, ptr %r9
  %r933 = call i8 @bs_str_eq(ptr %r932, ptr @.str_4)
  %r934 = icmp ne i8 %r933, 0
  store i64 0, ptr %r935
  br i1 %r934, label %if_t_180, label %if_e_181
if_t_180:
  %r936 = load i1, ptr %r8
  store i64 0, ptr %r937
  br i1 %r936, label %if_t_183, label %if_e_184
if_t_183:
  %r938 = load ptr, ptr %r4
  %r939 = call ptr @bs_str_concat(ptr @.str_106, ptr %r938)
  %r940 = call ptr @bs_str_concat(ptr %r939, ptr @.str_158)
  %r941 = load i64, ptr %r371
  %r942 = call ptr @bs_int_to_str(i64 %r941)
  %r943 = call ptr @bs_str_concat(ptr %r940, ptr %r942)
  %r944 = call ptr @bs_str_concat(ptr %r943, ptr @.str_159)
  %r945 = load i64, ptr %r372
  %r946 = call ptr @bs_int_to_str(i64 %r945)
  %r947 = call ptr @bs_str_concat(ptr %r944, ptr %r946)
  %r948 = call ptr @bs_str_concat(ptr %r947, ptr @.str_129)
  call void @bs_cli_print(ptr %r948)
  store i64 0, ptr %r937
  br label %if_x_185
if_e_184:
  %r949 = load ptr, ptr %r4
  %r950 = call ptr @bs_str_concat(ptr @.str_108, ptr %r949)
  %r951 = call ptr @bs_str_concat(ptr %r950, ptr @.str_160)
  %r952 = load i64, ptr %r371
  %r953 = call ptr @bs_int_to_str(i64 %r952)
  %r954 = call ptr @bs_str_concat(ptr %r951, ptr %r953)
  %r955 = call ptr @bs_str_concat(ptr %r954, ptr @.str_161)
  %r956 = load i64, ptr %r372
  %r957 = call ptr @bs_int_to_str(i64 %r956)
  %r958 = call ptr @bs_str_concat(ptr %r955, ptr %r957)
  %r959 = call ptr @bs_str_concat(ptr %r958, ptr @.str_131)
  %r960 = load ptr, ptr %r114
  %r961 = call ptr @bs_str_concat(ptr %r959, ptr %r960)
  %r962 = call ptr @bs_str_concat(ptr %r961, ptr @.str_110)
  call void @bs_cli_print(ptr %r962)
  store i64 0, ptr %r937
  br label %if_x_185
if_x_185:
  %r963 = load i64, ptr %r937
  store i64 %r963, ptr %r935
  br label %if_x_182
if_e_181:
  br label %if_x_182
if_x_182:
  %r964 = load i64, ptr %r935
  %r965 = load ptr, ptr %r741
  call void @bs_dec_rc(ptr %r965)
  %r966 = load ptr, ptr %r643
  call void @bs_dec_rc(ptr %r966)
  %r967 = load ptr, ptr %r551
  call void @bs_dec_rc(ptr %r967)
  %r968 = load ptr, ptr %r538
  call void @bs_dec_rc(ptr %r968)
  %r969 = load ptr, ptr %r370
  call void @bs_dec_rc(ptr %r969)
  %r970 = load ptr, ptr %r360
  call void @bs_dec_rc(ptr %r970)
  %r971 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r971)
  %r972 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r972)
  %r973 = load ptr, ptr %r238
  call void @bs_dec_rc(ptr %r973)
  %r974 = load ptr, ptr %r226
  call void @bs_dec_rc(ptr %r974)
  %r975 = load ptr, ptr %r197
  call void @bs_dec_rc(ptr %r975)
  %r976 = load ptr, ptr %r178
  call void @bs_dec_rc(ptr %r976)
  %r977 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r977)
  %r978 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r978)
  %r979 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r979)
  %r980 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r980)
  %r981 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r981)
  %r982 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r982)
  %r983 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r983)
  %r984 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r984)
  %r985 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r985)
  %r986 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r986)
  %r987 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r987)
  %r988 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r988)
  %r989 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r989)
  %r990 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r990)
  %r991 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r991)
  ret i64 0
if_e_140:
  br label %if_x_141
if_x_141:
  %r992 = load i64, ptr %r737
  store i64 %r992, ptr %r729
  br label %m_end_136
m_next_138:
  %r993 = getelementptr inbounds i8, ptr %r728, i64 16
  %r994 = load i64, ptr %r993
  %r995 = icmp eq i64 %r994, 0
  br i1 %r995, label %m_arm_186, label %m_next_187
m_arm_186:
  %r996 = getelementptr inbounds i8, ptr %r728, i64 24
  %r997 = load i64, ptr %r996
  %r999 = inttoptr i64 %r997 to ptr
  store ptr %r999, ptr %r998
  store i64 0, ptr %r1000
  br i1 true, label %if_t_188, label %if_e_189
if_t_188:
  %r1001 = load ptr, ptr %r998
  %r1002 = call ptr @bs_str_concat(ptr @.str_162, ptr %r1001)
  call void @bs_cli_print(ptr %r1002)
  %r1003 = load ptr, ptr %r643
  call void @bs_dec_rc(ptr %r1003)
  %r1004 = load ptr, ptr %r551
  call void @bs_dec_rc(ptr %r1004)
  %r1005 = load ptr, ptr %r538
  call void @bs_dec_rc(ptr %r1005)
  %r1006 = load ptr, ptr %r370
  call void @bs_dec_rc(ptr %r1006)
  %r1007 = load ptr, ptr %r360
  call void @bs_dec_rc(ptr %r1007)
  %r1008 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r1008)
  %r1009 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r1009)
  %r1010 = load ptr, ptr %r238
  call void @bs_dec_rc(ptr %r1010)
  %r1011 = load ptr, ptr %r226
  call void @bs_dec_rc(ptr %r1011)
  %r1012 = load ptr, ptr %r197
  call void @bs_dec_rc(ptr %r1012)
  %r1013 = load ptr, ptr %r178
  call void @bs_dec_rc(ptr %r1013)
  %r1014 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r1014)
  %r1015 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r1015)
  %r1016 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r1016)
  %r1017 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r1017)
  %r1018 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r1018)
  %r1019 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r1019)
  %r1020 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r1020)
  %r1021 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r1021)
  %r1022 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r1022)
  %r1023 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r1023)
  %r1024 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r1024)
  %r1025 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r1025)
  %r1026 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r1026)
  %r1027 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r1027)
  %r1028 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r1028)
  ret i64 1
if_e_189:
  br label %if_x_190
if_x_190:
  %r1029 = load i64, ptr %r1000
  store i64 %r1029, ptr %r729
  br label %m_end_136
m_next_187:
  br label %m_end_136
m_end_136:
  %r1030 = load i64, ptr %r729
  %r1031 = load ptr, ptr %r643
  call void @bs_dec_rc(ptr %r1031)
  %r1032 = load ptr, ptr %r551
  call void @bs_dec_rc(ptr %r1032)
  %r1033 = load ptr, ptr %r538
  call void @bs_dec_rc(ptr %r1033)
  %r1034 = load ptr, ptr %r370
  call void @bs_dec_rc(ptr %r1034)
  %r1035 = load ptr, ptr %r360
  call void @bs_dec_rc(ptr %r1035)
  %r1036 = load ptr, ptr %r305
  call void @bs_dec_rc(ptr %r1036)
  %r1037 = load ptr, ptr %r298
  call void @bs_dec_rc(ptr %r1037)
  %r1038 = load ptr, ptr %r238
  call void @bs_dec_rc(ptr %r1038)
  %r1039 = load ptr, ptr %r226
  call void @bs_dec_rc(ptr %r1039)
  %r1040 = load ptr, ptr %r197
  call void @bs_dec_rc(ptr %r1040)
  %r1041 = load ptr, ptr %r178
  call void @bs_dec_rc(ptr %r1041)
  %r1042 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r1042)
  %r1043 = load ptr, ptr %r156
  call void @bs_dec_rc(ptr %r1043)
  %r1044 = load ptr, ptr %r128
  call void @bs_dec_rc(ptr %r1044)
  %r1045 = load ptr, ptr %r117
  call void @bs_dec_rc(ptr %r1045)
  %r1046 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r1046)
  %r1047 = load ptr, ptr %r107
  call void @bs_dec_rc(ptr %r1047)
  %r1048 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r1048)
  %r1049 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r1049)
  %r1050 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r1050)
  %r1051 = load ptr, ptr %r96
  call void @bs_dec_rc(ptr %r1051)
  %r1052 = load ptr, ptr %r93
  call void @bs_dec_rc(ptr %r1052)
  %r1053 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r1053)
  %r1054 = load ptr, ptr %r54
  call void @bs_dec_rc(ptr %r1054)
  %r1055 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r1055)
  %r1056 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r1056)
  ret i64 %r1030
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
  %r78 = alloca i64
  %r79 = alloca ptr
  %r88 = alloca i64
  %r111 = alloca i64
  %r112 = alloca ptr
  %r121 = alloca i64
  %r138 = alloca i64
  %r139 = alloca ptr
  %r148 = alloca i64
  %r168 = alloca i64
  %r169 = alloca ptr
  %r183 = alloca i64
  %r207 = alloca i64
  %r208 = alloca ptr
  %r232 = alloca i64
  %r239 = alloca i64
  %r240 = alloca ptr
  %r254 = alloca i1
  %r266 = alloca i64
  %r268 = alloca i64
  %r282 = alloca ptr
  %r285 = alloca ptr
  %r290 = alloca i64
  %r293 = alloca i64
  %r306 = alloca i64
  %r312 = alloca ptr
  %r314 = alloca i64
  %r317 = alloca ptr
  %r322 = alloca i64
  %r339 = alloca ptr
  %r341 = alloca i64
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
  %r70 = load ptr, ptr %r65
  %r71 = getelementptr inbounds i8, ptr %r70, i64 64
  %r72 = load ptr, ptr %r71
  %r73 = getelementptr inbounds i8, ptr %r72, i64 12
  %r74 = load i32, ptr %r73
  %r75 = zext i32 %r74 to i64
  %r76 = getelementptr inbounds i8, ptr %r72, i64 24
  %r77 = load ptr, ptr %r76
  store i64 0, ptr %r78
  br label %f_c_13
f_c_13:
  %r80 = load i64, ptr %r78
  %r81 = icmp slt i64 %r80, %r75
  br i1 %r81, label %f_b_14, label %f_e_16
f_b_14:
  %r82 = getelementptr inbounds i64, ptr %r77, i64 %r80
  %r83 = load i64, ptr %r82
  %r84 = inttoptr i64 %r83 to ptr
  store ptr %r84, ptr %r79
  %r85 = load ptr, ptr %r79
  %r86 = getelementptr inbounds i8, ptr %r85, i64 16
  %r87 = load i1, ptr %r86
  store i64 0, ptr %r88
  br i1 %r87, label %if_t_17, label %if_e_18
if_t_17:
  %r89 = load ptr, ptr %r67
  %r90 = load ptr, ptr %r79
  %r91 = getelementptr inbounds i8, ptr %r90, i64 24
  %r92 = load ptr, ptr %r91
  call void @bs_inc_rc(ptr @.str_59)
  %r93 = ptrtoint ptr @.str_59 to i64
  %r94 = call ptr @bs_map_set_mut(ptr %r89, ptr %r92, i64 %r93)
  store ptr %r94, ptr %r67
  %r95 = load ptr, ptr %r69
  %r96 = load ptr, ptr %r79
  %r97 = getelementptr inbounds i8, ptr %r96, i64 24
  %r98 = load ptr, ptr %r97
  call void @bs_inc_rc(ptr %r98)
  %r99 = ptrtoint ptr %r98 to i64
  %r100 = call ptr @bs_list_push(ptr %r95, i64 %r99)
  store ptr %r100, ptr %r69
  store i64 0, ptr %r88
  br label %if_x_19
if_e_18:
  br label %if_x_19
if_x_19:
  %r101 = load i64, ptr %r88
  br label %f_s_15
f_s_15:
  %r102 = add i64 %r80, 1
  store i64 %r102, ptr %r78
  br label %f_c_13
f_e_16:
  %r103 = load ptr, ptr %r65
  %r104 = getelementptr inbounds i8, ptr %r103, i64 48
  %r105 = load ptr, ptr %r104
  %r106 = getelementptr inbounds i8, ptr %r105, i64 12
  %r107 = load i32, ptr %r106
  %r108 = zext i32 %r107 to i64
  %r109 = getelementptr inbounds i8, ptr %r105, i64 24
  %r110 = load ptr, ptr %r109
  store i64 0, ptr %r111
  br label %f_c_20
f_c_20:
  %r113 = load i64, ptr %r111
  %r114 = icmp slt i64 %r113, %r108
  br i1 %r114, label %f_b_21, label %f_e_23
f_b_21:
  %r115 = getelementptr inbounds i64, ptr %r110, i64 %r113
  %r116 = load i64, ptr %r115
  %r117 = inttoptr i64 %r116 to ptr
  store ptr %r117, ptr %r112
  %r118 = load ptr, ptr %r112
  %r119 = getelementptr inbounds i8, ptr %r118, i64 16
  %r120 = load i1, ptr %r119
  store i64 0, ptr %r121
  br i1 %r120, label %if_t_24, label %if_e_25
if_t_24:
  %r122 = load ptr, ptr %r69
  %r123 = load ptr, ptr %r112
  %r124 = getelementptr inbounds i8, ptr %r123, i64 24
  %r125 = load ptr, ptr %r124
  call void @bs_inc_rc(ptr %r125)
  %r126 = ptrtoint ptr %r125 to i64
  %r127 = call ptr @bs_list_push(ptr %r122, i64 %r126)
  store ptr %r127, ptr %r69
  store i64 0, ptr %r121
  br label %if_x_26
if_e_25:
  br label %if_x_26
if_x_26:
  %r128 = load i64, ptr %r121
  br label %f_s_22
f_s_22:
  %r129 = add i64 %r113, 1
  store i64 %r129, ptr %r111
  br label %f_c_20
f_e_23:
  %r130 = load ptr, ptr %r65
  %r131 = getelementptr inbounds i8, ptr %r130, i64 56
  %r132 = load ptr, ptr %r131
  %r133 = getelementptr inbounds i8, ptr %r132, i64 12
  %r134 = load i32, ptr %r133
  %r135 = zext i32 %r134 to i64
  %r136 = getelementptr inbounds i8, ptr %r132, i64 24
  %r137 = load ptr, ptr %r136
  store i64 0, ptr %r138
  br label %f_c_27
f_c_27:
  %r140 = load i64, ptr %r138
  %r141 = icmp slt i64 %r140, %r135
  br i1 %r141, label %f_b_28, label %f_e_30
f_b_28:
  %r142 = getelementptr inbounds i64, ptr %r137, i64 %r140
  %r143 = load i64, ptr %r142
  %r144 = inttoptr i64 %r143 to ptr
  store ptr %r144, ptr %r139
  %r145 = load ptr, ptr %r139
  %r146 = getelementptr inbounds i8, ptr %r145, i64 16
  %r147 = load i1, ptr %r146
  store i64 0, ptr %r148
  br i1 %r147, label %if_t_31, label %if_e_32
if_t_31:
  %r149 = load ptr, ptr %r69
  %r150 = load ptr, ptr %r139
  %r151 = getelementptr inbounds i8, ptr %r150, i64 24
  %r152 = load ptr, ptr %r151
  call void @bs_inc_rc(ptr %r152)
  %r153 = ptrtoint ptr %r152 to i64
  %r154 = call ptr @bs_list_push(ptr %r149, i64 %r153)
  store ptr %r154, ptr %r69
  store i64 0, ptr %r148
  br label %if_x_33
if_e_32:
  br label %if_x_33
if_x_33:
  %r155 = load i64, ptr %r148
  br label %f_s_29
f_s_29:
  %r156 = add i64 %r140, 1
  store i64 %r156, ptr %r138
  br label %f_c_27
f_e_30:
  %r157 = load ptr, ptr %r12
  %r158 = load ptr, ptr %r22
  %r159 = load ptr, ptr %r69
  call void @bs_inc_rc(ptr %r159)
  %r160 = ptrtoint ptr %r159 to i64
  %r161 = call ptr @bs_map_set_mut(ptr %r157, ptr %r158, i64 %r160)
  store ptr %r161, ptr %r12
  %r162 = load ptr, ptr %r44
  %r163 = getelementptr inbounds i8, ptr %r162, i64 12
  %r164 = load i32, ptr %r163
  %r165 = zext i32 %r164 to i64
  %r166 = getelementptr inbounds i8, ptr %r162, i64 24
  %r167 = load ptr, ptr %r166
  store i64 0, ptr %r168
  br label %f_c_34
f_c_34:
  %r170 = load i64, ptr %r168
  %r171 = icmp slt i64 %r170, %r165
  br i1 %r171, label %f_b_35, label %f_e_37
f_b_35:
  %r172 = getelementptr inbounds i64, ptr %r167, i64 %r170
  %r173 = load i64, ptr %r172
  %r174 = inttoptr i64 %r173 to ptr
  store ptr %r174, ptr %r169
  %r175 = load ptr, ptr %r67
  %r176 = load ptr, ptr %r169
  %r177 = getelementptr inbounds i8, ptr %r176, i64 24
  %r178 = load ptr, ptr %r177
  %r179 = call i8 @bs_map_has(ptr %r175, ptr %r178)
  %r180 = icmp ne i8 %r179, 0
  %r182 = xor i1 %r180, true
  store i64 0, ptr %r183
  br i1 %r182, label %if_t_38, label %if_e_39
if_t_38:
  %r184 = load ptr, ptr %r14
  %r185 = load ptr, ptr %r22
  %r186 = call ptr @bs_str_concat(ptr @.str_163, ptr %r185)
  %r187 = call ptr @bs_str_concat(ptr %r186, ptr @.str_164)
  %r188 = load ptr, ptr %r169
  %r189 = getelementptr inbounds i8, ptr %r188, i64 24
  %r190 = load ptr, ptr %r189
  %r191 = call ptr @bs_str_concat(ptr %r187, ptr %r190)
  %r192 = call ptr @bs_str_concat(ptr %r191, ptr @.str_165)
  call void @bs_inc_rc(ptr %r192)
  %r193 = ptrtoint ptr %r192 to i64
  %r194 = call ptr @bs_list_push(ptr %r184, i64 %r193)
  store ptr %r194, ptr %r14
  store i64 0, ptr %r183
  br label %if_x_40
if_e_39:
  br label %if_x_40
if_x_40:
  %r195 = load i64, ptr %r183
  %r196 = load ptr, ptr %r8
  %r197 = load ptr, ptr %r169
  call void @bs_inc_rc(ptr %r197)
  %r198 = ptrtoint ptr %r197 to i64
  %r199 = call ptr @bs_list_push(ptr %r196, i64 %r198)
  store ptr %r199, ptr %r8
  br label %f_s_36
f_s_36:
  %r200 = add i64 %r170, 1
  store i64 %r200, ptr %r168
  br label %f_c_34
f_e_37:
  %r201 = load ptr, ptr %r48
  %r202 = getelementptr inbounds i8, ptr %r201, i64 12
  %r203 = load i32, ptr %r202
  %r204 = zext i32 %r203 to i64
  %r205 = getelementptr inbounds i8, ptr %r201, i64 24
  %r206 = load ptr, ptr %r205
  store i64 0, ptr %r207
  br label %f_c_41
f_c_41:
  %r209 = load i64, ptr %r207
  %r210 = icmp slt i64 %r209, %r204
  br i1 %r210, label %f_b_42, label %f_e_44
f_b_42:
  %r211 = getelementptr inbounds i64, ptr %r206, i64 %r209
  %r212 = load i64, ptr %r211
  %r213 = inttoptr i64 %r212 to ptr
  store ptr %r213, ptr %r208
  %r214 = load ptr, ptr %r10
  %r215 = load ptr, ptr %r208
  call void @bs_inc_rc(ptr %r215)
  %r216 = ptrtoint ptr %r215 to i64
  %r217 = call ptr @bs_list_push(ptr %r214, i64 %r216)
  store ptr %r217, ptr %r10
  br label %f_s_43
f_s_43:
  %r218 = add i64 %r209, 1
  store i64 %r218, ptr %r207
  br label %f_c_41
f_e_44:
  %r219 = load ptr, ptr %r69
  call void @bs_dec_rc(ptr %r219)
  %r220 = load ptr, ptr %r67
  call void @bs_dec_rc(ptr %r220)
  %r221 = load ptr, ptr %r65
  call void @bs_dec_rc(ptr %r221)
  store i64 0, ptr %r61
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r222 = load i64, ptr %r61
  %r223 = load ptr, ptr %r48
  call void @bs_dec_rc(ptr %r223)
  %r224 = load ptr, ptr %r44
  call void @bs_dec_rc(ptr %r224)
  %r225 = load ptr, ptr %r40
  call void @bs_dec_rc(ptr %r225)
  br label %f_s_3
f_s_3:
  %r226 = add i64 %r23, 1
  store i64 %r226, ptr %r21
  br label %f_c_1
f_e_4:
  %r227 = load ptr, ptr %r14
  %r228 = getelementptr inbounds i8, ptr %r227, i64 12
  %r229 = load i32, ptr %r228
  %r230 = zext i32 %r229 to i64
  %r231 = icmp sgt i64 %r230, 0
  store i64 0, ptr %r232
  br i1 %r231, label %if_t_45, label %if_e_46
if_t_45:
  %r233 = load ptr, ptr %r14
  %r234 = getelementptr inbounds i8, ptr %r233, i64 12
  %r235 = load i32, ptr %r234
  %r236 = zext i32 %r235 to i64
  %r237 = getelementptr inbounds i8, ptr %r233, i64 24
  %r238 = load ptr, ptr %r237
  store i64 0, ptr %r239
  br label %f_c_48
f_c_48:
  %r241 = load i64, ptr %r239
  %r242 = icmp slt i64 %r241, %r236
  br i1 %r242, label %f_b_49, label %f_e_51
f_b_49:
  %r243 = getelementptr inbounds i64, ptr %r238, i64 %r241
  %r244 = load i64, ptr %r243
  %r245 = inttoptr i64 %r244 to ptr
  store ptr %r245, ptr %r240
  %r246 = load ptr, ptr %r240
  call void @bs_cli_print(ptr %r246)
  br label %f_s_50
f_s_50:
  %r247 = add i64 %r241, 1
  store i64 %r247, ptr %r239
  br label %f_c_48
f_e_51:
  %r248 = load ptr, ptr %r14
  call void @bs_dec_rc(ptr %r248)
  %r249 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r249)
  %r250 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r250)
  %r251 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r251)
  %r252 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r252)
  ret i64 1
if_e_46:
  br label %if_x_47
if_x_47:
  %r253 = load i64, ptr %r232
  %r255 = load ptr, ptr %r8
  %r256 = getelementptr inbounds i8, ptr %r255, i64 12
  %r257 = load i32, ptr %r256
  %r258 = zext i32 %r257 to i64
  %r259 = icmp eq i64 %r258, 0
  store i1 %r259, ptr %r254
  br i1 %r259, label %sc_rhs_52, label %sc_end_53
sc_rhs_52:
  %r260 = load ptr, ptr %r10
  %r261 = getelementptr inbounds i8, ptr %r260, i64 12
  %r262 = load i32, ptr %r261
  %r263 = zext i32 %r262 to i64
  %r264 = icmp eq i64 %r263, 0
  store i1 %r264, ptr %r254
  br label %sc_end_53
sc_end_53:
  %r265 = load i1, ptr %r254
  store i64 0, ptr %r266
  br i1 %r265, label %if_t_54, label %if_e_55
if_t_54:
  %r267 = load i1, ptr %r3
  store i64 0, ptr %r268
  br i1 %r267, label %if_t_57, label %if_e_58
if_t_57:
  call void @bs_cli_print(ptr @.str_166)
  store i64 0, ptr %r268
  br label %if_x_59
if_e_58:
  call void @bs_cli_print(ptr @.str_167)
  store i64 0, ptr %r268
  br label %if_x_59
if_x_59:
  %r269 = load i64, ptr %r268
  %r270 = load ptr, ptr %r14
  call void @bs_dec_rc(ptr %r270)
  %r271 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r271)
  %r272 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r272)
  %r273 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r273)
  %r274 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r274)
  ret i64 0
if_e_55:
  br label %if_x_56
if_x_56:
  %r275 = load i64, ptr %r266
  %r276 = load ptr, ptr %r8
  %r277 = load ptr, ptr %r10
  %r278 = load ptr, ptr %r12
  %r279 = load ptr, ptr %r2
  %r280 = load i1, ptr %r3
  %r281 = call ptr @bs_fn_core_test_gen_bs_generate_test_harness_ex(ptr %r276, ptr %r277, ptr %r278, ptr %r279, i1 %r280)
  store ptr %r281, ptr %r282
  %r283 = load ptr, ptr %r1
  %r284 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r283, ptr @.str_168)
  store ptr %r284, ptr %r285
  %r286 = load ptr, ptr %r1
  %r287 = load ptr, ptr %r285
  %r288 = load ptr, ptr %r282
  %r289 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r286, ptr %r287, ptr @.str_169, i1 false, i1 false, i1 false, ptr @.str_170, ptr %r288)
  store i64 %r289, ptr %r290
  %r291 = load i64, ptr %r290
  %r292 = icmp ne i64 %r291, 0
  store i64 0, ptr %r293
  br i1 %r292, label %if_t_60, label %if_e_61
if_t_60:
  %r294 = load i64, ptr %r290
  %r295 = load ptr, ptr %r285
  call void @bs_dec_rc(ptr %r295)
  %r296 = load ptr, ptr %r282
  call void @bs_dec_rc(ptr %r296)
  %r297 = load ptr, ptr %r14
  call void @bs_dec_rc(ptr %r297)
  %r298 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r298)
  %r299 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r299)
  %r300 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r300)
  %r301 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r301)
  ret i64 %r294
if_e_61:
  br label %if_x_62
if_x_62:
  %r302 = load i64, ptr %r293
  %r303 = load ptr, ptr %r285
  %r304 = call ptr @bs_list_alloc(i64 0)
  %r305 = call ptr @bs_proc_exec(ptr %r303, ptr %r304)
  store i64 0, ptr %r306
  %r307 = getelementptr inbounds i8, ptr %r305, i64 16
  %r308 = load i64, ptr %r307
  %r309 = icmp eq i64 %r308, 1
  br i1 %r309, label %m_arm_64, label %m_next_65
m_arm_64:
  %r310 = getelementptr inbounds i8, ptr %r305, i64 24
  %r311 = load i64, ptr %r310
  %r313 = inttoptr i64 %r311 to ptr
  store ptr %r313, ptr %r312
  store i64 0, ptr %r314
  br i1 true, label %if_t_66, label %if_e_67
if_t_66:
  %r315 = load ptr, ptr %r312
  %r316 = call ptr @bs_str_trim(ptr %r315)
  store ptr %r316, ptr %r317
  %r318 = load ptr, ptr %r317
  %r319 = call i8 @bs_str_eq(ptr %r318, ptr @.str_4)
  %r320 = icmp ne i8 %r319, 0
  %r321 = xor i1 %r320, true
  store i64 0, ptr %r322
  br i1 %r321, label %if_t_69, label %if_e_70
if_t_69:
  %r323 = load ptr, ptr %r317
  call void @bs_cli_print(ptr %r323)
  store i64 0, ptr %r322
  br label %if_x_71
if_e_70:
  br label %if_x_71
if_x_71:
  %r324 = load i64, ptr %r322
  %r325 = load ptr, ptr %r317
  call void @bs_dec_rc(ptr %r325)
  %r326 = load ptr, ptr %r285
  call void @bs_dec_rc(ptr %r326)
  %r327 = load ptr, ptr %r282
  call void @bs_dec_rc(ptr %r327)
  %r328 = load ptr, ptr %r14
  call void @bs_dec_rc(ptr %r328)
  %r329 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r329)
  %r330 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r330)
  %r331 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r331)
  %r332 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r332)
  ret i64 0
if_e_67:
  br label %if_x_68
if_x_68:
  %r333 = load i64, ptr %r314
  store i64 %r333, ptr %r306
  br label %m_end_63
m_next_65:
  %r334 = getelementptr inbounds i8, ptr %r305, i64 16
  %r335 = load i64, ptr %r334
  %r336 = icmp eq i64 %r335, 0
  br i1 %r336, label %m_arm_72, label %m_next_73
m_arm_72:
  %r337 = getelementptr inbounds i8, ptr %r305, i64 24
  %r338 = load i64, ptr %r337
  %r340 = inttoptr i64 %r338 to ptr
  store ptr %r340, ptr %r339
  store i64 0, ptr %r341
  br i1 true, label %if_t_74, label %if_e_75
if_t_74:
  %r342 = load ptr, ptr %r339
  call void @bs_cli_print(ptr %r342)
  %r343 = load ptr, ptr %r285
  call void @bs_dec_rc(ptr %r343)
  %r344 = load ptr, ptr %r282
  call void @bs_dec_rc(ptr %r344)
  %r345 = load ptr, ptr %r14
  call void @bs_dec_rc(ptr %r345)
  %r346 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r346)
  %r347 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r347)
  %r348 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r348)
  %r349 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r349)
  ret i64 1
if_e_75:
  br label %if_x_76
if_x_76:
  %r350 = load i64, ptr %r341
  store i64 %r350, ptr %r306
  br label %m_end_63
m_next_73:
  br label %m_end_63
m_end_63:
  %r351 = load i64, ptr %r306
  %r352 = load ptr, ptr %r285
  call void @bs_dec_rc(ptr %r352)
  %r353 = load ptr, ptr %r282
  call void @bs_dec_rc(ptr %r353)
  %r354 = load ptr, ptr %r14
  call void @bs_dec_rc(ptr %r354)
  %r355 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r355)
  %r356 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r356)
  %r357 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r357)
  %r358 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r358)
  ret i64 %r351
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
  %r6 = call ptr @bs_str_concat(ptr %r5, ptr @.str_85)
  %r7 = call ptr @bs_fs_mkdir(ptr %r6)
  store ptr %r7, ptr %r8
  %r9 = load ptr, ptr %r1
  %r10 = call ptr @bs_str_concat(ptr %r9, ptr @.str_171)
  %r11 = call ptr @bs_fs_mkdir(ptr %r10)
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r1
  %r14 = call ptr @bs_str_concat(ptr %r13, ptr @.str_172)
  %r15 = load ptr, ptr %r1
  %r16 = call ptr @bs_fn_core_editor_bs_scaffold_toml(ptr %r15)
  %r17 = call ptr @bs_fs_write(ptr %r14, ptr %r16)
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r1
  %r20 = call ptr @bs_str_concat(ptr %r19, ptr @.str_173)
  %r21 = call ptr @bs_fn_core_editor_bs_scaffold_core_bs()
  %r22 = call ptr @bs_fs_write(ptr %r20, ptr %r21)
  store ptr %r22, ptr %r23
  %r24 = load ptr, ptr %r1
  %r25 = call ptr @bs_str_concat(ptr %r24, ptr @.str_174)
  %r26 = call ptr @bs_fn_core_editor_bs_scaffold_main_bs()
  %r27 = call ptr @bs_fs_write(ptr %r25, ptr %r26)
  store ptr %r27, ptr %r28
  %r29 = load ptr, ptr %r1
  %r30 = call ptr @bs_str_concat(ptr @.str_175, ptr %r29)
  %r31 = call ptr @bs_str_concat(ptr %r30, ptr @.str_46)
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
  %r29 = call i8 @bs_str_eq(ptr %r28, ptr @.str_176)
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
  %r45 = call ptr @bs_str_concat(ptr %r44, ptr @.str_31)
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
  %r63 = call i8 @bs_str_eq(ptr %r62, ptr @.str_177)
  %r64 = icmp ne i8 %r63, 0
  store i64 0, ptr %r65
  br i1 %r64, label %if_t_8, label %if_e_9
if_t_8:
  %r66 = load ptr, ptr %r20
  %r67 = getelementptr inbounds i8, ptr %r66, i64 24
  %r68 = load ptr, ptr %r67
  %r69 = call ptr @bs_str_split(ptr %r68, ptr @.str_164)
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
  %r137 = call i8 @bs_str_eq(ptr %r136, ptr @.str_178)
  %r138 = icmp ne i8 %r137, 0
  store i64 0, ptr %r139
  br i1 %r138, label %if_t_17, label %if_e_18
if_t_17:
  %r140 = load ptr, ptr %r20
  %r141 = getelementptr inbounds i8, ptr %r140, i64 24
  %r142 = load ptr, ptr %r141
  %r143 = call ptr @bs_str_split(ptr %r142, ptr @.str_164)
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
  %r233 = call i8 @bs_str_eq(ptr %r232, ptr @.str_179)
  %r234 = icmp ne i8 %r233, 0
  store i64 0, ptr %r235
  br i1 %r234, label %if_t_33, label %if_e_34
if_t_33:
  %r236 = load ptr, ptr %r20
  %r237 = getelementptr inbounds i8, ptr %r236, i64 24
  %r238 = load ptr, ptr %r237
  %r239 = call ptr @bs_str_split(ptr %r238, ptr @.str_164)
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
  %r301 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r300, ptr @.str_47)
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
  %r332 = call ptr @bs_str_concat(ptr @.str_180, ptr %r331)
  %r333 = call ptr @bs_str_concat(ptr %r332, ptr @.str_181)
  %r334 = load ptr, ptr %r321
  %r335 = getelementptr inbounds i8, ptr %r334, i64 12
  %r336 = load i32, ptr %r335
  %r337 = zext i32 %r336 to i64
  %r338 = call ptr @bs_int_to_str(i64 %r337)
  %r339 = call ptr @bs_str_concat(ptr %r333, ptr %r338)
  %r340 = call ptr @bs_str_concat(ptr %r339, ptr @.str_129)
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
  %r355 = call ptr @bs_str_concat(ptr @.str_111, ptr %r354)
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
  %r386 = call ptr @bs_str_concat(ptr @.str_182, ptr %r385)
  %r387 = call ptr @bs_str_concat(ptr %r386, ptr @.str_183)
  %r388 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r382, ptr %r387)
  store ptr %r388, ptr %r389
  %r390 = load ptr, ptr %r1
  %r391 = load ptr, ptr %r314
  %r392 = load ptr, ptr %r317
  %r393 = load ptr, ptr %r389
  %r394 = call i64 @bs_fn_boundaries_main_bs_build_project_with_mods(ptr %r390, ptr %r391, ptr %r392, ptr %r393, ptr @.str_184, i1 false, i1 false, i1 false, ptr @.str_4, ptr @.str_4)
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
  %r427 = call ptr @bs_str_concat(ptr @.str_185, ptr %r426)
  %r428 = call ptr @bs_str_concat(ptr %r427, ptr @.str_186)
  %r429 = load ptr, ptr %r424
  %r430 = call ptr @bs_str_concat(ptr %r428, ptr %r429)
  %r431 = call ptr @bs_str_concat(ptr %r430, ptr @.str_187)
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
  %r453 = call ptr @bs_str_concat(ptr @.str_188, ptr %r452)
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
  %r469 = call ptr @bs_str_concat(ptr @.str_185, ptr %r468)
  %r470 = call ptr @bs_str_concat(ptr %r469, ptr @.str_129)
  call void @bs_cli_print(ptr %r470)
  store i64 0, ptr %r466
  br label %if_x_80
if_e_79:
  %r471 = load i64, ptr %r9
  %r472 = call ptr @bs_int_to_str(i64 %r471)
  %r473 = call ptr @bs_str_concat(ptr @.str_189, ptr %r472)
  %r474 = call ptr @bs_str_concat(ptr %r473, ptr @.str_190)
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
  call void @bs_cli_print(ptr @.str_191)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_192)
  call void @bs_cli_print(ptr @.str_193)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_194)
  call void @bs_cli_print(ptr @.str_195)
  call void @bs_cli_print(ptr @.str_196)
  call void @bs_cli_print(ptr @.str_197)
  call void @bs_cli_print(ptr @.str_198)
  call void @bs_cli_print(ptr @.str_199)
  call void @bs_cli_print(ptr @.str_200)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_201)
  call void @bs_cli_print(ptr @.str_202)
  call void @bs_cli_print(ptr @.str_203)
  call void @bs_cli_print(ptr @.str_204)
  call void @bs_cli_print(ptr @.str_205)
  call void @bs_cli_print(ptr @.str_206)
  call void @bs_cli_print(ptr @.str_207)
  call void @bs_cli_print(ptr @.str_208)
  call void @bs_cli_print(ptr @.str_209)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_210)
  call void @bs_cli_print(ptr @.str_211)
  call void @bs_cli_print(ptr @.str_212)
  call void @bs_cli_print(ptr @.str_213)
  call void @bs_cli_print(ptr @.str_214)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_215)
  call void @bs_cli_print(ptr @.str_216)
  call void @bs_cli_print(ptr @.str_217)
  call void @bs_cli_print(ptr @.str_218)
  call void @bs_cli_print(ptr @.str_219)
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
  %r5 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r4, ptr @.str_47)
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
  %r20 = getelementptr inbounds i8, ptr %r19, i64 96
  %r21 = load ptr, ptr %r20
  %r22 = call ptr @bs_map_keys(ptr %r21)
  %r23 = getelementptr inbounds i8, ptr %r22, i64 12
  %r24 = load i32, ptr %r23
  %r25 = zext i32 %r24 to i64
  %r26 = icmp eq i64 %r25, 0
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_4, label %if_e_5
if_t_4:
  call void @bs_cli_print(ptr @.str_220)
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
  call void @bs_cli_print(ptr @.str_221)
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
  %r50 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r49, ptr @.str_87)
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
  call void @bs_cli_print(ptr @.str_222)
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
  %r99 = call ptr @bs_str_concat(ptr @.str_223, ptr %r98)
  %r100 = call ptr @bs_str_concat(ptr %r99, ptr @.str_224)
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
  %r128 = call ptr @bs_str_concat(ptr @.str_223, ptr %r127)
  %r129 = call ptr @bs_str_concat(ptr %r128, ptr @.str_225)
  %r130 = load ptr, ptr %r116
  %r131 = call ptr @bs_str_concat(ptr %r129, ptr %r130)
  %r132 = call ptr @bs_str_concat(ptr %r131, ptr @.str_226)
  %r133 = load ptr, ptr %r81
  %r134 = getelementptr inbounds i8, ptr %r133, i64 40
  %r135 = load ptr, ptr %r134
  %r136 = call ptr @bs_str_concat(ptr %r132, ptr %r135)
  %r137 = call ptr @bs_str_concat(ptr %r136, ptr @.str_110)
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
  %r158 = call ptr @bs_str_concat(ptr @.str_227, ptr %r157)
  %r159 = call ptr @bs_str_concat(ptr %r158, ptr @.str_228)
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
  call void @bs_inc_rc(ptr @.str_229)
  %r169 = ptrtoint ptr @.str_229 to i64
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
  store ptr @.str_230, ptr %r185
  %r186 = load ptr, ptr %r179
  %r187 = getelementptr inbounds i8, ptr %r186, i64 24
  %r188 = load ptr, ptr %r187
  %r189 = call i8 @bs_str_starts_with(ptr %r188, ptr @.str_52)
  %r190 = icmp ne i8 %r189, 0
  store i64 0, ptr %r191
  br i1 %r190, label %if_t_39, label %if_e_40
if_t_39:
  %r192 = call ptr @bs_list_alloc(i64 4)
  %r193 = getelementptr inbounds i8, ptr %r192, i64 24
  %r194 = load ptr, ptr %r193
  call void @bs_inc_rc(ptr @.str_56)
  %r195 = ptrtoint ptr @.str_56 to i64
  %r196 = getelementptr inbounds i64, ptr %r194, i64 0
  store i64 %r195, ptr %r196
  %r197 = load ptr, ptr %r179
  %r198 = getelementptr inbounds i8, ptr %r197, i64 32
  %r199 = load ptr, ptr %r198
  call void @bs_inc_rc(ptr %r199)
  %r200 = ptrtoint ptr %r199 to i64
  %r201 = getelementptr inbounds i64, ptr %r194, i64 1
  store i64 %r200, ptr %r201
  call void @bs_inc_rc(ptr @.str_231)
  %r202 = ptrtoint ptr @.str_231 to i64
  %r203 = getelementptr inbounds i64, ptr %r194, i64 2
  store i64 %r202, ptr %r203
  call void @bs_inc_rc(ptr @.str_54)
  %r204 = ptrtoint ptr @.str_54 to i64
  %r205 = getelementptr inbounds i64, ptr %r194, i64 3
  store i64 %r204, ptr %r205
  %r206 = call ptr @bs_proc_exec(ptr @.str_55, ptr %r192)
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
  %r232 = call i8 @bs_str_starts_with(ptr %r231, ptr @.str_36)
  %r233 = icmp ne i8 %r232, 0
  store i64 0, ptr %r234
  br i1 %r233, label %if_t_53, label %if_e_54
if_t_53:
  store ptr @.str_232, ptr %r185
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
  %r241 = call ptr @bs_str_concat(ptr %r240, ptr @.str_233)
  %r242 = load ptr, ptr %r179
  %r243 = getelementptr inbounds i8, ptr %r242, i64 24
  %r244 = load ptr, ptr %r243
  %r245 = call ptr @bs_str_concat(ptr %r241, ptr %r244)
  %r246 = call ptr @bs_str_concat(ptr %r245, ptr @.str_234)
  %r247 = load ptr, ptr %r185
  %r248 = call ptr @bs_str_concat(ptr %r246, ptr %r247)
  %r249 = call ptr @bs_str_concat(ptr %r248, ptr @.str_235)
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
  %r264 = call ptr @bs_str_concat(ptr @.str_236, ptr %r263)
  %r265 = call ptr @bs_str_concat(ptr %r264, ptr @.str_237)
  %r266 = load ptr, ptr %r179
  %r267 = getelementptr inbounds i8, ptr %r266, i64 32
  %r268 = load ptr, ptr %r267
  %r269 = call ptr @bs_str_concat(ptr %r265, ptr %r268)
  %r270 = call ptr @bs_str_concat(ptr %r269, ptr @.str_160)
  %r271 = load ptr, ptr %r185
  %r272 = call ptr @bs_str_concat(ptr %r270, ptr %r271)
  %r273 = call ptr @bs_str_concat(ptr %r272, ptr @.str_238)
  %r274 = load ptr, ptr %r260
  %r275 = call ptr @bs_str_concat(ptr %r273, ptr %r274)
  %r276 = call ptr @bs_str_concat(ptr %r275, ptr @.str_239)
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
  %r280 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r279, ptr @.str_87)
  %r281 = load ptr, ptr %r171
  %r282 = call ptr @bs_list_join(ptr %r281, ptr @.str_31)
  %r283 = call ptr @bs_str_concat(ptr %r282, ptr @.str_31)
  %r284 = call ptr @bs_fs_write(ptr %r280, ptr %r283)
  store ptr %r284, ptr %r285
  %r286 = load ptr, ptr %r36
  %r287 = getelementptr inbounds i8, ptr %r286, i64 12
  %r288 = load i32, ptr %r287
  %r289 = zext i32 %r288 to i64
  %r290 = call ptr @bs_int_to_str(i64 %r289)
  %r291 = call ptr @bs_str_concat(ptr @.str_240, ptr %r290)
  %r292 = call ptr @bs_str_concat(ptr %r291, ptr @.str_241)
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
  %r23 = alloca i64
  %r50 = alloca ptr
  %r52 = alloca i64
  %r58 = alloca ptr
  %r60 = alloca i64
  %r65 = alloca i64
  %r74 = alloca ptr
  %r76 = alloca i64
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
  call void @bs_cli_print(ptr @.str_242)
  %r22 = load i1, ptr %r21
  store i64 0, ptr %r23
  br i1 %r22, label %if_t_6, label %if_e_7
if_t_6:
  %r24 = call ptr @bs_list_alloc(i64 5)
  %r25 = getelementptr inbounds i8, ptr %r24, i64 24
  %r26 = load ptr, ptr %r25
  call void @bs_inc_rc(ptr @.str_244)
  %r27 = ptrtoint ptr @.str_244 to i64
  %r28 = getelementptr inbounds i64, ptr %r26, i64 0
  store i64 %r27, ptr %r28
  call void @bs_inc_rc(ptr @.str_245)
  %r29 = ptrtoint ptr @.str_245 to i64
  %r30 = getelementptr inbounds i64, ptr %r26, i64 1
  store i64 %r29, ptr %r30
  call void @bs_inc_rc(ptr @.str_246)
  %r31 = ptrtoint ptr @.str_246 to i64
  %r32 = getelementptr inbounds i64, ptr %r26, i64 2
  store i64 %r31, ptr %r32
  call void @bs_inc_rc(ptr @.str_247)
  %r33 = ptrtoint ptr @.str_247 to i64
  %r34 = getelementptr inbounds i64, ptr %r26, i64 3
  store i64 %r33, ptr %r34
  call void @bs_inc_rc(ptr @.str_248)
  %r35 = ptrtoint ptr @.str_248 to i64
  %r36 = getelementptr inbounds i64, ptr %r26, i64 4
  store i64 %r35, ptr %r36
  %r37 = call ptr @bs_proc_exec(ptr @.str_243, ptr %r24)
  %r38 = ptrtoint ptr %r37 to i64
  store i64 %r38, ptr %r23
  br label %if_x_8
if_e_7:
  %r39 = call ptr @bs_list_alloc(i64 2)
  %r40 = getelementptr inbounds i8, ptr %r39, i64 24
  %r41 = load ptr, ptr %r40
  call void @bs_inc_rc(ptr @.str_91)
  %r42 = ptrtoint ptr @.str_91 to i64
  %r43 = getelementptr inbounds i64, ptr %r41, i64 0
  store i64 %r42, ptr %r43
  call void @bs_inc_rc(ptr @.str_250)
  %r44 = ptrtoint ptr @.str_250 to i64
  %r45 = getelementptr inbounds i64, ptr %r41, i64 1
  store i64 %r44, ptr %r45
  %r46 = call ptr @bs_proc_exec(ptr @.str_249, ptr %r39)
  %r47 = ptrtoint ptr %r46 to i64
  store i64 %r47, ptr %r23
  br label %if_x_8
if_x_8:
  %r48 = load i64, ptr %r23
  %r49 = inttoptr i64 %r48 to ptr
  store ptr %r49, ptr %r50
  call void @bs_inc_rc(ptr %r49)
  %r51 = load ptr, ptr %r50
  store i64 0, ptr %r52
  %r53 = getelementptr inbounds i8, ptr %r51, i64 16
  %r54 = load i64, ptr %r53
  %r55 = icmp eq i64 %r54, 1
  br i1 %r55, label %m_arm_10, label %m_next_11
m_arm_10:
  %r56 = getelementptr inbounds i8, ptr %r51, i64 24
  %r57 = load i64, ptr %r56
  %r59 = inttoptr i64 %r57 to ptr
  store ptr %r59, ptr %r58
  store i64 0, ptr %r60
  br i1 true, label %if_t_12, label %if_e_13
if_t_12:
  %r61 = load ptr, ptr %r58
  %r62 = call i8 @bs_str_eq(ptr %r61, ptr @.str_4)
  %r63 = icmp ne i8 %r62, 0
  %r64 = xor i1 %r63, true
  store i64 0, ptr %r65
  br i1 %r64, label %if_t_15, label %if_e_16
if_t_15:
  %r66 = load ptr, ptr %r58
  call void @bs_cli_print(ptr %r66)
  store i64 0, ptr %r65
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r67 = load i64, ptr %r65
  store i64 0, ptr %r60
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r68 = load i64, ptr %r60
  store i64 %r68, ptr %r52
  br label %m_end_9
m_next_11:
  %r69 = getelementptr inbounds i8, ptr %r51, i64 16
  %r70 = load i64, ptr %r69
  %r71 = icmp eq i64 %r70, 0
  br i1 %r71, label %m_arm_18, label %m_next_19
m_arm_18:
  %r72 = getelementptr inbounds i8, ptr %r51, i64 24
  %r73 = load i64, ptr %r72
  %r75 = inttoptr i64 %r73 to ptr
  store ptr %r75, ptr %r74
  store i64 0, ptr %r76
  br i1 true, label %if_t_20, label %if_e_21
if_t_20:
  %r77 = load ptr, ptr %r74
  %r78 = call ptr @bs_str_concat(ptr @.str_251, ptr %r77)
  call void @bs_cli_print(ptr %r78)
  store i64 1, ptr %r76
  br label %if_x_22
if_e_21:
  br label %if_x_22
if_x_22:
  %r79 = load i64, ptr %r76
  store i64 %r79, ptr %r52
  br label %m_end_9
m_next_19:
  br label %m_end_9
m_end_9:
  %r80 = load i64, ptr %r52
  %r81 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r81)
  ret i64 %r80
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
  %r255 = alloca i1
  %r263 = alloca i64
  %r282 = alloca i64
  %r293 = alloca ptr
  %r297 = alloca i64
  %r307 = alloca i64
  %r320 = alloca i64
  %r330 = alloca i64
  %r336 = alloca i64
  %r347 = alloca ptr
  %r359 = alloca i64
  %r366 = alloca ptr
  %r371 = alloca ptr
  %r374 = alloca ptr
  %r401 = alloca i64
  %r407 = alloca i64
  %r418 = alloca ptr
  %r426 = alloca ptr
  %r431 = alloca ptr
  %r434 = alloca ptr
  %r439 = alloca i64
  %r457 = alloca i64
  %r459 = alloca i64
  %r464 = alloca i64
  %r470 = alloca ptr
  %r480 = alloca ptr
  %r483 = alloca ptr
  %r484 = alloca i64
  %r491 = alloca i64
  %r492 = alloca ptr
  %r503 = alloca ptr
  %r509 = alloca i64
  %r514 = alloca ptr
  %r522 = alloca i64
  %r541 = alloca ptr
  %r544 = alloca ptr
  %r546 = alloca i64
  %r549 = alloca ptr
  %r566 = alloca i64
  %r569 = alloca ptr
  %r572 = alloca ptr
  %r579 = alloca ptr
  %r584 = alloca ptr
  %r587 = alloca ptr
  %r590 = alloca ptr
  %r594 = alloca ptr
  %r596 = alloca i64
  %r599 = alloca ptr
  %r617 = alloca i64
  %r624 = alloca i64
  %r625 = alloca ptr
  %r650 = alloca i64
  %r656 = alloca i64
  %r667 = alloca ptr
  %r670 = alloca ptr
  %r673 = alloca ptr
  %r678 = alloca ptr
  %r680 = alloca i64
  %r683 = alloca ptr
  %r702 = alloca i64
  %r708 = alloca i64
  %r719 = alloca ptr
  %r722 = alloca ptr
  %r726 = alloca ptr
  %r728 = alloca i64
  %r731 = alloca ptr
  %r749 = alloca i64
  %r755 = alloca i64
  %r766 = alloca ptr
  %r771 = alloca i64
  %r778 = alloca i64
  %r784 = alloca ptr
  %r797 = alloca ptr
  %r804 = alloca ptr
  %r820 = alloca i64
  %r826 = alloca i64
  %r837 = alloca ptr
  %r843 = alloca i64
  %r854 = alloca ptr
  %r861 = alloca ptr
  %r877 = alloca i64
  %r883 = alloca i64
  %r894 = alloca ptr
  %r897 = alloca ptr
  %r903 = alloca i64
  %r916 = alloca ptr
  %r919 = alloca ptr
  %r923 = alloca i64
  %r926 = alloca i64
  %r946 = alloca ptr
  %r964 = alloca i64
  %r969 = alloca i64
  %r975 = alloca ptr
  %r985 = alloca ptr
  %r1001 = alloca i64
  %r1004 = alloca ptr
  %r1005 = alloca i64
  %r1012 = alloca i64
  %r1013 = alloca ptr
  %r1022 = alloca ptr
  %r1028 = alloca ptr
  %r1033 = alloca ptr
  %r1036 = alloca ptr
  %r1042 = alloca i64
  %r1048 = alloca i64
  %r1052 = alloca ptr
  %r1060 = alloca i1
  %r1065 = alloca i64
  %r1088 = alloca i64
  %r1095 = alloca ptr
  %r1100 = alloca ptr
  %r1103 = alloca ptr
  %r1106 = alloca ptr
  %r1110 = alloca ptr
  %r1116 = alloca i64
  %r1118 = alloca i64
  %r1132 = alloca i64
  %r1133 = alloca ptr
  %r1156 = alloca i64
  %r1158 = alloca i64
  %r1180 = alloca i64
  %r1186 = alloca i64
  %r1197 = alloca ptr
  %r1200 = alloca ptr
  %r1206 = alloca ptr
  %r1213 = alloca ptr
  %r1219 = alloca i64
  %r1222 = alloca ptr
  %r1228 = alloca ptr
  %r1232 = alloca ptr
  %r1240 = alloca ptr
  %r1245 = alloca i64
  %r1250 = alloca i64
  %r1252 = alloca i64
  %r1256 = alloca ptr
  %r1286 = alloca i64
  %r1287 = alloca ptr
  %r1309 = alloca i64
  %r1316 = alloca ptr
  %r1321 = alloca ptr
  %r1324 = alloca ptr
  %r1330 = alloca i64
  %r1348 = alloca ptr
  %r1351 = alloca ptr
  %r1356 = alloca i64
  %r1362 = alloca i64
  %r1370 = alloca i64
  %r1371 = alloca ptr
  %r1383 = alloca ptr
  %r1388 = alloca ptr
  %r1399 = alloca ptr
  %r1403 = alloca ptr
  %r1407 = alloca ptr
  %r1412 = alloca i64
  %r1415 = alloca i64
  %r1418 = alloca i64
  %r1424 = alloca i64
  %r1459 = alloca i64
  %r1465 = alloca i64
  %r1476 = alloca ptr
  %r1482 = alloca i64
  %r1494 = alloca ptr
  %r1500 = alloca ptr
  %r1507 = alloca ptr
  %r1510 = alloca ptr
  %r1513 = alloca ptr
  %r1520 = alloca i64
  %r1521 = alloca ptr
  %r1533 = alloca ptr
  %r1538 = alloca ptr
  %r1544 = alloca ptr
  %r1552 = alloca i64
  %r1575 = alloca i64
  %r1581 = alloca i64
  %r1592 = alloca ptr
  %r1598 = alloca i64
  %r1611 = alloca ptr
  %r1617 = alloca i64
  %r1628 = alloca ptr
  %r1634 = alloca ptr
  %r1641 = alloca ptr
  %r1647 = alloca i64
  %r1664 = alloca ptr
  %r1668 = alloca ptr
  %r1673 = alloca i64
  %r1701 = alloca i64
  %r1707 = alloca i64
  %r1718 = alloca ptr
  %r1732 = alloca i64
  %r1739 = alloca ptr
  %r1744 = alloca ptr
  %r1747 = alloca ptr
  %r1749 = alloca i64
  %r1754 = alloca ptr
  %r1759 = alloca i64
  %r1767 = alloca i64
  %r1789 = alloca ptr
  %r1795 = alloca i64
  %r1806 = alloca ptr
  %r1827 = alloca i64
  %r1834 = alloca ptr
  %r1839 = alloca ptr
  %r1842 = alloca ptr
  %r1850 = alloca ptr
  %r1855 = alloca i64
  %r1858 = alloca i64
  %r1871 = alloca i64
  %r1877 = alloca ptr
  %r1879 = alloca i64
  %r1882 = alloca ptr
  %r1887 = alloca i64
  %r1904 = alloca ptr
  %r1906 = alloca i64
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
  %r47 = call i8 @bs_str_eq(ptr %r46, ptr @.str_252)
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
  %r55 = call i8 @bs_str_eq(ptr %r54, ptr @.str_253)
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
  %r80 = call i8 @bs_str_eq(ptr %r79, ptr @.str_43)
  %r81 = icmp ne i8 %r80, 0
  store i1 %r81, ptr %r78
  br i1 %r81, label %sc_end_16, label %sc_rhs_15
sc_rhs_15:
  %r82 = load ptr, ptr %r36
  %r83 = call i8 @bs_str_eq(ptr %r82, ptr @.str_254)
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
  %r108 = call i8 @bs_str_eq(ptr %r107, ptr @.str_255)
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
  %r132 = call i8 @bs_str_eq(ptr %r131, ptr @.str_256)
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
  %r155 = call i8 @bs_str_eq(ptr %r154, ptr @.str_257)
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
  %r162 = call i8 @bs_str_eq(ptr %r161, ptr @.str_258)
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
  %r169 = call i8 @bs_str_eq(ptr %r168, ptr @.str_259)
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
  %r176 = call i8 @bs_str_eq(ptr %r175, ptr @.str_260)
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
  %r183 = call i8 @bs_str_eq(ptr %r182, ptr @.str_261)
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
  %r190 = call i8 @bs_str_eq(ptr %r189, ptr @.str_262)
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
  %r197 = call i8 @bs_str_eq(ptr %r196, ptr @.str_263)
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
  %r204 = call i8 @bs_str_eq(ptr %r203, ptr @.str_264)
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
  %r211 = call i8 @bs_str_eq(ptr %r210, ptr @.str_265)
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
  %r218 = call i8 @bs_str_eq(ptr %r217, ptr @.str_266)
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
  %r226 = call i8 @bs_str_eq(ptr %r225, ptr @.str_267)
  %r227 = icmp ne i8 %r226, 0
  store i1 %r227, ptr %r224
  br i1 %r227, label %sc_end_63, label %sc_rhs_62
sc_rhs_62:
  %r228 = load ptr, ptr %r36
  %r229 = call i8 @bs_str_eq(ptr %r228, ptr @.str_268)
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
  %r239 = call i8 @bs_str_eq(ptr %r238, ptr @.str_269)
  %r240 = icmp ne i8 %r239, 0
  store i1 %r240, ptr %r237
  br i1 %r240, label %sc_end_68, label %sc_rhs_67
sc_rhs_67:
  %r241 = load ptr, ptr %r36
  %r242 = call i8 @bs_str_eq(ptr %r241, ptr @.str_270)
  %r243 = icmp ne i8 %r242, 0
  store i1 %r243, ptr %r237
  br label %sc_end_68
sc_end_68:
  %r244 = load i1, ptr %r237
  store i1 %r244, ptr %r236
  br i1 %r244, label %sc_end_70, label %sc_rhs_69
sc_rhs_69:
  %r245 = load ptr, ptr %r36
  %r246 = call i8 @bs_str_eq(ptr %r245, ptr @.str_271)
  %r247 = icmp ne i8 %r246, 0
  store i1 %r247, ptr %r236
  br label %sc_end_70
sc_end_70:
  %r248 = load i1, ptr %r236
  store i64 0, ptr %r249
  br i1 %r248, label %if_t_71, label %if_e_72
if_t_71:
  call void @bs_cli_print(ptr @.str_272)
  %r250 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r250)
  %r251 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r251)
  %r252 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r252)
  %r253 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r253)
  ret i64 0
if_e_72:
  br label %if_x_73
if_x_73:
  %r254 = load i64, ptr %r249
  %r256 = load ptr, ptr %r36
  %r257 = call i8 @bs_str_eq(ptr %r256, ptr @.str_273)
  %r258 = icmp ne i8 %r257, 0
  store i1 %r258, ptr %r255
  br i1 %r258, label %sc_end_75, label %sc_rhs_74
sc_rhs_74:
  %r259 = load ptr, ptr %r36
  %r260 = call i8 @bs_str_eq(ptr %r259, ptr @.str_274)
  %r261 = icmp ne i8 %r260, 0
  store i1 %r261, ptr %r255
  br label %sc_end_75
sc_end_75:
  %r262 = load i1, ptr %r255
  store i64 0, ptr %r263
  br i1 %r262, label %if_t_76, label %if_e_77
if_t_76:
  %r264 = call i64 @bs_fn_boundaries_main_bs_print_help()
  %r265 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r265)
  %r266 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r266)
  %r267 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r267)
  %r268 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r268)
  ret i64 0
if_e_77:
  br label %if_x_78
if_x_78:
  %r269 = load i64, ptr %r263
  %r270 = load ptr, ptr %r18
  %r271 = load ptr, ptr %r36
  call void @bs_inc_rc(ptr %r271)
  %r272 = ptrtoint ptr %r271 to i64
  %r273 = call ptr @bs_list_push(ptr %r270, i64 %r272)
  store ptr %r273, ptr %r18
  %r274 = load i64, ptr %r22
  %r275 = add i64 %r274, 1
  store i64 %r275, ptr %r22
  %r276 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r276)
  br label %w_c_1
w_e_3:
  %r277 = load ptr, ptr %r18
  %r278 = getelementptr inbounds i8, ptr %r277, i64 12
  %r279 = load i32, ptr %r278
  %r280 = zext i32 %r279 to i64
  %r281 = icmp sgt i64 %r280, 0
  store i64 0, ptr %r282
  br i1 %r281, label %if_t_79, label %if_e_80
if_t_79:
  %r283 = load ptr, ptr %r18
  %r284 = getelementptr inbounds i8, ptr %r283, i64 24
  %r285 = load ptr, ptr %r284
  %r286 = getelementptr inbounds i64, ptr %r285, i64 0
  %r287 = load i64, ptr %r286
  %r288 = inttoptr i64 %r287 to ptr
  call void @bs_inc_rc(ptr %r288)
  %r289 = ptrtoint ptr %r288 to i64
  store i64 %r289, ptr %r282
  br label %if_x_81
if_e_80:
  %r290 = ptrtoint ptr @.str_275 to i64
  store i64 %r290, ptr %r282
  br label %if_x_81
if_x_81:
  %r291 = load i64, ptr %r282
  %r292 = inttoptr i64 %r291 to ptr
  store ptr %r292, ptr %r293
  call void @bs_inc_rc(ptr %r292)
  %r294 = load ptr, ptr %r293
  %r295 = call i8 @bs_str_eq(ptr %r294, ptr @.str_276)
  %r296 = icmp ne i8 %r295, 0
  store i64 0, ptr %r297
  br i1 %r296, label %if_t_82, label %if_e_83
if_t_82:
  %r298 = call i64 @bs_fn_boundaries_main_bs_print_help()
  %r299 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r299)
  %r300 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r300)
  %r301 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r301)
  %r302 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r302)
  ret i64 0
if_e_83:
  br label %if_x_84
if_x_84:
  %r303 = load i64, ptr %r297
  %r304 = load ptr, ptr %r293
  %r305 = call i8 @bs_str_eq(ptr %r304, ptr @.str_277)
  %r306 = icmp ne i8 %r305, 0
  store i64 0, ptr %r307
  br i1 %r306, label %if_t_85, label %if_e_86
if_t_85:
  %r308 = load ptr, ptr %r3
  %r309 = load i1, ptr %r12
  %r310 = load i1, ptr %r13
  %r311 = call i64 @bs_fn_boundaries_main_bs_cmd_deps(ptr %r308, i1 %r309, i1 %r310)
  %r312 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r312)
  %r313 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r313)
  %r314 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r314)
  %r315 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r315)
  ret i64 %r311
if_e_86:
  br label %if_x_87
if_x_87:
  %r316 = load i64, ptr %r307
  %r317 = load ptr, ptr %r293
  %r318 = call i8 @bs_str_eq(ptr %r317, ptr @.str_278)
  %r319 = icmp ne i8 %r318, 0
  store i64 0, ptr %r320
  br i1 %r319, label %if_t_88, label %if_e_89
if_t_88:
  %r321 = call i64 @bs_fn_boundaries_main_bs_cmd_upgrade()
  %r322 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r322)
  %r323 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r323)
  %r324 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r324)
  %r325 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r325)
  ret i64 %r321
if_e_89:
  br label %if_x_90
if_x_90:
  %r326 = load i64, ptr %r320
  %r327 = load ptr, ptr %r293
  %r328 = call i8 @bs_str_eq(ptr %r327, ptr @.str_279)
  %r329 = icmp ne i8 %r328, 0
  store i64 0, ptr %r330
  br i1 %r329, label %if_t_91, label %if_e_92
if_t_91:
  %r331 = load ptr, ptr %r18
  %r332 = getelementptr inbounds i8, ptr %r331, i64 12
  %r333 = load i32, ptr %r332
  %r334 = zext i32 %r333 to i64
  %r335 = icmp sgt i64 %r334, 1
  store i64 0, ptr %r336
  br i1 %r335, label %if_t_94, label %if_e_95
if_t_94:
  %r337 = load ptr, ptr %r18
  %r338 = getelementptr inbounds i8, ptr %r337, i64 24
  %r339 = load ptr, ptr %r338
  %r340 = getelementptr inbounds i64, ptr %r339, i64 1
  %r341 = load i64, ptr %r340
  %r342 = inttoptr i64 %r341 to ptr
  call void @bs_inc_rc(ptr %r342)
  %r343 = ptrtoint ptr %r342 to i64
  store i64 %r343, ptr %r336
  br label %if_x_96
if_e_95:
  %r344 = ptrtoint ptr @.str_280 to i64
  store i64 %r344, ptr %r336
  br label %if_x_96
if_x_96:
  %r345 = load i64, ptr %r336
  %r346 = inttoptr i64 %r345 to ptr
  store ptr %r346, ptr %r347
  call void @bs_inc_rc(ptr %r346)
  %r348 = load ptr, ptr %r347
  %r349 = call i64 @bs_fn_boundaries_main_bs_cmd_init(ptr %r348)
  %r350 = load ptr, ptr %r347
  call void @bs_dec_rc(ptr %r350)
  %r351 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r351)
  %r352 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r352)
  %r353 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r353)
  %r354 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r354)
  ret i64 %r349
if_e_92:
  br label %if_x_93
if_x_93:
  %r355 = load i64, ptr %r330
  %r356 = load ptr, ptr %r293
  %r357 = call i8 @bs_str_eq(ptr %r356, ptr @.str_281)
  %r358 = icmp ne i8 %r357, 0
  store i64 0, ptr %r359
  br i1 %r358, label %if_t_97, label %if_e_98
if_t_97:
  %r360 = load ptr, ptr %r3
  %r361 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r360, ptr @.str_47)
  %r362 = call ptr @bs_fs_read(ptr %r361)
  %r363 = getelementptr inbounds i8, ptr %r362, i64 16
  %r364 = load i64, ptr %r363
  %r365 = icmp eq i64 %r364, 0
  br i1 %r365, label %coal_fb_100, label %coal_ok_101
coal_fb_100:
  store ptr @.str_4, ptr %r366
  br label %coal_end_102
coal_ok_101:
  %r367 = getelementptr inbounds i8, ptr %r362, i64 24
  %r368 = load i64, ptr %r367
  %r369 = inttoptr i64 %r368 to ptr
  store ptr %r369, ptr %r366
  br label %coal_end_102
coal_end_102:
  %r370 = load ptr, ptr %r366
  store ptr %r370, ptr %r371
  call void @bs_inc_rc(ptr %r370)
  %r372 = load ptr, ptr %r371
  %r373 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r372)
  store ptr %r373, ptr %r374
  %r375 = load ptr, ptr %r374
  %r376 = getelementptr inbounds i8, ptr %r375, i64 16
  %r377 = load ptr, ptr %r376
  %r378 = call ptr @bs_str_concat(ptr @.str_282, ptr %r377)
  %r379 = call ptr @bs_str_concat(ptr %r378, ptr @.str_283)
  %r380 = load ptr, ptr %r374
  %r381 = getelementptr inbounds i8, ptr %r380, i64 24
  %r382 = load ptr, ptr %r381
  %r383 = call ptr @bs_str_concat(ptr %r379, ptr %r382)
  %r384 = call ptr @bs_str_concat(ptr %r383, ptr @.str_284)
  %r385 = load ptr, ptr %r374
  %r386 = getelementptr inbounds i8, ptr %r385, i64 32
  %r387 = load i1, ptr %r386
  %r388 = zext i1 %r387 to i8
  %r389 = call ptr @bs_bool_to_str(i8 %r388)
  %r390 = call ptr @bs_str_concat(ptr %r384, ptr %r389)
  call void @bs_cli_print(ptr %r390)
  %r391 = load ptr, ptr %r374
  call void @bs_dec_rc(ptr %r391)
  %r392 = load ptr, ptr %r371
  call void @bs_dec_rc(ptr %r392)
  %r393 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r393)
  %r394 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r394)
  %r395 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r395)
  %r396 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r396)
  ret i64 0
if_e_98:
  br label %if_x_99
if_x_99:
  %r397 = load i64, ptr %r359
  %r398 = load ptr, ptr %r293
  %r399 = call i8 @bs_str_eq(ptr %r398, ptr @.str_285)
  %r400 = icmp ne i8 %r399, 0
  store i64 0, ptr %r401
  br i1 %r400, label %if_t_103, label %if_e_104
if_t_103:
  %r402 = load ptr, ptr %r18
  %r403 = getelementptr inbounds i8, ptr %r402, i64 12
  %r404 = load i32, ptr %r403
  %r405 = zext i32 %r404 to i64
  %r406 = icmp sgt i64 %r405, 1
  store i64 0, ptr %r407
  br i1 %r406, label %if_t_106, label %if_e_107
if_t_106:
  %r408 = load ptr, ptr %r18
  %r409 = getelementptr inbounds i8, ptr %r408, i64 24
  %r410 = load ptr, ptr %r409
  %r411 = getelementptr inbounds i64, ptr %r410, i64 1
  %r412 = load i64, ptr %r411
  %r413 = inttoptr i64 %r412 to ptr
  call void @bs_inc_rc(ptr %r413)
  %r414 = ptrtoint ptr %r413 to i64
  store i64 %r414, ptr %r407
  br label %if_x_108
if_e_107:
  %r415 = ptrtoint ptr @.str_286 to i64
  store i64 %r415, ptr %r407
  br label %if_x_108
if_x_108:
  %r416 = load i64, ptr %r407
  %r417 = inttoptr i64 %r416 to ptr
  store ptr %r417, ptr %r418
  call void @bs_inc_rc(ptr %r417)
  %r419 = load ptr, ptr %r3
  %r420 = load ptr, ptr %r418
  %r421 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r419, ptr %r420)
  %r422 = call ptr @bs_fs_read(ptr %r421)
  %r423 = getelementptr inbounds i8, ptr %r422, i64 16
  %r424 = load i64, ptr %r423
  %r425 = icmp eq i64 %r424, 0
  br i1 %r425, label %coal_fb_109, label %coal_ok_110
coal_fb_109:
  store ptr @.str_4, ptr %r426
  br label %coal_end_111
coal_ok_110:
  %r427 = getelementptr inbounds i8, ptr %r422, i64 24
  %r428 = load i64, ptr %r427
  %r429 = inttoptr i64 %r428 to ptr
  store ptr %r429, ptr %r426
  br label %coal_end_111
coal_end_111:
  %r430 = load ptr, ptr %r426
  store ptr %r430, ptr %r431
  call void @bs_inc_rc(ptr %r430)
  %r432 = load ptr, ptr %r431
  %r433 = call ptr @bs_fn_core_lexer_bs_tokenize(ptr %r432)
  store ptr %r433, ptr %r434
  %r435 = load ptr, ptr %r434
  %r436 = getelementptr inbounds i8, ptr %r435, i64 12
  %r437 = load i32, ptr %r436
  %r438 = zext i32 %r437 to i64
  store i64 %r438, ptr %r439
  %r440 = load ptr, ptr %r418
  %r441 = call ptr @bs_str_concat(ptr %r440, ptr @.str_287)
  %r442 = load i64, ptr %r439
  %r443 = call ptr @bs_int_to_str(i64 %r442)
  %r444 = call ptr @bs_str_concat(ptr %r441, ptr %r443)
  %r445 = call ptr @bs_str_concat(ptr %r444, ptr @.str_288)
  call void @bs_cli_print(ptr %r445)
  %r446 = load ptr, ptr %r434
  call void @bs_dec_rc(ptr %r446)
  %r447 = load ptr, ptr %r431
  call void @bs_dec_rc(ptr %r447)
  %r448 = load ptr, ptr %r418
  call void @bs_dec_rc(ptr %r448)
  %r449 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r449)
  %r450 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r450)
  %r451 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r451)
  %r452 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r452)
  ret i64 0
if_e_104:
  br label %if_x_105
if_x_105:
  %r453 = load i64, ptr %r401
  %r454 = load ptr, ptr %r293
  %r455 = call i8 @bs_str_eq(ptr %r454, ptr @.str_275)
  %r456 = icmp ne i8 %r455, 0
  store i64 0, ptr %r457
  br i1 %r456, label %if_t_112, label %if_e_113
if_t_112:
  %r458 = load i1, ptr %r7
  store i64 0, ptr %r459
  br i1 %r458, label %if_t_115, label %if_e_116
if_t_115:
  %r460 = load ptr, ptr %r15
  %r461 = call i8 @bs_str_eq(ptr %r460, ptr @.str_4)
  %r462 = icmp ne i8 %r461, 0
  %r463 = xor i1 %r462, true
  store i64 0, ptr %r464
  br i1 %r463, label %if_t_118, label %if_e_119
if_t_118:
  %r465 = load ptr, ptr %r15
  %r466 = call ptr @bs_fs_read(ptr %r465)
  %r467 = getelementptr inbounds i8, ptr %r466, i64 16
  %r468 = load i64, ptr %r467
  %r469 = icmp eq i64 %r468, 0
  br i1 %r469, label %coal_fb_121, label %coal_ok_122
coal_fb_121:
  store ptr @.str_4, ptr %r470
  br label %coal_end_123
coal_ok_122:
  %r471 = getelementptr inbounds i8, ptr %r466, i64 24
  %r472 = load i64, ptr %r471
  %r473 = inttoptr i64 %r472 to ptr
  store ptr %r473, ptr %r470
  br label %coal_end_123
coal_end_123:
  %r474 = load ptr, ptr %r470
  call void @bs_inc_rc(ptr %r474)
  %r475 = ptrtoint ptr %r474 to i64
  store i64 %r475, ptr %r464
  br label %if_x_120
if_e_119:
  %r476 = call ptr @bs_cli_read_stdin()
  %r477 = ptrtoint ptr %r476 to i64
  store i64 %r477, ptr %r464
  br label %if_x_120
if_x_120:
  %r478 = load i64, ptr %r464
  %r479 = inttoptr i64 %r478 to ptr
  store ptr %r479, ptr %r480
  call void @bs_inc_rc(ptr %r479)
  %r481 = load ptr, ptr %r480
  %r482 = call ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr %r481)
  store ptr %r482, ptr %r483
  store i64 0, ptr %r484
  %r485 = load ptr, ptr %r483
  %r486 = getelementptr inbounds i8, ptr %r485, i64 12
  %r487 = load i32, ptr %r486
  %r488 = zext i32 %r487 to i64
  %r489 = getelementptr inbounds i8, ptr %r485, i64 24
  %r490 = load ptr, ptr %r489
  store i64 0, ptr %r491
  br label %f_c_124
f_c_124:
  %r493 = load i64, ptr %r491
  %r494 = icmp slt i64 %r493, %r488
  br i1 %r494, label %f_b_125, label %f_e_127
f_b_125:
  %r495 = getelementptr inbounds i64, ptr %r490, i64 %r493
  %r496 = load i64, ptr %r495
  %r497 = inttoptr i64 %r496 to ptr
  store ptr %r497, ptr %r492
  %r498 = load ptr, ptr %r3
  %r499 = load ptr, ptr %r492
  %r500 = getelementptr inbounds i8, ptr %r499, i64 16
  %r501 = load ptr, ptr %r500
  %r502 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r498, ptr %r501)
  store ptr %r502, ptr %r503
  %r504 = load ptr, ptr %r503
  %r505 = call i8 @bs_fs_exists(ptr %r504)
  %r506 = icmp ne i8 %r505, 0
  %r508 = xor i1 %r506, true
  store i64 0, ptr %r509
  br i1 %r508, label %if_t_128, label %if_e_129
if_t_128:
  %r510 = load ptr, ptr %r503
  %r511 = load ptr, ptr %r492
  %r512 = call ptr @bs_fn_core_editor_bs_materialize_map_file(ptr %r511)
  %r513 = call ptr @bs_fs_write(ptr %r510, ptr %r512)
  store ptr %r513, ptr %r514
  %r515 = load i64, ptr %r484
  %r516 = add i64 %r515, 1
  store i64 %r516, ptr %r484
  %r517 = load ptr, ptr %r514
  call void @bs_dec_rc(ptr %r517)
  store i64 0, ptr %r509
  br label %if_x_130
if_e_129:
  br label %if_x_130
if_x_130:
  %r518 = load i64, ptr %r509
  %r519 = load ptr, ptr %r503
  call void @bs_dec_rc(ptr %r519)
  br label %f_s_126
f_s_126:
  %r520 = add i64 %r493, 1
  store i64 %r520, ptr %r491
  br label %f_c_124
f_e_127:
  %r521 = load i1, ptr %r4
  store i64 0, ptr %r522
  br i1 %r521, label %if_t_131, label %if_e_132
if_t_131:
  %r523 = load i64, ptr %r484
  %r524 = call ptr @bs_int_to_str(i64 %r523)
  %r525 = call ptr @bs_str_concat(ptr @.str_289, ptr %r524)
  %r526 = call ptr @bs_str_concat(ptr %r525, ptr @.str_129)
  call void @bs_cli_print(ptr %r526)
  store i64 0, ptr %r522
  br label %if_x_133
if_e_132:
  %r527 = load i64, ptr %r484
  %r528 = call ptr @bs_int_to_str(i64 %r527)
  %r529 = call ptr @bs_str_concat(ptr @.str_290, ptr %r528)
  %r530 = call ptr @bs_str_concat(ptr %r529, ptr @.str_291)
  call void @bs_cli_print(ptr %r530)
  store i64 0, ptr %r522
  br label %if_x_133
if_x_133:
  %r531 = load i64, ptr %r522
  %r532 = load ptr, ptr %r483
  call void @bs_dec_rc(ptr %r532)
  %r533 = load ptr, ptr %r480
  call void @bs_dec_rc(ptr %r533)
  %r534 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r534)
  %r535 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r535)
  %r536 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r536)
  %r537 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r537)
  ret i64 0
if_e_116:
  br label %if_x_117
if_x_117:
  %r538 = load i64, ptr %r459
  %r539 = load ptr, ptr %r3
  %r540 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r539)
  store ptr %r540, ptr %r541
  %r542 = load ptr, ptr %r541
  %r543 = call ptr @bs_fn_core_graph_bs_render_project_map(ptr %r542)
  store ptr %r543, ptr %r544
  %r545 = load i1, ptr %r4
  store i64 0, ptr %r546
  br i1 %r545, label %if_t_134, label %if_e_135
if_t_134:
  %r547 = load ptr, ptr %r544
  %r548 = call ptr @bs_json_escape(ptr %r547)
  store ptr %r548, ptr %r549
  %r550 = load ptr, ptr %r549
  %r551 = call ptr @bs_str_concat(ptr @.str_292, ptr %r550)
  %r552 = call ptr @bs_str_concat(ptr %r551, ptr @.str_187)
  call void @bs_cli_print(ptr %r552)
  %r553 = load ptr, ptr %r549
  call void @bs_dec_rc(ptr %r553)
  store i64 0, ptr %r546
  br label %if_x_136
if_e_135:
  %r554 = load ptr, ptr %r544
  call void @bs_cli_print(ptr %r554)
  store i64 0, ptr %r546
  br label %if_x_136
if_x_136:
  %r555 = load i64, ptr %r546
  %r556 = load ptr, ptr %r544
  call void @bs_dec_rc(ptr %r556)
  %r557 = load ptr, ptr %r541
  call void @bs_dec_rc(ptr %r557)
  %r558 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r558)
  %r559 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r559)
  %r560 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r560)
  %r561 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r561)
  ret i64 0
if_e_113:
  br label %if_x_114
if_x_114:
  %r562 = load i64, ptr %r457
  %r563 = load ptr, ptr %r293
  %r564 = call i8 @bs_str_eq(ptr %r563, ptr @.str_293)
  %r565 = icmp ne i8 %r564, 0
  store i64 0, ptr %r566
  br i1 %r565, label %if_t_137, label %if_e_138
if_t_137:
  %r567 = load ptr, ptr %r3
  %r568 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r567)
  store ptr %r568, ptr %r569
  %r570 = load ptr, ptr %r569
  %r571 = call ptr @bs_fn_core_graph_bs_render_project_map(ptr %r570)
  store ptr %r571, ptr %r572
  %r573 = load ptr, ptr %r3
  %r574 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r573, ptr @.str_47)
  %r575 = call ptr @bs_fs_read(ptr %r574)
  %r576 = getelementptr inbounds i8, ptr %r575, i64 16
  %r577 = load i64, ptr %r576
  %r578 = icmp eq i64 %r577, 0
  br i1 %r578, label %coal_fb_140, label %coal_ok_141
coal_fb_140:
  store ptr @.str_4, ptr %r579
  br label %coal_end_142
coal_ok_141:
  %r580 = getelementptr inbounds i8, ptr %r575, i64 24
  %r581 = load i64, ptr %r580
  %r582 = inttoptr i64 %r581 to ptr
  store ptr %r582, ptr %r579
  br label %coal_end_142
coal_end_142:
  %r583 = load ptr, ptr %r579
  store ptr %r583, ptr %r584
  call void @bs_inc_rc(ptr %r583)
  %r585 = load ptr, ptr %r584
  %r586 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r585)
  store ptr %r586, ptr %r587
  %r588 = load ptr, ptr %r3
  %r589 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r588)
  store ptr %r589, ptr %r590
  %r591 = load ptr, ptr %r587
  %r592 = load ptr, ptr %r590
  %r593 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r591, ptr %r592)
  store ptr %r593, ptr %r594
  %r595 = load i1, ptr %r4
  store i64 0, ptr %r596
  br i1 %r595, label %if_t_143, label %if_e_144
if_t_143:
  %r597 = load ptr, ptr %r572
  %r598 = call ptr @bs_json_escape(ptr %r597)
  store ptr %r598, ptr %r599
  %r600 = load ptr, ptr %r599
  %r601 = call ptr @bs_str_concat(ptr @.str_292, ptr %r600)
  %r602 = call ptr @bs_str_concat(ptr %r601, ptr @.str_294)
  %r603 = load ptr, ptr %r594
  %r604 = getelementptr inbounds i8, ptr %r603, i64 12
  %r605 = load i32, ptr %r604
  %r606 = zext i32 %r605 to i64
  %r607 = call ptr @bs_int_to_str(i64 %r606)
  %r608 = call ptr @bs_str_concat(ptr %r602, ptr %r607)
  %r609 = call ptr @bs_str_concat(ptr %r608, ptr @.str_129)
  call void @bs_cli_print(ptr %r609)
  %r610 = load ptr, ptr %r599
  call void @bs_dec_rc(ptr %r610)
  store i64 0, ptr %r596
  br label %if_x_145
if_e_144:
  call void @bs_cli_print(ptr @.str_295)
  %r611 = load ptr, ptr %r572
  call void @bs_cli_print(ptr %r611)
  %r612 = load ptr, ptr %r594
  %r613 = getelementptr inbounds i8, ptr %r612, i64 12
  %r614 = load i32, ptr %r613
  %r615 = zext i32 %r614 to i64
  %r616 = icmp sgt i64 %r615, 0
  store i64 0, ptr %r617
  br i1 %r616, label %if_t_146, label %if_e_147
if_t_146:
  call void @bs_cli_print(ptr @.str_296)
  %r618 = load ptr, ptr %r594
  %r619 = getelementptr inbounds i8, ptr %r618, i64 12
  %r620 = load i32, ptr %r619
  %r621 = zext i32 %r620 to i64
  %r622 = getelementptr inbounds i8, ptr %r618, i64 24
  %r623 = load ptr, ptr %r622
  store i64 0, ptr %r624
  br label %f_c_149
f_c_149:
  %r626 = load i64, ptr %r624
  %r627 = icmp slt i64 %r626, %r621
  br i1 %r627, label %f_b_150, label %f_e_152
f_b_150:
  %r628 = getelementptr inbounds i64, ptr %r623, i64 %r626
  %r629 = load i64, ptr %r628
  %r630 = inttoptr i64 %r629 to ptr
  store ptr %r630, ptr %r625
  %r631 = load ptr, ptr %r625
  %r632 = call ptr @bs_str_concat(ptr @.str_111, ptr %r631)
  call void @bs_cli_print(ptr %r632)
  br label %f_s_151
f_s_151:
  %r633 = add i64 %r626, 1
  store i64 %r633, ptr %r624
  br label %f_c_149
f_e_152:
  store i64 0, ptr %r617
  br label %if_x_148
if_e_147:
  br label %if_x_148
if_x_148:
  %r634 = load i64, ptr %r617
  store i64 %r634, ptr %r596
  br label %if_x_145
if_x_145:
  %r635 = load i64, ptr %r596
  %r636 = load ptr, ptr %r594
  call void @bs_dec_rc(ptr %r636)
  %r637 = load ptr, ptr %r590
  call void @bs_dec_rc(ptr %r637)
  %r638 = load ptr, ptr %r587
  call void @bs_dec_rc(ptr %r638)
  %r639 = load ptr, ptr %r584
  call void @bs_dec_rc(ptr %r639)
  %r640 = load ptr, ptr %r572
  call void @bs_dec_rc(ptr %r640)
  %r641 = load ptr, ptr %r569
  call void @bs_dec_rc(ptr %r641)
  %r642 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r642)
  %r643 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r643)
  %r644 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r644)
  %r645 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r645)
  ret i64 0
if_e_138:
  br label %if_x_139
if_x_139:
  %r646 = load i64, ptr %r566
  %r647 = load ptr, ptr %r293
  %r648 = call i8 @bs_str_eq(ptr %r647, ptr @.str_297)
  %r649 = icmp ne i8 %r648, 0
  store i64 0, ptr %r650
  br i1 %r649, label %if_t_153, label %if_e_154
if_t_153:
  %r651 = load ptr, ptr %r18
  %r652 = getelementptr inbounds i8, ptr %r651, i64 12
  %r653 = load i32, ptr %r652
  %r654 = zext i32 %r653 to i64
  %r655 = icmp sgt i64 %r654, 1
  store i64 0, ptr %r656
  br i1 %r655, label %if_t_156, label %if_e_157
if_t_156:
  %r657 = load ptr, ptr %r18
  %r658 = getelementptr inbounds i8, ptr %r657, i64 24
  %r659 = load ptr, ptr %r658
  %r660 = getelementptr inbounds i64, ptr %r659, i64 1
  %r661 = load i64, ptr %r660
  %r662 = inttoptr i64 %r661 to ptr
  call void @bs_inc_rc(ptr %r662)
  %r663 = ptrtoint ptr %r662 to i64
  store i64 %r663, ptr %r656
  br label %if_x_158
if_e_157:
  %r664 = ptrtoint ptr @.str_4 to i64
  store i64 %r664, ptr %r656
  br label %if_x_158
if_x_158:
  %r665 = load i64, ptr %r656
  %r666 = inttoptr i64 %r665 to ptr
  store ptr %r666, ptr %r667
  call void @bs_inc_rc(ptr %r666)
  %r668 = load ptr, ptr %r3
  %r669 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r668)
  store ptr %r669, ptr %r670
  %r671 = load ptr, ptr %r3
  %r672 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r671)
  store ptr %r672, ptr %r673
  %r674 = load ptr, ptr %r670
  %r675 = load ptr, ptr %r673
  %r676 = load ptr, ptr %r667
  %r677 = call ptr @bs_fn_core_editor_bs_show_symbol_report(ptr %r674, ptr %r675, ptr %r676)
  store ptr %r677, ptr %r678
  %r679 = load i1, ptr %r4
  store i64 0, ptr %r680
  br i1 %r679, label %if_t_159, label %if_e_160
if_t_159:
  %r681 = load ptr, ptr %r678
  %r682 = call ptr @bs_json_escape(ptr %r681)
  store ptr %r682, ptr %r683
  %r684 = load ptr, ptr %r683
  %r685 = call ptr @bs_str_concat(ptr @.str_298, ptr %r684)
  %r686 = call ptr @bs_str_concat(ptr %r685, ptr @.str_187)
  call void @bs_cli_print(ptr %r686)
  %r687 = load ptr, ptr %r683
  call void @bs_dec_rc(ptr %r687)
  store i64 0, ptr %r680
  br label %if_x_161
if_e_160:
  %r688 = load ptr, ptr %r678
  call void @bs_cli_print(ptr %r688)
  store i64 0, ptr %r680
  br label %if_x_161
if_x_161:
  %r689 = load i64, ptr %r680
  %r690 = load ptr, ptr %r678
  call void @bs_dec_rc(ptr %r690)
  %r691 = load ptr, ptr %r673
  call void @bs_dec_rc(ptr %r691)
  %r692 = load ptr, ptr %r670
  call void @bs_dec_rc(ptr %r692)
  %r693 = load ptr, ptr %r667
  call void @bs_dec_rc(ptr %r693)
  %r694 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r694)
  %r695 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r695)
  %r696 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r696)
  %r697 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r697)
  ret i64 0
if_e_154:
  br label %if_x_155
if_x_155:
  %r698 = load i64, ptr %r650
  %r699 = load ptr, ptr %r293
  %r700 = call i8 @bs_str_eq(ptr %r699, ptr @.str_299)
  %r701 = icmp ne i8 %r700, 0
  store i64 0, ptr %r702
  br i1 %r701, label %if_t_162, label %if_e_163
if_t_162:
  %r703 = load ptr, ptr %r18
  %r704 = getelementptr inbounds i8, ptr %r703, i64 12
  %r705 = load i32, ptr %r704
  %r706 = zext i32 %r705 to i64
  %r707 = icmp sgt i64 %r706, 1
  store i64 0, ptr %r708
  br i1 %r707, label %if_t_165, label %if_e_166
if_t_165:
  %r709 = load ptr, ptr %r18
  %r710 = getelementptr inbounds i8, ptr %r709, i64 24
  %r711 = load ptr, ptr %r710
  %r712 = getelementptr inbounds i64, ptr %r711, i64 1
  %r713 = load i64, ptr %r712
  %r714 = inttoptr i64 %r713 to ptr
  call void @bs_inc_rc(ptr %r714)
  %r715 = ptrtoint ptr %r714 to i64
  store i64 %r715, ptr %r708
  br label %if_x_167
if_e_166:
  %r716 = ptrtoint ptr @.str_4 to i64
  store i64 %r716, ptr %r708
  br label %if_x_167
if_x_167:
  %r717 = load i64, ptr %r708
  %r718 = inttoptr i64 %r717 to ptr
  store ptr %r718, ptr %r719
  call void @bs_inc_rc(ptr %r718)
  %r720 = load ptr, ptr %r3
  %r721 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r720)
  store ptr %r721, ptr %r722
  %r723 = load ptr, ptr %r722
  %r724 = load ptr, ptr %r719
  %r725 = call ptr @bs_fn_core_editor_bs_impact_symbol_report(ptr %r723, ptr %r724)
  store ptr %r725, ptr %r726
  %r727 = load i1, ptr %r4
  store i64 0, ptr %r728
  br i1 %r727, label %if_t_168, label %if_e_169
if_t_168:
  %r729 = load ptr, ptr %r726
  %r730 = call ptr @bs_json_escape(ptr %r729)
  store ptr %r730, ptr %r731
  %r732 = load ptr, ptr %r731
  %r733 = call ptr @bs_str_concat(ptr @.str_300, ptr %r732)
  %r734 = call ptr @bs_str_concat(ptr %r733, ptr @.str_187)
  call void @bs_cli_print(ptr %r734)
  %r735 = load ptr, ptr %r731
  call void @bs_dec_rc(ptr %r735)
  store i64 0, ptr %r728
  br label %if_x_170
if_e_169:
  %r736 = load ptr, ptr %r726
  call void @bs_cli_print(ptr %r736)
  store i64 0, ptr %r728
  br label %if_x_170
if_x_170:
  %r737 = load i64, ptr %r728
  %r738 = load ptr, ptr %r726
  call void @bs_dec_rc(ptr %r738)
  %r739 = load ptr, ptr %r722
  call void @bs_dec_rc(ptr %r739)
  %r740 = load ptr, ptr %r719
  call void @bs_dec_rc(ptr %r740)
  %r741 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r741)
  %r742 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r742)
  %r743 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r743)
  %r744 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r744)
  ret i64 0
if_e_163:
  br label %if_x_164
if_x_164:
  %r745 = load i64, ptr %r702
  %r746 = load ptr, ptr %r293
  %r747 = call i8 @bs_str_eq(ptr %r746, ptr @.str_177)
  %r748 = icmp ne i8 %r747, 0
  store i64 0, ptr %r749
  br i1 %r748, label %if_t_171, label %if_e_172
if_t_171:
  %r750 = load ptr, ptr %r18
  %r751 = getelementptr inbounds i8, ptr %r750, i64 12
  %r752 = load i32, ptr %r751
  %r753 = zext i32 %r752 to i64
  %r754 = icmp sgt i64 %r753, 1
  store i64 0, ptr %r755
  br i1 %r754, label %if_t_174, label %if_e_175
if_t_174:
  %r756 = load ptr, ptr %r18
  %r757 = getelementptr inbounds i8, ptr %r756, i64 24
  %r758 = load ptr, ptr %r757
  %r759 = getelementptr inbounds i64, ptr %r758, i64 1
  %r760 = load i64, ptr %r759
  %r761 = inttoptr i64 %r760 to ptr
  call void @bs_inc_rc(ptr %r761)
  %r762 = ptrtoint ptr %r761 to i64
  store i64 %r762, ptr %r755
  br label %if_x_176
if_e_175:
  %r763 = ptrtoint ptr @.str_4 to i64
  store i64 %r763, ptr %r755
  br label %if_x_176
if_x_176:
  %r764 = load i64, ptr %r755
  %r765 = inttoptr i64 %r764 to ptr
  store ptr %r765, ptr %r766
  call void @bs_inc_rc(ptr %r765)
  %r767 = load ptr, ptr %r16
  %r768 = call i8 @bs_str_eq(ptr %r767, ptr @.str_4)
  %r769 = icmp ne i8 %r768, 0
  %r770 = xor i1 %r769, true
  store i64 0, ptr %r771
  br i1 %r770, label %if_t_177, label %if_e_178
if_t_177:
  %r772 = load ptr, ptr %r16
  call void @bs_inc_rc(ptr %r772)
  %r773 = ptrtoint ptr %r772 to i64
  store i64 %r773, ptr %r771
  br label %if_x_179
if_e_178:
  %r774 = load ptr, ptr %r15
  %r775 = call i8 @bs_str_eq(ptr %r774, ptr @.str_4)
  %r776 = icmp ne i8 %r775, 0
  %r777 = xor i1 %r776, true
  store i64 0, ptr %r778
  br i1 %r777, label %if_t_180, label %if_e_181
if_t_180:
  %r779 = load ptr, ptr %r15
  %r780 = call ptr @bs_fs_read(ptr %r779)
  %r781 = getelementptr inbounds i8, ptr %r780, i64 16
  %r782 = load i64, ptr %r781
  %r783 = icmp eq i64 %r782, 0
  br i1 %r783, label %coal_fb_183, label %coal_ok_184
coal_fb_183:
  store ptr @.str_4, ptr %r784
  br label %coal_end_185
coal_ok_184:
  %r785 = getelementptr inbounds i8, ptr %r780, i64 24
  %r786 = load i64, ptr %r785
  %r787 = inttoptr i64 %r786 to ptr
  store ptr %r787, ptr %r784
  br label %coal_end_185
coal_end_185:
  %r788 = load ptr, ptr %r784
  call void @bs_inc_rc(ptr %r788)
  %r789 = ptrtoint ptr %r788 to i64
  store i64 %r789, ptr %r778
  br label %if_x_182
if_e_181:
  %r790 = call ptr @bs_cli_read_stdin()
  %r791 = ptrtoint ptr %r790 to i64
  store i64 %r791, ptr %r778
  br label %if_x_182
if_x_182:
  %r792 = load i64, ptr %r778
  %r793 = inttoptr i64 %r792 to ptr
  call void @bs_inc_rc(ptr %r793)
  %r794 = ptrtoint ptr %r793 to i64
  store i64 %r794, ptr %r771
  br label %if_x_179
if_x_179:
  %r795 = load i64, ptr %r771
  %r796 = inttoptr i64 %r795 to ptr
  store ptr %r796, ptr %r797
  call void @bs_inc_rc(ptr %r796)
  %r798 = load ptr, ptr %r766
  %r799 = call ptr @bs_str_concat(ptr @.str_301, ptr %r798)
  %r800 = call ptr @bs_str_concat(ptr %r799, ptr @.str_302)
  %r801 = load ptr, ptr %r797
  %r802 = call ptr @bs_str_concat(ptr %r800, ptr %r801)
  %r803 = call ptr @bs_str_concat(ptr %r802, ptr @.str_31)
  store ptr %r803, ptr %r804
  %r805 = load ptr, ptr %r3
  %r806 = load ptr, ptr %r804
  %r807 = load i1, ptr %r8
  %r808 = load i1, ptr %r4
  %r809 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r805, ptr %r806, i1 %r807, i1 false, i1 %r808)
  %r810 = load ptr, ptr %r797
  call void @bs_dec_rc(ptr %r810)
  %r811 = load ptr, ptr %r766
  call void @bs_dec_rc(ptr %r811)
  %r812 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r812)
  %r813 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r813)
  %r814 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r814)
  %r815 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r815)
  ret i64 %r809
if_e_172:
  br label %if_x_173
if_x_173:
  %r816 = load i64, ptr %r749
  %r817 = load ptr, ptr %r293
  %r818 = call i8 @bs_str_eq(ptr %r817, ptr @.str_178)
  %r819 = icmp ne i8 %r818, 0
  store i64 0, ptr %r820
  br i1 %r819, label %if_t_186, label %if_e_187
if_t_186:
  %r821 = load ptr, ptr %r18
  %r822 = getelementptr inbounds i8, ptr %r821, i64 12
  %r823 = load i32, ptr %r822
  %r824 = zext i32 %r823 to i64
  %r825 = icmp sgt i64 %r824, 1
  store i64 0, ptr %r826
  br i1 %r825, label %if_t_189, label %if_e_190
if_t_189:
  %r827 = load ptr, ptr %r18
  %r828 = getelementptr inbounds i8, ptr %r827, i64 24
  %r829 = load ptr, ptr %r828
  %r830 = getelementptr inbounds i64, ptr %r829, i64 1
  %r831 = load i64, ptr %r830
  %r832 = inttoptr i64 %r831 to ptr
  call void @bs_inc_rc(ptr %r832)
  %r833 = ptrtoint ptr %r832 to i64
  store i64 %r833, ptr %r826
  br label %if_x_191
if_e_190:
  %r834 = ptrtoint ptr @.str_4 to i64
  store i64 %r834, ptr %r826
  br label %if_x_191
if_x_191:
  %r835 = load i64, ptr %r826
  %r836 = inttoptr i64 %r835 to ptr
  store ptr %r836, ptr %r837
  call void @bs_inc_rc(ptr %r836)
  %r838 = load ptr, ptr %r18
  %r839 = getelementptr inbounds i8, ptr %r838, i64 12
  %r840 = load i32, ptr %r839
  %r841 = zext i32 %r840 to i64
  %r842 = icmp sgt i64 %r841, 2
  store i64 0, ptr %r843
  br i1 %r842, label %if_t_192, label %if_e_193
if_t_192:
  %r844 = load ptr, ptr %r18
  %r845 = getelementptr inbounds i8, ptr %r844, i64 24
  %r846 = load ptr, ptr %r845
  %r847 = getelementptr inbounds i64, ptr %r846, i64 2
  %r848 = load i64, ptr %r847
  %r849 = inttoptr i64 %r848 to ptr
  call void @bs_inc_rc(ptr %r849)
  %r850 = ptrtoint ptr %r849 to i64
  store i64 %r850, ptr %r843
  br label %if_x_194
if_e_193:
  %r851 = ptrtoint ptr @.str_4 to i64
  store i64 %r851, ptr %r843
  br label %if_x_194
if_x_194:
  %r852 = load i64, ptr %r843
  %r853 = inttoptr i64 %r852 to ptr
  store ptr %r853, ptr %r854
  call void @bs_inc_rc(ptr %r853)
  %r855 = load ptr, ptr %r837
  %r856 = call ptr @bs_str_concat(ptr @.str_303, ptr %r855)
  %r857 = call ptr @bs_str_concat(ptr %r856, ptr @.str_149)
  %r858 = load ptr, ptr %r854
  %r859 = call ptr @bs_str_concat(ptr %r857, ptr %r858)
  %r860 = call ptr @bs_str_concat(ptr %r859, ptr @.str_302)
  store ptr %r860, ptr %r861
  %r862 = load ptr, ptr %r3
  %r863 = load ptr, ptr %r861
  %r864 = load i1, ptr %r8
  %r865 = load i1, ptr %r4
  %r866 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r862, ptr %r863, i1 %r864, i1 false, i1 %r865)
  %r867 = load ptr, ptr %r854
  call void @bs_dec_rc(ptr %r867)
  %r868 = load ptr, ptr %r837
  call void @bs_dec_rc(ptr %r868)
  %r869 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r869)
  %r870 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r870)
  %r871 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r871)
  %r872 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r872)
  ret i64 %r866
if_e_187:
  br label %if_x_188
if_x_188:
  %r873 = load i64, ptr %r820
  %r874 = load ptr, ptr %r293
  %r875 = call i8 @bs_str_eq(ptr %r874, ptr @.str_179)
  %r876 = icmp ne i8 %r875, 0
  store i64 0, ptr %r877
  br i1 %r876, label %if_t_195, label %if_e_196
if_t_195:
  %r878 = load ptr, ptr %r18
  %r879 = getelementptr inbounds i8, ptr %r878, i64 12
  %r880 = load i32, ptr %r879
  %r881 = zext i32 %r880 to i64
  %r882 = icmp sgt i64 %r881, 1
  store i64 0, ptr %r883
  br i1 %r882, label %if_t_198, label %if_e_199
if_t_198:
  %r884 = load ptr, ptr %r18
  %r885 = getelementptr inbounds i8, ptr %r884, i64 24
  %r886 = load ptr, ptr %r885
  %r887 = getelementptr inbounds i64, ptr %r886, i64 1
  %r888 = load i64, ptr %r887
  %r889 = inttoptr i64 %r888 to ptr
  call void @bs_inc_rc(ptr %r889)
  %r890 = ptrtoint ptr %r889 to i64
  store i64 %r890, ptr %r883
  br label %if_x_200
if_e_199:
  %r891 = ptrtoint ptr @.str_4 to i64
  store i64 %r891, ptr %r883
  br label %if_x_200
if_x_200:
  %r892 = load i64, ptr %r883
  %r893 = inttoptr i64 %r892 to ptr
  store ptr %r893, ptr %r894
  call void @bs_inc_rc(ptr %r893)
  %r895 = load ptr, ptr %r894
  %r896 = call ptr @bs_str_split(ptr %r895, ptr @.str_164)
  store ptr %r896, ptr %r897
  %r898 = load ptr, ptr %r897
  %r899 = getelementptr inbounds i8, ptr %r898, i64 12
  %r900 = load i32, ptr %r899
  %r901 = zext i32 %r900 to i64
  %r902 = icmp sge i64 %r901, 2
  store i64 0, ptr %r903
  br i1 %r902, label %if_t_201, label %if_e_202
if_t_201:
  %r904 = load ptr, ptr %r897
  %r905 = getelementptr inbounds i8, ptr %r904, i64 24
  %r906 = load ptr, ptr %r905
  %r907 = getelementptr inbounds i64, ptr %r906, i64 1
  %r908 = load i64, ptr %r907
  %r909 = inttoptr i64 %r908 to ptr
  %r910 = call ptr @bs_str_trim(ptr %r909)
  %r911 = ptrtoint ptr %r910 to i64
  store i64 %r911, ptr %r903
  br label %if_x_203
if_e_202:
  %r912 = load ptr, ptr %r894
  call void @bs_inc_rc(ptr %r912)
  %r913 = ptrtoint ptr %r912 to i64
  store i64 %r913, ptr %r903
  br label %if_x_203
if_x_203:
  %r914 = load i64, ptr %r903
  %r915 = inttoptr i64 %r914 to ptr
  store ptr %r915, ptr %r916
  call void @bs_inc_rc(ptr %r915)
  %r917 = load ptr, ptr %r3
  %r918 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r917)
  store ptr %r918, ptr %r919
  %r920 = load ptr, ptr %r919
  %r921 = load ptr, ptr %r916
  %r922 = call i64 @bs_fn_core_editor_bs_count_callers(ptr %r920, ptr %r921)
  store i64 %r922, ptr %r923
  %r924 = load i64, ptr %r923
  %r925 = icmp sgt i64 %r924, 0
  store i64 0, ptr %r926
  br i1 %r925, label %if_t_204, label %if_e_205
if_t_204:
  %r927 = load ptr, ptr %r894
  %r928 = call ptr @bs_str_concat(ptr @.str_304, ptr %r927)
  %r929 = call ptr @bs_str_concat(ptr %r928, ptr @.str_305)
  %r930 = load i64, ptr %r923
  %r931 = call ptr @bs_int_to_str(i64 %r930)
  %r932 = call ptr @bs_str_concat(ptr %r929, ptr %r931)
  %r933 = call ptr @bs_str_concat(ptr %r932, ptr @.str_306)
  call void @bs_cli_print(ptr %r933)
  %r934 = load ptr, ptr %r919
  call void @bs_dec_rc(ptr %r934)
  %r935 = load ptr, ptr %r916
  call void @bs_dec_rc(ptr %r935)
  %r936 = load ptr, ptr %r897
  call void @bs_dec_rc(ptr %r936)
  %r937 = load ptr, ptr %r894
  call void @bs_dec_rc(ptr %r937)
  %r938 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r938)
  %r939 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r939)
  %r940 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r940)
  %r941 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r941)
  ret i64 1
if_e_205:
  br label %if_x_206
if_x_206:
  %r942 = load i64, ptr %r926
  %r943 = load ptr, ptr %r894
  %r944 = call ptr @bs_str_concat(ptr @.str_307, ptr %r943)
  %r945 = call ptr @bs_str_concat(ptr %r944, ptr @.str_302)
  store ptr %r945, ptr %r946
  %r947 = load ptr, ptr %r3
  %r948 = load ptr, ptr %r946
  %r949 = load i1, ptr %r8
  %r950 = load i1, ptr %r4
  %r951 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r947, ptr %r948, i1 %r949, i1 false, i1 %r950)
  %r952 = load ptr, ptr %r919
  call void @bs_dec_rc(ptr %r952)
  %r953 = load ptr, ptr %r916
  call void @bs_dec_rc(ptr %r953)
  %r954 = load ptr, ptr %r897
  call void @bs_dec_rc(ptr %r954)
  %r955 = load ptr, ptr %r894
  call void @bs_dec_rc(ptr %r955)
  %r956 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r956)
  %r957 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r957)
  %r958 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r958)
  %r959 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r959)
  ret i64 %r951
if_e_196:
  br label %if_x_197
if_x_197:
  %r960 = load i64, ptr %r877
  %r961 = load ptr, ptr %r293
  %r962 = call i8 @bs_str_eq(ptr %r961, ptr @.str_308)
  %r963 = icmp ne i8 %r962, 0
  store i64 0, ptr %r964
  br i1 %r963, label %if_t_207, label %if_e_208
if_t_207:
  %r965 = load ptr, ptr %r15
  %r966 = call i8 @bs_str_eq(ptr %r965, ptr @.str_4)
  %r967 = icmp ne i8 %r966, 0
  %r968 = xor i1 %r967, true
  store i64 0, ptr %r969
  br i1 %r968, label %if_t_210, label %if_e_211
if_t_210:
  %r970 = load ptr, ptr %r15
  %r971 = call ptr @bs_fs_read(ptr %r970)
  %r972 = getelementptr inbounds i8, ptr %r971, i64 16
  %r973 = load i64, ptr %r972
  %r974 = icmp eq i64 %r973, 0
  br i1 %r974, label %coal_fb_213, label %coal_ok_214
coal_fb_213:
  store ptr @.str_4, ptr %r975
  br label %coal_end_215
coal_ok_214:
  %r976 = getelementptr inbounds i8, ptr %r971, i64 24
  %r977 = load i64, ptr %r976
  %r978 = inttoptr i64 %r977 to ptr
  store ptr %r978, ptr %r975
  br label %coal_end_215
coal_end_215:
  %r979 = load ptr, ptr %r975
  call void @bs_inc_rc(ptr %r979)
  %r980 = ptrtoint ptr %r979 to i64
  store i64 %r980, ptr %r969
  br label %if_x_212
if_e_211:
  %r981 = call ptr @bs_cli_read_stdin()
  %r982 = ptrtoint ptr %r981 to i64
  store i64 %r982, ptr %r969
  br label %if_x_212
if_x_212:
  %r983 = load i64, ptr %r969
  %r984 = inttoptr i64 %r983 to ptr
  store ptr %r984, ptr %r985
  call void @bs_inc_rc(ptr %r984)
  %r986 = load ptr, ptr %r3
  %r987 = load ptr, ptr %r985
  %r988 = load i1, ptr %r8
  %r989 = load i1, ptr %r9
  %r990 = load i1, ptr %r4
  %r991 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r986, ptr %r987, i1 %r988, i1 %r989, i1 %r990)
  %r992 = load ptr, ptr %r985
  call void @bs_dec_rc(ptr %r992)
  %r993 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r993)
  %r994 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r994)
  %r995 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r995)
  %r996 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r996)
  ret i64 %r991
if_e_208:
  br label %if_x_209
if_x_209:
  %r997 = load i64, ptr %r964
  %r998 = load ptr, ptr %r293
  %r999 = call i8 @bs_str_eq(ptr %r998, ptr @.str_309)
  %r1000 = icmp ne i8 %r999, 0
  store i64 0, ptr %r1001
  br i1 %r1000, label %if_t_216, label %if_e_217
if_t_216:
  %r1002 = load ptr, ptr %r3
  %r1003 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r1002, ptr @.str_4)
  store ptr %r1003, ptr %r1004
  store i64 0, ptr %r1005
  %r1006 = load ptr, ptr %r1004
  %r1007 = getelementptr inbounds i8, ptr %r1006, i64 12
  %r1008 = load i32, ptr %r1007
  %r1009 = zext i32 %r1008 to i64
  %r1010 = getelementptr inbounds i8, ptr %r1006, i64 24
  %r1011 = load ptr, ptr %r1010
  store i64 0, ptr %r1012
  br label %f_c_219
f_c_219:
  %r1014 = load i64, ptr %r1012
  %r1015 = icmp slt i64 %r1014, %r1009
  br i1 %r1015, label %f_b_220, label %f_e_222
f_b_220:
  %r1016 = getelementptr inbounds i64, ptr %r1011, i64 %r1014
  %r1017 = load i64, ptr %r1016
  %r1018 = inttoptr i64 %r1017 to ptr
  store ptr %r1018, ptr %r1013
  %r1019 = load ptr, ptr %r3
  %r1020 = load ptr, ptr %r1013
  %r1021 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1019, ptr %r1020)
  store ptr %r1021, ptr %r1022
  %r1023 = load ptr, ptr %r1022
  %r1024 = call ptr @bs_fs_read(ptr %r1023)
  %r1025 = getelementptr inbounds i8, ptr %r1024, i64 16
  %r1026 = load i64, ptr %r1025
  %r1027 = icmp eq i64 %r1026, 0
  br i1 %r1027, label %coal_fb_223, label %coal_ok_224
coal_fb_223:
  store ptr @.str_4, ptr %r1028
  br label %coal_end_225
coal_ok_224:
  %r1029 = getelementptr inbounds i8, ptr %r1024, i64 24
  %r1030 = load i64, ptr %r1029
  %r1031 = inttoptr i64 %r1030 to ptr
  store ptr %r1031, ptr %r1028
  br label %coal_end_225
coal_end_225:
  %r1032 = load ptr, ptr %r1028
  store ptr %r1032, ptr %r1033
  call void @bs_inc_rc(ptr %r1032)
  %r1034 = load ptr, ptr %r1033
  %r1035 = call ptr @bs_fn_core_editor_bs_format_bs_source(ptr %r1034)
  store ptr %r1035, ptr %r1036
  %r1037 = load ptr, ptr %r1036
  %r1038 = load ptr, ptr %r1033
  %r1039 = call i8 @bs_str_eq(ptr %r1037, ptr %r1038)
  %r1040 = icmp ne i8 %r1039, 0
  %r1041 = xor i1 %r1040, true
  store i64 0, ptr %r1042
  br i1 %r1041, label %if_t_226, label %if_e_227
if_t_226:
  %r1043 = load i64, ptr %r1005
  %r1044 = add i64 %r1043, 1
  store i64 %r1044, ptr %r1005
  %r1045 = load i1, ptr %r10
  %r1047 = xor i1 %r1045, true
  store i64 0, ptr %r1048
  br i1 %r1047, label %if_t_229, label %if_e_230
if_t_229:
  %r1049 = load ptr, ptr %r1022
  %r1050 = load ptr, ptr %r1036
  %r1051 = call ptr @bs_fs_write(ptr %r1049, ptr %r1050)
  store ptr %r1051, ptr %r1052
  %r1053 = load ptr, ptr %r1052
  call void @bs_dec_rc(ptr %r1053)
  store i64 0, ptr %r1048
  br label %if_x_231
if_e_230:
  br label %if_x_231
if_x_231:
  %r1054 = load i64, ptr %r1048
  store i64 %r1054, ptr %r1042
  br label %if_x_228
if_e_227:
  br label %if_x_228
if_x_228:
  %r1055 = load i64, ptr %r1042
  %r1056 = load ptr, ptr %r1036
  call void @bs_dec_rc(ptr %r1056)
  %r1057 = load ptr, ptr %r1033
  call void @bs_dec_rc(ptr %r1057)
  %r1058 = load ptr, ptr %r1022
  call void @bs_dec_rc(ptr %r1058)
  br label %f_s_221
f_s_221:
  %r1059 = add i64 %r1014, 1
  store i64 %r1059, ptr %r1012
  br label %f_c_219
f_e_222:
  %r1061 = load i1, ptr %r10
  store i1 %r1061, ptr %r1060
  br i1 %r1061, label %sc_rhs_232, label %sc_end_233
sc_rhs_232:
  %r1062 = load i64, ptr %r1005
  %r1063 = icmp sgt i64 %r1062, 0
  store i1 %r1063, ptr %r1060
  br label %sc_end_233
sc_end_233:
  %r1064 = load i1, ptr %r1060
  store i64 0, ptr %r1065
  br i1 %r1064, label %if_t_234, label %if_e_235
if_t_234:
  %r1066 = load i64, ptr %r1005
  %r1067 = call ptr @bs_int_to_str(i64 %r1066)
  %r1068 = call ptr @bs_str_concat(ptr %r1067, ptr @.str_310)
  call void @bs_cli_print(ptr %r1068)
  %r1069 = load ptr, ptr %r1004
  call void @bs_dec_rc(ptr %r1069)
  %r1070 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r1070)
  %r1071 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1071)
  %r1072 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1072)
  %r1073 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1073)
  ret i64 1
if_e_235:
  br label %if_x_236
if_x_236:
  %r1074 = load i64, ptr %r1065
  %r1075 = load i64, ptr %r1005
  %r1076 = call ptr @bs_int_to_str(i64 %r1075)
  %r1077 = call ptr @bs_str_concat(ptr @.str_311, ptr %r1076)
  %r1078 = call ptr @bs_str_concat(ptr %r1077, ptr @.str_312)
  call void @bs_cli_print(ptr %r1078)
  %r1079 = load ptr, ptr %r1004
  call void @bs_dec_rc(ptr %r1079)
  %r1080 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r1080)
  %r1081 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1081)
  %r1082 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1082)
  %r1083 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1083)
  ret i64 0
if_e_217:
  br label %if_x_218
if_x_218:
  %r1084 = load i64, ptr %r1001
  %r1085 = load ptr, ptr %r293
  %r1086 = call i8 @bs_str_eq(ptr %r1085, ptr @.str_313)
  %r1087 = icmp ne i8 %r1086, 0
  store i64 0, ptr %r1088
  br i1 %r1087, label %if_t_237, label %if_e_238
if_t_237:
  %r1089 = load ptr, ptr %r3
  %r1090 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1089, ptr @.str_47)
  %r1091 = call ptr @bs_fs_read(ptr %r1090)
  %r1092 = getelementptr inbounds i8, ptr %r1091, i64 16
  %r1093 = load i64, ptr %r1092
  %r1094 = icmp eq i64 %r1093, 0
  br i1 %r1094, label %coal_fb_240, label %coal_ok_241
coal_fb_240:
  store ptr @.str_4, ptr %r1095
  br label %coal_end_242
coal_ok_241:
  %r1096 = getelementptr inbounds i8, ptr %r1091, i64 24
  %r1097 = load i64, ptr %r1096
  %r1098 = inttoptr i64 %r1097 to ptr
  store ptr %r1098, ptr %r1095
  br label %coal_end_242
coal_end_242:
  %r1099 = load ptr, ptr %r1095
  store ptr %r1099, ptr %r1100
  call void @bs_inc_rc(ptr %r1099)
  %r1101 = load ptr, ptr %r1100
  %r1102 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1101)
  store ptr %r1102, ptr %r1103
  %r1104 = load ptr, ptr %r3
  %r1105 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r1104)
  store ptr %r1105, ptr %r1106
  %r1107 = load ptr, ptr %r1103
  %r1108 = load ptr, ptr %r1106
  %r1109 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r1107, ptr %r1108)
  store ptr %r1109, ptr %r1110
  %r1111 = load ptr, ptr %r1110
  %r1112 = getelementptr inbounds i8, ptr %r1111, i64 12
  %r1113 = load i32, ptr %r1112
  %r1114 = zext i32 %r1113 to i64
  %r1115 = icmp sgt i64 %r1114, 0
  store i64 0, ptr %r1116
  br i1 %r1115, label %if_t_243, label %if_e_244
if_t_243:
  %r1117 = load i1, ptr %r4
  store i64 0, ptr %r1118
  br i1 %r1117, label %if_t_246, label %if_e_247
if_t_246:
  %r1119 = load ptr, ptr %r1110
  %r1120 = getelementptr inbounds i8, ptr %r1119, i64 12
  %r1121 = load i32, ptr %r1120
  %r1122 = zext i32 %r1121 to i64
  %r1123 = call ptr @bs_int_to_str(i64 %r1122)
  %r1124 = call ptr @bs_str_concat(ptr @.str_314, ptr %r1123)
  %r1125 = call ptr @bs_str_concat(ptr %r1124, ptr @.str_129)
  call void @bs_cli_print(ptr %r1125)
  store i64 0, ptr %r1118
  br label %if_x_248
if_e_247:
  %r1126 = load ptr, ptr %r1110
  %r1127 = getelementptr inbounds i8, ptr %r1126, i64 12
  %r1128 = load i32, ptr %r1127
  %r1129 = zext i32 %r1128 to i64
  %r1130 = getelementptr inbounds i8, ptr %r1126, i64 24
  %r1131 = load ptr, ptr %r1130
  store i64 0, ptr %r1132
  br label %f_c_249
f_c_249:
  %r1134 = load i64, ptr %r1132
  %r1135 = icmp slt i64 %r1134, %r1129
  br i1 %r1135, label %f_b_250, label %f_e_252
f_b_250:
  %r1136 = getelementptr inbounds i64, ptr %r1131, i64 %r1134
  %r1137 = load i64, ptr %r1136
  %r1138 = inttoptr i64 %r1137 to ptr
  store ptr %r1138, ptr %r1133
  %r1139 = load ptr, ptr %r1133
  %r1140 = call ptr @bs_str_concat(ptr @.str_111, ptr %r1139)
  call void @bs_cli_print(ptr %r1140)
  br label %f_s_251
f_s_251:
  %r1141 = add i64 %r1134, 1
  store i64 %r1141, ptr %r1132
  br label %f_c_249
f_e_252:
  store i64 0, ptr %r1118
  br label %if_x_248
if_x_248:
  %r1142 = load i64, ptr %r1118
  %r1143 = load ptr, ptr %r1110
  call void @bs_dec_rc(ptr %r1143)
  %r1144 = load ptr, ptr %r1106
  call void @bs_dec_rc(ptr %r1144)
  %r1145 = load ptr, ptr %r1103
  call void @bs_dec_rc(ptr %r1145)
  %r1146 = load ptr, ptr %r1100
  call void @bs_dec_rc(ptr %r1146)
  %r1147 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r1147)
  %r1148 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1148)
  %r1149 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1149)
  %r1150 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1150)
  ret i64 1
if_e_244:
  br label %if_x_245
if_x_245:
  %r1151 = load i64, ptr %r1116
  %r1152 = load ptr, ptr %r1106
  %r1153 = getelementptr inbounds i8, ptr %r1152, i64 12
  %r1154 = load i32, ptr %r1153
  %r1155 = zext i32 %r1154 to i64
  store i64 %r1155, ptr %r1156
  %r1157 = load i1, ptr %r4
  store i64 0, ptr %r1158
  br i1 %r1157, label %if_t_253, label %if_e_254
if_t_253:
  %r1159 = load i64, ptr %r1156
  %r1160 = call ptr @bs_int_to_str(i64 %r1159)
  %r1161 = call ptr @bs_str_concat(ptr @.str_315, ptr %r1160)
  %r1162 = call ptr @bs_str_concat(ptr %r1161, ptr @.str_316)
  call void @bs_cli_print(ptr %r1162)
  store i64 0, ptr %r1158
  br label %if_x_255
if_e_254:
  %r1163 = load i64, ptr %r1156
  %r1164 = call ptr @bs_int_to_str(i64 %r1163)
  %r1165 = call ptr @bs_str_concat(ptr @.str_317, ptr %r1164)
  %r1166 = call ptr @bs_str_concat(ptr %r1165, ptr @.str_318)
  call void @bs_cli_print(ptr %r1166)
  store i64 0, ptr %r1158
  br label %if_x_255
if_x_255:
  %r1167 = load i64, ptr %r1158
  %r1168 = load ptr, ptr %r1110
  call void @bs_dec_rc(ptr %r1168)
  %r1169 = load ptr, ptr %r1106
  call void @bs_dec_rc(ptr %r1169)
  %r1170 = load ptr, ptr %r1103
  call void @bs_dec_rc(ptr %r1170)
  %r1171 = load ptr, ptr %r1100
  call void @bs_dec_rc(ptr %r1171)
  %r1172 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r1172)
  %r1173 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1173)
  %r1174 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1174)
  %r1175 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1175)
  ret i64 0
if_e_238:
  br label %if_x_239
if_x_239:
  %r1176 = load i64, ptr %r1088
  %r1177 = load ptr, ptr %r293
  %r1178 = call i8 @bs_str_eq(ptr %r1177, ptr @.str_319)
  %r1179 = icmp ne i8 %r1178, 0
  store i64 0, ptr %r1180
  br i1 %r1179, label %if_t_256, label %if_e_257
if_t_256:
  %r1181 = load ptr, ptr %r18
  %r1182 = getelementptr inbounds i8, ptr %r1181, i64 12
  %r1183 = load i32, ptr %r1182
  %r1184 = zext i32 %r1183 to i64
  %r1185 = icmp sgt i64 %r1184, 1
  store i64 0, ptr %r1186
  br i1 %r1185, label %if_t_259, label %if_e_260
if_t_259:
  %r1187 = load ptr, ptr %r18
  %r1188 = getelementptr inbounds i8, ptr %r1187, i64 24
  %r1189 = load ptr, ptr %r1188
  %r1190 = getelementptr inbounds i64, ptr %r1189, i64 1
  %r1191 = load i64, ptr %r1190
  %r1192 = inttoptr i64 %r1191 to ptr
  call void @bs_inc_rc(ptr %r1192)
  %r1193 = ptrtoint ptr %r1192 to i64
  store i64 %r1193, ptr %r1186
  br label %if_x_261
if_e_260:
  %r1194 = ptrtoint ptr @.str_4 to i64
  store i64 %r1194, ptr %r1186
  br label %if_x_261
if_x_261:
  %r1195 = load i64, ptr %r1186
  %r1196 = inttoptr i64 %r1195 to ptr
  store ptr %r1196, ptr %r1197
  call void @bs_inc_rc(ptr %r1196)
  %r1198 = load ptr, ptr %r3
  %r1199 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1198, ptr @.str_320)
  store ptr %r1199, ptr %r1200
  %r1201 = load ptr, ptr %r1200
  %r1202 = call ptr @bs_fs_read_bytes(ptr %r1201)
  %r1203 = getelementptr inbounds i8, ptr %r1202, i64 16
  %r1204 = load i64, ptr %r1203
  %r1205 = icmp eq i64 %r1204, 0
  br i1 %r1205, label %coal_fb_262, label %coal_ok_263
coal_fb_262:
  %r1207 = trunc i64 0 to i32
  %r1208 = call ptr @bs_alloc(i32 2, i32 %r1207, i64 0)
  store ptr %r1208, ptr %r1206
  br label %coal_end_264
coal_ok_263:
  %r1209 = getelementptr inbounds i8, ptr %r1202, i64 24
  %r1210 = load i64, ptr %r1209
  %r1211 = inttoptr i64 %r1210 to ptr
  store ptr %r1211, ptr %r1206
  br label %coal_end_264
coal_end_264:
  %r1212 = load ptr, ptr %r1206
  store ptr %r1212, ptr %r1213
  call void @bs_inc_rc(ptr %r1212)
  %r1214 = load ptr, ptr %r1213
  %r1215 = getelementptr inbounds i8, ptr %r1214, i64 12
  %r1216 = load i32, ptr %r1215
  %r1217 = zext i32 %r1216 to i64
  %r1218 = icmp slt i64 %r1217, 4
  store i64 0, ptr %r1219
  br i1 %r1218, label %if_t_265, label %if_e_266
if_t_265:
  %r1220 = load ptr, ptr %r3
  %r1221 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r1220)
  store ptr %r1221, ptr %r1222
  %r1223 = load ptr, ptr %r1222
  %r1224 = call ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr %r1223)
  store ptr %r1224, ptr %r1213
  %r1225 = load ptr, ptr %r3
  %r1226 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1225, ptr @.str_6)
  %r1227 = call ptr @bs_fs_mkdir(ptr %r1226)
  store ptr %r1227, ptr %r1228
  %r1229 = load ptr, ptr %r1200
  %r1230 = load ptr, ptr %r1213
  %r1231 = call ptr @bs_fs_write_bytes(ptr %r1229, ptr %r1230)
  store ptr %r1231, ptr %r1232
  %r1233 = load ptr, ptr %r1232
  call void @bs_dec_rc(ptr %r1233)
  %r1234 = load ptr, ptr %r1228
  call void @bs_dec_rc(ptr %r1234)
  %r1235 = load ptr, ptr %r1222
  call void @bs_dec_rc(ptr %r1235)
  store i64 0, ptr %r1219
  br label %if_x_267
if_e_266:
  br label %if_x_267
if_x_267:
  %r1236 = load i64, ptr %r1219
  %r1237 = load ptr, ptr %r1213
  %r1238 = load ptr, ptr %r1197
  %r1239 = call ptr @bs_fn_core_bsc_index_bs_search_index_bsc(ptr %r1237, ptr %r1238)
  store ptr %r1239, ptr %r1240
  %r1241 = load ptr, ptr %r1240
  %r1242 = getelementptr inbounds i8, ptr %r1241, i64 12
  %r1243 = load i32, ptr %r1242
  %r1244 = zext i32 %r1243 to i64
  store i64 %r1244, ptr %r1245
  %r1246 = load ptr, ptr %r1213
  %r1247 = getelementptr inbounds i8, ptr %r1246, i64 12
  %r1248 = load i32, ptr %r1247
  %r1249 = zext i32 %r1248 to i64
  store i64 %r1249, ptr %r1250
  %r1251 = load i1, ptr %r4
  store i64 0, ptr %r1252
  br i1 %r1251, label %if_t_268, label %if_e_269
if_t_268:
  %r1253 = load ptr, ptr %r1240
  %r1254 = call ptr @bs_list_join(ptr %r1253, ptr @.str_31)
  %r1255 = call ptr @bs_json_escape(ptr %r1254)
  store ptr %r1255, ptr %r1256
  %r1257 = load i64, ptr %r1245
  %r1258 = call ptr @bs_int_to_str(i64 %r1257)
  %r1259 = call ptr @bs_str_concat(ptr @.str_321, ptr %r1258)
  %r1260 = call ptr @bs_str_concat(ptr %r1259, ptr @.str_322)
  %r1261 = load i64, ptr %r1250
  %r1262 = call ptr @bs_int_to_str(i64 %r1261)
  %r1263 = call ptr @bs_str_concat(ptr %r1260, ptr %r1262)
  %r1264 = call ptr @bs_str_concat(ptr %r1263, ptr @.str_323)
  %r1265 = load ptr, ptr %r1256
  %r1266 = call ptr @bs_str_concat(ptr %r1264, ptr %r1265)
  %r1267 = call ptr @bs_str_concat(ptr %r1266, ptr @.str_187)
  call void @bs_cli_print(ptr %r1267)
  %r1268 = load ptr, ptr %r1256
  call void @bs_dec_rc(ptr %r1268)
  store i64 0, ptr %r1252
  br label %if_x_270
if_e_269:
  %r1269 = load ptr, ptr %r1197
  %r1270 = call ptr @bs_str_concat(ptr @.str_324, ptr %r1269)
  %r1271 = call ptr @bs_str_concat(ptr %r1270, ptr @.str_325)
  %r1272 = load i64, ptr %r1245
  %r1273 = call ptr @bs_int_to_str(i64 %r1272)
  %r1274 = call ptr @bs_str_concat(ptr %r1271, ptr %r1273)
  %r1275 = call ptr @bs_str_concat(ptr %r1274, ptr @.str_326)
  %r1276 = load i64, ptr %r1250
  %r1277 = call ptr @bs_int_to_str(i64 %r1276)
  %r1278 = call ptr @bs_str_concat(ptr %r1275, ptr %r1277)
  %r1279 = call ptr @bs_str_concat(ptr %r1278, ptr @.str_327)
  call void @bs_cli_print(ptr %r1279)
  %r1280 = load ptr, ptr %r1240
  %r1281 = getelementptr inbounds i8, ptr %r1280, i64 12
  %r1282 = load i32, ptr %r1281
  %r1283 = zext i32 %r1282 to i64
  %r1284 = getelementptr inbounds i8, ptr %r1280, i64 24
  %r1285 = load ptr, ptr %r1284
  store i64 0, ptr %r1286
  br label %f_c_271
f_c_271:
  %r1288 = load i64, ptr %r1286
  %r1289 = icmp slt i64 %r1288, %r1283
  br i1 %r1289, label %f_b_272, label %f_e_274
f_b_272:
  %r1290 = getelementptr inbounds i64, ptr %r1285, i64 %r1288
  %r1291 = load i64, ptr %r1290
  %r1292 = inttoptr i64 %r1291 to ptr
  store ptr %r1292, ptr %r1287
  %r1293 = load ptr, ptr %r1287
  %r1294 = call ptr @bs_str_concat(ptr @.str_236, ptr %r1293)
  call void @bs_cli_print(ptr %r1294)
  br label %f_s_273
f_s_273:
  %r1295 = add i64 %r1288, 1
  store i64 %r1295, ptr %r1286
  br label %f_c_271
f_e_274:
  store i64 0, ptr %r1252
  br label %if_x_270
if_x_270:
  %r1296 = load i64, ptr %r1252
  %r1297 = load ptr, ptr %r1240
  call void @bs_dec_rc(ptr %r1297)
  %r1298 = load ptr, ptr %r1213
  call void @bs_dec_rc(ptr %r1298)
  %r1299 = load ptr, ptr %r1200
  call void @bs_dec_rc(ptr %r1299)
  %r1300 = load ptr, ptr %r1197
  call void @bs_dec_rc(ptr %r1300)
  %r1301 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r1301)
  %r1302 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1302)
  %r1303 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1303)
  %r1304 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1304)
  ret i64 0
if_e_257:
  br label %if_x_258
if_x_258:
  %r1305 = load i64, ptr %r1180
  %r1306 = load ptr, ptr %r293
  %r1307 = call i8 @bs_str_eq(ptr %r1306, ptr @.str_328)
  %r1308 = icmp ne i8 %r1307, 0
  store i64 0, ptr %r1309
  br i1 %r1308, label %if_t_275, label %if_e_276
if_t_275:
  %r1310 = load ptr, ptr %r3
  %r1311 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1310, ptr @.str_47)
  %r1312 = call ptr @bs_fs_read(ptr %r1311)
  %r1313 = getelementptr inbounds i8, ptr %r1312, i64 16
  %r1314 = load i64, ptr %r1313
  %r1315 = icmp eq i64 %r1314, 0
  br i1 %r1315, label %coal_fb_278, label %coal_ok_279
coal_fb_278:
  store ptr @.str_4, ptr %r1316
  br label %coal_end_280
coal_ok_279:
  %r1317 = getelementptr inbounds i8, ptr %r1312, i64 24
  %r1318 = load i64, ptr %r1317
  %r1319 = inttoptr i64 %r1318 to ptr
  store ptr %r1319, ptr %r1316
  br label %coal_end_280
coal_end_280:
  %r1320 = load ptr, ptr %r1316
  store ptr %r1320, ptr %r1321
  call void @bs_inc_rc(ptr %r1320)
  %r1322 = load ptr, ptr %r1321
  %r1323 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1322)
  store ptr %r1323, ptr %r1324
  %r1325 = load ptr, ptr %r18
  %r1326 = getelementptr inbounds i8, ptr %r1325, i64 12
  %r1327 = load i32, ptr %r1326
  %r1328 = zext i32 %r1327 to i64
  %r1329 = icmp sgt i64 %r1328, 1
  store i64 0, ptr %r1330
  br i1 %r1329, label %if_t_281, label %if_e_282
if_t_281:
  %r1331 = load ptr, ptr %r18
  %r1332 = getelementptr inbounds i8, ptr %r1331, i64 24
  %r1333 = load ptr, ptr %r1332
  %r1334 = getelementptr inbounds i64, ptr %r1333, i64 1
  %r1335 = load i64, ptr %r1334
  %r1336 = inttoptr i64 %r1335 to ptr
  call void @bs_inc_rc(ptr %r1336)
  %r1337 = ptrtoint ptr %r1336 to i64
  store i64 %r1337, ptr %r1330
  br label %if_x_283
if_e_282:
  %r1338 = load ptr, ptr %r3
  %r1339 = load ptr, ptr %r1324
  %r1340 = getelementptr inbounds i8, ptr %r1339, i64 16
  %r1341 = load ptr, ptr %r1340
  %r1342 = call ptr @bs_str_concat(ptr @.str_182, ptr %r1341)
  %r1343 = call ptr @bs_str_concat(ptr %r1342, ptr @.str_329)
  %r1344 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1338, ptr %r1343)
  %r1345 = ptrtoint ptr %r1344 to i64
  store i64 %r1345, ptr %r1330
  br label %if_x_283
if_x_283:
  %r1346 = load i64, ptr %r1330
  %r1347 = inttoptr i64 %r1346 to ptr
  store ptr %r1347, ptr %r1348
  call void @bs_inc_rc(ptr %r1347)
  %r1349 = load ptr, ptr %r3
  %r1350 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r1349)
  store ptr %r1350, ptr %r1351
  %r1352 = load ptr, ptr %r1321
  %r1353 = call i8 @bs_str_eq(ptr %r1352, ptr @.str_4)
  %r1354 = icmp ne i8 %r1353, 0
  %r1355 = xor i1 %r1354, true
  store i64 0, ptr %r1356
  br i1 %r1355, label %if_t_284, label %if_e_285
if_t_284:
  %r1357 = load ptr, ptr %r1351
  %r1358 = load ptr, ptr %r1321
  call void @bs_inc_rc(ptr %r1358)
  %r1359 = ptrtoint ptr %r1358 to i64
  %r1360 = call ptr @bs_map_set_mut(ptr %r1357, ptr @.str_47, i64 %r1359)
  store ptr %r1360, ptr %r1351
  store i64 0, ptr %r1356
  br label %if_x_286
if_e_285:
  br label %if_x_286
if_x_286:
  %r1361 = load i64, ptr %r1356
  store i64 0, ptr %r1362
  %r1363 = load ptr, ptr %r1351
  %r1364 = call ptr @bs_map_keys(ptr %r1363)
  %r1365 = getelementptr inbounds i8, ptr %r1364, i64 12
  %r1366 = load i32, ptr %r1365
  %r1367 = zext i32 %r1366 to i64
  %r1368 = getelementptr inbounds i8, ptr %r1364, i64 24
  %r1369 = load ptr, ptr %r1368
  store i64 0, ptr %r1370
  br label %f_c_287
f_c_287:
  %r1372 = load i64, ptr %r1370
  %r1373 = icmp slt i64 %r1372, %r1367
  br i1 %r1373, label %f_b_288, label %f_e_290
f_b_288:
  %r1374 = getelementptr inbounds i64, ptr %r1369, i64 %r1372
  %r1375 = load i64, ptr %r1374
  %r1376 = inttoptr i64 %r1375 to ptr
  store ptr %r1376, ptr %r1371
  %r1377 = load ptr, ptr %r1351
  %r1378 = load ptr, ptr %r1371
  %r1379 = call ptr @bs_map_get(ptr %r1377, ptr %r1378)
  %r1380 = getelementptr inbounds i8, ptr %r1379, i64 16
  %r1381 = load i64, ptr %r1380
  %r1382 = icmp eq i64 %r1381, 0
  br i1 %r1382, label %coal_fb_291, label %coal_ok_292
coal_fb_291:
  store ptr @.str_4, ptr %r1383
  br label %coal_end_293
coal_ok_292:
  %r1384 = getelementptr inbounds i8, ptr %r1379, i64 24
  %r1385 = load i64, ptr %r1384
  %r1386 = inttoptr i64 %r1385 to ptr
  store ptr %r1386, ptr %r1383
  br label %coal_end_293
coal_end_293:
  %r1387 = load ptr, ptr %r1383
  store ptr %r1387, ptr %r1388
  call void @bs_inc_rc(ptr %r1387)
  %r1389 = load i64, ptr %r1362
  %r1390 = load ptr, ptr %r1388
  %r1391 = getelementptr inbounds i8, ptr %r1390, i64 12
  %r1392 = load i32, ptr %r1391
  %r1393 = zext i32 %r1392 to i64
  %r1394 = add i64 %r1389, %r1393
  store i64 %r1394, ptr %r1362
  %r1395 = load ptr, ptr %r1388
  call void @bs_dec_rc(ptr %r1395)
  br label %f_s_289
f_s_289:
  %r1396 = add i64 %r1372, 1
  store i64 %r1396, ptr %r1370
  br label %f_c_287
f_e_290:
  %r1397 = load ptr, ptr %r1351
  %r1398 = call ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr %r1397)
  store ptr %r1398, ptr %r1399
  %r1400 = load ptr, ptr %r3
  %r1401 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1400, ptr @.str_7)
  %r1402 = call ptr @bs_fs_mkdir(ptr %r1401)
  store ptr %r1402, ptr %r1403
  %r1404 = load ptr, ptr %r1348
  %r1405 = load ptr, ptr %r1399
  %r1406 = call ptr @bs_fs_write_bytes(ptr %r1404, ptr %r1405)
  store ptr %r1406, ptr %r1407
  %r1408 = load ptr, ptr %r1399
  %r1409 = getelementptr inbounds i8, ptr %r1408, i64 12
  %r1410 = load i32, ptr %r1409
  %r1411 = zext i32 %r1410 to i64
  store i64 %r1411, ptr %r1412
  %r1413 = load ptr, ptr %r1351
  %r1414 = call i64 @bs_map_len(ptr %r1413)
  store i64 %r1414, ptr %r1415
  %r1416 = load i64, ptr %r1362
  %r1417 = icmp sgt i64 %r1416, 0
  store i64 0, ptr %r1418
  br i1 %r1417, label %if_t_294, label %if_e_295
if_t_294:
  %r1419 = load i64, ptr %r1412
  %r1420 = mul i64 %r1419, 100
  %r1421 = load i64, ptr %r1362
  %r1422 = sdiv i64 %r1420, %r1421
  store i64 %r1422, ptr %r1418
  br label %if_x_296
if_e_295:
  store i64 100, ptr %r1418
  br label %if_x_296
if_x_296:
  %r1423 = load i64, ptr %r1418
  store i64 %r1423, ptr %r1424
  %r1425 = load i64, ptr %r1415
  %r1426 = call ptr @bs_int_to_str(i64 %r1425)
  %r1427 = call ptr @bs_str_concat(ptr @.str_330, ptr %r1426)
  %r1428 = call ptr @bs_str_concat(ptr %r1427, ptr @.str_331)
  %r1429 = load ptr, ptr %r1348
  %r1430 = call ptr @bs_str_concat(ptr %r1428, ptr %r1429)
  %r1431 = call ptr @bs_str_concat(ptr %r1430, ptr @.str_160)
  %r1432 = load i64, ptr %r1362
  %r1433 = call ptr @bs_int_to_str(i64 %r1432)
  %r1434 = call ptr @bs_str_concat(ptr %r1431, ptr %r1433)
  %r1435 = call ptr @bs_str_concat(ptr %r1434, ptr @.str_332)
  %r1436 = load i64, ptr %r1412
  %r1437 = call ptr @bs_int_to_str(i64 %r1436)
  %r1438 = call ptr @bs_str_concat(ptr %r1435, ptr %r1437)
  %r1439 = call ptr @bs_str_concat(ptr %r1438, ptr @.str_333)
  %r1440 = load i64, ptr %r1424
  %r1441 = call ptr @bs_int_to_str(i64 %r1440)
  %r1442 = call ptr @bs_str_concat(ptr %r1439, ptr %r1441)
  %r1443 = call ptr @bs_str_concat(ptr %r1442, ptr @.str_334)
  call void @bs_cli_print(ptr %r1443)
  %r1444 = load ptr, ptr %r1407
  call void @bs_dec_rc(ptr %r1444)
  %r1445 = load ptr, ptr %r1403
  call void @bs_dec_rc(ptr %r1445)
  %r1446 = load ptr, ptr %r1399
  call void @bs_dec_rc(ptr %r1446)
  %r1447 = load ptr, ptr %r1351
  call void @bs_dec_rc(ptr %r1447)
  %r1448 = load ptr, ptr %r1348
  call void @bs_dec_rc(ptr %r1448)
  %r1449 = load ptr, ptr %r1324
  call void @bs_dec_rc(ptr %r1449)
  %r1450 = load ptr, ptr %r1321
  call void @bs_dec_rc(ptr %r1450)
  %r1451 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r1451)
  %r1452 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1452)
  %r1453 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1453)
  %r1454 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1454)
  ret i64 0
if_e_276:
  br label %if_x_277
if_x_277:
  %r1455 = load i64, ptr %r1309
  %r1456 = load ptr, ptr %r293
  %r1457 = call i8 @bs_str_eq(ptr %r1456, ptr @.str_335)
  %r1458 = icmp ne i8 %r1457, 0
  store i64 0, ptr %r1459
  br i1 %r1458, label %if_t_297, label %if_e_298
if_t_297:
  %r1460 = load ptr, ptr %r18
  %r1461 = getelementptr inbounds i8, ptr %r1460, i64 12
  %r1462 = load i32, ptr %r1461
  %r1463 = zext i32 %r1462 to i64
  %r1464 = icmp sgt i64 %r1463, 1
  store i64 0, ptr %r1465
  br i1 %r1464, label %if_t_300, label %if_e_301
if_t_300:
  %r1466 = load ptr, ptr %r18
  %r1467 = getelementptr inbounds i8, ptr %r1466, i64 24
  %r1468 = load ptr, ptr %r1467
  %r1469 = getelementptr inbounds i64, ptr %r1468, i64 1
  %r1470 = load i64, ptr %r1469
  %r1471 = inttoptr i64 %r1470 to ptr
  call void @bs_inc_rc(ptr %r1471)
  %r1472 = ptrtoint ptr %r1471 to i64
  store i64 %r1472, ptr %r1465
  br label %if_x_302
if_e_301:
  %r1473 = ptrtoint ptr @.str_4 to i64
  store i64 %r1473, ptr %r1465
  br label %if_x_302
if_x_302:
  %r1474 = load i64, ptr %r1465
  %r1475 = inttoptr i64 %r1474 to ptr
  store ptr %r1475, ptr %r1476
  call void @bs_inc_rc(ptr %r1475)
  %r1477 = load ptr, ptr %r18
  %r1478 = getelementptr inbounds i8, ptr %r1477, i64 12
  %r1479 = load i32, ptr %r1478
  %r1480 = zext i32 %r1479 to i64
  %r1481 = icmp sgt i64 %r1480, 2
  store i64 0, ptr %r1482
  br i1 %r1481, label %if_t_303, label %if_e_304
if_t_303:
  %r1483 = load ptr, ptr %r18
  %r1484 = getelementptr inbounds i8, ptr %r1483, i64 24
  %r1485 = load ptr, ptr %r1484
  %r1486 = getelementptr inbounds i64, ptr %r1485, i64 2
  %r1487 = load i64, ptr %r1486
  %r1488 = inttoptr i64 %r1487 to ptr
  call void @bs_inc_rc(ptr %r1488)
  %r1489 = ptrtoint ptr %r1488 to i64
  store i64 %r1489, ptr %r1482
  br label %if_x_305
if_e_304:
  %r1490 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r1490)
  %r1491 = ptrtoint ptr %r1490 to i64
  store i64 %r1491, ptr %r1482
  br label %if_x_305
if_x_305:
  %r1492 = load i64, ptr %r1482
  %r1493 = inttoptr i64 %r1492 to ptr
  store ptr %r1493, ptr %r1494
  call void @bs_inc_rc(ptr %r1493)
  %r1495 = load ptr, ptr %r1476
  %r1496 = call ptr @bs_fs_read_bytes(ptr %r1495)
  %r1497 = getelementptr inbounds i8, ptr %r1496, i64 16
  %r1498 = load i64, ptr %r1497
  %r1499 = icmp eq i64 %r1498, 0
  br i1 %r1499, label %coal_fb_306, label %coal_ok_307
coal_fb_306:
  %r1501 = trunc i64 0 to i32
  %r1502 = call ptr @bs_alloc(i32 2, i32 %r1501, i64 0)
  store ptr %r1502, ptr %r1500
  br label %coal_end_308
coal_ok_307:
  %r1503 = getelementptr inbounds i8, ptr %r1496, i64 24
  %r1504 = load i64, ptr %r1503
  %r1505 = inttoptr i64 %r1504 to ptr
  store ptr %r1505, ptr %r1500
  br label %coal_end_308
coal_end_308:
  %r1506 = load ptr, ptr %r1500
  store ptr %r1506, ptr %r1507
  call void @bs_inc_rc(ptr %r1506)
  %r1508 = load ptr, ptr %r1507
  %r1509 = call ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr %r1508)
  store ptr %r1509, ptr %r1510
  %r1511 = load ptr, ptr %r1510
  %r1512 = call ptr @bs_map_keys(ptr %r1511)
  store ptr %r1512, ptr %r1513
  %r1514 = load ptr, ptr %r1513
  %r1515 = getelementptr inbounds i8, ptr %r1514, i64 12
  %r1516 = load i32, ptr %r1515
  %r1517 = zext i32 %r1516 to i64
  %r1518 = getelementptr inbounds i8, ptr %r1514, i64 24
  %r1519 = load ptr, ptr %r1518
  store i64 0, ptr %r1520
  br label %f_c_309
f_c_309:
  %r1522 = load i64, ptr %r1520
  %r1523 = icmp slt i64 %r1522, %r1517
  br i1 %r1523, label %f_b_310, label %f_e_312
f_b_310:
  %r1524 = getelementptr inbounds i64, ptr %r1519, i64 %r1522
  %r1525 = load i64, ptr %r1524
  %r1526 = inttoptr i64 %r1525 to ptr
  store ptr %r1526, ptr %r1521
  %r1527 = load ptr, ptr %r1510
  %r1528 = load ptr, ptr %r1521
  %r1529 = call ptr @bs_map_get(ptr %r1527, ptr %r1528)
  %r1530 = getelementptr inbounds i8, ptr %r1529, i64 16
  %r1531 = load i64, ptr %r1530
  %r1532 = icmp eq i64 %r1531, 0
  br i1 %r1532, label %coal_fb_313, label %coal_ok_314
coal_fb_313:
  store ptr @.str_4, ptr %r1533
  br label %coal_end_315
coal_ok_314:
  %r1534 = getelementptr inbounds i8, ptr %r1529, i64 24
  %r1535 = load i64, ptr %r1534
  %r1536 = inttoptr i64 %r1535 to ptr
  store ptr %r1536, ptr %r1533
  br label %coal_end_315
coal_end_315:
  %r1537 = load ptr, ptr %r1533
  store ptr %r1537, ptr %r1538
  call void @bs_inc_rc(ptr %r1537)
  %r1539 = load ptr, ptr %r1494
  %r1540 = load ptr, ptr %r1521
  %r1541 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1539, ptr %r1540)
  %r1542 = load ptr, ptr %r1538
  %r1543 = call ptr @bs_fs_write(ptr %r1541, ptr %r1542)
  store ptr %r1543, ptr %r1544
  %r1545 = load ptr, ptr %r1544
  call void @bs_dec_rc(ptr %r1545)
  %r1546 = load ptr, ptr %r1538
  call void @bs_dec_rc(ptr %r1546)
  br label %f_s_311
f_s_311:
  %r1547 = add i64 %r1522, 1
  store i64 %r1547, ptr %r1520
  br label %f_c_309
f_e_312:
  %r1548 = load ptr, ptr %r1513
  %r1549 = getelementptr inbounds i8, ptr %r1548, i64 12
  %r1550 = load i32, ptr %r1549
  %r1551 = zext i32 %r1550 to i64
  store i64 %r1551, ptr %r1552
  %r1553 = load i64, ptr %r1552
  %r1554 = call ptr @bs_int_to_str(i64 %r1553)
  %r1555 = call ptr @bs_str_concat(ptr @.str_336, ptr %r1554)
  %r1556 = call ptr @bs_str_concat(ptr %r1555, ptr @.str_337)
  %r1557 = load ptr, ptr %r1476
  %r1558 = call ptr @bs_str_concat(ptr %r1556, ptr %r1557)
  %r1559 = call ptr @bs_str_concat(ptr %r1558, ptr @.str_237)
  %r1560 = load ptr, ptr %r1494
  %r1561 = call ptr @bs_str_concat(ptr %r1559, ptr %r1560)
  call void @bs_cli_print(ptr %r1561)
  %r1562 = load ptr, ptr %r1513
  call void @bs_dec_rc(ptr %r1562)
  %r1563 = load ptr, ptr %r1510
  call void @bs_dec_rc(ptr %r1563)
  %r1564 = load ptr, ptr %r1507
  call void @bs_dec_rc(ptr %r1564)
  %r1565 = load ptr, ptr %r1494
  call void @bs_dec_rc(ptr %r1565)
  %r1566 = load ptr, ptr %r1476
  call void @bs_dec_rc(ptr %r1566)
  %r1567 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r1567)
  %r1568 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1568)
  %r1569 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1569)
  %r1570 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1570)
  ret i64 0
if_e_298:
  br label %if_x_299
if_x_299:
  %r1571 = load i64, ptr %r1459
  %r1572 = load ptr, ptr %r293
  %r1573 = call i8 @bs_str_eq(ptr %r1572, ptr @.str_338)
  %r1574 = icmp ne i8 %r1573, 0
  store i64 0, ptr %r1575
  br i1 %r1574, label %if_t_316, label %if_e_317
if_t_316:
  %r1576 = load ptr, ptr %r18
  %r1577 = getelementptr inbounds i8, ptr %r1576, i64 12
  %r1578 = load i32, ptr %r1577
  %r1579 = zext i32 %r1578 to i64
  %r1580 = icmp sgt i64 %r1579, 1
  store i64 0, ptr %r1581
  br i1 %r1580, label %if_t_319, label %if_e_320
if_t_319:
  %r1582 = load ptr, ptr %r18
  %r1583 = getelementptr inbounds i8, ptr %r1582, i64 24
  %r1584 = load ptr, ptr %r1583
  %r1585 = getelementptr inbounds i64, ptr %r1584, i64 1
  %r1586 = load i64, ptr %r1585
  %r1587 = inttoptr i64 %r1586 to ptr
  call void @bs_inc_rc(ptr %r1587)
  %r1588 = ptrtoint ptr %r1587 to i64
  store i64 %r1588, ptr %r1581
  br label %if_x_321
if_e_320:
  %r1589 = ptrtoint ptr @.str_4 to i64
  store i64 %r1589, ptr %r1581
  br label %if_x_321
if_x_321:
  %r1590 = load i64, ptr %r1581
  %r1591 = inttoptr i64 %r1590 to ptr
  store ptr %r1591, ptr %r1592
  call void @bs_inc_rc(ptr %r1591)
  %r1593 = load ptr, ptr %r18
  %r1594 = getelementptr inbounds i8, ptr %r1593, i64 12
  %r1595 = load i32, ptr %r1594
  %r1596 = zext i32 %r1595 to i64
  %r1597 = icmp sgt i64 %r1596, 2
  store i64 0, ptr %r1598
  br i1 %r1597, label %if_t_322, label %if_e_323
if_t_322:
  %r1599 = load ptr, ptr %r18
  %r1600 = getelementptr inbounds i8, ptr %r1599, i64 24
  %r1601 = load ptr, ptr %r1600
  %r1602 = getelementptr inbounds i64, ptr %r1601, i64 2
  %r1603 = load i64, ptr %r1602
  %r1604 = inttoptr i64 %r1603 to ptr
  call void @bs_inc_rc(ptr %r1604)
  %r1605 = ptrtoint ptr %r1604 to i64
  store i64 %r1605, ptr %r1598
  br label %if_x_324
if_e_323:
  %r1606 = load ptr, ptr %r3
  %r1607 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1606, ptr @.str_339)
  %r1608 = ptrtoint ptr %r1607 to i64
  store i64 %r1608, ptr %r1598
  br label %if_x_324
if_x_324:
  %r1609 = load i64, ptr %r1598
  %r1610 = inttoptr i64 %r1609 to ptr
  store ptr %r1610, ptr %r1611
  call void @bs_inc_rc(ptr %r1610)
  %r1612 = load ptr, ptr %r18
  %r1613 = getelementptr inbounds i8, ptr %r1612, i64 12
  %r1614 = load i32, ptr %r1613
  %r1615 = zext i32 %r1614 to i64
  %r1616 = icmp sgt i64 %r1615, 3
  store i64 0, ptr %r1617
  br i1 %r1616, label %if_t_325, label %if_e_326
if_t_325:
  %r1618 = load ptr, ptr %r18
  %r1619 = getelementptr inbounds i8, ptr %r1618, i64 24
  %r1620 = load ptr, ptr %r1619
  %r1621 = getelementptr inbounds i64, ptr %r1620, i64 3
  %r1622 = load i64, ptr %r1621
  %r1623 = inttoptr i64 %r1622 to ptr
  call void @bs_inc_rc(ptr %r1623)
  %r1624 = ptrtoint ptr %r1623 to i64
  store i64 %r1624, ptr %r1617
  br label %if_x_327
if_e_326:
  %r1625 = ptrtoint ptr @.str_340 to i64
  store i64 %r1625, ptr %r1617
  br label %if_x_327
if_x_327:
  %r1626 = load i64, ptr %r1617
  %r1627 = inttoptr i64 %r1626 to ptr
  store ptr %r1627, ptr %r1628
  call void @bs_inc_rc(ptr %r1627)
  %r1629 = load ptr, ptr %r1592
  %r1630 = call ptr @bs_fs_read_bytes(ptr %r1629)
  %r1631 = getelementptr inbounds i8, ptr %r1630, i64 16
  %r1632 = load i64, ptr %r1631
  %r1633 = icmp eq i64 %r1632, 0
  br i1 %r1633, label %coal_fb_328, label %coal_ok_329
coal_fb_328:
  %r1635 = trunc i64 0 to i32
  %r1636 = call ptr @bs_alloc(i32 2, i32 %r1635, i64 0)
  store ptr %r1636, ptr %r1634
  br label %coal_end_330
coal_ok_329:
  %r1637 = getelementptr inbounds i8, ptr %r1630, i64 24
  %r1638 = load i64, ptr %r1637
  %r1639 = inttoptr i64 %r1638 to ptr
  store ptr %r1639, ptr %r1634
  br label %coal_end_330
coal_end_330:
  %r1640 = load ptr, ptr %r1634
  store ptr %r1640, ptr %r1641
  call void @bs_inc_rc(ptr %r1640)
  %r1642 = load ptr, ptr %r1641
  %r1643 = getelementptr inbounds i8, ptr %r1642, i64 12
  %r1644 = load i32, ptr %r1643
  %r1645 = zext i32 %r1644 to i64
  %r1646 = icmp eq i64 %r1645, 0
  store i64 0, ptr %r1647
  br i1 %r1646, label %if_t_331, label %if_e_332
if_t_331:
  %r1648 = load ptr, ptr %r1592
  %r1649 = call ptr @bs_str_concat(ptr @.str_341, ptr %r1648)
  %r1650 = call ptr @bs_str_concat(ptr %r1649, ptr @.str_46)
  call void @bs_cli_print(ptr %r1650)
  %r1651 = load ptr, ptr %r1641
  call void @bs_dec_rc(ptr %r1651)
  %r1652 = load ptr, ptr %r1628
  call void @bs_dec_rc(ptr %r1652)
  %r1653 = load ptr, ptr %r1611
  call void @bs_dec_rc(ptr %r1653)
  %r1654 = load ptr, ptr %r1592
  call void @bs_dec_rc(ptr %r1654)
  %r1655 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r1655)
  %r1656 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1656)
  %r1657 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1657)
  %r1658 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1658)
  ret i64 1
if_e_332:
  br label %if_x_333
if_x_333:
  %r1659 = load i64, ptr %r1647
  %r1660 = load ptr, ptr %r1628
  %r1661 = load ptr, ptr %r1592
  %r1662 = load ptr, ptr %r1641
  %r1663 = call ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr %r1660, ptr %r1661, ptr %r1662)
  store ptr %r1663, ptr %r1664
  %r1665 = load ptr, ptr %r1611
  %r1666 = load ptr, ptr %r1664
  %r1667 = call ptr @bs_fs_write(ptr %r1665, ptr %r1666)
  store ptr %r1667, ptr %r1668
  %r1669 = load ptr, ptr %r1641
  %r1670 = getelementptr inbounds i8, ptr %r1669, i64 12
  %r1671 = load i32, ptr %r1670
  %r1672 = zext i32 %r1671 to i64
  store i64 %r1672, ptr %r1673
  %r1674 = load ptr, ptr %r1592
  %r1675 = call ptr @bs_str_concat(ptr @.str_342, ptr %r1674)
  %r1676 = call ptr @bs_str_concat(ptr %r1675, ptr @.str_160)
  %r1677 = load i64, ptr %r1673
  %r1678 = call ptr @bs_int_to_str(i64 %r1677)
  %r1679 = call ptr @bs_str_concat(ptr %r1676, ptr %r1678)
  %r1680 = call ptr @bs_str_concat(ptr %r1679, ptr @.str_343)
  %r1681 = load ptr, ptr %r1611
  %r1682 = call ptr @bs_str_concat(ptr %r1680, ptr %r1681)
  %r1683 = call ptr @bs_str_concat(ptr %r1682, ptr @.str_344)
  %r1684 = load ptr, ptr %r1628
  %r1685 = call ptr @bs_str_concat(ptr %r1683, ptr %r1684)
  %r1686 = call ptr @bs_str_concat(ptr %r1685, ptr @.str_345)
  call void @bs_cli_print(ptr %r1686)
  %r1687 = load ptr, ptr %r1668
  call void @bs_dec_rc(ptr %r1687)
  %r1688 = load ptr, ptr %r1664
  call void @bs_dec_rc(ptr %r1688)
  %r1689 = load ptr, ptr %r1641
  call void @bs_dec_rc(ptr %r1689)
  %r1690 = load ptr, ptr %r1628
  call void @bs_dec_rc(ptr %r1690)
  %r1691 = load ptr, ptr %r1611
  call void @bs_dec_rc(ptr %r1691)
  %r1692 = load ptr, ptr %r1592
  call void @bs_dec_rc(ptr %r1692)
  %r1693 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r1693)
  %r1694 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1694)
  %r1695 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1695)
  %r1696 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1696)
  ret i64 0
if_e_317:
  br label %if_x_318
if_x_318:
  %r1697 = load i64, ptr %r1575
  %r1698 = load ptr, ptr %r293
  %r1699 = call i8 @bs_str_eq(ptr %r1698, ptr @.str_346)
  %r1700 = icmp ne i8 %r1699, 0
  store i64 0, ptr %r1701
  br i1 %r1700, label %if_t_334, label %if_e_335
if_t_334:
  %r1702 = load ptr, ptr %r18
  %r1703 = getelementptr inbounds i8, ptr %r1702, i64 12
  %r1704 = load i32, ptr %r1703
  %r1705 = zext i32 %r1704 to i64
  %r1706 = icmp sgt i64 %r1705, 1
  store i64 0, ptr %r1707
  br i1 %r1706, label %if_t_337, label %if_e_338
if_t_337:
  %r1708 = load ptr, ptr %r18
  %r1709 = getelementptr inbounds i8, ptr %r1708, i64 24
  %r1710 = load ptr, ptr %r1709
  %r1711 = getelementptr inbounds i64, ptr %r1710, i64 1
  %r1712 = load i64, ptr %r1711
  %r1713 = inttoptr i64 %r1712 to ptr
  call void @bs_inc_rc(ptr %r1713)
  %r1714 = ptrtoint ptr %r1713 to i64
  store i64 %r1714, ptr %r1707
  br label %if_x_339
if_e_338:
  %r1715 = ptrtoint ptr @.str_4 to i64
  store i64 %r1715, ptr %r1707
  br label %if_x_339
if_x_339:
  %r1716 = load i64, ptr %r1707
  %r1717 = inttoptr i64 %r1716 to ptr
  store ptr %r1717, ptr %r1718
  call void @bs_inc_rc(ptr %r1717)
  %r1719 = load ptr, ptr %r3
  %r1720 = load ptr, ptr %r1718
  %r1721 = load i1, ptr %r4
  %r1722 = call i64 @bs_fn_boundaries_main_bs_run_native_tests(ptr %r1719, ptr %r1720, i1 %r1721)
  %r1723 = load ptr, ptr %r1718
  call void @bs_dec_rc(ptr %r1723)
  %r1724 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r1724)
  %r1725 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1725)
  %r1726 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1726)
  %r1727 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1727)
  ret i64 %r1722
if_e_335:
  br label %if_x_336
if_x_336:
  %r1728 = load i64, ptr %r1701
  %r1729 = load ptr, ptr %r293
  %r1730 = call i8 @bs_str_eq(ptr %r1729, ptr @.str_347)
  %r1731 = icmp ne i8 %r1730, 0
  store i64 0, ptr %r1732
  br i1 %r1731, label %if_t_340, label %if_e_341
if_t_340:
  %r1733 = load ptr, ptr %r3
  %r1734 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1733, ptr @.str_47)
  %r1735 = call ptr @bs_fs_read(ptr %r1734)
  %r1736 = getelementptr inbounds i8, ptr %r1735, i64 16
  %r1737 = load i64, ptr %r1736
  %r1738 = icmp eq i64 %r1737, 0
  br i1 %r1738, label %coal_fb_343, label %coal_ok_344
coal_fb_343:
  store ptr @.str_4, ptr %r1739
  br label %coal_end_345
coal_ok_344:
  %r1740 = getelementptr inbounds i8, ptr %r1735, i64 24
  %r1741 = load i64, ptr %r1740
  %r1742 = inttoptr i64 %r1741 to ptr
  store ptr %r1742, ptr %r1739
  br label %coal_end_345
coal_end_345:
  %r1743 = load ptr, ptr %r1739
  store ptr %r1743, ptr %r1744
  call void @bs_inc_rc(ptr %r1743)
  %r1745 = load ptr, ptr %r1744
  %r1746 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1745)
  store ptr %r1746, ptr %r1747
  %r1748 = load i1, ptr %r6
  store i64 0, ptr %r1749
  br i1 %r1748, label %if_t_346, label %if_e_347
if_t_346:
  %r1750 = ptrtoint ptr @.str_154 to i64
  store i64 %r1750, ptr %r1749
  br label %if_x_348
if_e_347:
  %r1751 = ptrtoint ptr @.str_183 to i64
  store i64 %r1751, ptr %r1749
  br label %if_x_348
if_x_348:
  %r1752 = load i64, ptr %r1749
  %r1753 = inttoptr i64 %r1752 to ptr
  store ptr %r1753, ptr %r1754
  call void @bs_inc_rc(ptr %r1753)
  %r1755 = load ptr, ptr %r14
  %r1756 = call i8 @bs_str_eq(ptr %r1755, ptr @.str_4)
  %r1757 = icmp ne i8 %r1756, 0
  %r1758 = xor i1 %r1757, true
  store i64 0, ptr %r1759
  br i1 %r1758, label %if_t_349, label %if_e_350
if_t_349:
  %r1760 = load ptr, ptr %r14
  call void @bs_inc_rc(ptr %r1760)
  %r1761 = ptrtoint ptr %r1760 to i64
  store i64 %r1761, ptr %r1759
  br label %if_x_351
if_e_350:
  %r1762 = load ptr, ptr %r18
  %r1763 = getelementptr inbounds i8, ptr %r1762, i64 12
  %r1764 = load i32, ptr %r1763
  %r1765 = zext i32 %r1764 to i64
  %r1766 = icmp sgt i64 %r1765, 1
  store i64 0, ptr %r1767
  br i1 %r1766, label %if_t_352, label %if_e_353
if_t_352:
  %r1768 = load ptr, ptr %r18
  %r1769 = getelementptr inbounds i8, ptr %r1768, i64 24
  %r1770 = load ptr, ptr %r1769
  %r1771 = getelementptr inbounds i64, ptr %r1770, i64 1
  %r1772 = load i64, ptr %r1771
  %r1773 = inttoptr i64 %r1772 to ptr
  call void @bs_inc_rc(ptr %r1773)
  %r1774 = ptrtoint ptr %r1773 to i64
  store i64 %r1774, ptr %r1767
  br label %if_x_354
if_e_353:
  %r1775 = load ptr, ptr %r3
  %r1776 = load ptr, ptr %r1747
  %r1777 = getelementptr inbounds i8, ptr %r1776, i64 16
  %r1778 = load ptr, ptr %r1777
  %r1779 = call ptr @bs_str_concat(ptr @.str_182, ptr %r1778)
  %r1780 = load ptr, ptr %r1754
  %r1781 = call ptr @bs_str_concat(ptr %r1779, ptr %r1780)
  %r1782 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1775, ptr %r1781)
  %r1783 = ptrtoint ptr %r1782 to i64
  store i64 %r1783, ptr %r1767
  br label %if_x_354
if_x_354:
  %r1784 = load i64, ptr %r1767
  %r1785 = inttoptr i64 %r1784 to ptr
  call void @bs_inc_rc(ptr %r1785)
  %r1786 = ptrtoint ptr %r1785 to i64
  store i64 %r1786, ptr %r1759
  br label %if_x_351
if_x_351:
  %r1787 = load i64, ptr %r1759
  %r1788 = inttoptr i64 %r1787 to ptr
  store ptr %r1788, ptr %r1789
  call void @bs_inc_rc(ptr %r1788)
  %r1790 = load ptr, ptr %r18
  %r1791 = getelementptr inbounds i8, ptr %r1790, i64 12
  %r1792 = load i32, ptr %r1791
  %r1793 = zext i32 %r1792 to i64
  %r1794 = icmp sgt i64 %r1793, 2
  store i64 0, ptr %r1795
  br i1 %r1794, label %if_t_355, label %if_e_356
if_t_355:
  %r1796 = load ptr, ptr %r18
  %r1797 = getelementptr inbounds i8, ptr %r1796, i64 24
  %r1798 = load ptr, ptr %r1797
  %r1799 = getelementptr inbounds i64, ptr %r1798, i64 2
  %r1800 = load i64, ptr %r1799
  %r1801 = inttoptr i64 %r1800 to ptr
  call void @bs_inc_rc(ptr %r1801)
  %r1802 = ptrtoint ptr %r1801 to i64
  store i64 %r1802, ptr %r1795
  br label %if_x_357
if_e_356:
  %r1803 = ptrtoint ptr @.str_348 to i64
  store i64 %r1803, ptr %r1795
  br label %if_x_357
if_x_357:
  %r1804 = load i64, ptr %r1795
  %r1805 = inttoptr i64 %r1804 to ptr
  store ptr %r1805, ptr %r1806
  call void @bs_inc_rc(ptr %r1805)
  %r1807 = load ptr, ptr %r3
  %r1808 = load ptr, ptr %r1789
  %r1809 = load ptr, ptr %r1806
  %r1810 = load i1, ptr %r5
  %r1811 = load i1, ptr %r6
  %r1812 = load i1, ptr %r4
  %r1813 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r1807, ptr %r1808, ptr %r1809, i1 %r1810, i1 %r1811, i1 %r1812, ptr @.str_4, ptr @.str_4)
  %r1814 = load ptr, ptr %r1806
  call void @bs_dec_rc(ptr %r1814)
  %r1815 = load ptr, ptr %r1789
  call void @bs_dec_rc(ptr %r1815)
  %r1816 = load ptr, ptr %r1754
  call void @bs_dec_rc(ptr %r1816)
  %r1817 = load ptr, ptr %r1747
  call void @bs_dec_rc(ptr %r1817)
  %r1818 = load ptr, ptr %r1744
  call void @bs_dec_rc(ptr %r1818)
  %r1819 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r1819)
  %r1820 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1820)
  %r1821 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1821)
  %r1822 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1822)
  ret i64 %r1813
if_e_341:
  br label %if_x_342
if_x_342:
  %r1823 = load i64, ptr %r1732
  %r1824 = load ptr, ptr %r293
  %r1825 = call i8 @bs_str_eq(ptr %r1824, ptr @.str_349)
  %r1826 = icmp ne i8 %r1825, 0
  store i64 0, ptr %r1827
  br i1 %r1826, label %if_t_358, label %if_e_359
if_t_358:
  %r1828 = load ptr, ptr %r3
  %r1829 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1828, ptr @.str_47)
  %r1830 = call ptr @bs_fs_read(ptr %r1829)
  %r1831 = getelementptr inbounds i8, ptr %r1830, i64 16
  %r1832 = load i64, ptr %r1831
  %r1833 = icmp eq i64 %r1832, 0
  br i1 %r1833, label %coal_fb_361, label %coal_ok_362
coal_fb_361:
  store ptr @.str_4, ptr %r1834
  br label %coal_end_363
coal_ok_362:
  %r1835 = getelementptr inbounds i8, ptr %r1830, i64 24
  %r1836 = load i64, ptr %r1835
  %r1837 = inttoptr i64 %r1836 to ptr
  store ptr %r1837, ptr %r1834
  br label %coal_end_363
coal_end_363:
  %r1838 = load ptr, ptr %r1834
  store ptr %r1838, ptr %r1839
  call void @bs_inc_rc(ptr %r1838)
  %r1840 = load ptr, ptr %r1839
  %r1841 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1840)
  store ptr %r1841, ptr %r1842
  %r1843 = load ptr, ptr %r3
  %r1844 = load ptr, ptr %r1842
  %r1845 = getelementptr inbounds i8, ptr %r1844, i64 16
  %r1846 = load ptr, ptr %r1845
  %r1847 = call ptr @bs_str_concat(ptr @.str_182, ptr %r1846)
  %r1848 = call ptr @bs_str_concat(ptr %r1847, ptr @.str_183)
  %r1849 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1843, ptr %r1848)
  store ptr %r1849, ptr %r1850
  %r1851 = load ptr, ptr %r3
  %r1852 = load ptr, ptr %r1850
  %r1853 = load i1, ptr %r5
  %r1854 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r1851, ptr %r1852, ptr @.str_348, i1 %r1853, i1 false, i1 false, ptr @.str_4, ptr @.str_4)
  store i64 %r1854, ptr %r1855
  %r1856 = load i64, ptr %r1855
  %r1857 = icmp ne i64 %r1856, 0
  store i64 0, ptr %r1858
  br i1 %r1857, label %if_t_364, label %if_e_365
if_t_364:
  %r1859 = load i64, ptr %r1855
  %r1860 = load ptr, ptr %r1850
  call void @bs_dec_rc(ptr %r1860)
  %r1861 = load ptr, ptr %r1842
  call void @bs_dec_rc(ptr %r1861)
  %r1862 = load ptr, ptr %r1839
  call void @bs_dec_rc(ptr %r1862)
  %r1863 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r1863)
  %r1864 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1864)
  %r1865 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1865)
  %r1866 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1866)
  ret i64 %r1859
if_e_365:
  br label %if_x_366
if_x_366:
  %r1867 = load i64, ptr %r1858
  %r1868 = load ptr, ptr %r1850
  %r1869 = load ptr, ptr %r20
  %r1870 = call ptr @bs_proc_exec(ptr %r1868, ptr %r1869)
  store i64 0, ptr %r1871
  %r1872 = getelementptr inbounds i8, ptr %r1870, i64 16
  %r1873 = load i64, ptr %r1872
  %r1874 = icmp eq i64 %r1873, 1
  br i1 %r1874, label %m_arm_368, label %m_next_369
m_arm_368:
  %r1875 = getelementptr inbounds i8, ptr %r1870, i64 24
  %r1876 = load i64, ptr %r1875
  %r1878 = inttoptr i64 %r1876 to ptr
  store ptr %r1878, ptr %r1877
  store i64 0, ptr %r1879
  br i1 true, label %if_t_370, label %if_e_371
if_t_370:
  %r1880 = load ptr, ptr %r1877
  %r1881 = call ptr @bs_str_trim(ptr %r1880)
  store ptr %r1881, ptr %r1882
  %r1883 = load ptr, ptr %r1882
  %r1884 = call i8 @bs_str_eq(ptr %r1883, ptr @.str_4)
  %r1885 = icmp ne i8 %r1884, 0
  %r1886 = xor i1 %r1885, true
  store i64 0, ptr %r1887
  br i1 %r1886, label %if_t_373, label %if_e_374
if_t_373:
  %r1888 = load ptr, ptr %r1882
  call void @bs_cli_print(ptr %r1888)
  store i64 0, ptr %r1887
  br label %if_x_375
if_e_374:
  br label %if_x_375
if_x_375:
  %r1889 = load i64, ptr %r1887
  %r1890 = load ptr, ptr %r1882
  call void @bs_dec_rc(ptr %r1890)
  %r1891 = load ptr, ptr %r1850
  call void @bs_dec_rc(ptr %r1891)
  %r1892 = load ptr, ptr %r1842
  call void @bs_dec_rc(ptr %r1892)
  %r1893 = load ptr, ptr %r1839
  call void @bs_dec_rc(ptr %r1893)
  %r1894 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r1894)
  %r1895 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1895)
  %r1896 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1896)
  %r1897 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1897)
  ret i64 0
if_e_371:
  br label %if_x_372
if_x_372:
  %r1898 = load i64, ptr %r1879
  store i64 %r1898, ptr %r1871
  br label %m_end_367
m_next_369:
  %r1899 = getelementptr inbounds i8, ptr %r1870, i64 16
  %r1900 = load i64, ptr %r1899
  %r1901 = icmp eq i64 %r1900, 0
  br i1 %r1901, label %m_arm_376, label %m_next_377
m_arm_376:
  %r1902 = getelementptr inbounds i8, ptr %r1870, i64 24
  %r1903 = load i64, ptr %r1902
  %r1905 = inttoptr i64 %r1903 to ptr
  store ptr %r1905, ptr %r1904
  store i64 0, ptr %r1906
  br i1 true, label %if_t_378, label %if_e_379
if_t_378:
  %r1907 = load ptr, ptr %r1904
  call void @bs_cli_print(ptr %r1907)
  %r1908 = load ptr, ptr %r1850
  call void @bs_dec_rc(ptr %r1908)
  %r1909 = load ptr, ptr %r1842
  call void @bs_dec_rc(ptr %r1909)
  %r1910 = load ptr, ptr %r1839
  call void @bs_dec_rc(ptr %r1910)
  %r1911 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r1911)
  %r1912 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1912)
  %r1913 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1913)
  %r1914 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1914)
  ret i64 1
if_e_379:
  br label %if_x_380
if_x_380:
  %r1915 = load i64, ptr %r1906
  store i64 %r1915, ptr %r1871
  br label %m_end_367
m_next_377:
  br label %m_end_367
m_end_367:
  %r1916 = load i64, ptr %r1871
  %r1917 = load ptr, ptr %r1850
  call void @bs_dec_rc(ptr %r1917)
  %r1918 = load ptr, ptr %r1842
  call void @bs_dec_rc(ptr %r1918)
  %r1919 = load ptr, ptr %r1839
  call void @bs_dec_rc(ptr %r1919)
  store i64 %r1916, ptr %r1827
  br label %if_x_360
if_e_359:
  br label %if_x_360
if_x_360:
  %r1920 = load i64, ptr %r1827
  %r1921 = load ptr, ptr %r293
  %r1922 = call ptr @bs_str_concat(ptr @.str_350, ptr %r1921)
  %r1923 = call ptr @bs_str_concat(ptr %r1922, ptr @.str_351)
  call void @bs_cli_print(ptr %r1923)
  %r1924 = load ptr, ptr %r293
  call void @bs_dec_rc(ptr %r1924)
  %r1925 = load ptr, ptr %r20
  call void @bs_dec_rc(ptr %r1925)
  %r1926 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1926)
  %r1927 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1927)
  ret i64 1
}

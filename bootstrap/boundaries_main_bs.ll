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
declare ptr @bs_fn_core_check_bs_check_modules_incremental(ptr, ptr, ptr)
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
@.str_97 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"P\00" }, align 8
@.str_98 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"B\00" }, align 8
@.str_99 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"T:\00" }, align 8
@.str_100 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"E:\00" }, align 8
@.str_101 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c",\00" }, align 8
@.str_102 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"F:\00" }, align 8
@.str_103 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"(\00" }, align 8
@.str_104 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"):\00" }, align 8
@.str_105 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"|\00" }, align 8
@.str_106 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"_win.bs\00" }, align 8
@.str_107 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"_unix.bs\00" }, align 8
@.str_108 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"O3\00" }, align 8
@.str_109 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"O0\00" }, align 8
@.str_110 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"lib\00" }, align 8
@.str_111 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"bin\00" }, align 8
@.str_112 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"pdep:\00" }, align 8
@.str_113 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"rtbs:\00" }, align 8
@.str_114 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"error: brainstorm.toml not found in \00" }, align 8
@.str_115 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c".brainstorm/\00" }, align 8
@.str_116 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"/build.fp\00" }, align 8
@.str_117 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-O3\00" }, align 8
@.str_118 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-O0\00" }, align 8
@.str_119 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"{\22ok\22:true,\22out\22:\22\00" }, align 8
@.str_120 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"\22,\22compiled\22:0,\22cached\22:true}\00" }, align 8
@.str_121 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Built native \00" }, align 8
@.str_122 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c" (0 compiled, cached, \00" }, align 8
@.str_123 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c")\00" }, align 8
@.str_124 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"ERROR: \00" }, align 8
@.str_125 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c".brainstorm/self_obj\00" }, align 8
@.str_126 = private constant { i64, i32, i32, [43 x i8] } { i64 -1, i32 1, i32 42, [43 x i8] c"error: runtime bs_rt.c not found (checked \00" }, align 8
@.str_127 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"net\00" }, align 8
@.str_128 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"nonet\00" }, align 8
@.str_129 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"/.brainstorm/cache\00" }, align 8
@.str_130 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"/bs_rt_\00" }, align 8
@.str_131 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c".o\00" }, align 8
@.str_132 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"--bs-batch\00" }, align 8
@.str_133 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"-DBS_BUILD_LIB\00" }, align 8
@.str_134 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"-DBS_ENABLE_NET\00" }, align 8
@.str_135 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"/bs_policy_\00" }, align 8
@.str_136 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"/bs_policy.ll\00" }, align 8
@.str_137 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--bs-next\00" }, align 8
@.str_138 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"/bs_rt_bs_\00" }, align 8
@.str_139 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"runtime/bs/\00" }, align 8
@.str_140 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".ll\00" }, align 8
@.str_141 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"clang batch failed: \00" }, align 8
@.str_142 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"/link.hash\00" }, align 8
@.str_143 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c"\22,\22compiled\22:0,\22cached\22:\00" }, align 8
@.str_144 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"}\00" }, align 8
@.str_145 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c" (0 compiled, \00" }, align 8
@.str_146 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c" cached, \00" }, align 8
@.str_147 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"-fuse-ld=lld\00" }, align 8
@.str_148 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"/usr/bin/ld.lld\00" }, align 8
@.str_149 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"-shared\00" }, align 8
@.str_150 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"-lwinhttp\00" }, align 8
@.str_151 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"-lws2_32\00" }, align 8
@.str_152 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-lm\00" }, align 8
@.str_153 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"-lpthread\00" }, align 8
@.str_154 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"#pragma once\00" }, align 8
@.str_155 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"#include <stdint.h>\00" }, align 8
@.str_156 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"#include <stdbool.h>\00" }, align 8
@.str_157 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"main\00" }, align 8
@.str_158 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"int\00" }, align 8
@.str_159 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"int64_t\00" }, align 8
@.str_160 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"float\00" }, align 8
@.str_161 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"double\00" }, align 8
@.str_162 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"bool\00" }, align 8
@.str_163 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"void*\00" }, align 8
@.str_164 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c" \00" }, align 8
@.str_165 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c", \00" }, align 8
@.str_166 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" bs_fn_\00" }, align 8
@.str_167 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c");\00" }, align 8
@.str_168 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c".dll\00" }, align 8
@.str_169 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c".h\00" }, align 8
@.str_170 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".so\00" }, align 8
@.str_171 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c".dylib\00" }, align 8
@.str_172 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"\22,\22compiled\22:\00" }, align 8
@.str_173 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c",\22cached\22:\00" }, align 8
@.str_174 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c" (\00" }, align 8
@.str_175 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c" compiled, \00" }, align 8
@.str_176 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"link failed: \00" }, align 8
@.str_177 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"__manifest__=\00" }, align 8
@.str_178 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c".brainstorm/test.hashes\00" }, align 8
@.str_179 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"__manifest__\00" }, align 8
@.str_180 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"use \00" }, align 8
@.str_181 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c".{\00" }, align 8
@.str_182 = private constant { i64, i32, i32, [48 x i8] } { i64 -1, i32 1, i32 47, [48 x i8] c"{\22ok\22:true,\22passed\22:0,\22failed\22:0,\22cached\22:true}\00" }, align 8
@.str_183 = private constant { i64, i32, i32, [41 x i8] } { i64 -1, i32 1, i32 40, [41 x i8] c"Tests: 0 affected (all cached, 0 failed)\00" }, align 8
@.str_184 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"ERROR: E0209 \00" }, align 8
@.str_185 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"::\00" }, align 8
@.str_186 = private constant { i64, i32, i32, [62 x i8] } { i64 -1, i32 1, i32 61, [62 x i8] c": example block targets private function \E2\80\94 mark it `pub fn`\00" }, align 8
@.str_187 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"ERROR: E0210 \00" }, align 8
@.str_188 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c": example references private helper `\00" }, align 8
@.str_189 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"` \E2\80\94 mark it `pub fn` or inline it\00" }, align 8
@.str_190 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"::verify(\00" }, align 8
@.str_191 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"): references private helper `\00" }, align 8
@.str_192 = private constant { i64, i32, i32, [45 x i8] } { i64 -1, i32 1, i32 44, [45 x i8] c"{\22ok\22:true,\22passed\22:0,\22failed\22:0,\22cached\22:0}\00" }, align 8
@.str_193 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c"Tests: 0 passed, 0 failed\00" }, align 8
@.str_194 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c".brainstorm/bs_test_runner.exe\00" }, align 8
@.str_195 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"test_ir\00" }, align 8
@.str_196 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"_bs_test_runner.bs\00" }, align 8
@.str_197 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"/boundaries\00" }, align 8
@.str_198 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"/brainstorm.toml\00" }, align 8
@.str_199 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"/core/hello.bs\00" }, align 8
@.str_200 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"/boundaries/main.bs\00" }, align 8
@.str_201 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"Initialized brainstorm project `\00" }, align 8
@.str_202 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"file\00" }, align 8
@.str_203 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"put\00" }, align 8
@.str_204 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"rename\00" }, align 8
@.str_205 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"rm\00" }, align 8
@.str_206 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"{\22ok\22:false,\22applied\22:\00" }, align 8
@.str_207 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c",\22errors\22:\00" }, align 8
@.str_208 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"dist/\00" }, align 8
@.str_209 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c".exe\00" }, align 8
@.str_210 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"ir\00" }, align 8
@.str_211 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22applied\22:\00" }, align 8
@.str_212 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c",\22run\22:\22\00" }, align 8
@.str_213 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"\22}\00" }, align 8
@.str_214 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"run failed: \00" }, align 8
@.str_215 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"Applied \00" }, align 8
@.str_216 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c" op(s) OK\00" }, align 8
@.str_217 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"brainstorm \00" }, align 8
@.str_218 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c" (self-hosted native LLVM compiler)\00" }, align 8
@.str_219 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"USAGE:\00" }, align 8
@.str_220 = private constant { i64, i32, i32, [51 x i8] } { i64 -1, i32 1, i32 50, [51 x i8] c"  brainstorm [--project <dir>] <command> [options]\00" }, align 8
@.str_221 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"PROJECT & GRAPH:\00" }, align 8
@.str_222 = private constant { i64, i32, i32, [59 x i8] } { i64 -1, i32 1, i32 58, [59 x i8] c"  init <dir>             Scaffold a new Brainstorm project\00" }, align 8
@.str_223 = private constant { i64, i32, i32, [68 x i8] } { i64 -1, i32 1, i32 67, [68 x i8] c"  brief                  Compact map + [todo] + failing test traces\00" }, align 8
@.str_224 = private constant { i64, i32, i32, [68 x i8] } { i64 -1, i32 1, i32 67, [68 x i8] c"  map [--apply]          Print dependency map or apply a map sketch\00" }, align 8
@.str_225 = private constant { i64, i32, i32, [60 x i8] } { i64 -1, i32 1, i32 59, [60 x i8] c"  show <sym>             Show symbol definition and callers\00" }, align 8
@.str_226 = private constant { i64, i32, i32, [64 x i8] } { i64 -1, i32 1, i32 63, [64 x i8] c"  impact <sym>           Show transitive dependents of a symbol\00" }, align 8
@.str_227 = private constant { i64, i32, i32, [63 x i8] } { i64 -1, i32 1, i32 62, [63 x i8] c"  search <query>         Zero-decode search across the project\00" }, align 8
@.str_228 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"EDITING & PACKAGING:\00" }, align 8
@.str_229 = private constant { i64, i32, i32, [81 x i8] } { i64 -1, i32 1, i32 80, [81 x i8] c"  apply [flags]          Atomic batch edit (file/put/rename/rm) + check/test/run\00" }, align 8
@.str_230 = private constant { i64, i32, i32, [70 x i8] } { i64 -1, i32 1, i32 69, [70 x i8] c"  put <file::sym>        Replace or append a single symbol from stdin\00" }, align 8
@.str_231 = private constant { i64, i32, i32, [66 x i8] } { i64 -1, i32 1, i32 65, [66 x i8] c"  rename <old> <new>     Rename a symbol across the project graph\00" }, align 8
@.str_232 = private constant { i64, i32, i32, [41 x i8] } { i64 -1, i32 1, i32 40, [41 x i8] c"  rm <sym>               Remove a symbol\00" }, align 8
@.str_233 = private constant { i64, i32, i32, [53 x i8] } { i64 -1, i32 1, i32 52, [53 x i8] c"  fmt                    Format all .bs source files\00" }, align 8
@.str_234 = private constant { i64, i32, i32, [71 x i8] } { i64 -1, i32 1, i32 70, [71 x i8] c"  pack [out.bspkg]       Pack project into a compressed .bspkg archive\00" }, align 8
@.str_235 = private constant { i64, i32, i32, [49 x i8] } { i64 -1, i32 1, i32 48, [49 x i8] c"  unpack <pkg> [dir]     Unpack a .bspkg archive\00" }, align 8
@.str_236 = private constant { i64, i32, i32, [74 x i8] } { i64 -1, i32 1, i32 73, [74 x i8] c"  embed <file> <out.bs>  Embed a static asset as a pure .bs byte constant\00" }, align 8
@.str_237 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"BUILD, TEST & RUN:\00" }, align 8
@.str_238 = private constant { i64, i32, i32, [60 x i8] } { i64 -1, i32 1, i32 59, [60 x i8] c"  check [--json]         Type, purity, and capability check\00" }, align 8
@.str_239 = private constant { i64, i32, i32, [84 x i8] } { i64 -1, i32 1, i32 83, [84 x i8] c"  test [--strict|--changed] Run co-located example tests (or only affected modules)\00" }, align 8
@.str_240 = private constant { i64, i32, i32, [71 x i8] } { i64 -1, i32 1, i32 70, [71 x i8] c"  build [--release|--lib] Compile native binary (-O3) or C-ABI library\00" }, align 8
@.str_241 = private constant { i64, i32, i32, [54 x i8] } { i64 -1, i32 1, i32 53, [54 x i8] c"  run [--release|--dry-run] Build and execute project\00" }, align 8
@.str_242 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"MAINTENANCE:\00" }, align 8
@.str_243 = private constant { i64, i32, i32, [86 x i8] } { i64 -1, i32 1, i32 85, [86 x i8] c"  deps [--frozen|--update] Resolve/verify transitive [dependencies] & brainstorm.lock\00" }, align 8
@.str_244 = private constant { i64, i32, i32, [83 x i8] } { i64 -1, i32 1, i32 82, [83 x i8] c"  upgrade                Upgrade brainstorm, runtime, and stdlib to latest release\00" }, align 8
@.str_245 = private constant { i64, i32, i32, [51 x i8] } { i64 -1, i32 1, i32 50, [51 x i8] c"  -V, --version          Print version information\00" }, align 8
@.str_246 = private constant { i64, i32, i32, [49 x i8] } { i64 -1, i32 1, i32 48, [49 x i8] c"  -h, --help             Print this help message\00" }, align 8
@.str_247 = private constant { i64, i32, i32, [46 x i8] } { i64 -1, i32 1, i32 45, [46 x i8] c"No [dependencies] declared in brainstorm.toml\00" }, align 8
@.str_248 = private constant { i64, i32, i32, [38 x i8] } { i64 -1, i32 1, i32 37, [38 x i8] c"error: failed to resolve dependencies\00" }, align 8
@.str_249 = private constant { i64, i32, i32, [53 x i8] } { i64 -1, i32 1, i32 52, [53 x i8] c"error: --frozen requires an existing brainstorm.lock\00" }, align 8
@.str_250 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"error: dependency `\00" }, align 8
@.str_251 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"` missing from brainstorm.lock\00" }, align 8
@.str_252 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c"` SHA-256 mismatch (lock=\00" }, align 8
@.str_253 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c", actual=\00" }, align 8
@.str_254 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Verified \00" }, align 8
@.str_255 = private constant { i64, i32, i32, [48 x i8] } { i64 -1, i32 1, i32 47, [48 x i8] c" frozen dependencies against brainstorm.lock OK\00" }, align 8
@.str_256 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c"# Auto-generated by brainstorm deps\00" }, align 8
@.str_257 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"local\00" }, align 8
@.str_258 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"rev-parse\00" }, align 8
@.str_259 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"bspkg\00" }, align 8
@.str_260 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c" = \22\00" }, align 8
@.str_261 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"\22 | rev=\00" }, align 8
@.str_262 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" | sha256=\00" }, align 8
@.str_263 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"  \00" }, align 8
@.str_264 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c" -> \00" }, align 8
@.str_265 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c", sha256=\00" }, align 8
@.str_266 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"...)\00" }, align 8
@.str_267 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Resolved \00" }, align 8
@.str_268 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" dependencies -> brainstorm.lock\00" }, align 8
@.str_269 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"Upgrading brainstorm \00" }, align 8
@.str_270 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c" to the latest GitHub release...\00" }, align 8
@.str_271 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"powershell\00" }, align 8
@.str_272 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"-NoProfile\00" }, align 8
@.str_273 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"-ExecutionPolicy\00" }, align 8
@.str_274 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"Bypass\00" }, align 8
@.str_275 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"-Command\00" }, align 8
@.str_276 = private constant { i64, i32, i32, [89 x i8] } { i64 -1, i32 1, i32 88, [89 x i8] c"irm https://raw.githubusercontent.com/James-Danforth/brainstorm/master/install.ps1 | iex\00" }, align 8
@.str_277 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"sh\00" }, align 8
@.str_278 = private constant { i64, i32, i32, [94 x i8] } { i64 -1, i32 1, i32 93, [94 x i8] c"curl -fsSL https://raw.githubusercontent.com/James-Danforth/brainstorm/master/install.sh | sh\00" }, align 8
@.str_279 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"error: upgrade failed: \00" }, align 8
@.str_280 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"--\00" }, align 8
@.str_281 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--project\00" }, align 8
@.str_282 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"--out\00" }, align 8
@.str_283 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--file\00" }, align 8
@.str_284 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--code\00" }, align 8
@.str_285 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--json\00" }, align 8
@.str_286 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--release\00" }, align 8
@.str_287 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"--lib\00" }, align 8
@.str_288 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"--apply\00" }, align 8
@.str_289 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--strict\00" }, align 8
@.str_290 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--changed\00" }, align 8
@.str_291 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"--run\00" }, align 8
@.str_292 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"--check\00" }, align 8
@.str_293 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--dry-run\00" }, align 8
@.str_294 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--frozen\00" }, align 8
@.str_295 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--update\00" }, align 8
@.str_296 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"--no-cache\00" }, align 8
@.str_297 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--verbose\00" }, align 8
@.str_298 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--version\00" }, align 8
@.str_299 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-V\00" }, align 8
@.str_300 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-v\00" }, align 8
@.str_301 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c" (self-hosted)\00" }, align 8
@.str_302 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--help\00" }, align 8
@.str_303 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-h\00" }, align 8
@.str_304 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"map\00" }, align 8
@.str_305 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"help\00" }, align 8
@.str_306 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"deps\00" }, align 8
@.str_307 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"upgrade\00" }, align 8
@.str_308 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"init\00" }, align 8
@.str_309 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"my-app\00" }, align 8
@.str_310 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"info\00" }, align 8
@.str_311 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"pkg=\00" }, align 8
@.str_312 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" entry=\00" }, align 8
@.str_313 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" cli=\00" }, align 8
@.str_314 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"lex\00" }, align 8
@.str_315 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"boundaries/main.bs\00" }, align 8
@.str_316 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c": \00" }, align 8
@.str_317 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" tokens\00" }, align 8
@.str_318 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22created\22:\00" }, align 8
@.str_319 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Applied map: \00" }, align 8
@.str_320 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" file(s) created\00" }, align 8
@.str_321 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"{\22ok\22:true,\22map\22:\22\00" }, align 8
@.str_322 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"brief\00" }, align 8
@.str_323 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"\22,\22diagnostics\22:\00" }, align 8
@.str_324 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"=== MAP ===\00" }, align 8
@.str_325 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"=== DIAGNOSTICS ===\00" }, align 8
@.str_326 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"show\00" }, align 8
@.str_327 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"{\22ok\22:true,\22show\22:\22\00" }, align 8
@.str_328 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"impact\00" }, align 8
@.str_329 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22impact\22:\22\00" }, align 8
@.str_330 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"=== put \00" }, align 8
@.str_331 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" ===\0A\00" }, align 8
@.str_332 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"=== rename \00" }, align 8
@.str_333 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"error: cannot remove `\00" }, align 8
@.str_334 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"` \E2\80\94 \00" }, align 8
@.str_335 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c" caller(s) still reference it\00" }, align 8
@.str_336 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"=== rm \00" }, align 8
@.str_337 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"apply\00" }, align 8
@.str_338 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"fmt\00" }, align 8
@.str_339 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c" file(s) need formatting\00" }, align 8
@.str_340 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"Formatted \00" }, align 8
@.str_341 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c" file(s)\00" }, align 8
@.str_342 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"check\00" }, align 8
@.str_343 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c".brainstorm/check.fp\00" }, align 8
@.str_344 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c".brainstorm/check.cache\00" }, align 8
@.str_345 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"{\22ok\22:true,\22checked\22:0,\22cached\22:\00" }, align 8
@.str_346 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c",\22diagnostics\22:[]}\00" }, align 8
@.str_347 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"CHECK OK: \00" }, align 8
@.str_348 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c" modules (cached, 0 errors)\00" }, align 8
@.str_349 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:false,\22errors\22:\00" }, align 8
@.str_350 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22checked\22:\00" }, align 8
@.str_351 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" modules (\00" }, align 8
@.str_352 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" checked, \00" }, align 8
@.str_353 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c" cached, 0 errors)\00" }, align 8
@.str_354 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"search\00" }, align 8
@.str_355 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c".brainstorm/index.bsc\00" }, align 8
@.str_356 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"{\22ok\22:true,\22hits\22:\00" }, align 8
@.str_357 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c",\22index_bytes\22:\00" }, align 8
@.str_358 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c",\22bytes_decompressed\22:0,\22results\22:\22\00" }, align 8
@.str_359 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"SEARCH \22\00" }, align 8
@.str_360 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"\22: \00" }, align 8
@.str_361 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c" hit(s) (0B source decompressed, index=\00" }, align 8
@.str_362 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"B)\00" }, align 8
@.str_363 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"pack\00" }, align 8
@.str_364 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c".bspkg\00" }, align 8
@.str_365 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"Packed \00" }, align 8
@.str_366 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" files -> \00" }, align 8
@.str_367 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"B -> \00" }, align 8
@.str_368 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"B, \00" }, align 8
@.str_369 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"%)\00" }, align 8
@.str_370 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"unpack\00" }, align 8
@.str_371 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Unpacked \00" }, align 8
@.str_372 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c" files from \00" }, align 8
@.str_373 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"embed\00" }, align 8
@.str_374 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"core/embedded_asset.bs\00" }, align 8
@.str_375 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"asset\00" }, align 8
@.str_376 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"error: could not read asset `\00" }, align 8
@.str_377 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Embedded \00" }, align 8
@.str_378 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"B) -> \00" }, align 8
@.str_379 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" (fn \00" }, align 8
@.str_380 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"_bytes() -> Bytes)\00" }, align 8
@.str_381 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"test\00" }, align 8
@.str_382 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"build\00" }, align 8
@.str_383 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"self_ir\00" }, align 8
@.str_384 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"run\00" }, align 8
@.str_385 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c"error: unknown command `\00" }, align 8
@.str_386 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c"`. Run `brainstorm --help`.\00" }, align 8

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
  %r26 = alloca i64
  %r31 = alloca ptr
  %r49 = alloca i64
  %r50 = alloca ptr
  %r62 = alloca i64
  %r82 = alloca i64
  %r83 = alloca ptr
  %r110 = alloca i64
  %r111 = alloca ptr
  %r123 = alloca i64
  %r143 = alloca i64
  %r144 = alloca ptr
  %r156 = alloca i64
  %r177 = alloca i64
  %r178 = alloca ptr
  %r187 = alloca i64
  %r189 = alloca ptr
  %r198 = alloca i64
  %r199 = alloca ptr
  %r214 = alloca ptr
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
  %r23 = load ptr, ptr %r17
  %r24 = getelementptr inbounds i8, ptr %r23, i64 24
  %r25 = load i1, ptr %r24
  store i64 0, ptr %r26
  br i1 %r25, label %if_t_5, label %if_e_6
if_t_5:
  %r27 = ptrtoint ptr @.str_97 to i64
  store i64 %r27, ptr %r26
  br label %if_x_7
if_e_6:
  %r28 = ptrtoint ptr @.str_98 to i64
  store i64 %r28, ptr %r26
  br label %if_x_7
if_x_7:
  %r29 = load i64, ptr %r26
  %r30 = inttoptr i64 %r29 to ptr
  store ptr %r30, ptr %r31
  call void @bs_inc_rc(ptr %r30)
  %r32 = load ptr, ptr %r9
  %r33 = load ptr, ptr %r17
  %r34 = getelementptr inbounds i8, ptr %r33, i64 16
  %r35 = load ptr, ptr %r34
  %r36 = call ptr @bs_str_concat(ptr %r35, ptr @.str_34)
  %r37 = load ptr, ptr %r31
  %r38 = call ptr @bs_str_concat(ptr %r36, ptr %r37)
  call void @bs_inc_rc(ptr %r38)
  %r39 = ptrtoint ptr %r38 to i64
  %r40 = call ptr @bs_list_push(ptr %r32, i64 %r39)
  store ptr %r40, ptr %r9
  %r41 = load ptr, ptr %r17
  %r42 = getelementptr inbounds i8, ptr %r41, i64 48
  %r43 = load ptr, ptr %r42
  %r44 = getelementptr inbounds i8, ptr %r43, i64 12
  %r45 = load i32, ptr %r44
  %r46 = zext i32 %r45 to i64
  %r47 = getelementptr inbounds i8, ptr %r43, i64 24
  %r48 = load ptr, ptr %r47
  store i64 0, ptr %r49
  br label %f_c_8
f_c_8:
  %r51 = load i64, ptr %r49
  %r52 = icmp slt i64 %r51, %r46
  br i1 %r52, label %f_b_9, label %f_e_11
f_b_9:
  %r53 = getelementptr inbounds i64, ptr %r48, i64 %r51
  %r54 = load i64, ptr %r53
  %r55 = inttoptr i64 %r54 to ptr
  store ptr %r55, ptr %r50
  %r56 = load ptr, ptr %r50
  %r57 = getelementptr inbounds i8, ptr %r56, i64 40
  %r58 = load ptr, ptr %r57
  %r59 = getelementptr inbounds i8, ptr %r58, i64 12
  %r60 = load i32, ptr %r59
  %r61 = zext i32 %r60 to i64
  store i64 %r61, ptr %r62
  %r63 = load ptr, ptr %r9
  %r64 = load ptr, ptr %r50
  %r65 = getelementptr inbounds i8, ptr %r64, i64 24
  %r66 = load ptr, ptr %r65
  %r67 = call ptr @bs_str_concat(ptr @.str_99, ptr %r66)
  %r68 = call ptr @bs_str_concat(ptr %r67, ptr @.str_34)
  %r69 = load i64, ptr %r62
  %r70 = call ptr @bs_int_to_str(i64 %r69)
  %r71 = call ptr @bs_str_concat(ptr %r68, ptr %r70)
  call void @bs_inc_rc(ptr %r71)
  %r72 = ptrtoint ptr %r71 to i64
  %r73 = call ptr @bs_list_push(ptr %r63, i64 %r72)
  store ptr %r73, ptr %r9
  %r74 = load ptr, ptr %r50
  %r75 = getelementptr inbounds i8, ptr %r74, i64 40
  %r76 = load ptr, ptr %r75
  %r77 = getelementptr inbounds i8, ptr %r76, i64 12
  %r78 = load i32, ptr %r77
  %r79 = zext i32 %r78 to i64
  %r80 = getelementptr inbounds i8, ptr %r76, i64 24
  %r81 = load ptr, ptr %r80
  store i64 0, ptr %r82
  br label %f_c_12
f_c_12:
  %r84 = load i64, ptr %r82
  %r85 = icmp slt i64 %r84, %r79
  br i1 %r85, label %f_b_13, label %f_e_15
f_b_13:
  %r86 = getelementptr inbounds i64, ptr %r81, i64 %r84
  %r87 = load i64, ptr %r86
  %r88 = inttoptr i64 %r87 to ptr
  store ptr %r88, ptr %r83
  %r89 = load ptr, ptr %r9
  %r90 = load ptr, ptr %r83
  %r91 = getelementptr inbounds i8, ptr %r90, i64 16
  %r92 = load ptr, ptr %r91
  %r93 = call ptr @bs_str_concat(ptr %r92, ptr @.str_34)
  %r94 = load ptr, ptr %r83
  %r95 = getelementptr inbounds i8, ptr %r94, i64 24
  %r96 = load ptr, ptr %r95
  %r97 = call ptr @bs_str_concat(ptr %r93, ptr %r96)
  call void @bs_inc_rc(ptr %r97)
  %r98 = ptrtoint ptr %r97 to i64
  %r99 = call ptr @bs_list_push(ptr %r89, i64 %r98)
  store ptr %r99, ptr %r9
  br label %f_s_14
f_s_14:
  %r100 = add i64 %r84, 1
  store i64 %r100, ptr %r82
  br label %f_c_12
f_e_15:
  br label %f_s_10
f_s_10:
  %r101 = add i64 %r51, 1
  store i64 %r101, ptr %r49
  br label %f_c_8
f_e_11:
  %r102 = load ptr, ptr %r17
  %r103 = getelementptr inbounds i8, ptr %r102, i64 56
  %r104 = load ptr, ptr %r103
  %r105 = getelementptr inbounds i8, ptr %r104, i64 12
  %r106 = load i32, ptr %r105
  %r107 = zext i32 %r106 to i64
  %r108 = getelementptr inbounds i8, ptr %r104, i64 24
  %r109 = load ptr, ptr %r108
  store i64 0, ptr %r110
  br label %f_c_16
f_c_16:
  %r112 = load i64, ptr %r110
  %r113 = icmp slt i64 %r112, %r107
  br i1 %r113, label %f_b_17, label %f_e_19
f_b_17:
  %r114 = getelementptr inbounds i64, ptr %r109, i64 %r112
  %r115 = load i64, ptr %r114
  %r116 = inttoptr i64 %r115 to ptr
  store ptr %r116, ptr %r111
  %r117 = load ptr, ptr %r111
  %r118 = getelementptr inbounds i8, ptr %r117, i64 40
  %r119 = load ptr, ptr %r118
  %r120 = getelementptr inbounds i8, ptr %r119, i64 12
  %r121 = load i32, ptr %r120
  %r122 = zext i32 %r121 to i64
  store i64 %r122, ptr %r123
  %r124 = load ptr, ptr %r9
  %r125 = load ptr, ptr %r111
  %r126 = getelementptr inbounds i8, ptr %r125, i64 24
  %r127 = load ptr, ptr %r126
  %r128 = call ptr @bs_str_concat(ptr @.str_100, ptr %r127)
  %r129 = call ptr @bs_str_concat(ptr %r128, ptr @.str_34)
  %r130 = load i64, ptr %r123
  %r131 = call ptr @bs_int_to_str(i64 %r130)
  %r132 = call ptr @bs_str_concat(ptr %r129, ptr %r131)
  call void @bs_inc_rc(ptr %r132)
  %r133 = ptrtoint ptr %r132 to i64
  %r134 = call ptr @bs_list_push(ptr %r124, i64 %r133)
  store ptr %r134, ptr %r9
  %r135 = load ptr, ptr %r111
  %r136 = getelementptr inbounds i8, ptr %r135, i64 40
  %r137 = load ptr, ptr %r136
  %r138 = getelementptr inbounds i8, ptr %r137, i64 12
  %r139 = load i32, ptr %r138
  %r140 = zext i32 %r139 to i64
  %r141 = getelementptr inbounds i8, ptr %r137, i64 24
  %r142 = load ptr, ptr %r141
  store i64 0, ptr %r143
  br label %f_c_20
f_c_20:
  %r145 = load i64, ptr %r143
  %r146 = icmp slt i64 %r145, %r140
  br i1 %r146, label %f_b_21, label %f_e_23
f_b_21:
  %r147 = getelementptr inbounds i64, ptr %r142, i64 %r145
  %r148 = load i64, ptr %r147
  %r149 = inttoptr i64 %r148 to ptr
  store ptr %r149, ptr %r144
  %r150 = load ptr, ptr %r144
  %r151 = getelementptr inbounds i8, ptr %r150, i64 24
  %r152 = load ptr, ptr %r151
  %r153 = getelementptr inbounds i8, ptr %r152, i64 12
  %r154 = load i32, ptr %r153
  %r155 = zext i32 %r154 to i64
  store i64 %r155, ptr %r156
  %r157 = load ptr, ptr %r9
  %r158 = load ptr, ptr %r144
  %r159 = getelementptr inbounds i8, ptr %r158, i64 16
  %r160 = load ptr, ptr %r159
  %r161 = call ptr @bs_str_concat(ptr %r160, ptr @.str_34)
  %r162 = load i64, ptr %r156
  %r163 = call ptr @bs_int_to_str(i64 %r162)
  %r164 = call ptr @bs_str_concat(ptr %r161, ptr %r163)
  call void @bs_inc_rc(ptr %r164)
  %r165 = ptrtoint ptr %r164 to i64
  %r166 = call ptr @bs_list_push(ptr %r157, i64 %r165)
  store ptr %r166, ptr %r9
  br label %f_s_22
f_s_22:
  %r167 = add i64 %r145, 1
  store i64 %r167, ptr %r143
  br label %f_c_20
f_e_23:
  br label %f_s_18
f_s_18:
  %r168 = add i64 %r112, 1
  store i64 %r168, ptr %r110
  br label %f_c_16
f_e_19:
  %r169 = load ptr, ptr %r17
  %r170 = getelementptr inbounds i8, ptr %r169, i64 64
  %r171 = load ptr, ptr %r170
  %r172 = getelementptr inbounds i8, ptr %r171, i64 12
  %r173 = load i32, ptr %r172
  %r174 = zext i32 %r173 to i64
  %r175 = getelementptr inbounds i8, ptr %r171, i64 24
  %r176 = load ptr, ptr %r175
  store i64 0, ptr %r177
  br label %f_c_24
f_c_24:
  %r179 = load i64, ptr %r177
  %r180 = icmp slt i64 %r179, %r174
  br i1 %r180, label %f_b_25, label %f_e_27
f_b_25:
  %r181 = getelementptr inbounds i64, ptr %r176, i64 %r179
  %r182 = load i64, ptr %r181
  %r183 = inttoptr i64 %r182 to ptr
  store ptr %r183, ptr %r178
  %r184 = load ptr, ptr %r178
  %r185 = getelementptr inbounds i8, ptr %r184, i64 16
  %r186 = load i1, ptr %r185
  store i64 0, ptr %r187
  br i1 %r186, label %if_t_28, label %if_e_29
if_t_28:
  %r188 = call ptr @bs_list_alloc(i64 0)
  store ptr %r188, ptr %r189
  %r190 = load ptr, ptr %r178
  %r191 = getelementptr inbounds i8, ptr %r190, i64 48
  %r192 = load ptr, ptr %r191
  %r193 = getelementptr inbounds i8, ptr %r192, i64 12
  %r194 = load i32, ptr %r193
  %r195 = zext i32 %r194 to i64
  %r196 = getelementptr inbounds i8, ptr %r192, i64 24
  %r197 = load ptr, ptr %r196
  store i64 0, ptr %r198
  br label %f_c_31
f_c_31:
  %r200 = load i64, ptr %r198
  %r201 = icmp slt i64 %r200, %r195
  br i1 %r201, label %f_b_32, label %f_e_34
f_b_32:
  %r202 = getelementptr inbounds i64, ptr %r197, i64 %r200
  %r203 = load i64, ptr %r202
  %r204 = inttoptr i64 %r203 to ptr
  store ptr %r204, ptr %r199
  %r205 = load ptr, ptr %r189
  %r206 = load ptr, ptr %r199
  %r207 = getelementptr inbounds i8, ptr %r206, i64 24
  %r208 = load ptr, ptr %r207
  call void @bs_inc_rc(ptr %r208)
  %r209 = ptrtoint ptr %r208 to i64
  %r210 = call ptr @bs_list_push(ptr %r205, i64 %r209)
  store ptr %r210, ptr %r189
  br label %f_s_33
f_s_33:
  %r211 = add i64 %r200, 1
  store i64 %r211, ptr %r198
  br label %f_c_31
f_e_34:
  %r212 = load ptr, ptr %r189
  %r213 = call ptr @bs_list_join(ptr %r212, ptr @.str_101)
  store ptr %r213, ptr %r214
  %r215 = load ptr, ptr %r9
  %r216 = load ptr, ptr %r178
  %r217 = getelementptr inbounds i8, ptr %r216, i64 32
  %r218 = load ptr, ptr %r217
  %r219 = call ptr @bs_str_concat(ptr @.str_102, ptr %r218)
  %r220 = call ptr @bs_str_concat(ptr %r219, ptr @.str_103)
  %r221 = load ptr, ptr %r214
  %r222 = call ptr @bs_str_concat(ptr %r220, ptr %r221)
  %r223 = call ptr @bs_str_concat(ptr %r222, ptr @.str_104)
  %r224 = load ptr, ptr %r178
  %r225 = getelementptr inbounds i8, ptr %r224, i64 56
  %r226 = load ptr, ptr %r225
  %r227 = call ptr @bs_str_concat(ptr %r223, ptr %r226)
  call void @bs_inc_rc(ptr %r227)
  %r228 = ptrtoint ptr %r227 to i64
  %r229 = call ptr @bs_list_push(ptr %r215, i64 %r228)
  store ptr %r229, ptr %r9
  %r230 = load ptr, ptr %r214
  call void @bs_dec_rc(ptr %r230)
  %r231 = load ptr, ptr %r189
  call void @bs_dec_rc(ptr %r231)
  store i64 0, ptr %r187
  br label %if_x_30
if_e_29:
  br label %if_x_30
if_x_30:
  %r232 = load i64, ptr %r187
  br label %f_s_26
f_s_26:
  %r233 = add i64 %r179, 1
  store i64 %r233, ptr %r177
  br label %f_c_24
f_e_27:
  %r234 = load ptr, ptr %r31
  call void @bs_dec_rc(ptr %r234)
  br label %f_s_3
f_s_3:
  %r235 = add i64 %r18, 1
  store i64 %r235, ptr %r16
  br label %f_c_1
f_e_4:
  %r236 = load ptr, ptr %r9
  %r237 = call ptr @bs_list_join(ptr %r236, ptr @.str_105)
  %r238 = call ptr @bs_sha256(ptr %r237)
  %r239 = call ptr @bs_str_slice(ptr %r238, i64 0, i64 12)
  %r240 = load ptr, ptr %r9
  %r241 = icmp ne ptr %r240, %r239
  br i1 %r241, label %arc_d_35, label %arc_s_36
arc_d_35:
  call void @bs_dec_rc(ptr %r240)
  br label %arc_s_36
arc_s_36:
  ret ptr %r239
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
  %r12 = call i8 @bs_str_ends_with(ptr %r11, ptr @.str_106)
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
  %r19 = call i8 @bs_str_ends_with(ptr %r18, ptr @.str_107)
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
  %r65 = alloca i64
  %r68 = alloca ptr
  %r79 = alloca i64
  %r80 = alloca ptr
  %r94 = alloca ptr
  %r99 = alloca ptr
  %r103 = alloca i64
  %r112 = alloca ptr
  %r130 = alloca ptr
  %r136 = alloca ptr
  %r141 = alloca ptr
  %r150 = alloca ptr
  %r155 = alloca i64
  %r160 = alloca ptr
  %r168 = alloca i1
  %r174 = alloca ptr
  %r181 = alloca ptr
  %r188 = alloca i64
  %r189 = alloca ptr
  %r198 = alloca i64
  %r206 = alloca ptr
  %r211 = alloca ptr
  %r233 = alloca i64
  %r234 = alloca ptr
  %r247 = alloca ptr
  %r252 = alloca ptr
  %r256 = alloca ptr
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
  %r18 = ptrtoint ptr @.str_108 to i64
  store i64 %r18, ptr %r17
  br label %if_x_3
if_e_2:
  %r19 = ptrtoint ptr @.str_109 to i64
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
  %r26 = ptrtoint ptr @.str_110 to i64
  store i64 %r26, ptr %r25
  br label %if_x_6
if_e_5:
  %r27 = ptrtoint ptr @.str_111 to i64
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
  %r62 = load ptr, ptr %r2
  %r63 = call i8 @bs_str_contains(ptr %r62, ptr @.str_70)
  %r64 = icmp ne i8 %r63, 0
  store i64 0, ptr %r65
  br i1 %r64, label %if_t_13, label %if_e_14
if_t_13:
  %r66 = load ptr, ptr %r2
  %r67 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r66)
  store ptr %r67, ptr %r68
  %r69 = load ptr, ptr %r68
  %r70 = getelementptr inbounds i8, ptr %r69, i64 112
  %r71 = load ptr, ptr %r70
  %r72 = call ptr @bs_map_keys(ptr %r71)
  %r73 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r72)
  %r74 = getelementptr inbounds i8, ptr %r73, i64 12
  %r75 = load i32, ptr %r74
  %r76 = zext i32 %r75 to i64
  %r77 = getelementptr inbounds i8, ptr %r73, i64 24
  %r78 = load ptr, ptr %r77
  store i64 0, ptr %r79
  br label %f_c_16
f_c_16:
  %r81 = load i64, ptr %r79
  %r82 = icmp slt i64 %r81, %r76
  br i1 %r82, label %f_b_17, label %f_e_19
f_b_17:
  %r83 = getelementptr inbounds i64, ptr %r78, i64 %r81
  %r84 = load i64, ptr %r83
  %r85 = inttoptr i64 %r84 to ptr
  store ptr %r85, ptr %r80
  %r86 = load ptr, ptr %r68
  %r87 = getelementptr inbounds i8, ptr %r86, i64 112
  %r88 = load ptr, ptr %r87
  %r89 = load ptr, ptr %r80
  %r90 = call ptr @bs_map_get(ptr %r88, ptr %r89)
  %r91 = getelementptr inbounds i8, ptr %r90, i64 16
  %r92 = load i64, ptr %r91
  %r93 = icmp eq i64 %r92, 0
  br i1 %r93, label %coal_fb_20, label %coal_ok_21
coal_fb_20:
  store ptr @.str_4, ptr %r94
  br label %coal_end_22
coal_ok_21:
  %r95 = getelementptr inbounds i8, ptr %r90, i64 24
  %r96 = load i64, ptr %r95
  %r97 = inttoptr i64 %r96 to ptr
  store ptr %r97, ptr %r94
  br label %coal_end_22
coal_end_22:
  %r98 = load ptr, ptr %r94
  store ptr %r98, ptr %r99
  call void @bs_inc_rc(ptr %r98)
  %r100 = load ptr, ptr %r99
  %r101 = call i8 @bs_str_starts_with(ptr %r100, ptr @.str_39)
  %r102 = icmp ne i8 %r101, 0
  store i64 0, ptr %r103
  br i1 %r102, label %if_t_23, label %if_e_24
if_t_23:
  %r104 = load ptr, ptr %r1
  %r105 = load ptr, ptr %r99
  %r106 = load ptr, ptr %r99
  %r107 = getelementptr inbounds i8, ptr %r106, i64 12
  %r108 = load i32, ptr %r107
  %r109 = zext i32 %r108 to i64
  %r110 = call ptr @bs_str_slice(ptr %r105, i64 5, i64 %r109)
  %r111 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r104, ptr %r110)
  store ptr %r111, ptr %r112
  %r113 = load ptr, ptr %r37
  %r114 = load ptr, ptr %r80
  %r115 = call ptr @bs_str_concat(ptr @.str_112, ptr %r114)
  %r116 = call ptr @bs_str_concat(ptr %r115, ptr @.str_34)
  %r117 = load ptr, ptr %r112
  %r118 = call ptr @bs_fn_boundaries_main_bs_hash_dep_core(ptr %r117)
  %r119 = call ptr @bs_str_concat(ptr %r116, ptr %r118)
  call void @bs_inc_rc(ptr %r119)
  %r120 = ptrtoint ptr %r119 to i64
  %r121 = call ptr @bs_list_push(ptr %r113, i64 %r120)
  store ptr %r121, ptr %r37
  %r122 = load ptr, ptr %r112
  call void @bs_dec_rc(ptr %r122)
  store i64 0, ptr %r103
  br label %if_x_25
if_e_24:
  br label %if_x_25
if_x_25:
  %r123 = load i64, ptr %r103
  %r124 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r124)
  br label %f_s_18
f_s_18:
  %r125 = add i64 %r81, 1
  store i64 %r125, ptr %r79
  br label %f_c_16
f_e_19:
  %r126 = load ptr, ptr %r68
  call void @bs_dec_rc(ptr %r126)
  store i64 0, ptr %r65
  br label %if_x_15
if_e_14:
  br label %if_x_15
if_x_15:
  %r127 = load i64, ptr %r65
  %r128 = load ptr, ptr %r1
  %r129 = call ptr @bs_fn_boundaries_main_bs_find_rt_c(ptr %r128)
  store ptr %r129, ptr %r130
  %r131 = load ptr, ptr %r130
  %r132 = call ptr @bs_fs_read(ptr %r131)
  %r133 = getelementptr inbounds i8, ptr %r132, i64 16
  %r134 = load i64, ptr %r133
  %r135 = icmp eq i64 %r134, 0
  br i1 %r135, label %coal_fb_26, label %coal_ok_27
coal_fb_26:
  store ptr @.str_4, ptr %r136
  br label %coal_end_28
coal_ok_27:
  %r137 = getelementptr inbounds i8, ptr %r132, i64 24
  %r138 = load i64, ptr %r137
  %r139 = inttoptr i64 %r138 to ptr
  store ptr %r139, ptr %r136
  br label %coal_end_28
coal_end_28:
  %r140 = load ptr, ptr %r136
  store ptr %r140, ptr %r141
  call void @bs_inc_rc(ptr %r140)
  %r142 = load ptr, ptr %r37
  %r143 = load ptr, ptr %r141
  %r144 = call ptr @bs_sha256(ptr %r143)
  %r145 = call ptr @bs_str_slice(ptr %r144, i64 0, i64 16)
  call void @bs_inc_rc(ptr %r145)
  %r146 = ptrtoint ptr %r145 to i64
  %r147 = call ptr @bs_list_push(ptr %r142, i64 %r146)
  store ptr %r147, ptr %r37
  %r148 = load ptr, ptr %r1
  %r149 = call ptr @bs_fn_boundaries_main_bs_find_rt_bs_dir(ptr %r148)
  store ptr %r149, ptr %r150
  %r151 = load ptr, ptr %r150
  %r152 = call i8 @bs_str_eq(ptr %r151, ptr @.str_4)
  %r153 = icmp ne i8 %r152, 0
  %r154 = xor i1 %r153, true
  store i64 0, ptr %r155
  br i1 %r154, label %if_t_29, label %if_e_30
if_t_29:
  %r156 = call ptr @bs_env_get(ptr @.str_21)
  %r157 = getelementptr inbounds i8, ptr %r156, i64 16
  %r158 = load i64, ptr %r157
  %r159 = icmp eq i64 %r158, 0
  br i1 %r159, label %coal_fb_32, label %coal_ok_33
coal_fb_32:
  store ptr @.str_4, ptr %r160
  br label %coal_end_34
coal_ok_33:
  %r161 = getelementptr inbounds i8, ptr %r156, i64 24
  %r162 = load i64, ptr %r161
  %r163 = inttoptr i64 %r162 to ptr
  store ptr %r163, ptr %r160
  br label %coal_end_34
coal_end_34:
  %r164 = load ptr, ptr %r160
  %r165 = call i8 @bs_str_eq(ptr %r164, ptr @.str_4)
  %r166 = icmp ne i8 %r165, 0
  %r167 = xor i1 %r166, true
  store i1 %r167, ptr %r168
  %r169 = load ptr, ptr %r150
  %r170 = call ptr @bs_fs_list_dir(ptr %r169)
  %r171 = getelementptr inbounds i8, ptr %r170, i64 16
  %r172 = load i64, ptr %r171
  %r173 = icmp eq i64 %r172, 0
  br i1 %r173, label %coal_fb_35, label %coal_ok_36
coal_fb_35:
  %r175 = call ptr @bs_list_alloc(i64 0)
  store ptr %r175, ptr %r174
  br label %coal_end_37
coal_ok_36:
  %r176 = getelementptr inbounds i8, ptr %r170, i64 24
  %r177 = load i64, ptr %r176
  %r178 = inttoptr i64 %r177 to ptr
  store ptr %r178, ptr %r174
  br label %coal_end_37
coal_end_37:
  %r179 = load ptr, ptr %r174
  %r180 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r179)
  store ptr %r180, ptr %r181
  %r182 = load ptr, ptr %r181
  %r183 = getelementptr inbounds i8, ptr %r182, i64 12
  %r184 = load i32, ptr %r183
  %r185 = zext i32 %r184 to i64
  %r186 = getelementptr inbounds i8, ptr %r182, i64 24
  %r187 = load ptr, ptr %r186
  store i64 0, ptr %r188
  br label %f_c_38
f_c_38:
  %r190 = load i64, ptr %r188
  %r191 = icmp slt i64 %r190, %r185
  br i1 %r191, label %f_b_39, label %f_e_41
f_b_39:
  %r192 = getelementptr inbounds i64, ptr %r187, i64 %r190
  %r193 = load i64, ptr %r192
  %r194 = inttoptr i64 %r193 to ptr
  store ptr %r194, ptr %r189
  %r195 = load ptr, ptr %r189
  %r196 = load i1, ptr %r168
  %r197 = call i1 @bs_fn_boundaries_main_bs_rt_bs_matches_os(ptr %r195, i1 %r196)
  store i64 0, ptr %r198
  br i1 %r197, label %if_t_42, label %if_e_43
if_t_42:
  %r199 = load ptr, ptr %r150
  %r200 = load ptr, ptr %r189
  %r201 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r199, ptr %r200)
  %r202 = call ptr @bs_fs_read(ptr %r201)
  %r203 = getelementptr inbounds i8, ptr %r202, i64 16
  %r204 = load i64, ptr %r203
  %r205 = icmp eq i64 %r204, 0
  br i1 %r205, label %coal_fb_45, label %coal_ok_46
coal_fb_45:
  store ptr @.str_4, ptr %r206
  br label %coal_end_47
coal_ok_46:
  %r207 = getelementptr inbounds i8, ptr %r202, i64 24
  %r208 = load i64, ptr %r207
  %r209 = inttoptr i64 %r208 to ptr
  store ptr %r209, ptr %r206
  br label %coal_end_47
coal_end_47:
  %r210 = load ptr, ptr %r206
  store ptr %r210, ptr %r211
  call void @bs_inc_rc(ptr %r210)
  %r212 = load ptr, ptr %r37
  %r213 = load ptr, ptr %r189
  %r214 = call ptr @bs_str_concat(ptr @.str_113, ptr %r213)
  %r215 = call ptr @bs_str_concat(ptr %r214, ptr @.str_34)
  %r216 = load ptr, ptr %r211
  %r217 = call ptr @bs_sha256(ptr %r216)
  %r218 = call ptr @bs_str_slice(ptr %r217, i64 0, i64 16)
  %r219 = call ptr @bs_str_concat(ptr %r215, ptr %r218)
  call void @bs_inc_rc(ptr %r219)
  %r220 = ptrtoint ptr %r219 to i64
  %r221 = call ptr @bs_list_push(ptr %r212, i64 %r220)
  store ptr %r221, ptr %r37
  %r222 = load ptr, ptr %r211
  call void @bs_dec_rc(ptr %r222)
  store i64 0, ptr %r198
  br label %if_x_44
if_e_43:
  br label %if_x_44
if_x_44:
  %r223 = load i64, ptr %r198
  br label %f_s_40
f_s_40:
  %r224 = add i64 %r190, 1
  store i64 %r224, ptr %r188
  br label %f_c_38
f_e_41:
  %r225 = load ptr, ptr %r181
  call void @bs_dec_rc(ptr %r225)
  store i64 0, ptr %r155
  br label %if_x_31
if_e_30:
  br label %if_x_31
if_x_31:
  %r226 = load i64, ptr %r155
  %r227 = load ptr, ptr %r9
  %r228 = getelementptr inbounds i8, ptr %r227, i64 12
  %r229 = load i32, ptr %r228
  %r230 = zext i32 %r229 to i64
  %r231 = getelementptr inbounds i8, ptr %r227, i64 24
  %r232 = load ptr, ptr %r231
  store i64 0, ptr %r233
  br label %f_c_48
f_c_48:
  %r235 = load i64, ptr %r233
  %r236 = icmp slt i64 %r235, %r230
  br i1 %r236, label %f_b_49, label %f_e_51
f_b_49:
  %r237 = getelementptr inbounds i64, ptr %r232, i64 %r235
  %r238 = load i64, ptr %r237
  %r239 = inttoptr i64 %r238 to ptr
  store ptr %r239, ptr %r234
  %r240 = load ptr, ptr %r1
  %r241 = load ptr, ptr %r234
  %r242 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r240, ptr %r241)
  %r243 = call ptr @bs_fs_read(ptr %r242)
  %r244 = getelementptr inbounds i8, ptr %r243, i64 16
  %r245 = load i64, ptr %r244
  %r246 = icmp eq i64 %r245, 0
  br i1 %r246, label %coal_fb_52, label %coal_ok_53
coal_fb_52:
  store ptr @.str_4, ptr %r247
  br label %coal_end_54
coal_ok_53:
  %r248 = getelementptr inbounds i8, ptr %r243, i64 24
  %r249 = load i64, ptr %r248
  %r250 = inttoptr i64 %r249 to ptr
  store ptr %r250, ptr %r247
  br label %coal_end_54
coal_end_54:
  %r251 = load ptr, ptr %r247
  store ptr %r251, ptr %r252
  call void @bs_inc_rc(ptr %r251)
  %r253 = load ptr, ptr %r252
  %r254 = call ptr @bs_sha256(ptr %r253)
  %r255 = call ptr @bs_str_slice(ptr %r254, i64 0, i64 16)
  store ptr %r255, ptr %r256
  %r257 = load ptr, ptr %r37
  %r258 = load ptr, ptr %r234
  %r259 = call ptr @bs_str_concat(ptr %r258, ptr @.str_34)
  %r260 = load ptr, ptr %r256
  %r261 = call ptr @bs_str_concat(ptr %r259, ptr %r260)
  call void @bs_inc_rc(ptr %r261)
  %r262 = ptrtoint ptr %r261 to i64
  %r263 = call ptr @bs_list_push(ptr %r257, i64 %r262)
  store ptr %r263, ptr %r37
  %r264 = load ptr, ptr %r256
  call void @bs_dec_rc(ptr %r264)
  %r265 = load ptr, ptr %r252
  call void @bs_dec_rc(ptr %r265)
  br label %f_s_50
f_s_50:
  %r266 = add i64 %r235, 1
  store i64 %r266, ptr %r233
  br label %f_c_48
f_e_51:
  %r267 = load ptr, ptr %r37
  %r268 = call ptr @bs_list_join(ptr %r267, ptr @.str_105)
  %r269 = call ptr @bs_sha256(ptr %r268)
  %r270 = call ptr @bs_str_slice(ptr %r269, i64 0, i64 24)
  %r271 = load ptr, ptr %r150
  %r272 = icmp ne ptr %r271, %r270
  br i1 %r272, label %arc_d_55, label %arc_s_56
arc_d_55:
  call void @bs_dec_rc(ptr %r271)
  br label %arc_s_56
arc_s_56:
  %r273 = load ptr, ptr %r141
  %r274 = icmp ne ptr %r273, %r270
  br i1 %r274, label %arc_d_57, label %arc_s_58
arc_d_57:
  call void @bs_dec_rc(ptr %r273)
  br label %arc_s_58
arc_s_58:
  %r275 = load ptr, ptr %r130
  %r276 = icmp ne ptr %r275, %r270
  br i1 %r276, label %arc_d_59, label %arc_s_60
arc_d_59:
  call void @bs_dec_rc(ptr %r275)
  br label %arc_s_60
arc_s_60:
  %r277 = load ptr, ptr %r49
  %r278 = icmp ne ptr %r277, %r270
  br i1 %r278, label %arc_d_61, label %arc_s_62
arc_d_61:
  call void @bs_dec_rc(ptr %r277)
  br label %arc_s_62
arc_s_62:
  %r279 = load ptr, ptr %r37
  %r280 = icmp ne ptr %r279, %r270
  br i1 %r280, label %arc_d_63, label %arc_s_64
arc_d_63:
  call void @bs_dec_rc(ptr %r279)
  br label %arc_s_64
arc_s_64:
  %r281 = load ptr, ptr %r9
  %r282 = icmp ne ptr %r281, %r270
  br i1 %r282, label %arc_d_65, label %arc_s_66
arc_d_65:
  call void @bs_dec_rc(ptr %r281)
  br label %arc_s_66
arc_s_66:
  ret ptr %r270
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
  %r47 = alloca i64
  %r59 = alloca ptr
  %r67 = alloca i64
  %r69 = alloca i64
  %r74 = alloca ptr
  %r76 = alloca i64
  %r95 = alloca ptr
  %r98 = alloca ptr
  %r110 = alloca i64
  %r111 = alloca i1
  %r118 = alloca i64
  %r122 = alloca i64
  %r133 = alloca ptr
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
  %r28 = call ptr @bs_str_concat(ptr @.str_114, ptr %r27)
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
  %r34 = call ptr @bs_str_concat(ptr @.str_115, ptr %r33)
  %r35 = call ptr @bs_str_concat(ptr %r34, ptr @.str_116)
  %r36 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r32, ptr %r35)
  store ptr %r36, ptr %r37
  store ptr @.str_4, ptr %r38
  %r40 = load ptr, ptr %r7
  %r41 = call i8 @bs_str_eq(ptr %r40, ptr @.str_4)
  %r42 = icmp ne i8 %r41, 0
  store i1 %r42, ptr %r39
  br i1 %r42, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r43 = load ptr, ptr %r2
  %r44 = call i8 @bs_fs_exists(ptr %r43)
  %r45 = icmp ne i8 %r44, 0
  store i1 %r45, ptr %r39
  br label %sc_end_8
sc_end_8:
  %r46 = load i1, ptr %r39
  store i64 0, ptr %r47
  br i1 %r46, label %if_t_9, label %if_e_10
if_t_9:
  %r48 = load ptr, ptr %r1
  %r49 = load ptr, ptr %r22
  %r50 = load ptr, ptr %r2
  %r51 = load i1, ptr %r4
  %r52 = load i1, ptr %r5
  %r53 = call ptr @bs_fn_boundaries_main_bs_compute_build_fp(ptr %r48, ptr %r49, ptr %r50, i1 %r51, i1 %r52)
  store ptr %r53, ptr %r38
  %r54 = load ptr, ptr %r37
  %r55 = call ptr @bs_fs_read(ptr %r54)
  %r56 = getelementptr inbounds i8, ptr %r55, i64 16
  %r57 = load i64, ptr %r56
  %r58 = icmp eq i64 %r57, 0
  br i1 %r58, label %coal_fb_12, label %coal_ok_13
coal_fb_12:
  store ptr @.str_4, ptr %r59
  br label %coal_end_14
coal_ok_13:
  %r60 = getelementptr inbounds i8, ptr %r55, i64 24
  %r61 = load i64, ptr %r60
  %r62 = inttoptr i64 %r61 to ptr
  store ptr %r62, ptr %r59
  br label %coal_end_14
coal_end_14:
  %r63 = load ptr, ptr %r59
  %r64 = load ptr, ptr %r38
  %r65 = call i8 @bs_str_eq(ptr %r63, ptr %r64)
  %r66 = icmp ne i8 %r65, 0
  store i64 0, ptr %r67
  br i1 %r66, label %if_t_15, label %if_e_16
if_t_15:
  %r68 = load i1, ptr %r4
  store i64 0, ptr %r69
  br i1 %r68, label %if_t_18, label %if_e_19
if_t_18:
  %r70 = ptrtoint ptr @.str_117 to i64
  store i64 %r70, ptr %r69
  br label %if_x_20
if_e_19:
  %r71 = ptrtoint ptr @.str_118 to i64
  store i64 %r71, ptr %r69
  br label %if_x_20
if_x_20:
  %r72 = load i64, ptr %r69
  %r73 = inttoptr i64 %r72 to ptr
  store ptr %r73, ptr %r74
  call void @bs_inc_rc(ptr %r73)
  %r75 = load i1, ptr %r6
  store i64 0, ptr %r76
  br i1 %r75, label %if_t_21, label %if_e_22
if_t_21:
  %r77 = load ptr, ptr %r2
  %r78 = call ptr @bs_str_concat(ptr @.str_119, ptr %r77)
  %r79 = call ptr @bs_str_concat(ptr %r78, ptr @.str_120)
  call void @bs_cli_print(ptr %r79)
  store i64 0, ptr %r76
  br label %if_x_23
if_e_22:
  %r80 = load ptr, ptr %r2
  %r81 = call ptr @bs_str_concat(ptr @.str_121, ptr %r80)
  %r82 = call ptr @bs_str_concat(ptr %r81, ptr @.str_122)
  %r83 = load ptr, ptr %r74
  %r84 = call ptr @bs_str_concat(ptr %r82, ptr %r83)
  %r85 = call ptr @bs_str_concat(ptr %r84, ptr @.str_123)
  call void @bs_cli_print(ptr %r85)
  store i64 0, ptr %r76
  br label %if_x_23
if_x_23:
  %r86 = load i64, ptr %r76
  %r87 = load ptr, ptr %r74
  call void @bs_dec_rc(ptr %r87)
  %r88 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r88)
  %r89 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r89)
  %r90 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r90)
  ret i64 0
if_e_16:
  br label %if_x_17
if_x_17:
  %r91 = load i64, ptr %r67
  store i64 %r91, ptr %r47
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r92 = load i64, ptr %r47
  %r93 = load ptr, ptr %r22
  %r94 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r93)
  store ptr %r94, ptr %r95
  %r96 = load ptr, ptr %r1
  %r97 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r96)
  store ptr %r97, ptr %r98
  %r99 = load ptr, ptr %r1
  %r100 = load ptr, ptr %r95
  %r101 = load ptr, ptr %r98
  %r102 = load ptr, ptr %r2
  %r103 = load ptr, ptr %r3
  %r104 = load i1, ptr %r4
  %r105 = load i1, ptr %r5
  %r106 = load i1, ptr %r6
  %r107 = load ptr, ptr %r7
  %r108 = load ptr, ptr %r8
  %r109 = call i64 @bs_fn_boundaries_main_bs_build_project_with_mods(ptr %r99, ptr %r100, ptr %r101, ptr %r102, ptr %r103, i1 %r104, i1 %r105, i1 %r106, ptr %r107, ptr %r108)
  store i64 %r109, ptr %r110
  %r112 = load i64, ptr %r110
  %r113 = icmp eq i64 %r112, 0
  store i1 %r113, ptr %r111
  br i1 %r113, label %sc_rhs_24, label %sc_end_25
sc_rhs_24:
  %r114 = load ptr, ptr %r7
  %r115 = call i8 @bs_str_eq(ptr %r114, ptr @.str_4)
  %r116 = icmp ne i8 %r115, 0
  store i1 %r116, ptr %r111
  br label %sc_end_25
sc_end_25:
  %r117 = load i1, ptr %r111
  store i64 0, ptr %r118
  br i1 %r117, label %if_t_26, label %if_e_27
if_t_26:
  %r119 = load ptr, ptr %r38
  %r120 = call i8 @bs_str_eq(ptr %r119, ptr @.str_4)
  %r121 = icmp ne i8 %r120, 0
  store i64 0, ptr %r122
  br i1 %r121, label %if_t_29, label %if_e_30
if_t_29:
  %r123 = load ptr, ptr %r1
  %r124 = load ptr, ptr %r22
  %r125 = load ptr, ptr %r2
  %r126 = load i1, ptr %r4
  %r127 = load i1, ptr %r5
  %r128 = call ptr @bs_fn_boundaries_main_bs_compute_build_fp(ptr %r123, ptr %r124, ptr %r125, i1 %r126, i1 %r127)
  store ptr %r128, ptr %r38
  store i64 0, ptr %r122
  br label %if_x_31
if_e_30:
  br label %if_x_31
if_x_31:
  %r129 = load i64, ptr %r122
  %r130 = load ptr, ptr %r37
  %r131 = load ptr, ptr %r38
  %r132 = call ptr @bs_fs_write(ptr %r130, ptr %r131)
  store ptr %r132, ptr %r133
  %r134 = load ptr, ptr %r133
  call void @bs_dec_rc(ptr %r134)
  store i64 0, ptr %r118
  br label %if_x_28
if_e_27:
  br label %if_x_28
if_x_28:
  %r135 = load i64, ptr %r118
  %r136 = load i64, ptr %r110
  %r137 = load ptr, ptr %r98
  call void @bs_dec_rc(ptr %r137)
  %r138 = load ptr, ptr %r95
  call void @bs_dec_rc(ptr %r138)
  %r139 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r139)
  %r140 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r140)
  %r141 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r141)
  ret i64 %r136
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
  %r80 = call ptr @bs_str_concat(ptr @.str_124, ptr %r79)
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
  %r88 = call ptr @bs_str_concat(ptr @.str_115, ptr %r87)
  %r89 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r86, ptr %r88)
  store ptr %r89, ptr %r90
  %r91 = load ptr, ptr %r1
  %r92 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r91, ptr @.str_125)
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
  %r110 = ptrtoint ptr @.str_117 to i64
  store i64 %r110, ptr %r109
  br label %if_x_19
if_e_18:
  %r111 = ptrtoint ptr @.str_118 to i64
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
  %r134 = call ptr @bs_str_concat(ptr @.str_126, ptr %r133)
  %r135 = call ptr @bs_str_concat(ptr %r134, ptr @.str_123)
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
  %r152 = ptrtoint ptr @.str_110 to i64
  store i64 %r152, ptr %r151
  br label %if_x_28
if_e_27:
  %r153 = ptrtoint ptr @.str_111 to i64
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
  %r161 = ptrtoint ptr @.str_127 to i64
  store i64 %r161, ptr %r160
  br label %if_x_31
if_e_30:
  %r162 = ptrtoint ptr @.str_128 to i64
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
  %r204 = call ptr @bs_str_concat(ptr %r203, ptr @.str_129)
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
  %r228 = call ptr @bs_str_concat(ptr %r227, ptr @.str_130)
  %r229 = load ptr, ptr %r178
  %r230 = call ptr @bs_str_concat(ptr %r228, ptr %r229)
  %r231 = call ptr @bs_str_concat(ptr %r230, ptr @.str_131)
  store ptr %r231, ptr %r232
  %r233 = call ptr @bs_list_alloc(i64 1)
  %r234 = getelementptr inbounds i8, ptr %r233, i64 24
  %r235 = load ptr, ptr %r234
  call void @bs_inc_rc(ptr @.str_132)
  %r236 = ptrtoint ptr @.str_132 to i64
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
  %r248 = ptrtoint ptr @.str_133 to i64
  store i64 %r248, ptr %r247
  br label %if_x_51
if_e_50:
  %r249 = load ptr, ptr %r2
  %r250 = getelementptr inbounds i8, ptr %r249, i64 56
  %r251 = load i1, ptr %r250
  store i64 0, ptr %r252
  br i1 %r251, label %if_t_52, label %if_e_53
if_t_52:
  %r253 = ptrtoint ptr @.str_134 to i64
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
  %r307 = call ptr @bs_str_concat(ptr %r306, ptr @.str_135)
  %r308 = load ptr, ptr %r305
  %r309 = call ptr @bs_str_concat(ptr %r307, ptr %r308)
  %r310 = call ptr @bs_str_concat(ptr %r309, ptr @.str_131)
  store ptr %r310, ptr %r311
  %r312 = load ptr, ptr %r311
  %r313 = call i8 @bs_fs_exists(ptr %r312)
  %r314 = icmp ne i8 %r313, 0
  %r316 = xor i1 %r314, true
  store i64 0, ptr %r317
  br i1 %r316, label %if_t_58, label %if_e_59
if_t_58:
  %r318 = load ptr, ptr %r90
  %r319 = call ptr @bs_str_concat(ptr %r318, ptr @.str_136)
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
  call void @bs_inc_rc(ptr @.str_137)
  %r329 = ptrtoint ptr @.str_137 to i64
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
  %r456 = call ptr @bs_str_concat(ptr %r455, ptr @.str_138)
  %r457 = load ptr, ptr %r447
  %r458 = call ptr @bs_str_concat(ptr %r456, ptr %r457)
  %r459 = call ptr @bs_str_concat(ptr %r458, ptr @.str_57)
  %r460 = load ptr, ptr %r454
  %r461 = call ptr @bs_str_concat(ptr %r459, ptr %r460)
  %r462 = call ptr @bs_str_concat(ptr %r461, ptr @.str_131)
  store ptr %r462, ptr %r463
  %r464 = load ptr, ptr %r463
  %r465 = call i8 @bs_fs_exists(ptr %r464)
  %r466 = icmp ne i8 %r465, 0
  %r468 = xor i1 %r466, true
  store i64 0, ptr %r469
  br i1 %r468, label %if_t_86, label %if_e_87
if_t_86:
  %r470 = load ptr, ptr %r412
  %r471 = call ptr @bs_str_concat(ptr @.str_139, ptr %r470)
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
  %r485 = call ptr @bs_str_concat(ptr %r484, ptr @.str_138)
  %r486 = load ptr, ptr %r447
  %r487 = call ptr @bs_str_concat(ptr %r485, ptr %r486)
  %r488 = call ptr @bs_str_concat(ptr %r487, ptr @.str_140)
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
  call void @bs_inc_rc(ptr @.str_137)
  %r498 = ptrtoint ptr @.str_137 to i64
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
  %r588 = call ptr @bs_str_concat(ptr %r587, ptr @.str_131)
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
  %r605 = call ptr @bs_str_concat(ptr %r604, ptr @.str_140)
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
  call void @bs_inc_rc(ptr @.str_137)
  %r615 = ptrtoint ptr @.str_137 to i64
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
  %r678 = call ptr @bs_str_concat(ptr @.str_141, ptr %r677)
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
  %r707 = call ptr @bs_list_join(ptr %r706, ptr @.str_105)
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
  %r723 = call ptr @bs_str_concat(ptr %r722, ptr @.str_142)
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
  %r755 = call ptr @bs_str_concat(ptr @.str_119, ptr %r754)
  %r756 = call ptr @bs_str_concat(ptr %r755, ptr @.str_143)
  %r757 = load i64, ptr %r541
  %r758 = call ptr @bs_int_to_str(i64 %r757)
  %r759 = call ptr @bs_str_concat(ptr %r756, ptr %r758)
  %r760 = call ptr @bs_str_concat(ptr %r759, ptr @.str_144)
  call void @bs_cli_print(ptr %r760)
  store i64 0, ptr %r753
  br label %if_x_134
if_e_133:
  %r761 = load ptr, ptr %r4
  %r762 = call ptr @bs_str_concat(ptr @.str_121, ptr %r761)
  %r763 = call ptr @bs_str_concat(ptr %r762, ptr @.str_145)
  %r764 = load i64, ptr %r541
  %r765 = call ptr @bs_int_to_str(i64 %r764)
  %r766 = call ptr @bs_str_concat(ptr %r763, ptr %r765)
  %r767 = call ptr @bs_str_concat(ptr %r766, ptr @.str_146)
  %r768 = load ptr, ptr %r114
  %r769 = call ptr @bs_str_concat(ptr %r767, ptr %r768)
  %r770 = call ptr @bs_str_concat(ptr %r769, ptr @.str_123)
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
  call void @bs_inc_rc(ptr @.str_147)
  %r822 = ptrtoint ptr @.str_147 to i64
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
  %r828 = call i8 @bs_fs_exists(ptr @.str_148)
  %r829 = icmp ne i8 %r828, 0
  store i1 %r829, ptr %r824
  br label %sc_end_144
sc_end_144:
  %r830 = load i1, ptr %r824
  store i64 0, ptr %r831
  br i1 %r830, label %if_t_145, label %if_e_146
if_t_145:
  %r832 = load ptr, ptr %r814
  call void @bs_inc_rc(ptr @.str_147)
  %r833 = ptrtoint ptr @.str_147 to i64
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
  call void @bs_inc_rc(ptr @.str_149)
  %r840 = ptrtoint ptr @.str_149 to i64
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
  call void @bs_inc_rc(ptr @.str_150)
  %r879 = ptrtoint ptr @.str_150 to i64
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
  call void @bs_inc_rc(ptr @.str_151)
  %r887 = ptrtoint ptr @.str_151 to i64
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
  call void @bs_inc_rc(ptr @.str_152)
  %r891 = ptrtoint ptr @.str_152 to i64
  %r892 = call ptr @bs_list_push(ptr %r890, i64 %r891)
  store ptr %r892, ptr %r814
  %r893 = load ptr, ptr %r814
  call void @bs_inc_rc(ptr @.str_153)
  %r894 = ptrtoint ptr @.str_153 to i64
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
  call void @bs_inc_rc(ptr @.str_154)
  %r918 = ptrtoint ptr @.str_154 to i64
  %r919 = getelementptr inbounds i64, ptr %r917, i64 0
  store i64 %r918, ptr %r919
  call void @bs_inc_rc(ptr @.str_155)
  %r920 = ptrtoint ptr @.str_155 to i64
  %r921 = getelementptr inbounds i64, ptr %r917, i64 1
  store i64 %r920, ptr %r921
  call void @bs_inc_rc(ptr @.str_156)
  %r922 = ptrtoint ptr @.str_156 to i64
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
  %r967 = call i8 @bs_str_eq(ptr %r966, ptr @.str_157)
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
  %r975 = call i8 @bs_str_eq(ptr %r974, ptr @.str_158)
  %r976 = icmp ne i8 %r975, 0
  store i64 0, ptr %r977
  br i1 %r976, label %if_t_186, label %if_e_187
if_t_186:
  %r978 = ptrtoint ptr @.str_159 to i64
  store i64 %r978, ptr %r977
  br label %if_x_188
if_e_187:
  %r979 = load ptr, ptr %r954
  %r980 = getelementptr inbounds i8, ptr %r979, i64 56
  %r981 = load ptr, ptr %r980
  %r982 = call i8 @bs_str_eq(ptr %r981, ptr @.str_160)
  %r983 = icmp ne i8 %r982, 0
  store i64 0, ptr %r984
  br i1 %r983, label %if_t_189, label %if_e_190
if_t_189:
  %r985 = ptrtoint ptr @.str_161 to i64
  store i64 %r985, ptr %r984
  br label %if_x_191
if_e_190:
  %r986 = load ptr, ptr %r954
  %r987 = getelementptr inbounds i8, ptr %r986, i64 56
  %r988 = load ptr, ptr %r987
  %r989 = call i8 @bs_str_eq(ptr %r988, ptr @.str_162)
  %r990 = icmp ne i8 %r989, 0
  store i64 0, ptr %r991
  br i1 %r990, label %if_t_192, label %if_e_193
if_t_192:
  %r992 = ptrtoint ptr @.str_162 to i64
  store i64 %r992, ptr %r991
  br label %if_x_194
if_e_193:
  %r993 = ptrtoint ptr @.str_163 to i64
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
  %r1023 = call i8 @bs_str_eq(ptr %r1022, ptr @.str_158)
  %r1024 = icmp ne i8 %r1023, 0
  store i64 0, ptr %r1025
  br i1 %r1024, label %if_t_199, label %if_e_200
if_t_199:
  %r1026 = ptrtoint ptr @.str_159 to i64
  store i64 %r1026, ptr %r1025
  br label %if_x_201
if_e_200:
  %r1027 = load ptr, ptr %r1014
  %r1028 = getelementptr inbounds i8, ptr %r1027, i64 24
  %r1029 = load ptr, ptr %r1028
  %r1030 = call i8 @bs_str_eq(ptr %r1029, ptr @.str_160)
  %r1031 = icmp ne i8 %r1030, 0
  store i64 0, ptr %r1032
  br i1 %r1031, label %if_t_202, label %if_e_203
if_t_202:
  %r1033 = ptrtoint ptr @.str_161 to i64
  store i64 %r1033, ptr %r1032
  br label %if_x_204
if_e_203:
  %r1034 = load ptr, ptr %r1014
  %r1035 = getelementptr inbounds i8, ptr %r1034, i64 24
  %r1036 = load ptr, ptr %r1035
  %r1037 = call i8 @bs_str_eq(ptr %r1036, ptr @.str_162)
  %r1038 = icmp ne i8 %r1037, 0
  store i64 0, ptr %r1039
  br i1 %r1038, label %if_t_205, label %if_e_206
if_t_205:
  %r1040 = ptrtoint ptr @.str_162 to i64
  store i64 %r1040, ptr %r1039
  br label %if_x_207
if_e_206:
  %r1041 = ptrtoint ptr @.str_163 to i64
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
  %r1053 = call ptr @bs_str_concat(ptr %r1052, ptr @.str_164)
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
  %r1063 = call ptr @bs_list_join(ptr %r1062, ptr @.str_165)
  store ptr %r1063, ptr %r1064
  %r1065 = load ptr, ptr %r926
  %r1066 = load ptr, ptr %r1002
  %r1067 = call ptr @bs_str_concat(ptr %r1066, ptr @.str_166)
  %r1068 = load ptr, ptr %r944
  %r1069 = call ptr @bs_str_concat(ptr %r1067, ptr %r1068)
  %r1070 = call ptr @bs_str_concat(ptr %r1069, ptr @.str_57)
  %r1071 = load ptr, ptr %r954
  %r1072 = getelementptr inbounds i8, ptr %r1071, i64 32
  %r1073 = load ptr, ptr %r1072
  %r1074 = call ptr @bs_str_concat(ptr %r1070, ptr %r1073)
  %r1075 = call ptr @bs_str_concat(ptr %r1074, ptr @.str_103)
  %r1076 = load ptr, ptr %r1064
  %r1077 = call ptr @bs_str_concat(ptr %r1075, ptr %r1076)
  %r1078 = call ptr @bs_str_concat(ptr %r1077, ptr @.str_167)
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
  %r1089 = call ptr @bs_str_replace(ptr %r1088, ptr @.str_168, ptr @.str_169)
  %r1090 = call ptr @bs_str_replace(ptr %r1089, ptr @.str_170, ptr @.str_169)
  %r1091 = call ptr @bs_str_replace(ptr %r1090, ptr @.str_171, ptr @.str_169)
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
  %r1110 = call ptr @bs_str_concat(ptr @.str_119, ptr %r1109)
  %r1111 = call ptr @bs_str_concat(ptr %r1110, ptr @.str_172)
  %r1112 = load i64, ptr %r540
  %r1113 = call ptr @bs_int_to_str(i64 %r1112)
  %r1114 = call ptr @bs_str_concat(ptr %r1111, ptr %r1113)
  %r1115 = call ptr @bs_str_concat(ptr %r1114, ptr @.str_173)
  %r1116 = load i64, ptr %r541
  %r1117 = call ptr @bs_int_to_str(i64 %r1116)
  %r1118 = call ptr @bs_str_concat(ptr %r1115, ptr %r1117)
  %r1119 = call ptr @bs_str_concat(ptr %r1118, ptr @.str_144)
  call void @bs_cli_print(ptr %r1119)
  store i64 0, ptr %r1108
  br label %if_x_213
if_e_212:
  %r1120 = load ptr, ptr %r4
  %r1121 = call ptr @bs_str_concat(ptr @.str_121, ptr %r1120)
  %r1122 = call ptr @bs_str_concat(ptr %r1121, ptr @.str_174)
  %r1123 = load i64, ptr %r540
  %r1124 = call ptr @bs_int_to_str(i64 %r1123)
  %r1125 = call ptr @bs_str_concat(ptr %r1122, ptr %r1124)
  %r1126 = call ptr @bs_str_concat(ptr %r1125, ptr @.str_175)
  %r1127 = load i64, ptr %r541
  %r1128 = call ptr @bs_int_to_str(i64 %r1127)
  %r1129 = call ptr @bs_str_concat(ptr %r1126, ptr %r1128)
  %r1130 = call ptr @bs_str_concat(ptr %r1129, ptr @.str_146)
  %r1131 = load ptr, ptr %r114
  %r1132 = call ptr @bs_str_concat(ptr %r1130, ptr %r1131)
  %r1133 = call ptr @bs_str_concat(ptr %r1132, ptr @.str_123)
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
  %r1174 = call ptr @bs_str_concat(ptr @.str_176, ptr %r1173)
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
  %r4 = call ptr @bs_str_concat(ptr %r3, ptr @.str_103)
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

define internal ptr @bs_fn_boundaries_main_bs_compute_check_fp(ptr %arg_root, ptr %arg_raw_toml) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r6 = alloca ptr
  %r15 = alloca ptr
  %r22 = alloca ptr
  %r27 = alloca ptr
  %r32 = alloca i64
  %r46 = alloca i64
  %r47 = alloca ptr
  %r60 = alloca ptr
  %r65 = alloca ptr
  store ptr %arg_root, ptr %r1
  store ptr %arg_raw_toml, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r3, ptr @.str_4)
  %r5 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r4)
  store ptr %r5, ptr %r6
  %r7 = call ptr @bs_list_alloc(i64 1)
  %r8 = getelementptr inbounds i8, ptr %r7, i64 24
  %r9 = load ptr, ptr %r8
  %r10 = load ptr, ptr %r2
  %r11 = call ptr @bs_sha256(ptr %r10)
  %r12 = call ptr @bs_str_slice(ptr %r11, i64 0, i64 16)
  call void @bs_inc_rc(ptr %r12)
  %r13 = ptrtoint ptr %r12 to i64
  %r14 = getelementptr inbounds i64, ptr %r9, i64 0
  store i64 %r13, ptr %r14
  store ptr %r7, ptr %r15
  %r16 = load ptr, ptr %r1
  %r17 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r16, ptr @.str_91)
  %r18 = call ptr @bs_fs_read(ptr %r17)
  %r19 = getelementptr inbounds i8, ptr %r18, i64 16
  %r20 = load i64, ptr %r19
  %r21 = icmp eq i64 %r20, 0
  br i1 %r21, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r22
  br label %coal_end_3
coal_ok_2:
  %r23 = getelementptr inbounds i8, ptr %r18, i64 24
  %r24 = load i64, ptr %r23
  %r25 = inttoptr i64 %r24 to ptr
  store ptr %r25, ptr %r22
  br label %coal_end_3
coal_end_3:
  %r26 = load ptr, ptr %r22
  store ptr %r26, ptr %r27
  call void @bs_inc_rc(ptr %r26)
  %r28 = load ptr, ptr %r27
  %r29 = call i8 @bs_str_eq(ptr %r28, ptr @.str_4)
  %r30 = icmp ne i8 %r29, 0
  %r31 = xor i1 %r30, true
  store i64 0, ptr %r32
  br i1 %r31, label %if_t_4, label %if_e_5
if_t_4:
  %r33 = load ptr, ptr %r15
  %r34 = load ptr, ptr %r27
  %r35 = call ptr @bs_sha256(ptr %r34)
  %r36 = call ptr @bs_str_slice(ptr %r35, i64 0, i64 16)
  call void @bs_inc_rc(ptr %r36)
  %r37 = ptrtoint ptr %r36 to i64
  %r38 = call ptr @bs_list_push(ptr %r33, i64 %r37)
  store ptr %r38, ptr %r15
  store i64 0, ptr %r32
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r39 = load i64, ptr %r32
  %r40 = load ptr, ptr %r6
  %r41 = getelementptr inbounds i8, ptr %r40, i64 12
  %r42 = load i32, ptr %r41
  %r43 = zext i32 %r42 to i64
  %r44 = getelementptr inbounds i8, ptr %r40, i64 24
  %r45 = load ptr, ptr %r44
  store i64 0, ptr %r46
  br label %f_c_7
f_c_7:
  %r48 = load i64, ptr %r46
  %r49 = icmp slt i64 %r48, %r43
  br i1 %r49, label %f_b_8, label %f_e_10
f_b_8:
  %r50 = getelementptr inbounds i64, ptr %r45, i64 %r48
  %r51 = load i64, ptr %r50
  %r52 = inttoptr i64 %r51 to ptr
  store ptr %r52, ptr %r47
  %r53 = load ptr, ptr %r1
  %r54 = load ptr, ptr %r47
  %r55 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r53, ptr %r54)
  %r56 = call ptr @bs_fs_read(ptr %r55)
  %r57 = getelementptr inbounds i8, ptr %r56, i64 16
  %r58 = load i64, ptr %r57
  %r59 = icmp eq i64 %r58, 0
  br i1 %r59, label %coal_fb_11, label %coal_ok_12
coal_fb_11:
  store ptr @.str_4, ptr %r60
  br label %coal_end_13
coal_ok_12:
  %r61 = getelementptr inbounds i8, ptr %r56, i64 24
  %r62 = load i64, ptr %r61
  %r63 = inttoptr i64 %r62 to ptr
  store ptr %r63, ptr %r60
  br label %coal_end_13
coal_end_13:
  %r64 = load ptr, ptr %r60
  store ptr %r64, ptr %r65
  call void @bs_inc_rc(ptr %r64)
  %r66 = load ptr, ptr %r15
  %r67 = load ptr, ptr %r47
  %r68 = call ptr @bs_str_concat(ptr %r67, ptr @.str_34)
  %r69 = load ptr, ptr %r65
  %r70 = call ptr @bs_sha256(ptr %r69)
  %r71 = call ptr @bs_str_slice(ptr %r70, i64 0, i64 16)
  %r72 = call ptr @bs_str_concat(ptr %r68, ptr %r71)
  call void @bs_inc_rc(ptr %r72)
  %r73 = ptrtoint ptr %r72 to i64
  %r74 = call ptr @bs_list_push(ptr %r66, i64 %r73)
  store ptr %r74, ptr %r15
  %r75 = load ptr, ptr %r65
  call void @bs_dec_rc(ptr %r75)
  br label %f_s_9
f_s_9:
  %r76 = add i64 %r48, 1
  store i64 %r76, ptr %r46
  br label %f_c_7
f_e_10:
  %r77 = load ptr, ptr %r15
  %r78 = call ptr @bs_list_join(ptr %r77, ptr @.str_105)
  %r79 = call ptr @bs_sha256(ptr %r78)
  %r80 = call ptr @bs_str_slice(ptr %r79, i64 0, i64 24)
  %r81 = load ptr, ptr %r27
  %r82 = icmp ne ptr %r81, %r80
  br i1 %r82, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r81)
  br label %arc_s_15
arc_s_15:
  %r83 = load ptr, ptr %r15
  %r84 = icmp ne ptr %r83, %r80
  br i1 %r84, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r83)
  br label %arc_s_17
arc_s_17:
  %r85 = load ptr, ptr %r6
  %r86 = icmp ne ptr %r85, %r80
  br i1 %r86, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r85)
  br label %arc_s_19
arc_s_19:
  ret ptr %r80
}

define internal ptr @bs_fn_boundaries_main_bs_load_kv_cache(ptr %arg_path) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r9 = alloca ptr
  %r14 = alloca ptr
  %r18 = alloca i64
  %r33 = alloca i64
  %r34 = alloca ptr
  %r42 = alloca ptr
  %r45 = alloca i64
  %r48 = alloca i64
  store ptr %arg_path, ptr %r1
  %r2 = call ptr @bs_map_new()
  store ptr %r2, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = call ptr @bs_fs_read(ptr %r4)
  %r6 = getelementptr inbounds i8, ptr %r5, i64 16
  %r7 = load i64, ptr %r6
  %r8 = icmp eq i64 %r7, 0
  br i1 %r8, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r9
  br label %coal_end_3
coal_ok_2:
  %r10 = getelementptr inbounds i8, ptr %r5, i64 24
  %r11 = load i64, ptr %r10
  %r12 = inttoptr i64 %r11 to ptr
  store ptr %r12, ptr %r9
  br label %coal_end_3
coal_end_3:
  %r13 = load ptr, ptr %r9
  store ptr %r13, ptr %r14
  call void @bs_inc_rc(ptr %r13)
  %r15 = load ptr, ptr %r14
  %r16 = call i8 @bs_str_eq(ptr %r15, ptr @.str_4)
  %r17 = icmp ne i8 %r16, 0
  store i64 0, ptr %r18
  br i1 %r17, label %if_t_4, label %if_e_5
if_t_4:
  %r19 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r19)
  %r20 = load ptr, ptr %r14
  %r21 = icmp ne ptr %r20, %r19
  br i1 %r21, label %arc_d_7, label %arc_s_8
arc_d_7:
  call void @bs_dec_rc(ptr %r20)
  br label %arc_s_8
arc_s_8:
  %r22 = load ptr, ptr %r3
  %r23 = icmp ne ptr %r22, %r19
  br i1 %r23, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r22)
  br label %arc_s_10
arc_s_10:
  ret ptr %r19
if_e_5:
  br label %if_x_6
if_x_6:
  %r24 = load i64, ptr %r18
  %r25 = inttoptr i64 %r24 to ptr
  %r26 = load ptr, ptr %r14
  %r27 = call ptr @bs_str_lines(ptr %r26)
  %r28 = getelementptr inbounds i8, ptr %r27, i64 12
  %r29 = load i32, ptr %r28
  %r30 = zext i32 %r29 to i64
  %r31 = getelementptr inbounds i8, ptr %r27, i64 24
  %r32 = load ptr, ptr %r31
  store i64 0, ptr %r33
  br label %f_c_11
f_c_11:
  %r35 = load i64, ptr %r33
  %r36 = icmp slt i64 %r35, %r30
  br i1 %r36, label %f_b_12, label %f_e_14
f_b_12:
  %r37 = getelementptr inbounds i64, ptr %r32, i64 %r35
  %r38 = load i64, ptr %r37
  %r39 = inttoptr i64 %r38 to ptr
  store ptr %r39, ptr %r34
  %r40 = load ptr, ptr %r34
  %r41 = call ptr @bs_str_trim(ptr %r40)
  store ptr %r41, ptr %r42
  %r43 = load ptr, ptr %r42
  %r44 = call i64 @bs_str_index_of(ptr %r43, ptr @.str_37)
  store i64 %r44, ptr %r45
  %r46 = load i64, ptr %r45
  %r47 = icmp sgt i64 %r46, 0
  store i64 0, ptr %r48
  br i1 %r47, label %if_t_15, label %if_e_16
if_t_15:
  %r49 = load ptr, ptr %r3
  %r50 = load ptr, ptr %r42
  %r51 = load i64, ptr %r45
  %r52 = call ptr @bs_str_slice(ptr %r50, i64 0, i64 %r51)
  %r53 = load ptr, ptr %r42
  %r54 = load i64, ptr %r45
  %r55 = add i64 %r54, 1
  %r56 = load ptr, ptr %r42
  %r57 = getelementptr inbounds i8, ptr %r56, i64 12
  %r58 = load i32, ptr %r57
  %r59 = zext i32 %r58 to i64
  %r60 = call ptr @bs_str_slice(ptr %r53, i64 %r55, i64 %r59)
  call void @bs_inc_rc(ptr %r60)
  %r61 = ptrtoint ptr %r60 to i64
  %r62 = call ptr @bs_map_set_mut(ptr %r49, ptr %r52, i64 %r61)
  store ptr %r62, ptr %r3
  store i64 0, ptr %r48
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r63 = load i64, ptr %r48
  %r64 = load ptr, ptr %r42
  call void @bs_dec_rc(ptr %r64)
  br label %f_s_13
f_s_13:
  %r65 = add i64 %r35, 1
  store i64 %r65, ptr %r33
  br label %f_c_11
f_e_14:
  %r66 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r66)
  %r67 = load ptr, ptr %r14
  %r68 = icmp ne ptr %r67, %r66
  br i1 %r68, label %arc_d_18, label %arc_s_19
arc_d_18:
  call void @bs_dec_rc(ptr %r67)
  br label %arc_s_19
arc_s_19:
  %r69 = load ptr, ptr %r3
  %r70 = icmp ne ptr %r69, %r66
  br i1 %r70, label %arc_d_20, label %arc_s_21
arc_d_20:
  call void @bs_dec_rc(ptr %r69)
  br label %arc_s_21
arc_s_21:
  ret ptr %r66
}

define internal i64 @bs_fn_boundaries_main_bs_save_test_hashes(ptr %arg_root, ptr %arg_files) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca ptr
  %r11 = alloca ptr
  %r16 = alloca ptr
  %r23 = alloca ptr
  %r28 = alloca ptr
  %r46 = alloca i64
  %r47 = alloca ptr
  %r60 = alloca ptr
  %r65 = alloca ptr
  %r69 = alloca ptr
  %r83 = alloca ptr
  %r90 = alloca ptr
  store ptr %arg_root, ptr %r1
  store ptr %arg_files, ptr %r2
  %r3 = call ptr @bs_list_alloc(i64 0)
  store ptr %r3, ptr %r4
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
  %r17 = load ptr, ptr %r1
  %r18 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r17, ptr @.str_91)
  %r19 = call ptr @bs_fs_read(ptr %r18)
  %r20 = getelementptr inbounds i8, ptr %r19, i64 16
  %r21 = load i64, ptr %r20
  %r22 = icmp eq i64 %r21, 0
  br i1 %r22, label %coal_fb_4, label %coal_ok_5
coal_fb_4:
  store ptr @.str_4, ptr %r23
  br label %coal_end_6
coal_ok_5:
  %r24 = getelementptr inbounds i8, ptr %r19, i64 24
  %r25 = load i64, ptr %r24
  %r26 = inttoptr i64 %r25 to ptr
  store ptr %r26, ptr %r23
  br label %coal_end_6
coal_end_6:
  %r27 = load ptr, ptr %r23
  store ptr %r27, ptr %r28
  call void @bs_inc_rc(ptr %r27)
  %r29 = load ptr, ptr %r4
  %r30 = load ptr, ptr %r16
  %r31 = call ptr @bs_str_concat(ptr %r30, ptr @.str_105)
  %r32 = load ptr, ptr %r28
  %r33 = call ptr @bs_str_concat(ptr %r31, ptr %r32)
  %r34 = call ptr @bs_sha256(ptr %r33)
  %r35 = call ptr @bs_str_slice(ptr %r34, i64 0, i64 16)
  %r36 = call ptr @bs_str_concat(ptr @.str_177, ptr %r35)
  call void @bs_inc_rc(ptr %r36)
  %r37 = ptrtoint ptr %r36 to i64
  %r38 = call ptr @bs_list_push(ptr %r29, i64 %r37)
  store ptr %r38, ptr %r4
  %r39 = load ptr, ptr %r2
  %r40 = call ptr @bs_fn_boundaries_main_bs_sort_strs(ptr %r39)
  %r41 = getelementptr inbounds i8, ptr %r40, i64 12
  %r42 = load i32, ptr %r41
  %r43 = zext i32 %r42 to i64
  %r44 = getelementptr inbounds i8, ptr %r40, i64 24
  %r45 = load ptr, ptr %r44
  store i64 0, ptr %r46
  br label %f_c_7
f_c_7:
  %r48 = load i64, ptr %r46
  %r49 = icmp slt i64 %r48, %r43
  br i1 %r49, label %f_b_8, label %f_e_10
f_b_8:
  %r50 = getelementptr inbounds i64, ptr %r45, i64 %r48
  %r51 = load i64, ptr %r50
  %r52 = inttoptr i64 %r51 to ptr
  store ptr %r52, ptr %r47
  %r53 = load ptr, ptr %r1
  %r54 = load ptr, ptr %r47
  %r55 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r53, ptr %r54)
  %r56 = call ptr @bs_fs_read(ptr %r55)
  %r57 = getelementptr inbounds i8, ptr %r56, i64 16
  %r58 = load i64, ptr %r57
  %r59 = icmp eq i64 %r58, 0
  br i1 %r59, label %coal_fb_11, label %coal_ok_12
coal_fb_11:
  store ptr @.str_4, ptr %r60
  br label %coal_end_13
coal_ok_12:
  %r61 = getelementptr inbounds i8, ptr %r56, i64 24
  %r62 = load i64, ptr %r61
  %r63 = inttoptr i64 %r62 to ptr
  store ptr %r63, ptr %r60
  br label %coal_end_13
coal_end_13:
  %r64 = load ptr, ptr %r60
  store ptr %r64, ptr %r65
  call void @bs_inc_rc(ptr %r64)
  %r66 = load ptr, ptr %r65
  %r67 = call ptr @bs_sha256(ptr %r66)
  %r68 = call ptr @bs_str_slice(ptr %r67, i64 0, i64 16)
  store ptr %r68, ptr %r69
  %r70 = load ptr, ptr %r4
  %r71 = load ptr, ptr %r47
  %r72 = call ptr @bs_str_concat(ptr %r71, ptr @.str_37)
  %r73 = load ptr, ptr %r69
  %r74 = call ptr @bs_str_concat(ptr %r72, ptr %r73)
  call void @bs_inc_rc(ptr %r74)
  %r75 = ptrtoint ptr %r74 to i64
  %r76 = call ptr @bs_list_push(ptr %r70, i64 %r75)
  store ptr %r76, ptr %r4
  %r77 = load ptr, ptr %r69
  call void @bs_dec_rc(ptr %r77)
  %r78 = load ptr, ptr %r65
  call void @bs_dec_rc(ptr %r78)
  br label %f_s_9
f_s_9:
  %r79 = add i64 %r48, 1
  store i64 %r79, ptr %r46
  br label %f_c_7
f_e_10:
  %r80 = load ptr, ptr %r1
  %r81 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r80, ptr @.str_6)
  %r82 = call ptr @bs_fs_mkdir(ptr %r81)
  store ptr %r82, ptr %r83
  %r84 = load ptr, ptr %r1
  %r85 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r84, ptr @.str_178)
  %r86 = load ptr, ptr %r4
  %r87 = call ptr @bs_list_join(ptr %r86, ptr @.str_35)
  %r88 = call ptr @bs_str_concat(ptr %r87, ptr @.str_35)
  %r89 = call ptr @bs_fs_write(ptr %r85, ptr %r88)
  store ptr %r89, ptr %r90
  %r91 = load ptr, ptr %r90
  call void @bs_dec_rc(ptr %r91)
  %r92 = load ptr, ptr %r83
  call void @bs_dec_rc(ptr %r92)
  %r93 = load ptr, ptr %r28
  call void @bs_dec_rc(ptr %r93)
  %r94 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r94)
  %r95 = load ptr, ptr %r4
  call void @bs_dec_rc(ptr %r95)
  ret i64 0
}

define internal ptr @bs_fn_boundaries_main_bs_compute_affected_modules(ptr %arg_root, ptr %arg_files) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r6 = alloca ptr
  %r13 = alloca ptr
  %r18 = alloca ptr
  %r25 = alloca ptr
  %r30 = alloca ptr
  %r37 = alloca ptr
  %r38 = alloca i1
  %r47 = alloca ptr
  %r57 = alloca i64
  %r59 = alloca ptr
  %r66 = alloca i64
  %r67 = alloca ptr
  %r92 = alloca ptr
  %r99 = alloca i64
  %r100 = alloca ptr
  %r112 = alloca ptr
  %r114 = alloca ptr
  %r121 = alloca i64
  %r122 = alloca ptr
  %r135 = alloca ptr
  %r140 = alloca ptr
  %r144 = alloca ptr
  %r151 = alloca ptr
  %r160 = alloca i64
  %r173 = alloca i64
  %r174 = alloca ptr
  %r182 = alloca ptr
  %r186 = alloca i64
  %r194 = alloca ptr
  %r197 = alloca i64
  %r200 = alloca i64
  %r210 = alloca ptr
  %r215 = alloca i64
  %r220 = alloca i64
  %r223 = alloca i64
  %r232 = alloca ptr
  %r246 = alloca ptr
  %r253 = alloca ptr
  %r259 = alloca ptr
  %r278 = alloca ptr
  %r280 = alloca ptr
  %r287 = alloca i64
  %r288 = alloca ptr
  %r300 = alloca i64
  %r311 = alloca i64
  %r325 = alloca ptr
  %r334 = alloca ptr
  %r340 = alloca ptr
  %r347 = alloca i64
  %r348 = alloca ptr
  %r360 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_files, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r3, ptr @.str_178)
  %r5 = call ptr @bs_fn_boundaries_main_bs_load_kv_cache(ptr %r4)
  store ptr %r5, ptr %r6
  %r7 = load ptr, ptr %r1
  %r8 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r7, ptr @.str_51)
  %r9 = call ptr @bs_fs_read(ptr %r8)
  %r10 = getelementptr inbounds i8, ptr %r9, i64 16
  %r11 = load i64, ptr %r10
  %r12 = icmp eq i64 %r11, 0
  br i1 %r12, label %coal_fb_1, label %coal_ok_2
coal_fb_1:
  store ptr @.str_4, ptr %r13
  br label %coal_end_3
coal_ok_2:
  %r14 = getelementptr inbounds i8, ptr %r9, i64 24
  %r15 = load i64, ptr %r14
  %r16 = inttoptr i64 %r15 to ptr
  store ptr %r16, ptr %r13
  br label %coal_end_3
coal_end_3:
  %r17 = load ptr, ptr %r13
  store ptr %r17, ptr %r18
  call void @bs_inc_rc(ptr %r17)
  %r19 = load ptr, ptr %r1
  %r20 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r19, ptr @.str_91)
  %r21 = call ptr @bs_fs_read(ptr %r20)
  %r22 = getelementptr inbounds i8, ptr %r21, i64 16
  %r23 = load i64, ptr %r22
  %r24 = icmp eq i64 %r23, 0
  br i1 %r24, label %coal_fb_4, label %coal_ok_5
coal_fb_4:
  store ptr @.str_4, ptr %r25
  br label %coal_end_6
coal_ok_5:
  %r26 = getelementptr inbounds i8, ptr %r21, i64 24
  %r27 = load i64, ptr %r26
  %r28 = inttoptr i64 %r27 to ptr
  store ptr %r28, ptr %r25
  br label %coal_end_6
coal_end_6:
  %r29 = load ptr, ptr %r25
  store ptr %r29, ptr %r30
  call void @bs_inc_rc(ptr %r29)
  %r31 = load ptr, ptr %r18
  %r32 = call ptr @bs_str_concat(ptr %r31, ptr @.str_105)
  %r33 = load ptr, ptr %r30
  %r34 = call ptr @bs_str_concat(ptr %r32, ptr %r33)
  %r35 = call ptr @bs_sha256(ptr %r34)
  %r36 = call ptr @bs_str_slice(ptr %r35, i64 0, i64 16)
  store ptr %r36, ptr %r37
  %r39 = load ptr, ptr %r6
  %r40 = call i64 @bs_map_len(ptr %r39)
  %r41 = icmp eq i64 %r40, 0
  store i1 %r41, ptr %r38
  br i1 %r41, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r42 = load ptr, ptr %r6
  %r43 = call ptr @bs_map_get(ptr %r42, ptr @.str_179)
  %r44 = getelementptr inbounds i8, ptr %r43, i64 16
  %r45 = load i64, ptr %r44
  %r46 = icmp eq i64 %r45, 0
  br i1 %r46, label %coal_fb_9, label %coal_ok_10
coal_fb_9:
  store ptr @.str_4, ptr %r47
  br label %coal_end_11
coal_ok_10:
  %r48 = getelementptr inbounds i8, ptr %r43, i64 24
  %r49 = load i64, ptr %r48
  %r50 = inttoptr i64 %r49 to ptr
  store ptr %r50, ptr %r47
  br label %coal_end_11
coal_end_11:
  %r51 = load ptr, ptr %r47
  %r52 = load ptr, ptr %r37
  %r53 = call i8 @bs_str_eq(ptr %r51, ptr %r52)
  %r54 = icmp ne i8 %r53, 0
  %r55 = xor i1 %r54, true
  store i1 %r55, ptr %r38
  br label %sc_end_8
sc_end_8:
  %r56 = load i1, ptr %r38
  store i64 0, ptr %r57
  br i1 %r56, label %if_t_12, label %if_e_13
if_t_12:
  %r58 = call ptr @bs_map_new()
  store ptr %r58, ptr %r59
  %r60 = load ptr, ptr %r2
  %r61 = getelementptr inbounds i8, ptr %r60, i64 12
  %r62 = load i32, ptr %r61
  %r63 = zext i32 %r62 to i64
  %r64 = getelementptr inbounds i8, ptr %r60, i64 24
  %r65 = load ptr, ptr %r64
  store i64 0, ptr %r66
  br label %f_c_15
f_c_15:
  %r68 = load i64, ptr %r66
  %r69 = icmp slt i64 %r68, %r63
  br i1 %r69, label %f_b_16, label %f_e_18
f_b_16:
  %r70 = getelementptr inbounds i64, ptr %r65, i64 %r68
  %r71 = load i64, ptr %r70
  %r72 = inttoptr i64 %r71 to ptr
  store ptr %r72, ptr %r67
  %r73 = load ptr, ptr %r59
  %r74 = load ptr, ptr %r67
  call void @bs_inc_rc(ptr @.str_63)
  %r75 = ptrtoint ptr @.str_63 to i64
  %r76 = call ptr @bs_map_set_mut(ptr %r73, ptr %r74, i64 %r75)
  store ptr %r76, ptr %r59
  br label %f_s_17
f_s_17:
  %r77 = add i64 %r68, 1
  store i64 %r77, ptr %r66
  br label %f_c_15
f_e_18:
  %r78 = load ptr, ptr %r59
  call void @bs_inc_rc(ptr %r78)
  %r79 = load ptr, ptr %r59
  %r80 = icmp ne ptr %r79, %r78
  br i1 %r80, label %arc_d_19, label %arc_s_20
arc_d_19:
  call void @bs_dec_rc(ptr %r79)
  br label %arc_s_20
arc_s_20:
  %r81 = load ptr, ptr %r37
  %r82 = icmp ne ptr %r81, %r78
  br i1 %r82, label %arc_d_21, label %arc_s_22
arc_d_21:
  call void @bs_dec_rc(ptr %r81)
  br label %arc_s_22
arc_s_22:
  %r83 = load ptr, ptr %r30
  %r84 = icmp ne ptr %r83, %r78
  br i1 %r84, label %arc_d_23, label %arc_s_24
arc_d_23:
  call void @bs_dec_rc(ptr %r83)
  br label %arc_s_24
arc_s_24:
  %r85 = load ptr, ptr %r18
  %r86 = icmp ne ptr %r85, %r78
  br i1 %r86, label %arc_d_25, label %arc_s_26
arc_d_25:
  call void @bs_dec_rc(ptr %r85)
  br label %arc_s_26
arc_s_26:
  %r87 = load ptr, ptr %r6
  %r88 = icmp ne ptr %r87, %r78
  br i1 %r88, label %arc_d_27, label %arc_s_28
arc_d_27:
  call void @bs_dec_rc(ptr %r87)
  br label %arc_s_28
arc_s_28:
  ret ptr %r78
if_e_13:
  br label %if_x_14
if_x_14:
  %r89 = load i64, ptr %r57
  %r90 = inttoptr i64 %r89 to ptr
  %r91 = call ptr @bs_map_new()
  store ptr %r91, ptr %r92
  %r93 = load ptr, ptr %r2
  %r94 = getelementptr inbounds i8, ptr %r93, i64 12
  %r95 = load i32, ptr %r94
  %r96 = zext i32 %r95 to i64
  %r97 = getelementptr inbounds i8, ptr %r93, i64 24
  %r98 = load ptr, ptr %r97
  store i64 0, ptr %r99
  br label %f_c_29
f_c_29:
  %r101 = load i64, ptr %r99
  %r102 = icmp slt i64 %r101, %r96
  br i1 %r102, label %f_b_30, label %f_e_32
f_b_30:
  %r103 = getelementptr inbounds i64, ptr %r98, i64 %r101
  %r104 = load i64, ptr %r103
  %r105 = inttoptr i64 %r104 to ptr
  store ptr %r105, ptr %r100
  %r106 = load ptr, ptr %r92
  %r107 = load ptr, ptr %r100
  call void @bs_inc_rc(ptr @.str_63)
  %r108 = ptrtoint ptr @.str_63 to i64
  %r109 = call ptr @bs_map_set_mut(ptr %r106, ptr %r107, i64 %r108)
  store ptr %r109, ptr %r92
  br label %f_s_31
f_s_31:
  %r110 = add i64 %r101, 1
  store i64 %r110, ptr %r99
  br label %f_c_29
f_e_32:
  %r111 = call ptr @bs_list_alloc(i64 0)
  store ptr %r111, ptr %r112
  %r113 = call ptr @bs_map_new()
  store ptr %r113, ptr %r114
  %r115 = load ptr, ptr %r2
  %r116 = getelementptr inbounds i8, ptr %r115, i64 12
  %r117 = load i32, ptr %r116
  %r118 = zext i32 %r117 to i64
  %r119 = getelementptr inbounds i8, ptr %r115, i64 24
  %r120 = load ptr, ptr %r119
  store i64 0, ptr %r121
  br label %f_c_33
f_c_33:
  %r123 = load i64, ptr %r121
  %r124 = icmp slt i64 %r123, %r118
  br i1 %r124, label %f_b_34, label %f_e_36
f_b_34:
  %r125 = getelementptr inbounds i64, ptr %r120, i64 %r123
  %r126 = load i64, ptr %r125
  %r127 = inttoptr i64 %r126 to ptr
  store ptr %r127, ptr %r122
  %r128 = load ptr, ptr %r1
  %r129 = load ptr, ptr %r122
  %r130 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r128, ptr %r129)
  %r131 = call ptr @bs_fs_read(ptr %r130)
  %r132 = getelementptr inbounds i8, ptr %r131, i64 16
  %r133 = load i64, ptr %r132
  %r134 = icmp eq i64 %r133, 0
  br i1 %r134, label %coal_fb_37, label %coal_ok_38
coal_fb_37:
  store ptr @.str_4, ptr %r135
  br label %coal_end_39
coal_ok_38:
  %r136 = getelementptr inbounds i8, ptr %r131, i64 24
  %r137 = load i64, ptr %r136
  %r138 = inttoptr i64 %r137 to ptr
  store ptr %r138, ptr %r135
  br label %coal_end_39
coal_end_39:
  %r139 = load ptr, ptr %r135
  store ptr %r139, ptr %r140
  call void @bs_inc_rc(ptr %r139)
  %r141 = load ptr, ptr %r140
  %r142 = call ptr @bs_sha256(ptr %r141)
  %r143 = call ptr @bs_str_slice(ptr %r142, i64 0, i64 16)
  store ptr %r143, ptr %r144
  %r145 = load ptr, ptr %r6
  %r146 = load ptr, ptr %r122
  %r147 = call ptr @bs_map_get(ptr %r145, ptr %r146)
  %r148 = getelementptr inbounds i8, ptr %r147, i64 16
  %r149 = load i64, ptr %r148
  %r150 = icmp eq i64 %r149, 0
  br i1 %r150, label %coal_fb_40, label %coal_ok_41
coal_fb_40:
  store ptr @.str_4, ptr %r151
  br label %coal_end_42
coal_ok_41:
  %r152 = getelementptr inbounds i8, ptr %r147, i64 24
  %r153 = load i64, ptr %r152
  %r154 = inttoptr i64 %r153 to ptr
  store ptr %r154, ptr %r151
  br label %coal_end_42
coal_end_42:
  %r155 = load ptr, ptr %r151
  %r156 = load ptr, ptr %r144
  %r157 = call i8 @bs_str_eq(ptr %r155, ptr %r156)
  %r158 = icmp ne i8 %r157, 0
  %r159 = xor i1 %r158, true
  store i64 0, ptr %r160
  br i1 %r159, label %if_t_43, label %if_e_44
if_t_43:
  %r161 = load ptr, ptr %r112
  %r162 = load ptr, ptr %r122
  call void @bs_inc_rc(ptr %r162)
  %r163 = ptrtoint ptr %r162 to i64
  %r164 = call ptr @bs_list_push(ptr %r161, i64 %r163)
  store ptr %r164, ptr %r112
  store i64 0, ptr %r160
  br label %if_x_45
if_e_44:
  br label %if_x_45
if_x_45:
  %r165 = load i64, ptr %r160
  %r166 = load ptr, ptr %r140
  %r167 = call ptr @bs_str_lines(ptr %r166)
  %r168 = getelementptr inbounds i8, ptr %r167, i64 12
  %r169 = load i32, ptr %r168
  %r170 = zext i32 %r169 to i64
  %r171 = getelementptr inbounds i8, ptr %r167, i64 24
  %r172 = load ptr, ptr %r171
  store i64 0, ptr %r173
  br label %f_c_46
f_c_46:
  %r175 = load i64, ptr %r173
  %r176 = icmp slt i64 %r175, %r170
  br i1 %r176, label %f_b_47, label %f_e_49
f_b_47:
  %r177 = getelementptr inbounds i64, ptr %r172, i64 %r175
  %r178 = load i64, ptr %r177
  %r179 = inttoptr i64 %r178 to ptr
  store ptr %r179, ptr %r174
  %r180 = load ptr, ptr %r174
  %r181 = call ptr @bs_str_trim(ptr %r180)
  store ptr %r181, ptr %r182
  %r183 = load ptr, ptr %r182
  %r184 = call i8 @bs_str_starts_with(ptr %r183, ptr @.str_180)
  %r185 = icmp ne i8 %r184, 0
  store i64 0, ptr %r186
  br i1 %r185, label %if_t_50, label %if_e_51
if_t_50:
  %r187 = load ptr, ptr %r182
  %r188 = load ptr, ptr %r182
  %r189 = getelementptr inbounds i8, ptr %r188, i64 12
  %r190 = load i32, ptr %r189
  %r191 = zext i32 %r190 to i64
  %r192 = call ptr @bs_str_slice(ptr %r187, i64 4, i64 %r191)
  %r193 = call ptr @bs_str_trim(ptr %r192)
  store ptr %r193, ptr %r194
  %r195 = load ptr, ptr %r194
  %r196 = call i64 @bs_str_index_of(ptr %r195, ptr @.str_181)
  store i64 %r196, ptr %r197
  %r198 = load i64, ptr %r197
  %r199 = icmp sgt i64 %r198, 0
  store i64 0, ptr %r200
  br i1 %r199, label %if_t_53, label %if_e_54
if_t_53:
  %r201 = load ptr, ptr %r194
  %r202 = load i64, ptr %r197
  %r203 = call ptr @bs_str_slice(ptr %r201, i64 0, i64 %r202)
  %r204 = call ptr @bs_str_replace(ptr %r203, ptr @.str_5, ptr @.str_2)
  %r205 = call ptr @bs_str_concat(ptr %r204, ptr @.str_13)
  %r206 = ptrtoint ptr %r205 to i64
  store i64 %r206, ptr %r200
  br label %if_x_55
if_e_54:
  %r207 = load ptr, ptr %r194
  %r208 = call ptr @bs_str_replace(ptr %r207, ptr @.str_5, ptr @.str_2)
  %r209 = call ptr @bs_str_concat(ptr %r208, ptr @.str_13)
  store ptr %r209, ptr %r210
  %r211 = load ptr, ptr %r92
  %r212 = load ptr, ptr %r210
  %r213 = call i8 @bs_map_has(ptr %r211, ptr %r212)
  %r214 = icmp ne i8 %r213, 0
  store i64 0, ptr %r215
  br i1 %r214, label %if_t_56, label %if_e_57
if_t_56:
  %r216 = load ptr, ptr %r210
  call void @bs_inc_rc(ptr %r216)
  %r217 = ptrtoint ptr %r216 to i64
  store i64 %r217, ptr %r215
  br label %if_x_58
if_e_57:
  %r218 = load ptr, ptr %r194
  %r219 = call i64 @bs_str_last_index_of(ptr %r218, ptr @.str_5)
  store i64 %r219, ptr %r220
  %r221 = load i64, ptr %r220
  %r222 = icmp sgt i64 %r221, 0
  store i64 0, ptr %r223
  br i1 %r222, label %if_t_59, label %if_e_60
if_t_59:
  %r224 = load ptr, ptr %r194
  %r225 = load i64, ptr %r220
  %r226 = call ptr @bs_str_slice(ptr %r224, i64 0, i64 %r225)
  %r227 = ptrtoint ptr %r226 to i64
  store i64 %r227, ptr %r223
  br label %if_x_61
if_e_60:
  %r228 = load ptr, ptr %r194
  call void @bs_inc_rc(ptr %r228)
  %r229 = ptrtoint ptr %r228 to i64
  store i64 %r229, ptr %r223
  br label %if_x_61
if_x_61:
  %r230 = load i64, ptr %r223
  %r231 = inttoptr i64 %r230 to ptr
  store ptr %r231, ptr %r232
  call void @bs_inc_rc(ptr %r231)
  %r233 = load ptr, ptr %r232
  %r234 = call ptr @bs_str_replace(ptr %r233, ptr @.str_5, ptr @.str_2)
  %r235 = call ptr @bs_str_concat(ptr %r234, ptr @.str_13)
  %r236 = load ptr, ptr %r232
  %r237 = icmp ne ptr %r236, %r235
  br i1 %r237, label %arc_d_62, label %arc_s_63
arc_d_62:
  call void @bs_dec_rc(ptr %r236)
  br label %arc_s_63
arc_s_63:
  %r238 = ptrtoint ptr %r235 to i64
  store i64 %r238, ptr %r215
  br label %if_x_58
if_x_58:
  %r239 = load i64, ptr %r215
  %r240 = inttoptr i64 %r239 to ptr
  call void @bs_inc_rc(ptr %r240)
  %r241 = load ptr, ptr %r210
  %r242 = icmp ne ptr %r241, %r240
  br i1 %r242, label %arc_d_64, label %arc_s_65
arc_d_64:
  call void @bs_dec_rc(ptr %r241)
  br label %arc_s_65
arc_s_65:
  %r243 = ptrtoint ptr %r240 to i64
  store i64 %r243, ptr %r200
  br label %if_x_55
if_x_55:
  %r244 = load i64, ptr %r200
  %r245 = inttoptr i64 %r244 to ptr
  store ptr %r245, ptr %r246
  call void @bs_inc_rc(ptr %r245)
  %r247 = load ptr, ptr %r114
  %r248 = load ptr, ptr %r246
  %r249 = call ptr @bs_map_get(ptr %r247, ptr %r248)
  %r250 = getelementptr inbounds i8, ptr %r249, i64 16
  %r251 = load i64, ptr %r250
  %r252 = icmp eq i64 %r251, 0
  br i1 %r252, label %coal_fb_66, label %coal_ok_67
coal_fb_66:
  %r254 = call ptr @bs_list_alloc(i64 0)
  store ptr %r254, ptr %r253
  br label %coal_end_68
coal_ok_67:
  %r255 = getelementptr inbounds i8, ptr %r249, i64 24
  %r256 = load i64, ptr %r255
  %r257 = inttoptr i64 %r256 to ptr
  store ptr %r257, ptr %r253
  br label %coal_end_68
coal_end_68:
  %r258 = load ptr, ptr %r253
  store ptr %r258, ptr %r259
  call void @bs_inc_rc(ptr %r258)
  %r260 = load ptr, ptr %r114
  %r261 = load ptr, ptr %r246
  %r262 = load ptr, ptr %r259
  %r263 = load ptr, ptr %r122
  call void @bs_inc_rc(ptr %r263)
  %r264 = ptrtoint ptr %r263 to i64
  %r265 = call ptr @bs_list_push(ptr %r262, i64 %r264)
  call void @bs_inc_rc(ptr %r265)
  %r266 = ptrtoint ptr %r265 to i64
  %r267 = call ptr @bs_map_set_mut(ptr %r260, ptr %r261, i64 %r266)
  store ptr %r267, ptr %r114
  %r268 = load ptr, ptr %r259
  call void @bs_dec_rc(ptr %r268)
  %r269 = load ptr, ptr %r246
  call void @bs_dec_rc(ptr %r269)
  %r270 = load ptr, ptr %r194
  call void @bs_dec_rc(ptr %r270)
  store i64 0, ptr %r186
  br label %if_x_52
if_e_51:
  br label %if_x_52
if_x_52:
  %r271 = load i64, ptr %r186
  %r272 = load ptr, ptr %r182
  call void @bs_dec_rc(ptr %r272)
  br label %f_s_48
f_s_48:
  %r273 = add i64 %r175, 1
  store i64 %r273, ptr %r173
  br label %f_c_46
f_e_49:
  %r274 = load ptr, ptr %r144
  call void @bs_dec_rc(ptr %r274)
  %r275 = load ptr, ptr %r140
  call void @bs_dec_rc(ptr %r275)
  br label %f_s_35
f_s_35:
  %r276 = add i64 %r123, 1
  store i64 %r276, ptr %r121
  br label %f_c_33
f_e_36:
  %r277 = call ptr @bs_map_new()
  store ptr %r277, ptr %r278
  %r279 = call ptr @bs_list_alloc(i64 0)
  store ptr %r279, ptr %r280
  %r281 = load ptr, ptr %r112
  %r282 = getelementptr inbounds i8, ptr %r281, i64 12
  %r283 = load i32, ptr %r282
  %r284 = zext i32 %r283 to i64
  %r285 = getelementptr inbounds i8, ptr %r281, i64 24
  %r286 = load ptr, ptr %r285
  store i64 0, ptr %r287
  br label %f_c_69
f_c_69:
  %r289 = load i64, ptr %r287
  %r290 = icmp slt i64 %r289, %r284
  br i1 %r290, label %f_b_70, label %f_e_72
f_b_70:
  %r291 = getelementptr inbounds i64, ptr %r286, i64 %r289
  %r292 = load i64, ptr %r291
  %r293 = inttoptr i64 %r292 to ptr
  store ptr %r293, ptr %r288
  %r294 = load ptr, ptr %r278
  %r295 = load ptr, ptr %r288
  %r296 = call i8 @bs_map_has(ptr %r294, ptr %r295)
  %r297 = icmp ne i8 %r296, 0
  %r299 = xor i1 %r297, true
  store i64 0, ptr %r300
  br i1 %r299, label %if_t_73, label %if_e_74
if_t_73:
  %r301 = load ptr, ptr %r278
  %r302 = load ptr, ptr %r288
  call void @bs_inc_rc(ptr @.str_63)
  %r303 = ptrtoint ptr @.str_63 to i64
  %r304 = call ptr @bs_map_set_mut(ptr %r301, ptr %r302, i64 %r303)
  store ptr %r304, ptr %r278
  %r305 = load ptr, ptr %r280
  %r306 = load ptr, ptr %r288
  call void @bs_inc_rc(ptr %r306)
  %r307 = ptrtoint ptr %r306 to i64
  %r308 = call ptr @bs_list_push(ptr %r305, i64 %r307)
  store ptr %r308, ptr %r280
  store i64 0, ptr %r300
  br label %if_x_75
if_e_74:
  br label %if_x_75
if_x_75:
  %r309 = load i64, ptr %r300
  br label %f_s_71
f_s_71:
  %r310 = add i64 %r289, 1
  store i64 %r310, ptr %r287
  br label %f_c_69
f_e_72:
  store i64 0, ptr %r311
  br label %w_c_76
w_c_76:
  %r312 = load i64, ptr %r311
  %r313 = load ptr, ptr %r280
  %r314 = getelementptr inbounds i8, ptr %r313, i64 12
  %r315 = load i32, ptr %r314
  %r316 = zext i32 %r315 to i64
  %r317 = icmp slt i64 %r312, %r316
  br i1 %r317, label %w_b_77, label %w_e_78
w_b_77:
  %r318 = load ptr, ptr %r280
  %r319 = load i64, ptr %r311
  %r320 = getelementptr inbounds i8, ptr %r318, i64 24
  %r321 = load ptr, ptr %r320
  %r322 = getelementptr inbounds i64, ptr %r321, i64 %r319
  %r323 = load i64, ptr %r322
  %r324 = inttoptr i64 %r323 to ptr
  store ptr %r324, ptr %r325
  call void @bs_inc_rc(ptr %r324)
  %r326 = load i64, ptr %r311
  %r327 = add i64 %r326, 1
  store i64 %r327, ptr %r311
  %r328 = load ptr, ptr %r114
  %r329 = load ptr, ptr %r325
  %r330 = call ptr @bs_map_get(ptr %r328, ptr %r329)
  %r331 = getelementptr inbounds i8, ptr %r330, i64 16
  %r332 = load i64, ptr %r331
  %r333 = icmp eq i64 %r332, 0
  br i1 %r333, label %coal_fb_79, label %coal_ok_80
coal_fb_79:
  %r335 = call ptr @bs_list_alloc(i64 0)
  store ptr %r335, ptr %r334
  br label %coal_end_81
coal_ok_80:
  %r336 = getelementptr inbounds i8, ptr %r330, i64 24
  %r337 = load i64, ptr %r336
  %r338 = inttoptr i64 %r337 to ptr
  store ptr %r338, ptr %r334
  br label %coal_end_81
coal_end_81:
  %r339 = load ptr, ptr %r334
  store ptr %r339, ptr %r340
  call void @bs_inc_rc(ptr %r339)
  %r341 = load ptr, ptr %r340
  %r342 = getelementptr inbounds i8, ptr %r341, i64 12
  %r343 = load i32, ptr %r342
  %r344 = zext i32 %r343 to i64
  %r345 = getelementptr inbounds i8, ptr %r341, i64 24
  %r346 = load ptr, ptr %r345
  store i64 0, ptr %r347
  br label %f_c_82
f_c_82:
  %r349 = load i64, ptr %r347
  %r350 = icmp slt i64 %r349, %r344
  br i1 %r350, label %f_b_83, label %f_e_85
f_b_83:
  %r351 = getelementptr inbounds i64, ptr %r346, i64 %r349
  %r352 = load i64, ptr %r351
  %r353 = inttoptr i64 %r352 to ptr
  store ptr %r353, ptr %r348
  %r354 = load ptr, ptr %r278
  %r355 = load ptr, ptr %r348
  %r356 = call i8 @bs_map_has(ptr %r354, ptr %r355)
  %r357 = icmp ne i8 %r356, 0
  %r359 = xor i1 %r357, true
  store i64 0, ptr %r360
  br i1 %r359, label %if_t_86, label %if_e_87
if_t_86:
  %r361 = load ptr, ptr %r278
  %r362 = load ptr, ptr %r348
  call void @bs_inc_rc(ptr @.str_63)
  %r363 = ptrtoint ptr @.str_63 to i64
  %r364 = call ptr @bs_map_set_mut(ptr %r361, ptr %r362, i64 %r363)
  store ptr %r364, ptr %r278
  %r365 = load ptr, ptr %r280
  %r366 = load ptr, ptr %r348
  call void @bs_inc_rc(ptr %r366)
  %r367 = ptrtoint ptr %r366 to i64
  %r368 = call ptr @bs_list_push(ptr %r365, i64 %r367)
  store ptr %r368, ptr %r280
  store i64 0, ptr %r360
  br label %if_x_88
if_e_87:
  br label %if_x_88
if_x_88:
  %r369 = load i64, ptr %r360
  br label %f_s_84
f_s_84:
  %r370 = add i64 %r349, 1
  store i64 %r370, ptr %r347
  br label %f_c_82
f_e_85:
  %r371 = load ptr, ptr %r340
  call void @bs_dec_rc(ptr %r371)
  %r372 = load ptr, ptr %r325
  call void @bs_dec_rc(ptr %r372)
  br label %w_c_76
w_e_78:
  %r373 = load ptr, ptr %r278
  call void @bs_inc_rc(ptr %r373)
  %r374 = load ptr, ptr %r280
  %r375 = icmp ne ptr %r374, %r373
  br i1 %r375, label %arc_d_89, label %arc_s_90
arc_d_89:
  call void @bs_dec_rc(ptr %r374)
  br label %arc_s_90
arc_s_90:
  %r376 = load ptr, ptr %r278
  %r377 = icmp ne ptr %r376, %r373
  br i1 %r377, label %arc_d_91, label %arc_s_92
arc_d_91:
  call void @bs_dec_rc(ptr %r376)
  br label %arc_s_92
arc_s_92:
  %r378 = load ptr, ptr %r114
  %r379 = icmp ne ptr %r378, %r373
  br i1 %r379, label %arc_d_93, label %arc_s_94
arc_d_93:
  call void @bs_dec_rc(ptr %r378)
  br label %arc_s_94
arc_s_94:
  %r380 = load ptr, ptr %r112
  %r381 = icmp ne ptr %r380, %r373
  br i1 %r381, label %arc_d_95, label %arc_s_96
arc_d_95:
  call void @bs_dec_rc(ptr %r380)
  br label %arc_s_96
arc_s_96:
  %r382 = load ptr, ptr %r92
  %r383 = icmp ne ptr %r382, %r373
  br i1 %r383, label %arc_d_97, label %arc_s_98
arc_d_97:
  call void @bs_dec_rc(ptr %r382)
  br label %arc_s_98
arc_s_98:
  %r384 = load ptr, ptr %r37
  %r385 = icmp ne ptr %r384, %r373
  br i1 %r385, label %arc_d_99, label %arc_s_100
arc_d_99:
  call void @bs_dec_rc(ptr %r384)
  br label %arc_s_100
arc_s_100:
  %r386 = load ptr, ptr %r30
  %r387 = icmp ne ptr %r386, %r373
  br i1 %r387, label %arc_d_101, label %arc_s_102
arc_d_101:
  call void @bs_dec_rc(ptr %r386)
  br label %arc_s_102
arc_s_102:
  %r388 = load ptr, ptr %r18
  %r389 = icmp ne ptr %r388, %r373
  br i1 %r389, label %arc_d_103, label %arc_s_104
arc_d_103:
  call void @bs_dec_rc(ptr %r388)
  br label %arc_s_104
arc_s_104:
  %r390 = load ptr, ptr %r6
  %r391 = icmp ne ptr %r390, %r373
  br i1 %r391, label %arc_d_105, label %arc_s_106
arc_d_105:
  call void @bs_dec_rc(ptr %r390)
  br label %arc_s_106
arc_s_106:
  ret ptr %r373
}

define internal i64 @bs_fn_boundaries_main_bs_run_native_tests(ptr %arg_root, ptr %arg_filter_sym, i1 %arg_as_json, i1 %arg_only_changed) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r4 = alloca i1
  %r7 = alloca ptr
  %r9 = alloca ptr
  %r11 = alloca i64
  %r18 = alloca i64
  %r20 = alloca i64
  %r27 = alloca ptr
  %r29 = alloca ptr
  %r31 = alloca ptr
  %r33 = alloca ptr
  %r40 = alloca i64
  %r41 = alloca ptr
  %r47 = alloca i1
  %r56 = alloca i64
  %r65 = alloca ptr
  %r70 = alloca ptr
  %r74 = alloca ptr
  %r78 = alloca ptr
  %r79 = alloca i1
  %r91 = alloca i64
  %r95 = alloca ptr
  %r97 = alloca ptr
  %r99 = alloca ptr
  %r101 = alloca ptr
  %r110 = alloca i64
  %r111 = alloca ptr
  %r120 = alloca i64
  %r149 = alloca i64
  %r150 = alloca ptr
  %r159 = alloca i64
  %r176 = alloca i64
  %r177 = alloca ptr
  %r186 = alloca i64
  %r206 = alloca i64
  %r207 = alloca ptr
  %r221 = alloca i64
  %r240 = alloca i64
  %r241 = alloca ptr
  %r247 = alloca i1
  %r259 = alloca i64
  %r287 = alloca i64
  %r288 = alloca ptr
  %r302 = alloca i64
  %r303 = alloca ptr
  %r315 = alloca i64
  %r316 = alloca ptr
  %r325 = alloca i64
  %r362 = alloca i64
  %r369 = alloca i64
  %r370 = alloca ptr
  %r385 = alloca i1
  %r397 = alloca i64
  %r399 = alloca i64
  %r414 = alloca ptr
  %r417 = alloca ptr
  %r422 = alloca i64
  %r425 = alloca i64
  %r439 = alloca i64
  %r445 = alloca ptr
  %r447 = alloca i64
  %r450 = alloca ptr
  %r455 = alloca i64
  %r461 = alloca i64
  %r481 = alloca ptr
  %r483 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_filter_sym, ptr %r2
  store i1 %arg_as_json, ptr %r3
  store i1 %arg_only_changed, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r5, ptr @.str_4)
  store ptr %r6, ptr %r7
  %r8 = call ptr @bs_map_new()
  store ptr %r8, ptr %r9
  %r10 = load i1, ptr %r4
  store i64 0, ptr %r11
  br i1 %r10, label %if_t_1, label %if_e_2
if_t_1:
  %r12 = load ptr, ptr %r1
  %r13 = load ptr, ptr %r7
  %r14 = call ptr @bs_fn_boundaries_main_bs_compute_affected_modules(ptr %r12, ptr %r13)
  store ptr %r14, ptr %r9
  %r15 = load ptr, ptr %r9
  %r16 = call i64 @bs_map_len(ptr %r15)
  %r17 = icmp eq i64 %r16, 0
  store i64 0, ptr %r18
  br i1 %r17, label %if_t_4, label %if_e_5
if_t_4:
  %r19 = load i1, ptr %r3
  store i64 0, ptr %r20
  br i1 %r19, label %if_t_7, label %if_e_8
if_t_7:
  call void @bs_cli_print(ptr @.str_182)
  store i64 0, ptr %r20
  br label %if_x_9
if_e_8:
  call void @bs_cli_print(ptr @.str_183)
  store i64 0, ptr %r20
  br label %if_x_9
if_x_9:
  %r21 = load i64, ptr %r20
  %r22 = load ptr, ptr %r9
  call void @bs_dec_rc(ptr %r22)
  %r23 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r23)
  ret i64 0
if_e_5:
  br label %if_x_6
if_x_6:
  %r24 = load i64, ptr %r18
  store i64 %r24, ptr %r11
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r25 = load i64, ptr %r11
  %r26 = call ptr @bs_list_alloc(i64 0)
  store ptr %r26, ptr %r27
  %r28 = call ptr @bs_list_alloc(i64 0)
  store ptr %r28, ptr %r29
  %r30 = call ptr @bs_map_new()
  store ptr %r30, ptr %r31
  %r32 = call ptr @bs_list_alloc(i64 0)
  store ptr %r32, ptr %r33
  %r34 = load ptr, ptr %r7
  %r35 = getelementptr inbounds i8, ptr %r34, i64 12
  %r36 = load i32, ptr %r35
  %r37 = zext i32 %r36 to i64
  %r38 = getelementptr inbounds i8, ptr %r34, i64 24
  %r39 = load ptr, ptr %r38
  store i64 0, ptr %r40
  br label %f_c_10
f_c_10:
  %r42 = load i64, ptr %r40
  %r43 = icmp slt i64 %r42, %r37
  br i1 %r43, label %f_b_11, label %f_e_13
f_b_11:
  %r44 = getelementptr inbounds i64, ptr %r39, i64 %r42
  %r45 = load i64, ptr %r44
  %r46 = inttoptr i64 %r45 to ptr
  store ptr %r46, ptr %r41
  %r48 = load i1, ptr %r4
  store i1 %r48, ptr %r47
  br i1 %r48, label %sc_rhs_14, label %sc_end_15
sc_rhs_14:
  %r49 = load ptr, ptr %r9
  %r50 = load ptr, ptr %r41
  %r51 = call i8 @bs_map_has(ptr %r49, ptr %r50)
  %r52 = icmp ne i8 %r51, 0
  %r54 = xor i1 %r52, true
  store i1 %r54, ptr %r47
  br label %sc_end_15
sc_end_15:
  %r55 = load i1, ptr %r47
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_16, label %if_e_17
if_t_16:
  br label %f_s_12
if_e_17:
  br label %if_x_18
if_x_18:
  %r57 = load i64, ptr %r56
  %r58 = load ptr, ptr %r1
  %r59 = load ptr, ptr %r41
  %r60 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r58, ptr %r59)
  %r61 = call ptr @bs_fs_read(ptr %r60)
  %r62 = getelementptr inbounds i8, ptr %r61, i64 16
  %r63 = load i64, ptr %r62
  %r64 = icmp eq i64 %r63, 0
  br i1 %r64, label %coal_fb_19, label %coal_ok_20
coal_fb_19:
  store ptr @.str_4, ptr %r65
  br label %coal_end_21
coal_ok_20:
  %r66 = getelementptr inbounds i8, ptr %r61, i64 24
  %r67 = load i64, ptr %r66
  %r68 = inttoptr i64 %r67 to ptr
  store ptr %r68, ptr %r65
  br label %coal_end_21
coal_end_21:
  %r69 = load ptr, ptr %r65
  store ptr %r69, ptr %r70
  call void @bs_inc_rc(ptr %r69)
  %r71 = load ptr, ptr %r41
  %r72 = load ptr, ptr %r70
  %r73 = call ptr @bs_fn_core_test_gen_bs_extract_examples(ptr %r71, ptr %r72)
  store ptr %r73, ptr %r74
  %r75 = load ptr, ptr %r41
  %r76 = load ptr, ptr %r70
  %r77 = call ptr @bs_fn_core_test_gen_bs_extract_verifies(ptr %r75, ptr %r76)
  store ptr %r77, ptr %r78
  %r80 = load ptr, ptr %r74
  %r81 = getelementptr inbounds i8, ptr %r80, i64 12
  %r82 = load i32, ptr %r81
  %r83 = zext i32 %r82 to i64
  %r84 = icmp sgt i64 %r83, 0
  store i1 %r84, ptr %r79
  br i1 %r84, label %sc_end_23, label %sc_rhs_22
sc_rhs_22:
  %r85 = load ptr, ptr %r78
  %r86 = getelementptr inbounds i8, ptr %r85, i64 12
  %r87 = load i32, ptr %r86
  %r88 = zext i32 %r87 to i64
  %r89 = icmp sgt i64 %r88, 0
  store i1 %r89, ptr %r79
  br label %sc_end_23
sc_end_23:
  %r90 = load i1, ptr %r79
  store i64 0, ptr %r91
  br i1 %r90, label %if_t_24, label %if_e_25
if_t_24:
  %r92 = load ptr, ptr %r41
  %r93 = load ptr, ptr %r70
  %r94 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r92, ptr %r93)
  store ptr %r94, ptr %r95
  %r96 = call ptr @bs_map_new()
  store ptr %r96, ptr %r97
  %r98 = call ptr @bs_list_alloc(i64 0)
  store ptr %r98, ptr %r99
  %r100 = call ptr @bs_list_alloc(i64 0)
  store ptr %r100, ptr %r101
  %r102 = load ptr, ptr %r95
  %r103 = getelementptr inbounds i8, ptr %r102, i64 64
  %r104 = load ptr, ptr %r103
  %r105 = getelementptr inbounds i8, ptr %r104, i64 12
  %r106 = load i32, ptr %r105
  %r107 = zext i32 %r106 to i64
  %r108 = getelementptr inbounds i8, ptr %r104, i64 24
  %r109 = load ptr, ptr %r108
  store i64 0, ptr %r110
  br label %f_c_27
f_c_27:
  %r112 = load i64, ptr %r110
  %r113 = icmp slt i64 %r112, %r107
  br i1 %r113, label %f_b_28, label %f_e_30
f_b_28:
  %r114 = getelementptr inbounds i64, ptr %r109, i64 %r112
  %r115 = load i64, ptr %r114
  %r116 = inttoptr i64 %r115 to ptr
  store ptr %r116, ptr %r111
  %r117 = load ptr, ptr %r111
  %r118 = getelementptr inbounds i8, ptr %r117, i64 16
  %r119 = load i1, ptr %r118
  store i64 0, ptr %r120
  br i1 %r119, label %if_t_31, label %if_e_32
if_t_31:
  %r121 = load ptr, ptr %r97
  %r122 = load ptr, ptr %r111
  %r123 = getelementptr inbounds i8, ptr %r122, i64 32
  %r124 = load ptr, ptr %r123
  call void @bs_inc_rc(ptr @.str_63)
  %r125 = ptrtoint ptr @.str_63 to i64
  %r126 = call ptr @bs_map_set_mut(ptr %r121, ptr %r124, i64 %r125)
  store ptr %r126, ptr %r97
  %r127 = load ptr, ptr %r101
  %r128 = load ptr, ptr %r111
  %r129 = getelementptr inbounds i8, ptr %r128, i64 32
  %r130 = load ptr, ptr %r129
  call void @bs_inc_rc(ptr %r130)
  %r131 = ptrtoint ptr %r130 to i64
  %r132 = call ptr @bs_list_push(ptr %r127, i64 %r131)
  store ptr %r132, ptr %r101
  store i64 0, ptr %r120
  br label %if_x_33
if_e_32:
  %r133 = load ptr, ptr %r99
  %r134 = load ptr, ptr %r111
  %r135 = getelementptr inbounds i8, ptr %r134, i64 32
  %r136 = load ptr, ptr %r135
  call void @bs_inc_rc(ptr %r136)
  %r137 = ptrtoint ptr %r136 to i64
  %r138 = call ptr @bs_list_push(ptr %r133, i64 %r137)
  store ptr %r138, ptr %r99
  store i64 0, ptr %r120
  br label %if_x_33
if_x_33:
  %r139 = load i64, ptr %r120
  br label %f_s_29
f_s_29:
  %r140 = add i64 %r112, 1
  store i64 %r140, ptr %r110
  br label %f_c_27
f_e_30:
  %r141 = load ptr, ptr %r95
  %r142 = getelementptr inbounds i8, ptr %r141, i64 48
  %r143 = load ptr, ptr %r142
  %r144 = getelementptr inbounds i8, ptr %r143, i64 12
  %r145 = load i32, ptr %r144
  %r146 = zext i32 %r145 to i64
  %r147 = getelementptr inbounds i8, ptr %r143, i64 24
  %r148 = load ptr, ptr %r147
  store i64 0, ptr %r149
  br label %f_c_34
f_c_34:
  %r151 = load i64, ptr %r149
  %r152 = icmp slt i64 %r151, %r146
  br i1 %r152, label %f_b_35, label %f_e_37
f_b_35:
  %r153 = getelementptr inbounds i64, ptr %r148, i64 %r151
  %r154 = load i64, ptr %r153
  %r155 = inttoptr i64 %r154 to ptr
  store ptr %r155, ptr %r150
  %r156 = load ptr, ptr %r150
  %r157 = getelementptr inbounds i8, ptr %r156, i64 16
  %r158 = load i1, ptr %r157
  store i64 0, ptr %r159
  br i1 %r158, label %if_t_38, label %if_e_39
if_t_38:
  %r160 = load ptr, ptr %r101
  %r161 = load ptr, ptr %r150
  %r162 = getelementptr inbounds i8, ptr %r161, i64 24
  %r163 = load ptr, ptr %r162
  call void @bs_inc_rc(ptr %r163)
  %r164 = ptrtoint ptr %r163 to i64
  %r165 = call ptr @bs_list_push(ptr %r160, i64 %r164)
  store ptr %r165, ptr %r101
  store i64 0, ptr %r159
  br label %if_x_40
if_e_39:
  br label %if_x_40
if_x_40:
  %r166 = load i64, ptr %r159
  br label %f_s_36
f_s_36:
  %r167 = add i64 %r151, 1
  store i64 %r167, ptr %r149
  br label %f_c_34
f_e_37:
  %r168 = load ptr, ptr %r95
  %r169 = getelementptr inbounds i8, ptr %r168, i64 56
  %r170 = load ptr, ptr %r169
  %r171 = getelementptr inbounds i8, ptr %r170, i64 12
  %r172 = load i32, ptr %r171
  %r173 = zext i32 %r172 to i64
  %r174 = getelementptr inbounds i8, ptr %r170, i64 24
  %r175 = load ptr, ptr %r174
  store i64 0, ptr %r176
  br label %f_c_41
f_c_41:
  %r178 = load i64, ptr %r176
  %r179 = icmp slt i64 %r178, %r173
  br i1 %r179, label %f_b_42, label %f_e_44
f_b_42:
  %r180 = getelementptr inbounds i64, ptr %r175, i64 %r178
  %r181 = load i64, ptr %r180
  %r182 = inttoptr i64 %r181 to ptr
  store ptr %r182, ptr %r177
  %r183 = load ptr, ptr %r177
  %r184 = getelementptr inbounds i8, ptr %r183, i64 16
  %r185 = load i1, ptr %r184
  store i64 0, ptr %r186
  br i1 %r185, label %if_t_45, label %if_e_46
if_t_45:
  %r187 = load ptr, ptr %r101
  %r188 = load ptr, ptr %r177
  %r189 = getelementptr inbounds i8, ptr %r188, i64 24
  %r190 = load ptr, ptr %r189
  call void @bs_inc_rc(ptr %r190)
  %r191 = ptrtoint ptr %r190 to i64
  %r192 = call ptr @bs_list_push(ptr %r187, i64 %r191)
  store ptr %r192, ptr %r101
  store i64 0, ptr %r186
  br label %if_x_47
if_e_46:
  br label %if_x_47
if_x_47:
  %r193 = load i64, ptr %r186
  br label %f_s_43
f_s_43:
  %r194 = add i64 %r178, 1
  store i64 %r194, ptr %r176
  br label %f_c_41
f_e_44:
  %r195 = load ptr, ptr %r31
  %r196 = load ptr, ptr %r41
  %r197 = load ptr, ptr %r101
  call void @bs_inc_rc(ptr %r197)
  %r198 = ptrtoint ptr %r197 to i64
  %r199 = call ptr @bs_map_set_mut(ptr %r195, ptr %r196, i64 %r198)
  store ptr %r199, ptr %r31
  %r200 = load ptr, ptr %r74
  %r201 = getelementptr inbounds i8, ptr %r200, i64 12
  %r202 = load i32, ptr %r201
  %r203 = zext i32 %r202 to i64
  %r204 = getelementptr inbounds i8, ptr %r200, i64 24
  %r205 = load ptr, ptr %r204
  store i64 0, ptr %r206
  br label %f_c_48
f_c_48:
  %r208 = load i64, ptr %r206
  %r209 = icmp slt i64 %r208, %r203
  br i1 %r209, label %f_b_49, label %f_e_51
f_b_49:
  %r210 = getelementptr inbounds i64, ptr %r205, i64 %r208
  %r211 = load i64, ptr %r210
  %r212 = inttoptr i64 %r211 to ptr
  store ptr %r212, ptr %r207
  %r213 = load ptr, ptr %r97
  %r214 = load ptr, ptr %r207
  %r215 = getelementptr inbounds i8, ptr %r214, i64 24
  %r216 = load ptr, ptr %r215
  %r217 = call i8 @bs_map_has(ptr %r213, ptr %r216)
  %r218 = icmp ne i8 %r217, 0
  %r220 = xor i1 %r218, true
  store i64 0, ptr %r221
  br i1 %r220, label %if_t_52, label %if_e_53
if_t_52:
  %r222 = load ptr, ptr %r33
  %r223 = load ptr, ptr %r41
  %r224 = call ptr @bs_str_concat(ptr @.str_184, ptr %r223)
  %r225 = call ptr @bs_str_concat(ptr %r224, ptr @.str_185)
  %r226 = load ptr, ptr %r207
  %r227 = getelementptr inbounds i8, ptr %r226, i64 24
  %r228 = load ptr, ptr %r227
  %r229 = call ptr @bs_str_concat(ptr %r225, ptr %r228)
  %r230 = call ptr @bs_str_concat(ptr %r229, ptr @.str_186)
  call void @bs_inc_rc(ptr %r230)
  %r231 = ptrtoint ptr %r230 to i64
  %r232 = call ptr @bs_list_push(ptr %r222, i64 %r231)
  store ptr %r232, ptr %r33
  store i64 0, ptr %r221
  br label %if_x_54
if_e_53:
  br label %if_x_54
if_x_54:
  %r233 = load i64, ptr %r221
  %r234 = load ptr, ptr %r99
  %r235 = getelementptr inbounds i8, ptr %r234, i64 12
  %r236 = load i32, ptr %r235
  %r237 = zext i32 %r236 to i64
  %r238 = getelementptr inbounds i8, ptr %r234, i64 24
  %r239 = load ptr, ptr %r238
  store i64 0, ptr %r240
  br label %f_c_55
f_c_55:
  %r242 = load i64, ptr %r240
  %r243 = icmp slt i64 %r242, %r237
  br i1 %r243, label %f_b_56, label %f_e_58
f_b_56:
  %r244 = getelementptr inbounds i64, ptr %r239, i64 %r242
  %r245 = load i64, ptr %r244
  %r246 = inttoptr i64 %r245 to ptr
  store ptr %r246, ptr %r241
  %r248 = load ptr, ptr %r207
  %r249 = getelementptr inbounds i8, ptr %r248, i64 32
  %r250 = load ptr, ptr %r249
  %r251 = load ptr, ptr %r241
  %r252 = call i1 @bs_fn_boundaries_main_bs_expr_calls_ident(ptr %r250, ptr %r251)
  store i1 %r252, ptr %r247
  br i1 %r252, label %sc_end_60, label %sc_rhs_59
sc_rhs_59:
  %r253 = load ptr, ptr %r207
  %r254 = getelementptr inbounds i8, ptr %r253, i64 40
  %r255 = load ptr, ptr %r254
  %r256 = load ptr, ptr %r241
  %r257 = call i1 @bs_fn_boundaries_main_bs_expr_calls_ident(ptr %r255, ptr %r256)
  store i1 %r257, ptr %r247
  br label %sc_end_60
sc_end_60:
  %r258 = load i1, ptr %r247
  store i64 0, ptr %r259
  br i1 %r258, label %if_t_61, label %if_e_62
if_t_61:
  %r260 = load ptr, ptr %r33
  %r261 = load ptr, ptr %r41
  %r262 = call ptr @bs_str_concat(ptr @.str_187, ptr %r261)
  %r263 = call ptr @bs_str_concat(ptr %r262, ptr @.str_185)
  %r264 = load ptr, ptr %r207
  %r265 = getelementptr inbounds i8, ptr %r264, i64 24
  %r266 = load ptr, ptr %r265
  %r267 = call ptr @bs_str_concat(ptr %r263, ptr %r266)
  %r268 = call ptr @bs_str_concat(ptr %r267, ptr @.str_188)
  %r269 = load ptr, ptr %r241
  %r270 = call ptr @bs_str_concat(ptr %r268, ptr %r269)
  %r271 = call ptr @bs_str_concat(ptr %r270, ptr @.str_189)
  call void @bs_inc_rc(ptr %r271)
  %r272 = ptrtoint ptr %r271 to i64
  %r273 = call ptr @bs_list_push(ptr %r260, i64 %r272)
  store ptr %r273, ptr %r33
  store i64 0, ptr %r259
  br label %if_x_63
if_e_62:
  br label %if_x_63
if_x_63:
  %r274 = load i64, ptr %r259
  br label %f_s_57
f_s_57:
  %r275 = add i64 %r242, 1
  store i64 %r275, ptr %r240
  br label %f_c_55
f_e_58:
  %r276 = load ptr, ptr %r27
  %r277 = load ptr, ptr %r207
  call void @bs_inc_rc(ptr %r277)
  %r278 = ptrtoint ptr %r277 to i64
  %r279 = call ptr @bs_list_push(ptr %r276, i64 %r278)
  store ptr %r279, ptr %r27
  br label %f_s_50
f_s_50:
  %r280 = add i64 %r208, 1
  store i64 %r280, ptr %r206
  br label %f_c_48
f_e_51:
  %r281 = load ptr, ptr %r78
  %r282 = getelementptr inbounds i8, ptr %r281, i64 12
  %r283 = load i32, ptr %r282
  %r284 = zext i32 %r283 to i64
  %r285 = getelementptr inbounds i8, ptr %r281, i64 24
  %r286 = load ptr, ptr %r285
  store i64 0, ptr %r287
  br label %f_c_64
f_c_64:
  %r289 = load i64, ptr %r287
  %r290 = icmp slt i64 %r289, %r284
  br i1 %r290, label %f_b_65, label %f_e_67
f_b_65:
  %r291 = getelementptr inbounds i64, ptr %r286, i64 %r289
  %r292 = load i64, ptr %r291
  %r293 = inttoptr i64 %r292 to ptr
  store ptr %r293, ptr %r288
  %r294 = load ptr, ptr %r288
  %r295 = getelementptr inbounds i8, ptr %r294, i64 32
  %r296 = load ptr, ptr %r295
  %r297 = getelementptr inbounds i8, ptr %r296, i64 12
  %r298 = load i32, ptr %r297
  %r299 = zext i32 %r298 to i64
  %r300 = getelementptr inbounds i8, ptr %r296, i64 24
  %r301 = load ptr, ptr %r300
  store i64 0, ptr %r302
  br label %f_c_68
f_c_68:
  %r304 = load i64, ptr %r302
  %r305 = icmp slt i64 %r304, %r299
  br i1 %r305, label %f_b_69, label %f_e_71
f_b_69:
  %r306 = getelementptr inbounds i64, ptr %r301, i64 %r304
  %r307 = load i64, ptr %r306
  %r308 = inttoptr i64 %r307 to ptr
  store ptr %r308, ptr %r303
  %r309 = load ptr, ptr %r99
  %r310 = getelementptr inbounds i8, ptr %r309, i64 12
  %r311 = load i32, ptr %r310
  %r312 = zext i32 %r311 to i64
  %r313 = getelementptr inbounds i8, ptr %r309, i64 24
  %r314 = load ptr, ptr %r313
  store i64 0, ptr %r315
  br label %f_c_72
f_c_72:
  %r317 = load i64, ptr %r315
  %r318 = icmp slt i64 %r317, %r312
  br i1 %r318, label %f_b_73, label %f_e_75
f_b_73:
  %r319 = getelementptr inbounds i64, ptr %r314, i64 %r317
  %r320 = load i64, ptr %r319
  %r321 = inttoptr i64 %r320 to ptr
  store ptr %r321, ptr %r316
  %r322 = load ptr, ptr %r303
  %r323 = load ptr, ptr %r316
  %r324 = call i1 @bs_fn_boundaries_main_bs_expr_calls_ident(ptr %r322, ptr %r323)
  store i64 0, ptr %r325
  br i1 %r324, label %if_t_76, label %if_e_77
if_t_76:
  %r326 = load ptr, ptr %r33
  %r327 = load ptr, ptr %r41
  %r328 = call ptr @bs_str_concat(ptr @.str_187, ptr %r327)
  %r329 = call ptr @bs_str_concat(ptr %r328, ptr @.str_190)
  %r330 = load ptr, ptr %r288
  %r331 = getelementptr inbounds i8, ptr %r330, i64 24
  %r332 = load ptr, ptr %r331
  %r333 = call ptr @bs_str_concat(ptr %r329, ptr %r332)
  %r334 = call ptr @bs_str_concat(ptr %r333, ptr @.str_191)
  %r335 = load ptr, ptr %r316
  %r336 = call ptr @bs_str_concat(ptr %r334, ptr %r335)
  %r337 = call ptr @bs_str_concat(ptr %r336, ptr @.str_189)
  call void @bs_inc_rc(ptr %r337)
  %r338 = ptrtoint ptr %r337 to i64
  %r339 = call ptr @bs_list_push(ptr %r326, i64 %r338)
  store ptr %r339, ptr %r33
  store i64 0, ptr %r325
  br label %if_x_78
if_e_77:
  br label %if_x_78
if_x_78:
  %r340 = load i64, ptr %r325
  br label %f_s_74
f_s_74:
  %r341 = add i64 %r317, 1
  store i64 %r341, ptr %r315
  br label %f_c_72
f_e_75:
  br label %f_s_70
f_s_70:
  %r342 = add i64 %r304, 1
  store i64 %r342, ptr %r302
  br label %f_c_68
f_e_71:
  %r343 = load ptr, ptr %r29
  %r344 = load ptr, ptr %r288
  call void @bs_inc_rc(ptr %r344)
  %r345 = ptrtoint ptr %r344 to i64
  %r346 = call ptr @bs_list_push(ptr %r343, i64 %r345)
  store ptr %r346, ptr %r29
  br label %f_s_66
f_s_66:
  %r347 = add i64 %r289, 1
  store i64 %r347, ptr %r287
  br label %f_c_64
f_e_67:
  %r348 = load ptr, ptr %r101
  call void @bs_dec_rc(ptr %r348)
  %r349 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r349)
  %r350 = load ptr, ptr %r97
  call void @bs_dec_rc(ptr %r350)
  %r351 = load ptr, ptr %r95
  call void @bs_dec_rc(ptr %r351)
  store i64 0, ptr %r91
  br label %if_x_26
if_e_25:
  br label %if_x_26
if_x_26:
  %r352 = load i64, ptr %r91
  %r353 = load ptr, ptr %r78
  call void @bs_dec_rc(ptr %r353)
  %r354 = load ptr, ptr %r74
  call void @bs_dec_rc(ptr %r354)
  %r355 = load ptr, ptr %r70
  call void @bs_dec_rc(ptr %r355)
  br label %f_s_12
f_s_12:
  %r356 = add i64 %r42, 1
  store i64 %r356, ptr %r40
  br label %f_c_10
f_e_13:
  %r357 = load ptr, ptr %r33
  %r358 = getelementptr inbounds i8, ptr %r357, i64 12
  %r359 = load i32, ptr %r358
  %r360 = zext i32 %r359 to i64
  %r361 = icmp sgt i64 %r360, 0
  store i64 0, ptr %r362
  br i1 %r361, label %if_t_79, label %if_e_80
if_t_79:
  %r363 = load ptr, ptr %r33
  %r364 = getelementptr inbounds i8, ptr %r363, i64 12
  %r365 = load i32, ptr %r364
  %r366 = zext i32 %r365 to i64
  %r367 = getelementptr inbounds i8, ptr %r363, i64 24
  %r368 = load ptr, ptr %r367
  store i64 0, ptr %r369
  br label %f_c_82
f_c_82:
  %r371 = load i64, ptr %r369
  %r372 = icmp slt i64 %r371, %r366
  br i1 %r372, label %f_b_83, label %f_e_85
f_b_83:
  %r373 = getelementptr inbounds i64, ptr %r368, i64 %r371
  %r374 = load i64, ptr %r373
  %r375 = inttoptr i64 %r374 to ptr
  store ptr %r375, ptr %r370
  %r376 = load ptr, ptr %r370
  call void @bs_cli_print(ptr %r376)
  br label %f_s_84
f_s_84:
  %r377 = add i64 %r371, 1
  store i64 %r377, ptr %r369
  br label %f_c_82
f_e_85:
  %r378 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r378)
  %r379 = load ptr, ptr %r31
  call void @bs_dec_rc(ptr %r379)
  %r380 = load ptr, ptr %r29
  call void @bs_dec_rc(ptr %r380)
  %r381 = load ptr, ptr %r27
  call void @bs_dec_rc(ptr %r381)
  %r382 = load ptr, ptr %r9
  call void @bs_dec_rc(ptr %r382)
  %r383 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r383)
  ret i64 1
if_e_80:
  br label %if_x_81
if_x_81:
  %r384 = load i64, ptr %r362
  %r386 = load ptr, ptr %r27
  %r387 = getelementptr inbounds i8, ptr %r386, i64 12
  %r388 = load i32, ptr %r387
  %r389 = zext i32 %r388 to i64
  %r390 = icmp eq i64 %r389, 0
  store i1 %r390, ptr %r385
  br i1 %r390, label %sc_rhs_86, label %sc_end_87
sc_rhs_86:
  %r391 = load ptr, ptr %r29
  %r392 = getelementptr inbounds i8, ptr %r391, i64 12
  %r393 = load i32, ptr %r392
  %r394 = zext i32 %r393 to i64
  %r395 = icmp eq i64 %r394, 0
  store i1 %r395, ptr %r385
  br label %sc_end_87
sc_end_87:
  %r396 = load i1, ptr %r385
  store i64 0, ptr %r397
  br i1 %r396, label %if_t_88, label %if_e_89
if_t_88:
  %r398 = load i1, ptr %r3
  store i64 0, ptr %r399
  br i1 %r398, label %if_t_91, label %if_e_92
if_t_91:
  call void @bs_cli_print(ptr @.str_192)
  store i64 0, ptr %r399
  br label %if_x_93
if_e_92:
  call void @bs_cli_print(ptr @.str_193)
  store i64 0, ptr %r399
  br label %if_x_93
if_x_93:
  %r400 = load i64, ptr %r399
  %r401 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r401)
  %r402 = load ptr, ptr %r31
  call void @bs_dec_rc(ptr %r402)
  %r403 = load ptr, ptr %r29
  call void @bs_dec_rc(ptr %r403)
  %r404 = load ptr, ptr %r27
  call void @bs_dec_rc(ptr %r404)
  %r405 = load ptr, ptr %r9
  call void @bs_dec_rc(ptr %r405)
  %r406 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r406)
  ret i64 0
if_e_89:
  br label %if_x_90
if_x_90:
  %r407 = load i64, ptr %r397
  %r408 = load ptr, ptr %r27
  %r409 = load ptr, ptr %r29
  %r410 = load ptr, ptr %r31
  %r411 = load ptr, ptr %r2
  %r412 = load i1, ptr %r3
  %r413 = call ptr @bs_fn_core_test_gen_bs_generate_test_harness_ex(ptr %r408, ptr %r409, ptr %r410, ptr %r411, i1 %r412)
  store ptr %r413, ptr %r414
  %r415 = load ptr, ptr %r1
  %r416 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r415, ptr @.str_194)
  store ptr %r416, ptr %r417
  %r418 = load ptr, ptr %r1
  %r419 = load ptr, ptr %r417
  %r420 = load ptr, ptr %r414
  %r421 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r418, ptr %r419, ptr @.str_195, i1 false, i1 false, i1 false, ptr @.str_196, ptr %r420)
  store i64 %r421, ptr %r422
  %r423 = load i64, ptr %r422
  %r424 = icmp ne i64 %r423, 0
  store i64 0, ptr %r425
  br i1 %r424, label %if_t_94, label %if_e_95
if_t_94:
  %r426 = load i64, ptr %r422
  %r427 = load ptr, ptr %r417
  call void @bs_dec_rc(ptr %r427)
  %r428 = load ptr, ptr %r414
  call void @bs_dec_rc(ptr %r428)
  %r429 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r429)
  %r430 = load ptr, ptr %r31
  call void @bs_dec_rc(ptr %r430)
  %r431 = load ptr, ptr %r29
  call void @bs_dec_rc(ptr %r431)
  %r432 = load ptr, ptr %r27
  call void @bs_dec_rc(ptr %r432)
  %r433 = load ptr, ptr %r9
  call void @bs_dec_rc(ptr %r433)
  %r434 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r434)
  ret i64 %r426
if_e_95:
  br label %if_x_96
if_x_96:
  %r435 = load i64, ptr %r425
  %r436 = load ptr, ptr %r417
  %r437 = call ptr @bs_list_alloc(i64 0)
  %r438 = call ptr @bs_proc_exec(ptr %r436, ptr %r437)
  store i64 0, ptr %r439
  %r440 = getelementptr inbounds i8, ptr %r438, i64 16
  %r441 = load i64, ptr %r440
  %r442 = icmp eq i64 %r441, 1
  br i1 %r442, label %m_arm_98, label %m_next_99
m_arm_98:
  %r443 = getelementptr inbounds i8, ptr %r438, i64 24
  %r444 = load i64, ptr %r443
  %r446 = inttoptr i64 %r444 to ptr
  store ptr %r446, ptr %r445
  store i64 0, ptr %r447
  br i1 true, label %if_t_100, label %if_e_101
if_t_100:
  %r448 = load ptr, ptr %r445
  %r449 = call ptr @bs_str_trim(ptr %r448)
  store ptr %r449, ptr %r450
  %r451 = load ptr, ptr %r450
  %r452 = call i8 @bs_str_eq(ptr %r451, ptr @.str_4)
  %r453 = icmp ne i8 %r452, 0
  %r454 = xor i1 %r453, true
  store i64 0, ptr %r455
  br i1 %r454, label %if_t_103, label %if_e_104
if_t_103:
  %r456 = load ptr, ptr %r450
  call void @bs_cli_print(ptr %r456)
  store i64 0, ptr %r455
  br label %if_x_105
if_e_104:
  br label %if_x_105
if_x_105:
  %r457 = load i64, ptr %r455
  %r458 = load ptr, ptr %r2
  %r459 = call i8 @bs_str_eq(ptr %r458, ptr @.str_4)
  %r460 = icmp ne i8 %r459, 0
  store i64 0, ptr %r461
  br i1 %r460, label %if_t_106, label %if_e_107
if_t_106:
  %r462 = load ptr, ptr %r1
  %r463 = load ptr, ptr %r7
  %r464 = call i64 @bs_fn_boundaries_main_bs_save_test_hashes(ptr %r462, ptr %r463)
  store i64 %r464, ptr %r461
  br label %if_x_108
if_e_107:
  br label %if_x_108
if_x_108:
  %r465 = load i64, ptr %r461
  %r466 = load ptr, ptr %r450
  call void @bs_dec_rc(ptr %r466)
  %r467 = load ptr, ptr %r417
  call void @bs_dec_rc(ptr %r467)
  %r468 = load ptr, ptr %r414
  call void @bs_dec_rc(ptr %r468)
  %r469 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r469)
  %r470 = load ptr, ptr %r31
  call void @bs_dec_rc(ptr %r470)
  %r471 = load ptr, ptr %r29
  call void @bs_dec_rc(ptr %r471)
  %r472 = load ptr, ptr %r27
  call void @bs_dec_rc(ptr %r472)
  %r473 = load ptr, ptr %r9
  call void @bs_dec_rc(ptr %r473)
  %r474 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r474)
  ret i64 0
if_e_101:
  br label %if_x_102
if_x_102:
  %r475 = load i64, ptr %r447
  store i64 %r475, ptr %r439
  br label %m_end_97
m_next_99:
  %r476 = getelementptr inbounds i8, ptr %r438, i64 16
  %r477 = load i64, ptr %r476
  %r478 = icmp eq i64 %r477, 0
  br i1 %r478, label %m_arm_109, label %m_next_110
m_arm_109:
  %r479 = getelementptr inbounds i8, ptr %r438, i64 24
  %r480 = load i64, ptr %r479
  %r482 = inttoptr i64 %r480 to ptr
  store ptr %r482, ptr %r481
  store i64 0, ptr %r483
  br i1 true, label %if_t_111, label %if_e_112
if_t_111:
  %r484 = load ptr, ptr %r481
  call void @bs_cli_print(ptr %r484)
  %r485 = load ptr, ptr %r417
  call void @bs_dec_rc(ptr %r485)
  %r486 = load ptr, ptr %r414
  call void @bs_dec_rc(ptr %r486)
  %r487 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r487)
  %r488 = load ptr, ptr %r31
  call void @bs_dec_rc(ptr %r488)
  %r489 = load ptr, ptr %r29
  call void @bs_dec_rc(ptr %r489)
  %r490 = load ptr, ptr %r27
  call void @bs_dec_rc(ptr %r490)
  %r491 = load ptr, ptr %r9
  call void @bs_dec_rc(ptr %r491)
  %r492 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r492)
  ret i64 1
if_e_112:
  br label %if_x_113
if_x_113:
  %r493 = load i64, ptr %r483
  store i64 %r493, ptr %r439
  br label %m_end_97
m_next_110:
  br label %m_end_97
m_end_97:
  %r494 = load i64, ptr %r439
  %r495 = load ptr, ptr %r417
  call void @bs_dec_rc(ptr %r495)
  %r496 = load ptr, ptr %r414
  call void @bs_dec_rc(ptr %r496)
  %r497 = load ptr, ptr %r33
  call void @bs_dec_rc(ptr %r497)
  %r498 = load ptr, ptr %r31
  call void @bs_dec_rc(ptr %r498)
  %r499 = load ptr, ptr %r29
  call void @bs_dec_rc(ptr %r499)
  %r500 = load ptr, ptr %r27
  call void @bs_dec_rc(ptr %r500)
  %r501 = load ptr, ptr %r9
  call void @bs_dec_rc(ptr %r501)
  %r502 = load ptr, ptr %r7
  call void @bs_dec_rc(ptr %r502)
  ret i64 %r494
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
  %r10 = call ptr @bs_str_concat(ptr %r9, ptr @.str_197)
  %r11 = call ptr @bs_fs_mkdir(ptr %r10)
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r1
  %r14 = call ptr @bs_str_concat(ptr %r13, ptr @.str_198)
  %r15 = load ptr, ptr %r1
  %r16 = call ptr @bs_fn_core_editor_bs_scaffold_toml(ptr %r15)
  %r17 = call ptr @bs_fs_write(ptr %r14, ptr %r16)
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r1
  %r20 = call ptr @bs_str_concat(ptr %r19, ptr @.str_199)
  %r21 = call ptr @bs_fn_core_editor_bs_scaffold_core_bs()
  %r22 = call ptr @bs_fs_write(ptr %r20, ptr %r21)
  store ptr %r22, ptr %r23
  %r24 = load ptr, ptr %r1
  %r25 = call ptr @bs_str_concat(ptr %r24, ptr @.str_200)
  %r26 = call ptr @bs_fn_core_editor_bs_scaffold_main_bs()
  %r27 = call ptr @bs_fs_write(ptr %r25, ptr %r26)
  store ptr %r27, ptr %r28
  %r29 = load ptr, ptr %r1
  %r30 = call ptr @bs_str_concat(ptr @.str_201, ptr %r29)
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
  %r29 = call i8 @bs_str_eq(ptr %r28, ptr @.str_202)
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
  %r63 = call i8 @bs_str_eq(ptr %r62, ptr @.str_203)
  %r64 = icmp ne i8 %r63, 0
  store i64 0, ptr %r65
  br i1 %r64, label %if_t_8, label %if_e_9
if_t_8:
  %r66 = load ptr, ptr %r20
  %r67 = getelementptr inbounds i8, ptr %r66, i64 24
  %r68 = load ptr, ptr %r67
  %r69 = call ptr @bs_str_split(ptr %r68, ptr @.str_185)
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
  %r137 = call i8 @bs_str_eq(ptr %r136, ptr @.str_204)
  %r138 = icmp ne i8 %r137, 0
  store i64 0, ptr %r139
  br i1 %r138, label %if_t_17, label %if_e_18
if_t_17:
  %r140 = load ptr, ptr %r20
  %r141 = getelementptr inbounds i8, ptr %r140, i64 24
  %r142 = load ptr, ptr %r141
  %r143 = call ptr @bs_str_split(ptr %r142, ptr @.str_185)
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
  %r233 = call i8 @bs_str_eq(ptr %r232, ptr @.str_205)
  %r234 = icmp ne i8 %r233, 0
  store i64 0, ptr %r235
  br i1 %r234, label %if_t_33, label %if_e_34
if_t_33:
  %r236 = load ptr, ptr %r20
  %r237 = getelementptr inbounds i8, ptr %r236, i64 24
  %r238 = load ptr, ptr %r237
  %r239 = call ptr @bs_str_split(ptr %r238, ptr @.str_185)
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
  %r332 = call ptr @bs_str_concat(ptr @.str_206, ptr %r331)
  %r333 = call ptr @bs_str_concat(ptr %r332, ptr @.str_207)
  %r334 = load ptr, ptr %r321
  %r335 = getelementptr inbounds i8, ptr %r334, i64 12
  %r336 = load i32, ptr %r335
  %r337 = zext i32 %r336 to i64
  %r338 = call ptr @bs_int_to_str(i64 %r337)
  %r339 = call ptr @bs_str_concat(ptr %r333, ptr %r338)
  %r340 = call ptr @bs_str_concat(ptr %r339, ptr @.str_144)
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
  %r355 = call ptr @bs_str_concat(ptr @.str_124, ptr %r354)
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
  %r367 = call i64 @bs_fn_boundaries_main_bs_run_native_tests(ptr %r365, ptr @.str_4, i1 %r366, i1 false)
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
  %r386 = call ptr @bs_str_concat(ptr @.str_208, ptr %r385)
  %r387 = call ptr @bs_str_concat(ptr %r386, ptr @.str_209)
  %r388 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r382, ptr %r387)
  store ptr %r388, ptr %r389
  %r390 = load ptr, ptr %r1
  %r391 = load ptr, ptr %r314
  %r392 = load ptr, ptr %r317
  %r393 = load ptr, ptr %r389
  %r394 = call i64 @bs_fn_boundaries_main_bs_build_project_with_mods(ptr %r390, ptr %r391, ptr %r392, ptr %r393, ptr @.str_210, i1 false, i1 false, i1 false, ptr @.str_4, ptr @.str_4)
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
  %r427 = call ptr @bs_str_concat(ptr @.str_211, ptr %r426)
  %r428 = call ptr @bs_str_concat(ptr %r427, ptr @.str_212)
  %r429 = load ptr, ptr %r424
  %r430 = call ptr @bs_str_concat(ptr %r428, ptr %r429)
  %r431 = call ptr @bs_str_concat(ptr %r430, ptr @.str_213)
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
  %r453 = call ptr @bs_str_concat(ptr @.str_214, ptr %r452)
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
  %r469 = call ptr @bs_str_concat(ptr @.str_211, ptr %r468)
  %r470 = call ptr @bs_str_concat(ptr %r469, ptr @.str_144)
  call void @bs_cli_print(ptr %r470)
  store i64 0, ptr %r466
  br label %if_x_80
if_e_79:
  %r471 = load i64, ptr %r9
  %r472 = call ptr @bs_int_to_str(i64 %r471)
  %r473 = call ptr @bs_str_concat(ptr @.str_215, ptr %r472)
  %r474 = call ptr @bs_str_concat(ptr %r473, ptr @.str_216)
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
  %r4 = call ptr @bs_str_concat(ptr @.str_217, ptr %r3)
  %r5 = call ptr @bs_str_concat(ptr %r4, ptr @.str_218)
  call void @bs_cli_print(ptr %r5)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_219)
  call void @bs_cli_print(ptr @.str_220)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_221)
  call void @bs_cli_print(ptr @.str_222)
  call void @bs_cli_print(ptr @.str_223)
  call void @bs_cli_print(ptr @.str_224)
  call void @bs_cli_print(ptr @.str_225)
  call void @bs_cli_print(ptr @.str_226)
  call void @bs_cli_print(ptr @.str_227)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_228)
  call void @bs_cli_print(ptr @.str_229)
  call void @bs_cli_print(ptr @.str_230)
  call void @bs_cli_print(ptr @.str_231)
  call void @bs_cli_print(ptr @.str_232)
  call void @bs_cli_print(ptr @.str_233)
  call void @bs_cli_print(ptr @.str_234)
  call void @bs_cli_print(ptr @.str_235)
  call void @bs_cli_print(ptr @.str_236)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_237)
  call void @bs_cli_print(ptr @.str_238)
  call void @bs_cli_print(ptr @.str_239)
  call void @bs_cli_print(ptr @.str_240)
  call void @bs_cli_print(ptr @.str_241)
  call void @bs_cli_print(ptr @.str_4)
  call void @bs_cli_print(ptr @.str_242)
  call void @bs_cli_print(ptr @.str_243)
  call void @bs_cli_print(ptr @.str_244)
  call void @bs_cli_print(ptr @.str_245)
  call void @bs_cli_print(ptr @.str_246)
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
  call void @bs_cli_print(ptr @.str_247)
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
  call void @bs_cli_print(ptr @.str_248)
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
  call void @bs_cli_print(ptr @.str_249)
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
  %r99 = call ptr @bs_str_concat(ptr @.str_250, ptr %r98)
  %r100 = call ptr @bs_str_concat(ptr %r99, ptr @.str_251)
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
  %r128 = call ptr @bs_str_concat(ptr @.str_250, ptr %r127)
  %r129 = call ptr @bs_str_concat(ptr %r128, ptr @.str_252)
  %r130 = load ptr, ptr %r116
  %r131 = call ptr @bs_str_concat(ptr %r129, ptr %r130)
  %r132 = call ptr @bs_str_concat(ptr %r131, ptr @.str_253)
  %r133 = load ptr, ptr %r81
  %r134 = getelementptr inbounds i8, ptr %r133, i64 40
  %r135 = load ptr, ptr %r134
  %r136 = call ptr @bs_str_concat(ptr %r132, ptr %r135)
  %r137 = call ptr @bs_str_concat(ptr %r136, ptr @.str_123)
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
  %r158 = call ptr @bs_str_concat(ptr @.str_254, ptr %r157)
  %r159 = call ptr @bs_str_concat(ptr %r158, ptr @.str_255)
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
  call void @bs_inc_rc(ptr @.str_256)
  %r169 = ptrtoint ptr @.str_256 to i64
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
  store ptr @.str_257, ptr %r185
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
  call void @bs_inc_rc(ptr @.str_258)
  %r202 = ptrtoint ptr @.str_258 to i64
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
  store ptr @.str_259, ptr %r185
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
  %r241 = call ptr @bs_str_concat(ptr %r240, ptr @.str_260)
  %r242 = load ptr, ptr %r179
  %r243 = getelementptr inbounds i8, ptr %r242, i64 24
  %r244 = load ptr, ptr %r243
  %r245 = call ptr @bs_str_concat(ptr %r241, ptr %r244)
  %r246 = call ptr @bs_str_concat(ptr %r245, ptr @.str_261)
  %r247 = load ptr, ptr %r185
  %r248 = call ptr @bs_str_concat(ptr %r246, ptr %r247)
  %r249 = call ptr @bs_str_concat(ptr %r248, ptr @.str_262)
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
  %r264 = call ptr @bs_str_concat(ptr @.str_263, ptr %r263)
  %r265 = call ptr @bs_str_concat(ptr %r264, ptr @.str_264)
  %r266 = load ptr, ptr %r179
  %r267 = getelementptr inbounds i8, ptr %r266, i64 32
  %r268 = load ptr, ptr %r267
  %r269 = call ptr @bs_str_concat(ptr %r265, ptr %r268)
  %r270 = call ptr @bs_str_concat(ptr %r269, ptr @.str_174)
  %r271 = load ptr, ptr %r185
  %r272 = call ptr @bs_str_concat(ptr %r270, ptr %r271)
  %r273 = call ptr @bs_str_concat(ptr %r272, ptr @.str_265)
  %r274 = load ptr, ptr %r260
  %r275 = call ptr @bs_str_concat(ptr %r273, ptr %r274)
  %r276 = call ptr @bs_str_concat(ptr %r275, ptr @.str_266)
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
  %r291 = call ptr @bs_str_concat(ptr @.str_267, ptr %r290)
  %r292 = call ptr @bs_str_concat(ptr %r291, ptr @.str_268)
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
  %r25 = call ptr @bs_str_concat(ptr @.str_269, ptr %r24)
  %r26 = call ptr @bs_str_concat(ptr %r25, ptr @.str_270)
  call void @bs_cli_print(ptr %r26)
  %r27 = load i1, ptr %r21
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_6, label %if_e_7
if_t_6:
  %r29 = call ptr @bs_list_alloc(i64 5)
  %r30 = getelementptr inbounds i8, ptr %r29, i64 24
  %r31 = load ptr, ptr %r30
  call void @bs_inc_rc(ptr @.str_272)
  %r32 = ptrtoint ptr @.str_272 to i64
  %r33 = getelementptr inbounds i64, ptr %r31, i64 0
  store i64 %r32, ptr %r33
  call void @bs_inc_rc(ptr @.str_273)
  %r34 = ptrtoint ptr @.str_273 to i64
  %r35 = getelementptr inbounds i64, ptr %r31, i64 1
  store i64 %r34, ptr %r35
  call void @bs_inc_rc(ptr @.str_274)
  %r36 = ptrtoint ptr @.str_274 to i64
  %r37 = getelementptr inbounds i64, ptr %r31, i64 2
  store i64 %r36, ptr %r37
  call void @bs_inc_rc(ptr @.str_275)
  %r38 = ptrtoint ptr @.str_275 to i64
  %r39 = getelementptr inbounds i64, ptr %r31, i64 3
  store i64 %r38, ptr %r39
  call void @bs_inc_rc(ptr @.str_276)
  %r40 = ptrtoint ptr @.str_276 to i64
  %r41 = getelementptr inbounds i64, ptr %r31, i64 4
  store i64 %r40, ptr %r41
  %r42 = call ptr @bs_proc_exec(ptr @.str_271, ptr %r29)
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
  call void @bs_inc_rc(ptr @.str_278)
  %r49 = ptrtoint ptr @.str_278 to i64
  %r50 = getelementptr inbounds i64, ptr %r46, i64 1
  store i64 %r49, ptr %r50
  %r51 = call ptr @bs_proc_exec(ptr @.str_277, ptr %r44)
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
  %r83 = call ptr @bs_str_concat(ptr @.str_279, ptr %r82)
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
  %r14 = alloca i1
  %r15 = alloca ptr
  %r16 = alloca ptr
  %r17 = alloca ptr
  %r19 = alloca ptr
  %r21 = alloca ptr
  %r22 = alloca i1
  %r23 = alloca i64
  %r37 = alloca ptr
  %r39 = alloca i64
  %r50 = alloca i64
  %r54 = alloca i1
  %r66 = alloca i64
  %r78 = alloca i1
  %r79 = alloca i1
  %r95 = alloca i64
  %r107 = alloca i1
  %r119 = alloca i64
  %r131 = alloca i1
  %r143 = alloca i64
  %r158 = alloca i64
  %r165 = alloca i64
  %r172 = alloca i64
  %r179 = alloca i64
  %r186 = alloca i64
  %r193 = alloca i64
  %r200 = alloca i64
  %r207 = alloca i64
  %r214 = alloca i64
  %r221 = alloca i64
  %r228 = alloca i64
  %r232 = alloca i1
  %r240 = alloca i64
  %r244 = alloca i1
  %r245 = alloca i1
  %r257 = alloca i64
  %r259 = alloca ptr
  %r269 = alloca i1
  %r277 = alloca i64
  %r296 = alloca i64
  %r307 = alloca ptr
  %r311 = alloca i64
  %r321 = alloca i64
  %r334 = alloca i64
  %r344 = alloca i64
  %r350 = alloca i64
  %r361 = alloca ptr
  %r373 = alloca i64
  %r380 = alloca ptr
  %r385 = alloca ptr
  %r388 = alloca ptr
  %r415 = alloca i64
  %r421 = alloca i64
  %r432 = alloca ptr
  %r440 = alloca ptr
  %r445 = alloca ptr
  %r448 = alloca ptr
  %r453 = alloca i64
  %r471 = alloca i64
  %r473 = alloca i64
  %r478 = alloca i64
  %r484 = alloca ptr
  %r494 = alloca ptr
  %r497 = alloca ptr
  %r498 = alloca i64
  %r505 = alloca i64
  %r506 = alloca ptr
  %r517 = alloca ptr
  %r523 = alloca i64
  %r528 = alloca ptr
  %r536 = alloca i64
  %r555 = alloca ptr
  %r558 = alloca ptr
  %r560 = alloca i64
  %r563 = alloca ptr
  %r580 = alloca i64
  %r583 = alloca ptr
  %r586 = alloca ptr
  %r593 = alloca ptr
  %r598 = alloca ptr
  %r601 = alloca ptr
  %r604 = alloca ptr
  %r608 = alloca ptr
  %r610 = alloca i64
  %r613 = alloca ptr
  %r631 = alloca i64
  %r638 = alloca i64
  %r639 = alloca ptr
  %r664 = alloca i64
  %r670 = alloca i64
  %r681 = alloca ptr
  %r684 = alloca ptr
  %r687 = alloca ptr
  %r692 = alloca ptr
  %r694 = alloca i64
  %r697 = alloca ptr
  %r716 = alloca i64
  %r722 = alloca i64
  %r733 = alloca ptr
  %r736 = alloca ptr
  %r740 = alloca ptr
  %r742 = alloca i64
  %r745 = alloca ptr
  %r763 = alloca i64
  %r769 = alloca i64
  %r780 = alloca ptr
  %r785 = alloca i64
  %r792 = alloca i64
  %r798 = alloca ptr
  %r811 = alloca ptr
  %r818 = alloca ptr
  %r834 = alloca i64
  %r840 = alloca i64
  %r851 = alloca ptr
  %r857 = alloca i64
  %r868 = alloca ptr
  %r875 = alloca ptr
  %r891 = alloca i64
  %r897 = alloca i64
  %r908 = alloca ptr
  %r911 = alloca ptr
  %r917 = alloca i64
  %r930 = alloca ptr
  %r933 = alloca ptr
  %r937 = alloca i64
  %r940 = alloca i64
  %r960 = alloca ptr
  %r978 = alloca i64
  %r983 = alloca i64
  %r989 = alloca ptr
  %r999 = alloca ptr
  %r1015 = alloca i64
  %r1018 = alloca ptr
  %r1019 = alloca i64
  %r1026 = alloca i64
  %r1027 = alloca ptr
  %r1036 = alloca ptr
  %r1042 = alloca ptr
  %r1047 = alloca ptr
  %r1050 = alloca ptr
  %r1056 = alloca i64
  %r1062 = alloca i64
  %r1066 = alloca ptr
  %r1074 = alloca i1
  %r1079 = alloca i64
  %r1102 = alloca i64
  %r1109 = alloca ptr
  %r1114 = alloca ptr
  %r1117 = alloca ptr
  %r1120 = alloca ptr
  %r1124 = alloca ptr
  %r1130 = alloca ptr
  %r1138 = alloca i64
  %r1144 = alloca i64
  %r1146 = alloca i64
  %r1167 = alloca ptr
  %r1170 = alloca ptr
  %r1176 = alloca ptr
  %r1179 = alloca ptr
  %r1181 = alloca ptr
  %r1188 = alloca i64
  %r1189 = alloca ptr
  %r1201 = alloca ptr
  %r1210 = alloca ptr
  %r1218 = alloca i64
  %r1231 = alloca ptr
  %r1237 = alloca i64
  %r1239 = alloca i64
  %r1253 = alloca i64
  %r1254 = alloca ptr
  %r1282 = alloca ptr
  %r1286 = alloca ptr
  %r1288 = alloca ptr
  %r1295 = alloca i64
  %r1296 = alloca ptr
  %r1322 = alloca ptr
  %r1327 = alloca i64
  %r1332 = alloca i64
  %r1334 = alloca i64
  %r1380 = alloca i64
  %r1386 = alloca i64
  %r1397 = alloca ptr
  %r1400 = alloca ptr
  %r1406 = alloca ptr
  %r1413 = alloca ptr
  %r1419 = alloca i64
  %r1422 = alloca ptr
  %r1428 = alloca ptr
  %r1432 = alloca ptr
  %r1440 = alloca ptr
  %r1445 = alloca i64
  %r1450 = alloca i64
  %r1452 = alloca i64
  %r1456 = alloca ptr
  %r1486 = alloca i64
  %r1487 = alloca ptr
  %r1509 = alloca i64
  %r1516 = alloca ptr
  %r1521 = alloca ptr
  %r1524 = alloca ptr
  %r1530 = alloca i64
  %r1548 = alloca ptr
  %r1551 = alloca ptr
  %r1556 = alloca i64
  %r1562 = alloca i64
  %r1570 = alloca i64
  %r1571 = alloca ptr
  %r1583 = alloca ptr
  %r1588 = alloca ptr
  %r1599 = alloca ptr
  %r1603 = alloca ptr
  %r1607 = alloca ptr
  %r1612 = alloca i64
  %r1615 = alloca i64
  %r1618 = alloca i64
  %r1624 = alloca i64
  %r1659 = alloca i64
  %r1665 = alloca i64
  %r1676 = alloca ptr
  %r1682 = alloca i64
  %r1694 = alloca ptr
  %r1700 = alloca ptr
  %r1707 = alloca ptr
  %r1710 = alloca ptr
  %r1713 = alloca ptr
  %r1720 = alloca i64
  %r1721 = alloca ptr
  %r1733 = alloca ptr
  %r1738 = alloca ptr
  %r1744 = alloca ptr
  %r1752 = alloca i64
  %r1775 = alloca i64
  %r1781 = alloca i64
  %r1792 = alloca ptr
  %r1798 = alloca i64
  %r1811 = alloca ptr
  %r1817 = alloca i64
  %r1828 = alloca ptr
  %r1834 = alloca ptr
  %r1841 = alloca ptr
  %r1847 = alloca i64
  %r1864 = alloca ptr
  %r1868 = alloca ptr
  %r1873 = alloca i64
  %r1901 = alloca i64
  %r1907 = alloca i64
  %r1918 = alloca ptr
  %r1933 = alloca i64
  %r1940 = alloca ptr
  %r1945 = alloca ptr
  %r1948 = alloca ptr
  %r1950 = alloca i64
  %r1955 = alloca ptr
  %r1960 = alloca i64
  %r1968 = alloca i64
  %r1990 = alloca ptr
  %r1996 = alloca i64
  %r2007 = alloca ptr
  %r2028 = alloca i64
  %r2035 = alloca ptr
  %r2040 = alloca ptr
  %r2043 = alloca ptr
  %r2051 = alloca ptr
  %r2056 = alloca i64
  %r2059 = alloca i64
  %r2072 = alloca i64
  %r2078 = alloca ptr
  %r2080 = alloca i64
  %r2083 = alloca ptr
  %r2088 = alloca i64
  %r2105 = alloca ptr
  %r2107 = alloca i64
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
  store i1 false, ptr %r14
  store ptr @.str_4, ptr %r15
  store ptr @.str_4, ptr %r16
  store ptr @.str_4, ptr %r17
  %r18 = call ptr @bs_list_alloc(i64 0)
  store ptr %r18, ptr %r19
  %r20 = call ptr @bs_list_alloc(i64 0)
  store ptr %r20, ptr %r21
  store i1 false, ptr %r22
  store i64 0, ptr %r23
  br label %w_c_1
w_c_1:
  %r24 = load i64, ptr %r23
  %r25 = load ptr, ptr %r2
  %r26 = getelementptr inbounds i8, ptr %r25, i64 12
  %r27 = load i32, ptr %r26
  %r28 = zext i32 %r27 to i64
  %r29 = icmp slt i64 %r24, %r28
  br i1 %r29, label %w_b_2, label %w_e_3
w_b_2:
  %r30 = load ptr, ptr %r2
  %r31 = load i64, ptr %r23
  %r32 = getelementptr inbounds i8, ptr %r30, i64 24
  %r33 = load ptr, ptr %r32
  %r34 = getelementptr inbounds i64, ptr %r33, i64 %r31
  %r35 = load i64, ptr %r34
  %r36 = inttoptr i64 %r35 to ptr
  store ptr %r36, ptr %r37
  call void @bs_inc_rc(ptr %r36)
  %r38 = load i1, ptr %r22
  store i64 0, ptr %r39
  br i1 %r38, label %if_t_4, label %if_e_5
if_t_4:
  %r40 = load ptr, ptr %r21
  %r41 = load ptr, ptr %r37
  call void @bs_inc_rc(ptr %r41)
  %r42 = ptrtoint ptr %r41 to i64
  %r43 = call ptr @bs_list_push(ptr %r40, i64 %r42)
  store ptr %r43, ptr %r21
  %r44 = load i64, ptr %r23
  %r45 = add i64 %r44, 1
  store i64 %r45, ptr %r23
  br label %w_c_1
if_e_5:
  br label %if_x_6
if_x_6:
  %r46 = load i64, ptr %r39
  %r47 = load ptr, ptr %r37
  %r48 = call i8 @bs_str_eq(ptr %r47, ptr @.str_280)
  %r49 = icmp ne i8 %r48, 0
  store i64 0, ptr %r50
  br i1 %r49, label %if_t_7, label %if_e_8
if_t_7:
  store i1 true, ptr %r22
  %r51 = load i64, ptr %r23
  %r52 = add i64 %r51, 1
  store i64 %r52, ptr %r23
  br label %w_c_1
if_e_8:
  br label %if_x_9
if_x_9:
  %r53 = load i64, ptr %r50
  %r55 = load ptr, ptr %r37
  %r56 = call i8 @bs_str_eq(ptr %r55, ptr @.str_281)
  %r57 = icmp ne i8 %r56, 0
  store i1 %r57, ptr %r54
  br i1 %r57, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r58 = load i64, ptr %r23
  %r59 = add i64 %r58, 1
  %r60 = load ptr, ptr %r2
  %r61 = getelementptr inbounds i8, ptr %r60, i64 12
  %r62 = load i32, ptr %r61
  %r63 = zext i32 %r62 to i64
  %r64 = icmp slt i64 %r59, %r63
  store i1 %r64, ptr %r54
  br label %sc_end_11
sc_end_11:
  %r65 = load i1, ptr %r54
  store i64 0, ptr %r66
  br i1 %r65, label %if_t_12, label %if_e_13
if_t_12:
  %r67 = load ptr, ptr %r2
  %r68 = load i64, ptr %r23
  %r69 = add i64 %r68, 1
  %r70 = getelementptr inbounds i8, ptr %r67, i64 24
  %r71 = load ptr, ptr %r70
  %r72 = getelementptr inbounds i64, ptr %r71, i64 %r69
  %r73 = load i64, ptr %r72
  %r74 = inttoptr i64 %r73 to ptr
  call void @bs_inc_rc(ptr %r74)
  store ptr %r74, ptr %r3
  %r75 = load i64, ptr %r23
  %r76 = add i64 %r75, 2
  store i64 %r76, ptr %r23
  br label %w_c_1
if_e_13:
  br label %if_x_14
if_x_14:
  %r77 = load i64, ptr %r66
  %r80 = load ptr, ptr %r37
  %r81 = call i8 @bs_str_eq(ptr %r80, ptr @.str_47)
  %r82 = icmp ne i8 %r81, 0
  store i1 %r82, ptr %r79
  br i1 %r82, label %sc_end_16, label %sc_rhs_15
sc_rhs_15:
  %r83 = load ptr, ptr %r37
  %r84 = call i8 @bs_str_eq(ptr %r83, ptr @.str_282)
  %r85 = icmp ne i8 %r84, 0
  store i1 %r85, ptr %r79
  br label %sc_end_16
sc_end_16:
  %r86 = load i1, ptr %r79
  store i1 %r86, ptr %r78
  br i1 %r86, label %sc_rhs_17, label %sc_end_18
sc_rhs_17:
  %r87 = load i64, ptr %r23
  %r88 = add i64 %r87, 1
  %r89 = load ptr, ptr %r2
  %r90 = getelementptr inbounds i8, ptr %r89, i64 12
  %r91 = load i32, ptr %r90
  %r92 = zext i32 %r91 to i64
  %r93 = icmp slt i64 %r88, %r92
  store i1 %r93, ptr %r78
  br label %sc_end_18
sc_end_18:
  %r94 = load i1, ptr %r78
  store i64 0, ptr %r95
  br i1 %r94, label %if_t_19, label %if_e_20
if_t_19:
  %r96 = load ptr, ptr %r2
  %r97 = load i64, ptr %r23
  %r98 = add i64 %r97, 1
  %r99 = getelementptr inbounds i8, ptr %r96, i64 24
  %r100 = load ptr, ptr %r99
  %r101 = getelementptr inbounds i64, ptr %r100, i64 %r98
  %r102 = load i64, ptr %r101
  %r103 = inttoptr i64 %r102 to ptr
  call void @bs_inc_rc(ptr %r103)
  store ptr %r103, ptr %r15
  %r104 = load i64, ptr %r23
  %r105 = add i64 %r104, 2
  store i64 %r105, ptr %r23
  br label %w_c_1
if_e_20:
  br label %if_x_21
if_x_21:
  %r106 = load i64, ptr %r95
  %r108 = load ptr, ptr %r37
  %r109 = call i8 @bs_str_eq(ptr %r108, ptr @.str_283)
  %r110 = icmp ne i8 %r109, 0
  store i1 %r110, ptr %r107
  br i1 %r110, label %sc_rhs_22, label %sc_end_23
sc_rhs_22:
  %r111 = load i64, ptr %r23
  %r112 = add i64 %r111, 1
  %r113 = load ptr, ptr %r2
  %r114 = getelementptr inbounds i8, ptr %r113, i64 12
  %r115 = load i32, ptr %r114
  %r116 = zext i32 %r115 to i64
  %r117 = icmp slt i64 %r112, %r116
  store i1 %r117, ptr %r107
  br label %sc_end_23
sc_end_23:
  %r118 = load i1, ptr %r107
  store i64 0, ptr %r119
  br i1 %r118, label %if_t_24, label %if_e_25
if_t_24:
  %r120 = load ptr, ptr %r2
  %r121 = load i64, ptr %r23
  %r122 = add i64 %r121, 1
  %r123 = getelementptr inbounds i8, ptr %r120, i64 24
  %r124 = load ptr, ptr %r123
  %r125 = getelementptr inbounds i64, ptr %r124, i64 %r122
  %r126 = load i64, ptr %r125
  %r127 = inttoptr i64 %r126 to ptr
  call void @bs_inc_rc(ptr %r127)
  store ptr %r127, ptr %r16
  %r128 = load i64, ptr %r23
  %r129 = add i64 %r128, 2
  store i64 %r129, ptr %r23
  br label %w_c_1
if_e_25:
  br label %if_x_26
if_x_26:
  %r130 = load i64, ptr %r119
  %r132 = load ptr, ptr %r37
  %r133 = call i8 @bs_str_eq(ptr %r132, ptr @.str_284)
  %r134 = icmp ne i8 %r133, 0
  store i1 %r134, ptr %r131
  br i1 %r134, label %sc_rhs_27, label %sc_end_28
sc_rhs_27:
  %r135 = load i64, ptr %r23
  %r136 = add i64 %r135, 1
  %r137 = load ptr, ptr %r2
  %r138 = getelementptr inbounds i8, ptr %r137, i64 12
  %r139 = load i32, ptr %r138
  %r140 = zext i32 %r139 to i64
  %r141 = icmp slt i64 %r136, %r140
  store i1 %r141, ptr %r131
  br label %sc_end_28
sc_end_28:
  %r142 = load i1, ptr %r131
  store i64 0, ptr %r143
  br i1 %r142, label %if_t_29, label %if_e_30
if_t_29:
  %r144 = load ptr, ptr %r2
  %r145 = load i64, ptr %r23
  %r146 = add i64 %r145, 1
  %r147 = getelementptr inbounds i8, ptr %r144, i64 24
  %r148 = load ptr, ptr %r147
  %r149 = getelementptr inbounds i64, ptr %r148, i64 %r146
  %r150 = load i64, ptr %r149
  %r151 = inttoptr i64 %r150 to ptr
  call void @bs_inc_rc(ptr %r151)
  store ptr %r151, ptr %r17
  %r152 = load i64, ptr %r23
  %r153 = add i64 %r152, 2
  store i64 %r153, ptr %r23
  br label %w_c_1
if_e_30:
  br label %if_x_31
if_x_31:
  %r154 = load i64, ptr %r143
  %r155 = load ptr, ptr %r37
  %r156 = call i8 @bs_str_eq(ptr %r155, ptr @.str_285)
  %r157 = icmp ne i8 %r156, 0
  store i64 0, ptr %r158
  br i1 %r157, label %if_t_32, label %if_e_33
if_t_32:
  store i1 true, ptr %r4
  %r159 = load i64, ptr %r23
  %r160 = add i64 %r159, 1
  store i64 %r160, ptr %r23
  br label %w_c_1
if_e_33:
  br label %if_x_34
if_x_34:
  %r161 = load i64, ptr %r158
  %r162 = load ptr, ptr %r37
  %r163 = call i8 @bs_str_eq(ptr %r162, ptr @.str_286)
  %r164 = icmp ne i8 %r163, 0
  store i64 0, ptr %r165
  br i1 %r164, label %if_t_35, label %if_e_36
if_t_35:
  store i1 true, ptr %r5
  %r166 = load i64, ptr %r23
  %r167 = add i64 %r166, 1
  store i64 %r167, ptr %r23
  br label %w_c_1
if_e_36:
  br label %if_x_37
if_x_37:
  %r168 = load i64, ptr %r165
  %r169 = load ptr, ptr %r37
  %r170 = call i8 @bs_str_eq(ptr %r169, ptr @.str_287)
  %r171 = icmp ne i8 %r170, 0
  store i64 0, ptr %r172
  br i1 %r171, label %if_t_38, label %if_e_39
if_t_38:
  store i1 true, ptr %r6
  %r173 = load i64, ptr %r23
  %r174 = add i64 %r173, 1
  store i64 %r174, ptr %r23
  br label %w_c_1
if_e_39:
  br label %if_x_40
if_x_40:
  %r175 = load i64, ptr %r172
  %r176 = load ptr, ptr %r37
  %r177 = call i8 @bs_str_eq(ptr %r176, ptr @.str_288)
  %r178 = icmp ne i8 %r177, 0
  store i64 0, ptr %r179
  br i1 %r178, label %if_t_41, label %if_e_42
if_t_41:
  store i1 true, ptr %r7
  %r180 = load i64, ptr %r23
  %r181 = add i64 %r180, 1
  store i64 %r181, ptr %r23
  br label %w_c_1
if_e_42:
  br label %if_x_43
if_x_43:
  %r182 = load i64, ptr %r179
  %r183 = load ptr, ptr %r37
  %r184 = call i8 @bs_str_eq(ptr %r183, ptr @.str_289)
  %r185 = icmp ne i8 %r184, 0
  store i64 0, ptr %r186
  br i1 %r185, label %if_t_44, label %if_e_45
if_t_44:
  store i1 true, ptr %r8
  %r187 = load i64, ptr %r23
  %r188 = add i64 %r187, 1
  store i64 %r188, ptr %r23
  br label %w_c_1
if_e_45:
  br label %if_x_46
if_x_46:
  %r189 = load i64, ptr %r186
  %r190 = load ptr, ptr %r37
  %r191 = call i8 @bs_str_eq(ptr %r190, ptr @.str_290)
  %r192 = icmp ne i8 %r191, 0
  store i64 0, ptr %r193
  br i1 %r192, label %if_t_47, label %if_e_48
if_t_47:
  store i1 true, ptr %r9
  %r194 = load i64, ptr %r23
  %r195 = add i64 %r194, 1
  store i64 %r195, ptr %r23
  br label %w_c_1
if_e_48:
  br label %if_x_49
if_x_49:
  %r196 = load i64, ptr %r193
  %r197 = load ptr, ptr %r37
  %r198 = call i8 @bs_str_eq(ptr %r197, ptr @.str_291)
  %r199 = icmp ne i8 %r198, 0
  store i64 0, ptr %r200
  br i1 %r199, label %if_t_50, label %if_e_51
if_t_50:
  store i1 true, ptr %r10
  %r201 = load i64, ptr %r23
  %r202 = add i64 %r201, 1
  store i64 %r202, ptr %r23
  br label %w_c_1
if_e_51:
  br label %if_x_52
if_x_52:
  %r203 = load i64, ptr %r200
  %r204 = load ptr, ptr %r37
  %r205 = call i8 @bs_str_eq(ptr %r204, ptr @.str_292)
  %r206 = icmp ne i8 %r205, 0
  store i64 0, ptr %r207
  br i1 %r206, label %if_t_53, label %if_e_54
if_t_53:
  store i1 true, ptr %r11
  %r208 = load i64, ptr %r23
  %r209 = add i64 %r208, 1
  store i64 %r209, ptr %r23
  br label %w_c_1
if_e_54:
  br label %if_x_55
if_x_55:
  %r210 = load i64, ptr %r207
  %r211 = load ptr, ptr %r37
  %r212 = call i8 @bs_str_eq(ptr %r211, ptr @.str_293)
  %r213 = icmp ne i8 %r212, 0
  store i64 0, ptr %r214
  br i1 %r213, label %if_t_56, label %if_e_57
if_t_56:
  store i1 true, ptr %r12
  %r215 = load i64, ptr %r23
  %r216 = add i64 %r215, 1
  store i64 %r216, ptr %r23
  br label %w_c_1
if_e_57:
  br label %if_x_58
if_x_58:
  %r217 = load i64, ptr %r214
  %r218 = load ptr, ptr %r37
  %r219 = call i8 @bs_str_eq(ptr %r218, ptr @.str_294)
  %r220 = icmp ne i8 %r219, 0
  store i64 0, ptr %r221
  br i1 %r220, label %if_t_59, label %if_e_60
if_t_59:
  store i1 true, ptr %r13
  %r222 = load i64, ptr %r23
  %r223 = add i64 %r222, 1
  store i64 %r223, ptr %r23
  br label %w_c_1
if_e_60:
  br label %if_x_61
if_x_61:
  %r224 = load i64, ptr %r221
  %r225 = load ptr, ptr %r37
  %r226 = call i8 @bs_str_eq(ptr %r225, ptr @.str_295)
  %r227 = icmp ne i8 %r226, 0
  store i64 0, ptr %r228
  br i1 %r227, label %if_t_62, label %if_e_63
if_t_62:
  store i1 true, ptr %r14
  %r229 = load i64, ptr %r23
  %r230 = add i64 %r229, 1
  store i64 %r230, ptr %r23
  br label %w_c_1
if_e_63:
  br label %if_x_64
if_x_64:
  %r231 = load i64, ptr %r228
  %r233 = load ptr, ptr %r37
  %r234 = call i8 @bs_str_eq(ptr %r233, ptr @.str_296)
  %r235 = icmp ne i8 %r234, 0
  store i1 %r235, ptr %r232
  br i1 %r235, label %sc_end_66, label %sc_rhs_65
sc_rhs_65:
  %r236 = load ptr, ptr %r37
  %r237 = call i8 @bs_str_eq(ptr %r236, ptr @.str_297)
  %r238 = icmp ne i8 %r237, 0
  store i1 %r238, ptr %r232
  br label %sc_end_66
sc_end_66:
  %r239 = load i1, ptr %r232
  store i64 0, ptr %r240
  br i1 %r239, label %if_t_67, label %if_e_68
if_t_67:
  %r241 = load i64, ptr %r23
  %r242 = add i64 %r241, 1
  store i64 %r242, ptr %r23
  br label %w_c_1
if_e_68:
  br label %if_x_69
if_x_69:
  %r243 = load i64, ptr %r240
  %r246 = load ptr, ptr %r37
  %r247 = call i8 @bs_str_eq(ptr %r246, ptr @.str_298)
  %r248 = icmp ne i8 %r247, 0
  store i1 %r248, ptr %r245
  br i1 %r248, label %sc_end_71, label %sc_rhs_70
sc_rhs_70:
  %r249 = load ptr, ptr %r37
  %r250 = call i8 @bs_str_eq(ptr %r249, ptr @.str_299)
  %r251 = icmp ne i8 %r250, 0
  store i1 %r251, ptr %r245
  br label %sc_end_71
sc_end_71:
  %r252 = load i1, ptr %r245
  store i1 %r252, ptr %r244
  br i1 %r252, label %sc_end_73, label %sc_rhs_72
sc_rhs_72:
  %r253 = load ptr, ptr %r37
  %r254 = call i8 @bs_str_eq(ptr %r253, ptr @.str_300)
  %r255 = icmp ne i8 %r254, 0
  store i1 %r255, ptr %r244
  br label %sc_end_73
sc_end_73:
  %r256 = load i1, ptr %r244
  store i64 0, ptr %r257
  br i1 %r256, label %if_t_74, label %if_e_75
if_t_74:
  %r258 = call ptr @bs_pkg_version()
  store ptr %r258, ptr %r259
  %r260 = load ptr, ptr %r259
  %r261 = call ptr @bs_str_concat(ptr @.str_217, ptr %r260)
  %r262 = call ptr @bs_str_concat(ptr %r261, ptr @.str_301)
  call void @bs_cli_print(ptr %r262)
  %r263 = load ptr, ptr %r259
  call void @bs_dec_rc(ptr %r263)
  %r264 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r264)
  %r265 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r265)
  %r266 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r266)
  %r267 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r267)
  ret i64 0
if_e_75:
  br label %if_x_76
if_x_76:
  %r268 = load i64, ptr %r257
  %r270 = load ptr, ptr %r37
  %r271 = call i8 @bs_str_eq(ptr %r270, ptr @.str_302)
  %r272 = icmp ne i8 %r271, 0
  store i1 %r272, ptr %r269
  br i1 %r272, label %sc_end_78, label %sc_rhs_77
sc_rhs_77:
  %r273 = load ptr, ptr %r37
  %r274 = call i8 @bs_str_eq(ptr %r273, ptr @.str_303)
  %r275 = icmp ne i8 %r274, 0
  store i1 %r275, ptr %r269
  br label %sc_end_78
sc_end_78:
  %r276 = load i1, ptr %r269
  store i64 0, ptr %r277
  br i1 %r276, label %if_t_79, label %if_e_80
if_t_79:
  %r278 = call i64 @bs_fn_boundaries_main_bs_print_help()
  %r279 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r279)
  %r280 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r280)
  %r281 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r281)
  %r282 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r282)
  ret i64 0
if_e_80:
  br label %if_x_81
if_x_81:
  %r283 = load i64, ptr %r277
  %r284 = load ptr, ptr %r19
  %r285 = load ptr, ptr %r37
  call void @bs_inc_rc(ptr %r285)
  %r286 = ptrtoint ptr %r285 to i64
  %r287 = call ptr @bs_list_push(ptr %r284, i64 %r286)
  store ptr %r287, ptr %r19
  %r288 = load i64, ptr %r23
  %r289 = add i64 %r288, 1
  store i64 %r289, ptr %r23
  %r290 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r290)
  br label %w_c_1
w_e_3:
  %r291 = load ptr, ptr %r19
  %r292 = getelementptr inbounds i8, ptr %r291, i64 12
  %r293 = load i32, ptr %r292
  %r294 = zext i32 %r293 to i64
  %r295 = icmp sgt i64 %r294, 0
  store i64 0, ptr %r296
  br i1 %r295, label %if_t_82, label %if_e_83
if_t_82:
  %r297 = load ptr, ptr %r19
  %r298 = getelementptr inbounds i8, ptr %r297, i64 24
  %r299 = load ptr, ptr %r298
  %r300 = getelementptr inbounds i64, ptr %r299, i64 0
  %r301 = load i64, ptr %r300
  %r302 = inttoptr i64 %r301 to ptr
  call void @bs_inc_rc(ptr %r302)
  %r303 = ptrtoint ptr %r302 to i64
  store i64 %r303, ptr %r296
  br label %if_x_84
if_e_83:
  %r304 = ptrtoint ptr @.str_304 to i64
  store i64 %r304, ptr %r296
  br label %if_x_84
if_x_84:
  %r305 = load i64, ptr %r296
  %r306 = inttoptr i64 %r305 to ptr
  store ptr %r306, ptr %r307
  call void @bs_inc_rc(ptr %r306)
  %r308 = load ptr, ptr %r307
  %r309 = call i8 @bs_str_eq(ptr %r308, ptr @.str_305)
  %r310 = icmp ne i8 %r309, 0
  store i64 0, ptr %r311
  br i1 %r310, label %if_t_85, label %if_e_86
if_t_85:
  %r312 = call i64 @bs_fn_boundaries_main_bs_print_help()
  %r313 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r313)
  %r314 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r314)
  %r315 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r315)
  %r316 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r316)
  ret i64 0
if_e_86:
  br label %if_x_87
if_x_87:
  %r317 = load i64, ptr %r311
  %r318 = load ptr, ptr %r307
  %r319 = call i8 @bs_str_eq(ptr %r318, ptr @.str_306)
  %r320 = icmp ne i8 %r319, 0
  store i64 0, ptr %r321
  br i1 %r320, label %if_t_88, label %if_e_89
if_t_88:
  %r322 = load ptr, ptr %r3
  %r323 = load i1, ptr %r13
  %r324 = load i1, ptr %r14
  %r325 = call i64 @bs_fn_boundaries_main_bs_cmd_deps(ptr %r322, i1 %r323, i1 %r324)
  %r326 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r326)
  %r327 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r327)
  %r328 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r328)
  %r329 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r329)
  ret i64 %r325
if_e_89:
  br label %if_x_90
if_x_90:
  %r330 = load i64, ptr %r321
  %r331 = load ptr, ptr %r307
  %r332 = call i8 @bs_str_eq(ptr %r331, ptr @.str_307)
  %r333 = icmp ne i8 %r332, 0
  store i64 0, ptr %r334
  br i1 %r333, label %if_t_91, label %if_e_92
if_t_91:
  %r335 = call i64 @bs_fn_boundaries_main_bs_cmd_upgrade()
  %r336 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r336)
  %r337 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r337)
  %r338 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r338)
  %r339 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r339)
  ret i64 %r335
if_e_92:
  br label %if_x_93
if_x_93:
  %r340 = load i64, ptr %r334
  %r341 = load ptr, ptr %r307
  %r342 = call i8 @bs_str_eq(ptr %r341, ptr @.str_308)
  %r343 = icmp ne i8 %r342, 0
  store i64 0, ptr %r344
  br i1 %r343, label %if_t_94, label %if_e_95
if_t_94:
  %r345 = load ptr, ptr %r19
  %r346 = getelementptr inbounds i8, ptr %r345, i64 12
  %r347 = load i32, ptr %r346
  %r348 = zext i32 %r347 to i64
  %r349 = icmp sgt i64 %r348, 1
  store i64 0, ptr %r350
  br i1 %r349, label %if_t_97, label %if_e_98
if_t_97:
  %r351 = load ptr, ptr %r19
  %r352 = getelementptr inbounds i8, ptr %r351, i64 24
  %r353 = load ptr, ptr %r352
  %r354 = getelementptr inbounds i64, ptr %r353, i64 1
  %r355 = load i64, ptr %r354
  %r356 = inttoptr i64 %r355 to ptr
  call void @bs_inc_rc(ptr %r356)
  %r357 = ptrtoint ptr %r356 to i64
  store i64 %r357, ptr %r350
  br label %if_x_99
if_e_98:
  %r358 = ptrtoint ptr @.str_309 to i64
  store i64 %r358, ptr %r350
  br label %if_x_99
if_x_99:
  %r359 = load i64, ptr %r350
  %r360 = inttoptr i64 %r359 to ptr
  store ptr %r360, ptr %r361
  call void @bs_inc_rc(ptr %r360)
  %r362 = load ptr, ptr %r361
  %r363 = call i64 @bs_fn_boundaries_main_bs_cmd_init(ptr %r362)
  %r364 = load ptr, ptr %r361
  call void @bs_dec_rc(ptr %r364)
  %r365 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r365)
  %r366 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r366)
  %r367 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r367)
  %r368 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r368)
  ret i64 %r363
if_e_95:
  br label %if_x_96
if_x_96:
  %r369 = load i64, ptr %r344
  %r370 = load ptr, ptr %r307
  %r371 = call i8 @bs_str_eq(ptr %r370, ptr @.str_310)
  %r372 = icmp ne i8 %r371, 0
  store i64 0, ptr %r373
  br i1 %r372, label %if_t_100, label %if_e_101
if_t_100:
  %r374 = load ptr, ptr %r3
  %r375 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r374, ptr @.str_51)
  %r376 = call ptr @bs_fs_read(ptr %r375)
  %r377 = getelementptr inbounds i8, ptr %r376, i64 16
  %r378 = load i64, ptr %r377
  %r379 = icmp eq i64 %r378, 0
  br i1 %r379, label %coal_fb_103, label %coal_ok_104
coal_fb_103:
  store ptr @.str_4, ptr %r380
  br label %coal_end_105
coal_ok_104:
  %r381 = getelementptr inbounds i8, ptr %r376, i64 24
  %r382 = load i64, ptr %r381
  %r383 = inttoptr i64 %r382 to ptr
  store ptr %r383, ptr %r380
  br label %coal_end_105
coal_end_105:
  %r384 = load ptr, ptr %r380
  store ptr %r384, ptr %r385
  call void @bs_inc_rc(ptr %r384)
  %r386 = load ptr, ptr %r385
  %r387 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r386)
  store ptr %r387, ptr %r388
  %r389 = load ptr, ptr %r388
  %r390 = getelementptr inbounds i8, ptr %r389, i64 16
  %r391 = load ptr, ptr %r390
  %r392 = call ptr @bs_str_concat(ptr @.str_311, ptr %r391)
  %r393 = call ptr @bs_str_concat(ptr %r392, ptr @.str_312)
  %r394 = load ptr, ptr %r388
  %r395 = getelementptr inbounds i8, ptr %r394, i64 32
  %r396 = load ptr, ptr %r395
  %r397 = call ptr @bs_str_concat(ptr %r393, ptr %r396)
  %r398 = call ptr @bs_str_concat(ptr %r397, ptr @.str_313)
  %r399 = load ptr, ptr %r388
  %r400 = getelementptr inbounds i8, ptr %r399, i64 40
  %r401 = load i1, ptr %r400
  %r402 = zext i1 %r401 to i8
  %r403 = call ptr @bs_bool_to_str(i8 %r402)
  %r404 = call ptr @bs_str_concat(ptr %r398, ptr %r403)
  call void @bs_cli_print(ptr %r404)
  %r405 = load ptr, ptr %r388
  call void @bs_dec_rc(ptr %r405)
  %r406 = load ptr, ptr %r385
  call void @bs_dec_rc(ptr %r406)
  %r407 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r407)
  %r408 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r408)
  %r409 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r409)
  %r410 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r410)
  ret i64 0
if_e_101:
  br label %if_x_102
if_x_102:
  %r411 = load i64, ptr %r373
  %r412 = load ptr, ptr %r307
  %r413 = call i8 @bs_str_eq(ptr %r412, ptr @.str_314)
  %r414 = icmp ne i8 %r413, 0
  store i64 0, ptr %r415
  br i1 %r414, label %if_t_106, label %if_e_107
if_t_106:
  %r416 = load ptr, ptr %r19
  %r417 = getelementptr inbounds i8, ptr %r416, i64 12
  %r418 = load i32, ptr %r417
  %r419 = zext i32 %r418 to i64
  %r420 = icmp sgt i64 %r419, 1
  store i64 0, ptr %r421
  br i1 %r420, label %if_t_109, label %if_e_110
if_t_109:
  %r422 = load ptr, ptr %r19
  %r423 = getelementptr inbounds i8, ptr %r422, i64 24
  %r424 = load ptr, ptr %r423
  %r425 = getelementptr inbounds i64, ptr %r424, i64 1
  %r426 = load i64, ptr %r425
  %r427 = inttoptr i64 %r426 to ptr
  call void @bs_inc_rc(ptr %r427)
  %r428 = ptrtoint ptr %r427 to i64
  store i64 %r428, ptr %r421
  br label %if_x_111
if_e_110:
  %r429 = ptrtoint ptr @.str_315 to i64
  store i64 %r429, ptr %r421
  br label %if_x_111
if_x_111:
  %r430 = load i64, ptr %r421
  %r431 = inttoptr i64 %r430 to ptr
  store ptr %r431, ptr %r432
  call void @bs_inc_rc(ptr %r431)
  %r433 = load ptr, ptr %r3
  %r434 = load ptr, ptr %r432
  %r435 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r433, ptr %r434)
  %r436 = call ptr @bs_fs_read(ptr %r435)
  %r437 = getelementptr inbounds i8, ptr %r436, i64 16
  %r438 = load i64, ptr %r437
  %r439 = icmp eq i64 %r438, 0
  br i1 %r439, label %coal_fb_112, label %coal_ok_113
coal_fb_112:
  store ptr @.str_4, ptr %r440
  br label %coal_end_114
coal_ok_113:
  %r441 = getelementptr inbounds i8, ptr %r436, i64 24
  %r442 = load i64, ptr %r441
  %r443 = inttoptr i64 %r442 to ptr
  store ptr %r443, ptr %r440
  br label %coal_end_114
coal_end_114:
  %r444 = load ptr, ptr %r440
  store ptr %r444, ptr %r445
  call void @bs_inc_rc(ptr %r444)
  %r446 = load ptr, ptr %r445
  %r447 = call ptr @bs_fn_core_lexer_bs_tokenize(ptr %r446)
  store ptr %r447, ptr %r448
  %r449 = load ptr, ptr %r448
  %r450 = getelementptr inbounds i8, ptr %r449, i64 12
  %r451 = load i32, ptr %r450
  %r452 = zext i32 %r451 to i64
  store i64 %r452, ptr %r453
  %r454 = load ptr, ptr %r432
  %r455 = call ptr @bs_str_concat(ptr %r454, ptr @.str_316)
  %r456 = load i64, ptr %r453
  %r457 = call ptr @bs_int_to_str(i64 %r456)
  %r458 = call ptr @bs_str_concat(ptr %r455, ptr %r457)
  %r459 = call ptr @bs_str_concat(ptr %r458, ptr @.str_317)
  call void @bs_cli_print(ptr %r459)
  %r460 = load ptr, ptr %r448
  call void @bs_dec_rc(ptr %r460)
  %r461 = load ptr, ptr %r445
  call void @bs_dec_rc(ptr %r461)
  %r462 = load ptr, ptr %r432
  call void @bs_dec_rc(ptr %r462)
  %r463 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r463)
  %r464 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r464)
  %r465 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r465)
  %r466 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r466)
  ret i64 0
if_e_107:
  br label %if_x_108
if_x_108:
  %r467 = load i64, ptr %r415
  %r468 = load ptr, ptr %r307
  %r469 = call i8 @bs_str_eq(ptr %r468, ptr @.str_304)
  %r470 = icmp ne i8 %r469, 0
  store i64 0, ptr %r471
  br i1 %r470, label %if_t_115, label %if_e_116
if_t_115:
  %r472 = load i1, ptr %r7
  store i64 0, ptr %r473
  br i1 %r472, label %if_t_118, label %if_e_119
if_t_118:
  %r474 = load ptr, ptr %r16
  %r475 = call i8 @bs_str_eq(ptr %r474, ptr @.str_4)
  %r476 = icmp ne i8 %r475, 0
  %r477 = xor i1 %r476, true
  store i64 0, ptr %r478
  br i1 %r477, label %if_t_121, label %if_e_122
if_t_121:
  %r479 = load ptr, ptr %r16
  %r480 = call ptr @bs_fs_read(ptr %r479)
  %r481 = getelementptr inbounds i8, ptr %r480, i64 16
  %r482 = load i64, ptr %r481
  %r483 = icmp eq i64 %r482, 0
  br i1 %r483, label %coal_fb_124, label %coal_ok_125
coal_fb_124:
  store ptr @.str_4, ptr %r484
  br label %coal_end_126
coal_ok_125:
  %r485 = getelementptr inbounds i8, ptr %r480, i64 24
  %r486 = load i64, ptr %r485
  %r487 = inttoptr i64 %r486 to ptr
  store ptr %r487, ptr %r484
  br label %coal_end_126
coal_end_126:
  %r488 = load ptr, ptr %r484
  call void @bs_inc_rc(ptr %r488)
  %r489 = ptrtoint ptr %r488 to i64
  store i64 %r489, ptr %r478
  br label %if_x_123
if_e_122:
  %r490 = call ptr @bs_cli_read_stdin()
  %r491 = ptrtoint ptr %r490 to i64
  store i64 %r491, ptr %r478
  br label %if_x_123
if_x_123:
  %r492 = load i64, ptr %r478
  %r493 = inttoptr i64 %r492 to ptr
  store ptr %r493, ptr %r494
  call void @bs_inc_rc(ptr %r493)
  %r495 = load ptr, ptr %r494
  %r496 = call ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr %r495)
  store ptr %r496, ptr %r497
  store i64 0, ptr %r498
  %r499 = load ptr, ptr %r497
  %r500 = getelementptr inbounds i8, ptr %r499, i64 12
  %r501 = load i32, ptr %r500
  %r502 = zext i32 %r501 to i64
  %r503 = getelementptr inbounds i8, ptr %r499, i64 24
  %r504 = load ptr, ptr %r503
  store i64 0, ptr %r505
  br label %f_c_127
f_c_127:
  %r507 = load i64, ptr %r505
  %r508 = icmp slt i64 %r507, %r502
  br i1 %r508, label %f_b_128, label %f_e_130
f_b_128:
  %r509 = getelementptr inbounds i64, ptr %r504, i64 %r507
  %r510 = load i64, ptr %r509
  %r511 = inttoptr i64 %r510 to ptr
  store ptr %r511, ptr %r506
  %r512 = load ptr, ptr %r3
  %r513 = load ptr, ptr %r506
  %r514 = getelementptr inbounds i8, ptr %r513, i64 16
  %r515 = load ptr, ptr %r514
  %r516 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r512, ptr %r515)
  store ptr %r516, ptr %r517
  %r518 = load ptr, ptr %r517
  %r519 = call i8 @bs_fs_exists(ptr %r518)
  %r520 = icmp ne i8 %r519, 0
  %r522 = xor i1 %r520, true
  store i64 0, ptr %r523
  br i1 %r522, label %if_t_131, label %if_e_132
if_t_131:
  %r524 = load ptr, ptr %r517
  %r525 = load ptr, ptr %r506
  %r526 = call ptr @bs_fn_core_editor_bs_materialize_map_file(ptr %r525)
  %r527 = call ptr @bs_fs_write(ptr %r524, ptr %r526)
  store ptr %r527, ptr %r528
  %r529 = load i64, ptr %r498
  %r530 = add i64 %r529, 1
  store i64 %r530, ptr %r498
  %r531 = load ptr, ptr %r528
  call void @bs_dec_rc(ptr %r531)
  store i64 0, ptr %r523
  br label %if_x_133
if_e_132:
  br label %if_x_133
if_x_133:
  %r532 = load i64, ptr %r523
  %r533 = load ptr, ptr %r517
  call void @bs_dec_rc(ptr %r533)
  br label %f_s_129
f_s_129:
  %r534 = add i64 %r507, 1
  store i64 %r534, ptr %r505
  br label %f_c_127
f_e_130:
  %r535 = load i1, ptr %r4
  store i64 0, ptr %r536
  br i1 %r535, label %if_t_134, label %if_e_135
if_t_134:
  %r537 = load i64, ptr %r498
  %r538 = call ptr @bs_int_to_str(i64 %r537)
  %r539 = call ptr @bs_str_concat(ptr @.str_318, ptr %r538)
  %r540 = call ptr @bs_str_concat(ptr %r539, ptr @.str_144)
  call void @bs_cli_print(ptr %r540)
  store i64 0, ptr %r536
  br label %if_x_136
if_e_135:
  %r541 = load i64, ptr %r498
  %r542 = call ptr @bs_int_to_str(i64 %r541)
  %r543 = call ptr @bs_str_concat(ptr @.str_319, ptr %r542)
  %r544 = call ptr @bs_str_concat(ptr %r543, ptr @.str_320)
  call void @bs_cli_print(ptr %r544)
  store i64 0, ptr %r536
  br label %if_x_136
if_x_136:
  %r545 = load i64, ptr %r536
  %r546 = load ptr, ptr %r497
  call void @bs_dec_rc(ptr %r546)
  %r547 = load ptr, ptr %r494
  call void @bs_dec_rc(ptr %r547)
  %r548 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r548)
  %r549 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r549)
  %r550 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r550)
  %r551 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r551)
  ret i64 0
if_e_119:
  br label %if_x_120
if_x_120:
  %r552 = load i64, ptr %r473
  %r553 = load ptr, ptr %r3
  %r554 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r553)
  store ptr %r554, ptr %r555
  %r556 = load ptr, ptr %r555
  %r557 = call ptr @bs_fn_core_graph_bs_render_project_map(ptr %r556)
  store ptr %r557, ptr %r558
  %r559 = load i1, ptr %r4
  store i64 0, ptr %r560
  br i1 %r559, label %if_t_137, label %if_e_138
if_t_137:
  %r561 = load ptr, ptr %r558
  %r562 = call ptr @bs_json_escape(ptr %r561)
  store ptr %r562, ptr %r563
  %r564 = load ptr, ptr %r563
  %r565 = call ptr @bs_str_concat(ptr @.str_321, ptr %r564)
  %r566 = call ptr @bs_str_concat(ptr %r565, ptr @.str_213)
  call void @bs_cli_print(ptr %r566)
  %r567 = load ptr, ptr %r563
  call void @bs_dec_rc(ptr %r567)
  store i64 0, ptr %r560
  br label %if_x_139
if_e_138:
  %r568 = load ptr, ptr %r558
  call void @bs_cli_print(ptr %r568)
  store i64 0, ptr %r560
  br label %if_x_139
if_x_139:
  %r569 = load i64, ptr %r560
  %r570 = load ptr, ptr %r558
  call void @bs_dec_rc(ptr %r570)
  %r571 = load ptr, ptr %r555
  call void @bs_dec_rc(ptr %r571)
  %r572 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r572)
  %r573 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r573)
  %r574 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r574)
  %r575 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r575)
  ret i64 0
if_e_116:
  br label %if_x_117
if_x_117:
  %r576 = load i64, ptr %r471
  %r577 = load ptr, ptr %r307
  %r578 = call i8 @bs_str_eq(ptr %r577, ptr @.str_322)
  %r579 = icmp ne i8 %r578, 0
  store i64 0, ptr %r580
  br i1 %r579, label %if_t_140, label %if_e_141
if_t_140:
  %r581 = load ptr, ptr %r3
  %r582 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r581)
  store ptr %r582, ptr %r583
  %r584 = load ptr, ptr %r583
  %r585 = call ptr @bs_fn_core_graph_bs_render_project_map(ptr %r584)
  store ptr %r585, ptr %r586
  %r587 = load ptr, ptr %r3
  %r588 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r587, ptr @.str_51)
  %r589 = call ptr @bs_fs_read(ptr %r588)
  %r590 = getelementptr inbounds i8, ptr %r589, i64 16
  %r591 = load i64, ptr %r590
  %r592 = icmp eq i64 %r591, 0
  br i1 %r592, label %coal_fb_143, label %coal_ok_144
coal_fb_143:
  store ptr @.str_4, ptr %r593
  br label %coal_end_145
coal_ok_144:
  %r594 = getelementptr inbounds i8, ptr %r589, i64 24
  %r595 = load i64, ptr %r594
  %r596 = inttoptr i64 %r595 to ptr
  store ptr %r596, ptr %r593
  br label %coal_end_145
coal_end_145:
  %r597 = load ptr, ptr %r593
  store ptr %r597, ptr %r598
  call void @bs_inc_rc(ptr %r597)
  %r599 = load ptr, ptr %r598
  %r600 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r599)
  store ptr %r600, ptr %r601
  %r602 = load ptr, ptr %r3
  %r603 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r602)
  store ptr %r603, ptr %r604
  %r605 = load ptr, ptr %r601
  %r606 = load ptr, ptr %r604
  %r607 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r605, ptr %r606)
  store ptr %r607, ptr %r608
  %r609 = load i1, ptr %r4
  store i64 0, ptr %r610
  br i1 %r609, label %if_t_146, label %if_e_147
if_t_146:
  %r611 = load ptr, ptr %r586
  %r612 = call ptr @bs_json_escape(ptr %r611)
  store ptr %r612, ptr %r613
  %r614 = load ptr, ptr %r613
  %r615 = call ptr @bs_str_concat(ptr @.str_321, ptr %r614)
  %r616 = call ptr @bs_str_concat(ptr %r615, ptr @.str_323)
  %r617 = load ptr, ptr %r608
  %r618 = getelementptr inbounds i8, ptr %r617, i64 12
  %r619 = load i32, ptr %r618
  %r620 = zext i32 %r619 to i64
  %r621 = call ptr @bs_int_to_str(i64 %r620)
  %r622 = call ptr @bs_str_concat(ptr %r616, ptr %r621)
  %r623 = call ptr @bs_str_concat(ptr %r622, ptr @.str_144)
  call void @bs_cli_print(ptr %r623)
  %r624 = load ptr, ptr %r613
  call void @bs_dec_rc(ptr %r624)
  store i64 0, ptr %r610
  br label %if_x_148
if_e_147:
  call void @bs_cli_print(ptr @.str_324)
  %r625 = load ptr, ptr %r586
  call void @bs_cli_print(ptr %r625)
  %r626 = load ptr, ptr %r608
  %r627 = getelementptr inbounds i8, ptr %r626, i64 12
  %r628 = load i32, ptr %r627
  %r629 = zext i32 %r628 to i64
  %r630 = icmp sgt i64 %r629, 0
  store i64 0, ptr %r631
  br i1 %r630, label %if_t_149, label %if_e_150
if_t_149:
  call void @bs_cli_print(ptr @.str_325)
  %r632 = load ptr, ptr %r608
  %r633 = getelementptr inbounds i8, ptr %r632, i64 12
  %r634 = load i32, ptr %r633
  %r635 = zext i32 %r634 to i64
  %r636 = getelementptr inbounds i8, ptr %r632, i64 24
  %r637 = load ptr, ptr %r636
  store i64 0, ptr %r638
  br label %f_c_152
f_c_152:
  %r640 = load i64, ptr %r638
  %r641 = icmp slt i64 %r640, %r635
  br i1 %r641, label %f_b_153, label %f_e_155
f_b_153:
  %r642 = getelementptr inbounds i64, ptr %r637, i64 %r640
  %r643 = load i64, ptr %r642
  %r644 = inttoptr i64 %r643 to ptr
  store ptr %r644, ptr %r639
  %r645 = load ptr, ptr %r639
  %r646 = call ptr @bs_str_concat(ptr @.str_124, ptr %r645)
  call void @bs_cli_print(ptr %r646)
  br label %f_s_154
f_s_154:
  %r647 = add i64 %r640, 1
  store i64 %r647, ptr %r638
  br label %f_c_152
f_e_155:
  store i64 0, ptr %r631
  br label %if_x_151
if_e_150:
  br label %if_x_151
if_x_151:
  %r648 = load i64, ptr %r631
  store i64 %r648, ptr %r610
  br label %if_x_148
if_x_148:
  %r649 = load i64, ptr %r610
  %r650 = load ptr, ptr %r608
  call void @bs_dec_rc(ptr %r650)
  %r651 = load ptr, ptr %r604
  call void @bs_dec_rc(ptr %r651)
  %r652 = load ptr, ptr %r601
  call void @bs_dec_rc(ptr %r652)
  %r653 = load ptr, ptr %r598
  call void @bs_dec_rc(ptr %r653)
  %r654 = load ptr, ptr %r586
  call void @bs_dec_rc(ptr %r654)
  %r655 = load ptr, ptr %r583
  call void @bs_dec_rc(ptr %r655)
  %r656 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r656)
  %r657 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r657)
  %r658 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r658)
  %r659 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r659)
  ret i64 0
if_e_141:
  br label %if_x_142
if_x_142:
  %r660 = load i64, ptr %r580
  %r661 = load ptr, ptr %r307
  %r662 = call i8 @bs_str_eq(ptr %r661, ptr @.str_326)
  %r663 = icmp ne i8 %r662, 0
  store i64 0, ptr %r664
  br i1 %r663, label %if_t_156, label %if_e_157
if_t_156:
  %r665 = load ptr, ptr %r19
  %r666 = getelementptr inbounds i8, ptr %r665, i64 12
  %r667 = load i32, ptr %r666
  %r668 = zext i32 %r667 to i64
  %r669 = icmp sgt i64 %r668, 1
  store i64 0, ptr %r670
  br i1 %r669, label %if_t_159, label %if_e_160
if_t_159:
  %r671 = load ptr, ptr %r19
  %r672 = getelementptr inbounds i8, ptr %r671, i64 24
  %r673 = load ptr, ptr %r672
  %r674 = getelementptr inbounds i64, ptr %r673, i64 1
  %r675 = load i64, ptr %r674
  %r676 = inttoptr i64 %r675 to ptr
  call void @bs_inc_rc(ptr %r676)
  %r677 = ptrtoint ptr %r676 to i64
  store i64 %r677, ptr %r670
  br label %if_x_161
if_e_160:
  %r678 = ptrtoint ptr @.str_4 to i64
  store i64 %r678, ptr %r670
  br label %if_x_161
if_x_161:
  %r679 = load i64, ptr %r670
  %r680 = inttoptr i64 %r679 to ptr
  store ptr %r680, ptr %r681
  call void @bs_inc_rc(ptr %r680)
  %r682 = load ptr, ptr %r3
  %r683 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r682)
  store ptr %r683, ptr %r684
  %r685 = load ptr, ptr %r3
  %r686 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r685)
  store ptr %r686, ptr %r687
  %r688 = load ptr, ptr %r684
  %r689 = load ptr, ptr %r687
  %r690 = load ptr, ptr %r681
  %r691 = call ptr @bs_fn_core_editor_bs_show_symbol_report(ptr %r688, ptr %r689, ptr %r690)
  store ptr %r691, ptr %r692
  %r693 = load i1, ptr %r4
  store i64 0, ptr %r694
  br i1 %r693, label %if_t_162, label %if_e_163
if_t_162:
  %r695 = load ptr, ptr %r692
  %r696 = call ptr @bs_json_escape(ptr %r695)
  store ptr %r696, ptr %r697
  %r698 = load ptr, ptr %r697
  %r699 = call ptr @bs_str_concat(ptr @.str_327, ptr %r698)
  %r700 = call ptr @bs_str_concat(ptr %r699, ptr @.str_213)
  call void @bs_cli_print(ptr %r700)
  %r701 = load ptr, ptr %r697
  call void @bs_dec_rc(ptr %r701)
  store i64 0, ptr %r694
  br label %if_x_164
if_e_163:
  %r702 = load ptr, ptr %r692
  call void @bs_cli_print(ptr %r702)
  store i64 0, ptr %r694
  br label %if_x_164
if_x_164:
  %r703 = load i64, ptr %r694
  %r704 = load ptr, ptr %r692
  call void @bs_dec_rc(ptr %r704)
  %r705 = load ptr, ptr %r687
  call void @bs_dec_rc(ptr %r705)
  %r706 = load ptr, ptr %r684
  call void @bs_dec_rc(ptr %r706)
  %r707 = load ptr, ptr %r681
  call void @bs_dec_rc(ptr %r707)
  %r708 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r708)
  %r709 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r709)
  %r710 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r710)
  %r711 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r711)
  ret i64 0
if_e_157:
  br label %if_x_158
if_x_158:
  %r712 = load i64, ptr %r664
  %r713 = load ptr, ptr %r307
  %r714 = call i8 @bs_str_eq(ptr %r713, ptr @.str_328)
  %r715 = icmp ne i8 %r714, 0
  store i64 0, ptr %r716
  br i1 %r715, label %if_t_165, label %if_e_166
if_t_165:
  %r717 = load ptr, ptr %r19
  %r718 = getelementptr inbounds i8, ptr %r717, i64 12
  %r719 = load i32, ptr %r718
  %r720 = zext i32 %r719 to i64
  %r721 = icmp sgt i64 %r720, 1
  store i64 0, ptr %r722
  br i1 %r721, label %if_t_168, label %if_e_169
if_t_168:
  %r723 = load ptr, ptr %r19
  %r724 = getelementptr inbounds i8, ptr %r723, i64 24
  %r725 = load ptr, ptr %r724
  %r726 = getelementptr inbounds i64, ptr %r725, i64 1
  %r727 = load i64, ptr %r726
  %r728 = inttoptr i64 %r727 to ptr
  call void @bs_inc_rc(ptr %r728)
  %r729 = ptrtoint ptr %r728 to i64
  store i64 %r729, ptr %r722
  br label %if_x_170
if_e_169:
  %r730 = ptrtoint ptr @.str_4 to i64
  store i64 %r730, ptr %r722
  br label %if_x_170
if_x_170:
  %r731 = load i64, ptr %r722
  %r732 = inttoptr i64 %r731 to ptr
  store ptr %r732, ptr %r733
  call void @bs_inc_rc(ptr %r732)
  %r734 = load ptr, ptr %r3
  %r735 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r734)
  store ptr %r735, ptr %r736
  %r737 = load ptr, ptr %r736
  %r738 = load ptr, ptr %r733
  %r739 = call ptr @bs_fn_core_editor_bs_impact_symbol_report(ptr %r737, ptr %r738)
  store ptr %r739, ptr %r740
  %r741 = load i1, ptr %r4
  store i64 0, ptr %r742
  br i1 %r741, label %if_t_171, label %if_e_172
if_t_171:
  %r743 = load ptr, ptr %r740
  %r744 = call ptr @bs_json_escape(ptr %r743)
  store ptr %r744, ptr %r745
  %r746 = load ptr, ptr %r745
  %r747 = call ptr @bs_str_concat(ptr @.str_329, ptr %r746)
  %r748 = call ptr @bs_str_concat(ptr %r747, ptr @.str_213)
  call void @bs_cli_print(ptr %r748)
  %r749 = load ptr, ptr %r745
  call void @bs_dec_rc(ptr %r749)
  store i64 0, ptr %r742
  br label %if_x_173
if_e_172:
  %r750 = load ptr, ptr %r740
  call void @bs_cli_print(ptr %r750)
  store i64 0, ptr %r742
  br label %if_x_173
if_x_173:
  %r751 = load i64, ptr %r742
  %r752 = load ptr, ptr %r740
  call void @bs_dec_rc(ptr %r752)
  %r753 = load ptr, ptr %r736
  call void @bs_dec_rc(ptr %r753)
  %r754 = load ptr, ptr %r733
  call void @bs_dec_rc(ptr %r754)
  %r755 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r755)
  %r756 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r756)
  %r757 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r757)
  %r758 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r758)
  ret i64 0
if_e_166:
  br label %if_x_167
if_x_167:
  %r759 = load i64, ptr %r716
  %r760 = load ptr, ptr %r307
  %r761 = call i8 @bs_str_eq(ptr %r760, ptr @.str_203)
  %r762 = icmp ne i8 %r761, 0
  store i64 0, ptr %r763
  br i1 %r762, label %if_t_174, label %if_e_175
if_t_174:
  %r764 = load ptr, ptr %r19
  %r765 = getelementptr inbounds i8, ptr %r764, i64 12
  %r766 = load i32, ptr %r765
  %r767 = zext i32 %r766 to i64
  %r768 = icmp sgt i64 %r767, 1
  store i64 0, ptr %r769
  br i1 %r768, label %if_t_177, label %if_e_178
if_t_177:
  %r770 = load ptr, ptr %r19
  %r771 = getelementptr inbounds i8, ptr %r770, i64 24
  %r772 = load ptr, ptr %r771
  %r773 = getelementptr inbounds i64, ptr %r772, i64 1
  %r774 = load i64, ptr %r773
  %r775 = inttoptr i64 %r774 to ptr
  call void @bs_inc_rc(ptr %r775)
  %r776 = ptrtoint ptr %r775 to i64
  store i64 %r776, ptr %r769
  br label %if_x_179
if_e_178:
  %r777 = ptrtoint ptr @.str_4 to i64
  store i64 %r777, ptr %r769
  br label %if_x_179
if_x_179:
  %r778 = load i64, ptr %r769
  %r779 = inttoptr i64 %r778 to ptr
  store ptr %r779, ptr %r780
  call void @bs_inc_rc(ptr %r779)
  %r781 = load ptr, ptr %r17
  %r782 = call i8 @bs_str_eq(ptr %r781, ptr @.str_4)
  %r783 = icmp ne i8 %r782, 0
  %r784 = xor i1 %r783, true
  store i64 0, ptr %r785
  br i1 %r784, label %if_t_180, label %if_e_181
if_t_180:
  %r786 = load ptr, ptr %r17
  call void @bs_inc_rc(ptr %r786)
  %r787 = ptrtoint ptr %r786 to i64
  store i64 %r787, ptr %r785
  br label %if_x_182
if_e_181:
  %r788 = load ptr, ptr %r16
  %r789 = call i8 @bs_str_eq(ptr %r788, ptr @.str_4)
  %r790 = icmp ne i8 %r789, 0
  %r791 = xor i1 %r790, true
  store i64 0, ptr %r792
  br i1 %r791, label %if_t_183, label %if_e_184
if_t_183:
  %r793 = load ptr, ptr %r16
  %r794 = call ptr @bs_fs_read(ptr %r793)
  %r795 = getelementptr inbounds i8, ptr %r794, i64 16
  %r796 = load i64, ptr %r795
  %r797 = icmp eq i64 %r796, 0
  br i1 %r797, label %coal_fb_186, label %coal_ok_187
coal_fb_186:
  store ptr @.str_4, ptr %r798
  br label %coal_end_188
coal_ok_187:
  %r799 = getelementptr inbounds i8, ptr %r794, i64 24
  %r800 = load i64, ptr %r799
  %r801 = inttoptr i64 %r800 to ptr
  store ptr %r801, ptr %r798
  br label %coal_end_188
coal_end_188:
  %r802 = load ptr, ptr %r798
  call void @bs_inc_rc(ptr %r802)
  %r803 = ptrtoint ptr %r802 to i64
  store i64 %r803, ptr %r792
  br label %if_x_185
if_e_184:
  %r804 = call ptr @bs_cli_read_stdin()
  %r805 = ptrtoint ptr %r804 to i64
  store i64 %r805, ptr %r792
  br label %if_x_185
if_x_185:
  %r806 = load i64, ptr %r792
  %r807 = inttoptr i64 %r806 to ptr
  call void @bs_inc_rc(ptr %r807)
  %r808 = ptrtoint ptr %r807 to i64
  store i64 %r808, ptr %r785
  br label %if_x_182
if_x_182:
  %r809 = load i64, ptr %r785
  %r810 = inttoptr i64 %r809 to ptr
  store ptr %r810, ptr %r811
  call void @bs_inc_rc(ptr %r810)
  %r812 = load ptr, ptr %r780
  %r813 = call ptr @bs_str_concat(ptr @.str_330, ptr %r812)
  %r814 = call ptr @bs_str_concat(ptr %r813, ptr @.str_331)
  %r815 = load ptr, ptr %r811
  %r816 = call ptr @bs_str_concat(ptr %r814, ptr %r815)
  %r817 = call ptr @bs_str_concat(ptr %r816, ptr @.str_35)
  store ptr %r817, ptr %r818
  %r819 = load ptr, ptr %r3
  %r820 = load ptr, ptr %r818
  %r821 = load i1, ptr %r8
  %r822 = load i1, ptr %r4
  %r823 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r819, ptr %r820, i1 %r821, i1 false, i1 %r822)
  %r824 = load ptr, ptr %r811
  call void @bs_dec_rc(ptr %r824)
  %r825 = load ptr, ptr %r780
  call void @bs_dec_rc(ptr %r825)
  %r826 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r826)
  %r827 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r827)
  %r828 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r828)
  %r829 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r829)
  ret i64 %r823
if_e_175:
  br label %if_x_176
if_x_176:
  %r830 = load i64, ptr %r763
  %r831 = load ptr, ptr %r307
  %r832 = call i8 @bs_str_eq(ptr %r831, ptr @.str_204)
  %r833 = icmp ne i8 %r832, 0
  store i64 0, ptr %r834
  br i1 %r833, label %if_t_189, label %if_e_190
if_t_189:
  %r835 = load ptr, ptr %r19
  %r836 = getelementptr inbounds i8, ptr %r835, i64 12
  %r837 = load i32, ptr %r836
  %r838 = zext i32 %r837 to i64
  %r839 = icmp sgt i64 %r838, 1
  store i64 0, ptr %r840
  br i1 %r839, label %if_t_192, label %if_e_193
if_t_192:
  %r841 = load ptr, ptr %r19
  %r842 = getelementptr inbounds i8, ptr %r841, i64 24
  %r843 = load ptr, ptr %r842
  %r844 = getelementptr inbounds i64, ptr %r843, i64 1
  %r845 = load i64, ptr %r844
  %r846 = inttoptr i64 %r845 to ptr
  call void @bs_inc_rc(ptr %r846)
  %r847 = ptrtoint ptr %r846 to i64
  store i64 %r847, ptr %r840
  br label %if_x_194
if_e_193:
  %r848 = ptrtoint ptr @.str_4 to i64
  store i64 %r848, ptr %r840
  br label %if_x_194
if_x_194:
  %r849 = load i64, ptr %r840
  %r850 = inttoptr i64 %r849 to ptr
  store ptr %r850, ptr %r851
  call void @bs_inc_rc(ptr %r850)
  %r852 = load ptr, ptr %r19
  %r853 = getelementptr inbounds i8, ptr %r852, i64 12
  %r854 = load i32, ptr %r853
  %r855 = zext i32 %r854 to i64
  %r856 = icmp sgt i64 %r855, 2
  store i64 0, ptr %r857
  br i1 %r856, label %if_t_195, label %if_e_196
if_t_195:
  %r858 = load ptr, ptr %r19
  %r859 = getelementptr inbounds i8, ptr %r858, i64 24
  %r860 = load ptr, ptr %r859
  %r861 = getelementptr inbounds i64, ptr %r860, i64 2
  %r862 = load i64, ptr %r861
  %r863 = inttoptr i64 %r862 to ptr
  call void @bs_inc_rc(ptr %r863)
  %r864 = ptrtoint ptr %r863 to i64
  store i64 %r864, ptr %r857
  br label %if_x_197
if_e_196:
  %r865 = ptrtoint ptr @.str_4 to i64
  store i64 %r865, ptr %r857
  br label %if_x_197
if_x_197:
  %r866 = load i64, ptr %r857
  %r867 = inttoptr i64 %r866 to ptr
  store ptr %r867, ptr %r868
  call void @bs_inc_rc(ptr %r867)
  %r869 = load ptr, ptr %r851
  %r870 = call ptr @bs_str_concat(ptr @.str_332, ptr %r869)
  %r871 = call ptr @bs_str_concat(ptr %r870, ptr @.str_164)
  %r872 = load ptr, ptr %r868
  %r873 = call ptr @bs_str_concat(ptr %r871, ptr %r872)
  %r874 = call ptr @bs_str_concat(ptr %r873, ptr @.str_331)
  store ptr %r874, ptr %r875
  %r876 = load ptr, ptr %r3
  %r877 = load ptr, ptr %r875
  %r878 = load i1, ptr %r8
  %r879 = load i1, ptr %r4
  %r880 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r876, ptr %r877, i1 %r878, i1 false, i1 %r879)
  %r881 = load ptr, ptr %r868
  call void @bs_dec_rc(ptr %r881)
  %r882 = load ptr, ptr %r851
  call void @bs_dec_rc(ptr %r882)
  %r883 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r883)
  %r884 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r884)
  %r885 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r885)
  %r886 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r886)
  ret i64 %r880
if_e_190:
  br label %if_x_191
if_x_191:
  %r887 = load i64, ptr %r834
  %r888 = load ptr, ptr %r307
  %r889 = call i8 @bs_str_eq(ptr %r888, ptr @.str_205)
  %r890 = icmp ne i8 %r889, 0
  store i64 0, ptr %r891
  br i1 %r890, label %if_t_198, label %if_e_199
if_t_198:
  %r892 = load ptr, ptr %r19
  %r893 = getelementptr inbounds i8, ptr %r892, i64 12
  %r894 = load i32, ptr %r893
  %r895 = zext i32 %r894 to i64
  %r896 = icmp sgt i64 %r895, 1
  store i64 0, ptr %r897
  br i1 %r896, label %if_t_201, label %if_e_202
if_t_201:
  %r898 = load ptr, ptr %r19
  %r899 = getelementptr inbounds i8, ptr %r898, i64 24
  %r900 = load ptr, ptr %r899
  %r901 = getelementptr inbounds i64, ptr %r900, i64 1
  %r902 = load i64, ptr %r901
  %r903 = inttoptr i64 %r902 to ptr
  call void @bs_inc_rc(ptr %r903)
  %r904 = ptrtoint ptr %r903 to i64
  store i64 %r904, ptr %r897
  br label %if_x_203
if_e_202:
  %r905 = ptrtoint ptr @.str_4 to i64
  store i64 %r905, ptr %r897
  br label %if_x_203
if_x_203:
  %r906 = load i64, ptr %r897
  %r907 = inttoptr i64 %r906 to ptr
  store ptr %r907, ptr %r908
  call void @bs_inc_rc(ptr %r907)
  %r909 = load ptr, ptr %r908
  %r910 = call ptr @bs_str_split(ptr %r909, ptr @.str_185)
  store ptr %r910, ptr %r911
  %r912 = load ptr, ptr %r911
  %r913 = getelementptr inbounds i8, ptr %r912, i64 12
  %r914 = load i32, ptr %r913
  %r915 = zext i32 %r914 to i64
  %r916 = icmp sge i64 %r915, 2
  store i64 0, ptr %r917
  br i1 %r916, label %if_t_204, label %if_e_205
if_t_204:
  %r918 = load ptr, ptr %r911
  %r919 = getelementptr inbounds i8, ptr %r918, i64 24
  %r920 = load ptr, ptr %r919
  %r921 = getelementptr inbounds i64, ptr %r920, i64 1
  %r922 = load i64, ptr %r921
  %r923 = inttoptr i64 %r922 to ptr
  %r924 = call ptr @bs_str_trim(ptr %r923)
  %r925 = ptrtoint ptr %r924 to i64
  store i64 %r925, ptr %r917
  br label %if_x_206
if_e_205:
  %r926 = load ptr, ptr %r908
  call void @bs_inc_rc(ptr %r926)
  %r927 = ptrtoint ptr %r926 to i64
  store i64 %r927, ptr %r917
  br label %if_x_206
if_x_206:
  %r928 = load i64, ptr %r917
  %r929 = inttoptr i64 %r928 to ptr
  store ptr %r929, ptr %r930
  call void @bs_inc_rc(ptr %r929)
  %r931 = load ptr, ptr %r3
  %r932 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r931)
  store ptr %r932, ptr %r933
  %r934 = load ptr, ptr %r933
  %r935 = load ptr, ptr %r930
  %r936 = call i64 @bs_fn_core_editor_bs_count_callers(ptr %r934, ptr %r935)
  store i64 %r936, ptr %r937
  %r938 = load i64, ptr %r937
  %r939 = icmp sgt i64 %r938, 0
  store i64 0, ptr %r940
  br i1 %r939, label %if_t_207, label %if_e_208
if_t_207:
  %r941 = load ptr, ptr %r908
  %r942 = call ptr @bs_str_concat(ptr @.str_333, ptr %r941)
  %r943 = call ptr @bs_str_concat(ptr %r942, ptr @.str_334)
  %r944 = load i64, ptr %r937
  %r945 = call ptr @bs_int_to_str(i64 %r944)
  %r946 = call ptr @bs_str_concat(ptr %r943, ptr %r945)
  %r947 = call ptr @bs_str_concat(ptr %r946, ptr @.str_335)
  call void @bs_cli_print(ptr %r947)
  %r948 = load ptr, ptr %r933
  call void @bs_dec_rc(ptr %r948)
  %r949 = load ptr, ptr %r930
  call void @bs_dec_rc(ptr %r949)
  %r950 = load ptr, ptr %r911
  call void @bs_dec_rc(ptr %r950)
  %r951 = load ptr, ptr %r908
  call void @bs_dec_rc(ptr %r951)
  %r952 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r952)
  %r953 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r953)
  %r954 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r954)
  %r955 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r955)
  ret i64 1
if_e_208:
  br label %if_x_209
if_x_209:
  %r956 = load i64, ptr %r940
  %r957 = load ptr, ptr %r908
  %r958 = call ptr @bs_str_concat(ptr @.str_336, ptr %r957)
  %r959 = call ptr @bs_str_concat(ptr %r958, ptr @.str_331)
  store ptr %r959, ptr %r960
  %r961 = load ptr, ptr %r3
  %r962 = load ptr, ptr %r960
  %r963 = load i1, ptr %r8
  %r964 = load i1, ptr %r4
  %r965 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r961, ptr %r962, i1 %r963, i1 false, i1 %r964)
  %r966 = load ptr, ptr %r933
  call void @bs_dec_rc(ptr %r966)
  %r967 = load ptr, ptr %r930
  call void @bs_dec_rc(ptr %r967)
  %r968 = load ptr, ptr %r911
  call void @bs_dec_rc(ptr %r968)
  %r969 = load ptr, ptr %r908
  call void @bs_dec_rc(ptr %r969)
  %r970 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r970)
  %r971 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r971)
  %r972 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r972)
  %r973 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r973)
  ret i64 %r965
if_e_199:
  br label %if_x_200
if_x_200:
  %r974 = load i64, ptr %r891
  %r975 = load ptr, ptr %r307
  %r976 = call i8 @bs_str_eq(ptr %r975, ptr @.str_337)
  %r977 = icmp ne i8 %r976, 0
  store i64 0, ptr %r978
  br i1 %r977, label %if_t_210, label %if_e_211
if_t_210:
  %r979 = load ptr, ptr %r16
  %r980 = call i8 @bs_str_eq(ptr %r979, ptr @.str_4)
  %r981 = icmp ne i8 %r980, 0
  %r982 = xor i1 %r981, true
  store i64 0, ptr %r983
  br i1 %r982, label %if_t_213, label %if_e_214
if_t_213:
  %r984 = load ptr, ptr %r16
  %r985 = call ptr @bs_fs_read(ptr %r984)
  %r986 = getelementptr inbounds i8, ptr %r985, i64 16
  %r987 = load i64, ptr %r986
  %r988 = icmp eq i64 %r987, 0
  br i1 %r988, label %coal_fb_216, label %coal_ok_217
coal_fb_216:
  store ptr @.str_4, ptr %r989
  br label %coal_end_218
coal_ok_217:
  %r990 = getelementptr inbounds i8, ptr %r985, i64 24
  %r991 = load i64, ptr %r990
  %r992 = inttoptr i64 %r991 to ptr
  store ptr %r992, ptr %r989
  br label %coal_end_218
coal_end_218:
  %r993 = load ptr, ptr %r989
  call void @bs_inc_rc(ptr %r993)
  %r994 = ptrtoint ptr %r993 to i64
  store i64 %r994, ptr %r983
  br label %if_x_215
if_e_214:
  %r995 = call ptr @bs_cli_read_stdin()
  %r996 = ptrtoint ptr %r995 to i64
  store i64 %r996, ptr %r983
  br label %if_x_215
if_x_215:
  %r997 = load i64, ptr %r983
  %r998 = inttoptr i64 %r997 to ptr
  store ptr %r998, ptr %r999
  call void @bs_inc_rc(ptr %r998)
  %r1000 = load ptr, ptr %r3
  %r1001 = load ptr, ptr %r999
  %r1002 = load i1, ptr %r8
  %r1003 = load i1, ptr %r10
  %r1004 = load i1, ptr %r4
  %r1005 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r1000, ptr %r1001, i1 %r1002, i1 %r1003, i1 %r1004)
  %r1006 = load ptr, ptr %r999
  call void @bs_dec_rc(ptr %r1006)
  %r1007 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r1007)
  %r1008 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r1008)
  %r1009 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r1009)
  %r1010 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1010)
  ret i64 %r1005
if_e_211:
  br label %if_x_212
if_x_212:
  %r1011 = load i64, ptr %r978
  %r1012 = load ptr, ptr %r307
  %r1013 = call i8 @bs_str_eq(ptr %r1012, ptr @.str_338)
  %r1014 = icmp ne i8 %r1013, 0
  store i64 0, ptr %r1015
  br i1 %r1014, label %if_t_219, label %if_e_220
if_t_219:
  %r1016 = load ptr, ptr %r3
  %r1017 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r1016, ptr @.str_4)
  store ptr %r1017, ptr %r1018
  store i64 0, ptr %r1019
  %r1020 = load ptr, ptr %r1018
  %r1021 = getelementptr inbounds i8, ptr %r1020, i64 12
  %r1022 = load i32, ptr %r1021
  %r1023 = zext i32 %r1022 to i64
  %r1024 = getelementptr inbounds i8, ptr %r1020, i64 24
  %r1025 = load ptr, ptr %r1024
  store i64 0, ptr %r1026
  br label %f_c_222
f_c_222:
  %r1028 = load i64, ptr %r1026
  %r1029 = icmp slt i64 %r1028, %r1023
  br i1 %r1029, label %f_b_223, label %f_e_225
f_b_223:
  %r1030 = getelementptr inbounds i64, ptr %r1025, i64 %r1028
  %r1031 = load i64, ptr %r1030
  %r1032 = inttoptr i64 %r1031 to ptr
  store ptr %r1032, ptr %r1027
  %r1033 = load ptr, ptr %r3
  %r1034 = load ptr, ptr %r1027
  %r1035 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1033, ptr %r1034)
  store ptr %r1035, ptr %r1036
  %r1037 = load ptr, ptr %r1036
  %r1038 = call ptr @bs_fs_read(ptr %r1037)
  %r1039 = getelementptr inbounds i8, ptr %r1038, i64 16
  %r1040 = load i64, ptr %r1039
  %r1041 = icmp eq i64 %r1040, 0
  br i1 %r1041, label %coal_fb_226, label %coal_ok_227
coal_fb_226:
  store ptr @.str_4, ptr %r1042
  br label %coal_end_228
coal_ok_227:
  %r1043 = getelementptr inbounds i8, ptr %r1038, i64 24
  %r1044 = load i64, ptr %r1043
  %r1045 = inttoptr i64 %r1044 to ptr
  store ptr %r1045, ptr %r1042
  br label %coal_end_228
coal_end_228:
  %r1046 = load ptr, ptr %r1042
  store ptr %r1046, ptr %r1047
  call void @bs_inc_rc(ptr %r1046)
  %r1048 = load ptr, ptr %r1047
  %r1049 = call ptr @bs_fn_core_editor_bs_format_bs_source(ptr %r1048)
  store ptr %r1049, ptr %r1050
  %r1051 = load ptr, ptr %r1050
  %r1052 = load ptr, ptr %r1047
  %r1053 = call i8 @bs_str_eq(ptr %r1051, ptr %r1052)
  %r1054 = icmp ne i8 %r1053, 0
  %r1055 = xor i1 %r1054, true
  store i64 0, ptr %r1056
  br i1 %r1055, label %if_t_229, label %if_e_230
if_t_229:
  %r1057 = load i64, ptr %r1019
  %r1058 = add i64 %r1057, 1
  store i64 %r1058, ptr %r1019
  %r1059 = load i1, ptr %r11
  %r1061 = xor i1 %r1059, true
  store i64 0, ptr %r1062
  br i1 %r1061, label %if_t_232, label %if_e_233
if_t_232:
  %r1063 = load ptr, ptr %r1036
  %r1064 = load ptr, ptr %r1050
  %r1065 = call ptr @bs_fs_write(ptr %r1063, ptr %r1064)
  store ptr %r1065, ptr %r1066
  %r1067 = load ptr, ptr %r1066
  call void @bs_dec_rc(ptr %r1067)
  store i64 0, ptr %r1062
  br label %if_x_234
if_e_233:
  br label %if_x_234
if_x_234:
  %r1068 = load i64, ptr %r1062
  store i64 %r1068, ptr %r1056
  br label %if_x_231
if_e_230:
  br label %if_x_231
if_x_231:
  %r1069 = load i64, ptr %r1056
  %r1070 = load ptr, ptr %r1050
  call void @bs_dec_rc(ptr %r1070)
  %r1071 = load ptr, ptr %r1047
  call void @bs_dec_rc(ptr %r1071)
  %r1072 = load ptr, ptr %r1036
  call void @bs_dec_rc(ptr %r1072)
  br label %f_s_224
f_s_224:
  %r1073 = add i64 %r1028, 1
  store i64 %r1073, ptr %r1026
  br label %f_c_222
f_e_225:
  %r1075 = load i1, ptr %r11
  store i1 %r1075, ptr %r1074
  br i1 %r1075, label %sc_rhs_235, label %sc_end_236
sc_rhs_235:
  %r1076 = load i64, ptr %r1019
  %r1077 = icmp sgt i64 %r1076, 0
  store i1 %r1077, ptr %r1074
  br label %sc_end_236
sc_end_236:
  %r1078 = load i1, ptr %r1074
  store i64 0, ptr %r1079
  br i1 %r1078, label %if_t_237, label %if_e_238
if_t_237:
  %r1080 = load i64, ptr %r1019
  %r1081 = call ptr @bs_int_to_str(i64 %r1080)
  %r1082 = call ptr @bs_str_concat(ptr %r1081, ptr @.str_339)
  call void @bs_cli_print(ptr %r1082)
  %r1083 = load ptr, ptr %r1018
  call void @bs_dec_rc(ptr %r1083)
  %r1084 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r1084)
  %r1085 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r1085)
  %r1086 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r1086)
  %r1087 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1087)
  ret i64 1
if_e_238:
  br label %if_x_239
if_x_239:
  %r1088 = load i64, ptr %r1079
  %r1089 = load i64, ptr %r1019
  %r1090 = call ptr @bs_int_to_str(i64 %r1089)
  %r1091 = call ptr @bs_str_concat(ptr @.str_340, ptr %r1090)
  %r1092 = call ptr @bs_str_concat(ptr %r1091, ptr @.str_341)
  call void @bs_cli_print(ptr %r1092)
  %r1093 = load ptr, ptr %r1018
  call void @bs_dec_rc(ptr %r1093)
  %r1094 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r1094)
  %r1095 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r1095)
  %r1096 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r1096)
  %r1097 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1097)
  ret i64 0
if_e_220:
  br label %if_x_221
if_x_221:
  %r1098 = load i64, ptr %r1015
  %r1099 = load ptr, ptr %r307
  %r1100 = call i8 @bs_str_eq(ptr %r1099, ptr @.str_342)
  %r1101 = icmp ne i8 %r1100, 0
  store i64 0, ptr %r1102
  br i1 %r1101, label %if_t_240, label %if_e_241
if_t_240:
  %r1103 = load ptr, ptr %r3
  %r1104 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1103, ptr @.str_51)
  %r1105 = call ptr @bs_fs_read(ptr %r1104)
  %r1106 = getelementptr inbounds i8, ptr %r1105, i64 16
  %r1107 = load i64, ptr %r1106
  %r1108 = icmp eq i64 %r1107, 0
  br i1 %r1108, label %coal_fb_243, label %coal_ok_244
coal_fb_243:
  store ptr @.str_4, ptr %r1109
  br label %coal_end_245
coal_ok_244:
  %r1110 = getelementptr inbounds i8, ptr %r1105, i64 24
  %r1111 = load i64, ptr %r1110
  %r1112 = inttoptr i64 %r1111 to ptr
  store ptr %r1112, ptr %r1109
  br label %coal_end_245
coal_end_245:
  %r1113 = load ptr, ptr %r1109
  store ptr %r1113, ptr %r1114
  call void @bs_inc_rc(ptr %r1113)
  %r1115 = load ptr, ptr %r3
  %r1116 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1115, ptr @.str_343)
  store ptr %r1116, ptr %r1117
  %r1118 = load ptr, ptr %r3
  %r1119 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1118, ptr @.str_344)
  store ptr %r1119, ptr %r1120
  %r1121 = load ptr, ptr %r3
  %r1122 = load ptr, ptr %r1114
  %r1123 = call ptr @bs_fn_boundaries_main_bs_compute_check_fp(ptr %r1121, ptr %r1122)
  store ptr %r1123, ptr %r1124
  %r1125 = load ptr, ptr %r1117
  %r1126 = call ptr @bs_fs_read(ptr %r1125)
  %r1127 = getelementptr inbounds i8, ptr %r1126, i64 16
  %r1128 = load i64, ptr %r1127
  %r1129 = icmp eq i64 %r1128, 0
  br i1 %r1129, label %coal_fb_246, label %coal_ok_247
coal_fb_246:
  store ptr @.str_4, ptr %r1130
  br label %coal_end_248
coal_ok_247:
  %r1131 = getelementptr inbounds i8, ptr %r1126, i64 24
  %r1132 = load i64, ptr %r1131
  %r1133 = inttoptr i64 %r1132 to ptr
  store ptr %r1133, ptr %r1130
  br label %coal_end_248
coal_end_248:
  %r1134 = load ptr, ptr %r1130
  %r1135 = load ptr, ptr %r1124
  %r1136 = call i8 @bs_str_eq(ptr %r1134, ptr %r1135)
  %r1137 = icmp ne i8 %r1136, 0
  store i64 0, ptr %r1138
  br i1 %r1137, label %if_t_249, label %if_e_250
if_t_249:
  %r1139 = load ptr, ptr %r3
  %r1140 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r1139, ptr @.str_4)
  %r1141 = getelementptr inbounds i8, ptr %r1140, i64 12
  %r1142 = load i32, ptr %r1141
  %r1143 = zext i32 %r1142 to i64
  store i64 %r1143, ptr %r1144
  %r1145 = load i1, ptr %r4
  store i64 0, ptr %r1146
  br i1 %r1145, label %if_t_252, label %if_e_253
if_t_252:
  %r1147 = load i64, ptr %r1144
  %r1148 = call ptr @bs_int_to_str(i64 %r1147)
  %r1149 = call ptr @bs_str_concat(ptr @.str_345, ptr %r1148)
  %r1150 = call ptr @bs_str_concat(ptr %r1149, ptr @.str_346)
  call void @bs_cli_print(ptr %r1150)
  store i64 0, ptr %r1146
  br label %if_x_254
if_e_253:
  %r1151 = load i64, ptr %r1144
  %r1152 = call ptr @bs_int_to_str(i64 %r1151)
  %r1153 = call ptr @bs_str_concat(ptr @.str_347, ptr %r1152)
  %r1154 = call ptr @bs_str_concat(ptr %r1153, ptr @.str_348)
  call void @bs_cli_print(ptr %r1154)
  store i64 0, ptr %r1146
  br label %if_x_254
if_x_254:
  %r1155 = load i64, ptr %r1146
  %r1156 = load ptr, ptr %r1124
  call void @bs_dec_rc(ptr %r1156)
  %r1157 = load ptr, ptr %r1120
  call void @bs_dec_rc(ptr %r1157)
  %r1158 = load ptr, ptr %r1117
  call void @bs_dec_rc(ptr %r1158)
  %r1159 = load ptr, ptr %r1114
  call void @bs_dec_rc(ptr %r1159)
  %r1160 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r1160)
  %r1161 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r1161)
  %r1162 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r1162)
  %r1163 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1163)
  ret i64 0
if_e_250:
  br label %if_x_251
if_x_251:
  %r1164 = load i64, ptr %r1138
  %r1165 = load ptr, ptr %r1114
  %r1166 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1165)
  store ptr %r1166, ptr %r1167
  %r1168 = load ptr, ptr %r3
  %r1169 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r1168)
  store ptr %r1169, ptr %r1170
  %r1171 = load ptr, ptr %r1170
  %r1172 = load ptr, ptr %r1167
  %r1173 = getelementptr inbounds i8, ptr %r1172, i64 32
  %r1174 = load ptr, ptr %r1173
  %r1175 = call ptr @bs_fn_boundaries_main_bs_compute_iface_hash(ptr %r1171, ptr %r1174)
  store ptr %r1175, ptr %r1176
  %r1177 = load ptr, ptr %r1120
  %r1178 = call ptr @bs_fn_boundaries_main_bs_load_kv_cache(ptr %r1177)
  store ptr %r1178, ptr %r1179
  %r1180 = call ptr @bs_map_new()
  store ptr %r1180, ptr %r1181
  %r1182 = load ptr, ptr %r1170
  %r1183 = getelementptr inbounds i8, ptr %r1182, i64 12
  %r1184 = load i32, ptr %r1183
  %r1185 = zext i32 %r1184 to i64
  %r1186 = getelementptr inbounds i8, ptr %r1182, i64 24
  %r1187 = load ptr, ptr %r1186
  store i64 0, ptr %r1188
  br label %f_c_255
f_c_255:
  %r1190 = load i64, ptr %r1188
  %r1191 = icmp slt i64 %r1190, %r1185
  br i1 %r1191, label %f_b_256, label %f_e_258
f_b_256:
  %r1192 = getelementptr inbounds i64, ptr %r1187, i64 %r1190
  %r1193 = load i64, ptr %r1192
  %r1194 = inttoptr i64 %r1193 to ptr
  store ptr %r1194, ptr %r1189
  %r1195 = load ptr, ptr %r1189
  %r1196 = getelementptr inbounds i8, ptr %r1195, i64 80
  %r1197 = load ptr, ptr %r1196
  %r1198 = call ptr @bs_str_concat(ptr %r1197, ptr @.str_105)
  %r1199 = load ptr, ptr %r1176
  %r1200 = call ptr @bs_str_concat(ptr %r1198, ptr %r1199)
  store ptr %r1200, ptr %r1201
  %r1202 = load ptr, ptr %r1179
  %r1203 = load ptr, ptr %r1189
  %r1204 = getelementptr inbounds i8, ptr %r1203, i64 16
  %r1205 = load ptr, ptr %r1204
  %r1206 = call ptr @bs_map_get(ptr %r1202, ptr %r1205)
  %r1207 = getelementptr inbounds i8, ptr %r1206, i64 16
  %r1208 = load i64, ptr %r1207
  %r1209 = icmp eq i64 %r1208, 0
  br i1 %r1209, label %coal_fb_259, label %coal_ok_260
coal_fb_259:
  store ptr @.str_4, ptr %r1210
  br label %coal_end_261
coal_ok_260:
  %r1211 = getelementptr inbounds i8, ptr %r1206, i64 24
  %r1212 = load i64, ptr %r1211
  %r1213 = inttoptr i64 %r1212 to ptr
  store ptr %r1213, ptr %r1210
  br label %coal_end_261
coal_end_261:
  %r1214 = load ptr, ptr %r1210
  %r1215 = load ptr, ptr %r1201
  %r1216 = call i8 @bs_str_eq(ptr %r1214, ptr %r1215)
  %r1217 = icmp ne i8 %r1216, 0
  store i64 0, ptr %r1218
  br i1 %r1217, label %if_t_262, label %if_e_263
if_t_262:
  %r1219 = load ptr, ptr %r1181
  %r1220 = load ptr, ptr %r1189
  %r1221 = getelementptr inbounds i8, ptr %r1220, i64 16
  %r1222 = load ptr, ptr %r1221
  call void @bs_inc_rc(ptr @.str_63)
  %r1223 = ptrtoint ptr @.str_63 to i64
  %r1224 = call ptr @bs_map_set_mut(ptr %r1219, ptr %r1222, i64 %r1223)
  store ptr %r1224, ptr %r1181
  store i64 0, ptr %r1218
  br label %if_x_264
if_e_263:
  br label %if_x_264
if_x_264:
  %r1225 = load i64, ptr %r1218
  br label %f_s_257
f_s_257:
  %r1226 = add i64 %r1190, 1
  store i64 %r1226, ptr %r1188
  br label %f_c_255
f_e_258:
  %r1227 = load ptr, ptr %r1167
  %r1228 = load ptr, ptr %r1170
  %r1229 = load ptr, ptr %r1181
  %r1230 = call ptr @bs_fn_core_check_bs_check_modules_incremental(ptr %r1227, ptr %r1228, ptr %r1229)
  store ptr %r1230, ptr %r1231
  %r1232 = load ptr, ptr %r1231
  %r1233 = getelementptr inbounds i8, ptr %r1232, i64 12
  %r1234 = load i32, ptr %r1233
  %r1235 = zext i32 %r1234 to i64
  %r1236 = icmp sgt i64 %r1235, 0
  store i64 0, ptr %r1237
  br i1 %r1236, label %if_t_265, label %if_e_266
if_t_265:
  %r1238 = load i1, ptr %r4
  store i64 0, ptr %r1239
  br i1 %r1238, label %if_t_268, label %if_e_269
if_t_268:
  %r1240 = load ptr, ptr %r1231
  %r1241 = getelementptr inbounds i8, ptr %r1240, i64 12
  %r1242 = load i32, ptr %r1241
  %r1243 = zext i32 %r1242 to i64
  %r1244 = call ptr @bs_int_to_str(i64 %r1243)
  %r1245 = call ptr @bs_str_concat(ptr @.str_349, ptr %r1244)
  %r1246 = call ptr @bs_str_concat(ptr %r1245, ptr @.str_144)
  call void @bs_cli_print(ptr %r1246)
  store i64 0, ptr %r1239
  br label %if_x_270
if_e_269:
  %r1247 = load ptr, ptr %r1231
  %r1248 = getelementptr inbounds i8, ptr %r1247, i64 12
  %r1249 = load i32, ptr %r1248
  %r1250 = zext i32 %r1249 to i64
  %r1251 = getelementptr inbounds i8, ptr %r1247, i64 24
  %r1252 = load ptr, ptr %r1251
  store i64 0, ptr %r1253
  br label %f_c_271
f_c_271:
  %r1255 = load i64, ptr %r1253
  %r1256 = icmp slt i64 %r1255, %r1250
  br i1 %r1256, label %f_b_272, label %f_e_274
f_b_272:
  %r1257 = getelementptr inbounds i64, ptr %r1252, i64 %r1255
  %r1258 = load i64, ptr %r1257
  %r1259 = inttoptr i64 %r1258 to ptr
  store ptr %r1259, ptr %r1254
  %r1260 = load ptr, ptr %r1254
  %r1261 = call ptr @bs_str_concat(ptr @.str_124, ptr %r1260)
  call void @bs_cli_print(ptr %r1261)
  br label %f_s_273
f_s_273:
  %r1262 = add i64 %r1255, 1
  store i64 %r1262, ptr %r1253
  br label %f_c_271
f_e_274:
  store i64 0, ptr %r1239
  br label %if_x_270
if_x_270:
  %r1263 = load i64, ptr %r1239
  %r1264 = load ptr, ptr %r1231
  call void @bs_dec_rc(ptr %r1264)
  %r1265 = load ptr, ptr %r1181
  call void @bs_dec_rc(ptr %r1265)
  %r1266 = load ptr, ptr %r1179
  call void @bs_dec_rc(ptr %r1266)
  %r1267 = load ptr, ptr %r1176
  call void @bs_dec_rc(ptr %r1267)
  %r1268 = load ptr, ptr %r1170
  call void @bs_dec_rc(ptr %r1268)
  %r1269 = load ptr, ptr %r1167
  call void @bs_dec_rc(ptr %r1269)
  %r1270 = load ptr, ptr %r1124
  call void @bs_dec_rc(ptr %r1270)
  %r1271 = load ptr, ptr %r1120
  call void @bs_dec_rc(ptr %r1271)
  %r1272 = load ptr, ptr %r1117
  call void @bs_dec_rc(ptr %r1272)
  %r1273 = load ptr, ptr %r1114
  call void @bs_dec_rc(ptr %r1273)
  %r1274 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r1274)
  %r1275 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r1275)
  %r1276 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r1276)
  %r1277 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1277)
  ret i64 1
if_e_266:
  br label %if_x_267
if_x_267:
  %r1278 = load i64, ptr %r1237
  %r1279 = load ptr, ptr %r3
  %r1280 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1279, ptr @.str_6)
  %r1281 = call ptr @bs_fs_mkdir(ptr %r1280)
  store ptr %r1281, ptr %r1282
  %r1283 = load ptr, ptr %r1117
  %r1284 = load ptr, ptr %r1124
  %r1285 = call ptr @bs_fs_write(ptr %r1283, ptr %r1284)
  store ptr %r1285, ptr %r1286
  %r1287 = call ptr @bs_list_alloc(i64 0)
  store ptr %r1287, ptr %r1288
  %r1289 = load ptr, ptr %r1170
  %r1290 = getelementptr inbounds i8, ptr %r1289, i64 12
  %r1291 = load i32, ptr %r1290
  %r1292 = zext i32 %r1291 to i64
  %r1293 = getelementptr inbounds i8, ptr %r1289, i64 24
  %r1294 = load ptr, ptr %r1293
  store i64 0, ptr %r1295
  br label %f_c_275
f_c_275:
  %r1297 = load i64, ptr %r1295
  %r1298 = icmp slt i64 %r1297, %r1292
  br i1 %r1298, label %f_b_276, label %f_e_278
f_b_276:
  %r1299 = getelementptr inbounds i64, ptr %r1294, i64 %r1297
  %r1300 = load i64, ptr %r1299
  %r1301 = inttoptr i64 %r1300 to ptr
  store ptr %r1301, ptr %r1296
  %r1302 = load ptr, ptr %r1288
  %r1303 = load ptr, ptr %r1296
  %r1304 = getelementptr inbounds i8, ptr %r1303, i64 16
  %r1305 = load ptr, ptr %r1304
  %r1306 = call ptr @bs_str_concat(ptr %r1305, ptr @.str_37)
  %r1307 = load ptr, ptr %r1296
  %r1308 = getelementptr inbounds i8, ptr %r1307, i64 80
  %r1309 = load ptr, ptr %r1308
  %r1310 = call ptr @bs_str_concat(ptr %r1306, ptr %r1309)
  %r1311 = call ptr @bs_str_concat(ptr %r1310, ptr @.str_105)
  %r1312 = load ptr, ptr %r1176
  %r1313 = call ptr @bs_str_concat(ptr %r1311, ptr %r1312)
  call void @bs_inc_rc(ptr %r1313)
  %r1314 = ptrtoint ptr %r1313 to i64
  %r1315 = call ptr @bs_list_push(ptr %r1302, i64 %r1314)
  store ptr %r1315, ptr %r1288
  br label %f_s_277
f_s_277:
  %r1316 = add i64 %r1297, 1
  store i64 %r1316, ptr %r1295
  br label %f_c_275
f_e_278:
  %r1317 = load ptr, ptr %r1120
  %r1318 = load ptr, ptr %r1288
  %r1319 = call ptr @bs_list_join(ptr %r1318, ptr @.str_35)
  %r1320 = call ptr @bs_str_concat(ptr %r1319, ptr @.str_35)
  %r1321 = call ptr @bs_fs_write(ptr %r1317, ptr %r1320)
  store ptr %r1321, ptr %r1322
  %r1323 = load ptr, ptr %r1170
  %r1324 = getelementptr inbounds i8, ptr %r1323, i64 12
  %r1325 = load i32, ptr %r1324
  %r1326 = zext i32 %r1325 to i64
  store i64 %r1326, ptr %r1327
  %r1328 = load i64, ptr %r1327
  %r1329 = load ptr, ptr %r1181
  %r1330 = call i64 @bs_map_len(ptr %r1329)
  %r1331 = sub i64 %r1328, %r1330
  store i64 %r1331, ptr %r1332
  %r1333 = load i1, ptr %r4
  store i64 0, ptr %r1334
  br i1 %r1333, label %if_t_279, label %if_e_280
if_t_279:
  %r1335 = load i64, ptr %r1332
  %r1336 = call ptr @bs_int_to_str(i64 %r1335)
  %r1337 = call ptr @bs_str_concat(ptr @.str_350, ptr %r1336)
  %r1338 = call ptr @bs_str_concat(ptr %r1337, ptr @.str_173)
  %r1339 = load ptr, ptr %r1181
  %r1340 = call i64 @bs_map_len(ptr %r1339)
  %r1341 = call ptr @bs_int_to_str(i64 %r1340)
  %r1342 = call ptr @bs_str_concat(ptr %r1338, ptr %r1341)
  %r1343 = call ptr @bs_str_concat(ptr %r1342, ptr @.str_346)
  call void @bs_cli_print(ptr %r1343)
  store i64 0, ptr %r1334
  br label %if_x_281
if_e_280:
  %r1344 = load i64, ptr %r1327
  %r1345 = call ptr @bs_int_to_str(i64 %r1344)
  %r1346 = call ptr @bs_str_concat(ptr @.str_347, ptr %r1345)
  %r1347 = call ptr @bs_str_concat(ptr %r1346, ptr @.str_351)
  %r1348 = load i64, ptr %r1332
  %r1349 = call ptr @bs_int_to_str(i64 %r1348)
  %r1350 = call ptr @bs_str_concat(ptr %r1347, ptr %r1349)
  %r1351 = call ptr @bs_str_concat(ptr %r1350, ptr @.str_352)
  %r1352 = load ptr, ptr %r1181
  %r1353 = call i64 @bs_map_len(ptr %r1352)
  %r1354 = call ptr @bs_int_to_str(i64 %r1353)
  %r1355 = call ptr @bs_str_concat(ptr %r1351, ptr %r1354)
  %r1356 = call ptr @bs_str_concat(ptr %r1355, ptr @.str_353)
  call void @bs_cli_print(ptr %r1356)
  store i64 0, ptr %r1334
  br label %if_x_281
if_x_281:
  %r1357 = load i64, ptr %r1334
  %r1358 = load ptr, ptr %r1322
  call void @bs_dec_rc(ptr %r1358)
  %r1359 = load ptr, ptr %r1288
  call void @bs_dec_rc(ptr %r1359)
  %r1360 = load ptr, ptr %r1286
  call void @bs_dec_rc(ptr %r1360)
  %r1361 = load ptr, ptr %r1282
  call void @bs_dec_rc(ptr %r1361)
  %r1362 = load ptr, ptr %r1231
  call void @bs_dec_rc(ptr %r1362)
  %r1363 = load ptr, ptr %r1181
  call void @bs_dec_rc(ptr %r1363)
  %r1364 = load ptr, ptr %r1179
  call void @bs_dec_rc(ptr %r1364)
  %r1365 = load ptr, ptr %r1176
  call void @bs_dec_rc(ptr %r1365)
  %r1366 = load ptr, ptr %r1170
  call void @bs_dec_rc(ptr %r1366)
  %r1367 = load ptr, ptr %r1167
  call void @bs_dec_rc(ptr %r1367)
  %r1368 = load ptr, ptr %r1124
  call void @bs_dec_rc(ptr %r1368)
  %r1369 = load ptr, ptr %r1120
  call void @bs_dec_rc(ptr %r1369)
  %r1370 = load ptr, ptr %r1117
  call void @bs_dec_rc(ptr %r1370)
  %r1371 = load ptr, ptr %r1114
  call void @bs_dec_rc(ptr %r1371)
  %r1372 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r1372)
  %r1373 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r1373)
  %r1374 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r1374)
  %r1375 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1375)
  ret i64 0
if_e_241:
  br label %if_x_242
if_x_242:
  %r1376 = load i64, ptr %r1102
  %r1377 = load ptr, ptr %r307
  %r1378 = call i8 @bs_str_eq(ptr %r1377, ptr @.str_354)
  %r1379 = icmp ne i8 %r1378, 0
  store i64 0, ptr %r1380
  br i1 %r1379, label %if_t_282, label %if_e_283
if_t_282:
  %r1381 = load ptr, ptr %r19
  %r1382 = getelementptr inbounds i8, ptr %r1381, i64 12
  %r1383 = load i32, ptr %r1382
  %r1384 = zext i32 %r1383 to i64
  %r1385 = icmp sgt i64 %r1384, 1
  store i64 0, ptr %r1386
  br i1 %r1385, label %if_t_285, label %if_e_286
if_t_285:
  %r1387 = load ptr, ptr %r19
  %r1388 = getelementptr inbounds i8, ptr %r1387, i64 24
  %r1389 = load ptr, ptr %r1388
  %r1390 = getelementptr inbounds i64, ptr %r1389, i64 1
  %r1391 = load i64, ptr %r1390
  %r1392 = inttoptr i64 %r1391 to ptr
  call void @bs_inc_rc(ptr %r1392)
  %r1393 = ptrtoint ptr %r1392 to i64
  store i64 %r1393, ptr %r1386
  br label %if_x_287
if_e_286:
  %r1394 = ptrtoint ptr @.str_4 to i64
  store i64 %r1394, ptr %r1386
  br label %if_x_287
if_x_287:
  %r1395 = load i64, ptr %r1386
  %r1396 = inttoptr i64 %r1395 to ptr
  store ptr %r1396, ptr %r1397
  call void @bs_inc_rc(ptr %r1396)
  %r1398 = load ptr, ptr %r3
  %r1399 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1398, ptr @.str_355)
  store ptr %r1399, ptr %r1400
  %r1401 = load ptr, ptr %r1400
  %r1402 = call ptr @bs_fs_read_bytes(ptr %r1401)
  %r1403 = getelementptr inbounds i8, ptr %r1402, i64 16
  %r1404 = load i64, ptr %r1403
  %r1405 = icmp eq i64 %r1404, 0
  br i1 %r1405, label %coal_fb_288, label %coal_ok_289
coal_fb_288:
  %r1407 = trunc i64 0 to i32
  %r1408 = call ptr @bs_alloc(i32 2, i32 %r1407, i64 0)
  store ptr %r1408, ptr %r1406
  br label %coal_end_290
coal_ok_289:
  %r1409 = getelementptr inbounds i8, ptr %r1402, i64 24
  %r1410 = load i64, ptr %r1409
  %r1411 = inttoptr i64 %r1410 to ptr
  store ptr %r1411, ptr %r1406
  br label %coal_end_290
coal_end_290:
  %r1412 = load ptr, ptr %r1406
  store ptr %r1412, ptr %r1413
  call void @bs_inc_rc(ptr %r1412)
  %r1414 = load ptr, ptr %r1413
  %r1415 = getelementptr inbounds i8, ptr %r1414, i64 12
  %r1416 = load i32, ptr %r1415
  %r1417 = zext i32 %r1416 to i64
  %r1418 = icmp slt i64 %r1417, 4
  store i64 0, ptr %r1419
  br i1 %r1418, label %if_t_291, label %if_e_292
if_t_291:
  %r1420 = load ptr, ptr %r3
  %r1421 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r1420)
  store ptr %r1421, ptr %r1422
  %r1423 = load ptr, ptr %r1422
  %r1424 = call ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr %r1423)
  store ptr %r1424, ptr %r1413
  %r1425 = load ptr, ptr %r3
  %r1426 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1425, ptr @.str_6)
  %r1427 = call ptr @bs_fs_mkdir(ptr %r1426)
  store ptr %r1427, ptr %r1428
  %r1429 = load ptr, ptr %r1400
  %r1430 = load ptr, ptr %r1413
  %r1431 = call ptr @bs_fs_write_bytes(ptr %r1429, ptr %r1430)
  store ptr %r1431, ptr %r1432
  %r1433 = load ptr, ptr %r1432
  call void @bs_dec_rc(ptr %r1433)
  %r1434 = load ptr, ptr %r1428
  call void @bs_dec_rc(ptr %r1434)
  %r1435 = load ptr, ptr %r1422
  call void @bs_dec_rc(ptr %r1435)
  store i64 0, ptr %r1419
  br label %if_x_293
if_e_292:
  br label %if_x_293
if_x_293:
  %r1436 = load i64, ptr %r1419
  %r1437 = load ptr, ptr %r1413
  %r1438 = load ptr, ptr %r1397
  %r1439 = call ptr @bs_fn_core_bsc_index_bs_search_index_bsc(ptr %r1437, ptr %r1438)
  store ptr %r1439, ptr %r1440
  %r1441 = load ptr, ptr %r1440
  %r1442 = getelementptr inbounds i8, ptr %r1441, i64 12
  %r1443 = load i32, ptr %r1442
  %r1444 = zext i32 %r1443 to i64
  store i64 %r1444, ptr %r1445
  %r1446 = load ptr, ptr %r1413
  %r1447 = getelementptr inbounds i8, ptr %r1446, i64 12
  %r1448 = load i32, ptr %r1447
  %r1449 = zext i32 %r1448 to i64
  store i64 %r1449, ptr %r1450
  %r1451 = load i1, ptr %r4
  store i64 0, ptr %r1452
  br i1 %r1451, label %if_t_294, label %if_e_295
if_t_294:
  %r1453 = load ptr, ptr %r1440
  %r1454 = call ptr @bs_list_join(ptr %r1453, ptr @.str_35)
  %r1455 = call ptr @bs_json_escape(ptr %r1454)
  store ptr %r1455, ptr %r1456
  %r1457 = load i64, ptr %r1445
  %r1458 = call ptr @bs_int_to_str(i64 %r1457)
  %r1459 = call ptr @bs_str_concat(ptr @.str_356, ptr %r1458)
  %r1460 = call ptr @bs_str_concat(ptr %r1459, ptr @.str_357)
  %r1461 = load i64, ptr %r1450
  %r1462 = call ptr @bs_int_to_str(i64 %r1461)
  %r1463 = call ptr @bs_str_concat(ptr %r1460, ptr %r1462)
  %r1464 = call ptr @bs_str_concat(ptr %r1463, ptr @.str_358)
  %r1465 = load ptr, ptr %r1456
  %r1466 = call ptr @bs_str_concat(ptr %r1464, ptr %r1465)
  %r1467 = call ptr @bs_str_concat(ptr %r1466, ptr @.str_213)
  call void @bs_cli_print(ptr %r1467)
  %r1468 = load ptr, ptr %r1456
  call void @bs_dec_rc(ptr %r1468)
  store i64 0, ptr %r1452
  br label %if_x_296
if_e_295:
  %r1469 = load ptr, ptr %r1397
  %r1470 = call ptr @bs_str_concat(ptr @.str_359, ptr %r1469)
  %r1471 = call ptr @bs_str_concat(ptr %r1470, ptr @.str_360)
  %r1472 = load i64, ptr %r1445
  %r1473 = call ptr @bs_int_to_str(i64 %r1472)
  %r1474 = call ptr @bs_str_concat(ptr %r1471, ptr %r1473)
  %r1475 = call ptr @bs_str_concat(ptr %r1474, ptr @.str_361)
  %r1476 = load i64, ptr %r1450
  %r1477 = call ptr @bs_int_to_str(i64 %r1476)
  %r1478 = call ptr @bs_str_concat(ptr %r1475, ptr %r1477)
  %r1479 = call ptr @bs_str_concat(ptr %r1478, ptr @.str_362)
  call void @bs_cli_print(ptr %r1479)
  %r1480 = load ptr, ptr %r1440
  %r1481 = getelementptr inbounds i8, ptr %r1480, i64 12
  %r1482 = load i32, ptr %r1481
  %r1483 = zext i32 %r1482 to i64
  %r1484 = getelementptr inbounds i8, ptr %r1480, i64 24
  %r1485 = load ptr, ptr %r1484
  store i64 0, ptr %r1486
  br label %f_c_297
f_c_297:
  %r1488 = load i64, ptr %r1486
  %r1489 = icmp slt i64 %r1488, %r1483
  br i1 %r1489, label %f_b_298, label %f_e_300
f_b_298:
  %r1490 = getelementptr inbounds i64, ptr %r1485, i64 %r1488
  %r1491 = load i64, ptr %r1490
  %r1492 = inttoptr i64 %r1491 to ptr
  store ptr %r1492, ptr %r1487
  %r1493 = load ptr, ptr %r1487
  %r1494 = call ptr @bs_str_concat(ptr @.str_263, ptr %r1493)
  call void @bs_cli_print(ptr %r1494)
  br label %f_s_299
f_s_299:
  %r1495 = add i64 %r1488, 1
  store i64 %r1495, ptr %r1486
  br label %f_c_297
f_e_300:
  store i64 0, ptr %r1452
  br label %if_x_296
if_x_296:
  %r1496 = load i64, ptr %r1452
  %r1497 = load ptr, ptr %r1440
  call void @bs_dec_rc(ptr %r1497)
  %r1498 = load ptr, ptr %r1413
  call void @bs_dec_rc(ptr %r1498)
  %r1499 = load ptr, ptr %r1400
  call void @bs_dec_rc(ptr %r1499)
  %r1500 = load ptr, ptr %r1397
  call void @bs_dec_rc(ptr %r1500)
  %r1501 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r1501)
  %r1502 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r1502)
  %r1503 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r1503)
  %r1504 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1504)
  ret i64 0
if_e_283:
  br label %if_x_284
if_x_284:
  %r1505 = load i64, ptr %r1380
  %r1506 = load ptr, ptr %r307
  %r1507 = call i8 @bs_str_eq(ptr %r1506, ptr @.str_363)
  %r1508 = icmp ne i8 %r1507, 0
  store i64 0, ptr %r1509
  br i1 %r1508, label %if_t_301, label %if_e_302
if_t_301:
  %r1510 = load ptr, ptr %r3
  %r1511 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1510, ptr @.str_51)
  %r1512 = call ptr @bs_fs_read(ptr %r1511)
  %r1513 = getelementptr inbounds i8, ptr %r1512, i64 16
  %r1514 = load i64, ptr %r1513
  %r1515 = icmp eq i64 %r1514, 0
  br i1 %r1515, label %coal_fb_304, label %coal_ok_305
coal_fb_304:
  store ptr @.str_4, ptr %r1516
  br label %coal_end_306
coal_ok_305:
  %r1517 = getelementptr inbounds i8, ptr %r1512, i64 24
  %r1518 = load i64, ptr %r1517
  %r1519 = inttoptr i64 %r1518 to ptr
  store ptr %r1519, ptr %r1516
  br label %coal_end_306
coal_end_306:
  %r1520 = load ptr, ptr %r1516
  store ptr %r1520, ptr %r1521
  call void @bs_inc_rc(ptr %r1520)
  %r1522 = load ptr, ptr %r1521
  %r1523 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1522)
  store ptr %r1523, ptr %r1524
  %r1525 = load ptr, ptr %r19
  %r1526 = getelementptr inbounds i8, ptr %r1525, i64 12
  %r1527 = load i32, ptr %r1526
  %r1528 = zext i32 %r1527 to i64
  %r1529 = icmp sgt i64 %r1528, 1
  store i64 0, ptr %r1530
  br i1 %r1529, label %if_t_307, label %if_e_308
if_t_307:
  %r1531 = load ptr, ptr %r19
  %r1532 = getelementptr inbounds i8, ptr %r1531, i64 24
  %r1533 = load ptr, ptr %r1532
  %r1534 = getelementptr inbounds i64, ptr %r1533, i64 1
  %r1535 = load i64, ptr %r1534
  %r1536 = inttoptr i64 %r1535 to ptr
  call void @bs_inc_rc(ptr %r1536)
  %r1537 = ptrtoint ptr %r1536 to i64
  store i64 %r1537, ptr %r1530
  br label %if_x_309
if_e_308:
  %r1538 = load ptr, ptr %r3
  %r1539 = load ptr, ptr %r1524
  %r1540 = getelementptr inbounds i8, ptr %r1539, i64 16
  %r1541 = load ptr, ptr %r1540
  %r1542 = call ptr @bs_str_concat(ptr @.str_208, ptr %r1541)
  %r1543 = call ptr @bs_str_concat(ptr %r1542, ptr @.str_364)
  %r1544 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1538, ptr %r1543)
  %r1545 = ptrtoint ptr %r1544 to i64
  store i64 %r1545, ptr %r1530
  br label %if_x_309
if_x_309:
  %r1546 = load i64, ptr %r1530
  %r1547 = inttoptr i64 %r1546 to ptr
  store ptr %r1547, ptr %r1548
  call void @bs_inc_rc(ptr %r1547)
  %r1549 = load ptr, ptr %r3
  %r1550 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r1549)
  store ptr %r1550, ptr %r1551
  %r1552 = load ptr, ptr %r1521
  %r1553 = call i8 @bs_str_eq(ptr %r1552, ptr @.str_4)
  %r1554 = icmp ne i8 %r1553, 0
  %r1555 = xor i1 %r1554, true
  store i64 0, ptr %r1556
  br i1 %r1555, label %if_t_310, label %if_e_311
if_t_310:
  %r1557 = load ptr, ptr %r1551
  %r1558 = load ptr, ptr %r1521
  call void @bs_inc_rc(ptr %r1558)
  %r1559 = ptrtoint ptr %r1558 to i64
  %r1560 = call ptr @bs_map_set_mut(ptr %r1557, ptr @.str_51, i64 %r1559)
  store ptr %r1560, ptr %r1551
  store i64 0, ptr %r1556
  br label %if_x_312
if_e_311:
  br label %if_x_312
if_x_312:
  %r1561 = load i64, ptr %r1556
  store i64 0, ptr %r1562
  %r1563 = load ptr, ptr %r1551
  %r1564 = call ptr @bs_map_keys(ptr %r1563)
  %r1565 = getelementptr inbounds i8, ptr %r1564, i64 12
  %r1566 = load i32, ptr %r1565
  %r1567 = zext i32 %r1566 to i64
  %r1568 = getelementptr inbounds i8, ptr %r1564, i64 24
  %r1569 = load ptr, ptr %r1568
  store i64 0, ptr %r1570
  br label %f_c_313
f_c_313:
  %r1572 = load i64, ptr %r1570
  %r1573 = icmp slt i64 %r1572, %r1567
  br i1 %r1573, label %f_b_314, label %f_e_316
f_b_314:
  %r1574 = getelementptr inbounds i64, ptr %r1569, i64 %r1572
  %r1575 = load i64, ptr %r1574
  %r1576 = inttoptr i64 %r1575 to ptr
  store ptr %r1576, ptr %r1571
  %r1577 = load ptr, ptr %r1551
  %r1578 = load ptr, ptr %r1571
  %r1579 = call ptr @bs_map_get(ptr %r1577, ptr %r1578)
  %r1580 = getelementptr inbounds i8, ptr %r1579, i64 16
  %r1581 = load i64, ptr %r1580
  %r1582 = icmp eq i64 %r1581, 0
  br i1 %r1582, label %coal_fb_317, label %coal_ok_318
coal_fb_317:
  store ptr @.str_4, ptr %r1583
  br label %coal_end_319
coal_ok_318:
  %r1584 = getelementptr inbounds i8, ptr %r1579, i64 24
  %r1585 = load i64, ptr %r1584
  %r1586 = inttoptr i64 %r1585 to ptr
  store ptr %r1586, ptr %r1583
  br label %coal_end_319
coal_end_319:
  %r1587 = load ptr, ptr %r1583
  store ptr %r1587, ptr %r1588
  call void @bs_inc_rc(ptr %r1587)
  %r1589 = load i64, ptr %r1562
  %r1590 = load ptr, ptr %r1588
  %r1591 = getelementptr inbounds i8, ptr %r1590, i64 12
  %r1592 = load i32, ptr %r1591
  %r1593 = zext i32 %r1592 to i64
  %r1594 = add i64 %r1589, %r1593
  store i64 %r1594, ptr %r1562
  %r1595 = load ptr, ptr %r1588
  call void @bs_dec_rc(ptr %r1595)
  br label %f_s_315
f_s_315:
  %r1596 = add i64 %r1572, 1
  store i64 %r1596, ptr %r1570
  br label %f_c_313
f_e_316:
  %r1597 = load ptr, ptr %r1551
  %r1598 = call ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr %r1597)
  store ptr %r1598, ptr %r1599
  %r1600 = load ptr, ptr %r3
  %r1601 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1600, ptr @.str_7)
  %r1602 = call ptr @bs_fs_mkdir(ptr %r1601)
  store ptr %r1602, ptr %r1603
  %r1604 = load ptr, ptr %r1548
  %r1605 = load ptr, ptr %r1599
  %r1606 = call ptr @bs_fs_write_bytes(ptr %r1604, ptr %r1605)
  store ptr %r1606, ptr %r1607
  %r1608 = load ptr, ptr %r1599
  %r1609 = getelementptr inbounds i8, ptr %r1608, i64 12
  %r1610 = load i32, ptr %r1609
  %r1611 = zext i32 %r1610 to i64
  store i64 %r1611, ptr %r1612
  %r1613 = load ptr, ptr %r1551
  %r1614 = call i64 @bs_map_len(ptr %r1613)
  store i64 %r1614, ptr %r1615
  %r1616 = load i64, ptr %r1562
  %r1617 = icmp sgt i64 %r1616, 0
  store i64 0, ptr %r1618
  br i1 %r1617, label %if_t_320, label %if_e_321
if_t_320:
  %r1619 = load i64, ptr %r1612
  %r1620 = mul i64 %r1619, 100
  %r1621 = load i64, ptr %r1562
  %r1622 = sdiv i64 %r1620, %r1621
  store i64 %r1622, ptr %r1618
  br label %if_x_322
if_e_321:
  store i64 100, ptr %r1618
  br label %if_x_322
if_x_322:
  %r1623 = load i64, ptr %r1618
  store i64 %r1623, ptr %r1624
  %r1625 = load i64, ptr %r1615
  %r1626 = call ptr @bs_int_to_str(i64 %r1625)
  %r1627 = call ptr @bs_str_concat(ptr @.str_365, ptr %r1626)
  %r1628 = call ptr @bs_str_concat(ptr %r1627, ptr @.str_366)
  %r1629 = load ptr, ptr %r1548
  %r1630 = call ptr @bs_str_concat(ptr %r1628, ptr %r1629)
  %r1631 = call ptr @bs_str_concat(ptr %r1630, ptr @.str_174)
  %r1632 = load i64, ptr %r1562
  %r1633 = call ptr @bs_int_to_str(i64 %r1632)
  %r1634 = call ptr @bs_str_concat(ptr %r1631, ptr %r1633)
  %r1635 = call ptr @bs_str_concat(ptr %r1634, ptr @.str_367)
  %r1636 = load i64, ptr %r1612
  %r1637 = call ptr @bs_int_to_str(i64 %r1636)
  %r1638 = call ptr @bs_str_concat(ptr %r1635, ptr %r1637)
  %r1639 = call ptr @bs_str_concat(ptr %r1638, ptr @.str_368)
  %r1640 = load i64, ptr %r1624
  %r1641 = call ptr @bs_int_to_str(i64 %r1640)
  %r1642 = call ptr @bs_str_concat(ptr %r1639, ptr %r1641)
  %r1643 = call ptr @bs_str_concat(ptr %r1642, ptr @.str_369)
  call void @bs_cli_print(ptr %r1643)
  %r1644 = load ptr, ptr %r1607
  call void @bs_dec_rc(ptr %r1644)
  %r1645 = load ptr, ptr %r1603
  call void @bs_dec_rc(ptr %r1645)
  %r1646 = load ptr, ptr %r1599
  call void @bs_dec_rc(ptr %r1646)
  %r1647 = load ptr, ptr %r1551
  call void @bs_dec_rc(ptr %r1647)
  %r1648 = load ptr, ptr %r1548
  call void @bs_dec_rc(ptr %r1648)
  %r1649 = load ptr, ptr %r1524
  call void @bs_dec_rc(ptr %r1649)
  %r1650 = load ptr, ptr %r1521
  call void @bs_dec_rc(ptr %r1650)
  %r1651 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r1651)
  %r1652 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r1652)
  %r1653 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r1653)
  %r1654 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1654)
  ret i64 0
if_e_302:
  br label %if_x_303
if_x_303:
  %r1655 = load i64, ptr %r1509
  %r1656 = load ptr, ptr %r307
  %r1657 = call i8 @bs_str_eq(ptr %r1656, ptr @.str_370)
  %r1658 = icmp ne i8 %r1657, 0
  store i64 0, ptr %r1659
  br i1 %r1658, label %if_t_323, label %if_e_324
if_t_323:
  %r1660 = load ptr, ptr %r19
  %r1661 = getelementptr inbounds i8, ptr %r1660, i64 12
  %r1662 = load i32, ptr %r1661
  %r1663 = zext i32 %r1662 to i64
  %r1664 = icmp sgt i64 %r1663, 1
  store i64 0, ptr %r1665
  br i1 %r1664, label %if_t_326, label %if_e_327
if_t_326:
  %r1666 = load ptr, ptr %r19
  %r1667 = getelementptr inbounds i8, ptr %r1666, i64 24
  %r1668 = load ptr, ptr %r1667
  %r1669 = getelementptr inbounds i64, ptr %r1668, i64 1
  %r1670 = load i64, ptr %r1669
  %r1671 = inttoptr i64 %r1670 to ptr
  call void @bs_inc_rc(ptr %r1671)
  %r1672 = ptrtoint ptr %r1671 to i64
  store i64 %r1672, ptr %r1665
  br label %if_x_328
if_e_327:
  %r1673 = ptrtoint ptr @.str_4 to i64
  store i64 %r1673, ptr %r1665
  br label %if_x_328
if_x_328:
  %r1674 = load i64, ptr %r1665
  %r1675 = inttoptr i64 %r1674 to ptr
  store ptr %r1675, ptr %r1676
  call void @bs_inc_rc(ptr %r1675)
  %r1677 = load ptr, ptr %r19
  %r1678 = getelementptr inbounds i8, ptr %r1677, i64 12
  %r1679 = load i32, ptr %r1678
  %r1680 = zext i32 %r1679 to i64
  %r1681 = icmp sgt i64 %r1680, 2
  store i64 0, ptr %r1682
  br i1 %r1681, label %if_t_329, label %if_e_330
if_t_329:
  %r1683 = load ptr, ptr %r19
  %r1684 = getelementptr inbounds i8, ptr %r1683, i64 24
  %r1685 = load ptr, ptr %r1684
  %r1686 = getelementptr inbounds i64, ptr %r1685, i64 2
  %r1687 = load i64, ptr %r1686
  %r1688 = inttoptr i64 %r1687 to ptr
  call void @bs_inc_rc(ptr %r1688)
  %r1689 = ptrtoint ptr %r1688 to i64
  store i64 %r1689, ptr %r1682
  br label %if_x_331
if_e_330:
  %r1690 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r1690)
  %r1691 = ptrtoint ptr %r1690 to i64
  store i64 %r1691, ptr %r1682
  br label %if_x_331
if_x_331:
  %r1692 = load i64, ptr %r1682
  %r1693 = inttoptr i64 %r1692 to ptr
  store ptr %r1693, ptr %r1694
  call void @bs_inc_rc(ptr %r1693)
  %r1695 = load ptr, ptr %r1676
  %r1696 = call ptr @bs_fs_read_bytes(ptr %r1695)
  %r1697 = getelementptr inbounds i8, ptr %r1696, i64 16
  %r1698 = load i64, ptr %r1697
  %r1699 = icmp eq i64 %r1698, 0
  br i1 %r1699, label %coal_fb_332, label %coal_ok_333
coal_fb_332:
  %r1701 = trunc i64 0 to i32
  %r1702 = call ptr @bs_alloc(i32 2, i32 %r1701, i64 0)
  store ptr %r1702, ptr %r1700
  br label %coal_end_334
coal_ok_333:
  %r1703 = getelementptr inbounds i8, ptr %r1696, i64 24
  %r1704 = load i64, ptr %r1703
  %r1705 = inttoptr i64 %r1704 to ptr
  store ptr %r1705, ptr %r1700
  br label %coal_end_334
coal_end_334:
  %r1706 = load ptr, ptr %r1700
  store ptr %r1706, ptr %r1707
  call void @bs_inc_rc(ptr %r1706)
  %r1708 = load ptr, ptr %r1707
  %r1709 = call ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr %r1708)
  store ptr %r1709, ptr %r1710
  %r1711 = load ptr, ptr %r1710
  %r1712 = call ptr @bs_map_keys(ptr %r1711)
  store ptr %r1712, ptr %r1713
  %r1714 = load ptr, ptr %r1713
  %r1715 = getelementptr inbounds i8, ptr %r1714, i64 12
  %r1716 = load i32, ptr %r1715
  %r1717 = zext i32 %r1716 to i64
  %r1718 = getelementptr inbounds i8, ptr %r1714, i64 24
  %r1719 = load ptr, ptr %r1718
  store i64 0, ptr %r1720
  br label %f_c_335
f_c_335:
  %r1722 = load i64, ptr %r1720
  %r1723 = icmp slt i64 %r1722, %r1717
  br i1 %r1723, label %f_b_336, label %f_e_338
f_b_336:
  %r1724 = getelementptr inbounds i64, ptr %r1719, i64 %r1722
  %r1725 = load i64, ptr %r1724
  %r1726 = inttoptr i64 %r1725 to ptr
  store ptr %r1726, ptr %r1721
  %r1727 = load ptr, ptr %r1710
  %r1728 = load ptr, ptr %r1721
  %r1729 = call ptr @bs_map_get(ptr %r1727, ptr %r1728)
  %r1730 = getelementptr inbounds i8, ptr %r1729, i64 16
  %r1731 = load i64, ptr %r1730
  %r1732 = icmp eq i64 %r1731, 0
  br i1 %r1732, label %coal_fb_339, label %coal_ok_340
coal_fb_339:
  store ptr @.str_4, ptr %r1733
  br label %coal_end_341
coal_ok_340:
  %r1734 = getelementptr inbounds i8, ptr %r1729, i64 24
  %r1735 = load i64, ptr %r1734
  %r1736 = inttoptr i64 %r1735 to ptr
  store ptr %r1736, ptr %r1733
  br label %coal_end_341
coal_end_341:
  %r1737 = load ptr, ptr %r1733
  store ptr %r1737, ptr %r1738
  call void @bs_inc_rc(ptr %r1737)
  %r1739 = load ptr, ptr %r1694
  %r1740 = load ptr, ptr %r1721
  %r1741 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1739, ptr %r1740)
  %r1742 = load ptr, ptr %r1738
  %r1743 = call ptr @bs_fs_write(ptr %r1741, ptr %r1742)
  store ptr %r1743, ptr %r1744
  %r1745 = load ptr, ptr %r1744
  call void @bs_dec_rc(ptr %r1745)
  %r1746 = load ptr, ptr %r1738
  call void @bs_dec_rc(ptr %r1746)
  br label %f_s_337
f_s_337:
  %r1747 = add i64 %r1722, 1
  store i64 %r1747, ptr %r1720
  br label %f_c_335
f_e_338:
  %r1748 = load ptr, ptr %r1713
  %r1749 = getelementptr inbounds i8, ptr %r1748, i64 12
  %r1750 = load i32, ptr %r1749
  %r1751 = zext i32 %r1750 to i64
  store i64 %r1751, ptr %r1752
  %r1753 = load i64, ptr %r1752
  %r1754 = call ptr @bs_int_to_str(i64 %r1753)
  %r1755 = call ptr @bs_str_concat(ptr @.str_371, ptr %r1754)
  %r1756 = call ptr @bs_str_concat(ptr %r1755, ptr @.str_372)
  %r1757 = load ptr, ptr %r1676
  %r1758 = call ptr @bs_str_concat(ptr %r1756, ptr %r1757)
  %r1759 = call ptr @bs_str_concat(ptr %r1758, ptr @.str_264)
  %r1760 = load ptr, ptr %r1694
  %r1761 = call ptr @bs_str_concat(ptr %r1759, ptr %r1760)
  call void @bs_cli_print(ptr %r1761)
  %r1762 = load ptr, ptr %r1713
  call void @bs_dec_rc(ptr %r1762)
  %r1763 = load ptr, ptr %r1710
  call void @bs_dec_rc(ptr %r1763)
  %r1764 = load ptr, ptr %r1707
  call void @bs_dec_rc(ptr %r1764)
  %r1765 = load ptr, ptr %r1694
  call void @bs_dec_rc(ptr %r1765)
  %r1766 = load ptr, ptr %r1676
  call void @bs_dec_rc(ptr %r1766)
  %r1767 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r1767)
  %r1768 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r1768)
  %r1769 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r1769)
  %r1770 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1770)
  ret i64 0
if_e_324:
  br label %if_x_325
if_x_325:
  %r1771 = load i64, ptr %r1659
  %r1772 = load ptr, ptr %r307
  %r1773 = call i8 @bs_str_eq(ptr %r1772, ptr @.str_373)
  %r1774 = icmp ne i8 %r1773, 0
  store i64 0, ptr %r1775
  br i1 %r1774, label %if_t_342, label %if_e_343
if_t_342:
  %r1776 = load ptr, ptr %r19
  %r1777 = getelementptr inbounds i8, ptr %r1776, i64 12
  %r1778 = load i32, ptr %r1777
  %r1779 = zext i32 %r1778 to i64
  %r1780 = icmp sgt i64 %r1779, 1
  store i64 0, ptr %r1781
  br i1 %r1780, label %if_t_345, label %if_e_346
if_t_345:
  %r1782 = load ptr, ptr %r19
  %r1783 = getelementptr inbounds i8, ptr %r1782, i64 24
  %r1784 = load ptr, ptr %r1783
  %r1785 = getelementptr inbounds i64, ptr %r1784, i64 1
  %r1786 = load i64, ptr %r1785
  %r1787 = inttoptr i64 %r1786 to ptr
  call void @bs_inc_rc(ptr %r1787)
  %r1788 = ptrtoint ptr %r1787 to i64
  store i64 %r1788, ptr %r1781
  br label %if_x_347
if_e_346:
  %r1789 = ptrtoint ptr @.str_4 to i64
  store i64 %r1789, ptr %r1781
  br label %if_x_347
if_x_347:
  %r1790 = load i64, ptr %r1781
  %r1791 = inttoptr i64 %r1790 to ptr
  store ptr %r1791, ptr %r1792
  call void @bs_inc_rc(ptr %r1791)
  %r1793 = load ptr, ptr %r19
  %r1794 = getelementptr inbounds i8, ptr %r1793, i64 12
  %r1795 = load i32, ptr %r1794
  %r1796 = zext i32 %r1795 to i64
  %r1797 = icmp sgt i64 %r1796, 2
  store i64 0, ptr %r1798
  br i1 %r1797, label %if_t_348, label %if_e_349
if_t_348:
  %r1799 = load ptr, ptr %r19
  %r1800 = getelementptr inbounds i8, ptr %r1799, i64 24
  %r1801 = load ptr, ptr %r1800
  %r1802 = getelementptr inbounds i64, ptr %r1801, i64 2
  %r1803 = load i64, ptr %r1802
  %r1804 = inttoptr i64 %r1803 to ptr
  call void @bs_inc_rc(ptr %r1804)
  %r1805 = ptrtoint ptr %r1804 to i64
  store i64 %r1805, ptr %r1798
  br label %if_x_350
if_e_349:
  %r1806 = load ptr, ptr %r3
  %r1807 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1806, ptr @.str_374)
  %r1808 = ptrtoint ptr %r1807 to i64
  store i64 %r1808, ptr %r1798
  br label %if_x_350
if_x_350:
  %r1809 = load i64, ptr %r1798
  %r1810 = inttoptr i64 %r1809 to ptr
  store ptr %r1810, ptr %r1811
  call void @bs_inc_rc(ptr %r1810)
  %r1812 = load ptr, ptr %r19
  %r1813 = getelementptr inbounds i8, ptr %r1812, i64 12
  %r1814 = load i32, ptr %r1813
  %r1815 = zext i32 %r1814 to i64
  %r1816 = icmp sgt i64 %r1815, 3
  store i64 0, ptr %r1817
  br i1 %r1816, label %if_t_351, label %if_e_352
if_t_351:
  %r1818 = load ptr, ptr %r19
  %r1819 = getelementptr inbounds i8, ptr %r1818, i64 24
  %r1820 = load ptr, ptr %r1819
  %r1821 = getelementptr inbounds i64, ptr %r1820, i64 3
  %r1822 = load i64, ptr %r1821
  %r1823 = inttoptr i64 %r1822 to ptr
  call void @bs_inc_rc(ptr %r1823)
  %r1824 = ptrtoint ptr %r1823 to i64
  store i64 %r1824, ptr %r1817
  br label %if_x_353
if_e_352:
  %r1825 = ptrtoint ptr @.str_375 to i64
  store i64 %r1825, ptr %r1817
  br label %if_x_353
if_x_353:
  %r1826 = load i64, ptr %r1817
  %r1827 = inttoptr i64 %r1826 to ptr
  store ptr %r1827, ptr %r1828
  call void @bs_inc_rc(ptr %r1827)
  %r1829 = load ptr, ptr %r1792
  %r1830 = call ptr @bs_fs_read_bytes(ptr %r1829)
  %r1831 = getelementptr inbounds i8, ptr %r1830, i64 16
  %r1832 = load i64, ptr %r1831
  %r1833 = icmp eq i64 %r1832, 0
  br i1 %r1833, label %coal_fb_354, label %coal_ok_355
coal_fb_354:
  %r1835 = trunc i64 0 to i32
  %r1836 = call ptr @bs_alloc(i32 2, i32 %r1835, i64 0)
  store ptr %r1836, ptr %r1834
  br label %coal_end_356
coal_ok_355:
  %r1837 = getelementptr inbounds i8, ptr %r1830, i64 24
  %r1838 = load i64, ptr %r1837
  %r1839 = inttoptr i64 %r1838 to ptr
  store ptr %r1839, ptr %r1834
  br label %coal_end_356
coal_end_356:
  %r1840 = load ptr, ptr %r1834
  store ptr %r1840, ptr %r1841
  call void @bs_inc_rc(ptr %r1840)
  %r1842 = load ptr, ptr %r1841
  %r1843 = getelementptr inbounds i8, ptr %r1842, i64 12
  %r1844 = load i32, ptr %r1843
  %r1845 = zext i32 %r1844 to i64
  %r1846 = icmp eq i64 %r1845, 0
  store i64 0, ptr %r1847
  br i1 %r1846, label %if_t_357, label %if_e_358
if_t_357:
  %r1848 = load ptr, ptr %r1792
  %r1849 = call ptr @bs_str_concat(ptr @.str_376, ptr %r1848)
  %r1850 = call ptr @bs_str_concat(ptr %r1849, ptr @.str_50)
  call void @bs_cli_print(ptr %r1850)
  %r1851 = load ptr, ptr %r1841
  call void @bs_dec_rc(ptr %r1851)
  %r1852 = load ptr, ptr %r1828
  call void @bs_dec_rc(ptr %r1852)
  %r1853 = load ptr, ptr %r1811
  call void @bs_dec_rc(ptr %r1853)
  %r1854 = load ptr, ptr %r1792
  call void @bs_dec_rc(ptr %r1854)
  %r1855 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r1855)
  %r1856 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r1856)
  %r1857 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r1857)
  %r1858 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1858)
  ret i64 1
if_e_358:
  br label %if_x_359
if_x_359:
  %r1859 = load i64, ptr %r1847
  %r1860 = load ptr, ptr %r1828
  %r1861 = load ptr, ptr %r1792
  %r1862 = load ptr, ptr %r1841
  %r1863 = call ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr %r1860, ptr %r1861, ptr %r1862)
  store ptr %r1863, ptr %r1864
  %r1865 = load ptr, ptr %r1811
  %r1866 = load ptr, ptr %r1864
  %r1867 = call ptr @bs_fs_write(ptr %r1865, ptr %r1866)
  store ptr %r1867, ptr %r1868
  %r1869 = load ptr, ptr %r1841
  %r1870 = getelementptr inbounds i8, ptr %r1869, i64 12
  %r1871 = load i32, ptr %r1870
  %r1872 = zext i32 %r1871 to i64
  store i64 %r1872, ptr %r1873
  %r1874 = load ptr, ptr %r1792
  %r1875 = call ptr @bs_str_concat(ptr @.str_377, ptr %r1874)
  %r1876 = call ptr @bs_str_concat(ptr %r1875, ptr @.str_174)
  %r1877 = load i64, ptr %r1873
  %r1878 = call ptr @bs_int_to_str(i64 %r1877)
  %r1879 = call ptr @bs_str_concat(ptr %r1876, ptr %r1878)
  %r1880 = call ptr @bs_str_concat(ptr %r1879, ptr @.str_378)
  %r1881 = load ptr, ptr %r1811
  %r1882 = call ptr @bs_str_concat(ptr %r1880, ptr %r1881)
  %r1883 = call ptr @bs_str_concat(ptr %r1882, ptr @.str_379)
  %r1884 = load ptr, ptr %r1828
  %r1885 = call ptr @bs_str_concat(ptr %r1883, ptr %r1884)
  %r1886 = call ptr @bs_str_concat(ptr %r1885, ptr @.str_380)
  call void @bs_cli_print(ptr %r1886)
  %r1887 = load ptr, ptr %r1868
  call void @bs_dec_rc(ptr %r1887)
  %r1888 = load ptr, ptr %r1864
  call void @bs_dec_rc(ptr %r1888)
  %r1889 = load ptr, ptr %r1841
  call void @bs_dec_rc(ptr %r1889)
  %r1890 = load ptr, ptr %r1828
  call void @bs_dec_rc(ptr %r1890)
  %r1891 = load ptr, ptr %r1811
  call void @bs_dec_rc(ptr %r1891)
  %r1892 = load ptr, ptr %r1792
  call void @bs_dec_rc(ptr %r1892)
  %r1893 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r1893)
  %r1894 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r1894)
  %r1895 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r1895)
  %r1896 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1896)
  ret i64 0
if_e_343:
  br label %if_x_344
if_x_344:
  %r1897 = load i64, ptr %r1775
  %r1898 = load ptr, ptr %r307
  %r1899 = call i8 @bs_str_eq(ptr %r1898, ptr @.str_381)
  %r1900 = icmp ne i8 %r1899, 0
  store i64 0, ptr %r1901
  br i1 %r1900, label %if_t_360, label %if_e_361
if_t_360:
  %r1902 = load ptr, ptr %r19
  %r1903 = getelementptr inbounds i8, ptr %r1902, i64 12
  %r1904 = load i32, ptr %r1903
  %r1905 = zext i32 %r1904 to i64
  %r1906 = icmp sgt i64 %r1905, 1
  store i64 0, ptr %r1907
  br i1 %r1906, label %if_t_363, label %if_e_364
if_t_363:
  %r1908 = load ptr, ptr %r19
  %r1909 = getelementptr inbounds i8, ptr %r1908, i64 24
  %r1910 = load ptr, ptr %r1909
  %r1911 = getelementptr inbounds i64, ptr %r1910, i64 1
  %r1912 = load i64, ptr %r1911
  %r1913 = inttoptr i64 %r1912 to ptr
  call void @bs_inc_rc(ptr %r1913)
  %r1914 = ptrtoint ptr %r1913 to i64
  store i64 %r1914, ptr %r1907
  br label %if_x_365
if_e_364:
  %r1915 = ptrtoint ptr @.str_4 to i64
  store i64 %r1915, ptr %r1907
  br label %if_x_365
if_x_365:
  %r1916 = load i64, ptr %r1907
  %r1917 = inttoptr i64 %r1916 to ptr
  store ptr %r1917, ptr %r1918
  call void @bs_inc_rc(ptr %r1917)
  %r1919 = load ptr, ptr %r3
  %r1920 = load ptr, ptr %r1918
  %r1921 = load i1, ptr %r4
  %r1922 = load i1, ptr %r9
  %r1923 = call i64 @bs_fn_boundaries_main_bs_run_native_tests(ptr %r1919, ptr %r1920, i1 %r1921, i1 %r1922)
  %r1924 = load ptr, ptr %r1918
  call void @bs_dec_rc(ptr %r1924)
  %r1925 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r1925)
  %r1926 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r1926)
  %r1927 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r1927)
  %r1928 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1928)
  ret i64 %r1923
if_e_361:
  br label %if_x_362
if_x_362:
  %r1929 = load i64, ptr %r1901
  %r1930 = load ptr, ptr %r307
  %r1931 = call i8 @bs_str_eq(ptr %r1930, ptr @.str_382)
  %r1932 = icmp ne i8 %r1931, 0
  store i64 0, ptr %r1933
  br i1 %r1932, label %if_t_366, label %if_e_367
if_t_366:
  %r1934 = load ptr, ptr %r3
  %r1935 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1934, ptr @.str_51)
  %r1936 = call ptr @bs_fs_read(ptr %r1935)
  %r1937 = getelementptr inbounds i8, ptr %r1936, i64 16
  %r1938 = load i64, ptr %r1937
  %r1939 = icmp eq i64 %r1938, 0
  br i1 %r1939, label %coal_fb_369, label %coal_ok_370
coal_fb_369:
  store ptr @.str_4, ptr %r1940
  br label %coal_end_371
coal_ok_370:
  %r1941 = getelementptr inbounds i8, ptr %r1936, i64 24
  %r1942 = load i64, ptr %r1941
  %r1943 = inttoptr i64 %r1942 to ptr
  store ptr %r1943, ptr %r1940
  br label %coal_end_371
coal_end_371:
  %r1944 = load ptr, ptr %r1940
  store ptr %r1944, ptr %r1945
  call void @bs_inc_rc(ptr %r1944)
  %r1946 = load ptr, ptr %r1945
  %r1947 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1946)
  store ptr %r1947, ptr %r1948
  %r1949 = load i1, ptr %r6
  store i64 0, ptr %r1950
  br i1 %r1949, label %if_t_372, label %if_e_373
if_t_372:
  %r1951 = ptrtoint ptr @.str_168 to i64
  store i64 %r1951, ptr %r1950
  br label %if_x_374
if_e_373:
  %r1952 = ptrtoint ptr @.str_209 to i64
  store i64 %r1952, ptr %r1950
  br label %if_x_374
if_x_374:
  %r1953 = load i64, ptr %r1950
  %r1954 = inttoptr i64 %r1953 to ptr
  store ptr %r1954, ptr %r1955
  call void @bs_inc_rc(ptr %r1954)
  %r1956 = load ptr, ptr %r15
  %r1957 = call i8 @bs_str_eq(ptr %r1956, ptr @.str_4)
  %r1958 = icmp ne i8 %r1957, 0
  %r1959 = xor i1 %r1958, true
  store i64 0, ptr %r1960
  br i1 %r1959, label %if_t_375, label %if_e_376
if_t_375:
  %r1961 = load ptr, ptr %r15
  call void @bs_inc_rc(ptr %r1961)
  %r1962 = ptrtoint ptr %r1961 to i64
  store i64 %r1962, ptr %r1960
  br label %if_x_377
if_e_376:
  %r1963 = load ptr, ptr %r19
  %r1964 = getelementptr inbounds i8, ptr %r1963, i64 12
  %r1965 = load i32, ptr %r1964
  %r1966 = zext i32 %r1965 to i64
  %r1967 = icmp sgt i64 %r1966, 1
  store i64 0, ptr %r1968
  br i1 %r1967, label %if_t_378, label %if_e_379
if_t_378:
  %r1969 = load ptr, ptr %r19
  %r1970 = getelementptr inbounds i8, ptr %r1969, i64 24
  %r1971 = load ptr, ptr %r1970
  %r1972 = getelementptr inbounds i64, ptr %r1971, i64 1
  %r1973 = load i64, ptr %r1972
  %r1974 = inttoptr i64 %r1973 to ptr
  call void @bs_inc_rc(ptr %r1974)
  %r1975 = ptrtoint ptr %r1974 to i64
  store i64 %r1975, ptr %r1968
  br label %if_x_380
if_e_379:
  %r1976 = load ptr, ptr %r3
  %r1977 = load ptr, ptr %r1948
  %r1978 = getelementptr inbounds i8, ptr %r1977, i64 16
  %r1979 = load ptr, ptr %r1978
  %r1980 = call ptr @bs_str_concat(ptr @.str_208, ptr %r1979)
  %r1981 = load ptr, ptr %r1955
  %r1982 = call ptr @bs_str_concat(ptr %r1980, ptr %r1981)
  %r1983 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1976, ptr %r1982)
  %r1984 = ptrtoint ptr %r1983 to i64
  store i64 %r1984, ptr %r1968
  br label %if_x_380
if_x_380:
  %r1985 = load i64, ptr %r1968
  %r1986 = inttoptr i64 %r1985 to ptr
  call void @bs_inc_rc(ptr %r1986)
  %r1987 = ptrtoint ptr %r1986 to i64
  store i64 %r1987, ptr %r1960
  br label %if_x_377
if_x_377:
  %r1988 = load i64, ptr %r1960
  %r1989 = inttoptr i64 %r1988 to ptr
  store ptr %r1989, ptr %r1990
  call void @bs_inc_rc(ptr %r1989)
  %r1991 = load ptr, ptr %r19
  %r1992 = getelementptr inbounds i8, ptr %r1991, i64 12
  %r1993 = load i32, ptr %r1992
  %r1994 = zext i32 %r1993 to i64
  %r1995 = icmp sgt i64 %r1994, 2
  store i64 0, ptr %r1996
  br i1 %r1995, label %if_t_381, label %if_e_382
if_t_381:
  %r1997 = load ptr, ptr %r19
  %r1998 = getelementptr inbounds i8, ptr %r1997, i64 24
  %r1999 = load ptr, ptr %r1998
  %r2000 = getelementptr inbounds i64, ptr %r1999, i64 2
  %r2001 = load i64, ptr %r2000
  %r2002 = inttoptr i64 %r2001 to ptr
  call void @bs_inc_rc(ptr %r2002)
  %r2003 = ptrtoint ptr %r2002 to i64
  store i64 %r2003, ptr %r1996
  br label %if_x_383
if_e_382:
  %r2004 = ptrtoint ptr @.str_383 to i64
  store i64 %r2004, ptr %r1996
  br label %if_x_383
if_x_383:
  %r2005 = load i64, ptr %r1996
  %r2006 = inttoptr i64 %r2005 to ptr
  store ptr %r2006, ptr %r2007
  call void @bs_inc_rc(ptr %r2006)
  %r2008 = load ptr, ptr %r3
  %r2009 = load ptr, ptr %r1990
  %r2010 = load ptr, ptr %r2007
  %r2011 = load i1, ptr %r5
  %r2012 = load i1, ptr %r6
  %r2013 = load i1, ptr %r4
  %r2014 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r2008, ptr %r2009, ptr %r2010, i1 %r2011, i1 %r2012, i1 %r2013, ptr @.str_4, ptr @.str_4)
  %r2015 = load ptr, ptr %r2007
  call void @bs_dec_rc(ptr %r2015)
  %r2016 = load ptr, ptr %r1990
  call void @bs_dec_rc(ptr %r2016)
  %r2017 = load ptr, ptr %r1955
  call void @bs_dec_rc(ptr %r2017)
  %r2018 = load ptr, ptr %r1948
  call void @bs_dec_rc(ptr %r2018)
  %r2019 = load ptr, ptr %r1945
  call void @bs_dec_rc(ptr %r2019)
  %r2020 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r2020)
  %r2021 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r2021)
  %r2022 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r2022)
  %r2023 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r2023)
  ret i64 %r2014
if_e_367:
  br label %if_x_368
if_x_368:
  %r2024 = load i64, ptr %r1933
  %r2025 = load ptr, ptr %r307
  %r2026 = call i8 @bs_str_eq(ptr %r2025, ptr @.str_384)
  %r2027 = icmp ne i8 %r2026, 0
  store i64 0, ptr %r2028
  br i1 %r2027, label %if_t_384, label %if_e_385
if_t_384:
  %r2029 = load ptr, ptr %r3
  %r2030 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2029, ptr @.str_51)
  %r2031 = call ptr @bs_fs_read(ptr %r2030)
  %r2032 = getelementptr inbounds i8, ptr %r2031, i64 16
  %r2033 = load i64, ptr %r2032
  %r2034 = icmp eq i64 %r2033, 0
  br i1 %r2034, label %coal_fb_387, label %coal_ok_388
coal_fb_387:
  store ptr @.str_4, ptr %r2035
  br label %coal_end_389
coal_ok_388:
  %r2036 = getelementptr inbounds i8, ptr %r2031, i64 24
  %r2037 = load i64, ptr %r2036
  %r2038 = inttoptr i64 %r2037 to ptr
  store ptr %r2038, ptr %r2035
  br label %coal_end_389
coal_end_389:
  %r2039 = load ptr, ptr %r2035
  store ptr %r2039, ptr %r2040
  call void @bs_inc_rc(ptr %r2039)
  %r2041 = load ptr, ptr %r2040
  %r2042 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r2041)
  store ptr %r2042, ptr %r2043
  %r2044 = load ptr, ptr %r3
  %r2045 = load ptr, ptr %r2043
  %r2046 = getelementptr inbounds i8, ptr %r2045, i64 16
  %r2047 = load ptr, ptr %r2046
  %r2048 = call ptr @bs_str_concat(ptr @.str_208, ptr %r2047)
  %r2049 = call ptr @bs_str_concat(ptr %r2048, ptr @.str_209)
  %r2050 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r2044, ptr %r2049)
  store ptr %r2050, ptr %r2051
  %r2052 = load ptr, ptr %r3
  %r2053 = load ptr, ptr %r2051
  %r2054 = load i1, ptr %r5
  %r2055 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r2052, ptr %r2053, ptr @.str_383, i1 %r2054, i1 false, i1 false, ptr @.str_4, ptr @.str_4)
  store i64 %r2055, ptr %r2056
  %r2057 = load i64, ptr %r2056
  %r2058 = icmp ne i64 %r2057, 0
  store i64 0, ptr %r2059
  br i1 %r2058, label %if_t_390, label %if_e_391
if_t_390:
  %r2060 = load i64, ptr %r2056
  %r2061 = load ptr, ptr %r2051
  call void @bs_dec_rc(ptr %r2061)
  %r2062 = load ptr, ptr %r2043
  call void @bs_dec_rc(ptr %r2062)
  %r2063 = load ptr, ptr %r2040
  call void @bs_dec_rc(ptr %r2063)
  %r2064 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r2064)
  %r2065 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r2065)
  %r2066 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r2066)
  %r2067 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r2067)
  ret i64 %r2060
if_e_391:
  br label %if_x_392
if_x_392:
  %r2068 = load i64, ptr %r2059
  %r2069 = load ptr, ptr %r2051
  %r2070 = load ptr, ptr %r21
  %r2071 = call ptr @bs_proc_exec(ptr %r2069, ptr %r2070)
  store i64 0, ptr %r2072
  %r2073 = getelementptr inbounds i8, ptr %r2071, i64 16
  %r2074 = load i64, ptr %r2073
  %r2075 = icmp eq i64 %r2074, 1
  br i1 %r2075, label %m_arm_394, label %m_next_395
m_arm_394:
  %r2076 = getelementptr inbounds i8, ptr %r2071, i64 24
  %r2077 = load i64, ptr %r2076
  %r2079 = inttoptr i64 %r2077 to ptr
  store ptr %r2079, ptr %r2078
  store i64 0, ptr %r2080
  br i1 true, label %if_t_396, label %if_e_397
if_t_396:
  %r2081 = load ptr, ptr %r2078
  %r2082 = call ptr @bs_str_trim(ptr %r2081)
  store ptr %r2082, ptr %r2083
  %r2084 = load ptr, ptr %r2083
  %r2085 = call i8 @bs_str_eq(ptr %r2084, ptr @.str_4)
  %r2086 = icmp ne i8 %r2085, 0
  %r2087 = xor i1 %r2086, true
  store i64 0, ptr %r2088
  br i1 %r2087, label %if_t_399, label %if_e_400
if_t_399:
  %r2089 = load ptr, ptr %r2083
  call void @bs_cli_print(ptr %r2089)
  store i64 0, ptr %r2088
  br label %if_x_401
if_e_400:
  br label %if_x_401
if_x_401:
  %r2090 = load i64, ptr %r2088
  %r2091 = load ptr, ptr %r2083
  call void @bs_dec_rc(ptr %r2091)
  %r2092 = load ptr, ptr %r2051
  call void @bs_dec_rc(ptr %r2092)
  %r2093 = load ptr, ptr %r2043
  call void @bs_dec_rc(ptr %r2093)
  %r2094 = load ptr, ptr %r2040
  call void @bs_dec_rc(ptr %r2094)
  %r2095 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r2095)
  %r2096 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r2096)
  %r2097 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r2097)
  %r2098 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r2098)
  ret i64 0
if_e_397:
  br label %if_x_398
if_x_398:
  %r2099 = load i64, ptr %r2080
  store i64 %r2099, ptr %r2072
  br label %m_end_393
m_next_395:
  %r2100 = getelementptr inbounds i8, ptr %r2071, i64 16
  %r2101 = load i64, ptr %r2100
  %r2102 = icmp eq i64 %r2101, 0
  br i1 %r2102, label %m_arm_402, label %m_next_403
m_arm_402:
  %r2103 = getelementptr inbounds i8, ptr %r2071, i64 24
  %r2104 = load i64, ptr %r2103
  %r2106 = inttoptr i64 %r2104 to ptr
  store ptr %r2106, ptr %r2105
  store i64 0, ptr %r2107
  br i1 true, label %if_t_404, label %if_e_405
if_t_404:
  %r2108 = load ptr, ptr %r2105
  call void @bs_cli_print(ptr %r2108)
  %r2109 = load ptr, ptr %r2051
  call void @bs_dec_rc(ptr %r2109)
  %r2110 = load ptr, ptr %r2043
  call void @bs_dec_rc(ptr %r2110)
  %r2111 = load ptr, ptr %r2040
  call void @bs_dec_rc(ptr %r2111)
  %r2112 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r2112)
  %r2113 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r2113)
  %r2114 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r2114)
  %r2115 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r2115)
  ret i64 1
if_e_405:
  br label %if_x_406
if_x_406:
  %r2116 = load i64, ptr %r2107
  store i64 %r2116, ptr %r2072
  br label %m_end_393
m_next_403:
  br label %m_end_393
m_end_393:
  %r2117 = load i64, ptr %r2072
  %r2118 = load ptr, ptr %r2051
  call void @bs_dec_rc(ptr %r2118)
  %r2119 = load ptr, ptr %r2043
  call void @bs_dec_rc(ptr %r2119)
  %r2120 = load ptr, ptr %r2040
  call void @bs_dec_rc(ptr %r2120)
  store i64 %r2117, ptr %r2028
  br label %if_x_386
if_e_385:
  br label %if_x_386
if_x_386:
  %r2121 = load i64, ptr %r2028
  %r2122 = load ptr, ptr %r307
  %r2123 = call ptr @bs_str_concat(ptr @.str_385, ptr %r2122)
  %r2124 = call ptr @bs_str_concat(ptr %r2123, ptr @.str_386)
  call void @bs_cli_print(ptr %r2124)
  %r2125 = load ptr, ptr %r307
  call void @bs_dec_rc(ptr %r2125)
  %r2126 = load ptr, ptr %r21
  call void @bs_dec_rc(ptr %r2126)
  %r2127 = load ptr, ptr %r19
  call void @bs_dec_rc(ptr %r2127)
  %r2128 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r2128)
  ret i64 1
}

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
declare ptr @bs_fn_core_llvm_policy_bs_ty_to_ll(ptr)
declare ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr, ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_definition_resp(ptr, ptr, ptr, ptr)
declare i64 @bs_fn_core_lsp_bs_lsp_find_sym_line(ptr, ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_policy_ll(ptr)
declare ptr @bs_fn_core_editor_bs_format_bs_source(ptr)
declare ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr)
declare ptr @bs_fn_boundaries_main_bs_join_path(ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_diagnostics_notif(ptr, ptr, ptr, ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_word_at(ptr, i64, i64)
declare ptr @bs_fn_core_parser_bs_parse_module_summary(ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_compress(ptr)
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
declare ptr @bs_fn_core_bsc_index_bs_bsi_lz77_decompress(ptr)
declare ptr @bs_fn_core_editor_bs_materialize_map_file(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr)
declare ptr @bs_fn_core_llvm_policy_bs_emit_runtime_decls()
declare ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr)
declare ptr @bs_fn_core_lsp_bs_lsp_frame(ptr)
declare i1 @bs_fn_core_editor_bs_is_ident_byte(i64)
declare ptr @bs_fn_core_lsp_bs_lsp_document_symbols_resp(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_rename_in_source(ptr, ptr, ptr)
declare ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr)
declare ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr)
declare ptr @bs_fn_core_editor_bs_auto_imports_for(ptr, ptr, ptr)
declare ptr @bs_fn_core_editor_bs_scaffold_main_bs()
declare ptr @bs_fn_core_graph_bs_render_project_map(ptr)
declare ptr @bs_fn_core_manifest_bs_parse_manifest(ptr)
declare ptr @bs_fn_core_editor_bs_impact_symbol_report(ptr, ptr)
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

@.str_1 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"example \00" }, align 8
@.str_2 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"{\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"}\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"given \00" }, align 8
@.str_5 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"forall \00" }, align 8
@.str_6 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c" \00" }, align 8
@.str_7 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"//\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"=>\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"__FORALL__:\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"->\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"(\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c")\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"verify \00" }, align 8
@.str_15 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\22\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"boundary allow { Cli }\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"::\00" }, align 8
@.str_18 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c".\00" }, align 8
@.str_19 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"1\00" }, align 8
@.str_20 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"use \00" }, align 8
@.str_21 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"pub fn main() -> int {\00" }, align 8
@.str_22 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"  let mut passed = 0\00" }, align 8
@.str_23 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"  let mut failed = 0\00" }, align 8
@.str_24 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c" in \00" }, align 8
@.str_25 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"..\00" }, align 8
@.str_26 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"  let mut fa_ok_\00" }, align 8
@.str_27 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" = true\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"  let mut \00" }, align 8
@.str_29 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c" = \00" }, align 8
@.str_30 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"  while \00" }, align 8
@.str_31 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c" <= \00" }, align 8
@.str_32 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c" {\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"    if !(\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c") {\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"      fa_ok_\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c" = false\00" }, align 8
@.str_37 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c"      failed = failed + 1\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c"      Cli.print(\22[FAIL] \00" }, align 8
@.str_39 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c" forall counterexample \00" }, align 8
@.str_40 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"={{\00" }, align 8
@.str_41 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"}}\22)\00" }, align 8
@.str_42 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"      break\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"    }\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"    \00" }, align 8
@.str_45 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c" + 1\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"  }\00" }, align 8
@.str_47 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"  if fa_ok_\00" }, align 8
@.str_48 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c" { passed = passed + 1 }\00" }, align 8
@.str_49 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"  let act_\00" }, align 8
@.str_50 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"  let exp_\00" }, align 8
@.str_51 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"  if act_\00" }, align 8
@.str_52 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c" == exp_\00" }, align 8
@.str_53 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"    passed = passed + 1\00" }, align 8
@.str_54 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"  } else {\00" }, align 8
@.str_55 = private constant { i64, i32, i32, [24 x i8] } { i64 -1, i32 1, i32 23, [24 x i8] c"    failed = failed + 1\00" }, align 8
@.str_56 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"    Cli.print(\22[FAIL] \00" }, align 8
@.str_57 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" act={act_\00" }, align 8
@.str_58 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"} exp={exp_\00" }, align 8
@.str_59 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"}\22)\00" }, align 8
@.str_60 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"::verify(\00" }, align 8
@.str_61 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"  let mut v_ok_\00" }, align 8
@.str_62 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"assert(\00" }, align 8
@.str_63 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"  if !(\00" }, align 8
@.str_64 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"    v_ok_\00" }, align 8
@.str_65 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c": assertion failed\22)\00" }, align 8
@.str_66 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"  \00" }, align 8
@.str_67 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"  if v_ok_\00" }, align 8
@.str_68 = private constant { i64, i32, i32, [54 x i8] } { i64 -1, i32 1, i32 53, [54 x i8] c" { passed = passed + 1 } else { failed = failed + 1 }\00" }, align 8
@.str_69 = private constant { i64, i32, i32, [56 x i8] } { i64 -1, i32 1, i32 55, [56 x i8] c"  let ok_s = if failed == 0 { \22true\22 } else { \22false\22 }\00" }, align 8
@.str_70 = private constant { i64, i32, i32, [84 x i8] } { i64 -1, i32 1, i32 83, [84 x i8] c"  Cli.print(\22{\5C\22ok\5C\22:{ok_s},\5C\22passed\5C\22:{passed},\5C\22failed\5C\22:{failed},\5C\22cached\5C\22:0}\22)\00" }, align 8
@.str_71 = private constant { i64, i32, i32, [55 x i8] } { i64 -1, i32 1, i32 54, [55 x i8] c"  Cli.print(\22Tests: {passed} passed, {failed} failed\22)\00" }, align 8
@.str_72 = private constant { i64, i32, i32, [29 x i8] } { i64 -1, i32 1, i32 28, [29 x i8] c"  if failed > 0 { return 1 }\00" }, align 8
@.str_73 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"  0\00" }, align 8
@.str_74 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8

define ptr @bs_fn_core_test_gen_bs_extract_examples(ptr %arg_rel_path, ptr %arg_src) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  %r10 = alloca i64
  %r12 = alloca ptr
  %r13 = alloca i64
  %r25 = alloca ptr
  %r26 = alloca i1
  %r34 = alloca i64
  %r43 = alloca ptr
  %r45 = alloca ptr
  %r48 = alloca i64
  %r50 = alloca ptr
  %r51 = alloca i1
  %r66 = alloca ptr
  %r67 = alloca i1
  %r74 = alloca i64
  %r78 = alloca i1
  %r79 = alloca i1
  %r82 = alloca i1
  %r97 = alloca i64
  %r100 = alloca ptr
  %r109 = alloca i1
  %r120 = alloca i64
  %r126 = alloca i64
  %r127 = alloca i1
  %r140 = alloca i64
  %r141 = alloca i1
  %r144 = alloca i1
  %r157 = alloca i64
  %r164 = alloca i64
  %r167 = alloca i64
  %r173 = alloca i64
  %r189 = alloca i64
  %r192 = alloca ptr
  store ptr %arg_rel_path, ptr %r1
  store ptr %arg_src, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = call ptr @bs_str_lines(ptr %r3)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 12
  %r8 = load i32, ptr %r7
  %r9 = zext i32 %r8 to i64
  store i64 %r9, ptr %r10
  %r11 = call ptr @bs_list_alloc(i64 0)
  store ptr %r11, ptr %r12
  store i64 0, ptr %r13
  br label %w_c_1
w_c_1:
  %r14 = load i64, ptr %r13
  %r15 = load i64, ptr %r10
  %r16 = icmp slt i64 %r14, %r15
  br i1 %r16, label %w_b_2, label %w_e_3
w_b_2:
  %r17 = load ptr, ptr %r5
  %r18 = load i64, ptr %r13
  %r19 = getelementptr inbounds i8, ptr %r17, i64 24
  %r20 = load ptr, ptr %r19
  %r21 = getelementptr inbounds i64, ptr %r20, i64 %r18
  %r22 = load i64, ptr %r21
  %r23 = inttoptr i64 %r22 to ptr
  %r24 = call ptr @bs_str_trim(ptr %r23)
  store ptr %r24, ptr %r25
  %r27 = load ptr, ptr %r25
  %r28 = call i8 @bs_str_starts_with(ptr %r27, ptr @.str_1)
  %r29 = icmp ne i8 %r28, 0
  store i1 %r29, ptr %r26
  br i1 %r29, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r30 = load ptr, ptr %r25
  %r31 = call i8 @bs_str_ends_with(ptr %r30, ptr @.str_2)
  %r32 = icmp ne i8 %r31, 0
  store i1 %r32, ptr %r26
  br label %sc_end_5
sc_end_5:
  %r33 = load i1, ptr %r26
  store i64 0, ptr %r34
  br i1 %r33, label %if_t_6, label %if_e_7
if_t_6:
  %r35 = load ptr, ptr %r25
  %r36 = load ptr, ptr %r25
  %r37 = getelementptr inbounds i8, ptr %r36, i64 12
  %r38 = load i32, ptr %r37
  %r39 = zext i32 %r38 to i64
  %r40 = sub i64 %r39, 1
  %r41 = call ptr @bs_str_slice(ptr %r35, i64 8, i64 %r40)
  %r42 = call ptr @bs_str_trim(ptr %r41)
  store ptr %r42, ptr %r43
  %r44 = load ptr, ptr %r43
  store ptr %r44, ptr %r45
  call void @bs_inc_rc(ptr %r44)
  %r46 = load i64, ptr %r13
  %r47 = add i64 %r46, 1
  store i64 %r47, ptr %r13
  store i64 1, ptr %r48
  %r49 = call ptr @bs_list_alloc(i64 0)
  store ptr %r49, ptr %r50
  br label %w_c_9
w_c_9:
  %r52 = load i64, ptr %r13
  %r53 = load i64, ptr %r10
  %r54 = icmp slt i64 %r52, %r53
  store i1 %r54, ptr %r51
  br i1 %r54, label %sc_rhs_12, label %sc_end_13
sc_rhs_12:
  %r55 = load i64, ptr %r48
  %r56 = icmp sgt i64 %r55, 0
  store i1 %r56, ptr %r51
  br label %sc_end_13
sc_end_13:
  %r57 = load i1, ptr %r51
  br i1 %r57, label %w_b_10, label %w_e_11
w_b_10:
  %r58 = load ptr, ptr %r5
  %r59 = load i64, ptr %r13
  %r60 = getelementptr inbounds i8, ptr %r58, i64 24
  %r61 = load ptr, ptr %r60
  %r62 = getelementptr inbounds i64, ptr %r61, i64 %r59
  %r63 = load i64, ptr %r62
  %r64 = inttoptr i64 %r63 to ptr
  %r65 = call ptr @bs_str_trim(ptr %r64)
  store ptr %r65, ptr %r66
  %r68 = load i64, ptr %r48
  %r69 = icmp eq i64 %r68, 1
  store i1 %r69, ptr %r67
  br i1 %r69, label %sc_rhs_14, label %sc_end_15
sc_rhs_14:
  %r70 = load ptr, ptr %r66
  %r71 = call i8 @bs_str_eq(ptr %r70, ptr @.str_3)
  %r72 = icmp ne i8 %r71, 0
  store i1 %r72, ptr %r67
  br label %sc_end_15
sc_end_15:
  %r73 = load i1, ptr %r67
  store i64 0, ptr %r74
  br i1 %r73, label %if_t_16, label %if_e_17
if_t_16:
  store i64 0, ptr %r48
  %r75 = load i64, ptr %r13
  %r76 = add i64 %r75, 1
  store i64 %r76, ptr %r13
  br label %w_e_11
if_e_17:
  br label %if_x_18
if_x_18:
  %r77 = load i64, ptr %r74
  %r80 = load i64, ptr %r48
  %r81 = icmp eq i64 %r80, 1
  store i1 %r81, ptr %r79
  br i1 %r81, label %sc_rhs_19, label %sc_end_20
sc_rhs_19:
  %r83 = load ptr, ptr %r66
  %r84 = call i8 @bs_str_starts_with(ptr %r83, ptr @.str_4)
  %r85 = icmp ne i8 %r84, 0
  store i1 %r85, ptr %r82
  br i1 %r85, label %sc_end_22, label %sc_rhs_21
sc_rhs_21:
  %r86 = load ptr, ptr %r66
  %r87 = call i8 @bs_str_starts_with(ptr %r86, ptr @.str_5)
  %r88 = icmp ne i8 %r87, 0
  store i1 %r88, ptr %r82
  br label %sc_end_22
sc_end_22:
  %r89 = load i1, ptr %r82
  store i1 %r89, ptr %r79
  br label %sc_end_20
sc_end_20:
  %r90 = load i1, ptr %r79
  store i1 %r90, ptr %r78
  br i1 %r90, label %sc_rhs_23, label %sc_end_24
sc_rhs_23:
  %r91 = load ptr, ptr %r50
  %r92 = getelementptr inbounds i8, ptr %r91, i64 12
  %r93 = load i32, ptr %r92
  %r94 = zext i32 %r93 to i64
  %r95 = icmp sgt i64 %r94, 0
  store i1 %r95, ptr %r78
  br label %sc_end_24
sc_end_24:
  %r96 = load i1, ptr %r78
  store i64 0, ptr %r97
  br i1 %r96, label %if_t_25, label %if_e_26
if_t_25:
  %r98 = load ptr, ptr %r50
  %r99 = call ptr @bs_list_join(ptr %r98, ptr @.str_6)
  store ptr %r99, ptr %r100
  %r101 = load ptr, ptr %r12
  %r102 = load ptr, ptr %r1
  %r103 = load ptr, ptr %r45
  %r104 = load ptr, ptr %r100
  %r105 = call ptr @bs_fn_core_test_gen_bs_push_example_clause(ptr %r101, ptr %r102, ptr %r103, ptr %r104)
  store ptr %r105, ptr %r12
  %r106 = call ptr @bs_list_alloc(i64 0)
  store ptr %r106, ptr %r50
  %r107 = load ptr, ptr %r100
  call void @bs_dec_rc(ptr %r107)
  store i64 0, ptr %r97
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r108 = load i64, ptr %r97
  %r110 = load ptr, ptr %r66
  %r111 = call i8 @bs_str_eq(ptr %r110, ptr @.str_7)
  %r112 = icmp ne i8 %r111, 0
  %r113 = xor i1 %r112, true
  store i1 %r113, ptr %r109
  br i1 %r113, label %sc_rhs_28, label %sc_end_29
sc_rhs_28:
  %r114 = load ptr, ptr %r66
  %r115 = call i8 @bs_str_starts_with(ptr %r114, ptr @.str_8)
  %r116 = icmp ne i8 %r115, 0
  %r118 = xor i1 %r116, true
  store i1 %r118, ptr %r109
  br label %sc_end_29
sc_end_29:
  %r119 = load i1, ptr %r109
  store i64 0, ptr %r120
  br i1 %r119, label %if_t_30, label %if_e_31
if_t_30:
  %r121 = load ptr, ptr %r50
  %r122 = load ptr, ptr %r66
  call void @bs_inc_rc(ptr %r122)
  %r123 = ptrtoint ptr %r122 to i64
  %r124 = call ptr @bs_list_push(ptr %r121, i64 %r123)
  store ptr %r124, ptr %r50
  store i64 0, ptr %r120
  br label %if_x_32
if_e_31:
  br label %if_x_32
if_x_32:
  %r125 = load i64, ptr %r120
  store i64 0, ptr %r126
  store i1 false, ptr %r127
  br label %w_c_33
w_c_33:
  %r128 = load i64, ptr %r126
  %r129 = load ptr, ptr %r66
  %r130 = getelementptr inbounds i8, ptr %r129, i64 12
  %r131 = load i32, ptr %r130
  %r132 = zext i32 %r131 to i64
  %r133 = icmp slt i64 %r128, %r132
  br i1 %r133, label %w_b_34, label %w_e_35
w_b_34:
  %r134 = load ptr, ptr %r66
  %r135 = load i64, ptr %r126
  %r136 = add i64 %r135, 16
  %r137 = getelementptr inbounds i8, ptr %r134, i64 %r136
  %r138 = load i8, ptr %r137
  %r139 = zext i8 %r138 to i64
  store i64 %r139, ptr %r140
  %r142 = load i64, ptr %r140
  %r143 = icmp eq i64 %r142, 34
  store i1 %r143, ptr %r141
  br i1 %r143, label %sc_rhs_36, label %sc_end_37
sc_rhs_36:
  %r145 = load i64, ptr %r126
  %r146 = icmp eq i64 %r145, 0
  store i1 %r146, ptr %r144
  br i1 %r146, label %sc_end_39, label %sc_rhs_38
sc_rhs_38:
  %r147 = load ptr, ptr %r66
  %r148 = load i64, ptr %r126
  %r149 = sub i64 %r148, 1
  %r150 = add i64 %r149, 16
  %r151 = getelementptr inbounds i8, ptr %r147, i64 %r150
  %r152 = load i8, ptr %r151
  %r153 = zext i8 %r152 to i64
  %r154 = icmp ne i64 %r153, 92
  store i1 %r154, ptr %r144
  br label %sc_end_39
sc_end_39:
  %r155 = load i1, ptr %r144
  store i1 %r155, ptr %r141
  br label %sc_end_37
sc_end_37:
  %r156 = load i1, ptr %r141
  store i64 0, ptr %r157
  br i1 %r156, label %if_t_40, label %if_e_41
if_t_40:
  %r158 = load i1, ptr %r127
  %r160 = xor i1 %r158, true
  store i1 %r160, ptr %r127
  store i64 0, ptr %r157
  br label %if_x_42
if_e_41:
  %r161 = load i1, ptr %r127
  %r163 = xor i1 %r161, true
  store i64 0, ptr %r164
  br i1 %r163, label %if_t_43, label %if_e_44
if_t_43:
  %r165 = load i64, ptr %r140
  %r166 = icmp eq i64 %r165, 123
  store i64 0, ptr %r167
  br i1 %r166, label %if_t_46, label %if_e_47
if_t_46:
  %r168 = load i64, ptr %r48
  %r169 = add i64 %r168, 1
  store i64 %r169, ptr %r48
  store i64 0, ptr %r167
  br label %if_x_48
if_e_47:
  br label %if_x_48
if_x_48:
  %r170 = load i64, ptr %r167
  %r171 = load i64, ptr %r140
  %r172 = icmp eq i64 %r171, 125
  store i64 0, ptr %r173
  br i1 %r172, label %if_t_49, label %if_e_50
if_t_49:
  %r174 = load i64, ptr %r48
  %r175 = sub i64 %r174, 1
  store i64 %r175, ptr %r48
  store i64 0, ptr %r173
  br label %if_x_51
if_e_50:
  br label %if_x_51
if_x_51:
  %r176 = load i64, ptr %r173
  store i64 %r176, ptr %r164
  br label %if_x_45
if_e_44:
  br label %if_x_45
if_x_45:
  %r177 = load i64, ptr %r164
  store i64 %r177, ptr %r157
  br label %if_x_42
if_x_42:
  %r178 = load i64, ptr %r157
  %r179 = load i64, ptr %r126
  %r180 = add i64 %r179, 1
  store i64 %r180, ptr %r126
  br label %w_c_33
w_e_35:
  %r181 = load i64, ptr %r13
  %r182 = add i64 %r181, 1
  store i64 %r182, ptr %r13
  %r183 = load ptr, ptr %r66
  call void @bs_dec_rc(ptr %r183)
  br label %w_c_9
w_e_11:
  %r184 = load ptr, ptr %r50
  %r185 = getelementptr inbounds i8, ptr %r184, i64 12
  %r186 = load i32, ptr %r185
  %r187 = zext i32 %r186 to i64
  %r188 = icmp sgt i64 %r187, 0
  store i64 0, ptr %r189
  br i1 %r188, label %if_t_52, label %if_e_53
if_t_52:
  %r190 = load ptr, ptr %r50
  %r191 = call ptr @bs_list_join(ptr %r190, ptr @.str_6)
  store ptr %r191, ptr %r192
  %r193 = load ptr, ptr %r12
  %r194 = load ptr, ptr %r1
  %r195 = load ptr, ptr %r45
  %r196 = load ptr, ptr %r192
  %r197 = call ptr @bs_fn_core_test_gen_bs_push_example_clause(ptr %r193, ptr %r194, ptr %r195, ptr %r196)
  store ptr %r197, ptr %r12
  %r198 = load ptr, ptr %r192
  call void @bs_dec_rc(ptr %r198)
  store i64 0, ptr %r189
  br label %if_x_54
if_e_53:
  br label %if_x_54
if_x_54:
  %r199 = load i64, ptr %r189
  br label %w_c_1
if_e_7:
  br label %if_x_8
if_x_8:
  %r200 = load i64, ptr %r34
  %r201 = load i64, ptr %r13
  %r202 = add i64 %r201, 1
  store i64 %r202, ptr %r13
  %r203 = load ptr, ptr %r25
  call void @bs_dec_rc(ptr %r203)
  br label %w_c_1
w_e_3:
  %r204 = load ptr, ptr %r12
  call void @bs_inc_rc(ptr %r204)
  %r205 = load ptr, ptr %r12
  %r206 = icmp ne ptr %r205, %r204
  br i1 %r206, label %arc_d_55, label %arc_s_56
arc_d_55:
  call void @bs_dec_rc(ptr %r205)
  br label %arc_s_56
arc_s_56:
  %r207 = load ptr, ptr %r5
  %r208 = icmp ne ptr %r207, %r204
  br i1 %r208, label %arc_d_57, label %arc_s_58
arc_d_57:
  call void @bs_dec_rc(ptr %r207)
  br label %arc_s_58
arc_s_58:
  ret ptr %r204

}

define internal ptr @bs_fn_core_test_gen_bs_push_example_clause(ptr %arg_out, ptr %arg_rel_path, ptr %arg_fn_name, ptr %arg_clause) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r5 = alloca i1
  %r13 = alloca i64
  %r16 = alloca i64
  %r21 = alloca ptr
  %r31 = alloca ptr
  %r56 = alloca i64
  %r62 = alloca ptr
  %r68 = alloca i64
  %r81 = alloca ptr
  %r85 = alloca i64
  %r95 = alloca ptr
  %r96 = alloca i64
  %r118 = alloca ptr
  %r119 = alloca i1
  %r127 = alloca i64
  %r140 = alloca ptr
  store ptr %arg_out, ptr %r1
  store ptr %arg_rel_path, ptr %r2
  store ptr %arg_fn_name, ptr %r3
  store ptr %arg_clause, ptr %r4
  %r6 = load ptr, ptr %r4
  %r7 = call i8 @bs_str_starts_with(ptr %r6, ptr @.str_5)
  %r8 = icmp ne i8 %r7, 0
  store i1 %r8, ptr %r5
  br i1 %r8, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r9 = load ptr, ptr %r4
  %r10 = call i8 @bs_str_contains(ptr %r9, ptr @.str_9)
  %r11 = icmp ne i8 %r10, 0
  store i1 %r11, ptr %r5
  br label %sc_end_2
sc_end_2:
  %r12 = load i1, ptr %r5
  store i64 0, ptr %r13
  br i1 %r12, label %if_t_3, label %if_e_4
if_t_3:
  %r14 = load ptr, ptr %r4
  %r15 = call i64 @bs_str_index_of(ptr %r14, ptr @.str_9)
  store i64 %r15, ptr %r16
  %r17 = load ptr, ptr %r4
  %r18 = load i64, ptr %r16
  %r19 = call ptr @bs_str_slice(ptr %r17, i64 7, i64 %r18)
  %r20 = call ptr @bs_str_trim(ptr %r19)
  store ptr %r20, ptr %r21
  %r22 = load ptr, ptr %r4
  %r23 = load i64, ptr %r16
  %r24 = add i64 %r23, 2
  %r25 = load ptr, ptr %r4
  %r26 = getelementptr inbounds i8, ptr %r25, i64 12
  %r27 = load i32, ptr %r26
  %r28 = zext i32 %r27 to i64
  %r29 = call ptr @bs_str_slice(ptr %r22, i64 %r24, i64 %r28)
  %r30 = call ptr @bs_str_trim(ptr %r29)
  store ptr %r30, ptr %r31
  %r32 = load ptr, ptr %r1
  %r33 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r34 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r34)
  %r35 = getelementptr inbounds i8, ptr %r33, i64 16
  store ptr %r34, ptr %r35
  %r36 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r36)
  %r37 = getelementptr inbounds i8, ptr %r33, i64 24
  store ptr %r36, ptr %r37
  %r38 = load ptr, ptr %r21
  %r39 = call ptr @bs_str_concat(ptr @.str_10, ptr %r38)
  call void @bs_inc_rc(ptr %r39)
  %r40 = getelementptr inbounds i8, ptr %r33, i64 32
  store ptr %r39, ptr %r40
  %r41 = load ptr, ptr %r31
  call void @bs_inc_rc(ptr %r41)
  %r42 = getelementptr inbounds i8, ptr %r33, i64 40
  store ptr %r41, ptr %r42
  call void @bs_inc_rc(ptr %r33)
  %r43 = ptrtoint ptr %r33 to i64
  %r44 = call ptr @bs_list_push(ptr %r32, i64 %r43)
  %r45 = load ptr, ptr %r31
  %r46 = icmp ne ptr %r45, %r44
  br i1 %r46, label %arc_d_6, label %arc_s_7
arc_d_6:
  call void @bs_dec_rc(ptr %r45)
  br label %arc_s_7
arc_s_7:
  %r47 = load ptr, ptr %r21
  %r48 = icmp ne ptr %r47, %r44
  br i1 %r48, label %arc_d_8, label %arc_s_9
arc_d_8:
  call void @bs_dec_rc(ptr %r47)
  br label %arc_s_9
arc_s_9:
  ret ptr %r44
if_e_4:
  br label %if_x_5
if_x_5:
  %r49 = load i64, ptr %r13
  %r50 = inttoptr i64 %r49 to ptr
  %r51 = load ptr, ptr %r4
  %r52 = call i8 @bs_str_contains(ptr %r51, ptr @.str_11)
  %r53 = icmp ne i8 %r52, 0
  %r55 = xor i1 %r53, true
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_10, label %if_e_11
if_t_10:
  %r57 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r57)
  ret ptr %r57
if_e_11:
  br label %if_x_12
if_x_12:
  %r58 = load i64, ptr %r56
  %r59 = inttoptr i64 %r58 to ptr
  %r60 = load ptr, ptr %r4
  %r61 = call ptr @bs_str_split(ptr %r60, ptr @.str_11)
  store ptr %r61, ptr %r62
  %r63 = load ptr, ptr %r62
  %r64 = getelementptr inbounds i8, ptr %r63, i64 12
  %r65 = load i32, ptr %r64
  %r66 = zext i32 %r65 to i64
  %r67 = icmp slt i64 %r66, 2
  store i64 0, ptr %r68
  br i1 %r67, label %if_t_13, label %if_e_14
if_t_13:
  %r69 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r69)
  %r70 = load ptr, ptr %r62
  %r71 = icmp ne ptr %r70, %r69
  br i1 %r71, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r70)
  br label %arc_s_17
arc_s_17:
  ret ptr %r69
if_e_14:
  br label %if_x_15
if_x_15:
  %r72 = load i64, ptr %r68
  %r73 = inttoptr i64 %r72 to ptr
  %r74 = load ptr, ptr %r62
  %r75 = getelementptr inbounds i8, ptr %r74, i64 24
  %r76 = load ptr, ptr %r75
  %r77 = getelementptr inbounds i64, ptr %r76, i64 0
  %r78 = load i64, ptr %r77
  %r79 = inttoptr i64 %r78 to ptr
  %r80 = call ptr @bs_str_trim(ptr %r79)
  store ptr %r80, ptr %r81
  %r82 = load ptr, ptr %r81
  %r83 = call i8 @bs_str_starts_with(ptr %r82, ptr @.str_4)
  %r84 = icmp ne i8 %r83, 0
  store i64 0, ptr %r85
  br i1 %r84, label %if_t_18, label %if_e_19
if_t_18:
  %r86 = load ptr, ptr %r81
  %r87 = load ptr, ptr %r81
  %r88 = getelementptr inbounds i8, ptr %r87, i64 12
  %r89 = load i32, ptr %r88
  %r90 = zext i32 %r89 to i64
  %r91 = call ptr @bs_str_slice(ptr %r86, i64 6, i64 %r90)
  %r92 = call ptr @bs_str_trim(ptr %r91)
  store ptr %r92, ptr %r81
  store i64 0, ptr %r85
  br label %if_x_20
if_e_19:
  br label %if_x_20
if_x_20:
  %r93 = load i64, ptr %r85
  %r94 = call ptr @bs_list_alloc(i64 0)
  store ptr %r94, ptr %r95
  store i64 1, ptr %r96
  br label %w_c_21
w_c_21:
  %r97 = load i64, ptr %r96
  %r98 = load ptr, ptr %r62
  %r99 = getelementptr inbounds i8, ptr %r98, i64 12
  %r100 = load i32, ptr %r99
  %r101 = zext i32 %r100 to i64
  %r102 = icmp slt i64 %r97, %r101
  br i1 %r102, label %w_b_22, label %w_e_23
w_b_22:
  %r103 = load ptr, ptr %r95
  %r104 = load ptr, ptr %r62
  %r105 = load i64, ptr %r96
  %r106 = getelementptr inbounds i8, ptr %r104, i64 24
  %r107 = load ptr, ptr %r106
  %r108 = getelementptr inbounds i64, ptr %r107, i64 %r105
  %r109 = load i64, ptr %r108
  %r110 = inttoptr i64 %r109 to ptr
  call void @bs_inc_rc(ptr %r110)
  %r111 = ptrtoint ptr %r110 to i64
  %r112 = call ptr @bs_list_push(ptr %r103, i64 %r111)
  store ptr %r112, ptr %r95
  %r113 = load i64, ptr %r96
  %r114 = add i64 %r113, 1
  store i64 %r114, ptr %r96
  br label %w_c_21
w_e_23:
  %r115 = load ptr, ptr %r95
  %r116 = call ptr @bs_list_join(ptr %r115, ptr @.str_11)
  %r117 = call ptr @bs_str_trim(ptr %r116)
  store ptr %r117, ptr %r118
  %r120 = load ptr, ptr %r81
  %r121 = call i8 @bs_str_starts_with(ptr %r120, ptr @.str_12)
  %r122 = icmp ne i8 %r121, 0
  store i1 %r122, ptr %r119
  br i1 %r122, label %sc_rhs_24, label %sc_end_25
sc_rhs_24:
  %r123 = load ptr, ptr %r81
  %r124 = call i8 @bs_str_ends_with(ptr %r123, ptr @.str_13)
  %r125 = icmp ne i8 %r124, 0
  store i1 %r125, ptr %r119
  br label %sc_end_25
sc_end_25:
  %r126 = load i1, ptr %r119
  store i64 0, ptr %r127
  br i1 %r126, label %if_t_26, label %if_e_27
if_t_26:
  %r128 = load ptr, ptr %r81
  %r129 = load ptr, ptr %r81
  %r130 = getelementptr inbounds i8, ptr %r129, i64 12
  %r131 = load i32, ptr %r130
  %r132 = zext i32 %r131 to i64
  %r133 = sub i64 %r132, 1
  %r134 = call ptr @bs_str_slice(ptr %r128, i64 1, i64 %r133)
  %r135 = ptrtoint ptr %r134 to i64
  store i64 %r135, ptr %r127
  br label %if_x_28
if_e_27:
  %r136 = load ptr, ptr %r81
  call void @bs_inc_rc(ptr %r136)
  %r137 = ptrtoint ptr %r136 to i64
  store i64 %r137, ptr %r127
  br label %if_x_28
if_x_28:
  %r138 = load i64, ptr %r127
  %r139 = inttoptr i64 %r138 to ptr
  store ptr %r139, ptr %r140
  call void @bs_inc_rc(ptr %r139)
  %r141 = load ptr, ptr %r1
  %r142 = call ptr @bs_alloc(i32 6, i32 4, i64 32)
  %r143 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r143)
  %r144 = getelementptr inbounds i8, ptr %r142, i64 16
  store ptr %r143, ptr %r144
  %r145 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r145)
  %r146 = getelementptr inbounds i8, ptr %r142, i64 24
  store ptr %r145, ptr %r146
  %r147 = load ptr, ptr %r140
  call void @bs_inc_rc(ptr %r147)
  %r148 = getelementptr inbounds i8, ptr %r142, i64 32
  store ptr %r147, ptr %r148
  %r149 = load ptr, ptr %r118
  call void @bs_inc_rc(ptr %r149)
  %r150 = getelementptr inbounds i8, ptr %r142, i64 40
  store ptr %r149, ptr %r150
  call void @bs_inc_rc(ptr %r142)
  %r151 = ptrtoint ptr %r142 to i64
  %r152 = call ptr @bs_list_push(ptr %r141, i64 %r151)
  %r153 = load ptr, ptr %r140
  %r154 = icmp ne ptr %r153, %r152
  br i1 %r154, label %arc_d_29, label %arc_s_30
arc_d_29:
  call void @bs_dec_rc(ptr %r153)
  br label %arc_s_30
arc_s_30:
  %r155 = load ptr, ptr %r118
  %r156 = icmp ne ptr %r155, %r152
  br i1 %r156, label %arc_d_31, label %arc_s_32
arc_d_31:
  call void @bs_dec_rc(ptr %r155)
  br label %arc_s_32
arc_s_32:
  %r157 = load ptr, ptr %r95
  %r158 = icmp ne ptr %r157, %r152
  br i1 %r158, label %arc_d_33, label %arc_s_34
arc_d_33:
  call void @bs_dec_rc(ptr %r157)
  br label %arc_s_34
arc_s_34:
  %r159 = load ptr, ptr %r81
  %r160 = icmp ne ptr %r159, %r152
  br i1 %r160, label %arc_d_35, label %arc_s_36
arc_d_35:
  call void @bs_dec_rc(ptr %r159)
  br label %arc_s_36
arc_s_36:
  %r161 = load ptr, ptr %r62
  %r162 = icmp ne ptr %r161, %r152
  br i1 %r162, label %arc_d_37, label %arc_s_38
arc_d_37:
  call void @bs_dec_rc(ptr %r161)
  br label %arc_s_38
arc_s_38:
  ret ptr %r152

}

define ptr @bs_fn_core_test_gen_bs_extract_verifies(ptr %arg_rel_path, ptr %arg_src) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  %r10 = alloca i64
  %r12 = alloca ptr
  %r13 = alloca i64
  %r25 = alloca ptr
  %r26 = alloca i1
  %r34 = alloca i64
  %r43 = alloca ptr
  %r48 = alloca i64
  %r50 = alloca ptr
  %r51 = alloca i1
  %r66 = alloca ptr
  %r67 = alloca i1
  %r74 = alloca i64
  %r78 = alloca i64
  %r79 = alloca i1
  %r92 = alloca i64
  %r93 = alloca i1
  %r96 = alloca i1
  %r109 = alloca i64
  %r116 = alloca i64
  %r119 = alloca i64
  %r125 = alloca i64
  %r135 = alloca i64
  store ptr %arg_rel_path, ptr %r1
  store ptr %arg_src, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = call ptr @bs_str_lines(ptr %r3)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 12
  %r8 = load i32, ptr %r7
  %r9 = zext i32 %r8 to i64
  store i64 %r9, ptr %r10
  %r11 = call ptr @bs_list_alloc(i64 0)
  store ptr %r11, ptr %r12
  store i64 0, ptr %r13
  br label %w_c_1
w_c_1:
  %r14 = load i64, ptr %r13
  %r15 = load i64, ptr %r10
  %r16 = icmp slt i64 %r14, %r15
  br i1 %r16, label %w_b_2, label %w_e_3
w_b_2:
  %r17 = load ptr, ptr %r5
  %r18 = load i64, ptr %r13
  %r19 = getelementptr inbounds i8, ptr %r17, i64 24
  %r20 = load ptr, ptr %r19
  %r21 = getelementptr inbounds i64, ptr %r20, i64 %r18
  %r22 = load i64, ptr %r21
  %r23 = inttoptr i64 %r22 to ptr
  %r24 = call ptr @bs_str_trim(ptr %r23)
  store ptr %r24, ptr %r25
  %r27 = load ptr, ptr %r25
  %r28 = call i8 @bs_str_starts_with(ptr %r27, ptr @.str_14)
  %r29 = icmp ne i8 %r28, 0
  store i1 %r29, ptr %r26
  br i1 %r29, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r30 = load ptr, ptr %r25
  %r31 = call i8 @bs_str_ends_with(ptr %r30, ptr @.str_2)
  %r32 = icmp ne i8 %r31, 0
  store i1 %r32, ptr %r26
  br label %sc_end_5
sc_end_5:
  %r33 = load i1, ptr %r26
  store i64 0, ptr %r34
  br i1 %r33, label %if_t_6, label %if_e_7
if_t_6:
  %r35 = load ptr, ptr %r25
  %r36 = load ptr, ptr %r25
  %r37 = getelementptr inbounds i8, ptr %r36, i64 12
  %r38 = load i32, ptr %r37
  %r39 = zext i32 %r38 to i64
  %r40 = sub i64 %r39, 1
  %r41 = call ptr @bs_str_slice(ptr %r35, i64 7, i64 %r40)
  %r42 = call ptr @bs_str_trim(ptr %r41)
  store ptr %r42, ptr %r43
  %r44 = load ptr, ptr %r43
  %r45 = call ptr @bs_str_replace(ptr %r44, ptr @.str_15, ptr @.str_7)
  store ptr %r45, ptr %r43
  %r46 = load i64, ptr %r13
  %r47 = add i64 %r46, 1
  store i64 %r47, ptr %r13
  store i64 1, ptr %r48
  %r49 = call ptr @bs_list_alloc(i64 0)
  store ptr %r49, ptr %r50
  br label %w_c_9
w_c_9:
  %r52 = load i64, ptr %r13
  %r53 = load i64, ptr %r10
  %r54 = icmp slt i64 %r52, %r53
  store i1 %r54, ptr %r51
  br i1 %r54, label %sc_rhs_12, label %sc_end_13
sc_rhs_12:
  %r55 = load i64, ptr %r48
  %r56 = icmp sgt i64 %r55, 0
  store i1 %r56, ptr %r51
  br label %sc_end_13
sc_end_13:
  %r57 = load i1, ptr %r51
  br i1 %r57, label %w_b_10, label %w_e_11
w_b_10:
  %r58 = load ptr, ptr %r5
  %r59 = load i64, ptr %r13
  %r60 = getelementptr inbounds i8, ptr %r58, i64 24
  %r61 = load ptr, ptr %r60
  %r62 = getelementptr inbounds i64, ptr %r61, i64 %r59
  %r63 = load i64, ptr %r62
  %r64 = inttoptr i64 %r63 to ptr
  %r65 = call ptr @bs_str_trim(ptr %r64)
  store ptr %r65, ptr %r66
  %r68 = load i64, ptr %r48
  %r69 = icmp eq i64 %r68, 1
  store i1 %r69, ptr %r67
  br i1 %r69, label %sc_rhs_14, label %sc_end_15
sc_rhs_14:
  %r70 = load ptr, ptr %r66
  %r71 = call i8 @bs_str_eq(ptr %r70, ptr @.str_3)
  %r72 = icmp ne i8 %r71, 0
  store i1 %r72, ptr %r67
  br label %sc_end_15
sc_end_15:
  %r73 = load i1, ptr %r67
  store i64 0, ptr %r74
  br i1 %r73, label %if_t_16, label %if_e_17
if_t_16:
  store i64 0, ptr %r48
  %r75 = load i64, ptr %r13
  %r76 = add i64 %r75, 1
  store i64 %r76, ptr %r13
  br label %w_e_11
if_e_17:
  br label %if_x_18
if_x_18:
  %r77 = load i64, ptr %r74
  store i64 0, ptr %r78
  store i1 false, ptr %r79
  br label %w_c_19
w_c_19:
  %r80 = load i64, ptr %r78
  %r81 = load ptr, ptr %r66
  %r82 = getelementptr inbounds i8, ptr %r81, i64 12
  %r83 = load i32, ptr %r82
  %r84 = zext i32 %r83 to i64
  %r85 = icmp slt i64 %r80, %r84
  br i1 %r85, label %w_b_20, label %w_e_21
w_b_20:
  %r86 = load ptr, ptr %r66
  %r87 = load i64, ptr %r78
  %r88 = add i64 %r87, 16
  %r89 = getelementptr inbounds i8, ptr %r86, i64 %r88
  %r90 = load i8, ptr %r89
  %r91 = zext i8 %r90 to i64
  store i64 %r91, ptr %r92
  %r94 = load i64, ptr %r92
  %r95 = icmp eq i64 %r94, 34
  store i1 %r95, ptr %r93
  br i1 %r95, label %sc_rhs_22, label %sc_end_23
sc_rhs_22:
  %r97 = load i64, ptr %r78
  %r98 = icmp eq i64 %r97, 0
  store i1 %r98, ptr %r96
  br i1 %r98, label %sc_end_25, label %sc_rhs_24
sc_rhs_24:
  %r99 = load ptr, ptr %r66
  %r100 = load i64, ptr %r78
  %r101 = sub i64 %r100, 1
  %r102 = add i64 %r101, 16
  %r103 = getelementptr inbounds i8, ptr %r99, i64 %r102
  %r104 = load i8, ptr %r103
  %r105 = zext i8 %r104 to i64
  %r106 = icmp ne i64 %r105, 92
  store i1 %r106, ptr %r96
  br label %sc_end_25
sc_end_25:
  %r107 = load i1, ptr %r96
  store i1 %r107, ptr %r93
  br label %sc_end_23
sc_end_23:
  %r108 = load i1, ptr %r93
  store i64 0, ptr %r109
  br i1 %r108, label %if_t_26, label %if_e_27
if_t_26:
  %r110 = load i1, ptr %r79
  %r112 = xor i1 %r110, true
  store i1 %r112, ptr %r79
  store i64 0, ptr %r109
  br label %if_x_28
if_e_27:
  %r113 = load i1, ptr %r79
  %r115 = xor i1 %r113, true
  store i64 0, ptr %r116
  br i1 %r115, label %if_t_29, label %if_e_30
if_t_29:
  %r117 = load i64, ptr %r92
  %r118 = icmp eq i64 %r117, 123
  store i64 0, ptr %r119
  br i1 %r118, label %if_t_32, label %if_e_33
if_t_32:
  %r120 = load i64, ptr %r48
  %r121 = add i64 %r120, 1
  store i64 %r121, ptr %r48
  store i64 0, ptr %r119
  br label %if_x_34
if_e_33:
  br label %if_x_34
if_x_34:
  %r122 = load i64, ptr %r119
  %r123 = load i64, ptr %r92
  %r124 = icmp eq i64 %r123, 125
  store i64 0, ptr %r125
  br i1 %r124, label %if_t_35, label %if_e_36
if_t_35:
  %r126 = load i64, ptr %r48
  %r127 = sub i64 %r126, 1
  store i64 %r127, ptr %r48
  store i64 0, ptr %r125
  br label %if_x_37
if_e_36:
  br label %if_x_37
if_x_37:
  %r128 = load i64, ptr %r125
  store i64 %r128, ptr %r116
  br label %if_x_31
if_e_30:
  br label %if_x_31
if_x_31:
  %r129 = load i64, ptr %r116
  store i64 %r129, ptr %r109
  br label %if_x_28
if_x_28:
  %r130 = load i64, ptr %r109
  %r131 = load i64, ptr %r78
  %r132 = add i64 %r131, 1
  store i64 %r132, ptr %r78
  br label %w_c_19
w_e_21:
  %r133 = load i64, ptr %r48
  %r134 = icmp sgt i64 %r133, 0
  store i64 0, ptr %r135
  br i1 %r134, label %if_t_38, label %if_e_39
if_t_38:
  %r136 = load ptr, ptr %r50
  %r137 = load ptr, ptr %r5
  %r138 = load i64, ptr %r13
  %r139 = getelementptr inbounds i8, ptr %r137, i64 24
  %r140 = load ptr, ptr %r139
  %r141 = getelementptr inbounds i64, ptr %r140, i64 %r138
  %r142 = load i64, ptr %r141
  %r143 = inttoptr i64 %r142 to ptr
  call void @bs_inc_rc(ptr %r143)
  %r144 = ptrtoint ptr %r143 to i64
  %r145 = call ptr @bs_list_push(ptr %r136, i64 %r144)
  store ptr %r145, ptr %r50
  store i64 0, ptr %r135
  br label %if_x_40
if_e_39:
  br label %if_x_40
if_x_40:
  %r146 = load i64, ptr %r135
  %r147 = load i64, ptr %r13
  %r148 = add i64 %r147, 1
  store i64 %r148, ptr %r13
  %r149 = load ptr, ptr %r66
  call void @bs_dec_rc(ptr %r149)
  br label %w_c_9
w_e_11:
  %r150 = load ptr, ptr %r12
  %r151 = call ptr @bs_alloc(i32 6, i32 3, i64 24)
  %r152 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r152)
  %r153 = getelementptr inbounds i8, ptr %r151, i64 16
  store ptr %r152, ptr %r153
  %r154 = load ptr, ptr %r43
  call void @bs_inc_rc(ptr %r154)
  %r155 = getelementptr inbounds i8, ptr %r151, i64 24
  store ptr %r154, ptr %r155
  %r156 = load ptr, ptr %r50
  call void @bs_inc_rc(ptr %r156)
  %r157 = getelementptr inbounds i8, ptr %r151, i64 32
  store ptr %r156, ptr %r157
  call void @bs_inc_rc(ptr %r151)
  %r158 = ptrtoint ptr %r151 to i64
  %r159 = call ptr @bs_list_push(ptr %r150, i64 %r158)
  store ptr %r159, ptr %r12
  br label %w_c_1
if_e_7:
  br label %if_x_8
if_x_8:
  %r160 = load i64, ptr %r34
  %r161 = load i64, ptr %r13
  %r162 = add i64 %r161, 1
  store i64 %r162, ptr %r13
  %r163 = load ptr, ptr %r25
  call void @bs_dec_rc(ptr %r163)
  br label %w_c_1
w_e_3:
  %r164 = load ptr, ptr %r12
  call void @bs_inc_rc(ptr %r164)
  %r165 = load ptr, ptr %r12
  %r166 = icmp ne ptr %r165, %r164
  br i1 %r166, label %arc_d_41, label %arc_s_42
arc_d_41:
  call void @bs_dec_rc(ptr %r165)
  br label %arc_s_42
arc_s_42:
  %r167 = load ptr, ptr %r5
  %r168 = icmp ne ptr %r167, %r164
  br i1 %r168, label %arc_d_43, label %arc_s_44
arc_d_43:
  call void @bs_dec_rc(ptr %r167)
  br label %arc_s_44
arc_s_44:
  ret ptr %r164

}

define ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr %arg_cases, ptr %arg_filter_sym, i1 %arg_as_json) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  store ptr %arg_cases, ptr %r1
  store ptr %arg_filter_sym, ptr %r2
  store i1 %arg_as_json, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = call ptr @bs_list_alloc(i64 0)
  %r6 = call ptr @bs_map_new()
  %r7 = load ptr, ptr %r2
  %r8 = load i1, ptr %r3
  %r9 = call ptr @bs_fn_core_test_gen_bs_generate_test_harness_ex(ptr %r4, ptr %r5, ptr %r6, ptr %r7, i1 %r8)
  ret ptr %r9

}

define ptr @bs_fn_core_test_gen_bs_generate_test_harness_ex(ptr %arg_cases, ptr %arg_verifies, ptr %arg_mod_exports, ptr %arg_filter_sym, i1 %arg_as_json) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r5 = alloca i1
  %r7 = alloca ptr
  %r12 = alloca ptr
  %r14 = alloca ptr
  %r21 = alloca i64
  %r22 = alloca ptr
  %r28 = alloca i1
  %r29 = alloca i1
  %r55 = alloca i64
  %r65 = alloca ptr
  %r72 = alloca ptr
  %r79 = alloca i64
  %r93 = alloca ptr
  %r100 = alloca i64
  %r101 = alloca ptr
  %r107 = alloca i1
  %r108 = alloca i1
  %r134 = alloca i64
  %r144 = alloca ptr
  %r153 = alloca ptr
  %r159 = alloca ptr
  %r166 = alloca i64
  %r167 = alloca ptr
  %r177 = alloca ptr
  %r184 = alloca i64
  %r211 = alloca i64
  %r218 = alloca i64
  %r219 = alloca ptr
  %r228 = alloca ptr
  %r235 = alloca ptr
  %r241 = alloca i64
  %r253 = alloca ptr
  %r257 = alloca ptr
  %r260 = alloca i64
  %r263 = alloca i64
  %r268 = alloca ptr
  %r278 = alloca ptr
  %r281 = alloca i64
  %r284 = alloca i64
  %r289 = alloca ptr
  %r299 = alloca ptr
  %r343 = alloca i64
  %r393 = alloca ptr
  %r397 = alloca ptr
  %r443 = alloca i64
  %r469 = alloca i64
  %r476 = alloca i64
  %r477 = alloca ptr
  %r492 = alloca ptr
  %r508 = alloca i64
  %r509 = alloca ptr
  %r517 = alloca ptr
  %r518 = alloca i1
  %r526 = alloca i64
  %r535 = alloca ptr
  %r552 = alloca i64
  %r568 = alloca i64
  %r589 = alloca i64
  store ptr %arg_cases, ptr %r1
  store ptr %arg_verifies, ptr %r2
  store ptr %arg_mod_exports, ptr %r3
  store ptr %arg_filter_sym, ptr %r4
  store i1 %arg_as_json, ptr %r5
  %r6 = call ptr @bs_list_alloc(i64 0)
  store ptr %r6, ptr %r7
  %r8 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_16)
  %r9 = ptrtoint ptr @.str_16 to i64
  %r10 = call ptr @bs_list_push(ptr %r8, i64 %r9)
  store ptr %r10, ptr %r7
  %r11 = call ptr @bs_map_new()
  store ptr %r11, ptr %r12
  %r13 = call ptr @bs_list_alloc(i64 0)
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r1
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
  %r30 = load ptr, ptr %r4
  %r31 = call i8 @bs_str_eq(ptr %r30, ptr @.str_7)
  %r32 = icmp ne i8 %r31, 0
  %r33 = xor i1 %r32, true
  store i1 %r33, ptr %r29
  br i1 %r33, label %sc_rhs_5, label %sc_end_6
sc_rhs_5:
  %r34 = load ptr, ptr %r22
  %r35 = getelementptr inbounds i8, ptr %r34, i64 24
  %r36 = load ptr, ptr %r35
  %r37 = load ptr, ptr %r4
  %r38 = call i8 @bs_str_eq(ptr %r36, ptr %r37)
  %r39 = icmp ne i8 %r38, 0
  %r40 = xor i1 %r39, true
  store i1 %r40, ptr %r29
  br label %sc_end_6
sc_end_6:
  %r41 = load i1, ptr %r29
  store i1 %r41, ptr %r28
  br i1 %r41, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r42 = load ptr, ptr %r22
  %r43 = getelementptr inbounds i8, ptr %r42, i64 16
  %r44 = load ptr, ptr %r43
  %r45 = call ptr @bs_str_concat(ptr %r44, ptr @.str_17)
  %r46 = load ptr, ptr %r22
  %r47 = getelementptr inbounds i8, ptr %r46, i64 24
  %r48 = load ptr, ptr %r47
  %r49 = call ptr @bs_str_concat(ptr %r45, ptr %r48)
  %r50 = load ptr, ptr %r4
  %r51 = call i8 @bs_str_eq(ptr %r49, ptr %r50)
  %r52 = icmp ne i8 %r51, 0
  %r53 = xor i1 %r52, true
  store i1 %r53, ptr %r28
  br label %sc_end_8
sc_end_8:
  %r54 = load i1, ptr %r28
  store i64 0, ptr %r55
  br i1 %r54, label %if_t_9, label %if_e_10
if_t_9:
  br label %f_s_3
if_e_10:
  br label %if_x_11
if_x_11:
  %r56 = load i64, ptr %r55
  %r57 = load ptr, ptr %r14
  %r58 = load ptr, ptr %r22
  call void @bs_inc_rc(ptr %r58)
  %r59 = ptrtoint ptr %r58 to i64
  %r60 = call ptr @bs_list_push(ptr %r57, i64 %r59)
  store ptr %r60, ptr %r14
  %r61 = load ptr, ptr %r22
  %r62 = getelementptr inbounds i8, ptr %r61, i64 16
  %r63 = load ptr, ptr %r62
  %r64 = call ptr @bs_fn_core_editor_bs_mod_path_from_rel(ptr %r63)
  store ptr %r64, ptr %r65
  %r66 = load ptr, ptr %r65
  %r67 = call ptr @bs_str_concat(ptr %r66, ptr @.str_18)
  %r68 = load ptr, ptr %r22
  %r69 = getelementptr inbounds i8, ptr %r68, i64 24
  %r70 = load ptr, ptr %r69
  %r71 = call ptr @bs_str_concat(ptr %r67, ptr %r70)
  store ptr %r71, ptr %r72
  %r73 = load ptr, ptr %r12
  %r74 = load ptr, ptr %r72
  %r75 = call i8 @bs_map_has(ptr %r73, ptr %r74)
  %r76 = icmp ne i8 %r75, 0
  %r78 = xor i1 %r76, true
  store i64 0, ptr %r79
  br i1 %r78, label %if_t_12, label %if_e_13
if_t_12:
  %r80 = load ptr, ptr %r12
  %r81 = load ptr, ptr %r72
  call void @bs_inc_rc(ptr @.str_19)
  %r82 = ptrtoint ptr @.str_19 to i64
  %r83 = call ptr @bs_map_set_mut(ptr %r80, ptr %r81, i64 %r82)
  store ptr %r83, ptr %r12
  %r84 = load ptr, ptr %r7
  %r85 = load ptr, ptr %r72
  %r86 = call ptr @bs_str_concat(ptr @.str_20, ptr %r85)
  call void @bs_inc_rc(ptr %r86)
  %r87 = ptrtoint ptr %r86 to i64
  %r88 = call ptr @bs_list_push(ptr %r84, i64 %r87)
  store ptr %r88, ptr %r7
  store i64 0, ptr %r79
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r89 = load i64, ptr %r79
  %r90 = load ptr, ptr %r65
  call void @bs_dec_rc(ptr %r90)
  br label %f_s_3
f_s_3:
  %r91 = add i64 %r23, 1
  store i64 %r91, ptr %r21
  br label %f_c_1
f_e_4:
  %r92 = call ptr @bs_list_alloc(i64 0)
  store ptr %r92, ptr %r93
  %r94 = load ptr, ptr %r2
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
  %r109 = load ptr, ptr %r4
  %r110 = call i8 @bs_str_eq(ptr %r109, ptr @.str_7)
  %r111 = icmp ne i8 %r110, 0
  %r112 = xor i1 %r111, true
  store i1 %r112, ptr %r108
  br i1 %r112, label %sc_rhs_19, label %sc_end_20
sc_rhs_19:
  %r113 = load ptr, ptr %r101
  %r114 = getelementptr inbounds i8, ptr %r113, i64 24
  %r115 = load ptr, ptr %r114
  %r116 = load ptr, ptr %r4
  %r117 = call i8 @bs_str_eq(ptr %r115, ptr %r116)
  %r118 = icmp ne i8 %r117, 0
  %r119 = xor i1 %r118, true
  store i1 %r119, ptr %r108
  br label %sc_end_20
sc_end_20:
  %r120 = load i1, ptr %r108
  store i1 %r120, ptr %r107
  br i1 %r120, label %sc_rhs_21, label %sc_end_22
sc_rhs_21:
  %r121 = load ptr, ptr %r101
  %r122 = getelementptr inbounds i8, ptr %r121, i64 16
  %r123 = load ptr, ptr %r122
  %r124 = call ptr @bs_str_concat(ptr %r123, ptr @.str_17)
  %r125 = load ptr, ptr %r101
  %r126 = getelementptr inbounds i8, ptr %r125, i64 24
  %r127 = load ptr, ptr %r126
  %r128 = call ptr @bs_str_concat(ptr %r124, ptr %r127)
  %r129 = load ptr, ptr %r4
  %r130 = call i8 @bs_str_eq(ptr %r128, ptr %r129)
  %r131 = icmp ne i8 %r130, 0
  %r132 = xor i1 %r131, true
  store i1 %r132, ptr %r107
  br label %sc_end_22
sc_end_22:
  %r133 = load i1, ptr %r107
  store i64 0, ptr %r134
  br i1 %r133, label %if_t_23, label %if_e_24
if_t_23:
  br label %f_s_17
if_e_24:
  br label %if_x_25
if_x_25:
  %r135 = load i64, ptr %r134
  %r136 = load ptr, ptr %r93
  %r137 = load ptr, ptr %r101
  call void @bs_inc_rc(ptr %r137)
  %r138 = ptrtoint ptr %r137 to i64
  %r139 = call ptr @bs_list_push(ptr %r136, i64 %r138)
  store ptr %r139, ptr %r93
  %r140 = load ptr, ptr %r101
  %r141 = getelementptr inbounds i8, ptr %r140, i64 16
  %r142 = load ptr, ptr %r141
  %r143 = call ptr @bs_fn_core_editor_bs_mod_path_from_rel(ptr %r142)
  store ptr %r143, ptr %r144
  %r145 = load ptr, ptr %r3
  %r146 = load ptr, ptr %r101
  %r147 = getelementptr inbounds i8, ptr %r146, i64 16
  %r148 = load ptr, ptr %r147
  %r149 = call ptr @bs_map_get(ptr %r145, ptr %r148)
  %r150 = getelementptr inbounds i8, ptr %r149, i64 16
  %r151 = load i64, ptr %r150
  %r152 = icmp eq i64 %r151, 0
  br i1 %r152, label %coal_fb_26, label %coal_ok_27
coal_fb_26:
  %r154 = call ptr @bs_list_alloc(i64 0)
  store ptr %r154, ptr %r153
  br label %coal_end_28
coal_ok_27:
  %r155 = getelementptr inbounds i8, ptr %r149, i64 24
  %r156 = load i64, ptr %r155
  %r157 = inttoptr i64 %r156 to ptr
  store ptr %r157, ptr %r153
  br label %coal_end_28
coal_end_28:
  %r158 = load ptr, ptr %r153
  store ptr %r158, ptr %r159
  call void @bs_inc_rc(ptr %r158)
  %r160 = load ptr, ptr %r159
  %r161 = getelementptr inbounds i8, ptr %r160, i64 12
  %r162 = load i32, ptr %r161
  %r163 = zext i32 %r162 to i64
  %r164 = getelementptr inbounds i8, ptr %r160, i64 24
  %r165 = load ptr, ptr %r164
  store i64 0, ptr %r166
  br label %f_c_29
f_c_29:
  %r168 = load i64, ptr %r166
  %r169 = icmp slt i64 %r168, %r163
  br i1 %r169, label %f_b_30, label %f_e_32
f_b_30:
  %r170 = getelementptr inbounds i64, ptr %r165, i64 %r168
  %r171 = load i64, ptr %r170
  %r172 = inttoptr i64 %r171 to ptr
  store ptr %r172, ptr %r167
  %r173 = load ptr, ptr %r144
  %r174 = call ptr @bs_str_concat(ptr %r173, ptr @.str_18)
  %r175 = load ptr, ptr %r167
  %r176 = call ptr @bs_str_concat(ptr %r174, ptr %r175)
  store ptr %r176, ptr %r177
  %r178 = load ptr, ptr %r12
  %r179 = load ptr, ptr %r177
  %r180 = call i8 @bs_map_has(ptr %r178, ptr %r179)
  %r181 = icmp ne i8 %r180, 0
  %r183 = xor i1 %r181, true
  store i64 0, ptr %r184
  br i1 %r183, label %if_t_33, label %if_e_34
if_t_33:
  %r185 = load ptr, ptr %r12
  %r186 = load ptr, ptr %r177
  call void @bs_inc_rc(ptr @.str_19)
  %r187 = ptrtoint ptr @.str_19 to i64
  %r188 = call ptr @bs_map_set_mut(ptr %r185, ptr %r186, i64 %r187)
  store ptr %r188, ptr %r12
  %r189 = load ptr, ptr %r7
  %r190 = load ptr, ptr %r177
  %r191 = call ptr @bs_str_concat(ptr @.str_20, ptr %r190)
  call void @bs_inc_rc(ptr %r191)
  %r192 = ptrtoint ptr %r191 to i64
  %r193 = call ptr @bs_list_push(ptr %r189, i64 %r192)
  store ptr %r193, ptr %r7
  store i64 0, ptr %r184
  br label %if_x_35
if_e_34:
  br label %if_x_35
if_x_35:
  %r194 = load i64, ptr %r184
  br label %f_s_31
f_s_31:
  %r195 = add i64 %r168, 1
  store i64 %r195, ptr %r166
  br label %f_c_29
f_e_32:
  %r196 = load ptr, ptr %r159
  call void @bs_dec_rc(ptr %r196)
  %r197 = load ptr, ptr %r144
  call void @bs_dec_rc(ptr %r197)
  br label %f_s_17
f_s_17:
  %r198 = add i64 %r102, 1
  store i64 %r198, ptr %r100
  br label %f_c_15
f_e_18:
  %r199 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_7)
  %r200 = ptrtoint ptr @.str_7 to i64
  %r201 = call ptr @bs_list_push(ptr %r199, i64 %r200)
  store ptr %r201, ptr %r7
  %r202 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_21)
  %r203 = ptrtoint ptr @.str_21 to i64
  %r204 = call ptr @bs_list_push(ptr %r202, i64 %r203)
  store ptr %r204, ptr %r7
  %r205 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_22)
  %r206 = ptrtoint ptr @.str_22 to i64
  %r207 = call ptr @bs_list_push(ptr %r205, i64 %r206)
  store ptr %r207, ptr %r7
  %r208 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_23)
  %r209 = ptrtoint ptr @.str_23 to i64
  %r210 = call ptr @bs_list_push(ptr %r208, i64 %r209)
  store ptr %r210, ptr %r7
  store i64 0, ptr %r211
  %r212 = load ptr, ptr %r14
  %r213 = getelementptr inbounds i8, ptr %r212, i64 12
  %r214 = load i32, ptr %r213
  %r215 = zext i32 %r214 to i64
  %r216 = getelementptr inbounds i8, ptr %r212, i64 24
  %r217 = load ptr, ptr %r216
  store i64 0, ptr %r218
  br label %f_c_36
f_c_36:
  %r220 = load i64, ptr %r218
  %r221 = icmp slt i64 %r220, %r215
  br i1 %r221, label %f_b_37, label %f_e_39
f_b_37:
  %r222 = getelementptr inbounds i64, ptr %r217, i64 %r220
  %r223 = load i64, ptr %r222
  %r224 = inttoptr i64 %r223 to ptr
  store ptr %r224, ptr %r219
  %r225 = load ptr, ptr %r219
  %r226 = getelementptr inbounds i8, ptr %r225, i64 24
  %r227 = load ptr, ptr %r226
  store ptr %r227, ptr %r228
  call void @bs_inc_rc(ptr %r227)
  %r229 = load ptr, ptr %r219
  %r230 = getelementptr inbounds i8, ptr %r229, i64 16
  %r231 = load ptr, ptr %r230
  %r232 = call ptr @bs_str_concat(ptr %r231, ptr @.str_17)
  %r233 = load ptr, ptr %r228
  %r234 = call ptr @bs_str_concat(ptr %r232, ptr %r233)
  store ptr %r234, ptr %r235
  %r236 = load ptr, ptr %r219
  %r237 = getelementptr inbounds i8, ptr %r236, i64 32
  %r238 = load ptr, ptr %r237
  %r239 = call i8 @bs_str_starts_with(ptr %r238, ptr @.str_10)
  %r240 = icmp ne i8 %r239, 0
  store i64 0, ptr %r241
  br i1 %r240, label %if_t_40, label %if_e_41
if_t_40:
  %r242 = load ptr, ptr %r219
  %r243 = getelementptr inbounds i8, ptr %r242, i64 32
  %r244 = load ptr, ptr %r243
  %r245 = load ptr, ptr %r219
  %r246 = getelementptr inbounds i8, ptr %r245, i64 32
  %r247 = load ptr, ptr %r246
  %r248 = getelementptr inbounds i8, ptr %r247, i64 12
  %r249 = load i32, ptr %r248
  %r250 = zext i32 %r249 to i64
  %r251 = call ptr @bs_str_slice(ptr %r244, i64 11, i64 %r250)
  %r252 = call ptr @bs_str_trim(ptr %r251)
  store ptr %r252, ptr %r253
  %r254 = load ptr, ptr %r219
  %r255 = getelementptr inbounds i8, ptr %r254, i64 40
  %r256 = load ptr, ptr %r255
  store ptr %r256, ptr %r257
  call void @bs_inc_rc(ptr %r256)
  %r258 = load ptr, ptr %r253
  %r259 = call i64 @bs_str_index_of(ptr %r258, ptr @.str_24)
  store i64 %r259, ptr %r260
  %r261 = load i64, ptr %r260
  %r262 = icmp sgt i64 %r261, 0
  store i64 0, ptr %r263
  br i1 %r262, label %if_t_43, label %if_e_44
if_t_43:
  %r264 = load ptr, ptr %r253
  %r265 = load i64, ptr %r260
  %r266 = call ptr @bs_str_slice(ptr %r264, i64 0, i64 %r265)
  %r267 = call ptr @bs_str_trim(ptr %r266)
  store ptr %r267, ptr %r268
  %r269 = load ptr, ptr %r253
  %r270 = load i64, ptr %r260
  %r271 = add i64 %r270, 4
  %r272 = load ptr, ptr %r253
  %r273 = getelementptr inbounds i8, ptr %r272, i64 12
  %r274 = load i32, ptr %r273
  %r275 = zext i32 %r274 to i64
  %r276 = call ptr @bs_str_slice(ptr %r269, i64 %r271, i64 %r275)
  %r277 = call ptr @bs_str_trim(ptr %r276)
  store ptr %r277, ptr %r278
  %r279 = load ptr, ptr %r278
  %r280 = call i64 @bs_str_index_of(ptr %r279, ptr @.str_25)
  store i64 %r280, ptr %r281
  %r282 = load i64, ptr %r281
  %r283 = icmp sgt i64 %r282, 0
  store i64 0, ptr %r284
  br i1 %r283, label %if_t_46, label %if_e_47
if_t_46:
  %r285 = load ptr, ptr %r278
  %r286 = load i64, ptr %r281
  %r287 = call ptr @bs_str_slice(ptr %r285, i64 0, i64 %r286)
  %r288 = call ptr @bs_str_trim(ptr %r287)
  store ptr %r288, ptr %r289
  %r290 = load ptr, ptr %r278
  %r291 = load i64, ptr %r281
  %r292 = add i64 %r291, 2
  %r293 = load ptr, ptr %r278
  %r294 = getelementptr inbounds i8, ptr %r293, i64 12
  %r295 = load i32, ptr %r294
  %r296 = zext i32 %r295 to i64
  %r297 = call ptr @bs_str_slice(ptr %r290, i64 %r292, i64 %r296)
  %r298 = call ptr @bs_str_trim(ptr %r297)
  store ptr %r298, ptr %r299
  %r300 = load ptr, ptr %r7
  %r301 = load i64, ptr %r211
  %r302 = call ptr @bs_int_to_str(i64 %r301)
  %r303 = call ptr @bs_str_concat(ptr @.str_26, ptr %r302)
  %r304 = call ptr @bs_str_concat(ptr %r303, ptr @.str_27)
  call void @bs_inc_rc(ptr %r304)
  %r305 = ptrtoint ptr %r304 to i64
  %r306 = call ptr @bs_list_push(ptr %r300, i64 %r305)
  store ptr %r306, ptr %r7
  %r307 = load ptr, ptr %r7
  %r308 = load ptr, ptr %r268
  %r309 = call ptr @bs_str_concat(ptr @.str_28, ptr %r308)
  %r310 = call ptr @bs_str_concat(ptr %r309, ptr @.str_29)
  %r311 = load ptr, ptr %r289
  %r312 = call ptr @bs_str_concat(ptr %r310, ptr %r311)
  call void @bs_inc_rc(ptr %r312)
  %r313 = ptrtoint ptr %r312 to i64
  %r314 = call ptr @bs_list_push(ptr %r307, i64 %r313)
  store ptr %r314, ptr %r7
  %r315 = load ptr, ptr %r7
  %r316 = load ptr, ptr %r268
  %r317 = call ptr @bs_str_concat(ptr @.str_30, ptr %r316)
  %r318 = call ptr @bs_str_concat(ptr %r317, ptr @.str_31)
  %r319 = load ptr, ptr %r299
  %r320 = call ptr @bs_str_concat(ptr %r318, ptr %r319)
  %r321 = call ptr @bs_str_concat(ptr %r320, ptr @.str_32)
  call void @bs_inc_rc(ptr %r321)
  %r322 = ptrtoint ptr %r321 to i64
  %r323 = call ptr @bs_list_push(ptr %r315, i64 %r322)
  store ptr %r323, ptr %r7
  %r324 = load ptr, ptr %r7
  %r325 = load ptr, ptr %r257
  %r326 = call ptr @bs_str_concat(ptr @.str_33, ptr %r325)
  %r327 = call ptr @bs_str_concat(ptr %r326, ptr @.str_34)
  call void @bs_inc_rc(ptr %r327)
  %r328 = ptrtoint ptr %r327 to i64
  %r329 = call ptr @bs_list_push(ptr %r324, i64 %r328)
  store ptr %r329, ptr %r7
  %r330 = load ptr, ptr %r7
  %r331 = load i64, ptr %r211
  %r332 = call ptr @bs_int_to_str(i64 %r331)
  %r333 = call ptr @bs_str_concat(ptr @.str_35, ptr %r332)
  %r334 = call ptr @bs_str_concat(ptr %r333, ptr @.str_36)
  call void @bs_inc_rc(ptr %r334)
  %r335 = ptrtoint ptr %r334 to i64
  %r336 = call ptr @bs_list_push(ptr %r330, i64 %r335)
  store ptr %r336, ptr %r7
  %r337 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_37)
  %r338 = ptrtoint ptr @.str_37 to i64
  %r339 = call ptr @bs_list_push(ptr %r337, i64 %r338)
  store ptr %r339, ptr %r7
  %r340 = load i1, ptr %r5
  %r342 = xor i1 %r340, true
  store i64 0, ptr %r343
  br i1 %r342, label %if_t_49, label %if_e_50
if_t_49:
  %r344 = load ptr, ptr %r7
  %r345 = load ptr, ptr %r235
  %r346 = call ptr @bs_str_concat(ptr @.str_38, ptr %r345)
  %r347 = call ptr @bs_str_concat(ptr %r346, ptr @.str_39)
  %r348 = load ptr, ptr %r268
  %r349 = call ptr @bs_str_concat(ptr %r347, ptr %r348)
  %r350 = call ptr @bs_str_concat(ptr %r349, ptr @.str_40)
  %r351 = load ptr, ptr %r268
  %r352 = call ptr @bs_str_concat(ptr %r350, ptr %r351)
  %r353 = call ptr @bs_str_concat(ptr %r352, ptr @.str_41)
  call void @bs_inc_rc(ptr %r353)
  %r354 = ptrtoint ptr %r353 to i64
  %r355 = call ptr @bs_list_push(ptr %r344, i64 %r354)
  store ptr %r355, ptr %r7
  store i64 0, ptr %r343
  br label %if_x_51
if_e_50:
  br label %if_x_51
if_x_51:
  %r356 = load i64, ptr %r343
  %r357 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_42)
  %r358 = ptrtoint ptr @.str_42 to i64
  %r359 = call ptr @bs_list_push(ptr %r357, i64 %r358)
  store ptr %r359, ptr %r7
  %r360 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_43)
  %r361 = ptrtoint ptr @.str_43 to i64
  %r362 = call ptr @bs_list_push(ptr %r360, i64 %r361)
  store ptr %r362, ptr %r7
  %r363 = load ptr, ptr %r7
  %r364 = load ptr, ptr %r268
  %r365 = call ptr @bs_str_concat(ptr @.str_44, ptr %r364)
  %r366 = call ptr @bs_str_concat(ptr %r365, ptr @.str_29)
  %r367 = load ptr, ptr %r268
  %r368 = call ptr @bs_str_concat(ptr %r366, ptr %r367)
  %r369 = call ptr @bs_str_concat(ptr %r368, ptr @.str_45)
  call void @bs_inc_rc(ptr %r369)
  %r370 = ptrtoint ptr %r369 to i64
  %r371 = call ptr @bs_list_push(ptr %r363, i64 %r370)
  store ptr %r371, ptr %r7
  %r372 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_46)
  %r373 = ptrtoint ptr @.str_46 to i64
  %r374 = call ptr @bs_list_push(ptr %r372, i64 %r373)
  store ptr %r374, ptr %r7
  %r375 = load ptr, ptr %r7
  %r376 = load i64, ptr %r211
  %r377 = call ptr @bs_int_to_str(i64 %r376)
  %r378 = call ptr @bs_str_concat(ptr @.str_47, ptr %r377)
  %r379 = call ptr @bs_str_concat(ptr %r378, ptr @.str_48)
  call void @bs_inc_rc(ptr %r379)
  %r380 = ptrtoint ptr %r379 to i64
  %r381 = call ptr @bs_list_push(ptr %r375, i64 %r380)
  store ptr %r381, ptr %r7
  %r382 = load ptr, ptr %r299
  call void @bs_dec_rc(ptr %r382)
  %r383 = load ptr, ptr %r289
  call void @bs_dec_rc(ptr %r383)
  store i64 0, ptr %r284
  br label %if_x_48
if_e_47:
  br label %if_x_48
if_x_48:
  %r384 = load i64, ptr %r284
  %r385 = load ptr, ptr %r278
  call void @bs_dec_rc(ptr %r385)
  %r386 = load ptr, ptr %r268
  call void @bs_dec_rc(ptr %r386)
  store i64 %r384, ptr %r263
  br label %if_x_45
if_e_44:
  br label %if_x_45
if_x_45:
  %r387 = load i64, ptr %r263
  %r388 = load ptr, ptr %r257
  call void @bs_dec_rc(ptr %r388)
  %r389 = load ptr, ptr %r253
  call void @bs_dec_rc(ptr %r389)
  store i64 %r387, ptr %r241
  br label %if_x_42
if_e_41:
  %r390 = load ptr, ptr %r219
  %r391 = getelementptr inbounds i8, ptr %r390, i64 32
  %r392 = load ptr, ptr %r391
  store ptr %r392, ptr %r393
  call void @bs_inc_rc(ptr %r392)
  %r394 = load ptr, ptr %r219
  %r395 = getelementptr inbounds i8, ptr %r394, i64 40
  %r396 = load ptr, ptr %r395
  store ptr %r396, ptr %r397
  call void @bs_inc_rc(ptr %r396)
  %r398 = load ptr, ptr %r7
  %r399 = load i64, ptr %r211
  %r400 = call ptr @bs_int_to_str(i64 %r399)
  %r401 = call ptr @bs_str_concat(ptr @.str_49, ptr %r400)
  %r402 = call ptr @bs_str_concat(ptr %r401, ptr @.str_29)
  %r403 = load ptr, ptr %r228
  %r404 = call ptr @bs_str_concat(ptr %r402, ptr %r403)
  %r405 = call ptr @bs_str_concat(ptr %r404, ptr @.str_12)
  %r406 = load ptr, ptr %r393
  %r407 = call ptr @bs_str_concat(ptr %r405, ptr %r406)
  %r408 = call ptr @bs_str_concat(ptr %r407, ptr @.str_13)
  call void @bs_inc_rc(ptr %r408)
  %r409 = ptrtoint ptr %r408 to i64
  %r410 = call ptr @bs_list_push(ptr %r398, i64 %r409)
  store ptr %r410, ptr %r7
  %r411 = load ptr, ptr %r7
  %r412 = load i64, ptr %r211
  %r413 = call ptr @bs_int_to_str(i64 %r412)
  %r414 = call ptr @bs_str_concat(ptr @.str_50, ptr %r413)
  %r415 = call ptr @bs_str_concat(ptr %r414, ptr @.str_29)
  %r416 = load ptr, ptr %r397
  %r417 = call ptr @bs_str_concat(ptr %r415, ptr %r416)
  call void @bs_inc_rc(ptr %r417)
  %r418 = ptrtoint ptr %r417 to i64
  %r419 = call ptr @bs_list_push(ptr %r411, i64 %r418)
  store ptr %r419, ptr %r7
  %r420 = load ptr, ptr %r7
  %r421 = load i64, ptr %r211
  %r422 = call ptr @bs_int_to_str(i64 %r421)
  %r423 = call ptr @bs_str_concat(ptr @.str_51, ptr %r422)
  %r424 = call ptr @bs_str_concat(ptr %r423, ptr @.str_52)
  %r425 = load i64, ptr %r211
  %r426 = call ptr @bs_int_to_str(i64 %r425)
  %r427 = call ptr @bs_str_concat(ptr %r424, ptr %r426)
  %r428 = call ptr @bs_str_concat(ptr %r427, ptr @.str_32)
  call void @bs_inc_rc(ptr %r428)
  %r429 = ptrtoint ptr %r428 to i64
  %r430 = call ptr @bs_list_push(ptr %r420, i64 %r429)
  store ptr %r430, ptr %r7
  %r431 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_53)
  %r432 = ptrtoint ptr @.str_53 to i64
  %r433 = call ptr @bs_list_push(ptr %r431, i64 %r432)
  store ptr %r433, ptr %r7
  %r434 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_54)
  %r435 = ptrtoint ptr @.str_54 to i64
  %r436 = call ptr @bs_list_push(ptr %r434, i64 %r435)
  store ptr %r436, ptr %r7
  %r437 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_55)
  %r438 = ptrtoint ptr @.str_55 to i64
  %r439 = call ptr @bs_list_push(ptr %r437, i64 %r438)
  store ptr %r439, ptr %r7
  %r440 = load i1, ptr %r5
  %r442 = xor i1 %r440, true
  store i64 0, ptr %r443
  br i1 %r442, label %if_t_52, label %if_e_53
if_t_52:
  %r444 = load ptr, ptr %r7
  %r445 = load ptr, ptr %r235
  %r446 = call ptr @bs_str_concat(ptr @.str_56, ptr %r445)
  %r447 = call ptr @bs_str_concat(ptr %r446, ptr @.str_57)
  %r448 = load i64, ptr %r211
  %r449 = call ptr @bs_int_to_str(i64 %r448)
  %r450 = call ptr @bs_str_concat(ptr %r447, ptr %r449)
  %r451 = call ptr @bs_str_concat(ptr %r450, ptr @.str_58)
  %r452 = load i64, ptr %r211
  %r453 = call ptr @bs_int_to_str(i64 %r452)
  %r454 = call ptr @bs_str_concat(ptr %r451, ptr %r453)
  %r455 = call ptr @bs_str_concat(ptr %r454, ptr @.str_59)
  call void @bs_inc_rc(ptr %r455)
  %r456 = ptrtoint ptr %r455 to i64
  %r457 = call ptr @bs_list_push(ptr %r444, i64 %r456)
  store ptr %r457, ptr %r7
  store i64 0, ptr %r443
  br label %if_x_54
if_e_53:
  br label %if_x_54
if_x_54:
  %r458 = load i64, ptr %r443
  %r459 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_46)
  %r460 = ptrtoint ptr @.str_46 to i64
  %r461 = call ptr @bs_list_push(ptr %r459, i64 %r460)
  store ptr %r461, ptr %r7
  %r462 = load ptr, ptr %r397
  call void @bs_dec_rc(ptr %r462)
  %r463 = load ptr, ptr %r393
  call void @bs_dec_rc(ptr %r463)
  store i64 0, ptr %r241
  br label %if_x_42
if_x_42:
  %r464 = load i64, ptr %r241
  %r465 = load i64, ptr %r211
  %r466 = add i64 %r465, 1
  store i64 %r466, ptr %r211
  %r467 = load ptr, ptr %r228
  call void @bs_dec_rc(ptr %r467)
  br label %f_s_38
f_s_38:
  %r468 = add i64 %r220, 1
  store i64 %r468, ptr %r218
  br label %f_c_36
f_e_39:
  store i64 0, ptr %r469
  %r470 = load ptr, ptr %r93
  %r471 = getelementptr inbounds i8, ptr %r470, i64 12
  %r472 = load i32, ptr %r471
  %r473 = zext i32 %r472 to i64
  %r474 = getelementptr inbounds i8, ptr %r470, i64 24
  %r475 = load ptr, ptr %r474
  store i64 0, ptr %r476
  br label %f_c_55
f_c_55:
  %r478 = load i64, ptr %r476
  %r479 = icmp slt i64 %r478, %r473
  br i1 %r479, label %f_b_56, label %f_e_58
f_b_56:
  %r480 = getelementptr inbounds i64, ptr %r475, i64 %r478
  %r481 = load i64, ptr %r480
  %r482 = inttoptr i64 %r481 to ptr
  store ptr %r482, ptr %r477
  %r483 = load ptr, ptr %r477
  %r484 = getelementptr inbounds i8, ptr %r483, i64 16
  %r485 = load ptr, ptr %r484
  %r486 = call ptr @bs_str_concat(ptr %r485, ptr @.str_60)
  %r487 = load ptr, ptr %r477
  %r488 = getelementptr inbounds i8, ptr %r487, i64 24
  %r489 = load ptr, ptr %r488
  %r490 = call ptr @bs_str_concat(ptr %r486, ptr %r489)
  %r491 = call ptr @bs_str_concat(ptr %r490, ptr @.str_13)
  store ptr %r491, ptr %r492
  %r493 = load ptr, ptr %r7
  %r494 = load i64, ptr %r469
  %r495 = call ptr @bs_int_to_str(i64 %r494)
  %r496 = call ptr @bs_str_concat(ptr @.str_61, ptr %r495)
  %r497 = call ptr @bs_str_concat(ptr %r496, ptr @.str_27)
  call void @bs_inc_rc(ptr %r497)
  %r498 = ptrtoint ptr %r497 to i64
  %r499 = call ptr @bs_list_push(ptr %r493, i64 %r498)
  store ptr %r499, ptr %r7
  %r500 = load ptr, ptr %r477
  %r501 = getelementptr inbounds i8, ptr %r500, i64 32
  %r502 = load ptr, ptr %r501
  %r503 = getelementptr inbounds i8, ptr %r502, i64 12
  %r504 = load i32, ptr %r503
  %r505 = zext i32 %r504 to i64
  %r506 = getelementptr inbounds i8, ptr %r502, i64 24
  %r507 = load ptr, ptr %r506
  store i64 0, ptr %r508
  br label %f_c_59
f_c_59:
  %r510 = load i64, ptr %r508
  %r511 = icmp slt i64 %r510, %r505
  br i1 %r511, label %f_b_60, label %f_e_62
f_b_60:
  %r512 = getelementptr inbounds i64, ptr %r507, i64 %r510
  %r513 = load i64, ptr %r512
  %r514 = inttoptr i64 %r513 to ptr
  store ptr %r514, ptr %r509
  %r515 = load ptr, ptr %r509
  %r516 = call ptr @bs_str_trim(ptr %r515)
  store ptr %r516, ptr %r517
  %r519 = load ptr, ptr %r517
  %r520 = call i8 @bs_str_starts_with(ptr %r519, ptr @.str_62)
  %r521 = icmp ne i8 %r520, 0
  store i1 %r521, ptr %r518
  br i1 %r521, label %sc_rhs_63, label %sc_end_64
sc_rhs_63:
  %r522 = load ptr, ptr %r517
  %r523 = call i8 @bs_str_ends_with(ptr %r522, ptr @.str_13)
  %r524 = icmp ne i8 %r523, 0
  store i1 %r524, ptr %r518
  br label %sc_end_64
sc_end_64:
  %r525 = load i1, ptr %r518
  store i64 0, ptr %r526
  br i1 %r525, label %if_t_65, label %if_e_66
if_t_65:
  %r527 = load ptr, ptr %r517
  %r528 = load ptr, ptr %r517
  %r529 = getelementptr inbounds i8, ptr %r528, i64 12
  %r530 = load i32, ptr %r529
  %r531 = zext i32 %r530 to i64
  %r532 = sub i64 %r531, 1
  %r533 = call ptr @bs_str_slice(ptr %r527, i64 7, i64 %r532)
  %r534 = call ptr @bs_str_trim(ptr %r533)
  store ptr %r534, ptr %r535
  %r536 = load ptr, ptr %r7
  %r537 = load ptr, ptr %r535
  %r538 = call ptr @bs_str_concat(ptr @.str_63, ptr %r537)
  %r539 = call ptr @bs_str_concat(ptr %r538, ptr @.str_34)
  call void @bs_inc_rc(ptr %r539)
  %r540 = ptrtoint ptr %r539 to i64
  %r541 = call ptr @bs_list_push(ptr %r536, i64 %r540)
  store ptr %r541, ptr %r7
  %r542 = load ptr, ptr %r7
  %r543 = load i64, ptr %r469
  %r544 = call ptr @bs_int_to_str(i64 %r543)
  %r545 = call ptr @bs_str_concat(ptr @.str_64, ptr %r544)
  %r546 = call ptr @bs_str_concat(ptr %r545, ptr @.str_36)
  call void @bs_inc_rc(ptr %r546)
  %r547 = ptrtoint ptr %r546 to i64
  %r548 = call ptr @bs_list_push(ptr %r542, i64 %r547)
  store ptr %r548, ptr %r7
  %r549 = load i1, ptr %r5
  %r551 = xor i1 %r549, true
  store i64 0, ptr %r552
  br i1 %r551, label %if_t_68, label %if_e_69
if_t_68:
  %r553 = load ptr, ptr %r7
  %r554 = load ptr, ptr %r492
  %r555 = call ptr @bs_str_concat(ptr @.str_56, ptr %r554)
  %r556 = call ptr @bs_str_concat(ptr %r555, ptr @.str_65)
  call void @bs_inc_rc(ptr %r556)
  %r557 = ptrtoint ptr %r556 to i64
  %r558 = call ptr @bs_list_push(ptr %r553, i64 %r557)
  store ptr %r558, ptr %r7
  store i64 0, ptr %r552
  br label %if_x_70
if_e_69:
  br label %if_x_70
if_x_70:
  %r559 = load i64, ptr %r552
  %r560 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_46)
  %r561 = ptrtoint ptr @.str_46 to i64
  %r562 = call ptr @bs_list_push(ptr %r560, i64 %r561)
  store ptr %r562, ptr %r7
  %r563 = load ptr, ptr %r535
  call void @bs_dec_rc(ptr %r563)
  store i64 0, ptr %r526
  br label %if_x_67
if_e_66:
  %r564 = load ptr, ptr %r517
  %r565 = call i8 @bs_str_eq(ptr %r564, ptr @.str_7)
  %r566 = icmp ne i8 %r565, 0
  %r567 = xor i1 %r566, true
  store i64 0, ptr %r568
  br i1 %r567, label %if_t_71, label %if_e_72
if_t_71:
  %r569 = load ptr, ptr %r7
  %r570 = load ptr, ptr %r517
  %r571 = call ptr @bs_str_concat(ptr @.str_66, ptr %r570)
  call void @bs_inc_rc(ptr %r571)
  %r572 = ptrtoint ptr %r571 to i64
  %r573 = call ptr @bs_list_push(ptr %r569, i64 %r572)
  store ptr %r573, ptr %r7
  store i64 0, ptr %r568
  br label %if_x_73
if_e_72:
  br label %if_x_73
if_x_73:
  %r574 = load i64, ptr %r568
  store i64 %r574, ptr %r526
  br label %if_x_67
if_x_67:
  %r575 = load i64, ptr %r526
  %r576 = load ptr, ptr %r517
  call void @bs_dec_rc(ptr %r576)
  br label %f_s_61
f_s_61:
  %r577 = add i64 %r510, 1
  store i64 %r577, ptr %r508
  br label %f_c_59
f_e_62:
  %r578 = load ptr, ptr %r7
  %r579 = load i64, ptr %r469
  %r580 = call ptr @bs_int_to_str(i64 %r579)
  %r581 = call ptr @bs_str_concat(ptr @.str_67, ptr %r580)
  %r582 = call ptr @bs_str_concat(ptr %r581, ptr @.str_68)
  call void @bs_inc_rc(ptr %r582)
  %r583 = ptrtoint ptr %r582 to i64
  %r584 = call ptr @bs_list_push(ptr %r578, i64 %r583)
  store ptr %r584, ptr %r7
  %r585 = load i64, ptr %r469
  %r586 = add i64 %r585, 1
  store i64 %r586, ptr %r469
  br label %f_s_57
f_s_57:
  %r587 = add i64 %r478, 1
  store i64 %r587, ptr %r476
  br label %f_c_55
f_e_58:
  %r588 = load i1, ptr %r5
  store i64 0, ptr %r589
  br i1 %r588, label %if_t_74, label %if_e_75
if_t_74:
  %r590 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_69)
  %r591 = ptrtoint ptr @.str_69 to i64
  %r592 = call ptr @bs_list_push(ptr %r590, i64 %r591)
  store ptr %r592, ptr %r7
  %r593 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_70)
  %r594 = ptrtoint ptr @.str_70 to i64
  %r595 = call ptr @bs_list_push(ptr %r593, i64 %r594)
  store ptr %r595, ptr %r7
  store i64 0, ptr %r589
  br label %if_x_76
if_e_75:
  %r596 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_71)
  %r597 = ptrtoint ptr @.str_71 to i64
  %r598 = call ptr @bs_list_push(ptr %r596, i64 %r597)
  store ptr %r598, ptr %r7
  store i64 0, ptr %r589
  br label %if_x_76
if_x_76:
  %r599 = load i64, ptr %r589
  %r600 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_72)
  %r601 = ptrtoint ptr @.str_72 to i64
  %r602 = call ptr @bs_list_push(ptr %r600, i64 %r601)
  store ptr %r602, ptr %r7
  %r603 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_73)
  %r604 = ptrtoint ptr @.str_73 to i64
  %r605 = call ptr @bs_list_push(ptr %r603, i64 %r604)
  store ptr %r605, ptr %r7
  %r606 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_3)
  %r607 = ptrtoint ptr @.str_3 to i64
  %r608 = call ptr @bs_list_push(ptr %r606, i64 %r607)
  store ptr %r608, ptr %r7
  %r609 = load ptr, ptr %r7
  %r610 = call ptr @bs_list_join(ptr %r609, ptr @.str_74)
  %r611 = call ptr @bs_str_concat(ptr %r610, ptr @.str_74)
  %r612 = load ptr, ptr %r93
  %r613 = icmp ne ptr %r612, %r611
  br i1 %r613, label %arc_d_77, label %arc_s_78
arc_d_77:
  call void @bs_dec_rc(ptr %r612)
  br label %arc_s_78
arc_s_78:
  %r614 = load ptr, ptr %r14
  %r615 = icmp ne ptr %r614, %r611
  br i1 %r615, label %arc_d_79, label %arc_s_80
arc_d_79:
  call void @bs_dec_rc(ptr %r614)
  br label %arc_s_80
arc_s_80:
  %r616 = load ptr, ptr %r12
  %r617 = icmp ne ptr %r616, %r611
  br i1 %r617, label %arc_d_81, label %arc_s_82
arc_d_81:
  call void @bs_dec_rc(ptr %r616)
  br label %arc_s_82
arc_s_82:
  %r618 = load ptr, ptr %r7
  %r619 = icmp ne ptr %r618, %r611
  br i1 %r619, label %arc_d_83, label %arc_s_84
arc_d_83:
  call void @bs_dec_rc(ptr %r618)
  br label %arc_s_84
arc_s_84:
  ret ptr %r611

}

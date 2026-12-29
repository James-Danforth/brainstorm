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
@.str_27 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"bsc\00" }, align 8
@.str_28 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"db\00" }, align 8
@.str_29 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"web\00" }, align 8
@.str_30 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"vec\00" }, align 8
@.str_31 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"regex\00" }, align 8
@.str_32 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"crypto\00" }, align 8
@.str_33 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"use std.\00" }, align 8
@.str_34 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"/core\00" }, align 8
@.str_35 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"std/\00" }, align 8
@.str_36 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-c\00" }, align 8
@.str_37 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"-Wno-override-module\00" }, align 8
@.str_38 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-o\00" }, align 8
@.str_39 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"brainstorm.toml\00" }, align 8
@.str_40 = private constant { i64, i32, i32, [37 x i8] } { i64 -1, i32 1, i32 36, [37 x i8] c"error: brainstorm.toml not found in \00" }, align 8
@.str_41 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"ERROR: \00" }, align 8
@.str_42 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c".brainstorm/\00" }, align 8
@.str_43 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c".brainstorm/self_obj\00" }, align 8
@.str_44 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-O3\00" }, align 8
@.str_45 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-O0\00" }, align 8
@.str_46 = private constant { i64, i32, i32, [43 x i8] } { i64 -1, i32 1, i32 42, [43 x i8] c"error: runtime bs_rt.c not found (checked \00" }, align 8
@.str_47 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c")\00" }, align 8
@.str_48 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"lib\00" }, align 8
@.str_49 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"bin\00" }, align 8
@.str_50 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"net\00" }, align 8
@.str_51 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"nonet\00" }, align 8
@.str_52 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c":\00" }, align 8
@.str_53 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"/bs_rt_\00" }, align 8
@.str_54 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c".o\00" }, align 8
@.str_55 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"-DBS_BUILD_LIB\00" }, align 8
@.str_56 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c"-DBS_ENABLE_NET\00" }, align 8
@.str_57 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"clang bs_rt.c failed: \00" }, align 8
@.str_58 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"/bs_policy.ll\00" }, align 8
@.str_59 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"/bs_policy_\00" }, align 8
@.str_60 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c"clang bs_policy.ll failed: \00" }, align 8
@.str_61 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".ll\00" }, align 8
@.str_62 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"_\00" }, align 8
@.str_63 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"clang \00" }, align 8
@.str_64 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c" failed: \00" }, align 8
@.str_65 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"-fuse-ld=lld\00" }, align 8
@.str_66 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"-shared\00" }, align 8
@.str_67 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"-lwinhttp\00" }, align 8
@.str_68 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"-lws2_32\00" }, align 8
@.str_69 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"-lm\00" }, align 8
@.str_70 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"-lpthread\00" }, align 8
@.str_71 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"#pragma once\00" }, align 8
@.str_72 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"#include <stdint.h>\00" }, align 8
@.str_73 = private constant { i64, i32, i32, [21 x i8] } { i64 -1, i32 1, i32 20, [21 x i8] c"#include <stdbool.h>\00" }, align 8
@.str_74 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"main\00" }, align 8
@.str_75 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"int\00" }, align 8
@.str_76 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"int64_t\00" }, align 8
@.str_77 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"float\00" }, align 8
@.str_78 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"double\00" }, align 8
@.str_79 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"bool\00" }, align 8
@.str_80 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"void*\00" }, align 8
@.str_81 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c" \00" }, align 8
@.str_82 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c", \00" }, align 8
@.str_83 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" bs_fn_\00" }, align 8
@.str_84 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"(\00" }, align 8
@.str_85 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c");\00" }, align 8
@.str_86 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c".dll\00" }, align 8
@.str_87 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c".h\00" }, align 8
@.str_88 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c".so\00" }, align 8
@.str_89 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c".dylib\00" }, align 8
@.str_90 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"\0A\00" }, align 8
@.str_91 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"{\22ok\22:true,\22out\22:\22\00" }, align 8
@.str_92 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"\22,\22compiled\22:\00" }, align 8
@.str_93 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c",\22cached\22:\00" }, align 8
@.str_94 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"}\00" }, align 8
@.str_95 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Built native \00" }, align 8
@.str_96 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c" (\00" }, align 8
@.str_97 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c" compiled, \00" }, align 8
@.str_98 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c" cached, \00" }, align 8
@.str_99 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"link failed: \00" }, align 8
@.str_100 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"1\00" }, align 8
@.str_101 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"ERROR: E0209 \00" }, align 8
@.str_102 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"::\00" }, align 8
@.str_103 = private constant { i64, i32, i32, [62 x i8] } { i64 -1, i32 1, i32 61, [62 x i8] c": example block targets private function \E2\80\94 mark it `pub fn`\00" }, align 8
@.str_104 = private constant { i64, i32, i32, [45 x i8] } { i64 -1, i32 1, i32 44, [45 x i8] c"{\22ok\22:true,\22passed\22:0,\22failed\22:0,\22cached\22:0}\00" }, align 8
@.str_105 = private constant { i64, i32, i32, [26 x i8] } { i64 -1, i32 1, i32 25, [26 x i8] c"Tests: 0 passed, 0 failed\00" }, align 8
@.str_106 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c".brainstorm/bs_test_runner.exe\00" }, align 8
@.str_107 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"test_ir\00" }, align 8
@.str_108 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"_bs_test_runner.bs\00" }, align 8
@.str_109 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"/boundaries\00" }, align 8
@.str_110 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"/brainstorm.toml\00" }, align 8
@.str_111 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"/core/hello.bs\00" }, align 8
@.str_112 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"/boundaries/main.bs\00" }, align 8
@.str_113 = private constant { i64, i32, i32, [33 x i8] } { i64 -1, i32 1, i32 32, [33 x i8] c"Initialized brainstorm project `\00" }, align 8
@.str_114 = private constant { i64, i32, i32, [2 x i8] } { i64 -1, i32 1, i32 1, [2 x i8] c"`\00" }, align 8
@.str_115 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"file\00" }, align 8
@.str_116 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"put\00" }, align 8
@.str_117 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"rename\00" }, align 8
@.str_118 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"rm\00" }, align 8
@.str_119 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"{\22ok\22:false,\22applied\22:\00" }, align 8
@.str_120 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c",\22errors\22:\00" }, align 8
@.str_121 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"dist/\00" }, align 8
@.str_122 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c".exe\00" }, align 8
@.str_123 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"ir\00" }, align 8
@.str_124 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22applied\22:\00" }, align 8
@.str_125 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c",\22run\22:\22\00" }, align 8
@.str_126 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"\22}\00" }, align 8
@.str_127 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"run failed: \00" }, align 8
@.str_128 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"Applied \00" }, align 8
@.str_129 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c" op(s) OK\00" }, align 8
@.str_130 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"--\00" }, align 8
@.str_131 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--project\00" }, align 8
@.str_132 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"--out\00" }, align 8
@.str_133 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--file\00" }, align 8
@.str_134 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--code\00" }, align 8
@.str_135 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--json\00" }, align 8
@.str_136 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--release\00" }, align 8
@.str_137 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"--lib\00" }, align 8
@.str_138 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"--apply\00" }, align 8
@.str_139 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"--strict\00" }, align 8
@.str_140 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"--run\00" }, align 8
@.str_141 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"--check\00" }, align 8
@.str_142 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--dry-run\00" }, align 8
@.str_143 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"--no-cache\00" }, align 8
@.str_144 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--verbose\00" }, align 8
@.str_145 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"--version\00" }, align 8
@.str_146 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-V\00" }, align 8
@.str_147 = private constant { i64, i32, i32, [31 x i8] } { i64 -1, i32 1, i32 30, [31 x i8] c"brainstorm 0.1.0 (self-hosted)\00" }, align 8
@.str_148 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"--help\00" }, align 8
@.str_149 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"-h\00" }, align 8
@.str_150 = private constant { i64, i32, i32, [166 x i8] } { i64 -1, i32 1, i32 165, [166 x i8] c"brainstorm 0.1.0 (self-hosted) \E2\80\94 init | brief | map | show | impact | search | pack | unpack | embed | put | rename | rm | apply | fmt | check | test | build | run\00" }, align 8
@.str_151 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"map\00" }, align 8
@.str_152 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"init\00" }, align 8
@.str_153 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"my-app\00" }, align 8
@.str_154 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"info\00" }, align 8
@.str_155 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"pkg=\00" }, align 8
@.str_156 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" entry=\00" }, align 8
@.str_157 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" cli=\00" }, align 8
@.str_158 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"lex\00" }, align 8
@.str_159 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"boundaries/main.bs\00" }, align 8
@.str_160 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c": \00" }, align 8
@.str_161 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c" tokens\00" }, align 8
@.str_162 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22created\22:\00" }, align 8
@.str_163 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Applied map: \00" }, align 8
@.str_164 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c" file(s) created\00" }, align 8
@.str_165 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"{\22ok\22:true,\22map\22:\22\00" }, align 8
@.str_166 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"brief\00" }, align 8
@.str_167 = private constant { i64, i32, i32, [17 x i8] } { i64 -1, i32 1, i32 16, [17 x i8] c"\22,\22diagnostics\22:\00" }, align 8
@.str_168 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"=== MAP ===\00" }, align 8
@.str_169 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"=== DIAGNOSTICS ===\00" }, align 8
@.str_170 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"show\00" }, align 8
@.str_171 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c"{\22ok\22:true,\22show\22:\22\00" }, align 8
@.str_172 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"impact\00" }, align 8
@.str_173 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22impact\22:\22\00" }, align 8
@.str_174 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"=== put \00" }, align 8
@.str_175 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" ===\0A\00" }, align 8
@.str_176 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"=== rename \00" }, align 8
@.str_177 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"error: cannot remove `\00" }, align 8
@.str_178 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"` \E2\80\94 \00" }, align 8
@.str_179 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c" caller(s) still reference it\00" }, align 8
@.str_180 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"=== rm \00" }, align 8
@.str_181 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"apply\00" }, align 8
@.str_182 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"fmt\00" }, align 8
@.str_183 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c" file(s) need formatting\00" }, align 8
@.str_184 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"Formatted \00" }, align 8
@.str_185 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c" file(s)\00" }, align 8
@.str_186 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"check\00" }, align 8
@.str_187 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:false,\22errors\22:\00" }, align 8
@.str_188 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c"{\22ok\22:true,\22checked\22:\00" }, align 8
@.str_189 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c",\22diagnostics\22:[]}\00" }, align 8
@.str_190 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c"CHECK OK: \00" }, align 8
@.str_191 = private constant { i64, i32, i32, [20 x i8] } { i64 -1, i32 1, i32 19, [20 x i8] c" modules (0 errors)\00" }, align 8
@.str_192 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"search\00" }, align 8
@.str_193 = private constant { i64, i32, i32, [22 x i8] } { i64 -1, i32 1, i32 21, [22 x i8] c".brainstorm/index.bsc\00" }, align 8
@.str_194 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"{\22ok\22:true,\22hits\22:\00" }, align 8
@.str_195 = private constant { i64, i32, i32, [16 x i8] } { i64 -1, i32 1, i32 15, [16 x i8] c",\22index_bytes\22:\00" }, align 8
@.str_196 = private constant { i64, i32, i32, [36 x i8] } { i64 -1, i32 1, i32 35, [36 x i8] c",\22bytes_decompressed\22:0,\22results\22:\22\00" }, align 8
@.str_197 = private constant { i64, i32, i32, [9 x i8] } { i64 -1, i32 1, i32 8, [9 x i8] c"SEARCH \22\00" }, align 8
@.str_198 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"\22: \00" }, align 8
@.str_199 = private constant { i64, i32, i32, [40 x i8] } { i64 -1, i32 1, i32 39, [40 x i8] c" hit(s) (0B source decompressed, index=\00" }, align 8
@.str_200 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"B)\00" }, align 8
@.str_201 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"  \00" }, align 8
@.str_202 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"pack\00" }, align 8
@.str_203 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c".bspkg\00" }, align 8
@.str_204 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"Packed \00" }, align 8
@.str_205 = private constant { i64, i32, i32, [11 x i8] } { i64 -1, i32 1, i32 10, [11 x i8] c" files -> \00" }, align 8
@.str_206 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"B -> \00" }, align 8
@.str_207 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"B, \00" }, align 8
@.str_208 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"%)\00" }, align 8
@.str_209 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"unpack\00" }, align 8
@.str_210 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Unpacked \00" }, align 8
@.str_211 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c" files from \00" }, align 8
@.str_212 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c" -> \00" }, align 8
@.str_213 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"embed\00" }, align 8
@.str_214 = private constant { i64, i32, i32, [23 x i8] } { i64 -1, i32 1, i32 22, [23 x i8] c"core/embedded_asset.bs\00" }, align 8
@.str_215 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"asset\00" }, align 8
@.str_216 = private constant { i64, i32, i32, [30 x i8] } { i64 -1, i32 1, i32 29, [30 x i8] c"error: could not read asset `\00" }, align 8
@.str_217 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Embedded \00" }, align 8
@.str_218 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"B) -> \00" }, align 8
@.str_219 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c" (fn \00" }, align 8
@.str_220 = private constant { i64, i32, i32, [19 x i8] } { i64 -1, i32 1, i32 18, [19 x i8] c"_bytes() -> Bytes)\00" }, align 8
@.str_221 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"test\00" }, align 8
@.str_222 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"build\00" }, align 8
@.str_223 = private constant { i64, i32, i32, [8 x i8] } { i64 -1, i32 1, i32 7, [8 x i8] c"self_ir\00" }, align 8
@.str_224 = private constant { i64, i32, i32, [4 x i8] } { i64 -1, i32 1, i32 3, [4 x i8] c"run\00" }, align 8
@.str_225 = private constant { i64, i32, i32, [25 x i8] } { i64 -1, i32 1, i32 24, [25 x i8] c"error: unknown command `\00" }, align 8
@.str_226 = private constant { i64, i32, i32, [28 x i8] } { i64 -1, i32 1, i32 27, [28 x i8] c"`. Run `brainstorm --help`.\00" }, align 8

define ptr @bs_fn_boundaries_main_bs_join_path(ptr %arg_root, ptr %arg_rel) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca ptr
  %r9 = alloca ptr
  %r10 = alloca i1
  %r18 = alloca i64
  %r30 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_rel, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call ptr @bs_str_replace(ptr %r3, ptr @.str_1, ptr @.str_2)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = call ptr @bs_str_replace(ptr %r6, ptr @.str_1, ptr @.str_2)
  %r8 = call ptr @bs_str_replace(ptr %r7, ptr @.str_3, ptr @.str_4)
  store ptr %r8, ptr %r9
  %r11 = load ptr, ptr %r5
  %r12 = call i8 @bs_str_eq(ptr %r11, ptr @.str_4)
  %r13 = icmp ne i8 %r12, 0
  store i1 %r13, ptr %r10
  br i1 %r13, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r14 = load ptr, ptr %r5
  %r15 = call i8 @bs_str_eq(ptr %r14, ptr @.str_5)
  %r16 = icmp ne i8 %r15, 0
  store i1 %r16, ptr %r10
  br label %sc_end_2
sc_end_2:
  %r17 = load i1, ptr %r10
  store i64 0, ptr %r18
  br i1 %r17, label %if_t_3, label %if_e_4
if_t_3:
  %r19 = load ptr, ptr %r9
  %r20 = call ptr @bs_str_concat(ptr @.str_3, ptr %r19)
  %r21 = load ptr, ptr %r9
  %r22 = icmp ne ptr %r21, %r20
  br i1 %r22, label %arc_d_6, label %arc_s_7
arc_d_6:
  call void @bs_dec_rc(ptr %r21)
  br label %arc_s_7
arc_s_7:
  %r23 = load ptr, ptr %r5
  %r24 = icmp ne ptr %r23, %r20
  br i1 %r24, label %arc_d_8, label %arc_s_9
arc_d_8:
  call void @bs_dec_rc(ptr %r23)
  br label %arc_s_9
arc_s_9:
  ret ptr %r20
if_e_4:
  br label %if_x_5
if_x_5:
  %r25 = load i64, ptr %r18
  %r26 = inttoptr i64 %r25 to ptr
  %r27 = load ptr, ptr %r5
  %r28 = call i8 @bs_str_ends_with(ptr %r27, ptr @.str_2)
  %r29 = icmp ne i8 %r28, 0
  store i64 0, ptr %r30
  br i1 %r29, label %if_t_10, label %if_e_11
if_t_10:
  %r31 = load ptr, ptr %r5
  %r32 = load ptr, ptr %r9
  %r33 = call ptr @bs_str_concat(ptr %r31, ptr %r32)
  %r34 = load ptr, ptr %r9
  %r35 = icmp ne ptr %r34, %r33
  br i1 %r35, label %arc_d_13, label %arc_s_14
arc_d_13:
  call void @bs_dec_rc(ptr %r34)
  br label %arc_s_14
arc_s_14:
  %r36 = load ptr, ptr %r5
  %r37 = icmp ne ptr %r36, %r33
  br i1 %r37, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r36)
  br label %arc_s_16
arc_s_16:
  ret ptr %r33
if_e_11:
  br label %if_x_12
if_x_12:
  %r38 = load i64, ptr %r30
  %r39 = inttoptr i64 %r38 to ptr
  %r40 = load ptr, ptr %r5
  %r41 = call ptr @bs_str_concat(ptr %r40, ptr @.str_2)
  %r42 = load ptr, ptr %r9
  %r43 = call ptr @bs_str_concat(ptr %r41, ptr %r42)
  %r44 = load ptr, ptr %r9
  %r45 = icmp ne ptr %r44, %r43
  br i1 %r45, label %arc_d_17, label %arc_s_18
arc_d_17:
  call void @bs_dec_rc(ptr %r44)
  br label %arc_s_18
arc_s_18:
  %r46 = load ptr, ptr %r5
  %r47 = icmp ne ptr %r46, %r43
  br i1 %r47, label %arc_d_19, label %arc_s_20
arc_d_19:
  call void @bs_dec_rc(ptr %r46)
  br label %arc_s_20
arc_s_20:
  ret ptr %r43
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
  %r15 = ptrtoint ptr %r14 to i64
  store i64 %r15, ptr %r12
  br label %if_x_6
if_x_6:
  %r16 = load i64, ptr %r12
  %r17 = inttoptr i64 %r16 to ptr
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

define ptr @bs_fn_boundaries_main_bs_find_clang_cmd() {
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

define ptr @bs_fn_boundaries_main_bs_find_lld_cmd() {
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

define ptr @bs_fn_boundaries_main_bs_find_rt_c(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca i64
  %r18 = alloca ptr
  %r23 = alloca ptr
  %r27 = alloca i64
  %r30 = alloca ptr
  %r34 = alloca i64
  %r53 = alloca ptr
  %r58 = alloca ptr
  %r62 = alloca i64
  %r65 = alloca ptr
  %r69 = alloca i64
  %r90 = alloca ptr
  %r95 = alloca ptr
  %r99 = alloca i64
  %r102 = alloca ptr
  %r106 = alloca i64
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
  %r26 = icmp eq i8 %r25, 0
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_9, label %if_e_10
if_t_9:
  %r28 = load ptr, ptr %r23
  %r29 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r28, ptr @.str_20)
  store ptr %r29, ptr %r30
  %r31 = load ptr, ptr %r30
  %r32 = call i8 @bs_fs_exists(ptr %r31)
  %r33 = icmp ne i8 %r32, 0
  store i64 0, ptr %r34
  br i1 %r33, label %if_t_12, label %if_e_13
if_t_12:
  %r35 = load ptr, ptr %r30
  call void @bs_inc_rc(ptr %r35)
  %r36 = load ptr, ptr %r30
  %r37 = icmp ne ptr %r36, %r35
  br i1 %r37, label %arc_d_15, label %arc_s_16
arc_d_15:
  call void @bs_dec_rc(ptr %r36)
  br label %arc_s_16
arc_s_16:
  %r38 = load ptr, ptr %r23
  %r39 = icmp ne ptr %r38, %r35
  br i1 %r39, label %arc_d_17, label %arc_s_18
arc_d_17:
  call void @bs_dec_rc(ptr %r38)
  br label %arc_s_18
arc_s_18:
  %r40 = load ptr, ptr %r4
  %r41 = icmp ne ptr %r40, %r35
  br i1 %r41, label %arc_d_19, label %arc_s_20
arc_d_19:
  call void @bs_dec_rc(ptr %r40)
  br label %arc_s_20
arc_s_20:
  ret ptr %r35
if_e_13:
  br label %if_x_14
if_x_14:
  %r42 = load i64, ptr %r34
  %r43 = inttoptr i64 %r42 to ptr
  call void @bs_inc_rc(ptr %r43)
  %r44 = load ptr, ptr %r30
  %r45 = icmp ne ptr %r44, %r43
  br i1 %r45, label %arc_d_21, label %arc_s_22
arc_d_21:
  call void @bs_dec_rc(ptr %r44)
  br label %arc_s_22
arc_s_22:
  %r46 = ptrtoint ptr %r43 to i64
  store i64 %r46, ptr %r27
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r47 = load i64, ptr %r27
  %r48 = inttoptr i64 %r47 to ptr
  %r49 = call ptr @bs_env_get(ptr @.str_21)
  %r50 = getelementptr inbounds i8, ptr %r49, i64 16
  %r51 = load i64, ptr %r50
  %r52 = icmp eq i64 %r51, 0
  br i1 %r52, label %coal_fb_23, label %coal_ok_24
coal_fb_23:
  store ptr @.str_4, ptr %r53
  br label %coal_end_25
coal_ok_24:
  %r54 = getelementptr inbounds i8, ptr %r49, i64 24
  %r55 = load i64, ptr %r54
  %r56 = inttoptr i64 %r55 to ptr
  store ptr %r56, ptr %r53
  br label %coal_end_25
coal_end_25:
  %r57 = load ptr, ptr %r53
  store ptr %r57, ptr %r58
  call void @bs_inc_rc(ptr %r57)
  %r59 = load ptr, ptr %r58
  %r60 = call i8 @bs_str_eq(ptr %r59, ptr @.str_4)
  %r61 = icmp eq i8 %r60, 0
  store i64 0, ptr %r62
  br i1 %r61, label %if_t_26, label %if_e_27
if_t_26:
  %r63 = load ptr, ptr %r58
  %r64 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r63, ptr @.str_22)
  store ptr %r64, ptr %r65
  %r66 = load ptr, ptr %r65
  %r67 = call i8 @bs_fs_exists(ptr %r66)
  %r68 = icmp ne i8 %r67, 0
  store i64 0, ptr %r69
  br i1 %r68, label %if_t_29, label %if_e_30
if_t_29:
  %r70 = load ptr, ptr %r65
  call void @bs_inc_rc(ptr %r70)
  %r71 = load ptr, ptr %r65
  %r72 = icmp ne ptr %r71, %r70
  br i1 %r72, label %arc_d_32, label %arc_s_33
arc_d_32:
  call void @bs_dec_rc(ptr %r71)
  br label %arc_s_33
arc_s_33:
  %r73 = load ptr, ptr %r58
  %r74 = icmp ne ptr %r73, %r70
  br i1 %r74, label %arc_d_34, label %arc_s_35
arc_d_34:
  call void @bs_dec_rc(ptr %r73)
  br label %arc_s_35
arc_s_35:
  %r75 = load ptr, ptr %r23
  %r76 = icmp ne ptr %r75, %r70
  br i1 %r76, label %arc_d_36, label %arc_s_37
arc_d_36:
  call void @bs_dec_rc(ptr %r75)
  br label %arc_s_37
arc_s_37:
  %r77 = load ptr, ptr %r4
  %r78 = icmp ne ptr %r77, %r70
  br i1 %r78, label %arc_d_38, label %arc_s_39
arc_d_38:
  call void @bs_dec_rc(ptr %r77)
  br label %arc_s_39
arc_s_39:
  ret ptr %r70
if_e_30:
  br label %if_x_31
if_x_31:
  %r79 = load i64, ptr %r69
  %r80 = inttoptr i64 %r79 to ptr
  call void @bs_inc_rc(ptr %r80)
  %r81 = load ptr, ptr %r65
  %r82 = icmp ne ptr %r81, %r80
  br i1 %r82, label %arc_d_40, label %arc_s_41
arc_d_40:
  call void @bs_dec_rc(ptr %r81)
  br label %arc_s_41
arc_s_41:
  %r83 = ptrtoint ptr %r80 to i64
  store i64 %r83, ptr %r62
  br label %if_x_28
if_e_27:
  br label %if_x_28
if_x_28:
  %r84 = load i64, ptr %r62
  %r85 = inttoptr i64 %r84 to ptr
  %r86 = call ptr @bs_env_get(ptr @.str_23)
  %r87 = getelementptr inbounds i8, ptr %r86, i64 16
  %r88 = load i64, ptr %r87
  %r89 = icmp eq i64 %r88, 0
  br i1 %r89, label %coal_fb_42, label %coal_ok_43
coal_fb_42:
  store ptr @.str_4, ptr %r90
  br label %coal_end_44
coal_ok_43:
  %r91 = getelementptr inbounds i8, ptr %r86, i64 24
  %r92 = load i64, ptr %r91
  %r93 = inttoptr i64 %r92 to ptr
  store ptr %r93, ptr %r90
  br label %coal_end_44
coal_end_44:
  %r94 = load ptr, ptr %r90
  store ptr %r94, ptr %r95
  call void @bs_inc_rc(ptr %r94)
  %r96 = load ptr, ptr %r95
  %r97 = call i8 @bs_str_eq(ptr %r96, ptr @.str_4)
  %r98 = icmp eq i8 %r97, 0
  store i64 0, ptr %r99
  br i1 %r98, label %if_t_45, label %if_e_46
if_t_45:
  %r100 = load ptr, ptr %r95
  %r101 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r100, ptr @.str_22)
  store ptr %r101, ptr %r102
  %r103 = load ptr, ptr %r102
  %r104 = call i8 @bs_fs_exists(ptr %r103)
  %r105 = icmp ne i8 %r104, 0
  store i64 0, ptr %r106
  br i1 %r105, label %if_t_48, label %if_e_49
if_t_48:
  %r107 = load ptr, ptr %r102
  call void @bs_inc_rc(ptr %r107)
  %r108 = load ptr, ptr %r102
  %r109 = icmp ne ptr %r108, %r107
  br i1 %r109, label %arc_d_51, label %arc_s_52
arc_d_51:
  call void @bs_dec_rc(ptr %r108)
  br label %arc_s_52
arc_s_52:
  %r110 = load ptr, ptr %r95
  %r111 = icmp ne ptr %r110, %r107
  br i1 %r111, label %arc_d_53, label %arc_s_54
arc_d_53:
  call void @bs_dec_rc(ptr %r110)
  br label %arc_s_54
arc_s_54:
  %r112 = load ptr, ptr %r58
  %r113 = icmp ne ptr %r112, %r107
  br i1 %r113, label %arc_d_55, label %arc_s_56
arc_d_55:
  call void @bs_dec_rc(ptr %r112)
  br label %arc_s_56
arc_s_56:
  %r114 = load ptr, ptr %r23
  %r115 = icmp ne ptr %r114, %r107
  br i1 %r115, label %arc_d_57, label %arc_s_58
arc_d_57:
  call void @bs_dec_rc(ptr %r114)
  br label %arc_s_58
arc_s_58:
  %r116 = load ptr, ptr %r4
  %r117 = icmp ne ptr %r116, %r107
  br i1 %r117, label %arc_d_59, label %arc_s_60
arc_d_59:
  call void @bs_dec_rc(ptr %r116)
  br label %arc_s_60
arc_s_60:
  ret ptr %r107
if_e_49:
  br label %if_x_50
if_x_50:
  %r118 = load i64, ptr %r106
  %r119 = inttoptr i64 %r118 to ptr
  call void @bs_inc_rc(ptr %r119)
  %r120 = load ptr, ptr %r102
  %r121 = icmp ne ptr %r120, %r119
  br i1 %r121, label %arc_d_61, label %arc_s_62
arc_d_61:
  call void @bs_dec_rc(ptr %r120)
  br label %arc_s_62
arc_s_62:
  %r122 = ptrtoint ptr %r119 to i64
  store i64 %r122, ptr %r99
  br label %if_x_47
if_e_46:
  br label %if_x_47
if_x_47:
  %r123 = load i64, ptr %r99
  %r124 = inttoptr i64 %r123 to ptr
  %r125 = load ptr, ptr %r95
  %r126 = icmp ne ptr %r125, @.str_24
  br i1 %r126, label %arc_d_63, label %arc_s_64
arc_d_63:
  call void @bs_dec_rc(ptr %r125)
  br label %arc_s_64
arc_s_64:
  %r127 = load ptr, ptr %r58
  %r128 = icmp ne ptr %r127, @.str_24
  br i1 %r128, label %arc_d_65, label %arc_s_66
arc_d_65:
  call void @bs_dec_rc(ptr %r127)
  br label %arc_s_66
arc_s_66:
  %r129 = load ptr, ptr %r23
  %r130 = icmp ne ptr %r129, @.str_24
  br i1 %r130, label %arc_d_67, label %arc_s_68
arc_d_67:
  call void @bs_dec_rc(ptr %r129)
  br label %arc_s_68
arc_s_68:
  %r131 = load ptr, ptr %r4
  %r132 = icmp ne ptr %r131, @.str_24
  br i1 %r132, label %arc_d_69, label %arc_s_70
arc_d_69:
  call void @bs_dec_rc(ptr %r131)
  br label %arc_s_70
arc_s_70:
  ret ptr @.str_24
}

define ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %arg_root) {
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

define ptr @bs_fn_boundaries_main_bs_find_stdlib_dir(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r8 = alloca i64
  %r18 = alloca ptr
  %r23 = alloca ptr
  %r24 = alloca i1
  %r32 = alloca i64
  %r44 = alloca ptr
  %r49 = alloca ptr
  %r53 = alloca i64
  %r56 = alloca ptr
  %r60 = alloca i64
  %r81 = alloca ptr
  %r86 = alloca ptr
  %r90 = alloca i64
  %r93 = alloca ptr
  %r97 = alloca i64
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
  %r27 = icmp eq i8 %r26, 0
  store i1 %r27, ptr %r24
  br i1 %r27, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r28 = load ptr, ptr %r23
  %r29 = call i8 @bs_fs_is_dir(ptr %r28)
  %r30 = icmp ne i8 %r29, 0
  store i1 %r30, ptr %r24
  br label %sc_end_10
sc_end_10:
  %r31 = load i1, ptr %r24
  store i64 0, ptr %r32
  br i1 %r31, label %if_t_11, label %if_e_12
if_t_11:
  %r33 = load ptr, ptr %r23
  call void @bs_inc_rc(ptr %r33)
  %r34 = load ptr, ptr %r23
  %r35 = icmp ne ptr %r34, %r33
  br i1 %r35, label %arc_d_14, label %arc_s_15
arc_d_14:
  call void @bs_dec_rc(ptr %r34)
  br label %arc_s_15
arc_s_15:
  %r36 = load ptr, ptr %r4
  %r37 = icmp ne ptr %r36, %r33
  br i1 %r37, label %arc_d_16, label %arc_s_17
arc_d_16:
  call void @bs_dec_rc(ptr %r36)
  br label %arc_s_17
arc_s_17:
  ret ptr %r33
if_e_12:
  br label %if_x_13
if_x_13:
  %r38 = load i64, ptr %r32
  %r39 = inttoptr i64 %r38 to ptr
  %r40 = call ptr @bs_env_get(ptr @.str_21)
  %r41 = getelementptr inbounds i8, ptr %r40, i64 16
  %r42 = load i64, ptr %r41
  %r43 = icmp eq i64 %r42, 0
  br i1 %r43, label %coal_fb_18, label %coal_ok_19
coal_fb_18:
  store ptr @.str_4, ptr %r44
  br label %coal_end_20
coal_ok_19:
  %r45 = getelementptr inbounds i8, ptr %r40, i64 24
  %r46 = load i64, ptr %r45
  %r47 = inttoptr i64 %r46 to ptr
  store ptr %r47, ptr %r44
  br label %coal_end_20
coal_end_20:
  %r48 = load ptr, ptr %r44
  store ptr %r48, ptr %r49
  call void @bs_inc_rc(ptr %r48)
  %r50 = load ptr, ptr %r49
  %r51 = call i8 @bs_str_eq(ptr %r50, ptr @.str_4)
  %r52 = icmp eq i8 %r51, 0
  store i64 0, ptr %r53
  br i1 %r52, label %if_t_21, label %if_e_22
if_t_21:
  %r54 = load ptr, ptr %r49
  %r55 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r54, ptr @.str_26)
  store ptr %r55, ptr %r56
  %r57 = load ptr, ptr %r56
  %r58 = call i8 @bs_fs_is_dir(ptr %r57)
  %r59 = icmp ne i8 %r58, 0
  store i64 0, ptr %r60
  br i1 %r59, label %if_t_24, label %if_e_25
if_t_24:
  %r61 = load ptr, ptr %r56
  call void @bs_inc_rc(ptr %r61)
  %r62 = load ptr, ptr %r56
  %r63 = icmp ne ptr %r62, %r61
  br i1 %r63, label %arc_d_27, label %arc_s_28
arc_d_27:
  call void @bs_dec_rc(ptr %r62)
  br label %arc_s_28
arc_s_28:
  %r64 = load ptr, ptr %r49
  %r65 = icmp ne ptr %r64, %r61
  br i1 %r65, label %arc_d_29, label %arc_s_30
arc_d_29:
  call void @bs_dec_rc(ptr %r64)
  br label %arc_s_30
arc_s_30:
  %r66 = load ptr, ptr %r23
  %r67 = icmp ne ptr %r66, %r61
  br i1 %r67, label %arc_d_31, label %arc_s_32
arc_d_31:
  call void @bs_dec_rc(ptr %r66)
  br label %arc_s_32
arc_s_32:
  %r68 = load ptr, ptr %r4
  %r69 = icmp ne ptr %r68, %r61
  br i1 %r69, label %arc_d_33, label %arc_s_34
arc_d_33:
  call void @bs_dec_rc(ptr %r68)
  br label %arc_s_34
arc_s_34:
  ret ptr %r61
if_e_25:
  br label %if_x_26
if_x_26:
  %r70 = load i64, ptr %r60
  %r71 = inttoptr i64 %r70 to ptr
  call void @bs_inc_rc(ptr %r71)
  %r72 = load ptr, ptr %r56
  %r73 = icmp ne ptr %r72, %r71
  br i1 %r73, label %arc_d_35, label %arc_s_36
arc_d_35:
  call void @bs_dec_rc(ptr %r72)
  br label %arc_s_36
arc_s_36:
  %r74 = ptrtoint ptr %r71 to i64
  store i64 %r74, ptr %r53
  br label %if_x_23
if_e_22:
  br label %if_x_23
if_x_23:
  %r75 = load i64, ptr %r53
  %r76 = inttoptr i64 %r75 to ptr
  %r77 = call ptr @bs_env_get(ptr @.str_23)
  %r78 = getelementptr inbounds i8, ptr %r77, i64 16
  %r79 = load i64, ptr %r78
  %r80 = icmp eq i64 %r79, 0
  br i1 %r80, label %coal_fb_37, label %coal_ok_38
coal_fb_37:
  store ptr @.str_4, ptr %r81
  br label %coal_end_39
coal_ok_38:
  %r82 = getelementptr inbounds i8, ptr %r77, i64 24
  %r83 = load i64, ptr %r82
  %r84 = inttoptr i64 %r83 to ptr
  store ptr %r84, ptr %r81
  br label %coal_end_39
coal_end_39:
  %r85 = load ptr, ptr %r81
  store ptr %r85, ptr %r86
  call void @bs_inc_rc(ptr %r85)
  %r87 = load ptr, ptr %r86
  %r88 = call i8 @bs_str_eq(ptr %r87, ptr @.str_4)
  %r89 = icmp eq i8 %r88, 0
  store i64 0, ptr %r90
  br i1 %r89, label %if_t_40, label %if_e_41
if_t_40:
  %r91 = load ptr, ptr %r86
  %r92 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r91, ptr @.str_26)
  store ptr %r92, ptr %r93
  %r94 = load ptr, ptr %r93
  %r95 = call i8 @bs_fs_is_dir(ptr %r94)
  %r96 = icmp ne i8 %r95, 0
  store i64 0, ptr %r97
  br i1 %r96, label %if_t_43, label %if_e_44
if_t_43:
  %r98 = load ptr, ptr %r93
  call void @bs_inc_rc(ptr %r98)
  %r99 = load ptr, ptr %r93
  %r100 = icmp ne ptr %r99, %r98
  br i1 %r100, label %arc_d_46, label %arc_s_47
arc_d_46:
  call void @bs_dec_rc(ptr %r99)
  br label %arc_s_47
arc_s_47:
  %r101 = load ptr, ptr %r86
  %r102 = icmp ne ptr %r101, %r98
  br i1 %r102, label %arc_d_48, label %arc_s_49
arc_d_48:
  call void @bs_dec_rc(ptr %r101)
  br label %arc_s_49
arc_s_49:
  %r103 = load ptr, ptr %r49
  %r104 = icmp ne ptr %r103, %r98
  br i1 %r104, label %arc_d_50, label %arc_s_51
arc_d_50:
  call void @bs_dec_rc(ptr %r103)
  br label %arc_s_51
arc_s_51:
  %r105 = load ptr, ptr %r23
  %r106 = icmp ne ptr %r105, %r98
  br i1 %r106, label %arc_d_52, label %arc_s_53
arc_d_52:
  call void @bs_dec_rc(ptr %r105)
  br label %arc_s_53
arc_s_53:
  %r107 = load ptr, ptr %r4
  %r108 = icmp ne ptr %r107, %r98
  br i1 %r108, label %arc_d_54, label %arc_s_55
arc_d_54:
  call void @bs_dec_rc(ptr %r107)
  br label %arc_s_55
arc_s_55:
  ret ptr %r98
if_e_44:
  br label %if_x_45
if_x_45:
  %r109 = load i64, ptr %r97
  %r110 = inttoptr i64 %r109 to ptr
  call void @bs_inc_rc(ptr %r110)
  %r111 = load ptr, ptr %r93
  %r112 = icmp ne ptr %r111, %r110
  br i1 %r112, label %arc_d_56, label %arc_s_57
arc_d_56:
  call void @bs_dec_rc(ptr %r111)
  br label %arc_s_57
arc_s_57:
  %r113 = ptrtoint ptr %r110 to i64
  store i64 %r113, ptr %r90
  br label %if_x_42
if_e_41:
  br label %if_x_42
if_x_42:
  %r114 = load i64, ptr %r90
  %r115 = inttoptr i64 %r114 to ptr
  %r116 = load ptr, ptr %r86
  %r117 = icmp ne ptr %r116, @.str_4
  br i1 %r117, label %arc_d_58, label %arc_s_59
arc_d_58:
  call void @bs_dec_rc(ptr %r116)
  br label %arc_s_59
arc_s_59:
  %r118 = load ptr, ptr %r49
  %r119 = icmp ne ptr %r118, @.str_4
  br i1 %r119, label %arc_d_60, label %arc_s_61
arc_d_60:
  call void @bs_dec_rc(ptr %r118)
  br label %arc_s_61
arc_s_61:
  %r120 = load ptr, ptr %r23
  %r121 = icmp ne ptr %r120, @.str_4
  br i1 %r121, label %arc_d_62, label %arc_s_63
arc_d_62:
  call void @bs_dec_rc(ptr %r120)
  br label %arc_s_63
arc_s_63:
  %r122 = load ptr, ptr %r4
  %r123 = icmp ne ptr %r122, @.str_4
  br i1 %r123, label %arc_d_64, label %arc_s_65
arc_d_64:
  call void @bs_dec_rc(ptr %r122)
  br label %arc_s_65
arc_s_65:
  ret ptr @.str_4
}

define ptr @bs_fn_boundaries_main_bs_load_asts(ptr %arg_root) {
entry:
  %r1 = alloca ptr
  %r4 = alloca ptr
  %r6 = alloca ptr
  %r8 = alloca ptr
  %r24 = alloca ptr
  %r31 = alloca i64
  %r32 = alloca ptr
  %r45 = alloca ptr
  %r50 = alloca ptr
  %r57 = alloca i64
  %r58 = alloca ptr
  %r70 = alloca i64
  %r71 = alloca i1
  %r78 = alloca i64
  %r79 = alloca ptr
  %r89 = alloca i64
  %r95 = alloca i64
  %r116 = alloca i64
  %r119 = alloca ptr
  %r123 = alloca i64
  %r130 = alloca i64
  %r131 = alloca ptr
  %r141 = alloca ptr
  %r147 = alloca ptr
  %r153 = alloca ptr
  %r160 = alloca i64
  %r161 = alloca ptr
  %r170 = alloca i64
  %r178 = alloca ptr
  %r183 = alloca ptr
  store ptr %arg_root, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r2, ptr @.str_4)
  store ptr %r3, ptr %r4
  %r5 = call ptr @bs_list_alloc(i64 0)
  store ptr %r5, ptr %r6
  %r7 = call ptr @bs_list_alloc(i64 0)
  store ptr %r7, ptr %r8
  %r9 = call ptr @bs_list_alloc(i64 6)
  %r10 = getelementptr inbounds i8, ptr %r9, i64 24
  %r11 = load ptr, ptr %r10
  call void @bs_inc_rc(ptr @.str_27)
  %r12 = ptrtoint ptr @.str_27 to i64
  %r13 = getelementptr inbounds i64, ptr %r11, i64 0
  store i64 %r12, ptr %r13
  call void @bs_inc_rc(ptr @.str_28)
  %r14 = ptrtoint ptr @.str_28 to i64
  %r15 = getelementptr inbounds i64, ptr %r11, i64 1
  store i64 %r14, ptr %r15
  call void @bs_inc_rc(ptr @.str_29)
  %r16 = ptrtoint ptr @.str_29 to i64
  %r17 = getelementptr inbounds i64, ptr %r11, i64 2
  store i64 %r16, ptr %r17
  call void @bs_inc_rc(ptr @.str_30)
  %r18 = ptrtoint ptr @.str_30 to i64
  %r19 = getelementptr inbounds i64, ptr %r11, i64 3
  store i64 %r18, ptr %r19
  call void @bs_inc_rc(ptr @.str_31)
  %r20 = ptrtoint ptr @.str_31 to i64
  %r21 = getelementptr inbounds i64, ptr %r11, i64 4
  store i64 %r20, ptr %r21
  call void @bs_inc_rc(ptr @.str_32)
  %r22 = ptrtoint ptr @.str_32 to i64
  %r23 = getelementptr inbounds i64, ptr %r11, i64 5
  store i64 %r22, ptr %r23
  store ptr %r9, ptr %r24
  %r25 = load ptr, ptr %r4
  %r26 = getelementptr inbounds i8, ptr %r25, i64 12
  %r27 = load i32, ptr %r26
  %r28 = zext i32 %r27 to i64
  %r29 = getelementptr inbounds i8, ptr %r25, i64 24
  %r30 = load ptr, ptr %r29
  store i64 0, ptr %r31
  br label %f_c_1
f_c_1:
  %r33 = load i64, ptr %r31
  %r34 = icmp slt i64 %r33, %r28
  br i1 %r34, label %f_b_2, label %f_e_4
f_b_2:
  %r35 = getelementptr inbounds i64, ptr %r30, i64 %r33
  %r36 = load i64, ptr %r35
  %r37 = inttoptr i64 %r36 to ptr
  store ptr %r37, ptr %r32
  %r38 = load ptr, ptr %r1
  %r39 = load ptr, ptr %r32
  %r40 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r38, ptr %r39)
  %r41 = call ptr @bs_fs_read(ptr %r40)
  %r42 = getelementptr inbounds i8, ptr %r41, i64 16
  %r43 = load i64, ptr %r42
  %r44 = icmp eq i64 %r43, 0
  br i1 %r44, label %coal_fb_5, label %coal_ok_6
coal_fb_5:
  store ptr @.str_4, ptr %r45
  br label %coal_end_7
coal_ok_6:
  %r46 = getelementptr inbounds i8, ptr %r41, i64 24
  %r47 = load i64, ptr %r46
  %r48 = inttoptr i64 %r47 to ptr
  store ptr %r48, ptr %r45
  br label %coal_end_7
coal_end_7:
  %r49 = load ptr, ptr %r45
  store ptr %r49, ptr %r50
  call void @bs_inc_rc(ptr %r49)
  %r51 = load ptr, ptr %r24
  %r52 = getelementptr inbounds i8, ptr %r51, i64 12
  %r53 = load i32, ptr %r52
  %r54 = zext i32 %r53 to i64
  %r55 = getelementptr inbounds i8, ptr %r51, i64 24
  %r56 = load ptr, ptr %r55
  store i64 0, ptr %r57
  br label %f_c_8
f_c_8:
  %r59 = load i64, ptr %r57
  %r60 = icmp slt i64 %r59, %r54
  br i1 %r60, label %f_b_9, label %f_e_11
f_b_9:
  %r61 = getelementptr inbounds i64, ptr %r56, i64 %r59
  %r62 = load i64, ptr %r61
  %r63 = inttoptr i64 %r62 to ptr
  store ptr %r63, ptr %r58
  %r64 = load ptr, ptr %r50
  %r65 = load ptr, ptr %r58
  %r66 = call ptr @bs_str_concat(ptr @.str_33, ptr %r65)
  %r67 = call ptr @bs_str_concat(ptr %r66, ptr @.str_5)
  %r68 = call i8 @bs_str_contains(ptr %r64, ptr %r67)
  %r69 = icmp ne i8 %r68, 0
  store i64 0, ptr %r70
  br i1 %r69, label %if_t_12, label %if_e_13
if_t_12:
  store i1 false, ptr %r71
  %r72 = load ptr, ptr %r8
  %r73 = getelementptr inbounds i8, ptr %r72, i64 12
  %r74 = load i32, ptr %r73
  %r75 = zext i32 %r74 to i64
  %r76 = getelementptr inbounds i8, ptr %r72, i64 24
  %r77 = load ptr, ptr %r76
  store i64 0, ptr %r78
  br label %f_c_15
f_c_15:
  %r80 = load i64, ptr %r78
  %r81 = icmp slt i64 %r80, %r75
  br i1 %r81, label %f_b_16, label %f_e_18
f_b_16:
  %r82 = getelementptr inbounds i64, ptr %r77, i64 %r80
  %r83 = load i64, ptr %r82
  %r84 = inttoptr i64 %r83 to ptr
  store ptr %r84, ptr %r79
  %r85 = load ptr, ptr %r79
  %r86 = load ptr, ptr %r58
  %r87 = call i8 @bs_str_eq(ptr %r85, ptr %r86)
  %r88 = icmp ne i8 %r87, 0
  store i64 0, ptr %r89
  br i1 %r88, label %if_t_19, label %if_e_20
if_t_19:
  store i1 true, ptr %r71
  store i64 0, ptr %r89
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r90 = load i64, ptr %r89
  br label %f_s_17
f_s_17:
  %r91 = add i64 %r80, 1
  store i64 %r91, ptr %r78
  br label %f_c_15
f_e_18:
  %r92 = load i1, ptr %r71
  %r94 = xor i1 %r92, true
  store i64 0, ptr %r95
  br i1 %r94, label %if_t_22, label %if_e_23
if_t_22:
  %r96 = load ptr, ptr %r8
  %r97 = load ptr, ptr %r58
  call void @bs_inc_rc(ptr %r97)
  %r98 = ptrtoint ptr %r97 to i64
  %r99 = call ptr @bs_list_push(ptr %r96, i64 %r98)
  store ptr %r99, ptr %r8
  store i64 0, ptr %r95
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r100 = load i64, ptr %r95
  store i64 %r100, ptr %r70
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r101 = load i64, ptr %r70
  br label %f_s_10
f_s_10:
  %r102 = add i64 %r59, 1
  store i64 %r102, ptr %r57
  br label %f_c_8
f_e_11:
  %r103 = load ptr, ptr %r6
  %r104 = load ptr, ptr %r32
  %r105 = load ptr, ptr %r50
  %r106 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r104, ptr %r105)
  call void @bs_inc_rc(ptr %r106)
  %r107 = ptrtoint ptr %r106 to i64
  %r108 = call ptr @bs_list_push(ptr %r103, i64 %r107)
  store ptr %r108, ptr %r6
  %r109 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r109)
  br label %f_s_3
f_s_3:
  %r110 = add i64 %r33, 1
  store i64 %r110, ptr %r31
  br label %f_c_1
f_e_4:
  %r111 = load ptr, ptr %r8
  %r112 = getelementptr inbounds i8, ptr %r111, i64 12
  %r113 = load i32, ptr %r112
  %r114 = zext i32 %r113 to i64
  %r115 = icmp sgt i64 %r114, 0
  store i64 0, ptr %r116
  br i1 %r115, label %if_t_25, label %if_e_26
if_t_25:
  %r117 = load ptr, ptr %r1
  %r118 = call ptr @bs_fn_boundaries_main_bs_find_stdlib_dir(ptr %r117)
  store ptr %r118, ptr %r119
  %r120 = load ptr, ptr %r119
  %r121 = call i8 @bs_str_eq(ptr %r120, ptr @.str_4)
  %r122 = icmp eq i8 %r121, 0
  store i64 0, ptr %r123
  br i1 %r122, label %if_t_28, label %if_e_29
if_t_28:
  %r124 = load ptr, ptr %r8
  %r125 = getelementptr inbounds i8, ptr %r124, i64 12
  %r126 = load i32, ptr %r125
  %r127 = zext i32 %r126 to i64
  %r128 = getelementptr inbounds i8, ptr %r124, i64 24
  %r129 = load ptr, ptr %r128
  store i64 0, ptr %r130
  br label %f_c_31
f_c_31:
  %r132 = load i64, ptr %r130
  %r133 = icmp slt i64 %r132, %r127
  br i1 %r133, label %f_b_32, label %f_e_34
f_b_32:
  %r134 = getelementptr inbounds i64, ptr %r129, i64 %r132
  %r135 = load i64, ptr %r134
  %r136 = inttoptr i64 %r135 to ptr
  store ptr %r136, ptr %r131
  %r137 = load ptr, ptr %r119
  %r138 = load ptr, ptr %r131
  %r139 = call ptr @bs_str_concat(ptr %r138, ptr @.str_34)
  %r140 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r137, ptr %r139)
  store ptr %r140, ptr %r141
  %r142 = load ptr, ptr %r141
  %r143 = call ptr @bs_fs_list_dir(ptr %r142)
  %r144 = getelementptr inbounds i8, ptr %r143, i64 16
  %r145 = load i64, ptr %r144
  %r146 = icmp eq i64 %r145, 0
  br i1 %r146, label %coal_fb_35, label %coal_ok_36
coal_fb_35:
  %r148 = call ptr @bs_list_alloc(i64 0)
  store ptr %r148, ptr %r147
  br label %coal_end_37
coal_ok_36:
  %r149 = getelementptr inbounds i8, ptr %r143, i64 24
  %r150 = load i64, ptr %r149
  %r151 = inttoptr i64 %r150 to ptr
  store ptr %r151, ptr %r147
  br label %coal_end_37
coal_end_37:
  %r152 = load ptr, ptr %r147
  store ptr %r152, ptr %r153
  call void @bs_inc_rc(ptr %r152)
  %r154 = load ptr, ptr %r153
  %r155 = getelementptr inbounds i8, ptr %r154, i64 12
  %r156 = load i32, ptr %r155
  %r157 = zext i32 %r156 to i64
  %r158 = getelementptr inbounds i8, ptr %r154, i64 24
  %r159 = load ptr, ptr %r158
  store i64 0, ptr %r160
  br label %f_c_38
f_c_38:
  %r162 = load i64, ptr %r160
  %r163 = icmp slt i64 %r162, %r157
  br i1 %r163, label %f_b_39, label %f_e_41
f_b_39:
  %r164 = getelementptr inbounds i64, ptr %r159, i64 %r162
  %r165 = load i64, ptr %r164
  %r166 = inttoptr i64 %r165 to ptr
  store ptr %r166, ptr %r161
  %r167 = load ptr, ptr %r161
  %r168 = call i8 @bs_str_ends_with(ptr %r167, ptr @.str_13)
  %r169 = icmp ne i8 %r168, 0
  store i64 0, ptr %r170
  br i1 %r169, label %if_t_42, label %if_e_43
if_t_42:
  %r171 = load ptr, ptr %r141
  %r172 = load ptr, ptr %r161
  %r173 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r171, ptr %r172)
  %r174 = call ptr @bs_fs_read(ptr %r173)
  %r175 = getelementptr inbounds i8, ptr %r174, i64 16
  %r176 = load i64, ptr %r175
  %r177 = icmp eq i64 %r176, 0
  br i1 %r177, label %coal_fb_45, label %coal_ok_46
coal_fb_45:
  store ptr @.str_4, ptr %r178
  br label %coal_end_47
coal_ok_46:
  %r179 = getelementptr inbounds i8, ptr %r174, i64 24
  %r180 = load i64, ptr %r179
  %r181 = inttoptr i64 %r180 to ptr
  store ptr %r181, ptr %r178
  br label %coal_end_47
coal_end_47:
  %r182 = load ptr, ptr %r178
  store ptr %r182, ptr %r183
  call void @bs_inc_rc(ptr %r182)
  %r184 = load ptr, ptr %r6
  %r185 = load ptr, ptr %r131
  %r186 = call ptr @bs_str_concat(ptr @.str_35, ptr %r185)
  %r187 = call ptr @bs_str_concat(ptr %r186, ptr @.str_2)
  %r188 = load ptr, ptr %r161
  %r189 = call ptr @bs_str_concat(ptr %r187, ptr %r188)
  %r190 = load ptr, ptr %r183
  %r191 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r189, ptr %r190)
  call void @bs_inc_rc(ptr %r191)
  %r192 = ptrtoint ptr %r191 to i64
  %r193 = call ptr @bs_list_push(ptr %r184, i64 %r192)
  store ptr %r193, ptr %r6
  %r194 = load ptr, ptr %r183
  call void @bs_dec_rc(ptr %r194)
  store i64 0, ptr %r170
  br label %if_x_44
if_e_43:
  br label %if_x_44
if_x_44:
  %r195 = load i64, ptr %r170
  br label %f_s_40
f_s_40:
  %r196 = add i64 %r162, 1
  store i64 %r196, ptr %r160
  br label %f_c_38
f_e_41:
  %r197 = load ptr, ptr %r153
  call void @bs_dec_rc(ptr %r197)
  %r198 = load ptr, ptr %r141
  call void @bs_dec_rc(ptr %r198)
  br label %f_s_33
f_s_33:
  %r199 = add i64 %r132, 1
  store i64 %r199, ptr %r130
  br label %f_c_31
f_e_34:
  store i64 0, ptr %r123
  br label %if_x_30
if_e_29:
  br label %if_x_30
if_x_30:
  %r200 = load i64, ptr %r123
  %r201 = load ptr, ptr %r119
  call void @bs_dec_rc(ptr %r201)
  store i64 %r200, ptr %r116
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r202 = load i64, ptr %r116
  %r203 = load ptr, ptr %r6
  call void @bs_inc_rc(ptr %r203)
  %r204 = load ptr, ptr %r24
  %r205 = icmp ne ptr %r204, %r203
  br i1 %r205, label %arc_d_48, label %arc_s_49
arc_d_48:
  call void @bs_dec_rc(ptr %r204)
  br label %arc_s_49
arc_s_49:
  %r206 = load ptr, ptr %r8
  %r207 = icmp ne ptr %r206, %r203
  br i1 %r207, label %arc_d_50, label %arc_s_51
arc_d_50:
  call void @bs_dec_rc(ptr %r206)
  br label %arc_s_51
arc_s_51:
  %r208 = load ptr, ptr %r6
  %r209 = icmp ne ptr %r208, %r203
  br i1 %r209, label %arc_d_52, label %arc_s_53
arc_d_52:
  call void @bs_dec_rc(ptr %r208)
  br label %arc_s_53
arc_s_53:
  %r210 = load ptr, ptr %r4
  %r211 = icmp ne ptr %r210, %r203
  br i1 %r211, label %arc_d_54, label %arc_s_55
arc_d_54:
  call void @bs_dec_rc(ptr %r210)
  br label %arc_s_55
arc_s_55:
  ret ptr %r203
}

define ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %arg_root) {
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
  %r37 = call ptr @bs_map_set(ptr %r33, ptr %r34, i64 %r36)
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

define ptr @bs_fn_boundaries_main_bs_run_clang_obj(ptr %arg_clang, ptr %arg_src_path, ptr %arg_obj_path, ptr %arg_opt_flag, ptr %arg_extra_def) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r5 = alloca ptr
  %r16 = alloca ptr
  %r20 = alloca i64
  %r40 = alloca i64
  %r46 = alloca ptr
  %r54 = alloca ptr
  store ptr %arg_clang, ptr %r1
  store ptr %arg_src_path, ptr %r2
  store ptr %arg_obj_path, ptr %r3
  store ptr %arg_opt_flag, ptr %r4
  store ptr %arg_extra_def, ptr %r5
  %r6 = call ptr @bs_list_alloc(i64 3)
  %r7 = getelementptr inbounds i8, ptr %r6, i64 24
  %r8 = load ptr, ptr %r7
  call void @bs_inc_rc(ptr @.str_36)
  %r9 = ptrtoint ptr @.str_36 to i64
  %r10 = getelementptr inbounds i64, ptr %r8, i64 0
  store i64 %r9, ptr %r10
  %r11 = load ptr, ptr %r4
  call void @bs_inc_rc(ptr %r11)
  %r12 = ptrtoint ptr %r11 to i64
  %r13 = getelementptr inbounds i64, ptr %r8, i64 1
  store i64 %r12, ptr %r13
  call void @bs_inc_rc(ptr @.str_37)
  %r14 = ptrtoint ptr @.str_37 to i64
  %r15 = getelementptr inbounds i64, ptr %r8, i64 2
  store i64 %r14, ptr %r15
  store ptr %r6, ptr %r16
  %r17 = load ptr, ptr %r5
  %r18 = call i8 @bs_str_eq(ptr %r17, ptr @.str_4)
  %r19 = icmp eq i8 %r18, 0
  store i64 0, ptr %r20
  br i1 %r19, label %if_t_1, label %if_e_2
if_t_1:
  %r21 = load ptr, ptr %r16
  %r22 = load ptr, ptr %r5
  call void @bs_inc_rc(ptr %r22)
  %r23 = ptrtoint ptr %r22 to i64
  %r24 = call ptr @bs_list_push(ptr %r21, i64 %r23)
  store ptr %r24, ptr %r16
  store i64 0, ptr %r20
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r25 = load i64, ptr %r20
  %r26 = load ptr, ptr %r16
  %r27 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r27)
  %r28 = ptrtoint ptr %r27 to i64
  %r29 = call ptr @bs_list_push(ptr %r26, i64 %r28)
  store ptr %r29, ptr %r16
  %r30 = load ptr, ptr %r16
  call void @bs_inc_rc(ptr @.str_38)
  %r31 = ptrtoint ptr @.str_38 to i64
  %r32 = call ptr @bs_list_push(ptr %r30, i64 %r31)
  store ptr %r32, ptr %r16
  %r33 = load ptr, ptr %r16
  %r34 = load ptr, ptr %r3
  call void @bs_inc_rc(ptr %r34)
  %r35 = ptrtoint ptr %r34 to i64
  %r36 = call ptr @bs_list_push(ptr %r33, i64 %r35)
  store ptr %r36, ptr %r16
  %r37 = load ptr, ptr %r1
  %r38 = load ptr, ptr %r16
  %r39 = call ptr @bs_proc_exec(ptr %r37, ptr %r38)
  store i64 0, ptr %r40
  %r41 = getelementptr inbounds i8, ptr %r39, i64 16
  %r42 = load i64, ptr %r41
  %r43 = icmp eq i64 %r42, 1
  br i1 %r43, label %m_arm_5, label %m_next_6
m_arm_5:
  %r44 = getelementptr inbounds i8, ptr %r39, i64 24
  %r45 = load i64, ptr %r44
  %r47 = inttoptr i64 %r45 to ptr
  store ptr %r47, ptr %r46
  %r48 = ptrtoint ptr @.str_4 to i64
  store i64 %r48, ptr %r40
  br label %m_end_4
m_next_6:
  %r49 = getelementptr inbounds i8, ptr %r39, i64 16
  %r50 = load i64, ptr %r49
  %r51 = icmp eq i64 %r50, 0
  br i1 %r51, label %m_arm_7, label %m_next_8
m_arm_7:
  %r52 = getelementptr inbounds i8, ptr %r39, i64 24
  %r53 = load i64, ptr %r52
  %r55 = inttoptr i64 %r53 to ptr
  store ptr %r55, ptr %r54
  %r56 = load ptr, ptr %r54
  %r57 = ptrtoint ptr %r56 to i64
  store i64 %r57, ptr %r40
  br label %m_end_4
m_next_8:
  br label %m_end_4
m_end_4:
  %r58 = load i64, ptr %r40
  %r59 = inttoptr i64 %r58 to ptr
  call void @bs_inc_rc(ptr %r59)
  %r60 = load ptr, ptr %r16
  %r61 = icmp ne ptr %r60, %r59
  br i1 %r61, label %arc_d_9, label %arc_s_10
arc_d_9:
  call void @bs_dec_rc(ptr %r60)
  br label %arc_s_10
arc_s_10:
  ret ptr %r59
}

define i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %arg_root, ptr %arg_out_bin, ptr %arg_ir_subdir, i1 %arg_release, i1 %arg_is_lib, i1 %arg_as_json, ptr %arg_extra_entry_path, ptr %arg_extra_entry_src) {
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
  %r34 = alloca ptr
  %r37 = alloca ptr
  %r41 = alloca i64
  %r56 = alloca ptr
  %r60 = alloca ptr
  %r61 = alloca i1
  %r71 = alloca i64
  %r78 = alloca i64
  %r79 = alloca ptr
  %r99 = alloca ptr
  %r102 = alloca ptr
  %r105 = alloca ptr
  %r108 = alloca ptr
  %r111 = alloca ptr
  %r114 = alloca ptr
  %r116 = alloca ptr
  %r118 = alloca i64
  %r123 = alloca ptr
  %r126 = alloca ptr
  %r132 = alloca ptr
  %r137 = alloca ptr
  %r141 = alloca i64
  %r163 = alloca i64
  %r168 = alloca ptr
  %r172 = alloca i64
  %r177 = alloca ptr
  %r190 = alloca ptr
  %r196 = alloca ptr
  %r202 = alloca i64
  %r204 = alloca i64
  %r209 = alloca i64
  %r217 = alloca ptr
  %r224 = alloca ptr
  %r228 = alloca i64
  %r258 = alloca ptr
  %r261 = alloca ptr
  %r265 = alloca ptr
  %r272 = alloca ptr
  %r278 = alloca ptr
  %r284 = alloca i64
  %r290 = alloca ptr
  %r294 = alloca i64
  %r332 = alloca ptr
  %r333 = alloca i64
  %r334 = alloca i64
  %r341 = alloca i64
  %r342 = alloca ptr
  %r355 = alloca i64
  %r361 = alloca ptr
  %r366 = alloca ptr
  %r372 = alloca ptr
  %r376 = alloca ptr
  %r383 = alloca ptr
  %r392 = alloca ptr
  %r396 = alloca i64
  %r404 = alloca ptr
  %r408 = alloca i64
  %r460 = alloca ptr
  %r467 = alloca i1
  %r469 = alloca ptr
  %r470 = alloca i1
  %r475 = alloca i64
  %r481 = alloca i64
  %r492 = alloca i64
  %r493 = alloca ptr
  %r512 = alloca i64
  %r520 = alloca i64
  %r528 = alloca i64
  %r543 = alloca i64
  %r549 = alloca ptr
  %r551 = alloca i64
  %r553 = alloca i64
  %r565 = alloca ptr
  %r572 = alloca i64
  %r573 = alloca ptr
  %r583 = alloca ptr
  %r592 = alloca i64
  %r593 = alloca ptr
  %r599 = alloca i1
  %r609 = alloca i64
  %r615 = alloca i64
  %r622 = alloca i64
  %r629 = alloca i64
  %r640 = alloca ptr
  %r642 = alloca ptr
  %r651 = alloca i64
  %r652 = alloca ptr
  %r663 = alloca i64
  %r670 = alloca i64
  %r677 = alloca i64
  %r688 = alloca ptr
  %r702 = alloca ptr
  %r730 = alloca ptr
  %r736 = alloca ptr
  %r744 = alloca i64
  %r746 = alloca i64
  %r804 = alloca ptr
  %r806 = alloca i64
  store ptr %arg_root, ptr %r1
  store ptr %arg_out_bin, ptr %r2
  store ptr %arg_ir_subdir, ptr %r3
  store i1 %arg_release, ptr %r4
  store i1 %arg_is_lib, ptr %r5
  store i1 %arg_as_json, ptr %r6
  store ptr %arg_extra_entry_path, ptr %r7
  store ptr %arg_extra_entry_src, ptr %r8
  %r9 = load ptr, ptr %r1
  %r10 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r9, ptr @.str_39)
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
  %r28 = call ptr @bs_str_concat(ptr @.str_40, ptr %r27)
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
  %r32 = load ptr, ptr %r22
  %r33 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r32)
  store ptr %r33, ptr %r34
  %r35 = load ptr, ptr %r1
  %r36 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r35)
  store ptr %r36, ptr %r37
  %r38 = load ptr, ptr %r7
  %r39 = call i8 @bs_str_eq(ptr %r38, ptr @.str_4)
  %r40 = icmp eq i8 %r39, 0
  store i64 0, ptr %r41
  br i1 %r40, label %if_t_7, label %if_e_8
if_t_7:
  %r42 = load ptr, ptr %r37
  %r43 = load ptr, ptr %r7
  %r44 = load ptr, ptr %r8
  %r45 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r43, ptr %r44)
  call void @bs_inc_rc(ptr %r45)
  %r46 = ptrtoint ptr %r45 to i64
  %r47 = call ptr @bs_list_push(ptr %r42, i64 %r46)
  store ptr %r47, ptr %r37
  %r48 = load ptr, ptr %r7
  %r49 = ptrtoint ptr %r48 to i64
  store i64 %r49, ptr %r41
  br label %if_x_9
if_e_8:
  %r50 = load ptr, ptr %r34
  %r51 = getelementptr inbounds i8, ptr %r50, i64 24
  %r52 = load ptr, ptr %r51
  %r53 = ptrtoint ptr %r52 to i64
  store i64 %r53, ptr %r41
  br label %if_x_9
if_x_9:
  %r54 = load i64, ptr %r41
  %r55 = inttoptr i64 %r54 to ptr
  store ptr %r55, ptr %r56
  call void @bs_inc_rc(ptr %r55)
  %r57 = load ptr, ptr %r34
  %r58 = load ptr, ptr %r37
  %r59 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r57, ptr %r58)
  store ptr %r59, ptr %r60
  %r62 = load ptr, ptr %r7
  %r63 = call i8 @bs_str_eq(ptr %r62, ptr @.str_4)
  %r64 = icmp ne i8 %r63, 0
  store i1 %r64, ptr %r61
  br i1 %r64, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r65 = load ptr, ptr %r60
  %r66 = getelementptr inbounds i8, ptr %r65, i64 12
  %r67 = load i32, ptr %r66
  %r68 = zext i32 %r67 to i64
  %r69 = icmp sgt i64 %r68, 0
  store i1 %r69, ptr %r61
  br label %sc_end_11
sc_end_11:
  %r70 = load i1, ptr %r61
  store i64 0, ptr %r71
  br i1 %r70, label %if_t_12, label %if_e_13
if_t_12:
  %r72 = load ptr, ptr %r60
  %r73 = getelementptr inbounds i8, ptr %r72, i64 12
  %r74 = load i32, ptr %r73
  %r75 = zext i32 %r74 to i64
  %r76 = getelementptr inbounds i8, ptr %r72, i64 24
  %r77 = load ptr, ptr %r76
  store i64 0, ptr %r78
  br label %f_c_15
f_c_15:
  %r80 = load i64, ptr %r78
  %r81 = icmp slt i64 %r80, %r75
  br i1 %r81, label %f_b_16, label %f_e_18
f_b_16:
  %r82 = getelementptr inbounds i64, ptr %r77, i64 %r80
  %r83 = load i64, ptr %r82
  %r84 = inttoptr i64 %r83 to ptr
  store ptr %r84, ptr %r79
  %r85 = load ptr, ptr %r79
  %r86 = call ptr @bs_str_concat(ptr @.str_41, ptr %r85)
  call void @bs_cli_print(ptr %r86)
  br label %f_s_17
f_s_17:
  %r87 = add i64 %r80, 1
  store i64 %r87, ptr %r78
  br label %f_c_15
f_e_18:
  %r88 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r88)
  %r89 = load ptr, ptr %r56
  call void @bs_dec_rc(ptr %r89)
  %r90 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r90)
  %r91 = load ptr, ptr %r34
  call void @bs_dec_rc(ptr %r91)
  %r92 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r92)
  %r93 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r93)
  ret i64 1
if_e_13:
  br label %if_x_14
if_x_14:
  %r94 = load i64, ptr %r71
  %r95 = load ptr, ptr %r1
  %r96 = load ptr, ptr %r3
  %r97 = call ptr @bs_str_concat(ptr @.str_42, ptr %r96)
  %r98 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r95, ptr %r97)
  store ptr %r98, ptr %r99
  %r100 = load ptr, ptr %r1
  %r101 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r100, ptr @.str_43)
  store ptr %r101, ptr %r102
  %r103 = load ptr, ptr %r1
  %r104 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r103, ptr @.str_7)
  store ptr %r104, ptr %r105
  %r106 = load ptr, ptr %r99
  %r107 = call ptr @bs_fs_mkdir(ptr %r106)
  store ptr %r107, ptr %r108
  %r109 = load ptr, ptr %r102
  %r110 = call ptr @bs_fs_mkdir(ptr %r109)
  store ptr %r110, ptr %r111
  %r112 = load ptr, ptr %r105
  %r113 = call ptr @bs_fs_mkdir(ptr %r112)
  store ptr %r113, ptr %r114
  %r115 = call ptr @bs_fn_boundaries_main_bs_find_clang_cmd()
  store ptr %r115, ptr %r116
  %r117 = load i1, ptr %r4
  store i64 0, ptr %r118
  br i1 %r117, label %if_t_19, label %if_e_20
if_t_19:
  %r119 = ptrtoint ptr @.str_44 to i64
  store i64 %r119, ptr %r118
  br label %if_x_21
if_e_20:
  %r120 = ptrtoint ptr @.str_45 to i64
  store i64 %r120, ptr %r118
  br label %if_x_21
if_x_21:
  %r121 = load i64, ptr %r118
  %r122 = inttoptr i64 %r121 to ptr
  store ptr %r122, ptr %r123
  call void @bs_inc_rc(ptr %r122)
  %r124 = load ptr, ptr %r1
  %r125 = call ptr @bs_fn_boundaries_main_bs_find_rt_c(ptr %r124)
  store ptr %r125, ptr %r126
  %r127 = load ptr, ptr %r126
  %r128 = call ptr @bs_fs_read(ptr %r127)
  %r129 = getelementptr inbounds i8, ptr %r128, i64 16
  %r130 = load i64, ptr %r129
  %r131 = icmp eq i64 %r130, 0
  br i1 %r131, label %coal_fb_22, label %coal_ok_23
coal_fb_22:
  store ptr @.str_4, ptr %r132
  br label %coal_end_24
coal_ok_23:
  %r133 = getelementptr inbounds i8, ptr %r128, i64 24
  %r134 = load i64, ptr %r133
  %r135 = inttoptr i64 %r134 to ptr
  store ptr %r135, ptr %r132
  br label %coal_end_24
coal_end_24:
  %r136 = load ptr, ptr %r132
  store ptr %r136, ptr %r137
  call void @bs_inc_rc(ptr %r136)
  %r138 = load ptr, ptr %r137
  %r139 = call i8 @bs_str_eq(ptr %r138, ptr @.str_4)
  %r140 = icmp ne i8 %r139, 0
  store i64 0, ptr %r141
  br i1 %r140, label %if_t_25, label %if_e_26
if_t_25:
  %r142 = load ptr, ptr %r126
  %r143 = call ptr @bs_str_concat(ptr @.str_46, ptr %r142)
  %r144 = call ptr @bs_str_concat(ptr %r143, ptr @.str_47)
  call void @bs_cli_print(ptr %r144)
  %r145 = load ptr, ptr %r137
  call void @bs_dec_rc(ptr %r145)
  %r146 = load ptr, ptr %r126
  call void @bs_dec_rc(ptr %r146)
  %r147 = load ptr, ptr %r123
  call void @bs_dec_rc(ptr %r147)
  %r148 = load ptr, ptr %r116
  call void @bs_dec_rc(ptr %r148)
  %r149 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r149)
  %r150 = load ptr, ptr %r111
  call void @bs_dec_rc(ptr %r150)
  %r151 = load ptr, ptr %r108
  call void @bs_dec_rc(ptr %r151)
  %r152 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r152)
  %r153 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r153)
  %r154 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r154)
  %r155 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r155)
  %r156 = load ptr, ptr %r56
  call void @bs_dec_rc(ptr %r156)
  %r157 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r157)
  %r158 = load ptr, ptr %r34
  call void @bs_dec_rc(ptr %r158)
  %r159 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r159)
  %r160 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r160)
  ret i64 1
if_e_26:
  br label %if_x_27
if_x_27:
  %r161 = load i64, ptr %r141
  %r162 = load i1, ptr %r5
  store i64 0, ptr %r163
  br i1 %r162, label %if_t_28, label %if_e_29
if_t_28:
  %r164 = ptrtoint ptr @.str_48 to i64
  store i64 %r164, ptr %r163
  br label %if_x_30
if_e_29:
  %r165 = ptrtoint ptr @.str_49 to i64
  store i64 %r165, ptr %r163
  br label %if_x_30
if_x_30:
  %r166 = load i64, ptr %r163
  %r167 = inttoptr i64 %r166 to ptr
  store ptr %r167, ptr %r168
  call void @bs_inc_rc(ptr %r167)
  %r169 = load ptr, ptr %r34
  %r170 = getelementptr inbounds i8, ptr %r169, i64 48
  %r171 = load i1, ptr %r170
  store i64 0, ptr %r172
  br i1 %r171, label %if_t_31, label %if_e_32
if_t_31:
  %r173 = ptrtoint ptr @.str_50 to i64
  store i64 %r173, ptr %r172
  br label %if_x_33
if_e_32:
  %r174 = ptrtoint ptr @.str_51 to i64
  store i64 %r174, ptr %r172
  br label %if_x_33
if_x_33:
  %r175 = load i64, ptr %r172
  %r176 = inttoptr i64 %r175 to ptr
  store ptr %r176, ptr %r177
  call void @bs_inc_rc(ptr %r176)
  %r178 = load ptr, ptr %r168
  %r179 = call ptr @bs_str_concat(ptr %r178, ptr @.str_52)
  %r180 = load ptr, ptr %r177
  %r181 = call ptr @bs_str_concat(ptr %r179, ptr %r180)
  %r182 = call ptr @bs_str_concat(ptr %r181, ptr @.str_52)
  %r183 = load ptr, ptr %r123
  %r184 = call ptr @bs_str_concat(ptr %r182, ptr %r183)
  %r185 = call ptr @bs_str_concat(ptr %r184, ptr @.str_52)
  %r186 = load ptr, ptr %r137
  %r187 = call ptr @bs_str_concat(ptr %r185, ptr %r186)
  %r188 = call ptr @bs_sha256(ptr %r187)
  %r189 = call ptr @bs_str_slice(ptr %r188, i64 0, i64 12)
  store ptr %r189, ptr %r190
  %r191 = load ptr, ptr %r102
  %r192 = call ptr @bs_str_concat(ptr %r191, ptr @.str_53)
  %r193 = load ptr, ptr %r190
  %r194 = call ptr @bs_str_concat(ptr %r192, ptr %r193)
  %r195 = call ptr @bs_str_concat(ptr %r194, ptr @.str_54)
  store ptr %r195, ptr %r196
  %r197 = load ptr, ptr %r196
  %r198 = call i8 @bs_fs_exists(ptr %r197)
  %r199 = icmp ne i8 %r198, 0
  %r201 = xor i1 %r199, true
  store i64 0, ptr %r202
  br i1 %r201, label %if_t_34, label %if_e_35
if_t_34:
  %r203 = load i1, ptr %r5
  store i64 0, ptr %r204
  br i1 %r203, label %if_t_37, label %if_e_38
if_t_37:
  %r205 = ptrtoint ptr @.str_55 to i64
  store i64 %r205, ptr %r204
  br label %if_x_39
if_e_38:
  %r206 = load ptr, ptr %r34
  %r207 = getelementptr inbounds i8, ptr %r206, i64 48
  %r208 = load i1, ptr %r207
  store i64 0, ptr %r209
  br i1 %r208, label %if_t_40, label %if_e_41
if_t_40:
  %r210 = ptrtoint ptr @.str_56 to i64
  store i64 %r210, ptr %r209
  br label %if_x_42
if_e_41:
  %r211 = ptrtoint ptr @.str_4 to i64
  store i64 %r211, ptr %r209
  br label %if_x_42
if_x_42:
  %r212 = load i64, ptr %r209
  %r213 = inttoptr i64 %r212 to ptr
  %r214 = ptrtoint ptr %r213 to i64
  store i64 %r214, ptr %r204
  br label %if_x_39
if_x_39:
  %r215 = load i64, ptr %r204
  %r216 = inttoptr i64 %r215 to ptr
  store ptr %r216, ptr %r217
  call void @bs_inc_rc(ptr %r216)
  %r218 = load ptr, ptr %r116
  %r219 = load ptr, ptr %r126
  %r220 = load ptr, ptr %r196
  %r221 = load ptr, ptr %r123
  %r222 = load ptr, ptr %r217
  %r223 = call ptr @bs_fn_boundaries_main_bs_run_clang_obj(ptr %r218, ptr %r219, ptr %r220, ptr %r221, ptr %r222)
  store ptr %r223, ptr %r224
  %r225 = load ptr, ptr %r224
  %r226 = call i8 @bs_str_eq(ptr %r225, ptr @.str_4)
  %r227 = icmp eq i8 %r226, 0
  store i64 0, ptr %r228
  br i1 %r227, label %if_t_43, label %if_e_44
if_t_43:
  %r229 = load ptr, ptr %r224
  %r230 = call ptr @bs_str_concat(ptr @.str_57, ptr %r229)
  call void @bs_cli_print(ptr %r230)
  %r231 = load ptr, ptr %r224
  call void @bs_dec_rc(ptr %r231)
  %r232 = load ptr, ptr %r217
  call void @bs_dec_rc(ptr %r232)
  %r233 = load ptr, ptr %r190
  call void @bs_dec_rc(ptr %r233)
  %r234 = load ptr, ptr %r177
  call void @bs_dec_rc(ptr %r234)
  %r235 = load ptr, ptr %r168
  call void @bs_dec_rc(ptr %r235)
  %r236 = load ptr, ptr %r137
  call void @bs_dec_rc(ptr %r236)
  %r237 = load ptr, ptr %r126
  call void @bs_dec_rc(ptr %r237)
  %r238 = load ptr, ptr %r123
  call void @bs_dec_rc(ptr %r238)
  %r239 = load ptr, ptr %r116
  call void @bs_dec_rc(ptr %r239)
  %r240 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r240)
  %r241 = load ptr, ptr %r111
  call void @bs_dec_rc(ptr %r241)
  %r242 = load ptr, ptr %r108
  call void @bs_dec_rc(ptr %r242)
  %r243 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r243)
  %r244 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r244)
  %r245 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r245)
  %r246 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r246)
  %r247 = load ptr, ptr %r56
  call void @bs_dec_rc(ptr %r247)
  %r248 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r248)
  %r249 = load ptr, ptr %r34
  call void @bs_dec_rc(ptr %r249)
  %r250 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r250)
  %r251 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r251)
  ret i64 1
if_e_44:
  br label %if_x_45
if_x_45:
  %r252 = load i64, ptr %r228
  %r253 = load ptr, ptr %r224
  call void @bs_dec_rc(ptr %r253)
  %r254 = load ptr, ptr %r217
  call void @bs_dec_rc(ptr %r254)
  store i64 %r252, ptr %r202
  br label %if_x_36
if_e_35:
  br label %if_x_36
if_x_36:
  %r255 = load i64, ptr %r202
  %r256 = load ptr, ptr %r34
  %r257 = call ptr @bs_fn_core_llvm_policy_bs_emit_policy_ll(ptr %r256)
  store ptr %r257, ptr %r258
  %r259 = load ptr, ptr %r99
  %r260 = call ptr @bs_str_concat(ptr %r259, ptr @.str_58)
  store ptr %r260, ptr %r261
  %r262 = load ptr, ptr %r261
  %r263 = load ptr, ptr %r258
  %r264 = call ptr @bs_fs_write(ptr %r262, ptr %r263)
  store ptr %r264, ptr %r265
  %r266 = load ptr, ptr %r123
  %r267 = call ptr @bs_str_concat(ptr %r266, ptr @.str_52)
  %r268 = load ptr, ptr %r258
  %r269 = call ptr @bs_str_concat(ptr %r267, ptr %r268)
  %r270 = call ptr @bs_sha256(ptr %r269)
  %r271 = call ptr @bs_str_slice(ptr %r270, i64 0, i64 12)
  store ptr %r271, ptr %r272
  %r273 = load ptr, ptr %r102
  %r274 = call ptr @bs_str_concat(ptr %r273, ptr @.str_59)
  %r275 = load ptr, ptr %r272
  %r276 = call ptr @bs_str_concat(ptr %r274, ptr %r275)
  %r277 = call ptr @bs_str_concat(ptr %r276, ptr @.str_54)
  store ptr %r277, ptr %r278
  %r279 = load ptr, ptr %r278
  %r280 = call i8 @bs_fs_exists(ptr %r279)
  %r281 = icmp ne i8 %r280, 0
  %r283 = xor i1 %r281, true
  store i64 0, ptr %r284
  br i1 %r283, label %if_t_46, label %if_e_47
if_t_46:
  %r285 = load ptr, ptr %r116
  %r286 = load ptr, ptr %r261
  %r287 = load ptr, ptr %r278
  %r288 = load ptr, ptr %r123
  %r289 = call ptr @bs_fn_boundaries_main_bs_run_clang_obj(ptr %r285, ptr %r286, ptr %r287, ptr %r288, ptr @.str_4)
  store ptr %r289, ptr %r290
  %r291 = load ptr, ptr %r290
  %r292 = call i8 @bs_str_eq(ptr %r291, ptr @.str_4)
  %r293 = icmp eq i8 %r292, 0
  store i64 0, ptr %r294
  br i1 %r293, label %if_t_49, label %if_e_50
if_t_49:
  %r295 = load ptr, ptr %r290
  %r296 = call ptr @bs_str_concat(ptr @.str_60, ptr %r295)
  call void @bs_cli_print(ptr %r296)
  %r297 = load ptr, ptr %r290
  call void @bs_dec_rc(ptr %r297)
  %r298 = load ptr, ptr %r272
  call void @bs_dec_rc(ptr %r298)
  %r299 = load ptr, ptr %r265
  call void @bs_dec_rc(ptr %r299)
  %r300 = load ptr, ptr %r258
  call void @bs_dec_rc(ptr %r300)
  %r301 = load ptr, ptr %r190
  call void @bs_dec_rc(ptr %r301)
  %r302 = load ptr, ptr %r177
  call void @bs_dec_rc(ptr %r302)
  %r303 = load ptr, ptr %r168
  call void @bs_dec_rc(ptr %r303)
  %r304 = load ptr, ptr %r137
  call void @bs_dec_rc(ptr %r304)
  %r305 = load ptr, ptr %r126
  call void @bs_dec_rc(ptr %r305)
  %r306 = load ptr, ptr %r123
  call void @bs_dec_rc(ptr %r306)
  %r307 = load ptr, ptr %r116
  call void @bs_dec_rc(ptr %r307)
  %r308 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r308)
  %r309 = load ptr, ptr %r111
  call void @bs_dec_rc(ptr %r309)
  %r310 = load ptr, ptr %r108
  call void @bs_dec_rc(ptr %r310)
  %r311 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r311)
  %r312 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r312)
  %r313 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r313)
  %r314 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r314)
  %r315 = load ptr, ptr %r56
  call void @bs_dec_rc(ptr %r315)
  %r316 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r316)
  %r317 = load ptr, ptr %r34
  call void @bs_dec_rc(ptr %r317)
  %r318 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r318)
  %r319 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r319)
  ret i64 1
if_e_50:
  br label %if_x_51
if_x_51:
  %r320 = load i64, ptr %r294
  %r321 = load ptr, ptr %r290
  call void @bs_dec_rc(ptr %r321)
  store i64 %r320, ptr %r284
  br label %if_x_48
if_e_47:
  br label %if_x_48
if_x_48:
  %r322 = load i64, ptr %r284
  %r323 = call ptr @bs_list_alloc(i64 2)
  %r324 = getelementptr inbounds i8, ptr %r323, i64 24
  %r325 = load ptr, ptr %r324
  %r326 = load ptr, ptr %r196
  call void @bs_inc_rc(ptr %r326)
  %r327 = ptrtoint ptr %r326 to i64
  %r328 = getelementptr inbounds i64, ptr %r325, i64 0
  store i64 %r327, ptr %r328
  %r329 = load ptr, ptr %r278
  call void @bs_inc_rc(ptr %r329)
  %r330 = ptrtoint ptr %r329 to i64
  %r331 = getelementptr inbounds i64, ptr %r325, i64 1
  store i64 %r330, ptr %r331
  store ptr %r323, ptr %r332
  store i64 0, ptr %r333
  store i64 0, ptr %r334
  %r335 = load ptr, ptr %r37
  %r336 = getelementptr inbounds i8, ptr %r335, i64 12
  %r337 = load i32, ptr %r336
  %r338 = zext i32 %r337 to i64
  %r339 = getelementptr inbounds i8, ptr %r335, i64 24
  %r340 = load ptr, ptr %r339
  store i64 0, ptr %r341
  br label %f_c_52
f_c_52:
  %r343 = load i64, ptr %r341
  %r344 = icmp slt i64 %r343, %r338
  br i1 %r344, label %f_b_53, label %f_e_55
f_b_53:
  %r345 = getelementptr inbounds i64, ptr %r340, i64 %r343
  %r346 = load i64, ptr %r345
  %r347 = inttoptr i64 %r346 to ptr
  store ptr %r347, ptr %r342
  %r348 = load ptr, ptr %r342
  %r349 = getelementptr inbounds i8, ptr %r348, i64 64
  %r350 = load ptr, ptr %r349
  %r351 = getelementptr inbounds i8, ptr %r350, i64 12
  %r352 = load i32, ptr %r351
  %r353 = zext i32 %r352 to i64
  %r354 = icmp eq i64 %r353, 0
  store i64 0, ptr %r355
  br i1 %r354, label %if_t_56, label %if_e_57
if_t_56:
  br label %f_s_54
if_e_57:
  br label %if_x_58
if_x_58:
  %r356 = load i64, ptr %r355
  %r357 = load ptr, ptr %r342
  %r358 = getelementptr inbounds i8, ptr %r357, i64 16
  %r359 = load ptr, ptr %r358
  %r360 = call ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr %r359)
  store ptr %r360, ptr %r361
  %r362 = load ptr, ptr %r342
  %r363 = load ptr, ptr %r56
  %r364 = load ptr, ptr %r37
  %r365 = call ptr @bs_fn_core_llvm_ir_bs_emit_module_ll(ptr %r362, ptr %r363, ptr %r364)
  store ptr %r365, ptr %r366
  %r367 = load ptr, ptr %r99
  %r368 = call ptr @bs_str_concat(ptr %r367, ptr @.str_2)
  %r369 = load ptr, ptr %r361
  %r370 = call ptr @bs_str_concat(ptr %r368, ptr %r369)
  %r371 = call ptr @bs_str_concat(ptr %r370, ptr @.str_61)
  store ptr %r371, ptr %r372
  %r373 = load ptr, ptr %r372
  %r374 = load ptr, ptr %r366
  %r375 = call ptr @bs_fs_write(ptr %r373, ptr %r374)
  store ptr %r375, ptr %r376
  %r377 = load ptr, ptr %r123
  %r378 = call ptr @bs_str_concat(ptr %r377, ptr @.str_52)
  %r379 = load ptr, ptr %r366
  %r380 = call ptr @bs_str_concat(ptr %r378, ptr %r379)
  %r381 = call ptr @bs_sha256(ptr %r380)
  %r382 = call ptr @bs_str_slice(ptr %r381, i64 0, i64 12)
  store ptr %r382, ptr %r383
  %r384 = load ptr, ptr %r102
  %r385 = call ptr @bs_str_concat(ptr %r384, ptr @.str_2)
  %r386 = load ptr, ptr %r361
  %r387 = call ptr @bs_str_concat(ptr %r385, ptr %r386)
  %r388 = call ptr @bs_str_concat(ptr %r387, ptr @.str_62)
  %r389 = load ptr, ptr %r383
  %r390 = call ptr @bs_str_concat(ptr %r388, ptr %r389)
  %r391 = call ptr @bs_str_concat(ptr %r390, ptr @.str_54)
  store ptr %r391, ptr %r392
  %r393 = load ptr, ptr %r392
  %r394 = call i8 @bs_fs_exists(ptr %r393)
  %r395 = icmp ne i8 %r394, 0
  store i64 0, ptr %r396
  br i1 %r395, label %if_t_59, label %if_e_60
if_t_59:
  %r397 = load i64, ptr %r334
  %r398 = add i64 %r397, 1
  store i64 %r398, ptr %r334
  store i64 0, ptr %r396
  br label %if_x_61
if_e_60:
  %r399 = load ptr, ptr %r116
  %r400 = load ptr, ptr %r372
  %r401 = load ptr, ptr %r392
  %r402 = load ptr, ptr %r123
  %r403 = call ptr @bs_fn_boundaries_main_bs_run_clang_obj(ptr %r399, ptr %r400, ptr %r401, ptr %r402, ptr @.str_4)
  store ptr %r403, ptr %r404
  %r405 = load ptr, ptr %r404
  %r406 = call i8 @bs_str_eq(ptr %r405, ptr @.str_4)
  %r407 = icmp eq i8 %r406, 0
  store i64 0, ptr %r408
  br i1 %r407, label %if_t_62, label %if_e_63
if_t_62:
  %r409 = load ptr, ptr %r361
  %r410 = call ptr @bs_str_concat(ptr @.str_63, ptr %r409)
  %r411 = call ptr @bs_str_concat(ptr %r410, ptr @.str_64)
  %r412 = load ptr, ptr %r404
  %r413 = call ptr @bs_str_concat(ptr %r411, ptr %r412)
  call void @bs_cli_print(ptr %r413)
  %r414 = load ptr, ptr %r404
  call void @bs_dec_rc(ptr %r414)
  %r415 = load ptr, ptr %r383
  call void @bs_dec_rc(ptr %r415)
  %r416 = load ptr, ptr %r376
  call void @bs_dec_rc(ptr %r416)
  %r417 = load ptr, ptr %r366
  call void @bs_dec_rc(ptr %r417)
  %r418 = load ptr, ptr %r361
  call void @bs_dec_rc(ptr %r418)
  %r419 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r419)
  %r420 = load ptr, ptr %r272
  call void @bs_dec_rc(ptr %r420)
  %r421 = load ptr, ptr %r265
  call void @bs_dec_rc(ptr %r421)
  %r422 = load ptr, ptr %r258
  call void @bs_dec_rc(ptr %r422)
  %r423 = load ptr, ptr %r190
  call void @bs_dec_rc(ptr %r423)
  %r424 = load ptr, ptr %r177
  call void @bs_dec_rc(ptr %r424)
  %r425 = load ptr, ptr %r168
  call void @bs_dec_rc(ptr %r425)
  %r426 = load ptr, ptr %r137
  call void @bs_dec_rc(ptr %r426)
  %r427 = load ptr, ptr %r126
  call void @bs_dec_rc(ptr %r427)
  %r428 = load ptr, ptr %r123
  call void @bs_dec_rc(ptr %r428)
  %r429 = load ptr, ptr %r116
  call void @bs_dec_rc(ptr %r429)
  %r430 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r430)
  %r431 = load ptr, ptr %r111
  call void @bs_dec_rc(ptr %r431)
  %r432 = load ptr, ptr %r108
  call void @bs_dec_rc(ptr %r432)
  %r433 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r433)
  %r434 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r434)
  %r435 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r435)
  %r436 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r436)
  %r437 = load ptr, ptr %r56
  call void @bs_dec_rc(ptr %r437)
  %r438 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r438)
  %r439 = load ptr, ptr %r34
  call void @bs_dec_rc(ptr %r439)
  %r440 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r440)
  %r441 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r441)
  ret i64 1
if_e_63:
  br label %if_x_64
if_x_64:
  %r442 = load i64, ptr %r408
  %r443 = load i64, ptr %r333
  %r444 = add i64 %r443, 1
  store i64 %r444, ptr %r333
  %r445 = load ptr, ptr %r404
  call void @bs_dec_rc(ptr %r445)
  store i64 0, ptr %r396
  br label %if_x_61
if_x_61:
  %r446 = load i64, ptr %r396
  %r447 = load ptr, ptr %r332
  %r448 = load ptr, ptr %r392
  call void @bs_inc_rc(ptr %r448)
  %r449 = ptrtoint ptr %r448 to i64
  %r450 = call ptr @bs_list_push(ptr %r447, i64 %r449)
  store ptr %r450, ptr %r332
  %r451 = load ptr, ptr %r383
  call void @bs_dec_rc(ptr %r451)
  %r452 = load ptr, ptr %r376
  call void @bs_dec_rc(ptr %r452)
  %r453 = load ptr, ptr %r366
  call void @bs_dec_rc(ptr %r453)
  %r454 = load ptr, ptr %r361
  call void @bs_dec_rc(ptr %r454)
  br label %f_s_54
f_s_54:
  %r455 = add i64 %r343, 1
  store i64 %r455, ptr %r341
  br label %f_c_52
f_e_55:
  %r456 = call ptr @bs_env_get(ptr @.str_21)
  %r457 = getelementptr inbounds i8, ptr %r456, i64 16
  %r458 = load i64, ptr %r457
  %r459 = icmp eq i64 %r458, 0
  br i1 %r459, label %coal_fb_65, label %coal_ok_66
coal_fb_65:
  store ptr @.str_4, ptr %r460
  br label %coal_end_67
coal_ok_66:
  %r461 = getelementptr inbounds i8, ptr %r456, i64 24
  %r462 = load i64, ptr %r461
  %r463 = inttoptr i64 %r462 to ptr
  store ptr %r463, ptr %r460
  br label %coal_end_67
coal_end_67:
  %r464 = load ptr, ptr %r460
  %r465 = call i8 @bs_str_eq(ptr %r464, ptr @.str_4)
  %r466 = icmp eq i8 %r465, 0
  store i1 %r466, ptr %r467
  %r468 = call ptr @bs_list_alloc(i64 0)
  store ptr %r468, ptr %r469
  %r471 = load i1, ptr %r467
  store i1 %r471, ptr %r470
  br i1 %r471, label %sc_rhs_68, label %sc_end_69
sc_rhs_68:
  %r472 = call i8 @bs_fs_exists(ptr @.str_16)
  %r473 = icmp ne i8 %r472, 0
  store i1 %r473, ptr %r470
  br label %sc_end_69
sc_end_69:
  %r474 = load i1, ptr %r470
  store i64 0, ptr %r475
  br i1 %r474, label %if_t_70, label %if_e_71
if_t_70:
  %r476 = load ptr, ptr %r469
  call void @bs_inc_rc(ptr @.str_65)
  %r477 = ptrtoint ptr @.str_65 to i64
  %r478 = call ptr @bs_list_push(ptr %r476, i64 %r477)
  store ptr %r478, ptr %r469
  store i64 0, ptr %r475
  br label %if_x_72
if_e_71:
  br label %if_x_72
if_x_72:
  %r479 = load i64, ptr %r475
  %r480 = load i1, ptr %r5
  store i64 0, ptr %r481
  br i1 %r480, label %if_t_73, label %if_e_74
if_t_73:
  %r482 = load ptr, ptr %r469
  call void @bs_inc_rc(ptr @.str_66)
  %r483 = ptrtoint ptr @.str_66 to i64
  %r484 = call ptr @bs_list_push(ptr %r482, i64 %r483)
  store ptr %r484, ptr %r469
  store i64 0, ptr %r481
  br label %if_x_75
if_e_74:
  br label %if_x_75
if_x_75:
  %r485 = load i64, ptr %r481
  %r486 = load ptr, ptr %r332
  %r487 = getelementptr inbounds i8, ptr %r486, i64 12
  %r488 = load i32, ptr %r487
  %r489 = zext i32 %r488 to i64
  %r490 = getelementptr inbounds i8, ptr %r486, i64 24
  %r491 = load ptr, ptr %r490
  store i64 0, ptr %r492
  br label %f_c_76
f_c_76:
  %r494 = load i64, ptr %r492
  %r495 = icmp slt i64 %r494, %r489
  br i1 %r495, label %f_b_77, label %f_e_79
f_b_77:
  %r496 = getelementptr inbounds i64, ptr %r491, i64 %r494
  %r497 = load i64, ptr %r496
  %r498 = inttoptr i64 %r497 to ptr
  store ptr %r498, ptr %r493
  %r499 = load ptr, ptr %r469
  %r500 = load ptr, ptr %r493
  call void @bs_inc_rc(ptr %r500)
  %r501 = ptrtoint ptr %r500 to i64
  %r502 = call ptr @bs_list_push(ptr %r499, i64 %r501)
  store ptr %r502, ptr %r469
  br label %f_s_78
f_s_78:
  %r503 = add i64 %r494, 1
  store i64 %r503, ptr %r492
  br label %f_c_76
f_e_79:
  %r504 = load ptr, ptr %r469
  call void @bs_inc_rc(ptr @.str_38)
  %r505 = ptrtoint ptr @.str_38 to i64
  %r506 = call ptr @bs_list_push(ptr %r504, i64 %r505)
  store ptr %r506, ptr %r469
  %r507 = load ptr, ptr %r469
  %r508 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r508)
  %r509 = ptrtoint ptr %r508 to i64
  %r510 = call ptr @bs_list_push(ptr %r507, i64 %r509)
  store ptr %r510, ptr %r469
  %r511 = load i1, ptr %r467
  store i64 0, ptr %r512
  br i1 %r511, label %if_t_80, label %if_e_81
if_t_80:
  %r513 = load ptr, ptr %r34
  %r514 = getelementptr inbounds i8, ptr %r513, i64 80
  %r515 = load ptr, ptr %r514
  %r516 = getelementptr inbounds i8, ptr %r515, i64 12
  %r517 = load i32, ptr %r516
  %r518 = zext i32 %r517 to i64
  %r519 = icmp sgt i64 %r518, 0
  store i64 0, ptr %r520
  br i1 %r519, label %if_t_83, label %if_e_84
if_t_83:
  %r521 = load ptr, ptr %r469
  call void @bs_inc_rc(ptr @.str_67)
  %r522 = ptrtoint ptr @.str_67 to i64
  %r523 = call ptr @bs_list_push(ptr %r521, i64 %r522)
  store ptr %r523, ptr %r469
  store i64 0, ptr %r520
  br label %if_x_85
if_e_84:
  br label %if_x_85
if_x_85:
  %r524 = load i64, ptr %r520
  %r525 = load ptr, ptr %r34
  %r526 = getelementptr inbounds i8, ptr %r525, i64 48
  %r527 = load i1, ptr %r526
  store i64 0, ptr %r528
  br i1 %r527, label %if_t_86, label %if_e_87
if_t_86:
  %r529 = load ptr, ptr %r469
  call void @bs_inc_rc(ptr @.str_68)
  %r530 = ptrtoint ptr @.str_68 to i64
  %r531 = call ptr @bs_list_push(ptr %r529, i64 %r530)
  store ptr %r531, ptr %r469
  store i64 0, ptr %r528
  br label %if_x_88
if_e_87:
  br label %if_x_88
if_x_88:
  %r532 = load i64, ptr %r528
  store i64 %r532, ptr %r512
  br label %if_x_82
if_e_81:
  %r533 = load ptr, ptr %r469
  call void @bs_inc_rc(ptr @.str_69)
  %r534 = ptrtoint ptr @.str_69 to i64
  %r535 = call ptr @bs_list_push(ptr %r533, i64 %r534)
  store ptr %r535, ptr %r469
  %r536 = load ptr, ptr %r469
  call void @bs_inc_rc(ptr @.str_70)
  %r537 = ptrtoint ptr @.str_70 to i64
  %r538 = call ptr @bs_list_push(ptr %r536, i64 %r537)
  store ptr %r538, ptr %r469
  store i64 0, ptr %r512
  br label %if_x_82
if_x_82:
  %r539 = load i64, ptr %r512
  %r540 = load ptr, ptr %r116
  %r541 = load ptr, ptr %r469
  %r542 = call ptr @bs_proc_exec(ptr %r540, ptr %r541)
  store i64 0, ptr %r543
  %r544 = getelementptr inbounds i8, ptr %r542, i64 16
  %r545 = load i64, ptr %r544
  %r546 = icmp eq i64 %r545, 1
  br i1 %r546, label %m_arm_90, label %m_next_91
m_arm_90:
  %r547 = getelementptr inbounds i8, ptr %r542, i64 24
  %r548 = load i64, ptr %r547
  %r550 = inttoptr i64 %r548 to ptr
  store ptr %r550, ptr %r549
  store i64 0, ptr %r551
  br i1 true, label %if_t_92, label %if_e_93
if_t_92:
  %r552 = load i1, ptr %r5
  store i64 0, ptr %r553
  br i1 %r552, label %if_t_95, label %if_e_96
if_t_95:
  %r554 = call ptr @bs_list_alloc(i64 4)
  %r555 = getelementptr inbounds i8, ptr %r554, i64 24
  %r556 = load ptr, ptr %r555
  call void @bs_inc_rc(ptr @.str_71)
  %r557 = ptrtoint ptr @.str_71 to i64
  %r558 = getelementptr inbounds i64, ptr %r556, i64 0
  store i64 %r557, ptr %r558
  call void @bs_inc_rc(ptr @.str_72)
  %r559 = ptrtoint ptr @.str_72 to i64
  %r560 = getelementptr inbounds i64, ptr %r556, i64 1
  store i64 %r559, ptr %r560
  call void @bs_inc_rc(ptr @.str_73)
  %r561 = ptrtoint ptr @.str_73 to i64
  %r562 = getelementptr inbounds i64, ptr %r556, i64 2
  store i64 %r561, ptr %r562
  call void @bs_inc_rc(ptr @.str_4)
  %r563 = ptrtoint ptr @.str_4 to i64
  %r564 = getelementptr inbounds i64, ptr %r556, i64 3
  store i64 %r563, ptr %r564
  store ptr %r554, ptr %r565
  %r566 = load ptr, ptr %r37
  %r567 = getelementptr inbounds i8, ptr %r566, i64 12
  %r568 = load i32, ptr %r567
  %r569 = zext i32 %r568 to i64
  %r570 = getelementptr inbounds i8, ptr %r566, i64 24
  %r571 = load ptr, ptr %r570
  store i64 0, ptr %r572
  br label %f_c_98
f_c_98:
  %r574 = load i64, ptr %r572
  %r575 = icmp slt i64 %r574, %r569
  br i1 %r575, label %f_b_99, label %f_e_101
f_b_99:
  %r576 = getelementptr inbounds i64, ptr %r571, i64 %r574
  %r577 = load i64, ptr %r576
  %r578 = inttoptr i64 %r577 to ptr
  store ptr %r578, ptr %r573
  %r579 = load ptr, ptr %r573
  %r580 = getelementptr inbounds i8, ptr %r579, i64 16
  %r581 = load ptr, ptr %r580
  %r582 = call ptr @bs_fn_core_llvm_policy_bs_safe_mod_name(ptr %r581)
  store ptr %r582, ptr %r583
  %r584 = load ptr, ptr %r573
  %r585 = getelementptr inbounds i8, ptr %r584, i64 64
  %r586 = load ptr, ptr %r585
  %r587 = getelementptr inbounds i8, ptr %r586, i64 12
  %r588 = load i32, ptr %r587
  %r589 = zext i32 %r588 to i64
  %r590 = getelementptr inbounds i8, ptr %r586, i64 24
  %r591 = load ptr, ptr %r590
  store i64 0, ptr %r592
  br label %f_c_102
f_c_102:
  %r594 = load i64, ptr %r592
  %r595 = icmp slt i64 %r594, %r589
  br i1 %r595, label %f_b_103, label %f_e_105
f_b_103:
  %r596 = getelementptr inbounds i64, ptr %r591, i64 %r594
  %r597 = load i64, ptr %r596
  %r598 = inttoptr i64 %r597 to ptr
  store ptr %r598, ptr %r593
  %r600 = load ptr, ptr %r593
  %r601 = getelementptr inbounds i8, ptr %r600, i64 16
  %r602 = load i1, ptr %r601
  store i1 %r602, ptr %r599
  br i1 %r602, label %sc_rhs_106, label %sc_end_107
sc_rhs_106:
  %r603 = load ptr, ptr %r593
  %r604 = getelementptr inbounds i8, ptr %r603, i64 24
  %r605 = load ptr, ptr %r604
  %r606 = call i8 @bs_str_eq(ptr %r605, ptr @.str_74)
  %r607 = icmp eq i8 %r606, 0
  store i1 %r607, ptr %r599
  br label %sc_end_107
sc_end_107:
  %r608 = load i1, ptr %r599
  store i64 0, ptr %r609
  br i1 %r608, label %if_t_108, label %if_e_109
if_t_108:
  %r610 = load ptr, ptr %r593
  %r611 = getelementptr inbounds i8, ptr %r610, i64 40
  %r612 = load ptr, ptr %r611
  %r613 = call i8 @bs_str_eq(ptr %r612, ptr @.str_75)
  %r614 = icmp ne i8 %r613, 0
  store i64 0, ptr %r615
  br i1 %r614, label %if_t_111, label %if_e_112
if_t_111:
  %r616 = ptrtoint ptr @.str_76 to i64
  store i64 %r616, ptr %r615
  br label %if_x_113
if_e_112:
  %r617 = load ptr, ptr %r593
  %r618 = getelementptr inbounds i8, ptr %r617, i64 40
  %r619 = load ptr, ptr %r618
  %r620 = call i8 @bs_str_eq(ptr %r619, ptr @.str_77)
  %r621 = icmp ne i8 %r620, 0
  store i64 0, ptr %r622
  br i1 %r621, label %if_t_114, label %if_e_115
if_t_114:
  %r623 = ptrtoint ptr @.str_78 to i64
  store i64 %r623, ptr %r622
  br label %if_x_116
if_e_115:
  %r624 = load ptr, ptr %r593
  %r625 = getelementptr inbounds i8, ptr %r624, i64 40
  %r626 = load ptr, ptr %r625
  %r627 = call i8 @bs_str_eq(ptr %r626, ptr @.str_79)
  %r628 = icmp ne i8 %r627, 0
  store i64 0, ptr %r629
  br i1 %r628, label %if_t_117, label %if_e_118
if_t_117:
  %r630 = ptrtoint ptr @.str_79 to i64
  store i64 %r630, ptr %r629
  br label %if_x_119
if_e_118:
  %r631 = ptrtoint ptr @.str_80 to i64
  store i64 %r631, ptr %r629
  br label %if_x_119
if_x_119:
  %r632 = load i64, ptr %r629
  %r633 = inttoptr i64 %r632 to ptr
  %r634 = ptrtoint ptr %r633 to i64
  store i64 %r634, ptr %r622
  br label %if_x_116
if_x_116:
  %r635 = load i64, ptr %r622
  %r636 = inttoptr i64 %r635 to ptr
  %r637 = ptrtoint ptr %r636 to i64
  store i64 %r637, ptr %r615
  br label %if_x_113
if_x_113:
  %r638 = load i64, ptr %r615
  %r639 = inttoptr i64 %r638 to ptr
  store ptr %r639, ptr %r640
  call void @bs_inc_rc(ptr %r639)
  %r641 = call ptr @bs_list_alloc(i64 0)
  store ptr %r641, ptr %r642
  %r643 = load ptr, ptr %r593
  %r644 = getelementptr inbounds i8, ptr %r643, i64 32
  %r645 = load ptr, ptr %r644
  %r646 = getelementptr inbounds i8, ptr %r645, i64 12
  %r647 = load i32, ptr %r646
  %r648 = zext i32 %r647 to i64
  %r649 = getelementptr inbounds i8, ptr %r645, i64 24
  %r650 = load ptr, ptr %r649
  store i64 0, ptr %r651
  br label %f_c_120
f_c_120:
  %r653 = load i64, ptr %r651
  %r654 = icmp slt i64 %r653, %r648
  br i1 %r654, label %f_b_121, label %f_e_123
f_b_121:
  %r655 = getelementptr inbounds i64, ptr %r650, i64 %r653
  %r656 = load i64, ptr %r655
  %r657 = inttoptr i64 %r656 to ptr
  store ptr %r657, ptr %r652
  %r658 = load ptr, ptr %r652
  %r659 = getelementptr inbounds i8, ptr %r658, i64 24
  %r660 = load ptr, ptr %r659
  %r661 = call i8 @bs_str_eq(ptr %r660, ptr @.str_75)
  %r662 = icmp ne i8 %r661, 0
  store i64 0, ptr %r663
  br i1 %r662, label %if_t_124, label %if_e_125
if_t_124:
  %r664 = ptrtoint ptr @.str_76 to i64
  store i64 %r664, ptr %r663
  br label %if_x_126
if_e_125:
  %r665 = load ptr, ptr %r652
  %r666 = getelementptr inbounds i8, ptr %r665, i64 24
  %r667 = load ptr, ptr %r666
  %r668 = call i8 @bs_str_eq(ptr %r667, ptr @.str_77)
  %r669 = icmp ne i8 %r668, 0
  store i64 0, ptr %r670
  br i1 %r669, label %if_t_127, label %if_e_128
if_t_127:
  %r671 = ptrtoint ptr @.str_78 to i64
  store i64 %r671, ptr %r670
  br label %if_x_129
if_e_128:
  %r672 = load ptr, ptr %r652
  %r673 = getelementptr inbounds i8, ptr %r672, i64 24
  %r674 = load ptr, ptr %r673
  %r675 = call i8 @bs_str_eq(ptr %r674, ptr @.str_79)
  %r676 = icmp ne i8 %r675, 0
  store i64 0, ptr %r677
  br i1 %r676, label %if_t_130, label %if_e_131
if_t_130:
  %r678 = ptrtoint ptr @.str_79 to i64
  store i64 %r678, ptr %r677
  br label %if_x_132
if_e_131:
  %r679 = ptrtoint ptr @.str_80 to i64
  store i64 %r679, ptr %r677
  br label %if_x_132
if_x_132:
  %r680 = load i64, ptr %r677
  %r681 = inttoptr i64 %r680 to ptr
  %r682 = ptrtoint ptr %r681 to i64
  store i64 %r682, ptr %r670
  br label %if_x_129
if_x_129:
  %r683 = load i64, ptr %r670
  %r684 = inttoptr i64 %r683 to ptr
  %r685 = ptrtoint ptr %r684 to i64
  store i64 %r685, ptr %r663
  br label %if_x_126
if_x_126:
  %r686 = load i64, ptr %r663
  %r687 = inttoptr i64 %r686 to ptr
  store ptr %r687, ptr %r688
  call void @bs_inc_rc(ptr %r687)
  %r689 = load ptr, ptr %r642
  %r690 = load ptr, ptr %r688
  %r691 = call ptr @bs_str_concat(ptr %r690, ptr @.str_81)
  %r692 = load ptr, ptr %r652
  %r693 = getelementptr inbounds i8, ptr %r692, i64 16
  %r694 = load ptr, ptr %r693
  %r695 = call ptr @bs_str_concat(ptr %r691, ptr %r694)
  call void @bs_inc_rc(ptr %r695)
  %r696 = ptrtoint ptr %r695 to i64
  %r697 = call ptr @bs_list_push(ptr %r689, i64 %r696)
  store ptr %r697, ptr %r642
  %r698 = load ptr, ptr %r688
  call void @bs_dec_rc(ptr %r698)
  br label %f_s_122
f_s_122:
  %r699 = add i64 %r653, 1
  store i64 %r699, ptr %r651
  br label %f_c_120
f_e_123:
  %r700 = load ptr, ptr %r642
  %r701 = call ptr @bs_list_join(ptr %r700, ptr @.str_82)
  store ptr %r701, ptr %r702
  %r703 = load ptr, ptr %r565
  %r704 = load ptr, ptr %r640
  %r705 = call ptr @bs_str_concat(ptr %r704, ptr @.str_83)
  %r706 = load ptr, ptr %r583
  %r707 = call ptr @bs_str_concat(ptr %r705, ptr %r706)
  %r708 = call ptr @bs_str_concat(ptr %r707, ptr @.str_62)
  %r709 = load ptr, ptr %r593
  %r710 = getelementptr inbounds i8, ptr %r709, i64 24
  %r711 = load ptr, ptr %r710
  %r712 = call ptr @bs_str_concat(ptr %r708, ptr %r711)
  %r713 = call ptr @bs_str_concat(ptr %r712, ptr @.str_84)
  %r714 = load ptr, ptr %r702
  %r715 = call ptr @bs_str_concat(ptr %r713, ptr %r714)
  %r716 = call ptr @bs_str_concat(ptr %r715, ptr @.str_85)
  call void @bs_inc_rc(ptr %r716)
  %r717 = ptrtoint ptr %r716 to i64
  %r718 = call ptr @bs_list_push(ptr %r703, i64 %r717)
  store ptr %r718, ptr %r565
  %r719 = load ptr, ptr %r702
  call void @bs_dec_rc(ptr %r719)
  %r720 = load ptr, ptr %r642
  call void @bs_dec_rc(ptr %r720)
  %r721 = load ptr, ptr %r640
  call void @bs_dec_rc(ptr %r721)
  store i64 0, ptr %r609
  br label %if_x_110
if_e_109:
  br label %if_x_110
if_x_110:
  %r722 = load i64, ptr %r609
  br label %f_s_104
f_s_104:
  %r723 = add i64 %r594, 1
  store i64 %r723, ptr %r592
  br label %f_c_102
f_e_105:
  %r724 = load ptr, ptr %r583
  call void @bs_dec_rc(ptr %r724)
  br label %f_s_100
f_s_100:
  %r725 = add i64 %r574, 1
  store i64 %r725, ptr %r572
  br label %f_c_98
f_e_101:
  %r726 = load ptr, ptr %r2
  %r727 = call ptr @bs_str_replace(ptr %r726, ptr @.str_86, ptr @.str_87)
  %r728 = call ptr @bs_str_replace(ptr %r727, ptr @.str_88, ptr @.str_87)
  %r729 = call ptr @bs_str_replace(ptr %r728, ptr @.str_89, ptr @.str_87)
  store ptr %r729, ptr %r730
  %r731 = load ptr, ptr %r730
  %r732 = load ptr, ptr %r565
  %r733 = call ptr @bs_list_join(ptr %r732, ptr @.str_90)
  %r734 = call ptr @bs_str_concat(ptr %r733, ptr @.str_90)
  %r735 = call ptr @bs_fs_write(ptr %r731, ptr %r734)
  store ptr %r735, ptr %r736
  %r737 = load ptr, ptr %r736
  call void @bs_dec_rc(ptr %r737)
  %r738 = load ptr, ptr %r730
  call void @bs_dec_rc(ptr %r738)
  %r739 = load ptr, ptr %r565
  call void @bs_dec_rc(ptr %r739)
  store i64 0, ptr %r553
  br label %if_x_97
if_e_96:
  br label %if_x_97
if_x_97:
  %r740 = load i64, ptr %r553
  %r741 = load ptr, ptr %r7
  %r742 = call i8 @bs_str_eq(ptr %r741, ptr @.str_4)
  %r743 = icmp ne i8 %r742, 0
  store i64 0, ptr %r744
  br i1 %r743, label %if_t_133, label %if_e_134
if_t_133:
  %r745 = load i1, ptr %r6
  store i64 0, ptr %r746
  br i1 %r745, label %if_t_136, label %if_e_137
if_t_136:
  %r747 = load ptr, ptr %r2
  %r748 = call ptr @bs_str_concat(ptr @.str_91, ptr %r747)
  %r749 = call ptr @bs_str_concat(ptr %r748, ptr @.str_92)
  %r750 = load i64, ptr %r333
  %r751 = call ptr @bs_int_to_str(i64 %r750)
  %r752 = call ptr @bs_str_concat(ptr %r749, ptr %r751)
  %r753 = call ptr @bs_str_concat(ptr %r752, ptr @.str_93)
  %r754 = load i64, ptr %r334
  %r755 = call ptr @bs_int_to_str(i64 %r754)
  %r756 = call ptr @bs_str_concat(ptr %r753, ptr %r755)
  %r757 = call ptr @bs_str_concat(ptr %r756, ptr @.str_94)
  call void @bs_cli_print(ptr %r757)
  store i64 0, ptr %r746
  br label %if_x_138
if_e_137:
  %r758 = load ptr, ptr %r2
  %r759 = call ptr @bs_str_concat(ptr @.str_95, ptr %r758)
  %r760 = call ptr @bs_str_concat(ptr %r759, ptr @.str_96)
  %r761 = load i64, ptr %r333
  %r762 = call ptr @bs_int_to_str(i64 %r761)
  %r763 = call ptr @bs_str_concat(ptr %r760, ptr %r762)
  %r764 = call ptr @bs_str_concat(ptr %r763, ptr @.str_97)
  %r765 = load i64, ptr %r334
  %r766 = call ptr @bs_int_to_str(i64 %r765)
  %r767 = call ptr @bs_str_concat(ptr %r764, ptr %r766)
  %r768 = call ptr @bs_str_concat(ptr %r767, ptr @.str_98)
  %r769 = load ptr, ptr %r123
  %r770 = call ptr @bs_str_concat(ptr %r768, ptr %r769)
  %r771 = call ptr @bs_str_concat(ptr %r770, ptr @.str_47)
  call void @bs_cli_print(ptr %r771)
  store i64 0, ptr %r746
  br label %if_x_138
if_x_138:
  %r772 = load i64, ptr %r746
  store i64 %r772, ptr %r744
  br label %if_x_135
if_e_134:
  br label %if_x_135
if_x_135:
  %r773 = load i64, ptr %r744
  %r774 = load ptr, ptr %r469
  call void @bs_dec_rc(ptr %r774)
  %r775 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r775)
  %r776 = load ptr, ptr %r272
  call void @bs_dec_rc(ptr %r776)
  %r777 = load ptr, ptr %r265
  call void @bs_dec_rc(ptr %r777)
  %r778 = load ptr, ptr %r258
  call void @bs_dec_rc(ptr %r778)
  %r779 = load ptr, ptr %r190
  call void @bs_dec_rc(ptr %r779)
  %r780 = load ptr, ptr %r177
  call void @bs_dec_rc(ptr %r780)
  %r781 = load ptr, ptr %r168
  call void @bs_dec_rc(ptr %r781)
  %r782 = load ptr, ptr %r137
  call void @bs_dec_rc(ptr %r782)
  %r783 = load ptr, ptr %r126
  call void @bs_dec_rc(ptr %r783)
  %r784 = load ptr, ptr %r123
  call void @bs_dec_rc(ptr %r784)
  %r785 = load ptr, ptr %r116
  call void @bs_dec_rc(ptr %r785)
  %r786 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r786)
  %r787 = load ptr, ptr %r111
  call void @bs_dec_rc(ptr %r787)
  %r788 = load ptr, ptr %r108
  call void @bs_dec_rc(ptr %r788)
  %r789 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r789)
  %r790 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r790)
  %r791 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r791)
  %r792 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r792)
  %r793 = load ptr, ptr %r56
  call void @bs_dec_rc(ptr %r793)
  %r794 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r794)
  %r795 = load ptr, ptr %r34
  call void @bs_dec_rc(ptr %r795)
  %r796 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r796)
  %r797 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r797)
  ret i64 0
if_e_93:
  br label %if_x_94
if_x_94:
  %r798 = load i64, ptr %r551
  store i64 %r798, ptr %r543
  br label %m_end_89
m_next_91:
  %r799 = getelementptr inbounds i8, ptr %r542, i64 16
  %r800 = load i64, ptr %r799
  %r801 = icmp eq i64 %r800, 0
  br i1 %r801, label %m_arm_139, label %m_next_140
m_arm_139:
  %r802 = getelementptr inbounds i8, ptr %r542, i64 24
  %r803 = load i64, ptr %r802
  %r805 = inttoptr i64 %r803 to ptr
  store ptr %r805, ptr %r804
  store i64 0, ptr %r806
  br i1 true, label %if_t_141, label %if_e_142
if_t_141:
  %r807 = load ptr, ptr %r804
  %r808 = call ptr @bs_str_concat(ptr @.str_99, ptr %r807)
  call void @bs_cli_print(ptr %r808)
  %r809 = load ptr, ptr %r469
  call void @bs_dec_rc(ptr %r809)
  %r810 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r810)
  %r811 = load ptr, ptr %r272
  call void @bs_dec_rc(ptr %r811)
  %r812 = load ptr, ptr %r265
  call void @bs_dec_rc(ptr %r812)
  %r813 = load ptr, ptr %r258
  call void @bs_dec_rc(ptr %r813)
  %r814 = load ptr, ptr %r190
  call void @bs_dec_rc(ptr %r814)
  %r815 = load ptr, ptr %r177
  call void @bs_dec_rc(ptr %r815)
  %r816 = load ptr, ptr %r168
  call void @bs_dec_rc(ptr %r816)
  %r817 = load ptr, ptr %r137
  call void @bs_dec_rc(ptr %r817)
  %r818 = load ptr, ptr %r126
  call void @bs_dec_rc(ptr %r818)
  %r819 = load ptr, ptr %r123
  call void @bs_dec_rc(ptr %r819)
  %r820 = load ptr, ptr %r116
  call void @bs_dec_rc(ptr %r820)
  %r821 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r821)
  %r822 = load ptr, ptr %r111
  call void @bs_dec_rc(ptr %r822)
  %r823 = load ptr, ptr %r108
  call void @bs_dec_rc(ptr %r823)
  %r824 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r824)
  %r825 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r825)
  %r826 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r826)
  %r827 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r827)
  %r828 = load ptr, ptr %r56
  call void @bs_dec_rc(ptr %r828)
  %r829 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r829)
  %r830 = load ptr, ptr %r34
  call void @bs_dec_rc(ptr %r830)
  %r831 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r831)
  %r832 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r832)
  ret i64 1
if_e_142:
  br label %if_x_143
if_x_143:
  %r833 = load i64, ptr %r806
  store i64 %r833, ptr %r543
  br label %m_end_89
m_next_140:
  br label %m_end_89
m_end_89:
  %r834 = load i64, ptr %r543
  %r835 = load ptr, ptr %r469
  call void @bs_dec_rc(ptr %r835)
  %r836 = load ptr, ptr %r332
  call void @bs_dec_rc(ptr %r836)
  %r837 = load ptr, ptr %r272
  call void @bs_dec_rc(ptr %r837)
  %r838 = load ptr, ptr %r265
  call void @bs_dec_rc(ptr %r838)
  %r839 = load ptr, ptr %r258
  call void @bs_dec_rc(ptr %r839)
  %r840 = load ptr, ptr %r190
  call void @bs_dec_rc(ptr %r840)
  %r841 = load ptr, ptr %r177
  call void @bs_dec_rc(ptr %r841)
  %r842 = load ptr, ptr %r168
  call void @bs_dec_rc(ptr %r842)
  %r843 = load ptr, ptr %r137
  call void @bs_dec_rc(ptr %r843)
  %r844 = load ptr, ptr %r126
  call void @bs_dec_rc(ptr %r844)
  %r845 = load ptr, ptr %r123
  call void @bs_dec_rc(ptr %r845)
  %r846 = load ptr, ptr %r116
  call void @bs_dec_rc(ptr %r846)
  %r847 = load ptr, ptr %r114
  call void @bs_dec_rc(ptr %r847)
  %r848 = load ptr, ptr %r111
  call void @bs_dec_rc(ptr %r848)
  %r849 = load ptr, ptr %r108
  call void @bs_dec_rc(ptr %r849)
  %r850 = load ptr, ptr %r105
  call void @bs_dec_rc(ptr %r850)
  %r851 = load ptr, ptr %r102
  call void @bs_dec_rc(ptr %r851)
  %r852 = load ptr, ptr %r99
  call void @bs_dec_rc(ptr %r852)
  %r853 = load ptr, ptr %r60
  call void @bs_dec_rc(ptr %r853)
  %r854 = load ptr, ptr %r56
  call void @bs_dec_rc(ptr %r854)
  %r855 = load ptr, ptr %r37
  call void @bs_dec_rc(ptr %r855)
  %r856 = load ptr, ptr %r34
  call void @bs_dec_rc(ptr %r856)
  %r857 = load ptr, ptr %r22
  call void @bs_dec_rc(ptr %r857)
  %r858 = load ptr, ptr %r11
  call void @bs_dec_rc(ptr %r858)
  ret i64 %r834
}

define i64 @bs_fn_boundaries_main_bs_run_native_tests(ptr %arg_root, ptr %arg_filter_sym, i1 %arg_as_json) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r6 = alloca ptr
  %r8 = alloca ptr
  %r10 = alloca ptr
  %r17 = alloca i64
  %r18 = alloca ptr
  %r31 = alloca ptr
  %r36 = alloca ptr
  %r40 = alloca ptr
  %r46 = alloca i64
  %r50 = alloca ptr
  %r52 = alloca ptr
  %r61 = alloca i64
  %r62 = alloca ptr
  %r71 = alloca i64
  %r86 = alloca i64
  %r87 = alloca ptr
  %r101 = alloca i64
  %r130 = alloca i64
  %r137 = alloca i64
  %r138 = alloca ptr
  %r155 = alloca i64
  %r157 = alloca i64
  %r167 = alloca ptr
  %r170 = alloca ptr
  %r175 = alloca i64
  %r178 = alloca i64
  %r189 = alloca i64
  %r195 = alloca ptr
  %r197 = alloca i64
  %r200 = alloca ptr
  %r204 = alloca i64
  %r219 = alloca ptr
  %r221 = alloca i64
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
  %r11 = load ptr, ptr %r6
  %r12 = getelementptr inbounds i8, ptr %r11, i64 12
  %r13 = load i32, ptr %r12
  %r14 = zext i32 %r13 to i64
  %r15 = getelementptr inbounds i8, ptr %r11, i64 24
  %r16 = load ptr, ptr %r15
  store i64 0, ptr %r17
  br label %f_c_1
f_c_1:
  %r19 = load i64, ptr %r17
  %r20 = icmp slt i64 %r19, %r14
  br i1 %r20, label %f_b_2, label %f_e_4
f_b_2:
  %r21 = getelementptr inbounds i64, ptr %r16, i64 %r19
  %r22 = load i64, ptr %r21
  %r23 = inttoptr i64 %r22 to ptr
  store ptr %r23, ptr %r18
  %r24 = load ptr, ptr %r1
  %r25 = load ptr, ptr %r18
  %r26 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r24, ptr %r25)
  %r27 = call ptr @bs_fs_read(ptr %r26)
  %r28 = getelementptr inbounds i8, ptr %r27, i64 16
  %r29 = load i64, ptr %r28
  %r30 = icmp eq i64 %r29, 0
  br i1 %r30, label %coal_fb_5, label %coal_ok_6
coal_fb_5:
  store ptr @.str_4, ptr %r31
  br label %coal_end_7
coal_ok_6:
  %r32 = getelementptr inbounds i8, ptr %r27, i64 24
  %r33 = load i64, ptr %r32
  %r34 = inttoptr i64 %r33 to ptr
  store ptr %r34, ptr %r31
  br label %coal_end_7
coal_end_7:
  %r35 = load ptr, ptr %r31
  store ptr %r35, ptr %r36
  call void @bs_inc_rc(ptr %r35)
  %r37 = load ptr, ptr %r18
  %r38 = load ptr, ptr %r36
  %r39 = call ptr @bs_fn_core_test_gen_bs_extract_examples(ptr %r37, ptr %r38)
  store ptr %r39, ptr %r40
  %r41 = load ptr, ptr %r40
  %r42 = getelementptr inbounds i8, ptr %r41, i64 12
  %r43 = load i32, ptr %r42
  %r44 = zext i32 %r43 to i64
  %r45 = icmp sgt i64 %r44, 0
  store i64 0, ptr %r46
  br i1 %r45, label %if_t_8, label %if_e_9
if_t_8:
  %r47 = load ptr, ptr %r18
  %r48 = load ptr, ptr %r36
  %r49 = call ptr @bs_fn_core_full_parser_bs_parse_module_ast(ptr %r47, ptr %r48)
  store ptr %r49, ptr %r50
  %r51 = call ptr @bs_map_new()
  store ptr %r51, ptr %r52
  %r53 = load ptr, ptr %r50
  %r54 = getelementptr inbounds i8, ptr %r53, i64 64
  %r55 = load ptr, ptr %r54
  %r56 = getelementptr inbounds i8, ptr %r55, i64 12
  %r57 = load i32, ptr %r56
  %r58 = zext i32 %r57 to i64
  %r59 = getelementptr inbounds i8, ptr %r55, i64 24
  %r60 = load ptr, ptr %r59
  store i64 0, ptr %r61
  br label %f_c_11
f_c_11:
  %r63 = load i64, ptr %r61
  %r64 = icmp slt i64 %r63, %r58
  br i1 %r64, label %f_b_12, label %f_e_14
f_b_12:
  %r65 = getelementptr inbounds i64, ptr %r60, i64 %r63
  %r66 = load i64, ptr %r65
  %r67 = inttoptr i64 %r66 to ptr
  store ptr %r67, ptr %r62
  %r68 = load ptr, ptr %r62
  %r69 = getelementptr inbounds i8, ptr %r68, i64 16
  %r70 = load i1, ptr %r69
  store i64 0, ptr %r71
  br i1 %r70, label %if_t_15, label %if_e_16
if_t_15:
  %r72 = load ptr, ptr %r52
  %r73 = load ptr, ptr %r62
  %r74 = getelementptr inbounds i8, ptr %r73, i64 24
  %r75 = load ptr, ptr %r74
  call void @bs_inc_rc(ptr @.str_100)
  %r76 = ptrtoint ptr @.str_100 to i64
  %r77 = call ptr @bs_map_set(ptr %r72, ptr %r75, i64 %r76)
  store ptr %r77, ptr %r52
  store i64 0, ptr %r71
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r78 = load i64, ptr %r71
  br label %f_s_13
f_s_13:
  %r79 = add i64 %r63, 1
  store i64 %r79, ptr %r61
  br label %f_c_11
f_e_14:
  %r80 = load ptr, ptr %r40
  %r81 = getelementptr inbounds i8, ptr %r80, i64 12
  %r82 = load i32, ptr %r81
  %r83 = zext i32 %r82 to i64
  %r84 = getelementptr inbounds i8, ptr %r80, i64 24
  %r85 = load ptr, ptr %r84
  store i64 0, ptr %r86
  br label %f_c_18
f_c_18:
  %r88 = load i64, ptr %r86
  %r89 = icmp slt i64 %r88, %r83
  br i1 %r89, label %f_b_19, label %f_e_21
f_b_19:
  %r90 = getelementptr inbounds i64, ptr %r85, i64 %r88
  %r91 = load i64, ptr %r90
  %r92 = inttoptr i64 %r91 to ptr
  store ptr %r92, ptr %r87
  %r93 = load ptr, ptr %r52
  %r94 = load ptr, ptr %r87
  %r95 = getelementptr inbounds i8, ptr %r94, i64 24
  %r96 = load ptr, ptr %r95
  %r97 = call i8 @bs_map_has(ptr %r93, ptr %r96)
  %r98 = icmp ne i8 %r97, 0
  %r100 = xor i1 %r98, true
  store i64 0, ptr %r101
  br i1 %r100, label %if_t_22, label %if_e_23
if_t_22:
  %r102 = load ptr, ptr %r10
  %r103 = load ptr, ptr %r18
  %r104 = call ptr @bs_str_concat(ptr @.str_101, ptr %r103)
  %r105 = call ptr @bs_str_concat(ptr %r104, ptr @.str_102)
  %r106 = load ptr, ptr %r87
  %r107 = getelementptr inbounds i8, ptr %r106, i64 24
  %r108 = load ptr, ptr %r107
  %r109 = call ptr @bs_str_concat(ptr %r105, ptr %r108)
  %r110 = call ptr @bs_str_concat(ptr %r109, ptr @.str_103)
  call void @bs_inc_rc(ptr %r110)
  %r111 = ptrtoint ptr %r110 to i64
  %r112 = call ptr @bs_list_push(ptr %r102, i64 %r111)
  store ptr %r112, ptr %r10
  store i64 0, ptr %r101
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r113 = load i64, ptr %r101
  %r114 = load ptr, ptr %r8
  %r115 = load ptr, ptr %r87
  call void @bs_inc_rc(ptr %r115)
  %r116 = ptrtoint ptr %r115 to i64
  %r117 = call ptr @bs_list_push(ptr %r114, i64 %r116)
  store ptr %r117, ptr %r8
  br label %f_s_20
f_s_20:
  %r118 = add i64 %r88, 1
  store i64 %r118, ptr %r86
  br label %f_c_18
f_e_21:
  %r119 = load ptr, ptr %r52
  call void @bs_dec_rc(ptr %r119)
  %r120 = load ptr, ptr %r50
  call void @bs_dec_rc(ptr %r120)
  store i64 0, ptr %r46
  br label %if_x_10
if_e_9:
  br label %if_x_10
if_x_10:
  %r121 = load i64, ptr %r46
  %r122 = load ptr, ptr %r40
  call void @bs_dec_rc(ptr %r122)
  %r123 = load ptr, ptr %r36
  call void @bs_dec_rc(ptr %r123)
  br label %f_s_3
f_s_3:
  %r124 = add i64 %r19, 1
  store i64 %r124, ptr %r17
  br label %f_c_1
f_e_4:
  %r125 = load ptr, ptr %r10
  %r126 = getelementptr inbounds i8, ptr %r125, i64 12
  %r127 = load i32, ptr %r126
  %r128 = zext i32 %r127 to i64
  %r129 = icmp sgt i64 %r128, 0
  store i64 0, ptr %r130
  br i1 %r129, label %if_t_25, label %if_e_26
if_t_25:
  %r131 = load ptr, ptr %r10
  %r132 = getelementptr inbounds i8, ptr %r131, i64 12
  %r133 = load i32, ptr %r132
  %r134 = zext i32 %r133 to i64
  %r135 = getelementptr inbounds i8, ptr %r131, i64 24
  %r136 = load ptr, ptr %r135
  store i64 0, ptr %r137
  br label %f_c_28
f_c_28:
  %r139 = load i64, ptr %r137
  %r140 = icmp slt i64 %r139, %r134
  br i1 %r140, label %f_b_29, label %f_e_31
f_b_29:
  %r141 = getelementptr inbounds i64, ptr %r136, i64 %r139
  %r142 = load i64, ptr %r141
  %r143 = inttoptr i64 %r142 to ptr
  store ptr %r143, ptr %r138
  %r144 = load ptr, ptr %r138
  call void @bs_cli_print(ptr %r144)
  br label %f_s_30
f_s_30:
  %r145 = add i64 %r139, 1
  store i64 %r145, ptr %r137
  br label %f_c_28
f_e_31:
  %r146 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r146)
  %r147 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r147)
  %r148 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r148)
  ret i64 1
if_e_26:
  br label %if_x_27
if_x_27:
  %r149 = load i64, ptr %r130
  %r150 = load ptr, ptr %r8
  %r151 = getelementptr inbounds i8, ptr %r150, i64 12
  %r152 = load i32, ptr %r151
  %r153 = zext i32 %r152 to i64
  %r154 = icmp eq i64 %r153, 0
  store i64 0, ptr %r155
  br i1 %r154, label %if_t_32, label %if_e_33
if_t_32:
  %r156 = load i1, ptr %r3
  store i64 0, ptr %r157
  br i1 %r156, label %if_t_35, label %if_e_36
if_t_35:
  call void @bs_cli_print(ptr @.str_104)
  store i64 0, ptr %r157
  br label %if_x_37
if_e_36:
  call void @bs_cli_print(ptr @.str_105)
  store i64 0, ptr %r157
  br label %if_x_37
if_x_37:
  %r158 = load i64, ptr %r157
  %r159 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r159)
  %r160 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r160)
  %r161 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r161)
  ret i64 0
if_e_33:
  br label %if_x_34
if_x_34:
  %r162 = load i64, ptr %r155
  %r163 = load ptr, ptr %r8
  %r164 = load ptr, ptr %r2
  %r165 = load i1, ptr %r3
  %r166 = call ptr @bs_fn_core_test_gen_bs_generate_test_harness(ptr %r163, ptr %r164, i1 %r165)
  store ptr %r166, ptr %r167
  %r168 = load ptr, ptr %r1
  %r169 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r168, ptr @.str_106)
  store ptr %r169, ptr %r170
  %r171 = load ptr, ptr %r1
  %r172 = load ptr, ptr %r170
  %r173 = load ptr, ptr %r167
  %r174 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r171, ptr %r172, ptr @.str_107, i1 false, i1 false, i1 false, ptr @.str_108, ptr %r173)
  store i64 %r174, ptr %r175
  %r176 = load i64, ptr %r175
  %r177 = icmp ne i64 %r176, 0
  store i64 0, ptr %r178
  br i1 %r177, label %if_t_38, label %if_e_39
if_t_38:
  %r179 = load i64, ptr %r175
  %r180 = load ptr, ptr %r170
  call void @bs_dec_rc(ptr %r180)
  %r181 = load ptr, ptr %r167
  call void @bs_dec_rc(ptr %r181)
  %r182 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r182)
  %r183 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r183)
  %r184 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r184)
  ret i64 %r179
if_e_39:
  br label %if_x_40
if_x_40:
  %r185 = load i64, ptr %r178
  %r186 = load ptr, ptr %r170
  %r187 = call ptr @bs_list_alloc(i64 0)
  %r188 = call ptr @bs_proc_exec(ptr %r186, ptr %r187)
  store i64 0, ptr %r189
  %r190 = getelementptr inbounds i8, ptr %r188, i64 16
  %r191 = load i64, ptr %r190
  %r192 = icmp eq i64 %r191, 1
  br i1 %r192, label %m_arm_42, label %m_next_43
m_arm_42:
  %r193 = getelementptr inbounds i8, ptr %r188, i64 24
  %r194 = load i64, ptr %r193
  %r196 = inttoptr i64 %r194 to ptr
  store ptr %r196, ptr %r195
  store i64 0, ptr %r197
  br i1 true, label %if_t_44, label %if_e_45
if_t_44:
  %r198 = load ptr, ptr %r195
  %r199 = call ptr @bs_str_trim(ptr %r198)
  store ptr %r199, ptr %r200
  %r201 = load ptr, ptr %r200
  %r202 = call i8 @bs_str_eq(ptr %r201, ptr @.str_4)
  %r203 = icmp eq i8 %r202, 0
  store i64 0, ptr %r204
  br i1 %r203, label %if_t_47, label %if_e_48
if_t_47:
  %r205 = load ptr, ptr %r200
  call void @bs_cli_print(ptr %r205)
  store i64 0, ptr %r204
  br label %if_x_49
if_e_48:
  br label %if_x_49
if_x_49:
  %r206 = load i64, ptr %r204
  %r207 = load ptr, ptr %r200
  call void @bs_dec_rc(ptr %r207)
  %r208 = load ptr, ptr %r170
  call void @bs_dec_rc(ptr %r208)
  %r209 = load ptr, ptr %r167
  call void @bs_dec_rc(ptr %r209)
  %r210 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r210)
  %r211 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r211)
  %r212 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r212)
  ret i64 0
if_e_45:
  br label %if_x_46
if_x_46:
  %r213 = load i64, ptr %r197
  store i64 %r213, ptr %r189
  br label %m_end_41
m_next_43:
  %r214 = getelementptr inbounds i8, ptr %r188, i64 16
  %r215 = load i64, ptr %r214
  %r216 = icmp eq i64 %r215, 0
  br i1 %r216, label %m_arm_50, label %m_next_51
m_arm_50:
  %r217 = getelementptr inbounds i8, ptr %r188, i64 24
  %r218 = load i64, ptr %r217
  %r220 = inttoptr i64 %r218 to ptr
  store ptr %r220, ptr %r219
  store i64 0, ptr %r221
  br i1 true, label %if_t_52, label %if_e_53
if_t_52:
  %r222 = load ptr, ptr %r219
  call void @bs_cli_print(ptr %r222)
  %r223 = load ptr, ptr %r170
  call void @bs_dec_rc(ptr %r223)
  %r224 = load ptr, ptr %r167
  call void @bs_dec_rc(ptr %r224)
  %r225 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r225)
  %r226 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r226)
  %r227 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r227)
  ret i64 1
if_e_53:
  br label %if_x_54
if_x_54:
  %r228 = load i64, ptr %r221
  store i64 %r228, ptr %r189
  br label %m_end_41
m_next_51:
  br label %m_end_41
m_end_41:
  %r229 = load i64, ptr %r189
  %r230 = load ptr, ptr %r170
  call void @bs_dec_rc(ptr %r230)
  %r231 = load ptr, ptr %r167
  call void @bs_dec_rc(ptr %r231)
  %r232 = load ptr, ptr %r10
  call void @bs_dec_rc(ptr %r232)
  %r233 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r233)
  %r234 = load ptr, ptr %r6
  call void @bs_dec_rc(ptr %r234)
  ret i64 %r229
}

define i64 @bs_fn_boundaries_main_bs_cmd_init(ptr %arg_name) {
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
  %r6 = call ptr @bs_str_concat(ptr %r5, ptr @.str_34)
  %r7 = call ptr @bs_fs_mkdir(ptr %r6)
  store ptr %r7, ptr %r8
  %r9 = load ptr, ptr %r1
  %r10 = call ptr @bs_str_concat(ptr %r9, ptr @.str_109)
  %r11 = call ptr @bs_fs_mkdir(ptr %r10)
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r1
  %r14 = call ptr @bs_str_concat(ptr %r13, ptr @.str_110)
  %r15 = load ptr, ptr %r1
  %r16 = call ptr @bs_fn_core_editor_bs_scaffold_toml(ptr %r15)
  %r17 = call ptr @bs_fs_write(ptr %r14, ptr %r16)
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r1
  %r20 = call ptr @bs_str_concat(ptr %r19, ptr @.str_111)
  %r21 = call ptr @bs_fn_core_editor_bs_scaffold_core_bs()
  %r22 = call ptr @bs_fs_write(ptr %r20, ptr %r21)
  store ptr %r22, ptr %r23
  %r24 = load ptr, ptr %r1
  %r25 = call ptr @bs_str_concat(ptr %r24, ptr @.str_112)
  %r26 = call ptr @bs_fn_core_editor_bs_scaffold_main_bs()
  %r27 = call ptr @bs_fs_write(ptr %r25, ptr %r26)
  store ptr %r27, ptr %r28
  %r29 = load ptr, ptr %r1
  %r30 = call ptr @bs_str_concat(ptr @.str_113, ptr %r29)
  %r31 = call ptr @bs_str_concat(ptr %r30, ptr @.str_114)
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

define i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %arg_root, ptr %arg_raw, i1 %arg_strict, i1 %arg_do_run, i1 %arg_as_json) {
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
  %r210 = alloca i64
  %r214 = alloca ptr
  %r234 = alloca i64
  %r239 = alloca ptr
  %r245 = alloca i64
  %r253 = alloca ptr
  %r261 = alloca ptr
  %r265 = alloca ptr
  %r271 = alloca ptr
  %r276 = alloca ptr
  %r282 = alloca ptr
  %r305 = alloca ptr
  %r310 = alloca ptr
  %r313 = alloca ptr
  %r316 = alloca ptr
  %r320 = alloca ptr
  %r326 = alloca i64
  %r328 = alloca i64
  %r346 = alloca i64
  %r347 = alloca ptr
  %r367 = alloca i64
  %r370 = alloca i64
  %r380 = alloca i64
  %r388 = alloca ptr
  %r392 = alloca i64
  %r395 = alloca i64
  %r408 = alloca i64
  %r414 = alloca ptr
  %r416 = alloca i64
  %r418 = alloca i64
  %r421 = alloca ptr
  %r446 = alloca ptr
  %r448 = alloca i64
  %r463 = alloca i64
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
  %r29 = call i8 @bs_str_eq(ptr %r28, ptr @.str_115)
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
  %r45 = call ptr @bs_str_concat(ptr %r44, ptr @.str_90)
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
  %r63 = call i8 @bs_str_eq(ptr %r62, ptr @.str_116)
  %r64 = icmp ne i8 %r63, 0
  store i64 0, ptr %r65
  br i1 %r64, label %if_t_8, label %if_e_9
if_t_8:
  %r66 = load ptr, ptr %r20
  %r67 = getelementptr inbounds i8, ptr %r66, i64 24
  %r68 = load ptr, ptr %r67
  %r69 = call ptr @bs_str_split(ptr %r68, ptr @.str_102)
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
  %r137 = call i8 @bs_str_eq(ptr %r136, ptr @.str_117)
  %r138 = icmp ne i8 %r137, 0
  store i64 0, ptr %r139
  br i1 %r138, label %if_t_17, label %if_e_18
if_t_17:
  %r140 = load ptr, ptr %r20
  %r141 = getelementptr inbounds i8, ptr %r140, i64 24
  %r142 = load ptr, ptr %r141
  %r143 = call ptr @bs_str_split(ptr %r142, ptr @.str_102)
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
  %r209 = icmp eq i8 %r208, 0
  store i64 0, ptr %r210
  br i1 %r209, label %if_t_30, label %if_e_31
if_t_30:
  %r211 = load ptr, ptr %r189
  %r212 = load ptr, ptr %r205
  %r213 = call ptr @bs_fs_write(ptr %r211, ptr %r212)
  store ptr %r213, ptr %r214
  %r215 = load ptr, ptr %r214
  call void @bs_dec_rc(ptr %r215)
  store i64 0, ptr %r210
  br label %if_x_32
if_e_31:
  br label %if_x_32
if_x_32:
  %r216 = load i64, ptr %r210
  %r217 = load ptr, ptr %r205
  call void @bs_dec_rc(ptr %r217)
  %r218 = load ptr, ptr %r200
  call void @bs_dec_rc(ptr %r218)
  %r219 = load ptr, ptr %r189
  call void @bs_dec_rc(ptr %r219)
  br label %f_s_25
f_s_25:
  %r220 = add i64 %r181, 1
  store i64 %r220, ptr %r179
  br label %f_c_23
f_e_26:
  %r221 = load i64, ptr %r9
  %r222 = add i64 %r221, 1
  store i64 %r222, ptr %r9
  %r223 = load ptr, ptr %r1
  %r224 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r223)
  store ptr %r224, ptr %r12
  %r225 = load ptr, ptr %r172
  call void @bs_dec_rc(ptr %r225)
  %r226 = load ptr, ptr %r169
  call void @bs_dec_rc(ptr %r226)
  %r227 = load ptr, ptr %r165
  call void @bs_dec_rc(ptr %r227)
  %r228 = load ptr, ptr %r144
  call void @bs_dec_rc(ptr %r228)
  store i64 0, ptr %r139
  br label %if_x_19
if_e_18:
  %r229 = load ptr, ptr %r20
  %r230 = getelementptr inbounds i8, ptr %r229, i64 16
  %r231 = load ptr, ptr %r230
  %r232 = call i8 @bs_str_eq(ptr %r231, ptr @.str_118)
  %r233 = icmp ne i8 %r232, 0
  store i64 0, ptr %r234
  br i1 %r233, label %if_t_33, label %if_e_34
if_t_33:
  %r235 = load ptr, ptr %r20
  %r236 = getelementptr inbounds i8, ptr %r235, i64 24
  %r237 = load ptr, ptr %r236
  %r238 = call ptr @bs_str_split(ptr %r237, ptr @.str_102)
  store ptr %r238, ptr %r239
  %r240 = load ptr, ptr %r239
  %r241 = getelementptr inbounds i8, ptr %r240, i64 12
  %r242 = load i32, ptr %r241
  %r243 = zext i32 %r242 to i64
  %r244 = icmp sge i64 %r243, 2
  store i64 0, ptr %r245
  br i1 %r244, label %if_t_36, label %if_e_37
if_t_36:
  %r246 = load ptr, ptr %r239
  %r247 = getelementptr inbounds i8, ptr %r246, i64 24
  %r248 = load ptr, ptr %r247
  %r249 = getelementptr inbounds i64, ptr %r248, i64 0
  %r250 = load i64, ptr %r249
  %r251 = inttoptr i64 %r250 to ptr
  %r252 = call ptr @bs_str_trim(ptr %r251)
  store ptr %r252, ptr %r253
  %r254 = load ptr, ptr %r239
  %r255 = getelementptr inbounds i8, ptr %r254, i64 24
  %r256 = load ptr, ptr %r255
  %r257 = getelementptr inbounds i64, ptr %r256, i64 1
  %r258 = load i64, ptr %r257
  %r259 = inttoptr i64 %r258 to ptr
  %r260 = call ptr @bs_str_trim(ptr %r259)
  store ptr %r260, ptr %r261
  %r262 = load ptr, ptr %r1
  %r263 = load ptr, ptr %r253
  %r264 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r262, ptr %r263)
  store ptr %r264, ptr %r265
  %r266 = load ptr, ptr %r265
  %r267 = call ptr @bs_fs_read(ptr %r266)
  %r268 = getelementptr inbounds i8, ptr %r267, i64 16
  %r269 = load i64, ptr %r268
  %r270 = icmp eq i64 %r269, 0
  br i1 %r270, label %coal_fb_39, label %coal_ok_40
coal_fb_39:
  store ptr @.str_4, ptr %r271
  br label %coal_end_41
coal_ok_40:
  %r272 = getelementptr inbounds i8, ptr %r267, i64 24
  %r273 = load i64, ptr %r272
  %r274 = inttoptr i64 %r273 to ptr
  store ptr %r274, ptr %r271
  br label %coal_end_41
coal_end_41:
  %r275 = load ptr, ptr %r271
  store ptr %r275, ptr %r276
  call void @bs_inc_rc(ptr %r275)
  %r277 = load ptr, ptr %r265
  %r278 = load ptr, ptr %r276
  %r279 = load ptr, ptr %r261
  %r280 = call ptr @bs_fn_core_editor_bs_splice_rm(ptr %r278, ptr %r279)
  %r281 = call ptr @bs_fs_write(ptr %r277, ptr %r280)
  store ptr %r281, ptr %r282
  %r283 = load i64, ptr %r9
  %r284 = add i64 %r283, 1
  store i64 %r284, ptr %r9
  %r285 = load ptr, ptr %r1
  %r286 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r285)
  store ptr %r286, ptr %r12
  %r287 = load ptr, ptr %r282
  call void @bs_dec_rc(ptr %r287)
  %r288 = load ptr, ptr %r276
  call void @bs_dec_rc(ptr %r288)
  %r289 = load ptr, ptr %r265
  call void @bs_dec_rc(ptr %r289)
  %r290 = load ptr, ptr %r261
  call void @bs_dec_rc(ptr %r290)
  %r291 = load ptr, ptr %r253
  call void @bs_dec_rc(ptr %r291)
  store i64 0, ptr %r245
  br label %if_x_38
if_e_37:
  br label %if_x_38
if_x_38:
  %r292 = load i64, ptr %r245
  %r293 = load ptr, ptr %r239
  call void @bs_dec_rc(ptr %r293)
  store i64 %r292, ptr %r234
  br label %if_x_35
if_e_34:
  br label %if_x_35
if_x_35:
  %r294 = load i64, ptr %r234
  store i64 %r294, ptr %r139
  br label %if_x_19
if_x_19:
  %r295 = load i64, ptr %r139
  store i64 %r295, ptr %r65
  br label %if_x_10
if_x_10:
  %r296 = load i64, ptr %r65
  store i64 %r296, ptr %r31
  br label %if_x_7
if_x_7:
  %r297 = load i64, ptr %r31
  br label %f_s_3
f_s_3:
  %r298 = add i64 %r21, 1
  store i64 %r298, ptr %r19
  br label %f_c_1
f_e_4:
  %r299 = load ptr, ptr %r1
  %r300 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r299, ptr @.str_39)
  %r301 = call ptr @bs_fs_read(ptr %r300)
  %r302 = getelementptr inbounds i8, ptr %r301, i64 16
  %r303 = load i64, ptr %r302
  %r304 = icmp eq i64 %r303, 0
  br i1 %r304, label %coal_fb_42, label %coal_ok_43
coal_fb_42:
  store ptr @.str_4, ptr %r305
  br label %coal_end_44
coal_ok_43:
  %r306 = getelementptr inbounds i8, ptr %r301, i64 24
  %r307 = load i64, ptr %r306
  %r308 = inttoptr i64 %r307 to ptr
  store ptr %r308, ptr %r305
  br label %coal_end_44
coal_end_44:
  %r309 = load ptr, ptr %r305
  store ptr %r309, ptr %r310
  call void @bs_inc_rc(ptr %r309)
  %r311 = load ptr, ptr %r310
  %r312 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r311)
  store ptr %r312, ptr %r313
  %r314 = load ptr, ptr %r1
  %r315 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r314)
  store ptr %r315, ptr %r316
  %r317 = load ptr, ptr %r313
  %r318 = load ptr, ptr %r316
  %r319 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r317, ptr %r318)
  store ptr %r319, ptr %r320
  %r321 = load ptr, ptr %r320
  %r322 = getelementptr inbounds i8, ptr %r321, i64 12
  %r323 = load i32, ptr %r322
  %r324 = zext i32 %r323 to i64
  %r325 = icmp sgt i64 %r324, 0
  store i64 0, ptr %r326
  br i1 %r325, label %if_t_45, label %if_e_46
if_t_45:
  %r327 = load i1, ptr %r5
  store i64 0, ptr %r328
  br i1 %r327, label %if_t_48, label %if_e_49
if_t_48:
  %r329 = load i64, ptr %r9
  %r330 = call ptr @bs_int_to_str(i64 %r329)
  %r331 = call ptr @bs_str_concat(ptr @.str_119, ptr %r330)
  %r332 = call ptr @bs_str_concat(ptr %r331, ptr @.str_120)
  %r333 = load ptr, ptr %r320
  %r334 = getelementptr inbounds i8, ptr %r333, i64 12
  %r335 = load i32, ptr %r334
  %r336 = zext i32 %r335 to i64
  %r337 = call ptr @bs_int_to_str(i64 %r336)
  %r338 = call ptr @bs_str_concat(ptr %r332, ptr %r337)
  %r339 = call ptr @bs_str_concat(ptr %r338, ptr @.str_94)
  call void @bs_cli_print(ptr %r339)
  store i64 0, ptr %r328
  br label %if_x_50
if_e_49:
  %r340 = load ptr, ptr %r320
  %r341 = getelementptr inbounds i8, ptr %r340, i64 12
  %r342 = load i32, ptr %r341
  %r343 = zext i32 %r342 to i64
  %r344 = getelementptr inbounds i8, ptr %r340, i64 24
  %r345 = load ptr, ptr %r344
  store i64 0, ptr %r346
  br label %f_c_51
f_c_51:
  %r348 = load i64, ptr %r346
  %r349 = icmp slt i64 %r348, %r343
  br i1 %r349, label %f_b_52, label %f_e_54
f_b_52:
  %r350 = getelementptr inbounds i64, ptr %r345, i64 %r348
  %r351 = load i64, ptr %r350
  %r352 = inttoptr i64 %r351 to ptr
  store ptr %r352, ptr %r347
  %r353 = load ptr, ptr %r347
  %r354 = call ptr @bs_str_concat(ptr @.str_41, ptr %r353)
  call void @bs_cli_print(ptr %r354)
  br label %f_s_53
f_s_53:
  %r355 = add i64 %r348, 1
  store i64 %r355, ptr %r346
  br label %f_c_51
f_e_54:
  store i64 0, ptr %r328
  br label %if_x_50
if_x_50:
  %r356 = load i64, ptr %r328
  %r357 = load ptr, ptr %r320
  call void @bs_dec_rc(ptr %r357)
  %r358 = load ptr, ptr %r316
  call void @bs_dec_rc(ptr %r358)
  %r359 = load ptr, ptr %r313
  call void @bs_dec_rc(ptr %r359)
  %r360 = load ptr, ptr %r310
  call void @bs_dec_rc(ptr %r360)
  %r361 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r361)
  %r362 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r362)
  ret i64 1
if_e_46:
  br label %if_x_47
if_x_47:
  %r363 = load i64, ptr %r326
  %r364 = load ptr, ptr %r1
  %r365 = load i1, ptr %r5
  %r366 = call i64 @bs_fn_boundaries_main_bs_run_native_tests(ptr %r364, ptr @.str_4, i1 %r365)
  store i64 %r366, ptr %r367
  %r368 = load i64, ptr %r367
  %r369 = icmp ne i64 %r368, 0
  store i64 0, ptr %r370
  br i1 %r369, label %if_t_55, label %if_e_56
if_t_55:
  %r371 = load i64, ptr %r367
  %r372 = load ptr, ptr %r320
  call void @bs_dec_rc(ptr %r372)
  %r373 = load ptr, ptr %r316
  call void @bs_dec_rc(ptr %r373)
  %r374 = load ptr, ptr %r313
  call void @bs_dec_rc(ptr %r374)
  %r375 = load ptr, ptr %r310
  call void @bs_dec_rc(ptr %r375)
  %r376 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r376)
  %r377 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r377)
  ret i64 %r371
if_e_56:
  br label %if_x_57
if_x_57:
  %r378 = load i64, ptr %r370
  %r379 = load i1, ptr %r4
  store i64 0, ptr %r380
  br i1 %r379, label %if_t_58, label %if_e_59
if_t_58:
  %r381 = load ptr, ptr %r1
  %r382 = load ptr, ptr %r313
  %r383 = getelementptr inbounds i8, ptr %r382, i64 16
  %r384 = load ptr, ptr %r383
  %r385 = call ptr @bs_str_concat(ptr @.str_121, ptr %r384)
  %r386 = call ptr @bs_str_concat(ptr %r385, ptr @.str_122)
  %r387 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r381, ptr %r386)
  store ptr %r387, ptr %r388
  %r389 = load ptr, ptr %r1
  %r390 = load ptr, ptr %r388
  %r391 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r389, ptr %r390, ptr @.str_123, i1 false, i1 false, i1 false, ptr @.str_4, ptr @.str_4)
  store i64 %r391, ptr %r392
  %r393 = load i64, ptr %r392
  %r394 = icmp ne i64 %r393, 0
  store i64 0, ptr %r395
  br i1 %r394, label %if_t_61, label %if_e_62
if_t_61:
  %r396 = load i64, ptr %r392
  %r397 = load ptr, ptr %r388
  call void @bs_dec_rc(ptr %r397)
  %r398 = load ptr, ptr %r320
  call void @bs_dec_rc(ptr %r398)
  %r399 = load ptr, ptr %r316
  call void @bs_dec_rc(ptr %r399)
  %r400 = load ptr, ptr %r313
  call void @bs_dec_rc(ptr %r400)
  %r401 = load ptr, ptr %r310
  call void @bs_dec_rc(ptr %r401)
  %r402 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r402)
  %r403 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r403)
  ret i64 %r396
if_e_62:
  br label %if_x_63
if_x_63:
  %r404 = load i64, ptr %r395
  %r405 = load ptr, ptr %r388
  %r406 = call ptr @bs_list_alloc(i64 0)
  %r407 = call ptr @bs_proc_exec(ptr %r405, ptr %r406)
  store i64 0, ptr %r408
  %r409 = getelementptr inbounds i8, ptr %r407, i64 16
  %r410 = load i64, ptr %r409
  %r411 = icmp eq i64 %r410, 1
  br i1 %r411, label %m_arm_65, label %m_next_66
m_arm_65:
  %r412 = getelementptr inbounds i8, ptr %r407, i64 24
  %r413 = load i64, ptr %r412
  %r415 = inttoptr i64 %r413 to ptr
  store ptr %r415, ptr %r414
  store i64 0, ptr %r416
  br i1 true, label %if_t_67, label %if_e_68
if_t_67:
  %r417 = load i1, ptr %r5
  store i64 0, ptr %r418
  br i1 %r417, label %if_t_70, label %if_e_71
if_t_70:
  %r419 = load ptr, ptr %r414
  %r420 = call ptr @bs_json_escape(ptr %r419)
  store ptr %r420, ptr %r421
  %r422 = load i64, ptr %r9
  %r423 = call ptr @bs_int_to_str(i64 %r422)
  %r424 = call ptr @bs_str_concat(ptr @.str_124, ptr %r423)
  %r425 = call ptr @bs_str_concat(ptr %r424, ptr @.str_125)
  %r426 = load ptr, ptr %r421
  %r427 = call ptr @bs_str_concat(ptr %r425, ptr %r426)
  %r428 = call ptr @bs_str_concat(ptr %r427, ptr @.str_126)
  call void @bs_cli_print(ptr %r428)
  %r429 = load ptr, ptr %r421
  call void @bs_dec_rc(ptr %r429)
  store i64 0, ptr %r418
  br label %if_x_72
if_e_71:
  %r430 = load ptr, ptr %r414
  %r431 = call ptr @bs_str_trim(ptr %r430)
  call void @bs_cli_print(ptr %r431)
  store i64 0, ptr %r418
  br label %if_x_72
if_x_72:
  %r432 = load i64, ptr %r418
  %r433 = load ptr, ptr %r388
  call void @bs_dec_rc(ptr %r433)
  %r434 = load ptr, ptr %r320
  call void @bs_dec_rc(ptr %r434)
  %r435 = load ptr, ptr %r316
  call void @bs_dec_rc(ptr %r435)
  %r436 = load ptr, ptr %r313
  call void @bs_dec_rc(ptr %r436)
  %r437 = load ptr, ptr %r310
  call void @bs_dec_rc(ptr %r437)
  %r438 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r438)
  %r439 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r439)
  ret i64 0
if_e_68:
  br label %if_x_69
if_x_69:
  %r440 = load i64, ptr %r416
  store i64 %r440, ptr %r408
  br label %m_end_64
m_next_66:
  %r441 = getelementptr inbounds i8, ptr %r407, i64 16
  %r442 = load i64, ptr %r441
  %r443 = icmp eq i64 %r442, 0
  br i1 %r443, label %m_arm_73, label %m_next_74
m_arm_73:
  %r444 = getelementptr inbounds i8, ptr %r407, i64 24
  %r445 = load i64, ptr %r444
  %r447 = inttoptr i64 %r445 to ptr
  store ptr %r447, ptr %r446
  store i64 0, ptr %r448
  br i1 true, label %if_t_75, label %if_e_76
if_t_75:
  %r449 = load ptr, ptr %r446
  %r450 = call ptr @bs_str_concat(ptr @.str_127, ptr %r449)
  call void @bs_cli_print(ptr %r450)
  %r451 = load ptr, ptr %r388
  call void @bs_dec_rc(ptr %r451)
  %r452 = load ptr, ptr %r320
  call void @bs_dec_rc(ptr %r452)
  %r453 = load ptr, ptr %r316
  call void @bs_dec_rc(ptr %r453)
  %r454 = load ptr, ptr %r313
  call void @bs_dec_rc(ptr %r454)
  %r455 = load ptr, ptr %r310
  call void @bs_dec_rc(ptr %r455)
  %r456 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r456)
  %r457 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r457)
  ret i64 1
if_e_76:
  br label %if_x_77
if_x_77:
  %r458 = load i64, ptr %r448
  store i64 %r458, ptr %r408
  br label %m_end_64
m_next_74:
  br label %m_end_64
m_end_64:
  %r459 = load i64, ptr %r408
  %r460 = load ptr, ptr %r388
  call void @bs_dec_rc(ptr %r460)
  store i64 %r459, ptr %r380
  br label %if_x_60
if_e_59:
  br label %if_x_60
if_x_60:
  %r461 = load i64, ptr %r380
  %r462 = load i1, ptr %r5
  store i64 0, ptr %r463
  br i1 %r462, label %if_t_78, label %if_e_79
if_t_78:
  %r464 = load i64, ptr %r9
  %r465 = call ptr @bs_int_to_str(i64 %r464)
  %r466 = call ptr @bs_str_concat(ptr @.str_124, ptr %r465)
  %r467 = call ptr @bs_str_concat(ptr %r466, ptr @.str_94)
  call void @bs_cli_print(ptr %r467)
  store i64 0, ptr %r463
  br label %if_x_80
if_e_79:
  %r468 = load i64, ptr %r9
  %r469 = call ptr @bs_int_to_str(i64 %r468)
  %r470 = call ptr @bs_str_concat(ptr @.str_128, ptr %r469)
  %r471 = call ptr @bs_str_concat(ptr %r470, ptr @.str_129)
  call void @bs_cli_print(ptr %r471)
  store i64 0, ptr %r463
  br label %if_x_80
if_x_80:
  %r472 = load i64, ptr %r463
  %r473 = load ptr, ptr %r320
  call void @bs_dec_rc(ptr %r473)
  %r474 = load ptr, ptr %r316
  call void @bs_dec_rc(ptr %r474)
  %r475 = load ptr, ptr %r313
  call void @bs_dec_rc(ptr %r475)
  %r476 = load ptr, ptr %r310
  call void @bs_dec_rc(ptr %r476)
  %r477 = load ptr, ptr %r12
  call void @bs_dec_rc(ptr %r477)
  %r478 = load ptr, ptr %r8
  call void @bs_dec_rc(ptr %r478)
  ret i64 0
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
  %r12 = alloca ptr
  %r13 = alloca ptr
  %r14 = alloca ptr
  %r16 = alloca ptr
  %r18 = alloca ptr
  %r19 = alloca i1
  %r20 = alloca i64
  %r34 = alloca ptr
  %r36 = alloca i64
  %r47 = alloca i64
  %r51 = alloca i1
  %r63 = alloca i64
  %r75 = alloca i1
  %r76 = alloca i1
  %r92 = alloca i64
  %r104 = alloca i1
  %r116 = alloca i64
  %r128 = alloca i1
  %r140 = alloca i64
  %r155 = alloca i64
  %r162 = alloca i64
  %r169 = alloca i64
  %r176 = alloca i64
  %r183 = alloca i64
  %r190 = alloca i64
  %r197 = alloca i64
  %r204 = alloca i64
  %r208 = alloca i1
  %r216 = alloca i64
  %r220 = alloca i1
  %r228 = alloca i64
  %r234 = alloca i1
  %r242 = alloca i64
  %r260 = alloca i64
  %r271 = alloca ptr
  %r275 = alloca i64
  %r281 = alloca i64
  %r292 = alloca ptr
  %r304 = alloca i64
  %r311 = alloca ptr
  %r316 = alloca ptr
  %r319 = alloca ptr
  %r346 = alloca i64
  %r352 = alloca i64
  %r363 = alloca ptr
  %r371 = alloca ptr
  %r376 = alloca ptr
  %r379 = alloca ptr
  %r384 = alloca i64
  %r402 = alloca i64
  %r404 = alloca i64
  %r408 = alloca i64
  %r414 = alloca ptr
  %r424 = alloca ptr
  %r427 = alloca ptr
  %r428 = alloca i64
  %r435 = alloca i64
  %r436 = alloca ptr
  %r447 = alloca ptr
  %r453 = alloca i64
  %r458 = alloca ptr
  %r466 = alloca i64
  %r485 = alloca ptr
  %r488 = alloca ptr
  %r490 = alloca i64
  %r493 = alloca ptr
  %r510 = alloca i64
  %r513 = alloca ptr
  %r516 = alloca ptr
  %r523 = alloca ptr
  %r528 = alloca ptr
  %r531 = alloca ptr
  %r534 = alloca ptr
  %r538 = alloca ptr
  %r540 = alloca i64
  %r543 = alloca ptr
  %r561 = alloca i64
  %r568 = alloca i64
  %r569 = alloca ptr
  %r594 = alloca i64
  %r600 = alloca i64
  %r611 = alloca ptr
  %r614 = alloca ptr
  %r617 = alloca ptr
  %r622 = alloca ptr
  %r624 = alloca i64
  %r627 = alloca ptr
  %r646 = alloca i64
  %r652 = alloca i64
  %r663 = alloca ptr
  %r666 = alloca ptr
  %r670 = alloca ptr
  %r672 = alloca i64
  %r675 = alloca ptr
  %r693 = alloca i64
  %r699 = alloca i64
  %r710 = alloca ptr
  %r714 = alloca i64
  %r720 = alloca i64
  %r726 = alloca ptr
  %r739 = alloca ptr
  %r746 = alloca ptr
  %r762 = alloca i64
  %r768 = alloca i64
  %r779 = alloca ptr
  %r785 = alloca i64
  %r796 = alloca ptr
  %r803 = alloca ptr
  %r819 = alloca i64
  %r825 = alloca i64
  %r836 = alloca ptr
  %r839 = alloca ptr
  %r845 = alloca i64
  %r858 = alloca ptr
  %r861 = alloca ptr
  %r865 = alloca i64
  %r868 = alloca i64
  %r888 = alloca ptr
  %r906 = alloca i64
  %r910 = alloca i64
  %r916 = alloca ptr
  %r926 = alloca ptr
  %r942 = alloca i64
  %r945 = alloca ptr
  %r946 = alloca i64
  %r953 = alloca i64
  %r954 = alloca ptr
  %r963 = alloca ptr
  %r969 = alloca ptr
  %r974 = alloca ptr
  %r977 = alloca ptr
  %r982 = alloca i64
  %r988 = alloca i64
  %r992 = alloca ptr
  %r1000 = alloca i1
  %r1005 = alloca i64
  %r1028 = alloca i64
  %r1035 = alloca ptr
  %r1040 = alloca ptr
  %r1043 = alloca ptr
  %r1046 = alloca ptr
  %r1050 = alloca ptr
  %r1056 = alloca i64
  %r1058 = alloca i64
  %r1072 = alloca i64
  %r1073 = alloca ptr
  %r1096 = alloca i64
  %r1098 = alloca i64
  %r1120 = alloca i64
  %r1126 = alloca i64
  %r1137 = alloca ptr
  %r1140 = alloca ptr
  %r1146 = alloca ptr
  %r1153 = alloca ptr
  %r1159 = alloca i64
  %r1162 = alloca ptr
  %r1168 = alloca ptr
  %r1172 = alloca ptr
  %r1180 = alloca ptr
  %r1185 = alloca i64
  %r1190 = alloca i64
  %r1192 = alloca i64
  %r1196 = alloca ptr
  %r1226 = alloca i64
  %r1227 = alloca ptr
  %r1249 = alloca i64
  %r1256 = alloca ptr
  %r1261 = alloca ptr
  %r1264 = alloca ptr
  %r1270 = alloca i64
  %r1288 = alloca ptr
  %r1291 = alloca ptr
  %r1295 = alloca i64
  %r1301 = alloca i64
  %r1309 = alloca i64
  %r1310 = alloca ptr
  %r1322 = alloca ptr
  %r1327 = alloca ptr
  %r1338 = alloca ptr
  %r1342 = alloca ptr
  %r1346 = alloca ptr
  %r1351 = alloca i64
  %r1354 = alloca i64
  %r1357 = alloca i64
  %r1363 = alloca i64
  %r1398 = alloca i64
  %r1404 = alloca i64
  %r1415 = alloca ptr
  %r1421 = alloca i64
  %r1433 = alloca ptr
  %r1439 = alloca ptr
  %r1446 = alloca ptr
  %r1449 = alloca ptr
  %r1452 = alloca ptr
  %r1459 = alloca i64
  %r1460 = alloca ptr
  %r1472 = alloca ptr
  %r1477 = alloca ptr
  %r1483 = alloca ptr
  %r1491 = alloca i64
  %r1514 = alloca i64
  %r1520 = alloca i64
  %r1531 = alloca ptr
  %r1537 = alloca i64
  %r1550 = alloca ptr
  %r1556 = alloca i64
  %r1567 = alloca ptr
  %r1573 = alloca ptr
  %r1580 = alloca ptr
  %r1586 = alloca i64
  %r1603 = alloca ptr
  %r1607 = alloca ptr
  %r1612 = alloca i64
  %r1640 = alloca i64
  %r1646 = alloca i64
  %r1657 = alloca ptr
  %r1671 = alloca i64
  %r1678 = alloca ptr
  %r1683 = alloca ptr
  %r1686 = alloca ptr
  %r1688 = alloca i64
  %r1693 = alloca ptr
  %r1697 = alloca i64
  %r1705 = alloca i64
  %r1727 = alloca ptr
  %r1733 = alloca i64
  %r1744 = alloca ptr
  %r1765 = alloca i64
  %r1772 = alloca ptr
  %r1777 = alloca ptr
  %r1780 = alloca ptr
  %r1788 = alloca ptr
  %r1793 = alloca i64
  %r1796 = alloca i64
  %r1809 = alloca i64
  %r1815 = alloca ptr
  %r1817 = alloca i64
  %r1820 = alloca ptr
  %r1824 = alloca i64
  %r1841 = alloca ptr
  %r1843 = alloca i64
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
  store ptr @.str_4, ptr %r12
  store ptr @.str_4, ptr %r13
  store ptr @.str_4, ptr %r14
  %r15 = call ptr @bs_list_alloc(i64 0)
  store ptr %r15, ptr %r16
  %r17 = call ptr @bs_list_alloc(i64 0)
  store ptr %r17, ptr %r18
  store i1 false, ptr %r19
  store i64 0, ptr %r20
  br label %w_c_1
w_c_1:
  %r21 = load i64, ptr %r20
  %r22 = load ptr, ptr %r2
  %r23 = getelementptr inbounds i8, ptr %r22, i64 12
  %r24 = load i32, ptr %r23
  %r25 = zext i32 %r24 to i64
  %r26 = icmp slt i64 %r21, %r25
  br i1 %r26, label %w_b_2, label %w_e_3
w_b_2:
  %r27 = load ptr, ptr %r2
  %r28 = load i64, ptr %r20
  %r29 = getelementptr inbounds i8, ptr %r27, i64 24
  %r30 = load ptr, ptr %r29
  %r31 = getelementptr inbounds i64, ptr %r30, i64 %r28
  %r32 = load i64, ptr %r31
  %r33 = inttoptr i64 %r32 to ptr
  store ptr %r33, ptr %r34
  call void @bs_inc_rc(ptr %r33)
  %r35 = load i1, ptr %r19
  store i64 0, ptr %r36
  br i1 %r35, label %if_t_4, label %if_e_5
if_t_4:
  %r37 = load ptr, ptr %r18
  %r38 = load ptr, ptr %r34
  call void @bs_inc_rc(ptr %r38)
  %r39 = ptrtoint ptr %r38 to i64
  %r40 = call ptr @bs_list_push(ptr %r37, i64 %r39)
  store ptr %r40, ptr %r18
  %r41 = load i64, ptr %r20
  %r42 = add i64 %r41, 1
  store i64 %r42, ptr %r20
  br label %w_c_1
if_e_5:
  br label %if_x_6
if_x_6:
  %r43 = load i64, ptr %r36
  %r44 = load ptr, ptr %r34
  %r45 = call i8 @bs_str_eq(ptr %r44, ptr @.str_130)
  %r46 = icmp ne i8 %r45, 0
  store i64 0, ptr %r47
  br i1 %r46, label %if_t_7, label %if_e_8
if_t_7:
  store i1 true, ptr %r19
  %r48 = load i64, ptr %r20
  %r49 = add i64 %r48, 1
  store i64 %r49, ptr %r20
  br label %w_c_1
if_e_8:
  br label %if_x_9
if_x_9:
  %r50 = load i64, ptr %r47
  %r52 = load ptr, ptr %r34
  %r53 = call i8 @bs_str_eq(ptr %r52, ptr @.str_131)
  %r54 = icmp ne i8 %r53, 0
  store i1 %r54, ptr %r51
  br i1 %r54, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r55 = load i64, ptr %r20
  %r56 = add i64 %r55, 1
  %r57 = load ptr, ptr %r2
  %r58 = getelementptr inbounds i8, ptr %r57, i64 12
  %r59 = load i32, ptr %r58
  %r60 = zext i32 %r59 to i64
  %r61 = icmp slt i64 %r56, %r60
  store i1 %r61, ptr %r51
  br label %sc_end_11
sc_end_11:
  %r62 = load i1, ptr %r51
  store i64 0, ptr %r63
  br i1 %r62, label %if_t_12, label %if_e_13
if_t_12:
  %r64 = load ptr, ptr %r2
  %r65 = load i64, ptr %r20
  %r66 = add i64 %r65, 1
  %r67 = getelementptr inbounds i8, ptr %r64, i64 24
  %r68 = load ptr, ptr %r67
  %r69 = getelementptr inbounds i64, ptr %r68, i64 %r66
  %r70 = load i64, ptr %r69
  %r71 = inttoptr i64 %r70 to ptr
  call void @bs_inc_rc(ptr %r71)
  store ptr %r71, ptr %r3
  %r72 = load i64, ptr %r20
  %r73 = add i64 %r72, 2
  store i64 %r73, ptr %r20
  br label %w_c_1
if_e_13:
  br label %if_x_14
if_x_14:
  %r74 = load i64, ptr %r63
  %r77 = load ptr, ptr %r34
  %r78 = call i8 @bs_str_eq(ptr %r77, ptr @.str_38)
  %r79 = icmp ne i8 %r78, 0
  store i1 %r79, ptr %r76
  br i1 %r79, label %sc_end_16, label %sc_rhs_15
sc_rhs_15:
  %r80 = load ptr, ptr %r34
  %r81 = call i8 @bs_str_eq(ptr %r80, ptr @.str_132)
  %r82 = icmp ne i8 %r81, 0
  store i1 %r82, ptr %r76
  br label %sc_end_16
sc_end_16:
  %r83 = load i1, ptr %r76
  store i1 %r83, ptr %r75
  br i1 %r83, label %sc_rhs_17, label %sc_end_18
sc_rhs_17:
  %r84 = load i64, ptr %r20
  %r85 = add i64 %r84, 1
  %r86 = load ptr, ptr %r2
  %r87 = getelementptr inbounds i8, ptr %r86, i64 12
  %r88 = load i32, ptr %r87
  %r89 = zext i32 %r88 to i64
  %r90 = icmp slt i64 %r85, %r89
  store i1 %r90, ptr %r75
  br label %sc_end_18
sc_end_18:
  %r91 = load i1, ptr %r75
  store i64 0, ptr %r92
  br i1 %r91, label %if_t_19, label %if_e_20
if_t_19:
  %r93 = load ptr, ptr %r2
  %r94 = load i64, ptr %r20
  %r95 = add i64 %r94, 1
  %r96 = getelementptr inbounds i8, ptr %r93, i64 24
  %r97 = load ptr, ptr %r96
  %r98 = getelementptr inbounds i64, ptr %r97, i64 %r95
  %r99 = load i64, ptr %r98
  %r100 = inttoptr i64 %r99 to ptr
  call void @bs_inc_rc(ptr %r100)
  store ptr %r100, ptr %r12
  %r101 = load i64, ptr %r20
  %r102 = add i64 %r101, 2
  store i64 %r102, ptr %r20
  br label %w_c_1
if_e_20:
  br label %if_x_21
if_x_21:
  %r103 = load i64, ptr %r92
  %r105 = load ptr, ptr %r34
  %r106 = call i8 @bs_str_eq(ptr %r105, ptr @.str_133)
  %r107 = icmp ne i8 %r106, 0
  store i1 %r107, ptr %r104
  br i1 %r107, label %sc_rhs_22, label %sc_end_23
sc_rhs_22:
  %r108 = load i64, ptr %r20
  %r109 = add i64 %r108, 1
  %r110 = load ptr, ptr %r2
  %r111 = getelementptr inbounds i8, ptr %r110, i64 12
  %r112 = load i32, ptr %r111
  %r113 = zext i32 %r112 to i64
  %r114 = icmp slt i64 %r109, %r113
  store i1 %r114, ptr %r104
  br label %sc_end_23
sc_end_23:
  %r115 = load i1, ptr %r104
  store i64 0, ptr %r116
  br i1 %r115, label %if_t_24, label %if_e_25
if_t_24:
  %r117 = load ptr, ptr %r2
  %r118 = load i64, ptr %r20
  %r119 = add i64 %r118, 1
  %r120 = getelementptr inbounds i8, ptr %r117, i64 24
  %r121 = load ptr, ptr %r120
  %r122 = getelementptr inbounds i64, ptr %r121, i64 %r119
  %r123 = load i64, ptr %r122
  %r124 = inttoptr i64 %r123 to ptr
  call void @bs_inc_rc(ptr %r124)
  store ptr %r124, ptr %r13
  %r125 = load i64, ptr %r20
  %r126 = add i64 %r125, 2
  store i64 %r126, ptr %r20
  br label %w_c_1
if_e_25:
  br label %if_x_26
if_x_26:
  %r127 = load i64, ptr %r116
  %r129 = load ptr, ptr %r34
  %r130 = call i8 @bs_str_eq(ptr %r129, ptr @.str_134)
  %r131 = icmp ne i8 %r130, 0
  store i1 %r131, ptr %r128
  br i1 %r131, label %sc_rhs_27, label %sc_end_28
sc_rhs_27:
  %r132 = load i64, ptr %r20
  %r133 = add i64 %r132, 1
  %r134 = load ptr, ptr %r2
  %r135 = getelementptr inbounds i8, ptr %r134, i64 12
  %r136 = load i32, ptr %r135
  %r137 = zext i32 %r136 to i64
  %r138 = icmp slt i64 %r133, %r137
  store i1 %r138, ptr %r128
  br label %sc_end_28
sc_end_28:
  %r139 = load i1, ptr %r128
  store i64 0, ptr %r140
  br i1 %r139, label %if_t_29, label %if_e_30
if_t_29:
  %r141 = load ptr, ptr %r2
  %r142 = load i64, ptr %r20
  %r143 = add i64 %r142, 1
  %r144 = getelementptr inbounds i8, ptr %r141, i64 24
  %r145 = load ptr, ptr %r144
  %r146 = getelementptr inbounds i64, ptr %r145, i64 %r143
  %r147 = load i64, ptr %r146
  %r148 = inttoptr i64 %r147 to ptr
  call void @bs_inc_rc(ptr %r148)
  store ptr %r148, ptr %r14
  %r149 = load i64, ptr %r20
  %r150 = add i64 %r149, 2
  store i64 %r150, ptr %r20
  br label %w_c_1
if_e_30:
  br label %if_x_31
if_x_31:
  %r151 = load i64, ptr %r140
  %r152 = load ptr, ptr %r34
  %r153 = call i8 @bs_str_eq(ptr %r152, ptr @.str_135)
  %r154 = icmp ne i8 %r153, 0
  store i64 0, ptr %r155
  br i1 %r154, label %if_t_32, label %if_e_33
if_t_32:
  store i1 true, ptr %r4
  %r156 = load i64, ptr %r20
  %r157 = add i64 %r156, 1
  store i64 %r157, ptr %r20
  br label %w_c_1
if_e_33:
  br label %if_x_34
if_x_34:
  %r158 = load i64, ptr %r155
  %r159 = load ptr, ptr %r34
  %r160 = call i8 @bs_str_eq(ptr %r159, ptr @.str_136)
  %r161 = icmp ne i8 %r160, 0
  store i64 0, ptr %r162
  br i1 %r161, label %if_t_35, label %if_e_36
if_t_35:
  store i1 true, ptr %r5
  %r163 = load i64, ptr %r20
  %r164 = add i64 %r163, 1
  store i64 %r164, ptr %r20
  br label %w_c_1
if_e_36:
  br label %if_x_37
if_x_37:
  %r165 = load i64, ptr %r162
  %r166 = load ptr, ptr %r34
  %r167 = call i8 @bs_str_eq(ptr %r166, ptr @.str_137)
  %r168 = icmp ne i8 %r167, 0
  store i64 0, ptr %r169
  br i1 %r168, label %if_t_38, label %if_e_39
if_t_38:
  store i1 true, ptr %r6
  %r170 = load i64, ptr %r20
  %r171 = add i64 %r170, 1
  store i64 %r171, ptr %r20
  br label %w_c_1
if_e_39:
  br label %if_x_40
if_x_40:
  %r172 = load i64, ptr %r169
  %r173 = load ptr, ptr %r34
  %r174 = call i8 @bs_str_eq(ptr %r173, ptr @.str_138)
  %r175 = icmp ne i8 %r174, 0
  store i64 0, ptr %r176
  br i1 %r175, label %if_t_41, label %if_e_42
if_t_41:
  store i1 true, ptr %r7
  %r177 = load i64, ptr %r20
  %r178 = add i64 %r177, 1
  store i64 %r178, ptr %r20
  br label %w_c_1
if_e_42:
  br label %if_x_43
if_x_43:
  %r179 = load i64, ptr %r176
  %r180 = load ptr, ptr %r34
  %r181 = call i8 @bs_str_eq(ptr %r180, ptr @.str_139)
  %r182 = icmp ne i8 %r181, 0
  store i64 0, ptr %r183
  br i1 %r182, label %if_t_44, label %if_e_45
if_t_44:
  store i1 true, ptr %r8
  %r184 = load i64, ptr %r20
  %r185 = add i64 %r184, 1
  store i64 %r185, ptr %r20
  br label %w_c_1
if_e_45:
  br label %if_x_46
if_x_46:
  %r186 = load i64, ptr %r183
  %r187 = load ptr, ptr %r34
  %r188 = call i8 @bs_str_eq(ptr %r187, ptr @.str_140)
  %r189 = icmp ne i8 %r188, 0
  store i64 0, ptr %r190
  br i1 %r189, label %if_t_47, label %if_e_48
if_t_47:
  store i1 true, ptr %r9
  %r191 = load i64, ptr %r20
  %r192 = add i64 %r191, 1
  store i64 %r192, ptr %r20
  br label %w_c_1
if_e_48:
  br label %if_x_49
if_x_49:
  %r193 = load i64, ptr %r190
  %r194 = load ptr, ptr %r34
  %r195 = call i8 @bs_str_eq(ptr %r194, ptr @.str_141)
  %r196 = icmp ne i8 %r195, 0
  store i64 0, ptr %r197
  br i1 %r196, label %if_t_50, label %if_e_51
if_t_50:
  store i1 true, ptr %r10
  %r198 = load i64, ptr %r20
  %r199 = add i64 %r198, 1
  store i64 %r199, ptr %r20
  br label %w_c_1
if_e_51:
  br label %if_x_52
if_x_52:
  %r200 = load i64, ptr %r197
  %r201 = load ptr, ptr %r34
  %r202 = call i8 @bs_str_eq(ptr %r201, ptr @.str_142)
  %r203 = icmp ne i8 %r202, 0
  store i64 0, ptr %r204
  br i1 %r203, label %if_t_53, label %if_e_54
if_t_53:
  store i1 true, ptr %r11
  %r205 = load i64, ptr %r20
  %r206 = add i64 %r205, 1
  store i64 %r206, ptr %r20
  br label %w_c_1
if_e_54:
  br label %if_x_55
if_x_55:
  %r207 = load i64, ptr %r204
  %r209 = load ptr, ptr %r34
  %r210 = call i8 @bs_str_eq(ptr %r209, ptr @.str_143)
  %r211 = icmp ne i8 %r210, 0
  store i1 %r211, ptr %r208
  br i1 %r211, label %sc_end_57, label %sc_rhs_56
sc_rhs_56:
  %r212 = load ptr, ptr %r34
  %r213 = call i8 @bs_str_eq(ptr %r212, ptr @.str_144)
  %r214 = icmp ne i8 %r213, 0
  store i1 %r214, ptr %r208
  br label %sc_end_57
sc_end_57:
  %r215 = load i1, ptr %r208
  store i64 0, ptr %r216
  br i1 %r215, label %if_t_58, label %if_e_59
if_t_58:
  %r217 = load i64, ptr %r20
  %r218 = add i64 %r217, 1
  store i64 %r218, ptr %r20
  br label %w_c_1
if_e_59:
  br label %if_x_60
if_x_60:
  %r219 = load i64, ptr %r216
  %r221 = load ptr, ptr %r34
  %r222 = call i8 @bs_str_eq(ptr %r221, ptr @.str_145)
  %r223 = icmp ne i8 %r222, 0
  store i1 %r223, ptr %r220
  br i1 %r223, label %sc_end_62, label %sc_rhs_61
sc_rhs_61:
  %r224 = load ptr, ptr %r34
  %r225 = call i8 @bs_str_eq(ptr %r224, ptr @.str_146)
  %r226 = icmp ne i8 %r225, 0
  store i1 %r226, ptr %r220
  br label %sc_end_62
sc_end_62:
  %r227 = load i1, ptr %r220
  store i64 0, ptr %r228
  br i1 %r227, label %if_t_63, label %if_e_64
if_t_63:
  call void @bs_cli_print(ptr @.str_147)
  %r229 = load ptr, ptr %r34
  call void @bs_dec_rc(ptr %r229)
  %r230 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r230)
  %r231 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r231)
  %r232 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r232)
  ret i64 0
if_e_64:
  br label %if_x_65
if_x_65:
  %r233 = load i64, ptr %r228
  %r235 = load ptr, ptr %r34
  %r236 = call i8 @bs_str_eq(ptr %r235, ptr @.str_148)
  %r237 = icmp ne i8 %r236, 0
  store i1 %r237, ptr %r234
  br i1 %r237, label %sc_end_67, label %sc_rhs_66
sc_rhs_66:
  %r238 = load ptr, ptr %r34
  %r239 = call i8 @bs_str_eq(ptr %r238, ptr @.str_149)
  %r240 = icmp ne i8 %r239, 0
  store i1 %r240, ptr %r234
  br label %sc_end_67
sc_end_67:
  %r241 = load i1, ptr %r234
  store i64 0, ptr %r242
  br i1 %r241, label %if_t_68, label %if_e_69
if_t_68:
  call void @bs_cli_print(ptr @.str_150)
  %r243 = load ptr, ptr %r34
  call void @bs_dec_rc(ptr %r243)
  %r244 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r244)
  %r245 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r245)
  %r246 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r246)
  ret i64 0
if_e_69:
  br label %if_x_70
if_x_70:
  %r247 = load i64, ptr %r242
  %r248 = load ptr, ptr %r16
  %r249 = load ptr, ptr %r34
  call void @bs_inc_rc(ptr %r249)
  %r250 = ptrtoint ptr %r249 to i64
  %r251 = call ptr @bs_list_push(ptr %r248, i64 %r250)
  store ptr %r251, ptr %r16
  %r252 = load i64, ptr %r20
  %r253 = add i64 %r252, 1
  store i64 %r253, ptr %r20
  %r254 = load ptr, ptr %r34
  call void @bs_dec_rc(ptr %r254)
  br label %w_c_1
w_e_3:
  %r255 = load ptr, ptr %r16
  %r256 = getelementptr inbounds i8, ptr %r255, i64 12
  %r257 = load i32, ptr %r256
  %r258 = zext i32 %r257 to i64
  %r259 = icmp sgt i64 %r258, 0
  store i64 0, ptr %r260
  br i1 %r259, label %if_t_71, label %if_e_72
if_t_71:
  %r261 = load ptr, ptr %r16
  %r262 = getelementptr inbounds i8, ptr %r261, i64 24
  %r263 = load ptr, ptr %r262
  %r264 = getelementptr inbounds i64, ptr %r263, i64 0
  %r265 = load i64, ptr %r264
  %r266 = inttoptr i64 %r265 to ptr
  %r267 = ptrtoint ptr %r266 to i64
  store i64 %r267, ptr %r260
  br label %if_x_73
if_e_72:
  %r268 = ptrtoint ptr @.str_151 to i64
  store i64 %r268, ptr %r260
  br label %if_x_73
if_x_73:
  %r269 = load i64, ptr %r260
  %r270 = inttoptr i64 %r269 to ptr
  store ptr %r270, ptr %r271
  call void @bs_inc_rc(ptr %r270)
  %r272 = load ptr, ptr %r271
  %r273 = call i8 @bs_str_eq(ptr %r272, ptr @.str_152)
  %r274 = icmp ne i8 %r273, 0
  store i64 0, ptr %r275
  br i1 %r274, label %if_t_74, label %if_e_75
if_t_74:
  %r276 = load ptr, ptr %r16
  %r277 = getelementptr inbounds i8, ptr %r276, i64 12
  %r278 = load i32, ptr %r277
  %r279 = zext i32 %r278 to i64
  %r280 = icmp sgt i64 %r279, 1
  store i64 0, ptr %r281
  br i1 %r280, label %if_t_77, label %if_e_78
if_t_77:
  %r282 = load ptr, ptr %r16
  %r283 = getelementptr inbounds i8, ptr %r282, i64 24
  %r284 = load ptr, ptr %r283
  %r285 = getelementptr inbounds i64, ptr %r284, i64 1
  %r286 = load i64, ptr %r285
  %r287 = inttoptr i64 %r286 to ptr
  %r288 = ptrtoint ptr %r287 to i64
  store i64 %r288, ptr %r281
  br label %if_x_79
if_e_78:
  %r289 = ptrtoint ptr @.str_153 to i64
  store i64 %r289, ptr %r281
  br label %if_x_79
if_x_79:
  %r290 = load i64, ptr %r281
  %r291 = inttoptr i64 %r290 to ptr
  store ptr %r291, ptr %r292
  call void @bs_inc_rc(ptr %r291)
  %r293 = load ptr, ptr %r292
  %r294 = call i64 @bs_fn_boundaries_main_bs_cmd_init(ptr %r293)
  %r295 = load ptr, ptr %r292
  call void @bs_dec_rc(ptr %r295)
  %r296 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r296)
  %r297 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r297)
  %r298 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r298)
  %r299 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r299)
  ret i64 %r294
if_e_75:
  br label %if_x_76
if_x_76:
  %r300 = load i64, ptr %r275
  %r301 = load ptr, ptr %r271
  %r302 = call i8 @bs_str_eq(ptr %r301, ptr @.str_154)
  %r303 = icmp ne i8 %r302, 0
  store i64 0, ptr %r304
  br i1 %r303, label %if_t_80, label %if_e_81
if_t_80:
  %r305 = load ptr, ptr %r3
  %r306 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r305, ptr @.str_39)
  %r307 = call ptr @bs_fs_read(ptr %r306)
  %r308 = getelementptr inbounds i8, ptr %r307, i64 16
  %r309 = load i64, ptr %r308
  %r310 = icmp eq i64 %r309, 0
  br i1 %r310, label %coal_fb_83, label %coal_ok_84
coal_fb_83:
  store ptr @.str_4, ptr %r311
  br label %coal_end_85
coal_ok_84:
  %r312 = getelementptr inbounds i8, ptr %r307, i64 24
  %r313 = load i64, ptr %r312
  %r314 = inttoptr i64 %r313 to ptr
  store ptr %r314, ptr %r311
  br label %coal_end_85
coal_end_85:
  %r315 = load ptr, ptr %r311
  store ptr %r315, ptr %r316
  call void @bs_inc_rc(ptr %r315)
  %r317 = load ptr, ptr %r316
  %r318 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r317)
  store ptr %r318, ptr %r319
  %r320 = load ptr, ptr %r319
  %r321 = getelementptr inbounds i8, ptr %r320, i64 16
  %r322 = load ptr, ptr %r321
  %r323 = call ptr @bs_str_concat(ptr @.str_155, ptr %r322)
  %r324 = call ptr @bs_str_concat(ptr %r323, ptr @.str_156)
  %r325 = load ptr, ptr %r319
  %r326 = getelementptr inbounds i8, ptr %r325, i64 24
  %r327 = load ptr, ptr %r326
  %r328 = call ptr @bs_str_concat(ptr %r324, ptr %r327)
  %r329 = call ptr @bs_str_concat(ptr %r328, ptr @.str_157)
  %r330 = load ptr, ptr %r319
  %r331 = getelementptr inbounds i8, ptr %r330, i64 32
  %r332 = load i1, ptr %r331
  %r333 = zext i1 %r332 to i8
  %r334 = call ptr @bs_bool_to_str(i8 %r333)
  %r335 = call ptr @bs_str_concat(ptr %r329, ptr %r334)
  call void @bs_cli_print(ptr %r335)
  %r336 = load ptr, ptr %r319
  call void @bs_dec_rc(ptr %r336)
  %r337 = load ptr, ptr %r316
  call void @bs_dec_rc(ptr %r337)
  %r338 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r338)
  %r339 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r339)
  %r340 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r340)
  %r341 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r341)
  ret i64 0
if_e_81:
  br label %if_x_82
if_x_82:
  %r342 = load i64, ptr %r304
  %r343 = load ptr, ptr %r271
  %r344 = call i8 @bs_str_eq(ptr %r343, ptr @.str_158)
  %r345 = icmp ne i8 %r344, 0
  store i64 0, ptr %r346
  br i1 %r345, label %if_t_86, label %if_e_87
if_t_86:
  %r347 = load ptr, ptr %r16
  %r348 = getelementptr inbounds i8, ptr %r347, i64 12
  %r349 = load i32, ptr %r348
  %r350 = zext i32 %r349 to i64
  %r351 = icmp sgt i64 %r350, 1
  store i64 0, ptr %r352
  br i1 %r351, label %if_t_89, label %if_e_90
if_t_89:
  %r353 = load ptr, ptr %r16
  %r354 = getelementptr inbounds i8, ptr %r353, i64 24
  %r355 = load ptr, ptr %r354
  %r356 = getelementptr inbounds i64, ptr %r355, i64 1
  %r357 = load i64, ptr %r356
  %r358 = inttoptr i64 %r357 to ptr
  %r359 = ptrtoint ptr %r358 to i64
  store i64 %r359, ptr %r352
  br label %if_x_91
if_e_90:
  %r360 = ptrtoint ptr @.str_159 to i64
  store i64 %r360, ptr %r352
  br label %if_x_91
if_x_91:
  %r361 = load i64, ptr %r352
  %r362 = inttoptr i64 %r361 to ptr
  store ptr %r362, ptr %r363
  call void @bs_inc_rc(ptr %r362)
  %r364 = load ptr, ptr %r3
  %r365 = load ptr, ptr %r363
  %r366 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r364, ptr %r365)
  %r367 = call ptr @bs_fs_read(ptr %r366)
  %r368 = getelementptr inbounds i8, ptr %r367, i64 16
  %r369 = load i64, ptr %r368
  %r370 = icmp eq i64 %r369, 0
  br i1 %r370, label %coal_fb_92, label %coal_ok_93
coal_fb_92:
  store ptr @.str_4, ptr %r371
  br label %coal_end_94
coal_ok_93:
  %r372 = getelementptr inbounds i8, ptr %r367, i64 24
  %r373 = load i64, ptr %r372
  %r374 = inttoptr i64 %r373 to ptr
  store ptr %r374, ptr %r371
  br label %coal_end_94
coal_end_94:
  %r375 = load ptr, ptr %r371
  store ptr %r375, ptr %r376
  call void @bs_inc_rc(ptr %r375)
  %r377 = load ptr, ptr %r376
  %r378 = call ptr @bs_fn_core_lexer_bs_tokenize(ptr %r377)
  store ptr %r378, ptr %r379
  %r380 = load ptr, ptr %r379
  %r381 = getelementptr inbounds i8, ptr %r380, i64 12
  %r382 = load i32, ptr %r381
  %r383 = zext i32 %r382 to i64
  store i64 %r383, ptr %r384
  %r385 = load ptr, ptr %r363
  %r386 = call ptr @bs_str_concat(ptr %r385, ptr @.str_160)
  %r387 = load i64, ptr %r384
  %r388 = call ptr @bs_int_to_str(i64 %r387)
  %r389 = call ptr @bs_str_concat(ptr %r386, ptr %r388)
  %r390 = call ptr @bs_str_concat(ptr %r389, ptr @.str_161)
  call void @bs_cli_print(ptr %r390)
  %r391 = load ptr, ptr %r379
  call void @bs_dec_rc(ptr %r391)
  %r392 = load ptr, ptr %r376
  call void @bs_dec_rc(ptr %r392)
  %r393 = load ptr, ptr %r363
  call void @bs_dec_rc(ptr %r393)
  %r394 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r394)
  %r395 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r395)
  %r396 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r396)
  %r397 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r397)
  ret i64 0
if_e_87:
  br label %if_x_88
if_x_88:
  %r398 = load i64, ptr %r346
  %r399 = load ptr, ptr %r271
  %r400 = call i8 @bs_str_eq(ptr %r399, ptr @.str_151)
  %r401 = icmp ne i8 %r400, 0
  store i64 0, ptr %r402
  br i1 %r401, label %if_t_95, label %if_e_96
if_t_95:
  %r403 = load i1, ptr %r7
  store i64 0, ptr %r404
  br i1 %r403, label %if_t_98, label %if_e_99
if_t_98:
  %r405 = load ptr, ptr %r13
  %r406 = call i8 @bs_str_eq(ptr %r405, ptr @.str_4)
  %r407 = icmp eq i8 %r406, 0
  store i64 0, ptr %r408
  br i1 %r407, label %if_t_101, label %if_e_102
if_t_101:
  %r409 = load ptr, ptr %r13
  %r410 = call ptr @bs_fs_read(ptr %r409)
  %r411 = getelementptr inbounds i8, ptr %r410, i64 16
  %r412 = load i64, ptr %r411
  %r413 = icmp eq i64 %r412, 0
  br i1 %r413, label %coal_fb_104, label %coal_ok_105
coal_fb_104:
  store ptr @.str_4, ptr %r414
  br label %coal_end_106
coal_ok_105:
  %r415 = getelementptr inbounds i8, ptr %r410, i64 24
  %r416 = load i64, ptr %r415
  %r417 = inttoptr i64 %r416 to ptr
  store ptr %r417, ptr %r414
  br label %coal_end_106
coal_end_106:
  %r418 = load ptr, ptr %r414
  %r419 = ptrtoint ptr %r418 to i64
  store i64 %r419, ptr %r408
  br label %if_x_103
if_e_102:
  %r420 = call ptr @bs_cli_read_stdin()
  %r421 = ptrtoint ptr %r420 to i64
  store i64 %r421, ptr %r408
  br label %if_x_103
if_x_103:
  %r422 = load i64, ptr %r408
  %r423 = inttoptr i64 %r422 to ptr
  store ptr %r423, ptr %r424
  call void @bs_inc_rc(ptr %r423)
  %r425 = load ptr, ptr %r424
  %r426 = call ptr @bs_fn_core_editor_bs_parse_map_sketch(ptr %r425)
  store ptr %r426, ptr %r427
  store i64 0, ptr %r428
  %r429 = load ptr, ptr %r427
  %r430 = getelementptr inbounds i8, ptr %r429, i64 12
  %r431 = load i32, ptr %r430
  %r432 = zext i32 %r431 to i64
  %r433 = getelementptr inbounds i8, ptr %r429, i64 24
  %r434 = load ptr, ptr %r433
  store i64 0, ptr %r435
  br label %f_c_107
f_c_107:
  %r437 = load i64, ptr %r435
  %r438 = icmp slt i64 %r437, %r432
  br i1 %r438, label %f_b_108, label %f_e_110
f_b_108:
  %r439 = getelementptr inbounds i64, ptr %r434, i64 %r437
  %r440 = load i64, ptr %r439
  %r441 = inttoptr i64 %r440 to ptr
  store ptr %r441, ptr %r436
  %r442 = load ptr, ptr %r3
  %r443 = load ptr, ptr %r436
  %r444 = getelementptr inbounds i8, ptr %r443, i64 16
  %r445 = load ptr, ptr %r444
  %r446 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r442, ptr %r445)
  store ptr %r446, ptr %r447
  %r448 = load ptr, ptr %r447
  %r449 = call i8 @bs_fs_exists(ptr %r448)
  %r450 = icmp ne i8 %r449, 0
  %r452 = xor i1 %r450, true
  store i64 0, ptr %r453
  br i1 %r452, label %if_t_111, label %if_e_112
if_t_111:
  %r454 = load ptr, ptr %r447
  %r455 = load ptr, ptr %r436
  %r456 = call ptr @bs_fn_core_editor_bs_materialize_map_file(ptr %r455)
  %r457 = call ptr @bs_fs_write(ptr %r454, ptr %r456)
  store ptr %r457, ptr %r458
  %r459 = load i64, ptr %r428
  %r460 = add i64 %r459, 1
  store i64 %r460, ptr %r428
  %r461 = load ptr, ptr %r458
  call void @bs_dec_rc(ptr %r461)
  store i64 0, ptr %r453
  br label %if_x_113
if_e_112:
  br label %if_x_113
if_x_113:
  %r462 = load i64, ptr %r453
  %r463 = load ptr, ptr %r447
  call void @bs_dec_rc(ptr %r463)
  br label %f_s_109
f_s_109:
  %r464 = add i64 %r437, 1
  store i64 %r464, ptr %r435
  br label %f_c_107
f_e_110:
  %r465 = load i1, ptr %r4
  store i64 0, ptr %r466
  br i1 %r465, label %if_t_114, label %if_e_115
if_t_114:
  %r467 = load i64, ptr %r428
  %r468 = call ptr @bs_int_to_str(i64 %r467)
  %r469 = call ptr @bs_str_concat(ptr @.str_162, ptr %r468)
  %r470 = call ptr @bs_str_concat(ptr %r469, ptr @.str_94)
  call void @bs_cli_print(ptr %r470)
  store i64 0, ptr %r466
  br label %if_x_116
if_e_115:
  %r471 = load i64, ptr %r428
  %r472 = call ptr @bs_int_to_str(i64 %r471)
  %r473 = call ptr @bs_str_concat(ptr @.str_163, ptr %r472)
  %r474 = call ptr @bs_str_concat(ptr %r473, ptr @.str_164)
  call void @bs_cli_print(ptr %r474)
  store i64 0, ptr %r466
  br label %if_x_116
if_x_116:
  %r475 = load i64, ptr %r466
  %r476 = load ptr, ptr %r427
  call void @bs_dec_rc(ptr %r476)
  %r477 = load ptr, ptr %r424
  call void @bs_dec_rc(ptr %r477)
  %r478 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r478)
  %r479 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r479)
  %r480 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r480)
  %r481 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r481)
  ret i64 0
if_e_99:
  br label %if_x_100
if_x_100:
  %r482 = load i64, ptr %r404
  %r483 = load ptr, ptr %r3
  %r484 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r483)
  store ptr %r484, ptr %r485
  %r486 = load ptr, ptr %r485
  %r487 = call ptr @bs_fn_core_graph_bs_render_project_map(ptr %r486)
  store ptr %r487, ptr %r488
  %r489 = load i1, ptr %r4
  store i64 0, ptr %r490
  br i1 %r489, label %if_t_117, label %if_e_118
if_t_117:
  %r491 = load ptr, ptr %r488
  %r492 = call ptr @bs_json_escape(ptr %r491)
  store ptr %r492, ptr %r493
  %r494 = load ptr, ptr %r493
  %r495 = call ptr @bs_str_concat(ptr @.str_165, ptr %r494)
  %r496 = call ptr @bs_str_concat(ptr %r495, ptr @.str_126)
  call void @bs_cli_print(ptr %r496)
  %r497 = load ptr, ptr %r493
  call void @bs_dec_rc(ptr %r497)
  store i64 0, ptr %r490
  br label %if_x_119
if_e_118:
  %r498 = load ptr, ptr %r488
  call void @bs_cli_print(ptr %r498)
  store i64 0, ptr %r490
  br label %if_x_119
if_x_119:
  %r499 = load i64, ptr %r490
  %r500 = load ptr, ptr %r488
  call void @bs_dec_rc(ptr %r500)
  %r501 = load ptr, ptr %r485
  call void @bs_dec_rc(ptr %r501)
  %r502 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r502)
  %r503 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r503)
  %r504 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r504)
  %r505 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r505)
  ret i64 0
if_e_96:
  br label %if_x_97
if_x_97:
  %r506 = load i64, ptr %r402
  %r507 = load ptr, ptr %r271
  %r508 = call i8 @bs_str_eq(ptr %r507, ptr @.str_166)
  %r509 = icmp ne i8 %r508, 0
  store i64 0, ptr %r510
  br i1 %r509, label %if_t_120, label %if_e_121
if_t_120:
  %r511 = load ptr, ptr %r3
  %r512 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r511)
  store ptr %r512, ptr %r513
  %r514 = load ptr, ptr %r513
  %r515 = call ptr @bs_fn_core_graph_bs_render_project_map(ptr %r514)
  store ptr %r515, ptr %r516
  %r517 = load ptr, ptr %r3
  %r518 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r517, ptr @.str_39)
  %r519 = call ptr @bs_fs_read(ptr %r518)
  %r520 = getelementptr inbounds i8, ptr %r519, i64 16
  %r521 = load i64, ptr %r520
  %r522 = icmp eq i64 %r521, 0
  br i1 %r522, label %coal_fb_123, label %coal_ok_124
coal_fb_123:
  store ptr @.str_4, ptr %r523
  br label %coal_end_125
coal_ok_124:
  %r524 = getelementptr inbounds i8, ptr %r519, i64 24
  %r525 = load i64, ptr %r524
  %r526 = inttoptr i64 %r525 to ptr
  store ptr %r526, ptr %r523
  br label %coal_end_125
coal_end_125:
  %r527 = load ptr, ptr %r523
  store ptr %r527, ptr %r528
  call void @bs_inc_rc(ptr %r527)
  %r529 = load ptr, ptr %r528
  %r530 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r529)
  store ptr %r530, ptr %r531
  %r532 = load ptr, ptr %r3
  %r533 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r532)
  store ptr %r533, ptr %r534
  %r535 = load ptr, ptr %r531
  %r536 = load ptr, ptr %r534
  %r537 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r535, ptr %r536)
  store ptr %r537, ptr %r538
  %r539 = load i1, ptr %r4
  store i64 0, ptr %r540
  br i1 %r539, label %if_t_126, label %if_e_127
if_t_126:
  %r541 = load ptr, ptr %r516
  %r542 = call ptr @bs_json_escape(ptr %r541)
  store ptr %r542, ptr %r543
  %r544 = load ptr, ptr %r543
  %r545 = call ptr @bs_str_concat(ptr @.str_165, ptr %r544)
  %r546 = call ptr @bs_str_concat(ptr %r545, ptr @.str_167)
  %r547 = load ptr, ptr %r538
  %r548 = getelementptr inbounds i8, ptr %r547, i64 12
  %r549 = load i32, ptr %r548
  %r550 = zext i32 %r549 to i64
  %r551 = call ptr @bs_int_to_str(i64 %r550)
  %r552 = call ptr @bs_str_concat(ptr %r546, ptr %r551)
  %r553 = call ptr @bs_str_concat(ptr %r552, ptr @.str_94)
  call void @bs_cli_print(ptr %r553)
  %r554 = load ptr, ptr %r543
  call void @bs_dec_rc(ptr %r554)
  store i64 0, ptr %r540
  br label %if_x_128
if_e_127:
  call void @bs_cli_print(ptr @.str_168)
  %r555 = load ptr, ptr %r516
  call void @bs_cli_print(ptr %r555)
  %r556 = load ptr, ptr %r538
  %r557 = getelementptr inbounds i8, ptr %r556, i64 12
  %r558 = load i32, ptr %r557
  %r559 = zext i32 %r558 to i64
  %r560 = icmp sgt i64 %r559, 0
  store i64 0, ptr %r561
  br i1 %r560, label %if_t_129, label %if_e_130
if_t_129:
  call void @bs_cli_print(ptr @.str_169)
  %r562 = load ptr, ptr %r538
  %r563 = getelementptr inbounds i8, ptr %r562, i64 12
  %r564 = load i32, ptr %r563
  %r565 = zext i32 %r564 to i64
  %r566 = getelementptr inbounds i8, ptr %r562, i64 24
  %r567 = load ptr, ptr %r566
  store i64 0, ptr %r568
  br label %f_c_132
f_c_132:
  %r570 = load i64, ptr %r568
  %r571 = icmp slt i64 %r570, %r565
  br i1 %r571, label %f_b_133, label %f_e_135
f_b_133:
  %r572 = getelementptr inbounds i64, ptr %r567, i64 %r570
  %r573 = load i64, ptr %r572
  %r574 = inttoptr i64 %r573 to ptr
  store ptr %r574, ptr %r569
  %r575 = load ptr, ptr %r569
  %r576 = call ptr @bs_str_concat(ptr @.str_41, ptr %r575)
  call void @bs_cli_print(ptr %r576)
  br label %f_s_134
f_s_134:
  %r577 = add i64 %r570, 1
  store i64 %r577, ptr %r568
  br label %f_c_132
f_e_135:
  store i64 0, ptr %r561
  br label %if_x_131
if_e_130:
  br label %if_x_131
if_x_131:
  %r578 = load i64, ptr %r561
  store i64 %r578, ptr %r540
  br label %if_x_128
if_x_128:
  %r579 = load i64, ptr %r540
  %r580 = load ptr, ptr %r538
  call void @bs_dec_rc(ptr %r580)
  %r581 = load ptr, ptr %r534
  call void @bs_dec_rc(ptr %r581)
  %r582 = load ptr, ptr %r531
  call void @bs_dec_rc(ptr %r582)
  %r583 = load ptr, ptr %r528
  call void @bs_dec_rc(ptr %r583)
  %r584 = load ptr, ptr %r516
  call void @bs_dec_rc(ptr %r584)
  %r585 = load ptr, ptr %r513
  call void @bs_dec_rc(ptr %r585)
  %r586 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r586)
  %r587 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r587)
  %r588 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r588)
  %r589 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r589)
  ret i64 0
if_e_121:
  br label %if_x_122
if_x_122:
  %r590 = load i64, ptr %r510
  %r591 = load ptr, ptr %r271
  %r592 = call i8 @bs_str_eq(ptr %r591, ptr @.str_170)
  %r593 = icmp ne i8 %r592, 0
  store i64 0, ptr %r594
  br i1 %r593, label %if_t_136, label %if_e_137
if_t_136:
  %r595 = load ptr, ptr %r16
  %r596 = getelementptr inbounds i8, ptr %r595, i64 12
  %r597 = load i32, ptr %r596
  %r598 = zext i32 %r597 to i64
  %r599 = icmp sgt i64 %r598, 1
  store i64 0, ptr %r600
  br i1 %r599, label %if_t_139, label %if_e_140
if_t_139:
  %r601 = load ptr, ptr %r16
  %r602 = getelementptr inbounds i8, ptr %r601, i64 24
  %r603 = load ptr, ptr %r602
  %r604 = getelementptr inbounds i64, ptr %r603, i64 1
  %r605 = load i64, ptr %r604
  %r606 = inttoptr i64 %r605 to ptr
  %r607 = ptrtoint ptr %r606 to i64
  store i64 %r607, ptr %r600
  br label %if_x_141
if_e_140:
  %r608 = ptrtoint ptr @.str_4 to i64
  store i64 %r608, ptr %r600
  br label %if_x_141
if_x_141:
  %r609 = load i64, ptr %r600
  %r610 = inttoptr i64 %r609 to ptr
  store ptr %r610, ptr %r611
  call void @bs_inc_rc(ptr %r610)
  %r612 = load ptr, ptr %r3
  %r613 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r612)
  store ptr %r613, ptr %r614
  %r615 = load ptr, ptr %r3
  %r616 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r615)
  store ptr %r616, ptr %r617
  %r618 = load ptr, ptr %r614
  %r619 = load ptr, ptr %r617
  %r620 = load ptr, ptr %r611
  %r621 = call ptr @bs_fn_core_editor_bs_show_symbol_report(ptr %r618, ptr %r619, ptr %r620)
  store ptr %r621, ptr %r622
  %r623 = load i1, ptr %r4
  store i64 0, ptr %r624
  br i1 %r623, label %if_t_142, label %if_e_143
if_t_142:
  %r625 = load ptr, ptr %r622
  %r626 = call ptr @bs_json_escape(ptr %r625)
  store ptr %r626, ptr %r627
  %r628 = load ptr, ptr %r627
  %r629 = call ptr @bs_str_concat(ptr @.str_171, ptr %r628)
  %r630 = call ptr @bs_str_concat(ptr %r629, ptr @.str_126)
  call void @bs_cli_print(ptr %r630)
  %r631 = load ptr, ptr %r627
  call void @bs_dec_rc(ptr %r631)
  store i64 0, ptr %r624
  br label %if_x_144
if_e_143:
  %r632 = load ptr, ptr %r622
  call void @bs_cli_print(ptr %r632)
  store i64 0, ptr %r624
  br label %if_x_144
if_x_144:
  %r633 = load i64, ptr %r624
  %r634 = load ptr, ptr %r622
  call void @bs_dec_rc(ptr %r634)
  %r635 = load ptr, ptr %r617
  call void @bs_dec_rc(ptr %r635)
  %r636 = load ptr, ptr %r614
  call void @bs_dec_rc(ptr %r636)
  %r637 = load ptr, ptr %r611
  call void @bs_dec_rc(ptr %r637)
  %r638 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r638)
  %r639 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r639)
  %r640 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r640)
  %r641 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r641)
  ret i64 0
if_e_137:
  br label %if_x_138
if_x_138:
  %r642 = load i64, ptr %r594
  %r643 = load ptr, ptr %r271
  %r644 = call i8 @bs_str_eq(ptr %r643, ptr @.str_172)
  %r645 = icmp ne i8 %r644, 0
  store i64 0, ptr %r646
  br i1 %r645, label %if_t_145, label %if_e_146
if_t_145:
  %r647 = load ptr, ptr %r16
  %r648 = getelementptr inbounds i8, ptr %r647, i64 12
  %r649 = load i32, ptr %r648
  %r650 = zext i32 %r649 to i64
  %r651 = icmp sgt i64 %r650, 1
  store i64 0, ptr %r652
  br i1 %r651, label %if_t_148, label %if_e_149
if_t_148:
  %r653 = load ptr, ptr %r16
  %r654 = getelementptr inbounds i8, ptr %r653, i64 24
  %r655 = load ptr, ptr %r654
  %r656 = getelementptr inbounds i64, ptr %r655, i64 1
  %r657 = load i64, ptr %r656
  %r658 = inttoptr i64 %r657 to ptr
  %r659 = ptrtoint ptr %r658 to i64
  store i64 %r659, ptr %r652
  br label %if_x_150
if_e_149:
  %r660 = ptrtoint ptr @.str_4 to i64
  store i64 %r660, ptr %r652
  br label %if_x_150
if_x_150:
  %r661 = load i64, ptr %r652
  %r662 = inttoptr i64 %r661 to ptr
  store ptr %r662, ptr %r663
  call void @bs_inc_rc(ptr %r662)
  %r664 = load ptr, ptr %r3
  %r665 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r664)
  store ptr %r665, ptr %r666
  %r667 = load ptr, ptr %r666
  %r668 = load ptr, ptr %r663
  %r669 = call ptr @bs_fn_core_editor_bs_impact_symbol_report(ptr %r667, ptr %r668)
  store ptr %r669, ptr %r670
  %r671 = load i1, ptr %r4
  store i64 0, ptr %r672
  br i1 %r671, label %if_t_151, label %if_e_152
if_t_151:
  %r673 = load ptr, ptr %r670
  %r674 = call ptr @bs_json_escape(ptr %r673)
  store ptr %r674, ptr %r675
  %r676 = load ptr, ptr %r675
  %r677 = call ptr @bs_str_concat(ptr @.str_173, ptr %r676)
  %r678 = call ptr @bs_str_concat(ptr %r677, ptr @.str_126)
  call void @bs_cli_print(ptr %r678)
  %r679 = load ptr, ptr %r675
  call void @bs_dec_rc(ptr %r679)
  store i64 0, ptr %r672
  br label %if_x_153
if_e_152:
  %r680 = load ptr, ptr %r670
  call void @bs_cli_print(ptr %r680)
  store i64 0, ptr %r672
  br label %if_x_153
if_x_153:
  %r681 = load i64, ptr %r672
  %r682 = load ptr, ptr %r670
  call void @bs_dec_rc(ptr %r682)
  %r683 = load ptr, ptr %r666
  call void @bs_dec_rc(ptr %r683)
  %r684 = load ptr, ptr %r663
  call void @bs_dec_rc(ptr %r684)
  %r685 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r685)
  %r686 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r686)
  %r687 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r687)
  %r688 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r688)
  ret i64 0
if_e_146:
  br label %if_x_147
if_x_147:
  %r689 = load i64, ptr %r646
  %r690 = load ptr, ptr %r271
  %r691 = call i8 @bs_str_eq(ptr %r690, ptr @.str_116)
  %r692 = icmp ne i8 %r691, 0
  store i64 0, ptr %r693
  br i1 %r692, label %if_t_154, label %if_e_155
if_t_154:
  %r694 = load ptr, ptr %r16
  %r695 = getelementptr inbounds i8, ptr %r694, i64 12
  %r696 = load i32, ptr %r695
  %r697 = zext i32 %r696 to i64
  %r698 = icmp sgt i64 %r697, 1
  store i64 0, ptr %r699
  br i1 %r698, label %if_t_157, label %if_e_158
if_t_157:
  %r700 = load ptr, ptr %r16
  %r701 = getelementptr inbounds i8, ptr %r700, i64 24
  %r702 = load ptr, ptr %r701
  %r703 = getelementptr inbounds i64, ptr %r702, i64 1
  %r704 = load i64, ptr %r703
  %r705 = inttoptr i64 %r704 to ptr
  %r706 = ptrtoint ptr %r705 to i64
  store i64 %r706, ptr %r699
  br label %if_x_159
if_e_158:
  %r707 = ptrtoint ptr @.str_4 to i64
  store i64 %r707, ptr %r699
  br label %if_x_159
if_x_159:
  %r708 = load i64, ptr %r699
  %r709 = inttoptr i64 %r708 to ptr
  store ptr %r709, ptr %r710
  call void @bs_inc_rc(ptr %r709)
  %r711 = load ptr, ptr %r14
  %r712 = call i8 @bs_str_eq(ptr %r711, ptr @.str_4)
  %r713 = icmp eq i8 %r712, 0
  store i64 0, ptr %r714
  br i1 %r713, label %if_t_160, label %if_e_161
if_t_160:
  %r715 = load ptr, ptr %r14
  %r716 = ptrtoint ptr %r715 to i64
  store i64 %r716, ptr %r714
  br label %if_x_162
if_e_161:
  %r717 = load ptr, ptr %r13
  %r718 = call i8 @bs_str_eq(ptr %r717, ptr @.str_4)
  %r719 = icmp eq i8 %r718, 0
  store i64 0, ptr %r720
  br i1 %r719, label %if_t_163, label %if_e_164
if_t_163:
  %r721 = load ptr, ptr %r13
  %r722 = call ptr @bs_fs_read(ptr %r721)
  %r723 = getelementptr inbounds i8, ptr %r722, i64 16
  %r724 = load i64, ptr %r723
  %r725 = icmp eq i64 %r724, 0
  br i1 %r725, label %coal_fb_166, label %coal_ok_167
coal_fb_166:
  store ptr @.str_4, ptr %r726
  br label %coal_end_168
coal_ok_167:
  %r727 = getelementptr inbounds i8, ptr %r722, i64 24
  %r728 = load i64, ptr %r727
  %r729 = inttoptr i64 %r728 to ptr
  store ptr %r729, ptr %r726
  br label %coal_end_168
coal_end_168:
  %r730 = load ptr, ptr %r726
  %r731 = ptrtoint ptr %r730 to i64
  store i64 %r731, ptr %r720
  br label %if_x_165
if_e_164:
  %r732 = call ptr @bs_cli_read_stdin()
  %r733 = ptrtoint ptr %r732 to i64
  store i64 %r733, ptr %r720
  br label %if_x_165
if_x_165:
  %r734 = load i64, ptr %r720
  %r735 = inttoptr i64 %r734 to ptr
  %r736 = ptrtoint ptr %r735 to i64
  store i64 %r736, ptr %r714
  br label %if_x_162
if_x_162:
  %r737 = load i64, ptr %r714
  %r738 = inttoptr i64 %r737 to ptr
  store ptr %r738, ptr %r739
  call void @bs_inc_rc(ptr %r738)
  %r740 = load ptr, ptr %r710
  %r741 = call ptr @bs_str_concat(ptr @.str_174, ptr %r740)
  %r742 = call ptr @bs_str_concat(ptr %r741, ptr @.str_175)
  %r743 = load ptr, ptr %r739
  %r744 = call ptr @bs_str_concat(ptr %r742, ptr %r743)
  %r745 = call ptr @bs_str_concat(ptr %r744, ptr @.str_90)
  store ptr %r745, ptr %r746
  %r747 = load ptr, ptr %r3
  %r748 = load ptr, ptr %r746
  %r749 = load i1, ptr %r8
  %r750 = load i1, ptr %r4
  %r751 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r747, ptr %r748, i1 %r749, i1 false, i1 %r750)
  %r752 = load ptr, ptr %r739
  call void @bs_dec_rc(ptr %r752)
  %r753 = load ptr, ptr %r710
  call void @bs_dec_rc(ptr %r753)
  %r754 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r754)
  %r755 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r755)
  %r756 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r756)
  %r757 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r757)
  ret i64 %r751
if_e_155:
  br label %if_x_156
if_x_156:
  %r758 = load i64, ptr %r693
  %r759 = load ptr, ptr %r271
  %r760 = call i8 @bs_str_eq(ptr %r759, ptr @.str_117)
  %r761 = icmp ne i8 %r760, 0
  store i64 0, ptr %r762
  br i1 %r761, label %if_t_169, label %if_e_170
if_t_169:
  %r763 = load ptr, ptr %r16
  %r764 = getelementptr inbounds i8, ptr %r763, i64 12
  %r765 = load i32, ptr %r764
  %r766 = zext i32 %r765 to i64
  %r767 = icmp sgt i64 %r766, 1
  store i64 0, ptr %r768
  br i1 %r767, label %if_t_172, label %if_e_173
if_t_172:
  %r769 = load ptr, ptr %r16
  %r770 = getelementptr inbounds i8, ptr %r769, i64 24
  %r771 = load ptr, ptr %r770
  %r772 = getelementptr inbounds i64, ptr %r771, i64 1
  %r773 = load i64, ptr %r772
  %r774 = inttoptr i64 %r773 to ptr
  %r775 = ptrtoint ptr %r774 to i64
  store i64 %r775, ptr %r768
  br label %if_x_174
if_e_173:
  %r776 = ptrtoint ptr @.str_4 to i64
  store i64 %r776, ptr %r768
  br label %if_x_174
if_x_174:
  %r777 = load i64, ptr %r768
  %r778 = inttoptr i64 %r777 to ptr
  store ptr %r778, ptr %r779
  call void @bs_inc_rc(ptr %r778)
  %r780 = load ptr, ptr %r16
  %r781 = getelementptr inbounds i8, ptr %r780, i64 12
  %r782 = load i32, ptr %r781
  %r783 = zext i32 %r782 to i64
  %r784 = icmp sgt i64 %r783, 2
  store i64 0, ptr %r785
  br i1 %r784, label %if_t_175, label %if_e_176
if_t_175:
  %r786 = load ptr, ptr %r16
  %r787 = getelementptr inbounds i8, ptr %r786, i64 24
  %r788 = load ptr, ptr %r787
  %r789 = getelementptr inbounds i64, ptr %r788, i64 2
  %r790 = load i64, ptr %r789
  %r791 = inttoptr i64 %r790 to ptr
  %r792 = ptrtoint ptr %r791 to i64
  store i64 %r792, ptr %r785
  br label %if_x_177
if_e_176:
  %r793 = ptrtoint ptr @.str_4 to i64
  store i64 %r793, ptr %r785
  br label %if_x_177
if_x_177:
  %r794 = load i64, ptr %r785
  %r795 = inttoptr i64 %r794 to ptr
  store ptr %r795, ptr %r796
  call void @bs_inc_rc(ptr %r795)
  %r797 = load ptr, ptr %r779
  %r798 = call ptr @bs_str_concat(ptr @.str_176, ptr %r797)
  %r799 = call ptr @bs_str_concat(ptr %r798, ptr @.str_81)
  %r800 = load ptr, ptr %r796
  %r801 = call ptr @bs_str_concat(ptr %r799, ptr %r800)
  %r802 = call ptr @bs_str_concat(ptr %r801, ptr @.str_175)
  store ptr %r802, ptr %r803
  %r804 = load ptr, ptr %r3
  %r805 = load ptr, ptr %r803
  %r806 = load i1, ptr %r8
  %r807 = load i1, ptr %r4
  %r808 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r804, ptr %r805, i1 %r806, i1 false, i1 %r807)
  %r809 = load ptr, ptr %r796
  call void @bs_dec_rc(ptr %r809)
  %r810 = load ptr, ptr %r779
  call void @bs_dec_rc(ptr %r810)
  %r811 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r811)
  %r812 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r812)
  %r813 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r813)
  %r814 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r814)
  ret i64 %r808
if_e_170:
  br label %if_x_171
if_x_171:
  %r815 = load i64, ptr %r762
  %r816 = load ptr, ptr %r271
  %r817 = call i8 @bs_str_eq(ptr %r816, ptr @.str_118)
  %r818 = icmp ne i8 %r817, 0
  store i64 0, ptr %r819
  br i1 %r818, label %if_t_178, label %if_e_179
if_t_178:
  %r820 = load ptr, ptr %r16
  %r821 = getelementptr inbounds i8, ptr %r820, i64 12
  %r822 = load i32, ptr %r821
  %r823 = zext i32 %r822 to i64
  %r824 = icmp sgt i64 %r823, 1
  store i64 0, ptr %r825
  br i1 %r824, label %if_t_181, label %if_e_182
if_t_181:
  %r826 = load ptr, ptr %r16
  %r827 = getelementptr inbounds i8, ptr %r826, i64 24
  %r828 = load ptr, ptr %r827
  %r829 = getelementptr inbounds i64, ptr %r828, i64 1
  %r830 = load i64, ptr %r829
  %r831 = inttoptr i64 %r830 to ptr
  %r832 = ptrtoint ptr %r831 to i64
  store i64 %r832, ptr %r825
  br label %if_x_183
if_e_182:
  %r833 = ptrtoint ptr @.str_4 to i64
  store i64 %r833, ptr %r825
  br label %if_x_183
if_x_183:
  %r834 = load i64, ptr %r825
  %r835 = inttoptr i64 %r834 to ptr
  store ptr %r835, ptr %r836
  call void @bs_inc_rc(ptr %r835)
  %r837 = load ptr, ptr %r836
  %r838 = call ptr @bs_str_split(ptr %r837, ptr @.str_102)
  store ptr %r838, ptr %r839
  %r840 = load ptr, ptr %r839
  %r841 = getelementptr inbounds i8, ptr %r840, i64 12
  %r842 = load i32, ptr %r841
  %r843 = zext i32 %r842 to i64
  %r844 = icmp sge i64 %r843, 2
  store i64 0, ptr %r845
  br i1 %r844, label %if_t_184, label %if_e_185
if_t_184:
  %r846 = load ptr, ptr %r839
  %r847 = getelementptr inbounds i8, ptr %r846, i64 24
  %r848 = load ptr, ptr %r847
  %r849 = getelementptr inbounds i64, ptr %r848, i64 1
  %r850 = load i64, ptr %r849
  %r851 = inttoptr i64 %r850 to ptr
  %r852 = call ptr @bs_str_trim(ptr %r851)
  %r853 = ptrtoint ptr %r852 to i64
  store i64 %r853, ptr %r845
  br label %if_x_186
if_e_185:
  %r854 = load ptr, ptr %r836
  %r855 = ptrtoint ptr %r854 to i64
  store i64 %r855, ptr %r845
  br label %if_x_186
if_x_186:
  %r856 = load i64, ptr %r845
  %r857 = inttoptr i64 %r856 to ptr
  store ptr %r857, ptr %r858
  call void @bs_inc_rc(ptr %r857)
  %r859 = load ptr, ptr %r3
  %r860 = call ptr @bs_fn_boundaries_main_bs_load_summaries(ptr %r859)
  store ptr %r860, ptr %r861
  %r862 = load ptr, ptr %r861
  %r863 = load ptr, ptr %r858
  %r864 = call i64 @bs_fn_core_editor_bs_count_callers(ptr %r862, ptr %r863)
  store i64 %r864, ptr %r865
  %r866 = load i64, ptr %r865
  %r867 = icmp sgt i64 %r866, 0
  store i64 0, ptr %r868
  br i1 %r867, label %if_t_187, label %if_e_188
if_t_187:
  %r869 = load ptr, ptr %r836
  %r870 = call ptr @bs_str_concat(ptr @.str_177, ptr %r869)
  %r871 = call ptr @bs_str_concat(ptr %r870, ptr @.str_178)
  %r872 = load i64, ptr %r865
  %r873 = call ptr @bs_int_to_str(i64 %r872)
  %r874 = call ptr @bs_str_concat(ptr %r871, ptr %r873)
  %r875 = call ptr @bs_str_concat(ptr %r874, ptr @.str_179)
  call void @bs_cli_print(ptr %r875)
  %r876 = load ptr, ptr %r861
  call void @bs_dec_rc(ptr %r876)
  %r877 = load ptr, ptr %r858
  call void @bs_dec_rc(ptr %r877)
  %r878 = load ptr, ptr %r839
  call void @bs_dec_rc(ptr %r878)
  %r879 = load ptr, ptr %r836
  call void @bs_dec_rc(ptr %r879)
  %r880 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r880)
  %r881 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r881)
  %r882 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r882)
  %r883 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r883)
  ret i64 1
if_e_188:
  br label %if_x_189
if_x_189:
  %r884 = load i64, ptr %r868
  %r885 = load ptr, ptr %r836
  %r886 = call ptr @bs_str_concat(ptr @.str_180, ptr %r885)
  %r887 = call ptr @bs_str_concat(ptr %r886, ptr @.str_175)
  store ptr %r887, ptr %r888
  %r889 = load ptr, ptr %r3
  %r890 = load ptr, ptr %r888
  %r891 = load i1, ptr %r8
  %r892 = load i1, ptr %r4
  %r893 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r889, ptr %r890, i1 %r891, i1 false, i1 %r892)
  %r894 = load ptr, ptr %r861
  call void @bs_dec_rc(ptr %r894)
  %r895 = load ptr, ptr %r858
  call void @bs_dec_rc(ptr %r895)
  %r896 = load ptr, ptr %r839
  call void @bs_dec_rc(ptr %r896)
  %r897 = load ptr, ptr %r836
  call void @bs_dec_rc(ptr %r897)
  %r898 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r898)
  %r899 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r899)
  %r900 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r900)
  %r901 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r901)
  ret i64 %r893
if_e_179:
  br label %if_x_180
if_x_180:
  %r902 = load i64, ptr %r819
  %r903 = load ptr, ptr %r271
  %r904 = call i8 @bs_str_eq(ptr %r903, ptr @.str_181)
  %r905 = icmp ne i8 %r904, 0
  store i64 0, ptr %r906
  br i1 %r905, label %if_t_190, label %if_e_191
if_t_190:
  %r907 = load ptr, ptr %r13
  %r908 = call i8 @bs_str_eq(ptr %r907, ptr @.str_4)
  %r909 = icmp eq i8 %r908, 0
  store i64 0, ptr %r910
  br i1 %r909, label %if_t_193, label %if_e_194
if_t_193:
  %r911 = load ptr, ptr %r13
  %r912 = call ptr @bs_fs_read(ptr %r911)
  %r913 = getelementptr inbounds i8, ptr %r912, i64 16
  %r914 = load i64, ptr %r913
  %r915 = icmp eq i64 %r914, 0
  br i1 %r915, label %coal_fb_196, label %coal_ok_197
coal_fb_196:
  store ptr @.str_4, ptr %r916
  br label %coal_end_198
coal_ok_197:
  %r917 = getelementptr inbounds i8, ptr %r912, i64 24
  %r918 = load i64, ptr %r917
  %r919 = inttoptr i64 %r918 to ptr
  store ptr %r919, ptr %r916
  br label %coal_end_198
coal_end_198:
  %r920 = load ptr, ptr %r916
  %r921 = ptrtoint ptr %r920 to i64
  store i64 %r921, ptr %r910
  br label %if_x_195
if_e_194:
  %r922 = call ptr @bs_cli_read_stdin()
  %r923 = ptrtoint ptr %r922 to i64
  store i64 %r923, ptr %r910
  br label %if_x_195
if_x_195:
  %r924 = load i64, ptr %r910
  %r925 = inttoptr i64 %r924 to ptr
  store ptr %r925, ptr %r926
  call void @bs_inc_rc(ptr %r925)
  %r927 = load ptr, ptr %r3
  %r928 = load ptr, ptr %r926
  %r929 = load i1, ptr %r8
  %r930 = load i1, ptr %r9
  %r931 = load i1, ptr %r4
  %r932 = call i64 @bs_fn_boundaries_main_bs_cmd_apply(ptr %r927, ptr %r928, i1 %r929, i1 %r930, i1 %r931)
  %r933 = load ptr, ptr %r926
  call void @bs_dec_rc(ptr %r933)
  %r934 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r934)
  %r935 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r935)
  %r936 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r936)
  %r937 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r937)
  ret i64 %r932
if_e_191:
  br label %if_x_192
if_x_192:
  %r938 = load i64, ptr %r906
  %r939 = load ptr, ptr %r271
  %r940 = call i8 @bs_str_eq(ptr %r939, ptr @.str_182)
  %r941 = icmp ne i8 %r940, 0
  store i64 0, ptr %r942
  br i1 %r941, label %if_t_199, label %if_e_200
if_t_199:
  %r943 = load ptr, ptr %r3
  %r944 = call ptr @bs_fn_boundaries_main_bs_discover_bs_files_in(ptr %r943, ptr @.str_4)
  store ptr %r944, ptr %r945
  store i64 0, ptr %r946
  %r947 = load ptr, ptr %r945
  %r948 = getelementptr inbounds i8, ptr %r947, i64 12
  %r949 = load i32, ptr %r948
  %r950 = zext i32 %r949 to i64
  %r951 = getelementptr inbounds i8, ptr %r947, i64 24
  %r952 = load ptr, ptr %r951
  store i64 0, ptr %r953
  br label %f_c_202
f_c_202:
  %r955 = load i64, ptr %r953
  %r956 = icmp slt i64 %r955, %r950
  br i1 %r956, label %f_b_203, label %f_e_205
f_b_203:
  %r957 = getelementptr inbounds i64, ptr %r952, i64 %r955
  %r958 = load i64, ptr %r957
  %r959 = inttoptr i64 %r958 to ptr
  store ptr %r959, ptr %r954
  %r960 = load ptr, ptr %r3
  %r961 = load ptr, ptr %r954
  %r962 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r960, ptr %r961)
  store ptr %r962, ptr %r963
  %r964 = load ptr, ptr %r963
  %r965 = call ptr @bs_fs_read(ptr %r964)
  %r966 = getelementptr inbounds i8, ptr %r965, i64 16
  %r967 = load i64, ptr %r966
  %r968 = icmp eq i64 %r967, 0
  br i1 %r968, label %coal_fb_206, label %coal_ok_207
coal_fb_206:
  store ptr @.str_4, ptr %r969
  br label %coal_end_208
coal_ok_207:
  %r970 = getelementptr inbounds i8, ptr %r965, i64 24
  %r971 = load i64, ptr %r970
  %r972 = inttoptr i64 %r971 to ptr
  store ptr %r972, ptr %r969
  br label %coal_end_208
coal_end_208:
  %r973 = load ptr, ptr %r969
  store ptr %r973, ptr %r974
  call void @bs_inc_rc(ptr %r973)
  %r975 = load ptr, ptr %r974
  %r976 = call ptr @bs_fn_core_editor_bs_format_bs_source(ptr %r975)
  store ptr %r976, ptr %r977
  %r978 = load ptr, ptr %r977
  %r979 = load ptr, ptr %r974
  %r980 = call i8 @bs_str_eq(ptr %r978, ptr %r979)
  %r981 = icmp eq i8 %r980, 0
  store i64 0, ptr %r982
  br i1 %r981, label %if_t_209, label %if_e_210
if_t_209:
  %r983 = load i64, ptr %r946
  %r984 = add i64 %r983, 1
  store i64 %r984, ptr %r946
  %r985 = load i1, ptr %r10
  %r987 = xor i1 %r985, true
  store i64 0, ptr %r988
  br i1 %r987, label %if_t_212, label %if_e_213
if_t_212:
  %r989 = load ptr, ptr %r963
  %r990 = load ptr, ptr %r977
  %r991 = call ptr @bs_fs_write(ptr %r989, ptr %r990)
  store ptr %r991, ptr %r992
  %r993 = load ptr, ptr %r992
  call void @bs_dec_rc(ptr %r993)
  store i64 0, ptr %r988
  br label %if_x_214
if_e_213:
  br label %if_x_214
if_x_214:
  %r994 = load i64, ptr %r988
  store i64 %r994, ptr %r982
  br label %if_x_211
if_e_210:
  br label %if_x_211
if_x_211:
  %r995 = load i64, ptr %r982
  %r996 = load ptr, ptr %r977
  call void @bs_dec_rc(ptr %r996)
  %r997 = load ptr, ptr %r974
  call void @bs_dec_rc(ptr %r997)
  %r998 = load ptr, ptr %r963
  call void @bs_dec_rc(ptr %r998)
  br label %f_s_204
f_s_204:
  %r999 = add i64 %r955, 1
  store i64 %r999, ptr %r953
  br label %f_c_202
f_e_205:
  %r1001 = load i1, ptr %r10
  store i1 %r1001, ptr %r1000
  br i1 %r1001, label %sc_rhs_215, label %sc_end_216
sc_rhs_215:
  %r1002 = load i64, ptr %r946
  %r1003 = icmp sgt i64 %r1002, 0
  store i1 %r1003, ptr %r1000
  br label %sc_end_216
sc_end_216:
  %r1004 = load i1, ptr %r1000
  store i64 0, ptr %r1005
  br i1 %r1004, label %if_t_217, label %if_e_218
if_t_217:
  %r1006 = load i64, ptr %r946
  %r1007 = call ptr @bs_int_to_str(i64 %r1006)
  %r1008 = call ptr @bs_str_concat(ptr %r1007, ptr @.str_183)
  call void @bs_cli_print(ptr %r1008)
  %r1009 = load ptr, ptr %r945
  call void @bs_dec_rc(ptr %r1009)
  %r1010 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r1010)
  %r1011 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1011)
  %r1012 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r1012)
  %r1013 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1013)
  ret i64 1
if_e_218:
  br label %if_x_219
if_x_219:
  %r1014 = load i64, ptr %r1005
  %r1015 = load i64, ptr %r946
  %r1016 = call ptr @bs_int_to_str(i64 %r1015)
  %r1017 = call ptr @bs_str_concat(ptr @.str_184, ptr %r1016)
  %r1018 = call ptr @bs_str_concat(ptr %r1017, ptr @.str_185)
  call void @bs_cli_print(ptr %r1018)
  %r1019 = load ptr, ptr %r945
  call void @bs_dec_rc(ptr %r1019)
  %r1020 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r1020)
  %r1021 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1021)
  %r1022 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r1022)
  %r1023 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1023)
  ret i64 0
if_e_200:
  br label %if_x_201
if_x_201:
  %r1024 = load i64, ptr %r942
  %r1025 = load ptr, ptr %r271
  %r1026 = call i8 @bs_str_eq(ptr %r1025, ptr @.str_186)
  %r1027 = icmp ne i8 %r1026, 0
  store i64 0, ptr %r1028
  br i1 %r1027, label %if_t_220, label %if_e_221
if_t_220:
  %r1029 = load ptr, ptr %r3
  %r1030 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1029, ptr @.str_39)
  %r1031 = call ptr @bs_fs_read(ptr %r1030)
  %r1032 = getelementptr inbounds i8, ptr %r1031, i64 16
  %r1033 = load i64, ptr %r1032
  %r1034 = icmp eq i64 %r1033, 0
  br i1 %r1034, label %coal_fb_223, label %coal_ok_224
coal_fb_223:
  store ptr @.str_4, ptr %r1035
  br label %coal_end_225
coal_ok_224:
  %r1036 = getelementptr inbounds i8, ptr %r1031, i64 24
  %r1037 = load i64, ptr %r1036
  %r1038 = inttoptr i64 %r1037 to ptr
  store ptr %r1038, ptr %r1035
  br label %coal_end_225
coal_end_225:
  %r1039 = load ptr, ptr %r1035
  store ptr %r1039, ptr %r1040
  call void @bs_inc_rc(ptr %r1039)
  %r1041 = load ptr, ptr %r1040
  %r1042 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1041)
  store ptr %r1042, ptr %r1043
  %r1044 = load ptr, ptr %r3
  %r1045 = call ptr @bs_fn_boundaries_main_bs_load_asts(ptr %r1044)
  store ptr %r1045, ptr %r1046
  %r1047 = load ptr, ptr %r1043
  %r1048 = load ptr, ptr %r1046
  %r1049 = call ptr @bs_fn_core_check_bs_check_modules(ptr %r1047, ptr %r1048)
  store ptr %r1049, ptr %r1050
  %r1051 = load ptr, ptr %r1050
  %r1052 = getelementptr inbounds i8, ptr %r1051, i64 12
  %r1053 = load i32, ptr %r1052
  %r1054 = zext i32 %r1053 to i64
  %r1055 = icmp sgt i64 %r1054, 0
  store i64 0, ptr %r1056
  br i1 %r1055, label %if_t_226, label %if_e_227
if_t_226:
  %r1057 = load i1, ptr %r4
  store i64 0, ptr %r1058
  br i1 %r1057, label %if_t_229, label %if_e_230
if_t_229:
  %r1059 = load ptr, ptr %r1050
  %r1060 = getelementptr inbounds i8, ptr %r1059, i64 12
  %r1061 = load i32, ptr %r1060
  %r1062 = zext i32 %r1061 to i64
  %r1063 = call ptr @bs_int_to_str(i64 %r1062)
  %r1064 = call ptr @bs_str_concat(ptr @.str_187, ptr %r1063)
  %r1065 = call ptr @bs_str_concat(ptr %r1064, ptr @.str_94)
  call void @bs_cli_print(ptr %r1065)
  store i64 0, ptr %r1058
  br label %if_x_231
if_e_230:
  %r1066 = load ptr, ptr %r1050
  %r1067 = getelementptr inbounds i8, ptr %r1066, i64 12
  %r1068 = load i32, ptr %r1067
  %r1069 = zext i32 %r1068 to i64
  %r1070 = getelementptr inbounds i8, ptr %r1066, i64 24
  %r1071 = load ptr, ptr %r1070
  store i64 0, ptr %r1072
  br label %f_c_232
f_c_232:
  %r1074 = load i64, ptr %r1072
  %r1075 = icmp slt i64 %r1074, %r1069
  br i1 %r1075, label %f_b_233, label %f_e_235
f_b_233:
  %r1076 = getelementptr inbounds i64, ptr %r1071, i64 %r1074
  %r1077 = load i64, ptr %r1076
  %r1078 = inttoptr i64 %r1077 to ptr
  store ptr %r1078, ptr %r1073
  %r1079 = load ptr, ptr %r1073
  %r1080 = call ptr @bs_str_concat(ptr @.str_41, ptr %r1079)
  call void @bs_cli_print(ptr %r1080)
  br label %f_s_234
f_s_234:
  %r1081 = add i64 %r1074, 1
  store i64 %r1081, ptr %r1072
  br label %f_c_232
f_e_235:
  store i64 0, ptr %r1058
  br label %if_x_231
if_x_231:
  %r1082 = load i64, ptr %r1058
  %r1083 = load ptr, ptr %r1050
  call void @bs_dec_rc(ptr %r1083)
  %r1084 = load ptr, ptr %r1046
  call void @bs_dec_rc(ptr %r1084)
  %r1085 = load ptr, ptr %r1043
  call void @bs_dec_rc(ptr %r1085)
  %r1086 = load ptr, ptr %r1040
  call void @bs_dec_rc(ptr %r1086)
  %r1087 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r1087)
  %r1088 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1088)
  %r1089 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r1089)
  %r1090 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1090)
  ret i64 1
if_e_227:
  br label %if_x_228
if_x_228:
  %r1091 = load i64, ptr %r1056
  %r1092 = load ptr, ptr %r1046
  %r1093 = getelementptr inbounds i8, ptr %r1092, i64 12
  %r1094 = load i32, ptr %r1093
  %r1095 = zext i32 %r1094 to i64
  store i64 %r1095, ptr %r1096
  %r1097 = load i1, ptr %r4
  store i64 0, ptr %r1098
  br i1 %r1097, label %if_t_236, label %if_e_237
if_t_236:
  %r1099 = load i64, ptr %r1096
  %r1100 = call ptr @bs_int_to_str(i64 %r1099)
  %r1101 = call ptr @bs_str_concat(ptr @.str_188, ptr %r1100)
  %r1102 = call ptr @bs_str_concat(ptr %r1101, ptr @.str_189)
  call void @bs_cli_print(ptr %r1102)
  store i64 0, ptr %r1098
  br label %if_x_238
if_e_237:
  %r1103 = load i64, ptr %r1096
  %r1104 = call ptr @bs_int_to_str(i64 %r1103)
  %r1105 = call ptr @bs_str_concat(ptr @.str_190, ptr %r1104)
  %r1106 = call ptr @bs_str_concat(ptr %r1105, ptr @.str_191)
  call void @bs_cli_print(ptr %r1106)
  store i64 0, ptr %r1098
  br label %if_x_238
if_x_238:
  %r1107 = load i64, ptr %r1098
  %r1108 = load ptr, ptr %r1050
  call void @bs_dec_rc(ptr %r1108)
  %r1109 = load ptr, ptr %r1046
  call void @bs_dec_rc(ptr %r1109)
  %r1110 = load ptr, ptr %r1043
  call void @bs_dec_rc(ptr %r1110)
  %r1111 = load ptr, ptr %r1040
  call void @bs_dec_rc(ptr %r1111)
  %r1112 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r1112)
  %r1113 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1113)
  %r1114 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r1114)
  %r1115 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1115)
  ret i64 0
if_e_221:
  br label %if_x_222
if_x_222:
  %r1116 = load i64, ptr %r1028
  %r1117 = load ptr, ptr %r271
  %r1118 = call i8 @bs_str_eq(ptr %r1117, ptr @.str_192)
  %r1119 = icmp ne i8 %r1118, 0
  store i64 0, ptr %r1120
  br i1 %r1119, label %if_t_239, label %if_e_240
if_t_239:
  %r1121 = load ptr, ptr %r16
  %r1122 = getelementptr inbounds i8, ptr %r1121, i64 12
  %r1123 = load i32, ptr %r1122
  %r1124 = zext i32 %r1123 to i64
  %r1125 = icmp sgt i64 %r1124, 1
  store i64 0, ptr %r1126
  br i1 %r1125, label %if_t_242, label %if_e_243
if_t_242:
  %r1127 = load ptr, ptr %r16
  %r1128 = getelementptr inbounds i8, ptr %r1127, i64 24
  %r1129 = load ptr, ptr %r1128
  %r1130 = getelementptr inbounds i64, ptr %r1129, i64 1
  %r1131 = load i64, ptr %r1130
  %r1132 = inttoptr i64 %r1131 to ptr
  %r1133 = ptrtoint ptr %r1132 to i64
  store i64 %r1133, ptr %r1126
  br label %if_x_244
if_e_243:
  %r1134 = ptrtoint ptr @.str_4 to i64
  store i64 %r1134, ptr %r1126
  br label %if_x_244
if_x_244:
  %r1135 = load i64, ptr %r1126
  %r1136 = inttoptr i64 %r1135 to ptr
  store ptr %r1136, ptr %r1137
  call void @bs_inc_rc(ptr %r1136)
  %r1138 = load ptr, ptr %r3
  %r1139 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1138, ptr @.str_193)
  store ptr %r1139, ptr %r1140
  %r1141 = load ptr, ptr %r1140
  %r1142 = call ptr @bs_fs_read_bytes(ptr %r1141)
  %r1143 = getelementptr inbounds i8, ptr %r1142, i64 16
  %r1144 = load i64, ptr %r1143
  %r1145 = icmp eq i64 %r1144, 0
  br i1 %r1145, label %coal_fb_245, label %coal_ok_246
coal_fb_245:
  %r1147 = trunc i64 0 to i32
  %r1148 = call ptr @bs_alloc(i32 2, i32 %r1147, i64 0)
  store ptr %r1148, ptr %r1146
  br label %coal_end_247
coal_ok_246:
  %r1149 = getelementptr inbounds i8, ptr %r1142, i64 24
  %r1150 = load i64, ptr %r1149
  %r1151 = inttoptr i64 %r1150 to ptr
  store ptr %r1151, ptr %r1146
  br label %coal_end_247
coal_end_247:
  %r1152 = load ptr, ptr %r1146
  store ptr %r1152, ptr %r1153
  call void @bs_inc_rc(ptr %r1152)
  %r1154 = load ptr, ptr %r1153
  %r1155 = getelementptr inbounds i8, ptr %r1154, i64 12
  %r1156 = load i32, ptr %r1155
  %r1157 = zext i32 %r1156 to i64
  %r1158 = icmp slt i64 %r1157, 4
  store i64 0, ptr %r1159
  br i1 %r1158, label %if_t_248, label %if_e_249
if_t_248:
  %r1160 = load ptr, ptr %r3
  %r1161 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r1160)
  store ptr %r1161, ptr %r1162
  %r1163 = load ptr, ptr %r1162
  %r1164 = call ptr @bs_fn_core_bsc_index_bs_build_index_bsc(ptr %r1163)
  store ptr %r1164, ptr %r1153
  %r1165 = load ptr, ptr %r3
  %r1166 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1165, ptr @.str_6)
  %r1167 = call ptr @bs_fs_mkdir(ptr %r1166)
  store ptr %r1167, ptr %r1168
  %r1169 = load ptr, ptr %r1140
  %r1170 = load ptr, ptr %r1153
  %r1171 = call ptr @bs_fs_write_bytes(ptr %r1169, ptr %r1170)
  store ptr %r1171, ptr %r1172
  %r1173 = load ptr, ptr %r1172
  call void @bs_dec_rc(ptr %r1173)
  %r1174 = load ptr, ptr %r1168
  call void @bs_dec_rc(ptr %r1174)
  %r1175 = load ptr, ptr %r1162
  call void @bs_dec_rc(ptr %r1175)
  store i64 0, ptr %r1159
  br label %if_x_250
if_e_249:
  br label %if_x_250
if_x_250:
  %r1176 = load i64, ptr %r1159
  %r1177 = load ptr, ptr %r1153
  %r1178 = load ptr, ptr %r1137
  %r1179 = call ptr @bs_fn_core_bsc_index_bs_search_index_bsc(ptr %r1177, ptr %r1178)
  store ptr %r1179, ptr %r1180
  %r1181 = load ptr, ptr %r1180
  %r1182 = getelementptr inbounds i8, ptr %r1181, i64 12
  %r1183 = load i32, ptr %r1182
  %r1184 = zext i32 %r1183 to i64
  store i64 %r1184, ptr %r1185
  %r1186 = load ptr, ptr %r1153
  %r1187 = getelementptr inbounds i8, ptr %r1186, i64 12
  %r1188 = load i32, ptr %r1187
  %r1189 = zext i32 %r1188 to i64
  store i64 %r1189, ptr %r1190
  %r1191 = load i1, ptr %r4
  store i64 0, ptr %r1192
  br i1 %r1191, label %if_t_251, label %if_e_252
if_t_251:
  %r1193 = load ptr, ptr %r1180
  %r1194 = call ptr @bs_list_join(ptr %r1193, ptr @.str_90)
  %r1195 = call ptr @bs_json_escape(ptr %r1194)
  store ptr %r1195, ptr %r1196
  %r1197 = load i64, ptr %r1185
  %r1198 = call ptr @bs_int_to_str(i64 %r1197)
  %r1199 = call ptr @bs_str_concat(ptr @.str_194, ptr %r1198)
  %r1200 = call ptr @bs_str_concat(ptr %r1199, ptr @.str_195)
  %r1201 = load i64, ptr %r1190
  %r1202 = call ptr @bs_int_to_str(i64 %r1201)
  %r1203 = call ptr @bs_str_concat(ptr %r1200, ptr %r1202)
  %r1204 = call ptr @bs_str_concat(ptr %r1203, ptr @.str_196)
  %r1205 = load ptr, ptr %r1196
  %r1206 = call ptr @bs_str_concat(ptr %r1204, ptr %r1205)
  %r1207 = call ptr @bs_str_concat(ptr %r1206, ptr @.str_126)
  call void @bs_cli_print(ptr %r1207)
  %r1208 = load ptr, ptr %r1196
  call void @bs_dec_rc(ptr %r1208)
  store i64 0, ptr %r1192
  br label %if_x_253
if_e_252:
  %r1209 = load ptr, ptr %r1137
  %r1210 = call ptr @bs_str_concat(ptr @.str_197, ptr %r1209)
  %r1211 = call ptr @bs_str_concat(ptr %r1210, ptr @.str_198)
  %r1212 = load i64, ptr %r1185
  %r1213 = call ptr @bs_int_to_str(i64 %r1212)
  %r1214 = call ptr @bs_str_concat(ptr %r1211, ptr %r1213)
  %r1215 = call ptr @bs_str_concat(ptr %r1214, ptr @.str_199)
  %r1216 = load i64, ptr %r1190
  %r1217 = call ptr @bs_int_to_str(i64 %r1216)
  %r1218 = call ptr @bs_str_concat(ptr %r1215, ptr %r1217)
  %r1219 = call ptr @bs_str_concat(ptr %r1218, ptr @.str_200)
  call void @bs_cli_print(ptr %r1219)
  %r1220 = load ptr, ptr %r1180
  %r1221 = getelementptr inbounds i8, ptr %r1220, i64 12
  %r1222 = load i32, ptr %r1221
  %r1223 = zext i32 %r1222 to i64
  %r1224 = getelementptr inbounds i8, ptr %r1220, i64 24
  %r1225 = load ptr, ptr %r1224
  store i64 0, ptr %r1226
  br label %f_c_254
f_c_254:
  %r1228 = load i64, ptr %r1226
  %r1229 = icmp slt i64 %r1228, %r1223
  br i1 %r1229, label %f_b_255, label %f_e_257
f_b_255:
  %r1230 = getelementptr inbounds i64, ptr %r1225, i64 %r1228
  %r1231 = load i64, ptr %r1230
  %r1232 = inttoptr i64 %r1231 to ptr
  store ptr %r1232, ptr %r1227
  %r1233 = load ptr, ptr %r1227
  %r1234 = call ptr @bs_str_concat(ptr @.str_201, ptr %r1233)
  call void @bs_cli_print(ptr %r1234)
  br label %f_s_256
f_s_256:
  %r1235 = add i64 %r1228, 1
  store i64 %r1235, ptr %r1226
  br label %f_c_254
f_e_257:
  store i64 0, ptr %r1192
  br label %if_x_253
if_x_253:
  %r1236 = load i64, ptr %r1192
  %r1237 = load ptr, ptr %r1180
  call void @bs_dec_rc(ptr %r1237)
  %r1238 = load ptr, ptr %r1153
  call void @bs_dec_rc(ptr %r1238)
  %r1239 = load ptr, ptr %r1140
  call void @bs_dec_rc(ptr %r1239)
  %r1240 = load ptr, ptr %r1137
  call void @bs_dec_rc(ptr %r1240)
  %r1241 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r1241)
  %r1242 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1242)
  %r1243 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r1243)
  %r1244 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1244)
  ret i64 0
if_e_240:
  br label %if_x_241
if_x_241:
  %r1245 = load i64, ptr %r1120
  %r1246 = load ptr, ptr %r271
  %r1247 = call i8 @bs_str_eq(ptr %r1246, ptr @.str_202)
  %r1248 = icmp ne i8 %r1247, 0
  store i64 0, ptr %r1249
  br i1 %r1248, label %if_t_258, label %if_e_259
if_t_258:
  %r1250 = load ptr, ptr %r3
  %r1251 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1250, ptr @.str_39)
  %r1252 = call ptr @bs_fs_read(ptr %r1251)
  %r1253 = getelementptr inbounds i8, ptr %r1252, i64 16
  %r1254 = load i64, ptr %r1253
  %r1255 = icmp eq i64 %r1254, 0
  br i1 %r1255, label %coal_fb_261, label %coal_ok_262
coal_fb_261:
  store ptr @.str_4, ptr %r1256
  br label %coal_end_263
coal_ok_262:
  %r1257 = getelementptr inbounds i8, ptr %r1252, i64 24
  %r1258 = load i64, ptr %r1257
  %r1259 = inttoptr i64 %r1258 to ptr
  store ptr %r1259, ptr %r1256
  br label %coal_end_263
coal_end_263:
  %r1260 = load ptr, ptr %r1256
  store ptr %r1260, ptr %r1261
  call void @bs_inc_rc(ptr %r1260)
  %r1262 = load ptr, ptr %r1261
  %r1263 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1262)
  store ptr %r1263, ptr %r1264
  %r1265 = load ptr, ptr %r16
  %r1266 = getelementptr inbounds i8, ptr %r1265, i64 12
  %r1267 = load i32, ptr %r1266
  %r1268 = zext i32 %r1267 to i64
  %r1269 = icmp sgt i64 %r1268, 1
  store i64 0, ptr %r1270
  br i1 %r1269, label %if_t_264, label %if_e_265
if_t_264:
  %r1271 = load ptr, ptr %r16
  %r1272 = getelementptr inbounds i8, ptr %r1271, i64 24
  %r1273 = load ptr, ptr %r1272
  %r1274 = getelementptr inbounds i64, ptr %r1273, i64 1
  %r1275 = load i64, ptr %r1274
  %r1276 = inttoptr i64 %r1275 to ptr
  %r1277 = ptrtoint ptr %r1276 to i64
  store i64 %r1277, ptr %r1270
  br label %if_x_266
if_e_265:
  %r1278 = load ptr, ptr %r3
  %r1279 = load ptr, ptr %r1264
  %r1280 = getelementptr inbounds i8, ptr %r1279, i64 16
  %r1281 = load ptr, ptr %r1280
  %r1282 = call ptr @bs_str_concat(ptr @.str_121, ptr %r1281)
  %r1283 = call ptr @bs_str_concat(ptr %r1282, ptr @.str_203)
  %r1284 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1278, ptr %r1283)
  %r1285 = ptrtoint ptr %r1284 to i64
  store i64 %r1285, ptr %r1270
  br label %if_x_266
if_x_266:
  %r1286 = load i64, ptr %r1270
  %r1287 = inttoptr i64 %r1286 to ptr
  store ptr %r1287, ptr %r1288
  call void @bs_inc_rc(ptr %r1287)
  %r1289 = load ptr, ptr %r3
  %r1290 = call ptr @bs_fn_boundaries_main_bs_load_sources_map(ptr %r1289)
  store ptr %r1290, ptr %r1291
  %r1292 = load ptr, ptr %r1261
  %r1293 = call i8 @bs_str_eq(ptr %r1292, ptr @.str_4)
  %r1294 = icmp eq i8 %r1293, 0
  store i64 0, ptr %r1295
  br i1 %r1294, label %if_t_267, label %if_e_268
if_t_267:
  %r1296 = load ptr, ptr %r1291
  %r1297 = load ptr, ptr %r1261
  call void @bs_inc_rc(ptr %r1297)
  %r1298 = ptrtoint ptr %r1297 to i64
  %r1299 = call ptr @bs_map_set(ptr %r1296, ptr @.str_39, i64 %r1298)
  store ptr %r1299, ptr %r1291
  store i64 0, ptr %r1295
  br label %if_x_269
if_e_268:
  br label %if_x_269
if_x_269:
  %r1300 = load i64, ptr %r1295
  store i64 0, ptr %r1301
  %r1302 = load ptr, ptr %r1291
  %r1303 = call ptr @bs_map_keys(ptr %r1302)
  %r1304 = getelementptr inbounds i8, ptr %r1303, i64 12
  %r1305 = load i32, ptr %r1304
  %r1306 = zext i32 %r1305 to i64
  %r1307 = getelementptr inbounds i8, ptr %r1303, i64 24
  %r1308 = load ptr, ptr %r1307
  store i64 0, ptr %r1309
  br label %f_c_270
f_c_270:
  %r1311 = load i64, ptr %r1309
  %r1312 = icmp slt i64 %r1311, %r1306
  br i1 %r1312, label %f_b_271, label %f_e_273
f_b_271:
  %r1313 = getelementptr inbounds i64, ptr %r1308, i64 %r1311
  %r1314 = load i64, ptr %r1313
  %r1315 = inttoptr i64 %r1314 to ptr
  store ptr %r1315, ptr %r1310
  %r1316 = load ptr, ptr %r1291
  %r1317 = load ptr, ptr %r1310
  %r1318 = call ptr @bs_map_get(ptr %r1316, ptr %r1317)
  %r1319 = getelementptr inbounds i8, ptr %r1318, i64 16
  %r1320 = load i64, ptr %r1319
  %r1321 = icmp eq i64 %r1320, 0
  br i1 %r1321, label %coal_fb_274, label %coal_ok_275
coal_fb_274:
  store ptr @.str_4, ptr %r1322
  br label %coal_end_276
coal_ok_275:
  %r1323 = getelementptr inbounds i8, ptr %r1318, i64 24
  %r1324 = load i64, ptr %r1323
  %r1325 = inttoptr i64 %r1324 to ptr
  store ptr %r1325, ptr %r1322
  br label %coal_end_276
coal_end_276:
  %r1326 = load ptr, ptr %r1322
  store ptr %r1326, ptr %r1327
  call void @bs_inc_rc(ptr %r1326)
  %r1328 = load i64, ptr %r1301
  %r1329 = load ptr, ptr %r1327
  %r1330 = getelementptr inbounds i8, ptr %r1329, i64 12
  %r1331 = load i32, ptr %r1330
  %r1332 = zext i32 %r1331 to i64
  %r1333 = add i64 %r1328, %r1332
  store i64 %r1333, ptr %r1301
  %r1334 = load ptr, ptr %r1327
  call void @bs_dec_rc(ptr %r1334)
  br label %f_s_272
f_s_272:
  %r1335 = add i64 %r1311, 1
  store i64 %r1335, ptr %r1309
  br label %f_c_270
f_e_273:
  %r1336 = load ptr, ptr %r1291
  %r1337 = call ptr @bs_fn_core_bsc_index_bs_pack_project_bspkg(ptr %r1336)
  store ptr %r1337, ptr %r1338
  %r1339 = load ptr, ptr %r3
  %r1340 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1339, ptr @.str_7)
  %r1341 = call ptr @bs_fs_mkdir(ptr %r1340)
  store ptr %r1341, ptr %r1342
  %r1343 = load ptr, ptr %r1288
  %r1344 = load ptr, ptr %r1338
  %r1345 = call ptr @bs_fs_write_bytes(ptr %r1343, ptr %r1344)
  store ptr %r1345, ptr %r1346
  %r1347 = load ptr, ptr %r1338
  %r1348 = getelementptr inbounds i8, ptr %r1347, i64 12
  %r1349 = load i32, ptr %r1348
  %r1350 = zext i32 %r1349 to i64
  store i64 %r1350, ptr %r1351
  %r1352 = load ptr, ptr %r1291
  %r1353 = call i64 @bs_map_len(ptr %r1352)
  store i64 %r1353, ptr %r1354
  %r1355 = load i64, ptr %r1301
  %r1356 = icmp sgt i64 %r1355, 0
  store i64 0, ptr %r1357
  br i1 %r1356, label %if_t_277, label %if_e_278
if_t_277:
  %r1358 = load i64, ptr %r1351
  %r1359 = mul i64 %r1358, 100
  %r1360 = load i64, ptr %r1301
  %r1361 = sdiv i64 %r1359, %r1360
  store i64 %r1361, ptr %r1357
  br label %if_x_279
if_e_278:
  store i64 100, ptr %r1357
  br label %if_x_279
if_x_279:
  %r1362 = load i64, ptr %r1357
  store i64 %r1362, ptr %r1363
  %r1364 = load i64, ptr %r1354
  %r1365 = call ptr @bs_int_to_str(i64 %r1364)
  %r1366 = call ptr @bs_str_concat(ptr @.str_204, ptr %r1365)
  %r1367 = call ptr @bs_str_concat(ptr %r1366, ptr @.str_205)
  %r1368 = load ptr, ptr %r1288
  %r1369 = call ptr @bs_str_concat(ptr %r1367, ptr %r1368)
  %r1370 = call ptr @bs_str_concat(ptr %r1369, ptr @.str_96)
  %r1371 = load i64, ptr %r1301
  %r1372 = call ptr @bs_int_to_str(i64 %r1371)
  %r1373 = call ptr @bs_str_concat(ptr %r1370, ptr %r1372)
  %r1374 = call ptr @bs_str_concat(ptr %r1373, ptr @.str_206)
  %r1375 = load i64, ptr %r1351
  %r1376 = call ptr @bs_int_to_str(i64 %r1375)
  %r1377 = call ptr @bs_str_concat(ptr %r1374, ptr %r1376)
  %r1378 = call ptr @bs_str_concat(ptr %r1377, ptr @.str_207)
  %r1379 = load i64, ptr %r1363
  %r1380 = call ptr @bs_int_to_str(i64 %r1379)
  %r1381 = call ptr @bs_str_concat(ptr %r1378, ptr %r1380)
  %r1382 = call ptr @bs_str_concat(ptr %r1381, ptr @.str_208)
  call void @bs_cli_print(ptr %r1382)
  %r1383 = load ptr, ptr %r1346
  call void @bs_dec_rc(ptr %r1383)
  %r1384 = load ptr, ptr %r1342
  call void @bs_dec_rc(ptr %r1384)
  %r1385 = load ptr, ptr %r1338
  call void @bs_dec_rc(ptr %r1385)
  %r1386 = load ptr, ptr %r1291
  call void @bs_dec_rc(ptr %r1386)
  %r1387 = load ptr, ptr %r1288
  call void @bs_dec_rc(ptr %r1387)
  %r1388 = load ptr, ptr %r1264
  call void @bs_dec_rc(ptr %r1388)
  %r1389 = load ptr, ptr %r1261
  call void @bs_dec_rc(ptr %r1389)
  %r1390 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r1390)
  %r1391 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1391)
  %r1392 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r1392)
  %r1393 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1393)
  ret i64 0
if_e_259:
  br label %if_x_260
if_x_260:
  %r1394 = load i64, ptr %r1249
  %r1395 = load ptr, ptr %r271
  %r1396 = call i8 @bs_str_eq(ptr %r1395, ptr @.str_209)
  %r1397 = icmp ne i8 %r1396, 0
  store i64 0, ptr %r1398
  br i1 %r1397, label %if_t_280, label %if_e_281
if_t_280:
  %r1399 = load ptr, ptr %r16
  %r1400 = getelementptr inbounds i8, ptr %r1399, i64 12
  %r1401 = load i32, ptr %r1400
  %r1402 = zext i32 %r1401 to i64
  %r1403 = icmp sgt i64 %r1402, 1
  store i64 0, ptr %r1404
  br i1 %r1403, label %if_t_283, label %if_e_284
if_t_283:
  %r1405 = load ptr, ptr %r16
  %r1406 = getelementptr inbounds i8, ptr %r1405, i64 24
  %r1407 = load ptr, ptr %r1406
  %r1408 = getelementptr inbounds i64, ptr %r1407, i64 1
  %r1409 = load i64, ptr %r1408
  %r1410 = inttoptr i64 %r1409 to ptr
  %r1411 = ptrtoint ptr %r1410 to i64
  store i64 %r1411, ptr %r1404
  br label %if_x_285
if_e_284:
  %r1412 = ptrtoint ptr @.str_4 to i64
  store i64 %r1412, ptr %r1404
  br label %if_x_285
if_x_285:
  %r1413 = load i64, ptr %r1404
  %r1414 = inttoptr i64 %r1413 to ptr
  store ptr %r1414, ptr %r1415
  call void @bs_inc_rc(ptr %r1414)
  %r1416 = load ptr, ptr %r16
  %r1417 = getelementptr inbounds i8, ptr %r1416, i64 12
  %r1418 = load i32, ptr %r1417
  %r1419 = zext i32 %r1418 to i64
  %r1420 = icmp sgt i64 %r1419, 2
  store i64 0, ptr %r1421
  br i1 %r1420, label %if_t_286, label %if_e_287
if_t_286:
  %r1422 = load ptr, ptr %r16
  %r1423 = getelementptr inbounds i8, ptr %r1422, i64 24
  %r1424 = load ptr, ptr %r1423
  %r1425 = getelementptr inbounds i64, ptr %r1424, i64 2
  %r1426 = load i64, ptr %r1425
  %r1427 = inttoptr i64 %r1426 to ptr
  %r1428 = ptrtoint ptr %r1427 to i64
  store i64 %r1428, ptr %r1421
  br label %if_x_288
if_e_287:
  %r1429 = load ptr, ptr %r3
  %r1430 = ptrtoint ptr %r1429 to i64
  store i64 %r1430, ptr %r1421
  br label %if_x_288
if_x_288:
  %r1431 = load i64, ptr %r1421
  %r1432 = inttoptr i64 %r1431 to ptr
  store ptr %r1432, ptr %r1433
  call void @bs_inc_rc(ptr %r1432)
  %r1434 = load ptr, ptr %r1415
  %r1435 = call ptr @bs_fs_read_bytes(ptr %r1434)
  %r1436 = getelementptr inbounds i8, ptr %r1435, i64 16
  %r1437 = load i64, ptr %r1436
  %r1438 = icmp eq i64 %r1437, 0
  br i1 %r1438, label %coal_fb_289, label %coal_ok_290
coal_fb_289:
  %r1440 = trunc i64 0 to i32
  %r1441 = call ptr @bs_alloc(i32 2, i32 %r1440, i64 0)
  store ptr %r1441, ptr %r1439
  br label %coal_end_291
coal_ok_290:
  %r1442 = getelementptr inbounds i8, ptr %r1435, i64 24
  %r1443 = load i64, ptr %r1442
  %r1444 = inttoptr i64 %r1443 to ptr
  store ptr %r1444, ptr %r1439
  br label %coal_end_291
coal_end_291:
  %r1445 = load ptr, ptr %r1439
  store ptr %r1445, ptr %r1446
  call void @bs_inc_rc(ptr %r1445)
  %r1447 = load ptr, ptr %r1446
  %r1448 = call ptr @bs_fn_core_bsc_index_bs_unpack_project_bspkg(ptr %r1447)
  store ptr %r1448, ptr %r1449
  %r1450 = load ptr, ptr %r1449
  %r1451 = call ptr @bs_map_keys(ptr %r1450)
  store ptr %r1451, ptr %r1452
  %r1453 = load ptr, ptr %r1452
  %r1454 = getelementptr inbounds i8, ptr %r1453, i64 12
  %r1455 = load i32, ptr %r1454
  %r1456 = zext i32 %r1455 to i64
  %r1457 = getelementptr inbounds i8, ptr %r1453, i64 24
  %r1458 = load ptr, ptr %r1457
  store i64 0, ptr %r1459
  br label %f_c_292
f_c_292:
  %r1461 = load i64, ptr %r1459
  %r1462 = icmp slt i64 %r1461, %r1456
  br i1 %r1462, label %f_b_293, label %f_e_295
f_b_293:
  %r1463 = getelementptr inbounds i64, ptr %r1458, i64 %r1461
  %r1464 = load i64, ptr %r1463
  %r1465 = inttoptr i64 %r1464 to ptr
  store ptr %r1465, ptr %r1460
  %r1466 = load ptr, ptr %r1449
  %r1467 = load ptr, ptr %r1460
  %r1468 = call ptr @bs_map_get(ptr %r1466, ptr %r1467)
  %r1469 = getelementptr inbounds i8, ptr %r1468, i64 16
  %r1470 = load i64, ptr %r1469
  %r1471 = icmp eq i64 %r1470, 0
  br i1 %r1471, label %coal_fb_296, label %coal_ok_297
coal_fb_296:
  store ptr @.str_4, ptr %r1472
  br label %coal_end_298
coal_ok_297:
  %r1473 = getelementptr inbounds i8, ptr %r1468, i64 24
  %r1474 = load i64, ptr %r1473
  %r1475 = inttoptr i64 %r1474 to ptr
  store ptr %r1475, ptr %r1472
  br label %coal_end_298
coal_end_298:
  %r1476 = load ptr, ptr %r1472
  store ptr %r1476, ptr %r1477
  call void @bs_inc_rc(ptr %r1476)
  %r1478 = load ptr, ptr %r1433
  %r1479 = load ptr, ptr %r1460
  %r1480 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1478, ptr %r1479)
  %r1481 = load ptr, ptr %r1477
  %r1482 = call ptr @bs_fs_write(ptr %r1480, ptr %r1481)
  store ptr %r1482, ptr %r1483
  %r1484 = load ptr, ptr %r1483
  call void @bs_dec_rc(ptr %r1484)
  %r1485 = load ptr, ptr %r1477
  call void @bs_dec_rc(ptr %r1485)
  br label %f_s_294
f_s_294:
  %r1486 = add i64 %r1461, 1
  store i64 %r1486, ptr %r1459
  br label %f_c_292
f_e_295:
  %r1487 = load ptr, ptr %r1452
  %r1488 = getelementptr inbounds i8, ptr %r1487, i64 12
  %r1489 = load i32, ptr %r1488
  %r1490 = zext i32 %r1489 to i64
  store i64 %r1490, ptr %r1491
  %r1492 = load i64, ptr %r1491
  %r1493 = call ptr @bs_int_to_str(i64 %r1492)
  %r1494 = call ptr @bs_str_concat(ptr @.str_210, ptr %r1493)
  %r1495 = call ptr @bs_str_concat(ptr %r1494, ptr @.str_211)
  %r1496 = load ptr, ptr %r1415
  %r1497 = call ptr @bs_str_concat(ptr %r1495, ptr %r1496)
  %r1498 = call ptr @bs_str_concat(ptr %r1497, ptr @.str_212)
  %r1499 = load ptr, ptr %r1433
  %r1500 = call ptr @bs_str_concat(ptr %r1498, ptr %r1499)
  call void @bs_cli_print(ptr %r1500)
  %r1501 = load ptr, ptr %r1452
  call void @bs_dec_rc(ptr %r1501)
  %r1502 = load ptr, ptr %r1449
  call void @bs_dec_rc(ptr %r1502)
  %r1503 = load ptr, ptr %r1446
  call void @bs_dec_rc(ptr %r1503)
  %r1504 = load ptr, ptr %r1433
  call void @bs_dec_rc(ptr %r1504)
  %r1505 = load ptr, ptr %r1415
  call void @bs_dec_rc(ptr %r1505)
  %r1506 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r1506)
  %r1507 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1507)
  %r1508 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r1508)
  %r1509 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1509)
  ret i64 0
if_e_281:
  br label %if_x_282
if_x_282:
  %r1510 = load i64, ptr %r1398
  %r1511 = load ptr, ptr %r271
  %r1512 = call i8 @bs_str_eq(ptr %r1511, ptr @.str_213)
  %r1513 = icmp ne i8 %r1512, 0
  store i64 0, ptr %r1514
  br i1 %r1513, label %if_t_299, label %if_e_300
if_t_299:
  %r1515 = load ptr, ptr %r16
  %r1516 = getelementptr inbounds i8, ptr %r1515, i64 12
  %r1517 = load i32, ptr %r1516
  %r1518 = zext i32 %r1517 to i64
  %r1519 = icmp sgt i64 %r1518, 1
  store i64 0, ptr %r1520
  br i1 %r1519, label %if_t_302, label %if_e_303
if_t_302:
  %r1521 = load ptr, ptr %r16
  %r1522 = getelementptr inbounds i8, ptr %r1521, i64 24
  %r1523 = load ptr, ptr %r1522
  %r1524 = getelementptr inbounds i64, ptr %r1523, i64 1
  %r1525 = load i64, ptr %r1524
  %r1526 = inttoptr i64 %r1525 to ptr
  %r1527 = ptrtoint ptr %r1526 to i64
  store i64 %r1527, ptr %r1520
  br label %if_x_304
if_e_303:
  %r1528 = ptrtoint ptr @.str_4 to i64
  store i64 %r1528, ptr %r1520
  br label %if_x_304
if_x_304:
  %r1529 = load i64, ptr %r1520
  %r1530 = inttoptr i64 %r1529 to ptr
  store ptr %r1530, ptr %r1531
  call void @bs_inc_rc(ptr %r1530)
  %r1532 = load ptr, ptr %r16
  %r1533 = getelementptr inbounds i8, ptr %r1532, i64 12
  %r1534 = load i32, ptr %r1533
  %r1535 = zext i32 %r1534 to i64
  %r1536 = icmp sgt i64 %r1535, 2
  store i64 0, ptr %r1537
  br i1 %r1536, label %if_t_305, label %if_e_306
if_t_305:
  %r1538 = load ptr, ptr %r16
  %r1539 = getelementptr inbounds i8, ptr %r1538, i64 24
  %r1540 = load ptr, ptr %r1539
  %r1541 = getelementptr inbounds i64, ptr %r1540, i64 2
  %r1542 = load i64, ptr %r1541
  %r1543 = inttoptr i64 %r1542 to ptr
  %r1544 = ptrtoint ptr %r1543 to i64
  store i64 %r1544, ptr %r1537
  br label %if_x_307
if_e_306:
  %r1545 = load ptr, ptr %r3
  %r1546 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1545, ptr @.str_214)
  %r1547 = ptrtoint ptr %r1546 to i64
  store i64 %r1547, ptr %r1537
  br label %if_x_307
if_x_307:
  %r1548 = load i64, ptr %r1537
  %r1549 = inttoptr i64 %r1548 to ptr
  store ptr %r1549, ptr %r1550
  call void @bs_inc_rc(ptr %r1549)
  %r1551 = load ptr, ptr %r16
  %r1552 = getelementptr inbounds i8, ptr %r1551, i64 12
  %r1553 = load i32, ptr %r1552
  %r1554 = zext i32 %r1553 to i64
  %r1555 = icmp sgt i64 %r1554, 3
  store i64 0, ptr %r1556
  br i1 %r1555, label %if_t_308, label %if_e_309
if_t_308:
  %r1557 = load ptr, ptr %r16
  %r1558 = getelementptr inbounds i8, ptr %r1557, i64 24
  %r1559 = load ptr, ptr %r1558
  %r1560 = getelementptr inbounds i64, ptr %r1559, i64 3
  %r1561 = load i64, ptr %r1560
  %r1562 = inttoptr i64 %r1561 to ptr
  %r1563 = ptrtoint ptr %r1562 to i64
  store i64 %r1563, ptr %r1556
  br label %if_x_310
if_e_309:
  %r1564 = ptrtoint ptr @.str_215 to i64
  store i64 %r1564, ptr %r1556
  br label %if_x_310
if_x_310:
  %r1565 = load i64, ptr %r1556
  %r1566 = inttoptr i64 %r1565 to ptr
  store ptr %r1566, ptr %r1567
  call void @bs_inc_rc(ptr %r1566)
  %r1568 = load ptr, ptr %r1531
  %r1569 = call ptr @bs_fs_read_bytes(ptr %r1568)
  %r1570 = getelementptr inbounds i8, ptr %r1569, i64 16
  %r1571 = load i64, ptr %r1570
  %r1572 = icmp eq i64 %r1571, 0
  br i1 %r1572, label %coal_fb_311, label %coal_ok_312
coal_fb_311:
  %r1574 = trunc i64 0 to i32
  %r1575 = call ptr @bs_alloc(i32 2, i32 %r1574, i64 0)
  store ptr %r1575, ptr %r1573
  br label %coal_end_313
coal_ok_312:
  %r1576 = getelementptr inbounds i8, ptr %r1569, i64 24
  %r1577 = load i64, ptr %r1576
  %r1578 = inttoptr i64 %r1577 to ptr
  store ptr %r1578, ptr %r1573
  br label %coal_end_313
coal_end_313:
  %r1579 = load ptr, ptr %r1573
  store ptr %r1579, ptr %r1580
  call void @bs_inc_rc(ptr %r1579)
  %r1581 = load ptr, ptr %r1580
  %r1582 = getelementptr inbounds i8, ptr %r1581, i64 12
  %r1583 = load i32, ptr %r1582
  %r1584 = zext i32 %r1583 to i64
  %r1585 = icmp eq i64 %r1584, 0
  store i64 0, ptr %r1586
  br i1 %r1585, label %if_t_314, label %if_e_315
if_t_314:
  %r1587 = load ptr, ptr %r1531
  %r1588 = call ptr @bs_str_concat(ptr @.str_216, ptr %r1587)
  %r1589 = call ptr @bs_str_concat(ptr %r1588, ptr @.str_114)
  call void @bs_cli_print(ptr %r1589)
  %r1590 = load ptr, ptr %r1580
  call void @bs_dec_rc(ptr %r1590)
  %r1591 = load ptr, ptr %r1567
  call void @bs_dec_rc(ptr %r1591)
  %r1592 = load ptr, ptr %r1550
  call void @bs_dec_rc(ptr %r1592)
  %r1593 = load ptr, ptr %r1531
  call void @bs_dec_rc(ptr %r1593)
  %r1594 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r1594)
  %r1595 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1595)
  %r1596 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r1596)
  %r1597 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1597)
  ret i64 1
if_e_315:
  br label %if_x_316
if_x_316:
  %r1598 = load i64, ptr %r1586
  %r1599 = load ptr, ptr %r1567
  %r1600 = load ptr, ptr %r1531
  %r1601 = load ptr, ptr %r1580
  %r1602 = call ptr @bs_fn_core_bsc_index_bs_generate_embed_bs(ptr %r1599, ptr %r1600, ptr %r1601)
  store ptr %r1602, ptr %r1603
  %r1604 = load ptr, ptr %r1550
  %r1605 = load ptr, ptr %r1603
  %r1606 = call ptr @bs_fs_write(ptr %r1604, ptr %r1605)
  store ptr %r1606, ptr %r1607
  %r1608 = load ptr, ptr %r1580
  %r1609 = getelementptr inbounds i8, ptr %r1608, i64 12
  %r1610 = load i32, ptr %r1609
  %r1611 = zext i32 %r1610 to i64
  store i64 %r1611, ptr %r1612
  %r1613 = load ptr, ptr %r1531
  %r1614 = call ptr @bs_str_concat(ptr @.str_217, ptr %r1613)
  %r1615 = call ptr @bs_str_concat(ptr %r1614, ptr @.str_96)
  %r1616 = load i64, ptr %r1612
  %r1617 = call ptr @bs_int_to_str(i64 %r1616)
  %r1618 = call ptr @bs_str_concat(ptr %r1615, ptr %r1617)
  %r1619 = call ptr @bs_str_concat(ptr %r1618, ptr @.str_218)
  %r1620 = load ptr, ptr %r1550
  %r1621 = call ptr @bs_str_concat(ptr %r1619, ptr %r1620)
  %r1622 = call ptr @bs_str_concat(ptr %r1621, ptr @.str_219)
  %r1623 = load ptr, ptr %r1567
  %r1624 = call ptr @bs_str_concat(ptr %r1622, ptr %r1623)
  %r1625 = call ptr @bs_str_concat(ptr %r1624, ptr @.str_220)
  call void @bs_cli_print(ptr %r1625)
  %r1626 = load ptr, ptr %r1607
  call void @bs_dec_rc(ptr %r1626)
  %r1627 = load ptr, ptr %r1603
  call void @bs_dec_rc(ptr %r1627)
  %r1628 = load ptr, ptr %r1580
  call void @bs_dec_rc(ptr %r1628)
  %r1629 = load ptr, ptr %r1567
  call void @bs_dec_rc(ptr %r1629)
  %r1630 = load ptr, ptr %r1550
  call void @bs_dec_rc(ptr %r1630)
  %r1631 = load ptr, ptr %r1531
  call void @bs_dec_rc(ptr %r1631)
  %r1632 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r1632)
  %r1633 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1633)
  %r1634 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r1634)
  %r1635 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1635)
  ret i64 0
if_e_300:
  br label %if_x_301
if_x_301:
  %r1636 = load i64, ptr %r1514
  %r1637 = load ptr, ptr %r271
  %r1638 = call i8 @bs_str_eq(ptr %r1637, ptr @.str_221)
  %r1639 = icmp ne i8 %r1638, 0
  store i64 0, ptr %r1640
  br i1 %r1639, label %if_t_317, label %if_e_318
if_t_317:
  %r1641 = load ptr, ptr %r16
  %r1642 = getelementptr inbounds i8, ptr %r1641, i64 12
  %r1643 = load i32, ptr %r1642
  %r1644 = zext i32 %r1643 to i64
  %r1645 = icmp sgt i64 %r1644, 1
  store i64 0, ptr %r1646
  br i1 %r1645, label %if_t_320, label %if_e_321
if_t_320:
  %r1647 = load ptr, ptr %r16
  %r1648 = getelementptr inbounds i8, ptr %r1647, i64 24
  %r1649 = load ptr, ptr %r1648
  %r1650 = getelementptr inbounds i64, ptr %r1649, i64 1
  %r1651 = load i64, ptr %r1650
  %r1652 = inttoptr i64 %r1651 to ptr
  %r1653 = ptrtoint ptr %r1652 to i64
  store i64 %r1653, ptr %r1646
  br label %if_x_322
if_e_321:
  %r1654 = ptrtoint ptr @.str_4 to i64
  store i64 %r1654, ptr %r1646
  br label %if_x_322
if_x_322:
  %r1655 = load i64, ptr %r1646
  %r1656 = inttoptr i64 %r1655 to ptr
  store ptr %r1656, ptr %r1657
  call void @bs_inc_rc(ptr %r1656)
  %r1658 = load ptr, ptr %r3
  %r1659 = load ptr, ptr %r1657
  %r1660 = load i1, ptr %r4
  %r1661 = call i64 @bs_fn_boundaries_main_bs_run_native_tests(ptr %r1658, ptr %r1659, i1 %r1660)
  %r1662 = load ptr, ptr %r1657
  call void @bs_dec_rc(ptr %r1662)
  %r1663 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r1663)
  %r1664 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1664)
  %r1665 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r1665)
  %r1666 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1666)
  ret i64 %r1661
if_e_318:
  br label %if_x_319
if_x_319:
  %r1667 = load i64, ptr %r1640
  %r1668 = load ptr, ptr %r271
  %r1669 = call i8 @bs_str_eq(ptr %r1668, ptr @.str_222)
  %r1670 = icmp ne i8 %r1669, 0
  store i64 0, ptr %r1671
  br i1 %r1670, label %if_t_323, label %if_e_324
if_t_323:
  %r1672 = load ptr, ptr %r3
  %r1673 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1672, ptr @.str_39)
  %r1674 = call ptr @bs_fs_read(ptr %r1673)
  %r1675 = getelementptr inbounds i8, ptr %r1674, i64 16
  %r1676 = load i64, ptr %r1675
  %r1677 = icmp eq i64 %r1676, 0
  br i1 %r1677, label %coal_fb_326, label %coal_ok_327
coal_fb_326:
  store ptr @.str_4, ptr %r1678
  br label %coal_end_328
coal_ok_327:
  %r1679 = getelementptr inbounds i8, ptr %r1674, i64 24
  %r1680 = load i64, ptr %r1679
  %r1681 = inttoptr i64 %r1680 to ptr
  store ptr %r1681, ptr %r1678
  br label %coal_end_328
coal_end_328:
  %r1682 = load ptr, ptr %r1678
  store ptr %r1682, ptr %r1683
  call void @bs_inc_rc(ptr %r1682)
  %r1684 = load ptr, ptr %r1683
  %r1685 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1684)
  store ptr %r1685, ptr %r1686
  %r1687 = load i1, ptr %r6
  store i64 0, ptr %r1688
  br i1 %r1687, label %if_t_329, label %if_e_330
if_t_329:
  %r1689 = ptrtoint ptr @.str_86 to i64
  store i64 %r1689, ptr %r1688
  br label %if_x_331
if_e_330:
  %r1690 = ptrtoint ptr @.str_122 to i64
  store i64 %r1690, ptr %r1688
  br label %if_x_331
if_x_331:
  %r1691 = load i64, ptr %r1688
  %r1692 = inttoptr i64 %r1691 to ptr
  store ptr %r1692, ptr %r1693
  call void @bs_inc_rc(ptr %r1692)
  %r1694 = load ptr, ptr %r12
  %r1695 = call i8 @bs_str_eq(ptr %r1694, ptr @.str_4)
  %r1696 = icmp eq i8 %r1695, 0
  store i64 0, ptr %r1697
  br i1 %r1696, label %if_t_332, label %if_e_333
if_t_332:
  %r1698 = load ptr, ptr %r12
  %r1699 = ptrtoint ptr %r1698 to i64
  store i64 %r1699, ptr %r1697
  br label %if_x_334
if_e_333:
  %r1700 = load ptr, ptr %r16
  %r1701 = getelementptr inbounds i8, ptr %r1700, i64 12
  %r1702 = load i32, ptr %r1701
  %r1703 = zext i32 %r1702 to i64
  %r1704 = icmp sgt i64 %r1703, 1
  store i64 0, ptr %r1705
  br i1 %r1704, label %if_t_335, label %if_e_336
if_t_335:
  %r1706 = load ptr, ptr %r16
  %r1707 = getelementptr inbounds i8, ptr %r1706, i64 24
  %r1708 = load ptr, ptr %r1707
  %r1709 = getelementptr inbounds i64, ptr %r1708, i64 1
  %r1710 = load i64, ptr %r1709
  %r1711 = inttoptr i64 %r1710 to ptr
  %r1712 = ptrtoint ptr %r1711 to i64
  store i64 %r1712, ptr %r1705
  br label %if_x_337
if_e_336:
  %r1713 = load ptr, ptr %r3
  %r1714 = load ptr, ptr %r1686
  %r1715 = getelementptr inbounds i8, ptr %r1714, i64 16
  %r1716 = load ptr, ptr %r1715
  %r1717 = call ptr @bs_str_concat(ptr @.str_121, ptr %r1716)
  %r1718 = load ptr, ptr %r1693
  %r1719 = call ptr @bs_str_concat(ptr %r1717, ptr %r1718)
  %r1720 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1713, ptr %r1719)
  %r1721 = ptrtoint ptr %r1720 to i64
  store i64 %r1721, ptr %r1705
  br label %if_x_337
if_x_337:
  %r1722 = load i64, ptr %r1705
  %r1723 = inttoptr i64 %r1722 to ptr
  %r1724 = ptrtoint ptr %r1723 to i64
  store i64 %r1724, ptr %r1697
  br label %if_x_334
if_x_334:
  %r1725 = load i64, ptr %r1697
  %r1726 = inttoptr i64 %r1725 to ptr
  store ptr %r1726, ptr %r1727
  call void @bs_inc_rc(ptr %r1726)
  %r1728 = load ptr, ptr %r16
  %r1729 = getelementptr inbounds i8, ptr %r1728, i64 12
  %r1730 = load i32, ptr %r1729
  %r1731 = zext i32 %r1730 to i64
  %r1732 = icmp sgt i64 %r1731, 2
  store i64 0, ptr %r1733
  br i1 %r1732, label %if_t_338, label %if_e_339
if_t_338:
  %r1734 = load ptr, ptr %r16
  %r1735 = getelementptr inbounds i8, ptr %r1734, i64 24
  %r1736 = load ptr, ptr %r1735
  %r1737 = getelementptr inbounds i64, ptr %r1736, i64 2
  %r1738 = load i64, ptr %r1737
  %r1739 = inttoptr i64 %r1738 to ptr
  %r1740 = ptrtoint ptr %r1739 to i64
  store i64 %r1740, ptr %r1733
  br label %if_x_340
if_e_339:
  %r1741 = ptrtoint ptr @.str_223 to i64
  store i64 %r1741, ptr %r1733
  br label %if_x_340
if_x_340:
  %r1742 = load i64, ptr %r1733
  %r1743 = inttoptr i64 %r1742 to ptr
  store ptr %r1743, ptr %r1744
  call void @bs_inc_rc(ptr %r1743)
  %r1745 = load ptr, ptr %r3
  %r1746 = load ptr, ptr %r1727
  %r1747 = load ptr, ptr %r1744
  %r1748 = load i1, ptr %r5
  %r1749 = load i1, ptr %r6
  %r1750 = load i1, ptr %r4
  %r1751 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r1745, ptr %r1746, ptr %r1747, i1 %r1748, i1 %r1749, i1 %r1750, ptr @.str_4, ptr @.str_4)
  %r1752 = load ptr, ptr %r1744
  call void @bs_dec_rc(ptr %r1752)
  %r1753 = load ptr, ptr %r1727
  call void @bs_dec_rc(ptr %r1753)
  %r1754 = load ptr, ptr %r1693
  call void @bs_dec_rc(ptr %r1754)
  %r1755 = load ptr, ptr %r1686
  call void @bs_dec_rc(ptr %r1755)
  %r1756 = load ptr, ptr %r1683
  call void @bs_dec_rc(ptr %r1756)
  %r1757 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r1757)
  %r1758 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1758)
  %r1759 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r1759)
  %r1760 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1760)
  ret i64 %r1751
if_e_324:
  br label %if_x_325
if_x_325:
  %r1761 = load i64, ptr %r1671
  %r1762 = load ptr, ptr %r271
  %r1763 = call i8 @bs_str_eq(ptr %r1762, ptr @.str_224)
  %r1764 = icmp ne i8 %r1763, 0
  store i64 0, ptr %r1765
  br i1 %r1764, label %if_t_341, label %if_e_342
if_t_341:
  %r1766 = load ptr, ptr %r3
  %r1767 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1766, ptr @.str_39)
  %r1768 = call ptr @bs_fs_read(ptr %r1767)
  %r1769 = getelementptr inbounds i8, ptr %r1768, i64 16
  %r1770 = load i64, ptr %r1769
  %r1771 = icmp eq i64 %r1770, 0
  br i1 %r1771, label %coal_fb_344, label %coal_ok_345
coal_fb_344:
  store ptr @.str_4, ptr %r1772
  br label %coal_end_346
coal_ok_345:
  %r1773 = getelementptr inbounds i8, ptr %r1768, i64 24
  %r1774 = load i64, ptr %r1773
  %r1775 = inttoptr i64 %r1774 to ptr
  store ptr %r1775, ptr %r1772
  br label %coal_end_346
coal_end_346:
  %r1776 = load ptr, ptr %r1772
  store ptr %r1776, ptr %r1777
  call void @bs_inc_rc(ptr %r1776)
  %r1778 = load ptr, ptr %r1777
  %r1779 = call ptr @bs_fn_core_manifest_bs_parse_manifest(ptr %r1778)
  store ptr %r1779, ptr %r1780
  %r1781 = load ptr, ptr %r3
  %r1782 = load ptr, ptr %r1780
  %r1783 = getelementptr inbounds i8, ptr %r1782, i64 16
  %r1784 = load ptr, ptr %r1783
  %r1785 = call ptr @bs_str_concat(ptr @.str_121, ptr %r1784)
  %r1786 = call ptr @bs_str_concat(ptr %r1785, ptr @.str_122)
  %r1787 = call ptr @bs_fn_boundaries_main_bs_join_path(ptr %r1781, ptr %r1786)
  store ptr %r1787, ptr %r1788
  %r1789 = load ptr, ptr %r3
  %r1790 = load ptr, ptr %r1788
  %r1791 = load i1, ptr %r5
  %r1792 = call i64 @bs_fn_boundaries_main_bs_build_project_ex(ptr %r1789, ptr %r1790, ptr @.str_223, i1 %r1791, i1 false, i1 false, ptr @.str_4, ptr @.str_4)
  store i64 %r1792, ptr %r1793
  %r1794 = load i64, ptr %r1793
  %r1795 = icmp ne i64 %r1794, 0
  store i64 0, ptr %r1796
  br i1 %r1795, label %if_t_347, label %if_e_348
if_t_347:
  %r1797 = load i64, ptr %r1793
  %r1798 = load ptr, ptr %r1788
  call void @bs_dec_rc(ptr %r1798)
  %r1799 = load ptr, ptr %r1780
  call void @bs_dec_rc(ptr %r1799)
  %r1800 = load ptr, ptr %r1777
  call void @bs_dec_rc(ptr %r1800)
  %r1801 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r1801)
  %r1802 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1802)
  %r1803 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r1803)
  %r1804 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1804)
  ret i64 %r1797
if_e_348:
  br label %if_x_349
if_x_349:
  %r1805 = load i64, ptr %r1796
  %r1806 = load ptr, ptr %r1788
  %r1807 = load ptr, ptr %r18
  %r1808 = call ptr @bs_proc_exec(ptr %r1806, ptr %r1807)
  store i64 0, ptr %r1809
  %r1810 = getelementptr inbounds i8, ptr %r1808, i64 16
  %r1811 = load i64, ptr %r1810
  %r1812 = icmp eq i64 %r1811, 1
  br i1 %r1812, label %m_arm_351, label %m_next_352
m_arm_351:
  %r1813 = getelementptr inbounds i8, ptr %r1808, i64 24
  %r1814 = load i64, ptr %r1813
  %r1816 = inttoptr i64 %r1814 to ptr
  store ptr %r1816, ptr %r1815
  store i64 0, ptr %r1817
  br i1 true, label %if_t_353, label %if_e_354
if_t_353:
  %r1818 = load ptr, ptr %r1815
  %r1819 = call ptr @bs_str_trim(ptr %r1818)
  store ptr %r1819, ptr %r1820
  %r1821 = load ptr, ptr %r1820
  %r1822 = call i8 @bs_str_eq(ptr %r1821, ptr @.str_4)
  %r1823 = icmp eq i8 %r1822, 0
  store i64 0, ptr %r1824
  br i1 %r1823, label %if_t_356, label %if_e_357
if_t_356:
  %r1825 = load ptr, ptr %r1820
  call void @bs_cli_print(ptr %r1825)
  store i64 0, ptr %r1824
  br label %if_x_358
if_e_357:
  br label %if_x_358
if_x_358:
  %r1826 = load i64, ptr %r1824
  %r1827 = load ptr, ptr %r1820
  call void @bs_dec_rc(ptr %r1827)
  %r1828 = load ptr, ptr %r1788
  call void @bs_dec_rc(ptr %r1828)
  %r1829 = load ptr, ptr %r1780
  call void @bs_dec_rc(ptr %r1829)
  %r1830 = load ptr, ptr %r1777
  call void @bs_dec_rc(ptr %r1830)
  %r1831 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r1831)
  %r1832 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1832)
  %r1833 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r1833)
  %r1834 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1834)
  ret i64 0
if_e_354:
  br label %if_x_355
if_x_355:
  %r1835 = load i64, ptr %r1817
  store i64 %r1835, ptr %r1809
  br label %m_end_350
m_next_352:
  %r1836 = getelementptr inbounds i8, ptr %r1808, i64 16
  %r1837 = load i64, ptr %r1836
  %r1838 = icmp eq i64 %r1837, 0
  br i1 %r1838, label %m_arm_359, label %m_next_360
m_arm_359:
  %r1839 = getelementptr inbounds i8, ptr %r1808, i64 24
  %r1840 = load i64, ptr %r1839
  %r1842 = inttoptr i64 %r1840 to ptr
  store ptr %r1842, ptr %r1841
  store i64 0, ptr %r1843
  br i1 true, label %if_t_361, label %if_e_362
if_t_361:
  %r1844 = load ptr, ptr %r1841
  call void @bs_cli_print(ptr %r1844)
  %r1845 = load ptr, ptr %r1788
  call void @bs_dec_rc(ptr %r1845)
  %r1846 = load ptr, ptr %r1780
  call void @bs_dec_rc(ptr %r1846)
  %r1847 = load ptr, ptr %r1777
  call void @bs_dec_rc(ptr %r1847)
  %r1848 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r1848)
  %r1849 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1849)
  %r1850 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r1850)
  %r1851 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1851)
  ret i64 1
if_e_362:
  br label %if_x_363
if_x_363:
  %r1852 = load i64, ptr %r1843
  store i64 %r1852, ptr %r1809
  br label %m_end_350
m_next_360:
  br label %m_end_350
m_end_350:
  %r1853 = load i64, ptr %r1809
  %r1854 = load ptr, ptr %r1788
  call void @bs_dec_rc(ptr %r1854)
  %r1855 = load ptr, ptr %r1780
  call void @bs_dec_rc(ptr %r1855)
  %r1856 = load ptr, ptr %r1777
  call void @bs_dec_rc(ptr %r1856)
  store i64 %r1853, ptr %r1765
  br label %if_x_343
if_e_342:
  br label %if_x_343
if_x_343:
  %r1857 = load i64, ptr %r1765
  %r1858 = load ptr, ptr %r271
  %r1859 = call ptr @bs_str_concat(ptr @.str_225, ptr %r1858)
  %r1860 = call ptr @bs_str_concat(ptr %r1859, ptr @.str_226)
  call void @bs_cli_print(ptr %r1860)
  %r1861 = load ptr, ptr %r271
  call void @bs_dec_rc(ptr %r1861)
  %r1862 = load ptr, ptr %r18
  call void @bs_dec_rc(ptr %r1862)
  %r1863 = load ptr, ptr %r16
  call void @bs_dec_rc(ptr %r1863)
  %r1864 = load ptr, ptr %r2
  call void @bs_dec_rc(ptr %r1864)
  ret i64 1
}

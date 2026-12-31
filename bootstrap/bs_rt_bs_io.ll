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
declare ptr @bs_cli_read_stdin()
declare i64 @bs_clock_now_ms()
declare ptr @bs_fs_mmap(ptr)
declare i64 @bs_mmap_find_range(ptr, ptr, i64, i64)
declare i64 @bs_mmap_find_byte(ptr, i64, i64, i64)
declare i64 @bs_mmap_count_byte(ptr, i64, i64, i64)
declare i8 @bs_fs_is_dir(ptr)
declare ptr @bs_fs_list_dir(ptr)
declare ptr @bs_fs_mkdir(ptr)
declare ptr @bs_fs_remove(ptr)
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
declare double @llvm.sqrt.f64(double)
declare double @llvm.fabs.f64(double)
declare double @llvm.log.f64(double)
declare double @llvm.log2.f64(double)
declare double @llvm.exp.f64(double)
declare i64 @time(ptr)
declare i64 @fread(ptr, i64, i64, ptr)
declare i8 @bs_rt_policy_fs_read_ok(ptr)
declare ptr @bs_rt_pkg_version_ptr()
declare i32 @fseek(ptr, i64, i32)
declare i64 @bs_rt_policy_clock()
declare i8 @bs_rt_policy_fs_write_ok(ptr)
declare i64 @bs_rt_argc()
declare ptr @bs_rt_argv_at(i64)
declare ptr @bs_rt_alloc_raw(i32, i32, i64)
declare i64 @strlen(ptr)
declare i32 @fflush(ptr)
declare ptr @fopen(ptr, ptr)
declare i32 @puts(ptr)
declare i32 @ftell(ptr)
declare i8 @bs_rt_is_dry_run()
declare i64 @bs_rt_policy_cli()
declare i8 @bs_rt_policy_env_ok(ptr)
declare i64 @fwrite(ptr, i64, i64, ptr)
declare void @exit(i32)
declare void @bs_rt_ensure_parent_dirs(ptr)
declare void @bs_rt_note_denial(ptr, ptr)
declare i32 @fclose(ptr)
declare ptr @getenv(ptr)

@.str_1 = private constant { i64, i32, i32, [47 x i8] } { i64 -1, i32 1, i32 46, [47 x i8] c"[brainstorm] reached todo: not yet implemented\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Cli.print\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [1 x i8] } { i64 -1, i32 1, i32 0, [1 x i8] c"\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"0.0.0\00" }, align 8
@.str_5 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"denied\00" }, align 8
@.str_6 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"Fs.read_text\00" }, align 8
@.str_7 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"rb\00" }, align 8
@.str_8 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"not found\00" }, align 8
@.str_9 = private constant { i64, i32, i32, [12 x i8] } { i64 -1, i32 1, i32 11, [12 x i8] c"read failed\00" }, align 8
@.str_10 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Fs.write_text\00" }, align 8
@.str_11 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"wb\00" }, align 8
@.str_12 = private constant { i64, i32, i32, [13 x i8] } { i64 -1, i32 1, i32 12, [13 x i8] c"write failed\00" }, align 8
@.str_13 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"Fs.append_text\00" }, align 8
@.str_14 = private constant { i64, i32, i32, [3 x i8] } { i64 -1, i32 1, i32 2, [3 x i8] c"ab\00" }, align 8
@.str_15 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"append failed\00" }, align 8
@.str_16 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"Fs.read_bytes\00" }, align 8
@.str_17 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"Fs.write_bytes\00" }, align 8

define internal ptr @bs_fn_runtime_bs_io_bs_make_err(ptr %arg_msg) {
entry:
  %r1 = alloca ptr
  %r9 = alloca ptr
  %r11 = alloca ptr
  store ptr %arg_msg, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds i8, ptr %r2, i64 16
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds i8, ptr %r4, i64 12
  %r6 = load i32, ptr %r5
  %r7 = zext i32 %r6 to i64
  %r8 = call ptr @bs_str_new(ptr %r3, i64 %r7)
  store ptr %r8, ptr %r9
  %r10 = call ptr @bs_enum_new(i64 0, i64 0)
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r11
  %r13 = getelementptr inbounds i8, ptr %r12, i64 24
  %r14 = load ptr, ptr %r9
  store ptr %r14, ptr %r13
  %r15 = load ptr, ptr %r11
  ret ptr %r15
}

define internal ptr @bs_fn_runtime_bs_io_bs_make_ok_ptr(ptr %arg_p) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  store ptr %arg_p, ptr %r1
  %r2 = call ptr @bs_enum_new(i64 1, i64 0)
  store ptr %r2, ptr %r3
  %r4 = load ptr, ptr %r3
  %r5 = getelementptr inbounds i8, ptr %r4, i64 24
  %r6 = load ptr, ptr %r1
  store ptr %r6, ptr %r5
  %r7 = load ptr, ptr %r3
  ret ptr %r7
}

define void @bs_todo(ptr %arg_msg) {
entry:
  %r1 = alloca ptr
  %r6 = alloca i64
  %r10 = alloca i32
  %r13 = alloca i32
  %r16 = alloca i32
  store ptr %arg_msg, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
  %r5 = xor i1 %r3, true
  store i64 0, ptr %r6
  br i1 %r5, label %if_t_1, label %if_e_2
if_t_1:
  %r7 = load ptr, ptr %r1
  %r8 = getelementptr inbounds i8, ptr %r7, i64 16
  %r9 = call i32 @puts(ptr %r8)
  store i32 %r9, ptr %r10
  store i64 0, ptr %r6
  br label %if_x_3
if_e_2:
  %r11 = getelementptr inbounds i8, ptr @.str_1, i64 16
  %r12 = call i32 @puts(ptr %r11)
  store i32 %r12, ptr %r13
  store i64 0, ptr %r6
  br label %if_x_3
if_x_3:
  %r14 = load i64, ptr %r6
  %r15 = call i32 @fflush(ptr null)
  store i32 %r15, ptr %r16
  %r17 = trunc i64 102 to i32
  call void @exit(i32 %r17)
  ret void
}

define void @bs_cli_print(ptr %arg_msg) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r9 = alloca i64
  %r12 = alloca i32
  %r16 = alloca i32
  %r19 = alloca i32
  store ptr %arg_msg, ptr %r1
  %r2 = call i64 @bs_rt_policy_cli()
  %r3 = icmp eq i64 %r2, 0
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = getelementptr inbounds i8, ptr @.str_2, i64 16
  call void @bs_rt_note_denial(ptr %r5, ptr null)
  ret void
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r4
  %r7 = load ptr, ptr %r1
  %r8 = icmp eq ptr %r7, null
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_4, label %if_e_5
if_t_4:
  %r10 = getelementptr inbounds i8, ptr @.str_3, i64 16
  %r11 = call i32 @puts(ptr %r10)
  store i32 %r11, ptr %r12
  store i64 0, ptr %r9
  br label %if_x_6
if_e_5:
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 16
  %r15 = call i32 @puts(ptr %r14)
  store i32 %r15, ptr %r16
  store i64 0, ptr %r9
  br label %if_x_6
if_x_6:
  %r17 = load i64, ptr %r9
  %r18 = call i32 @fflush(ptr null)
  store i32 %r18, ptr %r19
  ret void
}

define ptr @bs_cli_arg(i64 %arg_idx) {
entry:
  %r1 = alloca i64
  %r4 = alloca i64
  %r9 = alloca i64
  %r10 = alloca i1
  %r18 = alloca i64
  %r25 = alloca ptr
  %r28 = alloca i64
  store i64 %arg_idx, ptr %r1
  %r2 = call i64 @bs_rt_policy_cli()
  %r3 = icmp eq i64 %r2, 0
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  call void @bs_rt_note_denial(ptr null, ptr null)
  %r5 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r5
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r4
  %r7 = inttoptr i64 %r6 to ptr
  %r8 = call i64 @bs_rt_argc()
  store i64 %r8, ptr %r9
  %r11 = load i64, ptr %r1
  %r12 = icmp slt i64 %r11, 0
  store i1 %r12, ptr %r10
  br i1 %r12, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r13 = load i64, ptr %r1
  %r14 = add i64 %r13, 1
  %r15 = load i64, ptr %r9
  %r16 = icmp sge i64 %r14, %r15
  store i1 %r16, ptr %r10
  br label %sc_end_5
sc_end_5:
  %r17 = load i1, ptr %r10
  store i64 0, ptr %r18
  br i1 %r17, label %if_t_6, label %if_e_7
if_t_6:
  %r19 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r19
if_e_7:
  br label %if_x_8
if_x_8:
  %r20 = load i64, ptr %r18
  %r21 = inttoptr i64 %r20 to ptr
  %r22 = load i64, ptr %r1
  %r23 = add i64 %r22, 1
  %r24 = call ptr @bs_rt_argv_at(i64 %r23)
  store ptr %r24, ptr %r25
  %r26 = load ptr, ptr %r25
  %r27 = icmp eq ptr %r26, null
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_9, label %if_e_10
if_t_9:
  %r29 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r29
if_e_10:
  br label %if_x_11
if_x_11:
  %r30 = load i64, ptr %r28
  %r31 = inttoptr i64 %r30 to ptr
  %r32 = load ptr, ptr %r25
  %r33 = load ptr, ptr %r25
  %r34 = call i64 @strlen(ptr %r33)
  %r35 = call ptr @bs_str_new(ptr %r32, i64 %r34)
  %r36 = call ptr @bs_fn_runtime_bs_io_bs_make_ok_ptr(ptr %r35)
  ret ptr %r36
}

define ptr @bs_cli_args() {
entry:
  %r3 = alloca i64
  %r8 = alloca i64
  %r11 = alloca i64
  %r15 = alloca i64
  %r18 = alloca ptr
  %r21 = alloca i64
  %r25 = alloca ptr
  %r26 = alloca i64
  %r33 = alloca ptr
  %r36 = alloca i64
  %r46 = alloca ptr
  %r1 = call i64 @bs_rt_policy_cli()
  %r2 = icmp eq i64 %r1, 0
  store i64 0, ptr %r3
  br i1 %r2, label %if_t_1, label %if_e_2
if_t_1:
  call void @bs_rt_note_denial(ptr null, ptr null)
  %r4 = call ptr @bs_list_alloc(i64 0)
  ret ptr %r4
if_e_2:
  br label %if_x_3
if_x_3:
  %r5 = load i64, ptr %r3
  %r6 = inttoptr i64 %r5 to ptr
  %r7 = call i64 @bs_rt_argc()
  store i64 %r7, ptr %r8
  %r9 = load i64, ptr %r8
  %r10 = icmp sgt i64 %r9, 1
  store i64 0, ptr %r11
  br i1 %r10, label %if_t_4, label %if_e_5
if_t_4:
  %r12 = load i64, ptr %r8
  %r13 = sub i64 %r12, 1
  store i64 %r13, ptr %r11
  br label %if_x_6
if_e_5:
  store i64 0, ptr %r11
  br label %if_x_6
if_x_6:
  %r14 = load i64, ptr %r11
  store i64 %r14, ptr %r15
  %r16 = load i64, ptr %r15
  %r17 = call ptr @bs_list_alloc(i64 %r16)
  store ptr %r17, ptr %r18
  %r19 = load i64, ptr %r15
  %r20 = icmp sgt i64 %r19, 0
  store i64 0, ptr %r21
  br i1 %r20, label %if_t_7, label %if_e_8
if_t_7:
  %r22 = load ptr, ptr %r18
  %r23 = getelementptr inbounds i8, ptr %r22, i64 24
  %r24 = load ptr, ptr %r23
  store ptr %r24, ptr %r25
  store i64 0, ptr %r26
  br label %w_c_10
w_c_10:
  %r27 = load i64, ptr %r26
  %r28 = load i64, ptr %r15
  %r29 = icmp slt i64 %r27, %r28
  br i1 %r29, label %w_b_11, label %w_e_12
w_b_11:
  %r30 = load i64, ptr %r26
  %r31 = add i64 %r30, 1
  %r32 = call ptr @bs_rt_argv_at(i64 %r31)
  store ptr %r32, ptr %r33
  %r34 = load ptr, ptr %r33
  %r35 = icmp eq ptr %r34, null
  store i64 0, ptr %r36
  br i1 %r35, label %if_t_13, label %if_e_14
if_t_13:
  %r37 = call ptr @bs_str_new(ptr null, i64 0)
  %r38 = ptrtoint ptr %r37 to i64
  store i64 %r38, ptr %r36
  br label %if_x_15
if_e_14:
  %r39 = load ptr, ptr %r33
  %r40 = load ptr, ptr %r33
  %r41 = call i64 @strlen(ptr %r40)
  %r42 = call ptr @bs_str_new(ptr %r39, i64 %r41)
  %r43 = ptrtoint ptr %r42 to i64
  store i64 %r43, ptr %r36
  br label %if_x_15
if_x_15:
  %r44 = load i64, ptr %r36
  %r45 = inttoptr i64 %r44 to ptr
  store ptr %r45, ptr %r46
  %r47 = load ptr, ptr %r25
  %r48 = load i64, ptr %r26
  %r49 = mul i64 %r48, 8
  %r50 = getelementptr inbounds i8, ptr %r47, i64 %r49
  %r51 = load ptr, ptr %r46
  store ptr %r51, ptr %r50
  %r52 = load i64, ptr %r26
  %r53 = add i64 %r52, 1
  store i64 %r53, ptr %r26
  br label %w_c_10
w_e_12:
  store i64 0, ptr %r21
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r54 = load i64, ptr %r21
  %r55 = load ptr, ptr %r18
  ret ptr %r55
}

define i64 @bs_clock_now_unix() {
entry:
  %r3 = alloca i64
  %r1 = call i64 @bs_rt_policy_clock()
  %r2 = icmp eq i64 %r1, 0
  store i64 0, ptr %r3
  br i1 %r2, label %if_t_1, label %if_e_2
if_t_1:
  call void @bs_rt_note_denial(ptr null, ptr null)
  ret i64 0
if_e_2:
  br label %if_x_3
if_x_3:
  %r4 = load i64, ptr %r3
  %r5 = call i64 @time(ptr null)
  ret i64 %r5
}

define ptr @bs_env_get(ptr %arg_key_s) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r10 = alloca ptr
  %r15 = alloca i64
  %r21 = alloca ptr
  %r24 = alloca i64
  store ptr %arg_key_s, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r5
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r4
  %r7 = inttoptr i64 %r6 to ptr
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 16
  store ptr %r9, ptr %r10
  %r11 = load ptr, ptr %r10
  %r12 = call i8 @bs_rt_policy_env_ok(ptr %r11)
  %r13 = trunc i64 0 to i8
  %r14 = icmp eq i8 %r12, %r13
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_4, label %if_e_5
if_t_4:
  call void @bs_rt_note_denial(ptr null, ptr null)
  %r16 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r16
if_e_5:
  br label %if_x_6
if_x_6:
  %r17 = load i64, ptr %r15
  %r18 = inttoptr i64 %r17 to ptr
  %r19 = load ptr, ptr %r10
  %r20 = call ptr @getenv(ptr %r19)
  store ptr %r20, ptr %r21
  %r22 = load ptr, ptr %r21
  %r23 = icmp eq ptr %r22, null
  store i64 0, ptr %r24
  br i1 %r23, label %if_t_7, label %if_e_8
if_t_7:
  %r25 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r25
if_e_8:
  br label %if_x_9
if_x_9:
  %r26 = load i64, ptr %r24
  %r27 = inttoptr i64 %r26 to ptr
  %r28 = load ptr, ptr %r21
  %r29 = load ptr, ptr %r21
  %r30 = call i64 @strlen(ptr %r29)
  %r31 = call ptr @bs_str_new(ptr %r28, i64 %r30)
  %r32 = call ptr @bs_fn_runtime_bs_io_bs_make_ok_ptr(ptr %r31)
  ret ptr %r32
}

define ptr @bs_pkg_version() {
entry:
  %r2 = alloca ptr
  %r5 = alloca i64
  %r1 = call ptr @bs_rt_pkg_version_ptr()
  store ptr %r1, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = icmp eq ptr %r3, null
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  %r6 = getelementptr inbounds i8, ptr @.str_4, i64 16
  %r7 = call ptr @bs_str_new(ptr %r6, i64 5)
  ret ptr %r7
if_e_2:
  br label %if_x_3
if_x_3:
  %r8 = load i64, ptr %r5
  %r9 = inttoptr i64 %r8 to ptr
  %r10 = load ptr, ptr %r2
  %r11 = load ptr, ptr %r2
  %r12 = call i64 @strlen(ptr %r11)
  %r13 = call ptr @bs_str_new(ptr %r10, i64 %r12)
  ret ptr %r13
}

define ptr @bs_mmap_slice_str(ptr %arg_mm_ptr, i64 %arg_start_in, i64 %arg_end_in) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r6 = alloca i64
  %r13 = alloca ptr
  %r17 = alloca i64
  %r20 = alloca i64
  %r26 = alloca i64
  %r29 = alloca i64
  %r33 = alloca i64
  %r37 = alloca i64
  %r41 = alloca i64
  store ptr %arg_mm_ptr, ptr %r1
  store i64 %arg_start_in, ptr %r2
  store i64 %arg_end_in, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  store i64 0, ptr %r6
  br i1 %r5, label %if_t_1, label %if_e_2
if_t_1:
  %r7 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r7
if_e_2:
  br label %if_x_3
if_x_3:
  %r8 = load i64, ptr %r6
  %r9 = inttoptr i64 %r8 to ptr
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 16
  %r12 = load ptr, ptr %r11
  store ptr %r12, ptr %r13
  %r14 = load ptr, ptr %r1
  %r15 = getelementptr inbounds i8, ptr %r14, i64 24
  %r16 = load i64, ptr %r15
  store i64 %r16, ptr %r17
  %r18 = load ptr, ptr %r13
  %r19 = icmp eq ptr %r18, null
  store i64 0, ptr %r20
  br i1 %r19, label %if_t_4, label %if_e_5
if_t_4:
  %r21 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r21
if_e_5:
  br label %if_x_6
if_x_6:
  %r22 = load i64, ptr %r20
  %r23 = inttoptr i64 %r22 to ptr
  %r24 = load i64, ptr %r2
  %r25 = icmp slt i64 %r24, 0
  store i64 0, ptr %r26
  br i1 %r25, label %if_t_7, label %if_e_8
if_t_7:
  store i64 0, ptr %r26
  br label %if_x_9
if_e_8:
  %r27 = load i64, ptr %r2
  store i64 %r27, ptr %r26
  br label %if_x_9
if_x_9:
  %r28 = load i64, ptr %r26
  store i64 %r28, ptr %r29
  %r30 = load i64, ptr %r3
  %r31 = load i64, ptr %r17
  %r32 = icmp sgt i64 %r30, %r31
  store i64 0, ptr %r33
  br i1 %r32, label %if_t_10, label %if_e_11
if_t_10:
  %r34 = load i64, ptr %r17
  store i64 %r34, ptr %r33
  br label %if_x_12
if_e_11:
  %r35 = load i64, ptr %r3
  store i64 %r35, ptr %r33
  br label %if_x_12
if_x_12:
  %r36 = load i64, ptr %r33
  store i64 %r36, ptr %r37
  %r38 = load i64, ptr %r37
  %r39 = load i64, ptr %r29
  %r40 = icmp sle i64 %r38, %r39
  store i64 0, ptr %r41
  br i1 %r40, label %if_t_13, label %if_e_14
if_t_13:
  %r42 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r42
if_e_14:
  br label %if_x_15
if_x_15:
  %r43 = load i64, ptr %r41
  %r44 = inttoptr i64 %r43 to ptr
  %r45 = load ptr, ptr %r13
  %r46 = load i64, ptr %r29
  %r47 = getelementptr inbounds i8, ptr %r45, i64 %r46
  %r48 = load i64, ptr %r37
  %r49 = load i64, ptr %r29
  %r50 = sub i64 %r48, %r49
  %r51 = call ptr @bs_str_new(ptr %r47, i64 %r50)
  ret ptr %r51
}

define ptr @bs_fs_read(ptr %arg_path_s) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r10 = alloca ptr
  %r15 = alloca i64
  %r24 = alloca ptr
  %r27 = alloca i64
  %r34 = alloca i32
  %r38 = alloca i64
  %r41 = alloca i64
  %r44 = alloca i32
  %r51 = alloca i32
  %r58 = alloca ptr
  %r61 = alloca ptr
  %r64 = alloca i64
  %r70 = alloca i64
  %r81 = alloca i32
  store ptr %arg_path_s, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_5)
  ret ptr %r5
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r4
  %r7 = inttoptr i64 %r6 to ptr
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 16
  store ptr %r9, ptr %r10
  %r11 = load ptr, ptr %r10
  %r12 = call i8 @bs_rt_policy_fs_read_ok(ptr %r11)
  %r13 = trunc i64 0 to i8
  %r14 = icmp eq i8 %r12, %r13
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_4, label %if_e_5
if_t_4:
  %r16 = getelementptr inbounds i8, ptr @.str_6, i64 16
  %r17 = load ptr, ptr %r10
  call void @bs_rt_note_denial(ptr %r16, ptr %r17)
  %r18 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_5)
  ret ptr %r18
if_e_5:
  br label %if_x_6
if_x_6:
  %r19 = load i64, ptr %r15
  %r20 = inttoptr i64 %r19 to ptr
  %r21 = load ptr, ptr %r10
  %r22 = getelementptr inbounds i8, ptr @.str_7, i64 16
  %r23 = call ptr @fopen(ptr %r21, ptr %r22)
  store ptr %r23, ptr %r24
  %r25 = load ptr, ptr %r24
  %r26 = icmp eq ptr %r25, null
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_7, label %if_e_8
if_t_7:
  %r28 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_8)
  ret ptr %r28
if_e_8:
  br label %if_x_9
if_x_9:
  %r29 = load i64, ptr %r27
  %r30 = inttoptr i64 %r29 to ptr
  %r31 = load ptr, ptr %r24
  %r32 = trunc i64 2 to i32
  %r33 = call i32 @fseek(ptr %r31, i64 0, i32 %r32)
  store i32 %r33, ptr %r34
  %r35 = load ptr, ptr %r24
  %r36 = call i32 @ftell(ptr %r35)
  %r37 = sext i32 %r36 to i64
  store i64 %r37, ptr %r38
  %r39 = load i64, ptr %r38
  %r40 = icmp slt i64 %r39, 0
  store i64 0, ptr %r41
  br i1 %r40, label %if_t_10, label %if_e_11
if_t_10:
  %r42 = load ptr, ptr %r24
  %r43 = call i32 @fclose(ptr %r42)
  store i32 %r43, ptr %r44
  %r45 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_9)
  ret ptr %r45
if_e_11:
  br label %if_x_12
if_x_12:
  %r46 = load i64, ptr %r41
  %r47 = inttoptr i64 %r46 to ptr
  %r48 = load ptr, ptr %r24
  %r49 = trunc i64 0 to i32
  %r50 = call i32 @fseek(ptr %r48, i64 0, i32 %r49)
  store i32 %r50, ptr %r51
  %r52 = trunc i64 1 to i32
  %r53 = load i64, ptr %r38
  %r54 = trunc i64 %r53 to i32
  %r55 = load i64, ptr %r38
  %r56 = add i64 %r55, 1
  %r57 = call ptr @bs_rt_alloc_raw(i32 %r52, i32 %r54, i64 %r56)
  store ptr %r57, ptr %r58
  %r59 = load ptr, ptr %r58
  %r60 = getelementptr inbounds i8, ptr %r59, i64 16
  store ptr %r60, ptr %r61
  %r62 = load i64, ptr %r38
  %r63 = icmp sgt i64 %r62, 0
  store i64 0, ptr %r64
  br i1 %r63, label %if_t_13, label %if_e_14
if_t_13:
  %r65 = load ptr, ptr %r61
  %r66 = load i64, ptr %r38
  %r67 = load ptr, ptr %r24
  %r68 = call i64 @fread(ptr %r65, i64 1, i64 %r66, ptr %r67)
  store i64 %r68, ptr %r64
  br label %if_x_15
if_e_14:
  store i64 0, ptr %r64
  br label %if_x_15
if_x_15:
  %r69 = load i64, ptr %r64
  store i64 %r69, ptr %r70
  %r71 = load ptr, ptr %r61
  %r72 = load i64, ptr %r70
  %r73 = getelementptr inbounds i8, ptr %r71, i64 %r72
  %r74 = trunc i64 0 to i8
  store i8 %r74, ptr %r73
  %r75 = load ptr, ptr %r58
  %r76 = getelementptr inbounds i8, ptr %r75, i64 12
  %r77 = load i64, ptr %r70
  %r78 = trunc i64 %r77 to i32
  store i32 %r78, ptr %r76
  %r79 = load ptr, ptr %r24
  %r80 = call i32 @fclose(ptr %r79)
  store i32 %r80, ptr %r81
  %r82 = load ptr, ptr %r58
  %r83 = call ptr @bs_fn_runtime_bs_io_bs_make_ok_ptr(ptr %r82)
  ret ptr %r83
}

define ptr @bs_fs_write(ptr %arg_path_s, ptr %arg_data_s) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca i64
  %r11 = alloca ptr
  %r16 = alloca i64
  %r25 = alloca i64
  %r33 = alloca ptr
  %r36 = alloca i64
  %r42 = alloca i64
  %r48 = alloca i64
  %r51 = alloca i64
  %r57 = alloca i64
  %r61 = alloca i32
  store ptr %arg_path_s, ptr %r1
  store ptr %arg_data_s, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = icmp eq ptr %r3, null
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  %r6 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_5)
  ret ptr %r6
if_e_2:
  br label %if_x_3
if_x_3:
  %r7 = load i64, ptr %r5
  %r8 = inttoptr i64 %r7 to ptr
  %r9 = load ptr, ptr %r1
  %r10 = getelementptr inbounds i8, ptr %r9, i64 16
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r11
  %r13 = call i8 @bs_rt_policy_fs_write_ok(ptr %r12)
  %r14 = trunc i64 0 to i8
  %r15 = icmp eq i8 %r13, %r14
  store i64 0, ptr %r16
  br i1 %r15, label %if_t_4, label %if_e_5
if_t_4:
  %r17 = getelementptr inbounds i8, ptr @.str_10, i64 16
  %r18 = load ptr, ptr %r11
  call void @bs_rt_note_denial(ptr %r17, ptr %r18)
  %r19 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_5)
  ret ptr %r19
if_e_5:
  br label %if_x_6
if_x_6:
  %r20 = load i64, ptr %r16
  %r21 = inttoptr i64 %r20 to ptr
  %r22 = call i8 @bs_rt_is_dry_run()
  %r23 = trunc i64 0 to i8
  %r24 = icmp ne i8 %r22, %r23
  store i64 0, ptr %r25
  br i1 %r24, label %if_t_7, label %if_e_8
if_t_7:
  %r26 = call ptr @bs_enum_new(i64 1, i64 0)
  ret ptr %r26
if_e_8:
  br label %if_x_9
if_x_9:
  %r27 = load i64, ptr %r25
  %r28 = inttoptr i64 %r27 to ptr
  %r29 = load ptr, ptr %r11
  call void @bs_rt_ensure_parent_dirs(ptr %r29)
  %r30 = load ptr, ptr %r11
  %r31 = getelementptr inbounds i8, ptr @.str_11, i64 16
  %r32 = call ptr @fopen(ptr %r30, ptr %r31)
  store ptr %r32, ptr %r33
  %r34 = load ptr, ptr %r33
  %r35 = icmp eq ptr %r34, null
  store i64 0, ptr %r36
  br i1 %r35, label %if_t_10, label %if_e_11
if_t_10:
  %r37 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_12)
  ret ptr %r37
if_e_11:
  br label %if_x_12
if_x_12:
  %r38 = load i64, ptr %r36
  %r39 = inttoptr i64 %r38 to ptr
  %r40 = load ptr, ptr %r2
  %r41 = icmp eq ptr %r40, null
  store i64 0, ptr %r42
  br i1 %r41, label %if_t_13, label %if_e_14
if_t_13:
  store i64 0, ptr %r42
  br label %if_x_15
if_e_14:
  %r43 = load ptr, ptr %r2
  %r44 = getelementptr inbounds i8, ptr %r43, i64 12
  %r45 = load i32, ptr %r44
  %r46 = sext i32 %r45 to i64
  store i64 %r46, ptr %r42
  br label %if_x_15
if_x_15:
  %r47 = load i64, ptr %r42
  store i64 %r47, ptr %r48
  %r49 = load i64, ptr %r48
  %r50 = icmp sgt i64 %r49, 0
  store i64 0, ptr %r51
  br i1 %r50, label %if_t_16, label %if_e_17
if_t_16:
  %r52 = load ptr, ptr %r2
  %r53 = getelementptr inbounds i8, ptr %r52, i64 16
  %r54 = load i64, ptr %r48
  %r55 = load ptr, ptr %r33
  %r56 = call i64 @fwrite(ptr %r53, i64 1, i64 %r54, ptr %r55)
  store i64 %r56, ptr %r57
  store i64 0, ptr %r51
  br label %if_x_18
if_e_17:
  br label %if_x_18
if_x_18:
  %r58 = load i64, ptr %r51
  %r59 = load ptr, ptr %r33
  %r60 = call i32 @fclose(ptr %r59)
  store i32 %r60, ptr %r61
  %r62 = call ptr @bs_enum_new(i64 1, i64 0)
  ret ptr %r62
}

define ptr @bs_fs_append(ptr %arg_path_s, ptr %arg_data_s) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca i64
  %r11 = alloca ptr
  %r16 = alloca i64
  %r25 = alloca i64
  %r33 = alloca ptr
  %r36 = alloca i64
  %r42 = alloca i64
  %r48 = alloca i64
  %r51 = alloca i64
  %r57 = alloca i64
  %r61 = alloca i32
  %r64 = alloca i32
  store ptr %arg_path_s, ptr %r1
  store ptr %arg_data_s, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = icmp eq ptr %r3, null
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  %r6 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_5)
  ret ptr %r6
if_e_2:
  br label %if_x_3
if_x_3:
  %r7 = load i64, ptr %r5
  %r8 = inttoptr i64 %r7 to ptr
  %r9 = load ptr, ptr %r1
  %r10 = getelementptr inbounds i8, ptr %r9, i64 16
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r11
  %r13 = call i8 @bs_rt_policy_fs_write_ok(ptr %r12)
  %r14 = trunc i64 0 to i8
  %r15 = icmp eq i8 %r13, %r14
  store i64 0, ptr %r16
  br i1 %r15, label %if_t_4, label %if_e_5
if_t_4:
  %r17 = getelementptr inbounds i8, ptr @.str_13, i64 16
  %r18 = load ptr, ptr %r11
  call void @bs_rt_note_denial(ptr %r17, ptr %r18)
  %r19 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_5)
  ret ptr %r19
if_e_5:
  br label %if_x_6
if_x_6:
  %r20 = load i64, ptr %r16
  %r21 = inttoptr i64 %r20 to ptr
  %r22 = call i8 @bs_rt_is_dry_run()
  %r23 = trunc i64 0 to i8
  %r24 = icmp ne i8 %r22, %r23
  store i64 0, ptr %r25
  br i1 %r24, label %if_t_7, label %if_e_8
if_t_7:
  %r26 = call ptr @bs_enum_new(i64 1, i64 0)
  ret ptr %r26
if_e_8:
  br label %if_x_9
if_x_9:
  %r27 = load i64, ptr %r25
  %r28 = inttoptr i64 %r27 to ptr
  %r29 = load ptr, ptr %r11
  call void @bs_rt_ensure_parent_dirs(ptr %r29)
  %r30 = load ptr, ptr %r11
  %r31 = getelementptr inbounds i8, ptr @.str_14, i64 16
  %r32 = call ptr @fopen(ptr %r30, ptr %r31)
  store ptr %r32, ptr %r33
  %r34 = load ptr, ptr %r33
  %r35 = icmp eq ptr %r34, null
  store i64 0, ptr %r36
  br i1 %r35, label %if_t_10, label %if_e_11
if_t_10:
  %r37 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_15)
  ret ptr %r37
if_e_11:
  br label %if_x_12
if_x_12:
  %r38 = load i64, ptr %r36
  %r39 = inttoptr i64 %r38 to ptr
  %r40 = load ptr, ptr %r2
  %r41 = icmp eq ptr %r40, null
  store i64 0, ptr %r42
  br i1 %r41, label %if_t_13, label %if_e_14
if_t_13:
  store i64 0, ptr %r42
  br label %if_x_15
if_e_14:
  %r43 = load ptr, ptr %r2
  %r44 = getelementptr inbounds i8, ptr %r43, i64 12
  %r45 = load i32, ptr %r44
  %r46 = sext i32 %r45 to i64
  store i64 %r46, ptr %r42
  br label %if_x_15
if_x_15:
  %r47 = load i64, ptr %r42
  store i64 %r47, ptr %r48
  %r49 = load i64, ptr %r48
  %r50 = icmp sgt i64 %r49, 0
  store i64 0, ptr %r51
  br i1 %r50, label %if_t_16, label %if_e_17
if_t_16:
  %r52 = load ptr, ptr %r2
  %r53 = getelementptr inbounds i8, ptr %r52, i64 16
  %r54 = load i64, ptr %r48
  %r55 = load ptr, ptr %r33
  %r56 = call i64 @fwrite(ptr %r53, i64 1, i64 %r54, ptr %r55)
  store i64 %r56, ptr %r57
  store i64 0, ptr %r51
  br label %if_x_18
if_e_17:
  br label %if_x_18
if_x_18:
  %r58 = load i64, ptr %r51
  %r59 = load ptr, ptr %r33
  %r60 = call i32 @fflush(ptr %r59)
  store i32 %r60, ptr %r61
  %r62 = load ptr, ptr %r33
  %r63 = call i32 @fclose(ptr %r62)
  store i32 %r63, ptr %r64
  %r65 = call ptr @bs_enum_new(i64 1, i64 0)
  ret ptr %r65
}

define ptr @bs_fs_read_bytes(ptr %arg_path_s) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r10 = alloca ptr
  %r15 = alloca i64
  %r24 = alloca ptr
  %r27 = alloca i64
  %r34 = alloca i32
  %r38 = alloca i64
  %r41 = alloca i64
  %r44 = alloca i32
  %r51 = alloca i32
  %r57 = alloca ptr
  %r60 = alloca i64
  %r66 = alloca i64
  %r70 = alloca i32
  store ptr %arg_path_s, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_5)
  ret ptr %r5
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r4
  %r7 = inttoptr i64 %r6 to ptr
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 16
  store ptr %r9, ptr %r10
  %r11 = load ptr, ptr %r10
  %r12 = call i8 @bs_rt_policy_fs_read_ok(ptr %r11)
  %r13 = trunc i64 0 to i8
  %r14 = icmp eq i8 %r12, %r13
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_4, label %if_e_5
if_t_4:
  %r16 = getelementptr inbounds i8, ptr @.str_16, i64 16
  %r17 = load ptr, ptr %r10
  call void @bs_rt_note_denial(ptr %r16, ptr %r17)
  %r18 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_5)
  ret ptr %r18
if_e_5:
  br label %if_x_6
if_x_6:
  %r19 = load i64, ptr %r15
  %r20 = inttoptr i64 %r19 to ptr
  %r21 = load ptr, ptr %r10
  %r22 = getelementptr inbounds i8, ptr @.str_7, i64 16
  %r23 = call ptr @fopen(ptr %r21, ptr %r22)
  store ptr %r23, ptr %r24
  %r25 = load ptr, ptr %r24
  %r26 = icmp eq ptr %r25, null
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_7, label %if_e_8
if_t_7:
  %r28 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_8)
  ret ptr %r28
if_e_8:
  br label %if_x_9
if_x_9:
  %r29 = load i64, ptr %r27
  %r30 = inttoptr i64 %r29 to ptr
  %r31 = load ptr, ptr %r24
  %r32 = trunc i64 2 to i32
  %r33 = call i32 @fseek(ptr %r31, i64 0, i32 %r32)
  store i32 %r33, ptr %r34
  %r35 = load ptr, ptr %r24
  %r36 = call i32 @ftell(ptr %r35)
  %r37 = sext i32 %r36 to i64
  store i64 %r37, ptr %r38
  %r39 = load i64, ptr %r38
  %r40 = icmp slt i64 %r39, 0
  store i64 0, ptr %r41
  br i1 %r40, label %if_t_10, label %if_e_11
if_t_10:
  %r42 = load ptr, ptr %r24
  %r43 = call i32 @fclose(ptr %r42)
  store i32 %r43, ptr %r44
  %r45 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_9)
  ret ptr %r45
if_e_11:
  br label %if_x_12
if_x_12:
  %r46 = load i64, ptr %r41
  %r47 = inttoptr i64 %r46 to ptr
  %r48 = load ptr, ptr %r24
  %r49 = trunc i64 0 to i32
  %r50 = call i32 @fseek(ptr %r48, i64 0, i32 %r49)
  store i32 %r50, ptr %r51
  %r52 = trunc i64 2 to i32
  %r53 = load i64, ptr %r38
  %r54 = trunc i64 %r53 to i32
  %r55 = load i64, ptr %r38
  %r56 = call ptr @bs_alloc(i32 %r52, i32 %r54, i64 %r55)
  store ptr %r56, ptr %r57
  %r58 = load i64, ptr %r38
  %r59 = icmp sgt i64 %r58, 0
  store i64 0, ptr %r60
  br i1 %r59, label %if_t_13, label %if_e_14
if_t_13:
  %r61 = load ptr, ptr %r57
  %r62 = getelementptr inbounds i8, ptr %r61, i64 16
  %r63 = load i64, ptr %r38
  %r64 = load ptr, ptr %r24
  %r65 = call i64 @fread(ptr %r62, i64 1, i64 %r63, ptr %r64)
  store i64 %r65, ptr %r66
  store i64 0, ptr %r60
  br label %if_x_15
if_e_14:
  br label %if_x_15
if_x_15:
  %r67 = load i64, ptr %r60
  %r68 = load ptr, ptr %r24
  %r69 = call i32 @fclose(ptr %r68)
  store i32 %r69, ptr %r70
  %r71 = load ptr, ptr %r57
  %r72 = call ptr @bs_fn_runtime_bs_io_bs_make_ok_ptr(ptr %r71)
  ret ptr %r72
}

define ptr @bs_fs_write_bytes(ptr %arg_path_s, ptr %arg_bytes_ptr) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca i64
  %r11 = alloca ptr
  %r16 = alloca i64
  %r25 = alloca i64
  %r33 = alloca ptr
  %r36 = alloca i64
  %r42 = alloca i64
  %r48 = alloca i64
  %r51 = alloca i64
  %r57 = alloca i64
  %r61 = alloca i32
  store ptr %arg_path_s, ptr %r1
  store ptr %arg_bytes_ptr, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = icmp eq ptr %r3, null
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  %r6 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_5)
  ret ptr %r6
if_e_2:
  br label %if_x_3
if_x_3:
  %r7 = load i64, ptr %r5
  %r8 = inttoptr i64 %r7 to ptr
  %r9 = load ptr, ptr %r1
  %r10 = getelementptr inbounds i8, ptr %r9, i64 16
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r11
  %r13 = call i8 @bs_rt_policy_fs_write_ok(ptr %r12)
  %r14 = trunc i64 0 to i8
  %r15 = icmp eq i8 %r13, %r14
  store i64 0, ptr %r16
  br i1 %r15, label %if_t_4, label %if_e_5
if_t_4:
  %r17 = getelementptr inbounds i8, ptr @.str_17, i64 16
  %r18 = load ptr, ptr %r11
  call void @bs_rt_note_denial(ptr %r17, ptr %r18)
  %r19 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_5)
  ret ptr %r19
if_e_5:
  br label %if_x_6
if_x_6:
  %r20 = load i64, ptr %r16
  %r21 = inttoptr i64 %r20 to ptr
  %r22 = call i8 @bs_rt_is_dry_run()
  %r23 = trunc i64 0 to i8
  %r24 = icmp ne i8 %r22, %r23
  store i64 0, ptr %r25
  br i1 %r24, label %if_t_7, label %if_e_8
if_t_7:
  %r26 = call ptr @bs_enum_new(i64 1, i64 0)
  ret ptr %r26
if_e_8:
  br label %if_x_9
if_x_9:
  %r27 = load i64, ptr %r25
  %r28 = inttoptr i64 %r27 to ptr
  %r29 = load ptr, ptr %r11
  call void @bs_rt_ensure_parent_dirs(ptr %r29)
  %r30 = load ptr, ptr %r11
  %r31 = getelementptr inbounds i8, ptr @.str_11, i64 16
  %r32 = call ptr @fopen(ptr %r30, ptr %r31)
  store ptr %r32, ptr %r33
  %r34 = load ptr, ptr %r33
  %r35 = icmp eq ptr %r34, null
  store i64 0, ptr %r36
  br i1 %r35, label %if_t_10, label %if_e_11
if_t_10:
  %r37 = call ptr @bs_fn_runtime_bs_io_bs_make_err(ptr @.str_12)
  ret ptr %r37
if_e_11:
  br label %if_x_12
if_x_12:
  %r38 = load i64, ptr %r36
  %r39 = inttoptr i64 %r38 to ptr
  %r40 = load ptr, ptr %r2
  %r41 = icmp eq ptr %r40, null
  store i64 0, ptr %r42
  br i1 %r41, label %if_t_13, label %if_e_14
if_t_13:
  store i64 0, ptr %r42
  br label %if_x_15
if_e_14:
  %r43 = load ptr, ptr %r2
  %r44 = getelementptr inbounds i8, ptr %r43, i64 12
  %r45 = load i32, ptr %r44
  %r46 = sext i32 %r45 to i64
  store i64 %r46, ptr %r42
  br label %if_x_15
if_x_15:
  %r47 = load i64, ptr %r42
  store i64 %r47, ptr %r48
  %r49 = load i64, ptr %r48
  %r50 = icmp sgt i64 %r49, 0
  store i64 0, ptr %r51
  br i1 %r50, label %if_t_16, label %if_e_17
if_t_16:
  %r52 = load ptr, ptr %r2
  %r53 = getelementptr inbounds i8, ptr %r52, i64 16
  %r54 = load i64, ptr %r48
  %r55 = load ptr, ptr %r33
  %r56 = call i64 @fwrite(ptr %r53, i64 1, i64 %r54, ptr %r55)
  store i64 %r56, ptr %r57
  store i64 0, ptr %r51
  br label %if_x_18
if_e_17:
  br label %if_x_18
if_x_18:
  %r58 = load i64, ptr %r51
  %r59 = load ptr, ptr %r33
  %r60 = call i32 @fclose(ptr %r59)
  store i32 %r60, ptr %r61
  %r62 = call ptr @bs_enum_new(i64 1, i64 0)
  ret ptr %r62
}

define i8 @bs_fs_exists(ptr %arg_path_s) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r10 = alloca ptr
  %r15 = alloca i64
  %r22 = alloca ptr
  %r27 = alloca i64
  %r30 = alloca i32
  store ptr %arg_path_s, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = trunc i64 0 to i8
  ret i8 %r5
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r4
  %r7 = trunc i64 %r6 to i8
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 16
  store ptr %r9, ptr %r10
  %r11 = load ptr, ptr %r10
  %r12 = call i8 @bs_rt_policy_fs_read_ok(ptr %r11)
  %r13 = trunc i64 0 to i8
  %r14 = icmp eq i8 %r12, %r13
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_4, label %if_e_5
if_t_4:
  call void @bs_rt_note_denial(ptr null, ptr null)
  %r16 = trunc i64 0 to i8
  ret i8 %r16
if_e_5:
  br label %if_x_6
if_x_6:
  %r17 = load i64, ptr %r15
  %r18 = trunc i64 %r17 to i8
  %r19 = load ptr, ptr %r10
  %r20 = getelementptr inbounds i8, ptr @.str_7, i64 16
  %r21 = call ptr @fopen(ptr %r19, ptr %r20)
  store ptr %r21, ptr %r22
  %r23 = load ptr, ptr %r22
  %r24 = icmp eq ptr %r23, null
  %r26 = xor i1 %r24, true
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_7, label %if_e_8
if_t_7:
  %r28 = load ptr, ptr %r22
  %r29 = call i32 @fclose(ptr %r28)
  store i32 %r29, ptr %r30
  %r31 = trunc i64 1 to i8
  ret i8 %r31
if_e_8:
  br label %if_x_9
if_x_9:
  %r32 = load i64, ptr %r27
  %r33 = trunc i64 %r32 to i8
  %r34 = trunc i64 0 to i8
  ret i8 %r34
}

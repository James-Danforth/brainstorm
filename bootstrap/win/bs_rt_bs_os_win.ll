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
declare i64 @bs_clock_now_unix()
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
declare i32 @QueryPerformanceCounter(ptr)
declare ptr @realloc(ptr, i64)
declare i32 @UnmapViewOfFile(ptr)
declare i32 @CloseHandle(ptr)
declare i8 @bs_rt_is_dry_run()
declare i32 @QueryPerformanceFrequency(ptr)
declare i32 @_rmdir(ptr)
declare void @free(ptr)
declare i64 @bs_rt_policy_cli()
declare void @exit(i32)
declare i32 @_read(i32, ptr, i32)
declare i32 @rand_s(ptr)
declare i64 @bs_rt_policy_clock()
declare i8 @bs_rt_policy_fs_write_ok(ptr)
declare ptr @malloc(i64)
declare void @bs_rt_note_denial(ptr, ptr)
declare i32 @remove(ptr)

@.str_1 = private constant { i64, i32, i32, [7 x i8] } { i64 -1, i32 1, i32 6, [7 x i8] c"denied\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [10 x i8] } { i64 -1, i32 1, i32 9, [10 x i8] c"Fs.remove\00" }, align 8
@.str_3 = private constant { i64, i32, i32, [14 x i8] } { i64 -1, i32 1, i32 13, [14 x i8] c"remove failed\00" }, align 8
@.str_4 = private constant { i64, i32, i32, [15 x i8] } { i64 -1, i32 1, i32 14, [15 x i8] c"Cli.read_stdin\00" }, align 8

define internal ptr @bs_fn_runtime_bs_os_win_bs_make_err(ptr %arg_msg) {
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

define i64 @bs_clock_now_ms() {
entry:
  %r3 = alloca i64
  %r6 = alloca ptr
  %r9 = alloca i64
  %r13 = alloca i32
  %r17 = alloca i32
  %r20 = alloca i64
  %r24 = alloca i64
  %r28 = alloca i64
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
  %r5 = call ptr @malloc(i64 16)
  store ptr %r5, ptr %r6
  %r7 = load ptr, ptr %r6
  %r8 = icmp eq ptr %r7, null
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_4, label %if_e_5
if_t_4:
  ret i64 0
if_e_5:
  br label %if_x_6
if_x_6:
  %r10 = load i64, ptr %r9
  %r11 = load ptr, ptr %r6
  %r12 = call i32 @QueryPerformanceFrequency(ptr %r11)
  store i32 %r12, ptr %r13
  %r14 = load ptr, ptr %r6
  %r15 = getelementptr inbounds i8, ptr %r14, i64 8
  %r16 = call i32 @QueryPerformanceCounter(ptr %r15)
  store i32 %r16, ptr %r17
  %r18 = load ptr, ptr %r6
  %r19 = load i64, ptr %r18
  store i64 %r19, ptr %r20
  %r21 = load ptr, ptr %r6
  %r22 = getelementptr inbounds i8, ptr %r21, i64 8
  %r23 = load i64, ptr %r22
  store i64 %r23, ptr %r24
  %r25 = load ptr, ptr %r6
  call void @free(ptr %r25)
  %r26 = load i64, ptr %r20
  %r27 = icmp sle i64 %r26, 0
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_7, label %if_e_8
if_t_7:
  ret i64 0
if_e_8:
  br label %if_x_9
if_x_9:
  %r29 = load i64, ptr %r28
  %r30 = load i64, ptr %r24
  %r31 = mul i64 %r30, 1000
  %r32 = load i64, ptr %r20
  %r33 = sdiv i64 %r31, %r32
  ret i64 %r33
}

define ptr @bs_fs_remove(ptr %arg_path_s) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r10 = alloca ptr
  %r15 = alloca i64
  %r24 = alloca i64
  %r32 = alloca i64
  %r40 = alloca i64
  store ptr %arg_path_s, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = call ptr @bs_fn_runtime_bs_os_win_bs_make_err(ptr @.str_1)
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
  %r12 = call i8 @bs_rt_policy_fs_write_ok(ptr %r11)
  %r13 = trunc i64 0 to i8
  %r14 = icmp eq i8 %r12, %r13
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_4, label %if_e_5
if_t_4:
  %r16 = getelementptr inbounds i8, ptr @.str_2, i64 16
  %r17 = load ptr, ptr %r10
  call void @bs_rt_note_denial(ptr %r16, ptr %r17)
  %r18 = call ptr @bs_fn_runtime_bs_os_win_bs_make_err(ptr @.str_1)
  ret ptr %r18
if_e_5:
  br label %if_x_6
if_x_6:
  %r19 = load i64, ptr %r15
  %r20 = inttoptr i64 %r19 to ptr
  %r21 = call i8 @bs_rt_is_dry_run()
  %r22 = trunc i64 0 to i8
  %r23 = icmp ne i8 %r21, %r22
  store i64 0, ptr %r24
  br i1 %r23, label %if_t_7, label %if_e_8
if_t_7:
  %r25 = call ptr @bs_enum_new(i64 1, i64 0)
  ret ptr %r25
if_e_8:
  br label %if_x_9
if_x_9:
  %r26 = load i64, ptr %r24
  %r27 = inttoptr i64 %r26 to ptr
  %r28 = load ptr, ptr %r10
  %r29 = call i32 @remove(ptr %r28)
  %r30 = trunc i64 0 to i32
  %r31 = icmp eq i32 %r29, %r30
  store i64 0, ptr %r32
  br i1 %r31, label %if_t_10, label %if_e_11
if_t_10:
  %r33 = call ptr @bs_enum_new(i64 1, i64 0)
  ret ptr %r33
if_e_11:
  br label %if_x_12
if_x_12:
  %r34 = load i64, ptr %r32
  %r35 = inttoptr i64 %r34 to ptr
  %r36 = load ptr, ptr %r10
  %r37 = call i32 @_rmdir(ptr %r36)
  %r38 = trunc i64 0 to i32
  %r39 = icmp eq i32 %r37, %r38
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_13, label %if_e_14
if_t_13:
  %r41 = call ptr @bs_enum_new(i64 1, i64 0)
  ret ptr %r41
if_e_14:
  br label %if_x_15
if_x_15:
  %r42 = load i64, ptr %r40
  %r43 = inttoptr i64 %r42 to ptr
  %r44 = call ptr @bs_fn_runtime_bs_os_win_bs_make_err(ptr @.str_3)
  ret ptr %r44
}

define void @bs_mmap_unmap(ptr %arg_ptr) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r9 = alloca ptr
  %r13 = alloca ptr
  %r17 = alloca ptr
  %r22 = alloca i64
  %r25 = alloca i32
  %r31 = alloca i64
  %r34 = alloca i32
  %r40 = alloca i64
  %r43 = alloca i32
  store ptr %arg_ptr, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  ret void
if_e_2:
  br label %if_x_3
if_x_3:
  %r5 = load i64, ptr %r4
  %r6 = load ptr, ptr %r1
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  %r8 = load ptr, ptr %r7
  store ptr %r8, ptr %r9
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 32
  %r12 = load ptr, ptr %r11
  store ptr %r12, ptr %r13
  %r14 = load ptr, ptr %r1
  %r15 = getelementptr inbounds i8, ptr %r14, i64 40
  %r16 = load ptr, ptr %r15
  store ptr %r16, ptr %r17
  %r18 = load ptr, ptr %r9
  %r19 = icmp eq ptr %r18, null
  %r21 = xor i1 %r19, true
  store i64 0, ptr %r22
  br i1 %r21, label %if_t_4, label %if_e_5
if_t_4:
  %r23 = load ptr, ptr %r9
  %r24 = call i32 @UnmapViewOfFile(ptr %r23)
  store i32 %r24, ptr %r25
  store i64 0, ptr %r22
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r26 = load i64, ptr %r22
  %r27 = load ptr, ptr %r13
  %r28 = icmp eq ptr %r27, null
  %r30 = xor i1 %r28, true
  store i64 0, ptr %r31
  br i1 %r30, label %if_t_7, label %if_e_8
if_t_7:
  %r32 = load ptr, ptr %r13
  %r33 = call i32 @CloseHandle(ptr %r32)
  store i32 %r33, ptr %r34
  store i64 0, ptr %r31
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r35 = load i64, ptr %r31
  %r36 = load ptr, ptr %r17
  %r37 = icmp eq ptr %r36, null
  %r39 = xor i1 %r37, true
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_10, label %if_e_11
if_t_10:
  %r41 = load ptr, ptr %r17
  %r42 = call i32 @CloseHandle(ptr %r41)
  store i32 %r42, ptr %r43
  store i64 0, ptr %r40
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r44 = load i64, ptr %r40
  ret void
}

define ptr @bs_cli_read_stdin() {
entry:
  %r3 = alloca i64
  %r8 = alloca i64
  %r9 = alloca i64
  %r12 = alloca ptr
  %r15 = alloca i64
  %r29 = alloca i64
  %r32 = alloca i64
  %r40 = alloca i64
  %r46 = alloca ptr
  %r49 = alloca i64
  %r56 = alloca ptr
  %r1 = call i64 @bs_rt_policy_cli()
  %r2 = icmp eq i64 %r1, 0
  store i64 0, ptr %r3
  br i1 %r2, label %if_t_1, label %if_e_2
if_t_1:
  %r4 = getelementptr inbounds i8, ptr @.str_4, i64 16
  call void @bs_rt_note_denial(ptr %r4, ptr null)
  %r5 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r5
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r3
  %r7 = inttoptr i64 %r6 to ptr
  store i64 4096, ptr %r8
  store i64 0, ptr %r9
  %r10 = load i64, ptr %r8
  %r11 = call ptr @malloc(i64 %r10)
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r12
  %r14 = icmp eq ptr %r13, null
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_4, label %if_e_5
if_t_4:
  %r16 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r16
if_e_5:
  br label %if_x_6
if_x_6:
  %r17 = load i64, ptr %r15
  %r18 = inttoptr i64 %r17 to ptr
  br label %w_c_7
w_c_7:
  br i1 true, label %w_b_8, label %w_e_9
w_b_8:
  %r19 = trunc i64 0 to i32
  %r20 = load ptr, ptr %r12
  %r21 = load i64, ptr %r9
  %r22 = getelementptr inbounds i8, ptr %r20, i64 %r21
  %r23 = load i64, ptr %r8
  %r24 = load i64, ptr %r9
  %r25 = sub i64 %r23, %r24
  %r26 = trunc i64 %r25 to i32
  %r27 = call i32 @_read(i32 %r19, ptr %r22, i32 %r26)
  %r28 = sext i32 %r27 to i64
  store i64 %r28, ptr %r29
  %r30 = load i64, ptr %r29
  %r31 = icmp sle i64 %r30, 0
  store i64 0, ptr %r32
  br i1 %r31, label %if_t_10, label %if_e_11
if_t_10:
  br label %w_e_9
if_e_11:
  br label %if_x_12
if_x_12:
  %r33 = load i64, ptr %r32
  %r34 = load i64, ptr %r9
  %r35 = load i64, ptr %r29
  %r36 = add i64 %r34, %r35
  store i64 %r36, ptr %r9
  %r37 = load i64, ptr %r9
  %r38 = load i64, ptr %r8
  %r39 = icmp eq i64 %r37, %r38
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_13, label %if_e_14
if_t_13:
  %r41 = load i64, ptr %r8
  %r42 = mul i64 %r41, 2
  store i64 %r42, ptr %r8
  %r43 = load ptr, ptr %r12
  %r44 = load i64, ptr %r8
  %r45 = call ptr @realloc(ptr %r43, i64 %r44)
  store ptr %r45, ptr %r46
  %r47 = load ptr, ptr %r46
  %r48 = icmp eq ptr %r47, null
  store i64 0, ptr %r49
  br i1 %r48, label %if_t_16, label %if_e_17
if_t_16:
  br label %w_e_9
if_e_17:
  br label %if_x_18
if_x_18:
  %r50 = load i64, ptr %r49
  %r51 = load ptr, ptr %r46
  store ptr %r51, ptr %r12
  store i64 0, ptr %r40
  br label %if_x_15
if_e_14:
  br label %if_x_15
if_x_15:
  %r52 = load i64, ptr %r40
  br label %w_c_7
w_e_9:
  %r53 = load ptr, ptr %r12
  %r54 = load i64, ptr %r9
  %r55 = call ptr @bs_str_new(ptr %r53, i64 %r54)
  store ptr %r55, ptr %r56
  %r57 = load ptr, ptr %r12
  call void @free(ptr %r57)
  %r58 = load ptr, ptr %r56
  ret ptr %r58
}

define internal i64 @bs_fn_runtime_bs_os_win_bs_hex_nib(i64 %arg_n) {
entry:
  %r1 = alloca i64
  %r4 = alloca i64
  store i64 %arg_n, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp slt i64 %r2, 10
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = load i64, ptr %r1
  %r6 = add i64 48, %r5
  store i64 %r6, ptr %r4
  br label %if_x_3
if_e_2:
  %r7 = load i64, ptr %r1
  %r8 = add i64 87, %r7
  store i64 %r8, ptr %r4
  br label %if_x_3
if_x_3:
  %r9 = load i64, ptr %r4
  ret i64 %r9
}

define ptr @bs_crypto_random_hex(i64 %arg_n_in) {
entry:
  %r1 = alloca i64
  %r4 = alloca i64
  %r10 = alloca i64
  %r13 = alloca i64
  %r18 = alloca ptr
  %r20 = alloca ptr
  %r21 = alloca i1
  %r27 = alloca i64
  %r30 = alloca i64
  %r38 = alloca i64
  %r41 = alloca i64
  %r42 = alloca i1
  %r54 = alloca i64
  %r80 = alloca ptr
  store i64 %arg_n_in, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp sle i64 %r2, 0
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r5
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r4
  %r7 = inttoptr i64 %r6 to ptr
  %r8 = load i64, ptr %r1
  %r9 = icmp sgt i64 %r8, 1024
  store i64 0, ptr %r10
  br i1 %r9, label %if_t_4, label %if_e_5
if_t_4:
  store i64 1024, ptr %r10
  br label %if_x_6
if_e_5:
  %r11 = load i64, ptr %r1
  store i64 %r11, ptr %r10
  br label %if_x_6
if_x_6:
  %r12 = load i64, ptr %r10
  store i64 %r12, ptr %r13
  %r14 = load i64, ptr %r13
  %r15 = mul i64 %r14, 2
  %r16 = add i64 %r15, 1
  %r17 = call ptr @malloc(i64 %r16)
  store ptr %r17, ptr %r18
  %r19 = call ptr @malloc(i64 8)
  store ptr %r19, ptr %r20
  %r22 = load ptr, ptr %r18
  %r23 = icmp eq ptr %r22, null
  store i1 %r23, ptr %r21
  br i1 %r23, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r24 = load ptr, ptr %r20
  %r25 = icmp eq ptr %r24, null
  store i1 %r25, ptr %r21
  br label %sc_end_8
sc_end_8:
  %r26 = load i1, ptr %r21
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_9, label %if_e_10
if_t_9:
  %r28 = trunc i64 1 to i32
  call void @exit(i32 %r28)
  store i64 0, ptr %r27
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r29 = load i64, ptr %r27
  store i64 0, ptr %r30
  br label %w_c_12
w_c_12:
  %r31 = load i64, ptr %r30
  %r32 = load i64, ptr %r13
  %r33 = icmp slt i64 %r31, %r32
  br i1 %r33, label %w_b_13, label %w_e_14
w_b_13:
  %r34 = load ptr, ptr %r20
  %r35 = call i32 @rand_s(ptr %r34)
  %r36 = trunc i64 0 to i32
  %r37 = icmp ne i32 %r35, %r36
  store i64 0, ptr %r38
  br i1 %r37, label %if_t_15, label %if_e_16
if_t_15:
  %r39 = trunc i64 1 to i32
  call void @exit(i32 %r39)
  store i64 0, ptr %r38
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r40 = load i64, ptr %r38
  store i64 0, ptr %r41
  br label %w_c_18
w_c_18:
  %r43 = load i64, ptr %r41
  %r44 = icmp slt i64 %r43, 4
  store i1 %r44, ptr %r42
  br i1 %r44, label %sc_rhs_21, label %sc_end_22
sc_rhs_21:
  %r45 = load i64, ptr %r30
  %r46 = load i64, ptr %r13
  %r47 = icmp slt i64 %r45, %r46
  store i1 %r47, ptr %r42
  br label %sc_end_22
sc_end_22:
  %r48 = load i1, ptr %r42
  br i1 %r48, label %w_b_19, label %w_e_20
w_b_19:
  %r49 = load ptr, ptr %r20
  %r50 = load i64, ptr %r41
  %r51 = getelementptr inbounds i8, ptr %r49, i64 %r50
  %r52 = load i8, ptr %r51
  %r53 = zext i8 %r52 to i64
  store i64 %r53, ptr %r54
  %r55 = load ptr, ptr %r18
  %r56 = load i64, ptr %r30
  %r57 = mul i64 %r56, 2
  %r58 = getelementptr inbounds i8, ptr %r55, i64 %r57
  %r59 = load i64, ptr %r54
  %r60 = ashr i64 %r59, 4
  %r61 = call i64 @bs_fn_runtime_bs_os_win_bs_hex_nib(i64 %r60)
  %r62 = trunc i64 %r61 to i8
  store i8 %r62, ptr %r58
  %r63 = load ptr, ptr %r18
  %r64 = load i64, ptr %r30
  %r65 = mul i64 %r64, 2
  %r66 = add i64 %r65, 1
  %r67 = getelementptr inbounds i8, ptr %r63, i64 %r66
  %r68 = load i64, ptr %r54
  %r69 = and i64 %r68, 15
  %r70 = call i64 @bs_fn_runtime_bs_os_win_bs_hex_nib(i64 %r69)
  %r71 = trunc i64 %r70 to i8
  store i8 %r71, ptr %r67
  %r72 = load i64, ptr %r30
  %r73 = add i64 %r72, 1
  store i64 %r73, ptr %r30
  %r74 = load i64, ptr %r41
  %r75 = add i64 %r74, 1
  store i64 %r75, ptr %r41
  br label %w_c_18
w_e_20:
  br label %w_c_12
w_e_14:
  %r76 = load ptr, ptr %r18
  %r77 = load i64, ptr %r13
  %r78 = mul i64 %r77, 2
  %r79 = call ptr @bs_str_new(ptr %r76, i64 %r78)
  store ptr %r79, ptr %r80
  %r81 = load ptr, ptr %r20
  call void @free(ptr %r81)
  %r82 = load ptr, ptr %r18
  call void @free(ptr %r82)
  %r83 = load ptr, ptr %r80
  ret ptr %r83
}

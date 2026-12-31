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
declare ptr @memcpy(ptr, ptr, i64)
declare ptr @realloc(ptr, i64)
declare void @exit(i32)
declare ptr @malloc(i64)



define internal i64 @bs_fn_runtime_bs_strbuf_bs_strbuf_reserve(ptr %arg_sb, i64 %arg_need) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r5 = alloca i64
  %r11 = alloca i64
  %r15 = alloca i64
  %r25 = alloca ptr
  %r29 = alloca ptr
  %r32 = alloca i64
  store ptr %arg_sb, ptr %r1
  store i64 %arg_need, ptr %r2
  %r3 = load i64, ptr %r2
  %r4 = icmp sgt i64 %r3, 2147483646
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  %r6 = trunc i64 1 to i32
  call void @exit(i32 %r6)
  store i64 0, ptr %r5
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r7 = load i64, ptr %r5
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 32
  %r10 = load i64, ptr %r9
  store i64 %r10, ptr %r11
  %r12 = load i64, ptr %r2
  %r13 = load i64, ptr %r11
  %r14 = icmp sle i64 %r12, %r13
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_4, label %if_e_5
if_t_4:
  ret i64 0
if_e_5:
  br label %if_x_6
if_x_6:
  %r16 = load i64, ptr %r15
  br label %w_c_7
w_c_7:
  %r17 = load i64, ptr %r11
  %r18 = load i64, ptr %r2
  %r19 = icmp slt i64 %r17, %r18
  br i1 %r19, label %w_b_8, label %w_e_9
w_b_8:
  %r20 = load i64, ptr %r11
  %r21 = mul i64 %r20, 2
  store i64 %r21, ptr %r11
  br label %w_c_7
w_e_9:
  %r22 = load ptr, ptr %r1
  %r23 = getelementptr inbounds i8, ptr %r22, i64 16
  %r24 = load ptr, ptr %r23
  store ptr %r24, ptr %r25
  %r26 = load ptr, ptr %r25
  %r27 = load i64, ptr %r11
  %r28 = call ptr @realloc(ptr %r26, i64 %r27)
  store ptr %r28, ptr %r29
  %r30 = load ptr, ptr %r29
  %r31 = icmp eq ptr %r30, null
  store i64 0, ptr %r32
  br i1 %r31, label %if_t_10, label %if_e_11
if_t_10:
  %r33 = trunc i64 1 to i32
  call void @exit(i32 %r33)
  store i64 0, ptr %r32
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r34 = load i64, ptr %r32
  %r35 = load ptr, ptr %r1
  %r36 = getelementptr inbounds i8, ptr %r35, i64 16
  %r37 = load ptr, ptr %r29
  store ptr %r37, ptr %r36
  %r38 = load ptr, ptr %r1
  %r39 = getelementptr inbounds i8, ptr %r38, i64 32
  %r40 = load i64, ptr %r11
  store i64 %r40, ptr %r39
  ret i64 0
}

define ptr @bs_strbuf_new() {
entry:
  %r4 = alloca ptr
  %r5 = alloca i64
  %r8 = alloca ptr
  %r11 = alloca i64
  %r1 = trunc i64 11 to i32
  %r2 = trunc i64 0 to i32
  %r3 = call ptr @bs_alloc(i32 %r1, i32 %r2, i64 24)
  store ptr %r3, ptr %r4
  store i64 128, ptr %r5
  %r6 = load i64, ptr %r5
  %r7 = call ptr @malloc(i64 %r6)
  store ptr %r7, ptr %r8
  %r9 = load ptr, ptr %r8
  %r10 = icmp eq ptr %r9, null
  store i64 0, ptr %r11
  br i1 %r10, label %if_t_1, label %if_e_2
if_t_1:
  %r12 = trunc i64 1 to i32
  call void @exit(i32 %r12)
  store i64 0, ptr %r11
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r13 = load i64, ptr %r11
  %r14 = load ptr, ptr %r4
  %r15 = getelementptr inbounds i8, ptr %r14, i64 16
  %r16 = load ptr, ptr %r8
  store ptr %r16, ptr %r15
  %r17 = load ptr, ptr %r4
  %r18 = getelementptr inbounds i8, ptr %r17, i64 24
  store i64 0, ptr %r18
  %r19 = load ptr, ptr %r4
  %r20 = getelementptr inbounds i8, ptr %r19, i64 32
  %r21 = load i64, ptr %r5
  store i64 %r21, ptr %r20
  %r22 = load ptr, ptr %r4
  ret ptr %r22
}

define void @bs_strbuf_push(ptr %arg_sb, ptr %arg_s_ptr) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r9 = alloca i64
  %r15 = alloca i64
  %r18 = alloca i64
  %r23 = alloca i64
  %r27 = alloca i64
  %r36 = alloca ptr
  %r42 = alloca ptr
  store ptr %arg_sb, ptr %r1
  store ptr %arg_s_ptr, ptr %r2
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  store i1 %r5, ptr %r3
  br i1 %r5, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r6 = load ptr, ptr %r2
  %r7 = icmp eq ptr %r6, null
  store i1 %r7, ptr %r3
  br label %sc_end_2
sc_end_2:
  %r8 = load i1, ptr %r3
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_3, label %if_e_4
if_t_3:
  ret void
if_e_4:
  br label %if_x_5
if_x_5:
  %r10 = load i64, ptr %r9
  %r11 = load ptr, ptr %r2
  %r12 = getelementptr inbounds i8, ptr %r11, i64 12
  %r13 = load i32, ptr %r12
  %r14 = sext i32 %r13 to i64
  store i64 %r14, ptr %r15
  %r16 = load i64, ptr %r15
  %r17 = icmp sle i64 %r16, 0
  store i64 0, ptr %r18
  br i1 %r17, label %if_t_6, label %if_e_7
if_t_6:
  ret void
if_e_7:
  br label %if_x_8
if_x_8:
  %r19 = load i64, ptr %r18
  %r20 = load ptr, ptr %r1
  %r21 = getelementptr inbounds i8, ptr %r20, i64 24
  %r22 = load i64, ptr %r21
  store i64 %r22, ptr %r23
  %r24 = load i64, ptr %r23
  %r25 = load i64, ptr %r15
  %r26 = add i64 %r24, %r25
  store i64 %r26, ptr %r27
  %r28 = load ptr, ptr %r1
  %r29 = load i64, ptr %r27
  %r30 = call i64 @bs_fn_runtime_bs_strbuf_bs_strbuf_reserve(ptr %r28, i64 %r29)
  %r31 = load ptr, ptr %r1
  %r32 = getelementptr inbounds i8, ptr %r31, i64 16
  %r33 = load ptr, ptr %r32
  %r34 = load i64, ptr %r23
  %r35 = getelementptr inbounds i8, ptr %r33, i64 %r34
  store ptr %r35, ptr %r36
  %r37 = load ptr, ptr %r36
  %r38 = load ptr, ptr %r2
  %r39 = getelementptr inbounds i8, ptr %r38, i64 16
  %r40 = load i64, ptr %r15
  %r41 = call ptr @memcpy(ptr %r37, ptr %r39, i64 %r40)
  store ptr %r41, ptr %r42
  %r43 = load ptr, ptr %r1
  %r44 = getelementptr inbounds i8, ptr %r43, i64 24
  %r45 = load i64, ptr %r27
  store i64 %r45, ptr %r44
  %r46 = load ptr, ptr %r1
  %r47 = getelementptr inbounds i8, ptr %r46, i64 12
  %r48 = load i64, ptr %r27
  %r49 = trunc i64 %r48 to i32
  store i32 %r49, ptr %r47
  ret void
}

define void @bs_strbuf_push_line(ptr %arg_sb, ptr %arg_s_ptr) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca i64
  %r7 = alloca i64
  %r12 = alloca i64
  %r21 = alloca i64
  %r26 = alloca i64
  %r35 = alloca ptr
  %r38 = alloca i64
  %r44 = alloca ptr
  store ptr %arg_sb, ptr %r1
  store ptr %arg_s_ptr, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = icmp eq ptr %r3, null
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  ret void
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r5
  store i64 0, ptr %r7
  %r8 = load ptr, ptr %r2
  %r9 = icmp eq ptr %r8, null
  %r11 = xor i1 %r9, true
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_4, label %if_e_5
if_t_4:
  %r13 = load ptr, ptr %r2
  %r14 = getelementptr inbounds i8, ptr %r13, i64 12
  %r15 = load i32, ptr %r14
  %r16 = sext i32 %r15 to i64
  store i64 %r16, ptr %r7
  store i64 0, ptr %r12
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r17 = load i64, ptr %r12
  %r18 = load ptr, ptr %r1
  %r19 = getelementptr inbounds i8, ptr %r18, i64 24
  %r20 = load i64, ptr %r19
  store i64 %r20, ptr %r21
  %r22 = load i64, ptr %r21
  %r23 = load i64, ptr %r7
  %r24 = add i64 %r22, %r23
  %r25 = add i64 %r24, 1
  store i64 %r25, ptr %r26
  %r27 = load ptr, ptr %r1
  %r28 = load i64, ptr %r26
  %r29 = call i64 @bs_fn_runtime_bs_strbuf_bs_strbuf_reserve(ptr %r27, i64 %r28)
  %r30 = load ptr, ptr %r1
  %r31 = getelementptr inbounds i8, ptr %r30, i64 16
  %r32 = load ptr, ptr %r31
  %r33 = load i64, ptr %r21
  %r34 = getelementptr inbounds i8, ptr %r32, i64 %r33
  store ptr %r34, ptr %r35
  %r36 = load i64, ptr %r7
  %r37 = icmp sgt i64 %r36, 0
  store i64 0, ptr %r38
  br i1 %r37, label %if_t_7, label %if_e_8
if_t_7:
  %r39 = load ptr, ptr %r35
  %r40 = load ptr, ptr %r2
  %r41 = getelementptr inbounds i8, ptr %r40, i64 16
  %r42 = load i64, ptr %r7
  %r43 = call ptr @memcpy(ptr %r39, ptr %r41, i64 %r42)
  store ptr %r43, ptr %r44
  store i64 0, ptr %r38
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r45 = load i64, ptr %r38
  %r46 = load ptr, ptr %r35
  %r47 = load i64, ptr %r7
  %r48 = getelementptr inbounds i8, ptr %r46, i64 %r47
  %r49 = trunc i64 10 to i8
  store i8 %r49, ptr %r48
  %r50 = load ptr, ptr %r1
  %r51 = getelementptr inbounds i8, ptr %r50, i64 24
  %r52 = load i64, ptr %r26
  store i64 %r52, ptr %r51
  %r53 = load ptr, ptr %r1
  %r54 = getelementptr inbounds i8, ptr %r53, i64 12
  %r55 = load i64, ptr %r26
  %r56 = trunc i64 %r55 to i32
  store i32 %r56, ptr %r54
  ret void
}

define void @bs_strbuf_push_int(ptr %arg_sb, i64 %arg_v) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r5 = alloca i64
  %r10 = alloca i64
  %r18 = alloca ptr
  %r20 = alloca i64
  %r22 = alloca i64
  %r25 = alloca i64
  %r33 = alloca i64
  %r37 = alloca i64
  %r63 = alloca i64
  %r66 = alloca i64
  %r75 = alloca i64
  %r81 = alloca i64
  %r97 = alloca i64
  %r100 = alloca i64
  %r121 = alloca i64
  %r124 = alloca i64
  %r133 = alloca i64
  %r139 = alloca i64
  store ptr %arg_sb, ptr %r1
  store i64 %arg_v, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = icmp eq ptr %r3, null
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  ret void
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r5
  %r7 = load ptr, ptr %r1
  %r8 = getelementptr inbounds i8, ptr %r7, i64 24
  %r9 = load i64, ptr %r8
  store i64 %r9, ptr %r10
  %r11 = load ptr, ptr %r1
  %r12 = load i64, ptr %r10
  %r13 = add i64 %r12, 24
  %r14 = call i64 @bs_fn_runtime_bs_strbuf_bs_strbuf_reserve(ptr %r11, i64 %r13)
  %r15 = load ptr, ptr %r1
  %r16 = getelementptr inbounds i8, ptr %r15, i64 16
  %r17 = load ptr, ptr %r16
  store ptr %r17, ptr %r18
  %r19 = load i64, ptr %r10
  store i64 %r19, ptr %r20
  %r21 = load i64, ptr %r2
  store i64 %r21, ptr %r22
  %r23 = load i64, ptr %r2
  %r24 = icmp slt i64 %r23, 0
  store i64 0, ptr %r25
  br i1 %r24, label %if_t_4, label %if_e_5
if_t_4:
  %r26 = load ptr, ptr %r18
  %r27 = load i64, ptr %r20
  %r28 = getelementptr inbounds i8, ptr %r26, i64 %r27
  %r29 = trunc i64 45 to i8
  store i8 %r29, ptr %r28
  %r30 = load i64, ptr %r20
  %r31 = add i64 %r30, 1
  store i64 %r31, ptr %r20
  %r32 = load i64, ptr %r20
  store i64 %r32, ptr %r33
  %r34 = load i64, ptr %r2
  %r35 = srem i64 %r34, 10
  %r36 = sub i64 0, %r35
  store i64 %r36, ptr %r37
  %r38 = load ptr, ptr %r18
  %r39 = load i64, ptr %r20
  %r40 = getelementptr inbounds i8, ptr %r38, i64 %r39
  %r41 = load i64, ptr %r37
  %r42 = add i64 48, %r41
  %r43 = trunc i64 %r42 to i8
  store i8 %r43, ptr %r40
  %r44 = load i64, ptr %r20
  %r45 = add i64 %r44, 1
  store i64 %r45, ptr %r20
  %r46 = load i64, ptr %r2
  %r47 = sdiv i64 %r46, 10
  %r48 = sub i64 0, %r47
  store i64 %r48, ptr %r22
  br label %w_c_7
w_c_7:
  %r49 = load i64, ptr %r22
  %r50 = icmp sgt i64 %r49, 0
  br i1 %r50, label %w_b_8, label %w_e_9
w_b_8:
  %r51 = load ptr, ptr %r18
  %r52 = load i64, ptr %r20
  %r53 = getelementptr inbounds i8, ptr %r51, i64 %r52
  %r54 = load i64, ptr %r22
  %r55 = srem i64 %r54, 10
  %r56 = add i64 48, %r55
  %r57 = trunc i64 %r56 to i8
  store i8 %r57, ptr %r53
  %r58 = load i64, ptr %r20
  %r59 = add i64 %r58, 1
  store i64 %r59, ptr %r20
  %r60 = load i64, ptr %r22
  %r61 = sdiv i64 %r60, 10
  store i64 %r61, ptr %r22
  br label %w_c_7
w_e_9:
  %r62 = load i64, ptr %r33
  store i64 %r62, ptr %r63
  %r64 = load i64, ptr %r20
  %r65 = sub i64 %r64, 1
  store i64 %r65, ptr %r66
  br label %w_c_10
w_c_10:
  %r67 = load i64, ptr %r63
  %r68 = load i64, ptr %r66
  %r69 = icmp slt i64 %r67, %r68
  br i1 %r69, label %w_b_11, label %w_e_12
w_b_11:
  %r70 = load ptr, ptr %r18
  %r71 = load i64, ptr %r63
  %r72 = getelementptr inbounds i8, ptr %r70, i64 %r71
  %r73 = load i8, ptr %r72
  %r74 = zext i8 %r73 to i64
  store i64 %r74, ptr %r75
  %r76 = load ptr, ptr %r18
  %r77 = load i64, ptr %r66
  %r78 = getelementptr inbounds i8, ptr %r76, i64 %r77
  %r79 = load i8, ptr %r78
  %r80 = zext i8 %r79 to i64
  store i64 %r80, ptr %r81
  %r82 = load ptr, ptr %r18
  %r83 = load i64, ptr %r63
  %r84 = getelementptr inbounds i8, ptr %r82, i64 %r83
  %r85 = load i64, ptr %r81
  %r86 = trunc i64 %r85 to i8
  store i8 %r86, ptr %r84
  %r87 = load ptr, ptr %r18
  %r88 = load i64, ptr %r66
  %r89 = getelementptr inbounds i8, ptr %r87, i64 %r88
  %r90 = load i64, ptr %r75
  %r91 = trunc i64 %r90 to i8
  store i8 %r91, ptr %r89
  %r92 = load i64, ptr %r63
  %r93 = add i64 %r92, 1
  store i64 %r93, ptr %r63
  %r94 = load i64, ptr %r66
  %r95 = sub i64 %r94, 1
  store i64 %r95, ptr %r66
  br label %w_c_10
w_e_12:
  store i64 0, ptr %r25
  br label %if_x_6
if_e_5:
  %r96 = load i64, ptr %r20
  store i64 %r96, ptr %r97
  %r98 = load i64, ptr %r22
  %r99 = icmp eq i64 %r98, 0
  store i64 0, ptr %r100
  br i1 %r99, label %if_t_13, label %if_e_14
if_t_13:
  %r101 = load ptr, ptr %r18
  %r102 = load i64, ptr %r20
  %r103 = getelementptr inbounds i8, ptr %r101, i64 %r102
  %r104 = trunc i64 48 to i8
  store i8 %r104, ptr %r103
  %r105 = load i64, ptr %r20
  %r106 = add i64 %r105, 1
  store i64 %r106, ptr %r20
  store i64 0, ptr %r100
  br label %if_x_15
if_e_14:
  br label %w_c_16
w_c_16:
  %r107 = load i64, ptr %r22
  %r108 = icmp sgt i64 %r107, 0
  br i1 %r108, label %w_b_17, label %w_e_18
w_b_17:
  %r109 = load ptr, ptr %r18
  %r110 = load i64, ptr %r20
  %r111 = getelementptr inbounds i8, ptr %r109, i64 %r110
  %r112 = load i64, ptr %r22
  %r113 = srem i64 %r112, 10
  %r114 = add i64 48, %r113
  %r115 = trunc i64 %r114 to i8
  store i8 %r115, ptr %r111
  %r116 = load i64, ptr %r20
  %r117 = add i64 %r116, 1
  store i64 %r117, ptr %r20
  %r118 = load i64, ptr %r22
  %r119 = sdiv i64 %r118, 10
  store i64 %r119, ptr %r22
  br label %w_c_16
w_e_18:
  %r120 = load i64, ptr %r97
  store i64 %r120, ptr %r121
  %r122 = load i64, ptr %r20
  %r123 = sub i64 %r122, 1
  store i64 %r123, ptr %r124
  br label %w_c_19
w_c_19:
  %r125 = load i64, ptr %r121
  %r126 = load i64, ptr %r124
  %r127 = icmp slt i64 %r125, %r126
  br i1 %r127, label %w_b_20, label %w_e_21
w_b_20:
  %r128 = load ptr, ptr %r18
  %r129 = load i64, ptr %r121
  %r130 = getelementptr inbounds i8, ptr %r128, i64 %r129
  %r131 = load i8, ptr %r130
  %r132 = zext i8 %r131 to i64
  store i64 %r132, ptr %r133
  %r134 = load ptr, ptr %r18
  %r135 = load i64, ptr %r124
  %r136 = getelementptr inbounds i8, ptr %r134, i64 %r135
  %r137 = load i8, ptr %r136
  %r138 = zext i8 %r137 to i64
  store i64 %r138, ptr %r139
  %r140 = load ptr, ptr %r18
  %r141 = load i64, ptr %r121
  %r142 = getelementptr inbounds i8, ptr %r140, i64 %r141
  %r143 = load i64, ptr %r139
  %r144 = trunc i64 %r143 to i8
  store i8 %r144, ptr %r142
  %r145 = load ptr, ptr %r18
  %r146 = load i64, ptr %r124
  %r147 = getelementptr inbounds i8, ptr %r145, i64 %r146
  %r148 = load i64, ptr %r133
  %r149 = trunc i64 %r148 to i8
  store i8 %r149, ptr %r147
  %r150 = load i64, ptr %r121
  %r151 = add i64 %r150, 1
  store i64 %r151, ptr %r121
  %r152 = load i64, ptr %r124
  %r153 = sub i64 %r152, 1
  store i64 %r153, ptr %r124
  br label %w_c_19
w_e_21:
  store i64 0, ptr %r100
  br label %if_x_15
if_x_15:
  %r154 = load i64, ptr %r100
  store i64 %r154, ptr %r25
  br label %if_x_6
if_x_6:
  %r155 = load i64, ptr %r25
  %r156 = load ptr, ptr %r1
  %r157 = getelementptr inbounds i8, ptr %r156, i64 24
  %r158 = load i64, ptr %r20
  store i64 %r158, ptr %r157
  %r159 = load ptr, ptr %r1
  %r160 = getelementptr inbounds i8, ptr %r159, i64 12
  %r161 = load i64, ptr %r20
  %r162 = trunc i64 %r161 to i32
  store i32 %r162, ptr %r160
  ret void
}

define void @bs_strbuf_push_byte(ptr %arg_sb, i64 %arg_b) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r5 = alloca i64
  %r10 = alloca i64
  %r13 = alloca i64
  store ptr %arg_sb, ptr %r1
  store i64 %arg_b, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = icmp eq ptr %r3, null
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  ret void
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r5
  %r7 = load ptr, ptr %r1
  %r8 = getelementptr inbounds i8, ptr %r7, i64 24
  %r9 = load i64, ptr %r8
  store i64 %r9, ptr %r10
  %r11 = load i64, ptr %r10
  %r12 = add i64 %r11, 1
  store i64 %r12, ptr %r13
  %r14 = load ptr, ptr %r1
  %r15 = load i64, ptr %r13
  %r16 = call i64 @bs_fn_runtime_bs_strbuf_bs_strbuf_reserve(ptr %r14, i64 %r15)
  %r17 = load ptr, ptr %r1
  %r18 = getelementptr inbounds i8, ptr %r17, i64 16
  %r19 = load ptr, ptr %r18
  %r20 = load i64, ptr %r10
  %r21 = getelementptr inbounds i8, ptr %r19, i64 %r20
  %r22 = load i64, ptr %r2
  %r23 = and i64 %r22, 255
  %r24 = trunc i64 %r23 to i8
  store i8 %r24, ptr %r21
  %r25 = load ptr, ptr %r1
  %r26 = getelementptr inbounds i8, ptr %r25, i64 24
  %r27 = load i64, ptr %r13
  store i64 %r27, ptr %r26
  %r28 = load ptr, ptr %r1
  %r29 = getelementptr inbounds i8, ptr %r28, i64 12
  %r30 = load i64, ptr %r13
  %r31 = trunc i64 %r30 to i32
  store i32 %r31, ptr %r29
  ret void
}

define i64 @bs_strbuf_len(ptr %arg_sb) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  store ptr %arg_sb, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  ret i64 0
if_e_2:
  br label %if_x_3
if_x_3:
  %r5 = load i64, ptr %r4
  %r6 = load ptr, ptr %r1
  %r7 = getelementptr inbounds i8, ptr %r6, i64 24
  %r8 = load i64, ptr %r7
  ret i64 %r8
}

define ptr @bs_strbuf_to_str(ptr %arg_sb) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  store ptr %arg_sb, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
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
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 16
  %r10 = load ptr, ptr %r9
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 24
  %r13 = load i64, ptr %r12
  %r14 = call ptr @bs_str_new(ptr %r10, i64 %r13)
  ret ptr %r14
}

define void @bs_strbuf_clear(ptr %arg_sb) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  store ptr %arg_sb, ptr %r1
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
  %r7 = getelementptr inbounds i8, ptr %r6, i64 24
  store i64 0, ptr %r7
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 12
  %r10 = trunc i64 0 to i32
  store i32 %r10, ptr %r9
  ret void
}

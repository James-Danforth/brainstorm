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
declare ptr @memcpy(ptr, ptr, i64)
declare ptr @realloc(ptr, i64)
declare void @exit(i32)
declare ptr @malloc(i64)



define ptr @bs_intbuf_from_list(ptr %arg_list) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r7 = alloca i64
  %r19 = alloca ptr
  %r22 = alloca i64
  %r26 = alloca ptr
  %r33 = alloca ptr
  store ptr %arg_list, ptr %r1
  store i64 0, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = icmp eq ptr %r3, null
  %r6 = xor i1 %r4, true
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 12
  %r10 = load i32, ptr %r9
  %r11 = sext i32 %r10 to i64
  store i64 %r11, ptr %r2
  store i64 0, ptr %r7
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r12 = load i64, ptr %r7
  %r13 = trunc i64 3 to i32
  %r14 = load i64, ptr %r2
  %r15 = trunc i64 %r14 to i32
  %r16 = load i64, ptr %r2
  %r17 = mul i64 %r16, 8
  %r18 = call ptr @bs_alloc(i32 %r13, i32 %r15, i64 %r17)
  store ptr %r18, ptr %r19
  %r20 = load i64, ptr %r2
  %r21 = icmp sgt i64 %r20, 0
  store i64 0, ptr %r22
  br i1 %r21, label %if_t_4, label %if_e_5
if_t_4:
  %r23 = load ptr, ptr %r1
  %r24 = getelementptr inbounds i8, ptr %r23, i64 24
  %r25 = load ptr, ptr %r24
  store ptr %r25, ptr %r26
  %r27 = load ptr, ptr %r19
  %r28 = getelementptr inbounds i8, ptr %r27, i64 16
  %r29 = load ptr, ptr %r26
  %r30 = load i64, ptr %r2
  %r31 = mul i64 %r30, 8
  %r32 = call ptr @memcpy(ptr %r28, ptr %r29, i64 %r31)
  store ptr %r32, ptr %r33
  store i64 0, ptr %r22
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r34 = load i64, ptr %r22
  %r35 = load ptr, ptr %r19
  ret ptr %r35
}

define ptr @bs_floatbuf_from_list(ptr %arg_list) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r7 = alloca i64
  %r19 = alloca ptr
  %r22 = alloca i64
  %r26 = alloca ptr
  %r33 = alloca ptr
  store ptr %arg_list, ptr %r1
  store i64 0, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = icmp eq ptr %r3, null
  %r6 = xor i1 %r4, true
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 12
  %r10 = load i32, ptr %r9
  %r11 = sext i32 %r10 to i64
  store i64 %r11, ptr %r2
  store i64 0, ptr %r7
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r12 = load i64, ptr %r7
  %r13 = trunc i64 4 to i32
  %r14 = load i64, ptr %r2
  %r15 = trunc i64 %r14 to i32
  %r16 = load i64, ptr %r2
  %r17 = mul i64 %r16, 8
  %r18 = call ptr @bs_alloc(i32 %r13, i32 %r15, i64 %r17)
  store ptr %r18, ptr %r19
  %r20 = load i64, ptr %r2
  %r21 = icmp sgt i64 %r20, 0
  store i64 0, ptr %r22
  br i1 %r21, label %if_t_4, label %if_e_5
if_t_4:
  %r23 = load ptr, ptr %r1
  %r24 = getelementptr inbounds i8, ptr %r23, i64 24
  %r25 = load ptr, ptr %r24
  store ptr %r25, ptr %r26
  %r27 = load ptr, ptr %r19
  %r28 = getelementptr inbounds i8, ptr %r27, i64 16
  %r29 = load ptr, ptr %r26
  %r30 = load i64, ptr %r2
  %r31 = mul i64 %r30, 8
  %r32 = call ptr @memcpy(ptr %r28, ptr %r29, i64 %r31)
  store ptr %r32, ptr %r33
  store i64 0, ptr %r22
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r34 = load i64, ptr %r22
  %r35 = load ptr, ptr %r19
  ret ptr %r35
}

define internal i64 @bs_fn_runtime_bs_bytebuf_bs_bytebuf_reserve(ptr %arg_bb, i64 %arg_need) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r6 = alloca i64
  %r10 = alloca i64
  %r20 = alloca ptr
  %r24 = alloca ptr
  %r27 = alloca i64
  store ptr %arg_bb, ptr %r1
  store i64 %arg_need, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 32
  %r5 = load i64, ptr %r4
  store i64 %r5, ptr %r6
  %r7 = load i64, ptr %r2
  %r8 = load i64, ptr %r6
  %r9 = icmp sle i64 %r7, %r8
  store i64 0, ptr %r10
  br i1 %r9, label %if_t_1, label %if_e_2
if_t_1:
  ret i64 0
if_e_2:
  br label %if_x_3
if_x_3:
  %r11 = load i64, ptr %r10
  br label %w_c_4
w_c_4:
  %r12 = load i64, ptr %r6
  %r13 = load i64, ptr %r2
  %r14 = icmp slt i64 %r12, %r13
  br i1 %r14, label %w_b_5, label %w_e_6
w_b_5:
  %r15 = load i64, ptr %r6
  %r16 = mul i64 %r15, 2
  store i64 %r16, ptr %r6
  br label %w_c_4
w_e_6:
  %r17 = load ptr, ptr %r1
  %r18 = getelementptr inbounds i8, ptr %r17, i64 16
  %r19 = load ptr, ptr %r18
  store ptr %r19, ptr %r20
  %r21 = load ptr, ptr %r20
  %r22 = load i64, ptr %r6
  %r23 = call ptr @realloc(ptr %r21, i64 %r22)
  store ptr %r23, ptr %r24
  %r25 = load ptr, ptr %r24
  %r26 = icmp eq ptr %r25, null
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_7, label %if_e_8
if_t_7:
  %r28 = trunc i64 1 to i32
  call void @exit(i32 %r28)
  store i64 0, ptr %r27
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r29 = load i64, ptr %r27
  %r30 = load ptr, ptr %r1
  %r31 = getelementptr inbounds i8, ptr %r30, i64 16
  %r32 = load ptr, ptr %r24
  store ptr %r32, ptr %r31
  %r33 = load ptr, ptr %r1
  %r34 = getelementptr inbounds i8, ptr %r33, i64 32
  %r35 = load i64, ptr %r6
  store i64 %r35, ptr %r34
  ret i64 0
}

define ptr @bs_bytebuf_new() {
entry:
  %r4 = alloca ptr
  %r5 = alloca i64
  %r8 = alloca ptr
  %r11 = alloca i64
  %r1 = trunc i64 9 to i32
  %r2 = trunc i64 0 to i32
  %r3 = call ptr @bs_alloc(i32 %r1, i32 %r2, i64 24)
  store ptr %r3, ptr %r4
  store i64 64, ptr %r5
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

define void @bs_bytebuf_push(ptr %arg_bb, i64 %arg_b) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r5 = alloca i64
  %r10 = alloca i64
  %r13 = alloca i64
  store ptr %arg_bb, ptr %r1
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
  %r16 = call i64 @bs_fn_runtime_bs_bytebuf_bs_bytebuf_reserve(ptr %r14, i64 %r15)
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

define void @bs_bytebuf_push_bytes(ptr %arg_bb, ptr %arg_bs) {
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
  store ptr %arg_bb, ptr %r1
  store ptr %arg_bs, ptr %r2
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
  %r30 = call i64 @bs_fn_runtime_bs_bytebuf_bs_bytebuf_reserve(ptr %r28, i64 %r29)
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

define i64 @bs_bytebuf_len(ptr %arg_bb) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  store ptr %arg_bb, ptr %r1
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

define ptr @bs_bytebuf_to_bytes(ptr %arg_bb) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r13 = alloca i64
  %r19 = alloca ptr
  %r22 = alloca i64
  %r30 = alloca ptr
  store ptr %arg_bb, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = trunc i64 2 to i32
  %r6 = trunc i64 0 to i32
  %r7 = call ptr @bs_alloc(i32 %r5, i32 %r6, i64 0)
  ret ptr %r7
if_e_2:
  br label %if_x_3
if_x_3:
  %r8 = load i64, ptr %r4
  %r9 = inttoptr i64 %r8 to ptr
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 24
  %r12 = load i64, ptr %r11
  store i64 %r12, ptr %r13
  %r14 = trunc i64 2 to i32
  %r15 = load i64, ptr %r13
  %r16 = trunc i64 %r15 to i32
  %r17 = load i64, ptr %r13
  %r18 = call ptr @bs_alloc(i32 %r14, i32 %r16, i64 %r17)
  store ptr %r18, ptr %r19
  %r20 = load i64, ptr %r13
  %r21 = icmp sgt i64 %r20, 0
  store i64 0, ptr %r22
  br i1 %r21, label %if_t_4, label %if_e_5
if_t_4:
  %r23 = load ptr, ptr %r19
  %r24 = getelementptr inbounds i8, ptr %r23, i64 16
  %r25 = load ptr, ptr %r1
  %r26 = getelementptr inbounds i8, ptr %r25, i64 16
  %r27 = load ptr, ptr %r26
  %r28 = load i64, ptr %r13
  %r29 = call ptr @memcpy(ptr %r24, ptr %r27, i64 %r28)
  store ptr %r29, ptr %r30
  store i64 0, ptr %r22
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r31 = load i64, ptr %r22
  %r32 = load ptr, ptr %r19
  ret ptr %r32
}

define ptr @bs_bytebuf_to_list(ptr %arg_bb) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r11 = alloca i64
  %r14 = alloca ptr
  %r18 = alloca ptr
  %r22 = alloca ptr
  %r23 = alloca i64
  store ptr %arg_bb, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = call ptr @bs_list_alloc(i64 0)
  ret ptr %r5
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r4
  %r7 = inttoptr i64 %r6 to ptr
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 24
  %r10 = load i64, ptr %r9
  store i64 %r10, ptr %r11
  %r12 = load i64, ptr %r11
  %r13 = call ptr @bs_list_alloc(i64 %r12)
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r14
  %r16 = getelementptr inbounds i8, ptr %r15, i64 24
  %r17 = load ptr, ptr %r16
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r1
  %r20 = getelementptr inbounds i8, ptr %r19, i64 16
  %r21 = load ptr, ptr %r20
  store ptr %r21, ptr %r22
  store i64 0, ptr %r23
  br label %w_c_4
w_c_4:
  %r24 = load i64, ptr %r23
  %r25 = load i64, ptr %r11
  %r26 = icmp slt i64 %r24, %r25
  br i1 %r26, label %w_b_5, label %w_e_6
w_b_5:
  %r27 = load ptr, ptr %r18
  %r28 = load i64, ptr %r23
  %r29 = mul i64 %r28, 8
  %r30 = getelementptr inbounds i8, ptr %r27, i64 %r29
  %r31 = load ptr, ptr %r22
  %r32 = load i64, ptr %r23
  %r33 = getelementptr inbounds i8, ptr %r31, i64 %r32
  %r34 = load i8, ptr %r33
  %r35 = zext i8 %r34 to i64
  store i64 %r35, ptr %r30
  %r36 = load i64, ptr %r23
  %r37 = add i64 %r36, 1
  store i64 %r37, ptr %r23
  br label %w_c_4
w_e_6:
  %r38 = load ptr, ptr %r14
  ret ptr %r38
}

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
declare void @exit(i32)



define ptr @bs_bitset_alloc(i64 %arg_n_bits) {
entry:
  %r1 = alloca i64
  %r3 = alloca i64
  %r6 = alloca i64
  %r10 = alloca i64
  %r16 = alloca i64
  %r19 = alloca i64
  store i64 %arg_n_bits, ptr %r1
  %r2 = load i64, ptr %r1
  store i64 %r2, ptr %r3
  %r4 = load i64, ptr %r3
  %r5 = icmp slt i64 %r4, 0
  store i64 0, ptr %r6
  br i1 %r5, label %if_t_1, label %if_e_2
if_t_1:
  store i64 0, ptr %r3
  store i64 0, ptr %r6
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r7 = load i64, ptr %r6
  %r8 = load i64, ptr %r3
  %r9 = icmp sgt i64 %r8, 1073741824
  store i64 0, ptr %r10
  br i1 %r9, label %if_t_4, label %if_e_5
if_t_4:
  %r11 = trunc i64 1 to i32
  call void @exit(i32 %r11)
  store i64 0, ptr %r10
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r12 = load i64, ptr %r10
  %r13 = load i64, ptr %r3
  %r14 = add i64 %r13, 63
  %r15 = sdiv i64 %r14, 64
  store i64 %r15, ptr %r16
  %r17 = load i64, ptr %r16
  %r18 = icmp slt i64 %r17, 1
  store i64 0, ptr %r19
  br i1 %r18, label %if_t_7, label %if_e_8
if_t_7:
  store i64 1, ptr %r16
  store i64 0, ptr %r19
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r20 = load i64, ptr %r19
  %r21 = trunc i64 13 to i32
  %r22 = load i64, ptr %r3
  %r23 = trunc i64 %r22 to i32
  %r24 = load i64, ptr %r16
  %r25 = mul i64 %r24, 8
  %r26 = call ptr @bs_alloc(i32 %r21, i32 %r23, i64 %r25)
  ret ptr %r26
}

define void @bs_bitset_set(ptr %arg_bs, i64 %arg_idx) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i1
  %r9 = alloca i64
  %r15 = alloca i64
  %r19 = alloca i64
  %r27 = alloca ptr
  %r30 = alloca i64
  store ptr %arg_bs, ptr %r1
  store i64 %arg_idx, ptr %r2
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  store i1 %r5, ptr %r3
  br i1 %r5, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r6 = load i64, ptr %r2
  %r7 = icmp slt i64 %r6, 0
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
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 12
  %r13 = load i32, ptr %r12
  %r14 = sext i32 %r13 to i64
  store i64 %r14, ptr %r15
  %r16 = load i64, ptr %r2
  %r17 = load i64, ptr %r15
  %r18 = icmp sge i64 %r16, %r17
  store i64 0, ptr %r19
  br i1 %r18, label %if_t_6, label %if_e_7
if_t_6:
  ret void
if_e_7:
  br label %if_x_8
if_x_8:
  %r20 = load i64, ptr %r19
  %r21 = load ptr, ptr %r1
  %r22 = load i64, ptr %r2
  %r23 = ashr i64 %r22, 6
  %r24 = mul i64 %r23, 8
  %r25 = add i64 16, %r24
  %r26 = getelementptr inbounds i8, ptr %r21, i64 %r25
  store ptr %r26, ptr %r27
  %r28 = load ptr, ptr %r27
  %r29 = load i64, ptr %r28
  store i64 %r29, ptr %r30
  %r31 = load ptr, ptr %r27
  %r32 = load i64, ptr %r30
  %r33 = load i64, ptr %r2
  %r34 = and i64 %r33, 63
  %r35 = shl i64 1, %r34
  %r36 = or i64 %r32, %r35
  store i64 %r36, ptr %r31
  ret void
}

define void @bs_bitset_clear(ptr %arg_bs, i64 %arg_idx) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i1
  %r9 = alloca i64
  %r15 = alloca i64
  %r19 = alloca i64
  %r27 = alloca ptr
  %r30 = alloca i64
  %r36 = alloca i64
  store ptr %arg_bs, ptr %r1
  store i64 %arg_idx, ptr %r2
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  store i1 %r5, ptr %r3
  br i1 %r5, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r6 = load i64, ptr %r2
  %r7 = icmp slt i64 %r6, 0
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
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 12
  %r13 = load i32, ptr %r12
  %r14 = sext i32 %r13 to i64
  store i64 %r14, ptr %r15
  %r16 = load i64, ptr %r2
  %r17 = load i64, ptr %r15
  %r18 = icmp sge i64 %r16, %r17
  store i64 0, ptr %r19
  br i1 %r18, label %if_t_6, label %if_e_7
if_t_6:
  ret void
if_e_7:
  br label %if_x_8
if_x_8:
  %r20 = load i64, ptr %r19
  %r21 = load ptr, ptr %r1
  %r22 = load i64, ptr %r2
  %r23 = ashr i64 %r22, 6
  %r24 = mul i64 %r23, 8
  %r25 = add i64 16, %r24
  %r26 = getelementptr inbounds i8, ptr %r21, i64 %r25
  store ptr %r26, ptr %r27
  %r28 = load ptr, ptr %r27
  %r29 = load i64, ptr %r28
  store i64 %r29, ptr %r30
  %r31 = load i64, ptr %r2
  %r32 = and i64 %r31, 63
  %r33 = shl i64 1, %r32
  %r34 = sub i64 0, 1
  %r35 = xor i64 %r33, %r34
  store i64 %r35, ptr %r36
  %r37 = load ptr, ptr %r27
  %r38 = load i64, ptr %r30
  %r39 = load i64, ptr %r36
  %r40 = and i64 %r38, %r39
  store i64 %r40, ptr %r37
  ret void
}

define i8 @bs_bitset_test(ptr %arg_bs, i64 %arg_idx) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i1
  %r9 = alloca i64
  %r17 = alloca i64
  %r21 = alloca i64
  %r32 = alloca i64
  %r39 = alloca i64
  store ptr %arg_bs, ptr %r1
  store i64 %arg_idx, ptr %r2
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  store i1 %r5, ptr %r3
  br i1 %r5, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r6 = load i64, ptr %r2
  %r7 = icmp slt i64 %r6, 0
  store i1 %r7, ptr %r3
  br label %sc_end_2
sc_end_2:
  %r8 = load i1, ptr %r3
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_3, label %if_e_4
if_t_3:
  %r10 = trunc i64 0 to i8
  ret i8 %r10
if_e_4:
  br label %if_x_5
if_x_5:
  %r11 = load i64, ptr %r9
  %r12 = trunc i64 %r11 to i8
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 12
  %r15 = load i32, ptr %r14
  %r16 = sext i32 %r15 to i64
  store i64 %r16, ptr %r17
  %r18 = load i64, ptr %r2
  %r19 = load i64, ptr %r17
  %r20 = icmp sge i64 %r18, %r19
  store i64 0, ptr %r21
  br i1 %r20, label %if_t_6, label %if_e_7
if_t_6:
  %r22 = trunc i64 0 to i8
  ret i8 %r22
if_e_7:
  br label %if_x_8
if_x_8:
  %r23 = load i64, ptr %r21
  %r24 = trunc i64 %r23 to i8
  %r25 = load ptr, ptr %r1
  %r26 = load i64, ptr %r2
  %r27 = ashr i64 %r26, 6
  %r28 = mul i64 %r27, 8
  %r29 = add i64 16, %r28
  %r30 = getelementptr inbounds i8, ptr %r25, i64 %r29
  %r31 = load i64, ptr %r30
  store i64 %r31, ptr %r32
  %r33 = load i64, ptr %r32
  %r34 = load i64, ptr %r2
  %r35 = and i64 %r34, 63
  %r36 = shl i64 1, %r35
  %r37 = and i64 %r33, %r36
  %r38 = icmp ne i64 %r37, 0
  store i64 0, ptr %r39
  br i1 %r38, label %if_t_9, label %if_e_10
if_t_9:
  %r40 = trunc i64 1 to i8
  ret i8 %r40
if_e_10:
  br label %if_x_11
if_x_11:
  %r41 = load i64, ptr %r39
  %r42 = trunc i64 %r41 to i8
  %r43 = trunc i64 0 to i8
  ret i8 %r43
}

define i64 @bs_bitset_count(ptr %arg_bs) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r10 = alloca i64
  %r14 = alloca i64
  %r15 = alloca i64
  %r16 = alloca i64
  %r26 = alloca i64
  store ptr %arg_bs, ptr %r1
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
  %r7 = getelementptr inbounds i8, ptr %r6, i64 12
  %r8 = load i32, ptr %r7
  %r9 = sext i32 %r8 to i64
  store i64 %r9, ptr %r10
  %r11 = load i64, ptr %r10
  %r12 = add i64 %r11, 63
  %r13 = sdiv i64 %r12, 64
  store i64 %r13, ptr %r14
  store i64 0, ptr %r15
  store i64 0, ptr %r16
  br label %w_c_4
w_c_4:
  %r17 = load i64, ptr %r16
  %r18 = load i64, ptr %r14
  %r19 = icmp slt i64 %r17, %r18
  br i1 %r19, label %w_b_5, label %w_e_6
w_b_5:
  %r20 = load ptr, ptr %r1
  %r21 = load i64, ptr %r16
  %r22 = mul i64 %r21, 8
  %r23 = add i64 16, %r22
  %r24 = getelementptr inbounds i8, ptr %r20, i64 %r23
  %r25 = load i64, ptr %r24
  store i64 %r25, ptr %r26
  %r27 = load i64, ptr %r26
  %r28 = load i64, ptr %r26
  %r29 = ashr i64 %r28, 1
  %r30 = and i64 %r29, 6148914691236517205
  %r31 = sub i64 %r27, %r30
  store i64 %r31, ptr %r26
  %r32 = load i64, ptr %r26
  %r33 = and i64 %r32, 3689348814741910323
  %r34 = load i64, ptr %r26
  %r35 = ashr i64 %r34, 2
  %r36 = and i64 %r35, 3689348814741910323
  %r37 = add i64 %r33, %r36
  store i64 %r37, ptr %r26
  %r38 = load i64, ptr %r26
  %r39 = load i64, ptr %r26
  %r40 = ashr i64 %r39, 4
  %r41 = add i64 %r38, %r40
  %r42 = and i64 %r41, 1085102592571150095
  store i64 %r42, ptr %r26
  %r43 = load i64, ptr %r15
  %r44 = load i64, ptr %r26
  %r45 = mul i64 %r44, 72340172838076673
  %r46 = ashr i64 %r45, 56
  %r47 = and i64 %r46, 255
  %r48 = add i64 %r43, %r47
  store i64 %r48, ptr %r15
  %r49 = load i64, ptr %r16
  %r50 = add i64 %r49, 1
  store i64 %r50, ptr %r16
  br label %w_c_4
w_e_6:
  %r51 = load i64, ptr %r15
  ret i64 %r51
}

define void @bs_bitset_reset(ptr %arg_bs) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r10 = alloca i64
  %r14 = alloca i64
  %r15 = alloca i64
  store ptr %arg_bs, ptr %r1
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
  %r7 = getelementptr inbounds i8, ptr %r6, i64 12
  %r8 = load i32, ptr %r7
  %r9 = sext i32 %r8 to i64
  store i64 %r9, ptr %r10
  %r11 = load i64, ptr %r10
  %r12 = add i64 %r11, 63
  %r13 = sdiv i64 %r12, 64
  store i64 %r13, ptr %r14
  store i64 0, ptr %r15
  br label %w_c_4
w_c_4:
  %r16 = load i64, ptr %r15
  %r17 = load i64, ptr %r14
  %r18 = icmp slt i64 %r16, %r17
  br i1 %r18, label %w_b_5, label %w_e_6
w_b_5:
  %r19 = load ptr, ptr %r1
  %r20 = load i64, ptr %r15
  %r21 = mul i64 %r20, 8
  %r22 = add i64 16, %r21
  %r23 = getelementptr inbounds i8, ptr %r19, i64 %r22
  store i64 0, ptr %r23
  %r24 = load i64, ptr %r15
  %r25 = add i64 %r24, 1
  store i64 %r25, ptr %r15
  br label %w_c_4
w_e_6:
  ret void
}

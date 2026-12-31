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
declare void @bs_arena_begin()
declare void @bs_arena_end()
declare i64 @bs_arena_used()
declare ptr @bs_arena_persist_str(ptr)
declare ptr @bs_arena_persist_bytes(ptr)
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
declare ptr @memcpy(ptr, ptr, i64)
declare void @exit(i32)



define internal i64 @bs_fn_runtime_bs_bytes_bs_hex_nib_char(i64 %arg_n) {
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

define internal i64 @bs_fn_runtime_bs_bytes_bs_hex_nib_val(i64 %arg_c) {
entry:
  %r1 = alloca i64
  %r2 = alloca i1
  %r8 = alloca i64
  %r12 = alloca i1
  %r18 = alloca i64
  %r22 = alloca i1
  %r28 = alloca i64
  store i64 %arg_c, ptr %r1
  %r3 = load i64, ptr %r1
  %r4 = icmp sge i64 %r3, 48
  store i1 %r4, ptr %r2
  br i1 %r4, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r5 = load i64, ptr %r1
  %r6 = icmp sle i64 %r5, 57
  store i1 %r6, ptr %r2
  br label %sc_end_2
sc_end_2:
  %r7 = load i1, ptr %r2
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_3, label %if_e_4
if_t_3:
  %r9 = load i64, ptr %r1
  %r10 = sub i64 %r9, 48
  ret i64 %r10
if_e_4:
  br label %if_x_5
if_x_5:
  %r11 = load i64, ptr %r8
  %r13 = load i64, ptr %r1
  %r14 = icmp sge i64 %r13, 97
  store i1 %r14, ptr %r12
  br i1 %r14, label %sc_rhs_6, label %sc_end_7
sc_rhs_6:
  %r15 = load i64, ptr %r1
  %r16 = icmp sle i64 %r15, 102
  store i1 %r16, ptr %r12
  br label %sc_end_7
sc_end_7:
  %r17 = load i1, ptr %r12
  store i64 0, ptr %r18
  br i1 %r17, label %if_t_8, label %if_e_9
if_t_8:
  %r19 = load i64, ptr %r1
  %r20 = sub i64 %r19, 87
  ret i64 %r20
if_e_9:
  br label %if_x_10
if_x_10:
  %r21 = load i64, ptr %r18
  %r23 = load i64, ptr %r1
  %r24 = icmp sge i64 %r23, 65
  store i1 %r24, ptr %r22
  br i1 %r24, label %sc_rhs_11, label %sc_end_12
sc_rhs_11:
  %r25 = load i64, ptr %r1
  %r26 = icmp sle i64 %r25, 70
  store i1 %r26, ptr %r22
  br label %sc_end_12
sc_end_12:
  %r27 = load i1, ptr %r22
  store i64 0, ptr %r28
  br i1 %r27, label %if_t_13, label %if_e_14
if_t_13:
  %r29 = load i64, ptr %r1
  %r30 = sub i64 %r29, 55
  ret i64 %r30
if_e_14:
  br label %if_x_15
if_x_15:
  %r31 = load i64, ptr %r28
  ret i64 0
}

define ptr @bs_bytes_to_hex(ptr %arg_b_ptr) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r7 = alloca i64
  %r15 = alloca i64
  %r21 = alloca i64
  %r32 = alloca ptr
  %r35 = alloca ptr
  %r38 = alloca ptr
  %r39 = alloca i64
  %r48 = alloca i64
  store ptr %arg_b_ptr, ptr %r1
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
  %r13 = load i64, ptr %r2
  %r14 = icmp sle i64 %r13, 0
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
  %r19 = load i64, ptr %r2
  %r20 = icmp sgt i64 %r19, 1073741822
  store i64 0, ptr %r21
  br i1 %r20, label %if_t_7, label %if_e_8
if_t_7:
  %r22 = trunc i64 1 to i32
  call void @exit(i32 %r22)
  store i64 0, ptr %r21
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r23 = load i64, ptr %r21
  %r24 = trunc i64 1 to i32
  %r25 = load i64, ptr %r2
  %r26 = mul i64 %r25, 2
  %r27 = trunc i64 %r26 to i32
  %r28 = load i64, ptr %r2
  %r29 = mul i64 %r28, 2
  %r30 = add i64 %r29, 1
  %r31 = call ptr @bs_alloc(i32 %r24, i32 %r27, i64 %r30)
  store ptr %r31, ptr %r32
  %r33 = load ptr, ptr %r1
  %r34 = getelementptr inbounds i8, ptr %r33, i64 16
  store ptr %r34, ptr %r35
  %r36 = load ptr, ptr %r32
  %r37 = getelementptr inbounds i8, ptr %r36, i64 16
  store ptr %r37, ptr %r38
  store i64 0, ptr %r39
  br label %w_c_10
w_c_10:
  %r40 = load i64, ptr %r39
  %r41 = load i64, ptr %r2
  %r42 = icmp slt i64 %r40, %r41
  br i1 %r42, label %w_b_11, label %w_e_12
w_b_11:
  %r43 = load ptr, ptr %r35
  %r44 = load i64, ptr %r39
  %r45 = getelementptr inbounds i8, ptr %r43, i64 %r44
  %r46 = load i8, ptr %r45
  %r47 = zext i8 %r46 to i64
  store i64 %r47, ptr %r48
  %r49 = load ptr, ptr %r38
  %r50 = load i64, ptr %r39
  %r51 = mul i64 %r50, 2
  %r52 = getelementptr inbounds i8, ptr %r49, i64 %r51
  %r53 = load i64, ptr %r48
  %r54 = ashr i64 %r53, 4
  %r55 = call i64 @bs_fn_runtime_bs_bytes_bs_hex_nib_char(i64 %r54)
  %r56 = trunc i64 %r55 to i8
  store i8 %r56, ptr %r52
  %r57 = load ptr, ptr %r38
  %r58 = load i64, ptr %r39
  %r59 = mul i64 %r58, 2
  %r60 = add i64 %r59, 1
  %r61 = getelementptr inbounds i8, ptr %r57, i64 %r60
  %r62 = load i64, ptr %r48
  %r63 = and i64 %r62, 15
  %r64 = call i64 @bs_fn_runtime_bs_bytes_bs_hex_nib_char(i64 %r63)
  %r65 = trunc i64 %r64 to i8
  store i8 %r65, ptr %r61
  %r66 = load i64, ptr %r39
  %r67 = add i64 %r66, 1
  store i64 %r67, ptr %r39
  br label %w_c_10
w_e_12:
  %r68 = load ptr, ptr %r38
  %r69 = load i64, ptr %r2
  %r70 = mul i64 %r69, 2
  %r71 = getelementptr inbounds i8, ptr %r68, i64 %r70
  %r72 = trunc i64 0 to i8
  store i8 %r72, ptr %r71
  %r73 = load ptr, ptr %r32
  ret ptr %r73
}

define ptr @bs_bytes_from_hex(ptr %arg_hex_s) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r7 = alloca i64
  %r15 = alloca i64
  %r21 = alloca ptr
  %r24 = alloca i64
  %r27 = alloca ptr
  %r30 = alloca ptr
  %r31 = alloca i64
  %r42 = alloca i64
  %r51 = alloca i64
  store ptr %arg_hex_s, ptr %r1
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
  %r13 = load i64, ptr %r2
  %r14 = sdiv i64 %r13, 2
  store i64 %r14, ptr %r15
  %r16 = trunc i64 2 to i32
  %r17 = load i64, ptr %r15
  %r18 = trunc i64 %r17 to i32
  %r19 = load i64, ptr %r15
  %r20 = call ptr @bs_alloc(i32 %r16, i32 %r18, i64 %r19)
  store ptr %r20, ptr %r21
  %r22 = load i64, ptr %r15
  %r23 = icmp sgt i64 %r22, 0
  store i64 0, ptr %r24
  br i1 %r23, label %if_t_4, label %if_e_5
if_t_4:
  %r25 = load ptr, ptr %r1
  %r26 = getelementptr inbounds i8, ptr %r25, i64 16
  store ptr %r26, ptr %r27
  %r28 = load ptr, ptr %r21
  %r29 = getelementptr inbounds i8, ptr %r28, i64 16
  store ptr %r29, ptr %r30
  store i64 0, ptr %r31
  br label %w_c_7
w_c_7:
  %r32 = load i64, ptr %r31
  %r33 = load i64, ptr %r15
  %r34 = icmp slt i64 %r32, %r33
  br i1 %r34, label %w_b_8, label %w_e_9
w_b_8:
  %r35 = load ptr, ptr %r27
  %r36 = load i64, ptr %r31
  %r37 = mul i64 %r36, 2
  %r38 = getelementptr inbounds i8, ptr %r35, i64 %r37
  %r39 = load i8, ptr %r38
  %r40 = zext i8 %r39 to i64
  %r41 = call i64 @bs_fn_runtime_bs_bytes_bs_hex_nib_val(i64 %r40)
  store i64 %r41, ptr %r42
  %r43 = load ptr, ptr %r27
  %r44 = load i64, ptr %r31
  %r45 = mul i64 %r44, 2
  %r46 = add i64 %r45, 1
  %r47 = getelementptr inbounds i8, ptr %r43, i64 %r46
  %r48 = load i8, ptr %r47
  %r49 = zext i8 %r48 to i64
  %r50 = call i64 @bs_fn_runtime_bs_bytes_bs_hex_nib_val(i64 %r49)
  store i64 %r50, ptr %r51
  %r52 = load ptr, ptr %r30
  %r53 = load i64, ptr %r31
  %r54 = getelementptr inbounds i8, ptr %r52, i64 %r53
  %r55 = load i64, ptr %r42
  %r56 = shl i64 %r55, 4
  %r57 = load i64, ptr %r51
  %r58 = or i64 %r56, %r57
  %r59 = trunc i64 %r58 to i8
  store i8 %r59, ptr %r54
  %r60 = load i64, ptr %r31
  %r61 = add i64 %r60, 1
  store i64 %r61, ptr %r31
  br label %w_c_7
w_e_9:
  store i64 0, ptr %r24
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r62 = load i64, ptr %r24
  %r63 = load ptr, ptr %r21
  ret ptr %r63
}

define ptr @bs_bytes_from_str(ptr %arg_s) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r7 = alloca i64
  %r18 = alloca ptr
  %r21 = alloca i64
  %r28 = alloca ptr
  store ptr %arg_s, ptr %r1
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
  %r13 = trunc i64 2 to i32
  %r14 = load i64, ptr %r2
  %r15 = trunc i64 %r14 to i32
  %r16 = load i64, ptr %r2
  %r17 = call ptr @bs_alloc(i32 %r13, i32 %r15, i64 %r16)
  store ptr %r17, ptr %r18
  %r19 = load i64, ptr %r2
  %r20 = icmp sgt i64 %r19, 0
  store i64 0, ptr %r21
  br i1 %r20, label %if_t_4, label %if_e_5
if_t_4:
  %r22 = load ptr, ptr %r18
  %r23 = getelementptr inbounds i8, ptr %r22, i64 16
  %r24 = load ptr, ptr %r1
  %r25 = getelementptr inbounds i8, ptr %r24, i64 16
  %r26 = load i64, ptr %r2
  %r27 = call ptr @memcpy(ptr %r23, ptr %r25, i64 %r26)
  store ptr %r27, ptr %r28
  store i64 0, ptr %r21
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r29 = load i64, ptr %r21
  %r30 = load ptr, ptr %r18
  ret ptr %r30
}

define ptr @bs_bytes_slice(ptr %arg_b, i64 %arg_start_in, i64 %arg_end_in) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r6 = alloca i64
  %r16 = alloca i64
  %r19 = alloca i64
  %r22 = alloca i64
  %r26 = alloca i64
  %r30 = alloca i64
  %r34 = alloca i64
  %r40 = alloca i64
  %r46 = alloca ptr
  %r49 = alloca i64
  %r58 = alloca ptr
  store ptr %arg_b, ptr %r1
  store i64 %arg_start_in, ptr %r2
  store i64 %arg_end_in, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  store i64 0, ptr %r6
  br i1 %r5, label %if_t_1, label %if_e_2
if_t_1:
  %r7 = trunc i64 2 to i32
  %r8 = trunc i64 0 to i32
  %r9 = call ptr @bs_alloc(i32 %r7, i32 %r8, i64 0)
  ret ptr %r9
if_e_2:
  br label %if_x_3
if_x_3:
  %r10 = load i64, ptr %r6
  %r11 = inttoptr i64 %r10 to ptr
  %r12 = load ptr, ptr %r1
  %r13 = getelementptr inbounds i8, ptr %r12, i64 12
  %r14 = load i32, ptr %r13
  %r15 = sext i32 %r14 to i64
  store i64 %r15, ptr %r16
  %r17 = load i64, ptr %r2
  %r18 = icmp slt i64 %r17, 0
  store i64 0, ptr %r19
  br i1 %r18, label %if_t_4, label %if_e_5
if_t_4:
  store i64 0, ptr %r19
  br label %if_x_6
if_e_5:
  %r20 = load i64, ptr %r2
  store i64 %r20, ptr %r19
  br label %if_x_6
if_x_6:
  %r21 = load i64, ptr %r19
  store i64 %r21, ptr %r22
  %r23 = load i64, ptr %r3
  %r24 = load i64, ptr %r16
  %r25 = icmp sgt i64 %r23, %r24
  store i64 0, ptr %r26
  br i1 %r25, label %if_t_7, label %if_e_8
if_t_7:
  %r27 = load i64, ptr %r16
  store i64 %r27, ptr %r26
  br label %if_x_9
if_e_8:
  %r28 = load i64, ptr %r3
  store i64 %r28, ptr %r26
  br label %if_x_9
if_x_9:
  %r29 = load i64, ptr %r26
  store i64 %r29, ptr %r30
  %r31 = load i64, ptr %r30
  %r32 = load i64, ptr %r22
  %r33 = icmp slt i64 %r31, %r32
  store i64 0, ptr %r34
  br i1 %r33, label %if_t_10, label %if_e_11
if_t_10:
  %r35 = load i64, ptr %r22
  store i64 %r35, ptr %r30
  store i64 0, ptr %r34
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r36 = load i64, ptr %r34
  %r37 = load i64, ptr %r30
  %r38 = load i64, ptr %r22
  %r39 = sub i64 %r37, %r38
  store i64 %r39, ptr %r40
  %r41 = trunc i64 2 to i32
  %r42 = load i64, ptr %r40
  %r43 = trunc i64 %r42 to i32
  %r44 = load i64, ptr %r40
  %r45 = call ptr @bs_alloc(i32 %r41, i32 %r43, i64 %r44)
  store ptr %r45, ptr %r46
  %r47 = load i64, ptr %r40
  %r48 = icmp sgt i64 %r47, 0
  store i64 0, ptr %r49
  br i1 %r48, label %if_t_13, label %if_e_14
if_t_13:
  %r50 = load ptr, ptr %r46
  %r51 = getelementptr inbounds i8, ptr %r50, i64 16
  %r52 = load ptr, ptr %r1
  %r53 = load i64, ptr %r22
  %r54 = add i64 16, %r53
  %r55 = getelementptr inbounds i8, ptr %r52, i64 %r54
  %r56 = load i64, ptr %r40
  %r57 = call ptr @memcpy(ptr %r51, ptr %r55, i64 %r56)
  store ptr %r57, ptr %r58
  store i64 0, ptr %r49
  br label %if_x_15
if_e_14:
  br label %if_x_15
if_x_15:
  %r59 = load i64, ptr %r49
  %r60 = load ptr, ptr %r46
  ret ptr %r60
}

define ptr @bs_bytes_append(ptr %arg_a, ptr %arg_b) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r8 = alloca i64
  %r14 = alloca i64
  %r19 = alloca i64
  %r28 = alloca i64
  %r34 = alloca ptr
  %r37 = alloca ptr
  %r40 = alloca i64
  %r46 = alloca ptr
  %r50 = alloca i64
  %r58 = alloca ptr
  store ptr %arg_a, ptr %r1
  store ptr %arg_b, ptr %r2
  store i64 0, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  %r7 = xor i1 %r5, true
  store i64 0, ptr %r8
  br i1 %r7, label %if_t_1, label %if_e_2
if_t_1:
  %r9 = load ptr, ptr %r1
  %r10 = getelementptr inbounds i8, ptr %r9, i64 12
  %r11 = load i32, ptr %r10
  %r12 = sext i32 %r11 to i64
  store i64 %r12, ptr %r3
  store i64 0, ptr %r8
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r13 = load i64, ptr %r8
  store i64 0, ptr %r14
  %r15 = load ptr, ptr %r2
  %r16 = icmp eq ptr %r15, null
  %r18 = xor i1 %r16, true
  store i64 0, ptr %r19
  br i1 %r18, label %if_t_4, label %if_e_5
if_t_4:
  %r20 = load ptr, ptr %r2
  %r21 = getelementptr inbounds i8, ptr %r20, i64 12
  %r22 = load i32, ptr %r21
  %r23 = sext i32 %r22 to i64
  store i64 %r23, ptr %r14
  store i64 0, ptr %r19
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r24 = load i64, ptr %r19
  %r25 = load i64, ptr %r3
  %r26 = load i64, ptr %r14
  %r27 = add i64 %r25, %r26
  store i64 %r27, ptr %r28
  %r29 = trunc i64 2 to i32
  %r30 = load i64, ptr %r28
  %r31 = trunc i64 %r30 to i32
  %r32 = load i64, ptr %r28
  %r33 = call ptr @bs_alloc(i32 %r29, i32 %r31, i64 %r32)
  store ptr %r33, ptr %r34
  %r35 = load ptr, ptr %r34
  %r36 = getelementptr inbounds i8, ptr %r35, i64 16
  store ptr %r36, ptr %r37
  %r38 = load i64, ptr %r3
  %r39 = icmp sgt i64 %r38, 0
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_7, label %if_e_8
if_t_7:
  %r41 = load ptr, ptr %r37
  %r42 = load ptr, ptr %r1
  %r43 = getelementptr inbounds i8, ptr %r42, i64 16
  %r44 = load i64, ptr %r3
  %r45 = call ptr @memcpy(ptr %r41, ptr %r43, i64 %r44)
  store ptr %r45, ptr %r46
  store i64 0, ptr %r40
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r47 = load i64, ptr %r40
  %r48 = load i64, ptr %r14
  %r49 = icmp sgt i64 %r48, 0
  store i64 0, ptr %r50
  br i1 %r49, label %if_t_10, label %if_e_11
if_t_10:
  %r51 = load ptr, ptr %r37
  %r52 = load i64, ptr %r3
  %r53 = getelementptr inbounds i8, ptr %r51, i64 %r52
  %r54 = load ptr, ptr %r2
  %r55 = getelementptr inbounds i8, ptr %r54, i64 16
  %r56 = load i64, ptr %r14
  %r57 = call ptr @memcpy(ptr %r53, ptr %r55, i64 %r56)
  store ptr %r57, ptr %r58
  store i64 0, ptr %r50
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r59 = load i64, ptr %r50
  %r60 = load ptr, ptr %r34
  ret ptr %r60
}

define i64 @bs_bytes_read_i32(ptr %arg_b, i64 %arg_off) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r5 = alloca i64
  %r11 = alloca i64
  %r12 = alloca i1
  %r20 = alloca i64
  %r26 = alloca ptr
  %r48 = alloca i64
  %r51 = alloca i64
  store ptr %arg_b, ptr %r1
  store i64 %arg_off, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = icmp eq ptr %r3, null
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  ret i64 0
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r5
  %r7 = load ptr, ptr %r1
  %r8 = getelementptr inbounds i8, ptr %r7, i64 12
  %r9 = load i32, ptr %r8
  %r10 = sext i32 %r9 to i64
  store i64 %r10, ptr %r11
  %r13 = load i64, ptr %r2
  %r14 = icmp slt i64 %r13, 0
  store i1 %r14, ptr %r12
  br i1 %r14, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r15 = load i64, ptr %r2
  %r16 = add i64 %r15, 4
  %r17 = load i64, ptr %r11
  %r18 = icmp sgt i64 %r16, %r17
  store i1 %r18, ptr %r12
  br label %sc_end_5
sc_end_5:
  %r19 = load i1, ptr %r12
  store i64 0, ptr %r20
  br i1 %r19, label %if_t_6, label %if_e_7
if_t_6:
  ret i64 0
if_e_7:
  br label %if_x_8
if_x_8:
  %r21 = load i64, ptr %r20
  %r22 = load ptr, ptr %r1
  %r23 = load i64, ptr %r2
  %r24 = add i64 16, %r23
  %r25 = getelementptr inbounds i8, ptr %r22, i64 %r24
  store ptr %r25, ptr %r26
  %r27 = load ptr, ptr %r26
  %r28 = load i8, ptr %r27
  %r29 = zext i8 %r28 to i64
  %r30 = load ptr, ptr %r26
  %r31 = getelementptr inbounds i8, ptr %r30, i64 1
  %r32 = load i8, ptr %r31
  %r33 = zext i8 %r32 to i64
  %r34 = shl i64 %r33, 8
  %r35 = or i64 %r29, %r34
  %r36 = load ptr, ptr %r26
  %r37 = getelementptr inbounds i8, ptr %r36, i64 2
  %r38 = load i8, ptr %r37
  %r39 = zext i8 %r38 to i64
  %r40 = shl i64 %r39, 16
  %r41 = or i64 %r35, %r40
  %r42 = load ptr, ptr %r26
  %r43 = getelementptr inbounds i8, ptr %r42, i64 3
  %r44 = load i8, ptr %r43
  %r45 = zext i8 %r44 to i64
  %r46 = shl i64 %r45, 24
  %r47 = or i64 %r41, %r46
  store i64 %r47, ptr %r48
  %r49 = load i64, ptr %r48
  %r50 = icmp sge i64 %r49, 2147483648
  store i64 0, ptr %r51
  br i1 %r50, label %if_t_9, label %if_e_10
if_t_9:
  %r52 = load i64, ptr %r48
  %r53 = sub i64 %r52, 4294967296
  store i64 %r53, ptr %r51
  br label %if_x_11
if_e_10:
  %r54 = load i64, ptr %r48
  store i64 %r54, ptr %r51
  br label %if_x_11
if_x_11:
  %r55 = load i64, ptr %r51
  ret i64 %r55
}

define void @bs_bytes_write_i32(ptr %arg_b, i64 %arg_off, i64 %arg_val) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r6 = alloca i64
  %r12 = alloca i64
  %r13 = alloca i1
  %r21 = alloca i64
  %r27 = alloca ptr
  store ptr %arg_b, ptr %r1
  store i64 %arg_off, ptr %r2
  store i64 %arg_val, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  store i64 0, ptr %r6
  br i1 %r5, label %if_t_1, label %if_e_2
if_t_1:
  ret void
if_e_2:
  br label %if_x_3
if_x_3:
  %r7 = load i64, ptr %r6
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 12
  %r10 = load i32, ptr %r9
  %r11 = sext i32 %r10 to i64
  store i64 %r11, ptr %r12
  %r14 = load i64, ptr %r2
  %r15 = icmp slt i64 %r14, 0
  store i1 %r15, ptr %r13
  br i1 %r15, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r16 = load i64, ptr %r2
  %r17 = add i64 %r16, 4
  %r18 = load i64, ptr %r12
  %r19 = icmp sgt i64 %r17, %r18
  store i1 %r19, ptr %r13
  br label %sc_end_5
sc_end_5:
  %r20 = load i1, ptr %r13
  store i64 0, ptr %r21
  br i1 %r20, label %if_t_6, label %if_e_7
if_t_6:
  ret void
if_e_7:
  br label %if_x_8
if_x_8:
  %r22 = load i64, ptr %r21
  %r23 = load ptr, ptr %r1
  %r24 = load i64, ptr %r2
  %r25 = add i64 16, %r24
  %r26 = getelementptr inbounds i8, ptr %r23, i64 %r25
  store ptr %r26, ptr %r27
  %r28 = load ptr, ptr %r27
  %r29 = load i64, ptr %r3
  %r30 = and i64 %r29, 255
  %r31 = trunc i64 %r30 to i8
  store i8 %r31, ptr %r28
  %r32 = load ptr, ptr %r27
  %r33 = getelementptr inbounds i8, ptr %r32, i64 1
  %r34 = load i64, ptr %r3
  %r35 = ashr i64 %r34, 8
  %r36 = and i64 %r35, 255
  %r37 = trunc i64 %r36 to i8
  store i8 %r37, ptr %r33
  %r38 = load ptr, ptr %r27
  %r39 = getelementptr inbounds i8, ptr %r38, i64 2
  %r40 = load i64, ptr %r3
  %r41 = ashr i64 %r40, 16
  %r42 = and i64 %r41, 255
  %r43 = trunc i64 %r42 to i8
  store i8 %r43, ptr %r39
  %r44 = load ptr, ptr %r27
  %r45 = getelementptr inbounds i8, ptr %r44, i64 3
  %r46 = load i64, ptr %r3
  %r47 = ashr i64 %r46, 24
  %r48 = and i64 %r47, 255
  %r49 = trunc i64 %r48 to i8
  store i8 %r49, ptr %r45
  ret void
}

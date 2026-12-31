; Brainstorm self-hosted LLVM IR
declare void @bs_inc_rc(ptr)
declare void @bs_dec_rc(ptr)
declare void @bs_assign_dec(ptr, ptr)
declare ptr @bs_record_reuse(ptr, i64)
declare ptr @bs_list_alloc(i64)
declare ptr @bs_list_push(ptr, i64)
declare ptr @bs_list_join(ptr, ptr)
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
declare ptr @bs_rt_empty_str()
declare ptr @calloc(i64, i64)
declare ptr @memcpy(ptr, ptr, i64)
declare ptr @memset(ptr, i32, i64)
declare void @exit(i32)
declare ptr @malloc(i64)
declare ptr @bs_rt_tls_state()
declare void @free(ptr)



define internal ptr @bs_fn_runtime_bs_alloc_bs_arena_new_chunk(i64 %arg_min_bytes) {
entry:
  %r1 = alloca i64
  %r2 = alloca i64
  %r6 = alloca i64
  %r15 = alloca ptr
  %r18 = alloca i64
  store i64 %arg_min_bytes, ptr %r1
  store i64 65536, ptr %r2
  %r3 = load i64, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = icmp sgt i64 %r3, %r4
  store i64 0, ptr %r6
  br i1 %r5, label %if_t_1, label %if_e_2
if_t_1:
  %r7 = load i64, ptr %r1
  %r8 = add i64 %r7, 4095
  %r9 = sub i64 0, 4096
  %r10 = and i64 %r8, %r9
  store i64 %r10, ptr %r2
  store i64 0, ptr %r6
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r11 = load i64, ptr %r6
  %r12 = load i64, ptr %r2
  %r13 = add i64 24, %r12
  %r14 = call ptr @malloc(i64 %r13)
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r15
  %r17 = icmp eq ptr %r16, null
  store i64 0, ptr %r18
  br i1 %r17, label %if_t_4, label %if_e_5
if_t_4:
  %r19 = trunc i64 1 to i32
  call void @exit(i32 %r19)
  store i64 0, ptr %r18
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r20 = load i64, ptr %r18
  %r21 = load ptr, ptr %r15
  %r22 = getelementptr inbounds i8, ptr %r21, i64 0
  store ptr null, ptr %r22
  %r23 = load ptr, ptr %r15
  %r24 = getelementptr inbounds i8, ptr %r23, i64 8
  %r25 = load i64, ptr %r2
  store i64 %r25, ptr %r24
  %r26 = load ptr, ptr %r15
  %r27 = getelementptr inbounds i8, ptr %r26, i64 16
  store i64 0, ptr %r27
  %r28 = load ptr, ptr %r15
  ret ptr %r28
}

define internal i1 @bs_fn_runtime_bs_alloc_bs_kind_arena_safe(i64 %arg_kind) {
entry:
  %r1 = alloca i64
  %r2 = alloca i1
  %r3 = alloca i1
  %r4 = alloca i1
  %r5 = alloca i1
  %r6 = alloca i1
  %r7 = alloca i1
  %r8 = alloca i1
  store i64 %arg_kind, ptr %r1
  %r9 = load i64, ptr %r1
  %r10 = icmp eq i64 %r9, 1
  store i1 %r10, ptr %r8
  br i1 %r10, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r11 = load i64, ptr %r1
  %r12 = icmp eq i64 %r11, 2
  store i1 %r12, ptr %r8
  br label %sc_end_2
sc_end_2:
  %r13 = load i1, ptr %r8
  store i1 %r13, ptr %r7
  br i1 %r13, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r14 = load i64, ptr %r1
  %r15 = icmp eq i64 %r14, 3
  store i1 %r15, ptr %r7
  br label %sc_end_4
sc_end_4:
  %r16 = load i1, ptr %r7
  store i1 %r16, ptr %r6
  br i1 %r16, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r17 = load i64, ptr %r1
  %r18 = icmp eq i64 %r17, 4
  store i1 %r18, ptr %r6
  br label %sc_end_6
sc_end_6:
  %r19 = load i1, ptr %r6
  store i1 %r19, ptr %r5
  br i1 %r19, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r20 = load i64, ptr %r1
  %r21 = icmp eq i64 %r20, 6
  store i1 %r21, ptr %r5
  br label %sc_end_8
sc_end_8:
  %r22 = load i1, ptr %r5
  store i1 %r22, ptr %r4
  br i1 %r22, label %sc_end_10, label %sc_rhs_9
sc_rhs_9:
  %r23 = load i64, ptr %r1
  %r24 = icmp eq i64 %r23, 7
  store i1 %r24, ptr %r4
  br label %sc_end_10
sc_end_10:
  %r25 = load i1, ptr %r4
  store i1 %r25, ptr %r3
  br i1 %r25, label %sc_end_12, label %sc_rhs_11
sc_rhs_11:
  %r26 = load i64, ptr %r1
  %r27 = icmp eq i64 %r26, 12
  store i1 %r27, ptr %r3
  br label %sc_end_12
sc_end_12:
  %r28 = load i1, ptr %r3
  store i1 %r28, ptr %r2
  br i1 %r28, label %sc_end_14, label %sc_rhs_13
sc_rhs_13:
  %r29 = load i64, ptr %r1
  %r30 = icmp eq i64 %r29, 13
  store i1 %r30, ptr %r2
  br label %sc_end_14
sc_end_14:
  %r31 = load i1, ptr %r2
  ret i1 %r31
}

define internal ptr @bs_fn_runtime_bs_alloc_bs_arena_alloc_bytes(ptr %arg_tls, i64 %arg_total, i1 %arg_zero_fill) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i1
  %r8 = alloca i64
  %r12 = alloca ptr
  %r13 = alloca i1
  %r26 = alloca i64
  %r29 = alloca ptr
  %r34 = alloca i64
  %r50 = alloca i64
  %r55 = alloca ptr
  %r68 = alloca i1
  %r73 = alloca i64
  %r78 = alloca ptr
  store ptr %arg_tls, ptr %r1
  store i64 %arg_total, ptr %r2
  store i1 %arg_zero_fill, ptr %r3
  %r4 = load i64, ptr %r2
  %r5 = add i64 %r4, 7
  %r6 = sub i64 0, 8
  %r7 = and i64 %r5, %r6
  store i64 %r7, ptr %r8
  %r9 = load ptr, ptr %r1
  %r10 = getelementptr inbounds i8, ptr %r9, i64 16
  %r11 = load ptr, ptr %r10
  store ptr %r11, ptr %r12
  %r14 = load ptr, ptr %r12
  %r15 = icmp eq ptr %r14, null
  store i1 %r15, ptr %r13
  br i1 %r15, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r16 = load ptr, ptr %r12
  %r17 = getelementptr inbounds i8, ptr %r16, i64 16
  %r18 = load i64, ptr %r17
  %r19 = load i64, ptr %r8
  %r20 = add i64 %r18, %r19
  %r21 = load ptr, ptr %r12
  %r22 = getelementptr inbounds i8, ptr %r21, i64 8
  %r23 = load i64, ptr %r22
  %r24 = icmp sgt i64 %r20, %r23
  store i1 %r24, ptr %r13
  br label %sc_end_2
sc_end_2:
  %r25 = load i1, ptr %r13
  store i64 0, ptr %r26
  br i1 %r25, label %if_t_3, label %if_e_4
if_t_3:
  %r27 = load i64, ptr %r8
  %r28 = call ptr @bs_fn_runtime_bs_alloc_bs_arena_new_chunk(i64 %r27)
  store ptr %r28, ptr %r29
  %r30 = load ptr, ptr %r12
  %r31 = icmp eq ptr %r30, null
  %r33 = xor i1 %r31, true
  store i64 0, ptr %r34
  br i1 %r33, label %if_t_6, label %if_e_7
if_t_6:
  %r35 = load ptr, ptr %r12
  %r36 = getelementptr inbounds i8, ptr %r35, i64 0
  %r37 = load ptr, ptr %r29
  store ptr %r37, ptr %r36
  store i64 0, ptr %r34
  br label %if_x_8
if_e_7:
  %r38 = load ptr, ptr %r1
  %r39 = getelementptr inbounds i8, ptr %r38, i64 8
  %r40 = load ptr, ptr %r29
  store ptr %r40, ptr %r39
  store i64 0, ptr %r34
  br label %if_x_8
if_x_8:
  %r41 = load i64, ptr %r34
  %r42 = load ptr, ptr %r1
  %r43 = getelementptr inbounds i8, ptr %r42, i64 16
  %r44 = load ptr, ptr %r29
  store ptr %r44, ptr %r43
  %r45 = load ptr, ptr %r29
  store ptr %r45, ptr %r12
  store i64 0, ptr %r26
  br label %if_x_5
if_e_4:
  br label %if_x_5
if_x_5:
  %r46 = load i64, ptr %r26
  %r47 = load ptr, ptr %r12
  %r48 = getelementptr inbounds i8, ptr %r47, i64 16
  %r49 = load i64, ptr %r48
  store i64 %r49, ptr %r50
  %r51 = load ptr, ptr %r12
  %r52 = load i64, ptr %r50
  %r53 = add i64 24, %r52
  %r54 = getelementptr inbounds i8, ptr %r51, i64 %r53
  store ptr %r54, ptr %r55
  %r56 = load ptr, ptr %r12
  %r57 = getelementptr inbounds i8, ptr %r56, i64 16
  %r58 = load i64, ptr %r50
  %r59 = load i64, ptr %r8
  %r60 = add i64 %r58, %r59
  store i64 %r60, ptr %r57
  %r61 = load ptr, ptr %r1
  %r62 = getelementptr inbounds i8, ptr %r61, i64 24
  %r63 = load ptr, ptr %r1
  %r64 = getelementptr inbounds i8, ptr %r63, i64 24
  %r65 = load i64, ptr %r64
  %r66 = load i64, ptr %r8
  %r67 = add i64 %r65, %r66
  store i64 %r67, ptr %r62
  %r69 = load i1, ptr %r3
  store i1 %r69, ptr %r68
  br i1 %r69, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r70 = load i64, ptr %r2
  %r71 = icmp sgt i64 %r70, 0
  store i1 %r71, ptr %r68
  br label %sc_end_10
sc_end_10:
  %r72 = load i1, ptr %r68
  store i64 0, ptr %r73
  br i1 %r72, label %if_t_11, label %if_e_12
if_t_11:
  %r74 = load ptr, ptr %r55
  %r75 = trunc i64 0 to i32
  %r76 = load i64, ptr %r2
  %r77 = call ptr @memset(ptr %r74, i32 %r75, i64 %r76)
  store ptr %r77, ptr %r78
  store i64 0, ptr %r73
  br label %if_x_13
if_e_12:
  br label %if_x_13
if_x_13:
  %r79 = load i64, ptr %r73
  %r80 = load ptr, ptr %r55
  ret ptr %r80
}

define void @bs_arena_begin() {
entry:
  %r2 = alloca ptr
  %r7 = alloca i64
  %r11 = alloca i1
  %r19 = alloca i64
  %r21 = alloca ptr
  %r1 = call ptr @bs_rt_tls_state()
  store ptr %r1, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = getelementptr inbounds i8, ptr %r3, i64 0
  %r5 = load i64, ptr %r4
  %r6 = add i64 %r5, 1
  store i64 %r6, ptr %r7
  %r8 = load ptr, ptr %r2
  %r9 = getelementptr inbounds i8, ptr %r8, i64 0
  %r10 = load i64, ptr %r7
  store i64 %r10, ptr %r9
  %r12 = load i64, ptr %r7
  %r13 = icmp eq i64 %r12, 1
  store i1 %r13, ptr %r11
  br i1 %r13, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r14 = load ptr, ptr %r2
  %r15 = getelementptr inbounds i8, ptr %r14, i64 8
  %r16 = load ptr, ptr %r15
  %r17 = icmp eq ptr %r16, null
  store i1 %r17, ptr %r11
  br label %sc_end_2
sc_end_2:
  %r18 = load i1, ptr %r11
  store i64 0, ptr %r19
  br i1 %r18, label %if_t_3, label %if_e_4
if_t_3:
  %r20 = call ptr @bs_fn_runtime_bs_alloc_bs_arena_new_chunk(i64 65536)
  store ptr %r20, ptr %r21
  %r22 = load ptr, ptr %r2
  %r23 = getelementptr inbounds i8, ptr %r22, i64 8
  %r24 = load ptr, ptr %r21
  store ptr %r24, ptr %r23
  %r25 = load ptr, ptr %r2
  %r26 = getelementptr inbounds i8, ptr %r25, i64 16
  %r27 = load ptr, ptr %r21
  store ptr %r27, ptr %r26
  store i64 0, ptr %r19
  br label %if_x_5
if_e_4:
  br label %if_x_5
if_x_5:
  %r28 = load i64, ptr %r19
  ret void
}

define void @bs_arena_end() {
entry:
  %r2 = alloca ptr
  %r6 = alloca i64
  %r9 = alloca i64
  %r13 = alloca i64
  %r20 = alloca ptr
  %r21 = alloca i1
  %r29 = alloca i64
  %r33 = alloca ptr
  %r41 = alloca ptr
  %r1 = call ptr @bs_rt_tls_state()
  store ptr %r1, ptr %r2
  %r3 = load ptr, ptr %r2
  %r4 = getelementptr inbounds i8, ptr %r3, i64 0
  %r5 = load i64, ptr %r4
  store i64 %r5, ptr %r6
  %r7 = load i64, ptr %r6
  %r8 = icmp sle i64 %r7, 0
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_1, label %if_e_2
if_t_1:
  ret void
if_e_2:
  br label %if_x_3
if_x_3:
  %r10 = load i64, ptr %r9
  %r11 = load i64, ptr %r6
  %r12 = sub i64 %r11, 1
  store i64 %r12, ptr %r13
  %r14 = load ptr, ptr %r2
  %r15 = getelementptr inbounds i8, ptr %r14, i64 0
  %r16 = load i64, ptr %r13
  store i64 %r16, ptr %r15
  %r17 = load ptr, ptr %r2
  %r18 = getelementptr inbounds i8, ptr %r17, i64 8
  %r19 = load ptr, ptr %r18
  store ptr %r19, ptr %r20
  %r22 = load i64, ptr %r13
  %r23 = icmp eq i64 %r22, 0
  store i1 %r23, ptr %r21
  br i1 %r23, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r24 = load ptr, ptr %r20
  %r25 = icmp eq ptr %r24, null
  %r27 = xor i1 %r25, true
  store i1 %r27, ptr %r21
  br label %sc_end_5
sc_end_5:
  %r28 = load i1, ptr %r21
  store i64 0, ptr %r29
  br i1 %r28, label %if_t_6, label %if_e_7
if_t_6:
  %r30 = load ptr, ptr %r20
  %r31 = getelementptr inbounds i8, ptr %r30, i64 0
  %r32 = load ptr, ptr %r31
  store ptr %r32, ptr %r33
  br label %w_c_9
w_c_9:
  %r34 = load ptr, ptr %r33
  %r35 = icmp eq ptr %r34, null
  %r37 = xor i1 %r35, true
  br i1 %r37, label %w_b_10, label %w_e_11
w_b_10:
  %r38 = load ptr, ptr %r33
  %r39 = getelementptr inbounds i8, ptr %r38, i64 0
  %r40 = load ptr, ptr %r39
  store ptr %r40, ptr %r41
  %r42 = load ptr, ptr %r33
  call void @free(ptr %r42)
  %r43 = load ptr, ptr %r41
  store ptr %r43, ptr %r33
  br label %w_c_9
w_e_11:
  %r44 = load ptr, ptr %r20
  %r45 = getelementptr inbounds i8, ptr %r44, i64 0
  store ptr null, ptr %r45
  %r46 = load ptr, ptr %r20
  %r47 = getelementptr inbounds i8, ptr %r46, i64 16
  store i64 0, ptr %r47
  %r48 = load ptr, ptr %r2
  %r49 = getelementptr inbounds i8, ptr %r48, i64 16
  %r50 = load ptr, ptr %r20
  store ptr %r50, ptr %r49
  %r51 = load ptr, ptr %r2
  %r52 = getelementptr inbounds i8, ptr %r51, i64 24
  store i64 0, ptr %r52
  store i64 0, ptr %r29
  br label %if_x_8
if_e_7:
  br label %if_x_8
if_x_8:
  %r53 = load i64, ptr %r29
  ret void
}

define i64 @bs_arena_used() {
entry:
  %r1 = call ptr @bs_rt_tls_state()
  %r2 = getelementptr inbounds i8, ptr %r1, i64 24
  %r3 = load i64, ptr %r2
  ret i64 %r3
}

define ptr @bs_rt_alloc_raw(i32 %arg_kind, i32 %arg_meta, i64 %arg_payload_bytes) {
entry:
  %r1 = alloca i32
  %r2 = alloca i32
  %r3 = alloca i64
  %r6 = alloca i64
  %r9 = alloca i64
  %r12 = alloca i64
  %r15 = alloca i64
  %r17 = alloca ptr
  %r18 = alloca i1
  %r26 = alloca i64
  %r30 = alloca ptr
  %r47 = alloca ptr
  %r50 = alloca i64
  store i32 %arg_kind, ptr %r1
  store i32 %arg_meta, ptr %r2
  store i64 %arg_payload_bytes, ptr %r3
  %r4 = load i32, ptr %r1
  %r5 = sext i32 %r4 to i64
  store i64 %r5, ptr %r6
  %r7 = load i64, ptr %r3
  %r8 = icmp sgt i64 %r7, 0
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_1, label %if_e_2
if_t_1:
  %r10 = load i64, ptr %r3
  store i64 %r10, ptr %r9
  br label %if_x_3
if_e_2:
  store i64 0, ptr %r9
  br label %if_x_3
if_x_3:
  %r11 = load i64, ptr %r9
  store i64 %r11, ptr %r12
  %r13 = load i64, ptr %r12
  %r14 = add i64 16, %r13
  store i64 %r14, ptr %r15
  %r16 = call ptr @bs_rt_tls_state()
  store ptr %r16, ptr %r17
  %r19 = load ptr, ptr %r17
  %r20 = getelementptr inbounds i8, ptr %r19, i64 0
  %r21 = load i64, ptr %r20
  %r22 = icmp sgt i64 %r21, 0
  store i1 %r22, ptr %r18
  br i1 %r22, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r23 = load i64, ptr %r6
  %r24 = call i1 @bs_fn_runtime_bs_alloc_bs_kind_arena_safe(i64 %r23)
  store i1 %r24, ptr %r18
  br label %sc_end_5
sc_end_5:
  %r25 = load i1, ptr %r18
  store i64 0, ptr %r26
  br i1 %r25, label %if_t_6, label %if_e_7
if_t_6:
  %r27 = load ptr, ptr %r17
  %r28 = load i64, ptr %r15
  %r29 = call ptr @bs_fn_runtime_bs_alloc_bs_arena_alloc_bytes(ptr %r27, i64 %r28, i1 false)
  store ptr %r29, ptr %r30
  %r31 = load ptr, ptr %r30
  %r32 = sub i64 0, 2
  store i64 %r32, ptr %r31
  %r33 = load ptr, ptr %r30
  %r34 = getelementptr inbounds i8, ptr %r33, i64 8
  %r35 = load i64, ptr %r6
  %r36 = trunc i64 %r35 to i32
  store i32 %r36, ptr %r34
  %r37 = load ptr, ptr %r30
  %r38 = getelementptr inbounds i8, ptr %r37, i64 12
  %r39 = load i32, ptr %r2
  %r40 = sext i32 %r39 to i64
  %r41 = trunc i64 %r40 to i32
  store i32 %r41, ptr %r38
  %r42 = load ptr, ptr %r30
  ret ptr %r42
if_e_7:
  br label %if_x_8
if_x_8:
  %r43 = load i64, ptr %r26
  %r44 = inttoptr i64 %r43 to ptr
  %r45 = load i64, ptr %r15
  %r46 = call ptr @malloc(i64 %r45)
  store ptr %r46, ptr %r47
  %r48 = load ptr, ptr %r47
  %r49 = icmp eq ptr %r48, null
  store i64 0, ptr %r50
  br i1 %r49, label %if_t_9, label %if_e_10
if_t_9:
  %r51 = trunc i64 1 to i32
  call void @exit(i32 %r51)
  store i64 0, ptr %r50
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r52 = load i64, ptr %r50
  %r53 = load ptr, ptr %r47
  store i64 1, ptr %r53
  %r54 = load ptr, ptr %r47
  %r55 = getelementptr inbounds i8, ptr %r54, i64 8
  %r56 = load i64, ptr %r6
  %r57 = trunc i64 %r56 to i32
  store i32 %r57, ptr %r55
  %r58 = load ptr, ptr %r47
  %r59 = getelementptr inbounds i8, ptr %r58, i64 12
  %r60 = load i32, ptr %r2
  %r61 = sext i32 %r60 to i64
  %r62 = trunc i64 %r61 to i32
  store i32 %r62, ptr %r59
  %r63 = load ptr, ptr %r47
  ret ptr %r63
}

define ptr @bs_alloc(i32 %arg_kind, i32 %arg_meta, i64 %arg_payload_bytes) {
entry:
  %r1 = alloca i32
  %r2 = alloca i32
  %r3 = alloca i64
  %r6 = alloca i64
  %r9 = alloca i64
  %r12 = alloca i64
  %r15 = alloca i64
  %r17 = alloca ptr
  %r18 = alloca i1
  %r26 = alloca i64
  %r30 = alloca ptr
  %r47 = alloca ptr
  %r50 = alloca i64
  store i32 %arg_kind, ptr %r1
  store i32 %arg_meta, ptr %r2
  store i64 %arg_payload_bytes, ptr %r3
  %r4 = load i32, ptr %r1
  %r5 = sext i32 %r4 to i64
  store i64 %r5, ptr %r6
  %r7 = load i64, ptr %r3
  %r8 = icmp sgt i64 %r7, 0
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_1, label %if_e_2
if_t_1:
  %r10 = load i64, ptr %r3
  store i64 %r10, ptr %r9
  br label %if_x_3
if_e_2:
  store i64 0, ptr %r9
  br label %if_x_3
if_x_3:
  %r11 = load i64, ptr %r9
  store i64 %r11, ptr %r12
  %r13 = load i64, ptr %r12
  %r14 = add i64 16, %r13
  store i64 %r14, ptr %r15
  %r16 = call ptr @bs_rt_tls_state()
  store ptr %r16, ptr %r17
  %r19 = load ptr, ptr %r17
  %r20 = getelementptr inbounds i8, ptr %r19, i64 0
  %r21 = load i64, ptr %r20
  %r22 = icmp sgt i64 %r21, 0
  store i1 %r22, ptr %r18
  br i1 %r22, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r23 = load i64, ptr %r6
  %r24 = call i1 @bs_fn_runtime_bs_alloc_bs_kind_arena_safe(i64 %r23)
  store i1 %r24, ptr %r18
  br label %sc_end_5
sc_end_5:
  %r25 = load i1, ptr %r18
  store i64 0, ptr %r26
  br i1 %r25, label %if_t_6, label %if_e_7
if_t_6:
  %r27 = load ptr, ptr %r17
  %r28 = load i64, ptr %r15
  %r29 = call ptr @bs_fn_runtime_bs_alloc_bs_arena_alloc_bytes(ptr %r27, i64 %r28, i1 true)
  store ptr %r29, ptr %r30
  %r31 = load ptr, ptr %r30
  %r32 = sub i64 0, 2
  store i64 %r32, ptr %r31
  %r33 = load ptr, ptr %r30
  %r34 = getelementptr inbounds i8, ptr %r33, i64 8
  %r35 = load i64, ptr %r6
  %r36 = trunc i64 %r35 to i32
  store i32 %r36, ptr %r34
  %r37 = load ptr, ptr %r30
  %r38 = getelementptr inbounds i8, ptr %r37, i64 12
  %r39 = load i32, ptr %r2
  %r40 = sext i32 %r39 to i64
  %r41 = trunc i64 %r40 to i32
  store i32 %r41, ptr %r38
  %r42 = load ptr, ptr %r30
  ret ptr %r42
if_e_7:
  br label %if_x_8
if_x_8:
  %r43 = load i64, ptr %r26
  %r44 = inttoptr i64 %r43 to ptr
  %r45 = load i64, ptr %r15
  %r46 = call ptr @calloc(i64 1, i64 %r45)
  store ptr %r46, ptr %r47
  %r48 = load ptr, ptr %r47
  %r49 = icmp eq ptr %r48, null
  store i64 0, ptr %r50
  br i1 %r49, label %if_t_9, label %if_e_10
if_t_9:
  %r51 = trunc i64 1 to i32
  call void @exit(i32 %r51)
  store i64 0, ptr %r50
  br label %if_x_11
if_e_10:
  br label %if_x_11
if_x_11:
  %r52 = load i64, ptr %r50
  %r53 = load ptr, ptr %r47
  store i64 1, ptr %r53
  %r54 = load ptr, ptr %r47
  %r55 = getelementptr inbounds i8, ptr %r54, i64 8
  %r56 = load i64, ptr %r6
  %r57 = trunc i64 %r56 to i32
  store i32 %r57, ptr %r55
  %r58 = load ptr, ptr %r47
  %r59 = getelementptr inbounds i8, ptr %r58, i64 12
  %r60 = load i32, ptr %r2
  %r61 = sext i32 %r60 to i64
  %r62 = trunc i64 %r61 to i32
  store i32 %r62, ptr %r59
  %r63 = load ptr, ptr %r47
  ret ptr %r63
}

define i8 @bs_enum_pool_push(ptr %arg_p) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r7 = alloca i64
  %r10 = alloca i64
  store ptr %arg_p, ptr %r1
  %r2 = call ptr @bs_rt_tls_state()
  store ptr %r2, ptr %r3
  %r4 = load ptr, ptr %r3
  %r5 = getelementptr inbounds i8, ptr %r4, i64 32
  %r6 = load i64, ptr %r5
  store i64 %r6, ptr %r7
  %r8 = load i64, ptr %r7
  %r9 = icmp slt i64 %r8, 256
  store i64 0, ptr %r10
  br i1 %r9, label %if_t_1, label %if_e_2
if_t_1:
  %r11 = load ptr, ptr %r3
  %r12 = load i64, ptr %r7
  %r13 = mul i64 %r12, 8
  %r14 = add i64 40, %r13
  %r15 = getelementptr inbounds i8, ptr %r11, i64 %r14
  %r16 = load ptr, ptr %r1
  store ptr %r16, ptr %r15
  %r17 = load ptr, ptr %r3
  %r18 = getelementptr inbounds i8, ptr %r17, i64 32
  %r19 = load i64, ptr %r7
  %r20 = add i64 %r19, 1
  store i64 %r20, ptr %r18
  %r21 = trunc i64 1 to i8
  ret i8 %r21
if_e_2:
  br label %if_x_3
if_x_3:
  %r22 = load i64, ptr %r10
  %r23 = trunc i64 %r22 to i8
  %r24 = trunc i64 0 to i8
  ret i8 %r24
}

define ptr @bs_enum_new(i64 %arg_tag, i64 %arg_payload0) {
entry:
  %r1 = alloca i64
  %r2 = alloca i64
  %r4 = alloca ptr
  %r8 = alloca i64
  %r11 = alloca i64
  %r14 = alloca i64
  %r24 = alloca ptr
  %r42 = alloca ptr
  store i64 %arg_tag, ptr %r1
  store i64 %arg_payload0, ptr %r2
  %r3 = call ptr @bs_rt_tls_state()
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = getelementptr inbounds i8, ptr %r5, i64 32
  %r7 = load i64, ptr %r6
  store i64 %r7, ptr %r8
  %r9 = load i64, ptr %r8
  %r10 = icmp sgt i64 %r9, 0
  store i64 0, ptr %r11
  br i1 %r10, label %if_t_1, label %if_e_2
if_t_1:
  %r12 = load i64, ptr %r8
  %r13 = sub i64 %r12, 1
  store i64 %r13, ptr %r14
  %r15 = load ptr, ptr %r4
  %r16 = getelementptr inbounds i8, ptr %r15, i64 32
  %r17 = load i64, ptr %r14
  store i64 %r17, ptr %r16
  %r18 = load ptr, ptr %r4
  %r19 = load i64, ptr %r14
  %r20 = mul i64 %r19, 8
  %r21 = add i64 40, %r20
  %r22 = getelementptr inbounds i8, ptr %r18, i64 %r21
  %r23 = load ptr, ptr %r22
  store ptr %r23, ptr %r24
  %r25 = load ptr, ptr %r24
  store i64 1, ptr %r25
  %r26 = load ptr, ptr %r24
  %r27 = getelementptr inbounds i8, ptr %r26, i64 8
  %r28 = trunc i64 12 to i32
  store i32 %r28, ptr %r27
  %r29 = load ptr, ptr %r24
  %r30 = getelementptr inbounds i8, ptr %r29, i64 12
  %r31 = load i64, ptr %r1
  %r32 = trunc i64 %r31 to i32
  store i32 %r32, ptr %r30
  %r33 = load ptr, ptr %r24
  %r34 = ptrtoint ptr %r33 to i64
  store i64 %r34, ptr %r11
  br label %if_x_3
if_e_2:
  %r35 = trunc i64 12 to i32
  %r36 = load i64, ptr %r1
  %r37 = trunc i64 %r36 to i32
  %r38 = call ptr @bs_rt_alloc_raw(i32 %r35, i32 %r37, i64 16)
  %r39 = ptrtoint ptr %r38 to i64
  store i64 %r39, ptr %r11
  br label %if_x_3
if_x_3:
  %r40 = load i64, ptr %r11
  %r41 = inttoptr i64 %r40 to ptr
  store ptr %r41, ptr %r42
  %r43 = load ptr, ptr %r42
  %r44 = getelementptr inbounds i8, ptr %r43, i64 16
  %r45 = load i64, ptr %r1
  store i64 %r45, ptr %r44
  %r46 = load ptr, ptr %r42
  %r47 = getelementptr inbounds i8, ptr %r46, i64 24
  %r48 = load i64, ptr %r2
  store i64 %r48, ptr %r47
  %r49 = load ptr, ptr %r42
  ret ptr %r49
}

define ptr @bs_str_new(ptr %arg_data, i64 %arg_len) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r5 = alloca i64
  %r15 = alloca ptr
  %r18 = alloca ptr
  %r23 = alloca i64
  %r28 = alloca ptr
  store ptr %arg_data, ptr %r1
  store i64 %arg_len, ptr %r2
  %r3 = load i64, ptr %r2
  %r4 = icmp sle i64 %r3, 0
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  %r6 = call ptr @bs_rt_empty_str()
  ret ptr %r6
if_e_2:
  br label %if_x_3
if_x_3:
  %r7 = load i64, ptr %r5
  %r8 = inttoptr i64 %r7 to ptr
  %r9 = trunc i64 1 to i32
  %r10 = load i64, ptr %r2
  %r11 = trunc i64 %r10 to i32
  %r12 = load i64, ptr %r2
  %r13 = add i64 %r12, 1
  %r14 = call ptr @bs_rt_alloc_raw(i32 %r9, i32 %r11, i64 %r13)
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r15
  %r17 = getelementptr inbounds i8, ptr %r16, i64 16
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r1
  %r20 = icmp eq ptr %r19, null
  %r22 = xor i1 %r20, true
  store i64 0, ptr %r23
  br i1 %r22, label %if_t_4, label %if_e_5
if_t_4:
  %r24 = load ptr, ptr %r18
  %r25 = load ptr, ptr %r1
  %r26 = load i64, ptr %r2
  %r27 = call ptr @memcpy(ptr %r24, ptr %r25, i64 %r26)
  store ptr %r27, ptr %r28
  store i64 0, ptr %r23
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r29 = load i64, ptr %r23
  %r30 = load ptr, ptr %r18
  %r31 = load i64, ptr %r2
  %r32 = getelementptr inbounds i8, ptr %r30, i64 %r31
  %r33 = trunc i64 0 to i8
  store i8 %r33, ptr %r32
  %r34 = load ptr, ptr %r15
  ret ptr %r34
}

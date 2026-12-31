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
declare void @bs_cond_wait(ptr, ptr)
declare ptr @bs_mutex_new()
declare i64 @bs_thread_join_timeout(ptr, i64, ptr)
declare void @bs_cond_signal(ptr)
declare ptr @bs_cond_new()
declare i64 @bs_thread_join(ptr)
declare void @free(ptr)
declare i64 @bs_cond_wait_ms(ptr, ptr, i64)
declare ptr @malloc(i64)
declare void @bs_cond_broadcast(ptr)
declare void @bs_mutex_lock(ptr)
declare ptr @bs_thread_spawn(ptr, ptr)
declare void @bs_mutex_unlock(ptr)



define ptr @bs_chan_new() {
entry:
  %r4 = alloca ptr
  %r7 = alloca i64
  %r10 = alloca i64
  %r14 = alloca ptr
  %r1 = trunc i64 15 to i32
  %r2 = trunc i64 0 to i32
  %r3 = call ptr @bs_alloc(i32 %r1, i32 %r2, i64 56)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = icmp eq ptr %r5, null
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  ret ptr null
if_e_2:
  br label %if_x_3
if_x_3:
  %r8 = load i64, ptr %r7
  %r9 = inttoptr i64 %r8 to ptr
  store i64 16, ptr %r10
  %r11 = load i64, ptr %r10
  %r12 = mul i64 %r11, 8
  %r13 = call ptr @malloc(i64 %r12)
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r4
  %r16 = getelementptr inbounds i8, ptr %r15, i64 16
  %r17 = call ptr @bs_mutex_new()
  store ptr %r17, ptr %r16
  %r18 = load ptr, ptr %r4
  %r19 = getelementptr inbounds i8, ptr %r18, i64 24
  %r20 = call ptr @bs_cond_new()
  store ptr %r20, ptr %r19
  %r21 = load ptr, ptr %r4
  %r22 = getelementptr inbounds i8, ptr %r21, i64 32
  %r23 = load ptr, ptr %r14
  store ptr %r23, ptr %r22
  %r24 = load ptr, ptr %r4
  %r25 = getelementptr inbounds i8, ptr %r24, i64 40
  %r26 = load i64, ptr %r10
  store i64 %r26, ptr %r25
  %r27 = load ptr, ptr %r4
  %r28 = getelementptr inbounds i8, ptr %r27, i64 48
  store i64 0, ptr %r28
  %r29 = load ptr, ptr %r4
  %r30 = getelementptr inbounds i8, ptr %r29, i64 56
  store i64 0, ptr %r30
  %r31 = load ptr, ptr %r4
  %r32 = getelementptr inbounds i8, ptr %r31, i64 64
  store i64 0, ptr %r32
  %r33 = load ptr, ptr %r4
  ret ptr %r33
}

define i64 @bs_chan_send(ptr %arg_ch, i64 %arg_val) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r5 = alloca i64
  %r10 = alloca ptr
  %r14 = alloca ptr
  %r20 = alloca i64
  %r26 = alloca ptr
  %r30 = alloca i64
  %r34 = alloca i64
  %r38 = alloca i64
  %r42 = alloca i64
  %r45 = alloca i64
  %r49 = alloca ptr
  %r50 = alloca i64
  %r59 = alloca i64
  %r65 = alloca i64
  %r90 = alloca i64
  store ptr %arg_ch, ptr %r1
  store i64 %arg_val, ptr %r2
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
  %r8 = getelementptr inbounds i8, ptr %r7, i64 16
  %r9 = load ptr, ptr %r8
  store ptr %r9, ptr %r10
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 24
  %r13 = load ptr, ptr %r12
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r10
  call void @bs_mutex_lock(ptr %r15)
  %r16 = load ptr, ptr %r1
  %r17 = getelementptr inbounds i8, ptr %r16, i64 64
  %r18 = load i64, ptr %r17
  %r19 = icmp ne i64 %r18, 0
  store i64 0, ptr %r20
  br i1 %r19, label %if_t_4, label %if_e_5
if_t_4:
  %r21 = load ptr, ptr %r10
  call void @bs_mutex_unlock(ptr %r21)
  ret i64 0
if_e_5:
  br label %if_x_6
if_x_6:
  %r22 = load i64, ptr %r20
  %r23 = load ptr, ptr %r1
  %r24 = getelementptr inbounds i8, ptr %r23, i64 32
  %r25 = load ptr, ptr %r24
  store ptr %r25, ptr %r26
  %r27 = load ptr, ptr %r1
  %r28 = getelementptr inbounds i8, ptr %r27, i64 40
  %r29 = load i64, ptr %r28
  store i64 %r29, ptr %r30
  %r31 = load ptr, ptr %r1
  %r32 = getelementptr inbounds i8, ptr %r31, i64 48
  %r33 = load i64, ptr %r32
  store i64 %r33, ptr %r34
  %r35 = load ptr, ptr %r1
  %r36 = getelementptr inbounds i8, ptr %r35, i64 56
  %r37 = load i64, ptr %r36
  store i64 %r37, ptr %r38
  %r39 = load i64, ptr %r38
  %r40 = load i64, ptr %r30
  %r41 = icmp sge i64 %r39, %r40
  store i64 0, ptr %r42
  br i1 %r41, label %if_t_7, label %if_e_8
if_t_7:
  %r43 = load i64, ptr %r30
  %r44 = mul i64 %r43, 2
  store i64 %r44, ptr %r45
  %r46 = load i64, ptr %r45
  %r47 = mul i64 %r46, 8
  %r48 = call ptr @malloc(i64 %r47)
  store ptr %r48, ptr %r49
  store i64 0, ptr %r50
  br label %w_c_10
w_c_10:
  %r51 = load i64, ptr %r50
  %r52 = load i64, ptr %r38
  %r53 = icmp slt i64 %r51, %r52
  br i1 %r53, label %w_b_11, label %w_e_12
w_b_11:
  %r54 = load i64, ptr %r34
  %r55 = load i64, ptr %r50
  %r56 = add i64 %r54, %r55
  %r57 = load i64, ptr %r30
  %r58 = srem i64 %r56, %r57
  store i64 %r58, ptr %r59
  %r60 = load ptr, ptr %r26
  %r61 = load i64, ptr %r59
  %r62 = mul i64 %r61, 8
  %r63 = getelementptr inbounds i8, ptr %r60, i64 %r62
  %r64 = load i64, ptr %r63
  store i64 %r64, ptr %r65
  %r66 = load ptr, ptr %r49
  %r67 = load i64, ptr %r50
  %r68 = mul i64 %r67, 8
  %r69 = getelementptr inbounds i8, ptr %r66, i64 %r68
  %r70 = load i64, ptr %r65
  store i64 %r70, ptr %r69
  %r71 = load i64, ptr %r50
  %r72 = add i64 %r71, 1
  store i64 %r72, ptr %r50
  br label %w_c_10
w_e_12:
  %r73 = load ptr, ptr %r26
  call void @free(ptr %r73)
  %r74 = load ptr, ptr %r49
  store ptr %r74, ptr %r26
  %r75 = load i64, ptr %r45
  store i64 %r75, ptr %r30
  store i64 0, ptr %r34
  %r76 = load ptr, ptr %r1
  %r77 = getelementptr inbounds i8, ptr %r76, i64 32
  %r78 = load ptr, ptr %r26
  store ptr %r78, ptr %r77
  %r79 = load ptr, ptr %r1
  %r80 = getelementptr inbounds i8, ptr %r79, i64 40
  %r81 = load i64, ptr %r30
  store i64 %r81, ptr %r80
  %r82 = load ptr, ptr %r1
  %r83 = getelementptr inbounds i8, ptr %r82, i64 48
  store i64 0, ptr %r83
  store i64 0, ptr %r42
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r84 = load i64, ptr %r42
  %r85 = load i64, ptr %r34
  %r86 = load i64, ptr %r38
  %r87 = add i64 %r85, %r86
  %r88 = load i64, ptr %r30
  %r89 = srem i64 %r87, %r88
  store i64 %r89, ptr %r90
  %r91 = load ptr, ptr %r26
  %r92 = load i64, ptr %r90
  %r93 = mul i64 %r92, 8
  %r94 = getelementptr inbounds i8, ptr %r91, i64 %r93
  %r95 = load i64, ptr %r2
  store i64 %r95, ptr %r94
  %r96 = load ptr, ptr %r1
  %r97 = getelementptr inbounds i8, ptr %r96, i64 56
  %r98 = load i64, ptr %r38
  %r99 = add i64 %r98, 1
  store i64 %r99, ptr %r97
  %r100 = load ptr, ptr %r14
  call void @bs_cond_signal(ptr %r100)
  %r101 = load ptr, ptr %r10
  call void @bs_mutex_unlock(ptr %r101)
  ret i64 1
}

define ptr @bs_chan_recv(ptr %arg_ch) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r11 = alloca ptr
  %r15 = alloca ptr
  %r17 = alloca i1
  %r32 = alloca i64
  %r35 = alloca i64
  %r43 = alloca ptr
  %r47 = alloca i64
  %r51 = alloca i64
  %r57 = alloca i64
  store ptr %arg_ch, ptr %r1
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
  %r10 = load ptr, ptr %r9
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r1
  %r13 = getelementptr inbounds i8, ptr %r12, i64 24
  %r14 = load ptr, ptr %r13
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r11
  call void @bs_mutex_lock(ptr %r16)
  br label %w_c_4
w_c_4:
  %r18 = load ptr, ptr %r1
  %r19 = getelementptr inbounds i8, ptr %r18, i64 56
  %r20 = load i64, ptr %r19
  %r21 = icmp eq i64 %r20, 0
  store i1 %r21, ptr %r17
  br i1 %r21, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r22 = load ptr, ptr %r1
  %r23 = getelementptr inbounds i8, ptr %r22, i64 64
  %r24 = load i64, ptr %r23
  %r25 = icmp eq i64 %r24, 0
  store i1 %r25, ptr %r17
  br label %sc_end_8
sc_end_8:
  %r26 = load i1, ptr %r17
  br i1 %r26, label %w_b_5, label %w_e_6
w_b_5:
  %r27 = load ptr, ptr %r15
  %r28 = load ptr, ptr %r11
  call void @bs_cond_wait(ptr %r27, ptr %r28)
  br label %w_c_4
w_e_6:
  %r29 = load ptr, ptr %r1
  %r30 = getelementptr inbounds i8, ptr %r29, i64 56
  %r31 = load i64, ptr %r30
  store i64 %r31, ptr %r32
  %r33 = load i64, ptr %r32
  %r34 = icmp eq i64 %r33, 0
  store i64 0, ptr %r35
  br i1 %r34, label %if_t_9, label %if_e_10
if_t_9:
  %r36 = load ptr, ptr %r11
  call void @bs_mutex_unlock(ptr %r36)
  %r37 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r37
if_e_10:
  br label %if_x_11
if_x_11:
  %r38 = load i64, ptr %r35
  %r39 = inttoptr i64 %r38 to ptr
  %r40 = load ptr, ptr %r1
  %r41 = getelementptr inbounds i8, ptr %r40, i64 32
  %r42 = load ptr, ptr %r41
  store ptr %r42, ptr %r43
  %r44 = load ptr, ptr %r1
  %r45 = getelementptr inbounds i8, ptr %r44, i64 40
  %r46 = load i64, ptr %r45
  store i64 %r46, ptr %r47
  %r48 = load ptr, ptr %r1
  %r49 = getelementptr inbounds i8, ptr %r48, i64 48
  %r50 = load i64, ptr %r49
  store i64 %r50, ptr %r51
  %r52 = load ptr, ptr %r43
  %r53 = load i64, ptr %r51
  %r54 = mul i64 %r53, 8
  %r55 = getelementptr inbounds i8, ptr %r52, i64 %r54
  %r56 = load i64, ptr %r55
  store i64 %r56, ptr %r57
  %r58 = load ptr, ptr %r1
  %r59 = getelementptr inbounds i8, ptr %r58, i64 48
  %r60 = load i64, ptr %r51
  %r61 = add i64 %r60, 1
  %r62 = load i64, ptr %r47
  %r63 = srem i64 %r61, %r62
  store i64 %r63, ptr %r59
  %r64 = load ptr, ptr %r1
  %r65 = getelementptr inbounds i8, ptr %r64, i64 56
  %r66 = load i64, ptr %r32
  %r67 = sub i64 %r66, 1
  store i64 %r67, ptr %r65
  %r68 = load ptr, ptr %r11
  call void @bs_mutex_unlock(ptr %r68)
  %r69 = load i64, ptr %r57
  %r70 = call ptr @bs_enum_new(i64 1, i64 %r69)
  ret ptr %r70
}

define ptr @bs_chan_try_recv(ptr %arg_ch) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r11 = alloca ptr
  %r16 = alloca i64
  %r19 = alloca i64
  %r27 = alloca ptr
  %r31 = alloca i64
  %r35 = alloca i64
  %r41 = alloca i64
  store ptr %arg_ch, ptr %r1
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
  %r10 = load ptr, ptr %r9
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r11
  call void @bs_mutex_lock(ptr %r12)
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 56
  %r15 = load i64, ptr %r14
  store i64 %r15, ptr %r16
  %r17 = load i64, ptr %r16
  %r18 = icmp eq i64 %r17, 0
  store i64 0, ptr %r19
  br i1 %r18, label %if_t_4, label %if_e_5
if_t_4:
  %r20 = load ptr, ptr %r11
  call void @bs_mutex_unlock(ptr %r20)
  %r21 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r21
if_e_5:
  br label %if_x_6
if_x_6:
  %r22 = load i64, ptr %r19
  %r23 = inttoptr i64 %r22 to ptr
  %r24 = load ptr, ptr %r1
  %r25 = getelementptr inbounds i8, ptr %r24, i64 32
  %r26 = load ptr, ptr %r25
  store ptr %r26, ptr %r27
  %r28 = load ptr, ptr %r1
  %r29 = getelementptr inbounds i8, ptr %r28, i64 40
  %r30 = load i64, ptr %r29
  store i64 %r30, ptr %r31
  %r32 = load ptr, ptr %r1
  %r33 = getelementptr inbounds i8, ptr %r32, i64 48
  %r34 = load i64, ptr %r33
  store i64 %r34, ptr %r35
  %r36 = load ptr, ptr %r27
  %r37 = load i64, ptr %r35
  %r38 = mul i64 %r37, 8
  %r39 = getelementptr inbounds i8, ptr %r36, i64 %r38
  %r40 = load i64, ptr %r39
  store i64 %r40, ptr %r41
  %r42 = load ptr, ptr %r1
  %r43 = getelementptr inbounds i8, ptr %r42, i64 48
  %r44 = load i64, ptr %r35
  %r45 = add i64 %r44, 1
  %r46 = load i64, ptr %r31
  %r47 = srem i64 %r45, %r46
  store i64 %r47, ptr %r43
  %r48 = load ptr, ptr %r1
  %r49 = getelementptr inbounds i8, ptr %r48, i64 56
  %r50 = load i64, ptr %r16
  %r51 = sub i64 %r50, 1
  store i64 %r51, ptr %r49
  %r52 = load ptr, ptr %r11
  call void @bs_mutex_unlock(ptr %r52)
  %r53 = load i64, ptr %r41
  %r54 = call ptr @bs_enum_new(i64 1, i64 %r53)
  ret ptr %r54
}

define ptr @bs_chan_recv_timeout(ptr %arg_ch, i64 %arg_ms) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r5 = alloca i64
  %r12 = alloca ptr
  %r16 = alloca ptr
  %r18 = alloca i1
  %r19 = alloca i1
  %r32 = alloca i64
  %r41 = alloca i64
  %r44 = alloca i64
  %r52 = alloca ptr
  %r56 = alloca i64
  %r60 = alloca i64
  %r66 = alloca i64
  store ptr %arg_ch, ptr %r1
  store i64 %arg_ms, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = icmp eq ptr %r3, null
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  %r6 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r6
if_e_2:
  br label %if_x_3
if_x_3:
  %r7 = load i64, ptr %r5
  %r8 = inttoptr i64 %r7 to ptr
  %r9 = load ptr, ptr %r1
  %r10 = getelementptr inbounds i8, ptr %r9, i64 16
  %r11 = load ptr, ptr %r10
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 24
  %r15 = load ptr, ptr %r14
  store ptr %r15, ptr %r16
  %r17 = load ptr, ptr %r12
  call void @bs_mutex_lock(ptr %r17)
  %r20 = load ptr, ptr %r1
  %r21 = getelementptr inbounds i8, ptr %r20, i64 56
  %r22 = load i64, ptr %r21
  %r23 = icmp eq i64 %r22, 0
  store i1 %r23, ptr %r19
  br i1 %r23, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r24 = load ptr, ptr %r1
  %r25 = getelementptr inbounds i8, ptr %r24, i64 64
  %r26 = load i64, ptr %r25
  %r27 = icmp eq i64 %r26, 0
  store i1 %r27, ptr %r19
  br label %sc_end_5
sc_end_5:
  %r28 = load i1, ptr %r19
  store i1 %r28, ptr %r18
  br i1 %r28, label %sc_rhs_6, label %sc_end_7
sc_rhs_6:
  %r29 = load i64, ptr %r2
  %r30 = icmp sgt i64 %r29, 0
  store i1 %r30, ptr %r18
  br label %sc_end_7
sc_end_7:
  %r31 = load i1, ptr %r18
  store i64 0, ptr %r32
  br i1 %r31, label %if_t_8, label %if_e_9
if_t_8:
  %r33 = load ptr, ptr %r16
  %r34 = load ptr, ptr %r12
  %r35 = load i64, ptr %r2
  %r36 = call i64 @bs_cond_wait_ms(ptr %r33, ptr %r34, i64 %r35)
  store i64 %r36, ptr %r32
  br label %if_x_10
if_e_9:
  br label %if_x_10
if_x_10:
  %r37 = load i64, ptr %r32
  %r38 = load ptr, ptr %r1
  %r39 = getelementptr inbounds i8, ptr %r38, i64 56
  %r40 = load i64, ptr %r39
  store i64 %r40, ptr %r41
  %r42 = load i64, ptr %r41
  %r43 = icmp eq i64 %r42, 0
  store i64 0, ptr %r44
  br i1 %r43, label %if_t_11, label %if_e_12
if_t_11:
  %r45 = load ptr, ptr %r12
  call void @bs_mutex_unlock(ptr %r45)
  %r46 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r46
if_e_12:
  br label %if_x_13
if_x_13:
  %r47 = load i64, ptr %r44
  %r48 = inttoptr i64 %r47 to ptr
  %r49 = load ptr, ptr %r1
  %r50 = getelementptr inbounds i8, ptr %r49, i64 32
  %r51 = load ptr, ptr %r50
  store ptr %r51, ptr %r52
  %r53 = load ptr, ptr %r1
  %r54 = getelementptr inbounds i8, ptr %r53, i64 40
  %r55 = load i64, ptr %r54
  store i64 %r55, ptr %r56
  %r57 = load ptr, ptr %r1
  %r58 = getelementptr inbounds i8, ptr %r57, i64 48
  %r59 = load i64, ptr %r58
  store i64 %r59, ptr %r60
  %r61 = load ptr, ptr %r52
  %r62 = load i64, ptr %r60
  %r63 = mul i64 %r62, 8
  %r64 = getelementptr inbounds i8, ptr %r61, i64 %r63
  %r65 = load i64, ptr %r64
  store i64 %r65, ptr %r66
  %r67 = load ptr, ptr %r1
  %r68 = getelementptr inbounds i8, ptr %r67, i64 48
  %r69 = load i64, ptr %r60
  %r70 = add i64 %r69, 1
  %r71 = load i64, ptr %r56
  %r72 = srem i64 %r70, %r71
  store i64 %r72, ptr %r68
  %r73 = load ptr, ptr %r1
  %r74 = getelementptr inbounds i8, ptr %r73, i64 56
  %r75 = load i64, ptr %r41
  %r76 = sub i64 %r75, 1
  store i64 %r76, ptr %r74
  %r77 = load ptr, ptr %r12
  call void @bs_mutex_unlock(ptr %r77)
  %r78 = load i64, ptr %r66
  %r79 = call ptr @bs_enum_new(i64 1, i64 %r78)
  ret ptr %r79
}

define i64 @bs_chan_close(ptr %arg_ch) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r9 = alloca ptr
  %r13 = alloca ptr
  store ptr %arg_ch, ptr %r1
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
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  %r8 = load ptr, ptr %r7
  store ptr %r8, ptr %r9
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 24
  %r12 = load ptr, ptr %r11
  store ptr %r12, ptr %r13
  %r14 = load ptr, ptr %r9
  call void @bs_mutex_lock(ptr %r14)
  %r15 = load ptr, ptr %r1
  %r16 = getelementptr inbounds i8, ptr %r15, i64 64
  store i64 1, ptr %r16
  %r17 = load ptr, ptr %r13
  call void @bs_cond_broadcast(ptr %r17)
  %r18 = load ptr, ptr %r9
  call void @bs_mutex_unlock(ptr %r18)
  ret i64 1
}

define i64 @bs_chan_len(ptr %arg_ch) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r9 = alloca ptr
  %r14 = alloca i64
  store ptr %arg_ch, ptr %r1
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
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  %r8 = load ptr, ptr %r7
  store ptr %r8, ptr %r9
  %r10 = load ptr, ptr %r9
  call void @bs_mutex_lock(ptr %r10)
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 56
  %r13 = load i64, ptr %r12
  store i64 %r13, ptr %r14
  %r15 = load ptr, ptr %r9
  call void @bs_mutex_unlock(ptr %r15)
  %r16 = load i64, ptr %r14
  ret i64 %r16
}

define ptr @bs_task_spawn(ptr %arg_closure) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r10 = alloca ptr
  %r14 = alloca ptr
  store ptr %arg_closure, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  ret ptr null
if_e_2:
  br label %if_x_3
if_x_3:
  %r5 = load i64, ptr %r4
  %r6 = inttoptr i64 %r5 to ptr
  %r7 = load ptr, ptr %r1
  %r8 = getelementptr inbounds i8, ptr %r7, i64 16
  %r9 = load ptr, ptr %r8
  store ptr %r9, ptr %r10
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 24
  %r13 = load ptr, ptr %r12
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r10
  %r16 = load ptr, ptr %r14
  %r17 = call ptr @bs_thread_spawn(ptr %r15, ptr %r16)
  ret ptr %r17
}

define i64 @bs_task_await(ptr %arg_task) {
entry:
  %r1 = alloca ptr
  store ptr %arg_task, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i64 @bs_thread_join(ptr %r2)
  ret i64 %r3
}

define ptr @bs_task_await_timeout(ptr %arg_task, i64 %arg_ms) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r4 = alloca ptr
  %r7 = alloca i64
  %r16 = alloca i64
  %r19 = alloca i64
  %r23 = alloca i64
  store ptr %arg_task, ptr %r1
  store i64 %arg_ms, ptr %r2
  %r3 = call ptr @malloc(i64 8)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = icmp eq ptr %r5, null
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  %r8 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r8
if_e_2:
  br label %if_x_3
if_x_3:
  %r9 = load i64, ptr %r7
  %r10 = inttoptr i64 %r9 to ptr
  %r11 = load ptr, ptr %r4
  store i64 0, ptr %r11
  %r12 = load ptr, ptr %r1
  %r13 = load i64, ptr %r2
  %r14 = load ptr, ptr %r4
  %r15 = call i64 @bs_thread_join_timeout(ptr %r12, i64 %r13, ptr %r14)
  store i64 %r15, ptr %r16
  %r17 = load ptr, ptr %r4
  %r18 = load i64, ptr %r17
  store i64 %r18, ptr %r19
  %r20 = load ptr, ptr %r4
  call void @free(ptr %r20)
  %r21 = load i64, ptr %r16
  %r22 = icmp ne i64 %r21, 0
  store i64 0, ptr %r23
  br i1 %r22, label %if_t_4, label %if_e_5
if_t_4:
  %r24 = load i64, ptr %r19
  %r25 = call ptr @bs_enum_new(i64 1, i64 %r24)
  ret ptr %r25
if_e_5:
  br label %if_x_6
if_x_6:
  %r26 = load i64, ptr %r23
  %r27 = inttoptr i64 %r26 to ptr
  %r28 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r28
}

define ptr @bs_task_all(ptr %arg_tasks) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r6 = alloca i64
  %r14 = alloca i64
  %r18 = alloca ptr
  %r19 = alloca i64
  %r28 = alloca ptr
  %r31 = alloca i64
  store ptr %arg_tasks, ptr %r1
  %r2 = call ptr @bs_list_alloc(i64 0)
  store ptr %r2, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  store i64 0, ptr %r6
  br i1 %r5, label %if_t_1, label %if_e_2
if_t_1:
  %r7 = load ptr, ptr %r3
  ret ptr %r7
if_e_2:
  br label %if_x_3
if_x_3:
  %r8 = load i64, ptr %r6
  %r9 = inttoptr i64 %r8 to ptr
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 12
  %r12 = load i32, ptr %r11
  %r13 = sext i32 %r12 to i64
  store i64 %r13, ptr %r14
  %r15 = load ptr, ptr %r1
  %r16 = getelementptr inbounds i8, ptr %r15, i64 24
  %r17 = load ptr, ptr %r16
  store ptr %r17, ptr %r18
  store i64 0, ptr %r19
  br label %w_c_4
w_c_4:
  %r20 = load i64, ptr %r19
  %r21 = load i64, ptr %r14
  %r22 = icmp slt i64 %r20, %r21
  br i1 %r22, label %w_b_5, label %w_e_6
w_b_5:
  %r23 = load ptr, ptr %r18
  %r24 = load i64, ptr %r19
  %r25 = mul i64 %r24, 8
  %r26 = getelementptr inbounds i8, ptr %r23, i64 %r25
  %r27 = load ptr, ptr %r26
  store ptr %r27, ptr %r28
  %r29 = load ptr, ptr %r28
  %r30 = call i64 @bs_thread_join(ptr %r29)
  store i64 %r30, ptr %r31
  %r32 = load ptr, ptr %r3
  %r33 = load i64, ptr %r31
  %r34 = call ptr @bs_list_push(ptr %r32, i64 %r33)
  store ptr %r34, ptr %r3
  %r35 = load i64, ptr %r19
  %r36 = add i64 %r35, 1
  store i64 %r36, ptr %r19
  br label %w_c_4
w_e_6:
  %r37 = load ptr, ptr %r3
  ret ptr %r37
}

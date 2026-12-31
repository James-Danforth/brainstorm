; Brainstorm self-hosted LLVM IR
declare ptr @bs_alloc(i32, i32, i64)
declare void @bs_inc_rc(ptr)
declare void @bs_dec_rc(ptr)
declare void @bs_assign_dec(ptr, ptr)
declare ptr @bs_record_reuse(ptr, i64)
declare ptr @bs_enum_new(i64, i64)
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
declare ptr @calloc(i64, i64)
declare ptr @realloc(ptr, i64)
declare ptr @memcpy(ptr, ptr, i64)
declare void @exit(i32)



define ptr @bs_list_alloc(i64 %arg_len) {
entry:
  %r1 = alloca i64
  %r4 = alloca i64
  %r12 = alloca i64
  %r15 = alloca i64
  %r20 = alloca ptr
  %r23 = alloca ptr
  %r26 = alloca i64
  store i64 %arg_len, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp sle i64 %r2, 0
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = trunc i64 5 to i32
  %r6 = trunc i64 0 to i32
  %r7 = call ptr @bs_alloc(i32 %r5, i32 %r6, i64 16)
  ret ptr %r7
if_e_2:
  br label %if_x_3
if_x_3:
  %r8 = load i64, ptr %r4
  %r9 = inttoptr i64 %r8 to ptr
  %r10 = load i64, ptr %r1
  %r11 = icmp sgt i64 %r10, 4
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_4, label %if_e_5
if_t_4:
  %r13 = load i64, ptr %r1
  store i64 %r13, ptr %r12
  br label %if_x_6
if_e_5:
  store i64 4, ptr %r12
  br label %if_x_6
if_x_6:
  %r14 = load i64, ptr %r12
  store i64 %r14, ptr %r15
  %r16 = trunc i64 5 to i32
  %r17 = load i64, ptr %r1
  %r18 = trunc i64 %r17 to i32
  %r19 = call ptr @bs_alloc(i32 %r16, i32 %r18, i64 16)
  store ptr %r19, ptr %r20
  %r21 = load i64, ptr %r15
  %r22 = call ptr @calloc(i64 %r21, i64 8)
  store ptr %r22, ptr %r23
  %r24 = load ptr, ptr %r23
  %r25 = icmp eq ptr %r24, null
  store i64 0, ptr %r26
  br i1 %r25, label %if_t_7, label %if_e_8
if_t_7:
  %r27 = trunc i64 1 to i32
  call void @exit(i32 %r27)
  store i64 0, ptr %r26
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r28 = load i64, ptr %r26
  %r29 = load ptr, ptr %r20
  %r30 = getelementptr inbounds i8, ptr %r29, i64 16
  %r31 = load i64, ptr %r15
  store i64 %r31, ptr %r30
  %r32 = load ptr, ptr %r20
  %r33 = getelementptr inbounds i8, ptr %r32, i64 24
  %r34 = load ptr, ptr %r23
  store ptr %r34, ptr %r33
  %r35 = load ptr, ptr %r20
  ret ptr %r35
}

define ptr @bs_list_push(ptr %arg_list_ptr, i64 %arg_val) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i1
  %r12 = alloca i64
  %r17 = alloca i64
  %r21 = alloca i64
  %r25 = alloca ptr
  %r29 = alloca i64
  %r32 = alloca i64
  %r36 = alloca i64
  %r41 = alloca ptr
  %r44 = alloca i64
  %r68 = alloca i64
  %r73 = alloca i64
  %r82 = alloca ptr
  %r86 = alloca ptr
  %r87 = alloca i1
  %r95 = alloca i64
  %r99 = alloca ptr
  %r105 = alloca ptr
  store ptr %arg_list_ptr, ptr %r1
  store i64 %arg_val, ptr %r2
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  %r7 = xor i1 %r5, true
  store i1 %r7, ptr %r3
  br i1 %r7, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r8 = load ptr, ptr %r1
  %r9 = load i64, ptr %r8
  %r10 = icmp eq i64 %r9, 1
  store i1 %r10, ptr %r3
  br label %sc_end_2
sc_end_2:
  %r11 = load i1, ptr %r3
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_3, label %if_e_4
if_t_3:
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 12
  %r15 = load i32, ptr %r14
  %r16 = sext i32 %r15 to i64
  store i64 %r16, ptr %r17
  %r18 = load ptr, ptr %r1
  %r19 = getelementptr inbounds i8, ptr %r18, i64 16
  %r20 = load i64, ptr %r19
  store i64 %r20, ptr %r21
  %r22 = load ptr, ptr %r1
  %r23 = getelementptr inbounds i8, ptr %r22, i64 24
  %r24 = load ptr, ptr %r23
  store ptr %r24, ptr %r25
  %r26 = load i64, ptr %r17
  %r27 = load i64, ptr %r21
  %r28 = icmp sge i64 %r26, %r27
  store i64 0, ptr %r29
  br i1 %r28, label %if_t_6, label %if_e_7
if_t_6:
  %r30 = load i64, ptr %r21
  %r31 = icmp sgt i64 %r30, 0
  store i64 0, ptr %r32
  br i1 %r31, label %if_t_9, label %if_e_10
if_t_9:
  %r33 = load i64, ptr %r21
  %r34 = mul i64 %r33, 2
  store i64 %r34, ptr %r32
  br label %if_x_11
if_e_10:
  store i64 4, ptr %r32
  br label %if_x_11
if_x_11:
  %r35 = load i64, ptr %r32
  store i64 %r35, ptr %r36
  %r37 = load ptr, ptr %r25
  %r38 = load i64, ptr %r36
  %r39 = mul i64 %r38, 8
  %r40 = call ptr @realloc(ptr %r37, i64 %r39)
  store ptr %r40, ptr %r41
  %r42 = load ptr, ptr %r41
  %r43 = icmp eq ptr %r42, null
  store i64 0, ptr %r44
  br i1 %r43, label %if_t_12, label %if_e_13
if_t_12:
  %r45 = trunc i64 1 to i32
  call void @exit(i32 %r45)
  store i64 0, ptr %r44
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r46 = load i64, ptr %r44
  %r47 = load ptr, ptr %r41
  store ptr %r47, ptr %r25
  %r48 = load ptr, ptr %r1
  %r49 = getelementptr inbounds i8, ptr %r48, i64 16
  %r50 = load i64, ptr %r36
  store i64 %r50, ptr %r49
  %r51 = load ptr, ptr %r1
  %r52 = getelementptr inbounds i8, ptr %r51, i64 24
  %r53 = load ptr, ptr %r25
  store ptr %r53, ptr %r52
  store i64 0, ptr %r29
  br label %if_x_8
if_e_7:
  br label %if_x_8
if_x_8:
  %r54 = load i64, ptr %r29
  %r55 = load ptr, ptr %r25
  %r56 = load i64, ptr %r17
  %r57 = mul i64 %r56, 8
  %r58 = getelementptr inbounds i8, ptr %r55, i64 %r57
  %r59 = load i64, ptr %r2
  store i64 %r59, ptr %r58
  %r60 = load ptr, ptr %r1
  %r61 = getelementptr inbounds i8, ptr %r60, i64 12
  %r62 = load i64, ptr %r17
  %r63 = add i64 %r62, 1
  %r64 = trunc i64 %r63 to i32
  store i32 %r64, ptr %r61
  %r65 = load ptr, ptr %r1
  ret ptr %r65
if_e_4:
  br label %if_x_5
if_x_5:
  %r66 = load i64, ptr %r12
  %r67 = inttoptr i64 %r66 to ptr
  store i64 0, ptr %r68
  %r69 = load ptr, ptr %r1
  %r70 = icmp eq ptr %r69, null
  %r72 = xor i1 %r70, true
  store i64 0, ptr %r73
  br i1 %r72, label %if_t_15, label %if_e_16
if_t_15:
  %r74 = load ptr, ptr %r1
  %r75 = getelementptr inbounds i8, ptr %r74, i64 12
  %r76 = load i32, ptr %r75
  %r77 = sext i32 %r76 to i64
  store i64 %r77, ptr %r68
  store i64 0, ptr %r73
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r78 = load i64, ptr %r73
  %r79 = load i64, ptr %r68
  %r80 = add i64 %r79, 1
  %r81 = call ptr @bs_list_alloc(i64 %r80)
  store ptr %r81, ptr %r82
  %r83 = load ptr, ptr %r82
  %r84 = getelementptr inbounds i8, ptr %r83, i64 24
  %r85 = load ptr, ptr %r84
  store ptr %r85, ptr %r86
  %r88 = load ptr, ptr %r1
  %r89 = icmp eq ptr %r88, null
  %r91 = xor i1 %r89, true
  store i1 %r91, ptr %r87
  br i1 %r91, label %sc_rhs_18, label %sc_end_19
sc_rhs_18:
  %r92 = load i64, ptr %r68
  %r93 = icmp sgt i64 %r92, 0
  store i1 %r93, ptr %r87
  br label %sc_end_19
sc_end_19:
  %r94 = load i1, ptr %r87
  store i64 0, ptr %r95
  br i1 %r94, label %if_t_20, label %if_e_21
if_t_20:
  %r96 = load ptr, ptr %r1
  %r97 = getelementptr inbounds i8, ptr %r96, i64 24
  %r98 = load ptr, ptr %r97
  store ptr %r98, ptr %r99
  %r100 = load ptr, ptr %r86
  %r101 = load ptr, ptr %r99
  %r102 = load i64, ptr %r68
  %r103 = mul i64 %r102, 8
  %r104 = call ptr @memcpy(ptr %r100, ptr %r101, i64 %r103)
  store ptr %r104, ptr %r105
  store i64 0, ptr %r95
  br label %if_x_22
if_e_21:
  br label %if_x_22
if_x_22:
  %r106 = load i64, ptr %r95
  %r107 = load ptr, ptr %r86
  %r108 = load i64, ptr %r68
  %r109 = mul i64 %r108, 8
  %r110 = getelementptr inbounds i8, ptr %r107, i64 %r109
  %r111 = load i64, ptr %r2
  store i64 %r111, ptr %r110
  %r112 = load ptr, ptr %r82
  ret ptr %r112
}

define ptr @bs_list_join(ptr %arg_list_ptr, ptr %arg_sep) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r8 = alloca i64
  %r14 = alloca i64
  %r19 = alloca i64
  %r27 = alloca i64
  %r33 = alloca i64
  %r36 = alloca i64
  %r40 = alloca ptr
  %r41 = alloca i64
  %r50 = alloca ptr
  %r55 = alloca i64
  %r72 = alloca ptr
  %r75 = alloca ptr
  %r78 = alloca i64
  %r82 = alloca ptr
  %r83 = alloca i64
  %r87 = alloca i1
  %r93 = alloca i64
  %r99 = alloca ptr
  %r109 = alloca ptr
  %r114 = alloca i64
  %r119 = alloca i64
  %r122 = alloca i64
  %r128 = alloca ptr
  store ptr %arg_list_ptr, ptr %r1
  store ptr %arg_sep, ptr %r2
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
  %r26 = icmp sgt i64 %r25, 1
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_7, label %if_e_8
if_t_7:
  %r28 = load i64, ptr %r3
  %r29 = sub i64 %r28, 1
  %r30 = load i64, ptr %r14
  %r31 = mul i64 %r29, %r30
  store i64 %r31, ptr %r27
  br label %if_x_9
if_e_8:
  store i64 0, ptr %r27
  br label %if_x_9
if_x_9:
  %r32 = load i64, ptr %r27
  store i64 %r32, ptr %r33
  %r34 = load i64, ptr %r3
  %r35 = icmp sgt i64 %r34, 0
  store i64 0, ptr %r36
  br i1 %r35, label %if_t_10, label %if_e_11
if_t_10:
  %r37 = load ptr, ptr %r1
  %r38 = getelementptr inbounds i8, ptr %r37, i64 24
  %r39 = load ptr, ptr %r38
  store ptr %r39, ptr %r40
  store i64 0, ptr %r41
  br label %w_c_13
w_c_13:
  %r42 = load i64, ptr %r41
  %r43 = load i64, ptr %r3
  %r44 = icmp slt i64 %r42, %r43
  br i1 %r44, label %w_b_14, label %w_e_15
w_b_14:
  %r45 = load ptr, ptr %r40
  %r46 = load i64, ptr %r41
  %r47 = mul i64 %r46, 8
  %r48 = getelementptr inbounds i8, ptr %r45, i64 %r47
  %r49 = load ptr, ptr %r48
  store ptr %r49, ptr %r50
  %r51 = load ptr, ptr %r50
  %r52 = icmp eq ptr %r51, null
  %r54 = xor i1 %r52, true
  store i64 0, ptr %r55
  br i1 %r54, label %if_t_16, label %if_e_17
if_t_16:
  %r56 = load i64, ptr %r33
  %r57 = load ptr, ptr %r50
  %r58 = getelementptr inbounds i8, ptr %r57, i64 12
  %r59 = load i32, ptr %r58
  %r60 = sext i32 %r59 to i64
  %r61 = add i64 %r56, %r60
  store i64 %r61, ptr %r33
  store i64 0, ptr %r55
  br label %if_x_18
if_e_17:
  br label %if_x_18
if_x_18:
  %r62 = load i64, ptr %r55
  %r63 = load i64, ptr %r41
  %r64 = add i64 %r63, 1
  store i64 %r64, ptr %r41
  br label %w_c_13
w_e_15:
  store i64 0, ptr %r36
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r65 = load i64, ptr %r36
  %r66 = trunc i64 1 to i32
  %r67 = load i64, ptr %r33
  %r68 = trunc i64 %r67 to i32
  %r69 = load i64, ptr %r33
  %r70 = add i64 %r69, 1
  %r71 = call ptr @bs_alloc(i32 %r66, i32 %r68, i64 %r70)
  store ptr %r71, ptr %r72
  %r73 = load ptr, ptr %r72
  %r74 = getelementptr inbounds i8, ptr %r73, i64 16
  store ptr %r74, ptr %r75
  %r76 = load i64, ptr %r3
  %r77 = icmp sgt i64 %r76, 0
  store i64 0, ptr %r78
  br i1 %r77, label %if_t_19, label %if_e_20
if_t_19:
  %r79 = load ptr, ptr %r1
  %r80 = getelementptr inbounds i8, ptr %r79, i64 24
  %r81 = load ptr, ptr %r80
  store ptr %r81, ptr %r82
  store i64 0, ptr %r83
  br label %w_c_22
w_c_22:
  %r84 = load i64, ptr %r83
  %r85 = load i64, ptr %r3
  %r86 = icmp slt i64 %r84, %r85
  br i1 %r86, label %w_b_23, label %w_e_24
w_b_23:
  %r88 = load i64, ptr %r83
  %r89 = icmp sgt i64 %r88, 0
  store i1 %r89, ptr %r87
  br i1 %r89, label %sc_rhs_25, label %sc_end_26
sc_rhs_25:
  %r90 = load i64, ptr %r14
  %r91 = icmp sgt i64 %r90, 0
  store i1 %r91, ptr %r87
  br label %sc_end_26
sc_end_26:
  %r92 = load i1, ptr %r87
  store i64 0, ptr %r93
  br i1 %r92, label %if_t_27, label %if_e_28
if_t_27:
  %r94 = load ptr, ptr %r75
  %r95 = load ptr, ptr %r2
  %r96 = getelementptr inbounds i8, ptr %r95, i64 16
  %r97 = load i64, ptr %r14
  %r98 = call ptr @memcpy(ptr %r94, ptr %r96, i64 %r97)
  store ptr %r98, ptr %r99
  %r100 = load ptr, ptr %r75
  %r101 = load i64, ptr %r14
  %r102 = getelementptr inbounds i8, ptr %r100, i64 %r101
  store ptr %r102, ptr %r75
  store i64 0, ptr %r93
  br label %if_x_29
if_e_28:
  br label %if_x_29
if_x_29:
  %r103 = load i64, ptr %r93
  %r104 = load ptr, ptr %r82
  %r105 = load i64, ptr %r83
  %r106 = mul i64 %r105, 8
  %r107 = getelementptr inbounds i8, ptr %r104, i64 %r106
  %r108 = load ptr, ptr %r107
  store ptr %r108, ptr %r109
  %r110 = load ptr, ptr %r109
  %r111 = icmp eq ptr %r110, null
  %r113 = xor i1 %r111, true
  store i64 0, ptr %r114
  br i1 %r113, label %if_t_30, label %if_e_31
if_t_30:
  %r115 = load ptr, ptr %r109
  %r116 = getelementptr inbounds i8, ptr %r115, i64 12
  %r117 = load i32, ptr %r116
  %r118 = sext i32 %r117 to i64
  store i64 %r118, ptr %r119
  %r120 = load i64, ptr %r119
  %r121 = icmp sgt i64 %r120, 0
  store i64 0, ptr %r122
  br i1 %r121, label %if_t_33, label %if_e_34
if_t_33:
  %r123 = load ptr, ptr %r75
  %r124 = load ptr, ptr %r109
  %r125 = getelementptr inbounds i8, ptr %r124, i64 16
  %r126 = load i64, ptr %r119
  %r127 = call ptr @memcpy(ptr %r123, ptr %r125, i64 %r126)
  store ptr %r127, ptr %r128
  %r129 = load ptr, ptr %r75
  %r130 = load i64, ptr %r119
  %r131 = getelementptr inbounds i8, ptr %r129, i64 %r130
  store ptr %r131, ptr %r75
  store i64 0, ptr %r122
  br label %if_x_35
if_e_34:
  br label %if_x_35
if_x_35:
  %r132 = load i64, ptr %r122
  store i64 %r132, ptr %r114
  br label %if_x_32
if_e_31:
  br label %if_x_32
if_x_32:
  %r133 = load i64, ptr %r114
  %r134 = load i64, ptr %r83
  %r135 = add i64 %r134, 1
  store i64 %r135, ptr %r83
  br label %w_c_22
w_e_24:
  store i64 0, ptr %r78
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r136 = load i64, ptr %r78
  %r137 = load ptr, ptr %r75
  %r138 = trunc i64 0 to i8
  store i8 %r138, ptr %r137
  %r139 = load ptr, ptr %r72
  ret ptr %r139
}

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



define i64 @bs_simd_dot_i64(ptr %arg_a_ib, ptr %arg_b_ib, i64 %arg_a_off, i64 %arg_b_off, i64 %arg_n) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r4 = alloca i64
  %r5 = alloca i64
  %r6 = alloca i1
  %r7 = alloca i1
  %r8 = alloca i1
  %r9 = alloca i1
  %r24 = alloca i64
  %r30 = alloca i64
  %r35 = alloca i64
  %r36 = alloca i1
  %r37 = alloca i1
  %r38 = alloca i1
  %r58 = alloca i64
  %r65 = alloca ptr
  %r71 = alloca ptr
  %r72 = alloca i64
  %r73 = alloca i64
  store ptr %arg_a_ib, ptr %r1
  store ptr %arg_b_ib, ptr %r2
  store i64 %arg_a_off, ptr %r3
  store i64 %arg_b_off, ptr %r4
  store i64 %arg_n, ptr %r5
  %r10 = load ptr, ptr %r1
  %r11 = icmp eq ptr %r10, null
  store i1 %r11, ptr %r9
  br i1 %r11, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r12 = load ptr, ptr %r2
  %r13 = icmp eq ptr %r12, null
  store i1 %r13, ptr %r9
  br label %sc_end_2
sc_end_2:
  %r14 = load i1, ptr %r9
  store i1 %r14, ptr %r8
  br i1 %r14, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r15 = load i64, ptr %r5
  %r16 = icmp sle i64 %r15, 0
  store i1 %r16, ptr %r8
  br label %sc_end_4
sc_end_4:
  %r17 = load i1, ptr %r8
  store i1 %r17, ptr %r7
  br i1 %r17, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r18 = load i64, ptr %r3
  %r19 = icmp slt i64 %r18, 0
  store i1 %r19, ptr %r7
  br label %sc_end_6
sc_end_6:
  %r20 = load i1, ptr %r7
  store i1 %r20, ptr %r6
  br i1 %r20, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r21 = load i64, ptr %r4
  %r22 = icmp slt i64 %r21, 0
  store i1 %r22, ptr %r6
  br label %sc_end_8
sc_end_8:
  %r23 = load i1, ptr %r6
  store i64 0, ptr %r24
  br i1 %r23, label %if_t_9, label %if_e_10
if_t_9:
  ret i64 0
if_e_10:
  br label %if_x_11
if_x_11:
  %r25 = load i64, ptr %r24
  %r26 = load ptr, ptr %r1
  %r27 = getelementptr inbounds i8, ptr %r26, i64 12
  %r28 = load i32, ptr %r27
  %r29 = sext i32 %r28 to i64
  store i64 %r29, ptr %r30
  %r31 = load ptr, ptr %r2
  %r32 = getelementptr inbounds i8, ptr %r31, i64 12
  %r33 = load i32, ptr %r32
  %r34 = sext i32 %r33 to i64
  store i64 %r34, ptr %r35
  %r39 = load i64, ptr %r3
  %r40 = load i64, ptr %r30
  %r41 = icmp sgt i64 %r39, %r40
  store i1 %r41, ptr %r38
  br i1 %r41, label %sc_end_13, label %sc_rhs_12
sc_rhs_12:
  %r42 = load i64, ptr %r5
  %r43 = load i64, ptr %r30
  %r44 = load i64, ptr %r3
  %r45 = sub i64 %r43, %r44
  %r46 = icmp sgt i64 %r42, %r45
  store i1 %r46, ptr %r38
  br label %sc_end_13
sc_end_13:
  %r47 = load i1, ptr %r38
  store i1 %r47, ptr %r37
  br i1 %r47, label %sc_end_15, label %sc_rhs_14
sc_rhs_14:
  %r48 = load i64, ptr %r4
  %r49 = load i64, ptr %r35
  %r50 = icmp sgt i64 %r48, %r49
  store i1 %r50, ptr %r37
  br label %sc_end_15
sc_end_15:
  %r51 = load i1, ptr %r37
  store i1 %r51, ptr %r36
  br i1 %r51, label %sc_end_17, label %sc_rhs_16
sc_rhs_16:
  %r52 = load i64, ptr %r5
  %r53 = load i64, ptr %r35
  %r54 = load i64, ptr %r4
  %r55 = sub i64 %r53, %r54
  %r56 = icmp sgt i64 %r52, %r55
  store i1 %r56, ptr %r36
  br label %sc_end_17
sc_end_17:
  %r57 = load i1, ptr %r36
  store i64 0, ptr %r58
  br i1 %r57, label %if_t_18, label %if_e_19
if_t_18:
  ret i64 0
if_e_19:
  br label %if_x_20
if_x_20:
  %r59 = load i64, ptr %r58
  %r60 = load ptr, ptr %r1
  %r61 = load i64, ptr %r3
  %r62 = mul i64 %r61, 8
  %r63 = add i64 16, %r62
  %r64 = getelementptr inbounds i8, ptr %r60, i64 %r63
  store ptr %r64, ptr %r65
  %r66 = load ptr, ptr %r2
  %r67 = load i64, ptr %r4
  %r68 = mul i64 %r67, 8
  %r69 = add i64 16, %r68
  %r70 = getelementptr inbounds i8, ptr %r66, i64 %r69
  store ptr %r70, ptr %r71
  store i64 0, ptr %r72
  store i64 0, ptr %r73
  br label %w_c_21
w_c_21:
  %r74 = load i64, ptr %r73
  %r75 = load i64, ptr %r5
  %r76 = icmp slt i64 %r74, %r75
  br i1 %r76, label %w_b_22, label %w_e_23
w_b_22:
  %r77 = load i64, ptr %r72
  %r78 = load ptr, ptr %r65
  %r79 = load i64, ptr %r73
  %r80 = mul i64 %r79, 8
  %r81 = getelementptr inbounds i8, ptr %r78, i64 %r80
  %r82 = load i64, ptr %r81
  %r83 = load ptr, ptr %r71
  %r84 = load i64, ptr %r73
  %r85 = mul i64 %r84, 8
  %r86 = getelementptr inbounds i8, ptr %r83, i64 %r85
  %r87 = load i64, ptr %r86
  %r88 = mul i64 %r82, %r87
  %r89 = add i64 %r77, %r88
  store i64 %r89, ptr %r72
  %r90 = load i64, ptr %r73
  %r91 = add i64 %r90, 1
  store i64 %r91, ptr %r73
  br label %w_c_21
w_e_23:
  %r92 = load i64, ptr %r72
  ret i64 %r92
}

define i64 @bs_simd_sad_u8(ptr %arg_a_bytes, ptr %arg_b_bytes, i64 %arg_a_off, i64 %arg_b_off, i64 %arg_n) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r4 = alloca i64
  %r5 = alloca i64
  %r6 = alloca i1
  %r7 = alloca i1
  %r8 = alloca i1
  %r9 = alloca i1
  %r24 = alloca i64
  %r30 = alloca i64
  %r35 = alloca i64
  %r36 = alloca i1
  %r37 = alloca i1
  %r38 = alloca i1
  %r58 = alloca i64
  %r64 = alloca ptr
  %r69 = alloca ptr
  %r70 = alloca i64
  %r71 = alloca i64
  %r86 = alloca i64
  %r90 = alloca i64
  store ptr %arg_a_bytes, ptr %r1
  store ptr %arg_b_bytes, ptr %r2
  store i64 %arg_a_off, ptr %r3
  store i64 %arg_b_off, ptr %r4
  store i64 %arg_n, ptr %r5
  %r10 = load ptr, ptr %r1
  %r11 = icmp eq ptr %r10, null
  store i1 %r11, ptr %r9
  br i1 %r11, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r12 = load ptr, ptr %r2
  %r13 = icmp eq ptr %r12, null
  store i1 %r13, ptr %r9
  br label %sc_end_2
sc_end_2:
  %r14 = load i1, ptr %r9
  store i1 %r14, ptr %r8
  br i1 %r14, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r15 = load i64, ptr %r5
  %r16 = icmp sle i64 %r15, 0
  store i1 %r16, ptr %r8
  br label %sc_end_4
sc_end_4:
  %r17 = load i1, ptr %r8
  store i1 %r17, ptr %r7
  br i1 %r17, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r18 = load i64, ptr %r3
  %r19 = icmp slt i64 %r18, 0
  store i1 %r19, ptr %r7
  br label %sc_end_6
sc_end_6:
  %r20 = load i1, ptr %r7
  store i1 %r20, ptr %r6
  br i1 %r20, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r21 = load i64, ptr %r4
  %r22 = icmp slt i64 %r21, 0
  store i1 %r22, ptr %r6
  br label %sc_end_8
sc_end_8:
  %r23 = load i1, ptr %r6
  store i64 0, ptr %r24
  br i1 %r23, label %if_t_9, label %if_e_10
if_t_9:
  ret i64 0
if_e_10:
  br label %if_x_11
if_x_11:
  %r25 = load i64, ptr %r24
  %r26 = load ptr, ptr %r1
  %r27 = getelementptr inbounds i8, ptr %r26, i64 12
  %r28 = load i32, ptr %r27
  %r29 = sext i32 %r28 to i64
  store i64 %r29, ptr %r30
  %r31 = load ptr, ptr %r2
  %r32 = getelementptr inbounds i8, ptr %r31, i64 12
  %r33 = load i32, ptr %r32
  %r34 = sext i32 %r33 to i64
  store i64 %r34, ptr %r35
  %r39 = load i64, ptr %r3
  %r40 = load i64, ptr %r30
  %r41 = icmp sgt i64 %r39, %r40
  store i1 %r41, ptr %r38
  br i1 %r41, label %sc_end_13, label %sc_rhs_12
sc_rhs_12:
  %r42 = load i64, ptr %r5
  %r43 = load i64, ptr %r30
  %r44 = load i64, ptr %r3
  %r45 = sub i64 %r43, %r44
  %r46 = icmp sgt i64 %r42, %r45
  store i1 %r46, ptr %r38
  br label %sc_end_13
sc_end_13:
  %r47 = load i1, ptr %r38
  store i1 %r47, ptr %r37
  br i1 %r47, label %sc_end_15, label %sc_rhs_14
sc_rhs_14:
  %r48 = load i64, ptr %r4
  %r49 = load i64, ptr %r35
  %r50 = icmp sgt i64 %r48, %r49
  store i1 %r50, ptr %r37
  br label %sc_end_15
sc_end_15:
  %r51 = load i1, ptr %r37
  store i1 %r51, ptr %r36
  br i1 %r51, label %sc_end_17, label %sc_rhs_16
sc_rhs_16:
  %r52 = load i64, ptr %r5
  %r53 = load i64, ptr %r35
  %r54 = load i64, ptr %r4
  %r55 = sub i64 %r53, %r54
  %r56 = icmp sgt i64 %r52, %r55
  store i1 %r56, ptr %r36
  br label %sc_end_17
sc_end_17:
  %r57 = load i1, ptr %r36
  store i64 0, ptr %r58
  br i1 %r57, label %if_t_18, label %if_e_19
if_t_18:
  ret i64 0
if_e_19:
  br label %if_x_20
if_x_20:
  %r59 = load i64, ptr %r58
  %r60 = load ptr, ptr %r1
  %r61 = load i64, ptr %r3
  %r62 = add i64 16, %r61
  %r63 = getelementptr inbounds i8, ptr %r60, i64 %r62
  store ptr %r63, ptr %r64
  %r65 = load ptr, ptr %r2
  %r66 = load i64, ptr %r4
  %r67 = add i64 16, %r66
  %r68 = getelementptr inbounds i8, ptr %r65, i64 %r67
  store ptr %r68, ptr %r69
  store i64 0, ptr %r70
  store i64 0, ptr %r71
  br label %w_c_21
w_c_21:
  %r72 = load i64, ptr %r71
  %r73 = load i64, ptr %r5
  %r74 = icmp slt i64 %r72, %r73
  br i1 %r74, label %w_b_22, label %w_e_23
w_b_22:
  %r75 = load ptr, ptr %r64
  %r76 = load i64, ptr %r71
  %r77 = getelementptr inbounds i8, ptr %r75, i64 %r76
  %r78 = load i8, ptr %r77
  %r79 = zext i8 %r78 to i64
  %r80 = load ptr, ptr %r69
  %r81 = load i64, ptr %r71
  %r82 = getelementptr inbounds i8, ptr %r80, i64 %r81
  %r83 = load i8, ptr %r82
  %r84 = zext i8 %r83 to i64
  %r85 = sub i64 %r79, %r84
  store i64 %r85, ptr %r86
  %r87 = load i64, ptr %r70
  %r88 = load i64, ptr %r86
  %r89 = icmp slt i64 %r88, 0
  store i64 0, ptr %r90
  br i1 %r89, label %if_t_24, label %if_e_25
if_t_24:
  %r91 = load i64, ptr %r86
  %r92 = sub i64 0, %r91
  store i64 %r92, ptr %r90
  br label %if_x_26
if_e_25:
  %r93 = load i64, ptr %r86
  store i64 %r93, ptr %r90
  br label %if_x_26
if_x_26:
  %r94 = load i64, ptr %r90
  %r95 = add i64 %r87, %r94
  store i64 %r95, ptr %r70
  %r96 = load i64, ptr %r71
  %r97 = add i64 %r96, 1
  store i64 %r97, ptr %r71
  br label %w_c_21
w_e_23:
  %r98 = load i64, ptr %r70
  ret i64 %r98
}

define void @bs_simd_add_i64(ptr %arg_a_ib, ptr %arg_b_ib, ptr %arg_out_ib, i64 %arg_n) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca i64
  %r5 = alloca i1
  %r6 = alloca i1
  %r7 = alloca i1
  %r19 = alloca i64
  %r25 = alloca i64
  %r30 = alloca i64
  %r35 = alloca i64
  %r36 = alloca i1
  %r37 = alloca i1
  %r49 = alloca i64
  %r53 = alloca ptr
  %r56 = alloca ptr
  %r59 = alloca ptr
  %r60 = alloca i64
  store ptr %arg_a_ib, ptr %r1
  store ptr %arg_b_ib, ptr %r2
  store ptr %arg_out_ib, ptr %r3
  store i64 %arg_n, ptr %r4
  %r8 = load ptr, ptr %r1
  %r9 = icmp eq ptr %r8, null
  store i1 %r9, ptr %r7
  br i1 %r9, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r10 = load ptr, ptr %r2
  %r11 = icmp eq ptr %r10, null
  store i1 %r11, ptr %r7
  br label %sc_end_2
sc_end_2:
  %r12 = load i1, ptr %r7
  store i1 %r12, ptr %r6
  br i1 %r12, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r13 = load ptr, ptr %r3
  %r14 = icmp eq ptr %r13, null
  store i1 %r14, ptr %r6
  br label %sc_end_4
sc_end_4:
  %r15 = load i1, ptr %r6
  store i1 %r15, ptr %r5
  br i1 %r15, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r16 = load i64, ptr %r4
  %r17 = icmp sle i64 %r16, 0
  store i1 %r17, ptr %r5
  br label %sc_end_6
sc_end_6:
  %r18 = load i1, ptr %r5
  store i64 0, ptr %r19
  br i1 %r18, label %if_t_7, label %if_e_8
if_t_7:
  ret void
if_e_8:
  br label %if_x_9
if_x_9:
  %r20 = load i64, ptr %r19
  %r21 = load ptr, ptr %r1
  %r22 = getelementptr inbounds i8, ptr %r21, i64 12
  %r23 = load i32, ptr %r22
  %r24 = sext i32 %r23 to i64
  store i64 %r24, ptr %r25
  %r26 = load ptr, ptr %r2
  %r27 = getelementptr inbounds i8, ptr %r26, i64 12
  %r28 = load i32, ptr %r27
  %r29 = sext i32 %r28 to i64
  store i64 %r29, ptr %r30
  %r31 = load ptr, ptr %r3
  %r32 = getelementptr inbounds i8, ptr %r31, i64 12
  %r33 = load i32, ptr %r32
  %r34 = sext i32 %r33 to i64
  store i64 %r34, ptr %r35
  %r38 = load i64, ptr %r4
  %r39 = load i64, ptr %r25
  %r40 = icmp sgt i64 %r38, %r39
  store i1 %r40, ptr %r37
  br i1 %r40, label %sc_end_11, label %sc_rhs_10
sc_rhs_10:
  %r41 = load i64, ptr %r4
  %r42 = load i64, ptr %r30
  %r43 = icmp sgt i64 %r41, %r42
  store i1 %r43, ptr %r37
  br label %sc_end_11
sc_end_11:
  %r44 = load i1, ptr %r37
  store i1 %r44, ptr %r36
  br i1 %r44, label %sc_end_13, label %sc_rhs_12
sc_rhs_12:
  %r45 = load i64, ptr %r4
  %r46 = load i64, ptr %r35
  %r47 = icmp sgt i64 %r45, %r46
  store i1 %r47, ptr %r36
  br label %sc_end_13
sc_end_13:
  %r48 = load i1, ptr %r36
  store i64 0, ptr %r49
  br i1 %r48, label %if_t_14, label %if_e_15
if_t_14:
  ret void
if_e_15:
  br label %if_x_16
if_x_16:
  %r50 = load i64, ptr %r49
  %r51 = load ptr, ptr %r1
  %r52 = getelementptr inbounds i8, ptr %r51, i64 16
  store ptr %r52, ptr %r53
  %r54 = load ptr, ptr %r2
  %r55 = getelementptr inbounds i8, ptr %r54, i64 16
  store ptr %r55, ptr %r56
  %r57 = load ptr, ptr %r3
  %r58 = getelementptr inbounds i8, ptr %r57, i64 16
  store ptr %r58, ptr %r59
  store i64 0, ptr %r60
  br label %w_c_17
w_c_17:
  %r61 = load i64, ptr %r60
  %r62 = load i64, ptr %r4
  %r63 = icmp slt i64 %r61, %r62
  br i1 %r63, label %w_b_18, label %w_e_19
w_b_18:
  %r64 = load ptr, ptr %r59
  %r65 = load i64, ptr %r60
  %r66 = mul i64 %r65, 8
  %r67 = getelementptr inbounds i8, ptr %r64, i64 %r66
  %r68 = load ptr, ptr %r53
  %r69 = load i64, ptr %r60
  %r70 = mul i64 %r69, 8
  %r71 = getelementptr inbounds i8, ptr %r68, i64 %r70
  %r72 = load i64, ptr %r71
  %r73 = load ptr, ptr %r56
  %r74 = load i64, ptr %r60
  %r75 = mul i64 %r74, 8
  %r76 = getelementptr inbounds i8, ptr %r73, i64 %r75
  %r77 = load i64, ptr %r76
  %r78 = add i64 %r72, %r77
  store i64 %r78, ptr %r67
  %r79 = load i64, ptr %r60
  %r80 = add i64 %r79, 1
  store i64 %r80, ptr %r60
  br label %w_c_17
w_e_19:
  ret void
}

define i64 @bs_simd_dot_i8(ptr %arg_a_bytes, ptr %arg_b_bytes, i64 %arg_a_off, i64 %arg_b_off, i64 %arg_n) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r4 = alloca i64
  %r5 = alloca i64
  %r6 = alloca i1
  %r7 = alloca i1
  %r8 = alloca i1
  %r9 = alloca i1
  %r24 = alloca i64
  %r30 = alloca i64
  %r35 = alloca i64
  %r36 = alloca i1
  %r37 = alloca i1
  %r38 = alloca i1
  %r58 = alloca i64
  %r64 = alloca ptr
  %r69 = alloca ptr
  %r70 = alloca i64
  %r71 = alloca i64
  %r80 = alloca i64
  %r86 = alloca i64
  %r89 = alloca i64
  %r94 = alloca i64
  %r97 = alloca i64
  %r102 = alloca i64
  store ptr %arg_a_bytes, ptr %r1
  store ptr %arg_b_bytes, ptr %r2
  store i64 %arg_a_off, ptr %r3
  store i64 %arg_b_off, ptr %r4
  store i64 %arg_n, ptr %r5
  %r10 = load ptr, ptr %r1
  %r11 = icmp eq ptr %r10, null
  store i1 %r11, ptr %r9
  br i1 %r11, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r12 = load ptr, ptr %r2
  %r13 = icmp eq ptr %r12, null
  store i1 %r13, ptr %r9
  br label %sc_end_2
sc_end_2:
  %r14 = load i1, ptr %r9
  store i1 %r14, ptr %r8
  br i1 %r14, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r15 = load i64, ptr %r5
  %r16 = icmp sle i64 %r15, 0
  store i1 %r16, ptr %r8
  br label %sc_end_4
sc_end_4:
  %r17 = load i1, ptr %r8
  store i1 %r17, ptr %r7
  br i1 %r17, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r18 = load i64, ptr %r3
  %r19 = icmp slt i64 %r18, 0
  store i1 %r19, ptr %r7
  br label %sc_end_6
sc_end_6:
  %r20 = load i1, ptr %r7
  store i1 %r20, ptr %r6
  br i1 %r20, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r21 = load i64, ptr %r4
  %r22 = icmp slt i64 %r21, 0
  store i1 %r22, ptr %r6
  br label %sc_end_8
sc_end_8:
  %r23 = load i1, ptr %r6
  store i64 0, ptr %r24
  br i1 %r23, label %if_t_9, label %if_e_10
if_t_9:
  ret i64 0
if_e_10:
  br label %if_x_11
if_x_11:
  %r25 = load i64, ptr %r24
  %r26 = load ptr, ptr %r1
  %r27 = getelementptr inbounds i8, ptr %r26, i64 12
  %r28 = load i32, ptr %r27
  %r29 = sext i32 %r28 to i64
  store i64 %r29, ptr %r30
  %r31 = load ptr, ptr %r2
  %r32 = getelementptr inbounds i8, ptr %r31, i64 12
  %r33 = load i32, ptr %r32
  %r34 = sext i32 %r33 to i64
  store i64 %r34, ptr %r35
  %r39 = load i64, ptr %r3
  %r40 = load i64, ptr %r30
  %r41 = icmp sgt i64 %r39, %r40
  store i1 %r41, ptr %r38
  br i1 %r41, label %sc_end_13, label %sc_rhs_12
sc_rhs_12:
  %r42 = load i64, ptr %r5
  %r43 = load i64, ptr %r30
  %r44 = load i64, ptr %r3
  %r45 = sub i64 %r43, %r44
  %r46 = icmp sgt i64 %r42, %r45
  store i1 %r46, ptr %r38
  br label %sc_end_13
sc_end_13:
  %r47 = load i1, ptr %r38
  store i1 %r47, ptr %r37
  br i1 %r47, label %sc_end_15, label %sc_rhs_14
sc_rhs_14:
  %r48 = load i64, ptr %r4
  %r49 = load i64, ptr %r35
  %r50 = icmp sgt i64 %r48, %r49
  store i1 %r50, ptr %r37
  br label %sc_end_15
sc_end_15:
  %r51 = load i1, ptr %r37
  store i1 %r51, ptr %r36
  br i1 %r51, label %sc_end_17, label %sc_rhs_16
sc_rhs_16:
  %r52 = load i64, ptr %r5
  %r53 = load i64, ptr %r35
  %r54 = load i64, ptr %r4
  %r55 = sub i64 %r53, %r54
  %r56 = icmp sgt i64 %r52, %r55
  store i1 %r56, ptr %r36
  br label %sc_end_17
sc_end_17:
  %r57 = load i1, ptr %r36
  store i64 0, ptr %r58
  br i1 %r57, label %if_t_18, label %if_e_19
if_t_18:
  ret i64 0
if_e_19:
  br label %if_x_20
if_x_20:
  %r59 = load i64, ptr %r58
  %r60 = load ptr, ptr %r1
  %r61 = load i64, ptr %r3
  %r62 = add i64 16, %r61
  %r63 = getelementptr inbounds i8, ptr %r60, i64 %r62
  store ptr %r63, ptr %r64
  %r65 = load ptr, ptr %r2
  %r66 = load i64, ptr %r4
  %r67 = add i64 16, %r66
  %r68 = getelementptr inbounds i8, ptr %r65, i64 %r67
  store ptr %r68, ptr %r69
  store i64 0, ptr %r70
  store i64 0, ptr %r71
  br label %w_c_21
w_c_21:
  %r72 = load i64, ptr %r71
  %r73 = load i64, ptr %r5
  %r74 = icmp slt i64 %r72, %r73
  br i1 %r74, label %w_b_22, label %w_e_23
w_b_22:
  %r75 = load ptr, ptr %r64
  %r76 = load i64, ptr %r71
  %r77 = getelementptr inbounds i8, ptr %r75, i64 %r76
  %r78 = load i8, ptr %r77
  %r79 = zext i8 %r78 to i64
  store i64 %r79, ptr %r80
  %r81 = load ptr, ptr %r69
  %r82 = load i64, ptr %r71
  %r83 = getelementptr inbounds i8, ptr %r81, i64 %r82
  %r84 = load i8, ptr %r83
  %r85 = zext i8 %r84 to i64
  store i64 %r85, ptr %r86
  %r87 = load i64, ptr %r80
  %r88 = icmp sge i64 %r87, 128
  store i64 0, ptr %r89
  br i1 %r88, label %if_t_24, label %if_e_25
if_t_24:
  %r90 = load i64, ptr %r80
  %r91 = sub i64 %r90, 256
  store i64 %r91, ptr %r89
  br label %if_x_26
if_e_25:
  %r92 = load i64, ptr %r80
  store i64 %r92, ptr %r89
  br label %if_x_26
if_x_26:
  %r93 = load i64, ptr %r89
  store i64 %r93, ptr %r94
  %r95 = load i64, ptr %r86
  %r96 = icmp sge i64 %r95, 128
  store i64 0, ptr %r97
  br i1 %r96, label %if_t_27, label %if_e_28
if_t_27:
  %r98 = load i64, ptr %r86
  %r99 = sub i64 %r98, 256
  store i64 %r99, ptr %r97
  br label %if_x_29
if_e_28:
  %r100 = load i64, ptr %r86
  store i64 %r100, ptr %r97
  br label %if_x_29
if_x_29:
  %r101 = load i64, ptr %r97
  store i64 %r101, ptr %r102
  %r103 = load i64, ptr %r70
  %r104 = load i64, ptr %r94
  %r105 = load i64, ptr %r102
  %r106 = mul i64 %r104, %r105
  %r107 = add i64 %r103, %r106
  store i64 %r107, ptr %r70
  %r108 = load i64, ptr %r71
  %r109 = add i64 %r108, 1
  store i64 %r109, ptr %r71
  br label %w_c_21
w_e_23:
  %r110 = load i64, ptr %r70
  ret i64 %r110
}

define double @bs_simd_dot_f64(ptr %arg_a_fb, ptr %arg_b_fb, i64 %arg_a_off, i64 %arg_b_off, i64 %arg_n) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r4 = alloca i64
  %r5 = alloca i64
  %r6 = alloca i1
  %r7 = alloca i1
  %r8 = alloca i1
  %r9 = alloca i1
  %r24 = alloca i64
  %r31 = alloca i64
  %r36 = alloca i64
  %r37 = alloca i1
  %r38 = alloca i1
  %r39 = alloca i1
  %r59 = alloca i64
  %r67 = alloca ptr
  %r73 = alloca ptr
  %r74 = alloca double
  %r75 = alloca i64
  store ptr %arg_a_fb, ptr %r1
  store ptr %arg_b_fb, ptr %r2
  store i64 %arg_a_off, ptr %r3
  store i64 %arg_b_off, ptr %r4
  store i64 %arg_n, ptr %r5
  %r10 = load ptr, ptr %r1
  %r11 = icmp eq ptr %r10, null
  store i1 %r11, ptr %r9
  br i1 %r11, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r12 = load ptr, ptr %r2
  %r13 = icmp eq ptr %r12, null
  store i1 %r13, ptr %r9
  br label %sc_end_2
sc_end_2:
  %r14 = load i1, ptr %r9
  store i1 %r14, ptr %r8
  br i1 %r14, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r15 = load i64, ptr %r5
  %r16 = icmp sle i64 %r15, 0
  store i1 %r16, ptr %r8
  br label %sc_end_4
sc_end_4:
  %r17 = load i1, ptr %r8
  store i1 %r17, ptr %r7
  br i1 %r17, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r18 = load i64, ptr %r3
  %r19 = icmp slt i64 %r18, 0
  store i1 %r19, ptr %r7
  br label %sc_end_6
sc_end_6:
  %r20 = load i1, ptr %r7
  store i1 %r20, ptr %r6
  br i1 %r20, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r21 = load i64, ptr %r4
  %r22 = icmp slt i64 %r21, 0
  store i1 %r22, ptr %r6
  br label %sc_end_8
sc_end_8:
  %r23 = load i1, ptr %r6
  store i64 0, ptr %r24
  br i1 %r23, label %if_t_9, label %if_e_10
if_t_9:
  ret double 0.0
if_e_10:
  br label %if_x_11
if_x_11:
  %r25 = load i64, ptr %r24
  %r26 = sitofp i64 %r25 to double
  %r27 = load ptr, ptr %r1
  %r28 = getelementptr inbounds i8, ptr %r27, i64 12
  %r29 = load i32, ptr %r28
  %r30 = sext i32 %r29 to i64
  store i64 %r30, ptr %r31
  %r32 = load ptr, ptr %r2
  %r33 = getelementptr inbounds i8, ptr %r32, i64 12
  %r34 = load i32, ptr %r33
  %r35 = sext i32 %r34 to i64
  store i64 %r35, ptr %r36
  %r40 = load i64, ptr %r3
  %r41 = load i64, ptr %r31
  %r42 = icmp sgt i64 %r40, %r41
  store i1 %r42, ptr %r39
  br i1 %r42, label %sc_end_13, label %sc_rhs_12
sc_rhs_12:
  %r43 = load i64, ptr %r5
  %r44 = load i64, ptr %r31
  %r45 = load i64, ptr %r3
  %r46 = sub i64 %r44, %r45
  %r47 = icmp sgt i64 %r43, %r46
  store i1 %r47, ptr %r39
  br label %sc_end_13
sc_end_13:
  %r48 = load i1, ptr %r39
  store i1 %r48, ptr %r38
  br i1 %r48, label %sc_end_15, label %sc_rhs_14
sc_rhs_14:
  %r49 = load i64, ptr %r4
  %r50 = load i64, ptr %r36
  %r51 = icmp sgt i64 %r49, %r50
  store i1 %r51, ptr %r38
  br label %sc_end_15
sc_end_15:
  %r52 = load i1, ptr %r38
  store i1 %r52, ptr %r37
  br i1 %r52, label %sc_end_17, label %sc_rhs_16
sc_rhs_16:
  %r53 = load i64, ptr %r5
  %r54 = load i64, ptr %r36
  %r55 = load i64, ptr %r4
  %r56 = sub i64 %r54, %r55
  %r57 = icmp sgt i64 %r53, %r56
  store i1 %r57, ptr %r37
  br label %sc_end_17
sc_end_17:
  %r58 = load i1, ptr %r37
  store i64 0, ptr %r59
  br i1 %r58, label %if_t_18, label %if_e_19
if_t_18:
  ret double 0.0
if_e_19:
  br label %if_x_20
if_x_20:
  %r60 = load i64, ptr %r59
  %r61 = sitofp i64 %r60 to double
  %r62 = load ptr, ptr %r1
  %r63 = load i64, ptr %r3
  %r64 = mul i64 %r63, 8
  %r65 = add i64 16, %r64
  %r66 = getelementptr inbounds i8, ptr %r62, i64 %r65
  store ptr %r66, ptr %r67
  %r68 = load ptr, ptr %r2
  %r69 = load i64, ptr %r4
  %r70 = mul i64 %r69, 8
  %r71 = add i64 16, %r70
  %r72 = getelementptr inbounds i8, ptr %r68, i64 %r71
  store ptr %r72, ptr %r73
  store double 0.0, ptr %r74
  store i64 0, ptr %r75
  br label %w_c_21
w_c_21:
  %r76 = load i64, ptr %r75
  %r77 = load i64, ptr %r5
  %r78 = icmp slt i64 %r76, %r77
  br i1 %r78, label %w_b_22, label %w_e_23
w_b_22:
  %r79 = load double, ptr %r74
  %r80 = load ptr, ptr %r67
  %r81 = load i64, ptr %r75
  %r82 = mul i64 %r81, 8
  %r83 = getelementptr inbounds i8, ptr %r80, i64 %r82
  %r84 = load double, ptr %r83
  %r85 = load ptr, ptr %r73
  %r86 = load i64, ptr %r75
  %r87 = mul i64 %r86, 8
  %r88 = getelementptr inbounds i8, ptr %r85, i64 %r87
  %r89 = load double, ptr %r88
  %r90 = fmul double %r84, %r89
  %r91 = fadd double %r79, %r90
  store double %r91, ptr %r74
  %r92 = load i64, ptr %r75
  %r93 = add i64 %r92, 1
  store i64 %r93, ptr %r75
  br label %w_c_21
w_e_23:
  %r94 = load double, ptr %r74
  ret double %r94
}

define double @bs_simd_l2_f64(ptr %arg_a_fb, ptr %arg_b_fb, i64 %arg_a_off, i64 %arg_b_off, i64 %arg_n) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r4 = alloca i64
  %r5 = alloca i64
  %r6 = alloca i1
  %r7 = alloca i1
  %r8 = alloca i1
  %r9 = alloca i1
  %r24 = alloca i64
  %r31 = alloca i64
  %r36 = alloca i64
  %r37 = alloca i1
  %r38 = alloca i1
  %r39 = alloca i1
  %r59 = alloca i64
  %r67 = alloca ptr
  %r73 = alloca ptr
  %r74 = alloca double
  %r75 = alloca i64
  %r90 = alloca double
  store ptr %arg_a_fb, ptr %r1
  store ptr %arg_b_fb, ptr %r2
  store i64 %arg_a_off, ptr %r3
  store i64 %arg_b_off, ptr %r4
  store i64 %arg_n, ptr %r5
  %r10 = load ptr, ptr %r1
  %r11 = icmp eq ptr %r10, null
  store i1 %r11, ptr %r9
  br i1 %r11, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r12 = load ptr, ptr %r2
  %r13 = icmp eq ptr %r12, null
  store i1 %r13, ptr %r9
  br label %sc_end_2
sc_end_2:
  %r14 = load i1, ptr %r9
  store i1 %r14, ptr %r8
  br i1 %r14, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r15 = load i64, ptr %r5
  %r16 = icmp sle i64 %r15, 0
  store i1 %r16, ptr %r8
  br label %sc_end_4
sc_end_4:
  %r17 = load i1, ptr %r8
  store i1 %r17, ptr %r7
  br i1 %r17, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r18 = load i64, ptr %r3
  %r19 = icmp slt i64 %r18, 0
  store i1 %r19, ptr %r7
  br label %sc_end_6
sc_end_6:
  %r20 = load i1, ptr %r7
  store i1 %r20, ptr %r6
  br i1 %r20, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r21 = load i64, ptr %r4
  %r22 = icmp slt i64 %r21, 0
  store i1 %r22, ptr %r6
  br label %sc_end_8
sc_end_8:
  %r23 = load i1, ptr %r6
  store i64 0, ptr %r24
  br i1 %r23, label %if_t_9, label %if_e_10
if_t_9:
  ret double 0.0
if_e_10:
  br label %if_x_11
if_x_11:
  %r25 = load i64, ptr %r24
  %r26 = sitofp i64 %r25 to double
  %r27 = load ptr, ptr %r1
  %r28 = getelementptr inbounds i8, ptr %r27, i64 12
  %r29 = load i32, ptr %r28
  %r30 = sext i32 %r29 to i64
  store i64 %r30, ptr %r31
  %r32 = load ptr, ptr %r2
  %r33 = getelementptr inbounds i8, ptr %r32, i64 12
  %r34 = load i32, ptr %r33
  %r35 = sext i32 %r34 to i64
  store i64 %r35, ptr %r36
  %r40 = load i64, ptr %r3
  %r41 = load i64, ptr %r31
  %r42 = icmp sgt i64 %r40, %r41
  store i1 %r42, ptr %r39
  br i1 %r42, label %sc_end_13, label %sc_rhs_12
sc_rhs_12:
  %r43 = load i64, ptr %r5
  %r44 = load i64, ptr %r31
  %r45 = load i64, ptr %r3
  %r46 = sub i64 %r44, %r45
  %r47 = icmp sgt i64 %r43, %r46
  store i1 %r47, ptr %r39
  br label %sc_end_13
sc_end_13:
  %r48 = load i1, ptr %r39
  store i1 %r48, ptr %r38
  br i1 %r48, label %sc_end_15, label %sc_rhs_14
sc_rhs_14:
  %r49 = load i64, ptr %r4
  %r50 = load i64, ptr %r36
  %r51 = icmp sgt i64 %r49, %r50
  store i1 %r51, ptr %r38
  br label %sc_end_15
sc_end_15:
  %r52 = load i1, ptr %r38
  store i1 %r52, ptr %r37
  br i1 %r52, label %sc_end_17, label %sc_rhs_16
sc_rhs_16:
  %r53 = load i64, ptr %r5
  %r54 = load i64, ptr %r36
  %r55 = load i64, ptr %r4
  %r56 = sub i64 %r54, %r55
  %r57 = icmp sgt i64 %r53, %r56
  store i1 %r57, ptr %r37
  br label %sc_end_17
sc_end_17:
  %r58 = load i1, ptr %r37
  store i64 0, ptr %r59
  br i1 %r58, label %if_t_18, label %if_e_19
if_t_18:
  ret double 0.0
if_e_19:
  br label %if_x_20
if_x_20:
  %r60 = load i64, ptr %r59
  %r61 = sitofp i64 %r60 to double
  %r62 = load ptr, ptr %r1
  %r63 = load i64, ptr %r3
  %r64 = mul i64 %r63, 8
  %r65 = add i64 16, %r64
  %r66 = getelementptr inbounds i8, ptr %r62, i64 %r65
  store ptr %r66, ptr %r67
  %r68 = load ptr, ptr %r2
  %r69 = load i64, ptr %r4
  %r70 = mul i64 %r69, 8
  %r71 = add i64 16, %r70
  %r72 = getelementptr inbounds i8, ptr %r68, i64 %r71
  store ptr %r72, ptr %r73
  store double 0.0, ptr %r74
  store i64 0, ptr %r75
  br label %w_c_21
w_c_21:
  %r76 = load i64, ptr %r75
  %r77 = load i64, ptr %r5
  %r78 = icmp slt i64 %r76, %r77
  br i1 %r78, label %w_b_22, label %w_e_23
w_b_22:
  %r79 = load ptr, ptr %r67
  %r80 = load i64, ptr %r75
  %r81 = mul i64 %r80, 8
  %r82 = getelementptr inbounds i8, ptr %r79, i64 %r81
  %r83 = load double, ptr %r82
  %r84 = load ptr, ptr %r73
  %r85 = load i64, ptr %r75
  %r86 = mul i64 %r85, 8
  %r87 = getelementptr inbounds i8, ptr %r84, i64 %r86
  %r88 = load double, ptr %r87
  %r89 = fsub double %r83, %r88
  store double %r89, ptr %r90
  %r91 = load double, ptr %r74
  %r92 = load double, ptr %r90
  %r93 = load double, ptr %r90
  %r94 = fmul double %r92, %r93
  %r95 = fadd double %r91, %r94
  store double %r95, ptr %r74
  %r96 = load i64, ptr %r75
  %r97 = add i64 %r96, 1
  store i64 %r97, ptr %r75
  br label %w_c_21
w_e_23:
  %r98 = load double, ptr %r74
  ret double %r98
}

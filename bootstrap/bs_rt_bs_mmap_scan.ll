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
declare ptr @bs_cli_read_stdin()
declare i64 @bs_clock_now_unix()
declare i64 @bs_clock_now_ms()
declare ptr @bs_fs_read(ptr)
declare ptr @bs_fs_mmap(ptr)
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
declare i32 @memcmp(ptr, ptr, i64)
declare ptr @memchr(ptr, i32, i64)



define i64 @bs_mmap_find_range(ptr %arg_mm_ptr, ptr %arg_sub_ptr, i64 %arg_start_in, i64 %arg_end_in) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r4 = alloca i64
  %r7 = alloca i64
  %r13 = alloca ptr
  %r17 = alloca i64
  %r20 = alloca i64
  %r25 = alloca i64
  %r31 = alloca i64
  %r34 = alloca i64
  %r37 = alloca i64
  %r41 = alloca i64
  %r45 = alloca i64
  %r48 = alloca i64
  %r52 = alloca i64
  %r62 = alloca i64
  %r67 = alloca ptr
  %r71 = alloca i64
  %r74 = alloca i64
  %r77 = alloca i64
  %r87 = alloca ptr
  %r90 = alloca i64
  %r104 = alloca i64
  %r106 = alloca i64
  %r111 = alloca i64
  %r124 = alloca ptr
  %r127 = alloca i64
  %r134 = alloca i64
  %r143 = alloca i64
  %r144 = alloca i1
  %r157 = alloca i64
  store ptr %arg_mm_ptr, ptr %r1
  store ptr %arg_sub_ptr, ptr %r2
  store i64 %arg_start_in, ptr %r3
  store i64 %arg_end_in, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = icmp eq ptr %r5, null
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  %r8 = sub i64 0, 1
  ret i64 %r8
if_e_2:
  br label %if_x_3
if_x_3:
  %r9 = load i64, ptr %r7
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
  %r21 = sub i64 0, 1
  ret i64 %r21
if_e_5:
  br label %if_x_6
if_x_6:
  %r22 = load i64, ptr %r20
  %r23 = load ptr, ptr %r2
  %r24 = icmp eq ptr %r23, null
  store i64 0, ptr %r25
  br i1 %r24, label %if_t_7, label %if_e_8
if_t_7:
  store i64 0, ptr %r25
  br label %if_x_9
if_e_8:
  %r26 = load ptr, ptr %r2
  %r27 = getelementptr inbounds i8, ptr %r26, i64 12
  %r28 = load i32, ptr %r27
  %r29 = sext i32 %r28 to i64
  store i64 %r29, ptr %r25
  br label %if_x_9
if_x_9:
  %r30 = load i64, ptr %r25
  store i64 %r30, ptr %r31
  %r32 = load i64, ptr %r3
  %r33 = icmp slt i64 %r32, 0
  store i64 0, ptr %r34
  br i1 %r33, label %if_t_10, label %if_e_11
if_t_10:
  store i64 0, ptr %r34
  br label %if_x_12
if_e_11:
  %r35 = load i64, ptr %r3
  store i64 %r35, ptr %r34
  br label %if_x_12
if_x_12:
  %r36 = load i64, ptr %r34
  store i64 %r36, ptr %r37
  %r38 = load i64, ptr %r4
  %r39 = load i64, ptr %r17
  %r40 = icmp sgt i64 %r38, %r39
  store i64 0, ptr %r41
  br i1 %r40, label %if_t_13, label %if_e_14
if_t_13:
  %r42 = load i64, ptr %r17
  store i64 %r42, ptr %r41
  br label %if_x_15
if_e_14:
  %r43 = load i64, ptr %r4
  store i64 %r43, ptr %r41
  br label %if_x_15
if_x_15:
  %r44 = load i64, ptr %r41
  store i64 %r44, ptr %r45
  %r46 = load i64, ptr %r31
  %r47 = icmp eq i64 %r46, 0
  store i64 0, ptr %r48
  br i1 %r47, label %if_t_16, label %if_e_17
if_t_16:
  %r49 = load i64, ptr %r37
  %r50 = load i64, ptr %r45
  %r51 = icmp sle i64 %r49, %r50
  store i64 0, ptr %r52
  br i1 %r51, label %if_t_19, label %if_e_20
if_t_19:
  %r53 = load i64, ptr %r37
  store i64 %r53, ptr %r52
  br label %if_x_21
if_e_20:
  %r54 = sub i64 0, 1
  store i64 %r54, ptr %r52
  br label %if_x_21
if_x_21:
  %r55 = load i64, ptr %r52
  ret i64 %r55
if_e_17:
  br label %if_x_18
if_x_18:
  %r56 = load i64, ptr %r48
  %r57 = load i64, ptr %r37
  %r58 = load i64, ptr %r31
  %r59 = add i64 %r57, %r58
  %r60 = load i64, ptr %r45
  %r61 = icmp sgt i64 %r59, %r60
  store i64 0, ptr %r62
  br i1 %r61, label %if_t_22, label %if_e_23
if_t_22:
  %r63 = sub i64 0, 1
  ret i64 %r63
if_e_23:
  br label %if_x_24
if_x_24:
  %r64 = load i64, ptr %r62
  %r65 = load ptr, ptr %r2
  %r66 = getelementptr inbounds i8, ptr %r65, i64 16
  store ptr %r66, ptr %r67
  %r68 = load ptr, ptr %r67
  %r69 = load i8, ptr %r68
  %r70 = zext i8 %r69 to i64
  store i64 %r70, ptr %r71
  %r72 = load ptr, ptr %r13
  %r73 = ptrtoint ptr %r72 to i64
  store i64 %r73, ptr %r74
  %r75 = load i64, ptr %r31
  %r76 = icmp eq i64 %r75, 1
  store i64 0, ptr %r77
  br i1 %r76, label %if_t_25, label %if_e_26
if_t_25:
  %r78 = load ptr, ptr %r13
  %r79 = load i64, ptr %r37
  %r80 = getelementptr inbounds i8, ptr %r78, i64 %r79
  %r81 = load i64, ptr %r71
  %r82 = trunc i64 %r81 to i32
  %r83 = load i64, ptr %r45
  %r84 = load i64, ptr %r37
  %r85 = sub i64 %r83, %r84
  %r86 = call ptr @memchr(ptr %r80, i32 %r82, i64 %r85)
  store ptr %r86, ptr %r87
  %r88 = load ptr, ptr %r87
  %r89 = icmp eq ptr %r88, null
  store i64 0, ptr %r90
  br i1 %r89, label %if_t_28, label %if_e_29
if_t_28:
  %r91 = sub i64 0, 1
  store i64 %r91, ptr %r90
  br label %if_x_30
if_e_29:
  %r92 = load ptr, ptr %r87
  %r93 = ptrtoint ptr %r92 to i64
  %r94 = load i64, ptr %r74
  %r95 = sub i64 %r93, %r94
  store i64 %r95, ptr %r90
  br label %if_x_30
if_x_30:
  %r96 = load i64, ptr %r90
  ret i64 %r96
if_e_26:
  br label %if_x_27
if_x_27:
  %r97 = load i64, ptr %r77
  %r98 = load ptr, ptr %r67
  %r99 = load i64, ptr %r31
  %r100 = sub i64 %r99, 1
  %r101 = getelementptr inbounds i8, ptr %r98, i64 %r100
  %r102 = load i8, ptr %r101
  %r103 = zext i8 %r102 to i64
  store i64 %r103, ptr %r104
  %r105 = load i64, ptr %r37
  store i64 %r105, ptr %r106
  %r107 = load i64, ptr %r45
  %r108 = load i64, ptr %r31
  %r109 = sub i64 %r107, %r108
  %r110 = add i64 %r109, 1
  store i64 %r110, ptr %r111
  br label %w_c_31
w_c_31:
  %r112 = load i64, ptr %r106
  %r113 = load i64, ptr %r111
  %r114 = icmp slt i64 %r112, %r113
  br i1 %r114, label %w_b_32, label %w_e_33
w_b_32:
  %r115 = load ptr, ptr %r13
  %r116 = load i64, ptr %r106
  %r117 = getelementptr inbounds i8, ptr %r115, i64 %r116
  %r118 = load i64, ptr %r71
  %r119 = trunc i64 %r118 to i32
  %r120 = load i64, ptr %r111
  %r121 = load i64, ptr %r106
  %r122 = sub i64 %r120, %r121
  %r123 = call ptr @memchr(ptr %r117, i32 %r119, i64 %r122)
  store ptr %r123, ptr %r124
  %r125 = load ptr, ptr %r124
  %r126 = icmp eq ptr %r125, null
  store i64 0, ptr %r127
  br i1 %r126, label %if_t_34, label %if_e_35
if_t_34:
  %r128 = sub i64 0, 1
  ret i64 %r128
if_e_35:
  br label %if_x_36
if_x_36:
  %r129 = load i64, ptr %r127
  %r130 = load ptr, ptr %r124
  %r131 = ptrtoint ptr %r130 to i64
  %r132 = load i64, ptr %r74
  %r133 = sub i64 %r131, %r132
  store i64 %r133, ptr %r134
  %r135 = load ptr, ptr %r124
  %r136 = load i64, ptr %r31
  %r137 = sub i64 %r136, 1
  %r138 = getelementptr inbounds i8, ptr %r135, i64 %r137
  %r139 = load i8, ptr %r138
  %r140 = zext i8 %r139 to i64
  %r141 = load i64, ptr %r104
  %r142 = icmp eq i64 %r140, %r141
  store i64 0, ptr %r143
  br i1 %r142, label %if_t_37, label %if_e_38
if_t_37:
  %r145 = load i64, ptr %r31
  %r146 = icmp eq i64 %r145, 2
  store i1 %r146, ptr %r144
  br i1 %r146, label %sc_end_41, label %sc_rhs_40
sc_rhs_40:
  %r147 = load ptr, ptr %r124
  %r148 = getelementptr inbounds i8, ptr %r147, i64 1
  %r149 = load ptr, ptr %r67
  %r150 = getelementptr inbounds i8, ptr %r149, i64 1
  %r151 = load i64, ptr %r31
  %r152 = sub i64 %r151, 2
  %r153 = call i32 @memcmp(ptr %r148, ptr %r150, i64 %r152)
  %r154 = trunc i64 0 to i32
  %r155 = icmp eq i32 %r153, %r154
  store i1 %r155, ptr %r144
  br label %sc_end_41
sc_end_41:
  %r156 = load i1, ptr %r144
  store i64 0, ptr %r157
  br i1 %r156, label %if_t_42, label %if_e_43
if_t_42:
  %r158 = load i64, ptr %r134
  ret i64 %r158
if_e_43:
  br label %if_x_44
if_x_44:
  %r159 = load i64, ptr %r157
  store i64 %r159, ptr %r143
  br label %if_x_39
if_e_38:
  br label %if_x_39
if_x_39:
  %r160 = load i64, ptr %r143
  %r161 = load i64, ptr %r134
  %r162 = add i64 %r161, 1
  store i64 %r162, ptr %r106
  br label %w_c_31
w_e_33:
  %r163 = sub i64 0, 1
  ret i64 %r163
}

define i64 @bs_mmap_find_byte(ptr %arg_mm_ptr, i64 %arg_byte_val, i64 %arg_start_in, i64 %arg_end_in) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r4 = alloca i64
  %r7 = alloca i64
  %r13 = alloca ptr
  %r17 = alloca i64
  %r20 = alloca i64
  %r25 = alloca i64
  %r28 = alloca i64
  %r32 = alloca i64
  %r36 = alloca i64
  %r40 = alloca i64
  %r53 = alloca ptr
  %r56 = alloca i64
  store ptr %arg_mm_ptr, ptr %r1
  store i64 %arg_byte_val, ptr %r2
  store i64 %arg_start_in, ptr %r3
  store i64 %arg_end_in, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = icmp eq ptr %r5, null
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  %r8 = sub i64 0, 1
  ret i64 %r8
if_e_2:
  br label %if_x_3
if_x_3:
  %r9 = load i64, ptr %r7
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
  %r21 = sub i64 0, 1
  ret i64 %r21
if_e_5:
  br label %if_x_6
if_x_6:
  %r22 = load i64, ptr %r20
  %r23 = load i64, ptr %r3
  %r24 = icmp slt i64 %r23, 0
  store i64 0, ptr %r25
  br i1 %r24, label %if_t_7, label %if_e_8
if_t_7:
  store i64 0, ptr %r25
  br label %if_x_9
if_e_8:
  %r26 = load i64, ptr %r3
  store i64 %r26, ptr %r25
  br label %if_x_9
if_x_9:
  %r27 = load i64, ptr %r25
  store i64 %r27, ptr %r28
  %r29 = load i64, ptr %r4
  %r30 = load i64, ptr %r17
  %r31 = icmp sgt i64 %r29, %r30
  store i64 0, ptr %r32
  br i1 %r31, label %if_t_10, label %if_e_11
if_t_10:
  %r33 = load i64, ptr %r17
  store i64 %r33, ptr %r32
  br label %if_x_12
if_e_11:
  %r34 = load i64, ptr %r4
  store i64 %r34, ptr %r32
  br label %if_x_12
if_x_12:
  %r35 = load i64, ptr %r32
  store i64 %r35, ptr %r36
  %r37 = load i64, ptr %r36
  %r38 = load i64, ptr %r28
  %r39 = icmp sle i64 %r37, %r38
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_13, label %if_e_14
if_t_13:
  %r41 = sub i64 0, 1
  ret i64 %r41
if_e_14:
  br label %if_x_15
if_x_15:
  %r42 = load i64, ptr %r40
  %r43 = load ptr, ptr %r13
  %r44 = load i64, ptr %r28
  %r45 = getelementptr inbounds i8, ptr %r43, i64 %r44
  %r46 = load i64, ptr %r2
  %r47 = and i64 %r46, 255
  %r48 = trunc i64 %r47 to i32
  %r49 = load i64, ptr %r36
  %r50 = load i64, ptr %r28
  %r51 = sub i64 %r49, %r50
  %r52 = call ptr @memchr(ptr %r45, i32 %r48, i64 %r51)
  store ptr %r52, ptr %r53
  %r54 = load ptr, ptr %r53
  %r55 = icmp eq ptr %r54, null
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_16, label %if_e_17
if_t_16:
  %r57 = sub i64 0, 1
  store i64 %r57, ptr %r56
  br label %if_x_18
if_e_17:
  %r58 = load ptr, ptr %r53
  %r59 = ptrtoint ptr %r58 to i64
  %r60 = load ptr, ptr %r13
  %r61 = ptrtoint ptr %r60 to i64
  %r62 = sub i64 %r59, %r61
  store i64 %r62, ptr %r56
  br label %if_x_18
if_x_18:
  %r63 = load i64, ptr %r56
  ret i64 %r63
}

define i64 @bs_mmap_count_byte(ptr %arg_mm_ptr, i64 %arg_byte_val, i64 %arg_start_in, i64 %arg_end_in) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r4 = alloca i64
  %r7 = alloca i64
  %r12 = alloca ptr
  %r16 = alloca i64
  %r19 = alloca i64
  %r23 = alloca i64
  %r26 = alloca i64
  %r30 = alloca i64
  %r34 = alloca i64
  %r38 = alloca i64
  %r42 = alloca i64
  %r45 = alloca i64
  %r46 = alloca i64
  %r48 = alloca i64
  %r61 = alloca ptr
  %r64 = alloca i64
  store ptr %arg_mm_ptr, ptr %r1
  store i64 %arg_byte_val, ptr %r2
  store i64 %arg_start_in, ptr %r3
  store i64 %arg_end_in, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = icmp eq ptr %r5, null
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  ret i64 0
if_e_2:
  br label %if_x_3
if_x_3:
  %r8 = load i64, ptr %r7
  %r9 = load ptr, ptr %r1
  %r10 = getelementptr inbounds i8, ptr %r9, i64 16
  %r11 = load ptr, ptr %r10
  store ptr %r11, ptr %r12
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 24
  %r15 = load i64, ptr %r14
  store i64 %r15, ptr %r16
  %r17 = load ptr, ptr %r12
  %r18 = icmp eq ptr %r17, null
  store i64 0, ptr %r19
  br i1 %r18, label %if_t_4, label %if_e_5
if_t_4:
  ret i64 0
if_e_5:
  br label %if_x_6
if_x_6:
  %r20 = load i64, ptr %r19
  %r21 = load i64, ptr %r3
  %r22 = icmp slt i64 %r21, 0
  store i64 0, ptr %r23
  br i1 %r22, label %if_t_7, label %if_e_8
if_t_7:
  store i64 0, ptr %r23
  br label %if_x_9
if_e_8:
  %r24 = load i64, ptr %r3
  store i64 %r24, ptr %r23
  br label %if_x_9
if_x_9:
  %r25 = load i64, ptr %r23
  store i64 %r25, ptr %r26
  %r27 = load i64, ptr %r4
  %r28 = load i64, ptr %r16
  %r29 = icmp sgt i64 %r27, %r28
  store i64 0, ptr %r30
  br i1 %r29, label %if_t_10, label %if_e_11
if_t_10:
  %r31 = load i64, ptr %r16
  store i64 %r31, ptr %r30
  br label %if_x_12
if_e_11:
  %r32 = load i64, ptr %r4
  store i64 %r32, ptr %r30
  br label %if_x_12
if_x_12:
  %r33 = load i64, ptr %r30
  store i64 %r33, ptr %r34
  %r35 = load i64, ptr %r34
  %r36 = load i64, ptr %r26
  %r37 = icmp sle i64 %r35, %r36
  store i64 0, ptr %r38
  br i1 %r37, label %if_t_13, label %if_e_14
if_t_13:
  ret i64 0
if_e_14:
  br label %if_x_15
if_x_15:
  %r39 = load i64, ptr %r38
  %r40 = load i64, ptr %r2
  %r41 = and i64 %r40, 255
  store i64 %r41, ptr %r42
  %r43 = load ptr, ptr %r12
  %r44 = ptrtoint ptr %r43 to i64
  store i64 %r44, ptr %r45
  store i64 0, ptr %r46
  %r47 = load i64, ptr %r26
  store i64 %r47, ptr %r48
  br label %w_c_16
w_c_16:
  %r49 = load i64, ptr %r48
  %r50 = load i64, ptr %r34
  %r51 = icmp slt i64 %r49, %r50
  br i1 %r51, label %w_b_17, label %w_e_18
w_b_17:
  %r52 = load ptr, ptr %r12
  %r53 = load i64, ptr %r48
  %r54 = getelementptr inbounds i8, ptr %r52, i64 %r53
  %r55 = load i64, ptr %r42
  %r56 = trunc i64 %r55 to i32
  %r57 = load i64, ptr %r34
  %r58 = load i64, ptr %r48
  %r59 = sub i64 %r57, %r58
  %r60 = call ptr @memchr(ptr %r54, i32 %r56, i64 %r59)
  store ptr %r60, ptr %r61
  %r62 = load ptr, ptr %r61
  %r63 = icmp eq ptr %r62, null
  store i64 0, ptr %r64
  br i1 %r63, label %if_t_19, label %if_e_20
if_t_19:
  br label %w_e_18
if_e_20:
  br label %if_x_21
if_x_21:
  %r65 = load i64, ptr %r64
  %r66 = load i64, ptr %r46
  %r67 = add i64 %r66, 1
  store i64 %r67, ptr %r46
  %r68 = load ptr, ptr %r61
  %r69 = ptrtoint ptr %r68 to i64
  %r70 = load i64, ptr %r45
  %r71 = sub i64 %r69, %r70
  %r72 = add i64 %r71, 1
  store i64 %r72, ptr %r48
  br label %w_c_16
w_e_18:
  %r73 = load i64, ptr %r46
  ret i64 %r73
}

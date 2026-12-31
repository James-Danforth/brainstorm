; Brainstorm self-hosted LLVM IR
declare ptr @bs_alloc(i32, i32, i64)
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
declare void @bs_mmap_unmap(ptr)
declare ptr @memcpy(ptr, ptr, i64)
declare i8 @bs_enum_pool_push(ptr)
declare void @free(ptr)



define void @bs_inc_rc(ptr %arg_ptr) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r9 = alloca i64
  %r12 = alloca i64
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
  %r7 = load i64, ptr %r6
  %r8 = icmp sgt i64 %r7, 0
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_4, label %if_e_5
if_t_4:
  %r10 = load ptr, ptr %r1
  %r11 = atomicrmw add ptr %r10, i64 1 acq_rel
  store i64 %r11, ptr %r12
  store i64 0, ptr %r9
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r13 = load i64, ptr %r9
  ret void
}

define void @bs_dec_rc(ptr %arg_ptr) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r9 = alloca i64
  %r13 = alloca i64
  %r16 = alloca i64
  %r21 = alloca i64
  %r24 = alloca i64
  %r29 = alloca i64
  %r35 = alloca i64
  %r39 = alloca i64
  %r43 = alloca i64
  %r47 = alloca ptr
  %r51 = alloca ptr
  %r55 = alloca ptr
  %r60 = alloca i64
  %r61 = alloca i64
  %r70 = alloca i64
  %r71 = alloca i1
  %r77 = alloca i64
  %r92 = alloca i64
  %r99 = alloca i64
  %r104 = alloca i64
  %r108 = alloca ptr
  %r113 = alloca i64
  %r116 = alloca i1
  %r122 = alloca i64
  %r126 = alloca ptr
  %r131 = alloca i64
  %r136 = alloca i64
  %r140 = alloca ptr
  %r144 = alloca ptr
  %r148 = alloca ptr
  %r153 = alloca i64
  %r160 = alloca i64
  %r167 = alloca i64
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
  %r7 = load i64, ptr %r6
  %r8 = icmp sle i64 %r7, 0
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_4, label %if_e_5
if_t_4:
  ret void
if_e_5:
  br label %if_x_6
if_x_6:
  %r10 = load i64, ptr %r9
  %r11 = load ptr, ptr %r1
  %r12 = atomicrmw sub ptr %r11, i64 1 acq_rel
  store i64 %r12, ptr %r13
  %r14 = load i64, ptr %r13
  %r15 = icmp eq i64 %r14, 1
  store i64 0, ptr %r16
  br i1 %r15, label %if_t_7, label %if_e_8
if_t_7:
  %r17 = load ptr, ptr %r1
  %r18 = getelementptr inbounds i8, ptr %r17, i64 8
  %r19 = load i32, ptr %r18
  %r20 = sext i32 %r19 to i64
  store i64 %r20, ptr %r21
  %r22 = load i64, ptr %r21
  %r23 = icmp eq i64 %r22, 12
  store i64 0, ptr %r24
  br i1 %r23, label %if_t_10, label %if_e_11
if_t_10:
  %r25 = load ptr, ptr %r1
  %r26 = call i8 @bs_enum_pool_push(ptr %r25)
  %r27 = trunc i64 0 to i8
  %r28 = icmp ne i8 %r26, %r27
  store i64 0, ptr %r29
  br i1 %r28, label %if_t_13, label %if_e_14
if_t_13:
  ret void
if_e_14:
  br label %if_x_15
if_x_15:
  %r30 = load i64, ptr %r29
  %r31 = load ptr, ptr %r1
  call void @free(ptr %r31)
  ret void
if_e_11:
  br label %if_x_12
if_x_12:
  %r32 = load i64, ptr %r24
  %r33 = load i64, ptr %r21
  %r34 = icmp eq i64 %r33, 14
  store i64 0, ptr %r35
  br i1 %r34, label %if_t_16, label %if_e_17
if_t_16:
  %r36 = load ptr, ptr %r1
  call void @bs_mmap_unmap(ptr %r36)
  store i64 0, ptr %r35
  br label %if_x_18
if_e_17:
  %r37 = load i64, ptr %r21
  %r38 = icmp eq i64 %r37, 8
  store i64 0, ptr %r39
  br i1 %r38, label %if_t_19, label %if_e_20
if_t_19:
  %r40 = load ptr, ptr %r1
  %r41 = getelementptr inbounds i8, ptr %r40, i64 24
  %r42 = load i64, ptr %r41
  store i64 %r42, ptr %r43
  %r44 = load ptr, ptr %r1
  %r45 = getelementptr inbounds i8, ptr %r44, i64 32
  %r46 = load ptr, ptr %r45
  store ptr %r46, ptr %r47
  %r48 = load ptr, ptr %r1
  %r49 = getelementptr inbounds i8, ptr %r48, i64 40
  %r50 = load ptr, ptr %r49
  store ptr %r50, ptr %r51
  %r52 = load ptr, ptr %r1
  %r53 = getelementptr inbounds i8, ptr %r52, i64 48
  %r54 = load ptr, ptr %r53
  store ptr %r54, ptr %r55
  %r56 = load ptr, ptr %r47
  %r57 = icmp eq ptr %r56, null
  %r59 = xor i1 %r57, true
  store i64 0, ptr %r60
  br i1 %r59, label %if_t_22, label %if_e_23
if_t_22:
  store i64 0, ptr %r61
  br label %w_c_25
w_c_25:
  %r62 = load i64, ptr %r61
  %r63 = load i64, ptr %r43
  %r64 = icmp slt i64 %r62, %r63
  br i1 %r64, label %w_b_26, label %w_e_27
w_b_26:
  %r65 = load ptr, ptr %r47
  %r66 = load i64, ptr %r61
  %r67 = mul i64 %r66, 8
  %r68 = getelementptr inbounds i8, ptr %r65, i64 %r67
  %r69 = load i64, ptr %r68
  store i64 %r69, ptr %r70
  %r72 = load i64, ptr %r70
  %r73 = icmp ne i64 %r72, 0
  store i1 %r73, ptr %r71
  br i1 %r73, label %sc_rhs_28, label %sc_end_29
sc_rhs_28:
  %r74 = load i64, ptr %r70
  %r75 = icmp ne i64 %r74, 1
  store i1 %r75, ptr %r71
  br label %sc_end_29
sc_end_29:
  %r76 = load i1, ptr %r71
  store i64 0, ptr %r77
  br i1 %r76, label %if_t_30, label %if_e_31
if_t_30:
  %r78 = load ptr, ptr %r47
  %r79 = load i64, ptr %r61
  %r80 = mul i64 %r79, 8
  %r81 = getelementptr inbounds i8, ptr %r78, i64 %r80
  %r82 = load ptr, ptr %r81
  call void @bs_dec_rc(ptr %r82)
  store i64 0, ptr %r77
  br label %if_x_32
if_e_31:
  br label %if_x_32
if_x_32:
  %r83 = load i64, ptr %r77
  %r84 = load i64, ptr %r61
  %r85 = add i64 %r84, 1
  store i64 %r85, ptr %r61
  br label %w_c_25
w_e_27:
  %r86 = load ptr, ptr %r47
  call void @free(ptr %r86)
  store i64 0, ptr %r60
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r87 = load i64, ptr %r60
  %r88 = load ptr, ptr %r51
  %r89 = icmp eq ptr %r88, null
  %r91 = xor i1 %r89, true
  store i64 0, ptr %r92
  br i1 %r91, label %if_t_33, label %if_e_34
if_t_33:
  %r93 = load ptr, ptr %r51
  call void @free(ptr %r93)
  store i64 0, ptr %r92
  br label %if_x_35
if_e_34:
  br label %if_x_35
if_x_35:
  %r94 = load i64, ptr %r92
  %r95 = load ptr, ptr %r55
  %r96 = icmp eq ptr %r95, null
  %r98 = xor i1 %r96, true
  store i64 0, ptr %r99
  br i1 %r98, label %if_t_36, label %if_e_37
if_t_36:
  %r100 = load ptr, ptr %r55
  call void @free(ptr %r100)
  store i64 0, ptr %r99
  br label %if_x_38
if_e_37:
  br label %if_x_38
if_x_38:
  %r101 = load i64, ptr %r99
  store i64 %r101, ptr %r39
  br label %if_x_21
if_e_20:
  %r102 = load i64, ptr %r21
  %r103 = icmp eq i64 %r102, 5
  store i64 0, ptr %r104
  br i1 %r103, label %if_t_39, label %if_e_40
if_t_39:
  %r105 = load ptr, ptr %r1
  %r106 = getelementptr inbounds i8, ptr %r105, i64 24
  %r107 = load ptr, ptr %r106
  store ptr %r107, ptr %r108
  %r109 = load ptr, ptr %r108
  %r110 = icmp eq ptr %r109, null
  %r112 = xor i1 %r110, true
  store i64 0, ptr %r113
  br i1 %r112, label %if_t_42, label %if_e_43
if_t_42:
  %r114 = load ptr, ptr %r108
  call void @free(ptr %r114)
  store i64 0, ptr %r113
  br label %if_x_44
if_e_43:
  br label %if_x_44
if_x_44:
  %r115 = load i64, ptr %r113
  store i64 %r115, ptr %r104
  br label %if_x_41
if_e_40:
  %r117 = load i64, ptr %r21
  %r118 = icmp eq i64 %r117, 9
  store i1 %r118, ptr %r116
  br i1 %r118, label %sc_end_46, label %sc_rhs_45
sc_rhs_45:
  %r119 = load i64, ptr %r21
  %r120 = icmp eq i64 %r119, 11
  store i1 %r120, ptr %r116
  br label %sc_end_46
sc_end_46:
  %r121 = load i1, ptr %r116
  store i64 0, ptr %r122
  br i1 %r121, label %if_t_47, label %if_e_48
if_t_47:
  %r123 = load ptr, ptr %r1
  %r124 = getelementptr inbounds i8, ptr %r123, i64 16
  %r125 = load ptr, ptr %r124
  store ptr %r125, ptr %r126
  %r127 = load ptr, ptr %r126
  %r128 = icmp eq ptr %r127, null
  %r130 = xor i1 %r128, true
  store i64 0, ptr %r131
  br i1 %r130, label %if_t_50, label %if_e_51
if_t_50:
  %r132 = load ptr, ptr %r126
  call void @free(ptr %r132)
  store i64 0, ptr %r131
  br label %if_x_52
if_e_51:
  br label %if_x_52
if_x_52:
  %r133 = load i64, ptr %r131
  store i64 %r133, ptr %r122
  br label %if_x_49
if_e_48:
  %r134 = load i64, ptr %r21
  %r135 = icmp eq i64 %r134, 10
  store i64 0, ptr %r136
  br i1 %r135, label %if_t_53, label %if_e_54
if_t_53:
  %r137 = load ptr, ptr %r1
  %r138 = getelementptr inbounds i8, ptr %r137, i64 32
  %r139 = load ptr, ptr %r138
  store ptr %r139, ptr %r140
  %r141 = load ptr, ptr %r1
  %r142 = getelementptr inbounds i8, ptr %r141, i64 40
  %r143 = load ptr, ptr %r142
  store ptr %r143, ptr %r144
  %r145 = load ptr, ptr %r1
  %r146 = getelementptr inbounds i8, ptr %r145, i64 48
  %r147 = load ptr, ptr %r146
  store ptr %r147, ptr %r148
  %r149 = load ptr, ptr %r140
  %r150 = icmp eq ptr %r149, null
  %r152 = xor i1 %r150, true
  store i64 0, ptr %r153
  br i1 %r152, label %if_t_56, label %if_e_57
if_t_56:
  %r154 = load ptr, ptr %r140
  call void @free(ptr %r154)
  store i64 0, ptr %r153
  br label %if_x_58
if_e_57:
  br label %if_x_58
if_x_58:
  %r155 = load i64, ptr %r153
  %r156 = load ptr, ptr %r144
  %r157 = icmp eq ptr %r156, null
  %r159 = xor i1 %r157, true
  store i64 0, ptr %r160
  br i1 %r159, label %if_t_59, label %if_e_60
if_t_59:
  %r161 = load ptr, ptr %r144
  call void @free(ptr %r161)
  store i64 0, ptr %r160
  br label %if_x_61
if_e_60:
  br label %if_x_61
if_x_61:
  %r162 = load i64, ptr %r160
  %r163 = load ptr, ptr %r148
  %r164 = icmp eq ptr %r163, null
  %r166 = xor i1 %r164, true
  store i64 0, ptr %r167
  br i1 %r166, label %if_t_62, label %if_e_63
if_t_62:
  %r168 = load ptr, ptr %r148
  call void @free(ptr %r168)
  store i64 0, ptr %r167
  br label %if_x_64
if_e_63:
  br label %if_x_64
if_x_64:
  %r169 = load i64, ptr %r167
  store i64 %r169, ptr %r136
  br label %if_x_55
if_e_54:
  br label %if_x_55
if_x_55:
  %r170 = load i64, ptr %r136
  store i64 %r170, ptr %r122
  br label %if_x_49
if_x_49:
  %r171 = load i64, ptr %r122
  store i64 %r171, ptr %r104
  br label %if_x_41
if_x_41:
  %r172 = load i64, ptr %r104
  store i64 %r172, ptr %r39
  br label %if_x_21
if_x_21:
  %r173 = load i64, ptr %r39
  store i64 %r173, ptr %r35
  br label %if_x_18
if_x_18:
  %r174 = load i64, ptr %r35
  %r175 = load ptr, ptr %r1
  call void @free(ptr %r175)
  store i64 0, ptr %r16
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r176 = load i64, ptr %r16
  ret void
}

define void @bs_assign_dec(ptr %arg_old_p, ptr %arg_new_p) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r14 = alloca i64
  store ptr %arg_old_p, ptr %r1
  store ptr %arg_new_p, ptr %r2
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  %r7 = xor i1 %r5, true
  store i1 %r7, ptr %r3
  br i1 %r7, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r8 = load ptr, ptr %r1
  %r9 = load ptr, ptr %r2
  %r10 = icmp eq ptr %r8, %r9
  %r12 = xor i1 %r10, true
  store i1 %r12, ptr %r3
  br label %sc_end_2
sc_end_2:
  %r13 = load i1, ptr %r3
  store i64 0, ptr %r14
  br i1 %r13, label %if_t_3, label %if_e_4
if_t_3:
  %r15 = load ptr, ptr %r1
  call void @bs_dec_rc(ptr %r15)
  store i64 0, ptr %r14
  br label %if_x_5
if_e_4:
  br label %if_x_5
if_x_5:
  %r16 = load i64, ptr %r14
  ret void
}

define i64 @bs_is_unique(ptr %arg_ptr) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r9 = alloca i64
  store ptr %arg_ptr, ptr %r1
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
  %r7 = load i64, ptr %r6
  %r8 = icmp eq i64 %r7, 1
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_4, label %if_e_5
if_t_4:
  store i64 1, ptr %r9
  br label %if_x_6
if_e_5:
  store i64 0, ptr %r9
  br label %if_x_6
if_x_6:
  %r10 = load i64, ptr %r9
  ret i64 %r10
}

define ptr @bs_record_reuse(ptr %arg_old_ptr, i64 %arg_num_fields) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i1
  %r12 = alloca i64
  %r22 = alloca ptr
  %r23 = alloca i1
  %r31 = alloca i64
  %r39 = alloca ptr
  store ptr %arg_old_ptr, ptr %r1
  store i64 %arg_num_fields, ptr %r2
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
  ret ptr %r13
if_e_4:
  br label %if_x_5
if_x_5:
  %r14 = load i64, ptr %r12
  %r15 = inttoptr i64 %r14 to ptr
  %r16 = trunc i64 6 to i32
  %r17 = load i64, ptr %r2
  %r18 = trunc i64 %r17 to i32
  %r19 = load i64, ptr %r2
  %r20 = mul i64 %r19, 8
  %r21 = call ptr @bs_alloc(i32 %r16, i32 %r18, i64 %r20)
  store ptr %r21, ptr %r22
  %r24 = load ptr, ptr %r1
  %r25 = icmp eq ptr %r24, null
  %r27 = xor i1 %r25, true
  store i1 %r27, ptr %r23
  br i1 %r27, label %sc_rhs_6, label %sc_end_7
sc_rhs_6:
  %r28 = load i64, ptr %r2
  %r29 = icmp sgt i64 %r28, 0
  store i1 %r29, ptr %r23
  br label %sc_end_7
sc_end_7:
  %r30 = load i1, ptr %r23
  store i64 0, ptr %r31
  br i1 %r30, label %if_t_8, label %if_e_9
if_t_8:
  %r32 = load ptr, ptr %r22
  %r33 = getelementptr inbounds i8, ptr %r32, i64 16
  %r34 = load ptr, ptr %r1
  %r35 = getelementptr inbounds i8, ptr %r34, i64 16
  %r36 = load i64, ptr %r2
  %r37 = mul i64 %r36, 8
  %r38 = call ptr @memcpy(ptr %r33, ptr %r35, i64 %r37)
  store ptr %r38, ptr %r39
  store i64 0, ptr %r31
  br label %if_x_10
if_e_9:
  br label %if_x_10
if_x_10:
  %r40 = load i64, ptr %r31
  %r41 = load ptr, ptr %r22
  ret ptr %r41
}

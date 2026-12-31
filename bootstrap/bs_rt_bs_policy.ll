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
declare ptr @strstr(ptr, ptr)
declare i64 @strlen(ptr)
declare void @free(ptr)
declare ptr @malloc(i64)



define internal i32 @bs_fn_runtime_bs_policy_bs_glob_match_bounded(ptr %arg_pat, i64 %arg_pi_in, ptr %arg_s, i64 %arg_si_in, ptr %arg_budget_ptr) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca ptr
  %r4 = alloca i64
  %r5 = alloca ptr
  %r9 = alloca i64
  %r14 = alloca i64
  %r19 = alloca i64
  %r21 = alloca i64
  %r22 = alloca i1
  %r41 = alloca i64
  %r47 = alloca i64
  %r48 = alloca i1
  %r59 = alloca i64
  %r60 = alloca i1
  %r83 = alloca i64
  %r93 = alloca i64
  %r98 = alloca i64
  %r113 = alloca i64
  %r120 = alloca i64
  %r134 = alloca i64
  %r143 = alloca i1
  %r165 = alloca i64
  %r172 = alloca i64
  %r187 = alloca i64
  %r209 = alloca i1
  %r223 = alloca i64
  store ptr %arg_pat, ptr %r1
  store i64 %arg_pi_in, ptr %r2
  store ptr %arg_s, ptr %r3
  store i64 %arg_si_in, ptr %r4
  store ptr %arg_budget_ptr, ptr %r5
  %r6 = load ptr, ptr %r5
  %r7 = load i64, ptr %r6
  %r8 = sub i64 %r7, 1
  store i64 %r8, ptr %r9
  %r10 = load ptr, ptr %r5
  %r11 = load i64, ptr %r9
  store i64 %r11, ptr %r10
  %r12 = load i64, ptr %r9
  %r13 = icmp sle i64 %r12, 0
  store i64 0, ptr %r14
  br i1 %r13, label %if_t_1, label %if_e_2
if_t_1:
  %r15 = trunc i64 0 to i32
  ret i32 %r15
if_e_2:
  br label %if_x_3
if_x_3:
  %r16 = load i64, ptr %r14
  %r17 = trunc i64 %r16 to i32
  %r18 = load i64, ptr %r2
  store i64 %r18, ptr %r19
  %r20 = load i64, ptr %r4
  store i64 %r20, ptr %r21
  br label %w_c_4
w_c_4:
  %r23 = load ptr, ptr %r1
  %r24 = load i64, ptr %r19
  %r25 = getelementptr inbounds i8, ptr %r23, i64 %r24
  %r26 = load i8, ptr %r25
  %r27 = zext i8 %r26 to i64
  %r28 = icmp ne i64 %r27, 0
  store i1 %r28, ptr %r22
  br i1 %r28, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r29 = load ptr, ptr %r3
  %r30 = load i64, ptr %r21
  %r31 = getelementptr inbounds i8, ptr %r29, i64 %r30
  %r32 = load i8, ptr %r31
  %r33 = zext i8 %r32 to i64
  %r34 = icmp ne i64 %r33, 0
  store i1 %r34, ptr %r22
  br label %sc_end_8
sc_end_8:
  %r35 = load i1, ptr %r22
  br i1 %r35, label %w_b_5, label %w_e_6
w_b_5:
  %r36 = load ptr, ptr %r1
  %r37 = load i64, ptr %r19
  %r38 = getelementptr inbounds i8, ptr %r36, i64 %r37
  %r39 = load i8, ptr %r38
  %r40 = zext i8 %r39 to i64
  store i64 %r40, ptr %r41
  %r42 = load ptr, ptr %r3
  %r43 = load i64, ptr %r21
  %r44 = getelementptr inbounds i8, ptr %r42, i64 %r43
  %r45 = load i8, ptr %r44
  %r46 = zext i8 %r45 to i64
  store i64 %r46, ptr %r47
  %r49 = load i64, ptr %r41
  %r50 = icmp eq i64 %r49, 42
  store i1 %r50, ptr %r48
  br i1 %r50, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r51 = load ptr, ptr %r1
  %r52 = load i64, ptr %r19
  %r53 = add i64 %r52, 1
  %r54 = getelementptr inbounds i8, ptr %r51, i64 %r53
  %r55 = load i8, ptr %r54
  %r56 = zext i8 %r55 to i64
  %r57 = icmp eq i64 %r56, 42
  store i1 %r57, ptr %r48
  br label %sc_end_10
sc_end_10:
  %r58 = load i1, ptr %r48
  store i64 0, ptr %r59
  br i1 %r58, label %if_t_11, label %if_e_12
if_t_11:
  br label %w_c_14
w_c_14:
  %r61 = load ptr, ptr %r1
  %r62 = load i64, ptr %r19
  %r63 = getelementptr inbounds i8, ptr %r61, i64 %r62
  %r64 = load i8, ptr %r63
  %r65 = zext i8 %r64 to i64
  %r66 = icmp eq i64 %r65, 42
  store i1 %r66, ptr %r60
  br i1 %r66, label %sc_rhs_17, label %sc_end_18
sc_rhs_17:
  %r67 = load ptr, ptr %r1
  %r68 = load i64, ptr %r19
  %r69 = add i64 %r68, 1
  %r70 = getelementptr inbounds i8, ptr %r67, i64 %r69
  %r71 = load i8, ptr %r70
  %r72 = zext i8 %r71 to i64
  %r73 = icmp eq i64 %r72, 42
  store i1 %r73, ptr %r60
  br label %sc_end_18
sc_end_18:
  %r74 = load i1, ptr %r60
  br i1 %r74, label %w_b_15, label %w_e_16
w_b_15:
  %r75 = load i64, ptr %r19
  %r76 = add i64 %r75, 2
  store i64 %r76, ptr %r19
  br label %w_c_14
w_e_16:
  %r77 = load ptr, ptr %r1
  %r78 = load i64, ptr %r19
  %r79 = getelementptr inbounds i8, ptr %r77, i64 %r78
  %r80 = load i8, ptr %r79
  %r81 = zext i8 %r80 to i64
  %r82 = icmp eq i64 %r81, 47
  store i64 0, ptr %r83
  br i1 %r82, label %if_t_19, label %if_e_20
if_t_19:
  %r84 = load i64, ptr %r19
  %r85 = add i64 %r84, 1
  store i64 %r85, ptr %r19
  store i64 0, ptr %r83
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r86 = load i64, ptr %r83
  %r87 = load ptr, ptr %r1
  %r88 = load i64, ptr %r19
  %r89 = getelementptr inbounds i8, ptr %r87, i64 %r88
  %r90 = load i8, ptr %r89
  %r91 = zext i8 %r90 to i64
  %r92 = icmp eq i64 %r91, 0
  store i64 0, ptr %r93
  br i1 %r92, label %if_t_22, label %if_e_23
if_t_22:
  %r94 = trunc i64 1 to i32
  ret i32 %r94
if_e_23:
  br label %if_x_24
if_x_24:
  %r95 = load i64, ptr %r93
  %r96 = trunc i64 %r95 to i32
  %r97 = load i64, ptr %r21
  store i64 %r97, ptr %r98
  br label %w_c_25
w_c_25:
  %r99 = load ptr, ptr %r3
  %r100 = load i64, ptr %r98
  %r101 = getelementptr inbounds i8, ptr %r99, i64 %r100
  %r102 = load i8, ptr %r101
  %r103 = zext i8 %r102 to i64
  %r104 = icmp ne i64 %r103, 0
  br i1 %r104, label %w_b_26, label %w_e_27
w_b_26:
  %r105 = load ptr, ptr %r1
  %r106 = load i64, ptr %r19
  %r107 = load ptr, ptr %r3
  %r108 = load i64, ptr %r98
  %r109 = load ptr, ptr %r5
  %r110 = call i32 @bs_fn_runtime_bs_policy_bs_glob_match_bounded(ptr %r105, i64 %r106, ptr %r107, i64 %r108, ptr %r109)
  %r111 = trunc i64 0 to i32
  %r112 = icmp ne i32 %r110, %r111
  store i64 0, ptr %r113
  br i1 %r112, label %if_t_28, label %if_e_29
if_t_28:
  %r114 = trunc i64 1 to i32
  ret i32 %r114
if_e_29:
  br label %if_x_30
if_x_30:
  %r115 = load i64, ptr %r113
  %r116 = trunc i64 %r115 to i32
  %r117 = load ptr, ptr %r5
  %r118 = load i64, ptr %r117
  %r119 = icmp sle i64 %r118, 0
  store i64 0, ptr %r120
  br i1 %r119, label %if_t_31, label %if_e_32
if_t_31:
  %r121 = trunc i64 0 to i32
  ret i32 %r121
if_e_32:
  br label %if_x_33
if_x_33:
  %r122 = load i64, ptr %r120
  %r123 = trunc i64 %r122 to i32
  %r124 = load i64, ptr %r98
  %r125 = add i64 %r124, 1
  store i64 %r125, ptr %r98
  br label %w_c_25
w_e_27:
  %r126 = load ptr, ptr %r1
  %r127 = load i64, ptr %r19
  %r128 = load ptr, ptr %r3
  %r129 = load i64, ptr %r98
  %r130 = load ptr, ptr %r5
  %r131 = call i32 @bs_fn_runtime_bs_policy_bs_glob_match_bounded(ptr %r126, i64 %r127, ptr %r128, i64 %r129, ptr %r130)
  ret i32 %r131
if_e_12:
  %r132 = load i64, ptr %r41
  %r133 = icmp eq i64 %r132, 42
  store i64 0, ptr %r134
  br i1 %r133, label %if_t_34, label %if_e_35
if_t_34:
  br label %w_c_37
w_c_37:
  %r135 = load ptr, ptr %r1
  %r136 = load i64, ptr %r19
  %r137 = getelementptr inbounds i8, ptr %r135, i64 %r136
  %r138 = load i8, ptr %r137
  %r139 = zext i8 %r138 to i64
  %r140 = icmp eq i64 %r139, 42
  br i1 %r140, label %w_b_38, label %w_e_39
w_b_38:
  %r141 = load i64, ptr %r19
  %r142 = add i64 %r141, 1
  store i64 %r142, ptr %r19
  br label %w_c_37
w_e_39:
  br label %w_c_40
w_c_40:
  %r144 = load ptr, ptr %r3
  %r145 = load i64, ptr %r21
  %r146 = getelementptr inbounds i8, ptr %r144, i64 %r145
  %r147 = load i8, ptr %r146
  %r148 = zext i8 %r147 to i64
  %r149 = icmp ne i64 %r148, 0
  store i1 %r149, ptr %r143
  br i1 %r149, label %sc_rhs_43, label %sc_end_44
sc_rhs_43:
  %r150 = load ptr, ptr %r3
  %r151 = load i64, ptr %r21
  %r152 = getelementptr inbounds i8, ptr %r150, i64 %r151
  %r153 = load i8, ptr %r152
  %r154 = zext i8 %r153 to i64
  %r155 = icmp ne i64 %r154, 47
  store i1 %r155, ptr %r143
  br label %sc_end_44
sc_end_44:
  %r156 = load i1, ptr %r143
  br i1 %r156, label %w_b_41, label %w_e_42
w_b_41:
  %r157 = load ptr, ptr %r1
  %r158 = load i64, ptr %r19
  %r159 = load ptr, ptr %r3
  %r160 = load i64, ptr %r21
  %r161 = load ptr, ptr %r5
  %r162 = call i32 @bs_fn_runtime_bs_policy_bs_glob_match_bounded(ptr %r157, i64 %r158, ptr %r159, i64 %r160, ptr %r161)
  %r163 = trunc i64 0 to i32
  %r164 = icmp ne i32 %r162, %r163
  store i64 0, ptr %r165
  br i1 %r164, label %if_t_45, label %if_e_46
if_t_45:
  %r166 = trunc i64 1 to i32
  ret i32 %r166
if_e_46:
  br label %if_x_47
if_x_47:
  %r167 = load i64, ptr %r165
  %r168 = trunc i64 %r167 to i32
  %r169 = load ptr, ptr %r5
  %r170 = load i64, ptr %r169
  %r171 = icmp sle i64 %r170, 0
  store i64 0, ptr %r172
  br i1 %r171, label %if_t_48, label %if_e_49
if_t_48:
  %r173 = trunc i64 0 to i32
  ret i32 %r173
if_e_49:
  br label %if_x_50
if_x_50:
  %r174 = load i64, ptr %r172
  %r175 = trunc i64 %r174 to i32
  %r176 = load i64, ptr %r21
  %r177 = add i64 %r176, 1
  store i64 %r177, ptr %r21
  br label %w_c_40
w_e_42:
  %r178 = load ptr, ptr %r1
  %r179 = load i64, ptr %r19
  %r180 = load ptr, ptr %r3
  %r181 = load i64, ptr %r21
  %r182 = load ptr, ptr %r5
  %r183 = call i32 @bs_fn_runtime_bs_policy_bs_glob_match_bounded(ptr %r178, i64 %r179, ptr %r180, i64 %r181, ptr %r182)
  ret i32 %r183
if_e_35:
  %r184 = load i64, ptr %r41
  %r185 = load i64, ptr %r47
  %r186 = icmp eq i64 %r184, %r185
  store i64 0, ptr %r187
  br i1 %r186, label %if_t_51, label %if_e_52
if_t_51:
  %r188 = load i64, ptr %r19
  %r189 = add i64 %r188, 1
  store i64 %r189, ptr %r19
  %r190 = load i64, ptr %r21
  %r191 = add i64 %r190, 1
  store i64 %r191, ptr %r21
  store i64 0, ptr %r187
  br label %if_x_53
if_e_52:
  %r192 = trunc i64 0 to i32
  ret i32 %r192
if_x_53:
  %r193 = load i64, ptr %r187
  %r194 = trunc i64 %r193 to i32
  %r195 = sext i32 %r194 to i64
  store i64 %r195, ptr %r134
  br label %if_x_36
if_x_36:
  %r196 = load i64, ptr %r134
  %r197 = trunc i64 %r196 to i32
  %r198 = sext i32 %r197 to i64
  store i64 %r198, ptr %r59
  br label %if_x_13
if_x_13:
  %r199 = load i64, ptr %r59
  %r200 = trunc i64 %r199 to i32
  br label %w_c_4
w_e_6:
  br label %w_c_54
w_c_54:
  %r201 = load ptr, ptr %r1
  %r202 = load i64, ptr %r19
  %r203 = getelementptr inbounds i8, ptr %r201, i64 %r202
  %r204 = load i8, ptr %r203
  %r205 = zext i8 %r204 to i64
  %r206 = icmp eq i64 %r205, 42
  br i1 %r206, label %w_b_55, label %w_e_56
w_b_55:
  %r207 = load i64, ptr %r19
  %r208 = add i64 %r207, 1
  store i64 %r208, ptr %r19
  br label %w_c_54
w_e_56:
  %r210 = load ptr, ptr %r1
  %r211 = load i64, ptr %r19
  %r212 = getelementptr inbounds i8, ptr %r210, i64 %r211
  %r213 = load i8, ptr %r212
  %r214 = zext i8 %r213 to i64
  %r215 = icmp eq i64 %r214, 0
  store i1 %r215, ptr %r209
  br i1 %r215, label %sc_rhs_57, label %sc_end_58
sc_rhs_57:
  %r216 = load ptr, ptr %r3
  %r217 = load i64, ptr %r21
  %r218 = getelementptr inbounds i8, ptr %r216, i64 %r217
  %r219 = load i8, ptr %r218
  %r220 = zext i8 %r219 to i64
  %r221 = icmp eq i64 %r220, 0
  store i1 %r221, ptr %r209
  br label %sc_end_58
sc_end_58:
  %r222 = load i1, ptr %r209
  store i64 0, ptr %r223
  br i1 %r222, label %if_t_59, label %if_e_60
if_t_59:
  store i64 1, ptr %r223
  br label %if_x_61
if_e_60:
  store i64 0, ptr %r223
  br label %if_x_61
if_x_61:
  %r224 = load i64, ptr %r223
  %r225 = trunc i64 %r224 to i32
  ret i32 %r225
}

define i32 @bs_glob_match(ptr %arg_pat, ptr %arg_s) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r9 = alloca i64
  %r14 = alloca ptr
  %r17 = alloca i64
  %r26 = alloca i32
  store ptr %arg_pat, ptr %r1
  store ptr %arg_s, ptr %r2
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
  %r10 = trunc i64 0 to i32
  ret i32 %r10
if_e_4:
  br label %if_x_5
if_x_5:
  %r11 = load i64, ptr %r9
  %r12 = trunc i64 %r11 to i32
  %r13 = call ptr @malloc(i64 8)
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r14
  %r16 = icmp eq ptr %r15, null
  store i64 0, ptr %r17
  br i1 %r16, label %if_t_6, label %if_e_7
if_t_6:
  %r18 = trunc i64 0 to i32
  ret i32 %r18
if_e_7:
  br label %if_x_8
if_x_8:
  %r19 = load i64, ptr %r17
  %r20 = trunc i64 %r19 to i32
  %r21 = load ptr, ptr %r14
  store i64 10000, ptr %r21
  %r22 = load ptr, ptr %r1
  %r23 = load ptr, ptr %r2
  %r24 = load ptr, ptr %r14
  %r25 = call i32 @bs_fn_runtime_bs_policy_bs_glob_match_bounded(ptr %r22, i64 0, ptr %r23, i64 0, ptr %r24)
  store i32 %r25, ptr %r26
  %r27 = load ptr, ptr %r14
  call void @free(ptr %r27)
  %r28 = load i32, ptr %r26
  ret i32 %r28
}

define internal i1 @bs_fn_runtime_bs_policy_bs_has_dotdot(ptr %arg_s, i64 %arg_len) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r8 = alloca i1
  %r23 = alloca i64
  store ptr %arg_s, ptr %r1
  store i64 %arg_len, ptr %r2
  store i64 0, ptr %r3
  br label %w_c_1
w_c_1:
  %r4 = load i64, ptr %r3
  %r5 = add i64 %r4, 1
  %r6 = load i64, ptr %r2
  %r7 = icmp slt i64 %r5, %r6
  br i1 %r7, label %w_b_2, label %w_e_3
w_b_2:
  %r9 = load ptr, ptr %r1
  %r10 = load i64, ptr %r3
  %r11 = getelementptr inbounds i8, ptr %r9, i64 %r10
  %r12 = load i8, ptr %r11
  %r13 = zext i8 %r12 to i64
  %r14 = icmp eq i64 %r13, 46
  store i1 %r14, ptr %r8
  br i1 %r14, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r15 = load ptr, ptr %r1
  %r16 = load i64, ptr %r3
  %r17 = add i64 %r16, 1
  %r18 = getelementptr inbounds i8, ptr %r15, i64 %r17
  %r19 = load i8, ptr %r18
  %r20 = zext i8 %r19 to i64
  %r21 = icmp eq i64 %r20, 46
  store i1 %r21, ptr %r8
  br label %sc_end_5
sc_end_5:
  %r22 = load i1, ptr %r8
  store i64 0, ptr %r23
  br i1 %r22, label %if_t_6, label %if_e_7
if_t_6:
  ret i1 true
if_e_7:
  br label %if_x_8
if_x_8:
  %r24 = load i64, ptr %r23
  %r25 = icmp ne i64 %r24, 0
  %r26 = load i64, ptr %r3
  %r27 = add i64 %r26, 1
  store i64 %r27, ptr %r3
  br label %w_c_1
w_e_3:
  ret i1 false
}

define i32 @bs_path_allowed(ptr %arg_path, ptr %arg_globs, i64 %arg_count) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r4 = alloca i1
  %r12 = alloca i64
  %r18 = alloca i64
  %r19 = alloca i1
  %r25 = alloca i64
  %r30 = alloca ptr
  %r32 = alloca ptr
  %r33 = alloca i1
  %r39 = alloca i64
  %r44 = alloca i64
  %r51 = alloca i64
  %r57 = alloca i64
  %r66 = alloca i64
  %r72 = alloca i64
  %r81 = alloca i64
  %r87 = alloca i1
  %r88 = alloca i1
  %r102 = alloca i64
  %r110 = alloca ptr
  %r111 = alloca i64
  %r112 = alloca i64
  %r121 = alloca ptr
  %r126 = alloca i64
  %r129 = alloca i64
  %r132 = alloca i64
  %r133 = alloca i64
  %r142 = alloca i64
  %r148 = alloca i64
  %r154 = alloca i1
  %r155 = alloca i1
  %r169 = alloca i64
  %r177 = alloca ptr
  %r178 = alloca i1
  %r190 = alloca i64
  store ptr %arg_path, ptr %r1
  store ptr %arg_globs, ptr %r2
  store i64 %arg_count, ptr %r3
  %r5 = load ptr, ptr %r1
  %r6 = icmp eq ptr %r5, null
  store i1 %r6, ptr %r4
  br i1 %r6, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r7 = load ptr, ptr %r1
  %r8 = load i8, ptr %r7
  %r9 = zext i8 %r8 to i64
  %r10 = icmp eq i64 %r9, 0
  store i1 %r10, ptr %r4
  br label %sc_end_2
sc_end_2:
  %r11 = load i1, ptr %r4
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_3, label %if_e_4
if_t_3:
  %r13 = trunc i64 0 to i32
  ret i32 %r13
if_e_4:
  br label %if_x_5
if_x_5:
  %r14 = load i64, ptr %r12
  %r15 = trunc i64 %r14 to i32
  %r16 = load ptr, ptr %r1
  %r17 = call i64 @strlen(ptr %r16)
  store i64 %r17, ptr %r18
  %r20 = load i64, ptr %r18
  %r21 = icmp sle i64 %r20, 0
  store i1 %r21, ptr %r19
  br i1 %r21, label %sc_end_7, label %sc_rhs_6
sc_rhs_6:
  %r22 = load i64, ptr %r18
  %r23 = icmp sge i64 %r22, 2048
  store i1 %r23, ptr %r19
  br label %sc_end_7
sc_end_7:
  %r24 = load i1, ptr %r19
  store i64 0, ptr %r25
  br i1 %r24, label %if_t_8, label %if_e_9
if_t_8:
  %r26 = trunc i64 0 to i32
  ret i32 %r26
if_e_9:
  br label %if_x_10
if_x_10:
  %r27 = load i64, ptr %r25
  %r28 = trunc i64 %r27 to i32
  %r29 = call ptr @malloc(i64 2048)
  store ptr %r29, ptr %r30
  %r31 = call ptr @malloc(i64 2048)
  store ptr %r31, ptr %r32
  %r34 = load ptr, ptr %r30
  %r35 = icmp eq ptr %r34, null
  store i1 %r35, ptr %r33
  br i1 %r35, label %sc_end_12, label %sc_rhs_11
sc_rhs_11:
  %r36 = load ptr, ptr %r32
  %r37 = icmp eq ptr %r36, null
  store i1 %r37, ptr %r33
  br label %sc_end_12
sc_end_12:
  %r38 = load i1, ptr %r33
  store i64 0, ptr %r39
  br i1 %r38, label %if_t_13, label %if_e_14
if_t_13:
  %r40 = load ptr, ptr %r30
  %r41 = icmp eq ptr %r40, null
  %r43 = xor i1 %r41, true
  store i64 0, ptr %r44
  br i1 %r43, label %if_t_16, label %if_e_17
if_t_16:
  %r45 = load ptr, ptr %r30
  call void @free(ptr %r45)
  store i64 0, ptr %r44
  br label %if_x_18
if_e_17:
  br label %if_x_18
if_x_18:
  %r46 = load i64, ptr %r44
  %r47 = load ptr, ptr %r32
  %r48 = icmp eq ptr %r47, null
  %r50 = xor i1 %r48, true
  store i64 0, ptr %r51
  br i1 %r50, label %if_t_19, label %if_e_20
if_t_19:
  %r52 = load ptr, ptr %r32
  call void @free(ptr %r52)
  store i64 0, ptr %r51
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r53 = load i64, ptr %r51
  %r54 = trunc i64 0 to i32
  ret i32 %r54
if_e_14:
  br label %if_x_15
if_x_15:
  %r55 = load i64, ptr %r39
  %r56 = trunc i64 %r55 to i32
  store i64 0, ptr %r57
  br label %w_c_22
w_c_22:
  %r58 = load i64, ptr %r57
  %r59 = load i64, ptr %r18
  %r60 = icmp sle i64 %r58, %r59
  br i1 %r60, label %w_b_23, label %w_e_24
w_b_23:
  %r61 = load ptr, ptr %r1
  %r62 = load i64, ptr %r57
  %r63 = getelementptr inbounds i8, ptr %r61, i64 %r62
  %r64 = load i8, ptr %r63
  %r65 = zext i8 %r64 to i64
  store i64 %r65, ptr %r66
  %r67 = load ptr, ptr %r30
  %r68 = load i64, ptr %r57
  %r69 = getelementptr inbounds i8, ptr %r67, i64 %r68
  %r70 = load i64, ptr %r66
  %r71 = icmp eq i64 %r70, 92
  store i64 0, ptr %r72
  br i1 %r71, label %if_t_25, label %if_e_26
if_t_25:
  store i64 47, ptr %r72
  br label %if_x_27
if_e_26:
  %r73 = load i64, ptr %r66
  store i64 %r73, ptr %r72
  br label %if_x_27
if_x_27:
  %r74 = load i64, ptr %r72
  %r75 = trunc i64 %r74 to i8
  store i8 %r75, ptr %r69
  %r76 = load i64, ptr %r57
  %r77 = add i64 %r76, 1
  store i64 %r77, ptr %r57
  br label %w_c_22
w_e_24:
  %r78 = load ptr, ptr %r30
  %r79 = load i64, ptr %r18
  %r80 = call i1 @bs_fn_runtime_bs_policy_bs_has_dotdot(ptr %r78, i64 %r79)
  store i64 0, ptr %r81
  br i1 %r80, label %if_t_28, label %if_e_29
if_t_28:
  %r82 = load ptr, ptr %r30
  call void @free(ptr %r82)
  %r83 = load ptr, ptr %r32
  call void @free(ptr %r83)
  %r84 = trunc i64 0 to i32
  ret i32 %r84
if_e_29:
  br label %if_x_30
if_x_30:
  %r85 = load i64, ptr %r81
  %r86 = trunc i64 %r85 to i32
  %r89 = load i64, ptr %r18
  %r90 = icmp sge i64 %r89, 2
  store i1 %r90, ptr %r88
  br i1 %r90, label %sc_rhs_31, label %sc_end_32
sc_rhs_31:
  %r91 = load ptr, ptr %r30
  %r92 = load i8, ptr %r91
  %r93 = zext i8 %r92 to i64
  %r94 = icmp eq i64 %r93, 46
  store i1 %r94, ptr %r88
  br label %sc_end_32
sc_end_32:
  %r95 = load i1, ptr %r88
  store i1 %r95, ptr %r87
  br i1 %r95, label %sc_rhs_33, label %sc_end_34
sc_rhs_33:
  %r96 = load ptr, ptr %r30
  %r97 = getelementptr inbounds i8, ptr %r96, i64 1
  %r98 = load i8, ptr %r97
  %r99 = zext i8 %r98 to i64
  %r100 = icmp eq i64 %r99, 47
  store i1 %r100, ptr %r87
  br label %sc_end_34
sc_end_34:
  %r101 = load i1, ptr %r87
  store i64 0, ptr %r102
  br i1 %r101, label %if_t_35, label %if_e_36
if_t_35:
  %r103 = load ptr, ptr %r30
  %r104 = getelementptr inbounds i8, ptr %r103, i64 2
  %r105 = ptrtoint ptr %r104 to i64
  store i64 %r105, ptr %r102
  br label %if_x_37
if_e_36:
  %r106 = load ptr, ptr %r30
  %r107 = ptrtoint ptr %r106 to i64
  store i64 %r107, ptr %r102
  br label %if_x_37
if_x_37:
  %r108 = load i64, ptr %r102
  %r109 = inttoptr i64 %r108 to ptr
  store ptr %r109, ptr %r110
  store i64 0, ptr %r111
  store i64 0, ptr %r112
  br label %w_c_38
w_c_38:
  %r113 = load i64, ptr %r111
  %r114 = load i64, ptr %r3
  %r115 = icmp slt i64 %r113, %r114
  br i1 %r115, label %w_b_39, label %w_e_40
w_b_39:
  %r116 = load ptr, ptr %r2
  %r117 = load i64, ptr %r111
  %r118 = mul i64 %r117, 8
  %r119 = getelementptr inbounds i8, ptr %r116, i64 %r118
  %r120 = load ptr, ptr %r119
  store ptr %r120, ptr %r121
  %r122 = load ptr, ptr %r121
  %r123 = icmp eq ptr %r122, null
  %r125 = xor i1 %r123, true
  store i64 0, ptr %r126
  br i1 %r125, label %if_t_41, label %if_e_42
if_t_41:
  %r127 = load ptr, ptr %r121
  %r128 = call i64 @strlen(ptr %r127)
  store i64 %r128, ptr %r129
  %r130 = load i64, ptr %r129
  %r131 = icmp slt i64 %r130, 2048
  store i64 0, ptr %r132
  br i1 %r131, label %if_t_44, label %if_e_45
if_t_44:
  store i64 0, ptr %r133
  br label %w_c_47
w_c_47:
  %r134 = load i64, ptr %r133
  %r135 = load i64, ptr %r129
  %r136 = icmp sle i64 %r134, %r135
  br i1 %r136, label %w_b_48, label %w_e_49
w_b_48:
  %r137 = load ptr, ptr %r121
  %r138 = load i64, ptr %r133
  %r139 = getelementptr inbounds i8, ptr %r137, i64 %r138
  %r140 = load i8, ptr %r139
  %r141 = zext i8 %r140 to i64
  store i64 %r141, ptr %r142
  %r143 = load ptr, ptr %r32
  %r144 = load i64, ptr %r133
  %r145 = getelementptr inbounds i8, ptr %r143, i64 %r144
  %r146 = load i64, ptr %r142
  %r147 = icmp eq i64 %r146, 92
  store i64 0, ptr %r148
  br i1 %r147, label %if_t_50, label %if_e_51
if_t_50:
  store i64 47, ptr %r148
  br label %if_x_52
if_e_51:
  %r149 = load i64, ptr %r142
  store i64 %r149, ptr %r148
  br label %if_x_52
if_x_52:
  %r150 = load i64, ptr %r148
  %r151 = trunc i64 %r150 to i8
  store i8 %r151, ptr %r145
  %r152 = load i64, ptr %r133
  %r153 = add i64 %r152, 1
  store i64 %r153, ptr %r133
  br label %w_c_47
w_e_49:
  %r156 = load i64, ptr %r129
  %r157 = icmp sge i64 %r156, 2
  store i1 %r157, ptr %r155
  br i1 %r157, label %sc_rhs_53, label %sc_end_54
sc_rhs_53:
  %r158 = load ptr, ptr %r32
  %r159 = load i8, ptr %r158
  %r160 = zext i8 %r159 to i64
  %r161 = icmp eq i64 %r160, 46
  store i1 %r161, ptr %r155
  br label %sc_end_54
sc_end_54:
  %r162 = load i1, ptr %r155
  store i1 %r162, ptr %r154
  br i1 %r162, label %sc_rhs_55, label %sc_end_56
sc_rhs_55:
  %r163 = load ptr, ptr %r32
  %r164 = getelementptr inbounds i8, ptr %r163, i64 1
  %r165 = load i8, ptr %r164
  %r166 = zext i8 %r165 to i64
  %r167 = icmp eq i64 %r166, 47
  store i1 %r167, ptr %r154
  br label %sc_end_56
sc_end_56:
  %r168 = load i1, ptr %r154
  store i64 0, ptr %r169
  br i1 %r168, label %if_t_57, label %if_e_58
if_t_57:
  %r170 = load ptr, ptr %r32
  %r171 = getelementptr inbounds i8, ptr %r170, i64 2
  %r172 = ptrtoint ptr %r171 to i64
  store i64 %r172, ptr %r169
  br label %if_x_59
if_e_58:
  %r173 = load ptr, ptr %r32
  %r174 = ptrtoint ptr %r173 to i64
  store i64 %r174, ptr %r169
  br label %if_x_59
if_x_59:
  %r175 = load i64, ptr %r169
  %r176 = inttoptr i64 %r175 to ptr
  store ptr %r176, ptr %r177
  %r179 = load ptr, ptr %r32
  %r180 = load ptr, ptr %r30
  %r181 = call i32 @bs_glob_match(ptr %r179, ptr %r180)
  %r182 = trunc i64 0 to i32
  %r183 = icmp ne i32 %r181, %r182
  store i1 %r183, ptr %r178
  br i1 %r183, label %sc_end_61, label %sc_rhs_60
sc_rhs_60:
  %r184 = load ptr, ptr %r177
  %r185 = load ptr, ptr %r110
  %r186 = call i32 @bs_glob_match(ptr %r184, ptr %r185)
  %r187 = trunc i64 0 to i32
  %r188 = icmp ne i32 %r186, %r187
  store i1 %r188, ptr %r178
  br label %sc_end_61
sc_end_61:
  %r189 = load i1, ptr %r178
  store i64 0, ptr %r190
  br i1 %r189, label %if_t_62, label %if_e_63
if_t_62:
  store i64 1, ptr %r112
  br label %w_e_40
if_e_63:
  br label %if_x_64
if_x_64:
  %r191 = load i64, ptr %r190
  store i64 %r191, ptr %r132
  br label %if_x_46
if_e_45:
  br label %if_x_46
if_x_46:
  %r192 = load i64, ptr %r132
  store i64 %r192, ptr %r126
  br label %if_x_43
if_e_42:
  br label %if_x_43
if_x_43:
  %r193 = load i64, ptr %r126
  %r194 = load i64, ptr %r111
  %r195 = add i64 %r194, 1
  store i64 %r195, ptr %r111
  br label %w_c_38
w_e_40:
  %r196 = load ptr, ptr %r30
  call void @free(ptr %r196)
  %r197 = load ptr, ptr %r32
  call void @free(ptr %r197)
  %r198 = load i64, ptr %r112
  %r199 = trunc i64 %r198 to i32
  ret i32 %r199
}

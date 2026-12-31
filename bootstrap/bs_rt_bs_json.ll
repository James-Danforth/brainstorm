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
declare ptr @realloc(ptr, i64)
declare double @strtod(ptr, ptr)
declare void @free(ptr)
declare i32 @memcmp(ptr, ptr, i64)
declare ptr @malloc(i64)



define internal i1 @bs_fn_runtime_bs_json_bs_is_ws(i64 %arg_b) {
entry:
  %r1 = alloca i64
  %r2 = alloca i1
  %r3 = alloca i1
  %r4 = alloca i1
  %r5 = alloca i1
  %r6 = alloca i1
  store i64 %arg_b, ptr %r1
  %r7 = load i64, ptr %r1
  %r8 = icmp eq i64 %r7, 32
  store i1 %r8, ptr %r6
  br i1 %r8, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r9 = load i64, ptr %r1
  %r10 = icmp eq i64 %r9, 9
  store i1 %r10, ptr %r6
  br label %sc_end_2
sc_end_2:
  %r11 = load i1, ptr %r6
  store i1 %r11, ptr %r5
  br i1 %r11, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r12 = load i64, ptr %r1
  %r13 = icmp eq i64 %r12, 10
  store i1 %r13, ptr %r5
  br label %sc_end_4
sc_end_4:
  %r14 = load i1, ptr %r5
  store i1 %r14, ptr %r4
  br i1 %r14, label %sc_end_6, label %sc_rhs_5
sc_rhs_5:
  %r15 = load i64, ptr %r1
  %r16 = icmp eq i64 %r15, 13
  store i1 %r16, ptr %r4
  br label %sc_end_6
sc_end_6:
  %r17 = load i1, ptr %r4
  store i1 %r17, ptr %r3
  br i1 %r17, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r18 = load i64, ptr %r1
  %r19 = icmp eq i64 %r18, 11
  store i1 %r19, ptr %r3
  br label %sc_end_8
sc_end_8:
  %r20 = load i1, ptr %r3
  store i1 %r20, ptr %r2
  br i1 %r20, label %sc_end_10, label %sc_rhs_9
sc_rhs_9:
  %r21 = load i64, ptr %r1
  %r22 = icmp eq i64 %r21, 12
  store i1 %r22, ptr %r2
  br label %sc_end_10
sc_end_10:
  %r23 = load i1, ptr %r2
  ret i1 %r23
}

define internal i1 @bs_fn_runtime_bs_json_bs_is_digit(i64 %arg_b) {
entry:
  %r1 = alloca i64
  %r2 = alloca i1
  store i64 %arg_b, ptr %r1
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
  ret i1 %r7
}

define internal i1 @bs_fn_runtime_bs_json_bs_is_xdigit(i64 %arg_b) {
entry:
  %r1 = alloca i64
  %r2 = alloca i1
  %r3 = alloca i1
  %r4 = alloca i1
  %r10 = alloca i1
  %r17 = alloca i1
  store i64 %arg_b, ptr %r1
  %r5 = load i64, ptr %r1
  %r6 = icmp sge i64 %r5, 48
  store i1 %r6, ptr %r4
  br i1 %r6, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r7 = load i64, ptr %r1
  %r8 = icmp sle i64 %r7, 57
  store i1 %r8, ptr %r4
  br label %sc_end_2
sc_end_2:
  %r9 = load i1, ptr %r4
  store i1 %r9, ptr %r3
  br i1 %r9, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r11 = load i64, ptr %r1
  %r12 = icmp sge i64 %r11, 65
  store i1 %r12, ptr %r10
  br i1 %r12, label %sc_rhs_5, label %sc_end_6
sc_rhs_5:
  %r13 = load i64, ptr %r1
  %r14 = icmp sle i64 %r13, 70
  store i1 %r14, ptr %r10
  br label %sc_end_6
sc_end_6:
  %r15 = load i1, ptr %r10
  store i1 %r15, ptr %r3
  br label %sc_end_4
sc_end_4:
  %r16 = load i1, ptr %r3
  store i1 %r16, ptr %r2
  br i1 %r16, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r18 = load i64, ptr %r1
  %r19 = icmp sge i64 %r18, 97
  store i1 %r19, ptr %r17
  br i1 %r19, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r20 = load i64, ptr %r1
  %r21 = icmp sle i64 %r20, 102
  store i1 %r21, ptr %r17
  br label %sc_end_10
sc_end_10:
  %r22 = load i1, ptr %r17
  store i1 %r22, ptr %r2
  br label %sc_end_8
sc_end_8:
  %r23 = load i1, ptr %r2
  ret i1 %r23
}

define internal i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %arg_s, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r4 = alloca i64
  %r10 = alloca i64
  %r11 = alloca i1
  %r19 = alloca i64
  store ptr %arg_s, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load i64, ptr %r2
  store i64 %r3, ptr %r4
  br label %w_c_1
w_c_1:
  br i1 true, label %w_b_2, label %w_e_3
w_b_2:
  %r5 = load ptr, ptr %r1
  %r6 = load i64, ptr %r4
  %r7 = getelementptr inbounds i8, ptr %r5, i64 %r6
  %r8 = load i8, ptr %r7
  %r9 = zext i8 %r8 to i64
  store i64 %r9, ptr %r10
  %r12 = load i64, ptr %r10
  %r13 = icmp eq i64 %r12, 0
  store i1 %r13, ptr %r11
  br i1 %r13, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r14 = load i64, ptr %r10
  %r15 = call i1 @bs_fn_runtime_bs_json_bs_is_ws(i64 %r14)
  %r17 = xor i1 %r15, true
  store i1 %r17, ptr %r11
  br label %sc_end_5
sc_end_5:
  %r18 = load i1, ptr %r11
  store i64 0, ptr %r19
  br i1 %r18, label %if_t_6, label %if_e_7
if_t_6:
  %r20 = load i64, ptr %r4
  ret i64 %r20
if_e_7:
  br label %if_x_8
if_x_8:
  %r21 = load i64, ptr %r19
  %r22 = load i64, ptr %r4
  %r23 = add i64 %r22, 1
  store i64 %r23, ptr %r4
  br label %w_c_1
w_e_3:
  %r24 = load i64, ptr %r4
  ret i64 %r24
}

define internal i64 @bs_fn_runtime_bs_json_bs_json_skip_str(ptr %arg_s, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r9 = alloca i64
  %r14 = alloca i64
  %r20 = alloca i64
  %r21 = alloca i1
  %r27 = alloca i64
  %r29 = alloca i1
  %r40 = alloca i64
  %r52 = alloca i64
  store ptr %arg_s, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = getelementptr inbounds i8, ptr %r3, i64 %r4
  %r6 = load i8, ptr %r5
  %r7 = zext i8 %r6 to i64
  %r8 = icmp ne i64 %r7, 34
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_1, label %if_e_2
if_t_1:
  %r10 = load i64, ptr %r2
  ret i64 %r10
if_e_2:
  br label %if_x_3
if_x_3:
  %r11 = load i64, ptr %r9
  %r12 = load i64, ptr %r2
  %r13 = add i64 %r12, 1
  store i64 %r13, ptr %r14
  br label %w_c_4
w_c_4:
  br i1 true, label %w_b_5, label %w_e_6
w_b_5:
  %r15 = load ptr, ptr %r1
  %r16 = load i64, ptr %r14
  %r17 = getelementptr inbounds i8, ptr %r15, i64 %r16
  %r18 = load i8, ptr %r17
  %r19 = zext i8 %r18 to i64
  store i64 %r19, ptr %r20
  %r22 = load i64, ptr %r20
  %r23 = icmp eq i64 %r22, 0
  store i1 %r23, ptr %r21
  br i1 %r23, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r24 = load i64, ptr %r20
  %r25 = icmp eq i64 %r24, 34
  store i1 %r25, ptr %r21
  br label %sc_end_8
sc_end_8:
  %r26 = load i1, ptr %r21
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_9, label %if_e_10
if_t_9:
  br label %w_e_6
if_e_10:
  br label %if_x_11
if_x_11:
  %r28 = load i64, ptr %r27
  %r30 = load i64, ptr %r20
  %r31 = icmp eq i64 %r30, 92
  store i1 %r31, ptr %r29
  br i1 %r31, label %sc_rhs_12, label %sc_end_13
sc_rhs_12:
  %r32 = load ptr, ptr %r1
  %r33 = load i64, ptr %r14
  %r34 = add i64 %r33, 1
  %r35 = getelementptr inbounds i8, ptr %r32, i64 %r34
  %r36 = load i8, ptr %r35
  %r37 = zext i8 %r36 to i64
  %r38 = icmp ne i64 %r37, 0
  store i1 %r38, ptr %r29
  br label %sc_end_13
sc_end_13:
  %r39 = load i1, ptr %r29
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_14, label %if_e_15
if_t_14:
  %r41 = load i64, ptr %r14
  %r42 = add i64 %r41, 2
  store i64 %r42, ptr %r14
  store i64 0, ptr %r40
  br label %if_x_16
if_e_15:
  %r43 = load i64, ptr %r14
  %r44 = add i64 %r43, 1
  store i64 %r44, ptr %r14
  store i64 0, ptr %r40
  br label %if_x_16
if_x_16:
  %r45 = load i64, ptr %r40
  br label %w_c_4
w_e_6:
  %r46 = load ptr, ptr %r1
  %r47 = load i64, ptr %r14
  %r48 = getelementptr inbounds i8, ptr %r46, i64 %r47
  %r49 = load i8, ptr %r48
  %r50 = zext i8 %r49 to i64
  %r51 = icmp eq i64 %r50, 34
  store i64 0, ptr %r52
  br i1 %r51, label %if_t_17, label %if_e_18
if_t_17:
  %r53 = load i64, ptr %r14
  %r54 = add i64 %r53, 1
  store i64 %r54, ptr %r52
  br label %if_x_19
if_e_18:
  %r55 = load i64, ptr %r14
  store i64 %r55, ptr %r52
  br label %if_x_19
if_x_19:
  %r56 = load i64, ptr %r52
  ret i64 %r56
}

define internal i64 @bs_fn_runtime_bs_json_bs_json_skip_val(ptr %arg_s, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r6 = alloca i64
  %r12 = alloca i64
  %r15 = alloca i64
  %r20 = alloca i1
  %r26 = alloca i64
  %r27 = alloca i64
  %r37 = alloca i64
  %r40 = alloca i64
  %r44 = alloca i64
  %r49 = alloca i1
  %r55 = alloca i64
  %r58 = alloca i1
  %r64 = alloca i64
  %r78 = alloca i64
  %r79 = alloca i1
  %r80 = alloca i1
  %r81 = alloca i1
  %r82 = alloca i1
  %r97 = alloca i64
  store ptr %arg_s, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r3, i64 %r4)
  store i64 %r5, ptr %r6
  %r7 = load ptr, ptr %r1
  %r8 = load i64, ptr %r6
  %r9 = getelementptr inbounds i8, ptr %r7, i64 %r8
  %r10 = load i8, ptr %r9
  %r11 = zext i8 %r10 to i64
  store i64 %r11, ptr %r12
  %r13 = load i64, ptr %r12
  %r14 = icmp eq i64 %r13, 34
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_1, label %if_e_2
if_t_1:
  %r16 = load ptr, ptr %r1
  %r17 = load i64, ptr %r6
  %r18 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_str(ptr %r16, i64 %r17)
  ret i64 %r18
if_e_2:
  br label %if_x_3
if_x_3:
  %r19 = load i64, ptr %r15
  %r21 = load i64, ptr %r12
  %r22 = icmp eq i64 %r21, 123
  store i1 %r22, ptr %r20
  br i1 %r22, label %sc_end_5, label %sc_rhs_4
sc_rhs_4:
  %r23 = load i64, ptr %r12
  %r24 = icmp eq i64 %r23, 91
  store i1 %r24, ptr %r20
  br label %sc_end_5
sc_end_5:
  %r25 = load i1, ptr %r20
  store i64 0, ptr %r26
  br i1 %r25, label %if_t_6, label %if_e_7
if_t_6:
  store i64 1, ptr %r27
  %r28 = load i64, ptr %r6
  %r29 = add i64 %r28, 1
  store i64 %r29, ptr %r6
  br label %w_c_9
w_c_9:
  %r30 = load i64, ptr %r27
  %r31 = icmp sgt i64 %r30, 0
  br i1 %r31, label %w_b_10, label %w_e_11
w_b_10:
  %r32 = load ptr, ptr %r1
  %r33 = load i64, ptr %r6
  %r34 = getelementptr inbounds i8, ptr %r32, i64 %r33
  %r35 = load i8, ptr %r34
  %r36 = zext i8 %r35 to i64
  store i64 %r36, ptr %r37
  %r38 = load i64, ptr %r37
  %r39 = icmp eq i64 %r38, 0
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_12, label %if_e_13
if_t_12:
  br label %w_e_11
if_e_13:
  br label %if_x_14
if_x_14:
  %r41 = load i64, ptr %r40
  %r42 = load i64, ptr %r37
  %r43 = icmp eq i64 %r42, 34
  store i64 0, ptr %r44
  br i1 %r43, label %if_t_15, label %if_e_16
if_t_15:
  %r45 = load ptr, ptr %r1
  %r46 = load i64, ptr %r6
  %r47 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_str(ptr %r45, i64 %r46)
  store i64 %r47, ptr %r6
  br label %w_c_9
if_e_16:
  br label %if_x_17
if_x_17:
  %r48 = load i64, ptr %r44
  %r50 = load i64, ptr %r37
  %r51 = icmp eq i64 %r50, 123
  store i1 %r51, ptr %r49
  br i1 %r51, label %sc_end_19, label %sc_rhs_18
sc_rhs_18:
  %r52 = load i64, ptr %r37
  %r53 = icmp eq i64 %r52, 91
  store i1 %r53, ptr %r49
  br label %sc_end_19
sc_end_19:
  %r54 = load i1, ptr %r49
  store i64 0, ptr %r55
  br i1 %r54, label %if_t_20, label %if_e_21
if_t_20:
  %r56 = load i64, ptr %r27
  %r57 = add i64 %r56, 1
  store i64 %r57, ptr %r27
  store i64 0, ptr %r55
  br label %if_x_22
if_e_21:
  %r59 = load i64, ptr %r37
  %r60 = icmp eq i64 %r59, 125
  store i1 %r60, ptr %r58
  br i1 %r60, label %sc_end_24, label %sc_rhs_23
sc_rhs_23:
  %r61 = load i64, ptr %r37
  %r62 = icmp eq i64 %r61, 93
  store i1 %r62, ptr %r58
  br label %sc_end_24
sc_end_24:
  %r63 = load i1, ptr %r58
  store i64 0, ptr %r64
  br i1 %r63, label %if_t_25, label %if_e_26
if_t_25:
  %r65 = load i64, ptr %r27
  %r66 = sub i64 %r65, 1
  store i64 %r66, ptr %r27
  store i64 0, ptr %r64
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r67 = load i64, ptr %r64
  store i64 %r67, ptr %r55
  br label %if_x_22
if_x_22:
  %r68 = load i64, ptr %r55
  %r69 = load i64, ptr %r6
  %r70 = add i64 %r69, 1
  store i64 %r70, ptr %r6
  br label %w_c_9
w_e_11:
  %r71 = load i64, ptr %r6
  ret i64 %r71
if_e_7:
  br label %if_x_8
if_x_8:
  %r72 = load i64, ptr %r26
  br label %w_c_28
w_c_28:
  br i1 true, label %w_b_29, label %w_e_30
w_b_29:
  %r73 = load ptr, ptr %r1
  %r74 = load i64, ptr %r6
  %r75 = getelementptr inbounds i8, ptr %r73, i64 %r74
  %r76 = load i8, ptr %r75
  %r77 = zext i8 %r76 to i64
  store i64 %r77, ptr %r78
  %r83 = load i64, ptr %r78
  %r84 = icmp eq i64 %r83, 0
  store i1 %r84, ptr %r82
  br i1 %r84, label %sc_end_32, label %sc_rhs_31
sc_rhs_31:
  %r85 = load i64, ptr %r78
  %r86 = icmp eq i64 %r85, 44
  store i1 %r86, ptr %r82
  br label %sc_end_32
sc_end_32:
  %r87 = load i1, ptr %r82
  store i1 %r87, ptr %r81
  br i1 %r87, label %sc_end_34, label %sc_rhs_33
sc_rhs_33:
  %r88 = load i64, ptr %r78
  %r89 = icmp eq i64 %r88, 125
  store i1 %r89, ptr %r81
  br label %sc_end_34
sc_end_34:
  %r90 = load i1, ptr %r81
  store i1 %r90, ptr %r80
  br i1 %r90, label %sc_end_36, label %sc_rhs_35
sc_rhs_35:
  %r91 = load i64, ptr %r78
  %r92 = icmp eq i64 %r91, 93
  store i1 %r92, ptr %r80
  br label %sc_end_36
sc_end_36:
  %r93 = load i1, ptr %r80
  store i1 %r93, ptr %r79
  br i1 %r93, label %sc_end_38, label %sc_rhs_37
sc_rhs_37:
  %r94 = load i64, ptr %r78
  %r95 = call i1 @bs_fn_runtime_bs_json_bs_is_ws(i64 %r94)
  store i1 %r95, ptr %r79
  br label %sc_end_38
sc_end_38:
  %r96 = load i1, ptr %r79
  store i64 0, ptr %r97
  br i1 %r96, label %if_t_39, label %if_e_40
if_t_39:
  br label %w_e_30
if_e_40:
  br label %if_x_41
if_x_41:
  %r98 = load i64, ptr %r97
  %r99 = load i64, ptr %r6
  %r100 = add i64 %r99, 1
  store i64 %r100, ptr %r6
  br label %w_c_28
w_e_30:
  %r101 = load i64, ptr %r6
  ret i64 %r101
}

define internal i64 @bs_fn_runtime_bs_json_bs_json_find_key(ptr %arg_s, i64 %arg_pos, ptr %arg_key, i64 %arg_klen) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca ptr
  %r4 = alloca i64
  %r8 = alloca i64
  %r15 = alloca i64
  %r34 = alloca i64
  %r35 = alloca i1
  %r41 = alloca i64
  %r46 = alloca i64
  %r51 = alloca i64
  %r59 = alloca i64
  %r69 = alloca i64
  %r76 = alloca i1
  %r80 = alloca i1
  %r93 = alloca i64
  %r108 = alloca i64
  store ptr %arg_s, ptr %r1
  store i64 %arg_pos, ptr %r2
  store ptr %arg_key, ptr %r3
  store i64 %arg_klen, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = load i64, ptr %r2
  %r7 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r5, i64 %r6)
  store i64 %r7, ptr %r8
  %r9 = load ptr, ptr %r1
  %r10 = load i64, ptr %r8
  %r11 = getelementptr inbounds i8, ptr %r9, i64 %r10
  %r12 = load i8, ptr %r11
  %r13 = zext i8 %r12 to i64
  %r14 = icmp ne i64 %r13, 123
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_1, label %if_e_2
if_t_1:
  %r16 = sub i64 0, 1
  ret i64 %r16
if_e_2:
  br label %if_x_3
if_x_3:
  %r17 = load i64, ptr %r15
  %r18 = load i64, ptr %r8
  %r19 = add i64 %r18, 1
  store i64 %r19, ptr %r8
  br label %w_c_4
w_c_4:
  %r20 = load ptr, ptr %r1
  %r21 = load i64, ptr %r8
  %r22 = getelementptr inbounds i8, ptr %r20, i64 %r21
  %r23 = load i8, ptr %r22
  %r24 = zext i8 %r23 to i64
  %r25 = icmp ne i64 %r24, 0
  br i1 %r25, label %w_b_5, label %w_e_6
w_b_5:
  %r26 = load ptr, ptr %r1
  %r27 = load i64, ptr %r8
  %r28 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r26, i64 %r27)
  store i64 %r28, ptr %r8
  %r29 = load ptr, ptr %r1
  %r30 = load i64, ptr %r8
  %r31 = getelementptr inbounds i8, ptr %r29, i64 %r30
  %r32 = load i8, ptr %r31
  %r33 = zext i8 %r32 to i64
  store i64 %r33, ptr %r34
  %r36 = load i64, ptr %r34
  %r37 = icmp eq i64 %r36, 125
  store i1 %r37, ptr %r35
  br i1 %r37, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r38 = load i64, ptr %r34
  %r39 = icmp eq i64 %r38, 0
  store i1 %r39, ptr %r35
  br label %sc_end_8
sc_end_8:
  %r40 = load i1, ptr %r35
  store i64 0, ptr %r41
  br i1 %r40, label %if_t_9, label %if_e_10
if_t_9:
  %r42 = sub i64 0, 1
  ret i64 %r42
if_e_10:
  br label %if_x_11
if_x_11:
  %r43 = load i64, ptr %r41
  %r44 = load i64, ptr %r34
  %r45 = icmp ne i64 %r44, 34
  store i64 0, ptr %r46
  br i1 %r45, label %if_t_12, label %if_e_13
if_t_12:
  %r47 = sub i64 0, 1
  ret i64 %r47
if_e_13:
  br label %if_x_14
if_x_14:
  %r48 = load i64, ptr %r46
  %r49 = load i64, ptr %r8
  %r50 = add i64 %r49, 1
  store i64 %r50, ptr %r51
  %r52 = load ptr, ptr %r1
  %r53 = load i64, ptr %r8
  %r54 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_str(ptr %r52, i64 %r53)
  store i64 %r54, ptr %r8
  %r55 = load i64, ptr %r8
  %r56 = sub i64 %r55, 1
  %r57 = load i64, ptr %r51
  %r58 = sub i64 %r56, %r57
  store i64 %r58, ptr %r59
  %r60 = load ptr, ptr %r1
  %r61 = load i64, ptr %r8
  %r62 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r60, i64 %r61)
  store i64 %r62, ptr %r8
  %r63 = load ptr, ptr %r1
  %r64 = load i64, ptr %r8
  %r65 = getelementptr inbounds i8, ptr %r63, i64 %r64
  %r66 = load i8, ptr %r65
  %r67 = zext i8 %r66 to i64
  %r68 = icmp ne i64 %r67, 58
  store i64 0, ptr %r69
  br i1 %r68, label %if_t_15, label %if_e_16
if_t_15:
  %r70 = sub i64 0, 1
  ret i64 %r70
if_e_16:
  br label %if_x_17
if_x_17:
  %r71 = load i64, ptr %r69
  %r72 = load ptr, ptr %r1
  %r73 = load i64, ptr %r8
  %r74 = add i64 %r73, 1
  %r75 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r72, i64 %r74)
  store i64 %r75, ptr %r8
  %r77 = load i64, ptr %r59
  %r78 = load i64, ptr %r4
  %r79 = icmp eq i64 %r77, %r78
  store i1 %r79, ptr %r76
  br i1 %r79, label %sc_rhs_18, label %sc_end_19
sc_rhs_18:
  %r81 = load i64, ptr %r4
  %r82 = icmp eq i64 %r81, 0
  store i1 %r82, ptr %r80
  br i1 %r82, label %sc_end_21, label %sc_rhs_20
sc_rhs_20:
  %r83 = load ptr, ptr %r1
  %r84 = load i64, ptr %r51
  %r85 = getelementptr inbounds i8, ptr %r83, i64 %r84
  %r86 = load ptr, ptr %r3
  %r87 = load i64, ptr %r4
  %r88 = call i32 @memcmp(ptr %r85, ptr %r86, i64 %r87)
  %r89 = trunc i64 0 to i32
  %r90 = icmp eq i32 %r88, %r89
  store i1 %r90, ptr %r80
  br label %sc_end_21
sc_end_21:
  %r91 = load i1, ptr %r80
  store i1 %r91, ptr %r76
  br label %sc_end_19
sc_end_19:
  %r92 = load i1, ptr %r76
  store i64 0, ptr %r93
  br i1 %r92, label %if_t_22, label %if_e_23
if_t_22:
  %r94 = load i64, ptr %r8
  ret i64 %r94
if_e_23:
  br label %if_x_24
if_x_24:
  %r95 = load i64, ptr %r93
  %r96 = load ptr, ptr %r1
  %r97 = load i64, ptr %r8
  %r98 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_val(ptr %r96, i64 %r97)
  store i64 %r98, ptr %r8
  %r99 = load ptr, ptr %r1
  %r100 = load i64, ptr %r8
  %r101 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r99, i64 %r100)
  store i64 %r101, ptr %r8
  %r102 = load ptr, ptr %r1
  %r103 = load i64, ptr %r8
  %r104 = getelementptr inbounds i8, ptr %r102, i64 %r103
  %r105 = load i8, ptr %r104
  %r106 = zext i8 %r105 to i64
  %r107 = icmp eq i64 %r106, 44
  store i64 0, ptr %r108
  br i1 %r107, label %if_t_25, label %if_e_26
if_t_25:
  %r109 = load i64, ptr %r8
  %r110 = add i64 %r109, 1
  store i64 %r110, ptr %r8
  store i64 0, ptr %r108
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r111 = load i64, ptr %r108
  br label %w_c_4
w_e_6:
  %r112 = sub i64 0, 1
  ret i64 %r112
}

define internal i64 @bs_fn_runtime_bs_json_bs_json_lookup_path(ptr %arg_s, ptr %arg_path, i64 %arg_path_len) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r4 = alloca i64
  %r5 = alloca i64
  %r10 = alloca i64
  %r11 = alloca i1
  %r27 = alloca i64
  %r37 = alloca i64
  %r43 = alloca i64
  store ptr %arg_s, ptr %r1
  store ptr %arg_path, ptr %r2
  store i64 %arg_path_len, ptr %r3
  store i64 0, ptr %r4
  store i64 0, ptr %r5
  br label %w_c_1
w_c_1:
  %r6 = load i64, ptr %r5
  %r7 = load i64, ptr %r3
  %r8 = icmp slt i64 %r6, %r7
  br i1 %r8, label %w_b_2, label %w_e_3
w_b_2:
  %r9 = load i64, ptr %r5
  store i64 %r9, ptr %r10
  br label %w_c_4
w_c_4:
  %r12 = load i64, ptr %r10
  %r13 = load i64, ptr %r3
  %r14 = icmp slt i64 %r12, %r13
  store i1 %r14, ptr %r11
  br i1 %r14, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r15 = load ptr, ptr %r2
  %r16 = load i64, ptr %r10
  %r17 = getelementptr inbounds i8, ptr %r15, i64 %r16
  %r18 = load i8, ptr %r17
  %r19 = zext i8 %r18 to i64
  %r20 = icmp ne i64 %r19, 46
  store i1 %r20, ptr %r11
  br label %sc_end_8
sc_end_8:
  %r21 = load i1, ptr %r11
  br i1 %r21, label %w_b_5, label %w_e_6
w_b_5:
  %r22 = load i64, ptr %r10
  %r23 = add i64 %r22, 1
  store i64 %r23, ptr %r10
  br label %w_c_4
w_e_6:
  %r24 = load i64, ptr %r10
  %r25 = load i64, ptr %r5
  %r26 = sub i64 %r24, %r25
  store i64 %r26, ptr %r27
  %r28 = load ptr, ptr %r1
  %r29 = load i64, ptr %r4
  %r30 = load ptr, ptr %r2
  %r31 = load i64, ptr %r5
  %r32 = getelementptr inbounds i8, ptr %r30, i64 %r31
  %r33 = load i64, ptr %r27
  %r34 = call i64 @bs_fn_runtime_bs_json_bs_json_find_key(ptr %r28, i64 %r29, ptr %r32, i64 %r33)
  store i64 %r34, ptr %r4
  %r35 = load i64, ptr %r4
  %r36 = icmp slt i64 %r35, 0
  store i64 0, ptr %r37
  br i1 %r36, label %if_t_9, label %if_e_10
if_t_9:
  %r38 = sub i64 0, 1
  ret i64 %r38
if_e_10:
  br label %if_x_11
if_x_11:
  %r39 = load i64, ptr %r37
  %r40 = load i64, ptr %r10
  %r41 = load i64, ptr %r3
  %r42 = icmp sge i64 %r40, %r41
  store i64 0, ptr %r43
  br i1 %r42, label %if_t_12, label %if_e_13
if_t_12:
  %r44 = load i64, ptr %r4
  ret i64 %r44
if_e_13:
  br label %if_x_14
if_x_14:
  %r45 = load i64, ptr %r43
  %r46 = load i64, ptr %r10
  %r47 = add i64 %r46, 1
  store i64 %r47, ptr %r5
  br label %w_c_1
w_e_3:
  %r48 = load i64, ptr %r4
  ret i64 %r48
}

define internal i64 @bs_fn_runtime_bs_json_bs_json_validate_str(ptr %arg_s, i64 %arg_pos) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r9 = alloca i64
  %r14 = alloca i64
  %r20 = alloca i64
  %r21 = alloca i1
  %r27 = alloca i64
  %r31 = alloca i64
  %r36 = alloca i64
  %r44 = alloca i64
  %r47 = alloca i64
  %r50 = alloca i1
  %r51 = alloca i1
  %r52 = alloca i1
  %r53 = alloca i1
  %r54 = alloca i1
  %r55 = alloca i1
  %r56 = alloca i1
  %r80 = alloca i64
  %r85 = alloca i64
  %r88 = alloca i64
  %r99 = alloca i64
  %r118 = alloca i64
  store ptr %arg_s, ptr %r1
  store i64 %arg_pos, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = getelementptr inbounds i8, ptr %r3, i64 %r4
  %r6 = load i8, ptr %r5
  %r7 = zext i8 %r6 to i64
  %r8 = icmp ne i64 %r7, 34
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_1, label %if_e_2
if_t_1:
  %r10 = sub i64 0, 1
  ret i64 %r10
if_e_2:
  br label %if_x_3
if_x_3:
  %r11 = load i64, ptr %r9
  %r12 = load i64, ptr %r2
  %r13 = add i64 %r12, 1
  store i64 %r13, ptr %r14
  br label %w_c_4
w_c_4:
  br i1 true, label %w_b_5, label %w_e_6
w_b_5:
  %r15 = load ptr, ptr %r1
  %r16 = load i64, ptr %r14
  %r17 = getelementptr inbounds i8, ptr %r15, i64 %r16
  %r18 = load i8, ptr %r17
  %r19 = zext i8 %r18 to i64
  store i64 %r19, ptr %r20
  %r22 = load i64, ptr %r20
  %r23 = icmp eq i64 %r22, 0
  store i1 %r23, ptr %r21
  br i1 %r23, label %sc_end_8, label %sc_rhs_7
sc_rhs_7:
  %r24 = load i64, ptr %r20
  %r25 = icmp eq i64 %r24, 34
  store i1 %r25, ptr %r21
  br label %sc_end_8
sc_end_8:
  %r26 = load i1, ptr %r21
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_9, label %if_e_10
if_t_9:
  br label %w_e_6
if_e_10:
  br label %if_x_11
if_x_11:
  %r28 = load i64, ptr %r27
  %r29 = load i64, ptr %r20
  %r30 = icmp slt i64 %r29, 32
  store i64 0, ptr %r31
  br i1 %r30, label %if_t_12, label %if_e_13
if_t_12:
  %r32 = sub i64 0, 1
  ret i64 %r32
if_e_13:
  br label %if_x_14
if_x_14:
  %r33 = load i64, ptr %r31
  %r34 = load i64, ptr %r20
  %r35 = icmp eq i64 %r34, 92
  store i64 0, ptr %r36
  br i1 %r35, label %if_t_15, label %if_e_16
if_t_15:
  %r37 = load i64, ptr %r14
  %r38 = add i64 %r37, 1
  store i64 %r38, ptr %r14
  %r39 = load ptr, ptr %r1
  %r40 = load i64, ptr %r14
  %r41 = getelementptr inbounds i8, ptr %r39, i64 %r40
  %r42 = load i8, ptr %r41
  %r43 = zext i8 %r42 to i64
  store i64 %r43, ptr %r44
  %r45 = load i64, ptr %r44
  %r46 = icmp eq i64 %r45, 0
  store i64 0, ptr %r47
  br i1 %r46, label %if_t_18, label %if_e_19
if_t_18:
  %r48 = sub i64 0, 1
  ret i64 %r48
if_e_19:
  br label %if_x_20
if_x_20:
  %r49 = load i64, ptr %r47
  %r57 = load i64, ptr %r44
  %r58 = icmp eq i64 %r57, 34
  store i1 %r58, ptr %r56
  br i1 %r58, label %sc_end_22, label %sc_rhs_21
sc_rhs_21:
  %r59 = load i64, ptr %r44
  %r60 = icmp eq i64 %r59, 92
  store i1 %r60, ptr %r56
  br label %sc_end_22
sc_end_22:
  %r61 = load i1, ptr %r56
  store i1 %r61, ptr %r55
  br i1 %r61, label %sc_end_24, label %sc_rhs_23
sc_rhs_23:
  %r62 = load i64, ptr %r44
  %r63 = icmp eq i64 %r62, 47
  store i1 %r63, ptr %r55
  br label %sc_end_24
sc_end_24:
  %r64 = load i1, ptr %r55
  store i1 %r64, ptr %r54
  br i1 %r64, label %sc_end_26, label %sc_rhs_25
sc_rhs_25:
  %r65 = load i64, ptr %r44
  %r66 = icmp eq i64 %r65, 98
  store i1 %r66, ptr %r54
  br label %sc_end_26
sc_end_26:
  %r67 = load i1, ptr %r54
  store i1 %r67, ptr %r53
  br i1 %r67, label %sc_end_28, label %sc_rhs_27
sc_rhs_27:
  %r68 = load i64, ptr %r44
  %r69 = icmp eq i64 %r68, 102
  store i1 %r69, ptr %r53
  br label %sc_end_28
sc_end_28:
  %r70 = load i1, ptr %r53
  store i1 %r70, ptr %r52
  br i1 %r70, label %sc_end_30, label %sc_rhs_29
sc_rhs_29:
  %r71 = load i64, ptr %r44
  %r72 = icmp eq i64 %r71, 110
  store i1 %r72, ptr %r52
  br label %sc_end_30
sc_end_30:
  %r73 = load i1, ptr %r52
  store i1 %r73, ptr %r51
  br i1 %r73, label %sc_end_32, label %sc_rhs_31
sc_rhs_31:
  %r74 = load i64, ptr %r44
  %r75 = icmp eq i64 %r74, 114
  store i1 %r75, ptr %r51
  br label %sc_end_32
sc_end_32:
  %r76 = load i1, ptr %r51
  store i1 %r76, ptr %r50
  br i1 %r76, label %sc_end_34, label %sc_rhs_33
sc_rhs_33:
  %r77 = load i64, ptr %r44
  %r78 = icmp eq i64 %r77, 116
  store i1 %r78, ptr %r50
  br label %sc_end_34
sc_end_34:
  %r79 = load i1, ptr %r50
  store i64 0, ptr %r80
  br i1 %r79, label %if_t_35, label %if_e_36
if_t_35:
  %r81 = load i64, ptr %r14
  %r82 = add i64 %r81, 1
  store i64 %r82, ptr %r14
  store i64 0, ptr %r80
  br label %if_x_37
if_e_36:
  %r83 = load i64, ptr %r44
  %r84 = icmp eq i64 %r83, 117
  store i64 0, ptr %r85
  br i1 %r84, label %if_t_38, label %if_e_39
if_t_38:
  %r86 = load i64, ptr %r14
  %r87 = add i64 %r86, 1
  store i64 %r87, ptr %r14
  store i64 0, ptr %r88
  br label %w_c_41
w_c_41:
  %r89 = load i64, ptr %r88
  %r90 = icmp slt i64 %r89, 4
  br i1 %r90, label %w_b_42, label %w_e_43
w_b_42:
  %r91 = load ptr, ptr %r1
  %r92 = load i64, ptr %r14
  %r93 = getelementptr inbounds i8, ptr %r91, i64 %r92
  %r94 = load i8, ptr %r93
  %r95 = zext i8 %r94 to i64
  %r96 = call i1 @bs_fn_runtime_bs_json_bs_is_xdigit(i64 %r95)
  %r98 = xor i1 %r96, true
  store i64 0, ptr %r99
  br i1 %r98, label %if_t_44, label %if_e_45
if_t_44:
  %r100 = sub i64 0, 1
  ret i64 %r100
if_e_45:
  br label %if_x_46
if_x_46:
  %r101 = load i64, ptr %r99
  %r102 = load i64, ptr %r14
  %r103 = add i64 %r102, 1
  store i64 %r103, ptr %r14
  %r104 = load i64, ptr %r88
  %r105 = add i64 %r104, 1
  store i64 %r105, ptr %r88
  br label %w_c_41
w_e_43:
  store i64 0, ptr %r85
  br label %if_x_40
if_e_39:
  %r106 = sub i64 0, 1
  ret i64 %r106
if_x_40:
  %r107 = load i64, ptr %r85
  store i64 %r107, ptr %r80
  br label %if_x_37
if_x_37:
  %r108 = load i64, ptr %r80
  store i64 %r108, ptr %r36
  br label %if_x_17
if_e_16:
  %r109 = load i64, ptr %r14
  %r110 = add i64 %r109, 1
  store i64 %r110, ptr %r14
  store i64 0, ptr %r36
  br label %if_x_17
if_x_17:
  %r111 = load i64, ptr %r36
  br label %w_c_4
w_e_6:
  %r112 = load ptr, ptr %r1
  %r113 = load i64, ptr %r14
  %r114 = getelementptr inbounds i8, ptr %r112, i64 %r113
  %r115 = load i8, ptr %r114
  %r116 = zext i8 %r115 to i64
  %r117 = icmp eq i64 %r116, 34
  store i64 0, ptr %r118
  br i1 %r117, label %if_t_47, label %if_e_48
if_t_47:
  %r119 = load i64, ptr %r14
  %r120 = add i64 %r119, 1
  store i64 %r120, ptr %r118
  br label %if_x_49
if_e_48:
  %r121 = sub i64 0, 1
  store i64 %r121, ptr %r118
  br label %if_x_49
if_x_49:
  %r122 = load i64, ptr %r118
  ret i64 %r122
}

define internal i1 @bs_fn_runtime_bs_json_bs_match_lit4(ptr %arg_s, i64 %arg_p, i64 %arg_b0, i64 %arg_b1, i64 %arg_b2, i64 %arg_b3) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r4 = alloca i64
  %r5 = alloca i64
  %r6 = alloca i64
  %r7 = alloca i1
  %r8 = alloca i1
  %r9 = alloca i1
  store ptr %arg_s, ptr %r1
  store i64 %arg_p, ptr %r2
  store i64 %arg_b0, ptr %r3
  store i64 %arg_b1, ptr %r4
  store i64 %arg_b2, ptr %r5
  store i64 %arg_b3, ptr %r6
  %r10 = load ptr, ptr %r1
  %r11 = load i64, ptr %r2
  %r12 = getelementptr inbounds i8, ptr %r10, i64 %r11
  %r13 = load i8, ptr %r12
  %r14 = zext i8 %r13 to i64
  %r15 = load i64, ptr %r3
  %r16 = icmp eq i64 %r14, %r15
  store i1 %r16, ptr %r9
  br i1 %r16, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r17 = load ptr, ptr %r1
  %r18 = load i64, ptr %r2
  %r19 = add i64 %r18, 1
  %r20 = getelementptr inbounds i8, ptr %r17, i64 %r19
  %r21 = load i8, ptr %r20
  %r22 = zext i8 %r21 to i64
  %r23 = load i64, ptr %r4
  %r24 = icmp eq i64 %r22, %r23
  store i1 %r24, ptr %r9
  br label %sc_end_2
sc_end_2:
  %r25 = load i1, ptr %r9
  store i1 %r25, ptr %r8
  br i1 %r25, label %sc_rhs_3, label %sc_end_4
sc_rhs_3:
  %r26 = load ptr, ptr %r1
  %r27 = load i64, ptr %r2
  %r28 = add i64 %r27, 2
  %r29 = getelementptr inbounds i8, ptr %r26, i64 %r28
  %r30 = load i8, ptr %r29
  %r31 = zext i8 %r30 to i64
  %r32 = load i64, ptr %r5
  %r33 = icmp eq i64 %r31, %r32
  store i1 %r33, ptr %r8
  br label %sc_end_4
sc_end_4:
  %r34 = load i1, ptr %r8
  store i1 %r34, ptr %r7
  br i1 %r34, label %sc_rhs_5, label %sc_end_6
sc_rhs_5:
  %r35 = load ptr, ptr %r1
  %r36 = load i64, ptr %r2
  %r37 = add i64 %r36, 3
  %r38 = getelementptr inbounds i8, ptr %r35, i64 %r37
  %r39 = load i8, ptr %r38
  %r40 = zext i8 %r39 to i64
  %r41 = load i64, ptr %r6
  %r42 = icmp eq i64 %r40, %r41
  store i1 %r42, ptr %r7
  br label %sc_end_6
sc_end_6:
  %r43 = load i1, ptr %r7
  ret i1 %r43
}

define internal i1 @bs_fn_runtime_bs_json_bs_match_lit5(ptr %arg_s, i64 %arg_p, i64 %arg_b0, i64 %arg_b1, i64 %arg_b2, i64 %arg_b3, i64 %arg_b4) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r4 = alloca i64
  %r5 = alloca i64
  %r6 = alloca i64
  %r7 = alloca i64
  %r8 = alloca i1
  store ptr %arg_s, ptr %r1
  store i64 %arg_p, ptr %r2
  store i64 %arg_b0, ptr %r3
  store i64 %arg_b1, ptr %r4
  store i64 %arg_b2, ptr %r5
  store i64 %arg_b3, ptr %r6
  store i64 %arg_b4, ptr %r7
  %r9 = load ptr, ptr %r1
  %r10 = load i64, ptr %r2
  %r11 = load i64, ptr %r3
  %r12 = load i64, ptr %r4
  %r13 = load i64, ptr %r5
  %r14 = load i64, ptr %r6
  %r15 = call i1 @bs_fn_runtime_bs_json_bs_match_lit4(ptr %r9, i64 %r10, i64 %r11, i64 %r12, i64 %r13, i64 %r14)
  store i1 %r15, ptr %r8
  br i1 %r15, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r16 = load ptr, ptr %r1
  %r17 = load i64, ptr %r2
  %r18 = add i64 %r17, 4
  %r19 = getelementptr inbounds i8, ptr %r16, i64 %r18
  %r20 = load i8, ptr %r19
  %r21 = zext i8 %r20 to i64
  %r22 = load i64, ptr %r7
  %r23 = icmp eq i64 %r21, %r22
  store i1 %r23, ptr %r8
  br label %sc_end_2
sc_end_2:
  %r24 = load i1, ptr %r8
  ret i1 %r24
}

define internal i64 @bs_fn_runtime_bs_json_bs_json_validate_val(ptr %arg_s, i64 %arg_pos, i64 %arg_depth) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r6 = alloca i64
  %r12 = alloca i64
  %r18 = alloca i64
  %r21 = alloca i64
  %r26 = alloca i64
  %r33 = alloca i64
  %r44 = alloca i64
  %r59 = alloca i64
  %r71 = alloca i64
  %r82 = alloca i64
  %r93 = alloca i64
  %r96 = alloca i64
  %r102 = alloca i64
  %r113 = alloca i64
  %r124 = alloca i64
  %r141 = alloca i64
  %r152 = alloca i64
  %r155 = alloca i64
  %r161 = alloca i64
  %r173 = alloca i64
  %r180 = alloca i64
  %r187 = alloca i64
  %r191 = alloca i1
  %r197 = alloca i64
  %r200 = alloca i64
  %r212 = alloca i64
  %r229 = alloca i64
  %r240 = alloca i64
  %r257 = alloca i64
  %r258 = alloca i1
  %r264 = alloca i64
  %r272 = alloca i64
  %r273 = alloca i1
  %r279 = alloca i64
  %r291 = alloca i64
  store ptr %arg_s, ptr %r1
  store i64 %arg_pos, ptr %r2
  store i64 %arg_depth, ptr %r3
  %r4 = load i64, ptr %r3
  %r5 = icmp sgt i64 %r4, 64
  store i64 0, ptr %r6
  br i1 %r5, label %if_t_1, label %if_e_2
if_t_1:
  %r7 = sub i64 0, 1
  ret i64 %r7
if_e_2:
  br label %if_x_3
if_x_3:
  %r8 = load i64, ptr %r6
  %r9 = load ptr, ptr %r1
  %r10 = load i64, ptr %r2
  %r11 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r9, i64 %r10)
  store i64 %r11, ptr %r12
  %r13 = load ptr, ptr %r1
  %r14 = load i64, ptr %r12
  %r15 = getelementptr inbounds i8, ptr %r13, i64 %r14
  %r16 = load i8, ptr %r15
  %r17 = zext i8 %r16 to i64
  store i64 %r17, ptr %r18
  %r19 = load i64, ptr %r18
  %r20 = icmp eq i64 %r19, 0
  store i64 0, ptr %r21
  br i1 %r20, label %if_t_4, label %if_e_5
if_t_4:
  %r22 = sub i64 0, 1
  ret i64 %r22
if_e_5:
  br label %if_x_6
if_x_6:
  %r23 = load i64, ptr %r21
  %r24 = load i64, ptr %r18
  %r25 = icmp eq i64 %r24, 34
  store i64 0, ptr %r26
  br i1 %r25, label %if_t_7, label %if_e_8
if_t_7:
  %r27 = load ptr, ptr %r1
  %r28 = load i64, ptr %r12
  %r29 = call i64 @bs_fn_runtime_bs_json_bs_json_validate_str(ptr %r27, i64 %r28)
  ret i64 %r29
if_e_8:
  br label %if_x_9
if_x_9:
  %r30 = load i64, ptr %r26
  %r31 = load i64, ptr %r18
  %r32 = icmp eq i64 %r31, 123
  store i64 0, ptr %r33
  br i1 %r32, label %if_t_10, label %if_e_11
if_t_10:
  %r34 = load ptr, ptr %r1
  %r35 = load i64, ptr %r12
  %r36 = add i64 %r35, 1
  %r37 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r34, i64 %r36)
  store i64 %r37, ptr %r12
  %r38 = load ptr, ptr %r1
  %r39 = load i64, ptr %r12
  %r40 = getelementptr inbounds i8, ptr %r38, i64 %r39
  %r41 = load i8, ptr %r40
  %r42 = zext i8 %r41 to i64
  %r43 = icmp eq i64 %r42, 125
  store i64 0, ptr %r44
  br i1 %r43, label %if_t_13, label %if_e_14
if_t_13:
  %r45 = load i64, ptr %r12
  %r46 = add i64 %r45, 1
  ret i64 %r46
if_e_14:
  br label %if_x_15
if_x_15:
  %r47 = load i64, ptr %r44
  br label %w_c_16
w_c_16:
  %r48 = load ptr, ptr %r1
  %r49 = load i64, ptr %r12
  %r50 = getelementptr inbounds i8, ptr %r48, i64 %r49
  %r51 = load i8, ptr %r50
  %r52 = zext i8 %r51 to i64
  %r53 = icmp ne i64 %r52, 0
  br i1 %r53, label %w_b_17, label %w_e_18
w_b_17:
  %r54 = load ptr, ptr %r1
  %r55 = load i64, ptr %r12
  %r56 = call i64 @bs_fn_runtime_bs_json_bs_json_validate_str(ptr %r54, i64 %r55)
  store i64 %r56, ptr %r12
  %r57 = load i64, ptr %r12
  %r58 = icmp slt i64 %r57, 0
  store i64 0, ptr %r59
  br i1 %r58, label %if_t_19, label %if_e_20
if_t_19:
  %r60 = sub i64 0, 1
  ret i64 %r60
if_e_20:
  br label %if_x_21
if_x_21:
  %r61 = load i64, ptr %r59
  %r62 = load ptr, ptr %r1
  %r63 = load i64, ptr %r12
  %r64 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r62, i64 %r63)
  store i64 %r64, ptr %r12
  %r65 = load ptr, ptr %r1
  %r66 = load i64, ptr %r12
  %r67 = getelementptr inbounds i8, ptr %r65, i64 %r66
  %r68 = load i8, ptr %r67
  %r69 = zext i8 %r68 to i64
  %r70 = icmp ne i64 %r69, 58
  store i64 0, ptr %r71
  br i1 %r70, label %if_t_22, label %if_e_23
if_t_22:
  %r72 = sub i64 0, 1
  ret i64 %r72
if_e_23:
  br label %if_x_24
if_x_24:
  %r73 = load i64, ptr %r71
  %r74 = load ptr, ptr %r1
  %r75 = load i64, ptr %r12
  %r76 = add i64 %r75, 1
  %r77 = load i64, ptr %r3
  %r78 = add i64 %r77, 1
  %r79 = call i64 @bs_fn_runtime_bs_json_bs_json_validate_val(ptr %r74, i64 %r76, i64 %r78)
  store i64 %r79, ptr %r12
  %r80 = load i64, ptr %r12
  %r81 = icmp slt i64 %r80, 0
  store i64 0, ptr %r82
  br i1 %r81, label %if_t_25, label %if_e_26
if_t_25:
  %r83 = sub i64 0, 1
  ret i64 %r83
if_e_26:
  br label %if_x_27
if_x_27:
  %r84 = load i64, ptr %r82
  %r85 = load ptr, ptr %r1
  %r86 = load i64, ptr %r12
  %r87 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r85, i64 %r86)
  store i64 %r87, ptr %r12
  %r88 = load ptr, ptr %r1
  %r89 = load i64, ptr %r12
  %r90 = getelementptr inbounds i8, ptr %r88, i64 %r89
  %r91 = load i8, ptr %r90
  %r92 = zext i8 %r91 to i64
  store i64 %r92, ptr %r93
  %r94 = load i64, ptr %r93
  %r95 = icmp eq i64 %r94, 125
  store i64 0, ptr %r96
  br i1 %r95, label %if_t_28, label %if_e_29
if_t_28:
  %r97 = load i64, ptr %r12
  %r98 = add i64 %r97, 1
  ret i64 %r98
if_e_29:
  br label %if_x_30
if_x_30:
  %r99 = load i64, ptr %r96
  %r100 = load i64, ptr %r93
  %r101 = icmp ne i64 %r100, 44
  store i64 0, ptr %r102
  br i1 %r101, label %if_t_31, label %if_e_32
if_t_31:
  %r103 = sub i64 0, 1
  ret i64 %r103
if_e_32:
  br label %if_x_33
if_x_33:
  %r104 = load i64, ptr %r102
  %r105 = load ptr, ptr %r1
  %r106 = load i64, ptr %r12
  %r107 = add i64 %r106, 1
  %r108 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r105, i64 %r107)
  store i64 %r108, ptr %r12
  br label %w_c_16
w_e_18:
  %r109 = sub i64 0, 1
  ret i64 %r109
if_e_11:
  br label %if_x_12
if_x_12:
  %r110 = load i64, ptr %r33
  %r111 = load i64, ptr %r18
  %r112 = icmp eq i64 %r111, 91
  store i64 0, ptr %r113
  br i1 %r112, label %if_t_34, label %if_e_35
if_t_34:
  %r114 = load ptr, ptr %r1
  %r115 = load i64, ptr %r12
  %r116 = add i64 %r115, 1
  %r117 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r114, i64 %r116)
  store i64 %r117, ptr %r12
  %r118 = load ptr, ptr %r1
  %r119 = load i64, ptr %r12
  %r120 = getelementptr inbounds i8, ptr %r118, i64 %r119
  %r121 = load i8, ptr %r120
  %r122 = zext i8 %r121 to i64
  %r123 = icmp eq i64 %r122, 93
  store i64 0, ptr %r124
  br i1 %r123, label %if_t_37, label %if_e_38
if_t_37:
  %r125 = load i64, ptr %r12
  %r126 = add i64 %r125, 1
  ret i64 %r126
if_e_38:
  br label %if_x_39
if_x_39:
  %r127 = load i64, ptr %r124
  br label %w_c_40
w_c_40:
  %r128 = load ptr, ptr %r1
  %r129 = load i64, ptr %r12
  %r130 = getelementptr inbounds i8, ptr %r128, i64 %r129
  %r131 = load i8, ptr %r130
  %r132 = zext i8 %r131 to i64
  %r133 = icmp ne i64 %r132, 0
  br i1 %r133, label %w_b_41, label %w_e_42
w_b_41:
  %r134 = load ptr, ptr %r1
  %r135 = load i64, ptr %r12
  %r136 = load i64, ptr %r3
  %r137 = add i64 %r136, 1
  %r138 = call i64 @bs_fn_runtime_bs_json_bs_json_validate_val(ptr %r134, i64 %r135, i64 %r137)
  store i64 %r138, ptr %r12
  %r139 = load i64, ptr %r12
  %r140 = icmp slt i64 %r139, 0
  store i64 0, ptr %r141
  br i1 %r140, label %if_t_43, label %if_e_44
if_t_43:
  %r142 = sub i64 0, 1
  ret i64 %r142
if_e_44:
  br label %if_x_45
if_x_45:
  %r143 = load i64, ptr %r141
  %r144 = load ptr, ptr %r1
  %r145 = load i64, ptr %r12
  %r146 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r144, i64 %r145)
  store i64 %r146, ptr %r12
  %r147 = load ptr, ptr %r1
  %r148 = load i64, ptr %r12
  %r149 = getelementptr inbounds i8, ptr %r147, i64 %r148
  %r150 = load i8, ptr %r149
  %r151 = zext i8 %r150 to i64
  store i64 %r151, ptr %r152
  %r153 = load i64, ptr %r152
  %r154 = icmp eq i64 %r153, 93
  store i64 0, ptr %r155
  br i1 %r154, label %if_t_46, label %if_e_47
if_t_46:
  %r156 = load i64, ptr %r12
  %r157 = add i64 %r156, 1
  ret i64 %r157
if_e_47:
  br label %if_x_48
if_x_48:
  %r158 = load i64, ptr %r155
  %r159 = load i64, ptr %r152
  %r160 = icmp ne i64 %r159, 44
  store i64 0, ptr %r161
  br i1 %r160, label %if_t_49, label %if_e_50
if_t_49:
  %r162 = sub i64 0, 1
  ret i64 %r162
if_e_50:
  br label %if_x_51
if_x_51:
  %r163 = load i64, ptr %r161
  %r164 = load ptr, ptr %r1
  %r165 = load i64, ptr %r12
  %r166 = add i64 %r165, 1
  %r167 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r164, i64 %r166)
  store i64 %r167, ptr %r12
  br label %w_c_40
w_e_42:
  %r168 = sub i64 0, 1
  ret i64 %r168
if_e_35:
  br label %if_x_36
if_x_36:
  %r169 = load i64, ptr %r113
  %r170 = load ptr, ptr %r1
  %r171 = load i64, ptr %r12
  %r172 = call i1 @bs_fn_runtime_bs_json_bs_match_lit4(ptr %r170, i64 %r171, i64 116, i64 114, i64 117, i64 101)
  store i64 0, ptr %r173
  br i1 %r172, label %if_t_52, label %if_e_53
if_t_52:
  %r174 = load i64, ptr %r12
  %r175 = add i64 %r174, 4
  ret i64 %r175
if_e_53:
  br label %if_x_54
if_x_54:
  %r176 = load i64, ptr %r173
  %r177 = load ptr, ptr %r1
  %r178 = load i64, ptr %r12
  %r179 = call i1 @bs_fn_runtime_bs_json_bs_match_lit5(ptr %r177, i64 %r178, i64 102, i64 97, i64 108, i64 115, i64 101)
  store i64 0, ptr %r180
  br i1 %r179, label %if_t_55, label %if_e_56
if_t_55:
  %r181 = load i64, ptr %r12
  %r182 = add i64 %r181, 5
  ret i64 %r182
if_e_56:
  br label %if_x_57
if_x_57:
  %r183 = load i64, ptr %r180
  %r184 = load ptr, ptr %r1
  %r185 = load i64, ptr %r12
  %r186 = call i1 @bs_fn_runtime_bs_json_bs_match_lit4(ptr %r184, i64 %r185, i64 110, i64 117, i64 108, i64 108)
  store i64 0, ptr %r187
  br i1 %r186, label %if_t_58, label %if_e_59
if_t_58:
  %r188 = load i64, ptr %r12
  %r189 = add i64 %r188, 4
  ret i64 %r189
if_e_59:
  br label %if_x_60
if_x_60:
  %r190 = load i64, ptr %r187
  %r192 = load i64, ptr %r18
  %r193 = icmp eq i64 %r192, 45
  store i1 %r193, ptr %r191
  br i1 %r193, label %sc_end_62, label %sc_rhs_61
sc_rhs_61:
  %r194 = load i64, ptr %r18
  %r195 = call i1 @bs_fn_runtime_bs_json_bs_is_digit(i64 %r194)
  store i1 %r195, ptr %r191
  br label %sc_end_62
sc_end_62:
  %r196 = load i1, ptr %r191
  store i64 0, ptr %r197
  br i1 %r196, label %if_t_63, label %if_e_64
if_t_63:
  %r198 = load i64, ptr %r18
  %r199 = icmp eq i64 %r198, 45
  store i64 0, ptr %r200
  br i1 %r199, label %if_t_66, label %if_e_67
if_t_66:
  %r201 = load i64, ptr %r12
  %r202 = add i64 %r201, 1
  store i64 %r202, ptr %r12
  store i64 0, ptr %r200
  br label %if_x_68
if_e_67:
  br label %if_x_68
if_x_68:
  %r203 = load i64, ptr %r200
  %r204 = load ptr, ptr %r1
  %r205 = load i64, ptr %r12
  %r206 = getelementptr inbounds i8, ptr %r204, i64 %r205
  %r207 = load i8, ptr %r206
  %r208 = zext i8 %r207 to i64
  %r209 = call i1 @bs_fn_runtime_bs_json_bs_is_digit(i64 %r208)
  %r211 = xor i1 %r209, true
  store i64 0, ptr %r212
  br i1 %r211, label %if_t_69, label %if_e_70
if_t_69:
  %r213 = sub i64 0, 1
  ret i64 %r213
if_e_70:
  br label %if_x_71
if_x_71:
  %r214 = load i64, ptr %r212
  br label %w_c_72
w_c_72:
  %r215 = load ptr, ptr %r1
  %r216 = load i64, ptr %r12
  %r217 = getelementptr inbounds i8, ptr %r215, i64 %r216
  %r218 = load i8, ptr %r217
  %r219 = zext i8 %r218 to i64
  %r220 = call i1 @bs_fn_runtime_bs_json_bs_is_digit(i64 %r219)
  br i1 %r220, label %w_b_73, label %w_e_74
w_b_73:
  %r221 = load i64, ptr %r12
  %r222 = add i64 %r221, 1
  store i64 %r222, ptr %r12
  br label %w_c_72
w_e_74:
  %r223 = load ptr, ptr %r1
  %r224 = load i64, ptr %r12
  %r225 = getelementptr inbounds i8, ptr %r223, i64 %r224
  %r226 = load i8, ptr %r225
  %r227 = zext i8 %r226 to i64
  %r228 = icmp eq i64 %r227, 46
  store i64 0, ptr %r229
  br i1 %r228, label %if_t_75, label %if_e_76
if_t_75:
  %r230 = load i64, ptr %r12
  %r231 = add i64 %r230, 1
  store i64 %r231, ptr %r12
  %r232 = load ptr, ptr %r1
  %r233 = load i64, ptr %r12
  %r234 = getelementptr inbounds i8, ptr %r232, i64 %r233
  %r235 = load i8, ptr %r234
  %r236 = zext i8 %r235 to i64
  %r237 = call i1 @bs_fn_runtime_bs_json_bs_is_digit(i64 %r236)
  %r239 = xor i1 %r237, true
  store i64 0, ptr %r240
  br i1 %r239, label %if_t_78, label %if_e_79
if_t_78:
  %r241 = sub i64 0, 1
  ret i64 %r241
if_e_79:
  br label %if_x_80
if_x_80:
  %r242 = load i64, ptr %r240
  br label %w_c_81
w_c_81:
  %r243 = load ptr, ptr %r1
  %r244 = load i64, ptr %r12
  %r245 = getelementptr inbounds i8, ptr %r243, i64 %r244
  %r246 = load i8, ptr %r245
  %r247 = zext i8 %r246 to i64
  %r248 = call i1 @bs_fn_runtime_bs_json_bs_is_digit(i64 %r247)
  br i1 %r248, label %w_b_82, label %w_e_83
w_b_82:
  %r249 = load i64, ptr %r12
  %r250 = add i64 %r249, 1
  store i64 %r250, ptr %r12
  br label %w_c_81
w_e_83:
  store i64 0, ptr %r229
  br label %if_x_77
if_e_76:
  br label %if_x_77
if_x_77:
  %r251 = load i64, ptr %r229
  %r252 = load ptr, ptr %r1
  %r253 = load i64, ptr %r12
  %r254 = getelementptr inbounds i8, ptr %r252, i64 %r253
  %r255 = load i8, ptr %r254
  %r256 = zext i8 %r255 to i64
  store i64 %r256, ptr %r257
  %r259 = load i64, ptr %r257
  %r260 = icmp eq i64 %r259, 101
  store i1 %r260, ptr %r258
  br i1 %r260, label %sc_end_85, label %sc_rhs_84
sc_rhs_84:
  %r261 = load i64, ptr %r257
  %r262 = icmp eq i64 %r261, 69
  store i1 %r262, ptr %r258
  br label %sc_end_85
sc_end_85:
  %r263 = load i1, ptr %r258
  store i64 0, ptr %r264
  br i1 %r263, label %if_t_86, label %if_e_87
if_t_86:
  %r265 = load i64, ptr %r12
  %r266 = add i64 %r265, 1
  store i64 %r266, ptr %r12
  %r267 = load ptr, ptr %r1
  %r268 = load i64, ptr %r12
  %r269 = getelementptr inbounds i8, ptr %r267, i64 %r268
  %r270 = load i8, ptr %r269
  %r271 = zext i8 %r270 to i64
  store i64 %r271, ptr %r272
  %r274 = load i64, ptr %r272
  %r275 = icmp eq i64 %r274, 43
  store i1 %r275, ptr %r273
  br i1 %r275, label %sc_end_90, label %sc_rhs_89
sc_rhs_89:
  %r276 = load i64, ptr %r272
  %r277 = icmp eq i64 %r276, 45
  store i1 %r277, ptr %r273
  br label %sc_end_90
sc_end_90:
  %r278 = load i1, ptr %r273
  store i64 0, ptr %r279
  br i1 %r278, label %if_t_91, label %if_e_92
if_t_91:
  %r280 = load i64, ptr %r12
  %r281 = add i64 %r280, 1
  store i64 %r281, ptr %r12
  store i64 0, ptr %r279
  br label %if_x_93
if_e_92:
  br label %if_x_93
if_x_93:
  %r282 = load i64, ptr %r279
  %r283 = load ptr, ptr %r1
  %r284 = load i64, ptr %r12
  %r285 = getelementptr inbounds i8, ptr %r283, i64 %r284
  %r286 = load i8, ptr %r285
  %r287 = zext i8 %r286 to i64
  %r288 = call i1 @bs_fn_runtime_bs_json_bs_is_digit(i64 %r287)
  %r290 = xor i1 %r288, true
  store i64 0, ptr %r291
  br i1 %r290, label %if_t_94, label %if_e_95
if_t_94:
  %r292 = sub i64 0, 1
  ret i64 %r292
if_e_95:
  br label %if_x_96
if_x_96:
  %r293 = load i64, ptr %r291
  br label %w_c_97
w_c_97:
  %r294 = load ptr, ptr %r1
  %r295 = load i64, ptr %r12
  %r296 = getelementptr inbounds i8, ptr %r294, i64 %r295
  %r297 = load i8, ptr %r296
  %r298 = zext i8 %r297 to i64
  %r299 = call i1 @bs_fn_runtime_bs_json_bs_is_digit(i64 %r298)
  br i1 %r299, label %w_b_98, label %w_e_99
w_b_98:
  %r300 = load i64, ptr %r12
  %r301 = add i64 %r300, 1
  store i64 %r301, ptr %r12
  br label %w_c_97
w_e_99:
  store i64 0, ptr %r264
  br label %if_x_88
if_e_87:
  br label %if_x_88
if_x_88:
  %r302 = load i64, ptr %r264
  %r303 = load i64, ptr %r12
  ret i64 %r303
if_e_64:
  br label %if_x_65
if_x_65:
  %r304 = load i64, ptr %r197
  %r305 = sub i64 0, 1
  ret i64 %r305
}

define i8 @bs_json_is_valid(ptr %arg_raw_s) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r10 = alloca ptr
  %r13 = alloca i64
  %r16 = alloca i64
  %r23 = alloca i64
  %r30 = alloca i64
  store ptr %arg_raw_s, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = trunc i64 0 to i8
  ret i8 %r5
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r4
  %r7 = trunc i64 %r6 to i8
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 16
  store ptr %r9, ptr %r10
  %r11 = load ptr, ptr %r10
  %r12 = call i64 @bs_fn_runtime_bs_json_bs_json_validate_val(ptr %r11, i64 0, i64 0)
  store i64 %r12, ptr %r13
  %r14 = load i64, ptr %r13
  %r15 = icmp slt i64 %r14, 0
  store i64 0, ptr %r16
  br i1 %r15, label %if_t_4, label %if_e_5
if_t_4:
  %r17 = trunc i64 0 to i8
  ret i8 %r17
if_e_5:
  br label %if_x_6
if_x_6:
  %r18 = load i64, ptr %r16
  %r19 = trunc i64 %r18 to i8
  %r20 = load ptr, ptr %r10
  %r21 = load i64, ptr %r13
  %r22 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r20, i64 %r21)
  store i64 %r22, ptr %r23
  %r24 = load ptr, ptr %r10
  %r25 = load i64, ptr %r23
  %r26 = getelementptr inbounds i8, ptr %r24, i64 %r25
  %r27 = load i8, ptr %r26
  %r28 = zext i8 %r27 to i64
  %r29 = icmp eq i64 %r28, 0
  store i64 0, ptr %r30
  br i1 %r29, label %if_t_7, label %if_e_8
if_t_7:
  store i64 1, ptr %r30
  br label %if_x_9
if_e_8:
  store i64 0, ptr %r30
  br label %if_x_9
if_x_9:
  %r31 = load i64, ptr %r30
  %r32 = trunc i64 %r31 to i8
  ret i8 %r32
}

define ptr @bs_json_get_str(ptr %arg_raw_s, ptr %arg_key_s) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r9 = alloca i64
  %r15 = alloca ptr
  %r24 = alloca i64
  %r25 = alloca i1
  %r35 = alloca i64
  %r42 = alloca i64
  %r47 = alloca i64
  %r54 = alloca i64
  %r58 = alloca ptr
  %r61 = alloca i64
  %r65 = alloca i64
  %r68 = alloca i64
  %r73 = alloca i64
  %r82 = alloca i64
  %r83 = alloca i1
  %r91 = alloca i64
  %r99 = alloca i64
  %r102 = alloca i64
  %r109 = alloca i64
  %r116 = alloca i64
  %r123 = alloca i64
  %r130 = alloca i64
  %r137 = alloca i64
  %r170 = alloca ptr
  %r173 = alloca ptr
  store ptr %arg_raw_s, ptr %r1
  store ptr %arg_key_s, ptr %r2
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
  %r10 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r10
if_e_4:
  br label %if_x_5
if_x_5:
  %r11 = load i64, ptr %r9
  %r12 = inttoptr i64 %r11 to ptr
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 16
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r15
  %r17 = load ptr, ptr %r2
  %r18 = getelementptr inbounds i8, ptr %r17, i64 16
  %r19 = load ptr, ptr %r2
  %r20 = getelementptr inbounds i8, ptr %r19, i64 12
  %r21 = load i32, ptr %r20
  %r22 = sext i32 %r21 to i64
  %r23 = call i64 @bs_fn_runtime_bs_json_bs_json_lookup_path(ptr %r16, ptr %r18, i64 %r22)
  store i64 %r23, ptr %r24
  %r26 = load i64, ptr %r24
  %r27 = icmp slt i64 %r26, 0
  store i1 %r27, ptr %r25
  br i1 %r27, label %sc_end_7, label %sc_rhs_6
sc_rhs_6:
  %r28 = load ptr, ptr %r15
  %r29 = load i64, ptr %r24
  %r30 = getelementptr inbounds i8, ptr %r28, i64 %r29
  %r31 = load i8, ptr %r30
  %r32 = zext i8 %r31 to i64
  %r33 = icmp ne i64 %r32, 34
  store i1 %r33, ptr %r25
  br label %sc_end_7
sc_end_7:
  %r34 = load i1, ptr %r25
  store i64 0, ptr %r35
  br i1 %r34, label %if_t_8, label %if_e_9
if_t_8:
  %r36 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r36
if_e_9:
  br label %if_x_10
if_x_10:
  %r37 = load i64, ptr %r35
  %r38 = inttoptr i64 %r37 to ptr
  %r39 = load ptr, ptr %r15
  %r40 = load i64, ptr %r24
  %r41 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_str(ptr %r39, i64 %r40)
  store i64 %r41, ptr %r42
  %r43 = load i64, ptr %r42
  %r44 = load i64, ptr %r24
  %r45 = add i64 %r44, 1
  %r46 = icmp sgt i64 %r43, %r45
  store i64 0, ptr %r47
  br i1 %r46, label %if_t_11, label %if_e_12
if_t_11:
  %r48 = load i64, ptr %r42
  %r49 = sub i64 %r48, 1
  %r50 = load i64, ptr %r24
  %r51 = add i64 %r50, 1
  %r52 = sub i64 %r49, %r51
  store i64 %r52, ptr %r47
  br label %if_x_13
if_e_12:
  store i64 0, ptr %r47
  br label %if_x_13
if_x_13:
  %r53 = load i64, ptr %r47
  store i64 %r53, ptr %r54
  %r55 = load i64, ptr %r54
  %r56 = add i64 %r55, 1
  %r57 = call ptr @malloc(i64 %r56)
  store ptr %r57, ptr %r58
  %r59 = load ptr, ptr %r58
  %r60 = icmp eq ptr %r59, null
  store i64 0, ptr %r61
  br i1 %r60, label %if_t_14, label %if_e_15
if_t_14:
  %r62 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r62
if_e_15:
  br label %if_x_16
if_x_16:
  %r63 = load i64, ptr %r61
  %r64 = inttoptr i64 %r63 to ptr
  store i64 0, ptr %r65
  %r66 = load i64, ptr %r24
  %r67 = add i64 %r66, 1
  store i64 %r67, ptr %r68
  %r69 = load i64, ptr %r24
  %r70 = add i64 %r69, 1
  %r71 = load i64, ptr %r54
  %r72 = add i64 %r70, %r71
  store i64 %r72, ptr %r73
  br label %w_c_17
w_c_17:
  %r74 = load i64, ptr %r68
  %r75 = load i64, ptr %r73
  %r76 = icmp slt i64 %r74, %r75
  br i1 %r76, label %w_b_18, label %w_e_19
w_b_18:
  %r77 = load ptr, ptr %r15
  %r78 = load i64, ptr %r68
  %r79 = getelementptr inbounds i8, ptr %r77, i64 %r78
  %r80 = load i8, ptr %r79
  %r81 = zext i8 %r80 to i64
  store i64 %r81, ptr %r82
  %r84 = load i64, ptr %r82
  %r85 = icmp eq i64 %r84, 92
  store i1 %r85, ptr %r83
  br i1 %r85, label %sc_rhs_20, label %sc_end_21
sc_rhs_20:
  %r86 = load i64, ptr %r68
  %r87 = add i64 %r86, 1
  %r88 = load i64, ptr %r73
  %r89 = icmp slt i64 %r87, %r88
  store i1 %r89, ptr %r83
  br label %sc_end_21
sc_end_21:
  %r90 = load i1, ptr %r83
  store i64 0, ptr %r91
  br i1 %r90, label %if_t_22, label %if_e_23
if_t_22:
  %r92 = load i64, ptr %r68
  %r93 = add i64 %r92, 1
  store i64 %r93, ptr %r68
  %r94 = load ptr, ptr %r15
  %r95 = load i64, ptr %r68
  %r96 = getelementptr inbounds i8, ptr %r94, i64 %r95
  %r97 = load i8, ptr %r96
  %r98 = zext i8 %r97 to i64
  store i64 %r98, ptr %r99
  %r100 = load i64, ptr %r99
  %r101 = icmp eq i64 %r100, 110
  store i64 0, ptr %r102
  br i1 %r101, label %if_t_25, label %if_e_26
if_t_25:
  %r103 = load ptr, ptr %r58
  %r104 = load i64, ptr %r65
  %r105 = getelementptr inbounds i8, ptr %r103, i64 %r104
  %r106 = trunc i64 10 to i8
  store i8 %r106, ptr %r105
  store i64 0, ptr %r102
  br label %if_x_27
if_e_26:
  %r107 = load i64, ptr %r99
  %r108 = icmp eq i64 %r107, 114
  store i64 0, ptr %r109
  br i1 %r108, label %if_t_28, label %if_e_29
if_t_28:
  %r110 = load ptr, ptr %r58
  %r111 = load i64, ptr %r65
  %r112 = getelementptr inbounds i8, ptr %r110, i64 %r111
  %r113 = trunc i64 13 to i8
  store i8 %r113, ptr %r112
  store i64 0, ptr %r109
  br label %if_x_30
if_e_29:
  %r114 = load i64, ptr %r99
  %r115 = icmp eq i64 %r114, 116
  store i64 0, ptr %r116
  br i1 %r115, label %if_t_31, label %if_e_32
if_t_31:
  %r117 = load ptr, ptr %r58
  %r118 = load i64, ptr %r65
  %r119 = getelementptr inbounds i8, ptr %r117, i64 %r118
  %r120 = trunc i64 9 to i8
  store i8 %r120, ptr %r119
  store i64 0, ptr %r116
  br label %if_x_33
if_e_32:
  %r121 = load i64, ptr %r99
  %r122 = icmp eq i64 %r121, 34
  store i64 0, ptr %r123
  br i1 %r122, label %if_t_34, label %if_e_35
if_t_34:
  %r124 = load ptr, ptr %r58
  %r125 = load i64, ptr %r65
  %r126 = getelementptr inbounds i8, ptr %r124, i64 %r125
  %r127 = trunc i64 34 to i8
  store i8 %r127, ptr %r126
  store i64 0, ptr %r123
  br label %if_x_36
if_e_35:
  %r128 = load i64, ptr %r99
  %r129 = icmp eq i64 %r128, 92
  store i64 0, ptr %r130
  br i1 %r129, label %if_t_37, label %if_e_38
if_t_37:
  %r131 = load ptr, ptr %r58
  %r132 = load i64, ptr %r65
  %r133 = getelementptr inbounds i8, ptr %r131, i64 %r132
  %r134 = trunc i64 92 to i8
  store i8 %r134, ptr %r133
  store i64 0, ptr %r130
  br label %if_x_39
if_e_38:
  %r135 = load i64, ptr %r99
  %r136 = icmp eq i64 %r135, 47
  store i64 0, ptr %r137
  br i1 %r136, label %if_t_40, label %if_e_41
if_t_40:
  %r138 = load ptr, ptr %r58
  %r139 = load i64, ptr %r65
  %r140 = getelementptr inbounds i8, ptr %r138, i64 %r139
  %r141 = trunc i64 47 to i8
  store i8 %r141, ptr %r140
  store i64 0, ptr %r137
  br label %if_x_42
if_e_41:
  %r142 = load ptr, ptr %r58
  %r143 = load i64, ptr %r65
  %r144 = getelementptr inbounds i8, ptr %r142, i64 %r143
  %r145 = load i64, ptr %r99
  %r146 = trunc i64 %r145 to i8
  store i8 %r146, ptr %r144
  store i64 0, ptr %r137
  br label %if_x_42
if_x_42:
  %r147 = load i64, ptr %r137
  store i64 %r147, ptr %r130
  br label %if_x_39
if_x_39:
  %r148 = load i64, ptr %r130
  store i64 %r148, ptr %r123
  br label %if_x_36
if_x_36:
  %r149 = load i64, ptr %r123
  store i64 %r149, ptr %r116
  br label %if_x_33
if_x_33:
  %r150 = load i64, ptr %r116
  store i64 %r150, ptr %r109
  br label %if_x_30
if_x_30:
  %r151 = load i64, ptr %r109
  store i64 %r151, ptr %r102
  br label %if_x_27
if_x_27:
  %r152 = load i64, ptr %r102
  %r153 = load i64, ptr %r65
  %r154 = add i64 %r153, 1
  store i64 %r154, ptr %r65
  %r155 = load i64, ptr %r68
  %r156 = add i64 %r155, 1
  store i64 %r156, ptr %r68
  store i64 0, ptr %r91
  br label %if_x_24
if_e_23:
  %r157 = load ptr, ptr %r58
  %r158 = load i64, ptr %r65
  %r159 = getelementptr inbounds i8, ptr %r157, i64 %r158
  %r160 = load i64, ptr %r82
  %r161 = trunc i64 %r160 to i8
  store i8 %r161, ptr %r159
  %r162 = load i64, ptr %r65
  %r163 = add i64 %r162, 1
  store i64 %r163, ptr %r65
  %r164 = load i64, ptr %r68
  %r165 = add i64 %r164, 1
  store i64 %r165, ptr %r68
  store i64 0, ptr %r91
  br label %if_x_24
if_x_24:
  %r166 = load i64, ptr %r91
  br label %w_c_17
w_e_19:
  %r167 = load ptr, ptr %r58
  %r168 = load i64, ptr %r65
  %r169 = call ptr @bs_str_new(ptr %r167, i64 %r168)
  store ptr %r169, ptr %r170
  %r171 = load ptr, ptr %r58
  call void @free(ptr %r171)
  %r172 = call ptr @bs_enum_new(i64 1, i64 0)
  store ptr %r172, ptr %r173
  %r174 = load ptr, ptr %r173
  %r175 = getelementptr inbounds i8, ptr %r174, i64 24
  %r176 = load ptr, ptr %r170
  store ptr %r176, ptr %r175
  %r177 = load ptr, ptr %r173
  ret ptr %r177
}

define ptr @bs_json_get_int(ptr %arg_raw_s, ptr %arg_key_s) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r9 = alloca i64
  %r15 = alloca ptr
  %r24 = alloca i64
  %r27 = alloca i64
  %r36 = alloca i64
  %r37 = alloca i1
  %r45 = alloca i64
  %r50 = alloca i64
  %r51 = alloca i1
  %r54 = alloca i64
  %r58 = alloca i64
  %r77 = alloca i64
  %r82 = alloca i64
  store ptr %arg_raw_s, ptr %r1
  store ptr %arg_key_s, ptr %r2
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
  %r10 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r10
if_e_4:
  br label %if_x_5
if_x_5:
  %r11 = load i64, ptr %r9
  %r12 = inttoptr i64 %r11 to ptr
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 16
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r15
  %r17 = load ptr, ptr %r2
  %r18 = getelementptr inbounds i8, ptr %r17, i64 16
  %r19 = load ptr, ptr %r2
  %r20 = getelementptr inbounds i8, ptr %r19, i64 12
  %r21 = load i32, ptr %r20
  %r22 = sext i32 %r21 to i64
  %r23 = call i64 @bs_fn_runtime_bs_json_bs_json_lookup_path(ptr %r16, ptr %r18, i64 %r22)
  store i64 %r23, ptr %r24
  %r25 = load i64, ptr %r24
  %r26 = icmp slt i64 %r25, 0
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_6, label %if_e_7
if_t_6:
  %r28 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r28
if_e_7:
  br label %if_x_8
if_x_8:
  %r29 = load i64, ptr %r27
  %r30 = inttoptr i64 %r29 to ptr
  %r31 = load ptr, ptr %r15
  %r32 = load i64, ptr %r24
  %r33 = getelementptr inbounds i8, ptr %r31, i64 %r32
  %r34 = load i8, ptr %r33
  %r35 = zext i8 %r34 to i64
  store i64 %r35, ptr %r36
  %r38 = load i64, ptr %r36
  %r39 = call i1 @bs_fn_runtime_bs_json_bs_is_digit(i64 %r38)
  %r41 = xor i1 %r39, true
  store i1 %r41, ptr %r37
  br i1 %r41, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r42 = load i64, ptr %r36
  %r43 = icmp ne i64 %r42, 45
  store i1 %r43, ptr %r37
  br label %sc_end_10
sc_end_10:
  %r44 = load i1, ptr %r37
  store i64 0, ptr %r45
  br i1 %r44, label %if_t_11, label %if_e_12
if_t_11:
  %r46 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r46
if_e_12:
  br label %if_x_13
if_x_13:
  %r47 = load i64, ptr %r45
  %r48 = inttoptr i64 %r47 to ptr
  %r49 = load i64, ptr %r24
  store i64 %r49, ptr %r50
  store i1 false, ptr %r51
  %r52 = load i64, ptr %r36
  %r53 = icmp eq i64 %r52, 45
  store i64 0, ptr %r54
  br i1 %r53, label %if_t_14, label %if_e_15
if_t_14:
  store i1 true, ptr %r51
  %r55 = load i64, ptr %r50
  %r56 = add i64 %r55, 1
  store i64 %r56, ptr %r50
  store i64 0, ptr %r54
  br label %if_x_16
if_e_15:
  br label %if_x_16
if_x_16:
  %r57 = load i64, ptr %r54
  store i64 0, ptr %r58
  br label %w_c_17
w_c_17:
  %r59 = load ptr, ptr %r15
  %r60 = load i64, ptr %r50
  %r61 = getelementptr inbounds i8, ptr %r59, i64 %r60
  %r62 = load i8, ptr %r61
  %r63 = zext i8 %r62 to i64
  %r64 = call i1 @bs_fn_runtime_bs_json_bs_is_digit(i64 %r63)
  br i1 %r64, label %w_b_18, label %w_e_19
w_b_18:
  %r65 = load i64, ptr %r58
  %r66 = mul i64 %r65, 10
  %r67 = load ptr, ptr %r15
  %r68 = load i64, ptr %r50
  %r69 = getelementptr inbounds i8, ptr %r67, i64 %r68
  %r70 = load i8, ptr %r69
  %r71 = zext i8 %r70 to i64
  %r72 = sub i64 %r71, 48
  %r73 = add i64 %r66, %r72
  store i64 %r73, ptr %r58
  %r74 = load i64, ptr %r50
  %r75 = add i64 %r74, 1
  store i64 %r75, ptr %r50
  br label %w_c_17
w_e_19:
  %r76 = load i1, ptr %r51
  store i64 0, ptr %r77
  br i1 %r76, label %if_t_20, label %if_e_21
if_t_20:
  %r78 = load i64, ptr %r58
  %r79 = sub i64 0, %r78
  store i64 %r79, ptr %r77
  br label %if_x_22
if_e_21:
  %r80 = load i64, ptr %r58
  store i64 %r80, ptr %r77
  br label %if_x_22
if_x_22:
  %r81 = load i64, ptr %r77
  store i64 %r81, ptr %r82
  %r83 = load i64, ptr %r82
  %r84 = call ptr @bs_enum_new(i64 1, i64 %r83)
  ret ptr %r84
}

define ptr @bs_json_get_bool(ptr %arg_raw_s, ptr %arg_key_s) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r9 = alloca i64
  %r15 = alloca ptr
  %r24 = alloca i64
  %r27 = alloca i64
  %r34 = alloca i64
  %r41 = alloca i64
  store ptr %arg_raw_s, ptr %r1
  store ptr %arg_key_s, ptr %r2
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
  %r10 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r10
if_e_4:
  br label %if_x_5
if_x_5:
  %r11 = load i64, ptr %r9
  %r12 = inttoptr i64 %r11 to ptr
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 16
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r15
  %r17 = load ptr, ptr %r2
  %r18 = getelementptr inbounds i8, ptr %r17, i64 16
  %r19 = load ptr, ptr %r2
  %r20 = getelementptr inbounds i8, ptr %r19, i64 12
  %r21 = load i32, ptr %r20
  %r22 = sext i32 %r21 to i64
  %r23 = call i64 @bs_fn_runtime_bs_json_bs_json_lookup_path(ptr %r16, ptr %r18, i64 %r22)
  store i64 %r23, ptr %r24
  %r25 = load i64, ptr %r24
  %r26 = icmp slt i64 %r25, 0
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_6, label %if_e_7
if_t_6:
  %r28 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r28
if_e_7:
  br label %if_x_8
if_x_8:
  %r29 = load i64, ptr %r27
  %r30 = inttoptr i64 %r29 to ptr
  %r31 = load ptr, ptr %r15
  %r32 = load i64, ptr %r24
  %r33 = call i1 @bs_fn_runtime_bs_json_bs_match_lit4(ptr %r31, i64 %r32, i64 116, i64 114, i64 117, i64 101)
  store i64 0, ptr %r34
  br i1 %r33, label %if_t_9, label %if_e_10
if_t_9:
  %r35 = call ptr @bs_enum_new(i64 1, i64 1)
  ret ptr %r35
if_e_10:
  br label %if_x_11
if_x_11:
  %r36 = load i64, ptr %r34
  %r37 = inttoptr i64 %r36 to ptr
  %r38 = load ptr, ptr %r15
  %r39 = load i64, ptr %r24
  %r40 = call i1 @bs_fn_runtime_bs_json_bs_match_lit5(ptr %r38, i64 %r39, i64 102, i64 97, i64 108, i64 115, i64 101)
  store i64 0, ptr %r41
  br i1 %r40, label %if_t_12, label %if_e_13
if_t_12:
  %r42 = call ptr @bs_enum_new(i64 1, i64 0)
  ret ptr %r42
if_e_13:
  br label %if_x_14
if_x_14:
  %r43 = load i64, ptr %r41
  %r44 = inttoptr i64 %r43 to ptr
  %r45 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r45
}

define ptr @bs_json_get_list(ptr %arg_raw_s, ptr %arg_key_s) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r9 = alloca i64
  %r15 = alloca ptr
  %r20 = alloca i64
  %r23 = alloca i64
  %r32 = alloca i64
  %r33 = alloca i1
  %r43 = alloca i64
  %r51 = alloca i64
  %r53 = alloca ptr
  %r62 = alloca i64
  %r63 = alloca i1
  %r69 = alloca i64
  %r72 = alloca i64
  %r76 = alloca i64
  %r77 = alloca i1
  %r89 = alloca i64
  %r111 = alloca ptr
  %r113 = alloca ptr
  %r118 = alloca i64
  %r123 = alloca ptr
  %r134 = alloca i64
  %r139 = alloca ptr
  store ptr %arg_raw_s, ptr %r1
  store ptr %arg_key_s, ptr %r2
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
  %r10 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r10
if_e_4:
  br label %if_x_5
if_x_5:
  %r11 = load i64, ptr %r9
  %r12 = inttoptr i64 %r11 to ptr
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 16
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r2
  %r17 = getelementptr inbounds i8, ptr %r16, i64 12
  %r18 = load i32, ptr %r17
  %r19 = sext i32 %r18 to i64
  store i64 %r19, ptr %r20
  %r21 = load i64, ptr %r20
  %r22 = icmp eq i64 %r21, 0
  store i64 0, ptr %r23
  br i1 %r22, label %if_t_6, label %if_e_7
if_t_6:
  %r24 = load ptr, ptr %r15
  %r25 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r24, i64 0)
  store i64 %r25, ptr %r23
  br label %if_x_8
if_e_7:
  %r26 = load ptr, ptr %r15
  %r27 = load ptr, ptr %r2
  %r28 = getelementptr inbounds i8, ptr %r27, i64 16
  %r29 = load i64, ptr %r20
  %r30 = call i64 @bs_fn_runtime_bs_json_bs_json_lookup_path(ptr %r26, ptr %r28, i64 %r29)
  store i64 %r30, ptr %r23
  br label %if_x_8
if_x_8:
  %r31 = load i64, ptr %r23
  store i64 %r31, ptr %r32
  %r34 = load i64, ptr %r32
  %r35 = icmp slt i64 %r34, 0
  store i1 %r35, ptr %r33
  br i1 %r35, label %sc_end_10, label %sc_rhs_9
sc_rhs_9:
  %r36 = load ptr, ptr %r15
  %r37 = load i64, ptr %r32
  %r38 = getelementptr inbounds i8, ptr %r36, i64 %r37
  %r39 = load i8, ptr %r38
  %r40 = zext i8 %r39 to i64
  %r41 = icmp ne i64 %r40, 91
  store i1 %r41, ptr %r33
  br label %sc_end_10
sc_end_10:
  %r42 = load i1, ptr %r33
  store i64 0, ptr %r43
  br i1 %r42, label %if_t_11, label %if_e_12
if_t_11:
  %r44 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r44
if_e_12:
  br label %if_x_13
if_x_13:
  %r45 = load i64, ptr %r43
  %r46 = inttoptr i64 %r45 to ptr
  %r47 = load ptr, ptr %r15
  %r48 = load i64, ptr %r32
  %r49 = add i64 %r48, 1
  %r50 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r47, i64 %r49)
  store i64 %r50, ptr %r51
  %r52 = call ptr @bs_list_alloc(i64 0)
  store ptr %r52, ptr %r53
  br label %w_c_14
w_c_14:
  br i1 true, label %w_b_15, label %w_e_16
w_b_15:
  %r54 = load ptr, ptr %r15
  %r55 = load i64, ptr %r51
  %r56 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r54, i64 %r55)
  store i64 %r56, ptr %r51
  %r57 = load ptr, ptr %r15
  %r58 = load i64, ptr %r51
  %r59 = getelementptr inbounds i8, ptr %r57, i64 %r58
  %r60 = load i8, ptr %r59
  %r61 = zext i8 %r60 to i64
  store i64 %r61, ptr %r62
  %r64 = load i64, ptr %r62
  %r65 = icmp eq i64 %r64, 0
  store i1 %r65, ptr %r63
  br i1 %r65, label %sc_end_18, label %sc_rhs_17
sc_rhs_17:
  %r66 = load i64, ptr %r62
  %r67 = icmp eq i64 %r66, 93
  store i1 %r67, ptr %r63
  br label %sc_end_18
sc_end_18:
  %r68 = load i1, ptr %r63
  store i64 0, ptr %r69
  br i1 %r68, label %if_t_19, label %if_e_20
if_t_19:
  br label %w_e_16
if_e_20:
  br label %if_x_21
if_x_21:
  %r70 = load i64, ptr %r69
  %r71 = load i64, ptr %r51
  store i64 %r71, ptr %r72
  %r73 = load ptr, ptr %r15
  %r74 = load i64, ptr %r51
  %r75 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_val(ptr %r73, i64 %r74)
  store i64 %r75, ptr %r76
  %r78 = load ptr, ptr %r15
  %r79 = load i64, ptr %r72
  %r80 = getelementptr inbounds i8, ptr %r78, i64 %r79
  %r81 = load i8, ptr %r80
  %r82 = zext i8 %r81 to i64
  %r83 = icmp eq i64 %r82, 34
  store i1 %r83, ptr %r77
  br i1 %r83, label %sc_rhs_22, label %sc_end_23
sc_rhs_22:
  %r84 = load i64, ptr %r76
  %r85 = load i64, ptr %r72
  %r86 = add i64 %r85, 2
  %r87 = icmp sge i64 %r84, %r86
  store i1 %r87, ptr %r77
  br label %sc_end_23
sc_end_23:
  %r88 = load i1, ptr %r77
  store i64 0, ptr %r89
  br i1 %r88, label %if_t_24, label %if_e_25
if_t_24:
  %r90 = load ptr, ptr %r15
  %r91 = load i64, ptr %r72
  %r92 = add i64 %r91, 1
  %r93 = getelementptr inbounds i8, ptr %r90, i64 %r92
  %r94 = load i64, ptr %r76
  %r95 = sub i64 %r94, 1
  %r96 = load i64, ptr %r72
  %r97 = add i64 %r96, 1
  %r98 = sub i64 %r95, %r97
  %r99 = call ptr @bs_str_new(ptr %r93, i64 %r98)
  %r100 = ptrtoint ptr %r99 to i64
  store i64 %r100, ptr %r89
  br label %if_x_26
if_e_25:
  %r101 = load ptr, ptr %r15
  %r102 = load i64, ptr %r72
  %r103 = getelementptr inbounds i8, ptr %r101, i64 %r102
  %r104 = load i64, ptr %r76
  %r105 = load i64, ptr %r72
  %r106 = sub i64 %r104, %r105
  %r107 = call ptr @bs_str_new(ptr %r103, i64 %r106)
  %r108 = ptrtoint ptr %r107 to i64
  store i64 %r108, ptr %r89
  br label %if_x_26
if_x_26:
  %r109 = load i64, ptr %r89
  %r110 = inttoptr i64 %r109 to ptr
  store ptr %r110, ptr %r111
  %r112 = call ptr @malloc(i64 8)
  store ptr %r112, ptr %r113
  %r114 = load ptr, ptr %r113
  %r115 = load ptr, ptr %r111
  store ptr %r115, ptr %r114
  %r116 = load ptr, ptr %r113
  %r117 = load i64, ptr %r116
  store i64 %r117, ptr %r118
  %r119 = load ptr, ptr %r113
  call void @free(ptr %r119)
  %r120 = load ptr, ptr %r53
  %r121 = load i64, ptr %r118
  %r122 = call ptr @bs_list_push(ptr %r120, i64 %r121)
  store ptr %r122, ptr %r123
  %r124 = load ptr, ptr %r123
  store ptr %r124, ptr %r53
  %r125 = load ptr, ptr %r15
  %r126 = load i64, ptr %r76
  %r127 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_ws(ptr %r125, i64 %r126)
  store i64 %r127, ptr %r51
  %r128 = load ptr, ptr %r15
  %r129 = load i64, ptr %r51
  %r130 = getelementptr inbounds i8, ptr %r128, i64 %r129
  %r131 = load i8, ptr %r130
  %r132 = zext i8 %r131 to i64
  %r133 = icmp eq i64 %r132, 44
  store i64 0, ptr %r134
  br i1 %r133, label %if_t_27, label %if_e_28
if_t_27:
  %r135 = load i64, ptr %r51
  %r136 = add i64 %r135, 1
  store i64 %r136, ptr %r51
  store i64 0, ptr %r134
  br label %if_x_29
if_e_28:
  br label %if_x_29
if_x_29:
  %r137 = load i64, ptr %r134
  br label %w_c_14
w_e_16:
  %r138 = call ptr @bs_enum_new(i64 1, i64 0)
  store ptr %r138, ptr %r139
  %r140 = load ptr, ptr %r139
  %r141 = getelementptr inbounds i8, ptr %r140, i64 24
  %r142 = load ptr, ptr %r53
  store ptr %r142, ptr %r141
  %r143 = load ptr, ptr %r139
  ret ptr %r143
}

define ptr @bs_json_escape(ptr %arg_s_ptr) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r12 = alloca i64
  %r15 = alloca ptr
  %r19 = alloca i64
  %r22 = alloca ptr
  %r25 = alloca i64
  %r29 = alloca i64
  %r30 = alloca i64
  %r39 = alloca i64
  %r44 = alloca i64
  %r50 = alloca ptr
  %r53 = alloca i64
  %r59 = alloca i64
  %r73 = alloca i64
  %r87 = alloca i64
  %r101 = alloca i64
  %r115 = alloca i64
  %r144 = alloca ptr
  store ptr %arg_s_ptr, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r5
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r4
  %r7 = inttoptr i64 %r6 to ptr
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 12
  %r10 = load i32, ptr %r9
  %r11 = sext i32 %r10 to i64
  store i64 %r11, ptr %r12
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 16
  store ptr %r14, ptr %r15
  %r16 = load i64, ptr %r12
  %r17 = mul i64 %r16, 2
  %r18 = add i64 %r17, 16
  store i64 %r18, ptr %r19
  %r20 = load i64, ptr %r19
  %r21 = call ptr @malloc(i64 %r20)
  store ptr %r21, ptr %r22
  %r23 = load ptr, ptr %r22
  %r24 = icmp eq ptr %r23, null
  store i64 0, ptr %r25
  br i1 %r24, label %if_t_4, label %if_e_5
if_t_4:
  %r26 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r26
if_e_5:
  br label %if_x_6
if_x_6:
  %r27 = load i64, ptr %r25
  %r28 = inttoptr i64 %r27 to ptr
  store i64 0, ptr %r29
  store i64 0, ptr %r30
  br label %w_c_7
w_c_7:
  %r31 = load i64, ptr %r30
  %r32 = load i64, ptr %r12
  %r33 = icmp slt i64 %r31, %r32
  br i1 %r33, label %w_b_8, label %w_e_9
w_b_8:
  %r34 = load ptr, ptr %r15
  %r35 = load i64, ptr %r30
  %r36 = getelementptr inbounds i8, ptr %r34, i64 %r35
  %r37 = load i8, ptr %r36
  %r38 = zext i8 %r37 to i64
  store i64 %r38, ptr %r39
  %r40 = load i64, ptr %r29
  %r41 = add i64 %r40, 4
  %r42 = load i64, ptr %r19
  %r43 = icmp sgt i64 %r41, %r42
  store i64 0, ptr %r44
  br i1 %r43, label %if_t_10, label %if_e_11
if_t_10:
  %r45 = load i64, ptr %r19
  %r46 = mul i64 %r45, 2
  store i64 %r46, ptr %r19
  %r47 = load ptr, ptr %r22
  %r48 = load i64, ptr %r19
  %r49 = call ptr @realloc(ptr %r47, i64 %r48)
  store ptr %r49, ptr %r50
  %r51 = load ptr, ptr %r50
  %r52 = icmp eq ptr %r51, null
  store i64 0, ptr %r53
  br i1 %r52, label %if_t_13, label %if_e_14
if_t_13:
  br label %w_e_9
if_e_14:
  br label %if_x_15
if_x_15:
  %r54 = load i64, ptr %r53
  %r55 = load ptr, ptr %r50
  store ptr %r55, ptr %r22
  store i64 0, ptr %r44
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r56 = load i64, ptr %r44
  %r57 = load i64, ptr %r39
  %r58 = icmp eq i64 %r57, 92
  store i64 0, ptr %r59
  br i1 %r58, label %if_t_16, label %if_e_17
if_t_16:
  %r60 = load ptr, ptr %r22
  %r61 = load i64, ptr %r29
  %r62 = getelementptr inbounds i8, ptr %r60, i64 %r61
  %r63 = trunc i64 92 to i8
  store i8 %r63, ptr %r62
  %r64 = load ptr, ptr %r22
  %r65 = load i64, ptr %r29
  %r66 = add i64 %r65, 1
  %r67 = getelementptr inbounds i8, ptr %r64, i64 %r66
  %r68 = trunc i64 92 to i8
  store i8 %r68, ptr %r67
  %r69 = load i64, ptr %r29
  %r70 = add i64 %r69, 2
  store i64 %r70, ptr %r29
  store i64 0, ptr %r59
  br label %if_x_18
if_e_17:
  %r71 = load i64, ptr %r39
  %r72 = icmp eq i64 %r71, 34
  store i64 0, ptr %r73
  br i1 %r72, label %if_t_19, label %if_e_20
if_t_19:
  %r74 = load ptr, ptr %r22
  %r75 = load i64, ptr %r29
  %r76 = getelementptr inbounds i8, ptr %r74, i64 %r75
  %r77 = trunc i64 92 to i8
  store i8 %r77, ptr %r76
  %r78 = load ptr, ptr %r22
  %r79 = load i64, ptr %r29
  %r80 = add i64 %r79, 1
  %r81 = getelementptr inbounds i8, ptr %r78, i64 %r80
  %r82 = trunc i64 34 to i8
  store i8 %r82, ptr %r81
  %r83 = load i64, ptr %r29
  %r84 = add i64 %r83, 2
  store i64 %r84, ptr %r29
  store i64 0, ptr %r73
  br label %if_x_21
if_e_20:
  %r85 = load i64, ptr %r39
  %r86 = icmp eq i64 %r85, 10
  store i64 0, ptr %r87
  br i1 %r86, label %if_t_22, label %if_e_23
if_t_22:
  %r88 = load ptr, ptr %r22
  %r89 = load i64, ptr %r29
  %r90 = getelementptr inbounds i8, ptr %r88, i64 %r89
  %r91 = trunc i64 92 to i8
  store i8 %r91, ptr %r90
  %r92 = load ptr, ptr %r22
  %r93 = load i64, ptr %r29
  %r94 = add i64 %r93, 1
  %r95 = getelementptr inbounds i8, ptr %r92, i64 %r94
  %r96 = trunc i64 110 to i8
  store i8 %r96, ptr %r95
  %r97 = load i64, ptr %r29
  %r98 = add i64 %r97, 2
  store i64 %r98, ptr %r29
  store i64 0, ptr %r87
  br label %if_x_24
if_e_23:
  %r99 = load i64, ptr %r39
  %r100 = icmp eq i64 %r99, 13
  store i64 0, ptr %r101
  br i1 %r100, label %if_t_25, label %if_e_26
if_t_25:
  %r102 = load ptr, ptr %r22
  %r103 = load i64, ptr %r29
  %r104 = getelementptr inbounds i8, ptr %r102, i64 %r103
  %r105 = trunc i64 92 to i8
  store i8 %r105, ptr %r104
  %r106 = load ptr, ptr %r22
  %r107 = load i64, ptr %r29
  %r108 = add i64 %r107, 1
  %r109 = getelementptr inbounds i8, ptr %r106, i64 %r108
  %r110 = trunc i64 114 to i8
  store i8 %r110, ptr %r109
  %r111 = load i64, ptr %r29
  %r112 = add i64 %r111, 2
  store i64 %r112, ptr %r29
  store i64 0, ptr %r101
  br label %if_x_27
if_e_26:
  %r113 = load i64, ptr %r39
  %r114 = icmp eq i64 %r113, 9
  store i64 0, ptr %r115
  br i1 %r114, label %if_t_28, label %if_e_29
if_t_28:
  %r116 = load ptr, ptr %r22
  %r117 = load i64, ptr %r29
  %r118 = getelementptr inbounds i8, ptr %r116, i64 %r117
  %r119 = trunc i64 92 to i8
  store i8 %r119, ptr %r118
  %r120 = load ptr, ptr %r22
  %r121 = load i64, ptr %r29
  %r122 = add i64 %r121, 1
  %r123 = getelementptr inbounds i8, ptr %r120, i64 %r122
  %r124 = trunc i64 116 to i8
  store i8 %r124, ptr %r123
  %r125 = load i64, ptr %r29
  %r126 = add i64 %r125, 2
  store i64 %r126, ptr %r29
  store i64 0, ptr %r115
  br label %if_x_30
if_e_29:
  %r127 = load ptr, ptr %r22
  %r128 = load i64, ptr %r29
  %r129 = getelementptr inbounds i8, ptr %r127, i64 %r128
  %r130 = load i64, ptr %r39
  %r131 = trunc i64 %r130 to i8
  store i8 %r131, ptr %r129
  %r132 = load i64, ptr %r29
  %r133 = add i64 %r132, 1
  store i64 %r133, ptr %r29
  store i64 0, ptr %r115
  br label %if_x_30
if_x_30:
  %r134 = load i64, ptr %r115
  store i64 %r134, ptr %r101
  br label %if_x_27
if_x_27:
  %r135 = load i64, ptr %r101
  store i64 %r135, ptr %r87
  br label %if_x_24
if_x_24:
  %r136 = load i64, ptr %r87
  store i64 %r136, ptr %r73
  br label %if_x_21
if_x_21:
  %r137 = load i64, ptr %r73
  store i64 %r137, ptr %r59
  br label %if_x_18
if_x_18:
  %r138 = load i64, ptr %r59
  %r139 = load i64, ptr %r30
  %r140 = add i64 %r139, 1
  store i64 %r140, ptr %r30
  br label %w_c_7
w_e_9:
  %r141 = load ptr, ptr %r22
  %r142 = load i64, ptr %r29
  %r143 = call ptr @bs_str_new(ptr %r141, i64 %r142)
  store ptr %r143, ptr %r144
  %r145 = load ptr, ptr %r22
  call void @free(ptr %r145)
  %r146 = load ptr, ptr %r144
  ret ptr %r146
}

define ptr @bs_json_get_raw(ptr %arg_raw_s, ptr %arg_key_s) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r9 = alloca i64
  %r15 = alloca ptr
  %r24 = alloca i64
  %r27 = alloca i64
  %r34 = alloca i64
  %r41 = alloca i64
  %r49 = alloca ptr
  %r51 = alloca ptr
  store ptr %arg_raw_s, ptr %r1
  store ptr %arg_key_s, ptr %r2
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
  %r10 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r10
if_e_4:
  br label %if_x_5
if_x_5:
  %r11 = load i64, ptr %r9
  %r12 = inttoptr i64 %r11 to ptr
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 16
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r15
  %r17 = load ptr, ptr %r2
  %r18 = getelementptr inbounds i8, ptr %r17, i64 16
  %r19 = load ptr, ptr %r2
  %r20 = getelementptr inbounds i8, ptr %r19, i64 12
  %r21 = load i32, ptr %r20
  %r22 = sext i32 %r21 to i64
  %r23 = call i64 @bs_fn_runtime_bs_json_bs_json_lookup_path(ptr %r16, ptr %r18, i64 %r22)
  store i64 %r23, ptr %r24
  %r25 = load i64, ptr %r24
  %r26 = icmp slt i64 %r25, 0
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_6, label %if_e_7
if_t_6:
  %r28 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r28
if_e_7:
  br label %if_x_8
if_x_8:
  %r29 = load i64, ptr %r27
  %r30 = inttoptr i64 %r29 to ptr
  %r31 = load ptr, ptr %r15
  %r32 = load i64, ptr %r24
  %r33 = call i1 @bs_fn_runtime_bs_json_bs_match_lit4(ptr %r31, i64 %r32, i64 110, i64 117, i64 108, i64 108)
  store i64 0, ptr %r34
  br i1 %r33, label %if_t_9, label %if_e_10
if_t_9:
  %r35 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r35
if_e_10:
  br label %if_x_11
if_x_11:
  %r36 = load i64, ptr %r34
  %r37 = inttoptr i64 %r36 to ptr
  %r38 = load ptr, ptr %r15
  %r39 = load i64, ptr %r24
  %r40 = call i64 @bs_fn_runtime_bs_json_bs_json_skip_val(ptr %r38, i64 %r39)
  store i64 %r40, ptr %r41
  %r42 = load ptr, ptr %r15
  %r43 = load i64, ptr %r24
  %r44 = getelementptr inbounds i8, ptr %r42, i64 %r43
  %r45 = load i64, ptr %r41
  %r46 = load i64, ptr %r24
  %r47 = sub i64 %r45, %r46
  %r48 = call ptr @bs_str_new(ptr %r44, i64 %r47)
  store ptr %r48, ptr %r49
  %r50 = call ptr @bs_enum_new(i64 1, i64 0)
  store ptr %r50, ptr %r51
  %r52 = load ptr, ptr %r51
  %r53 = getelementptr inbounds i8, ptr %r52, i64 24
  %r54 = load ptr, ptr %r49
  store ptr %r54, ptr %r53
  %r55 = load ptr, ptr %r51
  ret ptr %r55
}

define ptr @bs_json_get_float(ptr %arg_raw_s, ptr %arg_key_s) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r9 = alloca i64
  %r15 = alloca ptr
  %r24 = alloca i64
  %r27 = alloca i64
  %r36 = alloca i64
  %r37 = alloca i1
  %r45 = alloca i64
  %r53 = alloca double
  %r55 = alloca ptr
  store ptr %arg_raw_s, ptr %r1
  store ptr %arg_key_s, ptr %r2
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
  %r10 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r10
if_e_4:
  br label %if_x_5
if_x_5:
  %r11 = load i64, ptr %r9
  %r12 = inttoptr i64 %r11 to ptr
  %r13 = load ptr, ptr %r1
  %r14 = getelementptr inbounds i8, ptr %r13, i64 16
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r15
  %r17 = load ptr, ptr %r2
  %r18 = getelementptr inbounds i8, ptr %r17, i64 16
  %r19 = load ptr, ptr %r2
  %r20 = getelementptr inbounds i8, ptr %r19, i64 12
  %r21 = load i32, ptr %r20
  %r22 = sext i32 %r21 to i64
  %r23 = call i64 @bs_fn_runtime_bs_json_bs_json_lookup_path(ptr %r16, ptr %r18, i64 %r22)
  store i64 %r23, ptr %r24
  %r25 = load i64, ptr %r24
  %r26 = icmp slt i64 %r25, 0
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_6, label %if_e_7
if_t_6:
  %r28 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r28
if_e_7:
  br label %if_x_8
if_x_8:
  %r29 = load i64, ptr %r27
  %r30 = inttoptr i64 %r29 to ptr
  %r31 = load ptr, ptr %r15
  %r32 = load i64, ptr %r24
  %r33 = getelementptr inbounds i8, ptr %r31, i64 %r32
  %r34 = load i8, ptr %r33
  %r35 = zext i8 %r34 to i64
  store i64 %r35, ptr %r36
  %r38 = load i64, ptr %r36
  %r39 = call i1 @bs_fn_runtime_bs_json_bs_is_digit(i64 %r38)
  %r41 = xor i1 %r39, true
  store i1 %r41, ptr %r37
  br i1 %r41, label %sc_rhs_9, label %sc_end_10
sc_rhs_9:
  %r42 = load i64, ptr %r36
  %r43 = icmp ne i64 %r42, 45
  store i1 %r43, ptr %r37
  br label %sc_end_10
sc_end_10:
  %r44 = load i1, ptr %r37
  store i64 0, ptr %r45
  br i1 %r44, label %if_t_11, label %if_e_12
if_t_11:
  %r46 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r46
if_e_12:
  br label %if_x_13
if_x_13:
  %r47 = load i64, ptr %r45
  %r48 = inttoptr i64 %r47 to ptr
  %r49 = load ptr, ptr %r15
  %r50 = load i64, ptr %r24
  %r51 = getelementptr inbounds i8, ptr %r49, i64 %r50
  %r52 = call double @strtod(ptr %r51, ptr null)
  store double %r52, ptr %r53
  %r54 = call ptr @bs_enum_new(i64 1, i64 0)
  store ptr %r54, ptr %r55
  %r56 = load ptr, ptr %r55
  %r57 = getelementptr inbounds i8, ptr %r56, i64 24
  %r58 = load double, ptr %r53
  store double %r58, ptr %r57
  %r59 = load ptr, ptr %r55
  ret ptr %r59
}

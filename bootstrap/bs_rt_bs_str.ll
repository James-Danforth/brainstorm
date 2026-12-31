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
declare ptr @bs_float_to_str(double)
declare ptr @bs_bytes_from_str(ptr)
declare ptr @bs_bytes_to_hex(ptr)
declare ptr @bs_bytes_from_hex(ptr)
declare void @bs_arena_begin()
declare void @bs_arena_end()
declare i64 @bs_arena_used()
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
declare ptr @memcpy(ptr, ptr, i64)
declare void @exit(i32)
declare i32 @memcmp(ptr, ptr, i64)
declare ptr @malloc(i64)

@.str_1 = private constant { i64, i32, i32, [5 x i8] } { i64 -1, i32 1, i32 4, [5 x i8] c"true\00" }, align 8
@.str_2 = private constant { i64, i32, i32, [6 x i8] } { i64 -1, i32 1, i32 5, [6 x i8] c"false\00" }, align 8

define internal i1 @bs_fn_runtime_bs_str_bs_is_ws(i64 %arg_b) {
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

define internal i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %arg_p) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  store ptr %arg_p, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  store i64 0, ptr %r4
  br label %if_x_3
if_e_2:
  %r5 = load ptr, ptr %r1
  %r6 = getelementptr inbounds i8, ptr %r5, i64 12
  %r7 = load i32, ptr %r6
  %r8 = sext i32 %r7 to i64
  store i64 %r8, ptr %r4
  br label %if_x_3
if_x_3:
  %r9 = load i64, ptr %r4
  ret i64 %r9
}

define ptr @bs_str_concat(ptr %arg_a, ptr %arg_b) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca i64
  %r8 = alloca i64
  %r11 = alloca i64
  %r12 = alloca i1
  %r20 = alloca i64
  %r30 = alloca i64
  %r35 = alloca i64
  %r43 = alloca i1
  %r44 = alloca i1
  %r55 = alloca i64
  %r61 = alloca i64
  %r68 = alloca ptr
  %r71 = alloca ptr
  %r77 = alloca ptr
  %r85 = alloca ptr
  store ptr %arg_a, ptr %r1
  store ptr %arg_b, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r3)
  store i64 %r4, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r6)
  store i64 %r7, ptr %r8
  %r9 = load i64, ptr %r5
  %r10 = icmp eq i64 %r9, 0
  store i64 0, ptr %r11
  br i1 %r10, label %if_t_1, label %if_e_2
if_t_1:
  %r13 = load ptr, ptr %r2
  %r14 = icmp eq ptr %r13, null
  %r16 = xor i1 %r14, true
  store i1 %r16, ptr %r12
  br i1 %r16, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r17 = load i64, ptr %r8
  %r18 = icmp sgt i64 %r17, 0
  store i1 %r18, ptr %r12
  br label %sc_end_5
sc_end_5:
  %r19 = load i1, ptr %r12
  store i64 0, ptr %r20
  br i1 %r19, label %if_t_6, label %if_e_7
if_t_6:
  %r21 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r21)
  %r22 = load ptr, ptr %r2
  ret ptr %r22
if_e_7:
  br label %if_x_8
if_x_8:
  %r23 = load i64, ptr %r20
  %r24 = inttoptr i64 %r23 to ptr
  %r25 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r25
if_e_2:
  br label %if_x_3
if_x_3:
  %r26 = load i64, ptr %r11
  %r27 = inttoptr i64 %r26 to ptr
  %r28 = load i64, ptr %r8
  %r29 = icmp eq i64 %r28, 0
  store i64 0, ptr %r30
  br i1 %r29, label %if_t_9, label %if_e_10
if_t_9:
  %r31 = load ptr, ptr %r1
  %r32 = icmp eq ptr %r31, null
  %r34 = xor i1 %r32, true
  store i64 0, ptr %r35
  br i1 %r34, label %if_t_12, label %if_e_13
if_t_12:
  %r36 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r36)
  %r37 = load ptr, ptr %r1
  ret ptr %r37
if_e_13:
  br label %if_x_14
if_x_14:
  %r38 = load i64, ptr %r35
  %r39 = inttoptr i64 %r38 to ptr
  %r40 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r40
if_e_10:
  br label %if_x_11
if_x_11:
  %r41 = load i64, ptr %r30
  %r42 = inttoptr i64 %r41 to ptr
  %r45 = load i64, ptr %r5
  %r46 = icmp slt i64 %r45, 0
  store i1 %r46, ptr %r44
  br i1 %r46, label %sc_end_16, label %sc_rhs_15
sc_rhs_15:
  %r47 = load i64, ptr %r8
  %r48 = icmp slt i64 %r47, 0
  store i1 %r48, ptr %r44
  br label %sc_end_16
sc_end_16:
  %r49 = load i1, ptr %r44
  store i1 %r49, ptr %r43
  br i1 %r49, label %sc_end_18, label %sc_rhs_17
sc_rhs_17:
  %r50 = load i64, ptr %r5
  %r51 = load i64, ptr %r8
  %r52 = sub i64 2147483646, %r51
  %r53 = icmp sgt i64 %r50, %r52
  store i1 %r53, ptr %r43
  br label %sc_end_18
sc_end_18:
  %r54 = load i1, ptr %r43
  store i64 0, ptr %r55
  br i1 %r54, label %if_t_19, label %if_e_20
if_t_19:
  %r56 = trunc i64 1 to i32
  call void @exit(i32 %r56)
  store i64 0, ptr %r55
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r57 = load i64, ptr %r55
  %r58 = load i64, ptr %r5
  %r59 = load i64, ptr %r8
  %r60 = add i64 %r58, %r59
  store i64 %r60, ptr %r61
  %r62 = trunc i64 1 to i32
  %r63 = load i64, ptr %r61
  %r64 = trunc i64 %r63 to i32
  %r65 = load i64, ptr %r61
  %r66 = add i64 %r65, 1
  %r67 = call ptr @bs_alloc(i32 %r62, i32 %r64, i64 %r66)
  store ptr %r67, ptr %r68
  %r69 = load ptr, ptr %r68
  %r70 = getelementptr inbounds i8, ptr %r69, i64 16
  store ptr %r70, ptr %r71
  %r72 = load ptr, ptr %r71
  %r73 = load ptr, ptr %r1
  %r74 = getelementptr inbounds i8, ptr %r73, i64 16
  %r75 = load i64, ptr %r5
  %r76 = call ptr @memcpy(ptr %r72, ptr %r74, i64 %r75)
  store ptr %r76, ptr %r77
  %r78 = load ptr, ptr %r71
  %r79 = load i64, ptr %r5
  %r80 = getelementptr inbounds i8, ptr %r78, i64 %r79
  %r81 = load ptr, ptr %r2
  %r82 = getelementptr inbounds i8, ptr %r81, i64 16
  %r83 = load i64, ptr %r8
  %r84 = call ptr @memcpy(ptr %r80, ptr %r82, i64 %r83)
  store ptr %r84, ptr %r85
  %r86 = load ptr, ptr %r71
  %r87 = load i64, ptr %r61
  %r88 = getelementptr inbounds i8, ptr %r86, i64 %r87
  %r89 = trunc i64 0 to i8
  store i8 %r89, ptr %r88
  %r90 = load ptr, ptr %r68
  ret ptr %r90
}

define i8 @bs_str_eq(ptr %arg_a, ptr %arg_b) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca i64
  %r8 = alloca i64
  %r12 = alloca i64
  %r18 = alloca i64
  %r30 = alloca i64
  store ptr %arg_a, ptr %r1
  store ptr %arg_b, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r3)
  store i64 %r4, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r6)
  store i64 %r7, ptr %r8
  %r9 = load i64, ptr %r5
  %r10 = load i64, ptr %r8
  %r11 = icmp ne i64 %r9, %r10
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_1, label %if_e_2
if_t_1:
  %r13 = trunc i64 0 to i8
  ret i8 %r13
if_e_2:
  br label %if_x_3
if_x_3:
  %r14 = load i64, ptr %r12
  %r15 = trunc i64 %r14 to i8
  %r16 = load i64, ptr %r5
  %r17 = icmp eq i64 %r16, 0
  store i64 0, ptr %r18
  br i1 %r17, label %if_t_4, label %if_e_5
if_t_4:
  %r19 = trunc i64 1 to i8
  ret i8 %r19
if_e_5:
  br label %if_x_6
if_x_6:
  %r20 = load i64, ptr %r18
  %r21 = trunc i64 %r20 to i8
  %r22 = load ptr, ptr %r1
  %r23 = getelementptr inbounds i8, ptr %r22, i64 16
  %r24 = load ptr, ptr %r2
  %r25 = getelementptr inbounds i8, ptr %r24, i64 16
  %r26 = load i64, ptr %r5
  %r27 = call i32 @memcmp(ptr %r23, ptr %r25, i64 %r26)
  %r28 = trunc i64 0 to i32
  %r29 = icmp eq i32 %r27, %r28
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

define i64 @bs_str_len(ptr %arg_a) {
entry:
  %r1 = alloca ptr
  store ptr %arg_a, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r2)
  ret i64 %r3
}

define ptr @bs_str_trim(ptr %arg_a) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r7 = alloca i64
  %r13 = alloca ptr
  %r14 = alloca i64
  %r16 = alloca i64
  %r17 = alloca i1
  %r30 = alloca i1
  %r47 = alloca i64
  store ptr %arg_a, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r2)
  store i64 %r3, ptr %r4
  %r5 = load i64, ptr %r4
  %r6 = icmp eq i64 %r5, 0
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  %r8 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r8
if_e_2:
  br label %if_x_3
if_x_3:
  %r9 = load i64, ptr %r7
  %r10 = inttoptr i64 %r9 to ptr
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 16
  store ptr %r12, ptr %r13
  store i64 0, ptr %r14
  %r15 = load i64, ptr %r4
  store i64 %r15, ptr %r16
  br label %w_c_4
w_c_4:
  %r18 = load i64, ptr %r14
  %r19 = load i64, ptr %r16
  %r20 = icmp slt i64 %r18, %r19
  store i1 %r20, ptr %r17
  br i1 %r20, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r21 = load ptr, ptr %r13
  %r22 = load i64, ptr %r14
  %r23 = getelementptr inbounds i8, ptr %r21, i64 %r22
  %r24 = load i8, ptr %r23
  %r25 = zext i8 %r24 to i64
  %r26 = call i1 @bs_fn_runtime_bs_str_bs_is_ws(i64 %r25)
  store i1 %r26, ptr %r17
  br label %sc_end_8
sc_end_8:
  %r27 = load i1, ptr %r17
  br i1 %r27, label %w_b_5, label %w_e_6
w_b_5:
  %r28 = load i64, ptr %r14
  %r29 = add i64 %r28, 1
  store i64 %r29, ptr %r14
  br label %w_c_4
w_e_6:
  br label %w_c_9
w_c_9:
  %r31 = load i64, ptr %r16
  %r32 = load i64, ptr %r14
  %r33 = icmp sgt i64 %r31, %r32
  store i1 %r33, ptr %r30
  br i1 %r33, label %sc_rhs_12, label %sc_end_13
sc_rhs_12:
  %r34 = load ptr, ptr %r13
  %r35 = load i64, ptr %r16
  %r36 = sub i64 %r35, 1
  %r37 = getelementptr inbounds i8, ptr %r34, i64 %r36
  %r38 = load i8, ptr %r37
  %r39 = zext i8 %r38 to i64
  %r40 = call i1 @bs_fn_runtime_bs_str_bs_is_ws(i64 %r39)
  store i1 %r40, ptr %r30
  br label %sc_end_13
sc_end_13:
  %r41 = load i1, ptr %r30
  br i1 %r41, label %w_b_10, label %w_e_11
w_b_10:
  %r42 = load i64, ptr %r16
  %r43 = sub i64 %r42, 1
  store i64 %r43, ptr %r16
  br label %w_c_9
w_e_11:
  %r44 = load i64, ptr %r16
  %r45 = load i64, ptr %r14
  %r46 = icmp sle i64 %r44, %r45
  store i64 0, ptr %r47
  br i1 %r46, label %if_t_14, label %if_e_15
if_t_14:
  %r48 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r48
if_e_15:
  br label %if_x_16
if_x_16:
  %r49 = load i64, ptr %r47
  %r50 = inttoptr i64 %r49 to ptr
  %r51 = load ptr, ptr %r13
  %r52 = load i64, ptr %r14
  %r53 = getelementptr inbounds i8, ptr %r51, i64 %r52
  %r54 = load i64, ptr %r16
  %r55 = load i64, ptr %r14
  %r56 = sub i64 %r54, %r55
  %r57 = call ptr @bs_str_new(ptr %r53, i64 %r56)
  ret ptr %r57
}

define ptr @bs_str_upper(ptr %arg_a) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r11 = alloca ptr
  %r14 = alloca ptr
  %r17 = alloca i64
  %r20 = alloca ptr
  %r21 = alloca i64
  %r30 = alloca i64
  %r31 = alloca i1
  %r37 = alloca i64
  store ptr %arg_a, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r2)
  store i64 %r3, ptr %r4
  %r5 = trunc i64 1 to i32
  %r6 = load i64, ptr %r4
  %r7 = trunc i64 %r6 to i32
  %r8 = load i64, ptr %r4
  %r9 = add i64 %r8, 1
  %r10 = call ptr @bs_alloc(i32 %r5, i32 %r7, i64 %r9)
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r11
  %r13 = getelementptr inbounds i8, ptr %r12, i64 16
  store ptr %r13, ptr %r14
  %r15 = load i64, ptr %r4
  %r16 = icmp sgt i64 %r15, 0
  store i64 0, ptr %r17
  br i1 %r16, label %if_t_1, label %if_e_2
if_t_1:
  %r18 = load ptr, ptr %r1
  %r19 = getelementptr inbounds i8, ptr %r18, i64 16
  store ptr %r19, ptr %r20
  store i64 0, ptr %r21
  br label %w_c_4
w_c_4:
  %r22 = load i64, ptr %r21
  %r23 = load i64, ptr %r4
  %r24 = icmp slt i64 %r22, %r23
  br i1 %r24, label %w_b_5, label %w_e_6
w_b_5:
  %r25 = load ptr, ptr %r20
  %r26 = load i64, ptr %r21
  %r27 = getelementptr inbounds i8, ptr %r25, i64 %r26
  %r28 = load i8, ptr %r27
  %r29 = zext i8 %r28 to i64
  store i64 %r29, ptr %r30
  %r32 = load i64, ptr %r30
  %r33 = icmp sge i64 %r32, 97
  store i1 %r33, ptr %r31
  br i1 %r33, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r34 = load i64, ptr %r30
  %r35 = icmp sle i64 %r34, 122
  store i1 %r35, ptr %r31
  br label %sc_end_8
sc_end_8:
  %r36 = load i1, ptr %r31
  store i64 0, ptr %r37
  br i1 %r36, label %if_t_9, label %if_e_10
if_t_9:
  %r38 = load ptr, ptr %r14
  %r39 = load i64, ptr %r21
  %r40 = getelementptr inbounds i8, ptr %r38, i64 %r39
  %r41 = load i64, ptr %r30
  %r42 = sub i64 %r41, 32
  %r43 = trunc i64 %r42 to i8
  store i8 %r43, ptr %r40
  store i64 0, ptr %r37
  br label %if_x_11
if_e_10:
  %r44 = load ptr, ptr %r14
  %r45 = load i64, ptr %r21
  %r46 = getelementptr inbounds i8, ptr %r44, i64 %r45
  %r47 = load i64, ptr %r30
  %r48 = trunc i64 %r47 to i8
  store i8 %r48, ptr %r46
  store i64 0, ptr %r37
  br label %if_x_11
if_x_11:
  %r49 = load i64, ptr %r37
  %r50 = load i64, ptr %r21
  %r51 = add i64 %r50, 1
  store i64 %r51, ptr %r21
  br label %w_c_4
w_e_6:
  store i64 0, ptr %r17
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r52 = load i64, ptr %r17
  %r53 = load ptr, ptr %r14
  %r54 = load i64, ptr %r4
  %r55 = getelementptr inbounds i8, ptr %r53, i64 %r54
  %r56 = trunc i64 0 to i8
  store i8 %r56, ptr %r55
  %r57 = load ptr, ptr %r11
  ret ptr %r57
}

define ptr @bs_str_lower(ptr %arg_a) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r11 = alloca ptr
  %r14 = alloca ptr
  %r17 = alloca i64
  %r20 = alloca ptr
  %r21 = alloca i64
  %r30 = alloca i64
  %r31 = alloca i1
  %r37 = alloca i64
  store ptr %arg_a, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r2)
  store i64 %r3, ptr %r4
  %r5 = trunc i64 1 to i32
  %r6 = load i64, ptr %r4
  %r7 = trunc i64 %r6 to i32
  %r8 = load i64, ptr %r4
  %r9 = add i64 %r8, 1
  %r10 = call ptr @bs_alloc(i32 %r5, i32 %r7, i64 %r9)
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r11
  %r13 = getelementptr inbounds i8, ptr %r12, i64 16
  store ptr %r13, ptr %r14
  %r15 = load i64, ptr %r4
  %r16 = icmp sgt i64 %r15, 0
  store i64 0, ptr %r17
  br i1 %r16, label %if_t_1, label %if_e_2
if_t_1:
  %r18 = load ptr, ptr %r1
  %r19 = getelementptr inbounds i8, ptr %r18, i64 16
  store ptr %r19, ptr %r20
  store i64 0, ptr %r21
  br label %w_c_4
w_c_4:
  %r22 = load i64, ptr %r21
  %r23 = load i64, ptr %r4
  %r24 = icmp slt i64 %r22, %r23
  br i1 %r24, label %w_b_5, label %w_e_6
w_b_5:
  %r25 = load ptr, ptr %r20
  %r26 = load i64, ptr %r21
  %r27 = getelementptr inbounds i8, ptr %r25, i64 %r26
  %r28 = load i8, ptr %r27
  %r29 = zext i8 %r28 to i64
  store i64 %r29, ptr %r30
  %r32 = load i64, ptr %r30
  %r33 = icmp sge i64 %r32, 65
  store i1 %r33, ptr %r31
  br i1 %r33, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r34 = load i64, ptr %r30
  %r35 = icmp sle i64 %r34, 90
  store i1 %r35, ptr %r31
  br label %sc_end_8
sc_end_8:
  %r36 = load i1, ptr %r31
  store i64 0, ptr %r37
  br i1 %r36, label %if_t_9, label %if_e_10
if_t_9:
  %r38 = load ptr, ptr %r14
  %r39 = load i64, ptr %r21
  %r40 = getelementptr inbounds i8, ptr %r38, i64 %r39
  %r41 = load i64, ptr %r30
  %r42 = add i64 %r41, 32
  %r43 = trunc i64 %r42 to i8
  store i8 %r43, ptr %r40
  store i64 0, ptr %r37
  br label %if_x_11
if_e_10:
  %r44 = load ptr, ptr %r14
  %r45 = load i64, ptr %r21
  %r46 = getelementptr inbounds i8, ptr %r44, i64 %r45
  %r47 = load i64, ptr %r30
  %r48 = trunc i64 %r47 to i8
  store i8 %r48, ptr %r46
  store i64 0, ptr %r37
  br label %if_x_11
if_x_11:
  %r49 = load i64, ptr %r37
  %r50 = load i64, ptr %r21
  %r51 = add i64 %r50, 1
  store i64 %r51, ptr %r21
  br label %w_c_4
w_e_6:
  store i64 0, ptr %r17
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r52 = load i64, ptr %r17
  %r53 = load ptr, ptr %r14
  %r54 = load i64, ptr %r4
  %r55 = getelementptr inbounds i8, ptr %r53, i64 %r54
  %r56 = trunc i64 0 to i8
  store i8 %r56, ptr %r55
  %r57 = load ptr, ptr %r11
  ret ptr %r57
}

define i64 @bs_str_index_of_from(ptr %arg_s_ptr, ptr %arg_sub_ptr, i64 %arg_start_in) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r6 = alloca i64
  %r9 = alloca i64
  %r12 = alloca i64
  %r15 = alloca i64
  %r18 = alloca i64
  %r22 = alloca i64
  %r32 = alloca i64
  %r37 = alloca ptr
  %r40 = alloca ptr
  %r44 = alloca i64
  %r49 = alloca i64
  %r52 = alloca i64
  %r54 = alloca i64
  %r65 = alloca i64
  %r78 = alloca i64
  %r80 = alloca i64
  %r84 = alloca i1
  %r103 = alloca i64
  %r104 = alloca i1
  %r119 = alloca i64
  store ptr %arg_s_ptr, ptr %r1
  store ptr %arg_sub_ptr, ptr %r2
  store i64 %arg_start_in, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r4)
  store i64 %r5, ptr %r6
  %r7 = load ptr, ptr %r2
  %r8 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r7)
  store i64 %r8, ptr %r9
  %r10 = load i64, ptr %r3
  %r11 = icmp slt i64 %r10, 0
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_1, label %if_e_2
if_t_1:
  store i64 0, ptr %r12
  br label %if_x_3
if_e_2:
  %r13 = load i64, ptr %r3
  store i64 %r13, ptr %r12
  br label %if_x_3
if_x_3:
  %r14 = load i64, ptr %r12
  store i64 %r14, ptr %r15
  %r16 = load i64, ptr %r9
  %r17 = icmp eq i64 %r16, 0
  store i64 0, ptr %r18
  br i1 %r17, label %if_t_4, label %if_e_5
if_t_4:
  %r19 = load i64, ptr %r15
  %r20 = load i64, ptr %r6
  %r21 = icmp sle i64 %r19, %r20
  store i64 0, ptr %r22
  br i1 %r21, label %if_t_7, label %if_e_8
if_t_7:
  %r23 = load i64, ptr %r15
  store i64 %r23, ptr %r22
  br label %if_x_9
if_e_8:
  %r24 = sub i64 0, 1
  store i64 %r24, ptr %r22
  br label %if_x_9
if_x_9:
  %r25 = load i64, ptr %r22
  ret i64 %r25
if_e_5:
  br label %if_x_6
if_x_6:
  %r26 = load i64, ptr %r18
  %r27 = load i64, ptr %r15
  %r28 = load i64, ptr %r9
  %r29 = add i64 %r27, %r28
  %r30 = load i64, ptr %r6
  %r31 = icmp sgt i64 %r29, %r30
  store i64 0, ptr %r32
  br i1 %r31, label %if_t_10, label %if_e_11
if_t_10:
  %r33 = sub i64 0, 1
  ret i64 %r33
if_e_11:
  br label %if_x_12
if_x_12:
  %r34 = load i64, ptr %r32
  %r35 = load ptr, ptr %r1
  %r36 = getelementptr inbounds i8, ptr %r35, i64 16
  store ptr %r36, ptr %r37
  %r38 = load ptr, ptr %r2
  %r39 = getelementptr inbounds i8, ptr %r38, i64 16
  store ptr %r39, ptr %r40
  %r41 = load ptr, ptr %r40
  %r42 = load i8, ptr %r41
  %r43 = zext i8 %r42 to i64
  store i64 %r43, ptr %r44
  %r45 = load i64, ptr %r6
  %r46 = load i64, ptr %r9
  %r47 = sub i64 %r45, %r46
  %r48 = add i64 %r47, 1
  store i64 %r48, ptr %r49
  %r50 = load i64, ptr %r9
  %r51 = icmp eq i64 %r50, 1
  store i64 0, ptr %r52
  br i1 %r51, label %if_t_13, label %if_e_14
if_t_13:
  %r53 = load i64, ptr %r15
  store i64 %r53, ptr %r54
  br label %w_c_16
w_c_16:
  %r55 = load i64, ptr %r54
  %r56 = load i64, ptr %r6
  %r57 = icmp slt i64 %r55, %r56
  br i1 %r57, label %w_b_17, label %w_e_18
w_b_17:
  %r58 = load ptr, ptr %r37
  %r59 = load i64, ptr %r54
  %r60 = getelementptr inbounds i8, ptr %r58, i64 %r59
  %r61 = load i8, ptr %r60
  %r62 = zext i8 %r61 to i64
  %r63 = load i64, ptr %r44
  %r64 = icmp eq i64 %r62, %r63
  store i64 0, ptr %r65
  br i1 %r64, label %if_t_19, label %if_e_20
if_t_19:
  %r66 = load i64, ptr %r54
  ret i64 %r66
if_e_20:
  br label %if_x_21
if_x_21:
  %r67 = load i64, ptr %r65
  %r68 = load i64, ptr %r54
  %r69 = add i64 %r68, 1
  store i64 %r69, ptr %r54
  br label %w_c_16
w_e_18:
  %r70 = sub i64 0, 1
  ret i64 %r70
if_e_14:
  br label %if_x_15
if_x_15:
  %r71 = load i64, ptr %r52
  %r72 = load ptr, ptr %r40
  %r73 = load i64, ptr %r9
  %r74 = sub i64 %r73, 1
  %r75 = getelementptr inbounds i8, ptr %r72, i64 %r74
  %r76 = load i8, ptr %r75
  %r77 = zext i8 %r76 to i64
  store i64 %r77, ptr %r78
  %r79 = load i64, ptr %r15
  store i64 %r79, ptr %r80
  br label %w_c_22
w_c_22:
  %r81 = load i64, ptr %r80
  %r82 = load i64, ptr %r49
  %r83 = icmp slt i64 %r81, %r82
  br i1 %r83, label %w_b_23, label %w_e_24
w_b_23:
  %r85 = load ptr, ptr %r37
  %r86 = load i64, ptr %r80
  %r87 = getelementptr inbounds i8, ptr %r85, i64 %r86
  %r88 = load i8, ptr %r87
  %r89 = zext i8 %r88 to i64
  %r90 = load i64, ptr %r44
  %r91 = icmp eq i64 %r89, %r90
  store i1 %r91, ptr %r84
  br i1 %r91, label %sc_rhs_25, label %sc_end_26
sc_rhs_25:
  %r92 = load ptr, ptr %r37
  %r93 = load i64, ptr %r80
  %r94 = load i64, ptr %r9
  %r95 = add i64 %r93, %r94
  %r96 = sub i64 %r95, 1
  %r97 = getelementptr inbounds i8, ptr %r92, i64 %r96
  %r98 = load i8, ptr %r97
  %r99 = zext i8 %r98 to i64
  %r100 = load i64, ptr %r78
  %r101 = icmp eq i64 %r99, %r100
  store i1 %r101, ptr %r84
  br label %sc_end_26
sc_end_26:
  %r102 = load i1, ptr %r84
  store i64 0, ptr %r103
  br i1 %r102, label %if_t_27, label %if_e_28
if_t_27:
  %r105 = load i64, ptr %r9
  %r106 = icmp eq i64 %r105, 2
  store i1 %r106, ptr %r104
  br i1 %r106, label %sc_end_31, label %sc_rhs_30
sc_rhs_30:
  %r107 = load ptr, ptr %r37
  %r108 = load i64, ptr %r80
  %r109 = add i64 %r108, 1
  %r110 = getelementptr inbounds i8, ptr %r107, i64 %r109
  %r111 = load ptr, ptr %r40
  %r112 = getelementptr inbounds i8, ptr %r111, i64 1
  %r113 = load i64, ptr %r9
  %r114 = sub i64 %r113, 2
  %r115 = call i32 @memcmp(ptr %r110, ptr %r112, i64 %r114)
  %r116 = trunc i64 0 to i32
  %r117 = icmp eq i32 %r115, %r116
  store i1 %r117, ptr %r104
  br label %sc_end_31
sc_end_31:
  %r118 = load i1, ptr %r104
  store i64 0, ptr %r119
  br i1 %r118, label %if_t_32, label %if_e_33
if_t_32:
  %r120 = load i64, ptr %r80
  ret i64 %r120
if_e_33:
  br label %if_x_34
if_x_34:
  %r121 = load i64, ptr %r119
  store i64 %r121, ptr %r103
  br label %if_x_29
if_e_28:
  br label %if_x_29
if_x_29:
  %r122 = load i64, ptr %r103
  %r123 = load i64, ptr %r80
  %r124 = add i64 %r123, 1
  store i64 %r124, ptr %r80
  br label %w_c_22
w_e_24:
  %r125 = sub i64 0, 1
  ret i64 %r125
}

define i64 @bs_str_index_of(ptr %arg_s_ptr, ptr %arg_sub_ptr) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  store ptr %arg_s_ptr, ptr %r1
  store ptr %arg_sub_ptr, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load ptr, ptr %r2
  %r5 = call i64 @bs_str_index_of_from(ptr %r3, ptr %r4, i64 0)
  ret i64 %r5
}

define i64 @bs_str_last_index_of(ptr %arg_s_ptr, ptr %arg_sub_ptr) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca i64
  %r8 = alloca i64
  %r11 = alloca i64
  %r17 = alloca i64
  %r22 = alloca ptr
  %r25 = alloca ptr
  %r29 = alloca i64
  %r40 = alloca i64
  store ptr %arg_s_ptr, ptr %r1
  store ptr %arg_sub_ptr, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r3)
  store i64 %r4, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r6)
  store i64 %r7, ptr %r8
  %r9 = load i64, ptr %r8
  %r10 = icmp eq i64 %r9, 0
  store i64 0, ptr %r11
  br i1 %r10, label %if_t_1, label %if_e_2
if_t_1:
  %r12 = load i64, ptr %r5
  ret i64 %r12
if_e_2:
  br label %if_x_3
if_x_3:
  %r13 = load i64, ptr %r11
  %r14 = load i64, ptr %r8
  %r15 = load i64, ptr %r5
  %r16 = icmp sgt i64 %r14, %r15
  store i64 0, ptr %r17
  br i1 %r16, label %if_t_4, label %if_e_5
if_t_4:
  %r18 = sub i64 0, 1
  ret i64 %r18
if_e_5:
  br label %if_x_6
if_x_6:
  %r19 = load i64, ptr %r17
  %r20 = load ptr, ptr %r1
  %r21 = getelementptr inbounds i8, ptr %r20, i64 16
  store ptr %r21, ptr %r22
  %r23 = load ptr, ptr %r2
  %r24 = getelementptr inbounds i8, ptr %r23, i64 16
  store ptr %r24, ptr %r25
  %r26 = load i64, ptr %r5
  %r27 = load i64, ptr %r8
  %r28 = sub i64 %r26, %r27
  store i64 %r28, ptr %r29
  br label %w_c_7
w_c_7:
  %r30 = load i64, ptr %r29
  %r31 = icmp sge i64 %r30, 0
  br i1 %r31, label %w_b_8, label %w_e_9
w_b_8:
  %r32 = load ptr, ptr %r22
  %r33 = load i64, ptr %r29
  %r34 = getelementptr inbounds i8, ptr %r32, i64 %r33
  %r35 = load ptr, ptr %r25
  %r36 = load i64, ptr %r8
  %r37 = call i32 @memcmp(ptr %r34, ptr %r35, i64 %r36)
  %r38 = trunc i64 0 to i32
  %r39 = icmp eq i32 %r37, %r38
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_10, label %if_e_11
if_t_10:
  %r41 = load i64, ptr %r29
  ret i64 %r41
if_e_11:
  br label %if_x_12
if_x_12:
  %r42 = load i64, ptr %r40
  %r43 = load i64, ptr %r29
  %r44 = sub i64 %r43, 1
  store i64 %r44, ptr %r29
  br label %w_c_7
w_e_9:
  %r45 = sub i64 0, 1
  ret i64 %r45
}

define i64 @bs_str_count_byte(ptr %arg_s_ptr, i64 %arg_byte_val, i64 %arg_start_in, i64 %arg_end_in) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r4 = alloca i64
  %r7 = alloca i64
  %r10 = alloca i64
  %r13 = alloca i64
  %r17 = alloca i64
  %r21 = alloca i64
  %r25 = alloca i64
  %r29 = alloca i64
  %r32 = alloca ptr
  %r33 = alloca i64
  %r35 = alloca i64
  %r46 = alloca i64
  store ptr %arg_s_ptr, ptr %r1
  store i64 %arg_byte_val, ptr %r2
  store i64 %arg_start_in, ptr %r3
  store i64 %arg_end_in, ptr %r4
  %r5 = load ptr, ptr %r1
  %r6 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r5)
  store i64 %r6, ptr %r7
  %r8 = load i64, ptr %r3
  %r9 = icmp slt i64 %r8, 0
  store i64 0, ptr %r10
  br i1 %r9, label %if_t_1, label %if_e_2
if_t_1:
  store i64 0, ptr %r10
  br label %if_x_3
if_e_2:
  %r11 = load i64, ptr %r3
  store i64 %r11, ptr %r10
  br label %if_x_3
if_x_3:
  %r12 = load i64, ptr %r10
  store i64 %r12, ptr %r13
  %r14 = load i64, ptr %r4
  %r15 = load i64, ptr %r7
  %r16 = icmp sgt i64 %r14, %r15
  store i64 0, ptr %r17
  br i1 %r16, label %if_t_4, label %if_e_5
if_t_4:
  %r18 = load i64, ptr %r7
  store i64 %r18, ptr %r17
  br label %if_x_6
if_e_5:
  %r19 = load i64, ptr %r4
  store i64 %r19, ptr %r17
  br label %if_x_6
if_x_6:
  %r20 = load i64, ptr %r17
  store i64 %r20, ptr %r21
  %r22 = load i64, ptr %r21
  %r23 = load i64, ptr %r13
  %r24 = icmp sle i64 %r22, %r23
  store i64 0, ptr %r25
  br i1 %r24, label %if_t_7, label %if_e_8
if_t_7:
  ret i64 0
if_e_8:
  br label %if_x_9
if_x_9:
  %r26 = load i64, ptr %r25
  %r27 = load i64, ptr %r2
  %r28 = and i64 %r27, 255
  store i64 %r28, ptr %r29
  %r30 = load ptr, ptr %r1
  %r31 = getelementptr inbounds i8, ptr %r30, i64 16
  store ptr %r31, ptr %r32
  store i64 0, ptr %r33
  %r34 = load i64, ptr %r13
  store i64 %r34, ptr %r35
  br label %w_c_10
w_c_10:
  %r36 = load i64, ptr %r35
  %r37 = load i64, ptr %r21
  %r38 = icmp slt i64 %r36, %r37
  br i1 %r38, label %w_b_11, label %w_e_12
w_b_11:
  %r39 = load ptr, ptr %r32
  %r40 = load i64, ptr %r35
  %r41 = getelementptr inbounds i8, ptr %r39, i64 %r40
  %r42 = load i8, ptr %r41
  %r43 = zext i8 %r42 to i64
  %r44 = load i64, ptr %r29
  %r45 = icmp eq i64 %r43, %r44
  store i64 0, ptr %r46
  br i1 %r45, label %if_t_13, label %if_e_14
if_t_13:
  %r47 = load i64, ptr %r33
  %r48 = add i64 %r47, 1
  store i64 %r48, ptr %r33
  store i64 0, ptr %r46
  br label %if_x_15
if_e_14:
  br label %if_x_15
if_x_15:
  %r49 = load i64, ptr %r46
  %r50 = load i64, ptr %r35
  %r51 = add i64 %r50, 1
  store i64 %r51, ptr %r35
  br label %w_c_10
w_e_12:
  %r52 = load i64, ptr %r33
  ret i64 %r52
}

define i8 @bs_str_contains(ptr %arg_a, ptr %arg_b) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r7 = alloca i64
  store ptr %arg_a, ptr %r1
  store ptr %arg_b, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = load ptr, ptr %r2
  %r5 = call i64 @bs_str_index_of_from(ptr %r3, ptr %r4, i64 0)
  %r6 = icmp sge i64 %r5, 0
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  store i64 1, ptr %r7
  br label %if_x_3
if_e_2:
  store i64 0, ptr %r7
  br label %if_x_3
if_x_3:
  %r8 = load i64, ptr %r7
  %r9 = trunc i64 %r8 to i8
  ret i8 %r9
}

define i8 @bs_str_starts_with(ptr %arg_a, ptr %arg_b) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca i64
  %r8 = alloca i64
  %r12 = alloca i64
  %r18 = alloca i64
  %r30 = alloca i64
  store ptr %arg_a, ptr %r1
  store ptr %arg_b, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r3)
  store i64 %r4, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r6)
  store i64 %r7, ptr %r8
  %r9 = load i64, ptr %r8
  %r10 = load i64, ptr %r5
  %r11 = icmp sgt i64 %r9, %r10
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_1, label %if_e_2
if_t_1:
  %r13 = trunc i64 0 to i8
  ret i8 %r13
if_e_2:
  br label %if_x_3
if_x_3:
  %r14 = load i64, ptr %r12
  %r15 = trunc i64 %r14 to i8
  %r16 = load i64, ptr %r8
  %r17 = icmp eq i64 %r16, 0
  store i64 0, ptr %r18
  br i1 %r17, label %if_t_4, label %if_e_5
if_t_4:
  %r19 = trunc i64 1 to i8
  ret i8 %r19
if_e_5:
  br label %if_x_6
if_x_6:
  %r20 = load i64, ptr %r18
  %r21 = trunc i64 %r20 to i8
  %r22 = load ptr, ptr %r1
  %r23 = getelementptr inbounds i8, ptr %r22, i64 16
  %r24 = load ptr, ptr %r2
  %r25 = getelementptr inbounds i8, ptr %r24, i64 16
  %r26 = load i64, ptr %r8
  %r27 = call i32 @memcmp(ptr %r23, ptr %r25, i64 %r26)
  %r28 = trunc i64 0 to i32
  %r29 = icmp eq i32 %r27, %r28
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

define i8 @bs_str_ends_with(ptr %arg_a, ptr %arg_b) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca i64
  %r8 = alloca i64
  %r12 = alloca i64
  %r18 = alloca i64
  %r34 = alloca i64
  store ptr %arg_a, ptr %r1
  store ptr %arg_b, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r3)
  store i64 %r4, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r6)
  store i64 %r7, ptr %r8
  %r9 = load i64, ptr %r8
  %r10 = load i64, ptr %r5
  %r11 = icmp sgt i64 %r9, %r10
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_1, label %if_e_2
if_t_1:
  %r13 = trunc i64 0 to i8
  ret i8 %r13
if_e_2:
  br label %if_x_3
if_x_3:
  %r14 = load i64, ptr %r12
  %r15 = trunc i64 %r14 to i8
  %r16 = load i64, ptr %r8
  %r17 = icmp eq i64 %r16, 0
  store i64 0, ptr %r18
  br i1 %r17, label %if_t_4, label %if_e_5
if_t_4:
  %r19 = trunc i64 1 to i8
  ret i8 %r19
if_e_5:
  br label %if_x_6
if_x_6:
  %r20 = load i64, ptr %r18
  %r21 = trunc i64 %r20 to i8
  %r22 = load ptr, ptr %r1
  %r23 = load i64, ptr %r5
  %r24 = add i64 16, %r23
  %r25 = load i64, ptr %r8
  %r26 = sub i64 %r24, %r25
  %r27 = getelementptr inbounds i8, ptr %r22, i64 %r26
  %r28 = load ptr, ptr %r2
  %r29 = getelementptr inbounds i8, ptr %r28, i64 16
  %r30 = load i64, ptr %r8
  %r31 = call i32 @memcmp(ptr %r27, ptr %r29, i64 %r30)
  %r32 = trunc i64 0 to i32
  %r33 = icmp eq i32 %r31, %r32
  store i64 0, ptr %r34
  br i1 %r33, label %if_t_7, label %if_e_8
if_t_7:
  store i64 1, ptr %r34
  br label %if_x_9
if_e_8:
  store i64 0, ptr %r34
  br label %if_x_9
if_x_9:
  %r35 = load i64, ptr %r34
  %r36 = trunc i64 %r35 to i8
  ret i8 %r36
}

define ptr @bs_str_slice(ptr %arg_a, i64 %arg_start_in, i64 %arg_end_in) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r6 = alloca i64
  %r9 = alloca i64
  %r12 = alloca i64
  %r16 = alloca i64
  %r20 = alloca i64
  %r24 = alloca i64
  store ptr %arg_a, ptr %r1
  store i64 %arg_start_in, ptr %r2
  store i64 %arg_end_in, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r4)
  store i64 %r5, ptr %r6
  %r7 = load i64, ptr %r2
  %r8 = icmp slt i64 %r7, 0
  store i64 0, ptr %r9
  br i1 %r8, label %if_t_1, label %if_e_2
if_t_1:
  store i64 0, ptr %r9
  br label %if_x_3
if_e_2:
  %r10 = load i64, ptr %r2
  store i64 %r10, ptr %r9
  br label %if_x_3
if_x_3:
  %r11 = load i64, ptr %r9
  store i64 %r11, ptr %r12
  %r13 = load i64, ptr %r3
  %r14 = load i64, ptr %r6
  %r15 = icmp sgt i64 %r13, %r14
  store i64 0, ptr %r16
  br i1 %r15, label %if_t_4, label %if_e_5
if_t_4:
  %r17 = load i64, ptr %r6
  store i64 %r17, ptr %r16
  br label %if_x_6
if_e_5:
  %r18 = load i64, ptr %r3
  store i64 %r18, ptr %r16
  br label %if_x_6
if_x_6:
  %r19 = load i64, ptr %r16
  store i64 %r19, ptr %r20
  %r21 = load i64, ptr %r20
  %r22 = load i64, ptr %r12
  %r23 = icmp sle i64 %r21, %r22
  store i64 0, ptr %r24
  br i1 %r23, label %if_t_7, label %if_e_8
if_t_7:
  %r25 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r25
if_e_8:
  br label %if_x_9
if_x_9:
  %r26 = load i64, ptr %r24
  %r27 = inttoptr i64 %r26 to ptr
  %r28 = load ptr, ptr %r1
  %r29 = load i64, ptr %r12
  %r30 = add i64 16, %r29
  %r31 = getelementptr inbounds i8, ptr %r28, i64 %r30
  %r32 = load i64, ptr %r20
  %r33 = load i64, ptr %r12
  %r34 = sub i64 %r32, %r33
  %r35 = call ptr @bs_str_new(ptr %r31, i64 %r34)
  ret ptr %r35
}

define ptr @bs_str_replace(ptr %arg_a, ptr %arg_from, ptr %arg_to) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r6 = alloca i64
  %r9 = alloca i64
  %r12 = alloca i64
  %r15 = alloca i64
  %r20 = alloca i64
  %r28 = alloca i64
  %r29 = alloca i64
  %r34 = alloca i64
  %r37 = alloca i64
  %r46 = alloca i64
  %r51 = alloca i64
  %r59 = alloca i1
  %r72 = alloca i64
  %r82 = alloca i64
  %r89 = alloca ptr
  %r92 = alloca ptr
  %r95 = alloca ptr
  %r96 = alloca i64
  %r101 = alloca i64
  %r104 = alloca i64
  %r109 = alloca i64
  %r112 = alloca i64
  %r121 = alloca ptr
  %r128 = alloca i64
  %r136 = alloca ptr
  %r147 = alloca i64
  %r150 = alloca i64
  %r159 = alloca ptr
  store ptr %arg_a, ptr %r1
  store ptr %arg_from, ptr %r2
  store ptr %arg_to, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r4)
  store i64 %r5, ptr %r6
  %r7 = load ptr, ptr %r2
  %r8 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r7)
  store i64 %r8, ptr %r9
  %r10 = load ptr, ptr %r3
  %r11 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r10)
  store i64 %r11, ptr %r12
  %r13 = load i64, ptr %r9
  %r14 = icmp eq i64 %r13, 0
  store i64 0, ptr %r15
  br i1 %r14, label %if_t_1, label %if_e_2
if_t_1:
  %r16 = load ptr, ptr %r1
  %r17 = icmp eq ptr %r16, null
  %r19 = xor i1 %r17, true
  store i64 0, ptr %r20
  br i1 %r19, label %if_t_4, label %if_e_5
if_t_4:
  %r21 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r21)
  %r22 = load ptr, ptr %r1
  ret ptr %r22
if_e_5:
  br label %if_x_6
if_x_6:
  %r23 = load i64, ptr %r20
  %r24 = inttoptr i64 %r23 to ptr
  %r25 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r25
if_e_2:
  br label %if_x_3
if_x_3:
  %r26 = load i64, ptr %r15
  %r27 = inttoptr i64 %r26 to ptr
  store i64 0, ptr %r28
  store i64 0, ptr %r29
  br label %w_c_7
w_c_7:
  br i1 true, label %w_b_8, label %w_e_9
w_b_8:
  %r30 = load ptr, ptr %r1
  %r31 = load ptr, ptr %r2
  %r32 = load i64, ptr %r29
  %r33 = call i64 @bs_str_index_of_from(ptr %r30, ptr %r31, i64 %r32)
  store i64 %r33, ptr %r34
  %r35 = load i64, ptr %r34
  %r36 = icmp slt i64 %r35, 0
  store i64 0, ptr %r37
  br i1 %r36, label %if_t_10, label %if_e_11
if_t_10:
  br label %w_e_9
if_e_11:
  br label %if_x_12
if_x_12:
  %r38 = load i64, ptr %r37
  %r39 = load i64, ptr %r28
  %r40 = add i64 %r39, 1
  store i64 %r40, ptr %r28
  %r41 = load i64, ptr %r34
  %r42 = load i64, ptr %r9
  %r43 = add i64 %r41, %r42
  store i64 %r43, ptr %r29
  br label %w_c_7
w_e_9:
  %r44 = load i64, ptr %r28
  %r45 = icmp eq i64 %r44, 0
  store i64 0, ptr %r46
  br i1 %r45, label %if_t_13, label %if_e_14
if_t_13:
  %r47 = load ptr, ptr %r1
  %r48 = icmp eq ptr %r47, null
  %r50 = xor i1 %r48, true
  store i64 0, ptr %r51
  br i1 %r50, label %if_t_16, label %if_e_17
if_t_16:
  %r52 = load ptr, ptr %r1
  call void @bs_inc_rc(ptr %r52)
  %r53 = load ptr, ptr %r1
  ret ptr %r53
if_e_17:
  br label %if_x_18
if_x_18:
  %r54 = load i64, ptr %r51
  %r55 = inttoptr i64 %r54 to ptr
  %r56 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r56
if_e_14:
  br label %if_x_15
if_x_15:
  %r57 = load i64, ptr %r46
  %r58 = inttoptr i64 %r57 to ptr
  %r60 = load i64, ptr %r12
  %r61 = load i64, ptr %r9
  %r62 = icmp sgt i64 %r60, %r61
  store i1 %r62, ptr %r59
  br i1 %r62, label %sc_rhs_19, label %sc_end_20
sc_rhs_19:
  %r63 = load i64, ptr %r12
  %r64 = load i64, ptr %r9
  %r65 = sub i64 %r63, %r64
  %r66 = load i64, ptr %r6
  %r67 = sub i64 2147483647, %r66
  %r68 = load i64, ptr %r28
  %r69 = sdiv i64 %r67, %r68
  %r70 = icmp sgt i64 %r65, %r69
  store i1 %r70, ptr %r59
  br label %sc_end_20
sc_end_20:
  %r71 = load i1, ptr %r59
  store i64 0, ptr %r72
  br i1 %r71, label %if_t_21, label %if_e_22
if_t_21:
  %r73 = trunc i64 1 to i32
  call void @exit(i32 %r73)
  store i64 0, ptr %r72
  br label %if_x_23
if_e_22:
  br label %if_x_23
if_x_23:
  %r74 = load i64, ptr %r72
  %r75 = load i64, ptr %r6
  %r76 = load i64, ptr %r28
  %r77 = load i64, ptr %r12
  %r78 = load i64, ptr %r9
  %r79 = sub i64 %r77, %r78
  %r80 = mul i64 %r76, %r79
  %r81 = add i64 %r75, %r80
  store i64 %r81, ptr %r82
  %r83 = trunc i64 1 to i32
  %r84 = load i64, ptr %r82
  %r85 = trunc i64 %r84 to i32
  %r86 = load i64, ptr %r82
  %r87 = add i64 %r86, 1
  %r88 = call ptr @bs_alloc(i32 %r83, i32 %r85, i64 %r87)
  store ptr %r88, ptr %r89
  %r90 = load ptr, ptr %r89
  %r91 = getelementptr inbounds i8, ptr %r90, i64 16
  store ptr %r91, ptr %r92
  %r93 = load ptr, ptr %r1
  %r94 = getelementptr inbounds i8, ptr %r93, i64 16
  store ptr %r94, ptr %r95
  store i64 0, ptr %r96
  store i64 0, ptr %r29
  br label %w_c_24
w_c_24:
  br i1 true, label %w_b_25, label %w_e_26
w_b_25:
  %r97 = load ptr, ptr %r1
  %r98 = load ptr, ptr %r2
  %r99 = load i64, ptr %r29
  %r100 = call i64 @bs_str_index_of_from(ptr %r97, ptr %r98, i64 %r99)
  store i64 %r100, ptr %r101
  %r102 = load i64, ptr %r101
  %r103 = icmp slt i64 %r102, 0
  store i64 0, ptr %r104
  br i1 %r103, label %if_t_27, label %if_e_28
if_t_27:
  br label %w_e_26
if_e_28:
  br label %if_x_29
if_x_29:
  %r105 = load i64, ptr %r104
  %r106 = load i64, ptr %r101
  %r107 = load i64, ptr %r29
  %r108 = sub i64 %r106, %r107
  store i64 %r108, ptr %r109
  %r110 = load i64, ptr %r109
  %r111 = icmp sgt i64 %r110, 0
  store i64 0, ptr %r112
  br i1 %r111, label %if_t_30, label %if_e_31
if_t_30:
  %r113 = load ptr, ptr %r92
  %r114 = load i64, ptr %r96
  %r115 = getelementptr inbounds i8, ptr %r113, i64 %r114
  %r116 = load ptr, ptr %r95
  %r117 = load i64, ptr %r29
  %r118 = getelementptr inbounds i8, ptr %r116, i64 %r117
  %r119 = load i64, ptr %r109
  %r120 = call ptr @memcpy(ptr %r115, ptr %r118, i64 %r119)
  store ptr %r120, ptr %r121
  %r122 = load i64, ptr %r96
  %r123 = load i64, ptr %r109
  %r124 = add i64 %r122, %r123
  store i64 %r124, ptr %r96
  store i64 0, ptr %r112
  br label %if_x_32
if_e_31:
  br label %if_x_32
if_x_32:
  %r125 = load i64, ptr %r112
  %r126 = load i64, ptr %r12
  %r127 = icmp sgt i64 %r126, 0
  store i64 0, ptr %r128
  br i1 %r127, label %if_t_33, label %if_e_34
if_t_33:
  %r129 = load ptr, ptr %r92
  %r130 = load i64, ptr %r96
  %r131 = getelementptr inbounds i8, ptr %r129, i64 %r130
  %r132 = load ptr, ptr %r3
  %r133 = getelementptr inbounds i8, ptr %r132, i64 16
  %r134 = load i64, ptr %r12
  %r135 = call ptr @memcpy(ptr %r131, ptr %r133, i64 %r134)
  store ptr %r135, ptr %r136
  %r137 = load i64, ptr %r96
  %r138 = load i64, ptr %r12
  %r139 = add i64 %r137, %r138
  store i64 %r139, ptr %r96
  store i64 0, ptr %r128
  br label %if_x_35
if_e_34:
  br label %if_x_35
if_x_35:
  %r140 = load i64, ptr %r128
  %r141 = load i64, ptr %r101
  %r142 = load i64, ptr %r9
  %r143 = add i64 %r141, %r142
  store i64 %r143, ptr %r29
  br label %w_c_24
w_e_26:
  %r144 = load i64, ptr %r6
  %r145 = load i64, ptr %r29
  %r146 = sub i64 %r144, %r145
  store i64 %r146, ptr %r147
  %r148 = load i64, ptr %r147
  %r149 = icmp sgt i64 %r148, 0
  store i64 0, ptr %r150
  br i1 %r149, label %if_t_36, label %if_e_37
if_t_36:
  %r151 = load ptr, ptr %r92
  %r152 = load i64, ptr %r96
  %r153 = getelementptr inbounds i8, ptr %r151, i64 %r152
  %r154 = load ptr, ptr %r95
  %r155 = load i64, ptr %r29
  %r156 = getelementptr inbounds i8, ptr %r154, i64 %r155
  %r157 = load i64, ptr %r147
  %r158 = call ptr @memcpy(ptr %r153, ptr %r156, i64 %r157)
  store ptr %r158, ptr %r159
  %r160 = load i64, ptr %r96
  %r161 = load i64, ptr %r147
  %r162 = add i64 %r160, %r161
  store i64 %r162, ptr %r96
  store i64 0, ptr %r150
  br label %if_x_38
if_e_37:
  br label %if_x_38
if_x_38:
  %r163 = load i64, ptr %r150
  %r164 = load ptr, ptr %r92
  %r165 = load i64, ptr %r96
  %r166 = getelementptr inbounds i8, ptr %r164, i64 %r165
  %r167 = trunc i64 0 to i8
  store i8 %r167, ptr %r166
  %r168 = load ptr, ptr %r89
  ret ptr %r168
}

define ptr @bs_int_to_str(i64 %arg_v) {
entry:
  %r1 = alloca i64
  %r5 = alloca ptr
  %r8 = alloca ptr
  %r9 = alloca i64
  %r12 = alloca i64
  %r19 = alloca i64
  %r28 = alloca i64
  %r42 = alloca i64
  %r45 = alloca i64
  %r54 = alloca i64
  %r60 = alloca i64
  %r77 = alloca i64
  %r82 = alloca i64
  %r96 = alloca i64
  %r99 = alloca i64
  %r108 = alloca i64
  %r114 = alloca i64
  store i64 %arg_v, ptr %r1
  %r2 = trunc i64 1 to i32
  %r3 = trunc i64 0 to i32
  %r4 = call ptr @bs_alloc(i32 %r2, i32 %r3, i64 32)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  store ptr %r7, ptr %r8
  store i64 0, ptr %r9
  %r10 = load i64, ptr %r1
  %r11 = icmp slt i64 %r10, 0
  store i64 0, ptr %r12
  br i1 %r11, label %if_t_1, label %if_e_2
if_t_1:
  %r13 = load ptr, ptr %r8
  %r14 = getelementptr inbounds i8, ptr %r13, i64 0
  %r15 = trunc i64 45 to i8
  store i8 %r15, ptr %r14
  store i64 1, ptr %r9
  %r16 = load i64, ptr %r1
  %r17 = srem i64 %r16, 10
  %r18 = sub i64 0, %r17
  store i64 %r18, ptr %r19
  %r20 = load ptr, ptr %r8
  %r21 = getelementptr inbounds i8, ptr %r20, i64 1
  %r22 = load i64, ptr %r19
  %r23 = add i64 48, %r22
  %r24 = trunc i64 %r23 to i8
  store i8 %r24, ptr %r21
  store i64 2, ptr %r9
  %r25 = load i64, ptr %r1
  %r26 = sdiv i64 %r25, 10
  %r27 = sub i64 0, %r26
  store i64 %r27, ptr %r28
  br label %w_c_4
w_c_4:
  %r29 = load i64, ptr %r28
  %r30 = icmp sgt i64 %r29, 0
  br i1 %r30, label %w_b_5, label %w_e_6
w_b_5:
  %r31 = load ptr, ptr %r8
  %r32 = load i64, ptr %r9
  %r33 = getelementptr inbounds i8, ptr %r31, i64 %r32
  %r34 = load i64, ptr %r28
  %r35 = srem i64 %r34, 10
  %r36 = add i64 48, %r35
  %r37 = trunc i64 %r36 to i8
  store i8 %r37, ptr %r33
  %r38 = load i64, ptr %r9
  %r39 = add i64 %r38, 1
  store i64 %r39, ptr %r9
  %r40 = load i64, ptr %r28
  %r41 = sdiv i64 %r40, 10
  store i64 %r41, ptr %r28
  br label %w_c_4
w_e_6:
  store i64 1, ptr %r42
  %r43 = load i64, ptr %r9
  %r44 = sub i64 %r43, 1
  store i64 %r44, ptr %r45
  br label %w_c_7
w_c_7:
  %r46 = load i64, ptr %r42
  %r47 = load i64, ptr %r45
  %r48 = icmp slt i64 %r46, %r47
  br i1 %r48, label %w_b_8, label %w_e_9
w_b_8:
  %r49 = load ptr, ptr %r8
  %r50 = load i64, ptr %r42
  %r51 = getelementptr inbounds i8, ptr %r49, i64 %r50
  %r52 = load i8, ptr %r51
  %r53 = zext i8 %r52 to i64
  store i64 %r53, ptr %r54
  %r55 = load ptr, ptr %r8
  %r56 = load i64, ptr %r45
  %r57 = getelementptr inbounds i8, ptr %r55, i64 %r56
  %r58 = load i8, ptr %r57
  %r59 = zext i8 %r58 to i64
  store i64 %r59, ptr %r60
  %r61 = load ptr, ptr %r8
  %r62 = load i64, ptr %r42
  %r63 = getelementptr inbounds i8, ptr %r61, i64 %r62
  %r64 = load i64, ptr %r60
  %r65 = trunc i64 %r64 to i8
  store i8 %r65, ptr %r63
  %r66 = load ptr, ptr %r8
  %r67 = load i64, ptr %r45
  %r68 = getelementptr inbounds i8, ptr %r66, i64 %r67
  %r69 = load i64, ptr %r54
  %r70 = trunc i64 %r69 to i8
  store i8 %r70, ptr %r68
  %r71 = load i64, ptr %r42
  %r72 = add i64 %r71, 1
  store i64 %r72, ptr %r42
  %r73 = load i64, ptr %r45
  %r74 = sub i64 %r73, 1
  store i64 %r74, ptr %r45
  br label %w_c_7
w_e_9:
  store i64 0, ptr %r12
  br label %if_x_3
if_e_2:
  %r75 = load i64, ptr %r1
  %r76 = icmp eq i64 %r75, 0
  store i64 0, ptr %r77
  br i1 %r76, label %if_t_10, label %if_e_11
if_t_10:
  %r78 = load ptr, ptr %r8
  %r79 = getelementptr inbounds i8, ptr %r78, i64 0
  %r80 = trunc i64 48 to i8
  store i8 %r80, ptr %r79
  store i64 1, ptr %r9
  store i64 0, ptr %r77
  br label %if_x_12
if_e_11:
  %r81 = load i64, ptr %r1
  store i64 %r81, ptr %r82
  br label %w_c_13
w_c_13:
  %r83 = load i64, ptr %r82
  %r84 = icmp sgt i64 %r83, 0
  br i1 %r84, label %w_b_14, label %w_e_15
w_b_14:
  %r85 = load ptr, ptr %r8
  %r86 = load i64, ptr %r9
  %r87 = getelementptr inbounds i8, ptr %r85, i64 %r86
  %r88 = load i64, ptr %r82
  %r89 = srem i64 %r88, 10
  %r90 = add i64 48, %r89
  %r91 = trunc i64 %r90 to i8
  store i8 %r91, ptr %r87
  %r92 = load i64, ptr %r9
  %r93 = add i64 %r92, 1
  store i64 %r93, ptr %r9
  %r94 = load i64, ptr %r82
  %r95 = sdiv i64 %r94, 10
  store i64 %r95, ptr %r82
  br label %w_c_13
w_e_15:
  store i64 0, ptr %r96
  %r97 = load i64, ptr %r9
  %r98 = sub i64 %r97, 1
  store i64 %r98, ptr %r99
  br label %w_c_16
w_c_16:
  %r100 = load i64, ptr %r96
  %r101 = load i64, ptr %r99
  %r102 = icmp slt i64 %r100, %r101
  br i1 %r102, label %w_b_17, label %w_e_18
w_b_17:
  %r103 = load ptr, ptr %r8
  %r104 = load i64, ptr %r96
  %r105 = getelementptr inbounds i8, ptr %r103, i64 %r104
  %r106 = load i8, ptr %r105
  %r107 = zext i8 %r106 to i64
  store i64 %r107, ptr %r108
  %r109 = load ptr, ptr %r8
  %r110 = load i64, ptr %r99
  %r111 = getelementptr inbounds i8, ptr %r109, i64 %r110
  %r112 = load i8, ptr %r111
  %r113 = zext i8 %r112 to i64
  store i64 %r113, ptr %r114
  %r115 = load ptr, ptr %r8
  %r116 = load i64, ptr %r96
  %r117 = getelementptr inbounds i8, ptr %r115, i64 %r116
  %r118 = load i64, ptr %r114
  %r119 = trunc i64 %r118 to i8
  store i8 %r119, ptr %r117
  %r120 = load ptr, ptr %r8
  %r121 = load i64, ptr %r99
  %r122 = getelementptr inbounds i8, ptr %r120, i64 %r121
  %r123 = load i64, ptr %r108
  %r124 = trunc i64 %r123 to i8
  store i8 %r124, ptr %r122
  %r125 = load i64, ptr %r96
  %r126 = add i64 %r125, 1
  store i64 %r126, ptr %r96
  %r127 = load i64, ptr %r99
  %r128 = sub i64 %r127, 1
  store i64 %r128, ptr %r99
  br label %w_c_16
w_e_18:
  store i64 0, ptr %r77
  br label %if_x_12
if_x_12:
  %r129 = load i64, ptr %r77
  store i64 %r129, ptr %r12
  br label %if_x_3
if_x_3:
  %r130 = load i64, ptr %r12
  %r131 = load ptr, ptr %r8
  %r132 = load i64, ptr %r9
  %r133 = getelementptr inbounds i8, ptr %r131, i64 %r132
  %r134 = trunc i64 0 to i8
  store i8 %r134, ptr %r133
  %r135 = load ptr, ptr %r5
  %r136 = getelementptr inbounds i8, ptr %r135, i64 12
  %r137 = load i64, ptr %r9
  %r138 = trunc i64 %r137 to i32
  store i32 %r138, ptr %r136
  %r139 = load ptr, ptr %r5
  ret ptr %r139
}

define ptr @bs_str_to_int(ptr %arg_a) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r7 = alloca i64
  %r13 = alloca ptr
  %r14 = alloca i64
  %r15 = alloca i1
  %r31 = alloca i64
  %r35 = alloca i1
  %r41 = alloca i64
  %r44 = alloca i64
  %r49 = alloca i64
  %r57 = alloca i64
  %r66 = alloca i64
  %r67 = alloca i1
  %r73 = alloca i64
  %r77 = alloca i64
  %r86 = alloca i64
  %r87 = alloca i1
  %r93 = alloca i64
  %r96 = alloca i64
  %r110 = alloca i1
  %r126 = alloca i64
  store ptr %arg_a, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r2)
  store i64 %r3, ptr %r4
  %r5 = load i64, ptr %r4
  %r6 = icmp eq i64 %r5, 0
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
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 16
  store ptr %r12, ptr %r13
  store i64 0, ptr %r14
  br label %w_c_4
w_c_4:
  %r16 = load i64, ptr %r14
  %r17 = load i64, ptr %r4
  %r18 = icmp slt i64 %r16, %r17
  store i1 %r18, ptr %r15
  br i1 %r18, label %sc_rhs_7, label %sc_end_8
sc_rhs_7:
  %r19 = load ptr, ptr %r13
  %r20 = load i64, ptr %r14
  %r21 = getelementptr inbounds i8, ptr %r19, i64 %r20
  %r22 = load i8, ptr %r21
  %r23 = zext i8 %r22 to i64
  %r24 = call i1 @bs_fn_runtime_bs_str_bs_is_ws(i64 %r23)
  store i1 %r24, ptr %r15
  br label %sc_end_8
sc_end_8:
  %r25 = load i1, ptr %r15
  br i1 %r25, label %w_b_5, label %w_e_6
w_b_5:
  %r26 = load i64, ptr %r14
  %r27 = add i64 %r26, 1
  store i64 %r27, ptr %r14
  br label %w_c_4
w_e_6:
  %r28 = load i64, ptr %r14
  %r29 = load i64, ptr %r4
  %r30 = icmp sge i64 %r28, %r29
  store i64 0, ptr %r31
  br i1 %r30, label %if_t_9, label %if_e_10
if_t_9:
  %r32 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r32
if_e_10:
  br label %if_x_11
if_x_11:
  %r33 = load i64, ptr %r31
  %r34 = inttoptr i64 %r33 to ptr
  store i1 false, ptr %r35
  %r36 = load ptr, ptr %r13
  %r37 = load i64, ptr %r14
  %r38 = getelementptr inbounds i8, ptr %r36, i64 %r37
  %r39 = load i8, ptr %r38
  %r40 = zext i8 %r39 to i64
  store i64 %r40, ptr %r41
  %r42 = load i64, ptr %r41
  %r43 = icmp eq i64 %r42, 45
  store i64 0, ptr %r44
  br i1 %r43, label %if_t_12, label %if_e_13
if_t_12:
  store i1 true, ptr %r35
  %r45 = load i64, ptr %r14
  %r46 = add i64 %r45, 1
  store i64 %r46, ptr %r14
  store i64 0, ptr %r44
  br label %if_x_14
if_e_13:
  %r47 = load i64, ptr %r41
  %r48 = icmp eq i64 %r47, 43
  store i64 0, ptr %r49
  br i1 %r48, label %if_t_15, label %if_e_16
if_t_15:
  %r50 = load i64, ptr %r14
  %r51 = add i64 %r50, 1
  store i64 %r51, ptr %r14
  store i64 0, ptr %r49
  br label %if_x_17
if_e_16:
  br label %if_x_17
if_x_17:
  %r52 = load i64, ptr %r49
  store i64 %r52, ptr %r44
  br label %if_x_14
if_x_14:
  %r53 = load i64, ptr %r44
  %r54 = load i64, ptr %r14
  %r55 = load i64, ptr %r4
  %r56 = icmp sge i64 %r54, %r55
  store i64 0, ptr %r57
  br i1 %r56, label %if_t_18, label %if_e_19
if_t_18:
  %r58 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r58
if_e_19:
  br label %if_x_20
if_x_20:
  %r59 = load i64, ptr %r57
  %r60 = inttoptr i64 %r59 to ptr
  %r61 = load ptr, ptr %r13
  %r62 = load i64, ptr %r14
  %r63 = getelementptr inbounds i8, ptr %r61, i64 %r62
  %r64 = load i8, ptr %r63
  %r65 = zext i8 %r64 to i64
  store i64 %r65, ptr %r66
  %r68 = load i64, ptr %r66
  %r69 = icmp slt i64 %r68, 48
  store i1 %r69, ptr %r67
  br i1 %r69, label %sc_end_22, label %sc_rhs_21
sc_rhs_21:
  %r70 = load i64, ptr %r66
  %r71 = icmp sgt i64 %r70, 57
  store i1 %r71, ptr %r67
  br label %sc_end_22
sc_end_22:
  %r72 = load i1, ptr %r67
  store i64 0, ptr %r73
  br i1 %r72, label %if_t_23, label %if_e_24
if_t_23:
  %r74 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r74
if_e_24:
  br label %if_x_25
if_x_25:
  %r75 = load i64, ptr %r73
  %r76 = inttoptr i64 %r75 to ptr
  store i64 0, ptr %r77
  br label %w_c_26
w_c_26:
  %r78 = load i64, ptr %r14
  %r79 = load i64, ptr %r4
  %r80 = icmp slt i64 %r78, %r79
  br i1 %r80, label %w_b_27, label %w_e_28
w_b_27:
  %r81 = load ptr, ptr %r13
  %r82 = load i64, ptr %r14
  %r83 = getelementptr inbounds i8, ptr %r81, i64 %r82
  %r84 = load i8, ptr %r83
  %r85 = zext i8 %r84 to i64
  store i64 %r85, ptr %r86
  %r88 = load i64, ptr %r86
  %r89 = icmp slt i64 %r88, 48
  store i1 %r89, ptr %r87
  br i1 %r89, label %sc_end_30, label %sc_rhs_29
sc_rhs_29:
  %r90 = load i64, ptr %r86
  %r91 = icmp sgt i64 %r90, 57
  store i1 %r91, ptr %r87
  br label %sc_end_30
sc_end_30:
  %r92 = load i1, ptr %r87
  store i64 0, ptr %r93
  br i1 %r92, label %if_t_31, label %if_e_32
if_t_31:
  br label %w_e_28
if_e_32:
  br label %if_x_33
if_x_33:
  %r94 = load i64, ptr %r93
  %r95 = load i1, ptr %r35
  store i64 0, ptr %r96
  br i1 %r95, label %if_t_34, label %if_e_35
if_t_34:
  %r97 = load i64, ptr %r77
  %r98 = mul i64 %r97, 10
  %r99 = load i64, ptr %r86
  %r100 = sub i64 %r99, 48
  %r101 = sub i64 %r98, %r100
  store i64 %r101, ptr %r77
  store i64 0, ptr %r96
  br label %if_x_36
if_e_35:
  %r102 = load i64, ptr %r77
  %r103 = mul i64 %r102, 10
  %r104 = load i64, ptr %r86
  %r105 = sub i64 %r104, 48
  %r106 = add i64 %r103, %r105
  store i64 %r106, ptr %r77
  store i64 0, ptr %r96
  br label %if_x_36
if_x_36:
  %r107 = load i64, ptr %r96
  %r108 = load i64, ptr %r14
  %r109 = add i64 %r108, 1
  store i64 %r109, ptr %r14
  br label %w_c_26
w_e_28:
  br label %w_c_37
w_c_37:
  %r111 = load i64, ptr %r14
  %r112 = load i64, ptr %r4
  %r113 = icmp slt i64 %r111, %r112
  store i1 %r113, ptr %r110
  br i1 %r113, label %sc_rhs_40, label %sc_end_41
sc_rhs_40:
  %r114 = load ptr, ptr %r13
  %r115 = load i64, ptr %r14
  %r116 = getelementptr inbounds i8, ptr %r114, i64 %r115
  %r117 = load i8, ptr %r116
  %r118 = zext i8 %r117 to i64
  %r119 = call i1 @bs_fn_runtime_bs_str_bs_is_ws(i64 %r118)
  store i1 %r119, ptr %r110
  br label %sc_end_41
sc_end_41:
  %r120 = load i1, ptr %r110
  br i1 %r120, label %w_b_38, label %w_e_39
w_b_38:
  %r121 = load i64, ptr %r14
  %r122 = add i64 %r121, 1
  store i64 %r122, ptr %r14
  br label %w_c_37
w_e_39:
  %r123 = load i64, ptr %r14
  %r124 = load i64, ptr %r4
  %r125 = icmp ne i64 %r123, %r124
  store i64 0, ptr %r126
  br i1 %r125, label %if_t_42, label %if_e_43
if_t_42:
  %r127 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r127
if_e_43:
  br label %if_x_44
if_x_44:
  %r128 = load i64, ptr %r126
  %r129 = inttoptr i64 %r128 to ptr
  %r130 = load i64, ptr %r77
  %r131 = call ptr @bs_enum_new(i64 1, i64 %r130)
  ret ptr %r131
}

define ptr @bs_str_split(ptr %arg_a, ptr %arg_sep) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r5 = alloca i64
  %r8 = alloca i64
  %r11 = alloca i64
  %r13 = alloca ptr
  %r16 = alloca i64
  %r26 = alloca ptr
  %r34 = alloca i64
  %r35 = alloca i64
  %r40 = alloca i64
  %r43 = alloca i64
  %r52 = alloca ptr
  %r56 = alloca ptr
  %r57 = alloca i64
  %r62 = alloca i64
  %r65 = alloca i64
  %r70 = alloca i64
  %r84 = alloca ptr
  %r98 = alloca i64
  %r112 = alloca ptr
  store ptr %arg_a, ptr %r1
  store ptr %arg_sep, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r3)
  store i64 %r4, ptr %r5
  %r6 = load ptr, ptr %r2
  %r7 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r6)
  store i64 %r7, ptr %r8
  %r9 = load i64, ptr %r8
  %r10 = icmp eq i64 %r9, 0
  store i64 0, ptr %r11
  br i1 %r10, label %if_t_1, label %if_e_2
if_t_1:
  %r12 = call ptr @bs_list_alloc(i64 1)
  store ptr %r12, ptr %r13
  %r14 = load i64, ptr %r5
  %r15 = icmp sgt i64 %r14, 0
  store i64 0, ptr %r16
  br i1 %r15, label %if_t_4, label %if_e_5
if_t_4:
  %r17 = load ptr, ptr %r1
  %r18 = getelementptr inbounds i8, ptr %r17, i64 16
  %r19 = load i64, ptr %r5
  %r20 = call ptr @bs_str_new(ptr %r18, i64 %r19)
  %r21 = ptrtoint ptr %r20 to i64
  store i64 %r21, ptr %r16
  br label %if_x_6
if_e_5:
  %r22 = call ptr @bs_str_new(ptr null, i64 0)
  %r23 = ptrtoint ptr %r22 to i64
  store i64 %r23, ptr %r16
  br label %if_x_6
if_x_6:
  %r24 = load i64, ptr %r16
  %r25 = inttoptr i64 %r24 to ptr
  store ptr %r25, ptr %r26
  %r27 = load ptr, ptr %r13
  %r28 = getelementptr inbounds i8, ptr %r27, i64 24
  %r29 = load ptr, ptr %r28
  %r30 = load ptr, ptr %r26
  store ptr %r30, ptr %r29
  %r31 = load ptr, ptr %r13
  ret ptr %r31
if_e_2:
  br label %if_x_3
if_x_3:
  %r32 = load i64, ptr %r11
  %r33 = inttoptr i64 %r32 to ptr
  store i64 1, ptr %r34
  store i64 0, ptr %r35
  br label %w_c_7
w_c_7:
  br i1 true, label %w_b_8, label %w_e_9
w_b_8:
  %r36 = load ptr, ptr %r1
  %r37 = load ptr, ptr %r2
  %r38 = load i64, ptr %r35
  %r39 = call i64 @bs_str_index_of_from(ptr %r36, ptr %r37, i64 %r38)
  store i64 %r39, ptr %r40
  %r41 = load i64, ptr %r40
  %r42 = icmp slt i64 %r41, 0
  store i64 0, ptr %r43
  br i1 %r42, label %if_t_10, label %if_e_11
if_t_10:
  br label %w_e_9
if_e_11:
  br label %if_x_12
if_x_12:
  %r44 = load i64, ptr %r43
  %r45 = load i64, ptr %r34
  %r46 = add i64 %r45, 1
  store i64 %r46, ptr %r34
  %r47 = load i64, ptr %r40
  %r48 = load i64, ptr %r8
  %r49 = add i64 %r47, %r48
  store i64 %r49, ptr %r35
  br label %w_c_7
w_e_9:
  %r50 = load i64, ptr %r34
  %r51 = call ptr @bs_list_alloc(i64 %r50)
  store ptr %r51, ptr %r52
  %r53 = load ptr, ptr %r52
  %r54 = getelementptr inbounds i8, ptr %r53, i64 24
  %r55 = load ptr, ptr %r54
  store ptr %r55, ptr %r56
  store i64 0, ptr %r57
  store i64 0, ptr %r35
  br label %w_c_13
w_c_13:
  br i1 true, label %w_b_14, label %w_e_15
w_b_14:
  %r58 = load ptr, ptr %r1
  %r59 = load ptr, ptr %r2
  %r60 = load i64, ptr %r35
  %r61 = call i64 @bs_str_index_of_from(ptr %r58, ptr %r59, i64 %r60)
  store i64 %r61, ptr %r62
  %r63 = load i64, ptr %r62
  %r64 = icmp slt i64 %r63, 0
  store i64 0, ptr %r65
  br i1 %r64, label %if_t_16, label %if_e_17
if_t_16:
  br label %w_e_15
if_e_17:
  br label %if_x_18
if_x_18:
  %r66 = load i64, ptr %r65
  %r67 = load i64, ptr %r62
  %r68 = load i64, ptr %r35
  %r69 = icmp sgt i64 %r67, %r68
  store i64 0, ptr %r70
  br i1 %r69, label %if_t_19, label %if_e_20
if_t_19:
  %r71 = load ptr, ptr %r1
  %r72 = load i64, ptr %r35
  %r73 = add i64 16, %r72
  %r74 = getelementptr inbounds i8, ptr %r71, i64 %r73
  %r75 = load i64, ptr %r62
  %r76 = load i64, ptr %r35
  %r77 = sub i64 %r75, %r76
  %r78 = call ptr @bs_str_new(ptr %r74, i64 %r77)
  %r79 = ptrtoint ptr %r78 to i64
  store i64 %r79, ptr %r70
  br label %if_x_21
if_e_20:
  %r80 = call ptr @bs_str_new(ptr null, i64 0)
  %r81 = ptrtoint ptr %r80 to i64
  store i64 %r81, ptr %r70
  br label %if_x_21
if_x_21:
  %r82 = load i64, ptr %r70
  %r83 = inttoptr i64 %r82 to ptr
  store ptr %r83, ptr %r84
  %r85 = load ptr, ptr %r56
  %r86 = load i64, ptr %r57
  %r87 = mul i64 %r86, 8
  %r88 = getelementptr inbounds i8, ptr %r85, i64 %r87
  %r89 = load ptr, ptr %r84
  store ptr %r89, ptr %r88
  %r90 = load i64, ptr %r57
  %r91 = add i64 %r90, 1
  store i64 %r91, ptr %r57
  %r92 = load i64, ptr %r62
  %r93 = load i64, ptr %r8
  %r94 = add i64 %r92, %r93
  store i64 %r94, ptr %r35
  br label %w_c_13
w_e_15:
  %r95 = load i64, ptr %r5
  %r96 = load i64, ptr %r35
  %r97 = icmp sgt i64 %r95, %r96
  store i64 0, ptr %r98
  br i1 %r97, label %if_t_22, label %if_e_23
if_t_22:
  %r99 = load ptr, ptr %r1
  %r100 = load i64, ptr %r35
  %r101 = add i64 16, %r100
  %r102 = getelementptr inbounds i8, ptr %r99, i64 %r101
  %r103 = load i64, ptr %r5
  %r104 = load i64, ptr %r35
  %r105 = sub i64 %r103, %r104
  %r106 = call ptr @bs_str_new(ptr %r102, i64 %r105)
  %r107 = ptrtoint ptr %r106 to i64
  store i64 %r107, ptr %r98
  br label %if_x_24
if_e_23:
  %r108 = call ptr @bs_str_new(ptr null, i64 0)
  %r109 = ptrtoint ptr %r108 to i64
  store i64 %r109, ptr %r98
  br label %if_x_24
if_x_24:
  %r110 = load i64, ptr %r98
  %r111 = inttoptr i64 %r110 to ptr
  store ptr %r111, ptr %r112
  %r113 = load ptr, ptr %r56
  %r114 = load i64, ptr %r57
  %r115 = mul i64 %r114, 8
  %r116 = getelementptr inbounds i8, ptr %r113, i64 %r115
  %r117 = load ptr, ptr %r112
  store ptr %r117, ptr %r116
  %r118 = load ptr, ptr %r52
  ret ptr %r118
}

define ptr @bs_str_lines(ptr %arg_a) {
entry:
  %r1 = alloca ptr
  %r5 = alloca ptr
  %r15 = alloca ptr
  store ptr %arg_a, ptr %r1
  %r2 = trunc i64 1 to i32
  %r3 = trunc i64 1 to i32
  %r4 = call ptr @bs_alloc(i32 %r2, i32 %r3, i64 2)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  %r8 = trunc i64 10 to i8
  store i8 %r8, ptr %r7
  %r9 = load ptr, ptr %r5
  %r10 = getelementptr inbounds i8, ptr %r9, i64 17
  %r11 = trunc i64 0 to i8
  store i8 %r11, ptr %r10
  %r12 = load ptr, ptr %r1
  %r13 = load ptr, ptr %r5
  %r14 = call ptr @bs_str_split(ptr %r12, ptr %r13)
  store ptr %r14, ptr %r15
  %r16 = load ptr, ptr %r5
  call void @bs_dec_rc(ptr %r16)
  %r17 = load ptr, ptr %r15
  ret ptr %r17
}

define ptr @bs_arena_persist_str(ptr %arg_s_ptr) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r7 = alloca i64
  %r15 = alloca ptr
  %r18 = alloca i64
  %r31 = alloca ptr
  %r37 = alloca ptr
  store ptr %arg_s_ptr, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r2)
  store i64 %r3, ptr %r4
  %r5 = load i64, ptr %r4
  %r6 = icmp sle i64 %r5, 0
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  %r8 = call ptr @bs_str_new(ptr null, i64 0)
  ret ptr %r8
if_e_2:
  br label %if_x_3
if_x_3:
  %r9 = load i64, ptr %r7
  %r10 = inttoptr i64 %r9 to ptr
  %r11 = load i64, ptr %r4
  %r12 = add i64 16, %r11
  %r13 = add i64 %r12, 1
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
  store i64 1, ptr %r21
  %r22 = load ptr, ptr %r15
  %r23 = getelementptr inbounds i8, ptr %r22, i64 8
  %r24 = trunc i64 1 to i32
  store i32 %r24, ptr %r23
  %r25 = load ptr, ptr %r15
  %r26 = getelementptr inbounds i8, ptr %r25, i64 12
  %r27 = load i64, ptr %r4
  %r28 = trunc i64 %r27 to i32
  store i32 %r28, ptr %r26
  %r29 = load ptr, ptr %r15
  %r30 = getelementptr inbounds i8, ptr %r29, i64 16
  store ptr %r30, ptr %r31
  %r32 = load ptr, ptr %r31
  %r33 = load ptr, ptr %r1
  %r34 = getelementptr inbounds i8, ptr %r33, i64 16
  %r35 = load i64, ptr %r4
  %r36 = call ptr @memcpy(ptr %r32, ptr %r34, i64 %r35)
  store ptr %r36, ptr %r37
  %r38 = load ptr, ptr %r31
  %r39 = load i64, ptr %r4
  %r40 = getelementptr inbounds i8, ptr %r38, i64 %r39
  %r41 = trunc i64 0 to i8
  store i8 %r41, ptr %r40
  %r42 = load ptr, ptr %r15
  ret ptr %r42
}

define ptr @bs_arena_persist_bytes(ptr %arg_b_ptr) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r7 = alloca i64
  %r10 = alloca i64
  %r14 = alloca ptr
  %r17 = alloca i64
  %r30 = alloca i64
  %r37 = alloca ptr
  store ptr %arg_b_ptr, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = call i64 @bs_fn_runtime_bs_str_bs_str_len_raw(ptr %r2)
  store i64 %r3, ptr %r4
  %r5 = load i64, ptr %r4
  %r6 = icmp sgt i64 %r5, 0
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  %r8 = load i64, ptr %r4
  store i64 %r8, ptr %r7
  br label %if_x_3
if_e_2:
  store i64 0, ptr %r7
  br label %if_x_3
if_x_3:
  %r9 = load i64, ptr %r7
  store i64 %r9, ptr %r10
  %r11 = load i64, ptr %r10
  %r12 = add i64 16, %r11
  %r13 = call ptr @malloc(i64 %r12)
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r14
  %r16 = icmp eq ptr %r15, null
  store i64 0, ptr %r17
  br i1 %r16, label %if_t_4, label %if_e_5
if_t_4:
  %r18 = trunc i64 1 to i32
  call void @exit(i32 %r18)
  store i64 0, ptr %r17
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r19 = load i64, ptr %r17
  %r20 = load ptr, ptr %r14
  store i64 1, ptr %r20
  %r21 = load ptr, ptr %r14
  %r22 = getelementptr inbounds i8, ptr %r21, i64 8
  %r23 = trunc i64 2 to i32
  store i32 %r23, ptr %r22
  %r24 = load ptr, ptr %r14
  %r25 = getelementptr inbounds i8, ptr %r24, i64 12
  %r26 = load i64, ptr %r4
  %r27 = trunc i64 %r26 to i32
  store i32 %r27, ptr %r25
  %r28 = load i64, ptr %r4
  %r29 = icmp sgt i64 %r28, 0
  store i64 0, ptr %r30
  br i1 %r29, label %if_t_7, label %if_e_8
if_t_7:
  %r31 = load ptr, ptr %r14
  %r32 = getelementptr inbounds i8, ptr %r31, i64 16
  %r33 = load ptr, ptr %r1
  %r34 = getelementptr inbounds i8, ptr %r33, i64 16
  %r35 = load i64, ptr %r4
  %r36 = call ptr @memcpy(ptr %r32, ptr %r34, i64 %r35)
  store ptr %r36, ptr %r37
  store i64 0, ptr %r30
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r38 = load i64, ptr %r30
  %r39 = load ptr, ptr %r14
  ret ptr %r39
}

define ptr @bs_bool_to_str(i8 %arg_v) {
entry:
  %r1 = alloca i8
  %r5 = alloca i64
  store i8 %arg_v, ptr %r1
  %r2 = load i8, ptr %r1
  %r3 = trunc i64 0 to i8
  %r4 = icmp ne i8 %r2, %r3
  store i64 0, ptr %r5
  br i1 %r4, label %if_t_1, label %if_e_2
if_t_1:
  %r6 = getelementptr inbounds i8, ptr @.str_1, i64 16
  %r7 = call ptr @bs_str_new(ptr %r6, i64 4)
  ret ptr %r7
if_e_2:
  br label %if_x_3
if_x_3:
  %r8 = load i64, ptr %r5
  %r9 = inttoptr i64 %r8 to ptr
  %r10 = getelementptr inbounds i8, ptr @.str_2, i64 16
  %r11 = call ptr @bs_str_new(ptr %r10, i64 5)
  ret ptr %r11
}

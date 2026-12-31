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
declare void @free(ptr)
declare ptr @calloc(i64, i64)
declare void @exit(i32)
declare ptr @malloc(i64)



define internal i64 @bs_fn_runtime_bs_map_bs_bs_str_hash(ptr %arg_key) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  %r11 = alloca i64
  %r14 = alloca ptr
  %r16 = alloca i64
  %r17 = alloca i64
  store ptr %arg_key, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = icmp eq ptr %r2, null
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = sub i64 0, 3750763034362895579
  ret i64 %r5
if_e_2:
  br label %if_x_3
if_x_3:
  %r6 = load i64, ptr %r4
  %r7 = load ptr, ptr %r1
  %r8 = getelementptr inbounds i8, ptr %r7, i64 12
  %r9 = load i32, ptr %r8
  %r10 = sext i32 %r9 to i64
  store i64 %r10, ptr %r11
  %r12 = load ptr, ptr %r1
  %r13 = getelementptr inbounds i8, ptr %r12, i64 16
  store ptr %r13, ptr %r14
  %r15 = sub i64 0, 3750763034362895579
  store i64 %r15, ptr %r16
  store i64 0, ptr %r17
  br label %w_c_4
w_c_4:
  %r18 = load i64, ptr %r17
  %r19 = load i64, ptr %r11
  %r20 = icmp slt i64 %r18, %r19
  br i1 %r20, label %w_b_5, label %w_e_6
w_b_5:
  %r21 = load i64, ptr %r16
  %r22 = load ptr, ptr %r14
  %r23 = load i64, ptr %r17
  %r24 = getelementptr inbounds i8, ptr %r22, i64 %r23
  %r25 = load i8, ptr %r24
  %r26 = zext i8 %r25 to i64
  %r27 = xor i64 %r21, %r26
  %r28 = mul i64 %r27, 1099511628211
  store i64 %r28, ptr %r16
  %r29 = load i64, ptr %r17
  %r30 = add i64 %r29, 1
  store i64 %r30, ptr %r17
  br label %w_c_4
w_e_6:
  %r31 = load i64, ptr %r16
  ret i64 %r31
}

define internal ptr @bs_fn_runtime_bs_map_bs_map_alloc_cap(i64 %arg_cap) {
entry:
  %r1 = alloca i64
  %r5 = alloca ptr
  %r8 = alloca ptr
  %r12 = alloca ptr
  %r16 = alloca ptr
  %r17 = alloca i1
  %r18 = alloca i1
  %r27 = alloca i64
  store i64 %arg_cap, ptr %r1
  %r2 = trunc i64 8 to i32
  %r3 = trunc i64 0 to i32
  %r4 = call ptr @bs_alloc(i32 %r2, i32 %r3, i64 48)
  store ptr %r4, ptr %r5
  %r6 = load i64, ptr %r1
  %r7 = call ptr @calloc(i64 %r6, i64 8)
  store ptr %r7, ptr %r8
  %r9 = load i64, ptr %r1
  %r10 = mul i64 %r9, 8
  %r11 = call ptr @malloc(i64 %r10)
  store ptr %r11, ptr %r12
  %r13 = load i64, ptr %r1
  %r14 = mul i64 %r13, 8
  %r15 = call ptr @malloc(i64 %r14)
  store ptr %r15, ptr %r16
  %r19 = load ptr, ptr %r8
  %r20 = icmp eq ptr %r19, null
  store i1 %r20, ptr %r18
  br i1 %r20, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r21 = load ptr, ptr %r12
  %r22 = icmp eq ptr %r21, null
  store i1 %r22, ptr %r18
  br label %sc_end_2
sc_end_2:
  %r23 = load i1, ptr %r18
  store i1 %r23, ptr %r17
  br i1 %r23, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r24 = load ptr, ptr %r16
  %r25 = icmp eq ptr %r24, null
  store i1 %r25, ptr %r17
  br label %sc_end_4
sc_end_4:
  %r26 = load i1, ptr %r17
  store i64 0, ptr %r27
  br i1 %r26, label %if_t_5, label %if_e_6
if_t_5:
  %r28 = trunc i64 1 to i32
  call void @exit(i32 %r28)
  store i64 0, ptr %r27
  br label %if_x_7
if_e_6:
  br label %if_x_7
if_x_7:
  %r29 = load i64, ptr %r27
  %r30 = load ptr, ptr %r5
  %r31 = getelementptr inbounds i8, ptr %r30, i64 16
  store i64 0, ptr %r31
  %r32 = load ptr, ptr %r5
  %r33 = getelementptr inbounds i8, ptr %r32, i64 24
  %r34 = load i64, ptr %r1
  store i64 %r34, ptr %r33
  %r35 = load ptr, ptr %r5
  %r36 = getelementptr inbounds i8, ptr %r35, i64 32
  %r37 = load ptr, ptr %r8
  store ptr %r37, ptr %r36
  %r38 = load ptr, ptr %r5
  %r39 = getelementptr inbounds i8, ptr %r38, i64 40
  %r40 = load ptr, ptr %r12
  store ptr %r40, ptr %r39
  %r41 = load ptr, ptr %r5
  %r42 = getelementptr inbounds i8, ptr %r41, i64 48
  %r43 = load ptr, ptr %r16
  store ptr %r43, ptr %r42
  %r44 = load ptr, ptr %r5
  %r45 = getelementptr inbounds i8, ptr %r44, i64 56
  store i64 0, ptr %r45
  %r46 = load ptr, ptr %r5
  ret ptr %r46
}

define internal i64 @bs_fn_runtime_bs_map_bs_map_insert_raw(ptr %arg_ks, ptr %arg_vs, ptr %arg_hs, i64 %arg_cap, ptr %arg_key, i64 %arg_val, i64 %arg_h) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca i64
  %r5 = alloca ptr
  %r6 = alloca i64
  %r7 = alloca i64
  %r10 = alloca i64
  %r14 = alloca i64
  store ptr %arg_ks, ptr %r1
  store ptr %arg_vs, ptr %r2
  store ptr %arg_hs, ptr %r3
  store i64 %arg_cap, ptr %r4
  store ptr %arg_key, ptr %r5
  store i64 %arg_val, ptr %r6
  store i64 %arg_h, ptr %r7
  %r8 = load i64, ptr %r4
  %r9 = sub i64 %r8, 1
  store i64 %r9, ptr %r10
  %r11 = load i64, ptr %r7
  %r12 = load i64, ptr %r10
  %r13 = and i64 %r11, %r12
  store i64 %r13, ptr %r14
  br label %w_c_1
w_c_1:
  %r15 = load ptr, ptr %r1
  %r16 = load i64, ptr %r14
  %r17 = mul i64 %r16, 8
  %r18 = getelementptr inbounds i8, ptr %r15, i64 %r17
  %r19 = load i64, ptr %r18
  %r20 = icmp ne i64 %r19, 0
  br i1 %r20, label %w_b_2, label %w_e_3
w_b_2:
  %r21 = load i64, ptr %r14
  %r22 = add i64 %r21, 1
  %r23 = load i64, ptr %r10
  %r24 = and i64 %r22, %r23
  store i64 %r24, ptr %r14
  br label %w_c_1
w_e_3:
  %r25 = load ptr, ptr %r1
  %r26 = load i64, ptr %r14
  %r27 = mul i64 %r26, 8
  %r28 = getelementptr inbounds i8, ptr %r25, i64 %r27
  %r29 = load ptr, ptr %r5
  store ptr %r29, ptr %r28
  %r30 = load ptr, ptr %r2
  %r31 = load i64, ptr %r14
  %r32 = mul i64 %r31, 8
  %r33 = getelementptr inbounds i8, ptr %r30, i64 %r32
  %r34 = load i64, ptr %r6
  store i64 %r34, ptr %r33
  %r35 = load ptr, ptr %r3
  %r36 = load i64, ptr %r14
  %r37 = mul i64 %r36, 8
  %r38 = getelementptr inbounds i8, ptr %r35, i64 %r37
  %r39 = load i64, ptr %r7
  store i64 %r39, ptr %r38
  ret i64 0
}

define internal i64 @bs_fn_runtime_bs_map_bs_map_rehash_inplace(ptr %arg_m, i64 %arg_ncap) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r6 = alloca i64
  %r10 = alloca ptr
  %r14 = alloca ptr
  %r18 = alloca ptr
  %r21 = alloca ptr
  %r25 = alloca ptr
  %r29 = alloca ptr
  %r30 = alloca i1
  %r31 = alloca i1
  %r40 = alloca i64
  %r43 = alloca i64
  %r44 = alloca i64
  %r53 = alloca i64
  %r54 = alloca i1
  %r60 = alloca i64
  %r90 = alloca i64
  %r97 = alloca i64
  %r104 = alloca i64
  store ptr %arg_m, ptr %r1
  store i64 %arg_ncap, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 24
  %r5 = load i64, ptr %r4
  store i64 %r5, ptr %r6
  %r7 = load ptr, ptr %r1
  %r8 = getelementptr inbounds i8, ptr %r7, i64 32
  %r9 = load ptr, ptr %r8
  store ptr %r9, ptr %r10
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 40
  %r13 = load ptr, ptr %r12
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r1
  %r16 = getelementptr inbounds i8, ptr %r15, i64 48
  %r17 = load ptr, ptr %r16
  store ptr %r17, ptr %r18
  %r19 = load i64, ptr %r2
  %r20 = call ptr @calloc(i64 %r19, i64 8)
  store ptr %r20, ptr %r21
  %r22 = load i64, ptr %r2
  %r23 = mul i64 %r22, 8
  %r24 = call ptr @malloc(i64 %r23)
  store ptr %r24, ptr %r25
  %r26 = load i64, ptr %r2
  %r27 = mul i64 %r26, 8
  %r28 = call ptr @malloc(i64 %r27)
  store ptr %r28, ptr %r29
  %r32 = load ptr, ptr %r21
  %r33 = icmp eq ptr %r32, null
  store i1 %r33, ptr %r31
  br i1 %r33, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r34 = load ptr, ptr %r25
  %r35 = icmp eq ptr %r34, null
  store i1 %r35, ptr %r31
  br label %sc_end_2
sc_end_2:
  %r36 = load i1, ptr %r31
  store i1 %r36, ptr %r30
  br i1 %r36, label %sc_end_4, label %sc_rhs_3
sc_rhs_3:
  %r37 = load ptr, ptr %r29
  %r38 = icmp eq ptr %r37, null
  store i1 %r38, ptr %r30
  br label %sc_end_4
sc_end_4:
  %r39 = load i1, ptr %r30
  store i64 0, ptr %r40
  br i1 %r39, label %if_t_5, label %if_e_6
if_t_5:
  %r41 = trunc i64 1 to i32
  call void @exit(i32 %r41)
  store i64 0, ptr %r40
  br label %if_x_7
if_e_6:
  br label %if_x_7
if_x_7:
  %r42 = load i64, ptr %r40
  store i64 0, ptr %r43
  store i64 0, ptr %r44
  br label %w_c_8
w_c_8:
  %r45 = load i64, ptr %r44
  %r46 = load i64, ptr %r6
  %r47 = icmp slt i64 %r45, %r46
  br i1 %r47, label %w_b_9, label %w_e_10
w_b_9:
  %r48 = load ptr, ptr %r10
  %r49 = load i64, ptr %r44
  %r50 = mul i64 %r49, 8
  %r51 = getelementptr inbounds i8, ptr %r48, i64 %r50
  %r52 = load i64, ptr %r51
  store i64 %r52, ptr %r53
  %r55 = load i64, ptr %r53
  %r56 = icmp ne i64 %r55, 0
  store i1 %r56, ptr %r54
  br i1 %r56, label %sc_rhs_11, label %sc_end_12
sc_rhs_11:
  %r57 = load i64, ptr %r53
  %r58 = icmp ne i64 %r57, 1
  store i1 %r58, ptr %r54
  br label %sc_end_12
sc_end_12:
  %r59 = load i1, ptr %r54
  store i64 0, ptr %r60
  br i1 %r59, label %if_t_13, label %if_e_14
if_t_13:
  %r61 = load ptr, ptr %r21
  %r62 = load ptr, ptr %r25
  %r63 = load ptr, ptr %r29
  %r64 = load i64, ptr %r2
  %r65 = load ptr, ptr %r10
  %r66 = load i64, ptr %r44
  %r67 = mul i64 %r66, 8
  %r68 = getelementptr inbounds i8, ptr %r65, i64 %r67
  %r69 = load ptr, ptr %r68
  %r70 = load ptr, ptr %r14
  %r71 = load i64, ptr %r44
  %r72 = mul i64 %r71, 8
  %r73 = getelementptr inbounds i8, ptr %r70, i64 %r72
  %r74 = load i64, ptr %r73
  %r75 = load ptr, ptr %r18
  %r76 = load i64, ptr %r44
  %r77 = mul i64 %r76, 8
  %r78 = getelementptr inbounds i8, ptr %r75, i64 %r77
  %r79 = load i64, ptr %r78
  %r80 = call i64 @bs_fn_runtime_bs_map_bs_map_insert_raw(ptr %r61, ptr %r62, ptr %r63, i64 %r64, ptr %r69, i64 %r74, i64 %r79)
  %r81 = load i64, ptr %r43
  %r82 = add i64 %r81, 1
  store i64 %r82, ptr %r43
  store i64 0, ptr %r60
  br label %if_x_15
if_e_14:
  br label %if_x_15
if_x_15:
  %r83 = load i64, ptr %r60
  %r84 = load i64, ptr %r44
  %r85 = add i64 %r84, 1
  store i64 %r85, ptr %r44
  br label %w_c_8
w_e_10:
  %r86 = load ptr, ptr %r10
  %r87 = icmp eq ptr %r86, null
  %r89 = xor i1 %r87, true
  store i64 0, ptr %r90
  br i1 %r89, label %if_t_16, label %if_e_17
if_t_16:
  %r91 = load ptr, ptr %r10
  call void @free(ptr %r91)
  store i64 0, ptr %r90
  br label %if_x_18
if_e_17:
  br label %if_x_18
if_x_18:
  %r92 = load i64, ptr %r90
  %r93 = load ptr, ptr %r14
  %r94 = icmp eq ptr %r93, null
  %r96 = xor i1 %r94, true
  store i64 0, ptr %r97
  br i1 %r96, label %if_t_19, label %if_e_20
if_t_19:
  %r98 = load ptr, ptr %r14
  call void @free(ptr %r98)
  store i64 0, ptr %r97
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r99 = load i64, ptr %r97
  %r100 = load ptr, ptr %r18
  %r101 = icmp eq ptr %r100, null
  %r103 = xor i1 %r101, true
  store i64 0, ptr %r104
  br i1 %r103, label %if_t_22, label %if_e_23
if_t_22:
  %r105 = load ptr, ptr %r18
  call void @free(ptr %r105)
  store i64 0, ptr %r104
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r106 = load i64, ptr %r104
  %r107 = load ptr, ptr %r1
  %r108 = getelementptr inbounds i8, ptr %r107, i64 16
  %r109 = load i64, ptr %r43
  store i64 %r109, ptr %r108
  %r110 = load ptr, ptr %r1
  %r111 = getelementptr inbounds i8, ptr %r110, i64 24
  %r112 = load i64, ptr %r2
  store i64 %r112, ptr %r111
  %r113 = load ptr, ptr %r1
  %r114 = getelementptr inbounds i8, ptr %r113, i64 32
  %r115 = load ptr, ptr %r21
  store ptr %r115, ptr %r114
  %r116 = load ptr, ptr %r1
  %r117 = getelementptr inbounds i8, ptr %r116, i64 40
  %r118 = load ptr, ptr %r25
  store ptr %r118, ptr %r117
  %r119 = load ptr, ptr %r1
  %r120 = getelementptr inbounds i8, ptr %r119, i64 48
  %r121 = load ptr, ptr %r29
  store ptr %r121, ptr %r120
  %r122 = load ptr, ptr %r1
  %r123 = getelementptr inbounds i8, ptr %r122, i64 56
  %r124 = load i64, ptr %r43
  store i64 %r124, ptr %r123
  ret i64 0
}

define ptr @bs_map_new() {
entry:
  %r1 = trunc i64 8 to i32
  %r2 = trunc i64 0 to i32
  %r3 = call ptr @bs_alloc(i32 %r1, i32 %r2, i64 48)
  ret ptr %r3
}

define ptr @bs_map_set(ptr %arg_m, ptr %arg_key, i64 %arg_val) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r6 = alloca i64
  %r8 = alloca ptr
  %r34 = alloca i64
  %r38 = alloca i64
  %r42 = alloca ptr
  %r46 = alloca ptr
  %r50 = alloca ptr
  %r53 = alloca i64
  %r56 = alloca i64
  %r67 = alloca ptr
  %r71 = alloca ptr
  %r75 = alloca ptr
  %r79 = alloca ptr
  %r82 = alloca i64
  %r83 = alloca i64
  %r84 = alloca i64
  %r89 = alloca i64
  %r90 = alloca i64
  %r99 = alloca i64
  %r100 = alloca i1
  %r106 = alloca i64
  %r112 = alloca ptr
  %r118 = alloca i64
  %r120 = alloca i1
  %r130 = alloca i64
  %r160 = alloca i64
  store ptr %arg_m, ptr %r1
  store ptr %arg_key, ptr %r2
  store i64 %arg_val, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  store i64 0, ptr %r6
  br i1 %r5, label %if_t_1, label %if_e_2
if_t_1:
  %r7 = call ptr @bs_fn_runtime_bs_map_bs_map_alloc_cap(i64 8)
  store ptr %r7, ptr %r8
  %r9 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r9)
  %r10 = load ptr, ptr %r8
  %r11 = getelementptr inbounds i8, ptr %r10, i64 32
  %r12 = load ptr, ptr %r11
  %r13 = load ptr, ptr %r8
  %r14 = getelementptr inbounds i8, ptr %r13, i64 40
  %r15 = load ptr, ptr %r14
  %r16 = load ptr, ptr %r8
  %r17 = getelementptr inbounds i8, ptr %r16, i64 48
  %r18 = load ptr, ptr %r17
  %r19 = load ptr, ptr %r2
  %r20 = load i64, ptr %r3
  %r21 = load ptr, ptr %r2
  %r22 = call i64 @bs_fn_runtime_bs_map_bs_bs_str_hash(ptr %r21)
  %r23 = call i64 @bs_fn_runtime_bs_map_bs_map_insert_raw(ptr %r12, ptr %r15, ptr %r18, i64 8, ptr %r19, i64 %r20, i64 %r22)
  %r24 = load ptr, ptr %r8
  %r25 = getelementptr inbounds i8, ptr %r24, i64 16
  store i64 1, ptr %r25
  %r26 = load ptr, ptr %r8
  %r27 = getelementptr inbounds i8, ptr %r26, i64 56
  store i64 1, ptr %r27
  %r28 = load ptr, ptr %r8
  ret ptr %r28
if_e_2:
  br label %if_x_3
if_x_3:
  %r29 = load i64, ptr %r6
  %r30 = inttoptr i64 %r29 to ptr
  %r31 = load ptr, ptr %r1
  %r32 = getelementptr inbounds i8, ptr %r31, i64 16
  %r33 = load i64, ptr %r32
  store i64 %r33, ptr %r34
  %r35 = load ptr, ptr %r1
  %r36 = getelementptr inbounds i8, ptr %r35, i64 24
  %r37 = load i64, ptr %r36
  store i64 %r37, ptr %r38
  %r39 = load ptr, ptr %r1
  %r40 = getelementptr inbounds i8, ptr %r39, i64 32
  %r41 = load ptr, ptr %r40
  store ptr %r41, ptr %r42
  %r43 = load ptr, ptr %r1
  %r44 = getelementptr inbounds i8, ptr %r43, i64 40
  %r45 = load ptr, ptr %r44
  store ptr %r45, ptr %r46
  %r47 = load ptr, ptr %r1
  %r48 = getelementptr inbounds i8, ptr %r47, i64 48
  %r49 = load ptr, ptr %r48
  store ptr %r49, ptr %r50
  %r51 = load i64, ptr %r38
  %r52 = icmp slt i64 %r51, 8
  store i64 0, ptr %r53
  br i1 %r52, label %if_t_4, label %if_e_5
if_t_4:
  store i64 8, ptr %r53
  br label %if_x_6
if_e_5:
  %r54 = load i64, ptr %r38
  store i64 %r54, ptr %r53
  br label %if_x_6
if_x_6:
  %r55 = load i64, ptr %r53
  store i64 %r55, ptr %r56
  br label %w_c_7
w_c_7:
  %r57 = load i64, ptr %r34
  %r58 = add i64 %r57, 1
  %r59 = mul i64 %r58, 10
  %r60 = load i64, ptr %r56
  %r61 = mul i64 %r60, 7
  %r62 = icmp sge i64 %r59, %r61
  br i1 %r62, label %w_b_8, label %w_e_9
w_b_8:
  %r63 = load i64, ptr %r56
  %r64 = mul i64 %r63, 2
  store i64 %r64, ptr %r56
  br label %w_c_7
w_e_9:
  %r65 = load i64, ptr %r56
  %r66 = call ptr @bs_fn_runtime_bs_map_bs_map_alloc_cap(i64 %r65)
  store ptr %r66, ptr %r67
  %r68 = load ptr, ptr %r67
  %r69 = getelementptr inbounds i8, ptr %r68, i64 32
  %r70 = load ptr, ptr %r69
  store ptr %r70, ptr %r71
  %r72 = load ptr, ptr %r67
  %r73 = getelementptr inbounds i8, ptr %r72, i64 40
  %r74 = load ptr, ptr %r73
  store ptr %r74, ptr %r75
  %r76 = load ptr, ptr %r67
  %r77 = getelementptr inbounds i8, ptr %r76, i64 48
  %r78 = load ptr, ptr %r77
  store ptr %r78, ptr %r79
  %r80 = load ptr, ptr %r2
  %r81 = call i64 @bs_fn_runtime_bs_map_bs_bs_str_hash(ptr %r80)
  store i64 %r81, ptr %r82
  store i64 0, ptr %r83
  store i64 0, ptr %r84
  %r85 = load ptr, ptr %r42
  %r86 = icmp eq ptr %r85, null
  %r88 = xor i1 %r86, true
  store i64 0, ptr %r89
  br i1 %r88, label %if_t_10, label %if_e_11
if_t_10:
  store i64 0, ptr %r90
  br label %w_c_13
w_c_13:
  %r91 = load i64, ptr %r90
  %r92 = load i64, ptr %r38
  %r93 = icmp slt i64 %r91, %r92
  br i1 %r93, label %w_b_14, label %w_e_15
w_b_14:
  %r94 = load ptr, ptr %r42
  %r95 = load i64, ptr %r90
  %r96 = mul i64 %r95, 8
  %r97 = getelementptr inbounds i8, ptr %r94, i64 %r96
  %r98 = load i64, ptr %r97
  store i64 %r98, ptr %r99
  %r101 = load i64, ptr %r99
  %r102 = icmp ne i64 %r101, 0
  store i1 %r102, ptr %r100
  br i1 %r102, label %sc_rhs_16, label %sc_end_17
sc_rhs_16:
  %r103 = load i64, ptr %r99
  %r104 = icmp ne i64 %r103, 1
  store i1 %r104, ptr %r100
  br label %sc_end_17
sc_end_17:
  %r105 = load i1, ptr %r100
  store i64 0, ptr %r106
  br i1 %r105, label %if_t_18, label %if_e_19
if_t_18:
  %r107 = load ptr, ptr %r42
  %r108 = load i64, ptr %r90
  %r109 = mul i64 %r108, 8
  %r110 = getelementptr inbounds i8, ptr %r107, i64 %r109
  %r111 = load ptr, ptr %r110
  store ptr %r111, ptr %r112
  %r113 = load ptr, ptr %r50
  %r114 = load i64, ptr %r90
  %r115 = mul i64 %r114, 8
  %r116 = getelementptr inbounds i8, ptr %r113, i64 %r115
  %r117 = load i64, ptr %r116
  store i64 %r117, ptr %r118
  %r119 = load ptr, ptr %r112
  call void @bs_inc_rc(ptr %r119)
  %r121 = load i64, ptr %r118
  %r122 = load i64, ptr %r82
  %r123 = icmp eq i64 %r121, %r122
  store i1 %r123, ptr %r120
  br i1 %r123, label %sc_rhs_21, label %sc_end_22
sc_rhs_21:
  %r124 = load ptr, ptr %r112
  %r125 = load ptr, ptr %r2
  %r126 = call i8 @bs_str_eq(ptr %r124, ptr %r125)
  %r127 = trunc i64 0 to i8
  %r128 = icmp ne i8 %r126, %r127
  store i1 %r128, ptr %r120
  br label %sc_end_22
sc_end_22:
  %r129 = load i1, ptr %r120
  store i64 0, ptr %r130
  br i1 %r129, label %if_t_23, label %if_e_24
if_t_23:
  %r131 = load ptr, ptr %r71
  %r132 = load ptr, ptr %r75
  %r133 = load ptr, ptr %r79
  %r134 = load i64, ptr %r56
  %r135 = load ptr, ptr %r112
  %r136 = load i64, ptr %r3
  %r137 = load i64, ptr %r118
  %r138 = call i64 @bs_fn_runtime_bs_map_bs_map_insert_raw(ptr %r131, ptr %r132, ptr %r133, i64 %r134, ptr %r135, i64 %r136, i64 %r137)
  store i64 1, ptr %r83
  store i64 0, ptr %r130
  br label %if_x_25
if_e_24:
  %r139 = load ptr, ptr %r71
  %r140 = load ptr, ptr %r75
  %r141 = load ptr, ptr %r79
  %r142 = load i64, ptr %r56
  %r143 = load ptr, ptr %r112
  %r144 = load ptr, ptr %r46
  %r145 = load i64, ptr %r90
  %r146 = mul i64 %r145, 8
  %r147 = getelementptr inbounds i8, ptr %r144, i64 %r146
  %r148 = load i64, ptr %r147
  %r149 = load i64, ptr %r118
  %r150 = call i64 @bs_fn_runtime_bs_map_bs_map_insert_raw(ptr %r139, ptr %r140, ptr %r141, i64 %r142, ptr %r143, i64 %r148, i64 %r149)
  store i64 %r150, ptr %r130
  br label %if_x_25
if_x_25:
  %r151 = load i64, ptr %r130
  %r152 = load i64, ptr %r84
  %r153 = add i64 %r152, 1
  store i64 %r153, ptr %r84
  store i64 0, ptr %r106
  br label %if_x_20
if_e_19:
  br label %if_x_20
if_x_20:
  %r154 = load i64, ptr %r106
  %r155 = load i64, ptr %r90
  %r156 = add i64 %r155, 1
  store i64 %r156, ptr %r90
  br label %w_c_13
w_e_15:
  store i64 0, ptr %r89
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r157 = load i64, ptr %r89
  %r158 = load i64, ptr %r83
  %r159 = icmp eq i64 %r158, 0
  store i64 0, ptr %r160
  br i1 %r159, label %if_t_26, label %if_e_27
if_t_26:
  %r161 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r161)
  %r162 = load ptr, ptr %r71
  %r163 = load ptr, ptr %r75
  %r164 = load ptr, ptr %r79
  %r165 = load i64, ptr %r56
  %r166 = load ptr, ptr %r2
  %r167 = load i64, ptr %r3
  %r168 = load i64, ptr %r82
  %r169 = call i64 @bs_fn_runtime_bs_map_bs_map_insert_raw(ptr %r162, ptr %r163, ptr %r164, i64 %r165, ptr %r166, i64 %r167, i64 %r168)
  %r170 = load i64, ptr %r84
  %r171 = add i64 %r170, 1
  store i64 %r171, ptr %r84
  store i64 0, ptr %r160
  br label %if_x_28
if_e_27:
  br label %if_x_28
if_x_28:
  %r172 = load i64, ptr %r160
  %r173 = load ptr, ptr %r67
  %r174 = getelementptr inbounds i8, ptr %r173, i64 16
  %r175 = load i64, ptr %r84
  store i64 %r175, ptr %r174
  %r176 = load ptr, ptr %r67
  %r177 = getelementptr inbounds i8, ptr %r176, i64 56
  %r178 = load i64, ptr %r84
  store i64 %r178, ptr %r177
  %r179 = load ptr, ptr %r67
  ret ptr %r179
}

define ptr @bs_map_set_mut(ptr %arg_m, ptr %arg_key, i64 %arg_val) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r4 = alloca i1
  %r13 = alloca i64
  %r17 = alloca i64
  %r21 = alloca i64
  %r22 = alloca i1
  %r32 = alloca i64
  %r36 = alloca i64
  %r39 = alloca i64
  %r46 = alloca i64
  %r52 = alloca i64
  %r61 = alloca ptr
  %r65 = alloca ptr
  %r69 = alloca ptr
  %r72 = alloca i64
  %r75 = alloca i64
  %r79 = alloca i64
  %r81 = alloca i64
  %r87 = alloca i64
  %r90 = alloca i64
  %r93 = alloca i64
  %r97 = alloca i64
  %r122 = alloca i64
  %r135 = alloca i64
  %r138 = alloca i64
  %r141 = alloca i1
  %r159 = alloca i64
  store ptr %arg_m, ptr %r1
  store ptr %arg_key, ptr %r2
  store i64 %arg_val, ptr %r3
  %r5 = load ptr, ptr %r1
  %r6 = icmp eq ptr %r5, null
  %r8 = xor i1 %r6, true
  store i1 %r8, ptr %r4
  br i1 %r8, label %sc_rhs_1, label %sc_end_2
sc_rhs_1:
  %r9 = load ptr, ptr %r1
  %r10 = load i64, ptr %r9
  %r11 = icmp eq i64 %r10, 1
  store i1 %r11, ptr %r4
  br label %sc_end_2
sc_end_2:
  %r12 = load i1, ptr %r4
  store i64 0, ptr %r13
  br i1 %r12, label %if_t_3, label %if_e_4
if_t_3:
  %r14 = load ptr, ptr %r1
  %r15 = getelementptr inbounds i8, ptr %r14, i64 24
  %r16 = load i64, ptr %r15
  store i64 %r16, ptr %r17
  %r18 = load ptr, ptr %r1
  %r19 = getelementptr inbounds i8, ptr %r18, i64 56
  %r20 = load i64, ptr %r19
  store i64 %r20, ptr %r21
  %r23 = load i64, ptr %r17
  %r24 = icmp eq i64 %r23, 0
  store i1 %r24, ptr %r22
  br i1 %r24, label %sc_end_7, label %sc_rhs_6
sc_rhs_6:
  %r25 = load i64, ptr %r21
  %r26 = add i64 %r25, 1
  %r27 = mul i64 %r26, 10
  %r28 = load i64, ptr %r17
  %r29 = mul i64 %r28, 7
  %r30 = icmp sge i64 %r27, %r29
  store i1 %r30, ptr %r22
  br label %sc_end_7
sc_end_7:
  %r31 = load i1, ptr %r22
  store i64 0, ptr %r32
  br i1 %r31, label %if_t_8, label %if_e_9
if_t_8:
  %r33 = load ptr, ptr %r1
  %r34 = getelementptr inbounds i8, ptr %r33, i64 16
  %r35 = load i64, ptr %r34
  store i64 %r35, ptr %r36
  %r37 = load i64, ptr %r17
  %r38 = icmp eq i64 %r37, 0
  store i64 0, ptr %r39
  br i1 %r38, label %if_t_11, label %if_e_12
if_t_11:
  store i64 8, ptr %r39
  br label %if_x_13
if_e_12:
  %r40 = load i64, ptr %r36
  %r41 = add i64 %r40, 1
  %r42 = mul i64 %r41, 10
  %r43 = load i64, ptr %r17
  %r44 = mul i64 %r43, 7
  %r45 = icmp sge i64 %r42, %r44
  store i64 0, ptr %r46
  br i1 %r45, label %if_t_14, label %if_e_15
if_t_14:
  %r47 = load i64, ptr %r17
  %r48 = mul i64 %r47, 2
  store i64 %r48, ptr %r46
  br label %if_x_16
if_e_15:
  %r49 = load i64, ptr %r17
  store i64 %r49, ptr %r46
  br label %if_x_16
if_x_16:
  %r50 = load i64, ptr %r46
  store i64 %r50, ptr %r39
  br label %if_x_13
if_x_13:
  %r51 = load i64, ptr %r39
  store i64 %r51, ptr %r52
  %r53 = load ptr, ptr %r1
  %r54 = load i64, ptr %r52
  %r55 = call i64 @bs_fn_runtime_bs_map_bs_map_rehash_inplace(ptr %r53, i64 %r54)
  %r56 = load i64, ptr %r52
  store i64 %r56, ptr %r17
  store i64 0, ptr %r32
  br label %if_x_10
if_e_9:
  br label %if_x_10
if_x_10:
  %r57 = load i64, ptr %r32
  %r58 = load ptr, ptr %r1
  %r59 = getelementptr inbounds i8, ptr %r58, i64 32
  %r60 = load ptr, ptr %r59
  store ptr %r60, ptr %r61
  %r62 = load ptr, ptr %r1
  %r63 = getelementptr inbounds i8, ptr %r62, i64 40
  %r64 = load ptr, ptr %r63
  store ptr %r64, ptr %r65
  %r66 = load ptr, ptr %r1
  %r67 = getelementptr inbounds i8, ptr %r66, i64 48
  %r68 = load ptr, ptr %r67
  store ptr %r68, ptr %r69
  %r70 = load ptr, ptr %r2
  %r71 = call i64 @bs_fn_runtime_bs_map_bs_bs_str_hash(ptr %r70)
  store i64 %r71, ptr %r72
  %r73 = load i64, ptr %r17
  %r74 = sub i64 %r73, 1
  store i64 %r74, ptr %r75
  %r76 = load i64, ptr %r72
  %r77 = load i64, ptr %r75
  %r78 = and i64 %r76, %r77
  store i64 %r78, ptr %r79
  %r80 = sub i64 0, 1
  store i64 %r80, ptr %r81
  br label %w_c_17
w_c_17:
  br i1 true, label %w_b_18, label %w_e_19
w_b_18:
  %r82 = load ptr, ptr %r61
  %r83 = load i64, ptr %r79
  %r84 = mul i64 %r83, 8
  %r85 = getelementptr inbounds i8, ptr %r82, i64 %r84
  %r86 = load i64, ptr %r85
  store i64 %r86, ptr %r87
  %r88 = load i64, ptr %r87
  %r89 = icmp eq i64 %r88, 0
  store i64 0, ptr %r90
  br i1 %r89, label %if_t_20, label %if_e_21
if_t_20:
  %r91 = load i64, ptr %r81
  %r92 = icmp sge i64 %r91, 0
  store i64 0, ptr %r93
  br i1 %r92, label %if_t_23, label %if_e_24
if_t_23:
  %r94 = load i64, ptr %r81
  store i64 %r94, ptr %r93
  br label %if_x_25
if_e_24:
  %r95 = load i64, ptr %r79
  store i64 %r95, ptr %r93
  br label %if_x_25
if_x_25:
  %r96 = load i64, ptr %r93
  store i64 %r96, ptr %r97
  %r98 = load ptr, ptr %r2
  call void @bs_inc_rc(ptr %r98)
  %r99 = load ptr, ptr %r61
  %r100 = load i64, ptr %r97
  %r101 = mul i64 %r100, 8
  %r102 = getelementptr inbounds i8, ptr %r99, i64 %r101
  %r103 = load ptr, ptr %r2
  store ptr %r103, ptr %r102
  %r104 = load ptr, ptr %r65
  %r105 = load i64, ptr %r97
  %r106 = mul i64 %r105, 8
  %r107 = getelementptr inbounds i8, ptr %r104, i64 %r106
  %r108 = load i64, ptr %r3
  store i64 %r108, ptr %r107
  %r109 = load ptr, ptr %r69
  %r110 = load i64, ptr %r97
  %r111 = mul i64 %r110, 8
  %r112 = getelementptr inbounds i8, ptr %r109, i64 %r111
  %r113 = load i64, ptr %r72
  store i64 %r113, ptr %r112
  %r114 = load ptr, ptr %r1
  %r115 = getelementptr inbounds i8, ptr %r114, i64 16
  %r116 = load ptr, ptr %r1
  %r117 = getelementptr inbounds i8, ptr %r116, i64 16
  %r118 = load i64, ptr %r117
  %r119 = add i64 %r118, 1
  store i64 %r119, ptr %r115
  %r120 = load i64, ptr %r81
  %r121 = icmp slt i64 %r120, 0
  store i64 0, ptr %r122
  br i1 %r121, label %if_t_26, label %if_e_27
if_t_26:
  %r123 = load ptr, ptr %r1
  %r124 = getelementptr inbounds i8, ptr %r123, i64 56
  %r125 = load ptr, ptr %r1
  %r126 = getelementptr inbounds i8, ptr %r125, i64 56
  %r127 = load i64, ptr %r126
  %r128 = add i64 %r127, 1
  store i64 %r128, ptr %r124
  store i64 0, ptr %r122
  br label %if_x_28
if_e_27:
  br label %if_x_28
if_x_28:
  %r129 = load i64, ptr %r122
  %r130 = load ptr, ptr %r1
  ret ptr %r130
if_e_21:
  br label %if_x_22
if_x_22:
  %r131 = load i64, ptr %r90
  %r132 = inttoptr i64 %r131 to ptr
  %r133 = load i64, ptr %r87
  %r134 = icmp eq i64 %r133, 1
  store i64 0, ptr %r135
  br i1 %r134, label %if_t_29, label %if_e_30
if_t_29:
  %r136 = load i64, ptr %r81
  %r137 = icmp slt i64 %r136, 0
  store i64 0, ptr %r138
  br i1 %r137, label %if_t_32, label %if_e_33
if_t_32:
  %r139 = load i64, ptr %r79
  store i64 %r139, ptr %r81
  store i64 0, ptr %r138
  br label %if_x_34
if_e_33:
  br label %if_x_34
if_x_34:
  %r140 = load i64, ptr %r138
  store i64 %r140, ptr %r135
  br label %if_x_31
if_e_30:
  %r142 = load ptr, ptr %r69
  %r143 = load i64, ptr %r79
  %r144 = mul i64 %r143, 8
  %r145 = getelementptr inbounds i8, ptr %r142, i64 %r144
  %r146 = load i64, ptr %r145
  %r147 = load i64, ptr %r72
  %r148 = icmp eq i64 %r146, %r147
  store i1 %r148, ptr %r141
  br i1 %r148, label %sc_rhs_35, label %sc_end_36
sc_rhs_35:
  %r149 = load ptr, ptr %r61
  %r150 = load i64, ptr %r79
  %r151 = mul i64 %r150, 8
  %r152 = getelementptr inbounds i8, ptr %r149, i64 %r151
  %r153 = load ptr, ptr %r152
  %r154 = load ptr, ptr %r2
  %r155 = call i8 @bs_str_eq(ptr %r153, ptr %r154)
  %r156 = trunc i64 0 to i8
  %r157 = icmp ne i8 %r155, %r156
  store i1 %r157, ptr %r141
  br label %sc_end_36
sc_end_36:
  %r158 = load i1, ptr %r141
  store i64 0, ptr %r159
  br i1 %r158, label %if_t_37, label %if_e_38
if_t_37:
  %r160 = load ptr, ptr %r65
  %r161 = load i64, ptr %r79
  %r162 = mul i64 %r161, 8
  %r163 = getelementptr inbounds i8, ptr %r160, i64 %r162
  %r164 = load i64, ptr %r3
  store i64 %r164, ptr %r163
  %r165 = load ptr, ptr %r1
  ret ptr %r165
if_e_38:
  br label %if_x_39
if_x_39:
  %r166 = load i64, ptr %r159
  %r167 = inttoptr i64 %r166 to ptr
  %r168 = ptrtoint ptr %r167 to i64
  store i64 %r168, ptr %r135
  br label %if_x_31
if_x_31:
  %r169 = load i64, ptr %r135
  %r170 = inttoptr i64 %r169 to ptr
  %r171 = load i64, ptr %r79
  %r172 = add i64 %r171, 1
  %r173 = load i64, ptr %r75
  %r174 = and i64 %r172, %r173
  store i64 %r174, ptr %r79
  br label %w_c_17
w_e_19:
  store i64 0, ptr %r13
  br label %if_x_5
if_e_4:
  br label %if_x_5
if_x_5:
  %r175 = load i64, ptr %r13
  %r176 = load ptr, ptr %r1
  %r177 = load ptr, ptr %r2
  %r178 = load i64, ptr %r3
  %r179 = call ptr @bs_map_set(ptr %r176, ptr %r177, i64 %r178)
  ret ptr %r179
}

define ptr @bs_map_remove(ptr %arg_m, ptr %arg_key) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r6 = alloca i64
  %r10 = alloca ptr
  %r14 = alloca ptr
  %r18 = alloca ptr
  %r21 = alloca i64
  %r24 = alloca i64
  %r27 = alloca ptr
  %r31 = alloca ptr
  %r35 = alloca ptr
  %r39 = alloca ptr
  %r42 = alloca i64
  %r43 = alloca i64
  %r48 = alloca i64
  %r49 = alloca i64
  %r58 = alloca i64
  %r59 = alloca i1
  %r65 = alloca i64
  %r71 = alloca ptr
  %r77 = alloca i64
  %r78 = alloca i1
  %r90 = alloca i64
  store ptr %arg_m, ptr %r1
  store ptr %arg_key, ptr %r2
  %r3 = load ptr, ptr %r1
  %r4 = getelementptr inbounds i8, ptr %r3, i64 24
  %r5 = load i64, ptr %r4
  store i64 %r5, ptr %r6
  %r7 = load ptr, ptr %r1
  %r8 = getelementptr inbounds i8, ptr %r7, i64 32
  %r9 = load ptr, ptr %r8
  store ptr %r9, ptr %r10
  %r11 = load ptr, ptr %r1
  %r12 = getelementptr inbounds i8, ptr %r11, i64 40
  %r13 = load ptr, ptr %r12
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r1
  %r16 = getelementptr inbounds i8, ptr %r15, i64 48
  %r17 = load ptr, ptr %r16
  store ptr %r17, ptr %r18
  %r19 = load i64, ptr %r6
  %r20 = icmp slt i64 %r19, 16
  store i64 0, ptr %r21
  br i1 %r20, label %if_t_1, label %if_e_2
if_t_1:
  store i64 16, ptr %r21
  br label %if_x_3
if_e_2:
  %r22 = load i64, ptr %r6
  store i64 %r22, ptr %r21
  br label %if_x_3
if_x_3:
  %r23 = load i64, ptr %r21
  store i64 %r23, ptr %r24
  %r25 = load i64, ptr %r24
  %r26 = call ptr @bs_fn_runtime_bs_map_bs_map_alloc_cap(i64 %r25)
  store ptr %r26, ptr %r27
  %r28 = load ptr, ptr %r27
  %r29 = getelementptr inbounds i8, ptr %r28, i64 32
  %r30 = load ptr, ptr %r29
  store ptr %r30, ptr %r31
  %r32 = load ptr, ptr %r27
  %r33 = getelementptr inbounds i8, ptr %r32, i64 40
  %r34 = load ptr, ptr %r33
  store ptr %r34, ptr %r35
  %r36 = load ptr, ptr %r27
  %r37 = getelementptr inbounds i8, ptr %r36, i64 48
  %r38 = load ptr, ptr %r37
  store ptr %r38, ptr %r39
  %r40 = load ptr, ptr %r2
  %r41 = call i64 @bs_fn_runtime_bs_map_bs_bs_str_hash(ptr %r40)
  store i64 %r41, ptr %r42
  store i64 0, ptr %r43
  %r44 = load ptr, ptr %r10
  %r45 = icmp eq ptr %r44, null
  %r47 = xor i1 %r45, true
  store i64 0, ptr %r48
  br i1 %r47, label %if_t_4, label %if_e_5
if_t_4:
  store i64 0, ptr %r49
  br label %w_c_7
w_c_7:
  %r50 = load i64, ptr %r49
  %r51 = load i64, ptr %r6
  %r52 = icmp slt i64 %r50, %r51
  br i1 %r52, label %w_b_8, label %w_e_9
w_b_8:
  %r53 = load ptr, ptr %r10
  %r54 = load i64, ptr %r49
  %r55 = mul i64 %r54, 8
  %r56 = getelementptr inbounds i8, ptr %r53, i64 %r55
  %r57 = load i64, ptr %r56
  store i64 %r57, ptr %r58
  %r60 = load i64, ptr %r58
  %r61 = icmp ne i64 %r60, 0
  store i1 %r61, ptr %r59
  br i1 %r61, label %sc_rhs_10, label %sc_end_11
sc_rhs_10:
  %r62 = load i64, ptr %r58
  %r63 = icmp ne i64 %r62, 1
  store i1 %r63, ptr %r59
  br label %sc_end_11
sc_end_11:
  %r64 = load i1, ptr %r59
  store i64 0, ptr %r65
  br i1 %r64, label %if_t_12, label %if_e_13
if_t_12:
  %r66 = load ptr, ptr %r10
  %r67 = load i64, ptr %r49
  %r68 = mul i64 %r67, 8
  %r69 = getelementptr inbounds i8, ptr %r66, i64 %r68
  %r70 = load ptr, ptr %r69
  store ptr %r70, ptr %r71
  %r72 = load ptr, ptr %r18
  %r73 = load i64, ptr %r49
  %r74 = mul i64 %r73, 8
  %r75 = getelementptr inbounds i8, ptr %r72, i64 %r74
  %r76 = load i64, ptr %r75
  store i64 %r76, ptr %r77
  %r79 = load i64, ptr %r77
  %r80 = load i64, ptr %r42
  %r81 = icmp eq i64 %r79, %r80
  store i1 %r81, ptr %r78
  br i1 %r81, label %sc_rhs_15, label %sc_end_16
sc_rhs_15:
  %r82 = load ptr, ptr %r71
  %r83 = load ptr, ptr %r2
  %r84 = call i8 @bs_str_eq(ptr %r82, ptr %r83)
  %r85 = trunc i64 0 to i8
  %r86 = icmp ne i8 %r84, %r85
  store i1 %r86, ptr %r78
  br label %sc_end_16
sc_end_16:
  %r87 = load i1, ptr %r78
  %r89 = xor i1 %r87, true
  store i64 0, ptr %r90
  br i1 %r89, label %if_t_17, label %if_e_18
if_t_17:
  %r91 = load ptr, ptr %r71
  call void @bs_inc_rc(ptr %r91)
  %r92 = load ptr, ptr %r31
  %r93 = load ptr, ptr %r35
  %r94 = load ptr, ptr %r39
  %r95 = load i64, ptr %r24
  %r96 = load ptr, ptr %r71
  %r97 = load ptr, ptr %r14
  %r98 = load i64, ptr %r49
  %r99 = mul i64 %r98, 8
  %r100 = getelementptr inbounds i8, ptr %r97, i64 %r99
  %r101 = load i64, ptr %r100
  %r102 = load i64, ptr %r77
  %r103 = call i64 @bs_fn_runtime_bs_map_bs_map_insert_raw(ptr %r92, ptr %r93, ptr %r94, i64 %r95, ptr %r96, i64 %r101, i64 %r102)
  %r104 = load i64, ptr %r43
  %r105 = add i64 %r104, 1
  store i64 %r105, ptr %r43
  store i64 0, ptr %r90
  br label %if_x_19
if_e_18:
  br label %if_x_19
if_x_19:
  %r106 = load i64, ptr %r90
  store i64 %r106, ptr %r65
  br label %if_x_14
if_e_13:
  br label %if_x_14
if_x_14:
  %r107 = load i64, ptr %r65
  %r108 = load i64, ptr %r49
  %r109 = add i64 %r108, 1
  store i64 %r109, ptr %r49
  br label %w_c_7
w_e_9:
  store i64 0, ptr %r48
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r110 = load i64, ptr %r48
  %r111 = load ptr, ptr %r27
  %r112 = getelementptr inbounds i8, ptr %r111, i64 16
  %r113 = load i64, ptr %r43
  store i64 %r113, ptr %r112
  %r114 = load ptr, ptr %r27
  %r115 = getelementptr inbounds i8, ptr %r114, i64 56
  %r116 = load i64, ptr %r43
  store i64 %r116, ptr %r115
  %r117 = load ptr, ptr %r27
  ret ptr %r117
}

define ptr @bs_map_get(ptr %arg_m, ptr %arg_key) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r11 = alloca i64
  %r18 = alloca i64
  %r22 = alloca ptr
  %r26 = alloca ptr
  %r30 = alloca ptr
  %r33 = alloca i64
  %r36 = alloca i64
  %r40 = alloca i64
  %r46 = alloca i64
  %r49 = alloca i64
  %r53 = alloca i1
  %r54 = alloca i1
  %r75 = alloca i64
  store ptr %arg_m, ptr %r1
  store ptr %arg_key, ptr %r2
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  store i1 %r5, ptr %r3
  br i1 %r5, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r6 = load ptr, ptr %r1
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  %r8 = load i64, ptr %r7
  %r9 = icmp eq i64 %r8, 0
  store i1 %r9, ptr %r3
  br label %sc_end_2
sc_end_2:
  %r10 = load i1, ptr %r3
  store i64 0, ptr %r11
  br i1 %r10, label %if_t_3, label %if_e_4
if_t_3:
  %r12 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r12
if_e_4:
  br label %if_x_5
if_x_5:
  %r13 = load i64, ptr %r11
  %r14 = inttoptr i64 %r13 to ptr
  %r15 = load ptr, ptr %r1
  %r16 = getelementptr inbounds i8, ptr %r15, i64 24
  %r17 = load i64, ptr %r16
  store i64 %r17, ptr %r18
  %r19 = load ptr, ptr %r1
  %r20 = getelementptr inbounds i8, ptr %r19, i64 32
  %r21 = load ptr, ptr %r20
  store ptr %r21, ptr %r22
  %r23 = load ptr, ptr %r1
  %r24 = getelementptr inbounds i8, ptr %r23, i64 40
  %r25 = load ptr, ptr %r24
  store ptr %r25, ptr %r26
  %r27 = load ptr, ptr %r1
  %r28 = getelementptr inbounds i8, ptr %r27, i64 48
  %r29 = load ptr, ptr %r28
  store ptr %r29, ptr %r30
  %r31 = load ptr, ptr %r2
  %r32 = call i64 @bs_fn_runtime_bs_map_bs_bs_str_hash(ptr %r31)
  store i64 %r32, ptr %r33
  %r34 = load i64, ptr %r18
  %r35 = sub i64 %r34, 1
  store i64 %r35, ptr %r36
  %r37 = load i64, ptr %r33
  %r38 = load i64, ptr %r36
  %r39 = and i64 %r37, %r38
  store i64 %r39, ptr %r40
  br label %w_c_6
w_c_6:
  br i1 true, label %w_b_7, label %w_e_8
w_b_7:
  %r41 = load ptr, ptr %r22
  %r42 = load i64, ptr %r40
  %r43 = mul i64 %r42, 8
  %r44 = getelementptr inbounds i8, ptr %r41, i64 %r43
  %r45 = load i64, ptr %r44
  store i64 %r45, ptr %r46
  %r47 = load i64, ptr %r46
  %r48 = icmp eq i64 %r47, 0
  store i64 0, ptr %r49
  br i1 %r48, label %if_t_9, label %if_e_10
if_t_9:
  %r50 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r50
if_e_10:
  br label %if_x_11
if_x_11:
  %r51 = load i64, ptr %r49
  %r52 = inttoptr i64 %r51 to ptr
  %r55 = load i64, ptr %r46
  %r56 = icmp ne i64 %r55, 1
  store i1 %r56, ptr %r54
  br i1 %r56, label %sc_rhs_12, label %sc_end_13
sc_rhs_12:
  %r57 = load ptr, ptr %r30
  %r58 = load i64, ptr %r40
  %r59 = mul i64 %r58, 8
  %r60 = getelementptr inbounds i8, ptr %r57, i64 %r59
  %r61 = load i64, ptr %r60
  %r62 = load i64, ptr %r33
  %r63 = icmp eq i64 %r61, %r62
  store i1 %r63, ptr %r54
  br label %sc_end_13
sc_end_13:
  %r64 = load i1, ptr %r54
  store i1 %r64, ptr %r53
  br i1 %r64, label %sc_rhs_14, label %sc_end_15
sc_rhs_14:
  %r65 = load ptr, ptr %r22
  %r66 = load i64, ptr %r40
  %r67 = mul i64 %r66, 8
  %r68 = getelementptr inbounds i8, ptr %r65, i64 %r67
  %r69 = load ptr, ptr %r68
  %r70 = load ptr, ptr %r2
  %r71 = call i8 @bs_str_eq(ptr %r69, ptr %r70)
  %r72 = trunc i64 0 to i8
  %r73 = icmp ne i8 %r71, %r72
  store i1 %r73, ptr %r53
  br label %sc_end_15
sc_end_15:
  %r74 = load i1, ptr %r53
  store i64 0, ptr %r75
  br i1 %r74, label %if_t_16, label %if_e_17
if_t_16:
  %r76 = load ptr, ptr %r26
  %r77 = load i64, ptr %r40
  %r78 = mul i64 %r77, 8
  %r79 = getelementptr inbounds i8, ptr %r76, i64 %r78
  %r80 = load i64, ptr %r79
  %r81 = call ptr @bs_enum_new(i64 1, i64 %r80)
  ret ptr %r81
if_e_17:
  br label %if_x_18
if_x_18:
  %r82 = load i64, ptr %r75
  %r83 = inttoptr i64 %r82 to ptr
  %r84 = load i64, ptr %r40
  %r85 = add i64 %r84, 1
  %r86 = load i64, ptr %r36
  %r87 = and i64 %r85, %r86
  store i64 %r87, ptr %r40
  br label %w_c_6
w_e_8:
  %r88 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r88
}

define ptr @bs_map_get_ptr(ptr %arg_m, ptr %arg_key) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r11 = alloca i64
  %r18 = alloca i64
  %r22 = alloca ptr
  %r26 = alloca ptr
  %r30 = alloca ptr
  %r33 = alloca i64
  %r36 = alloca i64
  %r40 = alloca i64
  %r46 = alloca i64
  %r49 = alloca i64
  %r53 = alloca i1
  %r54 = alloca i1
  %r75 = alloca i64
  store ptr %arg_m, ptr %r1
  store ptr %arg_key, ptr %r2
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  store i1 %r5, ptr %r3
  br i1 %r5, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r6 = load ptr, ptr %r1
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  %r8 = load i64, ptr %r7
  %r9 = icmp eq i64 %r8, 0
  store i1 %r9, ptr %r3
  br label %sc_end_2
sc_end_2:
  %r10 = load i1, ptr %r3
  store i64 0, ptr %r11
  br i1 %r10, label %if_t_3, label %if_e_4
if_t_3:
  %r12 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r12
if_e_4:
  br label %if_x_5
if_x_5:
  %r13 = load i64, ptr %r11
  %r14 = inttoptr i64 %r13 to ptr
  %r15 = load ptr, ptr %r1
  %r16 = getelementptr inbounds i8, ptr %r15, i64 24
  %r17 = load i64, ptr %r16
  store i64 %r17, ptr %r18
  %r19 = load ptr, ptr %r1
  %r20 = getelementptr inbounds i8, ptr %r19, i64 32
  %r21 = load ptr, ptr %r20
  store ptr %r21, ptr %r22
  %r23 = load ptr, ptr %r1
  %r24 = getelementptr inbounds i8, ptr %r23, i64 40
  %r25 = load ptr, ptr %r24
  store ptr %r25, ptr %r26
  %r27 = load ptr, ptr %r1
  %r28 = getelementptr inbounds i8, ptr %r27, i64 48
  %r29 = load ptr, ptr %r28
  store ptr %r29, ptr %r30
  %r31 = load ptr, ptr %r2
  %r32 = call i64 @bs_fn_runtime_bs_map_bs_bs_str_hash(ptr %r31)
  store i64 %r32, ptr %r33
  %r34 = load i64, ptr %r18
  %r35 = sub i64 %r34, 1
  store i64 %r35, ptr %r36
  %r37 = load i64, ptr %r33
  %r38 = load i64, ptr %r36
  %r39 = and i64 %r37, %r38
  store i64 %r39, ptr %r40
  br label %w_c_6
w_c_6:
  br i1 true, label %w_b_7, label %w_e_8
w_b_7:
  %r41 = load ptr, ptr %r22
  %r42 = load i64, ptr %r40
  %r43 = mul i64 %r42, 8
  %r44 = getelementptr inbounds i8, ptr %r41, i64 %r43
  %r45 = load i64, ptr %r44
  store i64 %r45, ptr %r46
  %r47 = load i64, ptr %r46
  %r48 = icmp eq i64 %r47, 0
  store i64 0, ptr %r49
  br i1 %r48, label %if_t_9, label %if_e_10
if_t_9:
  %r50 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r50
if_e_10:
  br label %if_x_11
if_x_11:
  %r51 = load i64, ptr %r49
  %r52 = inttoptr i64 %r51 to ptr
  %r55 = load i64, ptr %r46
  %r56 = icmp ne i64 %r55, 1
  store i1 %r56, ptr %r54
  br i1 %r56, label %sc_rhs_12, label %sc_end_13
sc_rhs_12:
  %r57 = load ptr, ptr %r30
  %r58 = load i64, ptr %r40
  %r59 = mul i64 %r58, 8
  %r60 = getelementptr inbounds i8, ptr %r57, i64 %r59
  %r61 = load i64, ptr %r60
  %r62 = load i64, ptr %r33
  %r63 = icmp eq i64 %r61, %r62
  store i1 %r63, ptr %r54
  br label %sc_end_13
sc_end_13:
  %r64 = load i1, ptr %r54
  store i1 %r64, ptr %r53
  br i1 %r64, label %sc_rhs_14, label %sc_end_15
sc_rhs_14:
  %r65 = load ptr, ptr %r22
  %r66 = load i64, ptr %r40
  %r67 = mul i64 %r66, 8
  %r68 = getelementptr inbounds i8, ptr %r65, i64 %r67
  %r69 = load ptr, ptr %r68
  %r70 = load ptr, ptr %r2
  %r71 = call i8 @bs_str_eq(ptr %r69, ptr %r70)
  %r72 = trunc i64 0 to i8
  %r73 = icmp ne i8 %r71, %r72
  store i1 %r73, ptr %r53
  br label %sc_end_15
sc_end_15:
  %r74 = load i1, ptr %r53
  store i64 0, ptr %r75
  br i1 %r74, label %if_t_16, label %if_e_17
if_t_16:
  %r76 = load ptr, ptr %r26
  %r77 = load i64, ptr %r40
  %r78 = mul i64 %r77, 8
  %r79 = getelementptr inbounds i8, ptr %r76, i64 %r78
  %r80 = load ptr, ptr %r79
  call void @bs_inc_rc(ptr %r80)
  %r81 = load ptr, ptr %r26
  %r82 = load i64, ptr %r40
  %r83 = mul i64 %r82, 8
  %r84 = getelementptr inbounds i8, ptr %r81, i64 %r83
  %r85 = load i64, ptr %r84
  %r86 = call ptr @bs_enum_new(i64 1, i64 %r85)
  ret ptr %r86
if_e_17:
  br label %if_x_18
if_x_18:
  %r87 = load i64, ptr %r75
  %r88 = inttoptr i64 %r87 to ptr
  %r89 = load i64, ptr %r40
  %r90 = add i64 %r89, 1
  %r91 = load i64, ptr %r36
  %r92 = and i64 %r90, %r91
  store i64 %r92, ptr %r40
  br label %w_c_6
w_e_8:
  %r93 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r93
}

define i8 @bs_map_has(ptr %arg_m, ptr %arg_key) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i1
  %r11 = alloca i64
  %r18 = alloca i64
  %r22 = alloca ptr
  %r26 = alloca ptr
  %r29 = alloca i64
  %r32 = alloca i64
  %r36 = alloca i64
  %r42 = alloca i64
  %r45 = alloca i64
  %r49 = alloca i1
  %r50 = alloca i1
  %r71 = alloca i64
  store ptr %arg_m, ptr %r1
  store ptr %arg_key, ptr %r2
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  store i1 %r5, ptr %r3
  br i1 %r5, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r6 = load ptr, ptr %r1
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  %r8 = load i64, ptr %r7
  %r9 = icmp eq i64 %r8, 0
  store i1 %r9, ptr %r3
  br label %sc_end_2
sc_end_2:
  %r10 = load i1, ptr %r3
  store i64 0, ptr %r11
  br i1 %r10, label %if_t_3, label %if_e_4
if_t_3:
  %r12 = trunc i64 0 to i8
  ret i8 %r12
if_e_4:
  br label %if_x_5
if_x_5:
  %r13 = load i64, ptr %r11
  %r14 = trunc i64 %r13 to i8
  %r15 = load ptr, ptr %r1
  %r16 = getelementptr inbounds i8, ptr %r15, i64 24
  %r17 = load i64, ptr %r16
  store i64 %r17, ptr %r18
  %r19 = load ptr, ptr %r1
  %r20 = getelementptr inbounds i8, ptr %r19, i64 32
  %r21 = load ptr, ptr %r20
  store ptr %r21, ptr %r22
  %r23 = load ptr, ptr %r1
  %r24 = getelementptr inbounds i8, ptr %r23, i64 48
  %r25 = load ptr, ptr %r24
  store ptr %r25, ptr %r26
  %r27 = load ptr, ptr %r2
  %r28 = call i64 @bs_fn_runtime_bs_map_bs_bs_str_hash(ptr %r27)
  store i64 %r28, ptr %r29
  %r30 = load i64, ptr %r18
  %r31 = sub i64 %r30, 1
  store i64 %r31, ptr %r32
  %r33 = load i64, ptr %r29
  %r34 = load i64, ptr %r32
  %r35 = and i64 %r33, %r34
  store i64 %r35, ptr %r36
  br label %w_c_6
w_c_6:
  br i1 true, label %w_b_7, label %w_e_8
w_b_7:
  %r37 = load ptr, ptr %r22
  %r38 = load i64, ptr %r36
  %r39 = mul i64 %r38, 8
  %r40 = getelementptr inbounds i8, ptr %r37, i64 %r39
  %r41 = load i64, ptr %r40
  store i64 %r41, ptr %r42
  %r43 = load i64, ptr %r42
  %r44 = icmp eq i64 %r43, 0
  store i64 0, ptr %r45
  br i1 %r44, label %if_t_9, label %if_e_10
if_t_9:
  %r46 = trunc i64 0 to i8
  ret i8 %r46
if_e_10:
  br label %if_x_11
if_x_11:
  %r47 = load i64, ptr %r45
  %r48 = trunc i64 %r47 to i8
  %r51 = load i64, ptr %r42
  %r52 = icmp ne i64 %r51, 1
  store i1 %r52, ptr %r50
  br i1 %r52, label %sc_rhs_12, label %sc_end_13
sc_rhs_12:
  %r53 = load ptr, ptr %r26
  %r54 = load i64, ptr %r36
  %r55 = mul i64 %r54, 8
  %r56 = getelementptr inbounds i8, ptr %r53, i64 %r55
  %r57 = load i64, ptr %r56
  %r58 = load i64, ptr %r29
  %r59 = icmp eq i64 %r57, %r58
  store i1 %r59, ptr %r50
  br label %sc_end_13
sc_end_13:
  %r60 = load i1, ptr %r50
  store i1 %r60, ptr %r49
  br i1 %r60, label %sc_rhs_14, label %sc_end_15
sc_rhs_14:
  %r61 = load ptr, ptr %r22
  %r62 = load i64, ptr %r36
  %r63 = mul i64 %r62, 8
  %r64 = getelementptr inbounds i8, ptr %r61, i64 %r63
  %r65 = load ptr, ptr %r64
  %r66 = load ptr, ptr %r2
  %r67 = call i8 @bs_str_eq(ptr %r65, ptr %r66)
  %r68 = trunc i64 0 to i8
  %r69 = icmp ne i8 %r67, %r68
  store i1 %r69, ptr %r49
  br label %sc_end_15
sc_end_15:
  %r70 = load i1, ptr %r49
  store i64 0, ptr %r71
  br i1 %r70, label %if_t_16, label %if_e_17
if_t_16:
  %r72 = trunc i64 1 to i8
  ret i8 %r72
if_e_17:
  br label %if_x_18
if_x_18:
  %r73 = load i64, ptr %r71
  %r74 = trunc i64 %r73 to i8
  %r75 = load i64, ptr %r36
  %r76 = add i64 %r75, 1
  %r77 = load i64, ptr %r32
  %r78 = and i64 %r76, %r77
  store i64 %r78, ptr %r36
  br label %w_c_6
w_e_8:
  %r79 = trunc i64 0 to i8
  ret i8 %r79
}

define i64 @bs_map_len(ptr %arg_m) {
entry:
  %r1 = alloca ptr
  %r4 = alloca i64
  store ptr %arg_m, ptr %r1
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
  %r8 = load i64, ptr %r7
  ret i64 %r8
}

define ptr @bs_map_keys(ptr %arg_m) {
entry:
  %r1 = alloca ptr
  %r5 = alloca i64
  %r9 = alloca i64
  %r13 = alloca ptr
  %r16 = alloca ptr
  %r20 = alloca ptr
  %r21 = alloca i64
  %r22 = alloca i64
  %r31 = alloca i64
  %r32 = alloca i1
  %r38 = alloca i64
  %r44 = alloca ptr
  store ptr %arg_m, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds i8, ptr %r2, i64 16
  %r4 = load i64, ptr %r3
  store i64 %r4, ptr %r5
  %r6 = load ptr, ptr %r1
  %r7 = getelementptr inbounds i8, ptr %r6, i64 24
  %r8 = load i64, ptr %r7
  store i64 %r8, ptr %r9
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 32
  %r12 = load ptr, ptr %r11
  store ptr %r12, ptr %r13
  %r14 = load i64, ptr %r5
  %r15 = call ptr @bs_list_alloc(i64 %r14)
  store ptr %r15, ptr %r16
  %r17 = load ptr, ptr %r16
  %r18 = getelementptr inbounds i8, ptr %r17, i64 24
  %r19 = load ptr, ptr %r18
  store ptr %r19, ptr %r20
  store i64 0, ptr %r21
  store i64 0, ptr %r22
  br label %w_c_1
w_c_1:
  %r23 = load i64, ptr %r22
  %r24 = load i64, ptr %r9
  %r25 = icmp slt i64 %r23, %r24
  br i1 %r25, label %w_b_2, label %w_e_3
w_b_2:
  %r26 = load ptr, ptr %r13
  %r27 = load i64, ptr %r22
  %r28 = mul i64 %r27, 8
  %r29 = getelementptr inbounds i8, ptr %r26, i64 %r28
  %r30 = load i64, ptr %r29
  store i64 %r30, ptr %r31
  %r33 = load i64, ptr %r31
  %r34 = icmp ne i64 %r33, 0
  store i1 %r34, ptr %r32
  br i1 %r34, label %sc_rhs_4, label %sc_end_5
sc_rhs_4:
  %r35 = load i64, ptr %r31
  %r36 = icmp ne i64 %r35, 1
  store i1 %r36, ptr %r32
  br label %sc_end_5
sc_end_5:
  %r37 = load i1, ptr %r32
  store i64 0, ptr %r38
  br i1 %r37, label %if_t_6, label %if_e_7
if_t_6:
  %r39 = load ptr, ptr %r13
  %r40 = load i64, ptr %r22
  %r41 = mul i64 %r40, 8
  %r42 = getelementptr inbounds i8, ptr %r39, i64 %r41
  %r43 = load ptr, ptr %r42
  store ptr %r43, ptr %r44
  %r45 = load ptr, ptr %r44
  call void @bs_inc_rc(ptr %r45)
  %r46 = load ptr, ptr %r20
  %r47 = load i64, ptr %r21
  %r48 = mul i64 %r47, 8
  %r49 = getelementptr inbounds i8, ptr %r46, i64 %r48
  %r50 = load ptr, ptr %r44
  store ptr %r50, ptr %r49
  %r51 = load i64, ptr %r21
  %r52 = add i64 %r51, 1
  store i64 %r52, ptr %r21
  store i64 0, ptr %r38
  br label %if_x_8
if_e_7:
  br label %if_x_8
if_x_8:
  %r53 = load i64, ptr %r38
  %r54 = load i64, ptr %r22
  %r55 = add i64 %r54, 1
  store i64 %r55, ptr %r22
  br label %w_c_1
w_e_3:
  %r56 = load ptr, ptr %r16
  ret ptr %r56
}

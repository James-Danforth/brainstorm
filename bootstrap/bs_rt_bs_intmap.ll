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
declare void @exit(i32)
declare ptr @malloc(i64)
declare void @free(ptr)



define internal i64 @bs_fn_runtime_bs_intmap_bs_bs_int_hash(i64 %arg_k) {
entry:
  %r1 = alloca i64
  %r5 = alloca i64
  store i64 %arg_k, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = sub i64 0, 7046029254386353131
  %r4 = add i64 %r2, %r3
  store i64 %r4, ptr %r5
  %r6 = load i64, ptr %r5
  %r7 = load i64, ptr %r5
  %r8 = ashr i64 %r7, 30
  %r9 = and i64 %r8, 17179869183
  %r10 = xor i64 %r6, %r9
  %r11 = sub i64 0, 4658895280553007687
  %r12 = mul i64 %r10, %r11
  store i64 %r12, ptr %r5
  %r13 = load i64, ptr %r5
  %r14 = load i64, ptr %r5
  %r15 = ashr i64 %r14, 27
  %r16 = and i64 %r15, 137438953471
  %r17 = xor i64 %r13, %r16
  %r18 = sub i64 0, 7723592293110705685
  %r19 = mul i64 %r17, %r18
  store i64 %r19, ptr %r5
  %r20 = load i64, ptr %r5
  %r21 = load i64, ptr %r5
  %r22 = ashr i64 %r21, 31
  %r23 = and i64 %r22, 8589934591
  %r24 = xor i64 %r20, %r23
  ret i64 %r24
}

define internal ptr @bs_fn_runtime_bs_intmap_bs_intmap_alloc_cap(i64 %arg_cap) {
entry:
  %r1 = alloca i64
  %r5 = alloca ptr
  %r9 = alloca ptr
  %r13 = alloca ptr
  %r16 = alloca ptr
  %r17 = alloca i1
  %r18 = alloca i1
  %r27 = alloca i64
  store i64 %arg_cap, ptr %r1
  %r2 = trunc i64 10 to i32
  %r3 = trunc i64 0 to i32
  %r4 = call ptr @bs_alloc(i32 %r2, i32 %r3, i64 48)
  store ptr %r4, ptr %r5
  %r6 = load i64, ptr %r1
  %r7 = mul i64 %r6, 8
  %r8 = call ptr @malloc(i64 %r7)
  store ptr %r8, ptr %r9
  %r10 = load i64, ptr %r1
  %r11 = mul i64 %r10, 8
  %r12 = call ptr @malloc(i64 %r11)
  store ptr %r12, ptr %r13
  %r14 = load i64, ptr %r1
  %r15 = call ptr @calloc(i64 %r14, i64 1)
  store ptr %r15, ptr %r16
  %r19 = load ptr, ptr %r9
  %r20 = icmp eq ptr %r19, null
  store i1 %r20, ptr %r18
  br i1 %r20, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r21 = load ptr, ptr %r13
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
  %r37 = load ptr, ptr %r9
  store ptr %r37, ptr %r36
  %r38 = load ptr, ptr %r5
  %r39 = getelementptr inbounds i8, ptr %r38, i64 40
  %r40 = load ptr, ptr %r13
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

define internal i64 @bs_fn_runtime_bs_intmap_bs_intmap_insert_raw(ptr %arg_ks, ptr %arg_vs, ptr %arg_st, i64 %arg_cap, i64 %arg_key, i64 %arg_val) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca i64
  %r5 = alloca i64
  %r6 = alloca i64
  %r9 = alloca i64
  %r14 = alloca i64
  store ptr %arg_ks, ptr %r1
  store ptr %arg_vs, ptr %r2
  store ptr %arg_st, ptr %r3
  store i64 %arg_cap, ptr %r4
  store i64 %arg_key, ptr %r5
  store i64 %arg_val, ptr %r6
  %r7 = load i64, ptr %r4
  %r8 = sub i64 %r7, 1
  store i64 %r8, ptr %r9
  %r10 = load i64, ptr %r5
  %r11 = call i64 @bs_fn_runtime_bs_intmap_bs_bs_int_hash(i64 %r10)
  %r12 = load i64, ptr %r9
  %r13 = and i64 %r11, %r12
  store i64 %r13, ptr %r14
  br label %w_c_1
w_c_1:
  %r15 = load ptr, ptr %r3
  %r16 = load i64, ptr %r14
  %r17 = getelementptr inbounds i8, ptr %r15, i64 %r16
  %r18 = load i8, ptr %r17
  %r19 = zext i8 %r18 to i64
  %r20 = icmp eq i64 %r19, 1
  br i1 %r20, label %w_b_2, label %w_e_3
w_b_2:
  %r21 = load i64, ptr %r14
  %r22 = add i64 %r21, 1
  %r23 = load i64, ptr %r9
  %r24 = and i64 %r22, %r23
  store i64 %r24, ptr %r14
  br label %w_c_1
w_e_3:
  %r25 = load ptr, ptr %r1
  %r26 = load i64, ptr %r14
  %r27 = mul i64 %r26, 8
  %r28 = getelementptr inbounds i8, ptr %r25, i64 %r27
  %r29 = load i64, ptr %r5
  store i64 %r29, ptr %r28
  %r30 = load ptr, ptr %r2
  %r31 = load i64, ptr %r14
  %r32 = mul i64 %r31, 8
  %r33 = getelementptr inbounds i8, ptr %r30, i64 %r32
  %r34 = load i64, ptr %r6
  store i64 %r34, ptr %r33
  %r35 = load ptr, ptr %r3
  %r36 = load i64, ptr %r14
  %r37 = getelementptr inbounds i8, ptr %r35, i64 %r36
  %r38 = trunc i64 1 to i8
  store i8 %r38, ptr %r37
  ret i64 0
}

define internal i64 @bs_fn_runtime_bs_intmap_bs_intmap_rehash_inplace(ptr %arg_m, i64 %arg_ncap) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r6 = alloca i64
  %r10 = alloca ptr
  %r14 = alloca ptr
  %r18 = alloca ptr
  %r22 = alloca ptr
  %r26 = alloca ptr
  %r29 = alloca ptr
  %r30 = alloca i1
  %r31 = alloca i1
  %r40 = alloca i64
  %r43 = alloca i64
  %r44 = alloca i64
  %r54 = alloca i64
  %r79 = alloca i64
  %r86 = alloca i64
  %r93 = alloca i64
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
  %r20 = mul i64 %r19, 8
  %r21 = call ptr @malloc(i64 %r20)
  store ptr %r21, ptr %r22
  %r23 = load i64, ptr %r2
  %r24 = mul i64 %r23, 8
  %r25 = call ptr @malloc(i64 %r24)
  store ptr %r25, ptr %r26
  %r27 = load i64, ptr %r2
  %r28 = call ptr @calloc(i64 %r27, i64 1)
  store ptr %r28, ptr %r29
  %r32 = load ptr, ptr %r22
  %r33 = icmp eq ptr %r32, null
  store i1 %r33, ptr %r31
  br i1 %r33, label %sc_end_2, label %sc_rhs_1
sc_rhs_1:
  %r34 = load ptr, ptr %r26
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
  %r48 = load ptr, ptr %r18
  %r49 = load i64, ptr %r44
  %r50 = getelementptr inbounds i8, ptr %r48, i64 %r49
  %r51 = load i8, ptr %r50
  %r52 = zext i8 %r51 to i64
  %r53 = icmp eq i64 %r52, 1
  store i64 0, ptr %r54
  br i1 %r53, label %if_t_11, label %if_e_12
if_t_11:
  %r55 = load ptr, ptr %r22
  %r56 = load ptr, ptr %r26
  %r57 = load ptr, ptr %r29
  %r58 = load i64, ptr %r2
  %r59 = load ptr, ptr %r10
  %r60 = load i64, ptr %r44
  %r61 = mul i64 %r60, 8
  %r62 = getelementptr inbounds i8, ptr %r59, i64 %r61
  %r63 = load i64, ptr %r62
  %r64 = load ptr, ptr %r14
  %r65 = load i64, ptr %r44
  %r66 = mul i64 %r65, 8
  %r67 = getelementptr inbounds i8, ptr %r64, i64 %r66
  %r68 = load i64, ptr %r67
  %r69 = call i64 @bs_fn_runtime_bs_intmap_bs_intmap_insert_raw(ptr %r55, ptr %r56, ptr %r57, i64 %r58, i64 %r63, i64 %r68)
  %r70 = load i64, ptr %r43
  %r71 = add i64 %r70, 1
  store i64 %r71, ptr %r43
  store i64 0, ptr %r54
  br label %if_x_13
if_e_12:
  br label %if_x_13
if_x_13:
  %r72 = load i64, ptr %r54
  %r73 = load i64, ptr %r44
  %r74 = add i64 %r73, 1
  store i64 %r74, ptr %r44
  br label %w_c_8
w_e_10:
  %r75 = load ptr, ptr %r10
  %r76 = icmp eq ptr %r75, null
  %r78 = xor i1 %r76, true
  store i64 0, ptr %r79
  br i1 %r78, label %if_t_14, label %if_e_15
if_t_14:
  %r80 = load ptr, ptr %r10
  call void @free(ptr %r80)
  store i64 0, ptr %r79
  br label %if_x_16
if_e_15:
  br label %if_x_16
if_x_16:
  %r81 = load i64, ptr %r79
  %r82 = load ptr, ptr %r14
  %r83 = icmp eq ptr %r82, null
  %r85 = xor i1 %r83, true
  store i64 0, ptr %r86
  br i1 %r85, label %if_t_17, label %if_e_18
if_t_17:
  %r87 = load ptr, ptr %r14
  call void @free(ptr %r87)
  store i64 0, ptr %r86
  br label %if_x_19
if_e_18:
  br label %if_x_19
if_x_19:
  %r88 = load i64, ptr %r86
  %r89 = load ptr, ptr %r18
  %r90 = icmp eq ptr %r89, null
  %r92 = xor i1 %r90, true
  store i64 0, ptr %r93
  br i1 %r92, label %if_t_20, label %if_e_21
if_t_20:
  %r94 = load ptr, ptr %r18
  call void @free(ptr %r94)
  store i64 0, ptr %r93
  br label %if_x_22
if_e_21:
  br label %if_x_22
if_x_22:
  %r95 = load i64, ptr %r93
  %r96 = load ptr, ptr %r1
  %r97 = getelementptr inbounds i8, ptr %r96, i64 16
  %r98 = load i64, ptr %r43
  store i64 %r98, ptr %r97
  %r99 = load ptr, ptr %r1
  %r100 = getelementptr inbounds i8, ptr %r99, i64 24
  %r101 = load i64, ptr %r2
  store i64 %r101, ptr %r100
  %r102 = load ptr, ptr %r1
  %r103 = getelementptr inbounds i8, ptr %r102, i64 32
  %r104 = load ptr, ptr %r22
  store ptr %r104, ptr %r103
  %r105 = load ptr, ptr %r1
  %r106 = getelementptr inbounds i8, ptr %r105, i64 40
  %r107 = load ptr, ptr %r26
  store ptr %r107, ptr %r106
  %r108 = load ptr, ptr %r1
  %r109 = getelementptr inbounds i8, ptr %r108, i64 48
  %r110 = load ptr, ptr %r29
  store ptr %r110, ptr %r109
  %r111 = load ptr, ptr %r1
  %r112 = getelementptr inbounds i8, ptr %r111, i64 56
  %r113 = load i64, ptr %r43
  store i64 %r113, ptr %r112
  ret i64 0
}

define ptr @bs_intmap_new() {
entry:
  %r1 = trunc i64 10 to i32
  %r2 = trunc i64 0 to i32
  %r3 = call ptr @bs_alloc(i32 %r1, i32 %r2, i64 48)
  ret ptr %r3
}

define ptr @bs_intmap_set(ptr %arg_m, i64 %arg_key, i64 %arg_val) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i64
  %r6 = alloca i64
  %r8 = alloca ptr
  %r31 = alloca i64
  %r35 = alloca i64
  %r39 = alloca ptr
  %r43 = alloca ptr
  %r47 = alloca ptr
  %r50 = alloca i64
  %r53 = alloca i64
  %r64 = alloca ptr
  %r68 = alloca ptr
  %r72 = alloca ptr
  %r76 = alloca ptr
  %r77 = alloca i64
  %r78 = alloca i64
  %r83 = alloca i64
  %r84 = alloca i64
  %r94 = alloca i64
  %r100 = alloca i64
  %r104 = alloca i64
  %r132 = alloca i64
  store ptr %arg_m, ptr %r1
  store i64 %arg_key, ptr %r2
  store i64 %arg_val, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = icmp eq ptr %r4, null
  store i64 0, ptr %r6
  br i1 %r5, label %if_t_1, label %if_e_2
if_t_1:
  %r7 = call ptr @bs_fn_runtime_bs_intmap_bs_intmap_alloc_cap(i64 8)
  store ptr %r7, ptr %r8
  %r9 = load ptr, ptr %r8
  %r10 = getelementptr inbounds i8, ptr %r9, i64 32
  %r11 = load ptr, ptr %r10
  %r12 = load ptr, ptr %r8
  %r13 = getelementptr inbounds i8, ptr %r12, i64 40
  %r14 = load ptr, ptr %r13
  %r15 = load ptr, ptr %r8
  %r16 = getelementptr inbounds i8, ptr %r15, i64 48
  %r17 = load ptr, ptr %r16
  %r18 = load i64, ptr %r2
  %r19 = load i64, ptr %r3
  %r20 = call i64 @bs_fn_runtime_bs_intmap_bs_intmap_insert_raw(ptr %r11, ptr %r14, ptr %r17, i64 8, i64 %r18, i64 %r19)
  %r21 = load ptr, ptr %r8
  %r22 = getelementptr inbounds i8, ptr %r21, i64 16
  store i64 1, ptr %r22
  %r23 = load ptr, ptr %r8
  %r24 = getelementptr inbounds i8, ptr %r23, i64 56
  store i64 1, ptr %r24
  %r25 = load ptr, ptr %r8
  ret ptr %r25
if_e_2:
  br label %if_x_3
if_x_3:
  %r26 = load i64, ptr %r6
  %r27 = inttoptr i64 %r26 to ptr
  %r28 = load ptr, ptr %r1
  %r29 = getelementptr inbounds i8, ptr %r28, i64 16
  %r30 = load i64, ptr %r29
  store i64 %r30, ptr %r31
  %r32 = load ptr, ptr %r1
  %r33 = getelementptr inbounds i8, ptr %r32, i64 24
  %r34 = load i64, ptr %r33
  store i64 %r34, ptr %r35
  %r36 = load ptr, ptr %r1
  %r37 = getelementptr inbounds i8, ptr %r36, i64 32
  %r38 = load ptr, ptr %r37
  store ptr %r38, ptr %r39
  %r40 = load ptr, ptr %r1
  %r41 = getelementptr inbounds i8, ptr %r40, i64 40
  %r42 = load ptr, ptr %r41
  store ptr %r42, ptr %r43
  %r44 = load ptr, ptr %r1
  %r45 = getelementptr inbounds i8, ptr %r44, i64 48
  %r46 = load ptr, ptr %r45
  store ptr %r46, ptr %r47
  %r48 = load i64, ptr %r35
  %r49 = icmp slt i64 %r48, 8
  store i64 0, ptr %r50
  br i1 %r49, label %if_t_4, label %if_e_5
if_t_4:
  store i64 8, ptr %r50
  br label %if_x_6
if_e_5:
  %r51 = load i64, ptr %r35
  store i64 %r51, ptr %r50
  br label %if_x_6
if_x_6:
  %r52 = load i64, ptr %r50
  store i64 %r52, ptr %r53
  br label %w_c_7
w_c_7:
  %r54 = load i64, ptr %r31
  %r55 = add i64 %r54, 1
  %r56 = mul i64 %r55, 10
  %r57 = load i64, ptr %r53
  %r58 = mul i64 %r57, 7
  %r59 = icmp sge i64 %r56, %r58
  br i1 %r59, label %w_b_8, label %w_e_9
w_b_8:
  %r60 = load i64, ptr %r53
  %r61 = mul i64 %r60, 2
  store i64 %r61, ptr %r53
  br label %w_c_7
w_e_9:
  %r62 = load i64, ptr %r53
  %r63 = call ptr @bs_fn_runtime_bs_intmap_bs_intmap_alloc_cap(i64 %r62)
  store ptr %r63, ptr %r64
  %r65 = load ptr, ptr %r64
  %r66 = getelementptr inbounds i8, ptr %r65, i64 32
  %r67 = load ptr, ptr %r66
  store ptr %r67, ptr %r68
  %r69 = load ptr, ptr %r64
  %r70 = getelementptr inbounds i8, ptr %r69, i64 40
  %r71 = load ptr, ptr %r70
  store ptr %r71, ptr %r72
  %r73 = load ptr, ptr %r64
  %r74 = getelementptr inbounds i8, ptr %r73, i64 48
  %r75 = load ptr, ptr %r74
  store ptr %r75, ptr %r76
  store i64 0, ptr %r77
  store i64 0, ptr %r78
  %r79 = load ptr, ptr %r47
  %r80 = icmp eq ptr %r79, null
  %r82 = xor i1 %r80, true
  store i64 0, ptr %r83
  br i1 %r82, label %if_t_10, label %if_e_11
if_t_10:
  store i64 0, ptr %r84
  br label %w_c_13
w_c_13:
  %r85 = load i64, ptr %r84
  %r86 = load i64, ptr %r35
  %r87 = icmp slt i64 %r85, %r86
  br i1 %r87, label %w_b_14, label %w_e_15
w_b_14:
  %r88 = load ptr, ptr %r47
  %r89 = load i64, ptr %r84
  %r90 = getelementptr inbounds i8, ptr %r88, i64 %r89
  %r91 = load i8, ptr %r90
  %r92 = zext i8 %r91 to i64
  %r93 = icmp eq i64 %r92, 1
  store i64 0, ptr %r94
  br i1 %r93, label %if_t_16, label %if_e_17
if_t_16:
  %r95 = load ptr, ptr %r39
  %r96 = load i64, ptr %r84
  %r97 = mul i64 %r96, 8
  %r98 = getelementptr inbounds i8, ptr %r95, i64 %r97
  %r99 = load i64, ptr %r98
  store i64 %r99, ptr %r100
  %r101 = load i64, ptr %r100
  %r102 = load i64, ptr %r2
  %r103 = icmp eq i64 %r101, %r102
  store i64 0, ptr %r104
  br i1 %r103, label %if_t_19, label %if_e_20
if_t_19:
  %r105 = load ptr, ptr %r68
  %r106 = load ptr, ptr %r72
  %r107 = load ptr, ptr %r76
  %r108 = load i64, ptr %r53
  %r109 = load i64, ptr %r2
  %r110 = load i64, ptr %r3
  %r111 = call i64 @bs_fn_runtime_bs_intmap_bs_intmap_insert_raw(ptr %r105, ptr %r106, ptr %r107, i64 %r108, i64 %r109, i64 %r110)
  store i64 1, ptr %r77
  store i64 0, ptr %r104
  br label %if_x_21
if_e_20:
  %r112 = load ptr, ptr %r68
  %r113 = load ptr, ptr %r72
  %r114 = load ptr, ptr %r76
  %r115 = load i64, ptr %r53
  %r116 = load i64, ptr %r100
  %r117 = load ptr, ptr %r43
  %r118 = load i64, ptr %r84
  %r119 = mul i64 %r118, 8
  %r120 = getelementptr inbounds i8, ptr %r117, i64 %r119
  %r121 = load i64, ptr %r120
  %r122 = call i64 @bs_fn_runtime_bs_intmap_bs_intmap_insert_raw(ptr %r112, ptr %r113, ptr %r114, i64 %r115, i64 %r116, i64 %r121)
  store i64 %r122, ptr %r104
  br label %if_x_21
if_x_21:
  %r123 = load i64, ptr %r104
  %r124 = load i64, ptr %r78
  %r125 = add i64 %r124, 1
  store i64 %r125, ptr %r78
  store i64 0, ptr %r94
  br label %if_x_18
if_e_17:
  br label %if_x_18
if_x_18:
  %r126 = load i64, ptr %r94
  %r127 = load i64, ptr %r84
  %r128 = add i64 %r127, 1
  store i64 %r128, ptr %r84
  br label %w_c_13
w_e_15:
  store i64 0, ptr %r83
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r129 = load i64, ptr %r83
  %r130 = load i64, ptr %r77
  %r131 = icmp eq i64 %r130, 0
  store i64 0, ptr %r132
  br i1 %r131, label %if_t_22, label %if_e_23
if_t_22:
  %r133 = load ptr, ptr %r68
  %r134 = load ptr, ptr %r72
  %r135 = load ptr, ptr %r76
  %r136 = load i64, ptr %r53
  %r137 = load i64, ptr %r2
  %r138 = load i64, ptr %r3
  %r139 = call i64 @bs_fn_runtime_bs_intmap_bs_intmap_insert_raw(ptr %r133, ptr %r134, ptr %r135, i64 %r136, i64 %r137, i64 %r138)
  %r140 = load i64, ptr %r78
  %r141 = add i64 %r140, 1
  store i64 %r141, ptr %r78
  store i64 0, ptr %r132
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r142 = load i64, ptr %r132
  %r143 = load ptr, ptr %r64
  %r144 = getelementptr inbounds i8, ptr %r143, i64 16
  %r145 = load i64, ptr %r78
  store i64 %r145, ptr %r144
  %r146 = load ptr, ptr %r64
  %r147 = getelementptr inbounds i8, ptr %r146, i64 56
  %r148 = load i64, ptr %r78
  store i64 %r148, ptr %r147
  %r149 = load ptr, ptr %r64
  ret ptr %r149
}

define ptr @bs_intmap_set_mut(ptr %arg_m, i64 %arg_key, i64 %arg_val) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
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
  %r77 = alloca i64
  %r79 = alloca i64
  %r85 = alloca i64
  %r88 = alloca i64
  %r91 = alloca i64
  %r95 = alloca i64
  %r118 = alloca i64
  %r131 = alloca i64
  %r134 = alloca i64
  %r144 = alloca i64
  store ptr %arg_m, ptr %r1
  store i64 %arg_key, ptr %r2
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
  %r55 = call i64 @bs_fn_runtime_bs_intmap_bs_intmap_rehash_inplace(ptr %r53, i64 %r54)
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
  %r70 = load i64, ptr %r17
  %r71 = sub i64 %r70, 1
  store i64 %r71, ptr %r72
  %r73 = load i64, ptr %r2
  %r74 = call i64 @bs_fn_runtime_bs_intmap_bs_bs_int_hash(i64 %r73)
  %r75 = load i64, ptr %r72
  %r76 = and i64 %r74, %r75
  store i64 %r76, ptr %r77
  %r78 = sub i64 0, 1
  store i64 %r78, ptr %r79
  br label %w_c_17
w_c_17:
  br i1 true, label %w_b_18, label %w_e_19
w_b_18:
  %r80 = load ptr, ptr %r69
  %r81 = load i64, ptr %r77
  %r82 = getelementptr inbounds i8, ptr %r80, i64 %r81
  %r83 = load i8, ptr %r82
  %r84 = zext i8 %r83 to i64
  store i64 %r84, ptr %r85
  %r86 = load i64, ptr %r85
  %r87 = icmp eq i64 %r86, 0
  store i64 0, ptr %r88
  br i1 %r87, label %if_t_20, label %if_e_21
if_t_20:
  %r89 = load i64, ptr %r79
  %r90 = icmp sge i64 %r89, 0
  store i64 0, ptr %r91
  br i1 %r90, label %if_t_23, label %if_e_24
if_t_23:
  %r92 = load i64, ptr %r79
  store i64 %r92, ptr %r91
  br label %if_x_25
if_e_24:
  %r93 = load i64, ptr %r77
  store i64 %r93, ptr %r91
  br label %if_x_25
if_x_25:
  %r94 = load i64, ptr %r91
  store i64 %r94, ptr %r95
  %r96 = load ptr, ptr %r61
  %r97 = load i64, ptr %r95
  %r98 = mul i64 %r97, 8
  %r99 = getelementptr inbounds i8, ptr %r96, i64 %r98
  %r100 = load i64, ptr %r2
  store i64 %r100, ptr %r99
  %r101 = load ptr, ptr %r65
  %r102 = load i64, ptr %r95
  %r103 = mul i64 %r102, 8
  %r104 = getelementptr inbounds i8, ptr %r101, i64 %r103
  %r105 = load i64, ptr %r3
  store i64 %r105, ptr %r104
  %r106 = load ptr, ptr %r69
  %r107 = load i64, ptr %r95
  %r108 = getelementptr inbounds i8, ptr %r106, i64 %r107
  %r109 = trunc i64 1 to i8
  store i8 %r109, ptr %r108
  %r110 = load ptr, ptr %r1
  %r111 = getelementptr inbounds i8, ptr %r110, i64 16
  %r112 = load ptr, ptr %r1
  %r113 = getelementptr inbounds i8, ptr %r112, i64 16
  %r114 = load i64, ptr %r113
  %r115 = add i64 %r114, 1
  store i64 %r115, ptr %r111
  %r116 = load i64, ptr %r79
  %r117 = icmp slt i64 %r116, 0
  store i64 0, ptr %r118
  br i1 %r117, label %if_t_26, label %if_e_27
if_t_26:
  %r119 = load ptr, ptr %r1
  %r120 = getelementptr inbounds i8, ptr %r119, i64 56
  %r121 = load ptr, ptr %r1
  %r122 = getelementptr inbounds i8, ptr %r121, i64 56
  %r123 = load i64, ptr %r122
  %r124 = add i64 %r123, 1
  store i64 %r124, ptr %r120
  store i64 0, ptr %r118
  br label %if_x_28
if_e_27:
  br label %if_x_28
if_x_28:
  %r125 = load i64, ptr %r118
  %r126 = load ptr, ptr %r1
  ret ptr %r126
if_e_21:
  br label %if_x_22
if_x_22:
  %r127 = load i64, ptr %r88
  %r128 = inttoptr i64 %r127 to ptr
  %r129 = load i64, ptr %r85
  %r130 = icmp eq i64 %r129, 2
  store i64 0, ptr %r131
  br i1 %r130, label %if_t_29, label %if_e_30
if_t_29:
  %r132 = load i64, ptr %r79
  %r133 = icmp slt i64 %r132, 0
  store i64 0, ptr %r134
  br i1 %r133, label %if_t_32, label %if_e_33
if_t_32:
  %r135 = load i64, ptr %r77
  store i64 %r135, ptr %r79
  store i64 0, ptr %r134
  br label %if_x_34
if_e_33:
  br label %if_x_34
if_x_34:
  %r136 = load i64, ptr %r134
  store i64 %r136, ptr %r131
  br label %if_x_31
if_e_30:
  %r137 = load ptr, ptr %r61
  %r138 = load i64, ptr %r77
  %r139 = mul i64 %r138, 8
  %r140 = getelementptr inbounds i8, ptr %r137, i64 %r139
  %r141 = load i64, ptr %r140
  %r142 = load i64, ptr %r2
  %r143 = icmp eq i64 %r141, %r142
  store i64 0, ptr %r144
  br i1 %r143, label %if_t_35, label %if_e_36
if_t_35:
  %r145 = load ptr, ptr %r65
  %r146 = load i64, ptr %r77
  %r147 = mul i64 %r146, 8
  %r148 = getelementptr inbounds i8, ptr %r145, i64 %r147
  %r149 = load i64, ptr %r3
  store i64 %r149, ptr %r148
  %r150 = load ptr, ptr %r1
  ret ptr %r150
if_e_36:
  br label %if_x_37
if_x_37:
  %r151 = load i64, ptr %r144
  %r152 = inttoptr i64 %r151 to ptr
  %r153 = ptrtoint ptr %r152 to i64
  store i64 %r153, ptr %r131
  br label %if_x_31
if_x_31:
  %r154 = load i64, ptr %r131
  %r155 = inttoptr i64 %r154 to ptr
  %r156 = load i64, ptr %r77
  %r157 = add i64 %r156, 1
  %r158 = load i64, ptr %r72
  %r159 = and i64 %r157, %r158
  store i64 %r159, ptr %r77
  br label %w_c_17
w_e_19:
  store i64 0, ptr %r13
  br label %if_x_5
if_e_4:
  br label %if_x_5
if_x_5:
  %r160 = load i64, ptr %r13
  %r161 = load ptr, ptr %r1
  %r162 = load i64, ptr %r2
  %r163 = load i64, ptr %r3
  %r164 = call ptr @bs_intmap_set(ptr %r161, i64 %r162, i64 %r163)
  ret ptr %r164
}

define ptr @bs_intmap_get(ptr %arg_m, i64 %arg_key) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i1
  %r11 = alloca i64
  %r18 = alloca i64
  %r22 = alloca ptr
  %r26 = alloca ptr
  %r30 = alloca ptr
  %r33 = alloca i64
  %r38 = alloca i64
  %r44 = alloca i64
  %r47 = alloca i64
  %r51 = alloca i1
  %r62 = alloca i64
  store ptr %arg_m, ptr %r1
  store i64 %arg_key, ptr %r2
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
  %r31 = load i64, ptr %r18
  %r32 = sub i64 %r31, 1
  store i64 %r32, ptr %r33
  %r34 = load i64, ptr %r2
  %r35 = call i64 @bs_fn_runtime_bs_intmap_bs_bs_int_hash(i64 %r34)
  %r36 = load i64, ptr %r33
  %r37 = and i64 %r35, %r36
  store i64 %r37, ptr %r38
  br label %w_c_6
w_c_6:
  br i1 true, label %w_b_7, label %w_e_8
w_b_7:
  %r39 = load ptr, ptr %r30
  %r40 = load i64, ptr %r38
  %r41 = getelementptr inbounds i8, ptr %r39, i64 %r40
  %r42 = load i8, ptr %r41
  %r43 = zext i8 %r42 to i64
  store i64 %r43, ptr %r44
  %r45 = load i64, ptr %r44
  %r46 = icmp eq i64 %r45, 0
  store i64 0, ptr %r47
  br i1 %r46, label %if_t_9, label %if_e_10
if_t_9:
  %r48 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r48
if_e_10:
  br label %if_x_11
if_x_11:
  %r49 = load i64, ptr %r47
  %r50 = inttoptr i64 %r49 to ptr
  %r52 = load i64, ptr %r44
  %r53 = icmp eq i64 %r52, 1
  store i1 %r53, ptr %r51
  br i1 %r53, label %sc_rhs_12, label %sc_end_13
sc_rhs_12:
  %r54 = load ptr, ptr %r22
  %r55 = load i64, ptr %r38
  %r56 = mul i64 %r55, 8
  %r57 = getelementptr inbounds i8, ptr %r54, i64 %r56
  %r58 = load i64, ptr %r57
  %r59 = load i64, ptr %r2
  %r60 = icmp eq i64 %r58, %r59
  store i1 %r60, ptr %r51
  br label %sc_end_13
sc_end_13:
  %r61 = load i1, ptr %r51
  store i64 0, ptr %r62
  br i1 %r61, label %if_t_14, label %if_e_15
if_t_14:
  %r63 = load ptr, ptr %r26
  %r64 = load i64, ptr %r38
  %r65 = mul i64 %r64, 8
  %r66 = getelementptr inbounds i8, ptr %r63, i64 %r65
  %r67 = load i64, ptr %r66
  %r68 = call ptr @bs_enum_new(i64 1, i64 %r67)
  ret ptr %r68
if_e_15:
  br label %if_x_16
if_x_16:
  %r69 = load i64, ptr %r62
  %r70 = inttoptr i64 %r69 to ptr
  %r71 = load i64, ptr %r38
  %r72 = add i64 %r71, 1
  %r73 = load i64, ptr %r33
  %r74 = and i64 %r72, %r73
  store i64 %r74, ptr %r38
  br label %w_c_6
w_e_8:
  %r75 = call ptr @bs_enum_new(i64 0, i64 0)
  ret ptr %r75
}

define i8 @bs_intmap_has(ptr %arg_m, i64 %arg_key) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca i1
  %r11 = alloca i64
  %r18 = alloca i64
  %r22 = alloca ptr
  %r26 = alloca ptr
  %r29 = alloca i64
  %r34 = alloca i64
  %r40 = alloca i64
  %r43 = alloca i64
  %r47 = alloca i1
  %r58 = alloca i64
  store ptr %arg_m, ptr %r1
  store i64 %arg_key, ptr %r2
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
  %r27 = load i64, ptr %r18
  %r28 = sub i64 %r27, 1
  store i64 %r28, ptr %r29
  %r30 = load i64, ptr %r2
  %r31 = call i64 @bs_fn_runtime_bs_intmap_bs_bs_int_hash(i64 %r30)
  %r32 = load i64, ptr %r29
  %r33 = and i64 %r31, %r32
  store i64 %r33, ptr %r34
  br label %w_c_6
w_c_6:
  br i1 true, label %w_b_7, label %w_e_8
w_b_7:
  %r35 = load ptr, ptr %r26
  %r36 = load i64, ptr %r34
  %r37 = getelementptr inbounds i8, ptr %r35, i64 %r36
  %r38 = load i8, ptr %r37
  %r39 = zext i8 %r38 to i64
  store i64 %r39, ptr %r40
  %r41 = load i64, ptr %r40
  %r42 = icmp eq i64 %r41, 0
  store i64 0, ptr %r43
  br i1 %r42, label %if_t_9, label %if_e_10
if_t_9:
  %r44 = trunc i64 0 to i8
  ret i8 %r44
if_e_10:
  br label %if_x_11
if_x_11:
  %r45 = load i64, ptr %r43
  %r46 = trunc i64 %r45 to i8
  %r48 = load i64, ptr %r40
  %r49 = icmp eq i64 %r48, 1
  store i1 %r49, ptr %r47
  br i1 %r49, label %sc_rhs_12, label %sc_end_13
sc_rhs_12:
  %r50 = load ptr, ptr %r22
  %r51 = load i64, ptr %r34
  %r52 = mul i64 %r51, 8
  %r53 = getelementptr inbounds i8, ptr %r50, i64 %r52
  %r54 = load i64, ptr %r53
  %r55 = load i64, ptr %r2
  %r56 = icmp eq i64 %r54, %r55
  store i1 %r56, ptr %r47
  br label %sc_end_13
sc_end_13:
  %r57 = load i1, ptr %r47
  store i64 0, ptr %r58
  br i1 %r57, label %if_t_14, label %if_e_15
if_t_14:
  %r59 = trunc i64 1 to i8
  ret i8 %r59
if_e_15:
  br label %if_x_16
if_x_16:
  %r60 = load i64, ptr %r58
  %r61 = trunc i64 %r60 to i8
  %r62 = load i64, ptr %r34
  %r63 = add i64 %r62, 1
  %r64 = load i64, ptr %r29
  %r65 = and i64 %r63, %r64
  store i64 %r65, ptr %r34
  br label %w_c_6
w_e_8:
  %r66 = trunc i64 0 to i8
  ret i8 %r66
}

define ptr @bs_intmap_remove(ptr %arg_m, i64 %arg_key) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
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
  %r40 = alloca i64
  %r45 = alloca i64
  %r46 = alloca i64
  %r56 = alloca i64
  %r62 = alloca i64
  %r66 = alloca i64
  store ptr %arg_m, ptr %r1
  store i64 %arg_key, ptr %r2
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
  %r26 = call ptr @bs_fn_runtime_bs_intmap_bs_intmap_alloc_cap(i64 %r25)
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
  store i64 0, ptr %r40
  %r41 = load ptr, ptr %r18
  %r42 = icmp eq ptr %r41, null
  %r44 = xor i1 %r42, true
  store i64 0, ptr %r45
  br i1 %r44, label %if_t_4, label %if_e_5
if_t_4:
  store i64 0, ptr %r46
  br label %w_c_7
w_c_7:
  %r47 = load i64, ptr %r46
  %r48 = load i64, ptr %r6
  %r49 = icmp slt i64 %r47, %r48
  br i1 %r49, label %w_b_8, label %w_e_9
w_b_8:
  %r50 = load ptr, ptr %r18
  %r51 = load i64, ptr %r46
  %r52 = getelementptr inbounds i8, ptr %r50, i64 %r51
  %r53 = load i8, ptr %r52
  %r54 = zext i8 %r53 to i64
  %r55 = icmp eq i64 %r54, 1
  store i64 0, ptr %r56
  br i1 %r55, label %if_t_10, label %if_e_11
if_t_10:
  %r57 = load ptr, ptr %r10
  %r58 = load i64, ptr %r46
  %r59 = mul i64 %r58, 8
  %r60 = getelementptr inbounds i8, ptr %r57, i64 %r59
  %r61 = load i64, ptr %r60
  store i64 %r61, ptr %r62
  %r63 = load i64, ptr %r62
  %r64 = load i64, ptr %r2
  %r65 = icmp ne i64 %r63, %r64
  store i64 0, ptr %r66
  br i1 %r65, label %if_t_13, label %if_e_14
if_t_13:
  %r67 = load ptr, ptr %r31
  %r68 = load ptr, ptr %r35
  %r69 = load ptr, ptr %r39
  %r70 = load i64, ptr %r24
  %r71 = load i64, ptr %r62
  %r72 = load ptr, ptr %r14
  %r73 = load i64, ptr %r46
  %r74 = mul i64 %r73, 8
  %r75 = getelementptr inbounds i8, ptr %r72, i64 %r74
  %r76 = load i64, ptr %r75
  %r77 = call i64 @bs_fn_runtime_bs_intmap_bs_intmap_insert_raw(ptr %r67, ptr %r68, ptr %r69, i64 %r70, i64 %r71, i64 %r76)
  %r78 = load i64, ptr %r40
  %r79 = add i64 %r78, 1
  store i64 %r79, ptr %r40
  store i64 0, ptr %r66
  br label %if_x_15
if_e_14:
  br label %if_x_15
if_x_15:
  %r80 = load i64, ptr %r66
  store i64 %r80, ptr %r56
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r81 = load i64, ptr %r56
  %r82 = load i64, ptr %r46
  %r83 = add i64 %r82, 1
  store i64 %r83, ptr %r46
  br label %w_c_7
w_e_9:
  store i64 0, ptr %r45
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r84 = load i64, ptr %r45
  %r85 = load ptr, ptr %r27
  %r86 = getelementptr inbounds i8, ptr %r85, i64 16
  %r87 = load i64, ptr %r40
  store i64 %r87, ptr %r86
  %r88 = load ptr, ptr %r27
  %r89 = getelementptr inbounds i8, ptr %r88, i64 56
  %r90 = load i64, ptr %r40
  store i64 %r90, ptr %r89
  %r91 = load ptr, ptr %r27
  ret ptr %r91
}

define i64 @bs_intmap_len(ptr %arg_m) {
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

define ptr @bs_intmap_keys(ptr %arg_m) {
entry:
  %r1 = alloca ptr
  %r5 = alloca i64
  %r9 = alloca i64
  %r13 = alloca ptr
  %r17 = alloca ptr
  %r20 = alloca ptr
  %r24 = alloca ptr
  %r25 = alloca i64
  %r26 = alloca i64
  %r36 = alloca i64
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
  %r14 = load ptr, ptr %r1
  %r15 = getelementptr inbounds i8, ptr %r14, i64 48
  %r16 = load ptr, ptr %r15
  store ptr %r16, ptr %r17
  %r18 = load i64, ptr %r5
  %r19 = call ptr @bs_list_alloc(i64 %r18)
  store ptr %r19, ptr %r20
  %r21 = load ptr, ptr %r20
  %r22 = getelementptr inbounds i8, ptr %r21, i64 24
  %r23 = load ptr, ptr %r22
  store ptr %r23, ptr %r24
  store i64 0, ptr %r25
  store i64 0, ptr %r26
  br label %w_c_1
w_c_1:
  %r27 = load i64, ptr %r26
  %r28 = load i64, ptr %r9
  %r29 = icmp slt i64 %r27, %r28
  br i1 %r29, label %w_b_2, label %w_e_3
w_b_2:
  %r30 = load ptr, ptr %r17
  %r31 = load i64, ptr %r26
  %r32 = getelementptr inbounds i8, ptr %r30, i64 %r31
  %r33 = load i8, ptr %r32
  %r34 = zext i8 %r33 to i64
  %r35 = icmp eq i64 %r34, 1
  store i64 0, ptr %r36
  br i1 %r35, label %if_t_4, label %if_e_5
if_t_4:
  %r37 = load ptr, ptr %r24
  %r38 = load i64, ptr %r25
  %r39 = mul i64 %r38, 8
  %r40 = getelementptr inbounds i8, ptr %r37, i64 %r39
  %r41 = load ptr, ptr %r13
  %r42 = load i64, ptr %r26
  %r43 = mul i64 %r42, 8
  %r44 = getelementptr inbounds i8, ptr %r41, i64 %r43
  %r45 = load i64, ptr %r44
  store i64 %r45, ptr %r40
  %r46 = load i64, ptr %r25
  %r47 = add i64 %r46, 1
  store i64 %r47, ptr %r25
  store i64 0, ptr %r36
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r48 = load i64, ptr %r36
  %r49 = load i64, ptr %r26
  %r50 = add i64 %r49, 1
  store i64 %r50, ptr %r26
  br label %w_c_1
w_e_3:
  %r51 = load ptr, ptr %r20
  ret ptr %r51
}

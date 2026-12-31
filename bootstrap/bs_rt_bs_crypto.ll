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
declare ptr @memset(ptr, i32, i64)
declare void @exit(i32)
declare ptr @malloc(i64)
declare void @free(ptr)



define internal i64 @bs_fn_runtime_bs_crypto_bs_rotr32(i64 %arg_x, i64 %arg_n) {
entry:
  %r1 = alloca i64
  %r2 = alloca i64
  store i64 %arg_x, ptr %r1
  store i64 %arg_n, ptr %r2
  %r3 = load i64, ptr %r1
  %r4 = load i64, ptr %r2
  %r5 = ashr i64 %r3, %r4
  %r6 = load i64, ptr %r1
  %r7 = load i64, ptr %r2
  %r8 = sub i64 32, %r7
  %r9 = shl i64 %r6, %r8
  %r10 = and i64 %r9, 4294967295
  %r11 = or i64 %r5, %r10
  %r12 = and i64 %r11, 4294967295
  ret i64 %r12
}

define internal i64 @bs_fn_runtime_bs_crypto_bs_sha_fill_k(ptr %arg_k) {
entry:
  %r1 = alloca ptr
  store ptr %arg_k, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds i8, ptr %r2, i64 0
  store i64 1116352408, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds i8, ptr %r4, i64 8
  store i64 1899447441, ptr %r5
  %r6 = load ptr, ptr %r1
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  store i64 3049323471, ptr %r7
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 24
  store i64 3921009573, ptr %r9
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 32
  store i64 961987163, ptr %r11
  %r12 = load ptr, ptr %r1
  %r13 = getelementptr inbounds i8, ptr %r12, i64 40
  store i64 1508970993, ptr %r13
  %r14 = load ptr, ptr %r1
  %r15 = getelementptr inbounds i8, ptr %r14, i64 48
  store i64 2453635748, ptr %r15
  %r16 = load ptr, ptr %r1
  %r17 = getelementptr inbounds i8, ptr %r16, i64 56
  store i64 2870763221, ptr %r17
  %r18 = load ptr, ptr %r1
  %r19 = getelementptr inbounds i8, ptr %r18, i64 64
  store i64 3624381080, ptr %r19
  %r20 = load ptr, ptr %r1
  %r21 = getelementptr inbounds i8, ptr %r20, i64 72
  store i64 310598401, ptr %r21
  %r22 = load ptr, ptr %r1
  %r23 = getelementptr inbounds i8, ptr %r22, i64 80
  store i64 607225278, ptr %r23
  %r24 = load ptr, ptr %r1
  %r25 = getelementptr inbounds i8, ptr %r24, i64 88
  store i64 1426881987, ptr %r25
  %r26 = load ptr, ptr %r1
  %r27 = getelementptr inbounds i8, ptr %r26, i64 96
  store i64 1925078388, ptr %r27
  %r28 = load ptr, ptr %r1
  %r29 = getelementptr inbounds i8, ptr %r28, i64 104
  store i64 2162078206, ptr %r29
  %r30 = load ptr, ptr %r1
  %r31 = getelementptr inbounds i8, ptr %r30, i64 112
  store i64 2614888103, ptr %r31
  %r32 = load ptr, ptr %r1
  %r33 = getelementptr inbounds i8, ptr %r32, i64 120
  store i64 3248222580, ptr %r33
  %r34 = load ptr, ptr %r1
  %r35 = getelementptr inbounds i8, ptr %r34, i64 128
  store i64 3835390401, ptr %r35
  %r36 = load ptr, ptr %r1
  %r37 = getelementptr inbounds i8, ptr %r36, i64 136
  store i64 4022224774, ptr %r37
  %r38 = load ptr, ptr %r1
  %r39 = getelementptr inbounds i8, ptr %r38, i64 144
  store i64 264347078, ptr %r39
  %r40 = load ptr, ptr %r1
  %r41 = getelementptr inbounds i8, ptr %r40, i64 152
  store i64 604807628, ptr %r41
  %r42 = load ptr, ptr %r1
  %r43 = getelementptr inbounds i8, ptr %r42, i64 160
  store i64 770255983, ptr %r43
  %r44 = load ptr, ptr %r1
  %r45 = getelementptr inbounds i8, ptr %r44, i64 168
  store i64 1249150122, ptr %r45
  %r46 = load ptr, ptr %r1
  %r47 = getelementptr inbounds i8, ptr %r46, i64 176
  store i64 1555081692, ptr %r47
  %r48 = load ptr, ptr %r1
  %r49 = getelementptr inbounds i8, ptr %r48, i64 184
  store i64 1996064986, ptr %r49
  %r50 = load ptr, ptr %r1
  %r51 = getelementptr inbounds i8, ptr %r50, i64 192
  store i64 2554220882, ptr %r51
  %r52 = load ptr, ptr %r1
  %r53 = getelementptr inbounds i8, ptr %r52, i64 200
  store i64 2821834349, ptr %r53
  %r54 = load ptr, ptr %r1
  %r55 = getelementptr inbounds i8, ptr %r54, i64 208
  store i64 2952996808, ptr %r55
  %r56 = load ptr, ptr %r1
  %r57 = getelementptr inbounds i8, ptr %r56, i64 216
  store i64 3210313671, ptr %r57
  %r58 = load ptr, ptr %r1
  %r59 = getelementptr inbounds i8, ptr %r58, i64 224
  store i64 3336571891, ptr %r59
  %r60 = load ptr, ptr %r1
  %r61 = getelementptr inbounds i8, ptr %r60, i64 232
  store i64 3584528711, ptr %r61
  %r62 = load ptr, ptr %r1
  %r63 = getelementptr inbounds i8, ptr %r62, i64 240
  store i64 113926993, ptr %r63
  %r64 = load ptr, ptr %r1
  %r65 = getelementptr inbounds i8, ptr %r64, i64 248
  store i64 338241895, ptr %r65
  %r66 = load ptr, ptr %r1
  %r67 = getelementptr inbounds i8, ptr %r66, i64 256
  store i64 666307205, ptr %r67
  %r68 = load ptr, ptr %r1
  %r69 = getelementptr inbounds i8, ptr %r68, i64 264
  store i64 773529912, ptr %r69
  %r70 = load ptr, ptr %r1
  %r71 = getelementptr inbounds i8, ptr %r70, i64 272
  store i64 1294757372, ptr %r71
  %r72 = load ptr, ptr %r1
  %r73 = getelementptr inbounds i8, ptr %r72, i64 280
  store i64 1396182291, ptr %r73
  %r74 = load ptr, ptr %r1
  %r75 = getelementptr inbounds i8, ptr %r74, i64 288
  store i64 1695183700, ptr %r75
  %r76 = load ptr, ptr %r1
  %r77 = getelementptr inbounds i8, ptr %r76, i64 296
  store i64 1986661051, ptr %r77
  %r78 = load ptr, ptr %r1
  %r79 = getelementptr inbounds i8, ptr %r78, i64 304
  store i64 2177026350, ptr %r79
  %r80 = load ptr, ptr %r1
  %r81 = getelementptr inbounds i8, ptr %r80, i64 312
  store i64 2456956037, ptr %r81
  %r82 = load ptr, ptr %r1
  %r83 = getelementptr inbounds i8, ptr %r82, i64 320
  store i64 2730485921, ptr %r83
  %r84 = load ptr, ptr %r1
  %r85 = getelementptr inbounds i8, ptr %r84, i64 328
  store i64 2820302411, ptr %r85
  %r86 = load ptr, ptr %r1
  %r87 = getelementptr inbounds i8, ptr %r86, i64 336
  store i64 3259730800, ptr %r87
  %r88 = load ptr, ptr %r1
  %r89 = getelementptr inbounds i8, ptr %r88, i64 344
  store i64 3345764771, ptr %r89
  %r90 = load ptr, ptr %r1
  %r91 = getelementptr inbounds i8, ptr %r90, i64 352
  store i64 3516065817, ptr %r91
  %r92 = load ptr, ptr %r1
  %r93 = getelementptr inbounds i8, ptr %r92, i64 360
  store i64 3600352804, ptr %r93
  %r94 = load ptr, ptr %r1
  %r95 = getelementptr inbounds i8, ptr %r94, i64 368
  store i64 4094571909, ptr %r95
  %r96 = load ptr, ptr %r1
  %r97 = getelementptr inbounds i8, ptr %r96, i64 376
  store i64 275423344, ptr %r97
  %r98 = load ptr, ptr %r1
  %r99 = getelementptr inbounds i8, ptr %r98, i64 384
  store i64 430227734, ptr %r99
  %r100 = load ptr, ptr %r1
  %r101 = getelementptr inbounds i8, ptr %r100, i64 392
  store i64 506948616, ptr %r101
  %r102 = load ptr, ptr %r1
  %r103 = getelementptr inbounds i8, ptr %r102, i64 400
  store i64 659060556, ptr %r103
  %r104 = load ptr, ptr %r1
  %r105 = getelementptr inbounds i8, ptr %r104, i64 408
  store i64 883997877, ptr %r105
  %r106 = load ptr, ptr %r1
  %r107 = getelementptr inbounds i8, ptr %r106, i64 416
  store i64 958139571, ptr %r107
  %r108 = load ptr, ptr %r1
  %r109 = getelementptr inbounds i8, ptr %r108, i64 424
  store i64 1322822218, ptr %r109
  %r110 = load ptr, ptr %r1
  %r111 = getelementptr inbounds i8, ptr %r110, i64 432
  store i64 1537002063, ptr %r111
  %r112 = load ptr, ptr %r1
  %r113 = getelementptr inbounds i8, ptr %r112, i64 440
  store i64 1747873779, ptr %r113
  %r114 = load ptr, ptr %r1
  %r115 = getelementptr inbounds i8, ptr %r114, i64 448
  store i64 1955562222, ptr %r115
  %r116 = load ptr, ptr %r1
  %r117 = getelementptr inbounds i8, ptr %r116, i64 456
  store i64 2024104815, ptr %r117
  %r118 = load ptr, ptr %r1
  %r119 = getelementptr inbounds i8, ptr %r118, i64 464
  store i64 2227730452, ptr %r119
  %r120 = load ptr, ptr %r1
  %r121 = getelementptr inbounds i8, ptr %r120, i64 472
  store i64 2361852424, ptr %r121
  %r122 = load ptr, ptr %r1
  %r123 = getelementptr inbounds i8, ptr %r122, i64 480
  store i64 2428436474, ptr %r123
  %r124 = load ptr, ptr %r1
  %r125 = getelementptr inbounds i8, ptr %r124, i64 488
  store i64 2756734187, ptr %r125
  %r126 = load ptr, ptr %r1
  %r127 = getelementptr inbounds i8, ptr %r126, i64 496
  store i64 3204031479, ptr %r127
  %r128 = load ptr, ptr %r1
  %r129 = getelementptr inbounds i8, ptr %r128, i64 504
  store i64 3329325298, ptr %r129
  ret i64 0
}

define internal i64 @bs_fn_runtime_bs_crypto_bs_sha_init_h0(ptr %arg_h) {
entry:
  %r1 = alloca ptr
  store ptr %arg_h, ptr %r1
  %r2 = load ptr, ptr %r1
  %r3 = getelementptr inbounds i8, ptr %r2, i64 0
  store i64 1779033703, ptr %r3
  %r4 = load ptr, ptr %r1
  %r5 = getelementptr inbounds i8, ptr %r4, i64 8
  store i64 3144134277, ptr %r5
  %r6 = load ptr, ptr %r1
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  store i64 1013904242, ptr %r7
  %r8 = load ptr, ptr %r1
  %r9 = getelementptr inbounds i8, ptr %r8, i64 24
  store i64 2773480762, ptr %r9
  %r10 = load ptr, ptr %r1
  %r11 = getelementptr inbounds i8, ptr %r10, i64 32
  store i64 1359893119, ptr %r11
  %r12 = load ptr, ptr %r1
  %r13 = getelementptr inbounds i8, ptr %r12, i64 40
  store i64 2600822924, ptr %r13
  %r14 = load ptr, ptr %r1
  %r15 = getelementptr inbounds i8, ptr %r14, i64 48
  store i64 528734635, ptr %r15
  %r16 = load ptr, ptr %r1
  %r17 = getelementptr inbounds i8, ptr %r16, i64 56
  store i64 1541459225, ptr %r17
  ret i64 0
}

define internal i64 @bs_fn_runtime_bs_crypto_bs_sha256_compress(ptr %arg_hptr, ptr %arg_blk, ptr %arg_w, ptr %arg_k) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca ptr
  %r4 = alloca ptr
  %r5 = alloca i64
  %r14 = alloca i64
  %r22 = alloca i64
  %r30 = alloca i64
  %r38 = alloca i64
  %r63 = alloca i64
  %r70 = alloca i64
  %r79 = alloca i64
  %r88 = alloca i64
  %r107 = alloca i64
  %r118 = alloca i64
  %r122 = alloca i64
  %r126 = alloca i64
  %r130 = alloca i64
  %r134 = alloca i64
  %r138 = alloca i64
  %r142 = alloca i64
  %r146 = alloca i64
  %r157 = alloca i64
  %r166 = alloca i64
  %r185 = alloca i64
  %r194 = alloca i64
  %r206 = alloca i64
  %r211 = alloca i64
  store ptr %arg_hptr, ptr %r1
  store ptr %arg_blk, ptr %r2
  store ptr %arg_w, ptr %r3
  store ptr %arg_k, ptr %r4
  store i64 0, ptr %r5
  br label %w_c_1
w_c_1:
  %r6 = load i64, ptr %r5
  %r7 = icmp slt i64 %r6, 16
  br i1 %r7, label %w_b_2, label %w_e_3
w_b_2:
  %r8 = load ptr, ptr %r2
  %r9 = load i64, ptr %r5
  %r10 = mul i64 %r9, 4
  %r11 = getelementptr inbounds i8, ptr %r8, i64 %r10
  %r12 = load i8, ptr %r11
  %r13 = zext i8 %r12 to i64
  store i64 %r13, ptr %r14
  %r15 = load ptr, ptr %r2
  %r16 = load i64, ptr %r5
  %r17 = mul i64 %r16, 4
  %r18 = add i64 %r17, 1
  %r19 = getelementptr inbounds i8, ptr %r15, i64 %r18
  %r20 = load i8, ptr %r19
  %r21 = zext i8 %r20 to i64
  store i64 %r21, ptr %r22
  %r23 = load ptr, ptr %r2
  %r24 = load i64, ptr %r5
  %r25 = mul i64 %r24, 4
  %r26 = add i64 %r25, 2
  %r27 = getelementptr inbounds i8, ptr %r23, i64 %r26
  %r28 = load i8, ptr %r27
  %r29 = zext i8 %r28 to i64
  store i64 %r29, ptr %r30
  %r31 = load ptr, ptr %r2
  %r32 = load i64, ptr %r5
  %r33 = mul i64 %r32, 4
  %r34 = add i64 %r33, 3
  %r35 = getelementptr inbounds i8, ptr %r31, i64 %r34
  %r36 = load i8, ptr %r35
  %r37 = zext i8 %r36 to i64
  store i64 %r37, ptr %r38
  %r39 = load ptr, ptr %r3
  %r40 = load i64, ptr %r5
  %r41 = mul i64 %r40, 8
  %r42 = getelementptr inbounds i8, ptr %r39, i64 %r41
  %r43 = load i64, ptr %r14
  %r44 = shl i64 %r43, 24
  %r45 = load i64, ptr %r22
  %r46 = shl i64 %r45, 16
  %r47 = or i64 %r44, %r46
  %r48 = load i64, ptr %r30
  %r49 = shl i64 %r48, 8
  %r50 = or i64 %r47, %r49
  %r51 = load i64, ptr %r38
  %r52 = or i64 %r50, %r51
  store i64 %r52, ptr %r42
  %r53 = load i64, ptr %r5
  %r54 = add i64 %r53, 1
  store i64 %r54, ptr %r5
  br label %w_c_1
w_e_3:
  br label %w_c_4
w_c_4:
  %r55 = load i64, ptr %r5
  %r56 = icmp slt i64 %r55, 64
  br i1 %r56, label %w_b_5, label %w_e_6
w_b_5:
  %r57 = load ptr, ptr %r3
  %r58 = load i64, ptr %r5
  %r59 = sub i64 %r58, 15
  %r60 = mul i64 %r59, 8
  %r61 = getelementptr inbounds i8, ptr %r57, i64 %r60
  %r62 = load i64, ptr %r61
  store i64 %r62, ptr %r63
  %r64 = load ptr, ptr %r3
  %r65 = load i64, ptr %r5
  %r66 = sub i64 %r65, 2
  %r67 = mul i64 %r66, 8
  %r68 = getelementptr inbounds i8, ptr %r64, i64 %r67
  %r69 = load i64, ptr %r68
  store i64 %r69, ptr %r70
  %r71 = load i64, ptr %r63
  %r72 = call i64 @bs_fn_runtime_bs_crypto_bs_rotr32(i64 %r71, i64 7)
  %r73 = load i64, ptr %r63
  %r74 = call i64 @bs_fn_runtime_bs_crypto_bs_rotr32(i64 %r73, i64 18)
  %r75 = xor i64 %r72, %r74
  %r76 = load i64, ptr %r63
  %r77 = ashr i64 %r76, 3
  %r78 = xor i64 %r75, %r77
  store i64 %r78, ptr %r79
  %r80 = load i64, ptr %r70
  %r81 = call i64 @bs_fn_runtime_bs_crypto_bs_rotr32(i64 %r80, i64 17)
  %r82 = load i64, ptr %r70
  %r83 = call i64 @bs_fn_runtime_bs_crypto_bs_rotr32(i64 %r82, i64 19)
  %r84 = xor i64 %r81, %r83
  %r85 = load i64, ptr %r70
  %r86 = ashr i64 %r85, 10
  %r87 = xor i64 %r84, %r86
  store i64 %r87, ptr %r88
  %r89 = load ptr, ptr %r3
  %r90 = load i64, ptr %r5
  %r91 = sub i64 %r90, 16
  %r92 = mul i64 %r91, 8
  %r93 = getelementptr inbounds i8, ptr %r89, i64 %r92
  %r94 = load i64, ptr %r93
  %r95 = load i64, ptr %r79
  %r96 = add i64 %r94, %r95
  %r97 = load ptr, ptr %r3
  %r98 = load i64, ptr %r5
  %r99 = sub i64 %r98, 7
  %r100 = mul i64 %r99, 8
  %r101 = getelementptr inbounds i8, ptr %r97, i64 %r100
  %r102 = load i64, ptr %r101
  %r103 = add i64 %r96, %r102
  %r104 = load i64, ptr %r88
  %r105 = add i64 %r103, %r104
  %r106 = and i64 %r105, 4294967295
  store i64 %r106, ptr %r107
  %r108 = load ptr, ptr %r3
  %r109 = load i64, ptr %r5
  %r110 = mul i64 %r109, 8
  %r111 = getelementptr inbounds i8, ptr %r108, i64 %r110
  %r112 = load i64, ptr %r107
  store i64 %r112, ptr %r111
  %r113 = load i64, ptr %r5
  %r114 = add i64 %r113, 1
  store i64 %r114, ptr %r5
  br label %w_c_4
w_e_6:
  %r115 = load ptr, ptr %r1
  %r116 = getelementptr inbounds i8, ptr %r115, i64 0
  %r117 = load i64, ptr %r116
  store i64 %r117, ptr %r118
  %r119 = load ptr, ptr %r1
  %r120 = getelementptr inbounds i8, ptr %r119, i64 8
  %r121 = load i64, ptr %r120
  store i64 %r121, ptr %r122
  %r123 = load ptr, ptr %r1
  %r124 = getelementptr inbounds i8, ptr %r123, i64 16
  %r125 = load i64, ptr %r124
  store i64 %r125, ptr %r126
  %r127 = load ptr, ptr %r1
  %r128 = getelementptr inbounds i8, ptr %r127, i64 24
  %r129 = load i64, ptr %r128
  store i64 %r129, ptr %r130
  %r131 = load ptr, ptr %r1
  %r132 = getelementptr inbounds i8, ptr %r131, i64 32
  %r133 = load i64, ptr %r132
  store i64 %r133, ptr %r134
  %r135 = load ptr, ptr %r1
  %r136 = getelementptr inbounds i8, ptr %r135, i64 40
  %r137 = load i64, ptr %r136
  store i64 %r137, ptr %r138
  %r139 = load ptr, ptr %r1
  %r140 = getelementptr inbounds i8, ptr %r139, i64 48
  %r141 = load i64, ptr %r140
  store i64 %r141, ptr %r142
  %r143 = load ptr, ptr %r1
  %r144 = getelementptr inbounds i8, ptr %r143, i64 56
  %r145 = load i64, ptr %r144
  store i64 %r145, ptr %r146
  store i64 0, ptr %r5
  br label %w_c_7
w_c_7:
  %r147 = load i64, ptr %r5
  %r148 = icmp slt i64 %r147, 64
  br i1 %r148, label %w_b_8, label %w_e_9
w_b_8:
  %r149 = load i64, ptr %r134
  %r150 = call i64 @bs_fn_runtime_bs_crypto_bs_rotr32(i64 %r149, i64 6)
  %r151 = load i64, ptr %r134
  %r152 = call i64 @bs_fn_runtime_bs_crypto_bs_rotr32(i64 %r151, i64 11)
  %r153 = xor i64 %r150, %r152
  %r154 = load i64, ptr %r134
  %r155 = call i64 @bs_fn_runtime_bs_crypto_bs_rotr32(i64 %r154, i64 25)
  %r156 = xor i64 %r153, %r155
  store i64 %r156, ptr %r157
  %r158 = load i64, ptr %r134
  %r159 = load i64, ptr %r138
  %r160 = and i64 %r158, %r159
  %r161 = load i64, ptr %r134
  %r162 = xor i64 %r161, 4294967295
  %r163 = load i64, ptr %r142
  %r164 = and i64 %r162, %r163
  %r165 = xor i64 %r160, %r164
  store i64 %r165, ptr %r166
  %r167 = load i64, ptr %r146
  %r168 = load i64, ptr %r157
  %r169 = add i64 %r167, %r168
  %r170 = load i64, ptr %r166
  %r171 = add i64 %r169, %r170
  %r172 = load ptr, ptr %r4
  %r173 = load i64, ptr %r5
  %r174 = mul i64 %r173, 8
  %r175 = getelementptr inbounds i8, ptr %r172, i64 %r174
  %r176 = load i64, ptr %r175
  %r177 = add i64 %r171, %r176
  %r178 = load ptr, ptr %r3
  %r179 = load i64, ptr %r5
  %r180 = mul i64 %r179, 8
  %r181 = getelementptr inbounds i8, ptr %r178, i64 %r180
  %r182 = load i64, ptr %r181
  %r183 = add i64 %r177, %r182
  %r184 = and i64 %r183, 4294967295
  store i64 %r184, ptr %r185
  %r186 = load i64, ptr %r118
  %r187 = call i64 @bs_fn_runtime_bs_crypto_bs_rotr32(i64 %r186, i64 2)
  %r188 = load i64, ptr %r118
  %r189 = call i64 @bs_fn_runtime_bs_crypto_bs_rotr32(i64 %r188, i64 13)
  %r190 = xor i64 %r187, %r189
  %r191 = load i64, ptr %r118
  %r192 = call i64 @bs_fn_runtime_bs_crypto_bs_rotr32(i64 %r191, i64 22)
  %r193 = xor i64 %r190, %r192
  store i64 %r193, ptr %r194
  %r195 = load i64, ptr %r118
  %r196 = load i64, ptr %r122
  %r197 = and i64 %r195, %r196
  %r198 = load i64, ptr %r118
  %r199 = load i64, ptr %r126
  %r200 = and i64 %r198, %r199
  %r201 = xor i64 %r197, %r200
  %r202 = load i64, ptr %r122
  %r203 = load i64, ptr %r126
  %r204 = and i64 %r202, %r203
  %r205 = xor i64 %r201, %r204
  store i64 %r205, ptr %r206
  %r207 = load i64, ptr %r194
  %r208 = load i64, ptr %r206
  %r209 = add i64 %r207, %r208
  %r210 = and i64 %r209, 4294967295
  store i64 %r210, ptr %r211
  %r212 = load i64, ptr %r142
  store i64 %r212, ptr %r146
  %r213 = load i64, ptr %r138
  store i64 %r213, ptr %r142
  %r214 = load i64, ptr %r134
  store i64 %r214, ptr %r138
  %r215 = load i64, ptr %r130
  %r216 = load i64, ptr %r185
  %r217 = add i64 %r215, %r216
  %r218 = and i64 %r217, 4294967295
  store i64 %r218, ptr %r134
  %r219 = load i64, ptr %r126
  store i64 %r219, ptr %r130
  %r220 = load i64, ptr %r122
  store i64 %r220, ptr %r126
  %r221 = load i64, ptr %r118
  store i64 %r221, ptr %r122
  %r222 = load i64, ptr %r185
  %r223 = load i64, ptr %r211
  %r224 = add i64 %r222, %r223
  %r225 = and i64 %r224, 4294967295
  store i64 %r225, ptr %r118
  %r226 = load i64, ptr %r5
  %r227 = add i64 %r226, 1
  store i64 %r227, ptr %r5
  br label %w_c_7
w_e_9:
  %r228 = load ptr, ptr %r1
  %r229 = getelementptr inbounds i8, ptr %r228, i64 0
  %r230 = load ptr, ptr %r1
  %r231 = getelementptr inbounds i8, ptr %r230, i64 0
  %r232 = load i64, ptr %r231
  %r233 = load i64, ptr %r118
  %r234 = add i64 %r232, %r233
  %r235 = and i64 %r234, 4294967295
  store i64 %r235, ptr %r229
  %r236 = load ptr, ptr %r1
  %r237 = getelementptr inbounds i8, ptr %r236, i64 8
  %r238 = load ptr, ptr %r1
  %r239 = getelementptr inbounds i8, ptr %r238, i64 8
  %r240 = load i64, ptr %r239
  %r241 = load i64, ptr %r122
  %r242 = add i64 %r240, %r241
  %r243 = and i64 %r242, 4294967295
  store i64 %r243, ptr %r237
  %r244 = load ptr, ptr %r1
  %r245 = getelementptr inbounds i8, ptr %r244, i64 16
  %r246 = load ptr, ptr %r1
  %r247 = getelementptr inbounds i8, ptr %r246, i64 16
  %r248 = load i64, ptr %r247
  %r249 = load i64, ptr %r126
  %r250 = add i64 %r248, %r249
  %r251 = and i64 %r250, 4294967295
  store i64 %r251, ptr %r245
  %r252 = load ptr, ptr %r1
  %r253 = getelementptr inbounds i8, ptr %r252, i64 24
  %r254 = load ptr, ptr %r1
  %r255 = getelementptr inbounds i8, ptr %r254, i64 24
  %r256 = load i64, ptr %r255
  %r257 = load i64, ptr %r130
  %r258 = add i64 %r256, %r257
  %r259 = and i64 %r258, 4294967295
  store i64 %r259, ptr %r253
  %r260 = load ptr, ptr %r1
  %r261 = getelementptr inbounds i8, ptr %r260, i64 32
  %r262 = load ptr, ptr %r1
  %r263 = getelementptr inbounds i8, ptr %r262, i64 32
  %r264 = load i64, ptr %r263
  %r265 = load i64, ptr %r134
  %r266 = add i64 %r264, %r265
  %r267 = and i64 %r266, 4294967295
  store i64 %r267, ptr %r261
  %r268 = load ptr, ptr %r1
  %r269 = getelementptr inbounds i8, ptr %r268, i64 40
  %r270 = load ptr, ptr %r1
  %r271 = getelementptr inbounds i8, ptr %r270, i64 40
  %r272 = load i64, ptr %r271
  %r273 = load i64, ptr %r138
  %r274 = add i64 %r272, %r273
  %r275 = and i64 %r274, 4294967295
  store i64 %r275, ptr %r269
  %r276 = load ptr, ptr %r1
  %r277 = getelementptr inbounds i8, ptr %r276, i64 48
  %r278 = load ptr, ptr %r1
  %r279 = getelementptr inbounds i8, ptr %r278, i64 48
  %r280 = load i64, ptr %r279
  %r281 = load i64, ptr %r142
  %r282 = add i64 %r280, %r281
  %r283 = and i64 %r282, 4294967295
  store i64 %r283, ptr %r277
  %r284 = load ptr, ptr %r1
  %r285 = getelementptr inbounds i8, ptr %r284, i64 56
  %r286 = load ptr, ptr %r1
  %r287 = getelementptr inbounds i8, ptr %r286, i64 56
  %r288 = load i64, ptr %r287
  %r289 = load i64, ptr %r146
  %r290 = add i64 %r288, %r289
  %r291 = and i64 %r290, 4294967295
  store i64 %r291, ptr %r285
  ret i64 0
}

define internal i64 @bs_fn_runtime_bs_crypto_bs_sha256_finish_from(ptr %arg_mid, i64 %arg_prefix_bytes, ptr %arg_tail, i64 %arg_tlen, ptr %arg_out32, ptr %arg_htmp, ptr %arg_w, ptr %arg_k) {
entry:
  %r1 = alloca ptr
  %r2 = alloca i64
  %r3 = alloca ptr
  %r4 = alloca i64
  %r5 = alloca ptr
  %r6 = alloca ptr
  %r7 = alloca ptr
  %r8 = alloca ptr
  %r12 = alloca ptr
  %r17 = alloca i64
  %r23 = alloca i64
  %r26 = alloca ptr
  %r29 = alloca i64
  %r34 = alloca i64
  %r39 = alloca ptr
  %r49 = alloca i64
  %r60 = alloca ptr
  %r62 = alloca i64
  %r79 = alloca i64
  %r100 = alloca i64
  store ptr %arg_mid, ptr %r1
  store i64 %arg_prefix_bytes, ptr %r2
  store ptr %arg_tail, ptr %r3
  store i64 %arg_tlen, ptr %r4
  store ptr %arg_out32, ptr %r5
  store ptr %arg_htmp, ptr %r6
  store ptr %arg_w, ptr %r7
  store ptr %arg_k, ptr %r8
  %r9 = load ptr, ptr %r6
  %r10 = load ptr, ptr %r1
  %r11 = call ptr @memcpy(ptr %r9, ptr %r10, i64 64)
  store ptr %r11, ptr %r12
  %r13 = load i64, ptr %r2
  %r14 = load i64, ptr %r4
  %r15 = add i64 %r13, %r14
  %r16 = mul i64 %r15, 8
  store i64 %r16, ptr %r17
  %r18 = load i64, ptr %r4
  %r19 = add i64 %r18, 9
  %r20 = add i64 %r19, 63
  %r21 = sdiv i64 %r20, 64
  %r22 = mul i64 %r21, 64
  store i64 %r22, ptr %r23
  %r24 = load i64, ptr %r23
  %r25 = call ptr @malloc(i64 %r24)
  store ptr %r25, ptr %r26
  %r27 = load ptr, ptr %r26
  %r28 = icmp eq ptr %r27, null
  store i64 0, ptr %r29
  br i1 %r28, label %if_t_1, label %if_e_2
if_t_1:
  %r30 = trunc i64 1 to i32
  call void @exit(i32 %r30)
  store i64 0, ptr %r29
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r31 = load i64, ptr %r29
  %r32 = load i64, ptr %r4
  %r33 = icmp sgt i64 %r32, 0
  store i64 0, ptr %r34
  br i1 %r33, label %if_t_4, label %if_e_5
if_t_4:
  %r35 = load ptr, ptr %r26
  %r36 = load ptr, ptr %r3
  %r37 = load i64, ptr %r4
  %r38 = call ptr @memcpy(ptr %r35, ptr %r36, i64 %r37)
  store ptr %r38, ptr %r39
  store i64 0, ptr %r34
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r40 = load i64, ptr %r34
  %r41 = load ptr, ptr %r26
  %r42 = load i64, ptr %r4
  %r43 = getelementptr inbounds i8, ptr %r41, i64 %r42
  %r44 = trunc i64 128 to i8
  store i8 %r44, ptr %r43
  %r45 = load i64, ptr %r23
  %r46 = load i64, ptr %r4
  %r47 = add i64 %r46, 1
  %r48 = icmp sgt i64 %r45, %r47
  store i64 0, ptr %r49
  br i1 %r48, label %if_t_7, label %if_e_8
if_t_7:
  %r50 = load ptr, ptr %r26
  %r51 = load i64, ptr %r4
  %r52 = add i64 %r51, 1
  %r53 = getelementptr inbounds i8, ptr %r50, i64 %r52
  %r54 = trunc i64 0 to i32
  %r55 = load i64, ptr %r23
  %r56 = load i64, ptr %r4
  %r57 = sub i64 %r55, %r56
  %r58 = sub i64 %r57, 1
  %r59 = call ptr @memset(ptr %r53, i32 %r54, i64 %r58)
  store ptr %r59, ptr %r60
  store i64 0, ptr %r49
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r61 = load i64, ptr %r49
  store i64 0, ptr %r62
  br label %w_c_10
w_c_10:
  %r63 = load i64, ptr %r62
  %r64 = icmp slt i64 %r63, 8
  br i1 %r64, label %w_b_11, label %w_e_12
w_b_11:
  %r65 = load ptr, ptr %r26
  %r66 = load i64, ptr %r23
  %r67 = sub i64 %r66, 1
  %r68 = load i64, ptr %r62
  %r69 = sub i64 %r67, %r68
  %r70 = getelementptr inbounds i8, ptr %r65, i64 %r69
  %r71 = load i64, ptr %r17
  %r72 = load i64, ptr %r62
  %r73 = mul i64 %r72, 8
  %r74 = ashr i64 %r71, %r73
  %r75 = and i64 %r74, 255
  %r76 = trunc i64 %r75 to i8
  store i8 %r76, ptr %r70
  %r77 = load i64, ptr %r62
  %r78 = add i64 %r77, 1
  store i64 %r78, ptr %r62
  br label %w_c_10
w_e_12:
  store i64 0, ptr %r79
  br label %w_c_13
w_c_13:
  %r80 = load i64, ptr %r79
  %r81 = load i64, ptr %r23
  %r82 = icmp slt i64 %r80, %r81
  br i1 %r82, label %w_b_14, label %w_e_15
w_b_14:
  %r83 = load ptr, ptr %r6
  %r84 = load ptr, ptr %r26
  %r85 = load i64, ptr %r79
  %r86 = getelementptr inbounds i8, ptr %r84, i64 %r85
  %r87 = load ptr, ptr %r7
  %r88 = load ptr, ptr %r8
  %r89 = call i64 @bs_fn_runtime_bs_crypto_bs_sha256_compress(ptr %r83, ptr %r86, ptr %r87, ptr %r88)
  %r90 = load i64, ptr %r79
  %r91 = add i64 %r90, 64
  store i64 %r91, ptr %r79
  br label %w_c_13
w_e_15:
  %r92 = load ptr, ptr %r26
  call void @free(ptr %r92)
  store i64 0, ptr %r62
  br label %w_c_16
w_c_16:
  %r93 = load i64, ptr %r62
  %r94 = icmp slt i64 %r93, 8
  br i1 %r94, label %w_b_17, label %w_e_18
w_b_17:
  %r95 = load ptr, ptr %r6
  %r96 = load i64, ptr %r62
  %r97 = mul i64 %r96, 8
  %r98 = getelementptr inbounds i8, ptr %r95, i64 %r97
  %r99 = load i64, ptr %r98
  store i64 %r99, ptr %r100
  %r101 = load ptr, ptr %r5
  %r102 = load i64, ptr %r62
  %r103 = mul i64 %r102, 4
  %r104 = getelementptr inbounds i8, ptr %r101, i64 %r103
  %r105 = load i64, ptr %r100
  %r106 = ashr i64 %r105, 24
  %r107 = and i64 %r106, 255
  %r108 = trunc i64 %r107 to i8
  store i8 %r108, ptr %r104
  %r109 = load ptr, ptr %r5
  %r110 = load i64, ptr %r62
  %r111 = mul i64 %r110, 4
  %r112 = add i64 %r111, 1
  %r113 = getelementptr inbounds i8, ptr %r109, i64 %r112
  %r114 = load i64, ptr %r100
  %r115 = ashr i64 %r114, 16
  %r116 = and i64 %r115, 255
  %r117 = trunc i64 %r116 to i8
  store i8 %r117, ptr %r113
  %r118 = load ptr, ptr %r5
  %r119 = load i64, ptr %r62
  %r120 = mul i64 %r119, 4
  %r121 = add i64 %r120, 2
  %r122 = getelementptr inbounds i8, ptr %r118, i64 %r121
  %r123 = load i64, ptr %r100
  %r124 = ashr i64 %r123, 8
  %r125 = and i64 %r124, 255
  %r126 = trunc i64 %r125 to i8
  store i8 %r126, ptr %r122
  %r127 = load ptr, ptr %r5
  %r128 = load i64, ptr %r62
  %r129 = mul i64 %r128, 4
  %r130 = add i64 %r129, 3
  %r131 = getelementptr inbounds i8, ptr %r127, i64 %r130
  %r132 = load i64, ptr %r100
  %r133 = and i64 %r132, 255
  %r134 = trunc i64 %r133 to i8
  store i8 %r134, ptr %r131
  %r135 = load i64, ptr %r62
  %r136 = add i64 %r135, 1
  store i64 %r136, ptr %r62
  br label %w_c_16
w_e_18:
  ret i64 0
}

define internal i64 @bs_fn_runtime_bs_crypto_bs_hex_nibble(i64 %arg_n) {
entry:
  %r1 = alloca i64
  %r4 = alloca i64
  store i64 %arg_n, ptr %r1
  %r2 = load i64, ptr %r1
  %r3 = icmp slt i64 %r2, 10
  store i64 0, ptr %r4
  br i1 %r3, label %if_t_1, label %if_e_2
if_t_1:
  %r5 = load i64, ptr %r1
  %r6 = add i64 48, %r5
  store i64 %r6, ptr %r4
  br label %if_x_3
if_e_2:
  %r7 = load i64, ptr %r1
  %r8 = add i64 87, %r7
  store i64 %r8, ptr %r4
  br label %if_x_3
if_x_3:
  %r9 = load i64, ptr %r4
  ret i64 %r9
}

define internal ptr @bs_fn_runtime_bs_crypto_bs_bytes32_to_hex_str(ptr %arg_raw) {
entry:
  %r1 = alloca ptr
  %r5 = alloca ptr
  %r8 = alloca ptr
  %r9 = alloca i64
  %r17 = alloca i64
  store ptr %arg_raw, ptr %r1
  %r2 = trunc i64 1 to i32
  %r3 = trunc i64 64 to i32
  %r4 = call ptr @bs_alloc(i32 %r2, i32 %r3, i64 65)
  store ptr %r4, ptr %r5
  %r6 = load ptr, ptr %r5
  %r7 = getelementptr inbounds i8, ptr %r6, i64 16
  store ptr %r7, ptr %r8
  store i64 0, ptr %r9
  br label %w_c_1
w_c_1:
  %r10 = load i64, ptr %r9
  %r11 = icmp slt i64 %r10, 32
  br i1 %r11, label %w_b_2, label %w_e_3
w_b_2:
  %r12 = load ptr, ptr %r1
  %r13 = load i64, ptr %r9
  %r14 = getelementptr inbounds i8, ptr %r12, i64 %r13
  %r15 = load i8, ptr %r14
  %r16 = zext i8 %r15 to i64
  store i64 %r16, ptr %r17
  %r18 = load ptr, ptr %r8
  %r19 = load i64, ptr %r9
  %r20 = mul i64 %r19, 2
  %r21 = getelementptr inbounds i8, ptr %r18, i64 %r20
  %r22 = load i64, ptr %r17
  %r23 = ashr i64 %r22, 4
  %r24 = call i64 @bs_fn_runtime_bs_crypto_bs_hex_nibble(i64 %r23)
  %r25 = trunc i64 %r24 to i8
  store i8 %r25, ptr %r21
  %r26 = load ptr, ptr %r8
  %r27 = load i64, ptr %r9
  %r28 = mul i64 %r27, 2
  %r29 = add i64 %r28, 1
  %r30 = getelementptr inbounds i8, ptr %r26, i64 %r29
  %r31 = load i64, ptr %r17
  %r32 = and i64 %r31, 15
  %r33 = call i64 @bs_fn_runtime_bs_crypto_bs_hex_nibble(i64 %r32)
  %r34 = trunc i64 %r33 to i8
  store i8 %r34, ptr %r30
  %r35 = load i64, ptr %r9
  %r36 = add i64 %r35, 1
  store i64 %r36, ptr %r9
  br label %w_c_1
w_e_3:
  %r37 = load ptr, ptr %r8
  %r38 = getelementptr inbounds i8, ptr %r37, i64 64
  %r39 = trunc i64 0 to i8
  store i8 %r39, ptr %r38
  %r40 = load ptr, ptr %r5
  ret ptr %r40
}

define ptr @bs_sha256(ptr %arg_s_ptr) {
entry:
  %r1 = alloca ptr
  %r3 = alloca ptr
  %r6 = alloca i64
  %r10 = alloca ptr
  %r13 = alloca ptr
  %r16 = alloca ptr
  %r19 = alloca ptr
  %r22 = alloca ptr
  %r27 = alloca i64
  %r28 = alloca ptr
  %r33 = alloca i64
  %r51 = alloca ptr
  store ptr %arg_s_ptr, ptr %r1
  %r2 = call ptr @malloc(i64 1184)
  store ptr %r2, ptr %r3
  %r4 = load ptr, ptr %r3
  %r5 = icmp eq ptr %r4, null
  store i64 0, ptr %r6
  br i1 %r5, label %if_t_1, label %if_e_2
if_t_1:
  %r7 = trunc i64 1 to i32
  call void @exit(i32 %r7)
  store i64 0, ptr %r6
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r8 = load i64, ptr %r6
  %r9 = load ptr, ptr %r3
  store ptr %r9, ptr %r10
  %r11 = load ptr, ptr %r3
  %r12 = getelementptr inbounds i8, ptr %r11, i64 512
  store ptr %r12, ptr %r13
  %r14 = load ptr, ptr %r3
  %r15 = getelementptr inbounds i8, ptr %r14, i64 1024
  store ptr %r15, ptr %r16
  %r17 = load ptr, ptr %r3
  %r18 = getelementptr inbounds i8, ptr %r17, i64 1088
  store ptr %r18, ptr %r19
  %r20 = load ptr, ptr %r3
  %r21 = getelementptr inbounds i8, ptr %r20, i64 1152
  store ptr %r21, ptr %r22
  %r23 = load ptr, ptr %r10
  %r24 = call i64 @bs_fn_runtime_bs_crypto_bs_sha_fill_k(ptr %r23)
  %r25 = load ptr, ptr %r16
  %r26 = call i64 @bs_fn_runtime_bs_crypto_bs_sha_init_h0(ptr %r25)
  store i64 0, ptr %r27
  store ptr null, ptr %r28
  %r29 = load ptr, ptr %r1
  %r30 = icmp eq ptr %r29, null
  %r32 = xor i1 %r30, true
  store i64 0, ptr %r33
  br i1 %r32, label %if_t_4, label %if_e_5
if_t_4:
  %r34 = load ptr, ptr %r1
  %r35 = getelementptr inbounds i8, ptr %r34, i64 12
  %r36 = load i32, ptr %r35
  %r37 = sext i32 %r36 to i64
  store i64 %r37, ptr %r27
  %r38 = load ptr, ptr %r1
  %r39 = getelementptr inbounds i8, ptr %r38, i64 16
  store ptr %r39, ptr %r28
  store i64 0, ptr %r33
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r40 = load i64, ptr %r33
  %r41 = load ptr, ptr %r16
  %r42 = load ptr, ptr %r28
  %r43 = load i64, ptr %r27
  %r44 = load ptr, ptr %r22
  %r45 = load ptr, ptr %r19
  %r46 = load ptr, ptr %r13
  %r47 = load ptr, ptr %r10
  %r48 = call i64 @bs_fn_runtime_bs_crypto_bs_sha256_finish_from(ptr %r41, i64 0, ptr %r42, i64 %r43, ptr %r44, ptr %r45, ptr %r46, ptr %r47)
  %r49 = load ptr, ptr %r22
  %r50 = call ptr @bs_fn_runtime_bs_crypto_bs_bytes32_to_hex_str(ptr %r49)
  store ptr %r50, ptr %r51
  %r52 = load ptr, ptr %r3
  call void @free(ptr %r52)
  %r53 = load ptr, ptr %r51
  ret ptr %r53
}

define ptr @bs_crypto_hmac_sha256(ptr %arg_key_s, ptr %arg_msg_s) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r4 = alloca ptr
  %r7 = alloca i64
  %r11 = alloca ptr
  %r14 = alloca ptr
  %r17 = alloca ptr
  %r20 = alloca ptr
  %r23 = alloca ptr
  %r26 = alloca ptr
  %r29 = alloca ptr
  %r32 = alloca ptr
  %r40 = alloca ptr
  %r41 = alloca i64
  %r46 = alloca i64
  %r54 = alloca i64
  %r66 = alloca i64
  %r72 = alloca ptr
  %r75 = alloca i64
  %r80 = alloca i64
  %r88 = alloca i64
  %r91 = alloca ptr
  %r94 = alloca i64
  %r97 = alloca i64
  %r114 = alloca i64
  %r121 = alloca ptr
  %r150 = alloca ptr
  %r160 = alloca ptr
  store ptr %arg_key_s, ptr %r1
  store ptr %arg_msg_s, ptr %r2
  %r3 = call ptr @malloc(i64 1408)
  store ptr %r3, ptr %r4
  %r5 = load ptr, ptr %r4
  %r6 = icmp eq ptr %r5, null
  store i64 0, ptr %r7
  br i1 %r6, label %if_t_1, label %if_e_2
if_t_1:
  %r8 = trunc i64 1 to i32
  call void @exit(i32 %r8)
  store i64 0, ptr %r7
  br label %if_x_3
if_e_2:
  br label %if_x_3
if_x_3:
  %r9 = load i64, ptr %r7
  %r10 = load ptr, ptr %r4
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r4
  %r13 = getelementptr inbounds i8, ptr %r12, i64 512
  store ptr %r13, ptr %r14
  %r15 = load ptr, ptr %r4
  %r16 = getelementptr inbounds i8, ptr %r15, i64 1024
  store ptr %r16, ptr %r17
  %r18 = load ptr, ptr %r4
  %r19 = getelementptr inbounds i8, ptr %r18, i64 1088
  store ptr %r19, ptr %r20
  %r21 = load ptr, ptr %r4
  %r22 = getelementptr inbounds i8, ptr %r21, i64 1152
  store ptr %r22, ptr %r23
  %r24 = load ptr, ptr %r4
  %r25 = getelementptr inbounds i8, ptr %r24, i64 1216
  store ptr %r25, ptr %r26
  %r27 = load ptr, ptr %r4
  %r28 = getelementptr inbounds i8, ptr %r27, i64 1248
  store ptr %r28, ptr %r29
  %r30 = load ptr, ptr %r4
  %r31 = getelementptr inbounds i8, ptr %r30, i64 1344
  store ptr %r31, ptr %r32
  %r33 = load ptr, ptr %r11
  %r34 = call i64 @bs_fn_runtime_bs_crypto_bs_sha_fill_k(ptr %r33)
  %r35 = load ptr, ptr %r17
  %r36 = call i64 @bs_fn_runtime_bs_crypto_bs_sha_init_h0(ptr %r35)
  %r37 = load ptr, ptr %r23
  %r38 = trunc i64 0 to i32
  %r39 = call ptr @memset(ptr %r37, i32 %r38, i64 64)
  store ptr %r39, ptr %r40
  store i64 0, ptr %r41
  %r42 = load ptr, ptr %r1
  %r43 = icmp eq ptr %r42, null
  %r45 = xor i1 %r43, true
  store i64 0, ptr %r46
  br i1 %r45, label %if_t_4, label %if_e_5
if_t_4:
  %r47 = load ptr, ptr %r1
  %r48 = getelementptr inbounds i8, ptr %r47, i64 12
  %r49 = load i32, ptr %r48
  %r50 = sext i32 %r49 to i64
  store i64 %r50, ptr %r41
  store i64 0, ptr %r46
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r51 = load i64, ptr %r46
  %r52 = load i64, ptr %r41
  %r53 = icmp sgt i64 %r52, 64
  store i64 0, ptr %r54
  br i1 %r53, label %if_t_7, label %if_e_8
if_t_7:
  %r55 = load ptr, ptr %r17
  %r56 = load ptr, ptr %r1
  %r57 = getelementptr inbounds i8, ptr %r56, i64 16
  %r58 = load i64, ptr %r41
  %r59 = load ptr, ptr %r23
  %r60 = load ptr, ptr %r20
  %r61 = load ptr, ptr %r14
  %r62 = load ptr, ptr %r11
  %r63 = call i64 @bs_fn_runtime_bs_crypto_bs_sha256_finish_from(ptr %r55, i64 0, ptr %r57, i64 %r58, ptr %r59, ptr %r60, ptr %r61, ptr %r62)
  store i64 %r63, ptr %r54
  br label %if_x_9
if_e_8:
  %r64 = load i64, ptr %r41
  %r65 = icmp sgt i64 %r64, 0
  store i64 0, ptr %r66
  br i1 %r65, label %if_t_10, label %if_e_11
if_t_10:
  %r67 = load ptr, ptr %r23
  %r68 = load ptr, ptr %r1
  %r69 = getelementptr inbounds i8, ptr %r68, i64 16
  %r70 = load i64, ptr %r41
  %r71 = call ptr @memcpy(ptr %r67, ptr %r69, i64 %r70)
  store ptr %r71, ptr %r72
  store i64 0, ptr %r66
  br label %if_x_12
if_e_11:
  br label %if_x_12
if_x_12:
  %r73 = load i64, ptr %r66
  store i64 %r73, ptr %r54
  br label %if_x_9
if_x_9:
  %r74 = load i64, ptr %r54
  store i64 0, ptr %r75
  %r76 = load ptr, ptr %r2
  %r77 = icmp eq ptr %r76, null
  %r79 = xor i1 %r77, true
  store i64 0, ptr %r80
  br i1 %r79, label %if_t_13, label %if_e_14
if_t_13:
  %r81 = load ptr, ptr %r2
  %r82 = getelementptr inbounds i8, ptr %r81, i64 12
  %r83 = load i32, ptr %r82
  %r84 = sext i32 %r83 to i64
  store i64 %r84, ptr %r75
  store i64 0, ptr %r80
  br label %if_x_15
if_e_14:
  br label %if_x_15
if_x_15:
  %r85 = load i64, ptr %r80
  %r86 = load i64, ptr %r75
  %r87 = add i64 64, %r86
  store i64 %r87, ptr %r88
  %r89 = load i64, ptr %r88
  %r90 = call ptr @malloc(i64 %r89)
  store ptr %r90, ptr %r91
  %r92 = load ptr, ptr %r91
  %r93 = icmp eq ptr %r92, null
  store i64 0, ptr %r94
  br i1 %r93, label %if_t_16, label %if_e_17
if_t_16:
  %r95 = trunc i64 1 to i32
  call void @exit(i32 %r95)
  store i64 0, ptr %r94
  br label %if_x_18
if_e_17:
  br label %if_x_18
if_x_18:
  %r96 = load i64, ptr %r94
  store i64 0, ptr %r97
  br label %w_c_19
w_c_19:
  %r98 = load i64, ptr %r97
  %r99 = icmp slt i64 %r98, 64
  br i1 %r99, label %w_b_20, label %w_e_21
w_b_20:
  %r100 = load ptr, ptr %r91
  %r101 = load i64, ptr %r97
  %r102 = getelementptr inbounds i8, ptr %r100, i64 %r101
  %r103 = load ptr, ptr %r23
  %r104 = load i64, ptr %r97
  %r105 = getelementptr inbounds i8, ptr %r103, i64 %r104
  %r106 = load i8, ptr %r105
  %r107 = zext i8 %r106 to i64
  %r108 = xor i64 %r107, 54
  %r109 = trunc i64 %r108 to i8
  store i8 %r109, ptr %r102
  %r110 = load i64, ptr %r97
  %r111 = add i64 %r110, 1
  store i64 %r111, ptr %r97
  br label %w_c_19
w_e_21:
  %r112 = load i64, ptr %r75
  %r113 = icmp sgt i64 %r112, 0
  store i64 0, ptr %r114
  br i1 %r113, label %if_t_22, label %if_e_23
if_t_22:
  %r115 = load ptr, ptr %r91
  %r116 = getelementptr inbounds i8, ptr %r115, i64 64
  %r117 = load ptr, ptr %r2
  %r118 = getelementptr inbounds i8, ptr %r117, i64 16
  %r119 = load i64, ptr %r75
  %r120 = call ptr @memcpy(ptr %r116, ptr %r118, i64 %r119)
  store ptr %r120, ptr %r121
  store i64 0, ptr %r114
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r122 = load i64, ptr %r114
  %r123 = load ptr, ptr %r17
  %r124 = load ptr, ptr %r91
  %r125 = load i64, ptr %r88
  %r126 = load ptr, ptr %r26
  %r127 = load ptr, ptr %r20
  %r128 = load ptr, ptr %r14
  %r129 = load ptr, ptr %r11
  %r130 = call i64 @bs_fn_runtime_bs_crypto_bs_sha256_finish_from(ptr %r123, i64 0, ptr %r124, i64 %r125, ptr %r126, ptr %r127, ptr %r128, ptr %r129)
  %r131 = load ptr, ptr %r91
  call void @free(ptr %r131)
  store i64 0, ptr %r97
  br label %w_c_25
w_c_25:
  %r132 = load i64, ptr %r97
  %r133 = icmp slt i64 %r132, 64
  br i1 %r133, label %w_b_26, label %w_e_27
w_b_26:
  %r134 = load ptr, ptr %r29
  %r135 = load i64, ptr %r97
  %r136 = getelementptr inbounds i8, ptr %r134, i64 %r135
  %r137 = load ptr, ptr %r23
  %r138 = load i64, ptr %r97
  %r139 = getelementptr inbounds i8, ptr %r137, i64 %r138
  %r140 = load i8, ptr %r139
  %r141 = zext i8 %r140 to i64
  %r142 = xor i64 %r141, 92
  %r143 = trunc i64 %r142 to i8
  store i8 %r143, ptr %r136
  %r144 = load i64, ptr %r97
  %r145 = add i64 %r144, 1
  store i64 %r145, ptr %r97
  br label %w_c_25
w_e_27:
  %r146 = load ptr, ptr %r29
  %r147 = getelementptr inbounds i8, ptr %r146, i64 64
  %r148 = load ptr, ptr %r26
  %r149 = call ptr @memcpy(ptr %r147, ptr %r148, i64 32)
  store ptr %r149, ptr %r150
  %r151 = load ptr, ptr %r17
  %r152 = load ptr, ptr %r29
  %r153 = load ptr, ptr %r32
  %r154 = load ptr, ptr %r20
  %r155 = load ptr, ptr %r14
  %r156 = load ptr, ptr %r11
  %r157 = call i64 @bs_fn_runtime_bs_crypto_bs_sha256_finish_from(ptr %r151, i64 0, ptr %r152, i64 96, ptr %r153, ptr %r154, ptr %r155, ptr %r156)
  %r158 = load ptr, ptr %r32
  %r159 = call ptr @bs_fn_runtime_bs_crypto_bs_bytes32_to_hex_str(ptr %r158)
  store ptr %r159, ptr %r160
  %r161 = load ptr, ptr %r4
  call void @free(ptr %r161)
  %r162 = load ptr, ptr %r160
  ret ptr %r162
}

define ptr @bs_crypto_kdf_sha256(ptr %arg_pass_s, ptr %arg_salt_s, i64 %arg_rounds_in) {
entry:
  %r1 = alloca ptr
  %r2 = alloca ptr
  %r3 = alloca i64
  %r6 = alloca i64
  %r9 = alloca i64
  %r11 = alloca ptr
  %r14 = alloca i64
  %r18 = alloca ptr
  %r21 = alloca ptr
  %r24 = alloca ptr
  %r27 = alloca ptr
  %r30 = alloca ptr
  %r33 = alloca ptr
  %r36 = alloca ptr
  %r39 = alloca ptr
  %r42 = alloca ptr
  %r45 = alloca ptr
  %r48 = alloca ptr
  %r56 = alloca ptr
  %r57 = alloca i64
  %r62 = alloca i64
  %r70 = alloca i64
  %r82 = alloca i64
  %r88 = alloca ptr
  %r91 = alloca i64
  %r99 = alloca i64
  %r117 = alloca ptr
  %r121 = alloca ptr
  %r132 = alloca i64
  %r137 = alloca i64
  %r149 = alloca ptr
  %r152 = alloca i64
  %r155 = alloca i64
  %r158 = alloca i64
  %r164 = alloca ptr
  %r193 = alloca i64
  %r197 = alloca i64
  %r205 = alloca i64
  %r233 = alloca i64
  %r241 = alloca ptr
  %r253 = alloca i64
  %r255 = alloca i64
  %r270 = alloca i64
  %r273 = alloca i64
  %r282 = alloca i64
  %r288 = alloca i64
  %r324 = alloca ptr
  %r329 = alloca ptr
  store ptr %arg_pass_s, ptr %r1
  store ptr %arg_salt_s, ptr %r2
  store i64 %arg_rounds_in, ptr %r3
  %r4 = load i64, ptr %r3
  %r5 = icmp slt i64 %r4, 1
  store i64 0, ptr %r6
  br i1 %r5, label %if_t_1, label %if_e_2
if_t_1:
  store i64 1, ptr %r6
  br label %if_x_3
if_e_2:
  %r7 = load i64, ptr %r3
  store i64 %r7, ptr %r6
  br label %if_x_3
if_x_3:
  %r8 = load i64, ptr %r6
  store i64 %r8, ptr %r9
  %r10 = call ptr @malloc(i64 1536)
  store ptr %r10, ptr %r11
  %r12 = load ptr, ptr %r11
  %r13 = icmp eq ptr %r12, null
  store i64 0, ptr %r14
  br i1 %r13, label %if_t_4, label %if_e_5
if_t_4:
  %r15 = trunc i64 1 to i32
  call void @exit(i32 %r15)
  store i64 0, ptr %r14
  br label %if_x_6
if_e_5:
  br label %if_x_6
if_x_6:
  %r16 = load i64, ptr %r14
  %r17 = load ptr, ptr %r11
  store ptr %r17, ptr %r18
  %r19 = load ptr, ptr %r11
  %r20 = getelementptr inbounds i8, ptr %r19, i64 512
  store ptr %r20, ptr %r21
  %r22 = load ptr, ptr %r11
  %r23 = getelementptr inbounds i8, ptr %r22, i64 1024
  store ptr %r23, ptr %r24
  %r25 = load ptr, ptr %r11
  %r26 = getelementptr inbounds i8, ptr %r25, i64 1088
  store ptr %r26, ptr %r27
  %r28 = load ptr, ptr %r11
  %r29 = getelementptr inbounds i8, ptr %r28, i64 1152
  store ptr %r29, ptr %r30
  %r31 = load ptr, ptr %r11
  %r32 = getelementptr inbounds i8, ptr %r31, i64 1216
  store ptr %r32, ptr %r33
  %r34 = load ptr, ptr %r11
  %r35 = getelementptr inbounds i8, ptr %r34, i64 1280
  store ptr %r35, ptr %r36
  %r37 = load ptr, ptr %r11
  %r38 = getelementptr inbounds i8, ptr %r37, i64 1344
  store ptr %r38, ptr %r39
  %r40 = load ptr, ptr %r11
  %r41 = getelementptr inbounds i8, ptr %r40, i64 1408
  store ptr %r41, ptr %r42
  %r43 = load ptr, ptr %r11
  %r44 = getelementptr inbounds i8, ptr %r43, i64 1472
  store ptr %r44, ptr %r45
  %r46 = load ptr, ptr %r11
  %r47 = getelementptr inbounds i8, ptr %r46, i64 1504
  store ptr %r47, ptr %r48
  %r49 = load ptr, ptr %r18
  %r50 = call i64 @bs_fn_runtime_bs_crypto_bs_sha_fill_k(ptr %r49)
  %r51 = load ptr, ptr %r24
  %r52 = call i64 @bs_fn_runtime_bs_crypto_bs_sha_init_h0(ptr %r51)
  %r53 = load ptr, ptr %r36
  %r54 = trunc i64 0 to i32
  %r55 = call ptr @memset(ptr %r53, i32 %r54, i64 64)
  store ptr %r55, ptr %r56
  store i64 0, ptr %r57
  %r58 = load ptr, ptr %r1
  %r59 = icmp eq ptr %r58, null
  %r61 = xor i1 %r59, true
  store i64 0, ptr %r62
  br i1 %r61, label %if_t_7, label %if_e_8
if_t_7:
  %r63 = load ptr, ptr %r1
  %r64 = getelementptr inbounds i8, ptr %r63, i64 12
  %r65 = load i32, ptr %r64
  %r66 = sext i32 %r65 to i64
  store i64 %r66, ptr %r57
  store i64 0, ptr %r62
  br label %if_x_9
if_e_8:
  br label %if_x_9
if_x_9:
  %r67 = load i64, ptr %r62
  %r68 = load i64, ptr %r57
  %r69 = icmp sgt i64 %r68, 64
  store i64 0, ptr %r70
  br i1 %r69, label %if_t_10, label %if_e_11
if_t_10:
  %r71 = load ptr, ptr %r24
  %r72 = load ptr, ptr %r1
  %r73 = getelementptr inbounds i8, ptr %r72, i64 16
  %r74 = load i64, ptr %r57
  %r75 = load ptr, ptr %r36
  %r76 = load ptr, ptr %r27
  %r77 = load ptr, ptr %r21
  %r78 = load ptr, ptr %r18
  %r79 = call i64 @bs_fn_runtime_bs_crypto_bs_sha256_finish_from(ptr %r71, i64 0, ptr %r73, i64 %r74, ptr %r75, ptr %r76, ptr %r77, ptr %r78)
  store i64 %r79, ptr %r70
  br label %if_x_12
if_e_11:
  %r80 = load i64, ptr %r57
  %r81 = icmp sgt i64 %r80, 0
  store i64 0, ptr %r82
  br i1 %r81, label %if_t_13, label %if_e_14
if_t_13:
  %r83 = load ptr, ptr %r36
  %r84 = load ptr, ptr %r1
  %r85 = getelementptr inbounds i8, ptr %r84, i64 16
  %r86 = load i64, ptr %r57
  %r87 = call ptr @memcpy(ptr %r83, ptr %r85, i64 %r86)
  store ptr %r87, ptr %r88
  store i64 0, ptr %r82
  br label %if_x_15
if_e_14:
  br label %if_x_15
if_x_15:
  %r89 = load i64, ptr %r82
  store i64 %r89, ptr %r70
  br label %if_x_12
if_x_12:
  %r90 = load i64, ptr %r70
  store i64 0, ptr %r91
  br label %w_c_16
w_c_16:
  %r92 = load i64, ptr %r91
  %r93 = icmp slt i64 %r92, 64
  br i1 %r93, label %w_b_17, label %w_e_18
w_b_17:
  %r94 = load ptr, ptr %r36
  %r95 = load i64, ptr %r91
  %r96 = getelementptr inbounds i8, ptr %r94, i64 %r95
  %r97 = load i8, ptr %r96
  %r98 = zext i8 %r97 to i64
  store i64 %r98, ptr %r99
  %r100 = load ptr, ptr %r39
  %r101 = load i64, ptr %r91
  %r102 = getelementptr inbounds i8, ptr %r100, i64 %r101
  %r103 = load i64, ptr %r99
  %r104 = xor i64 %r103, 54
  %r105 = trunc i64 %r104 to i8
  store i8 %r105, ptr %r102
  %r106 = load ptr, ptr %r42
  %r107 = load i64, ptr %r91
  %r108 = getelementptr inbounds i8, ptr %r106, i64 %r107
  %r109 = load i64, ptr %r99
  %r110 = xor i64 %r109, 92
  %r111 = trunc i64 %r110 to i8
  store i8 %r111, ptr %r108
  %r112 = load i64, ptr %r91
  %r113 = add i64 %r112, 1
  store i64 %r113, ptr %r91
  br label %w_c_16
w_e_18:
  %r114 = load ptr, ptr %r30
  %r115 = load ptr, ptr %r24
  %r116 = call ptr @memcpy(ptr %r114, ptr %r115, i64 64)
  store ptr %r116, ptr %r117
  %r118 = load ptr, ptr %r33
  %r119 = load ptr, ptr %r24
  %r120 = call ptr @memcpy(ptr %r118, ptr %r119, i64 64)
  store ptr %r120, ptr %r121
  %r122 = load ptr, ptr %r30
  %r123 = load ptr, ptr %r39
  %r124 = load ptr, ptr %r21
  %r125 = load ptr, ptr %r18
  %r126 = call i64 @bs_fn_runtime_bs_crypto_bs_sha256_compress(ptr %r122, ptr %r123, ptr %r124, ptr %r125)
  %r127 = load ptr, ptr %r33
  %r128 = load ptr, ptr %r42
  %r129 = load ptr, ptr %r21
  %r130 = load ptr, ptr %r18
  %r131 = call i64 @bs_fn_runtime_bs_crypto_bs_sha256_compress(ptr %r127, ptr %r128, ptr %r129, ptr %r130)
  store i64 0, ptr %r132
  %r133 = load ptr, ptr %r2
  %r134 = icmp eq ptr %r133, null
  %r136 = xor i1 %r134, true
  store i64 0, ptr %r137
  br i1 %r136, label %if_t_19, label %if_e_20
if_t_19:
  %r138 = load ptr, ptr %r2
  %r139 = getelementptr inbounds i8, ptr %r138, i64 12
  %r140 = load i32, ptr %r139
  %r141 = sext i32 %r140 to i64
  store i64 %r141, ptr %r132
  store i64 0, ptr %r137
  br label %if_x_21
if_e_20:
  br label %if_x_21
if_x_21:
  %r142 = load i64, ptr %r137
  %r143 = add i64 64, 1
  %r144 = load i64, ptr %r132
  %r145 = add i64 %r143, %r144
  %r146 = add i64 %r145, 1
  %r147 = add i64 %r146, 24
  %r148 = call ptr @malloc(i64 %r147)
  store ptr %r148, ptr %r149
  %r150 = load ptr, ptr %r149
  %r151 = icmp eq ptr %r150, null
  store i64 0, ptr %r152
  br i1 %r151, label %if_t_22, label %if_e_23
if_t_22:
  %r153 = trunc i64 1 to i32
  call void @exit(i32 %r153)
  store i64 0, ptr %r152
  br label %if_x_24
if_e_23:
  br label %if_x_24
if_x_24:
  %r154 = load i64, ptr %r152
  store i64 0, ptr %r155
  %r156 = load i64, ptr %r132
  %r157 = icmp sgt i64 %r156, 0
  store i64 0, ptr %r158
  br i1 %r157, label %if_t_25, label %if_e_26
if_t_25:
  %r159 = load ptr, ptr %r149
  %r160 = load ptr, ptr %r2
  %r161 = getelementptr inbounds i8, ptr %r160, i64 16
  %r162 = load i64, ptr %r132
  %r163 = call ptr @memcpy(ptr %r159, ptr %r161, i64 %r162)
  store ptr %r163, ptr %r164
  %r165 = load i64, ptr %r132
  store i64 %r165, ptr %r155
  store i64 0, ptr %r158
  br label %if_x_27
if_e_26:
  br label %if_x_27
if_x_27:
  %r166 = load i64, ptr %r158
  %r167 = load ptr, ptr %r149
  %r168 = load i64, ptr %r155
  %r169 = getelementptr inbounds i8, ptr %r167, i64 %r168
  %r170 = trunc i64 58 to i8
  store i8 %r170, ptr %r169
  %r171 = load ptr, ptr %r149
  %r172 = load i64, ptr %r155
  %r173 = add i64 %r172, 1
  %r174 = getelementptr inbounds i8, ptr %r171, i64 %r173
  %r175 = trunc i64 48 to i8
  store i8 %r175, ptr %r174
  %r176 = load i64, ptr %r155
  %r177 = add i64 %r176, 2
  store i64 %r177, ptr %r155
  %r178 = load ptr, ptr %r30
  %r179 = load ptr, ptr %r149
  %r180 = load i64, ptr %r155
  %r181 = load ptr, ptr %r45
  %r182 = load ptr, ptr %r27
  %r183 = load ptr, ptr %r21
  %r184 = load ptr, ptr %r18
  %r185 = call i64 @bs_fn_runtime_bs_crypto_bs_sha256_finish_from(ptr %r178, i64 64, ptr %r179, i64 %r180, ptr %r181, ptr %r182, ptr %r183, ptr %r184)
  %r186 = load ptr, ptr %r33
  %r187 = load ptr, ptr %r45
  %r188 = load ptr, ptr %r48
  %r189 = load ptr, ptr %r27
  %r190 = load ptr, ptr %r21
  %r191 = load ptr, ptr %r18
  %r192 = call i64 @bs_fn_runtime_bs_crypto_bs_sha256_finish_from(ptr %r186, i64 64, ptr %r187, i64 32, ptr %r188, ptr %r189, ptr %r190, ptr %r191)
  store i64 1, ptr %r193
  br label %w_c_28
w_c_28:
  %r194 = load i64, ptr %r193
  %r195 = load i64, ptr %r9
  %r196 = icmp slt i64 %r194, %r195
  br i1 %r196, label %w_b_29, label %w_e_30
w_b_29:
  store i64 0, ptr %r155
  store i64 0, ptr %r197
  br label %w_c_31
w_c_31:
  %r198 = load i64, ptr %r197
  %r199 = icmp slt i64 %r198, 32
  br i1 %r199, label %w_b_32, label %w_e_33
w_b_32:
  %r200 = load ptr, ptr %r48
  %r201 = load i64, ptr %r197
  %r202 = getelementptr inbounds i8, ptr %r200, i64 %r201
  %r203 = load i8, ptr %r202
  %r204 = zext i8 %r203 to i64
  store i64 %r204, ptr %r205
  %r206 = load ptr, ptr %r149
  %r207 = load i64, ptr %r155
  %r208 = getelementptr inbounds i8, ptr %r206, i64 %r207
  %r209 = load i64, ptr %r205
  %r210 = ashr i64 %r209, 4
  %r211 = call i64 @bs_fn_runtime_bs_crypto_bs_hex_nibble(i64 %r210)
  %r212 = trunc i64 %r211 to i8
  store i8 %r212, ptr %r208
  %r213 = load ptr, ptr %r149
  %r214 = load i64, ptr %r155
  %r215 = add i64 %r214, 1
  %r216 = getelementptr inbounds i8, ptr %r213, i64 %r215
  %r217 = load i64, ptr %r205
  %r218 = and i64 %r217, 15
  %r219 = call i64 @bs_fn_runtime_bs_crypto_bs_hex_nibble(i64 %r218)
  %r220 = trunc i64 %r219 to i8
  store i8 %r220, ptr %r216
  %r221 = load i64, ptr %r155
  %r222 = add i64 %r221, 2
  store i64 %r222, ptr %r155
  %r223 = load i64, ptr %r197
  %r224 = add i64 %r223, 1
  store i64 %r224, ptr %r197
  br label %w_c_31
w_e_33:
  %r225 = load ptr, ptr %r149
  %r226 = load i64, ptr %r155
  %r227 = getelementptr inbounds i8, ptr %r225, i64 %r226
  %r228 = trunc i64 58 to i8
  store i8 %r228, ptr %r227
  %r229 = load i64, ptr %r155
  %r230 = add i64 %r229, 1
  store i64 %r230, ptr %r155
  %r231 = load i64, ptr %r132
  %r232 = icmp sgt i64 %r231, 0
  store i64 0, ptr %r233
  br i1 %r232, label %if_t_34, label %if_e_35
if_t_34:
  %r234 = load ptr, ptr %r149
  %r235 = load i64, ptr %r155
  %r236 = getelementptr inbounds i8, ptr %r234, i64 %r235
  %r237 = load ptr, ptr %r2
  %r238 = getelementptr inbounds i8, ptr %r237, i64 16
  %r239 = load i64, ptr %r132
  %r240 = call ptr @memcpy(ptr %r236, ptr %r238, i64 %r239)
  store ptr %r240, ptr %r241
  %r242 = load i64, ptr %r155
  %r243 = load i64, ptr %r132
  %r244 = add i64 %r242, %r243
  store i64 %r244, ptr %r155
  store i64 0, ptr %r233
  br label %if_x_36
if_e_35:
  br label %if_x_36
if_x_36:
  %r245 = load i64, ptr %r233
  %r246 = load ptr, ptr %r149
  %r247 = load i64, ptr %r155
  %r248 = getelementptr inbounds i8, ptr %r246, i64 %r247
  %r249 = trunc i64 58 to i8
  store i8 %r249, ptr %r248
  %r250 = load i64, ptr %r155
  %r251 = add i64 %r250, 1
  store i64 %r251, ptr %r155
  %r252 = load i64, ptr %r155
  store i64 %r252, ptr %r253
  %r254 = load i64, ptr %r193
  store i64 %r254, ptr %r255
  br label %w_c_37
w_c_37:
  %r256 = load i64, ptr %r255
  %r257 = icmp sgt i64 %r256, 0
  br i1 %r257, label %w_b_38, label %w_e_39
w_b_38:
  %r258 = load ptr, ptr %r149
  %r259 = load i64, ptr %r155
  %r260 = getelementptr inbounds i8, ptr %r258, i64 %r259
  %r261 = load i64, ptr %r255
  %r262 = srem i64 %r261, 10
  %r263 = add i64 48, %r262
  %r264 = trunc i64 %r263 to i8
  store i8 %r264, ptr %r260
  %r265 = load i64, ptr %r155
  %r266 = add i64 %r265, 1
  store i64 %r266, ptr %r155
  %r267 = load i64, ptr %r255
  %r268 = sdiv i64 %r267, 10
  store i64 %r268, ptr %r255
  br label %w_c_37
w_e_39:
  %r269 = load i64, ptr %r253
  store i64 %r269, ptr %r270
  %r271 = load i64, ptr %r155
  %r272 = sub i64 %r271, 1
  store i64 %r272, ptr %r273
  br label %w_c_40
w_c_40:
  %r274 = load i64, ptr %r270
  %r275 = load i64, ptr %r273
  %r276 = icmp slt i64 %r274, %r275
  br i1 %r276, label %w_b_41, label %w_e_42
w_b_41:
  %r277 = load ptr, ptr %r149
  %r278 = load i64, ptr %r270
  %r279 = getelementptr inbounds i8, ptr %r277, i64 %r278
  %r280 = load i8, ptr %r279
  %r281 = zext i8 %r280 to i64
  store i64 %r281, ptr %r282
  %r283 = load ptr, ptr %r149
  %r284 = load i64, ptr %r273
  %r285 = getelementptr inbounds i8, ptr %r283, i64 %r284
  %r286 = load i8, ptr %r285
  %r287 = zext i8 %r286 to i64
  store i64 %r287, ptr %r288
  %r289 = load ptr, ptr %r149
  %r290 = load i64, ptr %r270
  %r291 = getelementptr inbounds i8, ptr %r289, i64 %r290
  %r292 = load i64, ptr %r288
  %r293 = trunc i64 %r292 to i8
  store i8 %r293, ptr %r291
  %r294 = load ptr, ptr %r149
  %r295 = load i64, ptr %r273
  %r296 = getelementptr inbounds i8, ptr %r294, i64 %r295
  %r297 = load i64, ptr %r282
  %r298 = trunc i64 %r297 to i8
  store i8 %r298, ptr %r296
  %r299 = load i64, ptr %r270
  %r300 = add i64 %r299, 1
  store i64 %r300, ptr %r270
  %r301 = load i64, ptr %r273
  %r302 = sub i64 %r301, 1
  store i64 %r302, ptr %r273
  br label %w_c_40
w_e_42:
  %r303 = load ptr, ptr %r30
  %r304 = load ptr, ptr %r149
  %r305 = load i64, ptr %r155
  %r306 = load ptr, ptr %r45
  %r307 = load ptr, ptr %r27
  %r308 = load ptr, ptr %r21
  %r309 = load ptr, ptr %r18
  %r310 = call i64 @bs_fn_runtime_bs_crypto_bs_sha256_finish_from(ptr %r303, i64 64, ptr %r304, i64 %r305, ptr %r306, ptr %r307, ptr %r308, ptr %r309)
  %r311 = load ptr, ptr %r33
  %r312 = load ptr, ptr %r45
  %r313 = load ptr, ptr %r48
  %r314 = load ptr, ptr %r27
  %r315 = load ptr, ptr %r21
  %r316 = load ptr, ptr %r18
  %r317 = call i64 @bs_fn_runtime_bs_crypto_bs_sha256_finish_from(ptr %r311, i64 64, ptr %r312, i64 32, ptr %r313, ptr %r314, ptr %r315, ptr %r316)
  %r318 = load i64, ptr %r193
  %r319 = add i64 %r318, 1
  store i64 %r319, ptr %r193
  br label %w_c_28
w_e_30:
  %r320 = load ptr, ptr %r149
  call void @free(ptr %r320)
  %r321 = trunc i64 2 to i32
  %r322 = trunc i64 32 to i32
  %r323 = call ptr @bs_alloc(i32 %r321, i32 %r322, i64 32)
  store ptr %r323, ptr %r324
  %r325 = load ptr, ptr %r324
  %r326 = getelementptr inbounds i8, ptr %r325, i64 16
  %r327 = load ptr, ptr %r48
  %r328 = call ptr @memcpy(ptr %r326, ptr %r327, i64 32)
  store ptr %r328, ptr %r329
  %r330 = load ptr, ptr %r11
  call void @free(ptr %r330)
  %r331 = load ptr, ptr %r324
  ret ptr %r331
}

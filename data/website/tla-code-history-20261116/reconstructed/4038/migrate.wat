  (func (;354;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    block (result i32)  ;; label = @1
      global.get 0
      i32.const 320
      i32.sub
      local.tee 2
      global.set 0
      call 615
      local.get 2
      i32.const 24
      i32.add
      local.get 0
      call 571
      local.get 2
      i32.const 36
      i32.add
      local.get 1
      call 571
      local.get 2
      i32.const 216
      i32.add
      local.tee 0
      local.get 2
      i32.load offset=28
      local.tee 1
      local.get 2
      i32.load offset=32
      call 24
      local.get 0
      i32.const 4
      i32.or
      local.set 0
      block (result i32)  ;; label = @2
        local.get 2
        i32.load offset=216
        local.tee 15
        i32.const 2
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.const 104
          i32.add
          local.get 0
          i32.const 16
          i32.add
          i32.load
          i32.store
          local.get 2
          i32.const 96
          i32.add
          local.get 0
          i32.const 8
          i32.add
          i64.load align=4
          i64.store
          local.get 2
          local.get 0
          i64.load align=4
          i64.store offset=88
          local.get 2
          i64.load offset=264
          local.set 22
          local.get 2
          i32.load offset=260
          local.set 14
          local.get 2
          i32.load offset=256
          local.set 11
          local.get 2
          i64.load offset=248
          local.set 21
          local.get 2
          i32.load offset=244
          local.set 8
          local.get 2
          i32.load offset=240
          br 1 (;@2;)
        end
        local.get 2
        i32.const 128
        i32.add
        local.get 0
        i32.const 8
        i32.add
        i32.load
        i32.store
        local.get 2
        local.get 0
        i64.load align=4
        i64.store offset=120
        local.get 2
        i32.const 168
        i32.add
        i32.const 1058668
        i32.const 24
        local.get 2
        i32.const 120
        i32.add
        call 254
        local.get 2
        i32.const 100
        i32.add
        local.get 2
        i32.const 176
        i32.add
        i64.load
        i64.store align=4
        local.get 2
        local.get 2
        i64.load offset=168
        i64.store offset=92 align=4
        local.get 2
        i32.load offset=188
        local.set 8
        local.get 2
        i64.load offset=192
        local.set 21
        local.get 2
        i32.load offset=184
      end
      local.set 12
      local.get 2
      i32.load offset=24
      local.tee 0
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.const 1
        call 368
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 15
            i32.const 2
            i32.ne
            if  ;; label = @5
              local.get 2
              i32.const -64
              i32.sub
              local.tee 17
              local.get 2
              i32.const 104
              i32.add
              local.tee 18
              i32.load
              i32.store
              local.get 2
              i32.const 56
              i32.add
              local.tee 19
              local.get 2
              i32.const 96
              i32.add
              local.tee 20
              i64.load
              i64.store
              local.get 2
              local.get 2
              i64.load offset=88
              i64.store offset=48
              local.get 2
              i32.const 224
              i32.add
              local.get 2
              i32.const 44
              i32.add
              i32.load
              i32.store
              local.get 2
              local.get 2
              i64.load offset=36 align=4
              i64.store offset=216
              local.get 2
              i32.const 88
              i32.add
              local.set 10
              global.get 0
              i32.const 80
              i32.sub
              local.tee 4
              global.set 0
              local.get 2
              i32.const 216
              i32.add
              local.tee 13
              i32.load offset=4
              local.set 16
              local.get 13
              i32.load offset=8
              local.set 0
              local.get 4
              i32.const 128
              i32.store8 offset=44
              local.get 4
              i32.const 0
              i32.store offset=40
              local.get 4
              local.get 0
              i32.store offset=36
              local.get 4
              local.get 16
              i32.store offset=32
              local.get 4
              i32.const 68
              i32.add
              local.set 7
              global.get 0
              i32.const 80
              i32.sub
              local.tee 3
              global.set 0
              local.get 3
              i32.const 40
              i32.add
              local.get 4
              i32.const 32
              i32.add
              local.tee 5
              call 581
              block  ;; label = @6
                local.get 3
                i32.load8_u offset=40
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  i32.const -2147483644
                  i32.store
                  br 1 (;@6;)
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 3
                                i32.load8_u offset=41
                                i32.const 123
                                i32.eq
                                if  ;; label = @15
                                  local.get 5
                                  i32.load8_u offset=12
                                  local.tee 0
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  local.get 5
                                  local.get 0
                                  i32.const 1
                                  i32.sub
                                  local.tee 0
                                  i32.store8 offset=12
                                  local.get 0
                                  i32.const 255
                                  i32.and
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 7
                                    i32.const -2147483628
                                    i32.store
                                    br 10 (;@6;)
                                  end
                                  local.get 5
                                  call 574
                                  i32.const 1
                                  local.set 0
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=48
                                  local.get 3
                                  local.get 5
                                  i32.store offset=44
                                  local.get 3
                                  i32.const 32
                                  i32.add
                                  local.get 5
                                  call 581
                                  block  ;; label = @16
                                    local.get 3
                                    i32.load8_u offset=32
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    i32.const 3
                                    local.set 1
                                    local.get 3
                                    i32.load8_u offset=33
                                    local.tee 9
                                    i32.const 125
                                    i32.eq
                                    br_if 4 (;@12;)
                                    local.get 3
                                    i32.const 0
                                    i32.store8 offset=48
                                    i32.const -2147483632
                                    local.set 6
                                    local.get 9
                                    i32.const 34
                                    i32.ne
                                    br_if 6 (;@10;)
                                    local.get 3
                                    i32.const -64
                                    i32.sub
                                    local.tee 1
                                    local.get 5
                                    call 68
                                    local.get 3
                                    i32.load offset=64
                                    local.tee 6
                                    i32.const -2147483627
                                    i32.ne
                                    br_if 3 (;@13;)
                                    local.get 1
                                    local.get 3
                                    i32.const 44
                                    i32.add
                                    call 126
                                    local.get 3
                                    i32.load8_u offset=68
                                    local.set 1
                                    local.get 3
                                    i32.load offset=64
                                    local.tee 6
                                    i32.const -2147483627
                                    i32.ne
                                    br_if 5 (;@11;)
                                    local.get 3
                                    i32.const 24
                                    i32.add
                                    local.get 5
                                    call 581
                                    local.get 3
                                    i32.load8_u offset=24
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 3
                                    i32.load8_u offset=25
                                    local.set 6
                                    loop  ;; label = @17
                                      local.get 6
                                      i32.const 255
                                      i32.and
                                      local.tee 9
                                      i32.const 44
                                      i32.ne
                                      if  ;; label = @18
                                        i32.const -2147483639
                                        local.set 6
                                        local.get 9
                                        i32.const 125
                                        i32.ne
                                        br_if 8 (;@10;)
                                        br 6 (;@12;)
                                      end
                                      local.get 5
                                      call 574
                                      local.get 3
                                      i32.const 16
                                      i32.add
                                      local.get 5
                                      call 581
                                      local.get 3
                                      i32.load8_u offset=16
                                      i32.eqz
                                      if  ;; label = @18
                                        i32.const -2147483644
                                        local.set 6
                                        br 8 (;@10;)
                                      end
                                      local.get 3
                                      i32.load8_u offset=17
                                      local.tee 9
                                      i32.const 34
                                      i32.ne
                                      if  ;; label = @18
                                        i32.const -2147483629
                                        local.set 6
                                        local.get 9
                                        i32.const 125
                                        i32.eq
                                        br_if 8 (;@10;)
                                        i32.const -2147483632
                                        local.set 6
                                        br 8 (;@10;)
                                      end
                                      local.get 3
                                      i32.const -64
                                      i32.sub
                                      local.tee 9
                                      local.get 5
                                      call 68
                                      local.get 3
                                      i32.load offset=64
                                      local.tee 6
                                      i32.const -2147483627
                                      i32.ne
                                      br_if 4 (;@13;)
                                      local.get 1
                                      i32.const 3
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 9
                                        i32.const 1048762
                                        i32.const 5
                                        call 279
                                        local.get 3
                                        local.get 3
                                        i32.load offset=69 align=1
                                        i32.store offset=56
                                        local.get 3
                                        local.get 3
                                        i32.const 72
                                        i32.add
                                        i32.load align=1
                                        i32.store offset=59 align=1
                                        local.get 3
                                        i32.load8_u offset=68
                                        local.set 0
                                        local.get 3
                                        i32.load offset=64
                                        local.set 6
                                        br 8 (;@10;)
                                      end
                                      local.get 3
                                      i32.const -64
                                      i32.sub
                                      local.get 3
                                      i32.const 44
                                      i32.add
                                      call 126
                                      local.get 3
                                      i32.load8_u offset=68
                                      local.set 1
                                      local.get 3
                                      i32.load offset=64
                                      local.tee 6
                                      i32.const -2147483627
                                      i32.ne
                                      br_if 6 (;@11;)
                                      local.get 3
                                      i32.const 8
                                      i32.add
                                      local.get 5
                                      call 581
                                      local.get 3
                                      i32.load8_u offset=9
                                      local.set 6
                                      local.get 3
                                      i32.load8_u offset=8
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  i32.const -2147483646
                                  local.set 6
                                  br 5 (;@10;)
                                end
                                local.get 7
                                i32.const -2147483634
                                i32.store
                                br 8 (;@6;)
                              end
                              i32.const 1049072
                              i32.const 33
                              i32.const 1049056
                              call 638
                              unreachable
                            end
                            local.get 3
                            local.get 3
                            i32.load offset=69 align=1
                            i32.store offset=56
                            local.get 3
                            local.get 3
                            i32.const 72
                            i32.add
                            i32.load align=1
                            i32.store offset=59 align=1
                            local.get 3
                            i32.load8_u offset=68
                            local.set 0
                            br 2 (;@10;)
                          end
                          local.get 5
                          i32.load8_u offset=12
                          i32.const 1
                          i32.add
                          local.tee 0
                          i32.const 255
                          i32.and
                          local.get 0
                          i32.ne
                          br_if 3 (;@8;)
                          local.get 5
                          local.get 0
                          i32.store8 offset=12
                          i32.const 2
                          local.get 1
                          local.get 1
                          i32.const 3
                          i32.eq
                          select
                          local.set 0
                          br 2 (;@9;)
                        end
                        local.get 1
                        local.set 0
                        local.get 3
                        local.get 3
                        i32.load offset=69 align=1
                        i32.store offset=56
                        local.get 3
                        local.get 3
                        i32.const 72
                        i32.add
                        i32.load align=1
                        i32.store offset=59 align=1
                      end
                      local.get 5
                      i32.load8_u offset=12
                      i32.const 1
                      i32.add
                      local.tee 1
                      i32.const 255
                      i32.and
                      local.get 1
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 5
                      local.get 1
                      i32.store8 offset=12
                      local.get 6
                      i32.const -2147483627
                      i32.ne
                      br_if 2 (;@7;)
                    end
                    local.get 3
                    i32.const 44
                    i32.add
                    local.get 5
                    call 577
                    local.get 3
                    i32.load offset=44
                    i32.const -2147483627
                    i32.eq
                    if  ;; label = @9
                      local.get 7
                      i32.const -2147483627
                      i32.store
                      local.get 7
                      local.get 0
                      i32.store8 offset=4
                      br 3 (;@6;)
                    end
                    local.get 3
                    i32.const 72
                    i32.add
                    local.get 3
                    i32.const 52
                    i32.add
                    i32.load
                    local.tee 0
                    i32.store
                    local.get 3
                    local.get 3
                    i64.load offset=44 align=4
                    local.tee 23
                    i64.store offset=64
                    local.get 7
                    i32.const 8
                    i32.add
                    local.get 0
                    i32.store
                    local.get 7
                    local.get 23
                    i64.store align=4
                    br 2 (;@6;)
                  end
                  i32.const 1049120
                  i32.const 28
                  i32.const 1049056
                  call 638
                  unreachable
                end
                local.get 7
                local.get 0
                i32.store8 offset=4
                local.get 7
                local.get 6
                i32.store
                local.get 7
                local.get 3
                i32.load offset=56
                i32.store offset=5 align=1
                local.get 7
                i32.const 8
                i32.add
                local.get 3
                i32.load offset=59 align=1
                i32.store align=1
              end
              local.get 3
              i32.const 80
              i32.add
              global.set 0
              local.get 4
              i32.load8_u offset=72
              local.set 0
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.load offset=68
                  local.tee 1
                  i32.const -2147483627
                  i32.eq
                  if  ;; label = @8
                    local.get 7
                    local.get 5
                    call 575
                    local.get 4
                    i32.load offset=68
                    local.tee 1
                    i32.const -2147483627
                    i32.ne
                    if  ;; label = @9
                      local.get 4
                      local.get 4
                      i32.load offset=73 align=1
                      i32.store offset=12
                      local.get 4
                      local.get 4
                      i32.const 76
                      i32.add
                      i32.load align=1
                      i32.store offset=15 align=1
                      local.get 4
                      i32.load8_u offset=72
                      local.set 0
                      br 2 (;@7;)
                    end
                    local.get 10
                    i32.const 13
                    i32.store
                    local.get 10
                    local.get 0
                    i32.store8 offset=4
                    br 2 (;@6;)
                  end
                  local.get 4
                  local.get 4
                  i32.load offset=73 align=1
                  i32.store offset=12
                  local.get 4
                  local.get 4
                  i32.const 76
                  i32.add
                  i32.load align=1
                  i32.store offset=15 align=1
                end
                local.get 4
                i32.const 28
                i32.add
                local.get 4
                i32.load offset=15 align=1
                i32.store align=1
                local.get 4
                local.get 0
                i32.store8 offset=24
                local.get 4
                local.get 1
                i32.store offset=20
                local.get 4
                local.get 4
                i32.load offset=12
                i32.store offset=25 align=1
                local.get 4
                i32.const 32
                i32.add
                i32.const 1058692
                i32.const 42
                local.get 4
                i32.const 20
                i32.add
                call 254
                local.get 10
                i32.const 24
                i32.add
                local.get 4
                i32.const 56
                i32.add
                i64.load
                i64.store
                local.get 10
                i32.const 16
                i32.add
                local.get 4
                i32.const 48
                i32.add
                i64.load
                i64.store
                local.get 10
                i32.const 8
                i32.add
                local.get 4
                i32.const 40
                i32.add
                i64.load
                i64.store
                local.get 10
                local.get 4
                i64.load offset=32
                i64.store
              end
              local.get 13
              i32.load
              local.tee 0
              if  ;; label = @6
                local.get 16
                local.get 0
                i32.const 1
                call 368
              end
              local.get 4
              i32.const 80
              i32.add
              global.set 0
              local.get 2
              i32.load offset=88
              i32.const 13
              i32.ne
              br_if 1 (;@4;)
              local.get 2
              i32.load8_u offset=92
              local.set 0
              local.get 2
              i32.const 228
              i32.add
              local.get 19
              i64.load
              i64.store align=4
              local.get 2
              i32.const 236
              i32.add
              local.get 17
              i32.load
              i32.store
              local.get 2
              local.get 15
              i32.store offset=216
              local.get 2
              local.get 2
              i64.load offset=48
              i64.store offset=220 align=4
              local.get 2
              local.get 0
              i32.store8 offset=296
              local.get 2
              i32.const 1055460
              i32.store offset=292
              local.get 2
              i32.const 1055416
              i32.store offset=284
              local.get 2
              i32.const 1055380
              i32.store offset=276
              local.get 2
              local.get 22
              i64.store offset=264
              local.get 2
              local.get 14
              i32.store offset=260
              local.get 2
              local.get 11
              i32.store offset=256
              local.get 2
              local.get 21
              i64.store offset=248
              local.get 2
              local.get 8
              i32.store offset=244
              local.get 2
              local.get 12
              i32.store offset=240
              local.get 2
              local.get 2
              i32.const 319
              i32.add
              local.tee 1
              i32.store offset=288
              local.get 2
              local.get 1
              i32.store offset=280
              local.get 2
              local.get 1
              i32.store offset=272
              local.get 2
              i32.const 168
              i32.add
              local.tee 1
              i32.const 1059376
              local.get 2
              i32.const 272
              i32.add
              local.get 13
              local.get 0
              i32.const 1059776
              i32.load
              call_indirect (type 5)
              local.get 13
              local.get 1
              call 256
              br 2 (;@3;)
            end
            local.get 2
            i32.const 128
            i32.add
            local.get 2
            i32.const 100
            i32.add
            i64.load align=4
            i64.store
            local.get 2
            local.get 2
            i64.load offset=92 align=4
            i64.store offset=120
            local.get 2
            local.get 21
            i64.store offset=144
            local.get 2
            local.get 8
            i32.store offset=140
            local.get 2
            local.get 12
            i32.store offset=136
            local.get 2
            i32.const 0
            i32.store offset=312
            local.get 2
            i64.const 4294967296
            i64.store offset=304 align=4
            local.get 2
            i32.const 3
            i32.store8 offset=200
            local.get 2
            i32.const 32
            i32.store offset=184
            local.get 2
            i32.const 0
            i32.store offset=196
            local.get 2
            i32.const 1055616
            i32.store offset=192
            local.get 2
            i32.const 0
            i32.store offset=176
            local.get 2
            i32.const 0
            i32.store offset=168
            local.get 2
            local.get 2
            i32.const 304
            i32.add
            i32.store offset=188
            local.get 2
            i32.const 120
            i32.add
            local.get 2
            i32.const 168
            i32.add
            call 504
            br_if 2 (;@2;)
            local.get 2
            i32.const 228
            i32.add
            local.get 2
            i32.const 312
            i32.add
            i32.load
            i32.store
            local.get 2
            local.get 2
            i64.load offset=304 align=4
            i64.store offset=220 align=4
            local.get 2
            i32.const -2147483648
            i32.store offset=216
            i32.const 4
            local.set 8
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load offset=120
                local.tee 0
                i32.const 10
                i32.gt_u
                br_if 0 (;@6;)
                i32.const 1
                local.get 0
                i32.shl
                local.tee 0
                i32.const 19
                i32.and
                br_if 1 (;@5;)
                local.get 0
                i32.const 1792
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                i32.const 16
                local.set 8
                local.get 2
                i32.load offset=124
                local.tee 0
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=128
                local.get 0
                i32.const 1
                call 368
              end
              local.get 2
              i32.const 120
              i32.add
              local.get 8
              i32.add
              local.tee 0
              i32.load
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=4
              local.get 1
              i32.const 1
              call 368
            end
            local.get 2
            i32.load offset=36
            local.tee 0
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=40
            local.get 0
            i32.const 1
            call 368
            br 1 (;@3;)
          end
          local.get 2
          i32.const 144
          i32.add
          local.get 2
          i32.const 112
          i32.add
          i64.load
          i64.store
          local.get 2
          i32.const 136
          i32.add
          local.get 18
          i64.load
          i64.store
          local.get 2
          i32.const 128
          i32.add
          local.get 20
          i64.load
          i64.store
          local.get 2
          local.get 2
          i64.load offset=88
          i64.store offset=120
          local.get 2
          i32.const 0
          i32.store offset=312
          local.get 2
          i64.const 4294967296
          i64.store offset=304 align=4
          local.get 2
          i32.const 3
          i32.store8 offset=200
          local.get 2
          i32.const 32
          i32.store offset=184
          local.get 2
          i32.const 0
          i32.store offset=196
          local.get 2
          i32.const 1055616
          i32.store offset=192
          local.get 2
          i32.const 0
          i32.store offset=176
          local.get 2
          i32.const 0
          i32.store offset=168
          local.get 2
          local.get 2
          i32.const 304
          i32.add
          i32.store offset=188
          local.get 2
          i32.const 120
          i32.add
          local.get 2
          i32.const 168
          i32.add
          call 504
          br_if 1 (;@2;)
          local.get 2
          i32.const 228
          i32.add
          local.get 2
          i32.const 312
          i32.add
          i32.load
          i32.store
          local.get 2
          local.get 2
          i64.load offset=304 align=4
          i64.store offset=220 align=4
          local.get 2
          i32.const -2147483648
          i32.store offset=216
          i32.const 4
          local.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=120
              local.tee 1
              i32.const 10
              i32.gt_u
              br_if 0 (;@5;)
              i32.const 1
              local.get 1
              i32.shl
              local.tee 1
              i32.const 19
              i32.and
              br_if 1 (;@4;)
              local.get 1
              i32.const 1792
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              i32.const 16
              local.set 0
              local.get 2
              i32.load offset=124
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=128
              local.get 1
              i32.const 1
              call 368
            end
            local.get 2
            i32.const 120
            i32.add
            local.get 0
            i32.add
            local.tee 0
            i32.load
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.get 1
            i32.const 1
            call 368
          end
          local.get 12
          if  ;; label = @4
            local.get 8
            local.get 12
            i32.const 1
            call 368
          end
          local.get 11
          i32.eqz
          br_if 0 (;@3;)
          local.get 14
          local.get 11
          i32.const 1
          call 368
        end
        local.get 2
        i32.const 120
        i32.add
        local.get 2
        i32.const 216
        i32.add
        call 228
        local.get 2
        i32.const 124
        i32.add
        local.set 0
        block  ;; label = @3
          local.get 2
          i32.load offset=120
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 312
            i32.add
            local.get 0
            i32.const 8
            i32.add
            i32.load
            i32.store
            local.get 2
            local.get 0
            i64.load align=4
            i64.store offset=304
            br 1 (;@3;)
          end
          local.get 2
          i32.const 56
          i32.add
          local.get 0
          i32.const 8
          i32.add
          i32.load
          i32.store
          local.get 2
          local.get 0
          i64.load align=4
          i64.store offset=48
          local.get 2
          i32.const 168
          i32.add
          local.tee 0
          i32.const 1057917
          i32.const 97
          local.get 2
          i32.const 48
          i32.add
          call 253
          local.get 2
          i32.const 312
          i32.add
          local.tee 1
          local.get 2
          i32.const 180
          i32.add
          local.tee 3
          i32.load
          i32.store
          local.get 2
          i32.const 96
          i32.add
          local.tee 4
          local.get 2
          i32.const 192
          i32.add
          local.tee 5
          i64.load
          i64.store
          local.get 2
          local.get 2
          i64.load offset=172 align=4
          i64.store offset=304
          local.get 2
          local.get 2
          i64.load offset=184
          i64.store offset=88
          local.get 2
          i32.load offset=168
          local.tee 6
          i32.const 13
          i32.eq
          br_if 0 (;@3;)
          local.get 3
          local.get 1
          i32.load
          i32.store
          local.get 5
          local.get 4
          i64.load
          i64.store
          local.get 2
          local.get 6
          i32.store offset=168
          local.get 2
          local.get 2
          i64.load offset=304
          i64.store offset=172 align=4
          local.get 2
          local.get 2
          i64.load offset=88
          i64.store offset=184
          i32.const 1055192
          i32.const 43
          local.get 0
          i32.const 1055236
          i32.const 1055364
          call 649
          unreachable
        end
        local.get 2
        i32.const 16
        i32.add
        local.get 2
        i32.const 312
        i32.add
        i32.load
        i32.store
        local.get 2
        local.get 2
        i64.load offset=304
        i64.store offset=8
        local.get 2
        i32.const 8
        i32.add
        call 570
        local.set 0
        local.get 2
        i32.const 216
        i32.add
        call 257
        local.get 2
        i32.const 320
        i32.add
        global.set 0
        local.get 0
        br 1 (;@1;)
      end
      i32.const 1055640
      i32.const 55
      local.get 2
      i32.const 319
      i32.add
      i32.const 1055696
      i32.const 1055788
      call 649
      unreachable
    end)

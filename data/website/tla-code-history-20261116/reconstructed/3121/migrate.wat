  (func (;113;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    block (result i32)  ;; label = @1
      global.get 0
      i32.const 336
      i32.sub
      local.tee 2
      global.set 0
      call 317
      local.get 2
      i32.const 16
      i32.add
      local.get 0
      call 275
      local.get 2
      i32.const 28
      i32.add
      local.get 1
      call 275
      local.get 2
      i32.const 144
      i32.add
      local.tee 0
      local.get 2
      i32.load offset=20
      local.tee 1
      local.get 2
      i32.load offset=24
      call 17
      local.get 0
      i32.const 4
      i32.or
      local.set 0
      block (result i32)  ;; label = @2
        local.get 2
        i32.load offset=144
        local.tee 11
        i32.const 2
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.const 312
          i32.add
          local.get 0
          i32.const 16
          i32.add
          i32.load
          i32.store
          local.get 2
          i32.const 304
          i32.add
          local.get 0
          i32.const 8
          i32.add
          i64.load align=4
          i64.store
          local.get 2
          local.get 0
          i64.load align=4
          i64.store offset=296
          local.get 2
          i64.load offset=192
          local.set 22
          local.get 2
          i32.load offset=188
          local.set 12
          local.get 2
          i32.load offset=184
          local.set 9
          local.get 2
          i64.load offset=176
          local.set 21
          local.get 2
          i32.load offset=172
          local.set 0
          local.get 2
          i32.load offset=168
          br 1 (;@2;)
        end
        local.get 2
        i32.const 232
        i32.add
        local.get 0
        i32.const 8
        i32.add
        i32.load
        i32.store
        local.get 2
        local.get 0
        i64.load align=4
        i64.store offset=224
        local.get 2
        i32.const 96
        i32.add
        i32.const 1050923
        i32.const 24
        local.get 2
        i32.const 224
        i32.add
        call 154
        local.get 2
        i32.const 308
        i32.add
        local.get 2
        i32.const 104
        i32.add
        i64.load
        i64.store align=4
        local.get 2
        local.get 2
        i64.load offset=96
        i64.store offset=300 align=4
        local.get 2
        i32.load offset=116
        local.set 0
        local.get 2
        i64.load offset=120
        local.set 21
        local.get 2
        i32.load offset=112
      end
      local.set 8
      local.get 2
      i32.load offset=16
      local.tee 3
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 1
        call 169
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 11
                  i32.const 2
                  i32.ne
                  if  ;; label = @8
                    local.get 2
                    i32.const 56
                    i32.add
                    local.tee 15
                    local.get 2
                    i32.const 312
                    i32.add
                    local.tee 16
                    i32.load
                    i32.store
                    local.get 2
                    i32.const 48
                    i32.add
                    local.tee 17
                    local.get 2
                    i32.const 304
                    i32.add
                    local.tee 18
                    i64.load
                    i64.store
                    local.get 2
                    local.get 2
                    i64.load offset=296
                    i64.store offset=40
                    local.get 2
                    i32.const 152
                    i32.add
                    local.tee 19
                    local.get 2
                    i32.const 36
                    i32.add
                    i32.load
                    i32.store
                    local.get 2
                    local.get 2
                    i64.load offset=28 align=4
                    i64.store offset=144
                    local.get 2
                    i32.const 296
                    i32.add
                    local.set 7
                    global.get 0
                    i32.const -64
                    i32.add
                    local.tee 1
                    global.set 0
                    local.get 2
                    i32.const 144
                    i32.add
                    local.tee 10
                    i32.load offset=4
                    local.set 13
                    local.get 10
                    i32.load offset=8
                    local.set 3
                    local.get 1
                    i32.const 128
                    i32.store8 offset=28
                    local.get 1
                    i32.const 0
                    i32.store offset=24
                    local.get 1
                    local.get 3
                    i32.store offset=20
                    local.get 1
                    local.get 13
                    i32.store offset=16
                    local.get 1
                    i32.const 52
                    i32.add
                    local.set 6
                    global.get 0
                    i32.const 48
                    i32.sub
                    local.tee 3
                    global.set 0
                    local.get 3
                    i32.const 16
                    i32.add
                    local.get 1
                    i32.const 16
                    i32.add
                    local.tee 5
                    call 285
                    block  ;; label = @9
                      local.get 3
                      i32.load8_u offset=16
                      i32.eqz
                      if  ;; label = @10
                        local.get 6
                        i32.const -2147483644
                        i32.store
                        br 1 (;@9;)
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 3
                          i32.load8_u offset=17
                          i32.const 123
                          i32.eq
                          if  ;; label = @12
                            local.get 5
                            i32.load8_u offset=12
                            local.tee 4
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 5
                            local.get 4
                            i32.const 1
                            i32.sub
                            local.tee 4
                            i32.store8 offset=12
                            local.get 4
                            i32.const 255
                            i32.and
                            i32.eqz
                            if  ;; label = @13
                              local.get 6
                              i32.const -2147483628
                              i32.store
                              br 4 (;@9;)
                            end
                            local.get 5
                            call 278
                            local.get 3
                            i32.const 8
                            i32.add
                            local.get 5
                            call 285
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 3
                                i32.load8_u offset=8
                                i32.eqz
                                if  ;; label = @15
                                  i32.const -2147483646
                                  local.set 4
                                  br 1 (;@14;)
                                end
                                local.get 3
                                i32.load8_u offset=9
                                local.tee 4
                                i32.const 125
                                i32.eq
                                br_if 1 (;@13;)
                                local.get 4
                                i32.const 34
                                i32.ne
                                if  ;; label = @15
                                  i32.const -2147483632
                                  local.set 4
                                  br 1 (;@14;)
                                end
                                local.get 3
                                i32.const 32
                                i32.add
                                local.get 5
                                call 28
                                local.get 3
                                i32.load offset=32
                                local.tee 4
                                i32.const -2147483627
                                i32.eq
                                br_if 1 (;@13;)
                                local.get 3
                                i64.load offset=36 align=4
                                local.set 20
                              end
                              local.get 5
                              i32.load8_u offset=12
                              i32.const 1
                              i32.add
                              local.tee 14
                              i32.const 255
                              i32.and
                              local.get 14
                              i32.ne
                              br_if 3 (;@10;)
                              local.get 6
                              local.get 20
                              i64.store offset=4 align=4
                              local.get 6
                              local.get 4
                              i32.store
                              local.get 5
                              local.get 14
                              i32.store8 offset=12
                              br 4 (;@9;)
                            end
                            local.get 5
                            i32.load8_u offset=12
                            i32.const 1
                            i32.add
                            local.tee 4
                            i32.const 255
                            i32.and
                            local.get 4
                            i32.ne
                            br_if 2 (;@10;)
                            local.get 5
                            local.get 4
                            i32.store8 offset=12
                            local.get 3
                            i32.const 20
                            i32.add
                            local.get 5
                            call 281
                            local.get 3
                            i32.load offset=20
                            i32.const -2147483627
                            i32.eq
                            if  ;; label = @13
                              local.get 6
                              i32.const -2147483627
                              i32.store
                              br 4 (;@9;)
                            end
                            local.get 3
                            i32.const 40
                            i32.add
                            local.get 3
                            i32.const 28
                            i32.add
                            i32.load
                            local.tee 4
                            i32.store
                            local.get 3
                            local.get 3
                            i64.load offset=20 align=4
                            local.tee 20
                            i64.store offset=32
                            local.get 6
                            i32.const 8
                            i32.add
                            local.get 4
                            i32.store
                            local.get 6
                            local.get 20
                            i64.store align=4
                            br 3 (;@9;)
                          end
                          local.get 6
                          i32.const -2147483634
                          i32.store
                          br 2 (;@9;)
                        end
                        i32.const 1048864
                        i32.const 33
                        i32.const 1048836
                        call 336
                        unreachable
                      end
                      i32.const 1048912
                      i32.const 28
                      i32.const 1048836
                      call 336
                      unreachable
                    end
                    local.get 3
                    i32.const 48
                    i32.add
                    global.set 0
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.load offset=52
                        local.tee 3
                        i32.const -2147483627
                        i32.eq
                        if  ;; label = @11
                          local.get 6
                          local.get 5
                          call 279
                          local.get 1
                          i32.load offset=52
                          local.tee 3
                          i32.const -2147483627
                          i32.eq
                          br_if 1 (;@10;)
                        end
                        local.get 1
                        local.get 1
                        i64.load offset=56 align=4
                        i64.store offset=8 align=4
                        local.get 1
                        local.get 3
                        i32.store offset=4
                        local.get 1
                        i32.const 16
                        i32.add
                        i32.const 1050835
                        i32.const 42
                        local.get 1
                        i32.const 4
                        i32.add
                        call 154
                        local.get 7
                        i32.const 24
                        i32.add
                        local.get 1
                        i32.const 40
                        i32.add
                        i64.load
                        i64.store
                        local.get 7
                        i32.const 16
                        i32.add
                        local.get 1
                        i32.const 32
                        i32.add
                        i64.load
                        i64.store
                        local.get 7
                        i32.const 8
                        i32.add
                        local.get 1
                        i32.const 24
                        i32.add
                        i64.load
                        i64.store
                        local.get 7
                        local.get 1
                        i64.load offset=16
                        i64.store
                        br 1 (;@9;)
                      end
                      local.get 7
                      i32.const 13
                      i32.store
                    end
                    local.get 10
                    i32.load
                    local.tee 3
                    if  ;; label = @9
                      local.get 13
                      local.get 3
                      i32.const 1
                      call 169
                    end
                    local.get 1
                    i32.const -64
                    i32.sub
                    global.set 0
                    local.get 2
                    i32.load offset=296
                    i32.const 13
                    i32.ne
                    br_if 2 (;@6;)
                    local.get 2
                    i32.const 156
                    i32.add
                    local.get 17
                    i64.load
                    i64.store align=4
                    local.get 2
                    i32.const 164
                    i32.add
                    local.get 15
                    i32.load
                    i32.store
                    local.get 2
                    local.get 11
                    i32.store offset=144
                    local.get 2
                    local.get 2
                    i64.load offset=40
                    i64.store offset=148 align=4
                    local.get 2
                    i32.const 1051976
                    i32.store offset=220
                    local.get 2
                    i32.const 1051932
                    i32.store offset=212
                    local.get 2
                    i32.const 1051896
                    i32.store offset=204
                    local.get 2
                    local.get 22
                    i64.store offset=192
                    local.get 2
                    local.get 12
                    i32.store offset=188
                    local.get 2
                    local.get 9
                    i32.store offset=184
                    local.get 2
                    local.get 21
                    i64.store offset=176
                    local.get 2
                    local.get 0
                    i32.store offset=172
                    local.get 2
                    local.get 8
                    i32.store offset=168
                    local.get 2
                    local.get 2
                    i32.const 335
                    i32.add
                    local.tee 0
                    i32.store offset=216
                    local.get 2
                    local.get 0
                    i32.store offset=208
                    local.get 2
                    local.get 0
                    i32.store offset=200
                    local.get 2
                    i32.const 96
                    i32.add
                    i32.const 1051023
                    local.get 2
                    i32.const 200
                    i32.add
                    local.get 10
                    i32.const 1051044
                    i32.load
                    call_indirect (type 5)
                    local.get 2
                    i32.load offset=96
                    i32.const -2147483648
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 2
                    i32.const 184
                    i32.add
                    local.get 2
                    i32.const 136
                    i32.add
                    i64.load
                    i64.store
                    local.get 2
                    i32.const 176
                    i32.add
                    local.get 2
                    i32.const 128
                    i32.add
                    i64.load
                    i64.store
                    local.get 2
                    i32.const 168
                    i32.add
                    local.get 2
                    i32.const 120
                    i32.add
                    i64.load
                    i64.store
                    local.get 2
                    i32.const 160
                    i32.add
                    local.get 2
                    i32.const 112
                    i32.add
                    i64.load
                    i64.store
                    local.get 19
                    local.get 2
                    i32.const 104
                    i32.add
                    i64.load
                    i64.store
                    local.get 2
                    local.get 2
                    i64.load offset=96
                    i64.store offset=144
                    br 3 (;@5;)
                  end
                  local.get 2
                  i32.const 232
                  i32.add
                  local.get 2
                  i32.const 308
                  i32.add
                  i64.load align=4
                  i64.store
                  local.get 2
                  local.get 2
                  i64.load offset=300 align=4
                  i64.store offset=224
                  local.get 2
                  local.get 21
                  i64.store offset=248
                  local.get 2
                  local.get 0
                  i32.store offset=244
                  local.get 2
                  local.get 8
                  i32.store offset=240
                  local.get 2
                  i32.const 0
                  i32.store offset=288
                  local.get 2
                  i64.const 4294967296
                  i64.store offset=280 align=4
                  local.get 2
                  i32.const 3
                  i32.store8 offset=128
                  local.get 2
                  i32.const 32
                  i32.store offset=112
                  local.get 2
                  i32.const 0
                  i32.store offset=124
                  local.get 2
                  i32.const 1052092
                  i32.store offset=120
                  local.get 2
                  i32.const 0
                  i32.store offset=104
                  local.get 2
                  i32.const 0
                  i32.store offset=96
                  local.get 2
                  local.get 2
                  i32.const 280
                  i32.add
                  i32.store offset=116
                  local.get 2
                  i32.const 224
                  i32.add
                  local.get 2
                  i32.const 96
                  i32.add
                  call 228
                  br_if 5 (;@2;)
                  local.get 2
                  i32.const 156
                  i32.add
                  local.get 2
                  i32.const 288
                  i32.add
                  i32.load
                  i32.store
                  local.get 2
                  local.get 2
                  i64.load offset=280 align=4
                  i64.store offset=148 align=4
                  local.get 2
                  i32.const -2147483648
                  i32.store offset=144
                  i32.const 4
                  local.set 0
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=224
                      local.tee 1
                      i32.const 10
                      i32.gt_u
                      br_if 0 (;@9;)
                      i32.const 1
                      local.get 1
                      i32.shl
                      local.tee 1
                      i32.const 19
                      i32.and
                      br_if 1 (;@8;)
                      local.get 1
                      i32.const 1792
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 16
                      local.set 0
                      local.get 2
                      i32.load offset=228
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=232
                      local.get 1
                      i32.const 1
                      call 169
                    end
                    local.get 2
                    i32.const 224
                    i32.add
                    local.get 0
                    i32.add
                    local.tee 0
                    i32.load
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=4
                    local.get 1
                    i32.const 1
                    call 169
                  end
                  local.get 2
                  i32.load offset=28
                  local.tee 0
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 2
                  i32.load offset=32
                  local.get 0
                  i32.const 1
                  call 169
                  br 2 (;@5;)
                end
                local.get 2
                i32.const 256
                i32.add
                local.get 2
                i32.const 136
                i32.add
                i64.load
                i64.store
                local.get 2
                i32.const 248
                i32.add
                local.get 2
                i32.const 128
                i32.add
                i64.load
                i64.store
                local.get 2
                i32.const 240
                i32.add
                local.get 2
                i32.const 120
                i32.add
                i64.load
                i64.store
                local.get 2
                i32.const 232
                i32.add
                local.get 2
                i32.const 112
                i32.add
                i64.load
                i64.store
                local.get 2
                local.get 2
                i64.load offset=104
                i64.store offset=224
                local.get 2
                i32.const 0
                i32.store offset=288
                local.get 2
                i64.const 4294967296
                i64.store offset=280 align=4
                local.get 2
                i32.const 3
                i32.store8 offset=328
                local.get 2
                i32.const 32
                i32.store offset=312
                local.get 2
                i32.const 0
                i32.store offset=324
                local.get 2
                i32.const 1049724
                i32.store offset=320
                local.get 2
                i32.const 0
                i32.store offset=304
                local.get 2
                i32.const 0
                i32.store offset=296
                local.get 2
                local.get 2
                i32.const 280
                i32.add
                i32.store offset=316
                local.get 2
                i32.const 224
                i32.add
                local.tee 0
                local.get 2
                i32.const 296
                i32.add
                call 167
                br_if 2 (;@4;)
                local.get 2
                i32.const 156
                i32.add
                local.get 2
                i32.const 288
                i32.add
                i32.load
                i32.store
                local.get 2
                local.get 2
                i64.load offset=280 align=4
                i64.store offset=148 align=4
                local.get 2
                i32.const -2147483648
                i32.store offset=144
                local.get 0
                call 84
                br 1 (;@5;)
              end
              local.get 2
              i32.const 248
              i32.add
              local.get 2
              i32.const 320
              i32.add
              i64.load
              i64.store
              local.get 2
              i32.const 240
              i32.add
              local.get 16
              i64.load
              i64.store
              local.get 2
              i32.const 232
              i32.add
              local.get 18
              i64.load
              i64.store
              local.get 2
              local.get 2
              i64.load offset=296
              i64.store offset=224
              local.get 2
              i32.const 0
              i32.store offset=288
              local.get 2
              i64.const 4294967296
              i64.store offset=280 align=4
              local.get 2
              i32.const 3
              i32.store8 offset=128
              local.get 2
              i32.const 32
              i32.store offset=112
              local.get 2
              i32.const 0
              i32.store offset=124
              local.get 2
              i32.const 1052092
              i32.store offset=120
              local.get 2
              i32.const 0
              i32.store offset=104
              local.get 2
              i32.const 0
              i32.store offset=96
              local.get 2
              local.get 2
              i32.const 280
              i32.add
              i32.store offset=116
              local.get 2
              i32.const 224
              i32.add
              local.get 2
              i32.const 96
              i32.add
              call 228
              br_if 3 (;@2;)
              local.get 2
              i32.const 156
              i32.add
              local.get 2
              i32.const 288
              i32.add
              i32.load
              i32.store
              local.get 2
              local.get 2
              i64.load offset=280 align=4
              i64.store offset=148 align=4
              local.get 2
              i32.const -2147483648
              i32.store offset=144
              i32.const 4
              local.set 1
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.load offset=224
                  local.tee 3
                  i32.const 10
                  i32.gt_u
                  br_if 0 (;@7;)
                  i32.const 1
                  local.get 3
                  i32.shl
                  local.tee 3
                  i32.const 19
                  i32.and
                  br_if 1 (;@6;)
                  local.get 3
                  i32.const 1792
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 16
                  local.set 1
                  local.get 2
                  i32.load offset=228
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=232
                  local.get 3
                  i32.const 1
                  call 169
                end
                local.get 2
                i32.const 224
                i32.add
                local.get 1
                i32.add
                local.tee 1
                i32.load
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=4
                local.get 3
                i32.const 1
                call 169
              end
              local.get 8
              if  ;; label = @6
                local.get 0
                local.get 8
                i32.const 1
                call 169
              end
              local.get 9
              i32.eqz
              br_if 0 (;@5;)
              local.get 12
              local.get 9
              i32.const 1
              call 169
            end
            local.get 2
            i32.const 224
            i32.add
            local.get 2
            i32.const 144
            i32.add
            call 66
            local.get 2
            i32.const 228
            i32.add
            local.set 0
            local.get 2
            i32.load offset=224
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 288
              i32.add
              local.get 0
              i32.const 8
              i32.add
              i32.load
              i32.store
              local.get 2
              local.get 0
              i64.load align=4
              i64.store offset=280
              br 2 (;@3;)
            end
            local.get 2
            i32.const 48
            i32.add
            local.get 0
            i32.const 8
            i32.add
            i32.load
            i32.store
            local.get 2
            local.get 0
            i64.load align=4
            i64.store offset=40
            local.get 2
            i32.const 96
            i32.add
            local.tee 0
            i32.const 1050336
            i32.const 97
            local.get 2
            i32.const 40
            i32.add
            call 153
            local.get 2
            i32.const 288
            i32.add
            local.tee 1
            local.get 2
            i32.const 108
            i32.add
            local.tee 3
            i32.load
            i32.store
            local.get 2
            i32.const 304
            i32.add
            local.tee 5
            local.get 2
            i32.const 120
            i32.add
            local.tee 6
            i64.load
            i64.store
            local.get 2
            local.get 2
            i64.load offset=100 align=4
            i64.store offset=280
            local.get 2
            local.get 2
            i64.load offset=112
            i64.store offset=296
            local.get 2
            i32.load offset=96
            local.tee 7
            i32.const 13
            i32.eq
            br_if 1 (;@3;)
            local.get 3
            local.get 1
            i32.load
            i32.store
            local.get 6
            local.get 5
            i64.load
            i64.store
            local.get 2
            local.get 7
            i32.store offset=96
            local.get 2
            local.get 2
            i64.load offset=280
            i64.store offset=100 align=4
            local.get 2
            local.get 2
            i64.load offset=296
            i64.store offset=112
            i32.const 1051708
            i32.const 43
            local.get 0
            i32.const 1051752
            i32.const 1051880
            call 347
            unreachable
          end
          i32.const 1049748
          i32.const 55
          local.get 2
          i32.const 335
          i32.add
          i32.const 1049804
          i32.const 1049896
          call 347
          unreachable
        end
        local.get 2
        i32.const 8
        i32.add
        local.get 2
        i32.const 288
        i32.add
        i32.load
        i32.store
        local.get 2
        local.get 2
        i64.load offset=280
        i64.store
        local.get 2
        call 274
        local.set 0
        local.get 2
        i32.const 144
        i32.add
        call 123
        local.get 2
        i32.const 336
        i32.add
        global.set 0
        local.get 0
        br 1 (;@1;)
      end
      i32.const 1052116
      i32.const 55
      local.get 2
      i32.const 335
      i32.add
      i32.const 1052172
      i32.const 1052264
      call 347
      unreachable
    end)

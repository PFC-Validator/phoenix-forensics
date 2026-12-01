  (func (;259;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
    block (result i32)  ;; label = @1
      global.get 0
      i32.const 384
      i32.sub
      local.tee 2
      global.set 0
      call 594
      local.get 2
      i32.const -64
      i32.sub
      local.get 0
      call 551
      local.get 2
      i32.const 76
      i32.add
      local.get 1
      call 551
      local.get 2
      i32.const 216
      i32.add
      local.tee 0
      local.get 2
      i32.load offset=68
      local.tee 1
      local.get 2
      i32.load offset=72
      call 22
      local.get 0
      i32.const 4
      i32.or
      local.set 0
      block (result i32)  ;; label = @2
        local.get 2
        i32.load offset=216
        local.tee 14
        i32.const 2
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.const 360
          i32.add
          local.get 0
          i32.const 16
          i32.add
          i32.load
          i32.store
          local.get 2
          i32.const 352
          i32.add
          local.get 0
          i32.const 8
          i32.add
          i64.load align=4
          i64.store
          local.get 2
          local.get 0
          i64.load align=4
          i64.store offset=344
          local.get 2
          i64.load offset=264
          local.set 23
          local.get 2
          i32.load offset=260
          local.set 15
          local.get 2
          i32.load offset=256
          local.set 12
          local.get 2
          i64.load offset=248
          local.set 21
          local.get 2
          i32.load offset=244
          local.set 0
          local.get 2
          i32.load offset=240
          br 1 (;@2;)
        end
        local.get 2
        i32.const 8
        i32.add
        local.get 0
        i32.const 8
        i32.add
        i32.load
        i32.store
        local.get 2
        local.get 0
        i64.load align=4
        i64.store
        local.get 2
        i32.const 160
        i32.add
        i32.const 1054800
        i32.const 24
        local.get 2
        call 222
        local.get 2
        i32.const 356
        i32.add
        local.get 2
        i32.const 168
        i32.add
        i64.load
        i64.store align=4
        local.get 2
        local.get 2
        i64.load offset=160
        i64.store offset=348 align=4
        local.get 2
        i32.load offset=180
        local.set 0
        local.get 2
        i64.load offset=184
        local.set 21
        local.get 2
        i32.load offset=176
      end
      local.set 11
      local.get 2
      i32.load offset=64
      local.tee 4
      if  ;; label = @2
        local.get 1
        local.get 4
        i32.const 1
        call 366
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 14
                  i32.const 2
                  i32.ne
                  if  ;; label = @8
                    local.get 2
                    i32.const 104
                    i32.add
                    local.get 2
                    i32.const 360
                    i32.add
                    i32.load
                    i32.store
                    local.get 2
                    i32.const 96
                    i32.add
                    local.get 2
                    i32.const 352
                    i32.add
                    local.tee 17
                    i64.load
                    i64.store
                    local.get 2
                    local.get 2
                    i64.load offset=344
                    i64.store offset=88
                    local.get 2
                    i32.load offset=76
                    local.set 16
                    local.get 2
                    i32.const 160
                    i32.add
                    local.set 8
                    local.get 2
                    i32.load offset=80
                    local.tee 18
                    local.set 1
                    local.get 2
                    i32.load offset=84
                    local.set 4
                    global.get 0
                    i32.const 48
                    i32.sub
                    local.tee 5
                    global.set 0
                    local.get 5
                    i32.const 128
                    i32.store8 offset=12
                    local.get 5
                    i32.const 0
                    i32.store offset=8
                    local.get 5
                    local.get 4
                    i32.store offset=4
                    local.get 5
                    local.get 1
                    i32.store
                    local.get 5
                    i32.const 16
                    i32.add
                    local.set 7
                    global.get 0
                    i32.const 80
                    i32.sub
                    local.tee 3
                    global.set 0
                    local.get 3
                    i32.const 32
                    i32.add
                    local.get 5
                    call 561
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 3
                          i32.load8_u offset=32
                          i32.eqz
                          if  ;; label = @12
                            local.get 7
                            i64.const -9223372019674906623
                            i64.store align=4
                            br 1 (;@11;)
                          end
                          block  ;; label = @12
                            block  ;; label = @13
                              block (result i64)  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 3
                                      i32.load8_u offset=33
                                      i32.const 123
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 5
                                        i32.load8_u offset=12
                                        local.tee 1
                                        i32.eqz
                                        br_if 1 (;@17;)
                                        local.get 5
                                        local.get 1
                                        i32.const 1
                                        i32.sub
                                        local.tee 1
                                        i32.store8 offset=12
                                        local.get 1
                                        i32.const 255
                                        i32.and
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 7
                                          i64.const -9223371950955429887
                                          i64.store align=4
                                          br 8 (;@11;)
                                        end
                                        local.get 5
                                        call 554
                                        local.get 3
                                        i32.const 1
                                        i32.store8 offset=56
                                        local.get 3
                                        local.get 5
                                        i32.store offset=52
                                        local.get 3
                                        i32.const 24
                                        i32.add
                                        local.get 5
                                        call 561
                                        i32.const -2147483646
                                        local.set 1
                                        i64.const 1
                                        local.set 20
                                        local.get 3
                                        i32.load8_u offset=24
                                        i32.eqz
                                        if  ;; label = @19
                                          i32.const -2147483647
                                          local.set 4
                                          i64.const 1
                                          br 5 (;@14;)
                                        end
                                        local.get 3
                                        i32.load8_u offset=25
                                        local.tee 4
                                        i32.const 125
                                        i32.eq
                                        if  ;; label = @19
                                          i32.const -2147483647
                                          local.set 4
                                          i64.const 0
                                          local.set 20
                                          br 7 (;@12;)
                                        end
                                        local.get 3
                                        i32.const 0
                                        i32.store8 offset=56
                                        local.get 4
                                        i32.const 34
                                        i32.ne
                                        if  ;; label = @19
                                          i32.const -2147483647
                                          local.set 4
                                          i32.const -2147483632
                                          local.set 1
                                          i64.const 1
                                          br 5 (;@14;)
                                        end
                                        local.get 3
                                        i32.const -64
                                        i32.sub
                                        local.get 5
                                        call 91
                                        local.get 3
                                        i32.load offset=64
                                        local.tee 6
                                        i32.const -2147483627
                                        i32.ne
                                        if  ;; label = @19
                                          i32.const -2147483647
                                          local.set 4
                                          br 3 (;@16;)
                                        end
                                        local.get 3
                                        i32.const -64
                                        i32.sub
                                        local.get 3
                                        i32.const 52
                                        i32.add
                                        call 120
                                        local.get 3
                                        i32.load offset=68
                                        local.set 4
                                        local.get 3
                                        i32.load offset=64
                                        if  ;; label = @19
                                          local.get 3
                                          i64.load offset=72 align=4
                                          local.set 19
                                          br 6 (;@13;)
                                        end
                                        local.get 3
                                        i32.load offset=76
                                        local.set 9
                                        local.get 3
                                        i32.load offset=72
                                        local.set 10
                                        loop  ;; label = @19
                                          local.get 3
                                          i32.const 16
                                          i32.add
                                          local.get 5
                                          call 561
                                          local.get 3
                                          i32.load8_u offset=16
                                          i32.eqz
                                          br_if 4 (;@15;)
                                          local.get 3
                                          i32.load8_u offset=17
                                          local.tee 6
                                          i32.const 44
                                          i32.ne
                                          if  ;; label = @20
                                            i32.const -2147483639
                                            local.set 1
                                            local.get 6
                                            i32.const 125
                                            i32.ne
                                            br_if 5 (;@15;)
                                            local.get 9
                                            i64.extend_i32_u
                                            i64.const 32
                                            i64.shl
                                            local.set 19
                                            local.get 10
                                            i64.extend_i32_u
                                            local.set 20
                                            br 8 (;@12;)
                                          end
                                          local.get 5
                                          call 554
                                          local.get 3
                                          i32.const 8
                                          i32.add
                                          local.get 5
                                          call 561
                                          local.get 3
                                          i32.load8_u offset=8
                                          i32.eqz
                                          if  ;; label = @20
                                            i32.const -2147483644
                                            local.set 1
                                            i64.const 1
                                            br 6 (;@14;)
                                          end
                                          local.get 3
                                          i32.load8_u offset=9
                                          local.tee 6
                                          i32.const 34
                                          i32.ne
                                          if  ;; label = @20
                                            i32.const -2147483629
                                            local.set 1
                                            local.get 6
                                            i32.const 125
                                            i32.eq
                                            br_if 5 (;@15;)
                                            i32.const -2147483632
                                            local.set 1
                                            i64.const 1
                                            br 6 (;@14;)
                                          end
                                          local.get 3
                                          i32.const -64
                                          i32.sub
                                          local.tee 13
                                          local.get 5
                                          call 91
                                          local.get 3
                                          i32.load offset=64
                                          local.tee 6
                                          i32.const -2147483627
                                          i32.ne
                                          br_if 3 (;@16;)
                                          local.get 4
                                          i32.const -2147483647
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 13
                                            i32.const 1048817
                                            i32.const 12
                                            call 254
                                            local.get 3
                                            i32.load offset=64
                                            local.set 1
                                            local.get 3
                                            i64.load offset=68 align=4
                                            br 6 (;@14;)
                                          end
                                          local.get 3
                                          i32.const -64
                                          i32.sub
                                          local.get 3
                                          i32.const 52
                                          i32.add
                                          call 120
                                          local.get 3
                                          i64.load offset=72 align=4
                                          local.set 19
                                          local.get 3
                                          i32.load offset=76
                                          local.set 9
                                          local.get 3
                                          i32.load offset=72
                                          local.set 10
                                          local.get 3
                                          i32.load offset=68
                                          local.set 4
                                          local.get 3
                                          i32.load offset=64
                                          i32.eqz
                                          br_if 0 (;@19;)
                                        end
                                        br 5 (;@13;)
                                      end
                                      local.get 7
                                      i64.const -9223371976725233663
                                      i64.store align=4
                                      br 6 (;@11;)
                                    end
                                    i32.const 1049408
                                    i32.const 33
                                    i32.const 1049392
                                    call 615
                                    unreachable
                                  end
                                  local.get 6
                                  local.set 1
                                  local.get 3
                                  i64.load32_u offset=69 align=1
                                  local.get 3
                                  i32.const 75
                                  i32.add
                                  i64.load8_u
                                  i64.const 48
                                  i64.shl
                                  local.get 3
                                  i32.const 73
                                  i32.add
                                  i64.load16_u align=1
                                  i64.const 32
                                  i64.shl
                                  i64.or
                                  i64.or
                                  i64.const 8
                                  i64.shl
                                  local.set 22
                                  local.get 3
                                  i64.load8_u offset=68
                                  local.set 20
                                end
                                local.get 20
                                local.get 22
                                i64.or
                              end
                              local.set 19
                              local.get 4
                              i32.const -2147483646
                              i32.lt_s
                              if  ;; label = @14
                                local.get 1
                                local.set 4
                                br 1 (;@13;)
                              end
                              local.get 9
                              if  ;; label = @14
                                local.get 10
                                i32.const 44
                                i32.add
                                local.set 6
                                loop  ;; label = @15
                                  local.get 6
                                  i32.const 4
                                  i32.sub
                                  i32.load
                                  local.tee 13
                                  if  ;; label = @16
                                    local.get 6
                                    i32.load
                                    local.get 13
                                    i32.const 1
                                    call 366
                                  end
                                  local.get 6
                                  i32.const 56
                                  i32.add
                                  local.set 6
                                  local.get 9
                                  i32.const 1
                                  i32.sub
                                  local.tee 9
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 4
                              i32.eqz
                              if  ;; label = @14
                                local.get 1
                                local.set 4
                                br 1 (;@13;)
                              end
                              local.get 10
                              local.get 4
                              i32.const 56
                              i32.mul
                              i32.const 8
                              call 366
                              local.get 1
                              local.set 4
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
                            br_if 2 (;@10;)
                            local.get 5
                            local.get 1
                            i32.store8 offset=12
                            local.get 7
                            local.get 19
                            i64.store offset=8 align=4
                            local.get 7
                            local.get 4
                            i32.store offset=4
                            local.get 7
                            i32.const 1
                            i32.store
                            br 1 (;@11;)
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
                          br_if 1 (;@10;)
                          local.get 5
                          local.get 1
                          i32.store8 offset=12
                          local.get 3
                          i32.const -2147483648
                          local.get 4
                          local.get 4
                          i32.const -2147483647
                          i32.eq
                          select
                          local.tee 1
                          i32.store offset=40
                          local.get 3
                          local.get 19
                          local.get 20
                          i64.or
                          local.tee 19
                          i64.store offset=44 align=4
                          local.get 3
                          i32.const 52
                          i32.add
                          local.get 5
                          call 557
                          local.get 3
                          i32.load offset=52
                          i32.const -2147483627
                          i32.eq
                          if  ;; label = @12
                            local.get 7
                            local.get 3
                            i64.load offset=40 align=4
                            i64.store offset=4 align=4
                            local.get 7
                            i32.const 0
                            i32.store
                            local.get 7
                            i32.const 12
                            i32.add
                            local.get 3
                            i32.const 48
                            i32.add
                            i32.load
                            i32.store
                            br 1 (;@11;)
                          end
                          local.get 3
                          i32.const 72
                          i32.add
                          local.get 3
                          i32.const 60
                          i32.add
                          i32.load
                          local.tee 4
                          i32.store
                          local.get 3
                          local.get 3
                          i64.load offset=52 align=4
                          local.tee 20
                          i64.store offset=64
                          local.get 7
                          i32.const 12
                          i32.add
                          local.get 4
                          i32.store
                          local.get 7
                          local.get 20
                          i64.store offset=4 align=4
                          local.get 7
                          i32.const 1
                          i32.store
                          local.get 1
                          i32.const -2147483648
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 3
                          i32.const 40
                          i32.add
                          call 165
                          local.get 1
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 19
                          i32.wrap_i64
                          local.get 1
                          i32.const 56
                          i32.mul
                          i32.const 8
                          call 366
                        end
                        local.get 3
                        i32.const 80
                        i32.add
                        global.set 0
                        br 1 (;@9;)
                      end
                      i32.const 1049456
                      i32.const 28
                      i32.const 1049392
                      call 615
                      unreachable
                    end
                    local.get 5
                    i32.load offset=28
                    local.set 4
                    local.get 5
                    i32.load offset=24
                    local.set 6
                    local.get 5
                    i32.load offset=20
                    local.set 1
                    block  ;; label = @9
                      local.get 5
                      i32.load offset=16
                      i32.eqz
                      if  ;; label = @10
                        local.get 7
                        local.get 5
                        call 555
                        local.get 5
                        i32.load offset=16
                        i32.const -2147483627
                        i32.eq
                        if  ;; label = @11
                          local.get 8
                          local.get 4
                          i32.store offset=12
                          local.get 8
                          local.get 6
                          i32.store offset=8
                          local.get 8
                          local.get 1
                          i32.store offset=4
                          local.get 8
                          i32.const 0
                          i32.store
                          br 2 (;@9;)
                        end
                        local.get 5
                        i32.const 40
                        i32.add
                        local.get 5
                        i32.const 24
                        i32.add
                        i32.load
                        local.tee 3
                        i32.store
                        local.get 5
                        local.get 5
                        i64.load offset=16 align=4
                        local.tee 19
                        i64.store offset=32
                        local.get 8
                        i32.const 12
                        i32.add
                        local.get 3
                        i32.store
                        local.get 8
                        local.get 19
                        i64.store offset=4 align=4
                        local.get 8
                        i32.const 1
                        i32.store
                        local.get 1
                        i32.const -2147483648
                        i32.eq
                        br_if 1 (;@9;)
                        local.get 4
                        if  ;; label = @11
                          local.get 6
                          i32.const 44
                          i32.add
                          local.set 3
                          loop  ;; label = @12
                            local.get 3
                            i32.const 4
                            i32.sub
                            i32.load
                            local.tee 7
                            if  ;; label = @13
                              local.get 3
                              i32.load
                              local.get 7
                              i32.const 1
                              call 366
                            end
                            local.get 3
                            i32.const 56
                            i32.add
                            local.set 3
                            local.get 4
                            i32.const 1
                            i32.sub
                            local.tee 4
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 1
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 6
                        local.get 1
                        i32.const 56
                        i32.mul
                        i32.const 8
                        call 366
                        br 1 (;@9;)
                      end
                      local.get 8
                      local.get 4
                      i32.store offset=12
                      local.get 8
                      local.get 6
                      i32.store offset=8
                      local.get 8
                      local.get 1
                      i32.store offset=4
                      local.get 8
                      i32.const 1
                      i32.store
                    end
                    local.get 5
                    i32.const 48
                    i32.add
                    global.set 0
                    local.get 2
                    i32.const 164
                    i32.add
                    local.set 1
                    block (result i32)  ;; label = @9
                      local.get 2
                      i32.load offset=160
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        i32.const 136
                        i32.add
                        local.get 1
                        i32.const 8
                        i32.add
                        i32.load
                        i32.store
                        local.get 2
                        local.get 1
                        i64.load align=4
                        i64.store offset=128
                        i32.const 13
                        br 1 (;@9;)
                      end
                      local.get 2
                      i32.const 8
                      i32.add
                      local.get 1
                      i32.const 8
                      i32.add
                      i32.load
                      i32.store
                      local.get 2
                      local.get 1
                      i64.load align=4
                      i64.store
                      local.get 2
                      i32.const 216
                      i32.add
                      i32.const 1054824
                      i32.const 45
                      local.get 2
                      call 222
                      local.get 2
                      i32.const 136
                      i32.add
                      local.get 2
                      i32.const 228
                      i32.add
                      i32.load
                      i32.store
                      local.get 17
                      local.get 2
                      i32.const 240
                      i32.add
                      i64.load
                      i64.store
                      local.get 2
                      local.get 2
                      i64.load offset=220 align=4
                      i64.store offset=128
                      local.get 2
                      local.get 2
                      i64.load offset=232
                      i64.store offset=344
                      local.get 2
                      i32.load offset=216
                    end
                    local.set 1
                    local.get 16
                    if  ;; label = @9
                      local.get 18
                      local.get 16
                      i32.const 1
                      call 366
                    end
                    local.get 1
                    i32.const 13
                    i32.ne
                    br_if 2 (;@6;)
                    local.get 2
                    i32.const 304
                    i32.add
                    local.get 2
                    i32.const 136
                    i32.add
                    i32.load
                    i32.store
                    local.get 2
                    i32.const 228
                    i32.add
                    local.get 2
                    i32.const 96
                    i32.add
                    i64.load
                    i64.store align=4
                    local.get 2
                    i32.const 236
                    i32.add
                    local.get 2
                    i32.const 104
                    i32.add
                    i32.load
                    i32.store
                    local.get 2
                    local.get 2
                    i64.load offset=128
                    i64.store offset=296
                    local.get 2
                    local.get 14
                    i32.store offset=216
                    local.get 2
                    local.get 2
                    i64.load offset=88
                    i64.store offset=220 align=4
                    local.get 2
                    i32.const 1056384
                    i32.store offset=292
                    local.get 2
                    i32.const 1056340
                    i32.store offset=284
                    local.get 2
                    i32.const 1056304
                    i32.store offset=276
                    local.get 2
                    local.get 23
                    i64.store offset=264
                    local.get 2
                    local.get 15
                    i32.store offset=260
                    local.get 2
                    local.get 12
                    i32.store offset=256
                    local.get 2
                    local.get 21
                    i64.store offset=248
                    local.get 2
                    local.get 0
                    i32.store offset=244
                    local.get 2
                    local.get 11
                    i32.store offset=240
                    local.get 2
                    local.get 2
                    i32.const 383
                    i32.add
                    local.tee 0
                    i32.store offset=288
                    local.get 2
                    local.get 0
                    i32.store offset=280
                    local.get 2
                    local.get 0
                    i32.store offset=272
                    local.get 2
                    i32.const 160
                    i32.add
                    i32.const 1055608
                    local.get 2
                    i32.const 272
                    i32.add
                    local.get 2
                    i32.const 216
                    i32.add
                    local.get 2
                    i32.const 296
                    i32.add
                    i32.const 1055948
                    i32.load
                    call_indirect (type 5)
                    local.get 2
                    i32.load offset=160
                    br_if 1 (;@7;)
                    local.get 2
                    i32.const 40
                    i32.add
                    local.get 2
                    i32.const 204
                    i32.add
                    i64.load align=4
                    i64.store
                    local.get 2
                    i32.const 32
                    i32.add
                    local.get 2
                    i32.const 196
                    i32.add
                    i64.load align=4
                    i64.store
                    local.get 2
                    i32.const 24
                    i32.add
                    local.get 2
                    i32.const 188
                    i32.add
                    i64.load align=4
                    i64.store
                    local.get 2
                    i32.const 16
                    i32.add
                    local.get 2
                    i32.const 180
                    i32.add
                    i64.load align=4
                    i64.store
                    local.get 2
                    i32.const 8
                    i32.add
                    local.get 2
                    i32.const 172
                    i32.add
                    i64.load align=4
                    i64.store
                    local.get 2
                    local.get 2
                    i64.load offset=164 align=4
                    i64.store
                    br 3 (;@5;)
                  end
                  local.get 2
                  i32.const 168
                  i32.add
                  local.get 2
                  i32.const 356
                  i32.add
                  i64.load align=4
                  i64.store
                  local.get 2
                  local.get 2
                  i64.load offset=348 align=4
                  i64.store offset=160
                  local.get 2
                  local.get 21
                  i64.store offset=184
                  local.get 2
                  local.get 0
                  i32.store offset=180
                  local.get 2
                  local.get 11
                  i32.store offset=176
                  local.get 2
                  i32.const 0
                  i32.store offset=336
                  local.get 2
                  i64.const 4294967296
                  i64.store offset=328 align=4
                  local.get 2
                  i32.const 3
                  i32.store8 offset=248
                  local.get 2
                  i32.const 32
                  i32.store offset=232
                  local.get 2
                  i32.const 0
                  i32.store offset=244
                  local.get 2
                  i32.const 1056596
                  i32.store offset=240
                  local.get 2
                  i32.const 0
                  i32.store offset=224
                  local.get 2
                  i32.const 0
                  i32.store offset=216
                  local.get 2
                  local.get 2
                  i32.const 328
                  i32.add
                  i32.store offset=236
                  local.get 2
                  i32.const 160
                  i32.add
                  local.get 2
                  i32.const 216
                  i32.add
                  call 493
                  br_if 5 (;@2;)
                  local.get 2
                  i32.const 12
                  i32.add
                  local.get 2
                  i32.const 336
                  i32.add
                  i32.load
                  i32.store
                  local.get 2
                  local.get 2
                  i64.load offset=328 align=4
                  i64.store offset=4 align=4
                  local.get 2
                  i32.const -2147483648
                  i32.store
                  i32.const 4
                  local.set 0
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=160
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
                      i32.load offset=164
                      local.tee 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=168
                      local.get 1
                      i32.const 1
                      call 366
                    end
                    local.get 2
                    i32.const 160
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
                    call 366
                  end
                  local.get 2
                  i32.load offset=76
                  local.tee 0
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 2
                  i32.load offset=80
                  local.get 0
                  i32.const 1
                  call 366
                  br 2 (;@5;)
                end
                local.get 2
                i32.const 256
                i32.add
                local.get 2
                i32.const 208
                i32.add
                i64.load
                i64.store
                local.get 2
                i32.const 248
                i32.add
                local.get 2
                i32.const 200
                i32.add
                i64.load
                i64.store
                local.get 2
                i32.const 240
                i32.add
                local.get 2
                i32.const 192
                i32.add
                i64.load
                i64.store
                local.get 2
                i32.const 232
                i32.add
                local.get 2
                i32.const 184
                i32.add
                i64.load
                i64.store
                local.get 2
                i32.const 224
                i32.add
                local.get 2
                i32.const 176
                i32.add
                i64.load
                i64.store
                local.get 2
                local.get 2
                i64.load offset=168
                i64.store offset=216
                local.get 2
                i32.const 0
                i32.store offset=336
                local.get 2
                i64.const 4294967296
                i64.store offset=328 align=4
                local.get 2
                i32.const 3
                i32.store8 offset=376
                local.get 2
                i32.const 32
                i32.store offset=360
                local.get 2
                i32.const 0
                i32.store offset=372
                local.get 2
                i32.const 1053228
                i32.store offset=368
                local.get 2
                i32.const 0
                i32.store offset=352
                local.get 2
                i32.const 0
                i32.store offset=344
                local.get 2
                local.get 2
                i32.const 328
                i32.add
                i32.store offset=364
                local.get 2
                i32.const 216
                i32.add
                local.tee 0
                local.get 2
                i32.const 344
                i32.add
                call 364
                br_if 2 (;@4;)
                local.get 2
                i32.const 12
                i32.add
                local.get 2
                i32.const 336
                i32.add
                i32.load
                i32.store
                local.get 2
                local.get 2
                i64.load offset=328 align=4
                i64.store offset=4 align=4
                local.get 2
                i32.const -2147483648
                i32.store
                local.get 0
                call 127
                br 1 (;@5;)
              end
              local.get 2
              i32.const 172
              i32.add
              local.get 2
              i32.const 136
              i32.add
              i32.load
              i32.store
              local.get 2
              i32.const 184
              i32.add
              local.get 2
              i32.const 352
              i32.add
              i64.load
              i64.store
              local.get 2
              local.get 1
              i32.store offset=160
              local.get 2
              local.get 2
              i64.load offset=128
              i64.store offset=164 align=4
              local.get 2
              local.get 2
              i64.load offset=344
              i64.store offset=176
              local.get 2
              i32.const 0
              i32.store offset=336
              local.get 2
              i64.const 4294967296
              i64.store offset=328 align=4
              local.get 2
              i32.const 3
              i32.store8 offset=248
              local.get 2
              i32.const 32
              i32.store offset=232
              local.get 2
              i32.const 0
              i32.store offset=244
              local.get 2
              i32.const 1056596
              i32.store offset=240
              local.get 2
              i32.const 0
              i32.store offset=224
              local.get 2
              i32.const 0
              i32.store offset=216
              local.get 2
              local.get 2
              i32.const 328
              i32.add
              i32.store offset=236
              local.get 2
              i32.const 160
              i32.add
              local.get 2
              i32.const 216
              i32.add
              call 493
              br_if 3 (;@2;)
              local.get 2
              i32.const 12
              i32.add
              local.get 2
              i32.const 336
              i32.add
              i32.load
              i32.store
              local.get 2
              local.get 2
              i64.load offset=328 align=4
              i64.store offset=4 align=4
              local.get 2
              i32.const -2147483648
              i32.store
              i32.const 4
              local.set 4
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i32.const 10
                  i32.gt_u
                  br_if 0 (;@7;)
                  i32.const 1
                  local.get 1
                  i32.shl
                  local.tee 1
                  i32.const 19
                  i32.and
                  br_if 1 (;@6;)
                  local.get 1
                  i32.const 1792
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 16
                  local.set 4
                  local.get 2
                  i32.load offset=164
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=168
                  local.get 1
                  i32.const 1
                  call 366
                end
                local.get 2
                i32.const 160
                i32.add
                local.get 4
                i32.add
                local.tee 1
                i32.load
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=4
                local.get 4
                i32.const 1
                call 366
              end
              local.get 11
              if  ;; label = @6
                local.get 0
                local.get 11
                i32.const 1
                call 366
              end
              local.get 12
              i32.eqz
              br_if 0 (;@5;)
              local.get 15
              local.get 12
              i32.const 1
              call 366
            end
            local.get 2
            i32.const 160
            i32.add
            local.get 2
            call 203
            local.get 2
            i32.const 164
            i32.add
            local.set 0
            local.get 2
            i32.load offset=160
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 336
              i32.add
              local.get 0
              i32.const 8
              i32.add
              i32.load
              i32.store
              local.get 2
              local.get 0
              i64.load align=4
              i64.store offset=328
              br 2 (;@3;)
            end
            local.get 2
            i32.const 96
            i32.add
            local.get 0
            i32.const 8
            i32.add
            i32.load
            i32.store
            local.get 2
            local.get 0
            i64.load align=4
            i64.store offset=88
            local.get 2
            i32.const 216
            i32.add
            local.tee 0
            i32.const 1054417
            i32.const 97
            local.get 2
            i32.const 88
            i32.add
            call 221
            local.get 2
            i32.const 336
            i32.add
            local.tee 1
            local.get 2
            i32.const 228
            i32.add
            local.tee 4
            i32.load
            i32.store
            local.get 2
            i32.const 352
            i32.add
            local.tee 6
            local.get 2
            i32.const 240
            i32.add
            local.tee 3
            i64.load
            i64.store
            local.get 2
            local.get 2
            i64.load offset=220 align=4
            i64.store offset=328
            local.get 2
            local.get 2
            i64.load offset=232
            i64.store offset=344
            local.get 2
            i32.load offset=216
            local.tee 5
            i32.const 13
            i32.eq
            br_if 1 (;@3;)
            local.get 4
            local.get 1
            i32.load
            i32.store
            local.get 3
            local.get 6
            i64.load
            i64.store
            local.get 2
            local.get 5
            i32.store offset=216
            local.get 2
            local.get 2
            i64.load offset=328
            i64.store offset=220 align=4
            local.get 2
            local.get 2
            i64.load offset=344
            i64.store offset=232
            i32.const 1056115
            i32.const 43
            local.get 0
            i32.const 1056160
            i32.const 1056288
            call 626
            unreachable
          end
          i32.const 1053252
          i32.const 55
          local.get 2
          i32.const 383
          i32.add
          i32.const 1053308
          i32.const 1053400
          call 626
          unreachable
        end
        local.get 2
        i32.const 56
        i32.add
        local.get 2
        i32.const 336
        i32.add
        i32.load
        i32.store
        local.get 2
        local.get 2
        i64.load offset=328
        i64.store offset=48
        local.get 2
        i32.const 48
        i32.add
        call 550
        local.set 0
        local.get 2
        call 273
        local.get 2
        i32.const 384
        i32.add
        global.set 0
        local.get 0
        br 1 (;@1;)
      end
      i32.const 1056620
      i32.const 55
      local.get 2
      i32.const 383
      i32.add
      i32.const 1056676
      i32.const 1056768
      call 626
      unreachable
    end)

  (func (;122;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
    block (result i32)  ;; label = @1
      global.get 0
      i32.const 336
      i32.sub
      local.tee 2
      global.set 0
      call 317
      local.get 2
      i32.const 40
      i32.add
      local.get 0
      call 275
      local.get 2
      i32.const 52
      i32.add
      local.get 1
      call 275
      local.get 2
      i32.const 160
      i32.add
      local.tee 0
      local.get 2
      i32.load offset=44
      local.tee 3
      local.get 2
      i32.load offset=48
      call 17
      local.get 0
      i32.const 4
      i32.or
      local.set 0
      block (result i32)  ;; label = @2
        local.get 2
        i32.load offset=160
        local.tee 22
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
          i64.load offset=208
          local.set 33
          local.get 2
          i32.load offset=204
          local.set 23
          local.get 2
          i32.load offset=200
          local.set 20
          local.get 2
          i64.load offset=192
          local.set 32
          local.get 2
          i32.load offset=188
          local.set 0
          local.get 2
          i32.load offset=184
          br 1 (;@2;)
        end
        local.get 2
        i32.const 16
        i32.add
        local.get 0
        i32.const 8
        i32.add
        i32.load
        i32.store
        local.get 2
        local.get 0
        i64.load align=4
        i64.store offset=8
        local.get 2
        i32.const 120
        i32.add
        i32.const 1050923
        i32.const 24
        local.get 2
        i32.const 8
        i32.add
        call 154
        local.get 2
        i32.const 308
        i32.add
        local.get 2
        i32.const 128
        i32.add
        i64.load
        i64.store align=4
        local.get 2
        local.get 2
        i64.load offset=120
        i64.store offset=300 align=4
        local.get 2
        i32.load offset=140
        local.set 0
        local.get 2
        i64.load offset=144
        local.set 32
        local.get 2
        i32.load offset=136
      end
      local.set 19
      local.get 2
      i32.load offset=40
      local.tee 1
      if  ;; label = @2
        local.get 3
        local.get 1
        i32.const 1
        call 169
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 22
                i32.const 2
                i32.ne
                if  ;; label = @7
                  local.get 2
                  i32.const 80
                  i32.add
                  local.tee 25
                  local.get 2
                  i32.const 312
                  i32.add
                  local.tee 26
                  i32.load
                  i32.store
                  local.get 2
                  i32.const 72
                  i32.add
                  local.tee 27
                  local.get 2
                  i32.const 304
                  i32.add
                  local.tee 28
                  i64.load
                  i64.store
                  local.get 2
                  local.get 2
                  i64.load offset=296
                  i64.store offset=64
                  local.get 2
                  i32.const 168
                  i32.add
                  local.get 2
                  i32.const 60
                  i32.add
                  i32.load
                  i32.store
                  local.get 2
                  local.get 2
                  i64.load offset=52 align=4
                  i64.store offset=160
                  local.get 2
                  i32.const 296
                  i32.add
                  local.set 17
                  global.get 0
                  i32.const 128
                  i32.sub
                  local.tee 10
                  global.set 0
                  local.get 2
                  i32.const 160
                  i32.add
                  local.tee 21
                  i32.load offset=4
                  local.set 24
                  local.get 21
                  i32.load offset=8
                  local.set 1
                  local.get 10
                  i32.const 128
                  i32.store8 offset=88
                  local.get 10
                  i32.const 0
                  i32.store offset=84
                  local.get 10
                  local.get 1
                  i32.store offset=80
                  local.get 10
                  local.get 24
                  i32.store offset=76
                  local.get 10
                  i32.const 40
                  i32.add
                  local.set 15
                  global.get 0
                  i32.const 32
                  i32.sub
                  local.tee 14
                  global.set 0
                  local.get 14
                  local.get 10
                  i32.const 76
                  i32.add
                  local.tee 6
                  call 285
                  i32.const -2147483644
                  local.set 1
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 14
                        i32.load8_u
                        if  ;; label = @11
                          block  ;; label = @12
                            local.get 14
                            i32.load8_u offset=1
                            local.tee 1
                            i32.const 34
                            i32.ne
                            if  ;; label = @13
                              local.get 1
                              i32.const 123
                              i32.eq
                              br_if 1 (;@12;)
                              local.get 15
                              i64.const -9223371993905102841
                              i64.store align=4
                              br 5 (;@8;)
                            end
                            local.get 14
                            i32.const 8
                            i32.add
                            local.get 6
                            call 38
                            block  ;; label = @13
                              local.get 14
                              i32.load offset=8
                              local.tee 8
                              i32.const -2147483627
                              i32.eq
                              if  ;; label = @14
                                i32.const -2147483634
                                local.set 8
                                br 1 (;@13;)
                              end
                              local.get 14
                              i32.const 30
                              i32.add
                              local.get 14
                              i32.const 15
                              i32.add
                              i32.load8_u
                              local.tee 7
                              i32.store8
                              local.get 14
                              local.get 14
                              i32.load16_u offset=13 align=1
                              local.tee 3
                              i32.store16 offset=28
                              local.get 14
                              i32.load offset=16
                              local.set 1
                              local.get 15
                              local.get 14
                              i32.load8_u offset=12
                              i32.store8 offset=8
                              local.get 15
                              local.get 3
                              i32.store16 offset=9 align=1
                              local.get 15
                              i32.const 11
                              i32.add
                              local.get 7
                              i32.store8
                              local.get 15
                              local.get 1
                              i32.store offset=12
                            end
                            local.get 15
                            i32.const 7
                            i32.store
                            local.get 15
                            local.get 8
                            i32.store offset=4
                            br 4 (;@8;)
                          end
                          local.get 6
                          i32.load8_u offset=12
                          local.tee 1
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 6
                          local.get 1
                          i32.const 1
                          i32.sub
                          local.tee 1
                          i32.store8 offset=12
                          local.get 1
                          i32.const 255
                          i32.and
                          br_if 2 (;@9;)
                          i32.const -2147483628
                          local.set 1
                        end
                        local.get 15
                        i32.const 7
                        i32.store
                        local.get 15
                        local.get 1
                        i32.store offset=4
                        br 2 (;@8;)
                      end
                      i32.const 1048864
                      i32.const 33
                      i32.const 1048956
                      call 336
                      unreachable
                    end
                    local.get 6
                    call 278
                    local.get 14
                    i32.const 8
                    i32.add
                    local.set 13
                    global.get 0
                    i32.const 96
                    i32.sub
                    local.tee 4
                    global.set 0
                    local.get 4
                    i32.const 76
                    i32.add
                    local.tee 3
                    local.get 6
                    call 38
                    local.get 4
                    i32.load8_u offset=80
                    local.set 1
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block (result i32)  ;; label = @16
                                    block  ;; label = @17
                                      block (result i32)  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      local.get 4
                                                      i32.load offset=76
                                                      local.tee 12
                                                      i32.const -2147483627
                                                      i32.eq
                                                      if  ;; label = @26
                                                        local.get 3
                                                        local.get 6
                                                        call 283
                                                        local.get 4
                                                        i32.load offset=76
                                                        local.tee 12
                                                        i32.const -2147483627
                                                        i32.ne
                                                        if  ;; label = @27
                                                          local.get 4
                                                          i32.const 42
                                                          i32.add
                                                          local.get 4
                                                          i32.const 83
                                                          i32.add
                                                          i32.load8_u
                                                          i32.store8
                                                          local.get 4
                                                          local.get 4
                                                          i32.load16_u offset=81 align=1
                                                          i32.store16 offset=40
                                                          local.get 4
                                                          i32.load8_u offset=80
                                                          local.set 1
                                                          br 2 (;@25;)
                                                        end
                                                        local.get 1
                                                        i32.const 1
                                                        i32.sub
                                                        br_table 3 (;@23;) 4 (;@22;) 5 (;@21;) 6 (;@20;) 2 (;@24;)
                                                      end
                                                      local.get 4
                                                      i32.const 42
                                                      i32.add
                                                      local.get 4
                                                      i32.const 83
                                                      i32.add
                                                      i32.load8_u
                                                      i32.store8
                                                      local.get 4
                                                      local.get 4
                                                      i32.load16_u offset=81 align=1
                                                      i32.store16 offset=40
                                                    end
                                                    local.get 4
                                                    i32.load offset=84
                                                    local.set 3
                                                    local.get 13
                                                    local.get 1
                                                    i32.store8 offset=8
                                                    local.get 13
                                                    local.get 12
                                                    i32.store offset=4
                                                    local.get 13
                                                    local.get 4
                                                    i32.load16_u offset=40
                                                    i32.store16 offset=9 align=1
                                                    local.get 13
                                                    local.get 3
                                                    i32.store offset=12
                                                    local.get 13
                                                    i32.const 7
                                                    i32.store
                                                    local.get 13
                                                    i32.const 11
                                                    i32.add
                                                    local.get 4
                                                    i32.const 42
                                                    i32.add
                                                    i32.load8_u
                                                    i32.store8
                                                    br 15 (;@9;)
                                                  end
                                                  local.get 4
                                                  i32.const 76
                                                  i32.add
                                                  local.set 3
                                                  global.get 0
                                                  i32.const -64
                                                  i32.add
                                                  local.tee 7
                                                  global.set 0
                                                  local.get 7
                                                  i32.const 8
                                                  i32.add
                                                  local.get 6
                                                  call 285
                                                  block  ;; label = @24
                                                    local.get 7
                                                    i32.load8_u offset=8
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 3
                                                      i64.const -9223372019674906617
                                                      i64.store align=4
                                                      br 1 (;@24;)
                                                    end
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        local.get 7
                                                        i32.load8_u offset=9
                                                        i32.const 123
                                                        i32.eq
                                                        if  ;; label = @27
                                                          local.get 6
                                                          i32.load8_u offset=12
                                                          local.tee 1
                                                          i32.eqz
                                                          br_if 1 (;@26;)
                                                          local.get 6
                                                          local.get 1
                                                          i32.const 1
                                                          i32.sub
                                                          local.tee 1
                                                          i32.store8 offset=12
                                                          local.get 1
                                                          i32.const 255
                                                          i32.and
                                                          i32.eqz
                                                          if  ;; label = @28
                                                            local.get 3
                                                            i64.const -9223371950955429881
                                                            i64.store align=4
                                                            br 4 (;@24;)
                                                          end
                                                          local.get 6
                                                          call 278
                                                          local.get 7
                                                          local.get 6
                                                          call 285
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              local.get 7
                                                              i32.load8_u
                                                              i32.eqz
                                                              if  ;; label = @30
                                                                i32.const -2147483646
                                                                local.set 12
                                                                br 1 (;@29;)
                                                              end
                                                              local.get 7
                                                              i32.load8_u offset=1
                                                              local.tee 1
                                                              i32.const 125
                                                              i32.eq
                                                              br_if 1 (;@28;)
                                                              local.get 1
                                                              i32.const 34
                                                              i32.ne
                                                              if  ;; label = @30
                                                                i32.const -2147483632
                                                                local.set 12
                                                                br 1 (;@29;)
                                                              end
                                                              local.get 7
                                                              i32.const 16
                                                              i32.add
                                                              local.get 6
                                                              call 28
                                                              local.get 7
                                                              i32.load offset=16
                                                              local.tee 12
                                                              i32.const -2147483627
                                                              i32.eq
                                                              br_if 1 (;@28;)
                                                              local.get 7
                                                              i64.load offset=20 align=4
                                                              local.set 31
                                                            end
                                                            local.get 6
                                                            i32.load8_u offset=12
                                                            i32.const 1
                                                            i32.add
                                                            local.tee 1
                                                            i32.const 255
                                                            i32.and
                                                            local.get 1
                                                            i32.ne
                                                            br_if 3 (;@25;)
                                                            local.get 6
                                                            local.get 1
                                                            i32.store8 offset=12
                                                            local.get 3
                                                            local.get 31
                                                            i64.store offset=8 align=4
                                                            local.get 3
                                                            local.get 12
                                                            i32.store offset=4
                                                            local.get 3
                                                            i32.const 7
                                                            i32.store
                                                            br 4 (;@24;)
                                                          end
                                                          local.get 6
                                                          i32.load8_u offset=12
                                                          i32.const 1
                                                          i32.add
                                                          local.tee 1
                                                          i32.const 255
                                                          i32.and
                                                          local.get 1
                                                          i32.ne
                                                          br_if 2 (;@25;)
                                                          local.get 6
                                                          local.get 1
                                                          i32.store8 offset=12
                                                          local.get 7
                                                          i32.const 2
                                                          i32.store offset=16
                                                          local.get 7
                                                          i32.const 36
                                                          i32.add
                                                          local.get 6
                                                          call 281
                                                          local.get 7
                                                          i32.load offset=36
                                                          i32.const -2147483627
                                                          i32.eq
                                                          if  ;; label = @28
                                                            local.get 3
                                                            local.get 7
                                                            i64.load offset=16 align=4
                                                            i64.store align=4
                                                            local.get 3
                                                            i32.const 16
                                                            i32.add
                                                            local.get 7
                                                            i32.const 32
                                                            i32.add
                                                            i32.load
                                                            i32.store
                                                            local.get 3
                                                            i32.const 8
                                                            i32.add
                                                            local.get 7
                                                            i32.const 24
                                                            i32.add
                                                            i64.load align=4
                                                            i64.store align=4
                                                            br 4 (;@24;)
                                                          end
                                                          local.get 7
                                                          i32.const 56
                                                          i32.add
                                                          local.get 7
                                                          i32.const 44
                                                          i32.add
                                                          i32.load
                                                          local.tee 1
                                                          i32.store
                                                          local.get 7
                                                          local.get 7
                                                          i64.load offset=36 align=4
                                                          local.tee 30
                                                          i64.store offset=48
                                                          local.get 3
                                                          i32.const 12
                                                          i32.add
                                                          local.get 1
                                                          i32.store
                                                          local.get 3
                                                          local.get 30
                                                          i64.store offset=4 align=4
                                                          local.get 3
                                                          i32.const 7
                                                          i32.store
                                                          local.get 7
                                                          i32.const 16
                                                          i32.add
                                                          call 18
                                                          br 3 (;@24;)
                                                        end
                                                        local.get 3
                                                        i64.const -9223371976725233657
                                                        i64.store align=4
                                                        br 2 (;@24;)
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
                                                  local.get 7
                                                  i32.const -64
                                                  i32.sub
                                                  global.set 0
                                                  local.get 4
                                                  i32.const 72
                                                  i32.add
                                                  local.tee 3
                                                  local.get 4
                                                  i32.const 88
                                                  i32.add
                                                  i32.load
                                                  i32.store
                                                  local.get 4
                                                  local.get 4
                                                  i64.load offset=80 align=4
                                                  i64.store offset=64
                                                  local.get 4
                                                  i32.load offset=76
                                                  local.tee 1
                                                  i32.const 7
                                                  i32.eq
                                                  br_if 8 (;@15;)
                                                  local.get 4
                                                  i32.const 56
                                                  i32.add
                                                  local.get 3
                                                  i32.load
                                                  i32.store
                                                  local.get 4
                                                  local.get 4
                                                  i64.load offset=64
                                                  i64.store offset=48 align=4
                                                  local.get 4
                                                  local.get 4
                                                  i32.load offset=92
                                                  i32.store offset=60
                                                  local.get 4
                                                  local.get 1
                                                  i32.store offset=44
                                                  local.get 4
                                                  i32.const 8
                                                  i32.add
                                                  local.get 6
                                                  call 285
                                                  local.get 4
                                                  i32.load8_u offset=8
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 13
                                                    i64.const -9223372019674906617
                                                    i64.store align=4
                                                    local.get 4
                                                    i32.const 44
                                                    i32.add
                                                    call 18
                                                    br 15 (;@9;)
                                                  end
                                                  local.get 4
                                                  i32.load8_u offset=9
                                                  i32.const 125
                                                  i32.eq
                                                  if  ;; label = @24
                                                    local.get 6
                                                    call 278
                                                    local.get 13
                                                    i32.const 16
                                                    i32.add
                                                    local.get 4
                                                    i32.const 60
                                                    i32.add
                                                    i32.load
                                                    i32.store
                                                    local.get 13
                                                    i32.const 8
                                                    i32.add
                                                    local.get 4
                                                    i32.const 52
                                                    i32.add
                                                    i64.load align=4
                                                    i64.store align=4
                                                    local.get 13
                                                    local.get 4
                                                    i64.load offset=44 align=4
                                                    i64.store align=4
                                                    br 15 (;@9;)
                                                  end
                                                  local.get 13
                                                  i64.const -9223371989610135545
                                                  i64.store align=4
                                                  local.get 4
                                                  i32.const 44
                                                  i32.add
                                                  call 18
                                                  br 14 (;@9;)
                                                end
                                                local.get 4
                                                i32.const 76
                                                i32.add
                                                local.get 6
                                                call 31
                                                local.get 4
                                                i32.load offset=88
                                                local.set 7
                                                local.get 4
                                                i32.load offset=84
                                                local.set 8
                                                local.get 4
                                                i32.load offset=80
                                                local.set 3
                                                i32.const 7
                                                local.tee 12
                                                local.get 4
                                                i32.load offset=76
                                                br_if 4 (;@18;)
                                                drop
                                                local.get 4
                                                i32.const 16
                                                i32.add
                                                local.get 6
                                                call 285
                                                local.get 4
                                                i32.load8_u offset=16
                                                i32.eqz
                                                if  ;; label = @23
                                                  i32.const -2147483644
                                                  local.set 1
                                                  local.get 3
                                                  i32.eqz
                                                  br_if 13 (;@10;)
                                                  br 12 (;@11;)
                                                end
                                                local.get 4
                                                i32.load8_u offset=17
                                                i32.const 125
                                                i32.eq
                                                br_if 3 (;@19;)
                                                i32.const -2147483637
                                                local.set 1
                                                local.get 3
                                                br_if 11 (;@11;)
                                                br 12 (;@10;)
                                              end
                                              local.get 4
                                              i32.const 76
                                              i32.add
                                              local.set 12
                                              global.get 0
                                              i32.const 32
                                              i32.sub
                                              local.tee 9
                                              global.set 0
                                              local.get 9
                                              i32.const 16
                                              i32.add
                                              local.get 6
                                              call 26
                                              local.get 9
                                              i32.load offset=28
                                              local.set 11
                                              local.get 9
                                              i32.load offset=24
                                              local.set 3
                                              local.get 9
                                              i32.load offset=20
                                              local.set 8
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 9
                                                  i32.load offset=16
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 9
                                                    i32.const 8
                                                    i32.add
                                                    local.get 6
                                                    call 285
                                                    local.get 9
                                                    i32.load8_u offset=8
                                                    br_if 1 (;@23;)
                                                    local.get 12
                                                    i64.const -9223372019674906623
                                                    i64.store align=4
                                                    local.get 11
                                                    if  ;; label = @25
                                                      local.get 3
                                                      local.set 1
                                                      loop  ;; label = @26
                                                        local.get 1
                                                        i32.load
                                                        local.tee 7
                                                        if  ;; label = @27
                                                          local.get 1
                                                          i32.const 4
                                                          i32.add
                                                          i32.load
                                                          local.get 7
                                                          i32.const 1
                                                          call 169
                                                        end
                                                        local.get 1
                                                        i32.const 12
                                                        i32.add
                                                        local.set 1
                                                        local.get 11
                                                        i32.const 1
                                                        i32.sub
                                                        local.tee 11
                                                        br_if 0 (;@26;)
                                                      end
                                                    end
                                                    local.get 8
                                                    i32.eqz
                                                    br_if 2 (;@22;)
                                                    local.get 3
                                                    local.get 8
                                                    i32.const 12
                                                    i32.mul
                                                    i32.const 4
                                                    call 169
                                                    br 2 (;@22;)
                                                  end
                                                  local.get 12
                                                  local.get 11
                                                  i32.store offset=12
                                                  local.get 12
                                                  local.get 3
                                                  i32.store offset=8
                                                  local.get 12
                                                  local.get 8
                                                  i32.store offset=4
                                                  local.get 12
                                                  i32.const 1
                                                  i32.store
                                                  br 1 (;@22;)
                                                end
                                                local.get 9
                                                i32.load8_u offset=9
                                                i32.const 125
                                                i32.ne
                                                if  ;; label = @23
                                                  local.get 12
                                                  i32.const -2147483637
                                                  i32.store offset=4
                                                  local.get 11
                                                  if  ;; label = @24
                                                    local.get 3
                                                    local.set 1
                                                    loop  ;; label = @25
                                                      local.get 1
                                                      i32.load
                                                      local.tee 7
                                                      if  ;; label = @26
                                                        local.get 1
                                                        i32.const 4
                                                        i32.add
                                                        i32.load
                                                        local.get 7
                                                        i32.const 1
                                                        call 169
                                                      end
                                                      local.get 1
                                                      i32.const 12
                                                      i32.add
                                                      local.set 1
                                                      local.get 11
                                                      i32.const 1
                                                      i32.sub
                                                      local.tee 11
                                                      br_if 0 (;@25;)
                                                    end
                                                  end
                                                  local.get 8
                                                  if  ;; label = @24
                                                    local.get 3
                                                    local.get 8
                                                    i32.const 12
                                                    i32.mul
                                                    i32.const 4
                                                    call 169
                                                  end
                                                  local.get 12
                                                  i32.const 1
                                                  i32.store
                                                  br 1 (;@22;)
                                                end
                                                local.get 6
                                                call 278
                                                local.get 12
                                                local.get 11
                                                i32.store offset=12
                                                local.get 12
                                                local.get 3
                                                i32.store offset=8
                                                local.get 12
                                                local.get 8
                                                i32.store offset=4
                                                local.get 12
                                                i32.const 0
                                                i32.store
                                              end
                                              local.get 9
                                              i32.const 32
                                              i32.add
                                              global.set 0
                                              local.get 13
                                              local.get 4
                                              i64.load offset=80 align=4
                                              i64.store offset=4 align=4
                                              local.get 13
                                              i32.const 12
                                              i32.add
                                              local.get 4
                                              i32.const 88
                                              i32.add
                                              i32.load
                                              i32.store
                                              local.get 13
                                              i32.const 7
                                              i32.const 4
                                              local.get 4
                                              i32.load offset=76
                                              select
                                              i32.store
                                              br 12 (;@9;)
                                            end
                                            local.get 4
                                            i32.const 76
                                            i32.add
                                            local.set 16
                                            i32.const 0
                                            local.set 1
                                            global.get 0
                                            i32.const 96
                                            i32.sub
                                            local.tee 5
                                            global.set 0
                                            local.get 5
                                            i32.const 40
                                            i32.add
                                            local.get 6
                                            call 285
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 5
                                                  i32.load8_u offset=40
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 16
                                                    i64.const -9223372019674906617
                                                    i64.store align=4
                                                    br 1 (;@23;)
                                                  end
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  local.get 5
                                                                  i32.load8_u offset=41
                                                                  i32.const 123
                                                                  i32.eq
                                                                  if  ;; label = @32
                                                                    local.get 6
                                                                    i32.load8_u offset=12
                                                                    local.tee 3
                                                                    if  ;; label = @33
                                                                      local.get 6
                                                                      local.get 3
                                                                      i32.const 1
                                                                      i32.sub
                                                                      local.tee 3
                                                                      i32.store8 offset=12
                                                                      local.get 3
                                                                      i32.const 255
                                                                      i32.and
                                                                      i32.eqz
                                                                      if  ;; label = @34
                                                                        local.get 16
                                                                        i64.const -9223371950955429881
                                                                        i64.store align=4
                                                                        br 11 (;@23;)
                                                                      end
                                                                      local.get 6
                                                                      call 278
                                                                      local.get 5
                                                                      i32.const 1
                                                                      i32.store8 offset=72
                                                                      local.get 5
                                                                      local.get 6
                                                                      i32.store offset=68
                                                                      local.get 5
                                                                      i32.const 32
                                                                      i32.add
                                                                      local.get 6
                                                                      call 285
                                                                      local.get 5
                                                                      i32.load8_u offset=32
                                                                      i32.eqz
                                                                      if  ;; label = @34
                                                                        i32.const -2147483647
                                                                        local.set 9
                                                                        i32.const -2147483646
                                                                        local.set 12
                                                                        br 9 (;@25;)
                                                                      end
                                                                      local.get 5
                                                                      i32.load8_u offset=33
                                                                      local.tee 3
                                                                      i32.const 125
                                                                      i32.eq
                                                                      if  ;; label = @34
                                                                        i32.const -2147483647
                                                                        local.set 9
                                                                        i32.const 2
                                                                        local.set 1
                                                                        br 6 (;@28;)
                                                                      end
                                                                      local.get 5
                                                                      i32.const 0
                                                                      i32.store8 offset=72
                                                                      local.get 3
                                                                      i32.const 34
                                                                      i32.ne
                                                                      if  ;; label = @34
                                                                        i32.const -2147483647
                                                                        local.set 9
                                                                        i32.const -2147483632
                                                                        local.set 12
                                                                        br 9 (;@25;)
                                                                      end
                                                                      local.get 5
                                                                      i32.const 48
                                                                      i32.add
                                                                      local.get 6
                                                                      call 21
                                                                      local.get 5
                                                                      i32.load8_u offset=52
                                                                      local.set 3
                                                                      local.get 5
                                                                      i32.load offset=48
                                                                      local.tee 12
                                                                      i32.const -2147483627
                                                                      i32.ne
                                                                      if  ;; label = @34
                                                                        i32.const -2147483647
                                                                        local.set 9
                                                                        br 5 (;@29;)
                                                                      end
                                                                      block (result i32)  ;; label = @34
                                                                        local.get 3
                                                                        if  ;; label = @35
                                                                          local.get 5
                                                                          i32.const 48
                                                                          i32.add
                                                                          local.get 5
                                                                          i32.const 68
                                                                          i32.add
                                                                          call 60
                                                                          local.get 5
                                                                          i32.load offset=56
                                                                          local.set 8
                                                                          i32.const -2147483647
                                                                          local.set 9
                                                                          local.get 5
                                                                          i32.load offset=52
                                                                          local.tee 1
                                                                          local.get 5
                                                                          i32.load offset=48
                                                                          local.tee 12
                                                                          i32.const -2147483627
                                                                          i32.eq
                                                                          br_if 1 (;@34;)
                                                                          drop
                                                                          br 4 (;@31;)
                                                                        end
                                                                        local.get 5
                                                                        i32.const 48
                                                                        i32.add
                                                                        local.get 5
                                                                        i32.const 68
                                                                        i32.add
                                                                        call 59
                                                                        local.get 5
                                                                        i32.load offset=60
                                                                        local.set 7
                                                                        local.get 5
                                                                        i32.load offset=56
                                                                        local.set 11
                                                                        local.get 5
                                                                        i32.load offset=52
                                                                        local.set 9
                                                                        local.get 5
                                                                        i32.load offset=48
                                                                        br_if 4 (;@30;)
                                                                        i32.const 2
                                                                      end
                                                                      local.set 1
                                                                      local.get 5
                                                                      i32.const 24
                                                                      i32.add
                                                                      local.get 6
                                                                      call 285
                                                                      local.get 5
                                                                      i32.load8_u offset=24
                                                                      i32.eqz
                                                                      br_if 7 (;@26;)
                                                                      local.get 5
                                                                      i32.load8_u offset=25
                                                                      local.set 12
                                                                      loop  ;; label = @34
                                                                        local.get 12
                                                                        i32.const 255
                                                                        i32.and
                                                                        local.tee 18
                                                                        i32.const 44
                                                                        i32.ne
                                                                        if  ;; label = @35
                                                                          i32.const -2147483639
                                                                          local.set 12
                                                                          local.get 18
                                                                          i32.const 125
                                                                          i32.ne
                                                                          br_if 8 (;@27;)
                                                                          local.get 7
                                                                          i64.extend_i32_u
                                                                          i64.const 32
                                                                          i64.shl
                                                                          local.set 31
                                                                          local.get 11
                                                                          i64.extend_i32_u
                                                                          local.set 30
                                                                          br 7 (;@28;)
                                                                        end
                                                                        local.get 6
                                                                        call 278
                                                                        local.get 5
                                                                        i32.const 16
                                                                        i32.add
                                                                        local.get 6
                                                                        call 285
                                                                        local.get 5
                                                                        i32.load8_u offset=16
                                                                        i32.eqz
                                                                        if  ;; label = @35
                                                                          i32.const -2147483644
                                                                          local.set 12
                                                                          local.get 3
                                                                          local.set 1
                                                                          br 10 (;@25;)
                                                                        end
                                                                        local.get 5
                                                                        i32.load8_u offset=17
                                                                        local.tee 18
                                                                        i32.const 34
                                                                        i32.ne
                                                                        if  ;; label = @35
                                                                          i32.const -2147483629
                                                                          local.set 12
                                                                          local.get 18
                                                                          i32.const 125
                                                                          i32.eq
                                                                          br_if 8 (;@27;)
                                                                          local.get 3
                                                                          local.set 1
                                                                          i32.const -2147483632
                                                                          local.set 12
                                                                          br 10 (;@25;)
                                                                        end
                                                                        local.get 5
                                                                        i32.const 48
                                                                        i32.add
                                                                        local.tee 29
                                                                        local.get 6
                                                                        call 21
                                                                        local.get 5
                                                                        i32.load8_u offset=52
                                                                        local.set 3
                                                                        local.get 5
                                                                        i32.load offset=48
                                                                        local.tee 12
                                                                        i32.const -2147483627
                                                                        i32.ne
                                                                        br_if 5 (;@29;)
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            block  ;; label = @37
                                                                              block (result i32)  ;; label = @38
                                                                                local.get 3
                                                                                if  ;; label = @39
                                                                                  local.get 1
                                                                                  i32.const 2
                                                                                  i32.eq
                                                                                  br_if 3 (;@36;)
                                                                                  local.get 29
                                                                                  i32.const 1048716
                                                                                  i32.const 5
                                                                                  call 75
                                                                                  local.get 5
                                                                                  i32.load offset=52
                                                                                  local.tee 1
                                                                                  i32.const 8
                                                                                  i32.shr_u
                                                                                  br 1 (;@38;)
                                                                                end
                                                                                local.get 9
                                                                                i32.const -2147483647
                                                                                i32.eq
                                                                                br_if 1 (;@37;)
                                                                                local.get 5
                                                                                i32.const 48
                                                                                i32.add
                                                                                i32.const 1048705
                                                                                i32.const 11
                                                                                call 75
                                                                                local.get 5
                                                                                i32.load offset=52
                                                                                local.tee 1
                                                                                i32.const 8
                                                                                i32.shr_u
                                                                              end
                                                                              local.set 18
                                                                              local.get 5
                                                                              i32.load offset=56
                                                                              local.set 8
                                                                              local.get 5
                                                                              i32.load offset=48
                                                                              local.set 12
                                                                              br 12 (;@25;)
                                                                            end
                                                                            local.get 5
                                                                            i32.const 48
                                                                            i32.add
                                                                            local.get 5
                                                                            i32.const 68
                                                                            i32.add
                                                                            call 59
                                                                            local.get 5
                                                                            i32.load offset=60
                                                                            local.set 7
                                                                            local.get 5
                                                                            i32.load offset=56
                                                                            local.set 11
                                                                            local.get 5
                                                                            i32.load offset=52
                                                                            local.set 9
                                                                            local.get 5
                                                                            i32.load offset=48
                                                                            i32.eqz
                                                                            br_if 1 (;@35;)
                                                                            br 6 (;@30;)
                                                                          end
                                                                          local.get 5
                                                                          i32.const 48
                                                                          i32.add
                                                                          local.get 5
                                                                          i32.const 68
                                                                          i32.add
                                                                          call 60
                                                                          local.get 5
                                                                          i32.load offset=56
                                                                          local.set 8
                                                                          local.get 5
                                                                          i32.load offset=52
                                                                          local.set 1
                                                                          local.get 5
                                                                          i32.load offset=48
                                                                          local.tee 12
                                                                          i32.const -2147483627
                                                                          i32.ne
                                                                          br_if 4 (;@31;)
                                                                        end
                                                                        local.get 5
                                                                        i32.const 8
                                                                        i32.add
                                                                        local.get 6
                                                                        call 285
                                                                        local.get 5
                                                                        i32.load8_u offset=9
                                                                        local.set 12
                                                                        local.get 5
                                                                        i32.load8_u offset=8
                                                                        br_if 0 (;@34;)
                                                                      end
                                                                      br 7 (;@26;)
                                                                    end
                                                                    i32.const 1048864
                                                                    i32.const 33
                                                                    i32.const 1048836
                                                                    call 336
                                                                    unreachable
                                                                  end
                                                                  local.get 16
                                                                  i64.const -9223371976725233657
                                                                  i64.store align=4
                                                                  br 8 (;@23;)
                                                                end
                                                                local.get 1
                                                                i32.const 8
                                                                i32.shr_u
                                                                local.set 18
                                                                br 5 (;@25;)
                                                              end
                                                              local.get 11
                                                              i32.const 8
                                                              i32.shr_u
                                                              local.set 18
                                                              br 5 (;@24;)
                                                            end
                                                            local.get 3
                                                            local.set 1
                                                            local.get 5
                                                            i32.load16_u offset=53 align=1
                                                            local.get 5
                                                            i32.const 55
                                                            i32.add
                                                            i32.load8_u
                                                            i32.const 16
                                                            i32.shl
                                                            i32.or
                                                            local.set 18
                                                            local.get 5
                                                            i32.load offset=56
                                                            local.set 8
                                                            br 3 (;@25;)
                                                          end
                                                          local.get 6
                                                          i32.load8_u offset=12
                                                          i32.const 1
                                                          i32.add
                                                          local.tee 3
                                                          i32.const 255
                                                          i32.and
                                                          local.get 3
                                                          i32.ne
                                                          br_if 5 (;@22;)
                                                          local.get 6
                                                          local.get 3
                                                          i32.store8 offset=12
                                                          local.get 5
                                                          local.get 31
                                                          i64.const 32
                                                          i64.shr_u
                                                          i64.store32 offset=64
                                                          local.get 5
                                                          local.get 30
                                                          local.get 31
                                                          i64.or
                                                          i64.store32 offset=60
                                                          local.get 5
                                                          i32.const -2147483648
                                                          local.get 9
                                                          local.get 9
                                                          i32.const -2147483647
                                                          i32.eq
                                                          select
                                                          i32.store offset=56
                                                          local.get 5
                                                          local.get 8
                                                          i32.store offset=52
                                                          local.get 5
                                                          local.get 1
                                                          i32.const 0
                                                          local.get 1
                                                          i32.const 2
                                                          i32.ne
                                                          select
                                                          i32.store offset=48
                                                          local.get 5
                                                          i32.const 68
                                                          i32.add
                                                          local.get 6
                                                          call 281
                                                          local.get 5
                                                          i32.load offset=68
                                                          i32.const -2147483627
                                                          i32.eq
                                                          if  ;; label = @28
                                                            local.get 16
                                                            local.get 5
                                                            i64.load offset=48 align=4
                                                            i64.store align=4
                                                            local.get 16
                                                            i32.const 16
                                                            i32.add
                                                            local.get 5
                                                            i32.const -64
                                                            i32.sub
                                                            i32.load
                                                            i32.store
                                                            local.get 16
                                                            i32.const 8
                                                            i32.add
                                                            local.get 5
                                                            i32.const 56
                                                            i32.add
                                                            i64.load align=4
                                                            i64.store align=4
                                                            br 5 (;@23;)
                                                          end
                                                          local.get 5
                                                          i32.const 88
                                                          i32.add
                                                          local.get 5
                                                          i32.const 76
                                                          i32.add
                                                          i32.load
                                                          local.tee 1
                                                          i32.store
                                                          local.get 5
                                                          local.get 5
                                                          i64.load offset=68 align=4
                                                          local.tee 30
                                                          i64.store offset=80
                                                          local.get 16
                                                          i32.const 12
                                                          i32.add
                                                          local.get 1
                                                          i32.store
                                                          local.get 16
                                                          local.get 30
                                                          i64.store offset=4 align=4
                                                          local.get 16
                                                          i32.const 7
                                                          i32.store
                                                          local.get 5
                                                          i32.const 48
                                                          i32.add
                                                          call 18
                                                          br 4 (;@23;)
                                                        end
                                                        local.get 3
                                                        local.set 1
                                                        br 1 (;@25;)
                                                      end
                                                      local.get 3
                                                      local.set 1
                                                      i32.const -2147483646
                                                      local.set 12
                                                    end
                                                    local.get 9
                                                    i32.eqz
                                                    local.get 9
                                                    i32.const -2147483646
                                                    i32.lt_s
                                                    i32.or
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 11
                                                      local.get 9
                                                      i32.const 1
                                                      call 169
                                                    end
                                                    local.get 12
                                                    local.set 9
                                                    local.get 8
                                                    local.set 7
                                                    local.get 1
                                                    local.set 11
                                                  end
                                                  local.get 6
                                                  i32.load8_u offset=12
                                                  i32.const 1
                                                  i32.add
                                                  local.tee 1
                                                  i32.const 255
                                                  i32.and
                                                  local.get 1
                                                  i32.ne
                                                  br_if 1 (;@22;)
                                                  local.get 6
                                                  local.get 1
                                                  i32.store8 offset=12
                                                  local.get 16
                                                  local.get 7
                                                  i32.store offset=12
                                                  local.get 16
                                                  local.get 11
                                                  i32.const 255
                                                  i32.and
                                                  local.get 18
                                                  i32.const 8
                                                  i32.shl
                                                  i32.or
                                                  i32.store offset=8
                                                  local.get 16
                                                  local.get 9
                                                  i32.store offset=4
                                                  local.get 16
                                                  i32.const 7
                                                  i32.store
                                                end
                                                local.get 5
                                                i32.const 96
                                                i32.add
                                                global.set 0
                                                br 1 (;@21;)
                                              end
                                              i32.const 1048912
                                              i32.const 28
                                              i32.const 1048836
                                              call 336
                                              unreachable
                                            end
                                            local.get 4
                                            i32.const 72
                                            i32.add
                                            local.tee 3
                                            local.get 4
                                            i32.const 88
                                            i32.add
                                            i32.load
                                            i32.store
                                            local.get 4
                                            local.get 4
                                            i64.load offset=80 align=4
                                            i64.store offset=64
                                            local.get 4
                                            i32.load offset=76
                                            local.tee 1
                                            i32.const 7
                                            i32.eq
                                            br_if 6 (;@14;)
                                            local.get 4
                                            i32.const 56
                                            i32.add
                                            local.get 3
                                            i32.load
                                            i32.store
                                            local.get 4
                                            local.get 4
                                            i64.load offset=64
                                            i64.store offset=48 align=4
                                            local.get 4
                                            local.get 4
                                            i32.load offset=92
                                            i32.store offset=60
                                            local.get 4
                                            local.get 1
                                            i32.store offset=44
                                            local.get 4
                                            i32.const 24
                                            i32.add
                                            local.get 6
                                            call 285
                                            local.get 4
                                            i32.load8_u offset=24
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 13
                                              i64.const -9223372019674906617
                                              i64.store align=4
                                              local.get 4
                                              i32.const 44
                                              i32.add
                                              call 18
                                              br 12 (;@9;)
                                            end
                                            local.get 4
                                            i32.load8_u offset=25
                                            i32.const 125
                                            i32.eq
                                            if  ;; label = @21
                                              local.get 6
                                              call 278
                                              local.get 13
                                              i32.const 16
                                              i32.add
                                              local.get 4
                                              i32.const 60
                                              i32.add
                                              i32.load
                                              i32.store
                                              local.get 13
                                              i32.const 8
                                              i32.add
                                              local.get 4
                                              i32.const 52
                                              i32.add
                                              i64.load align=4
                                              i64.store align=4
                                              local.get 13
                                              local.get 4
                                              i64.load offset=44 align=4
                                              i64.store align=4
                                              br 12 (;@9;)
                                            end
                                            local.get 13
                                            i64.const -9223371989610135545
                                            i64.store align=4
                                            local.get 4
                                            i32.const 44
                                            i32.add
                                            call 18
                                            br 11 (;@9;)
                                          end
                                          local.get 4
                                          i32.const 76
                                          i32.add
                                          local.get 6
                                          call 31
                                          local.get 4
                                          i32.load offset=88
                                          local.set 7
                                          local.get 4
                                          i32.load offset=84
                                          local.set 8
                                          local.get 4
                                          i32.load offset=80
                                          local.set 3
                                          i32.const 7
                                          local.tee 12
                                          local.get 4
                                          i32.load offset=76
                                          br_if 3 (;@16;)
                                          drop
                                          local.get 4
                                          i32.const 32
                                          i32.add
                                          local.get 6
                                          call 285
                                          local.get 4
                                          i32.load8_u offset=32
                                          i32.eqz
                                          if  ;; label = @20
                                            i32.const -2147483644
                                            local.set 1
                                            local.get 3
                                            i32.eqz
                                            br_if 8 (;@12;)
                                            br 7 (;@13;)
                                          end
                                          local.get 4
                                          i32.load8_u offset=33
                                          i32.const 125
                                          i32.eq
                                          br_if 2 (;@17;)
                                          i32.const -2147483637
                                          local.set 1
                                          local.get 3
                                          br_if 6 (;@13;)
                                          br 7 (;@12;)
                                        end
                                        local.get 6
                                        call 278
                                        i32.const 3
                                      end
                                      local.set 12
                                      local.get 3
                                      local.set 1
                                      br 7 (;@10;)
                                    end
                                    local.get 6
                                    call 278
                                    i32.const 6
                                  end
                                  local.set 12
                                  local.get 3
                                  local.set 1
                                  br 3 (;@12;)
                                end
                                local.get 13
                                local.get 4
                                i64.load offset=64
                                i64.store offset=4 align=4
                                local.get 13
                                i32.const 7
                                i32.store
                                local.get 13
                                i32.const 12
                                i32.add
                                local.get 3
                                i32.load
                                i32.store
                                br 5 (;@9;)
                              end
                              local.get 13
                              local.get 4
                              i64.load offset=64
                              i64.store offset=4 align=4
                              local.get 13
                              i32.const 7
                              i32.store
                              local.get 13
                              i32.const 12
                              i32.add
                              local.get 3
                              i32.load
                              i32.store
                              br 4 (;@9;)
                            end
                            local.get 8
                            local.get 3
                            i32.const 1
                            call 169
                          end
                          local.get 13
                          local.get 7
                          i32.store offset=12
                          local.get 13
                          local.get 8
                          i32.store offset=8
                          local.get 13
                          local.get 1
                          i32.store offset=4
                          local.get 13
                          local.get 12
                          i32.store
                          br 2 (;@9;)
                        end
                        local.get 8
                        local.get 3
                        i32.const 1
                        call 169
                      end
                      local.get 13
                      local.get 7
                      i32.store offset=12
                      local.get 13
                      local.get 8
                      i32.store offset=8
                      local.get 13
                      local.get 1
                      i32.store offset=4
                      local.get 13
                      local.get 12
                      i32.store
                    end
                    local.get 4
                    i32.const 96
                    i32.add
                    global.set 0
                    local.get 6
                    i32.load8_u offset=12
                    i32.const 1
                    i32.add
                    local.tee 1
                    i32.const 255
                    i32.and
                    local.get 1
                    i32.eq
                    if  ;; label = @9
                      local.get 6
                      local.get 1
                      i32.store8 offset=12
                      local.get 15
                      local.get 14
                      i64.load offset=8 align=4
                      i64.store align=4
                      local.get 15
                      i32.const 8
                      i32.add
                      local.get 14
                      i32.const 16
                      i32.add
                      i64.load align=4
                      i64.store align=4
                      local.get 15
                      i32.const 16
                      i32.add
                      local.get 14
                      i32.const 24
                      i32.add
                      i32.load
                      i32.store
                      br 1 (;@8;)
                    end
                    i32.const 1048912
                    i32.const 28
                    i32.const 1048956
                    call 336
                    unreachable
                  end
                  local.get 14
                  i32.const 32
                  i32.add
                  global.set 0
                  local.get 10
                  i32.const 120
                  i32.add
                  local.tee 1
                  local.get 10
                  i32.const 52
                  i32.add
                  i32.load
                  i32.store
                  local.get 10
                  local.get 10
                  i64.load offset=44 align=4
                  i64.store offset=112
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 10
                      i32.load offset=40
                      local.tee 8
                      i32.const 7
                      i32.ne
                      if  ;; label = @10
                        local.get 10
                        i32.const 104
                        i32.add
                        local.get 1
                        i32.load
                        i32.store
                        local.get 10
                        local.get 10
                        i64.load offset=112
                        i64.store offset=96 align=4
                        local.get 10
                        local.get 10
                        i32.load offset=56
                        local.tee 7
                        i32.store offset=108
                        local.get 10
                        local.get 8
                        i32.store offset=92
                        local.get 15
                        local.get 6
                        call 279
                        local.get 10
                        i32.load offset=40
                        i32.const -2147483627
                        i32.ne
                        if  ;; label = @11
                          local.get 10
                          i32.const 16
                          i32.add
                          local.get 10
                          i32.const 48
                          i32.add
                          i32.load
                          i32.store
                          local.get 10
                          local.get 10
                          i64.load offset=40 align=4
                          i64.store offset=8
                          local.get 10
                          i32.const 92
                          i32.add
                          call 18
                          br 2 (;@9;)
                        end
                        local.get 10
                        i32.const 16
                        i32.add
                        local.get 10
                        i32.const 96
                        i32.add
                        local.tee 3
                        i32.const 8
                        i32.add
                        i32.load
                        local.tee 1
                        i32.store
                        local.get 10
                        local.get 3
                        i64.load align=4
                        local.tee 30
                        i64.store offset=8
                        local.get 17
                        local.get 8
                        i32.store offset=4
                        local.get 17
                        local.get 30
                        i64.store offset=8
                        local.get 17
                        i32.const 16
                        i32.add
                        local.get 1
                        i32.store
                        local.get 17
                        local.get 7
                        i32.store offset=20
                        local.get 17
                        i32.const 13
                        i32.store
                        br 2 (;@8;)
                      end
                      local.get 10
                      i32.const 16
                      i32.add
                      local.get 1
                      i32.load
                      i32.store
                      local.get 10
                      local.get 10
                      i64.load offset=112
                      i64.store offset=8
                    end
                    local.get 10
                    i32.const 32
                    i32.add
                    local.get 10
                    i32.const 16
                    i32.add
                    i32.load
                    i32.store
                    local.get 10
                    local.get 10
                    i64.load offset=8
                    i64.store offset=24
                    local.get 10
                    i32.const 40
                    i32.add
                    i32.const 1050947
                    i32.const 40
                    local.get 10
                    i32.const 24
                    i32.add
                    call 154
                    local.get 17
                    i32.const 24
                    i32.add
                    local.get 10
                    i32.const -64
                    i32.sub
                    i64.load
                    i64.store
                    local.get 17
                    i32.const 16
                    i32.add
                    local.get 10
                    i32.const 56
                    i32.add
                    i64.load
                    i64.store
                    local.get 17
                    i32.const 8
                    i32.add
                    local.get 10
                    i32.const 48
                    i32.add
                    i64.load
                    i64.store
                    local.get 17
                    local.get 10
                    i64.load offset=40
                    i64.store
                  end
                  local.get 21
                  i32.load
                  local.tee 1
                  if  ;; label = @8
                    local.get 24
                    local.get 1
                    i32.const 1
                    call 169
                  end
                  local.get 10
                  i32.const 128
                  i32.add
                  global.set 0
                  local.get 2
                  i32.load offset=296
                  i32.const 13
                  i32.ne
                  br_if 2 (;@5;)
                  local.get 2
                  i32.const 256
                  i32.add
                  local.get 2
                  i32.const 316
                  i32.add
                  i32.load
                  i32.store
                  local.get 2
                  i32.const 248
                  i32.add
                  local.get 2
                  i32.const 308
                  i32.add
                  i64.load align=4
                  i64.store
                  local.get 2
                  i32.const 172
                  i32.add
                  local.get 27
                  i64.load
                  i64.store align=4
                  local.get 2
                  i32.const 180
                  i32.add
                  local.get 25
                  i32.load
                  i32.store
                  local.get 2
                  local.get 2
                  i64.load offset=300 align=4
                  i64.store offset=240
                  local.get 2
                  local.get 22
                  i32.store offset=160
                  local.get 2
                  local.get 2
                  i64.load offset=64
                  i64.store offset=164 align=4
                  local.get 2
                  i32.const 1051976
                  i32.store offset=236
                  local.get 2
                  i32.const 1051932
                  i32.store offset=228
                  local.get 2
                  i32.const 1051896
                  i32.store offset=220
                  local.get 2
                  local.get 33
                  i64.store offset=208
                  local.get 2
                  local.get 23
                  i32.store offset=204
                  local.get 2
                  local.get 20
                  i32.store offset=200
                  local.get 2
                  local.get 32
                  i64.store offset=192
                  local.get 2
                  local.get 0
                  i32.store offset=188
                  local.get 2
                  local.get 19
                  i32.store offset=184
                  local.get 2
                  local.get 2
                  i32.const 335
                  i32.add
                  local.tee 0
                  i32.store offset=232
                  local.get 2
                  local.get 0
                  i32.store offset=224
                  local.get 2
                  local.get 0
                  i32.store offset=216
                  local.get 2
                  i32.const 120
                  i32.add
                  i32.const 1051260
                  local.get 2
                  i32.const 216
                  i32.add
                  local.get 21
                  local.get 2
                  i32.const 240
                  i32.add
                  i32.const 1051704
                  i32.load
                  call_indirect (type 6)
                  local.get 2
                  i32.load8_u offset=120
                  i32.const 16
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 2
                  i32.const 20
                  i32.add
                  local.get 2
                  i32.const 132
                  i32.add
                  i32.load
                  i32.store
                  local.get 2
                  local.get 2
                  i64.load offset=124 align=4
                  i64.store offset=12 align=4
                  local.get 2
                  i32.const 0
                  i32.store offset=8
                  br 3 (;@4;)
                end
                local.get 2
                i32.const 128
                i32.add
                local.get 2
                i32.const 308
                i32.add
                i64.load align=4
                i64.store
                local.get 2
                local.get 2
                i64.load offset=300 align=4
                i64.store offset=120
                local.get 2
                local.get 32
                i64.store offset=144
                local.get 2
                local.get 0
                i32.store offset=140
                local.get 2
                local.get 19
                i32.store offset=136
                local.get 2
                i32.const 0
                i32.store offset=288
                local.get 2
                i64.const 4294967296
                i64.store offset=280 align=4
                local.get 2
                i32.const 3
                i32.store8 offset=192
                local.get 2
                i32.const 32
                i32.store offset=176
                local.get 2
                i32.const 0
                i32.store offset=188
                local.get 2
                i32.const 1052092
                i32.store offset=184
                local.get 2
                i32.const 0
                i32.store offset=168
                local.get 2
                i32.const 0
                i32.store offset=160
                local.get 2
                local.get 2
                i32.const 280
                i32.add
                i32.store offset=180
                local.get 2
                i32.const 120
                i32.add
                local.get 2
                i32.const 160
                i32.add
                call 228
                br_if 4 (;@2;)
                local.get 2
                i32.const 20
                i32.add
                local.get 2
                i32.const 288
                i32.add
                i32.load
                i32.store
                local.get 2
                local.get 2
                i64.load offset=280 align=4
                i64.store offset=12 align=4
                local.get 2
                i32.const 1
                i32.store offset=8
                i32.const 4
                local.set 0
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=120
                    local.tee 1
                    i32.const 10
                    i32.gt_u
                    br_if 0 (;@8;)
                    i32.const 1
                    local.get 1
                    i32.shl
                    local.tee 1
                    i32.const 19
                    i32.and
                    br_if 1 (;@7;)
                    local.get 1
                    i32.const 1792
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 16
                    local.set 0
                    local.get 2
                    i32.load offset=124
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load offset=128
                    local.get 1
                    i32.const 1
                    call 169
                  end
                  local.get 2
                  i32.const 120
                  i32.add
                  local.get 0
                  i32.add
                  local.tee 1
                  i32.load
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load offset=4
                  local.get 0
                  i32.const 1
                  call 169
                end
                local.get 2
                i32.load offset=52
                local.tee 0
                i32.eqz
                br_if 2 (;@4;)
                local.get 2
                i32.load offset=56
                local.get 0
                i32.const 1
                call 169
                br 2 (;@4;)
              end
              local.get 2
              i32.const 192
              i32.add
              local.get 2
              i32.const 152
              i32.add
              i64.load
              i64.store
              local.get 2
              i32.const 184
              i32.add
              local.get 2
              i32.const 144
              i32.add
              i64.load
              i64.store
              local.get 2
              i32.const 176
              i32.add
              local.get 2
              i32.const 136
              i32.add
              i64.load
              i64.store
              local.get 2
              i32.const 168
              i32.add
              local.get 2
              i32.const 128
              i32.add
              i64.load
              i64.store
              local.get 2
              local.get 2
              i64.load offset=120
              i64.store offset=160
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
              i32.const 160
              i32.add
              local.tee 0
              local.get 2
              i32.const 296
              i32.add
              call 167
              br_if 2 (;@3;)
              local.get 2
              i32.const 20
              i32.add
              local.get 2
              i32.const 288
              i32.add
              i32.load
              i32.store
              local.get 2
              local.get 2
              i64.load offset=280 align=4
              i64.store offset=12 align=4
              local.get 2
              i32.const 1
              i32.store offset=8
              local.get 0
              call 84
              br 1 (;@4;)
            end
            local.get 2
            i32.const 144
            i32.add
            local.get 2
            i32.const 320
            i32.add
            i64.load
            i64.store
            local.get 2
            i32.const 136
            i32.add
            local.get 26
            i64.load
            i64.store
            local.get 2
            i32.const 128
            i32.add
            local.get 28
            i64.load
            i64.store
            local.get 2
            local.get 2
            i64.load offset=296
            i64.store offset=120
            local.get 2
            i32.const 0
            i32.store offset=288
            local.get 2
            i64.const 4294967296
            i64.store offset=280 align=4
            local.get 2
            i32.const 3
            i32.store8 offset=192
            local.get 2
            i32.const 32
            i32.store offset=176
            local.get 2
            i32.const 0
            i32.store offset=188
            local.get 2
            i32.const 1052092
            i32.store offset=184
            local.get 2
            i32.const 0
            i32.store offset=168
            local.get 2
            i32.const 0
            i32.store offset=160
            local.get 2
            local.get 2
            i32.const 280
            i32.add
            i32.store offset=180
            local.get 2
            i32.const 120
            i32.add
            local.get 2
            i32.const 160
            i32.add
            call 228
            br_if 2 (;@2;)
            local.get 2
            i32.const 20
            i32.add
            local.get 2
            i32.const 288
            i32.add
            i32.load
            i32.store
            local.get 2
            local.get 2
            i64.load offset=280 align=4
            i64.store offset=12 align=4
            local.get 2
            i32.const 1
            i32.store offset=8
            i32.const 4
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.load offset=120
                local.tee 3
                i32.const 10
                i32.gt_u
                br_if 0 (;@6;)
                i32.const 1
                local.get 3
                i32.shl
                local.tee 3
                i32.const 19
                i32.and
                br_if 1 (;@5;)
                local.get 3
                i32.const 1792
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                i32.const 16
                local.set 1
                local.get 2
                i32.load offset=124
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.load offset=128
                local.get 3
                i32.const 1
                call 169
              end
              local.get 2
              i32.const 120
              i32.add
              local.get 1
              i32.add
              local.tee 3
              i32.load
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=4
              local.get 1
              i32.const 1
              call 169
            end
            local.get 19
            if  ;; label = @5
              local.get 0
              local.get 19
              i32.const 1
              call 169
            end
            local.get 20
            i32.eqz
            br_if 0 (;@4;)
            local.get 23
            local.get 20
            i32.const 1
            call 169
          end
          local.get 2
          i32.const 120
          i32.add
          local.set 7
          global.get 0
          i32.const 48
          i32.sub
          local.tee 8
          global.set 0
          local.get 2
          i32.const 8
          i32.add
          local.tee 0
          i32.const 4
          i32.add
          local.set 1
          local.get 8
          i32.const 8
          i32.add
          local.tee 11
          call 291
          block  ;; label = @4
            local.get 0
            i32.load
            i32.eqz
            if  ;; label = @5
              local.get 8
              i32.const 20
              i32.add
              local.set 3
              global.get 0
              i32.const -64
              i32.add
              local.tee 9
              global.set 0
              local.get 11
              i32.load offset=8
              local.tee 0
              local.get 11
              i32.load
              i32.eq
              if (result i32)  ;; label = @6
                local.get 11
                local.get 0
                call 55
                local.get 11
                i32.load offset=8
              else
                local.get 0
              end
              local.get 11
              i32.load offset=4
              i32.add
              i32.const 123
              i32.store8
              local.get 11
              local.get 11
              i32.load offset=8
              i32.const 1
              i32.add
              i32.store offset=8
              local.get 9
              i32.const 52
              i32.add
              local.get 11
              i32.const 1049524
              i32.const 2
              call 293
              block  ;; label = @6
                local.get 9
                i32.load offset=52
                i32.const -2147483647
                i32.eq
                if  ;; label = @7
                  local.get 11
                  i32.load offset=8
                  local.tee 0
                  local.get 11
                  i32.load
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 11
                    local.get 0
                    call 55
                    local.get 11
                    i32.load offset=8
                  else
                    local.get 0
                  end
                  local.get 11
                  i32.load offset=4
                  i32.add
                  i32.const 58
                  i32.store8
                  local.get 11
                  local.get 11
                  i32.load offset=8
                  i32.const 1
                  i32.add
                  i32.store offset=8
                  local.get 9
                  i32.const 52
                  i32.add
                  local.get 1
                  call 243
                  local.get 9
                  i32.const 12
                  i32.add
                  local.get 11
                  local.get 9
                  i32.load offset=56
                  local.tee 1
                  local.get 9
                  i32.load offset=60
                  call 293
                  local.get 9
                  i32.load offset=52
                  local.tee 0
                  if  ;; label = @8
                    local.get 1
                    local.get 0
                    i32.const 1
                    call 169
                  end
                  local.get 9
                  i32.load offset=12
                  i32.const -2147483647
                  i32.eq
                  if  ;; label = @8
                    local.get 11
                    i32.load offset=8
                    local.tee 0
                    local.get 11
                    i32.load
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 11
                      local.get 0
                      call 55
                      local.get 11
                      i32.load offset=8
                    else
                      local.get 0
                    end
                    local.get 11
                    i32.load offset=4
                    i32.add
                    i32.const 125
                    i32.store8
                    local.get 3
                    i32.const -2147483647
                    i32.store
                    local.get 11
                    local.get 11
                    i32.load offset=8
                    i32.const 1
                    i32.add
                    i32.store offset=8
                    br 2 (;@6;)
                  end
                  local.get 9
                  i32.const 48
                  i32.add
                  local.get 9
                  i32.const 20
                  i32.add
                  i32.load
                  local.tee 0
                  i32.store
                  local.get 9
                  local.get 9
                  i64.load offset=12 align=4
                  local.tee 30
                  i64.store offset=40
                  local.get 3
                  i32.const 8
                  i32.add
                  local.get 0
                  i32.store
                  local.get 3
                  local.get 30
                  i64.store align=4
                  br 1 (;@6;)
                end
                local.get 9
                i32.const 32
                i32.add
                local.get 9
                i32.const 60
                i32.add
                i32.load
                local.tee 0
                i32.store
                local.get 9
                local.get 9
                i64.load offset=52 align=4
                local.tee 30
                i64.store offset=24
                local.get 3
                i32.const 8
                i32.add
                local.get 0
                i32.store
                local.get 3
                local.get 30
                i64.store align=4
              end
              local.get 9
              i32.const -64
              i32.sub
              global.set 0
              br 1 (;@4;)
            end
            local.get 8
            i32.const 20
            i32.add
            local.get 8
            i32.const 8
            i32.add
            local.get 1
            call 67
          end
          local.get 7
          block (result i32)  ;; label = @4
            local.get 8
            i32.load offset=20
            i32.const -2147483647
            i32.eq
            if  ;; label = @5
              local.get 7
              local.get 8
              i64.load offset=8 align=4
              i64.store offset=4 align=4
              local.get 7
              i32.const 12
              i32.add
              local.get 8
              i32.const 16
              i32.add
              i32.load
              i32.store
              i32.const 0
              br 1 (;@4;)
            end
            local.get 8
            i32.const 40
            i32.add
            local.get 8
            i32.const 28
            i32.add
            i32.load
            local.tee 0
            i32.store
            local.get 8
            local.get 8
            i64.load offset=20 align=4
            local.tee 30
            i64.store offset=32
            local.get 7
            i32.const 12
            i32.add
            local.get 0
            i32.store
            local.get 7
            local.get 30
            i64.store offset=4 align=4
            local.get 8
            i32.load offset=8
            local.tee 0
            if  ;; label = @5
              local.get 8
              i32.load offset=12
              local.get 0
              i32.const 1
              call 169
            end
            i32.const 1
          end
          i32.store
          local.get 8
          i32.const 48
          i32.add
          global.set 0
          local.get 2
          i32.const 124
          i32.add
          local.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=120
              i32.eqz
              if  ;; label = @6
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
                br 1 (;@5;)
              end
              local.get 2
              i32.const 72
              i32.add
              local.get 0
              i32.const 8
              i32.add
              i32.load
              i32.store
              local.get 2
              local.get 0
              i64.load align=4
              i64.store offset=64
              local.get 2
              i32.const 160
              i32.add
              i32.const 1050433
              i32.const 84
              local.get 2
              i32.const -64
              i32.sub
              call 153
              local.get 2
              i32.const 288
              i32.add
              local.tee 8
              local.get 2
              i32.const 172
              i32.add
              local.tee 7
              i32.load
              i32.store
              local.get 2
              i32.const 304
              i32.add
              local.tee 3
              local.get 2
              i32.const 184
              i32.add
              local.tee 1
              i64.load
              i64.store
              local.get 2
              local.get 2
              i64.load offset=164 align=4
              i64.store offset=280
              local.get 2
              local.get 2
              i64.load offset=176
              i64.store offset=296
              local.get 2
              i32.load offset=160
              local.tee 0
              i32.const 13
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 2
            i32.const 32
            i32.add
            local.get 2
            i32.const 288
            i32.add
            i32.load
            i32.store
            local.get 2
            local.get 2
            i64.load offset=280
            i64.store offset=24
            local.get 2
            i32.const 24
            i32.add
            call 274
            local.set 1
            local.get 2
            i32.load offset=12
            local.tee 0
            if  ;; label = @5
              local.get 2
              i32.load offset=16
              local.get 0
              i32.const 1
              call 169
            end
            local.get 2
            i32.const 336
            i32.add
            global.set 0
            local.get 1
            br 3 (;@1;)
          end
          local.get 7
          local.get 8
          i32.load
          i32.store
          local.get 1
          local.get 3
          i64.load
          i64.store
          local.get 2
          local.get 0
          i32.store offset=160
          local.get 2
          local.get 2
          i64.load offset=280
          i64.store offset=164 align=4
          local.get 2
          local.get 2
          i64.load offset=296
          i64.store offset=176
          i32.const 1051708
          i32.const 43
          local.get 2
          i32.const 160
          i32.add
          i32.const 1051752
          i32.const 1052008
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

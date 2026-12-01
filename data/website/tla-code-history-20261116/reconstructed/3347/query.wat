  (func (;244;) (type 1) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64)
    block (result i32)  ;; label = @1
      global.get 0
      i32.const 352
      i32.sub
      local.tee 5
      global.set 0
      call 594
      local.get 5
      i32.const 32
      i32.add
      local.get 0
      call 551
      local.get 5
      i32.const 44
      i32.add
      local.get 1
      call 551
      local.get 5
      i32.const 160
      i32.add
      local.tee 0
      local.get 5
      i32.load offset=36
      local.tee 1
      local.get 5
      i32.load offset=40
      call 22
      local.get 0
      i32.const 4
      i32.or
      local.set 0
      block (result i32)  ;; label = @2
        local.get 5
        i32.load offset=160
        local.tee 21
        i32.const 2
        i32.ne
        if  ;; label = @3
          local.get 5
          i32.const 328
          i32.add
          local.get 0
          i32.const 16
          i32.add
          i32.load
          i32.store
          local.get 5
          i32.const 320
          i32.add
          local.get 0
          i32.const 8
          i32.add
          i64.load align=4
          i64.store
          local.get 5
          local.get 0
          i64.load align=4
          i64.store offset=312
          local.get 5
          i64.load offset=208
          local.set 31
          local.get 5
          i32.load offset=204
          local.set 22
          local.get 5
          i32.load offset=200
          local.set 20
          local.get 5
          i64.load offset=192
          local.set 30
          local.get 5
          i32.load offset=188
          local.set 0
          local.get 5
          i32.load offset=184
          br 1 (;@2;)
        end
        local.get 5
        i32.const 8
        i32.add
        local.get 0
        i32.const 8
        i32.add
        i32.load
        i32.store
        local.get 5
        local.get 0
        i64.load align=4
        i64.store
        local.get 5
        i32.const 112
        i32.add
        i32.const 1054800
        i32.const 24
        local.get 5
        call 222
        local.get 5
        i32.const 324
        i32.add
        local.get 5
        i32.const 120
        i32.add
        i64.load
        i64.store align=4
        local.get 5
        local.get 5
        i64.load offset=112
        i64.store offset=316 align=4
        local.get 5
        i32.load offset=132
        local.set 0
        local.get 5
        i64.load offset=136
        local.set 30
        local.get 5
        i32.load offset=128
      end
      local.set 18
      local.get 5
      i32.load offset=32
      local.tee 3
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 1
        call 366
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 21
                i32.const 2
                i32.ne
                if  ;; label = @7
                  local.get 5
                  i32.const 72
                  i32.add
                  local.get 5
                  i32.const 328
                  i32.add
                  local.tee 24
                  i32.load
                  i32.store
                  local.get 5
                  i32.const -64
                  i32.sub
                  local.get 5
                  i32.const 320
                  i32.add
                  local.tee 25
                  i64.load
                  i64.store
                  local.get 5
                  local.get 5
                  i64.load offset=312
                  i64.store offset=56
                  local.get 5
                  i32.load offset=44
                  local.set 23
                  local.get 5
                  i32.const 160
                  i32.add
                  local.set 16
                  local.get 5
                  i32.load offset=48
                  local.tee 26
                  local.set 1
                  local.get 5
                  i32.load offset=52
                  local.set 3
                  global.get 0
                  i32.const 128
                  i32.sub
                  local.tee 6
                  global.set 0
                  local.get 6
                  i32.const 128
                  i32.store8 offset=12
                  local.get 6
                  i32.const 0
                  i32.store offset=8
                  local.get 6
                  local.get 3
                  i32.store offset=4
                  local.get 6
                  local.get 1
                  i32.store
                  local.get 6
                  i32.const 72
                  i32.add
                  local.set 15
                  global.get 0
                  i32.const -64
                  i32.add
                  local.tee 12
                  global.set 0
                  local.get 12
                  i32.const 8
                  i32.add
                  local.get 6
                  call 561
                  i32.const -2147483644
                  local.set 1
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 12
                              i32.load8_u offset=8
                              if  ;; label = @14
                                block  ;; label = @15
                                  local.get 12
                                  i32.load8_u offset=9
                                  local.tee 1
                                  i32.const 34
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 123
                                    i32.eq
                                    br_if 1 (;@15;)
                                    local.get 15
                                    i64.const 10
                                    i64.store
                                    local.get 15
                                    i32.const -2147483638
                                    i32.store offset=8
                                    br 5 (;@11;)
                                  end
                                  local.get 12
                                  i32.const 16
                                  i32.add
                                  local.get 6
                                  call 78
                                  block  ;; label = @16
                                    local.get 12
                                    i32.load offset=16
                                    local.tee 1
                                    i32.const -2147483627
                                    i32.eq
                                    if  ;; label = @17
                                      i32.const -2147483634
                                      local.set 1
                                      br 1 (;@16;)
                                    end
                                    local.get 12
                                    i32.const 62
                                    i32.add
                                    local.get 12
                                    i32.const 23
                                    i32.add
                                    i32.load8_u
                                    local.tee 3
                                    i32.store8
                                    local.get 12
                                    local.get 12
                                    i32.load16_u offset=21 align=1
                                    local.tee 2
                                    i32.store16 offset=60
                                    local.get 12
                                    i32.load offset=24
                                    local.set 8
                                    local.get 15
                                    local.get 12
                                    i32.load8_u offset=20
                                    i32.store8 offset=12
                                    local.get 15
                                    local.get 2
                                    i32.store16 offset=13 align=1
                                    local.get 15
                                    i32.const 15
                                    i32.add
                                    local.get 3
                                    i32.store8
                                    local.get 15
                                    local.get 8
                                    i32.store offset=16
                                  end
                                  local.get 15
                                  i64.const 10
                                  i64.store
                                  local.get 15
                                  local.get 1
                                  i32.store offset=8
                                  br 4 (;@11;)
                                end
                                local.get 6
                                i32.load8_u offset=12
                                local.tee 1
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 6
                                local.get 1
                                i32.const 1
                                i32.sub
                                local.tee 1
                                i32.store8 offset=12
                                local.get 1
                                i32.const 255
                                i32.and
                                br_if 2 (;@12;)
                                i32.const -2147483628
                                local.set 1
                              end
                              local.get 15
                              i64.const 10
                              i64.store
                              local.get 15
                              local.get 1
                              i32.store offset=8
                              br 2 (;@11;)
                            end
                            i32.const 1049408
                            i32.const 33
                            i32.const 1049508
                            call 615
                            unreachable
                          end
                          local.get 6
                          call 554
                          local.get 12
                          i32.const 16
                          i32.add
                          local.set 8
                          global.get 0
                          i32.const 16
                          i32.sub
                          local.tee 14
                          global.set 0
                          local.get 14
                          i32.const 4
                          i32.add
                          local.tee 2
                          local.get 6
                          call 78
                          local.get 14
                          i32.load8_u offset=8
                          local.set 3
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 14
                                              i32.load offset=4
                                              local.tee 1
                                              i32.const -2147483627
                                              i32.eq
                                              if  ;; label = @22
                                                local.get 2
                                                local.get 6
                                                call 559
                                                local.get 14
                                                i32.load offset=4
                                                local.tee 1
                                                i32.const -2147483627
                                                i32.ne
                                                if  ;; label = @23
                                                  local.get 14
                                                  i32.const 2
                                                  i32.add
                                                  local.get 14
                                                  i32.const 11
                                                  i32.add
                                                  i32.load8_u
                                                  i32.store8
                                                  local.get 14
                                                  local.get 14
                                                  i32.load16_u offset=9 align=1
                                                  i32.store16
                                                  local.get 14
                                                  i32.load8_u offset=8
                                                  local.set 3
                                                  br 2 (;@21;)
                                                end
                                                local.get 3
                                                i32.const 1
                                                i32.sub
                                                br_table 3 (;@19;) 4 (;@18;) 5 (;@17;) 6 (;@16;) 7 (;@15;) 8 (;@14;) 9 (;@13;) 2 (;@20;)
                                              end
                                              local.get 14
                                              i32.const 2
                                              i32.add
                                              local.get 14
                                              i32.const 11
                                              i32.add
                                              i32.load8_u
                                              i32.store8
                                              local.get 14
                                              local.get 14
                                              i32.load16_u offset=9 align=1
                                              i32.store16
                                            end
                                            local.get 14
                                            i32.load offset=12
                                            local.set 2
                                            local.get 8
                                            local.get 3
                                            i32.store8 offset=12
                                            local.get 8
                                            local.get 1
                                            i32.store offset=8
                                            local.get 8
                                            local.get 14
                                            i32.load16_u
                                            i32.store16 offset=13 align=1
                                            local.get 8
                                            local.get 2
                                            i32.store offset=16
                                            local.get 8
                                            i64.const 10
                                            i64.store
                                            local.get 8
                                            i32.const 15
                                            i32.add
                                            local.get 14
                                            i32.const 2
                                            i32.add
                                            i32.load8_u
                                            i32.store8
                                            br 8 (;@12;)
                                          end
                                          global.get 0
                                          i32.const 112
                                          i32.sub
                                          local.tee 1
                                          global.set 0
                                          global.get 0
                                          i32.const 48
                                          i32.sub
                                          local.tee 3
                                          global.set 0
                                          local.get 3
                                          i32.const 16
                                          i32.add
                                          local.get 6
                                          call 561
                                          local.get 1
                                          i32.const 72
                                          i32.add
                                          local.tee 4
                                          block (result i64)  ;; label = @20
                                            block  ;; label = @21
                                              local.get 3
                                              i32.load8_u offset=16
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 4
                                                i32.const -2147483644
                                                i32.store offset=8
                                                br 1 (;@21;)
                                              end
                                              block  ;; label = @22
                                                local.get 3
                                                i32.load8_u offset=17
                                                i32.const 123
                                                i32.eq
                                                if  ;; label = @23
                                                  local.get 6
                                                  i32.load8_u offset=12
                                                  local.tee 2
                                                  i32.eqz
                                                  br_if 13 (;@10;)
                                                  local.get 6
                                                  local.get 2
                                                  i32.const 1
                                                  i32.sub
                                                  local.tee 2
                                                  i32.store8 offset=12
                                                  local.get 2
                                                  i32.const 255
                                                  i32.and
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 4
                                                    i32.const -2147483628
                                                    i32.store offset=8
                                                    br 3 (;@21;)
                                                  end
                                                  local.get 6
                                                  call 554
                                                  local.get 3
                                                  i32.const 8
                                                  i32.add
                                                  local.get 6
                                                  call 561
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      local.get 3
                                                      i32.load8_u offset=8
                                                      i32.eqz
                                                      if  ;; label = @26
                                                        i32.const -2147483646
                                                        local.set 2
                                                        br 1 (;@25;)
                                                      end
                                                      local.get 3
                                                      i32.load8_u offset=9
                                                      local.tee 2
                                                      i32.const 125
                                                      i32.eq
                                                      br_if 1 (;@24;)
                                                      local.get 2
                                                      i32.const 34
                                                      i32.ne
                                                      if  ;; label = @26
                                                        i32.const -2147483632
                                                        local.set 2
                                                        br 1 (;@25;)
                                                      end
                                                      local.get 3
                                                      i32.const 36
                                                      i32.add
                                                      local.get 6
                                                      call 27
                                                      local.get 3
                                                      i32.load offset=36
                                                      local.tee 2
                                                      i32.const -2147483627
                                                      i32.eq
                                                      br_if 1 (;@24;)
                                                      local.get 3
                                                      i64.load offset=40 align=4
                                                      local.set 27
                                                    end
                                                    local.get 6
                                                    i32.load8_u offset=12
                                                    i32.const 1
                                                    i32.add
                                                    local.tee 7
                                                    i32.const 255
                                                    i32.and
                                                    local.get 7
                                                    i32.ne
                                                    br_if 2 (;@22;)
                                                    local.get 4
                                                    local.get 27
                                                    i64.store offset=12 align=4
                                                    local.get 4
                                                    local.get 2
                                                    i32.store offset=8
                                                    local.get 6
                                                    local.get 7
                                                    i32.store8 offset=12
                                                    br 3 (;@21;)
                                                  end
                                                  local.get 6
                                                  i32.load8_u offset=12
                                                  i32.const 1
                                                  i32.add
                                                  local.tee 2
                                                  i32.const 255
                                                  i32.and
                                                  local.get 2
                                                  i32.ne
                                                  br_if 1 (;@22;)
                                                  local.get 6
                                                  local.get 2
                                                  i32.store8 offset=12
                                                  local.get 3
                                                  i32.const 36
                                                  i32.add
                                                  local.get 6
                                                  call 557
                                                  i64.const 2
                                                  local.get 3
                                                  i32.load offset=36
                                                  i32.const -2147483627
                                                  i32.eq
                                                  br_if 3 (;@20;)
                                                  drop
                                                  local.get 3
                                                  i32.const 32
                                                  i32.add
                                                  local.get 3
                                                  i32.const 44
                                                  i32.add
                                                  i32.load
                                                  local.tee 2
                                                  i32.store
                                                  local.get 3
                                                  local.get 3
                                                  i64.load offset=36 align=4
                                                  local.tee 27
                                                  i64.store offset=24
                                                  local.get 4
                                                  i32.const 16
                                                  i32.add
                                                  local.get 2
                                                  i32.store
                                                  local.get 4
                                                  local.get 27
                                                  i64.store offset=8
                                                  br 2 (;@21;)
                                                end
                                                local.get 4
                                                i32.const -2147483634
                                                i32.store offset=8
                                                br 1 (;@21;)
                                              end
                                              br 12 (;@9;)
                                            end
                                            i64.const 10
                                          end
                                          i64.store
                                          local.get 3
                                          i32.const 48
                                          i32.add
                                          global.set 0
                                          local.get 1
                                          i32.const -64
                                          i32.sub
                                          local.tee 3
                                          local.get 1
                                          i32.const 88
                                          i32.add
                                          i32.load
                                          i32.store
                                          local.get 1
                                          local.get 1
                                          i64.load offset=80
                                          i64.store offset=56
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 1
                                              i64.load offset=72
                                              local.tee 27
                                              i64.const 10
                                              i64.ne
                                              if  ;; label = @22
                                                local.get 1
                                                i32.const 52
                                                i32.add
                                                local.get 1
                                                i32.const 108
                                                i32.add
                                                i32.load
                                                i32.store
                                                local.get 1
                                                i32.const 44
                                                i32.add
                                                local.get 1
                                                i32.const 100
                                                i32.add
                                                i64.load align=4
                                                i64.store align=4
                                                local.get 1
                                                i32.const 32
                                                i32.add
                                                local.get 3
                                                i32.load
                                                i32.store
                                                local.get 1
                                                local.get 1
                                                i64.load offset=92 align=4
                                                i64.store offset=36 align=4
                                                local.get 1
                                                local.get 1
                                                i64.load offset=56
                                                i64.store offset=24
                                                local.get 1
                                                local.get 27
                                                i64.store offset=16
                                                local.get 1
                                                i32.const 8
                                                i32.add
                                                local.get 6
                                                call 561
                                                local.get 1
                                                i32.const 24
                                                i32.add
                                                local.set 3
                                                local.get 1
                                                i32.load8_u offset=8
                                                br_if 1 (;@21;)
                                                local.get 8
                                                i64.const 10
                                                i64.store
                                                local.get 8
                                                i32.const -2147483644
                                                i32.store offset=8
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      i32.const 5
                                                      local.get 27
                                                      i64.const 2
                                                      i64.sub
                                                      local.tee 27
                                                      i32.wrap_i64
                                                      local.get 27
                                                      i64.const 8
                                                      i64.ge_u
                                                      select
                                                      br_table 5 (;@20;) 5 (;@20;) 5 (;@20;) 5 (;@20;) 5 (;@20;) 1 (;@24;) 2 (;@23;) 0 (;@25;)
                                                    end
                                                    local.get 1
                                                    i32.load offset=24
                                                    local.tee 2
                                                    i32.const -2147483648
                                                    i32.eq
                                                    br_if 4 (;@20;)
                                                    local.get 3
                                                    call 164
                                                    local.get 2
                                                    i32.eqz
                                                    br_if 4 (;@20;)
                                                    local.get 1
                                                    i32.load offset=28
                                                    local.get 2
                                                    i32.const 4
                                                    i32.shl
                                                    i32.const 4
                                                    call 366
                                                    br 4 (;@20;)
                                                  end
                                                  local.get 1
                                                  i32.load offset=40
                                                  local.tee 3
                                                  i32.eqz
                                                  br_if 3 (;@20;)
                                                  local.get 1
                                                  i32.load offset=44
                                                  local.get 3
                                                  i32.const 1
                                                  call 366
                                                  br 3 (;@20;)
                                                end
                                                local.get 1
                                                i32.load offset=24
                                                local.tee 2
                                                i32.const -2147483648
                                                i32.eq
                                                br_if 2 (;@20;)
                                                local.get 3
                                                call 164
                                                local.get 2
                                                i32.eqz
                                                br_if 2 (;@20;)
                                                local.get 1
                                                i32.load offset=28
                                                local.get 2
                                                i32.const 4
                                                i32.shl
                                                i32.const 4
                                                call 366
                                                br 2 (;@20;)
                                              end
                                              local.get 8
                                              local.get 1
                                              i64.load offset=56
                                              i64.store offset=8
                                              local.get 8
                                              i64.const 10
                                              i64.store
                                              local.get 8
                                              i32.const 16
                                              i32.add
                                              local.get 3
                                              i32.load
                                              i32.store
                                              br 1 (;@20;)
                                            end
                                            local.get 1
                                            i32.load8_u offset=9
                                            i32.const 125
                                            i32.ne
                                            if  ;; label = @21
                                              local.get 8
                                              i64.const 10
                                              i64.store
                                              local.get 8
                                              i32.const -2147483637
                                              i32.store offset=8
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    i32.const 5
                                                    local.get 27
                                                    i64.const 2
                                                    i64.sub
                                                    local.tee 27
                                                    i32.wrap_i64
                                                    local.get 27
                                                    i64.const 8
                                                    i64.ge_u
                                                    select
                                                    br_table 4 (;@20;) 4 (;@20;) 4 (;@20;) 4 (;@20;) 4 (;@20;) 1 (;@23;) 2 (;@22;) 0 (;@24;)
                                                  end
                                                  local.get 1
                                                  i32.load offset=24
                                                  local.tee 2
                                                  i32.const -2147483648
                                                  i32.eq
                                                  br_if 3 (;@20;)
                                                  local.get 3
                                                  call 164
                                                  local.get 2
                                                  i32.eqz
                                                  br_if 3 (;@20;)
                                                  local.get 1
                                                  i32.load offset=28
                                                  local.get 2
                                                  i32.const 4
                                                  i32.shl
                                                  i32.const 4
                                                  call 366
                                                  br 3 (;@20;)
                                                end
                                                local.get 1
                                                i32.load offset=40
                                                local.tee 3
                                                i32.eqz
                                                br_if 2 (;@20;)
                                                local.get 1
                                                i32.load offset=44
                                                local.get 3
                                                i32.const 1
                                                call 366
                                                br 2 (;@20;)
                                              end
                                              local.get 1
                                              i32.load offset=24
                                              local.tee 2
                                              i32.const -2147483648
                                              i32.eq
                                              br_if 1 (;@20;)
                                              local.get 3
                                              call 164
                                              local.get 2
                                              i32.eqz
                                              br_if 1 (;@20;)
                                              local.get 1
                                              i32.load offset=28
                                              local.get 2
                                              i32.const 4
                                              i32.shl
                                              i32.const 4
                                              call 366
                                              br 1 (;@20;)
                                            end
                                            local.get 6
                                            call 554
                                            local.get 8
                                            i32.const 32
                                            i32.add
                                            local.get 1
                                            i32.const 48
                                            i32.add
                                            i64.load
                                            i64.store
                                            local.get 8
                                            i32.const 24
                                            i32.add
                                            local.get 1
                                            i32.const 40
                                            i32.add
                                            i64.load
                                            i64.store
                                            local.get 8
                                            i32.const 16
                                            i32.add
                                            local.get 1
                                            i32.const 32
                                            i32.add
                                            i64.load
                                            i64.store
                                            local.get 8
                                            i32.const 8
                                            i32.add
                                            local.get 1
                                            i32.const 24
                                            i32.add
                                            i64.load
                                            i64.store
                                            local.get 8
                                            local.get 1
                                            i64.load offset=16
                                            i64.store
                                          end
                                          local.get 1
                                          i32.const 112
                                          i32.add
                                          global.set 0
                                          br 7 (;@12;)
                                        end
                                        global.get 0
                                        i32.const 112
                                        i32.sub
                                        local.tee 1
                                        global.set 0
                                        global.get 0
                                        i32.const 48
                                        i32.sub
                                        local.tee 3
                                        global.set 0
                                        local.get 3
                                        i32.const 16
                                        i32.add
                                        local.get 6
                                        call 561
                                        local.get 1
                                        i32.const 72
                                        i32.add
                                        local.tee 4
                                        block (result i64)  ;; label = @19
                                          block  ;; label = @20
                                            local.get 3
                                            i32.load8_u offset=16
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 4
                                              i32.const -2147483644
                                              i32.store offset=8
                                              br 1 (;@20;)
                                            end
                                            block  ;; label = @21
                                              local.get 3
                                              i32.load8_u offset=17
                                              i32.const 123
                                              i32.eq
                                              if  ;; label = @22
                                                local.get 6
                                                i32.load8_u offset=12
                                                local.tee 2
                                                i32.eqz
                                                br_if 12 (;@10;)
                                                local.get 6
                                                local.get 2
                                                i32.const 1
                                                i32.sub
                                                local.tee 2
                                                i32.store8 offset=12
                                                local.get 2
                                                i32.const 255
                                                i32.and
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 4
                                                  i32.const -2147483628
                                                  i32.store offset=8
                                                  br 3 (;@20;)
                                                end
                                                local.get 6
                                                call 554
                                                local.get 3
                                                i32.const 8
                                                i32.add
                                                local.get 6
                                                call 561
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    local.get 3
                                                    i32.load8_u offset=8
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      i32.const -2147483646
                                                      local.set 2
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 3
                                                    i32.load8_u offset=9
                                                    local.tee 2
                                                    i32.const 125
                                                    i32.eq
                                                    br_if 1 (;@23;)
                                                    local.get 2
                                                    i32.const 34
                                                    i32.ne
                                                    if  ;; label = @25
                                                      i32.const -2147483632
                                                      local.set 2
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 3
                                                    i32.const 36
                                                    i32.add
                                                    local.get 6
                                                    call 27
                                                    local.get 3
                                                    i32.load offset=36
                                                    local.tee 2
                                                    i32.const -2147483627
                                                    i32.eq
                                                    br_if 1 (;@23;)
                                                    local.get 3
                                                    i64.load offset=40 align=4
                                                    local.set 27
                                                  end
                                                  local.get 6
                                                  i32.load8_u offset=12
                                                  i32.const 1
                                                  i32.add
                                                  local.tee 7
                                                  i32.const 255
                                                  i32.and
                                                  local.get 7
                                                  i32.ne
                                                  br_if 2 (;@21;)
                                                  local.get 4
                                                  local.get 27
                                                  i64.store offset=12 align=4
                                                  local.get 4
                                                  local.get 2
                                                  i32.store offset=8
                                                  local.get 6
                                                  local.get 7
                                                  i32.store8 offset=12
                                                  br 3 (;@20;)
                                                end
                                                local.get 6
                                                i32.load8_u offset=12
                                                i32.const 1
                                                i32.add
                                                local.tee 2
                                                i32.const 255
                                                i32.and
                                                local.get 2
                                                i32.ne
                                                br_if 1 (;@21;)
                                                local.get 6
                                                local.get 2
                                                i32.store8 offset=12
                                                local.get 3
                                                i32.const 36
                                                i32.add
                                                local.get 6
                                                call 557
                                                i64.const 3
                                                local.get 3
                                                i32.load offset=36
                                                i32.const -2147483627
                                                i32.eq
                                                br_if 3 (;@19;)
                                                drop
                                                local.get 3
                                                i32.const 32
                                                i32.add
                                                local.get 3
                                                i32.const 44
                                                i32.add
                                                i32.load
                                                local.tee 2
                                                i32.store
                                                local.get 3
                                                local.get 3
                                                i64.load offset=36 align=4
                                                local.tee 27
                                                i64.store offset=24
                                                local.get 4
                                                i32.const 16
                                                i32.add
                                                local.get 2
                                                i32.store
                                                local.get 4
                                                local.get 27
                                                i64.store offset=8
                                                br 2 (;@20;)
                                              end
                                              local.get 4
                                              i32.const -2147483634
                                              i32.store offset=8
                                              br 1 (;@20;)
                                            end
                                            br 11 (;@9;)
                                          end
                                          i64.const 10
                                        end
                                        i64.store
                                        local.get 3
                                        i32.const 48
                                        i32.add
                                        global.set 0
                                        local.get 1
                                        i32.const -64
                                        i32.sub
                                        local.tee 3
                                        local.get 1
                                        i32.const 88
                                        i32.add
                                        i32.load
                                        i32.store
                                        local.get 1
                                        local.get 1
                                        i64.load offset=80
                                        i64.store offset=56
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 1
                                            i64.load offset=72
                                            local.tee 27
                                            i64.const 10
                                            i64.ne
                                            if  ;; label = @21
                                              local.get 1
                                              i32.const 52
                                              i32.add
                                              local.get 1
                                              i32.const 108
                                              i32.add
                                              i32.load
                                              i32.store
                                              local.get 1
                                              i32.const 44
                                              i32.add
                                              local.get 1
                                              i32.const 100
                                              i32.add
                                              i64.load align=4
                                              i64.store align=4
                                              local.get 1
                                              i32.const 32
                                              i32.add
                                              local.get 3
                                              i32.load
                                              i32.store
                                              local.get 1
                                              local.get 1
                                              i64.load offset=92 align=4
                                              i64.store offset=36 align=4
                                              local.get 1
                                              local.get 1
                                              i64.load offset=56
                                              i64.store offset=24
                                              local.get 1
                                              local.get 27
                                              i64.store offset=16
                                              local.get 1
                                              i32.const 8
                                              i32.add
                                              local.get 6
                                              call 561
                                              local.get 1
                                              i32.const 24
                                              i32.add
                                              local.set 3
                                              local.get 1
                                              i32.load8_u offset=8
                                              br_if 1 (;@20;)
                                              local.get 8
                                              i64.const 10
                                              i64.store
                                              local.get 8
                                              i32.const -2147483644
                                              i32.store offset=8
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    i32.const 5
                                                    local.get 27
                                                    i64.const 2
                                                    i64.sub
                                                    local.tee 27
                                                    i32.wrap_i64
                                                    local.get 27
                                                    i64.const 8
                                                    i64.ge_u
                                                    select
                                                    br_table 5 (;@19;) 5 (;@19;) 5 (;@19;) 5 (;@19;) 5 (;@19;) 1 (;@23;) 2 (;@22;) 0 (;@24;)
                                                  end
                                                  local.get 1
                                                  i32.load offset=24
                                                  local.tee 2
                                                  i32.const -2147483648
                                                  i32.eq
                                                  br_if 4 (;@19;)
                                                  local.get 3
                                                  call 164
                                                  local.get 2
                                                  i32.eqz
                                                  br_if 4 (;@19;)
                                                  local.get 1
                                                  i32.load offset=28
                                                  local.get 2
                                                  i32.const 4
                                                  i32.shl
                                                  i32.const 4
                                                  call 366
                                                  br 4 (;@19;)
                                                end
                                                local.get 1
                                                i32.load offset=40
                                                local.tee 3
                                                i32.eqz
                                                br_if 3 (;@19;)
                                                local.get 1
                                                i32.load offset=44
                                                local.get 3
                                                i32.const 1
                                                call 366
                                                br 3 (;@19;)
                                              end
                                              local.get 1
                                              i32.load offset=24
                                              local.tee 2
                                              i32.const -2147483648
                                              i32.eq
                                              br_if 2 (;@19;)
                                              local.get 3
                                              call 164
                                              local.get 2
                                              i32.eqz
                                              br_if 2 (;@19;)
                                              local.get 1
                                              i32.load offset=28
                                              local.get 2
                                              i32.const 4
                                              i32.shl
                                              i32.const 4
                                              call 366
                                              br 2 (;@19;)
                                            end
                                            local.get 8
                                            local.get 1
                                            i64.load offset=56
                                            i64.store offset=8
                                            local.get 8
                                            i64.const 10
                                            i64.store
                                            local.get 8
                                            i32.const 16
                                            i32.add
                                            local.get 3
                                            i32.load
                                            i32.store
                                            br 1 (;@19;)
                                          end
                                          local.get 1
                                          i32.load8_u offset=9
                                          i32.const 125
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 8
                                            i64.const 10
                                            i64.store
                                            local.get 8
                                            i32.const -2147483637
                                            i32.store offset=8
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  i32.const 5
                                                  local.get 27
                                                  i64.const 2
                                                  i64.sub
                                                  local.tee 27
                                                  i32.wrap_i64
                                                  local.get 27
                                                  i64.const 8
                                                  i64.ge_u
                                                  select
                                                  br_table 4 (;@19;) 4 (;@19;) 4 (;@19;) 4 (;@19;) 4 (;@19;) 1 (;@22;) 2 (;@21;) 0 (;@23;)
                                                end
                                                local.get 1
                                                i32.load offset=24
                                                local.tee 2
                                                i32.const -2147483648
                                                i32.eq
                                                br_if 3 (;@19;)
                                                local.get 3
                                                call 164
                                                local.get 2
                                                i32.eqz
                                                br_if 3 (;@19;)
                                                local.get 1
                                                i32.load offset=28
                                                local.get 2
                                                i32.const 4
                                                i32.shl
                                                i32.const 4
                                                call 366
                                                br 3 (;@19;)
                                              end
                                              local.get 1
                                              i32.load offset=40
                                              local.tee 3
                                              i32.eqz
                                              br_if 2 (;@19;)
                                              local.get 1
                                              i32.load offset=44
                                              local.get 3
                                              i32.const 1
                                              call 366
                                              br 2 (;@19;)
                                            end
                                            local.get 1
                                            i32.load offset=24
                                            local.tee 2
                                            i32.const -2147483648
                                            i32.eq
                                            br_if 1 (;@19;)
                                            local.get 3
                                            call 164
                                            local.get 2
                                            i32.eqz
                                            br_if 1 (;@19;)
                                            local.get 1
                                            i32.load offset=28
                                            local.get 2
                                            i32.const 4
                                            i32.shl
                                            i32.const 4
                                            call 366
                                            br 1 (;@19;)
                                          end
                                          local.get 6
                                          call 554
                                          local.get 8
                                          i32.const 32
                                          i32.add
                                          local.get 1
                                          i32.const 48
                                          i32.add
                                          i64.load
                                          i64.store
                                          local.get 8
                                          i32.const 24
                                          i32.add
                                          local.get 1
                                          i32.const 40
                                          i32.add
                                          i64.load
                                          i64.store
                                          local.get 8
                                          i32.const 16
                                          i32.add
                                          local.get 1
                                          i32.const 32
                                          i32.add
                                          i64.load
                                          i64.store
                                          local.get 8
                                          i32.const 8
                                          i32.add
                                          local.get 1
                                          i32.const 24
                                          i32.add
                                          i64.load
                                          i64.store
                                          local.get 8
                                          local.get 1
                                          i64.load offset=16
                                          i64.store
                                        end
                                        local.get 1
                                        i32.const 112
                                        i32.add
                                        global.set 0
                                        br 6 (;@12;)
                                      end
                                      global.get 0
                                      i32.const 112
                                      i32.sub
                                      local.tee 1
                                      global.set 0
                                      global.get 0
                                      i32.const 48
                                      i32.sub
                                      local.tee 3
                                      global.set 0
                                      local.get 3
                                      i32.const 16
                                      i32.add
                                      local.get 6
                                      call 561
                                      local.get 1
                                      i32.const 72
                                      i32.add
                                      local.tee 4
                                      block (result i64)  ;; label = @18
                                        block  ;; label = @19
                                          local.get 3
                                          i32.load8_u offset=16
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 4
                                            i32.const -2147483644
                                            i32.store offset=8
                                            br 1 (;@19;)
                                          end
                                          block  ;; label = @20
                                            local.get 3
                                            i32.load8_u offset=17
                                            i32.const 123
                                            i32.eq
                                            if  ;; label = @21
                                              local.get 6
                                              i32.load8_u offset=12
                                              local.tee 2
                                              i32.eqz
                                              br_if 11 (;@10;)
                                              local.get 6
                                              local.get 2
                                              i32.const 1
                                              i32.sub
                                              local.tee 2
                                              i32.store8 offset=12
                                              local.get 2
                                              i32.const 255
                                              i32.and
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 4
                                                i32.const -2147483628
                                                i32.store offset=8
                                                br 3 (;@19;)
                                              end
                                              local.get 6
                                              call 554
                                              local.get 3
                                              i32.const 8
                                              i32.add
                                              local.get 6
                                              call 561
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 3
                                                  i32.load8_u offset=8
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    i32.const -2147483646
                                                    local.set 2
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 3
                                                  i32.load8_u offset=9
                                                  local.tee 2
                                                  i32.const 125
                                                  i32.eq
                                                  br_if 1 (;@22;)
                                                  local.get 2
                                                  i32.const 34
                                                  i32.ne
                                                  if  ;; label = @24
                                                    i32.const -2147483632
                                                    local.set 2
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 3
                                                  i32.const 36
                                                  i32.add
                                                  local.get 6
                                                  call 27
                                                  local.get 3
                                                  i32.load offset=36
                                                  local.tee 2
                                                  i32.const -2147483627
                                                  i32.eq
                                                  br_if 1 (;@22;)
                                                  local.get 3
                                                  i64.load offset=40 align=4
                                                  local.set 27
                                                end
                                                local.get 6
                                                i32.load8_u offset=12
                                                i32.const 1
                                                i32.add
                                                local.tee 7
                                                i32.const 255
                                                i32.and
                                                local.get 7
                                                i32.ne
                                                br_if 2 (;@20;)
                                                local.get 4
                                                local.get 27
                                                i64.store offset=12 align=4
                                                local.get 4
                                                local.get 2
                                                i32.store offset=8
                                                local.get 6
                                                local.get 7
                                                i32.store8 offset=12
                                                br 3 (;@19;)
                                              end
                                              local.get 6
                                              i32.load8_u offset=12
                                              i32.const 1
                                              i32.add
                                              local.tee 2
                                              i32.const 255
                                              i32.and
                                              local.get 2
                                              i32.ne
                                              br_if 1 (;@20;)
                                              local.get 6
                                              local.get 2
                                              i32.store8 offset=12
                                              local.get 3
                                              i32.const 36
                                              i32.add
                                              local.get 6
                                              call 557
                                              i64.const 4
                                              local.get 3
                                              i32.load offset=36
                                              i32.const -2147483627
                                              i32.eq
                                              br_if 3 (;@18;)
                                              drop
                                              local.get 3
                                              i32.const 32
                                              i32.add
                                              local.get 3
                                              i32.const 44
                                              i32.add
                                              i32.load
                                              local.tee 2
                                              i32.store
                                              local.get 3
                                              local.get 3
                                              i64.load offset=36 align=4
                                              local.tee 27
                                              i64.store offset=24
                                              local.get 4
                                              i32.const 16
                                              i32.add
                                              local.get 2
                                              i32.store
                                              local.get 4
                                              local.get 27
                                              i64.store offset=8
                                              br 2 (;@19;)
                                            end
                                            local.get 4
                                            i32.const -2147483634
                                            i32.store offset=8
                                            br 1 (;@19;)
                                          end
                                          br 10 (;@9;)
                                        end
                                        i64.const 10
                                      end
                                      i64.store
                                      local.get 3
                                      i32.const 48
                                      i32.add
                                      global.set 0
                                      local.get 1
                                      i32.const -64
                                      i32.sub
                                      local.tee 3
                                      local.get 1
                                      i32.const 88
                                      i32.add
                                      i32.load
                                      i32.store
                                      local.get 1
                                      local.get 1
                                      i64.load offset=80
                                      i64.store offset=56
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 1
                                          i64.load offset=72
                                          local.tee 27
                                          i64.const 10
                                          i64.ne
                                          if  ;; label = @20
                                            local.get 1
                                            i32.const 52
                                            i32.add
                                            local.get 1
                                            i32.const 108
                                            i32.add
                                            i32.load
                                            i32.store
                                            local.get 1
                                            i32.const 44
                                            i32.add
                                            local.get 1
                                            i32.const 100
                                            i32.add
                                            i64.load align=4
                                            i64.store align=4
                                            local.get 1
                                            i32.const 32
                                            i32.add
                                            local.get 3
                                            i32.load
                                            i32.store
                                            local.get 1
                                            local.get 1
                                            i64.load offset=92 align=4
                                            i64.store offset=36 align=4
                                            local.get 1
                                            local.get 1
                                            i64.load offset=56
                                            i64.store offset=24
                                            local.get 1
                                            local.get 27
                                            i64.store offset=16
                                            local.get 1
                                            i32.const 8
                                            i32.add
                                            local.get 6
                                            call 561
                                            local.get 1
                                            i32.const 24
                                            i32.add
                                            local.set 3
                                            local.get 1
                                            i32.load8_u offset=8
                                            br_if 1 (;@19;)
                                            local.get 8
                                            i64.const 10
                                            i64.store
                                            local.get 8
                                            i32.const -2147483644
                                            i32.store offset=8
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  i32.const 5
                                                  local.get 27
                                                  i64.const 2
                                                  i64.sub
                                                  local.tee 27
                                                  i32.wrap_i64
                                                  local.get 27
                                                  i64.const 8
                                                  i64.ge_u
                                                  select
                                                  br_table 5 (;@18;) 5 (;@18;) 5 (;@18;) 5 (;@18;) 5 (;@18;) 1 (;@22;) 2 (;@21;) 0 (;@23;)
                                                end
                                                local.get 1
                                                i32.load offset=24
                                                local.tee 2
                                                i32.const -2147483648
                                                i32.eq
                                                br_if 4 (;@18;)
                                                local.get 3
                                                call 164
                                                local.get 2
                                                i32.eqz
                                                br_if 4 (;@18;)
                                                local.get 1
                                                i32.load offset=28
                                                local.get 2
                                                i32.const 4
                                                i32.shl
                                                i32.const 4
                                                call 366
                                                br 4 (;@18;)
                                              end
                                              local.get 1
                                              i32.load offset=40
                                              local.tee 3
                                              i32.eqz
                                              br_if 3 (;@18;)
                                              local.get 1
                                              i32.load offset=44
                                              local.get 3
                                              i32.const 1
                                              call 366
                                              br 3 (;@18;)
                                            end
                                            local.get 1
                                            i32.load offset=24
                                            local.tee 2
                                            i32.const -2147483648
                                            i32.eq
                                            br_if 2 (;@18;)
                                            local.get 3
                                            call 164
                                            local.get 2
                                            i32.eqz
                                            br_if 2 (;@18;)
                                            local.get 1
                                            i32.load offset=28
                                            local.get 2
                                            i32.const 4
                                            i32.shl
                                            i32.const 4
                                            call 366
                                            br 2 (;@18;)
                                          end
                                          local.get 8
                                          local.get 1
                                          i64.load offset=56
                                          i64.store offset=8
                                          local.get 8
                                          i64.const 10
                                          i64.store
                                          local.get 8
                                          i32.const 16
                                          i32.add
                                          local.get 3
                                          i32.load
                                          i32.store
                                          br 1 (;@18;)
                                        end
                                        local.get 1
                                        i32.load8_u offset=9
                                        i32.const 125
                                        i32.ne
                                        if  ;; label = @19
                                          local.get 8
                                          i64.const 10
                                          i64.store
                                          local.get 8
                                          i32.const -2147483637
                                          i32.store offset=8
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                i32.const 5
                                                local.get 27
                                                i64.const 2
                                                i64.sub
                                                local.tee 27
                                                i32.wrap_i64
                                                local.get 27
                                                i64.const 8
                                                i64.ge_u
                                                select
                                                br_table 4 (;@18;) 4 (;@18;) 4 (;@18;) 4 (;@18;) 4 (;@18;) 1 (;@21;) 2 (;@20;) 0 (;@22;)
                                              end
                                              local.get 1
                                              i32.load offset=24
                                              local.tee 2
                                              i32.const -2147483648
                                              i32.eq
                                              br_if 3 (;@18;)
                                              local.get 3
                                              call 164
                                              local.get 2
                                              i32.eqz
                                              br_if 3 (;@18;)
                                              local.get 1
                                              i32.load offset=28
                                              local.get 2
                                              i32.const 4
                                              i32.shl
                                              i32.const 4
                                              call 366
                                              br 3 (;@18;)
                                            end
                                            local.get 1
                                            i32.load offset=40
                                            local.tee 3
                                            i32.eqz
                                            br_if 2 (;@18;)
                                            local.get 1
                                            i32.load offset=44
                                            local.get 3
                                            i32.const 1
                                            call 366
                                            br 2 (;@18;)
                                          end
                                          local.get 1
                                          i32.load offset=24
                                          local.tee 2
                                          i32.const -2147483648
                                          i32.eq
                                          br_if 1 (;@18;)
                                          local.get 3
                                          call 164
                                          local.get 2
                                          i32.eqz
                                          br_if 1 (;@18;)
                                          local.get 1
                                          i32.load offset=28
                                          local.get 2
                                          i32.const 4
                                          i32.shl
                                          i32.const 4
                                          call 366
                                          br 1 (;@18;)
                                        end
                                        local.get 6
                                        call 554
                                        local.get 8
                                        i32.const 32
                                        i32.add
                                        local.get 1
                                        i32.const 48
                                        i32.add
                                        i64.load
                                        i64.store
                                        local.get 8
                                        i32.const 24
                                        i32.add
                                        local.get 1
                                        i32.const 40
                                        i32.add
                                        i64.load
                                        i64.store
                                        local.get 8
                                        i32.const 16
                                        i32.add
                                        local.get 1
                                        i32.const 32
                                        i32.add
                                        i64.load
                                        i64.store
                                        local.get 8
                                        i32.const 8
                                        i32.add
                                        local.get 1
                                        i32.const 24
                                        i32.add
                                        i64.load
                                        i64.store
                                        local.get 8
                                        local.get 1
                                        i64.load offset=16
                                        i64.store
                                      end
                                      local.get 1
                                      i32.const 112
                                      i32.add
                                      global.set 0
                                      br 5 (;@12;)
                                    end
                                    global.get 0
                                    i32.const 112
                                    i32.sub
                                    local.tee 3
                                    global.set 0
                                    local.get 3
                                    i32.const 72
                                    i32.add
                                    local.set 4
                                    global.get 0
                                    i32.const 112
                                    i32.sub
                                    local.tee 1
                                    global.set 0
                                    local.get 1
                                    i32.const 24
                                    i32.add
                                    local.get 6
                                    call 561
                                    block  ;; label = @17
                                      local.get 1
                                      i32.load8_u offset=24
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 4
                                        i64.const 10
                                        i64.store
                                        local.get 4
                                        i32.const -2147483644
                                        i32.store offset=8
                                        br 1 (;@17;)
                                      end
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 1
                                              i32.load8_u offset=25
                                              i32.const 123
                                              i32.eq
                                              if  ;; label = @22
                                                local.get 6
                                                i32.load8_u offset=12
                                                local.tee 2
                                                i32.eqz
                                                br_if 12 (;@10;)
                                                local.get 6
                                                local.get 2
                                                i32.const 1
                                                i32.sub
                                                local.tee 2
                                                i32.store8 offset=12
                                                local.get 2
                                                i32.const 255
                                                i32.and
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 4
                                                  i64.const 10
                                                  i64.store
                                                  local.get 4
                                                  i32.const -2147483628
                                                  i32.store offset=8
                                                  br 6 (;@17;)
                                                end
                                                local.get 6
                                                call 554
                                                local.get 1
                                                i32.const 16
                                                i32.add
                                                local.get 6
                                                call 561
                                                local.get 1
                                                i32.load8_u offset=16
                                                i32.eqz
                                                if  ;; label = @23
                                                  i32.const -2147483646
                                                  local.set 2
                                                  br 4 (;@19;)
                                                end
                                                block  ;; label = @23
                                                  local.get 1
                                                  i32.load8_u offset=17
                                                  local.tee 2
                                                  i32.const 34
                                                  i32.ne
                                                  if  ;; label = @24
                                                    local.get 2
                                                    i32.const 125
                                                    i32.eq
                                                    br_if 1 (;@23;)
                                                    i32.const -2147483632
                                                    local.set 2
                                                    br 5 (;@19;)
                                                  end
                                                  local.get 1
                                                  i32.const -64
                                                  i32.sub
                                                  local.get 6
                                                  call 31
                                                  local.get 1
                                                  i32.load offset=64
                                                  local.tee 2
                                                  i32.const -2147483627
                                                  i32.ne
                                                  br_if 3 (;@20;)
                                                  local.get 1
                                                  i32.const 84
                                                  i32.add
                                                  local.get 6
                                                  call 559
                                                  block  ;; label = @24
                                                    local.get 1
                                                    i32.load offset=84
                                                    i32.const -2147483627
                                                    i32.ne
                                                    if  ;; label = @25
                                                      local.get 1
                                                      i32.const 76
                                                      i32.add
                                                      local.get 1
                                                      i32.const 92
                                                      i32.add
                                                      i32.load
                                                      i32.store
                                                      local.get 1
                                                      local.get 1
                                                      i64.load offset=84 align=4
                                                      i64.store offset=68 align=4
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 1
                                                    i32.const -64
                                                    i32.sub
                                                    local.get 6
                                                    call 26
                                                    local.get 1
                                                    i32.load offset=64
                                                    i32.eqz
                                                    br_if 3 (;@21;)
                                                  end
                                                  local.get 1
                                                  local.get 1
                                                  i64.load offset=72
                                                  i64.store offset=36 align=4
                                                  local.get 1
                                                  local.get 1
                                                  i32.load offset=68
                                                  i32.store offset=32
                                                  br 5 (;@18;)
                                                end
                                                local.get 1
                                                i32.const 32
                                                i32.add
                                                i32.const 1048805
                                                i32.const 2
                                                call 250
                                                br 4 (;@18;)
                                              end
                                              local.get 4
                                              i64.const 10
                                              i64.store
                                              local.get 4
                                              i32.const -2147483634
                                              i32.store offset=8
                                              br 4 (;@17;)
                                            end
                                            local.get 1
                                            i64.load offset=72
                                            local.set 27
                                            local.get 1
                                            i32.const 8
                                            i32.add
                                            local.get 6
                                            call 561
                                            i32.const 1
                                            local.set 7
                                            i32.const -2147483646
                                            local.set 2
                                            local.get 1
                                            i32.load8_u offset=8
                                            i32.eqz
                                            br_if 1 (;@19;)
                                            local.get 1
                                            i32.load8_u offset=9
                                            local.tee 10
                                            i32.const 125
                                            i32.ne
                                            if  ;; label = @21
                                              i32.const -2147483639
                                              local.set 2
                                              local.get 10
                                              i32.const 44
                                              i32.ne
                                              br_if 2 (;@19;)
                                              local.get 6
                                              call 554
                                              local.get 1
                                              local.get 6
                                              call 561
                                              i32.const -2147483644
                                              local.set 2
                                              local.get 1
                                              i32.load8_u
                                              i32.eqz
                                              br_if 2 (;@19;)
                                              block  ;; label = @22
                                                local.get 1
                                                i32.load8_u offset=1
                                                local.tee 10
                                                i32.const 125
                                                i32.ne
                                                if  ;; label = @23
                                                  i32.const -2147483632
                                                  local.set 2
                                                  local.get 10
                                                  i32.const 34
                                                  i32.ne
                                                  br_if 4 (;@19;)
                                                  local.get 1
                                                  i32.const -64
                                                  i32.sub
                                                  local.get 6
                                                  call 31
                                                  local.get 1
                                                  i32.load offset=64
                                                  local.tee 2
                                                  i32.const -2147483627
                                                  i32.ne
                                                  br_if 1 (;@22;)
                                                  local.get 1
                                                  i32.const 32
                                                  i32.add
                                                  i32.const 1048805
                                                  i32.const 2
                                                  call 254
                                                  br 5 (;@18;)
                                                end
                                                i32.const -2147483629
                                                local.set 2
                                                br 3 (;@19;)
                                              end
                                              br 1 (;@20;)
                                            end
                                            local.get 1
                                            local.get 27
                                            i64.store offset=32
                                            local.get 6
                                            i32.load8_u offset=12
                                            i32.const 1
                                            i32.add
                                            local.tee 2
                                            i32.const 255
                                            i32.and
                                            local.get 2
                                            i32.ne
                                            br_if 11 (;@9;)
                                            local.get 6
                                            local.get 2
                                            i32.store8 offset=12
                                            local.get 1
                                            i32.const -64
                                            i32.sub
                                            local.get 6
                                            call 557
                                            local.get 4
                                            i32.const 8
                                            i32.add
                                            local.set 2
                                            local.get 1
                                            i32.load offset=64
                                            i32.const -2147483627
                                            i32.eq
                                            if  ;; label = @21
                                              local.get 4
                                              i64.const 5
                                              i64.store
                                              local.get 2
                                              local.get 1
                                              i64.load offset=32
                                              i64.store
                                              local.get 2
                                              i32.const 8
                                              i32.add
                                              local.get 1
                                              i32.const 40
                                              i32.add
                                              i32.load
                                              i32.store
                                              br 4 (;@17;)
                                            end
                                            local.get 1
                                            i32.const 56
                                            i32.add
                                            local.get 1
                                            i32.const 72
                                            i32.add
                                            i32.load
                                            local.tee 7
                                            i32.store
                                            local.get 1
                                            local.get 1
                                            i64.load offset=64 align=4
                                            local.tee 27
                                            i64.store offset=48
                                            local.get 2
                                            i32.const 8
                                            i32.add
                                            local.get 7
                                            i32.store
                                            local.get 2
                                            local.get 27
                                            i64.store
                                            local.get 4
                                            i64.const 10
                                            i64.store
                                            br 3 (;@17;)
                                          end
                                          local.get 1
                                          local.get 1
                                          i32.load offset=69 align=1
                                          i32.store offset=96
                                          local.get 1
                                          local.get 1
                                          i32.const 72
                                          i32.add
                                          i32.load align=1
                                          i32.store offset=99 align=1
                                          local.get 1
                                          i32.load8_u offset=68
                                          local.set 7
                                        end
                                        local.get 1
                                        i32.const 40
                                        i32.add
                                        local.get 1
                                        i32.load offset=99 align=1
                                        i32.store align=1
                                        local.get 1
                                        local.get 1
                                        i32.load offset=96
                                        i32.store offset=37 align=1
                                        local.get 1
                                        local.get 7
                                        i32.store8 offset=36
                                        local.get 1
                                        local.get 2
                                        i32.store offset=32
                                      end
                                      local.get 6
                                      i32.load8_u offset=12
                                      i32.const 1
                                      i32.add
                                      local.tee 2
                                      i32.const 255
                                      i32.and
                                      local.get 2
                                      i32.ne
                                      br_if 8 (;@9;)
                                      local.get 6
                                      local.get 2
                                      i32.store8 offset=12
                                      local.get 4
                                      local.get 1
                                      i64.load offset=32
                                      i64.store offset=8
                                      local.get 4
                                      i64.const 10
                                      i64.store
                                      local.get 4
                                      i32.const 16
                                      i32.add
                                      local.get 1
                                      i32.const 40
                                      i32.add
                                      i32.load
                                      i32.store
                                    end
                                    local.get 1
                                    i32.const 112
                                    i32.add
                                    global.set 0
                                    local.get 3
                                    i32.const -64
                                    i32.sub
                                    local.tee 1
                                    local.get 3
                                    i32.const 88
                                    i32.add
                                    i32.load
                                    i32.store
                                    local.get 3
                                    local.get 3
                                    i64.load offset=80
                                    i64.store offset=56
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 3
                                        i64.load offset=72
                                        local.tee 27
                                        i64.const 10
                                        i64.ne
                                        if  ;; label = @19
                                          local.get 3
                                          i32.const 52
                                          i32.add
                                          local.get 3
                                          i32.const 108
                                          i32.add
                                          i32.load
                                          i32.store
                                          local.get 3
                                          i32.const 44
                                          i32.add
                                          local.get 3
                                          i32.const 100
                                          i32.add
                                          i64.load align=4
                                          i64.store align=4
                                          local.get 3
                                          i32.const 32
                                          i32.add
                                          local.get 1
                                          i32.load
                                          i32.store
                                          local.get 3
                                          local.get 3
                                          i64.load offset=92 align=4
                                          i64.store offset=36 align=4
                                          local.get 3
                                          local.get 3
                                          i64.load offset=56
                                          i64.store offset=24
                                          local.get 3
                                          local.get 27
                                          i64.store offset=16
                                          local.get 3
                                          i32.const 8
                                          i32.add
                                          local.get 6
                                          call 561
                                          local.get 3
                                          i32.const 24
                                          i32.add
                                          local.set 1
                                          local.get 3
                                          i32.load8_u offset=8
                                          br_if 1 (;@18;)
                                          local.get 8
                                          i64.const 10
                                          i64.store
                                          local.get 8
                                          i32.const -2147483644
                                          i32.store offset=8
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                i32.const 5
                                                local.get 27
                                                i64.const 2
                                                i64.sub
                                                local.tee 27
                                                i32.wrap_i64
                                                local.get 27
                                                i64.const 8
                                                i64.ge_u
                                                select
                                                br_table 5 (;@17;) 5 (;@17;) 5 (;@17;) 5 (;@17;) 5 (;@17;) 1 (;@21;) 2 (;@20;) 0 (;@22;)
                                              end
                                              local.get 3
                                              i32.load offset=24
                                              local.tee 2
                                              i32.const -2147483648
                                              i32.eq
                                              br_if 4 (;@17;)
                                              local.get 1
                                              call 164
                                              local.get 2
                                              i32.eqz
                                              br_if 4 (;@17;)
                                              local.get 3
                                              i32.load offset=28
                                              local.get 2
                                              i32.const 4
                                              i32.shl
                                              i32.const 4
                                              call 366
                                              br 4 (;@17;)
                                            end
                                            local.get 3
                                            i32.load offset=40
                                            local.tee 1
                                            i32.eqz
                                            br_if 3 (;@17;)
                                            local.get 3
                                            i32.load offset=44
                                            local.get 1
                                            i32.const 1
                                            call 366
                                            br 3 (;@17;)
                                          end
                                          local.get 3
                                          i32.load offset=24
                                          local.tee 2
                                          i32.const -2147483648
                                          i32.eq
                                          br_if 2 (;@17;)
                                          local.get 1
                                          call 164
                                          local.get 2
                                          i32.eqz
                                          br_if 2 (;@17;)
                                          local.get 3
                                          i32.load offset=28
                                          local.get 2
                                          i32.const 4
                                          i32.shl
                                          i32.const 4
                                          call 366
                                          br 2 (;@17;)
                                        end
                                        local.get 8
                                        local.get 3
                                        i64.load offset=56
                                        i64.store offset=8
                                        local.get 8
                                        i64.const 10
                                        i64.store
                                        local.get 8
                                        i32.const 16
                                        i32.add
                                        local.get 1
                                        i32.load
                                        i32.store
                                        br 1 (;@17;)
                                      end
                                      local.get 3
                                      i32.load8_u offset=9
                                      i32.const 125
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 8
                                        i64.const 10
                                        i64.store
                                        local.get 8
                                        i32.const -2147483637
                                        i32.store offset=8
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              i32.const 5
                                              local.get 27
                                              i64.const 2
                                              i64.sub
                                              local.tee 27
                                              i32.wrap_i64
                                              local.get 27
                                              i64.const 8
                                              i64.ge_u
                                              select
                                              br_table 4 (;@17;) 4 (;@17;) 4 (;@17;) 4 (;@17;) 4 (;@17;) 1 (;@20;) 2 (;@19;) 0 (;@21;)
                                            end
                                            local.get 3
                                            i32.load offset=24
                                            local.tee 2
                                            i32.const -2147483648
                                            i32.eq
                                            br_if 3 (;@17;)
                                            local.get 1
                                            call 164
                                            local.get 2
                                            i32.eqz
                                            br_if 3 (;@17;)
                                            local.get 3
                                            i32.load offset=28
                                            local.get 2
                                            i32.const 4
                                            i32.shl
                                            i32.const 4
                                            call 366
                                            br 3 (;@17;)
                                          end
                                          local.get 3
                                          i32.load offset=40
                                          local.tee 1
                                          i32.eqz
                                          br_if 2 (;@17;)
                                          local.get 3
                                          i32.load offset=44
                                          local.get 1
                                          i32.const 1
                                          call 366
                                          br 2 (;@17;)
                                        end
                                        local.get 3
                                        i32.load offset=24
                                        local.tee 2
                                        i32.const -2147483648
                                        i32.eq
                                        br_if 1 (;@17;)
                                        local.get 1
                                        call 164
                                        local.get 2
                                        i32.eqz
                                        br_if 1 (;@17;)
                                        local.get 3
                                        i32.load offset=28
                                        local.get 2
                                        i32.const 4
                                        i32.shl
                                        i32.const 4
                                        call 366
                                        br 1 (;@17;)
                                      end
                                      local.get 6
                                      call 554
                                      local.get 8
                                      i32.const 32
                                      i32.add
                                      local.get 3
                                      i32.const 48
                                      i32.add
                                      i64.load
                                      i64.store
                                      local.get 8
                                      i32.const 24
                                      i32.add
                                      local.get 3
                                      i32.const 40
                                      i32.add
                                      i64.load
                                      i64.store
                                      local.get 8
                                      i32.const 16
                                      i32.add
                                      local.get 3
                                      i32.const 32
                                      i32.add
                                      i64.load
                                      i64.store
                                      local.get 8
                                      i32.const 8
                                      i32.add
                                      local.get 3
                                      i32.const 24
                                      i32.add
                                      i64.load
                                      i64.store
                                      local.get 8
                                      local.get 3
                                      i64.load offset=16
                                      i64.store
                                    end
                                    local.get 3
                                    i32.const 112
                                    i32.add
                                    global.set 0
                                    br 4 (;@12;)
                                  end
                                  global.get 0
                                  i32.const 112
                                  i32.sub
                                  local.tee 4
                                  global.set 0
                                  local.get 4
                                  i32.const 72
                                  i32.add
                                  local.set 7
                                  global.get 0
                                  i32.const 112
                                  i32.sub
                                  local.tee 2
                                  global.set 0
                                  local.get 2
                                  i32.const 32
                                  i32.add
                                  local.get 6
                                  call 561
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load8_u offset=32
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 7
                                      i64.const 10
                                      i64.store
                                      local.get 7
                                      i32.const -2147483644
                                      i32.store offset=8
                                      br 1 (;@16;)
                                    end
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                local.get 2
                                                i32.load8_u offset=33
                                                i32.const 123
                                                i32.eq
                                                if  ;; label = @23
                                                  local.get 6
                                                  i32.load8_u offset=12
                                                  local.tee 1
                                                  if  ;; label = @24
                                                    local.get 6
                                                    local.get 1
                                                    i32.const 1
                                                    i32.sub
                                                    local.tee 9
                                                    i32.store8 offset=12
                                                    local.get 9
                                                    i32.const 255
                                                    i32.and
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 7
                                                      i64.const 10
                                                      i64.store
                                                      local.get 7
                                                      i32.const -2147483628
                                                      i32.store offset=8
                                                      br 9 (;@16;)
                                                    end
                                                    local.get 6
                                                    call 554
                                                    local.get 2
                                                    i32.const 1
                                                    i32.store8 offset=76
                                                    local.get 2
                                                    local.get 6
                                                    i32.store offset=72
                                                    local.get 2
                                                    i32.const 24
                                                    i32.add
                                                    local.get 6
                                                    call 561
                                                    local.get 2
                                                    i32.load8_u offset=24
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      i32.const -2147483646
                                                      local.set 3
                                                      br 6 (;@19;)
                                                    end
                                                    local.get 2
                                                    i32.load8_u offset=25
                                                    local.tee 9
                                                    i32.const 125
                                                    i32.eq
                                                    if  ;; label = @25
                                                      i32.const 3
                                                      local.set 10
                                                      i32.const 2
                                                      local.set 11
                                                      i64.const 2
                                                      local.set 27
                                                      br 8 (;@17;)
                                                    end
                                                    local.get 2
                                                    i32.const 0
                                                    i32.store8 offset=76
                                                    i32.const -2147483632
                                                    local.set 3
                                                    local.get 9
                                                    i32.const 34
                                                    i32.ne
                                                    br_if 5 (;@19;)
                                                    local.get 2
                                                    i32.const 88
                                                    i32.add
                                                    local.get 6
                                                    call 49
                                                    local.get 2
                                                    i32.load8_u offset=92
                                                    local.set 9
                                                    local.get 2
                                                    i32.load offset=88
                                                    local.tee 1
                                                    i32.const -2147483627
                                                    i32.ne
                                                    br_if 4 (;@20;)
                                                    block  ;; label = @25
                                                      block (result i64)  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              local.get 9
                                                              i32.const 1
                                                              i32.sub
                                                              br_table 0 (;@29;) 2 (;@27;) 1 (;@28;)
                                                            end
                                                            local.get 2
                                                            i32.const 88
                                                            i32.add
                                                            local.get 2
                                                            i32.const 72
                                                            i32.add
                                                            call 118
                                                            local.get 2
                                                            i32.load offset=96
                                                            local.set 13
                                                            local.get 2
                                                            i32.load offset=92
                                                            local.set 11
                                                            local.get 2
                                                            i32.load offset=88
                                                            local.tee 1
                                                            i32.const -2147483627
                                                            i32.ne
                                                            br_if 7 (;@21;)
                                                            i32.const 3
                                                            local.set 10
                                                            i64.const 2
                                                            br 2 (;@26;)
                                                          end
                                                          local.get 2
                                                          i32.const 88
                                                          i32.add
                                                          local.get 2
                                                          i32.const 72
                                                          i32.add
                                                          call 113
                                                          local.get 2
                                                          i32.load offset=88
                                                          br_if 2 (;@25;)
                                                          local.get 2
                                                          i64.load offset=104
                                                          local.set 28
                                                          i32.const 2
                                                          local.set 11
                                                          i32.const 3
                                                          local.set 10
                                                          local.get 2
                                                          i64.load offset=96
                                                          br 1 (;@26;)
                                                        end
                                                        local.get 2
                                                        i32.const 88
                                                        i32.add
                                                        local.get 2
                                                        i32.const 72
                                                        i32.add
                                                        call 121
                                                        local.get 2
                                                        i32.load8_u offset=92
                                                        local.set 10
                                                        local.get 2
                                                        i32.load offset=88
                                                        local.tee 1
                                                        i32.const -2147483627
                                                        i32.ne
                                                        br_if 4 (;@22;)
                                                        i32.const 2
                                                        local.set 11
                                                        i64.const 2
                                                      end
                                                      local.set 27
                                                      local.get 2
                                                      i32.const 16
                                                      i32.add
                                                      local.get 6
                                                      call 561
                                                      local.get 2
                                                      i32.load8_u offset=16
                                                      i32.eqz
                                                      if  ;; label = @26
                                                        i32.const -2147483646
                                                        local.set 3
                                                        br 7 (;@19;)
                                                      end
                                                      local.get 2
                                                      i32.load8_u offset=17
                                                      local.set 1
                                                      loop  ;; label = @26
                                                        local.get 1
                                                        i32.const 255
                                                        i32.and
                                                        local.tee 1
                                                        i32.const 44
                                                        i32.ne
                                                        if  ;; label = @27
                                                          i32.const -2147483639
                                                          local.set 3
                                                          local.get 1
                                                          i32.const 125
                                                          i32.ne
                                                          br_if 8 (;@19;)
                                                          br 10 (;@17;)
                                                        end
                                                        local.get 6
                                                        call 554
                                                        local.get 2
                                                        i32.const 8
                                                        i32.add
                                                        local.get 6
                                                        call 561
                                                        local.get 2
                                                        i32.load8_u offset=8
                                                        i32.eqz
                                                        if  ;; label = @27
                                                          i32.const -2147483644
                                                          local.set 3
                                                          br 8 (;@19;)
                                                        end
                                                        local.get 2
                                                        i32.load8_u offset=9
                                                        local.tee 1
                                                        i32.const 34
                                                        i32.ne
                                                        if  ;; label = @27
                                                          local.get 1
                                                          i32.const 125
                                                          i32.ne
                                                          br_if 8 (;@19;)
                                                          i32.const -2147483629
                                                          local.set 3
                                                          br 8 (;@19;)
                                                        end
                                                        local.get 2
                                                        i32.const 88
                                                        i32.add
                                                        local.get 6
                                                        call 49
                                                        local.get 2
                                                        i32.load8_u offset=92
                                                        local.set 9
                                                        local.get 2
                                                        i32.load offset=88
                                                        local.tee 1
                                                        i32.const -2147483627
                                                        i32.ne
                                                        br_if 6 (;@20;)
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                local.get 9
                                                                i32.const 1
                                                                i32.sub
                                                                br_table 1 (;@29;) 2 (;@28;) 0 (;@30;)
                                                              end
                                                              local.get 27
                                                              i64.const 2
                                                              i64.ne
                                                              if  ;; label = @30
                                                                local.get 2
                                                                i32.const 40
                                                                i32.add
                                                                i32.const 1049078
                                                                i32.const 11
                                                                call 254
                                                                br 12 (;@18;)
                                                              end
                                                              local.get 2
                                                              i32.const 88
                                                              i32.add
                                                              local.get 2
                                                              i32.const 72
                                                              i32.add
                                                              call 113
                                                              local.get 2
                                                              i32.load offset=88
                                                              br_if 4 (;@25;)
                                                              local.get 2
                                                              i64.load offset=104
                                                              local.set 28
                                                              local.get 2
                                                              i64.load offset=96
                                                              local.set 27
                                                              br 2 (;@27;)
                                                            end
                                                            local.get 11
                                                            i32.const 2
                                                            i32.ne
                                                            if  ;; label = @29
                                                              local.get 2
                                                              i32.const 40
                                                              i32.add
                                                              i32.const 1049089
                                                              i32.const 5
                                                              call 254
                                                              br 11 (;@18;)
                                                            end
                                                            local.get 2
                                                            i32.const 88
                                                            i32.add
                                                            local.get 2
                                                            i32.const 72
                                                            i32.add
                                                            call 118
                                                            local.get 2
                                                            i32.load offset=96
                                                            local.set 13
                                                            local.get 2
                                                            i32.load offset=92
                                                            local.set 11
                                                            local.get 2
                                                            i32.load offset=88
                                                            local.tee 1
                                                            i32.const -2147483627
                                                            i32.eq
                                                            br_if 1 (;@27;)
                                                            br 7 (;@21;)
                                                          end
                                                          local.get 10
                                                          i32.const 3
                                                          i32.ne
                                                          if  ;; label = @28
                                                            local.get 2
                                                            i32.const 40
                                                            i32.add
                                                            i32.const 1049094
                                                            i32.const 9
                                                            call 254
                                                            br 10 (;@18;)
                                                          end
                                                          local.get 2
                                                          i32.const 88
                                                          i32.add
                                                          local.get 2
                                                          i32.const 72
                                                          i32.add
                                                          call 121
                                                          local.get 2
                                                          i32.load8_u offset=92
                                                          local.set 10
                                                          local.get 2
                                                          i32.load offset=88
                                                          local.tee 1
                                                          i32.const -2147483627
                                                          i32.ne
                                                          br_if 5 (;@22;)
                                                        end
                                                        local.get 2
                                                        local.get 6
                                                        call 561
                                                        local.get 2
                                                        i32.load8_u offset=1
                                                        local.set 1
                                                        local.get 2
                                                        i32.load8_u
                                                        br_if 0 (;@26;)
                                                      end
                                                      i32.const -2147483646
                                                      local.set 3
                                                      br 6 (;@19;)
                                                    end
                                                    local.get 2
                                                    local.get 2
                                                    i64.load offset=96
                                                    i64.store offset=44 align=4
                                                    local.get 2
                                                    local.get 2
                                                    i32.load offset=92
                                                    i32.store offset=40
                                                    br 6 (;@18;)
                                                  end
                                                  br 13 (;@10;)
                                                end
                                                local.get 7
                                                i64.const 10
                                                i64.store
                                                local.get 7
                                                i32.const -2147483634
                                                i32.store offset=8
                                                br 6 (;@16;)
                                              end
                                              local.get 2
                                              i32.const 48
                                              i32.add
                                              local.get 2
                                              i32.const 96
                                              i32.add
                                              i32.load align=1
                                              i32.store align=1
                                              local.get 2
                                              local.get 2
                                              i32.load offset=93 align=1
                                              i32.store offset=45 align=1
                                              local.get 2
                                              local.get 10
                                              i32.store8 offset=44
                                              local.get 2
                                              local.get 1
                                              i32.store offset=40
                                              br 3 (;@18;)
                                            end
                                            local.get 2
                                            local.get 13
                                            i32.store offset=48
                                            local.get 2
                                            local.get 11
                                            i32.store offset=44
                                            local.get 2
                                            local.get 1
                                            i32.store offset=40
                                            br 2 (;@18;)
                                          end
                                          local.get 1
                                          local.set 3
                                          local.get 2
                                          local.get 2
                                          i32.load offset=93 align=1
                                          i32.store offset=80
                                          local.get 2
                                          local.get 2
                                          i32.const 96
                                          i32.add
                                          i32.load align=1
                                          i32.store offset=83 align=1
                                        end
                                        local.get 2
                                        i32.const 48
                                        i32.add
                                        local.get 2
                                        i32.load offset=83 align=1
                                        i32.store align=1
                                        local.get 2
                                        local.get 2
                                        i32.load offset=80
                                        i32.store offset=45 align=1
                                        local.get 2
                                        local.get 9
                                        i32.store8 offset=44
                                        local.get 2
                                        local.get 3
                                        i32.store offset=40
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
                                      br_if 8 (;@9;)
                                      local.get 6
                                      local.get 1
                                      i32.store8 offset=12
                                      local.get 7
                                      local.get 2
                                      i64.load offset=40
                                      i64.store offset=8
                                      local.get 7
                                      i64.const 10
                                      i64.store
                                      local.get 7
                                      i32.const 16
                                      i32.add
                                      local.get 2
                                      i32.const 48
                                      i32.add
                                      i32.load
                                      i32.store
                                      br 1 (;@16;)
                                    end
                                    local.get 2
                                    local.get 28
                                    i64.store offset=48
                                    local.get 2
                                    local.get 27
                                    i64.const 0
                                    local.get 27
                                    i64.const 2
                                    i64.ne
                                    select
                                    i64.store offset=40
                                    local.get 6
                                    i32.load8_u offset=12
                                    i32.const 1
                                    i32.add
                                    local.tee 1
                                    i32.const 255
                                    i32.and
                                    local.get 1
                                    i32.ne
                                    br_if 7 (;@9;)
                                    local.get 6
                                    local.get 1
                                    i32.store8 offset=12
                                    local.get 2
                                    i32.const 88
                                    i32.add
                                    local.get 6
                                    call 557
                                    local.get 2
                                    i32.load offset=88
                                    i32.const -2147483627
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 7
                                      i64.const 6
                                      i64.store
                                      local.get 7
                                      local.get 2
                                      i64.load offset=40
                                      i64.store offset=8
                                      local.get 7
                                      local.get 13
                                      i32.store offset=28
                                      local.get 7
                                      local.get 28
                                      i64.const 32
                                      i64.shr_u
                                      i64.store32 offset=20
                                      local.get 7
                                      i32.const 16
                                      i32.add
                                      local.get 2
                                      i32.const 48
                                      i32.add
                                      i32.load
                                      i32.store
                                      local.get 7
                                      local.get 11
                                      i32.const 0
                                      local.get 11
                                      i32.const 2
                                      i32.ne
                                      select
                                      i32.store offset=24
                                      local.get 7
                                      i32.const 2
                                      local.get 10
                                      local.get 10
                                      i32.const 3
                                      i32.eq
                                      select
                                      i32.store8 offset=32
                                      br 1 (;@16;)
                                    end
                                    local.get 2
                                    i32.const -64
                                    i32.sub
                                    local.get 2
                                    i32.const 96
                                    i32.add
                                    i32.load
                                    local.tee 1
                                    i32.store
                                    local.get 2
                                    local.get 2
                                    i64.load offset=88 align=4
                                    local.tee 27
                                    i64.store offset=56
                                    local.get 7
                                    i32.const 16
                                    i32.add
                                    local.get 1
                                    i32.store
                                    local.get 7
                                    local.get 27
                                    i64.store offset=8
                                    local.get 7
                                    i64.const 10
                                    i64.store
                                  end
                                  local.get 2
                                  i32.const 112
                                  i32.add
                                  global.set 0
                                  local.get 4
                                  i32.const -64
                                  i32.sub
                                  local.tee 1
                                  local.get 4
                                  i32.const 88
                                  i32.add
                                  i32.load
                                  i32.store
                                  local.get 4
                                  local.get 4
                                  i64.load offset=80
                                  i64.store offset=56
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 4
                                      i64.load offset=72
                                      local.tee 27
                                      i64.const 10
                                      i64.ne
                                      if  ;; label = @18
                                        local.get 4
                                        i32.const 52
                                        i32.add
                                        local.get 4
                                        i32.const 108
                                        i32.add
                                        i32.load
                                        i32.store
                                        local.get 4
                                        i32.const 44
                                        i32.add
                                        local.get 4
                                        i32.const 100
                                        i32.add
                                        i64.load align=4
                                        i64.store align=4
                                        local.get 4
                                        i32.const 32
                                        i32.add
                                        local.get 1
                                        i32.load
                                        i32.store
                                        local.get 4
                                        local.get 4
                                        i64.load offset=92 align=4
                                        i64.store offset=36 align=4
                                        local.get 4
                                        local.get 4
                                        i64.load offset=56
                                        i64.store offset=24
                                        local.get 4
                                        local.get 27
                                        i64.store offset=16
                                        local.get 4
                                        i32.const 8
                                        i32.add
                                        local.get 6
                                        call 561
                                        local.get 4
                                        i32.const 24
                                        i32.add
                                        local.set 1
                                        local.get 4
                                        i32.load8_u offset=8
                                        br_if 1 (;@17;)
                                        local.get 8
                                        i64.const 10
                                        i64.store
                                        local.get 8
                                        i32.const -2147483644
                                        i32.store offset=8
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              i32.const 5
                                              local.get 27
                                              i64.const 2
                                              i64.sub
                                              local.tee 27
                                              i32.wrap_i64
                                              local.get 27
                                              i64.const 8
                                              i64.ge_u
                                              select
                                              br_table 5 (;@16;) 5 (;@16;) 5 (;@16;) 5 (;@16;) 5 (;@16;) 1 (;@20;) 2 (;@19;) 0 (;@21;)
                                            end
                                            local.get 4
                                            i32.load offset=24
                                            local.tee 3
                                            i32.const -2147483648
                                            i32.eq
                                            br_if 4 (;@16;)
                                            local.get 1
                                            call 164
                                            local.get 3
                                            i32.eqz
                                            br_if 4 (;@16;)
                                            local.get 4
                                            i32.load offset=28
                                            local.get 3
                                            i32.const 4
                                            i32.shl
                                            i32.const 4
                                            call 366
                                            br 4 (;@16;)
                                          end
                                          local.get 4
                                          i32.load offset=40
                                          local.tee 1
                                          i32.eqz
                                          br_if 3 (;@16;)
                                          local.get 4
                                          i32.load offset=44
                                          local.get 1
                                          i32.const 1
                                          call 366
                                          br 3 (;@16;)
                                        end
                                        local.get 4
                                        i32.load offset=24
                                        local.tee 3
                                        i32.const -2147483648
                                        i32.eq
                                        br_if 2 (;@16;)
                                        local.get 1
                                        call 164
                                        local.get 3
                                        i32.eqz
                                        br_if 2 (;@16;)
                                        local.get 4
                                        i32.load offset=28
                                        local.get 3
                                        i32.const 4
                                        i32.shl
                                        i32.const 4
                                        call 366
                                        br 2 (;@16;)
                                      end
                                      local.get 8
                                      local.get 4
                                      i64.load offset=56
                                      i64.store offset=8
                                      local.get 8
                                      i64.const 10
                                      i64.store
                                      local.get 8
                                      i32.const 16
                                      i32.add
                                      local.get 1
                                      i32.load
                                      i32.store
                                      br 1 (;@16;)
                                    end
                                    local.get 4
                                    i32.load8_u offset=9
                                    i32.const 125
                                    i32.ne
                                    if  ;; label = @17
                                      local.get 8
                                      i64.const 10
                                      i64.store
                                      local.get 8
                                      i32.const -2147483637
                                      i32.store offset=8
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            i32.const 5
                                            local.get 27
                                            i64.const 2
                                            i64.sub
                                            local.tee 27
                                            i32.wrap_i64
                                            local.get 27
                                            i64.const 8
                                            i64.ge_u
                                            select
                                            br_table 4 (;@16;) 4 (;@16;) 4 (;@16;) 4 (;@16;) 4 (;@16;) 1 (;@19;) 2 (;@18;) 0 (;@20;)
                                          end
                                          local.get 4
                                          i32.load offset=24
                                          local.tee 3
                                          i32.const -2147483648
                                          i32.eq
                                          br_if 3 (;@16;)
                                          local.get 1
                                          call 164
                                          local.get 3
                                          i32.eqz
                                          br_if 3 (;@16;)
                                          local.get 4
                                          i32.load offset=28
                                          local.get 3
                                          i32.const 4
                                          i32.shl
                                          i32.const 4
                                          call 366
                                          br 3 (;@16;)
                                        end
                                        local.get 4
                                        i32.load offset=40
                                        local.tee 1
                                        i32.eqz
                                        br_if 2 (;@16;)
                                        local.get 4
                                        i32.load offset=44
                                        local.get 1
                                        i32.const 1
                                        call 366
                                        br 2 (;@16;)
                                      end
                                      local.get 4
                                      i32.load offset=24
                                      local.tee 3
                                      i32.const -2147483648
                                      i32.eq
                                      br_if 1 (;@16;)
                                      local.get 1
                                      call 164
                                      local.get 3
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 4
                                      i32.load offset=28
                                      local.get 3
                                      i32.const 4
                                      i32.shl
                                      i32.const 4
                                      call 366
                                      br 1 (;@16;)
                                    end
                                    local.get 6
                                    call 554
                                    local.get 8
                                    i32.const 32
                                    i32.add
                                    local.get 4
                                    i32.const 48
                                    i32.add
                                    i64.load
                                    i64.store
                                    local.get 8
                                    i32.const 24
                                    i32.add
                                    local.get 4
                                    i32.const 40
                                    i32.add
                                    i64.load
                                    i64.store
                                    local.get 8
                                    i32.const 16
                                    i32.add
                                    local.get 4
                                    i32.const 32
                                    i32.add
                                    i64.load
                                    i64.store
                                    local.get 8
                                    i32.const 8
                                    i32.add
                                    local.get 4
                                    i32.const 24
                                    i32.add
                                    i64.load
                                    i64.store
                                    local.get 8
                                    local.get 4
                                    i64.load offset=16
                                    i64.store
                                  end
                                  local.get 4
                                  i32.const 112
                                  i32.add
                                  global.set 0
                                  br 3 (;@12;)
                                end
                                global.get 0
                                i32.const 112
                                i32.sub
                                local.tee 4
                                global.set 0
                                local.get 4
                                i32.const 72
                                i32.add
                                local.set 9
                                global.get 0
                                i32.const 144
                                i32.sub
                                local.tee 2
                                global.set 0
                                local.get 2
                                i32.const 32
                                i32.add
                                local.get 6
                                call 561
                                block  ;; label = @15
                                  local.get 2
                                  i32.load8_u offset=32
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 9
                                    i64.const 10
                                    i64.store
                                    local.get 9
                                    i32.const -2147483644
                                    i32.store offset=8
                                    br 1 (;@15;)
                                  end
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      local.get 2
                                                      i32.load8_u offset=33
                                                      i32.const 123
                                                      i32.eq
                                                      if  ;; label = @26
                                                        local.get 6
                                                        i32.load8_u offset=12
                                                        local.tee 1
                                                        if  ;; label = @27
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
                                                            local.get 9
                                                            i64.const 10
                                                            i64.store
                                                            local.get 9
                                                            i32.const -2147483628
                                                            i32.store offset=8
                                                            br 13 (;@15;)
                                                          end
                                                          local.get 6
                                                          call 554
                                                          local.get 2
                                                          i32.const 1
                                                          i32.store8 offset=112
                                                          local.get 2
                                                          local.get 6
                                                          i32.store offset=108
                                                          local.get 2
                                                          i32.const 24
                                                          i32.add
                                                          local.get 6
                                                          call 561
                                                          i32.const -2147483646
                                                          local.set 3
                                                          local.get 2
                                                          i32.load8_u offset=24
                                                          i32.eqz
                                                          if  ;; label = @28
                                                            i32.const -2147483648
                                                            local.set 7
                                                            br 7 (;@21;)
                                                          end
                                                          local.get 2
                                                          i32.load8_u offset=25
                                                          local.tee 1
                                                          i32.const 125
                                                          i32.eq
                                                          if  ;; label = @28
                                                            i32.const 2
                                                            local.set 10
                                                            i64.const 2
                                                            local.set 27
                                                            i32.const -2147483648
                                                            local.set 7
                                                            br 8 (;@20;)
                                                          end
                                                          local.get 2
                                                          i32.const 0
                                                          i32.store8 offset=112
                                                          local.get 1
                                                          i32.const 34
                                                          i32.ne
                                                          if  ;; label = @28
                                                            i32.const -2147483648
                                                            local.set 7
                                                            i32.const -2147483632
                                                            local.set 3
                                                            br 7 (;@21;)
                                                          end
                                                          local.get 2
                                                          i32.const 56
                                                          i32.add
                                                          local.get 6
                                                          call 28
                                                          local.get 2
                                                          i32.load8_u offset=60
                                                          local.set 13
                                                          local.get 2
                                                          i32.load offset=56
                                                          local.tee 1
                                                          i32.const -2147483627
                                                          i32.ne
                                                          if  ;; label = @28
                                                            i32.const -2147483648
                                                            local.set 7
                                                            br 6 (;@22;)
                                                          end
                                                          block (result i64)  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  local.get 13
                                                                  i32.const 1
                                                                  i32.sub
                                                                  br_table 0 (;@31;) 2 (;@29;) 1 (;@30;)
                                                                end
                                                                local.get 2
                                                                i32.const 56
                                                                i32.add
                                                                local.get 2
                                                                i32.const 108
                                                                i32.add
                                                                call 113
                                                                local.get 2
                                                                i32.load offset=56
                                                                if  ;; label = @31
                                                                  i32.const -2147483648
                                                                  local.set 7
                                                                  br 12 (;@19;)
                                                                end
                                                                local.get 2
                                                                i64.load offset=72
                                                                local.set 28
                                                                i32.const 2
                                                                local.set 10
                                                                i32.const -2147483648
                                                                local.set 7
                                                                local.get 2
                                                                i64.load offset=64
                                                                br 2 (;@28;)
                                                              end
                                                              local.get 2
                                                              i32.const 116
                                                              i32.add
                                                              local.get 6
                                                              call 559
                                                              local.get 2
                                                              i32.load offset=116
                                                              i32.const -2147483627
                                                              i32.ne
                                                              br_if 5 (;@24;)
                                                              local.get 2
                                                              i32.const 56
                                                              i32.add
                                                              local.get 6
                                                              call 29
                                                              local.get 2
                                                              i32.load offset=60
                                                              local.set 7
                                                              local.get 2
                                                              i32.load offset=64
                                                              local.set 11
                                                              local.get 2
                                                              i32.load offset=68
                                                              local.set 17
                                                              local.get 2
                                                              i32.load offset=56
                                                              br_if 6 (;@23;)
                                                              i32.const 2
                                                              local.set 10
                                                              i64.const 2
                                                              br 1 (;@28;)
                                                            end
                                                            local.get 2
                                                            i32.const 56
                                                            i32.add
                                                            local.get 2
                                                            i32.const 108
                                                            i32.add
                                                            call 118
                                                            local.get 2
                                                            i32.load offset=64
                                                            local.set 19
                                                            local.get 2
                                                            i32.load offset=60
                                                            local.set 10
                                                            i32.const -2147483648
                                                            local.set 7
                                                            local.get 2
                                                            i32.load offset=56
                                                            local.tee 1
                                                            i32.const -2147483627
                                                            i32.ne
                                                            br_if 3 (;@25;)
                                                            i64.const 2
                                                          end
                                                          local.set 27
                                                          local.get 2
                                                          i32.const 16
                                                          i32.add
                                                          local.get 6
                                                          call 561
                                                          local.get 2
                                                          i32.load8_u offset=16
                                                          i32.eqz
                                                          br_if 6 (;@21;)
                                                          local.get 2
                                                          i32.load8_u offset=17
                                                          local.set 1
                                                          loop  ;; label = @28
                                                            local.get 1
                                                            i32.const 255
                                                            i32.and
                                                            local.tee 1
                                                            i32.const 44
                                                            i32.ne
                                                            if  ;; label = @29
                                                              i32.const -2147483639
                                                              local.set 3
                                                              local.get 1
                                                              i32.const 125
                                                              i32.ne
                                                              br_if 8 (;@21;)
                                                              br 9 (;@20;)
                                                            end
                                                            local.get 6
                                                            call 554
                                                            local.get 2
                                                            i32.const 8
                                                            i32.add
                                                            local.get 6
                                                            call 561
                                                            local.get 2
                                                            i32.load8_u offset=8
                                                            i32.eqz
                                                            if  ;; label = @29
                                                              i32.const -2147483644
                                                              local.set 3
                                                              br 8 (;@21;)
                                                            end
                                                            local.get 2
                                                            i32.load8_u offset=9
                                                            local.tee 1
                                                            i32.const 34
                                                            i32.ne
                                                            if  ;; label = @29
                                                              i32.const -2147483629
                                                              local.set 3
                                                              local.get 1
                                                              i32.const 125
                                                              i32.eq
                                                              br_if 8 (;@21;)
                                                              i32.const -2147483632
                                                              local.set 3
                                                              br 8 (;@21;)
                                                            end
                                                            local.get 2
                                                            i32.const 56
                                                            i32.add
                                                            local.get 6
                                                            call 28
                                                            local.get 2
                                                            i32.load8_u offset=60
                                                            local.set 13
                                                            local.get 2
                                                            i32.load offset=56
                                                            local.tee 1
                                                            i32.const -2147483627
                                                            i32.ne
                                                            br_if 6 (;@22;)
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    local.get 13
                                                                    i32.const 1
                                                                    i32.sub
                                                                    br_table 1 (;@31;) 2 (;@30;) 0 (;@32;)
                                                                  end
                                                                  local.get 7
                                                                  i32.const -2147483648
                                                                  i32.ne
                                                                  if  ;; label = @32
                                                                    local.get 2
                                                                    i32.const 40
                                                                    i32.add
                                                                    i32.const 1049103
                                                                    i32.const 4
                                                                    call 254
                                                                    local.get 7
                                                                    br_if 15 (;@17;)
                                                                    br 16 (;@16;)
                                                                  end
                                                                  local.get 2
                                                                  i32.const 116
                                                                  i32.add
                                                                  local.get 6
                                                                  call 559
                                                                  local.get 2
                                                                  i32.load offset=116
                                                                  i32.const -2147483627
                                                                  i32.ne
                                                                  br_if 7 (;@24;)
                                                                  local.get 2
                                                                  i32.const 56
                                                                  i32.add
                                                                  local.get 6
                                                                  call 29
                                                                  local.get 2
                                                                  i32.load offset=60
                                                                  local.set 7
                                                                  local.get 2
                                                                  i32.load offset=64
                                                                  local.set 11
                                                                  local.get 2
                                                                  i32.load offset=68
                                                                  local.set 17
                                                                  local.get 2
                                                                  i32.load offset=56
                                                                  i32.eqz
                                                                  br_if 2 (;@29;)
                                                                  br 8 (;@23;)
                                                                end
                                                                local.get 27
                                                                i64.const 2
                                                                i64.ne
                                                                if  ;; label = @31
                                                                  local.get 2
                                                                  i32.const 40
                                                                  i32.add
                                                                  i32.const 1049078
                                                                  i32.const 11
                                                                  call 254
                                                                  br 13 (;@18;)
                                                                end
                                                                local.get 2
                                                                i32.const 56
                                                                i32.add
                                                                local.get 2
                                                                i32.const 108
                                                                i32.add
                                                                call 113
                                                                local.get 2
                                                                i32.load offset=56
                                                                br_if 11 (;@19;)
                                                                local.get 2
                                                                i64.load offset=72
                                                                local.set 28
                                                                local.get 2
                                                                i64.load offset=64
                                                                local.set 27
                                                                br 1 (;@29;)
                                                              end
                                                              local.get 10
                                                              i32.const 2
                                                              i32.ne
                                                              if  ;; label = @30
                                                                local.get 2
                                                                i32.const 40
                                                                i32.add
                                                                i32.const 1049089
                                                                i32.const 5
                                                                call 254
                                                                br 12 (;@18;)
                                                              end
                                                              local.get 2
                                                              i32.const 56
                                                              i32.add
                                                              local.get 2
                                                              i32.const 108
                                                              i32.add
                                                              call 118
                                                              local.get 2
                                                              i32.load offset=64
                                                              local.set 19
                                                              local.get 2
                                                              i32.load offset=60
                                                              local.set 10
                                                              local.get 2
                                                              i32.load offset=56
                                                              local.tee 1
                                                              i32.const -2147483627
                                                              i32.ne
                                                              br_if 4 (;@25;)
                                                            end
                                                            local.get 2
                                                            local.get 6
                                                            call 561
                                                            local.get 2
                                                            i32.load8_u offset=1
                                                            local.set 1
                                                            local.get 2
                                                            i32.load8_u
                                                            br_if 0 (;@28;)
                                                          end
                                                          br 6 (;@21;)
                                                        end
                                                        br 16 (;@10;)
                                                      end
                                                      local.get 9
                                                      i64.const 10
                                                      i64.store
                                                      local.get 9
                                                      i32.const -2147483634
                                                      i32.store offset=8
                                                      br 10 (;@15;)
                                                    end
                                                    local.get 2
                                                    local.get 19
                                                    i32.store offset=48
                                                    local.get 2
                                                    local.get 10
                                                    i32.store offset=44
                                                    local.get 2
                                                    local.get 1
                                                    i32.store offset=40
                                                    br 6 (;@18;)
                                                  end
                                                  local.get 2
                                                  i32.const 136
                                                  i32.add
                                                  local.get 2
                                                  i32.const 124
                                                  i32.add
                                                  i32.load
                                                  local.tee 1
                                                  i32.store
                                                  local.get 2
                                                  local.get 2
                                                  i64.load offset=116 align=4
                                                  local.tee 27
                                                  i64.store offset=128
                                                  local.get 2
                                                  i32.const 60
                                                  i32.add
                                                  local.tee 3
                                                  i32.const 8
                                                  i32.add
                                                  local.get 1
                                                  i32.store
                                                  local.get 3
                                                  local.get 27
                                                  i64.store align=4
                                                  local.get 2
                                                  i32.load offset=60
                                                  local.set 7
                                                  local.get 2
                                                  i32.load offset=64
                                                  local.set 11
                                                  local.get 2
                                                  i32.load offset=68
                                                  local.set 17
                                                end
                                                local.get 2
                                                local.get 17
                                                i32.store offset=48
                                                local.get 2
                                                local.get 11
                                                i32.store offset=44
                                                local.get 2
                                                local.get 7
                                                i32.store offset=40
                                                br 6 (;@16;)
                                              end
                                              local.get 1
                                              local.set 3
                                              local.get 2
                                              local.get 2
                                              i32.load offset=61 align=1
                                              i32.store offset=128
                                              local.get 2
                                              local.get 2
                                              i32.const -64
                                              i32.sub
                                              i32.load align=1
                                              i32.store offset=131 align=1
                                            end
                                            local.get 2
                                            i32.const 48
                                            i32.add
                                            local.get 2
                                            i32.load offset=131 align=1
                                            i32.store align=1
                                            local.get 2
                                            local.get 2
                                            i32.load offset=128
                                            i32.store offset=45 align=1
                                            local.get 2
                                            local.get 13
                                            i32.store8 offset=44
                                            local.get 2
                                            local.get 3
                                            i32.store offset=40
                                            br 2 (;@18;)
                                          end
                                          local.get 7
                                          i32.const -2147483648
                                          i32.eq
                                          if  ;; label = @20
                                            local.get 2
                                            i32.const 40
                                            i32.add
                                            i32.const 1049103
                                            i32.const 4
                                            call 250
                                            br 4 (;@16;)
                                          end
                                          local.get 2
                                          local.get 28
                                          i64.store offset=40
                                          local.get 2
                                          local.get 10
                                          i32.const 0
                                          local.get 10
                                          i32.const 2
                                          i32.ne
                                          select
                                          i32.store offset=48
                                          local.get 6
                                          i32.load8_u offset=12
                                          i32.const 1
                                          i32.add
                                          local.tee 1
                                          i32.const 255
                                          i32.and
                                          local.get 1
                                          i32.ne
                                          br_if 10 (;@9;)
                                          local.get 6
                                          local.get 1
                                          i32.store8 offset=12
                                          local.get 2
                                          i32.const 72
                                          i32.add
                                          local.tee 3
                                          local.get 2
                                          i32.const 48
                                          i32.add
                                          i32.load
                                          i32.store
                                          local.get 2
                                          local.get 17
                                          i32.store offset=88
                                          local.get 2
                                          local.get 11
                                          i32.store offset=84
                                          local.get 2
                                          local.get 7
                                          i32.store offset=80
                                          local.get 2
                                          local.get 2
                                          i64.load offset=40
                                          i64.store offset=64
                                          local.get 2
                                          local.get 19
                                          i32.store offset=76
                                          local.get 2
                                          local.get 27
                                          i64.const 0
                                          local.get 27
                                          i64.const 2
                                          i64.ne
                                          select
                                          local.tee 27
                                          i64.store offset=56
                                          local.get 2
                                          i32.const 128
                                          i32.add
                                          local.get 6
                                          call 557
                                          local.get 2
                                          i32.const -64
                                          i32.sub
                                          local.set 1
                                          local.get 2
                                          i32.load offset=128
                                          i32.const -2147483627
                                          i32.eq
                                          if  ;; label = @20
                                            local.get 9
                                            local.get 2
                                            i64.load offset=56
                                            i64.store
                                            local.get 9
                                            i32.const 32
                                            i32.add
                                            local.get 2
                                            i32.const 88
                                            i32.add
                                            i64.load
                                            i64.store
                                            local.get 9
                                            i32.const 24
                                            i32.add
                                            local.get 2
                                            i32.const 80
                                            i32.add
                                            i64.load
                                            i64.store
                                            local.get 9
                                            i32.const 16
                                            i32.add
                                            local.get 3
                                            i64.load
                                            i64.store
                                            local.get 9
                                            i32.const 8
                                            i32.add
                                            local.get 1
                                            i64.load
                                            i64.store
                                            br 5 (;@15;)
                                          end
                                          local.get 2
                                          i32.const 104
                                          i32.add
                                          local.get 2
                                          i32.const 136
                                          i32.add
                                          i32.load
                                          local.tee 3
                                          i32.store
                                          local.get 2
                                          local.get 2
                                          i64.load offset=128 align=4
                                          local.tee 28
                                          i64.store offset=96
                                          local.get 9
                                          i32.const 16
                                          i32.add
                                          local.get 3
                                          i32.store
                                          local.get 9
                                          local.get 28
                                          i64.store offset=8
                                          local.get 9
                                          i64.const 10
                                          i64.store
                                          i32.const 5
                                          local.get 27
                                          i64.const 2
                                          i64.sub
                                          local.tee 27
                                          i32.wrap_i64
                                          local.get 27
                                          i64.const 8
                                          i64.ge_u
                                          select
                                          local.tee 3
                                          i32.const 5
                                          i32.lt_u
                                          br_if 4 (;@15;)
                                          local.get 3
                                          i32.const 5
                                          i32.ne
                                          if  ;; label = @20
                                            local.get 2
                                            i32.load offset=64
                                            local.tee 3
                                            i32.const -2147483648
                                            i32.eq
                                            br_if 5 (;@15;)
                                            local.get 1
                                            call 164
                                            local.get 3
                                            i32.eqz
                                            br_if 5 (;@15;)
                                            local.get 2
                                            i32.load offset=68
                                            local.get 3
                                            i32.const 4
                                            i32.shl
                                            i32.const 4
                                            call 366
                                            br 5 (;@15;)
                                          end
                                          local.get 7
                                          i32.eqz
                                          br_if 4 (;@15;)
                                          local.get 11
                                          local.get 7
                                          i32.const 1
                                          call 366
                                          br 4 (;@15;)
                                        end
                                        local.get 2
                                        local.get 2
                                        i64.load offset=64
                                        i64.store offset=44 align=4
                                        local.get 2
                                        local.get 2
                                        i32.load offset=60
                                        i32.store offset=40
                                      end
                                      local.get 7
                                      i32.const -2147483648
                                      i32.or
                                      i32.const -2147483648
                                      i32.eq
                                      br_if 1 (;@16;)
                                    end
                                    local.get 11
                                    local.get 7
                                    i32.const 1
                                    call 366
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
                                  br_if 6 (;@9;)
                                  local.get 6
                                  local.get 1
                                  i32.store8 offset=12
                                  local.get 9
                                  i32.const 16
                                  i32.add
                                  local.get 2
                                  i32.const 48
                                  i32.add
                                  i32.load
                                  i32.store
                                  local.get 9
                                  local.get 2
                                  i64.load offset=40
                                  i64.store offset=8
                                  local.get 9
                                  i64.const 10
                                  i64.store
                                end
                                local.get 2
                                i32.const 144
                                i32.add
                                global.set 0
                                local.get 4
                                i32.const -64
                                i32.sub
                                local.tee 1
                                local.get 4
                                i32.const 88
                                i32.add
                                i32.load
                                i32.store
                                local.get 4
                                local.get 4
                                i64.load offset=80
                                i64.store offset=56
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 4
                                    i64.load offset=72
                                    local.tee 27
                                    i64.const 10
                                    i64.ne
                                    if  ;; label = @17
                                      local.get 4
                                      i32.const 52
                                      i32.add
                                      local.get 4
                                      i32.const 108
                                      i32.add
                                      i32.load
                                      i32.store
                                      local.get 4
                                      i32.const 44
                                      i32.add
                                      local.get 4
                                      i32.const 100
                                      i32.add
                                      i64.load align=4
                                      i64.store align=4
                                      local.get 4
                                      i32.const 32
                                      i32.add
                                      local.get 1
                                      i32.load
                                      i32.store
                                      local.get 4
                                      local.get 4
                                      i64.load offset=92 align=4
                                      i64.store offset=36 align=4
                                      local.get 4
                                      local.get 4
                                      i64.load offset=56
                                      i64.store offset=24
                                      local.get 4
                                      local.get 27
                                      i64.store offset=16
                                      local.get 4
                                      i32.const 8
                                      i32.add
                                      local.get 6
                                      call 561
                                      local.get 4
                                      i32.const 24
                                      i32.add
                                      local.set 1
                                      local.get 4
                                      i32.load8_u offset=8
                                      br_if 1 (;@16;)
                                      local.get 8
                                      i64.const 10
                                      i64.store
                                      local.get 8
                                      i32.const -2147483644
                                      i32.store offset=8
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            i32.const 5
                                            local.get 27
                                            i64.const 2
                                            i64.sub
                                            local.tee 27
                                            i32.wrap_i64
                                            local.get 27
                                            i64.const 8
                                            i64.ge_u
                                            select
                                            br_table 5 (;@15;) 5 (;@15;) 5 (;@15;) 5 (;@15;) 5 (;@15;) 1 (;@19;) 2 (;@18;) 0 (;@20;)
                                          end
                                          local.get 4
                                          i32.load offset=24
                                          local.tee 3
                                          i32.const -2147483648
                                          i32.eq
                                          br_if 4 (;@15;)
                                          local.get 1
                                          call 164
                                          local.get 3
                                          i32.eqz
                                          br_if 4 (;@15;)
                                          local.get 4
                                          i32.load offset=28
                                          local.get 3
                                          i32.const 4
                                          i32.shl
                                          i32.const 4
                                          call 366
                                          br 4 (;@15;)
                                        end
                                        local.get 4
                                        i32.load offset=40
                                        local.tee 1
                                        i32.eqz
                                        br_if 3 (;@15;)
                                        local.get 4
                                        i32.load offset=44
                                        local.get 1
                                        i32.const 1
                                        call 366
                                        br 3 (;@15;)
                                      end
                                      local.get 4
                                      i32.load offset=24
                                      local.tee 3
                                      i32.const -2147483648
                                      i32.eq
                                      br_if 2 (;@15;)
                                      local.get 1
                                      call 164
                                      local.get 3
                                      i32.eqz
                                      br_if 2 (;@15;)
                                      local.get 4
                                      i32.load offset=28
                                      local.get 3
                                      i32.const 4
                                      i32.shl
                                      i32.const 4
                                      call 366
                                      br 2 (;@15;)
                                    end
                                    local.get 8
                                    local.get 4
                                    i64.load offset=56
                                    i64.store offset=8
                                    local.get 8
                                    i64.const 10
                                    i64.store
                                    local.get 8
                                    i32.const 16
                                    i32.add
                                    local.get 1
                                    i32.load
                                    i32.store
                                    br 1 (;@15;)
                                  end
                                  local.get 4
                                  i32.load8_u offset=9
                                  i32.const 125
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 8
                                    i64.const 10
                                    i64.store
                                    local.get 8
                                    i32.const -2147483637
                                    i32.store offset=8
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          i32.const 5
                                          local.get 27
                                          i64.const 2
                                          i64.sub
                                          local.tee 27
                                          i32.wrap_i64
                                          local.get 27
                                          i64.const 8
                                          i64.ge_u
                                          select
                                          br_table 4 (;@15;) 4 (;@15;) 4 (;@15;) 4 (;@15;) 4 (;@15;) 1 (;@18;) 2 (;@17;) 0 (;@19;)
                                        end
                                        local.get 4
                                        i32.load offset=24
                                        local.tee 3
                                        i32.const -2147483648
                                        i32.eq
                                        br_if 3 (;@15;)
                                        local.get 1
                                        call 164
                                        local.get 3
                                        i32.eqz
                                        br_if 3 (;@15;)
                                        local.get 4
                                        i32.load offset=28
                                        local.get 3
                                        i32.const 4
                                        i32.shl
                                        i32.const 4
                                        call 366
                                        br 3 (;@15;)
                                      end
                                      local.get 4
                                      i32.load offset=40
                                      local.tee 1
                                      i32.eqz
                                      br_if 2 (;@15;)
                                      local.get 4
                                      i32.load offset=44
                                      local.get 1
                                      i32.const 1
                                      call 366
                                      br 2 (;@15;)
                                    end
                                    local.get 4
                                    i32.load offset=24
                                    local.tee 3
                                    i32.const -2147483648
                                    i32.eq
                                    br_if 1 (;@15;)
                                    local.get 1
                                    call 164
                                    local.get 3
                                    i32.eqz
                                    br_if 1 (;@15;)
                                    local.get 4
                                    i32.load offset=28
                                    local.get 3
                                    i32.const 4
                                    i32.shl
                                    i32.const 4
                                    call 366
                                    br 1 (;@15;)
                                  end
                                  local.get 6
                                  call 554
                                  local.get 8
                                  i32.const 32
                                  i32.add
                                  local.get 4
                                  i32.const 48
                                  i32.add
                                  i64.load
                                  i64.store
                                  local.get 8
                                  i32.const 24
                                  i32.add
                                  local.get 4
                                  i32.const 40
                                  i32.add
                                  i64.load
                                  i64.store
                                  local.get 8
                                  i32.const 16
                                  i32.add
                                  local.get 4
                                  i32.const 32
                                  i32.add
                                  i64.load
                                  i64.store
                                  local.get 8
                                  i32.const 8
                                  i32.add
                                  local.get 4
                                  i32.const 24
                                  i32.add
                                  i64.load
                                  i64.store
                                  local.get 8
                                  local.get 4
                                  i64.load offset=16
                                  i64.store
                                end
                                local.get 4
                                i32.const 112
                                i32.add
                                global.set 0
                                br 2 (;@12;)
                              end
                              global.get 0
                              i32.const 112
                              i32.sub
                              local.tee 7
                              global.set 0
                              local.get 7
                              i32.const 72
                              i32.add
                              local.set 9
                              global.get 0
                              i32.const 112
                              i32.sub
                              local.tee 4
                              global.set 0
                              local.get 4
                              i32.const 32
                              i32.add
                              local.get 6
                              call 561
                              block  ;; label = @14
                                local.get 4
                                i32.load8_u offset=32
                                i32.eqz
                                if  ;; label = @15
                                  local.get 9
                                  i64.const 10
                                  i64.store
                                  local.get 9
                                  i32.const -2147483644
                                  i32.store offset=8
                                  br 1 (;@14;)
                                end
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block (result i64)  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 4
                                          i32.load8_u offset=33
                                          i32.const 123
                                          i32.eq
                                          if  ;; label = @20
                                            local.get 6
                                            i32.load8_u offset=12
                                            local.tee 1
                                            if  ;; label = @21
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
                                              if  ;; label = @22
                                                local.get 9
                                                i64.const 10
                                                i64.store
                                                local.get 9
                                                i32.const -2147483628
                                                i32.store offset=8
                                                br 8 (;@14;)
                                              end
                                              local.get 6
                                              call 554
                                              local.get 4
                                              i32.const 1
                                              i32.store8 offset=88
                                              local.get 4
                                              local.get 6
                                              i32.store offset=84
                                              local.get 4
                                              i32.const 24
                                              i32.add
                                              local.get 6
                                              call 561
                                              i32.const -2147483646
                                              local.set 1
                                              i64.const 1
                                              local.set 28
                                              local.get 4
                                              i32.load8_u offset=24
                                              i32.eqz
                                              if  ;; label = @22
                                                i32.const -2147483647
                                                local.set 3
                                                i64.const 1
                                                br 5 (;@17;)
                                              end
                                              local.get 4
                                              i32.load8_u offset=25
                                              local.tee 3
                                              i32.const 125
                                              i32.eq
                                              if  ;; label = @22
                                                i32.const -2147483647
                                                local.set 3
                                                i64.const 0
                                                local.set 28
                                                br 7 (;@15;)
                                              end
                                              local.get 4
                                              i32.const 0
                                              i32.store8 offset=88
                                              local.get 3
                                              i32.const 34
                                              i32.ne
                                              if  ;; label = @22
                                                i32.const -2147483647
                                                local.set 3
                                                i32.const -2147483632
                                                local.set 1
                                                i64.const 1
                                                br 5 (;@17;)
                                              end
                                              local.get 4
                                              i32.const 40
                                              i32.add
                                              local.get 6
                                              call 30
                                              local.get 4
                                              i32.load offset=40
                                              local.tee 2
                                              i32.const -2147483627
                                              i32.ne
                                              if  ;; label = @22
                                                i32.const -2147483647
                                                local.set 3
                                                br 3 (;@19;)
                                              end
                                              local.get 4
                                              i32.const 40
                                              i32.add
                                              local.get 4
                                              i32.const 84
                                              i32.add
                                              call 116
                                              local.get 4
                                              i32.load offset=44
                                              local.set 3
                                              local.get 4
                                              i32.load offset=40
                                              if  ;; label = @22
                                                local.get 4
                                                i64.load offset=48 align=4
                                                local.set 27
                                                br 6 (;@16;)
                                              end
                                              local.get 4
                                              i32.load offset=52
                                              local.set 10
                                              local.get 4
                                              i32.load offset=48
                                              local.set 11
                                              loop  ;; label = @22
                                                local.get 4
                                                i32.const 16
                                                i32.add
                                                local.get 6
                                                call 561
                                                local.get 4
                                                i32.load8_u offset=16
                                                i32.eqz
                                                br_if 4 (;@18;)
                                                local.get 4
                                                i32.load8_u offset=17
                                                local.tee 2
                                                i32.const 44
                                                i32.ne
                                                if  ;; label = @23
                                                  i32.const -2147483639
                                                  local.set 1
                                                  local.get 2
                                                  i32.const 125
                                                  i32.ne
                                                  br_if 5 (;@18;)
                                                  local.get 10
                                                  i64.extend_i32_u
                                                  i64.const 32
                                                  i64.shl
                                                  local.set 27
                                                  local.get 11
                                                  i64.extend_i32_u
                                                  local.set 28
                                                  br 8 (;@15;)
                                                end
                                                local.get 6
                                                call 554
                                                local.get 4
                                                i32.const 8
                                                i32.add
                                                local.get 6
                                                call 561
                                                local.get 4
                                                i32.load8_u offset=8
                                                i32.eqz
                                                if  ;; label = @23
                                                  i32.const -2147483644
                                                  local.set 1
                                                  i64.const 1
                                                  br 6 (;@17;)
                                                end
                                                local.get 4
                                                i32.load8_u offset=9
                                                local.tee 2
                                                i32.const 34
                                                i32.ne
                                                if  ;; label = @23
                                                  i32.const -2147483629
                                                  local.set 1
                                                  local.get 2
                                                  i32.const 125
                                                  i32.eq
                                                  br_if 5 (;@18;)
                                                  i32.const -2147483632
                                                  local.set 1
                                                  i64.const 1
                                                  br 6 (;@17;)
                                                end
                                                local.get 4
                                                i32.const 40
                                                i32.add
                                                local.tee 13
                                                local.get 6
                                                call 30
                                                local.get 4
                                                i32.load offset=40
                                                local.tee 2
                                                i32.const -2147483627
                                                i32.ne
                                                br_if 3 (;@19;)
                                                local.get 3
                                                i32.const -2147483647
                                                i32.ne
                                                if  ;; label = @23
                                                  local.get 13
                                                  i32.const 1049072
                                                  i32.const 6
                                                  call 254
                                                  local.get 4
                                                  i32.load offset=40
                                                  local.set 1
                                                  local.get 4
                                                  i64.load offset=44 align=4
                                                  br 6 (;@17;)
                                                end
                                                local.get 4
                                                i32.const 40
                                                i32.add
                                                local.get 4
                                                i32.const 84
                                                i32.add
                                                call 116
                                                local.get 4
                                                i64.load offset=48 align=4
                                                local.set 27
                                                local.get 4
                                                i32.load offset=52
                                                local.set 10
                                                local.get 4
                                                i32.load offset=48
                                                local.set 11
                                                local.get 4
                                                i32.load offset=44
                                                local.set 3
                                                local.get 4
                                                i32.load offset=40
                                                i32.eqz
                                                br_if 0 (;@22;)
                                              end
                                              br 5 (;@16;)
                                            end
                                            br 10 (;@10;)
                                          end
                                          local.get 9
                                          i64.const 10
                                          i64.store
                                          local.get 9
                                          i32.const -2147483634
                                          i32.store offset=8
                                          br 5 (;@14;)
                                        end
                                        local.get 2
                                        local.set 1
                                        local.get 4
                                        i64.load32_u offset=45 align=1
                                        local.get 4
                                        i32.const 51
                                        i32.add
                                        i64.load8_u
                                        i64.const 48
                                        i64.shl
                                        local.get 4
                                        i32.const 49
                                        i32.add
                                        i64.load16_u align=1
                                        i64.const 32
                                        i64.shl
                                        i64.or
                                        i64.or
                                        i64.const 8
                                        i64.shl
                                        local.set 29
                                        local.get 4
                                        i64.load8_u offset=44
                                        local.set 28
                                      end
                                      local.get 28
                                      local.get 29
                                      i64.or
                                    end
                                    local.set 27
                                    block  ;; label = @17
                                      local.get 3
                                      i32.const -2147483646
                                      i32.lt_s
                                      br_if 0 (;@17;)
                                      local.get 10
                                      if  ;; label = @18
                                        local.get 11
                                        i32.const 8
                                        i32.add
                                        local.set 2
                                        loop  ;; label = @19
                                          local.get 2
                                          i32.const 4
                                          i32.sub
                                          i32.load
                                          local.tee 13
                                          if  ;; label = @20
                                            local.get 2
                                            i32.load
                                            local.get 13
                                            i32.const 1
                                            call 366
                                          end
                                          local.get 2
                                          i32.const 16
                                          i32.add
                                          local.set 2
                                          local.get 10
                                          i32.const 1
                                          i32.sub
                                          local.tee 10
                                          br_if 0 (;@19;)
                                        end
                                      end
                                      local.get 3
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 11
                                      local.get 3
                                      i32.const 4
                                      i32.shl
                                      i32.const 4
                                      call 366
                                    end
                                    local.get 1
                                    local.set 3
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
                                  br_if 6 (;@9;)
                                  local.get 6
                                  local.get 1
                                  i32.store8 offset=12
                                  local.get 9
                                  local.get 27
                                  i64.store offset=12 align=4
                                  local.get 9
                                  local.get 3
                                  i32.store offset=8
                                  local.get 9
                                  i64.const 10
                                  i64.store
                                  br 1 (;@14;)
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
                                br_if 5 (;@9;)
                                local.get 6
                                local.get 1
                                i32.store8 offset=12
                                local.get 4
                                i32.const -2147483648
                                local.get 3
                                local.get 3
                                i32.const -2147483647
                                i32.eq
                                select
                                local.tee 1
                                i32.store offset=48
                                local.get 4
                                i64.const 8
                                i64.store offset=40
                                local.get 4
                                local.get 27
                                local.get 28
                                i64.or
                                local.tee 27
                                i64.store offset=52 align=4
                                local.get 4
                                i32.const 84
                                i32.add
                                local.get 6
                                call 557
                                local.get 4
                                i32.const 48
                                i32.add
                                local.set 3
                                local.get 4
                                i32.load offset=84
                                i32.const -2147483627
                                i32.eq
                                if  ;; label = @15
                                  local.get 9
                                  local.get 4
                                  i64.load offset=40
                                  i64.store
                                  local.get 9
                                  i32.const 32
                                  i32.add
                                  local.get 4
                                  i32.const 72
                                  i32.add
                                  i64.load
                                  i64.store
                                  local.get 9
                                  i32.const 24
                                  i32.add
                                  local.get 4
                                  i32.const -64
                                  i32.sub
                                  i64.load
                                  i64.store
                                  local.get 9
                                  i32.const 16
                                  i32.add
                                  local.get 4
                                  i32.const 56
                                  i32.add
                                  i64.load
                                  i64.store
                                  local.get 9
                                  i32.const 8
                                  i32.add
                                  local.get 3
                                  i64.load
                                  i64.store
                                  br 1 (;@14;)
                                end
                                local.get 4
                                i32.const 104
                                i32.add
                                local.get 4
                                i32.const 92
                                i32.add
                                i32.load
                                local.tee 2
                                i32.store
                                local.get 4
                                local.get 4
                                i64.load offset=84 align=4
                                local.tee 28
                                i64.store offset=96
                                local.get 9
                                i32.const 16
                                i32.add
                                local.get 2
                                i32.store
                                local.get 9
                                local.get 28
                                i64.store offset=8
                                local.get 9
                                i64.const 10
                                i64.store
                                local.get 1
                                i32.const -2147483648
                                i32.eq
                                br_if 0 (;@14;)
                                local.get 3
                                call 164
                                local.get 1
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 27
                                i32.wrap_i64
                                local.get 1
                                i32.const 4
                                i32.shl
                                i32.const 4
                                call 366
                              end
                              local.get 4
                              i32.const 112
                              i32.add
                              global.set 0
                              local.get 7
                              i32.const -64
                              i32.sub
                              local.tee 1
                              local.get 7
                              i32.const 88
                              i32.add
                              i32.load
                              i32.store
                              local.get 7
                              local.get 7
                              i64.load offset=80
                              i64.store offset=56
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 7
                                  i64.load offset=72
                                  local.tee 27
                                  i64.const 10
                                  i64.ne
                                  if  ;; label = @16
                                    local.get 7
                                    i32.const 52
                                    i32.add
                                    local.get 7
                                    i32.const 108
                                    i32.add
                                    i32.load
                                    i32.store
                                    local.get 7
                                    i32.const 44
                                    i32.add
                                    local.get 7
                                    i32.const 100
                                    i32.add
                                    i64.load align=4
                                    i64.store align=4
                                    local.get 7
                                    i32.const 32
                                    i32.add
                                    local.get 1
                                    i32.load
                                    i32.store
                                    local.get 7
                                    local.get 7
                                    i64.load offset=92 align=4
                                    i64.store offset=36 align=4
                                    local.get 7
                                    local.get 7
                                    i64.load offset=56
                                    i64.store offset=24
                                    local.get 7
                                    local.get 27
                                    i64.store offset=16
                                    local.get 7
                                    i32.const 8
                                    i32.add
                                    local.get 6
                                    call 561
                                    local.get 7
                                    i32.const 24
                                    i32.add
                                    local.set 1
                                    local.get 7
                                    i32.load8_u offset=8
                                    br_if 1 (;@15;)
                                    local.get 8
                                    i64.const 10
                                    i64.store
                                    local.get 8
                                    i32.const -2147483644
                                    i32.store offset=8
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          i32.const 5
                                          local.get 27
                                          i64.const 2
                                          i64.sub
                                          local.tee 27
                                          i32.wrap_i64
                                          local.get 27
                                          i64.const 8
                                          i64.ge_u
                                          select
                                          br_table 5 (;@14;) 5 (;@14;) 5 (;@14;) 5 (;@14;) 5 (;@14;) 1 (;@18;) 2 (;@17;) 0 (;@19;)
                                        end
                                        local.get 7
                                        i32.load offset=24
                                        local.tee 3
                                        i32.const -2147483648
                                        i32.eq
                                        br_if 4 (;@14;)
                                        local.get 1
                                        call 164
                                        local.get 3
                                        i32.eqz
                                        br_if 4 (;@14;)
                                        local.get 7
                                        i32.load offset=28
                                        local.get 3
                                        i32.const 4
                                        i32.shl
                                        i32.const 4
                                        call 366
                                        br 4 (;@14;)
                                      end
                                      local.get 7
                                      i32.load offset=40
                                      local.tee 1
                                      i32.eqz
                                      br_if 3 (;@14;)
                                      local.get 7
                                      i32.load offset=44
                                      local.get 1
                                      i32.const 1
                                      call 366
                                      br 3 (;@14;)
                                    end
                                    local.get 7
                                    i32.load offset=24
                                    local.tee 3
                                    i32.const -2147483648
                                    i32.eq
                                    br_if 2 (;@14;)
                                    local.get 1
                                    call 164
                                    local.get 3
                                    i32.eqz
                                    br_if 2 (;@14;)
                                    local.get 7
                                    i32.load offset=28
                                    local.get 3
                                    i32.const 4
                                    i32.shl
                                    i32.const 4
                                    call 366
                                    br 2 (;@14;)
                                  end
                                  local.get 8
                                  local.get 7
                                  i64.load offset=56
                                  i64.store offset=8
                                  local.get 8
                                  i64.const 10
                                  i64.store
                                  local.get 8
                                  i32.const 16
                                  i32.add
                                  local.get 1
                                  i32.load
                                  i32.store
                                  br 1 (;@14;)
                                end
                                local.get 7
                                i32.load8_u offset=9
                                i32.const 125
                                i32.ne
                                if  ;; label = @15
                                  local.get 8
                                  i64.const 10
                                  i64.store
                                  local.get 8
                                  i32.const -2147483637
                                  i32.store offset=8
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        i32.const 5
                                        local.get 27
                                        i64.const 2
                                        i64.sub
                                        local.tee 27
                                        i32.wrap_i64
                                        local.get 27
                                        i64.const 8
                                        i64.ge_u
                                        select
                                        br_table 4 (;@14;) 4 (;@14;) 4 (;@14;) 4 (;@14;) 4 (;@14;) 1 (;@17;) 2 (;@16;) 0 (;@18;)
                                      end
                                      local.get 7
                                      i32.load offset=24
                                      local.tee 3
                                      i32.const -2147483648
                                      i32.eq
                                      br_if 3 (;@14;)
                                      local.get 1
                                      call 164
                                      local.get 3
                                      i32.eqz
                                      br_if 3 (;@14;)
                                      local.get 7
                                      i32.load offset=28
                                      local.get 3
                                      i32.const 4
                                      i32.shl
                                      i32.const 4
                                      call 366
                                      br 3 (;@14;)
                                    end
                                    local.get 7
                                    i32.load offset=40
                                    local.tee 1
                                    i32.eqz
                                    br_if 2 (;@14;)
                                    local.get 7
                                    i32.load offset=44
                                    local.get 1
                                    i32.const 1
                                    call 366
                                    br 2 (;@14;)
                                  end
                                  local.get 7
                                  i32.load offset=24
                                  local.tee 3
                                  i32.const -2147483648
                                  i32.eq
                                  br_if 1 (;@14;)
                                  local.get 1
                                  call 164
                                  local.get 3
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  local.get 7
                                  i32.load offset=28
                                  local.get 3
                                  i32.const 4
                                  i32.shl
                                  i32.const 4
                                  call 366
                                  br 1 (;@14;)
                                end
                                local.get 6
                                call 554
                                local.get 8
                                i32.const 32
                                i32.add
                                local.get 7
                                i32.const 48
                                i32.add
                                i64.load
                                i64.store
                                local.get 8
                                i32.const 24
                                i32.add
                                local.get 7
                                i32.const 40
                                i32.add
                                i64.load
                                i64.store
                                local.get 8
                                i32.const 16
                                i32.add
                                local.get 7
                                i32.const 32
                                i32.add
                                i64.load
                                i64.store
                                local.get 8
                                i32.const 8
                                i32.add
                                local.get 7
                                i32.const 24
                                i32.add
                                i64.load
                                i64.store
                                local.get 8
                                local.get 7
                                i64.load offset=16
                                i64.store
                              end
                              local.get 7
                              i32.const 112
                              i32.add
                              global.set 0
                              br 1 (;@12;)
                            end
                            global.get 0
                            i32.const 112
                            i32.sub
                            local.tee 7
                            global.set 0
                            local.get 7
                            i32.const 72
                            i32.add
                            local.set 9
                            global.get 0
                            i32.const 112
                            i32.sub
                            local.tee 4
                            global.set 0
                            local.get 4
                            i32.const 32
                            i32.add
                            local.get 6
                            call 561
                            block  ;; label = @13
                              local.get 4
                              i32.load8_u offset=32
                              i32.eqz
                              if  ;; label = @14
                                local.get 9
                                i64.const 10
                                i64.store
                                local.get 9
                                i32.const -2147483644
                                i32.store offset=8
                                br 1 (;@13;)
                              end
                              block  ;; label = @14
                                block  ;; label = @15
                                  block (result i64)  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 4
                                        i32.load8_u offset=33
                                        i32.const 123
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 6
                                          i32.load8_u offset=12
                                          local.tee 1
                                          if  ;; label = @20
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
                                            if  ;; label = @21
                                              local.get 9
                                              i64.const 10
                                              i64.store
                                              local.get 9
                                              i32.const -2147483628
                                              i32.store offset=8
                                              br 8 (;@13;)
                                            end
                                            local.get 6
                                            call 554
                                            local.get 4
                                            i32.const 1
                                            i32.store8 offset=88
                                            local.get 4
                                            local.get 6
                                            i32.store offset=84
                                            local.get 4
                                            i32.const 24
                                            i32.add
                                            local.get 6
                                            call 561
                                            i32.const -2147483646
                                            local.set 1
                                            i64.const 1
                                            local.set 28
                                            local.get 4
                                            i32.load8_u offset=24
                                            i32.eqz
                                            if  ;; label = @21
                                              i32.const -2147483647
                                              local.set 3
                                              i64.const 1
                                              br 5 (;@16;)
                                            end
                                            local.get 4
                                            i32.load8_u offset=25
                                            local.tee 3
                                            i32.const 125
                                            i32.eq
                                            if  ;; label = @21
                                              i32.const -2147483647
                                              local.set 3
                                              i64.const 0
                                              local.set 28
                                              br 7 (;@14;)
                                            end
                                            local.get 4
                                            i32.const 0
                                            i32.store8 offset=88
                                            local.get 3
                                            i32.const 34
                                            i32.ne
                                            if  ;; label = @21
                                              i32.const -2147483647
                                              local.set 3
                                              i32.const -2147483632
                                              local.set 1
                                              i64.const 1
                                              br 5 (;@16;)
                                            end
                                            local.get 4
                                            i32.const 40
                                            i32.add
                                            local.get 6
                                            call 30
                                            local.get 4
                                            i32.load offset=40
                                            local.tee 2
                                            i32.const -2147483627
                                            i32.ne
                                            if  ;; label = @21
                                              i32.const -2147483647
                                              local.set 3
                                              br 3 (;@18;)
                                            end
                                            local.get 4
                                            i32.const 40
                                            i32.add
                                            local.get 4
                                            i32.const 84
                                            i32.add
                                            call 116
                                            local.get 4
                                            i32.load offset=44
                                            local.set 3
                                            local.get 4
                                            i32.load offset=40
                                            if  ;; label = @21
                                              local.get 4
                                              i64.load offset=48 align=4
                                              local.set 27
                                              br 6 (;@15;)
                                            end
                                            local.get 4
                                            i32.load offset=52
                                            local.set 10
                                            local.get 4
                                            i32.load offset=48
                                            local.set 11
                                            loop  ;; label = @21
                                              local.get 4
                                              i32.const 16
                                              i32.add
                                              local.get 6
                                              call 561
                                              local.get 4
                                              i32.load8_u offset=16
                                              i32.eqz
                                              br_if 4 (;@17;)
                                              local.get 4
                                              i32.load8_u offset=17
                                              local.tee 2
                                              i32.const 44
                                              i32.ne
                                              if  ;; label = @22
                                                i32.const -2147483639
                                                local.set 1
                                                local.get 2
                                                i32.const 125
                                                i32.ne
                                                br_if 5 (;@17;)
                                                local.get 10
                                                i64.extend_i32_u
                                                i64.const 32
                                                i64.shl
                                                local.set 27
                                                local.get 11
                                                i64.extend_i32_u
                                                local.set 28
                                                br 8 (;@14;)
                                              end
                                              local.get 6
                                              call 554
                                              local.get 4
                                              i32.const 8
                                              i32.add
                                              local.get 6
                                              call 561
                                              local.get 4
                                              i32.load8_u offset=8
                                              i32.eqz
                                              if  ;; label = @22
                                                i32.const -2147483644
                                                local.set 1
                                                i64.const 1
                                                br 6 (;@16;)
                                              end
                                              local.get 4
                                              i32.load8_u offset=9
                                              local.tee 2
                                              i32.const 34
                                              i32.ne
                                              if  ;; label = @22
                                                i32.const -2147483629
                                                local.set 1
                                                local.get 2
                                                i32.const 125
                                                i32.eq
                                                br_if 5 (;@17;)
                                                i32.const -2147483632
                                                local.set 1
                                                i64.const 1
                                                br 6 (;@16;)
                                              end
                                              local.get 4
                                              i32.const 40
                                              i32.add
                                              local.tee 13
                                              local.get 6
                                              call 30
                                              local.get 4
                                              i32.load offset=40
                                              local.tee 2
                                              i32.const -2147483627
                                              i32.ne
                                              br_if 3 (;@18;)
                                              local.get 3
                                              i32.const -2147483647
                                              i32.ne
                                              if  ;; label = @22
                                                local.get 13
                                                i32.const 1049072
                                                i32.const 6
                                                call 254
                                                local.get 4
                                                i32.load offset=40
                                                local.set 1
                                                local.get 4
                                                i64.load offset=44 align=4
                                                br 6 (;@16;)
                                              end
                                              local.get 4
                                              i32.const 40
                                              i32.add
                                              local.get 4
                                              i32.const 84
                                              i32.add
                                              call 116
                                              local.get 4
                                              i64.load offset=48 align=4
                                              local.set 27
                                              local.get 4
                                              i32.load offset=52
                                              local.set 10
                                              local.get 4
                                              i32.load offset=48
                                              local.set 11
                                              local.get 4
                                              i32.load offset=44
                                              local.set 3
                                              local.get 4
                                              i32.load offset=40
                                              i32.eqz
                                              br_if 0 (;@21;)
                                            end
                                            br 5 (;@15;)
                                          end
                                          br 9 (;@10;)
                                        end
                                        local.get 9
                                        i64.const 10
                                        i64.store
                                        local.get 9
                                        i32.const -2147483634
                                        i32.store offset=8
                                        br 5 (;@13;)
                                      end
                                      local.get 2
                                      local.set 1
                                      local.get 4
                                      i64.load32_u offset=45 align=1
                                      local.get 4
                                      i32.const 51
                                      i32.add
                                      i64.load8_u
                                      i64.const 48
                                      i64.shl
                                      local.get 4
                                      i32.const 49
                                      i32.add
                                      i64.load16_u align=1
                                      i64.const 32
                                      i64.shl
                                      i64.or
                                      i64.or
                                      i64.const 8
                                      i64.shl
                                      local.set 29
                                      local.get 4
                                      i64.load8_u offset=44
                                      local.set 28
                                    end
                                    local.get 28
                                    local.get 29
                                    i64.or
                                  end
                                  local.set 27
                                  block  ;; label = @16
                                    local.get 3
                                    i32.const -2147483646
                                    i32.lt_s
                                    br_if 0 (;@16;)
                                    local.get 10
                                    if  ;; label = @17
                                      local.get 11
                                      i32.const 8
                                      i32.add
                                      local.set 2
                                      loop  ;; label = @18
                                        local.get 2
                                        i32.const 4
                                        i32.sub
                                        i32.load
                                        local.tee 13
                                        if  ;; label = @19
                                          local.get 2
                                          i32.load
                                          local.get 13
                                          i32.const 1
                                          call 366
                                        end
                                        local.get 2
                                        i32.const 16
                                        i32.add
                                        local.set 2
                                        local.get 10
                                        i32.const 1
                                        i32.sub
                                        local.tee 10
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    local.get 3
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 11
                                    local.get 3
                                    i32.const 4
                                    i32.shl
                                    i32.const 4
                                    call 366
                                  end
                                  local.get 1
                                  local.set 3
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
                                br_if 5 (;@9;)
                                local.get 6
                                local.get 1
                                i32.store8 offset=12
                                local.get 9
                                local.get 27
                                i64.store offset=12 align=4
                                local.get 9
                                local.get 3
                                i32.store offset=8
                                local.get 9
                                i64.const 10
                                i64.store
                                br 1 (;@13;)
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
                              br_if 4 (;@9;)
                              local.get 6
                              local.get 1
                              i32.store8 offset=12
                              local.get 4
                              i32.const -2147483648
                              local.get 3
                              local.get 3
                              i32.const -2147483647
                              i32.eq
                              select
                              local.tee 1
                              i32.store offset=48
                              local.get 4
                              i64.const 9
                              i64.store offset=40
                              local.get 4
                              local.get 27
                              local.get 28
                              i64.or
                              local.tee 27
                              i64.store offset=52 align=4
                              local.get 4
                              i32.const 84
                              i32.add
                              local.get 6
                              call 557
                              local.get 4
                              i32.const 48
                              i32.add
                              local.set 3
                              local.get 4
                              i32.load offset=84
                              i32.const -2147483627
                              i32.eq
                              if  ;; label = @14
                                local.get 9
                                local.get 4
                                i64.load offset=40
                                i64.store
                                local.get 9
                                i32.const 32
                                i32.add
                                local.get 4
                                i32.const 72
                                i32.add
                                i64.load
                                i64.store
                                local.get 9
                                i32.const 24
                                i32.add
                                local.get 4
                                i32.const -64
                                i32.sub
                                i64.load
                                i64.store
                                local.get 9
                                i32.const 16
                                i32.add
                                local.get 4
                                i32.const 56
                                i32.add
                                i64.load
                                i64.store
                                local.get 9
                                i32.const 8
                                i32.add
                                local.get 3
                                i64.load
                                i64.store
                                br 1 (;@13;)
                              end
                              local.get 4
                              i32.const 104
                              i32.add
                              local.get 4
                              i32.const 92
                              i32.add
                              i32.load
                              local.tee 2
                              i32.store
                              local.get 4
                              local.get 4
                              i64.load offset=84 align=4
                              local.tee 28
                              i64.store offset=96
                              local.get 9
                              i32.const 16
                              i32.add
                              local.get 2
                              i32.store
                              local.get 9
                              local.get 28
                              i64.store offset=8
                              local.get 9
                              i64.const 10
                              i64.store
                              local.get 1
                              i32.const -2147483648
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 3
                              call 164
                              local.get 1
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 27
                              i32.wrap_i64
                              local.get 1
                              i32.const 4
                              i32.shl
                              i32.const 4
                              call 366
                            end
                            local.get 4
                            i32.const 112
                            i32.add
                            global.set 0
                            local.get 7
                            i32.const -64
                            i32.sub
                            local.tee 1
                            local.get 7
                            i32.const 88
                            i32.add
                            i32.load
                            i32.store
                            local.get 7
                            local.get 7
                            i64.load offset=80
                            i64.store offset=56
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 7
                                i64.load offset=72
                                local.tee 27
                                i64.const 10
                                i64.ne
                                if  ;; label = @15
                                  local.get 7
                                  i32.const 52
                                  i32.add
                                  local.get 7
                                  i32.const 108
                                  i32.add
                                  i32.load
                                  i32.store
                                  local.get 7
                                  i32.const 44
                                  i32.add
                                  local.get 7
                                  i32.const 100
                                  i32.add
                                  i64.load align=4
                                  i64.store align=4
                                  local.get 7
                                  i32.const 32
                                  i32.add
                                  local.get 1
                                  i32.load
                                  i32.store
                                  local.get 7
                                  local.get 7
                                  i64.load offset=92 align=4
                                  i64.store offset=36 align=4
                                  local.get 7
                                  local.get 7
                                  i64.load offset=56
                                  i64.store offset=24
                                  local.get 7
                                  local.get 27
                                  i64.store offset=16
                                  local.get 7
                                  i32.const 8
                                  i32.add
                                  local.get 6
                                  call 561
                                  local.get 7
                                  i32.const 24
                                  i32.add
                                  local.set 1
                                  local.get 7
                                  i32.load8_u offset=8
                                  br_if 1 (;@14;)
                                  local.get 8
                                  i64.const 10
                                  i64.store
                                  local.get 8
                                  i32.const -2147483644
                                  i32.store offset=8
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        i32.const 5
                                        local.get 27
                                        i64.const 2
                                        i64.sub
                                        local.tee 27
                                        i32.wrap_i64
                                        local.get 27
                                        i64.const 8
                                        i64.ge_u
                                        select
                                        br_table 5 (;@13;) 5 (;@13;) 5 (;@13;) 5 (;@13;) 5 (;@13;) 1 (;@17;) 2 (;@16;) 0 (;@18;)
                                      end
                                      local.get 7
                                      i32.load offset=24
                                      local.tee 3
                                      i32.const -2147483648
                                      i32.eq
                                      br_if 4 (;@13;)
                                      local.get 1
                                      call 164
                                      local.get 3
                                      i32.eqz
                                      br_if 4 (;@13;)
                                      local.get 7
                                      i32.load offset=28
                                      local.get 3
                                      i32.const 4
                                      i32.shl
                                      i32.const 4
                                      call 366
                                      br 4 (;@13;)
                                    end
                                    local.get 7
                                    i32.load offset=40
                                    local.tee 1
                                    i32.eqz
                                    br_if 3 (;@13;)
                                    local.get 7
                                    i32.load offset=44
                                    local.get 1
                                    i32.const 1
                                    call 366
                                    br 3 (;@13;)
                                  end
                                  local.get 7
                                  i32.load offset=24
                                  local.tee 3
                                  i32.const -2147483648
                                  i32.eq
                                  br_if 2 (;@13;)
                                  local.get 1
                                  call 164
                                  local.get 3
                                  i32.eqz
                                  br_if 2 (;@13;)
                                  local.get 7
                                  i32.load offset=28
                                  local.get 3
                                  i32.const 4
                                  i32.shl
                                  i32.const 4
                                  call 366
                                  br 2 (;@13;)
                                end
                                local.get 8
                                local.get 7
                                i64.load offset=56
                                i64.store offset=8
                                local.get 8
                                i64.const 10
                                i64.store
                                local.get 8
                                i32.const 16
                                i32.add
                                local.get 1
                                i32.load
                                i32.store
                                br 1 (;@13;)
                              end
                              local.get 7
                              i32.load8_u offset=9
                              i32.const 125
                              i32.ne
                              if  ;; label = @14
                                local.get 8
                                i64.const 10
                                i64.store
                                local.get 8
                                i32.const -2147483637
                                i32.store offset=8
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      i32.const 5
                                      local.get 27
                                      i64.const 2
                                      i64.sub
                                      local.tee 27
                                      i32.wrap_i64
                                      local.get 27
                                      i64.const 8
                                      i64.ge_u
                                      select
                                      br_table 4 (;@13;) 4 (;@13;) 4 (;@13;) 4 (;@13;) 4 (;@13;) 1 (;@16;) 2 (;@15;) 0 (;@17;)
                                    end
                                    local.get 7
                                    i32.load offset=24
                                    local.tee 3
                                    i32.const -2147483648
                                    i32.eq
                                    br_if 3 (;@13;)
                                    local.get 1
                                    call 164
                                    local.get 3
                                    i32.eqz
                                    br_if 3 (;@13;)
                                    local.get 7
                                    i32.load offset=28
                                    local.get 3
                                    i32.const 4
                                    i32.shl
                                    i32.const 4
                                    call 366
                                    br 3 (;@13;)
                                  end
                                  local.get 7
                                  i32.load offset=40
                                  local.tee 1
                                  i32.eqz
                                  br_if 2 (;@13;)
                                  local.get 7
                                  i32.load offset=44
                                  local.get 1
                                  i32.const 1
                                  call 366
                                  br 2 (;@13;)
                                end
                                local.get 7
                                i32.load offset=24
                                local.tee 3
                                i32.const -2147483648
                                i32.eq
                                br_if 1 (;@13;)
                                local.get 1
                                call 164
                                local.get 3
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 7
                                i32.load offset=28
                                local.get 3
                                i32.const 4
                                i32.shl
                                i32.const 4
                                call 366
                                br 1 (;@13;)
                              end
                              local.get 6
                              call 554
                              local.get 8
                              i32.const 32
                              i32.add
                              local.get 7
                              i32.const 48
                              i32.add
                              i64.load
                              i64.store
                              local.get 8
                              i32.const 24
                              i32.add
                              local.get 7
                              i32.const 40
                              i32.add
                              i64.load
                              i64.store
                              local.get 8
                              i32.const 16
                              i32.add
                              local.get 7
                              i32.const 32
                              i32.add
                              i64.load
                              i64.store
                              local.get 8
                              i32.const 8
                              i32.add
                              local.get 7
                              i32.const 24
                              i32.add
                              i64.load
                              i64.store
                              local.get 8
                              local.get 7
                              i64.load offset=16
                              i64.store
                            end
                            local.get 7
                            i32.const 112
                            i32.add
                            global.set 0
                          end
                          local.get 14
                          i32.const 16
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
                          if  ;; label = @12
                            local.get 6
                            local.get 1
                            i32.store8 offset=12
                            local.get 15
                            local.get 12
                            i64.load offset=16
                            i64.store
                            local.get 15
                            i32.const 8
                            i32.add
                            local.get 12
                            i32.const 24
                            i32.add
                            i64.load
                            i64.store
                            local.get 15
                            i32.const 16
                            i32.add
                            local.get 12
                            i32.const 32
                            i32.add
                            i64.load
                            i64.store
                            local.get 15
                            i32.const 24
                            i32.add
                            local.get 12
                            i32.const 40
                            i32.add
                            i64.load
                            i64.store
                            local.get 15
                            i32.const 32
                            i32.add
                            local.get 12
                            i32.const 48
                            i32.add
                            i64.load
                            i64.store
                            br 1 (;@11;)
                          end
                          i32.const 1049456
                          i32.const 28
                          i32.const 1049508
                          call 615
                          unreachable
                        end
                        local.get 12
                        i32.const -64
                        i32.sub
                        global.set 0
                        local.get 6
                        i32.const -64
                        i32.sub
                        local.tee 1
                        local.get 6
                        i32.const 88
                        i32.add
                        i32.load
                        i32.store
                        local.get 6
                        local.get 6
                        i64.load offset=80
                        i64.store offset=56
                        block  ;; label = @11
                          local.get 6
                          i64.load offset=72
                          local.tee 27
                          i64.const 10
                          i64.ne
                          if  ;; label = @12
                            local.get 6
                            i32.const 52
                            i32.add
                            local.get 6
                            i32.const 108
                            i32.add
                            i32.load
                            i32.store
                            local.get 6
                            i32.const 44
                            i32.add
                            local.get 6
                            i32.const 100
                            i32.add
                            i64.load align=4
                            i64.store align=4
                            local.get 6
                            i32.const 32
                            i32.add
                            local.tee 3
                            local.get 1
                            i32.load
                            i32.store
                            local.get 6
                            local.get 6
                            i64.load offset=92 align=4
                            i64.store offset=36 align=4
                            local.get 6
                            local.get 6
                            i64.load offset=56
                            i64.store offset=24
                            local.get 6
                            local.get 27
                            i64.store offset=16
                            local.get 15
                            local.get 6
                            call 555
                            local.get 6
                            i32.load offset=72
                            i32.const -2147483627
                            i32.eq
                            if  ;; label = @13
                              local.get 16
                              local.get 6
                              i64.load offset=16
                              i64.store
                              local.get 16
                              i32.const 32
                              i32.add
                              local.get 6
                              i32.const 48
                              i32.add
                              i64.load
                              i64.store
                              local.get 16
                              i32.const 24
                              i32.add
                              local.get 6
                              i32.const 40
                              i32.add
                              i64.load
                              i64.store
                              local.get 16
                              i32.const 16
                              i32.add
                              local.get 3
                              i64.load
                              i64.store
                              local.get 16
                              i32.const 8
                              i32.add
                              local.get 6
                              i32.const 24
                              i32.add
                              i64.load
                              i64.store
                              br 2 (;@11;)
                            end
                            local.get 6
                            i32.const 24
                            i32.add
                            local.set 1
                            local.get 6
                            i32.const 120
                            i32.add
                            local.get 6
                            i32.const 80
                            i32.add
                            i32.load
                            local.tee 3
                            i32.store
                            local.get 6
                            local.get 6
                            i64.load offset=72 align=4
                            local.tee 28
                            i64.store offset=112
                            local.get 16
                            i32.const 16
                            i32.add
                            local.get 3
                            i32.store
                            local.get 16
                            local.get 28
                            i64.store offset=8
                            local.get 16
                            i64.const 10
                            i64.store
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  i32.const 5
                                  local.get 27
                                  i64.const 2
                                  i64.sub
                                  local.tee 27
                                  i32.wrap_i64
                                  local.get 27
                                  i64.const 8
                                  i64.ge_u
                                  select
                                  br_table 4 (;@11;) 4 (;@11;) 4 (;@11;) 4 (;@11;) 4 (;@11;) 1 (;@14;) 2 (;@13;) 0 (;@15;)
                                end
                                local.get 6
                                i32.load offset=24
                                local.tee 3
                                i32.const -2147483648
                                i32.eq
                                br_if 3 (;@11;)
                                local.get 1
                                call 164
                                local.get 3
                                i32.eqz
                                br_if 3 (;@11;)
                                local.get 6
                                i32.load offset=28
                                local.get 3
                                i32.const 4
                                i32.shl
                                i32.const 4
                                call 366
                                br 3 (;@11;)
                              end
                              local.get 6
                              i32.load offset=40
                              local.tee 1
                              i32.eqz
                              br_if 2 (;@11;)
                              local.get 6
                              i32.load offset=44
                              local.get 1
                              i32.const 1
                              call 366
                              br 2 (;@11;)
                            end
                            local.get 6
                            i32.load offset=24
                            local.tee 3
                            i32.const -2147483648
                            i32.eq
                            br_if 1 (;@11;)
                            local.get 1
                            call 164
                            local.get 3
                            i32.eqz
                            br_if 1 (;@11;)
                            local.get 6
                            i32.load offset=28
                            local.get 3
                            i32.const 4
                            i32.shl
                            i32.const 4
                            call 366
                            br 1 (;@11;)
                          end
                          local.get 16
                          local.get 6
                          i64.load offset=56
                          i64.store offset=8
                          local.get 16
                          i64.const 10
                          i64.store
                          local.get 16
                          i32.const 16
                          i32.add
                          local.get 1
                          i32.load
                          i32.store
                        end
                        local.get 6
                        i32.const 128
                        i32.add
                        global.set 0
                        br 2 (;@8;)
                      end
                      i32.const 1049408
                      i32.const 33
                      i32.const 1049392
                      call 615
                      unreachable
                    end
                    i32.const 1049456
                    i32.const 28
                    i32.const 1049392
                    call 615
                    unreachable
                  end
                  local.get 5
                  i32.const 168
                  i32.add
                  local.set 1
                  block  ;; label = @8
                    local.get 5
                    i64.load offset=160
                    local.tee 27
                    i64.const 10
                    i64.ne
                    if  ;; label = @9
                      local.get 5
                      i32.const 336
                      i32.add
                      local.get 1
                      i32.const 24
                      i32.add
                      i64.load
                      i64.store
                      local.get 24
                      local.get 1
                      i32.const 16
                      i32.add
                      i64.load
                      i64.store
                      local.get 25
                      local.get 1
                      i32.const 8
                      i32.add
                      i64.load
                      i64.store
                      local.get 5
                      local.get 1
                      i64.load
                      i64.store offset=312
                      br 1 (;@8;)
                    end
                    local.get 5
                    i32.const 120
                    i32.add
                    local.get 1
                    i32.const 8
                    i32.add
                    i32.load
                    i32.store
                    local.get 5
                    local.get 1
                    i64.load align=4
                    i64.store offset=112
                    local.get 5
                    i32.const 312
                    i32.add
                    i32.const 1054667
                    i32.const 43
                    local.get 5
                    i32.const 112
                    i32.add
                    call 222
                  end
                  local.get 23
                  if  ;; label = @8
                    local.get 26
                    local.get 23
                    i32.const 1
                    call 366
                  end
                  local.get 27
                  i64.const 10
                  i64.eq
                  br_if 2 (;@5;)
                  local.get 5
                  i32.const 256
                  i32.add
                  local.get 5
                  i32.const 320
                  i32.add
                  i64.load
                  i64.store
                  local.get 5
                  i32.const 264
                  i32.add
                  local.get 5
                  i32.const 328
                  i32.add
                  i64.load
                  i64.store
                  local.get 5
                  i32.const 272
                  i32.add
                  local.get 5
                  i32.const 336
                  i32.add
                  i64.load
                  i64.store
                  local.get 5
                  i32.const 172
                  i32.add
                  local.get 5
                  i32.const -64
                  i32.sub
                  i64.load
                  i64.store align=4
                  local.get 5
                  i32.const 180
                  i32.add
                  local.get 5
                  i32.const 72
                  i32.add
                  i32.load
                  i32.store
                  local.get 5
                  local.get 27
                  i64.store offset=240
                  local.get 5
                  local.get 5
                  i64.load offset=312
                  i64.store offset=248
                  local.get 5
                  local.get 21
                  i32.store offset=160
                  local.get 5
                  local.get 5
                  i64.load offset=56
                  i64.store offset=164 align=4
                  local.get 5
                  i32.const 1056384
                  i32.store offset=236
                  local.get 5
                  i32.const 1056340
                  i32.store offset=228
                  local.get 5
                  i32.const 1056304
                  i32.store offset=220
                  local.get 5
                  local.get 31
                  i64.store offset=208
                  local.get 5
                  local.get 22
                  i32.store offset=204
                  local.get 5
                  local.get 20
                  i32.store offset=200
                  local.get 5
                  local.get 30
                  i64.store offset=192
                  local.get 5
                  local.get 0
                  i32.store offset=188
                  local.get 5
                  local.get 18
                  i32.store offset=184
                  local.get 5
                  local.get 5
                  i32.const 351
                  i32.add
                  local.tee 0
                  i32.store offset=232
                  local.get 5
                  local.get 0
                  i32.store offset=224
                  local.get 5
                  local.get 0
                  i32.store offset=216
                  local.get 5
                  i32.const 112
                  i32.add
                  i32.const 1053488
                  local.get 5
                  i32.const 216
                  i32.add
                  local.get 5
                  i32.const 160
                  i32.add
                  local.get 5
                  i32.const 240
                  i32.add
                  i32.const 1055460
                  i32.load
                  call_indirect (type 5)
                  local.get 5
                  i32.load offset=112
                  i32.const 36
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 5
                  i32.const 12
                  i32.add
                  local.get 5
                  i32.const 124
                  i32.add
                  i32.load
                  i32.store
                  local.get 5
                  local.get 5
                  i64.load offset=116 align=4
                  i64.store offset=4 align=4
                  local.get 5
                  i32.const 0
                  i32.store
                  br 3 (;@4;)
                end
                local.get 5
                i32.const 120
                i32.add
                local.get 5
                i32.const 324
                i32.add
                i64.load align=4
                i64.store
                local.get 5
                local.get 5
                i64.load offset=316 align=4
                i64.store offset=112
                local.get 5
                local.get 30
                i64.store offset=136
                local.get 5
                local.get 0
                i32.store offset=132
                local.get 5
                local.get 18
                i32.store offset=128
                local.get 5
                i32.const 0
                i32.store offset=304
                local.get 5
                i64.const 4294967296
                i64.store offset=296 align=4
                local.get 5
                i32.const 3
                i32.store8 offset=192
                local.get 5
                i32.const 32
                i32.store offset=176
                local.get 5
                i32.const 0
                i32.store offset=188
                local.get 5
                i32.const 1056596
                i32.store offset=184
                local.get 5
                i32.const 0
                i32.store offset=168
                local.get 5
                i32.const 0
                i32.store offset=160
                local.get 5
                local.get 5
                i32.const 296
                i32.add
                i32.store offset=180
                local.get 5
                i32.const 112
                i32.add
                local.get 5
                i32.const 160
                i32.add
                call 493
                br_if 4 (;@2;)
                local.get 5
                i32.const 12
                i32.add
                local.get 5
                i32.const 304
                i32.add
                i32.load
                i32.store
                local.get 5
                local.get 5
                i64.load offset=296 align=4
                i64.store offset=4 align=4
                local.get 5
                i32.const 1
                i32.store
                i32.const 4
                local.set 0
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=112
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
                    local.get 5
                    i32.load offset=116
                    local.tee 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=120
                    local.get 1
                    i32.const 1
                    call 366
                  end
                  local.get 5
                  i32.const 112
                  i32.add
                  local.get 0
                  i32.add
                  local.tee 0
                  i32.load
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=4
                  local.get 1
                  i32.const 1
                  call 366
                end
                local.get 5
                i32.load offset=44
                local.tee 0
                i32.eqz
                br_if 2 (;@4;)
                local.get 5
                i32.load offset=48
                local.get 0
                i32.const 1
                call 366
                br 2 (;@4;)
              end
              local.get 5
              i32.const 200
              i32.add
              local.get 5
              i32.const 152
              i32.add
              i64.load
              i64.store
              local.get 5
              i32.const 192
              i32.add
              local.get 5
              i32.const 144
              i32.add
              i64.load
              i64.store
              local.get 5
              i32.const 184
              i32.add
              local.get 5
              i32.const 136
              i32.add
              i64.load
              i64.store
              local.get 5
              i32.const 176
              i32.add
              local.get 5
              i32.const 128
              i32.add
              i64.load
              i64.store
              local.get 5
              i32.const 168
              i32.add
              local.get 5
              i32.const 120
              i32.add
              i64.load
              i64.store
              local.get 5
              local.get 5
              i64.load offset=112
              i64.store offset=160
              local.get 5
              i32.const 0
              i32.store offset=304
              local.get 5
              i64.const 4294967296
              i64.store offset=296 align=4
              local.get 5
              i32.const 3
              i32.store8 offset=344
              local.get 5
              i32.const 32
              i32.store offset=328
              local.get 5
              i32.const 0
              i32.store offset=340
              local.get 5
              i32.const 1053228
              i32.store offset=336
              local.get 5
              i32.const 0
              i32.store offset=320
              local.get 5
              i32.const 0
              i32.store offset=312
              local.get 5
              local.get 5
              i32.const 296
              i32.add
              i32.store offset=332
              local.get 5
              i32.const 160
              i32.add
              local.tee 0
              local.get 5
              i32.const 312
              i32.add
              call 364
              br_if 2 (;@3;)
              local.get 5
              i32.const 12
              i32.add
              local.get 5
              i32.const 304
              i32.add
              i32.load
              i32.store
              local.get 5
              local.get 5
              i64.load offset=296 align=4
              i64.store offset=4 align=4
              local.get 5
              i32.const 1
              i32.store
              local.get 0
              call 127
              br 1 (;@4;)
            end
            local.get 5
            i32.const 136
            i32.add
            local.get 5
            i32.const 336
            i32.add
            i64.load
            i64.store
            local.get 5
            i32.const 128
            i32.add
            local.get 5
            i32.const 328
            i32.add
            i64.load
            i64.store
            local.get 5
            i32.const 120
            i32.add
            local.get 5
            i32.const 320
            i32.add
            i64.load
            i64.store
            local.get 5
            local.get 5
            i64.load offset=312
            i64.store offset=112
            local.get 5
            i32.const 0
            i32.store offset=304
            local.get 5
            i64.const 4294967296
            i64.store offset=296 align=4
            local.get 5
            i32.const 3
            i32.store8 offset=192
            local.get 5
            i32.const 32
            i32.store offset=176
            local.get 5
            i32.const 0
            i32.store offset=188
            local.get 5
            i32.const 1056596
            i32.store offset=184
            local.get 5
            i32.const 0
            i32.store offset=168
            local.get 5
            i32.const 0
            i32.store offset=160
            local.get 5
            local.get 5
            i32.const 296
            i32.add
            i32.store offset=180
            local.get 5
            i32.const 112
            i32.add
            local.get 5
            i32.const 160
            i32.add
            call 493
            br_if 2 (;@2;)
            local.get 5
            i32.const 12
            i32.add
            local.get 5
            i32.const 304
            i32.add
            i32.load
            i32.store
            local.get 5
            local.get 5
            i64.load offset=296 align=4
            i64.store offset=4 align=4
            local.get 5
            i32.const 1
            i32.store
            i32.const 4
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.load offset=112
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
                local.get 5
                i32.load offset=116
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.load offset=120
                local.get 3
                i32.const 1
                call 366
              end
              local.get 5
              i32.const 112
              i32.add
              local.get 1
              i32.add
              local.tee 1
              i32.load
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.load offset=4
              local.get 3
              i32.const 1
              call 366
            end
            local.get 18
            if  ;; label = @5
              local.get 0
              local.get 18
              i32.const 1
              call 366
            end
            local.get 20
            i32.eqz
            br_if 0 (;@4;)
            local.get 22
            local.get 20
            i32.const 1
            call 366
          end
          local.get 5
          i32.const 112
          i32.add
          local.set 1
          global.get 0
          i32.const 48
          i32.sub
          local.tee 0
          global.set 0
          local.get 5
          i32.const 4
          i32.add
          local.set 3
          local.get 0
          i32.const 8
          i32.add
          local.tee 2
          call 567
          block  ;; label = @4
            local.get 5
            i32.load
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 20
              i32.add
              local.get 2
              i32.const 1053039
              i32.const 2
              local.get 3
              call 205
              br 1 (;@4;)
            end
            local.get 0
            i32.const 20
            i32.add
            local.get 0
            i32.const 8
            i32.add
            i32.const 1053041
            i32.const 5
            local.get 3
            call 204
          end
          local.get 1
          block (result i32)  ;; label = @4
            local.get 0
            i32.load offset=20
            i32.const -2147483647
            i32.eq
            if  ;; label = @5
              local.get 1
              local.get 0
              i64.load offset=8 align=4
              i64.store offset=4 align=4
              local.get 1
              i32.const 12
              i32.add
              local.get 0
              i32.const 16
              i32.add
              i32.load
              i32.store
              i32.const 0
              br 1 (;@4;)
            end
            local.get 0
            i32.const 40
            i32.add
            local.get 0
            i32.const 28
            i32.add
            i32.load
            local.tee 3
            i32.store
            local.get 0
            local.get 0
            i64.load offset=20 align=4
            local.tee 27
            i64.store offset=32
            local.get 1
            i32.const 12
            i32.add
            local.get 3
            i32.store
            local.get 1
            local.get 27
            i64.store offset=4 align=4
            local.get 0
            i32.load offset=8
            local.tee 1
            if  ;; label = @5
              local.get 0
              i32.load offset=12
              local.get 1
              i32.const 1
              call 366
            end
            i32.const 1
          end
          i32.store
          local.get 0
          i32.const 48
          i32.add
          global.set 0
          local.get 5
          i32.const 116
          i32.add
          local.set 0
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.load offset=112
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.const 304
                i32.add
                local.get 0
                i32.const 8
                i32.add
                i32.load
                i32.store
                local.get 5
                local.get 0
                i64.load align=4
                i64.store offset=296
                br 1 (;@5;)
              end
              local.get 5
              i32.const -64
              i32.sub
              local.get 0
              i32.const 8
              i32.add
              i32.load
              i32.store
              local.get 5
              local.get 0
              i64.load align=4
              i64.store offset=56
              local.get 5
              i32.const 160
              i32.add
              i32.const 1053747
              i32.const 84
              local.get 5
              i32.const 56
              i32.add
              call 221
              local.get 5
              i32.const 304
              i32.add
              local.tee 0
              local.get 5
              i32.const 172
              i32.add
              local.tee 1
              i32.load
              i32.store
              local.get 5
              i32.const 320
              i32.add
              local.tee 3
              local.get 5
              i32.const 184
              i32.add
              local.tee 2
              i64.load
              i64.store
              local.get 5
              local.get 5
              i64.load offset=164 align=4
              i64.store offset=296
              local.get 5
              local.get 5
              i64.load offset=176
              i64.store offset=312
              local.get 5
              i32.load offset=160
              local.tee 6
              i32.const 13
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 5
            i32.const 24
            i32.add
            local.get 5
            i32.const 304
            i32.add
            i32.load
            i32.store
            local.get 5
            local.get 5
            i64.load offset=296
            i64.store offset=16
            local.get 5
            i32.const 16
            i32.add
            call 550
            local.set 0
            local.get 5
            i32.load offset=4
            local.tee 1
            if  ;; label = @5
              local.get 5
              i32.load offset=8
              local.get 1
              i32.const 1
              call 366
            end
            local.get 5
            i32.const 352
            i32.add
            global.set 0
            local.get 0
            br 3 (;@1;)
          end
          local.get 1
          local.get 0
          i32.load
          i32.store
          local.get 2
          local.get 3
          i64.load
          i64.store
          local.get 5
          local.get 6
          i32.store offset=160
          local.get 5
          local.get 5
          i64.load offset=296
          i64.store offset=164 align=4
          local.get 5
          local.get 5
          i64.load offset=312
          i64.store offset=176
          i32.const 1056115
          i32.const 43
          local.get 5
          i32.const 160
          i32.add
          i32.const 1056160
          i32.const 1056416
          call 626
          unreachable
        end
        i32.const 1053252
        i32.const 55
        local.get 5
        i32.const 351
        i32.add
        i32.const 1053308
        i32.const 1053400
        call 626
        unreachable
      end
      i32.const 1056620
      i32.const 55
      local.get 5
      i32.const 351
      i32.add
      i32.const 1056676
      i32.const 1056768
      call 626
      unreachable
    end)

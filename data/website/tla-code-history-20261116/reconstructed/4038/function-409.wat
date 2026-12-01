  (func (;409;) (type 5) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 176
    i32.add
    local.get 4
    call 478
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      i32.load offset=184
                      local.tee 15
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=180
                        local.set 14
                        i32.const 1083473
                        i32.load8_u
                        drop
                        local.get 15
                        i32.const 3
                        i32.shl
                        local.tee 12
                        i32.const 4
                        call 367
                        local.tee 13
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 13
                        local.set 6
                        local.get 15
                        local.set 10
                        loop  ;; label = @11
                          local.get 14
                          local.get 11
                          i32.const 20
                          i32.mul
                          i32.add
                          local.set 16
                          local.get 6
                          block (result i32)  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 7
                                        local.get 14
                                        i32.add
                                        local.tee 9
                                        i32.load8_u
                                        i32.const 1
                                        i32.sub
                                        br_table 1 (;@17;) 2 (;@16;) 3 (;@15;) 4 (;@14;) 5 (;@13;) 0 (;@18;)
                                      end
                                      local.get 9
                                      i32.const 8
                                      i32.add
                                      i32.load
                                      local.set 8
                                      local.get 9
                                      i32.const 4
                                      i32.add
                                      i32.load
                                      br 5 (;@12;)
                                    end
                                    i32.const 1
                                    local.set 8
                                    local.get 9
                                    i32.const 1
                                    i32.add
                                    br 4 (;@12;)
                                  end
                                  i32.const 2
                                  local.set 8
                                  local.get 16
                                  i32.const 1
                                  i32.add
                                  br 3 (;@12;)
                                end
                                i32.const 4
                                local.set 8
                                local.get 16
                                i32.const 1
                                i32.add
                                br 2 (;@12;)
                              end
                              i32.const 8
                              local.set 8
                              local.get 16
                              i32.const 1
                              i32.add
                              br 1 (;@12;)
                            end
                            i32.const 16
                            local.set 8
                            local.get 16
                            i32.const 1
                            i32.add
                          end
                          i32.store
                          local.get 6
                          i32.const 4
                          i32.add
                          local.get 8
                          i32.store
                          local.get 7
                          i32.const 20
                          i32.add
                          local.set 7
                          local.get 6
                          i32.const 8
                          i32.add
                          local.set 6
                          local.get 11
                          i32.const 1
                          i32.add
                          local.set 11
                          local.get 10
                          i32.const 1
                          i32.sub
                          local.tee 10
                          br_if 0 (;@11;)
                        end
                        local.get 5
                        i32.const 12
                        i32.store offset=136
                        local.get 5
                        i32.const 1063384
                        i32.store offset=132
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 15
                                  i32.const 1
                                  i32.sub
                                  local.tee 10
                                  i32.eqz
                                  if  ;; label = @16
                                    i32.const 4
                                    local.set 9
                                    br 1 (;@15;)
                                  end
                                  local.get 10
                                  i32.const 107374182
                                  i32.gt_u
                                  br_if 1 (;@14;)
                                  local.get 10
                                  i32.const 20
                                  i32.mul
                                  local.tee 8
                                  i32.const 0
                                  i32.lt_s
                                  br_if 1 (;@14;)
                                  i32.const 1083473
                                  i32.load8_u
                                  drop
                                  local.get 8
                                  i32.const 4
                                  call 367
                                  local.tee 9
                                  i32.eqz
                                  br_if 2 (;@13;)
                                  i32.const 0
                                  local.set 11
                                  local.get 15
                                  i32.const 2
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 10
                                    i32.const -2
                                    i32.and
                                    local.set 8
                                    local.get 9
                                    local.set 6
                                    local.get 13
                                    local.set 7
                                    loop  ;; label = @17
                                      local.get 6
                                      i32.const 0
                                      i32.store8
                                      local.get 6
                                      i32.const 4
                                      i32.add
                                      local.get 7
                                      i64.load align=4
                                      i64.store align=4
                                      local.get 6
                                      i32.const 20
                                      i32.add
                                      i32.const 0
                                      i32.store8
                                      local.get 6
                                      i32.const 24
                                      i32.add
                                      local.get 7
                                      i32.const 8
                                      i32.add
                                      i64.load align=4
                                      i64.store align=4
                                      local.get 6
                                      i32.const 40
                                      i32.add
                                      local.set 6
                                      local.get 7
                                      i32.const 16
                                      i32.add
                                      local.set 7
                                      local.get 8
                                      local.get 11
                                      i32.const 2
                                      i32.add
                                      local.tee 11
                                      i32.ne
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 10
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 9
                                  local.get 11
                                  i32.const 20
                                  i32.mul
                                  i32.add
                                  local.tee 8
                                  i32.const 0
                                  i32.store8
                                  local.get 8
                                  local.get 13
                                  local.get 11
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  i64.load align=4
                                  i64.store offset=4 align=4
                                end
                                local.get 5
                                i32.const 144
                                i32.add
                                local.get 5
                                i32.const 132
                                i32.add
                                local.get 9
                                local.get 10
                                local.get 13
                                local.get 10
                                i32.const 3
                                i32.shl
                                i32.add
                                local.tee 8
                                i32.load
                                local.get 8
                                i32.load offset=4
                                call 476
                                local.get 10
                                if  ;; label = @15
                                  local.get 9
                                  local.get 10
                                  i32.const 20
                                  i32.mul
                                  i32.const 4
                                  call 368
                                end
                                local.get 5
                                i32.const 200
                                i32.add
                                local.get 5
                                i32.const 152
                                i32.add
                                i32.load
                                i32.store
                                local.get 5
                                local.get 5
                                i64.load offset=144 align=4
                                i64.store offset=192
                                local.get 13
                                local.get 12
                                i32.const 4
                                call 368
                                local.get 5
                                i32.load offset=176
                                local.tee 13
                                if  ;; label = @15
                                  local.get 14
                                  local.get 13
                                  i32.const 20
                                  i32.mul
                                  i32.const 4
                                  call 368
                                end
                                local.get 4
                                i32.load
                                local.tee 13
                                if  ;; label = @15
                                  local.get 4
                                  i32.load offset=4
                                  local.get 13
                                  i32.const 1
                                  call 368
                                end
                                local.get 5
                                i32.const 56
                                i32.add
                                local.get 5
                                i32.const 200
                                i32.add
                                i32.load
                                i32.store
                                local.get 5
                                local.get 5
                                i64.load offset=192
                                i64.store offset=48
                                local.get 5
                                i32.const 144
                                i32.add
                                local.get 1
                                local.get 2
                                local.get 3
                                local.get 5
                                i32.const 48
                                i32.add
                                call 410
                                local.get 5
                                i32.const 88
                                i32.add
                                local.tee 2
                                local.get 5
                                i32.const 156
                                i32.add
                                i32.load
                                i32.store
                                local.get 5
                                local.get 5
                                i64.load offset=148 align=4
                                i64.store offset=80
                                local.get 5
                                i32.load offset=144
                                local.tee 1
                                i32.const 13
                                i32.ne
                                br_if 3 (;@11;)
                                local.get 5
                                i32.const 72
                                i32.add
                                local.get 2
                                i32.load
                                i32.store
                                local.get 5
                                local.get 5
                                i64.load offset=80
                                i64.store offset=64
                                local.get 5
                                i32.const 40
                                i32.add
                                local.get 5
                                i32.const -64
                                i32.sub
                                call 539
                                local.get 5
                                i32.load offset=44
                                br_if 2 (;@12;)
                                local.get 0
                                i64.const -9223372036854775795
                                i64.store
                                br 12 (;@2;)
                              end
                              call 624
                              unreachable
                            end
                            i32.const 4
                            local.get 8
                            call 625
                            unreachable
                          end
                          local.get 5
                          i32.const 32
                          i32.add
                          local.get 5
                          i32.const -64
                          i32.sub
                          call 539
                          local.get 5
                          i64.load offset=32
                          local.set 17
                          local.get 5
                          i32.const 128
                          i32.store8 offset=188
                          i32.const 0
                          local.set 10
                          local.get 5
                          i32.const 0
                          i32.store offset=184
                          local.get 5
                          local.get 17
                          i64.store offset=176 align=4
                          local.get 5
                          i32.const 24
                          i32.add
                          local.get 5
                          i32.const 176
                          i32.add
                          call 581
                          local.get 5
                          i32.load8_u offset=24
                          i32.eqz
                          if  ;; label = @12
                            i32.const -2147483644
                            local.set 11
                            br 7 (;@5;)
                          end
                          local.get 5
                          i32.load8_u offset=25
                          i32.const 91
                          i32.ne
                          if  ;; label = @12
                            i32.const -2147483634
                            local.set 11
                            br 7 (;@5;)
                          end
                          block  ;; label = @12
                            local.get 5
                            i32.load8_u offset=188
                            local.tee 1
                            if  ;; label = @13
                              local.get 5
                              local.get 1
                              i32.const 1
                              i32.sub
                              local.tee 1
                              i32.store8 offset=188
                              local.get 1
                              i32.const 255
                              i32.and
                              br_if 1 (;@12;)
                              i32.const -2147483628
                              local.set 11
                              br 8 (;@5;)
                            end
                            i32.const 1061968
                            i32.const 33
                            i32.const 1063104
                            call 638
                            unreachable
                          end
                          local.get 5
                          i32.const 176
                          i32.add
                          local.tee 1
                          call 574
                          i32.const 0
                          local.set 8
                          local.get 5
                          i32.const 0
                          i32.store offset=200
                          local.get 5
                          i64.const 17179869184
                          i64.store offset=192 align=4
                          local.get 5
                          i32.const 16
                          i32.add
                          local.get 1
                          call 581
                          block  ;; label = @12
                            local.get 5
                            i32.load8_u offset=16
                            i32.eqz
                            if  ;; label = @13
                              i32.const 4
                              local.set 1
                              i32.const -2147483647
                              local.set 11
                              br 1 (;@12;)
                            end
                            local.get 5
                            i32.load8_u offset=17
                            local.set 7
                            i32.const 0
                            local.set 6
                            i32.const 4
                            local.set 1
                            local.get 5
                            i32.const 155
                            i32.add
                            local.set 13
                            i32.const 1
                            local.set 2
                            block (result i32)  ;; label = @13
                              block  ;; label = @14
                                loop  ;; label = @15
                                  block  ;; label = @16
                                    local.get 7
                                    i32.const 255
                                    i32.and
                                    local.tee 3
                                    i32.const 44
                                    i32.ne
                                    if  ;; label = @17
                                      local.get 3
                                      i32.const 93
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 5
                                        i32.load offset=192
                                        local.set 7
                                        br 10 (;@8;)
                                      end
                                      local.get 2
                                      i32.eqz
                                      br_if 3 (;@14;)
                                      i32.const 0
                                      local.set 2
                                      br 1 (;@16;)
                                    end
                                    local.get 5
                                    i32.const 176
                                    i32.add
                                    local.tee 3
                                    call 574
                                    local.get 5
                                    i32.const 8
                                    i32.add
                                    local.get 3
                                    call 581
                                    local.get 5
                                    i32.load8_u offset=8
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 8
                                      i32.const -2147483644
                                      br 4 (;@13;)
                                    end
                                    local.get 5
                                    i32.load8_u offset=9
                                    local.set 7
                                  end
                                  i32.const -2147483629
                                  local.get 7
                                  i32.const 255
                                  i32.and
                                  i32.const 93
                                  i32.eq
                                  br_if 2 (;@13;)
                                  drop
                                  local.get 5
                                  i32.const 144
                                  i32.add
                                  local.get 5
                                  i32.const 176
                                  i32.add
                                  call 411
                                  local.get 5
                                  i32.load16_u offset=153 align=1
                                  local.get 13
                                  i32.load8_u
                                  i32.const 16
                                  i32.shl
                                  i32.or
                                  local.set 8
                                  local.get 5
                                  i32.load offset=156
                                  local.set 14
                                  local.get 5
                                  i32.load8_u offset=152
                                  local.set 9
                                  local.get 5
                                  i32.load offset=148
                                  local.tee 15
                                  local.get 5
                                  i32.load offset=144
                                  br_if 2 (;@13;)
                                  drop
                                  local.get 5
                                  i32.load offset=192
                                  local.set 7
                                  local.get 15
                                  i32.const -2147483648
                                  i32.eq
                                  br_if 7 (;@8;)
                                  local.get 6
                                  local.get 7
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 5
                                    i32.const 192
                                    i32.add
                                    local.set 10
                                    global.get 0
                                    i32.const 32
                                    i32.sub
                                    local.tee 12
                                    global.set 0
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 6
                                        i32.const 1
                                        i32.add
                                        local.tee 3
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        i32.const 4
                                        local.set 6
                                        i32.const 4
                                        local.get 10
                                        i32.load
                                        local.tee 7
                                        i32.const 1
                                        i32.shl
                                        local.tee 1
                                        local.get 3
                                        local.get 1
                                        local.get 3
                                        i32.gt_u
                                        select
                                        local.tee 1
                                        local.get 1
                                        i32.const 4
                                        i32.le_u
                                        select
                                        local.tee 4
                                        i32.const 12
                                        i32.mul
                                        local.set 3
                                        local.get 1
                                        i32.const 178956971
                                        i32.lt_u
                                        i32.const 2
                                        i32.shl
                                        local.set 1
                                        block  ;; label = @19
                                          local.get 7
                                          i32.eqz
                                          if  ;; label = @20
                                            i32.const 0
                                            local.set 6
                                            br 1 (;@19;)
                                          end
                                          local.get 12
                                          local.get 7
                                          i32.const 12
                                          i32.mul
                                          i32.store offset=28
                                          local.get 12
                                          local.get 10
                                          i32.load offset=4
                                          i32.store offset=20
                                        end
                                        local.get 12
                                        local.get 6
                                        i32.store offset=24
                                        local.get 12
                                        i32.const 8
                                        i32.add
                                        local.get 1
                                        local.get 3
                                        local.get 12
                                        i32.const 20
                                        i32.add
                                        call 132
                                        local.get 12
                                        i32.load offset=8
                                        if  ;; label = @19
                                          local.get 12
                                          i32.load offset=12
                                          local.tee 0
                                          i32.eqz
                                          br_if 1 (;@18;)
                                          local.get 0
                                          local.get 12
                                          i32.load offset=16
                                          call 625
                                          unreachable
                                        end
                                        local.get 12
                                        i32.load offset=12
                                        local.set 1
                                        local.get 10
                                        local.get 4
                                        i32.store
                                        local.get 10
                                        local.get 1
                                        i32.store offset=4
                                        local.get 12
                                        i32.const 32
                                        i32.add
                                        global.set 0
                                        br 1 (;@17;)
                                      end
                                      call 624
                                      unreachable
                                    end
                                    local.get 5
                                    i32.load offset=200
                                    local.set 6
                                    local.get 5
                                    i32.load offset=196
                                    local.set 1
                                  end
                                  local.get 1
                                  local.get 6
                                  i32.const 12
                                  i32.mul
                                  i32.add
                                  local.tee 3
                                  local.get 14
                                  i32.store offset=8
                                  local.get 3
                                  local.get 8
                                  i32.const 8
                                  i32.shl
                                  local.get 9
                                  i32.or
                                  i32.store offset=4
                                  local.get 3
                                  local.get 15
                                  i32.store
                                  local.get 5
                                  local.get 6
                                  i32.const 1
                                  i32.add
                                  local.tee 6
                                  i32.store offset=200
                                  local.get 5
                                  local.get 5
                                  i32.const 176
                                  i32.add
                                  call 581
                                  local.get 5
                                  i32.load8_u offset=1
                                  local.set 7
                                  local.get 5
                                  i32.load8_u
                                  br_if 0 (;@15;)
                                end
                                i32.const 0
                                local.set 8
                                i32.const -2147483647
                                br 1 (;@13;)
                              end
                              i32.const -2147483641
                            end
                            local.set 11
                            local.get 5
                            i32.load offset=196
                            local.set 1
                            local.get 6
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 1
                            local.set 7
                            loop  ;; label = @13
                              local.get 7
                              i32.load
                              local.tee 2
                              if  ;; label = @14
                                local.get 7
                                i32.const 4
                                i32.add
                                i32.load
                                local.get 2
                                i32.const 1
                                call 368
                              end
                              local.get 7
                              i32.const 12
                              i32.add
                              local.set 7
                              local.get 6
                              i32.const 1
                              i32.sub
                              local.tee 6
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 5
                          i32.load offset=192
                          local.tee 2
                          if  ;; label = @12
                            local.get 1
                            local.get 2
                            i32.const 12
                            i32.mul
                            i32.const 4
                            call 368
                          end
                          local.get 5
                          i32.load8_u offset=188
                          i32.const 255
                          i32.eq
                          br_if 4 (;@7;)
                          local.get 9
                          i32.const 255
                          i32.and
                          local.get 8
                          i32.const 8
                          i32.shl
                          i32.or
                          local.set 10
                          br 6 (;@5;)
                        end
                        local.get 5
                        i32.const 120
                        i32.add
                        local.get 5
                        i32.const 168
                        i32.add
                        i64.load
                        local.tee 18
                        i64.store
                        local.get 5
                        local.get 5
                        i64.load offset=160
                        local.tee 17
                        i64.store offset=112
                        local.get 0
                        local.get 1
                        i32.store
                        local.get 0
                        local.get 5
                        i64.load offset=80
                        i64.store offset=4 align=4
                        local.get 0
                        i32.const 12
                        i32.add
                        local.get 2
                        i32.load
                        i32.store
                        local.get 0
                        local.get 17
                        i64.store offset=16
                        local.get 0
                        i32.const 24
                        i32.add
                        local.get 18
                        i64.store
                        br 9 (;@1;)
                      end
                      i32.const 1061968
                      i32.const 33
                      i32.const 1061944
                      call 638
                      unreachable
                    end
                    i32.const 4
                    local.get 12
                    call 625
                    unreachable
                  end
                  local.get 5
                  i32.load8_u offset=188
                  i32.const 1
                  i32.add
                  local.tee 4
                  i32.const 255
                  i32.and
                  local.get 4
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const 199
                  i32.add
                  i32.load8_u
                  local.set 3
                  local.get 5
                  i32.load16_u offset=197 align=1
                  local.set 2
                  local.get 5
                  i32.load8_u offset=196
                  local.set 1
                  local.get 5
                  local.get 4
                  i32.store8 offset=188
                  local.get 1
                  local.get 2
                  local.get 3
                  i32.const 16
                  i32.shl
                  i32.or
                  i32.const 8
                  i32.shl
                  i32.or
                  local.set 8
                  local.get 5
                  i32.const 144
                  i32.add
                  local.get 5
                  i32.const 176
                  i32.add
                  call 576
                  local.get 5
                  i32.load offset=144
                  local.tee 11
                  i32.const -2147483627
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 5
                  i32.load offset=152
                  local.set 14
                  local.get 5
                  i32.load offset=148
                  local.set 10
                  local.get 6
                  if  ;; label = @8
                    local.get 8
                    local.set 9
                    loop  ;; label = @9
                      local.get 9
                      i32.load
                      local.tee 1
                      if  ;; label = @10
                        local.get 9
                        i32.const 4
                        i32.add
                        i32.load
                        local.get 1
                        i32.const 1
                        call 368
                      end
                      local.get 9
                      i32.const 12
                      i32.add
                      local.set 9
                      local.get 6
                      i32.const 1
                      i32.sub
                      local.tee 6
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 7
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 8
                  local.get 7
                  i32.const 12
                  i32.mul
                  i32.const 4
                  call 368
                  br 2 (;@5;)
                end
                i32.const 1060656
                i32.const 28
                i32.const 1063104
                call 638
                unreachable
              end
              local.get 5
              i32.const 144
              i32.add
              local.get 5
              i32.const 176
              i32.add
              call 575
              local.get 5
              i32.load offset=144
              local.tee 11
              i32.const -2147483627
              i32.eq
              br_if 1 (;@4;)
              local.get 5
              i32.load offset=152
              local.set 14
              local.get 5
              i32.load offset=148
              local.set 10
              local.get 6
              if  ;; label = @6
                local.get 8
                local.set 9
                loop  ;; label = @7
                  local.get 9
                  i32.load
                  local.tee 1
                  if  ;; label = @8
                    local.get 9
                    i32.const 4
                    i32.add
                    i32.load
                    local.get 1
                    i32.const 1
                    call 368
                  end
                  local.get 9
                  i32.const 12
                  i32.add
                  local.set 9
                  local.get 6
                  i32.const 1
                  i32.sub
                  local.tee 6
                  br_if 0 (;@7;)
                end
              end
              local.get 7
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              local.get 7
              i32.const 12
              i32.mul
              i32.const 4
              call 368
            end
            local.get 5
            local.get 14
            i32.store offset=140
            local.get 5
            local.get 10
            i32.store offset=136
            local.get 5
            local.get 11
            i32.store offset=132
            local.get 5
            i32.const 144
            i32.add
            i32.const 1061613
            i32.const 46
            local.get 5
            i32.const 132
            i32.add
            call 402
            local.get 5
            i32.const 104
            i32.add
            local.tee 2
            local.get 5
            i32.const 168
            i32.add
            i64.load
            i64.store
            local.get 5
            local.get 5
            i64.load offset=160
            i64.store offset=96
            local.get 5
            i32.load offset=156
            local.set 6
            local.get 5
            i32.load offset=152
            local.set 8
            local.get 5
            i32.load offset=148
            local.set 7
            local.get 5
            i32.load offset=144
            local.tee 1
            i32.const 13
            i32.ne
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 6
          i32.store offset=12
          local.get 0
          local.get 8
          i32.store offset=8
          local.get 0
          local.get 7
          i32.store offset=4
          local.get 0
          i32.const 13
          i32.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 6
        i32.store offset=12
        local.get 0
        local.get 8
        i32.store offset=8
        local.get 0
        local.get 7
        i32.store offset=4
        local.get 0
        local.get 1
        i32.store
        local.get 0
        local.get 5
        i64.load offset=96
        i64.store offset=16
        local.get 0
        i32.const 24
        i32.add
        local.get 2
        i64.load
        i64.store
      end
      local.get 5
      i32.load offset=64
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=68
      local.get 0
      i32.const 1
      call 368
    end
    local.get 5
    i32.const 208
    i32.add
    global.set 0)

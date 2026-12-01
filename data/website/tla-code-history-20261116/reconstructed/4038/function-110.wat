  (func (;110;) (type 4) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 44
    i32.add
    local.tee 7
    local.get 2
    call 436
    local.get 1
    i32.const 16
    i32.add
    local.set 9
    global.get 0
    i32.const -64
    i32.add
    local.tee 5
    global.set 0
    local.get 5
    i32.const 36
    i32.add
    local.tee 2
    local.get 7
    call 629
    i32.const 1083473
    i32.load8_u
    drop
    block  ;; label = @1
      block  ;; label = @2
        i32.const 17
        i32.const 1
        call 367
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1050274
          i32.const 17
          call 689
          local.set 1
          local.get 5
          i32.const 17
          i32.store offset=56
          local.get 5
          local.get 1
          i32.store offset=52
          local.get 5
          i32.const 17
          i32.store offset=48
          local.get 5
          local.get 9
          i32.load
          local.get 9
          i32.load offset=4
          local.get 2
          local.get 5
          i32.const 48
          i32.add
          call 409
          local.get 5
          i32.load offset=12
          local.set 6
          local.get 5
          i32.load offset=8
          local.set 1
          local.get 5
          i32.load offset=4
          local.set 8
          local.get 5
          i32.load
          local.tee 2
          i32.const 13
          i32.ne
          br_if 1 (;@2;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 8
              i32.const -2147483648
              i32.eq
              br_if 0 (;@5;)
              local.get 6
              if  ;; label = @6
                local.get 3
                i32.load offset=8
                local.set 10
                local.get 3
                i32.load offset=4
                local.set 9
                local.get 6
                i32.const 12
                i32.mul
                local.set 7
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  local.get 10
                  local.get 1
                  local.get 2
                  i32.add
                  local.tee 3
                  i32.const 8
                  i32.add
                  i32.load
                  i32.eq
                  if  ;; label = @8
                    local.get 3
                    i32.const 4
                    i32.add
                    i32.load
                    local.get 9
                    local.get 10
                    call 686
                    i32.eqz
                    br_if 4 (;@4;)
                  end
                  local.get 7
                  local.get 2
                  i32.const 12
                  i32.add
                  local.tee 2
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 1
                local.set 2
                loop  ;; label = @7
                  local.get 2
                  i32.load
                  local.tee 3
                  if  ;; label = @8
                    local.get 2
                    i32.const 4
                    i32.add
                    i32.load
                    local.get 3
                    i32.const 1
                    call 368
                  end
                  local.get 2
                  i32.const 12
                  i32.add
                  local.set 2
                  local.get 6
                  i32.const 1
                  i32.sub
                  local.tee 6
                  br_if 0 (;@7;)
                end
              end
              local.get 8
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 8
              i32.const 12
              i32.mul
              i32.const 4
              call 368
            end
            local.get 4
            i32.const 15
            i32.store16
            br 3 (;@1;)
          end
          local.get 4
          i32.const 271
          i32.store16
          local.get 1
          local.set 2
          loop  ;; label = @4
            local.get 2
            i32.load
            local.tee 3
            if  ;; label = @5
              local.get 2
              i32.const 4
              i32.add
              i32.load
              local.get 3
              i32.const 1
              call 368
            end
            local.get 2
            i32.const 12
            i32.add
            local.set 2
            local.get 6
            i32.const 1
            i32.sub
            local.tee 6
            br_if 0 (;@4;)
          end
          local.get 8
          i32.eqz
          br_if 2 (;@1;)
          local.get 1
          local.get 8
          i32.const 12
          i32.mul
          i32.const 4
          call 368
          br 2 (;@1;)
        end
        i32.const 1
        i32.const 17
        call 625
        unreachable
      end
      local.get 5
      i32.const 56
      i32.add
      local.get 5
      i32.const 24
      i32.add
      i64.load
      local.tee 11
      i64.store
      local.get 5
      local.get 5
      i64.load offset=16
      local.tee 12
      i64.store offset=48
      local.get 4
      local.get 6
      i32.store offset=20
      local.get 4
      local.get 1
      i32.store offset=16
      local.get 4
      local.get 8
      i32.store offset=12
      local.get 4
      local.get 2
      i32.store offset=8
      local.get 4
      i32.const 0
      i32.store8
      local.get 4
      local.get 12
      i64.store offset=24
      local.get 4
      i32.const 32
      i32.add
      local.get 11
      i64.store
    end
    local.get 5
    i32.const -64
    i32.sub
    global.set 0
    local.get 4
    i32.load8_u offset=1
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        local.get 4
        i32.load8_u
        local.tee 3
        i32.const 15
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.load offset=44
          local.tee 1
          if  ;; label = @4
            local.get 4
            i32.load offset=48
            local.get 1
            i32.const 1
            call 368
          end
          local.get 7
          if  ;; label = @4
            local.get 4
            i64.const 8734
            i64.const 0
            i64.const 19472
            i64.const 0
            call 517
            local.get 4
            i32.load
            br_if 2 (;@2;)
          end
          local.get 0
          i32.const 28
          i32.store8
          br 2 (;@1;)
        end
        local.get 4
        i32.const 86
        i32.add
        local.tee 2
        local.get 4
        i32.const 32
        i32.add
        i64.load align=2
        i64.store align=2
        local.get 4
        i32.const 80
        i32.add
        local.tee 1
        local.get 4
        i32.const 26
        i32.add
        i64.load align=2
        i64.store
        local.get 4
        i32.const 72
        i32.add
        local.get 4
        i32.const 18
        i32.add
        i64.load align=2
        local.tee 13
        i64.store
        local.get 4
        i32.const -64
        i32.sub
        local.get 4
        i32.const 10
        i32.add
        i64.load align=2
        local.tee 11
        i64.store
        local.get 4
        local.get 4
        i64.load offset=2 align=2
        local.tee 12
        i64.store offset=56
        local.get 0
        local.get 7
        i32.store8 offset=1
        local.get 0
        local.get 3
        i32.store8
        local.get 0
        local.get 12
        i64.store offset=2 align=2
        local.get 0
        i32.const 10
        i32.add
        local.get 11
        i64.store align=2
        local.get 0
        i32.const 18
        i32.add
        local.get 13
        i64.store align=2
        local.get 0
        i32.const 26
        i32.add
        local.get 1
        i64.load
        i64.store align=2
        local.get 0
        i32.const 32
        i32.add
        local.get 2
        i64.load align=2
        i64.store align=2
        local.get 4
        i32.load offset=44
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        i32.load offset=48
        local.get 0
        i32.const 1
        call 368
        br 1 (;@1;)
      end
      local.get 4
      i32.load offset=4
      local.set 1
      local.get 4
      i64.load offset=24
      local.set 11
      local.get 4
      i64.load offset=8
      local.set 12
      local.get 0
      i32.const 16
      i32.add
      local.get 4
      i32.const 16
      i32.add
      i64.load
      i64.store
      local.get 0
      local.get 12
      i64.store offset=8
      local.get 0
      local.get 11
      i64.store offset=24
      local.get 0
      local.get 1
      i32.store offset=4
      local.get 0
      i32.const 18
      i32.store8
    end
    local.get 4
    i32.const 96
    i32.add
    global.set 0)

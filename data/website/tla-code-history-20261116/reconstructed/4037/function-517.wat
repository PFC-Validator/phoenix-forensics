  (func (;517;) (type 9) (param i32 i64 i64 i64 i64)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    block (result i32)  ;; label = @1
      local.get 1
      local.get 3
      i64.lt_u
      local.tee 6
      local.get 2
      local.get 4
      i64.lt_u
      local.get 2
      local.get 4
      i64.eq
      select
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 3
        i64.sub
        i64.store offset=8
        local.get 0
        i32.const 16
        i32.add
        local.get 2
        local.get 4
        i64.sub
        local.get 6
        i64.extend_i32_u
        i64.sub
        i64.store
        i32.const 0
        br 1 (;@1;)
      end
      local.get 5
      i32.const 4
      i32.add
      i32.const 1
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      call 501
      local.get 0
      i32.const 28
      i32.add
      local.get 5
      i32.const 28
      i32.add
      i32.load
      i32.store
      local.get 0
      i32.const 20
      i32.add
      local.get 5
      i32.const 20
      i32.add
      i64.load align=4
      i64.store align=4
      local.get 0
      i32.const 12
      i32.add
      local.get 5
      i32.const 12
      i32.add
      i64.load align=4
      i64.store align=4
      local.get 0
      local.get 5
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      i32.const 1
    end
    i32.store
    local.get 5
    i32.const 32
    i32.add
    global.set 0)

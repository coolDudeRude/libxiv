include(crt0.s)
include(sys.s)

_main:
  push "sentinel" ; must survive both asserts
  push [1]
  push "FAIL: assert(1)"
  call sys::assert
  push [-5]
  push "FAIL: assert(-5)"
  call sys::assert
  call io::print
  ret [0]

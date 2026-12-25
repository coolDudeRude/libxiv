include(crt0.s)
include(sys.s)

_main:
  call sys::abort
  push "FAIL: abort returned"
  call io::print
  ret [0]

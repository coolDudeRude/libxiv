include(crt0.s)
include(sys.s)

_main:
  push "boom"
  call sys::panic
  push "FAIL: panic returned"
  call io::print
  ret [0]

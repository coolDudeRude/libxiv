include(crt0.s)
include(sys.s)

_main:
  push [0]
  push "assert fired"
  call sys::assert
  push "FAIL: assert(0) returned"
  call io::print
  ret [0]

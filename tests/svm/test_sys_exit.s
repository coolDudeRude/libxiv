include(crt0.s)
include(sys.s)

_nested:
  push "nested"
  call io::print
  push [7]
  call sys::exit
  ret

_main:
  call _nested
  push "FAIL: exit returned"
  call io::print
  ret [0]

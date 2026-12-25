; Program control library

include(crt0.s)
include(io.s)
include(log.s)

.namespace sys

; End the program now from any call depth
exit:
  store code
  push [code]
  store $argc, [1]
  call crt0::_exit
  hlt ; for saftey

; Exit with exit EXIT_FAILURE
abort:
  push [EXIT_FAILURE]
  call sys::exit

; log the error then abort
panic:
  store msg
  push [msg]
  call log::error
  call sys::abort

; Panic if cond is 0
assert:
  store cond, msg
  eval [cond != 0]
  jif _assert_success

  push [msg]
  call sys::panic
_assert_success:
  ret
.endnamespace

include(crt0.s)
include(io.s)

_main:
  push [200]
  call io::print

  push "Hello %s!"
  push [%_cl_name]
  call io::sprintf1
  call io::print

  push "Nice to meet you %s!"
  push [%_cl_name]
  call io::printf1

  store $argc, [1]
  ret [0]


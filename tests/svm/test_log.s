include(crt0.s)
include(log.s)

_main:
  push "This is an info log message"
  call log::info

  push "This is a warning log message"
  call log::warn

  push "This is an error log message"
  call log::error

  push "This is an debug log message"
  call log::debug

  store $argc, [1]
  ret [0]

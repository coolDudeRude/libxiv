; Simple logging library

include(crt0.s)
include(io.s)

.namespace log

; Print with an INFO prefix
info:
  store msg
  push "^7[^3LOG^8::^5INFO^7]: %s"
  push [msg]
  call io::printf1
  ret

; Print with a WARN prefix
warn:
  store msg
  push "^7[^3LOG^8::^3WARN^7]: %s"
  push [msg]
  call io::printf1
  ret

; Print with a ERROR prefix
error:
  store msg
  push "^7[^3LOG^8::^1ERROR^7]: %s"
  push [msg]
  call io::printf1
  ret

; Print with a DEBUG prefix, only when __DEBUG__ is set.
debug:
  store msg
ifdef(`__DEBUG__',
` push "^7[^3LOG^8::^4DEBUG^7]: %s"
  push [msg]
  call io::printf1')
  ret

.endnamespace

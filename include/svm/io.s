; IO library for stackvm

include(crt0.s)

.namespace io

; Prints the top value on the stack to the console
print:
  dot
  ret

; NOTE: These string formating functions are limited
;       because of how the underlying sprintf1s command
;       of rpn works. You can chain together multiple
;       sprintf along with cvar substitution to create
;       more complex strings.
;       For example:
;
;       _main:
;           store x, [200]
;           store x, [300]
;           sprintf %_x, "x=%s", [x]
;           sprintf %_y, "y=%s", [y]
;           ; either push to stack
;           push "${_x !}, ${_y !}"
;           ; or print to the console
;           asis "echo ${_x !}, ${_y !}"
;           ret
;

;# Puts the value into the fmt string. This is here
;# for demonstration. Use `sprintf` built-in instead.
sprintf1:
  store fmt, value
  sprintf tmp, [fmt], [value]
  push [tmp]
  ret

; Print the formated string to the console. Same as
; sprintf1 but instead of pushin the result back to
; the stack, it prints to the console.
printf1:
  store fmt, value
  sprintf %_io_out, [fmt], [value]
  asis "echo ${_io_out !}"
  ret

.endnamespace

; Initialize the virtual machine before anything else is ran

define(EXIT_SUCCESS, 0)
define(EXIT_FAILURE, 1)

.namespace crt0

; main entry point for each program
_start:
  call _init
  call _main
  call _exit

; Initialize the virtual machine setting up required
; variables before the user program is ran.
_init:
  store $mp,   [0] ; memory pointer
  store $argc, [0] ; keep count of arguents pushed to the
                   ; dbstack so functions can use it to check
                   ; stack before pulling from the stack.
  ret

_exit:
  ;# FIXME: use `sp` (stack pointer) to track argument size.
  eval [$argc == 0] ; no arguments where pushed to stack
                    ; _main didn't returned anything
  jif _exit_success

  store _return_code
  ; exit gracefully on return code 0
  eval [_return_code == EXIT_SUCCESS]
  jif _exit_success

_exit_failure:
  sprintf %_out,
          "^3Program ^2__PARENT__^3 exited with exit code ^1%s^7",
          [_return_code]
  asis "echo ${_out !}"
_exit_success:
  hlt

.endnamespace

; Math library

include(crt0.s)
include(sys.s)

.namespace math

; abs(x) -> distance from zero
abs:
  store x
  eval [x < 0]
  jif _abs_negative
  ret [x]
_abs_negative:
  ret [0 - x]

; sign(x) -> -1, 0 or 1
sign:
  store x
  ret [(x > 0) - (x < 0)]

; floor(x) -> round down
floor:
  store x
  store t, [x - (x % 1)]
  eval [t > x]
  jif _floor_adjust
  ret [t]
_floor_adjust:
  ret [t - 1]

; ceil(x) -> round up
ceil:
  store x
  push [0 - x]
  call math::floor
  store r
  ret [0 - r]

; round(x) -> nearset, halves go up
round:
  store x
  push [x + 0.5]
  call math::floor
  ret

; idiv(a, b) -> quotient truncated towards zero
idiv:
  store a, b
  eval [b == 0]
  jif _idiv_zero
  store q, [a / b]
  eval [q < 0]
  jif _idiv_negative
  push [q]
  call math::floor
  ret
_idiv_negative:
  push [q]
  call math::ceil
  ret
_idiv_zero:
  push "math::idiv: division by zero"
  call sys::panic

; clamp(x, lo, hi) -> x limited to [lo, hi]
clamp:
  store x, lo, hi
  eval [x < lo]
  jif _clamp_low
  eval [x > hi]
  jif _clamp_high
  ret [x]
_clamp_low:
  ret [lo]
_clamp_high:
  ret [hi]

; gcd(a, b) -> greatest common divisor of two integers
gcd:
  store a, b
  push [a]
  call math::abs
  store a
  push [b]
  call math::abs
  store b
_gcd_loop:
  eval [b == 0]
  jif _gcd_done
  store t, [a % b]
  store a, [b]
  store b, [t]
  jmp _gcd_loop
_gcd_done:
  ret [a]

; sqrt(x) -> square root
sqrt:
  store x
  eval [x < 0]
  jif _sqrt_negative
  ret [x ** 0.5]
_sqrt_negative:
  push "math::sqrt: negative argument"
  call sys::panic

.endnamespace

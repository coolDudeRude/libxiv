; Every assert should pass, expect a silent exit.
include(crt0.s)
include(math.s)

_main:
  push [-5]
  call math::abs
  eval [*(--sp) == 5]
  push "FAIL: abs(-5)"
  call sys::assert
  push [5]
  call math::abs
  eval [*(--sp) == 5]
  push "FAIL: abs(5)"
  call sys::assert
  push [-3]
  call math::sign
  eval [*(--sp) == -1]
  push "FAIL: sign(-3)"
  call sys::assert
  push [0]
  call math::sign
  eval [*(--sp) == 0]
  push "FAIL: sign(0)"
  call sys::assert
  push [9]
  call math::sign
  eval [*(--sp) == 1]
  push "FAIL: sign(9)"
  call sys::assert
  push [2.5]
  call math::floor
  eval [*(--sp) == 2]
  push "FAIL: floor(2.5)"
  call sys::assert
  push [-2.5]
  call math::floor
  eval [*(--sp) == -3]
  push "FAIL: floor(-2.5)"
  call sys::assert
  push [-2]
  call math::floor
  eval [*(--sp) == -2]
  push "FAIL: floor(-2)"
  call sys::assert
  push [2.5]
  call math::ceil
  eval [*(--sp) == 3]
  push "FAIL: ceil(2.5)"
  call sys::assert
  push [-2.5]
  call math::ceil
  eval [*(--sp) == -2]
  push "FAIL: ceil(-2.5)"
  call sys::assert
  push [2.5]
  call math::round
  eval [*(--sp) == 3]
  push "FAIL: round(2.5)"
  call sys::assert
  push [-2.5]
  call math::round
  eval [*(--sp) == -2]
  push "FAIL: round(-2.5)"
  call sys::assert
  push [7], [2]
  call math::idiv
  eval [*(--sp) == 3]
  push "FAIL: idiv(7, 2)"
  call sys::assert
  push [-7], [2]
  call math::idiv
  eval [*(--sp) == -3]
  push "FAIL: idiv(-7, 2)"
  call sys::assert
  push [5], [0], [10]
  call math::clamp
  eval [*(--sp) == 5]
  push "FAIL: clamp(5, 0, 10)"
  call sys::assert
  push [-1], [0], [10]
  call math::clamp
  eval [*(--sp) == 0]
  push "FAIL: clamp(-1, 0, 10)"
  call sys::assert
  push [11], [0], [10]
  call math::clamp
  eval [*(--sp) == 10]
  push "FAIL: clamp(11, 0, 10)"
  call sys::assert
  push [48], [18]
  call math::gcd
  eval [*(--sp) == 6]
  push "FAIL: gcd(48, 18)"
  call sys::assert
  push [-48], [18]
  call math::gcd
  eval [*(--sp) == 6]
  push "FAIL: gcd(-48, 18)"
  call sys::assert
  push [0], [0]
  call math::gcd
  eval [*(--sp) == 0]
  push "FAIL: gcd(0, 0)"
  call sys::assert
  push [16]
  call math::sqrt
  eval [*(--sp) == 4]
  push "FAIL: sqrt(16)"
  call sys::assert
  ret [0]

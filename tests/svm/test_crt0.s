include(crt0.s)

_main:
  store $argc, [1]
  ret [255]

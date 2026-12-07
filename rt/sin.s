# __rt_sin: sine of $f12 (radians) using a Taylor series; result in $f0.
# Changes $f0, $f12, $f30 and $t9.
__rt_sin:
    addiu   $sp, $sp, -4
    swc1    $f12, 0($sp)            # save x
    mul.s   $f12, $f12, $f12        # $f12 = x^2

    lui     $t9, 0x3638             # 1/362880
    ori     $t9, $t9, 0xEF1D
    mtc1    $t9, $f0

    mul.s   $f0, $f0, $f12
    lui     $t9, 0xB950             # -1/5040
    ori     $t9, $t9, 0x0D01
    mtc1    $t9, $f30
    add.s   $f0, $f0, $f30

    mul.s   $f0, $f0, $f12
    lui     $t9, 0x3C08             # 1/120
    ori     $t9, $t9, 0x8889
    mtc1    $t9, $f30
    add.s   $f0, $f0, $f30

    mul.s   $f0, $f0, $f12
    lui     $t9, 0xBE2A             # -1/6
    ori     $t9, $t9, 0xAAAB
    mtc1    $t9, $f30
    add.s   $f0, $f0, $f30

    mul.s   $f0, $f0, $f12
    lui     $t9, 0x3F80             # 1.0
    mtc1    $t9, $f30
    add.s   $f0, $f0, $f30

    lwc1    $f12, 0($sp)            # restore x
    addiu   $sp, $sp, 4
    mul.s   $f0, $f0, $f12          # x * (...)
    jr      $ra
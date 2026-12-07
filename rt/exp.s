# __rt_exp: e to the power $f12 using a Taylor series; result in $f0.
# Changes $f0, $f12, $f30 and $t9.
__rt_exp:
    lui     $t9, 0x3950             # 1/5040
    ori     $t9, $t9, 0x0D01
    mtc1    $t9, $f0

    mul.s   $f0, $f0, $f12
    lui     $t9, 0x3AB6             # 1/720
    ori     $t9, $t9, 0x0B61
    mtc1    $t9, $f30
    add.s   $f0, $f0, $f30

    mul.s   $f0, $f0, $f12
    lui     $t9, 0x3C08             # 1/120
    ori     $t9, $t9, 0x8889
    mtc1    $t9, $f30
    add.s   $f0, $f0, $f30

    mul.s   $f0, $f0, $f12
    lui     $t9, 0x3D2A             # 1/24
    ori     $t9, $t9, 0xAAAB
    mtc1    $t9, $f30
    add.s   $f0, $f0, $f30

    mul.s   $f0, $f0, $f12
    lui     $t9, 0x3E2A             # 1/6
    ori     $t9, $t9, 0xAAAB
    mtc1    $t9, $f30
    add.s   $f0, $f0, $f30

    mul.s   $f0, $f0, $f12
    lui     $t9, 0x3F00             # 1/2
    mtc1    $t9, $f30
    add.s   $f0, $f0, $f30

    mul.s   $f0, $f0, $f12
    lui     $t9, 0x3F80             # 1.0
    mtc1    $t9, $f30
    add.s   $f0, $f0, $f30

    mul.s   $f0, $f0, $f12
    add.s   $f0, $f0, $f30          # + 1.0 ($f30 still holds 1.0)
    jr      $ra
# __rt_cos: cosine of $f12 (radians) using a Taylor series; result in $f0.
# Changes $f0, $f12, $f30 and $t9.
__rt_cos:
    mul.s   $f12, $f12, $f12        # $f12 = x^2

    lui     $t9, 0x37D0             # 1/40320
    ori     $t9, $t9, 0x0D01
    mtc1    $t9, $f0

    mul.s   $f0, $f0, $f12
    lui     $t9, 0xBAB6             # -1/720
    ori     $t9, $t9, 0x0B61
    mtc1    $t9, $f30
    add.s   $f0, $f0, $f30

    mul.s   $f0, $f0, $f12
    lui     $t9, 0x3D2A             # 1/24
    ori     $t9, $t9, 0xAAAB
    mtc1    $t9, $f30
    add.s   $f0, $f0, $f30

    mul.s   $f0, $f0, $f12
    lui     $t9, 0xBF00             # -1/2
    mtc1    $t9, $f30
    add.s   $f0, $f0, $f30

    mul.s   $f0, $f0, $f12
    lui     $t9, 0x3F80             # 1.0
    mtc1    $t9, $f30
    add.s   $f0, $f0, $f30
    jr      $ra
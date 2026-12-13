# float_math written by hand in plain MIPS, for comparison.
# Expected output: 3.75, 1.25, 2.8125, 3.0, 4.0, 3.8125, 4.5, yes, ok, equal,
#                  48, -48, 54, 100, 165, 100 (one per line)

        .data
x15:    .float 1.5
x225:   .float 2.25
x25:    .float 2.5
x75:    .float 7.5
x16:    .float 16.0
x3:     .float 3.0
x0:     .float 0.0
x1:     .float 1.0
x05:    .float 0.5
xn05:   .float -0.5
x100:   .float 100.0
acc:    .float 1.0
res:    .float 0.0
# series coefficients for the hand-written sin, cos and exp routines
k_5040: .float -0.000198412698
k_120:  .float 0.00833333333
k_6:    .float -0.166666667
k_720:  .float -0.00138888889
k_24:   .float 0.0416666667
k_2:    .float -0.5
e_120:  .float 0.00833333333
e_24:   .float 0.0416666667
e_6:    .float 0.166666667
e_2:    .float 0.5
str_yes: .asciiz "yes"
str_no: .asciiz "no"
str_ok: .asciiz "ok"
str_eq: .asciiz "equal"
nl:     .asciiz "\n"


        .text
main:
        # 1 arithmetic

        lwc1    $f4, x15
        lwc1    $f10, x225
        add.s   $f4, $f4, $f10
        mov.s   $f12, $f4
        li      $v0, 2
        syscall

        li      $v0, 4
        la      $a0, nl
        syscall

        lwc1    $f10, x25
        sub.s   $f4, $f4, $f10
        mov.s   $f12, $f4
        li      $v0, 2
        syscall

        li      $v0, 4
        la      $a0, nl
        syscall

        lwc1    $f10, x225
        mul.s   $f4, $f4, $f10
        mov.s   $f12, $f4
        li      $v0, 2
        syscall

        li      $v0, 4
        la      $a0, nl
        syscall

        lwc1    $f5, x75
        lwc1    $f10, x25
        div.s   $f5, $f5, $f10
        mov.s   $f12, $f5
        li      $v0, 2
        syscall

        li      $v0, 4
        la      $a0, nl
        syscall

        lwc1    $f10, x16
        sqrt.s  $f6, $f10
        mov.s   $f12, $f6
        li      $v0, 2
        syscall

        li      $v0, 4
        la      $a0, nl
        syscall

        # 2 memory destination

        lwc1    $f10, acc
        add.s   $f10, $f10, $f4
        swc1    $f10, acc
        lwc1    $f8, acc
        mov.s   $f12, $f8
        li      $v0, 2
        syscall

        li      $v0, 4
        la      $a0, nl
        syscall

        lwc1    $f10, x15
        add.s   $f5, $f5, $f10
        swc1    $f5, res
        lwc1    $f9, res
        mov.s   $f12, $f9
        li      $v0, 2
        syscall

        li      $v0, 4
        la      $a0, nl
        syscall

        # 3 float compare and jump
        
        lwc1    $f4, x15
        lwc1    $f5, x25
        c.lt.s  $f4, $f5
        bc1t    lt_yes
        li      $v0, 4
        la      $a0, str_no
        syscall

        j       lt_end

lt_yes: li      $v0, 4
        la      $a0, str_yes
        syscall

lt_end: li      $v0, 4
        la      $a0, nl
        syscall

        c.lt.s  $f5, $f4
        bc1t    lt_bad
        li      $v0, 4
        la      $a0, str_ok
        syscall

        j       lt2_end

lt_bad: li      $v0, 4
        la      $a0, str_no
        syscall

lt2_end: li     $v0, 4
        la      $a0, nl
        syscall

        lwc1    $f6, x75
        lwc1    $f10, x25
        div.s   $f6, $f6, $f10
        lwc1    $f7, x3
        c.eq.s  $f6, $f7
        bc1t    eq_yes
        li      $v0, 4
        la      $a0, str_no
        syscall

        j       eq_end

eq_yes: li      $v0, 4
        la      $a0, str_eq
        syscall

eq_end: li      $v0, 4
        la      $a0, nl
        syscall

        # 4 math: print round(value * 100)
        
        lwc1    $f12, x05
        jal     my_sin
        mov.s   $f4, $f0
        jal     show100
        lwc1    $f12, xn05
        jal     my_sin
        mov.s   $f4, $f0
        jal     show100
        lwc1    $f12, x1
        jal     my_cos
        mov.s   $f4, $f0
        jal     show100
        lwc1    $f12, x0
        jal     my_cos
        mov.s   $f4, $f0
        jal     show100
        lwc1    $f12, x05
        jal     my_exp
        mov.s   $f4, $f0
        jal     show100
        lwc1    $f12, x05
        jal     my_sin
        mul.s   $f4, $f0, $f0
        lwc1    $f12, x05
        jal     my_cos
        mul.s   $f5, $f0, $f0
        add.s   $f4, $f4, $f5
        jal     show100
        li      $v0, 10
        syscall

# show100: prints round($f4 * 100) and a newline
show100:
        lwc1    $f10, x100
        mul.s   $f4, $f4, $f10
        round.w.s $f6, $f4
        mfc1    $a0, $f6
        li      $v0, 1
        syscall
        la      $a0, nl
        li      $v0, 4
        syscall
        jr      $ra

# my_sin: $f12 = x, returns sin(x) in $f0 (series up to x^7, for |x| <= 1)
my_sin: mul.s   $f2, $f12, $f12
        lwc1    $f0, k_5040
        mul.s   $f0, $f0, $f2
        lwc1    $f10, k_120
        add.s   $f0, $f0, $f10
        mul.s   $f0, $f0, $f2
        lwc1    $f10, k_6
        add.s   $f0, $f0, $f10
        mul.s   $f0, $f0, $f2
        lwc1    $f10, x1
        add.s   $f0, $f0, $f10
        mul.s   $f0, $f0, $f12
        jr      $ra

# my_cos: $f12 = x, returns cos(x) in $f0 (series up to x^6, for |x| <= 1)
my_cos: mul.s   $f2, $f12, $f12
        lwc1    $f0, k_720
        mul.s   $f0, $f0, $f2
        lwc1    $f10, k_24
        add.s   $f0, $f0, $f10
        mul.s   $f0, $f0, $f2
        lwc1    $f10, k_2
        add.s   $f0, $f0, $f10
        mul.s   $f0, $f0, $f2
        lwc1    $f10, x1
        add.s   $f0, $f0, $f10
        jr      $ra

# my_exp: $f12 = x, returns exp(x) in $f0 (series up to x^5, for |x| <= 1)
my_exp: lwc1    $f0, e_120
        mul.s   $f0, $f0, $f12
        lwc1    $f10, e_24
        add.s   $f0, $f0, $f10
        mul.s   $f0, $f0, $f12
        lwc1    $f10, e_6
        add.s   $f0, $f0, $f10
        mul.s   $f0, $f0, $f12
        lwc1    $f10, e_2
        add.s   $f0, $f0, $f10
        mul.s   $f0, $f0, $f12
        lwc1    $f10, x1
        add.s   $f0, $f0, $f10
        mul.s   $f0, $f0, $f12
        add.s   $f0, $f0, $f10
        jr      $ra

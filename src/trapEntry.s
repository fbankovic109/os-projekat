# 1 "src/trapEntry.S"
# 1 "<built-in>"
# 1 "<command-line>"
# 31 "<command-line>"
# 1 "/usr/riscv64-linux-gnu/include/stdc-predef.h" 1 3
# 32 "<command-line>" 2
# 1 "src/trapEntry.S"
.global trapEntry
.extern handleTrap

trapEntry:

addi sp, sp, -256

sd ra, 0(sp)

sd t0, 8(sp)
sd t1, 16(sp)
sd t2, 24(sp)

sd a0, 32(sp)
sd a1, 40(sp)
sd a2, 48(sp)
sd a3, 56(sp)
sd a4, 64(sp)
sd a5, 72(sp)
sd a6, 80(sp)
sd a7, 88(sp)

sd t3, 96(sp)
sd t4, 104(sp)
sd t5, 112(sp)
sd t6, 120(sp)

sd gp, 128(sp)
sd tp, 136(sp)

sd s0, 144(sp)
sd s1, 152(sp)
sd s2, 160(sp)
sd s3, 168(sp)
sd s4, 176(sp)
sd s5, 184(sp)
sd s6, 192(sp)
sd s7, 200(sp)
sd s8, 208(sp)
sd s9, 216(sp)
sd s10, 224(sp)
sd s11, 232(sp)

mv a0, sp

call handleTrap

ld ra, 0(sp)

ld t0, 8(sp)
ld t1, 16(sp)
ld t2, 24(sp)

ld a0, 32(sp)
ld a1, 40(sp)
ld a2, 48(sp)
ld a3, 56(sp)
ld a4, 64(sp)
ld a5, 72(sp)
ld a6, 80(sp)
ld a7, 88(sp)

ld t3, 96(sp)
ld t4, 104(sp)
ld t5, 112(sp)
ld t6, 120(sp)

ld gp, 128(sp)
ld tp, 136(sp)

ld s0, 144(sp)
ld s1, 152(sp)
ld s2, 160(sp)
ld s3, 168(sp)
ld s4, 176(sp)
ld s5, 184(sp)
ld s6, 192(sp)
ld s7, 200(sp)
ld s8, 208(sp)
ld s9, 216(sp)
ld s10, 224(sp)
ld s11, 232(sp)

addi sp, sp, 256

sret

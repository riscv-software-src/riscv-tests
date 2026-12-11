# See LICENSE for license details.

#*****************************************************************************
# move.S
#-----------------------------------------------------------------------------
#
# This test verifies that fmv.d.x, fmv.x.d, and fsgnj[x|n].d work properly.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64UF
RVTEST_CODE_BEGIN

#TODO: make 32-bit compatible version
#define TEST_FSGNJD(n, insn, new_sign, rs1_sign, rs2_sign) \
  TEST_CASE(n, a0, 0x123456789abcdef0 | (-(new_sign) << 63), \
    li a1, ((rs1_sign) << 63) | 0x123456789abcdef0; \
    li a2, -(rs2_sign); \
    fmv.d.x f1, a1; \
    fmv.d.x f2, a2; \
    insn f0, f1, f2; \
    fmv.x.d a0, f0)

  TEST_FSGNJD(10, fsgnj.d, 0, 0, 0)
  TEST_FSGNJD(11, fsgnj.d, 1, 0, 1)
  TEST_FSGNJD(12, fsgnj.d, 0, 1, 0)
  TEST_FSGNJD(13, fsgnj.d, 1, 1, 1)

  TEST_FSGNJD(20, fsgnjn.d, 1, 0, 0)
  TEST_FSGNJD(21, fsgnjn.d, 0, 0, 1)
  TEST_FSGNJD(22, fsgnjn.d, 1, 1, 0)
  TEST_FSGNJD(23, fsgnjn.d, 0, 1, 1)

  TEST_FSGNJD(30, fsgnjx.d, 0, 0, 0)
  TEST_FSGNJD(31, fsgnjx.d, 1, 0, 1)
  TEST_FSGNJD(32, fsgnjx.d, 1, 1, 0)
  TEST_FSGNJD(33, fsgnjx.d, 0, 1, 1)

// Test fsgnj.s in conjunction with double-precision moves
#define TEST_FSGNJS(n, rd, rs1, rs2) \
  TEST_CASE(n, a0, (rd) | (-((rd) >> 31) << 32), \
    li a1, rs1; \
    li a2, rs2; \
    fmv.d.x f1, a1; \
    fmv.d.x f2, a2; \
    fsgnj.s f0, f1, f2; \
    fmv.x.s a0, f0); \
  TEST_CASE(1##n, a0, (rd) | 0xffffffff00000000, \
    li a1, rs1; \
    li a2, rs2; \
    fmv.d.x f1, a1; \
    fmv.d.x f2, a2; \
    fsgnj.s f0, f1, f2; \
    fmv.x.d a0, f0)

  TEST_FSGNJS(40, qNaNf, 0x7ffffffe12345678, 0)
  TEST_FSGNJS(41, qNaNf, 0xfffffffe12345678, 0)
  TEST_FSGNJS(42, qNaNf, 0x7fffffff12345678, 0)
  TEST_FSGNJS(43, 0x12345678, 0xffffffff12345678, 0)

  TEST_FSGNJS(50, qNaNf, 0x7ffffffe12345678, 0x80000000)
  TEST_FSGNJS(51, qNaNf, 0xfffffffe12345678, 0x80000000)
  TEST_FSGNJS(52, qNaNf, 0x7fffffff12345678, 0x80000000)
  TEST_FSGNJS(53, 0x12345678, 0xffffffff12345678, 0x80000000)

  TEST_FSGNJS(60, 0xffc00000, 0x7ffffffe12345678, 0xffffffff80000000)
  TEST_FSGNJS(61, 0xffc00000, 0xfffffffe12345678, 0xffffffff80000000)
  TEST_FSGNJS(62, 0x92345678, 0xffffffff12345678, 0xffffffff80000000)
  TEST_FSGNJS(63, 0x12345678, 0xffffffff12345678, 0x7fffffff80000000)

// Test fsgnj.d in conjunction with single-precision moves
#define TEST_FSGNJD_SP(n, isnan, rd, rs1, rs2) \
  TEST_CASE(n, a0, ((rd) & 0xffffffff) | (-(((rd) >> 31) & 1) << 32), \
    li a1, rs1; \
    li a2, rs2; \
    fmv.d.x f1, a1; \
    fmv.d.x f2, a2; \
    fsgnj.d f0, f1, f2; \
    feq.s a0, f0, f0; \
    addi a0, a0, -!(isnan); \
    bnez a0, 1f; \
    fmv.x.s a0, f0; \
    1:); \
  TEST_CASE(1##n, a0, rd, \
    li a1, rs1; \
    li a2, rs2; \
    fmv.d.x f1, a1; \
    fmv.d.x f2, a2; \
    fsgnj.d f0, f1, f2; \
    fmv.x.d a0, f0; \
    1:)

  TEST_FSGNJD_SP(70, 0, 0xffffffff11111111, 0xffffffff11111111, 0xffffffff11111111)
  TEST_FSGNJD_SP(71, 1, 0x7fffffff11111111, 0xffffffff11111111, 0x7fffffff11111111)
  TEST_FSGNJD_SP(72, 0, 0xffffffff11111111, 0xffffffff11111111, 0xffffffff91111111)
  TEST_FSGNJD_SP(73, 0, 0xffffffff11111111, 0xffffffff11111111, 0x8000000000000000)
  TEST_FSGNJD_SP(74, 0, 0xffffffff11111111, 0x7fffffff11111111, 0xffffffff11111111)
  TEST_FSGNJD_SP(75, 1, 0x7fffffff11111111, 0x7fffffff11111111, 0x7fffffff11111111)
  TEST_FSGNJD_SP(76, 0, 0xffffffff11111111, 0x7fffffff11111111, 0xffffffff91111111)
  TEST_FSGNJD_SP(77, 0, 0xffffffff11111111, 0x7fffffff11111111, 0x8000000000000000)

// Test NaN-boxing across mismatched-size moves: a single-precision write
// must set the upper 32 bits, and a single-precision read or store must use
// only the lower 32 bits.
#define TEST_MOVE_MIXED(n, result, code...) \
  TEST_CASE(n, a0, result, \
    la a3, mixed_buf; \
    code)

  TEST_MOVE_MIXED(80, 0xffffffff12345678, li a1, 0x12345678; fmv.w.x f0, a1; fmv.x.d a0, f0)
  TEST_MOVE_MIXED(81, 0xffffffff12345678, li a1, 0x12345678; fmv.w.x f0, a1; fsd f0, 0(a3); ld a0, 0(a3))
  TEST_MOVE_MIXED(82, 0xffffffff12345678, li a1, 0x12345678; sw a1, 0(a3); flw f0, 0(a3); fmv.x.d a0, f0)
  TEST_MOVE_MIXED(83, 0xffffffff12345678, li a1, 0x12345678; sw a1, 0(a3); flw f0, 0(a3); fsd f0, 0(a3); ld a0, 0(a3))
  TEST_MOVE_MIXED(84, 0x0000000089abcdef, li a1, 0x0123456789abcdef; fmv.d.x f0, a1; sd x0, 0(a3); fsw f0, 0(a3); ld a0, 0(a3))
  TEST_MOVE_MIXED(85, 0xffffffff89abcdef, li a1, 0x0123456789abcdef; fmv.d.x f0, a1; fmv.x.w a0, f0)
  TEST_MOVE_MIXED(86, 0x0000000089abcdef, li a1, 0x0123456789abcdef; sd a1, 0(a3); fld f0, 0(a3); sd x0, 0(a3); fsw f0, 0(a3); ld a0, 0(a3))
  TEST_MOVE_MIXED(87, 0xffffffff89abcdef, li a1, 0x0123456789abcdef; sd a1, 0(a3); fld f0, 0(a3); fmv.x.w a0, f0)

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

  .align 3
mixed_buf: .dword 0

RVTEST_DATA_END

# See LICENSE for license details.

#*****************************************************************************
# zcb.S
#-----------------------------------------------------------------------------
#
# Test Zcb instructions.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # c.lbu / c.lhu / c.lh, every offset the immediate can encode
  #-------------------------------------------------------------

  la a1, tdat
  addi a2, a1, 4
  TEST_CASE (2, a0, 0x81, c.lbu a0, 0(a1))
  TEST_CASE (3, a0, 0x7f, c.lbu a0, 1(a1))
  TEST_CASE (4, a0, 0xff, c.lbu a0, 2(a1))
  TEST_CASE (5, a0, 0x00, c.lbu a0, 3(a1))
  TEST_CASE (6, a0, 0x8000, c.lhu a0, 0(a2))
  TEST_CASE (7, a0, 0x7fff, c.lhu a0, 2(a2))
  TEST_CASE (8, a0, -0x8000, c.lh a0, 0(a2))
  TEST_CASE (9, a0, 0x7fff, c.lh a0, 2(a2))

  #-------------------------------------------------------------
  # c.sb / c.sh only touch their own bytes
  #-------------------------------------------------------------

  la a3, sdat
  TEST_CASE (10, a4, 0x00cd00cd, li a0, 0x123456cd; c.sb a0, 0(a3); c.sb a0, 2(a3); lw a4, 0(a3))
  TEST_CASE (11, a4, 0xffffffffefcdefcd, li a0, -0x11; c.sb a0, 1(a3); c.sb a0, 3(a3); lw a4, 0(a3))
  TEST_CASE (12, a4, 0x1234efcd, li a0, 0x55551234; c.sh a0, 2(a3); lw a4, 0(a3))
  TEST_CASE (13, a4, 0x1234beef, li a0, 0x5555beef; c.sh a0, 0(a3); lw a4, 0(a3))

  #-------------------------------------------------------------
  # zero/sign extension and c.not
  #-------------------------------------------------------------

  TEST_CASE (14, a0, 0xff, li a0, -1; c.zext.b a0)
  TEST_CASE (15, a0, 0x80, li a0, 0x180; c.zext.b a0)
  TEST_CASE (16, a0, -0x80, li a0, 0x180; c.sext.b a0)
  TEST_CASE (17, a0, 0x7f, li a0, -0x81; c.sext.b a0)
  TEST_CASE (18, a0, 0xffff, li a0, -1; c.zext.h a0)
  TEST_CASE (19, a0, 0x8000, li a0, 0x18000; c.zext.h a0)
  TEST_CASE (20, a0, -0x8000, li a0, 0x18000; c.sext.h a0)
  TEST_CASE (21, a0, 0x7fff, li a0, -0x8001; c.sext.h a0)
#if __riscv_xlen == 64
  TEST_CASE (22, a0, 0xffffffff, li a0, -1; c.zext.w a0)
  TEST_CASE (23, a0, 0x80000000, li a0, -0x80000000; c.zext.w a0)
#endif
  TEST_CASE (24, a0, -1, li a0, 0; c.not a0)
  TEST_CASE (25, s1, ~0x5555, li s1, 0x5555; c.not s1)

  #-------------------------------------------------------------
  # c.mul keeps the low xlen bits
  #-------------------------------------------------------------

  TEST_CASE (26, a0, -21, li a0, 7; li a5, -3; c.mul a0, a5)
  TEST_CASE (27, s0, 0x40000000, li s0, 0x8000; c.mul s0, s0)
#if __riscv_xlen == 64
  TEST_CASE (28, a0, 0x200000001, li a0, 0x100000001; li a1, 0x100000001; c.mul a0, a1)
#else
  TEST_CASE (28, a0, 0x00020001, li a0, 0x10001; li a1, 0x10001; c.mul a0, a1)
#endif

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

  .align 2
tdat:
  .byte 0x81, 0x7f, 0xff, 0x00
  .half 0x8000, 0x7fff

  .align 3
sdat:
  .word 0
  .word 0

RVTEST_DATA_END

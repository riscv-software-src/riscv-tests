# See LICENSE for license details.

#*****************************************************************************
# fmv.S
#-----------------------------------------------------------------------------
#
# Test fmvh.x.d and fmvp.d.x instructions (RV32 only).
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV32UF
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # fmvp.d.x builds a double from two regs, fmvh.x.d reads the high half
  #-------------------------------------------------------------

  TEST_CASE(2, a0, 0x12345678, li a1, 0x9abcdef0; li a2, 0x12345678; fmvp.d.x f0, a1, a2; fmvh.x.d a0, f0)
  TEST_CASE(3, a0, 0x9abcdef0, li a1, 0x9abcdef0; li a2, 0x12345678; fmvp.d.x f0, a1, a2; fmv.x.w a0, f0)

  # check against memory both ways
  TEST_CASE(4, a0, 0x400921fb, la a1, tdat; fld f0, 0(a1); fmvh.x.d a0, f0)
  TEST_CASE(5, a0, 1, li a1, 0x54442d18; li a2, 0x400921fb; fmvp.d.x f0, a1, a2; la a3, tdat; fld f1, 0(a3); feq.d a0, f0, f1)

  # NaN bits pass through untouched
  TEST_CASE(6, a0, 0x7ff00000, li a1, 1; li a2, 0x7ff00000; fmvp.d.x f0, a1, a2; fmvh.x.d a0, f0)
  TEST_CASE(7, a0, 1, li a1, 1; li a2, 0x7ff00000; fmvp.d.x f0, a1, a2; fmv.x.w a0, f0)

  # rs1 == rs2
  TEST_CASE(8, a0, 0x3ff00000, li a1, 0x3ff00000; fmvp.d.x f0, a1, a1; fmvh.x.d a0, f0)

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

  .align 3
tdat: .double 3.141592653589793

RVTEST_DATA_END

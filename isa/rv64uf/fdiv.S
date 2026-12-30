# See LICENSE for license details.

#*****************************************************************************
# fdiv.S
#-----------------------------------------------------------------------------
#
# Test f{div|sqrt}.s instructions.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64UF
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_FP_OP2_S(2,  fdiv.s, 1, 1.1557273520668288, 3.14159265, 2.71828182 );
  TEST_FP_OP2_S(3,  fdiv.s, 1,-0.9991093838555584,      -1234,     1235.1 );
  TEST_FP_OP2_S(4,  fdiv.s, 0,         3.14159265, 3.14159265,        1.0 );

  TEST_FP_OP1_S(5,  fsqrt.s, 1, 1.7724538498928541, 3.14159265 );
  TEST_FP_OP1_S(6,  fsqrt.s, 0,                100,      10000 );

  TEST_FP_OP1_S_DWORD_RESULT(7,  fsqrt.s, 0x10, 0x7FC00000, -1.0 );

  TEST_FP_OP1_S(8,  fsqrt.s, 1, 13.076696, 171.0);

  #-------------------------------------------------------------
  # Static rounding mode tests
  #-------------------------------------------------------------

#define TEST_FDIV_S_RM(n, rm, flags, result, val1, val2) \
  TEST_FP_OP_S_INTERNAL(n, flags, word result, word val1, word val2, float 0, \
                        fdiv.s f13, f10, f11, rm; fmv.x.s a0, f13)

  TEST_FDIV_S_RM( 9, rne, 1, 0x3eaaaaab, 0x3f800000, 0x40400000);
  TEST_FDIV_S_RM(10, rtz, 1, 0x3eaaaaaa, 0x3f800000, 0x40400000);
  TEST_FDIV_S_RM(11, rdn, 1, 0x3eaaaaaa, 0x3f800000, 0x40400000);
  TEST_FDIV_S_RM(12, rup, 1, 0x3eaaaaab, 0x3f800000, 0x40400000);
  TEST_FDIV_S_RM(13, rmm, 1, 0x3eaaaaab, 0x3f800000, 0x40400000);
  TEST_FDIV_S_RM(14, rne, 1, 0xbeaaaaab, 0xbf800000, 0x40400000);
  TEST_FDIV_S_RM(15, rtz, 1, 0xbeaaaaaa, 0xbf800000, 0x40400000);
  TEST_FDIV_S_RM(16, rdn, 1, 0xbeaaaaab, 0xbf800000, 0x40400000);
  TEST_FDIV_S_RM(17, rup, 1, 0xbeaaaaaa, 0xbf800000, 0x40400000);
  TEST_FDIV_S_RM(18, rmm, 1, 0xbeaaaaab, 0xbf800000, 0x40400000);

  # 5 * 2^-149 / 2 lies exactly halfway between two subnormals, so rmm and rne differ.
  TEST_FDIV_S_RM(19, rne, 3, 0x00000002, 0x00000005, 0x40000000);
  TEST_FDIV_S_RM(20, rmm, 3, 0x00000003, 0x00000005, 0x40000000);

  # Dividing a zero by a negative number flips the sign of the zero.
  TEST_FP_OP2_S_HEX(30,  fdiv.s, 0, 0x80000000, 0x00000000, 0xbf800000);
  TEST_FP_OP2_S_HEX(31,  fdiv.s, 0, 0x00000000, 0x80000000, 0xbf800000);

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

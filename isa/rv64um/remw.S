# See LICENSE for license details.

#*****************************************************************************
# remw.S
#-----------------------------------------------------------------------------
#
# Test remw instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_RR_OP( 2, remw,  2,  20,   6 );
  TEST_RR_OP( 3, remw, -2, -20,   6 );
  TEST_RR_OP( 4, remw,  2,  20,  -6 );
  TEST_RR_OP( 5, remw, -2, -20,  -6 );

  TEST_RR_OP( 6, remw,  0, -1<<31,  1 );
  TEST_RR_OP( 7, remw,  0, -1<<31, -1 );

  TEST_RR_OP( 8, remw, -1<<31, -1<<31, 0 );
  TEST_RR_OP( 9, remw,      1,      1, 0 );
  TEST_RR_OP(10, remw,      0,      0, 0 );
  TEST_RR_OP(11, remw, 0xfffffffffffff897,0xfffffffffffff897, 0 );

  # Inputs whose upper 32 bits are not the sign extension of bit 31.
  TEST_RR_OP( 12, remw, 0xffffffffffffffff, 0x55555555fffffff9, 0xaaaaaaaa00000002 );
  TEST_RR_OP( 13, remw, 0x0000000000000000, 0x1234567880000000, 0xfedcba98ffffffff );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

# See LICENSE for license details.

#*****************************************************************************
# divw.S
#-----------------------------------------------------------------------------
#
# Test divw instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_RR_OP( 2, divw,  3,  20,   6 );
  TEST_RR_OP( 3, divw, -3, -20,   6 );
  TEST_RR_OP( 4, divw, -3,  20,  -6 );
  TEST_RR_OP( 5, divw,  3, -20,  -6 );

  TEST_RR_OP( 6, divw, -1<<31, -1<<31,  1 );
  TEST_RR_OP( 7, divw, -1<<31, -1<<31, -1 );

  TEST_RR_OP( 8, divw, -1, -1<<31, 0 );
  TEST_RR_OP( 9, divw, -1,      1, 0 );
  TEST_RR_OP(10, divw, -1,      0, 0 );

  TEST_RR_OP(11, divw, -1<<30, -1<<31,  2 );

  # Inputs whose upper 32 bits are not the sign extension of bit 31.
  TEST_RR_OP( 12, divw, 0xfffffffffffffffd, 0x55555555fffffff9, 0xaaaaaaaa00000002 );
  TEST_RR_OP( 13, divw, 0xffffffff80000000, 0x1234567880000000, 0xfedcba98ffffffff );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

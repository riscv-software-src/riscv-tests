# See LICENSE for license details.

#*****************************************************************************
# divuw.S
#-----------------------------------------------------------------------------
#
# Test divuw instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_RR_OP( 2, divuw,         3,  20,   6 );
  TEST_RR_OP( 3, divuw, 715827879, -20 << 32 >> 32,   6 );
  TEST_RR_OP( 4, divuw,         0,  20,  -6 );
  TEST_RR_OP( 5, divuw,         0, -20,  -6 );

  TEST_RR_OP( 6, divuw, -1<<31, -1<<31,  1 );
  TEST_RR_OP( 7, divuw, 0,      -1<<31, -1 );

  TEST_RR_OP( 8, divuw, -1, -1<<31, 0 );
  TEST_RR_OP( 9, divuw, -1,      1, 0 );
  TEST_RR_OP(10, divuw, -1,      0, 0 );

  # Inputs whose upper 32 bits are not the sign extension of bit 31.
  TEST_RR_OP( 11, divuw, 0x000000007ffffffc, 0x55555555fffffff9, 0xaaaaaaaa00000002 );
  TEST_RR_OP( 12, divuw, 0xffffffffffffffff, 0x1234567880000000, 0xfedcba9800000000 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

# See LICENSE for license details.

#*****************************************************************************
# sha256sig1.S
#-----------------------------------------------------------------------------
#
# Test sha256sig1 instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_R_OP( 2, sha256sig1, 0x00000000, 0x00000000 );
  TEST_R_OP( 3, sha256sig1, 0x003fffff, 0xffffffff );
  TEST_R_OP( 4, sha256sig1, 0xffffffffca1f2864, 0x01234567 );
  TEST_R_OP( 5, sha256sig1, 0xffffffffcfe5da3c, 0x6a09e667 );
  TEST_R_OP( 6, sha256sig1, 0x00205000, 0x80000000 );
  TEST_R_OP( 7, sha256sig1, 0x0000a000, 0x00000001 );
  TEST_R_OP( 8, sha256sig1, 0x689dbfec, 0xdeadbeef );

#if __riscv_xlen == 64
  # upper bits of rs1 are ignored, result is sign-extended
  TEST_R_OP( 9, sha256sig1, 0xffffffffca1f2864, 0xfedcba9801234567 );
  TEST_R_OP( 10, sha256sig1, 0x00000000, 0xffffffff00000000 );
  TEST_R_OP( 11, sha256sig1, 0x689dbfec, 0x00000001deadbeef );
#endif

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_R_SRC1_EQ_DEST( 12, sha256sig1, 0xffffffffca1f2864, 0x01234567 );
  TEST_R_SRC1_EQ_DEST( 13, sha256sig1, 0x689dbfec, 0xdeadbeef );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

# See LICENSE for license details.

#*****************************************************************************
# sha256sum0.S
#-----------------------------------------------------------------------------
#
# Test sha256sum0 instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_R_OP( 2, sha256sum0, 0x00000000, 0x00000000 );
  TEST_R_OP( 3, sha256sum0, 0xffffffffffffffff, 0xffffffff );
  TEST_R_OP( 4, sha256sum0, 0x66654447, 0x01234567 );
  TEST_R_OP( 5, sha256sum0, 0xffffffffce20b47e, 0x6a09e667 );
  TEST_R_OP( 6, sha256sum0, 0x20040200, 0x80000000 );
  TEST_R_OP( 7, sha256sum0, 0x40080400, 0x00000001 );
  TEST_R_OP( 8, sha256sum0, 0xffffffffb62e25ac, 0xdeadbeef );

#if __riscv_xlen == 64
  # upper bits of rs1 are ignored, result is sign-extended
  TEST_R_OP( 9, sha256sum0, 0x66654447, 0xfedcba9801234567 );
  TEST_R_OP( 10, sha256sum0, 0x00000000, 0xffffffff00000000 );
  TEST_R_OP( 11, sha256sum0, 0xffffffffb62e25ac, 0x00000001deadbeef );
#endif

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_R_SRC1_EQ_DEST( 12, sha256sum0, 0x66654447, 0x01234567 );
  TEST_R_SRC1_EQ_DEST( 13, sha256sum0, 0xffffffffb62e25ac, 0xdeadbeef );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

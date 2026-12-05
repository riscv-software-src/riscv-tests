# See LICENSE for license details.

#*****************************************************************************
# sha512sum0.S
#-----------------------------------------------------------------------------
#
# Test sha512sum0 instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_R_OP( 2, sha512sum0, 0x0000000000000000, 0x0000000000000000 );
  TEST_R_OP( 3, sha512sum0, 0xffffffffffffffff, 0xffffffffffffffff );
  TEST_R_OP( 4, sha512sum0, 0xb7c57a100c7ec1ab, 0x0123456789abcdef );
  TEST_R_OP( 5, sha512sum0, 0x08c4db56aac80c2a, 0x6a09e667f3bcc908 );
  TEST_R_OP( 6, sha512sum0, 0x0000000821000000, 0x8000000000000000 );
  TEST_R_OP( 7, sha512sum0, 0x0000001042000000, 0x0000000000000001 );
  TEST_R_OP( 8, sha512sum0, 0x82c1f83720cdda3a, 0xdeadbeefcafebabe );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_R_SRC1_EQ_DEST( 9, sha512sum0, 0xb7c57a100c7ec1ab, 0x0123456789abcdef );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

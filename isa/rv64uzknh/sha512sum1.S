# See LICENSE for license details.

#*****************************************************************************
# sha512sum1.S
#-----------------------------------------------------------------------------
#
# Test sha512sum1 instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_R_OP( 2, sha512sum1, 0x0000000000000000, 0x0000000000000000 );
  TEST_R_OP( 3, sha512sum1, 0xffffffffffffffff, 0xffffffffffffffff );
  TEST_R_OP( 4, sha512sum1, 0x7703112333475567, 0x0123456789abcdef );
  TEST_R_OP( 5, sha512sum1, 0x259a6cc1643336ef, 0x6a09e667f3bcc908 );
  TEST_R_OP( 6, sha512sum1, 0x0002200000400000, 0x8000000000000000 );
  TEST_R_OP( 7, sha512sum1, 0x0004400000800000, 0x0000000000000001 );
  TEST_R_OP( 8, sha512sum1, 0x33b1b240cb6b8f9a, 0xdeadbeefcafebabe );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_R_SRC1_EQ_DEST( 9, sha512sum1, 0x7703112333475567, 0x0123456789abcdef );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

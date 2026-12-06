# See LICENSE for license details.

#*****************************************************************************
# sha512sig1.S
#-----------------------------------------------------------------------------
#
# Test sha512sig1 instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_R_OP( 2, sha512sig1, 0x0000000000000000, 0x0000000000000000 );
  TEST_R_OP( 3, sha512sig1, 0x03ffffffffffffff, 0xffffffffffffffff );
  TEST_R_OP( 4, sha512sig1, 0x70a3460dbbd4317a, 0x0123456789abcdef );
  TEST_R_OP( 5, sha512sig1, 0xc8c619e73ee44510, 0x6a09e667f3bcc908 );
  TEST_R_OP( 6, sha512sig1, 0x0200100000000004, 0x8000000000000000 );
  TEST_R_OP( 7, sha512sig1, 0x0000200000000008, 0x0000000000000001 );
  TEST_R_OP( 8, sha512sig1, 0x21409a505f03d643, 0xdeadbeefcafebabe );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_R_SRC1_EQ_DEST( 9, sha512sig1, 0x70a3460dbbd4317a, 0x0123456789abcdef );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

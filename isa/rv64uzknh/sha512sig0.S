# See LICENSE for license details.

#*****************************************************************************
# sha512sig0.S
#-----------------------------------------------------------------------------
#
# Test sha512sig0 instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_R_OP( 2, sha512sig0, 0x0000000000000000, 0x0000000000000000 );
  TEST_R_OP( 3, sha512sig0, 0x01ffffffffffffff, 0xffffffffffffffff );
  TEST_R_OP( 4, sha512sig0, 0x6f92c77c6c4f1aa1, 0x0123456789abcdef );
  TEST_R_OP( 5, sha512sig0, 0x3dbae91951caa1df, 0x6a09e667f3bcc908 );
  TEST_R_OP( 6, sha512sig0, 0x4180000000000000, 0x8000000000000000 );
  TEST_R_OP( 7, sha512sig0, 0x8100000000000000, 0x0000000000000001 );
  TEST_R_OP( 8, sha512sig0, 0xd03529b4d5205e90, 0xdeadbeefcafebabe );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_R_SRC1_EQ_DEST( 9, sha512sig0, 0x6f92c77c6c4f1aa1, 0x0123456789abcdef );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

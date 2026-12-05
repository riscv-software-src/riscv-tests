# See LICENSE for license details.

#*****************************************************************************
# sha512sig0h.S
#-----------------------------------------------------------------------------
#
# Test sha512sig0h instruction (high half of sha512sig0 on rv32).
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV32U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_RR_OP( 2, sha512sig0h, 0x00000000, 0x00000000, 0x00000000 );
  TEST_RR_OP( 3, sha512sig0h, 0x01ffffff, 0xffffffff, 0xffffffff );
  TEST_RR_OP( 4, sha512sig0h, 0x6f92c77c, 0x01234567, 0x89abcdef );
  TEST_RR_OP( 5, sha512sig0h, 0x3dbae919, 0x6a09e667, 0xf3bcc908 );
  TEST_RR_OP( 6, sha512sig0h, 0x41800000, 0x80000000, 0x00000000 );
  TEST_RR_OP( 7, sha512sig0h, 0x81000000, 0x00000000, 0x00000001 );
  TEST_RR_OP( 8, sha512sig0h, 0xd03529b4, 0xdeadbeef, 0xcafebabe );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_RR_SRC1_EQ_DEST( 9, sha512sig0h, 0x41800000, 0x80000000, 0x00000000 );
  TEST_RR_SRC2_EQ_DEST( 10, sha512sig0h, 0x41800000, 0x80000000, 0x00000000 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

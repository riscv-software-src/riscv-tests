# See LICENSE for license details.

#*****************************************************************************
# sha512sig1l.S
#-----------------------------------------------------------------------------
#
# Test sha512sig1l instruction (low half of sha512sig1 on rv32).
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV32U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_RR_OP( 2, sha512sig1l, 0x00000000, 0x00000000, 0x00000000 );
  TEST_RR_OP( 3, sha512sig1l, 0xffffffff, 0xffffffff, 0xffffffff );
  TEST_RR_OP( 4, sha512sig1l, 0xbbd4317a, 0x89abcdef, 0x01234567 );
  TEST_RR_OP( 5, sha512sig1l, 0x3ee44510, 0xf3bcc908, 0x6a09e667 );
  TEST_RR_OP( 6, sha512sig1l, 0x00000004, 0x00000000, 0x80000000 );
  TEST_RR_OP( 7, sha512sig1l, 0x00000008, 0x00000001, 0x00000000 );
  TEST_RR_OP( 8, sha512sig1l, 0x5f03d643, 0xcafebabe, 0xdeadbeef );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_RR_SRC1_EQ_DEST( 9, sha512sig1l, 0x00000004, 0x00000000, 0x80000000 );
  TEST_RR_SRC2_EQ_DEST( 10, sha512sig1l, 0x00000004, 0x00000000, 0x80000000 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

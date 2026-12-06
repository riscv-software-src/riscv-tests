# See LICENSE for license details.

#*****************************************************************************
# sha512sum0r.S
#-----------------------------------------------------------------------------
#
# Test sha512sum0r instruction (one half of sha512sum0 on rv32).
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV32U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_RR_OP( 2, sha512sum0r, 0x00000000, 0x00000000, 0x00000000 );
  TEST_RR_OP( 3, sha512sum0r, 0xffffffff, 0xffffffff, 0xffffffff );
  TEST_RR_OP( 4, sha512sum0r, 0x0c7ec1ab, 0x89abcdef, 0x01234567 );
  TEST_RR_OP( 5, sha512sum0r, 0xb7c57a10, 0x01234567, 0x89abcdef );
  TEST_RR_OP( 6, sha512sum0r, 0xaac80c2a, 0xf3bcc908, 0x6a09e667 );
  TEST_RR_OP( 7, sha512sum0r, 0x08c4db56, 0x6a09e667, 0xf3bcc908 );
  TEST_RR_OP( 8, sha512sum0r, 0x21000000, 0x00000000, 0x80000000 );
  TEST_RR_OP( 9, sha512sum0r, 0x00000008, 0x80000000, 0x00000000 );
  TEST_RR_OP( 10, sha512sum0r, 0x42000000, 0x00000001, 0x00000000 );
  TEST_RR_OP( 11, sha512sum0r, 0x00000010, 0x00000000, 0x00000001 );
  TEST_RR_OP( 12, sha512sum0r, 0x20cdda3a, 0xcafebabe, 0xdeadbeef );
  TEST_RR_OP( 13, sha512sum0r, 0x82c1f837, 0xdeadbeef, 0xcafebabe );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_RR_SRC1_EQ_DEST( 14, sha512sum0r, 0x0c7ec1ab, 0x89abcdef, 0x01234567 );
  TEST_RR_SRC2_EQ_DEST( 15, sha512sum0r, 0x0c7ec1ab, 0x89abcdef, 0x01234567 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

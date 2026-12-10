# See LICENSE for license details.

#*****************************************************************************
# aes64es.S
#-----------------------------------------------------------------------------
#
# Test aes64es instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_RR_OP( 2, aes64es, 0x6328ee6316ac6363, 0x0000000000000000, 0xffeeddccbbaa9988 );
  TEST_RR_OP( 3, aes64es, 0x16636316cd631616, 0xffffffffffffffff, 0x8000000000000001 );
  TEST_RR_OP( 4, aes64es, 0xc36f7c1bc577fc63, 0x7766554433221100, 0x0706050403020100 );
  TEST_RR_OP( 5, aes64es, 0xea63634b6363c1c4, 0xffeeddccbbaa9988, 0x0000000000000000 );
  TEST_RR_OP( 6, aes64es, 0x7bab01f276676b63, 0x0706050403020100, 0x0f0e0d0c0b0a0908 );
  TEST_RR_OP( 7, aes64es, 0x2b1616fe1616d730, 0x0f0e0d0c0b0a0908, 0xffffffffffffffff );
  TEST_RR_OP( 8, aes64es, 0xa726bd857c626edf, 0x0123456789abcdef, 0x0123456789abcdef );
  TEST_RR_OP( 9, aes64es, 0x743382dff593aeae, 0xdeadbeefcafebabe, 0x7766554433221100 );
  TEST_RR_OP( 10, aes64es, 0x6395f4631dbb637c, 0x8000000000000001, 0xdeadbeefcafebabe );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_RR_SRC1_EQ_DEST( 11, aes64es, 0xc328ee1b16acfc63, 0x7766554433221100, 0xffeeddccbbaa9988 );
  TEST_RR_SRC2_EQ_DEST( 12, aes64es, 0xc328ee1b16acfc63, 0x7766554433221100, 0xffeeddccbbaa9988 );
  TEST_RR_SRC12_EQ_DEST( 13, aes64es, 0xc333821bf593fc63, 0x7766554433221100 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

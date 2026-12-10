# See LICENSE for license details.

#*****************************************************************************
# aes64dsm.S
#-----------------------------------------------------------------------------
#
# Test aes64dsm instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_RR_OP( 2, aes64dsm, 0x49242b218c465a3b, 0x0000000000000000, 0xffeeddccbbaa9988 );
  TEST_RR_OP( 3, aes64dsm, 0xb0ee9fc1c1b0ee9f, 0xffffffffffffffff, 0x8000000000000001 );
  TEST_RR_OP( 4, aes64dsm, 0x16740a7d1e363216, 0x7766554433221100, 0x0706050403020100 );
  TEST_RR_OP( 5, aes64dsm, 0x56e95a3bf5ce15c4, 0xffeeddccbbaa9988, 0x0000000000000000 );
  TEST_RR_OP( 6, aes64dsm, 0x6e29192e1c96a313, 0x0706050403020100, 0x0f0e0d0c0b0a0908 );
  TEST_RR_OP( 7, aes64dsm, 0xf9335d560f1d0157, 0x0f0e0d0c0b0a0908, 0xffffffffffffffff );
  TEST_RR_OP( 8, aes64dsm, 0xe66500c938d945aa, 0x0123456789abcdef, 0x0123456789abcdef );
  TEST_RR_OP( 9, aes64dsm, 0x72e8fc72e4a1f00a, 0xdeadbeefcafebabe, 0x7766554433221100 );
  TEST_RR_OP( 10, aes64dsm, 0xcf739d29a7140ddb, 0x8000000000000001, 0xdeadbeefcafebabe );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_RR_SRC1_EQ_DEST( 11, aes64dsm, 0x68397122c100e7dd, 0x7766554433221100, 0xffeeddccbbaa9988 );
  TEST_RR_SRC2_EQ_DEST( 12, aes64dsm, 0x68397122c100e7dd, 0x7766554433221100, 0xffeeddccbbaa9988 );
  TEST_RR_SRC12_EQ_DEST( 13, aes64dsm, 0x95e7ab0949ecf478, 0x7766554433221100 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

# See LICENSE for license details.

#*****************************************************************************
# aes64esm.S
#-----------------------------------------------------------------------------
#
# Test aes64esm instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_RR_OP( 2, aes64esm, 0xa578bfa446795cd9, 0x0000000000000000, 0xffeeddccbbaa9988 );
  TEST_RR_OP( 3, aes64esm, 0x168963fcce8a52b8, 0xffffffffffffffff, 0x8000000000000001 );
  TEST_RR_OP( 4, aes64esm, 0xa3e7911ebf25dc6b, 0x7766554433221100, 0x0706050403020100 );
  TEST_RR_OP( 5, aes64esm, 0x12cbc2ba33669bcb, 0xffeeddccbbaa9988, 0x0000000000000000 );
  TEST_RR_OP( 6, aes64esm, 0x51336d2c455c6a6a, 0x0706050403020100, 0x0f0e0d0c0b0a0908 );
  TEST_RR_OP( 7, aes64esm, 0x4fb9c3e0bdf1a902, 0x0f0e0d0c0b0a0908, 0xffffffffffffffff );
  TEST_RR_OP( 8, aes64esm, 0x5a86294c8ef1d909, 0x0123456789abcdef, 0x0123456789abcdef );
  TEST_RR_OP( 9, aes64esm, 0x23a7e17f2539b2c8, 0xdeadbeefcafebabe, 0x7766554433221100 );
  TEST_RR_OP( 10, aes64esm, 0x02035737665571fb, 0x8000000000000001, 0xdeadbeefcafebabe );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_RR_SRC1_EQ_DEST( 11, aes64esm, 0x76fb67f4d9e67963, 0x7766554433221100, 0xffeeddccbbaa9988 );
  TEST_RR_SRC2_EQ_DEST( 12, aes64esm, 0x76fb67f4d9e67963, 0x7766554433221100, 0xffeeddccbbaa9988 );
  TEST_RR_SRC12_EQ_DEST( 13, aes64esm, 0x01a1925b3ba6dbbf, 0x7766554433221100 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

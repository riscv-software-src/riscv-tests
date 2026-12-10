# See LICENSE for license details.

#*****************************************************************************
# aes64ks2.S
#-----------------------------------------------------------------------------
#
# Test aes64ks2 instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_RR_OP( 2, aes64ks2, 0x44444444bbaa9988, 0x0000000000000000, 0xffeeddccbbaa9988 );
  TEST_RR_OP( 3, aes64ks2, 0x7ffffffefffffffe, 0xffffffffffffffff, 0x8000000000000001 );
  TEST_RR_OP( 4, aes64ks2, 0x7362514074645444, 0x7766554433221100, 0x0706050403020100 );
  TEST_RR_OP( 5, aes64ks2, 0xffeeddccffeeddcc, 0xffeeddccbbaa9988, 0x0000000000000000 );
  TEST_RR_OP( 6, aes64ks2, 0x030201000c0c0c0c, 0x0706050403020100, 0x0f0e0d0c0b0a0908 );
  TEST_RR_OP( 7, aes64ks2, 0x0f0e0d0cf0f1f2f3, 0x0f0e0d0c0b0a0908, 0xffffffffffffffff );
  TEST_RR_OP( 8, aes64ks2, 0x89abcdef88888888, 0x0123456789abcdef, 0x0123456789abcdef );
  TEST_RR_OP( 9, aes64ks2, 0x9ae9faabed8fafef, 0xdeadbeefcafebabe, 0x7766554433221100 );
  TEST_RR_OP( 10, aes64ks2, 0x945304514afebabe, 0x8000000000000001, 0xdeadbeefcafebabe );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_RR_SRC1_EQ_DEST( 11, aes64ks2, 0x33221100cccccccc, 0x7766554433221100, 0xffeeddccbbaa9988 );
  TEST_RR_SRC2_EQ_DEST( 12, aes64ks2, 0x33221100cccccccc, 0x7766554433221100, 0xffeeddccbbaa9988 );
  TEST_RR_SRC12_EQ_DEST( 13, aes64ks2, 0x3322110044444444, 0x7766554433221100 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

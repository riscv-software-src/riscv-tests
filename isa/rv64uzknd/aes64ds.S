# See LICENSE for license details.

#*****************************************************************************
# aes64ds.S
#-----------------------------------------------------------------------------
#
# Test aes64ds instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_RR_OP( 2, aes64ds, 0xfe9952525262c952, 0x0000000000000000, 0xffeeddccbbaa9988 );
  TEST_RR_OP( 3, aes64ds, 0x52527d7d7d52527d, 0xffffffffffffffff, 0x8000000000000001 );
  TEST_RR_OP( 4, aes64ds, 0xd5a5e386026a3652, 0x7766554433221100, 0x0706050403020100 );
  TEST_RR_OP( 5, aes64ds, 0x5252f9277d525297, 0xffeeddccbbaa9988, 0x0000000000000000 );
  TEST_RR_OP( 6, aes64ds, 0x9ed7093038a3f352, 0x0706050403020100, 0x0f0e0d0c0b0a0908 );
  TEST_RR_OP( 7, aes64ds, 0x7d7d4081fb7d7dbf, 0x0f0e0d0c0b0a0908, 0xffffffffffffffff );
  TEST_RR_OP( 8, aes64ds, 0xf232800a090e6861, 0x0123456789abcdef, 0x0123456789abcdef );
  TEST_RR_OP( 9, aes64ds, 0x66d3c0619c94ed5a, 0xdeadbeefcafebabe, 0x7766554433221100 );
  TEST_RR_OP( 10, aes64ds, 0x101852523a0c5a09, 0x8000000000000001, 0xdeadbeefcafebabe );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_RR_SRC1_EQ_DEST( 11, aes64ds, 0xfe99e3860262c952, 0x7766554433221100, 0xffeeddccbbaa9988 );
  TEST_RR_SRC2_EQ_DEST( 12, aes64ds, 0xfe99e3860262c952, 0x7766554433221100, 0xffeeddccbbaa9988 );
  TEST_RR_SRC12_EQ_DEST( 13, aes64ds, 0x66d3e3860294ed52, 0x7766554433221100 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

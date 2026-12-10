# See LICENSE for license details.

#*****************************************************************************
# aes64im.S
#-----------------------------------------------------------------------------
#
# Test aes64im instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_R_OP( 2, aes64im, 0x0000000000000000, 0x0000000000000000 );
  TEST_R_OP( 3, aes64im, 0xffffffffffffffff, 0xffffffffffffffff );
  TEST_R_OP( 4, aes64im, 0x99ccbbeedd88ffaa, 0x7766554433221100 );
  TEST_R_OP( 5, aes64im, 0x1144336655007722, 0xffeeddccbbaa9988 );
  TEST_R_OP( 6, aes64im, 0x090c0b0e0d080f0a, 0x0706050403020100 );
  TEST_R_OP( 7, aes64im, 0x0104030605000702, 0x0f0e0d0c0b0a0908 );
  TEST_R_OP( 8, aes64im, 0xc66c82284ee40aa0, 0x0123456789abcdef );
  TEST_R_OP( 9, aes64im, 0x0e712a7752264206, 0xdeadbeefcafebabe );
  TEST_R_OP( 10, aes64im, 0x41f7daec0b0d090e, 0x8000000000000001 );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_R_SRC1_EQ_DEST( 11, aes64im, 0xc66c82284ee40aa0, 0x0123456789abcdef );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

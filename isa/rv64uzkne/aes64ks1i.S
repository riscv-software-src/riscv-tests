# See LICENSE for license details.

#*****************************************************************************
# aes64ks1i.S
#-----------------------------------------------------------------------------
#
# Test aes64ks1i instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  # every round number, 0xa is the AES-256 form without rcon and rotation
  TEST_IMM_OP( 2, aes64ks1i, 0xfe76abd6fe76abd6, 0x0f0e0d0c0b0a0908, 0 );
  TEST_IMM_OP( 3, aes64ks1i, 0xfe76abd5fe76abd5, 0x0f0e0d0c0b0a0908, 1 );
  TEST_IMM_OP( 4, aes64ks1i, 0xfe76abd3fe76abd3, 0x0f0e0d0c0b0a0908, 2 );
  TEST_IMM_OP( 5, aes64ks1i, 0xfe76abdffe76abdf, 0x0f0e0d0c0b0a0908, 3 );
  TEST_IMM_OP( 6, aes64ks1i, 0xfe76abc7fe76abc7, 0x0f0e0d0c0b0a0908, 4 );
  TEST_IMM_OP( 7, aes64ks1i, 0xfe76abf7fe76abf7, 0x0f0e0d0c0b0a0908, 5 );
  TEST_IMM_OP( 8, aes64ks1i, 0xfe76ab97fe76ab97, 0x0f0e0d0c0b0a0908, 6 );
  TEST_IMM_OP( 9, aes64ks1i, 0xfe76ab57fe76ab57, 0x0f0e0d0c0b0a0908, 7 );
  TEST_IMM_OP( 10, aes64ks1i, 0xfe76abccfe76abcc, 0x0f0e0d0c0b0a0908, 8 );
  TEST_IMM_OP( 11, aes64ks1i, 0xfe76abe1fe76abe1, 0x0f0e0d0c0b0a0908, 9 );
  TEST_IMM_OP( 12, aes64ks1i, 0x76abd7fe76abd7fe, 0x0f0e0d0c0b0a0908, 10 );

  # only rs1[63:32] is used
  TEST_IMM_OP( 13, aes64ks1i, 0xdf1d95a6df1d95a6, 0xdeadbeef00000000, 3 );
  TEST_IMM_OP( 14, aes64ks1i, 0x6363636b6363636b, 0x00000000ffffffff, 3 );
  TEST_IMM_OP( 15, aes64ks1i, 0x1616161e1616161e, 0xffffffffffffffff, 3 );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_IMM_SRC1_EQ_DEST( 16, aes64ks1i, 0x857c2658857c2658, 0x0123456789abcdef, 9 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

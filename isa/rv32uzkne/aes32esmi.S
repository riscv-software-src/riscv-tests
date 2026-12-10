# See LICENSE for license details.

#*****************************************************************************
# aes32esmi.S
#-----------------------------------------------------------------------------
#
# Test aes32esmi instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV32U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_CASE( 2, a0, 0x3a16162c, li a1, 0x00000000; li a2, 0xffffffff; aes32esmi a0, a1, a2, 0 );
  TEST_CASE( 3, a0, 0x5353bc10, li a1, 0xffffffff; li a2, 0x8899aabb; aes32esmi a0, a1, a2, 1 );
  TEST_CASE( 4, a0, 0x952086a6, li a1, 0x00112233; li a2, 0xdeadbeef; aes32esmi a0, a1, a2, 2 );
  TEST_CASE( 5, a0, 0x82f00514, li a1, 0x44556677; li a2, 0x00000000; aes32esmi a0, a1, a2, 3 );
  TEST_CASE( 6, a0, 0x8c6c5f4a, li a1, 0x8899aabb; li a2, 0x44556677; aes32esmi a0, a1, a2, 0 );
  TEST_CASE( 7, a0, 0xb0a1167b, li a1, 0xccddeeff; li a2, 0x03020100; aes32esmi a0, a1, a2, 1 );
  TEST_CASE( 8, a0, 0x60c4a463, li a1, 0x03020100; li a2, 0x80000001; aes32esmi a0, a1, a2, 2 );
  TEST_CASE( 9, a0, 0x1808dd8c, li a1, 0xdeadbeef; li a2, 0x00112233; aes32esmi a0, a1, a2, 3 );
  TEST_CASE( 10, a0, 0x3b35534b, li a1, 0x01234567; li a2, 0xccddeeff; aes32esmi a0, a1, a2, 0 );
  TEST_CASE( 11, a0, 0xee6edcb3, li a1, 0x80000001; li a2, 0x01234567; aes32esmi a0, a1, a2, 1 );

  # every byte select on the same inputs
  TEST_CASE( 12, a0, 0x3a07341f, li a1, 0x00112233; li a2, 0xccddeeff; aes32esmi a0, a1, a2, 0 );
  TEST_CASE( 13, a0, 0x2839724b, li a1, 0x00112233; li a2, 0xccddeeff; aes32esmi a0, a1, a2, 1 );
  TEST_CASE( 14, a0, 0xc1887af2, li a1, 0x00112233; li a2, 0xccddeeff; aes32esmi a0, a1, a2, 2 );
  TEST_CASE( 15, a0, 0x96cc6978, li a1, 0x00112233; li a2, 0xccddeeff; aes32esmi a0, a1, a2, 3 );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_CASE( 16, a1, 0xbbaaccee, li a1, 0x8899aabb; li a2, 0x44556677; aes32esmi a1, a1, a2, 1 );
  TEST_CASE( 17, a2, 0x747ab547, li a1, 0x8899aabb; li a2, 0x44556677; aes32esmi a2, a1, a2, 2 );
  TEST_CASE( 18, a1, 0x72787d6c, li a1, 0x44556677; aes32esmi a1, a1, a1, 3 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

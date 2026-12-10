# See LICENSE for license details.

#*****************************************************************************
# aes32dsi.S
#-----------------------------------------------------------------------------
#
# Test aes32dsi instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV32U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_CASE( 2, a0, 0x0000007d, li a1, 0x00000000; li a2, 0xffffffff; aes32dsi a0, a1, a2, 0 );
  TEST_CASE( 3, a0, 0xffff9dff, li a1, 0xffffffff; li a2, 0x8899aabb; aes32dsi a0, a1, a2, 1 );
  TEST_CASE( 4, a0, 0x00092233, li a1, 0x00112233; li a2, 0xdeadbeef; aes32dsi a0, a1, a2, 2 );
  TEST_CASE( 5, a0, 0x16556677, li a1, 0x44556677; li a2, 0x00000000; aes32dsi a0, a1, a2, 3 );
  TEST_CASE( 6, a0, 0x8899aab9, li a1, 0x8899aabb; li a2, 0x44556677; aes32dsi a0, a1, a2, 0 );
  TEST_CASE( 7, a0, 0xccdde7ff, li a1, 0xccddeeff; li a2, 0x03020100; aes32dsi a0, a1, a2, 1 );
  TEST_CASE( 8, a0, 0x03500100, li a1, 0x03020100; li a2, 0x80000001; aes32dsi a0, a1, a2, 2 );
  TEST_CASE( 9, a0, 0x8cadbeef, li a1, 0xdeadbeef; li a2, 0x00112233; aes32dsi a0, a1, a2, 3 );
  TEST_CASE( 10, a0, 0x0123451a, li a1, 0x01234567; li a2, 0xccddeeff; aes32dsi a0, a1, a2, 0 );
  TEST_CASE( 11, a0, 0x80006801, li a1, 0x80000001; li a2, 0x01234567; aes32dsi a0, a1, a2, 1 );

  # every byte select on the same inputs
  TEST_CASE( 12, a0, 0x0011224e, li a1, 0x00112233; li a2, 0xccddeeff; aes32dsi a0, a1, a2, 0 );
  TEST_CASE( 13, a0, 0x0011bb33, li a1, 0x00112233; li a2, 0xccddeeff; aes32dsi a0, a1, a2, 1 );
  TEST_CASE( 14, a0, 0x00d82233, li a1, 0x00112233; li a2, 0xccddeeff; aes32dsi a0, a1, a2, 2 );
  TEST_CASE( 15, a0, 0x27112233, li a1, 0x00112233; li a2, 0xccddeeff; aes32dsi a0, a1, a2, 3 );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_CASE( 16, a1, 0x889979bb, li a1, 0x8899aabb; li a2, 0x44556677; aes32dsi a1, a1, a2, 1 );
  TEST_CASE( 17, a2, 0x8874aabb, li a1, 0x8899aabb; li a2, 0x44556677; aes32dsi a2, a1, a2, 2 );
  TEST_CASE( 18, a1, 0xc2556677, li a1, 0x44556677; aes32dsi a1, a1, a1, 3 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

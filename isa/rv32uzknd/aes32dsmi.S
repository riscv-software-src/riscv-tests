# See LICENSE for license details.

#*****************************************************************************
# aes32dsmi.S
#-----------------------------------------------------------------------------
#
# Test aes32dsmi instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV32U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_CASE( 2, a0, 0x4257b8d0, li a1, 0x00000000; li a2, 0xffffffff; aes32dsmi a0, a1, a2, 0 );
  TEST_CASE( 3, a0, 0x33a09564, li a1, 0xffffffff; li a2, 0x8899aabb; aes32dsmi a0, a1, a2, 1 );
  TEST_CASE( 4, a0, 0xd881ca8b, li a1, 0x00112233; li a2, 0xdeadbeef; aes32dsmi a0, a1, a2, 2 );
  TEST_CASE( 5, a0, 0x1505c183, li a1, 0x44556677; li a2, 0x00000000; aes32dsmi a0, a1, a2, 3 );
  TEST_CASE( 6, a0, 0x9e83b8a7, li a1, 0x8899aabb; li a2, 0x44556677; aes32dsmi a0, a1, a2, 0 );
  TEST_CASE( 7, a0, 0xa99c90ac, li a1, 0xccddeeff; li a2, 0x03020100; aes32dsmi a0, a1, a2, 1 );
  TEST_CASE( 8, a0, 0xf75351a7, li a1, 0x03020100; li a2, 0x80000001; aes32dsmi a0, a1, a2, 2 );
  TEST_CASE( 9, a0, 0x8ffd191b, li a1, 0xdeadbeef; li a2, 0x00112233; aes32dsmi a0, a1, a2, 3 );
  TEST_CASE( 10, a0, 0x4374fdb7, li a1, 0x01234567; li a2, 0xccddeeff; aes32dsmi a0, a1, a2, 0 );
  TEST_CASE( 11, a0, 0x3e0506d4, li a1, 0x80000001; li a2, 0x01234567; aes32dsmi a0, a1, a2, 1 );

  # every byte select on the same inputs
  TEST_CASE( 12, a0, 0x42469ae3, li a1, 0x00112233; li a2, 0xccddeeff; aes32dsmi a0, a1, a2, 0 );
  TEST_CASE( 13, a0, 0x6f2cfd27, li a1, 0x00112233; li a2, 0xccddeeff; aes32dsmi a0, a1, a2, 1 );
  TEST_CASE( 14, a0, 0xdb8370e1, li a1, 0x00112233; li a2, 0xccddeeff; aes32dsmi a0, a1, a2, 2 );
  TEST_CASE( 15, a0, 0xf15bba37, li a1, 0x00112233; li a2, 0xccddeeff; aes32dsmi a0, a1, a2, 3 );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_CASE( 16, a1, 0xf888b417, li a1, 0x8899aabb; li a2, 0x44556677; aes32dsmi a1, a1, a2, 1 );
  TEST_CASE( 17, a2, 0x4ce8afe6, li a1, 0x8899aabb; li a2, 0x44556677; aes32dsmi a2, a1, a2, 2 );
  TEST_CASE( 18, a1, 0x219892ad, li a1, 0x44556677; aes32dsmi a1, a1, a1, 3 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

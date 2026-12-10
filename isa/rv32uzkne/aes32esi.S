# See LICENSE for license details.

#*****************************************************************************
# aes32esi.S
#-----------------------------------------------------------------------------
#
# Test aes32esi instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV32U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_CASE( 2, a0, 0x00000016, li a1, 0x00000000; li a2, 0xffffffff; aes32esi a0, a1, a2, 0 );
  TEST_CASE( 3, a0, 0xffff53ff, li a1, 0xffffffff; li a2, 0x8899aabb; aes32esi a0, a1, a2, 1 );
  TEST_CASE( 4, a0, 0x00842233, li a1, 0x00112233; li a2, 0xdeadbeef; aes32esi a0, a1, a2, 2 );
  TEST_CASE( 5, a0, 0x27556677, li a1, 0x44556677; li a2, 0x00000000; aes32esi a0, a1, a2, 3 );
  TEST_CASE( 6, a0, 0x8899aa4e, li a1, 0x8899aabb; li a2, 0x44556677; aes32esi a0, a1, a2, 0 );
  TEST_CASE( 7, a0, 0xccdd92ff, li a1, 0xccddeeff; li a2, 0x03020100; aes32esi a0, a1, a2, 1 );
  TEST_CASE( 8, a0, 0x03610100, li a1, 0x03020100; li a2, 0x80000001; aes32esi a0, a1, a2, 2 );
  TEST_CASE( 9, a0, 0xbdadbeef, li a1, 0xdeadbeef; li a2, 0x00112233; aes32esi a0, a1, a2, 3 );
  TEST_CASE( 10, a0, 0x01234571, li a1, 0x01234567; li a2, 0xccddeeff; aes32esi a0, a1, a2, 0 );
  TEST_CASE( 11, a0, 0x80006e01, li a1, 0x80000001; li a2, 0x01234567; aes32esi a0, a1, a2, 1 );

  # every byte select on the same inputs
  TEST_CASE( 12, a0, 0x00112225, li a1, 0x00112233; li a2, 0xccddeeff; aes32esi a0, a1, a2, 0 );
  TEST_CASE( 13, a0, 0x00110a33, li a1, 0x00112233; li a2, 0xccddeeff; aes32esi a0, a1, a2, 1 );
  TEST_CASE( 14, a0, 0x00d02233, li a1, 0x00112233; li a2, 0xccddeeff; aes32esi a0, a1, a2, 2 );
  TEST_CASE( 15, a0, 0x4b112233, li a1, 0x00112233; li a2, 0xccddeeff; aes32esi a0, a1, a2, 3 );

  #-------------------------------------------------------------
  # Source/Destination tests
  #-------------------------------------------------------------

  TEST_CASE( 16, a1, 0x889999bb, li a1, 0x8899aabb; li a2, 0x44556677; aes32esi a1, a1, a2, 1 );
  TEST_CASE( 17, a2, 0x8865aabb, li a1, 0x8899aabb; li a2, 0x44556677; aes32esi a2, a1, a2, 2 );
  TEST_CASE( 18, a1, 0x5f556677, li a1, 0x44556677; aes32esi a1, a1, a1, 3 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

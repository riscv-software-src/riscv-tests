# See LICENSE for license details.

#*****************************************************************************
# fence.S
#-----------------------------------------------------------------------------
#
# Test the fence instruction.
#
# A single hart cannot observe the ordering a fence provides, so this test
# checks what a single hart can see:
#  - stores before a fence are visible to loads after it;
#  - every standard form executes without trapping and changes no register;
#  - the unused rs1 and rd fields are ignored (rd is never written), and
#    reserved fm/pred/succ settings execute as a normal fence, as required
#    for forward compatibility by the unprivileged spec.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64U
RVTEST_CODE_BEGIN

  #-------------------------------------------------------------
  # Store, fence, load
  #-------------------------------------------------------------

  TEST_CASE( 2, a4, 0x123, \
    la a0, tdat; li a1, 0x123; sw a1, 0(a0); fence rw, rw; lw a4, 0(a0); )

  TEST_CASE( 3, a4, 0x456, \
    la a0, tdat; li a1, 0x456; sw a1, 0(a0); fence w, r; lw a4, 0(a0); )

  #-------------------------------------------------------------
  # Standard forms execute and leave registers alone
  #-------------------------------------------------------------

  TEST_CASE( 4, a4, 0x5a5, \
    li a4, 0x5a5; \
    fence; fence iorw, iorw; fence rw, rw; fence r, r; fence w, w; \
    fence r, rw; fence rw, w; fence i, o; fence o, i; fence io, io; \
    fence.tso; )

  #-------------------------------------------------------------
  # Unused fields are ignored: rd is never written
  #-------------------------------------------------------------

  # fence iorw, iorw with rd = a4
  TEST_CASE( 5, a4, 0x77, \
    li a4, 0x77; .word 0x0ff0070f; )

  # fence iorw, iorw with rs1 = a5, rd = a4
  TEST_CASE( 6, a4, 0x88, \
    li a4, 0x88; li a5, 0x10; .word 0x0ff7870f; )

  #-------------------------------------------------------------
  # Reserved configurations execute as a normal fence
  #-------------------------------------------------------------

  # fm = 1111, rd = a4
  TEST_CASE( 7, a4, 0x99, \
    li a4, 0x99; .word 0xfff0070f; )

  # fm = 0001 (TSO) with pred/succ not both rw, rd = a4
  TEST_CASE( 8, a4, 0xaa, \
    li a4, 0xaa; .word 0x1ff0070f; )

  # empty predecessor and successor sets
  TEST_CASE( 9, a4, 0xbb, \
    li a4, 0xbb; .word 0x0000000f; )

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

tdat: .word 0

RVTEST_DATA_END

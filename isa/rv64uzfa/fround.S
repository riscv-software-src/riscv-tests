# See LICENSE for license details.

#*****************************************************************************
# fround.S
#-----------------------------------------------------------------------------
#
# Test fround.{s|d} and froundnx.{s|d} instructions.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64UF
RVTEST_CODE_BEGIN

#define TEST_FROUND_S(n, inst, rm, flags, result, val) \
  TEST_FP_OP_S_INTERNAL(n, flags, word result, word val, float 0, float 0, \
                        inst f13, f10, rm; fmv.x.s a0, f13)

#if __riscv_xlen == 32
#define TEST_FROUND_D(n, inst, rm, flags, result, val) \
  TEST_FP_OP_D32_INTERNAL(n, flags, dword result, dword val, double 0, double 0, \
                          inst f13, f10, rm; fsd f13, 0(a0); lw t2, 4(a0); lw a0, 0(a0))
#else
#define TEST_FROUND_D(n, inst, rm, flags, result, val) \
  TEST_FP_OP_D_INTERNAL(n, flags, dword result, dword val, double 0, double 0, \
                        inst f13, f10, rm; fmv.x.d a0, f13)
#endif

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_FROUND_S(2, fround.s, rne, 0x00, 0x40000000, 0x40200000);
  TEST_FROUND_S(3, froundnx.s, rne, 0x01, 0x40000000, 0x40200000);
  TEST_FROUND_S(4, fround.s, rtz, 0x00, 0x40000000, 0x40200000);
  TEST_FROUND_S(5, fround.s, rup, 0x00, 0x40400000, 0x40200000);
  TEST_FROUND_S(6, fround.s, rmm, 0x00, 0x40400000, 0x40200000);
  TEST_FROUND_S(7, fround.s, rdn, 0x00, 0xc0000000, 0xbfc00000);
  TEST_FROUND_S(8, froundnx.s, rdn, 0x01, 0xc0000000, 0xbfc00000);
  TEST_FROUND_S(9, fround.s, rup, 0x00, 0x80000000, 0xbe99999a);
  TEST_FROUND_S(10, froundnx.s, rup, 0x01, 0x80000000, 0xbe99999a);
  TEST_FROUND_S(11, froundnx.s, rne, 0x00, 0x40400000, 0x40400000);
  TEST_FROUND_S(12, froundnx.s, rne, 0x00, 0x60ad78ec, 0x60ad78ec);
  TEST_FROUND_S(13, froundnx.s, rne, 0x00, 0x7f800000, 0x7f800000);
  TEST_FROUND_S(14, froundnx.s, rne, 0x00, 0x80000000, 0x80000000);

  # NaN in gives the canonical NaN, sNaN also raises NV
  TEST_FROUND_S(15, fround.s, rne, 0x00, qNaNf, 0xffc00001);
  TEST_FROUND_S(16, froundnx.s, rne, 0x10, qNaNf, sNaNf);

  TEST_FROUND_D(30, fround.d, rne, 0x00, 0x4000000000000000, 0x4004000000000000);
  TEST_FROUND_D(31, froundnx.d, rne, 0x01, 0x4000000000000000, 0x4004000000000000);
  TEST_FROUND_D(32, fround.d, rtz, 0x00, 0x4000000000000000, 0x4004000000000000);
  TEST_FROUND_D(33, fround.d, rup, 0x00, 0x4008000000000000, 0x4004000000000000);
  TEST_FROUND_D(34, fround.d, rmm, 0x00, 0x4008000000000000, 0x4004000000000000);
  TEST_FROUND_D(35, fround.d, rdn, 0x00, 0xc000000000000000, 0xbff8000000000000);
  TEST_FROUND_D(36, froundnx.d, rdn, 0x01, 0xc000000000000000, 0xbff8000000000000);
  TEST_FROUND_D(37, fround.d, rup, 0x00, 0x8000000000000000, 0xbfd3333333333333);
  TEST_FROUND_D(38, froundnx.d, rup, 0x01, 0x8000000000000000, 0xbfd3333333333333);
  TEST_FROUND_D(39, froundnx.d, rne, 0x01, 0x4330000000000000, 0x432fffffffffffff);
  TEST_FROUND_D(40, froundnx.d, rne, 0x00, 0x7e37e43c8800759c, 0x7e37e43c8800759c);
  TEST_FROUND_D(41, froundnx.d, rne, 0x00, 0xfff0000000000000, 0xfff0000000000000);

  TEST_FROUND_D(42, fround.d, rne, 0x00, qNaNd, 0xfff8000000000001);
  TEST_FROUND_D(43, froundnx.d, rne, 0x10, qNaNd, sNaNd);

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

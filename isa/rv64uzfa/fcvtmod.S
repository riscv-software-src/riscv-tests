# See LICENSE for license details.

#*****************************************************************************
# fcvtmod.S
#-----------------------------------------------------------------------------
#
# Test fcvtmod.w.d instruction.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64UF
RVTEST_CODE_BEGIN

#if __riscv_xlen == 32
#define TEST_FCVTMOD(n, flags, result, val) \
  TEST_FP_OP_D32_INTERNAL(n, flags, dword result, dword val, double 0, double 0, \
                          fcvtmod.w.d a0, f10, rtz; li t2, (result) >> 32)
#else
#define TEST_FCVTMOD(n, flags, result, val) \
  TEST_FP_OP_D_INTERNAL(n, flags, dword result, dword val, double 0, double 0, \
                        fcvtmod.w.d a0, f10, rtz)
#endif

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  # Out-of-range inputs raise NV but still return the low 32 bits of the
  # integer part, sign-extended. inf and NaN give 0.

  TEST_FCVTMOD(2, 0x00, 0, 0x0000000000000000);  # +0
  TEST_FCVTMOD(3, 0x00, 0, 0x8000000000000000);  # -0
  TEST_FCVTMOD(4, 0x01, 1, 0x3ff199999999999a);  # 1.1 -> 1, inexact
  TEST_FCVTMOD(5, 0x01, 0xffffffffffffffff, 0xbff199999999999a);  # -1.1
  TEST_FCVTMOD(6, 0x01, 0, 0x3feccccccccccccd);  # 0.9
  TEST_FCVTMOD(7, 0x01, 0, 0x0000000000000001);  # min subnormal
  TEST_FCVTMOD(8, 0x10, 0xffffffff80000000, 0x41e0000000000000);  # 2^31 overflows to INT32_MIN
  TEST_FCVTMOD(9, 0x00, 0xffffffff80000000, 0xc1e0000000000000);  # -2^31 fits exactly
  TEST_FCVTMOD(10, 0x10, 0x7fffffff, 0xc1e0000000200000);  # -2^31-1 wraps to INT32_MAX
  TEST_FCVTMOD(11, 0x01, 0x7fffffff, 0x41dfffffffe00000);  # 2^31-0.5 truncates
  TEST_FCVTMOD(12, 0x01, 0xffffffff80000000, 0xc1e0000000100000);  # -2^31-0.5 truncates
  TEST_FCVTMOD(13, 0x10, 5, 0x41f0000000500000);  # 2^32+5
  TEST_FCVTMOD(14, 0x10, 5, 0x4330000000000005);  # 2^52+5
  TEST_FCVTMOD(15, 0x10, 0x800, 0x43e0000000000001);  # 2^63+2^11
  TEST_FCVTMOD(16, 0x10, 0xffffffff80000000, 0x4520000000000001);  # 2^83+2^31, sign-extended
  TEST_FCVTMOD(17, 0x10, 0xffffffff80000000, 0xc520000000000001);  # -(2^83+2^31)
  TEST_FCVTMOD(18, 0x10, 0, 0x4530000000000001);  # 2^84+2^32, low word is zero
  TEST_FCVTMOD(19, 0x10, 0xffffffffffffffff, 0x41efffffffffffff);  # just under 2^32
  TEST_FCVTMOD(20, 0x10, 0, 0x7ff0000000000000);  # +inf
  TEST_FCVTMOD(21, 0x10, 0, 0xfff0000000000000);  # -inf
  TEST_FCVTMOD(22, 0x10, 0, qNaNd);  # qNaN
  TEST_FCVTMOD(23, 0x10, 0, sNaNd);  # sNaN

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

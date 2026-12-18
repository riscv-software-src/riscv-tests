# See LICENSE for license details.

#*****************************************************************************
# fdiv.S
#-----------------------------------------------------------------------------
#
# Test f{div|sqrt}.d instructions.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64UF
RVTEST_CODE_BEGIN

#if __riscv_xlen == 32
    # Replace the functions with the 32-bit variants defined in test_macros.h
    #undef TEST_FP_OP2_D
    #define TEST_FP_OP2_D TEST_FP_OP2_D32

    #undef TEST_FP_OP2_D_HEX
    #define TEST_FP_OP2_D_HEX TEST_FP_OP2_D32_HEX

    #undef TEST_FP_OP1_D
    #define TEST_FP_OP1_D TEST_FP_OP1_D32

    #undef TEST_FP_OP1_D_DWORD_RESULT
    #define TEST_FP_OP1_D_DWORD_RESULT TEST_FP_OP1_D32_DWORD_RESULT
#endif

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_FP_OP2_D( 2,  fdiv.d, 1, 1.1557273520668288, 3.14159265, 2.71828182 );
  TEST_FP_OP2_D( 3,  fdiv.d, 1,-0.9991093838555584,      -1234,     1235.1 );
  TEST_FP_OP2_D( 4,  fdiv.d, 0,         3.14159265, 3.14159265,        1.0 );

  TEST_FP_OP1_D( 5,  fsqrt.d, 1, 1.7724538498928541, 3.14159265 );
  TEST_FP_OP1_D( 6,  fsqrt.d, 0,                100,      10000 );

  TEST_FP_OP1_D_DWORD_RESULT(16,  fsqrt.d, 0x10,      0x7FF8000000000000,      -1.0 );

  TEST_FP_OP1_D( 7,  fsqrt.d, 1, 13.076696830622021, 171.0);

  TEST_FP_OP1_D( 8,  fsqrt.d, 1,0.00040099251863345283320230749702, 1.60795e-7);

  #-------------------------------------------------------------
  # Static rounding mode tests
  #-------------------------------------------------------------

#if __riscv_xlen == 32
#define TEST_FDIV_D_RM(n, rm, flags, result, val1, val2) \
  TEST_FP_OP_D32_INTERNAL(n, flags, dword result, dword val1, dword val2, double 0, \
                          fdiv.d f13, f10, f11, rm; fsd f13, 0(a0); lw t2, 4(a0); lw a0, 0(a0))
#else
#define TEST_FDIV_D_RM(n, rm, flags, result, val1, val2) \
  TEST_FP_OP_D_INTERNAL(n, flags, dword result, dword val1, dword val2, double 0, \
                        fdiv.d f13, f10, f11, rm; fmv.x.d a0, f13)
#endif

  TEST_FDIV_D_RM(17, rne, 1, 0x3ffaaaaaaaaaaaab, 0x4014000000000000, 0x4008000000000000);
  TEST_FDIV_D_RM(18, rtz, 1, 0x3ffaaaaaaaaaaaaa, 0x4014000000000000, 0x4008000000000000);
  TEST_FDIV_D_RM(19, rdn, 1, 0x3ffaaaaaaaaaaaaa, 0x4014000000000000, 0x4008000000000000);
  TEST_FDIV_D_RM(20, rup, 1, 0x3ffaaaaaaaaaaaab, 0x4014000000000000, 0x4008000000000000);
  TEST_FDIV_D_RM(21, rmm, 1, 0x3ffaaaaaaaaaaaab, 0x4014000000000000, 0x4008000000000000);
  TEST_FDIV_D_RM(22, rne, 1, 0xbffaaaaaaaaaaaab, 0xc014000000000000, 0x4008000000000000);
  TEST_FDIV_D_RM(23, rtz, 1, 0xbffaaaaaaaaaaaaa, 0xc014000000000000, 0x4008000000000000);
  TEST_FDIV_D_RM(24, rdn, 1, 0xbffaaaaaaaaaaaab, 0xc014000000000000, 0x4008000000000000);
  TEST_FDIV_D_RM(25, rup, 1, 0xbffaaaaaaaaaaaaa, 0xc014000000000000, 0x4008000000000000);
  TEST_FDIV_D_RM(26, rmm, 1, 0xbffaaaaaaaaaaaab, 0xc014000000000000, 0x4008000000000000);

  # 5 * 2^-1074 / 2 lies exactly halfway between two subnormals, so rmm and rne differ.
  TEST_FDIV_D_RM(27, rne, 3, 0x0000000000000002, 0x0000000000000005, 0x4000000000000000);
  TEST_FDIV_D_RM(28, rmm, 3, 0x0000000000000003, 0x0000000000000005, 0x4000000000000000);

  # Dividing a zero by a negative number flips the sign of the zero.
  TEST_FP_OP2_D_HEX(30,  fdiv.d, 0, 0x8000000000000000, 0x0000000000000000, 0xbff0000000000000);
  TEST_FP_OP2_D_HEX(31,  fdiv.d, 0, 0x0000000000000000, 0x8000000000000000, 0xbff0000000000000);

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

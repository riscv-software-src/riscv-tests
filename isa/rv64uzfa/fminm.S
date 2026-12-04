# See LICENSE for license details.

#*****************************************************************************
# fminm.S
#-----------------------------------------------------------------------------
#
# Test fminm.{s|d} and fmaxm.{s|d} instructions.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64UF
RVTEST_CODE_BEGIN

#if __riscv_xlen == 32
    # Replace the function with the 32-bit variant defined in test_macros.h
    #undef TEST_FP_OP2_D
    #define TEST_FP_OP2_D TEST_FP_OP2_D32
    #undef TEST_FP_OP2_D_HEX
    #define TEST_FP_OP2_D_HEX TEST_FP_OP2_D32_HEX
#endif

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_FP_OP2_S( 2, fminm.s, 0,     1.0,     2.5,     1.0 );
  TEST_FP_OP2_S( 3, fminm.s, 0, -1235.1, -1235.1,     1.1 );
  TEST_FP_OP2_S( 4, fmaxm.s, 0,     2.5,     2.5,     1.0 );
  TEST_FP_OP2_S( 5, fmaxm.s, 0,     1.1, -1235.1,     1.1 );

  # Unlike fmin/fmax, any NaN input gives the canonical NaN
  TEST_FP_OP2_S_HEX(10, fminm.s, 0x00, qNaNf, qNaNf, 0x3f800000);
  TEST_FP_OP2_S_HEX(11, fminm.s, 0x00, qNaNf, 0x3f800000, 0xffc00001);
  TEST_FP_OP2_S_HEX(12, fmaxm.s, 0x00, qNaNf, 0x3f800000, qNaNf);
  # A signaling NaN also raises NV
  TEST_FP_OP2_S_HEX(13, fminm.s, 0x10, qNaNf, sNaNf, 0x3f800000);
  TEST_FP_OP2_S_HEX(14, fmaxm.s, 0x10, qNaNf, 0x3f800000, sNaNf);

  # -0.0 < +0.0
  TEST_FP_OP2_S(20, fminm.s, 0, -0.0, -0.0,  0.0 );
  TEST_FP_OP2_S(21, fminm.s, 0, -0.0,  0.0, -0.0 );
  TEST_FP_OP2_S(22, fmaxm.s, 0,  0.0, -0.0,  0.0 );
  TEST_FP_OP2_S(23, fmaxm.s, 0,  0.0,  0.0, -0.0 );

  TEST_FP_OP2_D(30, fminm.d, 0,     1.0,     2.5,     1.0 );
  TEST_FP_OP2_D(31, fminm.d, 0, -1235.1, -1235.1,     1.1 );
  TEST_FP_OP2_D(32, fmaxm.d, 0,     2.5,     2.5,     1.0 );
  TEST_FP_OP2_D(33, fmaxm.d, 0,     1.1, -1235.1,     1.1 );

  TEST_FP_OP2_D_HEX(40, fminm.d, 0x00, qNaNd, qNaNd, 0x3ff0000000000000);
  TEST_FP_OP2_D_HEX(41, fmaxm.d, 0x00, qNaNd, 0x3ff0000000000000, 0xfff8000000000001);
  TEST_FP_OP2_D_HEX(42, fminm.d, 0x10, qNaNd, sNaNd, 0x3ff0000000000000);
  TEST_FP_OP2_D_HEX(43, fmaxm.d, 0x10, qNaNd, 0x3ff0000000000000, sNaNd);

  TEST_FP_OP2_D(50, fminm.d, 0, -0.0, -0.0,  0.0 );
  TEST_FP_OP2_D(51, fminm.d, 0, -0.0,  0.0, -0.0 );
  TEST_FP_OP2_D(52, fmaxm.d, 0,  0.0, -0.0,  0.0 );
  TEST_FP_OP2_D(53, fmaxm.d, 0,  0.0,  0.0, -0.0 );

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

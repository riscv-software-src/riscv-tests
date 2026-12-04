# See LICENSE for license details.

#*****************************************************************************
# fcmp.S
#-----------------------------------------------------------------------------
#
# Test fleq.{s|d} and fltq.{s|d} instructions.
#

#include "riscv_test.h"
#include "test_macros.h"

RVTEST_RV64UF
RVTEST_CODE_BEGIN

#if __riscv_xlen == 32
    # Replace the function with the 32-bit variant defined in test_macros.h
    #undef TEST_FP_CMP_OP_D
    #define TEST_FP_CMP_OP_D TEST_FP_CMP_OP_D32
    #undef TEST_FP_CMP_OP_D_HEX
    #define TEST_FP_CMP_OP_D_HEX TEST_FP_CMP_OP_D32_HEX
#endif

  #-------------------------------------------------------------
  # Arithmetic tests
  #-------------------------------------------------------------

  TEST_FP_CMP_OP_S( 2, fleq.s, 0x00, 1, -1.36, -1.36);
  TEST_FP_CMP_OP_S( 3, fleq.s, 0x00, 1, -1.37, -1.36);
  TEST_FP_CMP_OP_S( 4, fleq.s, 0x00, 0, -1.36, -1.37);
  TEST_FP_CMP_OP_S( 5, fltq.s, 0x00, 0, -1.36, -1.36);
  TEST_FP_CMP_OP_S( 6, fltq.s, 0x00, 1, -1.37, -1.36);
  TEST_FP_CMP_OP_S( 7, fleq.s, 0x00, 1, -0.0, 0.0);
  TEST_FP_CMP_OP_S( 8, fltq.s, 0x00, 0, -0.0, 0.0);

  # Quiet NaNs don't raise NV (fle/flt would)
  TEST_FP_CMP_OP_S_HEX(10, fleq.s, 0x00, 0, qNaNf, 0x3f800000);
  TEST_FP_CMP_OP_S_HEX(11, fleq.s, 0x00, 0, 0x3f800000, qNaNf);
  TEST_FP_CMP_OP_S_HEX(12, fltq.s, 0x00, 0, qNaNf, qNaNf);
  # Signaling NaNs do
  TEST_FP_CMP_OP_S_HEX(13, fleq.s, 0x10, 0, sNaNf, 0x3f800000);
  TEST_FP_CMP_OP_S_HEX(14, fltq.s, 0x10, 0, 0x3f800000, sNaNf);

  TEST_FP_CMP_OP_D(20, fleq.d, 0x00, 1, -1.36, -1.36);
  TEST_FP_CMP_OP_D(21, fleq.d, 0x00, 1, -1.37, -1.36);
  TEST_FP_CMP_OP_D(22, fleq.d, 0x00, 0, -1.36, -1.37);
  TEST_FP_CMP_OP_D(23, fltq.d, 0x00, 0, -1.36, -1.36);
  TEST_FP_CMP_OP_D(24, fltq.d, 0x00, 1, -1.37, -1.36);
  TEST_FP_CMP_OP_D(25, fleq.d, 0x00, 1, -0.0, 0.0);
  TEST_FP_CMP_OP_D(26, fltq.d, 0x00, 0, -0.0, 0.0);

  TEST_FP_CMP_OP_D_HEX(30, fleq.d, 0x00, 0, qNaNd, 0x3ff0000000000000);
  TEST_FP_CMP_OP_D_HEX(31, fltq.d, 0x00, 0, 0x3ff0000000000000, qNaNd);
  TEST_FP_CMP_OP_D_HEX(32, fleq.d, 0x10, 0, sNaNd, 0x3ff0000000000000);
  TEST_FP_CMP_OP_D_HEX(33, fltq.d, 0x10, 0, 0x3ff0000000000000, sNaNd);

  TEST_PASSFAIL

RVTEST_CODE_END

  .data
RVTEST_DATA_BEGIN

  TEST_DATA

RVTEST_DATA_END

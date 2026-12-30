#=======================================================================
# Makefile for riscv-tests/isa
#-----------------------------------------------------------------------

XLEN ?= 64

src_dir := .

ifeq ($(XLEN),64)
include $(src_dir)/rv64ui/Makefrag
include $(src_dir)/rv64uc/Makefrag
include $(src_dir)/rv64um/Makefrag
include $(src_dir)/rv64ua/Makefrag
include $(src_dir)/rv64uf/Makefrag
include $(src_dir)/rv64ud/Makefrag
include $(src_dir)/rv64up/Makefrag
include $(src_dir)/rv64uzabha/Makefrag
include $(src_dir)/rv64uzabha_zacas/Makefrag
include $(src_dir)/rv64uzacas/Makefrag
include $(src_dir)/rv64uzalasr/Makefrag
include $(src_dir)/rv64uziccid/Makefrag
include $(src_dir)/rv64uzfa/Makefrag
include $(src_dir)/rv64uzfh/Makefrag
include $(src_dir)/rv64uzba/Makefrag
include $(src_dir)/rv64uzbb/Makefrag
include $(src_dir)/rv64uzbc/Makefrag
include $(src_dir)/rv64uzbkb/Makefrag
include $(src_dir)/rv64uzbkx/Makefrag
include $(src_dir)/rv64uzbs/Makefrag
include $(src_dir)/rv64uzcb/Makefrag
include $(src_dir)/rv64uzknh/Makefrag
include $(src_dir)/rv64uzknd/Makefrag
include $(src_dir)/rv64uzkne/Makefrag
include $(src_dir)/rv64uzicond/Makefrag
include $(src_dir)/rv64si/Makefrag
include $(src_dir)/rv64ssvnapot/Makefrag
include $(src_dir)/rv64mi/Makefrag
include $(src_dir)/rv64mzicbo/Makefrag
include $(src_dir)/hypervisor/Makefrag
include $(src_dir)/hypervisor-svadu/Makefrag
include $(src_dir)/hypervisor-zicclsm/Makefrag
else
include $(src_dir)/rv32ui/Makefrag
include $(src_dir)/rv32uc/Makefrag
include $(src_dir)/rv32um/Makefrag
include $(src_dir)/rv32ua/Makefrag
include $(src_dir)/rv32uf/Makefrag
include $(src_dir)/rv32ud/Makefrag
include $(src_dir)/rv32up/Makefrag
include $(src_dir)/rv32uzfh/Makefrag
include $(src_dir)/rv32uzabha/Makefrag
include $(src_dir)/rv32uzabha_zacas/Makefrag
include $(src_dir)/rv32uzacas/Makefrag
include $(src_dir)/rv32uzalasr/Makefrag
include $(src_dir)/rv32uzfa/Makefrag
include $(src_dir)/rv32uzba/Makefrag
include $(src_dir)/rv32uzbb/Makefrag
include $(src_dir)/rv32uzbc/Makefrag
include $(src_dir)/rv32uzbkb/Makefrag
include $(src_dir)/rv32uzbkx/Makefrag
include $(src_dir)/rv32uzbs/Makefrag
include $(src_dir)/rv32uzcb/Makefrag
include $(src_dir)/rv32uzknh/Makefrag
include $(src_dir)/rv32uzknd/Makefrag
include $(src_dir)/rv32uzkne/Makefrag
include $(src_dir)/rv32uzicond/Makefrag
include $(src_dir)/rv32si/Makefrag
include $(src_dir)/rv32mi/Makefrag
endif

default: all

#--------------------------------------------------------------------
# Build rules
#--------------------------------------------------------------------

RISCV_PREFIX ?= riscv$(XLEN)-unknown-elf-
ifeq ($(shell which $(RISCV_PREFIX)gcc 2> /dev/null),)
	ALT_XLEN := $(if $(call eq,$(XLEN),64),32,64)
  RISCV_PREFIX := riscv$(ALT_XLEN)-unknown-elf-
  ifeq ($(shell which $(RISCV_PREFIX)gcc 2> /dev/null),)
    $(error couldn't find gcc)
  endif
endif

RISCV_PREFIX ?= riscv$(XLEN)-unknown-elf-
RISCV_GCC ?= $(RISCV_PREFIX)gcc
RISCV_GCC_OPTS ?= -static -mcmodel=medany -fvisibility=hidden -nostdlib -nostartfiles
RISCV_GCC_EXTRA_OPTS ?=
# Map __BASE_FILE__: ld drops dot-prefixed STT_FILE names, leaving GCC temp names.
RISCV_GCC_SOURCE_FILE_OPTS = -fmacro-prefix-map="$(patsubst %/,%,$(src_dir))=isa" -include "$(src_dir)/source-file.h"
RISCV_OBJDUMP ?= $(RISCV_PREFIX)objdump --disassemble-all --disassemble-zeroes --section=.text --section=.text.startup --section=.text.init --section=.data
RISCV_SIM ?= spike

vpath %.S $(src_dir)

# Record the files each test includes, such as the rv64 source that an rv32
# test wraps, so that editing one rebuilds every test that uses it.
DEPFLAGS = -MMD -MP -MT $@ -MF $@.d

# The v tests also compile the env/v sources, but the dependency file only
# keeps the last source compiled, so list those files directly.
v_env_srcs = $(wildcard $(src_dir)/../env/v/*.S $(src_dir)/../env/v/*.c \
                        $(src_dir)/../env/v/*.h $(src_dir)/../env/*.h)

#------------------------------------------------------------
# Build assembly tests

%.dump: %
	$(RISCV_OBJDUMP) $< > $@

%.out: %
	$(RISCV_SIM) --isa=rv64gch_ziccid_zfa_zfh_zicboz_svnapot_zicntr_zba_zbb_zbkb_zbkx_zbc_zbs_zcb_zknd_zkne_zknh_zicond_zicclsm_zacas_zabha_zalasr $< 2> $@

%.out32: %
	$(RISCV_SIM) --isa=rv32gc_ziccid_zfa_zfh_zicboz_zicntr_zba_zbb_zbkb_zbkx_zbc_zbs_zcb_zknd_zkne_zknh_zicond_zicclsm_zacas_zabha_zalasr $< 2> $@

define compile_template

$$($(1)_p_tests): $(1)-p-%: $(1)/%.S
	$$(RISCV_GCC) $(2) $$(RISCV_GCC_OPTS) $$(RISCV_GCC_EXTRA_OPTS) $$(RISCV_GCC_SOURCE_FILE_OPTS) $$(DEPFLAGS) -I$(src_dir)/../env/p -I$(src_dir)/macros/scalar -T$(src_dir)/../env/p/link.ld $$< -o $$@
$(1)_tests += $$($(1)_p_tests)

$$($(1)_v_tests): $(1)-v-%: $(1)/%.S $$(v_env_srcs)
	$$(RISCV_GCC) $(2) $$(RISCV_GCC_OPTS) $$(RISCV_GCC_EXTRA_OPTS) $$(RISCV_GCC_SOURCE_FILE_OPTS) $$(DEPFLAGS) -DENTROPY=0x$$(shell echo \$$@ | md5sum | cut -c 1-7) -std=gnu99 -O2 -I$(src_dir)/../env/v -I$(src_dir)/macros/scalar -T$(src_dir)/../env/v/link.ld $(src_dir)/../env/v/entry.S $(src_dir)/../env/v/*.c $$< -o $$@
$(1)_tests += $$($(1)_v_tests)

$(1)_tests_dump = $$(addsuffix .dump, $$($(1)_tests))

$(1): $$($(1)_tests_dump)

.PHONY: $(1)

COMPILER_SUPPORTS_$(1) := $$(shell $$(RISCV_GCC) $(2) -c -x c /dev/null -o /dev/null 2> /dev/null; echo $$$$?)

ifeq ($$(COMPILER_SUPPORTS_$(1)),0)
tests += $$($(1)_tests)
endif

endef

ifeq ($(XLEN),64)
$(eval $(call compile_template,rv64ui,-march=rv64g -mabi=lp64d))
$(eval $(call compile_template,rv64uc,-march=rv64g -mabi=lp64d))
$(eval $(call compile_template,rv64um,-march=rv64g -mabi=lp64d))
$(eval $(call compile_template,rv64ua,-march=rv64g -mabi=lp64d))
$(eval $(call compile_template,rv64uf,-march=rv64g -mabi=lp64d))
$(eval $(call compile_template,rv64ud,-march=rv64g -mabi=lp64d))
$(eval $(call compile_template,rv64up,-march=rv64gp -mabi=lp64))
$(eval $(call compile_template,rv64uzabha,-march=rv64g_zabha -mabi=lp64d))
$(eval $(call compile_template,rv64uzabha_zacas,-march=rv64g_zacas_zabha -mabi=lp64d))
$(eval $(call compile_template,rv64uzacas,-march=rv64g_zacas -mabi=lp64d))
$(eval $(call compile_template,rv64uzalasr,-march=rv64g_zalasr -mabi=lp64d))
$(eval $(call compile_template,rv64uziccid,-march=rv64g -mabi=lp64d))
$(eval $(call compile_template,rv64uzfa,-march=rv64g_zfa -mabi=lp64d))
$(eval $(call compile_template,rv64uzfh,-march=rv64g_zfh -mabi=lp64d))
$(eval $(call compile_template,rv64uzba,-march=rv64g_zba -mabi=lp64d))
$(eval $(call compile_template,rv64uzbb,-march=rv64g_zbb -mabi=lp64d))
$(eval $(call compile_template,rv64uzbc,-march=rv64g_zbc -mabi=lp64d))
$(eval $(call compile_template,rv64uzbkb,-march=rv64g_zbkb -mabi=lp64))
$(eval $(call compile_template,rv64uzbkx,-march=rv64g_zbkx -mabi=lp64))
$(eval $(call compile_template,rv64uzbs,-march=rv64g_zbs -mabi=lp64d))
$(eval $(call compile_template,rv64uzcb,-march=rv64gc_zba_zbb_zcb -mabi=lp64d))
$(eval $(call compile_template,rv64uzknh,-march=rv64g_zknh -mabi=lp64d))
$(eval $(call compile_template,rv64uzknd,-march=rv64g_zknd -mabi=lp64d))
$(eval $(call compile_template,rv64uzkne,-march=rv64g_zkne -mabi=lp64d))
$(eval $(call compile_template,rv64uzicond,-march=rv64g_zicond -mabi=lp64))
$(eval $(call compile_template,rv64mzicbo,-march=rv64g_zicboz -mabi=lp64d))
$(eval $(call compile_template,rv64si,-march=rv64g -mabi=lp64d))
$(eval $(call compile_template,rv64ssvnapot,-march=rv64g -mabi=lp64d))
$(eval $(call compile_template,rv64mi,-march=rv64g -mabi=lp64d))
$(eval $(call compile_template,hypervisor,-march=rv64gh -mabi=lp64d))
$(eval $(call compile_template,hypervisor-svadu,-march=rv64gh -mabi=lp64d))
$(eval $(call compile_template,hypervisor-zicclsm,-march=rv64gh -mabi=lp64d))
else
$(eval $(call compile_template,rv32ui,-march=rv32g -mabi=ilp32))
$(eval $(call compile_template,rv32uc,-march=rv32g -mabi=ilp32))
$(eval $(call compile_template,rv32um,-march=rv32g -mabi=ilp32))
$(eval $(call compile_template,rv32ua,-march=rv32g -mabi=ilp32))
$(eval $(call compile_template,rv32uf,-march=rv32g -mabi=ilp32))
$(eval $(call compile_template,rv32ud,-march=rv32g -mabi=ilp32))
$(eval $(call compile_template,rv32up,-march=rv32gp -mabi=ilp32))
$(eval $(call compile_template,rv32uzabha,-march=rv32g_zabha -mabi=ilp32))
$(eval $(call compile_template,rv32uzabha_zacas,-march=rv32g_zacas_zabha -mabi=ilp32))
$(eval $(call compile_template,rv32uzacas,-march=rv32g_zacas -mabi=ilp32))
$(eval $(call compile_template,rv32uzalasr,-march=rv32g_zalasr -mabi=ilp32))
$(eval $(call compile_template,rv32uzfa,-march=rv32g_zfa -mabi=ilp32))
$(eval $(call compile_template,rv32uzfh,-march=rv32g_zfh -mabi=ilp32))
$(eval $(call compile_template,rv32uzba,-march=rv32g_zba -mabi=ilp32))
$(eval $(call compile_template,rv32uzbb,-march=rv32g_zbb -mabi=ilp32))
$(eval $(call compile_template,rv32uzbc,-march=rv32g_zbc -mabi=ilp32))
$(eval $(call compile_template,rv32uzbkb,-march=rv32g_zbkb -mabi=ilp32))
$(eval $(call compile_template,rv32uzbkx,-march=rv32g_zbkx -mabi=ilp32))
$(eval $(call compile_template,rv32uzbs,-march=rv32g_zbs -mabi=ilp32))
$(eval $(call compile_template,rv32uzcb,-march=rv32gc_zbb_zcb -mabi=ilp32))
$(eval $(call compile_template,rv32uzknh,-march=rv32g_zknh -mabi=ilp32))
$(eval $(call compile_template,rv32uzknd,-march=rv32g_zknd -mabi=ilp32))
$(eval $(call compile_template,rv32uzkne,-march=rv32g_zkne -mabi=ilp32))
$(eval $(call compile_template,rv32uzicond,-march=rv32g_zicond -mabi=ilp32))
$(eval $(call compile_template,rv32si,-march=rv32g -mabi=ilp32))
$(eval $(call compile_template,rv32mi,-march=rv32g -mabi=ilp32))
endif

tests_dump = $(addsuffix .dump, $(tests))
tests_hex = $(addsuffix .hex, $(tests))
tests_out = $(addsuffix .out, $(filter rv64%,$(tests)))
tests32_out = $(addsuffix .out32, $(filter rv32%,$(tests)))

run: $(tests_out) $(tests32_out)

tests_dep = $(addsuffix .d, $(tests))

-include $(tests_dep)

junk += $(tests) $(tests_dump) $(tests_hex) $(tests_out) $(tests32_out) $(tests_dep)

#------------------------------------------------------------
# Default

all: $(tests_dump)

#------------------------------------------------------------
# Clean up

clean:
	rm -rf $(junk)

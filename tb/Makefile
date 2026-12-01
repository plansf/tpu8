# cocotb + Verilator. Run `make` from this folder.

SIM ?= verilator
TOPLEVEL_LANG = verilog

VERILOG_SOURCES = $(PWD)/../rtl/pe.sv
TOPLEVEL = pe
COCOTB_TEST_MODULES = test_pe

include $(shell cocotb-config --makefiles)/Makefile.sim

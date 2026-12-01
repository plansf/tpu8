"""cocotb tests for pe.sv."""

import random

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge


@cocotb.test()
async def test_pe_random(dut):
    """Load a weight, drive random inputs, check psum_out = psum_in + a_in * w."""
    cocotb.start_soon(Clock(dut.clk, 10, unit="ns").start())

    dut.rst_n.value = 0
    dut.load_w.value = 0
    dut.w_in.value = 0
    dut.a_in.value = 0
    dut.psum_in.value = 0
    await RisingEdge(dut.clk)
    dut.rst_n.value = 1

    # TODO (week 1): load a weight, then loop over random a_in / psum_in values
    # and assert psum_out matches the expected value one cycle later.

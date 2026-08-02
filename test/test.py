import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, RisingEdge, Timer


@cocotb.test()
async def test_tinycore8(dut):
    """ Verify the TinyCore8 CPU through the Tiny Tapeout wrapper."""

    # Start a 10 ns clock: 100 MHz for simulation only.
    clock = Clock(dut.clk, 10, units="ns")
    cocotb.start_soon(clock.start())

    # Initialize Tiny Tapeout inputs.
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0

    # Apply the active-low reset.
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 2)
    await RisingEdge(dut.clk)
    dut.rst_n.value = 1

    # Allow the internal ROM program to execute.
    # Executed addresses:
    # 0, 1, 2, 3, 4, 5, 6, 8, 9
    await ClockCycles(dut.clk, 9)
    await Timer(1, units="ns")

    # R2 stores 5 + 3 = 8 and is connected to uo_out.
    assert dut.uo_out.value.integer == 8, (
        f"Expected uo_out = 8, received {dut.uo_out.value.integer}"
    )

    # Bidirectional pins are unused and must remain configured as inputs.
    assert dut.uio_out.value.integer == 0, (
        f"Expected uio_out = 0, received {dut.uio_out.value.integer}"
    )

    assert dut.uio_oe.value.integer == 0, (
        f"Expected uio_oe = 0, received {dut.uio_oe.value.integer}"
    )

    dut._log.info("TinyCore8 Tiny Tapeout wrapper test passed.")

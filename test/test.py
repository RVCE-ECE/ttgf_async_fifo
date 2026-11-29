import cocotb
from cocotb.triggers import Timer

@cocotb.test()
async def fifo_test(dut):
    # Independently stepped clocks; no assumed synchrony or internal signals.
    dut.clk.value = 0
    dut.rst_n.value = 0
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    async def tick(w=False, r=False, data=0, we=False, re=False):
        ctrl = (2 if we else 0) | (4 if re else 0)
        dut.ui_in.value = data
        dut.uio_in.value = ctrl
        dut.clk.value = 0
        await Timer(200, unit='ns')
        dut.clk.value = int(w)
        dut.uio_in.value = ctrl | int(r)
        await Timer(200, unit='ns')
        dut.clk.value = 0
        dut.uio_in.value = ctrl
        await Timer(200, unit='ns')
    def full(): return bool(int(dut.uio_out.value) & 8)
    def empty(): return bool(int(dut.uio_out.value) & 16)
    async def settle():
        for _ in range(5):
            await tick(w=True)
            await tick(r=True)
    await settle()
    dut.rst_n.value = 1
    await settle()
    assert int(dut.uio_oe.value) == 0x18
    assert empty() and not full() and int(dut.uo_out.value) == 0
    for batch in range(12):
        values = [(batch*19+i*53)&255 for i in range(4)]
        for x in values:
            assert not full()
            await tick(w=True, data=x, we=True)
        assert full()
        await tick(w=True, data=0xEE, we=True) # overflow rejected
        await settle()
        assert not empty()
        for x in values:
            assert not empty()
            await tick(r=True,re=True)
            assert int(dut.uo_out.value) == x
        assert empty()
        await tick(r=True,re=True) # underflow rejected
        assert int(dut.uo_out.value) == values[-1]
        await settle()
        assert not full()
    # Overlapping activity with different edge schedules.
    await tick(w=True,we=True,data=11)
    await settle()
    await tick(w=True,r=True,we=True,re=True,data=22)
    assert int(dut.uo_out.value)==11
    await settle()
    await tick(r=True,re=True)
    assert int(dut.uo_out.value)==22 and empty()
    dut.ena.value=0
    await tick(w=True,we=True,data=99)
    await settle()
    assert empty()
    dut.ena.value=1
    await tick(w=True,we=True,data=77)
    await settle()
    assert not empty()
    dut.rst_n.value=0
    await settle()
    dut.rst_n.value=1
    await settle()
    assert empty() and not full() and int(dut.uo_out.value)==0
    dut._log.info('FIFO order, wraparound, full/empty, overflow, underflow, concurrent transfer, disable and reset passed')

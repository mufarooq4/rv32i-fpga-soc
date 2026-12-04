# RV32I RISC-V SoC on the Nexys A7

![simulation](https://github.com/YOUR_USERNAME/rv32i-fpga-soc/actions/workflows/sim.yml/badge.svg)

A RISC-V CPU written from scratch in Verilog and running on a Digilent Nexys A7 (Artix-7) FPGA. It started as a single-cycle core. I then added a UART so it can talk to a PC, rebuilt it as a 5-stage pipeline with hazard handling, and attached a custom hardware accelerator.

> TODO: put a GIF or photo of the board answering in PuTTY here.

## Results

| Core | Fmax | CPI (test suite) | LUTs | FFs | DSPs |
|---|---|---|---|---|---|
| Single-cycle | TODO | 1.00 | TODO | TODO | 0 |
| 5-stage pipeline | TODO | TODO | TODO | TODO | 0 |
| Pipeline + accelerator | TODO | TODO | TODO | TODO | TODO |

Accelerator speedup against the same computation in software: **TODO×**

## Architecture

> TODO: block diagram (docs/img/block_diagram.png)

- **ISA:** RV32I subset: `add sub and or xor slt addi lw sw beq bne lui jal jalr`
- **Memory map:** TODO (data RAM, UART TX/RX/status, accelerator registers)
- **Peripherals:** UART at 115200 8N1, FIR/MAC accelerator

## Repository layout

```
rtl/common/        ALU, register file, immediate generator, control (shared by both cores)
rtl/single_cycle/  single-cycle datapath
rtl/pipeline/      5-stage pipeline, forwarding and hazard units
rtl/periph/        UART, address decoder, accelerator
rtl/fpga/          board top level (clocks, reset, pins)
tb/                one self-checking testbench per module
sw/                test programs (.s) and memory images (.mem)
constraints/       Nexys A7 XDC
scripts/           Vivado project rebuild script
docs/              datapath drawings, waveforms, notes
```

## Simulate

Needs [Icarus Verilog](https://steveicarus.github.io/iverilog/) and, for viewing waves, GTKWave.

```bash
make test            # run every testbench
make sim TB=alu      # run one testbench
```

## Build for the FPGA

Needs Vivado (the free ML Standard edition covers the Artix-7).

```bash
vivado -mode batch -source scripts/create_project.tcl
```

Open `vivado/rv32i_soc.xpr`, generate the bitstream, program the board, then open a serial terminal at 115200 8N1.

## Verification

TODO: how the testbenches work, what each test program checks, and how the two cores were compared against each other.

## What I learned

TODO: the bugs that took longest, and what you would do differently next time.

## Roadmap

- [ ] Single-cycle core passes all tests in simulation
- [ ] UART on the board: type a character and the CPU answers
- [ ] 5-stage pipeline with forwarding, load-use stall and branch flush
- [ ] Accelerator memory-mapped and benchmarked

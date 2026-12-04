# Simulation with Icarus Verilog. Run every command from the repo root.
#   make sim TB=pc_reg   runs tb/pc_reg_tb.v and shows its output
#   make test            runs every tb/*_tb.v and fails if any prints FAIL
#
# Testbench rules:
#   - name it tb/<module>_tb.v
#   - print PASS or FAIL, then call $finish
#   - dump waves to build/<module>.vcd and open them in GTKWave

IVERILOG ?= iverilog
VVP      ?= vvp
BUILD    := build
RTL      := $(shell find rtl -name '*.v' 2>/dev/null)
TBS      := $(wildcard tb/*_tb.v)

.PHONY: sim test clean

sim:
	@test -n "$(TB)" || { echo "Usage: make sim TB=<module>"; exit 1; }
	@mkdir -p $(BUILD)
	$(IVERILOG) -g2012 -Wall -I rtl -o $(BUILD)/$(TB).vvp $(RTL) tb/$(TB)_tb.v
	$(VVP) -n $(BUILD)/$(TB).vvp

test:
	@mkdir -p $(BUILD)
	@if [ -z "$(TBS)" ]; then echo "No testbenches yet"; exit 0; fi; \
	fail=0; \
	for tb in $(TBS); do \
	  n=$$(basename $$tb _tb.v); \
	  echo "== $$n"; \
	  $(IVERILOG) -g2012 -I rtl -o $(BUILD)/$$n.vvp $(RTL) $$tb || { fail=1; continue; }; \
	  out=$$($(VVP) -n $(BUILD)/$$n.vvp); echo "$$out"; \
	  echo "$$out" | grep -q FAIL && fail=1; \
	  echo "$$out" | grep -q PASS || { echo "   (no PASS printed)"; fail=1; }; \
	done; \
	exit $$fail

clean:
	rm -rf $(BUILD)

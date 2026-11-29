# Both independent external clocks: initial target 1 MHz.
create_clock -name wr -period 1000 [get_ports clk]
create_clock -name rd -period 1000 [get_ports {uio_in[0]}]
set_clock_groups -asynchronous -group [get_clocks wr] -group [get_clocks rd]
set_input_delay -clock wr 100 [get_ports {ui_in[*] uio_in[1]}]
set_input_delay -clock rd 100 [get_ports {uio_in[2]}]
set_output_delay -clock rd 100 [get_ports {uo_out[*] uio_out[4]}]
set_output_delay -clock wr 100 [get_ports {uio_out[3]}]
set_false_path -from [get_ports rst_n]
set_clock_uncertainty $::env(CLOCK_UNCERTAINTY_CONSTRAINT) [all_clocks]
set_clock_transition $::env(CLOCK_TRANSITION_CONSTRAINT) [all_clocks]
set_load [expr {$::env(OUTPUT_CAP_LOAD)/1000.0}] [all_outputs]
set_max_fanout $::env(MAX_FANOUT_CONSTRAINT) [current_design]
if {[info exists ::env(OPENLANE_SDC_IDEAL_CLOCKS)] && $::env(OPENLANE_SDC_IDEAL_CLOCKS)} {
 unset_propagated_clock [all_clocks]
} else {set_propagated_clock [all_clocks]}

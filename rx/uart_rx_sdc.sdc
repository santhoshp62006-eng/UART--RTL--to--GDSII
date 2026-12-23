# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.14-s082_1 on Wed Dec 23 10:50:49 IST 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design UART_RX

create_clock -name "i_Clock" -period 40.0 -waveform {0.0 20.0} [get_ports i_Clock]
set_clock_transition 0.1 [get_clocks i_Clock]
set_load -pin_load 0.15 [get_ports o_RX_DV]
set_load -pin_load 0.15 [get_ports {o_RX_Byte[7]}]
set_load -pin_load 0.15 [get_ports {o_RX_Byte[6]}]
set_load -pin_load 0.15 [get_ports {o_RX_Byte[5]}]
set_load -pin_load 0.15 [get_ports {o_RX_Byte[4]}]
set_load -pin_load 0.15 [get_ports {o_RX_Byte[3]}]
set_load -pin_load 0.15 [get_ports {o_RX_Byte[2]}]
set_load -pin_load 0.15 [get_ports {o_RX_Byte[1]}]
set_load -pin_load 0.15 [get_ports {o_RX_Byte[0]}]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks i_Clock] -add_delay -max 0.8 [get_ports i_RX_Serial]
set_output_delay -clock [get_clocks i_Clock] -add_delay -max 0.8 [get_ports o_RX_DV]
set_output_delay -clock [get_clocks i_Clock] -add_delay -max 0.8 [get_ports {o_RX_Byte[7]}]
set_output_delay -clock [get_clocks i_Clock] -add_delay -max 0.8 [get_ports {o_RX_Byte[6]}]
set_output_delay -clock [get_clocks i_Clock] -add_delay -max 0.8 [get_ports {o_RX_Byte[5]}]
set_output_delay -clock [get_clocks i_Clock] -add_delay -max 0.8 [get_ports {o_RX_Byte[4]}]
set_output_delay -clock [get_clocks i_Clock] -add_delay -max 0.8 [get_ports {o_RX_Byte[3]}]
set_output_delay -clock [get_clocks i_Clock] -add_delay -max 0.8 [get_ports {o_RX_Byte[2]}]
set_output_delay -clock [get_clocks i_Clock] -add_delay -max 0.8 [get_ports {o_RX_Byte[1]}]
set_output_delay -clock [get_clocks i_Clock] -add_delay -max 0.8 [get_ports {o_RX_Byte[0]}]
set_max_fanout 30.000 [current_design]
set_input_transition 0.12 [get_ports i_Clock]
set_input_transition 0.12 [get_ports i_RX_Serial]
set_wire_load_mode "enclosed"
set_clock_uncertainty -setup 0.01 [get_clocks i_Clock]
set_clock_uncertainty -hold 0.01 [get_clocks i_Clock]

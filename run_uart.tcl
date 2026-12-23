read_libs /home/install/FOUNDRY/digital/90nm/dig/lib/slow.lib
read_hdl uart_tx.v
elaborate
read_sdc constraints_top.sdc

set_db syn_generic_effort medium
set_db syn_map_effort medium
set_db syn_opt_effort medium

syn_generic
syn_map
syn_opt

report_timing > uart_timing.rep
report_area   > uart_area.rep
report_power  > uart_power.rep
report_qor    > uart_qor.rep
write_hdl     > uart_netlist.v
write_sdc     > uart_sdc.sdc

gui_show

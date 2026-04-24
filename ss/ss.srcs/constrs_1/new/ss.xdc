################ CLOCK ################
# 100 MHz onboard clock
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name sys_clk [get_ports clk]

################ RESET ################
# Push button / switch
set_property PACKAGE_PIN R2 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

set_property PACKAGE_PIN T1 [get_ports load]
set_property IOSTANDARD LVCMOS33 [get_ports load]
################ INPUT PINS ################
set_property PACKAGE_PIN V17 [get_ports {par_in[0]}]
set_property PACKAGE_PIN V16 [get_ports {par_in[1]}]
set_property PACKAGE_PIN W16 [get_ports {par_in[2]}]
set_property PACKAGE_PIN W17 [get_ports {par_in[3]}]

set_property IOSTANDARD LVCMOS33 [get_ports {par_in[*]}]

################ OUTPUT LEDS ################
#

set_property IOSTANDARD LVCMOS33 [get_ports sout]
set_property PACKAGE_PIN U16 [get_ports sout]+
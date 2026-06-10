# CLOCK 
set_property -dict {PACKAGE_PIN W5 IOSTANDARD LVCMOS33} [get_ports {clk}];
create_clock -name clk -period 10.00 [get_ports {clk}];

# BUTTON 
set_property PACKAGE_PIN W19 [get_ports btn_ctrl]
set_property IOSTANDARD LVCMOS33 [get_ports btn_ctrl]
set_property PACKAGE_PIN T17 [get_ports btn_0]
set_property IOSTANDARD LVCMOS33 [get_ports btn_0]
set_property PACKAGE_PIN T18 [get_ports btn_1]
set_property IOSTANDARD LVCMOS33 [get_ports btn_1]


# LED
set_property PACKAGE_PIN U16 [get_ports {led[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[0]}]
set_property PACKAGE_PIN E19 [get_ports {led[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[1]}]
set_property PACKAGE_PIN U19 [get_ports {led[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[2]}]
set_property PACKAGE_PIN V19 [get_ports {led[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[3]}]



# BUILD and Program SPeed 
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 33 [current_design]
set_property CONFIG_MODE SPIx4 [current_design]
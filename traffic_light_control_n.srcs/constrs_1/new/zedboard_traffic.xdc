## ================= CLOCK =================
set_property PACKAGE_PIN Y9 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name sys_clk_pin [get_ports clk]

## ================= RESET (Button) =================
set_property PACKAGE_PIN P16 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports rst_n]

## ================= NS LIGHT (LEDs) =================
set_property PACKAGE_PIN U16 [get_ports {ns_light[0]}]  ;# LED0
set_property IOSTANDARD LVCMOS33 [get_ports {ns_light[0]}]

set_property PACKAGE_PIN E19 [get_ports {ns_light[1]}]  ;# LED1
set_property IOSTANDARD LVCMOS33 [get_ports {ns_light[1]}]

set_property PACKAGE_PIN U19 [get_ports {ns_light[2]}]  ;# LED2
set_property IOSTANDARD LVCMOS33 [get_ports {ns_light[2]}]

## ================= EW LIGHT (LEDs) =================
set_property PACKAGE_PIN V19 [get_ports {ew_light[0]}]  ;# LED3
set_property IOSTANDARD LVCMOS33 [get_ports {ew_light[0]}]

set_property PACKAGE_PIN W18 [get_ports {ew_light[1]}]  ;# LED4
set_property IOSTANDARD LVCMOS33 [get_ports {ew_light[1]}]

set_property PACKAGE_PIN U15 [get_ports {ew_light[2]}]  ;# LED5
set_property IOSTANDARD LVCMOS33 [get_ports {ew_light[2]}]
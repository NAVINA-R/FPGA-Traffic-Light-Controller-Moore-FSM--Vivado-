`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.04.2026 11:03:46
// Design Name: 
// Module Name: tb_traffic_light_controller
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_traffic_light_controller;

    reg clk = 0;
    reg rst_n = 0;
    wire [2:0] ns_light;
    wire [2:0] ew_light;

    // ? Instantiate with SIM_MODE = 1
    traffic_light_controller #(
        .SIM_MODE(1)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // Clock generation (100 MHz)
    always #5 clk = ~clk;

    initial begin
        $dumpfile("traffic_light.vcd");
        $dumpvars(0, tb_traffic_light_controller);

        // Apply reset
        repeat(10) @(posedge clk);
        rst_n = 1;

        // Run simulation long enough to see transitions
        #1000;

        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time=%0t | NS=%b | EW=%b", $time, ns_light, ew_light);
    end

endmodule
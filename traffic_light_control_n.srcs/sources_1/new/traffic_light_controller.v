`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.04.2026 11:02:44
// Design Name: 
// Module Name: traffic_light_controller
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

`timescale 1ns / 1ps

module traffic_light_controller #(
    parameter SIM_MODE = 1   // ? 1 = simulation, 0 = FPGA
)(
    input  wire clk,
    input  wire rst_n,
    output reg  [2:0] ns_light,
    output reg  [2:0] ew_light
);

    // Light encoding
    localparam RED    = 3'b100;
    localparam YELLOW = 3'b010;
    localparam GREEN  = 3'b001;

    // FSM states
    localparam S0 = 2'b00; // NS Green
    localparam S1 = 2'b01; // NS Yellow
    localparam S2 = 2'b10; // EW Green
    localparam S3 = 2'b11; // EW Yellow

    // Clock frequency (for FPGA)
    localparam CLK_FREQ = 100_000_000;

    // ? Dynamic timing based on mode
    localparam GREEN_COUNT  = (SIM_MODE) ? 20 : (CLK_FREQ * 30 - 1);
    localparam YELLOW_COUNT = (SIM_MODE) ? 10 : (CLK_FREQ * 5  - 1);

    reg [1:0] state, next_state;
    reg [31:0] timer;
    reg timer_done;

    // Timer
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            timer <= 0;
        else if (timer_done)
            timer <= 0;
        else
            timer <= timer + 1;
    end

    // Timer done logic
    always @(*) begin
        timer_done = 0;
        case (state)
            S0, S2: timer_done = (timer == GREEN_COUNT);
            S1, S3: timer_done = (timer == YELLOW_COUNT);
        endcase
    end

    // State register
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            state <= S0;
        else
            state <= next_state;
    end

    // Next state logic
    always @(*) begin
        next_state = state;
        case (state)
            S0: if (timer_done) next_state = S1;
            S1: if (timer_done) next_state = S2;
            S2: if (timer_done) next_state = S3;
            S3: if (timer_done) next_state = S0;
        endcase
    end

    // Output logic (Moore FSM)
    always @(*) begin
        ns_light = RED;
        ew_light = RED;

        case (state)
            S0: begin ns_light = GREEN;  ew_light = RED;    end
            S1: begin ns_light = YELLOW; ew_light = RED;    end
            S2: begin ns_light = RED;    ew_light = GREEN;  end
            S3: begin ns_light = RED;    ew_light = YELLOW; end
        endcase
    end

endmodule

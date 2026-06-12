`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Gaiaochos
// Engineer: Zacck Osiemo
// 
// Create Date: 06/08/2026 11:51:09 PM Flight 048 FRA -> DXB
// Design Name: 
// Module Name: top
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


module top(
    input wire logic clk,
    input wire btn_0, 
    input wire btn_1, 
    input wire btn_ctrl,
    output logic [3:0]led
    );
   
   logic sig_ctrl, sig_0, sig_1; 
   
   // Define FSM states
   enum {IDLE, INIT, SET_TIME, COUNTDOWN, DONE} state, state_next; 
     
   localparam DEF_TIME = 4'b1000; 
   localparam FLASH_TIME = 2;
   localparam FLASH_BIT = 23;
   logic [$clog2(FLASH_TIME + 1) - 1:0] cnt_flash;
    
    //Combinational logic for state transition
    always_comb begin
        case(state)
            IDLE:       state_next =  (sig_ctrl) ? INIT : IDLE;
            INIT:       state_next = SET_TIME; 
            SET_TIME:   state_next = (sig_ctrl) ? COUNTDOWN : SET_TIME; 
            COUNTDOWN:   state_next = (led == 0) ? DONE : COUNTDOWN;
            DONE:       state_next = (cnt_flash == 0) ? IDLE : DONE;
            default     state_next = IDLE;
        endcase
    end
    
    
    // Clock DIVIDER 
    localparam DIV_BY = 27'd100_000_000;
    logic stb;
    logic[$clog2(DIV_BY)-1:0] cnt_stb;
    always_ff @(posedge clk) begin 
        if(cnt_stb !=DIV_BY - 1) begin 
            stb <= 0;
            cnt_stb <= cnt_stb + 1;
        end else begin
            stb <= 1;
            cnt_stb <= 0;
        end 
    end
    
    // sequential logic to maintain what state we are in 
    always_ff @(posedge clk) state <= state_next;
    
 
    always_ff @(posedge clk) begin
        case(state)
            INIT: begin
                led <= DEF_TIME; 
                cnt_flash <= FLASH_TIME;
            end
            SET_TIME: begin
                if(sig_0) led <= {led[2:0], 1'b0};
                else if (sig_1) led <= {led[2:0], 1'b1};
            end
            COUNTDOWN:  if(stb) led <= led - 1; 
            DONE: begin
                led <= {4{cnt_stb[FLASH_BIT]}};
                if(stb) cnt_flash <= cnt_flash - 1;
            end
         endcase 
    end 
   
   
    // debounce buttons 
    debounce db_ctrl (.clk, .in(btn_ctrl), .out(), .on_up(sig_ctrl));
    debounce db_0   (.clk, .in(btn_0), .out(), .on_up(sig_0));
    debounce db_1   (.clk, .in(btn_1), .out(), .on_up(sig_1));
    
    
endmodule

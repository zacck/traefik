`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Gaiaochos
// Engineer: Zacck Osiemo
// 
// Create Date: 06/09/2026 08:07:39 AM EK770 DXB - CPT
// Design Name: 
// Module Name: debounce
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


module debounce(
    input wire logic clk, 
    input wire logic in,
    output      logic out, 
    output logic on_up
    );
    
    logic sync_0, sync_1;
    always_ff @(posedge clk) sync_0 <= in; 
    always_ff @(posedge clk) sync_1 <= sync_0; 
    
    logic [19:0] cnt; 
    logic idle, max; 
    
    always_comb begin
        idle = (out == sync_1);
        max = &cnt;
        on_up = ~idle & max & out;
    end
    
    always_ff @(posedge clk) begin 
        if(idle) begin
            cnt <= 0; 
        end else begin 
            cnt <= cnt + 1; 
            if(max) out <= ~out;
        end 
    end
    
endmodule

//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.12.2026 18:42:57
// Design Name: 
// Module Name: gated_and_ctrl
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


module swynex_specify_logic(
    input  wire reset,     
    input  wire enable,    
    input  wire input_a,   
    input  wire input_b,   
    output wire expected_output      
);
    assign expected_output = (~reset) & enable & input_a & input_b;
endmodule

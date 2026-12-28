`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.12.2026 18:33:35
// Design Name: 
// Module Name: tb_gated_and_ctrl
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



module swynex_specify_logic_tb;
   reg  reset;
    reg  enable;
    reg  input_a;
    reg  input_b;
    wire expected_output;

    integer pass_c = 0;
    integer fail_c = 0;

    swynex_specify_logic dut (
        .reset   (reset),
        .enable  (enable),
        .input_a (input_a),
        .input_b (input_b),
        .expected_output   (expected_output)
    );

    task check_vec;
        input [7:0]  id_char;
        input        r, e, a, b, exp;
        begin
            reset   = r;
            enable  = e;
            input_a = a;
            input_b = b;
            #1;
            if (expected_output === exp) begin
                pass_c = pass_c + 1;
                $display("PASS T%02d: rst=%b en=%b a=%b b=%b -> out=%b (exp=%b)",
                         id_char, r, e, a, b, expected_output, exp);
            end else begin
                fail_c = fail_c + 1;
                $display("FAIL T%02d: rst=%b en=%b a=%b b=%b -> out=%b (exp=%b)",
                         id_char, r, e, a, b, expected_output, exp);
            end
        end
    endtask

    initial begin
        check_vec(1,  0, 0, 0, 0, 0);
        check_vec(2,  0, 0, 0, 1, 0);
        check_vec(3,  0, 0, 1, 0, 0);
        check_vec(4,  0, 0, 1, 1, 0);
        check_vec(5,  0, 1, 0, 0, 0);
        check_vec(6,  0, 1, 0, 1, 0);
        check_vec(7,  0, 1, 1, 0, 0);
        check_vec(8,  0, 1, 1, 1, 1);
        check_vec(9,  1, 0, 0, 0, 0);
        check_vec(10, 1, 0, 0, 1, 0);
        check_vec(11, 1, 0, 1, 0, 0);
        check_vec(12, 1, 0, 1, 1, 0);
        check_vec(13, 1, 1, 0, 0, 0);
        check_vec(14, 1, 1, 0, 1, 0);
        check_vec(15, 1, 1, 1, 0, 0);
        check_vec(16, 1, 1, 1, 1, 0);

        reset = 1'b0; enable = 1'b1; input_a = 1'bx; input_b = 1'b1;
        #1;
        $display("INFO X-CHECK: rst=%b en=%b a=%b b=%b -> out=%b",
                 reset, enable, input_a, input_b, expected_output);

        $display("SUMMARY: PASS=%0d FAIL=%0d", pass_c, fail_c);
        $finish;
    end
endmodule

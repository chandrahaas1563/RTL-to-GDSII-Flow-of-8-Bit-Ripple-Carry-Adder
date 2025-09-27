`timescale 1 ns / 10 ps

module full_adder (a, b, cin, sum, cout);
    input a, b, cin;
    output sum, cout;

    wire xor1_out;
    wire and1_out, and2_out, and3_out;

    // Structural implementation
    xor (xor1_out, a, b);
    xor (sum, xor1_out, cin);

    and (and1_out, a, b);
    and (and2_out, b, cin);
    and (and3_out, a, cin);

    or (cout, and1_out, and2_out, and3_out);

endmodule


module rca (
    input [7:0] A,
    input [7:0] B,
    input Cin,
    input clk,
    input rst,
    output reg [7:0] Sum,
    output reg Cout
);

    wire [7:0] sum_temp;
    wire [7:0] c_temp;

    // Combinational full adder instances
    full_adder fa0 (A[0], B[0], Cin,       sum_temp[0], c_temp[0]);
    full_adder fa1 (A[1], B[1], c_temp[0], sum_temp[1], c_temp[1]);
    full_adder fa2 (A[2], B[2], c_temp[1], sum_temp[2], c_temp[2]);
    full_adder fa3 (A[3], B[3], c_temp[2], sum_temp[3], c_temp[3]);
    full_adder fa4 (A[4], B[4], c_temp[3], sum_temp[4], c_temp[4]);
    full_adder fa5 (A[5], B[5], c_temp[4], sum_temp[5], c_temp[5]);
    full_adder fa6 (A[6], B[6], c_temp[5], sum_temp[6], c_temp[6]);
    full_adder fa7 (A[7], B[7], c_temp[6], sum_temp[7], c_temp[7]);

    // Single clocked process with reset
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            Sum  <= 8'b0;
            Cout <= 1'b0;
        end else begin
            Sum  <= sum_temp;
            Cout <= c_temp[7];
        end
    end

endmodule


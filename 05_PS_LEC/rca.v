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
    input [7:0] A_pad,
    input [7:0] B_pad,
    input Cin_pad,
    input clk_pad,
    input rst_pad,
    output reg [7:0] Sum_pad,
    output reg Cout_pad  
);

// Internal wires driven by pc3d01 instances (buffers or pads)
    wire [7:0] A;
    wire [7:0] B;
    wire       Cin;
    wire       clk;
    wire       rst;

    // Internal registers for sum and carry-out
    reg  [7:0] Sum;
    reg       Cout;

	pc3d01 pc3d01_1(.PAD(clk_pad), .CIN(clk_int));
	pc3c01 pc3c01_1(.CCLK(clk_int), .CP(clk));
	// Instantiate pc3d01 modules for inputs (unique instance names)	
	
	pc3d01 pc3d01_2(.PAD(rst_pad), .CIN(rst));
	pc3d01 pc3d01_3(.PAD(Cin_pad), .CIN(Cin));

	pc3d01 pc3d01_4(.PAD(A_pad[7]), .CIN(A[7]));
	pc3d01 pc3d01_5(.PAD(A_pad[6]), .CIN(A[6]));
	pc3d01 pc3d01_6(.PAD(A_pad[5]), .CIN(A[5]));
	pc3d01 pc3d01_7(.PAD(A_pad[4]), .CIN(A[4]));
	pc3d01 pc3d01_8(.PAD(A_pad[3]), .CIN(A[3]));
	pc3d01 pc3d01_9(.PAD(A_pad[2]), .CIN(A[2]));
	pc3d01 pc3d01_10(.PAD(A_pad[1]), .CIN(A[1]));
	pc3d01 pc3d01_11(.PAD(A_pad[0]), .CIN(A[0]));
	
	pc3d01 pc3d01_12(.PAD(B_pad[7]), .CIN(B[7]));
	pc3d01 pc3d01_13(.PAD(B_pad[6]), .CIN(B[6]));
	pc3d01 pc3d01_14(.PAD(B_pad[5]), .CIN(B[5])); 
	pc3d01 pc3d01_15(.PAD(B_pad[4]), .CIN(B[4]));
	pc3d01 pc3d01_16(.PAD(B_pad[3]), .CIN(B[3]));
	pc3d01 pc3d01_17(.PAD(B_pad[2]), .CIN(B[2]));
	pc3d01 pc3d01_18(.PAD(B_pad[1]), .CIN(B[1]));
	pc3d01 pc3d01_19(.PAD(B_pad[0]), .CIN(B[0]));

	// Instantiate pc3o05 modules for outputs (unique instance names)
	pc3o05 pc3o05_1(.I(Sum[7]), .PAD(Sum_pad[7]));
	pc3o05 pc3o05_2(.I(Sum[6]), .PAD(Sum_pad[6]));
	pc3o05 pc3o05_3(.I(Sum[5]), .PAD(Sum_pad[5]));
	pc3o05 pc3o05_4(.I(Sum[4]), .PAD(Sum_pad[4]));
	pc3o05 pc3o05_5(.I(Sum[3]), .PAD(Sum_pad[3]));
	pc3o05 pc3o05_6(.I(Sum[2]), .PAD(Sum_pad[2]));
	pc3o05 pc3o05_7(.I(Sum[1]), .PAD(Sum_pad[1]));
	pc3o05 pc3o05_8(.I(Sum[0]), .PAD(Sum_pad[0]));

	pc3o05 pc3o05_9(.I(Cout), .PAD(Cout_pad));

    // Intermediate wires for combinational sum and carry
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
            Sum <= sum_temp;
            Cout <= c_temp[7];
        end
    end

endmodule


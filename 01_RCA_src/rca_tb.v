`timescale 1 ns /10 ps

module rca_tb;

    // Inputs
    reg clk;
    reg rst;
    reg [7:0] A, B;
    reg Cin;

    // Outputs
    wire [7:0] Sum;
    wire Cout;

    // Instantiate the DUT
    rca uut (
        .clk(clk),
        .rst(rst),
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    // Clock generation (100 MHz → 10 ns period)
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        // Initialize inputs
        rst = 0; A = 8'h00; B = 8'h00; Cin = 0;
        #10;
        rst = 1;

        $display("Time\tclk\trst\tA\tB\tCin\t|\tSum\tCout");
        $display("---------------------------------------------------------------------");

        $monitor("%0t\t%b\t%b\t%h\t%h\t%b\t|\t%h\t%b", 
                 $time, clk, rst, A, B, Cin, Sum, Cout);

        // Test cases
        A = 8'h01; B = 8'h01; Cin = 0; #10;
        A = 8'h55; B = 8'hAA; Cin = 0; #10;
        A = 8'hFF; B = 8'h01; Cin = 0; #10;
        A = 8'hFF; B = 8'hFF; Cin = 1; #10;
        A = 8'h3C; B = 8'hC3; Cin = 0; #10;

        // Apply reset in middle of simulation
        rst = 0; #10;
        rst = 1; #10;

        A = 8'h0F; B = 8'hF0; Cin = 1; #10;

        $finish;
    end

endmodule


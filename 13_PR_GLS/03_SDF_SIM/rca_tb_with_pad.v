`timescale 1 ns /10 ps

module rca_tb_with_pad;

    // Inputs
    reg clk_pad;
    reg rst_pad;
    reg [7:0] A_pad, B_pad;
    reg Cin_pad;

    // Outputs
    wire [7:0] Sum_pad;
    wire Cout_pad;

    // Instantiate the DUT
    rca uut (
        .clk_pad(clk_pad),
        .rst_pad(rst_pad),
        .A_pad(A_pad),
        .B_pad(B_pad),
        .Cin_pad(Cin_pad),
        .Sum_pad(Sum_pad),
        .Cout_pad(Cout_pad)
    );

    // Clock generation (100 MHz → 10 ns period)
    initial clk_pad  = 0;
    always #5 clk_pad = ~clk_pad;

    initial begin
        // Initialize inputs
        rst_pad = 0; A_pad = 8'h00; B_pad = 8'h00; Cin_pad = 0;
        #10;
        rst_pad = 1;

        $display("Time\tclk_pad\trst_pad\tA_pad\tB_pad\tCin_pad\t|\tSum_pad\tCout_pad");
        $display("-------------------------------------------------------------------------------");

        $monitor("%0t\t%b\t%b\t%h\t%h\t%b\t|\t%h\t%b", 
                 $time, clk_pad, rst_pad, A_pad, B_pad, Cin_pad, Sum_pad, Cout_pad);

        // Test cases
        A_pad = 8'h01; B_pad = 8'h01; Cin_pad = 0; #10;
        A_pad = 8'h55; B_pad = 8'hAA; Cin_pad = 0; #10;
        A_pad = 8'hFF; B_pad = 8'h01; Cin_pad = 0; #10;
        A_pad = 8'hFF; B_pad = 8'hFF; Cin_pad = 1; #10;
        A_pad = 8'h3C; B_pad = 8'hC3; Cin_pad = 0; #10;

        // Apply reset in middle of simulation
        rst_pad = 0; #10;
        rst_pad = 1; #10;

        A_pad = 8'h0F; B_pad = 8'hF0; Cin_pad = 1; #10;

        $finish;
    end


	initial 
	begin 
	$sdf_annotate("/opt/chandrahaas/TEST/11_ROUTING/Routing/rca_postRoute_with_pad_delay.sdf",rca_tb_with_pad.uut,,"sdf.log","MAXIMUM"); 
	end 

endmodule



//input ports
add mapped point A_pad[7] A_pad[7] -type PI PI
add mapped point A_pad[6] A_pad[6] -type PI PI
add mapped point A_pad[5] A_pad[5] -type PI PI
add mapped point A_pad[4] A_pad[4] -type PI PI
add mapped point A_pad[3] A_pad[3] -type PI PI
add mapped point A_pad[2] A_pad[2] -type PI PI
add mapped point A_pad[1] A_pad[1] -type PI PI
add mapped point A_pad[0] A_pad[0] -type PI PI
add mapped point B_pad[7] B_pad[7] -type PI PI
add mapped point B_pad[6] B_pad[6] -type PI PI
add mapped point B_pad[5] B_pad[5] -type PI PI
add mapped point B_pad[4] B_pad[4] -type PI PI
add mapped point B_pad[3] B_pad[3] -type PI PI
add mapped point B_pad[2] B_pad[2] -type PI PI
add mapped point B_pad[1] B_pad[1] -type PI PI
add mapped point B_pad[0] B_pad[0] -type PI PI
add mapped point Cin_pad Cin_pad -type PI PI
add mapped point clk_pad clk_pad -type PI PI
add mapped point rst_pad rst_pad -type PI PI

//output ports
add mapped point Sum_pad[7] Sum_pad[7] -type PO PO
add mapped point Sum_pad[6] Sum_pad[6] -type PO PO
add mapped point Sum_pad[5] Sum_pad[5] -type PO PO
add mapped point Sum_pad[4] Sum_pad[4] -type PO PO
add mapped point Sum_pad[3] Sum_pad[3] -type PO PO
add mapped point Sum_pad[2] Sum_pad[2] -type PO PO
add mapped point Sum_pad[1] Sum_pad[1] -type PO PO
add mapped point Sum_pad[0] Sum_pad[0] -type PO PO
add mapped point Cout_pad Cout_pad -type PO PO

//inout ports




//Sequential Pins
add mapped point Cout/q Cout_reg/Q  -type DFF DFF
add mapped point Sum[7]/q Sum_reg[7]/Q  -type DFF DFF
add mapped point Sum[6]/q Sum_reg[6]/Q  -type DFF DFF
add mapped point Sum[5]/q Sum_reg[5]/Q  -type DFF DFF
add mapped point Sum[4]/q Sum_reg[4]/Q  -type DFF DFF
add mapped point Sum[3]/q Sum_reg[3]/Q  -type DFF DFF
add mapped point Sum[2]/q Sum_reg[2]/Q  -type DFF DFF
add mapped point Sum[1]/q Sum_reg[1]/Q  -type DFF DFF
add mapped point Sum[0]/q Sum_reg[0]/Q  -type DFF DFF



//Black Boxes



//Empty Modules as Blackboxes

`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    12:15:38 12/14/2017 
// Design Name: 
// Module Name:    vgaBitChange 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
// Date: 04/04/2020
// Author: Yue (Julien) Niu
// Description: Port from NEXYS3 to NEXYS4
//////////////////////////////////////////////////////////////////////////////////
module vga_bitchange(
	input clk,
	input bright,
	input button,
	input Sw0,
	input Sw1,
	input Sw2,
	input Sw3,
	input Sw4,
	input Sw5,
	input Sw6,
	input Sw7,
	input sw8,
	input sw9,
	input sw10,
	input sw11,
	input sw12,
	input sw13,
	input sw14,
	input sw15,
	input [9:0] hCount, vCount,
	output reg [11:0] rgb,
	output reg [15:0] score
   );
	
	parameter BLACK = 12'b0000_0000_0000;
	parameter BLUE = 12'b0011_1111_1111;
	parameter RED   = 12'b0111_0000_0000;
	parameter PURPLE = 12'b0111_0000_1111;
	//parameter BLUE = 12'b0000_0000_1111;

	wire Grid;
	wire Mole;
	
	wire Square1;
	wire Square2;
	wire Square3;
	wire Square4;
	wire Square5;
	wire Square6;
	wire Square7;
	wire Square8;
	wire Square9;
	wire Square10;
	wire Square11;
	wire Square12;
	wire Square13;
	wire Square14;
	wire Square15;
	wire Square16;
	
	
	reg reset;
	reg[9:0] MoleY;
	reg[49:0] MoleSpeed; 

	initial begin
		MoleY = 10'd320;
		score = 15'd0;
		reset = 1'b0;
	end
	
	
	always@ (*) // paint a BLUE box on a red background
     if (~bright)
		rgb = BLACK; // force black if not bright
	 else if (Mole == 1) // mole color
		rgb = RED;
	 else if (Grid == 1)
	   begin
		rgb = BLACK; // grid
        if ((Sw0 == 1))
           rgb = BLUE;
       end
	 else
		rgb = PURPLE; // background color

	
	always@ (posedge clk)
		begin
		MoleSpeed = MoleSpeed + 50'd1;
		if (MoleSpeed >= 50'd500000) //500 thousand
			begin
			MoleY = MoleY + 10'd1;
			MoleSpeed = 50'd0;
			if (MoleY == 10'd779)
				begin
				MoleY = 10'd0;
				end
			end
		end

	always@ (posedge clk)
		if ((reset == 1'b0) && (button == 1'b1) && (hCount >= 10'd144) && (hCount <= 10'd784) && (MoleY >= 10'd400) && (MoleY <= 10'd475))
			begin
			score = score + 16'd1;
			reset = 1'b1;
			end
		else if (MoleY <= 10'd20)
			begin
			reset = 1'b0;
			end

	assign Grid = (Square1 || Square2 || Square3 || Square4 || Square5 || Square6 || Square7 || Square8 || Square9 || 
					Square10 || Square11 || Square12 || Square13 || Square14 || Square15 || Square16) ? 1 : 0;
	 
	assign Square1 = (hCount > 10'd228 && hCount < 10'd343) && (vCount > 10'd40 && vCount < 10'd155);
	assign Square2 = (hCount > 10'd345 && hCount < 10'd460) && (vCount > 10'd40 && vCount < 10'd155);
	assign Square3 = (hCount > 10'd462 && hCount < 10'd577) && (vCount > 10'd40 && vCount < 10'd155);
	assign Square4 = (hCount > 10'd579 && hCount < 10'd694) && (vCount > 10'd40 && vCount < 10'd155);
	assign Square5 = (hCount > 10'd228 && hCount < 10'd343) && (vCount > 10'd157 && vCount < 10'd272);
	assign Square6 = (hCount > 10'd345 && hCount < 10'd460) && (vCount > 10'd157 && vCount < 10'd272);
	assign Square7 = (hCount > 10'd462 && hCount < 10'd577) && (vCount > 10'd157 && vCount < 10'd272);
	assign Square8 = (hCount > 10'd579 && hCount < 10'd694) && (vCount > 10'd157 && vCount < 10'd272);
	assign Square9 = (hCount > 10'd228 && hCount < 10'd343) && (vCount > 10'd274 && vCount < 10'd389);
	assign Square10 = (hCount > 10'd345 && hCount < 10'd460) && (vCount > 10'd274 && vCount < 10'd389);
	assign Square11 = (hCount > 10'd462 && hCount < 10'd577) && (vCount > 10'd274 && vCount < 10'd389);
	assign Square12 = (hCount > 10'd579 && hCount < 10'd694) && (vCount > 10'd274 && vCount < 10'd389);
	assign Square13 = (hCount > 10'd228 && hCount < 10'd343) && (vCount > 10'd391 && vCount < 10'd506);
	assign Square14 = (hCount > 10'd345 && hCount < 10'd460) && (vCount > 10'd391 && vCount < 10'd506);
	assign Square15 = (hCount > 10'd462 && hCount < 10'd577) && (vCount > 10'd391 && vCount < 10'd506);
	assign Square16 = (hCount > 10'd579 && hCount < 10'd694) && (vCount > 10'd391 && vCount < 10'd506);

	assign Mole = ((hCount >= 10'd340) && (hCount < 10'd380)) &&
				   ((vCount >= MoleY) && (vCount <= MoleY + 10'd40)) ? 1 : 0;
	
endmodule

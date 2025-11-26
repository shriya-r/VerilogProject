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
	input SW0,
	input SW1,
	input SW2,
	input SW3,
	input SW4,
	input SW5,
	input SW6,
	input SW7,
	input SW8,
	input SW9,
	input SW10,
	input SW11,
	input SW12,
	input SW13,
	input SW14,
	input SW15,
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
	
	reg[1:0] PickSquare;
	reg[4:0] Selected;
	reg[4:0] MoleSquare;
	
	reg reset;
	reg[9:0] MoleY;
	reg[9:0] MoleX;
	reg[49:0] MoleSpeed; 

	initial begin
		score = 15'd0;
		reset = 1'b0;
		PickSquare = 1;
	end
	
	
	always@ (*) // paint a BLUE box on a red background
     if (~bright)
		rgb = BLACK; // force black if not bright
	 else if (Mole == 1) // mole color
		rgb = RED;
	 else if (Grid == 1)
	   begin
		rgb = BLACK; // grid
        if (SW0 && Square1 && !SW1 && !SW2 && !SW3 && !SW4 && !SW5 && !SW6 && !SW7 && !SW8 && !SW9 && !SW10 && !SW11 && !SW12 && !SW13 && !SW14 && !SW15)
           begin
		   rgb = BLUE;
		   Selected = 5'd1;
		   end
		else if (SW1 && Square2 && !SW0 && !SW2 && !SW3 && !SW4 && !SW5 && !SW6 && !SW7 && !SW8 && !SW9 && !SW10 && !SW11 && !SW12 && !SW13 && !SW14 && !SW15)
           begin
		   rgb = BLUE;
		   Selected = 5'd2;
		   end
		else if (SW2 && Square3 && !SW0 && !SW1 && !SW3 && !SW4 && !SW5 && !SW6 && !SW7 && !SW8 && !SW9 && !SW10 && !SW11 && !SW12 && !SW13 && !SW14 && !SW15)
           begin
		   rgb = BLUE;
		   Selected = 5'd3;
		   end
		else if (SW3 && Square4 && !SW0 && !SW1 && !SW2 && !SW4 && !SW5 && !SW6 && !SW7 && !SW8 && !SW9 && !SW10 && !SW11 && !SW12 && !SW13 && !SW14 && !SW15)
           begin
		   rgb = BLUE;
		   Selected = 5'd4;
		   end
		else if (SW4 && Square5 && !SW0 && !SW1 && !SW2 && !SW3 && !SW5 && !SW6 && !SW7 && !SW8 && !SW9 && !SW10 && !SW11 && !SW12 && !SW13 && !SW14 && !SW15)
           begin
		   rgb = BLUE;
		   Selected = 5'd5;
		   end
		else if (SW5 && Square6 && !SW0 && !SW1 && !SW2 && !SW3 && !SW4 && !SW6 && !SW7 && !SW8 && !SW9 && !SW10 && !SW11 && !SW12 && !SW13 && !SW14 && !SW15)
           begin
		   rgb = BLUE;
		   Selected = 5'd6;
		   end
		else if (SW6 && Square7 && !SW0 && !SW1 && !SW2 && !SW3 && !SW4 && !SW5 && !SW7 && !SW8 && !SW9 && !SW10 && !SW11 && !SW12 && !SW13 && !SW14 && !SW15)
           begin
		   rgb = BLUE;
		   Selected = 5'd7;
		   end
		else if (SW7 && Square8 && !SW0 && !SW1 && !SW2 && !SW3 && !SW4 && !SW5 && !SW6 && !SW8 && !SW9 && !SW10 && !SW11 && !SW12 && !SW13 && !SW14 && !SW15)
           begin
		   rgb = BLUE;
		   Selected = 5'd8;
		   end
		else if (SW8 && Square9 && !SW0 && !SW1 && !SW2 && !SW3 && !SW4 && !SW5 && !SW6 && !SW7 && !SW9 && !SW10 && !SW11 && !SW12 && !SW13 && !SW14 && !SW15)
           begin
		   rgb = BLUE;
		   Selected = 5'd9;
		   end
		else if (SW9 && Square10 && !SW0 && !SW1 && !SW2 && !SW3 && !SW4 && !SW5 && !SW6 && !SW7 && !SW8 && !SW10 && !SW11 && !SW12 && !SW13 && !SW14 && !SW15)
           begin
		   rgb = BLUE;
		   Selected = 5'd10;
		   end
		else if (SW10 && Square11 && !SW0 && !SW1 && !SW2 && !SW3 && !SW4 && !SW5 && !SW6 && !SW7 && !SW8 && !SW9 && !SW11 && !SW12 && !SW13 && !SW14 && !SW15)
           begin
		   rgb = BLUE;
		   Selected = 5'd11;
		   end
		else if (SW11 && Square12 && !SW0 && !SW1 && !SW2 && !SW3 && !SW4 && !SW5 && !SW6 && !SW7 && !SW8 && !SW9 && !SW10 && !SW12 && !SW13 && !SW14 && !SW15)
           begin
		   rgb = BLUE;
		   Selected = 5'd12;
		   end
		else if (SW12 && Square13 && !SW0 && !SW1 && !SW2 && !SW3 && !SW4 && !SW5 && !SW6 && !SW7 && !SW8 && !SW9 && !SW10 && !SW11 && !SW13 && !SW14 && !SW15)
           begin
		   rgb = BLUE;
		   Selected = 5'd13;
		   end
		else if (SW13 && Square14 && !SW0 && !SW1 && !SW2 && !SW3 && !SW4 && !SW5 && !SW6 && !SW7 && !SW8 && !SW9 && !SW10 && !SW11 && !SW12 && !SW14 && !SW15)
           begin
		   rgb = BLUE;
		   Selected = 5'd14;
		   end
		else if (SW14 && Square15 && !SW0 && !SW1 && !SW2 && !SW3 && !SW4 && !SW5 && !SW6 && !SW7 && !SW8 && !SW9 && !SW10 && !SW11 && !SW12 && !SW13 && !SW15)
           begin
		   rgb = BLUE;
		   Selected = 5'd15;
		   end
		else if (SW15 && Square16 && !SW0 && !SW1 && !SW2 && !SW3 && !SW4 && !SW5 && !SW6 && !SW7 && !SW8 && !SW9 && !SW10 && !SW11 && !SW12 && !SW13 && !SW14)
           begin
		   rgb = BLUE;
		   Selected = 5'd16;
		   end
		else
		   Selected = 0;
		
       end
	 else
		rgb = PURPLE; // background color

	
	always@ (posedge clk)
		begin
		if (PickSquare == 1)
			begin
			MoleSquare = $random % 16 + 1; // DEBUG: Find out what this is equal to
			case (MoleSquare)
				5'd1: {MoleX, MoleY} = {10'd278, 10'd60};
				5'd2: {MoleX, MoleY} = {10'd395, 10'd60};
				5'd3: {MoleX, MoleY} = {10'd512, 10'd60};
				5'd4: {MoleX, MoleY} = {10'd629, 10'd60};
				5'd5: {MoleX, MoleY} = {10'd278, 10'd177};
				5'd6: {MoleX, MoleY} = {10'd395, 10'd177};
				5'd7: {MoleX, MoleY} = {10'd512, 10'd177};
				5'd8: {MoleX, MoleY} = {10'd629, 10'd177};
				5'd9: {MoleX, MoleY} = {10'd278, 10'd294};
				5'd10: {MoleX, MoleY} = {10'd395, 10'd294};
				5'd11: {MoleX, MoleY} = {10'd512, 10'd294};
				5'd12: {MoleX, MoleY} = {10'd629, 10'd294};
				5'd13: {MoleX, MoleY} = {10'd278, 10'd411};
				5'd14: {MoleX, MoleY} = {10'd395, 10'd411};
				5'd15: {MoleX, MoleY} = {10'd512, 10'd411};
				5'd16: {MoleX, MoleY} = {10'd629, 10'd411};
				default: {MoleX, MoleY} = {10'd395, 10'd294};
			endcase
			end
		end

	always@ (posedge clk)
		if ((reset == 1'b0) && (MoleSquare == Selected)) // DEBUG: Determine whether MoleSquare == Selected will work
			begin
			score = score + 16'd1;
			reset = 1'b1;
			PickSquare = 1;
			end
		else if ((reset == 1'b0) && (MoleSquare != Selected))
			begin
			reset = 1'b1;
			score = score + 16'd5; // CHANGE THIS LATER, ONLY FOR DEBUGGING
			PickSquare = 1;
			end
		else if (Selected == 0)
			begin
			reset = 1'b0;
			PickSquare = 0;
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
	
	assign Mole = ((hCount >= MoleX) && (hCount <= MoleX + 10'd40)) &&
				   ((vCount >= MoleY) && (vCount <= MoleY + 10'd40)) ? 1 : 0;
	
endmodule

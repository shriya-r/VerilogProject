`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: EE354 Fall 2025 Final Project
// Engineer: Shriya Rajesh, Amrutha Challa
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
// Additional Comments: EE354 Fall 2025 Final Project
//
// Date: 12/03/2025
// Author: Shriya Rajesh, Amrutha Challa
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
	parameter DARKBLUE = 12'b0000_0000_1111;
	parameter PURPLE = 12'b0111_0000_1101;
	parameter PINK  = 12'b1111_0011_1100;
	parameter YELLOW  = 12'b1111_1100_0001;
	parameter LIGHT_PINK = 12'b1110_1101_1111;
	parameter WHITE = 12'b1111_1111_1111_1111;
	
	reg [31:0] timeout_counter;
	parameter TIMEOUT_VALUE = 32'd500000000;

	wire Grid;
	wire Mole;
	wire circle_pattern;
	wire start_button;
	
	wire ConfettiPink;
	wire ConfettiYellow;
	wire ConfettiPurple;
	
	reg Done;
	
	reg Win;
	
	reg game_started;
	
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
	
	reg pressed;
	reg[9:0] MoleY;
	reg[9:0] MoleX;
	reg[49:0] Confetti_speed; 
	reg[9:0] ConfettiY;
	
	reg[4:0] count_Mole;

	initial begin
		score = 16'd0;
		pressed = 1'b0;
		PickSquare = 1;
		MoleX = 286;
		MoleY = 98;
		count_Mole = 0;
		Done = 0;
		ConfettiY = 60;
		Win = 0;
		game_started = 0;
	end
	
	wire [4:0] switch_selected =
		SW0 ? 5'd1 : SW1 ? 5'd2 : SW2 ? 5'd3 : SW3 ? 5'd4 : SW4 ? 5'd5 :
		SW5 ? 5'd6 : SW6 ? 5'd7 : SW7 ? 5'd8 : SW8 ? 5'd9 : SW9 ? 5'd10 :
		SW10 ? 5'd11 : SW11 ? 5'd12 : SW12 ? 5'd13 : SW13 ? 5'd14 : SW14 ? 5'd15 :
		SW15 ? 5'd16 : 5'd0;

	always@ (*)
	begin
		if (~bright)
			rgb = BLACK; // force black if not bright
		else
		begin
			if (!game_started) // start screen logic
			begin
				if (start_button == 1)
					rgb = YELLOW;
				else
					rgb = BLACK;
			end
			
			else if (!Done) // game in progress logic
			begin
				if (Mole == 1) // mole color
					rgb = PINK;
				else if (Grid == 1)
				begin
					rgb = BLACK; // grid
					if (circle_pattern == 1)
						rgb = LIGHT_PINK;
					if (Square1 && Selected == 5'd1)
					   rgb = BLUE;
					else if (Square2 && Selected == 5'd2)
					   rgb = BLUE;
					else if (Square3 && Selected == 5'd3)
					   rgb = BLUE;
					else if (Square4 && Selected == 5'd4)
					   rgb = BLUE;
					else if (Square5 && Selected == 5'd5)
					   rgb = BLUE;
					else if (Square6 && Selected == 5'd6)
					   rgb = BLUE;
					else if (Square7 && Selected == 5'd7)
					   rgb = BLUE;
					else if (Square8 && Selected == 5'd8)
					   rgb = BLUE;
					else if (Square9 && Selected == 5'd9)
					   rgb = BLUE;
					else if (Square10 && Selected == 5'd10)
					   rgb = BLUE;
					else if (Square11 && Selected == 5'd11)
					   rgb = BLUE;
					else if (Square12 && Selected == 5'd12)
					   rgb = BLUE;
					else if (Square13 && Selected == 5'd13)
					   rgb = BLUE;
					else if (Square14 && Selected == 5'd14)
					   rgb = BLUE;
					else if (Square15 && Selected == 5'd15)
					   rgb = BLUE;
					else if (Square16 && Selected == 5'd16)
					   rgb = BLUE;
				end
				else
					rgb = PURPLE; // background color
			end
			
			else // game is done/end screen logic
			begin
				if (!Win) // losing screen
					rgb = RED;
				
				else // winning screen
				begin
					if (ConfettiPink)
						rgb = PINK;
					else if (ConfettiYellow)
						rgb = YELLOW;
					else if (ConfettiPurple)
						rgb = PURPLE;
					else
						rgb = BLACK;
				end
			end
		end
	end
	
	reg [3:0] random_num = 4'b1011;
	always @(posedge clk)
	begin
		random_num <= {random_num[2:0], random_num[3] ^ random_num[2]};
	end

	always @(posedge clk)
	begin
		Selected <= switch_selected;
		
		if (!game_started && button)
			game_started <= 1;
		
		if (PickSquare)
		begin
			MoleSquare = random_num + 1;
			case (MoleSquare)
				5'd1:  {MoleX, MoleY} = {10'd286, 10'd98};
				5'd2:  {MoleX, MoleY} = {10'd403, 10'd98};
				5'd3:  {MoleX, MoleY} = {10'd520, 10'd98};
				5'd4:  {MoleX, MoleY} = {10'd637, 10'd98};
				5'd5:  {MoleX, MoleY} = {10'd286, 10'd215};
				5'd6:  {MoleX, MoleY} = {10'd403, 10'd215};
				5'd7:  {MoleX, MoleY} = {10'd520, 10'd215};
				5'd8:  {MoleX, MoleY} = {10'd637, 10'd215};
				5'd9:  {MoleX, MoleY} = {10'd286, 10'd332};
				5'd10: {MoleX, MoleY} = {10'd403, 10'd332};
				5'd11: {MoleX, MoleY} = {10'd520, 10'd332};
				5'd12: {MoleX, MoleY} = {10'd637, 10'd332};
				5'd13: {MoleX, MoleY} = {10'd286, 10'd449};
				5'd14: {MoleX, MoleY} = {10'd403, 10'd449};
				5'd15: {MoleX, MoleY} = {10'd520, 10'd449};
				5'd16: {MoleX, MoleY} = {10'd637, 10'd449};
			endcase
			PickSquare <= 0;
			pressed <= 1;
			timeout_counter <= 0;
		end

		else if (game_started && !pressed && Selected == MoleSquare && button && !Done)
		begin
			score <= score + 1;
			count_Mole <= count_Mole + 1;
			PickSquare <= 1;
			pressed <= 1;
			timeout_counter <= 0;
		end
		else if (game_started && !pressed && Selected != MoleSquare && button && !Done && (Selected != 0))
		begin
			PickSquare <= 1;
			pressed <= 1;
			count_Mole <= count_Mole + 1;
			timeout_counter <= 0;
		end
		else if (game_started && Selected == 0)
		begin
			pressed <= 0;
		end
		if (!Done && !pressed && game_started)
		begin
			if (timeout_counter >= TIMEOUT_VALUE)
			begin
				count_Mole <= count_Mole + 1;
				PickSquare <= 1;
				pressed <= 1;
				timeout_counter <= 0;
			end
			else
				timeout_counter <= timeout_counter + 1;
		end
		
		// game end result logic
		if (count_Mole == 25)
		begin
			Done <= 1;
			if (score >= 20)
			Win <= 1;
			begin
				Confetti_speed = Confetti_speed + 50'd1;
				if (Confetti_speed >= 50'd500000)
				begin
					ConfettiY = ConfettiY + 10'd1;
					Confetti_speed = 50'd0;
					if (ConfettiY == 10'd779)
					begin
						ConfettiY = 10'd0;
					end
				end
			end
		end
		
		// game reset logic
		if (game_started && Done && button && !pressed)
		begin
			Done <= 0;
			score <= 0;
			count_Mole <= 0;
			Win <= 0;
		end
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
	
	assign Mole = ((hCount >= (MoleX - 10'd35)) && (hCount <= (MoleX + 10'd35))) && ((vCount >= (MoleY - 10'd35)) && (vCount <= (MoleY + 10'd35))) ? 1 : 0;
	
	assign start_button = ((hCount >= 10'd406) && (hCount <= 10'd516)) && ((vCount >= 10'd218) && (vCount <= 10'd328)) ? 1 : 0;
	
	assign ConfettiPink = (((hCount >= 10'd228) && (hCount <= 10'd238)) || ((hCount >= 10'd348) && (hCount <= 10'd358)) ||
				   ((hCount >= 10'd478) && (hCount <= 10'd488)) || ((hCount >= 10'd598) && (hCount <= 10'd608))) &&
				   (((vCount >= ConfettiY) && (vCount <= ConfettiY + 10'd20)) || ((vCount >= ConfettiY + 10'd100) && (vCount<= ConfettiY + 10'd120)) ||
				   ((vCount >= ConfettiY + 10'd200) && (vCount <= ConfettiY + 10'd220)) ||
				   ((vCount >= ConfettiY + 10'd300) && (vCount <= ConfettiY + 10'd320))) ? 1 : 0;
	
	assign ConfettiYellow = (((hCount >= 10'd268) && (hCount <= 10'd278)) || ((hCount >= 10'd388) && (hCount <= 10'd398)) ||
				   ((hCount >= 10'd518) && (hCount <= 10'd528)) || ((hCount >= 10'd638) && (hCount <= 10'd648))) &&
				   (((vCount >= ConfettiY) && (vCount <= ConfettiY + 10'd20)) || ((vCount >= ConfettiY + 10'd100) && (vCount<= ConfettiY + 10'd120)) ||
				   ((vCount >= ConfettiY + 10'd200) && (vCount <= ConfettiY + 10'd220)) ||
				   ((vCount >= ConfettiY + 10'd300) && (vCount <= ConfettiY + 10'd320))) ? 1 : 0;
	
	assign ConfettiPurple = (((hCount >= 10'd308) && (hCount <= 10'd318)) || ((hCount >= 10'd428) && (hCount <= 10'd438)) ||
				   ((hCount >= 10'd558) && (hCount <= 10'd568)) || ((hCount >= 10'd678) && (hCount <= 10'd688))) &&
				   (((vCount >= ConfettiY) && (vCount <= ConfettiY + 10'd20)) || ((vCount >= ConfettiY + 10'd100) && (vCount<= ConfettiY + 10'd120)) ||
				   ((vCount >= ConfettiY + 10'd200) && (vCount <= ConfettiY + 10'd220)) ||
				   ((vCount >= ConfettiY + 10'd300) && (vCount <= ConfettiY + 10'd320))) ? 1 : 0;
	
	assign circle_pattern = ((hCount - 10'd175)*(hCount - 10'd175) + (vCount - 10'd257)*(vCount - 10'd257) < 10'd3249) ? 1 : 0;
	
endmodule

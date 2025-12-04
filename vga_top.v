`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: EE354 Fall 2025 Final Project
// Engineer: Shriya Rajesh, Amrutha Challa
// 
// Create Date:    12:18:00 12/14/2017 
// Design Name: 
// Module Name:    vga_top 
//
// Date: 12/03/2025
// Author: Arda Caliskan
// Description: Port from NEXYS4 to A7
//////////////////////////////////////////////////////////////////////////////////
module vga_top(
	input ClkPort,
	input BtnC,
	input BtnU,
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
	
	
	//VGA signal
	output hSync, vSync,
	output [3:0] vgaR, vgaG, vgaB,
	
	//SSG signal 
	output An0, An1, An2, An3, An4, An5, An6, An7,
	output Ca, Cb, Cc, Cd, Ce, Cf, Cg, Dp,
	
	output QuadSpiFlashCS
	);
	
	wire bright;
	wire[9:0] hc, vc;
	wire[15:0] score;
	wire [6:0] ssdOut;
	wire [3:0] anode;
	wire [11:0] rgb;
	display_controller dc(.clk(ClkPort), .hSync(hSync), .vSync(vSync), .bright(bright), .hCount(hc), .vCount(vc));
	vga_bitchange vbc(.clk(ClkPort), .bright(bright), .button(BtnU), .SW1(Sw1), .SW2(Sw2), .SW3(Sw3), .SW4(Sw4), 
	.SW5(Sw5), .SW6(Sw6), .SW7(Sw7), .SW8(sw8), .SW9(sw9), .SW10(sw10), .SW11(sw11), .SW12(sw12), .SW13(sw13), .SW14(sw14), 
	.SW15(sw15), .SW0(Sw0), .hCount(hc), .vCount(vc), .rgb(rgb), .score(score));
	counter cnt(.clk(ClkPort), .displayNumber(score), .anode(anode), .ssdOut(ssdOut));
	
	assign Dp = 1;
	assign {Ca, Cb, Cc, Cd, Ce, Cf, Cg} = ssdOut[6 : 0];
    assign {An7, An6, An5, An4, An3, An2, An1, An0} = {4'b1111, anode};

	
	assign vgaR = rgb[11 : 8];
	assign vgaG = rgb[7  : 4];
	assign vgaB = rgb[3  : 0];
	
	// disable memory port
	assign {QuadSpiFlashCS} = 1'b1;

endmodule


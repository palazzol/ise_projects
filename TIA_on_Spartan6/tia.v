
// Atari TIA
// Running on a Xylo-LM board from knjn.com

module TIA
(
// These are not part of the original TIA
input OSC_XYLO,	// 12/24/48 Mhz Oscillator	
input OSC_VAR,		// Variable Oscillator
input OSC_2CB,		// 7.159 Mhz Oscillator
output [7:0] LED,
output [1:0] DEBUG,
output DEBUGX,

input XTAL,
//input nCS0,				
//input nCS1,
//input CS2,
//input nCS3,
//input [5:0] ADDRESS,
//input [5:0] I,
//input R_nW,
output SYNC,
//output RDY,
//output THETA0,
//output THETA2,
output nBLK,
output [2:0] LUM,
output COLOR
//output [1:0] AUD,
//inout [7:0] DATA,
);

// Instantiate the DCM clock divider
// This converts the 2*cb clock
// to a 56*cb clock

wire mhz200;

/*
clkgen dcm_sp1 (
    .CLKIN_IN(OSC_2CB), 
    .RST_IN(0), 
    .CLKFX_OUT(mhz200), 
    .CLKIN_IBUFG_OUT(CLKIN_IBUFG_OUT), 
    .CLK0_OUT(CLK0_OUT), 
    .LOCKED_OUT(LOCKED_OUT)
    );
*/

wire mhzim;

// this is actually *63/220
// to generate 14.318mhz from 50mhz on the mojo
mult147div55 dcm (
  .CLK_IN1(OSC_2CB),
  // Clock out ports
  .CLK_OUT1(mhzim),
  // Status and control signals
  .RESET(0), 
  .LOCKED(LOCKED_OUT)
 );

mult3div2 dcm2 (
  .CLK_IN1(mhzim),
  // Clock out ports
  .CLK_OUT1(mhz200),
  // Status and control signals
  .RESET(0), 
  .LOCKED(LOCKED_OUT2)
 );
 
// From the ~200Mhz clock, generate
// 7.159 Mhz master clock
// 3.58 Mhz clock
// phase delayed versions of 3.58 Mhz clock for color palette

wire mhz7;  // 7.159Mhz
wire [15:0] colors;
	
clkphasedelay clkphasedelay1 (
	.CLK_IN(mhz200),
	.CLK_OUT(mhz7),
	.OSC_OUT(OSC_OUT),
	.COLOR(colors),
	.DEBUG(DEBUG)
	);

wire resp0;
wire resp0_pre;
divby3 divby3(
	.CLK(mhz7),
	.OSC(OSC_OUT),
	.RESP0_pre(resp0_pre),
	.THETA0(THETA0)
	);

wire h01,h02,h02_pre,h01_pre;
hphase_gen hphase_gen1(
	.CLK(mhz7),
	.OSC(OSC_OUT),
	.H01(h01),
	.H02(h02),
	.H01_pre(h01_pre),
	.H02_pre(h02_pre)
	);

wire shb,shs,rhs,rcb,rhb,lrhb,cnt,last;
wire [5:0] hstate;
hpoly hpoly1(
	.CLK(mhz7),
	.H02_pre(h02_pre),
	.HSTATE(hstate),
	.SHB(shb),
	.SHS(shs),
	.RHS(rhs),
	.RCB(rcb),
	.RHB(rhb),
	.LRHB(lrhb),
	.CNT(cnt),
	.LAST(last)
   );
	
assign resp0 = shb && h02;
assign resp0_pre = last & h02_pre;

wire hs;
SR_flip_flop delay_hsync (
	.CLK(mhz7),
	.ENABLE(h02_pre),
	.S(shs),
	.R(rhs),
	.Q(hs)
	);

wire hblank;
SR_flip_flop delay_hblank (
	.CLK(mhz7),
	.ENABLE(h02_pre),  // TBD  - CLKP
	.S(shb),
	.R(rhb),
	.Q(hblank)
	);

wire cb_almost;
wire cb;
SR_flip_flop delay_cb (
	.CLK(mhz7),
	.ENABLE(h02_pre),
	.S(rhs),
	.R(rcb),
	.Q(cb_almost)
	);

wire col;

assign cb = cb_almost & OSC_OUT;
assign col = ((!hblank) & colors[hstate[5:3]]) | cb;

wire a01;

D_flip_flop delay_a01 (
	.CLK(mhz7),
	.ENABLE(h02_pre),
	.D(shb | lrhb),
	.Q(a01)
	);
	
wire a02;

D_flip_flop delay_a02 (
	.CLK(mhz7),
	.ENABLE(h02_pre),
	.D(rhs | cnt),
	.Q(a02)
	);

divby3test mykicadtest(
    .OSCINPUT(OSC_OUT),
    .CLK6502(DEBUGX)
	 );
	 
//assign LED[0] = hs;
//assign LED[1] = hstate[2];

//assign DEBUG[0] = ((!hblank) & OSC_OUT) | cb;
//assign DEBUG[0] = mhz7;
//assign DEBUG[1] = rhs;
//assign DEBUG[2] OSC_OUT;
//assign DEBUG[3] = a02;

//assign SYNC = hs ? 1'b0 : 1'bz;
//assign nBLK = hblank ? 1'b0 : 1'bz;
assign LED[2] = hs ? 1'b0 : 1'bz;
assign LED[3] = hblank ? 1'b0 : 1'bz;

assign LUM[0] = (hblank | hstate[0] | h01) ? 1'b0 : 1'bz;
assign LUM[1] = (hblank | hstate[1] | h02) ? 1'b0 : 1'bz;
assign LUM[2] = (hblank | hstate[2]) ? 1'b0 : 1'bz;
assign LUM[2:0] = hblank ? 3'b000 : 3'bzzz;
assign COLOR = col ? 1'b0 : 1'bz;
//assign COLOR = 1'bz;

//assign DEBUG[0] = OSC_2CB; 
//assign DEBUG[1] = OSC_OUT; 
assign LED[0] = mhz7; 
assign LED[1] = OSC_OUT; 

assign LED[4] = 0;
assign LED[5] = 0;
assign LED[6] = 0;
assign LED[7] = 0;

endmodule
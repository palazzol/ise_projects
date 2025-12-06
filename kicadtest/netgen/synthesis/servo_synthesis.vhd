--------------------------------------------------------------------------------
-- Copyright (c) 1995-2013 Xilinx, Inc.  All rights reserved.
--------------------------------------------------------------------------------
--   ____  ____
--  /   /\/   /
-- /___/  \  /    Vendor: Xilinx
-- \   \   \/     Version: P.20131013
--  \   \         Application: netgen
--  /   /         Filename: servo_synthesis.vhd
-- /___/   /\     Timestamp: Tue Aug 31 09:05:15 2021
-- \   \  /  \ 
--  \___\/\___\
--             
-- Command	: -intstyle ise -ar Structure -tm servo -w -dir netgen/synthesis -ofmt vhdl -sim servo.ngc servo_synthesis.vhd 
-- Device	: xc6slx9-3-tqg144
-- Input file	: servo.ngc
-- Output file	: /home/ise/ise_projects/kicadtest/netgen/synthesis/servo_synthesis.vhd
-- # of Entities	: 2
-- Design Name	: servo
-- Xilinx	: /opt/Xilinx/14.7/ISE_DS/ISE/
--             
-- Purpose:    
--     This VHDL netlist is a verification model and uses simulation 
--     primitives which may not represent the true implementation of the 
--     device, however the netlist is functionally correct and should not 
--     be modified. This file cannot be synthesized and should only be used 
--     with supported simulation tools.
--             
-- Reference:  
--     Command Line Tools User Guide, Chapter 23
--     Synthesis and Simulation Design Guide, Chapter 6
--             
--------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
use UNISIM.VPKG.ALL;

entity divby3test_divby3test is
  port (
    OSCINPUT : in STD_LOGIC := 'X'; 
    CLK6502 : out STD_LOGIC 
  );
end divby3test_divby3test;

architecture Structure of divby3test_divby3test is
  signal net_7 : STD_LOGIC; 
  signal net_9 : STD_LOGIC; 
  signal net_8 : STD_LOGIC; 
  signal net_3 : STD_LOGIC; 
  signal net_4 : STD_LOGIC; 
  signal net_6 : STD_LOGIC; 
  signal net_2 : STD_LOGIC; 
  signal net_5 : STD_LOGIC; 
begin
  U9_Y1 : LUT2
    generic map(
      INIT => X"1"
    )
    port map (
      I0 => net_7,
      I1 => net_2,
      O => CLK6502
    );
  U14_Y1 : LUT2
    generic map(
      INIT => X"1"
    )
    port map (
      I0 => net_4,
      I1 => net_7,
      O => net_5
    );
  U7_Y1 : LUT3
    generic map(
      INIT => X"54"
    )
    port map (
      I0 => net_8,
      I1 => OSCINPUT,
      I2 => net_7,
      O => net_2
    );
  U19_Y1 : LUT3
    generic map(
      INIT => X"54"
    )
    port map (
      I0 => net_9,
      I1 => OSCINPUT,
      I2 => net_5,
      O => net_6
    );
  U13_Y1 : LUT4
    generic map(
      INIT => X"50F8"
    )
    port map (
      I0 => OSCINPUT,
      I1 => net_2,
      I2 => net_4,
      I3 => net_8,
      O => net_4
    );
  U23_Y1 : LUT3
    generic map(
      INIT => X"15"
    )
    port map (
      I0 => net_7,
      I1 => net_6,
      I2 => OSCINPUT,
      O => net_3
    );
  U8_Y1 : LUT3
    generic map(
      INIT => X"54"
    )
    port map (
      I0 => net_2,
      I1 => OSCINPUT,
      I2 => net_3,
      O => net_8
    );
  U18_Y1 : LUT3
    generic map(
      INIT => X"51"
    )
    port map (
      I0 => net_6,
      I1 => net_5,
      I2 => OSCINPUT,
      O => net_9
    );
  U22_Y1 : LUT3
    generic map(
      INIT => X"15"
    )
    port map (
      I0 => net_3,
      I1 => net_9,
      I2 => OSCINPUT,
      O => net_7
    );

end Structure;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
use UNISIM.VPKG.ALL;

entity servo is
  port (
    clk50 : in STD_LOGIC := 'X'; 
    enablea : out STD_LOGIC; 
    enableb : out STD_LOGIC; 
    enablec : out STD_LOGIC; 
    debug : out STD_LOGIC_VECTOR ( 7 downto 0 ); 
    led : out STD_LOGIC_VECTOR ( 7 downto 0 ) 
  );
end servo;

architecture Structure of servo is
  component divby3test_divby3test
    port (
      OSCINPUT : in STD_LOGIC := 'X'; 
      CLK6502 : out STD_LOGIC 
    );
  end component;
  signal clk50_BUFGP_10 : STD_LOGIC; 
  signal debug_0_OBUF_11 : STD_LOGIC; 
  signal debug_1_OBUF_12 : STD_LOGIC; 
  signal debug_3_OBUF_13 : STD_LOGIC; 
  signal enablec_OBUF_14 : STD_LOGIC; 
  signal led_0_OBUF_15 : STD_LOGIC; 
  signal clkgen_clk1_track_0_dpot_45 : STD_LOGIC; 
  signal clkgen_r_reg_0_rstpot_46 : STD_LOGIC; 
  signal clkgen_GND_2_o_GND_2_o_equal_2_o_4_1_rstpot_47 : STD_LOGIC; 
  signal clkgen_clk1_track_1_dpot_48 : STD_LOGIC; 
  signal clkgen_clk1_track_2_dpot_49 : STD_LOGIC; 
  signal clkgen_clk1_track_3_dpot_50 : STD_LOGIC; 
  signal clkgen_r_reg_1_rstpot_51 : STD_LOGIC; 
  signal clkgen_r_reg_2_rstpot_52 : STD_LOGIC; 
  signal clkgen_r_reg_3_rstpot_53 : STD_LOGIC; 
  signal clkgen_r_reg_4_rstpot_54 : STD_LOGIC; 
  signal clkgen_clk1_track : STD_LOGIC_VECTOR ( 3 downto 0 ); 
  signal clkgen_r_reg : STD_LOGIC_VECTOR ( 4 downto 0 ); 
begin
  XST_VCC : VCC
    port map (
      P => enablec_OBUF_14
    );
  XST_GND : GND
    port map (
      G => led_0_OBUF_15
    );
  clkgen_clk1_track_0 : FDE
    port map (
      C => clk50_BUFGP_10,
      CE => clkgen_r_reg(4),
      D => clkgen_clk1_track_0_dpot_45,
      Q => clkgen_clk1_track(0)
    );
  clkgen_clk1_track_1 : FDE
    port map (
      C => clk50_BUFGP_10,
      CE => clkgen_r_reg(4),
      D => clkgen_clk1_track_1_dpot_48,
      Q => clkgen_clk1_track(1)
    );
  clkgen_clk1_track_2 : FDE
    port map (
      C => clk50_BUFGP_10,
      CE => clkgen_r_reg(4),
      D => clkgen_clk1_track_2_dpot_49,
      Q => clkgen_clk1_track(2)
    );
  clkgen_clk1_track_3 : FDE
    port map (
      C => clk50_BUFGP_10,
      CE => clkgen_r_reg(4),
      D => clkgen_clk1_track_3_dpot_50,
      Q => clkgen_clk1_track(3)
    );
  divby3test : divby3test_divby3test
    port map (
      OSCINPUT => clkgen_clk1_track(0),
      CLK6502 => debug_3_OBUF_13
    );
  clkgen_phase1_1_1 : LUT3
    generic map(
      INIT => X"02"
    )
    port map (
      I0 => clkgen_clk1_track(1),
      I1 => clkgen_clk1_track(2),
      I2 => clkgen_clk1_track(3),
      O => debug_0_OBUF_11
    );
  debug_1_1 : LUT3
    generic map(
      INIT => X"40"
    )
    port map (
      I0 => clkgen_clk1_track(3),
      I1 => clkgen_clk1_track(1),
      I2 => clkgen_clk1_track(2),
      O => debug_1_OBUF_12
    );
  debug_7_OBUF : OBUF
    port map (
      I => led_0_OBUF_15,
      O => debug(7)
    );
  debug_6_OBUF : OBUF
    port map (
      I => led_0_OBUF_15,
      O => debug(6)
    );
  debug_5_OBUF : OBUF
    port map (
      I => led_0_OBUF_15,
      O => debug(5)
    );
  debug_4_OBUF : OBUF
    port map (
      I => led_0_OBUF_15,
      O => debug(4)
    );
  debug_3_OBUF : OBUF
    port map (
      I => debug_3_OBUF_13,
      O => debug(3)
    );
  debug_2_OBUF : OBUF
    port map (
      I => clkgen_clk1_track(0),
      O => debug(2)
    );
  debug_1_OBUF : OBUF
    port map (
      I => debug_1_OBUF_12,
      O => debug(1)
    );
  debug_0_OBUF : OBUF
    port map (
      I => debug_0_OBUF_11,
      O => debug(0)
    );
  led_7_OBUF : OBUF
    port map (
      I => led_0_OBUF_15,
      O => led(7)
    );
  led_6_OBUF : OBUF
    port map (
      I => led_0_OBUF_15,
      O => led(6)
    );
  led_5_OBUF : OBUF
    port map (
      I => led_0_OBUF_15,
      O => led(5)
    );
  led_4_OBUF : OBUF
    port map (
      I => led_0_OBUF_15,
      O => led(4)
    );
  led_3_OBUF : OBUF
    port map (
      I => led_0_OBUF_15,
      O => led(3)
    );
  led_2_OBUF : OBUF
    port map (
      I => led_0_OBUF_15,
      O => led(2)
    );
  led_1_OBUF : OBUF
    port map (
      I => led_0_OBUF_15,
      O => led(1)
    );
  led_0_OBUF : OBUF
    port map (
      I => led_0_OBUF_15,
      O => led(0)
    );
  enablea_OBUF : OBUF
    port map (
      I => enablec_OBUF_14,
      O => enablea
    );
  enableb_OBUF : OBUF
    port map (
      I => enablec_OBUF_14,
      O => enableb
    );
  enablec_OBUF : OBUF
    port map (
      I => enablec_OBUF_14,
      O => enablec
    );
  clkgen_r_reg_0 : FD
    port map (
      C => clk50_BUFGP_10,
      D => clkgen_r_reg_0_rstpot_46,
      Q => clkgen_r_reg(0)
    );
  clkgen_clk1_track_0_dpot : LUT5
    generic map(
      INIT => X"AAAAA9AA"
    )
    port map (
      I0 => clkgen_clk1_track(0),
      I1 => clkgen_r_reg(2),
      I2 => clkgen_r_reg(1),
      I3 => clkgen_r_reg(3),
      I4 => clkgen_r_reg(0),
      O => clkgen_clk1_track_0_dpot_45
    );
  clkgen_r_reg_0_rstpot : LUT5
    generic map(
      INIT => X"55515555"
    )
    port map (
      I0 => clkgen_r_reg(0),
      I1 => clkgen_r_reg(3),
      I2 => clkgen_r_reg(1),
      I3 => clkgen_r_reg(2),
      I4 => clkgen_r_reg(4),
      O => clkgen_r_reg_0_rstpot_46
    );
  clkgen_GND_2_o_GND_2_o_equal_2_o_4_1_rstpot : LUT4
    generic map(
      INIT => X"0002"
    )
    port map (
      I0 => clkgen_r_reg(3),
      I1 => clkgen_r_reg(2),
      I2 => clkgen_r_reg(1),
      I3 => clkgen_r_reg(0),
      O => clkgen_GND_2_o_GND_2_o_equal_2_o_4_1_rstpot_47
    );
  clkgen_r_reg_1 : FD
    port map (
      C => clk50_BUFGP_10,
      D => clkgen_r_reg_1_rstpot_51,
      Q => clkgen_r_reg(1)
    );
  clkgen_r_reg_2 : FD
    port map (
      C => clk50_BUFGP_10,
      D => clkgen_r_reg_2_rstpot_52,
      Q => clkgen_r_reg(2)
    );
  clkgen_r_reg_3 : FD
    port map (
      C => clk50_BUFGP_10,
      D => clkgen_r_reg_3_rstpot_53,
      Q => clkgen_r_reg(3)
    );
  clkgen_r_reg_4 : FD
    port map (
      C => clk50_BUFGP_10,
      D => clkgen_r_reg_4_rstpot_54,
      Q => clkgen_r_reg(4)
    );
  clkgen_clk1_track_1_dpot : LUT6
    generic map(
      INIT => X"AAAAAAA6AAAAAAAA"
    )
    port map (
      I0 => clkgen_clk1_track(1),
      I1 => clkgen_r_reg(3),
      I2 => clkgen_r_reg(2),
      I3 => clkgen_r_reg(1),
      I4 => clkgen_r_reg(0),
      I5 => clkgen_clk1_track(0),
      O => clkgen_clk1_track_1_dpot_48
    );
  clkgen_r_reg_1_rstpot : LUT2
    generic map(
      INIT => X"6"
    )
    port map (
      I0 => clkgen_r_reg(1),
      I1 => clkgen_r_reg(0),
      O => clkgen_r_reg_1_rstpot_51
    );
  clkgen_r_reg_2_rstpot : LUT3
    generic map(
      INIT => X"6A"
    )
    port map (
      I0 => clkgen_r_reg(2),
      I1 => clkgen_r_reg(0),
      I2 => clkgen_r_reg(1),
      O => clkgen_r_reg_2_rstpot_52
    );
  clkgen_r_reg_4_rstpot : LUT5
    generic map(
      INIT => X"6CCCCCC4"
    )
    port map (
      I0 => clkgen_r_reg(3),
      I1 => clkgen_r_reg(4),
      I2 => clkgen_r_reg(0),
      I3 => clkgen_r_reg(1),
      I4 => clkgen_r_reg(2),
      O => clkgen_r_reg_4_rstpot_54
    );
  clkgen_r_reg_3_rstpot : LUT5
    generic map(
      INIT => X"6AA86AAA"
    )
    port map (
      I0 => clkgen_r_reg(3),
      I1 => clkgen_r_reg(0),
      I2 => clkgen_r_reg(1),
      I3 => clkgen_r_reg(2),
      I4 => clkgen_r_reg(4),
      O => clkgen_r_reg_3_rstpot_53
    );
  clkgen_clk1_track_2_dpot : LUT4
    generic map(
      INIT => X"6AAA"
    )
    port map (
      I0 => clkgen_clk1_track(2),
      I1 => clkgen_clk1_track(1),
      I2 => clkgen_clk1_track(0),
      I3 => clkgen_GND_2_o_GND_2_o_equal_2_o_4_1_rstpot_47,
      O => clkgen_clk1_track_2_dpot_49
    );
  clkgen_clk1_track_3_dpot : LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
    port map (
      I0 => clkgen_clk1_track(3),
      I1 => clkgen_clk1_track(2),
      I2 => clkgen_clk1_track(1),
      I3 => clkgen_clk1_track(0),
      I4 => clkgen_GND_2_o_GND_2_o_equal_2_o_4_1_rstpot_47,
      O => clkgen_clk1_track_3_dpot_50
    );
  clk50_BUFGP : BUFGP
    port map (
      I => clk50,
      O => clk50_BUFGP_10
    );

end Structure;


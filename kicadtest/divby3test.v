(* KEEP_HIERARCHY = "TRUE" *) 
module divby3test(
    input OSCINPUT,
    output CLK6502);

    wire net_2;
    wire net_3;
    wire net_4;
    wire net_5;
    wire net_6;
    wire net_7;
    wire net_8;
    wire net_9;
    wire net_10;
    wire net_11;
    wire net_12;
    wire net_13;
    wire net_14;
    wire net_16;
    wire net_17;
    wire net_18;
    wire net_19;
    wire net_20;

    XNOR2 U18(.A(net_10), .B(net_6), .Y(net_9));
    XNOR2 U8(.A(net_2), .B(net_17), .Y(net_8));
    XNOR2 U14(.A(net_4), .B(net_7), .Y(net_5));
    XNOR2 U9(.A(net_7), .B(net_2), .Y(CLK6502));
    XNOR2 U19(.A(net_9), .B(net_19), .Y(net_6));
    XAND2 U20(.A(OSCINPUT), .B(net_9), .Y(net_13));
    XNOR2 U16(.A(OSCINPUT), .B(net_16), .Y(net_10));
    XNOR2 U6(.A(OSCINPUT), .B(net_3), .Y(net_17));
    XNOR2 U13(.A(net_14), .B(net_20), .Y(net_4));
    XNOR2 U12(.A(net_11), .B(net_4), .Y(net_14));
    XNOR2 U23(.A(net_7), .B(net_12), .Y(net_3));
    XAND2 U21(.A(net_6), .B(OSCINPUT), .Y(net_12));
    XNOR2 U7(.A(net_18), .B(net_8), .Y(net_2));
    XAND2 U11(.A(net_8), .B(OSCINPUT), .Y(net_20));
    XNOT U15(.A(net_5), .Y(net_16));
    XAND2 U10(.A(OSCINPUT), .B(net_2), .Y(net_11));
    XNOR2 U17(.A(OSCINPUT), .B(net_5), .Y(net_19));
    XNOR2 U5(.A(net_7), .B(OSCINPUT), .Y(net_18));
    XNOR2 U22(.A(net_13), .B(net_3), .Y(net_7));
endmodule

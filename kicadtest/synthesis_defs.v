module XNOR2(
    output Y,
    input A,
    input B);

    assign Y = ~(A|B);
endmodule

module XAND2(
    output Y,
    input A,
    input B);

    assign Y = A&B;
endmodule

module XNOT(
    output Y,
    input A);

    assign Y = ~A;
endmodule



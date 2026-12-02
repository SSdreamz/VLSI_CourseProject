module dff(
    input D,
    input clk,
    output reg Q
);

always @(posedge clk) begin
    Q <= D;
end

endmodule

module propagate_and_generate(
    input [3:0]A,B, 
    output [3:0]P,G);

assign P=A^B;
assign G=A&B;
endmodule

module carry(
    input [3:0]P, G, 
    input Cin,
    output [3:0]C
);

assign C[0]=G[0] | P[0]&Cin;
assign C[1]=G[1] | P[1]&G[0] | P[0]&P[1]&Cin;
assign C[2]=G[2] | P[2]&G[1] | P[2]&P[1]&G[0] | P[2]&P[1]&P[0]&Cin;
assign C[3]=G[3] | P[3]&G[2] | P[3]&P[2]&G[1] | P[3]&P[2]&P[1]&G[0] | P[3]&P[2]&P[1]&P[0]&Cin;

endmodule

module sum(
    input [3:0]P,
    input [2:0]C,
    input Cin,
    output [3:0]S
);
assign S[0]=Cin^P[0];
assign S[1]=C[0]^P[1];
assign S[2]=C[1]^P[2];
assign S[3]=C[2]^P[3];

endmodule

module cla(
    input [3:0]A, B, 
    input Cin, clk,
    output Cout,
    output [3:0]S
);

wire [3:0]regA, regB;
wire regCin;

dff dff1(.D(A[0]), .clk(clk), .Q(regA[0]));
dff dff2(.D(A[1]), .clk(clk), .Q(regA[1]));
dff dff3(.D(A[2]), .clk(clk), .Q(regA[2]));
dff dff4(.D(A[3]), .clk(clk), .Q(regA[3]));

dff dff5(.D(B[0]), .clk(clk), .Q(regB[0]));
dff dff6(.D(B[1]), .clk(clk), .Q(regB[1]));
dff dff7(.D(B[2]), .clk(clk), .Q(regB[2]));
dff dff8(.D(B[3]), .clk(clk), .Q(regB[3]));

dff dff9(.D(Cin), .clk(clk), .Q(regCin));

wire [3:0]P,G;
propagate_and_generate dut1(.A(regA), .B(regB), .P(P), .G(G));

wire [3:0]C;
carry dut2(.P(P), .G(G), .Cin(regCin), .C(C));

wire [3:0]wireS;
wire wireCout;
sum dut3(.P(P), .C(C[2:0]), .Cin(regCin), .S(wireS));
assign wireCout=C[3];

dff dff10(.D(wireS[0]), .clk(clk), .Q(S[0]));
dff dff11(.D(wireS[1]), .clk(clk), .Q(S[1]));
dff dff12(.D(wireS[2]), .clk(clk), .Q(S[2]));
dff dff13(.D(wireS[3]), .clk(clk), .Q(S[3]));
dff dff14(.D(wireCout), .clk(clk), .Q(Cout));

endmodule


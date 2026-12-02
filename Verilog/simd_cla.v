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
    input [3:0] P,
    input [2:0] C,
    input Cin,
    output [3:0] S
);
assign S[0]=Cin^P[0];
assign S[1]=C[0]^P[1];
assign S[2]=C[1]^P[2];
assign S[3]=C[2]^P[3];

endmodule

module cla_pg(
    input  [3:0] A, B,
    input Cin,
    output [3:0] S,
    output Cout,
    output Pblock, Gblock
);
    wire [3:0] P, G, C;
    propagate_and_generate dut1(.A(A), .B(B), .P(P), .G(G));
    carry dut2(.P(P),.G(G), .Cin(Cin), .C(C));
    sum dut3(.P(P), .C(C[2:0]), .Cin(Cin), .S(S));

    assign Cout= C[3];
    assign Pblock = P[0] & P[1] & P[2] & P[3];
    assign Gblock = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]);
endmodule

module simd_cla(
    input clk,
    input [7:0] A, B,
    input Cin, SIMD_MODE,
    output reg [7:0] S,
    output reg Cout,      
    output reg Cout_lower   
);
    reg [7:0] rA, rB;
    reg rCin, rMode;
    
    always @(posedge clk) begin
        rA <= A;  
        rB <= B;  
        rCin <= Cin;  
        rMode <= SIMD_MODE;
    end

    wire [3:0] S0, S1;
    wire c0, c1, P0, G0;

    cla_pg CLA0 (.A(rA[3:0]), .B(rB[3:0]), .Cin(rCin), .S(S0), .Cout(c0), .Pblock(P0), .Gblock(G0));

    wire C4 = G0 | (P0 & rCin);     
    wire Cin1 = C4 & ~rMode;        

    cla_pg CLA1 (.A(rA[7:4]), .B(rB[7:4]), .Cin(Cin1),.S(S1), .Cout(c1), .Pblock(), .Gblock());

    always @(posedge clk) begin
        S <= {S1, S0};  
        Cout <= c1; 
        Cout_lower <= c0;
    end
endmodule

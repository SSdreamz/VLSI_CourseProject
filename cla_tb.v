`timescale 1ns / 1ps

module cla_tb;

reg [3:0] A,B;
reg Cin,clk;
wire [3:0] S;
wire Cout;

cla dut(.A(A), .B(B), .Cin(Cin), .clk(clk), .S(S), .Cout(Cout));

initial clk = 0;
always #5 clk = ~clk;

initial begin
    $dumpfile("cla.vcd");
    $dumpvars(0,cla_tb);

    $monitor("Time=%0t | A=%b B=%b Cin=%b | Sum=%b Cout=%b",$time, A, B, Cin, S, Cout);
    A = 4'b0000; B = 4'b0000; Cin = 0;#10;
    A = 4'b0011; B = 4'b0010; Cin = 0;#10;
    A = 4'b1111; B = 4'b0001; Cin = 0;#10;
    A = 4'b1010; B = 4'b0101; Cin = 1;#10;
    A = 4'b1111; B = 4'b1111; Cin = 1;#10;
    A = 4'b0111; B = 4'b0001; Cin = 0;#10;
    A = 4'b1000; B = 4'b1000; Cin = 1;#10;
    A = 4'b1101; B = 4'b1011; Cin = 1;#20;
   
    $finish;

end

endmodule

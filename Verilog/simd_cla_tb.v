`timescale 1ns/1ps

module simd_cla_tb;

reg [7:0] A, B;
reg Cin, SIMD_MODE, clk;

wire [7:0] Sum;
wire Cout_lower,wire Cout;

simd_cla dut(.A(A),.B(B),.Cin(Cin),.SIMD_MODE(SIMD_MODE),.clk(clk),.S(Sum),.Cout(Cout),.Cout_lower(Cout_lower));

initial clk = 0;
always #5 clk = ~clk;

initial begin

    $dumpfile("simd_cla.vcd");
    $dumpvars(0, simd_cla_tb);

    $display("Time\tMode\tA\tB\tCin\tSum\tCout");

    $monitor("%0t\t%b\t%h\t%h\t%b\t%h\t%b",
             $time, SIMD_MODE, A, B, Cin, Sum, Cout);

    SIMD_MODE = 0;
    A = 8'h0F;
    B = 8'h01;
    Cin = 0;
    #20;

    SIMD_MODE = 1;
    A = 8'h0F;
    B = 8'h01;
    Cin = 0;
    #20;

    SIMD_MODE = 0;
    A = 8'hFF;
    B = 8'h01;
    Cin = 0;
    #20;

    SIMD_MODE = 1;
    A = 8'hFF;
    B = 8'h01;
    Cin = 0;
    #20;

    SIMD_MODE = 0;
    A = 8'h12;
    B = 8'h34;
    Cin = 1;
    #20;

    SIMD_MODE = 1;
    A = 8'h12;
    B = 8'h34;
    Cin = 1;
    #20;

    SIMD_MODE = 0;
    A = 8'h7F;
    B = 8'h01;
    Cin = 0;
    #20;

    SIMD_MODE = 1;
    A = 8'h7F;
    B = 8'h01;
    Cin = 0;
    #20;

    #20;
    $finish;

end

endmodule

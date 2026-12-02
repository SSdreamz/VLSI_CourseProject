module simd_fpga_top(
    input clk,
    input [15:0] sw,
    input [1:0] btn,
    output [15:0] led
);

simd_cla uut (
    .clk(clk),
    .A(sw[7:0]),
    .B(sw[15:8]),
    .Cin(btn[0]),
    .SIMD_MODE(btn[1]),
    .S(led[7:0]),
    .Cout(led[8]),
    .Cout_lower(led[9])
);

assign led[14:10] = 5'b0;
assign led[15] = btn[1];  

endmodule

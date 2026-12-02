module cla_fpga_top(
    input [8:0] sw,
    input clk,
    output [4:0] led
);

cla uut (
    .A(sw[3:0]),
    .B(sw[7:4]),
    .Cin(sw[8]),
    .clk(clk),
    .S(led[3:0]),
    .Cout(led[4])
);

endmodule

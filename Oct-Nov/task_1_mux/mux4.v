`timescale 1ns/1ps
module mux4(input [3:0] data, input [1:0] sel, output y);
    assign y = data[sel];
endmodule

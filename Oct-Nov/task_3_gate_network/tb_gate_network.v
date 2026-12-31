`timescale 1ns/1ps
module tb_gate_network;
    reg [3:0] x;
    wire g, h, f;
    reg [2:0] expected [0:15];
    integer i;
    gate_network dut(.x1(x[3]), .x2(x[2]), .x3(x[1]), .x4(x[0]), .g(g), .h(h), .f(f));

    initial begin
        $dumpfile("build/gate_network.vcd");
        $dumpvars(0, tb_gate_network);
        expected[0] = 3'b011;
        expected[1] = 3'b011;
        expected[2] = 3'b000;
        expected[3] = 3'b000;
        expected[4] = 3'b000;
        expected[5] = 3'b111;
        expected[6] = 3'b000;
        expected[7] = 3'b101;
        expected[8] = 3'b011;
        expected[9] = 3'b011;
        expected[10] = 3'b111;
        expected[11] = 3'b111;
        expected[12] = 3'b000;
        expected[13] = 3'b111;
        expected[14] = 3'b101;
        expected[15] = 3'b111;
        for (i = 0; i < 16; i = i + 1) begin
            x = i;
            #1;
            if ({g,h,f} !== expected[i]) begin
                $display("FAIL: x=%b ghf=%b expected=%b", x, {g,h,f}, expected[i]);
                $stop;
            end
        end
        $display("PASS gate_network: 16 truth-table rows, three outputs each");
        $finish;
    end
endmodule

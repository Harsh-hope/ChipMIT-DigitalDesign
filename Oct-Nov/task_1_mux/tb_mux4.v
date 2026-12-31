`timescale 1ns/1ps
module tb_mux4;
    reg [3:0] data;
    reg [1:0] sel;
    wire y;
    reg expected;
    integer word, selector;
    mux4 dut(.data(data), .sel(sel), .y(y));

    initial begin
        $dumpfile("build/mux4.vcd");
        $dumpvars(0, tb_mux4);
        for (word = 0; word < 16; word = word + 1) begin
            for (selector = 0; selector < 4; selector = selector + 1) begin
                data = word;
                sel = selector;
                case (sel)
                    0: expected = data[0];
                    1: expected = data[1];
                    2: expected = data[2];
                    3: expected = data[3];
                endcase
                #1;
                if (y !== expected) begin
                    $display("FAIL: data=%b sel=%d y=%b expected=%b", data, sel, y, expected);
                    $stop;
                end
            end
        end
        $display("PASS mux4: 64 input combinations");
        $finish;
    end
endmodule

`timescale 1ns/1ps
module tb_dff;
    reg clk = 0, rst = 0, d = 0;
    wire q;
    integer checks = 0;
    always #5 clk = ~clk;
    dff dut(.clk(clk), .rst(rst), .d(d), .q(q));

    task check(input expected);
        begin
            #1;
            if (q !== expected) begin
                $display("FAIL: time=%0t q=%b expected=%b", $time, q, expected);
                $stop;
            end
            checks = checks + 1;
        end
    endtask

    initial begin
        $dumpfile("build/dff.vcd");
        $dumpvars(0, tb_dff);
        #1; rst = 1; check(0);
        d = 1;
        @(posedge clk); check(0);
        @(negedge clk); rst = 0; check(0);
        @(posedge clk); check(1);
        d = 0; check(1);
        @(negedge clk); check(1);
        rst = 1; check(0);  // q was high and there is no rising clock edge here
        rst = 0; d = 1; check(0);
        @(posedge clk); check(1);
        @(negedge clk); d = 0; check(1);
        @(posedge clk); check(0);
        $display("PASS dff: %0d timing checks", checks);
        $finish;
    end
endmodule

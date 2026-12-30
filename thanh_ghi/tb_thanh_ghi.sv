`timescale 1    ns/1ps
module tb_thanh_ghi;
    logic   clk = 0;
    logic   rst, en;
    logic [7:0] d, q;
    thanh_ghi dut(.clk(clk),.rst(rst),.en(en),.d(d),.q(q));
    always #5 clk = ~clk;
    initial begin
        $dumpfile("tb.vcd");
        $dumpvars(0, tb_thanh_ghi);
        rst = 1; en = 0; d = 99;
        @(posedge clk); #1;
        $display("reset: q= %0d",q);
        rst = 0; en = 1; d = 25;
        @(posedge clk); #1;
        $display("nap 25: q = %0d", q);
        rst = 0; en = 0; d = 77;
        @(posedge clk); #1;
        $display("giu 25: q = %0d", q);
        rst = 1; en = 1; d = 88;
        @(posedge clk); #1;
        $display("reset thang en = %0d", q);
            $finish;
    end
endmodule

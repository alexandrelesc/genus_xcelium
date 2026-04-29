`timescale 1ns/1ps

module counter_tb;

    logic clk;
    logic rst;
    logic m;
    logic [15:0] count;

    counter dut (
        .clk(clk),
        .rst(rst),
        .m(m),
        .count(count)
    );

    // Clock de 10 ns = 100 MHz
    always #5 clk = ~clk;

    initial begin
        $display("==== Teste do Counter ====");
        $display("time | rst | m | count");

        clk = 0;
        rst = 0;
        m   = 1;

        #12;
        rst = 1;

        m = 1;
        #100;

        m = 0;
        #100;

        rst = 0;
        #15;
        rst = 1;

        m = 1;
        #60;

        $display("==== Fim da simulacao ====");
        $finish;
    end

    initial begin
        $monitor("%0t | %b | %b | %0d", $time, rst, m, count);
    end

endmodule

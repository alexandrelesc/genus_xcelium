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
        m   = 1;


    	// Comeca desativado
    	rst = 1;

    	// Gera uma borda real de reset
    	#2;
    	rst = 0;

    	// Mantém reset ativo por alguns ciclos
    	#30;
    	rst = 1;

    	// Contagem crescente
    	m = 1;
    	#100;

    	// Contagem decrescente
    	m = 0;
    	#100;

        $display("==== Fim da simulacao ====");
        $finish;
    end

    initial begin
        $monitor("%0t | %b | %b | %0d", $time, rst, m, count);
    end

endmodule

// ============================================================
// Modelos Verilog didaticos para simulacao pos-sintese
// ATENCAO:
// Estes modelos sao funcionais/simplificados, sem atraso.
// Eles servem para aula e validacao funcional basica.
// Para uma simulacao industrial, use o .v oficial da biblioteca.
// ============================================================

`timescale 1ns/1ps

module INVX1  (input A, output Y); assign Y = ~A; endmodule
module INVX2  (input A, output Y); assign Y = ~A; endmodule
module INVX4  (input A, output Y); assign Y = ~A; endmodule
module CLKINVX1 (input A, output Y); assign Y = ~A; endmodule
module CLKINVX2 (input A, output Y); assign Y = ~A; endmodule
module CLKINVX4 (input A, output Y); assign Y = ~A; endmodule
module BUFX1  (input A, output Y); assign Y = A; endmodule
module BUFX2  (input A, output Y); assign Y = A; endmodule
module BUFX4  (input A, output Y); assign Y = A; endmodule

module AND2X1 (input A, input B, output Y); assign Y = A & B; endmodule
module AND2X2 (input A, input B, output Y); assign Y = A & B; endmodule
module OR2X1  (input A, input B, output Y); assign Y = A | B; endmodule
module OR2X2  (input A, input B, output Y); assign Y = A | B; endmodule
module NAND2X1 (input A, input B, output Y); assign Y = ~(A & B); endmodule
module NAND2X2 (input A, input B, output Y); assign Y = ~(A & B); endmodule
module NOR2X1  (input A, input B, output Y); assign Y = ~(A | B); endmodule
module NOR2X2  (input A, input B, output Y); assign Y = ~(A | B); endmodule
module XOR2X1  (input A, input B, output Y); assign Y = A ^ B; endmodule
module XNOR2X1 (input A, input B, output Y); assign Y = ~(A ^ B); endmodule

// Convencao didatica: NAND2BX1 = ~(A & ~B)
module NAND2BX1 (input A, input B, output Y); assign Y = ~(A & ~B); endmodule

// AOI22: Y = ~((A0 & A1) | (B0 & B1))
module AOI22X1 (input A0, input A1, input B0, input B1, output Y);
    assign Y = ~((A0 & A1) | (B0 & B1));
endmodule

// AOI211: Y = ~((A0 & A1) | B0 | C0)
module AOI211X1 (input A0, input A1, input B0, input C0, output Y);
    assign Y = ~((A0 & A1) | B0 | C0);
endmodule

// AOI221: Y = ~((A0 & A1) | (B0 & B1) | C0)
module AOI221X1 (input A0, input A1, input B0, input B1, input C0, output Y);
    assign Y = ~((A0 & A1) | (B0 & B1) | C0);
endmodule

// OAI221: Y = ~((A0 | A1) & (B0 | B1) & C0)
module OAI221XL (input A0, input A1, input B0, input B1, input C0, output Y);
    assign Y = ~((A0 | A1) & (B0 | B1) & C0);
endmodule

// DFF com reset ativo baixo, Q
module SDFFRHQX1 (
    input CK,
    input D,
    input RN,
    output reg Q
);
    always @(posedge CK or negedge RN) begin
        if (!RN)
            Q <= 1'b0;
        else
            Q <= D;
    end
endmodule

// DFF com reset ativo baixo, Q e QN
module SDFFRX4 (
    input CK,
    input D,
    input RN,
    output reg Q,
    output QN
);
    assign QN = ~Q;

    always @(posedge CK or negedge RN) begin
        if (!RN)
            Q <= 1'b0;
        else
            Q <= D;
    end
endmodule

// JK FF com reset ativo baixo
module JKFFRXL (
    input CK,
    input J,
    input K,
    input RN,
    output reg Q,
    output QN
);
    assign QN = ~Q;

    always @(posedge CK or negedge RN) begin
        if (!RN)
            Q <= 1'b0;
        else begin
            case ({J,K})
                2'b00: Q <= Q;
                2'b01: Q <= 1'b0;
                2'b10: Q <= 1'b1;
                2'b11: Q <= ~Q;
            endcase
        end
    end
endmodule

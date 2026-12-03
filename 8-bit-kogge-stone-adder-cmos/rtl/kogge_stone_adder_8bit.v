`timescale 1ns / 1ps

// 8-bit Kogge-Stone parallel-prefix adder reference RTL.
// This is a Boolean/RTL model, not a transistor-level Cadence netlist.
module kogge_stone_adder_8bit (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    output wire [7:0] sum,
    output wire       cout
);
    wire [7:0] p0, g0;
    wire [7:0] p1, g1;
    wire [7:0] p2, g2;
    wire [7:0] p3, g3;
    wire [8:0] carry;

    assign p0 = a ^ b;
    assign g0 = a & b;

    // Prefix stage 1: distance 1.
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : STAGE_1
            if (i >= 1) begin
                assign p1[i] = p0[i] & p0[i-1];
                assign g1[i] = g0[i] | (p0[i] & g0[i-1]);
            end else begin
                assign p1[i] = p0[i];
                assign g1[i] = g0[i];
            end
        end
    endgenerate

    // Prefix stage 2: distance 2.
    generate
        for (i = 0; i < 8; i = i + 1) begin : STAGE_2
            if (i >= 2) begin
                assign p2[i] = p1[i] & p1[i-2];
                assign g2[i] = g1[i] | (p1[i] & g1[i-2]);
            end else begin
                assign p2[i] = p1[i];
                assign g2[i] = g1[i];
            end
        end
    endgenerate

    // Prefix stage 3: distance 4.
    generate
        for (i = 0; i < 8; i = i + 1) begin : STAGE_3
            if (i >= 4) begin
                assign p3[i] = p2[i] & p2[i-4];
                assign g3[i] = g2[i] | (p2[i] & g2[i-4]);
            end else begin
                assign p3[i] = p2[i];
                assign g3[i] = g2[i];
            end
        end
    endgenerate

    assign carry[0] = cin;
    generate
        for (i = 0; i < 8; i = i + 1) begin : CARRY_OUTS
            assign carry[i+1] = g3[i] | (p3[i] & cin);
        end
    endgenerate

    assign sum  = p0 ^ carry[7:0];
    assign cout = carry[8];
endmodule

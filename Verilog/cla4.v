// cla4.v : behavioural 4-bit carry lookahead adder
// p_i = a_i ^ b_i, g_i = a_i & b_i; every carry is written directly from
// those signals and cin (two-level lookahead), so no carry depends on the
// carry before it. s_i = p_i ^ c_i.
`timescale 1ns/1ps
module cla4 (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output reg  [3:0] sum,
    output reg        cout
);
    reg [3:0] p, g;
    reg [4:0] c;
    always @* begin
        p = a ^ b;
        g = a & b;
        c[0] = cin;
        c[1] = g[0] | (p[0] & cin);
        c[2] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & cin);
        c[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & cin);
        c[4] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1])
             | (p[3] & p[2] & p[1] & g[0]) | (p[3] & p[2] & p[1] & p[0] & cin);
        sum  = p ^ c[3:0];
        cout = c[4];
    end
endmodule

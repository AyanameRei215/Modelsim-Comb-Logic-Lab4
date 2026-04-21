module task4_nor (
    input x3, x2, x1,
    output f
);
    wire g, h;
    nor (g, x2, x3);      // ~(x2 + x3) = ~x2 & ~x3
    nor (h, x1, g);       // ~(x1 + g) = ~x1 & ~g
    nor (f, h, h);        // ~h = ~(~x1 & ~g) = x1 + g
endmodule
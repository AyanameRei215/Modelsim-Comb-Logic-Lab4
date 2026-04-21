module task4_nand (
    input x3, x2, x1,
    output f
);
    wire n3, n2, or32, and3, and2;
    nand (n3, x3, x3);      // ~x3
    nand (n2, x2, x2);      // ~x2
    nand (or32, n3, n2);    // ~(~x3 & ~x2) = x3 + x2
    nand (and3, x1, x3);    // ~(x1 & x3)
    nand (and2, x1, x2);    // ~(x1 & x2)
    nand (f, or32, and3, and2);
endmodule
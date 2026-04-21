`timescale 1ns/1ps

module tb_task4();

    reg x3, x2, x1;
    wire f_nand, f_nor;

    task4_nand u_nand (
        .x3(x3),
        .x2(x2),
        .x1(x1),
        .f(f_nand)
    );

    task4_nor u_nor (
        .x3(x3),
        .x2(x2),
        .x1(x1),
        .f(f_nor)
    );

    initial begin
        $monitor("t=%3t | x3=%b x2=%b x1=%b | f_nand=%b f_nor=%b",
                 $time, x3, x2, x1, f_nand, f_nor);

        {x3, x2, x1} = 3'b000; #100;
        {x3, x2, x1} = 3'b001; #100;
        {x3, x2, x1} = 3'b010; #100;
        {x3, x2, x1} = 3'b011; #100;
        {x3, x2, x1} = 3'b100; #100;
        {x3, x2, x1} = 3'b101; #100;
        {x3, x2, x1} = 3'b110; #100;
        {x3, x2, x1} = 3'b111; #100;

        $finish;
    end

endmodule
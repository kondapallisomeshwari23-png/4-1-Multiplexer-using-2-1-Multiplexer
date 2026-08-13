`timescale 1ns/1ps

module tb_mux_4to1_using_2to1;

    reg I0, I1, I2, I3;
    reg S0, S1;
    wire Y;

    mux_4to1_using_2to1 uut (
        .I0(I0),
        .I1(I1),
        .I2(I2),
        .I3(I3),
        .S0(S0),
        .S1(S1),
        .Y(Y)
    );

    initial begin
        $monitor("Time=%0t | I0=%b I1=%b I2=%b I3=%b | S1S0=%b%b | Y=%b",
                 $time, I0, I1, I2, I3, S1, S0, Y);

        // Input values
        I0 = 0;
        I1 = 1;
        I2 = 0;
        I3 = 1;

        S1 = 0; S0 = 0;
        #10;

        S1 = 0; S0 = 1;
        #10;

        S1 = 1; S0 = 0;
        #10;

        S1 = 1; S0 = 1;
        #10;

        $finish;
    end

endmodule
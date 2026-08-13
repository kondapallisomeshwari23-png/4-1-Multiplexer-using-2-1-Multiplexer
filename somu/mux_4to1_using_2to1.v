module mux_4to1_using_2to1 (
    input  wire I0,
    input  wire I1,
    input  wire I2,
    input  wire I3,
    input  wire S0,
    input  wire S1,
    output wire Y
);

wire Y0, Y1;

// First stage
mux_2to1 MUX0 (
    .I0(I0),
    .I1(I1),
    .S(S0),
    .Y(Y0)
);

mux_2to1 MUX1 (
    .I0(I2),
    .I1(I3),
    .S(S0),
    .Y(Y1)
);

// Second stage
mux_2to1 MUX2 (
    .I0(Y0),
    .I1(Y1),
    .S(S1),
    .Y(Y)
);

endmodule
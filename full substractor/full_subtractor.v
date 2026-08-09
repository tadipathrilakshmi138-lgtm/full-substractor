// 1-Bit Full Subtractor

module full_subtractor (
    input  wire A,
    input  wire B,
    input  wire Bin,
    output wire Diff,
    output wire Bout
);

    // Difference
    assign Diff = A ^ B ^ Bin;

    // Borrow output
    assign Bout = (~A & B) | (~A & Bin) | (B & Bin);

endmodule
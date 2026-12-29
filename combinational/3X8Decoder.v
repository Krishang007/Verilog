module decoder_3x8 (
    input  wire [2:0] A,
    input  wire       en,
    output wire [7:0] Y
);
    assign Y = en ? (8'b1 << A) : 8'b00000000;
endmodule
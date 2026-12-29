/*multiplier.v
 * 8-bit multiplier
    * This module implements an 8-bit multiplier.  
    * It takes two 8-bit inputs (A and B) and produces a 16-bit product (P).
    * The multiplication is performed using the shift-and-add method.
    * The module uses a for loop to iterate through each bit of the multiplier (B)
    * and adds the multiplicand (A) to the product (P) if the corresponding bit of B is 1.
    * The product is initialized to 0 and is updated in each iteration of the loop.
    * The final product is stored in the output P.
    */
    //using carry lookahead adder to add the partial products
module multiplier(
    input [7:0] A, // 8-bit multiplicand
    input [7:0] B, // 8-bit multiplier
    output reg [15:0] P // 16-bit product
);
    integer i; // loop variable
    reg [15:0] temp; // temporary variable to hold the intermediate product
    always @(*) begin
        P = 16'b0; // initialize product to 0
        for (i = 0; i < 8; i = i + 1) begin
            if (B[i]) begin // check if the ith bit of B is 1
                temp = A << i; // shift A left by i bits
                P = P + temp; // add the shifted A to the product
            end
        end
    end
endmodule
// 4-bit ALU
// Opcodes:
//   000 = ADD          100 = XOR
//   001 = SUB          101 = NOT (of a)
//   010 = AND          110 = shift left  (a << 1)
//   011 = OR           111 = shift right (a >> 1)

module alu4 (

    input [3:0] a,          // our 4-bit a value
    input [3:0] b,          // 4-bit b value
    input [2:0] op,         // operation selector 3-bit
    output reg [3:0] y,     // result
    output           z,     // zero flag
    output           n,     // negative flag: 1 when the top bit of y is 1
    output reg       c,     // carry flag
    output reg       v      // overflow flag
);

    wire sub;
    assign sub = (op == 3'b001);

    
    wire [3:0] bx;
    assign bx = b ^ {4{sub}}; // For SUB we need a - b, which equals a + (~b) + 1.


    wire [4:0] sum;
    assign sum = a + bx + sub;


    wire [3:0] low;
    assign low = a[2:0] + bx[2:0] + sub;

    
    always @(*) begin
        // Default values for c and v
        c = 1'b0;
        v = 1'b0;

        case (op)

            
            3'b000, 3'b001: begin
                y = sum[3:0];            // lower 4 bits of the sum
                c = sum[4];              // carry out of the top bit
                v = low[3] ^ sum[4];     // carry into top bit XOR carry out
            end

            // Logic operations
            3'b010: begin
                y = a & b;               // AND
            end

            3'b011: begin
                y = a | b;               // OR
            end

            3'b100: begin
                y = a ^ b;               // XOR
            end

            3'b101: begin
                y = ~a;                  // NOT
            end

            // Shift operations
            3'b110: begin
                y = a << 1;              // shift left
            end

            3'b111: begin
                y = a >> 1;              // shift right
            end

            default: begin
                y = 4'b0000;
            end

        endcase
    end


    assign z = (y == 4'b0000);   // 1 if every bit of y is 0
    assign n = y[3];             // top bit = sign bit in two's complement

endmodule

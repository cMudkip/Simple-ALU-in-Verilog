module tb;
  
  // Inputs to the ALU
  reg [7:0] a;
  reg [7:0] b;
  reg [2:0] op;
  
  // Outputs from the ALU to the TB
  wire [7:0] y;
  wire		 z;
  wire       n;
  wire       c;
  wire       v;
  
  // Creates an instance copy of the ALU to connect its ports to the signals
  alu8 instance1(
    .a(a),
    .b(b),
    .op(op),
    .y(y),
    .z(z),
    .n(n),
    .c(c),
    .v(v)
  );
  
  initial begin
    
    // test 1: 12 + 73 = 85
    a = 8'd12;
    b = 8'd73;
    op = 3'b000;
    #10;
    $display("ADD: y=%d z=%b n=%b c=%b v=%b", y, z, n, c, v);
    
    // test 2: 84 - 51 = 33
    a = 8'd84;
    b = 8'd51;
    op = 3'b001;
    #10;
    $display("SUB: y=%d z=%b n=%b c=%b v=%b", y, z, n, c, v);
    
    // test 3: AND 01110101 10101001, should return 0010 0001 or 33
    a = 8'b01110101;
    b = 8'b10101001;
    op = 3'b010;
    #10;
    $display("AND: y=%d z=%b n=%b c=%b v=%b", y, z, n, c, v);
    
    // test 4: OR 10101011 01011101, should return 11111111 or 255
    a = 8'b10101011;
    b = 8'b01011101;
    op = 3'b011;
    #10;
    $display("OR: y=%d z=%b n=%b c=%b v=%b", y, z, n, c, v);
    
    // test 5: XOR 01110101 10010111, should 11100010 or 226
    a = 8'b01110101;
    b = 8'b10010111;
    op = 3'b100;
    #10;
    $display("XOR: y=%d z=%b n=%b c=%b v=%b", y, z, n, c, v);
    
    // test 6: NOT of a 01110101, should 10001010 or 138
    a = 8'b01110101;
    op = 3'b101;
    #10;
    $display("NOT of a: y=%d z=%b n=%b c=%b v=%b", y, z, n, c, v);
    
    // test 7: Shift left 10010111, should 00101110 or 46
    a = 8'b10010111;
    op = 3'b110;
    #10;
    $display("Shift left: y=%d z=%b n=%b c=%b v=%b", y, z, n, c, v);
    
    // test 8: Shift right 10010111, should 01001011 or 75
    a = 8'b10010111;
    op = 3'b111;
    #10;
    $display("Shift right: y=%d z=%b n=%b c=%b v=%b", y, z, n, c, v);
    
    
    $finish;
  end
  
endmodule 
    

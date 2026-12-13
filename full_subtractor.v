// Full subtractor: diff = a - b - b_in
// Built from two half subtractors + OR gate,
// same architecture as my 90 nm Cadence Virtuoso design (EEE 476, CUET)
`timescale 1ns/1ps
module half_subtractor(
  input a,
  input b,
  output diff,
  output borrow);
  assign diff = a ^ b;
  assign borrow = (~a) & b;
endmodule

module full_subtractor(
  input a,
  input b,
  input bo_in,
  output diff,
  output bo_out);
  wire diff_1, bo1, bo2;
  half_subtractor inst1(.a(a), .b(b), .diff(diff_1), .borrow(bo1));
  half_subtractor inst2(.a(diff_1), .b(bo_in), .diff(diff), .borrow(bo2));
  assign bo_out = bo1 | bo2;
endmodule
  
  

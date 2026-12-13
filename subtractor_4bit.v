`timescale 1ns/1ps
module subtractor_4bit (
  input[3:0] a,
  input[3:0] b,
  input bo_in,
  output[3:0] diff,
  output bo_out);
  
  wire bw1,bw2,bw3;
  full_subtractor fs0(.a(a[0]), .b(b[0]), .bo_in(bo_in), .diff(diff[0]), .bo_out(bw1));
  full_subtractor fs1(.a(a[1]), .b(b[1]), .bo_in(bw1), .diff(diff[1]), .bo_out(bw2));
  full_subtractor fs2(.a(a[2]), .b(b[2]), .bo_in(bw2), .diff(diff[2]), .bo_out(bw3));
  full_subtractor fs3(.a(a[3]), .b(b[3]), .bo_in(bw3), .diff(diff[3]), .bo_out(bo_out));
endmodule

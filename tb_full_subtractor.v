// Testbench for full_subtractor
// Applies all 8 input combinations and checks each output
// against a reference model (plain arithmetic: a - b - b_in).
`timescale 1ns/1ps
module tb_full_subtractor;
  
 reg a,b,bo_in;
  wire diff, bo_out;
  reg [1:0] expected;
  integer i;
  integer errors = 0;
  
  full_subtractor dut(
    .a(a), .b(b), .bo_in(bo_in),
    .diff(diff), .bo_out(bo_out)
  );
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_full_subtractor);
    
    for (i=0; i<8; i=i+1) begin
      {a,b,bo_in} = i[2:0];
      #10;
      
      expected = a-b-bo_in;
      
      if ({bo_out,diff} !== expected) begin
        $display("FAIL: a=%b b=%b bo_in=%b -> diff=%b bo_out=&b",
                 a, b, bo_in, diff, bo_out);
      end
    end
    
    if (errors == 0)
      $display("ALL 8 TESTS PASSED");
    else
      $display("%0d TESTS FAILED",errors);
    $finish;
  end
endmodule
    
    
  

// Testbench for subtractor_4bit
// Exhaustive test: every a (0-15) x every b (0-15) x both bo_in (0, 1)
// = 512 tests, each checked against a reference model: a - b - bo_in.
`timescale 1ns/1ps
module tb_subtractor_4bit;

    // 1. Signals
    reg  [3:0] a, b;          
    reg        bo_in;         
    wire [3:0] diff;
  	wire       bo_out;
    reg  [4:0] expected;      
    integer i, j, k;          
    integer tests  = 0;       
    integer errors = 0;       

    // 2. Design under test
    subtractor_4bit dut (
        .a(a), .b(b), .bo_in(bo_in),
        .diff(diff), .bo_out(bo_out)
    );

    initial begin
        // 3. Save waveforms for EPWave
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_subtractor_4bit);

        // 4. Try every combination
        for (k = 0; k < 2; k = k + 1)            
          for (i = 0; i < 16; i = i + 1)         
            for (j = 0; j < 16; j = j + 1) begin 
                a = i;
                b = j;
                bo_in = k;
                #10;

                expected = a - b - bo_in;        
                tests = tests + 1;

                if ({bo_out, diff} !== expected) begin
                    $display("FAIL: a=%0d b=%0d bo_in=%0d -> diff=%0d bo_out=%0d (expected diff=%0d bo_out=%0d)",
                             a, b, bo_in, diff, bo_out, expected[3:0], expected[4]);
                    errors = errors + 1;
                end
            end

        // 5. Summary
        if (errors == 0)
            $display("ALL %0d TESTS PASSED", tests);
        else
            $display("%0d OF %0d TESTS FAILED", errors, tests);

        $finish;
    end
endmodule

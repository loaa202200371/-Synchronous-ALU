module tb_testvectors();

  logic a, b; // inputs
  logic c; // output
  logic c_expected; // expected output

  logic clk, reset;
  logic [3:0] i, errors;


  logic [3:0] testvectors [11:0];

  // instantiate device under test
  alu0 dut (.a(a), .b(b), .c(c));

  // initial values
  initial begin
    // Read test vectors from a file
    $readmemb("text_file_v", testvectors);

    i = 0;
    errors = 0;
    reset = 1;
    #6;
    reset = 0;
  end

  // generate clk

  always begin
    clk = 1;
    #10;
    clk = 0;
    #10;
  end

  // apply inputs at posedge clk
  always @(posedge clk) begin
    {a, b, c_expected} = testvectors[i];
  end

  // apply inputs at negedge clk
  always @(negedge clk) begin
    if (c !== c_expected) begin
      $display("ERROR: Test case %0d failed", i);
      $display("Output: %b, Expected output: %b", c, c_expected);
      errors = errors + 1;
    end

    i = i + 1;
    if (testvectors[i] == 5'bx) begin
      $display("%d number of test cases completed with %d number of errors", i, errors);
      $stop;
    end
  end

endmodule

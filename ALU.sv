
module and25(input logic a, b, output logic y);
  assign y = a & b;
endmodule

module or25(input logic a, b, output logic  y);
  assign y = a | b;
endmodule

module xor25(input logic a, b, output logic  y);
  assign y = a ^ b;
endmodule

module invb(input logic a, output logic  y);
  assign y = ~a;
endmodule

module full_adder(input logic a, b, cin, output logic s, cout);
  logic n1, n2, n3;

  xor25 inst1(a, b, n1);
  xor25 inst2(n1, cin, s);
  and25 inst3(n1, cin, n2);
  and25 inst4(a, b, n3);
  or25 inst5(n2, n3, cout);
endmodule
module n1subtract(input logic [3:0] a, b, input logic cin, output logic [3:0] s, output logic cout);
  logic  [3:0] n11; 
logic n22, n33, n44;
  invb inst00(b[0], n11[0]);
invb inst01(b[1], n11[1]);
invb inst02(b[2], n11[2]);
invb inst03(b[3], n11[3]);
  full_adder inst11(a[0], n11[0], cin, s[0], n22);
  full_adder inst22(a[1], n11[1], n22, s[1], n33);
  full_adder inst33(a[2], n11[2], n33, s[2], n44);
  full_adder inst44(a[3], n11[3], n44, s[3], cout);
endmodule 

module tb_n1subtract();

  // Inputs
  logic [3:0] a, b;
 logic cin;

  // Outputs
  logic [3:0] s;
  logic cout;

  n1subtract dut (.a(a), .b(b), .cin(cin), .s(s), .cout(cout));

  initial begin
    $display("Testbench for n1subtract Module");
 for (int i = 0; i < 16; i = i + 1) begin
 for (int j = 0; j < 16; j = j + 1) begin
 a = i;
 b = j;
 cin = 1; 
 #10;
 $display("Input: a=%b, b=%b, cin=%b, Output: s=%b, cout=%b", a, b, cin, s, cout);
 end
 end
 #10;
 $finish;
end

endmodule







module and33(input logic[3:0] a, input logic[3:0] b, output logic[3:0] y);
  assign y = a & b;
endmodule

module or2(input logic[3:0] a, input logic[3:0] b, output logic[3:0] y);
  assign y = a | b;
endmodule

module Xor_structurel(input logic [3:0] a, b, output logic[3:0] y);
  logic [3:0] n1, n2, n3, n4;

  inv inst1(a, n1);
  inv inst2(b, n2);
  and33 inst3(n1, b, n3);  
  and33 inst4(a, n2, n4);  
  or2 inst5(n3, n4, y);
endmodule

module tb_Xor_structurel();

  // Inputs
  logic [3:0] a, b;

  // Outputs
logic [3:0] y;
Xor_structurel dut (.a(a), .b(b), .y(y));
initial begin
 $display("Testbench for Xor_structurel Module");
 for (int i = 0; i < 16; i = i + 1) begin
 for (int j = 0; j < 16; j = j + 1) begin
 a = i;
 b = j;
#10;
$display("Input: a=%b, b=%b", a, b);
$display("Output: y=%b", y);
end
end
#10;
$finish;
end

endmodule



module and2 (input logic [3:0] a, [3:0] b, output logic[3:0] f); 
assign y=a&b ;  
endmodule   


module inv( input logic[3:0] a , output logic [3:0] y );  
assign y=~a; 
endmodule   

  
module or222 ( input logic[3:0] n1,y , output logic [3:0] f);  
assign f = n1|y;  
endmodule
 
 module xnor2 ( input logic [3:0] a ,b,output logic [3:0] f); 

logic n1;  
and2 inst1 (a,b,n1);
inv  inst2 (a,abar);
inv  inst3 (b,bbar);
or222  inst4    (n1,n2,f);

endmodule


module tb_xnor2;

  logic [3:0] a, b, f; // input and output signals

  xnor2 dut (.a(a), .b(b), .f(f));

  initial begin
    // Test Vector 1
    a = 4'b0010;
    b = 4'b0101;
    #10;
    $display("Test Vector: a=%b, b=%b, f=%b", a, b, f);

    // Test Vector 2
    a = 4'b1100;
    b = 4'b0011;
    #10;
    $display("Test Vector: a=%b, b=%b, f=%b", a, b, f);


    $finish;
  end

endmodule




//And
module and4 #(parameter width=4) (input logic [width-1:0] a,b , output logic [width-1:0] y);
assign y = a&b;
endmodule

module tb_and4 ();
logic [3:0] a,b;
logic [3:0] y;
and4 dut (a,b,y);
initial begin 
for (int i=0; i<16;i=i+1) begin
	{a}=i;
	//#10;

for (int j=0; j<=i; j=j+1) begin 
	{b}=j;
	#10;
end

end 

end 
endmodule 

module ha (input logic [3:0] a, b,output  logic [3:0] s,output logic c);

  assign s = a ^ b;
  assign c = a & b;

endmodule

module half1 (input logic [3:0] a,output logic [3:0] s, c);

  ha instance1 (a[0], 1, s[0], c[0]);
  ha instance2 (a[1], c[0], s[1], c[1]);
  ha instance3 (a[2], c[1], s[2], c[2]);
  ha instance4 (a[3], c[2], s[3], c[3]);

endmodule

module tb_half1 ();

  logic [3:0] a;
  logic [3:0] s;
  logic [3:0]c;

  half1 dut (a, s, c);

initial begin
for (int i = 0; i < 16; i = i + 1) begin
      {a[3],a[2],a[1],a[0]} = i;
      #10;
end
$finish;
end

endmodule
module and20 (input logic a,input logic b,output logic y);
  assign y = a & b;
endmodule

module or4 (input logic a,input logic b,c,v, output logic y);
  assign y = a | b | c | v;
endmodule

module xor2 (input logic a,input logic b,output logic y);
  assign y = a ^ b;
endmodule
module xor3 (input logic a,input logic b,c,output logic y);
  assign y = a ^ b ^c;
endmodule
module not_gate (
  input logic a,
  output logic y
);
  assign y = ~a;
endmodule
module nor2 (input logic a,input logic b, output logic y);
  assign y = ~(a | b);
endmodule
module and3 (input logic a,input logic b,c,output logic y);
  assign y = a & b & c;
endmodule
module and44 (input logic a,input logic b,f,c,output logic y);
  assign y = a & b & c & f;
endmodule
module smaller (input logic [3:0] a,b,output logic y);
not_gate instance1 (a[3],a33);
not_gate instance2 (a[2],a22);
not_gate instance3 (a[1],a11);
not_gate instance4 (a[0],a00);
not_gate instance5 (b[3],b33);
not_gate instance6 (b[2],b22);
not_gate instance7 (b[1],b11);
not_gate instance8 (b[0],b00);
and20 instance9 (a33,b[3],s3);
and20 instance10 (b33,a[3],d3);
nor2 instance11 (s3,d3,x1);
and20 instance12 (a22,b[2],s2);
and20 instance13 (b22,a[2],d2);
nor2 instance14 (s2,d2,x2);
and20 instance15 (x1,s2,q2);
and20 instance16 (a11,b[1],s1);
and20 instance17 (b11,a[1],d1);
nor2 instance18 (s1,d1,x3);
and3 instance19 (s1,x1,x2,q1);
and20 instance111 (a00,b[0],s0);
and44 instance112 (s0,x1,x2,x3,q0);
or4 instance113 (q0,q1,q2,s3,y);
endmodule
module tb_smaller ();
logic [3:0] a,b;
logic y;
smaller due (a,b,y);
initial begin
for (int i=0; i<16; i=i+1) begin
	{a[3],a[2],a[1],a[0]} = i;
for (int j=0; j<16; j=j+1) begin
	{b[3],b[2],b[1],b[0]} = j;
	#10;
end
end
$finish;
end
endmodule

// asr
module ASR(input logic signed[3:0] A,
output logic[3:0] E);
assign E= A>>>1;
endmodule 

module ASL(input logic signed[3:0] A,
output logic[3:0] E);
assign E= A<<<1;
endmodule
 


module logicleft(input logic [3:0] A,
output logic[3:0] E);
assign E= A<<1;
endmodule 

module logicRight(input logic [3:0] A,
output logic[3:0] E);
assign E= A>>1;
endmodule 
module testbench;

  // Inputs
  reg signed [3:0] A;
  
  // Outputs
  wire [3:0] E;

  // Instantiate the ASL module
  ASL uut (
    .A(A),
    .E(E)
  );

  // Initial block for stimulus
  initial begin
    // Test case 1: A = 4'b1101
    A = 4'b1101;
    #10; // Wait for 10 time units
    // Expected result: E = 4'b1010
    if (E !== 4'b1010) $display("Test case 1 failed! E = %b", E);

    // Test case 2: A = 4'b0110
    A = 4'b0110;
    #10; // Wait for 10 time units
    // Expected result: E = 4'b1100
    if (E !== 4'b1100) $display("Test case 2 failed! E = %b", E);

    // Add more test cases as needed

    $stop; // Stop simulation
  end

endmodule
module or_gate (input logic [3:0] a, [3:0] b, output logic [3:0] c);
  assign c = a | b;
endmodule

module tb_or_gate();
logic [3:0] a, b;
logic [3:0] c;
or_gate dut (a,b, c);
initial begin 
for (int i=0; i<16; i=i+1) begin
{a,b} = i;
#10;
end
end
endmodule
module mult4bit(input logic [3:0] a, b, output logic [7:0] c);
  logic [3:0] f0, f1, f2, f3;
  logic [7:0] s0, s1, s2, s3;

  assign f0 = {4{a[0]}} & b[3:0];
  assign f1 = {4{a[1]}} & b[3:0];
  assign f2 = {4{a[2]}} & b[3:0];
  assign f3 = {4{a[3]}} & b[3:0];

  assign s1 = f0 + (f1 << 1);
  assign s2 = s1 + (f2 << 2);
  assign s3 = s2 + (f3 << 3);
  assign c = s3;
endmodule

module tb_mult4bit;

  logic [3:0] a, b;
  logic [7:0] c;

  mult4bit uut (.a(a), .b(b), .c(c));

  initial begin
    // Test Vector 1
    a = 4'b0010;
    b = 4'b0101;
    #10;
    $display("Test Vector: a=%b, b=%b, c=%b", a, b, c);

    // Test Vector 2
    a = 4'b1100;
    b = 4'b0011;
    #10;
    $display("Test Vector: a=%b, b=%b, c=%b", a, b, c);


    $finish;
  end

endmodule
module and222(input logic a, b, output logic y);
  assign y = a & b;
endmodule

module or22_2(input logic a, b, output logic y);
  assign y = a | b;
endmodule

module xor222(input logic a, b, output logic y);
  assign y = a ^ b;
endmodule

module inv_0(input logic a, output logic y);
  assign y = ~a;
endmodule

module full_adder_m(input logic a, b, cin, output logic s, cout);
  logic n1, n2, n3;

  xor222 inst1(a, b, n1);
  xor222 inst2(n1, cin, s);
  and222 inst3(n1, cin, n2);
  and222 inst4(a, b, n3);
  or22_2 inst5(n2, n3, cout);
endmodule

module Adder(input logic [3:0] a, b, input logic cin, output logic [3:0] s, output logic cout);
  logic n11, n22, n33, n44;
  
  full_adder_m inst11(a[0], b, cin, s[0], n22);
  full_adder_m inst22(a[1], b, n22, s[1], n33);
  full_adder_m inst33(a[2], b, n33, s[2], n44);
  full_adder_m inst44(a[3], b, n44, s[3], cout);
endmodule

module tb_Adder();

  // Inputs
  logic [3:0] a, b;
  logic cin;

  // Outputs
  logic [3:0] s;
  logic cout;

  // Instantiate device under test
  n1subtract dut (.a(a), .b(b), .cin(cin), .s(s), .cout(cout));

  // Apply inputs systematically using nested loops
  initial begin
    $display("Testbench for n1subtract Module");

    for (int i = 0; i < 16; i = i + 1) begin
      for (int j = 0; j < 16; j = j + 1) begin
        a = i;
        b = j;
        // Set initial borrow for subtraction

        // Add some delay before checking the result
        #10;

        // Display results
        $display("Input: a=%b, b=%b, cin=%b, Output: s=%b, cout=%b", a, b, cin, s, cout);
      end
    end

    // Add some delay before finishing the simulation
    #10;
    $finish;
  end
endmodule

module and_gate (input logic[3:0] a,[3:0] b,output logic[3:0] c);
  assign c = a & b;
endmodule

module not_gate (input logic[3:0] d,output logic[3:0] e);
  assign e = ~d;
endmodule

module and_gate (input logic[3:0] a,[3:0] b,output logic[3:0] c);
  assign c = a & b;
endmodule

module not_gate (input logic[3:0] d,output logic[3:0] e);
  assign e = ~d;
endmodule

module tb_and_not_gates;
  logic a, b, c_and, d_not, e_not; // input, output signals for AND and NOT gates

  // Instantiate AND gate and NOT gate
  and_gate and_dut (.a(a), .b(b), .c(c_and));
  not_gate not_dut (.d(c_and), .e(e_not));

  initial begin
 for (int i ; i<16 ; i=i+1)begin
{a,b}=i;
#10;
 end
 end
endmodule



//module alu0 (input logic [3:0] a,input logic [3:0] b,input logic [3:0] s,output logic [3:0] c);
//logic [3:0] cin,cout,n22,y, c_and, d_not, e_not, f;
//full_adder_m(a, b, cin, n22, s) ; //adder
//n1subtract(a,b, cin,s, cout) ; //subtruct
//smaller (a, b, y); //smallerthan
//and4(a,b, y) ; //and
//Xor_structurel(a, b, y) ; //xor
//tb_and_not_gates(a, b, c_and, d_not, e_not);//nand
//xnor2 (a, b, f); //xnor
//or_gate (a , b , c ); //or
//ha (a,b,c); //inc
//ate (a, b, c);

//mult4bit (a,b,c); //multplier

//endmodule




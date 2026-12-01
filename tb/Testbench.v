`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   17:35:47 11/21/2026
// Design Name:   TopModule
// Module Name:   /home/ise/ISE_file/mips/test/single_cycle2/Testbench.v
// Project Name:  single_cycle2
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: TopModule
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module Testbench;

	// Inputs
	reg clk;
	reg rst;

	// Outputs
	wire [31:0] inst;
	wire [31:0] pcout;
	wire [31:0] memory;

	// Instantiate the Unit Under Test (UUT)
	TopModule uut (
		.clk(clk), 
		.rst(rst), 
		.inst(inst), 
		.pcout(pcout), 
		.memory(memory)
	);

    always #10 clk = ~clk;

    initial begin
        
        clk = 0;
        rst = 1;
        #25;
        rst = 0; 
        
        #300;
        $finish;
    end
      
endmodule


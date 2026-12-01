`timescale 1ns / 1ps

module Fpga(
    input clock 
);

    wire clk;
    wire rst;
    wire  [31:0] inst;
    wire  [31:0] pcout;
    wire  [31:0] memory;
    wire [35:0] CONTROL1;
    wire [35:0] CONTROL0;
    wire [223:0] ila_data;
    wire [31:0] Read_data_1;
	 wire [31:0] Read_data_2;
	 wire [31:0] Write_data;
	 wire [31:0] alu_res;

//assign clk = clock;

// Instantiate the module
TopModule TOP (
    .clk(clk), 
    .rst(rst), 
    .inst(inst), 
    .pcout(pcout), 
    .memory(memory),
	 .alu_res(alu_res)
    );

icon icon_I (
    .CONTROL0(CONTROL0), // INOUT BUS [35:0]
    .CONTROL1(CONTROL1) // INOUT BUS [35:0]
);

vio vio_I (
    .CONTROL(CONTROL0), // INOUT BUS [35:0]
    .ASYNC_OUT(rst) // OUT BUS [0:0]
);


assign ila_data = {pcout,inst,memory,Read_data_1,Read_data_2,Write_data,alu_res};



ila YourInstanceName (
    .CONTROL(CONTROL1), // INOUT BUS [35:0]
    .CLK(clk), // IN
    .DATA(ila_data), // IN BUS [223:0]
    .TRIG0(rst) // IN BUS [0:0]
);


  clock clock_I
   (// Clock in ports
    .CLK_IN1(clock),      // IN
    // Clock out ports
    .CLK_OUT1(clk)); 


endmodule

`timescale 1ns/1ps
module tb_spi;

reg clk, rst, start;
reg [7:0]tx_data_m;
reg [7:0]tx_data_s;
wire sclk, ss, miso, mosi, done_m, done_s;
wire [7:0]rx_data_m;
wire [7:0]rx_data_s;

spi_master master0(clk, rst, tx_data_m, start, miso, sclk, ss, mosi, rx_data_m, done_m);
spi_slave slave0(sclk, ss, mosi, tx_data_s, miso, rx_data_s, done_s);

initial clk = 0;
always #10 clk = ~clk;

initial begin 
rst = 1; start = 0; tx_data_m = 8'd0; tx_data_s = 8'd0;
@(posedge clk) rst = 0; start = 1; tx_data_m = 8'hA5; tx_data_s = 8'h3C;
@(posedge clk) start = 0;

repeat(100) @(posedge clk);
$stop;
end

endmodule
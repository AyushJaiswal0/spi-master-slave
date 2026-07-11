`timescale 1ns/1ps
module tb_spi_selfcheck;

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

task transfer;
input [7:0]tx_m;
input [7:0]tx_s;
begin

@(posedge clk) rst = 0; start = 1; tx_data_m = tx_m; tx_data_s = tx_s;
@(posedge clk) start = 0;

repeat(90) @(posedge clk);
if(rx_data_m == tx_data_s && rx_data_s == tx_data_m) $display("PASS");
else $display("FAIL");
end
endtask

initial begin 
rst = 1; start = 0; tx_data_m = 8'd0; tx_data_s = 8'd0;

transfer(8'hA5, 8'h3C); 
transfer(8'hAA, 8'h55); 
transfer(8'h00, 8'hFF); 
transfer(8'h9A, 8'h1B); 

repeat(20) transfer(($random & 8'hFF), ($random & 8'hFF));

$stop;

end

endmodule

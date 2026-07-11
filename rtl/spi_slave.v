module spi_slave(input sclk, input ss, input mosi, input [7:0]tx_data, output reg miso, output reg [7:0]rx_data, output reg done);
parameter data_width = 8;
localparam max_count = data_width - 1;

reg [data_width-1 : 0]tx_shift_reg;
reg [data_width-1 : 0]rx_shift_reg;
reg [2:0] bit_count;
reg transfer_done;

always @(negedge ss) begin
tx_shift_reg <= tx_data << 1;
bit_count <= 0;
done <= 0;
transfer_done <= 0;
rx_shift_reg <= 0;
miso <= tx_data[max_count];
end

always @(posedge sclk) begin
if(!ss) begin
rx_shift_reg[(data_width-1)-bit_count] <= mosi;
if(bit_count == max_count) begin
bit_count <= 0;
done <= 1;
transfer_done <= 1;
end
else bit_count <= bit_count + 1;
end
end

always @(negedge sclk) begin
if(!ss) begin
miso <= tx_shift_reg[max_count]; 
tx_shift_reg <= tx_shift_reg << 1;

end
if(transfer_done) begin 
rx_data <= rx_shift_reg;
transfer_done <= 0;
end
end

endmodule
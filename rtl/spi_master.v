module spi_master(input clk, input rst, input[7:0] tx_data, input start, input miso, output reg sclk, output reg ss, output reg mosi, output reg[7:0] rx_data, output reg done);
parameter IDLE = 2'b00, LOAD = 2'b01, TRANSFER = 2'b10, DONE = 2'b11;
parameter max_count = 7;
parameter divisor = 3'd5;

reg [max_count : 0]tx_shift_reg;
reg [max_count : 0]rx_shift_reg;
reg [3:0]bit_count;
reg [2:0]counter;

reg [1:0] current_state, next_state;

always @(posedge clk or posedge rst) begin
if(rst) begin
current_state <= IDLE;
bit_count <= 0;
end
else current_state <= next_state;
end

always @(*) begin
case(current_state)
IDLE: next_state = start? LOAD:IDLE;
LOAD: next_state = TRANSFER;
TRANSFER: next_state = (bit_count == (max_count+1)) & (counter == divisor-1)? DONE:TRANSFER;
DONE: next_state = IDLE;
default: next_state = IDLE;
endcase
end

always @(posedge clk or posedge rst) begin
if(rst) begin
ss <= 1;
done <= 0;
sclk <= 0;
counter <= 0;
tx_shift_reg <= 0;
rx_shift_reg <= 0;
end

else begin
case(current_state)

IDLE: begin
ss <= 1;
done <= 0;
sclk <= 0;
end

LOAD: begin
tx_shift_reg <= tx_data << 1;
rx_shift_reg <= 0;
mosi <= tx_data[max_count];
bit_count <= 0;
ss <= 0;
counter <= 0;
 
end

TRANSFER: begin 

if(counter == divisor-1) begin
sclk <= !sclk;
counter <= 0;
end
else counter <= counter + 1;

if((counter == divisor-1) & !sclk) begin
rx_shift_reg[max_count - bit_count] <= miso;
bit_count <= bit_count + 1;
end

if((counter == divisor-1) & sclk) begin
mosi <= tx_shift_reg[max_count];
tx_shift_reg <= tx_shift_reg << 1;
end

end

DONE: begin 
rx_data <= rx_shift_reg;
done <= 1;
sclk <= 0;
ss <= 1;
end

default: begin 
ss <= 1;
done <= 0;
sclk <= 0;
end

endcase
end
end

endmodule;

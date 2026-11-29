`default_nettype none
module tt_um_vijayu_async_fifo (
 input wire [7:0] ui_in, input wire [7:0] uio_in,
 output wire [7:0] uo_out, output wire [7:0] uio_out,
 output wire [7:0] uio_oe, input wire ena, clk, rst_n
);
 wire rd_clk = uio_in[0];
 wire reset = !rst_n;
 (* async_reg = "true" *) reg [1:0] wr_release, rd_release;
 always @(posedge clk or posedge reset)
   if (reset) wr_release <= 0; else wr_release <= {wr_release[0],1'b1};
 always @(posedge rd_clk or posedge reset)
   if (reset) rd_release <= 0; else rd_release <= {rd_release[0],1'b1};
 wire wr_rst = !wr_release[1];
 wire rd_rst = !rd_release[1];
 wire full, empty;
 async_fifo fifo(.wr_clk(clk), .rd_clk(rd_clk), .wr_rst(wr_rst), .rd_rst(rd_rst),
   .wr_en(uio_in[1] & ena), .rd_en(uio_in[2] & ena), .din(ui_in), .dout(uo_out), .full(full), .empty(empty));
 assign uio_out = {3'b000,empty,full,3'b000};
 assign uio_oe = 8'h18;
 wire unused = &{uio_in[7:3],1'b0};
endmodule

module async_fifo(input wire wr_clk, rd_clk, wr_rst, rd_rst, wr_en, rd_en,
 input wire [7:0] din, output reg [7:0] dout, output reg full, empty);
 reg [7:0] mem [0:3];
 reg [2:0] wb, wg, rb, rg;
 (* async_reg = "true" *) reg [2:0] rg1, rg2, wg1, wg2;
 wire push = wr_en && !full && !wr_rst;
 wire pop = rd_en && !empty && !rd_rst;
 wire [2:0] wb_next = wb + {2'b00,push};
 wire [2:0] rb_next = rb + {2'b00,pop};
 wire [2:0] wg_next = wb_next ^ (wb_next >> 1);
 wire [2:0] rg_next = rb_next ^ (rb_next >> 1);
 always @(posedge wr_clk or posedge wr_rst) begin
   if (wr_rst) begin wb <= 0; wg <= 0; full <= 0; rg1 <= 0; rg2 <= 0; end
   else begin
     wb <= wb_next; wg <= wg_next;
     rg1 <= rg; rg2 <= rg1;
     full <= (wg_next == {~rg2[2:1],rg2[0]});
   end
 end
 always @(posedge rd_clk or posedge rd_rst) begin
   if (rd_rst) begin rb <= 0; rg <= 0; empty <= 1; wg1 <= 0; wg2 <= 0; dout <= 0; end
   else begin
     rb <= rb_next; rg <= rg_next;
     wg1 <= wg; wg2 <= wg1;
     empty <= (rg_next == wg2);
     if (pop) dout <= mem[rb[1:0]];
   end
 end
 always @(posedge wr_clk) if (push) mem[wb[1:0]] <= din;
endmodule
`default_nettype wire

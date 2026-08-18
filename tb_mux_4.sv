`timescale 1ns/1ps

module tb_mux_4;
  logic [31:0] a, b, c, d;
  logic [1:0]  sel;
  logic [31:0] muxOut;

  mux_4 dut(.f(muxOut), .a(a), .b(b), .c(c), .d(d), .sel(sel));

  initial begin
    $monitor("%0t: sel = %b | a = %h | b = %h | c = %h | d = %h | muxOut = %h",
              $time, sel, a, b, c, d, muxOut);

    sel = 2'b00;

    repeat (4) begin

      if (sel == 2'b00) begin
        a = 32'h00000000;
        b = 32'h01010101;
        c = 32'h00111100;
        d = 32'h11000011;
      end
      else if (sel == 2'b01) begin
        a = 32'h11111111;
        b = 32'h02020202;
        c = 32'h00222200;
        d = 32'h22000022;
      end
      else if (sel == 2'b10) begin
        a = 32'h22222222;
        b = 32'h03030303;
        c = 32'h00333300;
        d = 32'h33000033;
      end
      else begin
        a = 32'h33333333;
        b = 32'h04040404;
        c = 32'h00444400;
        d = 32'h44000044;
      end
      #10;
      sel = sel + 1;
    end
    $stop;
  end
endmodule: tb_mux_4

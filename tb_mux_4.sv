`timescale 1ns/1ps

module tb_mux_4;
  logic [31:0] a, b, c, d;
  logic [1:0]  sel;
  logic [31:0] muxOut;

  mux_4 dut(.f(muxOut), .a(a), .b(b), .c(c), .d(d), .sel(sel));

  initial begin
    $monitor("%0t: sel = %b | a = %h | b = %h | c = %h | d = %h | muxOut = %h",
              $time, sel, a, b, c, d, muxOut);

    a = 32'hAAAAAAAA;
    b = 32'hBBBBBBBB;
    c = 32'hCCCCCCCC;
    d = 32'hDDDDDDDD;

    for (sel = 2'b00; sel != 2'b11; sel++) #10;
    if (sel == 2'b11) begin
      a = 32'h11111111;
      b = 32'h22222222;
      c = 32'h33333333;
      d = 32'h44444444;
    end else if (sel == 2'b10) begin
      a = 32'h55555555;
      b = 32'h66666666;
      c = 32'h77777777;
      d = 32'h88888888;
    end else if (sel == 2'b01) begin
      a = 32'h99999999;
      b = 32'hAAAAAAAA;
      c = 32'hBBBBBBBB;
      d = 32'hCCCCCCCC;
    end else if (sel == 2'b00) begin
      a = 32'hDDDDDDDD;
      b = 32'hEEEEEEEE;
      c = 32'hFFFFFFFF;
      d = 32'h00000000;
    end
    #10 sel = 2'b11; #10;
    $stop;
  end

endmodule: tb_mux_4

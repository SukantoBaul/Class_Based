
`include "interface.sv"
`include "test.sv"


module tb_top;

  intf i_ntff();
  test t1 (i_ntff);

  ADDER_4BIT A1 (.A(i_ntff.A), .B(i_ntff.B), .SUM(i_ntff.SUM), .CARRYOUT(i_ntff.CARRYOUT));

  initial
  begin
    $dumpfile ("dump.vcd");
    $dumpvars;
  end

endmodule

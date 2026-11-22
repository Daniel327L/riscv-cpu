// alu.v
// ---------------------------------------------------------------------------
// Arithmetic Logic Unit for the RV32I single-cycle core.
//Purpose of ALU is to execute arithmetic operations on 2 inputs and return an output
//
// The `alu_op` encoding below is the contract the rest of the datapath relies
// on. alu_control.v produces these codes; do not change them without also
// updating alu_control.v and tb/tb_alu.v.
//
//   alu_op   operation        notes
//   ------   ---------        -----
//   4'b0000  ADD              a + b
//   4'b0001  SUB              a - b
//   4'b0010  AND              a & b
//   4'b0011  OR               a | b
//   4'b0100  XOR              a ^ b
//   4'b0101  SLL              a << b[4:0]        (shift amount = low 5 bits)
//   4'b0110  SRL              a >> b[4:0]        (logical, zero-fill)
//   4'b0111  SRA              a >>> b[4:0]       (arithmetic, sign-fill), used for preserving sign for signed number
//   4'b1000  SLT              (signed)   result = ($signed(a) < $signed(b)) ? 1 : 0
//   4'b1001  SLTU             (unsigned) result = (a < b) ? 1 : 0
//
// `zero` must be 1 exactly when `result` == 0 (used by branch logic).
// ---------------------------------------------------------------------------

module alu import riscv_pkg::*; #(
    parameter int WIDTH = 32
) (
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    input  alu_e alu_op,
    output logic  [WIDTH-1:0] result,
    output logic zero
);

always_comb begin //combinational, level sensitive like latches
    case(alu_op) //parallel and faster than just if-else
        alu_add: result = a+b; //block assignment since it's combinational
        alu_sub: result = a-b;
        alu_and: result = a&b;
        alu_or: result = a|b;
        alu_xor: result = a^b;
        alu_sll: result = a<<b[4:0]; //can only shift 32 bits at most
        alu_srl: result = a>>b[4:0];
        alu_sra: result = $signed(a)>>>b[4:0]; //fill vacated bits with the sign bits
        alu_slt: result = $signed(a) < $signed(b) ? '1 : '0; //32'd mactches wdith of result, d for decimal  
        alu_sltu: result = a < b ? '1 : '0; 
        default: result = '0; //automatically sized 
    endcase
end

    assign zero = (result == '0);

endmodule

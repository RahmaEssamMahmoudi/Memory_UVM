
import uvm_pkg::*;
import mem_pkg::*;
`include "uvm_macros.svh"

//------------------------------------------------------
// Coverage Collector
//------------------------------------------------------
class mem_coverage extends uvm_subscriber #(mem_seq_item);

  `uvm_component_utils(mem_coverage)

  // Variables used for coverage sampling
  mem_op_e                  sampled_op;
  logic [ADDR_WIDTH-1:0]    sampled_address;

  // Covergroup
  covergroup mem_cg;

    // Cover the different memory operations
    cp_operation: coverpoint sampled_op {
      bins write_op = {MEM_WRITE};
      bins read_op  = {MEM_READ};
      bins idle_op  = {MEM_IDLE};
    }

    // Cover the memory address range
    cp_address: coverpoint sampled_address {
      bins low_addr  = {[0:15]};
      bins high_addr = {[16:63]};
    }

    // Check combinations between operation and address
    operation_address_cross: cross cp_operation, cp_address;

  endgroup

  // Constructor
  function new(string name = "mem_coverage",
               uvm_component parent = null);

    super.new(name, parent);

    mem_cg = new();

  endfunction

  // Receive transactions and sample coverage
  function void write(mem_seq_item t);

    sampled_op      = t.op;
    sampled_address = t.address;

    mem_cg.sample();

  endfunction

endclass : mem_coverage

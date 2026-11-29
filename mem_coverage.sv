class mem_coverage extends uvm_subscriber #(mem_seq_item);
  `uvm_component_utils(mem_coverage)
  mem_seq_item t_cov;

  covergroup mem_cg;
    cp_op   : coverpoint t_cov.op { bins wr = {MEM_WRITE}; bins rd = {MEM_READ}; bins rw = {MEM_RW};bins idle_op  = {MEM_IDLE}; }
    cp_addr : coverpoint t_cov.address {
      bins first = {0};
      bins low   = {[1:15]};
      bins mid   = {[16:47]};
      bins high  = {[48:62]};
      bins last  = {63};
    }
    cp_op_trans : coverpoint t_cov.op {
      bins wr_wr = (MEM_WRITE => MEM_WRITE);
      bins wr_rd = (MEM_WRITE => MEM_READ);
      bins rd_wr = (MEM_READ  => MEM_WRITE);
      bins rd_rd = (MEM_READ  => MEM_READ);
      bins idle_wr = (MEM_IDLE => MEM_WRITE);
      bins idle_rd = (MEM_IDLE => MEM_READ);
      bins wr_idle = (MEM_WRITE => MEM_IDLE);
      bins rd_idle = (MEM_READ  => MEM_IDLE);
    }
    op_x_addr : cross cp_op, cp_addr;
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    mem_cg = new();
  endfunction

  function void write(mem_seq_item t);
    t_cov = t;
    mem_cg.sample();
  endfunction
endclass

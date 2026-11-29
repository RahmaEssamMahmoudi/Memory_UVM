
class mem_agent extends uvm_agent;

  // Factory Registration
  `uvm_component_utils(mem_agent)

  // Components
  mem_sequencer sequencer;
  mem_driver    driver;
  mem_monitor   monitor;
uvm_analysis_export #(mem_seq_item) analysis_export;

  `uvm_component_utils(mem_monitor)

  function new(string name, uvm_component parent);
    super.new(name, parent);
    analysis_export = new("analysis_export", this);
  endfunction

  

  // Build Phase
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    // Monitor is always created
    monitor = mem_monitor::type_id::create("monitor", this);

    // Create Driver and Sequencer only if Active
    if (get_is_active() == UVM_ACTIVE) begin

      driver = mem_driver::type_id::create("driver", this);

      sequencer = mem_sequencer::type_id::create("sequencer", this);

    end

  endfunction

  // Connect Phase
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    // Connect Driver with Sequencer only if Active
    if (get_is_active() == UVM_ACTIVE) begin

      driver.seq_item_port.connect(sequencer.seq_item_export);

    end

  endfunction

endclass

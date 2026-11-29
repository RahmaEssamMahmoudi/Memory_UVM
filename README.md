 Memory Design & UVM Verification

1. Project Overview
This project involves designing a synchronous 32-bit memory with 64 storage locations using SystemVerilog and developing a UVM-based verification environment to validate its functionality and ensure correct operation,also use TLM to connect components with each other  .

 2. Memory Design Specifications

 Parameter                 Description 

Data Width                 32 bits 
Memory Depth               64 locations 
Address Width              6 bits 
Clock                      Positive edge triggered 
Reset                      Active-low asynchronous reset 
Operations                 Read and Write and IDLE

 Design Features
- Synchronous memory read and write operations.
- Active-low asynchronous reset for output signals.
- Write operation has priority over read operation.
- Valid output signal to indicate successful read operations.

 3. UVM Verification Environment

The verification environment is developed using UVM and consists of:

- Sequence Item : Defines memory transactions.
- Sequence : Generates read and write transactions.
- Sequencer : Controls transaction flow.
- Driver : Drives transactions to the DUT.
- Monitor : Observes DUT signals and collects transactions.
- Agent : Groups the driver, sequencer, and monitor .
  through analysis export in agent  connect between monitor and coverage , monitor and scoreboard
 (to avoid using dot operators too much ;as Tight Coupling: Components become dependent on specific hierarchical structures.
                                         Reduced Flexibility: Changing the environment hierarchy may require changing multiple connections.
                                         Poor Reusability: A component becomes harder to reuse in another environment.
                                         Difficult Maintenance: Managing many direct hierarchical references becomes complicated as the testbench grows.).

- Scoreboard : Checks the correctness of memory operations.
- Environment : Integrates the verification components.
- Test : Configures and executes verification scenarios.

 4. TLM Communication

Transaction-Level Modeling (TLM) is used to establish communication between verification components.

- Analysis Ports are used to broadcast monitored transactions.
- Analysis Exports provide transaction connectivity between components.
- The Monitor communicates transactions to the Scoreboard for checking.

 5. Functional Coverage

Functional coverage is implemented to evaluate verification completeness, including:

- Memory operation coverage (Read, Write, and Idle).
- Address coverage across different memory regions.
- Operation transition coverage (Read-to-Read, Read-to-Write, Write-to-Read, and Write-to-Write, IDLE_to_Write, IDLE_to_Read , Write-to-IDLE , Read-to-IDLE ).

 6. Test Scenarios

- Writing data to all memory locations.
- Reading data from all memory locations.
- Checking data integrity through scoreboard comparison.
- Verifying different memory operation sequences and transitions.
- Monitoring functional coverage.

 7. Tools & Technologies

- SystemVerilog
- Universal Verification Methodology (UVM)
- Transaction-Level Modeling (TLM)
- QuestaSim

 8. Project Objective

To develop a structured UVM-based verification environment that validates memory functionality, checks data integrity, and measures functional coverage and connect components with each other using ports and exports and analysis port ( TLM ) .

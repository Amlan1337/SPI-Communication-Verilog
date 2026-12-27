# SPI-Communication-Verilog
Implemented Serial Peripheral Interface communication protocol for one master and one slave in Verilog. Designed for Master.
Used e yantra 2026-2027 logic quest theme test benches for simulation and verification.
An SPI master written in Verilog for an Intel Cyclone IV E FPGA (EP4CE22F17C6). It passes its testbench in Icarus Verilog simulation.

# Concept
In an electronic system, different components may need to share data with each other for the proper functioning of the system and this exchange of data needs a set of rules for smooth communication and prevention of data loss, which why different communication protocol exist. One of those communication protocol is Serial Peripheral Interface (SPI). It is a type of star communication protocol in which there is one master and several slaves and there is a data exchange only between master and slaves. The master decides when to intiate a data transfer and with which slave. In this project the design is coded in Verilog for master and it's one slave.

# Work Flow
A two-state machine: idle and transfer.
Pulsing start pulls cs_out low, raises busy and puts the MSB on MOSI.
A counter divides the 50 MHz clock to make SCLK.
On each rising SCLK edge a bit is read from MISO; on each falling edge the next bit goes out on MOSI, with MSB first in both cases.
After the last bit, rx_data is updated, cs_out goes high and busy falls.

# Simulation
Quartus Prime Lite 20.1 with ModelSim: open spi_master.qpf, compile, then choose Tools > Run Simulation Tool > RTL Simulation.

Icarus Verilog: bash run_sim.sh

# Limitations
The PWM design uses a divided signal as a clock; a clock enable would be better practice on real hardwar
# Credits
Tamanna Kumari,Priyanshu Singh, Pranjal Singh, Amlan Mishra. Starter code and testbench are from e-Yantra ([theme repository](https://github.com/eYantra-Robotics-Competition/eYRC_26-27_Logic-Quest)); file and module names were changed here.

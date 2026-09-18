
package spi_test_pkg;

//import uvm_pkg.sv
	import uvm_pkg::*;
//include uvm_macros.sv

	`include "uvm_macros.svh"

	`include "apb_agt_config.sv"
	`include "spi_agt_config.sv"
	`include "spi_env_config.sv"

	`include "apb_xtn.sv"
	`include "apb_driver.sv"
	`include "apb_monitor.sv"
	`include "apb_sequencer.sv"
	`include "apb_agent.sv"
	`include "apb_agt_top.sv"
	`include "apb_seqs.sv"

	`include "spi_xtn.sv"
	`include "spi_driver.sv"
	`include "spi_monitor.sv"
	`include "spi_sequencer.sv"
	`include "spi_agent.sv"
	`include "spi_agt_top.sv"
	`include "spi_seqs.sv"
	
	`include "spi_sb.sv"
	`include "spi_env.sv"
	`include "spi_test.sv"
	
endpackage

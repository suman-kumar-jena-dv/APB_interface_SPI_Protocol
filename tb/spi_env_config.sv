class spi_env_config extends uvm_object;

	`uvm_object_utils(spi_env_config);

	bit has_functional_coverage;
	bit has_scoreboard;
	bit has_apb_agent;
	bit has_spi_agent;
	int no_of_apb_agent;
	int no_of_spi_agent;

	apb_agt_config apb_agt_cfg;
	spi_agt_config spi_agt_cfg;
	

	function new(string name="spi_env_config");
		super.new(name);
	endfunction

endclass

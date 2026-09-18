class spi_agt_config extends uvm_object;
	`uvm_object_utils(spi_agt_config)

	uvm_active_passive_enum is_active=UVM_ACTIVE;
	virtual spi_if vif;
	
	function new(string name="spi_agt_config");
		super.new(name);
	endfunction
endclass

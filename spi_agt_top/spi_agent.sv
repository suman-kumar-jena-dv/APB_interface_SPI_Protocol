class spi_agent extends uvm_agent;
	`uvm_component_utils(spi_agent)
	
	spi_sequencer spi_seqrh;
	spi_driver spi_drvh;
	spi_monitor spi_monh;

	spi_agt_config spi_agt_cfg;

	function new(string name="spi_agent",uvm_component parent);	
		super.new(name,parent);
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db #(spi_agt_config)::get(this,"","spi_agt_config",spi_agt_cfg))
			`uvm_fatal(get_type_name(),"can not get(),have you set() it?")
			spi_monh=spi_monitor::type_id::create("spi_monh",this);
			if(spi_agt_cfg.is_active==UVM_ACTIVE)
			begin
				spi_drvh=spi_driver::type_id::create("spi_drvh",this);
				spi_seqrh=spi_sequencer::type_id::create("spi_seqrh",this);
			end
	endfunction

	function void connect_phase(uvm_phase phase);
		if(spi_agt_cfg.is_active==UVM_ACTIVE)
		begin
			spi_drvh.seq_item_port.connect(spi_seqrh.seq_item_export);
		end
	endfunction

endclass

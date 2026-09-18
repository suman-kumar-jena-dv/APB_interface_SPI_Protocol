class spi_env extends uvm_env;
	`uvm_component_utils(spi_env)
	
	apb_agt_top apb_agt_toph;
	spi_agt_top spi_agt_toph;
	spi_sb sbh;

	spi_env_config spi_env_cfg;

	function new(string name="spi_env",uvm_component parent);
		super.new(name,parent);
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

		if(!uvm_config_db #(spi_env_config)::get(this,"","spi_env_config",spi_env_cfg))
			`uvm_fatal(get_type_name(),"can not get(),have you set() it?")
                
		if(spi_env_cfg.has_apb_agent)
		begin
			apb_agt_toph=apb_agt_top::type_id::create("apb_agt_toph",this);			
			uvm_config_db #(apb_agt_config)::set(this,"*","apb_agt_config",spi_env_cfg.apb_agt_cfg);
		end

		if(spi_env_cfg.has_spi_agent)
		begin
			spi_agt_toph=spi_agt_top::type_id::create("spi_agt_toph",this);
			uvm_config_db #(spi_agt_config)::set(this,"*","spi_agt_config",spi_env_cfg.spi_agt_cfg);
		end
		
		if(spi_env_cfg.has_scoreboard)
			sbh=spi_sb::type_id::create("sbh",this);
	endfunction

	function void connect_phase(uvm_phase phase);
		apb_agt_toph.apb_agth.apb_monh.monitor_port.connect(sbh.fifo_apbh.analysis_export);
		spi_agt_toph.spi_agth.spi_monh.monitor_port.connect(sbh.fifo_spih.analysis_export);
	endfunction

endclass

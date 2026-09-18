class apb_monitor extends uvm_monitor;
	`uvm_component_utils(apb_monitor)
	
	apb_agt_config apb_agt_cfg;
	virtual apb_if.APB_MON_MP vif;
	uvm_analysis_port #(apb_xtn)monitor_port;
	//apb_xtn data2send;

	function new(string name="apb_monitor",uvm_component parent);
		super.new(name,parent);
		monitor_port=new("monitor_port",this);
		//data2send=apb_xtn::type_id::create("data2send");
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db #(apb_agt_config)::get(this,"","apb_agt_config",apb_agt_cfg))
			`uvm_fatal(get_type_name(),"can not get(),have you() set() it?")
	endfunction

	function void connect_phase(uvm_phase phase);
		vif=apb_agt_cfg.vif;
	endfunction

	task run_phase(uvm_phase phase);
		//@(vif.apb_mon_cb)
		forever
			collect_data();
	endtask

	task collect_data();
		apb_xtn data2send;
		data2send=apb_xtn::type_id::create("data2send");
		@(vif.apb_mon_cb);
		wait((vif.apb_mon_cb.PENABLE_i) && (vif.apb_mon_cb.PREADY_o));
		data2send.PRESETn=vif.apb_mon_cb.PRESETn;
		data2send.PADDR=vif.apb_mon_cb.PADDR_i;
		data2send.PWRITE=vif.apb_mon_cb.PWRITE_i;
		data2send.PSEL=vif.apb_mon_cb.PSEL_i;
		data2send.PENABLE=vif.apb_mon_cb.PENABLE_i;
		data2send.PSLVERR=vif.apb_mon_cb.PSLVERR_o;
                data2send.PREADY=vif.apb_mon_cb.PREADY_o;

		if(data2send.PWRITE)
			data2send.PWDATA=vif.apb_mon_cb.PWDATA_i;
		else
			data2send.PRDATA=vif.apb_mon_cb.PRDATA_o;
			//data2send.PSLVERR=vif.apb_mon_cb.PSLVERR_o;
			//data2send.PREADY=vif.apb_mon_cb.PREADY_o;
	`uvm_info(get_type_name(),$sformatf("apb_monitor captured transactions is \n %s",data2send.sprint()),UVM_LOW)
	
			monitor_port.write(data2send);
			@(vif.apb_mon_cb);
	endtask
	

endclass

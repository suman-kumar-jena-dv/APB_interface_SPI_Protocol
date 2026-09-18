class apb_driver extends uvm_driver #(apb_xtn);
	`uvm_component_utils(apb_driver)
	
	apb_agt_config apb_agt_cfg;
	virtual apb_if.APB_DRV_MP vif;

	function new(string name="apb_driver",uvm_component parent);
		super.new(name,parent);
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db #(apb_agt_config)::get(this,"","apb_agt_config",apb_agt_cfg))
			`uvm_fatal(get_type_name(),"can not get() have you set() it?")
	endfunction

	function void connect_phase(uvm_phase phase);
		vif=apb_agt_cfg.vif;
	endfunction

	task run_phase(uvm_phase phase);
		@(vif.apb_drv_cb);
		vif.apb_drv_cb.PRESETn<=1'b0;

		repeat(3)
			begin
				@(vif.apb_drv_cb);
				vif.apb_drv_cb.PRESETn<=1'b1;
			end

		forever
			begin
				seq_item_port.get_next_item(req);
				send_to_dut(req);
				seq_item_port.item_done();
			end
	endtask

	task send_to_dut(apb_xtn xtn);
		@(vif.apb_drv_cb);
		//vif.apb_drv_cb.PRESETn<=1'b1;
		vif.apb_drv_cb.PADDR_i<=xtn.PADDR;
		vif.apb_drv_cb.PWRITE_i<=xtn.PWRITE;
		vif.apb_drv_cb.PSEL_i<=1'b1;
		vif.apb_drv_cb.PENABLE_i<=1'b0;

		if(xtn.PWRITE)
		vif.apb_drv_cb.PWDATA_i<=xtn.PWDATA;
	
		@(vif.apb_drv_cb);
		vif.apb_drv_cb.PENABLE_i<=1'b1;

		wait(vif.apb_drv_cb.PREADY_o);
	/*do begin
		@(vif.apb_drv_cb);
	end while(vif.apb_drv_cb.PREADY_o!=1'b1);*/
		if(!xtn.PWRITE)
		begin
			xtn.PRDATA=vif.apb_drv_cb.PRDATA_o;
		end
		`uvm_info(get_type_name(),$sformatf("apb_driver sent transactionston dut is \n %s",xtn.sprint()),UVM_LOW)

		vif.apb_drv_cb.PSEL_i<=1'b0;
		vif.apb_drv_cb.PENABLE_i<=1'b0;
	endtask

endclass

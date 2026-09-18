class spi_driver extends uvm_driver #(spi_xtn);
	`uvm_component_utils(spi_driver)
	
	virtual spi_if.SPI_DRV_MP vif;
	spi_agt_config spi_agt_cfg;

	bit [7:0]ctrl;
	bit cpol;
	bit cphase;
	bit lsbfe;

	function new(string name="spi_driver",uvm_component parent);
		super.new(name,parent);
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db #(spi_agt_config)::get(this,"","spi_agt_config",spi_agt_cfg))
			`uvm_fatal(get_type_name(),"can not get() have you set() it?")
	endfunction

	function void connect_phase(uvm_phase phase);
		vif=spi_agt_cfg.vif;
	endfunction

	task run_phase(uvm_phase phase);
		forever
			begin
				seq_item_port.get_next_item(req);
				send_to_dut(req);
				seq_item_port.item_done();
			end
	endtask

	task send_to_dut(spi_xtn xtn);
		if(!uvm_config_db #(bit[7:0])::get(this,"","bit[7:0]",ctrl))
			`uvm_fatal(get_type_name(),"can not get() ctrl from uvm_config_db have you set it?")

		`uvm_info(get_type_name(),$sformatf("the ctrl value is %0b",ctrl),UVM_LOW)

		cpol=ctrl[3];
		cphase=ctrl[2];
		lsbfe=ctrl[0];

		wait(!vif.spi_drv_cb.ss_o)
		$display("spi_drv");
		begin
			if(lsbfe)
			begin
				if((!cpol) && (!cphase))
				begin
					vif.spi_drv_cb.miso_i<=xtn.MISO[0];
					for(int i=1;i<=7;i++)
					begin
						@(negedge vif.spi_drv_cb.sclk_o);
						vif.spi_drv_cb.miso_i<=xtn.MISO[i];
					end
				end
		
				else if((!cpol) && (cphase))
				begin
					for(int i=0;i<=7;i++)
					begin
						@(posedge vif.spi_drv_cb.sclk_o);
						vif.spi_drv_cb.miso_i<=xtn.MISO[i];
					end
				end


				else if((cpol) && (!cphase))
				begin
					vif.spi_drv_cb.miso_i<=xtn.MISO[0];
					for(int i=1;i<=7;i++)
					begin
						@(posedge vif.spi_drv_cb.sclk_o);
						vif.spi_drv_cb.miso_i<=xtn.MISO[i];
					end
				end

				else//cpol=1,cphase=1
				begin
					for(int i=0;i<=7;i++)
					begin
						@(negedge vif.spi_drv_cb.sclk_o);
						vif.spi_drv_cb.miso_i<=xtn.MISO[i];
						end
				end

			end
			else//lsb=0,means msb
			begin
				if((!cpol) && (!cphase))
				begin
					vif.spi_drv_cb.miso_i<=xtn.MISO[7];
					for(int i=6;i>=0;i--)
					begin
						@(negedge vif.spi_drv_cb.sclk_o);
						vif.spi_drv_cb.miso_i<=xtn.MISO[i];
					end
				end
		
				else if((!cpol) && (cphase))
				begin
					for(int i=7;i>=0;i--)
					begin
						@(posedge vif.spi_drv_cb.sclk_o);
						vif.spi_drv_cb.miso_i<=xtn.MISO[i];
					end
				end


				else if((cpol) && (!cphase))
				begin
					vif.spi_drv_cb.miso_i<=xtn.MISO[7];
					for(int i=6;i>=0;i--)
					begin
						@(posedge vif.spi_drv_cb.sclk_o);
						vif.spi_drv_cb.miso_i<=xtn.MISO[i];
					end
				end

				else//cpol=1,cphase=1
				begin
					for(int i=7;i>=0;i--)
					begin
						@(negedge vif.spi_drv_cb.sclk_o);
						vif.spi_drv_cb.miso_i<=xtn.MISO[i];
					end
				end
			end
		end

		`uvm_info(get_type_name(),$sformatf("SPI driver sent xtn \n %s",xtn.sprint()),UVM_LOW)
	endtask
	
endclass

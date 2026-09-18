class spi_monitor extends uvm_monitor;
	`uvm_component_utils(spi_monitor)

	virtual spi_if.SPI_MON_MP vif;
	spi_agt_config spi_agt_cfg;
	uvm_analysis_port #(spi_xtn)monitor_port;
	spi_xtn data2send;
	bit [7:0]ctrl;
	bit cpol;
	bit cphase;
	bit lsbfe;

	function new(string name="spi_monitor",uvm_component parent);
		super.new(name,parent);
		monitor_port=new("monitor_port",this);
		//data2send=spi_xtn::type_id::create("data2send");		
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
				collect_data();
			end
	endtask

	task collect_data();
		data2send=spi_xtn::type_id::create("data2send");
		
		if(!uvm_config_db #(bit[7:0])::get(this,"","bit[7:0]",ctrl))
			`uvm_fatal(get_type_name(),"can not get() ctrl from uvm_config_db,have you set() it?")

		cpol=ctrl[3];
		cphase=ctrl[2];
		lsbfe=ctrl[0];
	
		wait(!vif.spi_mon_cb.ss_o)
		begin
			if(lsbfe)
			begin
				if((!cpol) && (!cphase) || (cpol) && (cphase))
				begin
					for(int i=0;i<=7;i++)
					begin
						@(posedge vif.spi_mon_cb.sclk_o);
						data2send.MOSI[i]=vif.spi_mon_cb.mosi_o;
						data2send.MISO[i]=vif.spi_mon_cb.miso_i;
						data2send.SS=vif.spi_mon_cb.ss_o;
					end
				end

		
				else //if((!cpol) && (cphase) || (cpol) && (!cphase))
				begin
					for(int i=0;i<=7;i++)
					begin
						@(negedge vif.spi_mon_cb.sclk_o);
						data2send.MOSI[i]=vif.spi_mon_cb.mosi_o;
						data2send.MISO[i]=vif.spi_mon_cb.miso_i;
                                                data2send.SS=vif.spi_mon_cb.ss_o;

					end
				end
			end

			else//msb is selected
			begin
				if((!cpol) && (!cphase) || (cpol) && (cphase))
				begin
					for(int i=7;i>=0;i--)
					begin
						@(posedge vif.spi_mon_cb.sclk_o);
						data2send.MOSI[i]=vif.spi_mon_cb.mosi_o;
						data2send.MISO[i]=vif.spi_mon_cb.miso_i;
                                                data2send.SS=vif.spi_mon_cb.ss_o;

					end
				end

		
				else if((!cpol) && (cphase) || (cpol) && (!cphase))
				begin
					for(int i=7;i>=0;i--)
					begin
						@(negedge vif.spi_mon_cb.sclk_o);
						data2send.MOSI[i]=vif.spi_mon_cb.mosi_o;
						data2send.MISO[i]=vif.spi_mon_cb.miso_i;
                                                data2send.SS=vif.spi_mon_cb.ss_o;

					end
				end
			end
		end	
		`uvm_info(get_type_name(),$sformatf("SPI MONITOR collectedtransactions \n %s",data2send.sprint()),UVM_LOW)
		monitor_port.write(data2send);
		@(vif.spi_mon_cb);
	endtask


endclass

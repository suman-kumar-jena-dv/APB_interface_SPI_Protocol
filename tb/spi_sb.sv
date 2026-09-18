class spi_sb extends uvm_scoreboard;
	`uvm_component_utils(spi_sb)

	uvm_tlm_analysis_fifo #(apb_xtn)fifo_apbh;
	uvm_tlm_analysis_fifo #(spi_xtn)fifo_spih;

	spi_env_config spi_env_cfg;
	apb_xtn a_xtn;
	spi_xtn s_xtn;

	apb_xtn apb_cov_data;
	spi_xtn spi_cov_data;

	int data_verified_cnt;

	//covergroup
	covergroup apb_cover_group;
		option.per_instance=1;
		RESET:coverpoint apb_cov_data.PRESETn{bins rst={0,1};}
		ADDR:coverpoint apb_cov_data.PADDR{bins addr={0,1,2,3,5};}
		SEL:coverpoint apb_cov_data.PSEL {bins rst={0,1};}
		ENABLE:coverpoint apb_cov_data.PENABLE {bins en={0,1};}
		WRITE:coverpoint apb_cov_data.PWRITE {bins wr[]={0,1};}
		READY:coverpoint apb_cov_data.PREADY {bins rdy={0,1};}
		ERROR:coverpoint apb_cov_data.PSLVERR {bins err={0,1};}
		WDATA:coverpoint apb_cov_data.PWDATA {bins wdata_low={[8'h00:8'h7f]};
							bins wdata_high={[8'h80:8'hff]};}
		RDATA:coverpoint apb_cov_data.PRDATA {bins rdata_low={[8'h00:8'h7f]};
							bins rdata_high={[8'h80:8'hff]};}
		selx_enable:cross SEL,ENABLE;
		selx_enablex_ready:cross SEL,ENABLE,READY;
	endgroup

	covergroup spi_cover_group;
		option.per_instance=1;
		SLAVE_SELECT:coverpoint spi_cov_data.SS{bins ss={0,1};}
		MISO_DATA:coverpoint spi_cov_data.MISO{bins miso_low={[8'h00:8'h7f]};
							bins miso_high={[8'h80:8'hff]};}
		MOSI_DATA:coverpoint spi_cov_data.MOSI{bins mosi_low={[8'h00:8'h7f]};
							bins mosi_high={[8'h80:8'hff]};}
	endgroup

	function new(string name="spi_sb",uvm_component parent);
		super.new(name,parent);
		//a_xtn=new();
		//s_xtn=new();

		apb_cover_group=new();
		spi_cover_group=new();
	endfunction

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_config_db #(spi_env_config)::get(this,"","spi_env_config",spi_env_cfg))	
			`uvm_fatal(get_type_name(),"can not get(),have you set() it?")	
		

		fifo_apbh=new("fifo_apbh",this);
		
		fifo_spih=new("fifo_spih",this);
	endfunction


	task run_phase(uvm_phase phase);
		fork
		begin
			forever
			begin
				// $display("comparison");

				fifo_apbh.get(a_xtn);
				apb_cov_data=new a_xtn;
				apb_cover_group.sample();

				/*$display("================scoreboard report=====================");
				$display("functional coverage= %0.2f",apb_cover_group.get_coverage());
				$display("========================================================");*/
				`uvm_info(get_type_name(),$sformatf("scoreboard apb_xtn =\n %s",a_xtn.sprint()),UVM_LOW)
				compare_data();
			end
	
		end
		
		begin
			forever
			begin
				fifo_spih.get(s_xtn);
				spi_cov_data=new s_xtn;
				spi_cover_group.sample();
				`uvm_info(get_type_name(),$sformatf("scoreboard spi_xtn =\n %s",s_xtn.sprint()),UVM_LOW)
				compare_data_spi();
				// $display("comparison");

			end

		end
		join
	endtask

	//$display("comparison");
	task compare_data();
		wait(a_xtn!=null);
		wait(s_xtn!=null);

 		if((a_xtn.PWRITE) && (a_xtn.PADDR==3'b101))
		begin
			$display("**********************scoreboard report*********************");
			if(a_xtn.PWDATA==s_xtn.MOSI)
		
				`uvm_info(get_type_name(),"MOSI data comparison successfull",UVM_LOW)
			else begin
				`uvm_error(get_type_name(),"MOSI data comparison failed")
				$display("pwdata=%0b,mosi=%0b",a_xtn.PWDATA,s_xtn.MOSI);
				end
			//`uvm_info(get_type_name(),$sformatf("PWDATA=%b",a_xtn.PWDATA),UVM_LOW)
			//`uvm_info(get_type_name(),$sformatf("MOSI=%b",a_xtn.MOSI),UVM_LOW))
			 `uvm_info(get_type_name(),$sformatf("scoreboard : \n apb_xtn= \n%s,\n spi_xtn= \n%s",a_xtn.sprint(),s_xtn.sprint()),UVM_LOW)

			$display("****************************************");
		end
	endtask


	task compare_data_spi();
		//wait(a_xtn!=null);
		//wait(s_xtn!=null);
	
		 if(!a_xtn.PWRITE && (a_xtn.PADDR==3'b101))
                begin
			$display("comparison");
                        $display("**********************scoreboard report*********************");
                        if(a_xtn.PRDATA==s_xtn.MISO)
                     
                                `uvm_info(get_type_name(),"MISO data comparison successfull",UVM_LOW)
                        else begin
                                `uvm_error(get_type_name(),"MISO data comparison failed")
				$display("prdata=%0b,miso=%0b",a_xtn.PRDATA,s_xtn.MISO);
				end
		
			`uvm_info(get_type_name(),$sformatf("scoreboard : \n apb_xtn= \n%s,\n spi_xtn= \n%s",a_xtn.sprint(),s_xtn.sprint()),UVM_LOW)
        	        $display("****************************************");
        	end
		data_verified_cnt++;	
	endtask
endclass



































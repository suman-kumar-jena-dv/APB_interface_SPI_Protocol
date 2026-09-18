class spi_seq1 extends uvm_sequence #(spi_xtn);
	
	`uvm_object_utils(spi_seq1)
	
	function new(string name="spi_seq1");
		super.new(name);
	endfunction

	task body();
		//super.body();
		//repeat(5)
		begin
			req=spi_xtn::type_id::create("req");
			start_item(req);
			assert(req.randomize());
			finish_item(req);
		end
	endtask

endclass

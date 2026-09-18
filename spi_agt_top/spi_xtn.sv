
class spi_xtn extends uvm_sequence_item;
	`uvm_object_utils(spi_xtn)
	
	bit SS;
	bit SCLK;
	rand bit [7:0]MISO;
	bit [7:0] MOSI;
	bit spi_interrupt_request_o;

	//function new
	
	function new(string name="spi_xtn");
		super.new(name);
	endfunction:new

	//do_print

	function void do_print(uvm_printer printer);
		super.do_print(printer);
	printer.print_field("SS",this.SS,1,UVM_BIN);
	printer.print_field("MOSI",this.MOSI,8,UVM_BIN);
	printer.print_field("MISO",this.MISO,8,UVM_BIN);
	endfunction:do_print

endclass

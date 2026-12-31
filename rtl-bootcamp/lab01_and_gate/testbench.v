module testbench;
reg a;
reg b;
wire y;
andgate uut(.a(a),.b(b),.y(y));
initial begin 
$display("time=%t a=%0b | b=%0b |y=%0b" ,$time,a,b,y);
$monitor("time=%t a=%0b |b=%0b|y=%0b",$time ,a,b,y);
#10
a=1'b0; b=1'b0; #10;
a=1'b0; b=1'b1; #10;
a=1'b1; b=1'b0; #10;
a=1'b1;b=1'b1;#10;
$finish;
end
initial begin
$dumpfile("and_gate_dump.vcd");
$dumpvars();
end
endmodule

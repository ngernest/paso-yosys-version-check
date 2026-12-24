FROM ubuntu:22.04

# This installs Yosys 0.9
RUN apt-get update && apt-get install -y yosys=0.9-2

# Now, print the help message for each of the Yosys commands we require
# -Q hides the Yosys startup banner ("quiet mode")
# -T hides the Yosys footer when it prints messages

# This works, but is missing the `-noopt` flag, which we need
RUN yosys -Q -T -p 'help proc'

# This works
RUN yosys -Q -T -p 'help async2sync'

# This works
RUN yosys -Q -T -p 'help flatten'

# This doesn't work
RUN yosys -Q -T -p 'help dffunmap'

# This works, but it is missing the `-x` flag, which we need
RUN yosys -Q -T -p 'help write_btor'

# Check a few commands related to reading Verilog 
RUN echo 'module foo; endmodule' > /tmp/foo.v
RUN yosys -q -p 'read_verilog -sv /tmp/foo.v' && echo 'read_verilog -sv works!'
RUN yosys -q -p 'read_verilog -I/tmp /tmp/foo.v' && echo 'read_verilog -I... works!'
RUN yosys -q -p 'read_verilog /tmp/foo.v; hierarchy -top foo' && echo 'hierarchy -top works!'


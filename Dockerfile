FROM ubuntu:22.04

# This installs Yosys 0.9
RUN apt-get update && apt-get install -y yosys

# Prints version number (check to make sure this is 0.9)
RUN yosys -V

# Print the help message for each of the Yosys commands we require
RUN yosys -p 'help proc'
RUN yosys -p 'help async2sync'
RUN yosys -p 'help flatten'
RUN yosys -p 'help dffunmap'
RUN yosys -p 'help write_btor'

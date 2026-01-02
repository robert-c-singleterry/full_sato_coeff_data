#!/bin/csh
#
ifort -traceback -real-size 64 -check all -O0 -c       interpolation_mod.f90
ifort -traceback -real-size 64 -check all -O0 -o quick quick.f90 *.o
#

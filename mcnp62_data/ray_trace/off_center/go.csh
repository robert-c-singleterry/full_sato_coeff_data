#!/bin/csh
#
set veh = "$1"
set rays=1002
#
if ( -e ${veh}.dat ) then
    rm ${veh}.log
    rm ${veh}.out*
    ~/AES/progs/ray                     ${veh}.dat ${veh}.out                      gd_${rays}_rays.dat                >&  ${veh}.log
    rm *_${veh}.xml
    ~/AES/progs/thickness_create        ${veh}.dat ${veh}.out   ${veh}.xml         gd_${rays}_rays.dat     info.dat  >>& ${veh}.log
    rm ${veh}.thkdist
    ~/AES/progs/thickness_distribution  ${veh}.out              ${veh}.thkdist     ${rays}                           >>& ${veh}.log
    rm ${veh}.rt
    ~/AES/progs/rt_create               ${veh}.dat ${veh}.out   ${veh}.rt          gd_${rays}_rays.dat               >>& ${veh}.log
    rm ${veh}.bom
    ~/AES/progs/bom_create                         ${veh}.out   ${veh}.bom                                           >>& ${veh}.log
    rm ${veh}.thk
    ~/AES/progs/write_radical_file      ${veh}.dat ${veh}.out   ${veh}.thk         gd_${rays}_rays.dat               >>& ${veh}.log
else
    echo "No ${veh}.dat file"
endif
#

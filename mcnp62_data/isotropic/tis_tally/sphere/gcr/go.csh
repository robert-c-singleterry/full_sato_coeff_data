#!/bin/csh
#
if ( $1 == 'no' ) then
    source shield.pbs no
else
    rm shield.log
    qsub shield.pbs
endif
#

#!/bin/csh
#
chdir tis_tally
source go.csh $1
chdir ..
#
chdir vac_tally
source go.csh $1
chdir ..
#

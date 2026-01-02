#!/bin/csh
#
chdir spe
source go.csh $1
chdir ..
#
chdir gcr
source go.csh $1
chdir ..
#
chdir gcr00
source go.csh $1
chdir ..
#

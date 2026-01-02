#!/bin/csh
#
chdir cosine
source go.csh $1
chdir ..
#
chdir isotropic
source go.csh $1
chdir ..
#
chdir normal
source go.csh $1
chdir ..
#

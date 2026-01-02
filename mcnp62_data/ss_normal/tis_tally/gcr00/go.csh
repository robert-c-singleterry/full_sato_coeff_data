#!/bin/csh
#
rm db_01.log
qsub db_01.pbs
#
rm db_02.log
qsub db_02.pbs
#
rm db_03.log
qsub db_03.pbs
#
rm db_04.log
qsub db_04.pbs
#
rm db_05.log
qsub db_05.pbs
#
rm median.log
qsub median.pbs
#
rm mean.log
qsub mean.pbs
#

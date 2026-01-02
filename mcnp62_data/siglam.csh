#!/bin/csh
#
foreach angle ( normal cosine isotropic )
foreach mat   ( tis_tally vac_tally )
foreach geo   ( slab sphere )
foreach bc    ( spe gcr gcr00 )
#
set num=`grep -i siglam ${angle}/${mat}/${geo}/${bc}/shield.log | wc --lines`
set nps=`grep -i nps ${angle}/${mat}/${geo}/${bc}/shieldi`
echo "${angle}/${mat}/${geo}/${bc} is $num out of $nps"
#
end
echo ""
end
echo ""
end
echo ""
end
#
foreach angle ( ss_normal )
foreach mat   ( tis_tally vac_tally )
foreach bc    ( spe gcr gcr00 )
#
set num=`grep -i siglam ${angle}/${mat}//${bc}/db_01.log | wc --lines`
set nps=`grep -i nps ${angle}/${mat}/${bc}/db_01i`
echo "${angle}/${mat}/${bc}/db_0<num> is $num out of $nps"
#
end
echo ""
end
echo ""
end
#
foreach angle ( ss_normal )
foreach mat   ( tis_tally vac_tally )
foreach bc    ( spe gcr gcr00 )
#
set num=`grep -i siglam ${angle}/${mat}/${bc}/mean.log | wc --lines`
set nps=`grep -i nps ${angle}/${mat}/${bc}/meani`
echo "${angle}/${mat}/${bc}/mean is $num out of $nps"
#
end
echo ""
end
echo ""
end
#
foreach angle ( ss_normal )
foreach mat   ( tis_tally vac_tally )
foreach bc    ( spe gcr gcr00 )
#
set num=`grep -i siglam ${angle}/${mat}//${bc}/median.log | wc --lines`
set nps=`grep -i nps ${angle}/${mat}/${bc}/mediani`
echo "${angle}/${mat}/${bc}/median is $num out of $nps"
#
end
echo ""
end
echo ""
end
#

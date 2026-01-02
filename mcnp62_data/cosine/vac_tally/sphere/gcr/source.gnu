set terminal postscript color
set output 'source.ps'
set logscale xy
set xlabel 'Energy (MeV)'
set ylabel 'Source Flux (particles/cm^2-MeV)'
#
set title 'Source Proton Flux'
plot \
  'OLTARIS_flu.txt'  u 3:4    t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_h.dat'   u 2:3:4  notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_h.dat'   u 1:3    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Alpha Flux'
plot \
  'OLTARIS_flu.txt'  u 11:12  t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_a.dat'   u 2:3:4  notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_a.dat'   u 1:3    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Li-07 Flux'
plot \
  'OLTARIS_flu.txt'   u 15:16   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:31:32 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:31    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Be-09 Flux'
plot \
  'OLTARIS_flu.txt'   u 19:20   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:39:40 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:39    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source B-11 Flux'
plot \
  'OLTARIS_flu.txt'   u 23:24   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:47:48 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:47    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source C-12 Flux'
plot \
  'OLTARIS_flu.txt'   u 25:26   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:51:52 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:51    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source N-14 Flux'
plot \
  'OLTARIS_flu.txt'   u 29:30   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:59:60 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:59    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source O-16 Flux'
plot \
  'OLTARIS_flu.txt'   u 33:34   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:67:68 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:67    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source F-19 Flux'
plot \
  'OLTARIS_flu.txt'   u 39:40   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:79:80 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:79    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Ne-20 Flux'
plot \
  'OLTARIS_flu.txt'   u 41:42   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:83:84 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:83    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Na-23 Flux'
plot \
  'OLTARIS_flu.txt'   u 47:48   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:95:96 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:95    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Mg-24 Flux'
plot \
  'OLTARIS_flu.txt'   u 49:50     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:99:100  notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:99      t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Al-27 Flux'
plot \
  'OLTARIS_flu.txt'   u 55:56     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:111:112 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:111     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Si-28 Flux'
plot \
  'OLTARIS_flu.txt'   u 57:58     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:115:116 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:115     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source P-29 Flux'
plot \
  'OLTARIS_flu.txt'   u 59:60     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:119:120 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:119     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source S-32 Flux'
plot \
  'OLTARIS_flu.txt'   u 65:66     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:131:132 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:131     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Cl-35 Flux'
plot \
  'OLTARIS_flu.txt'   u 71:72     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:139:140 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:139     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Ar-38 Flux'
plot \
  'OLTARIS_flu.txt'   u 77:78     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:151:152 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:151     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source K-39 Flux'
plot \
  'OLTARIS_flu.txt'   u 79:80     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:159:160 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:159     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Ca-40 Flux'
plot \
  'OLTARIS_flu.txt'   u 81:82     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:163:164 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:163     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Sc-43 Flux'
plot \
  'OLTARIS_flu.txt'   u 87:88     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:175:176 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:175     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Ti-47 Flux'
plot \
  'OLTARIS_flu.txt'   u 95:96     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:191:192 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:191     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source V-49 Flux'
plot \
  'OLTARIS_flu.txt'   u 99:100    t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:199:200 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:199     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Cr-52 Flux'
plot \
  'OLTARIS_flu.txt'   u 105:106   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:211:212 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:211     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Mn-54 Flux'
plot \
  'OLTARIS_flu.txt'   u 109:110   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:219:220 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:219     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Fe-56 Flux'
plot \
  'OLTARIS_flu.txt'   u 113:114   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:227:228 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:227     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Co-57 Flux'
plot \
  'OLTARIS_flu.txt'   u 115:116   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:231:232 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:231     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Ni-58 Flux'
plot \
  'OLTARIS_flu.txt'   u 117:118   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:235:236 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:235     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"

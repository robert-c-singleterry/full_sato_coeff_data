set terminal postscript color
set output 'source.ps'
set logscale xy
set xlabel 'Energy (MeV)'
set ylabel 'Source FLux (particles/cm^2-MeV)'
set title 'Source Proton Flux'
plot \
  'OLTARIS_flu.txt'  u 3:4    t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_h.dat'   u 2:5:6  notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_h.dat'   u 1:5    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Alpha Flux'
plot \
  'OLTARIS_flu.txt'  u 11:12  t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_a.dat'   u 2:5:6  notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_a.dat'   u 1:5    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Li-07 Flux'
plot \
  'OLTARIS_flu.txt'   u 15:16   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:33:34 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:33    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Be-09 Flux'
plot \
  'OLTARIS_flu.txt'   u 19:20   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:41:42 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:41    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source B-11 Flux'
plot \
  'OLTARIS_flu.txt'   u 23:24   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:49:50 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:49    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source C-12 Flux'
plot \
  'OLTARIS_flu.txt'   u 25:26   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:53:54 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:53    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source N-14 Flux'
plot \
  'OLTARIS_flu.txt'   u 29:30   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:61:62 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:61    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source O-16 Flux'
plot \
  'OLTARIS_flu.txt'   u 33:34   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:69:70 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:69    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source F-19 Flux'
plot \
  'OLTARIS_flu.txt'   u 39:40   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:81:82 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:81    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Ne-20 Flux'
plot \
  'OLTARIS_flu.txt'   u 41:42   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:85:86 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:85    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Na-23 Flux'
plot \
  'OLTARIS_flu.txt'   u 47:48   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:97:98 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:97    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Mg-24 Flux'
plot \
  'OLTARIS_flu.txt'   u 49:50     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:101:102 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:101     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Al-27 Flux'
plot \
  'OLTARIS_flu.txt'   u 55:56     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:113:114 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:113     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Si-28 Flux'
plot \
  'OLTARIS_flu.txt'   u 57:58     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:117:118 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:117     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source P-29 Flux'
plot \
  'OLTARIS_flu.txt'   u 59:60     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:121:122 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:121     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source S-32 Flux'
plot \
  'OLTARIS_flu.txt'   u 65:66     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:133:134 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:133     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Cl-35 Flux'
plot \
  'OLTARIS_flu.txt'   u 71:72     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:141:142 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:141     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Ar-38 Flux'
plot \
  'OLTARIS_flu.txt'   u 77:78     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:153:154 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:153     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source K-39 Flux'
plot \
  'OLTARIS_flu.txt'   u 79:80     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:161:162 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:161     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Ca-40 Flux'
plot \
  'OLTARIS_flu.txt'   u 81:82     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:165:166 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:165     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Sc-43 Flux'
plot \
  'OLTARIS_flu.txt'   u 87:88     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:177:178 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:177     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Ti-47 Flux'
plot \
  'OLTARIS_flu.txt'   u 95:96     t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:193:194 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:193     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source V-49 Flux'
plot \
  'OLTARIS_flu.txt'   u 99:100    t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:201:202 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:201     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Cr-52 Flux'
plot \
  'OLTARIS_flu.txt'   u 105:106   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:213:214 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:213     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Mn-54 Flux'
plot \
  'OLTARIS_flu.txt'   u 109:110   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:221:222 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:221     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Fe-56 Flux'
plot \
  'OLTARIS_flu.txt'   u 113:114   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:229:230 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:229     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Co-57 Flux'
plot \
  'OLTARIS_flu.txt'   u 115:116   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:233:234 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:233     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"
#
set title 'Source Ni-58 Flux'
plot \
  'OLTARIS_flu.txt'   u 117:118   t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_hi.dat'   u 2:237:238 notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_hi.dat'   u 1:237     t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"

set terminal postscript color
set output 'source.ps'
set logscale xy
set xlabel 'Energy (MeV)'
set ylabel 'Source FLux (particles/cm^2-MeV)'
set title 'Source Proton Flux'
plot \
  'OLTARIS_flu.txt'  u 3:4    t 'OLTARIS'  w l        lt 1 lw 5 lc rgb "red"   , \
  'excel_sc_h.dat'   u 2:3:4  notitle      w errorbar lt 1 lw 1 lc rgb "black" , \
  'excel_sc_h.dat'   u 1:3    t 'MCNP'     w fsteps   lt 1 lw 3 lc rgb "black"

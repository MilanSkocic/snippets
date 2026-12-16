#!/usr/bin/env gnuplot

set term pngcairo enhanced font 'IosevkaTermSlab NFM, 16' size 800,600

#------------------------------------------------------------------------
set output "test.png"
set mxtics 5
set mytics 10
set grid xtics ytics mytics

set key top center
set xlabel "X /ua"
set ylabel "Y /ua"
set logscale y 10
plot "data.dat" u 1:2 w lp lc 7 pt 7 title "f(x)", \
     "data.dat" u 1:($2*2) w lp title "g(x)" lc 6 pt 7, \
     10**x t "10^x"  w lp lc 23 pt 1 dt 2, \
     exp(x) t "exp(x)" lc -1

unset out
#------------------------------------------------------------------------


set output "test2.png"
set mxtics; set mytics
set nologscale x; set nologscale y
set grid xtics ytics nomxtics nomytics
set xrange [0:20]
plot sin(x) w l lc -1, \
     cos(x)*exp(-x/5) w l lc 7
unset out

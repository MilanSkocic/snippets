#!/usr/bin/env gnuplot

set term tikz standalone size 6in,4in
set output "test.tex"

set mxtics 5
set mytics 10
set grid xtics ytics mytics

set key top center
set xlabel "X /ua"
set ylabel "Y /ua"
set logscale y 10
plot "data.dat" u 1:2 w lp lc 7 pt 7 title "$f(x)$", \
     "data.dat" u 1:($2*2) w lp title "g(x)" lc 6 pt 7, \
     10**x t "$10^x$"  w lp lc 23 pt 1 dt 2, \
     exp(x) t "$\exp (x)$" lc -1



r=70e-6 # Ohm.cm 
l=0.2   # cm
L1=1.0   # cm
L2=1.0   # cm
I=2.0
R(d)=(d<0) ? R(0) : r*l/(L1*(L2-d*1e-4))

U(d,I)=R(d)*I*1e6

set nologscale y
set mxtics 5
set mytics 5
set grid xtics ytics nomytics

set sample 10
set xrange [-1000:8000]

set ylabel "U /$\\mu V$"
set xlabel "$\\delta$ /$\\mu m$"
plot U(x,2) w lp lc -1 pt 7 t "$U(\\delta, 2A)$" ,\
     U(x,4) w lp lc -1 pt 6 t "$U(\\delta, 4A)$"


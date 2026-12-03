#!/usr/bin/env bash
# runs start_mass_v3.R over jobs_v3.txt, 2 at a time, niced (Owls)
cd /home/fb31/Bayesian-Variable-Selection/_local/engineering/start_mass/drv_v3
export TMPDIR=/home/fb31/Bayesian-Variable-Selection/_local/tmp/20261201-start-mass OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
xargs -P 2 -L 1 bash -c 'r=$(printf %03d $1); nice -n 19 ionice -c3 Rscript start_mass_v3.R $0 $1 ../out_v3/$0_rep$r.json > ../out_v3/$0_rep$r.log 2>&1; echo "$0 $1 rc=$?"' < ../jobs_v3.txt

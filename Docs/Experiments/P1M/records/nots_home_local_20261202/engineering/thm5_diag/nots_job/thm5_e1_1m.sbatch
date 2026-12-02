#!/usr/bin/env bash
# THM5-DIAG (lead THM5-DIAG, 2026-12-01): E1 static scan + E2(c) island PIP read on the 8 stored p1m_s1 records.
# Read-only on run dirs (data.bin, setup.bin, fit.bin, island_*.bin); writes only under $OUT. No SMC, no fit.
#SBATCH --job-name=thm5_e1_1m
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --qos=nots_commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=110G
#SBATCH --time=04:00:00
#SBATCH --constraint=sapphirerapids
#SBATCH --export=NONE
#SBATCH --no-requeue
#SBATCH --output=/scratch/fb31/SMC-BVS/thm5_diag/out/%x_%j.out
#SBATCH --error=/scratch/fb31/SMC-BVS/thm5_diag/out/%x_%j.err
set -euo pipefail
W=/home/fb31/SMC-BVS/_local/engineering/thm5_diag
ENG=/home/fb31/SMC-BVS/_local/engineering/start_mass/src_e993ece2/Scripts/SMC_BVS/engine_v4
RUNS=/scratch/fb31/SMC-BVS/runs/p1m_s1
OUT=/scratch/fb31/SMC-BVS/thm5_diag/out
set +u
if ! type module >/dev/null 2>&1; then source /etc/profile.d/modules.sh 2>/dev/null || source /usr/share/lmod/lmod/init/bash; fi
module use /opt/apps/modules/Core; module purge; module load GCC/14.3.0 CMake 2>/dev/null || module load GCC/14.3.0
set -u
echo "host $(hostname) gcc $(g++ -dumpfullversion) cmake $(cmake --version | head -1) start $(date -u +%FT%TZ)"
export OMP_NUM_THREADS=16 OMP_PROC_BIND=close
mkdir -p $W/build_nots && cd $W/build_nots
cmake $W/drv -DENGINE_DIR=$ENG -DCMAKE_BUILD_TYPE=Release > cmake.log 2>&1
nice -n 10 make -j16 thm5_e1_v4 thm5_islands_v4 > make.log 2>&1
sha256sum thm5_e1_v4 thm5_islands_v4 $W/drv/thm5_scan_core.h $W/drv/thm5_e1_v4.cpp $W/drv/thm5_islands_v4.cpp
S0P=74225,451914,544066,556646,558280,603009,651375,656951,881293,913185
S0I=1,2,3,4,5,6,7,8,9,10
S0C=2062,18232,19056,23290,24053,41840,42170,54612,83709,91220
for spec in L_p1e6_c903_snr1p5_perm_r01:$S0P L_p1e6_c902_snr2_perm_r01:$S0P L_p1e6_c901_snr3_perm_r01:$S0P L_p1e6_c901_snr3_r01:$S0I \
            L_p1e6_c904_snr1_perm_r01:$S0P R1c_p1e5_c907_snr2_perm_r01:$S0C R1b_p1e5_c907_snr2_r01:$S0I R1a_p5000_S1_07_r01:$S0I; do
  r=${spec%%:*}; s0=${spec#*:}
  mkdir -p $OUT/$r/E1 $OUT/$r/E2
  echo "== $r E1 $(date -u +%FT%TZ)"; SECONDS=0
  ionice -c3 nice -n 10 ./thm5_e1_v4 $RUNS/$r/data.bin $RUNS/$r/setup.bin $RUNS/$r/fit.bin $s0 $OUT/$r/E1 1 > $OUT/$r/E1/stdout.txt 2> $OUT/$r/E1/stderr.txt || echo "FAIL E1 $r"
  echo "E1 elapsed_s $SECONDS"; tail -3 $OUT/$r/E1/stderr.txt
  echo "== $r E2c $(date -u +%FT%TZ)"; SECONDS=0
  ionice -c3 nice -n 10 ./thm5_islands_v4 $RUNS/$r/data.bin $RUNS/$r $s0 $OUT/$r/E2 16 > $OUT/$r/E2/stdout.txt 2> $OUT/$r/E2/stderr.txt || echo "FAIL E2 $r"
  echo "E2 elapsed_s $SECONDS"
done
echo done $(date -u +%FT%TZ)

#!/usr/bin/env bash
# START-MASS (lead START-MASS, 2026-12-01): build the read-only driver against the frozen engine_v4 export (e993ece2) and
# compute log pi0(S0) on the five stored 1M setups. Read-only on run dirs; writes only under $W.
#SBATCH --job-name=start_mass_1m
#SBATCH --account=commons
#SBATCH --partition=commons
#SBATCH --qos=nots_commons
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=96G
#SBATCH --time=02:00:00
#SBATCH --constraint=sapphirerapids
#SBATCH --export=NONE
#SBATCH --no-requeue
#SBATCH --output=/scratch/fb31/SMC-BVS/start_mass/out/%x_%j.out
#SBATCH --error=/scratch/fb31/SMC-BVS/start_mass/out/%x_%j.err
set -euo pipefail
W=/home/fb31/SMC-BVS/_local/engineering/start_mass
RUNS=/scratch/fb31/SMC-BVS/runs/p1m_s1
OUT=/scratch/fb31/SMC-BVS/start_mass/out
set +u
if ! type module >/dev/null 2>&1; then source /etc/profile.d/modules.sh 2>/dev/null || source /usr/share/lmod/lmod/init/bash; fi
module use /opt/apps/modules/Core; module purge; module load GCC/14.3.0 CMake 2>/dev/null || module load GCC/14.3.0
set -u
echo "host $(hostname) gcc $(g++ -dumpfullversion) cmake $(cmake --version | head -1)"
export OMP_NUM_THREADS=1
mkdir -p $W/build_nots && cd $W/build_nots
cmake $W/drv_v4 -DENGINE_DIR=$W/src_e993ece2/Scripts/SMC_BVS/engine_v4 -DCMAKE_BUILD_TYPE=Release > cmake.log 2>&1
[ -x start_mass_v4 ] || nice -n 10 make -j8 start_mass_v4 > make.log 2>&1
sha256sum start_mass_v4
S0P=74225,451914,544066,556646,558280,603009,651375,656951,881293,913185
S0I=1,2,3,4,5,6,7,8,9,10
for spec in L_p1e6_c901_snr3_perm_r01:$S0P L_p1e6_c901_snr3_r01:$S0I L_p1e6_c902_snr2_perm_r01:$S0P L_p1e6_c903_snr1p5_perm_r01:$S0P L_p1e6_c904_snr1_perm_r01:$S0P; do
  r=${spec%%:*}; s0=${spec#*:}
  echo "== $r $(date -u +%FT%TZ)"
  SECONDS=0
  ionice -c3 nice -n 10 ./start_mass_v4 $RUNS/$r/data.bin $RUNS/$r/setup.bin $s0 > $OUT/$r.start_mass.json 2> $OUT/$r.start_mass.err || echo "FAIL $r"
  echo "elapsed_s $SECONDS"; cat $OUT/$r.start_mass.err
  head -c 600 $OUT/$r.start_mass.json; echo
done
echo done $(date -u +%FT%TZ)

#!/bin/bash
#SBATCH --job-name=home_guard
#SBATCH --partition=commons
#SBATCH --ntasks=1 --cpus-per-task=1
#SBATCH --mem=100M
#SBATCH --time=00:02:00
#SBATCH --output=/scratch/fb31/SMC-BVS/slurm_out/home_guard/slurm-%j.out
#SBATCH --open-mode=truncate
# Self-resubmitting tiny guard job (scrontab is disabled on NOTS).
# Start once with:  sbatch ~/SMC-BVS/_local/engineering/crews/home_guard/home_guard_job.sh
# Stop the chain:   touch /scratch/fb31/SMC-BVS/slurm_out/home_guard/STOP ; scancel -n home_guard
[ -e /scratch/fb31/SMC-BVS/slurm_out/home_guard/STOP ] && exit 0
sbatch --begin=now+30minutes --quiet "$0"   # queue the next run first so the chain survives failures
$HOME/SMC-BVS/_local/engineering/crews/home_guard/home_guard.sh
find /scratch/fb31/SMC-BVS/slurm_out/home_guard -name "slurm-*.out" -mtime +1 -delete 2>/dev/null

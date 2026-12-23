# env_r.sh -- NOTS environment for the R stages of batch @BATCH@ (datagen, r0score): R 4.5.2 + GCC 14.3.0 (also the runtime of the F2 binary), single-threaded numerics.
# It is the S1S2 batch's nots_env.sh (Experiments/S1S2/slurm/nots_env.sh), appended verbatim below. NEVER sourced by the engine stages (env.sh): it pins OMP_NUM_THREADS=1.

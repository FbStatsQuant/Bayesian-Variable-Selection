# env.sh -- sourced by every job. Needs ROOT and BUNDLE (set by submit.sh). Loads the software, checks all hashes.
: "${ROOT:?}" "${BUNDLE:?}"
if [ "${EXACT_NO_MODULES:-0}" != 1 ]; then       # 1 only in local tests
  set +u                                         # the module scripts use unset variables
  type module > /dev/null 2>&1 || source /etc/profile.d/z00_lmod.sh
  module purge
  module load GCC/14.3.0 R/4.5.2 SciPy-bundle/2025.07    # not in a pipe: a subshell would lose it
  set -u
  export R_LIBS_USER=/nonexistent R_PROFILE_USER=/nonexistent    # only the packages of the R module, never a personal library
fi
export EXACT_V311_MODE="${EXACT_V311_MODE:-study}"
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 FLEXIBLAS_NUM_THREADS=1
export LOWP_ENUM_CACHE="$ROOT/cache/enum" PYTHONDONTWRITEBYTECODE=1
PYTHON="${PYTHON:-python3}"
CODE="$BUNDLE/code"
TASK="${SLURM_ARRAY_TASK_ID:-1}"
echo "job ${SLURM_ARRAY_JOB_ID:-local}_$TASK on $(hostname) start $(date -u +%FT%TZ)"
if ! (cd "$BUNDLE" && sha256sum -c --quiet SHA256SUMS); then echo "WRONG CODE HASH"; exit 3; fi
MANIFEST=$(sha256sum < "$BUNDLE/SHA256SUMS" | cut -d' ' -f1)
echo "bundle manifest $MANIFEST"
# the build job writes BUILD_OK; the other jobs need it, for this very bundle
if [ "${NEEDS_BUILD:-1}" = 1 ] && [ "$(cat "$ROOT/BUILD_OK" 2>/dev/null || true)" != "$MANIFEST" ]; then
  echo "no BUILD_OK for this bundle: run the build job first"; exit 1
fi
rows() { awk -F'\t' -v t="$TASK" 'NR > 1 && $1 == t' "$LIST"; }     # the lines of this task
if [ "${LIST:--}" != - ] && [ -z "$(rows)" ]; then echo "no line for task $TASK in $LIST"; exit 1; fi

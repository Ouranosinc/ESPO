#!/bin/bash
#SBATCH --account=ctb-frigon
#SBATCH --constraint=genoa    # pour accéder à bébé narval
#SBATCH --partition=c-frigon  # pour avoir la priorité Ouranos
#SBATCH --mem=5G              # À modifier, mais 5 Gb devrait généralement être suffisant

source ~/.bashrc
# activate env here. do it in full if you have not defined the pyact alias.
pyact espov2
export MPI4PY_RC_INITIALIZE=False

snakemake --profile simple --unlock
snakemake --profile simple
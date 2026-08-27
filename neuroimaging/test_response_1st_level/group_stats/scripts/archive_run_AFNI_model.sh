#!/bin/bash
#Author: Liz & Krystian
#SBATCH --job-name=3dLMEr_test_response_search
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=100G
#SBATCH --partition=scavenge
#SBATCH --time=24:00:00
#SBATCH --mail-type=ALL
#SBATCH --mail-user=krystian.loetscher@yale.edu

module purge
module load GCC/10.2.0
module load CMake

# load modules
#module load R/4.0.3-foss-2020b 
module load R/4.4.1-foss-2022b
#module load R

#module load AFNI/2020.1.01
module load AFNI/2023.1.07-foss-2020b

# evg note 1/3/26 - can update below to your directory which might help (or just modify ~/.Renviron)
#export R_LIBS_USER=/gpfs/milgram/home/kbl26/R/library
#export R_LIBS=$R_LIBS_USER

# evg note 1/3/26 - this command just keeps having issues, better to do it using install-packages below
#rPkgsInstall -pkgs ALL
#rPkgsInstall -pkgs 'lmerTest,phia,snow'

#export AFNI_DIR='/gpfs/milgram/project/goldfarb/shared/NEST/group_stats"
export AFNI_DIR="/home/kbl26/NEST_search/neuroimaging/test_response_1st_level/group_stats"

# make sure R packages are installed
R --slave -f $AFNI_DIR/scripts/install-packages.R

export now=`date +%Y-%m-%d_%H:%M:%S`

# define afni code
#export AFNI_MODEL='3dLMEr_doors_learn_motionexcl" 
export AFNI_MODEL="3dLMEr_search_test_updated"

# run AFNI code
bash $AFNI_DIR/scripts/${AFNI_MODEL}.sh >& ${AFNI_DIR}/logs/${AFNI_MODEL}_${now}.txt

#!/bin/bash -e -u
# Author: Elizabeth Goldfarb

# load FSL
module load FSL/6.0.3-centos7_64

source /gpfs/milgram/apps/hpc.rhel7/software/FSL/6.0.3-centos7_64/etc/fslconf/fsl.sh

source ${EBROOTFSL}/etc/fslconf/fsl.sh
#export FSLDIR PATH

# load FSLeyes (visualization GUI)
#module load FSLeyes

# sets directories
PROJ_DIR="/gpfs/milgram/project/goldfarb/shared/NEST"
SUBJ_HEAD_DIR="${PROJ_DIR}/subjects"
LOG_DIR="${PROJ_DIR}/logs"

# standard brain
ROI_STD="/gpfs/milgram/apps/hpc.rhel7/software/FSL/6.0.3-centos7_64/data/standard/MNI152_T1_2mm_brain"

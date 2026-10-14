#!/bin/bash
module load FSL/6.0.3-centos7_64
source /gpfs/milgram/apps/hpc.rhel7/software/FSL/6.0.3-centos7_64/etc/fslconf/fsl.sh


# Set paths
#MASK_DIR="/gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/doorstask_LME/sig_clusts"
MASK_DIR="/home/kbl26/NEST_search/neuroimaging/test_response_1st_level/group_stats/afni_models/search_testResp_LME/sig_clusts"
#INPUT_MASK="late_ptsdvtc_fdr.05_mask.nii.gz"
#INPUT_MASK="earlyvlate_fdr.05_mask.nii.gz"
INPUT_MASK="resptype_group_fdr.05_mask.nii.gz"

OUTPUT_DIR="/home/kbl26/NEST_search/neuroimaging/test_response_1st_level/group_stats/afni_models/search_testResp_LME/subcortical_rois"
#OUTPUT_DIR="/gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/doorstask_LME/subcortical_rois"


# Create output directory if needed
if [ ! -d $OUTPUT_DIR ]; then
    mkdir -p $OUTPUT_DIR
fi

# Extract putamen (intensity = 42)
# Using -thr 41.5 -uthr 42.5 to capture only voxels with value 42
#fslmaths $MASK_DIR/$INPUT_MASK -thr 41.5 -uthr 42.5 -bin $OUTPUT_DIR/putamen_mask

fslmaths $MASK_DIR/$INPUT_MASK -thr 3.5 -uthr 4.5 -bin $OUTPUT_DIR/lingual_R_group_resptype_mask

# Extract caudate (intensity = 40)
# Using -thr 39.5 -uthr 40.5 to capture only voxels with value 40
fslmaths $MASK_DIR/$INPUT_MASK -thr 1.5 -uthr 2.5 -bin $OUTPUT_DIR/lingual_L_group_resptype_mask

# Make whole striatum
#fslmaths $OUTPUT_DIR/putamen_mask -add $OUTPUT_DIR/caudate_mask -bin $OUTPUT_DIR/striatum_mask

echo "Masks created successfully!"

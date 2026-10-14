#!/bin/bash

module load AFNI

# save clusters from posthoc tests - opt v nonopt
3dClusterize -nosum -inset /home/kbl26/NEST_search/neuroimaging/test_response_1st_level/group_stats/afni_models/search_testResp_LME/3dLMEr_search_testResp+tlrc.HEAD -idat 5 -ithr 5 -NN 2 -clust_nvox 1 -1sided RIGHT_TAIL 18.688 > resptype_group_fdr.05_rpt.txt

3dClusterize -nosum -inset /home/kbl26/NEST_search/neuroimaging/test_response_1st_level/group_stats/afni_models/search_testResp_LME/3dLMEr_search_testResp+tlrc.HEAD -idat 5 -ithr 5 -NN 2 -clust_nvox 1 -1sided RIGHT_TAIL 18.688 -pref_map /home/kbl26/NEST_search/neuroimaging/test_response_1st_level/group_stats/afni_models/search_testResp_LME/sig_clusts/resptype_group_fdr.05_mask

3dAFNItoNIFTI resptype_group_fdr.05_mask+tlrc
gzip resptype_group_fdr.05_mask.nii	
rm resptype_group_fdr.05_mask+tlrc*


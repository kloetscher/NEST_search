#!/bin/bash

module load AFNI

# save clusters from posthoc tests - opt v nonopt
3dClusterize -nosum -inset /home/kbl26/NEST_search/neuroimaging/test_response_1st_level/group_stats/afni_models/search_testResp_LME/3dLMEr_doors_optresp_learn_fulldatonly_motionexcl_allSRexcl+tlrc.HEAD -idat 10 -ithr 10 -NN 2 -clust_nvox 1 -bisided -2.3326 2.3326 > optvnonopt_fdr.05_rpt.txt

3dClusterize -nosum -inset /gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/doorstask_LME/3dLMEr_doors_optresp_learn_fulldatonly_motionexcl_allSRexcl+tlrc.HEAD -idat 10 -ithr 10 -NN 2 -clust_nvox 1 -bisided -2.3326 2.3326 -pref_map /gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/localizer_clusts/doorstask_LME/sig_clusts/optvnonopt_fdr.05_mask

3dAFNItoNIFTI optvnonopt_fdr.05_mask+tlrc
gzip optvnonopt_fdr.05_mask.nii	
rm optvnonopt_fdr.05_mask+tlrc*

# late: ptsd v tc
3dClusterize -nosum -inset /gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/doorstask_LME/3dLMEr_doors_optresp_learn_fulldatonly_motionexcl_allSRexcl+tlrc.HEAD -idat 26 -ithr 26 -NN 2 -clust_nvox 1 -bisided -3.4571 3.4571 > late_ptsdvtc_fdr.05_rpt.txt

3dClusterize -nosum -inset /gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/doorstask_LME/3dLMEr_doors_optresp_learn_fulldatonly_motionexcl_allSRexcl+tlrc.HEAD -idat 26 -ithr 26 -NN 2 -clust_nvox 1 -bisided -3.4571 3.4571 -pref_map /gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/doorstask_LME/sig_clusts/late_ptsdvtc_fdr.05_mask

3dAFNItoNIFTI late_ptsdvtc_fdr.05_mask+tlrc
gzip late_ptsdvtc_fdr.05_mask.nii
rm late_ptsdvtc_fdr.05_mask+tlrc*

# early v late
3dClusterize -nosum -inset /gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/doorstask_LME/3dLMEr_doors_optresp_learn_fulldatonly_motionexcl_allSRexcl+tlrc.HEAD -idat 12 -ithr 12 -NN 2 -clust_nvox 1 -bisided -2.7226 2.7226 > earlyvlate_fdr.05_rpt.txt

3dClusterize -nosum -inset /gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/doorstask_LME/3dLMEr_doors_optresp_learn_fulldatonly_motionexcl_allSRexcl+tlrc.HEAD -idat 12 -ithr 12 -NN 2 -clust_nvox 1 -bisided -2.7226 2.7226 -pref_map /gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/doorstask_LME/sig_clusts/earlyvlate_fdr.05_mask

3dAFNItoNIFTI earlyvlate_fdr.05_mask+tlrc
gzip earlyvlate_fdr.05_mask.nii
rm earlyvlate_fdr.05_mask+tlrc*

# early v late: ptsd
3dClusterize -nosum -inset /gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/doorstask_LME/3dLMEr_doors_optresp_learn_fulldatonly_motionexcl_allSRexcl+tlrc.HEAD -idat 20 -ithr 20 -NN 2 -clust_nvox 1 -bisided -3.1003 3.1003 > ptsd_earlylate_fdr.05_rpt.txt

3dClusterize -nosum -inset /gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/doorstask_LME/3dLMEr_doors_optresp_learn_fulldatonly_motionexcl_allSRexcl+tlrc.HEAD -idat 20 -ithr 20 -NN 2 -clust_nvox 1 -bisided -3.1003 3.1003 -pref_map /gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/doorstask_LME/sig_clusts/ptsd_earlylate_fdr.05_mask

3dAFNItoNIFTI ptsd_earlylate_fdr.05_mask+tlrc
gzip ptsd_earlylate_fdr.05_mask.nii
rm ptsd_earlylate_fdr.05_mask+tlrc*


# early v late: tc
3dClusterize -nosum -inset /gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/doorstask_LME/3dLMEr_doors_optresp_learn_fulldatonly_motionexcl_allSRexcl+tlrc.HEAD -idat 22 -ithr 22 -NN 2 -clust_nvox 1 -bisided -2.9621 2.9621 > tc_earlylate_fdr.05_rpt.txt

3dClusterize -nosum -inset /gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/doorstask_LME/3dLMEr_doors_optresp_learn_fulldatonly_motionexcl_allSRexcl+tlrc.HEAD -idat 22 -ithr 22 -NN 2 -clust_nvox 1 -bisided -2.9621 2.9621 -pref_map /gpfs/milgram/project/goldfarb/shared/NEST/group_stats/afni_models/doorstask_LME/sig_clusts/tc_earlylate_fdr.05_mask

3dAFNItoNIFTI tc_earlylate_fdr.05_mask+tlrc
gzip tc_earlylate_fdr.05_mask.nii
rm tc_earlylate_fdr.05_mask+tlrc*


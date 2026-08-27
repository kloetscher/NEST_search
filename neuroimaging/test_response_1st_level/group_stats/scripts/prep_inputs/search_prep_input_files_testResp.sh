#!/bin/sh
# Author: Elizabeth Goldfarb, edited by Krystian L

#SBATCH --job-name=prep_input_files_doors_learn
#SBATCH --partition=day
#SBATCH --ntasks=1
#SBATCH --nodes=1
#SBATCH --cpus-per-task=1
#SBATCH --mem-per-cpu=80000
#SBATCH --time=2:00:00


#sub_list=("7001" "7002" "7004" "7005" "7006" "7008" "7009" "7010" 
#"7012" "7013" "7016" "7017" "7018" "7021" "7022" "7027" "7040" 
#"7041" "7042" "7043" "7045" "7046" "7049" "7050" "7051" "7052" "7053"
#"8001" "8002" "8003" "8005" "8006" "8009" "8011" "8012" "8013" "8014" "8017" 
#"8019" "8020" "8024" "8026" "8027" "8028" "8029" "8030" "8031" "8032" "8033" "8034" 
#"8035" "8038" "8039" "8040" "8041" "8043" "8044" "8045" "8046")

#sub_list=("7020" "7025" "7026" "7028" "7035" "7037" "8022")

sub_list=("7001" "7002" "7004" "7005" "7006" "7008" "7009" "7010" 
"7012" "7013" "7016" "7017" "7018" "7020" "7021" "7022" "7025" "7026" "7027" "7028" "7035" "7037" "7040" 
"7041" "7042" "7043" "7045" "7046" "7049" "7050" "7051" "7052" "7053"
"8001" "8002" "8003" "8005" "8006" "8009" "8011" "8012" "8013" "8014" "8017" 
"8019" "8020" "8022" "8024" "8026" "8027" "8028" "8029" "8030" "8031" "8032" "8033" "8034" 
"8035" "8038" "8039" "8040" "8041" "8043" "8044" "8045" "8046")



standard="/gpfs/milgram/apps/hpc.rhel7/software/FSL/6.0.3-centos7_64/data/standard/MNI152_T1_2mm_brain"
out_dir="/home/kbl26/NEST_search/neuroimaging/test_response_1st_level/group_stats/model_inputs"
#reg_dir='/gpfs/milgram/project/goldfarb/shared/NEST/subjects/${sub}/analysis/analysis_inputs/reg"

module load FSL/6.0.3-centos7_64
source /gpfs/milgram/apps/hpc.rhel7/software/FSL/6.0.3-centos7_64/etc/fslconf/fsl.sh

#flist=('pe1.nii.gz" "pe2.nii.gz")
flist=("pe1.nii.gz" "pe2.nii.gz" "pe3.nii.gz" "pe4.nii.gz" "pe5.nii.gz")

#fnames=('opt" "nonopt")
fnames=("cc" "sr" "baseline" "invalid" "incorrect")

#run_list=('learn_1" "learn_2" "reverse_1" "reverse_2") 
run_list=("search_1" "search_2" "search_3" "search_4" "search_5" "search_6")


for sub in "${sub_list[@]}"; do
    echo "===== Subject ${sub} ====="
	reg_dir="/gpfs/milgram/project/goldfarb/shared/NEST/subjects/${sub}/analysis/analysis_inputs/reg"

	for ((r=0;r<${#run_list[@]};r++)) ; do

		run_label=$((r+1))

		run=${run_list[r]}
		#pe_dir='/gpfs/milgram/home/kbl26/scratch60/glm_opt_fsl_out/${sub}/sub_${sub}_doors_${run}.feat/stats"
		pe_dir="/gpfs/milgram/home/kbl26/scratch60/search_test_response_glm/${sub}/sub_${sub}_search_${run_label}.feat/stats"

		if [[ ! -d "$pe_dir" ]]; then
			echo "Missing PE directory: $pe_dir"
			continue
		fi

		for ((f=0;f<${#flist[@]};f++)) ; do 

			pe_file=${flist[$f]} 
			newname=${sub}_${run}_${fnames[$f]}

			flirt -ref $standard -in ${pe_dir}/${pe_file} -out ${out_dir}/$newname.nii.gz -applyxfm -init ${reg_dir}/example_func2standard.mat -interp nearestneighbour

		# smooth
		fslmaths ${out_dir}/$newname -s 2.547987 -mas $FSLDIR/data/standard/MNI152_T1_2mm_brain_mask.nii.gz ${out_dir}/smooth/${newname}_6mm

		done #pe
	done #run
done #subject






#!/bin/bash -e -u
# Author: Elizabeth Goldfarb,  Krystian L

if [ $# -ne 1 ]; then
echo "
usage: `basename $0` subj ID

Final preparation for analyses. 

Runs GLM to remove artifacts

Regressors:

- cc trials
- sr trials
- baseline trials
- invalid trials
- incorrect trials
- Motion (6 DOF) from mcflirt

Note: Each scan is processed separately
"

exit
fi

sub=$1

mot=1.5

#source run_scripts/globals.sh
source glm_helpers/globals.sh

# Define directories
SUBJ_DIR="$SUBJ_HEAD_DIR/$sub"
#RUNPROC_DIR=/home/kbl26/scratch60/${sub}/preproc/per_run"
DESIGN_DIR="$SUBJ_DIR/design"
DESIGN_TEMPLATE_DIR="/home/kbl26/NEST_search/neuroimaging/test_response_8context_1st_level/design"
BOLD_DIR="$SUBJ_DIR/analysis/analysis_inputs"
N_GLM="/home/kbl26/scratch60/search_test_response_8context_glm/${sub}"

mkdir -p "$N_GLM" # Note, if N_GLM already exists, this line will just continue!

# Set Runs to run GLM on
#run_list=(sub_${sub}_doors_learn_1.feat" "sub_${sub}_doors_learn_2.feat" "sub_${sub}_doors_reverse_1.feat" "sub_${sub}_doors_reverse_2.feat") 
run_list=("sub_${sub}_search_1.feat" "sub_${sub}_search_2.feat" "sub_${sub}_search_3.feat" "sub_${sub}_search_4.feat" "sub_${sub}_search_5.feat" "sub_${sub}_search_6.feat")

# Set individual (6) motion regressors path
nuis_dir="/gpfs/milgram/project/goldfarb/shared/NEST/subjects/$sub/analysis/nuis_regs"

# Set timing files (stimulus models) path
timing_dir="/gpfs/milgram/home/kbl26/NEST_search/neuroimaging/test_response_8context_1st_level/timing_files/${sub}"

for ((r=0;r<${#run_list[@]};r++)) ; do
#for run_label in 1 2 3 4 5 6; do
	run_label=$((r+1))

	indat="$BOLD_DIR/sub_${sub}_search_${run_label}_filtered_func_data_aligned.nii.gz"

    	if [[ ! -f "$indat" ]]; then
	echo "[$sub] run $run_label missing ($indat) — skipping"
		continue
	fi

	run=${run_list[r]}
	run_info="${run%.*}" #chop off '.feat'
	#run_info=${run_info#*per_run/*}

	run_feat="${run_list[$r]}"
	run_base="${run_feat%.feat}"
	#run_label=${run_base#*doors_}"
	#run_label="${run_base#*search_}"

	outdir="$N_GLM/$run_info"
	#indat=$BOLD_DIR/sub_${sub}_doors_${run_label}_filtered_func_data_aligned.nii.gz"

	nvols=$(fslval $indat dim4)

	#design_file=$DESIGN_DIR/optglm_$run_info.fsf"
	design_file="$DESIGN_DIR/test_response_8context_$run_info.fsf"

	echo "concatenating nuissance regs for $run_info"

	# create motion regressors (concat existing 6 regressors)
	m1="${nuis_dir}/motion_1_${run_base}"
	m2="${nuis_dir}/motion_2_${run_base}"
	m3="${nuis_dir}/motion_3_${run_base}"
	m4="${nuis_dir}/motion_4_${run_base}"
	m5="${nuis_dir}/motion_5_${run_base}"
	m6="${nuis_dir}/motion_6_${run_base}"

	motion_all="${nuis_dir}/motion_all_${run_base}.txt"
	paste "$m1" "$m2" "$m3" "$m4" "$m5" "$m6" > "$motion_all"

	# Get EVs
	#ev_1_file=${timing_dir}/${run_label}/EV_opt.txt"
	ev_1_file="${timing_dir}/${sub}_${run_label}_cc_ctx1.txt"
	ev_2_file="${timing_dir}/${sub}_${run_label}_cc_ctx2.txt"
	ev_3_file="${timing_dir}/${sub}_${run_label}_cc_ctx7.txt"
	ev_4_file="${timing_dir}/${sub}_${run_label}_cc_ctx8.txt"
	ev_5_file="${timing_dir}/${sub}_${run_label}_cc_ctx13.txt"
	ev_6_file="${timing_dir}/${sub}_${run_label}_cc_ctx14.txt"
	ev_7_file="${timing_dir}/${sub}_${run_label}_cc_ctx19.txt"
	ev_8_file="${timing_dir}/${sub}_${run_label}_cc_ctx20.txt"

	ev_9_file="${timing_dir}/${sub}_${run_label}_s-r.txt"
	ev_10_file="${timing_dir}/${sub}_${run_label}_baseline.txt"
	ev_11_file="${timing_dir}/${sub}_${run_label}_invalidcue.txt"
	ev_12_file="${timing_dir}/${sub}_${run_label}_incorrect.txt"

	# skip runs excluded during timing-file generation (motion, etc.)
        if [[ ! -f "$ev_1_file" ]]; then
                echo "[$sub] run $run_label excluded — no timing files ($ev_1_file) — skipping"
                continue
        fi


	if [ ! -d $outdir.feat ] ; then
		echo "creating design file for $run_info"

		# modify design.fsf file for that run
		#cp design/doors_opt_glm_template.fsf $design_file
		#cp ${DESIGN_TEMPLATE_DIR}/test_response_1st_level_design.fsf $design_file
		cp ${DESIGN_TEMPLATE_DIR}/test_response_8context_1st_level_design.fsf $design_file

		sed -i -e "s|outdir|$outdir|g" $design_file
		sed -i -e "s|vols|$nvols|g" $design_file
		sed -i -e "s|preproc_4d|$indat|g" $design_file
		sed -i -e "s|motion_regs|$motion_all|g" $design_file
		sed -i -e "s|ev_1_cc|$ev_1_file|g" $design_file
		sed -i -e "s|ev_2_cc|$ev_2_file|g" $design_file
		sed -i -e "s|ev_3_cc|$ev_3_file|g" $design_file
		sed -i -e "s|ev_4_cc|$ev_4_file|g" $design_file
		sed -i -e "s|ev_5_cc|$ev_5_file|g" $design_file
		sed -i -e "s|ev_6_cc|$ev_6_file|g" $design_file
		sed -i -e "s|ev_7_cc|$ev_7_file|g" $design_file
		sed -i -e "s|ev_8_cc|$ev_8_file|g" $design_file

		sed -i -e "s|ev_9_sr|$ev_9_file|g" $design_file
		sed -i -e "s|ev_10_baseline|$ev_10_file|g" $design_file
		sed -i -e "s|ev_11_invalid|$ev_11_file|g" $design_file
		sed -i -e "s|ev_12_incorrect|$ev_12_file|g" $design_file


		echo "[$(date '+%Y-%m-%d %H:%M:%S')] running test response glm for $run_info"

		feat $design_file
		bash glm_helpers/wait-for-feat.sh "${outdir}.feat"


	else
		echo "test response glm already completed previously for $run_info"
	fi
	echo "[$(date '+%Y-%m-%d %H:%M:%S')] test_response glm complete for $run_info"


done # run


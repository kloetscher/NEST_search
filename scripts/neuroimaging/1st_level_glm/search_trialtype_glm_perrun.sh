#!/bin/bash -e -u
# Author: Elizabeth Goldfarb, edited by Krystian L

if [ $# -ne 1 ]; then
echo "
usage: `basename $0` subj ID

Final preparation for analyses. 

Runs GLM to remove artifacts

Regressors:

- opt trials
- nonopt trials
- skipped trials
- Motion (6 DOF) from mcflirt

Note: Each scan is processed separately
"

exit
fi

sub=$1

mot=1.5

source run_scripts/globals.sh

# Define directories
SUBJ_DIR="$SUBJ_HEAD_DIR/$sub"
RUNPROC_DIR="/home/kbl26/scratch60/${sub}/preproc/per_run"
DESIGN_DIR="$SUBJ_DIR/design"
BOLD_DIR="$SUBJ_DIR/analysis/analysis_inputs"
N_GLM="/home/kbl26/scratch60/glm_opt_fsl_out/${sub}"

mkdir -p "$N_GLM" # Note, if N_GLM already exists, this line will just continue!

# Set Runs to run GLM on
run_list=("sub_${sub}_doors_learn_1.feat" "sub_${sub}_doors_learn_2.feat" "sub_${sub}_doors_reverse_1.feat" "sub_${sub}_doors_reverse_2.feat") 

# Set individual (6) motion regressors path
nuis_dir="/gpfs/milgram/project/goldfarb/shared/NEST/subjects/$sub/analysis/nuis_regs"

# Set timing files (stimulus models) path
timing_dir="/gpfs/milgram/home/kbl26/NEST/NEST_analysis/data/processed/timing_files/opt_fsl/${sub}"

for ((r=0;r<${#run_list[@]};r++)) ; do

	run=${run_list[r]}

	run_info="${run%.*}"
	run_info=${run_info#*per_run/*}
	
	run_feat="${run_list[$r]}"                 
	run_base="${run_feat%.feat}"      
	run_label="${run_base#*doors_}"          

	outdir="$N_GLM/$run_info"
	indat="$BOLD_DIR/sub_${sub}_doors_${run_label}_filtered_func_data_aligned.nii.gz"

	nvols=$(fslval $indat dim4)

	design_file="$DESIGN_DIR/optglm_$run_info.fsf"
	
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
	ev_1_file="${timing_dir}/${run_label}/EV_opt.txt"
	ev_2_file="${timing_dir}/${run_label}/EV_nonopt.txt"
	ev_3_file="${timing_dir}/${run_label}/EV_skip.txt"

	if [ ! -d $outdir.feat ] ; then
		echo "creating design file for $run_info"

		# modify design.fsf file for that run
		cp design/doors_opt_glm_template.fsf $design_file

		sed -i -e "s|outdir|$outdir|g" $design_file
		sed -i -e "s|vols|$nvols|g" $design_file
		sed -i -e "s|preproc_4d|$indat|g" $design_file
		sed -i -e "s|motion_regs|$motion_all|g" $design_file
		sed -i -e "s|ev_1_opt|$ev_1_file|g" $design_file
		sed -i -e "s|ev_2_nonopt|$ev_2_file|g" $design_file
		sed -i -e "s|ev_3_skip|$ev_3_file|g" $design_file

		echo "[$(date '+%Y-%m-%d %H:%M:%S')] running opt/nonopt glm for $run_info"

		feat $design_file
		bash run_scripts/wait-for-feat.sh "${outdir}.feat"


	else
		echo "opt/nonopt glm already completed previously for $run_info"
	fi
	echo "[$(date '+%Y-%m-%d %H:%M:%S')] opt/nonopt glm complete for $run_info"


done # run


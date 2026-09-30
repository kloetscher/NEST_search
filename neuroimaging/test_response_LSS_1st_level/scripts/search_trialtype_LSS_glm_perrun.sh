#!/bin/bash -e -u
# Author: Elizabeth Goldfarb,  Krystian L

if [ $# -ne 2 ]; then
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
run_label=$2

#source run_scripts/globals.sh
source glm_helpers/globals.sh

# Define directories
SUBJ_DIR="$SUBJ_HEAD_DIR/$sub"
DESIGN_DIR="$SUBJ_DIR/design/lss"
DESIGN_TEMPLATE_DIR="/home/kbl26/NEST_search/neuroimaging/test_response_LSS_1st_level/design"
BOLD_DIR="$SUBJ_DIR/analysis/analysis_inputs"
N_GLM="/home/kbl26/scratch60/search_test_response_LSS_glm/${sub}"
BETA_DIR="/home/kbl26/scratch60/search_test_response_LSS_betas/${sub}"

mkdir -p "$N_GLM" "$DESIGN_DIR" "$BETA_DIR"

# Set individual (6) motion regressors path
nuis_dir="/gpfs/milgram/project/goldfarb/shared/NEST/subjects/$sub/analysis/nuis_regs"

# Set timing files (stimulus models) path
timing_dir="/gpfs/milgram/home/kbl26/NEST_search/neuroimaging/test_response_LSS_1st_level/timing_files/${sub}"

run_base="sub_${sub}_search_${run_label}"
indat="$BOLD_DIR/${run_base}_filtered_func_data_aligned.nii.gz"

if [[ ! -f "$indat" ]]; then
	echo "[$sub] run $run_label missing ($indat) — skipping"
	exit 0
fi

nvols=$(fslval $indat dim4)

echo "concatenating nuissance regs for $run_base"

# create motion regressors (concat existing 6 regressors)
m1="${nuis_dir}/motion_1_${run_base}"
m2="${nuis_dir}/motion_2_${run_base}"
m3="${nuis_dir}/motion_3_${run_base}"
m4="${nuis_dir}/motion_4_${run_base}"
m5="${nuis_dir}/motion_5_${run_base}"
m6="${nuis_dir}/motion_6_${run_base}"

motion_all="${nuis_dir}/motion_all_${run_base}.txt"
paste "$m1" "$m2" "$m3" "$m4" "$m5" "$m6" > "$motion_all"

# Get EV2 files for this run; EV1 file is derived from each one
other_files=("${timing_dir}/${sub}_${run_label}_trial"*_other.txt)

# skip runs excluded during timing-file generation (motion, etc.)
if [ ${#other_files[@]} -eq 0 ]; then
	echo "[$sub] run $run_label excluded — no timing files — skipping"
	exit 0
fi

for ev_2_file in "${other_files[@]}"; do

	ev_1_file="${ev_2_file%_other.txt}.txt"
	trial_info=$(basename "$ev_1_file" .txt)    # e.g. 7003_2_trial14_cc

	# placeholder slots (run had < 96 trials): nothing to model
	if [[ "$trial_info" == *_empty ]]; then
		continue
	fi

	outdir="$N_GLM/$trial_info"
	design_file="$DESIGN_DIR/test_response_LSS_${trial_info}.fsf"

	if [ ! -f "$BETA_DIR/${trial_info}_pe1.nii.gz" ] ; then
		echo "creating design file for $trial_info"

		cp ${DESIGN_TEMPLATE_DIR}/test_response_LSS_1st_level_design.fsf $design_file

		sed -i -e "s|outdir|$outdir|g" $design_file
		sed -i -e "s|vols|$nvols|g" $design_file
		sed -i -e "s|preproc_4d|$indat|g" $design_file
		sed -i -e "s|motion_regs|$motion_all|g" $design_file
		sed -i -e "s|ev_1_trial|$ev_1_file|g" $design_file
		sed -i -e "s|ev_2_other|$ev_2_file|g" $design_file

		echo "[$(date '+%Y-%m-%d %H:%M:%S')] running LSS glm for $trial_info"

		feat $design_file
		bash glm_helpers/wait-for-feat.sh "${outdir}.feat"

		# keep the trial beta, delete the rest of the feat dir (disk)
		cp "${outdir}.feat/stats/pe1.nii.gz" "$BETA_DIR/${trial_info}_pe1.nii.gz"
		rm -rf "${outdir}.feat"

	else
		echo "LSS glm already completed previously for $trial_info"
	fi

done # trial

echo "[$(date '+%Y-%m-%d %H:%M:%S')] LSS glms complete for $run_base"


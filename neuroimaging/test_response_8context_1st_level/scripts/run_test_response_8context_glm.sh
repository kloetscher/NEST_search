#!/bin/bash
#SBATCH --job-name=test_response_8context_subj
#SBATCH --ntasks=1 --nodes=1
#SBATCH --mem-per-cpu=30000
#SBATCH --time=22:00:00
#SBATCH --mail-type=ALL
#SBATCH --mail-user=krystian.loetscher@yale.edu

#sub='7012"
sub="$1"
#sub="7002"

# initialize subject info
#source run_scripts/globals.sh
source glm_helpers/globals.sh

echo "Running test response GLMs for $sub"
echo $(date)

now=`date +%Y-%m-%d_%H:%M:%S`

# run, save output
#bash scripts/search_trialtype_glm_perrun.sh $sub >>${LOG_DIR}/search_trialtype_glm_$sub_$now.txt 2>&1 
bash search_trialtype_8context_glm_perrun.sh "$sub" >> "search_trialtype_glm_${sub}_${now}.txt" 2>&1

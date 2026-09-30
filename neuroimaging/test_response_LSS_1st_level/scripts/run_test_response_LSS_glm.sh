#!/bin/bash
#SBATCH --job-name=test_response_LSS
#SBATCH --ntasks=1 --nodes=1
#SBATCH --mem-per-cpu=30000
#SBATCH --time=22:00:00
#SBATCH --mail-type=ALL
#SBATCH --mail-user=krystian.loetscher@yale.edu
 
 
sub="$1"
run="$2"
 
# initialize subject info
#source run_scripts/globals.sh
source glm_helpers/globals.sh
 
echo "Running LSS GLMs for $sub run $run"
echo $(date)
 
now=`date +%Y-%m-%d_%H:%M:%S`
 
# run, save output
bash search_trialtype_LSS_glm_perrun.sh "$sub" "$run" >> "search_trialtype_LSS_glm_${sub}_run${run}_${now}.txt" 2>&1

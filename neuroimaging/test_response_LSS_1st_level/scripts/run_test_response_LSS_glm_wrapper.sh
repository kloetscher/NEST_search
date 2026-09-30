#!/bin/bash
# submit the LSS GLM job for multiple subjects (one job per subject x run)

#subjects=(7002 7004)   
#subjects=(7001 7002 7004 7005 7006 7008 7009 7010 7012 7013 7016 7017 7018 7020 7021 7022 7025 7026 7027 7028 7029 7035 7037 7040 7042 7043 7045 7046 7049 7050 7051 7052 7053)

#subjects=(7012 7027 7051 7028 7026 7029 7020)
#subjects=(8001 8002 8003 8005 8009 8011 8012 8013 8014 8017 8019 8020 8022 8024 8026 8027 8028 8029 8030 8031 8032 8033 8034 8035 8037 8038 8040 8041 8043 8044 8045 8046)

#subjects=(7002 7004 7005 7006 7008 7009 7010 7012 7013 7016)
subjects=(7017 7018 7020 7021 7022 7025 7026 7027)

# check above subjects, except 7020 for missing runs problem fix
# check 7020 (was accidentally ommitted in first submit
# check 7012; logs was a disaster - submitted separately, manually

for sub in "${subjects[@]}"; do
    for run in 1 2 3 4 5 6; do
        echo "Submitting $sub run $run"
        sbatch --job-name="lss_${sub}_${run}" run_test_response_LSS_glm.sh "$sub" "$run"
    done
done

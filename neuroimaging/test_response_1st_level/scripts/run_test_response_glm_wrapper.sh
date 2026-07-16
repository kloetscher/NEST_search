#!/bin/bash
# submit the test response GLM job for multiple subjects

#subjects=(7002 7004)   
subjects=(7005 7006 7008 7009 7010 7012 7013 7016 7017 7018 7029 7021 7022 7025 7026 7027 7028 7029 7035 7037 7040 7042 7043 7045 7046 7049 7050 7051 7052 7053)


for sub in "${subjects[@]}"; do
    echo "Submitting $sub"
    sbatch --job-name="test_response_${sub}" run_test_response_glm.sh "$sub"
done

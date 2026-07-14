
sub="7001"
nuis_dir="/gpfs/milgram/project/goldfarb/shared/NEST/subjects/${sub}/nuis_regs"


runs="1 2 3 4 5 6"

for n in $runs; do
    run_base="sub_${sub}_search_${n}"
    # create motion regressors (concat existing 6 regressors)
    m1="${nuis_dir}/motion_1_${run_base}"
    m2="${nuis_dir}/motion_2_${run_base}"
    m3="${nuis_dir}/motion_3_${run_base}"
    m4="${nuis_dir}/motion_4_${run_base}"
    m5="${nuis_dir}/motion_5_${run_base}"
    m6="${nuis_dir}/motion_6_${run_base}"
    motion_all="${nuis_dir}/motion_all_${run_base}.txt"
    paste "$m1" "$m2" "$m3" "$m4" "$m5" "$m6" > "$motion_all"
done

#!/bin/bash

# Paper-aligned settings (Appendix B)
horizon_list=(5 10 15)
seed_list=(42 43 44 45 46)

DATA="us_hhs"
SIM_MAT="us_hhs-adj"
LOG="hhs"
MODEL="earth_epi"

epochs=400
hid=64
lr=0.001
wd=1e-5
momentum=0.9
optimizer="sgd"

# Optional GPU list; fallback to 0 if not provided
gpu_list=(0)

for seed in "${seed_list[@]}"; do
  for i in "${!horizon_list[@]}"; do
    gpu_id=${gpu_list[$i % ${#gpu_list[@]}]}
    horizon=${horizon_list[$i]}
    model_option="--model ${MODEL} --epochs ${epochs} --gpu ${gpu_id} --optimizer ${optimizer} --momentum ${momentum} --weight_decay ${wd} --seed ${seed}"
    rnn_option="--n_hidden ${hid}"
    option="--lr ${lr} --dataset ${DATA} --sim_mat ${SIM_MAT} --horizon ${horizon}"
    cmd="python -u ./train.py ${option} ${model_option} ${rnn_option} | tee log/earth_epi/earth_epi.${LOG}.seed-${seed}.hid-${hid}.h-${horizon}.lr-${lr}.wd-${wd}.out"

    echo "$cmd"
    eval "$cmd" &
  done
  wait
 done

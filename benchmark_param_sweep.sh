#!/bin/bash

N=33554432         # problem size (32M)
REPS=64            # kernel repetitions
BLOCKS=168         # grid size (blocks)
REPEAT_EACH=3     
OUTFILE="results_sweep.csv"


echo "block_size,run_id,time_kernel_ms,bw_gbps" > $OUTFILE

 
for BS in 32 64 96 128 160 192 256 320 384 448 512 640 768 896 1024; do
  for i in $(seq 1 $REPEAT_EACH); do
    echo "Running: block_size=$BS (run $i)"
    
    output=$(./scale_benchmark $N $REPS $BLOCKS $BS)
    
    t_kernel=$(echo "$output" | grep "Kernel execution time" | awk '{print $(NF-1)}')
    
    bw=$(echo "$output" | grep "Kernel execution time" -A1 | grep "Bandwidth" | awk '{print $(NF-1)}')
    
    echo "$BS,$i,$t_kernel,$bw" >> $OUTFILE
  done
done

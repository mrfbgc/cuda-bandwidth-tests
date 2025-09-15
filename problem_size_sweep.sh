#!/bin/bash

BLOCKS=1344
BLOCK_SIZE=256
REPS=32
OUTFILE="results_problem_sweep.csv"

echo "problem_size,time_kernel_ms,bw_kernel_gbps,time_d2h_ms,bw_d2h_gbps" > $OUTFILE

for N in 10 100 1000 10000 100000 1000000 10000000 100000000 500000000 1000000000; do
  echo "Running: N=$N"

  output=$(./scale_benchmark $N $REPS $BLOCKS $BLOCK_SIZE)

  t_kernel=$(echo "$output" | grep -i "Kernel execution time" | head -n1 | awk '{print $(NF-1)}')
  t_d2h=$(echo "$output" | grep -i "Device → Host time" | head -n1 | awk '{print $(NF-1)}')

  if [[ "$t_kernel" =~ ^[0-9]+(\.[0-9]+)?$ ]] && [[ "$t_d2h" =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
    bytes=$(echo "$N * 8" | bc)
    bw_kernel=$(echo "scale=3; ($bytes * $REPS) / ($t_kernel * 1000000)" | bc)
    bw_d2h=$(echo "scale=3; $bytes / ($t_d2h * 1000000)" | bc)
  else
    echo "⚠️  Skipping N=$N due to invalid timing output (t_kernel='$t_kernel', t_d2h='$t_d2h')"
    t_kernel=""
    t_d2h=""
    bw_kernel=""
    bw_d2h=""
  fi

  echo "$N,$t_kernel,$bw_kernel,$t_d2h,$bw_d2h" >> $OUTFILE
done

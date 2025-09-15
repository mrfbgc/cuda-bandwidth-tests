import pandas as pd
import matplotlib.pyplot as plt
import numpy as np

df = pd.read_csv("results_problem_sweep.csv")

df = df.sort_values("problem_size")

plt.figure(figsize=(10, 6))
plt.plot(df["problem_size"], df["bw_kernel_gbps"], label="Kernel Bandwidth", marker='o')
plt.plot(df["problem_size"], df["bw_d2h_gbps"], label="Device→Host Bandwidth", marker='s')

plt.xscale('log')
plt.xlabel("Problem Size (N)")
plt.ylabel("Bandwidth (GB/s)")
plt.title("Bandwidth vs Problem Size\n(blocks=1344, threads=256, reps=32)")
plt.grid(True, which="both", ls="--")
plt.legend()
plt.tight_layout()
plt.savefig("problem_size_bandwidth.png")
plt.close()

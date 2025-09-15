import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv("results_sweep.csv")
grouped = df.groupby("block_size")["bw_gbps"].agg(["mean", "std"]).reset_index()

plt.figure(figsize=(10, 6))
plt.errorbar(grouped["block_size"], grouped["mean"], yerr=grouped["std"],
             fmt='o-', capsize=4, label="Mean Bandwidth ± Std")

plt.xlabel("Block Size (threads per block)")
plt.ylabel("Kernel Bandwidth (GB/s)")
plt.title("Block Size vs Bandwidth (N=32M, reps=64, grid=168)")
plt.grid(True)
plt.xticks(grouped["block_size"], rotation=45)
plt.legend()
plt.tight_layout()
plt.savefig("block_bandwidth_plot.png")
plt.close()

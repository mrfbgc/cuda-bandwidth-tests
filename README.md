# GPU Benchmarking

This project contains scripts and code to test GPU memory bandwidth and kernel scaling.

## Files

- **scale_array.cpp** – Simple OpenACC program that scales an array on the GPU and measures runtime.  
- **benchmark_param_sweep.sh** – Runs the CUDA benchmark for a fixed problem size while varying block size. Saves results to `results_sweep.csv`.  
- **plot_benchmark.py** – Plots average kernel bandwidth vs block size from `results_sweep.csv`.  
- **problem_size_sweep.sh** – Runs the CUDA benchmark for different problem sizes. Saves results to `results_problem_sweep.csv`.  
- **plot_problem_sweep.py** – Plots kernel and transfer bandwidth vs problem size.  
- **assignment_6.pdf** – Report with calculations, explanations, and results.  

## Usage

1. Compile CUDA benchmark:  
   ```bash
   nvcc -O3 -o scale_benchmark scale_benchmark.cu
   ```

2. Run block size sweep:  
   ```bash
   ./benchmark_param_sweep.sh
   python3 plot_benchmark.py
   ```

3. Run problem size sweep:  
   ```bash
   ./problem_size_sweep.sh
   python3 plot_problem_sweep.py
   ```

4. Run OpenACC example:  
   ```bash
   g++ -fopenacc scale_array.cpp -o scale_array
   ./scale_array
   ```

## License

This project is licensed under the **MIT License**. See the LICENSE.md file for more info.

## Author

Mehmet Arif Bagci - mehmet.a.bagc@fau.de

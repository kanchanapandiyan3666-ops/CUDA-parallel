
# CUDA Parallel Merge Sort

## Project Description
This project implements parallel Merge Sort using CUDA C++.
It uses GPU threads to merge sorted sections of a large dataset.

## Technologies
- CUDA C++
- NVIDIA GPU
- Google Colab

## Files
- merge_sort.cu: Main CUDA program
- README.md: Project documentation
- Makefile: Build instructions
- run.sh: Execution script
- output.txt: Execution result

## Compilation
nvcc -O2 merge_sort.cu -o merge_sort

## Execution
./merge_sort 100000

## Validation
The program checks whether the output is sorted correctly.

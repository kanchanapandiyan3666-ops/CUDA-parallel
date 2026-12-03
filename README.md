# CUDA Parallel Merge Sort for Large Data Processing

## 📌 Project Overview

This project implements a Parallel Merge Sort algorithm using CUDA C++. The main objective is to demonstrate how GPU parallel processing can be used to sort large datasets efficiently.

The algorithm divides the input data into smaller sections and uses CUDA threads to merge these sections in parallel. The process continues until the complete dataset is sorted.

## 🎯 Objectives

- Implement Merge Sort using CUDA C++.
- Understand GPU-based parallel processing.
- Process large datasets efficiently.
- Explore CUDA kernels and GPU memory management.
- Verify the correctness of sorted output.

## 🛠️ Technologies Used

- **Programming Language:** C++
- **GPU Programming:** NVIDIA CUDA
- **Platform:** Google Colab
- **Compiler:** NVIDIA NVCC
- **Documentation:** Markdown

## ✨ Key Features

- Parallel merging using CUDA kernels.
- Handles large numerical datasets.
- Automatic generation of input data.
- GPU memory allocation and management.
- Output validation to check sorting correctness.
- Supports different input sizes through command-line arguments.

## 📂 Project Structure

```text
CUDA-Parallel-Merge-Sort/
│
├── merge_sort.cu
├── README.md
├── Makefile
├── run.sh
└── output.txt
```

## ⚙️ Installation and Requirements

Requirements:
- NVIDIA GPU
- CUDA Toolkit
- NVCC compiler
- Google Colab or a CUDA-supported environment

## 🚀 How to Compile

Compile the CUDA source code using:

```bash
nvcc -O2 merge_sort.cu -o merge_sort
```

## ▶️ How to Execute

Run the program with the default dataset size:

```bash
./merge_sort 100000
```

To process a larger dataset:

```bash
./merge_sort 1000000
```

Alternatively, use the execution script:

```bash
chmod +x run.sh
./run.sh 100000
```

## 📊 Expected Output

```text
CUDA PARALLEL MERGE SORT

Input size: 100000

First 10 sorted elements: ...

Validation: PASSED
```

The program displays the input size, the first ten sorted elements, and the validation result.

## 🔍 Working Methodology

1. Generate a dataset containing random integer values.
2. Allocate memory on the GPU.
3. Transfer input data from CPU memory to GPU memory.
4. Divide the data into smaller sections.
5. Use CUDA threads to merge sorted sections in parallel.
6. Repeat the merging process until the entire dataset is sorted.
7. Transfer the sorted data back to the CPU.
8. Validate the final sorted output.

## 📚 Learning Outcomes

Through this project, I gained practical knowledge of CUDA programming, parallel algorithms, GPU memory allocation, kernel execution, and large-scale data processing.

## 🏁 Conclusion

The CUDA Parallel Merge Sort project demonstrates the implementation of a parallel sorting algorithm using GPU computing. It provides practical experience in designing CUDA kernels and processing large datasets. This project helped me understand the importance of parallel computing and its applications in high-performance computing.

---

**Project:** CUDA Parallel Merge Sort  
**Platform:** Google Colab  
**Language:** CUDA C++

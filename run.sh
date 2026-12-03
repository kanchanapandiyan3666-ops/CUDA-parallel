
#!/bin/bash
set -e
nvcc -O2 merge_sort.cu -o merge_sort
./merge_sort "${1:-100000}"

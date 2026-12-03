
all:
	nvcc -O2 merge_sort.cu -o merge_sort

run:
	./merge_sort 100000

clean:
	rm -f merge_sort

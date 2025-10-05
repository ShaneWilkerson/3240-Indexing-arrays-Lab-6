#include <stdio.h>   // needed for printf
#include <stdlib.h>  // needed for malloc and free

// function prototype for sdot (defined in sdot.c)
float sdot(int length, float *X, float *Y);

int main(void) {
    const int N = 200000000; // size of the vectors (very large to stress the CPU)
    printf("Running SDOT operation of size %d x 1\n", N); // print what we are running

    // allocate memory on the heap for two float vectors of length N
    float *X = (float *) malloc(N * sizeof(float));
    float *Y = (float *) malloc(N * sizeof(float));

    // call the sdot function to compute the dot product of X and Y
    // (we do not print the result because we only care about performance timing)
    sdot(N, X, Y);

    // free the allocated memory to prevent memory leaks
    free(X);
    free(Y);

    return 0; // end of program
}

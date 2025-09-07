#include "math_info.h"

int add(int a, int b){
    printAdd(a, b, a + b);
    return a + b;
}

int minus(int a, int b){
    printMinus(a, b, a - b);
    return a - b;
}

int multiply(int a, int b){
    printMultiply(a, b, a * b);
    return a * b;
}

int div(int a, int b){
    printDiv(a, b, a / b);
    return a / b;
}
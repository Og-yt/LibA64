#ifndef ARM64ASM_ARM64ASM_H
#define ARM64ASM_ARM64ASM_H

#pragma once

#include <stdint.h>
#include <stddef.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct __ARM64ASM_NODE
{
    int key;
    int height;

    struct __ARM64ASM_NODE *left, *right;
} __ARM64ASM_NODE;

typedef __ARM64ASM_NODE __BST, __AVL;

// math
double arm64asm_add_f64(double lhs, double rhs);
double arm64asm_sub_f64(double lhs, double rhs);
double arm64asm_mul_f64(double lhs, double rhs);
double arm64asm_div_f64(double lhs, double rhs);
uint64_t arm64asm_power_u64(uint64_t lhs, uint64_t rhs);
uint64_t arm64asm_sqrn_u64(uint64_t lhs, uint64_t rhs);

double arm64asm_sin_f64(double x);
double arm64asm_cos_f64(double x);
double arm64asm_tan_f64(double x);
double arm64asm_asin_f64(double x);
double arm64asm_acos_f64(double x);
double arm64asm_atan_f64(double x);

// algorithm
void arm64asm_quickSort(int arr[], int low, int high);
void arm64asm_bubbleSort(int *a, int b);
void arm64asm_insertionSort(int *a, int b);
int arm64asm_binarySearch(const int *a, int n, int key);
void arm64asm_heapSort(int *a, int n);
void arm64asm_mergeSort(int *a, int n, int *temp);
__BST *arm64asm_BSTInsert(__BST *root, __BST *node);
__AVL *arm64asm_AVLInsert(__AVL *root, __AVL *node);
void arm64asm_selectionSort(int arr[], int size);
void arm64asm_shellSort(int arr[], int size);

// string
size_t arm64asm_strlen(const char* str);
int arm64asm_strcmp(const char* a, const char* b);
char *arm64asm_strcpy(char *dest, const char* src);
void *arm64asm_memcpy(void *dest, const void *src, size_t n);
void *arm64asm_memset(void *dest, int src, size_t n);
void *arm64asm_memset128(void *dest, int src, size_t n);
int arm64asm_memcmp(const void *s1, const void *s2, size_t n);
char *arm64asm_strdup(const char* str);

#ifdef __cplusplus
}
#endif

#endif

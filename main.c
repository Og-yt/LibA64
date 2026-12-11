#include <stdio.h>
#include "include/arm64asm/arm64asm.h"

int main()
{
    printf("%f", arm64asm_add_f64(1, 4));
}
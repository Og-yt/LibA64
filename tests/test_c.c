#include "main.h"

int main(void)
{
    if (arm64asm_add_f64(1.25, 2.5) != 3.75)
        return 1;
    if (arm64asm_add_f64(-1.5, 1.5) != 0.0)
        return 2;
    if (arm64asm_sub_f64(7.5, 2.25) != 5.25)
        return 3;
    if (arm64asm_sub_f64(-1.5, 1.5) != -3.0)
        return 4;

    return 0;
}

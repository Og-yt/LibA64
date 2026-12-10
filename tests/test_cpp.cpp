#include <arm64asm/arm64asm.h>

int main()
{
    return arm64asm_add_f64(1.0, 2.0) == 3.0
        && arm64asm_sub_f64(5.0, 2.0) == 3.0
        ? 0
        : 1;
}

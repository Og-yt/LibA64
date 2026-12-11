# LibA64

LibA64 is a C and C++ library containing Windows ARM64 assembly routines.
The initial release provides double-precision addition and subtraction and
targets the Windows ARM64 GNU ABI with Clang/LLVM.

## Requirements

- CMake 3.21 or newer
- Ninja
- Clang/LLVM with the `aarch64-w64-windows-gnu` target

The build produces Windows ARM64 binaries. Run the tests on a Windows ARM64
machine or configure a suitable emulator; cross-compiling on another
architecture only builds the test executables.

## Build and package

From the project directory, configure and build either library type:

```powershell
cmake --preset windows-arm64-static
cmake --build --preset windows-arm64-static

cmake --preset windows-arm64-shared
cmake --build --preset windows-arm64-shared
```

The build also creates `arm64asm_example.exe` from `main.c`, linked to the
library. Run the example from the selected build directory on Windows ARM64;
building `main.c` alone does not link the library.

Create a distributable ZIP for the selected build:

```powershell
cmake --build --preset windows-arm64-static --target package
```

The ZIP contains the library, public headers, CMake package files, license,
and this document. The shared build includes the DLL and its import library.
For shared-library applications, place `bin/arm64asm.dll` beside the
application executable or on the Windows DLL search path.

On a Windows ARM64 machine, run the tests with:

```powershell
ctest --test-dir build/windows-arm64-static --output-on-failure
```

## Use from another CMake project

Install the package to a prefix:

```powershell
cmake --install build/windows-arm64-static --prefix C:\arm64asm
```

Then link the exported target:

```cmake
find_package(Arm64ASM CONFIG REQUIRED)
target_link_libraries(my_app PRIVATE Arm64ASM::arm64asm)
```

Use the public API from either C or C++:

```c
#include <arm64asm/arm64asm.h>

double sum = arm64asm_add_f64(1.25, 2.5);
double difference = arm64asm_sub_f64(7.5, 2.25);
```

`main.h` is retained as a convenience include and forwards to the public
header. New code should include `<arm64asm/arm64asm.h>` directly.

The Windows ARM64 GNU ABI build is not binary-compatible with MSVC-built
libraries. An MSVC ABI package requires a separate build configuration.
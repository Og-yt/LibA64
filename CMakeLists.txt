cmake_minimum_required(VERSION 3.21)

project(arm64asm
    VERSION 0.1.0
    DESCRIPTION "C and C++ library with ARM64 assembly routines"
    LANGUAGES C CXX ASM
)

include(GNUInstallDirs)
include(CMakePackageConfigHelpers)
include(CTest)

if(NOT CMAKE_SYSTEM_NAME STREQUAL "Windows")
    message(FATAL_ERROR "This release currently supports Windows ARM64 only.")
endif()

if(NOT CMAKE_SYSTEM_PROCESSOR MATCHES "^(ARM64|aarch64)$")
    message(FATAL_ERROR "This release requires an ARM64 target.")
endif()

set(ARM64ASM_SOURCES
    src/arch/aarch64/windows/math/add.asm
    src/arch/aarch64/windows/math/sub.asm
)
set_source_files_properties(${ARM64ASM_SOURCES} PROPERTIES LANGUAGE ASM)
if(CMAKE_ASM_COMPILER_ID STREQUAL "Clang")
    set_source_files_properties(${ARM64ASM_SOURCES} PROPERTIES
        COMPILE_OPTIONS "-Wno-unused-command-line-argument"
    )
endif()

add_library(arm64asm ${ARM64ASM_SOURCES})
add_library(Arm64ASM::arm64asm ALIAS arm64asm)

set_target_properties(arm64asm PROPERTIES
    EXPORT_NAME arm64asm
)
if(BUILD_SHARED_LIBS AND WIN32)
    set_target_properties(arm64asm PROPERTIES
        PREFIX ""
        WINDOWS_EXPORT_ALL_SYMBOLS ON
    )
endif()

target_include_directories(arm64asm
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

add_executable(arm64asm_example main.c)
target_link_libraries(arm64asm_example PRIVATE Arm64ASM::arm64asm)

if(BUILD_TESTING)
    add_test(NAME arm64asm.example COMMAND arm64asm_example)
    set_tests_properties(arm64asm.example PROPERTIES
        PASS_REGULAR_EXPRESSION "^5\\.000000"
    )

    add_executable(arm64asm_test_c tests/test_c.c)
    target_link_libraries(arm64asm_test_c PRIVATE Arm64ASM::arm64asm)
    add_test(NAME arm64asm.c-api COMMAND arm64asm_test_c)

    add_executable(arm64asm_test_cpp tests/test_cpp.cpp)
    target_link_libraries(arm64asm_test_cpp PRIVATE Arm64ASM::arm64asm)
    add_test(NAME arm64asm.cpp-api COMMAND arm64asm_test_cpp)
endif()

install(TARGETS arm64asm
    EXPORT Arm64ASMTargets
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
    INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
)
install(DIRECTORY include/ DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})
install(FILES main.h DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})
install(FILES LICENSE
    DESTINATION ${CMAKE_INSTALL_DATADIR}/licenses/arm64asm
)
install(FILES README.md
    DESTINATION ${CMAKE_INSTALL_DOCDIR}
)

set(ARM64ASM_CMAKE_INSTALL_DIR
    "${CMAKE_INSTALL_LIBDIR}/cmake/Arm64ASM"
)

configure_package_config_file(
    cmake/Arm64ASMConfig.cmake.in
    "${CMAKE_CURRENT_BINARY_DIR}/Arm64ASMConfig.cmake"
    INSTALL_DESTINATION "${ARM64ASM_CMAKE_INSTALL_DIR}"
)
write_basic_package_version_file(
    "${CMAKE_CURRENT_BINARY_DIR}/Arm64ASMConfigVersion.cmake"
    VERSION ${PROJECT_VERSION}
    COMPATIBILITY SameMajorVersion
)
install(EXPORT Arm64ASMTargets
    FILE Arm64ASMTargets.cmake
    NAMESPACE Arm64ASM::
    DESTINATION "${ARM64ASM_CMAKE_INSTALL_DIR}"
)
install(FILES
    "${CMAKE_CURRENT_BINARY_DIR}/Arm64ASMConfig.cmake"
    "${CMAKE_CURRENT_BINARY_DIR}/Arm64ASMConfigVersion.cmake"
    DESTINATION "${ARM64ASM_CMAKE_INSTALL_DIR}"
)

if(BUILD_SHARED_LIBS)
    set(ARM64ASM_PACKAGE_LINKAGE shared)
else()
    set(ARM64ASM_PACKAGE_LINKAGE static)
endif()

set(CPACK_PACKAGE_NAME arm64asm)
set(CPACK_PACKAGE_VENDOR "ARM64ASM contributors")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "${PROJECT_DESCRIPTION}")
set(CPACK_PACKAGE_VERSION ${PROJECT_VERSION})
set(CPACK_PACKAGE_FILE_NAME
    "${CPACK_PACKAGE_NAME}-${PROJECT_VERSION}-windows-arm64-gnu-${ARM64ASM_PACKAGE_LINKAGE}"
)
set(CPACK_PACKAGE_INSTALL_DIRECTORY arm64asm)
set(CPACK_PACKAGE_LICENSE_FILE "${CMAKE_CURRENT_SOURCE_DIR}/LICENSE")
set(CPACK_GENERATOR ZIP)
include(CPack)

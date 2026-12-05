# OpenTTD's CMake cross-configured for Windows with Ubuntu's MinGW-w64 (its GCC, posix threads), for run.sh --windows:
# only for its compile_commands.json (the Windows sources and -D flags) and its generated files, which its host tools
# strgen and settingsgen write (those of the Linux configuration, HOST_BINARY_DIR); kpp builds the program.
set(CMAKE_SYSTEM_NAME Windows)
set(CMAKE_SYSTEM_PROCESSOR x86_64)
set(CMAKE_C_COMPILER x86_64-w64-mingw32-gcc-posix)
set(CMAKE_CXX_COMPILER x86_64-w64-mingw32-g++-posix)
set(CMAKE_RC_COMPILER x86_64-w64-mingw32-windres)
set(CMAKE_FIND_ROOT_PATH /usr/x86_64-w64-mingw32)
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)

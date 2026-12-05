# kpp/run.sh --macos --game: OpenTTD's CMake looks for SDL3 on every system but macOS, where its game draws through
# Cocoa, in Objective-C++ (src/video/cocoa/), which kpp does not read. Included at the end of OpenTTD's project() call
# (CMAKE_PROJECT_INCLUDE), this looks for it on macOS too, so that the game's video is SDL3's, as on Linux; its fonts,
# text layout, sound and music stay macOS's own (WITH_COCOA: CoreText, AudioUnit, AudioToolbox), C++ over C APIs.
# OpenTTD's sources stay as they are, and its C++ build of the same configuration has both video drivers (`-v sdl`).
find_package(SDL3)

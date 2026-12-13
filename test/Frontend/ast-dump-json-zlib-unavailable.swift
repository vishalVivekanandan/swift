// Compilers built without zlib must reject json-zlib cleanly instead of
// crashing in the compressor. Windows does not currently build with zlib.
// REQUIRES: OS=windows-msvc

// RUN: not %target-swift-frontend -dump-ast -dump-ast-format json-zlib %s -o - 2>&1 | %FileCheck %s
// CHECK: error: this compiler was not built with zlib compression support enabled; '-dump-ast-format json-zlib' cannot be used

let x = 1

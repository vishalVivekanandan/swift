// RUN: %empty-directory(%t)
// RUN: %target-build-swift %s -o %t/a.out
// RUN: %target-codesign %t/a.out
// RUN: env %env-SWIFT_BACKTRACE=warnings=suppressed,format=bogus %target-run %t/a.out 2>&1 | %FileCheck %s --check-prefix=QUIET
// RUN: env %env-SWIFT_BACKTRACE=format=bogus %target-run %t/a.out 2>&1 | %FileCheck %s --check-prefix=LOUD

// REQUIRES: executable_test
// REQUIRES: backtracing
// REQUIRES: OS=macosx || OS=linux-gnu
// UNSUPPORTED: use_os_stdlib
// UNSUPPORTED: back_deployment_runtime

// QUIET-NOT: unknown backtrace format
// QUIET: hello
// LOUD: swift runtime: unknown backtrace format 'bogus'

print("hello")

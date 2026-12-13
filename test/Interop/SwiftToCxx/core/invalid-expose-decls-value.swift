// RUN: %empty-directory(%t)
// RUN: not %target-swift-frontend %s -module-name M -typecheck -emit-clang-header-path %t/M.h -clang-header-expose-decls=all-pubic 2>&1 | %FileCheck %s

// CHECK: error: invalid value 'all-pubic' in '-clang-header-expose-decls=all-pubic'

public func f() {}

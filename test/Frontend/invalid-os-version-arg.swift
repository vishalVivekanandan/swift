// Versions with more than five components cannot be represented as an
// llvm::VersionTuple and must be rejected rather than crash.

// RUN: not %target-swift-frontend -typecheck %s -target-sdk-version 1.2.3.4.5.6 2>&1 | %FileCheck %s --check-prefix=SDK
// RUN: not %target-swift-frontend -typecheck %s -target-min-inlining-version 1.2.3.4.5.6 2>&1 | %FileCheck %s --check-prefix=INL
// RUN: %target-swift-frontend -typecheck %s -target-sdk-version 1.2.3.4.5

// SDK: error: invalid value '1.2.3.4.5.6' in '-target-sdk-version 1.2.3.4.5.6'
// INL: error: invalid value '1.2.3.4.5.6' in '-target-min-inlining-version 1.2.3.4.5.6'

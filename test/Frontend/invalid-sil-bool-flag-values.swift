// RUN: not %target-swift-frontend -typecheck %s -enable-lexical-lifetimes=bogus 2>&1 | %FileCheck %s --check-prefix=LEX
// RUN: not %target-swift-frontend -typecheck %s -enable-destroy-hoisting=bogus 2>&1 | %FileCheck %s --check-prefix=DH
// RUN: not %target-swift-frontend -typecheck %s -enable-pack-metadata-stack-promotion=bogus 2>&1 | %FileCheck %s --check-prefix=PACK
// RUN: not %target-swift-frontend -typecheck %s -enable-copy-propagation=bogus 2>&1 | %FileCheck %s --check-prefix=COPY

// LEX: error: invalid value 'bogus' in '-enable-lexical-lifetimes=bogus'
// DH: error: invalid value 'bogus' in '-enable-destroy-hoisting=bogus'
// PACK: error: invalid value 'bogus' in '-enable-pack-metadata-stack-promotion=bogus'
// COPY: error: invalid value 'bogus' in '-enable-copy-propagation=bogus'

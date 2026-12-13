// A block doc comment with CRLF line endings should produce the same lines as
// with LF. The input is generated so that git cannot normalize its newlines.

// RUN: %empty-directory(%t)
// RUN: %{python} -c "import sys; sys.stdout.buffer.write(b'/**\r\n * Hello\r\n * World\r\n */\r\npublic func f() {}\r\n')" > %t/CRLF.swift
// RUN: %target-build-swift %t/CRLF.swift -module-name CRLF -emit-module-path %t/CRLF.swiftmodule
// RUN: %target-swift-symbolgraph-extract -module-name CRLF -I %t -pretty-print -output-dir %t
// RUN: %FileCheck %s --input-file %t/CRLF.symbols.json

// CHECK:     "docComment": {
// CHECK:       "lines": [
// CHECK-NOT:   "text"
// CHECK:       "text": "Hello"
// CHECK-NOT:   "text"
// CHECK:       "text": "World"
// CHECK-NOT:   "text"
// CHECK:       "text": " "
// CHECK-NOT:   "text"
// CHECK:       ]

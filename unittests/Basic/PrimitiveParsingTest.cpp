//===--- PrimitiveParsingTest.cpp -----------------------------------------===//
//
// This source file is part of the Swift.org open source project
//
// Copyright (c) 2026 Apple Inc. and the Swift project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See https://swift.org/LICENSE.txt for license information
// See https://swift.org/CONTRIBUTORS.txt for the list of Swift project authors
//
//===----------------------------------------------------------------------===//

#include "swift/Basic/PrimitiveParsing.h"
#include "llvm/ADT/SmallVector.h"
#include "gtest/gtest.h"

using namespace swift;

TEST(PrimitiveParsing, MeasureNewline) {
  EXPECT_EQ(0u, measureNewline(""));
  EXPECT_EQ(1u, measureNewline("\n"));
  EXPECT_EQ(1u, measureNewline("\r"));
  EXPECT_EQ(1u, measureNewline("\rx"));
  EXPECT_EQ(2u, measureNewline("\r\n"));
  EXPECT_EQ(2u, measureNewline("\r\nx"));
}

TEST(PrimitiveParsing, SplitIntoLinesCRLF) {
  SmallVector<StringRef, 4> Lines;
  splitIntoLines("a\r\nb\r\nc", Lines);
  ASSERT_EQ(3u, Lines.size());
  EXPECT_EQ("a", Lines[0]);
  EXPECT_EQ("b", Lines[1]);
  EXPECT_EQ("c", Lines[2]);
}

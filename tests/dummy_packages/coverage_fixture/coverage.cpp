// Copyright 2026 The Autoware Contributors
// SPDX-License-Identifier: Apache-2.0

#include <gtest/gtest.h>

// A multi-line TEST macro can give lcov two end lines for the same function.
TEST(Coverage, Macro)
{
  SUCCEED();
}

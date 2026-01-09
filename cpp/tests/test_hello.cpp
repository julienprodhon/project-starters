#include <gtest/gtest.h>

TEST(HelloTest, BasicAssertion) {
  EXPECT_EQ(1 + 1, 2);
  EXPECT_TRUE(true);
}

TEST(HelloTest, StringComparison) {
  std::string hello = "Hello, World!";
  EXPECT_EQ(hello, "Hello, World!");
}

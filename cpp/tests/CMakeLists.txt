# Download Google Test
include(FetchContent)
FetchContent_Declare(
  googletest
  GIT_REPOSITORY https://github.com/google/googletest.git
  GIT_TAG v1.15.2
)
# Prevent overriding the parent project's compiler/linker settings
set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(googletest)

# Test executable
add_executable(test_hello test_hello.cpp)
target_link_libraries(test_hello PRIVATE gtest_main)

# Register test
include(GoogleTest)
gtest_discover_tests(test_hello)

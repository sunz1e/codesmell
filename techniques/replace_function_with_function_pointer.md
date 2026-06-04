# Replace Function with Function Pointer

## Description
In procedural languages (C), replace a hardcoded function call with a call through a function pointer that can be redirected in tests.

## Why Use It
- C-style dependency injection.

## Steps
1. Create a function pointer variable.
2. Initialize it to point to the real function.
3. Change the code to call via the pointer.
4. In tests, reassign the pointer to a fake function.

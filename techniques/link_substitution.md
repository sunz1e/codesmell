# Link Substitution

## Description
Swap out a library or object file at link time to provide fake implementations.

## Why Use It
- Very powerful in compiled languages (C/C++) for replacing entire modules without changing source code.

## Steps
1. Create a fake library with identical function signatures.
2. Modify the build script for the test executable to link the fake library instead of the real one.

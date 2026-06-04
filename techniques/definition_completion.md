# Definition Completion

## Description
Declare a method in a header or interface, but provide a different implementation during testing.

## Why Use It
- A simple way to break dependencies in languages like C or C++ without using virtual methods.

## Steps
1. Identify a method you want to bypass during tests.
2. Provide an alternate implementation in a test-only source file.
3. Link the test executable with the test-only file instead of the production file.

# Preprocessing Seam

## Description
A seam where you use C/C++ preprocessor macros (`#define`) to replace functions or variables before compilation.

## Why Use It
- A last-resort but effective way to break dependencies in legacy C/C++ code.

## Steps
Use `#define` in your test file to redefine a production function to a mock function before including the source file.

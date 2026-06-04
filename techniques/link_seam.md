# Link Seam

## Description
A seam where you change behavior by swapping compiled files or libraries during the build process.

## Why Use It
- Crucial for languages like C/C++ where object substitution is harder.

## Steps
Modify your makefile or build script to link against a mock library instead of the production one.

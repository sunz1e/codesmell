# Subclass and Override Method

## Description
Create a subclass specifically for testing and override problematic virtual methods.

## Why Use It
- The bread-and-butter technique for getting C++/Java/C# classes under test without changing architecture.

## Steps
1. Make the method virtual/protected if it isn't already.
2. In the test, create a subclass.
3. Override the method to return a dummy value.


## Solves Smells
- [Global Dependency](.codesmell/smells/global_dependency.md)

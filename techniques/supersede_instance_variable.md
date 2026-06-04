# Supersede Instance Variable

## Description
Provide a method (often package-private) to swap out an instance variable after construction.

## Why Use It
- Useful when you cannot Parameterize Constructor.

## Steps
1. Add a method like `supersedeDependency(Dependency d)`.
2. In the test, instantiate the object, then call the supersede method.

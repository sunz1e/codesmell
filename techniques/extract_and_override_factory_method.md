# Extract and Override Factory Method

## Description
Similar to Extract and Override Call, but specifically used to isolate object creation (the `new` keyword).

## Why Use It
- Object creation is a common source of hardcoded dependencies.

## Steps
1. Identify where a problematic object is created.
2. Extract the creation into a virtual factory method (e.g., `makeWidget()`).
3. Subclass and override the factory method in the test to return a mock or fake.


## Solves Smells
- [Hidden Dependency](.codesmell/smells/hidden_dependency.md)

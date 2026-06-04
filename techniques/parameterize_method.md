# Parameterize Method

## Description
If a method creates a dependency internally, change the method to accept that dependency as a parameter.

## Why Use It
- Isolates the method from the creation logic, allowing fakes to be passed.

## Steps
1. Add the dependency as a parameter to the method signature.
2. Remove the internal instantiation.
3. Update all callers.


## Solves Smells
- [Hidden Dependency](.codesmell/smells/hidden_dependency.md)

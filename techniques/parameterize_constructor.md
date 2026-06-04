# Parameterize Constructor

## Description
Change a constructor to accept its dependencies as parameters rather than instantiating them internally.

## Why Use It
- The standard form of Dependency Injection. Makes it easy to pass fakes.

## Steps
1. Add a parameter to the constructor for the dependency.
2. Assign the parameter to the instance variable instead of calling `new`.
3. Update callers to pass the dependency.


## Solves Smells
- [Hidden Dependency](.codesmell/smells/hidden_dependency.md)

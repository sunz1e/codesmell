# Introduce Static Setter

## Description
Add a static setter to a Singleton to allow tests to inject a fake instance.

## Why Use It
- Singletons are notorious for preventing isolated tests.

## Steps
1. Add a `setInstance()` static method to the Singleton.
2. In the test setup, create a fake instance and call the setter.
3. Ensure the test teardown restores the original state.


## Solves Smells
- [Global Dependency](.codesmell/smells/global_dependency.md)

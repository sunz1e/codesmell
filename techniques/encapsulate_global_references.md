# Encapsulate Global References

## Description
Wrap global variables or singletons in a class that can be faked or subclassed.

## Why Use It
- Globals make testing difficult because tests cannot easily isolate state.
- Encapsulation allows substitution during testing.

## Steps
1. Identify the global reference.
2. Create a new class with methods to access and modify the global.
3. Replace all direct global access with calls to the new class.
4. Use another technique (like Extract and Override) to fake the new class in tests.

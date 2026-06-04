# Replace Global Reference with Getter

## Description
Create a getter method for a global variable and use Extract and Override Getter to fake it.

## Why Use It
- Combines global encapsulation with subclass overriding.

## Steps
1. Create a getter for the global.
2. Replace direct access with the getter.
3. Subclass and override the getter in tests.

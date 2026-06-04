# Introduce Instance Delegator

## Description
Create an instance method that delegates to a static method to allow overriding in tests.

## Why Use It
- Static methods can't easily be mocked or overridden. Delegating them through an instance method allows overriding.

## Steps
1. Create an instance method on the class.
2. Have the instance method call the static method.
3. Use Extract and Override on the instance method.

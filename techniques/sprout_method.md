# Sprout Method

## Description
When you need to add a new feature to a system and it can be formulated completely as new code, write the code in a new method. Call it from the places where the new functionality needs to execute.

## Why Use It
- It allows you to separate new code from old code.
- You can write tests for the new code easily.
- It doesn't significantly complicate the existing method, although it adds a method call.

## Steps
1. Discover where you need to make the change.
2. If the change can be formulated as a single sequence of statements in one place, write a new method.
3. Determine what local variables from the existing method are needed by the new method and pass them as arguments.
4. Determine whether the sprouted method will need to return values to the existing method.
5. Develop the sprout method using Test-Driven Development (TDD).
6. Modify the existing method to call the new method.

## Example Scenario
You have a large, untested method where you need to add a date check before performing an operation. Instead of injecting the complex date logic directly into the middle of the large method, you "sprout" a `isDateValid()` method, test it independently, and just call it in the large method.


## Solves Smells
- [Monster Method](.codesmell/smells/monster_method.md)

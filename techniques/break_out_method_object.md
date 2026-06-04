# Break Out Method Object

## Description
Move a long, complex method into a new class. The local variables of the method become instance variables of the new class.

## Why Use It
- Makes the method easier to test by isolating it in its own class.
- Allows you to extract smaller methods without passing around numerous parameters.

## Steps
1. Create a class named after the method you are extracting.
2. Create a constructor that takes the original object and all arguments of the method.
3. Declare the local variables of the method as instance variables.
4. Give the new class a method called `invoke()` or `run()` and copy the body of the original method into it.


## Solves Smells
- [Monster Method](.codesmell/smells/monster_method.md)

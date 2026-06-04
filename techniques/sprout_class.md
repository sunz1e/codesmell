# Sprout Class

## Description
Similar to Sprout Method, but used when you cannot easily instantiate the class to test a Sprout Method, or when the new method would add unrelated responsibilities to the class (violating the Single Responsibility Principle). You create a new class to hold the new logic.

## Why Use It
- It lets you move forward with your work without getting stuck in a dependency hell trying to instantiate a legacy class.
- It guides you toward better design by forcing new concepts into their own classes.

## Steps
1. Discover where you need to make the change.
2. If the change can be formulated as a single sequence of statements in one place, create a new class.
3. Determine what local variables from the existing method are needed and pass them to the new class's constructor or method.
4. Develop the sprout class using Test-Driven Development (TDD).
5. Modify the existing method to instantiate and call the sprout class.

## Example Scenario
You need to add a tax calculation into a `ShoppingCart` class. `ShoppingCart` is massive and requires a database connection to be instantiated. Instead of adding `calculateTax()` to `ShoppingCart`, you sprout a `TaxCalculator` class, pass the necessary values to it, and call it from `ShoppingCart`.


## Solves Smells
- [God Class (Too Big Class)](.codesmell/smells/god_class.md)

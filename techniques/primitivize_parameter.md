# Primitivize Parameter

## Description
Change a method to accept primitive types instead of complex objects if it only needs primitive data.

## Why Use It
- Prevents the need to construct a massive object graph just to satisfy a method signature.

## Steps
1. Identify the data the method actually extracts from the object.
2. Add primitive parameters for that data.
3. Remove the object parameter and update callers.


## Solves Smells
- [Onion Parameter](.codesmell/smells/onion_parameter.md)

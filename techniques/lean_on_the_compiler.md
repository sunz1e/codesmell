# Lean on the Compiler

In statically typed languages, you can use the compiler to find references to a method, class, or variable you want to change. By changing the declaration first (or making a method abstract, or changing a type), you let the compiler errors guide you to all the places in the codebase that need to be updated. This is particularly useful when you do not yet have tests covering the area.


## Solves Smells
- [Hyperactive Mutation (Fear of Breaking Things)](.codesmell/smells/hyperactive_mutation.md)

# Push Down Dependency

## Description
Move a messy dependency down into a new subclass, leaving the original class clean and abstract.

## Why Use It
- Useful when you can't easily extract the clean logic out.

## Steps
1. Make the original class abstract.
2. Create a subclass and move the dependency-laden code into it.
3. Test the abstract class.


## Solves Smells
- [Fat Constructor / Construction Bloat](.codesmell/smells/fat_constructor.md)

# Extract Implementer

## Description
Turn a concrete class into an interface, rename the original class, and have it implement the interface.

## Why Use It
- Helps break deep dependencies when many classes depend on a concrete class.

## Steps
1. Create an interface with the same name as the original class (rename original class first).
2. Have the renamed original class implement the interface.
3. Adjust instantiations to use the original class's new name.


## Solves Smells
- [God Class (Too Big Class)](.codesmell/smells/god_class.md)

# Pull Up Feature

## Description
Move a method or field into a superclass so it can be tested independently of the concrete class's other messy dependencies.

## Why Use It
- Helps test isolated features when the subclass is too tightly coupled to instantiate.

## Steps
1. Identify the feature to isolate.
2. Create an abstract superclass if one doesn't exist.
3. Move the feature up to the superclass.

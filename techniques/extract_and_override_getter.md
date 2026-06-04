# Extract and Override Getter

## Description
Instead of accessing a dependency directly, use a getter method, and override the getter in your test subclass.

## Why Use It
- Helpful for lazy initialization or when an object is needed in multiple places.

## Steps
1. Create a getter for the dependency.
2. Replace all field accesses with calls to the getter.
3. Subclass and override the getter in the test to return a fake.

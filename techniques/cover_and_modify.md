# Cover and Modify

## Description
The safer way to make changes: put tests over the code you are going to change before you change it. This is in contrast to the risky 'Edit and Pray' methodology.

## Why Use It
- Provides a safety net (a software vise) that catches unintended behavioral changes.
- Greatly reduces fear when refactoring or adding features.

## Steps
1. Identify the area you need to change.
2. Write tests that cover the existing behavior of that area.
3. Make your changes and use the tests to verify you haven't broken anything.


## Solves Smells
- [Edit and Pray (Lack of Feedback)](.codesmell/smells/edit_and_pray.md)

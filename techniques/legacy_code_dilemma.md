# The Legacy Code Dilemma

## Description
When we change code, we should have tests in place. To put tests in place, we often have to change code.

## Why Use It
- This is the central paradox of working with legacy code.
- Understanding this dilemma helps developers justify making small, careful dependency-breaking refactorings without tests in order to get tests in place.

## Steps
Break dependencies using conservative refactoring techniques (like Extract Interface or Subclass and Override Method) to get the code into a test harness, then write tests, then do larger refactorings.

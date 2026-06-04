# Characterization Test

## Description
A test written to characterize the *actual* behavior of existing code, not the intended behavior.

## Why Use It
- Provides a safety net before refactoring by locking in current behavior.

## Steps
1. Call the method with a set of inputs.
2. Write a dummy assertion (e.g. assert equals 'foo').
3. Run the test and see what it actually outputs.
4. Update the assertion with the actual output.

## Heuristic for Writing Characterization Tests
1. Write tests for the area where you will make your changes. Write as many cases as you feel you need to understand the behavior of the code.
2. After doing this, take a look at the specific things you are going to change, and attempt to write tests for those.
3. If you are attempting to extract or move some functionality, write tests that verify the existence and connection of those behaviors on a case-by-case basis. Verify that you are exercising the code that you are going to move and that it is connected properly. Exercise conversions.

# Pass Null

## Description
Pass a null value (or equivalent empty value) as a parameter to a method in a test, if the code path you are testing doesn't actually use that parameter.

## Why Use It
- The fastest way to bypass an Irritating Parameter without changing any production code.
- Often used in Characterization Tests to discover if a parameter is truly needed.

## Steps
1. Identify the difficult parameter.
2. In the test, pass `null` instead of trying to instantiate the parameter.
3. Run the test. If it throws a NullPointerException, you must use a different technique. If it passes, you're done.


## Solves Smells
- [Irritating Parameter](.codesmell/smells/irritating_parameter.md)
- [Onion Parameter](.codesmell/smells/onion_parameter.md)

# Expose Static Method

## Description
If a private or protected method does not use instance variables, make it a public static method so it can be tested independently.

## Why Use It
- Bypasses the need to instantiate a complex object just to test a utility function.

## Steps
1. Identify a method that doesn't use instance data.
2. Change its signature to be `static` and public.
3. Write tests against the static method.

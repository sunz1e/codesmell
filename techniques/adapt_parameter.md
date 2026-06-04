# Adapt Parameter

## Description
When you can't use Extract Interface on a parameter's class or when a parameter is difficult to fake, wrap the parameter that is coming in to break the dependency on the API/interface.

## Why Use It
- Allows you to bypass difficult-to-fake parameters.
- Keeps you from having to implement massive interfaces just for testing.

## Steps
1. Create a new interface that you will use in your method.
2. Create a wrapper class that implements the new interface and delegates to the original parameter.
3. Modify the original method to accept the new interface.


## Solves Smells
- [Irritating Parameter](.codesmell/smells/irritating_parameter.md)

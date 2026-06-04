# Fake Object

## Description
An object that impersonates some collaborator of your class when it is being tested.

## Why Use It
- A fake object can return hardcoded values or record calls, allowing you to test the logic of your class in isolation.

## Steps
1. Extract an interface for the collaborator.
2. Create a test class implementing the interface.
3. Inject the fake object into your class during testing.

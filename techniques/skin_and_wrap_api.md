# Skin and Wrap the API

## Description
Create interfaces that mirror the API as closely as possible, and implement wrappers that delegate to the real API.

## Why Use It
- Allows you to mock out a third-party API completely.
- Useful when you want to get all of your code under test without worrying about external constraints.

## Steps
1. Identify the API classes you use.
2. Create an interface with identical method signatures.
3. Create a wrapper class that implements the interface and delegates to the real API.
4. Change your code to depend on the interface.

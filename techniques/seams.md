# Seams

## Description
A Seam is a place where you can alter behavior in your program without editing in that place. It's the core concept behind bringing legacy code under test. When you break a dependency, you are usually creating a seam.

## Why Use It
- Seams allow you to substitute behavior for testing (like using a mock database instead of a real one).
- They help you isolate the code you want to test from its surrounding environment.

## Types of Seams
1. **Preprocessing Seams:** Available in languages like C/C++ via macros. You can redefine a macro during testing.
2. **Link Seams:** Available in many compiled languages. You can substitute a different library or object file during the linking phase of the build.
3. **Object Seams:** The most common seam in object-oriented languages. You alter behavior by supplying a different object (e.g., passing a subclass or an interface implementation).

## Example Scenario
If `Class A` calls a method on `Class B`, and `Class B` is a global or directly instantiated, there is no seam. If you change `Class A` to accept an interface `IB` instead, you have created an Object Seam. In your test, you can pass a `MockB` to alter the behavior without changing the code of `Class A`.

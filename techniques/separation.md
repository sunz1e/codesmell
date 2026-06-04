# Separation

## Description
Breaking dependencies to separate our code so that we can run it in a test harness outside of its production environment.

## Why Use It
- Often, code relies on heavy dependencies (DB, UI, Hardware) that make it impossible to instantiate in a unit test.

## Steps
Use dependency-breaking techniques to isolate the class from its heavy dependencies.

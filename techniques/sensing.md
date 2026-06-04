# Sensing

## Description
Breaking dependencies to sense when we can't access values our code computes.

## Why Use It
- When a method computes a value but doesn't return it (e.g., updates a UI or DB), we need a way to 'sense' what it did in our tests.

## Steps
Use techniques like Extract Interface or Mock Objects to pass in a fake collaborator that records the computed values.

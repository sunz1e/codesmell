# Responsibility-Based Extraction

## Description
Extract behavior into a new class based on single-responsibility principles, rather than blindly wrapping the entire API.

## Why Use It
- Produces a better design by hiding the API behind a domain-specific interface.
- Better when the API is large but you only use a small subset of it.

## Steps
1. Identify the higher-level responsibility your code needs from the API.
2. Create an interface for that responsibility.
3. Implement the interface with a class that uses the API to fulfill the responsibility.


## Solves Smells
- [API Coupling / All API Calls](.codesmell/smells/api_coupling.md)

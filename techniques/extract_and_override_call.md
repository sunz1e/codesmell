# Extract and Override Call

## Description
Extract a hardcoded dependency or problematic call into a separate virtual/protected method, then subclass and override that method in tests.

## Why Use It
- Very safe and easy way to break a local dependency without changing the overall class structure.

## Steps
1. Identify the problematic call.
2. Extract it into a new protected/virtual method.
3. In your test, create a subclass that overrides the new method to do nothing or return a dummy value.

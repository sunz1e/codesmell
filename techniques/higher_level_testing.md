# Higher-Level Testing

## Description
Tests that cover scenarios and interactions in an application, larger than a unit test.

## Why Use It
- While unit tests localize errors and run fast, higher-level tests pin down behavior for a set of classes at a time.
- Useful when you can't easily break dependencies for a specific class but can test it in conjunction with others.

## Steps
Write integration or acceptance tests around a cluster of classes to verify their combined behavior before attempting finer-grained refactoring.

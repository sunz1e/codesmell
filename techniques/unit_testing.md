# Unit-Testing

In the context of legacy code, a unit test must run fast (usually < 0.1 seconds) and help pinpoint errors. Tests that hit databases, file systems, or external APIs are integration tests, not unit tests, and do not provide the immediate feedback required for safe refactoring.

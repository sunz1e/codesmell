# Introduce Sensing Variable

When working with Monster Methods or deeply nested logic, it is often difficult to verify if a certain path is executed or what values are computed. Introduce Sensing Variable involves adding a temporary variable (often a member variable) to record information during the execution of a method. This allows you to write tests that assert against the sensing variable, giving you visibility into the method's internal behavior without having to extract the entire structure immediately. Once the method is broken down and tests can verify behavior directly, the sensing variable can be removed.


## Solves Smells
- [Monster Method](.codesmell/smells/monster_method.md)

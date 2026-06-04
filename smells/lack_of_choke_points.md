# Lack of Choke Points (Broad Dependencies)

## Symptoms
- Making a change in a subsystem requires breaking dependencies and writing tests for dozens of individual classes.
- No central "funnel" where behavior can be easily intercepted and verified.

## Refactoring Approach
**Techniques from Industry Experts:**
1. **Find Higher-Level Interception Points**: Instead of unit testing every small class, write a test against a facade or a higher-level class that aggregates them.
2. [**Pinch Point**](.codesmell/techniques/pinch_point.md): Extract a new class or method that acts as a single integration point (choke point) for the subsystem, and test that.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: System lacking a central dispatcher or facade, direct access to database from many places.

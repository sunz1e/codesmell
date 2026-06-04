# Missing Characterization Tests

## Symptoms
- You don't know exactly what the code does.
- The documentation is missing or outdated.
- Fear of breaking existing, unknown behavior when adding a new feature.

## Refactoring Approach
**Techniques from Industry Experts:**
1. **Write Characterization Tests**: Write tests that assert the *current* behavior of the system, regardless of whether it's "correct" or not.
2. **Use a Sensing Variable**: Probe the system to see what values it produces.
3. [**Targeted Testing**](.codesmell/techniques/targeted_testing.md): Focus on testing just the area you are about to change.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Complex legacy code with 0% test coverage.

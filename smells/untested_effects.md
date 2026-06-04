# Untested Effects

## Symptoms
- Making a change has side effects that ripple through the system.
- Not knowing which methods actually need to be tested when changing a single variable.

## Refactoring Approach
**Techniques from Industry Experts:**
1. **Effect Sketches**: Draw diagrams of variables and methods to trace where effects propagate.
2. **Identify Interception Points**: Find the boundaries where the effect becomes visible to the outside world.
3. [**Targeted Testing**](.codesmell/techniques/targeted_testing.md): Write tests specifically at these interception points before making the change.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Methods modifying global state or database without transaction tests.

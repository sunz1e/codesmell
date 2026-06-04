# Aliased Parameter

## Symptoms
- A method takes multiple parameters that refer to the same object, or modifies parameters that are passed by reference in unexpected ways.
- Testing is hard because setting up the aliased state is complex and error-prone.

## Refactoring Approach
**Techniques from Industry Experts:**
1. [**Extract Interface**](.codesmell/techniques/extract_interface.md): Clarify the roles of the parameters.
2. **Copy on Write / Immutability**: Refactor the method to return a new object rather than modifying the parameter.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Methods modifying passed reference objects, multiple parameters of the same type modified in place.

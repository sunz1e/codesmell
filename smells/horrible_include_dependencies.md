# Horrible Include Dependencies

## Symptoms
- In C/C++, including one header file recursively includes massive parts of the system.
- Compiling a single test file takes an agonizingly long time.

## Refactoring Approach
**Techniques from Industry Experts:**
1. [**Extract Interface**](.codesmell/techniques/extract_interface.md): Break the physical dependency by depending on interfaces without implementations.
2. **Dependency Inversion**: Hide the implementation details behind abstract base classes.
3. **Forward Declarations**: Use forward declarations instead of #include where possible.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Deeply nested `#include` statements in C/C++, circular imports.

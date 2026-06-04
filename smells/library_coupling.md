# Library Coupling

## Symptoms
- The codebase directly relies on external libraries for core domain logic.
- Changing a library requires modifying code across the entire application.
- Difficult to upgrade or replace the library.

## Refactoring Approach
**Techniques from Industry Experts:**
1. **Wrap the Library**: Create a facade or wrapper around the library's classes.
2. **Dependency Inversion**: Pass the wrapped library through interfaces.
3. [**Extract Interface**](.codesmell/techniques/extract_interface.md): Reduce the surface area of the library that your application depends on by creating a narrow interface.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Business logic directly using library-specific types (e.g., `HttpServletRequest`, `JObject`).

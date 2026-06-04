# Fat Constructor / Construction Bloat

## Symptoms
- Constructor has many parameters
- Constructor instantiates many other objects
- Difficult to create an instance of the class for testing

## Refactoring Approach
**Techniques from Industry Experts:**
1. [**Extract Interface**](.codesmell/techniques/extract_interface.md): Pass simpler interfaces instead of concrete classes.
2. [**Push Down Dependency**](.codesmell/techniques/push_down_dependency.md): Move the dependency to a subclass or a specific method if it's not needed globally.
3. **Introduce Null Object**: Use a Null Object pattern to avoid passing complex mocks when the dependency isn't strictly needed for the test at hand.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Constructors taking 5+ parameters, constructors assigning many `new` objects to fields.

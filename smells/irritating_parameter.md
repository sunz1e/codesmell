# Irritating Parameter

## Symptoms
- A method takes a parameter that is extremely difficult to instantiate in a test environment.
- The parameter might require a live database connection, complex hardware state, or a huge object graph.

## Refactoring Approach
**Techniques from Industry Experts:**
1. [**Pass Null**](.codesmell/techniques/pass_null.md): If the method doesn't actually use the parameter in the execution path you are testing, simply pass null.
2. [**Extract Interface**](.codesmell/techniques/extract_interface.md): Create an interface for the parameter and pass a fake.
3. [**Adapt Parameter**](.codesmell/techniques/adapt_parameter.md): Wrap the parameter in a simpler interface.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Method parameters that are concrete classes with their own complex dependencies.

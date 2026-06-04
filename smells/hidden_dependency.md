# Hidden Dependency

## Symptoms
- Uses `new` inside methods to create dependencies
- Hard to write unit tests because you cannot mock the dependencies
- Changes in the dependency frequently break the class

## Refactoring Approach
**Techniques from Industry Experts:**
1. [**Parameterize Constructor**](.codesmell/techniques/parameterize_constructor.md): Pass the dependency through the constructor instead of creating it internally.
2. [**Parameterize Method**](.codesmell/techniques/parameterize_method.md): Pass the dependency as a method parameter.
3. [**Extract and Override Factory Method**](.codesmell/techniques/extract_and_override_factory_method.md): Create a protected method that instantiates the dependency, and override it in a subclass during testing to return a mock.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Use of `new` keyword inside method bodies, instantiating complex objects locally.

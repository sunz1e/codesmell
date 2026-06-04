# Global Dependency

## Symptoms
- Widespread use of Singletons or static methods
- Tests cannot be run in parallel because they mutate shared state
- Hidden coupling between seemingly unrelated classes

## Refactoring Approach
**Techniques from Industry Experts:**
1. [**Introduce Static Setter**](.codesmell/techniques/introduce_static_setter.md): Temporarily add a static setter to inject a mock Singleton for testing.
2. [**Extract Interface**](.codesmell/techniques/extract_interface.md): Create an interface for the Singleton and pass it as a parameter.
3. [**Subclass and Override Method**](.codesmell/techniques/subclass_and_override_method.md): Override the method that accesses the global state to return a test double.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Usage of `public static` fields, `Singleton.getInstance()`, or global variables like `window.x` or `global x`.

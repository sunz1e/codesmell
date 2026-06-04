# Adding Features Blindly

## Symptoms
- You add new features directly into existing untested legacy classes, increasing the mess.
- You tell yourself 'I will write tests later' but never do.

## Refactoring Approach
**Techniques from Industry Experts:**
1. [**Test-Driven Development (TDD)**](.codesmell/techniques/test_driven_development.md): Write the failing test for the new feature first, then write the code to make it pass.
2. **Programming by Difference (Inheritance)**: If you can't test the class, subclass it, override the method you need to change, and add the new feature in the subclass to safely isolate it.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Code added to large classes without new tests, complex `if`/`else` blocks appended to existing methods.

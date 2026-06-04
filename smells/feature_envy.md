# Feature Envy

## Symptoms
- A method frequently calls getters and setters on another object
- The method seems more closely related to another class than its own

## Refactoring Approach
**Techniques from Industry Experts:**
1. **Move Method**: Move the method to the class it envies.
2. [**Extract Method**](.codesmell/techniques/extract_method.md): If only a part of the method has feature envy, extract that part into a new method and move it.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Methods with many `otherObj.getSomething()` calls, heavy use of another class's fields.

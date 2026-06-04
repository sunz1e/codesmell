# Hidden Method / Inaccessible Method

## Symptoms
- A method is private or protected, making it hard to test directly.
- The method is tightly coupled to the internal state of the class.
- Trying to test it through the public API requires an excessive amount of setup.

## Refactoring Approach
**Techniques from Industry Experts:**
1. **Make It Public**: Temporarily (or permanently) make the method public if it represents a distinct responsibility.
2. **Extract Method / Extract Class**: Pull the hidden logic out into a new class where it can be public and tested independently.
3. **Subclass and Override**: If it's protected, subclass it in the test suite.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Complex logic inside `private` or `protected` methods that is untestable directly.

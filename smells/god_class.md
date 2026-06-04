# God Class (Too Big Class)

## Symptoms
- Class has thousands of lines of code
- Implements multiple unrelated interfaces
- High number of fields and methods
- Needs to be modified for almost any change in the system

## Refactoring Approach
**Techniques from Industry Experts:**
1. [**Sprout Class**](.codesmell/techniques/sprout_class.md): Create a new class for new features instead of adding to the big class.
2. [**Extract Interface**](.codesmell/techniques/extract_interface.md): Decouple the class by extracting interfaces for specific responsibilities.
3. [**Extract Implementer**](.codesmell/techniques/extract_implementer.md): Split the class by moving implementation details to a new class.
4. **Single Responsibility Principle (SRP)**: Identify distinct responsibilities and gradually move them to smaller, focused classes.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Classes exceeding 1000 lines, many unrelated fields, low cohesion.

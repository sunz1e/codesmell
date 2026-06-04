# Lack of Seams

## Symptoms
- Code behavior is completely locked in (e.g., hardcoded physical hardware calls, direct DB queries).
- There is no 'place' where you can alter behavior without editing the core file itself.

## Refactoring Approach
**Core Concept from Industry Experts:**
1. **Object Seams**: Use polymorphism and interfaces so behavior can be swapped out at runtime in tests.
2. **Link Seams**: Use the build/link stage to swap out implementations (e.g., swapping a library file during compilation).
3. **Preprocessing Seams**: Use macros (like in C/C++) to conditionally swap out code for testing.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Hardcoded dependencies, no interfaces or abstract classes used for boundaries.

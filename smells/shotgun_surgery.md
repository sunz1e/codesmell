# Shotgun Surgery

## Symptoms
- Adding a single feature requires modifying many different classes
- High coupling and low cohesion across the system

## Refactoring Approach
**Techniques from Industry Experts:**
1. **Move Method / Move Field**: Consolidate the related behavior into a single class.
2. **Invert Dependencies**: Use interfaces and dependency injection to isolate the change to a single module.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Similar changes required in many files, duplicated magic strings or configurations.

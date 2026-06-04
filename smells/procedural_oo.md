# Procedural Code in Object-Oriented Languages

## Symptoms
- Classes are just data containers (anemic domain model).
- Logic is concentrated in giant "Manager" or "Service" classes.
- Violation of "Tell, Don't Ask" principle.

## Refactoring Approach
**Techniques from Industry Experts:**
1. **Move Method**: Move behavior into the classes that hold the data.
2. **Encapsulate Collection**: Hide internal collections and expose domain-specific methods.
3. **Replace Conditional with Polymorphism**: Convert switch statements acting on object types into polymorphic method calls.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Classes that are just data structures (only getters/setters) or utility classes with only static methods.

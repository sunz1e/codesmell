# Test Code is in the Way

## Symptoms
- Tests are brittle and break constantly.
- Test setup is overly complex and duplicated.
- Tests run too slowly.

## Refactoring Approach
**Techniques from Industry Experts:**
1. **Extract Test Utility**: Pull common setup code into helper methods or classes.
2. [**Mock Objects**](.codesmell/techniques/mock_objects.md): Use mocks to isolate the unit under test and speed up execution.
3. **Refactor Tests**: Treat test code with the same care as production code.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Tests that are brittle and rely on exact string matching or complex mocking setups.

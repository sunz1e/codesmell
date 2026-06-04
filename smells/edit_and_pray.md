# Edit and Pray (Lack of Feedback)

## Symptoms
- Making changes involves careful planning but zero automated verification.
- You rely entirely on manual testing or user reports to know if something broke.
- High stress and long debugging sessions after every release.

## Refactoring Approach
**Core Concept from Industry Experts:**
1. [**Cover and Modify**](.codesmell/techniques/cover_and_modify.md): The antidote to Edit and Pray. First, write tests to cover the area you are changing (create a safety net), then make the modification.
2. **Regression Harness**: Establish a suite of fast-running unit tests before doing any structural changes.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Lack of test files for a class, large commits changing multiple lines in legacy methods.

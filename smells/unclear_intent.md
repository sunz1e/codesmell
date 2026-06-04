# Unclear Code Intent

## Symptoms
- Variable names are cryptic or misleading.
- Logic is tangled and convoluted.
- You cannot figure out the purpose of a block of code.

## Refactoring Approach
**Techniques from Industry Experts:**
1. [**Scratch Refactoring**](.codesmell/techniques/scratch_refactoring.md): Refactor the code just to understand it, run the tests, and then throw the refactoring away (or keep it if it's safe).
2. [**Extract Method**](.codesmell/techniques/extract_method.md): Pull out small blocks of code and give them descriptive names.
3. **Rename Variable**: Incrementally improve naming as you understand the code better.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Variables named `x`, `temp`, `data`, cryptic abbreviations, lack of docstrings.

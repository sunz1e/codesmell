# Monster Method

## Symptoms
- Method is hundreds or thousands of lines long
- High cyclomatic complexity
- Contains multiple levels of nesting
- Hard to understand the primary purpose of the method

## Refactoring Approach
**Techniques from Industry Experts:**
1. [**Sprout Method**](.codesmell/techniques/sprout_method.md): If you need to add a feature, create a new method and call it from the monster method.
2. [**Extract Method**](.codesmell/techniques/extract_method.md): Gradually pull pieces of logic into smaller, testable methods.
3. [**Introduce Sensing Variable**](.codesmell/techniques/introduce_sensing_variable.md): Useful for testing complex conditional logic before refactoring.
4. [**Break Out Method Object**](.codesmell/techniques/break_out_method_object.md): If the method has many local variables, extract the entire method into a new class where local variables become instance variables.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Methods exceeding 100 lines, nested `for`/`if`/`while` loops deeper than 3 levels.

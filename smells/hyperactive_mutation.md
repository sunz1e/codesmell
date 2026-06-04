# Hyperactive Mutation (Fear of Breaking Things)

## Symptoms
- You are constantly worried that minor syntax changes will cause runtime errors.
- The system lacks tests to verify correctness after refactoring.

## Refactoring Approach
**Techniques from Industry Experts:**
1. [**Lean on the Compiler**](.codesmell/techniques/lean_on_the_compiler.md): Use the compiler to catch errors by changing types or names and fixing all compiler complaints.
2. [**Preserve Signatures**](.codesmell/techniques/preserve_signatures.md): Only perform safe refactorings like Extract Method where the signature strictly matches the extracted block.
3. [**Pair Programming**](.codesmell/techniques/pair_programming.md): Have another set of eyes verify changes when tests are absent.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Classes that are frequently modified in version control, tightly coupled logic.

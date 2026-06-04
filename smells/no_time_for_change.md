# No Time for Change

## Symptoms
- Intense pressure to deliver quickly, bypassing testing.
- Hacks are added directly to existing methods because refactoring takes too long.
- Accumulation of technical debt due to 'quick fixes'.

## Refactoring Approach
**Techniques from Industry Experts:**
1. **Sprout Method / Sprout Class**: Create the new functionality in a completely new, testable method/class, then call it from the legacy code.
2. **Wrap Method / Wrap Class**: Rename the old method, create a new method with the original name that calls the old method and the new logic.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Hackish workarounds, `// TODO` comments indicating technical debt.

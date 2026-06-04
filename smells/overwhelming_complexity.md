# Overwhelming Complexity

## Symptoms
- The codebase is so large and messy that the team feels despair.
- No one knows where to start refactoring.
- Progress is slow and morale is low.

## Refactoring Approach
**Techniques from Industry Experts:**
1. **System Mirages**: Accept that things won't be perfect immediately. Focus on small, incremental improvements.
2. **Refactoring Islands**: Pick one highly active area of the codebase, write tests for it, and keep it clean. Expand the island over time.
3. **Set Aside Time**: Dedicate a fixed percentage of time (e.g., 20%) specifically to paying down technical debt.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Extremely high cyclomatic complexity, deeply nested logic across multiple files.

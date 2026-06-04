# Slow Build Times

## Symptoms
- It takes minutes or hours to recompile or run tests after a small change.
- Developers batch changes together, increasing the risk of errors.
- Feedback loop is far too slow for Test-Driven Development.

## Refactoring Approach
**Techniques from Industry Experts:**
1. **Dependency Inversion**: Break physical dependencies (e.g., C++ #include chains) by introducing interfaces.
2. [**Extract Interface**](.codesmell/techniques/extract_interface.md): Depend on abstractions rather than concrete classes to reduce recompilation.
3. **Build Dependency Breaking**: Move classes into separate modules or libraries.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Massive monolithic packages, excessive dependencies.

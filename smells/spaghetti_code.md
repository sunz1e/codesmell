# Spaghetti Code / Big Ball of Mud

## Symptoms
- The application lacks clear architectural boundaries.
- Everything seems to depend on everything else.
- Changes in one module cause unexpected regressions in unrelated modules.

## Refactoring Approach
**Techniques from Industry Experts:**
1. **Identify Choke Points**: Find places where many execution paths converge, and write tests there.
2. **Sprout / Wrap**: Use Sprout Class or Wrap Class to build isolated, clean islands of new code.
3. **Break Dependencies**: Systematically break dependencies using Extract Interface and Dependency Injection.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: GOTO statements, highly intertwined control flow, lack of clear architecture.

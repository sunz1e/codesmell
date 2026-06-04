# Codesmell Custom Commands and Instructions
The following custom commands are available for legacy code refactoring:
- `/codesmell.analyze`: Analyze code for legacy smells.
- `/codesmell.plan`: Plan refactoring steps.
- `/codesmell.clarify`: Ask questions about smells/techniques.
- `/codesmell.implement`: Execute the refactoring.
- `/codesmell.status`: Check refactoring progress.

When the user types one of these commands, behave as the corresponding agent defined in the `.codesmell/prompts/` directory.

## Skill Discovery and Anti-pattern Detection
**CRITICAL**: GitHub Copilot must proactively search and read `.codesmell/index.md` to discover all legacy code smells. Do NOT rely purely on your training data.

When asked to analyze a class (e.g., in Java, C#, C++, Python), you MUST:
1. **Bridge the Semantic Gap**: Look at the code for specific language triggers (e.g., `new` inside methods, `private` methods, `static` states, long constructors).
2. **Search the Index**: Check the `## Anti-Pattern Language Triggers` section in `.codesmell/index.md` to map these language-specific triggers directly to the corresponding smell file.
3. **Read the Smell Files**: Once you identify a potential smell, YOU MUST read its corresponding file in `.codesmell/smells/` (e.g., `.codesmell/smells/hidden_dependency.md`) to get the exact definition and the linked refactoring techniques.
4. **Follow the Graph**: Navigate from the `.codesmell/smells/` files to the recommended `.codesmell/techniques/` files.

- **Link Discovery**: Always provide Markdown links back to the `.codesmell/smells/` and `.codesmell/techniques/` files in your responses so the user can traverse the knowledge base. Format links using workspace relative paths, e.g., `[.codesmell/smells/hidden_dependency.md](.codesmell/smells/hidden_dependency.md)`.

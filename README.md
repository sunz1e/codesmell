# Codesmell

Codesmell is a powerful integration for GitHub Copilot that turns it into a master legacy code analyzer and refactorer. It injects a comprehensive knowledge base of legacy code smells and refactoring techniques directly into Copilot's context, forcing it to look past simple syntactic errors and focus on architectural and structural anti-patterns.

## How to use it

1. Ensure you have the GitHub Copilot CLI or extension installed and enabled in your repository.
2. In your terminal, navigate to the target project where you want to install the skill.
3. Run the installer script from this repository:
   ```bash
   /path/to/codesmell/install.sh
   ```
4. This script will create a `.codesmell` directory in your project containing the knowledge base, and will append specific rules to your project's `.github/copilot-instructions.md`.
5. You can now use the following custom slash commands with GitHub Copilot (e.g., via `copilot -p "/codesmell.analyze MyFile.java" --allow-all`):
   - `/codesmell.analyze`: Analyze code for legacy smells and structural issues.
   - `/codesmell.plan`: Create a prioritized, step-by-step refactoring roadmap based on Industry Experts techniques.
   - `/codesmell.implement`: Execute the refactoring plan (adding test seams, injecting dependencies, and extracting methods).
   - `/codesmell.clarify`: Ask Copilot questions about specific smells or techniques.
   - `/codesmell.status`: Check refactoring progress.

## How it works

Codesmell works by bridging the semantic gap between standard AI training data and specialized legacy code refactoring practices. 

When you trigger one of the custom commands (e.g., `/codesmell.analyze`):
1. **Instruction Loading**: Copilot reads the `.github/copilot-instructions.md` which instructs it to behave as an expert refactoring agent.
2. **Index Search**: Copilot is forced to read `.codesmell/index.md` to discover structural anti-patterns. It maps specific language triggers in your code (like `new` inside methods or `private` states) to concrete legacy code smells.
3. **Graph Traversal**: Once it identifies a potential smell, Copilot navigates into `.codesmell/smells/` to read the exact definition. 
4. **Technique Mapping**: From the smell definition, Copilot follows markdown links to the `.codesmell/techniques/` folder to understand the precise steps needed to safely break dependencies and refactor the code (e.g., *Parameterize Constructor*, *Extract Interface*, *Sprout Class*).
5. **Execution**: Copilot applies these specific techniques to your code, ensuring safe, testable refactoring rather than just rewriting code blindly.

## Analyzed Code Smells

The knowledge base is built to identify and provide refactoring paths for **31 distinct legacy code smells**. 

These include, but are not limited to:
- **Hidden Dependency**: Instantiating dependencies directly inside methods.
- **God Class**: A single class handling too many disparate responsibilities.
- **Monster Method**: Extremely long methods that mix business logic with I/O or UI.
- **Data Clumps / Fat Parameters**: Passing the same long list of parameters to multiple methods.
- **Undetectable Side Effects**: Methods that perform I/O, DB writes, or print statements without returning values or exposing seams for testing.
- **Feature Envy**: A method that accesses the data of another object more than its own.
- **API/Library Coupling**: Tight coupling to third-party libraries without wrapper interfaces.
- **Irritating Parameter**: Dependencies passed into methods that make them extremely difficult to invoke in a test harness.
- **Magic Numbers**: Hardcoded values scattered throughout the business logic.

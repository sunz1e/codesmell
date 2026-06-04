# Helpful Language Feature

Sometimes a language feature designed for safety (like `final` in Java, `sealed` in C#, or non-virtual methods in C++) becomes a major obstacle in testing legacy code because it prevents you from using techniques like Subclass and Override Method. This smell arises when 'helpful' features lock down the code so tightly that it becomes untestable.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Use of `final`, `sealed`, or `private` on classes/methods that prevent test subclassing.

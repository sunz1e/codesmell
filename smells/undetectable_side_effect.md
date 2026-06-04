# Undetectable Side Effect

An undetectable side effect occurs when a method or function has side effects (such as updating a database, modifying a global variable, or printing to the console) that cannot be easily verified or tested. This is a code smell because you cannot write tests to confirm that the code is behaving correctly without introducing difficult-to-maintain testing infrastructure.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Methods that print to console, write to files, or update static state without returning values.

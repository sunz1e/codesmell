# Singleton Design Pattern

While a common design pattern, in legacy code the Singleton often acts as a glorified global variable, creating hidden dependencies and making it impossible to substitute fake objects during testing.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Classes with a private constructor and a `static getInstance()` method.

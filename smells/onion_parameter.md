# Onion Parameter

## Symptoms
- To test a method, you need to create Object A, which requires Object B, which requires Object C...
- Setup code for a single test is extremely long

## Refactoring Approach
**Techniques from Industry Experts:**
1. [**Extract Interface**](.codesmell/techniques/extract_interface.md): Extract an interface for the parameter that only includes the methods you actually use, making it easier to mock.
2. [**Pass Null**](.codesmell/techniques/pass_null.md): If the parameter isn't used in the specific path you are testing, simply pass null.
3. [**Primitivize Parameter**](.codesmell/techniques/primitivize_parameter.md): Instead of passing a complex object, pass just the primitive values that the method needs.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Constructors or methods requiring deeply nested object graphs to instantiate.

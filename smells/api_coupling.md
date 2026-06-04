# API Coupling / All API Calls

## Symptoms
- The application logic is heavily intertwined with third-party API calls.
- Difficult to test because API calls cannot be easily mocked.
- Domain logic is obscured by API syntax and structures.

## Refactoring Approach
**Techniques from Industry Experts:**
1. **Skinny C API / Wrapper**: Create a wrapper class around the API to insulate the rest of the application.
2. [**Responsibility-Based Extraction**](.codesmell/techniques/responsibility_based_extraction.md): Separate the code that formats the API call from the code that determines *what* to call.
3. [**Extract Interface**](.codesmell/techniques/extract_interface.md): Depend on an interface rather than the concrete API wrapper.

## Anti-Pattern Detection (RAG Triggers)
To assist GitHub Copilot in discovering this smell, look for these language-specific code structures:
- **Specific Triggers**: Direct calls to external HTTP/REST clients (e.g., `HttpClient`, `fetch`, `requests`) inside business logic.

# Template Redefinition

## Description
In C++, use templates to inject dependencies by parameterizing the type of the dependency.

## Why Use It
- Resolves dependencies at compile time without virtual function overhead.

## Steps
1. Turn the class into a template parameterized by the dependency type.
2. In tests, instantiate the template with a mock type.

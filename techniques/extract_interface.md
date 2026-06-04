# Extract Interface

## Description
Create an interface for a class and change code to depend on the interface instead of the concrete class.

## Why Use It
- The most common and flexible way to break dependencies in object-oriented systems.

## Steps
1. Define a new interface with the required methods.
2. Make the existing class implement the interface.
3. Change method signatures to accept the interface.


## Solves Smells
- [Irritating Parameter](.codesmell/smells/irritating_parameter.md)
- [Onion Parameter](.codesmell/smells/onion_parameter.md)
- [God Class (Too Big Class)](.codesmell/smells/god_class.md)
- [Aliased Parameter](.codesmell/smells/aliased_parameter.md)
- [Library Coupling](.codesmell/smells/library_coupling.md)
- [Global Dependency](.codesmell/smells/global_dependency.md)
- [Horrible Include Dependencies](.codesmell/smells/horrible_include_dependencies.md)
- [API Coupling / All API Calls](.codesmell/smells/api_coupling.md)
- [Slow Build Times](.codesmell/smells/slow_build_times.md)
- [Fat Constructor / Construction Bloat](.codesmell/smells/fat_constructor.md)

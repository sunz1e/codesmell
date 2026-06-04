# Codesmell: Legacy Code Smells Index

This index lists the major code smells, dependency-breaking techniques, and core philosophies identified from Industry Experts Industry Standard Refactoring Practices.

## Identified Smells
1. [API Coupling / All API Calls](.codesmell/smells/api_coupling.md): - The application logic is heavily intertwined with third-party API calls.
2. [Adding Features Blindly](.codesmell/smells/adding_features_blindly.md): - You add new features directly into existing untested legacy classes, increasing the mess.
3. [Aliased Parameter](.codesmell/smells/aliased_parameter.md): - A method takes multiple parameters that refer to the same object, or modifies parameters that are passed by reference in unexpected ways.
4. [Edit and Pray (Lack of Feedback)](.codesmell/smells/edit_and_pray.md): - Making changes involves careful planning but zero automated verification.
5. [Fat Constructor / Construction Bloat](.codesmell/smells/fat_constructor.md): - Constructor has many parameters.
6. [Feature Envy](.codesmell/smells/feature_envy.md): - A method frequently calls getters and setters on another object.
7. [Global Dependency](.codesmell/smells/global_dependency.md): - Widespread use of Singletons or static methods.
8. [God Class (Too Big Class)](.codesmell/smells/god_class.md): - Class has thousands of lines of code.
9. [Helpful Language Feature](.codesmell/smells/helpful_language_feature.md): Sometimes a language feature designed for safety (like `final` in Java, `sealed` in C#, or non-virtual methods in C++) becomes a major obstacle in testing legacy code because it prevents you from using techniques like Subclass and Override Method.
10. [Hidden Dependency](.codesmell/smells/hidden_dependency.md): - Uses `new` inside methods to create dependencies.
11. [Hidden Method / Inaccessible Method](.codesmell/smells/hidden_method.md): - A method is private or protected, making it hard to test directly.
12. [Horrible Include Dependencies](.codesmell/smells/horrible_include_dependencies.md): - In C/C++, including one header file recursively includes massive parts of the system.
13. [Hyperactive Mutation (Fear of Breaking Things)](.codesmell/smells/hyperactive_mutation.md): - You are constantly worried that minor syntax changes will cause runtime errors.
14. [Irritating Parameter](.codesmell/smells/irritating_parameter.md): - A method takes a parameter that is extremely difficult to instantiate in a test environment.
15. [Lack of Choke Points (Broad Dependencies)](.codesmell/smells/lack_of_choke_points.md): - Making a change in a subsystem requires breaking dependencies and writing tests for dozens of individual classes.
16. [Lack of Seams](.codesmell/smells/lack_of_seams.md): - Code behavior is completely locked in (e.
17. [Library Coupling](.codesmell/smells/library_coupling.md): - The codebase directly relies on external libraries for core domain logic.
18. [Missing Characterization Tests](.codesmell/smells/missing_characterization.md): - You don't know exactly what the code does.
19. [Monster Method](.codesmell/smells/monster_method.md): - Method is hundreds or thousands of lines long.
20. [No Time for Change](.codesmell/smells/no_time_for_change.md): - Intense pressure to deliver quickly, bypassing testing.
21. [Onion Parameter](.codesmell/smells/onion_parameter.md): - To test a method, you need to create Object A, which requires Object B, which requires Object C.
22. [Overwhelming Complexity](.codesmell/smells/overwhelming_complexity.md): - The codebase is so large and messy that the team feels despair.
23. [Procedural Code in Object-Oriented Languages](.codesmell/smells/procedural_oo.md): - Classes are just data containers (anemic domain model).
24. [Shotgun Surgery](.codesmell/smells/shotgun_surgery.md): - Adding a single feature requires modifying many different classes.
25. [Singleton Design Pattern](.codesmell/smells/singleton_design_pattern.md): While a common design pattern, in legacy code the Singleton often acts as a glorified global variable, creating hidden dependencies and making it impossible to substitute fake objects during testing.
26. [Slow Build Times](.codesmell/smells/slow_build_times.md): - It takes minutes or hours to recompile or run tests after a small change.
27. [Spaghetti Code / Big Ball of Mud](.codesmell/smells/spaghetti_code.md): - The application lacks clear architectural boundaries.
28. [Test Code is in the Way](.codesmell/smells/test_code_in_way.md): - Tests are brittle and break constantly.
29. [Unclear Code Intent](.codesmell/smells/unclear_intent.md): - Variable names are cryptic or misleading.
30. [Undetectable Side Effect](.codesmell/smells/undetectable_side_effect.md): An undetectable side effect occurs when a method or function has side effects (such as updating a database, modifying a global variable, or printing to the console) that cannot be easily verified or tested.
31. [Untested Effects](.codesmell/smells/untested_effects.md): - Making a change has side effects that ripple through the system.

## Dependency-Breaking Techniques and Concepts
1. [A Hard Case](.codesmell/techniques/a_hard_case.md): When dealing with a particularly complex dependency that defies standard refactoring techniques, it may be necessary to combine multiple dependency-breaking techniques or introduce a larger seam.
2. [Adapt Parameter](.codesmell/techniques/adapt_parameter.md): When you can't use Extract Interface on a parameter's class or when a parameter is difficult to fake, wrap the parameter that is coming in to break the dependency on the API/interface.
3. [Adding New Behavior](.codesmell/techniques/adding_new_behavior.md): When adding new behavior to legacy code, avoid editing existing code directly (Edit and Pray).
4. [Advantages and Disadvantages](.codesmell/techniques/advantages_and_disadvantages.md): Every dependency-breaking technique has trade-offs.
5. [Break Out Method Object](.codesmell/techniques/break_out_method_object.md): Move a long, complex method into a new class.
6. [Challenge](.codesmell/techniques/challenge.md): The fundamental challenge of legacy code is that you need tests to make changes safely, but you need to make changes to get tests in place.
7. [Changing Software](.codesmell/techniques/changing_software.md): The core philosophy of dealing with legacy code: changing software should be done with safety nets (tests) in place, rather than through Edit and Pray.
8. [Characterization Test](.codesmell/techniques/characterization_test.md): A test written to characterize the *actual* behavior of existing code, not the intended behavior.
9. [Command/Query Separation](.codesmell/techniques/command_query_separation.md): Command/Query Separation is a design principle stating that every method should either be a command that performs an action (has side effects), or a query that returns data to the caller (has no side effects), but not both.
10. [Common Legacy Code Scenarios (Chapter Mappings)](.codesmell/techniques/chapter_mappings.md): When developers complain about specific pain points refer to these mappings to find the right skills to load:.
11. [Cover and Modify](.codesmell/techniques/cover_and_modify.md): The safer way to make changes: put tests over the code you are going to change before you change it.
12. [Definition Completion](.codesmell/techniques/definition_completion.md): Declare a method in a header or interface, but provide a different implementation during testing.
13. [Deleting Code](.codesmell/techniques/deleting_code.md): An exploration technique: when you don't understand what a block of code does, delete it, try to compile, and run the tests (or the app).
14. [Effect Sketch](.codesmell/techniques/effect_sketch.md): A quick diagram drawn on paper to show how changes in variables or methods cascade through a system.
15. [Enabling Point](.codesmell/techniques/enabling_point.md): Every seam has an enabling point: a place where you can make the decision to use one behavior or another.
16. [Encapsulate Global References](.codesmell/techniques/encapsulate_global_references.md): Wrap global variables or singletons in a class that can be faked or subclassed.
17. [Expose Static Method](.codesmell/techniques/expose_static_method.md): If a private or protected method does not use instance variables, make it a public static method so it can be tested independently.
18. [Extract Implementer](.codesmell/techniques/extract_implementer.md): Turn a concrete class into an interface, rename the original class, and have it implement the interface.
19. [Extract Interface](.codesmell/techniques/extract_interface.md): Create an interface for a class and change code to depend on the interface instead of the concrete class.
20. [Extract Method](.codesmell/techniques/extract_method.md): The fundamental refactoring technique of taking a cohesive block of code from an existing method and moving it into a new, well-named method.
21. [Extract What You Know](.codesmell/techniques/extract_what_you_know.md): A strategy for safely breaking down Monster Methods when you don't have automated tests or refactoring tools.
22. [Extract and Override Call](.codesmell/techniques/extract_and_override_call.md): Extract a hardcoded dependency or problematic call into a separate virtual/protected method, then subclass and override that method in tests.
23. [Extract and Override Factory Method](.codesmell/techniques/extract_and_override_factory_method.md): Similar to Extract and Override Call, but specifically used to isolate object creation (the `new` keyword).
24. [Extract and Override Getter](.codesmell/techniques/extract_and_override_getter.md): Instead of accessing a dependency directly, use a getter method, and override the getter in your test subclass.
25. [FIRST STEPS](.codesmell/techniques/first_steps.md): The first steps in taming legacy code involve identifying change points, finding interception and enabling points, and carefully breaking dependencies to get tests in place.
26. [Fake Object](.codesmell/techniques/fake_object.md): An object that impersonates some collaborator of your class when it is being tested.
27. [Faking Collaborators](.codesmell/techniques/faking_collaborators.md): Faking Collaborators involves replacing difficult dependencies (like databases, network calls, or slow APIs) with Fake Objects.
28. [Four Reasons to Change Software](.codesmell/techniques/four_reasons_to_change.md): 1.
29. [General Test](.codesmell/techniques/general_test.md): A broad test that covers a wide area of functionality.
30. [Get It to Compile](.codesmell/techniques/get_it_to_compile.md): The second step of TDD.
31. [Higher-Level Testing](.codesmell/techniques/higher_level_testing.md): Tests that cover scenarios and interactions in an application, larger than a unit test.
32. [Interception Point](.codesmell/techniques/interception_point.md): An Interception Point is simply a place in your program where you can detect the effects of a particular change.
33. [Introduce Instance Delegator](.codesmell/techniques/introduce_instance_delegator.md): Create an instance method that delegates to a static method to allow overriding in tests.
34. [Introduce Sensing Variable](.codesmell/techniques/introduce_sensing_variable.md): When working with Monster Methods or deeply nested logic, it is often difficult to verify if a certain path is executed or what values are computed.
35. [Introduce Static Setter](.codesmell/techniques/introduce_static_setter.md): Add a static setter to a Singleton to allow tests to inject a fake instance.
36. [Lag Time](.codesmell/techniques/lag_time.md): Lag time is the amount of time that passes between a change that you make and the moment that you get real feedback about the change.
37. [Lean on the Compiler](.codesmell/techniques/lean_on_the_compiler.md): In statically typed languages, you can use the compiler to find references to a method, class, or variable you want to change.
38. [Legacy Code (Definition)](.codesmell/techniques/legacy_code.md): Industry Experts defines legacy code simply as: code without tests.
39. [Link Seam](.codesmell/techniques/link_seam.md): A seam where you change behavior by swapping compiled files or libraries during the build process.
40. [Link Substitution](.codesmell/techniques/link_substitution.md): Swap out a library or object file at link time to provide fake implementations.
41. [Make It Pass](.codesmell/techniques/make_it_pass.md): The third step of TDD.
42. [Mock Object](.codesmell/techniques/mock_object.md): An advanced fake object that allows you to assert that expected calls were made to it.
43. [Mock Objects](.codesmell/techniques/mock_objects.md): Mock Objects are a type of Fake Object that not only return predetermined values but also record which methods were called on them, allowing you to assert that the system under test interacted correctly with its collaborators.
44. [Moving Forward](.codesmell/techniques/moving_forward.md): Once tests are in place, you can move forward with confidence, refactoring the code to improve its design and adding new features without fear of breaking existing functionality.
45. [Naked CRC](.codesmell/techniques/naked_crc.md): Naked CRC is a variation of CRC (Class-Responsibility-Collaborator) cards used to discover and discuss design structure.
46. [Notes and Sketching](.codesmell/techniques/notes_and_sketching.md): While exploring a legacy codebase, aggressively take notes and draw sketches of the relationships between classes and methods.
47. [Object Seam](.codesmell/techniques/object_seam.md): A seam where you can change the behavior of a program by substituting one object for another.
48. [Parameterize Constructor](.codesmell/techniques/parameterize_constructor.md): Change a constructor to accept its dependencies as parameters rather than instantiating them internally.
49. [Parameterize Method](.codesmell/techniques/parameterize_method.md): If a method creates a dependency internally, change the method to accept that dependency as a parameter.
50. [Pass Null](.codesmell/techniques/pass_null.md): Pass a null value (or equivalent empty value) as a parameter to a method in a test, if the code path you are testing doesn't actually use that parameter.
51. [Pinch Point](.codesmell/techniques/pinch_point.md): A narrow point in a sprawling dependency graph where you can intercept calls to verify behavior.
52. [Preprocessing Seam](.codesmell/techniques/preprocessing_seam.md): A seam where you use C/C++ preprocessor macros (`#define`) to replace functions or variables before compilation.
53. [Preserve Signatures](.codesmell/techniques/preserve_signatures.md): When you break dependencies without tests, preserve the signatures of the methods you are extracting or delegating to.
54. [Preserving Behavior](.codesmell/techniques/preserving_behavior.md): The goal of maintaining existing functionality invariant when refactoring, optimizing, fixing bugs, or adding features.
55. [Primitivize Parameter](.codesmell/techniques/primitivize_parameter.md): Change a method to accept primitive types instead of complex objects if it only needs primitive data.
56. [Programming by Difference](.codesmell/techniques/programming_by_difference.md): Programming by Difference is a technique where you introduce variations or new features by subclassing an existing class and overriding one or more methods, rather than modifying the existing class directly.
57. [Pull Up Feature](.codesmell/techniques/pull_up_feature.md): Move a method or field into a superclass so it can be tested independently of the concrete class's other messy dependencies.
58. [Push Down Dependency](.codesmell/techniques/push_down_dependency.md): Move a messy dependency down into a new subclass, leaving the original class clean and abstract.
59. [Reasoning About Effects](.codesmell/techniques/reasoning_about_effects.md): The process of analyzing code to understand exactly what state it changes (side effects) and what values it returns.
60. [Reasoning Forward and Backward](.codesmell/techniques/reasoning_forward_backward.md): Techniques to find Interception Points.
61. [Remove Duplication](.codesmell/techniques/remove_duplication.md): The final step of TDD.
62. [Replace Function with Function Pointer](.codesmell/techniques/replace_function_with_function_pointer.md): In procedural languages (C), replace a hardcoded function call with a call through a function pointer that can be redirected in tests.
63. [Replace Global Reference with Getter](.codesmell/techniques/replace_global_reference_with_getter.md): Create a getter method for a global variable and use Extract and Override Getter to fake it.
64. [Responsibility-Based Extraction](.codesmell/techniques/responsibility_based_extraction.md): Extract behavior into a new class based on single-responsibility principles, rather than blindly wrapping the entire API.
65. [Risky Change](.codesmell/techniques/risky_change.md): Preserving behavior when making changes involves considerable risk.
66. [Scratch Refactoring](.codesmell/techniques/scratch_refactoring.md): Refactoring code in a temporary branch purely to understand how it works, with the intent of throwing the changes away.
67. [Seam Types](.codesmell/techniques/seam_types.md): There are different Seam Types based on the language and environment: 1.
68. [Seams](.codesmell/techniques/seams.md): A Seam is a place where you can alter behavior in your program without editing in that place.
69. [Seeing Responsibilities](.codesmell/techniques/seeing_responsibilities.md): A set of heuristics for identifying the different roles a large, unstructured class has taken on.
70. [Sensing](.codesmell/techniques/sensing.md): Breaking dependencies to sense when we can't access values our code computes.
71. [Sensing and Separation](.codesmell/techniques/sensing_and_separation.md): The two primary reasons to break dependencies: Sensing (when we can't access values our code computes) and Separation (when we can't even get a piece of code into a test harness to run it).
72. [Separation](.codesmell/techniques/separation.md): Breaking dependencies to separate our code so that we can run it in a test harness outside of its production environment.
73. [Simplifying](.codesmell/techniques/simplifying.md): The process of reducing complexity in legacy code by breaking large classes and methods into smaller, single-responsibility components.
74. [Skeletonize Method](.codesmell/techniques/skeletonize_method.md): When dealing with a Monster Method, you can 'skeletonize' it by extracting the bodies of its complex conditionals and loops into separate methods.
75. [Skin and Wrap the API](.codesmell/techniques/skin_and_wrap_api.md): Create interfaces that mirror the API as closely as possible, and implement wrappers that delegate to the real API.
76. [Software Vise](.codesmell/techniques/software_vise.md): Using tests to 'clamp down' the behavior of code so that it stays fixed in place.
77. [Sprout Class](.codesmell/techniques/sprout_class.md): Similar to Sprout Method, but used when you cannot easily instantiate the class to test a Sprout Method, or when the new method would add unrelated responsibilities to the class (violating the Single Responsibility Principle).
78. [Sprout Method](.codesmell/techniques/sprout_method.md): When you need to add a new feature to a system and it can be formulated completely as new code, write the code in a new method.
79. [Subclass and Override Method](.codesmell/techniques/subclass_and_override_method.md): Create a subclass specifically for testing and override problematic virtual methods.
80. [Supersede Instance Variable](.codesmell/techniques/supersede_instance_variable.md): Provide a method (often package-private) to swap out an instance variable after construction.
81. [TDD Steps](.codesmell/techniques/tdd_steps.md): The steps of Test-Driven Development: 1.
82. [THE MANUAL REFACTORING CHALLENGE](.codesmell/techniques/the_manual_refactoring_challenge.md): Refactoring without tests is highly risky.
83. [Tackling Monsters](.codesmell/techniques/tackling_monsters.md): Tackling Monster Methods involves using techniques like Skeletonize Method, Extract What You Know, Introduce Sensing Variable, and Break Out Method Object to slowly untangle massive, complex functions.
84. [Taking Advantage](.codesmell/techniques/taking_advantage.md): Taking advantage of object-oriented features like polymorphism, or procedural features like function pointers, to introduce seams and break dependencies.
85. [Targeted Testing](.codesmell/techniques/targeted_testing.md): Instead of trying to test an entire legacy application at once, focus on writing tests specifically around the areas you need to change.
86. [Telling the Story](.codesmell/techniques/telling_the_story.md): A technique for understanding confusing code without structure.
87. [Template Redefinition](.codesmell/techniques/template_redefinition.md): In C++, use templates to inject dependencies by parameterizing the type of the dependency.
88. [Test Coverings](.codesmell/techniques/test_coverings.md): When we change code, we should have tests in place.
89. [Test Location](.codesmell/techniques/test_location.md): When deciding where to place your testing code relative to your production code, you have a few options.
90. [Test-Driven Development (TDD)](.codesmell/techniques/test_driven_development.md): A core practice where you write a failing test before writing the production code.
91. [Testing Harnesses](.codesmell/techniques/testing_harnesses.md): A test harness (or testing framework) is the tool you use to write and execute tests.
92. [Text Redefinition](.codesmell/techniques/text_redefinition.md): In interpreted languages (Ruby, Python), redefine classes or methods on the fly in the test file.
93. [The Legacy Code Change Algorithm](.codesmell/techniques/legacy_code_change_algorithm.md): A systematic algorithm for safely making changes in a legacy codebase.
94. [The Legacy Code Dilemma](.codesmell/techniques/legacy_code_dilemma.md): When we change code, we should have tests in place.
95. [The Seam Model](.codesmell/techniques/the_seam_model.md): The Seam Model defines a Seam as a place where you can alter behavior in your program without editing in that place, and an Enabling Point as the place where you make the decision to use one behavior or another.
96. [Unit-Testing](.codesmell/techniques/unit_testing.md): In the context of legacy code, a unit test must run fast (usually < 0.
97. [Working with Feedback](.codesmell/techniques/working_with_feedback.md): The philosophy of using fast, automated tests to give you immediate feedback when making changes.
98. [Wrap Class](.codesmell/techniques/wrap_class.md): This technique is the class-level equivalent of Wrap Method.
99. [Wrap Method](.codesmell/techniques/wrap_method.md): When you need to add behavior before or after an existing method, you rename the existing method and create a new method with the original name.
100. [Write a Failing Test Case](.codesmell/techniques/write_a_failing_test_case.md): The first step of TDD.
101. [Automated Refactoring Tools](.codesmell/techniques/automated_refactoring_tools.md): IDE tools that automate refactoring steps, saving time but requiring verification of safety.
102. [Improving Design (Refactoring)](.codesmell/techniques/improving_design.md): Changing the structure of code to make it maintainable while keeping behavior invariant.
103. [Optimization](.codesmell/techniques/optimization.md): Changing resource usage (time/memory) while keeping functionality invariant.
104. [Adding Features and Fixing Bugs](.codesmell/techniques/adding_features_and_fixing_bugs.md): The process of changing or adding new behavior, which should be done under the cover of tests.
105. [Listing Markup](.codesmell/techniques/listing_markup.md): A technique for understanding confusing code by printing it out and physically marking it up to trace variables, highlight conditionals, and separate cohesive blocks of logic before attempting to extract them.
106. [Conversation Scrutiny](.codesmell/techniques/conversation_scrutiny.md): A technique for understanding a codebase by paying close attention to the vocabulary and conversations developers have about the system. The terms used in discussion often hint at missing concepts or abstractions that should be turned into classes.
107. [Class Naming Conventions](.codesmell/techniques/class_naming_conventions.md): Establishing clear conventions for naming test classes and fakes (e.g., `TestDBEngine` or `FakeDisplay`) to make them easy to find and logically grouped in your IDE, which reduces the friction of test-driven development.
108. [Build Dependencies](.codesmell/techniques/build_dependencies.md): Dependencies that cause slow compile times. These can be mitigated by extracting interfaces for classes used outside a cluster, thereby reducing the amount of code that needs to be recompiled when a change is made.
109. [Breaking Dependencies](.codesmell/techniques/breaking_dependencies.md): The core process of decoupling code so that it can be placed in a test harness. By breaking dependencies, you compress the feedback loop, allowing for faster and safer modifications to legacy code.
110. [Characterizing Classes](.codesmell/techniques/characterizing_classes.md): Writing characterization tests for entire classes to document their actual behavior before modifying them. This acts as a communication medium and a safety net against unintended consequences.
111. [Pair Programming](.codesmell/techniques/pair_programming.md): Working with a second developer when making risky changes to legacy code. Having another set of eyes helps prevent mistakes and spreads knowledge about complex or undocumented parts of the system.
112. [Extract Class](.codesmell/techniques/extract_class.md): The process of taking a large class (a God Class) and moving grouped responsibilities into a new, separate class. This is essential for moving a design forward and adhering to the Single Responsibility Principle.
113. [Feature Sketch](.codesmell/techniques/feature_sketch.md): A diagramming technique used to map out the internal structure of a single class to understand its responsibilities and find 'hidden classes' within it.
114. [The Method Use Rule](.codesmell/techniques/the_method_use_rule.md): Before you use a method in a legacy system, check to see if there are tests for it. If there aren't, write them.


## Anti-Pattern Language Triggers
The following are specific language triggers to help GitHub Copilot identify these code smells:

### [Adding Features Blindly](.codesmell/smells/adding_features_blindly.md)
- **Specific Triggers**: Code added to large classes without new tests, complex `if`/`else` blocks appended to existing methods.

### [Aliased Parameter](.codesmell/smells/aliased_parameter.md)
- **Specific Triggers**: Methods modifying passed reference objects, multiple parameters of the same type modified in place.

### [API Coupling / All API Calls](.codesmell/smells/api_coupling.md)
- **Specific Triggers**: Direct calls to external HTTP/REST clients (e.g., `HttpClient`, `fetch`, `requests`) inside business logic.

### [Edit and Pray (Lack of Feedback)](.codesmell/smells/edit_and_pray.md)
- **Specific Triggers**: Lack of test files for a class, large commits changing multiple lines in legacy methods.

### [Fat Constructor / Construction Bloat](.codesmell/smells/fat_constructor.md)
- **Specific Triggers**: Constructors taking 5+ parameters, constructors assigning many `new` objects to fields.

### [Feature Envy](.codesmell/smells/feature_envy.md)
- **Specific Triggers**: Methods with many `otherObj.getSomething()` calls, heavy use of another class's fields.

### [Global Dependency](.codesmell/smells/global_dependency.md)
- **Specific Triggers**: Usage of `public static` fields, `Singleton.getInstance()`, or global variables like `window.x` or `global x`.

### [God Class (Too Big Class)](.codesmell/smells/god_class.md)
- **Specific Triggers**: Classes exceeding 1000 lines, many unrelated fields, low cohesion.

### [Helpful Language Feature](.codesmell/smells/helpful_language_feature.md)
- **Specific Triggers**: Use of `final`, `sealed`, or `private` on classes/methods that prevent test subclassing.

### [Hidden Dependency](.codesmell/smells/hidden_dependency.md)
- **Specific Triggers**: Use of `new` keyword inside method bodies, instantiating complex objects locally.

### [Hidden Method / Inaccessible Method](.codesmell/smells/hidden_method.md)
- **Specific Triggers**: Complex logic inside `private` or `protected` methods that is untestable directly.

### [Horrible Include Dependencies](.codesmell/smells/horrible_include_dependencies.md)
- **Specific Triggers**: Deeply nested `#include` statements in C/C++, circular imports.

### [Hyperactive Mutation (Fear of Breaking Things)](.codesmell/smells/hyperactive_mutation.md)
- **Specific Triggers**: Classes that are frequently modified in version control, tightly coupled logic.

### [Irritating Parameter](.codesmell/smells/irritating_parameter.md)
- **Specific Triggers**: Method parameters that are concrete classes with their own complex dependencies.

### [Lack of Choke Points (Broad Dependencies)](.codesmell/smells/lack_of_choke_points.md)
- **Specific Triggers**: System lacking a central dispatcher or facade, direct access to database from many places.

### [Lack of Seams](.codesmell/smells/lack_of_seams.md)
- **Specific Triggers**: Hardcoded dependencies, no interfaces or abstract classes used for boundaries.

### [Library Coupling](.codesmell/smells/library_coupling.md)
- **Specific Triggers**: Business logic directly using library-specific types (e.g., `HttpServletRequest`, `JObject`).

### [Missing Characterization Tests](.codesmell/smells/missing_characterization.md)
- **Specific Triggers**: Complex legacy code with 0% test coverage.

### [Monster Method](.codesmell/smells/monster_method.md)
- **Specific Triggers**: Methods exceeding 100 lines, nested `for`/`if`/`while` loops deeper than 3 levels.

### [No Time for Change](.codesmell/smells/no_time_for_change.md)
- **Specific Triggers**: Hackish workarounds, `// TODO` comments indicating technical debt.

### [Onion Parameter](.codesmell/smells/onion_parameter.md)
- **Specific Triggers**: Constructors or methods requiring deeply nested object graphs to instantiate.

### [Overwhelming Complexity](.codesmell/smells/overwhelming_complexity.md)
- **Specific Triggers**: Extremely high cyclomatic complexity, deeply nested logic across multiple files.

### [Procedural Code in Object-Oriented Languages](.codesmell/smells/procedural_oo.md)
- **Specific Triggers**: Classes that are just data structures (only getters/setters) or utility classes with only static methods.

### [Shotgun Surgery](.codesmell/smells/shotgun_surgery.md)
- **Specific Triggers**: Similar changes required in many files, duplicated magic strings or configurations.

### [Singleton Design Pattern](.codesmell/smells/singleton_design_pattern.md)
- **Specific Triggers**: Classes with a private constructor and a `static getInstance()` method.

### [Slow Build Times](.codesmell/smells/slow_build_times.md)
- **Specific Triggers**: Massive monolithic packages, excessive dependencies.

### [Spaghetti Code / Big Ball of Mud](.codesmell/smells/spaghetti_code.md)
- **Specific Triggers**: GOTO statements, highly intertwined control flow, lack of clear architecture.

### [Test Code is in the Way](.codesmell/smells/test_code_in_way.md)
- **Specific Triggers**: Tests that are brittle and rely on exact string matching or complex mocking setups.

### [Unclear Code Intent](.codesmell/smells/unclear_intent.md)
- **Specific Triggers**: Variables named `x`, `temp`, `data`, cryptic abbreviations, lack of docstrings.

### [Undetectable Side Effect](.codesmell/smells/undetectable_side_effect.md)
- **Specific Triggers**: Methods that print to console, write to files, or update static state without returning values.

### [Untested Effects](.codesmell/smells/untested_effects.md)
- **Specific Triggers**: Methods modifying global state or database without transaction tests.

# Common Legacy Code Scenarios (Chapter Mappings)

When developers complain about specific pain points refer to these mappings to find the right skills to load:

### I Don't Have Much Time and I Have to Change It
*Focus on surgical techniques to get code in without disturbing much.*
**Relevant Skills:**
- [Sprout Method](.codesmell/techniques/sprout_method.md)
- [Sprout Class](.codesmell/techniques/sprout_class.md)
- [Wrap Method](.codesmell/techniques/wrap_method.md)
- [Wrap Class](.codesmell/techniques/wrap_class.md)

### It Takes Forever to Make a Change
*Addresses long build times and heavy coupling.*
**Relevant Skills:**
- [Slow Build Times](.codesmell/smells/slow_build_times.md)
- [Lack Of Seams](.codesmell/smells/lack_of_seams.md)
- [Legacy Code Change Algorithm](.codesmell/techniques/legacy_code_change_algorithm.md)

### I Can't Get This Class into a Test Harness
*Techniques for breaking dependencies during object construction.*
**Relevant Skills:**
- [Parameterize Constructor](.codesmell/techniques/parameterize_constructor.md)
- [Extract Interface](.codesmell/techniques/extract_interface.md)
- [Primitivize Parameter](.codesmell/techniques/primitivize_parameter.md)
- [Push Down Dependency](.codesmell/techniques/push_down_dependency.md)
- [Irritating Parameter](.codesmell/smells/irritating_parameter.md)

### I Can't Run This Method in a Test Harness
*Dealing with hidden methods or methods that instantiate bad dependencies.*
**Relevant Skills:**
- [Expose Static Method](.codesmell/techniques/expose_static_method.md)
- [Parameterize Method](.codesmell/techniques/parameterize_method.md)
- [Hidden Method](.codesmell/smells/hidden_method.md)

### I Need to Make a Change, but I Don't Know What Tests to Write
*Using tests to document current behavior.*
**Relevant Skills:**
- [Characterization Test](.codesmell/techniques/characterization_test.md)

### I Need to Make Many Changes in One Area
*Finding narrow choke points in the dependency graph.*
**Relevant Skills:**
- [Pinch Point](.codesmell/techniques/pinch_point.md)
- [Lack Of Choke Points](.codesmell/smells/lack_of_choke_points.md)

### I'm Changing the Same Code All Over the Place
*Dealing with scattered logic and duplicated code.*
**Relevant Skills:**
- [Shotgun Surgery](.codesmell/smells/shotgun_surgery.md)

### Dependencies on Libraries Are Killing Me
*Techniques to isolate third-party library code.*
**Relevant Skills:**
- [Library Coupling](.codesmell/smells/library_coupling.md)
- [Skin And Wrap Api](.codesmell/techniques/skin_and_wrap_api.md)

### My Application Is All API Calls
*When the domain logic is inseparable from the framework.*
**Relevant Skills:**
- [Api Coupling](.codesmell/smells/api_coupling.md)
- [Responsibility Based Extraction](.codesmell/techniques/responsibility_based_extraction.md)

### My Application Has No Structure
*Taming the Big Ball of Mud.*
**Relevant Skills:**
- [Spaghetti Code](.codesmell/smells/spaghetti_code.md)
- [Telling The Story](.codesmell/techniques/telling_the_story.md)

### This Class Is Too Big and I Don't Want It to Get Any Bigger
*Breaking down God Classes.*
**Relevant Skills:**
- [God Class](.codesmell/smells/god_class.md)
- [Seeing Responsibilities](.codesmell/techniques/seeing_responsibilities.md)
- [Break Out Method Object](.codesmell/techniques/break_out_method_object.md)

### I Don't Understand the Code Well Enough to Change It
*Techniques for exploring and understanding legacy code safely.*
**Relevant Skills:**
- [Scratch Refactoring](.codesmell/techniques/scratch_refactoring.md)
- [Notes And Sketching](.codesmell/techniques/notes_and_sketching.md)
- [Deleting Code](.codesmell/techniques/deleting_code.md)

### How Do I Know That I'm Not Breaking Anything?
*Sensing and interception.*
**Relevant Skills:**
- [Interception Point](.codesmell/techniques/interception_point.md)
- [Reasoning Forward Backward](.codesmell/techniques/reasoning_forward_backward.md)
- [Software Vise](.codesmell/techniques/software_vise.md)

### Tackling Monsters
*Taking on massive, unstructured methods.*
**Relevant Skills:**
- [Monster Method](.codesmell/smells/monster_method.md)
- [Skeletonize Method](.codesmell/techniques/skeletonize_method.md)
- [Extract What You Know](.codesmell/techniques/extract_what_you_know.md)

### How Do I Add a Feature?
*Using TDD and Programming by Difference to safely add new behavior.*
**Relevant Skills:**
- [Test Driven Development](.codesmell/techniques/test_driven_development.md)
- [Programming By Difference](.codesmell/techniques/programming_by_difference.md)

### I Need to Make a Change. What Methods Should I Test?
*Finding the right places to write tests using effect analysis.*
**Relevant Skills:**
- [Reasoning About Effects](.codesmell/techniques/reasoning_about_effects.md)
- [Reasoning Forward Backward](.codesmell/techniques/reasoning_forward_backward.md)
- [Interception Point](.codesmell/techniques/interception_point.md)

### My Test Code Is in the Way
*Dealing with tests that make code harder to change.*
**Relevant Skills:**
- [Test Code In Way](.codesmell/smells/test_code_in_way.md)

### My Project Is Not Object-Oriented. How Do I Make Safe Changes?
*Working with procedural languages like C.*
**Relevant Skills:**
- [Replace Function With Function Pointer](.codesmell/techniques/replace_function_with_function_pointer.md)
- [Link Substitution](.codesmell/techniques/link_substitution.md)
- [Procedural Oo](.codesmell/smells/procedural_oo.md)

### We Feel Overwhelmed. It Isn't Going to Get Any Better
*Dealing with despair and large-scale architectural decay.*
**Relevant Skills:**
- [Overwhelming Complexity](.codesmell/smells/overwhelming_complexity.md)


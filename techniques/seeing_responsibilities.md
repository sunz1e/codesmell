# Seeing Responsibilities

A set of heuristics for identifying the different roles a large, unstructured class has taken on. Techniques include grouping methods by instance variables they use, looking for hidden methods, or looking for patterns in method names to find the 'hidden classes' within a God Class.

## The 7 Heuristics for Seeing Responsibilities
- **Heuristic #1: Group Methods**: Group methods by the instance variables they use or the types of operations they perform.
- **Heuristic #2: Look at Hidden Methods**: Examine private or protected methods, as they often hint at distinct responsibilities.
- **Heuristic #3: Look for Decisions That Can Change**: Identify areas of the code that handle decisions which might need to change independently.
- **Heuristic #4: Look for Internal Relationships**: Look for patterns of how internal methods call each other or share data.
- **Heuristic #5: Look for the Primary Responsibility**: Identify the one main thing the class was originally designed to do, which helps highlight everything else as a secondary responsibility.
- **Heuristic #6: When All Else Fails, Do Some Scratch Refactoring**: Try extracting parts of the class safely (without intent to keep) just to see what the resulting structure would look like.
- **Heuristic #7: Focus on the Current Work**: Focus on extracting just the responsibilities that intersect with the changes you currently need to make.

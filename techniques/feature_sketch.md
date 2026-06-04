# Feature Sketch

A feature sketch is a diagramming technique used to map out the internal structure of a single class. It is especially useful for understanding responsibilities and dependencies within a large, monolithic class (God Class) before attempting to break it apart.

While an Effect Sketch maps how changes ripple *outward* to other methods and classes, a Feature Sketch looks *inward*, mapping the relationships between the methods and instance variables within the class itself.

## How to use it:
1. Draw a circle for each instance variable in the class.
2. Draw a circle for each method in the class.
3. Draw arrows from methods to the instance variables they access or modify.
4. Draw arrows from methods to other internal methods they call.
5. Look for clusters or isolated groups. If a set of methods only interacts with a specific subset of variables, this is a strong indicator of a separate responsibility that could be extracted into a new class (e.g., using Extract Class).

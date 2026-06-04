# Reasoning About Effects

The process of analyzing code to understand exactly what state it changes (side effects) and what values it returns. This is essential for discovering 'Interception Points' where you can write tests to verify behavior.

## Heuristic for Finding Effects
1. Identify a method that will change.
2. If the method has a return value, look at its callers.
3. See if the method modifies any values. If it does, look at the methods that use those values, and the methods that use those methods.
4. Make sure you look for superclasses and subclasses that might be users of these instance variables and methods also.
5. Look at parameters to the methods. See if they or any objects that their methods return are used by the code that you want to change.
6. Look for global variables and static data that is modified in any of the methods you've identified.

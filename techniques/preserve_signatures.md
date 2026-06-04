# Preserve Signatures

When you break dependencies without tests, preserve the signatures of the methods you are extracting or delegating to. By keeping the arguments, their order, and the return types exactly the same, you significantly reduce the chance of introducing errors (like passing variables in the wrong order or accidentally changing return values) during the refactoring.


## Solves Smells
- [Hyperactive Mutation (Fear of Breaking Things)](.codesmell/smells/hyperactive_mutation.md)

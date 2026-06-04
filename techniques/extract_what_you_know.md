# Extract What You Know

A strategy for safely breaking down Monster Methods when you don't have automated tests or refactoring tools. You start by identifying small, two-to-three line chunks of code that you understand perfectly and that have a low coupling count (the number of variables passed in and out). You extract these tiny chunks into new methods. Even extracting a method that takes no parameters and returns nothing (a coupling count of 0) is valuable because it clarifies the intent of the code and helps you slowly tease apart the monster method safely.

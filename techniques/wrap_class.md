# Wrap Class

## Description
This technique is the class-level equivalent of Wrap Method. It uses the Decorator pattern. You create a new class that implements the same interface (or extends the same base class) as the existing class, and you pass an instance of the existing class into it. The wrapper class delegates most calls to the existing class but adds new behavior where needed.

## Why Use It
- When you need to add behavior but adding it to the existing class would make it too large or violate the Single Responsibility Principle.
- When the new behavior needs to be added to multiple classes that share an interface.

## Steps
1. Identify the class you need to wrap.
2. Create an interface that the class implements (if one doesn't exist).
3. Create a new class that implements this interface.
4. Pass an instance of the original class to the new class's constructor.
5. Delegate calls from the new class to the original class, adding your new behavior where necessary.

## Example Scenario
You need to add timing metrics to a `DataFetcher` class. Instead of modifying `DataFetcher`, you create a `TimingDataFetcher` that wraps `DataFetcher`, starts a timer, calls `fetch()`, stops the timer, logs the metric, and returns the result.

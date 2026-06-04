# Wrap Method

## Description
When you need to add behavior before or after an existing method, you rename the existing method and create a new method with the original name. The new method calls the renamed original method along with the new behavior.

## Why Use It
- It allows you to add functionality without changing the existing logic of a method, minimizing the risk of introducing bugs.
- The new functionality can be easily tested.
- Good for when the new behavior is independent of the old behavior.

## Steps
1. Identify a method you need to change.
2. Rename the method (e.g., from `pay()` to `dispatchPayment()`).
3. Create a new method with the same name and signature as the original method.
4. Call the old method from the new method.
5. Add the new feature before or after the old method call.

## Example Scenario
You have an `updateEmployee()` method. You now need to log every time an employee is updated. You rename `updateEmployee()` to `doUpdateEmployee()`. You then create a new `updateEmployee()` method that calls `logUpdate()` and then `doUpdateEmployee()`.

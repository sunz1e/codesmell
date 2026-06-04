# Pinch Point

## Description
A narrow point in a sprawling dependency graph where you can intercept calls to verify behavior.

## Why Use It
- Instead of mocking 20 classes, you find the single bottleneck they all go through and mock that.

## Steps
1. Draw an effect sketch.
2. Find a common method or object that all paths flow through.
3. Write tests against that point.


## Solves Smells
- [Lack of Choke Points (Broad Dependencies)](.codesmell/smells/lack_of_choke_points.md)

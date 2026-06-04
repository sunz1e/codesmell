# Enabling Point

## Description
Every seam has an enabling point: a place where you can make the decision to use one behavior or another.

## Why Use It
- Seams alone aren't enough; you need a way to control which behavior executes (production vs. test).
- Helps clarify how to inject fake/mock behavior.

## Steps
When you identify a Seam, also identify its Enabling Point. For an Object Seam, the enabling point is often the place where an object is instantiated or passed into a method.

# Instructions

You are writing a program that makes drawings, and it has to move and scale many points.
A point has two coordinates, `x` and `y`.

A *transformation* is a function that takes the two coordinates of a point, and returns a list with the two new ones.
Your job is to write methods that make such functions.

## 1. Translate the coordinates

To *translate* a point means to move it by a certain distance.

Complete the method `translate(dx, dy)`.
It returns a function that takes `x` and `y`, and adds `dx` to the one and `dy` to the other.

```wren
var moveRight = CoordinateTransformation.translate(2, 0)
moveRight.call(4, 8) // => [6, 8]
```

## 2. Scale the coordinates

To *scale* a point means to multiply its coordinates.

Complete the method `scale(sx, sy)`.
It returns a function that takes `x` and `y`, and multiplies them by `sx` and `sy`.

```wren
var double = CoordinateTransformation.scale(2, 2)
double.call(6, -3) // => [12, -6]
```

## 3. Combine two transformations

Complete the method `compose(first, second)`.
It takes two transformations, and returns a new one.
The new function calls the first one with `x` and `y`, and then the second one with the coordinates that came out.

```wren
var both = CoordinateTransformation.compose(moveRight, double)
both.call(0, 1) // => [4, 2]
```

## 4. Remember the last result

Some transformations take a lot of time, and are often called several times in a row with the same point.

Complete the method `memoize(transformation)`.
It takes a transformation, and returns a new one that gives the same results, but remembers the last one.
If it is called again with the same `x` and `y` as the last time, it returns the result that it remembers, without calling the transformation.

```wren
var slow = Fn.new {|x, y|
  System.print("Working...")
  return [x * 3, y * 3]
}
var quick = CoordinateTransformation.memoize(slow)
quick.call(4, 3)
// => Working...
quick.call(4, 3) // => [12, 9]
```

The second call does not print anything.

## 5. Move a pen

A pen draws lines from point to point, so it has to know where it is.

Complete the method `pen(x, y)`.
It takes the point where the pen starts, and returns a function.
That function takes two distances, `dx` and `dy`, moves the pen by them, and returns the point where the pen is now.

```wren
var pen = CoordinateTransformation.pen(0, 0)
pen.call(5, 0) // => [5, 0]
pen.call(0, 3) // => [5, 3]
```

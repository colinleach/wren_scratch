import "./coordinate-transformation" for CoordinateTransformation
import "wren-testie/testie" for Testie, Expect

Testie.test("Coordinate Transformation") { |do, skip|
  do.test("task 1: move a point") {
    Expect.value(CoordinateTransformation.translate(3, -5).call(0, 0)).toEqual([3, -5])
  }

  skip.test("task 1: use a translation again") {
    var move = CoordinateTransformation.translate(2, 0)
    move.call(4, 8)
    Expect.value(move.call(5, 1)).toEqual([7, 1])
  }

  skip.test("task 1: two translations do not disturb each other") {
    var right = CoordinateTransformation.translate(2, 0)
    var down = CoordinateTransformation.translate(0, 9)
    Expect.value(right.call(1, 1)).toEqual([3, 1])
  }

  skip.test("task 2: scale a point") {
    Expect.value(CoordinateTransformation.scale(4, 2).call(1, 10)).toEqual([4, 20])
  }

  skip.test("task 2: use a scaling again") {
    var double = CoordinateTransformation.scale(2, 2)
    double.call(1, 1)
    Expect.value(double.call(6, -3)).toEqual([12, -6])
  }

  skip.test("task 3: translate, then translate again") {
    var move = CoordinateTransformation.translate(3, -5)
    var moveAgain = CoordinateTransformation.translate(-6, 10)
    Expect.value(CoordinateTransformation.compose(move, moveAgain).call(0, 0)).toEqual([-3, 5])
  }

  skip.test("task 3: translate, then scale") {
    var move = CoordinateTransformation.translate(2, 0)
    var double = CoordinateTransformation.scale(2, 2)
    Expect.value(CoordinateTransformation.compose(move, double).call(0, 1)).toEqual([4, 2])
  }

  skip.test("task 3: scale, then translate") {
    var move = CoordinateTransformation.translate(2, 0)
    var double = CoordinateTransformation.scale(2, 2)
    Expect.value(CoordinateTransformation.compose(double, move).call(0, 1)).toEqual([2, 2])
  }

  skip.test("task 4: the result is that of the transformation") {
    var double = CoordinateTransformation.scale(2, 2)
    Expect.value(CoordinateTransformation.memoize(double).call(4, 3)).toEqual([8, 6])
  }

  skip.test("task 4: the same arguments are not worked out again") {
    var calls = 0
    var memoized = CoordinateTransformation.memoize {|x, y|
      calls = calls + 1
      return [x, y]
    }
    memoized.call(4, 3)
    memoized.call(4, 3)
    Expect.value(memoized.call(4, 3)).toEqual([4, 3])
    Expect.value(calls).toEqual(1)
  }

  skip.test("task 4: other arguments give another result") {
    var memoized = CoordinateTransformation.memoize {|x, y| [x + 1, y + 1] }
    memoized.call(4, 3)
    Expect.value(memoized.call(4, 5)).toEqual([5, 6])
    Expect.value(memoized.call(7, 5)).toEqual([8, 6])
  }

  skip.test("task 4: only the last result is remembered") {
    var calls = 0
    var memoized = CoordinateTransformation.memoize {|x, y|
      calls = calls + 1
      return [x, y]
    }
    memoized.call(4, 3)
    memoized.call(1, 1)
    memoized.call(4, 3)
    Expect.value(calls).toEqual(3)
  }

  skip.test("task 5: a pen starts from its first point") {
    Expect.value(CoordinateTransformation.pen(1, 1).call(2, 0)).toEqual([3, 1])
  }

  skip.test("task 5: a pen remembers where it is") {
    var pen = CoordinateTransformation.pen(0, 0)
    pen.call(5, 0)
    pen.call(0, 3)
    Expect.value(pen.call(-1, 1)).toEqual([4, 4])
  }

  skip.test("task 5: two pens do not disturb each other") {
    var pen = CoordinateTransformation.pen(0, 0)
    var other = CoordinateTransformation.pen(10, 10)
    pen.call(1, 1)
    Expect.value(other.call(1, 1)).toEqual([11, 11])
  }
}

class CoordinateTransformation {
  static translate(dx, dy) {
    return Fn.new {|x, y| [x + dx, y + dy] }
  }

  static scale(sx, sy) {
    return Fn.new {|x, y| [x * sx, y * sy] }
  }

  static compose(first, second) {
    return Fn.new {|x, y|
      var point = first.call(x, y)
      return second.call(point[0], point[1])
    }
  }

  static memoize(transformation) {
    var lastX = null
    var lastY = null
    var lastResult = null
    return Fn.new {|x, y|
      if (x != lastX || y != lastY) {
        lastResult = transformation.call(x, y)
        lastX = x
        lastY = y
      }
      return lastResult
    }
  }

  static pen(x, y) {
    return Fn.new {|dx, dy|
      x = x + dx
      y = y + dy
      return [x, y]
    }
  }
}

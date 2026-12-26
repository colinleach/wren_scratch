class LucasNumbers is Sequence {
  construct new() {}

  iterate(pair) {
    if (pair == null) return [2, 1]
    return [pair[1], pair[0] + pair[1]]
  }

  iteratorValue(pair) { pair[0] }

  static first(count) { LucasNumbers.new().take(count).toList }

  static upTo(limit) {
    var numbers = []
    for (number in LucasNumbers.new()) {
      if (number > limit) return numbers
      numbers.add(number)
    }
  }
}

class Halving is Sequence {
  construct new(start) {
    _start = start
  }

  iterate(number) {
    var next = number == null ? _start : (number / 2).floor
    return next == 0 ? false : next
  }

  iteratorValue(number) { number }
}

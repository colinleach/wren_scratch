import "./lucas-numbers" for LucasNumbers, Halving
import "wren-testie/testie" for Testie, Expect

Testie.test("Lucas Numbers") { |do, skip|
  do.test("task 1: the first five numbers") {
    Expect.value(LucasNumbers.new().take(5).toList).toEqual([2, 1, 3, 4, 7])
  }

  skip.test("task 1: the twentieth number") {
    Expect.value(LucasNumbers.new().skip(19).take(1).toList).toEqual([9349])
  }

  skip.test("task 1: the sequence can be used again") {
    var lucas = LucasNumbers.new()
    lucas.take(5).toList
    Expect.value(lucas.take(3).toList).toEqual([2, 1, 3])
  }

  skip.test("task 1: two loops do not disturb each other") {
    var lucas = LucasNumbers.new()
    var pairs = []
    for (a in lucas) {
      if (a > 3) break
      for (b in lucas) {
        if (b > 2) break
        pairs.add([a, b])
      }
    }
    Expect.value(pairs).toEqual([[2, 2], [2, 1], [1, 2], [1, 1], [3, 2], [3, 1]])
  }

  skip.test("task 2: the first six numbers") {
    Expect.value(LucasNumbers.first(6)).toEqual([2, 1, 3, 4, 7, 11])
  }

  skip.test("task 2: only the first number") {
    Expect.value(LucasNumbers.first(1)).toEqual([2])
  }

  skip.test("task 2: no numbers") {
    Expect.value(LucasNumbers.first(0)).toEqual([])
  }

  skip.test("task 3: a limit between two numbers") {
    Expect.value(LucasNumbers.upTo(20)).toEqual([2, 1, 3, 4, 7, 11, 18])
  }

  skip.test("task 3: the limit is one of the numbers") {
    Expect.value(LucasNumbers.upTo(11)).toEqual([2, 1, 3, 4, 7, 11])
  }

  skip.test("task 3: the smallest limit") {
    Expect.value(LucasNumbers.upTo(2)).toEqual([2, 1])
  }

  skip.test("task 4: halve an even number") {
    Expect.value(Halving.new(10).toList).toEqual([10, 5, 2, 1])
  }

  skip.test("task 4: halve a power of two") {
    Expect.value(Halving.new(16).toList).toEqual([16, 8, 4, 2, 1])
  }

  skip.test("task 4: start with one") {
    Expect.value(Halving.new(1).toList).toEqual([1])
  }

  skip.test("task 4: start with zero") {
    Expect.value(Halving.new(0).toList).toEqual([])
  }

  skip.test("task 4: the methods of sequences work") {
    Expect.value(Halving.new(13).where {|n| n % 2 == 1 }.toList).toEqual([13, 3, 1])
  }
}

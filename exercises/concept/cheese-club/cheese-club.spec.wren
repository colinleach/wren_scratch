import "./cheese-club" for CheeseClub
import "wren-testie/testie" for Testie, Expect

Testie.test("Cheese Club") { |do, skip|
  do.test("task 1: only the lowest and highest ratings") {
    Expect.value(CheeseClub.isEmphatic([1, 5, 5, 1, 5])).toEqual(true)
  }

  skip.test("task 1: only one rating") {
    Expect.value(CheeseClub.isEmphatic([5, 5, 5])).toEqual(true)
  }

  skip.test("task 1: many different ratings") {
    Expect.value(CheeseClub.isEmphatic([2, 3, 4, 4, 1])).toEqual(false)
  }

  skip.test("task 1: one rating in the middle") {
    Expect.value(CheeseClub.isEmphatic([1, 5, 3, 1, 5])).toEqual(false)
  }

  skip.test("task 2: some customers are emphatic") {
    Expect.value(CheeseClub.emphatics([[2, 3, 5, 1, 1], [1, 1, 5, 5, 1], [4, 5, 5, 3, 2], [5, 5, 1, 1, 5]])).toEqual([[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]])
  }

  skip.test("task 2: nobody is emphatic") {
    Expect.value(CheeseClub.emphatics([[2, 3], [4, 4]])).toEqual([])
  }

  skip.test("task 3: both ratings") {
    Expect.value(CheeseClub.toBinary([1, 1, 5, 5, 1])).toEqual([0, 0, 1, 1, 0])
  }

  skip.test("task 3: no ratings") {
    Expect.value(CheeseClub.toBinary([])).toEqual([])
  }

  skip.test("task 4: leave out the other customers") {
    Expect.value(CheeseClub.toBinaryTable([[1, 1, 5, 5, 1], [2, 3, 5, 1, 1], [5, 5, 1, 1, 5]])).toEqual([[0, 0, 1, 1, 0], [1, 1, 0, 0, 1]])
  }

  skip.test("task 4: everyone is emphatic") {
    Expect.value(CheeseClub.toBinaryTable([[1, 5], [5, 5]])).toEqual([[0, 1], [1, 1]])
  }

  skip.test("task 5: several favorites") {
    Expect.value(CheeseClub.favorites([5, 3, 5, 1, 5])).toEqual(3)
  }

  skip.test("task 5: no favorites") {
    Expect.value(CheeseClub.favorites([1, 4, 2])).toEqual(0)
  }

  skip.test("task 6: the first two cheeses") {
    Expect.value(CheeseClub.topCheeses(["Gouda", "Brie", "Feta"], 2)).toEqual("Gouda, Brie")
  }

  skip.test("task 6: leave out what is sold out") {
    Expect.value(CheeseClub.topCheeses(["Gouda", "Brie (sold out)", "Feta", "Edam"], 2)).toEqual("Gouda, Feta")
  }

  skip.test("task 6: not enough cheeses") {
    Expect.value(CheeseClub.topCheeses(["Gouda", "Brie (sold out)"], 3)).toEqual("Gouda")
  }
}

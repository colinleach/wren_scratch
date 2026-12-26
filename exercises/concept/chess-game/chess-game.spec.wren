import "./chess-game" for Chess
import "wren-testie/testie" for Testie, Expect

Testie.test("Chess Game") { |do, skip|
  do.test("task 1: the ranks") {
    Expect.value(Chess.ranks).toEqual(1..8)
  }

  skip.test("task 1: the files") {
    Expect.value(Chess.files).toEqual("ABCDEFGH")
  }

  skip.test("task 2: a corner of the board") {
    Expect.value(Chess.isValidSquare(1, "A")).toEqual(true)
  }

  skip.test("task 2: the opposite corner") {
    Expect.value(Chess.isValidSquare(8, "H")).toEqual(true)
  }

  skip.test("task 2: a square in the middle") {
    Expect.value(Chess.isValidSquare(4, "E")).toEqual(true)
  }

  skip.test("task 2: the rank is too high") {
    Expect.value(Chess.isValidSquare(9, "B")).toEqual(false)
  }

  skip.test("task 2: the rank is too low") {
    Expect.value(Chess.isValidSquare(0, "B")).toEqual(false)
  }

  skip.test("task 2: the file does not exist") {
    Expect.value(Chess.isValidSquare(1, "I")).toEqual(false)
  }

  skip.test("task 2: neither exists") {
    Expect.value(Chess.isValidSquare(10, "X")).toEqual(false)
  }

  skip.test("task 3: the nickname of John Doe") {
    Expect.value(Chess.nickname("John", "Doe")).toEqual("Jooe")
  }

  skip.test("task 3: the nickname of Lisa Raymond") {
    Expect.value(Chess.nickname("Lisa", "Raymond")).toEqual("Lind")
  }

  skip.test("task 3: names of two letters") {
    Expect.value(Chess.nickname("Jo", "Li")).toEqual("JoLi")
  }

  skip.test("task 4: a valid move") {
    Expect.value(Chess.moveMessage("John", "Doe", "A1")).toEqual("Jooe moved to A1")
  }

  skip.test("task 4: another valid move") {
    Expect.value(Chess.moveMessage("Lisa", "Raymond", "H8")).toEqual("Lind moved to H8")
  }

  skip.test("task 4: the file does not exist") {
    Expect.value(Chess.moveMessage("Lisa", "Raymond", "I3")).toEqual("Lind attempted to move to I3, but that is not a valid square")
  }

  skip.test("task 4: the rank does not exist") {
    Expect.value(Chess.moveMessage("John", "Doe", "B9")).toEqual("Jooe attempted to move to B9, but that is not a valid square")
  }

  skip.test("task 4: a rank of two digits") {
    Expect.value(Chess.moveMessage("John", "Doe", "A10")).toEqual("Jooe attempted to move to A10, but that is not a valid square")
  }

  skip.test("task 5: white sees rank 8 first") {
    Expect.value(Chess.ranksSeenBy("white")).toEqual([8, 7, 6, 5, 4, 3, 2, 1])
  }

  skip.test("task 5: black sees rank 1 first") {
    Expect.value(Chess.ranksSeenBy("black")).toEqual([1, 2, 3, 4, 5, 6, 7, 8])
  }

  skip.test("task 6: the first two moves") {
    Expect.value(Chess.openingMoves(["E4", "E5", "F3", "C6"], 2)).toEqual(["E4", "E5"])
  }

  skip.test("task 6: all the moves") {
    Expect.value(Chess.openingMoves(["E4", "E5", "F3"], 3)).toEqual(["E4", "E5", "F3"])
  }

  skip.test("task 6: no moves") {
    Expect.value(Chess.openingMoves(["E4", "E5", "F3"], 0)).toEqual([])
  }

  skip.test("task 6: the list of moves stays the same") {
    var moves = ["D4", "D5", "C4"]
    Chess.openingMoves(moves, 1)
    Expect.value(moves).toEqual(["D4", "D5", "C4"])
  }
}

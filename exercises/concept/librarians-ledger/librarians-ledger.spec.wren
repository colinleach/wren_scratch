import "./librarians-ledger" for LibrariansLedger
import "wren-testie/testie" for Testie, Expect

Testie.test("Librarian's Ledger") { |do, skip|
  do.test("task 1: fines and a payment") {
    Expect.value(LibrariansLedger.balance(100, [50, -200, 90])).toEqual(40)
  }

  skip.test("task 1: a payment that is too large") {
    Expect.value(LibrariansLedger.balance(100, [-150])).toEqual(-50)
  }

  skip.test("task 1: no entries") {
    Expect.value(LibrariansLedger.balance(75, [])).toEqual(75)
  }

  skip.test("task 2: a payment that is too large") {
    Expect.value(LibrariansLedger.protectedBalance(100, [50, -200, 30])).toEqual(30)
  }

  skip.test("task 2: payments that are not too large") {
    Expect.value(LibrariansLedger.protectedBalance(100, [-60, 20, -10])).toEqual(50)
  }

  skip.test("task 2: no entries") {
    Expect.value(LibrariansLedger.protectedBalance(75, [])).toEqual(75)
  }

  skip.test("task 3: fines and a payment") {
    Expect.value(LibrariansLedger.largestEntry([20, -90, 80, 35])).toEqual(80)
  }

  skip.test("task 3: only payments") {
    Expect.value(LibrariansLedger.largestEntry([-20, -5, -80])).toEqual(-5)
  }

  skip.test("task 3: no entries") {
    Expect.value(LibrariansLedger.largestEntry([])).toEqual(null)
  }

  skip.test("task 4: several entries") {
    Expect.value(LibrariansLedger.runningBalance(0, [50, -30, -20, 100])).toEqual([50, 20, 0, 100])
  }

  skip.test("task 4: an opening balance, and a payment that is too large") {
    Expect.value(LibrariansLedger.runningBalance(100, [-150, 70])).toEqual([-50, 20])
  }

  skip.test("task 4: no entries") {
    Expect.value(LibrariansLedger.runningBalance(100, [])).toEqual([])
  }

  skip.test("task 4: the entries stay the same") {
    var entries = [50, -30]
    LibrariansLedger.runningBalance(0, entries)
    Expect.value(entries).toEqual([50, -30])
  }

  skip.test("task 5: the highest balance is in the middle") {
    Expect.value(LibrariansLedger.highestBalance(50, [-30, 90, -20])).toEqual(110)
  }

  skip.test("task 5: the opening balance is the highest") {
    Expect.value(LibrariansLedger.highestBalance(50, [-30, 10])).toEqual(50)
  }

  skip.test("task 5: the last balance is the highest") {
    Expect.value(LibrariansLedger.highestBalance(0, [20, -10, 30])).toEqual(40)
  }

  skip.test("task 5: no entries") {
    Expect.value(LibrariansLedger.highestBalance(75, [])).toEqual(75)
  }

  skip.test("task 6: several readers") {
    Expect.value(LibrariansLedger.totals([["Ana", 50], ["Ben", 20], ["Ana", -10], ["Ana", 5]])).toEqual({"Ana": 45, "Ben": 20})
  }

  skip.test("task 6: no records") {
    Expect.value(LibrariansLedger.totals([])).toEqual({})
  }
}

import "./lillys-lasagna-leftovers" for LasagnaLeftovers
import "wren-testie/testie" for Testie, Expect

Testie.test("Lilly's Lasagna Leftovers") { |do, skip|
  do.test("task 1: a fast cook") {
    Expect.value(LasagnaLeftovers.preparationTime(10, 15)).toEqual(150)
  }

  skip.test("task 1: a slow cook") {
    Expect.value(LasagnaLeftovers.preparationTime(3, 40)).toEqual(120)
  }

  skip.test("task 1: the usual time for each layer") {
    Expect.value(LasagnaLeftovers.preparationTime(10)).toEqual(190)
  }

  skip.test("task 2: very short") {
    Expect.value(LasagnaLeftovers.remainingMinutesInOven("very short")).toEqual(137)
  }

  skip.test("task 2: shorter") {
    Expect.value(LasagnaLeftovers.remainingMinutesInOven("shorter")).toEqual(237)
  }

  skip.test("task 2: normal") {
    Expect.value(LasagnaLeftovers.remainingMinutesInOven("normal")).toEqual(337)
  }

  skip.test("task 2: longer") {
    Expect.value(LasagnaLeftovers.remainingMinutesInOven("longer")).toEqual(437)
  }

  skip.test("task 2: very long") {
    Expect.value(LasagnaLeftovers.remainingMinutesInOven("very long")).toEqual(537)
  }

  skip.test("task 2: the usual style") {
    Expect.value(LasagnaLeftovers.remainingMinutesInOven()).toEqual(337)
  }

  skip.test("task 3: both numbers of containers") {
    Expect.value(LasagnaLeftovers.splitLeftovers(20, 10, 5)).toEqual(5)
  }

  skip.test("task 3: no containers") {
    Expect.value(LasagnaLeftovers.splitLeftovers(20, 0, 0)).toEqual(20)
  }

  skip.test("task 3: the usual number of alien containers") {
    Expect.value(LasagnaLeftovers.splitLeftovers(20, 5)).toEqual(5)
  }

  skip.test("task 3: the usual numbers of containers") {
    Expect.value(LasagnaLeftovers.splitLeftovers(30)).toEqual(10)
  }

  skip.test("task 4: some grams are left over") {
    Expect.value(LasagnaLeftovers.shareLeftovers(1000, 3)).toEqual([333, 1])
  }

  skip.test("task 4: nothing is left over") {
    Expect.value(LasagnaLeftovers.shareLeftovers(1000, 4)).toEqual([250, 0])
  }

  skip.test("task 4: the usual two people") {
    Expect.value(LasagnaLeftovers.shareLeftovers(751)).toEqual([375, 1])
  }

  skip.test("task 5: three layers") {
    Expect.value(LasagnaLeftovers.totalCookingTime(3)).toEqual(394)
  }

  skip.test("task 5: one layer") {
    Expect.value(LasagnaLeftovers.totalCookingTime(1)).toEqual(356)
  }
}

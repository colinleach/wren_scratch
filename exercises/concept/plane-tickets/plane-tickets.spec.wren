import "./plane-tickets" for PlaneTickets
import "wren-testie/testie" for Testie, Expect

class Next {
  // The next values of a fiber
  static values(fiber, number) {
    var values = []
    for (i in 0...number) values.add(fiber.call())
    return values
  }
}

Testie.test("Plane Tickets") { |do, skip|
  do.test("task 1: the first four letters") {
    Expect.value(Next.values(PlaneTickets.seatLetters(), 4)).toEqual(["A", "B", "C", "D"])
  }

  skip.test("task 1: the letters start again") {
    Expect.value(Next.values(PlaneTickets.seatLetters(), 6)).toEqual(["A", "B", "C", "D", "A", "B"])
  }

  skip.test("task 1: the letters never end") {
    var letters = PlaneTickets.seatLetters()
    Next.values(letters, 1000)
    Expect.value(letters.isDone).toEqual(false)
  }

  skip.test("task 2: the first five seats") {
    Expect.value(Next.values(PlaneTickets.seats(5), 5)).toEqual(["1A", "1B", "1C", "1D", "2A"])
  }

  skip.test("task 2: the seats end after the given number") {
    var seats = PlaneTickets.seats(2)
    Next.values(seats, 2)
    seats.call()
    Expect.value(seats.isDone).toEqual(true)
  }

  skip.test("task 2: no seats at all") {
    var seats = PlaneTickets.seats(0)
    seats.call()
    Expect.value(seats.isDone).toEqual(true)
  }

  skip.test("task 2: there is no row 13") {
    var seats = Next.values(PlaneTickets.seats(52), 52)
    Expect.value(seats[46..-1]).toEqual(["12C", "12D", "14A", "14B", "14C", "14D"])
  }

  skip.test("task 3: collect three values") {
    var fiber = Fiber.new {
      for (n in 1..3) Fiber.yield(n * n)
    }
    Expect.value(PlaneTickets.collect(fiber)).toEqual([1, 4, 9])
  }

  skip.test("task 3: collect nothing") {
    Expect.value(PlaneTickets.collect(Fiber.new { "nothing" })).toEqual([])
  }

  skip.test("task 3: a value can be null") {
    var fiber = Fiber.new {
      Fiber.yield(1)
      Fiber.yield(null)
      Fiber.yield(3)
    }
    Expect.value(PlaneTickets.collect(fiber)).toEqual([1, null, 3])
  }

  skip.test("task 4: assign seats to five passengers") {
    var passengers = ["Jerimiah", "Eric", "Bethany", "Byte", "Bob"]
    var expected = {"Jerimiah": "1A", "Eric": "1B", "Bethany": "1C", "Byte": "1D", "Bob": "2A"}
    Expect.value(PlaneTickets.assignSeats(passengers)).toEqual(expected)
  }

  skip.test("task 4: no passengers") {
    Expect.value(PlaneTickets.assignSeats([])).toEqual({})
  }

  skip.test("task 5: codes are filled up with zeros") {
    var codes = PlaneTickets.ticketCodes(["1A", "17D"], "CO1234")
    Expect.value(Next.values(codes, 2)).toEqual(["1ACO12340000", "17DCO1234000"])
  }

  skip.test("task 5: a code that needs no zeros") {
    var codes = PlaneTickets.ticketCodes(["22C"], "KL1022567")
    Expect.value(codes.call()).toEqual("22CKL1022567")
  }

  skip.test("task 5: the codes end after the last seat") {
    var codes = PlaneTickets.ticketCodes(["1A"], "CO1234")
    codes.call()
    codes.call()
    Expect.value(codes.isDone).toEqual(true)
  }
}

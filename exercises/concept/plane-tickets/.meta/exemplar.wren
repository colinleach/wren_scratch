class PlaneTickets {
  static seatLetters() {
    return Fiber.new {
      while (true) {
        for (letter in "ABCD") Fiber.yield(letter)
      }
    }
  }

  static seats(number) {
    return Fiber.new {
      var letters = seatLetters()
      var row = 1
      for (i in 0...number) {
        var letter = letters.call()
        Fiber.yield("%(row)%(letter)")
        if (letter == "D") row = row == 12 ? 14 : row + 1
      }
    }
  }

  static collect(fiber) {
    var values = []
    while (true) {
      var value = fiber.call()
      if (fiber.isDone) return values
      values.add(value)
    }
  }

  static assignSeats(passengers) {
    var seats = seats(passengers.count)
    var assigned = {}
    for (passenger in passengers) assigned[passenger] = seats.call()
    return assigned
  }

  static ticketCodes(seats, flightId) {
    return Fiber.new {
      for (seat in seats) {
        var code = seat + flightId
        Fiber.yield(code + "0" * (12 - code.count))
      }
    }
  }
}

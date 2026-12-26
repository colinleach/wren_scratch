import "./captains-log" for CaptainsLog
import "wren-testie/testie" for Testie, Expect

var Starships = ["NCC-1000", "NCC-2000", "NCC-3000", "NCC-4000", "NCC-5000", "NCC-6000"]
var Crew = ["Picard", "Riker", "Data", "Troi", "Worf", "Crusher", "La Forge", "Yar"]

class Many {
  // The different results of calling a function many times
  static results(function) {
    var results = {}
    for (i in 1..1000) results[function.call()] = true
    return results.keys.toList
  }

  // Those of the goals that a function gives, when it is called up to 500000 times
  static reached(goals, function) {
    var found = {}
    for (i in 1..500000) {
      var result = function.call()
      if (goals.contains(result)) {
        found[result] = true
        if (found.count == goals.count) break
      }
    }
    return goals.where {|goal| found.containsKey(goal) }.toList
  }
}

Testie.test("Captain's Log") { |do, skip|
  do.test("task 1: only planet classes that exist, and each of them") {
    var classes = Many.results { CaptainsLog.randomPlanetClass() }
    Expect.value(classes).toIncludeSameItemsAs(["D", "H", "J", "K", "L", "M", "N", "R", "T", "Y"])
  }

  skip.test("task 2: registry numbers have the right form") {
    var numbers = Many.results { CaptainsLog.randomShipRegistryNumber() }
    var wrong = numbers.where {|number| !number.startsWith("NCC-") || number.count != 8 }.toList
    Expect.value(wrong).toEqual([])
  }

  skip.test("task 2: registry numbers are whole and within the limits") {
    var wrong = {}
    for (i in 1..50000) {
      var number = CaptainsLog.randomShipRegistryNumber()
      var value = Num.fromString(number[4..-1])
      if (value == null || !value.isInteger || value < 1000 || value > 9999) wrong[number] = true
    }
    Expect.value(wrong.keys.toList).toEqual([])
  }

  skip.test("task 2: the lowest and the highest registry number can occur") {
    var limits = ["NCC-1000", "NCC-9999"]
    Expect.value(Many.reached(limits) { CaptainsLog.randomShipRegistryNumber() }).toEqual(limits)
  }

  skip.test("task 2: registry numbers are different from each other") {
    var numbers = Many.results { CaptainsLog.randomShipRegistryNumber() }
    Expect.value(numbers.count).toBeGreaterThan(100)
  }

  skip.test("task 3: stardates are within the limits") {
    var dates = Many.results { CaptainsLog.randomStardate() }
    Expect.value(dates.where {|date| date < 41000 || date >= 42000 }.toList).toEqual([])
  }

  skip.test("task 3: stardates have more than one decimal") {
    var dates = Many.results { CaptainsLog.randomStardate() }
    var fine = dates.where {|date| (date * 10).round / 10 != date }
    Expect.value(fine.count).toBeGreaterThan(100)
  }

  skip.test("task 4: rounded stardates are within the limits") {
    var dates = Many.results { CaptainsLog.roundedStardate() }
    Expect.value(dates.where {|date| date < 41000 || date > 42000 }.toList).toEqual([])
  }

  skip.test("task 4: the lowest and the highest rounded stardate can occur") {
    var limits = [41000, 42000]
    Expect.value(Many.reached(limits) { CaptainsLog.roundedStardate() }).toEqual(limits)
  }

  skip.test("task 4: rounded stardates have at most one decimal") {
    var dates = Many.results { CaptainsLog.roundedStardate() }
    Expect.value(dates.where {|date| (date * 10).round / 10 != date }.toList).toEqual([])
  }

  skip.test("task 4: not all rounded stardates are whole numbers") {
    var dates = Many.results { CaptainsLog.roundedStardate() }
    Expect.value(dates.where {|date| !date.isInteger }.count).toBeGreaterThan(100)
  }

  skip.test("task 5: the right number of starships") {
    Expect.value(CaptainsLog.pickStarships(Starships, 4).count).toEqual(4)
  }

  skip.test("task 5: only starships from the list, and none of them twice") {
    var picked = CaptainsLog.pickStarships(Starships, 6)
    Expect.value(picked).toIncludeSameItemsAs(Starships)
  }

  skip.test("task 5: every starship can be picked") {
    var picked = Many.results { CaptainsLog.pickStarships(Starships, 1)[0] }
    Expect.value(picked).toIncludeSameItemsAs(Starships)
  }

  skip.test("task 6: everyone is on the roster once") {
    Expect.value(CaptainsLog.dutyRoster(Crew)).toIncludeSameItemsAs(Crew)
  }

  skip.test("task 6: the order is random") {
    var orders = Many.results { CaptainsLog.dutyRoster(Crew).join(" ") }
    Expect.value(orders.count).toBeGreaterThan(100)
  }

  skip.test("task 6: the list of the crew stays the same") {
    var crew = Crew.toList
    for (i in 1..10) CaptainsLog.dutyRoster(crew)
    Expect.value(crew).toEqual(Crew)
  }
}

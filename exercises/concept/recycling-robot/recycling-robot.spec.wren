import "./recycling-robot" for RecyclingRobot, ElectronicDevice
import "wren-testie/testie" for Testie, Expect

class WashingMachine is ElectronicDevice {
  construct new() {
    super()
  }
}

class Duck {
  construct new() {}
}

Testie.test("Recycling Robot") { |do, skip|
  do.test("task 1: true is a boolean") {
    Expect.value(RecyclingRobot.isBoolean(true)).toEqual(true)
  }

  skip.test("task 1: false is a boolean") {
    Expect.value(RecyclingRobot.isBoolean(false)).toEqual(true)
  }

  skip.test("task 1: null is not a boolean") {
    Expect.value(RecyclingRobot.isBoolean(null)).toEqual(false)
  }

  skip.test("task 1: a string is not a boolean") {
    Expect.value(RecyclingRobot.isBoolean("true")).toEqual(false)
  }

  skip.test("task 2: a whole number") {
    Expect.value(RecyclingRobot.isNumber(42)).toEqual(true)
  }

  skip.test("task 2: a number with a fraction") {
    Expect.value(RecyclingRobot.isNumber(-1.5)).toEqual(true)
  }

  skip.test("task 2: a string is not a number") {
    Expect.value(RecyclingRobot.isNumber("42")).toEqual(false)
  }

  skip.test("task 2: not a number") {
    Expect.value(RecyclingRobot.isNumber(0 / 0)).toEqual(false)
  }

  skip.test("task 2: infinity") {
    Expect.value(RecyclingRobot.isNumber(1 / 0)).toEqual(false)
  }

  skip.test("task 2: negative infinity") {
    Expect.value(RecyclingRobot.isNumber(-1 / 0)).toEqual(false)
  }

  skip.test("task 2: null is not a number") {
    Expect.value(RecyclingRobot.isNumber(null)).toEqual(false)
  }

  skip.test("task 3: a string with a whole number") {
    Expect.value(RecyclingRobot.isNumericString("42")).toEqual(true)
  }

  skip.test("task 3: a string with a negative number") {
    Expect.value(RecyclingRobot.isNumericString("-7")).toEqual(true)
  }

  skip.test("task 3: a string with a fraction") {
    Expect.value(RecyclingRobot.isNumericString("1.5")).toEqual(false)
  }

  skip.test("task 3: a string with words") {
    Expect.value(RecyclingRobot.isNumericString("Hi!")).toEqual(false)
  }

  skip.test("task 3: an empty string") {
    Expect.value(RecyclingRobot.isNumericString("")).toEqual(false)
  }

  skip.test("task 3: a number is not a string") {
    Expect.value(RecyclingRobot.isNumericString(42)).toEqual(false)
  }

  skip.test("task 3: null is not a string") {
    Expect.value(RecyclingRobot.isNumericString(null)).toEqual(false)
  }

  skip.test("task 4: a list with items") {
    Expect.value(RecyclingRobot.isNonEmptyList([1, 2, 3])).toEqual(true)
  }

  skip.test("task 4: a list with only null") {
    Expect.value(RecyclingRobot.isNonEmptyList([null])).toEqual(true)
  }

  skip.test("task 4: an empty list") {
    Expect.value(RecyclingRobot.isNonEmptyList([])).toEqual(false)
  }

  skip.test("task 4: a string is not a list") {
    Expect.value(RecyclingRobot.isNonEmptyList("abc")).toEqual(false)
  }

  skip.test("task 4: a number is not a list") {
    Expect.value(RecyclingRobot.isNonEmptyList(3)).toEqual(false)
  }

  skip.test("task 5: an electronic device") {
    Expect.value(RecyclingRobot.isElectronic(ElectronicDevice.new())).toEqual(true)
  }

  skip.test("task 5: a washing machine") {
    Expect.value(RecyclingRobot.isElectronic(WashingMachine.new())).toEqual(true)
  }

  skip.test("task 5: a duck") {
    Expect.value(RecyclingRobot.isElectronic(Duck.new())).toEqual(false)
  }

  skip.test("task 5: the word for a device") {
    Expect.value(RecyclingRobot.isElectronic("ElectronicDevice")).toEqual(false)
  }

  skip.test("task 6: a string") {
    Expect.value(RecyclingRobot.binFor("newspaper")).toEqual("paper")
  }

  skip.test("task 6: a number") {
    Expect.value(RecyclingRobot.binFor(12)).toEqual("metal")
  }

  skip.test("task 6: a number that is not a number goes with the numbers") {
    Expect.value(RecyclingRobot.binFor(0 / 0)).toEqual("metal")
  }

  skip.test("task 6: a boolean") {
    Expect.value(RecyclingRobot.binFor(false)).toEqual("glass")
  }

  skip.test("task 6: an electronic device") {
    Expect.value(RecyclingRobot.binFor(ElectronicDevice.new())).toEqual("electronics")
  }

  skip.test("task 6: a washing machine") {
    Expect.value(RecyclingRobot.binFor(WashingMachine.new())).toEqual("electronics")
  }

  skip.test("task 6: a duck") {
    Expect.value(RecyclingRobot.binFor(Duck.new())).toEqual("other")
  }

  skip.test("task 6: null") {
    Expect.value(RecyclingRobot.binFor(null)).toEqual("other")
  }
}

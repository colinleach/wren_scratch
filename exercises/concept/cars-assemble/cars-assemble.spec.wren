import "./cars-assemble" for CarsAssemble
import "wren-testie/testie" for Testie, Expect

Testie.test("Cars, Assemble!") { |do, skip|
  do.test("task 1: success rate for speed 0") {
    Expect.value(CarsAssemble.successRate(0)).toEqual(0)
  }

  skip.test("task 1: success rate for speed 1") {
    Expect.value(CarsAssemble.successRate(1)).toEqual(1)
  }

  skip.test("task 1: success rate for speed 4") {
    Expect.value(CarsAssemble.successRate(4)).toEqual(1)
  }

  skip.test("task 1: success rate for speed 5") {
    Expect.value(CarsAssemble.successRate(5)).toEqual(0.9)
  }

  skip.test("task 1: success rate for speed 8") {
    Expect.value(CarsAssemble.successRate(8)).toEqual(0.9)
  }

  skip.test("task 1: success rate for speed 9") {
    Expect.value(CarsAssemble.successRate(9)).toEqual(0.8)
  }

  skip.test("task 1: success rate for speed 10") {
    Expect.value(CarsAssemble.successRate(10)).toEqual(0.77)
  }

  skip.test("task 2: production rate for speed 0") {
    Expect.value(CarsAssemble.productionRatePerHour(0)).toEqual(0)
  }

  skip.test("task 2: production rate for speed 1") {
    Expect.value(CarsAssemble.productionRatePerHour(1)).toEqual(221)
  }

  skip.test("task 2: production rate for speed 4") {
    Expect.value(CarsAssemble.productionRatePerHour(4)).toEqual(884)
  }

  skip.test("task 2: production rate for speed 6") {
    Expect.value(CarsAssemble.productionRatePerHour(6)).toEqual(1193.4)
  }

  skip.test("task 2: production rate for speed 9") {
    Expect.value(CarsAssemble.productionRatePerHour(9)).toEqual(1591.2)
  }

  skip.test("task 2: production rate for speed 10, rounded") {
    Expect.value(CarsAssemble.productionRatePerHour(10).round).toEqual(1702)
  }

  skip.test("task 3: working items for speed 0") {
    Expect.value(CarsAssemble.workingItemsPerMinute(0)).toEqual(0)
  }

  skip.test("task 3: working items for speed 1") {
    Expect.value(CarsAssemble.workingItemsPerMinute(1)).toEqual(3)
  }

  skip.test("task 3: working items for speed 6") {
    Expect.value(CarsAssemble.workingItemsPerMinute(6)).toEqual(19)
  }

  skip.test("task 3: working items for speed 8") {
    Expect.value(CarsAssemble.workingItemsPerMinute(8)).toEqual(26)
  }

  skip.test("task 3: working items for speed 9") {
    Expect.value(CarsAssemble.workingItemsPerMinute(9)).toEqual(26)
  }

  skip.test("task 3: working items for speed 10") {
    Expect.value(CarsAssemble.workingItemsPerMinute(10)).toEqual(28)
  }
}

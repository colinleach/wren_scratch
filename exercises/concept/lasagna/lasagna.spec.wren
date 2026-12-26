import "./lasagna" for Lasagna
import "wren-testie/testie" for Testie, Expect

Testie.test("Lasagna") { |do, skip|
  do.test("task 1: expected minutes in oven") {
    Expect.value(Lasagna.expectedMinutesInOven).toEqual(40)
  }

  skip.test("task 2: remaining minutes after 30 minutes") {
    Expect.value(Lasagna.remainingMinutesInOven(30)).toEqual(10)
  }

  skip.test("task 2: remaining minutes before it goes in the oven") {
    Expect.value(Lasagna.remainingMinutesInOven(0)).toEqual(40)
  }

  skip.test("task 2: remaining minutes when it is ready") {
    Expect.value(Lasagna.remainingMinutesInOven(40)).toEqual(0)
  }

  skip.test("task 3: preparation time for one layer") {
    Expect.value(Lasagna.preparationTimeInMinutes(1)).toEqual(2)
  }

  skip.test("task 3: preparation time for two layers") {
    Expect.value(Lasagna.preparationTimeInMinutes(2)).toEqual(4)
  }

  skip.test("task 3: preparation time for five layers") {
    Expect.value(Lasagna.preparationTimeInMinutes(5)).toEqual(10)
  }

  skip.test("task 3: preparation time for no layers") {
    Expect.value(Lasagna.preparationTimeInMinutes(0)).toEqual(0)
  }

  skip.test("task 4: total time for one layer") {
    Expect.value(Lasagna.totalTimeInMinutes(1, 30)).toEqual(32)
  }

  skip.test("task 4: total time for several layers") {
    Expect.value(Lasagna.totalTimeInMinutes(3, 20)).toEqual(26)
  }

  skip.test("task 4: total time before it goes in the oven") {
    Expect.value(Lasagna.totalTimeInMinutes(3, 0)).toEqual(6)
  }
}

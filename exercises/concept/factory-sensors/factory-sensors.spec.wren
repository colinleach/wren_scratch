import "./factory-sensors" for FactorySensors
import "wren-testie/testie" for Testie, Expect

Testie.test("Factory Sensors") { |do, skip|
  do.test("task 1: the humidity is fine") {
    Expect.value(FactorySensors.humidityCheck(60)).toEqual("humidity level check passed: 60\%")
  }

  skip.test("task 1: the humidity is just acceptable") {
    Expect.value(FactorySensors.humidityCheck(70)).toEqual("humidity level check passed: 70\%")
  }

  skip.test("task 1: the humidity is too high") {
    Expect.that {
      FactorySensors.humidityCheck(71)
    }.toAbortWith("humidity level check failed: 71\%")
  }

  skip.test("task 2: the temperature is fine") {
    Expect.value(FactorySensors.temperatureCheck(200)).toEqual("temperature check passed: 200 °C")
  }

  skip.test("task 2: the temperature is just acceptable") {
    Expect.value(FactorySensors.temperatureCheck(500)).toEqual("temperature check passed: 500 °C")
  }

  skip.test("task 2: the machine is overheating") {
    Expect.that {
      FactorySensors.temperatureCheck(501)
    }.toAbortWith("overheating detected: 501 °C")
  }

  skip.test("task 2: the sensor is broken") {
    Expect.that {
      FactorySensors.temperatureCheck(null)
    }.toAbortWith("sensor is broken")
  }

  skip.test("task 3: the check gives a result") {
    Expect.value(FactorySensors.report(Fn.new { "all is well" })).toEqual("INFO: all is well")
  }

  skip.test("task 3: the check aborts") {
    Expect.value(FactorySensors.report(Fn.new { Fiber.abort("fire") })).toEqual("ERROR: fire")
  }

  skip.test("task 3: the result and the error look alike") {
    var reports = [FactorySensors.report(Fn.new { "no fire" }), FactorySensors.report(Fn.new { Fiber.abort("no fire") })]
    Expect.value(reports).toEqual(["INFO: no fire", "ERROR: no fire"])
  }

  skip.test("task 3: an error that Wren raises") {
    Expect.value(FactorySensors.report(Fn.new { [1, 2][5] })).toEqual("ERROR: Subscript out of bounds.")
  }

  skip.test("task 4: all is well") {
    Expect.value(FactorySensors.machineMonitor(42, 450)).toEqual(["INFO: humidity level check passed: 42\%", "INFO: temperature check passed: 450 °C"])
  }

  skip.test("task 4: the machine is overheating") {
    Expect.value(FactorySensors.machineMonitor(42, 550)).toEqual(["INFO: humidity level check passed: 42\%", "ERROR: overheating detected: 550 °C"])
  }

  skip.test("task 4: both checks fail") {
    Expect.value(FactorySensors.machineMonitor(82, null)).toEqual(["ERROR: humidity level check failed: 82\%", "ERROR: sensor is broken"])
  }

  skip.test("task 5: all is well") {
    Expect.value(FactorySensors.temperatureAction(450)).toEqual("keep going")
  }

  skip.test("task 5: the sensor is broken") {
    Expect.value(FactorySensors.temperatureAction(null)).toEqual("replace the sensor")
  }

  skip.test("task 5: overheating is passed on") {
    Expect.that {
      FactorySensors.temperatureAction(800)
    }.toAbortWith("call an engineer: overheating detected: 800 °C")
  }

  skip.test("task 5: an unexpected error is passed on") {
    // The message depends on how task 2 compares the numbers
    var check = Fiber.new { FactorySensors.temperatureCheck("hot") }
    check.try()
    Expect.that {
      FactorySensors.temperatureAction("hot")
    }.toAbortWith("call an engineer: %(check.error)")
  }
}

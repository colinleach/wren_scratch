class FactorySensors {
  static humidityCheck(percentage) {
    if (percentage > 70) Fiber.abort("humidity level check failed: %(percentage)\%")
    return "humidity level check passed: %(percentage)\%"
  }

  static temperatureCheck(temperature) {
    if (temperature == null) Fiber.abort("sensor is broken")
    if (temperature > 500) Fiber.abort("overheating detected: %(temperature) °C")
    return "temperature check passed: %(temperature) °C"
  }

  static report(check) {
    var fiber = Fiber.new { check.call() }
    var result = fiber.try()
    return fiber.error == null ? "INFO: %(result)" : "ERROR: %(result)"
  }

  static machineMonitor(humidity, temperature) {
    return [
      report(Fn.new { humidityCheck(humidity) }),
      report(Fn.new { temperatureCheck(temperature) })
    ]
  }

  static temperatureAction(temperature) {
    var fiber = Fiber.new { temperatureCheck(temperature) }
    fiber.try()
    if (fiber.error == null) return "keep going"
    if (fiber.error == "sensor is broken") return "replace the sensor"
    Fiber.abort("call an engineer: %(fiber.error)")
  }
}

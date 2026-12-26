class Lasagna {
  static expectedMinutesInOven { 40 }

  static remainingMinutesInOven(actualMinutesInOven) {
    return expectedMinutesInOven - actualMinutesInOven
  }

  static preparationTimeInMinutes(layers) {
    var minutesPerLayer = 2
    return layers * minutesPerLayer
  }

  static totalTimeInMinutes(layers, actualMinutesInOven) {
    return preparationTimeInMinutes(layers) + actualMinutesInOven
  }
}

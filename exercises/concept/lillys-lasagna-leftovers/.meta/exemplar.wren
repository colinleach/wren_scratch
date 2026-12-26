class LasagnaLeftovers {
  static preparationTime(numLayers, minutesPerLayer) { numLayers * minutesPerLayer }

  static preparationTime(numLayers) { preparationTime(numLayers, 19) }

  static remainingMinutesInOven(cookingStyle) {
    if (cookingStyle == "very short") return 137
    if (cookingStyle == "shorter") return 237
    if (cookingStyle == "longer") return 437
    if (cookingStyle == "very long") return 537
    return 337
  }

  static remainingMinutesInOven() { remainingMinutesInOven("normal") }

  static splitLeftovers(weight, human, alien) { weight - human - alien }

  static splitLeftovers(weight, human) { splitLeftovers(weight, human, 10) }

  static splitLeftovers(weight) { splitLeftovers(weight, 10) }

  static shareLeftovers(weight, people) { [(weight / people).floor, weight % people] }

  static shareLeftovers(weight) { shareLeftovers(weight, 2) }

  static totalCookingTime(numLayers) { preparationTime(numLayers) + remainingMinutesInOven() }
}

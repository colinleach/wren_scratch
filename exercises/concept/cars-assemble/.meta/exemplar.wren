class CarsAssemble {
  static successRate(speed) {
    if (speed == 0) return 0
    if (speed <= 4) return 1
    if (speed <= 8) return 0.9
    return speed == 9 ? 0.8 : 0.77
  }

  static productionRatePerHour(speed) { speed * 221 * successRate(speed) }

  static workingItemsPerMinute(speed) { (productionRatePerHour(speed) / 60).floor }
}

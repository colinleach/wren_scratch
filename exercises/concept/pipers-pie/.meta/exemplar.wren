class PipersPie {
  static factorial(n) { n == 0 ? 1 : n * factorial(n - 1) }

  static doubleFactorial(n) { n < 2 ? 1 : n * doubleFactorial(n - 2) }

  static pipersPi(lastTerm) {
    if (lastTerm == 0) return 2
    var term = factorial(lastTerm) / doubleFactorial(2 * lastTerm + 1)
    return pipersPi(lastTerm - 1) + 2 * term
  }
}

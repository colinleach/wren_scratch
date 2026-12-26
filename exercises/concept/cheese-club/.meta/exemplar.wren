class CheeseClub {
  static isEmphatic(ratings) { ratings.all {|rating| rating == 1 || rating == 5 } }

  static emphatics(customers) { customers.where {|ratings| isEmphatic(ratings) }.toList }

  static toBinary(ratings) { ratings.map {|rating| rating == 5 ? 1 : 0 }.toList }

  static toBinaryTable(customers) {
    return emphatics(customers).map {|ratings| toBinary(ratings) }.toList
  }

  static favorites(ratings) { ratings.count {|rating| rating == 5 } }

  static topCheeses(cheeses, number) {
    return cheeses
      .where {|cheese| !cheese.endsWith("(sold out)") }
      .take(number)
      .join(", ")
  }
}

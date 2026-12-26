class Chess {
  static ranks { 1..8 }

  static files { "ABCDEFGH" }

  static isValidSquare(rank, file) { ranks.contains(rank) && files.contains(file) }

  static nickname(firstName, lastName) { firstName[0..1] + lastName[-2..-1] }

  static moveMessage(firstName, lastName, square) {
    var player = nickname(firstName, lastName)
    var file = square[0]
    var rank = Num.fromString(square[1..-1])
    if (isValidSquare(rank, file)) return "%(player) moved to %(square)"
    return "%(player) attempted to move to %(square), but that is not a valid square"
  }

  static ranksSeenBy(color) { color == "white" ? (8..1).toList : (1..8).toList }

  static openingMoves(moves, number) { moves[0...number] }
}

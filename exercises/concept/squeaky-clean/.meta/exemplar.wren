class SqueakyClean {
  static isBetween(char, first, last) {
    var code = char.codePoints[0]
    return code >= first.codePoints[0] && code <= last.codePoints[0]
  }

  static isDigit(char) { isBetween(char, "0", "9") }

  static isGreek(char) { isBetween(char, "α", "ω") }

  static toLower(char) {
    if (!isBetween(char, "A", "Z")) return char
    return String.fromCodePoint(char.codePoints[0] + 32)
  }

  static transform(char) {
    if (char == "-") return "_"
    if (char.trim() == "" || isDigit(char)) return ""
    if (isGreek(char)) return "?"
    return isBetween(char, "A", "Z") ? "-" + toLower(char) : char
  }

  static clean(text) {
    var result = ""
    for (char in text) {
      result = result + transform(char)
    }
    return result
  }
}

class SecretAgent {
  static comboFunction { Fn.new {|number| number * 13 % 256 } }

  static generateCombination(room, function) {
    var first = function.call(room)
    var second = function.call(first)
    return [first, second, function.call(second)]
  }

  static decode(message, decoder) {
    var result = ""
    for (char in message) {
      result = result + decoder.call(char)
    }
    return result
  }

  static findFile(files, isWanted) {
    for (file in files) {
      if (isWanted.call(file)) return file
    }
    return null
  }

  static repeat(times, action) {
    for (i in 0...times) {
      action.call()
    }
  }
}

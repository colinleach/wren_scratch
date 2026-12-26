class LogLevels {
  static message(line) {
    var colon = line.indexOf(":")
    return line[colon + 1..-1].trim()
  }

  static logLevel(line) { line[1...line.indexOf("]")] }

  static reformat(line) { "%(message(line)) (%(logLevel(line)))" }

  static isUrgent(line) { line.startsWith("[ERROR]") || line.contains("disk") }

  static hideSecret(line, secret) { line.replace(secret, "***") }

  static lines(log) { log.trim().split("\n") }
}

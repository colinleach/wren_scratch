class ElectronicDevice {
  construct new() {}
}

class RecyclingRobot {
  static isBoolean(value) { value is Bool }

  static isNumber(value) { value is Num && !value.isNan && !value.isInfinity }

  static isNumericString(value) {
    if (!(value is String)) return false
    var number = Num.fromString(value)
    return number != null && number.isInteger
  }

  static isNonEmptyList(value) { value is List && value.count > 0 }

  static isElectronic(value) { value is ElectronicDevice }

  static binFor(value) {
    if (isElectronic(value)) return "electronics"
    var bins = {String: "paper", Num: "metal", Bool: "glass"}
    return bins[value.type] || "other"
  }
}

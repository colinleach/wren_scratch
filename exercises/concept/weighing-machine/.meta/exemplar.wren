class WeighingMachine {
  construct new(precision) {
    _precision = precision
    _weight = 0
    _tareAdjustment = 5
    _memory = {}
  }

  precision { _precision }

  weight { _weight }

  weight=(value) {
    if (value < 0) Fiber.abort("weight cannot be negative")
    _weight = value
  }

  tareAdjustment { _tareAdjustment }

  tareAdjustment=(value) {
    _tareAdjustment = value
  }

  displayWeight {
    var factor = 10.pow(_precision)
    var shown = ((_weight - _tareAdjustment) * factor).round / factor + 0 // turns -0 into 0
    return "%(shown) kg"
  }

  [name] { _memory[name] || "empty" }

  [name]=(value) {
    weight = value
    _memory[name] = displayWeight
  }
}

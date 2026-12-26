class Badge {
  static reset() {
    __issued = 0
    __camp = "Mystery Camp"
  }

  static issued { __issued }

  construct new(name) {
    __issued = __issued + 1
    _name = name
    _number = __issued
  }

  number { _number }

  static reveal(camp) {
    __camp = camp
  }

  label { "%(__camp) #%(_number) %(_name)" }

  isLatest { _number == __issued }
}

class PartyRobot {
  static welcome(name) { "Welcome to my party, %(name)!" }

  static happyBirthday(name, age) {
    return "Happy birthday %(name)! You are now %(age) years old!"
  }

  static guestLine(name, table) {
    var dots = "." * (12 - name.count)
    return "%(name)%(dots)%(table)"
  }

  static assignTable(name, table, neighbor, direction, distance) {
    var meters = (distance * 10).round / 10
    return welcome(name) + "\n" +
      "Your table is number %(table). It is %(direction), %(meters) meters from here.\n" +
      "You will be sitting next to %(neighbor)."
  }
}

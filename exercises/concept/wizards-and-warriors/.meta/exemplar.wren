class Character {
  construct new(name) {
    _name = name
  }

  name { _name }

  kind { "character" }

  toString { "%(name) is a %(kind)" }

  isVulnerable { false }
}

class Warrior is Character {
  construct new(name) {
    super(name)
  }

  kind { "warrior" }

  damagePoints(target) { target.isVulnerable ? 10 : 6 }
}

class Wizard is Character {
  construct new(name) {
    super(name)
    _hasSpell = false
  }

  kind { "wizard" }

  prepareSpell() {
    _hasSpell = true
  }

  isVulnerable { !_hasSpell }

  damagePoints(target) { _hasSpell ? 12 : 3 }
}

class Archmage is Wizard {
  construct new(name) {
    super(name)
  }

  kind { "powerful " + super }

  damagePoints(target) { super(target) + 5 }
}

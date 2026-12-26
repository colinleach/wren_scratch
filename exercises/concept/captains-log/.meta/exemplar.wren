import "random" for Random

var Rng = Random.new()

class CaptainsLog {
  static randomPlanetClass() { Rng.sample("DHJKLMNRTY".toList) }

  static randomShipRegistryNumber() { "NCC-%(Rng.int(1000, 10000))" }

  static randomStardate() { Rng.float(41000, 42000) }

  static roundedStardate() { Rng.int(410000, 420001) / 10 }

  static pickStarships(starships, number) { Rng.sample(starships, number) }

  static dutyRoster(crew) {
    var roster = crew.toList
    Rng.shuffle(roster)
    return roster
  }
}

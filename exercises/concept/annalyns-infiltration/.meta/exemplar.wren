class AnnalynsInfiltration {
  static canFastAttack(knightIsAwake) { !knightIsAwake }

  static canSpy(knightIsAwake, archerIsAwake, prisonerIsAwake) {
    return knightIsAwake || archerIsAwake || prisonerIsAwake
  }

  static canSignalPrisoner(archerIsAwake, prisonerIsAwake) {
    return !archerIsAwake && prisonerIsAwake
  }

  static canFreePrisoner(knightIsAwake, archerIsAwake, prisonerIsAwake, petDogIsPresent) {
    var withDog = petDogIsPresent && !archerIsAwake
    var withoutDog = prisonerIsAwake && !knightIsAwake && !archerIsAwake
    return withDog || withoutDog
  }
}

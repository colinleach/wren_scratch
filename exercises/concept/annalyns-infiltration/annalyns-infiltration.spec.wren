import "./annalyns-infiltration" for AnnalynsInfiltration
import "wren-testie/testie" for Testie, Expect

Testie.test("Annalyn's Infiltration") { |do, skip|
  do.test("task 1: no fast attack if the knight is awake") {
    Expect.value(AnnalynsInfiltration.canFastAttack(true)).toEqual(false)
  }

  skip.test("task 1: a fast attack if the knight is asleep") {
    Expect.value(AnnalynsInfiltration.canFastAttack(false)).toEqual(true)
  }

  skip.test("task 2: no spying if everyone is asleep") {
    Expect.value(AnnalynsInfiltration.canSpy(false, false, false)).toEqual(false)
  }

  skip.test("task 2: spying if only the knight is awake") {
    Expect.value(AnnalynsInfiltration.canSpy(true, false, false)).toEqual(true)
  }

  skip.test("task 2: spying if only the archer is awake") {
    Expect.value(AnnalynsInfiltration.canSpy(false, true, false)).toEqual(true)
  }

  skip.test("task 2: spying if only the prisoner is awake") {
    Expect.value(AnnalynsInfiltration.canSpy(false, false, true)).toEqual(true)
  }

  skip.test("task 2: spying if everyone is awake") {
    Expect.value(AnnalynsInfiltration.canSpy(true, true, true)).toEqual(true)
  }

  skip.test("task 3: no signal with archer asleep, prisoner asleep") {
    Expect.value(AnnalynsInfiltration.canSignalPrisoner(false, false)).toEqual(false)
  }

  skip.test("task 3: a signal with archer asleep, prisoner awake") {
    Expect.value(AnnalynsInfiltration.canSignalPrisoner(false, true)).toEqual(true)
  }

  skip.test("task 3: no signal with archer awake, prisoner asleep") {
    Expect.value(AnnalynsInfiltration.canSignalPrisoner(true, false)).toEqual(false)
  }

  skip.test("task 3: no signal with archer awake, prisoner awake") {
    Expect.value(AnnalynsInfiltration.canSignalPrisoner(true, true)).toEqual(false)
  }

  skip.test("task 4: not free without dog, knight asleep, archer asleep, prisoner asleep") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(false, false, false, false)).toEqual(false)
  }

  skip.test("task 4: free without dog, knight asleep, archer asleep, prisoner awake") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(false, false, true, false)).toEqual(true)
  }

  skip.test("task 4: not free without dog, knight asleep, archer awake, prisoner asleep") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(false, true, false, false)).toEqual(false)
  }

  skip.test("task 4: not free without dog, knight asleep, archer awake, prisoner awake") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(false, true, true, false)).toEqual(false)
  }

  skip.test("task 4: not free without dog, knight awake, archer asleep, prisoner asleep") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(true, false, false, false)).toEqual(false)
  }

  skip.test("task 4: not free without dog, knight awake, archer asleep, prisoner awake") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(true, false, true, false)).toEqual(false)
  }

  skip.test("task 4: not free without dog, knight awake, archer awake, prisoner asleep") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(true, true, false, false)).toEqual(false)
  }

  skip.test("task 4: not free without dog, knight awake, archer awake, prisoner awake") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(true, true, true, false)).toEqual(false)
  }

  skip.test("task 4: free with dog, knight asleep, archer asleep, prisoner asleep") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(false, false, false, true)).toEqual(true)
  }

  skip.test("task 4: free with dog, knight asleep, archer asleep, prisoner awake") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(false, false, true, true)).toEqual(true)
  }

  skip.test("task 4: not free with dog, knight asleep, archer awake, prisoner asleep") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(false, true, false, true)).toEqual(false)
  }

  skip.test("task 4: not free with dog, knight asleep, archer awake, prisoner awake") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(false, true, true, true)).toEqual(false)
  }

  skip.test("task 4: free with dog, knight awake, archer asleep, prisoner asleep") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(true, false, false, true)).toEqual(true)
  }

  skip.test("task 4: free with dog, knight awake, archer asleep, prisoner awake") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(true, false, true, true)).toEqual(true)
  }

  skip.test("task 4: not free with dog, knight awake, archer awake, prisoner asleep") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(true, true, false, true)).toEqual(false)
  }

  skip.test("task 4: not free with dog, knight awake, archer awake, prisoner awake") {
    Expect.value(AnnalynsInfiltration.canFreePrisoner(true, true, true, true)).toEqual(false)
  }
}

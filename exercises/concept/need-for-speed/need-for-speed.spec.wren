import "./need-for-speed" for NeedForSpeed, RaceTrack
import "wren-testie/testie" for Testie, Expect

Testie.test("Need for Speed") { |do, skip|
  do.test("task 1: a new car has its speed") {
    Expect.value(NeedForSpeed.new(5, 2).speed).toEqual(5)
  }

  skip.test("task 1: a new car has its battery drain") {
    Expect.value(NeedForSpeed.new(5, 2).batteryDrain).toEqual(2)
  }

  skip.test("task 1: a new car has a full battery") {
    Expect.value(NeedForSpeed.new(5, 2).battery).toEqual(100)
  }

  skip.test("task 1: a new car has not been driven") {
    Expect.value(NeedForSpeed.new(5, 2).distanceDriven).toEqual(0)
  }

  skip.test("task 1: two cars do not share their data") {
    var car = NeedForSpeed.new(5, 2)
    var other = NeedForSpeed.new(9, 3)
    Expect.value(car.speed).toEqual(5)
  }

  skip.test("task 2: the battery of a new car is not drained") {
    Expect.value(NeedForSpeed.new(5, 2).batteryDrained).toEqual(false)
  }

  skip.test("task 2: a car that needs more than a full battery") {
    Expect.value(NeedForSpeed.new(5, 101).batteryDrained).toEqual(true)
  }

  skip.test("task 2: exactly enough battery for one drive") {
    Expect.value(NeedForSpeed.new(5, 100).batteryDrained).toEqual(false)
  }

  skip.test("task 3: drive once") {
    var car = NeedForSpeed.new(5, 2)
    car.drive()
    Expect.value(car.distanceDriven).toEqual(5)
  }

  skip.test("task 3: drive twice") {
    var car = NeedForSpeed.new(5, 2)
    car.drive()
    car.drive()
    Expect.value(car.distanceDriven).toEqual(10)
  }

  skip.test("task 3: driving uses the battery") {
    var car = NeedForSpeed.new(5, 2)
    car.drive()
    Expect.value(car.battery).toEqual(98)
  }

  skip.test("task 3: driving drains the battery") {
    var car = NeedForSpeed.new(9, 50)
    car.drive()
    car.drive()
    Expect.value(car.batteryDrained).toEqual(true)
  }

  skip.test("task 3: a drained car does not move") {
    var car = NeedForSpeed.new(9, 50)
    car.drive()
    car.drive()
    car.drive()
    Expect.value(car.distanceDriven).toEqual(18)
  }

  skip.test("task 3: a drained car keeps the rest of its battery") {
    var car = NeedForSpeed.new(9, 60)
    car.drive()
    car.drive()
    Expect.value(car.battery).toEqual(40)
  }

  skip.test("task 4: the speed of a nitro car") {
    Expect.value(NeedForSpeed.nitro().speed).toEqual(50)
  }

  skip.test("task 4: the battery drain of a nitro car") {
    Expect.value(NeedForSpeed.nitro().batteryDrain).toEqual(4)
  }

  skip.test("task 4: drive a nitro car") {
    var car = NeedForSpeed.nitro()
    car.drive()
    Expect.value(car.distanceDriven).toEqual(50)
  }

  skip.test("task 4: a nitro car uses its battery") {
    var car = NeedForSpeed.nitro()
    car.drive()
    Expect.value(car.battery).toEqual(96)
  }

  skip.test("task 5: the distance of a race track") {
    Expect.value(RaceTrack.new(800).distance).toEqual(800)
  }

  skip.test("task 6: a car that can finish the race") {
    Expect.value(RaceTrack.new(100).canFinishRace(NeedForSpeed.new(5, 2))).toEqual(true)
  }

  skip.test("task 6: a car that reaches the line exactly") {
    Expect.value(RaceTrack.new(250).canFinishRace(NeedForSpeed.new(5, 2))).toEqual(true)
  }

  skip.test("task 6: a car that cannot finish the race") {
    Expect.value(RaceTrack.new(251).canFinishRace(NeedForSpeed.new(5, 2))).toEqual(false)
  }

  skip.test("task 6: the last drive must be a whole one") {
    Expect.value(RaceTrack.new(330).canFinishRace(NeedForSpeed.new(100, 30))).toEqual(false)
  }

  skip.test("task 6: a car with a battery that is partly used") {
    var car = NeedForSpeed.new(50, 40)
    car.drive()
    Expect.value(RaceTrack.new(100).canFinishRace(car)).toEqual(false)
  }

  skip.test("task 6: checking does not drive the car") {
    var car = NeedForSpeed.nitro()
    RaceTrack.new(100).canFinishRace(car)
    Expect.value(car.battery).toEqual(100)
  }
}

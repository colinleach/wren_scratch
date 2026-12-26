import "./weighing-machine" for WeighingMachine
import "wren-testie/testie" for Testie, Expect

Testie.test("Weighing Machine") { |do, skip|
  do.test("task 1: the precision is the one that was given") {
    Expect.value(WeighingMachine.new(3).precision).toEqual(3)
  }

  skip.test("task 1: a precision of zero") {
    Expect.value(WeighingMachine.new(0).precision).toEqual(0)
  }

  skip.test("task 1: the precision cannot be changed") {
    var machine = WeighingMachine.new(3)
    Expect.that {
      machine.precision = 5
    }.toAbortWith("WeighingMachine does not implement 'precision=(_)'.")
  }

  skip.test("task 2: nothing has been weighed yet") {
    Expect.value(WeighingMachine.new(3).weight).toEqual(0)
  }

  skip.test("task 2: set the weight") {
    var machine = WeighingMachine.new(3)
    machine.weight = 60.5
    Expect.value(machine.weight).toEqual(60.5)
  }

  skip.test("task 2: set the weight again") {
    var machine = WeighingMachine.new(3)
    machine.weight = 60.5
    machine.weight = 0
    Expect.value(machine.weight).toEqual(0)
  }

  skip.test("task 2: a negative weight is rejected") {
    var machine = WeighingMachine.new(3)
    Expect.that {
      machine.weight = -10
    }.toAbortWith("weight cannot be negative")
  }

  skip.test("task 3: the tare adjustment is 5 at first") {
    Expect.value(WeighingMachine.new(3).tareAdjustment).toEqual(5)
  }

  skip.test("task 3: set the tare adjustment") {
    var machine = WeighingMachine.new(3)
    machine.tareAdjustment = 8
    Expect.value(machine.tareAdjustment).toEqual(8)
  }

  skip.test("task 3: the tare adjustment can be negative") {
    var machine = WeighingMachine.new(3)
    machine.tareAdjustment = -10.6
    Expect.value(machine.tareAdjustment).toEqual(-10.6)
  }

  skip.test("task 4: the tare adjustment is subtracted") {
    var machine = WeighingMachine.new(3)
    machine.tareAdjustment = 10
    machine.weight = 60.567
    Expect.value(machine.displayWeight).toEqual("50.567 kg")
  }

  skip.test("task 4: the usual tare adjustment") {
    var machine = WeighingMachine.new(3)
    machine.weight = 60
    Expect.value(machine.displayWeight).toEqual("55 kg")
  }

  skip.test("task 4: the weight is rounded") {
    var machine = WeighingMachine.new(1)
    machine.weight = 60.567
    Expect.value(machine.displayWeight).toEqual("55.6 kg")
  }

  skip.test("task 4: the weight is rounded to a whole number") {
    var machine = WeighingMachine.new(0)
    machine.weight = 60.567
    Expect.value(machine.displayWeight).toEqual("56 kg")
  }

  skip.test("task 4: the tare adjustment is changed after weighing") {
    var machine = WeighingMachine.new(1)
    machine.weight = 60
    machine.tareAdjustment = -1
    Expect.value(machine.displayWeight).toEqual("61 kg")
  }

  skip.test("task 4: the result can be negative") {
    var machine = WeighingMachine.new(1)
    machine.weight = 2
    Expect.value(machine.displayWeight).toEqual("-3 kg")
  }

  skip.test("task 5: nothing is stored under this name") {
    Expect.value(WeighingMachine.new(3)["flour"]).toEqual("empty")
  }

  skip.test("task 5: store two weights") {
    var machine = WeighingMachine.new(1)
    machine["flour"] = 15.32
    machine["sugar"] = 7
    Expect.value([machine["flour"], machine["sugar"]]).toEqual(["10.3 kg", "2 kg"])
  }

  skip.test("task 5: storing a weight also weighs it") {
    var machine = WeighingMachine.new(1)
    machine["flour"] = 15.32
    Expect.value(machine.weight).toEqual(15.32)
  }

  skip.test("task 5: a stored weight does not change later") {
    var machine = WeighingMachine.new(1)
    machine["flour"] = 15
    machine.tareAdjustment = 0
    machine.weight = 99
    Expect.value(machine["flour"]).toEqual("10 kg")
  }

  skip.test("task 5: a negative weight is rejected here too") {
    var machine = WeighingMachine.new(1)
    Expect.that {
      machine["flour"] = -1
    }.toAbortWith("weight cannot be negative")
  }
}

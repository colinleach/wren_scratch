import "./ordering-ordeal" for OrderingOrdeal
import "wren-testie/testie" for Testie, Expect

Testie.test("Ordering Ordeal") { |do, skip|
  do.test("task 1: sort quantities") {
    Expect.value(OrderingOrdeal.sortQuantities([8, 9, 5, 6])).toEqual([9, 8, 6, 5])
  }

  skip.test("task 1: sort quantities with doubles") {
    Expect.value(OrderingOrdeal.sortQuantities([3, 7, 3, 10, 7])).toEqual([10, 7, 7, 3, 3])
  }

  skip.test("task 1: the list itself has changed") {
    var quantities = [1, 3, 2]
    OrderingOrdeal.sortQuantities(quantities)
    Expect.value(quantities).toEqual([3, 2, 1])
  }

  skip.test("task 2: sort quantities") {
    Expect.value(OrderingOrdeal.smallestFirst([8, 9, 5, 6])).toEqual([5, 6, 8, 9])
  }

  skip.test("task 2: the list itself stays the same") {
    var quantities = [2, 3, 1]
    OrderingOrdeal.smallestFirst(quantities)
    Expect.value(quantities).toEqual([2, 3, 1])
  }

  skip.test("task 3: sort customers") {
    Expect.value(OrderingOrdeal.sortCustomers([["Ana", 2], ["Ben", 3], ["Cem", 1]])).toEqual(["Ben", "Ana", "Cem"])
  }

  skip.test("task 3: sort a single customer") {
    Expect.value(OrderingOrdeal.sortCustomers([["Ana", 2]])).toEqual(["Ana"])
  }

  skip.test("task 3: the list of orders stays the same") {
    var orders = [["Ana", 2], ["Ben", 3]]
    OrderingOrdeal.sortCustomers(orders)
    Expect.value(orders).toEqual([["Ana", 2], ["Ben", 3]])
  }

  skip.test("task 4: the first letters are different") {
    Expect.value(OrderingOrdeal.comesBefore("Ana", "Ben")).toEqual(true)
  }

  skip.test("task 4: the first letters are different, the other way round") {
    Expect.value(OrderingOrdeal.comesBefore("Ben", "Ana")).toEqual(false)
  }

  skip.test("task 4: capital letters come before small ones") {
    Expect.value(OrderingOrdeal.comesBefore("Zoe", "anna")).toEqual(true)
  }

  skip.test("task 4: a later letter is different") {
    Expect.value(OrderingOrdeal.comesBefore("Marla", "Maria")).toEqual(false)
  }

  skip.test("task 4: one name is the start of the other") {
    Expect.value(OrderingOrdeal.comesBefore("Ann", "Anna")).toEqual(true)
  }

  skip.test("task 4: one name is the start of the other, the other way round") {
    Expect.value(OrderingOrdeal.comesBefore("Anna", "Ann")).toEqual(false)
  }

  skip.test("task 4: the shorter name can come later") {
    Expect.value(OrderingOrdeal.comesBefore("Bo", "Anna")).toEqual(false)
  }

  skip.test("task 4: equal names") {
    Expect.value(OrderingOrdeal.comesBefore("Ana", "Ana")).toEqual(false)
  }

  skip.test("task 5: different quantities") {
    Expect.value(OrderingOrdeal.schedule([["Ana", 2], ["Ben", 3], ["Cem", 1]])).toEqual([["Ben", 3], ["Ana", 2], ["Cem", 1]])
  }

  skip.test("task 5: equal quantities are ordered by name") {
    Expect.value(OrderingOrdeal.schedule([["Dora", 5], ["Ben", 3], ["Cem", 5], ["Ana", 3], ["Eva", 4]])).toEqual([["Cem", 5], ["Dora", 5], ["Eva", 4], ["Ana", 3], ["Ben", 3]])
  }

  skip.test("task 5: the list of orders stays the same") {
    var orders = [["Ben", 2], ["Ana", 2]]
    OrderingOrdeal.schedule(orders)
    Expect.value(orders).toEqual([["Ben", 2], ["Ana", 2]])
  }
}

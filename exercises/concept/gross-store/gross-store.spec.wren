import "./gross-store" for GrossStore
import "wren-testie/testie" for Testie, Expect

Testie.test("Gross Store") { |do, skip|
  do.test("task 1: the units") {
    Expect.value(GrossStore.units).toEqual({"quarter of a dozen": 3, "half of a dozen": 6, "dozen": 12, "small gross": 120, "gross": 144, "great gross": 1728})
  }

  skip.test("task 2: a new bill is empty") {
    Expect.value(GrossStore.newBill()).toEqual({})
  }

  skip.test("task 3: a valid unit") {
    Expect.value(GrossStore.addItem({}, "carrot", "dozen")).toEqual(true)
  }

  skip.test("task 3: a unit that does not exist") {
    Expect.value(GrossStore.addItem({}, "carrot", "pound")).toEqual(false)
  }

  skip.test("task 3: the item is on the bill") {
    var bill = {}
    GrossStore.addItem(bill, "carrot", "dozen")
    Expect.value(bill).toEqual({"carrot": 12})
  }

  skip.test("task 3: add to an item that is there already") {
    var bill = {"carrot": 12, "pea": 3}
    GrossStore.addItem(bill, "carrot", "gross")
    Expect.value(bill).toEqual({"carrot": 156, "pea": 3})
  }

  skip.test("task 3: an invalid unit does not change the bill") {
    var bill = {"pea": 3}
    GrossStore.addItem(bill, "carrot", "pound")
    Expect.value(bill).toEqual({"pea": 3})
  }

  skip.test("task 4: the item is not on the bill") {
    Expect.value(GrossStore.removeItem({"carrot": 12}, "pea", "dozen")).toEqual(false)
  }

  skip.test("task 4: the unit does not exist") {
    Expect.value(GrossStore.removeItem({"carrot": 12}, "carrot", "pound")).toEqual(false)
  }

  skip.test("task 4: the quantity would be below zero") {
    var bill = {"carrot": 12}
    Expect.value([GrossStore.removeItem(bill, "carrot", "gross"), bill]).toEqual([false, {"carrot": 12}])
  }

  skip.test("task 4: part of the quantity") {
    var bill = {"carrot": 12}
    Expect.value([GrossStore.removeItem(bill, "carrot", "quarter of a dozen"), bill]).toEqual([true, {"carrot": 9}])
  }

  skip.test("task 4: the whole quantity") {
    var bill = {"carrot": 12, "pea": 3}
    Expect.value([GrossStore.removeItem(bill, "carrot", "dozen"), bill]).toEqual([true, {"pea": 3}])
  }

  skip.test("task 5: an item on the bill") {
    Expect.value(GrossStore.quantity({"carrot": 12, "pea": 3}, "carrot")).toEqual(12)
  }

  skip.test("task 5: an item that is not on the bill") {
    Expect.value(GrossStore.quantity({"carrot": 12}, "pea")).toEqual(0)
  }

  skip.test("task 6: one large item") {
    Expect.value(GrossStore.largeItems({"carrot": 12, "pea": 156, "leek": 3}, 100)).toEqual(["pea"])
  }

  skip.test("task 6: the minimum itself is enough") {
    Expect.value(GrossStore.largeItems({"carrot": 12, "pea": 3}, 12)).toEqual(["carrot"])
  }

  skip.test("task 6: no large items") {
    Expect.value(GrossStore.largeItems({"carrot": 12, "pea": 3}, 100)).toEqual([])
  }

  skip.test("task 6: several large items, in any order") {
    var bill = {"carrot": 144, "pea": 156, "leek": 3}
    Expect.value(GrossStore.largeItems(bill, 100)).toIncludeSameItemsAs(["carrot", "pea"])
  }
}

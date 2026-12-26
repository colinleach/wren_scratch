# Instructions

A friend of yours has an old wholesale store called **Gross Store**.
The name comes from the quantities that the store sells: a [*gross*][wiki-gross] is a dozen dozens, or 144.

Your friend has asked you to write the program for the cash desk.
In this first version, a bill only records the quantity of each item.

A bill is a map: the keys are the names of the items, and the values are their quantities.

## 1. Store the units of measurement

The store sells everything in these units:

| Unit                   | Quantity |
| ---------------------- | -------- |
| `"quarter of a dozen"` | 3        |
| `"half of a dozen"`    | 6        |
| `"dozen"`              | 12       |
| `"small gross"`        | 120      |
| `"gross"`              | 144      |
| `"great gross"`        | 1728     |

Complete the getter `units`.
It returns a map with the units as keys, and the quantities as values.

```wren
GrossStore.units["dozen"] // => 12
```

## 2. Create a new bill

Complete the method `newBill()`, which returns an empty bill.

```wren
GrossStore.newBill() // => {}
```

## 3. Add an item to the bill

Complete the method `addItem(bill, item, unit)`:

- If the unit does not exist, return `false`, and leave the bill as it is.
- Otherwise, add the quantity of the unit to the item on the bill, and return `true`.
  The item may already be on the bill, or not.

```wren
var bill = GrossStore.newBill()
GrossStore.addItem(bill, "carrot", "dozen") // => true
GrossStore.addItem(bill, "carrot", "half of a dozen") // => true
GrossStore.addItem(bill, "carrot", "pound") // => false
bill // => {carrot: 18}
```

## 4. Remove an item from the bill

Complete the method `removeItem(bill, item, unit)`:

- If the item is not on the bill, or the unit does not exist, return `false`.
- If the new quantity would be below 0, return `false`, and leave the bill as it is.
- If the new quantity is 0, remove the item from the bill, and return `true`.
- Otherwise, reduce the quantity of the item, and return `true`.

```wren
GrossStore.removeItem(bill, "carrot", "gross") // => false
GrossStore.removeItem(bill, "carrot", "dozen") // => true
bill // => {carrot: 6}
GrossStore.removeItem(bill, "carrot", "half of a dozen") // => true
bill // => {}
```

## 5. Look up a quantity

Complete the method `quantity(bill, item)`.
It returns the quantity of the item on the bill, or 0 if the item is not there.

```wren
GrossStore.quantity({"carrot": 12}, "carrot") // => 12
GrossStore.quantity({"carrot": 12}, "pea") // => 0
```

## 6. Find the large items

Customers need help with carrying large quantities to the car.

Complete the method `largeItems(bill, minimum)`.
It returns a list of the names of the items whose quantity is at least the minimum.
The order of the names does not matter.

```wren
GrossStore.largeItems({"carrot": 12, "pea": 156}, 100) // => [pea]
```

[wiki-gross]: https://en.wikipedia.org/wiki/Gross_(unit)

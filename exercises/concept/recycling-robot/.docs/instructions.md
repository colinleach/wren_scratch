# Instructions

You have been hired by a recycling center.
There is not much space, so all the products come along the same conveyor belt, and a robot has to sort them.

Your job is to write the methods that find out what each product is.
Each of them takes one value, which can be **anything**, and no value may lead to an error.

## 1. Check for a boolean

Complete the method `isBoolean(value)`.
It returns `true` if the value is a boolean, and `false` if not.

```wren
RecyclingRobot.isBoolean(true) // => true
RecyclingRobot.isBoolean(null) // => false
```

## 2. Check for a number

The device that reads numbers sometimes fails, and gives a number that is infinite or "not a number".

Complete the method `isNumber(value)`.
It returns `true` if the value is a number, but not one of these two, and `false` otherwise.

```wren
RecyclingRobot.isNumber(42) // => true
RecyclingRobot.isNumber("Hello") // => false
RecyclingRobot.isNumber(0 / 0) // => false
```

## 3. Check for a string with a whole number

Complete the method `isNumericString(value)`.
It returns `true` if the value is a string that can be turned into a whole number, and `false` otherwise.
You can assume that no string holds a number that is too large for Wren.

```wren
RecyclingRobot.isNumericString("42") // => true
RecyclingRobot.isNumericString("1.5") // => false
RecyclingRobot.isNumericString(42) // => false
```

## 4. Check for a list with items

Complete the method `isNonEmptyList(value)`.
It returns `true` if the value is a list with at least one item, and `false` otherwise.

```wren
RecyclingRobot.isNonEmptyList([1, 2, 3]) // => true
RecyclingRobot.isNonEmptyList([]) // => false
```

## 5. Check for an electronic device

The file also has a class `ElectronicDevice`, which you do not have to change.
Devices of all kinds, such as washing machines, are subclasses of it.

Complete the method `isElectronic(value)`.
It returns `true` if the value is an instance of `ElectronicDevice` or of any of its subclasses, and `false` otherwise.

```wren
class Toaster is ElectronicDevice {
  construct new() {
    super()
  }
}

RecyclingRobot.isElectronic(Toaster.new()) // => true
RecyclingRobot.isElectronic("toaster") // => false
```

## 6. Choose the right bin

Complete the method `binFor(value)`.
It returns the name of the bin for the value:

| Value                | Bin             |
| -------------------- | --------------- |
| a string             | `"paper"`       |
| a number             | `"metal"`       |
| a boolean            | `"glass"`       |
| an electronic device | `"electronics"` |
| anything else        | `"other"`       |

Here, every `Num` counts as a number, even one that is infinite or "not a number".

```wren
RecyclingRobot.binFor("newspaper") // => paper
RecyclingRobot.binFor(Toaster.new()) // => electronics
RecyclingRobot.binFor([1, 2]) // => other
```

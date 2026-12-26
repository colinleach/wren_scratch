# Instructions

In this exercise you are going to model a weighing machine that shows weights in kilograms.

## 1. Give the machine a precision

There are machines for different purposes, and each has its own *precision*: the largest number of decimals that it shows.

Complete the constructor `new(precision)` and the getter `precision`.
The precision of a machine never changes, so there is no setter for it.

```wren
WeighingMachine.new(3).precision // => 3
```

## 2. Weigh something

Complete the getter and the setter `weight`.
A new machine has the weight 0.

Nothing can have a negative weight, so the setter must abort with the message `"weight cannot be negative"` if it is given one.

```wren
var machine = WeighingMachine.new(3)
machine.weight = 60.567
machine.weight // => 60.567
```

```wren
machine.weight = -10 // Error: weight cannot be negative
```

## 3. Adjust the tare

The *tare adjustment* is an amount that is subtracted from every weight, for example for the box in which something is weighed.
It can be any number, also a negative one.

Complete the getter and the setter `tareAdjustment`.
Because of a problem in the factory, all the machines show 5 kilograms too much, so a new machine starts with a tare adjustment of 5.

```wren
machine.tareAdjustment // => 5
machine.tareAdjustment = 10
machine.tareAdjustment // => 10
```

## 4. Display the weight

Complete the getter `displayWeight`.
It returns a string with the weight after the tare adjustment, rounded to the precision of the machine, followed by a space and `kg`.
Decimals that are 0 at the end are not shown: `55 kg`, not `55.000 kg`.

```wren
machine.displayWeight // => 50.567 kg

var kitchenScale = WeighingMachine.new(1)
kitchenScale.weight = 7.25
kitchenScale.displayWeight // => 2.3 kg
```

## 5. Store weights under a name

The newest machines have a memory, in which weights are stored under a name.

Complete the subscript setter `[name]=(value)`.
It sets the weight of the machine to the value, with the same check as in task 2, and stores the text that the machine displays then.

Complete the subscript getter `[name]`.
It returns the text that is stored under the name, or `"empty"` if there is none.

```wren
kitchenScale["flour"] = 6.5
kitchenScale["flour"] // => 1.5 kg
kitchenScale["sugar"] // => empty
kitchenScale.weight // => 6.5
```

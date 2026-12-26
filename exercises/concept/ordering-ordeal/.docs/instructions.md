# Instructions

You have been hired by a company that produces quilts for turtles.

Orders come in throughout the day, each with the name of a customer and a quantity.
They are put in order the next morning, before the production starts.
The largest orders go first, since that shortens the whole day, and everyone can go home as soon as all the quilts are finished.

## 1. Sort the quantities

Complete the method `sortQuantities(quantities)`.
It sorts the list of quantities from the largest to the smallest.
There can be very many of them, so the method changes the list that it is given, and also returns it.

```wren
OrderingOrdeal.sortQuantities([8, 9, 5, 6]) // => [9, 8, 6, 5]
```

## 2. Sort a copy

The packing department likes to begin with the smallest orders.

Complete the method `smallestFirst(quantities)`.
It returns a new list with the quantities from the smallest to the largest.
The list that it is given must stay as it is.

```wren
OrderingOrdeal.smallestFirst([8, 9, 5, 6]) // => [5, 6, 8, 9]
```

## 3. Sort the customers

An order is a list of two items, the customer and the quantity, such as `["Ana", 2]`.

Complete the method `sortCustomers(orders)`.
It returns a new list with only the names of the customers, the one with the largest order first.
All the quantities are different.
The list of orders must stay as it is.

```wren
OrderingOrdeal.sortCustomers([["Ana", 2], ["Ben", 3], ["Cem", 1]]) // => [Ben, Ana, Cem]
```

## 4. Compare two names

To put names in order, you must be able to tell which of two comes first.

Complete the method `comesBefore(name, other)`.
It returns `true` if `name` comes before `other`, and `false` if it does not, or if they are equal.

Compare the names letter by letter, by their code points.
The first position where they differ decides.
If one name is the start of the other, the shorter one comes first.

```wren
OrderingOrdeal.comesBefore("Ana", "Ben") // => true
OrderingOrdeal.comesBefore("Marla", "Maria") // => false
OrderingOrdeal.comesBefore("Ann", "Anna") // => true
```

## 5. Make the schedule

Complete the method `schedule(orders)`.
It returns a new list of the orders, with the largest quantity first.
Orders with the same quantity are in the order of the customers' names.
The list of orders must stay as it is.

```wren
OrderingOrdeal.schedule([["Dora", 5], ["Ben", 7], ["Cem", 5]]) // => [[Ben, 7], [Cem, 5], [Dora, 5]]
```

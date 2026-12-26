# Instructions

You are helping to start a cheese club, which offers its members new cheeses based on their tastes.

New members rate some cheeses with 1 to 5 stars.
The ratings of one customer are a list of numbers, such as `[2, 3, 4, 4, 1]`.

Some customers only ever give 1 star or 5 stars.
These *emphatic* customers need a program of their own, and you are asked to prepare their data.

Every task can be solved without writing a loop.

## 1. Recognize emphatic customers

Complete the method `isEmphatic(ratings)`.
It returns `true` if all the ratings are either 1 or 5, and `false` if not.
Every customer has rated at least one cheese.

```wren
CheeseClub.isEmphatic([2, 3, 4, 4, 1]) // => false
CheeseClub.isEmphatic([1, 5, 5, 1, 5]) // => true
```

## 2. Choose the emphatic customers

Complete the method `emphatics(customers)`.
It takes a list with the ratings of each customer, and returns a list with only those of the emphatic ones, in the same order.

```wren
CheeseClub.emphatics([[2, 3, 5], [1, 1, 5], [4, 5, 5]]) // => [[1, 1, 5]]
```

## 3. Change the ratings to 0 and 1

The program works better with 0 and 1 than with 1 and 5.

Complete the method `toBinary(ratings)`.
It takes the ratings of one emphatic customer, and returns a list in which each 1 has become 0, and each 5 has become 1.

```wren
CheeseClub.toBinary([1, 1, 5, 5, 1]) // => [0, 0, 1, 1, 0]
```

## 4. Prepare all the data

Complete the method `toBinaryTable(customers)`.
It takes the ratings of all the customers, leaves out those who are not emphatic, and returns a list with the ratings of the others, changed to 0 and 1.

```wren
CheeseClub.toBinaryTable([[1, 1, 5], [2, 3, 5], [5, 5, 1]]) // => [[0, 0, 1], [1, 1, 0]]
```

## 5. Count the favorites

A cheese with 5 stars is a favorite, whoever gives them.

Complete the method `favorites(ratings)`.
It returns how many favorites one customer has.

```wren
CheeseClub.favorites([5, 3, 5, 1]) // => 2
```

## 6. Advertise the best cheeses

The club has a list of its cheeses, with the most popular first.
Some of them are not available, and their names end in `(sold out)`.

Complete the method `topCheeses(cheeses, number)`.
It returns the names of the best cheeses that are available, at most as many as `number` says, as one string with `", "` between them.

```wren
CheeseClub.topCheeses(["Gouda", "Brie (sold out)", "Feta", "Edam"], 2) // => Gouda, Feta
```

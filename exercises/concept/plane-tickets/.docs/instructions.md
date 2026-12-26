# Instructions

Conda Airlines is the biggest airline of the programming world, with over 10,000 flights a day!

They still assign all the seats by hand, and have asked you to write a program that does it.
It should not fill the memory with long lists, so seats and codes are made one by one, by fibers.

## 1. Generate the seat letters

Each row of an airplane has four seats, with the letters `A`, `B`, `C` and `D`.

Complete the method `seatLetters()`.
It returns a fiber that yields the letters in order, and starts again with `A` after `D`.
It never ends.

```wren
var letters = PlaneTickets.seatLetters()
letters.call() // => A
letters.call() // => B
```

## 2. Generate the seats

A seat has the number of the row, followed by the letter.
The rows are numbered from 1 upwards, and the seats are in the order `1A`, `1B`, `1C`, `1D`, `2A` and so on.

Many passengers are afraid of the number 13, so there is **no row 13**: row 14 comes right after row 12.

Complete the method `seats(number)`.
It returns a fiber that yields the first seats, as many as `number` says, and then ends.

```wren
var seats = PlaneTickets.seats(5)
seats.call() // => 1A
seats.call() // => 1B
```

## 3. Collect the values of a fiber

Sometimes a list is needed after all.

Complete the method `collect(fiber)`.
It takes any fiber that comes to an end, and returns a list of all the values that it yields.
What the fiber returns when it ends is not one of them.

```wren
PlaneTickets.collect(PlaneTickets.seats(5)) // => [1A, 1B, 1C, 1D, 2A]
```

## 4. Assign seats to passengers

Complete the method `assignSeats(passengers)`.
It takes a list of names, which are all different, and returns a map with the names as keys and the seats as values.
The first passenger gets the first seat, and so on.

```wren
var assigned = PlaneTickets.assignSeats(["Jerimiah", "Eric", "Bethany"])
assigned["Jerimiah"] // => 1A
assigned["Bethany"] // => 1C
```

## 5. Generate the ticket codes

Each ticket needs a code of 12 characters: the seat, then the ID of the flight, and then as many zeros as are needed.
The seat and the ID never have more than 12 characters together.

Complete the method `ticketCodes(seats, flightId)`.
It takes a list of seats and the ID of the flight, and returns a fiber that yields the code for each seat, and then ends.

```wren
var codes = PlaneTickets.ticketCodes(["1A", "17D"], "CO1234")
codes.call() // => 1ACO12340000
codes.call() // => 17DCO1234000
```

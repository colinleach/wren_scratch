# Instructions

You are a librarian, and you look after the accounts of the readers.

The *balance* of an account is the amount, in cents, that the reader owes the library.
Two kinds of *entries* change it:

- a positive number is a fine for a book that came back late, which is added to the balance;
- a negative number is a payment, which makes the balance smaller.

The entries of an account are in a list, from the oldest to the newest.
The *opening balance* is what the reader owed before the first of them.

Each task can be solved with `reduce`.

## 1. Calculate the balance

Complete the method `balance(opening, entries)`.
It takes the opening balance and the entries, and returns the balance after all of them.

```wren
LibrariansLedger.balance(100, [50, -200, 90]) // => 40
```

## 2. Protect the balance

Some readers pay more than they owe, and the library does not want to be in debt to them.
Such a payment counts only up to what the reader owes, so the balance never goes below 0.

Complete the method `protectedBalance(opening, entries)`.
It takes the opening balance, which is never negative, and the entries.
It returns the balance after all of them, with every payment limited in this way.

```wren
LibrariansLedger.protectedBalance(100, [50, -200, 30]) // => 30
```

The balance goes from 100 to 150, then to 0, and then to 30.

## 3. Find the largest entry

Complete the method `largestEntry(entries)`.
It returns the largest number among the entries, or `null` if there are none.

```wren
LibrariansLedger.largestEntry([20, -90, 80, 35]) // => 80
```

## 4. Show the running balance

For a letter to the reader, you need the balance after each entry.

Complete the method `runningBalance(opening, entries)`.
It returns a new list with the balance after each entry.
Here, payments are not limited as in task 2.

```wren
LibrariansLedger.runningBalance(0, [50, -30, -20, 100]) // => [50, 20, 0, 100]
```

## 5. Find the highest balance

When a reader owes a lot, you want to know how bad it ever was.

Complete the method `highestBalance(opening, entries)`.
It returns the highest balance that the account ever had.
The opening balance counts too, and again, payments are not limited.

```wren
LibrariansLedger.highestBalance(50, [-30, 90, -20]) // => 110
```

The balance goes from 50 to 20, then to 110, and then to 90.

## 6. Add up the entries of each reader

At the end of the day, you have a list of records from all the readers.
Each record is a list of two items: the name of the reader, and the entry.

Complete the method `totals(records)`.
It returns a map, with the names as keys, and the sum of the entries of each reader as values.

```wren
var totals = LibrariansLedger.totals([["Ana", 50], ["Ben", 20], ["Ana", -10]])
totals["Ana"] // => 40
totals["Ben"] // => 20
```

# Hints

## General

- The [Sorting concept][concept-sorting] shows both forms of `sort`.
- The function that you give to `sort` returns `true` if its first argument must come before its second.
- The Wren documentation describes [`sort`][ref-core-sort].

## 1. Sort the quantities

- Without a function, `sort` puts the smallest number first.
- `sort` changes the list, which is what you want here.

## 2. Sort a copy

- Make a copy of the list before you sort it.

## 3. Sort the customers

- The function gets two orders, and the quantity is the second item of each.
- Sort first, and then take the names out of the orders.
  The [Sequences concept][concept-sequences] has a method for that, or use a loop.

## 4. Compare two names

- Make a list of the [code points][concept-code-points] of each name.
- Only go as far as the shorter name reaches.
  The [Numbers concept][concept-numbers] shows a method that gives the smaller of two numbers.
- As soon as two code points differ, you know the answer.
- What do you know if the loop comes to its end?

## 5. Make the schedule

- If the quantities are different, compare them as in task 3.
- If they are equal, your method from task 4 decides.

[concept-code-points]: https://exercism.org/tracks/wren/concepts/code-points
[concept-numbers]: https://exercism.org/tracks/wren/concepts/numbers
[concept-sequences]: https://exercism.org/tracks/wren/concepts/sequences
[concept-sorting]: https://exercism.org/tracks/wren/concepts/sorting
[ref-core-sort]: https://wren.io/modules/core/list.html#sort(),-sort(comparer)

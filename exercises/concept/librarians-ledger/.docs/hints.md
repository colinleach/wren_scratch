# Hints

## General

- The [Reduce concept][concept-reduce] shows both forms of `reduce`.
- The function gets the result so far first, and then the next item.
- For each task, think about three things: the first value, what one step does, and what to do if there are no entries.

## 1. Calculate the balance

- The balance before the first entry is known, so it can be the first value.

## 2. Protect the balance

- Each step does the same as in task 1, and then makes sure that the result is not below 0.
- Numbers have a [method][ref-core-num] that gives the larger of two numbers.

## 3. Find the largest entry

- 0 is not a good first value, since all the entries may be negative.
- There is a form of `reduce` without a first value, but it needs at least one item.

## 4. Show the running balance

- The result is a list, so start with an empty one.
- The newest balance is the last item of the list so far, but for the first entry there is none yet.
- The function has to return the list, and `add` does not.

## 5. Find the highest balance

- Your method from task 4 gives all the balances but one.
- That one can be the first value.

## 6. Add up the entries of each reader

- The result is a map, so start with an empty one.
- A name that is not in the map yet gives `null`, as the [Maps concept][concept-maps] explains.
- The function has to return the map.

[concept-maps]: https://exercism.org/tracks/wren/concepts/maps
[concept-reduce]: https://exercism.org/tracks/wren/concepts/reduce
[ref-core-num]: https://wren.io/modules/core/num.html

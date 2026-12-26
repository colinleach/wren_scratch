# Hints

## General

- The [Numbers concept][concept-numbers] shows the operators, and how to round.
- The Wren documentation lists everything that a [number][ref-core-num] can do.
- `foreign` is a reserved word in Wren, so it cannot be the name of a variable.
- One method can call another, as the [Basics concept][concept-basics] shows.

## 1. Estimate the value after exchange

- The rate says how much one foreign unit costs, so think about how many of them fit into the budget.

## 2. Calculate the money left after an exchange

- This is what remains of the budget after something is taken away.

## 3. Calculate the value of the bills

- Every bill has the same value.

## 4. Calculate the number of bills

- [Dividing][ref-core-num] gives a number that may have a fractional part.
- Part of a bill does not count, so think about which way to round.
- If the result has not been rounded, check which part of the expression the getter belongs to.

## 5. Calculate the leftover amount

- There is an [operator][ref-core-num] for what is left over after a division, and it accepts fractions.

## 6. Calculate the value after exchange

- Work it out in steps, with a [variable][ref-guide-variables] for each one: the rate that includes the fee, the amount of money that you get, and the number of bills.
- The methods from the earlier tasks do most of the work.

[concept-basics]: https://exercism.org/tracks/wren/concepts/basics
[concept-numbers]: https://exercism.org/tracks/wren/concepts/numbers
[ref-core-num]: https://wren.io/modules/core/num.html
[ref-guide-variables]: https://wren.io/variables.html

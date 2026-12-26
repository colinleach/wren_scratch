# Hints

## General

- The [Booleans concept][concept-booleans] shows the three operators, and the order in which they are worked out.
- The Wren guide has a table of all the [operators][ref-guide-precedence].
- Every parameter is a boolean already, so there is nothing to compare it with.
- If a test received `null`, the method probably needs `return`, as the [Basics concept][concept-basics] explains.

## 1. Check if a fast attack can be made

- The answer is the [opposite][ref-core-bool] of the parameter.

## 2. Check if the group can be spied upon

- One person who is awake is enough, so think about which [operator][ref-guide-logical] needs only one `true`.
- An operator can be used several times in one expression.

## 3. Check if the prisoner can be signaled

- Two things must hold at the same time.
- "The archer is sleeping" is the opposite of a value that you have.

## 4. Check if the prisoner can be freed

- There are two separate ways to free the prisoner.
  Write an expression for each of them first, and give each one a name with a [variable][ref-guide-variables].
- Freeing the prisoner is possible if either way is.

[concept-basics]: https://exercism.org/tracks/wren/concepts/basics
[concept-booleans]: https://exercism.org/tracks/wren/concepts/booleans
[ref-core-bool]: https://wren.io/modules/core/bool.html
[ref-guide-logical]: https://wren.io/control-flow.html#logical-operators
[ref-guide-precedence]: https://wren.io/syntax.html#precedence-and-associativity
[ref-guide-variables]: https://wren.io/variables.html

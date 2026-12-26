# Hints

## General

- The Wren guide has pages about [classes][ref-guide-classes] and [variables][ref-guide-variables].
- The [Basics concept][concept-basics] shows how to write the body of a method, and how to call another method.
- If a test received `null`, look at where the [line breaks][ref-guide-blocks] are in the method, and whether it needs `return`.
- A message such as `Null does not implement '-(_)'.` often means that `return` is missing in another method, which this one calls.

## 1. Define the expected oven time in minutes

- A [getter][ref-guide-getters] has no parentheses, and its body can be as short as a single number.
- If you leave the braces on different lines, you need `return`.

## 2. Calculate the remaining oven time in minutes

- [Subtract][ref-core-num] the time already spent from the expected time.
- You can use the getter from task 1, rather than writing the same number again.

## 3. Calculate the preparation time in minutes

- Every layer takes the same time, so [multiply][ref-core-num].
- A [variable][ref-guide-variables] can say what the number 2 means, but you do not need one.

## 4. Calculate the total working time in minutes

- The total has two parts, which you [add][ref-core-num] together.
- You already have a method that works out one of the parts.
- A method can call another method of the [same class][ref-guide-implicit] by its name alone.

[concept-basics]: https://exercism.org/tracks/wren/concepts/basics
[ref-core-num]: https://wren.io/modules/core/num.html
[ref-guide-blocks]: https://wren.io/syntax.html#blocks
[ref-guide-classes]: https://wren.io/classes.html
[ref-guide-getters]: https://wren.io/classes.html#getters
[ref-guide-implicit]: https://wren.io/classes.html#implicit-this
[ref-guide-variables]: https://wren.io/variables.html

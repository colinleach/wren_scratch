# Hints

## General

- The [Operator Overloading concept][concept-operator-overloading] shows how to define operators.
- Inside the class, use the getters of the other amount, since you cannot see its fields.
- The check of the currencies is needed several times, so put it into a method of its own.
- The Wren guide has a section about [operators][ref-guide-operators].

## 1. Make an amount of money

- The [Classes concept][concept-classes] shows constructors, fields and getters.

## 2. Compare for equality

- The other value can be anything, so look at its [type][concept-type-checking] first.
- `!=` can use `==`, with `this` as its left side.

## 3. Compare by size

- Check the currencies first, and abort if they are different.
- `a > b` means the same as `b < a`.

## 4. Add and subtract

- Return a new object, and do not change the old ones.
- The operator with one operand has no parentheses after it in its definition.

## 5. Multiply and divide

- There can be only one `/` with a parameter, so it has to find out whether it was given a number.

[concept-classes]: https://exercism.org/tracks/wren/concepts/classes
[concept-operator-overloading]: https://exercism.org/tracks/wren/concepts/operator-overloading
[concept-type-checking]: https://exercism.org/tracks/wren/concepts/type-checking
[ref-guide-operators]: https://wren.io/classes.html#operators

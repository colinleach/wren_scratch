# Hints

## General

- The [Custom Sequences concept][concept-custom-sequences] shows what the two methods have to do.
- The Wren guide explains the [iterator protocol][ref-guide-protocol].
- If the tests never finish, something goes through a sequence without an end, or `iterate` never gives `false`.

## 1. Generate the Lucas numbers

- `iterate` gets `null` at the start.
- One number is not enough to work out the next one, so the iterator has to hold two.
- If the iterator holds the current number and the one after it, the first iterator holds 2 and 1.
- Do not keep the numbers in fields, since two loops would then share them.

## 2. Get the first numbers

- A static method can make an object of its own class.
- The class inherits all the methods of [sequences][ref-core-sequence].

## 3. Get the numbers up to a limit

- `where` does not work here, since it would go on looking for more numbers.
- A `for` loop can be left as soon as a number is too large.

## 4. Halve a number

- Here, the current number is enough as the iterator.
- There are two cases in which the sequence has ended: right at the start, or after some steps.
- `0` is not `false`, and does not end a loop, so check for it.
- Without its superclass, the class would have no `toList`.

[concept-custom-sequences]: https://exercism.org/tracks/wren/concepts/custom-sequences
[ref-core-sequence]: https://wren.io/modules/core/sequence.html
[ref-guide-protocol]: https://wren.io/control-flow.html#the-iterator-protocol

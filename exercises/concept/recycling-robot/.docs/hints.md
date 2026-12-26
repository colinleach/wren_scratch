# Hints

## General

- The [Type Checking concept][concept-type-checking] shows how to ask a value for its type.
- Check the type first, before you use anything that only some values have.

## 1. Check for a boolean

- An operator tells whether a value is an instance of a [class][ref-guide-values].
- Its result is already a boolean.

## 2. Check for a number

- The two special values are instances of `Num` as well.
- Numbers have [getters][ref-core-num] that recognize them.

## 3. Check for a string with a whole number

- There is a [method][ref-core-num] that turns a string into a number, but it accepts only strings.
- It gives `null` if the string is not a number.
- A number can tell whether it is whole.
- If a test receives `null` instead of `false`, compare with `null` explicitly.

## 4. Check for a list with items

- Strings and maps can be empty too, so asking for that is not enough.

## 5. Check for an electronic device

- The operator from task 1 also works with your own classes, and knows about subclasses.

## 6. Choose the right bin

- The class of a value can be the key of a [map][concept-maps].
- A washing machine has a class that you do not know, so your method from task 5 is better for devices.

[concept-maps]: https://exercism.org/tracks/wren/concepts/maps
[concept-type-checking]: https://exercism.org/tracks/wren/concepts/type-checking
[ref-core-num]: https://wren.io/modules/core/num.html
[ref-guide-values]: https://wren.io/values.html

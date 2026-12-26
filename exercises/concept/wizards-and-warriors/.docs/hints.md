# Hints

## General

- The [Inheritance concept][concept-inheritance] shows how one class is based on another.
- If a test finds "instance of Warrior", the class does not inherit from `Character` yet.
  The same goes if the test "a warrior is a character" fails: look at the first line of the class.
- The Wren guide has a section about [inheritance][ref-guide-inheritance].

## 1. Describe a character

- Let `toString` use the getters `name` and `kind`, so that it works for the other classes too.

## 2. Create a warrior

- The superclass goes between the name of the class and the opening brace.
- The constructor passes the name on to the [superclass][ref-guide-super].
- Only what is different has to be written in the subclass.

## 3. Create a wizard

- The wizard needs a field that tells whether a spell is ready.
- Set the field in the constructor, after the call of the superclass.

## 4. Calculate the damage

- The target knows whether it is vulnerable, whatever its class is.

## 5. Create an archmage

- In a method that overrides another one, [`super`][ref-guide-super] calls the original.
- For a getter, `super` has no parentheses.

[concept-inheritance]: https://exercism.org/tracks/wren/concepts/inheritance
[ref-guide-inheritance]: https://wren.io/classes.html#inheritance
[ref-guide-super]: https://wren.io/classes.html#super

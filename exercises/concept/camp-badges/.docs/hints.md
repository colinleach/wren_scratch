# Hints

## General

- The [Static Fields concept][concept-static-fields] shows how to keep a value for the whole class.
- For each value, decide whether it belongs to one badge or to all of them.
  That tells you how many underscores its name needs.
- The Wren guide has a section about [static fields][ref-guide-static].

## 1. Open the badge desk

- Both the count and the name of the camp are the same for all the badges.
- Static methods can use static fields, but not normal ones.

## 2. Hand out a badge

- The constructor can change a static field as well as set normal ones.
- The number of a badge must not change when the next one is made, so keep it in a [field][ref-guide-fields] of the badge.

## 3. Reveal the camp

- If the badge kept the name of the camp itself, it would not notice a change.

## 4. Find the newest badge

- Which number does the newest badge have?

[concept-static-fields]: https://exercism.org/tracks/wren/concepts/static-fields
[ref-guide-fields]: https://wren.io/classes.html#fields
[ref-guide-static]: https://wren.io/classes.html#static-fields

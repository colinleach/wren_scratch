# Hints

## General

- The [Maps concept][concept-maps] shows how to make a map, change it, and go through it.
- The Wren documentation has all the methods of [maps][ref-core-map].

## 1. Store the units of measurement

- Write the whole table as one map.
- If it takes up several lines, the getter needs `return`, with the first brace of the map on the same line.

## 2. Create a new bill

- An empty map is written with two braces, and they go *inside* the braces of the method.

## 3. Add an item to the bill

- First check whether the unit is one of the [keys][ref-core-map] of your map from task 1.
- An item that is not on the bill yet gives `null`, which cannot be added to.
  The [Null concept][concept-null] shows how to use another value in its place.

## 4. Remove an item from the bill

- Deal with the cases that return `false` first, before you change anything.
- Work out the new quantity, and keep it in a variable.
- There is a [method][ref-guide-removing] that removes an entry by its key.

## 5. Look up a quantity

- One expression is enough: look up the item, and say what to use if it is missing.
- You may find that your method from task 3 can use this one.

## 6. Find the large items

- A `for` loop over a map gives entries, which have a [key and a value][ref-guide-iterating].
- Collect the names in a list, which is empty at first.

[concept-maps]: https://exercism.org/tracks/wren/concepts/maps
[concept-null]: https://exercism.org/tracks/wren/concepts/null
[ref-core-map]: https://wren.io/modules/core/map.html
[ref-guide-iterating]: https://wren.io/maps.html#iterating-over-the-contents
[ref-guide-removing]: https://wren.io/maps.html#removing-entries

# Hints

## General

- The [Lists concept][concept-lists] shows how to find, change, add and remove items.
- The Wren documentation has all the methods of [lists][ref-core-list].
- The methods that change a list do not return it, so return it yourself.

## 1. Retrieve a card from a stack

- The first card is at position 0, like the first [index][ref-guide-access] of a list.

## 2. Exchange a card in the stack

- An item can be replaced by [assigning][ref-guide-access] a new value to it.

## 3. Insert a card at the top of the stack

- The top of the stack is the end of the list.
- There is a [method][ref-core-list] that adds an item there.

## 4. Remove a card from the stack

- One method removes an item by its value, and another by its [index][ref-guide-removing].

## 5. Remove the top card from the stack

- This is a special case of task 4.
- The last item has an index that is the same for every list.

## 6. Insert a card at the bottom of the stack

- The method for this needs to know the [index][ref-guide-adding] of the new item.

## 7. Remove a card from the bottom of the stack

- This is another special case of task 4.

## 8. Check the size of the stack

- A list knows how many items it has.
- A comparison is already `true` or `false`.

[concept-lists]: https://exercism.org/tracks/wren/concepts/lists
[ref-core-list]: https://wren.io/modules/core/list.html
[ref-guide-access]: https://wren.io/lists.html#accessing-elements
[ref-guide-adding]: https://wren.io/lists.html#adding-elements
[ref-guide-removing]: https://wren.io/lists.html#removing-elements

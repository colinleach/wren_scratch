# Hints

## General

- The [Loops concept][concept-loops] shows both kinds of loop.
- The Wren guide has a page about [control flow][ref-guide-control].

## 1. Determine the total number of birds

- Declare a variable for the total before a [`for` loop][ref-guide-for], and add to it inside.

## 2. Calculate the number of birds in a week

- Work out the position of the first day of the week: it is 0 for week 1, and 7 for week 2.
- A range in the brackets, as in the [Ranges concept][concept-ranges], takes one week out of the list.
- Your method from task 1 adds up the numbers of any list.

## 3. Check for a day without birds

- As soon as you find such a day, you know the answer, and can leave the method.
- You only know that there is none when the loop is over.
- Lists also have the method `contains`, which does this without a loop of your own.
  That is fine too, but leaving a loop early is worth practising.

## 4. Fix a counting mistake

- To change an item, you need its position, so loop over the positions.
- The first day is at position 0, the third at position 2, so which positions are changed?
- The remainder of a division by 2, from the [Numbers concept][concept-numbers], can tell.
  A [`while` loop][ref-guide-while] that takes steps of 2 works too.

## 5. Find out how long it took to reach a goal

- You need two variables, one for the days and one for the total.
- A loop can end for two reasons here: the goal has been reached, or there are no days left.
- After the loop, find out which of them it was.

[concept-loops]: https://exercism.org/tracks/wren/concepts/loops
[concept-numbers]: https://exercism.org/tracks/wren/concepts/numbers
[concept-ranges]: https://exercism.org/tracks/wren/concepts/ranges
[ref-guide-control]: https://wren.io/control-flow.html
[ref-guide-for]: https://wren.io/control-flow.html#for-statements
[ref-guide-while]: https://wren.io/control-flow.html#while-statements

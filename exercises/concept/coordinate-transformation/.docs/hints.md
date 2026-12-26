# Hints

## General

- The [Closures concept][concept-closures] shows methods that return a function.
- The functions here take two arguments, and return a list of two numbers.
- The Wren guide has a section about [closures][ref-guide-closures].

## 1. Translate the coordinates

- The method returns a function that is made with `Fn.new`.
- The new function has its own parameters, and can also use those of the method.

## 2. Scale the coordinates

- This is almost the same as task 1.

## 3. Combine two transformations

- The new function calls the two functions that it remembers.
- The first one returns a list, but the second one takes two separate arguments.
- A function on more than one line needs `return`, as the [Functions concept][concept-functions] explains.

## 4. Remember the last result

- The method needs some variables outside the new function: for the last arguments, and for the last result.
- Before the first call, there is nothing to remember, so what could their first value be?
- Call the transformation only if one of the arguments is different, and then update all the variables.

## 5. Move a pen

- The function has to change what it remembers.
- The parameters of a method are variables, so a closure can assign to them too.

[concept-closures]: https://exercism.org/tracks/wren/concepts/closures
[concept-functions]: https://exercism.org/tracks/wren/concepts/functions
[ref-guide-closures]: https://wren.io/functions.html#closures

# About

Random numbers come from the class [`Random`][ref-module-random].
It is not one of the core classes, which are always there, but part of an *optional module*, so a file that uses it must import it first:

```wren
import "random" for Random

var Dice = Random.new()
Dice.int(1, 7) >= 1 // => true
```

The [Modules concept][concept-modules] explains `import`.
Without it, the name is unknown:

```wren-ignore
Random.new() // Error: Variable is used but not defined.
```

## One generator for the whole file

`Random.new()` makes a *generator*, an object that gives one random value after another.
Make it once, at the top level of the file, and give it a name that starts with a capital letter, so that methods can use it:

```wren
class Game {
  static roll() { Dice.int(1, 7) }
  static rollTwice() { roll() + roll() }
}

Game.rollTwice() <= 12 // => true
```

This matters more in Wren than in other languages.
A new generator gets its starting point from the current time, in whole seconds.
So generators that are made within the same second all give the same numbers:

```wren-ignore
System.print(Random.new().int(1000))
System.print(Random.new().int(1000)) // the same number again
```

## Whole numbers

```wren-ignore
Dice.int(10)    // from 0 to 9
Dice.int(1, 7)  // from 1 to 6
```

The end is never included, as in a range with three dots.
`int()`, with no argument, gives a whole number of up to 32 bits.

## Numbers with a fraction

```wren-ignore
Dice.float()      // from 0 to just below 1
Dice.float(5)     // from 0 to just below 5
Dice.float(2, 5)  // from 2 to just below 5
```

To get a number with one decimal, take a whole number and divide it: `Dice.int(20, 51) / 10` gives 2.0, 2.1 and so on up to 5.0.
This gives every result the same chance.
Rounding the result of `float` gives the two ends only half the chance of the others.

Comparing `float()` with a number gives an event with a certain chance: `Dice.float() < 0.3` is `true` in about 30 percent of the cases.

## Choosing and shuffling

`sample(list)` picks one item, and `sample(list, n)` gives a list of `n` items.
They come from different positions, so nothing is picked twice, unless it is in the list twice:

```wren
var hand = Dice.sample(["ace", "king", "queen"], 2)
hand.count // => 2
```

Asking for more items than there are is an error, and so is asking for one from an empty list:

```wren
Dice.sample([1, 2], 3) // Error: Not enough elements to sample.
```

`sample` is meant for lists.
For a range or a string, use `toList` first.

`shuffle` changes the list itself, and gives `null`:

```wren
var cards = [1, 2, 3, 4]
var shuffled = cards.toList
Dice.shuffle(shuffled) // => null
shuffled.count // => 4
cards // => [1, 2, 3, 4]
```

## The same numbers again

The numbers are not truly random, but calculated, so they are called [*pseudorandom*][wiki-pseudorandom].
The starting point of the calculation is the *seed*, a number that can be given to `Random.new`.
Two generators with the same seed give the same numbers:

```wren
var first = Random.new(42)
var second = Random.new(42)
first.int(1000) == second.int(1000) // => true
```

This helps to test a program, or to repeat a game.

Pseudorandom numbers are good enough for games and simulations, but not for passwords or anything else that must be secret.

## Testing random results

A test cannot expect a certain value.
What it can do is call the method many times, and check that all the results are within the limits, and that they are not all the same.
The tests of the exercise do just that.

[concept-modules]: https://exercism.org/tracks/wren/concepts/modules
[ref-module-random]: https://wren.io/modules/random/random.html
[wiki-pseudorandom]: https://en.wikipedia.org/wiki/Pseudorandom_number_generator

# Introduction

## Randomness

Random numbers come from the class `Random`.
It is not one of the classes that are always there, so a file that uses it must *import* it first, from the *module* called `random`:

```wren
import "random" for Random

var Dice = Random.new()
Dice.int(1, 7) >= 1 // => true
```

`Random.new()` makes a *generator*, an object that you can ask for one random value after another.

### One generator for the whole file

Make the generator once, at the top of the file, outside the class.
Its name must start with a **capital letter**, as with `Dice` above, so that methods can use it:

```wren
class Game {
  static roll() { Dice.int(1, 7) }
  static rollTwice() { roll() + roll() }
}

Game.rollTwice() <= 12 // => true
```

With the name `dice`, Wren would look for a method called `dice`, and the error would be `Game metaclass does not implement 'dice'.`

Do not write `Random.new()` inside a method.
A new generator starts from the current time in seconds, so generators that are made within the same second all give the same numbers.

### What a generator can do

These are the most useful calls, for the generator `Dice`:

| Call                     | Result                                                                 |
| ------------------------ | ---------------------------------------------------------------------- |
| `Dice.int(end)`          | a whole number from 0 up to, but not including, `end`                  |
| `Dice.int(start, end)`   | a whole number from `start` up to, but not including, `end`            |
| `Dice.float()`           | a number with a fraction, from 0 up to, but not including, 1           |
| `Dice.float(start, end)` | a number with a fraction, from `start` up to, but not including, `end` |
| `Dice.sample(list)`      | an item of the list                                                    |
| `Dice.sample(list, n)`   | a list of `n` items from different positions in the list               |
| `Dice.shuffle(list)`     | nothing, but the list is now in a random order                         |

The `end` is never included, so a dice needs `int(1, 7)`.

`sample` leaves the list as it is, but `shuffle` changes it.
To keep the old order as well, shuffle a copy, which `toList` makes:

```wren
var cards = [1, 2, 3, 4]
var shuffled = cards.toList
Dice.shuffle(shuffled)
shuffled.count // => 4
cards // => [1, 2, 3, 4]
```

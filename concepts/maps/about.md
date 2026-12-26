# About

A [*map*][ref-guide-maps] stores values, each under a *key*, and finds the value for a key at once, however large it is.
Its class is [`Map`][ref-core-map].
Other languages call it a dictionary, a hash or an associative array.

It is written with braces, a colon between each key and its value, and commas between the *entries*:

```wren
var prices = {"apple": 3, "pear": 4}
prices["apple"] // => 3
prices.count // => 2
prices.isEmpty // => false
```

A statement cannot start with a map, since a brace at its start opens a block.

The quotes around a key that is a string are needed.
Without them, `{apple: 3}` would use the value of a variable called `apple` as the key, unlike in JavaScript.

## Which values can be keys

A key can be a number, a string, a boolean, `null`, a class, or a range, which needs parentheses.
Lists, maps and objects of your own classes cannot be keys:

```wren
var visits = {1: "one", (1..5): "a few"}
visits[1] // => one
visits[1..5] // => a few
visits[[1, 2]] // Error: Key must be a value type.
```

If you need a pair of numbers as the key, turn it into a string, such as `"%(x),%(y)"`.

The values can be anything, also lists and other maps.

## Missing keys

A key that is not in the map gives `null`, not an error:

```wren
prices["plum"] // => null
prices["plum"] || 0 // => 0
```

`containsKey` tells whether the key is there.
This is the only way to tell a missing key from one whose value is `null`:

```wren
prices.containsKey("pear") // => true
prices.containsKey("plum") // => false
```

A key of the wrong type is simply not there, so `prices[1]` and `prices["1"]` are different.

## Changing a map

| Expression         | Effect                                         | Result                             |
| ------------------ | ---------------------------------------------- | ---------------------------------- |
| `map[key] = value` | adds an entry, or replaces the value           | the value                          |
| `map.remove(key)`  | removes the entry, if there is one             | the value that was there, or `null` |
| `map.clear()`      | removes all the entries                        | `null`                             |

```wren
var stock = {}
stock["tea"] = 5
stock["tea"] = 8
stock // => {tea: 8}
stock.remove("tea") // => 8
stock.remove("milk") // => null
stock // => {}
```

A very common pattern is to count things, or to add to an old value, starting from nothing:

```wren
class Text {
  static count(text, letter) {
    var counts = {}
    for (c in text) {
      counts[c] = (counts[c] || 0) + 1
    }
    return counts[letter] || 0
  }
}

Text.count("banana", "a") // => 3
Text.count("banana", "z") // => 0
```

There is no method to merge two maps: use a loop.

## Going through a map

A `for` loop gives the entries, each with the getters `key` and `value`:

```wren
var total = 0
for (entry in {"apple": 3, "pear": 4}) {
  total = total + entry.value
}
total // => 7
```

[`keys` and `values`][ref-guide-iterating] give only the keys or only the values.
They are sequences, not lists, so use `toList` to get a list:

```wren
var fruit = {"apple": 3}
fruit.keys.toList // => [apple]
fruit.values.toList // => [3]
prices.values.contains(4) // => true
```

### The order

The entries come in no particular order.
It is not the order in which they were added, as in Python and JavaScript, and it can change when the map grows.
If the order matters, keep the keys in a list as well, or sort them.

Do not add or remove entries while a loop goes through the map.
Collect the keys in a list first, and make the changes afterwards.

## Equality and sharing

As with lists, assigning a map to another variable does not copy it, and `==` tells whether two values are the same map:

```wren
var one = {}
var other = {}
one == other // => false
```

The tests of the exercises compare the entries.

## A map in place of conditions

A map can replace a long series of `if`, when each case only gives another value:

```wren
class Traffic {
  static action(light) {
    var actions = {"red": "stop", "yellow": "slow down", "green": "go"}
    return actions[light] || "look around"
  }
}

Traffic.action("green") // => go
Traffic.action("blue") // => look around
```

[ref-core-map]: https://wren.io/modules/core/map.html
[ref-guide-iterating]: https://wren.io/maps.html#iterating-over-the-contents
[ref-guide-maps]: https://wren.io/maps.html

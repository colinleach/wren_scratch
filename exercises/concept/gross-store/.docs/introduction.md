# Introduction

## Maps

A *map* stores values, each under a *key*.
Other languages call it a dictionary or a hash.

It is written with braces, a colon between each key and its value, and commas between the *entries*:

```wren
var prices = {"apple": 3, "pear": 4}
prices["apple"] // => 3
prices.count // => 2
```

`{}` is an empty map.

A longer map can have each entry on a line of its own.
The first brace must be on the same line as `return`:

```wren
class Animals {
  static legs {
    return {
      "ant": 6,
      "cat": 4,
      "hen": 2
    }
  }
}

Animals.legs["ant"] // => 6
```

Keys are usually strings or numbers.
They cannot be lists or other maps.
The values can be anything.

### Missing keys

A key that is not in the map gives `null`, not an error:

```wren
prices["plum"] // => null
```

`||` can put another value in its place, and `containsKey` tells whether the key is there:

```wren
prices["plum"] || 0 // => 0
prices.containsKey("pear") // => true
prices.containsKey("plum") // => false
```

### Changing a map

An assignment adds an entry, or replaces the value if the key is there already.
`remove` takes out the entry with a key:

```wren
var stock = {}
stock["tea"] = 5
stock["tea"] = 8
stock // => {tea: 8}
stock.remove("tea")
stock // => {}
```

To change a value that depends on the old one, read it first:

```wren
class Votes {
  static add(votes, name) {
    var old = votes[name] || 0
    votes[name] = old + 1
    return votes
  }
}

Votes.add({}, "Ana") // => {Ana: 1}
Votes.add({"Ana": 1}, "Ana") // => {Ana: 2}
```

### Going through a map

A `for` loop gives the entries, each with the getters `key` and `value`:

```wren
var total = 0
for (entry in {"apple": 3, "pear": 4}) {
  total = total + entry.value
}
total // => 7
```

The entries come in no particular order, so do not rely on one, even if it looks right in a small example.

The getters `keys` and `values` of the map give only the keys or only the values, for use in a loop, or as a list with `toList`:

```wren
var fruit = {"apple": 3}
fruit.keys.toList // => [apple]
fruit.values.toList // => [3]
```

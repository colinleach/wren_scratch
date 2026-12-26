# Introduction

## Sequences

Lists, ranges, strings and maps have something in common: a `for` loop can go through them.
They are all *sequences*, and share a set of methods.
Many of these take a block argument, and call it for each item, so that you do not have to write the loop.

### Changing every item

`map` calls a function on each item, and gives the results:

```wren
[1, 2, 3].map {|n| n * 10 }.toList // => [10, 20, 30]
```

(This method has nothing to do with the class `Map`.)

### Choosing items

`where` keeps the items for which the function gives `true`:

```wren
(1..10).where {|n| n % 3 == 0 }.toList // => [3, 6, 9]
```

`take(n)` gives the first `n` items, and `skip(n)` everything after them:

```wren
"abcdef".take(2).toList // => [a, b]
[5, 6, 7].skip(1).toList // => [6, 7]
```

### A list at the end

These four methods do not give a list, but another sequence, which works out its items only when they are needed.
Such a sequence is *lazy*.
It has no index in brackets, and is not equal to any list:

```wren
[1, 2, 3].map {|n| n * 10 } // => instance of MapSequence
```

So put `toList` at the end when you need a list.

### Questions about all the items

These methods give an answer at once:

| Method     | Result                                                 |
| ---------- | ------------------------------------------------------ |
| `any`      | whether the function gives `true` for at least one item |
| `all`      | whether the function gives `true` for every item       |
| `count`    | for how many items the function gives `true`           |

```wren
var ages = [12, 35, 8]
ages.any {|age| age < 10 } // => true
ages.all {|age| age < 10 } // => false
ages.count {|age| age > 10 } // => 2
```

### Joining

`join` makes a string from the items, with a separator between them:

```wren
(1..4).join(" + ") // => 1 + 2 + 3 + 4
```

### Chains

One method can follow another.
A new line can start with the dot, which makes a long chain easier to read:

```wren
var words = ["apple", "fig", "banana", "kiwi"]
var result = words
  .where {|word| word.count > 3 }
  .map {|word| word[0] }
  .join("")
result // => abk
```

### Only for its effect

`each` calls a function on each item, and ignores the results:

```wren
["one", "two"].each {|word| System.print(word) }
// => one
// => two
```

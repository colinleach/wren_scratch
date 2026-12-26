# About

[`null`][ref-guide-null] is the value that stands for "nothing here".
It is the only object of the class [`Null`][ref-core-null].

## Where null comes from

- A variable that gets no first value is `null`.
- A method whose body is on several lines gives `null` if it ends without `return`.
- Some methods of Wren return `null` when they have no better answer.
  For example, `Num.fromString` turns text into a number, if it can.

```wren
class Clock {
  static tick() {
    var seconds = 1
  }
}

var alarm
alarm // => null
Clock.tick() // => null
Num.fromString("12") // => 12
Num.fromString("twelve") // => null
```

## Errors with null

`null` can go into a string, and be compared with `==`, but it has no other methods to speak of:

```wren
var nickname = null
"Hello, %(nickname)!" // => Hello, null!
nickname.count // Error: Null does not implement 'count'.
```

A message like this shows where the `null` was used, not where it came from, which may be much earlier.

`1 + null` gives another message, since the method `+` belongs to the number:

```wren
1 + null // Error: Right operand must be a number.
```

## Checking for null

`==` and `!=` tell whether a value is `null`.
Checking it first and returning early keeps the rest of the method simple:

```wren
class Pet {
  static greet(name) {
    if (name == null) return "Hello, you!"
    return "Hello, %(name)!"
  }
}

Pet.greet("Rex") // => Hello, Rex!
Pet.greet(null) // => Hello, you!
```

`null` is equal only to itself:

```wren
null == false // => false
null == 0 // => false
```

## What counts as true

A condition can be any value, not only a boolean.
`false` and `null` count as [false][ref-guide-truth], and **everything else counts as true**.
This is different from JavaScript and Python, where `0` and an empty string count as false:

```wren
null ? "yes" : "no" // => no
0 ? "yes" : "no" // => yes
"" ? "yes" : "no" // => yes
```

So `if (name)` means "if there is a name", as long as `name` is never `false`.
If it can be, compare it with `null` instead.

`!` always gives a boolean:

```wren
!null // => true
!0 // => false
```

## A value in place of null

`&&` and `||` give one of their two sides, not always a boolean:

- `a || b` is `a` if that counts as true, and otherwise `b`;
- `a && b` is `a` if that counts as false, and otherwise `b`.

`||` is a short way to replace `null` with something else:

```wren
null || "unknown" // => unknown
"Rex" || "unknown" // => Rex
0 || 5 // => 0
null || null || "Bella" // => Bella
```

`&&` can protect a call that would fail for `null`:

```wren
var title = null
title && title.count // => null
```

`||` also replaces `false`, which goes wrong when `false` is a real answer:

```wren
var wantsNews = false
wantsNews || true // => true
wantsNews == null ? true : wantsNews // => false
```

Wren has no `??` or `?.`, which do these things in JavaScript and Kotlin.

## When to use null

`null` suits a value that may be missing for a good reason, such as a middle name.
For something that has gone wrong, an error is better, because it cannot be overlooked.
The [Errors concept][concept-errors] shows how to raise one.

[concept-errors]: https://exercism.org/tracks/wren/concepts/errors
[ref-core-null]: https://wren.io/modules/core/null.html
[ref-guide-null]: https://wren.io/values.html#null
[ref-guide-truth]: https://wren.io/control-flow.html#truth

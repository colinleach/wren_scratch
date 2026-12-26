# Introduction

## Code Points

Wren has no separate type for a character: it is just a string of length 1.
Behind each character there is a number, its *code point*, which comes from the worldwide standard called *Unicode*.

### From characters to code points

The getter `codePoints` of a string gives the numbers, in order.
An index picks one of them, and `toList` makes a list of them all:

```wren
"A".codePoints[0] // => 65
"é".codePoints[0] // => 233
"Wren".codePoints.toList // => [87, 114, 101, 110]
```

### And back again

`String.fromCodePoint` turns a code point into a string of one character:

```wren
String.fromCodePoint(65) // => A
String.fromCodePoint(233) // => é
```

### Comparing characters

Strings cannot be compared with `<`, but numbers can.
The letters `a` to `z` have code points that follow each other, and so have `A` to `Z`, and the digits `0` to `9`:

```wren
class Letters {
  static code(char) { char.codePoints[0] }

  static isFirstHalf(char) { code(char) >= code("a") && code(char) <= code("m") }
}

Letters.isFirstHalf("f") // => true
Letters.isFirstHalf("t") // => false
Letters.isFirstHalf("F") // => false
```

There is no need to know the numbers by heart: `code("a")` is easier to read than `97`.

### Changing characters

Adding to a code point gives another character:

```wren
String.fromCodePoint("a".codePoints[0] + 2) // => c
```

For English letters, each capital letter comes 32 places before its small letter:

```wren
"A".codePoints[0] // => 65
"a".codePoints[0] // => 97
```

Wren has no method to change a letter from one case to the other, so this distance is useful.

### Going through a string

A `for` loop over a string gives its characters, whatever they are:

```wren
var result = ""
for (char in "año") {
  result = result + char + "."
}
result // => a.ñ.o.
```

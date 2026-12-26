# About

Wren has no separate type for a character: it is just a string of length 1.
Behind each character there is a number, its [*code point*][wiki-code-point], which comes from the worldwide standard called [*Unicode*][wiki-unicode].

## Between characters and code points

The getter [`codePoints`][ref-core-codepoints] of a string gives the numbers, and `String.fromCodePoint` goes the other way:

```wren
"A".codePoints[0] // => 65
"é".codePoints[0] // => 233
"Wren".codePoints.toList // => [87, 114, 101, 110]
String.fromCodePoint(233) // => é
```

`codePoints` gives a sequence, not a list, so use `toList` for a list.

In a string, `\u` and four hexadecimal digits stand for the character with that code point, and `\U` and eight digits do so for larger numbers:

```wren
"\u00e9" // => é
"\U0001f426" // => 🐦
```

## Comparing characters

Strings cannot be compared with `<`, but numbers can.
The letters `a` to `z` have code points that follow each other, and so have `A` to `Z`, and the digits `0` to `9`:

```wren
class Letters {
  static code(char) { char.codePoints[0] }

  static isFirstHalf(char) { code(char) >= code("a") && code(char) <= code("m") }
}

Letters.isFirstHalf("f") // => true
Letters.isFirstHalf("F") // => false
```

Letters with accents lie outside these ranges: `é` comes long after `z`.

## Changing characters

For English letters, each capital letter comes 32 places before its small letter.
This makes up for the methods that Wren does not have:

```wren
class Case {
  static upper(text) {
    var result = ""
    for (point in text.codePoints) {
      if (point >= 97 && point <= 122) point = point - 32
      result = result + String.fromCodePoint(point)
    }
    return result
  }
}

Case.upper("Wren 0.4") // => WREN 0.4
Case.upper("café") // => CAFé
```

The `é` stays as it is.
Changing the case of every language correctly takes large tables, which Wren leaves out to stay small.

## Bytes

In memory, a string is stored as [UTF-8][wiki-utf8], in which a character takes from one to four *bytes*, which are numbers from 0 to 255.
The characters of plain English text, called *ASCII*, take one byte each, and their byte is their code point.
All others take more:

| Character | Code point | Bytes                |
| --------- | ---------- | -------------------- |
| `a`       | 97         | 97                   |
| `é`       | 233        | 195, 169             |
| `€`       | 8364       | 226, 130, 172        |
| `🐦`      | 128038     | 240, 159, 144, 166   |

The getter `bytes` gives them:

```wren
"é".bytes.toList // => [195, 169]
```

## Positions in a string

`count` counts code points, but the **positions** in brackets, and those from `indexOf`, count bytes:

```wren
var text = "é is e"
text.count // => 6
text.bytes.count // => 7
text.indexOf("i") // => 3
text[3] // => i
```

This makes finding a position fast, but it has traps for text that is not ASCII:

- A position in the middle of a character gives a string with a broken character.
- `text[0...n]` is not always the first `n` characters.
- `text[text.count - 1]` is not always the last one.
- `text.codePoints[i]` counts bytes too, and gives `-1` in the middle of a character.

Positions from `indexOf` are always safe to use in a range.
To work with positions of characters, make a list first:

```wren
var characters = text.toList
characters[1..3].join() // =>  is
characters[-1] // => e
```

A `for` loop over a string is safe too, since it gives whole characters.

## More than one code point

What looks like one character can be made of several code points.
`é` can also be written as `e` followed by an accent of its own, and many emojis are combinations.
Wren compares and counts the code points, not what the reader sees:

```wren
"e\u0301".count // => 2
"e\u0301" == "\u00e9" // => false
```

[ref-core-codepoints]: https://wren.io/modules/core/string.html#codepoints
[wiki-code-point]: https://en.wikipedia.org/wiki/Code_point
[wiki-unicode]: https://en.wikipedia.org/wiki/Unicode
[wiki-utf8]: https://en.wikipedia.org/wiki/UTF-8

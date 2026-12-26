# About

A computer stores a number as a row of *bits*, each of which is 0 or 1.
In this [*binary*][wiki-binary] form, the positions stand for 1, 2, 4, 8 and so on, from right to left.
The *bitwise operators* work on each bit separately.

They are used for data that is packed tightly, for sets of flags, for colors, and in cryptography and compression.

## Hexadecimal numbers

Wren has no way to write a number in binary, and [`Num`][ref-core-num] has no method to show one that way.
[*Hexadecimal*][wiki-hexadecimal] numbers are the next best thing.
They start with `0x`, and each digit stands for exactly four bits:

| Digit | Bits   | Digit | Bits   | Digit | Bits   | Digit | Bits   |
| ----- | ------ | ----- | ------ | ----- | ------ | ----- | ------ |
| `0`   | `0000` | `4`   | `0100` | `8`   | `1000` | `c`   | `1100` |
| `1`   | `0001` | `5`   | `0101` | `9`   | `1001` | `d`   | `1101` |
| `2`   | `0010` | `6`   | `0110` | `a`   | `1010` | `e`   | `1110` |
| `3`   | `0011` | `7`   | `0111` | `b`   | `1011` | `f`   | `1111` |

The digits may be in upper case, but the `x` may not.
Wren always shows a number in base ten:

```wren
0xa6 // => 166
0xA6 // => 166
```

## The operators

| Operator | Name         | Result                                |
| -------- | ------------ | ------------------------------------- |
| `&`      | and          | 1 where both bits are 1               |
| `\|`     | or           | 1 where at least one of them is 1     |
| `^`      | exclusive or | 1 where exactly one of them is 1      |
| `~`      | not          | every bit turned over                 |
| `<<`     | shift left   | the bits moved to the left            |
| `>>`     | shift right  | the bits moved to the right           |

With 12, which is `1100`, and 10, which is `1010`:

```wren
12 & 10 // => 8
12 | 10 // => 14
12 ^ 10 // => 6
```

Shifting to the left by one place doubles a number, and shifting to the right halves it, and loses the remainder:

```wren
5 << 2 // => 20
21 >> 2 // => 5
```

`&` and `|` are not the same as `&&` and `||`, which are for `true` and `false`, as the [Booleans concept][concept-booleans] shows.
A boolean has no bitwise operators:

```wren
true & false // Error: Bool does not implement '&(_)'.
```

## Masks

A number that is used to choose bits is called a [*mask*][wiki-mask].

| Task                                     | Expression      |
| ---------------------------------------- | --------------- |
| set the bits that are 1 in the mask      | `n \| mask`     |
| flip them                                | `n ^ mask`      |
| clear them                               | `n & ~mask`     |
| keep them, and clear all the others      | `n & mask`      |
| make a mask with a 1 only at position 3  | `1 << 3`        |

Positions are counted from 0, starting on the right.

```wren
var mask = 1 << 3 // => 8
var flags = 5 | mask // => 13
flags & ~mask // => 5
```

## 32 bits without a sign

A `Num` can have a fractional part, and can be negative.
The bitwise operators first turn it into a whole number of 32 bits, without a sign:

```wren
3.9 | 0 // => 3
-1 | 0 // => 4294967295
~0 // => 4294967295
```

So no result is ever negative.
In JavaScript, which also uses 32 bits, `~0` is `-1`.

Bits beyond the 32 are lost:

```wren
0xffffffff << 4 // => 4294967280
```

Do not shift by 32 places or more: the result is not what you would expect.

## Order of operations

From first to last: `~`, then `*` and `/`, then `+` and `-`, then the shifts, then `&`, `^` and `|`, and then the [comparisons][ref-guide-precedence], such as `==`, which the [Conditionals concept][concept-conditionals] covers:

```wren
1 + 2 << 1 // => 6
6 & 3 | 8 // => 10
6 & 3 == 2 // => true
```

In C, Java and JavaScript, `==` comes before `&`, so the last example would need parentheses.
Parentheses make any mixture of these operators easier to read.

[concept-booleans]: https://exercism.org/tracks/wren/concepts/booleans
[concept-conditionals]: https://exercism.org/tracks/wren/concepts/conditionals
[ref-core-num]: https://wren.io/modules/core/num.html
[ref-guide-precedence]: https://wren.io/syntax.html#precedence-and-associativity
[wiki-binary]: https://en.wikipedia.org/wiki/Binary_number
[wiki-hexadecimal]: https://en.wikipedia.org/wiki/Hexadecimal
[wiki-mask]: https://en.wikipedia.org/wiki/Mask_(computing)

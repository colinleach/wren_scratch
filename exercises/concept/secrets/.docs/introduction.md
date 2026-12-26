# Introduction

## Bitwise Operations

A computer stores a number as a row of *bits*, each of which is 0 or 1.
In this *binary* form, the positions stand for 1, 2, 4, 8 and so on, from right to left.
So 6, which is 4 + 2, is `110` in binary.

The *bitwise operators* work on each bit separately.

### Hexadecimal numbers

Wren has no way to write a number in binary.
The next best thing is *hexadecimal*, which starts with `0x` and has 16 digits: `0` to `9`, then `a` to `f` for 10 to 15.
Each digit stands for exactly four bits:

| Digit | Bits   | Digit | Bits   | Digit | Bits   | Digit | Bits   |
| ----- | ------ | ----- | ------ | ----- | ------ | ----- | ------ |
| `0`   | `0000` | `4`   | `0100` | `8`   | `1000` | `c`   | `1100` |
| `1`   | `0001` | `5`   | `0101` | `9`   | `1001` | `d`   | `1101` |
| `2`   | `0010` | `6`   | `0110` | `a`   | `1010` | `e`   | `1110` |
| `3`   | `0011` | `7`   | `0111` | `b`   | `1011` | `f`   | `1111` |

So `0xa6` has the bits `1010 0110`.
Wren always shows a number in base ten:

```wren
0xa6 // => 166
```

### Shifting

`<<` moves all the bits to the left, and `>>` moves them to the right.
The number after the operator says how many places:

```wren
5 << 2 // => 20
20 >> 2 // => 5
21 >> 2 // => 5
```

In binary, `101` becomes `10100`, and back again.
Bits that are pushed out on the right are lost, as in the last example.

### Combining

Three operators combine two numbers, bit by bit:

| Operator | Name         | A bit of the result is 1 if     |
| -------- | ------------ | ------------------------------- |
| `&`      | and          | both bits are 1                 |
| `\|`     | or           | at least one of the bits is 1   |
| `^`      | exclusive or | exactly one of the bits is 1    |

With 12, which is `1100`, and 10, which is `1010`:

```wren
12 & 10 // => 8
12 | 10 // => 14
12 ^ 10 // => 6
```

The results are `1000`, `1110` and `0110`.

### Turning bits over

`~` goes in front of a number, and turns over every bit: each 0 becomes 1, and each 1 becomes 0.
Wren uses 32 bits for this, so the result is usually very large:

```wren
~0 // => 4294967295
```

Combining it with `&` keeps only the bits that you want:

```wren
~5 & 0xff // => 250
```

A number that is used to choose bits, such as `0xff` here, is called a *mask*.

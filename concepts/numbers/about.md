# About

Wren has one type of [number][ref-guide-numbers], the class [`Num`][ref-core-num].
It is used for whole numbers and for numbers with a fractional part.
There is nothing to convert, and no other type to choose:

```wren
3 + 0.5 // => 3.5
2 * 1.5 // => 3
```

## Writing numbers

```wren
-42 // => -42
3.75 // => 3.75
1.5e3 // => 1500
0xff // => 255
```

`1.5e3` means 1.5 times 1000, a 1 with 3 zeros.
`0x` starts a *hexadecimal* number, with 16 different digits, which the [Bitwise Operations concept][concept-bitwise-operations] uses.

There must be a digit on both sides of a decimal point, so write `0.5`, not `.5`:

```wren
.5 // Error: Expected expression.
```

## Operators

| Operator | Meaning        | Example   | Result |
| -------- | -------------- | --------- | ------ |
| `+`      | addition       | `7 + 2`   | 9      |
| `-`      | subtraction    | `7 - 2`   | 5      |
| `*`      | multiplication | `7 * 2`   | 14     |
| `/`      | division       | `7 / 2`   | 3.5    |
| `%`      | remainder      | `7 % 2`   | 1      |
| `-`      | the opposite   | `-(7)`    | -7     |

`*`, `/` and `%` come before `+` and `-`, and are worked out from left to right.

`/` always keeps the fractional part.
For a whole result, as from `//` in Python, round it: `(7 / 2).floor`.

The remainder has the sign of the left side, as in JavaScript and Java, but not as in Python:

```wren
7 % 3 // => 1
-7 % 3 // => -1
7 % -3 // => 1
```

There is no operator for powers: use the method `pow`.

Dividing by zero is not an error:

```wren
7 / 0 // => infinity
0 / 0 // => nan
```

`nan` stands for "not a number".
Any calculation with it gives `nan` again.

## Getters and methods

These getters have no parentheses:

| Getter      | Result                                  | `3.7` | `-3.7` |
| ----------- | --------------------------------------- | ----- | ------ |
| `floor`     | the nearest whole number below          | 3     | -4     |
| `ceil`      | the nearest whole number above          | 4     | -3     |
| `round`     | the nearest whole number                | 4     | -4     |
| `truncate`  | without the fractional part             | 3     | -3     |
| `fraction`  | only the fractional part                | 0.7   | -0.7   |
| `abs`       | without its sign                        | 3.7   | 3.7    |
| `sign`      | 1, 0 or -1                              | 1     | -1     |
| `isInteger` | whether there is no fractional part     | false | false  |

`round` takes a half away from zero:

```wren
2.5.round // => 3
(-2.5).round // => -3
```

These methods take another number:

```wren
7.min(3) // => 3
7.max(3) // => 7
2.pow(10) // => 1024
7.clamp(0, 5) // => 5
```

`clamp` keeps a number between two limits.

There are more for mathematics, such as `sqrt`, `sin` and `log`, and the value `Num.pi`:

```wren
9.sqrt // => 3
Num.pi // => 3.1415926535898
```

## Methods come before operators

A method belongs to the value just before the dot.
So an operator, and even a minus sign, is worked out after it:

```wren
7 / 2.floor // => 3.5
(7 / 2).floor // => 3
-3.7.floor // => -3
(-3.7).floor // => -4
```

In `-3.7.floor`, `3.7` is rounded down first, and the minus sign comes last.
A variable that holds a negative number does not have this problem:

```wren
var temperature = -3.7
temperature.floor // => -4
```

## Rounding to some decimals

`round` takes no argument, so to keep two decimals, multiply, round and divide:

```wren
(3.14159 * 100).round / 100 // => 3.14
```

## Precision

A `Num` is a [*double*][wiki-double], the same as every number in JavaScript.
It keeps about 15 to 17 digits, in base two.
Many decimal fractions, such as 0.1, have no exact form in base two, so tiny errors appear:

```wren
0.1 + 0.2 // => 0.3
0.1 + 0.2 - 0.3 // => 5.5511151231258e-17
```

The first result only looks exact, since Wren shows at most 14 digits.
So do not test whether two results with fractions are equal: check that the difference is small.

Whole numbers are exact up to `Num.maxSafeInteger`, which is 9007199254740991.
Above that, some of them cannot be told apart.

A large number is shown in the form with an `e` as soon as it has more than 14 digits:

```wren
12345678901234 // => 12345678901234
123456789012345 // => 1.2345678901234e+14
```

The value itself still has all its digits.

[concept-bitwise-operations]: https://exercism.org/tracks/wren/concepts/bitwise-operations
[ref-core-num]: https://wren.io/modules/core/num.html
[ref-guide-numbers]: https://wren.io/values.html#numbers
[wiki-double]: https://en.wikipedia.org/wiki/Double-precision_floating-point_format

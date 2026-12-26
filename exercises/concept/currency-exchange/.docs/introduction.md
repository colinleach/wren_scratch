# Introduction

## Numbers

Wren has one type of number, called `Num`.
It is used for whole numbers, such as `42` and `-7`, and for numbers with a fractional part, such as `3.75`:

```wren
3 + 0.5 // => 3.5
2 * 1.5 // => 3
```

A result without a fractional part is shown without a decimal point, as with `3` here.

### Division

`/` divides, and keeps the fractional part:

```wren
7 / 2 // => 3.5
6 / 2 // => 3
```

`%` gives the *remainder*, which is what is left over after dividing into whole parts:

```wren
7 % 2 // => 1
7.5 % 2 // => 1.5
```

`/` and `%` are worked out together with `*`, before `+` and `-`.

### Rounding

Numbers have methods of their own.
Write the number, or a name for one, then a dot and the name of the method.
These are getters, so they have no parentheses:

| Getter  | Result                              |
| ------- | ----------------------------------- |
| `floor` | the nearest whole number below      |
| `ceil`  | the nearest whole number above      |
| `round` | the nearest whole number either way |

A number that is already whole stays as it is.

```wren
var price = 3.75
price.floor // => 3
price.ceil // => 4
price.round // => 4
```

To round the result of a calculation, put parentheses around the whole of it:

```wren
(7 / 2).floor // => 3
7 / 2.floor // => 3.5
```

Without them, only the `2` is rounded.

### The smaller, the larger, and powers

These methods take another number, in parentheses:

```wren
7.min(3) // => 3
7.max(3) // => 7
10.pow(2) // => 100
```

`min` gives the smaller of the two numbers, `max` gives the larger, and `pow` raises the first to the power of the second.

### Percentages

One percent is one hundredth, so divide by 100:

```wren
class Shop {
  static withTax(price, percent) {
    var tax = price * percent / 100
    return price + tax
  }
}

Shop.withTax(50, 20) // => 60
```

# Introduction

## Recursion

A method that calls itself is *recursive*.
This works if each call gets a smaller problem to solve, until the problem is so small that the answer is known.

For example, the sum of the numbers from 1 to `n` is `n` plus the sum of the numbers from 1 to `n - 1`:

```wren
class Sum {
  static upTo(n) {
    if (n == 0) return 0
    return n + upTo(n - 1)
  }
}

Sum.upTo(4) // => 10
```

There are always two parts:

- the *base case*, which gives an answer without another call, here `0`;
- the *recursive case*, which calls the method with an argument that is closer to the base case.

This is what happens for `Sum.upTo(3)`:

```text
upTo(3)
3 + upTo(2)
3 + (2 + upTo(1))
3 + (2 + (1 + upTo(0)))
3 + (2 + (1 + 0))
6
```

Each call has its own `n`, and waits for the call inside it.

If the base case is missing, or is never reached, the calls never end.
With `if (n == 0)`, that happens for a negative `n`, or for `2.5`.
Wren shows no error for this: the program goes on until it runs out of memory, or is stopped.

### Short forms

When there are only two cases, `?:` puts the whole method on one line:

```wren
class Power {
  static ofTwo(n) { n == 0 ? 1 : 2 * ofTwo(n - 1) }
}

Power.ofTwo(10) // => 1024
```

### More than one method

A recursive method can call other methods, and they can be recursive too.
Here, `sumOfPowers` adds up the results of `power`:

```wren
class Three {
  static power(n) { n == 0 ? 1 : 3 * power(n - 1) }

  static sumOfPowers(n) {
    if (n == 0) return power(0)
    return power(n) + sumOfPowers(n - 1)
  }
}

Three.sumOfPowers(2) // => 13
```

The three powers are 9, 3 and 1.

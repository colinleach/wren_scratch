# Instructions

Piper is a keen pie baker, and wants to bake pies that are perfectly round.
That calls for the number π, and Piper has found a formula that comes close to it by adding up terms:

```text
π / 2  is the sum, for k from 0 upwards, of  k! / (2k + 1)!!
```

The more terms are added, the closer the result is.

Loops would work too, but solve each task with recursion.

## 1. Factorial

The *factorial* of `n`, written `n!`, is the product of the whole numbers from 1 to `n`.
`0!` is 1.

Complete the method `factorial(n)`.
It takes a whole number from 0 upwards, and returns its factorial.

```wren
PipersPie.factorial(4) // => 24
```

## 2. Double factorial

The *double factorial* of `n`, written `n!!`, is the product of every second number from `n` downwards.
For an odd number it is `n * ... * 5 * 3 * 1`, and for an even number `n * ... * 6 * 4 * 2`.
`0!!` is 1.

Complete the method `doubleFactorial(n)`.
It takes a whole number from 0 upwards, and returns its double factorial.

```wren
PipersPie.doubleFactorial(5) // => 15
PipersPie.doubleFactorial(6) // => 48
```

## 3. Come close to pi

Complete the method `pipersPi(lastTerm)`.
It returns twice the sum of the terms `k! / (2k + 1)!!`, for `k` from 0 to `lastTerm`.

```wren
PipersPie.pipersPi(0) // => 2
PipersPie.pipersPi(4) // => 3.0984126984127
```

With `lastTerm` equal to 0, there is only one term, `0! / 1!!`, which is 1, so the result is 2.

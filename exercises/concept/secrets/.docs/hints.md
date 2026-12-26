# Hints

## General

- The [Bitwise Operations concept][concept-bitwise-operations] shows what each operator does, and which bits each hexadecimal digit has.
- The Wren documentation lists all the operators of a [number][ref-core-num].
- It helps to write the bits of the example on paper, one number above the other.

## 1. Shift back the bits

- One of the two shift operators points in the right direction.

## 2. Set some bits

- A bit of the result is 1 if it was 1 already, or if it is 1 in the mask.

## 3. Flip specific bits

- Compare the bits of the value and of the mask in each position: when is the result 1?

## 4. Clear specific bits

- One of the operators keeps the bits that are 1 in both numbers.
- The mask marks the bits to remove, so you need the opposite of it.

## 5. Decrypt a number

- The methods from the earlier tasks do all three steps.
- Write each mask in binary first, with all 8 bits, then turn each group of four into a hexadecimal digit.
- A [variable][ref-guide-variables] for each step makes the order clear.

[concept-bitwise-operations]: https://exercism.org/tracks/wren/concepts/bitwise-operations
[ref-core-num]: https://wren.io/modules/core/num.html
[ref-guide-variables]: https://wren.io/variables.html

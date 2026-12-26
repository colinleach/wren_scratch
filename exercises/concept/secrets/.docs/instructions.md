# Instructions

A friend has sent you a message with an important secret.
To keep others from reading it, the friend has scrambled it by changing its bits.

You are to write the methods that help to decrypt it.

The numbers in the examples are hexadecimal, as `0x96` is.
Wren shows results in base ten, so the text below each example gives the bits.

## 1. Shift back the bits

The first step is to undo a shift, by moving the bits back to the right.

Complete the method `shiftBack(value, places)`.
It returns the value with its bits moved that many places to the right.

```wren
Secrets.shiftBack(0x96, 2) // => 37
```

The bits `1001 0110` become `0010 0101`.

## 2. Set some bits

Complete the method `setBits(value, mask)`.
It returns the value with a 1 in every position where the mask has a 1, and the other bits unchanged.

```wren
Secrets.setBits(0x6, 0x5) // => 7
```

The bits `0110`, with the mask `0101`, become `0111`.

## 3. Flip specific bits

Complete the method `flipBits(value, mask)`.
It returns the value with every bit turned over where the mask has a 1, and the other bits unchanged.

```wren
Secrets.flipBits(0xc, 0x5) // => 9
```

The bits `1100`, with the mask `0101`, become `1001`.

## 4. Clear specific bits

Complete the method `clearBits(value, mask)`.
It returns the value with a 0 in every position where the mask has a 1, and the other bits unchanged.

```wren
Secrets.clearBits(0x6, 0x5) // => 2
```

The bits `0110`, with the mask `0101`, become `0010`.

## 5. Decrypt a number

Your friend has now told you how each number of the message was scrambled.
Each one has 8 bits.
To undo it, do these steps in order:

1. clear the two leftmost of the 8 bits, which are only noise;
2. flip the four bits in the middle;
3. shift the result back by two places.

Complete the method `decrypt(value)`.
It takes a scrambled number, and returns the decrypted one.

```wren
Secrets.decrypt(0xd3) // => 11
```

The bits `1101 0011` become `0000 1011`.

# Instructions

As a magician-to-be, Elyse needs to practice some basics.
She has a stack of cards that she wants to manipulate.

To make things a bit easier, she only uses the cards 1 to 10, so her stack of cards is a list of numbers.
The first item of the list is the card at the bottom of the stack, and the last item is the card at the top.

The position of a card is its index in the list.

The methods that change the stack must change the list that they are given, and also return it.

## 1. Retrieve a card from a stack

Complete the method `getItem(cards, position)`.
It returns the card at that position.

```wren
ElysesEnchantments.getItem([1, 2, 4, 1], 2) // => 4
```

## 2. Exchange a card in the stack

Perform some sleight of hand, and exchange one of the cards.

Complete the method `setItem(cards, position, replacementCard)`.
It puts the replacement card at that position, in place of the card that was there, and returns the stack.

```wren
ElysesEnchantments.setItem([1, 2, 4, 1], 2, 6) // => [1, 2, 6, 1]
```

## 3. Insert a card at the top of the stack

Make a card appear at the top of the stack.

Complete the method `insertItemAtTop(cards, newCard)`, which returns the stack.

```wren
ElysesEnchantments.insertItemAtTop([5, 9, 7, 1], 8) // => [5, 9, 7, 1, 8]
```

## 4. Remove a card from the stack

Make a card disappear.

Complete the method `removeItem(cards, position)`.
It removes the card at that position, and returns the stack.

```wren
ElysesEnchantments.removeItem([3, 2, 6, 4, 8], 2) // => [3, 2, 4, 8]
```

## 5. Remove the top card from the stack

Complete the method `removeItemFromTop(cards)`, which returns the stack without its top card.

```wren
ElysesEnchantments.removeItemFromTop([3, 2, 6, 4, 8]) // => [3, 2, 6, 4]
```

## 6. Insert a card at the bottom of the stack

Complete the method `insertItemAtBottom(cards, newCard)`, which returns the stack with the new card at the bottom.

```wren
ElysesEnchantments.insertItemAtBottom([5, 9, 7, 1], 8) // => [8, 5, 9, 7, 1]
```

## 7. Remove a card from the bottom of the stack

Complete the method `removeItemAtBottom(cards)`, which returns the stack without its bottom card.

```wren
ElysesEnchantments.removeItemAtBottom([8, 5, 9, 7, 1]) // => [5, 9, 7, 1]
```

## 8. Check the size of the stack

Complete the method `checkSizeOfStack(cards, stackSize)`.
It returns `true` if the stack has that many cards, and `false` if not.

```wren
ElysesEnchantments.checkSizeOfStack([3, 2, 6, 4, 8], 4) // => false
```

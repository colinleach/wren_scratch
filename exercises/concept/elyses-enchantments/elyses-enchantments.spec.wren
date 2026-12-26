import "./elyses-enchantments" for ElysesEnchantments
import "wren-testie/testie" for Testie, Expect

Testie.test("Elyse's Enchantments") { |do, skip|
  do.test("task 1: get the first card") {
    Expect.value(ElysesEnchantments.getItem([9, 7, 3, 2], 0)).toEqual(9)
  }

  skip.test("task 1: get a card from the middle") {
    Expect.value(ElysesEnchantments.getItem([1, 2, 4, 1], 2)).toEqual(4)
  }

  skip.test("task 1: get the last card") {
    Expect.value(ElysesEnchantments.getItem([9, 2, 3, 8], 3)).toEqual(8)
  }

  skip.test("task 2: replace a card with a new one") {
    Expect.value(ElysesEnchantments.setItem([1, 2, 4, 1], 2, 6)).toEqual([1, 2, 6, 1])
  }

  skip.test("task 2: replace the only card") {
    Expect.value(ElysesEnchantments.setItem([5], 0, 8)).toEqual([8])
  }

  skip.test("task 2: the stack itself has changed") {
    var cards = [1, 2, 3]
    ElysesEnchantments.setItem(cards, 0, 7)
    Expect.value(cards).toEqual([7, 2, 3])
  }

  skip.test("task 3: add a card at the top") {
    Expect.value(ElysesEnchantments.insertItemAtTop([5, 9, 7, 1], 8)).toEqual([5, 9, 7, 1, 8])
  }

  skip.test("task 3: add a card to an empty stack") {
    Expect.value(ElysesEnchantments.insertItemAtTop([], 6)).toEqual([6])
  }

  skip.test("task 3: the stack itself has a new card") {
    var cards = [1, 2]
    ElysesEnchantments.insertItemAtTop(cards, 3)
    Expect.value(cards).toEqual([1, 2, 3])
  }

  skip.test("task 4: remove a card from the middle") {
    Expect.value(ElysesEnchantments.removeItem([3, 2, 6, 4, 8], 2)).toEqual([3, 2, 4, 8])
  }

  skip.test("task 4: remove the first card") {
    Expect.value(ElysesEnchantments.removeItem([1, 2, 3, 4], 0)).toEqual([2, 3, 4])
  }

  skip.test("task 4: remove the last card") {
    Expect.value(ElysesEnchantments.removeItem([1, 2, 3, 4], 3)).toEqual([1, 2, 3])
  }

  skip.test("task 4: the stack itself has one card less") {
    var cards = [3, 2, 6]
    ElysesEnchantments.removeItem(cards, 1)
    Expect.value(cards).toEqual([3, 6])
  }

  skip.test("task 5: remove the top card") {
    Expect.value(ElysesEnchantments.removeItemFromTop([3, 2, 6, 4, 8])).toEqual([3, 2, 6, 4])
  }

  skip.test("task 5: remove the only card") {
    Expect.value(ElysesEnchantments.removeItemFromTop([7])).toEqual([])
  }

  skip.test("task 5: the top card has another one like it") {
    Expect.value(ElysesEnchantments.removeItemFromTop([2, 5, 2])).toEqual([2, 5])
  }

  skip.test("task 5: the stack itself has lost its top card") {
    var cards = [3, 2, 6]
    ElysesEnchantments.removeItemFromTop(cards)
    Expect.value(cards).toEqual([3, 2])
  }

  skip.test("task 6: add a card at the bottom") {
    Expect.value(ElysesEnchantments.insertItemAtBottom([5, 9, 7, 1], 8)).toEqual([8, 5, 9, 7, 1])
  }

  skip.test("task 6: add a card at the bottom of an empty stack") {
    Expect.value(ElysesEnchantments.insertItemAtBottom([], 6)).toEqual([6])
  }

  skip.test("task 6: the stack itself has a new card at the bottom") {
    var cards = [1, 2]
    ElysesEnchantments.insertItemAtBottom(cards, 3)
    Expect.value(cards).toEqual([3, 1, 2])
  }

  skip.test("task 7: remove the bottom card") {
    Expect.value(ElysesEnchantments.removeItemAtBottom([8, 5, 9, 7, 1])).toEqual([5, 9, 7, 1])
  }

  skip.test("task 7: remove the bottom card, which is the only one") {
    Expect.value(ElysesEnchantments.removeItemAtBottom([7])).toEqual([])
  }

  skip.test("task 7: the stack itself has lost its bottom card") {
    var cards = [3, 2, 6]
    ElysesEnchantments.removeItemAtBottom(cards)
    Expect.value(cards).toEqual([2, 6])
  }

  skip.test("task 8: a stack of the right size") {
    Expect.value(ElysesEnchantments.checkSizeOfStack([3, 2, 6, 4, 8], 5)).toEqual(true)
  }

  skip.test("task 8: a stack of another size") {
    Expect.value(ElysesEnchantments.checkSizeOfStack([3, 2, 6, 4, 8], 4)).toEqual(false)
  }

  skip.test("task 8: an empty stack") {
    Expect.value(ElysesEnchantments.checkSizeOfStack([], 0)).toEqual(true)
  }
}

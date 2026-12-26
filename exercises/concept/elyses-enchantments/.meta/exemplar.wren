class ElysesEnchantments {
  static getItem(cards, position) { cards[position] }

  static setItem(cards, position, replacementCard) {
    cards[position] = replacementCard
    return cards
  }

  static insertItemAtTop(cards, newCard) {
    cards.add(newCard)
    return cards
  }

  static removeItem(cards, position) {
    cards.removeAt(position)
    return cards
  }

  static removeItemFromTop(cards) { removeItem(cards, -1) }

  static insertItemAtBottom(cards, newCard) {
    cards.insert(0, newCard)
    return cards
  }

  static removeItemAtBottom(cards) { removeItem(cards, 0) }

  static checkSizeOfStack(cards, stackSize) { cards.count == stackSize }
}

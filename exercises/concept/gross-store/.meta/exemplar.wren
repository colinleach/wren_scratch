class GrossStore {
  static units {
    return {
      "quarter of a dozen": 3,
      "half of a dozen": 6,
      "dozen": 12,
      "small gross": 120,
      "gross": 144,
      "great gross": 1728
    }
  }

  static newBill() { {} }

  static addItem(bill, item, unit) {
    if (!units.containsKey(unit)) return false
    bill[item] = (bill[item] || 0) + units[unit]
    return true
  }

  static removeItem(bill, item, unit) {
    if (!bill.containsKey(item) || !units.containsKey(unit)) return false

    var left = bill[item] - units[unit]
    if (left < 0) return false

    if (left == 0) {
      bill.remove(item)
    } else {
      bill[item] = left
    }
    return true
  }

  static quantity(bill, item) { bill[item] || 0 }

  static largeItems(bill, minimum) {
    var items = []
    for (entry in bill) {
      if (entry.value >= minimum) items.add(entry.key)
    }
    return items
  }
}

class OrderingOrdeal {
  static sortQuantities(quantities) { quantities.sort {|a, b| a > b } }

  static smallestFirst(quantities) { quantities.toList.sort() }

  static sortCustomers(orders) {
    var sorted = orders.toList.sort {|a, b| a[1] > b[1] }
    return sorted.map {|order| order[0] }.toList
  }

  static comesBefore(name, other) {
    var a = name.codePoints.toList
    var b = other.codePoints.toList
    for (i in 0...a.count.min(b.count)) {
      if (a[i] != b[i]) return a[i] < b[i]
    }
    return a.count < b.count
  }

  static schedule(orders) {
    return orders.toList.sort {|a, b|
      if (a[1] != b[1]) return a[1] > b[1]
      return comesBefore(a[0], b[0])
    }
  }
}

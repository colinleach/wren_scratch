class LibrariansLedger {
  static balance(opening, entries) {
    return entries.reduce(opening) {|balance, entry| balance + entry }
  }

  static protectedBalance(opening, entries) {
    return entries.reduce(opening) {|balance, entry| (balance + entry).max(0) }
  }

  static largestEntry(entries) {
    if (entries.count == 0) return null
    return entries.reduce {|largest, entry| largest.max(entry) }
  }

  static runningBalance(opening, entries) {
    return entries.reduce([]) {|balances, entry|
      var previous = balances.count == 0 ? opening : balances[-1]
      balances.add(previous + entry)
      return balances
    }
  }

  static highestBalance(opening, entries) {
    return runningBalance(opening, entries).reduce(opening) {|highest, balance| highest.max(balance) }
  }

  static totals(records) {
    return records.reduce({}) {|totals, record|
      var reader = record[0]
      totals[reader] = (totals[reader] || 0) + record[1]
      return totals
    }
  }
}

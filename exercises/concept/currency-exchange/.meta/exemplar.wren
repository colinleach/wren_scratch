class CurrencyExchange {
  static exchangeMoney(budget, exchangeRate) { budget / exchangeRate }

  static getChange(budget, exchangingValue) { budget - exchangingValue }

  static getValueOfBills(denomination, numberOfBills) { denomination * numberOfBills }

  static getNumberOfBills(amount, denomination) { (amount / denomination).floor }

  static getLeftoverOfBills(amount, denomination) { amount % denomination }

  static exchangeableValue(budget, exchangeRate, spread, denomination) {
    var actualRate = exchangeRate + exchangeRate * spread / 100
    var amount = exchangeMoney(budget, actualRate)
    var numberOfBills = getNumberOfBills(amount, denomination)
    return getValueOfBills(denomination, numberOfBills)
  }
}

class CurrencyAmount {
  construct new(amount, currency) {
    _amount = amount
    _currency = currency
  }

  amount { _amount }

  currency { _currency }

  toString { "%(_amount) %(_currency)" }

  ==(other) {
    return other is CurrencyAmount && _amount == other.amount && _currency == other.currency
  }

  !=(other) { !(this == other) }

  checkCurrency(other) {
    if (_currency != other.currency) Fiber.abort("currencies do not match")
  }

  <(other) {
    checkCurrency(other)
    return _amount < other.amount
  }

  >(other) { other < this }

  +(other) {
    checkCurrency(other)
    return CurrencyAmount.new(_amount + other.amount, _currency)
  }

  - { CurrencyAmount.new(-_amount, _currency) }

  -(other) { this + -other }

  *(factor) { CurrencyAmount.new(_amount * factor, _currency) }

  /(other) {
    if (other is Num) return CurrencyAmount.new(_amount / other, _currency)
    checkCurrency(other)
    return _amount / other.amount
  }
}

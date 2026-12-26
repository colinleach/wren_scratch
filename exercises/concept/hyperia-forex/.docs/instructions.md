# Instructions

The country of Hyperia has a very high inflation, so its central bank wants to introduce the US dollar as a second currency.
All the programs must learn to work with amounts of money in two currencies: the Hyperian dollar, `"HD"`, and the US dollar, `"USD"`.

You have been asked to write the class `CurrencyAmount`.

Amounts in different currencies cannot be compared by size, added, subtracted or divided by each other, since the exchange rate changes all the time.
An operator that is asked to do so must abort with the message `"currencies do not match"`.

## 1. Make an amount of money

Complete the constructor `new(amount, currency)`, and the getters `amount` and `currency`.

Then complete the getter `toString`, which returns the amount and the currency, with a space between them.

```wren
var rent = CurrencyAmount.new(55, "HD")
rent.amount // => 55
rent.currency // => HD
rent // => 55 HD
```

## 2. Compare for equality

Complete the operators `==` and `!=`.
Two amounts are equal if they have the same amount and the same currency.
An amount of money is never equal to anything else, such as a number.

```wren
rent == CurrencyAmount.new(55, "HD") // => true
rent == CurrencyAmount.new(55, "USD") // => false
rent != CurrencyAmount.new(60, "HD") // => true
rent == 55 // => false
```

## 3. Compare by size

Complete the operators `<` and `>`.

```wren
rent < CurrencyAmount.new(60, "HD") // => true
rent > CurrencyAmount.new(60, "HD") // => false
```

```wren
rent < CurrencyAmount.new(60, "USD") // Error: currencies do not match
```

## 4. Add and subtract

Complete the operators `+` and `-` for two amounts, which return a new amount.

Complete also the operator `-` with only one operand, which returns the opposite of an amount.

```wren
var bill = CurrencyAmount.new(100, "HD")
var debt = CurrencyAmount.new(30, "HD")
bill + debt // => 130 HD
debt - bill // => -70 HD
-debt // => -30 HD
```

## 5. Multiply and divide

Complete the operator `*`, which multiplies an amount by a number, and returns a new amount.

Complete the operator `/`, which can do two things:

- Divided by a number, an amount gives a new amount.
- Divided by another amount in the same currency, it gives a number, which says how many times the other one fits into it.

```wren
bill * 2 // => 200 HD
bill / 4 // => 25 HD
bill / CurrencyAmount.new(40, "HD") // => 2.5
```

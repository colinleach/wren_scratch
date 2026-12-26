# Instructions

Your friend Chandler plans to visit exotic countries all around the world.
Sadly, Chandler is not good at math, and is worried about being cheated when exchanging money on the trip.

Your job is to write a currency calculator for Chandler.

## 1. Estimate the value after exchange

Complete the method `exchangeMoney(budget, exchangeRate)`.
It takes two arguments:

- `budget`: the amount of money that you plan to exchange;
- `exchangeRate`: the amount of your own currency that is worth one unit of the foreign currency.

It returns the amount of foreign currency that you get.

For example, with a rate of 1.2, you pay 1.2 units of your own money for each unit of foreign money.

```wren
CurrencyExchange.exchangeMoney(127.5, 1.2) // => 106.25
```

## 2. Calculate the money left after an exchange

Complete the method `getChange(budget, exchangingValue)`.
It takes two arguments:

- `budget`: the amount of money that you had before the exchange;
- `exchangingValue`: the amount of money that is taken from the budget to be exchanged.

It returns the amount of money that is left.

```wren
CurrencyExchange.getChange(127.5, 120) // => 7.5
```

## 3. Calculate the value of the bills

The exchange booth only pays out in bills (also called banknotes), which all have the same value, the *denomination*.

Complete the method `getValueOfBills(denomination, numberOfBills)`.
It takes two arguments:

- `denomination`: the value of a single bill;
- `numberOfBills`: how many bills you receive.

It returns the total value of the bills.

```wren
CurrencyExchange.getValueOfBills(5, 128) // => 640
```

## 4. Calculate the number of bills

You can only receive whole bills.

Complete the method `getNumberOfBills(amount, denomination)`.
It takes two arguments:

- `amount`: the amount of money to be paid out, which is never negative;
- `denomination`: the value of a single bill.

It returns the number of whole bills that fit into the amount.

```wren
CurrencyExchange.getNumberOfBills(127.5, 5) // => 25
```

## 5. Calculate the leftover amount

The money that does not make up a whole bill stays with the booth.
Chandler wants to know how much that is.

Complete the method `getLeftoverOfBills(amount, denomination)`.
It takes the same arguments as the method of task 4, and returns the amount that is left after taking out the whole bills.

```wren
CurrencyExchange.getLeftoverOfBills(127.5, 20) // => 7.5
```

## 6. Calculate the value after exchange

The booth charges a fee, called the *spread*, by making the exchange rate higher.
The spread is a percentage of the exchange rate, given as a whole number.

For example, with a rate of 1.20 and a spread of 10, the fee is 10 percent of 1.20, which is 0.12, so the rate that you pay is 1.32.

Complete the method `exchangeableValue(budget, exchangeRate, spread, denomination)`.
It takes four arguments:

- `budget`: the amount of money that you plan to exchange;
- `exchangeRate`: the exchange rate before the fee;
- `spread`: the fee as a percentage;
- `denomination`: the value of a single bill.

The booth still pays out only whole bills, and keeps the rest.
The method returns the total value of the bills that you receive.

```wren
CurrencyExchange.exchangeableValue(127.25, 1.20, 10, 20) // => 80
CurrencyExchange.exchangeableValue(127.25, 1.20, 10, 5) // => 95
```

import "./currency-exchange" for CurrencyExchange
import "wren-testie/testie" for Testie, Expect

Testie.test("Currency Exchange") { |do, skip|
  do.test("task 1: a rate above one") {
    Expect.value(CurrencyExchange.exchangeMoney(127.5, 1.2)).toEqual(106.25)
  }

  skip.test("task 1: a rate below one") {
    Expect.value(CurrencyExchange.exchangeMoney(200, 0.5)).toEqual(400)
  }

  skip.test("task 1: a large budget") {
    Expect.value(CurrencyExchange.exchangeMoney(100000, 10)).toEqual(10000)
  }

  skip.test("task 2: some money is left") {
    Expect.value(CurrencyExchange.getChange(127.5, 120)).toEqual(7.5)
  }

  skip.test("task 2: no money is left") {
    Expect.value(CurrencyExchange.getChange(75, 75)).toEqual(0)
  }

  skip.test("task 2: nothing was exchanged") {
    Expect.value(CurrencyExchange.getChange(463.5, 0)).toEqual(463.5)
  }

  skip.test("task 3: many small bills") {
    Expect.value(CurrencyExchange.getValueOfBills(5, 128)).toEqual(640)
  }

  skip.test("task 3: many large bills") {
    Expect.value(CurrencyExchange.getValueOfBills(10000, 128)).toEqual(1280000)
  }

  skip.test("task 3: no bills") {
    Expect.value(CurrencyExchange.getValueOfBills(50, 0)).toEqual(0)
  }

  skip.test("task 4: part of a bill is left") {
    Expect.value(CurrencyExchange.getNumberOfBills(127.5, 5)).toEqual(25)
  }

  skip.test("task 4: nothing is left") {
    Expect.value(CurrencyExchange.getNumberOfBills(200, 50)).toEqual(4)
  }

  skip.test("task 4: almost two bills") {
    Expect.value(CurrencyExchange.getNumberOfBills(39.99, 20)).toEqual(1)
  }

  skip.test("task 4: not enough for one bill") {
    Expect.value(CurrencyExchange.getNumberOfBills(4.75, 5)).toEqual(0)
  }

  skip.test("task 5: a leftover with a fraction") {
    Expect.value(CurrencyExchange.getLeftoverOfBills(127.5, 20)).toEqual(7.5)
  }

  skip.test("task 5: no leftover") {
    Expect.value(CurrencyExchange.getLeftoverOfBills(200, 50)).toEqual(0)
  }

  skip.test("task 5: everything is left over") {
    Expect.value(CurrencyExchange.getLeftoverOfBills(4.75, 5)).toEqual(4.75)
  }

  skip.test("task 6: large bills") {
    Expect.value(CurrencyExchange.exchangeableValue(127.25, 1.20, 10, 20)).toEqual(80)
  }

  skip.test("task 6: small bills") {
    Expect.value(CurrencyExchange.exchangeableValue(127.25, 1.20, 10, 5)).toEqual(95)
  }

  skip.test("task 6: no spread") {
    Expect.value(CurrencyExchange.exchangeableValue(105, 2, 0, 10)).toEqual(50)
  }

  skip.test("task 6: not enough for one bill") {
    Expect.value(CurrencyExchange.exchangeableValue(127.25, 1.20, 10, 500)).toEqual(0)
  }
}

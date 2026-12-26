import "./hyperia-forex" for CurrencyAmount
import "wren-testie/testie" for Testie, Expect

Testie.test("Hyperia Forex") { |do, skip|
  do.test("task 1: an amount has a number and a currency") {
    var money = CurrencyAmount.new(55, "HD")
    Expect.value([money.amount, money.currency]).toEqual([55, "HD"])
  }

  skip.test("task 1: show an amount") {
    Expect.value(CurrencyAmount.new(55, "HD").toString).toEqual("55 HD")
  }

  skip.test("task 1: show an amount in dollars") {
    Expect.value(CurrencyAmount.new(12.5, "USD").toString).toEqual("12.5 USD")
  }

  skip.test("task 2: equal amounts") {
    Expect.value(CurrencyAmount.new(55, "HD") == CurrencyAmount.new(55, "HD")).toEqual(true)
  }

  skip.test("task 2: different amounts") {
    Expect.value(CurrencyAmount.new(55, "HD") == CurrencyAmount.new(60, "HD")).toEqual(false)
  }

  skip.test("task 2: different currencies") {
    Expect.value(CurrencyAmount.new(55, "HD") == CurrencyAmount.new(55, "USD")).toEqual(false)
  }

  skip.test("task 2: an amount and a number") {
    Expect.value(CurrencyAmount.new(55, "HD") == 55).toEqual(false)
  }

  skip.test("task 2: equal amounts are not unequal") {
    Expect.value(CurrencyAmount.new(55, "HD") != CurrencyAmount.new(55, "HD")).toEqual(false)
  }

  skip.test("task 2: different amounts are unequal") {
    Expect.value(CurrencyAmount.new(55, "HD") != CurrencyAmount.new(60, "HD")).toEqual(true)
  }

  skip.test("task 2: different currencies are unequal") {
    Expect.value(CurrencyAmount.new(55, "HD") != CurrencyAmount.new(55, "USD")).toEqual(true)
  }

  skip.test("task 3: a smaller amount") {
    Expect.value(CurrencyAmount.new(50, "HD") < CurrencyAmount.new(55, "HD")).toEqual(true)
  }

  skip.test("task 3: an equal amount is not smaller") {
    Expect.value(CurrencyAmount.new(55, "HD") < CurrencyAmount.new(55, "HD")).toEqual(false)
  }

  skip.test("task 3: a larger amount") {
    Expect.value(CurrencyAmount.new(55, "HD") > CurrencyAmount.new(50, "HD")).toEqual(true)
  }

  skip.test("task 3: an equal amount is not larger") {
    Expect.value(CurrencyAmount.new(55, "HD") > CurrencyAmount.new(55, "HD")).toEqual(false)
  }

  skip.test("task 3: smaller, with different currencies") {
    Expect.that {
      CurrencyAmount.new(50, "HD") < CurrencyAmount.new(55, "USD")
    }.toAbortWith("currencies do not match")
  }

  skip.test("task 3: larger, with different currencies") {
    Expect.that {
      CurrencyAmount.new(50, "HD") > CurrencyAmount.new(55, "USD")
    }.toAbortWith("currencies do not match")
  }

  skip.test("task 4: add two amounts") {
    Expect.value((CurrencyAmount.new(55, "HD") + CurrencyAmount.new(100, "HD")).toString).toEqual("155 HD")
  }

  skip.test("task 4: subtract an amount") {
    Expect.value((CurrencyAmount.new(100, "USD") - CurrencyAmount.new(55, "USD")).toString).toEqual("45 USD")
  }

  skip.test("task 4: the opposite of an amount") {
    Expect.value((-CurrencyAmount.new(55, "HD")).toString).toEqual("-55 HD")
  }

  skip.test("task 4: the amounts stay the same") {
    var money = CurrencyAmount.new(55, "HD")
    money + CurrencyAmount.new(100, "HD")
    Expect.value(money.amount).toEqual(55)
  }

  skip.test("task 4: add different currencies") {
    Expect.that {
      CurrencyAmount.new(55, "HD") + CurrencyAmount.new(100, "USD")
    }.toAbortWith("currencies do not match")
  }

  skip.test("task 4: subtract different currencies") {
    Expect.that {
      CurrencyAmount.new(55, "HD") - CurrencyAmount.new(100, "USD")
    }.toAbortWith("currencies do not match")
  }

  skip.test("task 5: multiply by a number") {
    Expect.value((CurrencyAmount.new(10, "HD") * 2).toString).toEqual("20 HD")
  }

  skip.test("task 5: divide by a number") {
    Expect.value((CurrencyAmount.new(10, "USD") / 4).toString).toEqual("2.5 USD")
  }

  skip.test("task 5: divide by another amount") {
    Expect.value(CurrencyAmount.new(100, "HD") / CurrencyAmount.new(40, "HD")).toEqual(2.5)
  }

  skip.test("task 5: divide by an amount in another currency") {
    Expect.that {
      CurrencyAmount.new(100, "HD") / CurrencyAmount.new(40, "USD")
    }.toAbortWith("currencies do not match")
  }
}

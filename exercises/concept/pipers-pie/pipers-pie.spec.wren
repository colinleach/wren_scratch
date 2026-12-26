import "./pipers-pie" for PipersPie
import "wren-testie/testie" for Testie, Expect

Testie.test("Piper's Pie") { |do, skip|
  do.test("task 1: the factorial of 0") {
    Expect.value(PipersPie.factorial(0)).toEqual(1)
  }

  skip.test("task 1: the factorial of 1") {
    Expect.value(PipersPie.factorial(1)).toEqual(1)
  }

  skip.test("task 1: the factorial of 4") {
    Expect.value(PipersPie.factorial(4)).toEqual(24)
  }

  skip.test("task 1: the factorial of 15") {
    Expect.value(PipersPie.factorial(15)).toEqual(1307674368000)
  }

  skip.test("task 2: the double factorial of 0") {
    Expect.value(PipersPie.doubleFactorial(0)).toEqual(1)
  }

  skip.test("task 2: the double factorial of 1") {
    Expect.value(PipersPie.doubleFactorial(1)).toEqual(1)
  }

  skip.test("task 2: the double factorial of 5") {
    Expect.value(PipersPie.doubleFactorial(5)).toEqual(15)
  }

  skip.test("task 2: the double factorial of 6") {
    Expect.value(PipersPie.doubleFactorial(6)).toEqual(48)
  }

  skip.test("task 2: the double factorial of 15") {
    Expect.value(PipersPie.doubleFactorial(15)).toEqual(2027025)
  }

  skip.test("task 3: only the first term") {
    Expect.value(PipersPie.pipersPi(0)).toEqual(2)
  }

  skip.test("task 3: two terms, to four decimals") {
    Expect.value((PipersPie.pipersPi(1) * 10000).round).toEqual(26667)
  }

  skip.test("task 3: five terms, to four decimals") {
    Expect.value((PipersPie.pipersPi(4) * 10000).round).toEqual(30984)
  }

  skip.test("task 3: eleven terms, to four decimals") {
    Expect.value((PipersPie.pipersPi(10) * 10000).round).toEqual(31411)
  }

  skip.test("task 3: twenty-one terms, to six decimals") {
    Expect.value((PipersPie.pipersPi(20) * 1000000).round).toEqual(3141592)
  }
}

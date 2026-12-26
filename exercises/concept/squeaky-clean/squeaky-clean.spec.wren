import "./squeaky-clean" for SqueakyClean
import "wren-testie/testie" for Testie, Expect

Testie.test("Squeaky Clean") { |do, skip|
  do.test("task 1: the first digit") {
    Expect.value(SqueakyClean.isDigit("0")).toEqual(true)
  }

  skip.test("task 1: the last digit") {
    Expect.value(SqueakyClean.isDigit("9")).toEqual(true)
  }

  skip.test("task 1: a letter") {
    Expect.value(SqueakyClean.isDigit("a")).toEqual(false)
  }

  skip.test("task 1: the character before the digits") {
    Expect.value(SqueakyClean.isDigit("/")).toEqual(false)
  }

  skip.test("task 1: the character after the digits") {
    Expect.value(SqueakyClean.isDigit(":")).toEqual(false)
  }

  skip.test("task 2: the first Greek letter") {
    Expect.value(SqueakyClean.isGreek("α")).toEqual(true)
  }

  skip.test("task 2: the last Greek letter") {
    Expect.value(SqueakyClean.isGreek("ω")).toEqual(true)
  }

  skip.test("task 2: an English letter") {
    Expect.value(SqueakyClean.isGreek("a")).toEqual(false)
  }

  skip.test("task 2: a capital Greek letter") {
    Expect.value(SqueakyClean.isGreek("Ω")).toEqual(false)
  }

  skip.test("task 2: an emoji") {
    Expect.value(SqueakyClean.isGreek("😀")).toEqual(false)
  }

  skip.test("task 3: the first capital letter") {
    Expect.value(SqueakyClean.toLower("A")).toEqual("a")
  }

  skip.test("task 3: the last capital letter") {
    Expect.value(SqueakyClean.toLower("Z")).toEqual("z")
  }

  skip.test("task 3: a small letter") {
    Expect.value(SqueakyClean.toLower("d")).toEqual("d")
  }

  skip.test("task 3: an underscore") {
    Expect.value(SqueakyClean.toLower("_")).toEqual("_")
  }

  skip.test("task 3: a letter with an accent") {
    Expect.value(SqueakyClean.toLower("É")).toEqual("É")
  }

  skip.test("task 4: a hyphen becomes an underscore") {
    Expect.value(SqueakyClean.transform("-")).toEqual("_")
  }

  skip.test("task 4: a space is left out") {
    Expect.value(SqueakyClean.transform(" ")).toEqual("")
  }

  skip.test("task 4: a tab is left out") {
    Expect.value(SqueakyClean.transform("\t")).toEqual("")
  }

  skip.test("task 4: a digit is left out") {
    Expect.value(SqueakyClean.transform("7")).toEqual("")
  }

  skip.test("task 4: a capital letter becomes a hyphen and a small letter") {
    Expect.value(SqueakyClean.transform("D")).toEqual("-d")
  }

  skip.test("task 4: a Greek letter becomes a question mark") {
    Expect.value(SqueakyClean.transform("β")).toEqual("?")
  }

  skip.test("task 4: a small letter stays the same") {
    Expect.value(SqueakyClean.transform("b")).toEqual("b")
  }

  skip.test("task 4: an emoji stays the same") {
    Expect.value(SqueakyClean.transform("😀")).toEqual("😀")
  }

  skip.test("task 5: an empty string") {
    Expect.value(SqueakyClean.clean("")).toEqual("")
  }

  skip.test("task 5: a single letter") {
    Expect.value(SqueakyClean.clean("a")).toEqual("a")
  }

  skip.test("task 5: a name in camel case") {
    Expect.value(SqueakyClean.clean("aCamelCase")).toEqual("a-camel-case")
  }

  skip.test("task 5: everything at once") {
    Expect.value(SqueakyClean.clean("  a2b Cd-ω😀  ")).toEqual("ab-cd_?😀")
  }
}

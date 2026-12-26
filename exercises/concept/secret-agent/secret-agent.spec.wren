import "./secret-agent" for SecretAgent
import "wren-testie/testie" for Testie, Expect

Testie.test("Secret Agent") { |do, skip|
  do.test("task 1: room 227") {
    Expect.value(SecretAgent.comboFunction.call(227)).toEqual(135)
  }

  skip.test("task 1: a small number") {
    Expect.value(SecretAgent.comboFunction.call(2)).toEqual(26)
  }

  skip.test("task 1: the function takes one argument") {
    Expect.value(SecretAgent.comboFunction.arity).toEqual(1)
  }

  skip.test("task 2: the usual function") {
    var function = Fn.new {|n| n * 13 % 256 }
    Expect.value(SecretAgent.generateCombination(227, function)).toEqual([135, 219, 31])
  }

  skip.test("task 2: a function that adds") {
    var function = Fn.new {|n| n + 5 }
    Expect.value(SecretAgent.generateCombination(1, function)).toEqual([6, 11, 16])
  }

  skip.test("task 2: a block argument") {
    Expect.value(SecretAgent.generateCombination(3) {|n| n * n }).toEqual([9, 81, 6561])
  }

  skip.test("task 3: change some letters") {
    Expect.value(SecretAgent.decode("h3ll0") {|char| char == "3" ? "e" : char == "0" ? "o" : char }).toEqual("hello")
  }

  skip.test("task 3: leave out some characters") {
    Expect.value(SecretAgent.decode("s-a-f-e") {|char| char == "-" ? "" : char }).toEqual("safe")
  }

  skip.test("task 3: an empty message") {
    Expect.value(SecretAgent.decode("") {|char| char + char }).toEqual("")
  }

  skip.test("task 4: the only file that is wanted") {
    Expect.value(SecretAgent.findFile(["menu", "plans.secret", "rota"]) {|file| file.endsWith(".secret") }).toEqual("plans.secret")
  }

  skip.test("task 4: the first of several") {
    Expect.value(SecretAgent.findFile(["menu", "plans", "rota", "party"]) {|file| file.startsWith("p") }).toEqual("plans")
  }

  skip.test("task 4: nothing is wanted") {
    Expect.value(SecretAgent.findFile(["menu", "rota"]) {|file| file.contains("plan") }).toEqual(null)
  }

  skip.test("task 5: three times") {
    var log = []
    SecretAgent.repeat(3) { log.add("beep") }
    Expect.value(log).toEqual(["beep", "beep", "beep"])
  }

  skip.test("task 5: once") {
    var log = []
    SecretAgent.repeat(1) { log.add("click") }
    Expect.value(log).toEqual(["click"])
  }

  skip.test("task 5: not at all") {
    var log = []
    SecretAgent.repeat(0) { log.add("beep") }
    Expect.value(log).toEqual([])
  }
}

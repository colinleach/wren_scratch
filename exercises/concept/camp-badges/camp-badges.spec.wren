import "./camp-badges" for Badge
import "wren-testie/testie" for Testie, Expect

Testie.test("Camp Badges") { |do, skip|
  do.test("task 1: no badges have been handed out") {
    Badge.reset()
    Expect.value(Badge.issued).toEqual(0)
  }

  skip.test("task 1: resetting twice changes nothing") {
    Badge.reset()
    Badge.reset()
    Expect.value(Badge.issued).toEqual(0)
  }

  skip.test("task 2: the first badge has number 1") {
    Badge.reset()
    Expect.value(Badge.new("Mia").number).toEqual(1)
  }

  skip.test("task 2: the numbers go up") {
    Badge.reset()
    var numbers = [Badge.new("Mia").number, Badge.new("Tane").number, Badge.new("Ana").number]
    Expect.value(numbers).toEqual([1, 2, 3])
  }

  skip.test("task 2: a badge keeps its number") {
    Badge.reset()
    var mia = Badge.new("Mia")
    Badge.new("Tane")
    Expect.value(mia.number).toEqual(1)
  }

  skip.test("task 2: the badges are counted") {
    Badge.reset()
    Badge.new("Mia")
    Badge.new("Tane")
    Expect.value(Badge.issued).toEqual(2)
  }

  skip.test("task 2: the numbers start again after a reset") {
    Badge.reset()
    Badge.new("Mia")
    Badge.new("Tane")
    Badge.reset()
    Expect.value(Badge.new("Ana").number).toEqual(1)
  }

  skip.test("task 2: a badge keeps its number after a reset") {
    Badge.reset()
    Badge.new("Mia")
    var tane = Badge.new("Tane")
    Badge.reset()
    Expect.value(tane.number).toEqual(2)
  }

  skip.test("task 3: the camp is a mystery at first") {
    Badge.reset()
    Expect.value(Badge.new("Mia").label).toEqual("Mystery Camp #1 Mia")
  }

  skip.test("task 3: a badge that is made after the camp is revealed") {
    Badge.reset()
    Badge.reveal("Lake Eildon")
    Expect.value(Badge.new("Mia").label).toEqual("Lake Eildon #1 Mia")
  }

  skip.test("task 3: a badge that was made before the camp is revealed") {
    Badge.reset()
    var mia = Badge.new("Mia")
    Badge.reveal("Lake Eildon")
    Expect.value(mia.label).toEqual("Lake Eildon #1 Mia")
  }

  skip.test("task 3: the camp moves") {
    Badge.reset()
    var mia = Badge.new("Mia")
    Badge.new("Tane")
    Badge.reveal("Lake Eildon")
    Badge.reveal("Mount Buller")
    Expect.value(mia.label).toEqual("Mount Buller #1 Mia")
  }

  skip.test("task 3: the camp is a mystery again after a reset") {
    Badge.reset()
    Badge.reveal("Lake Eildon")
    Badge.reset()
    Expect.value(Badge.new("Mia").label).toEqual("Mystery Camp #1 Mia")
  }

  skip.test("task 4: the only badge is the latest") {
    Badge.reset()
    Expect.value(Badge.new("Mia").isLatest).toEqual(true)
  }

  skip.test("task 4: an older badge is not the latest") {
    Badge.reset()
    var mia = Badge.new("Mia")
    Badge.new("Tane")
    Expect.value(mia.isLatest).toEqual(false)
  }

  skip.test("task 4: the last of several badges") {
    Badge.reset()
    Badge.new("Mia")
    Badge.new("Ana")
    Expect.value(Badge.new("Tane").isLatest).toEqual(true)
  }
}

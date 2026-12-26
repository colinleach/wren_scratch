import "./secrets" for Secrets
import "wren-testie/testie" for Testie, Expect

Testie.test("Secrets") { |do, skip|
  do.test("task 1: shift by two places") {
    Expect.value(Secrets.shiftBack(0x96, 2)).toEqual(0x25)
  }

  skip.test("task 1: shift by no places") {
    Expect.value(Secrets.shiftBack(0x96, 0)).toEqual(0x96)
  }

  skip.test("task 1: shift all the bits out") {
    Expect.value(Secrets.shiftBack(0x66, 7)).toEqual(0)
  }

  skip.test("task 1: shift a large number") {
    Expect.value(Secrets.shiftBack(0x80000000, 31)).toEqual(1)
  }

  skip.test("task 2: set some bits") {
    Expect.value(Secrets.setBits(0x6, 0x5)).toEqual(0x7)
  }

  skip.test("task 2: set bits that are partly set already") {
    Expect.value(Secrets.setBits(0xf0, 0x33)).toEqual(0xf3)
  }

  skip.test("task 2: an empty mask sets nothing") {
    Expect.value(Secrets.setBits(0x5a, 0)).toEqual(0x5a)
  }

  skip.test("task 3: flip some bits") {
    Expect.value(Secrets.flipBits(0xc, 0x5)).toEqual(0x9)
  }

  skip.test("task 3: flip eight bits") {
    Expect.value(Secrets.flipBits(0xa5, 0xff)).toEqual(0x5a)
  }

  skip.test("task 3: an empty mask flips nothing") {
    Expect.value(Secrets.flipBits(0xa5, 0)).toEqual(0xa5)
  }

  skip.test("task 4: clear some bits") {
    Expect.value(Secrets.clearBits(0x6, 0x5)).toEqual(0x2)
  }

  skip.test("task 4: clear bits that are clear already") {
    Expect.value(Secrets.clearBits(0x0f, 0xf0)).toEqual(0x0f)
  }

  skip.test("task 4: clear eight bits") {
    Expect.value(Secrets.clearBits(0xb6, 0xff)).toEqual(0)
  }

  skip.test("task 4: the bits outside the mask stay") {
    Expect.value(Secrets.clearBits(0x1234, 0xff)).toEqual(0x1200)
  }

  skip.test("task 5: noise in the leftmost bits") {
    Expect.value(Secrets.decrypt(0xd3)).toEqual(0xb)
  }

  skip.test("task 5: no noise") {
    Expect.value(Secrets.decrypt(0x13)).toEqual(0xb)
  }

  skip.test("task 5: zero") {
    Expect.value(Secrets.decrypt(0)).toEqual(0xf)
  }
}

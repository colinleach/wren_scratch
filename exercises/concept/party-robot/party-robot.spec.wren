import "./party-robot" for PartyRobot
import "wren-testie/testie" for Testie, Expect

Testie.test("Party Robot") { |do, skip|
  do.test("task 1: welcome Christiane") {
    Expect.value(PartyRobot.welcome("Christiane")).toEqual("Welcome to my party, Christiane!")
  }

  skip.test("task 1: welcome a guest with two names") {
    Expect.value(PartyRobot.welcome("Xuân Jing")).toEqual("Welcome to my party, Xuân Jing!")
  }

  skip.test("task 2: happy birthday to Frank") {
    Expect.value(PartyRobot.happyBirthday("Frank", 58)).toEqual("Happy birthday Frank! You are now 58 years old!")
  }

  skip.test("task 2: happy birthday to someone very old") {
    Expect.value(PartyRobot.happyBirthday("Dracula", 598)).toEqual("Happy birthday Dracula! You are now 598 years old!")
  }

  skip.test("task 3: a short name") {
    Expect.value(PartyRobot.guestLine("Frank", 27)).toEqual("Frank.......27")
  }

  skip.test("task 3: a name with an accent") {
    Expect.value(PartyRobot.guestLine("Zoë", 3)).toEqual("Zoë.........3")
  }

  skip.test("task 3: a name of 12 characters") {
    Expect.value(PartyRobot.guestLine("Christiane B", 104)).toEqual("Christiane B104")
  }

  skip.test("task 4: a table on the left") {
    Expect.value(PartyRobot.assignTable("Christiane", 27, "Frank", "on the left", 23.7834298)).toEqual("Welcome to my party, Christiane!\nYour table is number 27. It is on the left, 23.8 meters from here.\nYou will be sitting next to Frank.")
  }

  skip.test("task 4: a table straight ahead") {
    Expect.value(PartyRobot.assignTable("Xuân Jing", 4, "Renée", "straight ahead", 9.23)).toEqual("Welcome to my party, Xuân Jing!\nYour table is number 4. It is straight ahead, 9.2 meters from here.\nYou will be sitting next to Renée.")
  }

  skip.test("task 4: a distance without decimals") {
    Expect.value(PartyRobot.assignTable("Paula", 11, "Chloé", "by the door", 7.98)).toEqual("Welcome to my party, Paula!\nYour table is number 11. It is by the door, 8 meters from here.\nYou will be sitting next to Chloé.")
  }
}

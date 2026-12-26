import "./wizards-and-warriors" for Character, Warrior, Wizard, Archmage
import "wren-testie/testie" for Testie, Expect

Testie.test("Wizards and Warriors") { |do, skip|
  do.test("task 1: a character has a name") {
    Expect.value(Character.new("Robin").name).toEqual("Robin")
  }

  skip.test("task 1: a character has a kind") {
    Expect.value(Character.new("Robin").kind).toEqual("character")
  }

  skip.test("task 1: a character is shown with name and kind") {
    Expect.value(Character.new("Robin").toString).toEqual("Robin is a character")
  }

  skip.test("task 1: a character is not vulnerable") {
    Expect.value(Character.new("Robin").isVulnerable).toEqual(false)
  }

  skip.test("task 2: a warrior has a name") {
    Expect.value(Warrior.new("Boris").name).toEqual("Boris")
  }

  skip.test("task 2: a warrior is shown with name and kind") {
    Expect.value(Warrior.new("Boris").toString).toEqual("Boris is a warrior")
  }

  skip.test("task 2: a warrior is not vulnerable") {
    Expect.value(Warrior.new("Boris").isVulnerable).toEqual(false)
  }

  skip.test("task 2: a warrior is a character") {
    Expect.value(Warrior.new("Boris") is Character).toEqual(true)
  }

  skip.test("task 3: a wizard is shown with name and kind") {
    Expect.value(Wizard.new("Merlin").toString).toEqual("Merlin is a wizard")
  }

  skip.test("task 3: a wizard is a character") {
    Expect.value(Wizard.new("Merlin") is Character).toEqual(true)
  }

  skip.test("task 3: a wizard without a spell is vulnerable") {
    Expect.value(Wizard.new("Merlin").isVulnerable).toEqual(true)
  }

  skip.test("task 3: a wizard with a spell is not vulnerable") {
    var wizard = Wizard.new("Merlin")
    wizard.prepareSpell()
    Expect.value(wizard.isVulnerable).toEqual(false)
  }

  skip.test("task 4: a wizard without a spell") {
    Expect.value(Wizard.new("Merlin").damagePoints(Warrior.new("Boris"))).toEqual(3)
  }

  skip.test("task 4: a wizard with a spell") {
    var wizard = Wizard.new("Merlin")
    wizard.prepareSpell()
    Expect.value(wizard.damagePoints(Warrior.new("Boris"))).toEqual(12)
  }

  skip.test("task 4: a warrior attacks a warrior") {
    Expect.value(Warrior.new("Boris").damagePoints(Warrior.new("Olga"))).toEqual(6)
  }

  skip.test("task 4: a warrior attacks a wizard without a spell") {
    Expect.value(Warrior.new("Boris").damagePoints(Wizard.new("Merlin"))).toEqual(10)
  }

  skip.test("task 4: a warrior attacks a wizard with a spell") {
    var wizard = Wizard.new("Merlin")
    wizard.prepareSpell()
    Expect.value(Warrior.new("Boris").damagePoints(wizard)).toEqual(6)
  }

  skip.test("task 5: an archmage is shown with name and kind") {
    Expect.value(Archmage.new("Morgana").toString).toEqual("Morgana is a powerful wizard")
  }

  skip.test("task 5: an archmage is a wizard") {
    Expect.value(Archmage.new("Morgana") is Wizard).toEqual(true)
  }

  skip.test("task 5: an archmage without a spell") {
    var archmage = Archmage.new("Morgana")
    Expect.value([archmage.isVulnerable, archmage.damagePoints(Warrior.new("Boris"))]).toEqual([true, 8])
  }

  skip.test("task 5: an archmage with a spell") {
    var archmage = Archmage.new("Morgana")
    archmage.prepareSpell()
    Expect.value([archmage.isVulnerable, archmage.damagePoints(Warrior.new("Boris"))]).toEqual([false, 17])
  }
}

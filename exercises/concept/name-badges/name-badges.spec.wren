import "./name-badges" for NameBadges
import "wren-testie/testie" for Testie, Expect

Testie.test("Name Badges") { |do, skip|
  do.test("task 1: an employee with a department") {
    Expect.value(NameBadges.departmentLabel("Procurement")).toEqual("Procurement")
  }

  skip.test("task 1: the owner") {
    Expect.value(NameBadges.departmentLabel(null)).toEqual("Owner")
  }

  skip.test("task 2: an employee with an ID") {
    Expect.value(NameBadges.idLabel(67)).toEqual("[67] - ")
  }

  skip.test("task 2: a new employee") {
    Expect.value(NameBadges.idLabel(null)).toEqual("")
  }

  skip.test("task 2: the first ID of all") {
    Expect.value(NameBadges.idLabel(0)).toEqual("[0] - ")
  }

  skip.test("task 3: an employee with an ID and a department") {
    Expect.value(NameBadges.printNameBadge(67, "Katherine Williams", "Strategic Communication")).toEqual("[67] - Katherine Williams - Strategic Communication")
  }

  skip.test("task 3: a new employee") {
    Expect.value(NameBadges.printNameBadge(null, "Robert Johnson", "Procurement")).toEqual("Robert Johnson - Procurement")
  }

  skip.test("task 3: the owner") {
    Expect.value(NameBadges.printNameBadge(204, "Rachel Miller", null)).toEqual("[204] - Rachel Miller - Owner")
  }

  skip.test("task 3: the owner is a new employee") {
    Expect.value(NameBadges.printNameBadge(null, "Rachel Miller", null)).toEqual("Rachel Miller - Owner")
  }

  skip.test("task 4: a mobile number comes first") {
    Expect.value(NameBadges.contact("555-0101", "555-0202", "kw@example.com")).toEqual("555-0101")
  }

  skip.test("task 4: an office number and an email address") {
    Expect.value(NameBadges.contact(null, "555-0202", "kw@example.com")).toEqual("555-0202")
  }

  skip.test("task 4: only an email address") {
    Expect.value(NameBadges.contact(null, null, "kw@example.com")).toEqual("kw@example.com")
  }

  skip.test("task 4: nothing at all") {
    Expect.value(NameBadges.contact(null, null, null)).toEqual("no contact")
  }

  skip.test("task 5: a badge") {
    Expect.value(NameBadges.badgeWidth("Rachel Miller - Owner")).toEqual(25)
  }

  skip.test("task 5: an empty badge") {
    Expect.value(NameBadges.badgeWidth("")).toEqual(4)
  }

  skip.test("task 5: no badge") {
    Expect.value(NameBadges.badgeWidth(null)).toEqual(0)
  }
}

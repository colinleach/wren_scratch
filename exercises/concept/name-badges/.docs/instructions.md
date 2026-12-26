# Instructions

In this exercise you are going to write code to print name badges for the employees of a factory.

Employees have an ID, a name and a department, but some of these may be missing.
A missing value is `null`.

## 1. Show the department

Everyone at the factory works in a department, except for the owner, who is above all the departments.

Complete the method `departmentLabel(department)`.
It returns the name of the department, or `"Owner"` if the department is `null`.

```wren
NameBadges.departmentLabel("Procurement") // => Procurement
NameBadges.departmentLabel(null) // => Owner
```

## 2. Show the ID

The IDs of employees are numbers, starting from 0.
New employees do not have an ID yet when they start working at the factory.

Complete the method `idLabel(id)`.
It returns the first part of a badge: the ID in square brackets, then a space, a hyphen and a space.
If the ID is `null`, it returns an empty string.

```wren
NameBadges.idLabel(67) + "Katherine" // => [67] - Katherine
NameBadges.idLabel(null) + "Robert" // => Robert
```

## 3. Print a badge

Complete the method `printNameBadge(id, name, department)`.
It returns the whole text of a badge, such as `"[67] - Katherine Williams - Procurement"`, and does not print anything itself.
The ID, the department, or both may be `null`, but there is always a name.

```wren
NameBadges.printNameBadge(67, "Katherine Williams", "Procurement") // => [67] - Katherine Williams - Procurement
NameBadges.printNameBadge(null, "Robert Johnson", "Procurement") // => Robert Johnson - Procurement
NameBadges.printNameBadge(204, "Rachel Miller", null) // => [204] - Rachel Miller - Owner
```

## 4. Find out how to contact an employee

The back of a badge shows how to contact the employee, in case the badge gets lost.
There may be a mobile number, an office number and an email address, and any of them may be `null`.

Complete the method `contact(mobile, office, email)`.
It returns the first of the three that is not missing, or `"no contact"` if they are all `null`.

```wren
NameBadges.contact(null, "555-0202", "kw@example.com") // => 555-0202
NameBadges.contact(null, null, null) // => no contact
```

## 5. Measure a badge

The printer has to know how wide each badge is.

Complete the method `badgeWidth(badge)`.
It takes the text of a badge, and returns its number of characters, plus 4 for the border.
If there is no badge to print, the text is `null`, and the width is 0.

```wren
NameBadges.badgeWidth("Rachel Miller - Owner") // => 25
NameBadges.badgeWidth(null) // => 0
```

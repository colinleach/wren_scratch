# Instructions

You are running the badge desk on the first morning of a mystery camp.
The campers have come on a school trip, and nobody has told them where they are going: the destination is a secret until the leaders reveal it.

Every camper gets a badge with their name and a number on it.
The numbers go up one at a time, so no two campers have the same one.
When a badge is scanned, a screen shows who it belongs to, and which camp they are at.

No single badge can keep the count of all the badges, so this is the job of the class `Badge` as a whole.

## 1. Open the badge desk

Complete two static members of the class:

- the method `reset()` puts the desk back to how it is at the start of a camp: no badges handed out, and `"Mystery Camp"` as the name of the camp;
- the getter `issued` returns how many badges have been handed out since then.

The name of the camp is not needed before task 3.
The tests call `reset()` before anything else.

```wren
Badge.reset()
Badge.issued // => 0
```

## 2. Hand out a badge

Complete the constructor `new(name)`, which takes the name of a camper.
Then complete the getter `number`, which returns the number of a badge.
The first badge after a reset has the number 1, the next one 2, and so on.

A badge keeps its number, whatever happens at the desk afterwards.

```wren
var mia = Badge.new("Mia")
var tane = Badge.new("Tane")
mia.number // => 1
tane.number // => 2
Badge.issued // => 2
```

## 3. Reveal the camp

Complete the static method `reveal(camp)`.
It takes the name of the camp, which every badge shows from then on, including the badges that were handed out before.
Plans can change, so the method may be called again with another name.

Complete the getter `label`.
It returns what the screen shows for a badge: the name of the camp, a space, a `#` with the badge's number, another space, and the name of the camper.

```wren
mia.label // => Mystery Camp #1 Mia
Badge.reveal("Lake Eildon")
mia.label // => Lake Eildon #1 Mia
```

## 4. Find the newest badge

Complete the getter `isLatest`.
It returns `true` if the badge is the one that was handed out last, and `false` if not.
You do not have to think about badges from before a reset.

```wren
mia.isLatest // => false
tane.isLatest // => true
```

# Instructions

In this exercise you are writing a part of the role-playing game "Wizards and Warriors".
Its characters attack each other, and each kind of character has its own way to do so.

The file has four classes, but they do not know about each other yet.
**You have to add which class is based on which one.**
The methods that a class can inherit are not in the file, and you do not have to add them.

## 1. Describe a character

The class `Character` has everything that all the characters have in common.

Complete its constructor `new(name)` and four getters:

- `name` returns the name of the character;
- `kind` returns `"character"`;
- `toString` returns a description with the name and the kind;
- `isVulnerable` returns `false`, since characters are normally not vulnerable.

```wren
var robin = Character.new("Robin")
robin.kind // => character
robin.toString // => Robin is a character
robin.isVulnerable // => false
```

## 2. Create a warrior

Make the class `Warrior` a subclass of `Character`, and complete its constructor.

The kind of a warrior is `"warrior"`, and the description must say so too.

```wren
var boris = Warrior.new("Boris")
boris.name // => Boris
boris.toString // => Boris is a warrior
```

## 3. Create a wizard

Make the class `Wizard` another subclass of `Character`, and complete its constructor.
Its kind is `"wizard"`.

A wizard can prepare a spell, which is done with the method `prepareSpell()`.
The method returns nothing in particular.

A wizard who has **not** prepared a spell is vulnerable, so the class needs its own `isVulnerable`.

```wren
var merlin = Wizard.new("Merlin")
merlin.isVulnerable // => true
merlin.prepareSpell()
merlin.isVulnerable // => false
```

## 4. Calculate the damage

Complete the method `damagePoints(target)` for warriors and wizards.
It takes the character that is attacked, and returns the points of damage:

- A warrior deals 10 points if the target is vulnerable, and 6 if not.
- A wizard deals 12 points with a prepared spell, and 3 without one, whoever the target is.

```wren
boris.damagePoints(Wizard.new("Rincewind")) // => 10
boris.damagePoints(merlin) // => 6
merlin.damagePoints(boris) // => 12
```

The spell is not used up.

## 5. Create an archmage

An `Archmage` is a special kind of wizard, who prepares spells and is vulnerable in the same way, but is stronger.

Make the class a subclass of `Wizard`, and complete it:

- Its kind is that of a wizard, with `"powerful "` in front.
- It deals 5 points of damage more than a wizard would.

If the rules for wizards ever change, those for archmages should follow without a change in this class.

```wren
var morgana = Archmage.new("Morgana")
morgana.toString // => Morgana is a powerful wizard
morgana.damagePoints(boris) // => 8
```

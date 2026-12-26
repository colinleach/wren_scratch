# Instructions

Mary is a big fan of the TV series _Star Trek: The Next Generation_.
She often plays role-playing games with her friends, who pretend to be the crew of the starship _Enterprise_.
Mary is Captain Picard, so she has to keep the captain's log.
She loves the creative part of the game, but does not like to invent random data on the spot.

Help Mary by writing methods that invent the data for her.

The file does not have a generator for random numbers yet, so start by importing the class `Random` at the top of the file, and making a generator.

The results in the examples are random, so yours will be different.

## 1. Choose the class of a planet

The _Enterprise_ comes across many planets, which are divided into classes.
Earth, for example, is a class M planet.
The classes are D, H, J, K, L, M, N, R, T and Y.

Complete the method `randomPlanetClass()`, which returns one of these letters at random.

```wren-ignore
CaptainsLog.randomPlanetClass() // => K
```

## 2. Invent a registry number

When the _Enterprise_ meets another starship, Mary has to write down its registry number.
It starts with `NCC-`, followed by a number from 1000 to 9999, both included.

Complete the method `randomShipRegistryNumber()`, which returns a random registry number.

```wren-ignore
CaptainsLog.randomShipRegistryNumber() // => NCC-1947
```

## 3. Invent a stardate

Each entry in the log needs a *stardate*, which is a number with a fraction.
The first season of the series takes place between the stardates 41000 and 42000.

Complete the method `randomStardate()`, which returns a random number from 41000 up to, but not including, 42000.

```wren-ignore
CaptainsLog.randomStardate() // => 41458.157213109
```

## 4. Invent a rounded stardate

There have been complaints about the many decimals, so Mary wants stardates with only one of them.

Complete the method `roundedStardate()`, which returns a random number from 41000 to 42000, both included, with at most one decimal.

```wren-ignore
CaptainsLog.roundedStardate() // => 41732.6
```

## 5. Pick some starships

Some games need a few other starships.
Mary has a list of all of them, and wants to choose at random.

Complete the method `pickStarships(starships, number)`.
It returns a list with that number of starships from the list, none of them twice.

```wren-ignore
CaptainsLog.pickStarships(["NCC-5011", "NCC-1228", "NCC-7039"], 2) // => [NCC-7039, NCC-5011]
```

## 6. Make a duty roster

The members of the crew take turns on the bridge, in a new order every day.

Complete the method `dutyRoster(crew)`.
It takes a list of names, and returns a new list of the same names in a random order.
The list of the crew must stay as it is.

```wren-ignore
CaptainsLog.dutyRoster(["Picard", "Riker", "Data"]) // => [Data, Picard, Riker]
```

Whatever the order, there are as many names as before:

```wren
CaptainsLog.dutyRoster(["Picard", "Riker", "Data"]).count // => 3
```

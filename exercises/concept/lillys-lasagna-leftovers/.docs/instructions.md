# Instructions

Lilly the alien has made a lot of lasagna with your help.
To thank you, Lilly wants to share the leftovers with you.
But first, Lilly has some ideas for making the lasagna methods easier to use.

Some arguments nearly always have the same value, so it should be possible to leave them out.
The file has only the full version of each method, with all its parameters.
**You have to add the shorter versions yourself.**
As long as one is missing, its test shows a message such as `LasagnaLeftovers metaclass does not implement 'preparationTime(_)'.`

## 1. Allow changing the preparation time

Lilly's family always took 19 minutes to prepare each layer, but other cooks are faster or slower.

Complete the method `preparationTime(numLayers, minutesPerLayer)`, which returns the preparation time in minutes.

Then add `preparationTime(numLayers)`, which uses 19 minutes for each layer.

```wren
LasagnaLeftovers.preparationTime(10, 15) // => 150
LasagnaLeftovers.preparationTime(10) // => 190
```

## 2. Allow changing the time in the oven

Lilly's family always cooked their lasagna for 337 minutes, but other aliens like it cooked for longer or shorter times.

Complete the method `remainingMinutesInOven(cookingStyle)`, which returns the minutes in the oven:

| Cooking style  | Minutes in the oven |
| -------------- | ------------------- |
| `"very short"` | 137                 |
| `"shorter"`    | 237                 |
| `"normal"`     | 337                 |
| `"longer"`     | 437                 |
| `"very long"`  | 537                 |

Then add `remainingMinutesInOven()`, which uses the style `"normal"`.

```wren
LasagnaLeftovers.remainingMinutesInOven("shorter") // => 237
LasagnaLeftovers.remainingMinutesInOven() // => 337
```

## 3. Split the leftovers

Now there is a lot of lasagna left over!
You and Lilly each go to look for containers in your cupboards.

Complete the method `splitLeftovers(weight, human, alien)`.
It takes three arguments:

- `weight`: the weight of the leftovers;
- `human`: the number of containers that you found;
- `alien`: the number of containers that Lilly found.

Each container holds one unit of weight.
The method returns the weight that does not fit into the containers.
There are never more containers than the weight of the leftovers.

Then add two shorter versions:

- `splitLeftovers(weight, human)`, for when Lilly found 10 containers;
- `splitLeftovers(weight)`, for when you found 10 containers as well.

```wren
LasagnaLeftovers.splitLeftovers(20, 10, 5) // => 5
LasagnaLeftovers.splitLeftovers(20, 5) // => 5
LasagnaLeftovers.splitLeftovers(30) // => 10
```

## 4. Share the leftovers

Some friends drop by, and everyone wants a fair share of the leftovers.

Complete the method `shareLeftovers(weight, people)`, which takes the weight of the leftovers in grams, and the number of people.
It returns a list of two numbers:

- the whole number of grams that each person gets, the same for everyone;
- the grams that are left over after that.

Then add `shareLeftovers(weight)`, for only the two of you.

```wren
LasagnaLeftovers.shareLeftovers(1000, 3) // => [333, 1]
LasagnaLeftovers.shareLeftovers(751) // => [375, 1]
```

## 5. Work out the total cooking time

Lilly cooks the usual way: 19 minutes for each layer, then the normal time in the oven.

Complete the method `totalCookingTime(numLayers)`, which returns the preparation time plus the time in the oven, in minutes.
Use the shorter versions of your methods from tasks 1 and 2.

```wren
LasagnaLeftovers.totalCookingTime(3) // => 394
```

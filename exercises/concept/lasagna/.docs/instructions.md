# Instructions

In this exercise you are going to write some code to help you cook a brilliant lasagna from your favorite cooking book.

All the tasks are related to the time spent cooking the lasagna.

## 1. Define the expected oven time in minutes

Complete the static getter `expectedMinutesInOven`.
It returns how many minutes the lasagna should be in the oven.

According to the cooking book, that is 40 minutes.

```wren
Lasagna.expectedMinutesInOven // => 40
```

## 2. Calculate the remaining oven time in minutes

Complete the static method `remainingMinutesInOven(actualMinutesInOven)`.
It takes the number of minutes the lasagna has already been in the oven, and returns how many more minutes it needs.

```wren
Lasagna.remainingMinutesInOven(30) // => 10
```

## 3. Calculate the preparation time in minutes

Complete the static method `preparationTimeInMinutes(layers)`.
It takes the number of layers in the lasagna, and returns how many minutes it takes to prepare them.
Each layer takes 2 minutes.

```wren
Lasagna.preparationTimeInMinutes(2) // => 4
```

## 4. Calculate the total working time in minutes

Complete the static method `totalTimeInMinutes(layers, actualMinutesInOven)`.
It takes two arguments:

- the number of layers in the lasagna;
- the number of minutes the lasagna has been in the oven.

It returns the total number of minutes you have spent cooking: the preparation time plus the time in the oven so far.

```wren
Lasagna.totalTimeInMinutes(3, 20) // => 26
```

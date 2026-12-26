# Instructions

You are an avid bird watcher, and keep track of how many birds have visited your garden.
Until now, you used a notebook.
To work with your data more easily, you have copied the numbers into a list, with one number for each day.

## 1. Determine the total number of birds

Complete the method `totalBirdCount(birdsPerDay)`.
It returns the total number of birds that you counted.

```wren
BirdWatcher.totalBirdCount([2, 5, 0, 7, 4, 1]) // => 19
```

## 2. Calculate the number of birds in a week

Complete the method `birdsInWeek(birdsPerDay, week)`.
It returns the total number of birds in that week.
The first week has the number 1, and every week in the list has all its 7 days.

```wren
var birdsPerDay = [2, 5, 0, 7, 4, 1, 3, 0, 2, 5, 0, 1, 3, 1]
BirdWatcher.birdsInWeek(birdsPerDay, 2) // => 12
```

## 3. Check for a day without birds

Complete the method `hasDayWithoutBirds(birdsPerDay)`.
It returns `true` if there was at least one day with no birds at all, and `false` if not.

```wren
BirdWatcher.hasDayWithoutBirds([2, 5, 0, 7, 4, 1]) // => true
BirdWatcher.hasDayWithoutBirds([2, 5, 3]) // => false
```

## 4. Fix a counting mistake

You have realized that one bird was hiding in a far corner of the garden all the time, and was never counted.
It was there on the first day, and then on every second day.

Complete the method `fixBirdCountLog(birdsPerDay)`.
It adds the bird to the first day, the third day, the fifth day and so on.
The method changes the list that it is given, and also returns it.

```wren
BirdWatcher.fixBirdCountLog([2, 5, 0, 7, 4, 1]) // => [3, 5, 1, 7, 5, 1]
```

## 5. Find out how long it took to reach a goal

You set yourself the goal of seeing a certain number of birds, and want to know how many days that took.

Complete the method `daysToReach(birdsPerDay, goal)`.
The goal is at least 1.
The method returns the number of days until the total reached the goal, or `null` if it never did.

```wren
BirdWatcher.daysToReach([2, 5, 0, 7, 4], 10) // => 4
BirdWatcher.daysToReach([2, 5, 0, 7, 4], 100) // => null
```

After the first three days the total is only 7, and on the fourth day it becomes 14.

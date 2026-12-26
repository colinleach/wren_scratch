import "./bird-watcher" for BirdWatcher
import "wren-testie/testie" for Testie, Expect

Testie.test("Bird Watcher") { |do, skip|
  do.test("task 1: the total of two weeks") {
    Expect.value(BirdWatcher.totalBirdCount([2, 5, 0, 7, 4, 1, 3, 0, 2, 5, 0, 1, 3, 1])).toEqual(34)
  }

  skip.test("task 1: the total of a short log") {
    Expect.value(BirdWatcher.totalBirdCount([9, 0, 8, 4, 5, 1])).toEqual(27)
  }

  skip.test("task 1: the total of an empty log") {
    Expect.value(BirdWatcher.totalBirdCount([])).toEqual(0)
  }

  skip.test("task 2: the first week") {
    Expect.value(BirdWatcher.birdsInWeek([3, 0, 5, 1, 0, 4, 1, 0, 3, 4, 3, 0, 8, 0], 1)).toEqual(14)
  }

  skip.test("task 2: the last week") {
    Expect.value(BirdWatcher.birdsInWeek([3, 0, 5, 1, 0, 4, 1, 0, 3, 4, 3, 0, 8, 0], 2)).toEqual(18)
  }

  skip.test("task 2: a week in the middle") {
    Expect.value(BirdWatcher.birdsInWeek([4, 7, 3, 2, 1, 1, 2, 0, 2, 3, 2, 7, 1, 3, 0, 6, 5, 3, 7, 2, 3], 2)).toEqual(18)
  }

  skip.test("task 3: a day without birds") {
    Expect.value(BirdWatcher.hasDayWithoutBirds([5, 5, 4, 0, 7, 6])).toEqual(true)
  }

  skip.test("task 3: the last day was without birds") {
    Expect.value(BirdWatcher.hasDayWithoutBirds([1, 2, 0])).toEqual(true)
  }

  skip.test("task 3: birds on every day") {
    Expect.value(BirdWatcher.hasDayWithoutBirds([4, 5, 9, 10, 9, 4, 3])).toEqual(false)
  }

  skip.test("task 4: fix a log") {
    Expect.value(BirdWatcher.fixBirdCountLog([3, 0, 5, 1, 0, 4, 1, 0, 3, 4, 3, 0])).toEqual([4, 0, 6, 1, 1, 4, 2, 0, 4, 4, 4, 0])
  }

  skip.test("task 4: fix a log with an odd number of days") {
    Expect.value(BirdWatcher.fixBirdCountLog([2, 5, 0])).toEqual([3, 5, 1])
  }

  skip.test("task 4: fix an empty log") {
    Expect.value(BirdWatcher.fixBirdCountLog([])).toEqual([])
  }

  skip.test("task 4: the log itself has changed") {
    var log = [4, 2]
    BirdWatcher.fixBirdCountLog(log)
    Expect.value(log).toEqual([5, 2])
  }

  skip.test("task 5: reach the goal after some days") {
    Expect.value(BirdWatcher.daysToReach([2, 5, 0, 7, 4], 10)).toEqual(4)
  }

  skip.test("task 5: reach the goal exactly") {
    Expect.value(BirdWatcher.daysToReach([2, 5, 0, 7, 4], 7)).toEqual(2)
  }

  skip.test("task 5: reach the goal on the last day") {
    Expect.value(BirdWatcher.daysToReach([2, 5, 0, 7, 4], 18)).toEqual(5)
  }

  skip.test("task 5: never reach the goal") {
    Expect.value(BirdWatcher.daysToReach([2, 5, 0, 7, 4], 100)).toEqual(null)
  }
}

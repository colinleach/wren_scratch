class BirdWatcher {
  static totalBirdCount(birdsPerDay) {
    var total = 0
    for (count in birdsPerDay) {
      total = total + count
    }
    return total
  }

  static birdsInWeek(birdsPerDay, week) {
    var start = (week - 1) * 7
    return totalBirdCount(birdsPerDay[start...start + 7])
  }

  static hasDayWithoutBirds(birdsPerDay) {
    for (count in birdsPerDay) {
      if (count == 0) return true
    }
    return false
  }

  static fixBirdCountLog(birdsPerDay) {
    for (day in 0...birdsPerDay.count) {
      if (day % 2 == 0) birdsPerDay[day] = birdsPerDay[day] + 1
    }
    return birdsPerDay
  }

  static daysToReach(birdsPerDay, goal) {
    var days = 0
    var total = 0
    while (total < goal && days < birdsPerDay.count) {
      total = total + birdsPerDay[days]
      days = days + 1
    }
    return total < goal ? null : days
  }
}

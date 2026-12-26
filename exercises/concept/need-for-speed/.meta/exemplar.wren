class NeedForSpeed {
  construct new(speed, batteryDrain) {
    _speed = speed
    _batteryDrain = batteryDrain
    _battery = 100
    _distanceDriven = 0
  }

  construct nitro() {
    _speed = 50
    _batteryDrain = 4
    _battery = 100
    _distanceDriven = 0
  }

  speed { _speed }

  batteryDrain { _batteryDrain }

  battery { _battery }

  distanceDriven { _distanceDriven }

  batteryDrained { _battery < _batteryDrain }

  drive() {
    if (batteryDrained) return
    _distanceDriven = _distanceDriven + _speed
    _battery = _battery - _batteryDrain
  }
}

class RaceTrack {
  construct new(distance) {
    _distance = distance
  }

  distance { _distance }

  canFinishRace(car) {
    var drives = (car.battery / car.batteryDrain).floor
    return drives * car.speed >= _distance
  }
}

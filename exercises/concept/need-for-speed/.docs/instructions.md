# Instructions

In this exercise you are going to organize races between various types of remote-controlled cars.
Each car has its own speed and battery drain.

A car starts with a full battery, which is 100 percent.
Each time you drive the car, it covers its speed in meters, and the battery loses as many percent as the car's battery drain.

If the battery has fewer percent left than the battery drain, the car cannot be driven anymore.

Each race track has its own distance.

The class `NeedForSpeed` describes the cars, and the class `RaceTrack` describes the tracks.

## 1. Make a remote-controlled car

Complete the constructor `new(speed, batteryDrain)` of `NeedForSpeed`, which takes the speed in meters and the battery drain in percent.

Then complete these getters:

- `speed` and `batteryDrain`: the values that the constructor was given;
- `battery`: how many percent the battery has left, which is 100 for a new car;
- `distanceDriven`: how many meters the car has been driven, which is 0 for a new car.

```wren
var car = NeedForSpeed.new(5, 2)
car.speed // => 5
car.batteryDrain // => 2
car.battery // => 100
car.distanceDriven // => 0
```

## 2. Check for a drained battery

Complete the getter `batteryDrained`.
It returns `true` if the battery is too low to drive the car once more, and `false` if not.

```wren
car.batteryDrained // => false
NeedForSpeed.new(5, 101).batteryDrained // => true
```

## 3. Drive the car

Complete the method `drive()`.
It adds the car's speed to the distance driven, and takes the battery drain from the battery.
If the battery is too low, nothing happens.

The result of the method is not used.

```wren
var racer = NeedForSpeed.new(5, 2)
racer.drive()
racer.distanceDriven // => 5
racer.battery // => 98
```

## 4. Make a nitro car

The car that sells best is the Nitro, which has a top speed of 50 meters, and a battery drain of 4 percent.

Complete the constructor `nitro()` of `NeedForSpeed`, which makes a car of this type.

```wren
var fast = NeedForSpeed.nitro()
fast.drive()
fast.distanceDriven // => 50
```

## 5. Make a race track

Complete the constructor `new(distance)` of `RaceTrack`, which takes the distance in meters, and the getter `distance`.

```wren
RaceTrack.new(800).distance // => 800
```

## 6. Check if a car can finish a race

To finish a race, a car has to cover the distance of the track with the battery that it has left.

Complete the method `canFinishRace(car)` of `RaceTrack`.
It takes a `NeedForSpeed` car, and returns `true` if the car can finish the race, and `false` if not.
It only checks, and does not drive the car.

```wren
var slow = NeedForSpeed.new(5, 2)
RaceTrack.new(100).canFinishRace(slow) // => true
RaceTrack.new(300).canFinishRace(slow) // => false
```

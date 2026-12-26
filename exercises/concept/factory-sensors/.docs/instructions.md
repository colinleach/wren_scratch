# Instructions

Elena is the new quality manager of a newspaper factory.
She has found out that the technicians do a lot of checks by hand, and asks you to write a program that monitors some of the machines.

## 1. Check the humidity

Paper does not like a humid room, so there is a sensor that measures the humidity as a percentage.

Complete the method `humidityCheck(percentage)`:

- If the percentage is above 70, abort with the message `"humidity level check failed: 71%"`, with the actual percentage.
- Otherwise, return `"humidity level check passed: 60%"`, with the actual percentage.

```wren
FactorySensors.humidityCheck(60) // => humidity level check passed: 60%
```

```wren
FactorySensors.humidityCheck(100) // Error: humidity level check failed: 100%
```

## 2. Check the temperature

A machine becomes too hot above 500 °C.
Its sensor often breaks, and then the temperature is `null`.

Complete the method `temperatureCheck(temperature)`:

- If the temperature is `null`, abort with the message `"sensor is broken"`.
- If it is above 500, abort with the message `"overheating detected: 800 °C"`, with the actual temperature.
- Otherwise, return `"temperature check passed: 500 °C"`, with the actual temperature.

```wren
FactorySensors.temperatureCheck(500) // => temperature check passed: 500 °C
```

```wren
FactorySensors.temperatureCheck(800) // Error: overheating detected: 800 °C
```

## 3. Report the result of a check

One failed check must not stop the whole program.

Complete the method `report(check)`.
It takes a function without parameters that does some check, and calls it:

- If the function aborts, return `"ERROR: "` followed by its message.
- Otherwise, return `"INFO: "` followed by the result of the function.

```wren
FactorySensors.report(Fn.new { FactorySensors.humidityCheck(60) }) // => INFO: humidity level check passed: 60%
FactorySensors.report(Fn.new { FactorySensors.humidityCheck(80) }) // => ERROR: humidity level check failed: 80%
```

## 4. Monitor the machine

Complete the method `machineMonitor(humidity, temperature)`.
It does both checks, even if the first one fails, and returns a list of the two reports.

```wren
var reports = FactorySensors.machineMonitor(42, null)
reports[0] // => INFO: humidity level check passed: 42%
reports[1] // => ERROR: sensor is broken
```

## 5. Decide what to do

A broken sensor can be replaced at once, but other problems need someone who knows more about the machine.

Complete the method `temperatureAction(temperature)`.
It checks the temperature with your method from task 2:

- If the check passes, return `"keep going"`.
- If the sensor is broken, return `"replace the sensor"`.
- If there is any other error, pass it on, by aborting with `"call an engineer: "` followed by its message.

```wren
FactorySensors.temperatureAction(450) // => keep going
FactorySensors.temperatureAction(null) // => replace the sensor
FactorySensors.temperatureAction(800) // Error: call an engineer: overheating detected: 800 °C
```

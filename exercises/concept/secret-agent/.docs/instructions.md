# Instructions

Hello, Agent Double-Null0111.

Your mission, should you choose to accept it, is to get into the headquarters of UMBRA (United Minions Being Really Awful), and to come back with the plans for their latest really awful scheme.

You need some tools for this.
UMBRA keeps changing its methods, so most of the tools take a function that can be replaced at any time.

## 1. Write down the function for the safes

The combination of each safe at UMBRA comes from the number of its room.
At the moment, they use this rule to get from one number to the next: multiply it by 13, and take the remainder of a division by 256.

Complete the getter `comboFunction`.
It returns a **function**, not a number: the function takes a number, and returns the next one.

```wren
SecretAgent.comboFunction.call(227) // => 135
```

## 2. Generate the combination of a safe

A combination has three numbers.
The first one comes from calling the function with the number of the room, the second from calling it with the first, and the third from calling it with the second.

Complete the method `generateCombination(room, function)`.
It returns a list of the three numbers.

```wren
SecretAgent.generateCombination(227, SecretAgent.comboFunction) // => [135, 219, 31]
SecretAgent.generateCombination(1) {|number| number + 5 } // => [6, 11, 16]
```

## 3. Decode a message

There are messages on the walls, in which some characters have been changed.
Our experts will send you a function that takes one character, and returns the text that it stands for.

Complete the method `decode(message, decoder)`.
It calls the function for each character of the message, and returns the results as one string.

```wren
SecretAgent.decode("s4f3 r00m") {|char| char == "4" ? "a" : char == "3" ? "e" : char } // => safe r00m
```

## 4. Find the right file

The safe is full of files, and you only have time to take one.

Complete the method `findFile(files, isWanted)`.
It takes a list of file names, and a function that returns `true` for a name that you want.
The method returns the first name that is wanted, or `null` if there is none.

In this example, the function uses `endsWith`, a method that tells whether a string ends with a certain text.

```wren
var files = ["lunch menu", "plans.secret", "rota"]
SecretAgent.findFile(files) {|file| file.endsWith(".secret") } // => plans.secret
```

## 5. Get out again

The door opens only if you press a button several times.

Complete the method `repeat(times, action)`.
It calls the function `action`, which takes no arguments, that number of times, which can be 0.
The result of the method is not used.

```wren
SecretAgent.repeat(2) { System.print("Beep!") }
// => Beep!
// => Beep!
```

This message will self-destruct.

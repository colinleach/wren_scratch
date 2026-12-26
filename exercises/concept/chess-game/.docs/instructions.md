# Instructions

As a chess enthusiast, you would like to write your own version of the game.
Yes, there may be plenty of chess programs already, but yours will be unique!

The game is played on a board that is 8 squares wide and 8 squares long.
Each square is identified by a letter and a number, such as `A1`.

## 1. Define the ranks and files

The rows of the board are called *ranks*, and are numbered from 1 to 8.
The columns are called *files*, and have the letters A to H.

Complete two getters:

- `ranks` returns the range of numbers from 1 to 8;
- `files` returns a string of the eight letters, in order, since a range cannot hold letters.

```wren
Chess.ranks // => 1..8
Chess.files // => ABCDEFGH
```

## 2. Check if a square is valid

Complete the method `isValidSquare(rank, file)`.
It takes a whole number for the rank, and one capital letter for the file.
It returns `true` if both of them exist on the board, and `false` if not.

```wren
Chess.isValidSquare(1, "A") // => true
Chess.isValidSquare(9, "A") // => false
```

## 3. Get a player's nickname

A player's nickname is made of the first two letters of the first name and the last two letters of the last name.

Complete the method `nickname(firstName, lastName)`, which returns the nickname.
Both names have at least two letters.

```wren
Chess.nickname("John", "Doe") // => Jooe
```

## 4. Create a message for a move

Complete the method `moveMessage(firstName, lastName, square)`.
It takes the two names of a player, and a square, such as `"A1"`.
The first character of the square is the file, and the rest is the rank.

If the square is valid, the message is `"{nickname} moved to {square}"`.
If not, it is `"{nickname} attempted to move to {square}, but that is not a valid square"`.

The rank in the square is text.
`Num.fromString` turns text into a number: `Num.fromString("12")` gives `12`.

```wren
Chess.moveMessage("John", "Doe", "A1") // => Jooe moved to A1
Chess.moveMessage("John", "Doe", "B9") // => Jooe attempted to move to B9, but that is not a valid square
```

## 5. List the ranks as a player sees them

The two players sit on opposite sides of the board.
The one with the white pieces sees rank 8 at the top and rank 1 at the bottom.
For the one with the black pieces, it is the other way round.

Complete the method `ranksSeenBy(color)`, which takes `"white"` or `"black"`.
It returns a list of the ranks, from top to bottom.

```wren
Chess.ranksSeenBy("white") // => [8, 7, 6, 5, 4, 3, 2, 1]
Chess.ranksSeenBy("black") // => [1, 2, 3, 4, 5, 6, 7, 8]
```

## 6. Show the opening moves

The game keeps the moves in a list.

Complete the method `openingMoves(moves, number)`.
It returns a new list with the first moves, as many as `number` says.
There are always at least that many moves in the list.

```wren
Chess.openingMoves(["E4", "E5", "F3", "C6"], 2) // => [E4, E5]
```

# Instructions

Once there was an eccentric programmer living in a strange house with barred windows.
One day the programmer accepted a job from an online job board to build a party robot.
The robot is supposed to greet people, and to help them find their seats.

The first version was very technical, and showed that its programmer did not talk to people very often.
Some of that also made it into the next version, which you are going to write.

## 1. Welcome a new guest to the party

Complete the method `welcome(name)`.
It takes a guest's name, and returns a welcome message.

```wren
PartyRobot.welcome("Christiane") // => Welcome to my party, Christiane!
```

## 2. Welcome a guest whose birthday is today

The robot likes to show that it knows every guest's birthday.

Complete the method `happyBirthday(name, age)`.
It takes a guest's name and age, and returns a birthday message.

```wren
PartyRobot.happyBirthday("Frank", 58) // => Happy birthday Frank! You are now 58 years old!
```

## 3. Show a line of the guest list

The robot can show a list of the guests, with dots between each name and the number of the table.

Complete the method `guestLine(name, table)`.
It takes a guest's name and a table number, and returns one line of the list:

- the name, with enough dots after it to make 12 characters;
- the table number.

A name never has more than 12 characters.

```wren
PartyRobot.guestLine("Frank", 27) // => Frank.......27
```

## 4. Give directions

Complete the method `assignTable(name, table, neighbor, direction, distance)`.
It takes five arguments:

- `name`: the name of the new guest;
- `table`: the table number;
- `neighbor`: the name of the guest at the next seat;
- `direction`: where to find the table, such as `"on the left"`;
- `distance`: the distance to the table, in meters.

It returns a message of three lines, with a line break between them, but not after the last one.
The distance is rounded to one decimal.

```wren
System.print(PartyRobot.assignTable("Christiane", 27, "Frank", "on the left", 23.7834298))
// => Welcome to my party, Christiane!
// => Your table is number 27. It is on the left, 23.8 meters from here.
// => You will be sitting next to Frank.
```

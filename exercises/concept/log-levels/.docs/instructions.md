# Instructions

In this exercise you are going to process the lines of a log.

Each line is a string of the form `"[LEVEL]: MESSAGE"`, such as `"[ERROR]: Invalid operation"`.

There are three levels: `INFO`, `WARNING` and `ERROR`.

## 1. Get the message from a log line

Complete the method `message(line)`.
It returns the message, without any whitespace before or after it.
The message can contain colons of its own.

```wren
LogLevels.message("[ERROR]: Invalid operation") // => Invalid operation
LogLevels.message("[WARNING]:  Timezone not set\r\n") // => Timezone not set
```

## 2. Get the level from a log line

Complete the method `logLevel(line)`.
It returns the level, without the brackets.

```wren
LogLevels.logLevel("[ERROR]: Invalid operation") // => ERROR
```

## 3. Reformat a log line

Complete the method `reformat(line)`.
It returns the message first, and then the level in parentheses.

```wren
LogLevels.reformat("[INFO]: Operation completed") // => Operation completed (INFO)
```

## 4. Find the urgent lines

Some lines need attention at once: every line of the level `ERROR`, and every line that contains the text `disk`, in lower case, whatever its level.

Complete the method `isUrgent(line)`.
It returns `true` if the line is urgent, and `false` if not.

```wren
LogLevels.isUrgent("[ERROR]: Invalid operation") // => true
LogLevels.isUrgent("[INFO]: The disk was cleaned") // => true
LogLevels.isUrgent("[INFO]: Operation completed") // => false
```

## 5. Hide a secret

Passwords should not appear in a log, but sometimes they do.

Complete the method `hideSecret(line, secret)`.
It returns the line with `***` in every place where the secret was.

```wren
LogLevels.hideSecret("[INFO]: Login with swordfish", "swordfish") // => [INFO]: Login with ***
```

## 6. Split a log into lines

A log file is read as one long string, with a line break after each line.

Complete the method `lines(log)`.
It returns a list of the lines, without their line breaks.
There may or may not be a line break at the end of the log, and it must not lead to an extra line in the list.

```wren
LogLevels.lines("[INFO]: Start\n[INFO]: Stop\n") // => [[INFO]: Start, [INFO]: Stop]
```

Wren shows the strings in a list without quotes, so this result is a list of two strings.

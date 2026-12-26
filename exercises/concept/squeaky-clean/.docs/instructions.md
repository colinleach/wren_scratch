# Instructions

A program contains many names, and some of them do not follow the rules.
You are going to write the tools to clean them up, one character at a time.

In tasks 1 to 4, `char` is always a string of one character.

## 1. Recognize a digit

Complete the method `isDigit(char)`.
It returns `true` if the character is one of `0` to `9`, and `false` if not.

```wren
SqueakyClean.isDigit("7") // => true
SqueakyClean.isDigit("x") // => false
```

## 2. Recognize a small Greek letter

Complete the method `isGreek(char)`.
It returns `true` if the character is one of the small Greek letters from `α` to `ω`, and `false` if not.

```wren
SqueakyClean.isGreek("β") // => true
SqueakyClean.isGreek("b") // => false
```

## 3. Change a capital letter to a small one

Complete the method `toLower(char)`.
If the character is one of the English capital letters `A` to `Z`, it returns the small letter.
Any other character is returned as it is.

```wren
SqueakyClean.toLower("D") // => d
SqueakyClean.toLower("?") // => ?
```

## 4. Transform a character

Complete the method `transform(char)`.
It returns the text that takes the place of the character:

| Character                           | Result                                     |
| ----------------------------------- | ------------------------------------------ |
| a hyphen, `-`                       | an underscore, `_`                         |
| whitespace, such as a space or a tab | an empty string                           |
| a digit                             | an empty string                            |
| an English capital letter           | a hyphen, followed by the small letter     |
| a small Greek letter                | a question mark, `?`                       |
| anything else                       | the same character                         |

```wren
SqueakyClean.transform("-") // => _
SqueakyClean.transform("D") // => -d
SqueakyClean.transform("β") // => ?
```

## 5. Clean a string

Complete the method `clean(text)`.
It transforms every character of the text, and returns the result as one string.

```wren
SqueakyClean.clean("  a2b Cd-ω😀  ") // => ab-cd_?😀
```

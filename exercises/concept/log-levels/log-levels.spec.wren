import "./log-levels" for LogLevels
import "wren-testie/testie" for Testie, Expect

Testie.test("Log Levels") { |do, skip|
  do.test("task 1: the message of an error") {
    Expect.value(LogLevels.message("[ERROR]: Stack overflow")).toEqual("Stack overflow")
  }

  skip.test("task 1: the message of a warning") {
    Expect.value(LogLevels.message("[WARNING]: Timezone not set")).toEqual("Timezone not set")
  }

  skip.test("task 1: whitespace around the message is removed") {
    Expect.value(LogLevels.message("[WARNING]:   \tTimezone not set  \r\n")).toEqual("Timezone not set")
  }

  skip.test("task 1: a message with a colon of its own") {
    Expect.value(LogLevels.message("[INFO]: Backup done at 10:30")).toEqual("Backup done at 10:30")
  }

  skip.test("task 2: the level of an error") {
    Expect.value(LogLevels.logLevel("[ERROR]: Disk full")).toEqual("ERROR")
  }

  skip.test("task 2: the level of a warning") {
    Expect.value(LogLevels.logLevel("[WARNING]: Unsafe password")).toEqual("WARNING")
  }

  skip.test("task 2: the level of a message with brackets of its own") {
    Expect.value(LogLevels.logLevel("[INFO]: Timezone [UTC] changed")).toEqual("INFO")
  }

  skip.test("task 3: reformat an error") {
    Expect.value(LogLevels.reformat("[ERROR]: Segmentation fault")).toEqual("Segmentation fault (ERROR)")
  }

  skip.test("task 3: reformat a warning with whitespace") {
    Expect.value(LogLevels.reformat("[WARNING]: Decreased performance  \n")).toEqual("Decreased performance (WARNING)")
  }

  skip.test("task 4: every error is urgent") {
    Expect.value(LogLevels.isUrgent("[ERROR]: Segmentation fault")).toEqual(true)
  }

  skip.test("task 4: anything about a disk is urgent") {
    Expect.value(LogLevels.isUrgent("[WARNING]: The disk is almost full")).toEqual(true)
  }

  skip.test("task 4: another warning is not urgent") {
    Expect.value(LogLevels.isUrgent("[WARNING]: Unsafe password")).toEqual(false)
  }

  skip.test("task 4: a message that only mentions an error") {
    Expect.value(LogLevels.isUrgent("[INFO]: No [ERROR] found")).toEqual(false)
  }

  skip.test("task 5: hide a password") {
    Expect.value(LogLevels.hideSecret("[INFO]: Login with swordfish", "swordfish")).toEqual("[INFO]: Login with ***")
  }

  skip.test("task 5: hide it everywhere") {
    Expect.value(LogLevels.hideSecret("[INFO]: 1234 is not 12345", "1234")).toEqual("[INFO]: *** is not ***5")
  }

  skip.test("task 5: nothing to hide") {
    Expect.value(LogLevels.hideSecret("[INFO]: Logout", "swordfish")).toEqual("[INFO]: Logout")
  }

  skip.test("task 6: a log of three lines") {
    Expect.value(LogLevels.lines("[INFO]: Start\n[ERROR]: Disk full\n[INFO]: Stop\n")).toEqual(["[INFO]: Start", "[ERROR]: Disk full", "[INFO]: Stop"])
  }

  skip.test("task 6: a log of one line") {
    Expect.value(LogLevels.lines("[INFO]: Start\n")).toEqual(["[INFO]: Start"])
  }

  skip.test("task 6: no line break at the end") {
    Expect.value(LogLevels.lines("[INFO]: Start\n[INFO]: Stop")).toEqual(["[INFO]: Start", "[INFO]: Stop"])
  }
}

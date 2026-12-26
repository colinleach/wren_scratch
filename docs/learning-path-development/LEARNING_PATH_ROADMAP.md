# Wren Track Learning Path Roadmap

This document is the plan for the Wren track's concepts and concept exercises.
It lists every planned concept in syllabus order, with what it teaches and which exercise teaches it.
It is a working document for maintainers, and is not shown on the Exercism website.

It is planned and built with Claude Code skills: `syllabus-design` writes and updates it, and `add-concept` and `add-concept-exercise` read it.

The user accepted the order of the concepts on 2026-12-26.

## Design principles

- **One concept per exercise**: each concept is taught by exactly one concept exercise, and each exercise teaches exactly one concept.
- **Prerequisites form a graph**: every concept except `basics` has one or more prerequisites, and each exercise must be solvable with its own concept plus those up its prerequisite chain.
  The **Prerequisites** lines list only the direct ones.
- **Wren as the test runner has it**: everything must run with the `wrenc` in the runner's Docker image, which has no network.
- **From JavaScript, Python or Java**: students know loops, functions and classes in some other language, so the docs dwell on what is different in Wren.
- **Static methods first**: tests can only import a class, so the early exercises use static getters and methods, and `classes` adds constructors and fields as soon as `null` is known.
- **`this` from the start**: the methods of `basics` call each other, so that a lowercase name being a call on `this` is met at once.
- **Functions before sequences**: `map`, `where`, `reduce` and `sort` take functions, so they wait until `functions`.
- **Small, like the language**: no concept is there only because another track has it.
- **Reuse existing Exercism stories** where they fit, above all those already adapted on the user's other tracks.
- **Docs-only concepts**: a concept with no suitable exercise can be written without one, as reference docs to link to.
  Its **Concept Exercise** line says "None: docs only".
  No exercise can list it as a prerequisite, since no exercise teaches it, so its **Prerequisites** only suggest a reading order.

## Open questions

- **`modules`** is docs only for now.
  An exercise with several files, such as `red-vs-blue-darwin-style`, may be possible, but has not been tried in the test runner.
- **`fibers`** is one concept, whose exercise is about generators.
  If passing values back in turns out to need practice, Tcl's `take-a-number` could teach it as a second concept.
- **Left out**, since Wren does not have them: sets, enums, tuples, dates and times, regular expressions, and `switch`.
  Also left out are attributes, foreign classes and the `meta` module, which are for embedding Wren or too advanced.

## Concepts

### `basics` ✅

- **Prerequisites**: None
- **Teaches**: comments; `class` with `static` getters and methods; parameters; a body on one line that returns its value, and a longer one that needs `return`; `var` and assignment; arithmetic with `+`, `-` and `*`; calling another static method of the same class by its name alone; that a line break ends a statement; `System.print`; what `Fiber.abort(...)` in a stub means
- **Concept Exercise**: *Lasagna* (`lasagna`, existing story, from `julia/lasagna`): the bake time as a static getter, then the remaining, preparation and total times
- **Note**: explain `name` against `name()` here, since the first task is a getter

### `booleans` ✅

- **Prerequisites**: `basics`
- **Teaches**: `true` and `false`; `!`, `&&` and `||`, with their precedence and short circuits
- **Concept Exercise**: *Annalyn's Infiltration* (`annalyns-infiltration`, existing story, from `julia/annalyns-infiltration`): which actions are possible, given who is awake
- **Note**: what counts as true, and `&&` and `||` returning an operand, are for `null` and `conditionals`

### `numbers` ✅

- **Prerequisites**: `basics`
- **Teaches**: `Num`, the only number type; `/` always giving a fraction; `%` and its sign; `floor`, `ceil`, `round`, `truncate`, `abs`, `min`, `max` and `pow`; how a minus sign combines with a method call; how numbers print; limits of precision
- **Concept Exercise**: *Currency Exchange* (`currency-exchange`, existing story, from `julia/currency-exchange`): exchange money, and count notes and what is left over

### `bitwise-operations` ✅

- **Prerequisites**: `numbers`
- **Teaches**: `&`, `|`, `^`, `~`, `<<` and `>>` on unsigned 32-bit integers; hexadecimal literals; masks
- **Concept Exercise**: *Secrets* (`secrets`, existing story, from `julia/secrets`): shift, set, flip and clear bits

### `conditionals` ✅

- **Prerequisites**: `booleans`, `numbers`
- **Teaches**: `==`, `!=`, `<`, `<=`, `>` and `>=`; `if`, `else if` and `else`, and where the line breaks go; early `return`; the conditional operator `?:`
- **Concept Exercise**: *Cars, Assemble!* (`cars-assemble`, existing story, from `julia/cars-assemble`): success rates and production by speed

### `strings` ✅

- **Prerequisites**: `numbers`
- **Teaches**: string literals and escapes, with `\%`; raw strings; interpolation with `%(...)`; `+` and `*`; `toString`; `count`; that `+` does not convert numbers
- **Concept Exercise**: *Party Robot* (`party-robot`, existing story, from `../rust_scratch/exercises/concept/party-robot`): greet guests and tell them where they sit
- **Note**: Wren cannot format numbers to a width or a number of decimals, so leave that part of the story out

### `null` ✅

- **Prerequisites**: `conditionals`, `strings`
- **Teaches**: `null` for a missing value; a longer body without `return` giving `null`; comparing with `null`; only `false` and `null` being false; `||` for a default; the error for calling a method on `null`
- **Concept Exercise**: *Name Badges* (`name-badges`, existing story, from `julia/name-badges`): badges for employees who may have no ID or department
- **Note**: leave out the change to upper case, and the task on lists of salaries

### `classes` ✅

- **Prerequisites**: `null`
- **Teaches**: `construct`, and that a class without one cannot be made; constructors with different names; fields that start with `_`, are private, and start as `null`; instance methods and getters; methods that change a field; `this`
- **Concept Exercise**: *Need for Speed* (`need-for-speed`, existing story, from `java/need-for-speed`): remote-controlled cars with a battery, a `nitro` constructor, and a race track

### `lists` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: list literals; `[i]`, also with a negative index, and the error for one out of bounds; changing an item; `add`, `insert`, `removeAt`, `remove`, `count`, `isEmpty`, `contains` and `indexOf`; `+` and `*`; `List.filled`; lists being shared, not copied; `==` comparing identity
- **Concept Exercise**: *Elyse's Enchantments* (`elyses-enchantments`, existing story, from `julia/elyses-enchantments`): take, swap, insert and remove cards

### `overloading` ✅

- **Prerequisites**: `lists`, `strings`
- **Teaches**: signatures; methods with one name and different numbers of parameters; `name` against `name()`; one version calling another to give a default argument; that types play no part
- **Concept Exercise**: *Lilly's Lasagna Leftovers* (`lillys-lasagna-leftovers`, existing story, from `../d_scratch/exercises/concept/lillys-lasagna-leftovers`): cooking times and amounts, with and without the optional arguments

### `ranges` ✅

- **Prerequisites**: `lists`, `strings`
- **Teaches**: `..` and `...`; `from`, `to`, `min`, `max` and `isInclusive`; ranges that go down; `contains` and `toList`; taking part of a list or a string with a range, also to `-1`
- **Concept Exercise**: *Chess Game* (`chess-game`, existing story, from `ruby/chess-game`): valid squares, nicknames and moves
- **Note**: ranges are of numbers only, so the files `A` to `H` need another form, such as a string; leave out the change to upper case

### `string-methods` ✅

- **Prerequisites**: `ranges`
- **Teaches**: `indexOf`, `contains`, `startsWith` and `endsWith`; `replace`; `trim` and its variants; `split`; strings never changing; that there is no change of case, and no order with `<`
- **Concept Exercise**: *Log Levels* (`log-levels`, existing story, from `julia/log-levels`): the message and level of a log line
- **Note**: leave out the change to lower case

### `loops` ✅

- **Prerequisites**: `ranges`, `null`
- **Teaches**: `for` over a range, a list or a string; `while`; `break` and `continue`; assigning to a variable to add things up; changing the items of a list by index; block scope
- **Concept Exercise**: *Bird Watcher* (`bird-watcher`, existing story, from `javascript/bird-watcher`): totals, weeks and corrections of a bird count

### `maps` ✅

- **Prerequisites**: `loops`
- **Teaches**: map literals; `[key]`, with `null` for a missing one; adding and changing; `containsKey`, `remove` and `count`; `for` over entries with `key` and `value`; `keys` and `values`; which values can be keys; that the order is not to be relied on
- **Concept Exercise**: *Gross Store* (`gross-store`, existing story, from `go/gross-store`): units of measure, and items on a customer's bill

### `recursion` ✅

- **Prerequisites**: `loops`
- **Teaches**: base and recursive cases; static methods that call themselves; recursion against a loop; helper methods with an accumulator
- **Concept Exercise**: *Piper's Pie* (`pipers-pie`, existing story, from `../d_scratch/exercises/concept/pipers-pie`): factorials, double factorials and an approximation of pi

### `code-points` ✅

- **Prerequisites**: `loops`, `string-methods`
- **Teaches**: characters as strings of one code point; `codePoints` and `bytes`; `String.fromCodePoint`; comparing and changing code points, for example to change case; `count` against the positions of bytes
- **Concept Exercise**: *Squeaky Clean* (`squeaky-clean`, existing story, from `julia/squeaky-clean`): clean up identifiers character by character

### `randomness` ✅

- **Prerequisites**: `ranges`
- **Teaches**: `import "random" for Random`; `Random.new()`, also with a seed; `int`, `float`, `sample` and `shuffle`, and which ends are included
- **Concept Exercise**: *Captain's Log* (`captains-log`, existing story, from `julia/captains-log`): random planets, registry numbers and stardates

### `functions` ✅

- **Prerequisites**: `loops`
- **Teaches**: `Fn.new` with a block; `call`; `arity`, and too few or too many arguments; the value of a short and a longer block; passing a function as an argument; block arguments; methods against functions
- **Concept Exercise**: *Secret Agent* (`secret-agent`, existing story, from `swift/secret-agent`): generate combinations with functions that the caller gives
- **Note**: the tasks that return a function belong to `closures`, so replace them with others that take one

### `closures` ✅

- **Prerequisites**: `functions`
- **Teaches**: functions that use the variables around them; returning a function; state that lasts between calls; each call making its own variables; using `this` and fields in a block
- **Concept Exercise**: *Coordinate Transformation* (`coordinate-transformation`, existing story, from `javascript/coordinate-transformation`): translate, scale, compose and remember

### `sequences` ✅

- **Prerequisites**: `functions`, `string-methods`
- **Teaches**: `map` and `where`, which are lazy, and `toList`; `each`, `any`, `all`, `count` with a condition, `take`, `skip` and `join`; chains of calls and where their lines break; what else is a `Sequence`
- **Concept Exercise**: *Cheese Club* (`cheese-club`, existing story, from `julia/cheese-club`): choose and change items of a list

### `reduce` ✅

- **Prerequisites**: `sequences`, `maps`
- **Teaches**: `reduce` with and without a first value; the error for an empty sequence; results of another type, such as a string, a list or a map; when a loop reads better
- **Concept Exercise**: *Librarian's Ledger* (`librarians-ledger`, existing story, from `../ocaml_scratch/exercises/concept/librarians-ledger`): sum up a library's records

### `sorting` ✅

- **Prerequisites**: `sequences`, `code-points`
- **Teaches**: `sort()`, which changes the list and returns it; `sort` with a comparison, and that it must be a strict one; copying a list first; sorting by a key; that strings need a comparison of their own
- **Concept Exercise**: *Ordering Ordeal* (`ordering-ordeal`, existing story, from `julia/ordering-ordeal`): put orders for turtle quilts in order
- **Note**: no change of case, and no sorting by name with `<`

### `errors` ✅

- **Prerequisites**: `functions`
- **Teaches**: `Fiber.abort` with a message; errors that Wren raises; `Fiber.new { ... }.try()` and `error`; telling a result from an error; passing an error on; no kinds of errors, only values
- **Concept Exercise**: *Factory Sensors* (`factory-sensors`, existing story, from `julia/factory-sensors`): check the readings of a machine, and react to what goes wrong
- **Note**: a fiber is only a way to catch errors here; `yield` waits for `fibers`

### `getters-setters` ✅

- **Prerequisites**: `classes`, `errors`, `maps`
- **Teaches**: setters, `name=(value)`; getters that calculate; checking a value before it is stored; leaving out a setter; subscripts, `[i]` and `[i]=(value)`
- **Concept Exercise**: *Weighing Machine* (`weighing-machine`, existing story, from `csharp/weighing-machine`): a scale with a precision, a tare and a checked weight

### `static-fields` ✅

- **Prerequisites**: `classes`
- **Teaches**: static fields that start with `__`; that all instances share them; static methods that change them; that they start as `null`; variables at the top level of a file, and why they need a capital letter
- **Concept Exercise**: *Camp Badges* (`camp-badges`, existing story, from `sather/camp-badges`): number the badges of a camp, whose name is still a secret
- **Note**: the shared state lasts from test to test, so each test must call `reset`

### `inheritance` ✅

- **Prerequisites**: `classes`
- **Teaches**: `class A is B`; `super` in constructors and methods; overriding, also of `toString`; fields staying private to their class; one parent only, and `Object` at the top; static methods not being inherited; which built-in classes cannot be extended
- **Concept Exercise**: *Wizards and Warriors* (`wizards-and-warriors`, existing story, from `csharp/wizards-and-warriors`): characters who attack in their own ways

### `type-checking` ✅

- **Prerequisites**: `inheritance`, `maps`
- **Teaches**: `is`, also with a parent class; `type`; types as values; `Num.fromString` giving `null`; `isInteger`, `isNan` and `isInfinity`; when to call a method without checking first
- **Concept Exercise**: *Recycling Robot* (`recycling-robot`, existing story, from `javascript/recycling-robot`): sort what comes along a conveyor belt
- **Note**: Wren cannot ask an object which fields it has, so use classes for the products

### `operator-overloading` ✅

- **Prerequisites**: `type-checking`, `errors`
- **Teaches**: operators as methods; `+`, `-`, `*` and `/`; `<` and `>`; `==` and `!=`; operators with no argument, such as `-`; that only the left side decides
- **Concept Exercise**: *Hyperia Forex* (`hyperia-forex`, existing story, from `csharp/hyperia-forex`): amounts of money in two currencies

### `custom-sequences` ✅

- **Prerequisites**: `inheritance`, `sequences`
- **Teaches**: `iterate` and `iteratorValue`, and what `for` does with them; extending `Sequence` to get `map`, `take` and the rest; sequences without an end
- **Concept Exercise**: *Lucas Numbers* (`lucas-numbers`, existing story, from `../rust_scratch/exercises/concept/lucas-numbers`): the Lucas numbers as a sequence of their own

### `fibers` ✅

- **Prerequisites**: `errors`, `maps`
- **Teaches**: `Fiber.yield` and `call`; fibers as generators; `isDone`, and calling a finished fiber; passing values in both directions; fibers taking turns, not running at the same time; `call` against `try`; a word on `transfer`
- **Concept Exercise**: *Plane Tickets* (`plane-tickets`, existing story, from `python/plane-tickets`): generate seats one by one, and give them to passengers
- **Note**: the exercise only takes values out; passing them in is for `about.md`

### `modules` ✅

- **Prerequisites**: `classes`
- **Teaches**: `import ... for ...`, also with `as`; relative paths and installed packages; what a module makes visible; when its code runs; the modules of Wren Console
- **Concept Exercise**: None: docs only

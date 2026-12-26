# Concept tree for the Wren syllabus

Each box is a concept exercise, and each arrow is labelled with the concept that the exercise it points to teaches.
An arrow comes from a prerequisite concept's exercise.
Arrows implied by a longer path are left out: if C needs A and B, and B already needs A, only the arrow from B is drawn.

Pale green boxes have the concept's docs written, bright green boxes have the exercise too, and white boxes are still planned.

The diagram is generated from `LEARNING_PATH_ROADMAP.md`, which is the source of truth, by the `flowchart` Claude Code skill.
Don't edit it by hand.

Docs-only concepts have no exercise, so they don't appear, and arrows from them are left out: `modules`.

```mermaid
graph TD

start(("Start")) -->|basics| basics["lasagna"]
style basics fill:#0f0

basics -->|booleans| booleans["annalyns-infiltration"]
style booleans fill:#0f0

basics -->|numbers| numbers["currency-exchange"]
style numbers fill:#0f0

numbers -->|bitwise-operations| bitwise-operations["secrets"]
style bitwise-operations fill:#0f0

booleans -->|conditionals| conditionals["cars-assemble"]
numbers -->|conditionals| conditionals["cars-assemble"]
style conditionals fill:#0f0

numbers -->|strings| strings["party-robot"]
style strings fill:#0f0

conditionals -->|null| null["name-badges"]
strings -->|null| null["name-badges"]
style null fill:#0f0

null -->|classes| classes["need-for-speed"]
style classes fill:#0f0

conditionals -->|lists| lists["elyses-enchantments"]
style lists fill:#0f0

lists -->|overloading| overloading["lillys-lasagna-leftovers"]
strings -->|overloading| overloading["lillys-lasagna-leftovers"]
style overloading fill:#0f0

lists -->|ranges| ranges["chess-game"]
strings -->|ranges| ranges["chess-game"]
style ranges fill:#0f0

ranges -->|string-methods| string-methods["log-levels"]
style string-methods fill:#0f0

ranges -->|loops| loops["bird-watcher"]
null -->|loops| loops["bird-watcher"]
style loops fill:#0f0

loops -->|maps| maps["gross-store"]
style maps fill:#0f0

loops -->|recursion| recursion["pipers-pie"]
style recursion fill:#0f0

loops -->|code-points| code-points["squeaky-clean"]
string-methods -->|code-points| code-points["squeaky-clean"]
style code-points fill:#0f0

ranges -->|randomness| randomness["captains-log"]
style randomness fill:#0f0

loops -->|functions| functions["secret-agent"]
style functions fill:#0f0

functions -->|closures| closures["coordinate-transformation"]
style closures fill:#0f0

functions -->|sequences| sequences["cheese-club"]
string-methods -->|sequences| sequences["cheese-club"]
style sequences fill:#0f0

sequences -->|reduce| reduce["librarians-ledger"]
maps -->|reduce| reduce["librarians-ledger"]
style reduce fill:#0f0

sequences -->|sorting| sorting["ordering-ordeal"]
code-points -->|sorting| sorting["ordering-ordeal"]
style sorting fill:#0f0

functions -->|errors| errors["factory-sensors"]
style errors fill:#0f0

classes -->|getters-setters| getters-setters["weighing-machine"]
errors -->|getters-setters| getters-setters["weighing-machine"]
maps -->|getters-setters| getters-setters["weighing-machine"]
style getters-setters fill:#0f0

classes -->|static-fields| static-fields["camp-badges"]
style static-fields fill:#0f0

classes -->|inheritance| inheritance["wizards-and-warriors"]
style inheritance fill:#0f0

inheritance -->|type-checking| type-checking["recycling-robot"]
maps -->|type-checking| type-checking["recycling-robot"]
style type-checking fill:#0f0

type-checking -->|operator-overloading| operator-overloading["hyperia-forex"]
errors -->|operator-overloading| operator-overloading["hyperia-forex"]
style operator-overloading fill:#0f0

inheritance -->|custom-sequences| custom-sequences["lucas-numbers"]
sequences -->|custom-sequences| custom-sequences["lucas-numbers"]
style custom-sequences fill:#0f0

errors -->|fibers| fibers["plane-tickets"]
maps -->|fibers| fibers["plane-tickets"]
style fibers fill:#0f0
```

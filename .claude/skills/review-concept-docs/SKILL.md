---
name: review-concept-docs
description: Review a Wren track concept's introduction.md and about.md as a learner who has finished only the prerequisite concepts would read them. Read-only; reports confusing sections, ideas the prerequisites have not taught, hard-to-read sentences and overload, each with a suggested rewrite. Use when asked to review, critique, proofread or audit a concept's docs, or after add-concept has drafted them.
---

# Review Concept Docs

Review `concepts/<slug>/introduction.md` and `concepts/<slug>/about.md` from the point of view of a learner.

**This skill is read-only.**
Do not create, edit or delete files.
Report findings; apply them only if the user then asks.

## The learner

Keep the Exercism learner's path in mind:

1. The learner has completed every prerequisite concept, directly or up the prerequisite chain.
2. They read `introduction.md` before and during the concept exercise.
3. They solve the concept exercise.
4. They may read `about.md` afterwards, as a fuller reference.

Read as this learner:

- They are comfortable programming in a mainstream language such as Python, JavaScript or Java, but new to Wren.
- Wren looks like JavaScript, which hides the differences: a line break ends a statement; a body on one line returns its value, and a longer one needs `return`; a lowercase name in a method is a call on `this`; fields start with `_`; `name` and `name()` are different methods; `0` and `""` are true; functions need `.call()`; `map` and `where` give no list until `toList`; and errors are caught with fibers.
- They know only the Wren taught in the prerequisite concepts.
  They do not know concepts that come later or sit on other branches of the syllabus.
- They may not know C, Smalltalk or Lua, so do not explain Wren by way of them alone.

## Workflow

### 1. Find the concept and what the learner already knows

1. Take `<slug>` from the user.
   If they say something like "review this", use the concept most recently created or discussed.
   Ask only if neither gives a slug.
2. Read the concept's entry in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`: its **Prerequisites** and **Teaches** list.
3. Follow the prerequisite chain, reading each prerequisite's `concepts/<prereq>/introduction.md`, to establish exactly what the learner knows.

### 2. Read the documents

1. Read `introduction.md` from start to finish as a first-time learner.
2. Read `about.md` as a learner who has just finished the exercise and wants a reference.
3. If `exercises.concept[]` in `config.json` has an exercise for this concept, skim its `.docs/instructions.md`.
   Check that `introduction.md` prepares the learner for every task without giving away the solution.

### 3. Collect findings

Look for four kinds of problem:

1. **Hard to understand**:
   - explanations, examples or transitions that are abrupt, ambiguous or too brief for this learner;
   - code examples whose result is not obvious, or that do not show it;
   - an error message quoted without saying what it means and how to fix it;
   - in `introduction.md`, anything the exercise needs that is missing, or detail that belongs in `about.md` instead.
2. **Not yet taught**:
   - functions, syntax, terms or error behaviour used without explanation and not taught by a prerequisite;
   - unstated assumptions about how Wren works, such as there being one type of number, only `false` and `null` being false, methods being told apart by their number of parameters, or a body on one line returning its value;
   - an operator shown without saying what it is called or does, such as `..`, `...`, `%(...)`, `|x|`, `_name`, `__name`, `is` or `?:`;
   - a class used without the `import` that it needs, such as `Random`;
   - a style convention presented as a rule of the language.
3. **Hard to read**:
   - long sentences with several clauses;
   - unclear pronouns, or jargon without context;
   - breaks of the Markdown rules in `CLAUDE.md`, such as several sentences on one line;
   - contractions, such as "can't" or "isn't" (see **Wording** in `CLAUDE.md`);
   - a mention of another concept of this syllabus, such as "the Classes concept", without a `concept-` link, or with a link in `introduction.md` to a concept that is not up the prerequisite chain (see **Links between concepts** in `CLAUDE.md`).
4. **Too much at once**:
   - too many functions, forms of syntax or ideas for one concept and one exercise;
   - say whether part of it should be a separate concept, or move from `introduction.md` to `about.md`.

#### Common slips

Earlier reviews, on the user's other tracks, found these again and again; look for each one on purpose:

1. **Something used before it is taught.**
   In Wren the usual cases are string interpolation (`%(...)`), lists, maps, ranges, `for`, `null`, block arguments (`{|x| ... }`), `.map` and `.toList`, `construct` and fields (`_name`), `Fiber.abort` and `Fiber.new`, and `is`: they look harmless, but may not be up the concept's prerequisite chain.
   Check every example against the chain; where a value cannot be avoided, say in one sentence what it is.
2. **Comparisons with other languages.**
   Name the languages, such as "Python and JavaScript", rather than "most languages", and check each claim for each language named.
3. **"Later", "comes later" or "a later concept".**
   Name the concept and link it, and check that its docs really cover the thing promised.
   If no concept covers it, say so (for example, "which this syllabus does not cover").
4. **A mention of another concept without a link**, such as "as in the Classes concept", in concept docs or in an exercise's `hints.md`.

Also check that the content is true of the Wren that the test runner has, 0.4.
Run `scripts/check_concept_docs.py <slug>`, which checks every `wren` block, and look by eye at the blocks marked `text` or `wren-ignore`.
Test claims made in prose with a trial file, as `CLAUDE.md` describes.
Report any error or wrong result, and any example whose result is not shown in the form that the script checks.

### 4. Report

Organize the report by document (`introduction.md` first, then `about.md`), then by kind of problem:

- **Summary**: overall impression from the learner's point of view, and whether each document fits its role.
- **Hard to understand**, **Not yet taught**, **Hard to read**, **Too much at once**: for each finding, quote the text with its line number, say what is wrong, and give a concrete rewrite.
- **Correctness**: any snippet or claim that is wrong, with the actual output.

If a category has no findings, say so explicitly.

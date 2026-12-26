# Tests

## Installing the test suite

Inside your exercise folder simply run:

```
$ wrenc package.wren install
```

## Running the tests

Execute the test suite with:

```
$ wrenc [spec-file]
```

Example:

```
$ wrenc hello-world.spec.wren
```

## Skipped tests

At first, only the first test is run, and the others are skipped, so that you can work on one test at a time.
To run another test, change its `skip.test` to `do.test`.

Make sure that no test is skipped any more before you submit your solution.
On the website, all the tests are run.

# Help

## Running the tests

First go to the exercise's directory.
`exercism download` prints where it put the exercise, for example:

```shell
cd ~/exercism/sather/hello-world
```

Run the tests with Podman:

```shell
podman run --rm --network none -v .:/solution:ro,Z --entrypoint /opt/test-runner/bin/run-local docker.io/exercism/sather-test-runner
```

You need Podman and the Sather image: see [Installation][installation].
For now, testing locally is only supported on x86-64 Linux.

[Testing on the Sather track][tests] explains more.

[installation]: https://exercism.org/docs/tracks/sather/installation
[tests]: https://exercism.org/docs/tracks/sather/tests

## Submitting your solution

You can submit your solution using the `exercism submit stage_directions.sa` command.
This command will upload your solution to the Exercism website and print the solution page's URL.

It's possible to submit an incomplete solution which allows you to:

- See how others have completed the exercise
- Request help from a mentor

## Need to get help?

If you'd like help solving the exercise, check the following pages:

- The [Sather track's documentation](https://exercism.org/docs/tracks/sather)
- The [Sather track's programming category on the forum](https://exercism.org/forum/search?q=track:sather)
- [Exercism's programming category on the forum](https://exercism.org/forum/programming)
- The [Frequently Asked Questions](https://exercism.org/docs/using/faqs)

Should those resources not suffice, you could submit your (incomplete) solution to request mentoring.

If your code doesn't compile, `sacomp` starts each error with the file, line and column, such as `two_fer.sa:3:20:`.
Fix the errors from the top: a later one can be caused by an earlier one.

| If the compiler says | Look for |
| --- | --- |
| `No match for the internal call` and the name of one of your variables | the first time a variable appears it needs `::=`, not `:=` |
| `No match for the call INT::is_eq(INT)` | an `=` that should be `:=` |
| `There is no class named` and a class you know exists, such as `ARRAY` | the type in braces is missing: write `ARRAY{INT}`, not `ARRAY` |

If a run stops with a `Runtime error` such as `Violation of precondition`, a `pre`, `post`, `assert` or `invariant` check failed.
The message names the routine, and the file and line, where that happened.

To look up the language and its library, use:

- [The GNU Sather tutorial][tutorial]
- [The Sather specification][specification]
- [Built-in classes][builtin], for `INT`, `STR`, `ARRAY` and friends

To ask a question, post in the [Exercism forum][forum].

[tutorial]: https://www.gnu.org/software/sather/docs-1.2/tutorial/sather-tutorial.html
[specification]: https://www.gnu.org/software/sather/docs-1.2/specification/sather-specification.html
[builtin]: https://www.gnu.org/software/sather/docs-1.2/specification/builtinclasses.html
[forum]: https://forum.exercism.org/c/programming/sather/1090
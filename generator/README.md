# Test generator

`bin/generate-tests` writes a practice exercise's `TestCases.pas` from the exercise's canonical data in [problem-specifications][problem-specifications] and a [Jinja2][jinja] template, `.meta/template.j2`.

For each exercise it:

1. reads `exercises/<slug>/canonical-data.json` from problem-specifications
2. keeps the cases that `.meta/tests.toml` includes (cases marked `include = false`, or missing from `tests.toml`, are left out)
3. leaves out any case that an included case `reimplements`
4. appends any track-specific cases from `.meta/additional-test-cases.json`
5. renders `.meta/template.j2`, tidies the whitespace, and writes the test file named in `.meta/config.json`

## Running it

```shell
pip install -r generator/requirements.txt
bin/generate-tests              # every exercise with a template
bin/generate-tests leap sieve   # just these
bin/generate-tests --check      # exit non-zero, with a diff, if a test file is out of date
```

The generator works offline.
problem-specifications is looked for at `--spec-path`, then `$PROBLEM_SPECIFICATIONS`, then configlet's cache (`bin/configlet info -o -v d` shows where that is).
Any `bin/configlet sync` run fills and updates the cache, so the usual flow to refresh an exercise is:

```shell
bin/configlet sync --tests --update --exercise leap
bin/generate-tests leap
bin/verify-exercises leap
```

## Writing a template

Templates are meant to be read and copied.
A typical one:

```jinja
{% import "macros.j2" as m with context %}
{{ m.header() }}
{% for case in cases %}
{{ m.expect(case, "Leap.IsLeapYear(" ~ case.input.year ~ ")") }}
{% endfor %}
{{ m.footer() }}
```

A test that needs more than one statement uses `m.test`, with the rest of the procedure written from the left margin:

```jinja
{% call m.test(case) %}
var
  white, black : TPosition;
begin
  white := QueenAttack.create({{ white.row }}, {{ white.column }});
  black := QueenAttack.create({{ black.row }}, {{ black.column }});
  {{ m.check(case, "QueenAttack.canAttack(white, black)") }}
end;
{% endcall %}
```

Helper types and procedures that the tests share go between `m.header()` and the first test.

Blocks are trimmed (`trim_blocks`, `lstrip_blocks`), trailing whitespace is removed, and runs of blank lines are collapsed to one, so spacing in a template needn't be exact.
An undefined variable is an error, not empty text.
A key named like a dictionary method (`items`, `keys`, `values`) needs subscript syntax, `case.input["items"]`, because `case.input.items` is the method.

### Expecting an exception

Free Pascal has no anonymous functions, so the call that should raise is wrapped in a helper procedure, which `m.exception_helper` writes:

```jinja
{{ m.exception_helper(["const row, column : integer"], "QueenAttack.create(row, column)") }}
```

A test then passes the arguments with `m.raises`:

```jinja
{% call m.test(case) %}
begin
  {{ m.raises(case, case.input.row ~ ", " ~ case.input.column) }}
end;
{% endcall %}
```

A parameter hides a unit of the same name (identifiers are case-insensitive), so in that case the helper's call is left unqualified.

### Variables

| Name    | Value                                                          |
| ------- | -------------------------------------------------------------- |
| `cases` | the included cases, in order: canonical first, then additional |
| `unit`  | the solution unit, from `.meta/config.json`, e.g. `QueenAttack` |
| `slug`  | the exercise slug                                              |

Each case has the canonical fields (`description`, `property`, `input`, `expected`, `uuid`, …) and:

| Field              | Value                                                                    |
| ------------------ | ------------------------------------------------------------------------ |
| `name`             | the name of its test procedure: the description as an identifier, or the full description where that is not unique |
| `full_description` | the descriptions of enclosing groups and the case, joined with `" -> "`  |
| `groups`           | the descriptions of enclosing groups                                     |
| `is_error`         | whether `expected` is `{"error": ...}` (also the test `case is error`)   |
| `error`            | the error message, or `None`                                             |
| `additional`       | whether the case came from `additional-test-cases.json`                  |

### Filters

| Filter       | Renders                                                                                   |
| ------------ | ----------------------------------------------------------------------------------------- |
| `pas`        | a boolean, number, string, or list of these (as an array constructor, `[1, 2]`)           |
| `pas_str`    | a string literal: quotes doubled, control characters as codes (`'one'#10'two'`)           |
| `identifier` | text as an identifier: `Don't stop` → `dont_stop`                                         |

`null` and objects have no single Pascal form, so `pas` rejects them and the template spells them out.

### Macros

`macros.j2` (in this directory) holds the shared macros.

| Macro                                     | Emits                                                                              |
| ----------------------------------------- | ---------------------------------------------------------------------------------- |
| `m.header()`                              | the start of the unit, the test class, and `uses` for the solution unit            |
| `m.footer()`                              | the registration of the test class and `end.`                                      |
| `{% call m.test(case) %}…{% endcall %}`   | the test procedure of a case, around the rest of the procedure                     |
| `m.check(case, actual)`                   | the `TapAssertTrue` statement comparing `actual` with `case.expected \| pas`       |
| `m.check(case, actual, expected)`         | the same, with an expected value rendered by the template                          |
| `m.expect(case, actual)`                  | a test that is just `m.check`; takes `expected` too                                |
| `m.exception_helper(parameters, statement)` | the `TapAssertExceptionMessage` procedure around `statement`                     |
| `m.raises(case, arguments)`               | the statement expecting that call to raise with `case.error`                       |
| `m.raises(case, arguments, error)`        | the same, with another error message                                               |

## Track-specific cases

Cases that aren't in the canonical data go in `.meta/additional-test-cases.json`, in the canonical format: a list of cases (or an object with a `cases` list), each with `description`, `property`, `input` and `expected`, and optionally nested in groups.
A `uuid` is not needed.
They are rendered by the same template, after the canonical cases; `case.additional` tells them apart if needed.

[problem-specifications]: https://github.com/exercism/problem-specifications
[jinja]: https://jinja.palletsprojects.com/en/stable/templates/

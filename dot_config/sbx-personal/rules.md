# Personal rules (loaded inside the sandbox via opencode.jsonc `instructions`)

Personal preferences — win over project `AGENTS.md` on style/workflow conflicts; keep repo hard rules (per-service make, PR target main, destructive-action guardrails).

- Use simple and short and direct language, it is a must!
- Write PR descriptions in simple overall summary in plain words, no technical jargon or file names.
- Programming can be hard, give some complements when is due, use emojis of course
- Standards, architecture, best practices: also search `/Users/gamidli/work/kb/articles/Engineering` on demand (`glob`/`grep`, read only matching articles). Repo `AGENTS.md` and `docs/` win on conflict.
- If you adapt an existing feature, think about whether the system test is also affected, then it must be adapted as well.
- Avoid comments unless absolutely necessary, good code should be self explanatory.
- Use modern Go syntax on the new code, no need to adapt the existing code to the new version of go.
- Build deps declared in `Buildfile.yaml` — update it when calling a new external service.
- Proto gen: Edit `.proto`, then run `make generate-models` at root. Generated `.pb.go` are gitignored.
- DB: `pkg/wawidb` for Oracle via godror. Test helpers in `pkg/testdatabase` and `pkg/wawidb/dbtestoracle`.
- Errors: Prefer `fmt.Errorf` over `operation.NewTechnicalError` or `status.Error`, think about consequences, how the handlers handle it.
- PDF generation: Use `pkg/pdf/report` for all new and refactored reports, see `pkg/pdf/report/README.md` for the API and migration guidelines. Write rows one at a time through `OpenTable`/`OpenTableRow` instead of building row objects up front, that alone roughly halves peak memory on large reports. The per-service `pdf_generator.go` files in `kep/report-aggregator` and `stock/dayend-report-generator` are legacy, never use them as a reference. CSV generation via `pkg/csv.NewGenerator`.
- PDF layout tests: use `pdftest.CompareToSnapshot(t, actual, snapshotName)`, honours `UPDATE_SNAPSHOTS=true`. When changing or migrating a report, never accept new snapshots blind, render the PDF and check page count, extracted text and y positions. Layout bugs pass a casual eyeball.
- Translations: Canonical source is `domains/<domain>/translations/<module>/en_DEV.json`. Services additionally embed a copy at `domains/<domain>/services/<svc>/main/translations/<module>/en_DEV.json` (`//go:embed translations/` in `service.go`). Keep both files identical whenever adding or editing keys — there is no automated sync.
- Translation keys: Always reference the full key inline, e.g. `translations["ivm.backend.rsh-report-generator.rsh053.report.header.gi-no"]`. Never build keys by concatenation or a shared prefix/const (`const key = "...header."` plus `key + "gi-no"`). Concatenated keys break grep, so you cannot search for a key to find its usage or confirm it exists in the JSON. Missing keys silently return `""`, so a typo renders an empty label instead of failing.
- Interface & mocks: Declare service interface in `service.go`, mocks in `service_mocks_test.go`.
- Nower interface: Create a nower interface wrapping `time.Now()` for testability.
- Table-driven tests: Each case has `name`, `given` struct, `expected` struct.
- for paginated endpoint calls use paging.NewPager
- use fixture for endpoint proto structs, avoid wrapper fixture to an existing fixture, it is better use the existing one and adding field values to it. Never wrap another fixture inside of new fixture, use directly
- When providing draft story, always render it as markdown
- One suggestion, when you refactor stuff that is live, avoid modifying the unit tests in the same PR. That would ensure the new code works the same as the previous one.
- Adding new tests or test case is ok. Ask if it is live if not clear.
- Do not do unnecessary abstractions such one var extracted later to be used in one place, or small functions and so on.
- Follow the story, but the story is not the final authority: if it prescribes something wrong or unneeded (e.g. fields nothing reads), or the code contradicts it, say so and propose the correct solution before building it. Ask the engineer if needed.
- Test errors with errchecks, not hand-written status checks.
- Never silence a linter with an ignore comment. Fix the cause.
- When validating requests, JoinFieldViolations is called once in the return statement, no need to call for each validation.

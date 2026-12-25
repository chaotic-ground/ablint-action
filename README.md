# ablint-action

A GitHub Action that runs [ablint](https://github.com/chaotic-ground/ablint), a linter for
[Amber](https://amber-lang.com), and fails when it finds something.
It runs on Linux and macOS runners, x86_64 and arm64.
The steps are an Amber script, `src/lint.ab`, run by [amber-script-action](https://github.com/lens0021/amber-script-action).

## Usage

```yaml
- uses: actions/checkout@<sha>
- uses: chaotic-ground/ablint-action@<sha>
```

This lints every `.ab` file that git does not ignore, with the version of ablint that `.tool-versions`
names:

```text
ablint 0.1.0
```

Rules are set in the project's `ablint.toml`; see [ablint](https://github.com/chaotic-ground/ablint#rules).

## Inputs

| Input | Default | Description |
| --- | --- | --- |
| `ablint-version` | the `ablint` line of `.tool-versions`, else `latest` | Version to run, such as `0.1.0` |
| `paths` | every `.ab` file that git does not ignore | Files and directories to lint, one per line, relative to `working-directory` |
| `working-directory` | `.` | Where ablint runs, and `.tool-versions` and `ablint.toml` are looked up |
| `github-token` | `github.token` | Token for looking up the latest release |

Use at your own risk.

## License

Licensed under either of [Apache License 2.0](LICENSE-APACHE) or [MIT](LICENSE-MIT), at your option.

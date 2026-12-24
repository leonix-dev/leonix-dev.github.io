# Contributing

Contributions are welcome to every Leonix repository.

- [Contributing guide](https://github.com/Manish-1kumar/.github/blob/main/CONTRIBUTING.md) (planned for the
  organization repository): build, test setup, how to add a provider, and the pull request process.
- [Code of Conduct](https://github.com/Manish-1kumar/.github/blob/main/CODE_OF_CONDUCT.md)
- [Engineering standards](https://github.com/Manish-1kumar/.github/blob/main/docs/engineering-standards.md)

Each product repository has its own `CONTRIBUTING.md` with the exact commands for its databases:

- [DbRelay](https://github.com/Manish-1kumar/DbRelay/blob/main/CONTRIBUTING.md)
- [OnceGuard](https://github.com/Manish-1kumar/OnceGuard/blob/main/CONTRIBUTING.md)
- [HookShield](https://github.com/Manish-1kumar/HookShield/blob/main/CONTRIBUTING.md)

## Ground rules

- Tests run against real databases. Do not weaken a test to make it pass.
- New public APIs need XML documentation and a clear reason.
- Breaking changes need an ADR and a CHANGELOG entry with migration notes.
- Keep product boundaries: each library solves one problem, and optional integrations are separate packages.

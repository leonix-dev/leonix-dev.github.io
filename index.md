# Leonix documentation

**Focused, well-tested .NET libraries for reliable data and messaging.**

Leonix is a small family of independent libraries for the parts of distributed systems that are easy to get subtly
wrong: reliable messaging, duplicate-safe processing and trustworthy webhooks. Each library is MIT licensed, targets
.NET 10, and is tested against real databases.

| Project | What it does | Packages | Status |
|---|---|---|---|
| [DbRelay](content/dbrelay/getting-started.md) | Transactional outbox for Dapper and ADO.NET: PostgreSQL, SQL Server, Oracle, MySQL and MariaDB | `DbRelay`, `DbRelay.Abstractions`, and one package per database | 0.4.1 on NuGet |
| [OnceGuard](content/onceguard/getting-started.md) | Claim an idempotency key inside your own database transaction, so a message takes effect once | `Leonix.OnceGuard`, `Leonix.OnceGuard.PostgreSql`, `Leonix.OnceGuard.SqlServer` | Tested; not on NuGet yet |
| [HookShield](content/hookshield/getting-started.md) | Sign, send, verify and deduplicate webhooks (Standard Webhooks) with DbRelay and OnceGuard | `Leonix.HookShield`, `.AspNetCore`, `.OnceGuard`, `.DbRelay` | Prototype; not on NuGet yet |

## How they fit together

```text
Business write ──(same transaction)──> outbox row (DbRelay)
                                             │
                                    signed webhook (HookShield)
                                             │
                                             ▼
Receiver: verify signature ──> claim key (OnceGuard) ──> business write ──> next outbox row
                               (all in one transaction)
```

Each library works alone. Optional bridge packages connect them: `Leonix.HookShield.DbRelay` connects HookShield to
DbRelay, and `Leonix.HookShield.OnceGuard` connects HookShield to OnceGuard. There is no shared core package.

- [Patterns](docs/patterns.md): the outbox-plus-inbox pattern and reliable outgoing webhooks.
- [Roadmap](docs/roadmap.md): what is planned next.
- [Contributing](docs/contributing.md) and [Security](docs/security.md).

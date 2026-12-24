# Security

Report vulnerabilities privately through GitHub private vulnerability reporting on the affected repository. Do not open
a public issue.

- [DbRelay security policy](https://github.com/Manish-1kumar/DbRelay/blob/main/SECURITY.md)
- [OnceGuard security policy](https://github.com/Manish-1kumar/OnceGuard/blob/main/SECURITY.md)
- [HookShield security policy](https://github.com/Manish-1kumar/HookShield/blob/main/SECURITY.md)

## Summary

| Topic | Policy |
|---|---|
| Report | GitHub private vulnerability reporting only |
| Acknowledge | Within 7 days |
| Fix target | Critical within 14 days of confirmation; others in the next release |
| Disclosure | Coordinated advisory and CVE through GitHub Security Advisories |
| Supported versions | Before 1.0: the latest minor only. From 1.0: the latest minor and the previous minor for 6 months |

## Precautions in the libraries

- DbRelay never logs payloads or connection strings. Error text stored in the outbox is truncated.
- OnceGuard never logs idempotency key values; it logs the scope and a hash.
- HookShield error reasons never include the webhook secret.
- SQL is parameterized, and schema and table names are validated.
- NuGet audit warnings are errors in every build, and packages are published through Trusted Publishing (OIDC), without
  stored API keys.

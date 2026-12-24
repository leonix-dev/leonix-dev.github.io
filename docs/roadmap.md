# Roadmap

Leonix grows one product at a time. A new product needs evidence of demand and a gap that existing libraries do not
fill. See the decisions for details.

## Now

- **DbRelay**: 0.4.x is on NuGet. Next: drop `net9.0` in 0.5, keep `net8.0`, `net10.0` and `net11.0`. Further out:
  LISTEN/NOTIFY wake-ups, optional transport packages, management endpoints.
- **OnceGuard**: core, PostgreSQL and SQL Server providers are tested, including a 5 h 20 min chaos soak. Next: publish
  the first release, then ASP.NET Core Idempotency-Key support only if users ask for it.
- **HookShield**: prototype with signer, verifier, ASP.NET Core endpoint, DbRelay sender and OnceGuard replay
  protection. Next: publish the first release after OnceGuard.
- **Samples**: the `samples` repository has the OrderFlow sample over DbRelay, HookShield and OnceGuard.
- **Documentation**: this site, built from each product's docs and XML API comments.

## Not building

- **QueryLens**: no-go. N+1 and slow-query tools already cover the gap.
- **auditflow**: no-go. Audit.NET, database temporal tables and same-transaction Dapper audit libraries cover the
  problem.
- **HealthPulse, RetryFlow, CircuitLite**: not built. Polly, Microsoft.Extensions.Resilience and the ASP.NET Core
  health checks already solve them.

## Later

- Publish packages from the `leonix-dev` organization with Trusted Publishing.
- More OnceGuard providers (Oracle, MySQL/MariaDB) when users ask.
- More samples and performance reports.

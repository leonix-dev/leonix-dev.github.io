# Patterns

These pages show how the Leonix libraries solve common problems. Each pattern works with one product, or with two
products through a small optional bridge package.

## Outbox plus inbox in one transaction

A service writes a business row and a message in one database transaction (DbRelay). The receiver claims the
message's ID in its own transaction (OnceGuard), writes its effect, and enqueues the next message in the same
transaction.

```text
claim key (OnceGuard)  ->  write business row  ->  enqueue next message (DbRelay)  ->  commit
```

The key, the effect and the next message commit together, or none of them does. A redelivered message is skipped. A
crash rolls everything back, so the retry is processed normally.

- Full guide: [Outbox plus inbox in one transaction](../content/dbrelay/outbox-plus-inbox.md)
- Hand-rolled version without OnceGuard: `samples/IdempotentConsumer.Sample` in the DbRelay repository
- A full order flow sample across DbRelay, HookShield and OnceGuard: the `samples` repository (`Manish-1kumar/samples`)

## Reliable outgoing webhooks

A service enqueues a webhook message in the same transaction as its business write. DbRelay delivers it, and
`Leonix.HookShield.DbRelay` signs and sends it as a Standard Webhooks request. The webhook ID is the outbox message ID,
so it stays the same on every retry.

- Sender and receiver setup: [HookShield getting started](../content/hookshield/getting-started.md)
- Delivery outcomes, retries and `Retry-After`: [HookShield configuration](../content/hookshield/configuration.md)

## Webhook replay protection

`Leonix.HookShield.OnceGuard` verifies the signature, claims the `webhook-id` with OnceGuard in a database transaction,
and runs your handler inside that transaction. A duplicate returns `204` and does not run the handler. The same ID
with a different payload returns `409`.

- Replay protection details: [HookShield reliability](../content/hookshield/reliability.md)
- Key retention, cleanup and schema: [OnceGuard getting started](../content/onceguard/getting-started.md)

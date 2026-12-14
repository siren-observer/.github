<div align="center">

**English** · [简体中文](https://github.com/siren-observer/.github/blob/main/profile/README.zh-CN.md)

# Siren

**Correlation and notification, with evidence you can inspect.**

[Product and customer evidence](https://siren-observer.github.io/observability-gitops/) · [Source and contracts](https://github.com/siren-observer/observability-gitops) · [Releases](https://github.com/siren-observer/observability-gitops/releases)

</div>

Siren is an independent observability product organization. Re8ch and Atlantic
are customers. Product contracts, native component interfaces and releases stay
separate from customer-specific configuration, credentials and installation
receipts.

Siren connects the evidence behind an operational event: what signals relate,
why a notification was routed, what the provider accepted, and whether an
attributed human ACK or recovery was actually observed. A log line, accepted
webhook, alert group or successful deployment does not establish all of those
facts.

| Component | Responsibility | Callable interface |
| --- | --- | --- |
| Grafana and telemetry providers | Exploration, metrics/log/trace queries and cross-signal navigation | Upstream native MCP, CLI and HTTP interfaces |
| Alertmanager | Alert grouping, inhibition, silences and receiver routing | Native alerting interfaces |
| IncidentRelay | On-call delivery, escalation and attributed incident actions | The installed upstream's qualified native API/UI |
| Secretary | Interaction evidence, notification facts and declared/observed route differences | Component Rust client and the same OpenAPI contract served through Scalar |
| Observability GitOps | Reviewed product integration, immutable delivery references and customer evidence | [Native access contract](https://github.com/siren-observer/observability-gitops/blob/main/docs/native-data-access.md) |

IncidentRelay and Secretary are Siren components. Siren reuses existing native
interfaces instead of adding another umbrella CLI, event store or notification
scheduler. The [component boundary](https://github.com/siren-observer/observability-gitops/blob/main/docs/siren-product-boundary.md)
keeps those responsibilities explicit.

## Customers

| Customer | Native installation | Native reconcile | Live data read |
| --- | --- | --- | --- |
| **Re8ch** | [![Re8ch installation](https://img.shields.io/endpoint?url=https%3A%2F%2Fsiren-observer.github.io%2Fobservability-gitops%2Fcustomer-status%2Fre8ch-installation.json)](https://siren-observer.github.io/observability-gitops/customer-status/index.json) | [![Re8ch reconcile](https://img.shields.io/endpoint?url=https%3A%2F%2Fsiren-observer.github.io%2Fobservability-gitops%2Fcustomer-status%2Fre8ch-reconcile.json)](https://siren-observer.github.io/observability-gitops/customer-status/index.json) | [![Re8ch live-read](https://img.shields.io/endpoint?url=https%3A%2F%2Fsiren-observer.github.io%2Fobservability-gitops%2Fcustomer-status%2Fre8ch-live-read.json)](https://siren-observer.github.io/observability-gitops/customer-status/index.json) |
| **Atlantic** | [![Atlantic installation](https://img.shields.io/endpoint?url=https%3A%2F%2Fsiren-observer.github.io%2Fobservability-gitops%2Fcustomer-status%2Fatlantic-installation.json)](https://siren-observer.github.io/observability-gitops/customer-status/index.json) | [![Atlantic reconcile](https://img.shields.io/endpoint?url=https%3A%2F%2Fsiren-observer.github.io%2Fobservability-gitops%2Fcustomer-status%2Fatlantic-reconcile.json)](https://siren-observer.github.io/observability-gitops/customer-status/index.json) | [![Atlantic live-read](https://img.shields.io/endpoint?url=https%3A%2F%2Fsiren-observer.github.io%2Fobservability-gitops%2Fcustomer-status%2Fatlantic-live-read.json)](https://siren-observer.github.io/observability-gitops/customer-status/index.json) |

Each badge names its qualified component scope. Missing native evidence remains
**unknown**; old evidence becomes **stale**. Installation, a reconcile result and
current authenticated data reads are independent claims. Legacy customer
GitOps delivery is shown separately in the product repository, never promoted
to an independent native installation claim.

The [customer evidence contract](https://github.com/siren-observer/observability-gitops/blob/main/customers/README.md)
and [published summary](https://siren-observer.github.io/observability-gitops/customer-status/index.json)
explain what the badges actually establish. No raw telemetry or customer
resource mapping is published here.

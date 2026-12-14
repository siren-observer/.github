<div align="center">

[English](https://github.com/siren-observer) · **简体中文**

# Siren

**关联与通知，附带可以检视的证据。**

[产品与客户证据](https://siren-observer.github.io/observability-gitops/) · [源码与契约](https://github.com/siren-observer/observability-gitops) · [发布](https://github.com/siren-observer/observability-gitops/releases)

</div>

Siren 是一个独立的可观测产品组织。Re8ch 和 Atlantic 是客户。产品契约、原生组件接口和发布，与客户特定的配置、凭据和安装回执保持分离。

Siren 把一次运维事件背后的证据串联起来：哪些信号相互关联，通知为何被这样路由，提供方接受了什么，以及是否真的观察到了有归属的人工 ACK 或恢复。一行日志、一次被接受的 webhook、一个告警分组或一次成功的部署，都不足以确立上述全部事实。

| 组件 | 职责 | 可调用接口 |
| --- | --- | --- |
| Grafana 与遥测提供方 | 探索，指标/日志/链路查询，跨信号导航 | 上游原生 MCP、CLI 和 HTTP 接口 |
| Alertmanager | 告警分组、抑制、静默和接收方路由 | 原生告警接口 |
| IncidentRelay | 值班投递、升级和有归属的事件操作 | 已安装上游版本中经过验证的原生 API/UI |
| Secretary | 交互证据、通知事实，以及声明路由与观测路由的差异 | 组件 Rust 客户端，以及通过 Scalar 提供的同一份 OpenAPI 契约 |
| Observability GitOps | 经评审的产品集成、不可变交付引用和客户证据 | [原生访问契约](https://github.com/siren-observer/observability-gitops/blob/main/docs/native-data-access.md) |

IncidentRelay 和 Secretary 是 Siren 的组件。Siren 复用现有的原生接口，而不是再增加一个总括 CLI、事件存储或通知调度器。[组件边界](https://github.com/siren-observer/observability-gitops/blob/main/docs/siren-product-boundary.md)让这些职责保持明确。

## 客户

| 客户 | 原生安装 | 原生协调（reconcile） | 实时数据读取 |
| --- | --- | --- | --- |
| **Re8ch** | [![Re8ch installation](https://img.shields.io/endpoint?url=https%3A%2F%2Fsiren-observer.github.io%2Fobservability-gitops%2Fcustomer-status%2Fre8ch-installation.json)](https://siren-observer.github.io/observability-gitops/customer-status/index.json) | [![Re8ch reconcile](https://img.shields.io/endpoint?url=https%3A%2F%2Fsiren-observer.github.io%2Fobservability-gitops%2Fcustomer-status%2Fre8ch-reconcile.json)](https://siren-observer.github.io/observability-gitops/customer-status/index.json) | [![Re8ch live-read](https://img.shields.io/endpoint?url=https%3A%2F%2Fsiren-observer.github.io%2Fobservability-gitops%2Fcustomer-status%2Fre8ch-live-read.json)](https://siren-observer.github.io/observability-gitops/customer-status/index.json) |
| **Atlantic** | [![Atlantic installation](https://img.shields.io/endpoint?url=https%3A%2F%2Fsiren-observer.github.io%2Fobservability-gitops%2Fcustomer-status%2Fatlantic-installation.json)](https://siren-observer.github.io/observability-gitops/customer-status/index.json) | [![Atlantic reconcile](https://img.shields.io/endpoint?url=https%3A%2F%2Fsiren-observer.github.io%2Fobservability-gitops%2Fcustomer-status%2Fatlantic-reconcile.json)](https://siren-observer.github.io/observability-gitops/customer-status/index.json) | [![Atlantic live-read](https://img.shields.io/endpoint?url=https%3A%2F%2Fsiren-observer.github.io%2Fobservability-gitops%2Fcustomer-status%2Fatlantic-live-read.json)](https://siren-observer.github.io/observability-gitops/customer-status/index.json) |

每个徽章都标明其限定的组件范围。缺少原生证据时保持 **unknown**；证据过旧则变为 **stale**。安装、一次 reconcile 结果和当前经认证的数据读取是彼此独立的声明。旧版客户 GitOps 交付单独显示在产品仓库中，绝不会被提升为独立的原生安装声明。

[客户证据契约](https://github.com/siren-observer/observability-gitops/blob/main/customers/README.md)和[已发布摘要](https://siren-observer.github.io/observability-gitops/customer-status/index.json)说明了这些徽章实际能证明什么。这里不发布任何原始遥测数据或客户资源映射。

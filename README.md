# PostgreSQL Logical Replication Setup

This project sets up PostgreSQL logical replication with publisher and subscriber instances in a Kubernetes cluster using Kind.

## Topology

```
┌─────────────────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                            Kind Cluster                                                    │
├─────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────────────────────────────────────────┐ │
│  │                              postgres-databases Namespace                                                │ │
│  │                                                                                                         │ │
│  │  ┌─────────────────────────────────────┐        ┌─────────────────────────────────────────────────────────┐ │
│  │  │   Publisher Side                    │        │   Subscriber Side                                      │ │
│  │  │                                     │        │                                                         │ │
│  │  │  ┌─────────────────────────────────┐ │        │  ┌─────────────────────────────────────────────────────┐ │ │
│  │  │  │ postgres-service (ClusterIP)     │ │        │  │ postgres-subscriber-service (ClusterIP)          │ │ │
│  │  │  │                                 │ │        │  │                                                     │ │ │
│  │  │  │ Port: 5432                      │ │        │  │ Port: 5432                                         │ │ │
│  │  │  │                                │ │        │  │                                                     │ │ │
│  │  │  │ ▼                              │ │        │  │ ▼                                                   │ │ │
│  │  │  │ ┌─────────────────────────────┐ │ │        │  │ ┌─────────────────────────────────────────────────┐ │ │
│  │  │  │ │    postgres-publisher-0     │ │ │        │  │ │    postgres-subscriber-0                       │ │ │
│  │  │  │ │        (StatefulSet)        │ │ │        │  │ │          (StatefulSet)                         │ │ │
│  │  │  │ │                             │ │ │        │  │ │                                                 │ │ │
│  │  │  │ │ ┌─────────────────────────┐ │ │ │        │  │ │ ┌─────────────────────────────────────────────┐ │ │ │
│  │  │  │ │ │   PostgreSQL Container   │ │ │ │        │  │ │ │   PostgreSQL Container                      │ │ │ │
│  │  │  │ │ │                         │ │ │ │        │  │ │ │                                               │ │ │ │
│  │  │  │ │ │ ┌─────────┐ ┌─────────┐  │ │ │ │        │  │ │ │ ┌─────────┐ ┌─────────┐ ┌─────────┐         │ │ │ │
│  │  │  │ │ │ │Database │ │Database │  │ │ │ │        │  │ │ │ │Database │ │Database │ │Database │         │ │ │ │
│  │  │  │ │ │ │  "aa"   │ │  "bb"   │  │ │ │ │        │  │ │ │ │  "aa"   │ │  "bb"   │ │  "cc"   │         │ │ │ │
│  │  │  │ │ │ │         │ │         │  │ │ │ │        │  │ │ │ │         │ │         │ │         │         │ │ │ │
│  │  │  │ │ │ │Owner:   │ │Owner:   │  │ │ │ │        │  │ │ │ │Owner:   │ │Owner:   │ │Owner:   │         │ │ │ │
│  │  │  │ │ │ │postgres │ │postgres │  │ │ │ │        │  │ │ │ │postgres │ │postgres │ │postgres │         │ │ │ │
│  │  │  │ │ │ │Pass:    │ │Pass:    │  │ │ │ │        │  │ │ │ │Pass:    │ │Pass:    │ │Pass:    │         │ │ │ │
│  │  │  │ │ │ │postgres │ │postgres │  │ │ │ │        │  │ │ │ │postgres │ │postgres │ │postgres │         │ │ │ │
│  │  │  │ │ │ └─────────┘ └─────────┘  │ │ │ │        │  │ │ │ └─────────┘ └─────────┘ └─────────┘         │ │ │ │
│  │  │  │ │ │                         │ │ │ │        │  │ │ │                                               │ │ │ │
│  │  │  │ │ │      Storage (1Gi)      │ │ │ │        │  │ │ │                Storage (1Gi)                 │ │ │ │
│  │  │  │ │ └─────────────────────────┘ │ │ │        │  │ │ └─────────────────────────────────────────────┘ │ │ │
│  │  │  │ └─────────────────────────────┘ │ │        │  │ └─────────────────────────────────────────────────┘ │ │
│  │  │ └─────────────────────────────────┘ │        │  └─────────────────────────────────────────────────────┘ │
│  │ └─────────────────────────────────────┘        │                                                         │ │
│  │                                         │        │                                                         │ │
│  └─────────────────────────────────────────────────┴─────────────────────────────────────────────────────────┘ │
│                                                                                                             │
└─────────────────────────────────────────────────────────────────────────────────────────────────────────────┘

Node Distribution:
┌─────────────────────────────────┐  ┌─────────────────────────────────┐  ┌─────────────────────────────────┐
│     Control Plane                │  │         Worker                   │  │         Worker                   │
│     (172.18.0.2)                 │  │         (172.18.0.3)             │  │         (172.18.0.5)             │
│                                 │  │                                 │  │                                 │
│  ┌─────────────────────────────┐ │  │                                 │  │  ┌─────────────────────────────┐ │
│  │ System Pods                  │ │  │                                 │  │  │ postgres-subscriber-0      │ │
│  │ (CoreDNS, etcd, etc.)        │ │  │                                 │  │  │ (10.244.1.3)               │ │
│  └─────────────────────────────┘ │  │                                 │  │  └─────────────────────────────┘ │
│  ┌─────────────────────────────┐ │  │                                 │  │                                 │
│  │ postgres-publisher-0        │ │  │                                 │  │                                 │
│  │ (10.244.2.3)                │ │  │                                 │  │                                 │
│  └─────────────────────────────┘ │  │                                 │  │                                 │
└─────────────────────────────────┘  └─────────────────────────────────┘  └─────────────────────────────────┘

                                    ┌─────────────────────────────────┐
                                    │         Worker                   │
                                    │         (172.18.0.4)             │
                                    │                                 │
                                    │                                 │
                                    │                                 │
                                    │                                 │
                                    │                                 │
                                    │                                 │
                                    └─────────────────────────────────┘
```

## Configuration

### Kind Cluster
- **Name**: localpg-cluster
- **Nodes**: 1 control-plane + 3 workers
- **Kubernetes Version**: v1.34.0
- **Container Runtime**: containerd

### PostgreSQL Instances
- **Image**: postgres:17
- **User**: postgres
- **Password**: postgres
- **WAL Level**: logical (for replication)
- **Max Replication Slots**: 10
- **Max WAL Senders**: 10
- **Storage**: 1Gi persistent volume per instance

**Publisher**: 
- **Service**: postgres-service.postgres-databases.svc.cluster.local:5432
- **Databases**: aa, bb (both owned by postgres user)

**Subscriber**:
- **Service**: postgres-subscriber-service.postgres-databases.svc.cluster.local:5432
- **Databases**: aa, bb, cc (all owned by postgres user)
- cc is a coordinator that allows access to aa and bb together via local FDW and enables cross database joins


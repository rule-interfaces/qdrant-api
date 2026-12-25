public import Qdrant_Types

extension Qdrant {
    public struct Path: Sendable {
        let contract: QdrantContracts.API

        public init(_ api: QdrantContracts.API) { contract = api }
    }
}

extension Qdrant.Path {
    public var collections: Qdrant.Path.Collections { .init(contract: contract) }

    public var telemetry: Qdrant.Path.Telemetry { .init(contract: contract) }

    public var metrics: Qdrant.Path.Metrics { .init(contract: contract) }

    public var healthz: Qdrant.Path.Healthz { .init(contract: contract) }

    public var livez: Qdrant.Path.Livez { .init(contract: contract) }

    public var readyz: Qdrant.Path.Readyz { .init(contract: contract) }

    public var issues: Qdrant.Path.Issues { .init(contract: contract) }

    public var cluster: Qdrant.Path.Cluster { .init(contract: contract) }

    public var quotas: Qdrant.Path.Quotas { .init(contract: contract) }

    public var aliases: Qdrant.Path.Aliases { .init(contract: contract) }

    public var snapshots: Qdrant.Path.Snapshots { .init(contract: contract) }

    public func collection(_ collectionName: String) -> Qdrant.Path.Collection { .init(contract: contract, collectionName: collectionName) }

    public func snapshot(_ snapshotName: String) -> Qdrant.Path.Snapshot { .init(contract: contract, snapshotName: snapshotName) }

    public func get() async throws(Qdrant.Failure) -> Qdrant.VersionInfo { try await self.contract.get() }
}

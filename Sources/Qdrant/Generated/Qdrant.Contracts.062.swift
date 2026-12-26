public import Qdrant_Types

extension Qdrant.Path.Cluster.Settings {
    public struct SharedIndexing: Sendable {
        package let contract: QdrantContracts.API
    }
}

extension Qdrant.Path.Cluster.Settings {
    public var sharedIndexing: Qdrant.Path.Cluster.Settings.SharedIndexing { .init(contract: contract) }
}

extension Qdrant.Path.Cluster.Settings.SharedIndexing {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Cluster.Settings.SharedIndexing.Reply.Get { try await self.contract.cluster.settings.sharedIndexing.get() }

    public func replace(
        _ query: QdrantContracts.API.Cluster.Settings.SharedIndexing.Request.ReplaceQuery,
        _ request: QdrantContracts.API.Cluster.Settings.SharedIndexing.Request.Replace
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Cluster.Settings.SharedIndexing.Reply.Replace {
        try await self.contract.cluster.settings.sharedIndexing.replace(query, request)
    }
}

public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Cluster: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection {
    public var cluster: Qdrant.Path.Collection.Cluster { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Cluster {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Cluster.Reply.Get { try await self.contract.collections.cluster.get(collectionName: self.collectionName) }

    public func create(
        _ query: QdrantContracts.API.Collections.Cluster.Request.CreateQuery,
        _ request: Qdrant.ClusterOperations
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Cluster.Reply.Create {
        try await self.contract.collections.cluster.create(collectionName: self.collectionName, query, request)
    }
}

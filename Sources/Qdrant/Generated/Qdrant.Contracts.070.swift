public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Shards: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection {
    public var shards: Qdrant.Path.Collection.Shards { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Shards {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Reply.Get { try await self.contract.collections.shards.get(collectionName: self.collectionName) }

    public func replace(
        _ query: QdrantContracts.API.Collections.Shards.Request.ReplaceQuery,
        _ request: QdrantContracts.API.Collections.Shards.Request.Replace
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Reply.Replace {
        try await self.contract.collections.shards.replace(collectionName: self.collectionName, query, request)
    }
}

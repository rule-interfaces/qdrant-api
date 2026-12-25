public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Shards: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection.Shards {
    public var delete: Qdrant.Path.Collection.Shards.Delete { .init(contract: contract, collectionName: collectionName) }

    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Reply.Get { try await self.contract.collections.shards.get(collectionName: self.collectionName) }

    public func replace(
        _ query: QdrantContracts.API.Collections.Shards.Request.ReplaceQuery,
        _ request: QdrantContracts.API.Collections.Shards.Request.Replace
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Reply.Replace {
        try await self.contract.collections.shards.replace(collectionName: self.collectionName, query, request)
    }
}

public import Qdrant_Types

extension Qdrant.Path.Collection.Shards {
    public struct Delete: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection.Shards.Delete {
    public func create(
        _ query: QdrantContracts.API.Collections.Shards.Delete.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Shards.Delete.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Delete.Reply.Create {
        try await self.contract.collections.shards.delete.create(collectionName: self.collectionName, query, request)
    }
}

public import Qdrant_Types

extension Qdrant.Path.Collection.Shards {
    public struct Delete: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Shards {
    public var delete: Qdrant.Path.Collection.Shards.Delete { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Shards.Delete {
    public func create(shardKey: Qdrant.ShardKey, timeout: Int64? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Delete.Reply.Create {
        try await self.contract.collections.shards.delete.create(
            collectionName: self.collectionName,
            QdrantContracts.API.Collections.Shards.Delete.Request.CreateQuery(timeout: timeout),
            QdrantContracts.API.Collections.Shards.Delete.Request.Create(shardKey: shardKey)
        )
    }
}

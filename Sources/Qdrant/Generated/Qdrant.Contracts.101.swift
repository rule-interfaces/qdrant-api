public import HTTP
public import HTTP_Router_Reply
public import Qdrant_Types

extension Qdrant.Path.Collection.Shard {
    public struct Snapshots: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
        package let shardId: Int64
    }
}

extension Qdrant.Path.Collection.Shard {
    public var snapshots: Qdrant.Path.Collection.Shard.Snapshots { .init(contract: contract, collectionName: collectionName, shardId: shardId) }
}

extension Qdrant.Path.Collection.Shard.Snapshots {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Snapshots.Reply.GetCollectionNameShardId {
        try await self.contract.collections.shards.snapshots.get(collectionName: self.collectionName, shardId: self.shardId)
    }

    public func create(wait: Bool? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Snapshots.Reply.CreateReply {
        try await self.contract.collections.shards.snapshots.create(
            collectionName: self.collectionName,
            shardId: self.shardId,
            QdrantContracts.API.Collections.Shards.Snapshots.Request.CreateQuery(wait: wait)
        ).body
    }

    public func createReply(wait: Bool? = nil) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Collections.Shards.Snapshots.Reply.CreateReply> {
        try await self.contract.collections.shards.snapshots.create(
            collectionName: self.collectionName,
            shardId: self.shardId,
            QdrantContracts.API.Collections.Shards.Snapshots.Request.CreateQuery(wait: wait)
        )
    }
}

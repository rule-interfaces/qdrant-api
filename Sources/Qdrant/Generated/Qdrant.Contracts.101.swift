public import HTTP
public import HTTP_Router_Reply
public import Qdrant_Types

extension Qdrant.Path.Collection.Shard {
    public struct Snapshots: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
        let shardId: Int64
    }
}

extension Qdrant.Path.Collection.Shard.Snapshots {
    public var upload: Qdrant.Path.Collection.Shard.Snapshots.Upload { .init(contract: contract, collectionName: collectionName, shardId: shardId) }

    public var recover: Qdrant.Path.Collection.Shard.Snapshots.Recover { .init(contract: contract, collectionName: collectionName, shardId: shardId) }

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

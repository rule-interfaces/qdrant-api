public import HTTP
public import HTTP_Router_Reply
public import Qdrant_Types

extension Qdrant.Path.Collection.Shard.Snapshots {
    public struct Recover: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
        package let shardId: Int64
    }
}

extension Qdrant.Path.Collection.Shard.Snapshots {
    public var recover: Qdrant.Path.Collection.Shard.Snapshots.Recover { .init(contract: contract, collectionName: collectionName, shardId: shardId) }
}

extension Qdrant.Path.Collection.Shard.Snapshots.Recover {
    public func replace(
        location: Qdrant.ShardSnapshotLocation,
        wait: Bool? = nil,
        priority: QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority? = nil,
        checksum: String? = nil,
        apiKey: String? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.ReplaceReply {
        try await self.contract.collections.shards.snapshots.recover.replace(
            collectionName: self.collectionName,
            shardId: self.shardId,
            QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.ReplaceQuery(wait: wait),
            QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace(location: location, priority: priority, checksum: checksum, apiKey: apiKey)
        ).body
    }

    public func replaceReply(
        location: Qdrant.ShardSnapshotLocation,
        wait: Bool? = nil,
        priority: QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace.Priority? = nil,
        checksum: String? = nil,
        apiKey: String? = nil
    ) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.ReplaceReply> {
        try await self.contract.collections.shards.snapshots.recover.replace(
            collectionName: self.collectionName,
            shardId: self.shardId,
            QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.ReplaceQuery(wait: wait),
            QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace(location: location, priority: priority, checksum: checksum, apiKey: apiKey)
        )
    }
}

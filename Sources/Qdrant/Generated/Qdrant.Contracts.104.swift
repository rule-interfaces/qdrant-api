public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Qdrant_Types

extension Qdrant.Path.Collection.Shard {
    public struct SnapshotStep: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
        let shardId: Int64
        let snapshotName: String
    }
}

extension Qdrant.Path.Collection.Shard.SnapshotStep {
    public func get() async throws(Qdrant.Failure) -> [Byte] {
        try await self.contract.collections.shards.snapshots.get(collectionName: self.collectionName, shardId: self.shardId, snapshotName: self.snapshotName)
    }

    public func delete(wait: Bool? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Snapshots.Reply.DeleteReply {
        try await self.contract.collections.shards.snapshots.delete(
            collectionName: self.collectionName,
            shardId: self.shardId,
            snapshotName: self.snapshotName,
            QdrantContracts.API.Collections.Shards.Snapshots.Request.DeleteQuery(wait: wait)
        ).body
    }

    public func deleteReply(wait: Bool? = nil) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Collections.Shards.Snapshots.Reply.DeleteReply> {
        try await self.contract.collections.shards.snapshots.delete(
            collectionName: self.collectionName,
            shardId: self.shardId,
            snapshotName: self.snapshotName,
            QdrantContracts.API.Collections.Shards.Snapshots.Request.DeleteQuery(wait: wait)
        )
    }
}

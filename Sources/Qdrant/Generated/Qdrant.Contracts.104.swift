public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Qdrant_Types

extension Qdrant.Path.Collection.Shard {
    public struct SnapshotStep: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
        package let shardId: Int64
        package let snapshotName: String
    }
}

extension Qdrant.Path.Collection.Shard {
    public func snapshot(_ snapshotName: String) -> Qdrant.Path.Collection.Shard.SnapshotStep {
        .init(contract: contract, collectionName: collectionName, shardId: shardId, snapshotName: snapshotName)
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

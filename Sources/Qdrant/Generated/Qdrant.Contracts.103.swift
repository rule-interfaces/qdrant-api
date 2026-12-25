public import HTTP
public import HTTP_Router_Reply
public import Qdrant_Types

extension Qdrant.Path.Collection.Shard.Snapshots {
    public struct Recover: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
        let shardId: Int64
    }
}

extension Qdrant.Path.Collection.Shard.Snapshots.Recover {
    public func replace(
        _ query: QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.ReplaceQuery,
        _ request: QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.ReplaceReply {
        try await self.contract.collections.shards.snapshots.recover.replace(collectionName: self.collectionName, shardId: self.shardId, query, request).body
    }

    public func replaceReply(
        _ query: QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.ReplaceQuery,
        _ request: QdrantContracts.API.Collections.Shards.Snapshots.Recover.Request.Replace
    ) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Collections.Shards.Snapshots.Recover.Reply.ReplaceReply> {
        try await self.contract.collections.shards.snapshots.recover.replace(collectionName: self.collectionName, shardId: self.shardId, query, request)
    }
}

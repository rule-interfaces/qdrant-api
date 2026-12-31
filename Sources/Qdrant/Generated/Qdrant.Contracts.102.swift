public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import Qdrant_Types

extension Qdrant.Path.Collection.Shard.Snapshots {
    public struct Upload: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
        package let shardId: Int64
    }
}

extension Qdrant.Path.Collection.Shard.Snapshots {
    public var upload: Qdrant.Path.Collection.Shard.Snapshots.Upload { .init(contract: contract, collectionName: collectionName, shardId: shardId) }
}

extension Qdrant.Path.Collection.Shard.Snapshots.Upload {
    public func create(
        wait: Bool? = nil,
        priority: QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery.Priority? = nil,
        checksum: String? = nil,
        snapshot: HTTP.Body.Multipart.File? = nil
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply.CreateReply {
        try await self.contract.collections.shards.snapshots.upload.create(
            collectionName: self.collectionName,
            shardId: self.shardId,
            QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery(wait: wait, priority: priority, checksum: checksum),
            QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.Create(snapshot: snapshot)
        ).body
    }

    public func createReply(
        wait: Bool? = nil,
        priority: QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery.Priority? = nil,
        checksum: String? = nil,
        snapshot: HTTP.Body.Multipart.File? = nil
    ) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Collections.Shards.Snapshots.Upload.Reply.CreateReply> {
        try await self.contract.collections.shards.snapshots.upload.create(
            collectionName: self.collectionName,
            shardId: self.shardId,
            QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.CreateQuery(wait: wait, priority: priority, checksum: checksum),
            QdrantContracts.API.Collections.Shards.Snapshots.Upload.Request.Create(snapshot: snapshot)
        )
    }
}

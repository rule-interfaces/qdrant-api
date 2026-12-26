public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Snapshot: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
        package let snapshotName: String
    }
}

extension Qdrant.Path.Collection {
    public func snapshot(_ snapshotName: String) -> Qdrant.Path.Collection.Snapshot { .init(contract: contract, collectionName: collectionName, snapshotName: snapshotName) }
}

extension Qdrant.Path.Collection.Snapshot {
    public func get() async throws(Qdrant.Failure) -> [Byte] { try await self.contract.collections.snapshots.get(collectionName: self.collectionName, snapshotName: self.snapshotName) }

    public func delete(wait: Bool? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Snapshots.Reply.DeleteReply {
        try await self.contract.collections.snapshots.delete(
            collectionName: self.collectionName,
            snapshotName: self.snapshotName,
            QdrantContracts.API.Collections.Snapshots.Request.DeleteQuery(wait: wait)
        ).body
    }

    public func deleteReply(wait: Bool? = nil) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Collections.Snapshots.Reply.DeleteReply> {
        try await self.contract.collections.snapshots.delete(
            collectionName: self.collectionName,
            snapshotName: self.snapshotName,
            QdrantContracts.API.Collections.Snapshots.Request.DeleteQuery(wait: wait)
        )
    }
}

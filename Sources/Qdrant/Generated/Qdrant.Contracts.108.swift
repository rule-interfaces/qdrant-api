public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Qdrant_Types

extension Qdrant.Path {
    public struct Snapshot: Sendable {
        package let contract: QdrantContracts.API
        package let snapshotName: String
    }
}

extension Qdrant.Path {
    public func snapshot(_ snapshotName: String) -> Qdrant.Path.Snapshot { .init(contract: contract, snapshotName: snapshotName) }
}

extension Qdrant.Path.Snapshot {
    public func get() async throws(Qdrant.Failure) -> [Byte] { try await self.contract.snapshots.get(snapshotName: self.snapshotName) }

    public func delete(wait: Bool? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Snapshots.Reply.DeleteReply {
        try await self.contract.snapshots.delete(snapshotName: self.snapshotName, QdrantContracts.API.Snapshots.Request.DeleteQuery(wait: wait)).body
    }

    public func deleteReply(wait: Bool? = nil) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Snapshots.Reply.DeleteReply> {
        try await self.contract.snapshots.delete(snapshotName: self.snapshotName, QdrantContracts.API.Snapshots.Request.DeleteQuery(wait: wait))
    }
}

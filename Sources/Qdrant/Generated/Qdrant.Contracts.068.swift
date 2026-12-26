public import HTTP
public import HTTP_Router_Reply
public import Qdrant_Types

extension Qdrant.Path {
    public struct Snapshots: Sendable {
        package let contract: QdrantContracts.API
    }
}

extension Qdrant.Path {
    public var snapshots: Qdrant.Path.Snapshots { .init(contract: contract) }
}

extension Qdrant.Path.Snapshots {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Snapshots.Reply.Get { try await self.contract.snapshots.get() }

    public func create(wait: Bool? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Snapshots.Reply.CreateReply {
        try await self.contract.snapshots.create(QdrantContracts.API.Snapshots.Request.CreateQuery(wait: wait)).body
    }

    public func createReply(wait: Bool? = nil) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Snapshots.Reply.CreateReply> {
        try await self.contract.snapshots.create(QdrantContracts.API.Snapshots.Request.CreateQuery(wait: wait))
    }
}

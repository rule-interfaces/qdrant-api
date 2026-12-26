public import HTTP
public import HTTP_Router_Reply
public import Qdrant_Types

extension Qdrant.Path.Collection {
    public struct Snapshots: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection {
    public var snapshots: Qdrant.Path.Collection.Snapshots { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Snapshots {
    public func get() async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Snapshots.Reply.GetCollectionName {
        try await self.contract.collections.snapshots.get(collectionName: self.collectionName)
    }

    public func create(wait: Bool? = nil) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Snapshots.Reply.CreateReply {
        try await self.contract.collections.snapshots.create(collectionName: self.collectionName, QdrantContracts.API.Collections.Snapshots.Request.CreateQuery(wait: wait)).body
    }

    public func createReply(wait: Bool? = nil) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Collections.Snapshots.Reply.CreateReply> {
        try await self.contract.collections.snapshots.create(collectionName: self.collectionName, QdrantContracts.API.Collections.Snapshots.Request.CreateQuery(wait: wait))
    }
}

public import HTTP
public import HTTP_Router_Reply
public import Qdrant_Types

extension Qdrant.Path.Collection.Snapshots {
    public struct Upload: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Snapshots {
    public var upload: Qdrant.Path.Collection.Snapshots.Upload { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Snapshots.Upload {
    public func create(
        _ query: QdrantContracts.API.Collections.Snapshots.Upload.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Snapshots.Upload.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Snapshots.Upload.Reply.CreateReply {
        try await self.contract.collections.snapshots.upload.create(collectionName: self.collectionName, query, request).body
    }

    public func createReply(
        _ query: QdrantContracts.API.Collections.Snapshots.Upload.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Snapshots.Upload.Request.Create
    ) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Collections.Snapshots.Upload.Reply.CreateReply> {
        try await self.contract.collections.snapshots.upload.create(collectionName: self.collectionName, query, request)
    }
}

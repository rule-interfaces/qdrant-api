public import HTTP
public import HTTP_Router_Reply
public import Qdrant_Types

extension Qdrant.Path.Collection.Snapshots {
    public struct Recover: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection.Snapshots.Recover {
    public func replace(
        _ query: QdrantContracts.API.Collections.Snapshots.Recover.Request.ReplaceQuery,
        _ request: QdrantContracts.API.Collections.Snapshots.Recover.Request.Replace
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Snapshots.Recover.Reply.ReplaceReply {
        try await self.contract.collections.snapshots.recover.replace(collectionName: self.collectionName, query, request).body
    }

    public func replaceReply(
        _ query: QdrantContracts.API.Collections.Snapshots.Recover.Request.ReplaceQuery,
        _ request: QdrantContracts.API.Collections.Snapshots.Recover.Request.Replace
    ) async throws(Qdrant.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, QdrantContracts.API.Collections.Snapshots.Recover.Reply.ReplaceReply> {
        try await self.contract.collections.snapshots.recover.replace(collectionName: self.collectionName, query, request)
    }
}

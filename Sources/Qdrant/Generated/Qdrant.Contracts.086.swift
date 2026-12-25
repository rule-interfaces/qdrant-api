public import Qdrant_Types

extension Qdrant.Path.Collection.Points.Payload {
    public struct Delete: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Payload.Delete {
    public func create(
        _ query: QdrantContracts.API.Collections.Points.Payload.Delete.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Points.Payload.Delete.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Payload.Delete.Reply.Create {
        try await self.contract.collections.points.payload.delete.create(collectionName: self.collectionName, query, request)
    }
}

public import Qdrant_Types

extension Qdrant.Path.Collection.Points.Payload {
    public struct Clear: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Payload.Clear {
    public func create(
        _ query: QdrantContracts.API.Collections.Points.Payload.Clear.Request.CreateQuery,
        _ request: Qdrant.PointsSelector
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Payload.Clear.Reply.Create {
        try await self.contract.collections.points.payload.clear.create(collectionName: self.collectionName, query, request)
    }
}

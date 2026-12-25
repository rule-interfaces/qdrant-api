public import Qdrant_Types

extension Qdrant.Path.Collection.Points.Query {
    public struct Batch: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Query.Batch {
    public func create(
        _ query: QdrantContracts.API.Collections.Points.Query.Batch.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Points.Query.Batch.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Query.Batch.Reply.Create {
        try await self.contract.collections.points.query.batch.create(collectionName: self.collectionName, query, request)
    }
}

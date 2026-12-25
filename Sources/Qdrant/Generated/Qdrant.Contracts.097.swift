public import Qdrant_Types

extension Qdrant.Path.Collection.Points.Search.Matrix {
    public struct Offsets: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Search.Matrix.Offsets {
    public func create(
        _ query: QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Search.Matrix.Offsets.Reply.Create {
        try await self.contract.collections.points.search.matrix.offsets.create(collectionName: self.collectionName, query, request)
    }
}

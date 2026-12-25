public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Count: Sendable {
        let contract: QdrantContracts.API
        let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Count {
    public func create(
        _ query: QdrantContracts.API.Collections.Points.Count.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Points.Count.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Count.Reply.Create {
        try await self.contract.collections.points.count.create(collectionName: self.collectionName, query, request)
    }
}

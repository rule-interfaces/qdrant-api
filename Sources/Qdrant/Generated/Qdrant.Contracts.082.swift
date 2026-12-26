public import Qdrant_Types

extension Qdrant.Path.Collection.Points {
    public struct Delete: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points {
    public var delete: Qdrant.Path.Collection.Points.Delete { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Delete {
    public func create(
        _ query: QdrantContracts.API.Collections.Points.Delete.Request.CreateQuery,
        _ request: Qdrant.PointsSelector
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Delete.Reply.Create {
        try await self.contract.collections.points.delete.create(collectionName: self.collectionName, query, request)
    }
}

public import Qdrant_Types

extension Qdrant.Path.Collection.Points.Vectors {
    public struct Delete: Sendable {
        package let contract: QdrantContracts.API
        package let collectionName: String
    }
}

extension Qdrant.Path.Collection.Points.Vectors {
    public var delete: Qdrant.Path.Collection.Points.Vectors.Delete { .init(contract: contract, collectionName: collectionName) }
}

extension Qdrant.Path.Collection.Points.Vectors.Delete {
    public func create(
        _ query: QdrantContracts.API.Collections.Points.Vectors.Delete.Request.CreateQuery,
        _ request: QdrantContracts.API.Collections.Points.Vectors.Delete.Request.Create
    ) async throws(Qdrant.Failure) -> QdrantContracts.API.Collections.Points.Vectors.Delete.Reply.Create {
        try await self.contract.collections.points.vectors.delete.create(collectionName: self.collectionName, query, request)
    }
}
